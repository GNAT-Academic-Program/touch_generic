package Touch_Types is
   pragma Pure;

   --  Single touch point reading
   type Touch_State is record
      X      : Natural;
      Y      : Natural;
      Weight : Natural;
   end record;

   Null_Touch_State : constant Touch_State := (0, 0, 0);

   --  Touch point identifier: 0 means none, 1..10 are active points
   subtype Touch_Identifier is Natural range 0 .. 10;

   --  Array of touch points for multi-touch reads
   type Touch_Array is array (Touch_Identifier range <>) of Touch_State;

   --  Coordinate transformation flags for touch controller calibration
   type Swap_State is record
      Invert_X : Boolean := False;
      Invert_Y : Boolean := False;
      Swap_XY  : Boolean := False;
   end record;

end Touch_Types;
