# 益阳市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **416 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [益阳市家政服务若干规定](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362)

索引公布日 2025-12-10。

> 第十七条　本规定自2026年2月1日起施行。

[第 17 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [益阳市家政服务若干规定](原文/益阳市家政服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362) | 17 | [17](施行日期.lean#L1) |
| [益阳市中心城区资江两岸风貌管控若干规定](原文/益阳市中心城区资江两岸风貌管控若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d) | 12 | — |
| [益阳市人民代表大会及其常务委员会制定地方性法规条例](原文/益阳市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929) | 60 | — |
| [益阳市农村村民住房建设管理条例](原文/益阳市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d) | 37 | — |
| [益阳市城市规划区山体水体保护条例](原文/益阳市城市规划区山体水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f) | 28 | — |
| [益阳市安化黑茶文化遗产保护条例](原文/益阳市安化黑茶文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448) | 28 | — |
| [益阳市扬尘污染防治条例](原文/益阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d) | 43 | — |
| [益阳市文明行为促进条例](原文/益阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a) | 36 | — |
| [益阳市机动车停车管理条例](原文/益阳市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603) | 17 | — |
| [益阳市生活垃圾分类管理条例](原文/益阳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5) | 30 | — |
| [益阳市畜禽水产养殖污染防治条例](原文/益阳市畜禽水产养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5) | 45 | — |
| [益阳市资江保护条例](原文/益阳市资江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca) | 51 | — |
| [益阳市餐饮业油烟污染防治若干规定](原文/益阳市餐饮业油烟污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc) | 12 | — |
