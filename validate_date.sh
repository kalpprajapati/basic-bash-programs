#!/bin/bash

echo "Enter date (DD-MM-YYYY):"
read d

day=$(echo $d | cut -d- -f1)
month=$(echo $d | cut -d- -f2)
year=$(echo $d | cut -d- -f3)

case $month in
    1|3|5|7|8|10|12)
        max=31
        ;;
    4|6|9|11)
        max=30
        ;;
    2)
        # Leap year check
        if (( ($year % 4 == 0 && $year % 100 != 0) || $year % 400 == 0 ))
        then
            max=29
        else
            max=28
        fi
        ;;
    *)
        echo "Invalid Date"
        exit
        ;;
esac

if [[ $day -ge 1 && $day -le $max ]]; then
    echo "Valid Date"
else
    echo "Invalid Date"
fi

:'  #Output: 
Asus@LAPTOP-GJ3U1JF5 MINGW64 ~/OneDrive/Desktop/Kalp/Bash_Scripting (main)
$ ./validate_date.sh
Enter date (DD-MM-YYYY):
16-9-2024
Valid Date

Asus@LAPTOP-GJ3U1JF5 MINGW64 ~/OneDrive/Desktop/Kalp/Bash_Scripting (main)
$ ./validate_date.sh
Enter date (DD-MM-YYYY):
45-9-2024
Invalid Date'
