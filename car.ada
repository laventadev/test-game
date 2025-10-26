package Car is
   type Road_Position is range 1 .. 3;

   type Car_Type is record
      Position : Road_Position := 2;
   end record;

   procedure Move_Left(C : in out Car_Type);
   procedure Move_Right(C : in out Car_Type);
end Car;
