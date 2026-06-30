with Touch_Types; use Touch_Types;

generic
   --  Control plane formal
   with procedure Driver_Set_Use_Interrupts (Enabled : Boolean);

   --  Data plane formals
   with function Driver_Active_Touch_Points return Touch_Identifier;
   with function Driver_Get_Touch_Point
     (Id : Touch_Identifier)
      return Touch_State;

package Touch_Interface is

   --  Control
   procedure Initialize (Enable_Interrupts : Boolean := False);

   --  Data
   function Active_Touch_Points return Touch_Identifier;
   function Get_Touch_Point (Id : Touch_Identifier) return Touch_State;
   function Get_All_Touch_Points return Touch_Array;

end Touch_Interface;
