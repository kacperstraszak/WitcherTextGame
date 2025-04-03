:- dynamic health/1, gold/1, reputation/1.

health(100).
gold(15).
reputation(0).

update_health(Change) :-
    health(Current),
    New is max(0, Current + Change),
    retract(health(Current)),
    assert(health(New)).

update_gold(Change) :-
    gold(Current),
    New is max(0, Current + Change),
    retract(gold(Current)),
    assert(gold(New)).

update_reputation(Change) :-
    reputation(Current),
    New is Current + Change,
    retract(reputation(Current)),
    assert(reputation(New)).

random_between(Min, Max, Value) :-
    Value is Min + random(Max - Min + 1).