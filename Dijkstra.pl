edge(a, b, 3).
edge(a, c, 5).
edge(b, c, 2).
edge(b, d, 6).
edge(c, d, 2).

find_a_path(Start, End, Weight, [Start, End], _) :-
    edge(Start, End, Weight).
find_a_path(Start, End, Weight, [Start|Path], Visited) :-
    \+ member(Start, Visited),
    edge(Start, Node, Weight1),
    find_a_path(Node, End, Weight2, Path, [Start|Visited]),
    Weight is Weight1 + Weight2.
:-dynamic(solution/2).
shortest_path(Start, End, Weight, Path) :-
    \+ solution(_, _),
    find_a_path(Start, End, Weight1, Path1, []),
    assertz(solution(Weight1, Path1)),
    !, shortest_path(Start, End, Weight, Path).
shortest_path(Start, End, _, _) :-
    find_a_path(Start, End, Weight1, Path1, []),
    solution(Weight2, Path2),
    Weight1 < Weight2,
    retract(solution(Weight2, Path2)),
    asserta(solution(Weight1, Path1)),
    fail.
shortest_path(_, _, Weight, Path) :-
    solution(Weight, Path),
    retract(solution(Weight, Path)).
