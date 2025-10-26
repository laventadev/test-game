with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Car_Game is
   -- Game variables
   type Road_Position is range 1 .. 3;  -- Left, Center, Right lanes
   Player_Pos : Road_Position := 2;     -- Start in center lane
   Obstacle_Pos : Road_Position;
   Score : Integer := 0;
   Game_Over : Boolean := False;

   -- Random obstacle generator
   package Rand_Road is new Ada.Numerics.Discrete_Random(Road_Position);
   Gen : Rand_Road.Generator;

   Input : Character;
begin
   Rand_Road.Reset(Gen);

   Put_Line("=== WELCOME TO THE ADA CAR GAME ===");
   Put_Line("Controls: [A]=Left  [D]=Right  [Q]=Quit");
   New_Line;

   while not Game_Over loop
      -- Generate random obstacle position
      Obstacle_Pos := Rand_Road.Random(Gen);

      -- Display road
      Put_Line("--------------------");
      for Lane in Road_Position loop
         if Lane = Player_Pos and then Lane = Obstacle_Pos then
            Put_Line("| CRASH! 💥 |");
            Game_Over := True;
         elsif Lane = Player_Pos then
            Put_Line("|   🚗   |");
         elsif Lane = Obstacle_Pos then
            Put_Line("|   🚧   |");
         else
            Put_Line("|        |");
         end if;
      end loop;
      Put_Line("--------------------");

      exit when Game_Over;

      -- Get player input
      Put("Move (A/D/Q): ");
      Get(Input);

      case Input is
         when 'A' | 'a' =>
            if Player_Pos > Road_Position'First then
               Player_Pos := Player_Pos - 1;
            end if;
         when 'D' | 'd' =>
            if Player_Pos < Road_Position'Last then
               Player_Pos := Player_Pos + 1;
            end if;
         when 'Q' | 'q' =>
            Game_Over := True;
         when others =>
            null;
      end case;

      Score := Score + 1;
      New_Line;
   end loop;

   Put_Line("Game Over!");
   Put_Line("Final Score: " & Integer'Image(Score));
end Car_Game;
