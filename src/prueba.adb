with Modulo;
with Ada.Text_IO; use Ada.Text_IO;

procedure Prueba is
   Resultado : Integer;
begin
   Resultado := Modulo.Suma (5, 10);
   Put_Line ("La suma de 5 + 10 es:" & Integer'Image (Resultado));
end Prueba;