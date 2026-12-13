# 洛阳市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 53 件**　共归档 53 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,968 / 1,968 个可计条号，其中 1,915 条涉及具体规则，另有 53 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [洛阳市《文物保护法》实施细则](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59)

索引公布日 2024-04-23，施行日 2024-04-23。

> 第十六条　文物保护单位中属于国家所有的纪念建筑物或古建筑（含附属建筑），未经市文物行政管理部门报上一级文物行政管理部门同意，并报原公布的人民政府批准，不得改变其管理体制和隶属关系。

[第 16 条 · 国有纪念建筑物或古建筑的管理体制和隶属关系变更 · 查看 Lean 形式化](洛阳市《文物保护法》实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有纪念建筑物或古建筑的管理体制和隶属关系变更。适用对象未经上级文物部门同意或未经原公布政府批准，不得变更 -/
def managementChangeBarred (covered upperConsent originalApproval : Bool) : Prop :=
  covered = true ∧ ¬ (upperConsent = true ∧ originalApproval = true)

theorem changeRequiresBothApprovals (upperConsent originalApproval : Bool)
    (notBarred : ¬ managementChangeBarred true upperConsent originalApproval) :
    upperConsent = true ∧ originalApproval = true := by
  cases upperConsent <;> cases originalApproval <;> simp_all [managementChangeBarred]

example : managementChangeBarred true true false := by unfold managementChangeBarred; decide
example : ¬ managementChangeBarred true true true := by unfold managementChangeBarred; decide
```

</details>

> 第二十二条　一切考古发掘单位，均应及时向市文物行政管理部门提出发掘情况的报告，并应尽快编写发掘学术报告。发掘学术报告编出后，所有出土文物应列出清单，除根据需要经市文物行政管理部门报省文物行政管理部门批准，留下少数标本外，移交市文物行政管理部门指定的单位保管，任何单位和个人不得侵占，未经发掘单位同意，任何人不得发表尚未公开发表的文物资料。

[第 22 条 · 发掘学术报告完成后的出土文物移交 · 查看 Lean 形式化](洛阳市《文物保护法》实施细则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发掘学术报告完成后的出土文物移交。报告编出后应向市文物部门指定单位移交，按需要经市报省批准留存的少数标本除外 -/
def transferRequired (reportCompleted retentionNeeded fewSpecimens provincialApprovalViaCity : Bool) : Prop :=
  reportCompleted = true ∧
    ¬ (retentionNeeded = true ∧ fewSpecimens = true ∧ provincialApprovalViaCity = true)

theorem unapprovedSpecimensMustBeTransferred (retentionNeeded fewSpecimens : Bool) :
    transferRequired true retentionNeeded fewSpecimens false := by
  simp [transferRequired]

example : transferRequired true true true false := by unfold transferRequired; decide
example : ¬ transferRequired true true true true := by unfold transferRequired; decide
```

</details>

> 第四十七条　非法经营（含收购、贩运、转手倒卖）文物，情节严重构成犯罪的，以投机倒把罪论处。

[第 47 条 · 历史文本罪名适用条件 · 查看 Lean 形式化](洛阳市《文物保护法》实施细则.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文本罪名适用条件。归档条文对非法经营文物、情节严重且构罪的情形列为投机倒把罪。 -/
def archivedIllegalAntiquitiesTradeRule (culturalRelic illegalTrade seriousCircumstances constitutesCrime : Bool) : Bool :=
  culturalRelic && illegalTrade && seriousCircumstances && constitutesCrime

theorem archivedIllegalAntiquitiesTradeRuleIff (culturalRelic illegalTrade seriousCircumstances constitutesCrime : Bool) :
    archivedIllegalAntiquitiesTradeRule culturalRelic illegalTrade seriousCircumstances constitutesCrime = true ↔ culturalRelic = true ∧ illegalTrade = true ∧ seriousCircumstances = true ∧ constitutesCrime = true := by
  simp [archivedIllegalAntiquitiesTradeRule, Bool.and_eq_true, and_assoc]

example : archivedIllegalAntiquitiesTradeRule true true true true = true := by decide
example : archivedIllegalAntiquitiesTradeRule false true true true = false := by decide
example : archivedIllegalAntiquitiesTradeRule true false true true = false := by decide
example : archivedIllegalAntiquitiesTradeRule true true false true = false := by decide
example : archivedIllegalAntiquitiesTradeRule true true true false = false := by decide
```

</details>

> 第四十九条　走私不属于珍贵文物的一般文物出口，以走私罪论处。

[第 49 条 · 走私一般文物出口的处理 · 查看 Lean 形式化](洛阳市《文物保护法》实施细则.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 走私一般文物出口的处理。归档条文对非珍贵的一般文物走私出口以走私罪论处。 -/
def archivedGeneralRelicExportSmuggling (ordinaryNonPreciousRelic smuggled exported : Bool) : Bool :=
  ordinaryNonPreciousRelic && smuggled && exported

theorem archivedGeneralRelicExportSmugglingIff (ordinaryNonPreciousRelic smuggled exported : Bool) :
    archivedGeneralRelicExportSmuggling ordinaryNonPreciousRelic smuggled exported = true ↔ ordinaryNonPreciousRelic = true ∧ smuggled = true ∧ exported = true := by
  simp [archivedGeneralRelicExportSmuggling, Bool.and_eq_true, and_assoc]

example : archivedGeneralRelicExportSmuggling true true true = true := by decide
example : archivedGeneralRelicExportSmuggling false true true = false := by decide
example : archivedGeneralRelicExportSmuggling true false true = false := by decide
example : archivedGeneralRelicExportSmuggling true true false = false := by decide
```

</details>

> 第五十条　哄抢施工、生产中出土的文物，以抢夺罪论处。

[第 50 条 · 哄抢出土文物的处理 · 查看 Lean 形式化](洛阳市《文物保护法》实施细则.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 哄抢出土文物的处理。归档条文将施工生产中出土文物被哄抢的行为以抢夺罪论处。 -/
def archivedExcavatedRelicSeizure (culturalRelic unearthedDuringConstructionOrProduction seizedByCrowd : Bool) : Bool :=
  culturalRelic && unearthedDuringConstructionOrProduction && seizedByCrowd

theorem archivedExcavatedRelicSeizureIff (culturalRelic unearthedDuringConstructionOrProduction seizedByCrowd : Bool) :
    archivedExcavatedRelicSeizure culturalRelic unearthedDuringConstructionOrProduction seizedByCrowd = true ↔ culturalRelic = true ∧ unearthedDuringConstructionOrProduction = true ∧ seizedByCrowd = true := by
  simp [archivedExcavatedRelicSeizure, Bool.and_eq_true, and_assoc]

example : archivedExcavatedRelicSeizure true true true = true := by decide
example : archivedExcavatedRelicSeizure false true true = false := by decide
example : archivedExcavatedRelicSeizure true false true = false := by decide
example : archivedExcavatedRelicSeizure true true false = false := by decide
```

</details>

> 第五十一条　国家工作人员玩忽职守，致使文物被盗、被毁、流失，造成重大损失的，以玩忽职守罪论处。

[第 51 条 · 职务过失与重大损失 · 查看 Lean 形式化](洛阳市《文物保护法》实施细则.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务过失与重大损失。归档条文将国家工作人员玩忽职守致文物被盗毁或流失并造成重大损失的行为以玩忽职守罪处理。 -/
def archivedRelicNeglectLiability (governmentFunctionary neglectOfDuty causesTheftDestructionOrLoss majorLoss : Bool) : Bool :=
  governmentFunctionary && neglectOfDuty && causesTheftDestructionOrLoss && majorLoss

theorem archivedRelicNeglectLiabilityIff (governmentFunctionary neglectOfDuty causesTheftDestructionOrLoss majorLoss : Bool) :
    archivedRelicNeglectLiability governmentFunctionary neglectOfDuty causesTheftDestructionOrLoss majorLoss = true ↔ governmentFunctionary = true ∧ neglectOfDuty = true ∧ causesTheftDestructionOrLoss = true ∧ majorLoss = true := by
  simp [archivedRelicNeglectLiability, Bool.and_eq_true, and_assoc]

example : archivedRelicNeglectLiability true true true true = true := by decide
example : archivedRelicNeglectLiability false true true true = false := by decide
example : archivedRelicNeglectLiability true false true true = false := by decide
example : archivedRelicNeglectLiability true true false true = false := by decide
example : archivedRelicNeglectLiability true true true false = false := by decide
```

</details>

### [洛阳市中小学校学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e)

索引公布日 2008-12-23。

> 第一条　为了有效预防和妥善处理中小学校学生人身伤害事故，保护学生的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等有关法律、法规规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。事故预防及妥善处理同属立法目的 -/
def schoolSafetyPurpose (prevention properHandling : Bool) : Bool :=
  prevention && properHandling

theorem schoolSafetyPurposeRequiresPrevention (prevention properHandling : Bool)
    (h : schoolSafetyPurpose prevention properHandling = true) : prevention = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolSafetyPurpose true true = true := rfl
example : schoolSafetyPurpose false true = false := rfl
```

</details>

> 第三条　预防伤害事故的发生，保障学生人身安全，是各级人民政府及其有关部门、学校举办者、学校、学生及其监护人和社会的共同责任。

[第 3 条 · 共同预防责任 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同预防责任。学校和监护人均承担学生伤害事故预防责任 -/
def jointPrevention (schoolResponsible guardianResponsible : Bool) : Bool :=
  schoolResponsible && guardianResponsible

theorem jointPreventionRequiresSchoolResponsible (schoolResponsible guardianResponsible : Bool)
    (h : jointPrevention schoolResponsible guardianResponsible = true) : schoolResponsible = true :=
  (Bool.and_eq_true_iff.mp h).1

example : jointPrevention true true = true := rfl
example : jointPrevention false true = false := rfl
```

</details>

> 第五条　学校依法负有对学生进行教育、管理和保护的责任。

[第 5 条 · 学校责任 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校责任。学校依法承担学生管理和保护责任 -/
def schoolManagementProtection (managesStudents protectsStudents : Bool) : Bool :=
  managesStudents && protectsStudents

theorem schoolManagementProtectionRequiresManagesStudents (managesStudents protectsStudents : Bool)
    (h : schoolManagementProtection managesStudents protectsStudents = true) : managesStudents = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolManagementProtection true true = true := rfl
example : schoolManagementProtection false true = false := rfl
```

</details>

> 第十条　卫生行政部门应当对学校的教育教学场所、教学用品、生活设施以及食品和饮用水的卫生状况依法进行监督检查，指导学校做好卫生工作；组织和督促有关医疗单位和专业防治机构做好学校学生传染病、常见病的预防控制工作；发现重大疫情，应当按照规定及时上报。

[第 10 条 · 学校一般卫生监督 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校一般卫生监督。卫生行政部门依法检查教学场所卫生状况并指导学校卫生工作 -/
def schoolSanitationOversight (inspectsTeachingPremises guidesSchool : Bool) : Bool :=
  inspectsTeachingPremises && guidesSchool

theorem schoolSanitationOversightRequiresInspectsTeachingPremises (inspectsTeachingPremises guidesSchool : Bool)
    (h : schoolSanitationOversight inspectsTeachingPremises guidesSchool = true) : inspectsTeachingPremises = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolSanitationOversight true true = true := rfl
example : schoolSanitationOversight false true = false := rfl
```

</details>

> 第十二条　学校应当加强对伤害事故的预防，并履行下列职责：
> （一）建立健全学校安全管理和伤害事故预防的组织机构、工作制度，制订各类突发事件应急预案，组织学生每学期进行应急演练，落实学校安全管理和伤害事故的预防措施；
> （二）每学期对学生进行法制、安全、心理健康、应急知识以及自我保护、自救与互救知识等教育，增强学生的安全意识，提高学生的防范能力。
> （三）学校不得组织学生参加抢险等应当由专业人员或者成年人从事的有危险的活动；
> （四）按照课程标准和教学要求开展的教育教学活动、社会实践和其他集体活动，应当采取必要的安全防护措施；
> （五）提供的教育教学和生活设施、设备，以及其他与学生的学习、生活有关的物品和服务，应当符合相关的质量、安全、卫生标准；
> （六）对所选择的实习单位和向学生提供设施、设备、物品和服务的经营者，应当审查其是否具备相应的资质和必要的安全保障条件，提供的设施、设备、物品和服务是否符合安全、卫生标准；
> （七）加强安全检查，必要时委托有资质的单位对校舍进行质量监测。对存在安全隐患的房屋、设施、设备，应当停止使用，采取防护、警示措施并予以维修或者更换，及时消除安全隐患；
> （八）加强消防安全意识，配备必要的消防器材，消除火灾隐患；
> （九）建立健全校车及其驾驶人安全管理制度，校车及其驾驶人资格应当符合国家和省有关规定；
> （十）对具有危险性的教学和生活设施设备、教学科研实验仪器、辐射材料及其他有毒有害物品、易燃易爆物品，应当建立健全使用和管理制度；
> （十一）对患有疾病或者有其他原因不适宜从事教育教学及辅助工作的教职员工，应当及时调整工作岗位；
> （十二）加强学校门卫管理和学生住宿区的安全保卫工作；
> （十三）对监护人书面告知以及学校自行发现的有特异体质或者疾病不适宜参加某种教育教学活动的学生，给予必要的照顾；
> （十四）对在教育教学活动期间以及学校负有管理责任的校舍、场地及其他教育教学设施、生活设施内突发疾病或者人身受到伤害的学生及时予以救助；
> （十五）知道或者应当知道学生有未到校、擅自离校等与学生人身安全直接相关的情形时，及时告知其监护人；
> （十六）发生自然灾害、重大事故、公共卫生事件、社会安全事件等突发公共事件时，启动应急预案，及时采取抢险、救助、防护措施，优先保护学生人身安全；
> （十七）法律、法规规定的其他职责。

[第 12 条 · 第十五项通知监护人 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五项通知监护人。学校知道或应知学生未到校或擅离校时应及时告知监护人 -/
def absenceNotice (knowsOrShouldKnow timelyGuardianNotice : Bool) : Bool :=
  knowsOrShouldKnow && timelyGuardianNotice

theorem absenceNoticeRequiresKnowsOrShouldKnow (knowsOrShouldKnow timelyGuardianNotice : Bool)
    (h : absenceNotice knowsOrShouldKnow timelyGuardianNotice = true) : knowsOrShouldKnow = true :=
  (Bool.and_eq_true_iff.mp h).1

example : absenceNotice true true = true := rfl
example : absenceNotice false true = false := rfl
```

</details>

> 第十三条　学校教职员工应当遵守法律、法规、规章和工作纪律，恪守职业道德，履行工作职责；不得在工作中违反操作规程及其他有关规定，不得擅离工作岗位；不得有侮辱、歧视、体罚以及其他伤害学生的行为。
> 学校教职员工发现学生行为具有危险性或者学生遭受侵害时，应当及时告诫、制止、保护，必要时报告公安机关处理。
> 突发自然灾害、事故灾难、公共卫生及社会安全事件时，教职员工应当及时采取必要措施，对学生进行救助。

[第 13 条 · 首款工作职责 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款工作职责。教职员工应履行工作职责且不得擅离岗位 -/
def staffDutyCompliance (performsAssignedDuties staysAtPost : Bool) : Bool :=
  performsAssignedDuties && staysAtPost

theorem staffDutyComplianceRequiresPerformsAssignedDuties (performsAssignedDuties staysAtPost : Bool)
    (h : staffDutyCompliance performsAssignedDuties staysAtPost = true) : performsAssignedDuties = true :=
  (Bool.and_eq_true_iff.mp h).1

example : staffDutyCompliance true true = true := rfl
example : staffDutyCompliance false true = false := rfl
```

</details>

> 第十四条　学生的监护人应当依法履行监护职责，对学生进行正确的教育、引导和管理，预防和制止学生的不良行为，配合学校做好学生的安全教育、管理和保护工作。
> 对有特异体质、特殊疾病或者异常心理状况的学生，其监护人应当将相关情况及时书面告知学校，并提供医疗机构出具的诊断证明。
> 对患有需要隔离治疗传染病的学生在传染期内应当隔离治疗；返校上课时应当提供医疗机构出具的相应证明。

[第 14 条 · 首款监护义务 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款监护义务。监护人依法履行监护职责并配合学校开展学生管理保护工作 -/
def guardianCooperation (performsGuardianship cooperatesWithSchool : Bool) : Bool :=
  performsGuardianship && cooperatesWithSchool

theorem guardianCooperationRequiresPerformsGuardianship (performsGuardianship cooperatesWithSchool : Bool)
    (h : guardianCooperation performsGuardianship cooperatesWithSchool = true) : performsGuardianship = true :=
  (Bool.and_eq_true_iff.mp h).1

example : guardianCooperation true true = true := rfl
example : guardianCooperation false true = false := rfl
```

</details>

> 第二十二条　学校应当在较大伤害事故处理结束之日起五日内将事故处理结果书面报告所在地的教育行政部门；重大或者群体性伤害事故的处理结果应当在处理结束之日起五日内书面报告本级人民政府和上一级教育行政部门。

[第 22 条 · 处理结果书面报告期限 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理结果书面报告期限。较大及重大或者群体性事故均须在处理结束之日起五日内书面报告 -/
def writtenReportWithinFiveDays (elapsedDays : Nat) : Bool :=
  decide (elapsedDays ≤ 5)

theorem writtenReportWithinFiveDaysBoundary : writtenReportWithinFiveDays 5 = true := by decide

example : writtenReportWithinFiveDays 5 = true := by decide
example : writtenReportWithinFiveDays 6 = false := by decide
```

</details>

> 第二十三条　任何单位和个人不得阻挠、干涉依法进行的伤害事故调查处理，不得侮辱、恐吓、殴打、扣留学校教职员工和学生，不得侵占、损毁学校的教育教学、生活设施、设备和其他财产，不得妨碍学校正常教育教学秩序。

[第 23 条 · 调查处理秩序 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查处理秩序。不得阻挠或干涉依法进行的事故调查处理 -/
def investigationUndisturbed (noObstruction noInterference : Bool) : Bool :=
  noObstruction && noInterference

theorem investigationUndisturbedRequiresNoObstruction (noObstruction noInterference : Bool)
    (h : investigationUndisturbed noObstruction noInterference = true) : noObstruction = true :=
  (Bool.and_eq_true_iff.mp h).1

example : investigationUndisturbed true true = true := rfl
example : investigationUndisturbed false true = false := rfl
```

</details>

> 第二十五条　因下列情形之一造成的伤害事故，由学校承担与其过错相应的赔偿责任：
> （一）学校的教育教学设施、生活设施及设备不符合安全标准或者管理、维护不当的；
> （二）学校组织教育教学活动，未按照规定对学生进行必要的安全教育或者未采取必要的安全防护措施的；
> （三）学校组织的劳动、体育运动等体力活动，明显超出学生年龄和生理承受能力的；
> （四）学校向学生提供的药品、食品、饮用水、文具或者其他物品不符合质量、安全、卫生标准的；
> （五）学校明知学生有不适应某种教育教学活动的特异体质或者疾病，未予以必要照顾的；
> （六）学校明知学生患有需要隔离治疗的传染病，未采取有效防范措施的；
> （七）学校发生学生突发疾病或者受到伤害，未及时采取相应救护措施的；
> （八）学校教职员工侮辱、体罚、殴打学生的；
> （九）学校教职员工擅离工作岗位，或者虽在工作岗位，未履行职责的；
> （十）学校教职员工发现学生行为具有危险性，未进行必要的告诫、制止的；
> （十一）学校知道或者应当知道教职员工患有不适宜担任教育教学及辅助工作的疾病，未采取必要措施而发生教职员工伤害学生事故的；
> （十二）学校的安全保卫、消防、设备管理等安全制度有疏漏，或者管理混乱，存在安全隐患的；
> （十三）对于可以预见的自然灾害防范不力而造成学生伤害的；
> （十四）学校知道或者应当知道学生非正常缺席、擅自离校，但未及时发现或者未及时告知其监护人，导致学生脱离监护人的保护而发生伤害的；
> （十五）法律、法规规定由学校承担责任的其他情形。

[第 25 条 · 第九项过错赔偿 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九项过错赔偿。教职员工擅离岗位造成伤害事故时学校承担相应过错赔偿责任 -/
def staffAbsenceLiability (staffLeftPostWithoutPermission causedInjury : Bool) : Bool :=
  staffLeftPostWithoutPermission && causedInjury

theorem staffAbsenceLiabilityRequiresStaffLeftPostWithoutPermission (staffLeftPostWithoutPermission causedInjury : Bool)
    (h : staffAbsenceLiability staffLeftPostWithoutPermission causedInjury = true) : staffLeftPostWithoutPermission = true :=
  (Bool.and_eq_true_iff.mp h).1

example : staffAbsenceLiability true true = true := rfl
example : staffAbsenceLiability false true = false := rfl
```

</details>

> 第二十六条　学校对发生的伤害事故，已履行相应职责，行为并无不当，且法律、法规规定不属于学校承担责任的情形，不承担赔偿责任。

[第 26 条 · 学校赔偿责任排除 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校赔偿责任排除。依法不属于学校责任且学校已履职、行为无不当，学校不承担赔偿责任 -/
def schoolCompensationExemption (fulfilledDutiesWithoutWrongdoing lawExcludesSchoolLiability : Bool) : Bool :=
  fulfilledDutiesWithoutWrongdoing && lawExcludesSchoolLiability

theorem schoolCompensationExemptionRequiresFulfilledDutiesWithoutWrongdoing (fulfilledDutiesWithoutWrongdoing lawExcludesSchoolLiability : Bool)
    (h : schoolCompensationExemption fulfilledDutiesWithoutWrongdoing lawExcludesSchoolLiability = true) : fulfilledDutiesWithoutWrongdoing = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolCompensationExemption true true = true := rfl
example : schoolCompensationExemption false true = false := rfl
```

</details>

> 第二十八条　伤害事故损害赔偿费用的范围和标准，依照国家和省有关规定，根据事故和学生的具体情况确定。

[第 28 条 · 赔偿费用范围与标准 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赔偿费用范围与标准。依国家和省有关规定并考虑事故与学生具体情况确定赔偿费用 -/
def compensationAssessment (followsNationalAndProvincialRules considersIndividualCircumstances : Bool) : Bool :=
  followsNationalAndProvincialRules && considersIndividualCircumstances

theorem compensationAssessmentRequiresFollowsNationalAndProvincialRules (followsNationalAndProvincialRules considersIndividualCircumstances : Bool)
    (h : compensationAssessment followsNationalAndProvincialRules considersIndividualCircumstances = true) : followsNationalAndProvincialRules = true :=
  (Bool.and_eq_true_iff.mp h).1

example : compensationAssessment true true = true := rfl
example : compensationAssessment false true = false := rfl
```

</details>

> 第三十条　学生为了维护国家、集体利益或者他人的合法权益而受到伤害的，由侵害人承担赔偿责任。没有侵害人、不能确定侵害人或者侵害人没有赔偿能力的，受益人应当给予适当经济补偿。

[第 30 条 · 无法确定侵害人时的补偿 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L225)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无法确定侵害人时的补偿。为保护他人合法权益受伤且不能确定侵害人时受益人应给予适当经济补偿 -/
def beneficiaryCompensation (injuredProtectingLawfulRights wrongdoerUnidentified : Bool) : Bool :=
  injuredProtectingLawfulRights && wrongdoerUnidentified

theorem beneficiaryCompensationRequiresInjuredProtectingLawfulRights (injuredProtectingLawfulRights wrongdoerUnidentified : Bool)
    (h : beneficiaryCompensation injuredProtectingLawfulRights wrongdoerUnidentified = true) : injuredProtectingLawfulRights = true :=
  (Bool.and_eq_true_iff.mp h).1

example : beneficiaryCompensation true true = true := rfl
example : beneficiaryCompensation false true = false := rfl
```

</details>

> 第三十四条　当事人及其他有关人员在伤害事故处理过程中有下列情形之一的，由教育行政部门或者其他有关部门予以制止；造成损害的，依法承担民事责任；违反有关法律法规的，依法处理；构成犯罪的，依法追究刑事责任：
> （一）侮辱、恐吓、殴打学校教职员工、学生的；
> （二）侵占、损毁学校教育教学、生活设施、设备和其他财产的；
> （三）扰乱学校正常教学秩序的。
> 对伤害事故负有责任的学生，学校可以依据相关管理规定给予相应处分；情节严重的，由有关部门依照有关法律、法规予以处理。

[第 34 条 · 首款第三项处置 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L240)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款第三项处置。事故处理中扰乱正常教学秩序由教育行政部门或者其他有关部门制止 -/
def orderDisruptionIntervention (duringAccidentHandling disruptsTeaching : Bool) : Bool :=
  duringAccidentHandling && disruptsTeaching

theorem orderDisruptionInterventionRequiresDuringAccidentHandling (duringAccidentHandling disruptsTeaching : Bool)
    (h : orderDisruptionIntervention duringAccidentHandling disruptsTeaching = true) : duringAccidentHandling = true :=
  (Bool.and_eq_true_iff.mp h).1

example : orderDisruptionIntervention true true = true := rfl
example : orderDisruptionIntervention false true = false := rfl
```

</details>

> 第三十五条　本条例下列用语的含义：
> （一）中小学校，是指本市行政区域内经批准依法设立的全日制小学、初级中学、高级中学、特殊教育学校和各类中等职业学校等教育机构；
> （二）学生，是指在本条第（一）项所列中小学校就读的受教育者；
> （三）教职员工，是指本条第（一）项所列中小学校的行政管理人员、教师及其他工作人员；
> （四）学校的举办者，是指举办学校的人民政府、行业主管部门和民办学校的出资人；
> （五）教育教学活动期间，是指在校内与教育教学相关的活动期间和寄宿学生住宿期间，以及学校组织的校外活动期间；
> （六）伤害事故，是指由于外因造成学生的死亡，肢体残疾，组织器官、精神功能障碍，以及其他影响人身健康的受伤害事件；
> （七）较大伤害事故，是指发生学生重伤一人，或者轻伤二人的受伤害事件；
> （八）重大或者群体性伤害事故，是指发生学生死亡一人以上，或者重伤二人以上，以及三人以上群体的受伤害事件。

[第 35 条 · 第一项学校定义 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L259)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项学校定义。在本市经批准依法设立的全日制小学属于中小学校 -/
def schoolCoverageDefinition (approvedInCity fullTimePrimarySchool : Bool) : Bool :=
  approvedInCity && fullTimePrimarySchool

theorem schoolCoverageDefinitionRequiresApprovedInCity (approvedInCity fullTimePrimarySchool : Bool)
    (h : schoolCoverageDefinition approvedInCity fullTimePrimarySchool = true) : approvedInCity = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolCoverageDefinition true true = true := rfl
example : schoolCoverageDefinition false true = false := rfl
```

</details>

> 第三十六条　幼儿园的儿童，少年宫、少年儿童活动中心、少年业余体校等其他教育机构中的学生伤害事故的预防与处理，参照本条例执行。

[第 36 条 · 参照执行范围 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L282)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行范围。幼儿园儿童伤害事故的预防与处理参照本条例 -/
def kindergartenReference (kindergartenChild preventionOrHandling : Bool) : Bool :=
  kindergartenChild && preventionOrHandling

theorem kindergartenReferenceRequiresKindergartenChild (kindergartenChild preventionOrHandling : Bool)
    (h : kindergartenReference kindergartenChild preventionOrHandling = true) : kindergartenChild = true :=
  (Bool.and_eq_true_iff.mp h).1

example : kindergartenReference true true = true := rfl
example : kindergartenReference false true = false := rfl
```

</details>

> 第三十七条　本条例自2009年3月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L297)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日编码核验2009年3月1日施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def schoolInjuryStart (date : Nat) : Bool :=
  decide (20090301 ≤ date)

theorem schoolInjuryStartBoundary : schoolInjuryStart 20090301 = true := by decide

example : schoolInjuryStart 20090301 = true := by decide
example : schoolInjuryStart 20090228 = false := by decide
```

</details>

### [洛阳市人民代表大会及其常务委员会地方立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8)

索引公布日 2001-04-18。

> 第二条　本规定所称地方性法规，是指市人民代表大会及其常务委员会依照法定权限和程序通过并报经省人民代表大会常务委员会批准后公布施行、在本行政区域内具有[[法律]{.underline}](http://www.govyi.com/gongwenxiezuo/gongjianfa/Index.shtml)效力的条例、规定、办法等规范性文件。

[第 2 条 · 地方性法规认定 · 查看 Lean 形式化](洛阳市人民代表大会及其常务委员会地方立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规认定。市人大或其常委会依权限和程序通过，省人大常委会批准后公布施行，并在本行政区域内具法律效力的条例、规定、办法等规范性文件。批准与公布施行的时间先后以输入表示。 -/
def qualifiesAsLocalRegulation (normative cityEnacted lawful provincialApproved
    promulgatedAfterApproval localLegalEffect : Bool) : Bool :=
  normative && cityEnacted && lawful && provincialApproved &&
    promulgatedAfterApproval && localLegalEffect

theorem definitionRequiresProvincialApproval :
    qualifiesAsLocalRegulation true true true false true true = false := by decide

example : qualifiesAsLocalRegulation true true true true true true = true := by decide
example : qualifiesAsLocalRegulation true true true true false true = false := by decide
```

</details>

> 第十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本规定重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 16 条 · 未获通过法规案的重新提出与审议 · 查看 Lean 形式化](洛阳市人民代表大会及其常务委员会地方立法程序规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过法规案的重新提出与审议。提案人认为必须制定时，可依规定重新提出。原未获市人大通过的提请市人大审议决定，由主席团决定是否列入议程。原未获常委会通过的由主任会议决定是否列入议程。 -/
inductive VotingBody where
  | assembly | standingCommittee
  deriving DecidableEq

inductive AgendaAuthority where
  | presidium | directorsMeeting
  deriving DecidableEq

def resubmissionRoute (body : VotingBody) (failed deemedNecessary compliant : Bool) :
    Option (AgendaAuthority × VotingBody) :=
  if failed && deemedNecessary && compliant then
    match body with
    | .assembly => some (.presidium, .assembly)
    | .standingCommittee => some (.directorsMeeting, .standingCommittee)
  else none

theorem assemblyRejectionReturnsToAssembly :
    resubmissionRoute .assembly true true true = some (.presidium, .assembly) := by decide

example : resubmissionRoute .standingCommittee true true true =
    some (.directorsMeeting, .standingCommittee) := by decide
example : resubmissionRoute .assembly true false true = none := by decide
```

</details>

> 第三十二条　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案审议修改情况的报告；由分组会议对法制委员会提出的地方性法规草案修改稿进一步审议。

[第 32 条 · 常委会第二次审议 · 查看 Lean 形式化](洛阳市人民代表大会及其常务委员会地方立法程序规定.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会第二次审议。全体会议听取法制委员会关于草案审议修改情况的报告，分组会议进一步审议法制委员会提出的修改稿。 -/
def secondReadingSteps (plenaryHearsLegalCommitteeReport
    groupReviewsLegalCommitteeRevision : Bool) : Bool :=
  plenaryHearsLegalCommitteeReport && groupReviewsLegalCommitteeRevision

theorem secondReadingNeedsGroupReview :
    secondReadingSteps true false = false := by decide

example : secondReadingSteps true true = true := by decide
example : secondReadingSteps false true = false := by decide
```

</details>

> 第三十七条　地方性法规案经常务委员会两次会议审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，由法制委员会进一步审议。

[第 37 条 · 暂不表决及进一步审议 · 查看 Lean 形式化](洛阳市人民代表大会及其常务委员会地方立法程序规定.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂不表决及进一步审议。经常委会两次会议审议仍有重大问题需进一步研究，经主任会议同意，可暂不付表决，并交法制委员会进一步审议。 -/
def mayDeferForLegalCommitteeReview (reviews : Nat) (majorIssue consent : Bool) : Bool :=
  decide (2 ≤ reviews) && majorIssue && consent

theorem deferralRequiresTwoReviews :
    mayDeferForLegalCommitteeReview 1 true true = false := by decide

example : mayDeferForLegalCommitteeReview 2 true true = true := by decide
example : mayDeferForLegalCommitteeReview 2 true false = false := by decide
```

</details>

### [洛阳市企业职工民主权利保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9)

索引公布日 2001-08-06。

> 第十四条　企业董事会、监事会召开会议，应当于十日前将会议议题及内容书面通知职工董事、职工监事。职工董事、职工监事应当就会议议题和涉及职工切身利益的事项征询职工和工会的意见。\
> 职工董事、职工监事应当按照大多数职工的意愿履行职务，向职工（代表）大会负责，并定期向职工（代表）大会述职或报告工作。\

[第 14 条 · 企业董事会、监事会召开会议的书面通知 · 查看 Lean 形式化](洛阳市企业职工民主权利保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业董事会、监事会召开会议的书面通知。向职工董事、职工监事提前至少十日书面告知议题及内容。 -/
def TimelyMeetingNotice (leadDays : Nat) (written hasAgenda hasContent : Bool) : Prop :=
  10 ≤ leadDays ∧ written = true ∧ hasAgenda = true ∧ hasContent = true

theorem notice_of_eleven_days (leadDays : Nat) (h : 11 ≤ leadDays) :
    TimelyMeetingNotice leadDays true true true :=
  ⟨Nat.le_trans (by decide : 10 ≤ 11) h, rfl, rfl, rfl⟩

example : TimelyMeetingNotice 10 true true true := by
  unfold TimelyMeetingNotice
  decide

example : ¬ TimelyMeetingNotice 9 true true true := by
  unfold TimelyMeetingNotice
  decide

example : ¬ TimelyMeetingNotice 12 true true false := by
  unfold TimelyMeetingNotice
  decide
```

</details>

> 第十六条　国有、集体及国有、集体控股企业实行厂务公开制度。凡涉及企业经营管理、职工切身利益、企业领导人廉洁自律的重大事项以及绝大多数职工认为应当公开的事项，除法律另有规定和企业的商业秘密外，都应当通过职工（代表）大会、厂务公开栏等形式予以公开，听取职工意见，接受职工监督。\
> 厂务公开的具体范围、内容和程序由职工（代表）大会讨论决定。\

[第 16 条 · 实行厂务公开制度的企业的事项公开义务 · 查看 Lean 形式化](洛阳市企业职工民主权利保障条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实行厂务公开制度的企业的事项公开义务。相关重大事项或绝大多数职工要求公开的事项原则上应公开。法律另有规定或涉及企业商业秘密的事项属于例外。 -/
def FactoryDisclosureRequired
    (coveredEnterprise majorMatter employeeDemand legalException tradeSecret : Bool) : Prop :=
  coveredEnterprise = true ∧ (majorMatter = true ∨ employeeDemand = true) ∧
    legalException = false ∧ tradeSecret = false

theorem trade_secret_excludes_disclosure_duty (coveredEnterprise majorMatter employeeDemand legalException : Bool) :
    ¬ FactoryDisclosureRequired coveredEnterprise majorMatter employeeDemand legalException true := by
  intro required
  cases required.2.2.2

example : FactoryDisclosureRequired true false true false false := by
  unfold FactoryDisclosureRequired
  decide

example : ¬ FactoryDisclosureRequired true true true true false := by
  unfold FactoryDisclosureRequired
  decide
```

</details>

### [洛阳市伊洛河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第三十三条　露天矿山企业开采矿产资源应当按照有关技术规范、规程等，对含有毒有害水污染物的废水进行分类收集、处理；对尾矿、废石等固体废物的集中收集、贮存场所，根据实际采取必要的防渗措施，防止污染土壤、水体。

[第 33 条 · 行政义务 · 查看 Lean 形式化](洛阳市伊洛河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政义务。矿山企业按规范对有害废水分类收集处理并对固废集中场所采取适当污染防治措施。 -/
def openMinePollutionDuty33 (openPitOperator mineralExtraction toxicWastewaterManaged solidWasteSiteSafeguarded : Bool) : Bool := openPitOperator && mineralExtraction && (toxicWastewaterManaged || solidWasteSiteSafeguarded)
theorem openMinePollutionDuty33Positive : openMinePollutionDuty33 true true false true = true := rfl
example : openMinePollutionDuty33 true true false true = true := rfl
example : openMinePollutionDuty33 false true false true = false := rfl
```

</details>

### [洛阳市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392)

索引公布日 2023-08-24，施行日 2023-11-01。

> 第四条　坚持中国共产党的领导，充分发挥社区党组织的战斗堡垒作用和党员带头作用，建立健全社区党组织领导下的居（村）民委员会、业主委员会或者物业管理委员会、物业服务人协调运行机制，形成治理合力。

[第 4 条 · 物业管理协调运行机制 · 查看 Lean 形式化](洛阳市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理协调运行机制。由社区党组织领导，居（村）民委员会、业主委员会或物业管理委员会、物业服务人共同纳入协调机制。 -/
def coordinationMechanism (communityPartyLeadership residentsCommittee ownersCommittee
    propertyManagementCommittee propertyServiceProvider : Bool) : Bool :=
  communityPartyLeadership && residentsCommittee &&
  (ownersCommittee || propertyManagementCommittee) && propertyServiceProvider
theorem managementCommitteeCanFillCommitteeRole :
    coordinationMechanism true true false true true = true := by decide
example : coordinationMechanism true true true false true = true := by decide
example : coordinationMechanism true true false false true = false := by decide
example : coordinationMechanism true true true true false = false := by decide
```

</details>

### [洛阳市保护和奖励维护社会治安见义勇为人员条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af)

索引公布日 2002-12-23。

> 第十一条　公民因见义勇为误工的，视同出勤。因见义勇为致残的，由单位或户籍所在地的民政部门按照因公（工）伤残待遇对待；致残后完全丧失劳动能力的，由户籍所在地的民政部门按上一年度当地居民人均消费性支出两倍以上的标准向其逐年发放生活费用；生活完全不能自理且家庭无人照顾的，由户籍所在地的民政部门安置供养。\

[第 11 条 · 致残后完全丧失劳动能力时逐年发放生活费用的标准 · 查看 Lean 形式化](洛阳市保护和奖励维护社会治安见义勇为人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 致残后完全丧失劳动能力时逐年发放生活费用的标准。在见义勇为致残且完全丧失劳动能力的前提下，由户籍所在地民政部门按上一年度当地居民人均消费性支出两倍以上的标准逐年发放生活费用。金额采用同一最小货币单位。 -/
def livingExpenseStandard (disabledByAct lostAllWorkCapacity : Bool)
    (priorYearExpenditure annualPayment : Nat) : Prop :=
  disabledByAct = true ∧ lostAllWorkCapacity = true ∧
    2 * priorYearExpenditure ≤ annualPayment

theorem double_expenditure_meets_standard (expenditure : Nat) :
    livingExpenseStandard true true expenditure (2 * expenditure) := by
  exact ⟨rfl, rfl, Nat.le_refl _⟩

example : livingExpenseStandard true true 12000 24000 := by
  unfold livingExpenseStandard
  decide

example : ¬ livingExpenseStandard true true 12000 23999 := by
  unfold livingExpenseStandard
  decide

example : ¬ livingExpenseStandard true false 12000 24000 := by
  unfold livingExpenseStandard
  decide
```

</details>

> 第十六条　见义勇为人员的合法权益依照本条例未得到保护的，本人及其亲属或者所在单位、村（居）民委员会可以向公安、民政、劳动和社会保障等部门提出申诉，有关部门应当自接到申诉之日起十个工作日内向申诉人作出答复。对于拒不履行本条例规定职责的单位，由市、县（市、区）人民政府责令履行，并对责任人视情节作出处理。\

[第 16 条 · 有关部门接到申诉后向申诉人答复的期限 · 查看 Lean 形式化](洛阳市保护和奖励维护社会治安见义勇为人员条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门接到申诉后向申诉人答复的期限。自接到申诉之日起计，答复至迟在第十个工作日。以已经依规定接到申诉为前提，工作日序号从一开始。 -/
def timelyComplaintReply (repliedToComplainant : Bool) (workingDay : Nat) : Prop :=
  repliedToComplainant = true ∧ 1 ≤ workingDay ∧ workingDay ≤ 10

theorem reply_on_tenth_working_day : timelyComplaintReply true 10 := by
  unfold timelyComplaintReply
  decide

example : timelyComplaintReply true 1 := by
  unfold timelyComplaintReply
  decide

example : ¬ timelyComplaintReply true 11 := by
  unfold timelyComplaintReply
  decide

example : ¬ timelyComplaintReply false 10 := by
  unfold timelyComplaintReply
  decide
```

</details>

### [洛阳市停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743)

2024年5月8日通过，2024年5月30日河南省人大常委会批准。

> 第二十二条　从事停车设施经营服务的，应当依法办理市场主体登记等相关手续，取得营业执照十五日内向城市管理部门备案。经营者应当对所提交材料真实性和合法性负责。
> 本条例施行前已经投入使用的公共停车设施，经营者应当在本条例施行之日起三十日内向城市管理部门备案。
> 备案内容发生变更的，经营者应当在变更之日起三十日内向原备案机关变更备案。停车设施终止营业的，应当告知备案机关，并及时向社会公布。

[第 22 条 · 第一款第一句（首次备案期限） · 查看 Lean 形式化](洛阳市停车管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timelyInitialFiling (days : Nat) (withUrbanManagement : Bool) : Prop :=
  days ≤ 15 ∧ withUrbanManagement = true

theorem late_initial_filing (days : Nat) (withUrbanManagement : Bool) (late : 15 < days) :
    ¬ timelyInitialFiling days withUrbanManagement := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyInitialFiling 15 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 16 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 15 false := by unfold timelyInitialFiling; decide
```

</details>

### [洛阳市关林保护条例](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a)

索引公布日 2024-06-21，施行日 2024-09-01。

> 第九条　在关林保护范围内，不得进行与文物保护、展示无关的建设工程或者爆破、钻探、挖掘等影响建筑物、构筑物安全的作业。因特殊情况需要在关林保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，必须保证文物保护单位的安全，并依法办理相关手续后方可实施。

[第 9 条 · 建设工程的一般禁止和特殊情形条件 · 查看 Lean 形式化](洛阳市关林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程的一般禁止和特殊情形条件。范围内与保护和展示均无关的工程适用一般禁止。因特殊情况需要在范围内进行建设工程时，必须确保文物保护单位安全并先依法办妥手续 -/
def triggersConstructionBan (inside protects displays : Bool) : Bool :=
  inside && !(protects || displays)

theorem relatedConstruction_excluded (inside protects displays : Bool)
    (related : protects = true ∨ displays = true) :
    triggersConstructionBan inside protects displays = false := by
  rcases related with h | h
  · simp [triggersConstructionBan, h]
  · simp [triggersConstructionBan, h]

example : triggersConstructionBan true false false = true := by decide
example : triggersConstructionBan true true false = false := by decide
example : triggersConstructionBan false false false = false := by decide

def meetsSpecialConstructionConditions
    (specialNeed heritageSafety lawfulProceduresCompleted : Bool) : Bool :=
  specialNeed && heritageSafety && lawfulProceduresCompleted

theorem specialConstruction_requiresCompletedProcedures (specialNeed heritageSafety completed : Bool)
    (meetsConditions : meetsSpecialConstructionConditions specialNeed heritageSafety completed = true) :
    completed = true := by
  cases completed <;> simp_all [meetsSpecialConstructionConditions]

example : meetsSpecialConstructionConditions true true true = true := by decide
example : meetsSpecialConstructionConditions true true false = false := by decide
```

</details>

### [洛阳市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad)

索引公布日 2022-11-08，施行日 2023-01-01。

> 第十条　本市实行犬只强制免疫制度。养犬人应当按照规定定期到农业农村部门批准的机构进行犬只狂犬病免疫等防疫工作，取得免疫证。

[第 10 条 · 免疫证取得义务 · 查看 Lean 形式化](洛阳市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫证取得义务。将已取得免疫证作为养犬人满足证件要求的条件 -/
def meetsCertificateRequirement (isKeeper hasCertificate : Bool) : Bool :=
  !isKeeper || hasCertificate

theorem keeperNeedsCertificate (hasCertificate : Bool) :
    meetsCertificateRequirement true hasCertificate = true ↔ hasCertificate = true := by
  simp [meetsCertificateRequirement]

example : meetsCertificateRequirement true true = true := by decide
example : meetsCertificateRequirement true false = false := by decide
```

</details>

### [洛阳市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd)

索引公布日 2020-12-22，施行日 2021-03-01。

> 第十五条　未被确定为历史文化街区，符合下列条件的区域，可以申报传统风貌区：
> （一）彰显传统风貌特征的建筑集中成片，或者传统街巷保存较为完整；
> （二）空间格局、景观形态、建筑样式等较完整地体现地方某一历史时期地域文化特点。

[第 15 条 · 传统风貌区申报资格 · 查看 Lean 形式化](洛阳市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌区申报资格。尚非历史文化街区且建筑集中成片或传统街巷保存较完整，同时应体现地方历史时期地域文化特点 -/
def traditionalAreaApplicationAllowed
    (historicDistrict clusteredBuildings intactLanes reflectsRegionalHistory : Bool) : Prop :=
  historicDistrict = false ∧ (clusteredBuildings = true ∨ intactLanes = true) ∧
    reflectsRegionalHistory = true

theorem intactLanesSupportApplication (clusteredBuildings : Bool) :
    traditionalAreaApplicationAllowed false clusteredBuildings true true := by
  simp [traditionalAreaApplicationAllowed]

example : traditionalAreaApplicationAllowed false false true true := by unfold traditionalAreaApplicationAllowed; decide
example : ¬ traditionalAreaApplicationAllowed false false true false := by unfold traditionalAreaApplicationAllowed; decide
```

</details>

> 第十九条　编制保护规划应当经专家论证，并向社会公示，征求社会公众意见，必要时可以举行听证，公示时间不得少于三十日。
> 保护规划编制部门应当在报送审批的材料中附具专家和公众意见采纳情况及理由；经听证的，还应当附具听证笔录。

[第 19 条 · 保护规划公示和报审材料 · 查看 Lean 形式化](洛阳市历史文化名城保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护规划公示和报审材料。编制须经专家论证、公示至少三十日并征求公众意见，报审材料附具意见采纳情况及理由，经听证还须附笔录 -/
def protectionPlanRequirementsMet (publicDays : Nat)
    (expertReview publicInput soughtOpinionResponse hearingHeld transcriptAttached : Bool) : Prop :=
  30 ≤ publicDays ∧ expertReview = true ∧ publicInput = true ∧ soughtOpinionResponse = true ∧
    (hearingHeld = true → transcriptAttached = true)

theorem hearingRequiresTranscript (publicDays : Nat)
    (expertReview publicInput soughtOpinionResponse transcriptAttached : Bool)
    (compliant : protectionPlanRequirementsMet publicDays expertReview publicInput
      soughtOpinionResponse true transcriptAttached) : transcriptAttached = true :=
  compliant.2.2.2.2 rfl

example : protectionPlanRequirementsMet 30 true true true true true := by
  simp [protectionPlanRequirementsMet]
example : ¬ protectionPlanRequirementsMet 30 true true true true false := by
  simp [protectionPlanRequirementsMet]
```

</details>

### [洛阳市县乡公路养护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64)

国家库快照版本 4028abcc612777930161283ee98e7e64。

> 第十九条　县道、乡道、专用公路应完善公路交通安全设施；按规定设置警告、禁令、指示、指路等公路标志；定期保养，及时修理和更换受损部分。

[第 19 条 · 县乡专用公路养护职责 · 查看 Lean 形式化](洛阳市县乡公路养护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县乡专用公路养护职责。县道、乡道、专用公路定期养护并及时修理更换受损部分 -/
def roadFacilityMaintenance (countyRoad townshipRoad dedicatedRoad regularMaintenance damagedPart timelyRepairOrReplacement : Bool) : Bool :=
  (countyRoad || townshipRoad || dedicatedRoad) && regularMaintenance && (!damagedPart || timelyRepairOrReplacement)

theorem roadFacilityMaintenanceBoundary :
    roadFacilityMaintenance true true true true true true = true ∧ roadFacilityMaintenance true true true true true false = false := by decide

example : roadFacilityMaintenance true true true true true true = true := by decide
example : roadFacilityMaintenance true true true true true false = false := by decide
```

</details>

### [洛阳市城市中小学校幼儿园规划建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20)

国家库快照版本 4028abcc612777930161285ce6971c20。

> 第八条　编制中小学校、幼儿园布局专项规划时，中小学校、幼儿园建设数量及规模，应当符合下列标准：
> （一）每二万人口区域内预留一所三十六个班规模的中学建设用地；
> （二）每一万人口区域内预留一所二十四个班规模的小学建设用地；
> （三）每五千人口区域内预留一所六个班规模的幼儿园建设用地。

[第 8 条 · 三类固定人口区域的预留建设用地 · 查看 Lean 形式化](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类固定人口区域的预留建设用地。二万人区域预留三十六班中学用地，一万人区域预留二十四班小学用地，五千人区域预留六班幼儿园用地 -/
inductive PlanningType where
  | middleSchool | primarySchool | kindergarten
  deriving DecidableEq

def reservationStandard : PlanningType → Nat × Nat
  | .middleSchool => (20000, 36)
  | .primarySchool => (10000, 24)
  | .kindergarten => (5000, 6)

def matchesStandard (kind : PlanningType) (population classes : Nat) : Prop :=
  reservationStandard kind = (population, classes)

theorem primarySchoolReservationStandard (classes : Nat) :
    matchesStandard .primarySchool 10000 classes ↔ classes = 24 := by
  simp [matchesStandard, reservationStandard, eq_comm]

example : matchesStandard .kindergarten 5000 6 := by unfold matchesStandard; decide
example : ¬ matchesStandard .middleSchool 20000 24 := by unfold matchesStandard; decide
```

</details>

> 第十条　中小学校、幼儿园布局专项规划，由本级人民政府提请同级人民代表大会常务委员会批准后实施。
> 中小学校、幼儿园布局专项规划经批准后，应当向社会公布。
> 经批准的中小学校、幼儿园布局专项规划，不得擅自修改。确需修改的，应当报原审批机关批准。

[第 10 条 · 布局专项规划的实施、公布与修订 · 查看 Lean 形式化](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 布局专项规划的实施、公布与修订。本级政府提请同级人大常委会批准后实施，批准后向社会公布，确需修订的须经原机关批准 -/
def revisionPermitted (revisionNecessary originalAuthorityApproval : Bool) : Prop :=
  revisionNecessary = true ∧ originalAuthorityApproval = true

theorem necessaryRevisionRequiresOriginalApproval (originalAuthorityApproval : Bool) :
    revisionPermitted true originalAuthorityApproval ↔ originalAuthorityApproval = true := by
  simp [revisionPermitted]

example : revisionPermitted true true := by unfold revisionPermitted; decide
example : ¬ revisionPermitted true false := by unfold revisionPermitted; decide
```

</details>

> 第十九条　因城市建设，确需临时开挖、截断中小学校、幼儿园外部通行道路的，建设单位应当在开工七日前书面通知中小学校、幼儿园，并采取相应的安全措施。

[第 19 条 · 临时开挖或截断校外通行道路的书面通知 · 查看 Lean 形式化](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时开挖或截断校外通行道路的书面通知。因城市建设确需临时开挖或截断通行道路的，建设单位应至少提前七日书面通知学校或幼儿园 -/
def roadNoticeCompliant (daysBeforeWork : Nat) (noticeInWriting : Bool) : Prop :=
  7 ≤ daysBeforeWork ∧ noticeInWriting = true

theorem roadNoticeRequiresSevenDays (daysBeforeWork : Nat) (noticeInWriting : Bool)
    (compliant : roadNoticeCompliant daysBeforeWork noticeInWriting) : 7 ≤ daysBeforeWork :=
  compliant.1

example : roadNoticeCompliant 7 true := by unfold roadNoticeCompliant; decide
example : ¬ roadNoticeCompliant 6 true := by unfold roadNoticeCompliant; decide
```

</details>

### [洛阳市城市河渠管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第一条　为了加强城市河渠的建设、保护和管理，保障城市防洪安全，改善城市河渠环境，发挥城市河渠的综合功能和效益，促进城市生态文明建设，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国防洪法》和《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](洛阳市城市河渠管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。城市河渠管理兼顾防洪安全和河渠环境改善 -/
def riverManagementPurpose (floodSafety environmentImprovement : Bool) : Bool :=
  floodSafety && environmentImprovement

theorem riverManagementPurposeRequiresFloodSafety (floodSafety environmentImprovement : Bool)
    (h : riverManagementPurpose floodSafety environmentImprovement = true) : floodSafety = true :=
  (Bool.and_eq_true_iff.mp h).1

example : riverManagementPurpose true true = true := rfl
example : riverManagementPurpose false true = false := rfl
```

</details>

> 第六条　市水行政主管部门负责制定城市河渠建设、治理、养护、保护管理标准和规程，建立城市河渠保护监督管理体系，对工程设施的运行情况进行监督检查，完善监测预警管理制度，组织对城市河渠水量进行观测，加强执法队伍建设，规范执法行为，履行城市河渠保护管理的执法职责。

[第 6 条 · 市水行政主管部门职责 · 查看 Lean 形式化](洛阳市城市河渠管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市水行政主管部门职责。市水行政主管部门制定河渠保护管理标准并监督检查工程设施运行 -/
def waterDepartmentOversight (setsProtectionStandards inspectsFacilityOperation : Bool) : Bool :=
  setsProtectionStandards && inspectsFacilityOperation

theorem waterDepartmentOversightRequiresSetsProtectionStandards (setsProtectionStandards inspectsFacilityOperation : Bool)
    (h : waterDepartmentOversight setsProtectionStandards inspectsFacilityOperation = true) : setsProtectionStandards = true :=
  (Bool.and_eq_true_iff.mp h).1

example : waterDepartmentOversight true true = true := rfl
example : waterDepartmentOversight false true = false := rfl
```

</details>

> 第二十八条　在城市河渠管理范围以外，市人民政府可以根据城市河渠保护的需要，划定必要的保护范围。
> 在城市河渠保护范围内，未经有关行政主管部门同意，不得进行采石、取土、挖坑、打井、建房、钻探、爆破等活动。

[第 28 条 · 首款保护范围划定 · 查看 Lean 形式化](洛阳市城市河渠管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款保护范围划定。市人民政府可以根据河渠保护需要在管理范围外划定必要的保护范围 -/
def outsideProtectionDesignation (outsideManagementArea neededForProtection : Bool) : Bool :=
  outsideManagementArea && neededForProtection

theorem outsideProtectionDesignationRequiresOutsideManagementArea (outsideManagementArea neededForProtection : Bool)
    (h : outsideProtectionDesignation outsideManagementArea neededForProtection = true) : outsideManagementArea = true :=
  (Bool.and_eq_true_iff.mp h).1

example : outsideProtectionDesignation true true = true := rfl
example : outsideProtectionDesignation false true = false := rfl
```

</details>

> 第三十四条　管委会按照管理权限和职能，参照本条例规定，履行城市河渠的保护管理职责。

[第 34 条 · 管委会履职 · 查看 Lean 形式化](洛阳市城市河渠管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会履职。管委会在其管理权限和职能内参照条例履行保护管理职责 -/
def committeeRiverDuties (withinAuthority withinFunctions : Bool) : Bool :=
  withinAuthority && withinFunctions

theorem committeeRiverDutiesRequiresWithinAuthority (withinAuthority withinFunctions : Bool)
    (h : committeeRiverDuties withinAuthority withinFunctions = true) : withinAuthority = true :=
  (Bool.and_eq_true_iff.mp h).1

example : committeeRiverDuties true true = true := rfl
example : committeeRiverDuties false true = false := rfl
```

</details>

### [洛阳市城市绿线管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0)

索引公布日 2018-04-16，施行日 2018-06-01。

> 第四条　下列区域应当划定城市绿线：
> （一）公园绿地、防护绿地、生产绿地、附属绿地；
> （二）洛河、瀍河、涧河、伊河等生态廊道；
> （三）邙山、周山、万安山等区域；
> （四）郑西高铁、陇海铁路、焦柳铁路、310国道、二广高速、西南环高速等交通干道两侧的防护隔离区域；
> （五）龙门风景名胜区、大遗址保护区、水源保护区等区域；
> （六）其他对城市生态环境质量、居民休闲生活有直接影响的区域。

[第 4 条 · 应当划定城市绿线的区域 · 查看 Lean 形式化](洛阳市城市绿线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应当划定城市绿线的区域。前五项依条文列举的区域类型处理，第六项按对城市生态环境质量及居民休闲生活的直接影响处理。 -/
inductive GreenLineArea where
  | parkGreenSpace | protectionGreenSpace | productionGreenSpace | attachedGreenSpace
  | ecologicalCorridor | specifiedMountainArea | arterialTrafficBuffer | specifiedProtectedArea
  | other (directEffectOnEcology directEffectOnRecreation : Bool)
def requiresGreenLine : GreenLineArea → Bool
  | .parkGreenSpace | .protectionGreenSpace | .productionGreenSpace | .attachedGreenSpace
  | .ecologicalCorridor | .specifiedMountainArea | .arterialTrafficBuffer
  | .specifiedProtectedArea => true
  | .other ecology recreation => ecology && recreation
theorem attachedGreenSpaceRequiresGreenLine :
    requiresGreenLine .attachedGreenSpace = true := by decide
example : requiresGreenLine (.other true true) = true := by decide
example : requiresGreenLine (.other true false) = false := by decide
```

</details>

### [洛阳市夏玉米制种管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee)

国家库快照版本 4028abcc612777930161284b17f709ee。

> 第五条　市、县（市、区）人民政府对符合下列条件之一的，给予表彰和奖励：\
> （一）年制种面积达一万亩以上的；\
> （二）选育的新品种通过审定的；\
> （三）新品种前三年内任何一年制种面积达三千亩以上的。

[第 5 条 · 表彰和奖励条件 · 查看 Lean 形式化](洛阳市夏玉米制种管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰和奖励条件。年制种面积达到一万亩、新品种通过审定，或新品种前三年任一年制种面积达到三千亩，三项符合其一即可。 -/
def awardEligible (annualArea : Nat) (approved : Bool)
    (firstYear secondYear thirdYear : Nat) : Prop :=
  10000 ≤ annualArea ∨ approved = true ∨
    3000 ≤ firstYear ∨ 3000 ≤ secondYear ∨ 3000 ≤ thirdYear

theorem award_iff_total_area_when_other_criteria_fail
    (annualArea firstYear secondYear thirdYear : Nat)
    (h₁ : firstYear < 3000) (h₂ : secondYear < 3000)
    (h₃ : thirdYear < 3000) :
    awardEligible annualArea false firstYear secondYear thirdYear ↔
      10000 ≤ annualArea := by
  simp [awardEligible, Nat.not_le_of_gt h₁, Nat.not_le_of_gt h₂, Nat.not_le_of_gt h₃]

example : awardEligible 9999 false 2999 3000 2999 := by
  unfold awardEligible
  decide
example : ¬ awardEligible 9999 false 2999 2999 2999 := by
  unfold awardEligible
  decide
```

</details>

> 第七条　夏玉米制种应按照育种者种子、原原种、原种、杂交种的四级程序生产种子。

[第 7 条 · 第七条四级名称与次序 · 查看 Lean 形式化](洛阳市夏玉米制种管理条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条四级名称与次序。仅比对档案所列的四个级别名称、数量及先后。实际种子分类与生产事实须另核。 -/
def gradeSchedule : List String := ["育种者种子", "原原种", "原种", "杂交种"]

def matchesSchedule (record : List String) : Bool :=
  decide (record = gradeSchedule)

theorem fourNamedGrades (record : List String) (h : matchesSchedule record = true) :
    record.length = 4 := by
  have eq : record = gradeSchedule := of_decide_eq_true h
  rw [eq]
  rfl

example : matchesSchedule ["育种者种子", "原原种", "原种", "杂交种"] = true := by decide
example : matchesSchedule ["育种者种子", "原种", "原原种", "杂交种"] = false := by decide
example : matchesSchedule ["育种者种子", "原种", "杂交种"] = false := by decide
```

</details>

> 第八条　育种者应对自交系进行防杂保纯，保证自交系纯度达到国家规定质量标准。

[第 8 条 · 质量义务 · 查看 Lean 形式化](洛阳市夏玉米制种管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质量义务。育种者须保障自交系纯度达到国家质量标准。 -/
def breederQualityDuty8 (breeder certifiedInbredLine meetsNationalPurityStandard : Bool) : Bool := breeder && certifiedInbredLine && meetsNationalPurityStandard
theorem breederQualityDuty8Positive : breederQualityDuty8 true true true = true := rfl
example : breederQualityDuty8 true true true = true := rfl
example : breederQualityDuty8 true true false = false := rfl
```

</details>

> 第九条　使用取得新品种权的自交系用于制种的，应征得新品种权所有人的同意。

[第 9 条 · 全文 · 查看 Lean 形式化](洛阳市夏玉米制种管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。使用获新品种权自交系制种须获权利人同意。 -/
def plantVarietyRights9 (inbredLineUsedForSeed varietyRightGranted holderConsent : Bool) : Bool := inbredLineUsedForSeed && varietyRightGranted && holderConsent
theorem plantVarietyRights9Positive : plantVarietyRights9 true true true = true := rfl
example : plantVarietyRights9 true true true = true := rfl
example : plantVarietyRights9 true true false = false := rfl
```

</details>

> 第十二条　在种子生产隔离区内不得种植其它品种的玉米。\
> 因限制农户或经济组织在种子生产隔离区内种植其他品种的玉米而给其造成损失的，种子生产者应当予以补偿。

[第 12 条 · 隔离区限制种植造成损失的补偿 · 查看 Lean 形式化](洛阳市夏玉米制种管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隔离区限制种植造成损失的补偿。对农户或经济组织在种子生产隔离区内种植其他品种玉米的限制，如因此造成损失，种子生产者负补偿义务。 -/
def compensationRequired
    (isFarmerOrEconomicOrganization restrictsOtherCornInIsolationZone
      lossCausedByRestriction : Bool) : Prop :=
  isFarmerOrEconomicOrganization = true ∧
    restrictsOtherCornInIsolationZone = true ∧ lossCausedByRestriction = true

theorem no_compensation_without_caused_loss (eligible restricted : Bool) :
    ¬ compensationRequired eligible restricted false := by
  simp [compensationRequired]

example : compensationRequired true true true := by
  unfold compensationRequired
  decide
example : ¬ compensationRequired true false true := by
  unfold compensationRequired
  decide
```

</details>

> 第十四条　种子生产基地应具备下列条件：\
> （一）符合国家《农作物种子生产技术操作规程（一）》中规定的玉米制种安全隔离条件；\
> （二）制种田集中连片，有相应的排灌条件；\
> （三）每一百亩配备一名生产技术员。

[第 14 条 · 场地和人员合规 · 查看 Lean 形式化](洛阳市夏玉米制种管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场地和人员合规。基地应满足国家隔离条件、田块连片排灌，并每百亩配一名技术员。 -/
def seedBaseCompliance14 (nationalIsolation contiguous irrigationDrainage : Bool)
    (areaMu staff : Nat) : Bool :=
  nationalIsolation && contiguous && irrigationDrainage && decide (areaMu ≤ 100 * staff)
theorem seedBaseStaffing14 : seedBaseCompliance14 true true true 200 2 = true := by decide
example : seedBaseCompliance14 true true true 100 1 = true := by decide
example : seedBaseCompliance14 true true true 101 1 = false := by decide
```

</details>

### [洛阳市政府投资项目管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee)

索引公布日 2013-09-25。

> 第三条　政府投资项目采用直接投资、资本金注入、投资补助和贷款贴息等投资方式。

[第 3 条 · 政府投资方式 · 查看 Lean 形式化](洛阳市政府投资项目管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资方式。直接投资、资本金注入、投资补助和贷款贴息属于条文明确列举的投资方式。 -/
inductive ProjectFunding where
  | directInvestment | capitalInjection | investmentGrant | loanInterestSubsidy | other

def fundingExpresslyListed : ProjectFunding → Bool
  | .directInvestment | .capitalInjection | .investmentGrant | .loanInterestSubsidy => true
  | .other => false

theorem loanInterestSubsidyIsListed :
    fundingExpresslyListed .loanInterestSubsidy = true := by decide

example : fundingExpresslyListed .capitalInjection = true := by decide
example : fundingExpresslyListed .other = false := by decide
```

</details>

### [洛阳市旅游条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0)

国家库快照版本 4028abcc612777930161284bcdaa0aa0。

> 第一条　为了保障旅游者和旅游经营者的合法权益，规范旅游市场秩序，有效保护、合理开发和综合利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》以及有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](洛阳市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。立法保护旅游者和旅游经营者合法权益并规范旅游市场秩序 -/
def tourismPurpose (protectsTourismRights regulatesMarket : Bool) : Bool :=
  protectsTourismRights && regulatesMarket

theorem tourismPurposeRequiresProtectsTourismRights (protectsTourismRights regulatesMarket : Bool)
    (h : tourismPurpose protectsTourismRights regulatesMarket = true) : protectsTourismRights = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismPurpose true true = true := rfl
example : tourismPurpose false true = false := rfl
```

</details>

> 第二条　本市行政区域内的旅游活动以及旅游开发、经营、管理、服务等活动，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](洛阳市旅游条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市行政区域内的旅游及相关活动适用本条例 -/
def tourismScope (withinCity tourismOrRelatedActivity : Bool) : Bool :=
  withinCity && tourismOrRelatedActivity

theorem tourismScopeRequiresWithinCity (withinCity tourismOrRelatedActivity : Bool)
    (h : tourismScope withinCity tourismOrRelatedActivity = true) : withinCity = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismScope true true = true := rfl
example : tourismScope false true = false := rfl
```

</details>

> 第三条　市、县（市、区）人民政府应当加强对旅游工作的组织和领导，把旅游业发展纳入国民经济和社会发展规划，建立健全旅游综合协调机制，组织制定和实施促进旅游业持续健康发展的政策措施，统筹解决旅游业发展的重大问题，推动旅游业与相关产业的协调、融合发展。

[第 3 条 · 政府组织协调 · 查看 Lean 形式化](洛阳市旅游条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府组织协调。市或县级政府应将旅游纳入发展规划并建立健全综合协调机制 -/
def tourismGovernmentPlanning (includesTourismInDevelopmentPlan maintainsCoordinationMechanism : Bool) : Bool :=
  includesTourismInDevelopmentPlan && maintainsCoordinationMechanism

theorem tourismGovernmentPlanningRequiresIncludesTourismInDevelopmentPlan (includesTourismInDevelopmentPlan maintainsCoordinationMechanism : Bool)
    (h : tourismGovernmentPlanning includesTourismInDevelopmentPlan maintainsCoordinationMechanism = true) : includesTourismInDevelopmentPlan = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismGovernmentPlanning true true = true := rfl
example : tourismGovernmentPlanning false true = false := rfl
```

</details>

> 第五条　市、县（市、区）人民政府应当按照本行政区域国民经济和社会发展规划的要求，组织编制旅游发展规划，对本行政区域的旅游资源保护、旅游基础设施和公共服务设施建设、旅游市场开发、旅游形象推广等进行统筹安排。重点旅游资源开发利用应当编制专项规划，对特定区域内的旅游资源保护以及旅游项目、设施、服务功能配套提出具体要求。

[第 5 条 · 重点旅游资源专项规划 · 查看 Lean 形式化](洛阳市旅游条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点旅游资源专项规划。重点资源开发利用应编制专项规划，提出区域内保护及配套要求 -/
def priorityResourcePlan (hasSpecialPlan specifiesProtectionAndSupport : Bool) : Bool :=
  hasSpecialPlan && specifiesProtectionAndSupport

theorem priorityResourcePlanRequiresHasSpecialPlan (hasSpecialPlan specifiesProtectionAndSupport : Bool)
    (h : priorityResourcePlan hasSpecialPlan specifiesProtectionAndSupport = true) : hasSpecialPlan = true :=
  (Bool.and_eq_true_iff.mp h).1

example : priorityResourcePlan true true = true := rfl
example : priorityResourcePlan false true = false := rfl
```

</details>

> 第七条　市、县（市、区）人民政府应当将乡村旅游纳入新农村建设的整体布局，完善乡村旅游服务体系。
> 旅游主管部门应当逐步引导乡村旅游转型升级，开展乡村旅游标准化评审工作，提升乡村旅游服务质量。

[第 7 条 · 乡村旅游 · 查看 Lean 形式化](洛阳市旅游条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村旅游。市或县级政府应将乡村旅游纳入新农村建设布局并完善服务体系 -/
def ruralTourismPlanning (integratedInRuralDevelopment improvesServiceSystem : Bool) : Bool :=
  integratedInRuralDevelopment && improvesServiceSystem

theorem ruralTourismPlanningRequiresIntegratedInRuralDevelopment (integratedInRuralDevelopment improvesServiceSystem : Bool)
    (h : ruralTourismPlanning integratedInRuralDevelopment improvesServiceSystem = true) : integratedInRuralDevelopment = true :=
  (Bool.and_eq_true_iff.mp h).1

example : ruralTourismPlanning true true = true := rfl
example : ruralTourismPlanning false true = false := rfl
```

</details>

> 第八条　市、县（市、区）人民政府应当加强旅游公共服务体系建设，完善旅游交通标识、旅游导向标识等旅游标识系统和旅游停车场、自驾车营地、旅游公厕等旅游公共服务设施。

[第 8 条 · 旅游公共服务 · 查看 Lean 形式化](洛阳市旅游条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游公共服务。市或县级政府应完善旅游标识系统和旅游公共服务设施 -/
def publicTourismFacilities (improvesSignage improvesPublicFacilities : Bool) : Bool :=
  improvesSignage && improvesPublicFacilities

theorem publicTourismFacilitiesRequiresImprovesSignage (improvesSignage improvesPublicFacilities : Bool)
    (h : publicTourismFacilities improvesSignage improvesPublicFacilities = true) : improvesSignage = true :=
  (Bool.and_eq_true_iff.mp h).1

example : publicTourismFacilities true true = true := rfl
example : publicTourismFacilities false true = false := rfl
```

</details>

> 第九条　市、县（市、区）人民政府应当在公共交通枢纽、商业中心、旅游景区、车站、机场、码头等旅游者集中场所设置公益性的旅游咨询机构或者导览设施，为旅游者提供本地及周边区域相关旅游信息。
> 市、县（市、区）人民政府应当建立旅游监测和旅游公共信息数据服务平台，在开放、共享、有效、安全的原则下，采集和发布旅游公共信息数据、产业运行监测分析数据、旅游者群体行为数据等。统计、公安、工商、交通、民航、铁路、通信等部门应当支持并与旅游主管部门实现涉旅信息共享。
> 旅游经营者和其他相关组织应当如实制作和保存完整的业务档案，按照有关规定及时向旅游主管部门报送真实、准确、完整的统计信息。

[第 9 条 · 公益咨询与导览 · 查看 Lean 形式化](洛阳市旅游条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益咨询与导览。在旅游者集中场所须设置公益性旅游咨询机构或导览设施并提供相关旅游信息 -/
def visitorInformation (publicConsultationOrGuide providesRegionalInformation : Bool) : Bool :=
  publicConsultationOrGuide && providesRegionalInformation

theorem visitorInformationRequiresPublicConsultationOrGuide (publicConsultationOrGuide providesRegionalInformation : Bool)
    (h : visitorInformation publicConsultationOrGuide providesRegionalInformation = true) : publicConsultationOrGuide = true :=
  (Bool.and_eq_true_iff.mp h).1

example : visitorInformation true true = true := rfl
example : visitorInformation false true = false := rfl
```

</details>

> 第十条　旅游资源开发利用应当符合旅游发展规划并按照规定办理有关手续；有关行政管理部门在项目审批前，应当征求同级旅游主管部门的意见。
> 对公民、法人和其他组织的生产、生活可能产生重大影响的，以及其他建设项目对旅游资源保护有重大影响的，应当听取有关利害关系人的意见；涉及公共利益的重大事项，应当向社会公告，并举行听证会，听取各方面的意见。

[第 10 条 · 规划与审批 · 查看 Lean 形式化](洛阳市旅游条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划与审批。资源开发利用应符合旅游发展规划，项目审批前须征求同级旅游主管部门意见 -/
def developmentApproval (conformsToTourismPlan consultedPeerTourismAuthorityBeforeApproval : Bool) : Bool :=
  conformsToTourismPlan && consultedPeerTourismAuthorityBeforeApproval

theorem developmentApprovalRequiresConformsToTourismPlan (conformsToTourismPlan consultedPeerTourismAuthorityBeforeApproval : Bool)
    (h : developmentApproval conformsToTourismPlan consultedPeerTourismAuthorityBeforeApproval = true) : conformsToTourismPlan = true :=
  (Bool.and_eq_true_iff.mp h).1

example : developmentApproval true true = true := rfl
example : developmentApproval false true = false := rfl
```

</details>

> 第十三条　旅游经营者应当遵循诚实信用原则，不得编造、发布虚假旅游信息，向旅游者隐瞒真实情况，降低服务标准。

[第 13 条 · 诚信信息义务 · 查看 Lean 形式化](洛阳市旅游条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诚信信息义务。旅游经营者不得编造发布虚假旅游信息或隐瞒真实情况 -/
def tourismDisclosure (noFabricatedInformation noConcealment : Bool) : Bool :=
  noFabricatedInformation && noConcealment

theorem tourismDisclosureRequiresNoFabricatedInformation (noFabricatedInformation noConcealment : Bool)
    (h : tourismDisclosure noFabricatedInformation noConcealment = true) : noFabricatedInformation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismDisclosure true true = true := rfl
example : tourismDisclosure false true = false := rfl
```

</details>

> 第十五条　旅行社设立的专门招徕旅游者、提供旅游咨询的服务网点应当接受旅行社的统一管理，不得自行聘用、委派导游和领队人员，不得再设立分支，不得以服务网点名义对外签订合同或者从事招徕、咨询以外的活动。

[第 15 条 · 服务网点管理 · 查看 Lean 形式化](洛阳市旅游条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务网点管理。网点接受旅行社统一管理且不得再设分支 -/
def agencyOutletManagement (managedByAgency noAdditionalBranches : Bool) : Bool :=
  managedByAgency && noAdditionalBranches

theorem agencyOutletManagementRequiresManagedByAgency (managedByAgency noAdditionalBranches : Bool)
    (h : agencyOutletManagement managedByAgency noAdditionalBranches = true) : managedByAgency = true :=
  (Bool.and_eq_true_iff.mp h).1

example : agencyOutletManagement true true = true := rfl
example : agencyOutletManagement false true = false := rfl
```

</details>

> 第十六条　旅行社应当按照国家和省有关规定缴纳旅游服务质量保证金或者提供银行担保。
> 旅游服务质量保证金实行专项管理，不得挪作他用。

[第 16 条 · 质量保证金及银行担保 · 查看 Lean 形式化](洛阳市旅游条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质量保证金及银行担保。按照国家和省有关规定缴纳旅游服务质量保证金或提供银行担保 -/
def agencyQualitySecurity (followsNationalAndProvincialRules depositOrBankGuarantee : Bool) : Bool :=
  followsNationalAndProvincialRules && depositOrBankGuarantee

theorem agencyQualitySecurityRequiresFollowsNationalAndProvincialRules (followsNationalAndProvincialRules depositOrBankGuarantee : Bool)
    (h : agencyQualitySecurity followsNationalAndProvincialRules depositOrBankGuarantee = true) : followsNationalAndProvincialRules = true :=
  (Bool.and_eq_true_iff.mp h).1

example : agencyQualitySecurity true true = true := rfl
example : agencyQualitySecurity false true = false := rfl
```

</details>

> 第十七条　旅行社组织旅游活动，应当与旅游者订立书面旅游合同。书面旅游合同的格式可以参照国务院旅游主管部门和工商行政管理部门联合推荐的示范合同文本。
> 旅行社使用自制格式合同的，应当在使用前将合同告知当地旅游主管部门和工商行政管理部门。

[第 17 条 · 书面合同 · 查看 Lean 形式化](洛阳市旅游条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面合同。旅行社组织旅游活动时须与旅游者订立书面旅游合同 -/
def organizedTravelContract (agencyOrganizesTour writtenAgreementWithTourist : Bool) : Bool :=
  agencyOrganizesTour && writtenAgreementWithTourist

theorem organizedTravelContractRequiresAgencyOrganizesTour (agencyOrganizesTour writtenAgreementWithTourist : Bool)
    (h : organizedTravelContract agencyOrganizesTour writtenAgreementWithTourist = true) : agencyOrganizesTour = true :=
  (Bool.and_eq_true_iff.mp h).1

example : organizedTravelContract true true = true := rfl
example : organizedTravelContract false true = false := rfl
```

</details>

> 第十八条　通过网络经营旅行社业务的，应当依法取得旅行社经营许可，并在其网站主页的显著位置加贴营业执照的电子链接标识，标明其旅行社经营许可证信息。
> 代理其他旅行社旅游产品的，应当核实旅游产品实际提供商的营业执照和经营许可，并在旅游产品页面的显著位置标明旅游产品实际提供商的旅行社经营许可证信息，并表明其代理旅行社身份。
> 第三方交易平台为旅行社提供交易服务的，应当核实旅行社的营业执照和经营许可，并在旅游产品页面的显著位置标明旅游产品实际提供商的旅行社经营许可证信息。

[第 18 条 · 网络经营主页公示 · 查看 Lean 形式化](洛阳市旅游条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络经营主页公示。主页显著位置加贴营业执照电子链接标识并标明旅行社经营许可证信息 -/
def onlineAgencyHomepage (prominentElectronicBusinessLicenseLink displaysTravelAgencyPermitInformation : Bool) : Bool :=
  prominentElectronicBusinessLicenseLink && displaysTravelAgencyPermitInformation

theorem onlineAgencyHomepageRequiresProminentElectronicBusinessLicenseLink (prominentElectronicBusinessLicenseLink displaysTravelAgencyPermitInformation : Bool)
    (h : onlineAgencyHomepage prominentElectronicBusinessLicenseLink displaysTravelAgencyPermitInformation = true) : prominentElectronicBusinessLicenseLink = true :=
  (Bool.and_eq_true_iff.mp h).1

example : onlineAgencyHomepage true true = true := rfl
example : onlineAgencyHomepage false true = false := rfl
```

</details>

> 第十九条　俱乐部、车友会以及其他召集旅游者的单位和个人未取得旅行社经营许可的，不得从事旅行社业务。

[第 19 条 · 无许可不得经营 · 查看 Lean 形式化](洛阳市旅游条例.lean#L214)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无许可不得经营。召集旅游者的俱乐部未取得旅行社经营许可时不得经营旅行社业务 -/
def clubAgencyProhibition (clubGathersTourists lacksTravelAgencyPermit : Bool) : Bool :=
  clubGathersTourists && lacksTravelAgencyPermit

theorem clubAgencyProhibitionRequiresClubGathersTourists (clubGathersTourists lacksTravelAgencyPermit : Bool)
    (h : clubAgencyProhibition clubGathersTourists lacksTravelAgencyPermit = true) : clubGathersTourists = true :=
  (Bool.and_eq_true_iff.mp h).1

example : clubAgencyProhibition true true = true := rfl
example : clubAgencyProhibition false true = false := rfl
```

</details>

> 第二十一条　导游人员不得有下列行为：
> （一）向旅游者兜售物品或者购买旅游者的物品；
> （二）以明示或者暗示的方式向旅游者索要小费；
> （三）欺骗、胁迫旅游者消费；
> （四）向执业旅行社以外的其他旅游经营者索要业务促销费用；
> （五）其他违反法律法规的行为。

[第 21 条 · 第二项索要小费 · 查看 Lean 形式化](洛阳市旅游条例.lean#L229)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项索要小费。导游不得以明示或暗示方式要求旅游者给付小费 -/
def guideTipProhibition (guideRequestsGratuity requestExplicitOrImplicit : Bool) : Bool :=
  guideRequestsGratuity && requestExplicitOrImplicit

theorem guideTipProhibitionRequiresGuideRequestsGratuity (guideRequestsGratuity requestExplicitOrImplicit : Bool)
    (h : guideTipProhibition guideRequestsGratuity requestExplicitOrImplicit = true) : guideRequestsGratuity = true :=
  (Bool.and_eq_true_iff.mp h).1

example : guideTipProhibition true true = true := rfl
example : guideTipProhibition false true = false := rfl
```

</details>

> 第二十二条　旅游景区开放，应当具备《中华人民共和国旅游法》规定的条件。
> 旅游景区经营者在景区开放经营前，应当听取旅游主管部门的意见。

[第 22 条 · 景区开放条件 · 查看 Lean 形式化](洛阳市旅游条例.lean#L249)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区开放条件。旅游景区开放前须具备旅游法规定的条件 -/
def scenicSiteOpening (opensScenicSite meetsTourismLawConditions : Bool) : Bool :=
  opensScenicSite && meetsTourismLawConditions

theorem scenicSiteOpeningRequiresOpensScenicSite (opensScenicSite meetsTourismLawConditions : Bool)
    (h : scenicSiteOpening opensScenicSite meetsTourismLawConditions = true) : opensScenicSite = true :=
  (Bool.and_eq_true_iff.mp h).1

example : scenicSiteOpening true true = true := rfl
example : scenicSiteOpening false true = false := rfl
```

</details>

> 第二十三条　旅游景区应当建立安全管理责任制，设置内部安全管理机构或者专门人员，落实安全措施，定期组织救援演练，提高应急救援能力。
> 旅游景区应当对危险性区域和危险性项目，设立明显的安全警示标志，并采取必要的防护措施。
> 旅游景区应当公布景区主管部门核定的景区最大承载量。旅游者人数达到或者接近核定最大承载量的百分之八十时，应当提前公告并同时向当地人民政府报告，景区和当地人民政府应当及时进行疏导，采取分时段进入或者限制进入等措施。

[第 23 条 · 景区责任安排 · 查看 Lean 形式化](洛阳市旅游条例.lean#L265)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区责任安排。景区建立安全管理责任制并设置内部管理机构或专门人员 -/
def scenicSiteResponsibleStaff (hasResponsibilitySystem hasInternalUnitOrDedicatedStaff : Bool) : Bool :=
  hasResponsibilitySystem && hasInternalUnitOrDedicatedStaff

theorem scenicSiteResponsibleStaffRequiresHasResponsibilitySystem (hasResponsibilitySystem hasInternalUnitOrDedicatedStaff : Bool)
    (h : scenicSiteResponsibleStaff hasResponsibilitySystem hasInternalUnitOrDedicatedStaff = true) : hasResponsibilitySystem = true :=
  (Bool.and_eq_true_iff.mp h).1

example : scenicSiteResponsibleStaff true true = true := rfl
example : scenicSiteResponsibleStaff false true = false := rfl
```

</details>

> 第二十五条　旅游景区应当按照国家或者行业标准，统一规划，合理设置停车、环卫、通讯、医疗和紧急救援等必要的配套服务设施。
> 旅游景区应当设置符合国家标准的游览引导标识系统，并在明显位置公示旅游咨询、投诉和救助电话。

[第 25 条 · 配套设施规划 · 查看 Lean 形式化](洛阳市旅游条例.lean#L282)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套设施规划。旅游景区按照国家或行业标准统一规划并合理设置必要的配套设施 -/
def scenicSiteFacilityPlanning (followsStateOrIndustryStandards plannedSupportingFacilities : Bool) : Bool :=
  followsStateOrIndustryStandards && plannedSupportingFacilities

theorem scenicSiteFacilityPlanningRequiresFollowsStateOrIndustryStandards (followsStateOrIndustryStandards plannedSupportingFacilities : Bool)
    (h : scenicSiteFacilityPlanning followsStateOrIndustryStandards plannedSupportingFacilities = true) : followsStateOrIndustryStandards = true :=
  (Bool.and_eq_true_iff.mp h).1

example : scenicSiteFacilityPlanning true true = true := rfl
example : scenicSiteFacilityPlanning false true = false := rfl
```

</details>

> 第二十六条　国有旅游景区根据情况，每年应当安排一定的时间对公众免费开放。
> 国有旅游景区应当加入洛阳旅游年票系统，并按照服务标准为游客提供优质服务。
> 鼓励非国有旅游景区每年安排一定的时间对公众免费开放，加入洛阳旅游年票系统。
> 旅游主管部门应当加强对旅游年票系统的监督和管理。

[第 26 条 · 国有景区免费开放 · 查看 Lean 形式化](洛阳市旅游条例.lean#L298)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有景区免费开放。国有旅游景区每年根据情况安排一定时间免费向公众开放 -/
def annualFreeAccess (stateOwnedScenicSite providesAnnualFreePublicAccess : Bool) : Bool :=
  stateOwnedScenicSite && providesAnnualFreePublicAccess

theorem annualFreeAccessRequiresStateOwnedScenicSite (stateOwnedScenicSite providesAnnualFreePublicAccess : Bool)
    (h : annualFreeAccess stateOwnedScenicSite providesAnnualFreePublicAccess = true) : stateOwnedScenicSite = true :=
  (Bool.and_eq_true_iff.mp h).1

example : annualFreeAccess true true = true := rfl
example : annualFreeAccess false true = false := rfl
```

</details>

> 第二十七条　旅游景区应当加强对讲解人员的培训，为旅游者提供优质服务。国家A级旅游景区还应当利用现代信息技术，为游客提供自助讲解服务。
> 旅游景区不得阻碍随团导游的讲解。
> 国家和省对博物馆、纪念馆、陈列馆讲解人员管理另有规定的，从其规定。

[第 27 条 · 国家A级景区讲解服务 · 查看 Lean 形式化](洛阳市旅游条例.lean#L316)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家A级景区讲解服务。国家A级景区提供使用现代信息技术的自助讲解服务 -/
def ratedSiteGuideService (nationalARatedSite techEnabledSelfGuidedService : Bool) : Bool :=
  nationalARatedSite && techEnabledSelfGuidedService

theorem ratedSiteGuideServiceRequiresNationalARatedSite (nationalARatedSite techEnabledSelfGuidedService : Bool)
    (h : ratedSiteGuideService nationalARatedSite techEnabledSelfGuidedService = true) : nationalARatedSite = true :=
  (Bool.and_eq_true_iff.mp h).1

example : ratedSiteGuideService true true = true := rfl
example : ratedSiteGuideService false true = false := rfl
```

</details>

> 第二十九条　从事旅游客车（船）经营的企业，应当具有旅游客运资质，并依法取得相关证照。
> 旅游客车（船）应当符合国家有关服务质量标准。

[第 29 条 · 旅游客运经营条件 · 查看 Lean 形式化](洛阳市旅游条例.lean#L333)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游客运经营条件。企业须有旅游客运资质且依法取得相关证照 -/
def touristTransportCredentials (qualifiedForTouristTransport hasRequiredLicenses : Bool) : Bool :=
  qualifiedForTouristTransport && hasRequiredLicenses

theorem touristTransportCredentialsRequiresQualifiedForTouristTransport (qualifiedForTouristTransport hasRequiredLicenses : Bool)
    (h : touristTransportCredentials qualifiedForTouristTransport hasRequiredLicenses = true) : qualifiedForTouristTransport = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristTransportCredentials true true = true := rfl
example : touristTransportCredentials false true = false := rfl
```

</details>

> 第三十条　旅游客车（船）经营者应当按照与旅行社签订的书面旅游运输合同提供服务，不得擅自变更旅游运输线路、更换运输工具、搭载与旅游团队无关的人员。
> 旅游客车（船）经营者有权拒绝不符合安全运行规定的旅游行程计划。

[第 30 条 · 旅游运输履约 · 查看 Lean 形式化](洛阳市旅游条例.lean#L349)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游运输履约。按书面合同提供服务，不得擅自变更线路 -/
def touristTransportContractCompliance (followsWrittenTransportContract noUnauthorizedRouteChange : Bool) : Bool :=
  followsWrittenTransportContract && noUnauthorizedRouteChange

theorem touristTransportContractComplianceRequiresFollowsWrittenTransportContract (followsWrittenTransportContract noUnauthorizedRouteChange : Bool)
    (h : touristTransportContractCompliance followsWrittenTransportContract noUnauthorizedRouteChange = true) : followsWrittenTransportContract = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristTransportContractCompliance true true = true := rfl
example : touristTransportContractCompliance false true = false := rfl
```

</details>

> 第三十一条　旅游宾馆、饭店按照国家规定实行星级评定制度。评定范围、标准和程序按照国家和本省的有关规定执行。
> 旅游宾馆、饭店的星级标志，应当置于前厅明显的位置。

[第 31 条 · 星级评定程序 · 查看 Lean 形式化](洛阳市旅游条例.lean#L365)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 星级评定程序。旅游宾馆饭店实行国家规定的星级评定，程序依国家和本省规定执行 -/
def hotelRatingRules (stateHotelRatingSystem followsStateAndProvincialProcedure : Bool) : Bool :=
  stateHotelRatingSystem && followsStateAndProvincialProcedure

theorem hotelRatingRulesRequiresStateHotelRatingSystem (stateHotelRatingSystem followsStateAndProvincialProcedure : Bool)
    (h : hotelRatingRules stateHotelRatingSystem followsStateAndProvincialProcedure = true) : stateHotelRatingSystem = true :=
  (Bool.and_eq_true_iff.mp h).1

example : hotelRatingRules true true = true := rfl
example : hotelRatingRules false true = false := rfl
```

</details>

> 第三十二条　旅游购物场所经营者应当向旅游者提供有关商品或者服务的真实信息，明码标价，公平交易，不得进行虚假宣传，不得诱骗旅游者消费，不得强制旅游者进行交易。

[第 32 条 · 购物信息和价格 · 查看 Lean 形式化](洛阳市旅游条例.lean#L381)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 购物信息和价格。旅游购物场所经营者应提供真实信息并明码标价 -/
def touristShopTransparency (truthfulProductOrServiceInformation clearlyMarkedPrices : Bool) : Bool :=
  truthfulProductOrServiceInformation && clearlyMarkedPrices

theorem touristShopTransparencyRequiresTruthfulProductOrServiceInformation (truthfulProductOrServiceInformation clearlyMarkedPrices : Bool)
    (h : touristShopTransparency truthfulProductOrServiceInformation clearlyMarkedPrices = true) : truthfulProductOrServiceInformation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristShopTransparency true true = true := rfl
example : touristShopTransparency false true = false := rfl
```

</details>

> 第三十三条　旅游营业性演出和旅游娱乐活动应当遵守法律、法规，尊重民族风俗习惯，禁止宣扬封建迷信，禁止从事淫秽、赌博等违法活动，不得在活动中诱骗、强迫旅游者消费。

[第 33 条 · 旅游营业性演出 · 查看 Lean 形式化](洛阳市旅游条例.lean#L396)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游营业性演出。旅游营业性演出应守法并尊重民族风俗习惯 -/
def commercialShowConduct (compliesWithLaws respectsEthnicCustoms : Bool) : Bool :=
  compliesWithLaws && respectsEthnicCustoms

theorem commercialShowConductRequiresCompliesWithLaws (compliesWithLaws respectsEthnicCustoms : Bool)
    (h : commercialShowConduct compliesWithLaws respectsEthnicCustoms = true) : compliesWithLaws = true :=
  (Bool.and_eq_true_iff.mp h).1

example : commercialShowConduct true true = true := rfl
example : commercialShowConduct false true = false := rfl
```

</details>

> 第三十四条　旅游者在旅游活动中享有下列权利：
> （一）人身、财产安全得到保障；
> （二）人格尊严、民族风俗习惯和宗教信仰受到尊重；
> （三）知悉旅游经营者及从业人员资质证件和所提供产品及服务的真实情况；
> （四）自主选择旅游经营者及服务方式、服务项目，拒绝强制交易；
> （五）按照合同约定，获得质价相符的旅游商品和旅游服务；
> （六）自主决定接受或者不接受合同约定以外的服务；
> （七）法律、法规规定或者旅游合同约定的其他权利。

[第 34 条 · 第四项自主选择 · 查看 Lean 形式化](洛阳市旅游条例.lean#L411)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项自主选择。旅游者有权自主选择经营者和服务并拒绝强制交易 -/
def touristFreedomOfChoice (freeChoiceOfOperatorAndServices canRejectForcedTransaction : Bool) : Bool :=
  freeChoiceOfOperatorAndServices && canRejectForcedTransaction

theorem touristFreedomOfChoiceRequiresFreeChoiceOfOperatorAndServices (freeChoiceOfOperatorAndServices canRejectForcedTransaction : Bool)
    (h : touristFreedomOfChoice freeChoiceOfOperatorAndServices canRejectForcedTransaction = true) : freeChoiceOfOperatorAndServices = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristFreedomOfChoice true true = true := rfl
example : touristFreedomOfChoice false true = false := rfl
```

</details>

> 第三十五条　旅游者在旅游活动中不得有下列行为：
> （一）扰乱公共汽车、电车、火车、船舶、航空器或者其他公共交通工具上的秩序；
> （二）破坏公共环境卫生、公共设施；
> （三）违反旅游地社会风俗、民族生活习惯；
> （四）刻划、涂污或者以其他方式损坏旅游地文物古迹；
> （五）参与赌博、色情等活动；
> （六）严重扰乱旅游秩序的其他行为。

[第 35 条 · 第二项公共设施与环境 · 查看 Lean 形式化](洛阳市旅游条例.lean#L433)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项公共设施与环境。旅游活动中不得破坏公共环境卫生和公共设施 -/
def touristPublicPropertyConduct (preservesPublicSanitation preservesPublicFacilities : Bool) : Bool :=
  preservesPublicSanitation && preservesPublicFacilities

theorem touristPublicPropertyConductRequiresPreservesPublicSanitation (preservesPublicSanitation preservesPublicFacilities : Bool)
    (h : touristPublicPropertyConduct preservesPublicSanitation preservesPublicFacilities = true) : preservesPublicSanitation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristPublicPropertyConduct true true = true := rfl
example : touristPublicPropertyConduct false true = false := rfl
```

</details>

> 第三十六条　旅游者与旅游经营者发生纠纷或者认为其合法权益受到侵害时，可以通过下列途径解决：
> （一）双方协商；
> （二）申请旅游行业组织、消费者权益保护组织调解；
> （三）向旅游、工商行政管理、价格等有关部门投诉；
> （四）旅游合同中约定有仲裁条款或者事后达成书面仲裁协议的，提请仲裁机构仲裁；
> （五）向人民法院提起诉讼。

[第 36 条 · 第四项仲裁途径 · 查看 Lean 形式化](洛阳市旅游条例.lean#L454)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项仲裁途径。旅游纠纷或权益受侵害且存在合同仲裁条款或事后书面协议时可申请仲裁 -/
def touristArbitration (tourismDisputeOrRightsInfringement arbitrationClauseOrWrittenAgreement : Bool) : Bool :=
  tourismDisputeOrRightsInfringement && arbitrationClauseOrWrittenAgreement

theorem touristArbitrationRequiresTourismDisputeOrRightsInfringement (tourismDisputeOrRightsInfringement arbitrationClauseOrWrittenAgreement : Bool)
    (h : touristArbitration tourismDisputeOrRightsInfringement arbitrationClauseOrWrittenAgreement = true) : tourismDisputeOrRightsInfringement = true :=
  (Bool.and_eq_true_iff.mp h).1

example : touristArbitration true true = true := rfl
example : touristArbitration false true = false := rfl
```

</details>

> 第三十七条　县（市、区）人民政府应当按照属地管理原则，加强对旅游市场监督管理工作的领导。
> 县（市、区）人民政府应当指定或者设立统一的旅游投诉受理机构。

[第 37 条 · 统一投诉受理 · 查看 Lean 形式化](洛阳市旅游条例.lean#L474)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一投诉受理。县级政府应指定或设立统一旅游投诉受理机构 -/
def countyTourismComplaints (singleComplaintOffice designatedOrEstablishedByCounty : Bool) : Bool :=
  singleComplaintOffice && designatedOrEstablishedByCounty

theorem countyTourismComplaintsRequiresSingleComplaintOffice (singleComplaintOffice designatedOrEstablishedByCounty : Bool)
    (h : countyTourismComplaints singleComplaintOffice designatedOrEstablishedByCounty = true) : singleComplaintOffice = true :=
  (Bool.and_eq_true_iff.mp h).1

example : countyTourismComplaints true true = true := rfl
example : countyTourismComplaints false true = false := rfl
```

</details>

> 第三十八条　市、县（市、区）人民政府应当加强旅游行政执法队伍建设，组织旅游、民族宗教、公安、交通运输、林业、水利、文化、文物、卫生和计划生育、工商行政管理、质量技术监督、安全监管、食品药品监管、价格等有关部门，建立健全旅游联合执法机制，加强对旅游市场和旅游服务质量的监督检查，依法查处旅游违法行为。

[第 38 条 · 联合执法 · 查看 Lean 形式化](洛阳市旅游条例.lean#L490)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合执法。市或县级政府组织有关部门建立联合执法机制并加强市场和服务质量监督检查 -/
def tourismJointEnforcement (createsJointEnforcementMechanism inspectsMarketAndServiceQuality : Bool) : Bool :=
  createsJointEnforcementMechanism && inspectsMarketAndServiceQuality

theorem tourismJointEnforcementRequiresCreatesJointEnforcementMechanism (createsJointEnforcementMechanism inspectsMarketAndServiceQuality : Bool)
    (h : tourismJointEnforcement createsJointEnforcementMechanism inspectsMarketAndServiceQuality = true) : createsJointEnforcementMechanism = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismJointEnforcement true true = true := rfl
example : tourismJointEnforcement false true = false := rfl
```

</details>

> 第三十九条　旅游主管部门在旅游行政执法过程中有权询问有关单位和个人，查阅、复制相关文件和资料。有关单位和个人应当如实提供相关资料和情况，配合相关询问和调查，不得拒绝、阻碍或者隐瞒。

[第 39 条 · 执法调查配合 · 查看 Lean 形式化](洛阳市旅游条例.lean#L505)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法调查配合。有关单位和个人应如实提供资料情况并配合询问调查 -/
def tourismInquiryCooperation (providesAccurateMaterials cooperatesWithInquiry : Bool) : Bool :=
  providesAccurateMaterials && cooperatesWithInquiry

theorem tourismInquiryCooperationRequiresProvidesAccurateMaterials (providesAccurateMaterials cooperatesWithInquiry : Bool)
    (h : tourismInquiryCooperation providesAccurateMaterials cooperatesWithInquiry = true) : providesAccurateMaterials = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismInquiryCooperation true true = true := rfl
example : tourismInquiryCooperation false true = false := rfl
```

</details>

> 第四十二条　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。

[第 42 条 · 处罚规则衔接 · 查看 Lean 形式化](洛阳市旅游条例.lean#L520)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚规则衔接。违反条例且法律法规已有处罚规定时从其规定 -/
def tourismExistingPenalty (violatesLocalRegulation existingLegalPenalty : Bool) : Bool :=
  violatesLocalRegulation && existingLegalPenalty

theorem tourismExistingPenaltyRequiresViolatesLocalRegulation (violatesLocalRegulation existingLegalPenalty : Bool)
    (h : tourismExistingPenalty violatesLocalRegulation existingLegalPenalty = true) : violatesLocalRegulation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismExistingPenalty true true = true := rfl
example : tourismExistingPenalty false true = false := rfl
```

</details>

> 第四十三条　违反本条例第十三条规定，制作、发布虚假旅游信息，向旅游者隐瞒真实情况的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款。

[第 43 条 · 直接责任人员罚款 · 查看 Lean 形式化](洛阳市旅游条例.lean#L535)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员罚款。直接负责的主管人员及其他直接责任人员罚款五千至二万元 -/
def directFalseInformationFine (yuan : Nat) : Bool :=
  decide (5000 ≤ yuan ∧ yuan ≤ 20000)

theorem directFalseInformationFineBoundary : directFalseInformationFine 5000 = true := by decide

example : directFalseInformationFine 5000 = true := by decide
example : directFalseInformationFine 4999 = false := by decide
```

</details>

> 第四十四条　违反本条例第十八条第一款、第十九条规定，未经许可经营旅行社业务的，由旅游主管部门或者工商行政管理部门责令改正，没收违法所得，并处二万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上一万元以下罚款。

[第 44 条 · 有关责任人员罚款 · 查看 Lean 形式化](洛阳市旅游条例.lean#L548)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关责任人员罚款。未经许可经营旅行社业务的有关责任人员罚款二千至一万元 -/
def unlicensedAgencyPersonnelFine (yuan : Nat) : Bool :=
  decide (2000 ≤ yuan ∧ yuan ≤ 10000)

theorem unlicensedAgencyPersonnelFineBoundary : unlicensedAgencyPersonnelFine 10000 = true := by decide

example : unlicensedAgencyPersonnelFine 10000 = true := by decide
example : unlicensedAgencyPersonnelFine 10001 = false := by decide
```

</details>

> 第四十七条　本条例所称旅游资源，是指具有旅游开发利用价值，能产生经济效益、社会效益、环境效益的自然资源、人文资源和其他社会资源。
> 本条例所称旅游业，是指利用旅游资源和设施，为旅游者提供游览、度假、交通、住宿、餐饮、购物、娱乐和旅游商务会展、旅游信息等服务的综合性产业。
> 本条例所称旅游经营者，是指旅行社、导游服务公司、旅游景区、旅游度假区、旅游饭店、旅游家庭宾馆、旅游车船公司、旅游索道公司、旅游购物场所、旅游休闲娱乐场所、旅游网络公司和旅游线路经营者等从事旅游经营活动的单位和个人。

[第 47 条 · 旅游资源 · 查看 Lean 形式化](洛阳市旅游条例.lean#L561)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游资源。旅游资源应具有旅游开发利用价值并能产生文本所列效益 -/
def tourismResourceDefinition (tourismDevelopmentValue potentialEconomicSocialEnvironmentalBenefits : Bool) : Bool :=
  tourismDevelopmentValue && potentialEconomicSocialEnvironmentalBenefits

theorem tourismResourceDefinitionRequiresTourismDevelopmentValue (tourismDevelopmentValue potentialEconomicSocialEnvironmentalBenefits : Bool)
    (h : tourismResourceDefinition tourismDevelopmentValue potentialEconomicSocialEnvironmentalBenefits = true) : tourismDevelopmentValue = true :=
  (Bool.and_eq_true_iff.mp h).1

example : tourismResourceDefinition true true = true := rfl
example : tourismResourceDefinition false true = false := rfl
```

</details>

### [洛阳市村级道路管理养护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1)

索引公布日 2007-12-25。

> 第十六条　村级道路养护资金的使用应当遵守下列规定：
> （一）本条例第十五条第（一）、（二）项的资金主要用于村级道路的中修、大修工程；
> （二）本条例第十五条第（三）、（四）项的资金优先保障村级道路的日常小修保养和水毁工程的修复。

[第 16 条 · 村级道路养护资金的主要或优先用途 · 查看 Lean 形式化](洛阳市村级道路管理养护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村级道路养护资金的主要或优先用途。第十五条前两类资金主要用于中修大修，后两类资金优先小修保养和水毁修复 -/
def villageRoadMaintenanceFundUse (sourceOneOrTwo majorOrMediumRepair sourceThreeOrFour routineMinorOrFloodRepair : Bool) : Bool :=
  (sourceOneOrTwo && majorOrMediumRepair) || (sourceThreeOrFour && routineMinorOrFloodRepair)

theorem villageRoadMaintenanceFundUseBoundary :
    villageRoadMaintenanceFundUse true true true true = true ∧ villageRoadMaintenanceFundUse true false true false = false := by decide

example : villageRoadMaintenanceFundUse true true true true = true := by decide
example : villageRoadMaintenanceFundUse true false true false = false := by decide
```

</details>

### [洛阳市森林公园管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d)

国家库快照版本 4028abcc6127779301612853ee1d137d。

> 第一条　为了保护和合理利用森林风景资源，规范森林公园的建设和管理行为，改善生态环境，发展森林生态旅游，促进社会经济协调发展，根据《中国人民共和国森林法》、《中华人民共和国森林法实施条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。立法旨在保护和合理利用森林风景资源并规范公园建设管理 -/
def forestParkPurpose (protectsAndUsesForestSceneryRationally regulatesParkConstructionAndManagement : Bool) : Bool :=
  protectsAndUsesForestSceneryRationally && regulatesParkConstructionAndManagement

theorem forestParkPurposeRequiresProtectsAndUsesForestSceneryRationally (protectsAndUsesForestSceneryRationally regulatesParkConstructionAndManagement : Bool)
    (h : forestParkPurpose protectsAndUsesForestSceneryRationally regulatesParkConstructionAndManagement = true) : protectsAndUsesForestSceneryRationally = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestParkPurpose true true = true := rfl
example : forestParkPurpose false true = false := rfl
```

</details>

> 第二条　本条例所称森林公园，是指依法设立的以森林资源为依托，具有一定规模和质量的森林风景资源与环境条件，可供游览、休闲和进行科学研究、文化教育、科普教育等活动的区域。
> 森林公园分为经营性森林公园和公益性森林公园。经营性森林公园是指单位或者个人在国有林场、国有苗圃以及在集体林地范围内设立的从事经营开发活动的营利性森林公园；公益性森林公园是指采用政府投资或者单位、团体、个体捐资等方式设立的非营利性森林公园。
> 按照森林公园风景资源质量、环境质量等级和旅游开发利用条件，森林公园分为国家级、省级、市级、县级。

[第 2 条 · 公益性森林公园定义 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性森林公园定义。公益性森林公园经政府投资或社会捐资等方式设立，属非营利性 -/
def publicWelfareParkDefinition (governmentFundingOrDonation nonprofit : Bool) : Bool :=
  governmentFundingOrDonation && nonprofit

theorem publicWelfareParkDefinitionRequiresGovernmentFundingOrDonation (governmentFundingOrDonation nonprofit : Bool)
    (h : publicWelfareParkDefinition governmentFundingOrDonation nonprofit = true) : governmentFundingOrDonation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : publicWelfareParkDefinition true true = true := rfl
example : publicWelfareParkDefinition false true = false := rfl
```

</details>

> 第三条　本市行政区域内森林公园的规划、建设、经营、管理，适用本条例。

[第 3 条 · 适用范围 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市行政区域内森林公园的规划建设经营管理适用条例 -/
def forestParkScope (withinCity forestParkPlanningConstructionOperationOrManagement : Bool) : Bool :=
  withinCity && forestParkPlanningConstructionOperationOrManagement

theorem forestParkScopeRequiresWithinCity (withinCity forestParkPlanningConstructionOperationOrManagement : Bool)
    (h : forestParkScope withinCity forestParkPlanningConstructionOperationOrManagement = true) : withinCity = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestParkScope true true = true := rfl
example : forestParkScope false true = false := rfl
```

</details>

> 第八条　未经批准，任何单位和个人不得设立森林公园。

[第 8 条 · 设立审批 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立审批。单位或个人不得未经批准设立森林公园 -/
def unapprovedParkProhibition (establishesForestPark lacksApproval : Bool) : Bool :=
  establishesForestPark && lacksApproval

theorem unapprovedParkProhibitionRequiresEstablishesForestPark (establishesForestPark lacksApproval : Bool)
    (h : unapprovedParkProhibition establishesForestPark lacksApproval = true) : establishesForestPark = true :=
  (Bool.and_eq_true_iff.mp h).1

example : unapprovedParkProhibition true true = true := rfl
example : unapprovedParkProhibition false true = false := rfl
```

</details>

> 第九条　森林、林木、林地的所有者或者使用者，可以申请设立森林公园。使用者申请设立森林公园的，应当征得所有者的同意。

[第 9 条 · 使用者申请 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用者申请。森林、林木、林地使用者申请设立森林公园须征得所有者同意 -/
def forestUserApplication (applicantHoldsUseRight ownerConsents : Bool) : Bool :=
  applicantHoldsUseRight && ownerConsents

theorem forestUserApplicationRequiresApplicantHoldsUseRight (applicantHoldsUseRight ownerConsents : Bool)
    (h : forestUserApplication applicantHoldsUseRight ownerConsents = true) : applicantHoldsUseRight = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestUserApplication true true = true := rfl
example : forestUserApplication false true = false := rfl
```

</details>

> 第十条　申请设立县级森林公园，应当具备下列条件：
> （一）符合本市森林公园建设发展规划；
> （二）面积不少于七十公顷，森林覆盖率百分之七十以上；
> （三）森林风景资源质量等级达到《中国森林公园风景资源质量等级评定》（GB/T18005-1999）三级以上标准；
> （四）森林、林木、林地权属清楚，界限明确；
> （五）有相应的建设资金。
> 申请设立市级森林公园，除应当具备前款第（一）（四）（五）项条件外，还应当具备面积不少于一百公顷，森林覆盖率百分之七十以上；森林风景资源质量等级达到《中国森林公园风景资源质量等级评定》（GB/T18005-1999）二级以上标准的条件。

[第 10 条 · 首款第二项面积门槛 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款第二项面积门槛。申请设立县级森林公园面积不少于七十公顷 -/
def countyParkArea (hectares : Nat) : Bool :=
  decide (70 ≤ hectares)

theorem countyParkAreaBoundary : countyParkArea 70 = true := by decide

example : countyParkArea 70 = true := by decide
example : countyParkArea 69 = false := by decide
```

</details>

> 第十一条　申请设立市、县级森林公园的，应当向所在地县（市、区）林业行政主管部门提交以下材料：
> （一）申请文件及可行性研究报告；
> （二）森林、林木和林地的权属证明材料；
> （三）森林风景资源的景观照片、光盘等影像资料；
> （四）经营管理机构职责、制度和技术、管理人员配置等情况的说明材料。

[第 11 条 · 提交机关与材料 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提交机关与材料。申请市级或县级森林公园须向所在地县级林业主管部门提交四类材料 -/
def parkApplicationSubmission (localCountyForestryAuthority completeFourDocumentCategories : Bool) : Bool :=
  localCountyForestryAuthority && completeFourDocumentCategories

theorem parkApplicationSubmissionRequiresLocalCountyForestryAuthority (localCountyForestryAuthority completeFourDocumentCategories : Bool)
    (h : parkApplicationSubmission localCountyForestryAuthority completeFourDocumentCategories = true) : localCountyForestryAuthority = true :=
  (Bool.and_eq_true_iff.mp h).1

example : parkApplicationSubmission true true = true := rfl
example : parkApplicationSubmission false true = false := rfl
```

</details>

> 第十二条　县（市、区）林业行政主管部门应当对申请人提交的材料进行审核，设立县级森林公园的，应当在二十个工作日内作出许可或者不予许可的决定；设立市级森林公园的，在十个工作日内签署初审意见，报市林业行政主管部门。市林业行政主管部门应当在二十个工作日内作出许可或者不予许可的决定。

[第 12 条 · 县级公园许可决定期限 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级公园许可决定期限。县级林业行政主管部门应在二十个工作日内作出许可或不予许可的决定 -/
def countyParkDecisionDeadline (workingDays : Nat) : Bool :=
  decide (workingDays ≤ 20)

theorem countyParkDecisionDeadlineBoundary : countyParkDecisionDeadline 20 = true := by decide

example : countyParkDecisionDeadline 20 = true := by decide
example : countyParkDecisionDeadline 21 = false := by decide
```

</details>

> 第十三条　设立市级、县级森林公园的行政许可决定书，应当明确森林公园的名称、位置、面积和四至界线，报本级人民政府和上级林业行政主管部门备案，并向社会公告。

[第 13 条 · 许可决定书及公告 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可决定书及公告。决定书明确名称、位置、面积、四至界线，并向社会公告 -/
def establishmentDecision (statesNameLocationAreaAndBoundaries publicAnnouncement : Bool) : Bool :=
  statesNameLocationAreaAndBoundaries && publicAnnouncement

theorem establishmentDecisionRequiresStatesNameLocationAreaAndBoundaries (statesNameLocationAreaAndBoundaries publicAnnouncement : Bool)
    (h : establishmentDecision statesNameLocationAreaAndBoundaries publicAnnouncement = true) : statesNameLocationAreaAndBoundaries = true :=
  (Bool.and_eq_true_iff.mp h).1

example : establishmentDecision true true = true := rfl
example : establishmentDecision false true = false := rfl
```

</details>

> 第十四条　申请设立国家级、省级森林公园的，按照国家和省林业行政主管部门规定的条件、程序执行。

[第 14 条 · 国家级和省级设立程序 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家级和省级设立程序。国家级及省级森林公园设立申请执行相应林业行政主管部门的条件和程序 -/
def higherLevelParkApplication (followsCorrespondingEligibilityRules followsCorrespondingProcedure : Bool) : Bool :=
  followsCorrespondingEligibilityRules && followsCorrespondingProcedure

theorem higherLevelParkApplicationRequiresFollowsCorrespondingEligibilityRules (followsCorrespondingEligibilityRules followsCorrespondingProcedure : Bool)
    (h : higherLevelParkApplication followsCorrespondingEligibilityRules followsCorrespondingProcedure = true) : followsCorrespondingEligibilityRules = true :=
  (Bool.and_eq_true_iff.mp h).1

example : higherLevelParkApplication true true = true := rfl
example : higherLevelParkApplication false true = false := rfl
```

</details>

> 第十五条　鼓励国内外单位和个人采取合资、合作等形式，依法参与森林公园内景区景点、旅游项目、商业网点、服务接待设施、道路等基础设施的建设和经营。

[第 15 条 · 合作参与 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合作参与。鼓励境内外单位或个人通过合资合作等方式依法参与森林公园基础设施建设和经营 -/
def cooperativeParkParticipation (jointInvestmentOrCooperation lawfulInfrastructureParticipation : Bool) : Bool :=
  jointInvestmentOrCooperation && lawfulInfrastructureParticipation

theorem cooperativeParkParticipationRequiresJointInvestmentOrCooperation (jointInvestmentOrCooperation lawfulInfrastructureParticipation : Bool)
    (h : cooperativeParkParticipation jointInvestmentOrCooperation lawfulInfrastructureParticipation = true) : jointInvestmentOrCooperation = true :=
  (Bool.and_eq_true_iff.mp h).1

example : cooperativeParkParticipation true true = true := rfl
example : cooperativeParkParticipation false true = false := rfl
```

</details>

> 第十八条　森林公园的建设应当按照总体规划进行，各项设施建设要与周围景观和自然环境相协调。
> 建设项目的定点和设计方案，应当经原批准设立森林公园的林业行政主管部门同意后，按照国家基本建设程序依法报有关行政主管部门审批。
> 森林公园内的交通、游览、娱乐等设施，必须符合国家法律、法规和有关技术标准，依法由有关部门验收合格后，方可投入使用。
> 森林公园内不得建设破坏自然景观、人文景观、地质遗迹、古树名木、古生物遗迹和妨碍游览、污染环境的设施。

[第 18 条 · 第二款项目审批 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款项目审批。定点和设计方案先经原批准设立森林公园的林业主管部门同意，再按国家基本建设程序报批 -/
def forestProjectApproval (consentFromOriginalApprovingAuthority submittedUnderNationalConstructionProcedure : Bool) : Bool :=
  consentFromOriginalApprovingAuthority && submittedUnderNationalConstructionProcedure

theorem forestProjectApprovalRequiresConsentFromOriginalApprovingAuthority (consentFromOriginalApprovingAuthority submittedUnderNationalConstructionProcedure : Bool)
    (h : forestProjectApproval consentFromOriginalApprovingAuthority submittedUnderNationalConstructionProcedure = true) : consentFromOriginalApprovingAuthority = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestProjectApproval true true = true := rfl
example : forestProjectApproval false true = false := rfl
```

</details>

> 第二十三条　公益性森林公园不得出售门票，但可以按照森林公园总体规划开展的经营开发活动，取得的收入应当于森林公园的建设和维护。
> 经营性森林公园的经营管理机构应当按照价格主管部门审批的标准，出售门票。

[第 23 条 · 经营性公园售票 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L202)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性公园售票。经营性森林公园管理机构应按价格主管部门审批标准出售门票 -/
def commercialParkTickets (commercialParkOperatorSellsTickets followsApprovedPriceStandard : Bool) : Bool :=
  commercialParkOperatorSellsTickets && followsApprovedPriceStandard

theorem commercialParkTicketsRequiresCommercialParkOperatorSellsTickets (commercialParkOperatorSellsTickets followsApprovedPriceStandard : Bool)
    (h : commercialParkTickets commercialParkOperatorSellsTickets followsApprovedPriceStandard = true) : commercialParkOperatorSellsTickets = true :=
  (Bool.and_eq_true_iff.mp h).1

example : commercialParkTickets true true = true := rfl
example : commercialParkTickets false true = false := rfl
```

</details>

> 第二十四条　在森林公园内进行科学研究、标本采集、影视拍摄的，应当制定保护措施和活动计划，并报林业行政主管部门审核同意。
> 在森林公园内进行文艺演出和从事其他大型团体活动的，应当向森林公园经营管理机构提交申请和活动计划，制定保护措施，并到有关部门办理批准手续。

[第 24 条 · 第二款大型团体活动程序 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L218)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款大型团体活动程序。大型团体活动须向经营管理机构提交申请和活动计划，并制定保护措施及办理批准手续 -/
def groupActivityApplication (submitsApplicationAndPlanToOperator hasProtectiveMeasuresAndApprovals : Bool) : Bool :=
  submitsApplicationAndPlanToOperator && hasProtectiveMeasuresAndApprovals

theorem groupActivityApplicationRequiresSubmitsApplicationAndPlanToOperator (submitsApplicationAndPlanToOperator hasProtectiveMeasuresAndApprovals : Bool)
    (h : groupActivityApplication submitsApplicationAndPlanToOperator hasProtectiveMeasuresAndApprovals = true) : submitsApplicationAndPlanToOperator = true :=
  (Bool.and_eq_true_iff.mp h).1

example : groupActivityApplication true true = true := rfl
example : groupActivityApplication false true = false := rfl
```

</details>

> 第二十五条　森林公园所在地的森林公安机关，可以根据需要依法在森林公园设置派出机构，维护森林公园内的治安秩序。

[第 25 条 · 派出机构设立权限 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L234)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 派出机构设立权限。所在地森林公安机关可以根据需要依法在森林公园设立派出机构 -/
def forestPoliceBranchDecision (localForestPoliceActs necessaryAndLawfullyEstablished : Bool) : Bool :=
  localForestPoliceActs && necessaryAndLawfullyEstablished

theorem forestPoliceBranchDecisionRequiresLocalForestPoliceActs (localForestPoliceActs necessaryAndLawfullyEstablished : Bool)
    (h : forestPoliceBranchDecision localForestPoliceActs necessaryAndLawfullyEstablished = true) : localForestPoliceActs = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestPoliceBranchDecision true true = true := rfl
example : forestPoliceBranchDecision false true = false := rfl
```

</details>

> 第二十八条　森林公园景区内禁止下列行为：
> （一）毁林开垦，擅自开矿、采石、挖沙；
> （二）毁坏或者擅自移动园内设施和游览服务警示标志；
> （三）擅自取土、放牧或者采集花木、种子、果实、药材和其他林副产品；
> （四）在林木、公共设施上涂写、刻划；
> （五）排放超标准的废水、废气和生活污水，乱倒乱扔生活垃圾、废弃物、污染物；
> （六）填堵或者擅自改变自然水系；
> （七）不按指定地点进行经营活动；
> （八）采伐、损毁森林公园内古树名木；
> （九）擅自在森林公园内采集或者猎捕、伤害国家和省保护的野生动植物。因特殊情况确需采集或者猎捕的，应当依法办理采集证或者猎捕证，并按照采集证或者猎捕证规定的种类、数量、地点和期限进行采集或者猎捕。

[第 28 条 · 第七项指定经营地点 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L249)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项指定经营地点。森林公园景区内不得在非指定地点经营 -/
def designatedTradingArea (conductsBusinessInScenicArea outsideDesignatedLocation : Bool) : Bool :=
  conductsBusinessInScenicArea && outsideDesignatedLocation

theorem designatedTradingAreaRequiresConductsBusinessInScenicArea (conductsBusinessInScenicArea outsideDesignatedLocation : Bool)
    (h : designatedTradingArea conductsBusinessInScenicArea outsideDesignatedLocation = true) : conductsBusinessInScenicArea = true :=
  (Bool.and_eq_true_iff.mp h).1

example : designatedTradingArea true true = true := rfl
example : designatedTradingArea false true = false := rfl
```

</details>

> 第二十九条　在森林公园的主要景点和核心景区，除必要的保护设施外，不得擅自建设宾馆、招待所、疗养院和其他工程设施。

[第 29 条 · 核心景区设施管理 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L273)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心景区设施管理。主要景点和核心景区未经许可不得建设宾馆等非必要保护设施 -/
def coreAreaConstructionControl (inMainAttractionOrCoreArea unauthorizedNonProtectionConstruction : Bool) : Bool :=
  inMainAttractionOrCoreArea && unauthorizedNonProtectionConstruction

theorem coreAreaConstructionControlRequiresInMainAttractionOrCoreArea (inMainAttractionOrCoreArea unauthorizedNonProtectionConstruction : Bool)
    (h : coreAreaConstructionControl inMainAttractionOrCoreArea unauthorizedNonProtectionConstruction = true) : inMainAttractionOrCoreArea = true :=
  (Bool.and_eq_true_iff.mp h).1

example : coreAreaConstructionControl true true = true := rfl
example : coreAreaConstructionControl false true = false := rfl
```

</details>

> 第三十条　森林公园经营管理机构应当组织专业人员对森林公园内有害生物进行调查和监测；发现有害生物危害严重的，应当采取应急措施，并报告当地人民政府和林业行政主管部门。

[第 30 条 · 严重危害报告程序 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L288)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重危害报告程序。发现严重危害后报告当地政府和林业行政主管部门 -/
def forestGovernmentNotification (reportedToLocalGovernment reportedToForestryAuthority : Bool) : Bool :=
  reportedToLocalGovernment && reportedToForestryAuthority

theorem forestGovernmentNotificationRequiresReportedToLocalGovernment (reportedToLocalGovernment reportedToForestryAuthority : Bool)
    (h : forestGovernmentNotification reportedToLocalGovernment reportedToForestryAuthority = true) : reportedToLocalGovernment = true :=
  (Bool.and_eq_true_iff.mp h).1

example : forestGovernmentNotification true true = true := rfl
example : forestGovernmentNotification false true = false := rfl
```

</details>

> 第三十二条　违反本条例规定，有下列行为之一的，由林业行政主管部门按照下列规定给予处罚：
> （一）违反第八条规定擅自设立森林公园的，责令限期改正，没收违法所得；逾期不改正的，可处以一万元以上三万元以下罚款；
> （二）违反第十八条规定森林公园的建设没有按照总体规划进行的，责令停止建设，恢复原状；造成森林资源等破坏的，依法赔偿损失，并处以被破坏森林资源价值一倍以上五倍以下罚款；
> （三）违反第二十八条第（二）项规定的，责令赔偿损失、恢复原状；
> （四）违反第二十八条第（三）项规定的，责令改正；情节严重的，可处以二百元以下罚款；
> （五）违反第二十八条第（四）项规定的，责令采取补救措施，可处以二百元以下罚款；
> （六）违反第二十八条第（八）项规定的，按古树名木的价值赔偿损失，并处以五万元以上十万元以下罚款；
> （七）违反第十十八条第（九）项规定的，按《中华人民共和国野生动物保护法》的有关规定处罚；
> （八）违反第二十九条规定擅自建设宾馆、招待所、疗养院和其他工程设施的，责令停止建设，限期恢复原状，并处以一万元以上五万元以下罚款。
> 违反本条例第二十八条第（一）、（五）、（六）、（七）项规定的，由相关行政管理部门依据有关法律、法规给予处罚。

[第 32 条 · 第一项罚款区间 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L303)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项罚款区间。擅自设立森林公园并逾期不改可以罚款一万至三万元 -/
def unauthorizedForestParkFine (yuan : Nat) : Bool :=
  decide (10000 ≤ yuan ∧ yuan ≤ 30000)

theorem unauthorizedForestParkFineBoundary : unauthorizedForestParkFine 10000 = true := by decide

example : unauthorizedForestParkFine 10000 = true := by decide
example : unauthorizedForestParkFine 9999 = false := by decide
```

</details>

> 第三十三条　林业行政主管部门和森林公园经营管理机构及其工作人员违反本条例规定，有下列行为之一的，对主管人员和直接责任人依法给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）不依照本条例规定实施行政许可的；
> （二）发现违法行为不查处的；
> （三）违法实施行政或者作出其他行政处理决定的；
> （四）其他徇私舞弊、滥用职权、玩忽职守的。

[第 33 条 · 第一项行政责任 · 查看 Lean 形式化](洛阳市森林公园管理条例.lean#L325)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项行政责任。林业主管部门或管理机构及工作人员未依法实施行政许可的，依法处分主管人员和直接责任人 -/
def licensingAccountability (coveredAuthorityOrStaff violatedLicensingRules : Bool) : Bool :=
  coveredAuthorityOrStaff && violatedLicensingRules

theorem licensingAccountabilityRequiresCoveredAuthorityOrStaff (coveredAuthorityOrStaff violatedLicensingRules : Bool)
    (h : licensingAccountability coveredAuthorityOrStaff violatedLicensingRules = true) : coveredAuthorityOrStaff = true :=
  (Bool.and_eq_true_iff.mp h).1

example : licensingAccountability true true = true := rfl
example : licensingAccountability false true = false := rfl
```

</details>

### [洛阳市水资源条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第二十九条　高新、伊滨（经开）、龙门等功能区管委会按照管理权限和职能，参照本条例规定，履行水资源的保护管理职责。

[第 29 条 · 全文 · 查看 Lean 形式化](洛阳市水资源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列功能区管委会依权限和职能参照履行水资源保护管理职责。 -/
def functionalZoneWater29 (functionalZoneCommittee withinManagementPower waterResourceProtection : Bool) : Bool := functionalZoneCommittee && withinManagementPower && waterResourceProtection
theorem functionalZoneWater29Positive : functionalZoneWater29 true true true = true := rfl
example : functionalZoneWater29 true true true = true := rfl
example : functionalZoneWater29 true false true = false := rfl
```

</details>

### [洛阳市汉魏故城保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc)

索引公布日 2006-08-08。

> 第四条　汉魏故城保护区域分为保护范围和建设控制地带。
> 汉魏故城保护范围，东至偃师市首阳山镇白村至后张村间外郭城城墙外50米南北一线；西至洛龙区白马寺镇齐郭村与分金沟村间的长分沟西沿南北一线；北至孟津县平乐镇上屯村外郭城残垣北50米东西一线；南至偃师市佃庄镇王圪垱村南东西一线界桩以内的区域。
> 汉魏故城建设控制地带为保护范围外延200米的带状区域。

[第 4 条 · 汉魏故城保护区域和控制地带 · 查看 Lean 形式化](洛阳市汉魏故城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汉魏故城保护区域和控制地带。以条文四至界线内的认定结果为输入，保护范围外延二百米内的区域归入建设控制地带。 -/
inductive SiteProtectionZone where
  | protectedExtent | constructionControlBelt | outside
  deriving DecidableEq
def classifySiteProtectionZone (withinBoundaries : Bool) (outerDistanceMeters : Nat) :
    SiteProtectionZone :=
  if withinBoundaries then .protectedExtent
  else if outerDistanceMeters ≤ 200 then .constructionControlBelt
  else .outside
theorem outerControlBoundary (distance : Nat) (beyond : 200 < distance) :
    classifySiteProtectionZone false distance = .outside := by
  have notWithin : ¬ distance ≤ 200 := Nat.not_le_of_gt beyond
  simp [classifySiteProtectionZone, notWithin]
example : classifySiteProtectionZone false 200 = .constructionControlBelt := by decide
example : classifySiteProtectionZone false 201 = .outside := by decide
example : classifySiteProtectionZone true 0 = .protectedExtent := by decide
```

</details>

### [洛阳市洛阳牡丹保护与发展条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95)

索引公布日 2023-10-19，施行日 2024-01-01。

> 第十二条　市林业、科学技术部门以及市农林科学院、重点实验室等科研机构应当加大花期延长、反季节牡丹栽培、新品种培育等关键技术研发攻关，推动牡丹基因等方面科研成果的转化、应用，实现牡丹种植产业发展现代化。

[第 12 条 · 列明主管部门和科研机构职责 · 查看 Lean 形式化](洛阳市洛阳牡丹保护与发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明主管部门和科研机构职责。市林业科技部门及列明科研机构推动牡丹科学研究及成果转化 -/
def peonyResearchAdministrativeDuty (listedDepartmentOrInstitution peonyResearch promotesTransfer : Bool) : Bool :=
  listedDepartmentOrInstitution && peonyResearch && promotesTransfer

theorem peonyResearchAdministrativeDutyBoundary :
    peonyResearchAdministrativeDuty true true true = true ∧ peonyResearchAdministrativeDuty true true false = false := by decide

example : peonyResearchAdministrativeDuty true true true = true := by decide
example : peonyResearchAdministrativeDuty true true false = false := by decide
```

</details>

> 第三十五条　在旅游景区、牡丹观赏园、街巷绿地科学规划布局牡丹主题剧本娱乐、汉服体验、街头表演等年轻化消费业态，打造沉浸式体验场景。

[第 35 条 · 主题消费业态的场所规划 · 查看 Lean 形式化](洛阳市洛阳牡丹保护与发展条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主题消费业态的场所规划。在列明景区观赏园及街巷绿地规划牡丹主题体验业态 -/
def peonyTourismPlanning (scenicSite peonyGarden neighborhoodGreenSpace peonyTheme experienceBusiness : Bool) : Bool :=
  (scenicSite || peonyGarden || neighborhoodGreenSpace) && peonyTheme && experienceBusiness

theorem peonyTourismPlanningBoundary :
    peonyTourismPlanning true true true true true = true ∧ peonyTourismPlanning true true true true false = false := by decide

example : peonyTourismPlanning true true true true true = true := by decide
example : peonyTourismPlanning true true true true false = false := by decide
```

</details>

> 第四十一条　支持高等院校和科研院所设立实验室、工程技术中心、研发中心等牡丹科研机构，推进牡丹科技创新和成果转化。

[第 41 条 · 支持院校和院所建设科研机构 · 查看 Lean 形式化](洛阳市洛阳牡丹保护与发展条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持院校和院所建设科研机构。支持高等院校及科研院所设立列明牡丹科研机构 -/
def peonyResearchInstitutionSupport (university researchInstitute laboratory technologyCenter researchCenter peonyResearch : Bool) : Bool :=
  (university || researchInstitute) && (laboratory || technologyCenter || researchCenter) && peonyResearch

theorem peonyResearchInstitutionSupportBoundary :
    peonyResearchInstitutionSupport true true true true true true = true ∧ peonyResearchInstitutionSupport true true true true true false = false := by decide

example : peonyResearchInstitutionSupport true true true true true true = true := by decide
example : peonyResearchInstitutionSupport true true true true true false = false := by decide
```

</details>

### [洛阳市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第二十四条　湿地修复按照自然恢复为主，自然恢复与人工修复相结合的原则，恢复湿地面积和湿地生态功能，提高湿地生态系统质量。
> 对破碎化严重或者功能退化的自然湿地采取修复措施，优先修复生态功能严重退化的重要湿地。

[第 24 条 · 修复优先顺序 · 查看 Lean 形式化](洛阳市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修复优先顺序。严重破碎或退化自然湿地应修复，其中重要且生态功能严重退化者优先。 -/
def wetlandPriority24 (naturalWetland importantWetland seriousFunctionalDecline : Bool) : Bool := naturalWetland && importantWetland && seriousFunctionalDecline
theorem wetlandPriority24Positive : wetlandPriority24 true true true = true := rfl
example : wetlandPriority24 true true true = true := rfl
example : wetlandPriority24 true false true = false := rfl
```

</details>

> 第三十八条　高新、伊滨（经开）、龙门等功能区管委会按照管理权限和职能，参照本条例规定，履行湿地的保护管理职责。

[第 38 条 · 全文 · 查看 Lean 形式化](洛阳市湿地保护条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列功能区管委会依权限和职能参照履行湿地保护管理职责。 -/
def functionalZoneWetland38 (functionalZoneCommittee withinManagementPower wetlandProtection : Bool) : Bool := functionalZoneCommittee && withinManagementPower && wetlandProtection
theorem functionalZoneWetland38Positive : functionalZoneWetland38 true true true = true := rfl
example : functionalZoneWetland38 true true true = true := rfl
example : functionalZoneWetland38 true false true = false := rfl
```

</details>

### [洛阳市燃气管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e)

索引公布日 2015-12-15。

> 第三条　市、县(市）人民政府应当加强对燃气工作的领导，将燃气事业的建设和发展纳入国民经济和社会发展规划，加大燃气建设投入，建立工作协调机制、燃气应急储备制度和燃气事故应急处置机制，及时处理燃气管理中的重大事项。

[第 3 条 · 市及县级政府燃气工作职责 · 查看 Lean 形式化](洛阳市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市及县级政府燃气工作职责。市、县及县级市政府应加强领导，把燃气建设和发展纳入国民经济和社会发展规划，加大投入，建立协调、应急储备和事故应急处置机制，并及时处理重大事项。仅建模制度建立义务。 -/
def gasGovernanceComplete (leadership planning investment coordination
    reserveSystem accidentResponseSystem timelyHandling : Bool) : Bool :=
  leadership && planning && investment && coordination &&
    reserveSystem && accidentResponseSystem && timelyHandling

theorem gasGovernanceRequiresPlanning :
    gasGovernanceComplete true false true true true true true = false := by decide

example : gasGovernanceComplete true true true true true true true = true := by decide
example : gasGovernanceComplete true true true false true true true = false := by decide
```

</details>

> 第四十六条　违反本条例规定，县级以上人民政府及其燃气管理部门和其他有关部门工作人员在燃气管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分，构成犯罪的，依法追究刑事责任。

[第 46 条 · 燃气管理失职的处分及刑事责任 · 查看 Lean 形式化](洛阳市燃气管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气管理失职的处分及刑事责任。县级以上政府、燃气管理部门及其他有关部门工作人员有玩忽职守、滥用职权或徇私舞弊行为的，对直接负责主管人员和其他直接责任人员依法给予处分，构成犯罪时追究刑事责任。 -/
inductive GasOfficialMisconduct where
  | neglect | abuse | favoritism

def gasOfficialLiability (coveredStaff directlyResponsible : Bool)
    (misconduct : Option GasOfficialMisconduct) (criminal : Bool) : Bool × Bool :=
  let discipline := coveredStaff && directlyResponsible && misconduct.isSome
  (discipline, discipline && criminal)

theorem gasMisconductCrimeAddsCriminalLiability :
    gasOfficialLiability true true (some .favoritism) true = (true, true) := by decide

example : gasOfficialLiability true true (some .abuse) false = (true, false) := by decide
example : gasOfficialLiability true false (some .neglect) true = (false, false) := by decide
```

</details>

### [洛阳市矿产资源管理办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47)

索引公布日 2000-10-18。

> 第八条　勘查项目完成后，自地质勘查报告被批准之日起三十日内，探矿权人应向市地质矿产行政主管部门报送审批意见书。\
> 因故需要撤销勘查项目的，探矿权人应在注销登记之日起三十日内向勘查项目所在地的县（市、区）地质矿产行政主管部门报告。\

[第 8 条 · 勘查行政报送期限和机关 · 查看 Lean 形式化](洛阳市矿产资源管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 勘查行政报送期限和机关。完成项目的审批意见书报市主管部门；注销项目向所在地县级主管部门报告。 -/
def submissionTimely (triggered correctAuthority : Bool) (elapsedDays : Nat) : Bool :=
  triggered && correctAuthority && decide (elapsedDays ≤ 30)

theorem submissionOnDayThirty (triggered correctAuthority : Bool) :
    submissionTimely triggered correctAuthority 30 = (triggered && correctAuthority) := by
  cases triggered <;> cases correctAuthority <;> decide

example : submissionTimely true true 30 = true := by decide
example : submissionTimely true true 31 = false := by decide
example : submissionTimely true false 20 = false := by decide
```

</details>

> 第二十二条　地质矿产行政主管部门应加强矿产资源补偿费的征收与管理。矿产资源补偿费纳入财政预算，实行专项管理，按规定用于矿产资源勘查支出、矿产资源保护支出和矿产资源补偿费征收部门经费补助，任何单位和个人不得截留、挪用。\
> 县（市、区）地质矿产行政主管部门未履行征收职责的，由市地质矿产行政主管部门责令其限期征收；逾期仍不履行征收职责的，报经省地质矿产行政主管部门批准，由市地质矿产行政主管部门直接予以征收。\

[第 22 条 · 市级主管部门直接征收条件 · 查看 Lean 形式化](洛阳市矿产资源管理办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级主管部门直接征收条件。县级主管部门未履行，经责令限期仍未履行的，报省主管部门批准后由市主管部门直接征收。 -/
def directCollection (orderedAfterNonperformance overdueStillUnperformed provincialApproval : Bool) : Bool :=
  orderedAfterNonperformance && overdueStillUnperformed && provincialApproval

theorem approvalRequiredForDirectCollection
    (ordered overdue : Bool) : directCollection ordered overdue false = false := by
  cases ordered <;> cases overdue <;> decide

example : directCollection true true true = true := by decide
example : directCollection true false true = false := by decide
```

</details>

### [洛阳市社会团体登记管理办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7)

国家库快照版本 4028abcc6127779301612846bc6805d7。

> 第三条　市、县（市、区）人民政府民政部门是本级人民政府的社会团体登记管理机关（以下简称登记管理机关）。
> 其他任何部门和单位无权审批登记、颁发社会团体证书。

[第 3 条 · 同级社会团体登记机关 · 查看 Lean 形式化](洛阳市社会团体登记管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级社会团体登记机关。市、县级民政部门拥有登记审批和证书颁发权限。 -/
inductive RegistrationOffice where
  | cityCivilAffairs | countyLevelCivilAffairs | other
  deriving DecidableEq
def mayApproveRegistration : RegistrationOffice → Bool
  | .cityCivilAffairs | .countyLevelCivilAffairs => true
  | .other => false
def mayIssueCertificate (office : RegistrationOffice) : Bool :=
  mayApproveRegistration office
theorem otherUnitHasNoRegistrationAuthority :
    mayApproveRegistration .other = false ∧ mayIssueCertificate .other = false := by decide
example : mayApproveRegistration .cityCivilAffairs = true := by decide
example : mayIssueCertificate .countyLevelCivilAffairs = true := by decide
example : mayIssueCertificate .other = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府有关部门和市、县（市、区）人民政府授权的组织，是有关行业、学科或者业务范围内社会团体的业务主管单位（以下简称业务主管单位）。

[第 4 条 · 本级业务主管单位资格 · 查看 Lean 形式化](洛阳市社会团体登记管理办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级业务主管单位资格。有关政府部门和本级政府授权组织须在相应行业、学科或业务范围内履职。 -/
def isSupervisingUnit (relevantDepartment authorizedOrganization withinScope : Bool) : Bool :=
  (relevantDepartment || authorizedOrganization) && withinScope
theorem authorizedOrganizationOutsideScope (department : Bool) :
    isSupervisingUnit department true false = false := by
  cases department <;> decide
example : isSupervisingUnit false true true = true := by decide
example : isSupervisingUnit false false true = false := by decide
```

</details>

> 第二十五条　业务主管单位的工作人员滥用职权、徇私舞弊、玩忽职守，依法给予行政处分。

[第 25 条 · 行政处分触发条件 · 查看 Lean 形式化](洛阳市社会团体登记管理办法.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分触发条件。业务主管单位工作人员有滥用职权、徇私舞弊或玩忽职守之一，依法给予行政处分。 -/
def administrativeDisciplineRequired (staff abuse favoritism dereliction : Bool) : Bool :=
  staff && (abuse || favoritism || dereliction)
theorem derelictionTriggersAdministrativeDiscipline :
    administrativeDisciplineRequired true false false true = true := by decide
example : administrativeDisciplineRequired true false true false = true := by decide
example : administrativeDisciplineRequired true false false false = false := by decide
```

</details>

### [洛阳市科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf)

索引公布日 2019-08-19，施行日 2019-08-19。

> 第十一条　鼓励和支持企业与科研机构、高等院校开展各种形式的创新合作，共同建设企业技术研发中心、重点实验室等创新平台，联合开展应用技术、基础前沿技术研究和人才培养，共同承担各类重大科研项目，共同研发重大装备和新产品。

[第 11 条 · 创新合作主体和列举事项 · 查看 Lean 形式化](洛阳市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新合作主体和列举事项。鼓励和支持企业与科研机构、高等院校开展创新合作。模型列出创新平台、研究、人才培养、科研项目和产品装备研发事项 -/
inductive TrainingPartner where
  | researchInstitution
  | higherEducationInstitution
  | other
  deriving DecidableEq

def coveredJointTraining (enterpriseParticipates : Bool) (partner : TrainingPartner) : Bool :=
  enterpriseParticipates && (decide (partner = .researchInstitution) ||
    decide (partner = .higherEducationInstitution))

theorem jointTraining_supported (partner : TrainingPartner)
    (listed : partner = .researchInstitution ∨ partner = .higherEducationInstitution) :
    coveredJointTraining true partner = true := by
  rcases listed with h | h <;> subst partner <;> decide

example : coveredJointTraining true .higherEducationInstitution = true := by decide
example : coveredJointTraining false .researchInstitution = false := by decide
example : coveredJointTraining true .other = false := by decide

inductive InnovationActivity where
  | innovationPlatform
  | appliedResearch
  | frontierBasicResearch
  | talentTraining
  | majorResearchProject
  | majorEquipmentDevelopment
  | newProductDevelopment
  | other
  deriving DecidableEq

def explicitlyListedCooperation
    (enterpriseParticipates : Bool) (partner : TrainingPartner) (activity : InnovationActivity) : Bool :=
  coveredJointTraining enterpriseParticipates partner && decide (activity ≠ .other)

theorem training_isListedCooperation (enterpriseParticipates : Bool) (partner : TrainingPartner) :
    explicitlyListedCooperation enterpriseParticipates partner .talentTraining =
      coveredJointTraining enterpriseParticipates partner := by
  simp [explicitlyListedCooperation]

example : explicitlyListedCooperation true .researchInstitution .innovationPlatform = true := by decide
example : explicitlyListedCooperation true .researchInstitution .other = false := by decide
```

</details>

### [洛阳市节约用水条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f)

索引公布日 2024-04-23，施行日 2024-04-23。

> 第十九条　计划用水单位超计划用水的，对超出部分按规定缴纳加价水费。

[第 19 条 · 超计划水费的适用和缴纳范围 · 查看 Lean 形式化](洛阳市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超计划水费的适用和缴纳范围。计划用水单位仅对超过用水计划的部分按规定缴纳加价水费 -/
def waterSubjectToSurcharge (subjectToPlan : Bool) (actual planned : Nat) : Nat :=
  if subjectToPlan then actual - planned else 0

theorem excessWaterAtPlanBoundary (plan : Nat) :
    waterSubjectToSurcharge true plan plan = 0 := by simp [waterSubjectToSurcharge]

example : waterSubjectToSurcharge true 105 100 = 5 := by decide
example : waterSubjectToSurcharge false 105 100 = 0 := by decide
```

</details>

### [洛阳市道路交通安全条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c)

索引公布日 2013-12-24。

> 第六条　电视、广播、报刊、网络媒体等相关单位，有宣传道路交通安全法律法规和无偿发布道路交通安全管理、气象预警等公益信息的义务。

[第 6 条 · 媒体道路交通安全公益义务 · 查看 Lean 形式化](洛阳市道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体道路交通安全公益义务。相关媒体单位须宣传道路交通安全法律法规，并无偿发布道路交通安全管理、气象预警等公益信息。 -/
def mediaDutiesMet (relevant publicizes publishesForFree : Bool) : Bool :=
  !relevant || (publicizes && publishesForFree)

theorem required_free_publication (publicizes : Bool) :
    mediaDutiesMet true publicizes false = false := by
  simp [mediaDutiesMet]

example : mediaDutiesMet true true true = true := by decide
example : mediaDutiesMet true false true = false := by decide
```

</details>

> 第二十条　客运机动车、出租车、校车、重型载货汽车、危险化学品运输车，应当按照国家有关规定安装、使用有卫星定位功能的行驶记录仪。

[第 20 条 · 特定机动车行驶记录仪义务 · 查看 Lean 形式化](洛阳市道路交通安全条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定机动车行驶记录仪义务。客运机动车、出租车、校车、重型载货汽车及危险化学品运输车须按国家有关规定安装和使用具有卫星定位功能的行驶记录仪。 -/
inductive RecorderVehicle where
  | passengerTransport | taxi | schoolBus | heavyTruck | hazardousChemicalTransport | other

def recorderRequired : RecorderVehicle → Bool
  | .other => false
  | _ => true

def recorderDutiesMet (vehicle : RecorderVehicle)
    (satellitePositioning installedAsRequired usedAsRequired : Bool) : Bool :=
  !recorderRequired vehicle || (satellitePositioning && installedAsRequired && usedAsRequired)

theorem school_bus_requires_use :
    recorderDutiesMet .schoolBus true true false = false := by decide

example : recorderDutiesMet .taxi true true true = true := by decide
example : recorderDutiesMet .heavyTruck false true true = false := by decide
example : recorderDutiesMet .other false false false = true := by decide
```

</details>

> 第二十八条　吸食、注射毒品或者长期服用依赖性精神药品成瘾尚未戒除的，不得驾驶机动车。

[第 28 条 · 成瘾尚未戒除人员的机动车驾驶禁止 · 查看 Lean 形式化](洛阳市道路交通安全条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成瘾尚未戒除人员的机动车驾驶禁止。将条列情形形成且尚未戒除的成瘾作为本条驾驶禁止的条件。 -/
def drivingBarred (drivingMotorVehicle listedAddiction overcome : Bool) : Bool :=
  drivingMotorVehicle && listedAddiction && !overcome

theorem ongoing_addiction_bars_driving :
    drivingBarred true true false = true := by decide

example : drivingBarred true true true = false := by decide
example : drivingBarred true false false = false := by decide
example : drivingBarred false true false = false := by decide
```

</details>

### [洛阳市邙山陵墓群保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346)

索引公布日 2011-12-23。

> 第四条　邙山陵墓群保护工作，实行国家保护为主与社会保护相结合的原则，贯彻"保护为主、抢救第一、合理利用、加强管理"的方针，确保邙山陵墓群及其历史风貌和自然环境的真实性、完整性。

[第 4 条 · 邙山陵墓群保护原则与目标 · 查看 Lean 形式化](洛阳市邙山陵墓群保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邙山陵墓群保护原则与目标。国家保护居主导地位并与社会保护结合，落实保护、抢救、合理利用与管理方针，确保遗产及其历史风貌和自然环境的真实性和完整性。 -/
def mangshanProtection (stateProtection socialProtection conservation rescue appropriateUse management authenticity integrity : Bool) : Bool :=
  stateProtection && socialProtection && conservation && rescue && appropriateUse && management && authenticity && integrity

theorem mangshanProtection_requires_integrity (a b c d e f g : Bool) :
    mangshanProtection a b c d e f g false = false := by
  simp [mangshanProtection]

example : mangshanProtection true true true true true true true true = true := by decide
example : mangshanProtection true false true true true true true true = false := by decide
```

</details>

> 第十五条　在邙山陵墓群保护范围内，不得进行与邙山陵墓群保护无关的工程建设或者爆破、钻探、挖掘等作业。确需进行工程建设或者爆破、钻探、挖掘等作业的，应当符合邙山陵墓群保护规划，依法履行相关报批手续。

[第 15 条 · 保护范围内普通工程建设的规划与报批 · 查看 Lean 形式化](洛阳市邙山陵墓群保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内普通工程建设的规划与报批。保护范围内与陵墓群保护无关的普通工程建设适用禁止规则。符合保护需要且确有必要的普通工程建设须符合保护规划并依法报批。 -/
def ordinaryConstructionAllowed (within related necessary plan approved : Bool) : Bool :=
  !within || (related && necessary && plan && approved)

theorem construction_without_approval (related necessary plan : Bool) :
    ordinaryConstructionAllowed true related necessary plan false = false := by
  simp [ordinaryConstructionAllowed]

example : ordinaryConstructionAllowed true true true true true = true := by decide
example : ordinaryConstructionAllowed true false true true true = false := by decide
example : ordinaryConstructionAllowed true true true false true = false := by decide
```

</details>

### [洛阳市隋唐洛阳城遗址保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac)

索引公布日 2008-10-21。

> 第五条　隋唐洛阳城遗址保护工作，实行国家保护与社会保护相结合的原则，贯彻"保护为主、抢救第一、合理利用、加强管理"的方针，确保隋唐洛阳城遗址及其历史风貌和自然环境的真实性、完整性。

[第 5 条 · 隋唐洛阳城遗址保护原则与目标 · 查看 Lean 形式化](洛阳市隋唐洛阳城遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隋唐洛阳城遗址保护原则与目标。国家保护与社会保护结合，落实保护、抢救、合理利用与管理方针，确保遗址及其历史风貌和自然环境的真实性和完整性。 -/
def suitangProtection (stateProtection socialProtection conservation rescue appropriateUse management authenticity integrity : Bool) : Bool :=
  stateProtection && socialProtection && conservation && rescue && appropriateUse && management && authenticity && integrity

theorem suitangProtection_requires_integrity (a b c d e f g : Bool) :
    suitangProtection a b c d e f g false = false := by
  simp [suitangProtection]

example : suitangProtection true true true true true true true true = true := by decide
example : suitangProtection true false true true true true true true = false := by decide
```

</details>

### [洛阳市集中供热条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72)

索引公布日 2018-10-22，施行日 2019-01-01。

> 第六条　鼓励、扶持、优先采用清洁能源和可再生能源发展供热事业，推广使用安全、高效、节能、环保的供热新技术、新工艺、新材料、新设备。

[第 6 条 · 供热能源和推广政策 · 查看 Lean 形式化](洛阳市集中供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热能源和推广政策。清洁能源或可再生能源均属于鼓励、扶持和优先采用的能源范围。供热新技术、新工艺、新材料、新设备的推广条件包括安全、高效、节能和环保 -/
def priorityEnergy (clean renewable : Bool) : Bool :=
  clean || renewable

theorem priorityEnergy_iff (clean renewable : Bool) :
    priorityEnergy clean renewable = true ↔ clean = true ∨ renewable = true := by
  simp [priorityEnergy]

example : priorityEnergy false true = true := by decide
example : priorityEnergy true false = true := by decide
example : priorityEnergy false false = false := by decide

def promotionCriteria (safe efficient energySaving environmentallyFriendly : Bool) : Bool :=
  safe && efficient && energySaving && environmentallyFriendly

theorem promotionCriteria_requireEnergySavings (safe efficient energySaving environmentallyFriendly : Bool)
    (qualifies : promotionCriteria safe efficient energySaving environmentallyFriendly = true) :
    energySaving = true := by
  cases energySaving <;> simp_all [promotionCriteria]

example : promotionCriteria true true true true = true := by decide
example : promotionCriteria true true false true = false := by decide
```

</details>

> 第十二条　城市基础设施配套费中的供热管网建设资金，专项用于供热管网的建设。

[第 12 条 · 供热专项资金用途 · 查看 Lean 形式化](洛阳市集中供热条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热专项资金用途。城市基础设施配套费中的供热管网建设资金仅用于供热管网建设 -/
inductive SpendingPurpose where
  | heatNetworkConstruction
  | other
  deriving DecidableEq

def satisfiesEarmark (purpose : SpendingPurpose) : Bool :=
  decide (purpose = .heatNetworkConstruction)

theorem networkConstruction_required (purpose : SpendingPurpose) :
    satisfiesEarmark purpose = true → purpose = .heatNetworkConstruction := by
  simp [satisfiesEarmark]

example : satisfiesEarmark .heatNetworkConstruction = true := by decide
example : satisfiesEarmark .other = false := by decide
```

</details>

### [洛阳市集会游行示威若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5)

国家库快照版本 4028abcc612777930161284696e805b5。

> 第四条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的城市区公安分局、县公安局；游行、示威路线经过本市两个以上县（市、区）的，主管机关为市公安局。

[第 4 条 · 举行地和跨县级区域的主管机关 · 查看 Lean 形式化](洛阳市集会游行示威若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举行地和跨县级区域的主管机关。集会、游行和示威一般由举行地的城市区公安分局或县公安局主管。游行、示威路线跨本市两个以上县级区域时由市公安局主管。 -/
inductive AssemblyAuthority where
  | cityDistrictBranch
  | countyBureau
  | municipalBureau
  deriving DecidableEq

def assemblyAuthority (marchOrDemonstration urbanDistrict : Bool) (routeAreas : Nat) :
    AssemblyAuthority :=
  if marchOrDemonstration && decide (2 ≤ routeAreas) then .municipalBureau
  else if urbanDistrict then .cityDistrictBranch else .countyBureau

theorem two_areas_use_city_authority (urbanDistrict : Bool) :
    assemblyAuthority true urbanDistrict 2 = .municipalBureau := by
  simp [assemblyAuthority]

example : assemblyAuthority false true 2 = .cityDistrictBranch := by decide
example : assemblyAuthority true false 1 = .countyBureau := by decide
```

</details>

> 第二十条　集会、游行、示威在下列单位所在地举行或者经过的，主管机关为了维持秩序，可以在附近设置金黄色标志的临时警戒线，未经人民警察许可，不得逾越：
> （一）国家机关和军事机关；
> （二）广播电台、电视台和关系国计民生的要害单位；
> （三）主管机关认为有必要设置临时警戒线的其他单位。

[第 20 条 · 行政权限 · 查看 Lean 形式化](洛阳市集会游行示威若干规定.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政权限。主管机关可在法定集会活动和法定场所条件下维持秩序，逾越设置的警戒线须人民警察许可。 -/
def assemblyAdministrativeCondition20 (listedInstitution competentAuthority coveredAssembly maintainsOrder : Bool) : Bool := listedInstitution && competentAuthority && coveredAssembly && maintainsOrder
theorem assemblyAdministrativeCondition20Positive : assemblyAdministrativeCondition20 true true true true = true := rfl
example : assemblyAdministrativeCondition20 true true true true = true := rfl
example : assemblyAdministrativeCondition20 true false true true = false := rfl
```

</details>

> 第二十二条　集会、游行、示威的时间限于早六时至晚十时。经当地人民政府批准的除外。

[第 22 条 · 通常活动时段与当地人民政府批准 · 查看 Lean 形式化](洛阳市集会游行示威若干规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常活动时段与当地人民政府批准。集会、游行和示威通常限于 06:00 至 22:00，经当地人民政府批准可例外。时间以同日自零时起的分钟数表示。 -/
def assemblyTimeAllowed (minuteOfDay : Nat) (locallyApproved : Bool) : Bool :=
  locallyApproved || decide (360 ≤ minuteOfDay ∧ minuteOfDay ≤ 1320)

theorem approved_time_exception (minuteOfDay : Nat) :
    assemblyTimeAllowed minuteOfDay true = true := by
  simp [assemblyTimeAllowed]

example : assemblyTimeAllowed 360 false = true := by decide
example : assemblyTimeAllowed 1320 false = true := by decide
example : assemblyTimeAllowed 1321 false = false := by decide
example : assemblyTimeAllowed 359 false = false := by decide
```

</details>

### [洛阳市龙门石窟保护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582)

索引公布日 2012-11-13，施行日 2013-01-01。

> 第一条　为了加强龙门石窟和洛阳龙门风景名胜区（以下简称"龙门景区"）的保护和管理，根据《中华人民共和国文物保护法》（以下简称《文物保护法》）、国务院《风景名胜区条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 制定目的及依据 · 查看 Lean 形式化](洛阳市龙门石窟保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的及依据。保护管理对象为龙门石窟和龙门景区，制定依据包括文物保护法和风景名胜区条例，并结合本市实际。 -/
def longmenPurposeFramework (grottoes scenic relicLaw scenicRule localFacts : Bool) : Bool :=
  grottoes && scenic && relicLaw && scenicRule && localFacts

theorem longmenPurposeNeedsBothBases :
    longmenPurposeFramework true true true false true = false := by decide

example : longmenPurposeFramework true true true true true = true := by decide
example : longmenPurposeFramework false true true true true = false := by decide
```

</details>

> 第五条　龙门石窟保护区域分为保护范围和建设控制地带。
> 保护范围为：自奉先寺卢舍那大佛佛座向东2000米至张合山，向西700米至洛伊公路，向南800米至二道桥，向北2400米至广化市场街。
> 建设控制地带为：自保护范围边线向东800米至二广（洛界）高速公路，向西1200米至王城大道，向南2000米至草店伊河大桥，向北400米至园林场。

[第 5 条 · 四向边界及建设控制地带 · 查看 Lean 形式化](洛阳市龙门石窟保护管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四向边界及建设控制地带。以佛座为四向距离起点，保护范围四至分别为张合山、洛伊公路、二道桥和广化市场街。自各边线分别继续向东800米至二广高速、向西1200米至王城大道、向南2000米至草店伊河大桥、向北400米至园林场。以同一方向的距离表示边界，不把四至当作实测地图。 -/
inductive GrottoDirection where
  | east | west | south | north

def protectionLimit : GrottoDirection → Nat
  | .east => 2000
  | .west => 700
  | .south => 800
  | .north => 2400

def extensionLimit : GrottoDirection → Nat
  | .east => 800
  | .west => 1200
  | .south => 2000
  | .north => 400

def inConstructionBelt (direction : GrottoDirection) (distance : Nat) : Bool :=
  decide (protectionLimit direction < distance ∧
    distance ≤ protectionLimit direction + extensionLimit direction)

theorem eastOuterLimit : inConstructionBelt .east 2800 = true := by decide

example : inConstructionBelt .west 1900 = true := by decide
example : inConstructionBelt .north 2801 = false := by decide
```

</details>

> 第六条　龙门景区的范围为：东至二广（洛界）高速公路，西至洛伊公路向西500米，南至魏湾村旱渠与乾元山南山角连线，北至龙门北桥以南300米。

[第 6 条 · 景区四至 · 查看 Lean 形式化](洛阳市龙门石窟保护管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区四至。以位于四条边界内侧或边界上作为输入。东界二广高速，西界洛伊公路向西500米，南界魏湾村旱渠与乾元山南山角连线，北界龙门北桥以南300米。 -/
def withinScenicBoundary (eastHighway westRoadOffset southLine northBridgeOffset : Bool) : Bool :=
  eastHighway && westRoadOffset && southLine && northBridgeOffset

theorem scenicBoundaryRequiresNorth (east west south : Bool) :
    withinScenicBoundary east west south false = false := by
  simp [withinScenicBoundary]

example : withinScenicBoundary true true true true = true := by decide
example : withinScenicBoundary true false true true = false := by decide
```

</details>

> 第三十条　龙门管委会、市文物行政部门和其他相关行政部门及其工作人员有下列行为之一的，由市人民政府责令改正；情节严重的，对主管人员和直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）违反有关规定，借用或者非法侵占国有文物的
> （二）利用职务或者工作上的便利，侵吞、盗窃国有文物的；
> （三）超过允许容量接纳游客或者在没有安全保障的区域开展游览活动的；
> （四）无法定依据或者违反法定程序执法的；
> （五）使用暴力、胁迫等手段执法的；
> （六）将规划、管理和监督等行政管理职能委托给企业或者个人行使的；
> （七）违反规划，违法批准建设项目的；
> （八）因管理不善造成文物资源、自然资源和环境破坏的；
> （九）发现违法行为不予查处的；
> （十）滥用职权、玩忽职守、徇私舞弊的其他行为。

[第 30 条 · 行政责任触发条件 · 查看 Lean 形式化](洛阳市龙门石窟保护管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政责任触发条件。行为以十个法定列项之一表示。适格主体实施任一列项由市政府责令改正，情节严重时主管人员和直接责任人员依法受行政处分，构成犯罪时依法追究刑事责任。 -/
inductive GrottoMisconduct where
  | irregularBorrowingOrOccupation | theftUsingOffice | improperVisitorAdmission
  | unlawfulEnforcement | coerciveEnforcement | delegationToPrivateParty
  | unlawfulProjectApproval | resourceDamageFromMismanagement
  | failureToInvestigate | otherOfficialMisconduct

def grottoAccountability (coveredActor : Bool) (conduct : Option GrottoMisconduct)
    (serious criminal : Bool) : Bool × Bool × Bool :=
  let correction := coveredActor && conduct.isSome
  (correction, correction && serious, correction && criminal)

theorem listedSeriousCrimeTriggersAll (conduct : GrottoMisconduct) :
    grottoAccountability true (some conduct) true true = (true, true, true) := by rfl

example : grottoAccountability true (some .unlawfulProjectApproval) false false =
    (true, false, false) := by decide
example : grottoAccountability true none true true = (false, false, false) := by decide
```

</details>

### [洛阳市洛阳三彩保护与发展条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a)

索引公布日 2025-06-13。

> 第三十七条　本条例自2025年10月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [洛阳市《文物保护法》实施细则](原文/洛阳市《文物保护法》实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14403.lean#L11) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 3 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录14404.lean#L10) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 7 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 8 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 9 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 10 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 阶段禁止](条文补录501.lean#L15) · [第 15 条 · 办理管理主体](条文补录2201.lean#L12) · [16](洛阳市《文物保护法》实施细则.lean#L11) · [第 17 条 · 直接负责事项](条文补录801.lean#L11) · [第 18 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 19 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [22](洛阳市《文物保护法》实施细则.lean#L27) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 24 条 · 适用语境与禁止行为](条文补录14406.lean#L11) · [第 25 条 · 办理管理主体](条文补录2201.lean#L25) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 27 条 · 指定主体实际经办的核对](条文补录14404.lean#L27) · [第 28 条 · 可选行为记录](条文补录9901.lean#L12) · [第 29 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 31 条 · 指定主体实际经办的核对](条文补录14404.lean#L44) · [第 32 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 34 条 · 必经手续要求](条文补录3501.lean#L13) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 36 条 · 并列主体的禁止行为](条文补录14405.lean#L11) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 38 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 39 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 40 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 41 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 45 条 · 任一情形](条文补录001.lean#L14) · [第 46 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [47](洛阳市《文物保护法》实施细则.lean#L53) · [第 48 条 · 任一情形](条文补录001.lean#L30) · [49](洛阳市《文物保护法》实施细则.lean#L71) · [50](洛阳市《文物保护法》实施细则.lean#L88) · [51](洛阳市《文物保护法》实施细则.lean#L105) · [第 52 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 53 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L84) · [第 54 条 · 条件许可行为](条文补录901.lean#L12) · [第 55 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 56 条 · 办理管理主体](条文补录2201.lean#L38) · [第 57 条 · 何时开始施行](条文补录14402.lean#L14) |
| [洛阳市中小学校学生人身伤害事故预防与处理条例](原文/洛阳市中小学校学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e) | 37 | [1](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [3](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [5](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L41) · [第 6 条 · 原则适用核对](条文补录3801.lean#L12) · [第 7 条 · 组织职责核对](条文补录2801.lean#L13) · [第 8 条 · 分项义务](条文补录301.lean#L46) · [第 9 条 · 分项义务](条文补录301.lean#L66) · [10](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L56) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [12](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L71) · [13](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L103) · [14](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L120) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 明示途径核对](条文补录2701.lean#L12) · [第 17 条 · 立即办理](条文补录1201.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 期限余量](数值规则.lean#L24) · [第 20 条 · 可选办理方式](条文补录3101.lean#L26) · [第 21 条 · 数量上限](条文补录101.lean#L13) · [22](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L137) · [23](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L150) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L26) · [25](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L165) · [26](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L195) · [第 27 条 · 任一情形](条文补录001.lean#L47) · [28](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L210) · [第 29 条 · 事后授权分支核对](条文补录3701.lean#L40) · [30](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L225) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L52) · [34](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L240) · [35](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L259) · [36](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L282) · [37](洛阳市中小学校学生人身伤害事故预防与处理条例.lean#L297) |
| [洛阳市人民代表大会及其常务委员会地方立法程序规定](原文/洛阳市人民代表大会及其常务委员会地方立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](洛阳市人民代表大会及其常务委员会地方立法程序规定.lean#L11) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L198) · [第 7 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 8 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 10 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 11 条 · 可选行为记录](条文补录9901.lean#L31) · [第 12 条 · 条件义务](条文补录401.lean#L80) · [第 13 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 14 条 · 并列行为核对](条文补录2301.lean#L40) · [第 15 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [16](洛阳市人民代表大会及其常务委员会地方立法程序规定.lean#L27) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 20 条 · 可选行为记录](条文补录9901.lean#L50) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 23 条 · 过半数](条文补录101.lean#L25) · [第 24 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 28 条 · 办理场合与履行记录](条文补录10701.lean#L66) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [第 31 条 · 报告报送要求](条文补录2401.lean#L11) · [32](洛阳市人民代表大会及其常务委员会地方立法程序规定.lean#L55) · [第 33 条 · 阶段义务](条文补录501.lean#L54) · [第 34 条 · 听取职责核对](条文补录2801.lean#L39) · [第 35 条 · 可选行为记录](条文补录9901.lean#L69) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [37](洛阳市人民代表大会及其常务委员会地方立法程序规定.lean#L70) · [第 38 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 39 条 · 过半数](条文补录101.lean#L38) · [第 40 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 41 条 · 期限余量](数值规则.lean#L57) · [第 42 条 · 条件义务](条文补录401.lean#L106) · [第 43 条 · 何时开始施行](条文补录14201.lean#L42) |
| [洛阳市企业职工民主权利保障条例](原文/洛阳市企业职工民主权利保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14814.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录14803.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录14819.lean#L10) · [第 5 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 6 条 · 适用语境与履行义务](条文补录14831.lean#L11) · [第 7 条 · 同句分段核对权利与义务](条文补录14822.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录14826.lean#L12) · [第 9 条 · 机构身份与应办事项记录](条文补录14819.lean#L28) · [第 10 条 · 参照依据与可比性记录](条文补录14815.lean#L10) · [第 11 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 12 条 · 主语或事项与履行记录](条文补录14809.lean#L12) · [第 13 条 · 适用语境与禁止行为](条文补录14831.lean#L28) · [14](洛阳市企业职工民主权利保障条例.lean#L11) · [第 15 条 · 同句分段核对义务与禁止](条文补录14822.lean#L30) · [16](洛阳市企业职工民主权利保障条例.lean#L36) · [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 适用语境与履行义务](条文补录14831.lean#L45) · [第 19 条 · 指定主体实际经办的核对](条文补录14818.lean#L10) · [第 20 条 · 主语或事项与履行记录](条文补录14809.lean#L30) · [第 21 条 · 完整前件与应办分支](条文补录14807.lean#L11) · [第 22 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 23 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 24 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 25 条 · 刑事责任分支](条文补录14829.lean#L13) · [第 26 条 · 处分对象及认定核对](条文补录14808.lean#L11) · [第 27 条 · 参照依据与可比性记录](条文补录14815.lean#L26) · [第 28 条 · 何时开始施行](条文补录14201.lean#L56) |
| [洛阳市伊洛河保护条例](原文/洛阳市伊洛河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L64) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 8 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 9 条 · 并列三项任务](条文补录1101.lean#L26) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 15 条 · 并列三项任务](条文补录1101.lean#L39) · [第 16 条 · 条件义务](条文补录401.lean#L119) · [第 17 条 · 义务与禁止](条文补录601.lean#L27) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 义务](行为规范001.lean#L205) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L209) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 义务](行为规范001.lean#L213) · [第 24 条 · 组织开展活动](条文补录1701.lean#L38) · [第 25 条 · 加强工作](条文补录1701.lean#L51) · [第 26 条 · 层级履行核对](条文补录4701.lean#L13) · [第 27 条 · 义务](行为规范001.lean#L217) · [第 28 条 · 并列三项任务](条文补录1101.lean#L52) · [第 29 条 · 加强工作](条文补录1701.lean#L64) · [第 30 条 · 组织活动](条文补录1701.lean#L77) · [第 31 条 · 义务](行为规范001.lean#L221) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L40) · [33](洛阳市伊洛河保护条例.lean#L11) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 35 条 · 义务](行为规范001.lean#L225) · [第 36 条 · 责任转致核对](条文补录3301.lean#L12) · [第 37 条 · 分句条件义务](条文补录601.lean#L53) · [第 38 条 · 罚款区间](条文补录001.lean#L86) · [第 39 条 · 罚款区间](数值规则.lean#L70) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 41 条 · 何时开始施行](条文补录14201.lean#L70) |
| [洛阳市住宅物业管理条例](原文/洛阳市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [4](洛阳市住宅物业管理条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 分项义务](条文补录301.lean#L86) · [第 7 条 · 分项义务](条文补录301.lean#L111) · [第 8 条 · 并列行为核对](条文补录2301.lean#L68) · [第 9 条 · 义务](行为规范001.lean#L232) · [第 10 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 11 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 14 条 · 可选行为记录](条文补录9901.lean#L88) · [第 15 条 · 数量下限](条文补录101.lean#L51) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 18 条 · 数量下限](条文补录101.lean#L70) · [第 19 条 · 分项禁止](条文补录301.lean#L133) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 条件许可行为](条文补录901.lean#L38) · [第 22 条 · 任一情形](条文补录001.lean#L99) · [第 23 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 24 条 · 期限余量](数值规则.lean#L83) · [第 25 条 · 日数余量](条文补录001.lean#L115) · [第 26 条 · 义务](行为规范001.lean#L236) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 28 条 · 条件许可行为](条文补录901.lean#L51) · [第 29 条 · 会同办理](条文补录1201.lean#L39) · [第 30 条 · 日数余量](条文补录001.lean#L129) · [第 31 条 · 义务](行为规范001.lean#L240) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 33 条 · 加强工作](条文补录1701.lean#L103) · [第 34 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 37 条 · 数量下限](条文补录101.lean#L90) · [第 38 条 · 条件义务](条文补录401.lean#L145) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 40 条 · 及时办理](条文补录1201.lean#L52) · [第 41 条 · 禁止行为](条文补录001.lean#L142) · [第 42 条 · 禁止行为](条文补录001.lean#L167) · [第 43 条 · 分句条件义务](条文补录601.lean#L66) · [第 44 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 46 条 · 制定文件](条文补录1601.lean#L12) · [第 47 条 · 直接负责事项](条文补录801.lean#L86) · [第 48 条 · 制定编制主体](条文补录2201.lean#L77) · [第 49 条 · 并列原则核对](条文补录1401.lean#L39) · [第 50 条 · 鼓励事项](条文补录1501.lean#L82) · [第 51 条 · 义务](行为规范001.lean#L244) · [第 52 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 53 条 · 工作日数余量](条文补录001.lean#L187) · [第 54 条 · 分句条件义务](条文补录601.lean#L79) · [第 55 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 56 条 · 法律法规转致](条文补录1001.lean#L104) · [第 57 条 · 罚款区间](条文补录001.lean#L201) · [第 58 条 · 罚款区间](条文补录001.lean#L214) · [第 59 条 · 罚款区间](条文补录001.lean#L227) · [第 60 条 · 罚款区间](条文补录001.lean#L240) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 62 条 · 何时开始施行](条文补录001.lean#L253) |
| [洛阳市保护和奖励维护社会治安见义勇为人员条例](原文/洛阳市保护和奖励维护社会治安见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af) | 19 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 完整前件与适用依据分支](条文补录14807.lean#L28) · [第 4 条 · 指定主体实际经办的核对](条文补录14818.lean#L27) · [第 5 条 · 限定方式与履行义务](条文补录14831.lean#L62) · [第 6 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L54) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 8 条 · 适用语境与选择办理](条文补录14831.lean#L79) · [第 9 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L10) · [第 10 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [11](洛阳市保护和奖励维护社会治安见义勇为人员条例.lean#L11) · [第 12 条 · 指定主体实际经办的核对](条文补录14818.lean#L44) · [第 13 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L75) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 15 条 · 适用语境与履行义务](条文补录14831.lean#L96) · [16](洛阳市保护和奖励维护社会治安见义勇为人员条例.lean#L37) · [第 17 条 · 处分对象及认定核对](条文补录14808.lean#L29) · [第 18 条 · 参照依据与可比性记录](条文补录14815.lean#L42) · [第 19 条 · 何时开始施行](条文补录14402.lean#L31) |
| [洛阳市停车管理条例](原文/洛阳市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L251) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 支持事项](条文补录1501.lean#L96) · [第 8 条 · 义务](行为规范001.lean#L255) · [第 9 条 · 分句条件义务](条文补录601.lean#L92) · [第 10 条 · 义务](行为规范001.lean#L259) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 12 条 · 鼓励事项](条文补录1501.lean#L110) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 14 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 15 条 · 办理程度核对](条文补录2501.lean#L39) · [第 16 条 · 层级履行核对](条文补录4701.lean#L28) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 18 条 · 标准规范核对](条文补录1401.lean#L52) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 20 条 · 及时办理](条文补录1201.lean#L65) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L42) · [22](洛阳市停车管理条例.lean#L16) · [第 23 条 · 提前量](条文补录101.lean#L109) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L263) · [第 26 条 · 分项义务](条文补录301.lean#L155) · [第 27 条 · 直接负责事项](条文补录801.lean#L116) · [第 28 条 · 分项义务](条文补录301.lean#L176) · [第 29 条 · 分项义务](条文补录301.lean#L196) · [第 30 条 · 分项禁止](条文补录301.lean#L216) · [第 31 条 · 条件许可行为](条文补录901.lean#L64) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 36 条 · 义务](行为规范001.lean#L267) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 38 条 · 法律法规转致](条文补录1001.lean#L130) · [第 39 条 · 罚款区间](条文补录001.lean#L266) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 罚款区间](条文补录001.lean#L279) · [第 42 条 · 罚款区间](条文补录001.lean#L293) · [第 43 条 · 罚款区间](条文补录001.lean#L306) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 45 条 · 何时开始施行](条文补录001.lean#L319) |
| [洛阳市关林保护条例](原文/洛阳市关林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L285) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 鼓励事项](条文补录1501.lean#L138) · [第 7 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 8 条 · 禁止行为](条文补录001.lean#L373) · [9](洛阳市关林保护条例.lean#L11) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 11 条 · 义务](行为规范001.lean#L289) · [第 12 条 · 主体权利行使](条文补录901.lean#L77) · [第 13 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 14 条 · 并列两项任务](条文补录1101.lean#L78) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 并列两项任务](条文补录1101.lean#L91) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 18 条 · 并列三项任务](条文补录1101.lean#L104) · [第 19 条 · 罚款区间](条文补录001.lean#L393) · [第 20 条 · 罚款区间](条文补录001.lean#L409) · [第 21 条 · 罚款区间](数值规则.lean#L109) · [第 22 条 · 罚款区间](条文补录001.lean#L423) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 24 条 · 法律法规转致](条文补录1001.lean#L182) · [第 25 条 · 何时开始施行](条文补录001.lean#L436) |
| [洛阳市养犬管理条例](原文/洛阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域及另有规定](条文补录301.lean#L286) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 主体许可行为](条文补录901.lean#L90) · [第 8 条 · 明示途径核对](条文补录2701.lean#L25) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L105) · [10](洛阳市养犬管理条例.lean#L11) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 12 条 · 分项义务](条文补录301.lean#L305) · [第 13 条 · 全部条件](条文补录001.lean#L449) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 15 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 16 条 · 分项义务](条文补录301.lean#L326) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 数量上限](条文补录101.lean#L134) · [第 20 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 21 条 · 并列义务](条文补录401.lean#L210) · [第 22 条 · 任一情形](条文补录001.lean#L468) · [第 23 条 · 罚款区间](数值规则.lean#L122) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 25 条 · 法律法规转致](条文补录1001.lean#L208) · [第 26 条 · 何时开始施行](条文补录14201.lean#L98) |
| [洛阳市历史文化名城保护条例](原文/洛阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14830.lean#L11) · [第 3 条 · 完整前件与适用依据分支](条文补录14807.lean#L45) · [第 4 条 · 同一义务下的连续要求记录](条文补录14802.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14818.lean#L61) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 8 条 · 并列主体的权利行使](条文补录14824.lean#L11) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 指定主体实际经办的核对](条文补录14818.lean#L78) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 并列行为核对](条文补录2301.lean#L96) · [第 13 条 · 义务](行为规范001.lean#L296) · [第 14 条 · 计量要求的包含式下限](条文补录14817.lean#L11) · [15](洛阳市历史文化名城保护条例.lean#L11) · [第 16 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L96) · [第 17 条 · 直接负责事项](条文补录801.lean#L191) · [第 18 条 · 并列行为核对](条文补录2301.lean#L110) · [19](洛阳市历史文化名城保护条例.lean#L30) · [第 20 条 · 分句条件禁止](条文补录601.lean#L118) · [第 21 条 · 周期办理](条文补录1201.lean#L78) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 23 条 · 特定区域内外与界线核定](条文补录31601.lean#L8) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 25 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 29 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L117) · [第 30 条 · 完整前件与适用依据分支](条文补录14401.lean#L11) · [第 31 条 · 适用语境与履行义务](条文补录14831.lean#L113) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 33 条 · 义务](行为规范001.lean#L300) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 35 条 · 所列节点之后的承办核对](条文补录10601.lean#L80) · [第 36 条 · 同一义务下的连续要求记录](条文补录14802.lean#L28) · [第 37 条 · 层级履行核对](条文补录4701.lean#L43) · [第 38 条 · 对字限定与同案行为核对](条文补录14805.lean#L11) · [第 39 条 · 鼓励事项](条文补录1501.lean#L166) · [第 40 条 · 完整前件与应办分支](条文补录14807.lean#L62) · [第 41 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 42 条 · 法律法规转致](条文补录1001.lean#L221) · [第 43 条 · 罚款区间](条文补录001.lean#L489) · [第 44 条 · 罚款区间](数值规则.lean#L138) · [第 45 条 · 罚款区间](条文补录001.lean#L502) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 48 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 49 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 50 条 · 何时开始施行](条文补录001.lean#L515) |
| [洛阳市县乡公路养护管理条例](原文/洛阳市县乡公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 清单职责适用](条文补录2001.lean#L13) · [第 8 条 · 清单职责适用](条文补录2001.lean#L27) · [第 9 条 · 清单职责适用](条文补录2001.lean#L41) · [第 10 条 · 清单职责适用](条文补录2001.lean#L55) · [第 11 条 · 办理管理主体](条文补录2201.lean#L90) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 13 条 · 禁止事项正反记录核对](条文补录9701.lean#L112) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 16 条 · 组织实施主体](条文补录2201.lean#L103) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [19](洛阳市县乡公路养护管理条例.lean#L11) · [第 20 条 · 组织实施主体](条文补录2201.lean#L116) · [第 21 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 22 条 · 禁止行为](条文补录001.lean#L528) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 24 条 · 责令改正主体](条文补录2201.lean#L129) · [第 25 条 · 限期指令核对](条文补录2601.lean#L26) · [第 26 条 · 责令改正主体](条文补录2201.lean#L142) · [第 27 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 28 条 · 罚款区间](数值规则.lean#L151) · [第 29 条 · 罚款区间](条文补录001.lean#L550) · [第 30 条 · 罚款区间](条文补录001.lean#L563) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 32 条 · 何时开始施行](条文补录14201.lean#L112) |
| [洛阳市城市中小学校幼儿园规划建设管理条例](原文/洛阳市城市中小学校幼儿园规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L47) · [第 2 条 · 释义的正向归入](条文补录21201.lean#L34) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 机构身份与应办事项记录](条文补录14819.lean#L46) · [第 5 条 · 并列原则核对](条文补录1401.lean#L104) · [第 6 条 · 指定主体实际经办的核对](条文补录14818.lean#L95) · [第 7 条 · 指定主体实际经办的核对](条文补录14818.lean#L112) · [8](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L11) · [第 9 条 · 同句分段核对义务与义务](条文补录14822.lean#L48) · [10](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L38) · [第 11 条 · 适用语境与履行义务](条文补录14831.lean#L130) · [第 12 条 · 机构身份与应办事项记录](条文补录14819.lean#L64) · [第 13 条 · 指定主体实际经办的核对](条文补录14818.lean#L129) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 前件与履行记录](条文补录14809.lean#L48) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L19) · [19](洛阳市城市中小学校幼儿园规划建设管理条例.lean#L55) · [第 20 条 · 责令事项及前提核对](条文补录14808.lean#L47) · [第 21 条 · 责令事项及前提核对](条文补录14808.lean#L65) · [第 22 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 23 条 · 明示承办与办理环节](条文补录14804.lean#L10) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 25 条 · 何时开始施行](条文补录14402.lean#L45) |
| [洛阳市城市河渠管理条例](原文/洛阳市城市河渠管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a) | 36 | [1](洛阳市城市河渠管理条例.lean#L11) · [第 2 条 · 明确事项核对](条文补录3001.lean#L38) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [6](洛阳市城市河渠管理条例.lean#L26) · [第 7 条 · 办理管理主体](条文补录2201.lean#L207) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 9 条 · 加强工作](条文补录1701.lean#L142) · [第 10 条 · 结合关系核对](条文补录2701.lean#L51) · [第 11 条 · 义务](行为规范001.lean#L376) · [第 12 条 · 规划方案核对](条文补录1401.lean#L169) · [第 13 条 · 明确事项核对](条文补录3001.lean#L51) · [第 14 条 · 条件义务](条文补录401.lean#L392) · [第 15 条 · 规划方案核对](条文补录1401.lean#L182) · [第 16 条 · 义务限定核对·原则要求](条文补录10001.lean#L75) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 18 条 · 条件义务](条文补录401.lean#L405) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 20 条 · 义务](行为规范001.lean#L380) · [第 21 条 · 加强工作](条文补录1701.lean#L155) · [第 22 条 · 周期办理](条文补录1201.lean#L156) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 25 条 · 分句条件义务](条文补录601.lean#L261) · [第 26 条 · 加强工作](条文补录1701.lean#L168) · [第 27 条 · 禁止行为](条文补录001.lean#L800) · [28](洛阳市城市河渠管理条例.lean#L41) · [第 29 条 · 主体权利行使](条文补录901.lean#L116) · [第 30 条 · 表彰适用对象核对](条文补录4801.lean#L42) · [第 31 条 · 责任转致核对](条文补录3301.lean#L68) · [第 32 条 · 罚款区间](数值规则.lean#L218) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L286) · [34](洛阳市城市河渠管理条例.lean#L57) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 36 条 · 何时开始施行](条文补录14201.lean#L182) |
| [洛阳市城市绿线管理条例](原文/洛阳市城市绿线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 义务](行为规范001.lean#L418) · [4](洛阳市城市绿线管理条例.lean#L11) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 7 条 · 期限余量](数值规则.lean#L254) · [第 8 条 · 阶段禁止](条文补录501.lean#L132) · [第 9 条 · 普遍禁止](条文补录701.lean#L92) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 14 条 · 义务](行为规范001.lean#L422) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 16 条 · 罚款上限](条文补录101.lean#L329) · [第 17 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 18 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 19 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 20 条 · 何时开始施行](条文补录001.lean#L949) |
| [洛阳市夏玉米制种管理条例](原文/洛阳市夏玉米制种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L102) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 4 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [5](洛阳市夏玉米制种管理条例.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [7](洛阳市夏玉米制种管理条例.lean#L117) · [8](洛阳市夏玉米制种管理条例.lean#L72) · [9](洛阳市夏玉米制种管理条例.lean#L82) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [12](洛阳市夏玉米制种管理条例.lean#L39) · [第 13 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [14](洛阳市夏玉米制种管理条例.lean#L92) · [第 15 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L138) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L281) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 18 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L29) · [第 19 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 20 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 21 条 · 责令改正主体](条文补录2201.lean#L220) · [第 22 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 23 条 · 何时开始施行](条文补录14201.lean#L210) |
| [洛阳市政府投资项目管理条例](原文/洛阳市政府投资项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [3](洛阳市政府投资项目管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 分项义务](条文补录301.lean#L447) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 9 条 · 阶段义务](条文补录501.lean#L184) · [第 10 条 · 分句条件义务](条文补录601.lean#L365) · [第 11 条 · 义务](行为规范001.lean#L26) · [第 12 条 · 分项义务](条文补录301.lean#L465) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 17 条 · 编制文件](条文补录1601.lean#L142) · [第 18 条 · 条件义务](条文补录401.lean#L522) · [第 19 条 · 签署事项核对](条文补录3001.lean#L64) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 22 条 · 阶段义务](条文补录501.lean#L197) · [第 23 条 · 条件禁止](条文补录401.lean#L535) · [第 24 条 · 并列义务](条文补录401.lean#L548) · [第 25 条 · 义务](行为规范001.lean#L30) · [第 26 条 · 层级履行核对](条文补录4701.lean#L118) · [第 27 条 · 周期办理](条文补录1201.lean#L286) · [第 28 条 · 直接负责事项](条文补录801.lean#L296) · [第 29 条 · 阶段义务](条文补录501.lean#L210) · [第 30 条 · 义务](行为规范001.lean#L34) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 33 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 35 条 · 可选行为及其限定核对](条文补录7601.lean#L284) · [第 36 条 · 何时开始施行](条文补录14201.lean#L252) |
| [洛阳市旅游条例](原文/洛阳市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0) | 48 | [1](洛阳市旅游条例.lean#L11) · [2](洛阳市旅游条例.lean#L26) · [3](洛阳市旅游条例.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [5](洛阳市旅游条例.lean#L56) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L116) · [7](洛阳市旅游条例.lean#L71) · [8](洛阳市旅游条例.lean#L87) · [9](洛阳市旅游条例.lean#L102) · [10](洛阳市旅游条例.lean#L119) · [第 11 条 · 义务](行为规范001.lean#L506) · [第 12 条 · 规定要求核对](条文补录1401.lean#L221) · [13](洛阳市旅游条例.lean#L135) · [第 14 条 · 义务](行为规范001.lean#L510) · [15](洛阳市旅游条例.lean#L150) · [16](洛阳市旅游条例.lean#L165) · [17](洛阳市旅游条例.lean#L181) · [18](洛阳市旅游条例.lean#L197) · [19](洛阳市旅游条例.lean#L214) · [第 20 条 · 义务](行为规范001.lean#L514) · [21](洛阳市旅游条例.lean#L229) · [22](洛阳市旅游条例.lean#L249) · [23](洛阳市旅游条例.lean#L265) · [第 24 条 · 及时办理](条文补录1201.lean#L299) · [25](洛阳市旅游条例.lean#L282) · [26](洛阳市旅游条例.lean#L298) · [27](洛阳市旅游条例.lean#L316) · [第 28 条 · 两项禁止](条文补录601.lean#L378) · [29](洛阳市旅游条例.lean#L333) · [30](洛阳市旅游条例.lean#L349) · [31](洛阳市旅游条例.lean#L365) · [32](洛阳市旅游条例.lean#L381) · [33](洛阳市旅游条例.lean#L396) · [34](洛阳市旅游条例.lean#L411) · [35](洛阳市旅游条例.lean#L433) · [36](洛阳市旅游条例.lean#L454) · [37](洛阳市旅游条例.lean#L474) · [38](洛阳市旅游条例.lean#L490) · [39](洛阳市旅游条例.lean#L505) · [第 40 条 · 期限余量](数值规则.lean#L314) · [第 41 条 · 义务](行为规范001.lean#L518) · [42](洛阳市旅游条例.lean#L520) · [43](洛阳市旅游条例.lean#L535) · [44](洛阳市旅游条例.lean#L548) · [第 45 条 · 罚款区间](条文补录001.lean#L1128) · [第 46 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [47](洛阳市旅游条例.lean#L561) · [第 48 条 · 何时开始施行](条文补录14201.lean#L266) |
| [洛阳市村级道路管理养护条例](原文/洛阳市村级道路管理养护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L485) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 并列义务](条文补录401.lean#L561) · [第 6 条 · 分项义务](条文补录301.lean#L501) · [第 7 条 · 分项义务](条文补录301.lean#L520) · [第 8 条 · 分项义务](条文补录301.lean#L542) · [第 9 条 · 分项义务](条文补录301.lean#L562) · [第 10 条 · 分项义务](条文补录301.lean#L582) · [第 11 条 · 义务](行为规范001.lean#L525) · [第 12 条 · 鼓励事项](条文补录1501.lean#L194) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 15 条 · 比例下限](条文补录101.lean#L381) · [16](洛阳市村级道路管理养护条例.lean#L11) · [第 17 条 · 禁止](行为规范001.lean#L529) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 19 条 · 义务](行为规范001.lean#L533) · [第 20 条 · 禁止行为](条文补录001.lean#L1141) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 22 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 23 条 · 罚款区间](数值规则.lean#L328) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 26 条 · 何时开始施行](条文补录14201.lean#L280) |
| [洛阳市森林公园管理条例](原文/洛阳市森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d) | 34 | [1](洛阳市森林公园管理条例.lean#L11) · [2](洛阳市森林公园管理条例.lean#L26) · [3](洛阳市森林公园管理条例.lean#L43) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L326) · [第 7 条 · 义务](行为规范001.lean#L41) · [8](洛阳市森林公园管理条例.lean#L58) · [9](洛阳市森林公园管理条例.lean#L73) · [10](洛阳市森林公园管理条例.lean#L88) · [11](洛阳市森林公园管理条例.lean#L107) · [12](洛阳市森林公园管理条例.lean#L126) · [13](洛阳市森林公园管理条例.lean#L139) · [14](洛阳市森林公园管理条例.lean#L154) · [15](洛阳市森林公园管理条例.lean#L169) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 17 条 · 义务](行为规范001.lean#L45) · [18](洛阳市森林公园管理条例.lean#L184) · [第 19 条 · 条件义务](条文补录401.lean#L574) · [第 20 条 · 义务](行为规范001.lean#L49) · [第 21 条 · 义务](行为规范001.lean#L53) · [第 22 条 · 决定审批主体](条文补录2201.lean#L272) · [23](洛阳市森林公园管理条例.lean#L202) · [24](洛阳市森林公园管理条例.lean#L218) · [25](洛阳市森林公园管理条例.lean#L234) · [第 26 条 · 义务](行为规范001.lean#L57) · [第 27 条 · 禁止](行为规范001.lean#L61) · [28](洛阳市森林公园管理条例.lean#L249) · [29](洛阳市森林公园管理条例.lean#L273) · [30](洛阳市森林公园管理条例.lean#L288) · [第 31 条 · 义务](行为规范001.lean#L65) · [32](洛阳市森林公园管理条例.lean#L303) · [33](洛阳市森林公园管理条例.lean#L325) · [第 34 条 · 何时开始施行](条文补录14201.lean#L294) |
| [洛阳市水资源条例](原文/洛阳市水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 4 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L551) · [第 7 条 · 义务](行为规范001.lean#L555) · [第 8 条 · 规定要求核对](条文补录1401.lean#L260) · [第 9 条 · 层级履行核对](条文补录4701.lean#L148) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 11 条 · 并列行为核对](条文补录2301.lean#L138) · [第 12 条 · 条件义务](条文补录401.lean#L587) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 15 条 · 并列行为核对](条文补录2301.lean#L152) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 17 条 · 层级履行核对](条文补录4701.lean#L163) · [第 18 条 · 标准规范核对](条文补录1401.lean#L273) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 20 条 · 义务与禁止](条文补录601.lean#L391) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 22 条 · 条件禁令分支核对](条文补录3701.lean#L152) · [第 23 条 · 义务](行为规范001.lean#L559) · [第 24 条 · 义务与禁止](条文补录601.lean#L404) · [第 25 条 · 分句条件义务](条文补录601.lean#L417) · [第 26 条 · 罚款区间](数值规则.lean#L342) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 28 条 · 责任转致核对](条文补录3301.lean#L124) · [29](洛阳市水资源条例.lean#L11) · [第 30 条 · 何时开始施行](条文补录14201.lean#L308) |
| [洛阳市汉魏故城保护条例](原文/洛阳市汉魏故城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [4](洛阳市汉魏故城保护条例.lean#L11) · [第 5 条 · 及时办理](条文补录1201.lean#L312) · [第 6 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 7 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L566) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 11 条 · 阶段义务](条文补录501.lean#L223) · [第 12 条 · 禁止行为](条文补录001.lean#L1175) · [第 13 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 14 条 · 义务](行为规范001.lean#L570) · [第 15 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 16 条 · 罚款区间](数值规则.lean#L357) · [第 17 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 18 条 · 何时开始施行](条文补录14201.lean#L322) |
| [洛阳市洛阳牡丹保护与发展条例](原文/洛阳市洛阳牡丹保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 加强工作](条文补录1701.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范001.lean#L683) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 11 条 · 义务](行为规范001.lean#L687) · [12](洛阳市洛阳牡丹保护与发展条例.lean#L11) · [第 13 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 14 条 · 加强工作](条文补录1701.lean#L207) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L325) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 20 条 · 并列三项任务](条文补录1101.lean#L169) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 23 条 · 并列三项任务](条文补录1101.lean#L182) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 26 条 · 义务](行为规范001.lean#L691) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 28 条 · 层级履行核对](条文补录4701.lean#L193) · [第 29 条 · 义务](行为规范001.lean#L695) · [第 30 条 · 鼓励事项](条文补录1501.lean#L236) · [第 31 条 · 义务](行为规范001.lean#L699) · [第 32 条 · 义务](行为规范001.lean#L703) · [第 33 条 · 义务](行为规范001.lean#L707) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L265) · [35](洛阳市洛阳牡丹保护与发展条例.lean#L25) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 38 条 · 完整前件与应办分支](条文补录13201.lean#L28) · [第 39 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 40 条 · 阶段义务](条文补录501.lean#L249) · [41](洛阳市洛阳牡丹保护与发展条例.lean#L39) · [第 42 条 · 义务](行为规范001.lean#L711) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 44 条 · 逐年办理](条文补录1201.lean#L325) · [第 45 条 · 法律法规转致](条文补录1001.lean#L442) · [第 46 条 · 罚款区间](数值规则.lean#L394) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 48 条 · 何时开始施行](条文补录001.lean#L1217) |
| [洛阳市湿地保护条例](原文/洛阳市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 4 条 · 并列原则核对](条文补录1401.lean#L299) · [第 5 条 · 加强工作](条文补录1701.lean#L220) · [第 6 条 · 职责分工事项](条文补录801.lean#L401) · [第 7 条 · 主体许可行为](条文补录901.lean#L155) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 10 条 · 并列三项任务](条文补录1101.lean#L195) · [第 11 条 · 公示公开要求](条文补录2401.lean#L50) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 13 条 · 明确事项核对](条文补录3001.lean#L77) · [第 14 条 · 比例下限](条文补录101.lean#L400) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 17 条 · 普遍禁止](条文补录701.lean#L131) · [第 18 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 19 条 · 普遍禁止](条文补录701.lean#L144) · [第 20 条 · 分项禁止](条文补录301.lean#L707) · [第 21 条 · 并列三项任务](条文补录1101.lean#L208) · [第 22 条 · 可选办理方式](条文补录3101.lean#L110) · [第 23 条 · 须事先取得批准](条文补录1301.lean#L338) · [24](洛阳市湿地保护条例.lean#L11) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 28 条 · 并列义务](条文补录401.lean#L652) · [第 29 条 · 层级履行核对](条文补录4701.lean#L208) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 32 条 · 组织活动](条文补录1701.lean#L233) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 34 条 · 责任转致核对](条文补录3301.lean#L138) · [第 35 条 · 罚款区间](数值规则.lean#L407) · [第 36 条 · 任一情形](条文补录001.lean#L1230) · [第 37 条 · 列举行为处分核对](条文补录3401.lean#L68) · [38](洛阳市湿地保护条例.lean#L22) · [第 39 条 · 何时开始施行](条文补录14201.lean#L364) |
| [洛阳市燃气管理条例](原文/洛阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L735) · [3](洛阳市燃气管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 加强工作](条文补录1701.lean#L246) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 7 条 · 依规办理核对](条文补录3801.lean#L110) · [第 8 条 · 并列行为核对](条文补录2301.lean#L180) · [第 9 条 · 并列依据核对](条文补录2301.lean#L194) · [第 10 条 · 日数余量](条文补录001.lean#L1245) · [第 11 条 · 会同办理](条文补录1201.lean#L338) · [第 12 条 · 公示公开要求](条文补录2401.lean#L63) · [第 13 条 · 并列原则核对](条文补录1401.lean#L312) · [第 14 条 · 工作日数余量](条文补录001.lean#L1259) · [第 15 条 · 任一情形](条文补录001.lean#L1278) · [第 16 条 · 分项义务](条文补录301.lean#L751) · [第 17 条 · 禁止行为](条文补录001.lean#L1294) · [第 18 条 · 提前量](条文补录101.lean#L417) · [第 19 条 · 分项义务](条文补录301.lean#L772) · [第 20 条 · 分项义务](条文补录301.lean#L797) · [第 21 条 · 义务](行为规范001.lean#L718) · [第 22 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L722) · [第 24 条 · 任一情形](条文补录001.lean#L1314) · [第 25 条 · 义务](行为规范001.lean#L726) · [第 26 条 · 条件许可行为](条文补录901.lean#L168) · [第 27 条 · 期限余量](数值规则.lean#L420) · [第 28 条 · 并列行为核对](条文补录2301.lean#L208) · [第 29 条 · 禁止行为](条文补录001.lean#L1335) · [第 30 条 · 鼓励事项](条文补录1501.lean#L278) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 32 条 · 义务](行为规范001.lean#L730) · [第 33 条 · 义务](行为规范001.lean#L734) · [第 34 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 36 条 · 义务](行为规范001.lean#L738) · [第 37 条 · 按引导语核对前两项义务](条文补录16301.lean#L232) · [第 38 条 · 义务](行为规范001.lean#L742) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 40 条 · 罚款区间](条文补录001.lean#L1355) · [第 41 条 · 罚款区间](条文补录001.lean#L1368) · [第 42 条 · 罚款区间](条文补录001.lean#L1381) · [第 43 条 · 罚款上限](条文补录101.lean#L435) · [第 44 条 · 罚款区间](条文补录001.lean#L1394) · [第 45 条 · 罚款区间](条文补录001.lean#L1407) · [46](洛阳市燃气管理条例.lean#L27) · [第 47 条 · 单独分句中的选择办理](条文补录16401.lean#L119) · [第 48 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 49 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 50 条 · 何时开始施行](条文补录14201.lean#L378) |
| [洛阳市矿产资源管理办法](原文/洛阳市矿产资源管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L65) · [第 2 条 · 适用语境与履行义务](条文补录14831.lean#L164) · [第 3 条 · 机构身份与职责记录](条文补录14819.lean#L82) · [第 4 条 · 机构身份与应办事项记录](条文补录14819.lean#L100) · [第 5 条 · 指定主体实际经办的核对](条文补录14818.lean#L146) · [第 6 条 · 义务限定核对·依据或标准](条文补录14825.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L118) · [8](洛阳市矿产资源管理办法.lean#L11) · [第 9 条 · 义务限定核对·依据或标准](条文补录14825.lean#L33) · [第 10 条 · 义务](行为规范001.lean#L122) · [第 11 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 12 条 · 义务](行为规范001.lean#L126) · [第 13 条 · 适用语境与履行义务](条文补录14831.lean#L181) · [第 14 条 · 制度运行与推行核对](条文补录14816.lean#L11) · [第 15 条 · 备案报送路径与载明机关](条文补录14812.lean#L10) · [第 16 条 · 正向行为及其限定核对](条文补录14826.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L130) · [第 18 条 · 义务](行为规范001.lean#L134) · [第 19 条 · 经准许或通过后的事项时序](条文补录14827.lean#L12) · [第 20 条 · 适用语境与禁止行为](条文补录14831.lean#L198) · [第 21 条 · 指定主体共同办理的核对](条文补录14818.lean#L163) · [22](洛阳市矿产资源管理办法.lean#L28) · [第 23 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L130) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14806.lean#L12) · [第 25 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 26 条 · 可选行为记录](条文补录14820.lean#L12) · [第 27 条 · 可选行为记录](条文补录14820.lean#L31) · [第 28 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L65) · [第 29 条 · 完整前件与指定办理分支](条文补录14807.lean#L79) · [第 30 条 · 列举首项与共同条件之按项核对可选方式](条文补录18701.lean#L159) · [第 31 条 · 同句分段核对可选行为与可选行为](条文补录14822.lean#L66) · [第 32 条 · 义务中的两个备选分支](条文补录14821.lean#L12) · [第 33 条 · 刑事责任分支](条文补录14829.lean#L26) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 36 条 · 何时开始施行](条文补录14201.lean#L406) |
| [洛阳市社会团体登记管理办法](原文/洛阳市社会团体登记管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [3](洛阳市社会团体登记管理办法.lean#L11) · [4](洛阳市社会团体登记管理办法.lean#L31) · [第 5 条 · 法律行政法规转致](条文补录1001.lean#L481) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 7 条 · 办理管理主体](条文补录2201.lean#L285) · [第 8 条 · 期限余量](数值规则.lean#L433) · [第 9 条 · 日数余量](条文补录001.lean#L1421) · [第 10 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 11 条 · 清单义务适用](条文补录2001.lean#L83) · [第 12 条 · 分项义务](条文补录301.lean#L818) · [第 13 条 · 分项义务](条文补录301.lean#L836) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [第 15 条 · 列举情形之一](条文补录301.lean#L856) · [第 16 条 · 前件和对应事项之同时办理](条文补录19501.lean#L62) · [第 17 条 · 任一情形](条文补录001.lean#L1435) · [第 18 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 19 条 · 任一情形](条文补录001.lean#L1451) · [第 20 条 · 倍数罚款](条文补录101.lean#L446) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L147) · [第 22 条 · 任一情形](条文补录001.lean#L1466) · [第 23 条 · 完整前件与指定办理分支](条文补录14807.lean#L96) · [第 24 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L165) · [25](洛阳市社会团体登记管理办法.lean#L44) · [第 26 条 · 追责前提及认定核对](条文补录13701.lean#L65) · [第 27 条 · 何时开始施行](条文补录14201.lean#L420) |
| [洛阳市科学技术进步条例](原文/洛阳市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L881) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 义务](行为规范001.lean#L141) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 9 条 · 并列两项任务](条文补录1101.lean#L221) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L293) · [11](洛阳市科学技术进步条例.lean#L11) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 13 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 14 条 · 主体许可行为](条文补录901.lean#L181) · [第 15 条 · 并列两项任务](条文补录1101.lean#L234) · [第 16 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 17 条 · 并列五项任务](条文补录1101.lean#L247) · [第 18 条 · 层级履行核对](条文补录4701.lean#L223) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 21 条 · 社会公开](条文补录1201.lean#L351) · [第 22 条 · 制定文件](条文补录1601.lean#L220) · [第 23 条 · 义务](行为规范001.lean#L145) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 25 条 · 支持事项](条文补录1501.lean#L292) · [第 26 条 · 并列三项任务](条文补录1101.lean#L260) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 29 条 · 后续时点下的可选路径记录](条文补录12301.lean#L13) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 34 条 · 并列三项任务](条文补录1101.lean#L273) · [第 35 条 · 可选办理方式](条文补录3101.lean#L124) · [第 36 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 38 条 · 鼓励事项](条文补录1501.lean#L306) · [第 39 条 · 会同办理](条文补录1201.lean#L364) · [第 40 条 · 并列两项任务](条文补录1101.lean#L286) · [第 41 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 46 条 · 何时开始施行](条文补录14201.lean#L434) |
| [洛阳市节约用水条例](原文/洛阳市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L897) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 加强工作](条文补录1701.lean#L259) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 8 条 · 制定文件](条文补录1601.lean#L272) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 13 条 · 期限余量](数值规则.lean#L447) · [第 14 条 · 条件禁止](条文补录401.lean#L678) · [第 15 条 · 义务](行为规范001.lean#L749) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 17 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L753) · [19](洛阳市节约用水条例.lean#L11) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 22 条 · 加强工作](条文补录1701.lean#L272) · [第 23 条 · 日数余量](条文补录001.lean#L1482) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 25 条 · 制定文件](条文补录1601.lean#L298) · [第 26 条 · 条件禁止](条文补录401.lean#L691) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L117) · [第 29 条 · 普遍禁止](条文补录701.lean#L170) · [第 30 条 · 义务](行为规范001.lean#L757) · [第 31 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 32 条 · 条件义务](条文补录401.lean#L704) · [第 33 条 · 义务](行为规范001.lean#L761) · [第 34 条 · 义务](行为规范001.lean#L765) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 36 条 · 层级履行核对](条文补录4701.lean#L238) · [第 37 条 · 层级履行核对](条文补录4701.lean#L253) · [第 38 条 · 并列行为核对](条文补录2301.lean#L222) · [第 39 条 · 制定文件](条文补录1601.lean#L311) · [第 40 条 · 层级履行核对](条文补录4701.lean#L268) · [第 41 条 · 法律法规转致](条文补录1001.lean#L520) · [第 42 条 · 罚款区间](条文补录001.lean#L1495) · [第 43 条 · 罚款区间](条文补录001.lean#L1508) · [第 44 条 · 罚款区间](条文补录001.lean#L1522) · [第 45 条 · 罚款区间](条文补录001.lean#L1537) · [第 46 条 · 列举行为行政处分核对](条文补录3401.lean#L82) · [第 47 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 48 条 · 何时开始施行](条文补录14201.lean#L448) |
| [洛阳市道路交通安全条例](原文/洛阳市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 层级履行核对](条文补录4701.lean#L283) · [第 4 条 · 可选决策程序](条文补录3101.lean#L138) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [6](洛阳市道路交通安全条例.lean#L11) · [第 7 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 8 条 · 工作日数余量](条文补录001.lean#L1550) · [第 9 条 · 阶段义务](条文补录501.lean#L262) · [第 10 条 · 分句条件义务](条文补录601.lean#L443) · [第 11 条 · 阶段义务](条文补录501.lean#L275) · [第 12 条 · 工作日数余量](条文补录001.lean#L1565) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L364) · [第 14 条 · 标准规范核对](条文补录1401.lean#L338) · [第 15 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 16 条 · 日数余量](条文补录001.lean#L1580) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L137) · [第 18 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [20](洛阳市道路交通安全条例.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L772) · [第 22 条 · 期限余量](数值规则.lean#L461) · [第 23 条 · 阶段义务](条文补录501.lean#L288) · [第 24 条 · 阶段义务](条文补录501.lean#L301) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 27 条 · 分项义务](条文补录301.lean#L913) · [28](洛阳市道路交通安全条例.lean#L49) · [第 29 条 · 阶段义务](条文补录501.lean#L314) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L266) · [第 31 条 · 条件义务](条文补录401.lean#L717) · [第 32 条 · 并列义务](条文补录401.lean#L730) · [第 33 条 · 义务](行为规范001.lean#L776) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 35 条 · 义务与禁止](条文补录601.lean#L482) · [第 36 条 · 阶段义务](条文补录501.lean#L327) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 38 条 · 分句条件义务](条文补录601.lean#L495) · [第 39 条 · 条件义务](条文补录401.lean#L743) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 41 条 · 义务](行为规范001.lean#L780) · [第 42 条 · 义务](行为规范001.lean#L784) · [第 43 条 · 任一情形](条文补录001.lean#L1593) · [第 44 条 · 任一情形](条文补录001.lean#L1616) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 46 条 · 义务](行为规范001.lean#L788) · [第 47 条 · 条件义务](条文补录401.lean#L756) · [第 48 条 · 义务](行为规范001.lean#L792) · [第 49 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L164) · [第 50 条 · 罚款区间](条文补录001.lean#L1634) · [第 51 条 · 罚款区间](条文补录001.lean#L1647) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 53 条 · 罚款上限](条文补录101.lean#L466) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 55 条 · 罚款区间](条文补录001.lean#L1660) · [第 56 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 57 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 58 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L137) · [第 59 条 · 何时开始施行](条文补录14201.lean#L462) |
| [洛阳市邙山陵墓群保护条例](原文/洛阳市邙山陵墓群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L166) · [4](洛阳市邙山陵墓群保护条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L799) · [第 6 条 · 义务](行为规范001.lean#L803) · [第 7 条 · 义务](行为规范001.lean#L807) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 11 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 12 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 13 条 · 义务](行为规范001.lean#L811) · [第 14 条 · 禁止行为](条文补录001.lean#L1674) · [15](洛阳市邙山陵墓群保护条例.lean#L26) · [第 16 条 · 阶段义务](条文补录501.lean#L340) · [第 17 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 18 条 · 阶段义务](条文补录501.lean#L353) · [第 19 条 · 义务](行为规范001.lean#L815) · [第 20 条 · 罚款区间](数值规则.lean#L474) · [第 21 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 22 条 · 何时开始施行](条文补录14201.lean#L476) |
| [洛阳市隋唐洛阳城遗址保护条例](原文/洛阳市隋唐洛阳城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac) | 21 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [5](洛阳市隋唐洛阳城遗址保护条例.lean#L11) · [第 6 条 · 及时办理](条文补录1201.lean#L390) · [第 7 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 8 条 · 完整前件与适用依据分支](条文补录13201.lean#L96) · [第 9 条 · 义务](行为规范001.lean#L849) · [第 10 条 · 义务](行为规范001.lean#L853) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L508) · [第 13 条 · 禁止行为](条文补录001.lean#L1721) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 15 条 · 阶段义务](条文补录501.lean#L366) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 17 条 · 义务](行为规范001.lean#L857) · [第 18 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L117) · [第 19 条 · 罚款区间](数值规则.lean#L506) · [第 20 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 21 条 · 何时开始施行](条文补录14201.lean#L504) |
| [洛阳市集中供热条例](原文/洛阳市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14810.lean#L83) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 机构身份与职责记录](条文补录14819.lean#L118) · [第 5 条 · 机构身份与应办事项记录](条文补录14819.lean#L136) · [6](洛阳市集中供热条例.lean#L11) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 8 条 · 机构身份与应办事项记录](条文补录14819.lean#L154) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 10 条 · 主语或事项与履行记录](条文补录14809.lean#L102) · [第 11 条 · 机构身份与应办事项记录](条文补录14819.lean#L172) · [12](洛阳市集中供热条例.lean#L38) · [第 13 条 · 并列行为核对](条文补录2301.lean#L250) · [第 14 条 · 主语或事项与履行记录](条文补录14809.lean#L120) · [第 15 条 · 条件禁止](条文补录401.lean#L769) · [第 16 条 · 正向行为及其限定核对](条文补录14826.lean#L44) · [第 17 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 18 条 · 指定主体实际经办的核对](条文补录14818.lean#L180) · [第 19 条 · 指定主体实际经办的核对](条文补录14818.lean#L197) · [第 20 条 · 适用语境与履行义务](条文补录14831.lean#L215) · [第 21 条 · 两项禁止](条文补录601.lean#L521) · [第 22 条 · 机构身份与应办事项记录](条文补录14819.lean#L190) · [第 23 条 · 前件和对应事项之同时办理](条文补录19501.lean#L116) · [第 24 条 · 同句分段核对禁止与义务](条文补录14822.lean#L84) · [第 25 条 · 同句分段核对义务与禁止](条文补录14822.lean#L102) · [第 26 条 · 义务](行为规范001.lean#L864) · [第 27 条 · 同句分段核对义务与禁止](条文补录14822.lean#L120) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 30 条 · 限定方式与履行义务](条文补录14831.lean#L232) · [第 31 条 · 制定编制主体](条文补录2201.lean#L298) · [第 32 条 · 指定承办关系与权限](条文补录21501.lean#L9) · [第 33 条 · 并列行为核对](条文补录2301.lean#L264) · [第 34 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L48) · [第 35 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L180) · [第 36 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L155) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 38 条 · 指定事件之后的办理记录](条文补录14811.lean#L10) · [第 39 条 · 并列两项任务](条文补录1101.lean#L299) · [第 40 条 · 义务](行为规范001.lean#L868) · [第 41 条 · 义务](行为规范001.lean#L872) · [第 42 条 · 列举首项与共同条件之按项核对明列职责](条文补录18701.lean#L201) · [第 43 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L66) · [第 44 条 · 并列两项任务](条文补录1101.lean#L312) · [第 45 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L46) · [第 46 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 47 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 48 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L181) · [第 49 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L173) · [第 50 条 · 责令事项及前提核对](条文补录14808.lean#L83) · [第 51 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 52 条 · 何时开始施行](条文补录001.lean#L1742) |
| [洛阳市集会游行示威若干规定](原文/洛阳市集会游行示威若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 义务](行为规范001.lean#L879) · [4](洛阳市集会游行示威若干规定.lean#L11) · [第 5 条 · 任一情形](条文补录001.lean#L1755) · [第 6 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L62) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 8 条 · 条件义务](条文补录401.lean#L782) · [第 9 条 · 日数余量](条文补录001.lean#L1772) · [第 10 条 · 任一情形](条文补录001.lean#L1786) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 12 条 · 条件义务](条文补录401.lean#L795) · [第 13 条 · 期限余量](数值规则.lean#L525) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 15 条 · 禁止](行为规范001.lean#L883) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 18 条 · 任一情形](条文补录001.lean#L1803) · [第 19 条 · 经指定机关办理的程序前提](条文补录29201.lean#L26) · [20](洛阳市集会游行示威若干规定.lean#L61) · [第 21 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L233) · [22](洛阳市集会游行示威若干规定.lean#L34) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 24 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 29 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 30 条 · 办理管理主体](条文补录2201.lean#L311) · [第 31 条 · 何时开始施行](条文补录14201.lean#L518) |
| [洛阳市龙门石窟保护管理条例](原文/洛阳市龙门石窟保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582) | 31 | [1](洛阳市龙门石窟保护管理条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 3 条 · 并列原则核对](条文补录1401.lean#L364) · [第 4 条 · 职责分工事项](条文补录801.lean#L521) · [5](洛阳市龙门石窟保护管理条例.lean#L25) · [6](洛阳市龙门石窟保护管理条例.lean#L56) · [第 7 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 8 条 · 义务](行为规范001.lean#L901) · [第 9 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L132) · [第 10 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 11 条 · 分句条件义务](条文补录601.lean#L534) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 13 条 · 阶段义务](条文补录501.lean#L379) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 17 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 20 条 · 并列行为核对](条文补录2301.lean#L278) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 24 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 27 条 · 罚款区间](条文补录001.lean#L1819) · [第 28 条 · 罚款区间](数值规则.lean#L551) · [第 29 条 · 罚款区间](条文补录001.lean#L1838) · [30](洛阳市龙门石窟保护管理条例.lean#L71) · [第 31 条 · 何时开始施行](条文补录14201.lean#L549) |
| [洛阳市专利促进与保护条例](原文/洛阳市专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L152) · [第 7 条 · 义务](行为规范001.lean#L156) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 9 条 · 会同办理](条文补录1201.lean#L13) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 条件义务](条文补录401.lean#L28) · [第 13 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 鼓励事项](条文补录1501.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 18 条 · 两项禁止](条文补录601.lean#L14) · [第 19 条 · 义务](行为规范001.lean#L164) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 21 条 · 义务](行为规范001.lean#L168) · [第 22 条 · 义务](行为规范001.lean#L172) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 24 条 · 主体许可行为](条文补录901.lean#L25) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 26 条 · 条件义务](条文补录401.lean#L41) · [第 27 条 · 义务](行为规范001.lean#L176) · [第 28 条 · 另有约定例外核对](条文补录8001.lean#L11) · [第 29 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L180) · [第 31 条 · 义务](行为规范001.lean#L184) · [第 32 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 33 条 · 罚款区间](数值规则.lean#L11) · [第 34 条 · 同版引条前件](条文补录10201.lean#L12) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 36 条 · 何时开始施行](条文补录14201.lean#L14) |
| [洛阳市二里头遗址保护条例](原文/洛阳市二里头遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L191) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 办理管理主体](条文补录2201.lean#L51) · [第 8 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 9 条 · 征求职责核对](条文补录2801.lean#L26) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 禁止行为](条文补录001.lean#L66) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 并列三项任务](条文补录1101.lean#L13) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 20 条 · 办理程度核对](条文补录2501.lean#L26) · [第 21 条 · 罚款区间](数值规则.lean#L39) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 23 条 · 法律法规转致](条文补录1001.lean#L78) · [第 24 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 25 条 · 何时开始施行](条文补录14201.lean#L28) |
| [洛阳市公园和广场管理条例](原文/洛阳市公园和广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 明确事项核对](条文补录3001.lean#L12) · [第 8 条 · 规定要求核对](条文补录1401.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L274) · [第 10 条 · 规划方案核对](条文补录1401.lean#L78) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 12 条 · 直接负责事项](条文补录801.lean#L146) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 14 条 · 禁止](行为规范001.lean#L278) · [第 15 条 · 分项义务](条文补录301.lean#L240) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 17 条 · 提前量](条文补录101.lean#L122) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [第 20 条 · 条件义务](条文补录401.lean#L171) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 22 条 · 并列行为核对](条文补录2301.lean#L82) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 24 条 · 分项禁止](条文补录301.lean#L261) · [第 25 条 · 条件义务](条文补录401.lean#L184) · [第 26 条 · 责任转致核对](条文补录3301.lean#L40) · [第 27 条 · 罚款区间](数值规则.lean#L96) · [第 28 条 · 罚款区间](条文补录001.lean#L332) · [第 29 条 · 罚款区间](条文补录001.lean#L345) · [第 30 条 · 罚款区间](条文补录001.lean#L360) · [第 31 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 33 条 · 何时开始施行](条文补录14201.lean#L84) |
| [洛阳市古树名木保护条例](原文/洛阳市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L353) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 5 条 · 并列义务](条文补录401.lean#L223) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 周期办理](条文补录1201.lean#L91) · [第 8 条 · 鼓励事项](条文补录1501.lean#L180) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 并列义务](条文补录401.lean#L236) · [第 11 条 · 普遍禁止](条文补录701.lean#L40) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 13 条 · 禁止行为](条文补录001.lean#L576) · [第 14 条 · 分句条件义务](条文补录601.lean#L144) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [第 16 条 · 条件许可行为](条文补录901.lean#L103) · [第 17 条 · 明示前提的承办核对](条文补录10601.lean#L97) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 及时办理](条文补录1201.lean#L104) · [第 22 条 · 条件义务](条文补录401.lean#L262) · [第 23 条 · 罚款区间](数值规则.lean#L164) · [第 24 条 · 罚款区间](条文补录001.lean#L595) · [第 25 条 · 罚款区间](条文补录001.lean#L608) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 27 条 · 何时开始施行](条文补录14201.lean#L126) |
| [洛阳市城乡规划条例](原文/洛阳市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 各级职责](条文补录701.lean#L53) · [第 4 条 · 听取职责核对](条文补录2801.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 9 条 · 组织活动](条文补录1701.lean#L129) · [第 10 条 · 义务](行为规范001.lean#L307) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 13 条 · 一致关系核对](条文补录2701.lean#L38) · [第 14 条 · 分句条件义务](条文补录601.lean#L157) · [第 15 条 · 规划方案核对](条文补录1401.lean#L91) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 18 条 · 数量下限](条文补录101.lean#L145) · [第 19 条 · 分项义务](条文补录301.lean#L369) · [第 20 条 · 任一情形](条文补录001.lean#L622) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 22 条 · 数量下限](条文补录101.lean#L157) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 24 条 · 分句条件义务](条文补录601.lean#L170) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 26 条 · 分句条件义务](条文补录601.lean#L183) · [第 27 条 · 数量上限](条文补录101.lean#L172) · [第 28 条 · 条件义务](条文补录401.lean#L275) · [第 29 条 · 条件义务](条文补录401.lean#L288) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 31 条 · 数量上限](条文补录101.lean#L183) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 33 条 · 条件义务](条文补录401.lean#L301) · [第 34 条 · 数量上限](条文补录101.lean#L194) · [第 35 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 36 条 · 数量下限](条文补录101.lean#L206) · [第 37 条 · 条件义务](条文补录401.lean#L314) · [第 38 条 · 条件禁止](条文补录401.lean#L327) · [第 39 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 40 条 · 分句条件义务](条文补录601.lean#L196) · [第 41 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 43 条 · 日数余量](条文补录001.lean#L639) · [第 44 条 · 条件义务](条文补录401.lean#L340) · [第 45 条 · 数量上限](条文补录101.lean#L217) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 47 条 · 公示公开要求](条文补录2401.lean#L24) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 49 条 · 周期办理](条文补录1201.lean#L117) · [第 50 条 · 义务与禁止](条文补录601.lean#L209) · [第 51 条 · 义务](行为规范001.lean#L311) · [第 52 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 53 条 · 条件或办理时点对应的完整前件与禁止分支](条文补录17401.lean#L79) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 55 条 · 责任转致核对](条文补录3301.lean#L54) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 58 条 · 倍数罚款](条文补录101.lean#L228) · [第 59 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 60 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 61 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 62 条 · 任一情形](条文补录001.lean#L658) · [第 63 条 · 倍数罚款](条文补录101.lean#L246) · [第 64 条 · 罚款区间](条文补录001.lean#L674) · [第 65 条 · 期限余量](数值规则.lean#L177) · [第 66 条 · 数量下限](条文补录101.lean#L260) · [第 67 条 · 责令改正主体](条文补录2201.lean#L155) · [第 68 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 69 条 · 何时开始施行](条文补录14201.lean#L140) |
| [洛阳市城市公共交通条例](原文/洛阳市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 地域和事项](条文补录301.lean#L388) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 6 条 · 职责分工事项](条文补录801.lean#L236) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 10 条 · 分句条件义务](条文补录601.lean#L222) · [第 11 条 · 明确事项核对](条文补录3001.lean#L25) · [第 12 条 · 条件义务](条文补录401.lean#L353) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 义务](行为规范001.lean#L318) · [第 16 条 · 义务](行为规范001.lean#L322) · [第 17 条 · 禁止行为](条文补录001.lean#L687) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 19 条 · 标准规范核对](条文补录1401.lean#L117) · [第 20 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 22 条 · 全部条件](条文补录001.lean#L704) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 24 条 · 禁止](行为规范001.lean#L326) · [第 25 条 · 义务](行为规范001.lean#L330) · [第 26 条 · 提前量](条文补录101.lean#L271) · [第 27 条 · 规定要求核对](条文补录1401.lean#L130) · [第 28 条 · 组织实施主体](条文补录2201.lean#L168) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 30 条 · 义务](行为规范001.lean#L334) · [第 31 条 · 义务](行为规范001.lean#L338) · [第 32 条 · 分项义务](条文补录301.lean#L404) · [第 33 条 · 及时办理](条文补录1201.lean#L130) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L342) · [第 37 条 · 义务](行为规范001.lean#L346) · [第 38 条 · 义务](行为规范001.lean#L350) · [第 39 条 · 义务](行为规范001.lean#L354) · [第 40 条 · 期限余量](数值规则.lean#L191) · [第 41 条 · 义务](行为规范001.lean#L358) · [第 42 条 · 任一情形](条文补录001.lean#L720) · [第 43 条 · 罚款区间](条文补录001.lean#L736) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 47 条 · 何时开始施行](条文补录14201.lean#L154) |
| [洛阳市城市市容和环境卫生管理条例](原文/洛阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 5 条 · 依规办理核对](条文补录3801.lean#L54) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 9 条 · 决定审批主体](条文补录2201.lean#L181) · [第 10 条 · 直接负责事项](条文补录801.lean#L251) · [第 11 条 · 办理管理主体](条文补录2201.lean#L194) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 14 条 · 标准规范核对](条文补录1401.lean#L143) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 18 条 · 分句条件义务](条文补录601.lean#L235) · [第 19 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 23 条 · 及时办理](条文补录1201.lean#L143) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 25 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 26 条 · 义务](行为规范001.lean#L365) · [第 27 条 · 阶段义务](条文补录501.lean#L106) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 31 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 32 条 · 义务中的两项关联记录](条文补录14813.lean#L12) · [第 33 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 34 条 · 义务](行为规范001.lean#L369) · [第 35 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 36 条 · 禁止性分句的行为核对](条文补录30201.lean#L9) · [第 37 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 38 条 · 禁止行为](条文补录001.lean#L749) · [第 39 条 · 条件义务](条文补录401.lean#L379) · [第 40 条 · 法律法规转致](条文补录1001.lean#L273) · [第 41 条 · 罚款区间](条文补录001.lean#L767) · [第 42 条 · 罚款区间](条文补录001.lean#L786) · [第 43 条 · 罚款区间](数值规则.lean#L205) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 46 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 47 条 · 何时开始施行](条文补录14201.lean#L168) |
| [洛阳市城市绿化条例](原文/洛阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 直接负责事项](条文补录801.lean#L266) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 并列五项任务](条文补录1101.lean#L117) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 7 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 9 条 · 条件义务](条文补录401.lean#L418) · [第 10 条 · 义务](行为规范001.lean#L387) · [第 11 条 · 数量下限](条文补录101.lean#L282) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 13 条 · 条件义务](条文补录401.lean#L431) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 日数余量](条文补录001.lean#L822) · [第 18 条 · 阶段义务](条文补录501.lean#L119) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L391) · [第 21 条 · 义务](行为规范001.lean#L395) · [第 22 条 · 义务](行为规范001.lean#L399) · [第 23 条 · 禁止](行为规范001.lean#L403) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 25 条 · 禁止](行为规范001.lean#L407) · [第 26 条 · 日数余量](条文补录001.lean#L836) · [第 27 条 · 禁止行为](条文补录001.lean#L851) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 30 条 · 加强工作](条文补录1701.lean#L181) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 32 条 · 义务](行为规范001.lean#L411) · [第 33 条 · 期限余量](数值规则.lean#L236) · [第 34 条 · 会同办理](条文补录1201.lean#L182) · [第 35 条 · 法律法规转致](条文补录1001.lean#L299) · [第 36 条 · 罚款区间](条文补录001.lean#L874) · [第 37 条 · 倍数罚款](条文补录101.lean#L301) · [第 38 条 · 倍数罚款](条文补录101.lean#L315) · [第 39 条 · 限期指令核对](条文补录2601.lean#L40) · [第 40 条 · 罚款区间](条文补录001.lean#L887) · [第 41 条 · 任一情形](条文补录001.lean#L900) · [第 42 条 · 任一情形](条文补录001.lean#L916) · [第 43 条 · 任一情形](条文补录001.lean#L932) · [第 44 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 45 条 · 条件许可行为](条文补录901.lean#L129) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 47 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 48 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 50 条 · 何时开始施行](条文补录14201.lean#L196) |
| [洛阳市城市轨道交通条例](原文/洛阳市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L429) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 8 条 · 主语或事项与履行记录](条文补录14809.lean#L66) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 10 条 · 分句条件义务](条文补录601.lean#L287) · [第 11 条 · 办理程度核对](条文补录2501.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L433) · [第 13 条 · 书面方式](条文补录1201.lean#L195) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 16 条 · 并列行为核对](条文补录2301.lean#L124) · [第 17 条 · 分句条件义务](条文补录601.lean#L300) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 19 条 · 并列原则核对](条文补录1401.lean#L195) · [第 20 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 21 条 · 会同办理](条文补录1201.lean#L208) · [第 22 条 · 义务](行为规范001.lean#L437) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 25 条 · 禁止行为](条文补录001.lean#L962) · [第 26 条 · 阶段义务](条文补录501.lean#L145) · [第 27 条 · 条件禁止](条文补录401.lean#L444) · [第 28 条 · 周期办理](条文补录1201.lean#L221) · [第 29 条 · 报请批准或通过与结果记录](条文补录14828.lean#L13) · [第 30 条 · 义务](行为规范001.lean#L441) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 32 条 · 义务](行为规范001.lean#L445) · [第 33 条 · 期限余量](数值规则.lean#L268) · [第 34 条 · 义务](行为规范001.lean#L449) · [第 35 条 · 义务](行为规范001.lean#L453) · [第 36 条 · 提前量](条文补录101.lean#L340) · [第 37 条 · 义务与禁止](条文补录601.lean#L313) · [第 38 条 · 分句条件义务](条文补录601.lean#L326) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 40 条 · 义务](行为规范001.lean#L457) · [第 41 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 42 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 43 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 44 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 45 条 · 阶段义务](条文补录501.lean#L158) · [第 46 条 · 禁止行为](条文补录001.lean#L982) · [第 47 条 · 禁止行为](条文补录001.lean#L1000) · [第 48 条 · 义务](行为规范001.lean#L461) · [第 49 条 · 义务](行为规范001.lean#L465) · [第 50 条 · 立即办理](条文补录1201.lean#L234) · [第 51 条 · 可选决策程序](条文补录3101.lean#L96) · [第 52 条 · 条件义务](条文补录401.lean#L457) · [第 53 条 · 义务](行为规范001.lean#L469) · [第 54 条 · 及时办理](条文补录1201.lean#L247) · [第 55 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 56 条 · 责任转致核对](条文补录3301.lean#L96) · [第 57 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L28) · [第 58 条 · 罚款区间](条文补录001.lean#L1022) · [第 59 条 · 罚款区间](条文补录001.lean#L1036) · [第 60 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L96) · [第 61 条 · 任一情形](条文补录001.lean#L1050) · [第 62 条 · 任一情形](条文补录001.lean#L1066) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 64 条 · 何时开始施行](条文补录001.lean#L1082) |
| [洛阳市大气污染防治条例](原文/洛阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 义务](行为规范001.lean#L476) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 公示公开要求](条文补录2401.lean#L37) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 制定编制主体](条文补录2201.lean#L233) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 义务](行为规范001.lean#L480) · [第 11 条 · 制定文件](条文补录1601.lean#L103) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 13 条 · 数量下限](条文补录101.lean#L352) · [第 14 条 · 义务](行为规范001.lean#L484) · [第 15 条 · 义务](行为规范001.lean#L488) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 20 条 · 层级履行核对](条文补录4701.lean#L103) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 25 条 · 标准规范核对](条文补录1401.lean#L208) · [第 26 条 · 分句条件义务](条文补录601.lean#L339) · [第 27 条 · 会同办理](条文补录1201.lean#L260) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 30 条 · 分句条件义务](条文补录601.lean#L352) · [第 31 条 · 义务](行为规范001.lean#L492) · [第 32 条 · 并列义务](条文补录401.lean#L470) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 34 条 · 条件义务](条文补录401.lean#L483) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 36 条 · 清单义务适用](条文补录2001.lean#L69) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 38 条 · 两项措施逐项核对](条文补录14823.lean#L12) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 40 条 · 制定文件](条文补录1601.lean#L129) · [第 41 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 42 条 · 责任转致核对](条文补录3301.lean#L110) · [第 43 条 · 罚款区间](数值规则.lean#L281) · [第 44 条 · 罚款区间](条文补录001.lean#L1095) · [第 45 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 46 条 · 何时开始施行](条文补录14201.lean#L224) |
| [洛阳市市政设施管理条例](原文/洛阳市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 先后原则逐项记录](条文补录11101.lean#L12) · [第 5 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 阶段义务](条文补录501.lean#L171) · [第 8 条 · 义务](行为规范001.lean#L499) · [第 9 条 · 办理管理主体](条文补录2201.lean#L246) · [第 10 条 · 办理管理主体](条文补录2201.lean#L259) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 16 条 · 及时办理](条文补录1201.lean#L273) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 20 条 · 主语或事项与履行记录](条文补录14809.lean#L84) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 22 条 · 禁止行为](条文补录001.lean#L1108) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 24 条 · 适用语境与禁止行为](条文补录14831.lean#L147) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 27 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 28 条 · 条件义务](条文补录401.lean#L496) · [第 29 条 · 条件义务](条文补录401.lean#L509) · [第 30 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 31 条 · 分项义务](条文补录301.lean#L427) · [第 32 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 34 条 · 罚款区间](数值规则.lean#L294) · [第 35 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 36 条 · 罚款上限](条文补录101.lean#L370) · [第 37 条 · 赔偿和致损归属核对](条文补录13701.lean#L29) · [第 38 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 39 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 40 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 41 条 · 何时开始施行](条文补录14201.lean#L238) |
| [洛阳市民宿业促进条例](原文/洛阳市民宿业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 5 条 · 分项义务](条文补录301.lean#L602) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 7 条 · 职责分工事项](条文补录801.lean#L341) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 9 条 · 义务](行为规范001.lean#L540) · [第 10 条 · 并列五项任务](条文补录1101.lean#L130) · [第 11 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 12 条 · 规划方案核对](条文补录1401.lean#L234) · [第 13 条 · 层级履行核对](条文补录4701.lean#L133) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 19 条 · 并列四项任务](条文补录1101.lean#L143) · [第 20 条 · 主体许可行为](条文补录901.lean#L142) · [第 21 条 · 鼓励事项](条文补录1501.lean#L208) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 24 条 · 规定要求核对](条文补录1401.lean#L247) · [第 25 条 · 义务](行为规范001.lean#L544) · [第 26 条 · 分项义务](条文补录301.lean#L622) · [第 27 条 · 听取审议职责核对](条文补录2801.lean#L117) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 30 条 · 法律法规转致](条文补录1001.lean#L351) · [第 31 条 · 何时开始施行](条文补录001.lean#L1162) |
| [洛阳市法制宣传教育条例](原文/洛阳市法制宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L643) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 6 条 · 职责清单中适用项目的记录](条文补录12801.lean#L63) · [第 7 条 · 层级履行核对](条文补录4701.lean#L178) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 11 条 · 义务](行为规范001.lean#L72) · [第 12 条 · 义务](行为规范001.lean#L76) · [第 13 条 · 办理程度核对](条文补录2501.lean#L91) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 16 条 · 会同分工核对](条文补录4401.lean#L12) · [第 17 条 · 阶段义务](条文补录501.lean#L236) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 20 条 · 备选经办方的同案记录](条文补录12401.lean#L27) · [第 21 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 22 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 23 条 · 何时开始施行](条文补录14201.lean#L336) |
| [洛阳市洛浦公园管理条例](原文/洛阳市洛浦公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 4 条 · 义务](行为规范001.lean#L577) · [第 5 条 · 职责分工事项](条文补录801.lean#L356) · [第 6 条 · 义务](行为规范001.lean#L581) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 10 条 · 禁止](行为规范001.lean#L585) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 12 条 · 规划方案核对](条文补录1401.lean#L286) · [第 13 条 · 条件义务](条文补录401.lean#L600) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 15 条 · 办理程度核对](条文补录2501.lean#L104) · [第 16 条 · 条件义务](条文补录401.lean#L613) · [第 17 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 18 条 · 适应关系核对](条文补录2701.lean#L142) · [第 19 条 · 并列义务](条文补录401.lean#L626) · [第 20 条 · 分项义务](条文补录301.lean#L659) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 23 条 · 义务](行为规范001.lean#L589) · [第 24 条 · 并列行为核对](条文补录2301.lean#L166) · [第 25 条 · 禁止](行为规范001.lean#L593) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 28 条 · 条件禁止](条文补录401.lean#L639) · [第 29 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 30 条 · 分项禁止](条文补录301.lean#L684) · [第 31 条 · 义务](行为规范001.lean#L597) · [第 32 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 33 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 34 条 · 禁止行为](条文补录001.lean#L1196) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 36 条 · 法律法规转致](条文补录1001.lean#L377) · [第 37 条 · 罚款区间](数值规则.lean#L374) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 39 条 · 可选行为及其限定核对](条文补录7601.lean#L348) · [第 40 条 · 何时开始施行](条文补录14201.lean#L350) |
| [洛阳市洛阳三彩保护与发展条例](原文/洛阳市洛阳三彩保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 义务](行为规范001.lean#L604) · [第 6 条 · 直接负责事项](条文补录801.lean#L371) · [第 7 条 · 义务](行为规范001.lean#L608) · [第 8 条 · 鼓励事项](条文补录1501.lean#L222) · [第 9 条 · 义务](行为规范001.lean#L612) · [第 10 条 · 义务](行为规范001.lean#L616) · [第 11 条 · 义务](行为规范001.lean#L620) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 16 条 · 义务](行为规范001.lean#L624) · [第 17 条 · 并列三项任务](条文补录1101.lean#L156) · [第 18 条 · 义务](行为规范001.lean#L628) · [第 19 条 · 义务](行为规范001.lean#L632) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 22 条 · 义务](行为规范001.lean#L636) · [第 23 条 · 义务](行为规范001.lean#L640) · [第 24 条 · 义务](行为规范001.lean#L644) · [第 25 条 · 义务](行为规范001.lean#L648) · [第 26 条 · 义务](行为规范001.lean#L652) · [第 27 条 · 义务](行为规范001.lean#L656) · [第 28 条 · 义务](行为规范001.lean#L660) · [第 29 条 · 义务](行为规范001.lean#L664) · [第 30 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 31 条 · 义务](行为规范001.lean#L668) · [第 32 条 · 义务](行为规范001.lean#L672) · [第 33 条 · 义务](行为规范001.lean#L676) · [第 34 条 · 法律法规转致](条文补录1001.lean#L403) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L429) · [37](施行日期.lean#L1) |
| [洛阳市环境保护教育条例](原文/洛阳市环境保护教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4203296785) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L138) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 6 条 · 并列义务](条文补录401.lean#L665) · [第 7 条 · 义务](行为规范001.lean#L83) · [第 8 条 · 直接负责事项](条文补录801.lean#L431) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 10 条 · 组织开展职责核对](条文补录2801.lean#L169) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 12 条 · 义务](行为规范001.lean#L87) · [第 13 条 · 义务](行为规范001.lean#L91) · [第 14 条 · 义务](行为规范001.lean#L95) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 16 条 · 义务](行为规范001.lean#L99) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 18 条 · 结合特定情况办理](条文补录1801.lean#L194) · [第 19 条 · 村居委员会职责](条文补录701.lean#L157) · [第 20 条 · 义务](行为规范001.lean#L103) · [第 21 条 · 义务](行为规范001.lean#L107) · [第 22 条 · 义务](行为规范001.lean#L111) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 26 条 · 责任转致核对](条文补录3301.lean#L152) · [第 27 条 · 何时开始施行](条文补录14201.lean#L392) |
| [洛阳市陆浑水库饮用水水源保护条例](原文/洛阳市陆浑水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 原则适用核对](条文补录3801.lean#L180) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 5 条 · 职责分工事项](条文补录801.lean#L476) · [第 6 条 · 分项义务](条文补录301.lean#L933) · [第 7 条 · 义务](行为规范001.lean#L822) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 9 条 · 权利和义务分句分别核对](条文补录10301.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L826) · [第 11 条 · 分类列举的正向归入](条文补录21201.lean#L56) · [第 12 条 · 普遍禁止](条文补录701.lean#L183) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [第 14 条 · 分项禁止](条文补录301.lean#L953) · [第 15 条 · 分项禁止](条文补录301.lean#L977) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 17 条 · 义务](行为规范001.lean#L830) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 20 条 · 义务](行为规范001.lean#L834) · [第 21 条 · 义务](行为规范001.lean#L838) · [第 22 条 · 义务](行为规范001.lean#L842) · [第 23 条 · 周期办理](条文补录1201.lean#L377) · [第 24 条 · 并列行为核对](条文补录2301.lean#L236) · [第 25 条 · 罚款区间](数值规则.lean#L493) · [第 26 条 · 罚款区间](条文补录001.lean#L1695) · [第 27 条 · 罚款区间](条文补录001.lean#L1708) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 30 条 · 责任转致核对](条文补录3301.lean#L166) · [第 31 条 · 何时开始施行](条文补录14201.lean#L490) |
| [洛阳市非物质文化遗产保护条例](原文/洛阳市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列义务](条文补录401.lean#L808) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 并列义务](条文补录401.lean#L821) · [第 6 条 · 义务](行为规范001.lean#L890) · [第 7 条 · 条件义务](条文补录401.lean#L834) · [第 8 条 · 层级履行核对](条文补录4701.lean#L298) · [第 9 条 · 并列义务](条文补录401.lean#L847) · [第 10 条 · 加强工作](条文补录1701.lean#L285) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 12 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 13 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 14 条 · 会同办理](条文补录1201.lean#L403) · [第 15 条 · 层级履行核对](条文补录4701.lean#L313) · [第 16 条 · 鼓励事项](条文补录1501.lean#L320) · [第 17 条 · 条件禁止](条文补录401.lean#L860) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 20 条 · 义务](行为规范001.lean#L894) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 22 条 · 罚款区间](数值规则.lean#L538) · [第 23 条 · 何时开始施行](条文补录14201.lean#L535) |
