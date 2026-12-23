YT_MODULE_DATE=$(curl -fsSL --retry 3 --max-time 90 "https://api.github.com/repos/YanbingJiang/Shadowrocket_diy_rules/commits?path=Modules/YT-Premium-V1.module&page=1&per_page=1" | jq -r '.[0].commit.committer.date' | cut -d'T' -f1)
YT_SCRIPT_DATE=$(curl -fsSL --retry 3 --max-time 90 "https://api.github.com/repos/Maasea/sgmodule/commits?path=Script/Youtube/youtube.response.js&page=1&per_page=1" | jq -r '.[0].commit.committer.date' | cut -d'T' -f1)
curl -fsSL --retry 3 --max-time 90 https://raw.githubusercontent.com/YanbingJiang/Shadowrocket_diy_rules/refs/heads/main/Modules/YT-Premium-V1.module \
  | sed -E 's/captionLang:zh-Hans/captionLang:off/g; s/lyricLang:zh-Hans/lyricLang:off/g' \
  | sed "1i# Last modified youtube.response.js: ${YT_SCRIPT_DATE}" \
  | sed "1i# Last modified YT-Premium-V1: ${YT_MODULE_DATE}" > modules/YT-Premium-V1-RU.module
