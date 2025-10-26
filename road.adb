with Car;

package Road is
   use Car;

   type Road_State is record
      Obstacle : Road_Position := 2;
   end record;

   procedure Generate_Obstacle(R : in out Road_State);
   procedure Display(R : Road_State; C : Car_Type);
   function Collision(R : Road_State; C : Car_Type) return Boolean;
end Road;
