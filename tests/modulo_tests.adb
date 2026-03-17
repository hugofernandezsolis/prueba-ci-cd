with AUnit.Assertions; use AUnit.Assertions;
with Modulo;

package body Modulo_Tests is

   function Name (Test : Test_Case) return Message_String is
   begin
      return Format ("Tests de Modulo.Suma");
   end Name;

   procedure Run_Test (Test : in out Test_Case) is
   begin
      -- Test 1: Suma simple
      Assert (Modulo.Suma (5, 10) = 15, "5 + 10 deberia ser 15");
      
      -- Test 2: Suma con números negativos
      Assert (Modulo.Suma (-1, 1) = 0, "-1 + 1 deberia ser 0");
      
      -- Test 3: Suma de ceros
      Assert (Modulo.Suma (0, 0) = 0, "0 + 0 deberia ser 0");
   end Run_Test;

end Modulo_Tests;