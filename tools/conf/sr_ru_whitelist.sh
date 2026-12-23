CONFNAME="sr_ru_whitelist.conf"
cp source/general-template.conf conf/General.tmp
sed -i "s|^update-url =.*|update-url = https://cdn.jsdelivr.net/gh/akaUNik/shadowrocket-configuration-file@main/conf/${CONFNAME}|" conf/General.tmp
sed -i 's|^dns-server =.*|dns-server = system|' conf/General.tmp

{
  cat conf/General.tmp
  echo "# Выборочные правила маршрутизации"
  echo "[Rule]"
  echo "RULE-SET,https://raw.githubusercontent.com/akaUNik/shadowrocket-configuration-file/main/rules/whitelist_ips.list,DIRECT"
  echo "RULE-SET,https://raw.githubusercontent.com/akaUNik/shadowrocket-configuration-file/main/rules/whitelist_domains.list,DIRECT"
  echo "FINAL,PROXY"
} > conf/${CONFNAME}

sed -i "1s/^/# @misha-tgshv, built on $(TZ=\"Asia/Novokuznetsk\" date)\n/" conf/${CONFNAME}
rm conf/General.tmp
