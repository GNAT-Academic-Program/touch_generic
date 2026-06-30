package body Touch_Control is

   ----------------
   -- Initialize --
   ----------------

   procedure Initialize (Enable_Interrupts : Boolean := False) is
   begin
      Driver_Set_Use_Interrupts (Enable_Interrupts);
   end Initialize;

end Touch_Control;
