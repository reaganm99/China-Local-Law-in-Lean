# 海东市地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **650 条**，0 件条数待核。已开始 13 件，含 36 条规则和 12 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [海东市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed)

国家库镜像公布日 2023-10-30，施行日 2024-01-01。

> 第十五条　本市行政区域内的机关、团体、驻军部队、学校、企事业单位和其他组织每月至少开展一次周末卫生活动。

[第 15 条 · 周末卫生活动 · 查看 Lean 形式化](海东市爱国卫生工作条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一个自然月为周期，仅统计对同一适用对象符合本条要求的次数。 -/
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

### [海东市乡村旅游条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458)

索引公布日 2026-06-15。

> 第三十七条　本条例自2026年7月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [海东市爱国卫生工作条例](原文/海东市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed) | 38 | [15](海东市爱国卫生工作条例.lean#L12) · [第 38 条 · 施行日](条文补录001.lean#L526) |
| [海东市乡村旅游条例](原文/海东市乡村旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458) | 37 | [37](施行日期.lean#L1) |
| [海东市人民代表大会及其常务委员会立法条例](原文/海东市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583) | 60 | [第 40 条 · 日数余量](条文补录001.lean#L14) · [第 43 条 · 期限余量](数值规则.lean#L11) |
| [海东市全民义务植树条例](原文/海东市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db) | 25 | [第 25 条 · 施行日](条文补录001.lean#L27) |
| [海东市地质灾害预防和治理条例](原文/海东市地质灾害预防和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4) | 30 | [第 20 条 · 期限余量](数值规则.lean#L24) · [第 26 条 · 任一情形](条文补录001.lean#L40) · [第 30 条 · 施行日](条文补录001.lean#L57) |
| [海东市城市地下综合管廊管理条例](原文/海东市城市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738) | 41 | [第 15 条 · 期限余量](数值规则.lean#L41) · [第 26 条 · 禁止行为](条文补录001.lean#L70) · [第 35 条 · 罚款区间](条文补录001.lean#L90) · [第 36 条 · 罚款区间](条文补录001.lean#L103) · [第 37 条 · 罚款区间](条文补录001.lean#L122) · [第 38 条 · 罚款区间](条文补录001.lean#L136) · [第 41 条 · 施行日](条文补录001.lean#L149) |
| [海东市城市管理条例](原文/海东市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa) | 79 | [第 33 条 · 禁止行为](条文补录001.lean#L162) · [第 37 条 · 禁止行为](条文补录001.lean#L182) · [第 38 条 · 禁止行为](条文补录001.lean#L201) · [第 53 条 · 期限余量](数值规则.lean#L55) · [第 56 条 · 罚款区间](条文补录001.lean#L217) · [第 57 条 · 罚款区间](条文补录001.lean#L234) · [第 59 条 · 罚款区间](条文补录001.lean#L248) · [第 61 条 · 罚款区间](条文补录001.lean#L261) · [第 62 条 · 罚款区间](条文补录001.lean#L278) · [第 63 条 · 罚款区间](条文补录001.lean#L291) · [第 64 条 · 罚款区间](条文补录001.lean#L304) · [第 65 条 · 罚款区间](条文补录001.lean#L317) · [第 66 条 · 罚款区间](条文补录001.lean#L332) · [第 67 条 · 罚款区间](条文补录001.lean#L345) · [第 68 条 · 罚款区间](条文补录001.lean#L362) · [第 70 条 · 罚款区间](条文补录001.lean#L376) · [第 72 条 · 罚款区间](条文补录001.lean#L389) · [第 73 条 · 罚款区间](条文补录001.lean#L402) · [第 74 条 · 罚款区间](条文补录001.lean#L415) · [第 75 条 · 罚款区间](条文补录001.lean#L428) · [第 76 条 · 罚款区间](条文补录001.lean#L441) · [第 79 条 · 施行日](条文补录001.lean#L454) |
| [海东市基层社会治理促进条例](原文/海东市基层社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36) | 52 | [第 52 条 · 施行日](条文补录001.lean#L467) |
| [海东市平安建设条例](原文/海东市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586) | 51 | [第 46 条 · 任一情形](条文补录001.lean#L480) · [第 51 条 · 施行日](条文补录001.lean#L500) |
| [海东市河湟文化保护条例](原文/海东市河湟文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d) | 58 | [第 58 条 · 施行日](条文补录001.lean#L513) |
| [海东市移风易俗促进条例](原文/海东市移风易俗促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1) | 40 | [第 26 条 · 期限余量](数值规则.lean#L69) · [第 40 条 · 施行日](条文补录001.lean#L539) |
| [海东市绿色宜居城市建设促进条例](原文/海东市绿色宜居城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609) | 51 | [第 51 条 · 施行日](条文补录001.lean#L552) |
| [海东市美丽乡村建设条例](原文/海东市美丽乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9) | 57 | [第 45 条 · 禁止行为](条文补录001.lean#L565) · [第 55 条 · 罚款区间](数值规则.lean#L88) · [第 57 条 · 施行日](条文补录001.lean#L584) |
| [海东市高原特色农作物种质资源保护条例](原文/海东市高原特色农作物种质资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383) | 31 | — |
