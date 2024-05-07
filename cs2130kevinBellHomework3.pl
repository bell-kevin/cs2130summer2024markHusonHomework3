% Kevin Bell
% Homework 3
% CS 2130
% Dr. Mark Huson
% File: cs2130kevinBellHomework3.pl
% Program - Propositional and Predicate Logic Using Prolog

% Facts
flight(dgz, qyy).
flight(dgz, azi).
flight(qyy, csi).
flight(azi, tva).
flight(csi, ppg).
flight(tva, brw).
flight(brw, csi).

% Rules
route(Orig, Dest, Stops) :-
    route(Orig, Dest, 0, Stops, Cities),
    write('Cities: '), write(Cities),nl. 
route(Orig, Dest, S, Stops, [Orig|Cities]) :-
    flight(Orig, Dest),
    Stops is S,
    Cities = [Dest]. %,
   % write('Cities: '), write([Orig, Dest]), nl.
route(Orig, Dest, S1, Stops, [Orig|Cities]) :-
    flight(Orig, Transit),
    S2 is S1 + 1,
    route(Transit, Dest, S2, Stops, Cities). %,
    %write('Cities: '), write([Orig|Cities]), nl.

% Direct flight rule
direct_flight(Orig, Dest, Stops) :-
    flight(Orig, Dest),
    Stops is 0.
