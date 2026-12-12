# 七台河市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 12 件合计 **435 条**，1 件条数待核。已开始 12 件，含 36 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [七台河市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f)

国家库镜像公布日 2020-12-29，施行日 2021-03-05。

> 第十条　全市各类学校每年至少开展一次"抗联精神、矿工精神、冠军精神"主题教育活动。

[第 10 条 · 学校主题教育 · 查看 Lean 形式化](七台河市文明行为促进条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [七台河市冰雪产业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4)

索引公布日 2025-11-27。

> 第二十二条　本条例自2026年1月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [七台河市文明行为促进条例](原文/七台河市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f) | 36 | [10](七台河市文明行为促进条例.lean#L12) · [第 24 条 · 禁止行为](条文补录001.lean#L274) · [第 28 条 · 禁止行为](条文补录001.lean#L293) · [第 32 条 · 罚款区间](条文补录001.lean#L310) · [第 33 条 · 罚款区间](条文补录001.lean#L324) · [第 34 条 · 罚款区间](条文补录001.lean#L337) · [第 35 条 · 罚款区间](条文补录001.lean#L350) · [第 36 条 · 施行日](条文补录001.lean#L365) |
| [七台河市人民代表大会及其常务委员会立法条例](原文/七台河市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d) | 96 | [第 23 条 · 任一情形](条文补录001.lean#L14) · [第 74 条 · 期限余量](数值规则.lean#L11) · [第 80 条 · 任一情形](条文补录001.lean#L32) · [第 87 条 · 日数余量](条文补录001.lean#L47) |
| [七台河市倭肯河流域水环境保护条例](原文/七台河市倭肯河流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413) | 34 | [第 32 条 · 罚款区间](条文补录001.lean#L61) · [第 33 条 · 罚款区间](数值规则.lean#L25) |
| [七台河市冰雪产业促进条例](原文/七台河市冰雪产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4) | 22 | [22](施行日期.lean#L1) |
| [七台河市医疗废物管理若干规定](原文/七台河市医疗废物管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435) | 15 | [第 11 条 · 罚款区间](条文补录001.lean#L74) · [第 12 条 · 罚款区间](数值规则.lean#L38) · [第 13 条 · 罚款区间](条文补录001.lean#L87) |
| [七台河市城市公园条例](原文/七台河市城市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b) | 42 | [第 35 条 · 罚款区间](数值规则.lean#L53) · [第 37 条 · 罚款区间](条文补录001.lean#L105) · [第 39 条 · 罚款区间](条文补录001.lean#L118) · [第 42 条 · 施行日](条文补录001.lean#L131) |
| [七台河市城市绿化条例](原文/七台河市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742) | 39 | [第 29 条 · 禁止行为](条文补录001.lean#L144) · [第 33 条 · 罚款区间](数值规则.lean#L66) · [第 36 条 · 罚款区间](条文补录001.lean#L162) · [第 39 条 · 施行日](条文补录001.lean#L182) |
| [七台河市建筑垃圾管理条例](原文/七台河市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2) | 32 | [第 18 条 · 日数余量](条文补录001.lean#L195) · [第 27 条 · 罚款区间](条文补录001.lean#L209) · [第 28 条 · 罚款区间](数值规则.lean#L79) · [第 29 条 · 罚款区间](条文补录001.lean#L222) · [第 30 条 · 罚款区间](条文补录001.lean#L235) · [第 32 条 · 施行日](条文补录001.lean#L248) |
| [七台河市文明祭祀条例](原文/七台河市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425) | 20 | [第 13 条 · 罚款区间](条文补录001.lean#L261) · [第 14 条 · 罚款区间](数值规则.lean#L92) |
| [七台河市机动车停车条例](原文/七台河市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L105) · [第 31 条 · 施行日](条文补录001.lean#L378) |
| [七台河市煤矸石污染环境防治和综合利用条例](原文/七台河市煤矸石污染环境防治和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75) | 30 | [第 27 条 · 罚款区间](条文补录001.lean#L391) · [第 28 条 · 罚款区间](数值规则.lean#L122) |
| [七台河市美丽乡村建设条例](原文/七台河市美丽乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b) | 38 | [第 31 条 · 罚款区间](条文补录001.lean#L410) · [第 32 条 · 罚款区间](条文补录001.lean#L423) · [第 33 条 · 罚款区间](条文补录001.lean#L436) · [第 34 条 · 罚款区间](数值规则.lean#L135) · [第 38 条 · 施行日](条文补录001.lean#L449) |
| [七台河市东北抗联文化遗存保护利用条例](原文/七台河市东北抗联文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be3c3ee4a328e) | 待核 | — |
