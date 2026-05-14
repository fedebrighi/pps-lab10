 % search(Elem , List)
 
search(X , cons(X , _)).
search(X , cons(_ , Xs)) :- search(X , Xs).

% search2(Elem , List)
% looks for two consecutive occurrences of Elem

search2(X , cons(X , cons (X , _))) .
search2(X , cons(_ , Xs )) :- search2(X , Xs).

% search_two(Elem, List)
% looks for two occurrences of Elem with any element in between!

search_two(X, cons(X, cons(_, cons(X,_)))).
search_two(X, cons(_, Xs)) :- search_two(X, Xs).

% search_anytwo(Elem, List)
% lools for any Elem that occurs two times, anywhere

search_anytwo(X, cons(X, Xs)) :- search(X, Xs).
search_anytwo(X, cons(_, Xs)) :- search_anytwo(X, Xs).

% size(List, Size)
% Size will contain the number of element in List, written using notations zero, s(zero), s(s(zero))...

size(nil, zero).
size(cons(_, Xs), s(S)):- size(Xs, S).

% sum_list(List, Sum)

sum(X, zero, X).
sum(X, s(Y), s(Z)) :- sum(X, Y, Z).
sum_list(nil, zero).
sum_list(cons(V, Xs), S):- sum_list(Xs, S1), sum(V, S1, S).

% count(List, Element, NOccurences)
% it uses count(List, Element, NOccurrencesSoFar, NOccurrences)

count(List, E, N) :- count(List, E, zero, N).
count(nil, E, N, N).
count(cons(E, L), E, N, M) :- count(L, E, s(N), M).
count(cons(E, L), E2, N, M) :- E \= E2, count(L, E2, N, M).

% max(List, Max)
% Max is the biggest element in List
% Suppose the list has at least one element


bigger(s(_), zero).
bigger(s(X), s(Y)) :- bigger(X, Y).

smaller(zero, s(_)).
smaller(s(X), s(Y)) :- smaller(X, Y).

max(cons(H, T), Max) :- max(T, H, Max).
max(nil, TempMax, TempMax).
max(cons(H,T), TempMax, Max) :- bigger(H, TempMax), max(T, H, Max).
max(cons(H,T), TempMax, Max) :- smaller(H, TempMax), max(T, TempMax, Max).
max(cons(H,T), TempMax, Max) :- H = TempMax, max(T, TempMax, Max).

% min-max(List, Min, Max)
% Min is the smallest element in the list
% Max is the biggest element in the list
% Suppose the list has at least one element

minmax(cons(H, T), Min, Max) :- minmax(T, H, H, Min, Max).
minmax(nil, TempMin, TempMax, TempMin, TempMax).
minmax(cons(H,T), TempMin, TempMax, Min, Max) :- smaller(H, TempMin), minmax(T, H, TempMax, Min, Max).
minmax(cons(H,T), TempMin, TempMax, Min, Max) :- bigger(H, TempMax), minmax(T, TempMin, H, Min, Max).
minmax(cons(H,T), TempMin, TempMax, Min, Max) :- H = TempMin, minmax(T, TempMin, TempMax, Min, Max).
minmax(cons(H,T), TempMin, TempMax, Min, Max) :- H = TempMax, minmax(T, TempMin, TempMax, Min, Max).
minmax(cons(H,T), TempMin, TempMax, Min, Max) :- bigger(H, TempMin), smaller(H, TempMax), minmax(T, TempMin, TempMax, Min, Max).

% all_bigger(List1, List2)
% all elements in List1 are bigger then those in List2, 1 by 1

all_bigger(nil, nil).
all_bigger(cons(H1, T1), cons(H2, T2)) :- bigger(H1, H2), all_bigger(T1, T2).

% sublist(List1, List2)
% List1 should contain elements all also in List2

sublist(nil, _).
sublist(cons(H1, T1), List2) :- search(H1, List2), sublist(T1, List2).

% seq(N, E, List) --> List is cons(E, cons(....,cons(e,Nil)) with size N
% example: seq(s(s(s(zero))), a, cons(a, cons(a, cons(a,nil))).

seq(zero, _, nil).
seq(s(N), E, cons(E, T)) :- seq(N, E, T).

% seqR(N, List)

seqR(zero, nil).
seqR(s(N), cons(s(N), T)) :- seqR(N, T).

% seqR2(N, List) --> is cons(0, cons(1m cons(...., cons(N-1, nil))))

last(nil, E, cons(E, nil)).
last(cons(H, T), E, cons(H, T2)) :- last(T, E, T2).

seqR2(zero, nil).
seqR2(s(N), List) :- seqR2(N, T), last(T, N, List).

