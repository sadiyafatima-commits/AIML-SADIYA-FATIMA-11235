% Graph
edge(a, b).
edge(a, c).
edge(b, d).
edge(b, e).
edge(c, f).
edge(d, g).

% DFS
dfs(Start, Goal, Path) :-
    dfs_path(Start, Goal, [Start], RevPath),
    reverse(RevPath, Path).

dfs_path(Goal, Goal, Visited, Visited).

dfs_path(Current, Goal, Visited, Path) :-
    edge(Current, Next),
    \+ member(Next, Visited),
    dfs_path(Next, Goal, [Next|Visited], Path).

% Query:
% ?- dfs(a, g, Path).