last_change() {
  local url="https://api.github.com/repos/$1/commits?path=$2&page=1&per_page=1"
  local auth=()
  if [[ -n ${GH_TOKEN:-} ]]; then
    auth=(-H "Authorization: Bearer $GH_TOKEN")
  fi
  curl -fsS --retry 3 --max-time 90 "${auth[@]}" "$url" |
    jq -er '.[0].commit.committer.date | strings | split("T")[0]'
}

YT_MODULE_DATE=$(last_change YanbingJiang/Shadowrocket_diy_rules Modules/YT-Premium-V1.module)
YT_SCRIPT_DATE=$(last_change Maasea/sgmodule Script/Youtube/youtube.response.js)
curl -fsSL --retry 3 --max-time 90 https://raw.githubusercontent.com/YanbingJiang/Shadowrocket_diy_rules/refs/heads/main/Modules/YT-Premium-V1.module \
  | sed -E 's/captionLang:zh-Hans/captionLang:off/g; s/lyricLang:zh-Hans/lyricLang:off/g' \
  | sed "1i# Last modified youtube.response.js: ${YT_SCRIPT_DATE}" \
  | sed "1i# Last modified YT-Premium-V1: ${YT_MODULE_DATE}" > modules/YT-Premium-V1-RU.module
