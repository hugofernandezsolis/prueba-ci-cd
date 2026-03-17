with AUnit.Run;
with AUnit.Reporter.Text;
with AUnit.Test_Suites;
with Modulo_Tests;
with AUnit.Simple_Test_Cases;with Ada.Command_Line;

procedure Tests_Runner is
      use AUnit.Test_Suites;
      Result : constant Access_Test_Suite := New_Suite;
      Case_1 : constant access Modulo_Tests.Test_Case  := new Modulo_Tests.Test_Case;
   function Suite return AUnit.Test_Suites.Access_Test_Suite is
   begin
      Add_Test (Result, Case_1);
      return Result;
   end Suite;

   procedure Run is new AUnit.Run.Test_Runner (Suite);
   Reporter : AUnit.Reporter.Text.Text_Reporter;
   Outcome : AUnit.Status;
begin
   Reporter.Set_Use_ANSI_Colors (True);
   Run (Reporter);
   if Case_1.Has_Failures then
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
   end if;
end Tests_Runner;