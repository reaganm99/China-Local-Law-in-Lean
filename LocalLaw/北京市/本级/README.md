# 北京市地方性法规

[返回北京市](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **174 件**。其中 167 件合计 **8,159 条**，7 件条数待核。已开始 15 件，含 54 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [中关村国家自主创新示范区条例](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyODBjYTg3ODRkMjI%3D)

2010年12月23日通过。

> 第二条 本条例适用于中关村国家自主创新示范区内的组织和个人。
>
> 中关村国家自主创新示范区外的组织和个人从事与中关村国家自主创新示范区建设相关的活动，也适用本条例。

[第 2 条 · 全条 · 查看 Lean 形式化](中关村国家自主创新示范区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 主体为组织或个人。区外主体是否从事与示范区建设相关的活动作为已认定事实输入。 -/
def regulationApplies (withinZone constructionActivity : Prop) : Prop :=
  withinZone ∨ (¬ withinZone ∧ constructionActivity)

theorem outsideZoneAppliesIffConstructionActivity
    (withinZone constructionActivity : Prop) (outsideZone : ¬ withinZone) :
    regulationApplies withinZone constructionActivity ↔ constructionActivity := by
  simp [regulationApplies, outsideZone]

example : regulationApplies True False := Or.inl trivial

example : regulationApplies False True := Or.inr ⟨id, trivial⟩

example : ¬ regulationApplies False False := by
  simp [regulationApplies]
```

</details>

> 第三条
> 中关村国家自主创新示范区（以下简称"示范区"）由海淀园、丰台园、昌平园、电子城、亦庄园、德胜园、石景山园、雍和园、通州园、大兴生物医药产业基地以及市人民政府根据国务院批准划定的其他区域等多园构成。

[第 3 条 · 全条 · 查看 Lean 形式化](中关村国家自主创新示范区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive ListedPark where
  | haidian | fengtai | changping | electronicsCity | yizhuang
  | desheng | shijingshan | yonghe | tongzhou | daxingBiomedicine

inductive Region where
  | listed (park : ListedPark)
  | other

/-- 判断第三条明示的纳入依据。qualifiedDesignation 表示市人民政府根据国务院批准划定该区域。 -/
def includedByExpressGround (region : Region) (qualifiedDesignation : Prop) : Prop :=
  match region with
  | .listed _ => True
  | .other => qualifiedDesignation

theorem includedIffListedOrDesignated (region : Region) (qualifiedDesignation : Prop) :
    includedByExpressGround region qualifiedDesignation ↔
      (∃ park, region = .listed park) ∨ qualifiedDesignation := by
  cases region <;> simp [includedByExpressGround]

example : includedByExpressGround (.listed .haidian) False := trivial

example : includedByExpressGround .other True := trivial

example : ¬ includedByExpressGround .other False := by
  simp [includedByExpressGround]
```

</details>

### [关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyN2Q4MDI4ZDE2ZmM%3D)

1996年10月17日北京市第十届人民代表大会常务委员会第三十一次会议通过。

> 第二条
> 市人民政府根据本市经济和社会发展的需要对城市总体规划进行局部调整，应当报市人大常委会备案；对总体布局作重大变更的，须经市人大常委会审查同意后报国务院审批。

[第 2 条 · 全文 · 查看 Lean 形式化](关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 市人民政府拟作的变更类型由外部认定。 -/
inductive PlanChange where
  | partialAdjustment
  | majorLayoutChange
  deriving DecidableEq

inductive ProcedureStep where
  | fileWithMunicipalStandingCommittee
  | obtainMunicipalStandingCommitteeConsent
  | submitToStateCouncilForApproval
  deriving DecidableEq

/-- 按第二条列出市人民政府须走的程序，列表顺序表示先后。 -/
def requiredSteps : PlanChange → List ProcedureStep
  | .partialAdjustment => [.fileWithMunicipalStandingCommittee]
  | .majorLayoutChange =>
      [.obtainMunicipalStandingCommitteeConsent, .submitToStateCouncilForApproval]

theorem majorChangeRequiresPriorConsent (change : PlanChange) :
    requiredSteps change =
        [.obtainMunicipalStandingCommitteeConsent, .submitToStateCouncilForApproval] ↔
      change = .majorLayoutChange := by
  cases change <;> simp [requiredSteps]

example : requiredSteps .partialAdjustment = [.fileWithMunicipalStandingCommittee] := rfl

example : requiredSteps .majorLayoutChange ≠ [.fileWithMunicipalStandingCommittee] := by
  decide

example : requiredSteps .majorLayoutChange ≠
    [.submitToStateCouncilForApproval, .obtainMunicipalStandingCommitteeConsent] := by
  decide
```

</details>

### [北京中轴线世界文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b)

2025年5月30日通过、公布并施行。

> 第五条　市人民政府和保护对象所在地的区人民政府应当加强组织领导，完善体制机制和政策保障，将保护工作纳入本级国民经济和社会发展规划，将保护经费列入本级预算，促进遗产内涵挖掘、价值传播和保护利用。

[第 5 条 · 规划和预算义务（节选建模） · 查看 Lean 形式化](北京中轴线世界文化遗产保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选建模：规划与预算两项义务。区人民政府是否位于保护对象所在地由输入提供。 -/
inductive PlanningGovernment where
  | municipal
  | district (containsProtectedObject : Bool)

def meetsPlanningAndBudgetDuties
    (government : PlanningGovernment) (inOwnDevelopmentPlan inOwnBudget : Bool) : Bool :=
  match government with
  | .municipal | .district true => inOwnDevelopmentPlan && inOwnBudget
  | .district false => true

theorem requiredPlanningAndBudget (government : PlanningGovernment)
    (inOwnDevelopmentPlan inOwnBudget : Bool)
    (covered : government = .municipal ∨ government = .district true) :
    meetsPlanningAndBudgetDuties government inOwnDevelopmentPlan inOwnBudget = true ↔
      inOwnDevelopmentPlan = true ∧ inOwnBudget = true := by
  rcases covered with rfl | rfl <;> simp [meetsPlanningAndBudgetDuties]

example : meetsPlanningAndBudgetDuties .municipal true false = false := by decide
example : meetsPlanningAndBudgetDuties (.district true) false true = false := by decide
example : meetsPlanningAndBudgetDuties (.district true) true true = true := by decide
example : meetsPlanningAndBudgetDuties (.district false) false false = true := by decide
```

</details>

> 第八条　本市建立北京中轴线保护专家咨询制度。遴选文物保护、规划、建筑、历史、考古、法律等相关领域专家学者组成北京中轴线保护专家库；市、区人民政府及其有关部门作出涉及北京中轴线保护等方面决策时，应当征求专家意见。

[第 8 条 · 决策征求专家意见（节选建模） · 查看 Lean 形式化](北京中轴线世界文化遗产保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选建模：作出相关决策时征求专家意见。部门是否属于有关部门、决策是否涉及
   北京中轴线保护等方面均由输入提供。 -/
inductive DecisionMaker where
  | municipalGovernment
  | districtGovernment
  | department (isRelevant : Bool)
  | other

def requiresExpertOpinion (decisionMaker : DecisionMaker) (relevantDecision : Bool) : Bool :=
  match decisionMaker with
  | .municipalGovernment | .districtGovernment | .department true => relevantDecision
  | .department false | .other => false

theorem expertOpinionForCoveredDecision (decisionMaker : DecisionMaker)
    (relevantDecision : Bool)
    (covered : decisionMaker = .municipalGovernment ∨ decisionMaker = .districtGovernment ∨
      decisionMaker = .department true) :
    requiresExpertOpinion decisionMaker relevantDecision = true ↔ relevantDecision = true := by
  rcases covered with rfl | rfl | rfl <;> rfl

example : requiresExpertOpinion .districtGovernment true = true := by decide
example : requiresExpertOpinion (.department true) false = false := by decide
example : requiresExpertOpinion (.department false) true = false := by decide
example : requiresExpertOpinion .other true = false := by decide
```

</details>

### [北京市专业技术人员继续教育规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77)

1995年6月8日通过，2001年5月18日第一次修正，2016年11月25日第二次修正。

> 第二条　本规定适用于对本市专业技术人员进行知识增新、扩展、加深与能力提高的继续教育。
>
> 本规定所称专业技术人员是指企业、事业单位按照国家专业技术职务制度被聘任的在职人员。

[第 2 条 · 全文 · 查看 Lean 形式化](北京市专业技术人员继续教育规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第二款的人员定义。 -/
def isCoveredProfessional (atEnterprise atPublicInstitution appointedUnderSystem inService : Prop) :
    Prop :=
  (atEnterprise ∨ atPublicInstitution) ∧ appointedUnderSystem ∧ inService

theorem inServiceStatusRequired
    (atEnterprise atPublicInstitution appointedUnderSystem inService : Prop)
    (eligibleEmployer : atEnterprise ∨ atPublicInstitution)
    (appointment : appointedUnderSystem) :
    isCoveredProfessional atEnterprise atPublicInstitution appointedUnderSystem inService ↔
      inService := by
  simp [isCoveredProfessional, eligibleEmployer, appointment]

example : isCoveredProfessional False True True True := by simp [isCoveredProfessional]
example : ¬ isCoveredProfessional True False True False := by simp [isCoveredProfessional]
example : ¬ isCoveredProfessional True False False True := by simp [isCoveredProfessional]
```

</details>

> 第六条　专业技术人员有接受继续教育的权利和义务。
>
> 专业技术人员每年参加继续教育的学习时间不少于90学时，可以在专业技术职务聘任期内累计计算。

[第 6 条 · 第二款（原文节选第一、二款） · 查看 Lean 形式化](北京市专业技术人员继续教育规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- completeYears 是同一专业技术职务聘任期内参与累计计算的完整年度数。
这里计算需参加继续教育的完整年度对应的最低学时。 -/
def meetsCumulativeHours (completeYears totalHours : Nat) : Prop :=
  90 * completeYears ≤ totalHours

theorem twoYearAppointmentRequires180Hours (totalHours : Nat) :
    meetsCumulativeHours 2 totalHours ↔ 180 ≤ totalHours := by
  rfl

example : meetsCumulativeHours 1 90 := by simp [meetsCumulativeHours]
example : meetsCumulativeHours 2 180 := by simp [meetsCumulativeHours]
example : ¬ meetsCumulativeHours 2 179 := by simp [meetsCumulativeHours]
```

</details>

> 第十条　接受学历教育的专业技术人员经所在单位同意，在学历教育期间可以免予参加继续教育。

[第 10 条 · 全文 · 查看 Lean 形式化](北京市专业技术人员继续教育规定.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 给定专业技术人员，判断学历教育免予参加继续教育的条件。 -/
def maySkipContinuingEducation (inDegreeEducation employerConsents : Prop) : Prop :=
  inDegreeEducation ∧ employerConsents

theorem degreeEducationExemptionRequiresConsent
    (inDegreeEducation employerConsents : Prop) (enrolled : inDegreeEducation) :
    maySkipContinuingEducation inDegreeEducation employerConsents ↔ employerConsents := by
  simp [maySkipContinuingEducation, enrolled]

example : maySkipContinuingEducation True True := by simp [maySkipContinuingEducation]
example : ¬ maySkipContinuingEducation True False := by simp [maySkipContinuingEducation]
example : ¬ maySkipContinuingEducation False True := by simp [maySkipContinuingEducation]
```

</details>

> 第十六条　专业技术人员接受继续教育的权利受到侵害时，有权向本单位或者上一级行政主管部门提出申诉。接受申诉的部门应当在接到申诉书之日起30日内作出处理决定，并答复本人。

[第 16 条 · 全文 · 查看 Lean 形式化](北京市专业技术人员继续教育规定.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def mayAppeal (rightsInfringed atEmployer atSuperiorAuthority : Prop) : Prop :=
  rightsInfringed ∧ (atEmployer ∨ atSuperiorAuthority)

/-- 日次按接到申诉书后的法定期限起算规则确定。 -/
def appealHandledWithinDeadline (decisionDay replyDay : Nat) : Prop :=
  (1 ≤ decisionDay ∧ decisionDay ≤ 30) ∧ (1 ≤ replyDay ∧ replyDay ≤ 30)

theorem appealDeadlineRequiresDecisionAndReply (replyDay : Nat) :
    appealHandledWithinDeadline 30 replyDay ↔ 1 ≤ replyDay ∧ replyDay ≤ 30 := by
  simp [appealHandledWithinDeadline]

example : mayAppeal True False True := by simp [mayAppeal]
example : ¬ mayAppeal True False False := by simp [mayAppeal]
example : appealHandledWithinDeadline 30 30 := by simp [appealHandledWithinDeadline]
example : ¬ appealHandledWithinDeadline 30 31 := by simp [appealHandledWithinDeadline]
example : ¬ appealHandledWithinDeadline 31 30 := by simp [appealHandledWithinDeadline]
```

</details>

### [北京市住房租赁条例](https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa)

2022年5月25日北京市第十五届人民代表大会常务委员会第三十九次会议通过。

> 第十五条　出租人应当自住房租赁合同订立之日起三十日内按照规定到租赁住房所在地的区住房和城乡建设或者房屋主管部门办理住房租赁登记备案；登记备案内容发生变更的，出租人应当自变更之日起三十日内办理变更手续。
> 出租人应当自住房租赁合同订立之日起三个工作日内，到住房所在地的流动人口基层管理服务机构或者通过公安机关指定的信息系统办理出租登记，填报租赁住房信息和出租人、承租人以及其他实际居住人员信息等内容；居住人员发生变更的，出租人应当自变更之日起二个工作日内办理变更登记手续。

[第 15 条 · 第一款及第二款的时限 · 查看 Lean 形式化](北京市住房租赁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第十五条规定的四项手续。线上签约的另行出租登记豁免见第十七条。 -/
inductive FilingEvent where
  | contractFiling
  | filingChange
  | initialRentalRegistration
  | residentChange

/-- 前两项以日计，后两项以工作日计。各自从条文规定的事件起算。 -/
def filingDeadline (event : FilingEvent) : Nat :=
  match event with
  | .contractFiling | .filingChange => 30
  | .initialRentalRegistration => 3
  | .residentChange => 2

def withinFilingDeadline (event : FilingEvent) (elapsed : Nat) : Prop :=
  elapsed ≤ filingDeadline event

theorem thirdWorkingDayDistinguishesRegistrations :
    withinFilingDeadline .initialRentalRegistration 3 ∧
    ¬ withinFilingDeadline .residentChange 3 := by
  simp [withinFilingDeadline, filingDeadline]

example : withinFilingDeadline .residentChange 2 := by
  simp [withinFilingDeadline, filingDeadline]
example : withinFilingDeadline .contractFiling 30 ∧
    ¬ withinFilingDeadline .filingChange 31 := by
  simp [withinFilingDeadline, filingDeadline]
```

</details>

> 第十七条　鼓励出租人、承租人通过市住房和城乡建设部门建立的住房租赁管理服务平台完成住房租赁合同在线签约，自动提交登记备案。通过平台完成在线签约的，平台将签约信息同步向公安机关共享，出租人不需要另行办理出租登记。

[第 17 条 · 第二句 · 查看 Lean 形式化](北京市住房租赁条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 对第十五条初次出租登记义务适用第十七条豁免。完成指定平台在线签约触发豁免。 -/
def separateRentalRegistrationRequired (completedPlatformSigning : Bool) : Prop :=
  completedPlatformSigning = false

theorem platformSigningWaivesSeparateRegistration (completedPlatformSigning : Bool) :
    ¬ separateRentalRegistrationRequired completedPlatformSigning ↔
      completedPlatformSigning = true := by
  cases completedPlatformSigning <;> simp [separateRentalRegistrationRequired]

example : separateRentalRegistrationRequired false := rfl
example : ¬ separateRentalRegistrationRequired true := by
  simp [separateRentalRegistrationRequired]
```

</details>

> 第三十六条　住房租赁企业向承租人收取的押金一般不得超过一个月租金，并按照规定通过第三方专用账户托管。
> 住房租赁企业向承租人单次收取租金的数额一般不得超过三个月租金，超收的租金应当纳入监管。
> 押金托管和租金监管的具体规定由市住房和城乡建设部门制定。
> 住房租赁合同期满或者解除的，除抵扣租金、违约金以及其他费用外，住房租赁企业应当自承租人返还住房后三个工作日内向承租人退还剩余押金、租金。

[第 36 条 · 第四款 · 查看 Lean 形式化](北京市住房租赁条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 合同期满或解除、已返还住房且法定抵扣后有剩余款项时，退还义务触发。 -/
def balanceRefundRequired (expired terminated homeReturned hasBalance : Prop) : Prop :=
  (expired ∨ terminated) ∧ homeReturned ∧ hasBalance

def withinBalanceRefundDeadline (workingDaysSinceReturn : Nat) : Prop :=
  workingDaysSinceReturn ≤ 3

theorem refundDeadlineIncludesThirdWorkingDay (workingDaysSinceReturn : Nat) :
    withinBalanceRefundDeadline workingDaysSinceReturn ↔ workingDaysSinceReturn < 4 := by
  unfold withinBalanceRefundDeadline
  omega

example : balanceRefundRequired False True True True ∧ withinBalanceRefundDeadline 3 := by
  simp [balanceRefundRequired, withinBalanceRefundDeadline]
example : ¬ balanceRefundRequired True False False True ∧
    ¬ withinBalanceRefundDeadline 4 := by
  simp [balanceRefundRequired, withinBalanceRefundDeadline]
```

</details>

> 第四十六条　房地产经纪机构提供中介服务收取的佣金一般不得超过一个月租金。
> 住房租赁合同期满，出租人和承租人续订或者重新签订住房租赁合同的，房地产经纪机构不得再次收取佣金。

[第 46 条 · 第二款 · 查看 Lean 形式化](北京市住房租赁条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def repeatCommissionProhibited (expired renewed signedAgain : Prop) : Prop :=
  expired ∧ (renewed ∨ signedAgain)

theorem expiredContractRepeatCommission (expired renewed signedAgain : Prop) (h : expired) :
    repeatCommissionProhibited expired renewed signedAgain ↔ renewed ∨ signedAgain := by
  simp [repeatCommissionProhibited, h]

example : repeatCommissionProhibited True True False := by simp [repeatCommissionProhibited]
example : repeatCommissionProhibited True False True := by simp [repeatCommissionProhibited]
example : ¬ repeatCommissionProhibited True False False := by simp [repeatCommissionProhibited]
```

</details>

> 第五十二条　对两年内因违法发布房源信息、推荐房源受到三次以上行政处罚，或者在停业整顿期间的信息发布者，互联网信息平台应当采取一定期限内限制其信息发布等必要措施，保障消费者权益。

[第 52 条 · 全文 · 查看 Lean 形式化](北京市住房租赁条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 处罚次数仅计相关发布者在两年内因违法发布房源信息、推荐房源所受行政处罚。 -/
def platformMeasuresRequired (qualifyingPenalties : Nat) (underRectification : Prop) : Prop :=
  3 ≤ qualifyingPenalties ∨ underRectification

theorem platformMeasureThreshold (qualifyingPenalties : Nat) (underRectification : Prop)
    (h : ¬ underRectification) :
    platformMeasuresRequired qualifyingPenalties underRectification ↔ 3 ≤ qualifyingPenalties := by
  simp [platformMeasuresRequired, h]

example : platformMeasuresRequired 3 False := by simp [platformMeasuresRequired]
example : ¬ platformMeasuresRequired 2 False := by simp [platformMeasuresRequired]
example : platformMeasuresRequired 0 True := by simp [platformMeasuresRequired]
```

</details>

### [北京市公园条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef)

2002年10月17日通过，2019年7月26日修正。

> 第十九条  建造公园应当以创造优美的绿色环境为基本任务。公园绿化应当科学合理地配置植物群落，注重生态和景观效应。公园的绿化用地比例应当不少于陆地面积的65％。
>
> 已建成公园的绿化用地比例未达到规定标准的，不得新建、扩建各类建筑物、构筑物。

[第 19 条 · 第一款第三句、第二款 · 查看 Lean 形式化](北京市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 陆地面积为正，绿化面积与陆地面积使用同一面积单位。 -/
def greenSpaceMeetsMinimum (green land : Nat) : Prop :=
  65 * land ≤ 100 * green

def constructionProhibited (built newOrExpanded : Prop) (green land : Nat) : Prop :=
  built ∧ newOrExpanded ∧ ¬ greenSpaceMeetsMinimum green land

theorem expansionRequiresGreenSpace (green land : Nat) :
    ¬ constructionProhibited True True green land ↔ greenSpaceMeetsMinimum green land := by
  simp [constructionProhibited]

example : ¬ constructionProhibited True True 65 100 := by
  simp [constructionProhibited, greenSpaceMeetsMinimum]

example : constructionProhibited True True 64 100 := by
  simp [constructionProhibited, greenSpaceMeetsMinimum]

example : ¬ constructionProhibited True False 64 100 := by
  simp [constructionProhibited, greenSpaceMeetsMinimum]
```

</details>

> 第二十条  公园设计必须确定公园的游人容量，游人人均占有公园的陆地面积不得低于15平方米。
>
> 公园主要出入口的位置必须与城市交通和游人走向、流量相适应。公园主要出入口外应当根据规划和交通的需要设置游人集散广场、停车场、自行车存放处。收费公园主要出入口外集散场地的面积不得低于每万人500平方米。
>
> 大、中型公园出入口周围50米范围内禁止设置商业、服务业摊点。

[第 20 条 · 第一款第二分句、第二款第三句、第三款 · 查看 Lean 形式化](北京市公园条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 容量取设计游人容量且为正。面积以平方米计，交叉相乘可保留精确比例。 -/
def visitorAreasMeetMinimum (paid : Prop) (capacity land gathering : Nat) : Prop :=
  15 * capacity ≤ land ∧ (paid → 500 * capacity ≤ 10000 * gathering)

/-- 距离以厘米计，5000厘米等于50米。 -/
def entranceStallProhibited (largeOrMedium commercialOrService : Prop)
    (distanceCm : Nat) : Prop :=
  largeOrMedium ∧ commercialOrService ∧ distanceCm ≤ 5000

theorem paidParkNumericRequirements (capacity land gathering distanceCm : Nat) :
    (visitorAreasMeetMinimum True capacity land gathering ∧
      ¬ entranceStallProhibited True True distanceCm) ↔
      (15 * capacity ≤ land ∧ 500 * capacity ≤ 10000 * gathering) ∧ 5000 < distanceCm := by
  simp [visitorAreasMeetMinimum, entranceStallProhibited, Nat.not_le]

example : visitorAreasMeetMinimum True 10000 150000 500 := by simp [visitorAreasMeetMinimum]
example : ¬ visitorAreasMeetMinimum True 10000 149999 500 := by simp [visitorAreasMeetMinimum]
example : ¬ visitorAreasMeetMinimum True 10000 150000 499 := by simp [visitorAreasMeetMinimum]
example : visitorAreasMeetMinimum False 10000 150000 499 := by simp [visitorAreasMeetMinimum]
example : entranceStallProhibited True True 5000 := by simp [entranceStallProhibited]
example : ¬ entranceStallProhibited True True 5001 := by simp [entranceStallProhibited]
```

</details>

> 第二十四条  在公园内进行工程施工的，建设单位应当征得公园管理机构同意，报有关部门批准后方可进行。
>
> 在公园内进行工程施工的，不得破坏公园景观及各类设施，不得影响游人游览安全。施工现场用地范围的周边应当进行围挡，围挡设置高度不低于1.8米。对可能影响游人游览安全的，应当设置安全警示标志，并在工程险要处采取有效的安全保障措施。施工结束后，应当恢复原貌。

[第 24 条 · 第一款、第二款第二句至第三句 · 查看 Lean 形式化](北京市公园条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 高度以厘米计。命题适用于公园内进行的工程施工。 -/
def parkWorkRequirements (managerAgreed authorityApproved enclosed safetyRisk warning protection :
    Prop) (heightCm : Nat) : Prop :=
  managerAgreed ∧ authorityApproved ∧ enclosed ∧ 180 ≤ heightCm ∧
    (safetyRisk → warning ∧ protection)

theorem unsafeWorkNeedsBothSafeguards (managerAgreed authorityApproved enclosed warning
    protection : Prop) (heightCm : Nat) :
    parkWorkRequirements managerAgreed authorityApproved enclosed True warning protection
      heightCm ↔
      managerAgreed ∧ authorityApproved ∧ enclosed ∧ 180 ≤ heightCm ∧
        (warning ∧ protection) := by
  simp [parkWorkRequirements]

example : parkWorkRequirements True True True True True True 180 := by simp [parkWorkRequirements]
example : ¬ parkWorkRequirements True True True True True True 179 := by simp [parkWorkRequirements]
example : ¬ parkWorkRequirements True True True True True False 180 := by simp [parkWorkRequirements]
example : parkWorkRequirements True True True False False False 180 := by simp [parkWorkRequirements]
```

</details>

> 第四十三条  除老年人、残疾人、儿童等使用的手摇、手推轮椅车和儿童车外，其他车辆未经允许不得进入公园。

[第 43 条 · 全文 · 查看 Lean 形式化](北京市公园条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 使用者是否属于条文列举的群体及其等同情形由适用者认定。 -/
def vehicleEntryProhibited (listedUser listedVehicle permitted : Prop) : Prop :=
  ¬ (listedUser ∧ listedVehicle) ∧ ¬ permitted

theorem unapprovedVehicleException (listedUser listedVehicle : Prop) :
    ¬ vehicleEntryProhibited listedUser listedVehicle False ↔ listedUser ∧ listedVehicle := by
  simp [vehicleEntryProhibited]

example : ¬ vehicleEntryProhibited True True False := by simp [vehicleEntryProhibited]
example : vehicleEntryProhibited True False False := by simp [vehicleEntryProhibited]
example : vehicleEntryProhibited False True False := by simp [vehicleEntryProhibited]
example : ¬ vehicleEntryProhibited False False True := by simp [vehicleEntryProhibited]
```

</details>

### [北京市养犬管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1)

2003年9月5日通过。

> 第九条
> 本市实行养犬登记、年检制度。未经登记和年检，任何单位、个人不得养犬。

[第 9 条 · 全文 · 查看 Lean 形式化](北京市养犬管理规定.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def satisfiesRegistrationAndInspection (registered inspectionCompleted : Prop) : Prop :=
  registered ∧ inspectionCompleted

theorem registeredKeepingRequiresInspection
    (registered inspectionCompleted : Prop) (hasRegistration : registered) :
    satisfiesRegistrationAndInspection registered inspectionCompleted ↔ inspectionCompleted := by
  simp [satisfiesRegistrationAndInspection, hasRegistration]

example : satisfiesRegistrationAndInspection True True := ⟨trivial, trivial⟩
example : ¬ satisfiesRegistrationAndInspection True False := fun requirements => requirements.2
```

</details>

> 第十一条 个人养犬，应当具备下列条件：
>
> （一）有合法身份证明：
>
> （二）有完全民事行为能力；
>
> （三）有固定住所且独户居住；
>
> （四）住所在禁止养犬区域以外。

[第 11 条 · 全文 · 查看 Lean 形式化](北京市养犬管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsIndividualKeepingConditions
    (lawfulId fullCivilCapacity fixedResidence separateHousehold outsideProhibitedArea : Prop) :
    Prop :=
  lawfulId ∧ fullCivilCapacity ∧ fixedResidence ∧ separateHousehold ∧ outsideProhibitedArea

theorem fixedResidenceRequiresSeparateHousehold
    (lawfulId fullCivilCapacity fixedResidence outsideProhibitedArea separateHousehold : Prop)
    (hasId : lawfulId) (hasCapacity : fullCivilCapacity) (hasResidence : fixedResidence)
    (outside : outsideProhibitedArea) :
    meetsIndividualKeepingConditions
      lawfulId fullCivilCapacity fixedResidence separateHousehold outsideProhibitedArea ↔
        separateHousehold := by
  simp [meetsIndividualKeepingConditions, hasId, hasCapacity, hasResidence, outside]

example : meetsIndividualKeepingConditions True True True True True := by
  simp [meetsIndividualKeepingConditions]

example : ¬ meetsIndividualKeepingConditions True True True False True := by
  simp [meetsIndividualKeepingConditions]
```

</details>

> 第十五条
> 养犬人丢失养犬登记证的，应当自丢失之日起15日内，到原登记机关申请补发。

[第 15 条 · 全文 · 查看 Lean 形式化](北京市养犬管理规定.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 日次是按法定期限起算规则确定的正整数。给定已丢失养犬登记证。 -/
def validReplacementApplication (day : Nat) (atOriginalAuthority : Prop) : Prop :=
  1 ≤ day ∧ day ≤ 15 ∧ atOriginalAuthority

theorem replacementDaysAtOriginalAuthority (day : Nat) (atOriginalAuthority : Prop)
    (correctAuthority : atOriginalAuthority) :
    validReplacementApplication day atOriginalAuthority ↔ 1 ≤ day ∧ day ≤ 15 := by
  simp [validReplacementApplication, correctAuthority]

example : validReplacementApplication 15 True := by simp [validReplacementApplication]
example : ¬ validReplacementApplication 16 True := by simp [validReplacementApplication]
example : ¬ validReplacementApplication 15 False := by simp [validReplacementApplication]
```

</details>

> 第十六条
> 犬死亡或者失踪的，养犬人应当到登记机关办理注销手续。未办理注销手续的，不得再养犬。
>
> 养犬人因故确需放弃所饲养犬的，应当将犬送交犬类留检所，并到公安机关办理注销手续。

[第 16 条 · 第一款 · 查看 Lean 形式化](北京市养犬管理规定.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断第一款因死亡或失踪且未注销而触发的再养犬限制。 -/
def furtherKeepingBarred (dogDied dogMissing cancellationCompleted : Prop) : Prop :=
  (dogDied ∨ dogMissing) ∧ ¬ cancellationCompleted

theorem missingDogBarsFurtherKeepingUntilCancellation
    (dogDied dogMissing cancellationCompleted : Prop) (missing : dogMissing) :
    furtherKeepingBarred dogDied dogMissing cancellationCompleted ↔ ¬ cancellationCompleted := by
  simp [furtherKeepingBarred, missing]

example : furtherKeepingBarred False True False := by simp [furtherKeepingBarred]
example : furtherKeepingBarred True False False := by simp [furtherKeepingBarred]
example : ¬ furtherKeepingBarred True False True := by simp [furtherKeepingBarred]
```

</details>

> 第三十三条
> 市公安机关设立犬类留检所，负责收容处理养犬人放弃饲养的犬、被没收的犬以及无主犬。
>
> 公安机关设立的犬类留检所收容的犬，自收容之日起7日内可以被认领、领养；对无人认领、领养的，由公安机关负责处理；对病死犬，应当进行无害化处理。

[第 33 条 · 第二款 · 查看 Lean 形式化](北京市养犬管理规定.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断第二款的收容范围和认领或领养期限。日次按法定起算规则确定。 -/
def claimOrAdoptionWithinShelterWindow (publicSecurityShelterIntake : Prop) (day : Nat) : Prop :=
  publicSecurityShelterIntake ∧ 1 ≤ day ∧ day ≤ 7

theorem shelterClaimOrAdoptionDeadline (publicSecurityShelterIntake : Prop)
    (admitted : publicSecurityShelterIntake) :
    claimOrAdoptionWithinShelterWindow publicSecurityShelterIntake 7 ∧
      ∀ day > 7, ¬ claimOrAdoptionWithinShelterWindow publicSecurityShelterIntake day := by
  constructor
  · exact ⟨admitted, by decide, by decide⟩
  · intro day late withinWindow
    exact Nat.not_lt_of_ge withinWindow.2.2 late

example : claimOrAdoptionWithinShelterWindow True 7 := by
  simp [claimOrAdoptionWithinShelterWindow]

example : ¬ claimOrAdoptionWithinShelterWindow True 8 := by
  simp [claimOrAdoptionWithinShelterWindow]
```

</details>

### [北京市单用途预付卡管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e)

2021年11月26日通过，2022年6月1日起施行。

> 第十六条　消费者自购买预付卡之日起七日内未兑付商品或者服务的，有权要求经营者退卡，经营者应当自消费者要求退卡之日起五日内一次性全额退回预收款；消费者因购买预付卡获得的赠品或者赠送的服务，应当退回或者支付合理的价款。

[第 16 条 · 退卡后的全额退款期限（节选建模） · 查看 Lean 形式化](北京市单用途预付卡管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第十六条。以已适用本条且消费者已要求退卡为前提。金额使用同一货币单位，
退款天数从退卡请求起算。赠品、赠送服务的处理不在本模型范围内。 -/
def coolingOffRefundComplies
    (elapsedDays advancePaid refunded : Nat) (inOnePayment : Prop) : Prop :=
  elapsedDays ≤ 5 ∧ refunded = advancePaid ∧ inOnePayment

theorem coolingOffRefundDeadline (elapsedDays advancePaid : Nat) :
    coolingOffRefundComplies elapsedDays advancePaid advancePaid True ↔ elapsedDays ≤ 5 := by
  simp [coolingOffRefundComplies]

example : coolingOffRefundComplies 5 100 100 True := by unfold coolingOffRefundComplies; decide
example : ¬ coolingOffRefundComplies 6 100 100 True := by unfold coolingOffRefundComplies; decide
example : ¬ coolingOffRefundComplies 5 100 99 True := by unfold coolingOffRefundComplies; decide
example : ¬ coolingOffRefundComplies 5 100 100 False := by unfold coolingOffRefundComplies; decide
```

</details>

> 第十七条　符合下列情形之一，消费者要求退款的，经营者应当按照约定期限一次性退回预收款余额；没有约定或者约定不明确的，应当自消费者提出退款要求之日起十五日内退回：
>
> （一）经营者未按照约定提供商品或者服务的；
>
> （二）双方协商一致的；
>
> （三）法律规定可以解除合同的其他情形。
>
> 余额不足以兑付单次最低消费项目的，依照本条前款规定处理。

[第 17 条 · 第一款、第二款（节选） · 查看 Lean 形式化](北京市单用途预付卡管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 请求退款与四项退款条件均由外部认定。none 表示没有约定期限或约定不明，
some 表示已经确定可适用的约定期限。结果表示一次性退回余额的期限。 -/
def balanceRefundDeadline (requested failedToProvide agreedToRefund
    otherGroundForTermination belowMinimumPurchase : Bool)
    (agreedDays : Option Nat) : Option Nat :=
  if requested &&
      (failedToProvide || agreedToRefund || otherGroundForTermination || belowMinimumPurchase)
  then some (agreedDays.getD 15)
  else none

theorem defaultRefundDeadline
    (failedToProvide agreedToRefund otherGroundForTermination belowMinimumPurchase : Bool) :
    balanceRefundDeadline true failedToProvide agreedToRefund otherGroundForTermination
      belowMinimumPurchase none = some 15 ↔
      (failedToProvide || agreedToRefund || otherGroundForTermination || belowMinimumPurchase) =
        true := by
  cases failedToProvide <;> cases agreedToRefund <;>
    cases otherGroundForTermination <;> cases belowMinimumPurchase <;> decide

example : balanceRefundDeadline true false false false true none = some 15 := by decide
example : balanceRefundDeadline true true false false false (some 20) = some 20 := by decide
example : balanceRefundDeadline true false false false false none = none := by decide
example : balanceRefundDeadline false true false false false none = none := by decide
```

</details>

> 第二十五条　消费者向有关行业主管部门或者执法部门投诉的，有关部门应当自收到投诉之日起七个工作日内予以处理，并将处理结果告知消费者。

[第 25 条 · 全文 · 查看 Lean 形式化](北京市单用途预付卡管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 收到消费者投诉后，工作日数由外部日历计算。工作日期限针对处理行为。 -/
def complaintHandlingComplies (elapsedWorkdays : Nat) (resultNotified : Prop) : Prop :=
  elapsedWorkdays ≤ 7 ∧ resultNotified

theorem complaintProcessingDeadline (elapsedWorkdays : Nat) :
    complaintHandlingComplies elapsedWorkdays True ↔ elapsedWorkdays ≤ 7 := by
  simp [complaintHandlingComplies]

example : complaintHandlingComplies 7 True := by unfold complaintHandlingComplies; decide
example : ¬ complaintHandlingComplies 8 True := by unfold complaintHandlingComplies; decide
example : ¬ complaintHandlingComplies 7 False := by unfold complaintHandlingComplies; decide
```

</details>

> 第二十八条　经营者违反本条例第十一条规定发行预付卡或者为消费者办理续卡的，责令立即停止发卡、续卡，处两万元以上十万元以下罚款；情节严重的，责令停业。

[第 28 条 · 罚款金额（节选建模） · 查看 Lean 形式化](北京市单用途预付卡管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以已认定违反第十一条规定发卡或续卡为前提，罚款金额以人民币元计。 -/
def article28FineInRange (yuan : Nat) : Prop :=
  20000 ≤ yuan ∧ yuan ≤ 100000

theorem article28FineOffset (yuan : Nat) :
    article28FineInRange yuan ↔ ∃ offset ≤ 80000, yuan = 20000 + offset := by
  unfold article28FineInRange
  constructor
  · intro ⟨lower, upper⟩
    exact ⟨yuan - 20000, by omega, by omega⟩
  · rintro ⟨offset, bound, rfl⟩
    omega

example : article28FineInRange 20000 := by unfold article28FineInRange; decide
example : article28FineInRange 100000 := by unfold article28FineInRange; decide
example : ¬ article28FineInRange 19999 := by unfold article28FineInRange; decide
example : ¬ article28FineInRange 100001 := by unfold article28FineInRange; decide
```

</details>

### [北京市古树名木保护管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf)

1998年6月5日通过，2019年7月26日修正。

> 第二条　本条例所称古树，是指树龄在百年以上的树木。凡树龄在三百年以上的树木为一级古树；其余的为二级古树。

[第 2 条 · 第一款（节选） · 查看 Lean 形式化](北京市古树名木保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅按第一款计算树龄分级，输入为以年计的树龄。 -/
def gradeByAge (age : Nat) : Option Nat :=
  if 300 ≤ age then some 1 else if 100 ≤ age then some 2 else none

theorem firstGrade_iff (age : Nat) : gradeByAge age = some 1 ↔ 300 ≤ age := by
  by_cases first : 300 ≤ age
  · simp [gradeByAge, first]
  · by_cases second : 100 ≤ age <;> simp [gradeByAge, first, second]

example : gradeByAge 99 = none := by decide
example : gradeByAge 100 = some 2 := by decide
example : gradeByAge 299 = some 2 := by decide
example : gradeByAge 300 = some 1 := by decide
```

</details>

> 第十条　古树名木管护费用由管护责任单位或者个人负担；抢救、复壮费用，管护责任单位或者个人负担确有困难的，由园林绿化部门给予补贴。

[第 10 条 · 全条 · 查看 Lean 形式化](北京市古树名木保护管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Expense where
  | routineCare
  | rescue
  | rehabilitation

def subsidyRequired (expense : Expense) (establishedHardship : Bool) : Bool :=
  match expense with
  | .routineCare => false
  | .rescue | .rehabilitation => establishedHardship

theorem routineCareNoSubsidy (hardship : Bool) :
    subsidyRequired .routineCare hardship = false := rfl

example : subsidyRequired .rescue true = true := rfl
example : subsidyRequired .rehabilitation false = false := rfl
```

</details>

> 第十五条　建设项目涉及古树名木的，在规划、设计和施工、安装中，应当采取避让保护措施。避让保护措施由建设单位报园林绿化部门批准，未经批准，不得施工。
> 　　因特殊情况确需迁移古树名木的，应当经市园林绿化部门审核，报市人民政府批准后，办理移植许可证，按照古树名木移植的有关规定组织施工。移植所需费用，由建设单位承担。

[第 15 条 · 全条 · 查看 Lean 形式化](北京市古树名木保护管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def constructionMayProceed (involvesProtectedTree avoidsAndProtects approved : Bool) : Bool :=
  !involvesProtectedTree || (avoidsAndProtects && approved)

def transplantMayProceed
    (exceptionalNecessity cityDepartmentReviewed cityGovernmentApproved
      permit compliesWithTransplantRules : Bool) : Bool :=
  exceptionalNecessity && cityDepartmentReviewed && cityGovernmentApproved &&
    permit && compliesWithTransplantRules

theorem transplantRequiresPermit (compliesWithTransplantRules : Bool) :
    transplantMayProceed true true true false compliesWithTransplantRules = false := rfl

example : constructionMayProceed true true false = false := rfl
example : constructionMayProceed true true true = true := rfl
example : transplantMayProceed true true true true true = true := rfl
example : transplantMayProceed true false true true true = false := rfl
```

</details>

> 第二十条　违反本条例第十二条第(六)项规定，砍伐古树名木的，由城市管理综合执法部门处以损失额3倍至5倍的罚款。

[第 20 条 · 全条 · 查看 Lean 形式化](北京市古树名木保护管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以同一最小货币单位表示已认定的损失额与拟处罚款金额。 -/
def fellingFineInRange (loss fine : Nat) : Prop :=
  3 * loss ≤ fine ∧ fine ≤ 5 * loss

instance (loss fine : Nat) : Decidable (fellingFineInRange loss fine) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem fellingFineEndpoints (loss : Nat) :
    fellingFineInRange loss (3 * loss) ∧ fellingFineInRange loss (5 * loss) := by
  unfold fellingFineInRange
  omega

example : fellingFineInRange 100 300 := by decide
example : fellingFineInRange 100 500 := by decide
example : ¬ fellingFineInRange 100 299 := by decide
example : ¬ fellingFineInRange 100 501 := by decide
```

</details>

### [北京市图书馆条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1)

2002年7月18日通过。

> 第十七条
> 新建、改建、扩建公共图书馆应当适应图书馆应用现代科学技术进行管理和服务的需要，并符合下列基本要求：
>
> （一）市公共图书馆的建筑面积应当达到20000平方米以上，阅览座位应当达到1200席以上；
>
> （二）区公共图书馆的建筑面积应当达到5000平方米以上，阅览座位应当达到500席以上，县公共图书馆的建筑面积应当达到3000平方米以上，阅览座位应当达到300席以上；
>
> （三）街道、乡镇公共图书馆（室）的建筑面积应当达到100平方米以上，阅览座位应当达到30席以上。
>
> 其他各类图书馆的布局、馆舍面积和阅览座位按照有关规定执行。

[第 17 条 · 第一款第一项至第三项的数值要求 · 查看 Lean 形式化](北京市图书馆条例.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive PublicLibraryLevel where
  | municipal | district | county | streetOrTownship

/-- 用于新建、改建、扩建公共图书馆。面积以平方米计。 -/
def constructionMinimums (level : PublicLibraryLevel) : Nat × Nat :=
  match level with
  | .municipal => (20000, 1200)
  | .district => (5000, 500)
  | .county => (3000, 300)
  | .streetOrTownship => (100, 30)

def meetsConstructionMinimums (level : PublicLibraryLevel) (area seats : Nat) : Prop :=
  let (minArea, minSeats) := constructionMinimums level
  minArea ≤ area ∧ minSeats ≤ seats

theorem districtConstructionMinimums (area seats : Nat) :
    meetsConstructionMinimums .district area seats ↔ 5000 ≤ area ∧ 500 ≤ seats := by
  rfl

example : meetsConstructionMinimums .district 5000 500 := by simp [meetsConstructionMinimums, constructionMinimums]
example : ¬ meetsConstructionMinimums .district 4999 500 := by simp [meetsConstructionMinimums, constructionMinimums]
example : ¬ meetsConstructionMinimums .district 5000 499 := by simp [meetsConstructionMinimums, constructionMinimums]
example : meetsConstructionMinimums .streetOrTownship 100 30 := by simp [meetsConstructionMinimums, constructionMinimums]
```

</details>

> 第二十一条
> 公共图书馆应当每天向读者开放，其中市公共图书馆每周的开放时间不少于70小时，区、县公共图书馆每周的开放时间不少于63小时。
>
> 少年儿童图书馆每周的开放时间不少于43小时。在国家法定节假日和学生寒暑假期间，每天开放时间不少于8小时。
>
> 其他各类图书馆的开放时间按照各自主管部门的规定执行。

[第 21 条 · 第一款、第二款 · 查看 Lean 形式化](北京市图书馆条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 对每个自然日，开放时长和节假日或学生寒暑假的认定由事实给出。 -/
def childrensLibraryHours (weeklyHours : Nat) (holidayOrSchoolBreak : Nat → Prop)
    (dailyHours : Nat → Nat) : Prop :=
  43 ≤ weeklyHours ∧ ∀ day, holidayOrSchoolBreak day → 8 ≤ dailyHours day

def publicLibraryHours (level : PublicLibraryLevel) (weeklyHours : Nat)
    (openEveryDay : Prop) : Prop :=
  openEveryDay ∧
    match level with
    | .municipal => 70 ≤ weeklyHours
    | .district | .county => 63 ≤ weeklyHours
    | .streetOrTownship => True

theorem childrensLibraryShortHolidayFails (weeklyHours day : Nat)
    (holidayOrSchoolBreak : Nat → Prop) (dailyHours : Nat → Nat)
    (holiday : holidayOrSchoolBreak day) (shortHours : dailyHours day < 8) :
    ¬ childrensLibraryHours weeklyHours holidayOrSchoolBreak dailyHours :=
  fun compliant => Nat.not_le_of_lt shortHours (compliant.2 day holiday)

example : childrensLibraryHours 43 (fun _ => True) (fun _ => 8) := by
  simp [childrensLibraryHours]

example : ¬ childrensLibraryHours 43 (fun _ => True) (fun _ => 7) := by
  exact childrensLibraryShortHolidayFails 43 0 _ _ trivial (by decide)

example : publicLibraryHours .county 63 True := by simp [publicLibraryHours]
example : ¬ publicLibraryHours .municipal 69 True := by simp [publicLibraryHours]
example : ¬ publicLibraryHours .municipal 70 False := by simp [publicLibraryHours]
```

</details>

> 第二十二条
> 公共图书馆应当将本馆的服务对象、服务范围、开放时间等服务事项进行公示。因故变更开放时间或者闭馆的，至少应当提前3日进行公示。

[第 22 条 · 全文 · 查看 Lean 形式化](北京市图书馆条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 公示日和变更或闭馆日采用同一连续的日期编号。 -/
def publicNoticeCompliant (servicesPublished hoursChanged closed : Prop)
    (eventNoticeDay : Option Nat) (eventDay : Nat) : Prop :=
  servicesPublished ∧ ((hoursChanged ∨ closed) →
    ∃ noticeDay, eventNoticeDay = some noticeDay ∧ noticeDay + 3 ≤ eventDay)

theorem closureRequiresThreeDaysNotice (servicesPublished : Prop) (noticeDay eventDay : Nat) :
    publicNoticeCompliant servicesPublished False True (some noticeDay) eventDay ↔
      servicesPublished ∧ noticeDay + 3 ≤ eventDay := by
  simp [publicNoticeCompliant]

example : publicNoticeCompliant True False True (some 7) 10 := by simp [publicNoticeCompliant]
example : ¬ publicNoticeCompliant True True False (some 8) 10 := by simp [publicNoticeCompliant]
example : ¬ publicNoticeCompliant True False True none 10 := by simp [publicNoticeCompliant]
example : publicNoticeCompliant True False False none 10 := by simp [publicNoticeCompliant]
```

</details>

> 第三十条 读者在图书馆应当履行下列义务：
>
> （一）爱护馆藏文献信息资料和公共设施；
>
> （二）按照规定日期归还所借馆藏文献信息资料，超过规定日期的，应当按照规定交纳滞还费；
>
> （三）遵守图书馆有关维护公共秩序的规章制度。

[第 30 条 · 第二项 · 查看 Lean 形式化](北京市图书馆条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 到期日和实际归还日采用同一连续的日期编号。 -/
def lateFeeDueOnReturn (dueDay returnDay : Nat) : Prop :=
  dueDay < returnDay

theorem noLateFeeForTimelyReturn (dueDay returnDay : Nat) :
    ¬ lateFeeDueOnReturn dueDay returnDay ↔ returnDay ≤ dueDay := by
  exact Nat.not_lt

example : lateFeeDueOnReturn 10 11 := by simp [lateFeeDueOnReturn]
example : ¬ lateFeeDueOnReturn 10 10 := by simp [lateFeeDueOnReturn]
example : ¬ lateFeeDueOnReturn 10 9 := by simp [lateFeeDueOnReturn]
```

</details>

> 第四十条
> 首都图书馆是本市出版物版本的收藏单位。出版单位应当在公开出版物发行后2个月内，向首都图书馆送缴两套出版物。
>
> 首都图书馆应当在接到出版物之后进行公开展陈，展陈时间不得少于2个月。

[第 40 条 · 全文的送缴与展陈要求 · 查看 Lean 形式化](北京市图书馆条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 各日期以同一连续编号表示。送缴截止日为发行后两个月的截止日。 -/
def publicationDepositCompliant (issueDay depositDueDay depositDay copies : Nat) : Prop :=
  issueDay ≤ depositDay ∧ depositDay ≤ depositDueDay ∧ 2 ≤ copies

/-- 最早结束日为开始公开展陈后达到两个月的日期。 -/
def publicationDisplayCompliant (publicDisplay : Prop)
    (receiptDay startDay earliestEndDay endDay : Nat) : Prop :=
  publicDisplay ∧ receiptDay ≤ startDay ∧ earliestEndDay ≤ endDay

theorem exactDeadlinesSatisfyDepositAndDisplay
    (issueDay depositDueDay receiptDay startDay earliestEndDay : Nat)
    (issueBeforeDue : issueDay ≤ depositDueDay) (receivedBeforeStart : receiptDay ≤ startDay) :
    publicationDepositCompliant issueDay depositDueDay depositDueDay 2 ∧
      publicationDisplayCompliant True receiptDay startDay earliestEndDay earliestEndDay :=
  ⟨⟨issueBeforeDue, Nat.le_refl _, Nat.le_refl _⟩,
    ⟨trivial, receivedBeforeStart, Nat.le_refl _⟩⟩

example : publicationDepositCompliant 10 71 71 2 := by simp [publicationDepositCompliant]
example : ¬ publicationDepositCompliant 10 71 72 2 := by simp [publicationDepositCompliant]
example : ¬ publicationDepositCompliant 10 71 71 1 := by simp [publicationDepositCompliant]
example : publicationDisplayCompliant True 72 73 134 134 := by simp [publicationDisplayCompliant]
example : ¬ publicationDisplayCompliant True 72 73 134 133 := by simp [publicationDisplayCompliant]
```

</details>

### [北京市志愿服务促进条例](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88)

2007年9月14日通过，2020年12月25日修订，2021年3月1日起施行。

> 第十八条　开展志愿服务活动，志愿者、志愿服务组织、志愿服务对象之间应当通过当面协商、电子数据交换等方式达成协议，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等，明确当事人的权利和义务。有下列情形之一的，应当签订书面协议：
>
> （一）志愿服务活动对人身安全、身心健康有较高风险的；
>
> （二）志愿服务期限在一个月以上的；
>
> （三）为大型社会活动提供志愿服务的；
>
> （四）组织志愿者在本市行政区域外开展志愿服务活动的；
>
> （五）境外人员在本市行政区域内参加志愿服务组织开展的志愿服务活动的；
>
> （六）任何一方要求签订书面协议的；
>
> （七）法律、法规规定的其他情形。

[第 18 条 · 全条，书面协议触发条件 · 查看 Lean 形式化](北京市志愿服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 日期使用可按先后顺序比较的自然数编号。满一个月的日期由实际起算日和适用的期间计算规则提供。 -/
structure AgreementFacts where
  higherRisk : Bool
  serviceEndDay : Nat
  oneMonthDay : Nat
  largeSocialEvent : Bool
  organizedOutsideBeijing : Bool
  overseasParticipantInLocalOrganizedService : Bool
  partyRequestsWriting : Bool
  otherLegalGround : Bool

def requiresWrittenAgreement (facts : AgreementFacts) : Prop :=
  facts.higherRisk = true ∨ facts.oneMonthDay ≤ facts.serviceEndDay ∨
  facts.largeSocialEvent = true ∨ facts.organizedOutsideBeijing = true ∨
  facts.overseasParticipantInLocalOrganizedService = true ∨
  facts.partyRequestsWriting = true ∨ facts.otherLegalGround = true

theorem writtenAgreementMonthThreshold (endDay monthDay : Nat) :
    requiresWrittenAgreement ⟨false, endDay, monthDay, false, false, false, false, false⟩ ↔
      monthDay ≤ endDay := by
  simp [requiresWrittenAgreement]

example : requiresWrittenAgreement ⟨false, 131, 131, false, false, false, false, false⟩ := by
  unfold requiresWrittenAgreement
  decide

example : ¬ requiresWrittenAgreement ⟨false, 130, 131, false, false, false, false, false⟩ := by
  unfold requiresWrittenAgreement
  decide

example : requiresWrittenAgreement ⟨false, 130, 131, false, false, false, true, false⟩ := by
  unfold requiresWrittenAgreement
  decide
```

</details>

> 第十九条　志愿服务组织安排志愿者参与志愿服务活动，应当向志愿者普及志愿服务通用知识，明确志愿者岗位职责和服务规范；志愿服务活动需要专门知识、技能的，应当对志愿者开展相关培训。
>
> 志愿服务组织应当维护志愿者的合法权益，为志愿者参与志愿服务活动提供必要的安全、卫生等条件；根据志愿服务活动的需要，可以提供交通、食宿、通讯等保障；确需安排志愿者参与可能发生人身危险的志愿服务活动的，应当就可能发生的人身危险和相应的防范措施向志愿者作出必要的告知和说明，并事先为志愿者购买相应的人身意外伤害保险。

[第 19 条 · 全文，第二款危险活动义务 · 查看 Lean 形式化](北京市志愿服务促进条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 输入表示已依法认定的危险活动安排、必要告知说明和事先投保情况。 -/
def dangerSafeguardsMet (necessaryDangerousAssignment noticeAndExplanation
    priorAccidentInsurance : Bool) : Prop :=
  necessaryDangerousAssignment = true →
    noticeAndExplanation = true ∧ priorAccidentInsurance = true

theorem dangerousAssignmentNeedsNoticeAndInsurance (noticed insured : Bool) :
    dangerSafeguardsMet true noticed insured ↔ noticed = true ∧ insured = true := by
  simp [dangerSafeguardsMet]

example : dangerSafeguardsMet true true true := by
  unfold dangerSafeguardsMet
  decide

example : ¬ dangerSafeguardsMet true true false := by
  unfold dangerSafeguardsMet
  decide

example : ¬ dangerSafeguardsMet true false true := by
  unfold dangerSafeguardsMet
  decide

example : dangerSafeguardsMet false false false := by
  unfold dangerSafeguardsMet
  decide
```

</details>

> 第四十一条　本市为通过"志愿北京"信息平台注册并开展志愿服务活动的志愿者购买人身意外伤害保险。

[第 41 条 · 第一款（节选） · 查看 Lean 形式化](北京市志愿服务促进条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def qualifiesForMunicipalInsurance (registeredOnPlatform hasVolunteered : Bool) : Bool :=
  registeredOnPlatform && hasVolunteered

theorem municipalInsuranceRequiresServiceAndRegistration (registered volunteered : Bool) :
    qualifiesForMunicipalInsurance registered volunteered = true ↔
      registered = true ∧ volunteered = true := by
  cases registered <;> cases volunteered <;> decide

example : qualifiesForMunicipalInsurance true true = true := by decide
example : qualifiesForMunicipalInsurance true false = false := by decide
example : qualifiesForMunicipalInsurance false true = false := by decide
```

</details>

> 第四十九条　志愿服务组织伪造志愿服务记录、出具虚假记录证明的，由民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。

[第 49 条 · 全条 · 查看 Lean 形式化](北京市志愿服务促进条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive RecordViolationStage where
  | noViolation
  | warningAndCorrectionOrder
  | stopActivityAndMayNotify
  deriving DecidableEq

/-- 结果表示当前触发的处置阶段。逾期未改正以前阶段已责令限期改正为前提。 -/
def recordViolationStage (forgedRecord issuedFalseProof overdueUncorrected : Bool) :
    RecordViolationStage :=
  if forgedRecord || issuedFalseProof then
    if overdueUncorrected then .stopActivityAndMayNotify else .warningAndCorrectionOrder
  else
    .noViolation

theorem overdueViolationEscalation (forged issuedFalse overdue : Bool)
    (violation : (forged || issuedFalse) = true) :
    recordViolationStage forged issuedFalse overdue = .stopActivityAndMayNotify ↔
      overdue = true := by
  cases overdue <;> simp [recordViolationStage, violation]

example : recordViolationStage true false true = .stopActivityAndMayNotify := by decide
example : recordViolationStage false true false = .warningAndCorrectionOrder := by decide
example : recordViolationStage false false true = .noViolation := by decide
```

</details>

### [北京市控制吸烟条例](https://www.beijing.gov.cn/zhengce/dfxfg/202111/t20211103_2528426.html)

2014年11月28日通过，2021年9月24日修正。

> 第十四条　个人应当遵守法律法规的规定，不得在禁止吸烟场所和排队等候队伍中吸烟；在非禁止吸烟场所吸烟的，应当合理避让不吸烟者，不乱弹烟灰，不乱扔烟头。

[第 14 条 · 前半句 · 查看 Lean 形式化](北京市控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第十四条。地点和是否在排队等候队伍中是独立事实。只判断吸烟禁令。 -/
def smokingProhibited (bannedPlace inQueue : Prop) : Prop :=
  bannedPlace ∨ inQueue

theorem queueOutsideBan (bannedPlace inQueue : Prop) (h : ¬ bannedPlace) :
    smokingProhibited bannedPlace inQueue ↔ inQueue := by
  simp [smokingProhibited, h]

example : smokingProhibited False True := Or.inr trivial
```

</details>

> 第二十五条　个人违反本条例第十四条规定，在幼儿园、中小学校、少年宫、儿童福利机构等以未成年人为主要活动人群的场所吸烟的，由市或者区卫生健康部门责令改正，给予警告，可以并处二百元以上五百元以下罚款；在其他禁止吸烟场所或者排队等候队伍中吸烟的，由市或者区卫生健康部门责令改正，可以处五十元罚款，拒不改正的，处二百元罚款。
> 个人违反本条例第十四条规定，乱扔烟头的，由城市管理综合执法部门按照市容环境管理的相关法规予以处罚。

[第 25 条 · 第一款 · 查看 Lean 形式化](北京市控制吸烟条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条第一款。假设个人已违反第十四条，地点类型与拒不改正由外部认定。
仅比较条文明确列出的正数金额，单位为元，“以上”和“以下”按含本数处理。
比较的是两处列举的金额集合。可处罚款时也可能不罚，不将未罚记成零元罚款。
未模拟责令改正、警告、裁量、从轻或减免。两个场景独立比较，不合并处罚。 -/
def youthVenueFine (yuan : Nat) : Prop :=
  200 ≤ yuan ∧ yuan ≤ 500

def otherFine (refused : Bool) (yuan : Nat) : Prop :=
  if refused then yuan = 200 else yuan = 50

theorem commonFine (yuan : Nat) :
    (youthVenueFine yuan ∧ ∃ refused, otherFine refused yuan) ↔ yuan = 200 := by
  constructor
  · rintro ⟨⟨lo, _⟩, refused, h⟩
    cases refused <;> simp [otherFine] at h <;> omega
  · rintro rfl
    exact ⟨by unfold youthVenueFine; omega, true, rfl⟩

example : youthVenueFine 500 ∧ ¬ otherFine true 500 := by
  simp [youthVenueFine, otherFine]
```

</details>

### [北京市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c)

2018年3月30日通过，2021年9月24日第一次修正，2024年3月29日第二次修正。

> 第十二条　既有居住小区内配建的停车设施不能满足业主停车需求的，按照物业管理相关法律法规并经业主同意，可以统筹利用业主共有场地设置临时停车设施。

[第 12 条 · 全文 · 查看 Lean 形式化](北京市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 适用于既有居住小区内拟利用场地设置临时停车设施的情形。 -/
def temporaryParkingAllowed (insufficient complies sharedSite consent : Prop) : Prop :=
  insufficient ∧ complies ∧ sharedSite ∧ consent

theorem temporaryParkingIffOwnerConsent {insufficient complies sharedSite consent : Prop}
    (shortage : insufficient) (lawful : complies) (shared : sharedSite) :
    temporaryParkingAllowed insufficient complies sharedSite consent ↔ consent := by
  simp [temporaryParkingAllowed, shortage, lawful, shared]

example : temporaryParkingAllowed True True True True := by
  simp [temporaryParkingAllowed]

example : ¬ temporaryParkingAllowed True True True False := by
  simp [temporaryParkingAllowed]

example : ¬ temporaryParkingAllowed False True True True := by
  simp [temporaryParkingAllowed]
```

</details>

> 第二十二条　停车设施设置后十日内，设置单位应当将停车泊位情况报送区停车管理部门。

[第 22 条 · 第一款（节选） · 查看 Lean 形式化](北京市机动车停车条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 输入为停车设施设置后按规定起算的法定日次，第一日记作 1。 -/
def spaceReportWithinDeadline (day : Nat) : Prop :=
  1 ≤ day ∧ day ≤ 10

theorem tenthDayIsLastReportingDay :
    spaceReportWithinDeadline 10 ∧ ∀ day, 10 < day → ¬ spaceReportWithinDeadline day := by
  constructor
  · unfold spaceReportWithinDeadline
    decide
  · intro day late within
    exact (Nat.not_lt_of_ge within.2) late

example : spaceReportWithinDeadline 1 := by
  unfold spaceReportWithinDeadline
  decide

example : ¬ spaceReportWithinDeadline 11 := by
  unfold spaceReportWithinDeadline
  decide
```

</details>

> 第三十二条　停车设施经营单位应当遵守下列规定：
>
> （一）在显著位置明示停车设施名称、范围、编号、服务项目、收费标准、车位数量及监督电话；
>
> （二）按照明示的标准收费，并出具专用票据；
>
> （三）实行计时收费的停车设施，满一个计时单位后方可收取停车费，不足一个计时单位的不收取费用。
>
> 中心城区范围内的经营性停车设施，应当二十四小时开放。违反规定的，由城市管理综合执法部门责令限期改正，并处五千元以上一万元以下罚款。
>
> 违反第一款规定的，依照价格、税务相关法律法规进行处罚。

[第 32 条 · 第一款第三项 · 查看 Lean 形式化](北京市机动车停车条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 停放时长和单个计时单位用同一时间刻度表示，计时单位应为正。 -/
def meetsTimedChargeThreshold (duration unitLength : Nat) : Prop :=
  0 < unitLength ∧ unitLength ≤ duration

theorem chargeThresholdAtFirstUnit (unitLength : Nat) (positive : 0 < unitLength) :
    meetsTimedChargeThreshold unitLength unitLength ∧
      ¬ meetsTimedChargeThreshold (unitLength - 1) unitLength := by
  unfold meetsTimedChargeThreshold
  omega

example : meetsTimedChargeThreshold 15 15 := by
  unfold meetsTimedChargeThreshold
  decide

example : ¬ meetsTimedChargeThreshold 14 15 := by
  unfold meetsTimedChargeThreshold
  decide
```

</details>

> 第三十三条　任何单位和个人不得违反规划将停车设施改作他用。
>
> 向社会开放的公共停车设施确需停止经营的，停车设施经营单位应当将处理方案提前报告区停车管理部门；决定停止经营的，停车设施经营单位应当提前三十日向社会公告。临时停车设施停止使用的，停车设施经营单位应当在停止使用前三十日向社会公告，并到有关部门办理相关手续。
>
> 确需改变停车设施用途的，应当依法报原审批部门办理规划变更手续，但为实现原规划用途，将临时停车设施停止使用的情况除外。
>
> 违反第一款规定，改变停车设施用途的，由城市管理综合执法部门责令限期改正、恢复原状，并处每个泊位一万元罚款。

[第 33 条 · 第三款 · 查看 Lean 形式化](北京市机动车停车条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- temporaryClosure 表示将临时停车设施停止使用。 -/
def planningChangeRequired (necessary temporaryClosure originalPurpose : Prop) : Prop :=
  necessary ∧ ¬ (temporaryClosure ∧ originalPurpose)

theorem planningChangeExceptionDependsOnOriginalPurpose {necessary temporaryClosure originalPurpose : Prop}
    (need : necessary) (closure : temporaryClosure) :
    planningChangeRequired necessary temporaryClosure originalPurpose ↔ ¬ originalPurpose := by
  simp [planningChangeRequired, need, closure]

example : planningChangeRequired True True False := by
  simp [planningChangeRequired]

example : ¬ planningChangeRequired True True True := by
  simp [planningChangeRequired]

example : planningChangeRequired True False True := by
  simp [planningChangeRequired]
```

</details>

> 第四十条　停车人应当在停车泊位或者区域内按照规定的时段停放车辆，不得妨碍其他车辆、行人通行。违反规定的，由公安机关交通管理部门依照道路交通安全法律、法规进行处理。
>
> 机动车违法停放，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，公安机关交通管理部门可以依法作出拖移决定。具体拖移行为可由公安机关交通管理部门或者其委托的相关拖车单位实施。

[第 40 条 · 第二款 · 查看 Lean 形式化](北京市机动车停车条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅判断本款列明的拖移条件，拒绝立即驶离以驾驶人在现场为前提。 -/
def meetsTowingConditions (illegallyParked obstructsTraffic driverPresent refusesToLeave : Prop) :
    Prop :=
  illegallyParked ∧ obstructsTraffic ∧
    (¬ driverPresent ∨ (driverPresent ∧ refusesToLeave))

theorem towingWhenDriverPresent {illegallyParked obstructsTraffic driverPresent refusesToLeave : Prop}
    (illegal : illegallyParked) (obstruction : obstructsTraffic) (present : driverPresent) :
    meetsTowingConditions illegallyParked obstructsTraffic driverPresent refusesToLeave ↔
      refusesToLeave := by
  simp [meetsTowingConditions, illegal, obstruction, present]

example : meetsTowingConditions True True False False := by
  simp [meetsTowingConditions]

example : ¬ meetsTowingConditions True True True False := by
  simp [meetsTowingConditions]

example : ¬ meetsTowingConditions True False False False := by
  simp [meetsTowingConditions]
```

</details>

### [北京市规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c2db92a98)

1996年9月3日通过，2007年3月30日修正。

> 第二条
> 市人民政府制定的规章，对违反行政管理秩序的行为需要设定罚款的，设定罚款的限额为3万元。但对涉及公共安全、生态环境保护、有限自然资源开发利用以及关系人身健康、生命财产安全方面的违反行政管理秩序的行为，可以设定不超过10万元的罚款。

[第 2 条 · 全文 · 查看 Lean 形式化](北京市规章设定罚款限额规定.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 是否属于本条列举的特殊事项由外部认定，拟设定的最高金额用元计。 -/
def withinCap (special : Bool) (yuan : Nat) : Prop :=
  yuan ≤ if special then 100000 else 30000

theorem specialOnly (yuan : Nat) :
    (withinCap true yuan ∧ ¬ withinCap false yuan) ↔ 30000 < yuan ∧ yuan ≤ 100000 := by
  simp [withinCap, and_comm]

example : withinCap false 30000 := by simp [withinCap]
example : ¬ withinCap false 30001 := by simp [withinCap]
example : withinCap true 100000 := by simp [withinCap]
example : ¬ withinCap true 100001 := by simp [withinCap]
```

</details>

> 第三条
> 市人民政府制定规章时，可以在前条规定的罚款限额内，根据过罚相当的原则，对公民、法人或者其他组织违反行政管理秩序的行为设定不同幅度的罚款。

[第 3 条 · 全文 · 查看 Lean 形式化](北京市规章设定罚款限额规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 两个拟定幅度均合法有序。这里只核对过罚相当原则和第二条的金额上限。 -/
def proposedRanges (proportionate : Prop) (special : Bool) (a b : Nat) : Prop :=
  proportionate ∧ withinCap special a ∧ withinCap special b

theorem largerMaximum (special : Bool) (a b : Nat) :
    proposedRanges True special a b ↔ withinCap special (max a b) := by
  simp [proposedRanges, withinCap]
  omega

example : proposedRanges True false 12000 30000 := by simp [proposedRanges, withinCap]
example : ¬ proposedRanges False true 500 700 := by simp [proposedRanges]
example : ¬ proposedRanges True false 30001 20000 := by simp [proposedRanges, withinCap]
```

</details>

> 第四条
> 法律、法规已经设定了罚款，规章需要在其范围内作具体规定的，不适用本规定。

[第 4 条 · 全文 · 查看 Lean 形式化](北京市规章设定罚款限额规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- none 只表示第四条排除适用，不表示不受其他限制。 -/
def capCheck (alreadySet specifiesWithin special : Bool) (yuan : Nat) : Option Bool :=
  if alreadySet && specifiesWithin then none
  else some (decide (yuan ≤ if special then 100000 else 30000))

theorem noLocalCapIff (alreadySet specifiesWithin special : Bool) (yuan : Nat) :
    capCheck alreadySet specifiesWithin special yuan = none ↔
      alreadySet = true ∧ specifiesWithin = true := by
  cases alreadySet <;> cases specifiesWithin <;> simp [capCheck]

example : capCheck true true false 60000 = none := by decide
example : capCheck false false false 60000 = some false := by decide
example : capCheck false false true 60000 = some true := by decide
```

</details>

### [北京市非机动车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2)

2018年9月28日通过，2025年11月28日修订。

> 第十一条　电动自行车电池超过生产日期五年的，应当进行安全性评估；未通过安全性评估的，应当停止使用。

[第 11 条 · 第一款（节选） · 查看 Lean 形式化](北京市非机动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 比较日与电池生产日期的第五个周年日。 -/
def assessmentRequired (relativeToFifthAnniversary : Ordering) : Prop :=
  relativeToFifthAnniversary = .gt

/-- 输入表示已有安全性评估认定电池未通过。 -/
def batteryUseMustStop (failedAssessment : Prop) : Prop :=
  failedAssessment

theorem failedAssessmentAtFiveYears (failedAssessment : Prop) (failed : failedAssessment) :
    ¬ assessmentRequired .eq ∧ batteryUseMustStop failedAssessment := by
  simp [assessmentRequired, batteryUseMustStop, failed]

example : assessmentRequired .gt := rfl

example : ¬ assessmentRequired .lt ∧ ¬ batteryUseMustStop False := by
  simp [assessmentRequired, batteryUseMustStop]
```

</details>

> 第十五条　申请非机动车注册登记的，应当自购车之日起十五日内到公安机关交通管理部门申请登记，现场交验车辆，并提交所有人身份证明、车辆合格证以及购车凭证等车辆来历证明。申请人为单位的，还应当说明车辆用途。

[第 15 条 · 第一款（节选） · 查看 Lean 形式化](北京市非机动车管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 输入为按购车日起算的法定日次，第一日记作 1。 -/
def registrationWithinDeadline (day : Nat) : Prop :=
  1 ≤ day ∧ day ≤ 15

theorem registrationDays (day : Nat) :
    registrationWithinDeadline day ↔ ∃ offset < 15, day = offset + 1 := by
  unfold registrationWithinDeadline
  constructor
  · intro bounds
    exact ⟨day - 1, by omega, by omega⟩
  · rintro ⟨offset, beforeDeadline, rfl⟩
    omega

example : registrationWithinDeadline 15 := by
  unfold registrationWithinDeadline
  decide

example : ¬ registrationWithinDeadline 16 := by
  unfold registrationWithinDeadline
  decide
```

</details>

> 第十六条　已注册登记的非机动车，所有人信息等登记事项发生改变或者所有权转让的，应当按照规定在三十日内向公安机关交通管理部门申请变更或者转让登记。

[第 16 条 · 第一款（节选） · 查看 Lean 形式化](北京市非机动车管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第一款规定的申请义务，事实以是否已经发生为准。 -/
def changeOrTransferApplicationRequired (registered detailsChanged transferred : Prop) : Prop :=
  registered ∧ (detailsChanged ∨ transferred)

/-- 输入为相应事项发生后按规定起算的法定日次。 -/
def changeOrTransferWithinDeadline (day : Nat) : Prop :=
  1 ≤ day ∧ day ≤ 30

theorem transferOnLastDay (registered transferred : Prop)
    (registration : registered) (transfer : transferred) :
    changeOrTransferApplicationRequired registered False transferred ∧
      changeOrTransferWithinDeadline 30 := by
  refine ⟨⟨registration, Or.inr transfer⟩, ?_⟩
  unfold changeOrTransferWithinDeadline
  decide

example : changeOrTransferApplicationRequired True True False := by
  exact ⟨trivial, Or.inl trivial⟩

example : ¬ changeOrTransferApplicationRequired False False True ∧
    ¬ changeOrTransferWithinDeadline 31 := by
  simp [changeOrTransferApplicationRequired, changeOrTransferWithinDeadline]
```

</details>

> 第二十四条　驾驶电动自行车、残疾人机动轮椅车上道路行驶，除遵守本条例第二十二条、第二十三条的规定外，还应当遵守下列规定：
>
> （一）驾驶人年满十六周岁；
>
> （二）保持车辆的制动、鸣号、夜间反光装置等安全设备性能正常；
>
> （三）成年人驾驶电动自行车的，可以在驾驶人座位后部的固定座椅内载一名十六周岁以下的未成年人；
>
> （四）驾驶、乘坐电动自行车应当规范佩戴符合国家标准并经过强制性产品认证的乘员头盔。

[第 24 条 · 第一项、第三项 · 查看 Lean 形式化](北京市非机动车管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第一项按驾驶人已满的周岁数计。 -/
def driverAgeMet (age : Nat) : Prop := 16 ≤ age

/-- 限电动自行车第三项所列的单人载乘情形。乘客是否属于条文规定的
“十六周岁以下的未成年人”作为外部输入，避免把年龄界限的解释写进模型。
rearFixedSeat 表示座椅固定在驾驶人座位后部。 -/
def singlePassengerAllowed (adultDriver rearFixedSeat qualifyingMinor : Prop)
    (passengers : Nat) : Prop :=
  adultDriver ∧ rearFixedSeat ∧ qualifyingMinor ∧ passengers = 1

theorem passengerConditions (adultDriver rearFixedSeat qualifyingMinor : Prop)
    (passengers : Nat) (h : rearFixedSeat) (q : qualifyingMinor) :
    singlePassengerAllowed adultDriver rearFixedSeat qualifyingMinor passengers ↔
      adultDriver ∧ passengers = 1 := by
  simp [singlePassengerAllowed, h, q]

example : driverAgeMet 16 ∧ ¬ driverAgeMet 15 := by simp [driverAgeMet]
example : singlePassengerAllowed True True True 1 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed True True True 2 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed True False True 1 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed False True True 1 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed True True False 1 := by simp [singlePassengerAllowed]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中关村国家自主创新示范区条例](原文/中关村国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyODBjYTg3ODRkMjI%3D) | 68 | [2](中关村国家自主创新示范区条例.lean#L11) · [3](中关村国家自主创新示范区条例.lean#L32) |
| [关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定](原文/关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.md) | [法源](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyN2Q4MDI4ZDE2ZmM%3D) | 7 | [2](关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.lean#L10) |
| [北京中轴线世界文化遗产保护条例](原文/北京中轴线世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b) | 33 | [5](北京中轴线世界文化遗产保护条例.lean#L12) · [8](北京中轴线世界文化遗产保护条例.lean#L39) |
| [北京市专业技术人员继续教育规定](原文/北京市专业技术人员继续教育规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77) | 19 | [2](北京市专业技术人员继续教育规定.lean#L11) · [6](北京市专业技术人员继续教育规定.lean#L34) · [10](北京市专业技术人员继续教育规定.lean#L53) · [16](北京市专业技术人员继续教育规定.lean#L70) |
| [北京市住房租赁条例](原文/北京市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa) | 75 | [15](北京市住房租赁条例.lean#L11) · [17](北京市住房租赁条例.lean#L44) · [36](北京市住房租赁条例.lean#L61) · [46](北京市住房租赁条例.lean#L86) · [52](北京市住房租赁条例.lean#L102) |
| [北京市公园条例](原文/北京市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef) | 61 | [19](北京市公园条例.lean#L11) · [20](北京市公园条例.lean#L37) · [24](北京市公园条例.lean#L67) · [43](北京市公园条例.lean#L92) |
| [北京市养犬管理规定](原文/北京市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1) | 35 | [9](北京市养犬管理规定.lean#L10) · [11](北京市养犬管理规定.lean#L27) · [15](北京市养犬管理规定.lean#L58) · [16](北京市养犬管理规定.lean#L76) · [33](北京市养犬管理规定.lean#L96) |
| [北京市单用途预付卡管理条例](原文/北京市单用途预付卡管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e) | 35 | [16](北京市单用途预付卡管理条例.lean#L11) · [17](北京市单用途预付卡管理条例.lean#L30) · [25](北京市单用途预付卡管理条例.lean#L66) · [28](北京市单用途预付卡管理条例.lean#L82) |
| [北京市古树名木保护管理条例](原文/北京市古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf) | 26 | [2](北京市古树名木保护管理条例.lean#L11) · [10](北京市古树名木保护管理条例.lean#L29) · [15](北京市古树名木保护管理条例.lean#L49) · [20](北京市古树名木保护管理条例.lean#L71) |
| [北京市图书馆条例](原文/北京市图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1) | 45 | [17](北京市图书馆条例.lean#L10) · [21](北京市图书馆条例.lean#L47) · [22](北京市图书馆条例.lean#L85) · [30](北京市图书馆条例.lean#L107) · [40](北京市图书馆条例.lean#L128) |
| [北京市志愿服务促进条例](原文/北京市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88) | 50 | [18](北京市志愿服务促进条例.lean#L11) · [19](北京市志愿服务促进条例.lean#L63) · [41](北京市志愿服务促进条例.lean#L95) · [49](北京市志愿服务促进条例.lean#L111) |
| [北京市控制吸烟条例](原文/北京市控制吸烟条例.md) | [法源](https://www.beijing.gov.cn/zhengce/dfxfg/202111/t20211103_2528426.html) | 30 | [14](北京市控制吸烟条例.lean#L11) · [25](北京市控制吸烟条例.lean#L25) |
| [北京市机动车停车条例](原文/北京市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c) | 43 | [12](北京市机动车停车条例.lean#L11) · [22](北京市机动车停车条例.lean#L33) · [32](北京市机动车停车条例.lean#L57) · [33](北京市机动车停车条例.lean#L89) · [40](北京市机动车停车条例.lean#L117) |
| [北京市规章设定罚款限额规定](原文/北京市规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c2db92a98) | 5 | [2](北京市规章设定罚款限额规定.lean#L10) · [3](北京市规章设定罚款限额规定.lean#L28) · [4](北京市规章设定罚款限额规定.lean#L46) |
| [北京市非机动车管理条例](原文/北京市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2) | 55 | [11](北京市非机动车管理条例.lean#L11) · [15](北京市非机动车管理条例.lean#L32) · [16](北京市非机动车管理条例.lean#L57) · [24](北京市非机动车管理条例.lean#L84) |
| [中国（北京）自由贸易试验区条例](原文/中国（北京）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501801b5c531c1120) | 待核 | — |
| [关于议案的若干暂行规定](原文/关于议案的若干暂行规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287672d4345e) | 待核 | — |
| [北京历史文化名城保护条例](原文/北京历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1) | 77 | — |
| [北京国际商事仲裁中心建设条例](原文/北京国际商事仲裁中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782) | 34 | — |
| [北京国际科技创新中心建设条例](原文/北京国际科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb) | 76 | — |
| [北京城市副中心条例](原文/北京城市副中心条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de) | 65 | — |
| [北京市专利保护和促进条例](原文/北京市专利保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e) | 51 | — |
| [北京市中医药条例](原文/北京市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b) | 59 | — |
| [北京市中小学生人身伤害事故预防与处理条例](原文/北京市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25) | 32 | — |
| [北京市乡、民族乡、镇人民代表大会工作条例](原文/北京市乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af) | 53 | — |
| [北京市乡村振兴促进条例](原文/北京市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422) | 62 | — |
| [北京市人口与计划生育条例](原文/北京市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523) | 42 | — |
| [北京市人大常委会组成人员守则](原文/北京市人大常委会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8) | 14 | — |
| [北京市人民代表大会代表建议、批评和意见办理条例](原文/北京市人民代表大会代表建议、批评和意见办理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1) | 37 | — |
| [北京市人民代表大会代表视察办法](原文/北京市人民代表大会代表视察办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30) | 17 | — |
| [北京市人民代表大会常务委员会任免国家机关工作人员条例](原文/北京市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7) | 30 | — |
| [北京市人民代表大会常务委员会关于北京市应税大气污染物和水污染物环境保护税适用税额的决定](原文/北京市人民代表大会常务委员会关于北京市应税大气污染物和水污染物环境保护税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cfd5c7026) | 待核 | — |
| [北京市人民代表大会常务委员会关于北京市第十五届人民代表大会第二次会议召开时间的决定](原文/北京市人民代表大会常务委员会关于北京市第十五届人民代表大会第二次会议召开时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998dd3d266823) | 待核 | — |
| [北京市人民代表大会常务委员会关于北京市耕地占用税适用税额的决定](原文/北京市人民代表大会常务委员会关于北京市耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cf65c9d205499) | 待核 | — |
| [北京市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/北京市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999d692a36933) | 待核 | — |
| [北京市人民代表大会常务委员会讨论、决定重大事项的规定](原文/北京市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b) | 24 | — |
| [北京市人民代表大会常务委员会议事规则](原文/北京市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9) | 57 | — |
| [北京市人民代表大会常务委员会财政经济工作监督办法](原文/北京市人民代表大会常务委员会财政经济工作监督办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688) | 80 | — |
| [北京市人民代表大会议事规则](原文/北京市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de) | 65 | — |
| [北京市人民防空条例](原文/北京市人民防空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42) | 50 | — |
| [北京市优化营商环境条例](原文/北京市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed) | 94 | — |
| [北京市体育设施管理条例](原文/北京市体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf) | 29 | — |
| [北京市促进中小企业发展条例](原文/北京市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea) | 52 | — |
| [北京市促进私营个体经济发展条例](原文/北京市促进私营个体经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34) | 43 | — |
| [北京市促进科技成果转化条例](原文/北京市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e) | 45 | — |
| [北京市保守国家秘密条例](原文/北京市保守国家秘密条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172) | 41 | — |
| [北京市信访条例](原文/北京市信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e) | 70 | — |
| [北京市全民健身条例](原文/北京市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1) | 43 | — |
| [北京市公共文化服务保障条例](原文/北京市公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81) | 67 | — |
| [北京市公路条例](原文/北京市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b) | 62 | — |
| [北京市养老服务条例](原文/北京市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e) | 77 | — |
| [北京市农业机械化促进条例](原文/北京市农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b) | 47 | — |
| [北京市农村股份合作企业暂行条例](原文/北京市农村股份合作企业暂行条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7) | 62 | — |
| [北京市农村集体资产管理条例](原文/北京市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265) | 40 | — |
| [北京市出租汽车管理条例](原文/北京市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4) | 38 | — |
| [北京市制定地方性法规条例](原文/北京市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0) | 76 | — |
| [北京市区、乡、民族乡、镇人民代表大会代表选举实施细则](原文/北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301) | 68 | — |
| [北京市医院安全秩序管理规定](原文/北京市医院安全秩序管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc) | 31 | — |
| [北京市危险废物污染环境防治条例](原文/北京市危险废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955) | 52 | — |
| [北京市反食品浪费规定](原文/北京市反食品浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9f347f902e2) | 待核 | — |
| [北京市可再生能源开发利用条例](原文/北京市可再生能源开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d) | 38 | — |
| [北京市司法鉴定管理条例](原文/北京市司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d) | 40 | — |
| [北京市各级人民代表大会常务委员会监督条例](原文/北京市各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a) | 91 | — |
| [北京市各级人民代表大会常务委员会规范性文件备案审查条例](原文/北京市各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb) | 45 | — |
| [北京市国家工作人员宪法宣誓组织办法](原文/北京市国家工作人员宪法宣誓组织办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9) | 14 | — |
| [北京市国际交往语言环境建设条例](原文/北京市国际交往语言环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb) | 35 | — |
| [北京市土壤污染防治条例](原文/北京市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c) | 57 | — |
| [北京市地方金融监督管理条例](原文/北京市地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5) | 57 | — |
| [北京市城乡规划条例](原文/北京市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0) | 93 | — |
| [北京市城市基础设施特许经营条例](原文/北京市城市基础设施特许经营条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610) | 43 | — |
| [北京市城市更新条例](原文/北京市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf) | 59 | — |
| [北京市基本农田保护条例](原文/北京市基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c) | 29 | — |
| [北京市外商投资条例](原文/北京市外商投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d) | 44 | — |
| [北京市大型群众性活动安全管理条例](原文/北京市大型群众性活动安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e) | 43 | — |
| [北京市大气污染防治条例](原文/北京市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b) | 126 | — |
| [北京市学前教育条例](原文/北京市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7) | 29 | — |
| [北京市安全生产条例](原文/北京市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2) | 66 | — |
| [北京市宗教事务条例](原文/北京市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf) | 48 | — |
| [北京市实施《中华人民共和国义务教育法》办法](原文/北京市实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22) | 60 | — |
| [北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d) | 56 | — |
| [北京市实施《中华人民共和国农业技术推广法》办法](原文/北京市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e) | 30 | — |
| [北京市实施《中华人民共和国农民专业合作社法》办法](原文/北京市实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd) | 51 | — |
| [北京市实施《中华人民共和国动物防疫法》办法](原文/北京市实施《中华人民共和国动物防疫法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f) | 27 | — |
| [北京市实施《中华人民共和国反恐怖主义法》办法](原文/北京市实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89) | 41 | — |
| [北京市实施《中华人民共和国国家通用语言文字法》若干规定](原文/北京市实施《中华人民共和国国家通用语言文字法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97) | 18 | — |
| [北京市实施《中华人民共和国国防教育法》办法](原文/北京市实施《中华人民共和国国防教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169) | 33 | — |
| [北京市实施《中华人民共和国城市居民委员会组织法》办法](原文/北京市实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f) | 39 | — |
| [北京市实施《中华人民共和国妇女权益保障法》办法](原文/北京市实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26) | 49 | — |
| [北京市实施《中华人民共和国工会法》办法](原文/北京市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe) | 57 | — |
| [北京市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/北京市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81) | 25 | — |
| [北京市实施《中华人民共和国文物保护法》办法](原文/北京市实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6) | 30 | — |
| [北京市实施《中华人民共和国村民委员会组织法》办法](原文/北京市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804) | 42 | — |
| [北京市实施《中华人民共和国档案法》办法](原文/北京市实施《中华人民共和国档案法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96) | 39 | — |
| [北京市实施《中华人民共和国森林法》办法](原文/北京市实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f) | 38 | — |
| [北京市实施《中华人民共和国残疾人保障法》办法](原文/北京市实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935) | 65 | — |
| [北京市实施《中华人民共和国母婴保健法》办法](原文/北京市实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61) | 39 | — |
| [北京市实施《中华人民共和国民办教育促进法》办法](原文/北京市实施《中华人民共和国民办教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3) | 42 | — |
| [北京市实施《中华人民共和国气象法》办法](原文/北京市实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0) | 44 | — |
| [北京市实施《中华人民共和国水法》办法](原文/北京市实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae) | 48 | — |
| [北京市实施《中华人民共和国消费者权益保护法》办法](原文/北京市实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e) | 26 | — |
| [北京市实施《中华人民共和国渔业法》办法](原文/北京市实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c) | 29 | — |
| [北京市实施《中华人民共和国矿山安全法》办法](原文/北京市实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c) | 22 | — |
| [北京市实施《中华人民共和国突发事件应对法》办法](原文/北京市实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d) | 68 | — |
| [北京市实施《中华人民共和国红十字会法》办法](原文/北京市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7) | 16 | — |
| [北京市实施《中华人民共和国职业教育法》办法](原文/北京市实施《中华人民共和国职业教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc) | 32 | — |
| [北京市实施《中华人民共和国节约能源法》办法](原文/北京市实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e) | 70 | — |
| [北京市实施《中华人民共和国道路交通安全法》办法](原文/北京市实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d) | 111 | — |
| [北京市实施《中华人民共和国防洪法》办法](原文/北京市实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e) | 48 | — |
| [北京市实施《中华人民共和国防震减灾法》规定](原文/北京市实施《中华人民共和国防震减灾法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93) | 30 | — |
| [北京市实施《中华人民共和国集会游行示威法》办法](原文/北京市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057) | 20 | — |
| [北京市实验动物管理条例](原文/北京市实验动物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de) | 41 | — |
| [北京市审计条例](原文/北京市审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94) | 37 | — |
| [北京市小规模食品生产经营管理规定](原文/北京市小规模食品生产经营管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943) | 31 | — |
| [北京市少数民族权益保障条例](原文/北京市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224) | 41 | — |
| [北京市就业援助规定](原文/北京市就业援助规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c) | 22 | — |
| [北京市市容环境卫生条例](原文/北京市市容环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352) | 67 | — |
| [北京市建筑绿色发展条例](原文/北京市建筑绿色发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758) | 61 | — |
| [北京市建设工程质量条例](原文/北京市建设工程质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde) | 106 | — |
| [北京市征兵工作条例](原文/北京市征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b) | 45 | — |
| [北京市户外广告设施、牌匾标识和标语宣传品设置管理条例](原文/北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295) | 57 | — |
| [北京市房屋建筑使用安全条例](原文/北京市房屋建筑使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19) | 53 | — |
| [北京市技术市场条例](原文/北京市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb) | 39 | — |
| [北京市招标投标条例](原文/北京市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884) | 51 | — |
| [北京市接诉即办工作条例](原文/北京市接诉即办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e) | 38 | — |
| [北京市推进京津冀社会保障卡一卡通规定](原文/北京市推进京津冀社会保障卡一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05) | 26 | — |
| [北京市数字经济促进条例](原文/北京市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67) | 58 | — |
| [北京市文明行为促进条例](原文/北京市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866) | 63 | — |
| [北京市旅游条例](原文/北京市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716) | 84 | — |
| [北京市无人驾驶航空器管理规定](原文/北京市无人驾驶航空器管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a) | 12 | — |
| [北京市无障碍环境建设条例](原文/北京市无障碍环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831) | 43 | — |
| [北京市未成年人保护条例](原文/北京市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0) | 68 | — |
| [北京市机动车和非道路移动机械排放污染防治条例](原文/北京市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977) | 51 | — |
| [北京市查处非法客运若干规定](原文/北京市查处非法客运若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0) | 16 | — |
| [北京市殡葬管理条例](原文/北京市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d) | 41 | — |
| [北京市民兵预备役工作条例](原文/北京市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd) | 22 | — |
| [北京市气象灾害防御条例](原文/北京市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc) | 49 | — |
| [北京市水土保持条例](原文/北京市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808) | 41 | — |
| [北京市水污染防治条例](原文/北京市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876) | 95 | — |
| [北京市永定河保护条例](原文/北京市永定河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5) | 69 | — |
| [北京市河湖保护管理条例](原文/北京市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363) | 48 | — |
| [北京市法律援助条例](原文/北京市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd) | 39 | — |
| [北京市测绘条例](原文/北京市测绘条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce) | 55 | — |
| [北京市消防条例](原文/北京市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66) | 104 | — |
| [北京市湿地保护条例](原文/北京市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f) | 46 | — |
| [北京市烟花爆竹安全管理规定](原文/北京市烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983) | 25 | — |
| [北京市燃气管理条例](原文/北京市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4) | 72 | — |
| [北京市物业管理条例](原文/北京市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07) | 104 | — |
| [北京市献血条例](原文/北京市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74) | 49 | — |
| [北京市生态涵养区生态保护和绿色发展条例](原文/北京市生态涵养区生态保护和绿色发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a) | 55 | — |
| [北京市生活垃圾管理条例](原文/北京市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657) | 79 | — |
| [北京市生活饮用水卫生监督管理条例](原文/北京市生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5) | 28 | — |
| [北京市知识产权保护条例](原文/北京市知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e) | 57 | — |
| [北京市矿产资源管理条例](原文/北京市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85) | 37 | — |
| [北京市禁止赌博条例](原文/北京市禁止赌博条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3) | 19 | — |
| [北京市禁毒条例](原文/北京市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6) | 50 | — |
| [北京市种子条例](原文/北京市种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173) | 56 | — |
| [北京市科学技术普及条例](原文/北京市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c) | 43 | — |
| [北京市突发公共卫生事件应急条例](原文/北京市突发公共卫生事件应急条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830) | 62 | — |
| [北京市精神卫生条例](原文/北京市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8) | 55 | — |
| [北京市统计条例](原文/北京市统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d) | 39 | — |
| [北京市绿化条例](原文/北京市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764) | 77 | — |
| [北京市老年人权益保障条例](原文/北京市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d) | 45 | — |
| [北京市自动驾驶汽车条例](原文/北京市自动驾驶汽车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1) | 48 | — |
| [北京市节水条例](原文/北京市节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8) | 71 | — |
| [北京市街道办事处条例](原文/北京市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce) | 50 | — |
| [北京市见义勇为人员奖励和保护条例](原文/北京市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118) | 25 | — |
| [北京市轨道交通运营安全条例](原文/北京市轨道交通运营安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843) | 78 | — |
| [北京市道路运输条例](原文/北京市道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc) | 71 | — |
| [北京市野生动物保护管理条例](原文/北京市野生动物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c) | 46 | — |
| [北京市长城保护条例](原文/北京市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8) | 38 | — |
| [北京市院前医疗急救服务条例](原文/北京市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8) | 65 | — |
| [北京市集体合同条例](原文/北京市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016) | 58 | — |
| [北京市非物质文化遗产条例](原文/北京市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912) | 61 | — |
| [北京经济技术开发区条例](原文/北京经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb) | 26 | — |
