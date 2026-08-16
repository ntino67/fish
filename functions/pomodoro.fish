function pomodoro
    set work_mins 25
    set short_break 5
    set long_break 15
    set cycles 4

    for i in (seq 1 $cycles)
        _pomo_timer (math "$work_mins * 60") "🍅 Pomodoro $i/$cycles — WORK"
        if test $i -eq $cycles
            _pomo_timer (math "$long_break * 60") "🎉 LONG BREAK"
        else
            _pomo_timer (math "$short_break * 60") "☕ SHORT BREAK"
        end
    end
    echo "✅ Full set complete!"
    paplay /usr/share/sounds/freedesktop/stereo/complete.oga
end

function _pomo_timer
    set secs $argv[1]
    set label $argv[2]
    while test $secs -gt 0
      printf "\r%s — %02d:%02d remaining" $label (math -s0 "$secs / 60") (math -s0 "$secs % 60")
      sleep 1
      set secs (math "$secs - 1")    
    end
    printf "\r%s — ✅ DONE!                    \n" $label
    paplay /usr/share/sounds/freedesktop/stereo/complete.oga
    notify-send "⏱ Pomodoro" $label
end
