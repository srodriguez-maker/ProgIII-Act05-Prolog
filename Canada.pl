% Grafo de ciudades de Canada usando estructuras y listas

% Estructura: ciudad(Nombre, [conexion(Destino, Costo), ...])
ciudad(vancouver, [conexion(edmonton, 16), conexion(calgary, 13)]).
ciudad(calgary,   [conexion(edmonton, 4),  conexion(regina, 14)]).
ciudad(edmonton,  [conexion(saskatoon, 12)]).
ciudad(saskatoon, [conexion(calgary, 9),   conexion(winnipeg, 20)]).
ciudad(regina,    [conexion(saskatoon, 7), conexion(winnipeg, 4)]).
ciudad(winnipeg,  []).

% Predicado auxiliar para extraer conexiones de la lista
arista(Origen, Destino, Costo) :-
    ciudad(Origen, Lista),
    member(conexion(Destino, Costo), Lista).

% 1. Verificar si un nodo tiene aristas de salida
tiene_aristas(X) :-
    ciudad(X, [_|_]).

% 2. Costo de ir de X a Z pasando por Y
costo_pasando_por(X, Y, Z, CostoTotal) :-
    arista(X, Y, C1),
    arista(Y, Z, C2),
    CostoTotal is C1 + C2.

% 3. Verificar si existe conexion directa o indirecta entre dos ciudades
puede_viajar(Origen, Destino) :-
    ruta(Origen, Destino, [Origen]).

ruta(X, Y, _) :-
    arista(X, Y, _).

ruta(X, Y, Visitados) :-
    arista(X, Intermedio, _),
    \+ member(Intermedio, Visitados),
    ruta(Intermedio, Y, [Intermedio | Visitados]).
