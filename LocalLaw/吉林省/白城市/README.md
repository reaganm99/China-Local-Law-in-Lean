# 白城市地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **545 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [白城市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4)

索引公布日 2026-03-27。

> 第三十六条　本条例自2026年5月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [白城市农村人居环境治理条例](原文/白城市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f) | 50 | [第 46 条 · 罚款区间](数值规则.lean#L11) |
| [白城市农村道路交通安全管理条例](原文/白城市农村道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed) | 24 | [第 21 条 · 期限余量](数值规则.lean#L24) |
| [白城市农贸市场管理条例](原文/白城市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78) | 23 | [第 21 条 · 罚款区间](数值规则.lean#L39) |
| [白城市反餐饮浪费条例](原文/白城市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc) | 23 | [第 19 条 · 罚款区间](数值规则.lean#L52) |
| [白城市城区养犬管理条例](原文/白城市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a) | 36 | [第 13 条 · 期限余量](数值规则.lean#L65) |
| [白城市城四家子城址保护条例](原文/白城市城四家子城址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L78) |
| [白城市城市公园管理条例](原文/白城市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L91) |
| [白城市城市管理条例](原文/白城市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f) | 42 | [第 32 条 · 期限余量](数值规则.lean#L104) |
| [白城市城市绿化条例](原文/白城市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505) | 40 | [第 34 条 · 罚款区间](数值规则.lean#L117) |
| [白城市居家养老服务条例](原文/白城市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4) | 36 | [36](施行日期.lean#L1) |
| [白城市市容和环境卫生管理条例](原文/白城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b) | 32 | [第 22 条 · 罚款区间](数值规则.lean#L130) |
| [白城市市政设施保护条例](原文/白城市市政设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b) | 43 | [第 34 条 · 罚款区间](数值规则.lean#L144) |
| [白城市门前责任区管理条例](原文/白城市门前责任区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce) | 18 | [第 13 条 · 罚款区间](数值规则.lean#L157) |
| [白城市乡村旅游促进条例](原文/白城市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e) | 26 | — |
| [白城市大安嫩江湾旅游区管理条例](原文/白城市大安嫩江湾旅游区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b) | 20 | — |
| [白城市文明行为促进条例](原文/白城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600) | 46 | — |
| [白城市草原生态保护条例](原文/白城市草原生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948) | 32 | — |
