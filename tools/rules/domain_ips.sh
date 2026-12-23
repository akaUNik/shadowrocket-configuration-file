while read -r domain || [[ -n $domain ]]; do
  [[ -z $domain || $domain == \#* ]] && continue
  if ! answer=$(dig +short +tries=2 +time=3 "$domain"); then
    echo "Не удалось получить ответ DNS для $domain" >&2
    continue
  fi
  awk '/^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/ { print; exit }' <<< "$answer"
done < source/domains.list > rules/domain_ips.list
