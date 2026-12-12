# 忻州市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **30 件**。其中 24 件合计 **847 条**，6 件条数待核。已开始 9 件，含 8 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [忻州市食品小作坊小经营店和小摊点服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72)

索引公布日 2026-04-20。

> 第二十二条　本条例自2026年5月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [忻州市五台山风景名胜区条例](原文/忻州市五台山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061) | 39 | [第 34 条 · 罚款区间](数值规则.lean#L11) |
| [忻州市代县历史文化名城保护条例](原文/忻州市代县历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913) | 28 | [第 25 条 · 罚款区间](数值规则.lean#L27) |
| [忻州市地方立法条例](原文/忻州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9) | 71 | [第 60 条 · 期限余量](数值规则.lean#L40) |
| [忻州市家政服务条例](原文/忻州市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L53) |
| [忻州市户外广告设施和招牌设置管理条例](原文/忻州市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783) | 44 | [第 18 条 · 期限余量](数值规则.lean#L66) |
| [忻州市电动车管理条例](原文/忻州市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9) | 48 | [第 15 条 · 期限余量](数值规则.lean#L79) |
| [忻州市节约用水条例](原文/忻州市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20) | 29 | [第 27 条 · 罚款区间](数值规则.lean#L92) |
| [忻州市长城保护条例](原文/忻州市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L105) |
| [忻州市食品小作坊小经营店和小摊点服务促进条例](原文/忻州市食品小作坊小经营店和小摊点服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72) | 22 | [22](施行日期.lean#L1) |
| [忻州市乡村人居环境治理促进条例](原文/忻州市乡村人居环境治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9) | 36 | — |
| [忻州市亚高山草甸保护条例](原文/忻州市亚高山草甸保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4) | 25 | — |
| [忻州市人民代表大会常务委员会议事规则](原文/忻州市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8) | 57 | — |
| [忻州市人民代表大会议事规则](原文/忻州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b) | 72 | — |
| [忻州市住宅物业管理条例](原文/忻州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f27aa960b1097) | 待核 | — |
| [忻州市佛光寺文化景观保护条例](原文/忻州市佛光寺文化景观保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d) | 32 | — |
| [忻州市养犬管理条例](原文/忻州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016998db85de68db) | 待核 | — |
| [忻州市农村自建房屋管理条例](原文/忻州市农村自建房屋管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34) | 24 | — |
| [忻州市地热水资源保护条例](原文/忻州市地热水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011) | 31 | — |
| [忻州市大气污染防治条例](原文/忻州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747aef1f3112e6) | 待核 | — |
| [忻州市文明行为促进条例](原文/忻州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe53a696475d) | 待核 | — |
| [忻州市有机旱作农业发展促进条例](原文/忻州市有机旱作农业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f) | 24 | — |
| [忻州市机动车停车管理条例](原文/忻州市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e) | 29 | — |
| [忻州市杂粮产业发展促进条例](原文/忻州市杂粮产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0) | 26 | — |
| [忻州市法兰产业发展促进条例](原文/忻州市法兰产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e) | 33 | — |
| [忻州市温泉康养产业发展促进条例](原文/忻州市温泉康养产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490) | 34 | — |
| [忻州市滹沱河流域生态修复与保护条例](原文/忻州市滹沱河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e008b0fb9059a) | 待核 | — |
| [忻州市电梯安全管理条例](原文/忻州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfcbc07d10512) | 待核 | — |
| [忻州市社区医疗服务促进条例](原文/忻州市社区医疗服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2) | 26 | — |
| [忻州市静乐汾河川国家湿地公园保护条例](原文/忻州市静乐汾河川国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d) | 26 | — |
| [忻州市黄酒产业发展促进条例](原文/忻州市黄酒产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5) | 27 | — |
