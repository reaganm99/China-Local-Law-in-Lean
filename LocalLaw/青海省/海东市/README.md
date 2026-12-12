# 海东市地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **650 条**，0 件条数待核。已开始 14 件，含 171 条规则和 12 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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

### [海东市高原特色农作物种质资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383)

索引公布日 2025-10-10，施行日 2025-11-01。

> 第五条　市、县（区）人民政府农业农村主管部门负责农作物种质资源的申报、保护和利用工作。
> 农作物种质资源保护和利用属于公益性事业，市、县（区）人民政府有关部门应当采取措施予以支持。发展和改革部门应当将种质资源工作纳入国民经济和社会发展计划和规划；财政部门应当将农作物种质资源保护经费列入财政预算；科技部门应当设立农作物种质资源保护科学研究项目；自然资源和规划部门在编制国土规划时应当合理安排农作物种质资源用地；生态环境部门做好环境监测和保护的相关工作；交通运输、水务、电力部门负责相应的道路、水利、供电等基础设施建设和保障。

[第 5 条 · 财政预算和发展规划职责 · 查看 Lean 形式化](海东市高原特色农作物种质资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算和发展规划职责。市、县（区）发展改革部门将相关工作纳入国民经济和社会发展计划和规划，财政部门将保护经费列入财政预算 -/
def planningAndBudgetDutiesMet
    (inDevelopmentPlan inDevelopmentPlanning protectionFundingBudgeted : Bool) : Prop :=
  inDevelopmentPlan = true ∧ inDevelopmentPlanning = true ∧ protectionFundingBudgeted = true

theorem planning_required_alongside_budget (inPlan : Bool) :
    ¬ planningAndBudgetDutiesMet inPlan false true := by
  intro h
  cases h.2.1

example : planningAndBudgetDutiesMet true true true := by
  unfold planningAndBudgetDutiesMet
  decide
example : ¬ planningAndBudgetDutiesMet true true false := by
  unfold planningAndBudgetDutiesMet
  decide
```

</details>

> 第六条　市、县（区）人民政府对在农作物种质资源保护和利用工作中成绩显著的单位和个人，按照有关规定给予表彰和奖励。

[第 6 条 · 政府表彰和奖励 · 查看 Lean 形式化](海东市高原特色农作物种质资源保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府表彰和奖励。市、县（区）人民政府根据有关规定对在保护和利用工作中成绩显著的单位和个人给予表彰和奖励 -/
inductive AwardRecipient where
  | unit | individual | other
  deriving DecidableEq

def recognitionAndRewardRequired (recipient : AwardRecipient)
    (notableAchievement applicableRulesSatisfied : Bool) : Prop :=
  (recipient = .unit ∨ recipient = .individual) ∧
    notableAchievement = true ∧ applicableRulesSatisfied = true

theorem award_requires_applicable_rules (recipient : AwardRecipient) :
    ¬ recognitionAndRewardRequired recipient true false := by
  intro h
  cases h.2.2

example : recognitionAndRewardRequired .individual true true := by
  unfold recognitionAndRewardRequired
  decide
example : ¬ recognitionAndRewardRequired .unit false true := by
  unfold recognitionAndRewardRequired
  decide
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
| [海东市爱国卫生工作条例](原文/海东市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L103) · [第 5 条 · 分项义务](条文补录301.lean#L120) · [第 11 条 · 分项义务](条文补录301.lean#L144) · [第 12 条 · 分项义务](条文补录301.lean#L169) · [第 13 条 · 分项义务](条文补录301.lean#L193) · [15](海东市爱国卫生工作条例.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L175) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 38 条 · 施行日](条文补录001.lean#L526) |
| [海东市高原特色农作物种质资源保护条例](原文/海东市高原特色农作物种质资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383) | 31 | [5](海东市高原特色农作物种质资源保护条例.lean#L11) · [6](海东市高原特色农作物种质资源保护条例.lean#L33) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L208) |
| [海东市乡村旅游条例](原文/海东市乡村旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458) | 37 | [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 27 条 · 义务](行为规范001.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L16) · [第 34 条 · 法律法规转致](条文补录1001.lean#L13) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [37](施行日期.lean#L1) |
| [海东市人民代表大会及其常务委员会立法条例](原文/海东市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583) | 60 | [第 8 条 · 义务](行为规范001.lean#L23) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 27 条 · 阶段义务](条文补录501.lean#L15) · [第 28 条 · 阶段义务](条文补录501.lean#L28) · [第 31 条 · 条件义务](条文补录401.lean#L15) · [第 33 条 · 数量下限](条文补录101.lean#L26) · [第 37 条 · 过半数](条文补录101.lean#L38) · [第 40 条 · 日数余量](条文补录001.lean#L14) · [第 43 条 · 期限余量](数值规则.lean#L11) · [第 47 条 · 过半数](条文补录101.lean#L53) · [第 52 条 · 条件义务](条文补录401.lean#L28) · [第 59 条 · 条件义务](条文补录401.lean#L41) |
| [海东市全民义务植树条例](原文/海东市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db) | 25 | [第 6 条 · 义务](行为规范001.lean#L30) · [第 16 条 · 义务](行为规范001.lean#L34) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 25 条 · 施行日](条文补录001.lean#L27) |
| [海东市地质灾害预防和治理条例](原文/海东市地质灾害预防和治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4) | 30 | [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L41) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 阶段禁止](条文补录501.lean#L41) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 条件义务](条文补录401.lean#L93) · [第 20 条 · 期限余量](数值规则.lean#L24) · [第 22 条 · 义务](行为规范001.lean#L45) · [第 23 条 · 义务](行为规范001.lean#L49) · [第 26 条 · 任一情形](条文补录001.lean#L40) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 30 条 · 施行日](条文补录001.lean#L57) |
| [海东市城市地下综合管廊管理条例](原文/海东市城市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738) | 41 | [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 8 条 · 主体权利行使](条文补录901.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L56) · [第 15 条 · 期限余量](数值规则.lean#L41) · [第 19 条 · 义务](行为规范001.lean#L60) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 条件许可行为](条文补录901.lean#L25) · [第 25 条 · 义务](行为规范001.lean#L64) · [第 26 条 · 禁止行为](条文补录001.lean#L70) · [第 28 条 · 义务](行为规范001.lean#L68) · [第 31 条 · 义务](行为规范001.lean#L72) · [第 32 条 · 直接负责事项](条文补录801.lean#L56) · [第 35 条 · 罚款区间](条文补录001.lean#L90) · [第 36 条 · 罚款区间](条文补录001.lean#L103) · [第 37 条 · 罚款区间](条文补录001.lean#L122) · [第 38 条 · 罚款区间](条文补录001.lean#L136) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 41 条 · 施行日](条文补录001.lean#L149) |
| [海东市城市管理条例](原文/海东市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa) | 79 | [第 8 条 · 义务](行为规范001.lean#L79) · [第 12 条 · 主体许可行为](条文补录901.lean#L38) · [第 17 条 · 普遍义务](条文补录701.lean#L14) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 21 条 · 义务](行为规范001.lean#L83) · [第 24 条 · 条件义务](条文补录401.lean#L132) · [第 26 条 · 两项禁止](条文补录601.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L87) · [第 28 条 · 并列义务](条文补录401.lean#L145) · [第 30 条 · 义务](行为规范001.lean#L91) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 33 条 · 禁止行为](条文补录001.lean#L162) · [第 36 条 · 条件义务](条文补录401.lean#L158) · [第 37 条 · 禁止行为](条文补录001.lean#L182) · [第 38 条 · 禁止行为](条文补录001.lean#L201) · [第 41 条 · 义务](行为规范001.lean#L95) · [第 43 条 · 分项义务](条文补录301.lean#L14) · [第 44 条 · 分句条件义务](条文补录601.lean#L66) · [第 50 条 · 数量下限](条文补录101.lean#L67) · [第 53 条 · 期限余量](数值规则.lean#L55) · [第 56 条 · 罚款区间](条文补录001.lean#L217) · [第 57 条 · 罚款区间](条文补录001.lean#L234) · [第 58 条 · 罚款上限](条文补录101.lean#L85) · [第 59 条 · 罚款区间](条文补录001.lean#L248) · [第 60 条 · 罚款上限](条文补录101.lean#L96) · [第 61 条 · 罚款区间](条文补录001.lean#L261) · [第 62 条 · 罚款区间](条文补录001.lean#L278) · [第 63 条 · 罚款区间](条文补录001.lean#L291) · [第 64 条 · 罚款区间](条文补录001.lean#L304) · [第 65 条 · 罚款区间](条文补录001.lean#L317) · [第 66 条 · 罚款区间](条文补录001.lean#L332) · [第 67 条 · 罚款区间](条文补录001.lean#L345) · [第 68 条 · 罚款区间](条文补录001.lean#L362) · [第 69 条 · 罚款上限](条文补录101.lean#L107) · [第 70 条 · 罚款区间](条文补录001.lean#L376) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 72 条 · 罚款区间](条文补录001.lean#L389) · [第 73 条 · 罚款区间](条文补录001.lean#L402) · [第 74 条 · 罚款区间](条文补录001.lean#L415) · [第 75 条 · 罚款区间](条文补录001.lean#L428) · [第 76 条 · 罚款区间](条文补录001.lean#L441) · [第 79 条 · 施行日](条文补录001.lean#L454) |
| [海东市基层社会治理促进条例](原文/海东市基层社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L32) · [第 15 条 · 条件许可行为](条文补录901.lean#L51) · [第 23 条 · 义务](行为规范001.lean#L102) · [第 32 条 · 义务](行为规范001.lean#L106) · [第 33 条 · 阶段义务](条文补录501.lean#L67) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 38 条 · 义务](行为规范001.lean#L110) · [第 41 条 · 义务](行为规范001.lean#L114) · [第 44 条 · 义务](行为规范001.lean#L118) · [第 46 条 · 义务](行为规范001.lean#L122) · [第 48 条 · 义务](行为规范001.lean#L126) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 52 条 · 施行日](条文补录001.lean#L467) |
| [海东市平安建设条例](原文/海东市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L49) · [第 6 条 · 分项义务](条文补录301.lean#L65) · [第 14 条 · 义务](行为规范001.lean#L133) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 24 条 · 义务](行为规范001.lean#L137) · [第 26 条 · 义务](行为规范001.lean#L141) · [第 27 条 · 义务](行为规范001.lean#L145) · [第 29 条 · 条件义务](条文补录401.lean#L171) · [第 31 条 · 义务](行为规范001.lean#L149) · [第 43 条 · 主体许可行为](条文补录901.lean#L64) · [第 44 条 · 村居委员会职责](条文补录701.lean#L53) · [第 46 条 · 任一情形](条文补录001.lean#L480) · [第 47 条 · 义务](行为规范001.lean#L153) · [第 48 条 · 主体权利行使](条文补录901.lean#L77) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 51 条 · 施行日](条文补录001.lean#L500) |
| [海东市河湟文化保护条例](原文/海东市河湟文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d) | 58 | [第 2 条 · 地域和事项](条文补录301.lean#L87) · [第 10 条 · 并列义务](条文补录401.lean#L184) · [第 18 条 · 条件义务](条文补录401.lean#L197) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 24 条 · 义务](行为规范001.lean#L160) · [第 33 条 · 义务](行为规范001.lean#L164) · [第 44 条 · 义务](行为规范001.lean#L168) · [第 45 条 · 条件义务](条文补录401.lean#L210) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 58 条 · 施行日](条文补录001.lean#L513) |
| [海东市移风易俗促进条例](原文/海东市移风易俗促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L215) · [第 5 条 · 并列义务](条文补录401.lean#L223) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 各级职责](条文补录701.lean#L66) · [第 12 条 · 义务](行为规范001.lean#L182) · [第 18 条 · 义务](行为规范001.lean#L186) · [第 23 条 · 各级职责](条文补录701.lean#L79) · [第 26 条 · 期限余量](数值规则.lean#L69) · [第 28 条 · 义务](行为规范001.lean#L190) · [第 29 条 · 义务](行为规范001.lean#L194) · [第 32 条 · 条件许可行为](条文补录901.lean#L90) · [第 33 条 · 义务](行为规范001.lean#L198) · [第 40 条 · 施行日](条文补录001.lean#L539) |
| [海东市绿色宜居城市建设促进条例](原文/海东市绿色宜居城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609) | 51 | [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 主体权利行使](条文补录901.lean#L103) · [第 26 条 · 并列义务](条文补录401.lean#L236) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 51 条 · 施行日](条文补录001.lean#L552) |
| [海东市美丽乡村建设条例](原文/海东市美丽乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9) | 57 | [第 2 条 · 地域和事项](条文补录301.lean#L231) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 30 条 · 主体许可行为](条文补录901.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L205) · [第 42 条 · 义务](行为规范001.lean#L209) · [第 43 条 · 义务](行为规范001.lean#L213) · [第 44 条 · 义务](行为规范001.lean#L217) · [第 45 条 · 禁止行为](条文补录001.lean#L565) · [第 53 条 · 法律法规转致](条文补录1001.lean#L169) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 55 条 · 罚款区间](数值规则.lean#L88) · [第 57 条 · 施行日](条文补录001.lean#L584) |
