with Ada.Numerics.Discrete_Random;
with Ada.Text_IO;
with Direct_IO;
with Raylib;
with Doze_Game.Logic;
with Doze_Game.Scene;
with Interfaces.C;

procedure Doze is
   use Interfaces.C;
   Window_Width  : constant Positive := 800;
   Window_Height : constant Positive := 800;
   FPS           : constant Integer := 60;
   Scene         : Doze_Game.Scene.Scene_Access;
begin
   Raylib.InitWindow
     (Interfaces.C.int (Window_Width),
      Interfaces.C.int (Window_Height),
      "Doze");
   Raylib.SetTargetFPS (int (FPS));

   Scene := Doze_Game.Scene.Make_Game_Scene;
   while not Raylib.WindowShouldClose loop
      Doze_Game.Scene.Update (Scene.all, FPS);
      Raylib.BeginDrawing;
      Doze_Game.Scene.Draw (Scene.all, FPS);
      Raylib.EndDrawing;
   end loop;
   Doze_Game.Scene.Deinitialize (Scene.all);
   Doze_Game.Scene.Free (Scene);
   Raylib.CloseWindow;
end Doze;
