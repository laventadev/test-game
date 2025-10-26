package body Random_Utils is
   Gen : Rand_Lane.Generator;

   function Random_Lane return Road_Position is
   begin
      return Rand_Lane.Random(Gen);
   end Random_Lane;

begin
   Rand_Lane.Reset(Gen);
end Random_Utils;
