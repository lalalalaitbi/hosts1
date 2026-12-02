#!/bin/bash

cat /etc/hosts | while read ip nume rest
do
    [[ -z "$ip" || "$ip" == \#* ]] && continue
    nslookup "$nume" 8.8.8.8 | grep -qw "$ip" || echo "Bogus IP for $nume in /etc/hosts!"
done
