with Ada.Numerics.Discrete_Random;
with Ada.Numerics.Generic_Elementary_Functions;
with Ada.Text_IO;
with Calendar;
with Doze_Game.Logic;
with Interfaces;
with Interfaces.C;
with Raylib;

package body Doze_Game.Logic is
   function To_Normalized
     (Probability : Tile_Probability) return Tile_Probability
   is
      Sum    : Float := 0.0;
      Normal : Tile_Probability := [others => 0.0];
   begin
      for I in Probability'Range loop
         Sum := Sum + Probability (I);
      end loop;

      if Sum = 0.0 then
         for I in Normal'Range loop
            Normal (I) := 1.0;
         end loop;
      else
         for I in Normal'Range loop
            Normal (I) := Probability (I) / Sum;
         end loop;
      end if;

      return Normal;
   end To_Normalized;

   function Blank_Probability_Map return Probability_Map
   is ([others =>
          [others => [others => 1.0 / Float (Tile_Enum'Range_Length)]]]);

   function Entropy (Probability : Tile_Probability) return Float is
      E : Float := 0.0;
      N : constant Tile_Probability := To_Normalized (Probability);
      package Float_Functions is new
        Ada.Numerics.Generic_Elementary_Functions (Float);
   begin
      for T in Tile_Enum'Range loop
         if N (T) /= 0.0 then
            E := E - N (T) * Float_Functions.Log (N (T), 2.0);
         end if;
      end loop;
      -- Ada.Text_IO.Put_Line ("Entropy of " & N'Image);
      -- Ada.Text_IO.Put_Line ("= " & E'Image);
      return E;
   end Entropy;

   procedure Collapse
     (Map         : in out Probability_Map;
      X, Y        : Map_Position;
      Generator   : Ada.Numerics.Float_Random.Generator;
      Water_Count : in out Integer)
   is
      N        : constant Tile_Probability := To_Normalized (Map (X, Y));
      S        : Float := 0.0;
      Target   : constant Float :=
        Ada.Numerics.Float_Random.Random (Generator);
      Selected : Tile_Enum;
   begin
      for T in Tile_Enum'Range loop
         if S + N (T) > Target then
            for T_Other in Tile_Enum'Range loop
               if T_Other /= T then
                  Map (X, Y) (T_Other) := 0.0;
               end if;
            end loop;
            Map (X, Y) (T) := 1.0;
            Selected := T;
            exit;
         end if;

         S := S + N (T);
      end loop;

      -- Ada.Text_IO.Put_Line ("Selected: " & Selected'Image);
      -- Ada.Text_IO.Put_Line ("Value: " & Map (X, Y)'Image);

      if Selected = Tile_Water_Shallow or else Selected = Tile_Water_Deep then
         Water_Count := Water_Count + 1;
      end if;

      for DY in -1 .. 1 loop
         for DX in -1 .. 1 loop
            if DX = 0 xor DY = 0 then
               declare
                  Neighbor_X  : constant Integer := X + DX;
                  Neighbor_Y  : constant Integer := Y + DY;
                  Water_Frac  : constant Float :=
                    Float (Water_Count)
                    / Float
                        (Map_Position'Range_Length
                         * Map_Position'Range_Length);
                  Water_Scale : constant Float :=
                    Float'Max (0.0, 1.0 - Water_Frac / 0.3);
               begin
                  -- Ada.Text_IO.Put_Line ("Water_Frac=" & Water_Frac'Image);

                  if Neighbor_X in Map_Position'Range
                    and then Neighbor_Y in Map_Position'Range
                  then
                     for T in Tile_Enum'Range loop
                        Map (Neighbor_X, Neighbor_Y) (T) :=
                          Map (Neighbor_X, Neighbor_Y) (T)
                          * Neighbor_Rule (Selected) (T);
                     end loop;
                     Map (Neighbor_X, Neighbor_Y) (Tile_Water_Shallow) :=
                       Map (Neighbor_X, Neighbor_Y) (Tile_Water_Shallow)
                       * Water_Scale;
                     Map (Neighbor_X, Neighbor_Y) (Tile_Water_Deep) :=
                       Map (Neighbor_X, Neighbor_Y) (Tile_Water_Deep)
                       * Water_Scale;
                     Map (Neighbor_X, Neighbor_Y) :=
                       To_Normalized (Map (Neighbor_X, Neighbor_Y));
                  end if;
               end;
            end if;
         end loop;
      end loop;
   end Collapse;

   function Is_All_Collapsed (Map : Probability_Map) return Boolean is
   begin
      for Y in Map_Position'Range loop
         for X in Map_Position'Range loop
            declare
               Encountered : Boolean := False;
            begin
               for T in Tile_Enum'Range loop
                  if Map (X, Y) (T) > 1.0E-6 then
                     if Encountered then
                        return False;
                     else
                        Encountered := True;
                     end if;
                  end if;
               end loop;
            end;
         end loop;
      end loop;

      return True;
   end Is_All_Collapsed;

   procedure Generate_Map (Map : out Map_Type; Player : Player_Type) is
      Generator    : Ada.Numerics.Float_Random.Generator;
      Prob_Map     : Probability_Map := Blank_Probability_Map;
      Min_X, Min_Y : Map_Position;
      Min_E        : Float := Float'Last;
      Water_Count  : Integer := 0;
   begin
      Ada.Numerics.Float_Random.Reset (Generator);

      for I in 1 .. 2 loop
         declare
            Pond_X : constant Map_Position :=
              Map_Position
                (Ada.Numerics.Float_Random.Random (Generator)
                 * Float (Map_Position'Last - 1)
                 + 1.0);
            Pond_Y : constant Map_Position :=
              Map_Position
                (Ada.Numerics.Float_Random.Random (Generator)
                 * Float (Map_Position'Last - 1)
                 + 1.0);
         begin
            for DY in -1 .. 1 loop
               for DX in -1 .. 1 loop
                  if Pond_X + DX in Map_Position'Range
                    and then Pond_Y + DY in Map_Position'Range
                  then
                     Prob_Map (Pond_X + DX, Pond_Y + DY)
                       (Tile_Water_Shallow) :=
                       0.5;
                     Prob_Map (Pond_X + DX, Pond_Y + DY) (Tile_Water_Deep) :=
                       0.5;
                     for T in Tile_Enum'Range loop
                        if T /= Tile_Water_Deep
                          and then T /= Tile_Water_Shallow
                        then
                           Prob_Map (Pond_X + DX, Pond_Y + DY) (T) := 0.0;
                        end if;
                     end loop;
                  end if;
               end loop;
            end loop;
         end;
      end loop;

      for DY in -1 .. 1 loop
         for DX in -1 .. 1 loop
            if Player.X + DX in Map_Position'Range
              and then Player.Y + DY in Map_Position'Range
            then
               for T in Tile_Enum'Range loop
                  if T = Tile_Water_Deep or else T = Tile_Water_Shallow then
                     Prob_Map (Player.X + DX, Player.Y + DY) (T) := 0.0;
                  end if;
               end loop;
               Prob_Map (Player.X + DX, Player.Y + DY) :=
                 To_Normalized (Prob_Map (Player.X + DX, Player.Y + DY));
            end if;
         end loop;
      end loop;

      while not Is_All_Collapsed (Prob_Map) loop
         for Y in Map_Position'Range loop
            for X in Map_Position'Range loop
               declare
                  E : constant Float := Entropy (Prob_Map (X, Y));
               begin
                  if E < Min_E and then E > 1.0E-6 then
                     Min_E := E;
                     Min_Y := Y;
                     Min_X := X;
                  end if;
               end;
            end loop;
         end loop;
         Collapse (Prob_Map, Min_X, Min_Y, Generator, Water_Count);
         Min_E := Float'Last;
      end loop;

      for Y in Map_Position'Range loop
         for X in Map_Position'Range loop
            declare
               Max_Probability : Float := -1.0;
               Max_Tile        : Tile_Enum;
            begin
               for T in Tile_Enum'Range loop
                  if Prob_Map (X, Y) (T) >= Max_Probability then
                     Max_Tile := T;
                     Max_Probability := Prob_Map (X, Y) (T);
                  end if;
               end loop;
               Map (X, Y) := Max_Tile;
            end;
         end loop;
      end loop;
   end Generate_Map;

   Speed_Min : constant Integer := 20;
   Speed_Max : constant Integer := 400;

   function Default_Player return Player_Type is
      package Position_Random is new
        Ada.Numerics.Discrete_Random (Result_SubType => Map_Position);
      Generator : Position_Random.Generator;
   begin
      Position_Random.Reset (Generator);
      declare
         Player_X : constant Map_Position :=
           Position_Random.Random (Generator);
         Player_Y : constant Map_Position :=
           Position_Random.Random (Generator);
      begin
         return
           Player_Type'
             (Health            => 100,
              Max_Health        => 100,
              Mana              => 30,
              X                 => Player_X,
              Y                 => Player_Y,
              Prev_X            => Player_X,
              Prev_Y            => Player_Y,
              Walk_Delay        => 0,
              Speed             => 20,
              Blocked_Direction => None,
              Animation         => Anim_Idle);
      end;
   end Default_Player;

   function Player_Walk_Duration
     (Speed : Integer; FPS : Integer) return Integer
   is
      Max_Frac : constant Float := 1.0 / 2.0;
      Min_Frac : constant Float := 1.0 / 5.0;
      Normal   : constant Float :=
        (1.0 - Float (Speed - Speed_Min) / Float (Speed_Max - Speed_Min));
      Duration : constant Integer :=
        Integer ((Max_Frac - Min_Frac) * (Normal + Min_Frac) * Float (FPS));
   begin
      return Duration;
   end Player_Walk_Duration;

   procedure Update
     (Player : in out Player_Type; Map : in out Map_Type; FPS : Integer)
   is
      procedure Move (DX, DY : Integer) is
      begin
         if (DX >= 0 or else Player.X /= Map_Position'First)
           and then (DX <= 0 or else Player.X /= Map_Position'Last)
           and then (DY >= 0 or else Player.Y /= Map_Position'First)
           and then (DY <= 0 or else Player.Y /= Map_Position'Last)
         then
            if Map (Player.X + DX, Player.Y + DY) = Tile_Water_Deep
              or else Map (Player.X + DX, Player.Y + DY) = Tile_Water_Shallow
            then
               return;
            end if;
            Player.Prev_Y := Player.Y;
            Player.Prev_X := Player.X;
            Player.X := Player.X + DX;
            Player.Y := Player.Y + DY;
            Player.Walk_Delay := Player_Walk_Duration (Player.Speed, FPS);
            Player.Animation := Anim_Walking;
            return;
         end if;

         if DX < 0 and then Player.X = Map_Position'First then
            if Player.Blocked_Direction = Left then
               return;
            end if;
            Player.X := Map_Position'Last;
            Player.Prev_X := Map_Position'Last;
            Player.Blocked_Direction := Right;
         elsif DX > 0 and then Player.X = Map_Position'Last then
            if Player.Blocked_Direction = Right then
               return;
            end if;
            Player.X := Map_Position'First;
            Player.Prev_X := Map_Position'First;
            Player.Blocked_Direction := Left;
         elsif DY < 0 and then Player.Y = Map_Position'First then
            if Player.Blocked_Direction = Up then
               return;
            end if;
            Player.Y := Map_Position'Last;
            Player.Prev_Y := Map_Position'Last;
            Player.Blocked_Direction := Down;
         elsif DY > 0 and then Player.Y = Map_Position'Last then
            if Player.Blocked_Direction = Down then
               return;
            end if;
            Player.Y := Map_Position'First;
            Player.Prev_Y := Map_Position'First;
            Player.Blocked_Direction := Up;
         end if;
         Player.Walk_Delay := Player_Walk_Duration (Player.Speed, FPS);
         Generate_Map (Map, Player);
      end Move;
   begin
      if Player.Walk_Delay > 0 then
         Player.Walk_Delay := Player.Walk_Delay - 1;
         return;
      end if;

      if Player.Walk_Delay > -5 and then Player.Animation = Anim_Walking then
         Player.Walk_Delay := Player.Walk_Delay - 1;
      else
         Player.Animation := Anim_Idle;
      end if;

      if Raylib.IsKeyDown (Raylib.Key_Right) then
         Move (1, 0);
      elsif Raylib.IsKeyDown (Raylib.Key_Left) then
         Move (-1, 0);
      elsif Raylib.IsKeyDown (Raylib.Key_Down) then
         Move (0, 1);
      elsif Raylib.IsKeyDown (Raylib.Key_Up) then
         Move (0, -1);
      end if;
   end Update;
end Doze_Game.Logic;
