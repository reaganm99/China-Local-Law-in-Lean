# 包头市地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 47 件**　共归档 47 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,927 / 1,927 个可计条号，其中 1,880 条涉及具体规则，另有 47 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [包头市专业技术人员继续教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce)

索引公布日 1999-02-04，施行日 1999-02-04。

> 第三条　专业技术人员继续教育（以下简称继续教育）的任务主要是对在职专业技术人员进行新理论、新知识、新技术、新方法的教育，使其知识技能不断得以补充、更新、拓展和提高。

[第 3 条 · 继续教育的主要任务 · 查看 Lean 形式化](包头市专业技术人员继续教育条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 继续教育的主要任务。在职专业技术人员的继续教育涵盖新理论、新知识、新技术和新方法，旨在补充、更新、拓展、提高知识技能。 -/
structure EducationTask where
  newTheory : Bool
  newKnowledge : Bool
  newTechnology : Bool
  newMethods : Bool
  supplementsSkills : Bool
  updatesSkills : Bool
  broadensSkills : Bool
  improvesSkills : Bool

def meetsMainTask (task : EducationTask) : Bool :=
  task.newTheory && task.newKnowledge && task.newTechnology && task.newMethods &&
  task.supplementsSkills && task.updatesSkills && task.broadensSkills && task.improvesSkills

theorem main_task_requires_new_methods (task : EducationTask)
    (h : meetsMainTask task = true) : task.newMethods = true := by
  simp [meetsMainTask] at h
  exact h.1.1.1.1.2

example : meetsMainTask ⟨true, true, true, true, true, true, true, true⟩ = true := by decide
example : meetsMainTask ⟨true, true, true, false, true, true, true, true⟩ = false := by decide
```

</details>

> 第八条　继续教育经费通过多种渠道投入和筹集；
> （一）市人民政府要将继续教育行政主管部门所需经费，列入本级年度财政预算；
> （二）企业事业单位应当对继续教育经费做出专项安排，额度不低于专业技术人员工资总额的1.5%；
> （三）鼓励社会组织和个人资助继续教育事业。

[第 8 条 · 第二项企业事业单位专项经费额度 · 查看 Lean 形式化](包头市专业技术人员继续教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项企业事业单位专项经费额度。以相同货币单位计量专项经费和专业技术人员工资总额，按百分之一点五核验最低额度。 -/
def meetsFundingFloor (funding payroll : Nat) : Prop :=
  3 * payroll ≤ 200 * funding

theorem fundingFloorAtTwoHundred (funding : Nat) :
    meetsFundingFloor funding 200 ↔ 3 ≤ funding := by
  unfold meetsFundingFloor
  omega

example : meetsFundingFloor 3 200 := by unfold meetsFundingFloor; decide
example : ¬ meetsFundingFloor 2 200 := by unfold meetsFundingFloor; decide
```

</details>

> 第十条　专业技术人员接受继续教育享有以下权利：
> （一）高、中级职称的专业技术人员每年接受继续教育的时间累计不少于七十二学时，初级职称的专业技术人员累计不少于四十二学时。继续教育的实施周期为三年，一个周期内接受继续教育的时间可以集中使用或者分散使用；
> （二）专业技术人员按规定接受继续教育期间享有与在岗人员同等待遇；
> （三）按规定享受由单位或者有关部门提供的学习费用和其他条件。

[第 10 条 · 第一项不同职称的学时标准 · 查看 Lean 形式化](包头市专业技术人员继续教育条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项不同职称的学时标准。分别形式化高、中级与初级职称的年度累计学时标准。 -/
inductive ProfessionalGrade where
  | senior | intermediate | junior

def minimumEducationHours : ProfessionalGrade → Nat
  | .senior | .intermediate => 72
  | .junior => 42

def meetsAnnualHoursStandard (grade : ProfessionalGrade) (hours : Nat) : Prop :=
  minimumEducationHours grade ≤ hours

theorem hoursBetweenListedThresholds (hours : Nat) (lower : 42 ≤ hours) (upper : hours < 72) :
    meetsAnnualHoursStandard .junior hours ∧
    ¬ meetsAnnualHoursStandard .intermediate hours ∧
    ¬ meetsAnnualHoursStandard .senior hours := by
  exact ⟨lower, Nat.not_le_of_gt upper, Nat.not_le_of_gt upper⟩

example : meetsAnnualHoursStandard .junior 42 := by unfold meetsAnnualHoursStandard; decide
example : ¬ meetsAnnualHoursStandard .senior 71 := by unfold meetsAnnualHoursStandard; decide
```

</details>

### [包头市专利促进与保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304)

索引公布日 2009-05-22，施行日 2009-08-01。

> 第二十三条　下列专利纠纷，当事人可以请求市管理专利工作的部门调解，也可以直接向人民法院起诉：
> （一） 侵犯专利权的纠纷；
> （二） 专利申请权和专利权归属纠纷；
> （三） 发明人、设计人资格纠纷；
> （四） 职务发明创造的发明人、设计人的奖励和报酬纠纷；
> （五） 发明专利申请公布后，专利权授予前使用发明专利而未支付费用的纠纷。
> 对前款第(五)项所列的纠纷，专利权人应当在专利权授予之后提出。

[第 23 条 · 第五项纠纷的提出时点 · 查看 Lean 形式化](包头市专利促进与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项纠纷的提出时点。对公布后、授权前使用且未付费的纠纷，专利权人在授权后提出 -/
def feeDisputeMayBeRaised (usedAfterPublication usedBeforeGrant unpaid grantBeforeFiling : Bool) : Bool :=
  usedAfterPublication && usedBeforeGrant && unpaid && grantBeforeFiling

theorem feeDisputeRequiresGrant (published beforeGrant unpaid : Bool) :
    feeDisputeMayBeRaised published beforeGrant unpaid false = false := by
  simp [feeDisputeMayBeRaised]

example : feeDisputeMayBeRaised true true true true = true := by decide
example : feeDisputeMayBeRaised true true false true = false := by decide
example : feeDisputeMayBeRaised true true true false = false := by decide
```

</details>

> 第三十条　市管理专利工作的部门处理专利纠纷、查处专利违法行为，可以根据需要依法行使下列职权：
> （一） 询问有关当事人，调查与涉嫌违法行为有关的情况；
> （二） 对当事人涉嫌违法行为的场所实施现场检查；
> （三） 查阅、复制与涉嫌违法行为有关的合同、发票、账簿以及其他相关资料；
> （四） 检查与涉嫌违法行为有关的产品，对有证据证明是假冒专利的产品，予以查封或者扣押；
> （五） 法律法规规定的其他职权。

[第 30 条 · 第四项检查与查封扣押 · 查看 Lean 形式化](包头市专利促进与保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项检查与查封扣押。依法履职且有需要时可检查相关产品，查封或者扣押还须有假冒专利的证据 -/
def mayInspectPatentProduct (actingLawfully actionNeeded relatedProduct : Bool) : Bool :=
  actingLawfully && actionNeeded && relatedProduct

def maySealOrDetainPatentProduct
    (actingLawfully actionNeeded relatedProduct evidenceOfCounterfeiting : Bool) : Bool :=
  mayInspectPatentProduct actingLawfully actionNeeded relatedProduct && evidenceOfCounterfeiting

theorem inspectionWithoutCounterfeitEvidence (lawful needed related : Bool) :
    maySealOrDetainPatentProduct lawful needed related false = false := by
  simp [maySealOrDetainPatentProduct]

example : mayInspectPatentProduct true true true = true := by decide
example : maySealOrDetainPatentProduct true true true false = false := by decide
example : maySealOrDetainPatentProduct true true true true = true := by decide
example : maySealOrDetainPatentProduct true false true true = false := by decide
```

</details>

### [包头市义务植树条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12)

索引公布日 2025-08-07，施行日 2025-10-01。

> 第四条　每年的四月份为全市义务植树月。

[第 4 条 · 全市义务植树月 · 查看 Lean 形式化](包头市义务植树条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全市义务植树月。每年四月为全市义务植树月。 -/
def isTreePlantingMonth (month : Nat) : Bool :=
  month == 4

theorem tree_planting_month_iff (month : Nat) :
    isTreePlantingMonth month = true ↔ month = 4 := by
  simp [isTreePlantingMonth]

example : isTreePlantingMonth 4 = true := by decide
example : isTreePlantingMonth 5 = false := by decide
```

</details>

> 第十条　市人民政府林业和草原行政主管部门根据市林业和草原发展规划，制定市义务植树年度实施计划。
> 旗县区人民政府林业和草原行政主管部门根据市义务植树年度实施计划和本级林业和草原发展规划，制定本级义务植树年度实施计划，明确义务植树任务。

[第 10 条 · 第二款 · 查看 Lean 形式化](包头市义务植树条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。旗县区年度实施计划应以市年度实施计划和本级林草发展规划为依据，并明确植树任务。 -/
def countyPlantingPlanMeetsRequirements (usesCityPlan usesLocalForestryPlan statesTasks : Bool) : Bool :=
  usesCityPlan && usesLocalForestryPlan && statesTasks

theorem countyPlanHasBothBasesAndTasks (cityPlan localPlan tasks : Bool)
    (h : countyPlantingPlanMeetsRequirements cityPlan localPlan tasks = true) :
    cityPlan = true ∧ localPlan = true ∧ tasks = true := by
  cases cityPlan <;> cases localPlan <;> cases tasks <;> simp_all [countyPlantingPlanMeetsRequirements]

example : countyPlantingPlanMeetsRequirements true true true = true := by decide
example : countyPlantingPlanMeetsRequirements true false true = false := by decide
```

</details>

> 第十六条　适龄公民每人每年义务植树三至五棵，或者义务完成相当于一至二个劳动日的与义务植树相关的活动。

[第 16 条 · 年度义务劳动量 · 查看 Lean 形式化](包头市义务植树条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度义务劳动量。适龄公民每年可植树三至五棵或完成相当于一至二个劳动日的相关活动。 -/
def meetsAnnualPlantingWorkload (eligible : Bool) (trees relatedWorkdays : Nat) : Prop :=
  eligible = true ∧ ((3 ≤ trees ∧ trees ≤ 5) ∨ (1 ≤ relatedWorkdays ∧ relatedWorkdays ≤ 2))

theorem relatedLaborRangeSuffices (trees relatedWorkdays : Nat)
    (minimum : 1 ≤ relatedWorkdays) (maximum : relatedWorkdays ≤ 2) :
    meetsAnnualPlantingWorkload true trees relatedWorkdays :=
  ⟨rfl, Or.inr ⟨minimum, maximum⟩⟩

example : meetsAnnualPlantingWorkload true 5 0 := by
  unfold meetsAnnualPlantingWorkload
  decide

example : ¬ meetsAnnualPlantingWorkload true 2 0 := by
  unfold meetsAnnualPlantingWorkload
  decide
```

</details>

### [包头市五当召保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b)

索引公布日 2024-06-06，施行日 2024-06-06。

> 第九条　市宗教事务部门会同相关部门和五当召所在区人民政府，组织编制五当召保护规划，经市人民政府批准后实施。

[第 9 条 · 保护规划的编制与实施 · 查看 Lean 形式化](包头市五当召保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护规划的编制与实施。市宗教事务部门会同相关部门和五当召所在区人民政府组织编制，规划经市人民政府批准后实施。 -/
def planProcedureComplete (departmentParticipation districtParticipation cityApproval : Bool) : Bool :=
  departmentParticipation && (districtParticipation && cityApproval)

theorem planProcedureRequiresParticipationAndApproval
    (departments district approval : Bool) :
    planProcedureComplete departments district approval = true ↔
      departments = true ∧ district = true ∧ approval = true := by
  simp [planProcedureComplete, Bool.and_eq_true]

example : planProcedureComplete true true true = true := rfl
example : planProcedureComplete true true false = false := rfl
example : planProcedureComplete true false true = false := rfl
```

</details>

> 第十条　五当召保护范围内，除下列工程外不得进行其他工程建设或者爆破、钻探、挖掘等作业：
> （一）对古建筑物、附属建筑物修缮；
> （二）对全部毁坏的古建筑物、附属建筑物进行重建；
> （三）防火、防雷、防盗、防自然损坏等保护性设施建设；
> （四）与五当召古建筑相关的配套设施。

[第 10 条 · 保护范围内工程原则禁止及列明例外 · 查看 Lean 形式化](包头市五当召保护管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内工程原则禁止及列明例外。保护范围内除列举修缮、重建、保护或古建筑配套工程外，禁止其他工程建设及条示作业 -/
def wudangzhaoConstructionBan (insideProtectionArea constructionOrListedWork ancientBuildingRepair destroyedBuildingReconstruction protectiveWorks accessoryToAncientBuilding : Bool) : Bool :=
  insideProtectionArea && constructionOrListedWork && !(ancientBuildingRepair || destroyedBuildingReconstruction || protectiveWorks || accessoryToAncientBuilding)

theorem wudangzhaoConstructionBanBoundary :
    wudangzhaoConstructionBan true true false false false false = true ∧ wudangzhaoConstructionBan true true true false false false = false := by decide

example : wudangzhaoConstructionBan true true false false false false = true := by decide
example : wudangzhaoConstructionBan true true true false false false = false := by decide
```

</details>

> 第十二条　五当召保护范围内全部毁坏的古建筑物、附属建筑物需要在原址重建的，由五当召管理机构向市宗教事务部门、文物行政部门、住房和城乡建设部门、自然资源部门提出重建申请，依法经批准后实施。

[第 12 条 · 原址重建的申请与批准 · 查看 Lean 形式化](包头市五当召保护管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原址重建的申请与批准。五当召管理机构就本条规定的原址重建向列明的四个部门提出申请，依法获批后实施。 -/
structure RebuildingProcedure where
  religiousAffairsApplication : Bool
  culturalRelicsApplication : Bool
  housingAndConstructionApplication : Bool
  naturalResourcesApplication : Bool
  lawfulApproval : Bool

def rebuildingProcedureComplete (steps : RebuildingProcedure) : Bool :=
  steps.religiousAffairsApplication &&
    (steps.culturalRelicsApplication &&
      (steps.housingAndConstructionApplication &&
        (steps.naturalResourcesApplication && steps.lawfulApproval)))

theorem originalSiteRebuildingProcedure (steps : RebuildingProcedure) :
    rebuildingProcedureComplete steps = true ↔
      steps.religiousAffairsApplication = true ∧
      steps.culturalRelicsApplication = true ∧
      steps.housingAndConstructionApplication = true ∧
      steps.naturalResourcesApplication = true ∧ steps.lawfulApproval = true := by
  simp [rebuildingProcedureComplete, Bool.and_eq_true]

example : rebuildingProcedureComplete ⟨true, true, true, true, true⟩ = true := rfl
example : rebuildingProcedureComplete ⟨true, true, true, false, true⟩ = false := rfl
example : rebuildingProcedureComplete ⟨true, true, true, true, false⟩ = false := rfl
```

</details>

### [包头市人力资源市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848)

索引公布日 2014-08-18，施行日 2014-08-18。

> 第九条　劳动和社会保障部门所属的公共职业介绍机构为下列人员无偿提供职业介绍、职业培训、职业指导等服务：
> （一）残疾人；
> （二）享受最低生活保障的人员；
> （三）退役军人和随军家属；
> （四）市和旗县级人民政府确定的其他就业困难人员。
> 以上规定的无偿服务项目所需经费从同级财政安排的劳动保障培训就业经费中列支。

[第 9 条 · 首款 · 查看 Lean 形式化](包头市人力资源市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款。劳动和社会保障部门所属的公共职业介绍机构对列举对象提供无偿服务。 -/
def freeEmploymentService (departmentAffiliatedPublicAgency disabled minimumLivingAllowance
    veteran militaryFamily designatedEmploymentDifficulty : Bool) : Bool :=
  departmentAffiliatedPublicAgency &&
    (disabled || minimumLivingAllowance || veteran || militaryFamily || designatedEmploymentDifficulty)

theorem minimumLivingAllowanceQualifies (disabled veteran militaryFamily designated : Bool) :
    freeEmploymentService true disabled true veteran militaryFamily designated = true := by
  simp [freeEmploymentService]

example : freeEmploymentService true false false false true false = true := by decide
example : freeEmploymentService false true true false false false = false := by decide
```

</details>

> 第十三条　劳动者择业求职，不因民族、种族、性别、地域、户籍、宗教信仰不同而受歧视。

[第 13 条 · 劳动者择业求职平等 · 查看 Lean 形式化](包头市人力资源市场管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动者择业求职平等。禁止以民族种族性别地域户籍宗教为由歧视择业求职者 -/
def jobSearchDiscriminationProhibited (workerSeekingEmployment discriminatoryTreatment ethnicity race sex region householdRegistration religion : Bool) : Bool :=
  workerSeekingEmployment && discriminatoryTreatment && (ethnicity || race || sex || region || householdRegistration || religion)

theorem jobSearchDiscriminationProhibitedBoundary :
    jobSearchDiscriminationProhibited true true true true true true true true = true ∧ jobSearchDiscriminationProhibited true false true true true true true true = false := by decide

example : jobSearchDiscriminationProhibited true true true true true true true true = true := by decide
example : jobSearchDiscriminationProhibited true false true true true true true true = false := by decide
```

</details>

> 第十五条　公共职业介绍机构和职业中介机构举办大型用人单位参加的劳动力、人才交流洽谈会，应当经同级劳动和社会保障、人事行政主管部门审查批准，主管部门应当在二十日之内作出是否许可的决定。

[第 15 条 · 许可决定期限 · 查看 Lean 形式化](包头市人力资源市场管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可决定期限。对规定机构举办有大型用人单位参加的交流洽谈会的许可决定，记录二十日时限。 -/
def timelyFairDecision (coveredOrganizer largeEmployerParticipates : Prop) (elapsedDays : Nat) : Prop :=
  coveredOrganizer ∧ largeEmployerParticipates ∧ elapsedDays ≤ 20

theorem permitDecisionDeadline (days : Nat) :
    timelyFairDecision True True days ↔ days ≤ 20 := by
  simp [timelyFairDecision]

example : timelyFairDecision True True 20 := by unfold timelyFairDecision; decide
example : ¬ timelyFairDecision True True 21 := by unfold timelyFairDecision; decide
```

</details>

### [包头市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c)

按索引 2024-06-06 公布版本，2024-06-06 施行。

> 第四十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 地方性法规案在常务委员会第一次会议审议前，由市人民代表大会有关专门委员会或者常务委员会有关工作机构书面征求自治区人民代表大会有关专门委员会或者常务委员会有关工作机构的意见。在拟审议通过一个月前，由市人民代表大会法制委员会书面征求自治区人民代表大会常务委员会法制工作机构的意见。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](包头市人民代表大会及其常务委员会立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [包头市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9)

索引公布日 2022-06-02，施行日 2022-07-01。

> 第二十三条　市人民代表大会议案审查委员会，由主任委员和副主任委员、委员若干人组成，在主席团领导下工作。

[第 23 条 · 全文 · 查看 Lean 形式化](包头市人民代表大会议事规则.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市人大议案审查委员会由主任、副主任及委员组成，在主席团领导下工作。 -/
def billCommitteeStructure23 (municipalCongress chair deputyChair members presidiumLeadership : Bool) : Bool := municipalCongress && chair && deputyChair && members && presidiumLeadership
theorem billCommitteeStructure23Positive : billCommitteeStructure23 true true true true true = true := rfl
example : billCommitteeStructure23 true true true true true = true := rfl
example : billCommitteeStructure23 true true true true false = false := rfl
```

</details>

> 第三十六条　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照有关程序审议后，决定提请市人民代表大会审议。
> 市人民代表大会常务委员会对准备提请市人民代表大会审议的地方性法规案，应当将地方性法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。

[第 36 条 · 法规草案公开征求意见 · 查看 Lean 形式化](包头市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规草案公开征求意见。市人大常委会准备提请审议的草案原则上公开征求意见，主任会议决定不公布的除外 -/
def publicConsultationRequired (readyForSubmission nonpublicationDecision : Bool) : Bool :=
  readyForSubmission && !nonpublicationDecision

theorem nonpublicationDecisionExempts (ready : Bool) :
    publicConsultationRequired ready true = false := by
  cases ready <;> decide

example : publicConsultationRequired true false = true := by decide
example : publicConsultationRequired false false = false := by decide
```

</details>

> 第六十五条　质询案在受质询机关答复以前，提质询案的代表团和十人以上联名的代表要求撤回的，经主席团同意，该质询案即行终止。

[第 65 条 · 答复前撤回质询案 · 查看 Lean 形式化](包头市人民代表大会议事规则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 答复前撤回质询案。答复前，提出质询案的代表团或至少十名原联名代表请求撤回，经主席团同意即行终止 -/
def inquiryTerminates (answered requestingSponsorDelegation presidiumApproval : Bool)
    (requestingJointSponsors : Nat) : Bool :=
  !answered && (requestingSponsorDelegation || decide (10 ≤ requestingJointSponsors)) &&
    presidiumApproval

theorem jointSponsorsThreshold (count : Nat) :
    inquiryTerminates false false true count = true ↔ 10 ≤ count := by
  simp [inquiryTerminates]

example : inquiryTerminates false false true 10 = true := by decide
example : inquiryTerminates false false true 9 = false := by decide
example : inquiryTerminates true true true 10 = false := by decide
example : inquiryTerminates false true false 10 = false := by decide
```

</details>

> 第七十五条　代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言；在大会全体会议上临时要求发言的，经大会执行主席许可，始得发言。

[第 75 条 · 全体会议发言 · 查看 Lean 形式化](包头市人民代表大会议事规则.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全体会议发言。事前报名由执行主席安排发言，临时请求发言须经执行主席许可 -/
inductive SpeechRequest where
  | inAdvance (registered arranged : Bool)
  | duringMeeting (permitted : Bool)

def maySpeakAtPlenary : SpeechRequest → Bool
  | .inAdvance registered arranged => registered && arranged
  | .duringMeeting permitted => permitted

theorem impromptuSpeechRequiresPermission (permitted : Bool) :
    maySpeakAtPlenary (.duringMeeting permitted) = permitted := rfl

example : maySpeakAtPlenary (.inAdvance true true) = true := by decide
example : maySpeakAtPlenary (.inAdvance true false) = false := by decide
example : maySpeakAtPlenary (.duringMeeting false) = false := by decide
```

</details>

### [包头市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b)

索引公布日 2026-06-01，施行日 2026-07-01。

> 第二十六条　市、旗县区人民政府应当推动“高效办成一件事”，拓展适用领域和范围，将需要多个部门办理或者跨层级办理，关联性强、办理量大、办理时间相对集中的多个政务服务事项一窗受理、集成办理。

[第 26 条 · 政务服务集成办理 · 查看 Lean 形式化](包头市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务集成办理。多个事项需多部门或跨层级办理，且关联性强、办理量大、办理时间相对集中。 -/
def eligibleForIntegratedService
    (multiAgency crossLevel closelyRelated highVolume clusteredTiming : Bool) : Bool :=
  (multiAgency || crossLevel) && closelyRelated && highVolume && clusteredTiming

theorem crossLevelQualifies (multiAgency : Bool) :
    eligibleForIntegratedService multiAgency true true true true = true := by
  cases multiAgency <;> decide

example : eligibleForIntegratedService true false true true true = true := by decide
example : eligibleForIntegratedService true true false true true = false := by decide
```

</details>

> 第二十九条　市、旗县区人民政府有关部门应当根据法定权责编制告知承诺和容缺受理事项清单，明确告知承诺和容缺受理的具体内容、要求以及违反承诺应当承担的法律责任，并向社会公布。

[第 29 条 · 告知承诺和容缺受理事项清单 · 查看 Lean 形式化](包头市优化营商环境条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 告知承诺和容缺受理事项清单。有关部门应依法定权责编制事项清单，明确具体内容、要求和违诺法律责任，并向社会公布。 -/
def checklistDutyFulfilled
    (withinAuthority contentsSpecified requirementsSpecified liabilitySpecified published : Bool) : Bool :=
  withinAuthority && contentsSpecified && requirementsSpecified && liabilitySpecified && published

theorem publicationRequired (withinAuthority contentsSpecified requirementsSpecified liabilitySpecified : Bool) :
    checklistDutyFulfilled withinAuthority contentsSpecified requirementsSpecified liabilitySpecified false = false := by
  simp [checklistDutyFulfilled]

example : checklistDutyFulfilled true true true true true = true := by decide
example : checklistDutyFulfilled true true true false true = false := by decide
```

</details>

### [包头市供水条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十六条　在供水专项规划确定的管道直饮水供水区域内，新建住宅应当配套建设管道直饮水供水设施。

[第 16 条 · 直饮水设施 · 查看 Lean 形式化](包头市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直饮水设施。规划区域内的新建住宅须配套建设管道直饮水设施 -/
def directWaterCompliance (inPlannedArea isNewResidence hasFacility : Bool) : Bool :=
  !(inPlannedArea && isNewResidence) || hasFacility

theorem newResidenceInPlannedAreaNeedsFacility (hasFacility : Bool) :
    directWaterCompliance true true hasFacility = hasFacility := rfl

example : directWaterCompliance true true true = true := by decide
example : directWaterCompliance true true false = false := by decide
example : directWaterCompliance false true false = true := by decide
```

</details>

> 第五十三条　用水户和供水单位对水表准确性提出异议的，可以委托具有法定资质的计量检测机构检定，按照“谁委托、谁付费”原则，检定费用由委托方支付，但计量装置经检定确有问题的，由供水单位承担检定费用，并免费为用户更换合格的计量装置。

[第 53 条 · 有资质机构的水表检定 · 查看 Lean 形式化](包头市供水条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有资质机构的水表检定。通常由委托方付费，确有问题则转由供水单位付费并免费更换合格装置 -/
inductive VerificationPayer where
  | customer
  | supplier
  deriving DecidableEq

def meterVerificationOutcome (commissionedBySupplier confirmedDefect : Bool) :
    VerificationPayer × Bool :=
  (if commissionedBySupplier || confirmedDefect then .supplier else .customer,
    confirmedDefect)

theorem confirmedDefectShiftsCustomerCommissionCosts :
    meterVerificationOutcome false false = (.customer, false) ∧
    meterVerificationOutcome false true = (.supplier, true) := by decide

example : meterVerificationOutcome true false = (.supplier, false) := by decide
example : meterVerificationOutcome false true ≠ (.customer, false) := by decide
```

</details>

### [包头市供热条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7)

索引公布日 2025-10-11，施行日 2025-12-01。

> 第九条　新建、改建、扩建建设工程需要配套建设的相应供热设施，应当与主体工程同时设计、同时施工、同时使用。

[第 9 条 · 供热设施配套建设 · 查看 Lean 形式化](包头市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热设施配套建设。新建、改建或扩建工程需要配套供热设施时，三个阶段均须与主体工程同步 -/
inductive ProjectKind where
  | newConstruction | reconstruction | expansion
  deriving DecidableEq

def heatingSynchronizationSatisfied (kind : ProjectKind)
    (needsFacilities designTogether buildTogether useTogether : Bool) : Bool :=
  match kind with
  | .newConstruction | .reconstruction | .expansion =>
    !needsFacilities || (designTogether && buildTogether && useTogether)

theorem expansionMissingConcurrentUse (designTogether buildTogether : Bool) :
    heatingSynchronizationSatisfied .expansion true designTogether buildTogether false = false := by
  cases designTogether <;> cases buildTogether <;> rfl

example : heatingSynchronizationSatisfied .newConstruction true true true true = true := rfl
example : heatingSynchronizationSatisfied .reconstruction true true false true = false := rfl
example : heatingSynchronizationSatisfied .expansion false false false false = true := rfl
```

</details>

> 第二十五条　供热价格实行政府定价。
> 供热价格由市价格行政主管部门按照居民供热价格和非居民供热价格分别核定，居民住宅、居民自用车库、社区公益用房、居民委员会和村民委员会工作用房、社会福利机构用房等执行居民供热价格。居民住宅用于经营活动的，执行非居民供热价格。

[第 25 条 · 指定用房的供热价格类别 · 查看 Lean 形式化](包头市供热条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定用房的供热价格类别。条文明列的居民类用房执行居民供热价，居民住宅用于经营活动时执行非居民供热价 -/
inductive ListedPremises where
  | dwelling (businessUse : Bool)
  | residentPrivateGarage | communityPublicUse | residentsCommitteeOffice
  | villagersCommitteeOffice | socialWelfarePremises
  deriving DecidableEq

inductive HeatingTariff where
  | resident | nonresident
  deriving DecidableEq

def listedHeatingTariff : ListedPremises → HeatingTariff
  | .dwelling true => .nonresident
  | .dwelling false | .residentPrivateGarage | .communityPublicUse
  | .residentsCommitteeOffice | .villagersCommitteeOffice | .socialWelfarePremises => .resident

theorem dwellingTariffDependsOnBusinessUse (businessUse : Bool) :
    listedHeatingTariff (.dwelling businessUse) = .nonresident ↔ businessUse = true := by
  cases businessUse <;> decide

example : listedHeatingTariff (.dwelling true) = .nonresident := rfl
example : listedHeatingTariff (.dwelling false) ≠ .nonresident := by decide
example : listedHeatingTariff .communityPublicUse = .resident := rfl
```

</details>

### [包头市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f)

索引公布日 2022-01-13，施行日 2022-05-01。

> 第二十条　在养犬重点管理区不得携犬（导盲犬、扶助犬等工作犬除外）进入室内公共场所及设有禁止动物进入标志的室外公共场所。

[第 20 条 · 第二十条 · 查看 Lean 形式化](包头市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条。重点管理区内区分公共场所类别及工作犬例外。 -/
def publicEntryBarred (keyArea workDog indoorPublic signedOutdoorPublic : Bool) : Bool :=
  keyArea && !workDog && (indoorPublic || signedOutdoorPublic)

theorem workingDogExempt (area indoor outdoor : Bool) :
    publicEntryBarred area true indoor outdoor = false := by
  simp [publicEntryBarred]

example : publicEntryBarred true false false true = true := by decide
example : publicEntryBarred true false false false = false := by decide
```

</details>

> 第二十三条　违反本条例第六条第二款规定，在养犬重点管理区内未经登记、年检养犬的，由公安机关责令限期改正，处1000元以下罚款；逾期不改正的，没收犬只，处1000元以上5000元以下罚款。在养犬一般管理区饲养的犬只未经检疫、狂犬病免疫的，由农牧部门责令限期改正，处1000元以下罚款；逾期不改正的，处1000元以上5000元以下罚款，由农牧部门委托动物诊疗机构、动物及动物产品无害化处理场所等代为处理，所需费用由违法行为人承担。

[第 23 条 · 第二十三条第一款重点管理区登记和年检执法 · 查看 Lean 形式化](包头市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条第一款重点管理区登记和年检执法。公安机关对相关违法责令限期改正，初次罚款上限为一千元，逾期未改则没收并提高罚款区间。 -/
def policeFineAllowed (keyArea registrationOrInspectionViolation overdue : Bool)
    (yuan : Nat) : Prop :=
  keyArea = true ∧ registrationOrInspectionViolation = true ∧
    if overdue then 1000 ≤ yuan ∧ yuan ≤ 5000 else yuan ≤ 1000

theorem overdueFineBounds (area violation : Bool) (yuan : Nat)
    (h : policeFineAllowed area violation true yuan) : 1000 ≤ yuan ∧ yuan ≤ 5000 :=
  h.2.2

example : policeFineAllowed true true true 5000 := by
  unfold policeFineAllowed
  decide
example : ¬ policeFineAllowed true true true 999 := by
  unfold policeFineAllowed
  decide
```

</details>

### [包头市再生水管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c)

索引公布日 2023-12-05，施行日 2024-03-01。

> 第十七条　用水单位通过调整产业结构、改革工艺、节水等措施节约再生水的，在再生水用水权有效期和配置限额内可以有偿转让相应的再生水用水权。

[第 17 条 · 节约再生水后的有偿转让 · 查看 Lean 形式化](包头市再生水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节约再生水后的有偿转让。用水单位节约的再生水所对应的用水权，可以在有效期和配置限额内有偿转让。 -/
def mayTransferSavedEntitlement (saved withinTerm withinAllocation : Bool) : Bool :=
  saved && withinTerm && withinAllocation

theorem reclaimedWaterTransferConditions (saved withinTerm withinAllocation : Bool) :
    mayTransferSavedEntitlement saved withinTerm withinAllocation = true ↔
      saved = true ∧ withinTerm = true ∧ withinAllocation = true := by
  simp [mayTransferSavedEntitlement, and_assoc]

example : mayTransferSavedEntitlement true true true = true := rfl
example : mayTransferSavedEntitlement true false true = false := rfl
example : mayTransferSavedEntitlement true true false = false := rfl
```

</details>

> 第二十一条　再生水利用设施的管理和维护责任以计量器具为界，计量器具及其以外的由再生水运营单位负责管理和维护，计量器具以内的由用水单位负责管理和维护。
> 供用水双方对再生水利用设施的管理和维护责任另有约定的，从其约定。

[第 21 条 · 计量器具边界与另有约定 · 查看 Lean 形式化](包头市再生水管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计量器具边界与另有约定。无另行约定时，运营单位负责计量器具及其以外的设施，用水单位负责器具以内的设施。双方另有约定时适用约定。 -/
inductive FacilityPosition where
  | inside | meter | outside

inductive MaintenanceParty where
  | operator | waterUser

def maintenanceParty (position : FacilityPosition)
    (agreement : Option MaintenanceParty) : MaintenanceParty :=
  match agreement with
  | some party => party
  | none => match position with
    | .inside => .waterUser
    | .meter | .outside => .operator

theorem meterAndOutsideDefaultToOperator (position : FacilityPosition)
    (party : MaintenanceParty) :
    maintenanceParty position (some party) = party ∧
      (maintenanceParty position none = .operator ↔
        position = .meter ∨ position = .outside) := by
  cases position <;> simp [maintenanceParty]

example : maintenanceParty .meter none = .operator := rfl
example : maintenanceParty .meter (some .waterUser) = .waterUser := rfl
example : maintenanceParty .inside none = .waterUser := rfl
```

</details>

### [包头市劳动者工资保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f)

国家库快照版本 4028abcc61277793016127f46947347f。

> 第九条　用人单位支付劳动者的工资不得低于当地最低工资标准。

[第 9 条 · 当地最低工资标准 · 查看 Lean 形式化](包头市劳动者工资保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当地最低工资标准。实付工资不得低于当地最低工资标准。 -/
def wageAtLeastLocalMinimum (paid minimum : Nat) : Bool :=
  decide (minimum ≤ paid)

theorem wageAtLocalMinimum (minimum : Nat) :
    wageAtLeastLocalMinimum minimum minimum = true := by
  simp [wageAtLeastLocalMinimum]

example : wageAtLeastLocalMinimum 2300 2200 = true := by decide
example : wageAtLeastLocalMinimum 2199 2200 = false := by decide
```

</details>

> 第十五条　除下列情形外，用人单位不得以任何理由扣减劳动者工资：
> （一）代扣、代缴的劳动者本人工资的个人所得税；
> （二）应当由劳动者个人担负的各项社会保险费；
> （三）人民法院要求协助执行判决、裁定由劳动者负担的抚养费、赡养费、扶养费和其他债务；
> （四）依法签订的集体合同、劳动合同明确约定的；
> （五）法律、法规规定应当由用人单位从劳动者工资中代扣或者代缴的其他费用。

[第 15 条 · 工资扣减禁止的列举例外 · 查看 Lean 形式化](包头市劳动者工资保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工资扣减禁止的列举例外。分别记录代扣代缴个税、个人负担社保费、法院要求协助执行、依法订立合同的明确约定及法定其他扣缴费用。 -/
structure WageDeductionGrounds where
  individualIncomeTaxWithholding : Bool
  workerSocialInsuranceShare : Bool
  courtRequestedExecutionAssistance : Bool
  expressLawfulContractClause : Bool
  otherStatutoryWithholding : Bool

def hasListedDeductionGround (grounds : WageDeductionGrounds) : Bool :=
  grounds.individualIncomeTaxWithholding || grounds.workerSocialInsuranceShare ||
  grounds.courtRequestedExecutionAssistance || grounds.expressLawfulContractClause ||
  grounds.otherStatutoryWithholding

theorem deductionWithoutListedGround :
    hasListedDeductionGround ⟨false, false, false, false, false⟩ = false := rfl

example : hasListedDeductionGround ⟨false, false, true, false, false⟩ = true := by decide
example : hasListedDeductionGround ⟨false, false, false, false, false⟩ = false := by decide
```

</details>

> 第四十五条　本条例所称社会活动包括：依法参加选举；出席乡（镇）以上党委、人大、政府、政协、人民团体和各党派召开的会议；出庭作证；《中华人民共和国工会法》规定的有关活动。

[第 45 条 · 全文 · 查看 Lean 形式化](包头市劳动者工资保障条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。社会活动包括依法参选、乡镇以上所列组织会议、出庭作证及工会法有关活动。 -/
def coveredSocialActivity45 (lawfulElection townshipOrHigherListedMeeting courtWitness tradeUnionLawActivity : Bool) : Bool := lawfulElection || townshipOrHigherListedMeeting || courtWitness || tradeUnionLawActivity
theorem coveredSocialActivity45Positive : coveredSocialActivity45 false false true false = true := rfl
example : coveredSocialActivity45 false false true false = true := rfl
example : coveredSocialActivity45 false false false false = false := rfl
```

</details>

### [包头市南海子湿地自然保护区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二条　南海子湿地自然保护区（以下简称湿地保护区）是以保护珍稀鸟类及其赖以生存的黄河滩涂湿地生态系统为主的综合性自然保护区。总面积为1664公顷。四至界限东至东河槽东岸堤坝；南临黄河北岸；西至二道沙河；北沿南绕城公路——南海湖西岸堤坝——南海湖北岸堤坝——南海湖东岸堤坝——东河槽东岸堤坝。
> 湿地保护区划分为核心保护区和一般控制区，通过设置界碑界桩、电子标识或者电子围栏等界线标志，实行分区管控。

[第 2 条 · 保护区面积及分区标志 · 查看 Lean 形式化](包头市南海子湿地自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区面积及分区标志。总面积为1664公顷，划分为核心保护区和一般控制区，以界线标志实行分区管控。 -/
def wetlandZoning (hectares : Nat) (coreMarked generalMarked : Bool) : Bool :=
  (hectares == 1664) && coreMarked && generalMarked

theorem wetlandAreaAndBoundary (coreMarked generalMarked : Bool)
    (hCore : coreMarked = true) (hGeneral : generalMarked = true) :
    wetlandZoning 1664 coreMarked generalMarked = true := by
  simp [wetlandZoning, hCore, hGeneral]

example : wetlandZoning 1664 true true = true := by decide
example : wetlandZoning 1664 true false = false := by decide
example : wetlandZoning 1663 true true = false := by decide
```

</details>

### [包头市商业网点规划建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1)

国家库快照版本 4028abcc61277793016127d7a90f16a1。

> 第八条　商业网点发展规划应当根据经济社会发展需要和城市区域、地段功能，确定网点布局、行业结构、配套设施和建设规模，逐步形成大中小型结合，高中低档并举，综合与专业配套，集中与分散协调发展的商业服务网络。

[第 8 条 · 规划确定事项 · 查看 Lean 形式化](包头市商业网点规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划确定事项。依据经济社会发展需要和城市区域、地段功能，确定布局、行业结构、配套设施及规模 -/
def coversPlanningDeterminations (development localFunctions layout industries facilities scale : Bool) : Bool :=
  development && localFunctions && layout && industries && facilities && scale

theorem planningNeedsBothBases (development localFunctions : Bool) :
    coversPlanningDeterminations development localFunctions true true true true =
      (development && localFunctions) := by
  cases development <;> cases localFunctions <;> rfl

example : coversPlanningDeterminations true true true true true true = true := rfl
example : coversPlanningDeterminations true false true true true true = false := rfl
```

</details>

> 第九条　商业网点发展规划的重点是城市商业中心、商业街区和大中型商业网点以及居民住宅小区配套商业网点。

[第 9 条 · 商业网点发展规划的重点范围 · 查看 Lean 形式化](包头市商业网点规划建设管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业网点发展规划的重点范围。商业中心街区、大中型网点及住宅区配套网点为规划重点 -/
def commercialPlanningFocus (commercialNetworkPlan urbanCenter commercialDistrict mediumLargeOutlet residentialSupportingOutlet : Bool) : Bool :=
  commercialNetworkPlan && (urbanCenter || commercialDistrict || mediumLargeOutlet || residentialSupportingOutlet)

theorem commercialPlanningFocusBoundary :
    commercialPlanningFocus true true true true true = true ∧ commercialPlanningFocus false true true true true = false := by decide

example : commercialPlanningFocus true true true true true = true := by decide
example : commercialPlanningFocus false true true true true = false := by decide
```

</details>

> 第十二条　商业中心、商业街区和大中型商业网点的设计要各具特色，体现行业特点和使用功能的要求。商业字号要运用蒙汉两种文字书写，符合规范要求。

[第 12 条 · 商业字号书写 · 查看 Lean 形式化](包头市商业网点规划建设管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业字号书写。商业字号须以蒙汉两种文字书写并符合规范要求 -/
def meetsBusinessNameWritingRule (mongolian chinese standard : Bool) : Bool :=
  mongolian && chinese && standard

theorem bilingualNameStillNeedsStandards (standard : Bool) :
    meetsBusinessNameWritingRule true true standard = standard := by
  cases standard <;> rfl

example : meetsBusinessNameWritingRule true true true = true := rfl
example : meetsBusinessNameWritingRule true false true = false := rfl
example : meetsBusinessNameWritingRule true true false = false := rfl
```

</details>

### [包头市地名管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十条　城镇使用小区、街坊、城、花园、村等通名的住宅区，占地面积应当在二万平方米以上，且建筑面积在十万平方米以上，配套有居民物质与文化生活所需公共设施的聚居地；大型小区、城、花园也可以分区称谓。
> 使用别墅、山庄做通名的住宅区，占地面积应当在一万平方米以上，以二至三层楼为主，配有园林景观、休闲亭台、容积率合理，居住相对独立、环境良好的住宅群。
> 前款规定外的其他住宅区可以称园、苑、公寓等。

[第 10 条 · 城镇住宅区使用小区、街坊、城、花园、村等通名 · 查看 Lean 形式化](包头市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇住宅区使用小区、街坊、城、花园、村等通名。占地面积和建筑面积分别达到二万和十万平方米，并配套相应公共设施。 -/
def residentialOrdinaryName (landArea floorArea : Nat) (hasPublicFacilities : Bool) : Bool :=
  decide (20000 ≤ landArea) && (decide (100000 ≤ floorArea) && hasPublicFacilities)

theorem residentialOrdinaryName_floorArea {landArea floorArea : Nat} {facilities : Bool}
    (h : residentialOrdinaryName landArea floorArea facilities = true) :
    100000 ≤ floorArea := by
  have inner := (Bool.and_eq_true_iff.mp h).2
  exact of_decide_eq_true (Bool.and_eq_true_iff.mp inner).1

example : residentialOrdinaryName 20000 100000 true = true := by decide
example : residentialOrdinaryName 20000 99999 true = false := by decide
example : residentialOrdinaryName 20000 100000 false = false := by decide
```

</details>

> 第十二条　对新建住宅区、建筑（构筑）物的门牌、楼牌号，应当按照下列规定编排：
> （一）沿街门牌号，东西走向的街道以东端为起点编排；南北走向的街道以北端为起点编排；其他走向的以偏北端为起点编排。
> （二）沿街门牌号，东侧与北侧门为单号，西侧与南侧门为双号。
> （三）住宅区内的住宅楼按自东向西或者自北向南的顺序编栋号。建筑物、住宅楼的单元门号按自东向西或者自北向南的顺序编排。

[第 12 条 · 新建住宅区、建筑（构筑）物的沿街门牌号 · 查看 Lean 形式化](包头市地名管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建住宅区、建筑（构筑）物的沿街门牌号。东西向自东端、南北向自北端、其他走向自偏北端编排。东、北侧取单号，西、南侧取双号。 -/
inductive StreetDirection where
  | eastWest | northSouth | other
  deriving DecidableEq

inductive StreetStart where
  | east | north | northerly
  deriving DecidableEq

inductive DoorSide where
  | east | north | west | south
  deriving DecidableEq

def prescribedStreetStart : StreetDirection → StreetStart
  | .eastWest => .east
  | .northSouth => .north
  | .other => .northerly

def doorParity : DoorSide → Nat
  | .east | .north => 1
  | .west | .south => 0

def streetAddressNumbering (direction : StreetDirection) (start : StreetStart)
    (side : DoorSide) (number : Nat) : Prop :=
  start = prescribedStreetStart direction ∧ number % 2 = doorParity side

theorem streetAddressNumbering_northOdd {direction : StreetDirection}
    {start : StreetStart} {number : Nat}
    (h : streetAddressNumbering direction start .north number) :
    number % 2 = 1 := h.2

example : streetAddressNumbering .northSouth .north .north 3 := by
  unfold streetAddressNumbering
  decide

example : ¬ streetAddressNumbering .eastWest .east .south 3 := by
  unfold streetAddressNumbering
  decide

example : ¬ streetAddressNumbering .other .north .east 3 := by
  unfold streetAddressNumbering
  decide
```

</details>

### [包头市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f)

索引公布日 2024-06-06，施行日 2024-06-06。

> 第二十四条　修建性详细规划的内容应当包括：建设条件分析、空间布局、日照分析、景观规划设计、道路系统规划设计、绿地系统规划设计、工程管线规划设计和竖向规划设计等。

[第 24 条 · 修建性详细规划的列举内容 · 查看 Lean 形式化](包头市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修建性详细规划的列举内容。逐项核查本条明确列举的八类内容。 -/
def includesDetailedPlanItems (conditions layout sunlight landscape road green lines vertical : Bool) :
    Bool :=
  conditions && layout && sunlight && landscape && road && green && lines && vertical

theorem sunlight_analysis_required (conditions layout landscape road green lines vertical : Bool) :
    includesDetailedPlanItems conditions layout false landscape road green lines vertical = false := by
  simp [includesDetailedPlanItems]

example : includesDetailedPlanItems true true true true true true true true = true := by decide
example : includesDetailedPlanItems true true false true true true true true = false := by decide
```

</details>

> 第四十二条　规划条件应当包括：出让地块的位置、界限、面积、使用性质、容积率、建筑密度、建筑高度、日照要求、绿地率、停车位指标、主要出入口方位、道路控制点标高、各类规划控制线、必须配置的基础设施、公共服务设施等内容。

[第 42 条 · 全文 · 查看 Lean 形式化](包头市城乡规划条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。规划条件必须载明位置界限面积、用途强度、建筑日照、绿地停车、出入口标高、控制线及配套。 -/
def parcelPlanningConditions42 (parcelPositionBoundaryArea useAndIntensity heightAndSunlight greenAndParking accessAndRoadLevels controlLines requiredInfrastructureServices : Bool) : Bool := parcelPositionBoundaryArea && useAndIntensity && heightAndSunlight && greenAndParking && accessAndRoadLevels && controlLines && requiredInfrastructureServices
theorem parcelPlanningConditions42Positive : parcelPlanningConditions42 true true true true true true true = true := rfl
example : parcelPlanningConditions42 true true true true true true true = true := rfl
example : parcelPlanningConditions42 true true true true true false true = false := rfl
```

</details>

> 第五十条　规划要求配置绿地、幼儿园、停车场、公共交通站场、消防设施、环卫设施、物业管理用房、社区办公服务用房、健康水站、商业网点等配套设施的城镇住宅建设项目，配套设施应当与主体工程统一设计、同步建设、同时交付使用。

[第 50 条 · 规划要求配置的住宅配套设施 · 查看 Lean 形式化](包头市城乡规划条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划要求配置的住宅配套设施。规划要求配置的情况下，三项要求分别为统一设计、同步建设、同时交付。 -/
def satisfiesResidentialFacilityTiming (required unifiedDesign synchronousBuild simultaneousUse : Bool) :
    Bool :=
  !required || (unifiedDesign && synchronousBuild && simultaneousUse)

theorem required_facilities_need_synchronous_construction (unifiedDesign simultaneousUse : Bool) :
    satisfiesResidentialFacilityTiming true unifiedDesign false simultaneousUse = false := by
  simp [satisfiesResidentialFacilityTiming]

example : satisfiesResidentialFacilityTiming true true true true = true := by decide
example : satisfiesResidentialFacilityTiming true true false true = false := by decide
example : satisfiesResidentialFacilityTiming false false false false = true := by decide
```

</details>

### [包头市城市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb)

索引公布日 2024-04-07，施行日 2024-06-01。

> 第十二条　公安机关交通管理部门、城市管理综合执法部门应当会同城市公共交通主管部门，根据道路条件、实际交通需求和城市公共汽车客运流量等，布设公共汽车专用道及其标志、标线，优化公交通行的交通信号，加强公共汽车专用道的监控管理，提高通行效率。

[第 12 条 · 公交专用道布设与协作 · 查看 Lean 形式化](包头市城市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公交专用道布设与协作。公安交管、城管综合执法部门会同城市公共交通主管部门，综合道路条件、交通需求与公交客流组织公交专用道等工作。 -/
def lanePlanningMeetsListedRequirements
    (trafficPolice urbanEnforcement transitAuthority roadConditions trafficDemand busFlow : Bool) :
    Bool :=
  trafficPolice && urbanEnforcement && transitAuthority && roadConditions && trafficDemand &&
    busFlow

theorem transitAuthorityParticipationRequired :
    lanePlanningMeetsListedRequirements true true false true true true = false := by decide

example : lanePlanningMeetsListedRequirements true true true true true true = true := by decide
example : lanePlanningMeetsListedRequirements true true true true false true = false := by decide
```

</details>

> 第十五条　城市公共汽车线路站点应当按照统一标准设置站牌、候车亭。
> 公共汽车站点站牌或者候车亭的设置，由依据本条例规定取得城市公共汽车线路运营权的运营企业提出设置方案，经城市公共交通主管部门征求城市管理、公安机关交通管理等部门意见后，根据具体情况，由运营企业实施。
> 有条件的城市公共汽车主要站点应当设置盲文站牌或者语音提示电子站牌。

[第 15 条 · 主要公交站点无障碍站牌 · 查看 Lean 形式化](包头市城市公共汽车客运条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要公交站点无障碍站牌。具备条件的主要公交站点应当设置盲文站牌或语音提示电子站牌。 -/
def meetsAccessibleSignRule (majorStop feasible brailleSign audioElectronicSign : Bool) :
    Bool :=
  !(majorStop && feasible) || (brailleSign || audioElectronicSign)

theorem audioSignSatisfiesAccessibilityRule :
    meetsAccessibleSignRule true true false true = true := by decide

example : meetsAccessibleSignRule true true true false = true := by decide
example : meetsAccessibleSignRule true true false false = false := by decide
example : meetsAccessibleSignRule true false false false = true := by decide
```

</details>

### [包头市城市房地产开发经营管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513)

索引公布日 1998-07-31，施行日 1998-07-31。

> 第二十一条　除享受国家优惠的居民住宅实行政府指导价或者政府定价外，房地产开发项目转让和商品房销售价格由当事人协商议定。

[第 21 条 · 全文 · 查看 Lean 形式化](包头市城市房地产开发经营管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。项目转让或商品房销售价格协商确定，国家优惠住宅实行政府指导价或定价。 -/
def propertyNegotiatedPricing21 (projectTransfer commodityHousingSale nationallyPreferentialHousing : Bool) : Bool := (projectTransfer || commodityHousingSale) && !nationallyPreferentialHousing
theorem propertyNegotiatedPricing21Positive : propertyNegotiatedPricing21 false true false = true := rfl
example : propertyNegotiatedPricing21 false true false = true := rfl
example : propertyNegotiatedPricing21 false true true = false := rfl
```

</details>

> 第二十九条　房地产开发企业在取得房地产开发项目验收合格证书三十日内，申请办理房地产权属登记手续。
> 销售的商品房由购买人在销售合同签订后的三十日内，预售的商品房由预购人在结算之日起的三十日内，办理房地产权属证书。

[第 29 条 · 第29条的权属登记及证书办理期限 · 查看 Lean 形式化](包头市城市房地产开发经营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第29条的权属登记及证书办理期限。企业、买受人及预购人的期限分别以验收合格证书取得、销售合同签订及预售结算为起点 -/
inductive OwnershipFiling
  | developerRegistration (acceptanceCertificateDay : Nat)
  | saleBuyerCertificate (contractDay : Nat)
  | presaleBuyerCertificate (settlementDay : Nat)

def OwnershipFiling.startDay : OwnershipFiling → Nat
  | .developerRegistration day => day
  | .saleBuyerCertificate day => day
  | .presaleBuyerCertificate day => day

def OwnershipFiling.timely (filing : OwnershipFiling) (filingDay : Nat) : Prop :=
  filing.startDay ≤ filingDay ∧ filingDay ≤ filing.startDay + 30

theorem ownershipDeadlineIff (filing : OwnershipFiling) (filingDay : Nat) :
    filing.timely filingDay ↔
      filing.startDay ≤ filingDay ∧ filingDay - filing.startDay ≤ 30 := by
  unfold OwnershipFiling.timely
  omega

example : (OwnershipFiling.presaleBuyerCertificate 10).timely 40 := by
  unfold OwnershipFiling.timely OwnershipFiling.startDay
  decide

example : ¬ (OwnershipFiling.saleBuyerCertificate 10).timely 41 := by
  unfold OwnershipFiling.timely OwnershipFiling.startDay
  decide
```

</details>

> 第四十一条　违反本条例第二十八条规定的，由市房产行政主管部门按合同约定追究销售方的违约责任，并处以预售款额百分之五以下的罚款。

[第 41 条 · 第41条对违反第28条规定的处理 · 查看 Lean 形式化](包头市城市房地产开发经营管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第41条对违反第28条规定的处理。市房产行政主管部门按合同约定追究销售方违约责任并处预售款额百分之五以下罚款 -/
def presalePenalty (violatesArt28 enforcesContractLiability : Bool)
    (presaleProceeds fine : Nat) : Prop :=
  violatesArt28 = true ∧ enforcesContractLiability = true ∧
    100 * fine ≤ 5 * presaleProceeds

theorem presalePenaltyRequirements
    (violation liability : Bool) (proceeds fine : Nat) :
    presalePenalty violation liability proceeds fine ↔
      violation = true ∧ liability = true ∧ 20 * fine ≤ proceeds := by
  unfold presalePenalty
  constructor
  · rintro ⟨hv, hl, hf⟩
    exact ⟨hv, hl, by omega⟩
  · rintro ⟨hv, hl, hf⟩
    exact ⟨hv, hl, by omega⟩

example : presalePenalty true true 900 45 := by
  unfold presalePenalty
  decide

example : ¬ presalePenalty true true 900 46 := by
  unfold presalePenalty
  decide

example : ¬ presalePenalty true false 900 45 := by
  unfold presalePenalty
  decide
```

</details>

### [包头市城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d)

索引公布日 2026-06-01，施行日 2026-07-01。

> 第三十九条　在符合规划和相关规定的前提下，可以优先将可利用空地和闲置用房等空间资源用于增加公共空间、完善配套基础设施与公共服务设施。

[第 39 条 · 可利用空间资源优先用途 · 查看 Lean 形式化](包头市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可利用空间资源优先用途。符合规划和相关规定时，可优先将可利用空地和闲置用房等资源用于增加公共空间或完善配套基础设施与公共服务设施。 -/
def priorityUsePermitted
    (plan regulations available publicSpace infrastructure publicServices : Bool) : Bool :=
  plan && regulations && available && (publicSpace || infrastructure || publicServices)

theorem planMismatchBlocksPriority
    (regulations available publicSpace infrastructure publicServices : Bool) :
    priorityUsePermitted false regulations available publicSpace infrastructure publicServices =
      false := rfl

example : priorityUsePermitted true true true false false true = true := by decide

example : priorityUsePermitted true true true false false false = false := by decide
```

</details>

> 第四十条　城市更新项目中，不具备独立占地建设公共服务设施条件的，应当经项目范围内相关业主依法共同决定，满足安全、消防、环保、卫生等法律、法规和强制性标准要求，并经住房和城乡建设、自然资源等有关部门同意的，可以将公共服务设施复合建设在商业服务业用地、商业服务业与城镇住宅混合用地上。

[第 40 条 · 城市更新公共服务设施复合建设 · 查看 Lean 形式化](包头市城市更新条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市更新公共服务设施复合建设。城市更新项目不具备独立占地建设条件时，复合建设须同时具备相关业主依法共同决定、满足法定和强制性要求及有关部门同意，并使用条文规定的两类用地之一。 -/
inductive FacilitySite where
  | commercial
  | commercialResidential
  | other

def qualifiesForCombinedConstruction
    (renewal canBuildSeparately owners standards departmentConsent : Bool)
    (site : FacilitySite) : Bool :=
  let eligibleSite := match site with
    | .commercial | .commercialResidential => true
    | .other => false
  renewal && !canBuildSeparately && owners && standards && departmentConsent && eligibleSite

theorem missingDepartmentConsentBlocksCombinedConstruction (site : FacilitySite) :
    qualifiesForCombinedConstruction true false true true false site = false := rfl

example : qualifiesForCombinedConstruction true false true true true .commercialResidential =
    true := by decide

example : qualifiesForCombinedConstruction true false true true true .other = false := by decide

example : qualifiesForCombinedConstruction true true true true true .commercial = false := by decide
```

</details>

### [包头市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100)

索引公布日 2025-12-09，施行日 2026-01-01。

> 第二十八条　五十年以上树龄的树木和具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木，经依法认定后，由市人民政府城市绿化主管部门建立档案、设置保护标志，提出具体保护措施，实行严格保护。

[第 28 条 · 树木严格保护 · 查看 Lean 形式化](包头市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 树木严格保护。五十年以上树龄或具有法定重要价值或纪念意义的树木，经依法认定后实行严格保护 -/
def strictProtectionRequired (ageYears : Nat)
    (importantValue importantCommemoration legallyRecognized : Bool) : Bool :=
  legallyRecognized && (decide (50 ≤ ageYears) || importantValue || importantCommemoration)

theorem recognizedEligibleTree (age : Nat) (v m r : Bool) (hr : r = true)
    (h : 50 ≤ age ∨ v = true ∨ m = true) : strictProtectionRequired age v m r = true := by
  rcases h with ha | hv | hm
  · simp [strictProtectionRequired, hr, ha]
  · simp [strictProtectionRequired, hr, hv]
  · simp [strictProtectionRequired, hr, hm]

example : strictProtectionRequired 50 false false true = true := by decide
example : strictProtectionRequired 49 true false true = true := by decide
example : strictProtectionRequired 50 true true false = false := by decide
example : strictProtectionRequired 49 false false true = false := by decide
```

</details>

> 第三十条　单位和个人因实际需要申请对城市道路绿化隔离带开口的，需经自然资源主管部门出具规划意见后，由道路产权单位、绿化产权单位和公安机关联合办理。相关交通安全设施应当按照国家标准与道路同时设计、同时施工、同时投入使用。

[第 30 条 · 道路绿化隔离带开口办理 · 查看 Lean 形式化](包头市城市绿化条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路绿化隔离带开口办理。相关交通安全设施应符合国家标准并与道路同时设计、同时施工、同时投入使用 -/
def facilitiesMeetRequirements (nationalStandard sameDesign sameConstruction sameService : Bool) : Bool :=
  nationalStandard && sameDesign && sameConstruction && sameService

theorem missingConcurrentStage (n d c s : Bool) (h : d = false ∨ c = false ∨ s = false) :
    facilitiesMeetRequirements n d c s = false := by
  rcases h with hd | hc | hs
  · simp [facilitiesMeetRequirements, hd]
  · simp [facilitiesMeetRequirements, hc]
  · simp [facilitiesMeetRequirements, hs]

example : facilitiesMeetRequirements true true true true = true := by decide
example : facilitiesMeetRequirements true true true false = false := by decide
example : facilitiesMeetRequirements false true true true = false := by decide
```

</details>

### [包头市城镇开发边界管理条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4)

索引公布日 2019-10-24，施行日 2019-12-01。

> 第三条　本条例所称城镇开发边界，是指城镇可以集中开发建设的地域空间边界，为一条或多条闭合的曲线，是城镇集中开发建设的空间发展控制线。
> 城镇开发边界包括城市、镇以及经依法批准设立的各类独立开发区（工业园区）的开发边界。

[第 3 条 · 城镇开发边界的几何和主体范围 · 查看 Lean 形式化](包头市城镇开发边界管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇开发边界的几何和主体范围。边界由一条或多条闭合曲线组成，涵盖城市、镇以及经依法批准设立的各类独立开发区和工业园区。 -/
inductive BoundaryArea where
  | city
  | town
  | independentZone (lawfullyEstablished : Bool)

def boundaryShapeAndArea (area : BoundaryArea) (curveCount : Nat)
    (allCurvesClosed : Bool) : Bool :=
  (0 < curveCount) && allCurvesClosed &&
    (match area with
      | .city | .town => true
      | .independentZone lawfullyEstablished => lawfullyEstablished)

theorem unapproved_independent_zone_outside_boundary_definition
    (curveCount : Nat) (allCurvesClosed : Bool) :
    boundaryShapeAndArea (.independentZone false) curveCount allCurvesClosed = false := by
  simp [boundaryShapeAndArea]

example : boundaryShapeAndArea (.independentZone true) 2 true = true := by decide
example : boundaryShapeAndArea .town 0 true = false := by decide
```

</details>

> 第九条　城镇开发边界划定应当根据城镇发展特征、趋势，分析资源环境承载力和容量，科学预测城镇规模；应当评价国土空间城镇开发适宜程度，确定城镇开发适宜区域；应当分析城市用地现状，确定城镇未来拓展方向和结构。

[第 9 条 · 城镇开发边界划定的分析、评价和确定工作 · 查看 Lean 形式化](包头市城镇开发边界管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇开发边界划定的分析、评价和确定工作。划定应结合发展特征和趋势，分析资源环境承载力与容量并预测规模，评价开发适宜程度并确定适宜区域，分析用地现状并确定未来拓展方向和结构。 -/
def delineationComplies
    (developmentConsidered capacityAnalyzed scalePredicted suitabilityEvaluated
      suitableAreasDetermined currentLandUseAnalyzed expansionDetermined : Bool) : Bool :=
  developmentConsidered && capacityAnalyzed && scalePredicted && suitabilityEvaluated &&
    suitableAreasDetermined && currentLandUseAnalyzed && expansionDetermined

theorem missing_suitability_evaluation_precludes_delineation_compliance
    (developmentConsidered capacityAnalyzed scalePredicted suitableAreasDetermined
      currentLandUseAnalyzed expansionDetermined : Bool) :
    delineationComplies developmentConsidered capacityAnalyzed scalePredicted false
      suitableAreasDetermined currentLandUseAnalyzed expansionDetermined = false := by
  simp [delineationComplies]

example : delineationComplies true true true true true true true = true := by decide
example : delineationComplies true true true true true false true = false := by decide
```

</details>

### [包头市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第四条　市人民政府对全市大气环境质量负责，各旗县区人民政府对本行政区域内的大气环境质量负责。

[第 4 条 · 市和旗县区政府环境质量责任 · 查看 Lean 形式化](包头市大气污染防治条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和旗县区政府环境质量责任。市政府对全市负责，各旗县区政府对其行政区域环境质量负责 -/
def airQualityTerritorialGovernmentDuty (airEnvironmentQuality cityGovernment bannerCountyOrDistrictGovernment withinOwnTerritory : Bool) : Bool :=
  airEnvironmentQuality && (cityGovernment || (bannerCountyOrDistrictGovernment && withinOwnTerritory))

theorem airQualityTerritorialGovernmentDutyBoundary :
    airQualityTerritorialGovernmentDuty true true true true = true ∧ airQualityTerritorialGovernmentDuty false true true true = false := by decide

example : airQualityTerritorialGovernmentDuty true true true true = true := by decide
example : airQualityTerritorialGovernmentDuty false true true true = false := by decide
```

</details>

> 第七条　市和旗县区人民政府在作出可能对大气环境产生重大影响的经济建设决策前，应当依法履行征求意见、专家论证、大气环境风险评估、合法性审查等程序，必要时进行听证。

[第 7 条 · 可能对大气环境产生重大影响的经济建设决策 · 查看 Lean 形式化](包头市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可能对大气环境产生重大影响的经济建设决策。市和旗县区政府作出此类决策前，应完成所列程序，必要时举行听证 -/
def listedDecisionProcedures (comments experts risk legality hearingNeeded hearingHeld : Bool) : Bool :=
  comments && experts && risk && legality && (!hearingNeeded || hearingHeld)

theorem missingRequiredHearingBlocksProcedure (comments experts risk legality : Bool) :
    listedDecisionProcedures comments experts risk legality true false = false := by
  simp [listedDecisionProcedures]

example : listedDecisionProcedures true true true true false false = true := by decide
example : listedDecisionProcedures true true true true true false = false := by decide
```

</details>

> 第二十三条　有下列情形之一的企业，应当实施强制性清洁生产审核：
> （一）污染物排放超过国家或者地方规定的排放标准，或者虽未超过国家或者地方规定的排放标准，但超过重点污染物排放总量控制指标的；
> （二）使用有毒有害原料进行生产或者在生产中排放有毒有害物质的；
> （三）国家规定应当实施强制性清洁生产审核的其他情形。
> 实施强制性清洁生产审核的企业，应当将审核结果向市和旗县区人民政府发展改革、生态环境部门报告，并采取便于公众知晓的方式公开，接受公众监督，但涉及商业秘密的除外。
> 鼓励其他排污单位开展自愿性清洁生产审核。

[第 23 条 · 企业强制性清洁生产审核 · 查看 Lean 形式化](包头市大气污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业强制性清洁生产审核。超标或超总量控制指标、使用有毒有害原料、排放有毒有害物质或国家规定的其他情形触发审核 -/
def mandatoryAudit (aboveStandard aboveTotal usesHarmfulMaterials emitsHarmfulSubstances
    nationallyRequired : Bool) : Bool :=
  aboveStandard || aboveTotal || usesHarmfulMaterials || emitsHarmfulSubstances || nationallyRequired

theorem excessTotalTriggersAudit (usesMaterials emitsSubstances nationallyRequired : Bool) :
    mandatoryAudit false true usesMaterials emitsSubstances nationallyRequired = true := by
  simp [mandatoryAudit]

example : mandatoryAudit false true false false false = true := by decide
example : mandatoryAudit false false false false false = false := by decide
```

</details>

> 第三十八条　本市与呼和浩特市、鄂尔多斯市、乌兰察布市共同推动呼包鄂乌区域大气污染防治科研合作，组织开展区域大气污染成因、溯源和防治政策、标准、措施等重大问题的联合研究，推动大气污染防治技术成果共享，加强技术交流和联合培训，提高区域大气污染防治水平。

[第 38 条 · 跨市科研合作及交流 · 查看 Lean 形式化](包头市大气污染防治条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市科研合作及交流。包头和呼和浩特鄂尔多斯乌兰察布开展大气污染联研、成果共享及交流培训 -/
def regionalAirResearchCooperation (fourCityCooperation jointResearch sharesResults jointTraining : Bool) : Bool :=
  fourCityCooperation && jointResearch && sharesResults && jointTraining

theorem regionalAirResearchCooperationBoundary :
    regionalAirResearchCooperation true true true true = true ∧ regionalAirResearchCooperation true true true false = false := by decide

example : regionalAirResearchCooperation true true true true = true := by decide
example : regionalAirResearchCooperation true true true false = false := by decide
```

</details>

### [包头市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626)

索引公布日 2024-06-06，施行日 2024-06-06。

> 第十一条　嘎查村民委员会、社区居民委员会成员中，应当有女性成员。嘎查村民委员会妇代会主任、社区居民委员会妇联主席的政治待遇和工作报酬应当得到保障。

[第 11 条 · 基层自治组织女性成员和有关职务待遇 · 查看 Lean 形式化](包头市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层自治组织女性成员和有关职务待遇。嘎查村民委员会和社区居民委员会应当有女性成员，并保障条文所列对应妇女组织负责人的政治待遇和工作报酬。 -/
def committeeProtection (womenMembers : Nat) (politicalTreatment workPay : Bool) : Bool :=
  decide (1 ≤ womenMembers) && politicalTreatment && workPay

theorem oneMemberWithBothProtections (womenMembers : Nat) (h : 1 ≤ womenMembers) :
    committeeProtection womenMembers true true = true := by
  simp [committeeProtection, h]

example : committeeProtection 2 true true = true := by decide
example : committeeProtection 0 true true = false := by decide
example : committeeProtection 1 true false = false := by decide
```

</details>

> 第十五条　妇女享有与男子平等的从事教育、科学、技术、文学、艺术和其他文化活动的权利。

[第 15 条 · 全文 · 查看 Lean 形式化](包头市妇女权益保障条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。妇女从事所列教育科技及文化活动享有与男子平等的权利。 -/
def equalCulturalOpportunity15 (woman education science technology literature arts otherCulturalActivity equalToMen : Bool) : Bool := woman && (education || science || technology || literature || arts || otherCulturalActivity) && equalToMen
theorem equalCulturalOpportunity15Positive : equalCulturalOpportunity15 true false false false false true false true = true := rfl
example : equalCulturalOpportunity15 true false false false false true false true = true := rfl
example : equalCulturalOpportunity15 true false false false false true false false = false := rfl
```

</details>

> 第十七条　除国家规定的特殊专业外，学校不得以性别为由拒绝录取女学生，不得提高女学生的录取标准，不得限制女学生的录取比例。

[第 17 条 · 学校录取中的性别限制及特殊专业例外 · 查看 Lean 形式化](包头市妇女权益保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校录取中的性别限制及特殊专业例外。除国家规定的特殊专业外，学校不得以性别为由拒收女学生、提高其录取标准或限制其录取比例。 -/
def prohibitedAdmissionAction (nationalSpecialMajor sexBasedRefusal sexBasedHigherStandard sexBasedQuota : Bool) : Bool :=
  !nationalSpecialMajor && (sexBasedRefusal || sexBasedHigherStandard || sexBasedQuota)

theorem quotaRestrictionOutsideException (refusal higherStandard : Bool) :
    prohibitedAdmissionAction false refusal higherStandard true = true := by
  cases refusal <;> cases higherStandard <;> decide

example : prohibitedAdmissionAction false false true false = true := by decide
example : prohibitedAdmissionAction false false false false = false := by decide
example : prohibitedAdmissionAction true true false false = false := by decide
```

</details>

> 第四十六条　医疗机构接收家庭暴力受害妇女就诊时，应当做好诊断、治疗记录，按照规定出具诊断、治疗证明。

[第 46 条 · 行政文书义务 · 查看 Lean 形式化](包头市妇女权益保障条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政文书义务。医疗机构接诊家庭暴力受害妇女时应作记录并按规定出具证明。 -/
def domesticViolenceRecords46 (medicalFacility receivesWomanVictim medicalEncounter maintainsRecords issuesDocumentation : Bool) : Bool := medicalFacility && receivesWomanVictim && medicalEncounter && maintainsRecords && issuesDocumentation
theorem domesticViolenceRecords46Positive : domesticViolenceRecords46 true true true true true = true := rfl
example : domesticViolenceRecords46 true true true true true = true := rfl
example : domesticViolenceRecords46 true true true true false = false := rfl
```

</details>

### [包头市实施《内蒙古自治区文明行为促进条例》办法](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af)

索引公布日 2025-04-09，施行日 2025-06-01。

> 第三条　文明行为促进工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持法治与德治相结合、政府主导与社会共治相结合、自律与他律相结合、倡导与规制相结合、激励与惩戒相结合的原则，构建党委统一领导、政府组织实施、部门各负其责、公众共同参与、社会协同推进的工作机制。

[第 3 条 · 文明行为促进工作的配对原则 · 查看 Lean 形式化](包头市实施《内蒙古自治区文明行为促进条例》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作的配对原则。条文要求同时落实政府主导与社会共治、自律与他律两组配对原则。 -/
def followsSelectedPairedPrinciples
    (governmentDirection sharedGovernance selfDiscipline externalDiscipline : Bool) : Bool :=
  (governmentDirection && sharedGovernance) && (selfDiscipline && externalDiscipline)

theorem pairedPrinciplesRequireBothSides :
    followsSelectedPairedPrinciples true false true false = false := by decide

example : followsSelectedPairedPrinciples true true true true = true := by decide
example : followsSelectedPairedPrinciples true true true false = false := by decide
```

</details>

> 第二十四条　各生产经营单位在开展生产经营活动过程中存在严重不文明行为，或者在大型活动中因发生不文明行为造成严重不良影响的，给予通报，有关行政主管部门可以联合市精神文明建设办公室共同约谈该单位或者大型活动的主办、承办单位和相关负责人。

[第 24 条 · 生产经营活动及大型活动通报 · 查看 Lean 形式化](包头市实施《内蒙古自治区文明行为促进条例》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营活动及大型活动通报。严重不文明经营行为或者大型活动中不文明行为造成严重不良影响的，应给予通报。 -/
def requiresPublicNotification
    (seriousBusinessConduct largeEvent uncivilConduct seriousResultFromConduct : Bool) : Bool :=
  seriousBusinessConduct || (largeEvent && uncivilConduct && seriousResultFromConduct)

theorem largeEventNeedsBothConditions :
    requiresPublicNotification false true true false = false ∧
    requiresPublicNotification false true true true = true := by decide

example : requiresPublicNotification true false false false = true := by decide
example : requiresPublicNotification false false true true = false := by decide
```

</details>

### [包头市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f)

索引公布日 2026-04-03，施行日 2026-05-01。

> 第五十一条　城市排水许可证的有效期为五年。
> 因建设工程施工需要向城市排水设施临时排放污（废）水的，由城镇排水主管部门根据建设工程工期和排水状况核发排水许可证。排水许可有效期最长不得超过施工期限。

[第 51 条 · 城市排水许可期限 · 查看 Lean 形式化](包头市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市排水许可期限。普通排水许可证有效期为五年。建设工程施工临时排放的许可有效期以施工期限为上限。 -/
def ordinaryDrainagePermitYears : Nat := 5

def temporaryDrainageTermAllowed (permitTerm constructionTerm : Nat) : Prop :=
  permitTerm ≤ constructionTerm

theorem temporaryDrainageTermBound (constructionTerm : Nat) :
    temporaryDrainageTermAllowed constructionTerm constructionTerm ∧
      ¬ temporaryDrainageTermAllowed (constructionTerm + 1) constructionTerm := by
  constructor
  · exact Nat.le_refl constructionTerm
  · exact Nat.not_succ_le_self constructionTerm

example : temporaryDrainageTermAllowed 12 12 := by unfold temporaryDrainageTermAllowed; decide
example : ¬ temporaryDrainageTermAllowed 13 12 := by unfold temporaryDrainageTermAllowed; decide
```

</details>

> 第六十条　因工程建设或者其他原因，对城市照明设施需要占用、拆除、迁移、断线的，应当经市政设施主管部门同意后，由申请人进行施工并承担费用，市政设施主管部门按照职责管理权限进行现场技术指导及监督。

[第 60 条 · 城市照明设施变更的审批与费用 · 查看 Lean 形式化](包头市市政设施管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市照明设施变更的审批与费用。占用、拆除、迁移、断线须经市政设施主管部门同意，申请人施工并负担费用。 -/
def lightingWorksComply (approval applicantPerforms applicantPays : Bool) : Bool :=
  approval && applicantPerforms && applicantPays

theorem lightingWorksRequireApprovalAndApplicantResponsibilities
    (approval applicantPerforms applicantPays : Bool) :
    lightingWorksComply approval applicantPerforms applicantPays = true ↔
      approval = true ∧ applicantPerforms = true ∧ applicantPays = true := by
  cases approval <;> cases applicantPerforms <;> cases applicantPays <;> decide

example : lightingWorksComply true true true = true := by decide
example : lightingWorksComply true true false = false := by decide
```

</details>

### [包头市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第九条　建筑垃圾应当随产随清，因施工回填或者现场利用等确需暂存建筑垃圾的，应当符合生态环境、交通安全、市容环境卫生管理规定，并不得影响周边建（构）筑物安全和居民正常生活。

[第 9 条 · 确需暂存建筑垃圾的条件 · 查看 Lean 形式化](包头市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需暂存建筑垃圾的条件。暂存须符合三类管理规定并避免影响建筑安全和居民生活 -/
def temporaryStorageAllowed (necessary ecological traffic sanitation
    buildingsSafe residentsUnaffected : Bool) : Bool :=
  necessary && ecological && traffic && sanitation && buildingsSafe && residentsUnaffected

theorem residentDisruptionDisqualifies (necessary ecological traffic sanitation buildingsSafe : Bool) :
    temporaryStorageAllowed necessary ecological traffic sanitation buildingsSafe false = false := by
  simp [temporaryStorageAllowed]

example : temporaryStorageAllowed true true true true true true = true := by decide
example : temporaryStorageAllowed true true false true true true = false := by decide
```

</details>

> 第二十四条　市和旗县区人民政府市容环境卫生主管部门应当对在监督检查中发现的安全隐患，制定整治方案并限期治理；对存在的违法行为依法查处。

[第 24 条 · 主管部门在监督检查中发现安全隐患 · 查看 Lean 形式化](包头市建筑垃圾管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门在监督检查中发现安全隐患。发现安全隐患时应制定整治方案并限期治理 -/
def hazardResponseCompliant (hazardFound planMade remediationByDeadline : Bool) : Bool :=
  !hazardFound || (planMade && remediationByDeadline)

theorem planWithoutTimelyRemediationFails :
    hazardResponseCompliant true true false = false := by decide

example : hazardResponseCompliant true true true = true := by decide
example : hazardResponseCompliant true false true = false := by decide
```

</details>

### [包头市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6)

国家库快照版本 4028abcc6127779301612814467454e6。

> 第十三条　志愿服务组织应当对志愿者、志愿服务对象的个人信息保密；除法律、法规规定应当提供的以外，未经本人同意，不得公开或者向第三方提供。

[第 13 条 · 志愿服务组织公开或向第三方提供个人信息 · 查看 Lean 形式化](包头市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务组织公开或向第三方提供个人信息。有关法律法规规定应当提供时适用例外，否则须本人同意 -/
def disclosureProhibited (publicOrThirdParty consent requiredByLaw : Bool) : Bool :=
  publicOrThirdParty && !consent && !requiredByLaw

theorem disclosureBar (publicOrThirdParty : Bool) :
    disclosureProhibited publicOrThirdParty false false = publicOrThirdParty := by
  cases publicOrThirdParty <;> rfl

example : disclosureProhibited true false false = true := rfl
example : disclosureProhibited true false true = false := rfl
```

</details>

> 第三十条　志愿服务资金主要用于：
> （一）开展志愿服务活动、推广志愿服务项目；
> （二）宣传志愿服务精神和理念；
> （三）救助因从事志愿服务活动受到损害造成生活困难的志愿者；
> （四）培训志愿者；
> （五）奖励做出突出贡献的志愿服务组织和志愿者；
> （六）为志愿者参加志愿服务活动办理必要的人身意外伤害保险；
> （七）社会捐赠的资金有约定的，按照约定使用；
> （八）其他与志愿服务有关的事项。

[第 30 条 · 志愿服务资金用于救助志愿者 · 查看 Lean 形式化](包头市志愿服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务资金用于救助志愿者。救助用途涉及因从事志愿服务受到损害且该损害造成生活困难 -/
def listedVolunteerRescue (harmFromVolunteering hardshipFromHarm : Bool) : Bool :=
  harmFromVolunteering && hardshipFromHarm

theorem rescueRequiresHardship (harmFromVolunteering : Bool) :
    listedVolunteerRescue harmFromVolunteering false = false := by
  cases harmFromVolunteering <;> rfl

example : listedVolunteerRescue true true = true := rfl
example : listedVolunteerRescue true false = false := rfl
```

</details>

### [包头市未成年人保护条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617)

索引公布日 2024-06-06，施行日 2024-06-06。

> 第二十八条　禁止制作、复制、出版、发布、传播含有宣扬淫秽、色情、暴力、邪教、迷信、赌博、引诱自杀、恐怖主义、分裂主义、极端主义等危害未成年人身心健康内容的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息等。

[第 28 条 · 行政禁令 · 查看 Lean 形式化](包头市未成年人保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政禁令。禁止以所列媒介制作复制出版发布传播危害未成年人身心健康的法定内容。 -/
def minorHarmfulMediaBan28 (coveredMedium prohibitedHarmfulContent production reproduction publication release dissemination : Bool) : Bool := coveredMedium && prohibitedHarmfulContent && (production || reproduction || publication || release || dissemination)
theorem minorHarmfulMediaBan28Positive : minorHarmfulMediaBan28 true true false false false false true = true := rfl
example : minorHarmfulMediaBan28 true true false false false false true = true := rfl
example : minorHarmfulMediaBan28 true false false false false false true = false := rfl
```

</details>

> 第二十九条　禁止组织、胁迫、诱骗、利用未成年人乞讨、卖艺表演。
> 禁止动员、组织未成年人参加救火、救灾、防洪、制止暴力行为、抢救溺水者、可能接触爆炸、有毒、放射性等可能危及其人身健康和生命安全的活动。

[第 29 条 · 组织、胁迫、诱骗或利用未成年人乞讨和卖艺 · 查看 Lean 形式化](包头市未成年人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织、胁迫、诱骗或利用未成年人乞讨和卖艺。将第一款列举的行为方式及其活动对象同时纳入判断。 -/
def prohibitedBeggingOrPerformance
    (minor begging performance organizes coerces deceives uses : Bool) : Bool :=
  minor && (begging || performance) && (organizes || coerces || deceives || uses)

theorem exploitationProhibited (begging performance : Bool)
    (activity : (begging || performance) = true) :
    prohibitedBeggingOrPerformance true begging performance false false false true = true := by
  simp [prohibitedBeggingOrPerformance, activity]

example : prohibitedBeggingOrPerformance true false true false true false false = true := by decide
example : prohibitedBeggingOrPerformance true true false false false false false = false := by decide
```

</details>

> 第四十二条　市、旗县区人民政府应当采取措施，加强对未成年人托管服务机构的监督管理，对存在治安、消防等安全隐患，工作人员、卫生等不符合条件的未成年人托管服务机构，应当及时责令整改，依法进行处理。对无证经营的未成年人托管服务机构，依法予以取缔。
> 未成年人托管服务机构的管理办法由市人民政府制定。

[第 42 条 · 未成年人托管机构整改与取缔 · 查看 Lean 形式化](包头市未成年人保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人托管机构整改与取缔。存在安全隐患或不符合条件时责令整改，无证经营时依法取缔。 -/
def correctionRequired (childcare safetyHazard staffNoncompliance hygieneNoncompliance : Bool) : Bool :=
  childcare && (safetyHazard || staffNoncompliance || hygieneNoncompliance)

def closureRequired (childcare operating licensed : Bool) : Bool :=
  childcare && operating && !licensed

theorem licensedUnsafeCareRequiresCorrection (staffNoncompliance hygieneNoncompliance : Bool) :
    correctionRequired true true staffNoncompliance hygieneNoncompliance = true ∧
    closureRequired true true true = false := by
  simp [correctionRequired, closureRequired]

example : correctionRequired true false false true = true := by decide
example : correctionRequired true false false false = false := by decide
example : closureRequired true true false = true := by decide
example : closureRequired true false false = false := by decide
```

</details>

### [包头市残疾人保障条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704)

国家库快照版本 4028abcc612777930161286855602704。

> 第二十条　用人单位安排残疾人就业，应当与残疾职工签订劳动合同；按时足额支付残疾职工工资，并依法缴纳养老、医疗、失业、工伤及生育等社会保险；对合同期满的残疾职工优先续签合同。

[第 20 条 · 用人单位安排残疾人就业时的劳动合同与待遇 · 查看 Lean 形式化](包头市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位安排残疾人就业时的劳动合同与待遇。应签订劳动合同、按时足额支付工资并依法缴纳社会保险 -/
def meetsEmploymentBasics (signed onTime paidInFull insured : Bool) : Prop :=
  signed = true ∧ onTime = true ∧ paidInFull = true ∧ insured = true

theorem wageConditionsNecessary (signed onTime paidInFull insured : Bool)
    (compliance : meetsEmploymentBasics signed onTime paidInFull insured) :
    onTime = true ∧ paidInFull = true :=
  ⟨compliance.2.1, compliance.2.2.1⟩

example : meetsEmploymentBasics true true true true := by unfold meetsEmploymentBasics; decide
example : ¬ meetsEmploymentBasics true true false true := by unfold meetsEmploymentBasics; decide
```

</details>

> 第二十三条　市和旗县区人民政府要制定措施，完善残疾人社会保障机制，通过多种渠道救助生活困难的残疾人和残疾人家庭，保障和改善残疾人的基本生活。
> 丧失劳动能力、无扶养人或者扶养人不具有扶养能力、无生活来源的残疾人，在城镇的，由社会福利院收养；在农村牧区的，由敬老院收养或者按“五保”规定供养。
> 市和旗县区人民政府鼓励和扶持社会力量，兴办残疾人供养、托养服务机构。

[第 23 条 · 城镇残疾人的社会福利院收养条件 · 查看 Lean 形式化](包头市残疾人保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇残疾人的社会福利院收养条件。丧失劳动能力、无生活来源且无扶养人或其无扶养能力时，城镇对象由社会福利院收养 -/
def qualifiesForUrbanWelfareHome (urban unableToWork noIncome noSupporter supporterIncapable : Bool) : Prop :=
  urban = true ∧ unableToWork = true ∧ noIncome = true ∧
    (noSupporter = true ∨ supporterIncapable = true)

theorem incapableSupporterSatisfiesCondition (noSupporter : Bool) :
    qualifiesForUrbanWelfareHome true true true noSupporter true :=
  ⟨rfl, rfl, rfl, Or.inr rfl⟩

example : qualifiesForUrbanWelfareHome true true true false true := by
  unfold qualifiesForUrbanWelfareHome
  decide
example : ¬ qualifiesForUrbanWelfareHome true true true false false := by
  unfold qualifiesForUrbanWelfareHome
  decide
```

</details>

### [包头市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b)

索引公布日 2026-09-20，施行日 2026-11-01。

> 第三条　气象灾害防御工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循以人为本、科学防御、部门联动、社会参与、预防为主、防抗结合、统筹规划、分工合作、分级负责的原则。

[第 3 条 · 气象灾害防御的工作原则 · 查看 Lean 形式化](包头市气象灾害防御条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象灾害防御的工作原则。工作原则包括党的领导、以铸牢中华民族共同体意识为主线，以及条文列举的九项原则。 -/
inductive GovernancePrinciple where
  | partyLeadership | nationalCommunity | peopleFirst | scienceBased
  | departmentCoordination | publicParticipation | preventionFirst
  | preventionAndResponse | integratedPlanning | divisionAndCooperation | tieredAccountability
  deriving DecidableEq

def coversPrinciples (principles : List GovernancePrinciple) : Bool :=
  ([.partyLeadership, .nationalCommunity, .peopleFirst, .scienceBased,
    .departmentCoordination, .publicParticipation, .preventionFirst,
    .preventionAndResponse, .integratedPlanning, .divisionAndCooperation,
    .tieredAccountability] : List GovernancePrinciple).all (fun p => principles.contains p)

theorem missing_tiered_accountability (principles : List GovernancePrinciple)
    (h : GovernancePrinciple.tieredAccountability ∉ principles) :
    coversPrinciples principles = false := by
  simp [coversPrinciples, List.all_cons, h]

example : coversPrinciples [.partyLeadership, .nationalCommunity, .peopleFirst, .scienceBased,
    .departmentCoordination, .publicParticipation, .preventionFirst, .preventionAndResponse,
    .integratedPlanning, .divisionAndCooperation, .tieredAccountability] = true := by decide
example : coversPrinciples [.preventionFirst] = false := by decide
```

</details>

> 第九条　全市各机关、企业事业单位、基层组织和个人应当对根据气象灾害防御规划在其用地范围内建设气象灾害防御设施给予配合；发现气象灾害防御设施受到损坏的，及时通报当地气象主管机构。

[第 9 条 · 防御设施配合与通报 · 查看 Lean 形式化](包头市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防御设施配合与通报。按防御规划在用地范围内建设要求配合；发现设施损坏则单独触发及时通报当地气象主管机构的义务。 -/
def facilityDuties (planned withinLand discoveredDamage : Bool) : Bool × Bool :=
  (planned && withinLand, discoveredDamage)

theorem damageReportIndependent (planned withinLand : Bool) :
    (facilityDuties planned withinLand true).2 = true := by
  rfl

example : facilityDuties true true false = (true, false) := by decide
example : facilityDuties true false true = (false, true) := by decide
```

</details>

> 第十五条　大型建设工程、重点工程、爆炸和火灾危险环境、人员密集场所等项目应当进行雷电灾害风险评估，以确保公共安全。

[第 15 条 · 三类工程或场所的行政评估义务 · 查看 Lean 形式化](包头市气象灾害防御条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类工程或场所的行政评估义务。大型建设工程、重点工程、人员密集场所应当进行雷电灾害风险评估。 -/
def requiresAssessment (largeConstruction keyProject crowdedVenue : Bool) : Bool :=
  largeConstruction || keyProject || crowdedVenue

theorem key_project_requires_assessment (largeConstruction crowdedVenue : Bool) :
    requiresAssessment largeConstruction true crowdedVenue = true := by
  simp [requiresAssessment]

example : requiresAssessment false false true = true := by decide
example : requiresAssessment false false false = false := by decide
```

</details>

> 第二十五条　大型群众性活动的主办者或者承办者应当将气象安全影响因素纳入应急救援预案，并根据天气变化情况调整活动时间、活动方案等或者采取相应的应急处置措施，确保活动安全。

[第 25 条 · 大型群众性活动预案及应急响应 · 查看 Lean 形式化](包头市气象灾害防御条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型群众性活动预案及应急响应。主办者或承办者应将气象安全因素纳入预案；天气变化时，调整活动时间、调整活动方案或采取相应应急处置措施。 -/
def eventWeatherCompliance (planIncludesWeather weatherChanged adjustedTime
    adjustedPlan emergencyMeasures : Bool) : Bool :=
  planIncludesWeather &&
    (!weatherChanged || adjustedTime || adjustedPlan || emergencyMeasures)

theorem weatherChangeRequiresResponse (planIncludesWeather : Bool) :
    eventWeatherCompliance planIncludesWeather true false false false = false := by
  cases planIncludesWeather <;> decide

example : eventWeatherCompliance true true false true false = true := by decide
example : eventWeatherCompliance true true false false false = false := by decide
example : eventWeatherCompliance true false false false false = true := by decide
```

</details>

> 第三十八条　本条例自2026年11月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [包头市水土保持条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十五条　水土保持方案实行分级审批制度。除由国家和自治区审批的开发建设项目外，市和旗县区人民政府及其有关部门审批、核准、备案的生产建设项目，其水土保持方案由同级人民政府水行政主管部门审批。
> 水土保持方案未经原审批部门批准不得变更。

[第 15 条 · 水土保持方案分级审批 · 查看 Lean 形式化](包头市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持方案分级审批。市或旗县区办理且不属于国家或自治区审批例外的项目，由同级水行政主管部门审批方案。 -/
def sameLevelWaterApproval (higherLevelApproval localProcessing : Bool) : Bool :=
  !higherLevelApproval && localProcessing

theorem higherApprovalExcludesLocalRule (localProcessing : Bool) :
    sameLevelWaterApproval true localProcessing = false := rfl

example : sameLevelWaterApproval false true = true := rfl
example : sameLevelWaterApproval false false = false := rfl
```

</details>

> 第二十条　使用专项经费正在治理的水土保持项目区，除安排水土保持建设项目外，不再安排其他建设项目。

[第 20 条 · 全文 · 查看 Lean 形式化](包头市水土保持条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。使用专项经费治理的项目区内不得安排其他建设项目。 -/
def soilConservationProjectLimit20 (projectAreaUnderTreatment specialFunds soilConservationConstruction : Bool) : Bool := projectAreaUnderTreatment && specialFunds && !soilConservationConstruction
theorem soilConservationProjectLimit20Positive : soilConservationProjectLimit20 true true false = true := rfl
example : soilConservationProjectLimit20 true true false = true := rfl
example : soilConservationProjectLimit20 true true true = false := rfl
```

</details>

> 第二十九条　对可能造成严重水土流失的大中型生产建设项目，生产建设单位应当自行或者委托具有相应技术条件的机构对生产建设活动造成的水土流失进行监测，并将监测情况按季度上报当地水行政主管部门。
> 实施水土保持区域评估的开发区，已由开发区管理机构统一开展水土保持监测的，区域内项目可不再单独开展监测。

[第 29 条 · 项目水土流失单独监测 · 查看 Lean 形式化](包头市水土保持条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目水土流失单独监测。可能造成严重水土流失的大中型项目应监测。实施区域评估且已由开发区管理机构统一监测的开发区内项目可免单独监测。 -/
def separateMonitoringRequired
    (mediumOrLarge seriousRisk assessedDevelopmentZone unifiedMonitoring : Bool) : Bool :=
  (mediumOrLarge && seriousRisk) && !(assessedDevelopmentZone && unifiedMonitoring)

theorem assessmentAloneDoesNotExempt :
    separateMonitoringRequired true true true false = true := rfl

example : separateMonitoringRequired true true false true = true := rfl
example : separateMonitoringRequired true true true true = false := rfl
```

</details>

### [包头市水资源管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十二条　市人民政府健全用水权初始分配制度，建立水权交易机制，推进用水权市场化交易。

[第 12 条 · 用水权制度建设 · 查看 Lean 形式化](包头市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用水权制度建设。制度任务涵盖健全初始分配制度、建立交易机制并推进市场化交易 -/
def coversWaterRightsTasks
    (improvesInitialAllocation establishesTradingMechanism advancesMarketTrading : Bool) :
    Bool :=
  improvesInitialAllocation && establishesTradingMechanism && advancesMarketTrading

theorem initialAllocationRequiredForCoverage :
    coversWaterRightsTasks false true true = false := by
  decide

example : coversWaterRightsTasks true true true = true := by decide
example : coversWaterRightsTasks true false true = false := by decide
```

</details>

> 第二十七条　推动创新节水服务模式，引导公共机构、公共建筑、高耗水工业、高耗水服务业、农业灌溉、供水管网漏损控制等领域实行合同节水管理。

[第 27 条 · 合同节水管理列举领域 · 查看 Lean 形式化](包头市水资源管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合同节水管理列举领域。将六个明确列举的领域纳入合同节水管理引导范围，列举为开放式 -/
inductive WaterSavingSector
  | publicInstitution | publicBuilding | waterIntensiveIndustry
  | waterIntensiveService | agriculturalIrrigation | networkLeakControl
  | other
  deriving DecidableEq

def namedForContractManagement (sector : WaterSavingSector) : Bool :=
  ([.publicInstitution, .publicBuilding, .waterIntensiveIndustry,
    .waterIntensiveService, .agriculturalIrrigation, .networkLeakControl] :
    List WaterSavingSector).contains sector

theorem guidanceNamesIrrigationAndLeakControl :
    namedForContractManagement .agriculturalIrrigation = true ∧
    namedForContractManagement .networkLeakControl = true := by
  decide

example : namedForContractManagement .publicBuilding = true := by decide
example : namedForContractManagement .other = false := by decide
```

</details>

### [包头市永久基本农田保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097)

索引公布日 2019-06-28，施行日 2019-10-01。

> 第十二条　因依法占用或者灾毁等造成永久基本农田减少的，按照“数量不减、质量不降、布局稳定”的要求，优先在永久基本农田储备区内补充划定。

[第 12 条 · 补充划定的三项要求 · 查看 Lean 形式化](包头市永久基本农田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补充划定的三项要求。永久基本农田减少后的补充划定应保持数量、质量和布局，优先使用储备区；此处建模三项要求 -/
def meetsReplacementRequirements (quantityMaintained qualityMaintained
    layoutStable : Bool) : Bool :=
  quantityMaintained && qualityMaintained && layoutStable

theorem noQualityDeclineRequired (quantity layout : Bool) :
    meetsReplacementRequirements quantity false layout = false := by
  simp [meetsReplacementRequirements]

example : meetsReplacementRequirements true true true = true := by decide
example : meetsReplacementRequirements true true false = false := by decide
```

</details>

> 第二十条　违反本条例规定，违法占用或者破坏永久基本农田的，由市、旗县区人民政府自然资源部门依照国务院《基本农田保护条例》有关规定予以处罚。

[第 20 条 · 对非法占用或破坏的处罚机关 · 查看 Lean 形式化](包头市永久基本农田保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对非法占用或破坏的处罚机关。对违反本条例而违法占用或者破坏永久基本农田的行为，由市或旗县区人民政府自然资源部门依所引规定处罚 -/
inductive FarmlandEnforcementOffice where
  | municipalNaturalResources
  | bannerCountyOrDistrictNaturalResources
  | other
  deriving DecidableEq

def farmlandPenaltyAuthority (office : FarmlandEnforcementOffice)
    (unlawfulOccupation unlawfulDamage : Bool) : Bool :=
  (decide (office = .municipalNaturalResources) ||
    decide (office = .bannerCountyOrDistrictNaturalResources)) &&
    (unlawfulOccupation || unlawfulDamage)

theorem illegalOccupationRequiresNaturalResourcesDepartment
    (office : FarmlandEnforcementOffice) (damage : Bool) :
    farmlandPenaltyAuthority office true damage = true ↔
      office = .municipalNaturalResources ∨ office = .bannerCountyOrDistrictNaturalResources := by
  simp [farmlandPenaltyAuthority, Bool.or_eq_true]

example : farmlandPenaltyAuthority .bannerCountyOrDistrictNaturalResources false true = true := by
  decide

example : farmlandPenaltyAuthority .other true true = false := by decide
```

</details>

### [包头市河道管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888)

索引公布日 2024-08-05，施行日 2024-08-05。

> 第五条　河道管理、整治和堤防维护的经费，按照分级负责的原则，由市和旗县区人民政府根据实际需要列入同级年度财政预算。

[第 5 条 · 河道经费的本级预算列支 · 查看 Lean 形式化](包头市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道经费的本级预算列支。市及旗县区政府依据实际需要，将河道管理、整治和堤防维护经费列入同级年度财政预算 -/
inductive BudgetLevel where
  | city | countyDistrict | other

inductive RiverExpense where
  | management | rehabilitation | leveeMaintenance | other

def budgetAtSameLevel (level : BudgetLevel) (expense : RiverExpense) (actualNeed : Bool) : Bool :=
  match level, expense with
  | .other, _ => false
  | _, .other => false
  | _, _ => actualNeed

theorem countyLeveeMaintenanceBudget :
    budgetAtSameLevel .countyDistrict .leveeMaintenance true = true := by decide

example : budgetAtSameLevel .city .rehabilitation true = true := by decide
example : budgetAtSameLevel .city .rehabilitation false = false := by decide
```

</details>

> 第十五条　河道按照下列规定设立管理范围：
> （一）有堤防的河道，为两岸堤防之间的水域、滩地、行洪区、堤防、防洪通道及护堤地（哈德门沟、昆都仑河、四道沙河、二道沙河、东河、五当沟、水涧沟、美岱沟等黄河一级支流护堤地为堤防两侧外坡堤脚向外30米，其他河道护堤地为堤防两侧外坡堤脚向外20米）；
> （二）无堤防的河道，根据历史最高洪水位或者规划设计洪水位确定。
> 河道有堤防的河段按照下列规定设立保护范围：
> （一）黄河一级支流河道管理范围外30米；
> （二）其他河道管理范围外20米。

[第 15 条 · 有堤防河段的护堤地与保护范围 · 查看 Lean 形式化](包头市河道管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有堤防河段的护堤地与保护范围。护堤地从两侧外坡堤脚起算，保护范围从河道管理范围边界起算，黄河一级支流均为30米，其他河道均为20米 -/
def leveedRiverWidths (hasLevee primaryYellowRiverTributary : Bool) : Option (Nat × Nat) :=
  if hasLevee then
    let width := if primaryYellowRiverTributary then 30 else 20
    some (width, width)
  else none

theorem leveedPrimaryTributaryWidths :
    leveedRiverWidths true true = some (30, 30) := by decide

example : leveedRiverWidths true false = some (20, 20) := by decide
example : leveedRiverWidths false true = none := by decide
```

</details>

### [包头市治理货物运输超限超载条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350)

索引公布日 2024-12-09，施行日 2025-01-01。

> 第十六条　市和旗县区人民政府交通运输主管部门应当通过进驻或者巡查等方式，对重点货物装载源头单位实施监督管理；监督管理可以联合其他负有安全生产监督管理职责的部门实施。

[第 16 条 · 重点货物装载源头单位监督管理 · 查看 Lean 形式化](包头市治理货物运输超限超载条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点货物装载源头单位监督管理。市和旗县区交通运输主管部门应监督重点单位，可联合负有安全生产监督管理职责的部门 -/
inductive OversightMethod where
  | onsite | inspection | other

def namedOversight (keyUnit : Bool) (method : OversightMethod)
    (joint partnerHasSafetyDuty : Bool) : Bool :=
  keyUnit && (match method with | .onsite | .inspection => true | .other => false)
    && (!joint || partnerHasSafetyDuty)

theorem inspectionMayBeIndependent (partnerHasSafetyDuty : Bool) :
    namedOversight true .inspection false partnerHasSafetyDuty = true := rfl

example : namedOversight true .onsite true true = true := by decide
example : namedOversight true .inspection true false = false := by decide
```

</details>

> 第二十四条　市和旗县区人民政府交通运输主管部门可以在货物运输主要通道、重要桥梁入口、普通公路、农村牧区公路等重点路段和节点设置路面动态检测技术监控设备，对货物运输车辆进行超限超载运输检测，并将货物运输车辆检测信息实时传输至治理货物运输超限超载信息平台。

[第 24 条 · 货物运输车辆路面动态检测 · 查看 Lean 形式化](包头市治理货物运输超限超载条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 货物运输车辆路面动态检测。可在重点路段节点设置设备，车辆检测信息须实时传输至治理信息平台 -/
def transmissionCompliant (detected realTime toGovernancePlatform : Bool) : Bool :=
  !detected || (realTime && toGovernancePlatform)

theorem detectedInformationRequiresRealTimePlatform (realTime platform : Bool) :
    transmissionCompliant true realTime platform = (realTime && platform) := rfl

example : transmissionCompliant true true true = true := by decide
example : transmissionCompliant true true false = false := by decide
```

</details>

### [包头市湿地保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170)

索引公布日 2014-08-18，施行日 2014-08-18。

> 第二十条　除抢险、救灾和居民生活用水外，在湿地取水或者拦截水源，不得影响湿地合理水位或者截断湿地水系与外围水系的联系。

[第 20 条 · 湿地取水和拦截水源 · 查看 Lean 形式化](包头市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地取水和拦截水源。除抢险、救灾和居民生活用水外，在湿地取水或拦截水源时不得影响合理水位或截断与外围水系的联系。 -/
def wetlandWaterViolation (takingOrIntercepting exemptPurpose affectsLevel seversConnection : Bool) :
    Bool :=
  takingOrIntercepting && !exemptPurpose && (affectsLevel || seversConnection)

theorem severingConnectionViolates (affectsLevel : Bool) :
    wetlandWaterViolation true false affectsLevel true = true := by
  cases affectsLevel <;> decide

example : wetlandWaterViolation true false true false = true := by decide
example : wetlandWaterViolation true false false false = false := by decide
example : wetlandWaterViolation true true true true = false := by decide
```

</details>

> 第二十二条　禁止在湿地保护范围内从事下列行为：
> （一） 违反环境保护法律、法规规定，向湿地排放污废水、倾倒固体废弃物或者其他有毒有害污染物的；
> （二） 开垦、采石、采砂、取土的；
> （三） 捡拾鸟卵以及其他破坏鸟类繁殖的；
> （四） 其他破坏湿地的行为。
> 前款第（二）项规定，因防洪、防汛、抢险采石、采砂、取土的除外。

[第 22 条 · 第一款第（二）项及其例外 · 查看 Lean 形式化](包头市湿地保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第（二）项及其例外。湿地保护范围内禁止开垦、采石、采砂、取土。因防洪、防汛、抢险采石、采砂、取土属于例外。 -/
inductive WetlandLandAction where
  | reclaim | quarry | extractSand | takeSoil
  deriving DecidableEq

def landActionProhibited (inProtectedArea emergencyPurpose : Bool)
    (action : WetlandLandAction) : Bool :=
  inProtectedArea && (decide (action = .reclaim) || !emergencyPurpose)

theorem exceptionDistinguishesActions :
    landActionProhibited true true .reclaim = true ∧
      landActionProhibited true true .extractSand = false := by decide

example : landActionProhibited true false .takeSoil = true := by decide
example : landActionProhibited false false .quarry = false := by decide
```

</details>

### [包头市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6)

索引公布日 2025-12-09，施行日 2026-01-01。

> 第二十五条　管道燃气用户需要改动、拆除固定燃气设施的，应当按照国家技术规范，经燃气企业同意后，由具有燃气施工资质的企业组织施工，所需费用由用户承担。

[第 25 条 · 固定燃气设施改动拆除的同意和费用 · 查看 Lean 形式化](包头市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定燃气设施改动拆除的同意和费用。管道燃气用户提出改动或拆除固定设施的需求时，有义务取得燃气企业的事前同意。 -/
def supplierConsentDuty (pipelineUser fixedFacility changing removing : Bool) : Bool :=
  pipelineUser && fixedFacility && (changing || removing)

theorem supplierConsentDuty_iff (a b c d : Bool) :
    supplierConsentDuty a b c d = true ↔
      a = true ∧ b = true ∧ (c = true ∨ d = true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

example : supplierConsentDuty true true false true = true := by decide
example : supplierConsentDuty true false true false = false := by decide
```

</details>

> 第二十九条　燃气用户有权就燃气经营的收费和服务向燃气经营单位查询，认为不符合收费或者服务标准的，可以向有关行政主管部门投诉，有关部门应当及时处理。

[第 29 条 · 燃气收费和服务投诉 · 查看 Lean 形式化](包头市燃气管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气收费和服务投诉。燃气用户认为收费或服务不符合标准，可向有关行政主管部门投诉。 -/
def administrativeComplaintAllowed (gasUser disputesCharge disputesService : Bool) : Bool :=
  gasUser && (disputesCharge || disputesService)

theorem administrativeComplaintAllowed_iff (a b c : Bool) :
    administrativeComplaintAllowed a b c = true ↔
      a = true ∧ (b = true ∨ c = true) := by
  cases a <;> cases b <;> cases c <;> decide

example : administrativeComplaintAllowed true false true = true := by decide
example : administrativeComplaintAllowed true false false = false := by decide
```

</details>

### [包头市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475)

国家库快照版本 4028abcc612777930161282281a96475。

> 第三条　爱国卫生工作坚持政府组织、属地管理、成员单位分工负责、全民参与、社会监督、统筹协调、科学治理的原则。

[第 3 条 · 爱国卫生工作的一般治理原则 · 查看 Lean 形式化](包头市爱国卫生工作条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生工作的一般治理原则。爱国卫生工作的治理安排须贯彻政府组织、属地管理、成员单位分工负责、全民参与、社会监督、统筹协调、科学治理。 -/
inductive SanitationPrinciple where
  | governmentOrganization | territorialManagement | memberResponsibilities
  | publicParticipation | publicOversight | coordination | scienceBased
  deriving DecidableEq

def accountsForPrinciples (principles : List SanitationPrinciple) : Bool :=
  ([.governmentOrganization, .territorialManagement, .memberResponsibilities,
    .publicParticipation, .publicOversight, .coordination, .scienceBased] :
    List SanitationPrinciple).all (fun p => principles.contains p)

theorem public_oversight_required (principles : List SanitationPrinciple)
    (h : SanitationPrinciple.publicOversight ∉ principles) :
    accountsForPrinciples principles = false := by
  simp [accountsForPrinciples, List.all_cons, h]

example : accountsForPrinciples [.governmentOrganization, .territorialManagement,
    .memberResponsibilities, .publicParticipation, .publicOversight,
    .coordination, .scienceBased] = true := by decide
example : accountsForPrinciples [.governmentOrganization, .territorialManagement,
    .memberResponsibilities, .publicParticipation, .coordination, .scienceBased] = false := by decide
```

</details>

> 第十八条　苏木乡镇人民政府、街道办事处以及嘎查村民委员会、居民委员会、社区工作站应当在所辖区域内，设置健康教育宣传栏，通过各种形式向居民普及卫生与健康教育知识。

[第 18 条 · 所辖区域内的健康教育宣传栏 · 查看 Lean 形式化](包头市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所辖区域内的健康教育宣传栏。本条列举的基层机关和组织应当在所辖区域内设置健康教育宣传栏。 -/
inductive OutreachBody where
  | sumuTownshipGovernment | subdistrictOffice | gachaaVillageCommittee
  | residentsCommittee | communityWorkStation | other

def listedOutreachBody : OutreachBody → Bool
  | .sumuTownshipGovernment | .subdistrictOffice | .gachaaVillageCommittee
  | .residentsCommittee | .communityWorkStation => true
  | .other => false

def boardDutyApplies (body : OutreachBody) (withinJurisdiction : Bool) : Bool :=
  listedOutreachBody body && withinJurisdiction

theorem healthEducationBoardWithinJurisdiction (body : OutreachBody) (withinJurisdiction : Bool) :
    boardDutyApplies body withinJurisdiction = true ↔
      (body = .sumuTownshipGovernment ∨ body = .subdistrictOffice ∨
       body = .gachaaVillageCommittee ∨ body = .residentsCommittee ∨
       body = .communityWorkStation) ∧ withinJurisdiction = true := by
  cases body <;> cases withinJurisdiction <;> simp [boardDutyApplies, listedOutreachBody]

example : boardDutyApplies .subdistrictOffice true = true := rfl
example : boardDutyApplies .communityWorkStation false = false := rfl
example : boardDutyApplies .other true = false := rfl
```

</details>

> 第二十一条　市和旗县区爱卫会应当根据本行政区域人口分布、病媒生物密度、传染病流行等情况确定病媒生物重点预防控制地区、场所，提出具体的预防控制目标和要求。

[第 21 条 · 市和旗县区爱卫会的行政工作产出 · 查看 Lean 形式化](包头市爱国卫生工作条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和旗县区爱卫会的行政工作产出。市和旗县区爱卫会须确定重点地区及场所，并提出具体目标和要求。 -/
inductive CommitteeLevel where
  | city | bannerCountyOrDistrict

def fulfilsDesignationDuty (level : CommitteeLevel) (designatedAreasAndSites
    specificObjectives specificRequirements : Bool) : Bool :=
  match level with
  | .city | .bannerCountyOrDistrict =>
    designatedAreasAndSites && specificObjectives && specificRequirements

theorem specific_requirements_are_necessary (level : CommitteeLevel) :
    fulfilsDesignationDuty level true true false = false := by
  cases level <;> decide

example : fulfilsDesignationDuty .city true true true = true := by decide
example : fulfilsDesignationDuty .bannerCountyOrDistrict true false true = false := by decide
```

</details>

> 第二十四条　食品生产经营单位、娱乐场所、医院、机场、车站、公园、宾馆、饭店、网吧、商场超市、粮库、集贸市场、单位食堂、集体宿舍、养殖场、建筑工地、废品收购站、垃圾处理场、垃圾转运站、公厕等容易孳生或者栖息病媒生物的场所，应当建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，进行经常性病媒生物杀灭工作，病媒生物密度应当达到国家规定的标准。

[第 24 条 · 适用场所的制度建设义务 · 查看 Lean 形式化](包头市爱国卫生工作条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用场所的制度建设义务。本条所适用的场所应当建立健全病媒生物预防控制制度。 -/
def institutionalDutyMet (coveredSite systemEstablished systemMaintained : Bool) : Bool :=
  !coveredSite || (systemEstablished && systemMaintained)

theorem covered_site_needs_system (systemMaintained : Bool) :
    institutionalDutyMet true false systemMaintained = false := by
  simp [institutionalDutyMet]

example : institutionalDutyMet true true true = true := by decide
example : institutionalDutyMet true true false = false := by decide
```

</details>

> 第二十七条　对于违反爱国卫生有关规定的行为，任何单位和个人有权劝阻，并可以向有关行政管理部门或者爱国卫生工作机构举报。

[第 27 条 · 举报受理渠道 · 查看 Lean 形式化](包头市爱国卫生工作条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报受理渠道。单位和个人可将违反爱国卫生有关规定的行为向有关行政管理部门或者爱国卫生工作机构举报。 -/
inductive ReportRecipient where
  | relevantAdministrativeDepartment | patrioticHealthWorkAgency | other

def listedReportRecipient : ReportRecipient → Bool
  | .relevantAdministrativeDepartment | .patrioticHealthWorkAgency => true
  | .other => false

def mayReportViolation (violatesRelevantRules : Bool) (recipient : ReportRecipient) : Bool :=
  violatesRelevantRules && listedReportRecipient recipient

theorem reportToListedPatrioticHealthRecipients (violatesRelevantRules : Bool)
    (recipient : ReportRecipient) :
    mayReportViolation violatesRelevantRules recipient = true ↔
      violatesRelevantRules = true ∧
      (recipient = .relevantAdministrativeDepartment ∨ recipient = .patrioticHealthWorkAgency) := by
  cases violatesRelevantRules <;> cases recipient <;>
    simp [mayReportViolation, listedReportRecipient]

example : mayReportViolation true .patrioticHealthWorkAgency = true := rfl
example : mayReportViolation true .other = false := rfl
example : mayReportViolation false .relevantAdministrativeDepartment = false := rfl
```

</details>

### [包头市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad)

索引公布日 2022-12-12，施行日 2023-01-01。

> 第十五条　一个物业管理区域成立一个业主大会。
> 在一个物业管理区域内，已交付使用的物业建筑面积达到百分之五十以上的，或者已交付使用的物业建筑面积达到百分之三十不足百分之五十，但是使用已超过二年的，应当筹备成立业主大会。

[第 15 条 · 筹备成立业主大会的交付比例与使用期限 · 查看 Lean 形式化](包头市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 筹备成立业主大会的交付比例与使用期限。交付比例以已交付使用面积和总建筑面积的整数比计算，期限布尔值表示已超过二年。 -/
def shouldPrepareAssembly (delivered total : Nat) (overTwoYears : Bool) : Prop :=
  0 < total ∧
    (50 * total ≤ 100 * delivered ∨ (30 * total ≤ 100 * delivered ∧ overTwoYears = true))

theorem intermediateShareTriggersAfterTwoYears (delivered total : Nat)
    (positive : 0 < total) (lower : 30 * total ≤ 100 * delivered) :
    shouldPrepareAssembly delivered total true :=
  ⟨positive, Or.inr ⟨lower, rfl⟩⟩

example : shouldPrepareAssembly 50 100 false := by unfold shouldPrepareAssembly; decide
example : ¬ shouldPrepareAssembly 49 100 false := by unfold shouldPrepareAssembly; decide
```

</details>

> 第二十三条　物业服务人承接分期开发建设的前期物业服务项目，可以根据开发建设的进度对符合交付条件的物业分期查验承接。建设单位与物业服务人应当在承接最后一期物业时，办理物业整体交接手续。

[第 23 条 · 分期承接物业的整体交接 · 查看 Lean 形式化](包头市物业管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分期承接物业的整体交接。对分期开发建设的前期物业服务项目，以承接最后一期为整体交接的触发条件。 -/
def requiresOverallHandover (phasedPreliminaryProject acceptingLastPhase : Bool) : Bool :=
  phasedPreliminaryProject && acceptingLastPhase

theorem lastPhaseRequiresHandover :
    requiresOverallHandover true true = true := rfl

example : requiresOverallHandover true (3 == (3 : Nat)) = true := rfl
example : requiresOverallHandover true (2 == (3 : Nat)) = false := rfl
```

</details>

### [包头市禁牧休牧条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十六条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国草原法》、《中华人民共和国森林法》、《内蒙古自治区草畜平衡和禁牧休牧条例》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 16 条 · 适用已有具体处罚规定 · 查看 Lean 形式化](包头市禁牧休牧条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用已有具体处罚规定。须存在本条例所定违法行为，且有关法律法规对该行为已有具体处罚规定 -/
def appliesExistingPenalty (violatesOrdinance hasApplicableSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasApplicableSpecificPenalty

theorem externalPenaltyRequiresSpecificProvision (violatesOrdinance : Bool) :
    appliesExistingPenalty violatesOrdinance false = false := by
  simp [appliesExistingPenalty]

example : appliesExistingPenalty true true = true := by decide
example : appliesExistingPenalty true false = false := by decide
example : appliesExistingPenalty false true = false := by decide
```

</details>

### [包头市科学技术普及条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61)

索引公布日 2023-01-03，施行日 2023-01-03。

> 第十条　各级各类科研机构、大中专院校，应当根据自身条件有组织地向公众开放科技园区、实验室、陈列室和其他科研场所，举办科普讲座和提供科普咨询，有条件的应当建立科普教育基地和科普示范基地。
> 科技工作者和教育工作者应当发挥自身优势和专长，积极参与和支持科普活动。

[第 10 条 · 科研机构及院校建立科普基地 · 查看 Lean 形式化](包头市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研机构及院校建立科普基地。各级各类科研机构和大中专院校有条件时应当建立科普教育基地和科普示范基地 -/
inductive Institution where
  | researchInstitution
  | higherOrSecondarySpecializedSchool
  | other
  deriving DecidableEq

def requiredScienceBases (institution : Institution) (hasConditions : Bool) :
    Bool × Bool :=
  match institution with
  | .researchInstitution | .higherOrSecondarySpecializedSchool =>
      (hasConditions, hasConditions)
  | .other => (false, false)

theorem eligibleInstitutionsMustEstablishBothBases
    (institution : Institution) (hasConditions : Bool) :
    requiredScienceBases institution hasConditions = (true, true) ↔
      (institution = .researchInstitution ∨
        institution = .higherOrSecondarySpecializedSchool) ∧ hasConditions = true := by
  cases institution <;> cases hasConditions <;> decide

example : requiredScienceBases .researchInstitution true = (true, true) := by decide
example : requiredScienceBases .higherOrSecondarySpecializedSchool false = (false, false) := by decide
example : requiredScienceBases .other true ≠ (true, true) := by decide
```

</details>

> 第二十四条　科普经费和社会组织、个人资助科普事业的财物，必须用于科普事业，任何单位或者个人不得挤占、截留、挪用。

[第 24 条 · 科普经费与资助财物的用途 · 查看 Lean 形式化](包头市科学技术普及条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普经费与资助财物的用途。科普经费及社会组织或个人资助科普事业的财物须用于科普事业，并禁止挤占、截留、挪用 -/
inductive ResourceSource where
  | scienceFunding
  | organizationDonation
  | individualDonation
  deriving DecidableEq

def scienceResourceUseAllowed (_source : ResourceSource)
    (usedForScience encroached withheld diverted : Bool) : Bool :=
  usedForScience && !encroached && !withheld && !diverted

theorem protectedResourcesRequireProperUse (source : ResourceSource)
    (usedForScience encroached withheld diverted : Bool) :
    scienceResourceUseAllowed source usedForScience encroached withheld diverted = true ↔
      usedForScience = true ∧ encroached = false ∧ withheld = false ∧ diverted = false := by
  unfold scienceResourceUseAllowed
  cases usedForScience <;> cases encroached <;> cases withheld <;> cases diverted <;> decide

example : scienceResourceUseAllowed .scienceFunding true false false false = true := by decide
example : scienceResourceUseAllowed .organizationDonation true false true false = false := by decide
example : scienceResourceUseAllowed .individualDonation false false false false = false := by decide
```

</details>

### [包头市稀土高新技术产业开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a)

国家库快照版本 4028abcc61277793016127e658f8257a。

> 第十二条　开发区管委会可以在机构编制部门核定的机构、人员编制总额内设立内设机构，进行人员调配，并报市机构编制部门备案。
> 开发区管委会的内设机构，在开发区新建区内行使包头市人民政府相应工作部门的职能。

[第 12 条 · 内设机构及人员编制 · 查看 Lean 形式化](包头市稀土高新技术产业开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内设机构及人员编制。管委会设立内设机构或调配人员须在核定的机构及人员编制总额内并向市机构编制部门备案 -/
def internalOrganizationCompliant (organizationCount organizationLimit staffCount staffLimit : Nat)
    (filedWithMunicipalAuthority : Bool) : Prop :=
  organizationCount ≤ organizationLimit ∧ staffCount ≤ staffLimit ∧
    filedWithMunicipalAuthority = true

theorem staffOverLimitFails (orgs orgLimit staff staffLimit : Nat) (filed : Bool)
    (excess : staffLimit < staff) :
    ¬ internalOrganizationCompliant orgs orgLimit staff staffLimit filed := by
  intro compliant
  exact (Nat.not_le_of_gt excess) compliant.2.1

example : internalOrganizationCompliant 2 2 4 4 true := by
  unfold internalOrganizationCompliant
  decide
example : ¬ internalOrganizationCompliant 2 2 4 4 false := by
  unfold internalOrganizationCompliant
  decide
```

</details>

> 第十七条　开发区的企业申报高新技术企业，应当向开发区管委会提出申请，经初评并报自治区人民政府科技主管部门认定批准后，方可获得高新技术企业资格。

[第 17 条 · 高新技术企业资格认定 · 查看 Lean 形式化](包头市稀土高新技术产业开发区条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新技术企业资格认定。开发区企业经向管委会申请、初评、上报并由自治区政府科技主管部门认定批准后方可获得资格 -/
def qualificationProcedureComplete (enterpriseInZone appliedToCommittee passedPreliminaryReview
    submittedToRegionalScienceAuthority approvedByRegionalScienceAuthority : Bool) : Bool :=
  enterpriseInZone && appliedToCommittee && passedPreliminaryReview &&
    submittedToRegionalScienceAuthority && approvedByRegionalScienceAuthority

theorem approvalRemainsNecessary (inZone applied passed submitted : Bool) :
    qualificationProcedureComplete inZone applied passed submitted false = false := by
  simp [qualificationProcedureComplete]

example : qualificationProcedureComplete true true true true true = true := by decide
example : qualificationProcedureComplete true true true false true = false := by decide
```

</details>

### [包头市老年人权益保障条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360)

索引公布日 2025-08-07，施行日 2025-10-01。

> 第十七条　赡养人不得以放弃继承权、老年人婚姻关系变化或者其他理由，拒绝履行赡养义务。
> 赡养人不履行赡养义务，老年人有权要求赡养人履行给付赡养费等赡养义务。
> 赡养人不得要求老年人承担力不能及的劳动。

[第 17 条 · 不履行时的请求权与超出能力的劳动要求 · 查看 Lean 形式化](包头市老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不履行时的请求权与超出能力的劳动要求。以赡养关系已核实为前提。赡养人不履行时老年人有权请求履行。赡养人提出超出该老年人能力的劳动要求，另记为禁止行为。 -/
def supportRecord (supporter defaulted requested beyondCapacity : Bool) : Bool × Bool :=
  (supporter && defaulted, supporter && requested && beyondCapacity)

theorem supportBranches (d q b : Bool) :
    supportRecord true d q b = (d, q && b) := by simp [supportRecord]

example : supportRecord true true true true = (true, true) := rfl
example : supportRecord true true true false = (true, false) := rfl
example : supportRecord true false true true = (false, true) := rfl
example : supportRecord false true true true = (false, false) := rfl
```

</details>

> 第三十二条　老年人可以与集体经济组织、居民委员会、嘎查村民委员会、养老机构等组织或者个人签订遗赠扶养协议或者其他扶助协议。
> 负有扶养义务的组织或者个人按照遗赠扶养协议，承担该老年人生养死葬的义务，享有受遗赠的权利。

[第 32 条 · 遗赠扶养协议所列义务与权利 · 查看 Lean 形式化](包头市老年人权益保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗赠扶养协议所列义务与权利。给定已依法签订的协议，对承担扶养义务的组织或个人，仅遗赠扶养协议触发第二款列出的生养死葬义务及受遗赠权利。其他扶助协议另核。 -/
inductive SupportAgreement where
  | legacy
  | otherAssistance
  deriving DecidableEq

def legacyEffects (signed obligated : Bool) (kind : SupportAgreement) : Bool :=
  signed && obligated && decide (kind = .legacy)

theorem legacyRequiresSpecificAgreement (signed obligated : Bool) (kind : SupportAgreement) :
    legacyEffects signed obligated kind = true ↔
      signed = true ∧ obligated = true ∧ kind = .legacy := by
  simp [legacyEffects, and_assoc]

example : legacyEffects true true .legacy = true := by decide
example : legacyEffects true false .legacy = false := by decide
example : legacyEffects true true .otherAssistance = false := by decide
```

</details>

> 第四十条　按照本条例规定对老年人实行优待的单位、场所，在入口处、收费处、营业室等适当位置设置为老年人提供优先服务、凭证优惠及免费等内容的明显标志。

[第 40 条 · 全文 · 查看 Lean 形式化](包头市老年人权益保障条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。提供法定老年优待的单位场所须在适当位置显著标示具体优待。 -/
def seniorBenefitSignDuty40 (providesStatutoryPreferentialTreatment conspicuous suitableLocation describesBenefits : Bool) : Bool := providesStatutoryPreferentialTreatment && conspicuous && suitableLocation && describesBenefits
theorem seniorBenefitSignDuty40Positive : seniorBenefitSignDuty40 true true true true = true := rfl
example : seniorBenefitSignDuty40 true true true true = true := rfl
example : seniorBenefitSignDuty40 true true false true = false := rfl
```

</details>

### [包头市赛汗塔拉城中草原保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c)

索引公布日 2025-12-09，施行日 2026-01-01。

> 第十一条　城中草原总规划面积为712公顷，划分为核心保护区和控制保护区。
> 核心保护区面积为565.25公顷，控制保护区面积为146.75公顷。

[第 11 条 · 保护区面积划分 · 查看 Lean 形式化](包头市赛汗塔拉城中草原保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区面积划分。以百分之一公顷为单位表达规划总面积及两区面积 -/
def totalPlannedArea : Nat := 71200
def coreProtectionArea : Nat := 56525
def controlledProtectionArea : Nat := 14675

def agreesWithPlannedTotal (core controlled : Nat) : Bool :=
  core + controlled == totalPlannedArea

def agreesWithZones (core controlled : Nat) : Bool :=
  core == coreProtectionArea && controlled == controlledProtectionArea &&
    agreesWithPlannedTotal core controlled

theorem protectionAreasAddUp :
    coreProtectionArea + controlledProtectionArea = totalPlannedArea := by decide

example : agreesWithPlannedTotal coreProtectionArea controlledProtectionArea = true := by decide
example : agreesWithPlannedTotal coreProtectionArea 14674 = false := by decide
example : agreesWithZones 56525 14675 = true := by decide
example : agreesWithPlannedTotal 56524 14676 = true ∧ agreesWithZones 56524 14676 = false := by decide
```

</details>

> 第十四条　禁止在核心保护区范围内进行任何与城中草原保护无关的建（构）筑物、游乐场所和生产经营设施等建设活动。
> 因城中草原保护需要进行的基础设施、养护设施建设活动，应当依法经城中草原行政主管部门会同市人民政府自然资源等相关部门严格审核，报市人民政府批准后方可进行。

[第 14 条 · 核心保护区保护设施建设的审核和批准 · 查看 Lean 形式化](包头市赛汗塔拉城中草原保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区保护设施建设的审核和批准。因城中草原保护需要建设基础设施或养护设施的，在核心区内应经依法会同审核，并在动工前取得市政府批准 -/
def protectionConstructionProcedureMet
    (jointReviewCompleted municipalApprovalBeforeStart : Bool) : Bool :=
  jointReviewCompleted && municipalApprovalBeforeStart

theorem constructionNeedsBothSteps (reviewed approved : Bool) :
    protectionConstructionProcedureMet reviewed approved = true ↔
      reviewed = true ∧ approved = true := by
  cases reviewed <;> cases approved <;> decide

example : protectionConstructionProcedureMet true true = true := by decide
example : protectionConstructionProcedureMet true false = false := by decide
example : protectionConstructionProcedureMet false true = false := by decide
```

</details>

> 第四十七条　包头市赛汗塔拉城中草原用地界线示意图（附图）附后。

[第 47 条 · 附件识别 · 查看 Lean 形式化](包头市赛汗塔拉城中草原保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 附件识别。正式附图标识为赛汗塔拉城中草原用地界线示意图。 -/
def attachedGrasslandBoundaryDiagram47 (annexToThisOrdinance identifiesSaihanTala depictsLandUseBoundary : Bool) : Bool := annexToThisOrdinance && identifiesSaihanTala && depictsLandUseBoundary
theorem attachedGrasslandBoundaryDiagram47Positive : attachedGrasslandBoundaryDiagram47 true true true = true := rfl
example : attachedGrasslandBoundaryDiagram47 true true true = true := rfl
example : attachedGrasslandBoundaryDiagram47 true true false = false := rfl
```

</details>

### [包头市长城保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245)

索引公布日 2017-07-22，施行日 2017-10-01。

> 第七条　市和长城所在地旗县区人民政府文物主管部门会同公安、国土资源、规划、城乡建设、环保、农牧业、城市管理行政执法等部门建立长城保护联动机制，建立信息共享平台，及时通报相关信息。
> 长城所在地旗县区人民政府文物主管部门还应当将苏木乡镇人民政府、街道办事处作为长城保护联动机制成员单位。

[第 7 条 · 长城所在地旗县区文物主管部门的联动机制成员组成 · 查看 Lean 形式化](包头市长城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长城所在地旗县区文物主管部门的联动机制成员组成。苏木乡镇人民政府和街道办事处均须纳入成员单位。 -/
def localMembership (townshipGovernment subdistrictOffice : Bool) : Bool :=
  townshipGovernment && subdistrictOffice

theorem localMembership_missingTownship (subdistrictOffice : Bool) :
    localMembership false subdistrictOffice = false := by
  simp [localMembership]

example : localMembership true true = true := by decide
example : localMembership true false = false := by decide
```

</details>

> 第十六条　禁止在长城保护范围内从事爆破、掘土、开山、采石、采砂、探矿、修建坟墓等活动。

[第 16 条 · 范围与禁令 · 查看 Lean 形式化](包头市长城保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 范围与禁令。长城保护范围内禁止规定的开挖、采掘、修坟等行为。 -/
def greatWallProtectionBan16 (withinGreatWallProtection excavation mining burialConstruction otherListedActivity : Bool) : Bool := withinGreatWallProtection && (excavation || mining || burialConstruction || otherListedActivity)
theorem greatWallProtectionBan16Positive : greatWallProtectionBan16 true false false true false = true := rfl
example : greatWallProtectionBan16 true false false true false = true := rfl
example : greatWallProtectionBan16 false false false true false = false := rfl
```

</details>

> 第二十三条　将长城段落辟为参观游览区后，出现危及长城安全的情况，其利用者应当暂停使用并采取整改措施；拒不整改、危及长城安全情况严重或者已经对长城造成损坏的，除依法追究利用者的法律责任外，市人民政府文物主管部门可以提请市人民政府责令退出利用。

[第 23 条 · 已辟为参观游览区的长城段落退出利用提请 · 查看 Lean 形式化](包头市长城保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已辟为参观游览区的长城段落退出利用提请。拒不整改、危及长城安全情况严重、已经造成损坏三项条件中任一出现，文物主管部门可以提请责令退出利用。 -/
def mayRequestExit (refusesRectification seriousDanger causedDamage : Bool) : Bool :=
  refusesRectification || seriousDanger || causedDamage

theorem mayRequestExit_ofDamage (refusesRectification seriousDanger : Bool) :
    mayRequestExit refusesRectification seriousDanger true = true := by
  simp [mayRequestExit]

example : mayRequestExit false true false = true := by decide
example : mayRequestExit false false false = false := by decide
example : mayRequestExit true false false = true := by decide
```

</details>

### [包头市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十条　根据有关法律、法规和技术规范，设立饮用水水源保护区。
> 饮用水水源保护区分为一级保护区和二级保护区；必要时，可以在饮用水水源保护区外围划定一定区域作为准保护区。

[第 10 条 · 准保护区划定 · 查看 Lean 形式化](包头市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准保护区划定。准保护区可在有必要时于饮用水水源保护区外围划定 -/
def quasiProtectionEligible (necessary peripheral : Bool) : Bool :=
  necessary && peripheral

theorem peripheralDesignation (necessary peripheral : Bool) :
    quasiProtectionEligible necessary peripheral = true ↔
      necessary = true ∧ peripheral = true := by
  cases necessary <;> cases peripheral <;> decide

example : quasiProtectionEligible true true = true := by decide
example : quasiProtectionEligible true false = false := by decide
example : quasiProtectionEligible false true = false := by decide
```

</details>

> 第十五条　在饮用水水源保护区和准保护区内，新建、改建、扩建违反本条例规定的建设项目，市、旗县区人民政府生态环境主管部门对生态环境影响报告书、生态环境报告表作出不予批准的决定；市、旗县区人民政府自然资源主管部门不予办理选址和用地手续。

[第 15 条 · 违规建设项目审批 · 查看 Lean 形式化](包头市饮用水水源保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规建设项目审批。位于保护区或准保护区的新建、改建、扩建违规项目触发生态环境与自然资源部门的不予办理规则 -/
inductive ProjectAction where
  | newBuild | alteration | expansion | other

def coveredConstruction : ProjectAction → Bool
  | .newBuild | .alteration | .expansion => true
  | .other => false

def refusalRequired (protectedZone quasiZone violating : Bool) (action : ProjectAction) : Bool :=
  (protectedZone || quasiZone) && violating && coveredConstruction action

theorem restrictedProjects (action : ProjectAction) :
    refusalRequired true false true action = refusalRequired false true true action := by
  rfl

example : refusalRequired false true true .expansion = true := by decide
example : refusalRequired false true false .expansion = false := by decide
example : refusalRequired true false true .other = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [包头市专业技术人员继续教育条例](原文/包头市专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](包头市专业技术人员继续教育条例.lean#L67) · [第 4 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 6 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [8](包头市专业技术人员继续教育条例.lean#L11) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [10](包头市专业技术人员继续教育条例.lean#L30) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 17 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 18 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 21 条 · 何时开始施行](条文补录23801.lean#L14) |
| [包头市专利促进与保护条例](原文/包头市专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L304) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L308) · [第 8 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 10 条 · 加强工作](条文补录1701.lean#L25) · [第 11 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 13 条 · 鼓励职责核对](条文补录2801.lean#L13) · [第 14 条 · 鼓励支持职责核对](条文补录2801.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L312) · [第 16 条 · 及时办理](条文补录1201.lean#L13) · [第 17 条 · 鼓励事项](条文补录1501.lean#L12) · [第 18 条 · 比例下限](条文补录101.lean#L13) · [第 19 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 20 条 · 禁止行为](条文补录001.lean#L14) · [第 21 条 · 任一情形](条文补录001.lean#L30) · [第 22 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [23](包头市专利促进与保护条例.lean#L11) · [第 24 条 · 全部条件](条文补录001.lean#L48) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 期限余量](数值规则.lean#L24) · [第 27 条 · 工作日数余量](条文补录001.lean#L66) · [第 28 条 · 清单义务适用](条文补录2001.lean#L41) · [第 29 条 · 工作日数余量](条文补录001.lean#L79) · [30](包头市专利促进与保护条例.lean#L33) · [第 31 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 33 条 · 分句条件禁止](条文补录601.lean#L14) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 罚款上限](条文补录101.lean#L31) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 37 条 · 罚款区间](条文补录001.lean#L93) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 39 条 · 何时开始施行](条文补录14202.lean#L14) |
| [包头市义务植树条例](原文/包头市义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 年满周岁](条文补录101.lean#L42) · [4](包头市义务植树条例.lean#L59) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [10](包头市义务植树条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L24) · [第 15 条 · 清单许可适用](条文补录2001.lean#L55) · [16](包头市义务植树条例.lean#L28) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L28) · [第 19 条 · 阶段义务](条文补录501.lean#L15) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 22 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 23 条 · 何时开始施行](条文补录14202.lean#L28) |
| [包头市五当召保护管理条例](原文/包头市五当召保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 7 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [9](包头市五当召保护管理条例.lean#L11) · [10](包头市五当召保护管理条例.lean#L69) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [12](包头市五当召保护管理条例.lean#L29) · [第 13 条 · 协调关系核对](条文补录2701.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L319) · [第 15 条 · 禁止行为](条文补录001.lean#L106) · [第 16 条 · 义务](行为规范001.lean#L323) · [第 17 条 · 办理程度核对](条文补录14804.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L327) · [第 19 条 · 义务](行为规范001.lean#L331) · [第 20 条 · 规划方案核对](条文补录1401.lean#L13) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 24 条 · 罚款上限](条文补录101.lean#L56) · [第 25 条 · 罚款区间](条文补录001.lean#L129) · [第 26 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 27 条 · 罚款区间](数值规则.lean#L37) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 29 条 · 何时开始施行](条文补录14202.lean#L42) |
| [包头市人力资源市场管理条例](原文/包头市人力资源市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 并列五项任务](条文补录1101.lean#L13) · [第 6 条 · 全部条件](条文补录001.lean#L142) · [第 7 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 8 条 · 清单义务适用](条文补录2001.lean#L69) · [9](包头市人力资源市场管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L338) · [第 11 条 · 禁止行为](条文补录001.lean#L160) · [第 12 条 · 年满周岁](条文补录101.lean#L67) · [13](包头市人力资源市场管理条例.lean#L58) · [第 14 条 · 登记备案要求](条文补录2401.lean#L24) · [15](包头市人力资源市场管理条例.lean#L33) · [第 16 条 · 禁止行为](条文补录001.lean#L180) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L342) · [第 19 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 20 条 · 周期办理](条文补录1201.lean#L39) · [第 21 条 · 主体权利行使](条文补录901.lean#L12) · [第 22 条 · 罚款区间](条文补录001.lean#L200) · [第 23 条 · 罚款区间](数值规则.lean#L50) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 25 条 · 限期指令核对](条文补录2601.lean#L12) · [第 26 条 · 赔偿和致损归属核对](条文补录13701.lean#L29) · [第 27 条 · 任一情形](条文补录001.lean#L215) · [第 28 条 · 何时开始施行](条文补录14202.lean#L56) |
| [包头市人民代表大会及其常务委员会立法条例](原文/包头市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 5 条 · 清单义务适用](条文补录2001.lean#L83) · [第 6 条 · 义务](行为规范001.lean#L349) · [第 7 条 · 义务](行为规范001.lean#L353) · [第 8 条 · 制定编制主体](条文补录2201.lean#L12) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 10 条 · 直接负责事项](条文补录801.lean#L56) · [第 11 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 12 条 · 组织活动](条文补录1701.lean#L38) · [第 13 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 14 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 15 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 18 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 19 条 · 分句条件义务](条文补录601.lean#L27) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 28 条 · 过半数](条文补录101.lean#L78) · [第 29 条 · 条件义务](条文补录401.lean#L28) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 可选行为记录](条文补录9901.lean#L12) · [第 35 条 · 派员职责核对](条文补录2801.lean#L52) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [41](包头市人民代表大会及其常务委员会立法条例.lean#L13) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 44 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 46 条 · 可选决策程序](条文补录3101.lean#L82) · [第 47 条 · 过半数](条文补录101.lean#L91) · [第 48 条 · 可选办理方式](条文补录3101.lean#L96) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 51 条 · 登记备案要求](条文补录2401.lean#L37) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 54 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 56 条 · 过半数](条文补录101.lean#L107) · [第 57 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 58 条 · 分句条件义务](条文补录601.lean#L40) · [第 59 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 60 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 63 条 · 条件义务](条文补录401.lean#L54) · [第 64 条 · 义务](行为规范001.lean#L357) · [第 65 条 · 主体许可行为](条文补录901.lean#L25) · [第 66 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 67 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 68 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 69 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 70 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 71 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 72 条 · 何时开始施行](条文补录14202.lean#L70) |
| [包头市人民代表大会议事规则](原文/包头市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9) | 82 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 决定审批主体](条文补录2201.lean#L25) · [第 6 条 · 比例下限](条文补录101.lean#L120) · [第 7 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 9 条 · 按项核对审议与决定事项](条文补录9301.lean#L12) · [第 10 条 · 过半数](条文补录101.lean#L133) · [第 11 条 · 提请决定与决定记录](条文补录11601.lean#L13) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 13 条 · 义务](行为规范001.lean#L35) · [第 14 条 · 可选行为记录](条文补录14203.lean#L12) · [第 15 条 · 过半数](条文补录101.lean#L147) · [第 16 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L53) · [第 18 条 · 过半数](条文补录101.lean#L161) · [第 19 条 · 备选经办方的同案记录](条文补录12401.lean#L27) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 21 条 · 报告报送要求](条文补录2401.lean#L50) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [23](包头市人民代表大会议事规则.lean#L76) · [第 24 条 · 所据情况和办理记录](条文补录10901.lean#L80) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L110) · [第 26 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 29 条 · 办理程度核对](条文补录2501.lean#L26) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 31 条 · 可选办理方式](条文补录3101.lean#L124) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 33 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 34 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 35 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [36](包头市人民代表大会议事规则.lean#L11) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 38 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 39 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 40 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 41 条 · 决定审批主体](条文补录2201.lean#L38) · [第 42 条 · 阶段义务](条文补录501.lean#L28) · [第 43 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 44 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 45 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 47 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 48 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 50 条 · 数量下限](条文补录101.lean#L174) · [第 51 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 52 条 · 决定审批主体](条文补录2201.lean#L51) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 54 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 56 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 58 条 · 登记备案要求](条文补录2401.lean#L63) · [第 59 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 60 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 61 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 63 条 · 条件许可行为](条文补录901.lean#L38) · [第 64 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [65](包头市人民代表大会议事规则.lean#L27) · [第 66 条 · 条件许可行为](条文补录901.lean#L51) · [第 67 条 · 数量上限](条文补录101.lean#L186) · [第 68 条 · 报告报送要求](条文补录2401.lean#L76) · [第 69 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 70 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 71 条 · 主体许可行为](条文补录901.lean#L64) · [第 72 条 · 条件义务](条文补录401.lean#L67) · [第 73 条 · 义务](行为规范001.lean#L39) · [第 74 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [75](包头市人民代表大会议事规则.lean#L46) · [第 76 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 77 条 · 过半数](条文补录101.lean#L199) · [第 78 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 79 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 80 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 81 条 · 及时办理](条文补录1201.lean#L52) · [第 82 条 · 何时开始施行](条文补录14202.lean#L84) |
| [包头市优化营商环境条例](原文/包头市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b) | 56 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 机构身份与可选事项记录](条文补录13401.lean#L28) · [第 8 条 · 办理程度核对](条文补录2501.lean#L39) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 10 条 · 支持职责核对](条文补录2801.lean#L65) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 12 条 · 推进职责核对](条文补录2801.lean#L78) · [第 13 条 · 加强工作](条文补录1701.lean#L64) · [第 14 条 · 并列两项任务](条文补录1101.lean#L26) · [第 15 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 16 条 · 并列四项任务](条文补录1101.lean#L39) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 25 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [26](包头市优化营商环境条例.lean#L11) · [第 27 条 · 条件禁止](条文补录401.lean#L80) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L52) · [29](包头市优化营商环境条例.lean#L27) · [第 30 条 · 义务](行为规范001.lean#L364) · [第 31 条 · 义务](行为规范001.lean#L368) · [第 32 条 · 义务](行为规范001.lean#L372) · [第 33 条 · 义务](行为规范001.lean#L376) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 35 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 37 条 · 办理程度核对](条文补录2501.lean#L78) · [第 38 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 40 条 · 统筹推进职责核对](条文补录2801.lean#L91) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 42 条 · 加强工作](条文补录1701.lean#L77) · [第 43 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 45 条 · 并列两项任务](条文补录1101.lean#L52) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 48 条 · 义务](行为规范001.lean#L380) · [第 49 条 · 条件义务](条文补录401.lean#L93) · [第 50 条 · 条件禁止](条文补录401.lean#L106) · [第 51 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 53 条 · 义务](行为规范001.lean#L384) · [第 54 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 56 条 · 何时开始施行](条文补录001.lean#L232) |
| [包头市供水条例](原文/包头市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L25) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L119) · [第 15 条 · 明确事项核对](条文补录3001.lean#L38) · [16](包头市供水条例.lean#L11) · [第 17 条 · 标准规范核对](条文补录1401.lean#L39) · [第 18 条 · 并列义务](条文补录401.lean#L132) · [第 19 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 20 条 · 规定要求核对](条文补录1401.lean#L52) · [第 21 条 · 条件禁止](条文补录401.lean#L145) · [第 22 条 · 并列义务](条文补录401.lean#L158) · [第 23 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 24 条 · 报告报送要求](条文补录2401.lean#L89) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 27 条 · 义务](行为规范001.lean#L391) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 29 条 · 条件义务](条文补录401.lean#L171) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 31 条 · 办理管理主体](条文补录2201.lean#L64) · [第 32 条 · 义务](行为规范001.lean#L395) · [第 33 条 · 条件义务](条文补录401.lean#L184) · [第 34 条 · 阶段义务](条文补录501.lean#L54) · [第 35 条 · 条件义务](条文补录401.lean#L197) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 38 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 39 条 · 标准规范核对](条文补录1401.lean#L65) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 41 条 · 义务](行为规范001.lean#L399) · [第 42 条 · 阶段义务](条文补录501.lean#L67) · [第 43 条 · 义务](行为规范001.lean#L403) · [第 44 条 · 义务](行为规范001.lean#L407) · [第 45 条 · 工作日数余量](条文补录001.lean#L245) · [第 46 条 · 义务](行为规范001.lean#L411) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 48 条 · 组织职责核对](条文补录2801.lean#L130) · [第 49 条 · 义务](行为规范001.lean#L415) · [第 50 条 · 条件许可行为](条文补录901.lean#L77) · [第 51 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 52 条 · 并列行为核对](条文补录2301.lean#L12) · [53](包头市供水条例.lean#L26) · [第 54 条 · 义务](行为规范001.lean#L419) · [第 55 条 · 义务](行为规范001.lean#L423) · [第 56 条 · 阶段义务](条文补录501.lean#L80) · [第 57 条 · 条件义务](条文补录401.lean#L210) · [第 58 条 · 禁止行为](条文补录001.lean#L258) · [第 59 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 60 条 · 罚款区间](条文补录001.lean#L275) · [第 61 条 · 罚款区间](条文补录001.lean#L288) · [第 62 条 · 罚款区间](条文补录001.lean#L301) · [第 63 条 · 罚款区间](条文补录001.lean#L314) · [第 64 条 · 罚款区间](数值规则.lean#L63) · [第 65 条 · 罚款区间](条文补录001.lean#L327) · [第 66 条 · 责令事项核对](条文补录2601.lean#L26) · [第 67 条 · 罚款区间](条文补录001.lean#L340) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 69 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L12) · [第 70 条 · 何时开始施行](条文补录14202.lean#L98) |
| [包头市供热条例](原文/包头市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L430) · [第 6 条 · 义务](行为规范001.lean#L434) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L438) · [9](包头市供热条例.lean#L11) · [第 10 条 · 条件禁止](条文补录401.lean#L223) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 12 条 · 义务](行为规范001.lean#L442) · [第 13 条 · 义务](行为规范001.lean#L446) · [第 14 条 · 工作日数余量](条文补录001.lean#L356) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 16 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L236) · [第 18 条 · 通知告知要求](条文补录2401.lean#L102) · [第 19 条 · 条件义务](条文补录401.lean#L249) · [第 20 条 · 义务](行为规范001.lean#L450) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 22 条 · 禁止行为](条文补录001.lean#L369) · [第 23 条 · 义务](行为规范001.lean#L454) · [第 24 条 · 日数余量](条文补录001.lean#L386) · [25](包头市供热条例.lean#L34) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 28 条 · 义务](行为规范001.lean#L458) · [第 29 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 30 条 · 制定编制主体](条文补录2201.lean#L77) · [第 31 条 · 义务](行为规范001.lean#L462) · [第 32 条 · 并列义务](条文补录401.lean#L262) · [第 33 条 · 义务](行为规范001.lean#L466) · [第 34 条 · 罚款区间](条文补录001.lean#L399) · [第 35 条 · 罚款区间](数值规则.lean#L76) · [第 36 条 · 罚款区间](条文补录001.lean#L414) · [第 37 条 · 任一情形](条文补录001.lean#L427) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 39 条 · 何时开始施行](条文补录14202.lean#L112) |
| [包头市养犬管理条例](原文/包头市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 5 条 · 主体许可行为](条文补录901.lean#L90) · [第 6 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 7 条 · 分项义务](条文补录301.lean#L62) · [第 8 条 · 行为限制对象与共同例外](条文补录27201.lean#L30) · [第 9 条 · 义务](行为规范001.lean#L473) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 11 条 · 义务](行为规范001.lean#L477) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 13 条 · 期限余量](数值规则.lean#L89) · [第 14 条 · 工作日数余量](条文补录001.lean#L443) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 17 条 · 义务与禁止](条文补录601.lean#L118) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 19 条 · 分项义务](条文补录301.lean#L81) · [20](包头市养犬管理条例.lean#L11) · [第 21 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [23](包头市养犬管理条例.lean#L26) · [第 24 条 · 罚款区间](条文补录001.lean#L457) · [第 25 条 · 罚款上限](条文补录101.lean#L214) · [第 26 条 · 罚款区间](条文补录001.lean#L470) · [第 27 条 · 罚款区间](条文补录001.lean#L483) · [第 28 条 · 罚款区间](条文补录001.lean#L497) · [第 29 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 30 条 · 罚款区间](条文补录001.lean#L516) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 32 条 · 何时开始施行](条文补录14202.lean#L126) |
| [包头市再生水管理条例](原文/包头市再生水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L103) · [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 5 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 8 条 · 条件许可行为](条文补录901.lean#L103) · [第 9 条 · 分句条件义务](条文补录601.lean#L131) · [第 10 条 · 分句条件义务](条文补录601.lean#L144) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 12 条 · 标准规范核对](条文补录1401.lean#L78) · [第 13 条 · 义务](行为规范001.lean#L484) · [第 14 条 · 可选行为及其限定核对](条文补录7601.lean#L108) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [17](包头市再生水管理条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L488) · [第 19 条 · 清单义务适用](条文补录2001.lean#L97) · [第 20 条 · 办理管理主体](条文补录2201.lean#L90) · [21](包头市再生水管理条例.lean#L28) · [第 22 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 23 条 · 禁止行为](条文补录001.lean#L529) · [第 24 条 · 义务](行为规范001.lean#L492) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 26 条 · 罚款区间](数值规则.lean#L102) · [第 27 条 · 罚款区间](条文补录001.lean#L547) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 29 条 · 何时开始施行](条文补录001.lean#L560) |
| [包头市劳动者工资保障条例](原文/包头市劳动者工资保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L499) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [9](包头市劳动者工资保障条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L503) · [第 11 条 · 主体权利行使](条文补录901.lean#L116) · [第 12 条 · 义务](行为规范001.lean#L507) · [第 13 条 · 期限余量](数值规则.lean#L115) · [第 14 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [15](包头市劳动者工资保障条例.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L275) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 19 条 · 分句条件义务](条文补录601.lean#L183) · [第 20 条 · 日数余量](条文补录001.lean#L573) · [第 21 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 22 条 · 分句条件义务](条文补录601.lean#L196) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 25 条 · 义务](行为规范001.lean#L511) · [第 26 条 · 制定编制主体](条文补录2201.lean#L103) · [第 27 条 · 任一情形](条文补录001.lean#L586) · [第 28 条 · 工作日数余量](条文补录001.lean#L606) · [第 29 条 · 条件许可行为](条文补录901.lean#L129) · [第 30 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 31 条 · 条件义务](条文补录401.lean#L288) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 33 条 · 可选办理方式](条文补录3101.lean#L152) · [第 34 条 · 罚款区间](条文补录001.lean#L620) · [第 35 条 · 罚款区间](条文补录001.lean#L639) · [第 36 条 · 罚款区间](条文补录001.lean#L652) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L665) · [第 39 条 · 罚款区间](条文补录001.lean#L678) · [第 40 条 · 罚款区间](条文补录001.lean#L691) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 42 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 43 条 · 本地法规内部条款定位及引用条件](条文补录32201.lean#L8) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [45](包头市劳动者工资保障条例.lean#L64) · [第 46 条 · 何时开始施行](条文补录14202.lean#L140) |
| [包头市南海子湿地自然保护区条例](原文/包头市南海子湿地自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc) | 23 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [2](包头市南海子湿地自然保护区条例.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L46) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 明示途径核对](条文补录2701.lean#L90) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 可选办理方式](条文补录3101.lean#L166) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 14 条 · 办理程度核对](条文补录2501.lean#L117) · [第 15 条 · 禁止](行为规范001.lean#L50) · [第 16 条 · 适用语境与履行义务](条文补录14805.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 18 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 19 条 · 同版引条前件](条文补录10201.lean#L12) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 21 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 23 条 · 何时开始施行](条文补录14202.lean#L154) |
| [包头市商业网点规划建设管理条例](原文/包头市商业网点规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1) | 33 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 决定审批主体](条文补录2201.lean#L116) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 7 条 · 会同分工核对](条文补录4401.lean#L12) · [8](包头市商业网点规划建设管理条例.lean#L11) · [9](包头市商业网点规划建设管理条例.lean#L53) · [第 10 条 · 条件义务](条文补录401.lean#L301) · [第 11 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [12](包头市商业网点规划建设管理条例.lean#L27) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 17 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 18 条 · 分句条件义务](条文补录601.lean#L222) · [第 19 条 · 条件义务](条文补录401.lean#L314) · [第 20 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 21 条 · 规划方案核对](条文补录1401.lean#L104) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 24 条 · 任一情形](条文补录001.lean#L704) · [第 25 条 · 罚款区间](条文补录001.lean#L720) · [第 26 条 · 罚款区间](条文补录001.lean#L733) · [第 27 条 · 罚款区间](数值规则.lean#L129) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 30 条 · 条件许可行为](条文补录901.lean#L142) · [第 31 条 · 司法机关追究分支](条文补录1001.lean#L143) · [第 32 条 · 司法机关追究分支](条文补录1001.lean#L156) · [第 33 条 · 何时开始施行](条文补录27401.lean#L14) |
| [包头市地名管理条例](原文/包头市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L121) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L137) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 9 条 · 分项义务](条文补录301.lean#L162) · [10](包头市地名管理条例.lean#L11) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [12](包头市地名管理条例.lean#L31) · [第 13 条 · 任一情形](条文补录001.lean#L746) · [第 14 条 · 任一情形](条文补录001.lean#L761) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 18 条 · 可选事项正反记录核对](条文补录9701.lean#L152) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 23 条 · 规定要求核对](条文补录1401.lean#L117) · [第 24 条 · 期限余量](数值规则.lean#L142) · [第 25 条 · 周期办理](条文补录1201.lean#L104) · [第 26 条 · 禁止](行为规范001.lean#L518) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 29 条 · 何时开始施行](条文补录14202.lean#L168) |
| [包头市城乡规划条例](原文/包头市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f) | 85 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 分句条件义务](条文补录601.lean#L235) · [第 4 条 · 并列三项任务](条文补录1101.lean#L65) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 普遍义务](条文补录701.lean#L14) · [第 7 条 · 并列义务](条文补录401.lean#L327) · [第 8 条 · 决定审批主体](条文补录2201.lean#L129) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 11 条 · 组织实施主体](条文补录2201.lean#L142) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 13 条 · 法律法规转致](条文补录1001.lean#L182) · [第 14 条 · 制定编制主体](条文补录2201.lean#L155) · [第 15 条 · 明确事项核对](条文补录3001.lean#L51) · [第 16 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 17 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 18 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 19 条 · 分项义务](条文补录301.lean#L181) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 21 条 · 制定编制主体](条文补录2201.lean#L168) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 23 条 · 主体许可行为](条文补录901.lean#L155) · [24](包头市城乡规划条例.lean#L11) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 27 条 · 数量下限](条文补录101.lean#L225) · [第 28 条 · 及时办理](条文补录1201.lean#L117) · [第 29 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 33 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 35 条 · 标准规范核对](条文补录1401.lean#L130) · [第 36 条 · 明确事项核对](条文补录3001.lean#L64) · [第 37 条 · 规划方案核对](条文补录1401.lean#L143) · [第 38 条 · 条件许可行为](条文补录901.lean#L168) · [第 39 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 40 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L195) · [42](包头市城乡规划条例.lean#L54) · [第 43 条 · 报告报送要求](条文补录2401.lean#L115) · [第 44 条 · 条件义务](条文补录401.lean#L340) · [第 45 条 · 条件义务](条文补录401.lean#L353) · [第 46 条 · 分句条件义务](条文补录601.lean#L248) · [第 47 条 · 条件许可行为](条文补录901.lean#L181) · [第 48 条 · 禁止](行为规范001.lean#L525) · [第 49 条 · 数量上限](条文补录101.lean#L238) · [50](包头市城乡规划条例.lean#L27) · [第 51 条 · 数量下限](条文补录101.lean#L249) · [第 52 条 · 条件义务](条文补录401.lean#L366) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 54 条 · 条件义务](条文补录401.lean#L379) · [第 55 条 · 阶段义务](条文补录501.lean#L119) · [第 56 条 · 阶段义务](条文补录501.lean#L132) · [第 57 条 · 期限余量](数值规则.lean#L156) · [第 58 条 · 工作日数余量](条文补录001.lean#L776) · [第 59 条 · 并列行为核对](条文补录2301.lean#L26) · [第 60 条 · 列举情形之一](条文补录301.lean#L201) · [第 61 条 · 条件义务](条文补录401.lean#L392) · [第 62 条 · 列举情形之一](条文补录301.lean#L222) · [第 63 条 · 日数余量](条文补录001.lean#L792) · [第 64 条 · 数量下限](条文补录101.lean#L264) · [第 65 条 · 条件义务](条文补录401.lean#L405) · [第 66 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 67 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 68 条 · 义务](行为规范001.lean#L529) · [第 69 条 · 日数余量](条文补录001.lean#L806) · [第 70 条 · 义务与禁止](条文补录601.lean#L261) · [第 71 条 · 公示公开要求](条文补录2401.lean#L128) · [第 72 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L29) · [第 73 条 · 条件义务](条文补录401.lean#L418) · [第 74 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 75 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 76 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 77 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 78 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 79 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 80 条 · 罚款区间](条文补录001.lean#L819) · [第 81 条 · 罚款区间](条文补录001.lean#L832) · [第 82 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 84 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 85 条 · 何时开始施行](条文补录14202.lean#L182) |
| [包头市城市公共汽车客运条例](原文/包头市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L242) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L156) · [第 9 条 · 普遍禁止](条文补录701.lean#L27) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 条件义务](条文补录401.lean#L431) · [12](包头市城市公共汽车客运条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L536) · [第 14 条 · 义务](行为规范001.lean#L540) · [15](包头市城市公共汽车客运条例.lean#L28) · [第 16 条 · 条件义务](条文补录401.lean#L444) · [第 17 条 · 条件禁止](条文补录401.lean#L457) · [第 18 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 19 条 · 必经手续要求](条文补录3501.lean#L41) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 21 条 · 条件授权分支核对](条文补录3701.lean#L124) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 23 条 · 全部条件](条文补录001.lean#L845) · [第 24 条 · 数量上限](条文补录101.lean#L279) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 26 条 · 日数余量](条文补录001.lean#L864) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L138) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 29 条 · 分项义务](条文补录301.lean#L258) · [第 30 条 · 义务](行为规范001.lean#L544) · [第 31 条 · 全部条件](条文补录001.lean#L878) · [第 32 条 · 分项义务](条文补录301.lean#L280) · [第 33 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 34 条 · 任一情形](条文补录001.lean#L897) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 36 条 · 提前量](条文补录101.lean#L290) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 38 条 · 义务](行为规范001.lean#L548) · [第 39 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 40 条 · 普遍禁止](条文补录701.lean#L40) · [第 41 条 · 义务](行为规范001.lean#L552) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 43 条 · 工作日数余量](条文补录001.lean#L913) · [第 44 条 · 义务](行为规范001.lean#L556) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 46 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 47 条 · 罚款区间](条文补录001.lean#L926) · [第 48 条 · 罚款上限](条文补录101.lean#L302) · [第 49 条 · 罚款区间](数值规则.lean#L170) · [第 50 条 · 罚款区间](条文补录001.lean#L939) · [第 51 条 · 罚款区间](条文补录001.lean#L952) · [第 52 条 · 罚款区间](条文补录001.lean#L965) · [第 53 条 · 罚款区间](条文补录001.lean#L978) · [第 54 条 · 罚款区间](条文补录001.lean#L991) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 56 条 · 何时开始施行](条文补录001.lean#L1004) |
| [包头市城市房地产开发经营管理条例](原文/包头市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 全部条件](条文补录001.lean#L1017) · [第 6 条 · 义务](行为规范001.lean#L563) · [第 7 条 · 分项义务](条文补录301.lean#L302) · [第 8 条 · 期限余量](数值规则.lean#L183) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L567) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 15 条 · 规定要求核对](条文补录1401.lean#L156) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 17 条 · 办理管理主体](条文补录2201.lean#L181) · [第 18 条 · 签署事项核对](条文补录3001.lean#L77) · [第 19 条 · 日数余量](条文补录001.lean#L1032) · [第 20 条 · 签署事项核对](条文补录3001.lean#L90) · [21](包头市城市房地产开发经营管理条例.lean#L87) · [第 22 条 · 义务](行为规范001.lean#L571) · [第 23 条 · 登记备案要求](条文补录2401.lean#L141) · [第 24 条 · 清单义务适用](条文补录2001.lean#L111) · [第 25 条 · 日数余量](条文补录001.lean#L1045) · [第 26 条 · 阶段义务](条文补录501.lean#L145) · [第 27 条 · 日数余量](条文补录001.lean#L1058) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [29](包头市城市房地产开发经营管理条例.lean#L11) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 31 条 · 日数余量](条文补录001.lean#L1072) · [第 32 条 · 任一情形](条文补录001.lean#L1086) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 34 条 · 同版引条前件](条文补录10201.lean#L30) · [第 35 条 · 任一情形](条文补录001.lean#L1101) · [第 36 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 37 条 · 限期指令核对](条文补录2601.lean#L40) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 39 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [41](包头市城市房地产开发经营管理条例.lean#L44) · [第 42 条 · 任一情形](条文补录001.lean#L1114) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 45 条 · 何时开始施行](条文补录14202.lean#L196) |
| [包头市城市更新条例](原文/包头市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L320) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 8 条 · 通过字限定与同案行为核对](条文补录8101.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L578) · [第 10 条 · 义务](行为规范001.lean#L582) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 12 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 14 条 · 可选申请及提议](条文补录3101.lean#L180) · [第 15 条 · 术语与末尾属类同一对象核对](条文补录14806.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L470) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 19 条 · 条件义务](条文补录401.lean#L483) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 23 条 · 支持事项](条文补录1501.lean#L68) · [第 24 条 · 可选办理方式](条文补录3101.lean#L194) · [第 25 条 · 条件许可行为](条文补录901.lean#L194) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 28 条 · 统筹职责核对](条文补录2801.lean#L169) · [第 29 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 30 条 · 条件义务](条文补录401.lean#L496) · [第 31 条 · 层级履行核对](条文补录4701.lean#L13) · [第 32 条 · 并列两项任务](条文补录1101.lean#L78) · [第 33 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 34 条 · 加强工作](条文补录1701.lean#L103) · [第 35 条 · 并列两项任务](条文补录1101.lean#L91) · [第 36 条 · 条件义务](条文补录401.lean#L509) · [第 37 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 38 条 · 条件许可行为](条文补录901.lean#L207) · [39](包头市城市更新条例.lean#L11) · [40](包头市城市更新条例.lean#L29) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 42 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 43 条 · 标准规范核对](条文补录1401.lean#L169) · [第 44 条 · 数量上限](条文补录101.lean#L313) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 46 条 · 加强工作](条文补录1701.lean#L116) · [第 47 条 · 义务](行为规范001.lean#L586) · [第 48 条 · 加强工作](条文补录1701.lean#L129) · [第 49 条 · 办理程度核对](条文补录2501.lean#L130) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 52 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 53 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L12) · [第 54 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 56 条 · 何时开始施行](条文补录001.lean#L1127) |
| [包头市城市绿化条例](原文/包头市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 办理程度核对](条文补录2501.lean#L143) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [第 7 条 · 并列义务](条文补录401.lean#L522) · [第 8 条 · 义务](行为规范001.lean#L593) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 10 条 · 义务](行为规范001.lean#L597) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 13 条 · 阶段义务](条文补录501.lean#L158) · [第 14 条 · 义务](行为规范001.lean#L601) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 16 条 · 义务](行为规范001.lean#L605) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 事前履责分支核对](条文补录3701.lean#L180) · [第 19 条 · 会同办理](条文补录1201.lean#L130) · [第 20 条 · 公示公开要求](条文补录2401.lean#L154) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 22 条 · 阶段禁止](条文补录501.lean#L171) · [第 23 条 · 组织职责核对](条文补录2801.lean#L182) · [第 24 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 25 条 · 并列行为核对](条文补录2301.lean#L54) · [第 26 条 · 义务](行为规范001.lean#L609) · [第 27 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [28](包头市城市绿化条例.lean#L11) · [第 29 条 · 及时办理](条文补录1201.lean#L143) · [30](包头市城市绿化条例.lean#L32) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 33 条 · 征求职责核对](条文补录2801.lean#L195) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 35 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 36 条 · 限期指令核对](条文补录2601.lean#L54) · [第 37 条 · 罚款区间](数值规则.lean#L196) · [第 38 条 · 罚款区间](条文补录001.lean#L1140) · [第 39 条 · 罚款区间](条文补录001.lean#L1153) · [第 40 条 · 罚款区间](条文补录001.lean#L1174) · [第 41 条 · 倍数罚款](条文补录101.lean#L324) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 43 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 45 条 · 何时开始施行](条文补录001.lean#L1187) |
| [包头市城镇开发边界管理条例](原文/包头市城镇开发边界管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [3](包头市城镇开发边界管理条例.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 并列原则核对](条文补录1401.lean#L182) · [第 7 条 · 标准规范核对](条文补录1401.lean#L195) · [第 8 条 · 清单义务适用](条文补录2001.lean#L125) · [9](包头市城镇开发边界管理条例.lean#L37) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 11 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 12 条 · 数量下限](条文补录101.lean#L338) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 15 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 16 条 · 义务](行为规范001.lean#L57) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 18 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 19 条 · 何时开始施行](条文补录14202.lean#L213) |
| [包头市大气污染防治条例](原文/包头市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L337) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [4](包头市大气污染防治条例.lean#L57) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [7](包头市大气污染防治条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L64) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 11 条 · 义务](行为规范001.lean#L68) · [第 12 条 · 分句条件义务](条文补录601.lean#L274) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 14 条 · 主体许可行为](条文补录901.lean#L220) · [第 15 条 · 义务](行为规范001.lean#L72) · [第 16 条 · 义务](行为规范001.lean#L76) · [第 17 条 · 义务](行为规范001.lean#L80) · [第 18 条 · 义务](行为规范001.lean#L84) · [第 19 条 · 义务](行为规范001.lean#L88) · [第 20 条 · 义务](行为规范001.lean#L92) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 22 条 · 义务](行为规范001.lean#L96) · [23](包头市大气污染防治条例.lean#L26) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 25 条 · 义务](行为规范001.lean#L100) · [第 26 条 · 明示途径核对](条文补录2701.lean#L129) · [第 27 条 · 义务](行为规范001.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L108) · [第 29 条 · 条件义务](条文补录401.lean#L535) · [第 30 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 33 条 · 并列行为核对](条文补录2301.lean#L68) · [第 34 条 · 义务](行为规范001.lean#L112) · [第 35 条 · 数量下限](条文补录101.lean#L349) · [第 36 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 37 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [38](包头市大气污染防治条例.lean#L71) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 40 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 42 条 · 限期指令核对](条文补录2601.lean#L68) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 44 条 · 何时开始施行](条文补录14202.lean#L227) |
| [包头市妇女权益保障条例](原文/包头市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 5 条 · 义务](行为规范001.lean#L616) · [第 6 条 · 清单职责适用](条文补录2001.lean#L139) · [第 7 条 · 义务](行为规范001.lean#L620) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 9 条 · 并列三项任务](条文补录1101.lean#L104) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L70) · [11](包头市妇女权益保障条例.lean#L11) · [第 12 条 · 适应关系核对](条文补录2701.lean#L142) · [第 13 条 · 并列三项任务](条文补录1101.lean#L117) · [第 14 条 · 阶段义务](条文补录501.lean#L184) · [15](包头市妇女权益保障条例.lean#L53) · [第 16 条 · 义务与禁止](条文补录601.lean#L287) · [17](包头市妇女权益保障条例.lean#L27) · [第 18 条 · 并列两项任务](条文补录1101.lean#L130) · [第 19 条 · 义务](行为规范001.lean#L624) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 21 条 · 未满周岁](条文补录101.lean#L361) · [第 22 条 · 义务](行为规范001.lean#L628) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 24 条 · 条件义务](条文补录401.lean#L548) · [第 25 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 26 条 · 阶段禁止](条文补录501.lean#L197) · [第 27 条 · 义务](行为规范001.lean#L632) · [第 28 条 · 阶段义务](条文补录501.lean#L210) · [第 29 条 · 义务](行为规范001.lean#L636) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 34 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 35 条 · 明示途径核对](条文补录2701.lean#L155) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 38 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 39 条 · 适用语境与行使权利](条文补录13801.lean#L62) · [第 40 条 · 完整前件与行权分支](条文补录13201.lean#L28) · [第 41 条 · 任一情形](条文补录001.lean#L1200) · [第 42 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 43 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L62) · [第 44 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 45 条 · 义务](行为规范001.lean#L640) · [46](包头市妇女权益保障条例.lean#L63) · [第 47 条 · 义务](行为规范001.lean#L644) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 49 条 · 期限余量](数值规则.lean#L209) · [第 50 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 52 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 53 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 57 条 · 责令事项核对](条文补录2601.lean#L82) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 59 条 · 何时开始施行](条文补录14202.lean#L241) |
| [包头市实施《内蒙古自治区文明行为促进条例》办法](原文/包头市实施《内蒙古自治区文明行为促进条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af) | 27 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L353) · [3](包头市实施《内蒙古自治区文明行为促进条例》办法.lean#L11) · [第 4 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L651) · [第 6 条 · 推进职责核对](条文补录2801.lean#L208) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 8 条 · 并列两项任务](条文补录1101.lean#L143) · [第 9 条 · 并列两项任务](条文补录1101.lean#L156) · [第 10 条 · 在字限定与同案行为核对](条文补录8101.lean#L101) · [第 11 条 · 加强工作](条文补录1701.lean#L142) · [第 12 条 · 加强工作](条文补录1701.lean#L155) · [第 13 条 · 并列两项任务](条文补录1101.lean#L169) · [第 14 条 · 分项义务](条文补录301.lean#L369) · [第 15 条 · 清单义务适用](条文补录2001.lean#L153) · [第 16 条 · 清单义务适用](条文补录2001.lean#L167) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 22 条 · 两项措施逐项核对](条文补录10401.lean#L107) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [24](包头市实施《内蒙古自治区文明行为促进条例》办法.lean#L26) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 27 条 · 何时开始施行](条文补录001.lean#L1219) |
| [包头市市政设施管理条例](原文/包头市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L391) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 7 条 · 并列义务](条文补录401.lean#L561) · [第 8 条 · 义务](行为规范001.lean#L658) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 10 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 12 条 · 规划方案核对](条文补录1401.lean#L208) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 14 条 · 规划方案核对](条文补录1401.lean#L221) · [第 15 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 16 条 · 并列行为核对](条文补录2301.lean#L82) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 18 条 · 主体许可行为](条文补录901.lean#L233) · [第 19 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 21 条 · 及时办理](条文补录1201.lean#L156) · [第 22 条 · 社会公开](条文补录1201.lean#L169) · [第 23 条 · 分句条件义务](条文补录601.lean#L300) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 25 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 26 条 · 分项禁止](条文补录301.lean#L409) · [第 27 条 · 日数余量](条文补录001.lean#L1232) · [第 28 条 · 分项义务](条文补录301.lean#L436) · [第 29 条 · 提前量](条文补录101.lean#L372) · [第 30 条 · 并列原则核对](条文补录1401.lean#L234) · [第 31 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L574) · [第 33 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 34 条 · 分句条件义务](条文补录601.lean#L313) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 36 条 · 阶段义务](条文补录501.lean#L223) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 38 条 · 阶段义务](条文补录501.lean#L236) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 40 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 41 条 · 禁止行为](条文补录001.lean#L1247) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 43 条 · 并列行为核对](条文补录2301.lean#L96) · [第 44 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 46 条 · 加强工作](条文补录1701.lean#L181) · [第 47 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 48 条 · 禁止行为](条文补录001.lean#L1268) · [第 49 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 50 条 · 期限余量](数值规则.lean#L222) · [51](包头市市政设施管理条例.lean#L11) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 53 条 · 权利和禁令分句分别核对](条文补录10301.lean#L44) · [第 54 条 · 禁止行为](条文补录001.lean#L1292) · [第 55 条 · 事前手续条件分支](条文补录3501.lean#L55) · [第 56 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 57 条 · 标准规范核对](条文补录1401.lean#L247) · [第 58 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 59 条 · 分项禁止](条文补录301.lean#L456) · [60](包头市市政设施管理条例.lean#L32) · [第 61 条 · 办理程度核对](条文补录2501.lean#L156) · [第 62 条 · 并列时效核对](条文补录2301.lean#L110) · [第 63 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 64 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 65 条 · 罚款区间](条文补录001.lean#L1308) · [第 66 条 · 罚款上限](条文补录101.lean#L383) · [第 67 条 · 罚款区间](条文补录001.lean#L1321) · [第 68 条 · 罚款区间](条文补录001.lean#L1339) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 70 条 · 何时开始施行](条文补录001.lean#L1355) |
| [包头市建筑垃圾管理条例](原文/包头市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L477) · [第 3 条 · 直接负责事项](条文补录801.lean#L236) · [第 4 条 · 并列原则核对](条文补录1401.lean#L260) · [第 5 条 · 主体权利行使](条文补录901.lean#L246) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 8 条 · 义务](行为规范001.lean#L665) · [9](包头市建筑垃圾管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L669) · [第 11 条 · 办理管理主体](条文补录2201.lean#L194) · [第 12 条 · 分项义务](条文补录301.lean#L493) · [第 13 条 · 义务](行为规范001.lean#L673) · [第 14 条 · 办理管理主体](条文补录2201.lean#L207) · [第 15 条 · 分项义务](条文补录301.lean#L511) · [第 16 条 · 条件义务](条文补录401.lean#L587) · [第 17 条 · 鼓励事项](条文补录1501.lean#L138) · [第 18 条 · 分项义务](条文补录301.lean#L533) · [第 19 条 · 明示并列义务同案核对](条文补录8801.lean#L43) · [第 20 条 · 义务](行为规范001.lean#L677) · [第 21 条 · 分项义务](条文补录301.lean#L555) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 23 条 · 条件义务](条文补录401.lean#L600) · [24](包头市建筑垃圾管理条例.lean#L27) · [第 25 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 26 条 · 义务](行为规范001.lean#L681) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L124) · [第 28 条 · 罚款区间](条文补录001.lean#L1368) · [第 29 条 · 罚款区间](数值规则.lean#L235) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 31 条 · 何时开始施行](条文补录14202.lean#L255) |
| [包头市志愿服务条例](原文/包头市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L574) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 分项义务](条文补录301.lean#L590) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 7 条 · 义务](行为规范001.lean#L688) · [第 8 条 · 分项义务](条文补录301.lean#L613) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 10 条 · 义务](行为规范001.lean#L692) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 12 条 · 义务](行为规范001.lean#L696) · [13](包头市志愿服务条例.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L249) · [第 15 条 · 义务](行为规范001.lean#L700) · [第 16 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 18 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 19 条 · 分项义务](条文补录301.lean#L636) · [第 20 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 分句条件义务](条文补录601.lean#L339) · [第 23 条 · 任一情形](条文补录001.lean#L1383) · [第 24 条 · 两项禁止](条文补录601.lean#L352) · [第 25 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 26 条 · 阶段义务](条文补录501.lean#L262) · [第 27 条 · 可选办理方式](条文补录3101.lean#L208) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L207) · [30](包头市志愿服务条例.lean#L26) · [第 31 条 · 义务](行为规范001.lean#L704) · [第 32 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 36 条 · 办理程度核对](条文补录2501.lean#L169) · [第 37 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L101) · [第 38 条 · 可选办理方式](条文补录3101.lean#L222) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 40 条 · 何时开始施行](条文补录14202.lean#L269) |
| [包头市未成年人保护条例](原文/包头市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 未满周岁](条文补录101.lean#L402) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 8 条 · 加强工作](条文补录1701.lean#L194) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 11 条 · 为字限定与同案行为核对](条文补录8101.lean#L116) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 13 条 · 禁止行为](条文补录001.lean#L1402) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 17 条 · 义务与禁止](条文补录601.lean#L378) · [第 18 条 · 义务](行为规范001.lean#L711) · [第 19 条 · 义务](行为规范001.lean#L715) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 21 条 · 禁止行为](条文补录001.lean#L1423) · [第 22 条 · 分句条件义务](条文补录601.lean#L391) · [第 23 条 · 义务](行为规范001.lean#L719) · [第 24 条 · 义务](行为规范001.lean#L723) · [第 25 条 · 适用语境与禁止行为](条文补录14805.lean#L28) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L125) · [28](包头市未成年人保护条例.lean#L61) · [29](包头市未成年人保护条例.lean#L11) · [第 30 条 · 分句条件义务](条文补录601.lean#L404) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L263) · [第 32 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 34 条 · 并列行为核对](条文补录2301.lean#L124) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 37 条 · 义务](行为规范001.lean#L727) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 39 条 · 义务](行为规范001.lean#L731) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 41 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [42](包头市未成年人保护条例.lean#L29) · [第 43 条 · 义务](行为规范001.lean#L735) · [第 44 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 45 条 · 日数余量](条文补录001.lean#L1442) · [第 46 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 47 条 · 未满周岁](条文补录101.lean#L413) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 49 条 · 分句条件义务](条文补录601.lean#L430) · [第 50 条 · 同版引条前件](条文补录10201.lean#L48) · [第 51 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 52 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L119) · [第 53 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L12) · [第 54 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 55 条 · 同版引款前件](条文补录10201.lean#L66) · [第 56 条 · 期限余量](数值规则.lean#L248) · [第 57 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 58 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L137) · [第 59 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 60 条 · 何时开始施行](条文补录14202.lean#L283) |
| [包头市残疾人保障条例](原文/包头市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 义务](行为规范001.lean#L119) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 8 条 · 义务](行为规范001.lean#L123) · [第 9 条 · 义务](行为规范001.lean#L127) · [第 10 条 · 义务](行为规范001.lean#L131) · [第 11 条 · 办理程度核对](条文补录2501.lean#L182) · [第 12 条 · 义务](行为规范001.lean#L135) · [第 13 条 · 义务](行为规范001.lean#L139) · [第 14 条 · 义务](行为规范001.lean#L143) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 16 条 · 并列两项任务](条文补录1101.lean#L182) · [第 17 条 · 鼓励职责核对](条文补录2801.lean#L221) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L403) · [20](包头市残疾人保障条例.lean#L11) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L416) · [23](包头市残疾人保障条例.lean#L27) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 25 条 · 可选行为及其限定核对](条文补录7601.lean#L380) · [第 26 条 · 义务](行为规范001.lean#L147) · [第 27 条 · 办理程度核对](条文补录2501.lean#L195) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 30 条 · 何时开始施行](条文补录14202.lean#L297) |
| [包头市气象灾害防御条例](原文/包头市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [3](包头市气象灾害防御条例.lean#L54) · [第 4 条 · 加强工作](条文补录1701.lean#L207) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 组织活动](条文补录1701.lean#L220) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L207) · [9](包头市气象灾害防御条例.lean#L11) · [第 10 条 · 禁止](行为规范001.lean#L742) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 14 条 · 组织活动](条文补录1701.lean#L233) · [15](包头市气象灾害防御条例.lean#L81) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 18 条 · 并列四项任务](条文补录1101.lean#L195) · [第 19 条 · 加强工作](条文补录1701.lean#L246) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 21 条 · 条件义务](条文补录401.lean#L613) · [第 22 条 · 标准规范核对](条文补录1401.lean#L273) · [第 23 条 · 并列五项任务](条文补录1101.lean#L208) · [第 24 条 · 条件义务](条文补录401.lean#L626) · [25](包头市气象灾害防御条例.lean#L26) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 29 条 · 会同职责核对](条文补录2801.lean#L234) · [第 30 条 · 分句条件义务](条文补录601.lean#L443) · [第 31 条 · 阶段义务](条文补录501.lean#L275) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 33 条 · 组织职责核对](条文补录2801.lean#L247) · [第 34 条 · 及时办理](条文补录1201.lean#L208) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L403) · [38](施行日期.lean#L1) |
| [包头市水土保持条例](原文/包头市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L30) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 5 条 · 组织职责核对](条文补录2801.lean#L260) · [第 6 条 · 职责分工事项](条文补录801.lean#L281) · [第 7 条 · 义务](行为规范001.lean#L749) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 10 条 · 及时办理](条文补录1201.lean#L221) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [15](包头市水土保持条例.lean#L11) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 17 条 · 期限余量](数值规则.lean#L261) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 19 条 · 各级职责](条文补录701.lean#L53) · [20](包头市水土保持条例.lean#L52) · [第 21 条 · 明确事项核对](条文补录3001.lean#L103) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 23 条 · 条件义务](条文补录401.lean#L639) · [第 24 条 · 义务](行为规范001.lean#L753) · [第 25 条 · 并列行为核对](条文补录2301.lean#L138) · [第 26 条 · 义务](行为规范001.lean#L757) · [第 27 条 · 义务](行为规范001.lean#L761) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [29](包头市水土保持条例.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L765) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 34 条 · 罚款上限](条文补录101.lean#L425) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 37 条 · 何时开始施行](条文补录14202.lean#L311) |
| [包头市水资源管理条例](原文/包头市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L660) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 义务](行为规范001.lean#L772) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 7 条 · 义务](行为规范001.lean#L776) · [第 8 条 · 规划方案核对](条文补录1401.lean#L286) · [第 9 条 · 行动优先性核对](条文补录2501.lean#L208) · [第 10 条 · 义务](行为规范001.lean#L780) · [第 11 条 · 组织职责核对](条文补录2801.lean#L273) · [12](包头市水资源管理条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L784) · [第 14 条 · 义务](行为规范001.lean#L788) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 17 条 · 条件义务](条文补录401.lean#L652) · [第 18 条 · 义务](行为规范001.lean#L792) · [第 19 条 · 义务](行为规范001.lean#L796) · [第 20 条 · 义务](行为规范001.lean#L800) · [第 21 条 · 义务](行为规范001.lean#L804) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 24 条 · 义务](行为规范001.lean#L808) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 26 条 · 义务](行为规范001.lean#L812) · [27](包头市水资源管理条例.lean#L28) · [第 28 条 · 义务](行为规范001.lean#L816) · [第 29 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 30 条 · 罚款区间](数值规则.lean#L274) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 32 条 · 何时开始施行](条文补录14202.lean#L325) |
| [包头市永久基本农田保护条例](原文/包头市永久基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 5 条 · 逐年办理](条文补录1201.lean#L234) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L286) · [第 9 条 · 义务接收对象核对](条文补录2901.lean#L96) · [第 10 条 · 登记备案要求](条文补录2401.lean#L167) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L442) · [12](包头市永久基本农田保护条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L154) · [第 14 条 · 已有规定转致核对](条文补录3301.lean#L152) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 17 条 · 义务](行为规范001.lean#L158) · [第 18 条 · 并列两项任务](条文补录1101.lean#L221) · [第 19 条 · 义务](行为规范001.lean#L162) · [20](包头市永久基本农田保护条例.lean#L27) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 23 条 · 处分对象及认定核对](条文补录13701.lean#L119) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 25 条 · 何时开始施行](条文补录14202.lean#L339) |
| [包头市河道管理条例](原文/包头市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L676) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L272) · [5](包头市河道管理条例.lean#L11) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 8 条 · 标准规范核对](条文补录1401.lean#L299) · [第 9 条 · 条件义务](条文补录401.lean#L665) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 12 条 · 并列行为核对](条文补录2301.lean#L152) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [15](包头市河道管理条例.lean#L34) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 17 条 · 普遍禁止](条文补录701.lean#L66) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 19 条 · 单项禁止记录核对](条文补录14201.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L288) · [第 21 条 · 办理管理主体](条文补录2201.lean#L220) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 23 条 · 标准规范核对](条文补录1401.lean#L312) · [第 24 条 · 并列行为核对](条文补录2301.lean#L166) · [第 25 条 · 如实提供](条文补录1201.lean#L247) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 27 条 · 事后履责分支核对](条文补录3701.lean#L236) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 29 条 · 会同办理](条文补录1201.lean#L260) · [第 30 条 · 条件义务](条文补录401.lean#L678) · [第 31 条 · 义务](行为规范001.lean#L823) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L166) · [第 33 条 · 罚款区间](条文补录001.lean#L1456) · [第 34 条 · 罚款区间](数值规则.lean#L287) · [第 35 条 · 罚款区间](条文补录001.lean#L1469) · [第 36 条 · 罚款区间](条文补录001.lean#L1482) · [第 37 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 39 条 · 何时开始施行](条文补录14202.lean#L353) |
| [包头市治理货物运输超限超载条例](原文/包头市治理货物运输超限超载条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 义务](行为规范001.lean#L830) · [第 5 条 · 职责分工事项](条文补录801.lean#L311) · [第 6 条 · 义务](行为规范001.lean#L834) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 8 条 · 义务](行为规范001.lean#L838) · [第 9 条 · 义务](行为规范001.lean#L842) · [第 10 条 · 义务](行为规范001.lean#L846) · [第 11 条 · 分项义务](条文补录301.lean#L692) · [第 12 条 · 禁止行为](条文补录001.lean#L1495) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 14 条 · 义务与禁止](条文补录601.lean#L469) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L468) · [16](包头市治理货物运输超限超载条例.lean#L11) · [第 17 条 · 及时办理](条文补录1201.lean#L273) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 19 条 · 义务](行为规范001.lean#L850) · [第 20 条 · 主体许可行为](条文补录901.lean#L259) · [第 21 条 · 义务](行为规范001.lean#L854) · [第 22 条 · 义务](行为规范001.lean#L858) · [第 23 条 · 日数余量](条文补录001.lean#L1514) · [24](包头市治理货物运输超限超载条例.lean#L30) · [第 25 条 · 提前量](条文补录101.lean#L436) · [第 26 条 · 期限余量](数值规则.lean#L300) · [第 27 条 · 行为限制对象与共同例外](条文补录27201.lean#L51) · [第 28 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 29 条 · 禁止行为](条文补录001.lean#L1531) · [第 30 条 · 明示途径核对](条文补录2701.lean#L220) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L180) · [第 32 条 · 罚款区间](条文补录001.lean#L1548) · [第 33 条 · 任一情形](条文补录001.lean#L1564) · [第 34 条 · 罚款区间](条文补录001.lean#L1582) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 37 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 38 条 · 何时开始施行](条文补录001.lean#L1595) |
| [包头市湿地保护条例](原文/包头市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170) | 34 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 5 条 · 义务](行为规范001.lean#L865) · [第 6 条 · 义务](行为规范001.lean#L869) · [第 7 条 · 义务](行为规范001.lean#L873) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L877) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L233) · [第 11 条 · 实际情况和需要核对](条文补录7401.lean#L71) · [第 12 条 · 公示公开要求](条文补录2401.lean#L180) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 14 条 · 义务](行为规范001.lean#L881) · [第 15 条 · 直接负责事项](条文补录801.lean#L326) · [第 16 条 · 义务](行为规范001.lean#L885) · [第 17 条 · 义务](行为规范001.lean#L889) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L234) · [20](包头市湿地保护条例.lean#L11) · [第 21 条 · 禁止](行为规范001.lean#L893) · [22](包头市湿地保护条例.lean#L28) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 24 条 · 义务](行为规范001.lean#L897) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 26 条 · 条件义务](条文补录401.lean#L691) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L194) · [第 28 条 · 罚款区间](数值规则.lean#L315) · [第 29 条 · 罚款区间](条文补录001.lean#L1608) · [第 30 条 · 罚款区间](条文补录001.lean#L1621) · [第 31 条 · 罚款区间](条文补录001.lean#L1634) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 33 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 34 条 · 何时开始施行](条文补录14202.lean#L367) |
| [包头市燃气管理条例](原文/包头市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L30) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 并列原则核对](条文补录1401.lean#L325) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 8 条 · 会同办理](条文补录1201.lean#L286) · [第 9 条 · 分句条件义务](条文补录601.lean#L495) · [第 10 条 · 单项禁止记录核对](条文补录14201.lean#L32) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 12 条 · 日数余量](条文补录001.lean#L1647) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 14 条 · 全部条件](条文补录001.lean#L1661) · [第 15 条 · 期限余量](数值规则.lean#L328) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 17 条 · 分项禁止](条文补录301.lean#L713) · [第 18 条 · 条件义务](条文补录401.lean#L704) · [第 19 条 · 义务与禁止](条文补录601.lean#L508) · [第 20 条 · 提前量](条文补录101.lean#L447) · [第 21 条 · 义务](行为规范001.lean#L904) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 23 条 · 义务](行为规范001.lean#L908) · [第 24 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [25](包头市燃气管理条例.lean#L11) · [第 26 条 · 日数余量](条文补录001.lean#L1679) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L246) · [29](包头市燃气管理条例.lean#L27) · [第 30 条 · 并列时效核对](条文补录2301.lean#L180) · [第 31 条 · 立即办理](条文补录1201.lean#L299) · [第 32 条 · 义务](行为规范001.lean#L912) · [第 33 条 · 条件义务](条文补录401.lean#L717) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 35 条 · 义务](行为规范001.lean#L916) · [第 36 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L198) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 39 条 · 禁止](行为规范001.lean#L920) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 41 条 · 及时办理](条文补录1201.lean#L312) · [第 42 条 · 逐项权利核对](条文补录4301.lean#L60) · [第 43 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 44 条 · 工作日数余量](条文补录001.lean#L1696) · [第 45 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 46 条 · 罚款区间](条文补录001.lean#L1710) · [第 47 条 · 罚款区间](条文补录001.lean#L1723) · [第 48 条 · 罚款区间](条文补录001.lean#L1736) · [第 49 条 · 罚款区间](条文补录001.lean#L1749) · [第 50 条 · 罚款区间](条文补录001.lean#L1762) · [第 51 条 · 罚款区间](条文补录001.lean#L1775) · [第 52 条 · 列举行为行政处分核对](条文补录3401.lean#L68) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 54 条 · 何时开始施行](条文补录14202.lean#L381) |
| [包头市爱国卫生工作条例](原文/包头市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [3](包头市爱国卫生工作条例.lean#L76) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 8 条 · 义务](行为规范001.lean#L927) · [第 9 条 · 义务](行为规范001.lean#L931) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 11 条 · 义务](行为规范001.lean#L935) · [第 12 条 · 义务](行为规范001.lean#L939) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L943) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 17 条 · 义务](行为规范001.lean#L947) · [18](包头市爱国卫生工作条例.lean#L11) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L337) · [21](包头市爱国卫生工作条例.lean#L102) · [第 22 条 · 义务](行为规范001.lean#L951) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [24](包头市爱国卫生工作条例.lean#L123) · [第 25 条 · 期限余量](数值规则.lean#L342) · [第 26 条 · 明示途径核对](条文补录2701.lean#L272) · [27](包头市爱国卫生工作条例.lean#L39) · [第 28 条 · 工作日数余量](条文补录001.lean#L1788) · [第 29 条 · 义务](行为规范001.lean#L955) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L208) · [第 32 条 · 罚款区间](条文补录001.lean#L1802) · [第 33 条 · 罚款区间](条文补录001.lean#L1815) · [第 34 条 · 罚款区间](条文补录001.lean#L1828) · [第 35 条 · 罚款区间](条文补录001.lean#L1841) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 37 条 · 何时开始施行](条文补录14202.lean#L395) |
| [包头市物业管理条例](原文/包头市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 3 条 · 分项义务](条文补录301.lean#L744) · [第 4 条 · 分项义务](条文补录301.lean#L767) · [第 5 条 · 分项义务](条文补录301.lean#L786) · [第 6 条 · 分项义务](条文补录301.lean#L811) · [第 7 条 · 分项义务](条文补录301.lean#L834) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 9 条 · 办理管理主体](条文补录2201.lean#L233) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 13 条 · 工作日数余量](条文补录001.lean#L1854) · [第 14 条 · 工作日数余量](条文补录001.lean#L1869) · [15](包头市物业管理条例.lean#L11) · [第 16 条 · 日数余量](条文补录001.lean#L1883) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 18 条 · 数量下限](条文补录101.lean#L459) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 20 条 · 并列行为核对](条文补录2301.lean#L194) · [第 21 条 · 日数余量](条文补录001.lean#L1898) · [第 22 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [23](包头市物业管理条例.lean#L29) · [第 24 条 · 日数余量](条文补录001.lean#L1912) · [第 25 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 26 条 · 全部条件](条文补录001.lean#L1931) · [第 27 条 · 条件义务](条文补录401.lean#L730) · [第 28 条 · 义务](行为规范001.lean#L962) · [第 29 条 · 并列两项任务](条文补录1101.lean#L234) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 32 条 · 期限余量](数值规则.lean#L357) · [第 33 条 · 可选事项正反记录核对](条文补录9701.lean#L452) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 35 条 · 罚款区间](条文补录001.lean#L1950) · [第 36 条 · 罚款区间](条文补录001.lean#L1963) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 38 条 · 何时开始施行](条文补录001.lean#L1976) |
| [包头市禁牧休牧条例](原文/包头市禁牧休牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 义务](行为规范001.lean#L169) · [第 5 条 · 职责分工事项](条文补录801.lean#L371) · [第 6 条 · 决定审批主体](条文补录2201.lean#L246) · [第 7 条 · 义务](行为规范001.lean#L173) · [第 8 条 · 清单禁止适用](条文补录2001.lean#L181) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 10 条 · 义务](行为规范001.lean#L177) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L142) · [第 13 条 · 义务](行为规范001.lean#L181) · [第 14 条 · 义务](行为规范001.lean#L185) · [第 15 条 · 义务](行为规范001.lean#L189) · [16](包头市禁牧休牧条例.lean#L11) · [第 17 条 · 倍数罚款](条文补录101.lean#L470) · [第 18 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 19 条 · 何时开始施行](条文补录14202.lean#L409) |
| [包头市科学技术普及条例](原文/包头市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 3 条 · 地域和事项](条文补录301.lean#L858) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L176) · [第 5 条 · 普遍禁止](条文补录701.lean#L79) · [第 6 条 · 义务](行为规范001.lean#L196) · [第 7 条 · 职责分工事项](条文补录801.lean#L386) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 9 条 · 义务](行为规范001.lean#L200) · [10](包头市科学技术普及条例.lean#L11) · [第 11 条 · 办理程度核对](条文补录2501.lean#L247) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 13 条 · 义务](行为规范001.lean#L204) · [第 14 条 · 义务](行为规范001.lean#L208) · [第 15 条 · 结合特定情况办理](条文补录1801.lean#L311) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 17 条 · 可选行为及其限定核对](条文补录7601.lean#L460) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 19 条 · 周期办理](条文补录1201.lean#L325) · [第 20 条 · 义务](行为规范001.lean#L212) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 22 条 · 义务](行为规范001.lean#L216) · [第 23 条 · 分句条件义务](条文补录601.lean#L547) · [24](包头市科学技术普及条例.lean#L41) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 27 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 31 条 · 何时开始施行](条文补录14202.lean#L423) |
| [包头市稀土高新技术产业开发区条例](原文/包头市稀土高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a) | 29 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 6 条 · 单项禁止记录核对](条文补录14201.lean#L52) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 9 条 · 义务](行为规范001.lean#L223) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 11 条 · 清单职责适用](条文补录2001.lean#L195) · [12](包头市稀土高新技术产业开发区条例.lean#L11) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L389) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 15 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 16 条 · 义务接收对象核对](条文补录2901.lean#L110) · [17](包头市稀土高新技术产业开发区条例.lean#L35) · [第 18 条 · 义务](行为规范001.lean#L227) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 20 条 · 直接负责事项](条文补录801.lean#L401) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L182) · [第 27 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 29 条 · 何时开始施行](条文补录27401.lean#L28) |
| [包头市老年人权益保障条例](原文/包头市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L337) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 9 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 10 条 · 协助职责核对](条文补录2801.lean#L312) · [第 11 条 · 周期办理](条文补录1201.lean#L338) · [第 12 条 · 条件许可行为](条文补录901.lean#L272) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 15 条 · 特定人义务与承担记录](条文补录21401.lean#L26) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [17](包头市老年人权益保障条例.lean#L11) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 19 条 · 义务](行为规范001.lean#L234) · [第 20 条 · 义务](行为规范001.lean#L238) · [第 21 条 · 阶段义务](条文补录501.lean#L301) · [第 22 条 · 义务](行为规范001.lean#L242) · [第 23 条 · 按时办理](条文补录1201.lean#L351) · [第 24 条 · 义务](行为规范001.lean#L246) · [第 25 条 · 分句条件义务](条文补录601.lean#L573) · [第 26 条 · 鼓励事项](条文补录1501.lean#L180) · [第 27 条 · 义务](行为规范001.lean#L250) · [第 28 条 · 义务](行为规范001.lean#L254) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L273) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 31 条 · 组织职责核对](条文补录2801.lean#L325) · [32](包头市老年人权益保障条例.lean#L29) · [第 33 条 · 并列三项任务](条文补录1101.lean#L247) · [第 34 条 · 实际情况和需要核对](条文补录7401.lean#L131) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 36 条 · 义务](行为规范001.lean#L258) · [第 37 条 · 条件许可行为](条文补录901.lean#L285) · [第 38 条 · 义务](行为规范001.lean#L262) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L376) · [40](包头市老年人权益保障条例.lean#L62) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 42 条 · 主体权利行使](条文补录901.lean#L298) · [第 43 条 · 义务](行为规范001.lean#L266) · [第 44 条 · 普遍禁止](条文补录701.lean#L92) · [第 45 条 · 义务](行为规范001.lean#L270) · [第 46 条 · 完整前件与行权分支](条文补录13201.lean#L45) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 50 条 · 责令改正主体](条文补录2201.lean#L259) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 52 条 · 何时开始施行](条文补录14202.lean#L437) |
| [包头市赛汗塔拉城中草原保护条例](原文/包头市赛汗塔拉城中草原保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 义务](行为规范001.lean#L969) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 7 条 · 及时办理](条文补录1201.lean#L364) · [第 8 条 · 义务](行为规范001.lean#L973) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L389) · [第 10 条 · 条件义务](条文补录401.lean#L743) · [11](包头市赛汗塔拉城中草原保护条例.lean#L11) · [第 12 条 · 两项禁止](条文补录601.lean#L599) · [第 13 条 · 协调关系核对](条文补录2701.lean#L298) · [14](包头市赛汗塔拉城中草原保护条例.lean#L36) · [第 15 条 · 及时办理](条文补录1201.lean#L377) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L215) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 24 条 · 分项义务](条文补录301.lean#L874) · [第 25 条 · 规定要求核对](条文补录1401.lean#L338) · [第 26 条 · 义务](行为规范001.lean#L977) · [第 27 条 · 义务](行为规范001.lean#L981) · [第 28 条 · 条件义务](条文补录401.lean#L756) · [第 29 条 · 层级履行核对](条文补录4701.lean#L28) · [第 30 条 · 义务](行为规范001.lean#L985) · [第 31 条 · 义务](行为规范001.lean#L989) · [第 32 条 · 义务](行为规范001.lean#L993) · [第 33 条 · 义务](行为规范001.lean#L997) · [第 34 条 · 义务](行为规范001.lean#L1001) · [第 35 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 36 条 · 义务](行为规范001.lean#L1005) · [第 37 条 · 处罚转致核对](条文补录3301.lean#L222) · [第 38 条 · 罚款区间](条文补录001.lean#L1989) · [第 39 条 · 罚款区间](条文补录001.lean#L2002) · [第 40 条 · 罚款区间](条文补录001.lean#L2015) · [第 41 条 · 罚款区间](条文补录001.lean#L2032) · [第 42 条 · 倍数罚款](条文补录101.lean#L486) · [第 43 条 · 罚款区间](条文补录001.lean#L2045) · [第 44 条 · 罚款区间](数值规则.lean#L371) · [第 45 条 · 罚款区间](条文补录001.lean#L2058) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L624) · [47](包头市赛汗塔拉城中草原保护条例.lean#L65) · [第 48 条 · 何时开始施行](条文补录14202.lean#L451) |
| [包头市长城保护条例](原文/包头市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 4 条 · 义务](行为规范001.lean#L277) · [第 5 条 · 义务](行为规范001.lean#L281) · [第 6 条 · 直接负责事项](条文补录801.lean#L431) · [7](包头市长城保护条例.lean#L11) · [第 8 条 · 指导职责核对](条文补录2801.lean#L338) · [第 9 条 · 义务](行为规范001.lean#L285) · [第 10 条 · 义务](行为规范001.lean#L289) · [第 11 条 · 组织开展活动](条文补录1701.lean#L259) · [第 12 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 13 条 · 加强工作](条文补录1701.lean#L272) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [16](包头市长城保护条例.lean#L53) · [第 17 条 · 义务](行为规范001.lean#L293) · [第 18 条 · 义务](行为规范001.lean#L297) · [第 19 条 · 如实提供](条文补录1201.lean#L390) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L236) · [第 21 条 · 编制文件](条文补录1601.lean#L363) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [23](包头市长城保护条例.lean#L27) · [第 24 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L155) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 28 条 · 何时开始施行](条文补录14202.lean#L465) |
| [包头市饮用水水源保护条例](原文/包头市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 4 条 · 原则适用核对](条文补录3801.lean#L180) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 8 条 · 特定人义务与承担记录](条文补录21401.lean#L43) · [第 9 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [10](包头市饮用水水源保护条例.lean#L11) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 12 条 · 禁止行为](条文补录001.lean#L2071) · [第 13 条 · 分项禁止](条文补录301.lean#L894) · [第 14 条 · 清单禁止适用](条文补录2001.lean#L209) · [15](包头市饮用水水源保护条例.lean#L29) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 17 条 · 条件义务](条文补录401.lean#L769) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 19 条 · 义务](行为规范001.lean#L1012) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 21 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 22 条 · 办理程度核对](条文补录2501.lean#L299) · [第 23 条 · 会同办理](条文补录1201.lean#L403) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 25 条 · 制定文件](条文补录1601.lean#L389) · [第 26 条 · 立即办理](条文补录1201.lean#L416) · [第 27 条 · 期限余量](数值规则.lean#L384) · [第 28 条 · 有外部责任规定时转引](条文补录10501.lean#L164) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 30 条 · 何时开始施行](条文补录14202.lean#L479) |
