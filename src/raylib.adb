package body Raylib is
   procedure InitWindow
     (Width : Interfaces.C.int; Height : Interfaces.C.int; Title : String)
   is
      use Interfaces.C.Strings;
      C_Title : Interfaces.C.Strings.chars_ptr := New_String (Title);
   begin
      InitWindow (width, height, C_Title);
      Free (C_Title);
   end InitWindow;

   function LoadTexture (File_Path : String) return Texture is
      use Interfaces.C.Strings;
      C_Path : Interfaces.C.Strings.chars_ptr := New_String (File_Path);
      Tex    : Texture;
   begin
      Tex := LoadTexture (C_Path);
      Free (C_Path);
      return Tex;
   end LoadTexture;
end Raylib;
