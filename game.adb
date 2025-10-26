with Ada.Text_IO; use Ada.Text_IO;
with Car;
with Road;

package body Game is

   procedure Run is
      Player : Car.Car_Type;
      Map : Road.Road_State;
      Input : Character;
      Score : Integer := 0;
      Game_Over : Boolean := False;
   begin
      Put_Line("=== ADA CAR GAME ===");
      Put_Line("Controls: [A]=Left  [D]=Right  [Q]=Quit");
      New_Line;

      while not Game_Over loop
         Road.Generate_Obstacle(Map);
         Road.Display(Map, Player);

         if Road.Collision(Map, Player) then
            Game_Over := True;
            exit;
         end if;

         Put("Move (A/D/Q): ");
         Get(Input);

         case Input is
            when 'A' | 'a' =>
               Car.Move_Left(Player);
            when 'D' | 'd' =>
               Car.Move_Right(Player);
            when 'Q' | 'q' =>
               Game_Over := True;
            when others =>
               null;
         end case;

         Score := Score + 1;
         New_Line;
      end loop;

      Put_Line("Game Over!");
      Put_Line("Score: " & Integer'Image(Score));
   end Run;

end Game;
