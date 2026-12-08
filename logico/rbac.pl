:- encoding(utf8).
% rbac.pl — quién puede hacer qué en la app de perritos.

% hereda(R, S): el rol R está justo arriba del rol S
hereda(usuario, visitante).
hereda(moderador, usuario).
hereda(admin, moderador).

% directo(R, P): el permiso P se le dio directamente al rol R
directo(visitante, ver).
directo(usuario, registrar).
directo(moderador, analizar).
directo(admin, administrar).

% ---- los usuarios de ejemplo: uno con cada rol ----
usuario(marisol).
usuario(valery).
usuario(alma).
usuario(daniel).

rol(marisol, visitante).
rol(valery, usuario).
rol(alma, moderador).
rol(daniel, admin).

% ---- las reglas del Ejercicio 12 ----
% tiene(R, P): el rol R tiene el permiso P, propio o heredado
tiene(R, P) :- directo(R, P).
tiene(R, P) :- hereda(R, S), tiene(S, P).

% puede(U, P): el usuario U puede hacer P si su rol tiene P
puede(U, P) :- rol(U, R), tiene(R, P).

% ---- la decisión: lo que se le contesta a quien pregunta ----
% decision(+Usuario, +Permiso, -Decision)
% Decision es permitido, prohibido o no_identificado.
decision(Usuario, Permiso, Decision) :-
    (   puede(Usuario, Permiso) -> Decision = permitido
    ;   usuario(Usuario)        -> Decision = prohibido
    ;   Decision = no_identificado
    ).