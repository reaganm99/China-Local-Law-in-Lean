# 孝感市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **604 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [孝感市农村公路养护管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59)

索引公布日 2026-08-13。

> 第三十四条　本条例自2026年11月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [孝感市农村公路养护管理条例](原文/孝感市农村公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59) | 34 | [34](施行日期.lean#L1) |
| [孝感市人民代表大会及其常务委员会立法条例](原文/孝感市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc) | 64 | — |
| [孝感市住宅小区物业管理条例](原文/孝感市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681) | 51 | — |
| [孝感市停车场建设和管理条例](原文/孝感市停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6) | 38 | — |
| [孝感市城乡规划条例](原文/孝感市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842) | 65 | — |
| [孝感市城市综合管理条例](原文/孝感市城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c) | 60 | — |
| [孝感市城市绿化条例](原文/孝感市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162) | 33 | — |
| [孝感市府澴河流域保护条例](原文/孝感市府澴河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e) | 52 | — |
| [孝感市文明行为促进条例](原文/孝感市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7) | 41 | — |
| [孝感市既有住宅加装电梯条例](原文/孝感市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75) | 31 | — |
| [孝感市海绵城市建设管理条例](原文/孝感市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069) | 35 | — |
| [孝感市电动自行车管理条例](原文/孝感市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e) | 32 | — |
| [孝感市饮用水水源保护条例](原文/孝感市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9) | 36 | — |
| [孝感麻糖米酒保护和发展条例](原文/孝感麻糖米酒保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542) | 32 | — |
