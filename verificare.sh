#!/bin/bash

functie() {
    nslookup "$1" "$3" | grep -qw "$2" || echo "Bogus IP for $1 in /etc/hosts!"
}

cat /etc/hosts | while read ip nume rest
do
    [[ -z "$ip" || "$ip" == \#* ]] && continue
    functie "$nume" "$ip" 8.8.8.8
done
echo `ping -c 3 google.com`
