# 丽江市地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 8 件合计 **315 条**，1 件条数待核。已开始 8 件，含 125 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [丽江市旅游条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3)

2021年12月28日通过，2022年1月17日云南省人大常委会批准，2022年1月25日公布。

> 第二十四条
> 旅行社组织、接待旅游者，不得指定具体购物场所。经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的，可以安排旅游者自愿购物。

[第 24 条 · 全文 · 查看 Lean 形式化](丽江市旅游条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def compliesWithVenueRule (designatesSpecificVenue : Bool) : Prop :=
  designatesSpecificVenue = false

def mayArrangeVoluntaryShopping (agreed requested affectsOtherItineraries : Bool) : Prop :=
  (agreed = true ∨ requested = true) ∧ affectsOtherItineraries = false

theorem itinerary_impact_precludes_voluntary_shopping (agreed requested : Bool) :
    ¬ mayArrangeVoluntaryShopping agreed requested true := by
  intro permitted
  cases permitted.2

example : compliesWithVenueRule false := by unfold compliesWithVenueRule; decide
example : ¬ compliesWithVenueRule true := by unfold compliesWithVenueRule; decide
example : mayArrangeVoluntaryShopping true false false := by unfold mayArrangeVoluntaryShopping; decide
example : mayArrangeVoluntaryShopping false true false := by unfold mayArrangeVoluntaryShopping; decide
example : ¬ mayArrangeVoluntaryShopping false false false := by unfold mayArrangeVoluntaryShopping; decide
example : ¬ mayArrangeVoluntaryShopping false true true := by unfold mayArrangeVoluntaryShopping; decide
```

</details>

### [丽江市漾弓江流域水生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc)

索引公布日 2025-07-24。

> 第二十九条　本条例自2025年10月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [丽江市旅游条例](原文/丽江市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L180) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L107) · [第 9 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 并列两项任务](条文补录1101.lean#L78) · [第 14 条 · 并列三项任务](条文补录1101.lean#L91) · [第 20 条 · 义务](行为规范001.lean#L111) · [第 21 条 · 禁止行为](条文补录001.lean#L247) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [24](丽江市旅游条例.lean#L14) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 33 条 · 义务](行为规范001.lean#L115) · [第 36 条 · 法律法规转致](条文补录1001.lean#L39) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 施行日](条文补录001.lean#L267) |
| [丽江市乡村清洁条例](原文/丽江市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72) | 21 | [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 禁止行为](条文补录001.lean#L14) · [第 21 条 · 施行日](条文补录001.lean#L36) |
| [丽江市人民代表大会及其常务委员会立法条例](原文/丽江市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da) | 63 | [第 6 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 义务](行为规范001.lean#L35) · [第 24 条 · 过半数](条文补录101.lean#L13) · [第 39 条 · 阶段义务](条文补录501.lean#L28) · [第 40 条 · 条件义务](条文补录401.lean#L28) · [第 42 条 · 过半数](条文补录101.lean#L26) · [第 47 条 · 期限余量](数值规则.lean#L11) · [第 49 条 · 日数余量](条文补录001.lean#L49) · [第 50 条 · 日数余量](条文补录001.lean#L63) · [第 51 条 · 数量下限](条文补录101.lean#L39) · [第 54 条 · 条件义务](条文补录401.lean#L41) · [第 55 条 · 数量下限](条文补录101.lean#L50) · [第 58 条 · 主体许可行为](条文补录901.lean#L25) · [第 61 条 · 义务](行为规范001.lean#L39) · [第 62 条 · 义务](行为规范001.lean#L43) |
| [丽江市城市生活垃圾分类管理条例](原文/丽江市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411) | 44 | [第 6 条 · 村居委员会职责](条文补录701.lean#L14) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 9 条 · 并列义务](条文补录401.lean#L54) · [第 11 条 · 义务](行为规范001.lean#L50) · [第 12 条 · 义务](行为规范001.lean#L54) · [第 13 条 · 义务](行为规范001.lean#L58) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 义务](行为规范001.lean#L62) · [第 21 条 · 两项禁止](条文补录601.lean#L27) · [第 23 条 · 分项义务](条文补录301.lean#L36) · [第 25 条 · 义务](行为规范001.lean#L66) · [第 26 条 · 条件义务](条文补录401.lean#L80) · [第 27 条 · 分项义务](条文补录301.lean#L57) · [第 28 条 · 条件许可行为](条文补录901.lean#L38) · [第 29 条 · 分项义务](条文补录301.lean#L78) · [第 33 条 · 并列两项任务](条文补录1101.lean#L13) · [第 36 条 · 义务](行为规范001.lean#L70) · [第 37 条 · 义务](行为规范001.lean#L74) · [第 38 条 · 义务](行为规范001.lean#L78) · [第 39 条 · 罚款区间](数值规则.lean#L24) · [第 40 条 · 罚款区间](条文补录001.lean#L76) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 44 条 · 施行日](条文补录001.lean#L92) |
| [丽江市城市管理条例](原文/丽江市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea) | 47 | [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 8 条 · 条件义务](条文补录401.lean#L93) · [第 10 条 · 并列两项任务](条文补录1101.lean#L26) · [第 11 条 · 禁止行为](条文补录001.lean#L105) · [第 15 条 · 禁止](行为规范001.lean#L85) · [第 19 条 · 禁止行为](条文补录001.lean#L122) · [第 20 条 · 分项义务](条文补录301.lean#L104) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 24 条 · 禁止行为](条文补录001.lean#L141) · [第 25 条 · 分项义务](条文补录301.lean#L122) · [第 27 条 · 条件义务](条文补录401.lean#L106) · [第 29 条 · 提前量](条文补录101.lean#L62) · [第 30 条 · 禁止行为](条文补录001.lean#L163) · [第 32 条 · 普遍禁止](条文补录701.lean#L27) · [第 33 条 · 分项义务](条文补录301.lean#L142) · [第 34 条 · 阶段义务](条文补录501.lean#L41) · [第 35 条 · 义务](行为规范001.lean#L89) · [第 36 条 · 条件义务](条文补录401.lean#L119) · [第 37 条 · 义务](行为规范001.lean#L93) · [第 42 条 · 罚款区间](数值规则.lean#L37) · [第 43 条 · 罚款区间](条文补录001.lean#L178) · [第 44 条 · 罚款区间](条文补录001.lean#L199) · [第 47 条 · 施行日](条文补录001.lean#L221) |
| [丽江市文明行为促进条例](原文/丽江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L164) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L100) · [第 19 条 · 并列五项任务](条文补录1101.lean#L52) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 27 条 · 并列两项任务](条文补录1101.lean#L65) · [第 33 条 · 法律法规转致](条文补录1001.lean#L26) · [第 36 条 · 施行日](条文补录001.lean#L234) |
| [丽江市漾弓江流域水生态环境保护条例](原文/丽江市漾弓江流域水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L196) · [第 6 条 · 义务](行为规范001.lean#L122) · [第 7 条 · 分项义务](条文补录301.lean#L214) · [第 9 条 · 义务](行为规范001.lean#L126) · [第 14 条 · 如实提供](条文补录1201.lean#L39) · [第 15 条 · 并列三项任务](条文补录1101.lean#L104) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 18 条 · 义务](行为规范001.lean#L130) · [第 20 条 · 义务](行为规范001.lean#L134) · [第 22 条 · 义务](行为规范001.lean#L138) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 26 条 · 周期办理](条文补录1201.lean#L65) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 28 条 · 法律法规转致](条文补录1001.lean#L78) · [29](施行日期.lean#L1) |
| [丽江市集中式饮用水水源地保护条例](原文/丽江市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L235) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L145) · [第 11 条 · 并列两项任务](条文补录1101.lean#L117) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 普遍禁止](条文补录701.lean#L53) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 禁止行为](条文补录001.lean#L280) · [第 20 条 · 禁止行为](条文补录001.lean#L300) · [第 22 条 · 条件义务](条文补录401.lean#L158) · [第 23 条 · 并列三项任务](条文补录1101.lean#L130) · [第 25 条 · 义务](行为规范001.lean#L149) · [第 27 条 · 阶段义务](条文补录501.lean#L67) · [第 28 条 · 并列义务](条文补录401.lean#L171) · [第 32 条 · 并列义务](条文补录401.lean#L184) · [第 33 条 · 义务](行为规范001.lean#L153) · [第 35 条 · 罚款区间](数值规则.lean#L54) · [第 36 条 · 任一情形](条文补录001.lean#L316) · [第 37 条 · 施行日](条文补录001.lean#L335) |
| [丽江市人民代表大会常务委员会关于加强丽江市中心城区建筑风貌管控的决定](原文/丽江市人民代表大会常务委员会关于加强丽江市中心城区建筑风貌管控的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50189050804fc38cf) | 待核 | — |
