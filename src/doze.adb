with Ada.Text_IO;
with Raylib;
with Doze_Game.Logic;
with Interfaces.C;

procedure Doze is
   use Interfaces.C;
   Map           : Doze_Game.Logic.Map_Type;
   Tiles         : Raylib.Texture;
   Window_Width  : constant Positive := 800;
   Window_Height : constant Positive := 800;
   Size          : constant Positive :=
     Doze_Game.Logic.Map_Position'Range_Length * 32;
   Top_Pad       : constant Float := Float (Window_Height - Size) / 2.0;
   Left_Pad      : constant Float := Float (Window_Width - Size) / 2.0;
begin
   Doze_Game.Logic.Generate_Map (Map);

   Raylib.InitWindow
     (Interfaces.C.int (Window_Width),
      Interfaces.C.int (Window_Height),
      "Doze");
   Tiles := Raylib.LoadTexture ("resources/sprites/tiles.png");
   Raylib.SetTargetFPS (60);
   while not Raylib.WindowShouldClose loop
      Raylib.BeginDrawing;
      Raylib.ClearBackground
        (Raylib.Color'(R => 220, G => 220, B => 220, A => 255));
      for Y in Doze_Game.Logic.Map_Position'Range loop
         for X in Doze_Game.Logic.Map_Position'Range loop
            declare
               World_X : constant Float := Left_Pad + Float (X - 1) * 32.0;
               World_Y : constant Float := Top_Pad + Float (Y - 1) * 32.0;
               Tile_X  : constant Integer :=
                 Doze_Game.Logic.Tile_Enum'Pos (Map (X, Y)) * 32;
            begin
               Ada.Text_IO.Put_Line
                 ("X="
                  & X'Image
                  & ", Y="
                  & Y'Image
                  & ", WX="
                  & World_X'Image
                  & ", WY="
                  & World_Y'Image);
               Raylib.DrawTextureRec
                 (Tiles,
                  Raylib.Rectangle'
                    (X      => C_float (Tile_X),
                     Y      => 0.0,
                     Width  => 32.0,
                     Height => 32.0),
                  Raylib.Vector2'
                    (X => C_float (World_X), Y => C_float (World_Y)),
                  Raylib.Color'(R => 255, G => 255, B => 255, A => 255));
               -- Raylib.DrawText
               --   (Integer'Image (Doze_Game.Logic.Tile_Enum'Pos (Map (X, Y))),
               --    int (World_X),
               --    int (World_Y),
               --    12,
               --    Raylib.Color'(R => 20, G => 20, B => 20, A => 255));
            end;
         end loop;
      end loop;
      Raylib.EndDrawing;
   end loop;
   Raylib.UnloadTexture (Tiles);
   Raylib.CloseWindow;
end Doze;
