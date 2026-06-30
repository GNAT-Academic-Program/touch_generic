with Touch_Types; use Touch_Types;

generic
   with function Driver_Active_Touch_Points return Touch_Identifier;
   --  Returns number of currently active touch points (0 if none).

   with function Driver_Get_Touch_Point
     (Id : Touch_Identifier)
      return Touch_State;
   --  Returns Touch_State for touch point Id (1-based).
   --  Returns Null_Touch_State if Id is invalid or no touch at that slot.

package Touch_Data is

   function Active_Touch_Points return Touch_Identifier;

   function Get_Touch_Point
     (Id : Touch_Identifier)
      return Touch_State;

   function Get_All_Touch_Points return Touch_Array;
   --  Returns an array of all currently active touch points.
   --  Array bounds are 1 .. Active_Touch_Points.
   --  Returns empty array (bounds 1 .. 0) if no touches active.

end Touch_Data;
