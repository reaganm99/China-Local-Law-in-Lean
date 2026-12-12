# 朔州市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 21 件合计 **872 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [朔州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115)

索引公布日 2026-04-20。

> 第二十五条　本条例自2026年5月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [朔州市扬尘污染防治条例](原文/朔州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115) | 25 | [25](施行日期.lean#L1) |
| [朔州市人民代表大会代表建议、批评和意见的提出和处理办法](原文/朔州市人民代表大会代表建议、批评和意见的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db) | 33 | — |
| [朔州市人民代表大会代表议案的提出和处理办法](原文/朔州市人民代表大会代表议案的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4) | 24 | — |
| [朔州市人民代表大会常务委员会议事规则](原文/朔州市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04) | 47 | — |
| [朔州市人民代表大会议事规则](原文/朔州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042) | 79 | — |
| [朔州市住宅小区物业管理条例](原文/朔州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa) | 68 | — |
| [朔州市养犬管理条例](原文/朔州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001) | 55 | — |
| [朔州市农村自建房管理条例](原文/朔州市农村自建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e) | 28 | — |
| [朔州市固体废物污染环境防治条例](原文/朔州市固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594) | 35 | — |
| [朔州市地方立法条例](原文/朔州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810) | 75 | — |
| [朔州市城市垃圾管理条例](原文/朔州市城市垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9) | 26 | — |
| [朔州市大气污染防治条例](原文/朔州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278) | 43 | — |
| [朔州市应县佛宫寺释迦塔保护条例](原文/朔州市应县佛宫寺释迦塔保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c) | 27 | — |
| [朔州市文明行为促进条例](原文/朔州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50) | 34 | — |
| [朔州市桑干河流域生态修复与保护条例](原文/朔州市桑干河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5) | 52 | — |
| [朔州市森林资源管理条例](原文/朔州市森林资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e) | 44 | — |
| [朔州市湿地公园保护条例](原文/朔州市湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4) | 32 | — |
| [朔州市电动自行车管理条例](原文/朔州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf) | 41 | — |
| [朔州市神头泉域水资源保护条例](原文/朔州市神头泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e) | 39 | — |
| [朔州市长城及古堡保护条例](原文/朔州市长城及古堡保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55) | 28 | — |
| [朔州市饮用水水源地保护条例](原文/朔州市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d) | 37 | — |
