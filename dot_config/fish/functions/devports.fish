function devports --description 'List listening TCP ports >= 1024'
    if command -q lsof
        echo "PORT   PID     PROCESS"
        lsof -iTCP -sTCP:LISTEN -n -P 2>/dev/null | awk 'NR>1 {
      split($9, a, ":");
      port = a[length(a)];
      if (port >= 1024) printf "%-6s %-7s %s\n", port, $2, $1
    }' | sort -nu
    else if command -q ss
        echo "PORT   PROCESS"
        ss -tlnp 2>/dev/null | awk 'NR>1 {
      split($4, a, ":");
      port = a[length(a)];
      if (port >= 1024) printf "%-6s %s\n", port, $6
    }' | sort -nu
    else
        echo "Error: Neither lsof nor ss is installed." >&2
        return 1
    end
end
