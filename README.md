# TWRP for Realme GT7 CN (RMX6688)

基于 [alzalamah/twrp-tree-for-Realme-GT7-cn-RMX6688-](https://github.com/alzalamah/twrp-tree-for-Realme-GT7-cn-RMX6688-) 设备树，
补入从本机原厂 `boot.img` 提取的 kernel (6.6.118-android15, lz4_legacy) 与 DTB，
使用 [TWRP-Test twrp-16.0](https://github.com/TWRP-Test/platform_manifest_twrp_aosp) (Android 16 / GUI2) 通过 GitHub Actions 编译。

## 构建
Actions -> "Build TWRP for RMX6688" -> Run workflow。产物为 `boot.img` / `vendor_boot.img`。

## 刷入
设备为 A/B + recovery-as-boot；请先解禁 vbmeta 再用 fastboot 刷入对应镜像。
刷机有风险，请先备份原厂 `boot` / `vendor_boot` / `vbmeta` 分区。
