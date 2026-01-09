with Interfaces.C;

package body Doze_Game.Scene is
   overriding
   procedure Initialize (Scene : out Game_Scene) is
      Player : constant Doze_Game.Logic.Player_Type :=
        Doze_Game.Logic.Default_Player;
   begin
      Scene.Player := Player;
      Doze_Game.Logic.Generate_Map (Scene.Map, Player);
      Scene.Tile_Tex := Raylib.LoadTexture ("resources/sprites/tiles.png");
      Scene.Player_Tex := Raylib.LoadTexture ("resources/sprites/player.png");
      Scene.Timer := 0;
   end Initialize;

   overriding
   procedure Update (Scene : in out Game_Scene; FPS : Integer) is
   begin
      Doze_Game.Logic.Update (Scene.Player, Scene.Map, FPS);

      Scene.Timer := Scene.Timer + 1 mod FPS;
   end Update;

   overriding
   procedure Draw (Scene : Game_Scene; FPS : Integer) is
      use Interfaces.C;
      Render_Width  : constant int := Raylib.GetRenderWidth;
      Render_Height : constant int := Raylib.GetRenderHeight;
      Size          : constant Positive :=
        32 * Doze_Game.Logic.Map_Position'Range_Length;
      Top_Pad       : constant Float :=
        Float (Positive (Render_Height) - Size) / 2.0;
      Left_Pad      : constant Float :=
        Float (Positive (Render_Width) - Size) / 2.0;
   begin
      Raylib.ClearBackground
        (Raylib.Color'(R => 220, G => 220, B => 220, A => 255));

      for Y in Doze_Game.Logic.Map_Position'Range loop
         for X in Doze_Game.Logic.Map_Position'Range loop
            declare
               World_X : constant Float := Left_Pad + Float (X - 1) * 32.0;
               World_Y : constant Float := Top_Pad + Float (Y - 1) * 32.0;
               Tile_X  : constant Integer :=
                 Doze_Game.Logic.Tile_Enum'Pos (Scene.Map (X, Y)) * 32;
            begin
               Raylib.DrawTextureRec
                 (Scene.Tile_Tex,
                  Raylib.Rectangle'
                    (X      => C_float (Tile_X),
                     Y      => 0.0,
                     Width  => 32.0,
                     Height => 32.0),
                  Raylib.Vector2'
                    (X => C_float (World_X), Y => C_float (World_Y)),
                  Raylib.Color'(R => 255, G => 255, B => 255, A => 255));
            end;
         end loop;
      end loop;

      declare
         Current_World_X : constant Float :=
           Left_Pad + Float (Scene.Player.X - 1) * 32.0;
         Current_World_Y : constant Float :=
           Top_Pad + Float (Scene.Player.Y - 1) * 32.0;
         Prev_World_X    : constant Float :=
           Left_Pad + Float (Scene.Player.Prev_X - 1) * 32.0;
         Prev_World_Y    : constant Float :=
           Top_Pad + Float (Scene.Player.Prev_Y - 1) * 32.0;
         Duration        : constant Integer :=
           Doze_Game.Logic.Player_Walk_Duration (Scene.Player.Speed, FPS);
         Delay_Val       : constant Float :=
           Float'Max (0.0, Float (Scene.Player.Walk_Delay));
         World_X         : constant Float :=
           Prev_World_X
           + (Current_World_X - Prev_World_X)
             * (1.0 - Delay_Val / Float (Duration));
         World_Y         : constant Float :=
           Prev_World_Y
           + (Current_World_Y - Prev_World_Y)
             * (1.0 - Delay_Val / Float (Duration));
         Animation_Frame : constant Integer :=
           Scene.Timer
           / FPS
           mod 2
           + (case Scene.Player.Animation is
                when Doze_Game.Logic.Anim_Walking => 2,
                when Doze_Game.Logic.Anim_Idle    => 0);

         Health_Padding : constant Float := 2.0;
         Health_Size    : constant Float :=
           32.0
           * Float (Scene.Player.Health)
           / Float (Scene.Player.Max_Health);
      begin
         Raylib.DrawTextureRec
           (Scene.Player_Tex,
            Raylib.Rectangle'
              (X      => 32.0 * C_float (Animation_Frame),
               Y      => 0.0,
               Width  => 32.0,
               Height => 32.0),
            Raylib.Vector2'(X => C_float (World_X), Y => C_float (World_Y)),
            Raylib.Color'(R => 255, G => 255, B => 255, A => 255));
         Raylib.DrawRectangle
           (int (World_X - Health_Padding),
            int (World_Y - Health_Padding - 10.0),
            int (32.0 + 2.0 * Health_Padding),
            int (6.0 + 2.0 * Health_Padding),
            Raylib.Color'(R => 20, G => 20, B => 20, A => 255));
         Raylib.DrawRectangle
           (int (World_X),
            int (World_Y - 10.0),
            int (Health_Size),
            int (6.0),
            Raylib.Color'(R => 250, G => 47, B => 25, A => 255));
      end;
   end Draw;

   overriding
   procedure Deinitialize (Scene : in out Game_Scene) is
   begin
      Raylib.UnloadTexture (Scene.Player_Tex);
      Raylib.UnloadTexture (Scene.Tile_Tex);
   end Deinitialize;

   function Make_Game_Scene return Scene_Access is
      Scene : constant Scene_Access := new Game_Scene;
   begin
      Initialize (Scene.all);
      return Scene;
   end Make_Game_Scene;
end Doze_Game.Scene;
