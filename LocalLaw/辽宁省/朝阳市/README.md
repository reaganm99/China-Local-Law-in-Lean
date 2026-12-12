# 朝阳市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **482 条**，0 件条数待核。已开始 12 件，含 31 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [朝阳市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491)

国家库镜像公布日 2025-12-09，施行日 2026-02-01。

> 第十四条　本市建立气象灾害隐患定期排查制度。
> 市、县（市）区人民政府、有关部门应当结合本行政区域的气象灾害种类和特点，每年至少组织开展一次有针对性的气象灾害隐患专项排查，并采取科学有效措施进行隐患治理，避免和减轻气象灾害的影响。

[第 14 条 · 气象灾害专项排查 · 查看 Lean 形式化](朝阳市气象灾害防御条例.lean#L12)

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

### [朝阳市社会信用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a)

索引公布日 2026-08-12。

> 第四十四条　本条例自2026年9月1日起施行。

[第 44 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [朝阳市气象灾害防御条例](原文/朝阳市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491) | 35 | [14](朝阳市气象灾害防御条例.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L363) · [第 35 条 · 施行日](条文补录001.lean#L376) |
| [朝阳市乡村清洁条例](原文/朝阳市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1) | 17 | [第 15 条 · 禁止行为](条文补录001.lean#L14) · [第 17 条 · 施行日](条文补录001.lean#L33) |
| [朝阳市人民代表大会及其常务委员会立法条例](原文/朝阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd) | 78 | [第 59 条 · 期限余量](数值规则.lean#L11) · [第 63 条 · 任一情形](条文补录001.lean#L46) · [第 66 条 · 日数余量](条文补录001.lean#L64) |
| [朝阳市历史文化名城保护条例](原文/朝阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48) | 39 | [第 14 条 · 期限余量](数值规则.lean#L26) · [第 39 条 · 施行日](条文补录001.lean#L78) |
| [朝阳市城市供热条例](原文/朝阳市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68) | 47 | [第 14 条 · 期限余量](数值规则.lean#L41) · [第 47 条 · 施行日](条文补录001.lean#L91) |
| [朝阳市城市机动车停车管理条例](原文/朝阳市城市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972) | 39 | [第 16 条 · 任一情形](条文补录001.lean#L104) · [第 20 条 · 日数余量](条文补录001.lean#L121) · [第 21 条 · 期限余量](数值规则.lean#L55) · [第 39 条 · 施行日](条文补录001.lean#L142) |
| [朝阳市城市绿化管理规定](原文/朝阳市城市绿化管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3) | 26 | [第 10 条 · 期限余量](数值规则.lean#L68) · [第 18 条 · 禁止行为](条文补录001.lean#L155) · [第 21 条 · 罚款区间](条文补录001.lean#L176) · [第 26 条 · 施行日](条文补录001.lean#L197) |
| [朝阳市户外广告和招牌设置管理条例](原文/朝阳市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3) | 28 | [第 10 条 · 任一情形](条文补录001.lean#L210) · [第 18 条 · 期限余量](数值规则.lean#L82) · [第 19 条 · 日数余量](条文补录001.lean#L230) · [第 20 条 · 日数余量](条文补录001.lean#L250) · [第 24 条 · 罚款区间](条文补录001.lean#L269) · [第 25 条 · 罚款区间](条文补录001.lean#L282) · [第 26 条 · 罚款区间](条文补录001.lean#L295) · [第 27 条 · 罚款区间](条文补录001.lean#L308) · [第 28 条 · 施行日](条文补录001.lean#L321) |
| [朝阳市文明行为促进条例](原文/朝阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L97) · [第 32 条 · 任一情形](条文补录001.lean#L334) · [第 35 条 · 施行日](条文补录001.lean#L350) |
| [朝阳市生活垃圾分类管理条例](原文/朝阳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L113) · [第 34 条 · 罚款区间](条文补录001.lean#L389) · [第 36 条 · 施行日](条文补录001.lean#L403) |
| [朝阳市矿山生态修复条例](原文/朝阳市矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca) | 32 | [第 28 条 · 罚款区间](条文补录001.lean#L416) · [第 29 条 · 罚款区间](数值规则.lean#L126) · [第 31 条 · 罚款区间](条文补录001.lean#L429) |
| [朝阳市社会信用条例](原文/朝阳市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a) | 44 | [第 33 条 · 工作日数余量](条文补录001.lean#L443) · [第 36 条 · 工作日数余量](条文补录001.lean#L457) · [44](施行日期.lean#L1) |
| [朝阳市城市房地产开发经营管理规定](原文/朝阳市城市房地产开发经营管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d) | 26 | — |
