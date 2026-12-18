extproc sh

d=$(dirname "$0" | tr '\\' /)

n=conf.sh
test -f "$d/$n." || { echo "\`$d/$n' not found !!!"; exit 1; }

export ac_executable_extensions=".exe"

export RANLIB="echo"
export AR="emxomfar"

opts=""

eval '"$d/$n"' $opts '"$@" 2>&1 | tee "$(basename "$n.log")"'
rc=${PIPESTATUS[0]}

if [ "$rc" == "0" ] ; then
  [ -f "$d/mk.cmd" ] && cp "$d/mk.cmd" .
  [ -f "$d/mkc.cmd" ] && cp "$d/mkc.cmd" .
  [ -f "$d/mki.cmd" ] && cp "$d/mki.cmd" .
  [ -f "$d/chk.cmd" ] &&  cp "$d/chk.cmd" .
fi

exit $rc
