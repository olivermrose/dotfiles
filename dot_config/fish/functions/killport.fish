function killport --description 'Kill process(es) listening on a port'
    if test -z "$argv[1]"
        echo "Usage: killport <port>"
        return 1
    end

    set -l pids (lsof -t -i :"$argv[1]" 2>/dev/null)

    if test (count $pids) -eq 0
        echo "No process running on port $argv[1]"
        return 0
    end

    # Attempt graceful termination first; fall back to SIGKILL if needed
    kill $pids 2>/dev/null; or kill -9 $pids 2>/dev/null
    echo "Killed process(es) on port $argv[1]: $pids"
end
