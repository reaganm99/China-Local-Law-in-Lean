# 宿迁市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **29 件**。其中 29 件合计 **1,272 条**，0 件条数待核。已开始 24 件，含 23 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [宿迁市机动车停车场管理条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191554.shtml)

2020年8月28日通过，2020年9月25日江苏省人大常委会批准。

> 第三十四条　市、县公安机关交通管理部门根据道路临时停车泊位施划方案，依照路内停车设置标准，经公示后统一设置或者撤除道路临时停车泊位。公示期不少于七日，情况紧急需要即时撤除的除外。
> 市、县公安机关交通管理部门应当自设置或者撤除道路临时停车泊位之日起七日内，将设置或者撤除情况书面告知同级城市管理主管部门、住房和城乡建设主管部门。
> 设置道路临时停车泊位，应当设置残疾人专用停车泊位，其数量不得少于停车泊位总数的百分之二。
> 其他任何单位和个人不得擅自设置、毁损、停用、撤除道路临时停车泊位和标志标线，或者在道路临时停车泊位内设置影响机动车停放的障碍物。

[第 34 条 · 第三款 · 查看 Lean 形式化](宿迁市机动车停车场管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meets (total reserved : Nat) : Prop :=
  reserved ≤ total ∧ 2 * total ≤ 100 * reserved

theorem upper_bound (total k : Nat) (h : meets total k) : total ≤ 50 * k := by
  unfold meets at h
  omega

theorem next_space (k : Nat) :
    meets (50 * k) k ∧ ¬ meets (50 * k + 1) k ∧ meets (50 * k + 1) (k + 1) ∧
    (∀ n, meets (50 * k) n → k ≤ n) ∧ (∀ n, meets (50 * k + 1) n → k + 1 ≤ n) := by
  unfold meets
  refine ⟨by omega, by omega, by omega, ?_, ?_⟩ <;> intro n h <;> omega

example : meets 50 1 ∧ ¬ meets 51 1 ∧ meets 51 2 := by unfold meets; decide
```

</details>

### [宿迁市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3)

索引公布日 2026-06-03。

> 第三十三条　本条例自2026年7月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [宿迁市机动车停车场管理条例](原文/宿迁市机动车停车场管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191554.shtml) | 51 | [34](宿迁市机动车停车场管理条例.lean#L15) |
| [宿迁市住宅物业管理条例](原文/宿迁市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266) | 87 | [第 52 条 · 期限余量](数值规则.lean#L11) |
| [宿迁市养犬管理条例](原文/宿迁市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea) | 36 | [第 15 条 · 期限余量](数值规则.lean#L25) |
| [宿迁市农村水体管护条例](原文/宿迁市农村水体管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d) | 27 | [第 25 条 · 罚款区间](数值规则.lean#L39) |
| [宿迁市农贸市场管理条例](原文/宿迁市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc) | 39 | [第 30 条 · 罚款区间](数值规则.lean#L52) |
| [宿迁市制定地方性法规条例](原文/宿迁市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9) | 77 | [第 58 条 · 期限余量](数值规则.lean#L65) |
| [宿迁市古黄河马陵河西民便河水环境保护条例](原文/宿迁市古黄河马陵河西民便河水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L79) |
| [宿迁市城市快速路管理条例](原文/宿迁市城市快速路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad) | 21 | [第 19 条 · 罚款区间](数值规则.lean#L92) |
| [宿迁市城市管线管理条例](原文/宿迁市城市管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb) | 55 | [第 30 条 · 期限余量](数值规则.lean#L106) |
| [宿迁市城市绿地保护条例](原文/宿迁市城市绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593) | 58 | [第 29 条 · 期限余量](数值规则.lean#L120) |
| [宿迁市大运河文化遗产保护条例](原文/宿迁市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f) | 35 | [第 13 条 · 期限余量](数值规则.lean#L138) |
| [宿迁市安全生产条例](原文/宿迁市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318) | 59 | [第 55 条 · 罚款区间](数值规则.lean#L153) |
| [宿迁市工业固体废物污染环境防治条例](原文/宿迁市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L166) |
| [宿迁市户外广告设施和店招标牌管理条例](原文/宿迁市户外广告设施和店招标牌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30) | 46 | [第 25 条 · 期限余量](数值规则.lean#L179) |
| [宿迁市扬尘污染防治条例](原文/宿迁市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792) | 39 | [第 30 条 · 罚款区间](数值规则.lean#L193) |
| [宿迁市文明行为促进条例](原文/宿迁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L206) |
| [宿迁市旅游促进条例](原文/宿迁市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771) | 50 | [第 48 条 · 罚款区间](数值规则.lean#L220) |
| [宿迁市洋河双沟酒产区地下水保护条例](原文/宿迁市洋河双沟酒产区地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L233) |
| [宿迁市消防条例](原文/宿迁市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456) | 52 | [第 49 条 · 罚款区间](数值规则.lean#L246) |
| [宿迁市湿地保护条例](原文/宿迁市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3) | 33 | [33](施行日期.lean#L1) |
| [宿迁市生活垃圾分类管理条例](原文/宿迁市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27) | 45 | [第 43 条 · 罚款区间](数值规则.lean#L259) |
| [宿迁市社会信用条例](原文/宿迁市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad) | 58 | [第 45 条 · 期限余量](数值规则.lean#L272) |
| [宿迁市窨井盖安全管理条例](原文/宿迁市窨井盖安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287) | 25 | [第 20 条 · 期限余量](数值规则.lean#L285) |
| [宿迁市骆马湖水环境保护条例](原文/宿迁市骆马湖水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L298) |
| [宿迁市产业工人服务条例](原文/宿迁市产业工人服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d) | 40 | — |
| [宿迁市优化涉企行政检查条例](原文/宿迁市优化涉企行政检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4) | 20 | — |
| [宿迁市农村公路条例](原文/宿迁市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c) | 47 | — |
| [宿迁市海绵城市条例](原文/宿迁市海绵城市条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979) | 37 | — |
| [宿迁市电子商务产业发展条例](原文/宿迁市电子商务产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71) | 43 | — |
