# 郴州市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **407 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [郴州市翠江保护若干规定](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7)

索引公布日 2025-12-18。

> 第十三条　本规定自2026年5月1日起施行。

[第 13 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [郴州市翠江保护若干规定](原文/郴州市翠江保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7) | 13 | [13](施行日期.lean#L1) |
| [郴州市人民代表大会及其常务委员会制定地方性法规条例](原文/郴州市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565) | 51 | — |
| [郴州市农村村民住房建设管理条例](原文/郴州市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390) | 28 | — |
| [郴州市历史文化名城名镇名村保护条例](原文/郴州市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299) | 39 | — |
| [郴州市城区养犬管理条例](原文/郴州市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea) | 30 | — |
| [郴州市城区农贸市场管理条例](原文/郴州市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0) | 40 | — |
| [郴州市城市市容环境卫生管理条例](原文/郴州市城市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23) | 35 | — |
| [郴州市居家养老服务条例](原文/郴州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b) | 31 | — |
| [郴州市房屋安全管理条例](原文/郴州市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a) | 54 | — |
| [郴州市文明行为促进条例](原文/郴州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97) | 38 | — |
| [郴州市苏仙岭—万华岩风景名胜区保护条例](原文/郴州市苏仙岭—万华岩风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8) | 41 | — |
| [郴州野外用火管理若干规定](原文/郴州野外用火管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4b00a0620808) | 7 | — |
