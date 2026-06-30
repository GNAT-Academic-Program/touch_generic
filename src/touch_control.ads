generic
   with procedure Driver_Set_Use_Interrupts (Enabled : Boolean);
   --  Configure the chip for interrupt-driven or polling mode.

package Touch_Control is

   procedure Initialize (Enable_Interrupts : Boolean := False);
   --  Call Driver_Set_Use_Interrupts. Polling mode by default.

end Touch_Control;
