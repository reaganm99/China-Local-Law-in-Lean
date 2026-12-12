# 十堰市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **549 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [十堰市住宅小区物业服务与管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3)

索引公布日 2025-12-08。

> 第六十条　本条例自2026年3月1日起施行。

[第 60 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [十堰市住宅小区物业服务与管理条例](原文/十堰市住宅小区物业服务与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3) | 60 | [60](施行日期.lean#L1) |
| [十堰市中心城区山体保护条例](原文/十堰市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166) | 37 | — |
| [十堰市人民代表大会及其常务委员会立法条例](原文/十堰市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3) | 57 | — |
| [十堰市农业面源污染防治条例](原文/十堰市农业面源污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591) | 38 | — |
| [十堰市恐龙地质遗迹保护条例](原文/十堰市恐龙地质遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131) | 30 | — |
| [十堰市户外广告和招牌设置管理条例](原文/十堰市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65) | 44 | — |
| [十堰市扬尘污染防治条例](原文/十堰市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158) | 42 | — |
| [十堰市文明行为促进条例](原文/十堰市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7) | 55 | — |
| [十堰市武当山古建筑群保护条例](原文/十堰市武当山古建筑群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3) | 30 | — |
| [十堰市燃气安全管理条例](原文/十堰市燃气安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70) | 51 | — |
| [十堰市生态文明建设条例](原文/十堰市生态文明建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c) | 62 | — |
| [十堰市社会保障卡一卡通服务管理条例](原文/十堰市社会保障卡一卡通服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784) | 19 | — |
| [十堰市绿松石资源保护条例](原文/十堰市绿松石资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74) | 24 | — |
