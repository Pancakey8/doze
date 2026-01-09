with Ada.Numerics;
with Ada.Numerics.Float_Random;

package Doze_Game.Logic is
   type Tile_Enum is
     (Tile_Dirt,
      Tile_Dirt_Coarse,
      Tile_Grass,
      Tile_Grass_Flower,
      Tile_Water_Shallow,
      Tile_Water_Deep);
   subtype Map_Position is Positive range 1 .. 20;
   type Map_Type is array (Map_Position, Map_Position) of Tile_Enum;

   subtype Weight is Float range 0.0 .. 1.0;
   type Tile_Probability is array (Tile_Enum) of Weight;

   type Probability_Map is
     array (Map_Position, Map_Position) of Tile_Probability;

   Neighbor_Rule : constant array (Tile_Enum) of Tile_Probability :=
     [Tile_Dirt          =>
        [Tile_Dirt        => 0.5,
         Tile_Dirt_Coarse => 0.25,
         Tile_Grass       => 0.25,
         others           => 0.0],
      Tile_Dirt_Coarse   =>
        [Tile_Dirt        => 0.6,
         Tile_Dirt_Coarse => 0.3,
         Tile_Grass       => 0.1,
         others           => 0.0],
      Tile_Grass         =>
        [Tile_Grass         => 0.3,
         Tile_Grass_Flower  => 0.2,
         Tile_Water_Shallow => 0.3,
         Tile_Dirt          => 0.1,
         others             => 0.0],
      Tile_Grass_Flower  =>
        [Tile_Grass         => 0.5,
         Tile_Grass_Flower  => 0.1,
         Tile_Water_Shallow => 0.4,
         others             => 0.0],
      Tile_Water_Shallow =>
        [Tile_Water_Shallow => 0.7,
         Tile_Water_Deep    => 0.1,
         Tile_Grass         => 0.1,
         Tile_Grass_Flower  => 0.1,
         others             => 0.0],
      Tile_Water_Deep    =>
        [Tile_Water_Deep => 0.7, Tile_Water_Shallow => 0.3, others => 0.0]];

   function To_Normalized
     (Probability : Tile_Probability) return Tile_Probability;

   function Entropy (Probability : Tile_Probability) return Float;

   procedure Collapse
     (Map         : in out Probability_Map;
      X, Y        : Map_Position;
      Generator   : Ada.Numerics.Float_Random.Generator;
      Water_Count : in out Integer);

   function Blank_Probability_Map return Probability_Map;

   type Direction is (None, Left, Right, Up, Down);

   type Animation_State is (Anim_Idle, Anim_Walking);

   type Player_Type is record
      Health, Max_Health : Positive;
      Mana               : Positive;
      X, Y               : Map_Position;
      Prev_X, Prev_Y     : Map_Position;
      Walk_Delay         : Integer;
      Animation          : Animation_State;
      Speed              : Integer;
      Blocked_Direction  : Direction;
   end record;

   function Default_Player return Player_Type;

   function Player_Walk_Duration
     (Speed : Integer; FPS : Integer) return Integer;

   procedure Generate_Map (Map : out Map_Type; Player : Player_Type);

   procedure Update
     (Player : in out Player_Type; Map : in out Map_Type; FPS : Integer);
end Doze_Game.Logic;
