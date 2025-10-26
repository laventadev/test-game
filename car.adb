package body Car is

   procedure Move_Left(C : in out Car_Type) is
   begin
      if C.Position > Road_Position'First then
         C.Position := C.Position - 1;
      end if;
   end Move_Left;

   procedure Move_Right(C : in out Car_Type) is
   begin
      if C.Position < Road_Position'Last then
         C.Position := C.Position + 1;
      end if;
   end Move_Right;

end Car;
