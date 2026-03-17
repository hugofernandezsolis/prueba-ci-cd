with AUnit.Simple_Test_Cases;
with AUnit;

package Modulo_Tests is
   use AUnit;

   type Test_Case is new Simple_Test_Cases.Test_Case with null record;

   -- Nombre que aparecerá en el reporte de tests
   function Name (Test : Test_Case) return Message_String;

   -- Procedimiento donde se ejecutan las aserciones
   procedure Run_Test (Test : in out Test_Case);

end Modulo_Tests;