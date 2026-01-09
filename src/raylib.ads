with Interfaces.C;
with Interfaces.C.Strings;

package Raylib is
   type Keyboard_Key is new Interfaces.C.int;

   Key_Null : constant Keyboard_Key := 0;

   Key_Apostrophe    : constant Keyboard_Key := 39;
   Key_Comma         : constant Keyboard_Key := 44;
   Key_Minus         : constant Keyboard_Key := 45;
   Key_Period        : constant Keyboard_Key := 46;
   Key_Slash         : constant Keyboard_Key := 47;
   Key_Zero          : constant Keyboard_Key := 48;
   Key_One           : constant Keyboard_Key := 49;
   Key_Two           : constant Keyboard_Key := 50;
   Key_Three         : constant Keyboard_Key := 51;
   Key_Four          : constant Keyboard_Key := 52;
   Key_Five          : constant Keyboard_Key := 53;
   Key_Six           : constant Keyboard_Key := 54;
   Key_Seven         : constant Keyboard_Key := 55;
   Key_Eight         : constant Keyboard_Key := 56;
   Key_Nine          : constant Keyboard_Key := 57;
   Key_Semicolon     : constant Keyboard_Key := 59;
   Key_Equal         : constant Keyboard_Key := 61;
   Key_A             : constant Keyboard_Key := 65;
   Key_B             : constant Keyboard_Key := 66;
   Key_C             : constant Keyboard_Key := 67;
   Key_D             : constant Keyboard_Key := 68;
   Key_E             : constant Keyboard_Key := 69;
   Key_F             : constant Keyboard_Key := 70;
   Key_G             : constant Keyboard_Key := 71;
   Key_H             : constant Keyboard_Key := 72;
   Key_I             : constant Keyboard_Key := 73;
   Key_J             : constant Keyboard_Key := 74;
   Key_K             : constant Keyboard_Key := 75;
   Key_L             : constant Keyboard_Key := 76;
   Key_M             : constant Keyboard_Key := 77;
   Key_N             : constant Keyboard_Key := 78;
   Key_O             : constant Keyboard_Key := 79;
   Key_P             : constant Keyboard_Key := 80;
   Key_Q             : constant Keyboard_Key := 81;
   Key_R             : constant Keyboard_Key := 82;
   Key_S             : constant Keyboard_Key := 83;
   Key_T             : constant Keyboard_Key := 84;
   Key_U             : constant Keyboard_Key := 85;
   Key_V             : constant Keyboard_Key := 86;
   Key_W             : constant Keyboard_Key := 87;
   Key_X             : constant Keyboard_Key := 88;
   Key_Y             : constant Keyboard_Key := 89;
   Key_Z             : constant Keyboard_Key := 90;
   Key_Left_Bracket  : constant Keyboard_Key := 91;
   Key_Backslash     : constant Keyboard_Key := 92;
   Key_Right_Bracket : constant Keyboard_Key := 93;
   Key_Grave         : constant Keyboard_Key := 96;

   Key_Space         : constant Keyboard_Key := 32;
   Key_Escape        : constant Keyboard_Key := 256;
   Key_Enter         : constant Keyboard_Key := 257;
   Key_Tab           : constant Keyboard_Key := 258;
   Key_Backspace     : constant Keyboard_Key := 259;
   Key_Insert        : constant Keyboard_Key := 260;
   Key_Delete        : constant Keyboard_Key := 261;
   Key_Right         : constant Keyboard_Key := 262;
   Key_Left          : constant Keyboard_Key := 263;
   Key_Down          : constant Keyboard_Key := 264;
   Key_Up            : constant Keyboard_Key := 265;
   Key_Page_Up       : constant Keyboard_Key := 266;
   Key_Page_Down     : constant Keyboard_Key := 267;
   Key_Home          : constant Keyboard_Key := 268;
   Key_End           : constant Keyboard_Key := 269;
   Key_Caps_Lock     : constant Keyboard_Key := 280;
   Key_Scroll_Lock   : constant Keyboard_Key := 281;
   Key_Num_Lock      : constant Keyboard_Key := 282;
   Key_Print_Screen  : constant Keyboard_Key := 283;
   Key_Pause         : constant Keyboard_Key := 284;
   Key_F1            : constant Keyboard_Key := 290;
   Key_F2            : constant Keyboard_Key := 291;
   Key_F3            : constant Keyboard_Key := 292;
   Key_F4            : constant Keyboard_Key := 293;
   Key_F5            : constant Keyboard_Key := 294;
   Key_F6            : constant Keyboard_Key := 295;
   Key_F7            : constant Keyboard_Key := 296;
   Key_F8            : constant Keyboard_Key := 297;
   Key_F9            : constant Keyboard_Key := 298;
   Key_F10           : constant Keyboard_Key := 299;
   Key_F11           : constant Keyboard_Key := 300;
   Key_F12           : constant Keyboard_Key := 301;
   Key_Left_Shift    : constant Keyboard_Key := 340;
   Key_Left_Control  : constant Keyboard_Key := 341;
   Key_Left_Alt      : constant Keyboard_Key := 342;
   Key_Left_Super    : constant Keyboard_Key := 343;
   Key_Right_Shift   : constant Keyboard_Key := 344;
   Key_Right_Control : constant Keyboard_Key := 345;
   Key_Right_Alt     : constant Keyboard_Key := 346;
   Key_Right_Super   : constant Keyboard_Key := 347;
   Key_Kb_Menu       : constant Keyboard_Key := 348;

   Key_Kp_0        : constant Keyboard_Key := 320;
   Key_Kp_1        : constant Keyboard_Key := 321;
   Key_Kp_2        : constant Keyboard_Key := 322;
   Key_Kp_3        : constant Keyboard_Key := 323;
   Key_Kp_4        : constant Keyboard_Key := 324;
   Key_Kp_5        : constant Keyboard_Key := 325;
   Key_Kp_6        : constant Keyboard_Key := 326;
   Key_Kp_7        : constant Keyboard_Key := 327;
   Key_Kp_8        : constant Keyboard_Key := 328;
   Key_Kp_9        : constant Keyboard_Key := 329;
   Key_Kp_Decimal  : constant Keyboard_Key := 330;
   Key_Kp_Divide   : constant Keyboard_Key := 331;
   Key_Kp_Multiply : constant Keyboard_Key := 332;
   Key_Kp_Subtract : constant Keyboard_Key := 333;
   Key_Kp_Add      : constant Keyboard_Key := 334;
   Key_Kp_Enter    : constant Keyboard_Key := 335;
   Key_Kp_Equal    : constant Keyboard_Key := 336;

   Key_Back        : constant Keyboard_Key := 4;
   Key_Menu        : constant Keyboard_Key := 5;
   Key_Volume_Up   : constant Keyboard_Key := 24;
   Key_Volume_Down : constant Keyboard_Key := 25;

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

   function IsKeyPressed (Key : Keyboard_Key) return Interfaces.C.C_bool;
   pragma Import (C, IsKeyPressed, "IsKeyPressed");

   function IsKeyDown (Key : Keyboard_Key) return Interfaces.C.C_bool;
   pragma Import (C, IsKeyDown, "IsKeyDown");

   procedure DrawRectangle
     (Pos_X  : Interfaces.C.int;
      Pos_Y  : Interfaces.C.int;
      Width  : Interfaces.C.int;
      Height : Interfaces.C.int;
      Col    : Color);
   pragma Import (C, DrawRectangle, "DrawRectangle");

   function GetRenderWidth return Interfaces.C.int;
   pragma Import (C, GetRenderWidth, "GetRenderWidth");

   function GetRenderHeight return Interfaces.C.int;
   pragma Import (C, GetRenderHeight, "GetRenderHeight");
end Raylib;
