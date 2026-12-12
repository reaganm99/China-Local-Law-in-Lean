# 呼和浩特市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **65 件**。其中 63 件合计 **2,483 条**，2 件条数待核。已开始 63 件，含 1344 条规则和 18 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第八条　本市建立讨论、决定重大事项议题协调机制，沟通协商重大事项议题。
> 提请市人大常委会讨论、决定的重大事项议题，应当在每年年底向市人大常委会提出，由市人大常委会主任会议决定列入常委会年度工作计划。
> 未列入市人大常委会年度工作计划，确需提请市人大常委会讨论、决定的重大事项议题，有关国家机关可以向市人大常委会提出，由市人大常委会主任会议决定列入常委会会议议题。

[第 8 条 · 年度工作计划外议题 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度工作计划外议题。未列入年度工作计划且确需提请的重大事项议题，可由有关国家机关提出；列入会议议题由主任会议决定。 -/
def offPlanSubmission (outsidePlan necessary relevantAgency : Bool) : Bool :=
  outsidePlan && necessary && relevantAgency

def offPlanAgenda (outsidePlan necessary relevantAgency directorsDecision : Bool) : Bool :=
  offPlanSubmission outsidePlan necessary relevantAgency && directorsDecision

theorem offPlanAgendaNeedsDirectorsDecision (outsidePlan necessary relevantAgency : Bool) :
    offPlanAgenda outsidePlan necessary relevantAgency false = false := by
  simp [offPlanAgenda]

example : offPlanAgenda true true true true = true := by decide
example : offPlanAgenda true false true true = false := by decide
example : offPlanAgenda true true true false = false := by decide
```

</details>

> 第九条　提请市人大常委会审议的重大事项议案或者报告，包括以下主要内容：
> （一）该重大事项的基本情况和需要解决的问题；
> （二）与该重大事项有关的法律、法规、规章和政策依据；
> （三）决策方案及其可行性说明；
> （四）与该重大事项有关的统计数据、调查论证报告等资料。

[第 9 条 · 重大事项议案或报告的主要内容 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项议案或报告的主要内容。提请审议的议案或报告须包括基本情况和待解决问题、相关依据、方案与可行性说明以及相关资料。 -/
def reportComplete
    (facts problems grounds proposal feasibility materials : Bool) : Bool :=
  facts && problems && grounds && proposal && feasibility && materials

theorem missingFeasibilityMakesReportIncomplete
    (facts problems grounds proposal materials : Bool) :
    reportComplete facts problems grounds proposal false materials = false := by
  simp [reportComplete]

example : reportComplete true true true true true true = true := by decide
example : reportComplete true true true true true false = false := by decide
```

</details>

> 第十三条　依照本规定应当提请市人大常委会讨论、决定的重大事项，有关国家机关自行作出决定的，由市人大常委会责令其纠正或者依法予以撤销。
> 依照本规定应当向市人大常委会报告的重大事项，有关国家机关未按照要求报告的应当作出说明，并由市人大常委会责令其限期报告。

[第 13 条 · 违反提请或报告要求的处理 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反提请或报告要求的处理。依法须提请却自行决定的，应责令纠正或依法撤销；依法须报告却未按要求报告的，应作说明并被责令限期报告。 -/
def correctionOrLawfulRevocation (submissionRequired agencyDecidedItself : Bool) : Bool :=
  submissionRequired && agencyDecidedItself

def explanationAndDeadlineOrder (reportRequired failedToReportAsRequired : Bool) : Bool :=
  reportRequired && failedToReportAsRequired

theorem noRequiredReportNoReportingRemedy (failedToReportAsRequired : Bool) :
    explanationAndDeadlineOrder false failedToReportAsRequired = false := by rfl

example : correctionOrLawfulRevocation true true = true := by decide
example : correctionOrLawfulRevocation true false = false := by decide
example : explanationAndDeadlineOrder true true = true := by decide
example : explanationAndDeadlineOrder false true = false := by decide
```

</details>

### [呼和浩特市促进中医药发展办法](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第六条　市、旗县区人民政府应当将中医药事业发展经费列入本级财政预算，保障中医药事业发展。争取国家和自治区医药卫生、民族文化融合发展、科技研发等方面的项目资金，用于中医药事业发展。

[第 6 条 · 第一款财政预算 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款财政预算。市和旗县区政府须将事业发展经费列入本级财政预算 -/
def localBudgetRequirement (cityOrBannerCountyDistrict ownBudget : Bool) : Bool :=
  !cityOrBannerCountyDistrict || ownBudget

theorem coveredGovernmentBudgetRequirement (ownBudget : Bool) :
    localBudgetRequirement true ownBudget = ownBudget := by
  cases ownBudget <;> decide

example : localBudgetRequirement true true = true := by decide
example : localBudgetRequirement true false = false := by decide
```

</details>

> 第七条　市、旗县区人民政府可以设立蒙医药事业发展基金，通过市场化运作的方式，为蒙医药事业发展筹措资金，保障蒙医药事业可持续健康发展。
> 鼓励公民、法人和其他组织等社会力量通过捐赠、资助等方式支持发展蒙医药事业，市、旗县区人民政府应当对做出突出贡献的单位和个人给予表彰奖励。

[第 7 条 · 第二款表彰奖励 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款表彰奖励。市和旗县区政府对有突出贡献的单位和个人负有表彰奖励义务 -/
def contributionAwardDue (unit individual outstanding : Bool) : Bool :=
  (unit || individual) && outstanding

theorem unitOrIndividualAward (outstanding : Bool) :
    contributionAwardDue true false outstanding = outstanding ∧
      contributionAwardDue false true outstanding = outstanding := by
  cases outstanding <;> decide

example : contributionAwardDue false true true = true := by decide
example : contributionAwardDue true false false = false := by decide
```

</details>

> 第八条　市、旗县区人民政府卫生健康行政主管部门应当建立和完善蒙医药从业人员继续教育培训机制，每年继续教育培训率应当达到100%。蒙医医疗以及科研机构，应当按照每年不低于10%的比例选派蒙医药从业人员到高级别医疗机构以及教学科研机构学习深造，提高业务水平。

[第 8 条 · 继续教育年度比例 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 继续教育年度比例。继续教育培训率须达到百分之百，医疗及科研机构年度选派比例不得低于百分之十 -/
def annualEducationTargets (personnel trained selected : Nat) : Prop :=
  trained = personnel ∧ personnel ≤ 10 * selected

theorem tenPersonnelThresholds (trained selected : Nat) :
    annualEducationTargets 10 trained selected ↔ trained = 10 ∧ 1 ≤ selected := by
  unfold annualEducationTargets
  omega

example : annualEducationTargets 10 10 1 := by unfold annualEducationTargets; decide
example : ¬ annualEducationTargets 10 10 0 := by unfold annualEducationTargets; decide
example : ¬ annualEducationTargets 10 9 1 := by unfold annualEducationTargets; decide
```

</details>

> 第九条　市、旗县区人民政府卫生健康行政主管部门以及医疗和科研机构，应当建立蒙医药骨干人才培养、引进机制。医疗和科研机构在人才引进、聘任技术岗位、绩效工资分配时应当向蒙医药从业人员倾斜，重点突出蒙医药特色专业和优秀人才。
> 公立医疗和科研机构在编制外聘用的蒙医药从业人员的专业技术职务晋升及基本薪酬标准，参照事业编制人员标准执行。

[第 9 条 · 第二款编外聘用待遇 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款编外聘用待遇。公立医疗和科研机构编外聘用的蒙医药从业人员，其专业技术职务晋升及基本薪酬标准参照事业编制人员标准 -/
def usesEstablishedStaffStandards (coveredPublicInstitution outsideEstablishment practitioner : Bool) : Bool :=
  coveredPublicInstitution && outsideEstablishment && practitioner

theorem contractPersonnelReferenceConditions (outsideEstablishment practitioner : Bool) :
    usesEstablishedStaffStandards true outsideEstablishment practitioner = true ↔
      outsideEstablishment = true ∧ practitioner = true := by
  cases outsideEstablishment <;> cases practitioner <;> decide

example : usesEstablishedStaffStandards true true true = true := by decide
example : usesEstablishedStaffStandards false true true = false := by decide
```

</details>

### [呼和浩特市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2)

2020年7月23日内蒙古自治区人大常委会批准修正。

> 第十六条　重点养犬管理区内，每户限养一只犬，不得饲养烈性犬和有攻击性的大型犬，具体品种由市公安机关确定并公布。

[第 16 条 · 全文 · 查看 Lean 形式化](呼和浩特市养犬管理规定.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsKeepingRule (dogs : Nat) (keepsProhibitedBreed : Bool) : Prop :=
  dogs ≤ 1 ∧ keepsProhibitedBreed = false

theorem one_dog_iff (keepsProhibitedBreed : Bool) :
    meetsKeepingRule 1 keepsProhibitedBreed ↔ keepsProhibitedBreed = false := by
  simp [meetsKeepingRule]

example : meetsKeepingRule 1 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 2 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 1 true := by
  unfold meetsKeepingRule
  decide
```

</details>

### [呼和浩特市城市中小学幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557)

索引公布日 2021-11-26，施行日 2021-11-26。

> 第六条　市规划行政主管部门会同教育、国土和发展改革等行政主管部门，编制本市城市中小学、幼儿园布局规划，经市人民政府批准后公布实施。各区人民政府应当依据本市城市中小学、幼儿园布局规划，编制本区中小学、幼儿园布局方案，确定中小学、幼儿园建设用地位置和界线。
> 城市中小学、幼儿园布局规划因城市发展和人口变化确需调整、变更的，应当由区人民政府提出，经市教育、规划行政主管部门同意，报市人民政府批准。

[第 6 条 · 第二款布局规划调整 · 查看 Lean 形式化](呼和浩特市城市中小学幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款布局规划调整。城市发展和人口变化导致确需调整时，区政府提出，市教育和规划主管部门同意，市政府批准。 -/
def layoutAdjustmentProcedure (required districtProposal educationConsent planningConsent cityApproval : Bool) : Bool :=
  required && districtProposal && educationConsent && planningConsent && cityApproval

theorem layoutAdjustmentRequiresCityApproval (required district education planning : Bool) :
    layoutAdjustmentProcedure required district education planning false = false := by
  simp [layoutAdjustmentProcedure]

example : layoutAdjustmentProcedure true true true true true = true := by decide
example : layoutAdjustmentProcedure true true false true true = false := by decide
```

</details>

> 第九条　中小学、幼儿园的生均用地标准，应当符合下列规定：
> （一）新区开发建设的中小学、幼儿园，中学生均用地不低于20平方米，小学生均用地不低于15平方米，幼儿园生均用地不低于13平方米；
> （二）旧城区改造建设的中小学、幼儿园，中学生均用地不低于15平方米，小学生均用地不低于12平方米，幼儿园生均用地不低于10平方米；
> （三）职业中学和寄宿制学校应当根据需要适当提高生均用地标准。

[第 9 条 · 第一至三项生均用地 · 查看 Lean 形式化](呼和浩特市城市中小学幼儿园规划建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至三项生均用地。以整数面积和学生人数交叉相乘检验基础标准，职业中学和寄宿制学校所需的额外面积按外部评估录入。 -/
inductive SchoolLevel where
  | middle | primary | kindergarten

def minimumAreaPerStudent (newDistrict : Bool) (level : SchoolLevel) : Nat :=
  match newDistrict, level with
  | true, .middle => 20
  | true, .primary => 15
  | true, .kindergarten => 13
  | false, .middle => 15
  | false, .primary => 12
  | false, .kindergarten => 10

def landAreaMeetsStandard (newDistrict : Bool) (level : SchoolLevel)
    (students area extraPerStudent : Nat) : Prop :=
  0 < students ∧ students * (minimumAreaPerStudent newDistrict level + extraPerStudent) ≤ area

theorem oldDistrictPrimaryBase (students area : Nat) :
    landAreaMeetsStandard false .primary students area 0 ↔
      0 < students ∧ students * 12 ≤ area := by rfl

example : landAreaMeetsStandard false .primary 10 120 0 := by
  unfold landAreaMeetsStandard minimumAreaPerStudent
  decide
example : ¬ landAreaMeetsStandard true .middle 10 209 1 := by
  unfold landAreaMeetsStandard minimumAreaPerStudent
  decide
```

</details>

> 第十四条　城市新区开发时按规划配套建设的中小学、幼儿园，应当与开发建设项目同时规划、同时征地、同时设计、同时交付使用。

[第 14 条 · 新区按规划配套建设 · 查看 Lean 形式化](呼和浩特市城市中小学幼儿园规划建设条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新区按规划配套建设。在城市新区开发按规划配建学校、幼儿园时，检验与开发项目的四项同步。 -/
def coordinatedSchoolConstruction (newDistrictPlannedSupport
    planning landAcquisition design delivery : Bool) : Bool :=
  !newDistrictPlannedSupport || (planning && landAcquisition && design && delivery)

theorem nonsynchronousDeliveryFails (planning landAcquisition design : Bool) :
    coordinatedSchoolConstruction true planning landAcquisition design false = false := by
  simp [coordinatedSchoolConstruction]

example : coordinatedSchoolConstruction true true true true true = true := by decide
example : coordinatedSchoolConstruction true true false true true = false := by decide
```

</details>

### [呼和浩特市生物制造产业创新发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98)

索引公布日 2026-09-21。

> 第三十条　本条例自2026年10月15日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261015 day

theorem boundary : ¬ started 20261014 ∧ started 20261015 := by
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
| [呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定](原文/呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee) | 15 | [第 7 条 · 可选程序对象核对](条文补录2901.lean#L68) · [8](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [9](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L32) · [第 11 条 · 条件许可行为](条文补录901.lean#L103) · [13](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L53) |
| [呼和浩特市促进中医药发展办法](原文/呼和浩特市促进中医药发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a) | 21 | [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [6](呼和浩特市促进中医药发展办法.lean#L11) · [7](呼和浩特市促进中医药发展办法.lean#L26) · [8](呼和浩特市促进中医药发展办法.lean#L43) · [9](呼和浩特市促进中医药发展办法.lean#L60) · [第 10 条 · 阶段义务](条文补录501.lean#L119) · [第 11 条 · 会同办理](条文补录1201.lean#L117) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 加强工作](条文补录1701.lean#L25) · [第 14 条 · 并列两项任务](条文补录1101.lean#L65) · [第 17 条 · 并列两项任务](条文补录1101.lean#L78) · [第 18 条 · 条件义务](条文补录401.lean#L106) |
| [呼和浩特市养犬管理规定](原文/呼和浩特市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2) | 31 | [第 6 条 · 分项义务](条文补录301.lean#L49) · [第 8 条 · 分项义务](条文补录301.lean#L71) · [第 9 条 · 职责分工事项](条文补录801.lean#L71) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 鼓励事项](条文补录1501.lean#L54) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [16](呼和浩特市养犬管理规定.lean#L15) · [第 17 条 · 清单义务适用](条文补录2001.lean#L69) · [第 19 条 · 日数余量](条文补录001.lean#L275) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 罚款区间](条文补录001.lean#L288) · [第 25 条 · 罚款区间](条文补录001.lean#L301) · [第 27 条 · 罚款区间](条文补录001.lean#L314) · [第 28 条 · 罚款区间](条文补录001.lean#L330) |
| [呼和浩特市城市中小学幼儿园规划建设条例](原文/呼和浩特市城市中小学幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557) | 25 | [第 4 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 5 条 · 适应关系核对](条文补录2701.lean#L51) · [6](呼和浩特市城市中小学幼儿园规划建设条例.lean#L11) · [第 7 条 · 阶段义务](条文补录501.lean#L236) · [第 8 条 · 清单义务适用](条文补录2001.lean#L83) · [9](呼和浩特市城市中小学幼儿园规划建设条例.lean#L27) · [第 11 条 · 办理管理主体](条文补录2201.lean#L129) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L64) · [14](呼和浩特市城市中小学幼儿园规划建设条例.lean#L62) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 限期指令核对](条文补录2601.lean#L40) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L104) |
| [呼和浩特市中心城区环城水带保护条例](原文/呼和浩特市中心城区环城水带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6) | 27 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 组织开展活动](条文补录1701.lean#L12) · [第 7 条 · 权利行使对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 规定要求核对](条文补录1401.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L28) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 分句条件禁止](条文补录601.lean#L14) · [第 15 条 · 及时办理](条文补录1201.lean#L13) · [第 16 条 · 义务](行为规范001.lean#L154) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 18 条 · 标准规范核对](条文补录1401.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 规定要求核对](条文补录1401.lean#L39) · [第 21 条 · 禁止行为](条文补录001.lean#L14) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 罚款区间](条文补录001.lean#L38) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 27 条 · 施行日](条文补录001.lean#L52) |
| [呼和浩特市人民代表大会代表工作条例](原文/呼和浩特市人民代表大会代表工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c) | 45 | [第 4 条 · 义务](行为规范001.lean#L161) · [第 6 条 · 清单义务适用](条文补录2001.lean#L13) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 15 条 · 阶段义务](条文补录501.lean#L28) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 主体许可行为](条文补录901.lean#L12) · [第 19 条 · 主体许可行为](条文补录901.lean#L25) · [第 20 条 · 主体许可行为](条文补录901.lean#L38) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 条件许可行为](条文补录901.lean#L51) · [第 29 条 · 直接负责事项](条文补录801.lean#L26) · [第 31 条 · 义务](行为规范001.lean#L165) · [第 32 条 · 主体权利行使](条文补录901.lean#L64) · [第 33 条 · 数量上限](条文补录101.lean#L13) · [第 34 条 · 任一情形](条文补录001.lean#L65) · [第 35 条 · 列举情形之一](条文补录301.lean#L14) · [第 36 条 · 任一情形](条文补录001.lean#L84) · [第 41 条 · 及时办理](条文补录1201.lean#L26) · [第 43 条 · 办理管理主体](条文补录2201.lean#L12) |
| [呼和浩特市人民代表大会及其常务委员会立法条例](原文/呼和浩特市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3) | 68 | [第 3 条 · 及时办理](条文补录1201.lean#L39) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 制定编制主体](条文补录2201.lean#L25) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 11 条 · 会同职责核对](条文补录2801.lean#L26) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 制定文件](条文补录1601.lean#L25) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 派员职责核对](条文补录2801.lean#L39) · [第 29 条 · 过半数](条文补录101.lean#L25) · [第 30 条 · 条件许可行为](条文补录901.lean#L77) · [第 31 条 · 条件义务](条文补录401.lean#L54) · [第 36 条 · 派员职责核对](条文补录2801.lean#L52) · [第 37 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 38 条 · 条件义务](条文补录401.lean#L67) · [第 40 条 · 报告报送要求](条文补录2401.lean#L11) · [第 41 条 · 数量下限](条文补录101.lean#L38) · [第 42 条 · 过半数](条文补录101.lean#L49) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 51 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 53 条 · 过半数](条文补录101.lean#L66) · [第 55 条 · 并列行为核对](条文补录2301.lean#L12) · [第 58 条 · 义务](行为规范001.lean#L20) · [第 61 条 · 条件义务](条文补录401.lean#L80) · [第 62 条 · 决定审批主体](条文补录2201.lean#L38) |
| [呼和浩特市人民代表大会常务委员会工作条例](原文/呼和浩特市人民代表大会常务委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94) | 57 | [第 20 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 21 条 · 立即办理](条文补录1201.lean#L52) · [第 23 条 · 条件许可行为](条文补录901.lean#L90) · [第 24 条 · 过半数](条文补录101.lean#L79) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 27 条 · 并列行为核对](条文补录2301.lean#L26) · [第 28 条 · 阶段义务](条文补录501.lean#L67) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 31 条 · 报告报送要求](条文补录2401.lean#L24) · [第 32 条 · 过半数](条文补录101.lean#L92) · [第 50 条 · 义务](行为规范001.lean#L27) · [第 51 条 · 并列四项任务](条文补录1101.lean#L13) · [第 52 条 · 听取职责核对](条文补录2801.lean#L78) |
| [呼和浩特市人民代表大会常务委员会议事规则](原文/呼和浩特市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062) | 39 | [第 2 条 · 义务](行为规范001.lean#L34) · [第 4 条 · 义务](行为规范001.lean#L38) · [第 5 条 · 决定审批主体](条文补录2201.lean#L51) · [第 6 条 · 过半数](条文补录101.lean#L105) · [第 7 条 · 制定编制主体](条文补录2201.lean#L64) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 10 条 · 及时办理](条文补录1201.lean#L65) · [第 12 条 · 及时办理](条文补录1201.lean#L78) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 17 条 · 附件内容核对](条文补录3001.lean#L25) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 24 条 · 条件许可行为](条文补录901.lean#L116) · [第 27 条 · 及时办理](条文补录1201.lean#L91) · [第 29 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 30 条 · 分句条件义务](条文补录601.lean#L53) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 35 条 · 过半数](条文补录101.lean#L121) |
| [呼和浩特市人民代表大会议事规则](原文/呼和浩特市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258) | 67 | [第 5 条 · 决定审批主体](条文补录2201.lean#L77) · [第 6 条 · 办理程度核对](条文补录2501.lean#L26) · [第 12 条 · 比例下限](条文补录101.lean#L136) · [第 16 条 · 过半数](条文补录101.lean#L151) · [第 19 条 · 报告报送要求](条文补录2401.lean#L37) · [第 20 条 · 过半数](条文补录101.lean#L165) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 28 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 29 条 · 组织实施主体](条文补录2201.lean#L90) · [第 30 条 · 过半数](条文补录101.lean#L179) · [第 36 条 · 义务](行为规范001.lean#L172) · [第 37 条 · 报告报送要求](条文补录2401.lean#L50) · [第 39 条 · 决定审批主体](条文补录2201.lean#L103) · [第 40 条 · 阶段义务](条文补录501.lean#L93) · [第 41 条 · 报告报送要求](条文补录2401.lean#L63) · [第 46 条 · 数量下限](条文补录101.lean#L195) · [第 48 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 56 条 · 主体许可行为](条文补录901.lean#L129) · [第 57 条 · 条件义务](条文补录401.lean#L93) · [第 58 条 · 义务](行为规范001.lean#L176) · [第 62 条 · 过半数](条文补录101.lean#L212) · [第 66 条 · 及时办理](条文补录1201.lean#L104) · [第 67 条 · 施行日](条文补录001.lean#L104) |
| [呼和浩特市住宅小区物业管理条例](原文/呼和浩特市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a) | 53 | [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 鼓励事项](条文补录1501.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L26) · [第 6 条 · 并列两项任务](条文补录1101.lean#L39) · [第 7 条 · 清单职责适用](条文补录2001.lean#L41) · [第 8 条 · 清单职责适用](条文补录2001.lean#L55) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 11 条 · 分句条件义务](条文补录601.lean#L66) · [第 12 条 · 直接负责事项](条文补录801.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L183) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 义务](行为规范001.lean#L187) · [第 17 条 · 全部条件](条文补录001.lean#L117) · [第 18 条 · 公示公开要求](条文补录2401.lean#L76) · [第 19 条 · 日数余量](条文补录001.lean#L136) · [第 20 条 · 并列行为核对](条文补录2301.lean#L40) · [第 22 条 · 日数余量](条文补录001.lean#L154) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 24 条 · 期限余量](数值规则.lean#L26) · [第 25 条 · 主体许可行为](条文补录901.lean#L142) · [第 26 条 · 义务](行为规范001.lean#L191) · [第 27 条 · 义务](行为规范001.lean#L195) · [第 29 条 · 办理管理主体](条文补录2201.lean#L116) · [第 30 条 · 并列四项任务](条文补录1101.lean#L52) · [第 33 条 · 义务](行为规范001.lean#L199) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 36 条 · 配合职责核对](条文补录2801.lean#L91) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 39 条 · 日数余量](条文补录001.lean#L168) · [第 41 条 · 禁止行为](条文补录001.lean#L181) · [第 42 条 · 阶段义务](条文补录501.lean#L106) · [第 45 条 · 明示途径核对](条文补录2701.lean#L12) · [第 46 条 · 义务](行为规范001.lean#L203) · [第 47 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 49 条 · 罚款区间](条文补录001.lean#L200) · [第 50 条 · 罚款区间](条文补录001.lean#L213) · [第 51 条 · 限期指令核对](条文补录2601.lean#L12) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 53 条 · 施行日](条文补录001.lean#L226) |
| [呼和浩特市全民义务植树条例](原文/呼和浩特市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a) | 23 | [第 2 条 · 义务](行为规范001.lean#L210) · [第 4 条 · 未满周岁](条文补录101.lean#L225) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 15 条 · 加强工作](条文补录1701.lean#L38) · [第 16 条 · 办理程度核对](条文补录2501.lean#L65) · [第 17 条 · 及时办理](条文补录1201.lean#L130) · [第 20 条 · 任一情形](条文补录001.lean#L239) · [第 21 条 · 条件许可行为](条文补录901.lean#L155) |
| [呼和浩特市公路路政管理条例](原文/呼和浩特市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L32) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 禁止行为](条文补录001.lean#L255) · [第 10 条 · 数量下限](条文补录101.lean#L237) · [第 12 条 · 禁止](行为规范001.lean#L217) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 16 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 标准规范核对](条文补录1401.lean#L65) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L119) · [第 21 条 · 明示途径核对](条文补录2701.lean#L25) · [第 26 条 · 罚款区间](数值规则.lean#L39) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) |
| [呼和浩特市再生水利用管理条例](原文/呼和浩特市再生水利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 并列五项任务](条文补录1101.lean#L91) · [第 7 条 · 义务](行为规范001.lean#L224) · [第 11 条 · 阶段义务](条文补录501.lean#L132) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 15 条 · 提前量](条文补录101.lean#L254) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 18 条 · 条件义务](条文补录401.lean#L145) · [第 19 条 · 分项义务](条文补录301.lean#L105) · [第 20 条 · 禁止行为](条文补录001.lean#L343) · [第 21 条 · 任一情形](条文补录001.lean#L362) · [第 22 条 · 罚款区间](条文补录001.lean#L378) · [第 23 条 · 罚款区间](数值规则.lean#L52) · [第 24 条 · 罚款区间](条文补录001.lean#L391) · [第 25 条 · 罚款区间](条文补录001.lean#L404) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L52) |
| [呼和浩特市博物馆发展促进条例](原文/呼和浩特市博物馆发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L231) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 标准规范核对](条文补录1401.lean#L78) · [第 13 条 · 义务](行为规范001.lean#L235) · [第 14 条 · 并列依据核对](条文补录2301.lean#L54) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 16 条 · 推动职责核对](条文补录2801.lean#L130) · [第 18 条 · 并列两项任务](条文补录1101.lean#L104) · [第 19 条 · 义务](行为规范001.lean#L239) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 22 条 · 文书及材料核对](条文补录3001.lean#L90) · [第 23 条 · 条件义务](条文补录401.lean#L158) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 30 条 · 鼓励事项](条文补录1501.lean#L68) · [第 31 条 · 并列四项任务](条文补录1101.lean#L117) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 35 条 · 并列三项任务](条文补录1101.lean#L130) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 40 条 · 组织职责核对](条文补录2801.lean#L143) · [第 41 条 · 加强工作](条文补录1701.lean#L64) · [第 42 条 · 义务](行为规范001.lean#L243) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 45 条 · 施行日](条文补录001.lean#L419) |
| [呼和浩特市古树名木保护条例](原文/呼和浩特市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297) | 29 | [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 6 条 · 并列四项任务](条文补录1101.lean#L143) · [第 7 条 · 分句条件义务](条文补录601.lean#L144) · [第 8 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 及时办理](条文补录1201.lean#L143) · [第 12 条 · 义务](行为规范001.lean#L250) · [第 13 条 · 义务](行为规范001.lean#L254) · [第 14 条 · 日数余量](条文补录001.lean#L432) · [第 15 条 · 义务](行为规范001.lean#L258) · [第 16 条 · 义务](行为规范001.lean#L262) · [第 17 条 · 及时办理](条文补录1201.lean#L156) · [第 18 条 · 义务](行为规范001.lean#L266) · [第 19 条 · 普遍禁止](条文补录701.lean#L53) · [第 21 条 · 禁止行为](条文补录001.lean#L456) · [第 23 条 · 义务](行为规范001.lean#L270) · [第 24 条 · 期限余量](数值规则.lean#L65) · [第 26 条 · 罚款区间](条文补录001.lean#L475) · [第 27 条 · 罚款区间](条文补录001.lean#L488) |
| [呼和浩特市国防教育条例](原文/呼和浩特市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be) | 26 | [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 9 条 · 数量下限](条文补录101.lean#L265) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L45) · [第 13 条 · 义务](行为规范001.lean#L49) · [第 15 条 · 义务](行为规范001.lean#L53) · [第 16 条 · 主体许可行为](条文补录901.lean#L168) · [第 17 条 · 义务](行为规范001.lean#L57) · [第 19 条 · 义务](行为规范001.lean#L61) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 23 条 · 义务](行为规范001.lean#L65) |
| [呼和浩特市地名管理条例](原文/呼和浩特市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7) | 37 | [第 4 条 · 条件义务](条文补录401.lean#L171) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L277) · [第 8 条 · 义务](行为规范001.lean#L281) · [第 12 条 · 期限余量](数值规则.lean#L78) · [第 13 条 · 日数余量](条文补录001.lean#L502) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 17 条 · 规定要求核对](条文补录1401.lean#L91) · [第 23 条 · 规定要求核对](条文补录1401.lean#L104) · [第 25 条 · 禁止](行为规范001.lean#L285) · [第 26 条 · 任一情形](条文补录001.lean#L517) · [第 27 条 · 工作日数余量](条文补录001.lean#L534) · [第 28 条 · 鼓励事项](条文补录1501.lean#L110) · [第 29 条 · 义务](行为规范001.lean#L289) · [第 30 条 · 条件义务](条文补录401.lean#L184) · [第 31 条 · 罚款区间](条文补录001.lean#L547) · [第 32 条 · 限期指令核对](条文补录2601.lean#L26) · [第 33 条 · 倍数罚款](条文补录101.lean#L276) · [第 34 条 · 罚款区间](条文补录001.lean#L560) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L78) |
| [呼和浩特市城乡规划条例](原文/呼和浩特市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc) | 76 | [第 4 条 · 各级职责](条文补录701.lean#L66) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 7 条 · 并列三项任务](条文补录1101.lean#L156) · [第 8 条 · 直接负责事项](条文补录801.lean#L161) · [第 12 条 · 阶段义务](条文补录501.lean#L145) · [第 15 条 · 分项义务](条文补录301.lean#L142) · [第 17 条 · 阶段义务](条文补录501.lean#L158) · [第 18 条 · 阶段义务](条文补录501.lean#L171) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 数量下限](条文补录101.lean#L290) · [第 21 条 · 义务](行为规范001.lean#L296) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 26 条 · 公示公开要求](条文补录2401.lean#L89) · [第 27 条 · 条件义务](条文补录401.lean#L197) · [第 28 条 · 义务](行为规范001.lean#L300) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 31 条 · 如实提供](条文补录1201.lean#L182) · [第 34 条 · 数量上限](条文补录101.lean#L302) · [第 36 条 · 数量上限](条文补录101.lean#L313) · [第 39 条 · 数量上限](条文补录101.lean#L327) · [第 40 条 · 条件许可行为](条文补录901.lean#L181) · [第 42 条 · 数量上限](条文补录101.lean#L339) · [第 44 条 · 阶段义务](条文补录501.lean#L184) · [第 45 条 · 数量下限](条文补录101.lean#L350) · [第 47 条 · 阶段义务](条文补录501.lean#L197) · [第 49 条 · 阶段义务](条文补录501.lean#L210) · [第 50 条 · 数量上限](条文补录101.lean#L362) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 54 条 · 两项禁止](条文补录601.lean#L157) · [第 55 条 · 条件义务](条文补录401.lean#L210) · [第 56 条 · 并列行为核对](条文补录2301.lean#L68) · [第 57 条 · 条件义务](条文补录401.lean#L223) · [第 58 条 · 任一情形](条文补录001.lean#L573) · [第 60 条 · 分句条件义务](条文补录601.lean#L170) · [第 61 条 · 义务](行为规范001.lean#L304) · [第 62 条 · 义务](行为规范001.lean#L308) · [第 64 条 · 义务与禁止](条文补录601.lean#L183) · [第 65 条 · 阶段义务](条文补录501.lean#L223) · [第 66 条 · 并列公开核对](条文补录2301.lean#L82) · [第 71 条 · 条件义务](条文补录401.lean#L236) · [第 72 条 · 罚款区间](数值规则.lean#L92) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 75 条 · 主体许可行为](条文补录901.lean#L194) |
| [呼和浩特市城市供水用水条例](原文/呼和浩特市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887) | 69 | [第 5 条 · 义务](行为规范001.lean#L315) · [第 6 条 · 义务](行为规范001.lean#L319) · [第 7 条 · 义务](行为规范001.lean#L323) · [第 8 条 · 义务](行为规范001.lean#L327) · [第 9 条 · 分句条件义务](条文补录601.lean#L196) · [第 10 条 · 并列行为核对](条文补录2301.lean#L96) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 15 条 · 日数余量](条文补录001.lean#L591) · [第 16 条 · 并列行为核对](条文补录2301.lean#L110) · [第 18 条 · 义务](行为规范001.lean#L331) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 21 条 · 标准规范核对](条文补录1401.lean#L117) · [第 22 条 · 义务](行为规范001.lean#L335) · [第 23 条 · 义务](行为规范001.lean#L339) · [第 25 条 · 办理管理主体](条文补录2201.lean#L142) · [第 26 条 · 义务](行为规范001.lean#L343) · [第 27 条 · 分句条件义务](条文补录601.lean#L209) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 30 条 · 义务](行为规范001.lean#L347) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 33 条 · 提前量](条文补录101.lean#L375) · [第 34 条 · 工作日数余量](条文补录001.lean#L606) · [第 35 条 · 义务](行为规范001.lean#L351) · [第 36 条 · 义务](行为规范001.lean#L355) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 39 条 · 日数余量](条文补录001.lean#L620) · [第 40 条 · 条件义务](条文补录401.lean#L249) · [第 42 条 · 义务](行为规范001.lean#L359) · [第 43 条 · 工作日数余量](条文补录001.lean#L633) · [第 45 条 · 提前量](条文补录101.lean#L387) · [第 46 条 · 分项禁止](条文补录301.lean#L164) · [第 47 条 · 义务](行为规范001.lean#L363) · [第 49 条 · 义务](行为规范001.lean#L367) · [第 50 条 · 义务](行为规范001.lean#L371) · [第 52 条 · 义务](行为规范001.lean#L375) · [第 53 条 · 义务](行为规范001.lean#L379) · [第 54 条 · 鼓励事项](条文补录1501.lean#L124) · [第 56 条 · 罚款区间](条文补录001.lean#L646) · [第 57 条 · 罚款区间](条文补录001.lean#L659) · [第 58 条 · 罚款区间](条文补录001.lean#L672) · [第 59 条 · 罚款区间](条文补录001.lean#L685) · [第 60 条 · 罚款区间](条文补录001.lean#L698) · [第 61 条 · 罚款区间](数值规则.lean#L105) · [第 62 条 · 罚款区间](条文补录001.lean#L711) · [第 63 条 · 罚款区间](条文补录001.lean#L724) · [第 64 条 · 罚款区间](条文补录001.lean#L737) · [第 65 条 · 限期指令核对](条文补录2601.lean#L54) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L117) |
| [呼和浩特市城市供热管理条例](原文/呼和浩特市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409) | 51 | [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 并列原则核对](条文补录1401.lean#L130) · [第 6 条 · 制定编制主体](条文补录2201.lean#L155) · [第 7 条 · 分句条件义务](条文补录601.lean#L222) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 11 条 · 清单义务适用](条文补录2001.lean#L97) · [第 12 条 · 办理程度核对](条文补录2501.lean#L156) · [第 13 条 · 阶段义务](条文补录501.lean#L249) · [第 15 条 · 条件许可行为](条文补录901.lean#L207) · [第 17 条 · 阶段义务](条文补录501.lean#L262) · [第 18 条 · 禁止行为](条文补录001.lean#L750) · [第 21 条 · 义务](行为规范001.lean#L386) · [第 23 条 · 日数余量](条文补录001.lean#L770) · [第 25 条 · 阶段义务](条文补录501.lean#L275) · [第 26 条 · 义务](行为规范001.lean#L390) · [第 28 条 · 义务](行为规范001.lean#L394) · [第 29 条 · 配合职责核对](条文补录2801.lean#L169) · [第 30 条 · 禁止行为](条文补录001.lean#L787) · [第 32 条 · 并列行为核对](条文补录2301.lean#L124) · [第 34 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 35 条 · 义务](行为规范001.lean#L398) · [第 36 条 · 义务](行为规范001.lean#L402) · [第 37 条 · 义务](行为规范001.lean#L406) · [第 38 条 · 阶段义务](条文补录501.lean#L288) · [第 39 条 · 阶段义务](条文补录501.lean#L301) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 41 条 · 期限余量](数值规则.lean#L118) · [第 43 条 · 罚款区间](条文补录001.lean#L805) · [第 44 条 · 罚款区间](条文补录001.lean#L818) · [第 45 条 · 罚款区间](条文补录001.lean#L831) · [第 46 条 · 罚款区间](条文补录001.lean#L852) |
| [呼和浩特市城市公共汽车客运管理条例](原文/呼和浩特市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826) | 38 | [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [第 5 条 · 并列原则核对](条文补录1401.lean#L143) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 7 条 · 义务](行为规范001.lean#L413) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 9 条 · 义务](行为规范001.lean#L417) · [第 10 条 · 义务](行为规范001.lean#L421) · [第 11 条 · 协调关系核对](条文补录2701.lean#L77) · [第 13 条 · 义务](行为规范001.lean#L425) · [第 15 条 · 义务](行为规范001.lean#L429) · [第 16 条 · 条件义务](条文补录401.lean#L262) · [第 20 条 · 期限余量](数值规则.lean#L132) · [第 21 条 · 分项义务](条文补录301.lean#L189) · [第 22 条 · 分项义务](条文补录301.lean#L214) · [第 23 条 · 规定要求核对](条文补录1401.lean#L156) · [第 24 条 · 分项义务](条文补录301.lean#L236) · [第 26 条 · 任一情形](条文补录001.lean#L865) · [第 28 条 · 义务](行为规范001.lean#L433) · [第 30 条 · 分项禁止](条文补录301.lean#L257) · [第 31 条 · 罚款区间](条文补录001.lean#L881) · [第 32 条 · 罚款区间](条文补录001.lean#L894) · [第 33 条 · 罚款区间](条文补录001.lean#L910) · [第 34 条 · 罚款区间](条文补录001.lean#L923) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) |
| [呼和浩特市城市房地产交易管理条例](原文/呼和浩特市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a) | 36 | [第 3 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 8 条 · 阶段义务](条文补录501.lean#L314) · [第 10 条 · 日数余量](条文补录001.lean#L938) · [第 11 条 · 并列义务](条文补录401.lean#L275) · [第 13 条 · 登记备案要求](条文补录2401.lean#L102) · [第 14 条 · 条件义务](条文补录401.lean#L288) · [第 17 条 · 清单义务适用](条文补录2001.lean#L111) · [第 21 条 · 列举情形之一](条文补录301.lean#L276) · [第 25 条 · 全部条件](条文补录001.lean#L952) · [第 26 条 · 期限余量](数值规则.lean#L146) · [第 27 条 · 义务](行为规范001.lean#L440) · [第 30 条 · 登记备案要求](条文补录2401.lean#L115) · [第 31 条 · 禁止行为](条文补录001.lean#L968) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L143) |
| [呼和浩特市城市排水管理条例](原文/呼和浩特市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65) | 29 | [第 3 条 · 地域和事项](条文补录301.lean#L297) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 9 条 · 条件义务](条文补录401.lean#L301) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 15 条 · 并列义务](条文补录401.lean#L314) · [第 16 条 · 分项义务](条文补录301.lean#L313) · [第 17 条 · 义务](行为规范001.lean#L447) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L125) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 22 条 · 义务接收对象核对](条文补录2901.lean#L110) · [第 23 条 · 及时办理](条文补录1201.lean#L208) · [第 26 条 · 罚款区间](数值规则.lean#L160) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L156) |
| [呼和浩特市城市绿化条例](原文/呼和浩特市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4) | 60 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [第 9 条 · 规划方案核对](条文补录1401.lean#L169) · [第 14 条 · 数量下限](条文补录101.lean#L399) · [第 15 条 · 并列原则核对](条文补录1401.lean#L182) · [第 16 条 · 两项明确义务](条文补录601.lean#L274) · [第 18 条 · 义务](行为规范001.lean#L454) · [第 19 条 · 鼓励事项](条文补录1501.lean#L138) · [第 25 条 · 条件义务](条文补录401.lean#L327) · [第 26 条 · 期限余量](数值规则.lean#L173) · [第 28 条 · 任一情形](条文补录001.lean#L986) · [第 29 条 · 任一情形](条文补录001.lean#L1003) · [第 31 条 · 禁止行为](条文补录001.lean#L1021) · [第 32 条 · 日数余量](条文补录001.lean#L1044) · [第 33 条 · 条件义务](条文补录401.lean#L340) · [第 34 条 · 组织实施主体](条文补录2201.lean#L168) · [第 35 条 · 并列行为核对](条文补录2301.lean#L138) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 41 条 · 条件义务](条文补录401.lean#L353) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 52 条 · 罚款区间](条文补录001.lean#L1057) · [第 53 条 · 罚款区间](条文补录001.lean#L1070) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L169) |
| [呼和浩特市城市道路设施管理条例](原文/呼和浩特市城市道路设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea) | 43 | [第 8 条 · 义务](行为规范001.lean#L461) · [第 9 条 · 义务](行为规范001.lean#L465) · [第 10 条 · 条件义务](条文补录401.lean#L366) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 13 条 · 阶段义务](条文补录501.lean#L327) · [第 14 条 · 条件禁止](条文补录401.lean#L379) · [第 15 条 · 义务](行为规范001.lean#L469) · [第 16 条 · 并列行为核对](条文补录2301.lean#L152) · [第 18 条 · 阶段义务](条文补录501.lean#L340) · [第 20 条 · 禁止行为](条文补录001.lean#L1083) · [第 21 条 · 条件义务](条文补录401.lean#L392) · [第 22 条 · 条件义务](条文补录401.lean#L405) · [第 23 条 · 日数余量](条文补录001.lean#L1101) · [第 25 条 · 分句条件义务](条文补录601.lean#L287) · [第 26 条 · 工作日数余量](条文补录001.lean#L1121) · [第 27 条 · 比例下限](条文补录101.lean#L413) · [第 28 条 · 并列行为核对](条文补录2301.lean#L166) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 31 条 · 罚款区间](条文补录001.lean#L1134) · [第 32 条 · 限期指令核对](条文补录2601.lean#L68) · [第 34 条 · 罚款区间](数值规则.lean#L188) · [第 36 条 · 罚款区间](条文补录001.lean#L1147) · [第 37 条 · 罚款区间](条文补录001.lean#L1160) · [第 38 条 · 罚款上限](条文补录101.lean#L427) · [第 39 条 · 罚款上限](条文补录101.lean#L442) · [第 40 条 · 罚款区间](条文补录001.lean#L1178) |
| [呼和浩特市基本菜田保护条例](原文/呼和浩特市基本菜田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L333) · [第 4 条 · 义务](行为规范001.lean#L476) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 11 条 · 分句条件义务](条文补录601.lean#L326) · [第 12 条 · 义务](行为规范001.lean#L480) · [第 15 条 · 义务](行为规范001.lean#L484) · [第 16 条 · 条件义务](条文补录401.lean#L418) · [第 22 条 · 责令事项核对](条文补录2601.lean#L82) · [第 24 条 · 明示途径核对](条文补录2701.lean#L103) · [第 25 条 · 罚款上限](条文补录101.lean#L453) · [第 28 条 · 罚款区间](数值规则.lean#L201) |
| [呼和浩特市大气污染防治条例](原文/呼和浩特市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327) | 42 | [第 2 条 · 地域和事项](条文补录301.lean#L349) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 公示公开要求](条文补录2401.lean#L128) · [第 6 条 · 职责分工事项](条文补录801.lean#L251) · [第 9 条 · 义务](行为规范001.lean#L491) · [第 10 条 · 及时办理](条文补录1201.lean#L234) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 12 条 · 分句条件义务](条文补录601.lean#L352) · [第 13 条 · 主体权利行使](条文补录901.lean#L220) · [第 15 条 · 义务](行为规范001.lean#L495) · [第 16 条 · 办理程度核对](条文补录2501.lean#L182) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 18 条 · 义务](行为规范001.lean#L499) · [第 19 条 · 义务](行为规范001.lean#L503) · [第 20 条 · 普遍禁止](条文补录701.lean#L79) · [第 21 条 · 主体许可行为](条文补录901.lean#L233) · [第 22 条 · 并列行为核对](条文补录2301.lean#L180) · [第 23 条 · 分句条件禁止](条文补录601.lean#L365) · [第 24 条 · 鼓励事项](条文补录1501.lean#L152) · [第 25 条 · 义务](行为规范001.lean#L507) · [第 26 条 · 分句条件义务](条文补录601.lean#L378) · [第 27 条 · 义务](行为规范001.lean#L511) · [第 28 条 · 义务](行为规范001.lean#L515) · [第 29 条 · 数量下限](条文补录101.lean#L464) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 32 条 · 义务](行为规范001.lean#L519) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 40 条 · 罚款区间](数值规则.lean#L214) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L182) |
| [呼和浩特市大青山前坡生态保护条例](原文/呼和浩特市大青山前坡生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82) | 31 | [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 10 条 · 义务](行为规范001.lean#L526) · [第 11 条 · 条件义务](条文补录401.lean#L431) · [第 12 条 · 条件义务](条文补录401.lean#L444) · [第 13 条 · 清单禁止适用](条文补录2001.lean#L139) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 24 条 · 规定要求核对](条文补录1401.lean#L195) · [第 25 条 · 明示途径核对](条文补录2701.lean#L116) · [第 26 条 · 罚款区间](条文补录001.lean#L1191) · [第 27 条 · 罚款区间](条文补录001.lean#L1204) · [第 28 条 · 罚款区间](数值规则.lean#L227) |
| [呼和浩特市大黑河郊野公园生态保护条例](原文/呼和浩特市大黑河郊野公园生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b) | 32 | [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 直接负责事项](条文补录801.lean#L296) · [第 7 条 · 并列义务](条文补录401.lean#L457) · [第 8 条 · 加强工作](条文补录1701.lean#L77) · [第 9 条 · 权利行使对象核对](条文补录2901.lean#L124) · [第 10 条 · 义务](行为规范001.lean#L533) · [第 12 条 · 清单禁止适用](条文补录2001.lean#L153) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 14 条 · 条件义务](条文补录401.lean#L470) · [第 15 条 · 义务](行为规范001.lean#L537) · [第 16 条 · 禁止行为](条文补录001.lean#L1218) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L541) · [第 22 条 · 义务](行为规范001.lean#L545) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 25 条 · 分句条件义务](条文补录601.lean#L391) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 29 条 · 罚款区间](条文补录001.lean#L1243) · [第 30 条 · 罚款区间](数值规则.lean#L240) · [第 31 条 · 任一情形](条文补录001.lean#L1257) |
| [呼和浩特市实施《中华人民共和国工会法》办法](原文/呼和浩特市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b) | 32 | [第 3 条 · 支持职责核对](条文补录2801.lean#L195) · [第 4 条 · 分项义务](条文补录301.lean#L365) · [第 5 条 · 普遍禁止](条文补录701.lean#L92) · [第 7 条 · 主体许可行为](条文补录901.lean#L246) · [第 8 条 · 禁止](行为规范001.lean#L72) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 14 条 · 阶段义务](条文补录501.lean#L353) · [第 25 条 · 分项义务](条文补录301.lean#L385) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L195) |
| [呼和浩特市客运出租汽车管理条例](原文/呼和浩特市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L406) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 义务](行为规范001.lean#L552) · [第 7 条 · 义务](行为规范001.lean#L556) · [第 8 条 · 义务](行为规范001.lean#L560) · [第 9 条 · 制定编制主体](条文补录2201.lean#L181) · [第 10 条 · 日数余量](条文补录001.lean#L1274) · [第 12 条 · 清单义务适用](条文补录2001.lean#L167) · [第 13 条 · 任一情形](条文补录001.lean#L1287) · [第 14 条 · 列举情形之一](条文补录301.lean#L423) · [第 15 条 · 分项义务](条文补录301.lean#L444) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 19 条 · 条件许可行为](条文补录901.lean#L259) · [第 21 条 · 分项义务](条文补录301.lean#L468) · [第 23 条 · 分项义务](条文补录301.lean#L488) · [第 24 条 · 任一情形](条文补录001.lean#L1304) · [第 25 条 · 任一情形](条文补录001.lean#L1326) · [第 26 条 · 规定要求核对](条文补录1401.lean#L208) · [第 28 条 · 义务](行为规范001.lean#L564) · [第 29 条 · 义务](行为规范001.lean#L568) · [第 30 条 · 义务](行为规范001.lean#L572) · [第 31 条 · 义务](行为规范001.lean#L576) · [第 32 条 · 义务](行为规范001.lean#L580) · [第 33 条 · 义务](行为规范001.lean#L584) · [第 35 条 · 义务](行为规范001.lean#L588) · [第 36 条 · 义务](行为规范001.lean#L592) · [第 38 条 · 条件义务](条文补录401.lean#L483) · [第 39 条 · 罚款区间](条文补录001.lean#L1342) · [第 40 条 · 罚款区间](条文补录001.lean#L1360) · [第 41 条 · 罚款区间](条文补录001.lean#L1373) · [第 42 条 · 罚款区间](条文补录001.lean#L1386) · [第 43 条 · 限期指令核对](条文补录2601.lean#L96) · [第 44 条 · 罚款区间](数值规则.lean#L253) · [第 45 条 · 任一情形](条文补录001.lean#L1401) · [第 46 条 · 罚款区间](条文补录001.lean#L1418) · [第 47 条 · 罚款区间](条文补录001.lean#L1439) |
| [呼和浩特市就业促进条例](原文/呼和浩特市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5) | 57 | [第 2 条 · 地域和事项](条文补录301.lean#L518) · [第 4 条 · 鼓励事项](条文补录1501.lean#L166) · [第 5 条 · 并列三项任务](条文补录1101.lean#L169) · [第 6 条 · 职责分工事项](条文补录801.lean#L326) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 15 条 · 并列两项任务](条文补录1101.lean#L182) · [第 16 条 · 加强工作](条文补录1701.lean#L90) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 25 条 · 并列四项任务](条文补录1101.lean#L195) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 29 条 · 分句条件义务](条文补录601.lean#L404) · [第 30 条 · 条件义务](条文补录401.lean#L496) · [第 31 条 · 职责分工事项](条文补录801.lean#L341) · [第 32 条 · 如实提供](条文补录1201.lean#L260) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 40 条 · 结合特定情况办理](条文补录1801.lean#L90) · [第 41 条 · 加强工作](条文补录1701.lean#L103) · [第 42 条 · 数量下限](条文补录101.lean#L478) · [第 43 条 · 阶段义务](条文补录501.lean#L366) · [第 44 条 · 并列三项任务](条文补录1101.lean#L208) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 49 条 · 并列两项任务](条文补录1101.lean#L221) · [第 50 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 51 条 · 并列义务](条文补录401.lean#L509) · [第 52 条 · 加强工作](条文补录1701.lean#L116) · [第 53 条 · 加强工作](条文补录1701.lean#L129) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 57 条 · 施行日](条文补录001.lean#L1453) |
| [呼和浩特市废弃食用油脂管理条例](原文/呼和浩特市废弃食用油脂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3) | 15 | [第 4 条 · 职责分工事项](条文补录801.lean#L356) · [第 5 条 · 义务](行为规范001.lean#L599) · [第 6 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 7 条 · 分项义务](条文补录301.lean#L534) · [第 8 条 · 禁止行为](条文补录001.lean#L1466) · [第 9 条 · 分项义务](条文补录301.lean#L553) · [第 10 条 · 禁止行为](条文补录001.lean#L1482) · [第 11 条 · 罚款区间](条文补录001.lean#L1498) · [第 12 条 · 罚款区间](数值规则.lean#L266) · [第 13 条 · 罚款区间](条文补录001.lean#L1517) · [第 14 条 · 任一情形](条文补录001.lean#L1530) |
| [呼和浩特市建设工程招标投标管理条例](原文/呼和浩特市建设工程招标投标管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L574) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 8 条 · 禁止](行为规范001.lean#L606) · [第 9 条 · 条件权利行使](条文补录901.lean#L272) · [第 12 条 · 条件义务](条文补录401.lean#L522) · [第 14 条 · 条件禁止](条文补录401.lean#L535) · [第 17 条 · 任一情形](条文补录001.lean#L1547) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 22 条 · 任一情形](条文补录001.lean#L1565) · [第 23 条 · 禁止行为](条文补录001.lean#L1582) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 29 条 · 禁止行为](条文补录001.lean#L1600) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 33 条 · 阶段义务](条文补录501.lean#L379) · [第 34 条 · 条件下的义务与禁止](条文补录601.lean#L417) · [第 36 条 · 数量上限](条文补录101.lean#L491) · [第 37 条 · 鼓励事项](条文补录1501.lean#L180) · [第 38 条 · 清单义务适用](条文补录2001.lean#L181) · [第 39 条 · 日数余量](条文补录001.lean#L1621) · [第 40 条 · 期限余量](数值规则.lean#L283) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 44 条 · 任一情形](条文补录001.lean#L1636) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 50 条 · 施行日](条文补录001.lean#L1655) |
| [呼和浩特市房屋使用安全管理条例](原文/呼和浩特市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740) | 50 | [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 6 条 · 义务](行为规范001.lean#L613) · [第 7 条 · 分句条件义务](条文补录601.lean#L430) · [第 11 条 · 条件义务](条文补录401.lean#L548) · [第 12 条 · 分句条件义务](条文补录601.lean#L443) · [第 13 条 · 及时办理](条文补录1201.lean#L273) · [第 15 条 · 条件许可行为](条文补录901.lean#L285) · [第 19 条 · 分句条件义务](条文补录601.lean#L456) · [第 20 条 · 阶段义务](条文补录501.lean#L392) · [第 21 条 · 阶段义务](条文补录501.lean#L405) · [第 22 条 · 期限余量](数值规则.lean#L298) · [第 23 条 · 条件权利行使](条文补录901.lean#L298) · [第 24 条 · 及时办理](条文补录1201.lean#L286) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 27 条 · 条件下的两项禁止](条文补录601.lean#L469) · [第 29 条 · 条件许可行为](条文补录901.lean#L311) · [第 32 条 · 义务](行为规范001.lean#L617) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 34 条 · 列举情形之一](条文补录301.lean#L590) · [第 37 条 · 分项义务](条文补录301.lean#L609) · [第 38 条 · 分项义务](条文补录301.lean#L633) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 40 条 · 义务](行为规范001.lean#L621) · [第 42 条 · 及时办理](条文补录1201.lean#L299) · [第 43 条 · 罚款区间](条文补录001.lean#L1668) · [第 44 条 · 罚款区间](条文补录001.lean#L1682) · [第 45 条 · 罚款区间](条文补录001.lean#L1695) · [第 46 条 · 罚款区间](条文补录001.lean#L1712) · [第 47 条 · 罚款区间](条文补录001.lean#L1725) |
| [呼和浩特市接诉即办工作条例](原文/呼和浩特市接诉即办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0) | 37 | [第 7 条 · 明示途径核对](条文补录2701.lean#L155) · [第 17 条 · 分句条件义务](条文补录601.lean#L482) · [第 19 条 · 义务](行为规范001.lean#L79) · [第 20 条 · 及时办理](条文补录1201.lean#L312) · [第 21 条 · 阶段义务](条文补录501.lean#L418) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 25 条 · 周期办理](条文补录1201.lean#L325) · [第 27 条 · 办理程度核对](条文补录2501.lean#L234) · [第 29 条 · 义务](行为规范001.lean#L83) · [第 30 条 · 及时办理](条文补录1201.lean#L338) · [第 31 条 · 及时办理](条文补录1201.lean#L351) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 33 条 · 征求职责核对](条文补录2801.lean#L208) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L337) |
| [呼和浩特市文明行为促进条例](原文/呼和浩特市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb) | 36 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 6 条 · 办理程度核对](条文补录2501.lean#L247) · [第 7 条 · 义务](行为规范001.lean#L90) · [第 10 条 · 分句条件义务](条文补录601.lean#L495) · [第 12 条 · 分句条件禁止](条文补录601.lean#L508) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 23 条 · 结合特定情况办理](条文补录1801.lean#L103) · [第 28 条 · 并列两项任务](条文补录1101.lean#L234) · [第 29 条 · 义务](行为规范001.lean#L94) · [第 30 条 · 组织开展活动](条文补录1701.lean#L142) · [第 31 条 · 制定文件](条文补录1601.lean#L363) · [第 32 条 · 鼓励事项](条文补录1501.lean#L194) · [第 34 条 · 义务](行为规范001.lean#L98) |
| [呼和浩特市旅游管理条例](原文/呼和浩特市旅游管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L656) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 7 条 · 协调关系核对](条文补录2701.lean#L168) · [第 11 条 · 义务](行为规范001.lean#L628) · [第 12 条 · 义务](行为规范001.lean#L632) · [第 13 条 · 主体许可行为](条文补录901.lean#L324) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 17 条 · 条件禁止](条文补录401.lean#L561) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 19 条 · 条件许可行为](条文补录901.lean#L337) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L152) · [第 21 条 · 义务](行为规范001.lean#L636) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L166) · [第 25 条 · 义务](行为规范001.lean#L640) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 29 条 · 工作日数余量](条文补录001.lean#L1738) · [第 30 条 · 日数余量](条文补录001.lean#L1751) · [第 36 条 · 罚款区间](条文补录001.lean#L1765) · [第 37 条 · 罚款区间](条文补录001.lean#L1782) · [第 38 条 · 罚款区间](条文补录001.lean#L1798) · [第 39 条 · 罚款区间](数值规则.lean#L312) |
| [呼和浩特市村庄集镇规划建设管理条例](原文/呼和浩特市村庄集镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888) | 41 | [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 6 条 · 规划方案核对](条文补录1401.lean#L234) · [第 11 条 · 办理程度核对](条文补录2501.lean#L260) · [第 13 条 · 分项义务](条文补录301.lean#L672) · [第 14 条 · 条件义务](条文补录401.lean#L574) · [第 15 条 · 全部条件](条文补录001.lean#L1815) · [第 17 条 · 规划方案核对](条文补录1401.lean#L247) · [第 18 条 · 清单义务适用](条文补录2001.lean#L195) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 27 条 · 办理管理主体](条文补录2201.lean#L194) · [第 29 条 · 条件义务](条文补录401.lean#L587) · [第 30 条 · 义务](行为规范001.lean#L647) · [第 31 条 · 义务](行为规范001.lean#L651) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L260) |
| [呼和浩特市残疾人保障条例](原文/呼和浩特市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a) | 31 | [第 4 条 · 义务](行为规范001.lean#L105) · [第 5 条 · 义务](行为规范001.lean#L109) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 10 条 · 义务](行为规范001.lean#L113) · [第 11 条 · 义务](行为规范001.lean#L117) · [第 12 条 · 条件义务](条文补录401.lean#L600) · [第 13 条 · 义务](行为规范001.lean#L121) · [第 14 条 · 义务](行为规范001.lean#L125) · [第 19 条 · 禁止](行为规范001.lean#L129) · [第 20 条 · 义务](行为规范001.lean#L133) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 28 条 · 并列行为核对](条文补录2301.lean#L194) · [第 29 条 · 条件权利行使](条文补录901.lean#L350) |
| [呼和浩特市殡葬管理条例](原文/呼和浩特市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6) | 55 | [第 2 条 · 地域和事项](条文补录301.lean#L691) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 9 条 · 义务](行为规范001.lean#L658) · [第 13 条 · 标准规范核对](条文补录1401.lean#L260) · [第 14 条 · 期限余量](数值规则.lean#L325) · [第 15 条 · 普遍禁止](条文补录701.lean#L118) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 18 条 · 禁止行为](条文补录001.lean#L1831) · [第 20 条 · 条件义务](条文补录401.lean#L613) · [第 22 条 · 义务](行为规范001.lean#L662) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 24 条 · 义务](行为规范001.lean#L666) · [第 25 条 · 义务](行为规范001.lean#L670) · [第 27 条 · 办理程度核对](条文补录2501.lean#L286) · [第 29 条 · 义务](行为规范001.lean#L674) · [第 31 条 · 阶段禁止](条文补录501.lean#L431) · [第 32 条 · 义务](行为规范001.lean#L678) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 36 条 · 义务](行为规范001.lean#L682) · [第 37 条 · 批准或同意等前提](条文补录501.lean#L444) · [第 38 条 · 义务](行为规范001.lean#L686) · [第 39 条 · 日数余量](条文补录001.lean#L1847) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 44 条 · 办理程度核对](条文补录2501.lean#L299) · [第 46 条 · 罚款区间](条文补录001.lean#L1860) · [第 48 条 · 罚款上限](条文补录101.lean#L504) · [第 49 条 · 罚款区间](条文补录001.lean#L1873) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 51 条 · 倍数罚款](条文补录101.lean#L515) · [第 52 条 · 倍数罚款](条文补录101.lean#L530) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 55 条 · 施行日](条文补录001.lean#L1886) |
| [呼和浩特市气象条例](原文/呼和浩特市气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0) | 29 | [第 5 条 · 加强工作](条文补录1701.lean#L168) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [第 9 条 · 义务](行为规范001.lean#L693) · [第 11 条 · 普遍禁止](条文补录701.lean#L131) · [第 12 条 · 明示途径核对](条文补录2701.lean#L194) · [第 13 条 · 标准规范核对](条文补录1401.lean#L273) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 17 条 · 加强工作](条文补录1701.lean#L181) · [第 18 条 · 鼓励事项](条文补录1501.lean#L222) · [第 20 条 · 义务](行为规范001.lean#L697) · [第 21 条 · 加强工作](条文补录1701.lean#L194) · [第 23 条 · 规定要求核对](条文补录1401.lean#L286) · [第 24 条 · 普遍禁止](条文补录701.lean#L144) · [第 25 条 · 并列义务](条文补录401.lean#L626) · [第 27 条 · 罚款区间](数值规则.lean#L340) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L299) |
| [呼和浩特市水土保持条例](原文/呼和浩特市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889) | 30 | [第 4 条 · 加强工作](条文补录1701.lean#L207) · [第 5 条 · 职责分工事项](条文补录801.lean#L431) · [第 7 条 · 并列义务](条文补录401.lean#L639) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 10 条 · 征求职责核对](条文补录2801.lean#L234) · [第 12 条 · 并列公开核对](条文补录2301.lean#L208) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 14 条 · 清单义务适用](条文补录2001.lean#L209) · [第 18 条 · 禁止](行为规范001.lean#L704) · [第 19 条 · 及时办理](条文补录1201.lean#L377) · [第 23 条 · 并列两项任务](条文补录1101.lean#L247) · [第 24 条 · 加强工作](条文补录1701.lean#L220) · [第 25 条 · 期限余量](数值规则.lean#L355) · [第 26 条 · 标准规范核对](条文补录1401.lean#L299) · [第 27 条 · 加强工作](条文补录1701.lean#L233) |
| [呼和浩特市水资源管理条例](原文/呼和浩特市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L707) · [第 4 条 · 加强工作](条文补录1701.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 并列两项任务](条文补录1101.lean#L260) · [第 9 条 · 规划方案核对](条文补录1401.lean#L312) · [第 10 条 · 阶段义务](条文补录501.lean#L457) · [第 11 条 · 条件禁止](条文补录401.lean#L652) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L312) · [第 13 条 · 会同办理](条文补录1201.lean#L390) · [第 14 条 · 并列行为核对](条文补录2301.lean#L222) · [第 15 条 · 义务](行为规范001.lean#L711) · [第 16 条 · 明示途径核对](条文补录2701.lean#L207) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L325) · [第 18 条 · 组织实施主体](条文补录2201.lean#L207) · [第 19 条 · 义务](行为规范001.lean#L715) · [第 20 条 · 义务](行为规范001.lean#L719) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 23 条 · 条件义务](条文补录401.lean#L665) · [第 24 条 · 两项禁止](条文补录601.lean#L547) · [第 25 条 · 加强工作](条文补录1701.lean#L259) · [第 26 条 · 分句条件义务](条文补录601.lean#L560) · [第 28 条 · 义务](行为规范001.lean#L723) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L338) · [第 31 条 · 加强工作](条文补录1701.lean#L272) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 35 条 · 直接负责事项](条文补录801.lean#L461) · [第 36 条 · 普遍禁止](条文补录701.lean#L157) · [第 37 条 · 条件义务](条文补录401.lean#L678) · [第 38 条 · 及时办理](条文补录1201.lean#L403) · [第 39 条 · 义务](行为规范001.lean#L727) · [第 41 条 · 并列两项任务](条文补录1101.lean#L273) · [第 45 条 · 结合情形核对](条文补录2701.lean#L220) · [第 47 条 · 罚款区间](数值规则.lean#L372) · [第 48 条 · 罚款区间](条文补录001.lean#L1899) · [第 49 条 · 罚款区间](条文补录001.lean#L1912) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 51 条 · 施行日](条文补录001.lean#L1925) |
| [呼和浩特市海绵城市建设管理条例](原文/呼和浩特市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L724) · [第 4 条 · 并列四项任务](条文补录1101.lean#L286) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 并列两项任务](条文补录1101.lean#L299) · [第 7 条 · 并列两项任务](条文补录1101.lean#L312) · [第 8 条 · 并列四项任务](条文补录1101.lean#L325) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 10 条 · 会同办理](条文补录1201.lean#L416) · [第 12 条 · 阶段义务](条文补录501.lean#L470) · [第 13 条 · 义务](行为规范001.lean#L734) · [第 14 条 · 义务](行为规范001.lean#L738) · [第 15 条 · 义务](行为规范001.lean#L742) · [第 16 条 · 组织活动](条文补录1701.lean#L285) · [第 21 条 · 义务](行为规范001.lean#L746) · [第 22 条 · 义务](行为规范001.lean#L750) · [第 23 条 · 禁止](行为规范001.lean#L754) · [第 26 条 · 义务](行为规范001.lean#L758) · [第 28 条 · 直接负责事项](条文补录801.lean#L491) · [第 29 条 · 清单许可适用](条文补录2001.lean#L223) · [第 31 条 · 罚款区间](数值规则.lean#L385) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 33 条 · 施行日](条文补录001.lean#L1938) |
| [呼和浩特市湿地保护条例](原文/呼和浩特市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c) | 24 | [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 6 条 · 会同办理](条文补录1201.lean#L429) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L168) · [第 9 条 · 普遍禁止](条文补录701.lean#L170) · [第 11 条 · 许可条件与方式](条文补录2101.lean#L181) · [第 12 条 · 并列行为核对](条文补录2301.lean#L236) · [第 13 条 · 阶段义务](条文补录501.lean#L483) · [第 15 条 · 分句条件义务](条文补录601.lean#L586) · [第 16 条 · 阶段义务](条文补录501.lean#L496) · [第 17 条 · 直接负责事项](条文补录801.lean#L521) · [第 18 条 · 义务](行为规范001.lean#L140) · [第 22 条 · 限期指令核对](条文补录2601.lean#L110) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L338) |
| [呼和浩特市烟花爆竹安全管理条例](原文/呼和浩特市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L741) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 6 条 · 义务](行为规范001.lean#L765) · [第 8 条 · 义务](行为规范001.lean#L769) · [第 11 条 · 禁止](行为规范001.lean#L773) · [第 14 条 · 义务](行为规范001.lean#L777) · [第 21 条 · 会同办理](条文补录1201.lean#L442) · [第 23 条 · 并列义务](条文补录401.lean#L691) · [第 24 条 · 条件义务](条文补录401.lean#L704) · [第 28 条 · 罚款区间](数值规则.lean#L398) · [第 29 条 · 罚款区间](条文补录001.lean#L1951) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 31 条 · 施行日](条文补录001.lean#L1964) |
| [呼和浩特市燃气管理条例](原文/呼和浩特市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35) | 59 | [第 4 条 · 义务](行为规范001.lean#L784) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 8 条 · 义务](行为规范001.lean#L788) · [第 9 条 · 义务](行为规范001.lean#L792) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 12 条 · 条件义务](条文补录401.lean#L717) · [第 14 条 · 日数余量](条文补录001.lean#L1977) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 16 条 · 并列行为核对](条文补录2301.lean#L250) · [第 17 条 · 办理管理主体](条文补录2201.lean#L220) · [第 18 条 · 分句条件义务](条文补录601.lean#L599) · [第 20 条 · 义务](行为规范001.lean#L796) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 22 条 · 分句条件禁止](条文补录601.lean#L612) · [第 23 条 · 义务](行为规范001.lean#L800) · [第 25 条 · 义务](行为规范001.lean#L804) · [第 26 条 · 义务](行为规范001.lean#L808) · [第 27 条 · 禁止](行为规范001.lean#L812) · [第 28 条 · 分项义务](条文补录301.lean#L757) · [第 29 条 · 分项义务](条文补录301.lean#L779) · [第 30 条 · 分项义务](条文补录301.lean#L806) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 32 条 · 阶段义务](条文补录501.lean#L509) · [第 33 条 · 数量下限](条文补录101.lean#L544) · [第 35 条 · 禁止行为](条文补录001.lean#L1991) · [第 36 条 · 分项义务](条文补录301.lean#L827) · [第 39 条 · 义务](行为规范001.lean#L816) · [第 40 条 · 义务](行为规范001.lean#L820) · [第 41 条 · 禁止行为](条文补录001.lean#L2016) · [第 42 条 · 日数余量](条文补录001.lean#L2035) · [第 43 条 · 周期办理](条文补录1201.lean#L455) · [第 44 条 · 分项义务](条文补录301.lean#L849) · [第 46 条 · 义务与禁止](条文补录601.lean#L625) · [第 47 条 · 期限余量](数值规则.lean#L411) · [第 48 条 · 义务](行为规范001.lean#L824) · [第 49 条 · 义务](行为规范001.lean#L828) · [第 50 条 · 条件义务](条文补录401.lean#L730) · [第 51 条 · 条件下的义务与禁止](条文补录601.lean#L638) · [第 52 条 · 条件许可行为](条文补录901.lean#L363) · [第 54 条 · 罚款区间](条文补录001.lean#L2052) · [第 55 条 · 罚款区间](条文补录001.lean#L2069) · [第 56 条 · 罚款区间](条文补录001.lean#L2082) |
| [呼和浩特市爱国卫生工作条例](原文/呼和浩特市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189) | 47 | [第 4 条 · 义务](行为规范001.lean#L835) · [第 6 条 · 逐年办理](条文补录1201.lean#L468) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 8 条 · 义务](行为规范001.lean#L839) · [第 9 条 · 并列两项任务](条文补录1101.lean#L338) · [第 10 条 · 义务](行为规范001.lean#L843) · [第 11 条 · 义务](行为规范001.lean#L847) · [第 13 条 · 义务](行为规范001.lean#L851) · [第 15 条 · 义务](行为规范001.lean#L855) · [第 17 条 · 义务](行为规范001.lean#L859) · [第 18 条 · 并列两项任务](条文补录1101.lean#L351) · [第 19 条 · 义务](行为规范001.lean#L863) · [第 20 条 · 义务](行为规范001.lean#L867) · [第 23 条 · 义务](行为规范001.lean#L871) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 27 条 · 期限余量](数值规则.lean#L424) · [第 29 条 · 义务](行为规范001.lean#L875) · [第 33 条 · 义务](行为规范001.lean#L879) · [第 34 条 · 并列三项任务](条文补录1101.lean#L364) · [第 36 条 · 开展活动](条文补录1701.lean#L298) · [第 37 条 · 数量下限](条文补录101.lean#L556) · [第 38 条 · 义务](行为规范001.lean#L883) · [第 41 条 · 日数余量](条文补录001.lean#L2099) · [第 43 条 · 罚款区间](条文补录001.lean#L2113) · [第 44 条 · 罚款区间](条文补录001.lean#L2126) · [第 45 条 · 罚款区间](条文补录001.lean#L2139) |
| [呼和浩特市生物制造产业创新发展促进条例](原文/呼和浩特市生物制造产业创新发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98) | 30 | [第 2 条 · 地域和事项](条文补录301.lean#L867) · [第 4 条 · 加强工作](条文补录1701.lean#L311) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [第 7 条 · 义务](行为规范001.lean#L890) · [第 8 条 · 义务](行为规范001.lean#L894) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 17 条 · 加强工作](条文补录1701.lean#L324) · [第 19 条 · 加强工作](条文补录1701.lean#L337) · [第 21 条 · 并列三项任务](条文补录1101.lean#L377) · [第 22 条 · 并列三项任务](条文补录1101.lean#L390) · [第 23 条 · 并列两项任务](条文补录1101.lean#L403) · [第 25 条 · 加强工作](条文补录1701.lean#L350) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L364) · [30](施行日期.lean#L1) |
| [呼和浩特市电动自行车消防安全管理条例](原文/呼和浩特市电动自行车消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L884) · [第 4 条 · 加强工作](条文补录1701.lean#L363) · [第 6 条 · 分项义务](条文补录301.lean#L900) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 9 条 · 并列义务](条文补录401.lean#L743) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 14 条 · 鼓励事项](条文补录1501.lean#L236) · [第 15 条 · 鼓励事项](条文补录1501.lean#L250) · [第 16 条 · 鼓励事项](条文补录1501.lean#L264) · [第 18 条 · 分项义务](条文补录301.lean#L920) · [第 19 条 · 分项义务](条文补录301.lean#L939) · [第 21 条 · 鼓励事项](条文补录1501.lean#L278) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 23 条 · 禁止行为](条文补录001.lean#L2152) · [第 24 条 · 周期办理](条文补录1201.lean#L481) · [第 26 条 · 罚款区间](条文补录001.lean#L2171) · [第 27 条 · 罚款区间](数值规则.lean#L438) · [第 28 条 · 罚款区间](条文补录001.lean#L2184) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L377) |
| [呼和浩特市社会治安综合治理条例](原文/呼和浩特市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7) | 34 | [第 9 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 32 条 · 期限余量](数值规则.lean#L451) |
| [呼和浩特市社会治理促进条例](原文/呼和浩特市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1) | 63 | [第 2 条 · 地域和事项](条文补录301.lean#L958) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 8 条 · 义务](行为规范001.lean#L901) · [第 10 条 · 推动职责核对](条文补录2801.lean#L273) · [第 11 条 · 并列行为核对](条文补录2301.lean#L264) · [第 17 条 · 两项禁止](条文补录601.lean#L651) · [第 19 条 · 推进职责核对](条文补录2801.lean#L286) · [第 20 条 · 义务](行为规范001.lean#L905) · [第 21 条 · 义务](行为规范001.lean#L909) · [第 22 条 · 义务](行为规范001.lean#L913) · [第 23 条 · 义务](行为规范001.lean#L917) · [第 24 条 · 义务](行为规范001.lean#L921) · [第 25 条 · 义务](行为规范001.lean#L925) · [第 26 条 · 并列两项任务](条文补录1101.lean#L416) · [第 27 条 · 职责分工事项](条文补录801.lean#L581) · [第 28 条 · 并列三项任务](条文补录1101.lean#L429) · [第 31 条 · 义务](行为规范001.lean#L929) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 33 条 · 义务](行为规范001.lean#L933) · [第 34 条 · 义务](行为规范001.lean#L937) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 36 条 · 义务](行为规范001.lean#L941) · [第 37 条 · 义务](行为规范001.lean#L945) · [第 38 条 · 义务](行为规范001.lean#L949) · [第 41 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 44 条 · 许可条件与方式](条文补录2101.lean#L194) · [第 46 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 47 条 · 义务](行为规范001.lean#L953) · [第 50 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 51 条 · 分句条件义务](条文补录601.lean#L664) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 54 条 · 鼓励事项](条文补录1501.lean#L306) · [第 55 条 · 乡镇和街道职责](条文补录701.lean#L287) · [第 56 条 · 并列两项任务](条文补录1101.lean#L442) · [第 58 条 · 列举情形之一](条文补录301.lean#L974) · [第 59 条 · 及时办理](条文补录1201.lean#L494) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 63 条 · 施行日](条文补录001.lean#L2197) |
| [呼和浩特市科学技术进步促进条例](原文/呼和浩特市科学技术进步促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L995) · [第 4 条 · 职责分工事项](条文补录801.lean#L596) · [第 5 条 · 并列两项任务](条文补录1101.lean#L455) · [第 6 条 · 直接负责事项](条文补录801.lean#L611) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 11 条 · 并列两项任务](条文补录1101.lean#L468) · [第 13 条 · 义务](行为规范001.lean#L147) · [第 15 条 · 并列两项任务](条文补录1101.lean#L481) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 22 条 · 鼓励事项](条文补录1501.lean#L320) · [第 25 条 · 并列公开核对](条文补录2301.lean#L278) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L416) |
| [呼和浩特市网络虚假信息治理办法](原文/呼和浩特市网络虚假信息治理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L1011) · [第 4 条 · 并列四项任务](条文补录1101.lean#L494) · [第 5 条 · 直接负责事项](条文补录801.lean#L626) · [第 6 条 · 并列三项任务](条文补录1101.lean#L507) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 11 条 · 分句条件禁止](条文补录601.lean#L690) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 14 条 · 及时办理](条文补录1201.lean#L520) · [第 15 条 · 义务](行为规范001.lean#L960) · [第 18 条 · 及时办理](条文补录1201.lean#L533) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L480) · [第 20 条 · 义务](行为规范001.lean#L964) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 26 条 · 施行日](条文补录001.lean#L2210) |
| [呼和浩特市耕地污染防治办法](原文/呼和浩特市耕地污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L1028) · [第 5 条 · 职责分工事项](条文补录801.lean#L641) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L493) · [第 14 条 · 结合特定情况办理](条文补录1801.lean#L155) · [第 18 条 · 会同办理](条文补录1201.lean#L546) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 21 条 · 义务](行为规范001.lean#L971) · [第 24 条 · 罚款上限](条文补录101.lean#L568) · [第 25 条 · 罚款区间](条文补录001.lean#L2223) · [第 26 条 · 罚款区间](数值规则.lean#L464) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L455) |
| [呼和浩特市节约用水管理条例](原文/呼和浩特市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L1044) · [第 4 条 · 加强工作](条文补录1701.lean#L376) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 组织开展职责核对](条文补录2801.lean#L299) · [第 7 条 · 义务](行为规范001.lean#L978) · [第 9 条 · 明确事项核对](条文补录3001.lean#L103) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 14 条 · 阶段义务](条文补录501.lean#L522) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 18 条 · 制定编制主体](条文补录2201.lean#L233) · [第 19 条 · 并列义务](条文补录401.lean#L756) · [第 20 条 · 条件许可行为](条文补录901.lean#L376) · [第 23 条 · 周期办理](条文补录1201.lean#L559) · [第 24 条 · 鼓励事项](条文补录1501.lean#L334) · [第 25 条 · 制定编制主体](条文补录2201.lean#L246) · [第 26 条 · 组织职责核对](条文补录2801.lean#L312) · [第 27 条 · 并列行为核对](条文补录2301.lean#L292) · [第 28 条 · 并列行为核对](条文补录2301.lean#L306) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 32 条 · 普遍禁止](条文补录701.lean#L300) · [第 34 条 · 任一情形](条文补录001.lean#L2238) · [第 35 条 · 限期指令核对](条文补录2601.lean#L124) · [第 36 条 · 罚款区间](条文补录001.lean#L2253) · [第 37 条 · 罚款区间](数值规则.lean#L477) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L468) |
| [呼和浩特市草原丝绸之路公园文化轴带保护条例](原文/呼和浩特市草原丝绸之路公园文化轴带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a) | 28 | [第 4 条 · 加强工作](条文补录1701.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L671) · [第 6 条 · 组织开展活动](条文补录1701.lean#L402) · [第 7 条 · 鼓励事项](条文补录1501.lean#L348) · [第 8 条 · 主体权利行使](条文补录901.lean#L389) · [第 9 条 · 分句条件义务](条文补录601.lean#L716) · [第 10 条 · 规定要求核对](条文补录1401.lean#L325) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L181) · [第 12 条 · 规划方案核对](条文补录1401.lean#L338) · [第 13 条 · 规划方案核对](条文补录1401.lean#L351) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 16 条 · 义务](行为规范001.lean#L985) · [第 17 条 · 义务](行为规范001.lean#L989) · [第 19 条 · 义务](行为规范001.lean#L993) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L325) · [第 21 条 · 鼓励事项](条文补录1501.lean#L362) · [第 22 条 · 条件义务](条文补录401.lean#L769) · [第 23 条 · 并列两项任务](条文补录1101.lean#L520) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L520) · [第 26 条 · 罚款区间](数值规则.lean#L492) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 28 条 · 施行日](条文补录001.lean#L2268) |
| [呼和浩特市街道办事处工作条例](原文/呼和浩特市街道办事处工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b) | 49 | [第 5 条 · 义务](行为规范001.lean#L1000) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L338) · [第 10 条 · 会同职责核对](条文补录2801.lean#L351) · [第 12 条 · 分项义务](条文补录301.lean#L1060) · [第 14 条 · 义务](行为规范001.lean#L1004) · [第 15 条 · 办理程度核对](条文补录2501.lean#L364) · [第 19 条 · 配合职责核对](条文补录2801.lean#L364) · [第 20 条 · 配合职责核对](条文补录2801.lean#L377) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 24 条 · 并列三项任务](条文补录1101.lean#L533) · [第 26 条 · 分句条件义务](条文补录601.lean#L729) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 28 条 · 并列两项任务](条文补录1101.lean#L546) · [第 31 条 · 推动职责核对](条文补录2801.lean#L390) · [第 33 条 · 及时办理](条文补录1201.lean#L572) · [第 36 条 · 鼓励支持职责核对](条文补录2801.lean#L403) · [第 38 条 · 并列两项任务](条文补录1101.lean#L559) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L506) · [第 40 条 · 并列行为核对](条文补录2301.lean#L320) · [第 41 条 · 加强工作](条文补录1701.lean#L415) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 49 条 · 施行日](条文补录001.lean#L2281) |
| [呼和浩特市长城保护条例](原文/呼和浩特市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6) | 32 | [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L377) · [第 6 条 · 直接负责事项](条文补录801.lean#L686) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 9 条 · 明示途径核对](条文补录2701.lean#L298) · [第 10 条 · 义务](行为规范001.lean#L1011) · [第 11 条 · 义务](行为规范001.lean#L1015) · [第 12 条 · 条件许可行为](条文补录901.lean#L402) · [第 13 条 · 义务](行为规范001.lean#L1019) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L742) · [第 17 条 · 分项义务](条文补录301.lean#L1083) · [第 18 条 · 协调关系核对](条文补录2701.lean#L311) · [第 19 条 · 义务](行为规范001.lean#L1023) · [第 20 条 · 加强工作](条文补录1701.lean#L428) · [第 21 条 · 条件义务](条文补录401.lean#L782) · [第 22 条 · 条件义务](条文补录401.lean#L795) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L533) · [第 26 条 · 义务](行为规范001.lean#L1027) · [第 27 条 · 阶段义务](条文补录501.lean#L535) · [第 29 条 · 罚款区间](数值规则.lean#L505) · [第 30 条 · 罚款区间](条文补录001.lean#L2294) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 32 条 · 施行日](条文补录001.lean#L2308) |
| [呼和浩特市院前医疗急救服务条例](原文/呼和浩特市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L1104) · [第 5 条 · 义务](行为规范001.lean#L1034) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 7 条 · 职责分工事项](条文补录801.lean#L701) · [第 8 条 · 义务](行为规范001.lean#L1038) · [第 10 条 · 明示途径核对](条文补录2701.lean#L324) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 13 条 · 分项义务](条文补录301.lean#L1122) · [第 14 条 · 分项义务](条文补录301.lean#L1147) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L585) · [第 19 条 · 义务](行为规范001.lean#L1042) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 21 条 · 条件义务](条文补录401.lean#L808) · [第 22 条 · 义务](行为规范001.lean#L1046) · [第 23 条 · 义务](行为规范001.lean#L1050) · [第 24 条 · 鼓励事项](条文补录1501.lean#L376) · [第 25 条 · 义务](行为规范001.lean#L1054) · [第 29 条 · 禁止行为](条文补录001.lean#L2321) · [第 30 条 · 加强工作](条文补录1701.lean#L441) · [第 33 条 · 罚款区间](条文补录001.lean#L2343) · [第 34 条 · 罚款区间](条文补录001.lean#L2360) · [第 35 条 · 罚款区间](数值规则.lean#L518) · [第 36 条 · 罚款区间](条文补录001.lean#L2373) · [第 37 条 · 罚款区间](条文补录001.lean#L2386) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 40 条 · 施行日](条文补录001.lean#L2402) |
| [呼和浩特经济技术开发区条例](原文/呼和浩特经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1) | 49 | [第 4 条 · 义务](行为规范001.lean#L1061) · [第 5 条 · 直接负责事项](条文补录801.lean#L716) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 7 条 · 分项义务](条文补录301.lean#L1170) · [第 8 条 · 义务](行为规范001.lean#L1065) · [第 9 条 · 义务](行为规范001.lean#L1069) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 14 条 · 义务](行为规范001.lean#L1073) · [第 16 条 · 义务](行为规范001.lean#L1077) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 21 条 · 鼓励事项](条文补录1501.lean#L390) · [第 22 条 · 办理程度核对](条文补录2501.lean#L390) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 24 条 · 加强工作](条文补录1701.lean#L454) · [第 27 条 · 推动职责核对](条文补录2801.lean#L429) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 36 条 · 义务](行为规范001.lean#L1081) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L610) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L636) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L649) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L455) · [第 43 条 · 会同职责核对](条文补录2801.lean#L468) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 49 条 · 施行日](条文补录001.lean#L2415) |
| [呼和浩特市实施《中华人民共和国集会游行示威法》规定](原文/呼和浩特市实施《中华人民共和国集会游行示威法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287de74c38c1) | 待核 | — |
| [呼和浩特市民办教育促进条例](原文/呼和浩特市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db83cb56c5594) | 待核 | — |
