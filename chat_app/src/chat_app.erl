-module(chat_app).
-export([start/0, handle_requests/1, send_message/4, stop/1]).

start() ->
    spawn(?MODULE, handle_requests, [[]]).

handle_requests(Users) ->
    receive
        {register, Username, Pid} ->
            io:format("User ~p joined the chat.~n", [Username]),
            NewUsers = [{Username, Pid} | Users],
            handle_requests(NewUsers);

        {send, From, To, Message} ->
            case lists:keyfind(To, 1, Users) of
                {To, ToPid} ->
                    ToPid ! {message, From, Message},
                    handle_requests(Users);
                false ->
                    io:format("User ~p not found.~n", [To]),
                    handle_requests(Users)
            end;

        stop ->
            io:format("Server stopped.~n"),
            ok
    end.

send_message(ServerPid, From, To, Message) ->
    ServerPid ! {send, From, To, Message}.

stop(ServerPid) ->
    ServerPid ! stop.