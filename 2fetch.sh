#!/bin/sh

. /etc/os-release 2>/dev/null || { PRETTY_NAME="Unknown"; ID=""; }

# --Лого--
case "$ID" in
 arch)     L='
      /\
     /  \
    /\   \
   /      \
  /   ,,   \   
 /   |  |  -\
/_-``    ``-_\' ;;

 debian)   L='
   ____
 /   _  \
|   /    |
 \  \ __/
  -_
    --__' ;;

 ubuntu)   L='
        _
    ---(_)
 _/  ---  \
(_) |   |
  \  --- _/
     ---(_)' ;;

 fedora)   L='
      _____
     /   __)
     |  /
  ___|  |___
 /          \
 \____  ____/
      |  |
      \__/' ;;

 alpine)   L='
    /\ /\
   // \  \
  //   \  \
 ///    \  \
//       \  \' ;;

 *)        L='  *   \n ***  \n  *   ' ;; 
esac

# --Информация--
kernel=$(uname -r)
host=$(hostname 2>/dev/null || cat /proc/sys/kernel/hostname)
user=${USER:-$(id -un)}
uptime=$(awk '{h=int($1/3600); m=int(($1%3600)/60); printf "%dh %dm", h, m}' /proc/uptime 2>/dev/null)
ram=$(awk '/MemTotal/{t=$2} /MemAvailable/{a=$2} END{if(t)printf "%.1fG / %.1fG", (t-a)/1048576, t/1048576}' /proc/meminfo 2>/dev/null)


# --Вывод--
printf "$L \n\n" 2>/dev/null
printf '  %s\n' "$PRETTY_NAME"
printf '  %s@%s\n' "$user" "$host"
printf '  kernel: %s\n' "$kernel"
printf '  uptime: %s\n' "$uptime"
printf '  RAM: %s\n' "$ram"
