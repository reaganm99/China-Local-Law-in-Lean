# 甘南藏族自治州地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 8 件**　共归档 8 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 347 / 347 个可计条号，其中 339 条涉及具体规则，另有 8 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [甘南藏族自治州住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61)

索引公布日 2024-06-20，施行日 2024-07-01。

> 第九条　商品房预（销）售前、保障性住房及各类政策性安置住房分配入住前，建设单位应当公开招标选聘前期物业服务人，签订前期物业服务合同，并约定服务期限；合同约定的服务期限未满，但业主委员会与物业服务人签订的物业服务合同生效的，前期物业服务合同终止。

[第 9 条 · 前期物业服务合同提前终止 · 查看 Lean 形式化](甘南藏族自治州住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前期物业服务合同提前终止。约定期限未满且业主委员会签订的物业服务合同已经生效时，前期合同终止。 -/
def earlyTermination (termUnexpired successorContractEffective : Bool) : Bool :=
  termUnexpired && successorContractEffective

theorem earlyTermination_requiresEffectiveContract (unexpired : Bool) :
    earlyTermination unexpired false = false := by cases unexpired <;> rfl

example : earlyTermination true true = true := by decide
example : earlyTermination true false = false := by decide
```

</details>

> 第十六条　业主大会可以决定采用招投标或者协议的方式选聘物业服务人。
> 业主大会决定采用招投标方式选聘物业服务人的，由业主委员会依照有关法律法规的规定组织招投标。
> 业主大会决定采用协议方式选聘物业服务人的，业主委员会应当将两家以上备选物业服务人的基本情况、拟签订的物业服务合同主要内容在物业管理区域内显著位置公示后，提请业主大会决定。

[第 16 条 · 协议选聘物业服务人的公示程序 · 查看 Lean 形式化](甘南藏族自治州住宅物业管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协议选聘物业服务人的公示程序。提请业主大会决定前，应在管理区域显著位置公示至少两家备选服务人的基本情况和拟签合同主要内容。 -/
def negotiatedSelection (candidateCount : Nat)
    (publishedCandidateDetails publishedContractTerms prominentLocation beforeSubmission : Bool) : Bool :=
  decide (2 ≤ candidateCount) && publishedCandidateDetails && publishedContractTerms &&
    prominentLocation && beforeSubmission

theorem negotiatedSelection_rejectsOneCandidate (details terms location timing : Bool) :
    negotiatedSelection 1 details terms location timing = false := by rfl

example : negotiatedSelection 2 true true true true = true := by decide
example : negotiatedSelection 3 true true true false = false := by decide
```

</details>

### [甘南藏族自治州公共文化服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288)

索引公布日 2021-04-27，施行日 2021-04-27。

> 第十四条　自治州、县（市）人民政府自然资源部门应当将公共文化设施建设用地纳入本级国土空间规划。
> 任何单位和个人不得侵占公共文化设施建设用地或者擅自改变其用途。因特殊情况需要调整公共文化设施建设用地的，应当重新确定建设用地再依法依规进行调整。调整后的公共文化设施建设用地不得少于原有面积。

[第 14 条 · 公共文化设施建设用地调整 · 查看 Lean 形式化](甘南藏族自治州公共文化服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共文化设施建设用地调整。因特殊情况需调整时，先重新确定建设用地，再依法依规调整，调整后的面积不得减少。 -/
def culturalLandAdjustment (specialNeed designatedBefore lawful : Bool)
    (oldArea newArea : Nat) : Bool :=
  specialNeed && designatedBefore && lawful && decide (oldArea ≤ newArea)

theorem smallerReplacementLandFailsAdjustment (oldArea newArea : Nat)
    (smaller : newArea < oldArea) :
    culturalLandAdjustment true true true oldArea newArea = false := by
  simp [culturalLandAdjustment, Nat.not_le_of_lt smaller]

example : culturalLandAdjustment true true true 500 500 = true := by decide
example : culturalLandAdjustment true false true 500 600 = false := by decide
```

</details>

> 第三十三条　公共文化设施管理单位应当建立服务项目、开放时间等公示制度；公共文化设施因维修等原因需要暂时停止开放，应当提前七日向公众公告，因突发性原因需要暂时停止开放的除外。
> 公共文化设施开放时间应当与公众工作时间、学习时间适当错开。学生寒暑假期间，公共文化设施应当适当延长开放时间。承担基本公共文化服务的公益性文化单位应当在公休日开放，在其他国家法定节假日应当安排适当的开放时间。

[第 33 条 · 公共文化设施暂时停止开放的公告 · 查看 Lean 形式化](甘南藏族自治州公共文化服务促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共文化设施暂时停止开放的公告。维修等原因临时停开须至少提前七日向公众公告，突发性原因停开适用例外。 -/
def temporaryClosureNotice (suddenReason publicNotice : Bool)
    (advanceDays : Nat) : Bool :=
  suddenReason || (publicNotice && decide (7 ≤ advanceDays))

theorem sixDaysFailsForOrdinaryTemporaryClosure :
    temporaryClosureNotice false true 6 = false := by decide

example : temporaryClosureNotice false true 7 = true := by decide
example : temporaryClosureNotice false false 8 = false := by decide
example : temporaryClosureNotice true false 0 = true := by decide
```

</details>

### [甘南藏族自治州合作城区面山绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4)

索引公布日 2023-08-30，施行日 2023-10-01。

> 第三条　合作城区面山区域绿化工作坚持尊重自然、科学规划，生态优先、合理利用，政府主导、公众参与，分级负责、以市为主的原则。

[第 3 条 · 面山绿化工作的组织原则 · 查看 Lean 形式化](甘南藏族自治州合作城区面山绿化条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 面山绿化工作的组织原则。合作城区面山绿化坚持政府主导、公众参与、分级负责、以市为主，并重视科学规划及生态优先 -/
def hezuoGreeningGovernancePrinciples (governmentLed publicParticipation tieredResponsibility cityPrimary scientificPlanning ecologyPriority : Bool) : Bool :=
  governmentLed && publicParticipation && tieredResponsibility && cityPrimary && scientificPlanning && ecologyPriority

theorem hezuoGreeningGovernancePrinciplesBoundary :
    hezuoGreeningGovernancePrinciples true true true true true true = true ∧ hezuoGreeningGovernancePrinciples true true true true true false = false := by decide

example : hezuoGreeningGovernancePrinciples true true true true true true = true := by decide
example : hezuoGreeningGovernancePrinciples true true true true true false = false := by decide
```

</details>

> 第十八条　任何单位和个人不得擅自占用面山区域绿化用地。
> 国家、省、州列重大项目及公益性民生项目，确需占用林地的，用地单位应当按照相关法律法规规定办理用地及其他相关手续。
> 林权所有人在不破坏生态和不影响林木生长的前提下，经合作市人民政府林业和草原主管部门审核同意，可适度在面山绿化区域内发展生态旅游。占用人应当按照占一补一、占补平衡原则补植树木，确保面山绿化保有量不减少。

[第 18 条 · 面山绿化区域内林权所有人适度发展生态旅游 · 查看 Lean 形式化](甘南藏族自治州合作城区面山绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 面山绿化区域内林权所有人适度发展生态旅游。生态和林木生长均须不受损害，并经合作市林业和草原主管部门审核同意 -/
def hillsideTourismPermitted
    (owner inHillsideArea moderate ecologyIntact growthUnaffected approved : Bool) : Bool :=
  owner && inHillsideArea && moderate && ecologyIntact && growthUnaffected && approved

theorem growthImpactDefeatsTourismPermission :
    hillsideTourismPermitted true true true true false true = false := by
  rfl

example : hillsideTourismPermitted true true true true true true = true := by decide
example : hillsideTourismPermitted true true true true true false = false := by decide
```

</details>

> 第二十九条　违反本条例规定，损毁绿化设施的，由合作市人民政府林业和草原主管部门责令停止侵害，恢复原状，可以并处五百元以上一千元以下罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。

[第 29 条 · 损毁绿化设施的并处罚款 · 查看 Lean 形式化](甘南藏族自治州合作城区面山绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损毁绿化设施的并处罚款。损毁绿化设施时可以并处五百元以上一千元以下罚款 -/
def facilityFineAvailable (damagedFacility : Bool) (yuan : Nat) : Prop :=
  damagedFacility = true ∧ 500 ≤ yuan ∧ yuan ≤ 1000

theorem facilityFineEndpoints :
    facilityFineAvailable true 500 ∧ facilityFineAvailable true 1000 := by
  unfold facilityFineAvailable
  decide

example : facilityFineAvailable true 800 := by
  unfold facilityFineAvailable
  decide
example : ¬ facilityFineAvailable true 1001 := by
  unfold facilityFineAvailable
  decide
```

</details>

### [甘南藏族自治州城镇供热用热条例](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f)

索引公布日 2021-08-25，施行日 2021-09-01。

> 第十条　合作市、碌曲县、玛曲县、夏河县供热期为八个月，临潭县、卓尼县供热期为七个月，迭部县供热期为六个半月，舟曲县供热期为五个月。县（市）人民政府可以根据当地气象情况调整供热期起止时间，并向社会公布。

[第 10 条 · 各县市的法定供热期 · 查看 Lean 形式化](甘南藏族自治州城镇供热用热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各县市的法定供热期。按行政区域区分供热期，以半个月为计量单位，模型反映条文列出的供热期。 -/
inductive HeatingCounty where
  | hezuo | luqu | maqu | xiahe | lintan | zhuoni | diebu | zhouqu

def heatingPeriodHalfMonths : HeatingCounty → Nat
  | .hezuo | .luqu | .maqu | .xiahe => 16
  | .lintan | .zhuoni => 14
  | .diebu => 13
  | .zhouqu => 10

theorem diebu_three_half_months_longer :
    heatingPeriodHalfMonths .diebu = heatingPeriodHalfMonths .zhouqu + 3 := by
  decide

example : heatingPeriodHalfMonths .lintan = 14 := by decide
example : heatingPeriodHalfMonths .xiahe ≠ 14 := by decide
```

</details>

> 第二十条　具备分户条件的热用户在不影响其他热用户正常用热的情况下，可申请停止整个供热期用热，但应在供热期开始前三十日向供热单位以书面形式提出，并与供热单位签订停止用热协议。申请停暖的热用户，应当交付基本热费。
> 热用户申请停止集中供热后又私自接通供热设施用热的，供热单位按全额追缴热费；未办理停止集中供热手续自行停止用热的，供热单位不予减免热费。

[第 20 条 · 停止整个供热期用热的书面申请与协议 · 查看 Lean 形式化](甘南藏族自治州城镇供热用热条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停止整个供热期用热的书面申请与协议。具备分户条件、不影响其他用户正常用热的，在供热期开始前三十日书面申请并签订停止用热协议。 -/
def suspensionRequirementsMet (separate otherUsersUnaffected written agreement : Bool)
    (daysBeforeSeason : Nat) : Prop :=
  separate = true ∧ otherUsersUnaffected = true ∧ written = true ∧ agreement = true ∧
    30 ≤ daysBeforeSeason

theorem late_application_fails (separate unaffected written agreement : Bool)
    (days : Nat) (late : days < 30) :
    ¬ suspensionRequirementsMet separate unaffected written agreement days := by
  intro met
  exact Nat.not_le_of_lt late met.2.2.2.2

example : suspensionRequirementsMet true true true true 30 := by
  unfold suspensionRequirementsMet
  decide
example : ¬ suspensionRequirementsMet true false true true 31 := by
  unfold suspensionRequirementsMet
  decide
```

</details>

### [甘南藏族自治州洮河流域生态保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十四条　自治州人民政府自然资源主管部门应当会同有关部门按照国土空间规划，对洮河流域国土空间实施分区、分类用途管制。
> 洮河流域国土空间开发利用活动应当符合国土空间用途管制要求，并依法取得规划许可，对不符合国土空间用途管制要求的，不得办理规划许可。

[第 14 条 · 第二款国土空间开发利用条件 · 查看 Lean 形式化](甘南藏族自治州洮河流域生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款国土空间开发利用条件。洮河流域内国土空间开发利用须符合用途管制，并依法取得规划许可。 -/
def developmentMeetsPlanningConditions (useConforms lawfulPermit : Bool) : Bool :=
  useConforms && lawfulPermit

theorem permitDoesNotReplaceUseControl (lawfulPermit : Bool) :
    developmentMeetsPlanningConditions false lawfulPermit = false := by rfl

example : developmentMeetsPlanningConditions true true = true := by decide
example : developmentMeetsPlanningConditions true false = false := by decide
```

</details>

> 第三十五条　洮河流域建设项目水污染防治设施应当与主体工程同时设计、同时施工、同时投入使用。已建成的防治污染设施不得擅自拆除、闲置或者停运，因事故、自然灾害停运的，排污单位应当立即采取应急措施，并报告所在地生态环境主管部门。

[第 35 条 · 事故或者自然灾害停运时的排污单位义务 · 查看 Lean 形式化](甘南藏族自治州洮河流域生态保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故或者自然灾害停运时的排污单位义务。已建成防治污染设施因事故或者自然灾害停运时，排污单位须立即采取应急措施，并报告所在地生态环境主管部门。 -/
def shutdownResponseMet (accident naturalDisaster immediateMeasures localReport : Bool) :
    Bool :=
  !(accident || naturalDisaster) || (immediateMeasures && localReport)

theorem accidentResponseNeedsReport (naturalDisaster : Bool) :
    shutdownResponseMet true naturalDisaster true false = false := by rfl

example : shutdownResponseMet false true true true = true := by decide
example : shutdownResponseMet false true false true = false := by decide
```

</details>

### [甘南藏族自治州草畜平衡条例](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c)

索引公布日 2023-10-26，施行日 2024-01-01。

> 第六条　自治州、县（市）人民政府应当将草畜平衡工作纳入国民经济和社会发展规划，将草畜平衡工作经费列入本级财政预算。

[第 6 条 · 自治州及县（市）人民政府草畜平衡工作 · 查看 Lean 形式化](甘南藏族自治州草畜平衡条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州及县（市）人民政府草畜平衡工作。须纳入国民经济和社会发展规划，并将经费列入本级财政预算。 -/
def planningAndBudgetDuties (includedInPlan fundedInLocalBudget : Bool) : Bool :=
  includedInPlan && fundedInLocalBudget

theorem planningWithoutBudgetIsInsufficient (includedInPlan : Bool) :
    planningAndBudgetDuties includedInPlan false = false := by
  cases includedInPlan <;> rfl

example : planningAndBudgetDuties true true = true := rfl
example : planningAndBudgetDuties false true = false := rfl
```

</details>

> 第二十一条　自治州、县（市）人民政府应当向同级人大常委会报告草畜平衡总体工作或者单项工作情况。

[第 21 条 · 自治州及县（市）人民政府向同级人大常委会报告 · 查看 Lean 形式化](甘南藏族自治州草畜平衡条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州及县（市）人民政府向同级人大常委会报告。同级人大常委会是报告对象，报告可以涵盖总体工作或者单项工作。 -/
def reportsToStandingCommittee (sameLevel overall singleWork : Bool) : Bool :=
  sameLevel && (overall || singleWork)

theorem singleWorkReportSuffices (overall : Bool) :
    reportsToStandingCommittee true overall true = true := by
  cases overall <;> rfl

example : reportsToStandingCommittee true true false = true := rfl
example : reportsToStandingCommittee false true true = false := rfl
```

</details>

### [甘南藏族自治州黄河文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5)

索引公布日 2026-10-14，施行日 2026-12-01。

> 第四十六条　自治州、县（市）人民政府有关部门编制的相关规划中涉及黄河文化保护用地布局与空间管控的内容，应当纳入国土空间详细规划，并依法向社会公布。
> 经规划确定的黄河文化保护建设用地，未经法定程序，不得改变用途。

[第 46 条 · 第二款建设用地用途 · 查看 Lean 形式化](甘南藏族自治州黄河文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款建设用地用途。经规划确定的黄河文化保护建设用地，未经法定程序不得改变用途。 -/
def culturalLandUseChangeProhibited (designatedByPlan lawfulProcedure : Bool) : Bool :=
  designatedByPlan && !lawfulProcedure

theorem plannedLandChangeWithoutProcedure :
    culturalLandUseChangeProhibited true false = true := by
  decide

example : culturalLandUseChangeProhibited true false = true := by decide
example : culturalLandUseChangeProhibited true true = false := by decide
example : culturalLandUseChangeProhibited false false = false := by decide
```

</details>

> 第四十九条　公民、法人和其他组织通过公益性社会团体或者县级以上人民政府及其有关部门捐赠财产用于黄河文化保护传承弘扬的，依法享受税收优惠。捐赠人对捐赠的黄河文化设施可以依法留名纪念。

[第 49 条 · 第一句捐赠税收优惠 · 查看 Lean 形式化](甘南藏族自治州黄河文化保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句捐赠税收优惠。公民、法人和其他组织通过规定渠道捐赠财产用于黄河文化保护传承弘扬的，依法享受税收优惠。 -/
def culturalDonationMeetsArticleConditions
    (throughPublicInterestBody throughCountyOrHigherGovernmentOrDepartment culturalPurpose : Bool) : Bool :=
  (throughPublicInterestBody || throughCountyOrHigherGovernmentOrDepartment) && culturalPurpose

theorem publicInterestDonationMeetsArticleConditions
    (throughGovernment : Bool) :
    culturalDonationMeetsArticleConditions true throughGovernment true = true := by
  cases throughGovernment <;> decide

example : culturalDonationMeetsArticleConditions false true true = true := by decide
example : culturalDonationMeetsArticleConditions false false true = false := by decide
example : culturalDonationMeetsArticleConditions true false false = false := by decide
```

</details>

> 第五十五条　本条例自2026年12月1日起施行。

[第 55 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [甘肃省甘南藏族自治州地方立法条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3)

索引公布日 2019-06-27，施行日 2019-06-27。

> 第二条　自治州自治条例、单行条例、地方性法规的制定、修改、废止和解释适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](甘肃省甘南藏族自治州地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。三种法规的四类立法活动均适用本条例 -/
inductive RegulationKind where
  | autonomy | separate | local | other
inductive LegislativeActivity where
  | enact | amend | repeal | interpret | implement
def withinScope : RegulationKind → LegislativeActivity → Bool
  | .other, _ => false
  | _, .implement => false
  | _, _ => true
theorem interpretAutonomyAndRepealLocalAreCovered :
    withinScope .autonomy .interpret = true ∧ withinScope .local .repeal = true := by decide
example : withinScope .separate .amend = true := rfl
example : withinScope .local .implement = false := rfl
```

</details>

> 第四条　自治州人民代表大会常务委员会通过建立立法联系点、聘请立法顾问、开展立法调研、组织立法考察、公开征求意见等办法和措施，促进科学立法、民主立法、依法立法。

[第 4 条 · 列举的常委会措施 · 查看 Lean 形式化](甘肃省甘南藏族自治州地方立法条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的常委会措施。常委会可通过立法联系点、立法顾问、调研、考察及公开征求意见促进立法 -/
inductive LegislativeMeasure where
  | contactPoint | advisor | research | studyVisit | publicConsultation | other
def expresslyListedMeasure : LegislativeMeasure → Bool
  | .other => false
  | _ => true
theorem publicConsultationAndContactPointAreListed :
    expresslyListedMeasure .publicConsultation = true ∧ expresslyListedMeasure .contactPoint = true := by decide
example : expresslyListedMeasure .advisor = true := rfl
example : expresslyListedMeasure .other = false := rfl
```

</details>

> 第九条　制定地方性法规，对上位法已经明确规定的内容，一般不作重复性规定。
> 地方性法规一般称为条例、规定、办法、实施办法、规则。

[第 9 条 · 重复规定的一般规则 · 查看 Lean 形式化](甘肃省甘南藏族自治州地方立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重复规定的一般规则。上位法已经明确规定时一般不作重复性规定 -/
def duplicationGenerallyRestricted (superiorRuleClear duplicatesContent : Bool) : Bool :=
  superiorRuleClear && duplicatesContent
theorem clearSuperiorRuleRestrictsDuplication (duplicatesContent : Bool) :
    duplicationGenerallyRestricted true duplicatesContent = duplicatesContent := by
  cases duplicatesContent <;> rfl
example : duplicationGenerallyRestricted true true = true := rfl
example : duplicationGenerallyRestricted false true = false := rfl
```

</details>

> 第十条　自治州人民代表大会闭会期间，常务委员会可以对自治州人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。

[第 10 条 · 闭会期间部分修改的权限 · 查看 Lean 形式化](甘肃省甘南藏族自治州地方立法条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间部分修改的权限。闭会期间常委会可对大会制定的地方性法规作部分补充和修改，且不得抵触基本原则 -/
def mayPartiallyRevise (inRecess enactedByCongress isPartial conflictsWithPrinciples : Bool) : Bool :=
  inRecess && enactedByCongress && isPartial && !conflictsWithPrinciples
theorem conflictBarsPartialRevision (inRecess enactedByCongress isPartial : Bool) :
    mayPartiallyRevise inRecess enactedByCongress isPartial true = false := by
  simp [mayPartiallyRevise]
example : mayPartiallyRevise true true true false = true := rfl
example : mayPartiallyRevise false true true false = false := rfl
```

</details>

> 第二十条　起草单位形成的法规草案征求意见稿应当广泛听取各方面的意见，听取意见可以采取实地调研、召开座谈会、论证会、听证会，或以书面、网络等形式征询公众意见。

[第 20 条 · 征求意见的形式 · 查看 Lean 形式化](甘肃省甘南藏族自治州地方立法条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征求意见的形式。征求意见稿须广泛听取各方面意见，实地调研等为明列形式 -/
inductive ConsultationMethod where
  | fieldResearch | symposium | expertDiscussion | hearing | written | online | other
def expresslyListedConsultation : ConsultationMethod → Bool
  | .other => false
  | _ => true
theorem writtenAndOnlineCommentsAreListed :
    expresslyListedConsultation .written = true ∧ expresslyListedConsultation .online = true := by decide
example : expresslyListedConsultation .hearing = true := rfl
example : expresslyListedConsultation .other = false := rfl
```

</details>

> 第五十三条　自治州人民代表大会常务委员会的自治条例、单行条例和地方性法规解释同法规具有同等效力。

[第 53 条 · 解释的同等效力 · 查看 Lean 形式化](甘肃省甘南藏族自治州地方立法条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解释的同等效力。州人大常委会对三种法规所作解释同对应法规具有同等效力 -/
inductive InterpretedRegulation where
  | autonomy | separate | local | other
def interpretationHasEqualEffect (byStandingCommittee : Bool) : InterpretedRegulation → Bool
  | .other => false
  | _ => byStandingCommittee
theorem standingCommitteeSeparateInterpretationHasEqualEffect :
    interpretationHasEqualEffect true .separate = true := rfl
example : interpretationHasEqualEffect true .local = true := rfl
example : interpretationHasEqualEffect false .autonomy = false := rfl
```

</details>

> 第五十四条　交付自治州人民代表大会全体会议表决、常务委员会全体会议表决未获得通过，或者虽然获得自治州人民代表大会会议通过、常务委员会会议通过，但省人大常委会不予批准的自治条例、单行条例和地方性法规，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向自治州人民代表大会或者向常务委员会提出，由主席团决定是否列入大会会议议程或者由主任会议决定是否列入常务委员会会议议程。

[第 54 条 · 重新提出及议程决定 · 查看 Lean 形式化](甘肃省甘南藏族自治州地方立法条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重新提出及议程决定。未获州级全体会议通过或经州级通过但省人大常委会不批准时，认为必须制定的提案人可按规定重新提出；议程决定机关随受理机关确定 -/
inductive ProposalOutcome where
  | failedPlenaryVote | rejectedByProvince | other
inductive ReceivingBody where
  | congress | standingCommittee
inductive AgendaAuthority where
  | presidium | councilOfChairs
def mayResubmit (sponsorConsidersNecessary : Bool) : ProposalOutcome → Bool
  | .failedPlenaryVote | .rejectedByProvince => sponsorConsidersNecessary
  | .other => false
def agendaAuthority : ReceivingBody → AgendaAuthority
  | .congress => .presidium
  | .standingCommittee => .councilOfChairs
theorem provincialRejectionAllowsResubmission :
    mayResubmit true .rejectedByProvince = true ∧
    agendaAuthority .standingCommittee = .councilOfChairs := ⟨rfl, rfl⟩
example : mayResubmit true .failedPlenaryVote = true := rfl
example : mayResubmit false .rejectedByProvince = false := rfl
example : agendaAuthority .congress = .presidium := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [甘南藏族自治州住宅物业管理条例](原文/甘南藏族自治州住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录14016.lean#L10) · [第 3 条 · 并列工作原则逐项记录](条文补录14024.lean#L12) · [第 4 条 · 职责清单中适用项目的记录](条文补录14011.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录14018.lean#L10) · [第 6 条 · 正向行为及其限定核对](条文补录14027.lean#L12) · [第 7 条 · 转引依据与办理记录](条文补录14016.lean#L26) · [第 8 条 · 同句分段核对禁止与禁止](条文补录14021.lean#L12) · [9](甘南藏族自治州住宅物业管理条例.lean#L11) · [第 10 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 11 条 · 两处明示条件及对应事项核对](条文补录14004.lean#L12) · [第 12 条 · 按项核对办理要求](条文补录14013.lean#L12) · [第 13 条 · 机构身份与应办事项记录](条文补录14020.lean#L10) · [第 14 条 · 逐项履行和适用性核对](条文补录14019.lean#L12) · [第 15 条 · 机构身份与可选事项记录](条文补录14020.lean#L28) · [16](甘南藏族自治州住宅物业管理条例.lean#L25) · [第 17 条 · 择一事由的触发](条文补录14011.lean#L29) · [第 18 条 · 指定主体实际经办的核对](条文补录14018.lean#L27) · [第 19 条 · 指定事件之前的办理记录](条文补录14012.lean#L10) · [第 20 条 · 两处明示条件及对应事项核对](条文补录14004.lean#L30) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 22 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 23 条 · 指定主体实际经办的核对](条文补录14018.lean#L44) · [第 24 条 · 指定主体实际经办的核对](条文补录14018.lean#L61) · [第 25 条 · 同句分段核对可选行为与可选行为](条文补录14021.lean#L30) · [第 26 条 · 义务分支的明文例外](条文补录14033.lean#L12) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 同句分段核对义务与禁止](条文补录14021.lean#L48) · [第 29 条 · 机构身份与应办事项记录](条文补录14020.lean#L46) · [第 30 条 · 转引依据与办理记录](条文补录14016.lean#L42) · [第 31 条 · 适用语境与履行义务](条文补录14032.lean#L11) · [第 32 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 33 条 · 义务履行逐份记录核对](条文补录14029.lean#L12) · [第 34 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [第 35 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 36 条 · 处理依据转引核对](条文补录14006.lean#L11) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 38 条 · 主语或事项与履行记录](条文补录14009.lean#L12) · [第 39 条 · 何时开始施行](条文补录14201.lean#L14) |
| [甘南藏族自治州公共文化服务促进条例](原文/甘南藏族自治州公共文化服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L29) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14015.lean#L12) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L64) · [第 5 条 · 指定主体实际经办的核对](条文补录14018.lean#L78) · [第 6 条 · 适用语境与履行义务](条文补录14032.lean#L28) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 9 条 · 适用语境与履行义务](条文补录14032.lean#L45) · [第 10 条 · 适用语境与履行义务](条文补录14032.lean#L62) · [第 11 条 · 两项措施逐项核对](条文补录14022.lean#L12) · [第 12 条 · 按项核对办理要求](条文补录14013.lean#L29) · [第 13 条 · 适用语境与履行义务](条文补录14032.lean#L79) · [14](甘南藏族自治州公共文化服务促进条例.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14032.lean#L96) · [第 16 条 · 机构身份与职责记录](条文补录14020.lean#L82) · [第 17 条 · 转引依据与办理记录](条文补录14016.lean#L58) · [第 18 条 · 两处明示条件及对应事项核对](条文补录14004.lean#L48) · [第 19 条 · 适用语境与履行义务](条文补录14032.lean#L113) · [第 20 条 · 机构身份与应办事项记录](条文补录14020.lean#L100) · [第 21 条 · 指定主体实际经办的核对](条文补录14018.lean#L95) · [第 22 条 · 同句分段核对权利与可选行为](条文补录14021.lean#L66) · [第 23 条 · 机构身份与应办事项记录](条文补录14020.lean#L118) · [第 24 条 · 同一义务下的连续要求记录](条文补录14001.lean#L79) · [第 25 条 · 同一义务下的连续要求记录](条文补录14001.lean#L96) · [第 26 条 · 适用语境与履行义务](条文补录14032.lean#L130) · [第 27 条 · 适用语境与履行义务](条文补录14032.lean#L147) · [第 28 条 · 同一义务下的连续要求记录](条文补录14001.lean#L113) · [第 29 条 · 适用语境与履行义务](条文补录14032.lean#L164) · [第 30 条 · 同一义务下的连续要求记录](条文补录14001.lean#L130) · [第 31 条 · 同一义务下的连续要求记录](条文补录14001.lean#L147) · [第 32 条 · 完整前件与应办分支](条文补录14005.lean#L11) · [33](甘南藏族自治州公共文化服务促进条例.lean#L29) · [第 34 条 · 机构身份与应办事项记录](条文补录14020.lean#L136) · [第 35 条 · 同一义务下的连续要求记录](条文补录14001.lean#L164) · [第 36 条 · 同一义务下的连续要求记录](条文补录14001.lean#L181) · [第 37 条 · 办理程度核对](条文补录14028.lean#L13) · [第 38 条 · 机构身份与应办事项记录](条文补录14020.lean#L154) · [第 39 条 · 机构身份与应办事项记录](条文补录14020.lean#L172) · [第 40 条 · 处分对象与直接责任核对](条文补录14007.lean#L11) · [第 41 条 · 处分对象与直接责任核对](条文补录14007.lean#L27) · [第 42 条 · 刑事责任分支](条文补录14030.lean#L13) · [第 43 条 · 处理依据转引核对](条文补录14006.lean#L29) · [第 44 条 · 何时开始施行](条文补录14201.lean#L28) |
| [甘南藏族自治州合作城区面山绿化条例](原文/甘南藏族自治州合作城区面山绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L47) · [第 2 条 · 完整前件与适用依据分支](条文补录14005.lean#L28) · [3](甘南藏族自治州合作城区面山绿化条例.lean#L59) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L190) · [第 5 条 · 指定主体实际经办的核对](条文补录14018.lean#L112) · [第 6 条 · 转引依据与办理记录](条文补录14016.lean#L74) · [第 7 条 · 同句分段核对义务与义务](条文补录14021.lean#L84) · [第 8 条 · 转引依据与办理记录](条文补录14016.lean#L90) · [第 9 条 · 指定主体实际经办的核对](条文补录14018.lean#L129) · [第 10 条 · 机构身份与应办事项记录](条文补录14020.lean#L208) · [第 11 条 · 适用语境与履行义务](条文补录14032.lean#L181) · [第 12 条 · 并列主体的禁止行为](条文补录14026.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14020.lean#L226) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 15 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 16 条 · 履行时间限定核对](条文补录14002.lean#L10) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [18](甘南藏族自治州合作城区面山绿化条例.lean#L11) · [第 19 条 · 机构身份与可选事项记录](条文补录14020.lean#L244) · [第 20 条 · 列举禁令的行为命中](条文补录14011.lean#L46) · [第 21 条 · 机构身份与应办事项记录](条文补录14020.lean#L262) · [第 22 条 · 转引依据与办理记录](条文补录14016.lean#L106) · [第 23 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 24 条 · 同句分段核对义务与禁止](条文补录14021.lean#L102) · [第 25 条 · 责令事项及前提核对](条文补录14006.lean#L47) · [第 26 条 · 责令事项及前提核对](条文补录14006.lean#L65) · [第 27 条 · 责令事项及前提核对](条文补录14006.lean#L83) · [第 28 条 · 责令事项及前提核对](条文补录14006.lean#L101) · [29](甘南藏族自治州合作城区面山绿化条例.lean#L29) · [第 30 条 · 刑事责任分支](条文补录14030.lean#L26) · [第 31 条 · 处理依据转引核对](条文补录14006.lean#L119) · [第 32 条 · 何时开始施行](条文补录14201.lean#L45) |
| [甘南藏族自治州城镇供热用热条例](原文/甘南藏族自治州城镇供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14031.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14032.lean#L198) · [第 4 条 · 同句分段核对禁止与义务](条文补录14021.lean#L120) · [第 5 条 · 适用语境与履行义务](条文补录14032.lean#L215) · [第 6 条 · 适用语境与履行义务](条文补录14032.lean#L232) · [第 7 条 · 机构身份与应办事项记录](条文补录14020.lean#L280) · [第 8 条 · 同句分段核对义务与义务](条文补录14021.lean#L138) · [第 9 条 · 适用语境与履行义务](条文补录14032.lean#L249) · [10](甘南藏族自治州城镇供热用热条例.lean#L11) · [第 11 条 · 适用语境与履行义务](条文补录14032.lean#L266) · [第 12 条 · 适用语境与履行义务](条文补录14032.lean#L283) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 14 条 · 机构身份与应办事项记录](条文补录14020.lean#L298) · [第 15 条 · 及时办理](条文补录14025.lean#L13) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 17 条 · 完整前件与应办分支](条文补录14005.lean#L45) · [第 18 条 · 指定主体实际经办的核对](条文补录14018.lean#L146) · [第 19 条 · 适用语境与履行义务](条文补录14032.lean#L300) · [20](甘南藏族自治州城镇供热用热条例.lean#L32) · [第 21 条 · 转引依据与办理记录](条文补录14016.lean#L122) · [第 22 条 · 同一义务下的连续要求记录](条文补录14001.lean#L198) · [第 23 条 · 列举禁令的行为命中](条文补录14011.lean#L63) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 25 条 · 适用语境与履行义务](条文补录14032.lean#L317) · [第 26 条 · 明示办理依据核对](条文补录14034.lean#L10) · [第 27 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 28 条 · 同句分段核对义务与义务](条文补录14021.lean#L156) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 30 条 · 责令事项及前提核对](条文补录14006.lean#L137) · [第 31 条 · 责令事项及前提核对](条文补录14006.lean#L155) · [第 32 条 · 责令事项及前提核对](条文补录14006.lean#L173) · [第 33 条 · 责令事项及前提核对](条文补录14006.lean#L191) · [第 34 条 · 处分对象及认定核对](条文补录14006.lean#L209) · [第 35 条 · 处理依据转引核对](条文补录14006.lean#L227) · [第 36 条 · 指定主体实际经办的核对](条文补录14018.lean#L163) · [第 37 条 · 何时开始施行](条文补录14201.lean#L59) |
| [甘南藏族自治州洮河流域生态保护条例](原文/甘南藏族自治州洮河流域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a) | 56 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L83) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14015.lean#L30) · [第 3 条 · 主语或事项与履行记录](条文补录14009.lean#L30) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L316) · [第 5 条 · 指定主体实际经办的核对](条文补录14018.lean#L180) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L334) · [第 7 条 · 适用语境与履行义务](条文补录14032.lean#L334) · [第 8 条 · 适用语境与履行义务](条文补录14032.lean#L351) · [第 9 条 · 同一义务下的连续要求记录](条文补录14001.lean#L215) · [第 10 条 · 同一义务下的连续要求记录](条文补录14001.lean#L232) · [第 11 条 · 指定主体实际经办的核对](条文补录14018.lean#L197) · [第 12 条 · 指定主体实际经办的核对](条文补录14018.lean#L214) · [第 13 条 · 同句分段核对义务与义务](条文补录14021.lean#L174) · [14](甘南藏族自治州洮河流域生态保护条例.lean#L11) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L249) · [第 16 条 · 适用语境与履行义务](条文补录14032.lean#L368) · [第 17 条 · 义务和选项分句分别核对](条文补录14035.lean#L12) · [第 18 条 · 适用语境与履行义务](条文补录14032.lean#L385) · [第 19 条 · 适用语境与履行义务](条文补录14032.lean#L402) · [第 20 条 · 适用语境与履行义务](条文补录14032.lean#L419) · [第 21 条 · 适用语境与履行义务](条文补录14032.lean#L436) · [第 22 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 23 条 · 分句条件义务](条文补录14003.lean#L14) · [第 24 条 · 指定主体实际经办的核对](条文补录14018.lean#L231) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 26 条 · 同一义务下的连续要求记录](条文补录14001.lean#L266) · [第 27 条 · 指定主体实际经办的核对](条文补录14018.lean#L248) · [第 28 条 · 同句分段核对义务与义务](条文补录14021.lean#L192) · [第 29 条 · 正向行为及其限定核对](条文补录14027.lean#L28) · [第 30 条 · 同一义务下的连续要求记录](条文补录14001.lean#L283) · [第 31 条 · 机构身份与应办事项记录](条文补录14020.lean#L352) · [第 32 条 · 机构身份与应办事项记录](条文补录14020.lean#L370) · [第 33 条 · 机构身份与应办事项记录](条文补录14020.lean#L388) · [第 34 条 · 同一义务下的连续要求记录](条文补录14001.lean#L300) · [35](甘南藏族自治州洮河流域生态保护条例.lean#L26) · [第 36 条 · 适用语境与履行义务](条文补录14032.lean#L453) · [第 37 条 · 完整前件与应办分支](条文补录14005.lean#L62) · [第 38 条 · 同一义务下的连续要求记录](条文补录14001.lean#L317) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 41 条 · 指定主体实际经办的核对](条文补录14018.lean#L265) · [第 42 条 · 机构身份与应办事项记录](条文补录14020.lean#L406) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 45 条 · 适用语境与履行义务](条文补录14032.lean#L470) · [第 46 条 · 机构身份与应办事项记录](条文补录14020.lean#L424) · [第 47 条 · 转引依据与办理记录](条文补录14016.lean#L138) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 49 条 · 同一义务下的连续要求记录](条文补录14001.lean#L334) · [第 50 条 · 适用语境与履行义务](条文补录14032.lean#L487) · [第 51 条 · 同一义务下的连续要求记录](条文补录14001.lean#L351) · [第 52 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 53 条 · 同一义务下的连续要求记录](条文补录14001.lean#L368) · [第 54 条 · 刑事责任分支](条文补录14030.lean#L39) · [第 55 条 · 处理依据转引核对](条文补录14006.lean#L245) · [第 56 条 · 何时开始施行](条文补录14201.lean#L73) |
| [甘南藏族自治州草畜平衡条例](原文/甘南藏族自治州草畜平衡条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L101) · [第 2 条 · 转引依据与办理记录](条文补录14016.lean#L154) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14032.lean#L504) · [第 5 条 · 指定主体实际经办的核对](条文补录14018.lean#L282) · [6](甘南藏族自治州草畜平衡条例.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录14032.lean#L521) · [第 8 条 · 指定主体实际经办的核对](条文补录14018.lean#L299) · [第 9 条 · 完整前件与可选分支](条文补录14005.lean#L79) · [第 10 条 · 机构身份与应办事项记录](条文补录14020.lean#L442) · [第 11 条 · 指定主体共同办理的核对](条文补录14018.lean#L316) · [第 12 条 · 适用语境与履行义务](条文补录14032.lean#L538) · [第 13 条 · 机构身份与应办事项记录](条文补录14020.lean#L460) · [第 14 条 · 并列时效核对](条文补录14014.lean#L12) · [第 15 条 · 适用语境与履行义务](条文补录14032.lean#L555) · [第 16 条 · 机构身份与应办事项记录](条文补录14020.lean#L478) · [第 17 条 · 按项核对明列职责](条文补录14013.lean#L46) · [第 18 条 · 指定主体实际经办的核对](条文补录14018.lean#L333) · [第 19 条 · 适用语境与履行义务](条文补录14032.lean#L572) · [第 20 条 · 适用语境与履行义务](条文补录14032.lean#L589) · [21](甘南藏族自治州草畜平衡条例.lean#L26) · [第 22 条 · 追责前提及认定核对](条文补录14006.lean#L263) · [第 23 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 24 条 · 处理依据转引核对](条文补录14006.lean#L281) · [第 25 条 · 适用语境与履行义务](条文补录14032.lean#L606) · [第 26 条 · 何时开始施行](条文补录14201.lean#L90) |
| [甘南藏族自治州黄河文化保护条例](原文/甘南藏族自治州黄河文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录14008.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录15001.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录14018.lean#L350) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L496) · [第 5 条 · 指定主体实际经办的核对](条文补录14018.lean#L367) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L514) · [第 7 条 · 同一义务下的连续要求记录](条文补录14001.lean#L385) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 9 条 · 同一义务下的连续要求记录](条文补录14001.lean#L402) · [第 10 条 · 可选行为及其限定核对](条文补录14027.lean#L44) · [第 11 条 · 适用语境与履行义务](条文补录14032.lean#L623) · [第 12 条 · 并列主体的禁止行为](条文补录14026.lean#L26) · [第 13 条 · 适用语境与履行义务](条文补录14032.lean#L640) · [第 14 条 · 同一义务下的连续要求记录](条文补录14001.lean#L419) · [第 15 条 · 适用语境与履行义务](条文补录14032.lean#L657) · [第 16 条 · 同一义务下的连续要求记录](条文补录14001.lean#L436) · [第 17 条 · 同一义务下的连续要求记录](条文补录14001.lean#L453) · [第 18 条 · 适用语境与履行义务](条文补录14032.lean#L674) · [第 19 条 · 适用语境与履行义务](条文补录14032.lean#L691) · [第 20 条 · 适用语境与履行义务](条文补录14032.lean#L708) · [第 21 条 · 指定主体实际经办的核对](条文补录14018.lean#L384) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 23 条 · 适用语境与履行义务](条文补录14032.lean#L725) · [第 24 条 · 健全或完善事项](条文补录14017.lean#L12) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 26 条 · 适用语境与选择办理](条文补录14032.lean#L742) · [第 27 条 · 两项措施逐项核对](条文补录14022.lean#L31) · [第 28 条 · 适用语境与履行义务](条文补录14032.lean#L759) · [第 29 条 · 转引依据与办理记录](条文补录14016.lean#L170) · [第 30 条 · 指定主体实际经办的核对](条文补录14018.lean#L401) · [第 31 条 · 适用语境与履行义务](条文补录14032.lean#L776) · [第 32 条 · 指定主体实际经办的核对](条文补录14018.lean#L418) · [第 33 条 · 适用语境与履行义务](条文补录14032.lean#L793) · [第 34 条 · 同一义务下的连续要求记录](条文补录14001.lean#L470) · [第 35 条 · 指定主体共同办理的核对](条文补录14018.lean#L435) · [第 36 条 · 转引依据与办理记录](条文补录14016.lean#L186) · [第 37 条 · 指定主体共同办理的核对](条文补录14018.lean#L452) · [第 38 条 · 指定主体共同办理的核对](条文补录14018.lean#L469) · [第 39 条 · 指定主体共同办理的核对](条文补录14018.lean#L486) · [第 40 条 · 指定主体共同办理的核对](条文补录14018.lean#L503) · [第 41 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 42 条 · 同一义务下的连续要求记录](条文补录14001.lean#L487) · [第 43 条 · 适用语境与履行义务](条文补录14032.lean#L810) · [第 44 条 · 同一义务下的连续要求记录](条文补录14001.lean#L504) · [第 45 条 · 转引依据与办理记录](条文补录14016.lean#L202) · [46](甘南藏族自治州黄河文化保护条例.lean#L11) · [第 47 条 · 同一义务下的连续要求记录](条文补录14001.lean#L521) · [第 48 条 · 政策表述与资格](条文补录14023.lean#L13) · [49](甘南藏族自治州黄河文化保护条例.lean#L28) · [第 50 条 · 同一义务下的连续要求记录](条文补录14001.lean#L538) · [第 51 条 · 适用语境与行使权利](条文补录14032.lean#L827) · [第 52 条 · 同句分段核对义务与义务](条文补录14021.lean#L210) · [第 53 条 · 处理依据转引核对](条文补录14006.lean#L299) · [第 54 条 · 处分对象及认定核对](条文补录14006.lean#L317) · [55](施行日期.lean#L1) |
| [甘肃省甘南藏族自治州地方立法条例](原文/甘肃省甘南藏族自治州地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](甘肃省甘南藏族自治州地方立法条例.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [4](甘肃省甘南藏族自治州地方立法条例.lean#L29) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L25) · [9](甘肃省甘南藏族自治州地方立法条例.lean#L44) · [10](甘肃省甘南藏族自治州地方立法条例.lean#L58) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 14 条 · 主体许可行为](条文补录901.lean#L12) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 17 条 · 直接负责事项](条文补录801.lean#L26) · [第 18 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L12) · [20](甘肃省甘南藏族自治州地方立法条例.lean#L71) · [第 21 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 派员职责核对](条文补录2801.lean#L13) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 31 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 33 条 · 过半数](条文补录101.lean#L13) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 37 条 · 报告报送要求](条文补录2401.lean#L11) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 39 条 · 派员职责核对](条文补录2801.lean#L26) · [第 40 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 41 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 43 条 · 可选决策程序](条文补录3101.lean#L54) · [第 44 条 · 通知告知要求](条文补录2401.lean#L24) · [第 45 条 · 过半数](条文补录101.lean#L26) · [第 46 条 · 期限余量](数值规则.lean#L11) · [第 47 条 · 日数余量](条文补录001.lean#L14) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 49 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 50 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 51 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 52 条 · 日数余量](条文补录001.lean#L32) · [53](甘肃省甘南藏族自治州地方立法条例.lean#L86) · [54](甘肃省甘南藏族自治州地方立法条例.lean#L101) · [第 55 条 · 主体许可行为](条文补录901.lean#L25) · [第 56 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 57 条 · 义务](行为规范001.lean#L16) · [第 58 条 · 何时开始施行](条文补录14201.lean#L104) |
