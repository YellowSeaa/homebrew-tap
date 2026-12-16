# YellowSeaa · Homebrew Tap

这里是 [DiskSee](https://github.com/YellowSeaa/DiskSee) 项目维护的 Homebrew 安装源。支持 macOS 14 及以上版本，适用于 Apple 芯片和 Intel Mac。

## 安装 · Install

```sh
brew install --cask yellowseaa/tap/disksee
```

打开「应用程序」中的 DiskSee，在菜单栏找到硬盘图标。安装包使用临时签名，未经 Apple 公证，首次打开可能会被 macOS 拦截。请先核对[发布来源](https://github.com/YellowSeaa/DiskSee/releases/latest)，再参考 [Apple 的说明](https://support.apple.com/zh-cn/102445)。如果已手动安装，请先退出旧版并移走旧的应用，避免保留两份。

This third-party tap installs the universal Mac app from [DiskSee releases](https://github.com/YellowSeaa/DiskSee/releases). Homebrew checks the ZIP against the SHA-256 pinned in the [cask](Casks/disksee.rb). The app is ad hoc signed and has not been notarized by Apple. Review [Apple’s guidance](https://support.apple.com/102445) if macOS blocks first launch.

## 更新 · Upgrade

先退出正在运行的 DiskSee。Quit DiskSee before upgrading.

```sh
brew update
brew upgrade --cask yellowseaa/tap/disksee
```

## 卸载 · Uninstall

```sh
brew uninstall --cask yellowseaa/tap/disksee
```

普通卸载会保留设置、异常记录和已保存的本机活动数据。卸载时加上 `--zap` 会一并删除这些数据。

A normal uninstall keeps preferences, incidents and saved activity. Adding `--zap` removes that data as well.

[MIT License](LICENSE)
