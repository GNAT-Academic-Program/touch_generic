package body Touch_Data is

   -------------------------
   -- Active_Touch_Points --
   -------------------------

   function Active_Touch_Points return Touch_Identifier is
   begin
      return Driver_Active_Touch_Points;
   end Active_Touch_Points;

   ---------------------
   -- Get_Touch_Point --
   ---------------------

   function Get_Touch_Point
     (Id : Touch_Identifier)
      return Touch_State
   is
   begin
      return Driver_Get_Touch_Point (Id);
   end Get_Touch_Point;

   --------------------------
   -- Get_All_Touch_Points --
   --------------------------

   function Get_All_Touch_Points return Touch_Array is
      N     : constant Touch_Identifier := Driver_Active_Touch_Points;
      State : Touch_Array (1 .. N);
   begin
      for J in State'Range loop
         State (J) := Driver_Get_Touch_Point (J);
      end loop;
      return State;
   end Get_All_Touch_Points;

end Touch_Data;
