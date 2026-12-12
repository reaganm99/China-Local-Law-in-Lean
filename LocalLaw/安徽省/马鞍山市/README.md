# 马鞍山市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **583 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [马鞍山市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640)

国家库镜像公布日 2023-04-12，施行日 2023-06-01。

> 第二十八条　电梯维护保养单位接到电梯困人报告应当及时到达现场实施救援，城区范围内到达时间不得超过三十分钟，其他区域不得超过一小时。

[第 28 条 · 维护保养人员到场时限 · 查看 Lean 形式化](马鞍山市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide
```

</details>

### [马鞍山市健康影响评估条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3)

索引公布日 2026-08-05。

> 第二十二条　本条例自2026年10月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [马鞍山市电梯安全管理条例](原文/马鞍山市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640) | 40 | [28](马鞍山市电梯安全管理条例.lean#L13) |
| [马鞍山优化营商环境条例](原文/马鞍山优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469) | 42 | [第 10 条 · 期限余量](数值规则.lean#L11) |
| [马鞍山市人民代表大会及其常务委员会立法程序规定](原文/马鞍山市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd) | 32 | [第 24 条 · 期限余量](数值规则.lean#L27) |
| [马鞍山市健康影响评估条例](原文/马鞍山市健康影响评估条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3) | 22 | [22](施行日期.lean#L1) |
| [马鞍山市养犬管理条例](原文/马鞍山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6) | 32 | [第 13 条 · 期限余量](数值规则.lean#L40) |
| [马鞍山市文明行为促进条例](原文/马鞍山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073) | 44 | [第 40 条 · 罚款区间](数值规则.lean#L53) |
| [马鞍山市文物保护条例](原文/马鞍山市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L66) |
| [马鞍山市机动车停车管理规定](原文/马鞍山市机动车停车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L79) |
| [马鞍山市燃放烟花爆竹管理条例](原文/马鞍山市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277) | 22 | [第 14 条 · 罚款区间](数值规则.lean#L92) |
| [马鞍山市生活垃圾分类管理条例](原文/马鞍山市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L105) |
| [马鞍山市采石风景名胜区条例](原文/马鞍山市采石风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d) | 36 | [第 31 条 · 罚款区间](数值规则.lean#L118) |
| [马鞍山市院前医疗急救条例](原文/马鞍山市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9) | 35 | [第 34 条 · 罚款区间](数值规则.lean#L131) |
| [马鞍山市非物质文化遗产条例](原文/马鞍山市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2) | 32 | [第 10 条 · 期限余量](数值规则.lean#L144) |
| [马鞍山市乡村旅游促进条例](原文/马鞍山市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd) | 20 | — |
| [马鞍山市养老服务促进条例](原文/马鞍山市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e) | 60 | — |
| [马鞍山市城市更新条例](原文/马鞍山市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07) | 23 | — |
| [马鞍山市气象灾害防御规定](原文/马鞍山市气象灾害防御规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8) | 17 | — |
| [马鞍山市海绵城市建设管理条例](原文/马鞍山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e) | 30 | — |
