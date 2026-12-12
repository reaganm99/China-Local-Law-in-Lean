# 临夏回族自治州地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **7 件**。其中 7 件合计 **327 条**，0 件条数待核。已开始 3 件，含 19 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [甘肃省临夏回族自治州物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c)

国家库镜像公布日 2025-04-10，施行日 2025-05-01。

> 第三十五条　建设单位或者物业服务人利用业主的共有部分产生的收入，在扣除合理成本之后，属于业主共有。
> 利用物业共用部位、共用设施设备进行经营的，应当在征得相关业主、业主大会、物业服务人的同意后，按照规定办理有关手续。业主所得收益应当主要用于补充专项维修资金，也可以按照业主大会的决定使用。
> 利用业主共有部分产生的收入，应当向业主公开，且每年不得少于一次。
> 任何单位和个人不得挪用、侵占利用业主共有部分产生的收入。利用业主共有部分产生的收入由建设单位或者物业服务人代管的，应当单独列账，接受业主、业主委员会的监督。由业主委员会自行管理的，应当接受业主、居（村）民委员会的监督。

[第 35 条 · 共有收入公开 · 查看 Lean 形式化](甘肃省临夏回族自治州物业管理条例.lean#L12)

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

### [临夏回族自治州黄河文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0)

索引公布日 2026-10-14。

> 第五十五条　本条例自2026年12月1日起施行。

[第 55 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [甘肃省临夏回族自治州物业管理条例](原文/甘肃省临夏回族自治州物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c) | 58 | [第 9 条 · 日数余量](条文补录001.lean#L28) · [第 12 条 · 全部条件](条文补录001.lean#L49) · [第 13 条 · 任一情形](条文补录001.lean#L65) · [第 15 条 · 日数余量](条文补录001.lean#L84) · [第 16 条 · 义务](行为规范001.lean#L23) · [第 18 条 · 日数余量](条文补录001.lean#L101) · [第 20 条 · 禁止行为](条文补录001.lean#L114) · [第 21 条 · 任一情形](条文补录001.lean#L132) · [第 22 条 · 日数余量](条文补录001.lean#L150) · [第 26 条 · 任一情形](条文补录001.lean#L172) · [第 33 条 · 义务](行为规范001.lean#L27) · [35](甘肃省临夏回族自治州物业管理条例.lean#L12) · [第 53 条 · 罚款区间](条文补录001.lean#L191) · [第 54 条 · 罚款区间](条文补录001.lean#L204) · [第 56 条 · 任一情形](条文补录001.lean#L217) |
| [临夏回族自治州黄河文化保护条例](原文/临夏回族自治州黄河文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0) | 55 | [55](施行日期.lean#L1) |
| [甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例](原文/甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e) | 49 | [第 13 条 · 义务](行为规范001.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L16) · [第 33 条 · 期限余量](数值规则.lean#L11) · [第 46 条 · 日数余量](条文补录001.lean#L14) |
| [临夏回族自治州供热用热条例](原文/临夏回族自治州供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34) | 35 | — |
| [临夏回族自治州养犬管理条例](原文/临夏回族自治州养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140) | 49 | — |
| [临夏回族自治州古树名木保护管理条例](原文/临夏回族自治州古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1) | 40 | — |
| [临夏回族自治州城市机动车停车管理条例](原文/临夏回族自治州城市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea) | 41 | — |
