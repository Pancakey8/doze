with Interfaces.C;
with Interfaces.C.Strings;

package Raylib is
   procedure InitWindow
     (Width  : Interfaces.C.int;
      Height : Interfaces.C.int;
      Title  : Interfaces.C.Strings.chars_ptr);
   pragma Import (C, InitWindow, "InitWindow");

   procedure InitWindow
     (Width : Interfaces.C.int; Height : Interfaces.C.int; Title : String);

   procedure CloseWindow;
   pragma Import (C, CloseWindow, "CloseWindow");

   function WindowShouldClose return Interfaces.C.C_bool;
   pragma Import (C, WindowShouldClose, "WindowShouldClose");

   procedure SetTargetFPS (FPS : Interfaces.C.int);
   pragma Import (C, SetTargetFPS, "SetTargetFPS");

   procedure BeginDrawing;
   pragma Import (C, BeginDrawing, "BeginDrawing");

   procedure EndDrawing;
   pragma Import (C, EndDrawing, "EndDrawing");

   type Color is record
      R : Interfaces.C.unsigned_char;
      G : Interfaces.C.unsigned_char;
      B : Interfaces.C.unsigned_char;
      A : Interfaces.C.unsigned_char;
   end record
   with Convention => C_Pass_By_Copy;

   type Texture is record
      Id      : Interfaces.C.unsigned;
      Width   : Interfaces.C.int;
      Height  : Interfaces.C.int;
      Mipmaps : Interfaces.C.int;
      Format  : Interfaces.C.int;
   end record
   with Convention => C_Pass_By_Copy;

   type Rectangle is record
      X      : Interfaces.C.C_float;
      Y      : Interfaces.C.C_float;
      Width  : Interfaces.C.C_float;
      Height : Interfaces.C.C_float;
   end record
   with Convention => C_Pass_By_Copy;

   type Vector2 is record
      X : Interfaces.C.C_float;
      Y : Interfaces.C.C_float;
   end record
   with Convention => C_Pass_By_Copy;

   procedure ClearBackground (Col : Color);
   pragma Import (C, ClearBackground, "ClearBackground");

   function LoadTexture
     (File_Path : Interfaces.C.Strings.chars_ptr) return Texture;
   pragma Import (C, LoadTexture, "LoadTexture");
   function LoadTexture (File_Path : String) return Texture;

   procedure UnloadTexture (Tex : Texture);
   pragma Import (C, UnloadTexture, "UnloadTexture");

   procedure DrawTextureRec
     (Tex : Texture; Source : Rectangle; Position : Vector2; Tint : Color);
   pragma Import (C, DrawTextureRec, "DrawTextureRec");

   procedure DrawText
     (Text      : Interfaces.C.Strings.chars_ptr;
      Pos_X     : Interfaces.C.int;
      Pos_Y     : Interfaces.C.int;
      Font_Size : Interfaces.C.int;
      Col       : Color);
   pragma Import (C, DrawText, "DrawText");

   procedure DrawText
     (Text      : String;
      Pos_X     : Interfaces.C.int;
      Pos_Y     : Interfaces.C.int;
      Font_Size : Interfaces.C.int;
      Col       : Color);
end Raylib;
