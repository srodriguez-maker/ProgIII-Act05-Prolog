% Base de conocimiento con estructuras y listas

% Estructura: persona(Nombre, Genero)
persona(abraham, masculino).
persona(mona, femenino).
persona(herb, masculino).
persona(homero, masculino).
persona(clancy, masculino).
persona(jacqueline, femenino).
persona(marge, femenino).
persona(patty, femenino).
persona(selma, femenino).
persona(bart, masculino).
persona(lisa, femenino).
persona(maggie, femenino).
persona(ling, femenino).

% Estructura: familia(Padre, Madre, [Hijos])
familia(abraham, mona, [herb, homero]).
familia(clancy, jacqueline, [marge, patty, selma]).
familia(homero, marge, [bart, lisa, maggie]).
familia(ninguno, selma, [ling]).

% Reglas de parentesco

padre(X, Y) :-
    familia(X, _, Hijos),
    X \= ninguno,
    member(Y, Hijos).

madre(X, Y) :-
    familia(_, X, Hijos),
    X \= ninguno,
    member(Y, Hijos).

progenitor(X, Y) :- padre(X, Y).
progenitor(X, Y) :- madre(X, Y).

hombre(X) :- persona(X, masculino).
mujer(X) :- persona(X, femenino).

abuelo(X, Y) :- progenitor(X, Z), progenitor(Z, Y), hombre(X).
abuela(X, Y) :- progenitor(X, Z), progenitor(Z, Y), mujer(X).

hermano(X, Y) :-
    familia(_, _, Hijos),
    member(X, Hijos),
    member(Y, Hijos),
    X \= Y,
    hombre(X).

hermana(X, Y) :-
    familia(_, _, Hijos),
    member(X, Hijos),
    member(Y, Hijos),
    X \= Y,
    mujer(X).

tio(X, Y) :- progenitor(Z, Y), hermano(X, Z).
tia(X, Y) :- progenitor(Z, Y), hermana(X, Z).

primo(X, Y) :-
    progenitor(P1, X),
    progenitor(P2, Y),
    (hermano(P1, P2) ; hermana(P1, P2)),
    hombre(X).

prima(X, Y) :-
    progenitor(P1, X),
    progenitor(P2, Y),
    (hermano(P1, P2) ; hermana(P1, P2)),
    mujer(X).
