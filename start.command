#!/bin/bash
# 더블클릭하면 이 폴더를 http://localhost:8777 로 띄우고 브라우저를 연다.
# (file:// 로 바로 열었을 때 마이크 권한이 막히는 브라우저용. 창을 닫으면 서버도 꺼진다)
cd "$(dirname "$0")"
PORT=8777
( sleep 1; open "http://localhost:$PORT/index.html" ) &
python3 -m http.server $PORT
