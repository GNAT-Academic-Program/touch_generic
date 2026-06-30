with Touch_Control;
with Touch_Data;

package body Touch_Interface is

   --  Instantiate control plane
   package Ctrl is new Touch_Control
     (Driver_Set_Use_Interrupts => Driver_Set_Use_Interrupts);

   --  Instantiate data plane
   package Data is new Touch_Data
     (Driver_Active_Touch_Points => Driver_Active_Touch_Points,
      Driver_Get_Touch_Point     => Driver_Get_Touch_Point);

   ----------------
   -- Initialize --
   ----------------

   procedure Initialize (Enable_Interrupts : Boolean := False) is
   begin
      Ctrl.Initialize (Enable_Interrupts);
   end Initialize;

   -------------------------
   -- Active_Touch_Points --
   -------------------------

   function Active_Touch_Points return Touch_Identifier is
   begin
      return Data.Active_Touch_Points;
   end Active_Touch_Points;

   ---------------------
   -- Get_Touch_Point --
   ---------------------

   function Get_Touch_Point (Id : Touch_Identifier) return Touch_State is
   begin
      return Data.Get_Touch_Point (Id);
   end Get_Touch_Point;

   --------------------------
   -- Get_All_Touch_Points --
   --------------------------

   function Get_All_Touch_Points return Touch_Array is
   begin
      return Data.Get_All_Touch_Points;
   end Get_All_Touch_Points;

end Touch_Interface;
