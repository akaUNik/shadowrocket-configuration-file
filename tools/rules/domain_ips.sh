while read -r domain || [[ -n $domain ]]; do
  [[ -z $domain || $domain == \#* ]] && continue
  dig +short +tries=2 +time=3 "$domain" |
    awk '/^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/ && !seen++ { print }'
done < source/domains.list > rules/domain_ips.list
