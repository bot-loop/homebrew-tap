# bot-loop/tap

[깨비(Kkaebi)](https://github.com/bot-loop/kkaebi) 터미널의 Homebrew tap입니다.

## 설치

```sh
brew tap bot-loop/tap
brew trust --tap bot-loop/tap   # Homebrew 7부터 바깥 tap은 신뢰 등록이 필요합니다
brew install --cask kkaebi      # brew install kkaebi 도 같습니다
```

- `/Applications/Kkaebi.app`에 들어가고, `kkaebi`·`btctl` 명령도 연결됩니다. Spotlight·Alfred에서 찾을 수 있습니다.
- 0.137.0부터 Developer ID 서명과 Apple 공증을 거쳐, 처음 열 때도 바로 열립니다.
- Apple Silicon(arm64), macOS 14 이상.
- 올리기: `brew upgrade --cask kkaebi`
- 소스에서 빌드하려면 저장소의 `scripts/bundle-macos.sh --install`을 씁니다. 전에 있던 소스 빌드 formula `kkaebi`는 0.136.0 뒤에 없앴습니다(깔아 두었다면 `brew uninstall --formula kkaebi` 뒤 위 명령으로).

2026-12-23에 이 저장소를 `dj258255`에서 `bot-loop` 조직으로 옮겼습니다. 그 전에 옛 주소로 받았으면 그대로 써도 됩니다(GitHub가 옛 주소를 넘겨 줍니다).
