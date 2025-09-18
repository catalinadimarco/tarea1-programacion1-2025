{ Validación de puntos obtenidos en actividad }
function PuntajeValidoParcial(actividad: char; puntajeObtenido: real): boolean;
begin
    if (actividad = PRIMER_PARCIAL) then
        PuntajeValidoParcial := (puntajeObtenido >= 0) and (puntajeObtenido <= 40)
    else if (actividad = SEGUNDO_PARCIAL) then
        PuntajeValidoParcial := (puntajeObtenido >= 0) and (puntajeObtenido <= 60)
    else
        PuntajeValidoParcial := false;   
end;

{Calculo total de puntos }
function CalcularTotalPuntos(modalidad : char; parcial1, parcial2: real; cuestionarios: integer): real;
begin
    if (modalidad = PRESENCIAL) then
        CalcularTotalPuntos := parcial1 + parcial2 + cuestionarios
    else 
        CalcularTotalPuntos := parcial1 + parcial2;   
end;

{ Puntos obtenidos en cuestionarios }
procedure LeerPuntosCuestionarios(var puntosCuestionarios: integer; var error: char);
var cont, nota: integer;
begin
    puntosCuestionarios := 0;
    error := NO_ERROR;
    cont := 0;

    read(nota);
    while (nota <> FINALIZADOR) do 
    begin
        cont := cont + 1;
        if cont > 3 then 
            begin
                error := CANTIDAD_INCORRECTA_CUESTIONARIOS; 
                puntosCuestionarios := 0;
            end 
        else if (nota < 0) or (nota > 4) then 
            begin
                error := RANGO_INCORRECTO_CUESTIONARIOS; 
                puntosCuestionarios := 0;
            end 
        else 
            puntosCuestionarios := puntosCuestionarios + nota;
        read(nota);
    end;
end;









