with Doze_Game.Logic;
with Raylib;
with Ada.Unchecked_Deallocation;

package Doze_Game.Scene is
   type Scene_Type is abstract tagged null record;
   type Scene_Access is access all Scene_Type'Class;

   procedure Initialize (Scene : out Scene_Type) is abstract;
   procedure Update (Scene : in out Scene_Type; FPS : Integer) is abstract;
   procedure Draw (Scene : Scene_Type; FPS : Integer) is abstract;
   procedure Deinitialize (Scene : in out Scene_Type) is abstract;

   procedure Free is new
     Ada.Unchecked_Deallocation
       (Object => Scene_Type'Class,
        Name   => Scene_Access);

   type Game_Scene is new Scene_Type with record
      Player     : Doze_Game.Logic.Player_Type;
      Map        : Doze_Game.Logic.Map_Type;
      Player_Tex : Raylib.Texture;
      Tile_Tex   : Raylib.Texture;
      Timer      : Integer;
   end record;

   function Make_Game_Scene return Scene_Access;

   overriding
   procedure Initialize (Scene : out Game_Scene);
   overriding
   procedure Update (Scene : in out Game_Scene; FPS : Integer);
   overriding
   procedure Draw (Scene : Game_Scene; FPS : Integer);
   overriding
   procedure Deinitialize (Scene : in out Game_Scene);
end Doze_Game.Scene;
