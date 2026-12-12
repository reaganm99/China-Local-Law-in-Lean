# 玉树藏族自治州地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **431 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [玉树藏族自治州无废城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8)

索引公布日 2026-10-10。

> 第五十条　本条例自2026年11月1日起施行。

[第 50 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [玉树藏族自治州无废城市建设促进条例](原文/玉树藏族自治州无废城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8) | 50 | [50](施行日期.lean#L1) |
| [玉树藏族自治州人民代表大会及其常务委员会立法条例](原文/玉树藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b) | 62 | — |
| [玉树藏族自治州传统村落保护条例](原文/玉树藏族自治州传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30) | 49 | — |
| [玉树藏族自治州促进藏医药发展条例](原文/玉树藏族自治州促进藏医药发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0) | 49 | — |
| [玉树藏族自治州国际生态旅游目的地建设促进条例](原文/玉树藏族自治州国际生态旅游目的地建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563) | 49 | — |
| [玉树藏族自治州城镇管理条例](原文/玉树藏族自治州城镇管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c) | 79 | — |
| [玉树藏族自治州水资源保护条例](原文/玉树藏族自治州水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace) | 43 | — |
| [玉树藏族自治州石刻文化保护管理条例](原文/玉树藏族自治州石刻文化保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b) | 26 | — |
| [玉树藏族自治州野生动物保护条例](原文/玉树藏族自治州野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d) | 24 | — |
