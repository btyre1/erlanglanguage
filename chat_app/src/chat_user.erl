-module(chat_user).
-export([start/2, loop/1]).

start(Username, ServerPid) ->
    UserPid = spawn(?MODULE, loop, [Username]),
    ServerPid ! {register, Username, UserPid},  
    io:format("User ~p started.~n", [Username]),
    UserPid.

loop(Username) ->
    receive
        {message, From, Text} ->
            io:format("[~p] Message from ~p: ~s~n", [Username, From, Text]),
            loop(Username);
        stop ->
            io:format("[~p] Stopping.~n", [Username])
    end.