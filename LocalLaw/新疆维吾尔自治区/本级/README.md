# 新疆维吾尔自治区地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 209 件**　共归档 209 件，其中 36 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 7,107 / 7,107 个可计条号，其中 6,934 条涉及具体规则，另有 173 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中国（新疆）自由贸易试验区条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b)

索引公布日 2025-06-03，施行日 2025-07-01。

> 第十五条　自治区人民政府，片区所在州、市（地）人民政府（行政公署）根据自贸试验区改革创新需要，依法将有关经济社会管理权限以授权或者委托的方式赋予各片区实施。
> 各片区根据改革创新需要，可以向自治区人民政府，片区所在州、市（地）人民政府（行政公署）依法申请行使有关经济社会管理权限。
> 自治区人民政府，片区所在州、市（地）人民政府（行政公署）应当对赋予的经济社会管理权限进行指导、监督，并根据实际情况对赋予的权限进行动态调整。

[第 15 条 · 自贸试验区各片区的经济社会管理权限 · 查看 Lean 形式化](中国（新疆）自由贸易试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自贸试验区各片区的经济社会管理权限。符合改革创新需要时，各片区可依法申请行使有关权限。主管政府依法以授权或委托方式赋予权限，并进行指导、监督、动态调整。 -/
inductive GrantMethod where
  | authorization
  | delegation
def mayApplyForPowers (neededForReform lawfulApplication : Bool) : Bool :=
  neededForReform && lawfulApplication
def powerConferred (byCompetentGovernment lawfulGrant : Bool)
    (method : Option GrantMethod) : Bool :=
  byCompetentGovernment && lawfulGrant && method.isSome
theorem application_does_not_establish_grant :
    mayApplyForPowers true true = true ∧ powerConferred true true none = false := by decide
example : powerConferred true true (some .authorization) = true := by decide
example : powerConferred true true (some .delegation) = true := by decide
example : powerConferred false true (some .delegation) = false := by decide
```

</details>

> 第五十九条　自贸试验区改革创新需要暂时调整或者停止适用有关法律、法规、规章部分规定的，有关部门应当及时提出意见，由制定机关按照法定程序作出决定。

[第 59 条 · 改革创新所需的暂时调整或停止适用 · 查看 Lean 形式化](中国（新疆）自由贸易试验区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革创新所需的暂时调整或停止适用。改革创新需要暂时调整或者停止适用有关规定时，有关部门应及时提出意见，由制定机关按照法定程序决定。 -/
def proposalRequired (needsTemporaryChange : Bool) : Bool := needsTemporaryChange
def temporaryChangeProcedureComplete (needsTemporaryChange opinionSubmitted
    decidedByIssuingBody statutoryProcedureFollowed : Bool) : Bool :=
  needsTemporaryChange && opinionSubmitted && decidedByIssuingBody && statutoryProcedureFollowed
theorem proposal_requires_lawful_decision (decided procedure : Bool)
    (h : temporaryChangeProcedureComplete true true decided procedure = true) :
    decided = true ∧ procedure = true := by
  cases decided <;> cases procedure <;> simp_all [temporaryChangeProcedureComplete]
example : temporaryChangeProcedureComplete true true true true = true := by decide
example : temporaryChangeProcedureComplete true true true false = false := by decide
example : temporaryChangeProcedureComplete true true false true = false := by decide
```

</details>

### [喀什经济开发区条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd)

国家库快照版本 2c90e5b96c128b4c016d804ede092ebd。

> 第二十九条　开发区管委会，经自治区人民政府特殊授权，创新机制采取一事一议的方式，促进开发区与国内外园区联动发展。
> 本条前款所称一事一议，是指除本条例第八条由自治区人民政府明确授权的事项外，其他未经授权但属于开发区建设和产业发展的重大事项，开发区管委会可以与有关方面共同研究解决。

[第 29 条 · 管委会对开发区建设和产业发展重大事项的一事一议 · 查看 Lean 形式化](喀什经济开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会对开发区建设和产业发展重大事项的一事一议。须有自治区政府特殊授权，且所议事项属于开发区建设和产业发展的重大事项，未获其他授权，包括第八条已明确授权的情形除外。 -/
def caseByCaseEligible (speciallyAuthorized majorDevelopmentMatter previouslyAuthorized : Bool) : Bool :=
  speciallyAuthorized && majorDevelopmentMatter && !previouslyAuthorized

theorem previousAuthorizationExcludesCaseReview :
    caseByCaseEligible true true true = false := rfl

example : caseByCaseEligible true true false = true := rfl
example : caseByCaseEligible false true false = false := rfl
example : caseByCaseEligible true false false = false := rfl
```

</details>

> 第三十五条　在开发区内投资的企业或个人享受下列优惠待遇：
> (一)注册在开发区的属于重点鼓励发展产业目录范围内的企业，按有关规定减免企业所得税;
> (二)开发区内的企业可以从境外借入人民币资金，用于园区内生产经营、项目建设以及与非居民之间的跨境交易。
> (三)国家和自治区给予企业的其他优惠待遇。

[第 35 条 · 开发区企业所得税减免的明示条件 · 查看 Lean 形式化](喀什经济开发区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区企业所得税减免的明示条件。对注册在开发区且属于重点鼓励发展产业目录范围内的企业，按有关规定减免企业所得税。 -/
def listedTaxReliefConditions (registeredInZone includedInEncouragedCatalog : Bool) : Bool :=
  registeredInZone && includedInEncouragedCatalog

theorem taxReliefConditionsForListedEnterprise (registeredInZone : Bool) :
    listedTaxReliefConditions registeredInZone true = registeredInZone := by
  cases registeredInZone <;> rfl

example : listedTaxReliefConditions true true = true := rfl
example : listedTaxReliefConditions true false = false := rfl
example : listedTaxReliefConditions false true = false := rfl
```

</details>

### [库车经济技术开发区条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第十三条　经开区应当加强产业用地开发建设进度管理和项目过程监管，聚焦亩均投资、亩均增加值、亩均税收等重点指标，建立健全产业用地全生命周期监管制度。
> 建立健全存量用地盘活机制，通过依法收回、协议置换、收购储备等方式推动经开区闲置、低效用地再开发，提高土地利用效率。

[第 13 条 · 闲置、低效产业用地再开发 · 查看 Lean 形式化](库车经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闲置、低效产业用地再开发。对经开区闲置或低效用地，条文明列依法收回、协议置换、收购储备等再开发方式。用布尔值记录是否符合明示的用地范围及所选方式是否为明列方式。 -/
inductive LandRedevelopmentMethod where
  | lawfulRecovery
  | agreedExchange
  | purchaseAndReserve
  | other

def listedLandRedevelopment (inZone idle inefficient : Bool)
    (method : LandRedevelopmentMethod) : Bool :=
  inZone && (idle || inefficient) &&
    (match method with
    | .lawfulRecovery | .agreedExchange | .purchaseAndReserve => true
    | .other => false)

theorem exchangeListedForInefficientLand (idle : Bool) :
    listedLandRedevelopment true idle true .agreedExchange = true := by
  cases idle <;> rfl

example : listedLandRedevelopment true true false .lawfulRecovery = true := rfl
example : listedLandRedevelopment true false false .purchaseAndReserve = false := rfl
```

</details>

> 第十九条　经开区应当建立容错机制，改革创新出现失误或者偏差，但符合改革方向和决策程序的，依照国家有关规定，对有关单位和个人可以予以免责或者减轻责任。

[第 19 条 · 改革创新失误或偏差的容错 · 查看 Lean 形式化](库车经济技术开发区条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革创新失误或偏差的容错。改革创新发生失误或偏差且同时符合改革方向与决策程序时，具备本条明示的容错条件，免责或减责仍须依照国家有关规定。 -/
def reformReliefConditions (error deviation correctDirection correctProcedure : Bool) :
    Bool :=
  (error || deviation) && correctDirection && correctProcedure

theorem properProcedureNecessary (error deviation correctDirection : Bool) :
    reformReliefConditions error deviation correctDirection false = false := by
  simp [reformReliefConditions]

example : reformReliefConditions false true true true = true := rfl
example : reformReliefConditions true false false true = false := rfl
```

</details>

### [新疆塔城重点开发开放试验区条例](https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54)

索引公布日 2022-12-06，施行日 2023-01-01。

> 第二十条　经批准的详细规划及相关专项规划应当严格执行，未经法定程序不得擅自更改。确需更改的，应当依照规划编制程序报原批准机关批准。

[第 20 条 · 已批准规划的更改 · 查看 Lean 形式化](新疆塔城重点开发开放试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准规划的更改。确需更改已批准详细规划或相关专项规划的，应履行规划编制程序并报原批准机关批准。 -/
def approvedPlanChangeFits
    (approvedPlan necessaryChange followedPreparation originalApproval : Bool) : Bool :=
  approvedPlan && necessaryChange && followedPreparation && originalApproval

theorem approval_does_not_replace_procedure (approvedPlan necessaryChange : Bool) :
    approvedPlanChangeFits approvedPlan necessaryChange false true = false := by
  cases approvedPlan <;> cases necessaryChange <;> rfl

example : approvedPlanChangeFits true true true true = true := rfl
example : approvedPlanChangeFits true true true false = false := rfl
```

</details>

> 第四十八条　除国家和自治区规定外，不得设置对试验区的考核、检查和评比项目。对依照国家和自治区规定开展的考核、检查和评比，应当简化程序、减少频次。

[第 48 条 · 对试验区的考核检查评比 · 查看 Lean 形式化](新疆塔城重点开发开放试验区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对试验区的考核检查评比。无国家或自治区规定不得设置考核、检查和评比项目；依规定开展的应简化程序、减少频次。 -/
def hasAssessmentBasis (nationalRule regionalRule : Bool) : Bool :=
  nationalRule || regionalRule

def assessmentDuties (nationalRule regionalRule conducted : Bool) : Bool × Bool :=
  let governed := hasAssessmentBasis nationalRule regionalRule && conducted
  (governed, governed)

theorem either_basis_triggers_both_duties (nationalRule regionalRule : Bool)
    (basis : nationalRule = true ∨ regionalRule = true) :
    assessmentDuties nationalRule regionalRule true = (true, true) := by
  rcases basis with h | h
  · simp [assessmentDuties, hasAssessmentBasis, h]
  · simp [assessmentDuties, hasAssessmentBasis, h]

example : assessmentDuties false true true = (true, true) := rfl
example : assessmentDuties false false true = (false, false) := rfl
example : assessmentDuties true false false = (false, false) := rfl
```

</details>

### [新疆维吾尔自治区专业技术人员继续教育条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十一条　继续教育内容包括公需科目和专业科目。
> 公需科目包括专业技术人员应当普遍掌握的法律法规、理论政策、职业道德、技术信息等基本知识。专业科目包括专业技术人员从事专业技术工作应当掌握的新理论、新知识、新技术、新方法等专业知识。
> 专业技术人员参加继续教育的时间，每年累计应不少于90学时，其中，专业科目一般不少于总学时的三分之二。

[第 11 条 · 专业技术人员年度继续教育学时 · 查看 Lean 形式化](新疆维吾尔自治区专业技术人员继续教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业技术人员年度继续教育学时。年度继续教育至少九十学时，专业科目通常至少占总学时的三分之二。 -/
def meetsOrdinaryHours (totalHours professionalHours : Nat) : Prop :=
  90 ≤ totalHours ∧ 2 * totalHours ≤ 3 * professionalHours

theorem professionalHours_atLeastSixty (totalHours professionalHours : Nat)
    (h : meetsOrdinaryHours totalHours professionalHours) :
    60 ≤ professionalHours := by
  unfold meetsOrdinaryHours at h
  omega

example : meetsOrdinaryHours 90 60 := by unfold meetsOrdinaryHours; decide
example : ¬ meetsOrdinaryHours 91 60 := by unfold meetsOrdinaryHours; decide
```

</details>

> 第十七条　从事继续教育的培训机构设立继续教育基地应当具备下列条件：
> （一）健全的继续教育组织机构和管理制度；
> （二）相适应的教学场所和设施；
> （三）必要的经费；
> （四）与从事继续教育相适应的师资及管理人员；
> （五）法律、法规规定的其他条件。
> 自治区，州、市（地）人民政府（行政公署）人力资源和社会保障主管部门按照有关规定，对继续教育基地进行认定，并向社会公告。

[第 17 条 · 培训机构设立继续教育基地 · 查看 Lean 形式化](新疆维吾尔自治区专业技术人员继续教育条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 培训机构设立继续教育基地。设立继续教育基地须具备组织与管理制度、教学场所与设施、经费、师资与管理人员以及适用的其他法定条件。 -/
def satisfiesBaseRequirements
    (organization facilities funding staff otherConditions : Bool) : Prop :=
  organization = true ∧ facilities = true ∧ funding = true ∧
    staff = true ∧ otherConditions = true

theorem baseRequirements_iff_noMissing
    (organization facilities funding staff otherConditions : Bool) :
    satisfiesBaseRequirements organization facilities funding staff otherConditions ↔
      ¬ (organization = false ∨ facilities = false ∨ funding = false ∨
        staff = false ∨ otherConditions = false) := by
  cases organization <;> cases facilities <;> cases funding <;>
    cases staff <;> cases otherConditions <;> simp [satisfiesBaseRequirements]

example : satisfiesBaseRequirements true true true true true := by
  unfold satisfiesBaseRequirements
  decide
example : ¬ satisfiesBaseRequirements true true false true true := by
  unfold satisfiesBaseRequirements
  decide
```

</details>

### [新疆维吾尔自治区专利促进与保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十四条　对技术进步产生重大作用、取得显著经济和社会效益的专利技术，其主要发明人或者设计人可以破格申报相关专业技术职称。

[第 14 条 · 破格申报专业技术职称 · 查看 Lean 形式化](新疆维吾尔自治区专利促进与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破格申报专业技术职称。主要发明人或者设计人须具备技术进步重大作用、显著经济效益和显著社会效益三项条件。 -/
def exceptionalApplication (principalInventor principalDesigner majorProgress
    economicBenefit socialBenefit : Bool) : Bool :=
  (principalInventor || principalDesigner) && majorProgress &&
    economicBenefit && socialBenefit
theorem exceptionalApplicationRequiresSocialBenefit
    (principalInventor principalDesigner majorProgress economicBenefit : Bool) :
    exceptionalApplication principalInventor principalDesigner majorProgress economicBenefit
      false = false := by
  simp [exceptionalApplication]
example : exceptionalApplication false true true true true = true := by decide
example : exceptionalApplication true false true false true = false := by decide
```

</details>

> 第二十七条　展览会、展销会、博览会、交易会、展示会等会展主办方，应当与参展方在参展协议中约定参展的专利产品、专利技术，不得侵犯他人专利权、不得假冒专利。
> 对标有专利标识的产品或者技术，会展主办方应当查验其专利权有效证明或者专利许可合同；未提供专利权有效证明或者专利许可合同的，会展主办方应当拒绝其以专利产品、专利技术的名义参展。
> 专利工作部门应当派员对参展的专利产品、专利技术依法进行监督检查。

[第 27 条 · 第二款会展查验及拒绝参展 · 查看 Lean 形式化](新疆维吾尔自治区专利促进与保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款会展查验及拒绝参展。带专利标识的产品或技术缺少有效权利证明和许可合同时，应拒绝其以专利名义参展。 -/
def rejectPatentDesignation (marked validPatentProof licenseContract : Bool) : Bool :=
  marked && !(validPatentProof || licenseContract)
theorem licensePreventsMissingEvidenceRejection (marked validPatentProof : Bool) :
    rejectPatentDesignation marked validPatentProof true = false := by
  simp [rejectPatentDesignation]
example : rejectPatentDesignation true false false = true := by decide
example : rejectPatentDesignation true true false = false := by decide
```

</details>

### [新疆维吾尔自治区中医药条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038)

索引公布日 2024-04-01，施行日 2024-05-01。

> 第四十六条　县级以上人民政府应当健全中医药管理机构，配备专门的中医药管理人员，建立中医药工作协调机制。将中医药工作纳入政府绩效考核内容，督促有关部门履行发展中医药的职责。

[第 46 条 · 县级以上人民政府的中医药行政管理 · 查看 Lean 形式化](新疆维吾尔自治区中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的中医药行政管理。健全管理机构、配备专职管理人员、建立工作协调机制，并纳入政府绩效考核。 -/
def administrativeMeasures (institution dedicatedStaff coordination performanceReview : Bool) :
    Bool :=
  institution && (dedicatedStaff && (coordination && performanceReview))

theorem administrativeMeasuresRequireAll (institution staff coordination review : Bool) :
    administrativeMeasures institution staff coordination review = true ↔
      institution = true ∧ staff = true ∧ coordination = true ∧ review = true := by
  simp [administrativeMeasures]

example : administrativeMeasures true true true true = true := rfl
example : administrativeMeasures true true false true = false := rfl
```

</details>

> 第四十七条　县级以上人民政府应当加大中医药事业的经费投入，将中医药事业发展经费纳入本级财政预算，加大对中医药服务能力、产业发展、人才培养、科学技术研究和文化传播的支持力度。
> 县级以上人民政府应当发挥政府产业基金的引导作用，鼓励社会资本设立中医药产业投资基金。

[第 47 条 · 县级以上人民政府的经费投入和财政预算 · 查看 Lean 形式化](新疆维吾尔自治区中医药条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的经费投入和财政预算。加大中医药事业经费投入，并将事业发展经费纳入本级财政预算。 -/
def fundingMeasures (increasedFunding inOwnBudget : Bool) : Bool :=
  increasedFunding && inOwnBudget

theorem fundingMeasuresRequireBoth (increase budget : Bool) :
    fundingMeasures increase budget = true ↔ increase = true ∧ budget = true := by
  simp [fundingMeasures]

example : fundingMeasures true true = true := rfl
example : fundingMeasures false true = false := rfl
```

</details>

### [新疆维吾尔自治区义务植树条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514)

索引公布日 2018-09-21，施行日 2018-09-21。

> 第十一条　义务植树栽植的林木、绿地，由林权所有者承担管护。林权所有者可以采取专业管护、招标承包等方式进行管护，实行责任到人，确保达到规定的保存率。承担管护费用确有困难的，可以向县（市）人民政府绿化委员会办事机构提出申请，经其审核同意后，报同级财政部门给予适当补助。

[第 11 条 · 第二款补助申请程序 · 查看 Lean 形式化](新疆维吾尔自治区义务植树条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款补助申请程序。林权所有者承担管护费用确有困难时可申请，经县（市）绿化委员会办事机构审核同意后，报同级财政部门给予适当补助。 -/
def maySubmitMaintenanceSubsidy (financialDifficulty filed approved : Bool) : Bool :=
  financialDifficulty && filed && approved

theorem maintenanceSubsidySubmissionRequiresApproval (difficulty filed : Bool) :
    maySubmitMaintenanceSubsidy difficulty filed false = false := by
  simp [maySubmitMaintenanceSubsidy]

example : maySubmitMaintenanceSubsidy true true true = true := by decide
example : maySubmitMaintenanceSubsidy true false true = false := by decide
```

</details>

> 第十八条　县级以上人民政府绿化委员会对在义务植树活动中成绩显著的单位和个人给予表彰、奖励。未达到年度义务植树考核目标要求的单位和个人，不得申报当年与绿化有关的荣誉称号。

[第 18 条 · 当年绿化荣誉申报限制 · 查看 Lean 形式化](新疆维吾尔自治区义务植树条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当年绿化荣誉申报限制。单位或个人未达到年度义务植树考核目标要求的，不得申报当年与绿化有关的荣誉称号。 -/
def greeningHonorApplicationBarred (metAnnualTarget currentYear greeningRelated : Bool) : Bool :=
  !metAnnualTarget && currentYear && greeningRelated

theorem unbarredCurrentGreeningHonorRequiresTarget (metAnnualTarget : Bool)
    (unbarred : greeningHonorApplicationBarred metAnnualTarget true true = false) :
    metAnnualTarget = true := by
  cases metAnnualTarget <;> simp_all [greeningHonorApplicationBarred]

example : greeningHonorApplicationBarred false true true = true := by decide
example : greeningHonorApplicationBarred false true false = false := by decide
```

</details>

### [新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb)

索引公布日 2020-10-28，施行日 2021-01-01。

> 第十四条　乡、民族乡、镇人民代表大会会议举行前，主席团应当安排代表开展调研、视察，听取选民意见，起草议案、建议、批评和意见，做好会前审议准备工作。
> 乡、民族乡、镇人民代表大会会议举行十五日前，由主席团将会议日期和建议议程通知代表，并至少提前一天将会议文件送达代表。
> 临时召集的乡、民族乡、镇人民代表大会会议不适用前款的规定。

[第 14 条 · 第二、三款的会前通知和文件送达 · 查看 Lean 形式化](新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款的会前通知和文件送达。常规会议须提前至少十五日通知代表会议日期和建议议程，并提前至少一日送达会议文件。临时召集的会议豁免这两项时限。 -/
def advanceDeadlinesMet (temporary : Bool)
    (noticeLeadDays documentLeadDays : Nat) : Prop :=
  temporary = true ∨ (15 ≤ noticeLeadDays ∧ 1 ≤ documentLeadDays)

theorem temporaryMeetingExemptFromAdvanceDeadlines (noticeLeadDays documentLeadDays : Nat) :
    advanceDeadlinesMet true noticeLeadDays documentLeadDays := by
  exact Or.inl rfl

example : advanceDeadlinesMet false 15 1 := by
  unfold advanceDeadlinesMet
  decide

example : ¬ advanceDeadlinesMet false 15 0 := by
  unfold advanceDeadlinesMet
  decide
```

</details>

> 第二十二条　乡、民族乡、镇人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，由主席团交本级人民政府和有关单位、组织研究办理并在三个月内答复代表；确需延长办理期限的，不得超过六个月。对代表反映比较集中或者涉及人民群众切身利益的，应当由主席团确定为重点办理的代表建议、批评和意见。

[第 22 条 · 代表建议、批评和意见办理答复期限 · 查看 Lean 形式化](新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议、批评和意见办理答复期限。一般三个月内答复代表，确需延长时以六个月为上限。 -/
def responseTimely (extensionNecessary : Bool) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ (if extensionNecessary then 6 else 3)

theorem responseDeadlineNeverExceedsSixMonths (extensionNecessary : Bool)
    (elapsedMonths : Nat) (h : responseTimely extensionNecessary elapsedMonths) :
    elapsedMonths ≤ 6 := by
  cases extensionNecessary
  · have ordinary : elapsedMonths ≤ 3 := h
    exact Nat.le_trans ordinary (by decide)
  · exact h

example : responseTimely true 6 := by
  unfold responseTimely
  decide

example : ¬ responseTimely false 4 := by
  unfold responseTimely
  decide
```

</details>

### [新疆维吾尔自治区产品质量监督条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b)

索引公布日 2020-05-14，施行日 2020-05-14。

> 第九条　监督检查计划由县级以上市场监督管理部门统一协调、审批、下达并组织实施。下级监督检查计划应当报上一级市场监督管理部门备案。
> 上级监督抽查的产品，下级不得重复抽查。产品质量监督检验数据在同一检查周期内应当作为有关部门监督检查的共同依据。企业有权拒绝法律、法规未规定或者未纳入计划的监督检查。

[第 9 条 · 企业拒绝监督检查 · 查看 Lean 形式化](新疆维吾尔自治区产品质量监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业拒绝监督检查。企业有权拒绝法律、法规未规定或者未纳入计划的监督检查。 -/
def EnterpriseMayRefuse (providedByLaw includedInPlan : Bool) : Prop :=
  providedByLaw = false ∨ includedInPlan = false

theorem missingBasisAllowsRefusal (providedByLaw includedInPlan : Bool)
    (missingBasis : providedByLaw = false) :
    EnterpriseMayRefuse providedByLaw includedInPlan :=
  Or.inl missingBasis

example : EnterpriseMayRefuse false true := by unfold EnterpriseMayRefuse; decide
example : EnterpriseMayRefuse true false := by unfold EnterpriseMayRefuse; decide
example : ¬ EnterpriseMayRefuse true true := by unfold EnterpriseMayRefuse; decide
```

</details>

> 第十一条　产品质量检验机构应当按照规定的程序、检验方法和期限检验产品，出具真实、准确、公正的检验数据和检验结论。
> 被检查者对检验结果有异议的，可在接到检验报告之日起十五日内，向实施监督抽查的市场监督管理部门或者其上级市场监督管理部门申请复检，由受理复检的市场监督管理部门作出复检结论。

[第 11 条 · 异议复检申请 · 查看 Lean 形式化](新疆维吾尔自治区产品质量监督条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 异议复检申请。被检查者有异议的，可在接到检验报告之日起十五日内向实施监督抽查的市场监督管理部门或其上级申请复检。 -/
inductive ReviewAuthority where
  | inspecting
  | superior
  | other
  deriving DecidableEq

def ReviewApplicationAllowed (objects : Bool) (elapsedDays : Nat) (authority : ReviewAuthority) : Prop :=
  objects = true ∧ elapsedDays ≤ 15 ∧
    (authority = .inspecting ∨ authority = .superior)

theorem higherAuthorityAcceptsApplication (objects : Bool) (elapsedDays : Nat)
    (objection : objects = true) (timely : elapsedDays ≤ 15) :
    ReviewApplicationAllowed objects elapsedDays .superior :=
  ⟨objection, timely, Or.inr rfl⟩

example : ReviewApplicationAllowed true 15 .inspecting := by unfold ReviewApplicationAllowed; decide
example : ¬ ReviewApplicationAllowed true 16 .superior := by unfold ReviewApplicationAllowed; decide
example : ¬ ReviewApplicationAllowed true 15 .other := by unfold ReviewApplicationAllowed; decide
```

</details>

### [新疆维吾尔自治区人口与计划生育条例](https://wjw.xinjiang.gov.cn/hfpc/zcwj/202206/08522918e7484cdc9813a66a90635d3b.shtml)

2022年5月27日修订。

> 第二十条　公民依法办理结婚登记后，除国家规定的婚假外，增加婚假二十天。符合规定生育的夫妻，除国家规定的产假外，给予女方增加产假六十天，男方护理假二十天。
> 符合规定生育的夫妻，在子女零至三周岁期间，每年各享受不少于十天的父母育儿假，州、市（地）人民政府（行政公署）可以根据本地区实际具体规定。
> 婚假、产假、护理假、育儿假期间，薪酬待遇不受影响。
> 公民实行计划生育手术，按国家规定休假，薪酬待遇不受影响。

[第 20 条 · 第二款 · 查看 Lean 形式化](新疆维吾尔自治区人口与计划生育条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsMinimum (a b : Nat) : Prop := 10 ≤ a ∧ 10 ≤ b

theorem lowerBound (a b : Nat) (h : meetsMinimum a b) :
    20 ≤ a + b ∧ (a + b = 20 ↔ a = 10 ∧ b = 10) := by
  unfold meetsMinimum at h
  omega

example : meetsMinimum 10 12 := by unfold meetsMinimum; omega
example : ¬ meetsMinimum 9 11 := by unfold meetsMinimum; omega
```

</details>

### [新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda)

索引公布日 2023-10-05，施行日 2023-10-05。

> 第七条　代表建议应当实事求是，简明扼要，一事一议，内容明确，做到有情况、有分析、有具体意见。
> 代表通过代表建议办理系统提交的代表建议，应当由代表本人确认；以书面形式提交的代表建议，应当使用统一印制的代表建议专用纸，并亲笔签名。

[第 7 条 · 提交形式 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提交形式。通过系统提交须代表本人确认，书面提交须使用统一印制专用纸并亲笔签名。 -/
inductive Art7Submission where
  | system (confirmedByRepresentative : Bool)
  | paper (officialPaper handwrittenSignature : Bool)

def art7FormSatisfied : Art7Submission → Bool
  | .system confirmedByRepresentative => confirmedByRepresentative
  | .paper officialPaper handwrittenSignature => officialPaper && handwrittenSignature

theorem art7_paper_requires_signature (officialPaper : Bool) :
    art7FormSatisfied (.paper officialPaper false) = false := by
  cases officialPaper <;> rfl

example : art7FormSatisfied (.system true) = true := by decide
example : art7FormSatisfied (.paper false true) = false := by decide
```

</details>

> 第十二条　承办单位对代表建议应当及时研究，对不属于本单位职责范围内的，应当在收到之日起七个工作日内，向交办机关说明情况，经同意后退回，不得滞压或者自行转办。
> 承办单位合并、撤销或者部分职能调整的，由继续行使其工作职权的单位负责。

[第 12 条 · 职责范围外建议的退回程序 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责范围外建议的退回程序。承办单位应在收到后七个工作日内向交办机关说明情况，经同意后退回，不得自行转办。 -/
def art12ReturnComplies
    (workdaysToExplain : Nat)
    (explainedToAssigningAuthority consentBeforeReturn returned selfTransferred : Bool) : Bool :=
  decide (workdaysToExplain ≤ 7) && explainedToAssigningAuthority &&
    consentBeforeReturn && returned && !selfTransferred

theorem art12_late_explanation (workdays : Nat) (late : 7 < workdays)
    (explained consent returned selfTransferred : Bool) :
    art12ReturnComplies workdays explained consent returned selfTransferred = false := by
  simp [art12ReturnComplies, Nat.not_le_of_gt late]

example : art12ReturnComplies 7 true true true false = true := by decide
example : art12ReturnComplies 6 true false true false = false := by decide
```

</details>

### [新疆维吾尔自治区人民代表大会代表议案处理办法](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第五条　代表议案应当符合下列条件：
> （一）由十名以上代表联名向自治区人民代表大会提出；
> （二）内容属于自治区人民代表大会及其常务委员会职权范围内的事项；
> （三）要求列入自治区人民代表大会及其常务委员会会议议程进行审议的事项。

[第 5 条 · 自治区人大代表议案的提出条件 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会代表议案处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区人大代表议案的提出条件。由十名以上代表联名向自治区人民代表大会提出，内容在职权范围内，且要求列入会议议程审议。 -/
def motionRequirements
    (signers : Nat) (submittedToCongress withinPowers requestsAgenda : Bool) : Prop :=
  10 ≤ signers ∧ submittedToCongress = true ∧ withinPowers = true ∧ requestsAgenda = true

theorem fewerThanTenFailsArticle5 (signers : Nat) (h : signers < 10)
    (submittedToCongress withinPowers requestsAgenda : Bool) :
    ¬ motionRequirements signers submittedToCongress withinPowers requestsAgenda := by
  intro requirements
  exact (Nat.not_le_of_lt h) requirements.1

example : motionRequirements 10 true true true := by
  unfold motionRequirements
  decide
example : ¬ motionRequirements 9 true true true := by
  unfold motionRequirements
  decide
```

</details>

> 第十一条　代表议案一般在大会会议期间提出。符合议案基本条件，准备成熟的，也可以在大会闭会期间提出。

[第 11 条 · 代表议案的提出时段 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会代表议案处理办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案的提出时段。一般在会议期间提出。闭会期间也可提出同时符合基本条件且准备成熟的议案。 -/
def motionTiming (inSession meetsBasicRequirements ready : Bool) : Bool :=
  inSession || (meetsBasicRequirements && ready)

theorem recessRequiresReadinessArticle11 (meetsBasicRequirements ready : Bool) :
    motionTiming false meetsBasicRequirements ready = true ↔
      meetsBasicRequirements = true ∧ ready = true := by
  cases meetsBasicRequirements <;> cases ready <;> decide

example : motionTiming false true true = true := by decide
example : motionTiming false true false = false := by decide
```

</details>

### [新疆维吾尔自治区人民代表大会常务委员会人事任免办法](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9)

索引公布日 2018-05-20，施行日 2018-05-20。

> 第十九条　自治区人大常委会通过人事任免案、撤销职务案时，采用无记名投票（含电子表决器）方式，也可采用其他方式。常委会组成人员对提请任免的人选可以表示赞成、反对或者弃权。表决人事任免案、撤销职务案由常委会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。

[第 19 条 · 人事任免案和撤销职务案的表决票数 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会人事任免办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人事任免案和撤销职务案的表决票数。同意票须超过常委会全体组成人员人数的一半。 -/
def proposalPasses (totalMembers affirmativeVotes : Nat) : Bool :=
  decide (totalMembers < 2 * affirmativeVotes)

theorem exactHalfDoesNotPass (affirmativeVotes : Nat) :
    proposalPasses (2 * affirmativeVotes) affirmativeVotes = false := by
  simp [proposalPasses]

example : proposalPasses 10 6 = true := by decide
example : proposalPasses 10 5 = false := by decide
```

</details>

> 第三十七条　自治区人大常委会五分之一以上的组成人员书面联名，可以提出撤销由常委会任命的地方国家机关工作人员职务的议案，由主任会议决定是否提请常委会会议审议。主任会议决定提请常委会会议审议的，被提出撤销职务的人员可以到会陈述意见或者提交书面意见；主任会议决定不提请常委会会议审议的，向提出议案的组成人员予以说明。

[第 37 条 · 书面联名撤职议案的提出条件 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会人事任免办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面联名撤职议案的提出条件。涉及常委会任命的地方国家机关工作人员，书面联名人数达到常委会组成人员五分之一以上即可提出撤职议案。 -/
def maySubmitRemovalMotion (written appointedByCommittee : Bool)
    (totalMembers signatories : Nat) : Bool :=
  written && appointedByCommittee && decide (totalMembers ≤ 5 * signatories)

theorem oneFifthMaySubmitRemovalMotion (signatories : Nat) :
    maySubmitRemovalMotion true true (5 * signatories) signatories = true := by
  simp [maySubmitRemovalMotion]

example : maySubmitRemovalMotion true true 50 10 = true := by decide
example : maySubmitRemovalMotion true true 50 9 = false := by decide
example : maySubmitRemovalMotion false true 50 10 = false := by decide
```

</details>

### [新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265)

国家库快照版本 2c90e5ba6a291d8f016d71d00c1f6265。

> 第三条　地区人大工作委员会由主任一人，副主任若干人，秘书长一人，委员11至15人组成。主任、副主任、秘书长和委员由派出机关任免。主任、副主任、秘书长和委员不得担任地方国家行政机关、审判机关、检察机关的职务。

[第 3 条 · 地区人大工作委员会组成人数 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地区人大工作委员会组成人数。主任和秘书长各一人，委员为十一至十五人。副主任人数及任免、兼任规定不纳入此模型。 -/
def compositionCounts (directors secretaries members : Nat) : Prop :=
  directors = 1 ∧ secretaries = 1 ∧ 11 ≤ members ∧ members ≤ 15

theorem memberCountWithinBounds {directors secretaries members : Nat}
    (h : compositionCounts directors secretaries members) : 11 ≤ members ∧ members ≤ 15 :=
  h.2.2

example : compositionCounts 1 1 11 := by unfold compositionCounts; decide
example : compositionCounts 1 1 15 := by unfold compositionCounts; decide
example : ¬ compositionCounts 1 1 16 := by unfold compositionCounts; decide
example : ¬ compositionCounts 2 1 12 := by unfold compositionCounts; decide
```

</details>

> 第四条　地区人大工作委员会按照民主集中制的原则实行集体领导。地区人大工作委员会会议每季度至少举行一次，由主任召集，主任也可以委托副主任召集。地区人大工作委员会主任、副主任和秘书长组成主任会议，处理委员会的日常工作。重要问题由工作委员会会议讨论决定。

[第 4 条 · 工作委员会季度会议与召集 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作委员会季度会议与召集。每季度至少举行一次工作委员会会议，由主任或受主任委托的副主任召集。 -/
inductive Convener where
  | chair
  | deputy (delegated : Bool)
  | other

def authorizedConvener : Convener → Bool
  | .chair => true
  | .deputy delegated => delegated
  | .other => false

def quarterMeetingSatisfied (conveners : List Convener) : Bool :=
  !conveners.isEmpty && conveners.all authorizedConvener

theorem chairAndDelegateShareFrequencyRule (conveners : List Convener) :
    quarterMeetingSatisfied (.chair :: conveners) =
      quarterMeetingSatisfied (.deputy true :: conveners) := by
  rfl

example : quarterMeetingSatisfied [.chair, .deputy true] = true := by decide
example : quarterMeetingSatisfied [.deputy false] = false := by decide
example : quarterMeetingSatisfied [] = false := by decide
```

</details>

### [新疆维吾尔自治区人民代表大会常务委员会组成人员守则](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8)

索引公布日 2018-05-20，施行日 2018-05-20。

> 第八条　常委会组成人员应当参加常委会组织的各项活动，除自治区党政主要领导安排的重要活动、参加中组部安排的学习和经批准的出国学习外，应当服从常委会工作安排，主动做好常委会安排的各项工作。

[第 8 条 · 常委会组成人员服从工作安排义务的明列例外 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会组成人员守则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会组成人员服从工作安排义务的明列例外。例外为自治区党政主要领导安排的重要活动、中组部安排的学习或经批准的出国学习。 -/
def article8WorkArrangementException (majorActivity centralStudy overseasStudyApproved : Bool) : Bool :=
  majorActivity || centralStudy || overseasStudyApproved
theorem article8_unapproved_study :
    article8WorkArrangementException false false false = false := by decide
example : article8WorkArrangementException false false true = true := by decide
example : article8WorkArrangementException false true false = true := by decide
example : article8WorkArrangementException false false false = false := by decide
```

</details>

> 第十七条　常委会组成人员不能正常履行职责，一年内累计两次不能出席常委会会议的，由常委会主任或者主任委托的副主任进行约谈；未经批准缺席常委会会议一次或者一年内累计三次未出席常委会会议，应当按程序辞去常委会组成人员职务。
> 常委会组成人员未经批准缺席分组会议、联组会议一次或者一年内累计未参加分组会议、联组会议的次数达到开会次数三分之一的，也应当按程序辞去常委会组成人员职务。

[第 17 条 · 缺席会议触发的辞职条件 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会组成人员守则.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缺席会议触发的辞职条件。常委会会议或分组、联组会议一次未经批准缺席即可触发。年度内常委会会议缺席累计三次，或者分组、联组会议累计缺席达到开会次数三分之一且实际有开会时，也触发。 -/
def article17MustResign
    (unapprovedFull unapprovedGroup : Bool) (fullAbsent groupAbsent groupHeld : Nat) : Bool :=
  unapprovedFull || unapprovedGroup || decide (3 ≤ fullAbsent) ||
    decide (0 < groupHeld ∧ groupHeld ≤ 3 * groupAbsent)
theorem article17_one_third_boundary (missed : Nat) (h : 0 < missed) :
    article17MustResign false false 0 missed (3 * missed) = true := by
  have positive : 0 < 3 * missed := by omega
  simp [article17MustResign, positive]
example : article17MustResign false false 0 2 6 = true := by decide
example : article17MustResign false false 2 2 7 = false := by decide
example : article17MustResign false true 0 1 20 = true := by decide
```

</details>

### [新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913)

索引公布日 2022-10-07，施行日 2022-10-07。

> 第九条　下列机关或者人员可以依法向常务委员会提出有关重大事项的议案：
> （一）常务委员会主任会议；
> （二）自治区人民政府；
> （三）自治区人民代表大会专门委员会；
> （四）常务委员会组成人员五人以上联名。

[第 9 条 · 重大事项议案提案主体 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项议案提案主体。主任会议、自治区人民政府、自治区人大专门委员会和至少五名常委会组成人员联名可依法提出议案。 -/
inductive ProposalSponsor where
  | chairMeeting
  | regionalGovernment
  | specialCommittee
  | jointMembers (count : Nat)
  | other

def eligibleSponsor : ProposalSponsor → Prop
  | .chairMeeting | .regionalGovernment | .specialCommittee => True
  | .jointMembers count => 5 ≤ count
  | .other => False

theorem fewerThanFiveMembersCannotPropose (count : Nat) (insufficient : count < 5) :
    ¬ eligibleSponsor (.jointMembers count) := by
  exact Nat.not_le_of_gt insufficient

example : eligibleSponsor (.jointMembers 5) := by unfold eligibleSponsor; decide
example : ¬ eligibleSponsor (.jointMembers 4) := by unfold eligibleSponsor; decide
```

</details>

> 第十三条　重大事项议案、报告一般应当在常务委员会会议举行的二十日前报常务委员会办事机构。因特殊情况需要临时报告的除外。

[第 13 条 · 重大事项议案、报告送达期限 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项议案、报告送达期限。议案、报告一般须至少提前二十日送达，因特殊情况需要临时报告的适用例外。 -/
def meetsSubmissionDeadline (daysBefore : Nat) (specialTemporaryReport : Bool) : Prop :=
  20 ≤ daysBefore ∨ specialTemporaryReport = true

theorem shortNoticeRequiresSpecialReport (daysBefore : Nat) (short : daysBefore < 20)
    (specialTemporaryReport : Bool)
    (timely : meetsSubmissionDeadline daysBefore specialTemporaryReport) :
    specialTemporaryReport = true := by
  exact timely.resolve_left (Nat.not_le_of_gt short)

example : meetsSubmissionDeadline 20 false := by unfold meetsSubmissionDeadline; decide
example : meetsSubmissionDeadline 19 true := by unfold meetsSubmissionDeadline; decide
example : ¬ meetsSubmissionDeadline 19 false := by unfold meetsSubmissionDeadline; decide
```

</details>

### [新疆维吾尔自治区人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f)

索引公布日 2022-10-10，施行日 2022-10-10。

> 第七条　常务委员会会议应当有常务委员会全体组成人员的过半数出席，始得举行。
> 遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。

[第 7 条 · 会议出席门槛及视频出席条件 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议出席门槛及视频出席条件。常务委员会会议须由全体组成人员过半数出席；通过网络视频出席须有特殊情况并经主任会议决定。 -/
def attendanceMeetsRequirements
    (members attending : Nat) (usesVideo specialSituation chairDecision : Bool) : Bool :=
  decide (members < 2 * attending) && (!usesVideo || (specialSituation && chairDecision))

theorem halfAttendanceInsufficient (attending : Nat) :
    attendanceMeetsRequirements (2 * attending) attending true true true = false := by
  simp [attendanceMeetsRequirements]

example : attendanceMeetsRequirements 10 6 true true true = true := by decide
example : attendanceMeetsRequirements 10 6 true true false = false := by decide
example : attendanceMeetsRequirements 10 5 false false false = false := by decide
```

</details>

> 第十一条　常务委员会举行会议的七日前，常务委员会办事机构应当将开会日期、地点、建议会议议程等事项，通知常务委员会组成人员以及列席人员；临时召集的会议，可以临时通知。
> 地方性法规草案、具有法规性质的决议、决定草案及起草说明、审议结果的报告和相关资料，常务委员会办事机构应当在举行会议的五日前发送常务委员会组成人员。

[第 11 条 · 会议信息通知及材料发送期限 · 查看 Lean 形式化](新疆维吾尔自治区人民代表大会常务委员会议事规则.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议信息通知及材料发送期限。通常须至少提前七日通知组成人员与列席人员，临时召集可临时通知；指定会议材料须至少提前五日发送组成人员。 -/
def meetingNoticeMeetsDeadlines
    (temporaryMeeting : Bool) (noticeDays materialDays : Nat) : Bool :=
  (temporaryMeeting || decide (7 ≤ noticeDays)) && decide (5 ≤ materialDays)

theorem temporaryMeetingStillRequiresMaterialsDeadline (noticeDays materialDays : Nat) :
    meetingNoticeMeetsDeadlines true noticeDays materialDays = decide (5 ≤ materialDays) := by
  simp [meetingNoticeMeetsDeadlines]

example : meetingNoticeMeetsDeadlines true 0 5 = true := by decide
example : meetingNoticeMeetsDeadlines true 0 4 = false := by decide
example : meetingNoticeMeetsDeadlines false 6 5 = false := by decide
example : meetingNoticeMeetsDeadlines false 7 5 = true := by decide
```

</details>

### [新疆维吾尔自治区人民调解条例](https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2)

索引公布日 2022-10-06，施行日 2022-12-01。

> 第二十五条　人民调解委员会不得受理调解下列纠纷：
> （一）法律、法规规定只能由专门机关管辖处理的纠纷；
> （二）法律、法规禁止采用人民调解方式解决的纠纷；
> （三）人民法院、有关行政机关、仲裁机构已经受理（委托调解的除外）或者解决的纠纷；
> （四）一方当事人明确拒绝调解的纠纷。

[第 25 条 · 人民调解不予受理条件 · 查看 Lean 形式化](新疆维吾尔自治区人民调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解不予受理条件。检查专属管辖、法定禁止、有关机构已受理或已解决，以及当事人拒绝等条件。委托调解例外只适用于已经受理的情形。 -/
def barredFromMediation (exclusiveJurisdiction prohibited accepted resolved referred refused : Bool) : Bool :=
  resolved || exclusiveJurisdiction || prohibited || (accepted && !referred) || refused

theorem resolved_dispute_barred_even_if_referred
    (exclusiveJurisdiction prohibited accepted refused : Bool) :
    barredFromMediation exclusiveJurisdiction prohibited accepted true true refused = true := rfl

example : barredFromMediation false false true false true false = false := rfl
example : barredFromMediation false false true false false false = true := rfl
```

</details>

> 第三十条　人民调解委员会调解民间纠纷，一般在受理纠纷之日起三十日内调结。需要专家咨询或者鉴定的，专家咨询或者鉴定时间不计入调解期限。因特殊情况需要延长期限的，人民调解员和双方当事人可以约定延长调解期限。超过调解期限未达成调解协议的，视为调解不成。

[第 30 条 · 调解期间与逾期后果 · 查看 Lean 形式化](新疆维吾尔自治区人民调解条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调解期间与逾期后果。从实际经过日数中扣除不计入期限且已去重的咨询或鉴定日数，加计依条文有效约定的延长日数。仅在超期且未达成协议时视为调解不成。 -/
def deemedUnsuccessful (elapsed excluded extension : Nat) (agreement : Bool) : Prop :=
  30 + extension < elapsed - excluded ∧ agreement = false

theorem adjusted_day_thirty_within_deadline (elapsed excluded : Nat)
    (h : elapsed - excluded = 30) :
    ¬ deemedUnsuccessful elapsed excluded 0 false := by
  intro hFailure
  unfold deemedUnsuccessful at hFailure
  rw [h] at hFailure
  exact (Nat.lt_irrefl 30) hFailure.1

example : deemedUnsuccessful 36 3 2 false := by
  unfold deemedUnsuccessful
  decide
example : ¬ deemedUnsuccessful 35 3 2 false := by
  unfold deemedUnsuccessful
  decide
```

</details>

### [新疆维吾尔自治区优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488)

索引公布日 2025-07-30，施行日 2025-10-01。

> 第十七条　自治区人民政府应当建立健全统一规范、信息共享的公共资源交易平台体系，制定公共资源交易目录，并向社会公布。除法律、行政法规另有规定外，列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。

[第 17 条 · 第二句的目录内公共资源交易及法定例外 · 查看 Lean 形式化](新疆维吾尔自治区优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句的目录内公共资源交易及法定例外。列入目录且无法律、行政法规另行规定时，依法采用竞争性方式并在公共资源交易平台交易。 -/
def meetsArticle17 (listed legalException competitive onPlatform : Bool) : Bool :=
  !(listed && !legalException) || (competitive && onPlatform)

theorem listed_transaction_requires_both (competitive onPlatform : Bool) :
    meetsArticle17 true false competitive onPlatform = true ↔
      competitive = true ∧ onPlatform = true := by
  cases competitive <;> cases onPlatform <;> decide

example : meetsArticle17 true false true true = true := by decide
example : meetsArticle17 true false true false = false := by decide
example : meetsArticle17 true true false false = true := by decide
```

</details>

> 第三十一条　各级人民政府及有关部门应当按照法定权限加强政府投资项目、政府采购项目审批管理和政府投资资金预算管理。工程建设和货物、服务采购未纳入预算或者未落实资金来源的，不得开工、采购，不得违法违规举借债务，不得以任何方式要求企业垫资建设或者服务。

[第 31 条 · 第二句的工程开工和货物、服务采购资金条件 · 查看 Lean 形式化](新疆维吾尔自治区优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句的工程开工和货物、服务采购资金条件。工程建设和货物、服务采购有一项资金条件欠缺时，即触发开工或采购禁止。 -/
def fundingBlocksStart (budgeted fundsSecured : Bool) : Bool :=
  !budgeted || !fundsSecured

theorem budget_and_funding_required (budgeted fundsSecured : Bool) :
    fundingBlocksStart budgeted fundsSecured = false ↔
      budgeted = true ∧ fundsSecured = true := by
  cases budgeted <;> cases fundsSecured <;> decide

example : fundingBlocksStart true true = false := by decide
example : fundingBlocksStart true false = true := by decide
example : fundingBlocksStart false true = true := by decide
```

</details>

### [新疆维吾尔自治区体育发展条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d)

国家库快照版本 2c90e5b96c128b4c016d716a504b2d9d。

> 第十六条　学校的体育场地、设施在法定节假日和学校寒、暑假期间也应当向学生开放。
> 学校用于开展体育活动的经费不得低于自治区规定的标准。

[第 16 条 · 学校假期设施开放及体育经费下限 · 查看 Lean 形式化](新疆维吾尔自治区体育发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校假期设施开放及体育经费下限。法定节假日和学校寒暑假期间向学生开放体育设施；体育活动经费达到自治区标准。 -/
def schoolSportsCompliant
    (holidayOpen winterOpen summerOpen : Bool)
    (funding minimum : Nat) : Prop :=
  holidayOpen = true ∧ winterOpen = true ∧ summerOpen = true ∧ minimum ≤ funding

theorem failsIfWinterClosedOrUnderfunded
    (holidayOpen winterOpen summerOpen : Bool) (funding minimum : Nat)
    (failure : winterOpen = false ∨ funding < minimum) :
    ¬ schoolSportsCompliant holidayOpen winterOpen summerOpen funding minimum := by
  intro compliant
  rcases failure with closed | insufficient
  · exact Bool.noConfusion (closed.symm.trans compliant.2.1)
  · exact (Nat.not_lt_of_ge compliant.2.2.2) insufficient

example : schoolSportsCompliant true true true 100 100 := by
  unfold schoolSportsCompliant
  decide

example : ¬ schoolSportsCompliant true true true 99 100 := by
  unfold schoolSportsCompliant
  decide
```

</details>

> 第十八条　鼓励国家机关、企事业单位和其他组织将其体育设施向社会开放，提高体育设施的利用率。国家投资兴建的公共体育场所对进行健身活动的残疾人和65岁以上老年人免费开放。

[第 18 条 · 国家投资公共体育场所的强制免费开放 · 查看 Lean 形式化](新疆维吾尔自治区体育发展条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家投资公共体育场所的强制免费开放。针对在国家投资兴建的公共体育场所进行健身活动者，残疾或年满65岁可触发免费开放义务。 -/
def freeAccessRequired
    (stateFundedPublicVenue exercising disabled : Bool) (age : Nat) : Prop :=
  stateFundedPublicVenue = true ∧ exercising = true ∧ (disabled = true ∨ 65 ≤ age)

theorem under65QualifiesByDisability (disabled : Bool) (age : Nat) (young : age < 65) :
    freeAccessRequired true true disabled age ↔ disabled = true := by
  constructor
  · intro eligible
    exact eligible.2.2.resolve_right (Nat.not_le_of_gt young)
  · intro qualifies
    exact ⟨rfl, rfl, Or.inl qualifies⟩

example : freeAccessRequired true true false 65 := by
  unfold freeAccessRequired
  decide

example : ¬ freeAccessRequired true true false 64 := by
  unfold freeAccessRequired
  decide
```

</details>

### [新疆维吾尔自治区便民警务站条例](https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f)

索引公布日 2022-06-01，施行日 2022-06-01。

> 第六条　县级以上人民政府应当加强便民警务站用房、训练场所等基础设施的标准化、规范化建设，并将其纳入城镇规划，统筹实施。
> 便民警务站工作所需经费纳入本级财政预算，并根据当地社会治安形势需要、经济社会发展水平和财力状况实行动态调整。

[第 6 条 · 第二款财政预算 · 查看 Lean 形式化](新疆维吾尔自治区便民警务站条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款财政预算。工作所需经费纳入本级财政预算，并按条文所列因素动态调整。 -/
def stationFundingComplies (inLocalBudget adjustsByStatutoryFactors : Bool) : Bool :=
  inLocalBudget && adjustsByStatutoryFactors

theorem stationFundingRequiresAdjustment (budget : Bool)
    (h : stationFundingComplies budget false = true) : False := by
  cases budget <;> contradiction

example : stationFundingComplies true true = true := by decide
example : stationFundingComplies true false = false := by decide
example : stationFundingComplies false true = false := by decide
```

</details>

> 第七条　县级公安机关主管便民警务站工作，具体负责便民警务站的运行管理、工作考评和督导检查工作。
> 机构编制、发展和改革、自然资源、住房和城乡建设、财政、人力资源和社会保障等部门应当按照各自职责，做好便民警务站的相关工作。

[第 7 条 · 第二款相关部门职责 · 查看 Lean 形式化](新疆维吾尔自治区便民警务站条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款相关部门职责。机构编制等部门按各自职责做好相关工作。 -/
inductive SupportingDepartment where
  | staffing | developmentReform | naturalResources | housingConstruction
  | finance | humanResourcesSocialSecurity
  deriving DecidableEq

def owesRelatedAdministrativeWork (_department : SupportingDepartment)
    (relatedWork withinOwnRemit : Bool) : Bool :=
  relatedWork && withinOwnRemit

theorem financeDepartmentDutyWithinRemit (relatedWork : Bool)
    (h : owesRelatedAdministrativeWork .finance relatedWork false = true) : False := by
  cases relatedWork <;> contradiction

example : owesRelatedAdministrativeWork .staffing true true = true := by decide
example : owesRelatedAdministrativeWork .finance true false = false := by decide
example : owesRelatedAdministrativeWork .naturalResources false true = false := by decide
```

</details>

### [新疆维吾尔自治区促进政务服务便利化条例](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281)

索引公布日 2021-09-28，施行日 2021-11-01。

> 第十七条　申请办理政务服务事项,申请人应当按照办事指南的要求提交相应申请材料,并对申请材料的真实性和有效性负责。通过一体化平台已经提交电子申请材料的,行政机关不得要求申请人另行提交内容相同的纸质申请材料。
> 行政机关能够通过数据共享获取的信息,不得要求申请人另行提供。申请人认为共享信息错误或者不齐备的,应当向行政机关提供有关材料,行政机关应当对其提供的材料予以核实。

[第 17 条 · 同一内容的纸质材料及共享信息 · 查看 Lean 形式化](新疆维吾尔自治区促进政务服务便利化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一内容的纸质材料及共享信息。线上已提交同内容电子材料或机关可取得共享信息时，分别禁止相应重复索要；申请人认为共享信息有误或不齐，应提供有关材料，机关应核实。 -/
def duplicatePaperBarred (platformSubmission sameContent : Bool) : Bool :=
  platformSubmission && sameContent

def separateInformationRequestBarred (availableBySharing : Bool) : Bool :=
  availableBySharing

def applicantMustSupplyCorrection (believesIncorrect believesIncomplete : Bool) : Bool :=
  believesIncorrect || believesIncomplete

def authorityMustVerifyCorrection (believesIncorrect believesIncomplete materialsProvided : Bool) : Bool :=
  applicantMustSupplyCorrection believesIncorrect believesIncomplete && materialsProvided

theorem duplicatePaperBanAndVerification (incorrect incomplete : Bool)
    (h : applicantMustSupplyCorrection incorrect incomplete = true) :
    duplicatePaperBarred true true = true ∧
      authorityMustVerifyCorrection incorrect incomplete true = true := by
  exact ⟨rfl, by simp [authorityMustVerifyCorrection, h]⟩

example : duplicatePaperBarred true false = false := by decide
example : separateInformationRequestBarred true = true := by decide
example : authorityMustVerifyCorrection false true true = true := by decide
example : authorityMustVerifyCorrection true false false = false := by decide
```

</details>

> 第十九条　行政机关对受理的政务服务申请，经审查属于即时办理的政务服务事项,申请材料齐全，符合法定形式、法定条件和标准的,应当即时办结。
> 除即时办结的政务服务事项外,行政机关应当在办事指南载明的期限内办结；规定期限内不能办结的,应当将延长期限及理由书面告知申请人。
> 行政机关对受理的政务服务申请，经审查不予批准的,应当依法作出书面决定、说明理由,并告知申请人投诉举报、行政复议、行政诉讼等救济途径。

[第 19 条 · 已受理申请的即时办结、延期告知和不予批准 · 查看 Lean 形式化](新疆维吾尔自治区促进政务服务便利化条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已受理申请的即时办结、延期告知和不予批准。即时办理须材料齐全且符合法定形式、条件和标准；其他事项不能按指南期限办结时，书面告知延长期限和理由；审查不予批准时作书面决定，说明理由并告知救济途径。 -/
def immediateCompletionRequired
    (immediateService complete lawfulForm lawfulConditions lawfulStandards : Bool) : Bool :=
  immediateService && complete && lawfulForm && lawfulConditions && lawfulStandards

def writtenExtensionWithPeriodAndReasonsRequired
    (immediateService cannotMeetGuideDeadline : Bool) : Bool :=
  !immediateService && cannotMeetGuideDeadline

def writtenRejectionWithReasonsAndRemediesRequired (approvalDeniedOnReview : Bool) : Bool :=
  approvalDeniedOnReview

theorem immediateCaseDoesNotTriggerGuideExtension (cannotMeet : Bool) :
    immediateCompletionRequired true true true true true = true ∧
      writtenExtensionWithPeriodAndReasonsRequired true cannotMeet = false := by
  exact ⟨rfl, rfl⟩

example : immediateCompletionRequired true true false true true = false := by decide
example : writtenExtensionWithPeriodAndReasonsRequired false true = true := by decide
example : writtenRejectionWithReasonsAndRemediesRequired true = true := by decide
```

</details>

### [新疆维吾尔自治区促进新型墙体材料发展应用条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十一条　企业申请新型墙体材料认定的，应当向自治区住房和城乡建设主管部门提出书面申请。
> 自治区住房和城乡建设主管部门自收到书面申请之日起十五个工作日内进行认定，对符合条件的，发给新型墙体材料认定证书；对不符合条件的，应当书面通知申请人并说明理由。
> 经认定的新型墙体材料，由自治区住房和城乡建设行政主管部门向社会公布。
> 认定新型墙体材料不得收取费用。

[第 11 条 · 第二款认定期限和办理结果 · 查看 Lean 形式化](新疆维吾尔自治区促进新型墙体材料发展应用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款认定期限和办理结果。收到书面申请后十五个工作日内进行认定，符合条件发证，不符合条件书面通知并说明理由。 -/
def art11RecognitionResultValid (workingDays : Nat) (eligible issued writtenReasons : Bool) : Prop :=
  workingDays ≤ 15 ∧ (if eligible then issued = true else writtenReasons = true)

theorem timelyEligibleRecognitionIssuesCertificate (days : Nat) (issued writtenReasons : Bool)
    (h : art11RecognitionResultValid days true issued writtenReasons) : issued = true :=
  h.2

example : art11RecognitionResultValid 15 true true false := by unfold art11RecognitionResultValid; decide
example : ¬ art11RecognitionResultValid 16 true true false := by unfold art11RecognitionResultValid; decide
example : ¬ art11RecognitionResultValid 15 false false false := by unfold art11RecognitionResultValid; decide
```

</details>

> 第十七条　违反本条例第十四条规定的，由住房和城乡建设行政主管部门处以三万元以上五万元以下罚款。

[第 17 条 · 违反第十四条的罚款幅度 · 查看 Lean 形式化](新疆维吾尔自治区促进新型墙体材料发展应用条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十四条的罚款幅度。违反第十四条规定的罚款幅度为三万元至五万元。 -/
def art17FineInRange (yuan : Nat) : Prop :=
  30000 ≤ yuan ∧ yuan ≤ 50000

theorem wallMaterialFineIncludesEndpoints : art17FineInRange 30000 ∧ art17FineInRange 50000 := by
  unfold art17FineInRange
  decide

example : art17FineInRange 42000 := by unfold art17FineInRange; decide
example : ¬ art17FineInRange 29999 := by unfold art17FineInRange; decide
example : ¬ art17FineInRange 50001 := by unfold art17FineInRange; decide
```

</details>

### [新疆维吾尔自治区保守国家秘密条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc)

索引公布日 2025-11-26，施行日 2026-03-01。

> 第十一条　县级以上人民政府及其有关部门应当加强保密队伍建设和人才培养，完善人才引进、培养选拔、任用交流、职称评定等相关激励保障措施。自治区保密行政管理部门应当建立保密工作专家咨询机制。

[第 11 条 · 第一句，人才培养及激励保障 · 查看 Lean 形式化](新疆维吾尔自治区保守国家秘密条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句，人才培养及激励保障。县级以上人民政府及其有关部门应当加强队伍建设和人才培养，并完善人才引进、培养选拔、任用交流和职称评定等保障措施。 -/
def personnelSupportReady (recruitment training exchange titleReview : Bool) : Bool :=
  recruitment && training && exchange && titleReview

theorem missingExchangeSupport (recruitment training titleReview : Bool) :
    personnelSupportReady recruitment training false titleReview = false := by
  cases recruitment <;> cases training <;> cases titleReview <;> rfl

example : personnelSupportReady true true true true = true := rfl
example : personnelSupportReady true false true true = false := rfl
```

</details>

> 第三十三条　机关、单位应当依法保障涉密人员的合法权益。对因履行保密义务导致合法权益受到影响或者限制的涉密人员依法给予补偿，在职称评聘、评优评先、晋升提拔等方面采取倾斜或者保护措施。
> 机关、单位在职责范围内加强对涉密人员个人信息的保护，保障涉密人员个人信息安全。

[第 33 条 · 第一款，权益受影响时的补偿及保护 · 查看 Lean 形式化](新疆维吾尔自治区保守国家秘密条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，权益受影响时的补偿及保护。涉密人员因履行保密义务导致合法权益受到影响或限制的，依法给予补偿，并在职称评聘等方面采取倾斜或者保护措施。 -/
def compensationCondition (causedByDuty affected restricted : Bool) : Bool :=
  causedByDuty && (affected || restricted)

theorem restrictionMeetsCompensationCondition (affected : Bool) :
    compensationCondition true affected true = true := by
  cases affected <;> rfl

example : compensationCondition true true false = true := rfl
example : compensationCondition false true true = false := rfl
```

</details>

### [新疆维吾尔自治区信息化促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab)

施行日 2009-12-01。

> 第四条　县级以上人民政府应当加强信息化工作的领导，重视信息化促进工作，将信息化发展规划纳入本行政区域国民经济和社会发展规划，建立信息化工作领导协调机制，安排信息化专项资金，采取措施推动信息技术开发和应用，鼓励信息化人才的培养和引进，开展信息化知识的宣传、普及与教育，推进信息化进程。

[第 4 条 · 县级以上人民政府的规划、协调、经费和教育义务 · 查看 Lean 形式化](新疆维吾尔自治区信息化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的规划、协调、经费和教育义务。核对规划纳入、协调机制、专项资金及知识宣传普及教育 -/
def article4AdministrativeMeasures (planIncluded coordinationEstablished specialFunds education : Bool) : Bool :=
  planIncluded && coordinationEstablished && specialFunds && education

theorem article4_missingSpecialFunds (planIncluded coordinationEstablished education : Bool) :
    article4AdministrativeMeasures planIncluded coordinationEstablished false education = false := by
  simp [article4AdministrativeMeasures]

example : article4AdministrativeMeasures true true true true = true := by decide
example : article4AdministrativeMeasures true true false true = false := by decide
```

</details>

> 第八条　县级以上人民政府信息化主管部门应当根据上一级信息化发展规划、本行政区域国民经济和社会发展规划，会同有关部门编制本行政区域信息化发展规划，报本级人民政府批准后实施。
> 编制信息化发展规划，应当通过公示、听证等方式广泛征求社会各方面意见。

[第 8 条 · 地方信息化发展规划的编制和批准 · 查看 Lean 形式化](新疆维吾尔自治区信息化促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方信息化发展规划的编制和批准。以上一级规划及本地经济社会发展规划为依据，会同有关部门编制，广泛征求各方面意见，经本级政府批准后实施 -/
def article8PlanReady (upperPlan localDevelopmentPlan jointlyPrepared publicConsultation approved : Bool) : Bool :=
  upperPlan && localDevelopmentPlan && jointlyPrepared && publicConsultation && approved

theorem article8_requiresApproval (upperPlan localDevelopmentPlan jointlyPrepared publicConsultation : Bool) :
    article8PlanReady upperPlan localDevelopmentPlan jointlyPrepared publicConsultation false = false := by
  simp [article8PlanReady]

example : article8PlanReady true true true true true = true := by decide
example : article8PlanReady true true true false true = false := by decide
```

</details>

### [新疆维吾尔自治区信访条例](https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251)

索引公布日 2022-08-09，施行日 2022-08-09。

> 第九条　信访人可以依法委托一至两人作为代理人，代为提出信访事项并参与信访活动。信访代理人代理信访事项的，应当符合法律有关规定，提交授权委托书及本人有效身份证件，并在授权范围内行使代理权。
> 村民委员会、居民委员会可以设立网上信访代办点，方便群众通过网上信访平台反映诉求，查询信访事项办理情况。

[第 9 条 · 委托代理 · 查看 Lean 形式化](新疆维吾尔自治区信访条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托代理。代理人数须为一至二人，且代理行为须依法、提交授权委托书及有效身份证件并在授权范围内。 -/
def ValidRepresentation (count : Nat) (lawful mandate validId withinScope : Bool) : Prop :=
  1 ≤ count ∧ count ≤ 2 ∧ lawful = true ∧ mandate = true ∧
    validId = true ∧ withinScope = true

theorem too_many_representatives (count : Nat) (lawful mandate validId withinScope : Bool)
    (h : 3 ≤ count) : ¬ ValidRepresentation count lawful mandate validId withinScope := by
  intro valid
  have upper := valid.2.1
  omega

example : ValidRepresentation 2 true true true true := by unfold ValidRepresentation; decide
example : ¬ ValidRepresentation 1 true true false true := by unfold ValidRepresentation; decide
```

</details>

> 第十三条　各级机关、单位向信访人出具的告知书和处理、复查、复核意见书等，应当按期送达信访人、填写送达回证并录入信访信息系统。
> 送达可以采取直接送达、留置送达、电子送达、委托送达、邮寄送达、公告送达等方式。

[第 13 条 · 文书送达 · 查看 Lean 形式化](新疆维吾尔自治区信访条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文书送达。相关文书送达须同时具备按期送达、填写送达回证和录入信访信息系统。 -/
def CompletedDelivery (onTime receiptRecorded systemEntry : Bool) : Bool :=
  onTime && receiptRecorded && systemEntry

theorem delivery_requires_system_entry (onTime receiptRecorded systemEntry : Bool)
    (h : CompletedDelivery onTime receiptRecorded systemEntry = true) : systemEntry = true := by
  cases systemEntry <;> simp_all [CompletedDelivery]

example : CompletedDelivery true true true = true := rfl
example : CompletedDelivery true false true = false := rfl
```

</details>

### [新疆维吾尔自治区公共图书馆条例](https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed)

索引公布日 2023-06-03，施行日 2023-07-01。

> 第十九条　在自治区行政区域内的出版单位，应当按照国家法律、法规，将正式出版的图书、报纸、期刊、音像制品、电子出版物等，在出版之日起六十日内，向自治区公共图书馆和本级公共图书馆免费交存不少于三册（件）。
> 鼓励自然人、法人或者其他组织向公共图书馆捐赠正式出版物或者编印的资料及其他文献信息。公共图书馆受赠的，应当出具捐赠凭证。

[第 19 条 · 第一款正式出版物交存 · 查看 Lean 形式化](新疆维吾尔自治区公共图书馆条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款正式出版物交存。按两馆分别适用最低数量的解释核对免费交存、六十日期限和每馆至少三册（件）。原句未写明数量如何分配，分别计数属于模型假设，适用前须另核。 -/
def article19Deposit (inRegion formalPublication : Prop)
    (days regionalCopies localCopies : Nat) (free : Prop) : Prop :=
  inRegion ∧ formalPublication →
    days ≤ 60 ∧ 3 ≤ regionalCopies ∧ 3 ≤ localCopies ∧ free

theorem article19_deposit_requirements
    (h : article19Deposit inRegion formalPublication days regionalCopies localCopies free)
    (hr : inRegion) (hp : formalPublication) :
    days ≤ 60 ∧ 3 ≤ regionalCopies ∧ 3 ≤ localCopies ∧ free :=
  h ⟨hr, hp⟩

example : article19Deposit True True 60 3 3 True := by unfold article19Deposit; decide
example : ¬ article19Deposit True True 60 3 2 True := by unfold article19Deposit; decide
```

</details>

> 第二十三条　公共图书馆依法向社会公众免费开放，开放时间应当遵守国家有关标准。
> 公共图书馆在公休日应当开放，国家法定节假日及自治区规定节假日应当安排开放时间。
> 鼓励公共图书馆实行错时开放、延时开放。

[第 23 条 · 第一、二款免费开放与节假日开放 · 查看 Lean 形式化](新疆维吾尔自治区公共图书馆条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款免费开放与节假日开放。公共图书馆须免费开放、遵守开放时间标准，于公休日开放，并为法定及自治区规定节假日安排开放时间。 -/
def article23Opening (free standards restDay statutory regional : Prop) : Prop :=
  free ∧ standards ∧ restDay ∧ statutory ∧ regional

theorem article23_calendar_obligations
    (h : article23Opening free standards restDay statutory regional) :
    restDay ∧ statutory ∧ regional :=
  h.2.2

example : article23Opening True True True True True := by unfold article23Opening; decide
example : ¬ article23Opening True True True False True := by unfold article23Opening; decide
```

</details>

### [新疆维吾尔自治区公路建设工程质量监督管理条例](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31)

索引公布日 2020-09-19，施行日 2020-09-19。

> 第十条　建设单位应当严格执行合同约定的勘察、设计周期和施工工期。确需调整勘察、设计周期和施工工期的，不得影响工程质量，并应当征得设计、施工单位同意。

[第 10 条 · 公路工程约定周期与工期调整 · 查看 Lean 形式化](新疆维吾尔自治区公路建设工程质量监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路工程约定周期与工期调整。确需调整且不影响质量，并征得设计、施工单位同意 -/
def scheduleAdjustmentAllowed (necessary harmsQuality designConsent contractorConsent : Bool) : Bool :=
  necessary && !harmsQuality && designConsent && contractorConsent

theorem adjustment_requires_contractor_consent (necessary harmsQuality designConsent : Bool) :
    scheduleAdjustmentAllowed necessary harmsQuality designConsent false = false := by
  simp [scheduleAdjustmentAllowed]

example : scheduleAdjustmentAllowed true false true true = true := by decide
example : scheduleAdjustmentAllowed true true true true = false := by decide
```

</details>

> 第二十四条　施工单位应当对进入施工现场的建筑材料、设备设施及建筑构配件按照规定进行质量检验；未经检验或者检验不合格的不得使用。
> 质量检验信息应当予以记录并建档保存。

[第 24 条 · 进场建材、设备设施与构配件的使用限制 · 查看 Lean 形式化](新疆维吾尔自治区公路建设工程质量监督管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进场建材、设备设施与构配件的使用限制。未经检验或检验不合格的不得使用 -/
inductive SiteInspection where
  | pending | failed | passed

def clearsSiteInspection (inspection : SiteInspection) : Bool :=
  match inspection with
  | .passed => true
  | _ => false

theorem failed_inspection_bars_use : clearsSiteInspection .failed = false := rfl

example : clearsSiteInspection .passed = true := by decide
example : clearsSiteInspection .pending = false := by decide
```

</details>

### [新疆维吾尔自治区关键信息基础设施安全保护条例](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa)

索引公布日 2022-03-25，施行日 2022-06-15。

> 第七条　关键信息基础设施涉及的重要行业和领域的主管部门、监督管理部门（以下简称保护工作部门）指导和监督本行业、本领域关键信息基础设施安全保护工作。

[第 7 条 · 保护工作部门的行政职责范围 · 查看 Lean 形式化](新疆维吾尔自治区关键信息基础设施安全保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护工作部门的行政职责范围。重要行业和领域的主管部门、监督管理部门对本行业、本领域承担指导和监督职责。 -/
def sectorGuidanceAndOversightAssigned
    (isCompetentDepartment isSupervisoryDepartment inOwnSector : Bool) : Bool :=
  (isCompetentDepartment || isSupervisoryDepartment) && inOwnSector

theorem outsideSectorHasNoAssignedDuty (competent supervisory : Bool) :
    sectorGuidanceAndOversightAssigned competent supervisory false = false := by
  cases competent <;> cases supervisory <;> rfl

example : sectorGuidanceAndOversightAssigned false true true = true := rfl
example : sectorGuidanceAndOversightAssigned false false true = false := rfl
```

</details>

> 第二十条　各级人民政府及有关部门应当组织开展经常性的关键信息基础设施安全保护法治宣传教育，增强全社会的法治意识和网络安全意识。

[第 20 条 · 法治宣传教育的组织主体和频次 · 查看 Lean 形式化](新疆维吾尔自治区关键信息基础设施安全保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法治宣传教育的组织主体和频次。各级人民政府和有关部门应当组织经常性的法治宣传教育。 -/
def meetsEducationOrganizationDuty
    (isGovernment isRelevantDepartment organizedEducation recurring : Bool) : Bool :=
  !(isGovernment || isRelevantDepartment) || (organizedEducation && recurring)

theorem oneOffEducationFailsRecurrence (relevant : Bool) :
    meetsEducationOrganizationDuty true relevant true false = false := by
  rfl

example : meetsEducationOrganizationDuty false true true true = true := rfl
example : meetsEducationOrganizationDuty false true false true = false := rfl
```

</details>

### [新疆维吾尔自治区农业机械化促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十三条　推广农业机械新技术和新机具，应当适应当地农业生产发展需要，尊重农牧民和农业生产经营组织的意愿，按照试验、示范、培训、推广等程序进行。

[第 13 条 · 农机新技术与新机具推广 · 查看 Lean 形式化](新疆维吾尔自治区农业机械化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农机新技术与新机具推广。核验当地需求、主体意愿及程序先后 -/
def extensionCompliant (suitsLocalNeeds respectsWishes : Bool)
    (trial demonstration training extension : Nat) : Prop :=
  suitsLocalNeeds = true ∧ respectsWishes = true ∧
    trial < demonstration ∧ demonstration < training ∧ training < extension

theorem training_before_extension {needs wishes : Bool} {trial demo training extension : Nat}
    (h : extensionCompliant needs wishes trial demo training extension) :
    training < extension := h.2.2.2.2

example : extensionCompliant true true 0 1 2 3 := by
  unfold extensionCompliant
  decide

example : ¬ extensionCompliant true true 0 1 3 2 := by
  unfold extensionCompliant
  decide
```

</details>

> 第三十九条　农业机械存放场、库、棚等基础设施用地，应当符合国土空间规划，依法办理设施农用地审批手续，按照农用地管理。
> 农业机械化基础设施建设用地严禁占用永久基本农田，不得挪作他用。

[第 39 条 · 农业机械存放场、库、棚等基础设施用地 · 查看 Lean 形式化](新疆维吾尔自治区农业机械化促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业机械存放场、库、棚等基础设施用地。合并用地规划、审批、管理、永久基本农田保护与用途限制 -/
def storageLandCompliant (plan approved agricultural permanentFarmland diverted : Bool) : Prop :=
  plan = true ∧ approved = true ∧ agricultural = true ∧
    permanentFarmland = false ∧ diverted = false

theorem compliant_land_avoids_permanent_farmland
    {plan approved agricultural permanentFarmland diverted : Bool}
    (h : storageLandCompliant plan approved agricultural permanentFarmland diverted) :
    permanentFarmland = false := h.2.2.2.1

example : storageLandCompliant true true true false false := by
  unfold storageLandCompliant
  decide

example : ¬ storageLandCompliant true true true true false := by
  unfold storageLandCompliant
  decide
```

</details>

### [新疆维吾尔自治区农业机械安全监督管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十七条　农业机械安全监督管理执法人员应当依法经培训考核，取得行政执法证件。

[第 17 条 · 行政执法人员资格 · 查看 Lean 形式化](新疆维吾尔自治区农业机械安全监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法人员资格。农业机械安全监督管理执法人员须依法经过培训考核并取得行政执法证件。 -/
def enforcementQualification (lawfulTrainingAndAssessment certificate : Bool) : Bool :=
  lawfulTrainingAndAssessment && certificate

theorem certificateAloneInsufficient :
    enforcementQualification false true = false := rfl

example : enforcementQualification true true = true := rfl
example : enforcementQualification true false = false := rfl
```

</details>

> 第二十七条　因农机事故造成损害的，由责任人按所负责任依法承担损害赔偿。当事人对农业机械事故损害赔偿有争议，共同请求调解的，农业机械安全监督管理机构应在查明原因、认定责任、确定造成的损失情况后，对损害赔偿进行调解。
> 经调解未达成协议或协议生效后一方不履行的，当事人可以向人民法院提起诉讼。

[第 27 条 · 农机事故损害赔偿调解及诉讼 · 查看 Lean 形式化](新疆维吾尔自治区农业机械安全监督管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农机事故损害赔偿调解及诉讼。存在损害赔偿争议且当事人共同请求时，机构应在查明原因、认定责任并确定损失情况后调解。调解未达成协议或生效协议一方不履行时，当事人可以起诉。 -/
def compensationMediationRequired
    (dispute jointRequest causeEstablished liabilityDetermined lossDetermined : Bool) : Bool :=
  dispute && jointRequest && causeEstablished && liabilityDetermined && lossDetermined

def maySueAfterMediation (noAgreement effectiveAgreement onePartyDefaults : Bool) : Bool :=
  noAgreement || (effectiveAgreement && onePartyDefaults)

theorem mediationRequiresDeterminedLiability (lossDetermined : Bool) :
    compensationMediationRequired true true true false lossDetermined = false := by
  cases lossDetermined <;> rfl

example : compensationMediationRequired true true true true true = true := rfl
example : compensationMediationRequired true false true true true = false := rfl
example : maySueAfterMediation false true true = true := rfl
example : maySueAfterMediation false false true = false := rfl
```

</details>

### [新疆维吾尔自治区农村公路条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be)

索引公布日 2024-06-03，施行日 2024-07-01。

> 第十二条　农村公路建设应当符合农村公路规划。
> 县（市、区）人民政府交通运输主管部门组织实施农村公路建设项目的，应当会同有关部门编制农村公路建设项目年度计划，报本级人民政府批准，并报州、市（地）人民政府（行政公署）交通运输主管部门备案。
> 有关部门利用项目资金或者单位和个人自筹资金实施农村公路建设项目的，农村公路建设项目应当征求当地人民政府交通运输主管部门的意见。

[第 12 条 · 县级交通运输主管部门组织实施的农村公路建设项目 · 查看 Lean 形式化](新疆维吾尔自治区农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级交通运输主管部门组织实施的农村公路建设项目。项目须符合农村公路规划，并会同有关部门编制年度计划，报本级政府批准及上级交通运输主管部门备案。 -/
def countyProjectRequirements (matchesPlan jointAnnualPlan approved filed : Bool) : Bool :=
  matchesPlan && jointAnnualPlan && approved && filed

theorem countyProjectWithoutFilingFails (matchesPlan jointAnnualPlan approved : Bool) :
    countyProjectRequirements matchesPlan jointAnnualPlan approved false = false := by
  simp [countyProjectRequirements]

example : countyProjectRequirements true true true true = true := by decide
example : countyProjectRequirements true true true false = false := by decide
```

</details>

> 第三十四条　对农村公路及其附属设施造成破坏、损坏的，应当按照不低于农村公路原有的技术标准予以修复，或者按照破坏、损坏程度给予相应的赔偿或者补偿。

[第 34 条 · 农村公路及其附属设施受损后的修复、赔偿或补偿 · 查看 Lean 形式化](新疆维吾尔自治区农村公路条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路及其附属设施受损后的修复、赔偿或补偿。修复标准须不低于原有技术标准，或者按破坏、损坏程度给予相应赔偿或补偿。 -/
def roadDamageRemedy (repairMeetsOriginalStandard fittingDamages fittingCompensation : Bool) : Bool :=
  repairMeetsOriginalStandard || fittingDamages || fittingCompensation

theorem inadequateRepairWithoutPaymentFails :
    roadDamageRemedy false false false = false := by
  decide

example : roadDamageRemedy true false false = true := by decide
example : roadDamageRemedy false false true = true := by decide
example : roadDamageRemedy false false false = false := by decide
```

</details>

### [新疆维吾尔自治区农村集体经济组织资产管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb)

索引公布日 2024-11-29，施行日 2024-11-29。

> 第十四条　农村集体资金的投放，必须实行抵押、担保和借款合同及投放前调查、投放后检查制度。
> 农村集体经济组织资金的使用应实行短期、小额、高效的原则，优先解决当年生产流动资金的不足。

[第 14 条 · 农村集体资金投放的制度要求 · 查看 Lean 形式化](新疆维吾尔自治区农村集体经济组织资产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体资金投放的制度要求。核对抵押、担保、借款合同、投放前调查和投放后检查。 -/
def placementComplies (mortgage guarantee contract priorInquiry laterCheck : Bool) : Bool :=
  mortgage && guarantee && contract && priorInquiry && laterCheck

theorem placementRequiresBothChecks (mortgage guarantee contract priorInquiry laterCheck : Bool)
    (h : placementComplies mortgage guarantee contract priorInquiry laterCheck = true) :
    priorInquiry = true ∧ laterCheck = true := by
  simp [placementComplies] at h
  exact ⟨h.1.2, h.2⟩

example : placementComplies true true true true true = true := by decide
example : placementComplies true true true true false = false := by decide
```

</details>

> 第十八条　下列事项必须经农村集体经济组织成员大会或成员代表大会讨论通过：
> （一）农村集体经济组织年度财务预算、决算；
> （二）农村集体经济组织资产经营方式的确定和重大变更；
> （三）重大投资项目，包括乡村道路、公共福利、文化、卫生等设施建设；
> （四）主要资产的处置；
> （五）其他重大事项。

[第 18 条 · 集体经济组织重大事项的讨论通过 · 查看 Lean 形式化](新疆维吾尔自治区农村集体经济组织资产管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体经济组织重大事项的讨论通过。将五类应讨论通过的事项与其他事项区分，并分别记录成员大会和成员代表大会是否讨论通过。 -/
inductive Matter where
  | budgetOrAccounts | operatingModeDecisionOrMajorChange | majorInvestment
  | principalAssetDisposal | otherMajorMatter | other

def needsAssemblyApproval : Matter → Bool
  | .other => false
  | _ => true

def assemblyRequirementMet (matter : Matter) (memberAssembly delegateAssembly : Bool) : Bool :=
  !needsAssemblyApproval matter || memberAssembly || delegateAssembly

theorem listedMatterRequiresAssemblyApproval (matter : Matter)
    (h : needsAssemblyApproval matter = true) :
    assemblyRequirementMet matter false false = false := by
  simp [assemblyRequirementMet, h]

example : assemblyRequirementMet .majorInvestment false true = true := by decide
example : assemblyRequirementMet .principalAssetDisposal false false = false := by decide
```

</details>

### [新疆维吾尔自治区农田地膜管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036)

索引公布日 2026-07-29，施行日 2026-07-29。

> 第十条　农田地膜销售者应当查验农田地膜产品的包装、标签、质量检验合格证，建立销售台账，如实记录销售的农田地膜的名称、规格、数量、生产者、生产日期和供货人名称及其联系方式、进货日期等内容。销售台账应当至少保存两年。

[第 10 条 · 销售者查验与台账 · 查看 Lean 形式化](新疆维吾尔自治区农田地膜管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售者查验与台账。销售者查验包装、标签及合格证，建立如实记录的台账并至少保存两年。 -/
def salesCompliant (packaging label certificate truthfulLedger : Bool) (years : Nat) : Prop :=
  packaging = true ∧ label = true ∧ certificate = true ∧ truthfulLedger = true ∧ 2 ≤ years

theorem salesRetentionMin {p l c r : Bool} {years : Nat}
    (h : salesCompliant p l c r years) : 2 ≤ years :=
  h.2.2.2.2

example : salesCompliant true true true true 2 := by unfold salesCompliant; decide
example : ¬ salesCompliant true true true true 1 := by unfold salesCompliant; decide
example : ¬ salesCompliant true false true true 3 := by unfold salesCompliant; decide
```

</details>

> 第十九条　任何单位和个人都有权举报违反本条例规定的行为。受理部门应当按照规定受理举报，及时调查处理，并予以答复。对已核实的违法行为，受理部门应当按照规定对举报者给予奖励。

[第 19 条 · 已核实违法行为的举报奖励 · 查看 Lean 形式化](新疆维吾尔自治区农田地膜管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已核实违法行为的举报奖励。受理部门按照规定对举报已核实违法行为的举报者给予奖励。 -/
def reportRewardDue (reportedViolation verifiedViolation : Bool) : Prop :=
  reportedViolation = true ∧ verifiedViolation = true

theorem rewardRequiresVerification {reported verified : Bool}
    (h : reportRewardDue reported verified) : verified = true :=
  h.2

example : reportRewardDue true true := by unfold reportRewardDue; decide
example : ¬ reportRewardDue true false := by unfold reportRewardDue; decide
```

</details>

### [新疆维吾尔自治区农田水利条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e)

索引公布日 2025-03-28，施行日 2025-05-01。

> 第六条　县级以上人民政府水行政主管部门会同农业农村主管部门依法编制本行政区域农田水利规划，征求有关部门意见后，报本级人民政府批准公布，并按照有关规定向上一级人民政府水行政主管部门备案。
> 有关部门编制专项规划涉及农田水利的，应当与农田水利规划相衔接，并征求水行政、农业农村主管部门的意见。
> 农田水利规划应当注重保护生态环境，考虑农田水利对生态环境的影响。

[第 6 条 · 第一款 · 查看 Lean 形式化](新疆维吾尔自治区农田水利条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。编制本行政区域农田水利规划应当由水行政主管部门会同农业农村主管部门，征求有关部门意见，报本级人民政府批准公布，并按规定备案。 -/
def planningProcedure (joint consultation localApprovalAndPublication filed : Bool) : Bool :=
  joint && consultation && localApprovalAndPublication && filed

theorem planningProcedureRequiresApproval (joint consultation filed : Bool) :
    planningProcedure joint consultation false filed = false := by
  cases joint <;> cases consultation <;> rfl

example : planningProcedure true true true true = true := by decide
example : planningProcedure true true true false = false := by decide
```

</details>

> 第十四条　县级以上人民政府应当建立健全农田水利工程运行维护经费合理负担机制。
> 县（市、区）人民政府通过一般公共预算、政府性基金以及水利规费收入等，落实农田水利工程运行维护经费。
> 农田水利工程运行维护经费专款专用，任何单位和个人不得挤占、截留或者挪用。

[第 14 条 · 第三款 · 查看 Lean 形式化](新疆维吾尔自治区农田水利条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。运行维护经费专款专用，任何单位和个人不得挤占、截留或者挪用。 -/
def maintenanceFundUse (dedicated occupied withheld diverted : Bool) : Bool :=
  dedicated && !occupied && !withheld && !diverted

theorem withholdingMaintenanceFundsDisallowed (dedicated occupied diverted : Bool) :
    maintenanceFundUse dedicated occupied true diverted = false := by
  cases dedicated <;> cases occupied <;> rfl

example : maintenanceFundUse true false false false = true := by decide
example : maintenanceFundUse true false false true = false := by decide
```

</details>

### [新疆维吾尔自治区南疆地区普及高中阶段教育条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d)

施行日 2016-11-01。

> 第十一条　县级以上人民政府应当将普及高中阶段教育纳入本行政区域国民经济和社会发展规划、教育事业发展规划，并将普及高中阶段教育经费纳入本级财政预算，保障教育经费投入。
> 地方教育附加收入用于职业教育的比例不低于30%。

[第 11 条 · 地方教育附加收入的职业教育用途比例 · 查看 Lean 形式化](新疆维吾尔自治区南疆地区普及高中阶段教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方教育附加收入的职业教育用途比例。以同一单位记录地方教育附加总收入及其中用于职业教育的金额，总收入为正时以交叉乘法表达30%下限。 -/
def VocationalAllocationMet (total vocational : Nat) : Prop :=
  30 * total ≤ 100 * vocational

theorem vocationalAllocationBoundary (total vocational : Nat)
    (atFloor : 100 * vocational = 30 * total) :
    VocationalAllocationMet total vocational := by
  unfold VocationalAllocationMet
  exact Nat.le_of_eq atFloor.symm

example : VocationalAllocationMet 100 30 := by unfold VocationalAllocationMet; decide
example : ¬ VocationalAllocationMet 100 29 := by unfold VocationalAllocationMet; decide
```

</details>

> 第十四条　县级以上人民政府应当将高中阶段学校建设纳入城乡建设规划。新建居民区需要设置高中阶段学校的，应当与居民区的建设同步进行。
> 按照教育事业发展规划，设置寄宿制学校，保障居住分散的适龄学生入学接受高中阶段教育。

[第 14 条 · 高中阶段学校建设纳入城乡建设规划及新建居民区配套建设 · 查看 Lean 形式化](新疆维吾尔自治区南疆地区普及高中阶段教育条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高中阶段学校建设纳入城乡建设规划及新建居民区配套建设。将规划纳入作为一般条件，新建居民区需要设置高中阶段学校时同时核对是否同步建设。 -/
def SchoolPlanningMet (inUrbanRuralPlan newResidentialArea needsSchool synchronized : Bool) :
    Bool :=
  inUrbanRuralPlan && (!(newResidentialArea && needsSchool) || synchronized)

theorem requiredSchoolWithoutSynchronization (inUrbanRuralPlan : Bool) :
    SchoolPlanningMet inUrbanRuralPlan true true false = false := by
  cases inUrbanRuralPlan <;> rfl

example : SchoolPlanningMet true true true true = true := rfl
example : SchoolPlanningMet true true false false = true := rfl
example : SchoolPlanningMet true true true false = false := rfl
```

</details>

### [新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05)

索引公布日 2026-07-29，施行日 2026-07-29。

> 第十一条　卡山自然保护区管理机构应当在综合科学考察和专项调查的基础上，根据需要组织编制卡山自然保护区相关规划，明确保护和管理的目标任务、保护对象、管理要求、保护措施等事项，并对原有居民生产生活活动等作出安排，报自治区人民政府林业草原主管部门批准后依法公开并实施。
> 组织编制卡山自然保护区相关规划，应当征求自治区有关部门、卡山自然保护区所在地人民政府（行政公署）以及社会公众的意见，并进行深入论证。

[第 11 条 · 第一款，规划公开和实施的批准前提 · 查看 Lean 形式化](新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，规划公开和实施的批准前提。保护区相关规划经自治区人民政府林业草原主管部门批准后依法公开并实施。 -/
def planReleaseProcedure (forestryGrasslandApproved lawfulPublication implementation : Bool) : Bool :=
  forestryGrasslandApproved && lawfulPublication && implementation

theorem planReleaseRequiresApproval (publication implementation : Bool) :
    planReleaseProcedure false publication implementation = false := rfl

example : planReleaseProcedure true true true = true := by decide
example : planReleaseProcedure true false true = false := by decide
```

</details>

> 第十二条　经批准的卡山自然保护区相关规划应当严格执行，任何单位和个人不得擅自变更；确需变更的，应当按照原批准程序报批。

[第 12 条 · 已批准的保护区相关规划变更 · 查看 Lean 形式化](新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准的保护区相关规划变更。确需变更的规划应按照原批准程序报批。 -/
def approvedPlanChangeProcedure (necessary submittedUnderOriginalProcedure : Bool) : Bool :=
  necessary && submittedUnderOriginalProcedure

theorem necessaryChangeRequiresOriginalProcedure :
    approvedPlanChangeProcedure true false = false := rfl

example : approvedPlanChangeProcedure true true = true := by decide
example : approvedPlanChangeProcedure false true = false := by decide
```

</details>

### [新疆维吾尔自治区厂务公开条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281)

施行日 2008-10-01。

> 第十条　厂务公开的基本形式是职工（代表）大会。
> 在职工（代表）大会闭会期间，可以通过职工代表团（组）长联席会、厂情发布会、内部信息网络、内部广播电视、报刊、墙报等形式及时公开。
> 企事业单位应当设立固定的便于职工阅览的厂务公开栏，公布事项的时间不少于15日。

[第 10 条 · 第三款固定公开栏的设置和公布期限 · 查看 Lean 形式化](新疆维吾尔自治区厂务公开条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款固定公开栏的设置和公布期限。公开栏须固定、便于职工阅览，且事项公布不少于十五日。 -/
def noticeBoardMeets (fixed readable : Bool) (days : Nat) : Prop :=
  fixed = true ∧ readable = true ∧ 15 ≤ days

theorem shortPostingFails (fixed readable : Bool) (days : Nat)
    (short : days < 15) : ¬ noticeBoardMeets fixed readable days := by
  intro h
  have duration := h.2.2
  omega

example : noticeBoardMeets true true 15 := by unfold noticeBoardMeets; decide
example : ¬ noticeBoardMeets true true 14 := by unfold noticeBoardMeets; decide
example : ¬ noticeBoardMeets false true 30 := by unfold noticeBoardMeets; decide
```

</details>

> 第十三条　企事业单位的工会应当采取多种形式组织职工对本单位执行厂务公开制度的情况进行经常性监督，并将职工的意见和建议及时反馈给单位厂务公开责任人。
> 企事业单位厂务公开责任人对工会反馈的意见和建议应当在30日内给予答复或者说明，对需要整改的事项应当采取措施进行整改，并将整改情况及时公开。

[第 13 条 · 第二款责任人收到工会反馈后的答复与整改 · 查看 Lean 形式化](新疆维吾尔自治区厂务公开条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款责任人收到工会反馈后的答复与整改。三十日内答复或说明；需要整改时，采取整改措施并及时公开整改情况。 -/
def feedbackHandled (days : Nat) (answered explained needsCorrection corrected disclosed : Bool) :
    Prop :=
  days ≤ 30 ∧ (answered = true ∨ explained = true) ∧
    (needsCorrection = true → corrected = true ∧ disclosed = true)

theorem neededCorrectionRequiresDisclosure (days : Nat) (answered explained corrected : Bool) :
    ¬ feedbackHandled days answered explained true corrected false := by
  intro h
  have disclosed := (h.2.2 rfl).2
  cases disclosed

example : feedbackHandled 30 false true true true true := by unfold feedbackHandled; decide
example : feedbackHandled 30 true false false false false := by unfold feedbackHandled; decide
example : ¬ feedbackHandled 30 true false true true false := by unfold feedbackHandled; decide
example : ¬ feedbackHandled 31 true false false false false := by unfold feedbackHandled; decide
```

</details>

### [新疆维吾尔自治区历史文化名城街区和历史建筑保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第二十条　历史建筑的所有权人或者使用人，应当合理利用历史建筑，不得损毁历史建筑或者擅自改变历史建筑的造型、高度、体量、色调，实施清洁、维修活动必须保持其原貌。
> 对历史建筑进行维修、装修，应当制定设计、施工方案，报城市、县人民政府住房城乡建设主管部门审查同意后，方可实施。
> 因禁止拆除、改扩建历史建筑，直接影响产权所有人利益的，城市、县人民政府应对产权所有人另行安置，原历史建筑由城市、县人民政府作价收回，归国家所有。

[第 20 条 · 历史建筑维修、装修 · 查看 Lean 形式化](新疆维吾尔自治区历史文化名城街区和历史建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑维修、装修。设计方案、施工方案及城市或县人民政府住房城乡建设主管部门审查同意均须具备 -/
def RepairPrerequisites (design construction housingApproval : Bool) : Bool :=
  design && construction && housingApproval

theorem repairRequiresDesign (construction housingApproval : Bool) :
    RepairPrerequisites false construction housingApproval = false := by
  rfl

example : RepairPrerequisites true true true = true := by decide
example : RepairPrerequisites true false true = false := by decide
example : RepairPrerequisites true true false = false := by decide
```

</details>

> 第二十八条　违反本条例第十一条第二款规定的，由城市、县人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。

[第 28 条 · 违反保护标志禁令且逾期未改正的罚款 · 查看 Lean 形式化](新疆维吾尔自治区历史文化名城街区和历史建筑保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反保护标志禁令且逾期未改正的罚款。单位罚款一万至五万元，个人罚款一千至一万元，上下限均含；须违反第十一条第二款且逾期未改正 -/
def MarkerFineFits (violation overdueUncorrected isUnit : Bool) (yuan : Nat) : Prop :=
  violation = true ∧ overdueUncorrected = true ∧
    (if isUnit then 10000 ≤ yuan ∧ yuan ≤ 50000 else 1000 ≤ yuan ∧ yuan ≤ 10000)

theorem nineThousandDistinguishesFineRanges :
    MarkerFineFits true true false 9000 ∧ ¬ MarkerFineFits true true true 9000 := by
  unfold MarkerFineFits
  decide

example : MarkerFineFits true true true 50000 := by unfold MarkerFineFits; decide
example : ¬ MarkerFineFits true false false 1000 := by unfold MarkerFineFits; decide
```

</details>

### [新疆维吾尔自治区去极端化条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171)

索引公布日 2018-10-09，施行日 2018-10-09。

> 第三十五条　共青团应当对青少年进行民族宗教政策和有关法律法规的教育，鼓励各族青少年交往交流交融，引导各族青少年抵制极端化、崇尚先进文化、适应现代生活。

[第 35 条 · 共青团面向青少年的政策和法律教育 · 查看 Lean 形式化](新疆维吾尔自治区去极端化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共青团面向青少年的政策和法律教育。教育内容涵盖民族宗教政策和有关法律法规。 -/
def youthEducation (policyEducation legalEducation : Bool) : Bool :=
  policyEducation && legalEducation

theorem youthEducationWhenBothTopicsCovered
    (policyEducation legalEducation : Bool)
    (hPolicy : policyEducation = true) (hLaw : legalEducation = true) :
    youthEducation policyEducation legalEducation = true := by
  simp [youthEducation, hPolicy, hLaw]

example : youthEducation true true = true := by decide
example : youthEducation true false = false := by decide
```

</details>

> 第三十七条　科协应当在全社会普及科学知识、弘扬科学精神、传播科学思想、倡导科学方法、讲好科学故事，引导各族群众崇尚科学、健康、文明的生产生活方式，提高科学认知能力，自觉抵制和反对极端化。

[第 37 条 · 科协面向社会开展科学普及的工作内容 · 查看 Lean 形式化](新疆维吾尔自治区去极端化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科协面向社会开展科学普及的工作内容。列举科学知识、科学精神、科学思想、科学方法和科学故事五项。 -/
def scienceOutreach (knowledge spirit thought method stories : Bool) : Bool :=
  knowledge && spirit && thought && method && stories

theorem missingMethodLeavesScienceOutreachIncomplete
    (knowledge spirit thought method stories : Bool) (h : method = false) :
    scienceOutreach knowledge spirit thought method stories = false := by
  simp [scienceOutreach, h]

example : scienceOutreach true true true true true = true := by decide
example : scienceOutreach true true true false true = false := by decide
```

</details>

### [新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30)

索引公布日 2021-03-25，施行日 2021-03-25。

> 第二十四条　选区的大小，按照每一选区选一至三名代表划分。
> 本行政区域内各选区每一代表所代表的人口数应当大体相等。

[第 24 条 · 每一选区代表席位 · 查看 Lean 形式化](新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 每一选区代表席位。席位数为一至三席。 -/
def districtSeatCountValid (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem fourSeatsExceedLimit : ¬ districtSeatCountValid 4 := by
  unfold districtSeatCountValid; decide

example : districtSeatCountValid 1 := by unfold districtSeatCountValid; decide
example : ¬ districtSeatCountValid 0 := by unfold districtSeatCountValid; decide
```

</details>

> 第三十三条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。

[第 33 条 · 选民名单申诉程序 · 查看 Lean 形式化](新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选民名单申诉程序。校验申诉与处理时限，分别从名单公布和收到申诉计日。 -/
def objectionDeadlinesMet (objectionDelay decisionDelay : Nat) : Prop :=
  objectionDelay ≤ 5 ∧ decisionDelay ≤ 3

theorem sameDayObjectionAndTimelyDecision :
    objectionDeadlinesMet 0 3 := by
  unfold objectionDeadlinesMet; decide

example : objectionDeadlinesMet 5 3 := by unfold objectionDeadlinesMet; decide
example : ¬ objectionDeadlinesMet 6 2 := by unfold objectionDeadlinesMet; decide
example : ¬ objectionDeadlinesMet 5 4 := by unfold objectionDeadlinesMet; decide
```

</details>

### [新疆维吾尔自治区发展规划条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e)

施行日 2012-03-01。

> 第二十一条　发展规划草案在报送审核或者批准前，发展规划编制部门应当将发展规划草案送有关部门征求衔接协调的意见。有关部门收到发展规划草案后，在二十个工作日内书面反馈衔接意见。

[第 21 条 · 草案送审前衔接意见及书面反馈期限 · 查看 Lean 形式化](新疆维吾尔自治区发展规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 草案送审前衔接意见及书面反馈期限。草案报送前须送有关部门征求衔接意见，相关部门收件后须在二十个工作日内书面反馈。 -/
def coordinationFeedback (sentBeforeSubmission writtenReply : Bool) (workdays : Nat) : Bool :=
  sentBeforeSubmission && writtenReply && decide (workdays ≤ 20)

theorem coordinationFeedbackWithinTwenty {sent written : Bool} {days : Nat}
    (h : coordinationFeedback sent written days = true) : days ≤ 20 := by
  cases sent <;> cases written <;> simp_all [coordinationFeedback]

example : coordinationFeedback true true 20 = true := by decide
example : coordinationFeedback true true 21 = false := by decide
example : coordinationFeedback true false 8 = false := by decide
```

</details>

> 第二十九条　发展规划草案在报送审核或者批准时，发展规划编制部门应当将发展规划草案编制说明和规划论证报告一并报送。
> 发展规划草案编制说明包括征求意见以及与其他相关规划衔接的情况，对未采纳的意见应当说明理由。

[第 29 条 · 草案报送所附文件及未采纳意见说明 · 查看 Lean 形式化](新疆维吾尔自治区发展规划条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 草案报送所附文件及未采纳意见说明。送审或报批时一并报送编制说明和论证报告。编制说明载明征求意见、规划衔接情况，并对未采纳意见说明理由。 -/
def submissionAttachments (compilationNote evaluationReport consultation coordination
    hasUnadoptedComments reasonsGiven : Bool) : Bool :=
  compilationNote && evaluationReport && consultation && coordination &&
    (!hasUnadoptedComments || reasonsGiven)

theorem submissionRequiresReasonsForUnadoptedComments
    {note report consultation coordination reasons : Bool}
    (h : submissionAttachments note report consultation coordination true reasons = true) :
    reasons = true := by
  cases reasons <;> simp_all [submissionAttachments]

example : submissionAttachments true true true true false false = true := by decide
example : submissionAttachments true true true true true false = false := by decide
example : submissionAttachments true false true true false false = false := by decide
```

</details>

### [新疆维吾尔自治区口岸经济发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe)

索引公布日 2025-05-30，施行日 2025-07-01。

> 第八条　自治区人民政府应当综合考虑区位特点、资源禀赋、产业基础和交通优势等因素，对全区口岸经济发展实施分类指导和规划，推动口岸优势互补、分工协作、错位发展，促进口岸经济与腹地城市经济社会协调联动发展。

[第 8 条 · 自治区口岸经济发展指导和规划的考虑因素 · 查看 Lean 形式化](新疆维吾尔自治区口岸经济发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区口岸经济发展指导和规划的考虑因素。以四项布尔输入表示条文明示的考虑因素，其他因素留在模型范围外。 -/
def planningFactors (location endowment industry transport : Bool) : Bool :=
  location && endowment && industry && transport

theorem missingEndowmentFails (location industry transport : Bool) :
    planningFactors location false industry transport = false := by
  cases location <;> rfl

example : planningFactors true true true true = true := rfl
example : planningFactors true true false true = false := rfl
```

</details>

> 第九条　自治区人民政府发展改革、口岸主管部门应当会同有关部门分别编制自治区口岸发展有关规划；口岸所在地的州、市（地）人民政府（行政公署）根据需要组织编制本行政区域口岸发展有关规划。
> 口岸发展有关规划应当与国土空间规划以及产业发展、生态环境、水资源等规划相衔接，并按照规定程序经批准后实施。

[第 9 条 · 口岸发展有关规划实施前的程序 · 查看 Lean 形式化](新疆维吾尔自治区口岸经济发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 口岸发展有关规划实施前的程序。将规划衔接和依程序批准作为两个独立的前置条件。 -/
def planImplementationConditions (aligned approved : Bool) : Bool :=
  aligned && approved

theorem approvalRequiredForImplementation (aligned : Bool) :
    planImplementationConditions aligned false = false := by
  cases aligned <;> rfl

example : planImplementationConditions true true = true := rfl
example : planImplementationConditions false true = false := rfl
```

</details>

### [新疆维吾尔自治区司法鉴定条例](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5)

索引公布日 2025-07-30，施行日 2025-09-01。

> 第二十条　设立司法鉴定机构的法人或者其他组织的住所、业务范围、营业状态等信息发生变化的，司法鉴定机构应当在五个工作日内向原负责登记的司法行政部门备案。通过部门信息共享能够获得上述信息的，不得要求报备。

[第 20 条 · 机构信息变动备案 · 查看 Lean 形式化](新疆维吾尔自治区司法鉴定条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构信息变动备案。信息变动且无法通过信息共享获得时，须向原登记部门备案，期限五个工作日。 -/
def article20FilingRequired (changed availableThroughSharing : Bool) : Bool :=
  changed && !availableThroughSharing

def article20FilingCompliant (changed shared originalDepartment : Bool)
    (workingDays : Nat) : Bool :=
  !article20FilingRequired changed shared || (originalDepartment && decide (workingDays ≤ 5))

theorem filingOnFifthWorkingDay : article20FilingCompliant true false true 5 = true := by
  decide

example : article20FilingRequired true true = false := by decide
example : article20FilingCompliant true false true 6 = false := by decide
example : article20FilingCompliant true false false 5 = false := by decide
```

</details>

> 第五十七条　司法行政部门对司法鉴定机构、司法鉴定人作出行政处罚决定，符合听证条件的，应当告知当事人有举行听证的权利；当事人要求听证的，应当组织听证，不得要求当事人承担听证费用。听证时间不计入案件办理期限。

[第 57 条 · 行政处罚听证程序 · 查看 Lean 形式化](新疆维吾尔自治区司法鉴定条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚听证程序。符合听证条件须告知权利，符合条件且当事人要求时须组织。 -/
def article57Duties (eligible requested : Bool) : Bool × Bool :=
  (eligible, eligible && requested)

theorem requestedEligibleHearingRequiresNoticeAndHearing :
    article57Duties true true = (true, true) := by
  decide

example : article57Duties true false = (true, false) := by decide
example : article57Duties false true = (false, false) := by decide
```

</details>

### [新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320)

索引公布日 2024-10-06，施行日 2025-01-01。

> 第二十六条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
> （一）建议审查的理由不明确或者明显不成立；
> （二）此前对建议审查的同一事项进行过审查，已有审查结论；
> （三）建议审查的规范性文件已经修改或者废止；
> （四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划的；
> （五）其他不需启动审查程序的情形。
> 备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。

[第 26 条 · 第一、二款 · 查看 Lean 形式化](新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款。建模四类明确列举的不启动审查事由及决定作出后的十日告知要求。 -/
def listedGroundForNonInitiation (unclear manifestlyUnfounded priorConclusion amended repealed agrees writtenPlan : Bool) : Bool :=
  unclear || manifestlyUnfounded || priorConclusion || amended || repealed || (agrees && writtenPlan)

def nonInitiationNoticeCompliant (daysAfterDecision : Nat) (notified reasonExplained : Bool) : Prop :=
  daysAfterDecision ≤ 10 ∧ notified = true ∧ reasonExplained = true

theorem priorConclusionSupportsNonInitiation (unclear manifestlyUnfounded amended repealed agrees writtenPlan : Bool) :
    listedGroundForNonInitiation unclear manifestlyUnfounded true amended repealed agrees writtenPlan = true := by
  simp [listedGroundForNonInitiation]

example : listedGroundForNonInitiation false false false false false true true = true := rfl
example : listedGroundForNonInitiation false false false false false true false = false := rfl
example : nonInitiationNoticeCompliant 10 true true := by
  unfold nonInitiationNoticeCompliant
  decide
example : ¬ nonInitiationNoticeCompliant 11 true true := by
  unfold nonInitiationNoticeCompliant
  decide
```

</details>

> 第三十五条　制定机关根据备案审查工作机构的书面审查意见修改或者废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向人大常委会书面报告有关情况。
> 制定机关应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例有关规定，报送人大常委会备案。

[第 35 条 · 第一、二款 · 查看 Lean 形式化](新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款。制定机关依书面审查意见修改或废止后，核查书面报告期限及相关文件备案。 -/
def correctionFollowUpCompliant (daysAfterCorrection : Nat) (writtenReport requiredDocumentsFiled : Bool) : Prop :=
  daysAfterCorrection ≤ 30 ∧ writtenReport = true ∧ requiredDocumentsFiled = true

theorem correctionComplianceImpliesTimelyReport {days : Nat} {writtenReport filed : Bool}
    (h : correctionFollowUpCompliant days writtenReport filed) :
    days ≤ 30 ∧ writtenReport = true :=
  ⟨h.1, h.2.1⟩

example : correctionFollowUpCompliant 30 true true := by
  unfold correctionFollowUpCompliant
  decide
example : ¬ correctionFollowUpCompliant 30 true false := by
  unfold correctionFollowUpCompliant
  decide
```

</details>

### [新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5)

国家库快照版本 2c90e5ba6a291d8f016d712d373661e5。

> 第六条　吐鲁番地区行政公署应当加强交河故城遗址的保护，将交河故城遗址的文物保护工作纳入本地区国民经济和社会发展计划，保护经费应当列入财政预算。

[第 6 条 · 吐鲁番地区行政公署的遗址保护计划和预算 · 查看 Lean 形式化](新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 吐鲁番地区行政公署的遗址保护计划和预算。文物保护工作纳入地区发展计划，保护经费列入财政预算。 -/
def heritagePlanningCompliant (inDevelopmentPlan inFiscalBudget : Bool) : Bool :=
  inDevelopmentPlan && inFiscalBudget

theorem heritagePlanningRequiresBudget (inDevelopmentPlan : Bool) :
    heritagePlanningCompliant inDevelopmentPlan false = false := by
  cases inDevelopmentPlan <;> rfl

example : heritagePlanningCompliant true true = true := by decide
example : heritagePlanningCompliant false true = false := by decide
```

</details>

> 第十条　交河故城遗址的保护和管理经费、国内外捐赠的资金和物品以及其他款项，应当按照有关规定管理，专款专用，并接受财政、审计部门的监督检查。

[第 10 条 · 遗址经费、捐赠资金和物品以及其他款项的管理 · 查看 Lean 形式化](新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址经费、捐赠资金和物品以及其他款项的管理。相关款物应按规定管理、专款专用，并接受财政和审计部门监督检查。 -/
def heritageFundsCompliant
    (managedAsPrescribed earmarked fiscalOversight auditOversight : Bool) : Bool :=
  managedAsPrescribed && earmarked && fiscalOversight && auditOversight

theorem heritageFundsRequireAudit (managedAsPrescribed earmarked fiscalOversight : Bool) :
    heritageFundsCompliant managedAsPrescribed earmarked fiscalOversight false = false := by
  cases managedAsPrescribed <;> cases earmarked <;> cases fiscalOversight <;> rfl

example : heritageFundsCompliant true true true true = true := by decide
example : heritageFundsCompliant true false true true = false := by decide
```

</details>

### [新疆维吾尔自治区商品交易市场管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0)

国家库快照版本 2c90e5ba6a291d8f016d70d5617161c0。

> 第十二条　申请办理市场名称核准登记，必须提交下列文件和材料：
> （一）符合本条例第九条规定的批准开办市场的文件；
> （二）规划部门的批准文件（完全利用已有设施开办市场的除外）和市场布局设计图；
> （三）房地产权属或者场地使用证明文件；
> （四）联合开办市场的联办协议书；
> （五）法律、法规规定的有关公司（企业）登记注册必须提交的其他文件。

[第 12 条 · 市场名称核准登记的文件和材料 · 查看 Lean 形式化](新疆维吾尔自治区商品交易市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场名称核准登记的文件和材料。完全利用已有设施时免交规划部门批准文件，仍须提交市场布局设计图；联合开办时须有联办协议。 -/
def nameDocumentsComplete
    (openingApproval existingFacilities planningApproval layoutDiagram siteProof
      jointOpening jointAgreement otherRequiredDocs : Bool) : Bool :=
  openingApproval && (existingFacilities || planningApproval) && layoutDiagram &&
    siteProof && (!jointOpening || jointAgreement) && otherRequiredDocs

theorem existingFacilitiesStillRequireLayoutAndJointAgreement
    {openingApproval planningApproval layoutDiagram siteProof jointAgreement otherDocs : Bool}
    (complete : nameDocumentsComplete openingApproval true planningApproval layoutDiagram
      siteProof true jointAgreement otherDocs = true) :
    layoutDiagram = true ∧ jointAgreement = true := by
  cases layoutDiagram <;> cases jointAgreement <;>
    simp_all [nameDocumentsComplete, Bool.and_eq_true]

example : nameDocumentsComplete true true false true true true true true = true := by decide
example : nameDocumentsComplete true true false false true true true true = false := by decide
example : nameDocumentsComplete true true false true true true false true = false := by decide
```

</details>

> 第十五条　市场合并、迁移、关闭、撤销或者其他重要事项变更的，开办者在作出决定后三十日内到原登记注册机关办理变更登记或者注销登记。

[第 15 条 · 市场重要事项变更后的登记时限 · 查看 Lean 形式化](新疆维吾尔自治区商品交易市场管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场重要事项变更后的登记时限。决定合并、迁移、关闭、撤销或者变更其他重要事项后，在三十日内到原登记注册机关办理变更登记或者注销登记。 -/
def marketChangeRegistrationComplies
    (coveredDecision originalAuthority requiredRegistrationCompleted : Bool)
    (elapsedDays : Nat) : Prop :=
  coveredDecision = true →
    originalAuthority = true ∧ requiredRegistrationCompleted = true ∧ elapsedDays ≤ 30

theorem marketChangeRegistrationWithinThirtyDays
    {originalAuthority requiredRegistrationCompleted : Bool} {elapsedDays : Nat}
    (complies : marketChangeRegistrationComplies true originalAuthority
      requiredRegistrationCompleted elapsedDays) :
    originalAuthority = true ∧ elapsedDays ≤ 30 := by
  have registered := complies rfl
  exact ⟨registered.1, registered.2.2⟩

example : marketChangeRegistrationComplies true true true 30 := by
  unfold marketChangeRegistrationComplies
  decide

example : ¬ marketChangeRegistrationComplies true true true 31 := by
  unfold marketChangeRegistrationComplies
  decide

example : ¬ marketChangeRegistrationComplies true false true 10 := by
  unfold marketChangeRegistrationComplies
  decide
```

</details>

### [新疆维吾尔自治区喀什古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1)

索引公布日 2024-04-02，施行日 2024-05-01。

> 第八条　喀什市人民政府应当组织有关部门依法编制喀什古城保护规划。
> 编制或者修改涉及喀什古城保护范围的各类规划，应当相互协调，并符合国土空间规划。
> 编制保护规划应当征求专家和公众的意见，依法报经批准后公布实施。

[第 8 条 · 喀什古城保护规划编制和公布 · 查看 Lean 形式化](新疆维吾尔自治区喀什古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 喀什古城保护规划编制和公布。编制时征求专家及公众意见，并在依法获批后公布实施 -/
def planPublicationReady (experts publicConsulted approved : Bool) : Bool :=
  experts && publicConsulted && approved

theorem planPublicationConditions (experts publicConsulted approved : Bool)
    (ready : planPublicationReady experts publicConsulted approved = true) :
    experts = true ∧ publicConsulted = true ∧ approved = true := by
  cases experts <;> cases publicConsulted <;> cases approved <;> simp_all [planPublicationReady]

example : planPublicationReady true true true = true := by decide
example : planPublicationReady true false true = false := by decide
```

</details>

> 第二十七条　喀什古城保护范围内开展营业性演出，有关组织和个人应当依法向喀什市文化和旅游主管部门提出申请，经批准后方可进行，并接受喀什古城保护管理机构的指导和监督。

[第 27 条 · 在喀什古城保护范围内开展营业性演出 · 查看 Lean 形式化](新疆维吾尔自治区喀什古城保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在喀什古城保护范围内开展营业性演出。依法向市文旅主管部门申请，获批后方可开展，并接受保护管理机构指导和监督 -/
def performanceComplies (applied approved guided supervised : Bool) : Bool :=
  applied && approved && guided && supervised

theorem performanceApprovalAndOversight (applied approved guided supervised : Bool)
    (compliant : performanceComplies applied approved guided supervised = true) :
    approved = true ∧ supervised = true := by
  cases applied <;> cases approved <;> cases guided <;> cases supervised <;>
    simp_all [performanceComplies]

example : performanceComplies true true true true = true := by decide
example : performanceComplies true false true true = false := by decide
```

</details>

### [新疆维吾尔自治区国家建设项目审计监督条例](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c)

索引公布日 2020-09-19，施行日 2020-09-19。

> 第八条　国家建设项目主管部门和建设单位可以委托具有法定资质的社会中介机构对国家建设项目进行审计，主管部门、建设单位应当将审计结果报送审计机关。
> 审计机关依法对社会中介机构的审计质量进行监督。

[第 8 条 · 主管部门或建设单位委托社会中介机构审计国家建设项目 · 查看 Lean 形式化](新疆维吾尔自治区国家建设项目审计监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门或建设单位委托社会中介机构审计国家建设项目。委托应选择具有法定资质的机构，并将审计结果报送审计机关。 -/
def commissionedAuditComplies (qualified reported : Bool) : Bool :=
  qualified && reported

theorem commissionedAuditRequiresQualificationAndReport (qualified reported : Bool) :
    commissionedAuditComplies qualified reported = true ↔
      qualified = true ∧ reported = true := by
  cases qualified <;> cases reported <;> decide

example : commissionedAuditComplies true true = true := by decide
example : commissionedAuditComplies true false = false := by decide
example : commissionedAuditComplies false true = false := by decide
```

</details>

> 第十三条　国家建设项目建设单位应当在项目竣工后的3个月内，按有关规定编报竣工决算，并提请审计机关进行竣工决算审计。
> 审计机关接到建设单位提请竣工决算审计的申请后，应当在3个月内完成竣工决算审计。对建设周期较长、投资数额较大的国家重大建设项目，或因特殊情况不能在规定的时间内完成竣工决算审计的，经审计机关负责人批准，可以适当延长审计时间，但延长的时间最长不得超过三个月。

[第 13 条 · 竣工决算编报、审计申请及接件后完成审计的期限 · 查看 Lean 形式化](新疆维吾尔自治区国家建设项目审计监督条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工决算编报、审计申请及接件后完成审计的期限。建设单位应在竣工后三个月内编报决算并提请审计。审计机关收到申请后三个月内完成审计。建设周期较长且投资数额较大的国家重大建设项目，或因特殊情况不能按期完成的，经负责人批准可延期，延长最多三个月。 -/
def submissionInTime (reportMonth requestMonth : Nat) : Bool :=
  decide (reportMonth ≤ 3 ∧ requestMonth ≤ 3)

def completionInTime (elapsed extension : Nat)
    (major longCycle largeInvestment specialPreventsCompletion approved : Bool) : Bool :=
  decide (elapsed ≤ 3) ||
    ((major && longCycle && largeInvestment || specialPreventsCompletion) && approved &&
      decide (extension ≤ 3 ∧ elapsed ≤ 3 + extension))

theorem completionExceededSixMonths (elapsed extension : Nat)
    (major longCycle largeInvestment specialPreventsCompletion approved : Bool)
    (tooLate : elapsed > 6) :
    completionInTime elapsed extension major longCycle largeInvestment
      specialPreventsCompletion approved = false := by
  have ordinaryLate : ¬ elapsed ≤ 3 := by omega
  have extendedLate : ¬ (extension ≤ 3 ∧ elapsed ≤ 3 + extension) := by omega
  simp [completionInTime, ordinaryLate, extendedLate]

example : submissionInTime 3 3 = true := by decide
example : submissionInTime 3 4 = false := by decide
example : completionInTime 6 3 true true true false true = true := by decide
example : completionInTime 4 1 true true false false true = false := by decide
example : completionInTime 4 1 false false false true false = false := by decide
example : completionInTime 7 4 false false false true true = false := by decide
```

</details>

### [新疆维吾尔自治区国防教育条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165)

国家库快照版本 2c90e5ba6a291d8f016d6cd486516165。

> 第五条　各级人民政府应当加强对国防教育工作的领导，把国防教育列入国民
> 经济和社会发展计划。

[第 5 条 · 各级人民政府的行政领导与发展计划 · 查看 Lean 形式化](新疆维吾尔自治区国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府的行政领导与发展计划。政府应加强工作领导，并将教育工作列入国民经济和社会发展计划。 -/
def meetsLeadershipAndPlanning (leadership includedInPlan : Bool) : Prop :=
  leadership = true ∧ includedInPlan = true

theorem planningIncluded {leadership includedInPlan : Bool}
    (h : meetsLeadershipAndPlanning leadership includedInPlan) :
    includedInPlan = true := h.2

example : meetsLeadershipAndPlanning true true := by
  unfold meetsLeadershipAndPlanning
  decide

example : ¬ meetsLeadershipAndPlanning true false := by
  unfold meetsLeadershipAndPlanning
  decide
```

</details>

> 第十三条　凡具有接受教育能力的公民，不分民族和宗教信仰，均应当接受国
> 防教育。

[第 13 条 · 公民受教育义务的适用范围 · 查看 Lean 形式化](新疆维吾尔自治区国防教育条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民受教育义务的适用范围。接受教育能力是本条明示的适用条件，民族和宗教信仰不改变适用结果。 -/
def educationRequired (canReceiveEducation : Bool)
    (_ethnicity _belief : Option String) : Bool :=
  canReceiveEducation

theorem independentOfEthnicityAndBelief (canReceiveEducation : Bool)
    (ethnicity belief otherEthnicity otherBelief : Option String) :
    educationRequired canReceiveEducation ethnicity belief =
    educationRequired canReceiveEducation otherEthnicity otherBelief := rfl

example : educationRequired true none none = true := rfl

example : educationRequired false none none = false := rfl
```

</details>

### [新疆维吾尔自治区地下水资源管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十五条　在同一水文地质单元内的相邻区域开采地下水，开采方所在地水行政主管部门在批准取水许可申请前，应当征求相邻方水行政主管部门的意见；不能达成一致意见的，开采方水行政主管部门不得单方面批准开采地下水。确需开采地下水的，取水许可由其共同的上一级水行政主管部门受理并审批。

[第 15 条 · 同一水文地质单元内的相邻区域 · 查看 Lean 形式化](新疆维吾尔自治区地下水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一水文地质单元内的相邻区域。本地批准前征求意见且意见须一致，不一致但确需开采时由共同上一级受理审批。 -/
inductive PermitRoute where
  | consult | localReview | commonSuperior | noLocalApproval
  deriving DecidableEq

def permitRoute (consulted agreed necessary : Bool) : PermitRoute :=
  if !consulted then .consult
  else if agreed then .localReview
  else if necessary then .commonSuperior
  else .noLocalApproval

theorem disagreementRoutesToCommonSuperior :
    permitRoute true false true = .commonSuperior := rfl

example : permitRoute true true false = .localReview := rfl
example : permitRoute true false false = .noLocalApproval := rfl
example : permitRoute false true true = .consult := rfl
```

</details>

> 第十九条　县级以上人民政府水行政主管部门应当建立地下水取水工程登记管理制度，对地下水取水工程的数量、位置、设备运行和管理使用情况登记造册，实行信息动态管理。
> 更新井、将勘探井变为取水井使用的，应当向有管辖权的水行政主管部门提出申请，未经批准不得更新和使用。
> 关停、报废地下水取水工程，产权人应当在停工或者停止取水之日起十五个工作日内到地下水取水工程所在地县（市、区）水行政主管部门办理注销手续，并按照规定封填。

[第 19 条 · 关停或报废地下水取水工程 · 查看 Lean 形式化](新疆维吾尔自治区地下水资源管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 关停或报废地下水取水工程。产权人须在停工或停止取水之日起十五个工作日内向所在地县级水行政主管部门办理注销，并按规定封填。 -/
def closureCompliant (workdays : Nat) (filedLocally sealedAsRequired : Bool) : Prop :=
  workdays ≤ 15 ∧ filedLocally = true ∧ sealedAsRequired = true

theorem timelyClosureWithinFifteen (workdays : Nat) (filed sealed : Bool)
    (h : closureCompliant workdays filed sealed) : workdays ≤ 15 := h.1

example : closureCompliant 15 true true := by unfold closureCompliant; decide
example : ¬ closureCompliant 16 true true := by unfold closureCompliant; decide
example : ¬ closureCompliant 15 false true := by unfold closureCompliant; decide
```

</details>

### [新疆维吾尔自治区地质灾害防治条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4)

索引公布日 2019-11-29，施行日 2020-03-01。

> 第十八条　县级以上人民政府自然资源主管部门应当会同同级住房和城乡建设、水利、交通运输、应急管理等部门，按照本级地质灾害防治规划，编制年度地质灾害防治方案，报本级人民政府批准，并向社会公布。

[第 18 条 · 年度防治方案报批 · 查看 Lean 形式化](新疆维吾尔自治区地质灾害防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度防治方案报批。自然资源主管部门会同同级有关部门依据本级规划编制，报本级政府批准并向社会公布。 -/
def AnnualPlanComplete (joint localBasis approved published : Bool) : Prop :=
  joint = true ∧ localBasis = true ∧ approved = true ∧ published = true

theorem annualPlanRequiresPublication (joint localBasis approved published : Bool)
    (h : AnnualPlanComplete joint localBasis approved published) : published = true :=
  h.2.2.2

example : AnnualPlanComplete true true true true := by unfold AnnualPlanComplete; decide
example : ¬ AnnualPlanComplete true true true false := by unfold AnnualPlanComplete; decide
```

</details>

> 第三十一条　有关部门收到对违反本条例规定的行为进行检举、控告的，应当在职权范围内及时调查处理，并向检举、控告人反馈处理结果；无权处理的，应当在五个工作日内移送有权处理的机关，并告知检举、控告人。

[第 31 条 · 无权处理检举控告时的移送 · 查看 Lean 形式化](新疆维吾尔自治区地质灾害防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无权处理检举控告时的移送。无权处理的部门应在五个工作日内移送有权机关，并告知检举、控告人。 -/
def TransferComplete (workingDays : Nat) (sentToCompetentBody notified : Bool) : Prop :=
  workingDays ≤ 5 ∧ sentToCompetentBody = true ∧ notified = true

theorem transferWithinFiveWorkingDays (days : Nat) (sent notified : Bool)
    (h : TransferComplete days sent notified) : days ≤ 5 :=
  h.1

example : TransferComplete 5 true true := by unfold TransferComplete; decide
example : ¬ TransferComplete 6 true true := by unfold TransferComplete; decide
```

</details>

### [新疆维吾尔自治区地质环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9)

索引公布日 2026-07-29，施行日 2026-07-29。

> 第八条　任何单位和个人对破坏地质环境的违法行为，有权向县级以上人民政府自然资源主管部门和其他有关部门举报，接到举报的部门应当及时依法处理。

[第 8 条 · 第八条第二分句，举报受理后的处理 · 查看 Lean 形式化](新疆维吾尔自治区地质环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第二分句，举报受理后的处理。有关部门接到举报后，及时处理与依法处理两项要求同时适用。 -/
def reportHandlingCompliant (timely lawful : Bool) : Bool :=
  timely && lawful

theorem timely_but_unlawful_insufficient :
    reportHandlingCompliant true false = false := rfl

example : reportHandlingCompliant true true = true := rfl
example : reportHandlingCompliant false true = false := rfl
```

</details>

> 第二十条　采矿权人应当按年度提取矿区生态修复费用，专门用于矿区生态修复。矿区生态修复费用计入成本，除法律另有规定外，矿区生态修复费用不得被查封、冻结或者划拨。

[第 20 条 · 第二十条，矿区生态修复费用的专用与财产处分限制 · 查看 Lean 形式化](新疆维吾尔自治区地质环境保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条，矿区生态修复费用的专用与财产处分限制。年度提取、专款专用、计入成本分别核对；查封、冻结或划拨须有法律另行规定方可通过本条的限制检查。 -/
def restorationFundsCompliant
    (annualExtraction exclusiveUse includedInCost legalException : Bool)
    (seized frozen transferred : Bool) : Bool :=
  annualExtraction && exclusiveUse && includedInCost &&
    (legalException || !(seized || frozen || transferred))

theorem freeze_without_exception_fails :
    restorationFundsCompliant true true true false false true false = false := rfl

example : restorationFundsCompliant true true true false false false false = true := rfl
example : restorationFundsCompliant true true true true false true false = true := rfl
example : restorationFundsCompliant true false true true false true false = false := rfl
```

</details>

### [新疆维吾尔自治区坎儿井保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3)

索引公布日 2026-09-23，施行日 2026-12-01。

> 第十二条　坎儿井所在地县级以上人民政府应当组织本级水行政主管部门会同文物行政等相关部门，每五年开展一次坎儿井状况调查评价工作。
> 调查评价成果是编制和修改坎儿井保护和利用方案以及维修和管理坎儿井的重要依据。调查评价成果应当依法向社会公布。

[第 12 条 · 定期调查评价与成果公开 · 查看 Lean 形式化](新疆维吾尔自治区坎儿井保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期调查评价与成果公开。每五年调查评价一次，成果依法公布。 -/
def surveyCycleCompliant (intervalYears : Nat) (lawfullyPublished : Bool) : Bool :=
  (intervalYears == 5) && lawfullyPublished

theorem fiveYearSurveyAndPublication (intervalYears : Nat) (lawfullyPublished : Bool) :
    surveyCycleCompliant intervalYears lawfullyPublished = true ↔
      intervalYears = 5 ∧ lawfullyPublished = true := by
  simp [surveyCycleCompliant]

example : surveyCycleCompliant 5 true = true := by decide
example : surveyCycleCompliant 5 false = false := by decide
example : surveyCycleCompliant 6 true = false := by decide
```

</details>

> 第十四条　州、市（地）人民政府水行政主管部门应当会同文物行政等相关部门，组织编制和修改本行政区域内的坎儿井保护和利用方案，经自治区水行政主管部门、文物行政部门审查同意后，报本级人民政府批准。
> 编制和修改方案时应当采取论证会、听证会等方式征求专家和公众意见。

[第 14 条 · 保护和利用方案的编修及报批 · 查看 Lean 形式化](新疆维吾尔自治区坎儿井保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护和利用方案的编修及报批。编修方案时应征求专家和公众意见，经自治区水行政主管部门和文物行政部门审查同意后报本级政府批准。 -/
def readyForPlanSubmission (expertsConsulted publicConsulted waterAgreed heritageAgreed : Bool) :
    Bool :=
  expertsConsulted && publicConsulted && waterAgreed && heritageAgreed

theorem heritageReviewRequired (expertsConsulted publicConsulted waterAgreed : Bool) :
    readyForPlanSubmission expertsConsulted publicConsulted waterAgreed false = false := by
  simp [readyForPlanSubmission]

example : readyForPlanSubmission true true true true = true := by decide
example : readyForPlanSubmission true true true false = false := by decide
example : readyForPlanSubmission true false true true = false := by decide
```

</details>

### [新疆维吾尔自治区城市房屋权属登记条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6)

国家库快照版本 ff8080816f21a161016f287d15d911a6。

> 第十七条　登记机构自受理登记申请之日起，应当在下列时限内作出是否准予登记的决定，公告所需时间除外：
> （一）异议登记、限制处分登记2个工作日；
> （二）初始登记、变更登记、注销登记、预告登记、他项权登记10个工作日；
> （三）转移登记30个工作日。
> 因特殊原因需要延长登记时限的，经登记机构负责人批准可以延长，但最长不得超过原时限的一倍。

[第 17 条 · 登记决定时限 · 查看 Lean 形式化](新疆维吾尔自治区城市房屋权属登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记决定时限。以登记种类确定基本工作日，扣除公告时间。因特殊原因经负责人批准可延长，增加的工作日不得超过基本时限。 -/
inductive RegistrationKind where
  | objection | dispositionRestriction | initial | change | cancellation | advance | otherRight | transfer

def baseWorkingDays : RegistrationKind → Nat
  | .objection | .dispositionRestriction => 2
  | .initial | .change | .cancellation | .advance | .otherRight => 10
  | .transfer => 30

def withinDecisionDeadline (kind : RegistrationKind) (elapsedWorkingDays noticeWorkingDays extension : Nat)
    (specialReason approved : Bool) : Bool :=
  (extension == 0 || (specialReason && approved && decide (extension ≤ baseWorkingDays kind))) &&
    decide (elapsedWorkingDays - noticeWorkingDays ≤ baseWorkingDays kind + extension)

theorem approvedTransferAtLimit : withinDecisionDeadline .transfer 67 7 30 true true = true := by decide

example : withinDecisionDeadline .objection 4 2 0 false false = true := by decide
example : withinDecisionDeadline .transfer 61 0 31 true true = false := by decide
example : withinDecisionDeadline .initial 11 0 1 true false = false := by decide
```

</details>

> 第二十一条　登记申请人要求撤回登记申请的，应当在登记机构作出登记决定前提出；登记申请事项需要发布公告的，应当在公告发布前提出。

[第 21 条 · 撤回登记申请的提出时点 · 查看 Lean 形式化](新疆维吾尔自治区城市房屋权属登记条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤回登记申请的提出时点。撤回应在登记决定作出前提出，应公告的事项还须在公告发布前提出。 -/
def withdrawalTimely (decisionMade noticeRequired noticePublished : Bool) : Bool :=
  !decisionMade && (!noticeRequired || !noticePublished)

theorem noticeAlreadyPublishedBarsWithdrawal :
    withdrawalTimely false true true = false := by decide

example : withdrawalTimely false true false = true := by decide
example : withdrawalTimely true false false = false := by decide
```

</details>

### [新疆维吾尔自治区城镇供热条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d)

索引公布日 2026-07-29，施行日 2026-10-01。

> 第十四条　供热经营许可证有效期届满需要延续的，供热单位应当在有效期届满三十日前向发证机关提出申请。发证机关应当根据供热单位的申请，在供热经营许可证有效期届满前作出是否准予延续的决定；逾期未作决定的，视为准予延续。

[第 14 条 · 供热经营许可延续程序 · 查看 Lean 形式化](新疆维吾尔自治区城镇供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热经营许可延续程序。延续申请应至少提前三十日提出；发证机关逾期未作决定的，视为准予延续。 -/
def timelyRenewalApplication (daysBeforeExpiry : Nat) : Prop :=
  30 ≤ daysBeforeExpiry

def deemedRenewed (validRenewalApplication decisionByExpiry : Bool) : Prop :=
  validRenewalApplication = true ∧ decisionByExpiry = false

theorem timelyApplicationWithoutDecisionDeemedRenewed :
    timelyRenewalApplication 30 ∧ deemedRenewed true false := by
  exact ⟨by unfold timelyRenewalApplication; decide, ⟨rfl, rfl⟩⟩

example : ¬ timelyRenewalApplication 29 := by
  unfold timelyRenewalApplication
  decide

example : ¬ deemedRenewed true true := by
  unfold deemedRenewed
  decide
```

</details>

> 第二十四条　供热价格实行政府定价或者政府指导价。
> 州、市（地）人民政府（行政公署），县（市）人民政府应当遵循合理补偿成本、促进节约用热、坚持公平负担的原则，根据供热成本、当地经济社会发展水平合理确定和调整供热价格；供热价格不足以补偿正常的供热成本但又不能及时调整的，设区的市、县（市）人民政府可以对供热单位给予补贴。
> 确定和调整供热价格应当依法依规履行听取社会意见等程序，并应当定期进行成本监审，确保供热价格科学透明。

[第 24 条 · 供热价格补贴条件 · 查看 Lean 形式化](新疆维吾尔自治区城镇供热条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热价格补贴条件。设区的市、县（市）政府在供热价格不足以补偿正常成本且不能及时调整时，可以给予供热单位补贴。 -/
def heatSubsidyCondition (coversNormalCosts canAdjustInTime : Bool) : Prop :=
  coversNormalCosts = false ∧ canAdjustInTime = false

theorem timelyAdjustmentPrecludesSubsidyCondition (coversNormalCosts : Bool) :
    ¬ heatSubsidyCondition coversNormalCosts true := by
  intro condition
  cases condition.2

example : heatSubsidyCondition false false := ⟨rfl, rfl⟩

example : ¬ heatSubsidyCondition true false := by
  unfold heatSubsidyCondition
  decide
```

</details>

### [新疆维吾尔自治区城镇生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e)

索引公布日 2026-07-29，施行日 2026-07-29。

> 第四条　县级以上人民政府应当加强对城镇生活垃圾管理工作的领导，建立城镇生活垃圾分类工作协调机制，完善城镇生活垃圾分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，加强生活垃圾分类管理能力建设，推动城镇生活垃圾减量化、资源化、无害化，所需工作经费纳入本级财政预算。
> 镇人民政府、街道办事处负责本辖区内城镇生活垃圾源头减量、分类投放、收集的宣传、监督等日常管理工作。

[第 4 条 · 第一款县级以上人民政府的协调、管理体系和预算职责 · 查看 Lean 形式化](新疆维吾尔自治区城镇生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款县级以上人民政府的协调、管理体系和预算职责。管理体系按分类投放、收集、运输和处理四个环节检查，并核对协调机制及本级财政预算。 -/
def wasteManagementPlan (coordination sorting collection transport treatment localBudget : Bool) : Bool :=
  coordination && sorting && collection && transport && treatment && localBudget

theorem wastePlanIncludesCollectionTransportAndBudget
    (coordination sorting collection transport treatment localBudget : Bool)
    (h : wasteManagementPlan coordination sorting collection transport treatment localBudget = true) :
    collection = true ∧ transport = true ∧ localBudget = true := by
  simp [wasteManagementPlan, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.2, h.1.1.2, h.2⟩

example : wasteManagementPlan true true true true true true = true := by decide
example : wasteManagementPlan true true true true true false = false := by decide
```

</details>

> 第十二条　任何单位和个人有权对违反城镇生活垃圾管理规定的行为进行举报和投诉。
> 县级以上人民政府环境卫生主管部门和其他负有管理职责的部门应当向社会公布举报和投诉方式，受理有关城镇生活垃圾管理方面的举报和投诉，并及时办理。

[第 12 条 · 第二款举报投诉办理 · 查看 Lean 形式化](新疆维吾尔自治区城镇生活垃圾管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款举报投诉办理。县级以上环境卫生主管部门和其他负有管理职责的部门应公布渠道、受理举报投诉并及时办理。 -/
def complaintProcedure (channelsPublished accepted timelyHandled : Bool) : Bool :=
  channelsPublished && accepted && timelyHandled

theorem complaintIntakeStillRequiresTimelyHandling (timelyHandled : Bool) :
    complaintProcedure true true timelyHandled = timelyHandled := by
  rfl

example : complaintProcedure true true true = true := by decide
example : complaintProcedure true true false = false := by decide
```

</details>

### [新疆维吾尔自治区塔里木河流域水资源管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十二条　塔委会以会议的方式行使决策职权。塔委会每年至少召开两次会议。塔委会作出的决议、决定，应当由塔委会组成人员过半数通过。会议的决议、决定应当及时通知流域内各州（地）、兵团各师。

[第 12 条 · 塔委会年度会议次数及决议表决 · 查看 Lean 形式化](新疆维吾尔自治区塔里木河流域水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 塔委会年度会议次数及决议表决。每年至少召开两次会议，决议须经全体组成人员过半数通过。 -/
def meetingAndVoteCompliant (meetings members yesVotes : Nat) : Prop :=
  2 ≤ meetings ∧ yesVotes ≤ members ∧ members < 2 * yesVotes

theorem halfVoteInsufficient (meetings members yesVotes : Nat)
    (half : members = 2 * yesVotes) :
    ¬ meetingAndVoteCompliant meetings members yesVotes := by
  intro compliant
  exact (Nat.lt_irrefl members) (half ▸ compliant.2.2)

example : meetingAndVoteCompliant 2 8 5 := by
  unfold meetingAndVoteCompliant
  decide
example : ¬ meetingAndVoteCompliant 2 8 4 :=
  halfVoteInsufficient 2 8 4 rfl
```

</details>

> 第四十二条　违反本条例规定，流域内重要水库（水电站）管理单位、用水单位和个人拒不服从水量统一调度的，由县级以上水行政主管部门或者有关流域管理机构责令限期改正，并可处二万元以上十万元以下罚款。

[第 42 条 · 拒不服从水量统一调度的限期改正和可选罚款 · 查看 Lean 形式化](新疆维吾尔自治区塔里木河流域水资源管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不服从水量统一调度的限期改正和可选罚款。已认定属于本条适用主体且拒不服从统一调度时，应责令限期改正。选择罚款时，金额须在二万元至十万元之间，含端点。 -/
def refusalDispositionCompliant (correctionOrdered : Bool)
    (fineYuan : Option Nat) : Prop :=
  correctionOrdered = true ∧
    match fineYuan with
    | none => True
    | some amount => 20000 ≤ amount ∧ amount ≤ 100000

theorem correctionOrderRequired (fine : Option Nat) :
    ¬ refusalDispositionCompliant false fine :=
  fun compliant => Bool.noConfusion compliant.1

example : refusalDispositionCompliant true (some 100000) := by
  unfold refusalDispositionCompliant
  decide
example : refusalDispositionCompliant true none := ⟨rfl, trivial⟩
example : ¬ refusalDispositionCompliant true (some 19999) := by
  unfold refusalDispositionCompliant
  decide
```

</details>

### [新疆维吾尔自治区大气污染防治条例](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第十四条　对超过重点大气污染物排放总量控制指标或者未完成国家和自治区下达的大气环境质量改善目标的地区，自治区人民政府生态环境主管部门暂停审批该区域内新增重点大气污染物建设项目的环境影响评价文件。

[第 14 条 · 新增重点大气污染物建设项目环境影响评价文件的审批 · 查看 Lean 形式化](新疆维吾尔自治区大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增重点大气污染物建设项目环境影响评价文件的审批。地区超过总量控制指标或者未完成下达的改善目标时暂停审批。 -/
def suspendApproval (exceedsControl meetsTarget : Bool) : Bool :=
  exceedsControl || !meetsTarget

theorem exceedanceTriggersSuspension : suspendApproval true true = true := by decide

example : suspendApproval false false = true := by decide
example : suspendApproval false true = false := by decide
```

</details>

> 第二十条　任何单位和个人有权对污染大气环境的行为，向县级以上人民政府生态环境主管部门或者其他负有大气环境保护监督管理职责的部门举报、投诉。
> 县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当公布举报、投诉方式。举报、投诉的违法行为属于本部门职责范围的，应当及时核实、处理，并答复实名举报、投诉人；不属于本部门职责范围的，应当及时移交有权处理的部门，并告知实名举报、投诉人。

[第 20 条 · 举报投诉的职责分流及实名反馈 · 查看 Lean 形式化](新疆维吾尔自治区大气污染防治条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉的职责分流及实名反馈。范围内核实处理并答复实名举报投诉人，范围外及时移交并告知实名举报投诉人。 -/
inductive ComplaintAction where
  | verifyAndHandle | reply | transfer | notify
  deriving DecidableEq

def complaintActions (withinDuties named : Bool) : List ComplaintAction :=
  if withinDuties then
    if named then [.verifyAndHandle, .reply] else [.verifyAndHandle]
  else
    if named then [.transfer, .notify] else [.transfer]

theorem namedOutsideComplaintIsReferred :
    complaintActions false true = [.transfer, .notify] := by decide

example : complaintActions true true = [.verifyAndHandle, .reply] := by decide
example : ComplaintAction.notify ∉ complaintActions false false := by decide
```

</details>

### [新疆维吾尔自治区天山自然遗产地保护条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0)

索引公布日 2020-09-19，施行日 2020-09-19。

> 第十三条　组织编制天山自然遗产地保护规划的机关应当通过招标、方案征选等公平竞争方式，选择具有相应资质等级的单位承担规划编制工作。
> 编制天山自然遗产地保护规划，应当执行国家和自治区有关规划设计标准、规范，广泛征求专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。

[第 13 条 · 天山自然遗产地保护规划选任编制单位 · 查看 Lean 形式化](新疆维吾尔自治区天山自然遗产地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 天山自然遗产地保护规划选任编制单位。选任方式须公平竞争，且选任单位须具备相应资质等级。 -/
def plannerSelectionMeetsRequirements (fairCompetition qualified : Bool) : Bool :=
  fairCompetition && qualified

theorem unqualifiedPlannerFailsSelection (fairCompetition : Bool) :
    plannerSelectionMeetsRequirements fairCompetition false = false := by
  cases fairCompetition <;> rfl

example : plannerSelectionMeetsRequirements true true = true := rfl
example : plannerSelectionMeetsRequirements false true = false := rfl
```

</details>

> 第十六条　天山自然遗产地保护规划的编制机关，应当组织有关部门和专家定期对规划实施情况进行评估，并向本级人民代表大会常务委员会和规划审批机关提交评估报告。

[第 16 条 · 天山自然遗产地保护规划实施情况评估 · 查看 Lean 形式化](新疆维吾尔自治区天山自然遗产地保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 天山自然遗产地保护规划实施情况评估。编制机关须组织有关部门和专家定期评估，向本级人大常委会和规划审批机关分别提交报告。 -/
def assessmentRequirementsMet (periodic departments experts localStandingCommittee
    approvalAuthority : Bool) : Bool :=
  periodic && departments && experts && localStandingCommittee && approvalAuthority

theorem approvalAuthorityReportAloneInsufficient :
    assessmentRequirementsMet true true true false true = false := rfl

example : assessmentRequirementsMet true true true true true = true := rfl
example : assessmentRequirementsMet true true false true true = false := rfl
```

</details>

### [新疆维吾尔自治区奶业条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300)

施行日 2011-12-01。

> 第五条　县级以上人民政府畜牧兽医、质量技术监督、工商、卫生、食品药品监督以及其他有关部门，按照国务院《乳品质量安全监督管理条例》和本条例规定的职责范围，履行奶业监督管理职责。
> 前款规定由县级以上人民政府畜牧兽医行政主管部门履行的职责，可以委托其所属的奶业管理机构实施，但是行政许可除外。

[第 5 条 · 第二款职责委托 · 查看 Lean 形式化](新疆维吾尔自治区奶业条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款职责委托。县级以上畜牧兽医主管部门可委托所属奶业管理机构实施自身法定职责，行政许可除外。 -/
def mayDelegate (ownDuty affiliatedAgency licensing : Bool) : Bool :=
  ownDuty && affiliatedAgency && !licensing

theorem licensing_excluded_from_delegation (duty agency : Bool) :
    mayDelegate duty agency true = false := by
  cases duty <;> cases agency <;> rfl

example : mayDelegate true true false = true := rfl
example : mayDelegate true false false = false := rfl
example : mayDelegate true true true = false := rfl
```

</details>

> 第三十八条　任何单位和个人有权对违反本条例的行为进行举报或者投诉；受理举报或者投诉的有关部门应当及时调查处理，对举报或者投诉重大违法行为查证属实的给予奖励。

[第 38 条 · 重大违法举报或投诉奖励 · 查看 Lean 形式化](新疆维吾尔自治区奶业条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大违法举报或投诉奖励。举报或投诉涉及重大违法行为且经查证属实，应予奖励。 -/
def rewardDue (reported complained serious verified : Bool) : Bool :=
  (reported || complained) && serious && verified

theorem reward_requires_verification (reported complained serious : Bool)
    (h : rewardDue reported complained serious false = true) : False := by
  cases reported <;> cases complained <;> cases serious <;> cases h

example : rewardDue true false true true = true := rfl
example : rewardDue false true true true = true := rfl
example : rewardDue true true false true = false := rfl
example : rewardDue true false true false = false := rfl
```

</details>

### [新疆维吾尔自治区妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645)

索引公布日 2025-07-30，施行日 2025-09-01。

> 第十九条　县级以上人民政府在规划和建设基础设施、开展城市更新，推进新城等重点区域建设时，应当按照规定配建母婴室，提高女性厕位配建比例，在人流集中的场所，女厕位与男厕位的比例不小于二比一。
> 女职工较多的用人单位或者有条件的用人单位应当根据女职工的需要，配置女职工卫生室、孕妇休息室、母婴室等设施，为女职工提供便利。
> 鼓励超市、商场、影院等人员聚集的经营场所配备满足妇女需要的公共厕所和母婴室等设施。

[第 19 条 · 第一款所列建设事项中人流集中场所的女厕位配建比例 · 查看 Lean 形式化](新疆维吾尔自治区妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列建设事项中人流集中场所的女厕位配建比例。人流集中场所的女厕位数量至少为男厕位数量的两倍。 -/
def Article19RatioOK (covered crowded : Bool) (female male : Nat) : Prop :=
  covered = true → crowded = true → 2 * male ≤ female

theorem crowdedSiteHasRequiredRatio {covered crowded : Bool} {female male : Nat}
    (h : Article19RatioOK covered crowded female male)
    (hc : covered = true) (hd : crowded = true) : 2 * male ≤ female :=
  h hc hd

example : Article19RatioOK true true 6 3 := by
  unfold Article19RatioOK
  decide
example : ¬ Article19RatioOK true true 5 3 := by
  unfold Article19RatioOK
  decide
```

</details>

> 第二十八条　农村妇女享有与男子平等的宅基地使用权。妇女离婚后在原居住地生活且无住房，申请建房用地符合条件的，集体经济组织应当安排宅基地，乡镇人民政府应当依照国家和自治区的有关规定予以批准。

[第 28 条 · 离婚后符合条件的农村妇女宅基地安排 · 查看 Lean 形式化](新疆维吾尔自治区妇女权益保障条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离婚后符合条件的农村妇女宅基地安排。仍在原居住地生活、无住房且建房用地申请符合条件时，集体经济组织应安排宅基地。 -/
def Article28AllocationTriggered
    (ruralWoman divorced originalResidence hasHousing eligibleApplication : Bool) : Bool :=
  ruralWoman && divorced && originalResidence && !hasHousing && eligibleApplication

theorem housingPrecludesThisAllocationTrigger
    (ruralWoman divorced originalResidence eligibleApplication : Bool) :
    Article28AllocationTriggered ruralWoman divorced originalResidence true
      eligibleApplication = false := by
  simp [Article28AllocationTriggered]

example : Article28AllocationTriggered true true true false true = true := by decide
example : Article28AllocationTriggered true true false false true = false := by decide
```

</details>

### [新疆维吾尔自治区安全生产条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6)

索引公布日 2023-10-03，施行日 2023-12-01。

> 第五条　县级以上人民政府应当将安全生产工作纳入本行政区域国民经济和社会发展规划，制定并组织实施安全生产规划。安全生产规划应当与国土空间规划等相关规划相衔接。
> 有关部门应当将安全生产纳入本行业、本部门发展规划，并与本行政区域安全生产规划相衔接。

[第 5 条 · 政府和部门规划 · 查看 Lean 形式化](新疆维吾尔自治区安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府和部门规划。县级以上人民政府须纳入本行政区域国民经济和社会发展规划，制定并组织实施相关专项规划，并与相关规划相衔接。 -/
def governmentPlanningCompliant (countyOrAbove integrated formulated implemented aligned : Bool) : Bool :=
  !countyOrAbove || (integrated && formulated && implemented && aligned)

theorem planningRequiresImplementation (integrated formulated aligned : Bool) :
    governmentPlanningCompliant true integrated formulated false aligned = false := by
  simp [governmentPlanningCompliant]

example : governmentPlanningCompliant true true true true true = true := by decide
example : governmentPlanningCompliant true true true true false = false := by decide
```

</details>

> 第六条　县级以上人民政府应当建立和完善安全生产工作责任考核制和事故责任追究制，加强安全生产基础设施建设和安全生产监管能力建设，督促有关部门依法履行安全生产监督管理职责；安全生产所需经费列入本级财政预算，并与经济社会发展状况相适应。
> 县级以上人民政府的安全生产委员会负责研究部署、统筹协调本行政区域内的安全生产工作，提出安全生产工作的政策措施，定期分析研判安全生产形势，研究解决安全生产中的重大问题。

[第 6 条 · 本级财政预算 · 查看 Lean 形式化](新疆维吾尔自治区安全生产条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级财政预算。县级以上人民政府应将所需经费列入本级财政预算，并使其与经济社会发展状况相适应。 -/
def budgetCompliant (countyOrAbove listedAtOwnLevel alignedWithDevelopment : Bool) : Bool :=
  !countyOrAbove || (listedAtOwnLevel && alignedWithDevelopment)

theorem listedBudgetRequiresAlignment :
    budgetCompliant true true false = false := by decide

example : budgetCompliant true true true = true := by decide
example : budgetCompliant true false true = false := by decide
```

</details>

### [新疆维吾尔自治区宗教事务条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1)

索引公布日 2024-01-04，施行日 2024-02-01。

> 第二十二条　宗教活动场所经批准筹备并建设完工后，应当向所在地县级人民政府宗教事务部门申请登记，县级人民政府宗教事务部门应当自收到申请之日起三十日内对该宗教活动场所的管理组织、规章制度建设等情况进行审核，对符合条件的予以登记，发给《宗教活动场所登记证》。

[第 22 条 · 宗教活动场所登记的审核期限与办理结果 · 查看 Lean 形式化](新疆维吾尔自治区宗教事务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宗教活动场所登记的审核期限与办理结果。县级宗教事务部门应自收到申请之日起三十日内审核，对符合条件的场所予以登记并发证。 -/
def venueRegistrationProcedure (daysFromReceiptToReview : Nat)
    (qualifies registered certificateIssued : Bool) : Prop :=
  daysFromReceiptToReview ≤ 30 ∧
    (qualifies = true → registered = true ∧ certificateIssued = true)

theorem reviewAfterThirtyDaysMissesDeadline (days : Nat)
    (late : 30 < days) :
    ¬ venueRegistrationProcedure days true true true := by
  intro compliant
  exact (Nat.not_le_of_lt late) compliant.1

example : venueRegistrationProcedure 30 true true true := by
  unfold venueRegistrationProcedure
  decide

example : ¬ venueRegistrationProcedure 30 true true false := by
  unfold venueRegistrationProcedure
  decide
```

</details>

> 第五十六条　为了公共利益确需征收宗教团体、宗教院校或者宗教活动场所房屋、构筑物的，征收人应当与该宗教团体、宗教院校或者宗教活动场所协商，并征求房屋、构筑物所在地州、市（地）人民政府（行政公署）宗教事务部门的意见，按照国家房屋征收的有关规定执行。宗教团体、宗教院校、宗教活动场所可以选择货币补偿，也可以选择房屋产权调换或者重建。

[第 56 条 · 因公共利益确需征收房屋、构筑物时的办理要求 · 查看 Lean 形式化](新疆维吾尔自治区宗教事务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因公共利益确需征收房屋、构筑物时的办理要求。征收人须与相关宗教团体、院校或场所协商，征求所在地州、市（地）宗教事务部门意见，并按国家房屋征收规定执行。 -/
def expropriationProcedure (consultedInstitution soughtLocalAffairsOpinion
    followedNationalRules : Bool) : Bool :=
  consultedInstitution && soughtLocalAffairsOpinion && followedNationalRules

theorem expropriationNeedsReligiousAffairsOpinion (soughtOpinion : Bool) :
    expropriationProcedure true soughtOpinion true = soughtOpinion := by
  cases soughtOpinion <;> rfl

example : expropriationProcedure true true true = true := by decide
example : expropriationProcedure true false true = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法](https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed)

索引公布日 2022-10-04，施行日 2022-11-01。

> 第十条　自治区人民政府应当在本级财政预算中安排中小企业发展专项资金。
> 州、市（地）、县（市、区）人民政府（行政公署）应当根据本地实际情况，在本级财政预算中安排中小企业发展专项资金，并向小型微型企业倾斜，为中小企业提供财政支持。

[第 10 条 · 自治区和州、市（地）、县（市、区）本级专项资金安排 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区和州、市（地）、县（市、区）本级专项资金安排。均须在本级财政预算中安排专项资金，条文还要求州、市（地）、县（市、区）的安排向小型微型企业倾斜 -/
inductive BudgetLevel where
  | autonomousRegion
  | prefectureCityOrCounty

def specialFundAllocationMet (level : BudgetLevel)
    (inOwnBudget prioritizesSmallAndMicro : Bool) : Bool :=
  match level with
  | .autonomousRegion => inOwnBudget
  | .prefectureCityOrCounty => inOwnBudget && prioritizesSmallAndMicro

theorem localAllocationRequiresSmallBusinessPriority (inOwnBudget : Bool) :
    specialFundAllocationMet .prefectureCityOrCounty inOwnBudget true = inOwnBudget ∧
    specialFundAllocationMet .prefectureCityOrCounty inOwnBudget false = false := by
  simp [specialFundAllocationMet]

example : specialFundAllocationMet .prefectureCityOrCounty true true = true := by decide
example : specialFundAllocationMet .prefectureCityOrCounty true false = false := by decide
example : specialFundAllocationMet .autonomousRegion false true = false := by decide
```

</details>

> 第十一条　中小企业发展专项资金的使用，由县级以上人民政府工业和信息化主管部门提出计划，同级财政部门及时安排，审计部门进行审计监督。
> 自治区中小企业发展专项资金具体管理办法由自治区财政部门会同自治区工业和信息化部门制定。

[第 11 条 · 第一款专项资金使用的职责分工 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款专项资金使用的职责分工。县级以上工业和信息化主管部门提出计划，同级财政部门及时安排，审计部门进行审计监督 -/
def fundAdministrationMet (industryDepartmentProposed financeDepartmentActedOnTime
    auditDepartmentSupervised : Bool) : Bool :=
  industryDepartmentProposed && financeDepartmentActedOnTime && auditDepartmentSupervised

theorem fundPlanAndAllocationStillRequireAudit (auditDepartmentSupervised : Bool) :
    fundAdministrationMet true true auditDepartmentSupervised = true →
      auditDepartmentSupervised = true := by
  simp [fundAdministrationMet]

example : fundAdministrationMet true true true = true := by decide
example : fundAdministrationMet true true false = false := by decide
example : fundAdministrationMet true false true = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185)

索引公布日 2024-11-29，施行日 2024-11-29。

> 第七条　人民防空经费由县级以上人民政府和社会共同负担。
> 县级以上人民政府负担的人民防空建设经费列入同级财政预算，其比例按照国家和自治区有关规定执行。
> 社会负担的人民防空经费包括：
> （一）修建防空地下室的经费；
> （二）修建本单位人员与物资掩蔽工程的经费；
> （三）依法应当由社会负担的其他人民防空经费。

[第 7 条 · 政府负担的建设经费预算 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府负担的建设经费预算。县级以上政府负担的建设经费列入同级财政预算，比例按国家和自治区有关规定执行。 -/
def art7GovernmentBudget (sameLevelBudget lawfulProportion : Bool) : Bool :=
  sameLevelBudget && lawfulProportion

theorem governmentBudget_both (sameLevel proportion : Bool) :
    art7GovernmentBudget sameLevel proportion = true ↔
      sameLevel = true ∧ proportion = true := by
  cases sameLevel <;> cases proportion <;> decide

example : art7GovernmentBudget true true = true := by decide
example : art7GovernmentBudget false true = false := by decide
```

</details>

> 第十九条　除国家和自治区规定外，任何单位和个人不得批准减免防空地下室的建筑面积和人民防空工程易地建设费。

[第 19 条 · 易地建设费减免限制 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国人民防空法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设费减免限制。易地建设费减免的批准受国家和自治区有关规定限制。 -/
def art19FeeReductionProhibited (approved applicableProvision : Bool) : Bool :=
  approved && !applicableProvision

theorem feeReduction_prohibitedWithoutBasis (approved : Bool) :
    art19FeeReductionProhibited approved false = approved := by
  cases approved <;> decide

example : art19FeeReductionProhibited true false = true := by decide
example : art19FeeReductionProhibited true true = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法](https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660)

索引公布日 2022-06-03，施行日 2022-06-03。

> 第八条　对利用财政性资金设立应用类科技项目和其他相关科技项目，县级以上人民政府科学技术、发展和改革、工业和信息化、农业农村等主管部门应当发挥市场对技术研发方向、路线选择和创新资源配置的导向作用，在制定相关科技规划、计划和编制项目指南时，应当将科技成果转化内容纳入其中，并听取相关行业、企业、协（学）会以及研究开发机构和高等院校等的意见。
> 在组织实施应用类科技项目时，应当明确项目承担单位和项目负责人的科技成果转化责任。

[第 8 条 · 财政性科技项目管理 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政性科技项目管理。财政性资金设立的应用类及其他相关项目触发规划和指南的转化内容、征求意见义务；实施应用类项目时明确两类责任。 -/
inductive ProjectKind where
  | applied | related | other
  deriving DecidableEq

structure ProjectDuties where
  includeConversionContent : Bool
  seekStakeholderViews : Bool
  specifyImplementingUnitResponsibility : Bool
  specifyProjectLeadResponsibility : Bool
  deriving DecidableEq

def projectDuties (kind : ProjectKind) (fiscalFunding planning implementing : Bool) :
    ProjectDuties :=
  let included := fiscalFunding && decide (kind = .applied ∨ kind = .related)
  let planningDuty := included && planning
  let implementationDuty := implementing && decide (kind = .applied)
  ⟨planningDuty, planningDuty, implementationDuty, implementationDuty⟩

theorem related_project_planning (planning implementing : Bool) :
    projectDuties .related true planning implementing =
      ⟨planning, planning, false, false⟩ := by
  cases planning <;> cases implementing <;> decide

example : projectDuties .applied true true true = ⟨true, true, true, true⟩ := by decide
example : projectDuties .related false true true = ⟨false, false, false, false⟩ := by decide
```

</details>

> 第二十六条　以财政资金全额或者部分出资购买、建设的大型科学仪器设备及科研重大基础设施、科技文献等科技资源，管理单位应当依法向社会提供共享服务。

[第 26 条 · 财政出资科技资源共享 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政出资科技资源共享。财政全额或部分出资购买或建设符合条文范围的科技资源时，管理单位依法向社会提供共享服务。 -/
inductive FiscalFunding where
  | none | partiallyFunded | full
  deriving DecidableEq

inductive Acquisition where
  | purchased | constructed | other
  deriving DecidableEq

def sharingDuty (eligibleTechnologyResource : Bool)
    (funding : FiscalFunding) (acquisition : Acquisition) : Bool :=
  eligibleTechnologyResource && decide (funding ≠ .none) &&
    decide (acquisition = .purchased ∨ acquisition = .constructed)

theorem partial_funding_same_sharing_duty (eligible : Bool)
    (acquisition : Acquisition) :
    sharingDuty eligible .partiallyFunded acquisition =
      sharingDuty eligible .full acquisition := by
  cases eligible <;> cases acquisition <;> decide

example : sharingDuty true .partiallyFunded .constructed = true := by decide
example : sharingDuty true .none .purchased = false := by decide
example : sharingDuty false .full .purchased = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国公路法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第五条　公路规划的编制和审批，按照《中华人民共和国公路法》执行。批准的公路规划需要修改的，经科学论证后，由原编制机关提出修改方案，报原批准机关批准。
> 新建、改建、扩建公路建设项目应当符合公路规划，对未纳入公路规划或者与公路规划不一致的公路建设项目，不予批准。

[第 5 条 · 新建、改建、扩建公路建设项目的规划审查 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国公路法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建公路建设项目的规划审查。未纳入公路规划或者与公路规划不一致的项目，不予批准。 -/
def article5PlanningRefusalGround (included consistent : Bool) : Prop :=
  included = false ∨ consistent = false

theorem article5_planning_refusal_ground (included consistent : Bool) :
    ¬ article5PlanningRefusalGround included consistent ↔
      included = true ∧ consistent = true := by
  cases included <;> cases consistent <;>
    simp [article5PlanningRefusalGround]

example : article5PlanningRefusalGround true false := by
  simp [article5PlanningRefusalGround]

example : ¬ article5PlanningRefusalGround true true := by
  simp [article5PlanningRefusalGround]
```

</details>

> 第二十一条　在公路上增设或者改造平交道口的，应当经公路管理机构批准。属于经营性公路的，公路管理机构应当在批准前征求公路经营企业的意见。

[第 21 条 · 公路平交道口增设或改造的批准及征求意见 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国公路法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路平交道口增设或改造的批准及征求意见。增设或改造须经公路管理机构批准；经营性公路还须在批准前征求公路经营企业意见。 -/
def article21IntersectionProcedure
    (operatingHighway agencyApproved operatorConsultedBeforeApproval : Bool) : Prop :=
  agencyApproved = true ∧
    (operatingHighway = true → operatorConsultedBeforeApproval = true)

theorem article21_operating_highway_approval_and_consultation
    (agencyApproved operatorConsultedBeforeApproval : Bool) :
    article21IntersectionProcedure true agencyApproved operatorConsultedBeforeApproval ↔
      agencyApproved = true ∧ operatorConsultedBeforeApproval = true := by
  simp [article21IntersectionProcedure]

example : article21IntersectionProcedure false true false := by
  simp [article21IntersectionProcedure]

example : ¬ article21IntersectionProcedure true true false := by
  simp [article21IntersectionProcedure]
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第七条　农业科研单位和有关学校从事农业技术推广工作的科技人员，在评定职称时，应当将其从事农业技术推广工作的实际成绩作为考核的重要内容。
> 在乡、村农业技术推广人员评定职称时，应当以业务水平和工作实绩为主。有突出贡献的，不受任职时间和学历的限制。

[第 7 条 · 第二款中乡、村推广人员职称评定的任职时间和学历限制 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款中乡、村推广人员职称评定的任职时间和学历限制。乡、村农业技术推广人员在评定职称时有突出贡献的，任职时间和学历限制均不适用。 -/
def meetsTitleTimeAndEducation (outstanding timeMet educationMet : Bool) : Bool :=
  outstanding || (timeMet && educationMet)

theorem outstanding_contribution_waives_both (timeMet educationMet : Bool) :
    meetsTitleTimeAndEducation true timeMet educationMet = true := by rfl

example : meetsTitleTimeAndEducation true false false = true := by decide
example : meetsTitleTimeAndEducation false true false = false := by decide
example : meetsTitleTimeAndEducation false true true = true := by decide
```

</details>

> 第十二条　各级人民政府应当保障农业技术推广机构必要的试验示范场所、办公场所、推广和培训设施设备等工作条件。各级农业技术推广机构试验、示范用地不得少于3—8公顷。
> 农业技术推广机构已有的试验、示范用地予以保留；无试验、示范用地或者试验、示范用地不足的，依照土地管理法律、法规的有关规定予以解决。
> 农业技术推广设施、试验示范场所、生产资料和其他财产，任何部门不得破坏、侵占和挪用。

[第 12 条 · 第二款的既有用地保留及缺额处理 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的既有用地保留及缺额处理。现有试验、示范用地予以保留，无地或面积不足的另依土地管理法律、法规处理。面积门槛以外部给定的适用最低标准为准。 -/
def landAdministration (hasLand : Bool) (area applicableMinimum : Nat) : Bool × Bool :=
  (hasLand, !hasLand || decide (area < applicableMinimum))

theorem existing_shortfall_keeps_land (area applicableMinimum : Nat)
    (shortfall : area < applicableMinimum) :
    landAdministration true area applicableMinimum = (true, true) := by
  simp [landAdministration, shortfall]

example : landAdministration true 2 3 = (true, true) := by decide
example : landAdministration true 3 3 = (true, false) := by decide
example : landAdministration false 0 3 = (false, true) := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十八条　国家规定应当进行包装销售的农产品，必须包装销售；包装的农产品拆包销售的，可以不再另行包装。

[第 18 条 · 农产品销售包装义务及拆包例外 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农产品销售包装义务及拆包例外。国家规定应当包装销售的农产品须包装销售；包装农产品拆包销售可免另行包装。 -/
def salePackagingCompliant
    (packagingMandated soldAfterUnpacking soldPackaged : Bool) : Prop :=
  packagingMandated = false ∨ soldAfterUnpacking = true ∨ soldPackaged = true

theorem unpackagedSaleWhenPackagingMandated (soldAfterUnpacking : Bool) :
    salePackagingCompliant true soldAfterUnpacking false ↔ soldAfterUnpacking = true := by
  simp [salePackagingCompliant]

example : salePackagingCompliant true true false := by
  unfold salePackagingCompliant
  decide

example : ¬ salePackagingCompliant true false false := by
  unfold salePackagingCompliant
  decide
```

</details>

> 第二十三条　农产品销售企业应当建立销售记录，如实记载销售的农产品品名、产地、数量、销售时间、流向等相关情况。销售记录保存期限不得少于二年。

[第 23 条 · 农产品销售企业的记录内容和保存期限 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农产品销售企业的记录内容和保存期限。建立销售记录，如实记载品名、产地、数量、销售时间、流向等相关情况，且保存至少二年。 -/
def salesRecordCompliant (established accurateAndComplete : Bool)
    (retentionYears : Nat) : Prop :=
  established = true ∧ accurateAndComplete = true ∧ 2 ≤ retentionYears

theorem completeSalesRecordMeetsTwoYearMinimum (years : Nat)
    (retained : 2 ≤ years) : salesRecordCompliant true true years :=
  ⟨rfl, rfl, retained⟩

example : salesRecordCompliant true true 2 := by
  unfold salesRecordCompliant
  decide

example : ¬ salesRecordCompliant true true 1 := by
  unfold salesRecordCompliant
  decide

example : ¬ salesRecordCompliant true false 3 := by
  unfold salesRecordCompliant
  decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86)

索引公布日 2021-05-27，施行日 2021-10-01。

> 第五条　农村土地承包经营合同管理工作经费由同级人民政府财政给予保障，不得向农民收取。

[第 5 条 · 合同管理工作经费 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合同管理工作经费。同级人民政府财政保障工作经费，禁止向农民收取。 -/
def managementFundingComplies (sameLevelFiscalSupport chargesFarmers : Bool) : Bool :=
  sameLevelFiscalSupport && !chargesFarmers

theorem managementFundingCannotChargeFarmers (support : Bool)
    (h : managementFundingComplies support true = true) : False := by
  cases support <;> contradiction

example : managementFundingComplies true false = true := by decide
example : managementFundingComplies true true = false := by decide
example : managementFundingComplies false false = false := by decide
```

</details>

> 第十三条　土地承包经营权证或者林权证等证书污损、破损，承包方申请换发的，不动产登记机构应当按照规定予以换发，并收回原证书。
> 土地承包经营权证或者林权证等证书灭失、遗失，承包方申请补发的，由不动产登记机构在其门户网站上刊发灭失、遗失声明，十五个工作日后，予以补发，补发事项应当记载于不动产登记簿。

[第 13 条 · 第二款证书补发 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款证书补发。证书灭失、遗失且承包方申请补发的，由登记机构在其门户网站刊发声明，十五个工作日后补发并记载于登记簿。 -/
def lostCertificateReissueComplies (holderApplied portalNotice recordedInRegister : Bool)
    (elapsedWorkingDays : Nat) : Prop :=
  holderApplied = true ∧ portalNotice = true ∧
    15 ≤ elapsedWorkingDays ∧ recordedInRegister = true

theorem replacementRequiresFifteenWorkingDays
    (applied notice recorded : Bool) (days : Nat)
    (h : lostCertificateReissueComplies applied notice recorded days) :
    15 ≤ days :=
  h.2.2.1

example : lostCertificateReissueComplies true true true 15 := by
  unfold lostCertificateReissueComplies
  decide

example : ¬ lostCertificateReissueComplies true true true 14 := by
  unfold lostCertificateReissueComplies
  decide

example : ¬ lostCertificateReissueComplies true true false 15 := by
  unfold lostCertificateReissueComplies
  decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7)

索引公布日 2019-09-20，施行日 2020-01-01。

> 第十三条　农民专业合作社成员可以按照章程转让其账户内记载的出资额和公积金份额。章程未作规定的，需经理事会提议，成员大会决定。
> 国家财政直接补助形成的财产量化到成员的份额，不得转让。
> 入社成员账户内记载的出资额和公积金份额可以依法继承*。

[第 13 条 · 成员账户内记载的出资额、公积金份额转让 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成员账户内记载的出资额、公积金份额转让。按照章程转让；章程未作规定时须经理事会提议和成员大会决定。直接财政补助量化份额不得转让。 -/
inductive CharterTransferRule where
  | followed
  | notFollowed
  | silent

def memberShareTransferPermitted
    (directFiscalSubsidy : Bool) (charter : CharterTransferRule)
    (boardProposal assemblyDecision : Bool) : Bool :=
  !directFiscalSubsidy &&
    (match charter with
    | .followed => true
    | .notFollowed => false
    | .silent => boardProposal && assemblyDecision)

theorem assemblyAloneInsufficientWithoutCharter (directFiscalSubsidy : Bool) :
    memberShareTransferPermitted directFiscalSubsidy .silent false true = false := by
  cases directFiscalSubsidy <;> rfl

example : memberShareTransferPermitted false .silent true true = true := by decide
example : memberShareTransferPermitted true .followed true true = false := by decide
example : memberShareTransferPermitted false .notFollowed true true = false := by decide
```

</details>

> 第十九条　县级以上人民政府市场监督管理部门应当自农民专业合作社设立、变更或者注销登记之日起20日内，将有关登记信息通过国家企业信用信息公示系统向社会公示，并将经营异常名录的农民专业合作社通报同级农业农村主管部门。

[第 19 条 · 登记信息公示期限和经营异常名录通报 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记信息公示期限和经营异常名录通报。设立、变更和注销登记的信息须在登记之日起二十日内经国家企业信用信息公示系统向社会公示；列入经营异常名录的合作社须通报同级农业农村主管部门。 -/
inductive CooperativeRegistration where
  | establishment
  | modification
  | cancellation

def publicRegistrationNoticeOnTime (_registration : CooperativeRegistration)
    (elapsedDays : Nat) (throughNationalSystem : Bool) : Bool :=
  elapsedDays <= 20 && throughNationalSystem

def notifyPeerAgriculturalAuthorityRequired (onAbnormalOperationsList : Bool) : Bool :=
  onAbnormalOperationsList

theorem publicationDeadlineAppliesToEveryRegistration (kind : CooperativeRegistration) :
    publicRegistrationNoticeOnTime kind 20 true = true ∧
      publicRegistrationNoticeOnTime kind 21 true = false := by
  constructor <;> rfl

example : publicRegistrationNoticeOnTime .establishment 20 true = true := by decide
example : publicRegistrationNoticeOnTime .cancellation 1 false = false := by decide
example : notifyPeerAgriculturalAuthorityRequired true = true := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法](https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae)

索引公布日 2022-08-08，施行日 2022-09-01。

> 第五条　县级以上人民政府负责动物防疫工作的部门（以下简称动物防疫主管部门）主管本行政区域的动物防疫及其监督管理工作。
> 县级以上人民政府卫生健康、野生动物保护、交通运输、市场监管、公安、财政等部门以及海关，按照各自职责做好动物防疫相关工作。

[第 5 条 · 第二款行政分工 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款行政分工。县级以上人民政府相关部门及海关按照各自职责承担相关工作。 -/
def art5RelatedAssignment (customs countyOrAbove namedDepartment withinMandate : Bool) : Prop :=
  (customs = true ∨ (countyOrAbove = true ∧ namedDepartment = true)) ∧ withinMandate = true

theorem customsAssignmentDependsOnItsMandate (countyOrAbove namedDepartment withinMandate : Bool) :
    art5RelatedAssignment true countyOrAbove namedDepartment withinMandate ↔ withinMandate = true :=
  ⟨And.right, fun h => ⟨Or.inl rfl, h⟩⟩

example : art5RelatedAssignment false true true true := by unfold art5RelatedAssignment; decide
example : ¬ art5RelatedAssignment false false true true := by unfold art5RelatedAssignment; decide
example : ¬ art5RelatedAssignment true true true false := by unfold art5RelatedAssignment; decide
```

</details>

> 第十条　县级以上人民政府应当将动物疫病的监测、预防、控制、净化、消灭、检疫、无害化处理、应急、信息化建设，以及监督管理所需经费纳入本级预算。

[第 10 条 · 本级财政预算 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级财政预算。县级以上人民政府须将法定事项所需经费纳入本级预算。 -/
def art10BudgetCompliant (countyOrAbove coveredExpense sameLevelBudget : Bool) : Prop :=
  (countyOrAbove = true ∧ coveredExpense = true) → sameLevelBudget = true

theorem coveredExpenseRequiresSameLevelBudget (sameLevelBudget : Bool)
    (h : art10BudgetCompliant true true sameLevelBudget) : sameLevelBudget = true :=
  h ⟨rfl, rfl⟩

example : art10BudgetCompliant true true true := by unfold art10BudgetCompliant; decide
example : ¬ art10BudgetCompliant true true false := by unfold art10BudgetCompliant; decide
example : art10BudgetCompliant true false false := by unfold art10BudgetCompliant; decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法](https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072)

索引公布日 2020-03-31，施行日 2020-06-01。

> 第八条　民政部门应当指导婚姻登记机关将家庭美德、婚姻法律知识和反家庭暴力纳入婚姻家庭辅导的内容，告知婚姻当事人反家庭暴力的权利义务和救济途径。
> 司法行政部门应当针对家庭暴力加强法治宣传、法律咨询、公证、司法鉴定、人民调解等公共法律服务，健全婚姻家庭纠纷人民调解机制。
> 人民法院、人民检察院、公安机关应当结合家庭暴力典型案例向当事人和公众释法说理，普及、宣传反家庭暴力法律知识。

[第 8 条 · 第一款，婚姻家庭辅导及权利告知 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，婚姻家庭辅导及权利告知。民政部门指导婚姻登记机关将家庭美德、婚姻法律知识和反家庭暴力纳入辅导，并向当事人告知反家庭暴力的权利义务和救济途径。 -/
def marriageGuidanceReady
    (familyVirtues marriageLaw prevention rightsDuties remedies : Bool) : Bool :=
  familyVirtues && marriageLaw && prevention && rightsDuties && remedies

theorem remediesNoticeRequired (virtues law prevention rights : Bool) :
    marriageGuidanceReady virtues law prevention rights false = false := by
  cases virtues <;> cases law <;> cases prevention <;> cases rights <;> rfl

example : marriageGuidanceReady true true true true true = true := rfl
example : marriageGuidanceReady true true false true true = false := rfl
```

</details>

> 第二十五条　申请人身安全保护令应当以书面方式提出；书面申请确有困难的，可以口头申请，由人民法院记入笔录。
> 人民法院受理人身安全保护令案件不收取诉讼费用，申请人也不需要提供担保。

[第 25 条 · 两款，申请形式及费用与担保 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款，申请形式及费用与担保。一般以书面提出，书面申请确有困难的可以口头提出，由法院记入笔录。法院受理时不收取诉讼费用，申请人无需提供担保。 -/
def protectionApplicationRequirements
    (written writingDifficult oralRecorded litigationFee securityRequired : Bool) : Bool :=
  (written || (writingDifficult && oralRecorded)) &&
    !litigationFee && !securityRequired

theorem oralApplicationNeedsRecord (difficult fee security : Bool) :
    protectionApplicationRequirements false difficult false fee security = false := by
  cases difficult <;> cases fee <;> cases security <;> rfl

example : protectionApplicationRequirements false true true false false = true := rfl
example : protectionApplicationRequirements true false false false true = false := rfl
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216)

索引公布日 2018-10-09，施行日 2018-10-09。

> 第四十七条　县级以上人民政府应当建立健全反恐怖主义、反极端主义工作经费保障机制，将反恐怖主义、反极端主义工作经费列入同级财政预算。
> 自治区人民政府对反恐怖主义、反极端主义重点地区给予经费支持，对应对处置大规模恐怖事件给予经费保障。

[第 47 条 · 第一款所列县级以上人民政府的同级财政保障 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列县级以上人民政府的同级财政保障。建立健全工作经费保障机制，并将工作经费列入同级财政预算 -/
def article47FundingMeasures (fundingMechanism includedInSameLevelBudget : Bool) : Bool :=
  fundingMechanism && includedInSameLevelBudget

theorem article47_budgetStillRequired (includedInSameLevelBudget : Bool) :
    article47FundingMeasures true includedInSameLevelBudget = includedInSameLevelBudget := by
  rfl

example : article47FundingMeasures true true = true := by decide
example : article47FundingMeasures true false = false := by decide
```

</details>

> 第五十条　各级人民政府对因恐怖主义、极端主义犯罪造成伤亡或者生活困难的人员，应当通过多种渠道给予救助。

[第 50 条 · 各级人民政府通过多种渠道给予救助的事由 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府通过多种渠道给予救助的事由。犯罪造成伤亡或者生活困难，满足任一项即属于本条救助事由 -/
def article50ReliefApplies (crimeCausedCasualties crimeCausedHardship : Bool) : Bool :=
  crimeCausedCasualties || crimeCausedHardship

theorem article50_hardshipSuffices (crimeCausedCasualties : Bool) :
    article50ReliefApplies crimeCausedCasualties true = true := by
  simp [article50ReliefApplies]

example : article50ReliefApplies false true = true := by decide
example : article50ReliefApplies false false = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7)

索引公布日 2025-07-30，施行日 2025-09-01。

> 第五十条　常务委员会会议审议议案和报告时，出席会议的常务委员会组成人员和列席会议的专门委员会组成人员、本级人民代表大会代表，可以向本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院提出询问。询问可以口头提出，也可以书面提出。
> 本级人民政府及其有关部门、监察委员会、人民法院或者人民检察院负责人，应当当场答复询问。当场不能答复的，应当说明原因，可以在会议结束后十日内书面答复。

[第 50 条 · 会议询问答复 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议询问答复。核对当场答复和会后书面答复两条路径。采用后一路径时，须有当场不能答复的情形、已说明原因且在会议结束后十日内书面答复。仅核对这两种做法，不把书面答复当作无条件的义务。 -/
def AnswerProcedure (answeredImmediately cannotAnswerImmediately reasonGiven written : Bool)
    (daysAfterMeeting : Nat) : Prop :=
  answeredImmediately = true ∨
    (cannotAnswerImmediately = true ∧ reasonGiven = true ∧ written = true ∧ daysAfterMeeting ≤ 10)

theorem later_answer_requires_reason (cannotAnswerImmediately reasonGiven written : Bool)
    (daysAfterMeeting : Nat)
    (h : AnswerProcedure false cannotAnswerImmediately reasonGiven written daysAfterMeeting) :
    reasonGiven = true := by
  rcases h with impossible | later
  · cases impossible
  · exact later.2.1

example : AnswerProcedure false true true true 10 := by unfold AnswerProcedure; decide
example : ¬ AnswerProcedure false true true true 11 := by unfold AnswerProcedure; decide
```

</details>

> 第五十七条　提出质询案的常务委员会组成人员过半数对受质询机关的答复不满意的，可以提出要求，经主任会议决定，由受质询的机关再作答复。

[第 57 条 · 质询再答复 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询再答复。提出质询案的成员过半数对答复不满意，可以提出再答复要求。机关再答复须经过主任会议决定。 -/
def ReplyAgainProcedure (proposers dissatisfied : Nat) (requested approved : Bool) : Prop :=
  dissatisfied ≤ proposers ∧ proposers < 2 * dissatisfied ∧
    requested = true ∧ approved = true

theorem exact_half_insufficient (proposers dissatisfied : Nat) (requested approved : Bool)
    (h : proposers = 2 * dissatisfied) :
    ¬ ReplyAgainProcedure proposers dissatisfied requested approved := by
  intro valid
  have majority := valid.2.1
  omega

example : ReplyAgainProcedure 6 4 true true := by unfold ReplyAgainProcedure; decide
example : ¬ ReplyAgainProcedure 6 3 true true := by unfold ReplyAgainProcedure; decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国国家安全法》办法](https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639)

索引公布日 2022-06-01，施行日 2022-07-01。

> 第六条　自治区将国家安全教育纳入国民教育体系和公务员教育培训体系，组织开展多种形式的国家安全培训。
> 国家机关、人民团体、企事业单位和其他社会组织应当对本单位人员进行国家安全教育，组织开展全民国家安全教育日活动，提高维护国家安全的意识和能力。
> 广播电视、电影、报刊、互联网等媒体应当开展国家安全宣传教育，增强全民国家安全意识。

[第 6 条 · 第一款教育培训 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国国家安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款教育培训。自治区将有关教育纳入国民教育体系和公务员教育培训体系，并组织多种形式培训。 -/
def article6Education (nationalEducation civilServiceEducation variedTraining : Prop) : Prop :=
  nationalEducation ∧ civilServiceEducation ∧ variedTraining

theorem article6_both_education_systems
    (h : article6Education nationalEducation civilServiceEducation variedTraining) :
    nationalEducation ∧ civilServiceEducation :=
  ⟨h.1, h.2.1⟩

example : article6Education True True True := by unfold article6Education; decide
example : ¬ article6Education True False True := by unfold article6Education; decide
```

</details>

> 第十条　县级以上人民政府应当对在维护国家安全工作中作出突出贡献的个人和组织按照国家和自治区有关规定给予表彰和奖励。

[第 10 条 · 突出贡献的表彰和奖励 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国国家安全法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出贡献的表彰和奖励。县级以上人民政府按照国家和自治区有关规定，对作出突出贡献的个人和组织给予表彰和奖励。 -/
def article10Recognition (countyOrAbove outstanding recognized rewarded : Prop) : Prop :=
  countyOrAbove ∧ outstanding → recognized ∧ rewarded

theorem article10_award_required (hg : countyOrAbove) (hc : outstanding)
    (hn : ¬ rewarded) : ¬ article10Recognition countyOrAbove outstanding recognized rewarded :=
  fun h => hn (h ⟨hg, hc⟩).2

example : article10Recognition True True True True := by unfold article10Recognition; decide
example : ¬ article10Recognition True True True False := by unfold article10Recognition; decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国土地管理法》办法](https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee)

索引公布日 2022-08-05，施行日 2022-11-01。

> 第二十六条　设区的市、县（市）人民政府应当依法拟定征地补偿安置方案并公告。
> 超过半数以上被征地的农村集体经济组织成员认为拟定的征地补偿安置方案不符合法律法规规定的，发布公告的人民政府应当组织听证；其他与土地征收有利害关系的组织或者个人申请听证且符合相关规定的，发布公告的人民政府可以组织听证。
> 设区的市、县（市）人民政府应当根据法律法规规定和听证会情况修改征地补偿安置方案并重新公告，公告时间不少于十个工作日。

[第 26 条 · 征地补偿安置方案听证及重新公告 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国土地管理法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征地补偿安置方案听证及重新公告。原文使用“超过半数以上”，这里按“超过半数”取严格过半。此为解释假设，不处理其他利害关系人申请听证的分支。另核修改后重新公告不少于十个工作日。 -/
def requiredCompensationHearing (objectingMembers totalMembers : Nat) : Prop :=
  totalMembers < 2 * objectingMembers

def compensationReannouncementMeetsMinimum (workingDays : Nat) : Prop :=
  10 ≤ workingDays

theorem exactly_half_does_not_trigger_required_hearing (objectingMembers : Nat) :
    ¬ requiredCompensationHearing objectingMembers (2 * objectingMembers) :=
  Nat.lt_irrefl _

example : requiredCompensationHearing 6 10 := by
  unfold requiredCompensationHearing
  decide

example : ¬ requiredCompensationHearing 5 10 := by
  unfold requiredCompensationHearing
  decide

example : compensationReannouncementMeetsMinimum 10 := by
  unfold compensationReannouncementMeetsMinimum
  decide

example : ¬ compensationReannouncementMeetsMinimum 9 := by
  unfold compensationReannouncementMeetsMinimum
  decide
```

</details>

> 第四十条　农村村民申请宅基地的，应当以户为单位向农村集体经济组织提出申请；没有设立农村集体经济组织的，应当向所在的村民小组或者村民委员会提出申请。宅基地申请依法经农村村民集体讨论通过的，应当在本集体范围内进行公示，公示时间不少于十日。公示结束无异议的，报乡（镇）人民政府审核批准。

[第 40 条 · 农村宅基地申请公示及报批 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国土地管理法》办法.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村宅基地申请公示及报批。集体依法讨论通过后公示不少于十日，公示结束无异议方进入乡镇政府审核批准程序 -/
def canSubmitHomesteadForApproval
    (collectiveAgreed noticeEnded objectionsRaised : Bool) (noticeDays : Nat) : Prop :=
  collectiveAgreed = true ∧ noticeEnded = true ∧ objectionsRaised = false ∧ 10 ≤ noticeDays

theorem nine_days_preclude_homestead_submission
    (collectiveAgreed noticeEnded objectionsRaised : Bool) :
    ¬ canSubmitHomesteadForApproval collectiveAgreed noticeEnded objectionsRaised 9 := by
  intro accepted
  have enoughDays : 10 ≤ 9 := accepted.2.2.2
  omega

example : canSubmitHomesteadForApproval true true false 10 := by
  unfold canSubmitHomesteadForApproval
  decide

example : ¬ canSubmitHomesteadForApproval true true true 10 := by
  unfold canSubmitHomesteadForApproval
  decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5)

国家库快照版本 4028abcc6127779301612887859d3ee5。

> 第五条　各级人民政府应当将城乡规划的编制和管理经费纳入本级财政预算，贫困地区城乡规划编制经费由自治区财政给予适当补贴。

[第 5 条 · 城乡规划经费的财政保障 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡规划经费的财政保障。各级人民政府须将编制和管理经费纳入本级财政预算，贫困地区的编制经费另有自治区财政补贴。 -/
def planningFundingCompliant
    (preparationBudgeted administrationBudgeted isPoorArea regionalSubsidy : Bool) : Bool :=
  preparationBudgeted && administrationBudgeted && (!isPoorArea || regionalSubsidy)

theorem subsidyDoesNotReplaceLocalBudget (administrationBudgeted : Bool) :
    planningFundingCompliant false administrationBudgeted true true = false := by
  rfl

example : planningFundingCompliant true true true true = true := rfl
example : planningFundingCompliant true true false false = true := rfl
example : planningFundingCompliant true true true false = false := rfl
```

</details>

> 第四十条　城市、县人民政府城乡规划行政主管部门可以委托符合下列条件的乡、镇人民政府核发乡村建设规划许可证：
> （一）乡规划、村庄规划已经依法批准；
> （二）设有乡镇建设管理机构或者专职乡镇建设管理人员。

[第 40 条 · 委托乡镇人民政府核发乡村建设规划许可证的条件 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托乡镇人民政府核发乡村建设规划许可证的条件。乡规划、村庄规划已经依法批准，并设有乡镇建设管理机构或专职乡镇建设管理人员，方具备本条列明的委托条件。 -/
def eligibleForTownshipDelegation
    (plansLawfullyApproved hasManagementOffice hasFullTimeStaff : Bool) : Bool :=
  plansLawfullyApproved && (hasManagementOffice || hasFullTimeStaff)

theorem staffSatisfiesOrganizationCondition (hasManagementOffice : Bool) :
    eligibleForTownshipDelegation true hasManagementOffice true = true := by
  cases hasManagementOffice <;> rfl

example : eligibleForTownshipDelegation true true false = true := rfl
example : eligibleForTownshipDelegation true false false = false := rfl
example : eligibleForTownshipDelegation false true true = false := rfl
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59)

索引公布日 2020-09-19，施行日 2020-09-19。

> 第十八条　居民会议必须由全体18周岁以上的居民或者户的代表或者居民小组选举的代表过半数出席，才能举行。会议的决定，由出席人的过半数通过。

[第 18 条 · 居民会议出席和表决 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民会议出席和表决。按所采用的人员类别计算出席人数，按出席人数计算赞成人数 -/
def decisionAdopted (eligible attending inFavor : Nat) : Prop :=
  attending ≤ eligible ∧ inFavor ≤ attending ∧
    eligible < 2 * attending ∧ attending < 2 * inFavor

theorem adoption_requires_quorum {eligible attending inFavor : Nat}
    (h : decisionAdopted eligible attending inFavor) :
    eligible < 2 * attending := h.2.2.1

example : decisionAdopted 10 6 4 := by
  unfold decisionAdopted
  decide

example : ¬ decisionAdopted 10 6 3 := by
  unfold decisionAdopted
  decide
```

</details>

> 第二十二条　居民委员会办理本居住地区公益事业所需的费用，经居民会议讨论决定，可以根据自愿的原则向居民筹集，也可以向本居住地区的受益单位筹集，但必须经受益单位同意。其收支账目应当及时公布，接受居民和受益单位的监督。

[第 22 条 · 本居住地区公益事业筹资 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本居住地区公益事业筹资。居民会议讨论决定后，居民出资须自愿，受益单位出资须征得其同意 -/
inductive ContributionSource where
  | resident
  | beneficiaryUnit

def collectionAllowed (source : ContributionSource) (meetingDecided consent : Bool) : Prop :=
  meetingDecided = true ∧
    match source with
    | .resident => consent = true
    | .beneficiaryUnit => consent = true

theorem beneficiary_collection_requires_consent {meetingDecided consent : Bool}
    (h : collectionAllowed .beneficiaryUnit meetingDecided consent) :
    consent = true := h.2

example : collectionAllowed .resident true true := by
  unfold collectionAllowed
  decide

example : ¬ collectionAllowed .beneficiaryUnit true false := by
  unfold collectionAllowed
  decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国就业促进法》办法](https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983)

索引公布日 2024-06-03，施行日 2024-10-01。

> 第十八条　县级以上人民政府应当结合本地主导产业和特色产业的发展，建设创业孵化基地、创业园区，为创业人员提供创业条件。对初次创业人员进入创业孵化基地、创业园区从事生产、经营活动的，在场地租赁、管理费用等方面给予减免收费的政策扶持。

[第 18 条 · 初次创业人员减免收费 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国就业促进法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初次创业人员减免收费。初次创业人员进入创业孵化基地或创业园区从事生产、经营活动的，给予场地租赁、管理费用等方面的减免收费政策扶持。 -/
def eligibleForFeeRelief
    (firstTime incuBase startupPark production business : Bool) : Bool :=
  firstTime && (incuBase || startupPark) && (production || business)

theorem firstTimeBusinessInIncubatorQualifies :
    eligibleForFeeRelief true true false false true = true := rfl

example : eligibleForFeeRelief true false true true false = true := rfl
example : eligibleForFeeRelief false false true true false = false := rfl
example : eligibleForFeeRelief true true false false false = false := rfl
```

</details>

> 第五十二条　法定劳动年龄内的城镇居民家庭成员均处于失业状态的，可以向住所地乡镇（街道）、村（社区）申请就业援助；经确认属实的，住所地乡镇（街道）、村（社区）应当在三个工作日内为该家庭中至少一人提供适合的就业岗位。

[第 52 条 · 城镇零就业家庭援助 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国就业促进法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇零就业家庭援助。法定劳动年龄内成员均失业的城镇居民家庭可在住所地申请；经确认属实后，应在三个工作日内向该家庭至少一人提供适合的岗位。 -/
def mayApplyForHouseholdAid (urbanHousehold allWorkingAgeMembersUnemployed : Bool) : Bool :=
  urbanHousehold && allWorkingAgeMembersUnemployed

def confirmedAidProvidedInTime (confirmed : Bool) (workdays suitableOfferRecipients : Nat) : Bool :=
  confirmed && decide (workdays ≤ 3) && decide (1 ≤ suitableOfferRecipients)

theorem thirdWorkdayAndOneRecipientSuffice :
    confirmedAidProvidedInTime true 3 1 = true := rfl

example : confirmedAidProvidedInTime true 4 1 = false := rfl
example : confirmedAidProvidedInTime true 3 0 = false := rfl
example : mayApplyForHouseholdAid true true = true := rfl
example : mayApplyForHouseholdAid true false = false := rfl
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a)

国家库快照版本 2c90e5b96c128b4c016d712751092d4a。

> 第十六条　工会主席、副主席应当依法履行职责，自觉接受职工群众的监督。三分之一以上会员认为主席、副主席不履行职责的，有权向会员（代表）大会提出罢免案，经会员（代表）大会表决通过并报上一级工会批准，依法予以罢免。
> 工会主席、副主席离任，应当按规定对其进行经济责任审计。

[第 16 条 · 工会主席、副主席不履行职责时的会员提案和罢免程序 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会主席、副主席不履行职责时的会员提案和罢免程序。达到会员总数三分之一的会员认为主席或副主席不履行职责时，有权提案，罢免还须经会员或会员代表大会表决通过，并报上一级工会批准。 -/
def memberRecallProcedure
    (members allegingNonperformance : Nat) (assemblyPassed upperUnionApproved : Bool) : Bool :=
  decide (members ≤ 3 * allegingNonperformance) && assemblyPassed && upperUnionApproved

theorem belowOneThirdFailsRecallProcedure
    {members allegingNonperformance : Nat} (assemblyPassed upperUnionApproved : Bool)
    (below : 3 * allegingNonperformance < members) :
    memberRecallProcedure members allegingNonperformance assemblyPassed upperUnionApproved = false := by
  simp [memberRecallProcedure, Nat.not_le_of_lt below]

example : memberRecallProcedure 12 4 true true = true := by decide
example : memberRecallProcedure 12 3 true true = false := by decide
example : memberRecallProcedure 12 4 true false = false := by decide
```

</details>

> 第二十九条　企业、事业单位以及其他组织无正当理由拖延、少缴或者拒不拨缴工会经费的，基层工会、上级工会应当催缴；经催缴仍不缴纳的，可以向人民法院申请支付令或者依法提起诉讼。

[第 29 条 · 用人组织无正当理由拖延、少缴或拒不拨缴工会经费后的司法救济 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国工会法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人组织无正当理由拖延、少缴或拒不拨缴工会经费后的司法救济。发生无正当理由的拖延、少缴或拒不拨缴时应催缴，催缴后仍不缴纳时可申请支付令或依法起诉。 -/
def unionFundsCourtRemedy
    (delayed underpaid refused justCause paymentDemanded stillUnpaid : Bool) : Bool :=
  (delayed || underpaid || refused) && !justCause && paymentDemanded && stillUnpaid

theorem unionFundsCourtRemedyRequiresDemand
    (delayed underpaid refused justCause stillUnpaid : Bool) :
    unionFundsCourtRemedy delayed underpaid refused justCause false stillUnpaid = false := by
  simp [unionFundsCourtRemedy]

example : unionFundsCourtRemedy false true false false true true = true := by decide
example : unionFundsCourtRemedy false true false false false true = false := by decide
example : unionFundsCourtRemedy false true false true true true = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50)

国家库快照版本 2c90e5b96c128b4c016d71299d472d50。

> 第六条　归侨、侨眷的身份，由其户籍所在地的县级以上人民政府负责侨务工作的机构依法认定。
> 依法确认的侨眷身份不因华侨、归侨死亡而丧失。因与华侨、归侨以及华侨、归侨子女有婚姻关系或者与华侨、归侨有抚养关系而取得侨眷身份的，在婚姻关系或者抚养关系依法解除后，其侨眷身份自行丧失。
> 同华侨、归侨有５年以上抚养关系并在申请认定侨眷身份时仍保持抚养关系的，其侨眷身份经公证机构出具抚养公证后予以审核认定。

[第 6 条 · 以抚养关系为依据的侨眷身份申请 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以抚养关系为依据的侨眷身份申请。对抚养关系满五年、申请时仍保持关系以及取得抚养公证三项条件建模。 -/
def supportReviewConditions (years : Nat) (ongoing notarized : Bool) : Bool :=
  decide (5 ≤ years) && ongoing && notarized

theorem underFiveFailsSupportReview (years : Nat) (h : years < 5) :
    supportReviewConditions years true true = false := by
  simp [supportReviewConditions, Nat.not_le.mpr h]

example : supportReviewConditions 5 true true = true := by decide
example : supportReviewConditions 5 false true = false := by decide
```

</details>

> 第七条　申请认定归侨、侨眷身份应当提交下列材料：
> （一）本人的书面申请；
> （二）归侨应当提交由公安机关核发的华侨回国定居证明或者其他足以证明其归侨身份的有关材料，侨眷应当提交经我国驻外使、领馆认证的国外亲属的定居证明和国内有关方面出具的亲属关系证明；
> （三）其他按规定应当提交的材料。
> 负责侨务工作的机构应当自收到申请之日起10个工作日内，对符合条件的予以认定；对不符合条件的应当书面告知申请人。

[第 7 条 · 归侨和侨眷身份申请的材料 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 归侨和侨眷身份申请的材料。两类申请均须提交本人书面申请及按规定还应提交的材料。归侨可以提交公安机关核发的回国定居证明或其他足以证明身份的材料。侨眷须同时提交经认证的境外亲属定居证明与国内亲属关系证明。 -/
inductive IdentityEvidence where
  | returnee (settlementPermit otherSufficientEvidence : Bool)
  | relative (certifiedSettlement domesticKinshipProof : Bool)

def identityMaterialsComplete (written otherRequired : Bool) (evidence : IdentityEvidence) : Bool :=
  written && otherRequired &&
    (match evidence with
     | .returnee permit other => permit || other
     | .relative settlement kinship => settlement && kinship)

theorem relativeNeedsCertifiedSettlement (written otherRequired kinship : Bool) :
    identityMaterialsComplete written otherRequired (.relative false kinship) = false := by
  simp [identityMaterialsComplete]

example : identityMaterialsComplete true true (.returnee false true) = true := by decide
example : identityMaterialsComplete true true (.relative true false) = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国教师法》若干规定](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7)

国家库快照版本 2c90e5ba6a291d8f016d70d69de161c7。

> 第十五条　鼓励城镇教师到边远贫困地区、农牧区学校任教。任教期间，其在原单位的福利待遇不变，并按有关规定享受生活补贴和岗位津贴。
> 城镇中小学教师具有到边远贫困地区、农牧区学校任教１年以上经历的，在同等条件下优先评聘高一级教师专业技术职务。

[第 15 条 · 城镇中小学教师职务评聘优先 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国教师法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇中小学教师职务评聘优先。在同等条件下，城镇中小学教师具有在边远贫困地区或农牧区学校任教至少一年的经历，优先评聘高一级教师专业技术职务。 -/
def promotionPriority (urbanSchoolTeacher equalConditions : Bool) (eligibleMonths : Nat) : Prop :=
  urbanSchoolTeacher = true ∧ equalConditions = true ∧ 12 ≤ eligibleMonths

theorem priorityRequiresOneYear {teacher equal : Bool} {months : Nat}
    (h : promotionPriority teacher equal months) : 12 ≤ months :=
  h.2.2

example : promotionPriority true true 12 := by unfold promotionPriority; decide
example : ¬ promotionPriority true true 11 := by unfold promotionPriority; decide
example : ¬ promotionPriority true false 24 := by unfold promotionPriority; decide
```

</details>

> 第二十八条　教师认为学校及其他教育机构或者当地有关行政主管部门侵犯其合法权益的，或者对学校及其他教育机构作出的处理不服的，可以依照《教师法》的有关规定提出申诉，受理申诉的人民政府及其相关部门应当及时依法予以调查处理。

[第 28 条 · 教师申诉条件 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国教师法》若干规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师申诉条件。教师认为学校、其他教育机构或当地有关行政主管部门侵犯其合法权益，或者对学校或其他教育机构作出的处理不服，可以按照教师法规定提出申诉。 -/
def mayComplain (believesRightsInfringed disputesInstitutionDecision : Bool) : Prop :=
  believesRightsInfringed = true ∨ disputesInstitutionDecision = true

theorem eitherGroundAllowsComplaint {rights decision : Bool}
    (h : rights = true ∨ decision = true) : mayComplain rights decision :=
  h

example : mayComplain true false := by unfold mayComplain; decide
example : mayComplain false true := by unfold mayComplain; decide
example : ¬ mayComplain false false := by unfold mayComplain; decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国文物保护法》办法](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca)

施行日 2007-05-01。

> 第八条　国有博物馆、纪念馆、文物保护单位的门票等事业性收入，应当全额上缴财政，专门用于文物保护**，**任何单位或者个人不得侵占**、**挪用。

[第 8 条 · 门票等事业性收入 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国文物保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门票等事业性收入。国有博物馆、纪念馆、文物保护单位的门票等事业性收入须全额上缴财政并专用于文物保护，且不得侵占或挪用。 -/
def heritageRevenueUse (revenue remitted : Nat) (dedicated occupied diverted : Bool) : Bool :=
  decide (revenue = remitted) && dedicated && !occupied && !diverted

theorem partialRemittanceFails (revenue remitted : Nat) (dedicated occupied diverted : Bool)
    (shortfall : remitted < revenue) :
    heritageRevenueUse revenue remitted dedicated occupied diverted = false := by
  have unequal : revenue ≠ remitted := Nat.ne_of_gt shortfall
  simp [heritageRevenueUse, unequal]

example : heritageRevenueUse 40 40 true false false = true := by decide
example : heritageRevenueUse 40 39 true false false = false := by decide
```

</details>

> 第三十一条　博物馆应当向公众开放，并公告服务项目和开放时间。国有博物馆全年开放时间不得少于10个月；法定节假日和学校寒暑假期间，应当适当延长开放时间。
> 国有博物馆对未成年人集体参观和老年人、残疾人、现役军人等特殊社会群体参观实行免费制度。

[第 31 条 · 第一款国有博物馆全年开放时间 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国文物保护法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款国有博物馆全年开放时间。国有博物馆全年开放时间不得少于十个月。 -/
def stateMuseumAnnualOpening (months : Nat) : Bool :=
  decide (10 ≤ months)

theorem lessThanTenMonthsFails (months : Nat) (shortfall : months < 10) :
    stateMuseumAnnualOpening months = false := by
  simp [stateMuseumAnnualOpening, Nat.not_le_of_gt shortfall]

example : stateMuseumAnnualOpening 10 = true := by decide
example : stateMuseumAnnualOpening 9 = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1)

国家库快照版本 4028abcc61277793016128877f093ee1。

> 第八条　县（市、区）人民政府民政部门和乡（镇）人民政府负责组织实施村民委员会成员的培训工作，保障每届村民委员会成员在任期内至少参加一次培训，累计培训时间不少于7天。培训不得收费。

[第 8 条 · 每届村民委员会成员任期内的培训最低要求 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 每届村民委员会成员任期内的培训最低要求。以任期内参加次数及累计培训天数核对，同时核对培训免费。 -/
def TermTrainingMet (sessions days : Nat) (freeTraining : Bool) : Prop :=
  1 ≤ sessions ∧ 7 ≤ days ∧ freeTraining = true

theorem paidTrainingFails (sessions days : Nat) :
    ¬ TermTrainingMet sessions days false := by
  intro compliance
  cases compliance.2.2

example : TermTrainingMet 1 7 true := by unfold TermTrainingMet; decide
example : ¬ TermTrainingMet 2 6 true := by unfold TermTrainingMet; decide
example : ¬ TermTrainingMet 0 7 true := by unfold TermTrainingMet; decide
```

</details>

> 第十五条　村民代表会议由村民委员会召集，每个季度召开一次。有五分之一以上村民代表提议，应当召集村民代表会议。
> 召开村民代表会议，应当有三分之二以上的组成人员参加，村民代表会议作出决定，应当经参加会议人员过半数同意。村民代表会议作出的决定不得与村民会议的决定相抵触。

[第 15 条 · 村民代表会议作出决定的到会、表决及决议相容性 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民代表会议作出决定的到会、表决及决议相容性。到会达到全体组成人员的三分之二，到会人员过半数同意，且决定不得与村民会议决定相抵触。 -/
def RepresentativeDecisionMet (members attendees yesVotes : Nat) (conflicts : Bool) : Prop :=
  2 * members ≤ 3 * attendees ∧ attendees < 2 * yesVotes ∧ conflicts = false

theorem halfOfAttendeesInsufficient (members attendees yesVotes : Nat)
    (conflicts : Bool) (exactHalf : 2 * yesVotes = attendees) :
    ¬ RepresentativeDecisionMet members attendees yesVotes conflicts := by
  intro compliance
  have majority := compliance.2.1
  rw [exactHalf] at majority
  exact Nat.lt_irrefl _ majority

example : RepresentativeDecisionMet 30 20 11 false := by unfold RepresentativeDecisionMet; decide
example : ¬ RepresentativeDecisionMet 30 20 10 false := by unfold RepresentativeDecisionMet; decide
example : ¬ RepresentativeDecisionMet 30 19 11 false := by unfold RepresentativeDecisionMet; decide
example : ¬ RepresentativeDecisionMet 30 20 11 true := by unfold RepresentativeDecisionMet; decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国档案法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3)

索引公布日 2024-12-02，施行日 2025-03-01。

> 第四条　各级人民政府应当加强档案工作，把档案事业纳入本地区国民经济和社会发展规划，将档案事业发展经费列入财政预算，健全相关工作体系，完善考核评价机制，协调解决档案工作中的重大问题，推动档案信息化建设。

[第 4 条 · 人民政府的规划与预算义务 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国档案法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民政府的规划与预算义务。各级人民政府应将档案事业纳入本地区国民经济和社会发展规划，并将档案事业发展经费列入财政预算。 -/
def archivePlanningAndBudget (includedInDevelopmentPlan includedInFiscalBudget : Bool) : Bool :=
  includedInDevelopmentPlan && includedInFiscalBudget

theorem archivePlanningRequiresBudget :
    archivePlanningAndBudget true false = false := rfl

example : archivePlanningAndBudget true true = true := by decide
example : archivePlanningAndBudget false true = false := by decide
```

</details>

> 第二十一条　机关、团体、企业事业单位和其他组织，应当依法向有关档案馆移交档案。电子档案自形成之日起五年内向有关档案馆移交。

[第 21 条 · 电子档案移交期限及接收方 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国档案法》办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子档案移交期限及接收方。电子档案自形成之日起五年内向有关档案馆移交。比较实际移交日期与五年期限届满日期。 -/
def electronicArchiveTransfer (relevantArchive : Bool) (transferDate deadline : Nat) : Prop :=
  relevantArchive = true ∧ transferDate ≤ deadline

theorem lateElectronicTransferFails (relevantArchive : Bool) (transferDate deadline : Nat)
    (late : deadline < transferDate) :
    ¬ electronicArchiveTransfer relevantArchive transferDate deadline := by
  intro transfer
  exact (Nat.not_le_of_gt late) transfer.2

example : electronicArchiveTransfer true 100 100 := by
  unfold electronicArchiveTransfer
  decide

example : ¬ electronicArchiveTransfer false 99 100 := by
  unfold electronicArchiveTransfer
  decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国水土保持法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2)

施行日 2013-10-01。

> 第十九条　生产建设单位应当按照下列规定向水行政主管部门报批生产建设项目水土保持方案：
> （一）实行审批制的项目，在报送可行性研究报告前报批；
> （二）实行核准制的项目，在提交核准项目申请报告前报批；
> （三）实行备案制的项目，在办理备案手续后至项目开工前报批；
> （四）不需办理立项手续的项目，在项目开工前报批。

[第 19 条 · 不同立项制度下水土保持方案报批时点 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国水土保持法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不同立项制度下水土保持方案报批时点。审批制在报送可研报告前，核准制在提交核准申请报告前，备案制在办完备案后且开工前，无需立项的在开工前报批。 -/
inductive ProjectProcedure where
  | approval | authorization | filing | noInitiation

def submissionTimed (procedure : ProjectProcedure)
    (beforeFeasibility beforeApplication afterFiling beforeStart : Bool) : Bool :=
  match procedure with
  | .approval => beforeFeasibility
  | .authorization => beforeApplication
  | .filing => afterFiling && beforeStart
  | .noInitiation => beforeStart

theorem filingRequiresBothEvents (f a completed early : Bool) :
    submissionTimed .filing f a completed early = true ↔ completed = true ∧ early = true := by
  cases completed <;> cases early <;> simp [submissionTimed]

example : submissionTimed .filing false false true true = true := by decide
example : submissionTimed .filing true true false true = false := by decide
example : submissionTimed .filing true true true false = false := by decide
example : submissionTimed .approval true false false false = true := by decide
```

</details>

> 第二十条　依法应当编制水土保持方案的生产建设项目，占地面积在五万平方米以上或者挖、填土石方总量在五万立方米以上的，应当编制水土保持方案报告书；占地面积不满五万平方米且挖、填土石方总量不满五万立方米的，应当编制水土保持方案报告表。

[第 20 条 · 依法应编制水土保持方案的项目所用报告类型 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国水土保持法》办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法应编制水土保持方案的项目所用报告类型。占地面积或挖填土石方总量任一达到五万即编报告书，两个指标均低于五万时编报告表。 -/
inductive ConservationReport where
  | full | form
  deriving DecidableEq

def conservationReport (areaM2 volumeM3 : Nat) : ConservationReport :=
  if 50000 ≤ areaM2 ∨ 50000 ≤ volumeM3 then .full else .form

theorem reportFormExactlyBelowBothThresholds (areaM2 volumeM3 : Nat) :
    conservationReport areaM2 volumeM3 = .form ↔ areaM2 < 50000 ∧ volumeM3 < 50000 := by
  unfold conservationReport
  split
  next large =>
    constructor
    · intro h
      cases h
    · intro h
      omega
  next small =>
    constructor
    · intro _
      omega
    · intro _
      rfl

example : conservationReport 49999 49999 = .form := by decide
example : conservationReport 50000 0 = .full := by decide
example : conservationReport 0 50000 = .full := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国水法》办法](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7)

索引公布日 2023-10-04，施行日 2023-10-04。

> 第十四条　引水、开采地下水、截（蓄）水、排水以及建设其他水资源开发利用项目，应当兼顾上下游、左右岸和有关各方的利益。
> 在不同行政区域之间的边界河流、跨界河流上建设水资源开发利用项目，未经有关各方协商一致，并报经其共同的上一级人民政府水行政主管部门或者有关流域管理机构批准，任何一方不得单方面建设水资源开发利用项目。

[第 14 条 · 在行政区域间边界河流或跨界河流上单方面建设水资源开发利用项目 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国水法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在行政区域间边界河流或跨界河流上单方面建设水资源开发利用项目。须有关各方协商一致，并获得共同上一级政府水行政主管部门或有关流域管理机构批准 -/
def CrossBoundaryPrerequisites (consensus commonSuperiorApproval basinApproval : Bool) : Bool :=
  consensus && (commonSuperiorApproval || basinApproval)

theorem crossBoundaryProjectRequiresConsensus (commonSuperiorApproval basinApproval : Bool) :
    CrossBoundaryPrerequisites false commonSuperiorApproval basinApproval = false := by
  rfl

example : CrossBoundaryPrerequisites true false true = true := by decide
example : CrossBoundaryPrerequisites true true false = true := by decide
example : CrossBoundaryPrerequisites true false false = false := by decide
```

</details>

> 第三十一条　用水单位和个人应当安装符合规定的计量设施，并保证计量设施正常运行。无计量设施或者设施运行不正常的，可按用水设施的最大设计能力计算用水量。

[第 31 条 · 按用水设施最大设计能力计算用水量的条件 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国水法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按用水设施最大设计能力计算用水量的条件。没有计量设施或者计量设施运行不正常时，可按最大设计能力计算用水量 -/
def MayUseDesignCapacity (installed operatingNormally : Bool) : Bool :=
  !installed || !operatingNormally

theorem installedButMalfunctioningAllowsDesignCapacity :
    MayUseDesignCapacity true false = true := by decide

example : MayUseDesignCapacity false false = true := by decide
example : MayUseDesignCapacity true true = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国测绘法》办法](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb)

索引公布日 2021-07-28，施行日 2021-10-01。

> 第八条　县级以上人民政府发展和改革主管部门会同本级人民政府自然资源主管部门，根据本行政区域的基础测绘规划，编制本行政区域的基础测绘年度计划，并分别报上一级主管部门备案。

[第 8 条 · 基础测绘年度计划的部门协作和备案 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国测绘法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基础测绘年度计划的部门协作和备案。县级以上发展改革主管部门会同同级自然资源主管部门依据本地规划编制年度计划，并分别向各自上一级主管部门备案。 -/
def annualPlanProcedure (usesLocalPlan jointDrafting developmentFiling resourcesFiling : Bool) :
    Bool :=
  usesLocalPlan && jointDrafting && developmentFiling && resourcesFiling

theorem missingResourcesFilingLeavesPlanProcedureIncomplete
    (usesLocalPlan jointDrafting developmentFiling resourcesFiling : Bool)
    (h : resourcesFiling = false) :
    annualPlanProcedure usesLocalPlan jointDrafting developmentFiling resourcesFiling =
      false := by
  simp [annualPlanProcedure, h]

example : annualPlanProcedure true true true true = true := by decide
example : annualPlanProcedure true true true false = false := by decide
```

</details>

> 第二十七条　地图的编制、出版、展示、登载、更新和互联网地图服务等活动应当遵守国家和自治区有关地图管理的规定。
> 除全国性中小学教学地图外，在自治区行政区域内使用的其他中小学教学地图（含教材、教学资料、教学用品中的地图），应当由自治区中小学教学地图审定机构会同自治区人民政府自然资源主管部门组织审定。

[第 27 条 · 第二款规定的中小学教学地图审定 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国测绘法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规定的中小学教学地图审定。适用于在自治区内使用的中小学教学地图，但全国性中小学教学地图除外。 -/
def regionalTeachingMapReviewRequired (usedInRegion schoolTeachingMap nationwide : Bool) :
    Bool :=
  usedInRegion && schoolTeachingMap && !nationwide

theorem nationalTeachingMapsExcludedFromRegionalReview
    (usedInRegion schoolTeachingMap nationwide : Bool) (h : nationwide = true) :
    regionalTeachingMapReviewRequired usedInRegion schoolTeachingMap nationwide =
      false := by
  simp [regionalTeachingMapReviewRequired, h]

example : regionalTeachingMapReviewRequired true true false = true := by decide
example : regionalTeachingMapReviewRequired true true true = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国渔业法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e)

索引公布日 2018-09-21，施行日 2018-09-21。

> 第七条　水产养殖用水、用电应当列入计划。人工池塘养殖用水按粮食作物用水价格核定交纳水费，用电按农业电价交纳电费。

[第 7 条 · 人工池塘养殖收费 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国渔业法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人工池塘养殖收费。水费按粮食作物用水价格核定，电费按农业电价交纳。 -/
def pondRatesComply (grainWaterRate agriculturalPowerRate : Bool) : Prop :=
  grainWaterRate = true ∧ agriculturalPowerRate = true

theorem electricityRateAloneInsufficient : ¬ pondRatesComply false true := by
  unfold pondRatesComply; decide

example : pondRatesComply true true := by unfold pondRatesComply; decide
example : ¬ pondRatesComply true false := by unfold pondRatesComply; decide
```

</details>

> 第十三条　自治区渔业行政主管部门应当根据捕捞量低于渔业资源增长量的原则，对渔业捕捞水域进行渔业资源的调查与评估，提出年度捕捞限额总量，报自治区人民政府批准后，下达捕捞限额。

[第 13 条 · 年度捕捞限额下达程序 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国渔业法》办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度捕捞限额下达程序。限额以捕捞量低于资源增长量为原则，经过调查评估和自治区政府批准后下达。 -/
def annualQuotaProcedureMet
    (catchAmount resourceGrowth : Nat) (assessed governmentApproved : Bool) : Prop :=
  catchAmount < resourceGrowth ∧ assessed = true ∧ governmentApproved = true

theorem equalCatchAndGrowthFailLimitPrinciple :
    ¬ annualQuotaProcedureMet 10 10 true true := by
  unfold annualQuotaProcedureMet; decide

example : annualQuotaProcedureMet 9 10 true true := by unfold annualQuotaProcedureMet; decide
example : ¬ annualQuotaProcedureMet 9 10 true false := by unfold annualQuotaProcedureMet; decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国煤炭法》办法](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331)

施行日 2016-05-01。

> 第八条　自治区人民政府煤炭行业管理部门根据全国矿产资源规划规定的煤炭资源，组织编制自治区煤炭生产开发规划，经自治区人民政府批准后实施，并报国务院煤炭管理部门备案。
> 煤炭生产开发规划一经批准不得擅自修改；确需修改的，应当按照原编制审批程序办理。

[第 8 条 · 自治区煤炭生产开发规划审批、备案及修改 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国煤炭法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区煤炭生产开发规划审批、备案及修改。自治区煤炭生产开发规划经自治区政府批准后实施，并报国务院煤炭管理部门备案。确需修改已批准规划的，按原编制审批程序办理。 -/
def coalPlanImplementation (regionalApproval filedWithNationalDepartment : Bool) : Bool :=
  regionalApproval && filedWithNationalDepartment

def coalPlanRevision (revisionNecessary originalProcessFollowed : Bool) : Bool :=
  revisionNecessary && originalProcessFollowed

theorem approvedPlanRevisionFollowsOriginalProcess {necessary originalProcess : Bool}
    (h : coalPlanRevision necessary originalProcess = true) : originalProcess = true := by
  cases originalProcess <;> simp_all [coalPlanRevision]

example : coalPlanImplementation true true = true := by decide
example : coalPlanImplementation true false = false := by decide
example : coalPlanRevision true true = true := by decide
example : coalPlanRevision true false = false := by decide
```

</details>

> 第二十五条　煤炭经营企业在工商行政管理机关办理登记注册后，应于三十个工作日内向所在地的同级人民政府煤炭行业管理部门进行告知性备案。在国家工商行政管理总局登记注册的企业，向自治区人民政府煤炭行业管理部门进行告知性备案。

[第 25 条 · 煤炭经营企业告知性备案机关和期限 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国煤炭法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 煤炭经营企业告知性备案机关和期限。登记后三十个工作日内向所在地同级煤炭行业管理部门备案。在国家工商行政管理总局登记的，向自治区煤炭行业管理部门备案。 -/
inductive CoalFilingAuthority where
  | localCounterpart
  | autonomousRegion
  deriving DecidableEq

def coalFiling (registeredNationally : Bool) (recipient : CoalFilingAuthority)
    (workdays : Nat) : Bool :=
  decide (workdays ≤ 30) &&
    decide (recipient = if registeredNationally then .autonomousRegion else .localCounterpart)

theorem nationalRegistrationRequiresRegionalFiling {recipient : CoalFilingAuthority} {days : Nat}
    (h : coalFiling true recipient days = true) : recipient = .autonomousRegion := by
  cases recipient <;> simp_all [coalFiling]

example : coalFiling true .autonomousRegion 30 = true := by decide
example : coalFiling true .localCounterpart 3 = false := by decide
example : coalFiling false .localCounterpart 31 = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国献血法》若干规定](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25)

施行日 2000-12-01。

> 第六条　无偿献血的公民，凭国务院卫生行政部门制作的无偿献血证书用血，享有下列用血权利：
> （一）献血者自献血之日起５年内不限量免费用血；５年后按献血量等量免费用血；献血累计达800毫升以上的，终身免费用血；
> （二）献血者的配偶和直系亲属按其献血量等量免费用血。

[第 6 条 · 配偶和直系亲属的免费额度 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国献血法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配偶和直系亲属的免费额度。在凭证条件满足时，单独表示配偶和直系亲属按献血量等量享有的免费额度。 -/
def withinRelativeAllowance (eligibleRelative certificate : Bool)
    (requested donated : Nat) : Prop :=
  eligibleRelative = true ∧ certificate = true ∧ requested ≤ donated

theorem relativeAllowanceBound (eligibleRelative certificate : Bool) (requested donated : Nat) :
    withinRelativeAllowance eligibleRelative certificate requested donated → requested ≤ donated :=
  fun conditions => conditions.2.2

example : withinRelativeAllowance true true 200 200 := by
  unfold withinRelativeAllowance
  decide

example : ¬ withinRelativeAllowance true true 201 200 := by
  unfold withinRelativeAllowance
  decide
```

</details>

> 第九条　用血互助金由献血管理机构管理，财政专户储存。
> 用血互助金除本规定第八条规定用途之外，只可用于无偿献血工作，不得挪作他用。

[第 9 条 · 互助金管理、存储和用途 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国献血法》若干规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互助金管理、存储和用途。以三个布尔输入分别校验管理机关、财政专户和用途。用途限于第八条所定用途或无偿献血工作。 -/
def fundConditions (managed treasury articleEight unpaidDonationWork : Bool) : Bool :=
  managed && treasury && (articleEight || unpaidDonationWork)

theorem treasuryAccountRequired (managed articleEight unpaidDonationWork : Bool) :
    fundConditions managed false articleEight unpaidDonationWork = false := by
  cases managed <;> rfl

example : fundConditions true true false true = true := rfl
example : fundConditions true true false false = false := rfl
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国种子法》办法](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b)

索引公布日 2026-03-25，施行日 2026-05-01。

> 第十七条　列入国家公布的非主要农作物登记目录的品种，推广前应当按照国家有关规定进行登记。未经登记的，不得发布广告、推广，不得以登记品种的名义销售。

[第 17 条 · 登记目录品种的市场行为 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国种子法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记目录品种的市场行为。列入非主要农作物登记目录且未经登记，限制发布广告、推广以及以登记品种名义销售。 -/
inductive Article17Activity where
  | advertise | promote | sellUnderRegisteredName | otherSale

def article17Restricted (listed registered : Bool) (activity : Article17Activity) : Bool :=
  listed && !registered && (match activity with
    | .advertise | .promote | .sellUnderRegisteredName => true
    | .otherSale => false)

theorem unregisteredListedSaleUnderRegisteredNameIsRestricted :
    article17Restricted true false .sellUnderRegisteredName = true := by
  decide

example : article17Restricted true false .advertise = true := by decide
example : article17Restricted true true .promote = false := by decide
example : article17Restricted true false .otherSale = false := by decide
```

</details>

> 第二十九条　种子广告的内容应当符合法律、法规的规定，主要性状描述等内容应当与品种审定、认定、登记、引种备案信息一致。
> 发布虚假种子广告，欺骗和误导购种者，致使其合法权益受到损害的，广告主、广告经营者、广告发布者依法承担相关责任。

[第 29 条 · 种子广告损害责任 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国种子法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种子广告损害责任。虚假广告欺骗和误导购种者，并致使其合法权益受损时，三类广告主体依法承担相应责任。 -/
def article29LiabilityTriggered (falseAd deceivedAndMisled causedRightsHarm : Bool) : Bool :=
  falseAd && deceivedAndMisled && causedRightsHarm

theorem misleadingFalseAdvertisementWithHarmTriggersLiability :
    article29LiabilityTriggered true true true = true := by
  decide

example : article29LiabilityTriggered true true false = false := by decide
example : article29LiabilityTriggered true false true = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国节约能源法》办法](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d)

施行日 2014-03-01。

> 第十三条　县级以上人民政府节能主管部门和有关部门应当在各自职责范围内，加强对节能法律、法规和节能标准执行情况的监督检查，依法查处违法用能行为。
> 开展节能监督检查，不得收取费用，不得就同一检查事项重复进行检查。

[第 13 条 · 第二款 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国节约能源法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。核查节能监督检查中收取费用及就同一事项重复检查的两项禁令。 -/
def inspectionMeetsRestrictions (feeCharged sameMatterRepeated : Bool) : Prop :=
  feeCharged = false ∧ sameMatterRepeated = false

theorem compliantInspectionIsNotRepeated {fee repeated : Bool}
    (h : inspectionMeetsRestrictions fee repeated) : repeated = false :=
  h.2

example : inspectionMeetsRestrictions false false := by
  unfold inspectionMeetsRestrictions
  decide
example : ¬ inspectionMeetsRestrictions true false := by
  unfold inspectionMeetsRestrictions
  decide
example : ¬ inspectionMeetsRestrictions false true := by
  unfold inspectionMeetsRestrictions
  decide
```

</details>

> 第二十二条　重点用能单位应当制定年度节能计划，落实节能目标和任务，开展能源消耗在线监测工作，提高能源利用效率，并在每年第一季度向所在地的县级人民政府节能主管部门和有关部门报送上年度能源利用状况报告。
> 能源利用状况报告应当包括能源消费总体情况、能源消费结构、能源利用效率、单位产品综合能耗、节能目标完成情况和节能效益分析、节能改进措施等内容。

[第 22 条 · 第一、二款中报告要求 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国节约能源法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款中报告要求。核查重点用能单位上一年度报告的报送季度、接收部门及条文明列的报告内容。 -/
def annualEnergyReportCompliant (quarter : Nat)
    (localCountyDepartment otherRelevantDepartments overallConsumption consumptionStructure efficiency
      energyPerUnit goalsAndBenefits improvementMeasures : Bool) : Prop :=
  quarter = 1 ∧ localCountyDepartment = true ∧ otherRelevantDepartments = true ∧
    overallConsumption = true ∧ consumptionStructure = true ∧ efficiency = true ∧
    energyPerUnit = true ∧ goalsAndBenefits = true ∧ improvementMeasures = true

theorem reportComplianceImpliesFirstQuarterAndGoalAnalysis {quarter : Nat}
    {county other overall composition efficiency perUnit goals measures : Bool}
    (h : annualEnergyReportCompliant quarter county other overall composition efficiency perUnit goals measures) :
    quarter = 1 ∧ goals = true := by
  rcases h with ⟨firstQuarter, _, _, _, _, _, _, goalAnalysis, _⟩
  exact ⟨firstQuarter, goalAnalysis⟩

example : annualEnergyReportCompliant 1 true true true true true true true true := by
  unfold annualEnergyReportCompliant
  decide
example : ¬ annualEnergyReportCompliant 2 true true true true true true true true := by
  unfold annualEnergyReportCompliant
  decide
example : ¬ annualEnergyReportCompliant 1 true true true true true true false true := by
  unfold annualEnergyReportCompliant
  decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248)

施行日 2007-10-01。

> 第二十三条　城市人民政府可以根据道路交通情况，对进入城市中心区域的大型货车、摩托车、人力和机动三轮车的总量或者时间进行限制，限制内容应当经过听证后决定并公布。

[第 23 条 · 城市人民政府决定并公布进入中心区域的车辆总量或时段限制 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市人民政府决定并公布进入中心区域的车辆总量或时段限制。限制内容应先经听证再决定并公布。以同一时间轴上的序号表示程序顺序。 -/
def vehicleRestrictionProcedure (hearingAt decisionAt publicationAt : Nat) : Prop :=
  hearingAt < decisionAt ∧ decisionAt ≤ publicationAt

theorem vehicleRestrictionRejectsLateHearing (hearingAt decisionAt publicationAt : Nat)
    (late : decisionAt ≤ hearingAt) :
    ¬ vehicleRestrictionProcedure hearingAt decisionAt publicationAt := by
  intro procedure
  exact Nat.not_lt_of_ge late procedure.1

example : vehicleRestrictionProcedure 1 2 2 := by unfold vehicleRestrictionProcedure; decide
example : ¬ vehicleRestrictionProcedure 3 2 4 := by unfold vehicleRestrictionProcedure; decide
```

</details>

> 第五十四条　当事人共同请求公安机关交通管理部门对损害赔偿调解的，应当提出书面申请，并提供相应的证明。申请书应当载明具体的赔偿请求、理由。
> 公安机关交通管理部门应当自收到当事人的申请之日起3个工作日内，作出是否受理的决定，并书面告知申请人。

[第 54 条 · 共同申请交通事故损害赔偿调解的材料及受理决定程序 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同申请交通事故损害赔偿调解的材料及受理决定程序。申请须为书面并附相应证明，载明具体赔偿请求和理由；收到申请后应在三工作日内决定是否受理，并书面告知。 -/
def mediationApplicationComplete (written evidence specificClaim reasons : Bool) : Bool :=
  written && evidence && specificClaim && reasons

def mediationDecisionCompliant (workdaysToDecision : Nat) (writtenNotice : Bool) : Prop :=
  workdaysToDecision ≤ 3 ∧ writtenNotice = true

theorem mediationDecisionRejectsFourthWorkday (writtenNotice : Bool) :
    ¬ mediationDecisionCompliant 4 writtenNotice := by
  intro decision
  exact (by decide : ¬ (4 ≤ 3)) decision.1

example : mediationApplicationComplete true true true true = true := by decide
example : mediationApplicationComplete true true false true = false := by decide
example : mediationDecisionCompliant 3 true := by unfold mediationDecisionCompliant; decide
example : ¬ mediationDecisionCompliant 2 false := by unfold mediationDecisionCompliant; decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd)

索引公布日 2025-10-15，施行日 2026-01-01。

> 第四条　县级以上人民政府对本行政区域内野生动物保护工作负责，将野生动物保护纳入国民经济和社会发展规划，制定野生动物及其栖息地相关保护规划和措施，并将野生动物保护经费纳入本级财政预算。
> 乡镇人民政府、街道办事处在野生动物保护主管部门指导下，做好本区域内野生动物保护相关工作。

[第 4 条 · 县级以上人民政府的保护规划和经费 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的保护规划和经费。县级以上人民政府将野生动物保护纳入发展规划，制定有关保护规划和措施，并将保护经费纳入本级财政预算。 -/
def protectionPlanningAndBudgetComply
    (countyLevelOrAbove developmentPlan protectionPlan protectionMeasures ownBudget : Bool) :
    Prop :=
  countyLevelOrAbove = true →
    developmentPlan = true ∧ protectionPlan = true ∧ protectionMeasures = true ∧ ownBudget = true

theorem countyLevelProtectionRequiresOwnBudget
    {developmentPlan protectionPlan protectionMeasures ownBudget : Bool}
    (complies : protectionPlanningAndBudgetComply true developmentPlan protectionPlan
      protectionMeasures ownBudget) : ownBudget = true :=
  (complies rfl).2.2.2

example : protectionPlanningAndBudgetComply true true true true true := by
  unfold protectionPlanningAndBudgetComply
  decide

example : ¬ protectionPlanningAndBudgetComply true true true true false := by
  unfold protectionPlanningAndBudgetComply
  decide
```

</details>

> 第十六条　本办法规定保护的野生动物和其他致害严重的野生动物造成人员伤亡、农作物或者其他财产损失，符合野生动物致害补偿规定的，由当地人民政府给予补偿。具体办法由自治区人民政府制定。
> 县级以上人民政府应当推动保险机构开展野生动物致害赔偿保险业务，并将野生动物致害纳入政策性综合保险。
> 鼓励有条件的组织和个人投保野生动物致害商业保险。

[第 16 条 · 野生动物致害的政府补偿 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 野生动物致害的政府补偿。对本办法保护或其他致害严重的野生动物造成的人员伤亡、农作物或其他财产损失，符合致害补偿规定的由当地人民政府补偿。 -/
def localGovernmentCompensationDue
    (protectedWildlife otherSeriouslyHarmfulWildlife personalCasualty cropLoss
      otherPropertyLoss meetsCompensationRules : Bool) : Bool :=
  (protectedWildlife || otherSeriouslyHarmfulWildlife) &&
    (personalCasualty || cropLoss || otherPropertyLoss) && meetsCompensationRules

theorem protectedWildlifeDamageTriggersLocalCompensation
    {otherSeriouslyHarmfulWildlife personalCasualty cropLoss otherPropertyLoss : Bool}
    (loss : personalCasualty = true ∨ cropLoss = true ∨ otherPropertyLoss = true) :
    localGovernmentCompensationDue true otherSeriouslyHarmfulWildlife personalCasualty
      cropLoss otherPropertyLoss true = true := by
  rcases loss with casualty | crop | property
  · simp [localGovernmentCompensationDue, casualty]
  · simp [localGovernmentCompensationDue, crop]
  · simp [localGovernmentCompensationDue, property]

example : localGovernmentCompensationDue true false false true false true = true := by decide
example : localGovernmentCompensationDue false true true false false true = true := by decide
example : localGovernmentCompensationDue true false true false false false = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb)

索引公布日 2024-12-03，施行日 2025-01-01。

> 第十条　防沙治沙规划应当明确防沙治沙的依据、目标任务、总体布局、主要内容和保障措施等，并与国土空间规划、水资源规划和生态环境保护规划相衔接；涉及水资源开发利用的，应当进行规划水资源论证。
> 编制防沙治沙规划应当征求社会公众和利益相关者的意见。

[第 10 条 · 防沙治沙规划编制 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防沙治沙规划编制。应衔接三类规划并征求公众和利益相关者意见，涉及水资源开发利用时须有规划水资源论证 -/
def planningConditions (spatial water ecological publicConsulted stakeholders developsWater assessed : Bool) :
    Bool :=
  spatial && water && ecological && publicConsulted && stakeholders && (!developsWater || assessed)

theorem waterDevelopmentRequiresAssessment (spatial water ecological publicConsulted stakeholders assessed : Bool)
    (compliant :
      planningConditions spatial water ecological publicConsulted stakeholders true assessed = true) :
    assessed = true := by
  cases assessed <;> simp_all [planningConditions]

example : planningConditions true true true true true false false = true := by decide
example : planningConditions true true true true true true false = false := by decide
```

</details>

> 第三十四条　防沙治沙活动实行下列优惠措施：
> （一）防沙治沙造林用水，执行国家和自治区有关用水优惠规定；
> （二）治沙造林、育苗、种草用电，执行农业排灌用电价格；
> （三）使用已经沙化的国有土地从事治沙活动，经县级以上人民政府批准可以享有不超过七十年的土地使用权，但应当按约定完成治理目标；
> （四）单位和个人投资进行防沙治沙的，根据有关规定享受税收优惠政策。

[第 34 条 · 第三项国有沙化土地的治沙用地权 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项国有沙化土地的治沙用地权。经县级以上政府批准可以享有不超过七十年的用地权，并须按约定完成治理目标 -/
def landUseMeetsConditions (countyOrHigherApproved goalsFulfilled : Bool) (years : Nat) : Bool :=
  countyOrHigherApproved && goalsFulfilled && decide (years ≤ 70)

theorem landUseTermLimit (approved fulfilled : Bool) (years : Nat)
    (overLimit : 70 < years) : landUseMeetsConditions approved fulfilled years = false := by
  have outside : ¬ years ≤ 70 := Nat.not_le_of_gt overLimit
  simp [landUseMeetsConditions, outside]

example : landUseMeetsConditions true true 70 = true := by decide
example : landUseMeetsConditions true true 71 = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国防洪法》办法](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def)

国家库快照版本 2c90e5b96c128b4c016d71ddf2992def。

> 第三十一条　县级以上人民政府应当将防洪专项经费列入本级财政预算，并逐步加大财政投入力度。
> 建设和维护城市防洪工程设施的经费，由城市人民政府承担。

[第 31 条 · 兼有县级以上政府预算职责与城市政府经费职责的情形 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国防洪法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兼有县级以上政府预算职责与城市政府经费职责的情形。防洪专项经费应列入本级预算并逐步加大财政投入。城市政府承担城市防洪工程设施建设和维护经费。 -/
def floodFundingComplies
    (budgeted investmentIncreases constructionFunded maintenanceFunded : Bool) : Bool :=
  budgeted && investmentIncreases && constructionFunded && maintenanceFunded

theorem fundingRequiresBudgetInvestmentAndCityCosts
    (budgeted investmentIncreases constructionFunded maintenanceFunded : Bool) :
    floodFundingComplies budgeted investmentIncreases constructionFunded maintenanceFunded =
      true ↔ budgeted = true ∧ investmentIncreases = true ∧
        constructionFunded = true ∧ maintenanceFunded = true := by
  cases budgeted <;> cases investmentIncreases <;> cases constructionFunded <;>
    cases maintenanceFunded <;> decide

example : floodFundingComplies true true true true = true := by decide
example : floodFundingComplies true true true false = false := by decide
example : floodFundingComplies true false true true = false := by decide
```

</details>

> 第三十三条　自治区在防洪保护区范围内可以征收河道工程修建维护管理费。具体办法由自治区水行政主管部门会同财政、价格主管部门拟定，报自治区人民政府批准。

[第 33 条 · 河道工程修建维护管理费征收的区域和具体办法权限 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国防洪法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道工程修建维护管理费征收的区域和具体办法权限。可征收的区域限于防洪保护区。具体办法由自治区水行政主管部门会同财政和价格主管部门拟定，并报自治区人民政府批准。 -/
def riverWorksFeeConditions
    (inProtectedArea waterDraft financeJoint priceJoint regionalApproval : Bool) : Bool :=
  inProtectedArea && waterDraft && financeJoint && priceJoint && regionalApproval

theorem protectedAreaCollectionRequiresJointDraftAndApproval
    (waterDraft financeJoint priceJoint regionalApproval : Bool) :
    riverWorksFeeConditions true waterDraft financeJoint priceJoint regionalApproval = true ↔
      waterDraft = true ∧ financeJoint = true ∧ priceJoint = true ∧
        regionalApproval = true := by
  cases waterDraft <;> cases financeJoint <;> cases priceJoint <;>
    cases regionalApproval <;> decide

example : riverWorksFeeConditions true true true true true = true := by decide
example : riverWorksFeeConditions false true true true true = false := by decide
example : riverWorksFeeConditions true true true false true = false := by decide
example : riverWorksFeeConditions true true true true false = false := by decide
```

</details>

### [新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a)

国家库快照版本 4028abcc61277793016128261bff689a。

> 第四条　县级以上人民政府应当加强对防震减灾工作的领导，建立健全工作机构，加强队伍建设和人才培养，实行政府目标管理责任制，将防震减灾工作纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算，并随着财政收入的增长逐步增加。

[第 4 条 · 县级以上人民政府的规划和财政预算 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的规划和财政预算。仅刻画纳入本级发展规划、纳入本级财政预算及财政收入增长时逐步增加经费的要求。 -/
def satisfiesPlanAndBudget
    (inDevelopmentPlan inBudget revenueGrows fundingGraduallyIncreases : Bool) : Prop :=
  inDevelopmentPlan = true ∧ inBudget = true ∧
    (revenueGrows = true → fundingGraduallyIncreases = true)

theorem budgetRequiredWithoutRevenueGrowth
    {inDevelopmentPlan inBudget fundingGraduallyIncreases : Bool}
    (h : satisfiesPlanAndBudget inDevelopmentPlan inBudget false fundingGraduallyIncreases) :
    inBudget = true := h.2.1

example : satisfiesPlanAndBudget true true false false := by
  unfold satisfiesPlanAndBudget
  decide

example : ¬ satisfiesPlanAndBudget true true true false := by
  unfold satisfiesPlanAndBudget
  decide
```

</details>

> 第十一条　防震减灾规划报送审批前，组织编制机关应当征求有关部门、单位、专家和公众的意见。
> 防震减灾规划报送审批文件中应当附具意见采纳情况及理由。

[第 11 条 · 行政规划报批前征求意见及报批附件 · 查看 Lean 形式化](新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政规划报批前征求意见及报批附件。在报批前须向有关部门、单位、专家和公众征求意见，并在报批文件中附具意见采纳情况及理由。 -/
def meetsConsultationAndFiling
    (departments units experts publicConsulted adoptionRecord reasons : Bool) : Prop :=
  departments = true ∧ units = true ∧ experts = true ∧ publicConsulted = true ∧
    adoptionRecord = true ∧ reasons = true

theorem missingReasonsPreventsCompliance
    (departments units experts publicConsulted adoptionRecord : Bool) :
    ¬ meetsConsultationAndFiling departments units experts publicConsulted adoptionRecord false := by
  intro h
  cases h.2.2.2.2.2

example : meetsConsultationAndFiling true true true true true true := by
  unfold meetsConsultationAndFiling
  decide

example : ¬ meetsConsultationAndFiling true true true false true true := by
  unfold meetsConsultationAndFiling
  decide
```

</details>

### [新疆维吾尔自治区实施宪法宣誓制度办法](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41)

索引公布日 2018-09-21，施行日 2018-10-01。

> 第二条　下列国家工作人员就职时应当依法公开进行宪法宣誓：
> （一）自治区各级人民代表大会及县级以上各级人民代表大会常务委员会（以下统称人大常委会）选举、表决通过或者任命、决定任命、批准任命及个别任命的国家工作人员；
> （二）自治区各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员；
> （三）自治区人民政府任命的地区行政公署国家工作人员和地区行政公署任命的国家工作人员；
> （四）兵团及各师、团（场）任命的国家工作人员。

[第 2 条 · 所列国家工作人员就职 · 查看 Lean 形式化](新疆维吾尔自治区实施宪法宣誓制度办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列国家工作人员就职。按任用机关及程序判断是否属于就职时依法公开进行宪法宣誓的范围。 -/
inductive SelectionProcedure where
  | election | vote | appointment | decisionAppointment | approvedAppointment
  | individualAppointment | other
  deriving DecidableEq

inductive SelectingBody where
  | peoplesCongress | countyOrHigherStandingCommittee | government
  | supervisoryCommission | court | procuratorate | regionalAdministration
  | corpsOrUnit | other
  deriving DecidableEq

def publicOathRequired (staff assumingOffice : Bool) (body : SelectingBody)
    (procedure : SelectionProcedure) : Bool :=
  staff && assumingOffice &&
    (match body with
    | .peoplesCongress | .countyOrHigherStandingCommittee => procedure != .other
    | .government | .supervisoryCommission | .court | .procuratorate
    | .regionalAdministration | .corpsOrUnit => procedure == .appointment
    | .other => false)

theorem standingCommitteeApprovedAppointmentQualifies :
    publicOathRequired true true .countyOrHigherStandingCommittee .approvedAppointment =
      true := rfl

example : publicOathRequired true true .corpsOrUnit .appointment = true := rfl
example : publicOathRequired true false .court .appointment = false := rfl
example : publicOathRequired true true .court .election = false := rfl
```

</details>

> 第八条　按照法律规定应当进行宪法宣誓的其他国家工作人员的宣誓具体事项，由有关机关、部门按照本办法的有关规定执行。

[第 8 条 · 依法律应当宣誓的其他国家工作人员 · 查看 Lean 形式化](新疆维吾尔自治区实施宪法宣誓制度办法.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法律应当宣誓的其他国家工作人员。由有关机关、部门依本办法办理具体宣誓事项。 -/
def otherOathProcedureCompliant (otherStaff legallyRequired relevantBody followsMeasures : Bool) :
    Prop :=
  (otherStaff = true ∧ legallyRequired = true) →
    relevantBody = true ∧ followsMeasures = true

theorem coveredOathRequiresBothConditions (relevantBody followsMeasures : Bool)
    (h : otherOathProcedureCompliant true true relevantBody followsMeasures) :
    relevantBody = true ∧ followsMeasures = true := h ⟨rfl, rfl⟩

example : otherOathProcedureCompliant true true true true := by
  unfold otherOathProcedureCompliant
  decide

example : ¬ otherOathProcedureCompliant true true false true := by
  unfold otherOathProcedureCompliant
  decide

example : ¬ otherOathProcedureCompliant true true true false := by
  unfold otherOathProcedureCompliant
  decide
```

</details>

### [新疆维吾尔自治区家庭教育促进条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653)

索引公布日 2026-09-23，施行日 2026-12-01。

> 第五条　县级以上人民政府应当将家庭教育事业纳入国民经济和社会发展规划，将家庭教育指导服务纳入城乡公共服务体系和政府购买服务目录，将相关经费列入本级财政预算。

[第 5 条 · 县级以上政府的家庭教育制度保障 · 查看 Lean 形式化](新疆维吾尔自治区家庭教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府的家庭教育制度保障。家庭教育事业纳入发展规划，指导服务纳入公共服务体系和购买服务目录，经费列入本级预算。 -/
def PlanningComplete (developmentPlan publicServices procurement localBudget : Bool) : Prop :=
  developmentPlan = true ∧ publicServices = true ∧ procurement = true ∧ localBudget = true

theorem familyEducationRequiresBudgetAndCatalogue (plan services procurement budget : Bool)
    (h : PlanningComplete plan services procurement budget) :
    procurement = true ∧ budget = true :=
  h.2.2

example : PlanningComplete true true true true := by unfold PlanningComplete; decide
example : ¬ PlanningComplete true true true false := by unfold PlanningComplete; decide
```

</details>

> 第十条　中小学校、幼儿园应当建立健全家庭教育指导服务工作制度，将家庭教育指导服务纳入工作计划，建立家长学校及家庭教育指导工作队伍，开展家庭教育指导服务活动。
> 中小学校、幼儿园应当将家庭教育指导服务工作纳入教职工业务培训内容，并将教师开展家庭教育讲座、家庭教育指导服务等计入工作量。

[第 10 条 · 中小学和幼儿园的家庭教育组织保障 · 查看 Lean 形式化](新疆维吾尔自治区家庭教育促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学和幼儿园的家庭教育组织保障。建立指导服务制度、计划、家长学校和指导队伍，开展活动，同时纳入教职工培训并计入教师工作量。 -/
def SchoolSupportComplete
    (system plan parentSchool guidanceTeam activities staffTraining workloadCredit : Bool) : Prop :=
  system = true ∧ plan = true ∧ parentSchool = true ∧ guidanceTeam = true ∧
    activities = true ∧ staffTraining = true ∧ workloadCredit = true

theorem teacherSupportRequiresTrainingAndWorkloadCredit
    (system plan parentSchool guidanceTeam activities training credit : Bool)
    (h : SchoolSupportComplete system plan parentSchool guidanceTeam activities training credit) :
    training = true ∧ credit = true :=
  h.2.2.2.2.2

example : SchoolSupportComplete true true true true true true true := by unfold SchoolSupportComplete; decide
example : ¬ SchoolSupportComplete true true true true true true false := by unfold SchoolSupportComplete; decide
```

</details>

### [新疆维吾尔自治区平原天然林保护条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32)

索引公布日 2020-09-19，施行日 2020-09-19。

> 第七条　平原天然林管护单位应当对平原天然林加强管护，落实管护责任。管护单位将平原天然林交由集体、个人管护的，应当与其签订管护协议，并经县级以上人民政府林业和草原行政主管部门批准。

[第 7 条 · 管护协议与行政批准 · 查看 Lean 形式化](新疆维吾尔自治区平原天然林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管护协议与行政批准。管护单位交由集体或个人管护时须签订协议并获县级以上林业和草原行政主管部门批准。 -/
def delegationProcedureSatisfied (entrusted signed approved : Bool) : Bool :=
  !entrusted || (signed && approved)

theorem delegationRequiresAgreementAndApproval (signed approved : Bool) :
    delegationProcedureSatisfied true signed approved = true ↔
      signed = true ∧ approved = true := by
  cases signed <;> cases approved <;> decide

example : delegationProcedureSatisfied true true true = true := by decide
example : delegationProcedureSatisfied true true false = false := by decide
```

</details>

> 第十一条　编制平原天然林保护规划时，应当将编制的依据和理由、具体内容、目标及其实施方法等进行公示，征求社会公众和利益相关者的意见；必要时，应当举行听证。

[第 11 条 · 保护规划公示和意见征求 · 查看 Lean 形式化](新疆维吾尔自治区平原天然林保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护规划公示和意见征求。编制规划应公示依据理由、内容、目标及实施方法等，征求公众及利益相关者意见，必要时举行听证。 -/
def planningConsultationSatisfied
    (disclosed publicConsulted stakeholdersConsulted hearingNeeded hearingHeld : Bool) : Bool :=
  disclosed && publicConsulted && stakeholdersConsulted && (!hearingNeeded || hearingHeld)

theorem requiredHearingCompletesConsultation (hearingHeld : Bool) :
    planningConsultationSatisfied true true true true hearingHeld = true ↔
      hearingHeld = true := by
  cases hearingHeld <;> decide

example : planningConsultationSatisfied true true true false false = true := by decide
example : planningConsultationSatisfied true true false false false = false := by decide
```

</details>

### [新疆维吾尔自治区平安建设条例](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60)

索引公布日 2021-09-28，施行日 2022-01-01。

> 第四十四条　自治区平安建设组织协调机构定期开展平安州（市、地）、县（市、区）和优秀平安州（市、地）、县（市、区）、乡镇（街道）创建命名表彰工作，获得自治区优秀平安创建命名表彰的，每年年底可获得一次性奖励，具体办法由自治区人民政府制定。
> 各州（市、地）、县（市、区）应当结合实际，制定本辖区平安创建表彰奖励办法，开展相应创建表彰工作。

[第 44 条 · 第四十四条第一款，自治区优秀平安创建奖励 · 查看 Lean 形式化](新疆维吾尔自治区平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十四条第一款，自治区优秀平安创建奖励。获得自治区优秀平安创建命名表彰的，每年年底可获一次性奖励；以当年尚未领取表示一次性限制。 -/
def eligibleForAnnualAward (regionalExcellentAward yearEnd alreadyPaidThisYear : Bool) : Bool :=
  regionalExcellentAward && yearEnd && !alreadyPaidThisYear

theorem repeat_annual_award_excluded :
    eligibleForAnnualAward true true true = false := rfl

example : eligibleForAnnualAward true true false = true := rfl
example : eligibleForAnnualAward false true false = false := rfl
```

</details>

> 第五十五条　被一票否决处理的地方、部门和单位对否决决定不服，或者其上级主管部门有不同意见的，可以向作出否决决定机构的上一级平安建设组织协调机构提出申诉。受理申诉的机构应当在接到申诉的30日内复查完毕，作出是否变更否决的决定，并予以答复。复查期间否决决定暂不执行。对复查决定仍然不服的，由受理申诉的机构根据内容分别提交同级党委或者人民政府作出最后决定。

[第 55 条 · 第五十五条，申诉的复查与答复 · 查看 Lean 形式化](新疆维吾尔自治区平安建设条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五十五条，申诉的复查与答复。受理机构须在接到申诉后三十日内复查完毕、作出是否变更的决定并答复，复查期间原否决决定暂不执行。 -/
def appealReviewCompliant
    (daysSinceReceipt : Nat)
    (reviewComplete decisionMade replyGiven executedDuringReview : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 30) && reviewComplete &&
    decisionMade && replyGiven && !executedDuringReview

theorem decision_without_reply_insufficient :
    appealReviewCompliant 30 true true false false = false := by decide

example : appealReviewCompliant 30 true true true false = true := by decide
example : appealReviewCompliant 31 true true true false = false := by decide
example : appealReviewCompliant 25 true true true true = false := by decide
```

</details>

### [新疆维吾尔自治区建筑市场管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第八条　建设单位发包建筑工程，应当具备与其发包的建筑工程管理相适应的专业技术人员和管理人员。不具备条件的，应当委托建筑工程招标代理中介机构代理发包。

[第 8 条 · 建筑工程发包人员条件及代理 · 查看 Lean 形式化](新疆维吾尔自治区建筑市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑工程发包人员条件及代理。建设单位须配备相适应的专业技术人员和管理人员，欠缺任一类人员时应委托建筑工程招标代理中介机构。 -/
def contractingStaffOrAgency (technicalStaff managementStaff delegatedToAgency : Bool) :
    Bool :=
  (technicalStaff && managementStaff) || delegatedToAgency

theorem agencyWhenManagementStaffMissing (technicalStaff delegatedToAgency : Bool) :
    contractingStaffOrAgency technicalStaff false delegatedToAgency = delegatedToAgency := by
  simp [contractingStaffOrAgency]

example : contractingStaffOrAgency true true false = true := by decide
example : contractingStaffOrAgency false true true = true := by decide
example : contractingStaffOrAgency true false false = false := by decide
```

</details>

> 第二十八条　建筑工程竣工结算应当在合同约定的期限内完成；没有约定期限的，应当在工程竣工验收后3个月内结算完毕。双方对工程结算有争议的，可以委托双方共同认可的建筑工程中介机构审核。工程造价审核不得按审定的结算差价收取费用或者提取奖励金。

[第 28 条 · 竣工结算期限 · 查看 Lean 形式化](新疆维吾尔自治区建筑市场管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工结算期限。有合同约定的，依约定期限完成结算。没有约定的，在竣工验收后三个月内完成。 -/
def settlementTimely (agreedPeriod : Option Nat) (elapsedMonths : Nat) : Bool :=
  decide (elapsedMonths ≤ agreedPeriod.getD 3)

theorem settlementDefaultLimit (elapsedMonths : Nat) :
    settlementTimely none elapsedMonths = true ↔ elapsedMonths ≤ 3 := by
  simp [settlementTimely]

example : settlementTimely none 3 = true := by decide
example : settlementTimely none 4 = false := by decide
example : settlementTimely (some 5) 4 = true := by decide
```

</details>

### [新疆维吾尔自治区志愿服务条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d)

国家库快照版本 2c90e5b96c128b4c016d71edddb02e2d，2009年3月27日通过的归档文本，机关简称按题头和会议说明核对。

> 第十条　志愿者组织安排志愿者从事志愿服务，有下列情形之一的，志愿者组织与志愿者、志愿者组织与志愿服务对象之间应当签订书面协议：
> （一）对人身安全、身心健康有较高风险的；
> （二）连续三个月以上专职服务的；
> （三）为大型社会活动提供志愿服务的；
> （四）组织志愿者在本行政区域以外开展志愿服务活动的；
> （五）涉及外籍人员的；
> （六）任何一方要求签订书面协议的。

[第 10 条 · 书面协议触发条件 · 查看 Lean 形式化](新疆维吾尔自治区志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面协议触发条件。对组织安排的服务逐项判断六个触发条件，专职服务按连续月数计算。 -/
def writtenAgreementsRequired (organized highRisk fullTime majorEvent outsideRegion
    foreignPersonnel anyPartyRequests : Bool) (continuousMonths : Nat) : Bool :=
  organized && (highRisk || (fullTime && decide (3 ≤ continuousMonths)) ||
    majorEvent || outsideRegion || foreignPersonnel || anyPartyRequests)

theorem threeMonthsFullTimeTriggersAgreement (risk event outside foreign requests : Bool)
    (months : Nat) (duration : 3 ≤ months) :
    writtenAgreementsRequired true risk true event outside foreign requests months = true := by
  simp [writtenAgreementsRequired, duration]

example : writtenAgreementsRequired true false false false false false true 0 = true := by decide
example : writtenAgreementsRequired true false true false false false false 2 = false := by decide
```

</details>

> 第十三条　未满18周岁的志愿者应当征得监护人的同意后，参加与其年龄、身心状况相适应的志愿服务。

[第 13 条 · 未成年志愿者的参与条件 · 查看 Lean 形式化](新疆维吾尔自治区志愿服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年志愿者的参与条件。未满十八周岁时同时核验监护人同意和年龄、身心状况的适配性。 -/
def meetsMinorParticipationConditions (age : Nat) (guardianConsent ageSuitable
    physicalMentalSuitable : Bool) : Bool :=
  decide (18 ≤ age) || (guardianConsent && ageSuitable && physicalMentalSuitable)

theorem minorParticipationRequiresAllConditions (age : Nat) (minor : age < 18)
    (consent ageSuitable healthSuitable : Bool)
    (meets : meetsMinorParticipationConditions age consent ageSuitable healthSuitable = true) :
    consent = true ∧ ageSuitable = true ∧ healthSuitable = true := by
  have underAge : ¬ 18 ≤ age := Nat.not_le_of_gt minor
  simp [meetsMinorParticipationConditions, underAge] at meets
  exact ⟨meets.1.1, meets.1.2, meets.2⟩

example : meetsMinorParticipationConditions 17 true true true = true := by decide
example : meetsMinorParticipationConditions 17 true true false = false := by decide
```

</details>

### [新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6ce997516185)

国家库快照版本 2c90e5ba6a291d8f016d6ce997516185。

> 第二条　少数民族收养人可以收养两名子女。

[第 2 条 · 少数民族收养人数 · 查看 Lean 形式化](新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 少数民族收养人数。本条允许少数民族收养人收养两名子女。模型只判断两名子女的申请是否落在本条许可范围。 -/
def twoChildPermissionApplies (minorityAdopter : Bool) (childrenToAdopt : Nat) : Bool :=
  minorityAdopter && childrenToAdopt == 2

theorem twoChildrenWithinArticleTwo :
    twoChildPermissionApplies true 2 = true := by decide

example : twoChildPermissionApplies false 2 = false := by decide
example : twoChildPermissionApplies true 3 = false := by decide
```

</details>

> 第三条　收养孤儿、残疾儿童或者社会福利机构抚养的查找不到生父母的弃婴和儿童，可以不受收养人无子女和收养两名子女的限制。

[第 3 条 · 收养人数及无子女要求的例外 · 查看 Lean 形式化](新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收养人数及无子女要求的例外。对象为孤儿、残疾儿童，或由社会福利机构抚养且查找不到生父母的弃婴或儿童时，可以不受无子女和收养两名子女的限制。 -/
def adoptionLimitsException (orphan childWithDisability abandonedInfantOrChild
    inSocialWelfareCare birthParentsUntraceable : Bool) : Bool :=
  orphan || childWithDisability ||
    (abandonedInfantOrChild && inSocialWelfareCare && birthParentsUntraceable)

theorem institutionalCareException :
    adoptionLimitsException false false true true true = true := by decide

example : adoptionLimitsException true false false false false = true := by decide
example : adoptionLimitsException false false true false true = false := by decide
example : adoptionLimitsException false false true true false = false := by decide
```

</details>

### [新疆维吾尔自治区数据条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227)

索引公布日 2025-03-28，施行日 2025-05-01。

> 第十一条　县级以上人民政府及有关部门推行首席数据官制度。首席数据官由本地区、本部门相关负责人兼任，负责统筹推进数据工作与业务工作协同管理。
> 鼓励企业事业单位建立首席数据官制度，推动数据价值创造、数据业务模式创新、数据应用场景开发等工作。

[第 11 条 · 政府及有关部门的首席数据官任职 · 查看 Lean 形式化](新疆维吾尔自治区数据条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府及有关部门的首席数据官任职。县级以上人民政府及有关部门推行首席数据官制度，由本地区、本部门相关负责人兼任。 -/
def meetsChiefDataOfficerCondition (isRelevantHead servesConcurrently : Bool) : Prop :=
  isRelevantHead = true ∧ servesConcurrently = true

theorem unrelatedOfficialCannotConcurrentlyServe (servesConcurrently : Bool) :
    ¬ meetsChiefDataOfficerCondition false servesConcurrently := by
  intro condition
  cases condition.1

example : meetsChiefDataOfficerCondition true true := ⟨rfl, rfl⟩

example : ¬ meetsChiefDataOfficerCondition true false := by
  unfold meetsChiefDataOfficerCondition
  decide
```

</details>

> 第二十二条　自治区人民政府数据主管部门应当统筹建设和管理自治区公共数据平台，依托政务云实现全区公共数据的归集、治理、共享和开放，推进兵地公共数据平台互联互通，数据资源共享开放。
> 财政资金保障运行的公共管理和服务机构不得在自治区公共数据平台之外新建跨部门、跨层级、跨地区的公共数据平台；已经建成的，应当按照有关规定整合归并至自治区公共数据平台。

[第 22 条 · 财政保障机构的公共数据平台建设管理 · 查看 Lean 形式化](新疆维吾尔自治区数据条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政保障机构的公共数据平台建设管理。财政资金保障运行的公共管理和服务机构不得在自治区公共数据平台之外新建跨部门、跨层级、跨地区的公共数据平台。 -/
def externalPublicPlatformProhibited
    (fiscallyFunded outsideRegionalPlatform acrossDepartments acrossLevels acrossRegions : Bool) :
    Prop :=
  fiscallyFunded = true ∧ outsideRegionalPlatform = true ∧
    (acrossDepartments = true ∨ acrossLevels = true ∨ acrossRegions = true)

theorem externalCrossDepartmentPlatformProhibited (acrossLevels acrossRegions : Bool) :
    externalPublicPlatformProhibited true true true acrossLevels acrossRegions :=
  ⟨rfl, rfl, Or.inl rfl⟩

example : externalPublicPlatformProhibited true true false false true :=
  ⟨rfl, rfl, Or.inr (Or.inr rfl)⟩

example : ¬ externalPublicPlatformProhibited false true true true true := by
  unfold externalPublicPlatformProhibited
  decide
```

</details>

### [新疆维吾尔自治区旅游促进条例](https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10)

索引公布日 2021-05-27，施行日 2021-07-01。

> 第十一条　自治区人民政府应当按照国民经济和社会发展规划的要求，组织相关部门编制全区文化和旅游发展规划。
> 州（市、地）、县（市、区）人民政府（行政公署）应当按照国民经济和社会发展规划的要求以及上一级文化和旅游发展规划，组织相关部门编制本行政区域文化和旅游发展规划，并报上一级文化和旅游主管部门备案。

[第 11 条 · 第二款州（市、地）和县（市、区）的规划编制及备案 · 查看 Lean 形式化](新疆维吾尔自治区旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款州（市、地）和县（市、区）的规划编制及备案。地方组织相关部门编制规划，兼顾国民经济和社会发展规划与上一级文化和旅游发展规划，并向上一级文化和旅游主管部门备案。 -/
def localTourismPlan (departmentsOrganized economyPlanEdict higherTourismPlan filedWithHigherTourismAuthority : Bool) : Bool :=
  departmentsOrganized && economyPlanEdict && higherTourismPlan && filedWithHigherTourismAuthority

theorem localTourismPlanRequiresFiling (organized economyPlan higherPlan : Bool) :
    localTourismPlan organized economyPlan higherPlan false = false := by
  simp [localTourismPlan]

example : localTourismPlan true true true true = true := by decide
example : localTourismPlan true true true false = false := by decide
```

</details>

> 第二十一条　县级以上人民政府应当安排旅游发展专项资金，列入年度财政预算。
> 旅游发展专项资金主要用于文化和旅游发展规划编制、旅游公共服务体系建设与维护、旅游资源保护与开发、旅游产品开发、旅游交流合作、旅游形象推广、智慧旅游、旅游人才引进和培训、重大旅游项目建设及旅游新业态培育等。

[第 21 条 · 第一款旅游发展专项资金及年度预算 · 查看 Lean 形式化](新疆维吾尔自治区旅游促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款旅游发展专项资金及年度预算。县级以上人民政府应安排旅游发展专项资金，并列入年度财政预算。 -/
def tourismFunding (earmarkedFunds annualBudgetEntry : Bool) : Bool :=
  earmarkedFunds && annualBudgetEntry

theorem tourismFundingIncludesAnnualBudget (funds budget : Bool)
    (h : tourismFunding funds budget = true) : funds = true ∧ budget = true := by
  simpa [tourismFunding, Bool.and_eq_true] using h

example : tourismFunding true true = true := by decide
example : tourismFunding true false = false := by decide
```

</details>

### [新疆维吾尔自治区未成年人保护条例](https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a)

索引公布日 2022-06-02，施行日 2022-06-02。

> 第十五条　学校应当全面落实国家和自治区有关减轻义务教育阶段学生过重学业负担的规定， 按照课程方案和课程标准开展教育教学活动，合理安排未成年学生在校作息时间，保证未成年学生有休息、参加文娱活动的时间，保证未成年学生每天在校期间体育锻炼活动时间不少于一小时。

[第 15 条 · 未成年学生在校作息保障 · 查看 Lean 形式化](新疆维吾尔自治区未成年人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年学生在校作息保障。在校作息应保障休息、参加文娱活动的时间，以及每日在校体育锻炼不少于一小时。 -/
def schoolScheduleCompliant (restTime recreationTime : Bool)
    (dailyExerciseMinutes : Nat) : Prop :=
  restTime = true ∧ recreationTime = true ∧ 60 ≤ dailyExerciseMinutes

theorem exerciseBelowMinimum (restTime recreationTime : Bool) (minutes : Nat)
    (shortfall : minutes < 60) :
    ¬ schoolScheduleCompliant restTime recreationTime minutes :=
  fun compliant => (Nat.not_le_of_gt shortfall) compliant.2.2

example : schoolScheduleCompliant true true 60 := by
  unfold schoolScheduleCompliant
  decide
example : ¬ schoolScheduleCompliant true true 59 :=
  exerciseBelowMinimum true true 59 (by decide)
```

</details>

> 第五十条　公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的，应当向该单位提出建议。被建议单位应当在收到建议后一个月内作出书面回复。被建议单位逾期不整改或者整改不到位的，公安机关、人民检察院、人民法院和司法行政部门可以将相关情况通报被建议单位的上级机关、行政主管部门或者行业自律组织等，并报告同级未成年人保护机构，督促整改。

[第 50 条 · 收到保护职责整改建议后的回复 · 查看 Lean 形式化](新疆维吾尔自治区未成年人保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到保护职责整改建议后的回复。被建议单位自收到建议后一个月内须作出书面回复。用参数表示回复是否落在按实际收件日期确定的一个月内。 -/
def recommendationReplyCompliant (written withinOneMonth : Bool) : Prop :=
  written = true ∧ withinOneMonth = true

theorem lateWrittenReplyInsufficient :
    ¬ recommendationReplyCompliant true false :=
  fun compliant => Bool.noConfusion compliant.2

example : recommendationReplyCompliant true true := ⟨rfl, rfl⟩
example : ¬ recommendationReplyCompliant false true := by
  unfold recommendationReplyCompliant
  decide
```

</details>

### [新疆维吾尔自治区村民委员会选举办法](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0)

索引公布日 2020-09-19，施行日 2020-09-19。

> 第五条　村民委员会由主任、副主任和委员三至七人单数组成。具体职数按村民人口数和实际工作量，由村民会议或者村民代表会议根据本村实际情况讨论决定。
> 村民委员会成员中应当有妇女、青年或者大学生村官；多民族村民居住的村一般应有人数较少的民族的成员。

[第 5 条 · 村民委员会组成人数 · 查看 Lean 形式化](新疆维吾尔自治区村民委员会选举办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会组成人数。组成人数须为三至七人之间的单数。 -/
def validCommitteeSize (members : Nat) : Bool :=
  decide (3 ≤ members ∧ members ≤ 7 ∧ members % 2 = 1)

theorem fiveMembersSatisfySizeRule : validCommitteeSize 5 = true := by decide

example : validCommitteeSize 7 = true := by decide
example : validCommitteeSize 4 = false := by decide
example : validCommitteeSize 9 = false := by decide
```

</details>

> 第九条　村民委员会的选举经费从村集体经济收益中支出，不足部分由县级人民政府给予适当补助，不得向村民摊派选举经费。

[第 9 条 · 村民委员会选举经费 · 查看 Lean 形式化](新疆维吾尔自治区村民委员会选举办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会选举经费。由村集体经济收益支出，存在不足时县级人民政府适当补助，禁止向村民摊派。 -/
def fundingGap (expense collectiveRevenue : Nat) : Nat :=
  expense - collectiveRevenue

def requiresCountySupport (expense collectiveRevenue : Nat) : Bool :=
  decide (0 < fundingGap expense collectiveRevenue)

def mayAssessVillagers : Bool := false

theorem shortfallIsPositiveAndAssessmentForbidden (expense collectiveRevenue : Nat)
    (h : collectiveRevenue < expense) :
    0 < fundingGap expense collectiveRevenue ∧ mayAssessVillagers = false := by
  exact ⟨Nat.sub_pos_of_lt h, rfl⟩

example : requiresCountySupport 100 80 = true := by decide
example : requiresCountySupport 100 100 = false := by decide
```

</details>

### [新疆维吾尔自治区标准化条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab)

索引公布日 2023-08-03，施行日 2023-09-01。

> 第十八条　地方标准自批准发布之日起六十日内，由自治区人民政府标准化行政主管部门向国务院标准化行政主管部门备案。
> 州（市）地方标准，自发布之日起四十日内报自治区人民政府标准化行政主管部门，并由自治区人民政府标准化行政主管部门向国务院标准化行政主管部门备案。
> 备案材料包括标准发布公告、标准文本及编制说明。
> 自治区地方标准发布后，州（市）标准化行政主管部门应当废止其发布的相同或者类似地方标准，及时公告废止信息。

[第 18 条 · 州（市）地方标准的发布后报送与备案 · 查看 Lean 形式化](新疆维吾尔自治区标准化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州（市）地方标准的发布后报送与备案。州（市）报自治区的期限为发布日起四十日内，自治区向国务院标准化行政主管部门备案的期限为批准发布日起六十日内。 -/
def cityStandardDeadlinesMet (cityReportDays nationalFilingDays : Nat) : Prop :=
  cityReportDays ≤ 40 ∧ nationalFilingDays ≤ 60

theorem lateCitySubmissionFailsDeadlines (cityReportDays nationalFilingDays : Nat)
    (late : 40 < cityReportDays) :
    ¬ cityStandardDeadlinesMet cityReportDays nationalFilingDays := by
  intro met
  exact Nat.not_lt_of_ge met.1 late

example : cityStandardDeadlinesMet 40 60 := by
  unfold cityStandardDeadlinesMet
  decide

example : ¬ cityStandardDeadlinesMet 39 61 := by
  unfold cityStandardDeadlinesMet
  decide
```

</details>

> 第二十条　地方标准自立项到报批的期限一般不超过十五个月；确有必要延期的，提出立项申请的行政主管部门应当在期限届满六十日前向立项的标准化行政主管部门提出延期申请，延期时间不超过六个月。
> 起草单位逾期未完成起草任务的，由标准化行政主管部门公告终止制定程序。

[第 20 条 · 地方标准制定期限与延期申请 · 查看 Lean 形式化](新疆维吾尔自治区标准化条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方标准制定期限与延期申请。确有必要延期的，提出立项申请的行政主管部门应于届满至少六十日前向立项的标准化行政主管部门提出申请，延期不超过六个月。 -/
def extensionApplicationMeetsConditions (necessary correctRecipient : Prop)
    (daysBeforeExpiration extensionMonths : Nat) : Prop :=
  necessary ∧ correctRecipient ∧ 60 ≤ daysBeforeExpiration ∧ extensionMonths ≤ 6

theorem extensionRequestedFiftyNineDaysEarlyFails (months : Nat) :
    ¬ extensionApplicationMeetsConditions True True 59 months := by
  intro met
  exact (by decide : ¬ (60 ≤ 59)) met.2.2.1

example : extensionApplicationMeetsConditions True True 60 6 := by
  unfold extensionApplicationMeetsConditions
  decide

example : ¬ extensionApplicationMeetsConditions True True 70 7 := by
  unfold extensionApplicationMeetsConditions
  decide
```

</details>

### [新疆维吾尔自治区棉花质量促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927)

索引公布日 2026-05-21，施行日 2026-07-01。

> 第二十六条　自治区人民政府发展改革部门应当会同有关部门建立、实施棉花加工、专业承储企业诚信经营评价、退出机制，组织开展诚信经营评价，评价结果作为政策支持、融资授信的重要依据。

[第 26 条 · 诚信经营评价结果的用途 · 查看 Lean 形式化](新疆维吾尔自治区棉花质量促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诚信经营评价结果的用途。加工企业和专业承储企业的诚信经营评价结果应同时作为政策支持和融资授信的重要依据。 -/
def evaluationUseCompliant (processor professionalStorage policyUse financingUse : Bool) : Bool :=
  !(processor || professionalStorage) || (policyUse && financingUse)

theorem policy_use_alone_insufficient (processor professionalStorage : Bool)
    (covered : (processor || professionalStorage) = true) :
    evaluationUseCompliant processor professionalStorage true false = false := by
  unfold evaluationUseCompliant
  rw [covered]
  rfl

example : evaluationUseCompliant true false true true = true := rfl
example : evaluationUseCompliant false true true false = false := rfl
example : evaluationUseCompliant false false false false = true := rfl
```

</details>

> 第三十一条　棉花生产经营者无故拖欠棉花种植者售棉款的，由县级以上人民政府发展改革部门责令改正；逾期未改的，纳入企业诚信经营评价。

[第 31 条 · 无故拖欠售棉款的行政处理 · 查看 Lean 形式化](新疆维吾尔自治区棉花质量促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无故拖欠售棉款的行政处理。县级以上发展改革部门责令无故拖欠售棉款的生产经营者改正，逾期未改的纳入企业诚信经营评价。 -/
def correctiveOrderDue (unjustifiedArrears : Bool) : Bool :=
  unjustifiedArrears

def includeInEvaluation (unjustifiedArrears uncorrectedAfterDeadline : Bool) : Bool :=
  unjustifiedArrears && uncorrectedAfterDeadline

theorem evaluation_implies_correction_order (arrears overdue : Bool)
    (h : includeInEvaluation arrears overdue = true) : correctiveOrderDue arrears = true := by
  cases arrears <;> cases overdue <;> first | rfl | cases h

example : includeInEvaluation true true = true := rfl
example : includeInEvaluation true false = false := rfl
example : includeInEvaluation false true = false := rfl
```

</details>

### [新疆维吾尔自治区民族团结进步工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3)

施行日 2016-01-01。

> 第二十六条　语言文字和翻译工作管理机构应当依法推行国家通用语言文字工作，保障各民族使用和发展本民族语言文字，提倡和鼓励各民族互相学习语言文字。
> 公共场所、公用设施以及公共服务行业的牌匾、广告、告示、标志牌,
> 宣传类、公益类的标语等，应当同时使用规范的国家通用语言文字和当地通用的少数民族语言文字。

[第 26 条 · 第二款所列公共标识等的用语 · 查看 Lean 形式化](新疆维吾尔自治区民族团结进步工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列公共标识等的用语。公共场所、公用设施及公共服务行业的列举标识等须同时使用规范的国家通用语言文字和当地通用的少数民族语言文字。 -/
def Article26LanguageOK (covered standardNational localMinority : Bool) : Bool :=
  !covered || (standardNational && localMinority)

theorem coveredSignNeedsLocalMinorityLanguage (standardNational : Bool) :
    Article26LanguageOK true standardNational false = false := by
  simp [Article26LanguageOK]

example : Article26LanguageOK true true true = true := by decide
example : Article26LanguageOK true false true = false := by decide
```

</details>

> 第四十八条　各级人民政府应当定期召开民族团结进步表彰大会，表彰奖励各民族联合创业、扶贫济困、守望相助等方面作出显著成绩和突出贡献的单位和个人。自治区至少每5年，州、市（地）至少每3年，县（市、区）至少每2年召开一次民族团结进步表彰大会。

[第 48 条 · 三类政府两次相邻表彰大会的间隔上限 · 查看 Lean 形式化](新疆维吾尔自治区民族团结进步工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类政府两次相邻表彰大会的间隔上限。自治区至少每五年召开一次，州、市（地）至少每三年召开一次，县（市、区）至少每两年召开一次。 -/
inductive Article48Government where
  | region
  | prefecture
  | county

def Article48GapOK (government : Article48Government) (years : Nat) : Prop :=
  years ≤ match government with
    | .region => 5
    | .prefecture => 3
    | .county => 2

theorem countyGapMeetsOtherBounds {years : Nat} (h : Article48GapOK .county years) :
    Article48GapOK .prefecture years ∧ Article48GapOK .region years := by
  exact ⟨Nat.le_trans h (by decide : 2 ≤ 3), Nat.le_trans h (by decide : 2 ≤ 5)⟩

example : Article48GapOK .region 5 := by
  unfold Article48GapOK
  decide
example : ¬ Article48GapOK .prefecture 4 := by
  unfold Article48GapOK
  decide
```

</details>

### [新疆维吾尔自治区民用爆炸物品安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec)

索引公布日 2024-10-04，施行日 2025-01-01。

> 第三条　县级以上人民政府应当加强对民用爆炸物品安全管理工作的领导，组织、督促有关部门落实民用爆炸物品安全监督管理工作。

[第 3 条 · 县级以上人民政府职责 · 查看 Lean 形式化](新疆维吾尔自治区民用爆炸物品安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府职责。县级以上人民政府应加强领导，并组织、督促有关部门落实管理职责。 -/
def governmentDutiesMet (countyOrAbove leading organizing supervising : Bool) : Bool :=
  !countyOrAbove || (leading && organizing && supervising)

theorem organizationDoesNotDischargeSupervision :
    governmentDutiesMet true true true false = false := by decide

example : governmentDutiesMet true true true true = true := by decide
example : governmentDutiesMet true true false true = false := by decide
```

</details>

### [新疆维吾尔自治区气候资源保护和开发利用条例](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3)

索引公布日 2020-09-19，施行日 2021-01-01。

> 第十二条　气候资源探测资料实行统一汇交制度。县级以上气象主管机构所属气象台站，应当按照国家有关规定进行汇交。依法从事气候资源探测活动的组织或者个人，应当按照国家规定将上一年度气候资源探测资料及相关文档汇交至自治区气象主管机构，或者按照双方约定汇交。
> 汇交应当在每年三月底之前完成。

[第 12 条 · 依法从事气候资源探测的组织或者个人汇交上一年度资料及相关文档 · 查看 Lean 形式化](新疆维吾尔自治区气候资源保护和开发利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法从事气候资源探测的组织或者个人汇交上一年度资料及相关文档。依国家规定向自治区气象主管机构汇交或者依双方约定汇交，并于三月底前完成。 -/
def article12Submission
    (toRegionalAuthorityUnderNationalRules underAgreement : Prop)
    (completionDay aprilFirstDay : Nat) : Prop :=
  (toRegionalAuthorityUnderNationalRules ∨ underAgreement) ∧ completionDay < aprilFirstDay

theorem article12_submissionBeforeApril
    {national agreed : Prop} {day cutoff : Nat}
    (h : article12Submission national agreed day cutoff) : day < cutoff :=
  h.2

example : article12Submission False True 90 91 := by
  unfold article12Submission
  decide

example : ¬ article12Submission True True 91 91 := by
  unfold article12Submission
  decide
```

</details>

> 第十九条　气候资源保护和开发利用规划应当与有关区域规划、专项规划和产业规划相衔接，每五年修订一次。
> 编制、修订气候资源保护和开发利用规划应当进行科学性、可行性论证，并征求有关单位、专家和公众的意见。

[第 19 条 · 气候资源保护和开发利用规划的衔接、修订周期及编制修订程序 · 查看 Lean 形式化](新疆维吾尔自治区气候资源保护和开发利用条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气候资源保护和开发利用规划的衔接、修订周期及编制修订程序。规划须衔接有关区域、专项和产业规划，每五年修订一次，编制和修订须论证科学性、可行性并征求有关单位、专家和公众意见。 -/
def article19PlanningRequirements
    (yearsBetweenRevisions : Nat)
    (regionalAligned specialAligned industryAligned
      scienceReviewed feasibilityReviewed consultedUnits consultedExperts consultedPublic : Prop) : Prop :=
  yearsBetweenRevisions = 5 ∧ regionalAligned ∧ specialAligned ∧ industryAligned ∧
  scienceReviewed ∧ feasibilityReviewed ∧ consultedUnits ∧ consultedExperts ∧ consultedPublic

theorem article19_missingPublicConsultation
    {years : Nat} {regional special industry science feasible units experts publicInput : Prop}
    (missing : ¬ publicInput) :
    ¬ article19PlanningRequirements years regional special industry
      science feasible units experts publicInput :=
  fun h => missing h.2.2.2.2.2.2.2.2

example : article19PlanningRequirements 5 True True True True True True True True := by
  unfold article19PlanningRequirements
  decide

example : ¬ article19PlanningRequirements 5 True True True True True True True False := by
  unfold article19PlanningRequirements
  decide
```

</details>

### [新疆维吾尔自治区气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed)

索引公布日 2023-11-28，施行日 2024-01-01。

> 第四条　县级以上人民政府应当加强对气象灾害防御工作的组织协调，建立健全以气象灾害预警为先导的部门应急联动机制和社会响应机制，将气象灾害防御纳入本级国民经济和社会发展规划以及政府绩效考核，所需经费列入本级财政预算。

[第 4 条 · 组织协调、发展规划与财政预算 · 查看 Lean 形式化](新疆维吾尔自治区气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织协调、发展规划与财政预算。县级以上人民政府须将气象灾害防御纳入本级发展规划、绩效考核及财政预算。 -/
def planningAndBudgetComplete (inDevelopmentPlan inPerformanceReview inBudget : Bool) : Bool :=
  inDevelopmentPlan && inPerformanceReview && inBudget

theorem budget_required_even_with_planning (plan review : Bool) :
    planningAndBudgetComplete plan review false = false := by
  cases plan <;> cases review <;> decide

example : planningAndBudgetComplete true true true = true := by decide
example : planningAndBudgetComplete true true false = false := by decide
```

</details>

> 第十条　鼓励保险机构提供天气指数保险、巨灾保险等产品和服务，提高全社会抵御气象灾害风险能力。鼓励公民、法人和其他组织通过保险等方式减少气象灾害造成的损失。
> 气象主管机构应当为保险机构发展天气指数保险、巨灾保险等提供必要的技术支持。

[第 10 条 · 保险机构产品服务的支持义务 · 查看 Lean 形式化](新疆维吾尔自治区气象灾害防御条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保险机构产品服务的支持义务。气象主管机构应当为保险机构发展天气指数保险、巨灾保险等提供必要技术支持。 -/
def listedInsuranceSupportRequired
    (isInsurer developsWeatherIndex developsCatastrophe : Bool) : Bool :=
  isInsurer && (developsWeatherIndex || developsCatastrophe)

theorem catastrophe_insurance_triggers_support (developsWeatherIndex : Bool) :
    listedInsuranceSupportRequired true developsWeatherIndex true = true := by
  cases developsWeatherIndex <;> decide

example : listedInsuranceSupportRequired true true false = true := by decide
example : listedInsuranceSupportRequired false true true = false := by decide
```

</details>

### [新疆维吾尔自治区河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356)

索引公布日 2024-11-29，施行日 2024-11-29。

> 第十七条　在河道管理范围内，水域和土地的利用，应当服从河道行洪、输水、安全等要求。滩地的利用，由河道主管机关会同有关部门制定规划，报县级以上人民政府批准后实施。

[第 17 条 · 滩地利用规划 · 查看 Lean 形式化](新疆维吾尔自治区河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 滩地利用规划。由河道主管机关会同有关部门制定，报县级以上人民政府批准后实施。 -/
def shoalPlanMayImplement (preparedJointly approvedByCountyOrAbove : Bool) : Bool :=
  preparedJointly && approvedByCountyOrAbove

theorem shoalPlanMayImplement_iff (preparedJointly approvedByCountyOrAbove : Bool) :
    shoalPlanMayImplement preparedJointly approvedByCountyOrAbove = true ↔
      preparedJointly = true ∧ approvedByCountyOrAbove = true := by
  cases preparedJointly <;> cases approvedByCountyOrAbove <;> decide

example : shoalPlanMayImplement true true = true := by decide
example : shoalPlanMayImplement true false = false := by decide
```

</details>

> 第二十条　受益范围明确的堤防、护岸、水闸和排涝工程设施，河道主管机关可以向受益者收取河道工程修建维护管理费。河道工程修建维护管理费具体征收使用管理办法由自治区人民政府制定。

[第 20 条 · 河道工程修建维护管理费的收取条件 · 查看 Lean 形式化](新疆维吾尔自治区河道管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道工程修建维护管理费的收取条件。受益范围明确的堤防、护岸、水闸和排涝工程设施，河道主管机关可以向受益者收取费用。 -/
def riverFeeMayBeCollected (listedFacility benefitAreaClear payerBenefits : Bool) : Bool :=
  listedFacility && benefitAreaClear && payerBenefits

theorem riverFeeMayBeCollected_iff (listedFacility benefitAreaClear payerBenefits : Bool) :
    riverFeeMayBeCollected listedFacility benefitAreaClear payerBenefits = true ↔
      listedFacility = true ∧ benefitAreaClear = true ∧ payerBenefits = true := by
  cases listedFacility <;> cases benefitAreaClear <;> cases payerBenefits <;> decide

example : riverFeeMayBeCollected true true true = true := by decide
example : riverFeeMayBeCollected true true false = false := by decide
```

</details>

### [新疆维吾尔自治区法治宣传教育条例](https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18)

索引公布日 2021-05-27，施行日 2021-07-01。

> 第十九条　国家机关应当健全完善领导干部集体学法制度。领导干部应当带头学法、模范守法、严格执法，每季度参加一次集体学法，坚持重大决策前专题学法，把尊法学法守法用法情况作为考核领导班子和领导干部的重要内容，提高领导干部运用法治思维和法治方式深化改革、推动发展、化解矛盾、维护稳定、应对风险的能力。

[第 19 条 · 第十九条领导干部集体学法与重大决策前专题学法 · 查看 Lean 形式化](新疆维吾尔自治区法治宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条领导干部集体学法与重大决策前专题学法。用四个季度的参加次数表示集体学法要求，存在重大决策时另检查是否在决策前开展专题学法。 -/
def leadershipStudyRequirements
    (firstQuarter secondQuarter thirdQuarter fourthQuarter : Nat)
    (majorDecision priorSpecialStudy : Prop) : Prop :=
  1 ≤ firstQuarter ∧ 1 ≤ secondQuarter ∧ 1 ≤ thirdQuarter ∧ 1 ≤ fourthQuarter ∧
    (majorDecision → priorSpecialStudy)

theorem majorDecisionRequiresPriorStudy {q1 q2 q3 q4 : Nat} {major prior : Prop}
    (requirements : leadershipStudyRequirements q1 q2 q3 q4 major prior)
    (decision : major) : prior :=
  requirements.2.2.2.2 decision

example : leadershipStudyRequirements 1 1 1 1 True True := by
  unfold leadershipStudyRequirements
  decide

example : ¬ leadershipStudyRequirements 1 1 0 1 False False := by
  unfold leadershipStudyRequirements
  decide

example : ¬ leadershipStudyRequirements 1 1 1 1 True False := by
  unfold leadershipStudyRequirements
  decide
```

</details>

> 第三十六条　国家机关、人民团体、企业事业单位和其他社会组织未按照本条例规定履行法治宣传教育工作职责的，由县级以上人民政府司法行政部门提出限期整改建议；逾期不改正的，由具有管理权限的机关给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 36 条 · 第三十六条未履行普法职责后的整改与责任 · 查看 Lean 形式化](新疆维吾尔自治区法治宣传教育条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十六条未履行普法职责后的整改与责任。以未依法履行职责、逾期不改正、情节严重表示本条各项处理条件。 -/
def rectificationRecommendation (dutyFailure : Bool) : Bool :=
  dutyFailure

def publicCriticism (dutyFailure overdueUncorrected : Bool) : Bool :=
  dutyFailure && overdueUncorrected

def disciplineForSeriousFailure (dutyFailure seriousCircumstances : Bool) : Bool :=
  dutyFailure && seriousCircumstances

theorem overdueCriticismRequiresDutyFailure (failure overdue : Bool)
    (criticism : publicCriticism failure overdue = true) :
    rectificationRecommendation failure = true := by
  cases failure <;> simp_all [publicCriticism, rectificationRecommendation]

example : publicCriticism true true = true ∧
    disciplineForSeriousFailure true true = true := by decide

example : rectificationRecommendation true = true ∧
    publicCriticism true false = false ∧
    disciplineForSeriousFailure true false = false := by decide
```

</details>

### [新疆维吾尔自治区流动人口服务管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96)

索引公布日 2023-09-28，施行日 2023-10-01。

> 第十八条　流动人口居住半年以上，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以依照国家有关规定申领居住证。
> 居住证一人一证，每年签注一次。

[第 18 条 · 流动人口居住证的申领条件 · 查看 Lean 形式化](新疆维吾尔自治区流动人口服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流动人口居住证的申领条件。居住满半年，且有合法稳定就业、合法稳定住所或者连续就读之一的，可以依照国家有关规定申领。以月为单位表示半年门槛。 -/
def meetsApplicationConditions
    (months : Nat) (stableEmployment stableResidence continuousStudy : Bool) : Prop :=
  6 ≤ months ∧ (stableEmployment = true ∨ stableResidence = true ∨ continuousStudy = true)

theorem continuousStudyMeetsApplicationConditions
    (months : Nat) (stableEmployment stableResidence : Bool) (duration : 6 ≤ months) :
    meetsApplicationConditions months stableEmployment stableResidence true :=
  ⟨duration, Or.inr (Or.inr rfl)⟩

example : meetsApplicationConditions 6 false true false := by
  unfold meetsApplicationConditions
  decide

example : ¬ meetsApplicationConditions 5 true false false := by
  unfold meetsApplicationConditions
  decide

example : ¬ meetsApplicationConditions 6 false false false := by
  unfold meetsApplicationConditions
  decide
```

</details>

> 第三十条　住房和城乡建设部门应当对符合当地保障性住房申请条件的居住证持有人，依申请纳入保障性住房范围。

[第 30 条 · 住房和城乡建设部门依申请纳入保障性住房范围 · 查看 Lean 形式化](新疆维吾尔自治区流动人口服务管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住房和城乡建设部门依申请纳入保障性住房范围。持有居住证、符合当地保障性住房申请条件且已提出申请的，应当纳入保障性住房范围。 -/
def housingInclusionDuty
    (holdsPermit meetsLocalConditions submittedApplication : Bool) : Prop :=
  holdsPermit = true ∧ meetsLocalConditions = true ∧ submittedApplication = true

theorem noApplicationDoesNotTriggerHousingDuty :
    ¬ housingInclusionDuty true true false := by
  unfold housingInclusionDuty
  decide

example : housingInclusionDuty true true true := by
  unfold housingInclusionDuty
  decide

example : ¬ housingInclusionDuty true false true := by
  unfold housingInclusionDuty
  decide
```

</details>

### [新疆维吾尔自治区消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee)

索引公布日 2024-11-29，施行日 2024-11-29。

> 第四条　各级人民政府负责本行政区域内的消防工作，将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应。
> 县级以上人民政府应当将消防业务经费和公共消防设施建设经费列入本级财政预算，并根据消防工作发展需要逐步增加投入。

[第 4 条 · 第二款的本级财政预算 · 查看 Lean 形式化](新疆维吾尔自治区消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的本级财政预算。县级以上人民政府应同时将消防业务和公共消防设施建设两类经费列入本级财政预算。 -/
def fireBudgetSatisfied (countyOrAbove operationsIncluded constructionIncluded : Bool) : Bool :=
  !countyOrAbove || (operationsIncluded && constructionIncluded)

theorem missingBudgetItemFails (operationsIncluded constructionIncluded : Bool)
    (missing : operationsIncluded = false ∨ constructionIncluded = false) :
    fireBudgetSatisfied true operationsIncluded constructionIncluded = false := by
  rcases missing with h | h <;> simp [fireBudgetSatisfied, h]

example : fireBudgetSatisfied true true true = true := by decide
example : fireBudgetSatisfied true true false = false := by decide
```

</details>

> 第六十七条　县级以上人民政府对因参加火灾扑救、应急救援和处置突发事件受伤、致残或者死亡的人员，应当按照国家有关规定给予医疗、抚恤；符合烈士条件的，按照国务院《烈士褒扬条例》的规定执行。

[第 67 条 · 第一分句的医疗、抚恤适用条件 · 查看 Lean 形式化](新疆维吾尔自治区消防条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一分句的医疗、抚恤适用条件。参加火灾扑救、应急救援或突发事件处置并因此受伤、致残或死亡的，由县级以上人民政府按国家有关规定给予医疗、抚恤。 -/
def fireReliefApplies (firefighting emergencyRescue incidentResponse
    injuredFromActivity disabledFromActivity diedFromActivity : Bool) : Bool :=
  (firefighting || emergencyRescue || incidentResponse) &&
    (injuredFromActivity || disabledFromActivity || diedFromActivity)

theorem disabilityOrDeathSatisfiesOutcome (disabled died : Bool)
    (outcome : disabled = true ∨ died = true) :
    fireReliefApplies false true false false disabled died = true := by
  rcases outcome with h | h <;> simp [fireReliefApplies, h]

example : fireReliefApplies false false true false true false = true := by decide
example : fireReliefApplies true false false false false false = false := by decide
```

</details>

### [新疆维吾尔自治区涉案财物价格认定条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第七条　价格认定工作所需经费应当纳入本级预算。价格认定机构开展价格认定工作不得收取任何费用。

[第 7 条 · 价格认定工作经费和收费 · 查看 Lean 形式化](新疆维吾尔自治区涉案财物价格认定条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 价格认定工作经费和收费。所需经费纳入本级预算，价格认定机构不得收取任何费用。 -/
def Article7Compliant (inLocalBudget chargesAnyFee : Bool) : Prop :=
  inLocalBudget = true ∧ chargesAnyFee = false

theorem article7_budget_and_no_fee (inLocalBudget chargesAnyFee : Bool)
    (h : Article7Compliant inLocalBudget chargesAnyFee) :
    inLocalBudget = true ∧ chargesAnyFee = false := h

example : Article7Compliant true false := by unfold Article7Compliant; decide
example : ¬ Article7Compliant true true := by unfold Article7Compliant; decide
example : ¬ Article7Compliant false false := by unfold Article7Compliant; decide
```

</details>

> 第二十三条　提出机关或者当事人对价格认定复核决定仍有异议的，可以由提出机关自收到复核决定之日起六十日内，向作出复核决定的价格认定机构的上一级人民政府价格主管部门的价格认定机构提出复核申请。
> 对同一价格认定事项不得向已作出复核决定的价格认定机构重复提出复核，逐级提出复核次数不得超过两次。价格认定复核的具体程序和办法，按照国家有关规定执行。

[第 23 条 · 再次复核的申请条件 · 查看 Lean 形式化](新疆维吾尔自治区涉案财物价格认定条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再次复核的申请条件。提出机关或当事人仍有异议的，由提出机关在收到决定后六十日内向规定的上一级价格认定机构提出，同一事项不得向已作出复核决定的机构重复提出，逐级提出复核累计不超过两次。 -/
def Article23ReviewAllowed (objectionRemains filedByRequestingAuthority
    filedWithNextLevelInstitution sameMatterAlreadyDecidedByRecipient : Bool)
    (daysSinceReceipt priorReviewRequests : Nat) : Prop :=
  objectionRemains = true ∧ filedByRequestingAuthority = true ∧
  filedWithNextLevelInstitution = true ∧
  sameMatterAlreadyDecidedByRecipient = false ∧
  daysSinceReceipt ≤ 60 ∧ priorReviewRequests + 1 ≤ 2

theorem article23_two_prior_reviews_bar_another
    (objectionRemains filedByRequestingAuthority filedWithNextLevelInstitution
      sameMatterAlreadyDecidedByRecipient : Bool)
    (daysSinceReceipt priorReviewRequests : Nat) (hPrior : 2 ≤ priorReviewRequests) :
    ¬ Article23ReviewAllowed objectionRemains filedByRequestingAuthority
      filedWithNextLevelInstitution sameMatterAlreadyDecidedByRecipient
      daysSinceReceipt priorReviewRequests := by
  intro h
  unfold Article23ReviewAllowed at h
  have hTotal := h.2.2.2.2.2
  omega

example : Article23ReviewAllowed true true true false 60 1 := by unfold Article23ReviewAllowed; decide
example : ¬ Article23ReviewAllowed true true true false 61 1 := by unfold Article23ReviewAllowed; decide
example : ¬ Article23ReviewAllowed true true true true 60 1 := by unfold Article23ReviewAllowed; decide
```

</details>

### [新疆维吾尔自治区清真食品管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63)

索引公布日 2004-11-26，施行日 2005-01-01。

> 第八条　生产经营清真食品的企业、个体经营者向所在地县（市、区）民族事务主管部门申领清真标志牌，应当提交下列材料：
> （一）书面申请及个人身份证明；
> （二）卫生许可证和营业执照；
> （三）主要岗位操作人员基本情况和专用清真食品设备、设施的配套情况。
> 综合经营的商场、超市、集贸市场、宾馆等经营清真食品需要悬挂清真标志牌的，可以依照前款规定申领清真标志牌。

[第 8 条 · 第一款 · 查看 Lean 形式化](新疆维吾尔自治区清真食品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。申领清真标志牌应当提交所列申请材料。 -/
def completeMaterials (application identity healthLicense businessLicense staffDetails facilityDetails : Bool) : Bool :=
  application && identity && healthLicense && businessLicense && staffDetails && facilityDetails

theorem completeMaterialsIncludeLicenses (a i h b s f : Bool)
    (complete : completeMaterials a i h b s f = true) : h = true ∧ b = true := by
  cases h <;> cases b <;> simp_all [completeMaterials, Bool.and_eq_true]

example : completeMaterials true true true true true true = true := by decide
example : completeMaterials true true true true false true = false := by decide
```

</details>

> 第十九条　违反本条例的规定，对未取得清真标志牌而擅自悬挂清真标志或者标注"清真"字样从事生产经营的，由县级以上人民政府民族事务主管部门责令改正，拒不改正的，处以５００元以上２０００元以下罚款。

[第 19 条 · 全条 · 查看 Lean 形式化](新疆维吾尔自治区清真食品管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。无牌擅自悬挂标志或者标注清真字样从事生产经营的，应责令改正，拒不改正的罚款五百至二千元。 -/
def correctionRequired (hasPlaque displaysSign labelsHalal inBusiness : Bool) : Bool :=
  !hasPlaque && (displaysSign || labelsHalal) && inBusiness

def fineAllowed (hasPlaque displaysSign labelsHalal inBusiness refusedCorrection : Bool)
    (yuan : Nat) : Prop :=
  correctionRequired hasPlaque displaysSign labelsHalal inBusiness = true ∧
  refusedCorrection = true ∧ 500 ≤ yuan ∧ yuan ≤ 2000

theorem fineAtLeastFiveHundred (p d l b r : Bool) (yuan : Nat)
    (allowed : fineAllowed p d l b r yuan) : 500 ≤ yuan := allowed.2.2.1

example : fineAllowed false false true true true 2000 := by
  unfold fineAllowed
  decide
example : ¬ fineAllowed false true false true false 500 := by
  unfold fineAllowed
  decide
example : ¬ fineAllowed false true false true true 2001 := by
  unfold fineAllowed
  decide
```

</details>

### [新疆维吾尔自治区湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411)

索引公布日 2026-03-25，施行日 2026-08-15。

> 第二十九条　因违法占用、开采、开垦、填埋、排污等活动，导致湿地破坏的，违法行为人应当负责修复。违法行为人变更的，由承继其债权、债务的主体负责修复。
> 因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，由县级以上人民政府组织实施修复。

[第 29 条 · 湿地修复责任 · 查看 Lean 形式化](新疆维吾尔自治区湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地修复责任。违法造成破坏时，由违法行为人或承继主体负责；重大自然灾害或责任主体灭失、无法确定时，由县级以上人民政府组织实施修复。 -/
inductive WetlandRepairParty where
  | offender
  | successor
  | countyOrHigherGovernment
  | undetermined
  deriving DecidableEq

def wetlandRepairParty (unlawfulDamage actorChanged majorDisaster
    partyExtinct partyUnidentifiable : Bool) : WetlandRepairParty :=
  if majorDisaster || partyExtinct || partyUnidentifiable then .countyOrHigherGovernment
  else if unlawfulDamage then
    if actorChanged then .successor else .offender
  else .undetermined

theorem successor_repairs_unlawful_damage :
    wetlandRepairParty true true false false false = .successor := rfl

example : wetlandRepairParty true false false false false = .offender := rfl
example : wetlandRepairParty true true false false true ≠ .successor := by decide
```

</details>

> 第三十一条　违反本条例规定，擅自移动或者破坏重要湿地保护标志的，由县级以上人民政府林业草原等有关主管部门责令限期改正，逾期未改的，处五百元以上五千元以下罚款。

[第 31 条 · 重要湿地保护标志行政罚款 · 查看 Lean 形式化](新疆维吾尔自治区湿地保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要湿地保护标志行政罚款。擅自移动或破坏保护标志且责令限期改正后逾期未改的，罚款金额为五百元至五千元。 -/
def wetlandMarkerFine (unauthorizedMove unauthorizedDamage orderedToCorrect
    overdueUncorrected : Bool) (yuan : Nat) : Bool :=
  (unauthorizedMove || unauthorizedDamage) && orderedToCorrect &&
    overdueUncorrected && decide (500 ≤ yuan) && decide (yuan ≤ 5000)

theorem wetland_marker_fine_includes_bounds :
    wetlandMarkerFine true false true true 500 = true ∧
    wetlandMarkerFine false true true true 5000 = true := by decide

example : wetlandMarkerFine false true true true 3200 = true := by decide
example : wetlandMarkerFine true false true false 500 = false := by decide
example : wetlandMarkerFine true false true true 5001 = false := by decide
```

</details>

### [新疆维吾尔自治区爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e)

索引公布日 2026-03-25，施行日 2026-05-01。

> 第三十九条　各级人民政府应当建立爱国卫生工作监督举报制度，公开举报电话、信箱或者电子邮箱；有关单位对监督举报事项应当及时处理。
> 报刊、广播、电视、网络等媒体应当通过多种方式加强爱国卫生活动的公益宣传和舆论监督。

[第 39 条 · 各级政府公开爱国卫生举报渠道 · 查看 Lean 形式化](新疆维吾尔自治区爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级政府公开爱国卫生举报渠道。举报电话、信箱或电子邮箱公开任一项即可满足条文所列渠道要求 -/
def reportingChannelPublished (phone mailbox email : Bool) : Bool :=
  phone || mailbox || email

theorem mailChannelIfNoPhone (mailbox email : Bool) :
    reportingChannelPublished false mailbox email = true ↔
      mailbox = true ∨ email = true := by
  cases mailbox <;> cases email <;> decide

example : reportingChannelPublished false false true = true := by decide
example : reportingChannelPublished false false false = false := by decide
```

</details>

> 第四十条　对不开展爱国卫生工作或者开展爱国卫生工作不力的单位，由县级以上人民政府爱国卫生运动委员会责令限期改正；逾期不改正的，予以通报批评。

[第 40 条 · 爱国卫生工作责令改正及后续通报 · 查看 Lean 形式化](新疆维吾尔自治区爱国卫生工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生工作责令改正及后续通报。不开展或开展不力的单位应被责令限期改正，逾期未改正才予以通报批评 -/
def correctionOrderGround (noWork inadequateWork : Bool) : Bool :=
  noWork || inadequateWork

def publicCriticism (noWork inadequateWork overdueUncorrected : Bool) : Bool :=
  correctionOrderGround noWork inadequateWork && overdueUncorrected

theorem criticismRequiresGroundAndDefault (noWork inadequateWork overdueUncorrected : Bool) :
    publicCriticism noWork inadequateWork overdueUncorrected = true ↔
      (noWork = true ∨ inadequateWork = true) ∧ overdueUncorrected = true := by
  cases noWork <;> cases inadequateWork <;> cases overdueUncorrected <;> decide

example : publicCriticism false true true = true := by decide
example : publicCriticism true false false = false := by decide
```

</details>

### [新疆维吾尔自治区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5)

索引公布日 2026-05-21，施行日 2026-08-01。

> 第十四条　物业管理区域划定后需要调整的，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，由县（市、区）人民政府住房城乡建设主管部门会同街道办事处、乡镇人民政府按照本条例的规定重新划分。

[第 14 条 · 调整物业管理区域的表决 · 查看 Lean 形式化](新疆维吾尔自治区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调整物业管理区域的表决。分别核验面积和人数的参与门槛及参与表决者中的同意门槛。 -/
def adjustmentVotePasses
    (totalArea totalOwners participatingArea participatingOwners approvingArea approvingOwners : Nat) : Prop :=
  2 * totalArea ≤ 3 * participatingArea ∧
  2 * totalOwners ≤ 3 * participatingOwners ∧
  participatingArea < 2 * approvingArea ∧
  participatingOwners < 2 * approvingOwners

theorem unanimityCannotReplaceHeadcountQuorum
    (totalArea totalOwners participatingArea participatingOwners : Nat)
    (shortfall : 3 * participatingOwners < 2 * totalOwners) :
    ¬ adjustmentVotePasses totalArea totalOwners participatingArea participatingOwners
        participatingArea participatingOwners := by
  intro passed
  exact (Nat.not_le_of_lt shortfall) passed.2.1

example : adjustmentVotePasses 300 30 200 20 101 11 := by
  unfold adjustmentVotePasses
  decide
example : ¬ adjustmentVotePasses 300 30 200 20 101 10 := by
  unfold adjustmentVotePasses
  decide
```

</details>

> 第四十条　新建物业的建设单位办理商品房预售许可或者现房销售备案前，应当通过招投标的方式选聘物业服务人；投标人少于三个或者住宅规模较小的，经物业所在地的县（市、区）人民政府住房城乡建设主管部门批准，可以采用协议方式选聘物业服务人。住宅规模较小的认定标准由州、市（地）人民政府（行政公署）确定。

[第 40 条 · 新建物业协议选聘例外 · 查看 Lean 形式化](新疆维吾尔自治区物业管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建物业协议选聘例外。将主管部门批准与投标人少于三人、住宅规模较小两项替代条件合并判断。 -/
def agreementSelectionAllowed (bidderCount : Nat) (smallResidentialProject approved : Bool) : Bool :=
  approved && (decide (bidderCount < 3) || smallResidentialProject)

theorem approvalAloneInsufficientWithThreeBidders
    (bidderCount : Nat) (enoughBidders : 3 ≤ bidderCount) :
    agreementSelectionAllowed bidderCount false true = false := by
  simp [agreementSelectionAllowed, Nat.not_lt_of_ge enoughBidders]

example : agreementSelectionAllowed 3 true true = true := by decide
example : agreementSelectionAllowed 2 false false = false := by decide
```

</details>

### [新疆维吾尔自治区玛纳斯非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872)

索引公布日 2025-03-29，施行日 2025-05-01。

> 第十条　将玛纳斯史诗列入本级非物质文化遗产代表性项目名录的县级以上人民政府文化和旅游主管部门，应当组织编制本行政区域的玛纳斯非物质文化遗产保护规划。

[第 10 条 · 本级保护规划的编制 · 查看 Lean 形式化](新疆维吾尔自治区玛纳斯非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级保护规划的编制。县级以上人民政府文化和旅游主管部门将玛纳斯史诗列入本级代表性项目名录时，应当组织编制本行政区域的保护规划。 -/
def protectionPlanDuty (competentDepartmentAtOrAboveCounty listedAtOwnLevel : Bool) : Bool :=
  competentDepartmentAtOrAboveCounty && listedAtOwnLevel

theorem noPlanDutyWithoutLocalListing (competentDepartmentAtOrAboveCounty : Bool) :
    protectionPlanDuty competentDepartmentAtOrAboveCounty false = false := by
  cases competentDepartmentAtOrAboveCounty <;> rfl

example : protectionPlanDuty true true = true := by decide
example : protectionPlanDuty false true = false := by decide
```

</details>

> 第十八条　鼓励和支持公民、法人和其他组织依法开展玛纳斯非物质文化遗产的挖掘、记录、整理、研究和翻译，合理利用玛纳斯非物质文化遗产资源，开发文化产品，提供文化服务。
> 玛纳斯非物质文化遗产翻译工作应当尊重文化传统和语言特色，确保译文的真实性、准确性、完整性。

[第 18 条 · 玛纳斯非遗翻译要求 · 查看 Lean 形式化](新疆维吾尔自治区玛纳斯非物质文化遗产保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 玛纳斯非遗翻译要求。翻译应尊重文化传统和语言特色，并确保译文真实、准确、完整。 -/
def translationComplies (respectsTradition respectsLanguage authentic accurate complete : Bool) : Bool :=
  respectsTradition && respectsLanguage && authentic && accurate && complete

theorem incompleteTranslationFails (respectsTradition respectsLanguage authentic accurate : Bool) :
    translationComplies respectsTradition respectsLanguage authentic accurate false = false := by
  simp [translationComplies]

example : translationComplies true true true true true = true := by decide
example : translationComplies true false true true true = false := by decide
```

</details>

### [新疆维吾尔自治区环境保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb)

索引公布日 2018-09-21，施行日 2018-09-21。

> 第十四条　任何单位和个人有权向环境保护主管部门和其他负有环境保护监督管理职责的部门，投诉和举报污染、破坏环境的行为；经核实投诉和举报内容属实的，县、市、区人民政府可以给予奖励。
> 县级以上人民政府环境保护主管部门和其他负有环境保护监督管理职责的部门应当建立网络举报平台，公布举报电话、通信地址。

[第 14 条 · 第一款奖励裁量 · 查看 Lean 形式化](新疆维吾尔自治区环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款奖励裁量。县、市、区人民政府可对经核实属实的投诉或举报给予奖励 -/
def mayRewardEnvironmentalReport (localGovernment complaint report verified : Bool) : Bool :=
  localGovernment && (complaint || report) && verified

theorem rewardRequiresVerification (localGovernment complaint report verified : Bool)
    (allowed : mayRewardEnvironmentalReport localGovernment complaint report verified = true) :
    verified = true :=
  (Bool.and_eq_true_iff.mp allowed).2

example : mayRewardEnvironmentalReport true false true true = true := by decide
example : mayRewardEnvironmentalReport true true false false = false := by decide
```

</details>

> 第十五条　县级以上人民政府将环境保护工作纳入国民经济和社会发展规划。
> 县级以上人民政府环境保护主管部门会同有关部门，根据国家环境保护规划的要求，编制本行政区域环境保护规划，报同级人民政府批准后公布实施。
> 环境保护规划一经批准，不得擅自修改；确需修改的，应当报经原批准机关批准。

[第 15 条 · 第二、三款规划审批 · 查看 Lean 形式化](新疆维吾尔自治区环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款规划审批。本行政区域环境保护规划由同级人民政府批准后公布实施，确需修改时应取得原批准机关批准 -/
def mayModifyApprovedEnvironmentalPlan (necessary originalAuthorityApproved : Bool) : Bool :=
  necessary && originalAuthorityApproved

theorem approvedPlanCannotChangeWithoutOriginalApproval (necessary : Bool) :
    mayModifyApprovedEnvironmentalPlan necessary false = false := by
  cases necessary <;> decide

example : mayModifyApprovedEnvironmentalPlan true true = true := by decide
example : mayModifyApprovedEnvironmentalPlan true false = false := by decide
```

</details>

### [新疆维吾尔自治区畜禽屠宰管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第十二条　屠宰场所迁址新建、原址重建的，应当重新申请办理畜禽定点屠宰证书。
> 屠宰场所名称、法定代表人（负责人）发生变更的，应当在市场监督管理部门变更登记手续后的十五个工作日内，向原发证机关申请办理变更畜禽定点屠宰证书。

[第 12 条 · 证书变更申请的期限 · 查看 Lean 形式化](新疆维吾尔自治区畜禽屠宰管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证书变更申请的期限。名称或法定代表人（负责人）变更的，在市场监督管理部门办理变更登记后十五个工作日内向原发证机关申请变更证书。 -/
def changeApplicationCompliant (nameChanged representativeChanged originalIssuer : Bool)
    (workdays : Nat) : Prop :=
  (nameChanged = true ∨ representativeChanged = true) →
    originalIssuer = true ∧ workdays ≤ 15

theorem lateOrWrongIssuerFailsChangeApplication
    {nameChanged representativeChanged originalIssuer : Bool} {workdays : Nat}
    (changed : nameChanged = true ∨ representativeChanged = true)
    (defect : 15 < workdays ∨ originalIssuer = false) :
    ¬ changeApplicationCompliant nameChanged representativeChanged originalIssuer workdays := by
  intro compliant
  obtain ⟨issuer, deadline⟩ := compliant changed
  rcases defect with late | wrong
  · exact (Nat.not_lt_of_ge deadline) late
  · rw [wrong] at issuer
    contradiction

example : changeApplicationCompliant true false true 15 := by
  unfold changeApplicationCompliant
  decide

example : ¬ changeApplicationCompliant false true true 16 := by
  unfold changeApplicationCompliant
  decide
```

</details>

> 第三十七条　小型屠宰场点超出所在地州、市（地）人民政府（行政公署）规定的销售范围销售畜禽产品的，由县级以上人民政府农业农村主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款。

[第 37 条 · 超规定销售范围且逾期不改的罚款幅度 · 查看 Lean 形式化](新疆维吾尔自治区畜禽屠宰管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超规定销售范围且逾期不改的罚款幅度。小型场点超出规定销售范围并在责令限期改正后逾期不改的，罚款五千元至一万元，含两端。 -/
def salesFineWithinArticle (smallSite outsideRange uncorrectedAfterDeadline : Bool)
    (yuan : Nat) : Prop :=
  smallSite = true ∧ outsideRange = true ∧ uncorrectedAfterDeadline = true ∧
    5000 ≤ yuan ∧ yuan ≤ 10000

theorem salesFineHasLowerBound
    {smallSite outsideRange uncorrectedAfterDeadline : Bool} {yuan : Nat}
    (fine : salesFineWithinArticle smallSite outsideRange uncorrectedAfterDeadline yuan) :
    5000 ≤ yuan :=
  fine.2.2.2.1

example : salesFineWithinArticle true true true 10000 := by
  unfold salesFineWithinArticle
  decide

example : ¬ salesFineWithinArticle true true false 5000 := by
  unfold salesFineWithinArticle
  decide
```

</details>

### [新疆维吾尔自治区矿产资源勘查投入监督管理规定](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999)

索引公布日 2024-06-01，施行日 2024-06-01。

> 第六条　矿产资源勘查投入不得低于国家规定的标准。探矿权人当年度的勘查投入高于最低勘查投入标准的，高于的部分可以计入下一个勘查年度的勘查投入。

[第 6 条 · 年度勘查投入高于最低标准时可结转的金额 · 查看 Lean 形式化](新疆维吾尔自治区矿产资源勘查投入监督管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度勘查投入高于最低标准时可结转的金额。仅超过当年度最低标准的部分可以计入下一勘查年度。 -/
def CarryoverAllowed (actual minimum amount : Nat) : Prop :=
  minimum < actual ∧ amount ≤ actual - minimum

theorem carryover_iff_within_excess (actual minimum amount : Nat)
    (h : minimum < actual) :
    CarryoverAllowed actual minimum amount ↔ minimum + amount ≤ actual := by
  unfold CarryoverAllowed
  omega

example : CarryoverAllowed 120 100 20 := by unfold CarryoverAllowed; decide
example : ¬ CarryoverAllowed 120 100 21 := by unfold CarryoverAllowed; decide
```

</details>

> 第九条　探矿权人未完成最低勘查投入、拒绝接受监督检查或者弄虚作假的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，依法予以罚款并再次责令改正；拒不改正的，原发证机关依法吊销其矿产资源勘查许可证。
> 探矿权人在本条第一款的整改期限内，主动向矿业权登记管理机关申请缩减勘查面积，且缩减后勘查面积范围的勘查投入符合国家规定标准的，视为改正完成。

[第 9 条 · 第二款的缩减勘查面积视为改正完成规则 · 查看 Lean 形式化](新疆维吾尔自治区矿产资源勘查投入监督管理规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的缩减勘查面积视为改正完成规则。在整改期限内主动向矿业权登记管理机关申请缩减勘查面积，且缩减后范围的勘查投入达到国家标准。 -/
def DeemedCorrected (withinPeriod voluntary filedWithRegistrationAuthority : Bool)
    (actual revisedMinimum : Nat) : Prop :=
  withinPeriod = true ∧ voluntary = true ∧ filedWithRegistrationAuthority = true ∧
    revisedMinimum ≤ actual

theorem late_request_excludes_deemed_correction
    (voluntary filedWithRegistrationAuthority : Bool) (actual revisedMinimum : Nat) :
    ¬ DeemedCorrected false voluntary filedWithRegistrationAuthority actual revisedMinimum := by
  simp [DeemedCorrected]

example : DeemedCorrected true true true 80 80 := by unfold DeemedCorrected; decide
example : ¬ DeemedCorrected true true true 79 80 := by unfold DeemedCorrected; decide
```

</details>

### [新疆维吾尔自治区矿产资源管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4)

索引公布日 2024-11-29，施行日 2024-11-29。

> 第十七条　探矿权人有下列情况之一的，应当向自治区地质矿产主管部门办理变更勘查登记手续：
> （一）变更勘查工作范围的；
> （二）变更勘查工作对象的；
> （三）变更勘查工作阶段的；
> （四）转让探矿权或者变更探矿权人名称的。

[第 17 条 · 探矿权变更登记 · 查看 Lean 形式化](新疆维吾尔自治区矿产资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探矿权变更登记。勘查工作范围、对象、阶段变更，或者转让探矿权、变更探矿权人名称，均触发向自治区地质矿产主管部门办理变更登记的义务。 -/
def explorationChangeRegistration
    (rangeChanged objectChanged stageChanged transferred holderNameChanged : Bool) : Bool :=
  rangeChanged || objectChanged || stageChanged || transferred || holderNameChanged

theorem nameChangeRequiresRegistration (stageChanged : Bool) :
    explorationChangeRegistration false false stageChanged false true = true := by
  cases stageChanged <;> rfl

example : explorationChangeRegistration false false false true false = true := rfl
example : explorationChangeRegistration false false false false false = false := rfl
```

</details>

> 第四十五条　有下列行为之一的，没收违法所得，并处违法所得50%以下罚款；无违法所得的，处5万元以下罚款。已取得探矿权、采矿权的，吊销勘查许可证、采矿许可证：
> （一）买卖、出租或者以其他形式转让矿产资源的；
> （二）将探矿权、采矿权倒卖牟利的。

[第 45 条 · 矿产资源违法交易的罚款上限 · 查看 Lean 形式化](新疆维吾尔自治区矿产资源管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿产资源违法交易的罚款上限。对条文所列的违法交易行为，有违法所得时罚款不超过所得的百分之五十，无违法所得时不超过五万元。本模型以元为单位，仅表示罚款上限。 -/
def mineralTransactionFineWithinCap (illegalIncome fine : Nat) : Prop :=
  if illegalIncome = 0 then fine ≤ 50000 else 2 * fine ≤ illegalIncome

theorem fineAboveHalfExcluded {illegalIncome fine : Nat}
    (hasIncome : illegalIncome ≠ 0) (aboveHalf : illegalIncome < 2 * fine) :
    ¬ mineralTransactionFineWithinCap illegalIncome fine := by
  simp [mineralTransactionFineWithinCap, hasIncome, Nat.not_le.mpr aboveHalf]

example : mineralTransactionFineWithinCap 0 50000 := by
  unfold mineralTransactionFineWithinCap
  decide

example : ¬ mineralTransactionFineWithinCap 700 351 := by
  unfold mineralTransactionFineWithinCap
  decide
```

</details>

### [新疆维吾尔自治区社会信用条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd)

索引公布日 2024-04-02，施行日 2024-10-01。

> 第二十条　公共信用信息实行目录制管理。在执行全国公共信用信息基础目录的同时，地方性法规对公共信用信息纳入范围有补充规定的，自治区、州（市）人民政府发展和改革部门会同有关部门可以编制本行政区域的公共信用信息补充目录，并适时更新。
> 编制、更新公共信用信息补充目录，应当公开征求意见，报本级人民政府同意后向社会公布。州（市）人民政府发展和改革部门编制、更新的公共信用信息补充目录，还应当报自治区人民政府发展和改革部门备案。

[第 20 条 · 补充目录的编制权限与公布程序 · 查看 Lean 形式化](新疆维吾尔自治区社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补充目录的编制权限与公布程序。执行全国基础目录且地方性法规作出补充时可编制，公布需征求意见、经本级政府同意，州（市）另须备案。 -/
def supplementalCatalog (nationalCatalog localAddition publicComment approval prefecture filed : Bool) : Bool :=
  nationalCatalog && localAddition && publicComment && approval && (!prefecture || filed)

theorem prefectureCatalogRequiresFiling (filed : Bool) :
    supplementalCatalog true true true true true filed = filed := by
  rfl

example : supplementalCatalog true true true true false false = true := by decide
example : supplementalCatalog true true true true true false = false := by decide
```

</details>

> 第四十六条　除法律、法规和国家规定不可修复的失信信息外，信用主体主动纠正失信行为、消除不良影响，可在最短公示期限届满后申请信用修复。受理信用修复申请的组织应当按照规定予以修复。

[第 46 条 · 信用修复申请条件 · 查看 Lean 形式化](新疆维吾尔自治区社会信用条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用修复申请条件。主动纠正、消除影响并届满最短公示期限后可申请，排除依法不可修复的信息。 -/
def mayApplyForRepair (corrected impactRemoved minimumExpired nonrepairable : Bool) : Bool :=
  corrected && impactRemoved && minimumExpired && !nonrepairable

theorem repairExceptionControlsEligibility (nonrepairable : Bool) :
    mayApplyForRepair true true true nonrepairable = !nonrepairable := by
  rfl

example : mayApplyForRepair true true true false = true := by decide
example : mayApplyForRepair true true false false = false := by decide
```

</details>

### [新疆维吾尔自治区社会科学普及条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f)

索引公布日 2021-03-25，施行日 2021-07-01。

> 第二十九条　县级以上人民政府应当将社会科学普及公共场馆、设施的建设纳入国土空间规划，加强对现有社会科学普及公共场馆、设施的利用、维修和改造。
> 政府投资建设的社会科学普及公共场馆、设施应当免费开放，不得擅自拆除或者改变用途。鼓励有条件的单位向公众开放其社会科学普及场馆和设施。
> 鼓励、支持社会组织和个人建设社会科学普及场馆、设施，开展公益性社会科学普及活动。

[第 29 条 · 第二款政府投资场馆和设施 · 查看 Lean 形式化](新疆维吾尔自治区社会科学普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款政府投资场馆和设施。政府投资建设的社会科学普及公共场馆或设施应当免费开放，拆除和改变用途须经授权。 -/
def venueAccessCompliant
    (governmentFunded publicScienceVenueOrFacility freeAccess demolished useChanged authorized : Bool) : Bool :=
  !(governmentFunded && publicScienceVenueOrFacility) ||
    (freeAccess && (!(demolished || useChanged) || authorized))

theorem government_funded_venue_requires_free_access_and_authorization
    (freeAccess demolished useChanged authorized : Bool) :
    venueAccessCompliant true true freeAccess demolished useChanged authorized =
      (freeAccess && (!(demolished || useChanged) || authorized)) := rfl

example : venueAccessCompliant true true true false true true = true := by decide
example : venueAccessCompliant true true true true false false = false := by decide
example : venueAccessCompliant true true false false false true = false := by decide
```

</details>

> 第三十七条　鼓励和支持公民、法人和其他组织对社会科学普及事业进行捐赠。
> 任何单位和个人不得侵占、截留、克扣、挪用社会科学普及经费以及公民、法人和其他组织资助、捐赠用于社会科学普及事业的款物。
> 对捐赠款物用于社会科学普及事业或者投资建设社会科学普及场馆、设施的，依法享受有关优惠政策。

[第 37 条 · 第三款优惠政策适用条件 · 查看 Lean 形式化](新疆维吾尔自治区社会科学普及条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款优惠政策适用条件。捐赠款物用于社会科学普及事业，或者投资建设社会科学普及场馆、设施的，依法享受有关优惠政策。 -/
def qualifiesForPreferentialPolicy (donationUsedForPublicScience facilityConstructionInvestment : Bool) : Bool :=
  donationUsedForPublicScience || facilityConstructionInvestment

theorem either_qualifying_use_triggers_preferential_policy
    (donationUsedForPublicScience facilityConstructionInvestment : Bool) :
    qualifiesForPreferentialPolicy donationUsedForPublicScience facilityConstructionInvestment = true ↔
      donationUsedForPublicScience = true ∨ facilityConstructionInvestment = true := by
  cases donationUsedForPublicScience <;> cases facilityConstructionInvestment <;> decide

example : qualifiesForPreferentialPolicy true false = true := by decide
example : qualifiesForPreferentialPolicy false true = true := by decide
example : qualifiesForPreferentialPolicy false false = false := by decide
```

</details>

### [新疆维吾尔自治区禁毒条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38)

索引公布日 2024-10-05，施行日 2025-01-01。

> 第四条　县级以上人民政府应当将禁毒工作纳入国民经济和社会发展规划，所需经费列入本级财政预算。
> 乡镇人民政府、街道办事处根据禁毒工作需要明确禁毒工作的机构和人员，并依法做好禁毒宣传教育、社区戒毒和社区康复、社会面吸毒人员的服务管理等工作。
> 村民委员会、居民委员会应当协助做好禁毒相关工作，并根据工作需要确定禁毒联络员。

[第 4 条 · 第一款，县级以上人民政府发展规划与财政预算 · 查看 Lean 形式化](新疆维吾尔自治区禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，县级以上人民政府发展规划与财政预算。县级以上人民政府应当纳入发展规划并将经费列入本级财政预算。 -/
def article4MeetsPlanningAndBudget (inPlan inOwnBudget : Bool) : Bool :=
  inPlan && inOwnBudget

theorem article4_missing_budget (inPlan : Bool) :
    article4MeetsPlanningAndBudget inPlan false = false := by
  simp [article4MeetsPlanningAndBudget]

example : article4MeetsPlanningAndBudget true true = true := by decide
example : article4MeetsPlanningAndBudget true false = false := by decide
```

</details>

> 第十二条　县级以上人民政府教育行政部门应当将禁毒知识纳入教育、教学内容，指导和督促学校开展毒品预防教育工作；推进青少年毒品预防教育数字化平台应用，加强毒品预防教育师资队伍建设。学校应当针对不同年龄阶段学生的心理特点和认知规律，组织开展禁毒教育活动。
> 公安、司法行政、卫生健康、市场监督管理等部门应当协助教育行政部门和学校开展禁毒宣传教育。

[第 12 条 · 第一款，教育行政部门的教育、教学内容和学校工作指导 · 查看 Lean 形式化](新疆维吾尔自治区禁毒条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，教育行政部门的教育、教学内容和学校工作指导。县级以上人民政府教育行政部门须纳入教育教学内容，并指导和督促学校开展预防教育。 -/
def article12MeetsContentAndGuidance (included guided supervised : Bool) : Bool :=
  included && guided && supervised

theorem article12_supervision_required (included guided : Bool) :
    article12MeetsContentAndGuidance included guided false = false := by
  simp [article12MeetsContentAndGuidance]

example : article12MeetsContentAndGuidance true true true = true := by decide
example : article12MeetsContentAndGuidance true true false = false := by decide
```

</details>

### [新疆维吾尔自治区科学技术协会条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706)

索引公布日 2024-06-06，施行日 2024-07-01。

> 第七条　县级以上人民政府应当将科协工作经费列入本级财政预算，并及时、足额拨付。
> 县（市、区）人民政府应当为乡镇（街道）设立的科协基层组织提供必要的经费保障，确保其正常开展工作。

[第 7 条 · 第一款县级以上人民政府的科协工作经费义务 · 查看 Lean 形式化](新疆维吾尔自治区科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款县级以上人民政府的科协工作经费义务。本级预算、拨付及时和拨付足额三项均须满足。 -/
abbrev FundingCompliant (inLocalBudget paidOnTime : Bool) (due paid : Nat) : Prop :=
  inLocalBudget = true ∧ paidOnTime = true ∧ due ≤ paid

theorem late_payment_fails (inLocalBudget : Bool) (due paid : Nat) :
    ¬ FundingCompliant inLocalBudget false due paid := by
  simp [FundingCompliant]

example : FundingCompliant true true 100 100 := by decide
example : ¬ FundingCompliant true true 100 99 := by decide
```

</details>

> 第二十一条　县级以上人民政府应当将科学技术普及场馆、科学技术普及设施等建设纳入国土空间规划，保障政府投资建设的科学技术普及场馆、科学技术普及设施正常运行，支持社会力量投资建设科学技术普及场馆、科学技术普及设施。
> 县级以上人民政府投资建设的科学技术普及场馆、科学技术普及设施依法交由科协管理的，应当按照国家有关规定向公众免费开放。

[第 21 条 · 第二款政府投资建设的科普场馆、设施 · 查看 Lean 形式化](新疆维吾尔自治区科学技术协会条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款政府投资建设的科普场馆、设施。县级以上人民政府投资建设且依法交由科协管理时，须按照国家有关规定向公众免费开放。 -/
abbrev FreeAccessCompliant (countyOrHigherInvestment lawfullyAssignedToAssociation
    openToPublicFreeUnderNationalRules : Bool) : Prop :=
  (countyOrHigherInvestment = true ∧ lawfullyAssignedToAssociation = true) →
    openToPublicFreeUnderNationalRules = true

theorem qualifying_facilities_require_free_access (freeAccess : Bool)
    (compliant : FreeAccessCompliant true true freeAccess) : freeAccess = true :=
  compliant ⟨rfl, rfl⟩

example : FreeAccessCompliant true true true := by decide
example : ¬ FreeAccessCompliant true true false := by decide
```

</details>

### [新疆维吾尔自治区科学技术普及条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778)

国家库快照版本 ff8080816f21a161016f32160e5f1778。

> 第十九条　科技馆、青少年宫、青少年科技活动中心、博物馆、图书馆、文化馆（宫）应当发挥展示、传播、教育功能，面向社会开展科普活动。
> 政府投资建设的科普场馆、设施应当常年面向公众开放，并逐步实行免费。对学生、军人、老年人和残疾人免费；运行经费困难的，本级财政应当给予补贴。
> 政府投资建设的科普场馆、设施，不得擅自改作他用。

[第 19 条 · 第二款 · 查看 Lean 形式化](新疆维吾尔自治区科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。政府投资科普场馆对列明群体免费，运行经费困难时由本级财政补贴。 -/
def Art19FreeAdmission (governmentFunded student soldier older disabled : Bool) : Bool :=
  governmentFunded && (student || soldier || older || disabled)

def Art19FiscalSubsidy (governmentFunded financialDifficulty : Bool) : Bool :=
  governmentFunded && financialDifficulty

theorem freeAndSubsidizedForListedVisitor (student soldier older disabled : Bool)
    (listed : (student || soldier || older || disabled) = true) :
    Art19FreeAdmission true student soldier older disabled = true ∧
    Art19FiscalSubsidy true true = true := by
  simp [Art19FreeAdmission, Art19FiscalSubsidy, listed]

example : Art19FreeAdmission true false false true false = true ∧
    Art19FiscalSubsidy true true = true := by decide
example : Art19FreeAdmission false true false false false = false ∧
    Art19FiscalSubsidy true false = false := by decide
```

</details>

> 第二十七条　县级以上人民政府应当将科普场馆、设施建设纳入本行政区域城乡建设规划和基本建设计划，保证建设资金投入；对现有科普场馆、设施应当加强利用、维修和改造。
> 因国家建设确需拆迁科普场馆和设施的，应当予以重建。重建科普场馆和设施的选址，应当方便公众参与科普活动；重建的规模、标准不得低于拆迁前原有场馆和设施的规模、标准。
> 鼓励和支持社会力量投资兴建科普场馆、设施。

[第 27 条 · 第二款重建要求 · 查看 Lean 形式化](新疆维吾尔自治区科学技术普及条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款重建要求。因国家建设确需拆迁时应予重建，选址应方便公众，规模和标准分别不得低于原有水平。 -/
def Art27RebuildCompliant (nationalConstruction necessaryDemolition rebuilt accessible : Bool)
    (oldSize newSize oldStandard newStandard : Nat) : Prop :=
  nationalConstruction = true ∧ necessaryDemolition = true →
    rebuilt = true ∧ accessible = true ∧ oldSize ≤ newSize ∧ oldStandard ≤ newStandard

theorem smallerReplacementFallsShort (rebuilt accessible : Bool)
    (oldSize newSize oldStandard newStandard : Nat) (smaller : newSize < oldSize) :
    ¬ Art27RebuildCompliant true true rebuilt accessible oldSize newSize oldStandard newStandard := by
  intro compliant
  exact Nat.not_lt_of_ge (compliant ⟨rfl, rfl⟩).2.2.1 smaller

example : Art27RebuildCompliant true true true true 3 3 2 4 := by
  intro _
  decide
example : ¬ Art27RebuildCompliant true true true true 3 2 2 4 :=
  smallerReplacementFallsShort true true 3 2 2 4 (by decide)
```

</details>

### [新疆维吾尔自治区粮食安全保障条例](https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda)

索引公布日 2022-10-10，施行日 2022-11-01。

> 第二十三条　地方政府储备粮管理费用按粮权属性由同级人民政府承担。县级以上人民政府应当建立和完善本级人民政府粮食储备运营管理制度，建立储备管理费用动态调整机制。
> 地方政府储备粮因不可抗力造成损失的，由粮权所属人民政府按规定予以核销。

[第 23 条 · 地方政府储备粮损失核销 · 查看 Lean 形式化](新疆维吾尔自治区粮食安全保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府储备粮损失核销。地方政府储备粮因不可抗力造成损失的，由粮权所属人民政府按规定核销。 -/
def reserveLossWriteoff (ownershipGovernment actingGovernment : Nat)
    (forceMajeureCausedLoss followsRules : Prop) : Prop :=
  forceMajeureCausedLoss ∧ followsRules ∧ actingGovernment = ownershipGovernment

theorem writeoffRequiresOwnershipGovernment {owner actor : Nat} {cause rules : Prop}
    (h : reserveLossWriteoff owner actor cause rules) : actor = owner :=
  h.2.2

example : reserveLossWriteoff 3 3 True True := ⟨True.intro, True.intro, rfl⟩

example : ¬ reserveLossWriteoff 3 4 True True := by
  simp [reserveLossWriteoff]
```

</details>

> 第二十七条　从事收购、加工、批发销售的粮食企业应当保持不少于上年度日均经营量五倍的粮食库存，批发销售的个体工商户和销售粮食的大型超市应当保持不少于上年度日均经营量三倍的粮食库存。
> 特定情形下，由自治区粮食和储备行政管理部门提出粮食企业实行最低、最高库存量的标准和具体实施时间，报自治区人民政府批准后向社会公布并实施。

[第 27 条 · 粮食经营主体的常规库存下限 · 查看 Lean 形式化](新疆维吾尔自治区粮食安全保障条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 粮食经营主体的常规库存下限。从事收购、加工、批发销售的粮食企业适用上年度日均经营量五倍的库存下限，批发销售个体工商户和销售粮食的大型超市适用三倍下限。 -/
inductive GrainStockOperator where
  | grainEnterprise
  | wholesaleIndividual
  | largeSupermarket

def regularGrainStock (operator : GrainStockOperator) (daily stock : Nat) : Prop :=
  match operator with
  | .grainEnterprise => 5 * daily ≤ stock
  | .wholesaleIndividual | .largeSupermarket => 3 * daily ≤ stock

theorem enterpriseStockMeetsRetailThreshold {daily stock : Nat}
    (h : regularGrainStock .grainEnterprise daily stock) :
    regularGrainStock .wholesaleIndividual daily stock ∧
    regularGrainStock .largeSupermarket daily stock := by
  change 5 * daily ≤ stock at h
  change 3 * daily ≤ stock ∧ 3 * daily ≤ stock
  have smaller : 3 * daily ≤ 5 * daily := Nat.mul_le_mul_right daily (by decide)
  exact ⟨Nat.le_trans smaller h, Nat.le_trans smaller h⟩

example : regularGrainStock .largeSupermarket 10 30 := by
  change 3 * 10 ≤ 30
  decide

example : ¬ regularGrainStock .grainEnterprise 10 49 := by
  change ¬ 5 * 10 ≤ 49
  decide
```

</details>

### [新疆维吾尔自治区红十字会条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c)

索引公布日 2023-11-27，施行日 2023-11-27。

> 第十二条　县级以上红十字会开展公开募捐，应当依法向同级民政部门申领公开募捐资格证书、制定募捐方案，并在开展募捐活动前报同级民政部门备案。
> 县级以上红十字会可以授权红十字会基层组织协助开展募捐和接受捐赠工作。
> 县级以上红十字会应当充分、高效使用捐赠财产，开展人道救助工作所产生的实际成本，可以通过捐赠协议、公告等方式向捐赠人事前明示，按照有关规定据实列支。

[第 12 条 · 县级以上红十字会公开募捐 · 查看 Lean 形式化](新疆维吾尔自治区红十字会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上红十字会公开募捐。公开募捐须具备同级民政部门的资格证书、募捐方案和活动前同级备案。 -/
def publicFundraisingReady (certificateFromPeerCivilAffairs plan priorFilingWithPeerCivilAffairs : Bool) : Bool :=
  certificateFromPeerCivilAffairs && plan && priorFilingWithPeerCivilAffairs

theorem publicFundraisingRequiresPriorFiling (certificate plan : Bool) :
    publicFundraisingReady certificate plan false = false := by
  cases certificate <;> cases plan <;> decide

example : publicFundraisingReady true true true = true := by decide
example : publicFundraisingReady true true false = false := by decide
```

</details>

> 第十三条　县级以上红十字会应当建立健全财务管理制度，将财政拨款资金和社会捐赠资金、会员会费等分别设置专项账户核算管理，专款专用。
> 县级以上红十字会应当依法依规对财产的收入和使用情况进行监督，及时向社会公布，并依法接受审计等部门监督和社会监督；红十字会接受社会捐赠及其使用情况，还应当依法接受民政部门的监督。

[第 13 条 · 县级以上红十字会专项账户 · 查看 Lean 形式化](新疆维吾尔自治区红十字会条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上红十字会专项账户。财政拨款、社会捐赠与会员会费须分别设置专项账户核算管理，并专款专用。 -/
def specialAccountCompliance (fiscalDonationSeparate fiscalDuesSeparate donationDuesSeparate dedicatedUse : Bool) : Bool :=
  fiscalDonationSeparate && fiscalDuesSeparate && donationDuesSeparate && dedicatedUse

theorem separateAccountsRequireDedicatedUse :
    specialAccountCompliance true true true false = false := by decide

example : specialAccountCompliance true true true true = true := by decide
example : specialAccountCompliance true false true true = false := by decide
```

</details>

### [新疆维吾尔自治区统计管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529)

施行日 1997-11-09。

> 第五条　从事统计工作的统计人员应当取得国家统一规定的统计专业技术任职
> 资格；未取得
> 任职资格的，经所在地人民政府统计机构考核合格，并取得统计人员岗位证书后，方可从事
> 统计工作。
> 统计机构应当加强对统计人员的统计法律、统计业务培训。

[第 5 条 · 第一款 · 查看 Lean 形式化](新疆维吾尔自治区统计管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。统计专业技术任职资格与替代条件 -/
def mayDoStatistics (qualified assessed certified : Bool) : Bool :=
  qualified || (assessed && certified)

theorem unqualifiedNeedsAssessmentAndCertificate (assessed certified : Bool) :
    mayDoStatistics false assessed certified = true ↔
      assessed = true ∧ certified = true := by
  cases assessed <;> cases certified <;> simp [mayDoStatistics]

example : mayDoStatistics false true true = true := by decide
example : mayDoStatistics false true false = false := by decide
example : mayDoStatistics true false false = true := by decide
```

</details>

> 第十一条　自治区人民政府统计机构依照国家规定，定期公布统计资料。
> 县级以上人民政府及其各部门、各单位公布统计资料，应当由其统计机构或者统计负责人核
> 定，并依照国家规定的程序报请审批。
> 县级以上人民政府的统计资料应当以本级统计机构提供的统计资料为准。

[第 11 条 · 第二款 · 查看 Lean 形式化](新疆维吾尔自治区统计管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。县级以上人民政府及其部门、单位公布统计资料前的核定与报批 -/
def releaseProcedureComplete (verifiedByOffice verifiedByOfficer submitted : Bool) :
    Bool :=
  (verifiedByOffice || verifiedByOfficer) && submitted

theorem releaseRequiresVerificationAndSubmission
    (verifiedByOffice verifiedByOfficer submitted : Bool) :
    releaseProcedureComplete verifiedByOffice verifiedByOfficer submitted = true ↔
      (verifiedByOffice = true ∨ verifiedByOfficer = true) ∧ submitted = true := by
  cases verifiedByOffice <;> cases verifiedByOfficer <;> cases submitted <;>
    simp [releaseProcedureComplete]

example : releaseProcedureComplete false true true = true := by decide
example : releaseProcedureComplete true false false = false := by decide
```

</details>

### [新疆维吾尔自治区维吾尔木卡姆艺术保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2)

施行日 2010-10-01，2010年7月28日通过的归档文本，机关简称按题头和会议说明核对。

> 第十五条　在木卡姆艺术表现形态丰富完整、特色鲜明、有广泛群众基础的特定区域，可以设立木卡姆艺术生态保护区，实行整体性保护。

[第 15 条 · 生态保护区设立条件 · 查看 Lean 形式化](新疆维吾尔自治区维吾尔木卡姆艺术保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护区设立条件。以丰富完整、特色鲜明和广泛群众基础三个事实为设立条件 -/
def ecologicalZoneEligible (richAndComplete distinctive broadPublicSupport : Bool) : Bool :=
  richAndComplete && distinctive && broadPublicSupport

theorem noEcologicalZoneWithoutPublicSupport (richAndComplete distinctive : Bool) :
    ecologicalZoneEligible richAndComplete distinctive false = false := by
  simp [ecologicalZoneEligible]

example : ecologicalZoneEligible true true true = true := by decide
example : ecologicalZoneEligible true false true = false := by decide
```

</details>

> 第二十一条　违反本条例第十九条第一款规定的，由县级以上人民政府文化行政主管部门处以5000元以上50000元以下罚款；有违法所得的，没收违法所得；造成损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。

[第 21 条 · 违反第十九条第一款的罚款及没收 · 查看 Lean 形式化](新疆维吾尔自治区维吾尔木卡姆艺术保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十九条第一款的罚款及没收。罚款范围含上下限，有违法所得时另行没收 -/
def article21FineWithinRange (violatesArticle19Paragraph1 : Prop) (fineYuan : Nat) : Prop :=
  violatesArticle19Paragraph1 ∧ 5000 ≤ fineYuan ∧ fineYuan ≤ 50000

def article21ConfiscationRequired (violatesArticle19Paragraph1 hasIllegalProceeds : Prop) :
    Prop :=
  violatesArticle19Paragraph1 ∧ hasIllegalProceeds

theorem fineAndConfiscationWithIllegalProceeds (violation proceeds : Prop) (fineYuan : Nat)
    (hViolation : violation) (hProceeds : proceeds)
    (hMinimum : 5000 ≤ fineYuan) (hMaximum : fineYuan ≤ 50000) :
    article21FineWithinRange violation fineYuan ∧
      article21ConfiscationRequired violation proceeds :=
  ⟨⟨hViolation, hMinimum, hMaximum⟩, ⟨hViolation, hProceeds⟩⟩

example : article21FineWithinRange True 5000 := by
  unfold article21FineWithinRange
  decide

example : ¬ article21FineWithinRange True 50001 := by
  unfold article21FineWithinRange
  decide

example : ¬ article21ConfiscationRequired True False := by
  unfold article21ConfiscationRequired
  decide
```

</details>

### [新疆维吾尔自治区网络文明建设条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0)

索引公布日 2025-10-15，施行日 2026-01-01。

> 第十一条　国家机关、企业事业单位、社会团体和其他组织应当将网络文明教育纳入任职培训和岗位培训内容，加强对工作人员的培训培养。
> 教育行政部门、学校和其他教育机构应当将网络文明教育纳入素质教育内容，开展形式多样的网络文明教育实践活动，提升青少年学生的网络文明素养。

[第 11 条 · 第一款，任职培训与岗位培训 · 查看 Lean 形式化](新疆维吾尔自治区网络文明建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，任职培训与岗位培训。适用组织须将网络文明教育同时纳入任职培训和岗位培训。 -/
def trainingInclusion (appointmentTraining postTraining : Bool) : Bool :=
  appointmentTraining && postTraining

theorem missing_post_training_fails (appointmentTraining : Bool) :
    trainingInclusion appointmentTraining false = false := by
  cases appointmentTraining <;> rfl

example : trainingInclusion true true = true := rfl
example : trainingInclusion true false = false := rfl
```

</details>

> 第二十一条　国家机关、事业单位、群团组织等通过互联网政务应用发布信息的，应当确保发布信息内容的权威性、真实性和准确性。

[第 21 条 · 政务应用发布信息的内容要求 · 查看 Lean 形式化](新疆维吾尔自治区网络文明建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务应用发布信息的内容要求。政务应用发布信息须同时具备权威性、真实性和准确性。 -/
def officialReleaseContent (authoritative truthful accurate : Bool) : Bool :=
  authoritative && truthful && accurate

theorem inaccurate_official_release_fails (authoritative truthful : Bool) :
    officialReleaseContent authoritative truthful false = false := by
  cases authoritative <;> cases truthful <;> rfl

example : officialReleaseContent true true true = true := rfl
example : officialReleaseContent true true false = false := rfl
```

</details>

### [新疆维吾尔自治区老年人权益保障条例](https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b)

索引公布日 2022-08-12，施行日 2022-09-01。

> 第十四条　家庭成员应当关心老年人的精神需求，关注老年人的心理健康。
> 对委托他人照料或者入住养老机构的老年人，赡养人应当定期看望。赡养人连续三个月未看望的，受委托的照料人或者养老机构可以向赡养人所在单位、居住地的村民委员会、居民委员会提出建议，收到建议的单位、村民委员会、居民委员会应当在五个工作日内督促赡养人前往看望。

[第 14 条 · 受托照料或者入住养老机构的老年人的探望督促 · 查看 Lean 形式化](新疆维吾尔自治区老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受托照料或者入住养老机构的老年人的探望督促。连续三个月未看望时，受托照料人或养老机构可提出建议。收到建议的相应单位或村居委员会须在五个工作日内督促。 -/
def maySuggestVisit (entrustedCare residentialCare : Bool) (monthsWithoutVisit : Nat) : Prop :=
  (entrustedCare = true ∨ residentialCare = true) ∧ 3 ≤ monthsWithoutVisit

def visitUrgingTimely (receivedSuggestion : Bool) (workingDays : Nat) : Prop :=
  receivedSuggestion = true → workingDays ≤ 5

theorem visitUrgingWithinFiveWorkingDays (days : Nat)
    (timely : visitUrgingTimely true days) : days ≤ 5 :=
  timely rfl

example : maySuggestVisit false true 3 := by unfold maySuggestVisit; decide
example : ¬ maySuggestVisit true false 2 := by unfold maySuggestVisit; decide
example : visitUrgingTimely true 5 := by unfold visitUrgingTimely; decide
example : ¬ visitUrgingTimely true 6 := by unfold visitUrgingTimely; decide
```

</details>

> 第二十四条　具有自治区户籍，年满八十周岁的老年人可享受高龄津贴。
> 自治区根据全区经济发展状况，适时调整高龄津贴发放标准。州、市（地）人民政府（行政公署）根据本行政区域经济社会发展水平，在不低于自治区高龄津贴发放标准的前提下，可以适当提高本行政区域高龄津贴发放标准。

[第 24 条 · 高龄津贴资格和地方提高标准 · 查看 Lean 形式化](新疆维吾尔自治区老年人权益保障条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高龄津贴资格和地方提高标准。自治区户籍的老年人年满八十周岁可享受高龄津贴。地方提高本行政区域标准时不得低于自治区标准。 -/
def qualifiesForAllowance (hasRegionalHouseholdRegistration : Bool) (age : Nat) : Prop :=
  hasRegionalHouseholdRegistration = true ∧ 80 ≤ age

def meetsRegionalAllowanceFloor (regionalStandard localStandard : Nat) : Prop :=
  regionalStandard ≤ localStandard

theorem allowanceRequiresAgeEighty (registered : Bool) (age : Nat)
    (eligible : qualifiesForAllowance registered age) : 80 ≤ age :=
  eligible.2

example : qualifiesForAllowance true 80 := by unfold qualifiesForAllowance; decide
example : ¬ qualifiesForAllowance false 81 := by unfold qualifiesForAllowance; decide
example : meetsRegionalAllowanceFloor 100 100 := by unfold meetsRegionalAllowanceFloor; decide
example : ¬ meetsRegionalAllowanceFloor 100 99 := by unfold meetsRegionalAllowanceFloor; decide
```

</details>

### [新疆维吾尔自治区职工代表大会条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十七条　职工代表由职工民主选举产生，选举应有本选举单位三分之二以上职工参加方为有效，被选举人应获得全体职工半数以上赞成票方可当选为职工代表。
> 大型企业事业单位、社会组织的职工代表，应由所属分公司、分厂、车间以及其他分支机构的职工代表大会或职工大会在其职工代表或职工中推选产生。

[第 17 条 · 第一款职工民主选举的票数门槛 · 查看 Lean 形式化](新疆维吾尔自治区职工代表大会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款职工民主选举的票数门槛。本选举单位至少三分之二的职工参加，候选人的赞成票至少达到全体职工的一半。 -/
def electionThresholds (employees participants approvals : Nat) : Prop :=
  0 < employees ∧ approvals ≤ participants ∧ participants ≤ employees ∧
    2 * employees ≤ 3 * participants ∧ employees ≤ 2 * approvals

theorem election_thresholds_met (employees participants approvals : Nat)
    (population : 0 < employees) (votes : approvals ≤ participants)
    (attendance : participants ≤ employees)
    (quorum : 2 * employees ≤ 3 * participants)
    (support : employees ≤ 2 * approvals) :
    electionThresholds employees participants approvals :=
  ⟨population, votes, attendance, quorum, support⟩

example : electionThresholds 12 8 6 := by unfold electionThresholds; decide
example : ¬ electionThresholds 12 7 6 := by unfold electionThresholds; decide
example : ¬ electionThresholds 12 8 5 := by unfold electionThresholds; decide
```

</details>

> 第三十条　职工代表大会审议决定重大事项和进行选举表决时，应当采取无记名投票方式，并以获得全体职工代表过半数赞成票为通过。

[第 30 条 · 重大事项及选举表决的通过条件 · 查看 Lean 形式化](新疆维吾尔自治区职工代表大会条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项及选举表决的通过条件。相关表决须采取无记名投票，赞成票须超过全体职工代表半数。 -/
def votePasses (secretBallot : Bool) (representatives approvals : Nat) : Prop :=
  secretBallot = true ∧ approvals ≤ representatives ∧ representatives < 2 * approvals

theorem half_support_insufficient (secretBallot : Bool) (representatives approvals : Nat)
    (exactHalf : representatives = 2 * approvals) :
    ¬ votePasses secretBallot representatives approvals := by
  intro passed
  exact Nat.lt_irrefl representatives (exactHalf ▸ passed.2.2)

example : votePasses true 10 6 := by unfold votePasses; decide
example : ¬ votePasses true 10 5 := by unfold votePasses; decide
example : ¬ votePasses false 10 6 := by unfold votePasses; decide
```

</details>

### [新疆维吾尔自治区艾滋病防治条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6)

索引公布日 2019-07-26，施行日 2019-10-01。

> 第五条　县级以上人民政府应当将艾滋病防治工作经费列入本级财政预算，保障宣传教育、预防控制、监测检测、科学研究、关怀救助、监督管理所需的各项经费。
> 自治区人民政府应当对艾滋病流行严重地区的艾滋病防治工作给予经费补助。
> 任何单位、组织、个人不得挤占、截留、挪用艾滋病防治专项经费。
> 艾滋病流行严重地区的确定，由自治区卫生健康行政部门根据国务院卫生健康行政部门的规定公布。

[第 5 条 · 第三款专项经费管理 · 查看 Lean 形式化](新疆维吾尔自治区艾滋病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款专项经费管理。专项经费禁止挤占、截留和挪用。 -/
def violatesSpecialFundsRestriction (earmarked occupied withheld diverted : Bool) : Prop :=
  earmarked = true ∧ (occupied = true ∨ withheld = true ∨ diverted = true)

theorem violatesSpecialFundsRestriction_iff (earmarked occupied withheld diverted : Bool) :
    violatesSpecialFundsRestriction earmarked occupied withheld diverted ↔
      (earmarked && (occupied || withheld || diverted)) = true := by
  simp [violatesSpecialFundsRestriction, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : violatesSpecialFundsRestriction true false true false := by
  unfold violatesSpecialFundsRestriction
  decide

example : ¬ violatesSpecialFundsRestriction true false false false := by
  unfold violatesSpecialFundsRestriction
  decide
```

</details>

> 第八条　任何单位和个人不得歧视艾滋病病毒感染者、艾滋病病人及其家属。艾滋病病毒感染者、艾滋病病人及其家属享有的婚姻、就业、就医、入学等合法权益受法律保护。

[第 8 条 · 第一句禁止歧视 · 查看 Lean 形式化](新疆维吾尔自治区艾滋病防治条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句禁止歧视。单位和个人均不得歧视条文保护的本人及其家属。 -/
def violatesNondiscrimination (protectedPerson familyMember discriminates : Bool) : Prop :=
  (protectedPerson = true ∨ familyMember = true) ∧ discriminates = true

theorem violatesNondiscrimination_iff (protectedPerson familyMember discriminates : Bool) :
    violatesNondiscrimination protectedPerson familyMember discriminates ↔
      ((protectedPerson || familyMember) && discriminates) = true := by
  simp [violatesNondiscrimination, Bool.and_eq_true, Bool.or_eq_true]

example : violatesNondiscrimination false true true := by
  unfold violatesNondiscrimination
  decide

example : ¬ violatesNondiscrimination true false false := by
  unfold violatesNondiscrimination
  decide
```

</details>

### [新疆维吾尔自治区行政执法监督条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9)

索引公布日 2023-11-27，施行日 2024-01-01。

> 第十二条　县级以上人民政府及所属工作部门应当加强行政执法监督队伍建设，配备与行政执法监督工作相适应的行政执法监督人员。
> 行政执法监督人员应当具有法律职业资格或者熟悉有关法律、法规和规章，并具备相应工作能力。

[第 12 条 · 监督人员资格 · 查看 Lean 形式化](新疆维吾尔自治区行政执法监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督人员资格。法律职业资格或熟悉相关规范，且须具备工作能力 -/
def supervisionQualified (legalQualification familiar capable : Bool) : Bool :=
  (legalQualification || familiar) && capable

theorem supervisionQualificationNeedsAbility (legalQualification familiar : Bool) :
    supervisionQualified legalQualification familiar false = false := by
  cases legalQualification <;> cases familiar <;> decide

example : supervisionQualified false true true = true := by decide
example : supervisionQualified true true false = false := by decide
```

</details>

> 第二十八条　被监督机关应当自收到《行政执法监督意见书》之日起三十日内整改落实，并向行政执法监督机关书面报告整改落实情况。
> 被监督机关对行政执法监督意见书有异议的，可以自收到行政执法监督意见书之日起十五日内，向行政执法监督机关申请复查，行政执法监督机关应当自收到申请之日起十五日内予以复查并答复。

[第 28 条 · 整改报告和复查期限 · 查看 Lean 形式化](新疆维吾尔自治区行政执法监督条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 整改报告和复查期限。收到意见书后三十日内整改并书面报告，有异议可在十五日内申请复查 -/
def rectificationReported (daysSinceReceipt : Nat) (rectified writtenReport : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 30) && rectified && writtenReport

def reviewRequestTimely (daysSinceReceipt : Nat) (disagrees : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 15) && disagrees

theorem lateReviewFails (days : Nat) (disagrees : Bool) (h : 15 < days) :
    reviewRequestTimely days disagrees = false := by
  simp [reviewRequestTimely, Nat.not_le_of_gt h]

example : rectificationReported 30 true true = true := by decide
example : rectificationReported 30 true false = false := by decide
example : reviewRequestTimely 15 true = true := by decide
example : reviewRequestTimely 16 true = false := by decide
```

</details>

### [新疆维吾尔自治区街道人大工作条例](https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2)

索引公布日 2022-06-07，施行日 2022-06-07。

> 第四条　人大街道工作委员会设主任一名，根据工作需要设副主任一名、委员若干名，主任、副主任应当有一名专职人员，由区市人大常委会主任会议提名，区市人大常委会任免。
> 人大街道工作委员会主任或者副主任应当为区市人大代表。
> 人大街道工作委员会应当配备专职工作人员。

[第 4 条 · 工委组成 · 查看 Lean 形式化](新疆维吾尔自治区街道人大工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工委组成。主任一名，副主任至多一名，主任或副主任中至少有一名专职人员和一名区市人大代表，另配专职工作人员。 -/
def committeeComposition (chairs deputies : Nat)
    (chairFull deputyFull chairDelegate deputyDelegate dedicatedStaff : Bool) : Bool :=
  (chairs == 1) && (deputies ≤ 1) &&
    (chairFull || (deputies == 1 && deputyFull)) &&
    (chairDelegate || (deputies == 1 && deputyDelegate)) && dedicatedStaff

theorem singleChairRequirements (chairFull deputyFull chairDelegate deputyDelegate : Bool) :
    committeeComposition 1 0 chairFull deputyFull chairDelegate deputyDelegate true =
      (chairFull && chairDelegate) := by
  simp [committeeComposition]

example : committeeComposition 1 1 true false false true true = true := by decide
example : committeeComposition 1 0 true true false true true = false := by decide
```

</details>

> 第十一条　人大街道工作委员会的工作经费应当纳入街道部门预算，列入区市财政预算予以保障。街道辖区内的区市人大代表活动经费，由区市人大常委会下拨，人大街道工作委员会统筹安排，专款专用。

[第 11 条 · 预算与代表活动经费 · 查看 Lean 形式化](新疆维吾尔自治区街道人大工作条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预算与代表活动经费。工作经费同时纳入街道部门预算和区市财政预算。代表活动经费由区市人大常委会下拨、由工委统筹并专款专用。 -/
def fundingArrangements
    (streetBudget districtBudget standingCommitteeAllocation coordinated earmarked : Bool) : Bool :=
  streetBudget && districtBudget && standingCommitteeAllocation && coordinated && earmarked

theorem activityFundingRequirements (allocation coordinated earmarked : Bool) :
    fundingArrangements true true allocation coordinated earmarked =
      (allocation && coordinated && earmarked) := by
  simp [fundingArrangements]

example : fundingArrangements true true true true true = true := by decide
example : fundingArrangements true true true true false = false := by decide
```

</details>

### [新疆维吾尔自治区警务辅助人员管理条例](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85)

索引公布日 2021-09-28，施行日 2021-11-01。

> 第十七条　除法律、法规另有规定外，人民警察的配偶、直系血亲、三代以内旁系血亲以及近姻亲，不得被招聘到该人民警察同一部门，或者有直接管理、直接利害关系的岗位。

[第 17 条 · 招聘岗位的亲属回避 · 查看 Lean 形式化](新疆维吾尔自治区警务辅助人员管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招聘岗位的亲属回避。列明亲属与同一部门或直接关系岗位相结合时触发限制，法律法规另有规定的除外。 -/
def recruitmentRestricted (spouse lineal collateralWithinThree closeByMarriage sameDept directManagement directInterest legalException : Bool) : Bool :=
  (spouse || lineal || collateralWithinThree || closeByMarriage) &&
    (sameDept || directManagement || directInterest) && !legalException

theorem recruitmentRestrictionYieldsToException (a b c d e f g : Bool) :
    recruitmentRestricted a b c d e f g true = false := by
  simp [recruitmentRestricted]

example : recruitmentRestricted false false true false false true false false = true := by decide
example : recruitmentRestricted true false false false false false false false = false := by decide
```

</details>

> 第四十三条　辅警具有法律、法规规定或者合同、劳务派遣协议约定的解除劳动关系的情形，用人单位可以依法解除劳动合同或者退回劳务派遣单位。

[第 43 条 · 解除劳动关系或退回派遣单位的依据 · 查看 Lean 形式化](新疆维吾尔自治区警务辅助人员管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解除劳动关系或退回派遣单位的依据。规定或约定的解除劳动关系情形须至少存在一项，方触发本条所述依法解除或退回的处理权限。 -/
def hasTerminationGround (law regulation laborContract dispatchAgreement : Bool) : Bool :=
  law || regulation || laborContract || dispatchAgreement

theorem dispatchAgreementGroundSuffices (law regulation laborContract : Bool) :
    hasTerminationGround law regulation laborContract true = true := by
  simp [hasTerminationGround]

example : hasTerminationGround false false true false = true := by decide
example : hasTerminationGround false false false false = false := by decide
```

</details>

### [新疆维吾尔自治区计量监督管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第七条　计量检定机构自接到送检计量器具之日起，应当在15个工作日内完成检定、校准工作，确需延长时间的，应当与受检单位协商确定。

[第 7 条 · 计量检定、校准办理期限 · 查看 Lean 形式化](新疆维吾尔自治区计量监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计量检定、校准办理期限。收到送检器具后按工作日计时；超过十五个工作日须确需延长并与受检单位协商确定。 -/
def article7DeadlineSatisfied (workingDays : Nat)
    (extensionNecessary extensionAgreed : Bool) : Bool :=
  decide (workingDays ≤ 15) || (extensionNecessary && extensionAgreed)

theorem over_limit_requires_agreed_extension (days : Nat)
    (necessary agreed : Bool) (late : 15 < days) :
    article7DeadlineSatisfied days necessary agreed = (necessary && agreed) := by
  simp [article7DeadlineSatisfied, Nat.not_le_of_lt late]

example : article7DeadlineSatisfied 15 false false = true := by decide
example : article7DeadlineSatisfied 16 true true = true := by decide
example : article7DeadlineSatisfied 16 true false = false := by decide
```

</details>

> 第十五条　任何单位和个人有权对计量违法行为举报、投诉。市场监督管理部门和其他有关部门应当在接到举报、投诉之日起七个工作日内作出是否受理的决定，通知举报、投诉者；不予受理的，应向举报、投诉者说明原因，并为举报、投诉者保密。

[第 15 条 · 计量违法举报、投诉的办理 · 查看 Lean 形式化](新疆维吾尔自治区计量监督管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计量违法举报、投诉的办理。有关部门须在收到举报或投诉之日起七个工作日内作出是否受理的决定并通知；拒绝受理须说明原因，并对举报、投诉者保密。 -/
def article15ResponseSatisfied (decisionDays : Nat)
    (accepted notified reasonGiven confidential : Bool) : Bool :=
  decide (decisionDays ≤ 7) && notified && (accepted || reasonGiven) && confidential

theorem rejection_requires_explanation (days : Nat) (notified reason confidential : Bool)
    (compliant : article15ResponseSatisfied days false notified reason confidential = true) :
    reason = true := by
  cases reason <;> simp_all [article15ResponseSatisfied]

example : article15ResponseSatisfied 7 false true true true = true := by decide
example : article15ResponseSatisfied 7 false true false true = false := by decide
example : article15ResponseSatisfied 8 true true false true = false := by decide
```

</details>

### [新疆维吾尔自治区质量促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c)

索引公布日 2024-10-03，施行日 2024-11-01。

> 第四条　县级以上人民政府应当将质量促进工作纳入国民经济和社会发展规划，建立健全质量促进协调和人才培养机制，研究质量促进的重大政策，协调解决质量促进工作中的重大问题，质量促进工作经费纳入本级财政预算。

[第 4 条 · 县级以上人民政府的规划和财政预算义务 · 查看 Lean 形式化](新疆维吾尔自治区质量促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的规划和财政预算义务。质量促进工作须纳入国民经济和社会发展规划，相关工作经费须纳入本级财政预算。 -/
def article4PlanningAndBudget (inDevelopmentPlan inOwnBudget : Bool) : Bool :=
  inDevelopmentPlan && inOwnBudget

theorem article4_budgeted_iff_planned (inDevelopmentPlan : Bool) :
    article4PlanningAndBudget inDevelopmentPlan true = true ↔ inDevelopmentPlan = true := by
  cases inDevelopmentPlan <;> decide

example : article4PlanningAndBudget true true = true := by decide
example : article4PlanningAndBudget true false = false := by decide
```

</details>

> 第二十九条　县级以上人民政府及其有关部门应当在公共服务领域建立消费者满意度评价制度，健全服务质量综合评价体系，加强公共服务质量满意度结果应用。

[第 29 条 · 公共服务质量评价与结果应用 · 查看 Lean 形式化](新疆维吾尔自治区质量促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务质量评价与结果应用。县级以上人民政府及其有关部门须建立消费者满意度评价制度、健全服务质量综合评价体系，并加强满意度结果应用。 -/
def article29EvaluationDuties (satisfactionSystem comprehensiveSystem resultsApplied : Bool) : Bool :=
  satisfactionSystem && comprehensiveSystem && resultsApplied

theorem article29_requires_application (satisfactionSystem comprehensiveSystem : Bool) :
    article29EvaluationDuties satisfactionSystem comprehensiveSystem false = false := by
  cases satisfactionSystem <;> cases comprehensiveSystem <;> decide

example : article29EvaluationDuties true true true = true := by decide
example : article29EvaluationDuties true true false = false := by decide
```

</details>

### [新疆维吾尔自治区边境管理条例](https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f)

索引公布日 2022-12-08，施行日 2022-12-08。

> 第五条　自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）应当完善人防、物防、技防相结合的边境立体化、信息化、智能化防控体系建设，保障运行和维护经费，加大对边境地区交通、通信、电力、文化教育、医疗卫生等基础设施建设的投入。

[第 5 条 · 民生基础设施投入，限交通、通信、电力与文化教育四项 · 查看 Lean 形式化](新疆维吾尔自治区边境管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民生基础设施投入，限交通、通信、电力与文化教育四项。以条载主管主体为前提，核对四项民生基础设施投入是否均有增加。 -/
def civilInfrastructureInvestment (responsible road communications power education : Bool) : Bool :=
  responsible && road && communications && power && education

theorem civilInfrastructureAllIncreased :
    civilInfrastructureInvestment true true true true true = true := rfl

example : civilInfrastructureInvestment true true true true true = true := by decide
example : civilInfrastructureInvestment true true true false true = false := by decide
```

</details>

> 第十条　自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）应当扶持边境地区产业发展，支持开展边境贸易，对边境地区与邻国依法开展的经济文化交流等活动提供通关便利。

[第 10 条 · 依法开展的对邻国经济文化交流等活动 · 查看 Lean 形式化](新疆维吾尔自治区边境管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法开展的对邻国经济文化交流等活动。对来自条例所指边境地区、与邻国开展且依法进行的交流活动，相关主管主体提供通关便利。 -/
def exchangeFacilitationApplies
    (fromRelevantRegion withNeighbor economicOrCultural lawful : Bool) : Bool :=
  fromRelevantRegion && withNeighbor && economicOrCultural && lawful

theorem unlawfulExchangeOutsideScope (region neighbor category : Bool) :
    exchangeFacilitationApplies region neighbor category false = false := by
  simp [exchangeFacilitationApplies]

example : exchangeFacilitationApplies true true true true = true := by decide
example : exchangeFacilitationApplies true false true true = false := by decide
```

</details>

### [新疆维吾尔自治区道路运输条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4)

索引公布日 2025-10-15，施行日 2025-10-15。

> 第十条　班车客运、包车客运、旅游客运、公共汽车客运、巡游出租汽车客运、网络预约出租汽车客运的经营期限为四至八年。经营期限届满，需要继续经营的，应当在期满六十日前向原许可机关提出申请。

[第 10 条 · 所列六类客运的经营期限 · 查看 Lean 形式化](新疆维吾尔自治区道路运输条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列六类客运的经营期限。经营期限四至八年 -/
def validOperatingTerm (years : Nat) : Prop :=
  4 ≤ years ∧ years ≤ 8

theorem operatingTermEndpoints : validOperatingTerm 4 ∧ validOperatingTerm 8 := by
  unfold validOperatingTerm
  decide

example : validOperatingTerm 6 := by
  unfold validOperatingTerm
  decide

example : ¬ validOperatingTerm 9 := by
  unfold validOperatingTerm
  decide
```

</details>

> 第十二条　县级以上人民政府应当扶持农村道路客运发展，推进城乡客运一体化。
> 农村客运可以实行区域运营、循环运营、专线运营等方式；实行公交化运营并享受公交财政补贴和税费优惠的，应当执行城市公共汽车服务标准和票价政策。

[第 12 条 · 农村客运优惠条件下的服务与票价义务 · 查看 Lean 形式化](新疆维吾尔自治区道路运输条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村客运优惠条件下的服务与票价义务。农村客运实行公交化并同时享受公交财政补贴和税费优惠时，须执行城市公共汽车服务标准及票价政策 -/
def ruralBusCompliance (busStyle subsidy taxPreference serviceStandard farePolicy : Bool) : Prop :=
  (busStyle = true ∧ subsidy = true ∧ taxPreference = true) →
    serviceStandard = true ∧ farePolicy = true

theorem requiredUrbanBusCompliance (serviceStandard farePolicy : Bool)
    (h : ruralBusCompliance true true true serviceStandard farePolicy) :
    serviceStandard = true ∧ farePolicy = true :=
  h ⟨rfl, rfl, rfl⟩

example : ruralBusCompliance true true true true true := by
  unfold ruralBusCompliance
  decide

example : ¬ ruralBusCompliance true true true true false := by
  unfold ruralBusCompliance
  decide
```

</details>

### [新疆维吾尔自治区邮政条例](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第十四条　因实施城乡建设规划需要征收邮政营业场所、邮件处理场所的，城乡规划主管部门应当按照保障邮政普遍服务、方便用邮、就近设置和不少于原有面积的原则，重新设置邮政营业场所、邮件处理场所。
> 不符合前款规定的，不得批准征收。

[第 14 条 · 因城乡建设规划需要征收邮政营业场所或邮件处理场所 · 查看 Lean 形式化](新疆维吾尔自治区邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因城乡建设规划需要征收邮政营业场所或邮件处理场所。重设须保障普遍服务、方便用邮、就近且面积不小于原面积；不合规不得批准。 -/
def postalReplacementCompliant (universalService convenient nearby : Bool)
    (oldArea newArea : Nat) : Prop :=
  universalService = true ∧ convenient = true ∧ nearby = true ∧ oldArea ≤ newArea

theorem smallerReplacementFails (oldArea newArea : Nat) (h : newArea < oldArea) :
    ¬ postalReplacementCompliant true true true oldArea newArea := by
  intro compliant
  exact (Nat.not_le_of_lt h) compliant.2.2.2

example : postalReplacementCompliant true true true 100 100 := by unfold postalReplacementCompliant <;> decide
example : ¬ postalReplacementCompliant true true false 100 120 := by unfold postalReplacementCompliant <;> decide
```

</details>

> 第五十条　邮政企业、快递企业应当向社会公布监督电话，设置监督信箱，受理用户举报或者投诉，并自接到用户举报或者投诉之日起十日内予以答复。
> 用户对处理结果有异议的，可以向邮政管理机构申诉，邮政管理机构应当自接到申诉之日起三十日内作出答复。

[第 50 条 · 邮政企业、快递企业收到用户举报或投诉，以及邮政管理机构接到用户申诉 · 查看 Lean 形式化](新疆维吾尔自治区邮政条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邮政企业、快递企业收到用户举报或投诉，以及邮政管理机构接到用户申诉。企业收到举报或投诉后十日内答复。用户对处理结果有异议时可申诉，机构自接到申诉起三十日内答复。 -/
inductive PostalReplyStage where
  | enterpriseComplaint
  | regulatorAppeal

def postalReplyTimely (stage : PostalReplyStage) (daysSinceReceipt : Nat) : Prop :=
  match stage with
  | .enterpriseComplaint => daysSinceReceipt ≤ 10
  | .regulatorAppeal => daysSinceReceipt ≤ 30

theorem dayElevenDistinguishesReplyStages :
    postalReplyTimely .regulatorAppeal 11 ∧ ¬ postalReplyTimely .enterpriseComplaint 11 :=
  ⟨by unfold postalReplyTimely; decide, by unfold postalReplyTimely; decide⟩

example : postalReplyTimely .enterpriseComplaint 10 := by unfold postalReplyTimely <;> decide
example : ¬ postalReplyTimely .regulatorAppeal 31 := by unfold postalReplyTimely <;> decide
```

</details>

### [新疆维吾尔自治区野生植物保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4)

索引公布日 2018-09-21，施行日 2018-09-21。

> 第六条　县级以上人民政府应当加强对保护野生植物工作的领导，开展保护野生植物的宣传教育，并将保护野生植物工作经费列入本级财政预算。
> 鼓励和支持大专院校、科研单位依法开展野生植物引种驯化、栽培和开发利用的研究工作。

[第 6 条 · 第一款规定的县级以上人民政府职责 · 查看 Lean 形式化](新疆维吾尔自治区野生植物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款规定的县级以上人民政府职责。加强工作领导、开展宣传教育并将保护工作经费列入本级财政预算。 -/
def protectionDutiesMet (leadership education inLocalBudget : Prop) : Prop :=
  leadership ∧ education ∧ inLocalBudget

theorem budgetRequiredForDuties {leadership education inLocalBudget : Prop}
    (h : protectionDutiesMet leadership education inLocalBudget) : inLocalBudget :=
  h.2.2

example : protectionDutiesMet True True True := ⟨trivial, trivial, trivial⟩

example : ¬ protectionDutiesMet True True False :=
  fun h => budgetRequiredForDuties h
```

</details>

> 第九条　自治区野生植物行政主管部门应当根据野生植物资源调查结果，编制自治区野生植物资源保护发展规划，报自治区人民政府批准实施；州、市（地）、县（市）野生植物行政主管部门应当依据自治区野生植物资源保护发展规划，结合当地野生植物资源状况，编制本行政区域野生植物资源保护发展规划，报本级人民政府批准实施。

[第 9 条 · 州、市（地）、县（市）保护发展规划的编制和报批 · 查看 Lean 形式化](新疆维吾尔自治区野生植物保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、市（地）、县（市）保护发展规划的编制和报批。依据自治区规划，结合当地资源状况，并报本级人民政府批准实施。 -/
def localPlanProcedureMet (followsRegionalPlan reflectsLocalResources approvedBySameLevel : Prop) :
    Prop :=
  followsRegionalPlan ∧ reflectsLocalResources ∧ approvedBySameLevel

theorem localPlanNeedsLocalBasisAndApproval
    {followsRegionalPlan reflectsLocalResources approvedBySameLevel : Prop}
    (h : localPlanProcedureMet followsRegionalPlan reflectsLocalResources approvedBySameLevel) :
    reflectsLocalResources ∧ approvedBySameLevel :=
  h.2

example : localPlanProcedureMet True True True := ⟨trivial, trivial, trivial⟩

example : ¬ localPlanProcedureMet True True False :=
  fun h => (localPlanNeedsLocalBasisAndApproval h).2
```

</details>

### [新疆维吾尔自治区铁路安全条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4)

索引公布日 2025-10-15，施行日 2026-01-01。

> 第十三条　各级铁路护路联防工作主管部门应当明确铁路护路联防经费使用范围，强化经费监督管理，提升铁路护路联防工作保障水平。

[第 13 条 · 经费管理 · 查看 Lean 形式化](新疆维吾尔自治区铁路安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费管理。主管部门应明确经费使用范围并强化经费监督管理。 -/
def fundingAdministration (scopeDefined oversightStrengthened : Bool) : Bool :=
  scopeDefined && oversightStrengthened

theorem oversightWithoutScopeInsufficient :
    fundingAdministration false true = false := rfl

example : fundingAdministration true true = true := rfl
example : fundingAdministration true false = false := rfl
```

</details>

> 第二十四条　铁路车站规划建设应当强化与公路、机场以及城市交通的联运协同，依法落实母婴保健、无障碍环境建设、适老化改造等规定，为老幼病残孕旅客以及其他旅客安全便捷出行创造条件。

[第 24 条 · 铁路车站规划建设的联运与无障碍要求 · 查看 Lean 形式化](新疆维吾尔自治区铁路安全条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 铁路车站规划建设的联运与无障碍要求。仅提取与公路、机场及城市交通联运协同、无障碍环境建设与适老化改造要求。 -/
def stationPlanningRequirements
    (road airport urbanTransit accessibility ageFriendly : Bool) : Bool :=
  road && airport && urbanTransit && accessibility && ageFriendly

theorem missingAirportIntegration (road urbanTransit accessibility ageFriendly : Bool) :
    stationPlanningRequirements road false urbanTransit accessibility ageFriendly = false := by
  simp [stationPlanningRequirements]

example : stationPlanningRequirements true true true true true = true := rfl
example : stationPlanningRequirements true true true false true = false := rfl
```

</details>

### [新疆维吾尔自治区防范和惩治网络传播虚假信息条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed)

施行日 2016-12-10。

> 第四条　自治区从事互联网站、应用程序、即时通讯工具和手机短信息等业务的信息网络服务提供者及信息网络使用者，应当遵守宪法法律，遵守公共秩序，尊重社会公德，不得危害网络安全，不得利用网络从事危害国家安全，编造、传播虚假信息扰乱社会秩序，以及侵害他人名誉、隐私和其他合法权益等活动。

[第 4 条 · 人格权益 · 查看 Lean 形式化](新疆维吾尔自治区防范和惩治网络传播虚假信息条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人格权益。涵盖条例所列的名誉、隐私及其他合法权益。 -/
def protectedInterestInfringement (reputation privacy otherLawfulInterest : Bool) : Bool :=
  reputation || privacy || otherLawfulInterest

theorem privacyInfringementCovered (reputation otherLawfulInterest : Bool) :
    protectedInterestInfringement reputation true otherLawfulInterest = true := by
  cases reputation <;> rfl

example : protectedInterestInfringement true false false = true := rfl
example : protectedInterestInfringement false false false = false := rfl
```

</details>

> 第十六条　信息网络服务提供者，未取得相应许可，擅自从事经营性互联网信息服务，或者超出许可的项目提供服务的，由自治区通信主管部门责令限期改正，有违法所得的，没收违法所得，处违法所得三倍以上五倍以下的罚款；情节严重的，责令关闭网站。
> 违反本条例规定，未履行备案手续或者超出备案的项目提供服务的，由自治区通信主管部门责令限期改正；拒不改正的，责令关闭网站。

[第 16 条 · 违法所得罚款 · 查看 Lean 形式化](新疆维吾尔自治区防范和惩治网络传播虚假信息条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法所得罚款。对第一款所列违法行为，仅刻画有违法所得时三倍至五倍的罚款数额。 -/
def unlawfulProceedsFineInRange (proceeds fine : Nat) : Prop :=
  0 < proceeds ∧ 3 * proceeds ≤ fine ∧ fine ≤ 5 * proceeds

theorem fivefoldFineAllowed (proceeds : Nat) (positive : 0 < proceeds) :
    unlawfulProceedsFineInRange proceeds (5 * proceeds) := by
  unfold unlawfulProceedsFineInRange
  omega

example : unlawfulProceedsFineInRange 100 300 := by unfold unlawfulProceedsFineInRange; decide
example : ¬ unlawfulProceedsFineInRange 100 501 := by unfold unlawfulProceedsFineInRange; decide
```

</details>

### [新疆维吾尔自治区集体协商条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726)

索引公布日 2023-08-02，施行日 2023-09-01。

> 第十九条　用人单位和职工方产生协商代表时，可以各自确定候补协商代表一至两名。候补协商代表的产生程序、任期与协商代表相同。
> 协商代表因故不能继续参与集体协商的，由候补协商代表递补。

[第 19 条 · 第一款候补人数 · 查看 Lean 形式化](新疆维吾尔自治区集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款候补人数。双方可以各自确定一至两名候补代表，也可不设。 -/
def alternateCountComplies (selects : Bool) (count : Nat) : Prop :=
  if selects then 1 ≤ count ∧ count ≤ 2 else count = 0

theorem selectedAlternatesOutsideRange (count : Nat) (outside : count = 0 ∨ 3 ≤ count) :
    ¬ alternateCountComplies true count := by
  unfold alternateCountComplies
  simp only [if_true]
  omega

example : alternateCountComplies true 2 := by unfold alternateCountComplies; decide
example : ¬ alternateCountComplies true 3 := by unfold alternateCountComplies; decide
example : alternateCountComplies false 0 := by unfold alternateCountComplies; decide
```

</details>

> 第二十条　协商代表产生后，应当于五日内在本单位公布。
> 协商代表履行职责的期限由被代表方确定。协商代表劳动合同期限短于任期的，自动延长至任期期满。协商代表严重违反劳动纪律、用人单位规章制度或者对用人单位利益造成重大损害的，退休或者本人不愿延长劳动合同期限的除外。

[第 20 条 · 第二款劳动合同自动延长 · 查看 Lean 形式化](新疆维吾尔自治区集体协商条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款劳动合同自动延长。劳动合同期限短于代表任期且无法定例外时，合同自动延长至任期期满。 -/
def automaticExtension (contractEnd termEnd : Nat)
    (seriousDisciplineViolation seriousRulesViolation majorHarm retired declines : Bool) : Prop :=
  contractEnd < termEnd ∧ seriousDisciplineViolation = false ∧
    seriousRulesViolation = false ∧ majorHarm = false ∧ retired = false ∧ declines = false

theorem noAutomaticExtensionAtOrBeyondTerm (contractEnd termEnd : Nat)
    (discipline rules harm retired declines : Bool) (h : termEnd ≤ contractEnd) :
    ¬ automaticExtension contractEnd termEnd discipline rules harm retired declines := by
  intro extension
  exact (Nat.not_lt_of_ge h) extension.1

example : automaticExtension 6 12 false false false false false := by unfold automaticExtension; decide
example : ¬ automaticExtension 6 12 false false false false true := by unfold automaticExtension; decide
```

</details>

### [新疆维吾尔自治区非公有制企业工会条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f)

施行日 2001-05-01。

> 第八条　企业工会会员人数在25人以上的应当建立工会委员会和工会经费审查委员会。不足25人的，可以选举组织员１人，组织会员开展活动，或者由上级工会按照区域或行业组成联合工会委员会。

[第 8 条 · 企业工会达到法定人数时的组织设置 · 查看 Lean 形式化](新疆维吾尔自治区非公有制企业工会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业工会达到法定人数时的组织设置。工会会员人数达到25人时，工会委员会和工会经费审查委员会应同时设立。 -/
def UnionCommitteesSatisfied (members : Nat) (unionCommittee auditCommittee : Prop) : Prop :=
  25 ≤ members → unionCommittee ∧ auditCommittee

theorem unionCommitteesAtThreshold (members : Nat) (unionCommittee auditCommittee : Prop)
    (threshold : 25 ≤ members)
    (compliance : UnionCommitteesSatisfied members unionCommittee auditCommittee) :
    unionCommittee ∧ auditCommittee :=
  compliance threshold

example : UnionCommitteesSatisfied 25 True True := fun _ => ⟨trivial, trivial⟩
example : ¬ UnionCommitteesSatisfied 25 True False := fun h => (h (by decide)).2
```

</details>

> 第十条　企业女劳动者人数在25人以上的，设立工会女工委员会，女工委员会主任由工会女性负责人兼任，不足25人的设女工委员１人，依法维护女工利益。

[第 10 条 · 企业工会的女工代表机构设置 · 查看 Lean 形式化](新疆维吾尔自治区非公有制企业工会条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业工会的女工代表机构设置。女劳动者达到25人时设女工委员会，由工会女性负责人兼任主任。人数不足25人时设一名女工委员。 -/
def WomenRepresentationSatisfied (workers : Nat)
    (committee chairIsWomanUnionLeader : Prop) (representatives : Nat) : Prop :=
  if 25 ≤ workers then committee ∧ chairIsWomanUnionLeader else representatives = 1

theorem womenCommitteeAtThreshold (workers representatives : Nat)
    (committee chairIsWomanUnionLeader : Prop) (threshold : 25 ≤ workers)
    (compliance : WomenRepresentationSatisfied workers committee chairIsWomanUnionLeader representatives) :
    committee ∧ chairIsWomanUnionLeader := by
  simpa [WomenRepresentationSatisfied, threshold] using compliance

example : WomenRepresentationSatisfied 24 False False 1 := by
  simp [WomenRepresentationSatisfied]
example : ¬ WomenRepresentationSatisfied 25 True False 1 := by
  simp [WomenRepresentationSatisfied]
```

</details>

### [新疆维吾尔自治区预防中小学生溺水若干规定](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0)

索引公布日 2025-07-30，施行日 2025-07-30。

> 第五条　父母或者其他监护人是中小学生校外或者非教育教学期间预防溺水的第一责任人，应当对子女进行经常性预防溺水安全教育，切实履行监护责任，加强安全监管。父母或者其他监护人因外出务工等原因不能履行监护义务的，应当委托具有完全民事行为能力人代为监护。

[第 5 条 · 家长或现任监护人无法履行监护义务时的委托 · 查看 Lean 形式化](新疆维吾尔自治区预防中小学生溺水若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家长或现任监护人无法履行监护义务时的委托。需要委托具有完全民事行为能力的人代为监护 -/
def delegationSatisfied (cannotPerform delegationMade fullCivilCapacity : Bool) : Bool :=
  !cannotPerform || (delegationMade && fullCivilCapacity)

theorem incapableDelegateFailsRequirement (delegationMade : Bool) :
    delegationSatisfied true delegationMade false = false := by
  cases delegationMade <;> rfl

example : delegationSatisfied true true true = true := rfl
example : delegationSatisfied true false true = false := rfl
example : delegationSatisfied false false false = true := rfl
```

</details>

> 第九条　对在预防中小学生溺水工作中表现突出的单位和个人，依照有关规定给予表彰奖励。
> 违反本规定未履行预防中小学生溺水工作职责的，由具有管理权限的单位责令改正；造成严重后果的，对负有责任的领导人员和直接责任人员依法给予处分或者处理；应当承担法律责任的，依法追究责任。

[第 9 条 · 未履行规定职责后的责任处理 · 查看 Lean 形式化](新疆维吾尔自治区预防中小学生溺水若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未履行规定职责后的责任处理。由有管理权限的单位责令改正，造成严重后果时依法处理负有责任的领导人员和直接责任人员 -/
def correctionRequired (omittedDuty managingAuthority : Bool) : Bool :=
  omittedDuty && managingAuthority

def personnelActionRequired (omittedDuty seriousConsequence responsiblePerson : Bool) : Bool :=
  omittedDuty && seriousConsequence && responsiblePerson

theorem seriousOmissionRequiresPersonnelAction
    (omittedDuty seriousConsequence responsiblePerson : Bool)
    (hDuty : omittedDuty = true) (hSerious : seriousConsequence = true)
    (hPerson : responsiblePerson = true) :
    personnelActionRequired omittedDuty seriousConsequence responsiblePerson = true := by
  simp [personnelActionRequired, hDuty, hSerious, hPerson]

example : correctionRequired true true = true := rfl
example : personnelActionRequired true true true = true := rfl
example : personnelActionRequired true false true = false := rfl
example : personnelActionRequired true true false = false := rfl
```

</details>

### [新疆维吾尔自治区预防未成年人犯罪条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5)

索引公布日 2025-04-02，施行日 2025-06-01。

> 第二十五条　对不在学、未就业的闲散未成年人，有就学意愿的，教育行政部门、人力资源和社会保障部门应当为其接受职业教育、技能培训或者继续教育提供保障；已满十六周岁且有就业意愿的，人力资源和社会保障部门应当向其提供就业创业指导服务和职业技能培训。

[第 25 条 · 闲散未成年人就学保障及就业服务 · 查看 Lean 形式化](新疆维吾尔自治区预防未成年人犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闲散未成年人就学保障及就业服务。不在学且未就业的未成年人，有就学意愿时进入就学保障范围。已满十六周岁且有就业意愿时进入就业指导及技能培训范围。 -/
def educationSupport (inSchool employed wantsEducation : Bool) : Bool :=
  !inSchool && !employed && wantsEducation

def employmentService (inSchool employed wantsWork : Bool) (age : Nat) : Bool :=
  !inSchool && !employed && wantsWork && decide (16 ≤ age)

theorem employmentServiceAtSixteen :
    employmentService false false true 16 = true := by decide

example : employmentService false false true 15 = false := by decide
example : employmentService false true true 16 = false := by decide
example : educationSupport false false true = true := by decide
example : educationSupport true false true = false := by decide
```

</details>

> 第三十七条　专门学校（班级）应当在每个学期适时提请专门教育指导委员会对接受专门教育的未成年学生的情况进行评估。对经评估适合转回普通学校就读的，专门教育指导委员会应当向原决定机关提出书面建议，由原决定机关决定是否将未成年学生转回普通学校就读。
> 原决定机关决定将未成年学生转回普通学校的，其原所在学校不得拒绝接收；因特殊情况，不适宜转回原所在学校的，由教育行政部门安排转学。

[第 37 条 · 转回普通学校的建议及就学安排 · 查看 Lean 形式化](新疆维吾尔自治区预防未成年人犯罪条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转回普通学校的建议及就学安排。评估适合转回普通学校时应提出书面建议。原决定机关决定转回后，通常由原学校接收，特殊情况下不适宜回原学校的由教育行政部门安排转学。 -/
def writtenRecommendationRequired (assessedSuitable : Bool) : Bool :=
  assessedSuitable

def originalSchoolMustAccept (returnDecided unsuitableForOriginalSchool : Bool) : Bool :=
  returnDecided && !unsuitableForOriginalSchool

def educationAuthorityMustArrangeTransfer
    (returnDecided unsuitableForOriginalSchool : Bool) : Bool :=
  returnDecided && unsuitableForOriginalSchool

theorem exceptionRequiresTransferArrangement :
    educationAuthorityMustArrangeTransfer true true = true ∧
    originalSchoolMustAccept true true = false := by decide

example : originalSchoolMustAccept true false = true := by decide
example : educationAuthorityMustArrangeTransfer false true = false := by decide
example : writtenRecommendationRequired true = true := by decide
example : writtenRecommendationRequired false = false := by decide
```

</details>

### [新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d)

索引公布日 2018-11-30，施行日 2019-06-01。

> 第十三条　食品小作坊、小餐饮店、小食杂店实行登记管理，登记证应当载明经营者姓名、商号名称、地址、经营项目、投诉举报电话等信息，登记证有效期为三年。
> 食品摊贩实行备案管理，备案卡应当载明经营者姓名、经营项目、区域、投诉举报电话等信息，备案卡有效期为一年。
> 发放登记证、备案卡，不得收取费用。

[第 13 条 · 登记证、备案卡有效期和发放收费 · 查看 Lean 形式化](新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记证、备案卡有效期和发放收费。登记证有效期三年，备案卡有效期一年，发放均不得收费。 -/
def issuanceComplies (registration : Bool) (years fee : Nat) : Prop :=
  years = (if registration then 3 else 1) ∧ fee = 0

theorem positiveFeePreventsCompliantIssuance (registration : Bool) (years fee : Nat)
    (positive : 0 < fee) : ¬ issuanceComplies registration years fee :=
  fun compliant => Nat.ne_of_gt positive compliant.2

example : issuanceComplies true 3 0 := by unfold issuanceComplies; decide
example : ¬ issuanceComplies false 3 0 := by unfold issuanceComplies; decide
```

</details>

> 第二十二条　县（市、区）市场监督管理部门应当对收到的材料进行审查，对符合条件的，应当予以登记，并提供便捷服务，在五个工作日内核发登记证；不符合条件的，不予登记，并在五个工作日内向当事人书面说明理由。
> 需要进行现场核查的，应当自收到材料之日起二十个工作日内进行核查，符合条件的，予以登记并核发登记证。
> 县（市、区）市场监督管理部门应当将登记信息通报食品小作坊、小餐饮店、小食杂店所在地的乡（镇）人民政府或者街道办事处。

[第 22 条 · 无需现场核查且符合条件的发证时限 · 查看 Lean 形式化](新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无需现场核查且符合条件的发证时限。无需现场核查且符合条件的，市场监督管理部门应当在五个工作日内核发登记证。 -/
def ordinaryIssuanceTimely (eligible needsInspection : Bool) (days : Nat) : Prop :=
  eligible = true ∧ needsInspection = false ∧ days ≤ 5

theorem overFiveMissesOrdinaryIssuanceDeadline (eligible needsInspection : Bool)
    (days : Nat) (late : 5 < days) :
    ¬ ordinaryIssuanceTimely eligible needsInspection days :=
  fun timely => Nat.not_le_of_gt late timely.2.2

example : ordinaryIssuanceTimely true false 5 := by unfold ordinaryIssuanceTimely; decide
example : ¬ ordinaryIssuanceTimely true false 6 := by unfold ordinaryIssuanceTimely; decide
```

</details>

### [新疆维吾尔自治区高速公路条例](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e)

索引公布日 2026-07-29，施行日 2026-10-01。

> 第二十三条　经依法批准，高速公路经营者有权向通行收费高速公路的车辆收取车辆通行费。
> 除法律、法规规定免收车辆通行费的车辆外，其他通行收费高速公路的车辆应当依法交纳车辆通行费。

[第 23 条 · 第二款车辆缴费义务 · 查看 Lean 形式化](新疆维吾尔自治区高速公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款车辆缴费义务。通行收费高速公路且无法定免缴情形的车辆依法缴纳通行费。 -/
def mustPayToll (usesTolledExpressway statutoryExemption : Bool) : Bool :=
  usesTolledExpressway && !statutoryExemption

theorem statutoryExemptionBarsPaymentDuty (usesTolledExpressway : Bool) :
    mustPayToll usesTolledExpressway true = false := by
  cases usesTolledExpressway <;> rfl

example : mustPayToll true false = true := rfl
example : mustPayToll false false = false := rfl
```

</details>

> 第三十八条　高速公路管理机构应当建立健全高速公路管理档案，对高速公路、高速公路用地和高速公路附属设施调查核实、登记造册。
> 高速公路建设单位应当按照档案管理有关规定，收集、整理、保存工程资料，建立工程项目档案，在工程竣工验收合格后，按照国家有关规定办理档案资料和资产移交手续。

[第 38 条 · 第二款工程档案和资产移交 · 查看 Lean 形式化](新疆维吾尔自治区高速公路条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款工程档案和资产移交。工程竣工验收合格后，建设单位依国家规定同时办理档案资料和资产移交手续。 -/
def handoverCompliant (passedFinalAcceptance archivesTransferred assetsTransferred : Bool) : Bool :=
  !passedFinalAcceptance || (archivesTransferred && assetsTransferred)

theorem archiveTransferAloneInsufficient :
    handoverCompliant true true false = false := rfl

example : handoverCompliant true true true = true := rfl
example : handoverCompliant true false true = false := rfl
```

</details>

### [石河子经济技术开发区管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96)

国家库快照版本 2c90e5b96c128b4c016d716647002d96。

> 第十三条　开发区行政管理机构实行政务公开制度，应当将其履行职责的依据和行政许可事项、收费事项、办事程序、办理时限和服务信息等，通过公众媒体公开或者在其承办业务的场所予以公布。
> 开发区对涉及公共利益的重大事项应当举行听证。

[第 13 条 · 重大公共事项听证 · 查看 Lean 形式化](石河子经济技术开发区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大公共事项听证。事项重大且涉及公共利益时应举行听证。 -/
def hearingRequired (major publicInterest : Bool) : Bool :=
  major && publicInterest

theorem hearing_requires_both_conditions (major publicInterest : Bool) :
    hearingRequired major publicInterest = true ↔ major = true ∧ publicInterest = true := by
  cases major <;> cases publicInterest <;> decide

example : hearingRequired true true = true := by decide
example : hearingRequired true false = false := by decide
```

</details>

> 第二十三条　开发区设立综合服务窗口。在开发区设立企业的相关手续可以在综合服务窗口办理，也可委托管委会代为办理。
> 相关手续需要在市人民政府有关部门办理的，有关部门应当在规定的期限内办理，手续齐全的，应当当场予以办理。

[第 23 条 · 市级部门当场办理 · 查看 Lean 形式化](石河子经济技术开发区管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级部门当场办理。相关手续须由市政府有关部门办理且手续齐全时，应当场办理。 -/
def onTheSpotRequired (cityDepartment documentsComplete : Bool) : Bool :=
  cityDepartment && documentsComplete

theorem complete_city_procedures_processed_on_the_spot
    (cityDepartment documentsComplete : Bool) :
    onTheSpotRequired cityDepartment documentsComplete = true ↔
      cityDepartment = true ∧ documentsComplete = true := by
  cases cityDepartment <;> cases documentsComplete <;> decide

example : onTheSpotRequired true true = true := by decide
example : onTheSpotRequired true false = false := by decide
```

</details>

### [阿拉尔经济技术开发区条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4)

国家库快照版本 2c90e5b96c128b4c016d804fc6062ec4。

> 第十条　开发区财政纳入阿拉尔市财政预算管理，实行独立核算，条件成熟可以设立国库。
> 开发区财政收入，除按有关规定上缴外，应当用于开发区的基础设施建设和对引进的重大项目、企业科技进步、自主创新、人才引进等扶持鼓励。

[第 10 条 · 开发区财政收入支出 · 查看 Lean 形式化](阿拉尔经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区财政收入支出。按规定上缴的收入除外，其余用于开发区基础设施建设和规定的扶持鼓励事项。 -/
def revenueUseCompliant (remitted infrastructure designatedSupport : Bool) : Bool :=
  remitted || infrastructure || designatedSupport

theorem unremittedRevenueRequiresDesignatedUse :
    revenueUseCompliant false false false = false := rfl

example : revenueUseCompliant false true false = true := rfl
example : revenueUseCompliant false false false = false := rfl
```

</details>

> 第十九条　开发区内的企业变更、歇业或者终止经营，应当履行工商、税务等相关手续，并向管委会备案。

[第 19 条 · 开发区企业经营状态变动 · 查看 Lean 形式化](阿拉尔经济技术开发区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区企业经营状态变动。企业变更、歇业或者终止经营，须履行工商、税务等相关手续并向管委会备案。 -/
def operationChangeCompliant
    (changed suspended terminated procedures filed : Bool) : Bool :=
  !(changed || suspended || terminated) || (procedures && filed)

theorem businessChangeRequiresFiling (changed suspended terminated : Bool)
    (trigger : (changed || suspended || terminated) = true) :
    operationChangeCompliant changed suspended terminated true false = false := by
  simp [operationChangeCompliant, trigger]

example : operationChangeCompliant false true false true true = true := rfl
example : operationChangeCompliant false false true true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [中国（新疆）自由贸易试验区条例](原文/中国（新疆）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b) | 62 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L31) · [第 5 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 6 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 7 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 8 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L50) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L68) · [第 10 条 · 首项核对明列职责](条文补录17501.lean#L12) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 12 条 · 首项核对明列职责](条文补录17501.lean#L33) · [第 13 条 · 适用语境与履行义务](条文补录14424.lean#L11) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L86) · [15](中国（新疆）自由贸易试验区条例.lean#L11) · [第 16 条 · 适用语境与选择办理](条文补录14424.lean#L28) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L104) · [第 18 条 · 同句分段核对义务与义务](条文补录14415.lean#L12) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L122) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 23 条 · 地方制度与区域适用事项](条文补录41401.lean#L7) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 25 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 28 条 · 适用语境与履行义务](条文补录14424.lean#L45) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L140) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L158) · [第 31 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L176) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 33 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L194) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 36 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 37 条 · 工作措施与目标分列核对](条文补录14416.lean#L12) · [第 38 条 · 工作措施与目标分列核对](条文补录14416.lean#L31) · [第 39 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L213) · [第 40 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L231) · [第 41 条 · 单项政策用词核对](条文补录14417.lean#L10) · [第 42 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L250) · [第 43 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L7) · [第 44 条 · 首项核对政策支持](条文补录17501.lean#L96) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 46 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L268) · [第 47 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 48 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 49 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L286) · [第 50 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L304) · [第 51 条 · 建立或设立事项](条文补录14412.lean#L12) · [第 52 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L322) · [第 53 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L340) · [第 54 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 55 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L358) · [第 56 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 57 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L376) · [第 58 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L394) · [59](中国（新疆）自由贸易试验区条例.lean#L32) · [第 60 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L11) · [第 61 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 62 条 · 何时开始施行](条文补录14407.lean#L14) |
| [喀什经济开发区条例](原文/喀什经济开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录14043.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 5 条 · 同一义务下的连续要求记录](条文补录14004.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录14081.lean#L10) · [第 7 条 · 地方制度与区域适用事项](条文补录41401.lean#L24) · [第 8 条 · 职责清单中适用项目的记录](条文补录14047.lean#L12) · [第 9 条 · 有关部门协作的角色与方向](条文补录32901.lean#L9) · [第 10 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L7) · [第 11 条 · 转引依据与办理记录](条文补录14069.lean#L10) · [第 12 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L26) · [第 14 条 · 适用语境与选择办理](条文补录14128.lean#L11) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 16 条 · 地方制度与区域适用事项](条文补录41401.lean#L41) · [第 17 条 · 同一义务下的连续要求记录](条文补录14004.lean#L28) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 19 条 · 明示办理依据和办理记录](条文补录14017.lean#L12) · [第 20 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 21 条 · 适用语境与选择办理](条文补录14128.lean#L28) · [第 22 条 · 适用语境与履行义务](条文补录14128.lean#L45) · [第 23 条 · 同一义务下的连续要求记录](条文补录14004.lean#L45) · [第 24 条 · 地方制度与区域适用事项](条文补录41401.lean#L58) · [第 25 条 · 工作措施与目标分列核对](条文补录14106.lean#L12) · [第 26 条 · 适用语境与选择办理](条文补录14128.lean#L62) · [第 27 条 · 适用语境与履行义务](条文补录14128.lean#L79) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [29](喀什经济开发区条例.lean#L11) · [第 30 条 · 选择分支的明文例外](条文补录14137.lean#L12) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 32 条 · 机构身份与可选事项记录](条文补录14089.lean#L10) · [第 33 条 · 同一义务下的连续要求记录](条文补录14004.lean#L62) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [35](喀什经济开发区条例.lean#L27) · [第 36 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 38 条 · 适用语境与履行义务](条文补录14128.lean#L96) · [第 39 条 · 工作措施与目标分列核对](条文补录14106.lean#L31) · [第 40 条 · 指定主体实际经办的核对](条文补录14081.lean#L27) · [第 41 条 · 何时开始施行](条文补录14201.lean#L14) |
| [库车经济技术开发区条例](原文/库车经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L11) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14128.lean#L113) · [第 4 条 · 适用语境与履行义务](条文补录14128.lean#L130) · [第 5 条 · 列举前两项归类核对](条文补录14056.lean#L11) · [第 6 条 · 主语或事项与履行记录](条文补录14044.lean#L12) · [第 7 条 · 主语或事项与履行记录](条文补录14044.lean#L30) · [第 8 条 · 适用语境与履行义务](条文补录14128.lean#L147) · [第 9 条 · 适用语境与履行义务](条文补录14128.lean#L164) · [第 10 条 · 适用语境与履行义务](条文补录14128.lean#L181) · [第 11 条 · 适用语境与履行义务](条文补录14128.lean#L198) · [第 12 条 · 同一记录办理事项核对](条文补录14007.lean#L11) · [13](库车经济技术开发区条例.lean#L11) · [第 14 条 · 适用语境与履行义务](条文补录14128.lean#L215) · [第 15 条 · 指定主体实际经办的核对](条文补录14081.lean#L44) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 义务和选项分句分别核对](条文补录14141.lean#L12) · [第 18 条 · 适用语境与履行义务](条文补录14128.lean#L232) · [19](库车经济技术开发区条例.lean#L37) · [第 20 条 · 何时开始施行](条文补录14201.lean#L28) |
| [新疆塔城重点开发开放试验区条例](原文/新疆塔城重点开发开放试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54) | 52 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L412) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L430) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 8 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L448) · [第 9 条 · 地方制度与区域适用事项](条文补录41401.lean#L75) · [第 10 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L10) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 12 条 · 首项核对明列职责](条文补录17501.lean#L117) · [第 13 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L43) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 16 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L60) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L466) · [第 19 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [20](新疆塔城重点开发开放试验区条例.lean#L11) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L484) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L502) · [第 23 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L28) · [第 24 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L24) · [第 25 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L41) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 27 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 30 条 · 地方制度与区域适用事项](条文补录41401.lean#L92) · [第 31 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L77) · [第 32 条 · 工作措施与目标分列核对](条文补录14416.lean#L50) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L520) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 38 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 40 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 41 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L7) · [第 42 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 43 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 44 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 46 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 47 条 · 禁止分支的明文例外](条文补录14425.lean#L12) · [48](新疆塔城重点开发开放试验区条例.lean#L27) · [第 49 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 50 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L538) · [第 51 条 · 转引依据与办理记录](条文补录14411.lean#L10) · [第 52 条 · 何时开始施行](条文补录14407.lean#L28) |
| [新疆维吾尔自治区专业技术人员继续教育条例](原文/新疆维吾尔自治区专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L11) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录14059.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L28) · [第 6 条 · 机构身份与职责记录](条文补录14089.lean#L46) · [第 7 条 · 指定主体共同办理的核对](条文补录14081.lean#L61) · [第 8 条 · 职责清单中适用项目的记录](条文补录14047.lean#L29) · [第 9 条 · 列举事项的分项归属](条文补录14047.lean#L46) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [11](新疆维吾尔自治区专业技术人员继续教育条例.lean#L11) · [第 12 条 · 按项核对可选方式](条文补录14061.lean#L12) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 14 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 15 条 · 工作措施与目标分列核对](条文补录14106.lean#L50) · [第 16 条 · 指定主体实际经办的核对](条文补录14081.lean#L78) · [17](新疆维吾尔自治区专业技术人员继续教育条例.lean#L30) · [第 18 条 · 义务中的两项关联记录](条文补录14065.lean#L12) · [第 19 条 · 转引依据与办理记录](条文补录14069.lean#L42) · [第 20 条 · 机构身份与应办事项记录](条文补录14089.lean#L64) · [第 21 条 · 责令事项及前提核对](条文补录14033.lean#L11) · [第 22 条 · 完整前件与指定办理分支](条文补录14030.lean#L11) · [第 23 条 · 完整前件与指定办理分支](条文补录14030.lean#L28) · [第 24 条 · 责令事项及前提核对](条文补录14033.lean#L29) · [第 25 条 · 何时开始施行](条文补录14201.lean#L42) |
| [新疆维吾尔自治区专利促进与保护条例](原文/新疆维吾尔自治区专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L26) · [第 3 条 · 并列工作原则逐项记录](条文补录14110.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L82) · [第 5 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L9) · [第 6 条 · 转引依据与办理记录](条文补录14069.lean#L58) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L79) · [第 9 条 · 机构身份与应办事项记录](条文补录14089.lean#L100) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L95) · [第 11 条 · 转引依据与办理记录](条文补录14069.lean#L74) · [第 12 条 · 适用语境与履行义务](条文补录14128.lean#L249) · [第 13 条 · 同句分段核对义务与义务](条文补录14101.lean#L12) · [14](新疆维吾尔自治区专利促进与保护条例.lean#L11) · [第 15 条 · 义务和义务分句分别核对](条文补录14141.lean#L28) · [第 16 条 · 指定主体实际经办的核对](条文补录14081.lean#L112) · [第 17 条 · 转引依据与办理记录](条文补录14069.lean#L90) · [第 18 条 · 指定主体实际经办的核对](条文补录14081.lean#L129) · [第 19 条 · 适用语境与履行义务](条文补录14128.lean#L266) · [第 20 条 · 指定主体实际经办的核对](条文补录14081.lean#L146) · [第 21 条 · 机构身份与应办事项记录](条文补录14089.lean#L118) · [第 22 条 · 指定主体实际经办的核对](条文补录14081.lean#L163) · [第 23 条 · 并列禁止记录核对](条文补录14016.lean#L12) · [第 24 条 · 完整引文语境下的行使权利](条文补录17801.lean#L65) · [第 25 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L12) · [第 26 条 · 条件与规范方向核对](条文补录14049.lean#L11) · [27](新疆维吾尔自治区专利促进与保护条例.lean#L28) · [第 28 条 · 机构身份与应办事项记录](条文补录14089.lean#L136) · [第 29 条 · 机构身份与应办事项记录](条文补录14089.lean#L154) · [第 30 条 · 择一事由的触发](条文补录14047.lean#L63) · [第 31 条 · 择一事由的触发](条文补录14047.lean#L80) · [第 32 条 · 择一事由的触发](条文补录14047.lean#L97) · [第 33 条 · 机构身份与应办事项记录](条文补录14089.lean#L172) · [第 34 条 · 机构身份与应办事项记录](条文补录14089.lean#L190) · [第 35 条 · 指定主体实际经办的核对](条文补录14081.lean#L180) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 37 条 · 机构身份与应办事项记录](条文补录14089.lean#L208) · [第 38 条 · 工作措施与目标分列核对](条文补录14106.lean#L69) · [第 39 条 · 处理依据转引核对](条文补录14033.lean#L47) · [第 40 条 · 明示承办与办理环节](条文补录14014.lean#L10) · [第 41 条 · 责令事项及前提核对](条文补录14033.lean#L65) · [第 42 条 · 程度条件与前段情形分开核对](条文补录14029.lean#L30) · [第 43 条 · 责令事项及前提核对](条文补录14033.lean#L83) · [第 44 条 · 处分对象及认定核对](条文补录14033.lean#L101) · [第 45 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [第 46 条 · 何时开始施行](条文补录14201.lean#L56) |
| [新疆维吾尔自治区中医药条例](原文/新疆维吾尔自治区中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038) | 56 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 10 条 · 明示条件下不受特定限制](条文补录23201.lean#L8) · [第 11 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [第 12 条 · 适用语境与履行义务](条文补录14424.lean#L62) · [第 13 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L10) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L556) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 19 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 21 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 24 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 25 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 30 条 · 适用语境与选择办理](条文补录14424.lean#L79) · [第 31 条 · 建立与健全事项](条文补录14412.lean#L25) · [第 32 条 · 工作措施与目标分列核对](条文补录14416.lean#L69) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 45 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L575) · [46](新疆维吾尔自治区中医药条例.lean#L11) · [47](新疆维吾尔自治区中医药条例.lean#L28) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 50 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L10) · [第 51 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 55 条 · 转引依据与办理记录](条文补录14411.lean#L26) · [第 56 条 · 何时开始施行](条文补录14407.lean#L42) |
| [新疆维吾尔自治区义务植树条例](原文/新疆维吾尔自治区义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514) | 23 | [第 1 条 · 立法目的中相邻的多项目标](条文补录32706.lean#L11) · [第 2 条 · 本法规的直接适用与参照](条文补录32711.lean#L8) · [第 3 条 · 地方治理明确措施的记录](条文补录32732.lean#L12) · [第 4 条 · 本法规的直接适用与参照](条文补录32711.lean#L22) · [第 5 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L9) · [第 6 条 · 县级以上地方机关的种类和层级](条文补录32722.lean#L9) · [第 7 条 · 整句前提与履行义务](条文补录32734.lean#L11) · [第 8 条 · 按并列称谓核对人员和机关范围](条文补录32723.lean#L8) · [第 9 条 · 条文主体的权限与职责类型](条文补录32724.lean#L8) · [第 10 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L32) · [11](新疆维吾尔自治区义务植树条例.lean#L11) · [第 12 条 · 本地与国家依据的并列检查](条文补录32712.lean#L8) · [第 13 条 · 特定人享有权益或待遇的条件](条文补录32735.lean#L9) · [第 14 条 · 整句前提与选择办理](条文补录32736.lean#L11) · [第 15 条 · 明示依据与义务适用事项](条文补录32713.lean#L9) · [第 16 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L55) · [第 17 条 · 条文主体的义务与禁止类型](条文补录32725.lean#L8) · [18](新疆维吾尔自治区义务植树条例.lean#L26) · [第 19 条 · 责任承担和处理环节的核对](条文补录32714.lean#L8) · [第 20 条 · 本项后果与明列前提下的处理依据转引核对](条文补录32704.lean#L10) · [第 21 条 · 明示责任条件和处理类别](条文补录32715.lean#L8) · [第 22 条 · 本法规的直接适用与参照](条文补录32711.lean#L36) · [第 23 条 · 何时开始施行](条文补录32705.lean#L14) |
| [新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例](原文/新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L65) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 3 条 · 每届会议任期起止核对](条文补录14078.lean#L10) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 6 条 · 机构身份与应办事项记录](条文补录14089.lean#L226) · [第 7 条 · 适用语境与履行义务](条文补录14128.lean#L283) · [第 8 条 · 同句分段核对禁止与义务](条文补录14101.lean#L30) · [第 9 条 · 适用语境与履行义务](条文补录14128.lean#L300) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L197) · [第 11 条 · 列举事项的分项归属](条文补录14047.lean#L114) · [第 12 条 · 同句分段核对可选行为与义务](条文补录14101.lean#L48) · [第 13 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L66) · [14](新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例.lean#L11) · [第 15 条 · 可选行为及其限定核对](条文补录14115.lean#L12) · [第 16 条 · 全体过半数核对](条文补录14073.lean#L12) · [第 17 条 · 适用语境与选择办理](条文补录14128.lean#L317) · [第 18 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L84) · [第 19 条 · 完整引文语境下的选择办理](条文补录17801.lean#L101) · [第 20 条 · 同句分段核对义务与可选行为](条文补录14101.lean#L102) · [第 21 条 · 明列经办方与办理记录](条文补录14002.lean#L12) · [22](新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例.lean#L34) · [第 23 条 · 指定事件之前的办理记录](条文补录14051.lean#L10) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L48) · [第 25 条 · 适用语境与选择办理](条文补录14128.lean#L334) · [第 26 条 · 同一义务下的连续要求记录](条文补录14004.lean#L96) · [第 27 条 · 活动期间的办理记录](条文补录14051.lean#L26) · [第 28 条 · 活动期间的办理记录](条文补录14051.lean#L42) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 31 条 · 职责清单中适用项目的记录](条文补录14047.lean#L131) · [第 32 条 · 列举事项的分项归属](条文补录14047.lean#L148) · [第 33 条 · 列明手段与对应事项核对](条文补录14067.lean#L11) · [第 34 条 · 完整前件与指定办理分支](条文补录14030.lean#L45) · [第 35 条 · 指定主体实际经办的核对](条文补录14081.lean#L214) · [第 36 条 · 指定主体实际经办的核对](条文补录14081.lean#L231) · [第 37 条 · 指定事件之后的办理记录](条文补录14051.lean#L58) · [第 38 条 · 明列经办方与办理记录](条文补录14002.lean#L27) · [第 39 条 · 本级机关与本地层级的匹配](条文补录30401.lean#L27) · [第 40 条 · 主语或事项与履行记录](条文补录14044.lean#L48) · [第 41 条 · 履行时间限定核对](条文补录14006.lean#L10) · [第 42 条 · 适用语境与履行义务](条文补录14128.lean#L351) · [第 43 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 44 条 · 机构身份与应办事项记录](条文补录14089.lean#L244) · [第 45 条 · 同句分段核对义务与义务](条文补录14101.lean#L120) · [第 46 条 · 处分对象及认定核对](条文补录14033.lean#L119) · [第 47 条 · 何时开始施行](条文补录14201.lean#L70) |
| [新疆维吾尔自治区产品质量监督条例](原文/新疆维吾尔自治区产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L83) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 机构身份与应办事项记录](条文补录14089.lean#L262) · [第 4 条 · 工作措施与目标分列核对](条文补录14106.lean#L88) · [第 5 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 6 条 · 分工和事项分别核对](条文补录14041.lean#L10) · [第 7 条 · 两类引用要求核对](条文补录14023.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录14044.lean#L66) · [9](新疆维吾尔自治区产品质量监督条例.lean#L11) · [第 10 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [11](新疆维吾尔自治区产品质量监督条例.lean#L29) · [第 12 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L106) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 15 条 · 方针原则的适用记录](条文补录21101.lean#L69) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L63) · [第 17 条 · 适用语境与履行义务](条文补录14128.lean#L368) · [第 18 条 · 适用语境与履行义务](条文补录14128.lean#L385) · [第 19 条 · 同句分段核对禁止与义务](条文补录14101.lean#L138) · [第 20 条 · 完整前件与行权分支](条文补录14030.lean#L62) · [第 21 条 · 地方制度涉及的职责范围与受益对象](条文补录39201.lean#L7) · [第 22 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 23 条 · 适用语境与禁止行为](条文补录14128.lean#L402) · [第 24 条 · 机构身份与应办事项记录](条文补录14089.lean#L280) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L119) · [第 26 条 · 同一义务下的连续要求记录](条文补录14004.lean#L113) · [第 27 条 · 处理依据转引核对](条文补录14033.lean#L137) · [第 28 条 · 处理依据转引核对](条文补录14033.lean#L155) · [第 29 条 · 处理依据转引核对](条文补录14033.lean#L173) · [第 30 条 · 责令事项及前提核对](条文补录14033.lean#L191) · [第 31 条 · 处分对象及认定核对](条文补录14033.lean#L209) · [第 32 条 · 处理依据转引核对](条文补录14033.lean#L227) · [第 33 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 34 条 · 本级和同级财政归属](条文补录32902.lean#L9) · [第 35 条 · 何时开始施行](条文补录14201.lean#L84) |
| [新疆维吾尔自治区人口与计划生育条例](原文/新疆维吾尔自治区人口与计划生育条例.md) | [法源](https://wjw.xinjiang.gov.cn/hfpc/zcwj/202206/08522918e7484cdc9813a66a90635d3b.shtml) | 44 | [第 1 条 · 地方制定条款中的本地实际](条文补录48101.lean#L35) · [第 2 条 · 地域与主事项核对](条文补录48101.lean#L63) · [第 3 条 · 工作措施与目标分列核对](条文补录48101.lean#L89) · [第 4 条 · 核对同一事项的多项行动记录](条文补录48101.lean#L119) · [第 5 条 · 各级职责](条文补录48101.lean#L152) · [第 6 条 · 直接负责事项](条文补录48101.lean#L201) · [第 7 条 · 分句明示机构与承办事项](条文补录48101.lean#L225) · [第 8 条 · 两类引用要求核对](条文补录48101.lean#L254) · [第 9 条 · 县级以上职责](条文补录48101.lean#L312) · [第 10 条 · 县级以上职责](条文补录48101.lean#L325) · [第 11 条 · 两项禁止](条文补录48101.lean#L416) · [第 12 条 · 义务和禁令分句分别核对](条文补录48101.lean#L440) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录48101.lean#L467) · [第 14 条 · 可选行为记录](条文补录48101.lean#L497) · [第 15 条 · 前件和对应事项之事实前提](条文补录48101.lean#L523) · [第 16 条 · 县级以上职责](条文补录48101.lean#L338) · [第 17 条 · 直接禁止行为](条文补录48101.lean#L589) · [第 18 条 · 政府或议事机关在地方层级中的位置](条文补录48101.lean#L611) · [第 19 条 · 地方行动与政策成效分开记录](条文补录48101.lean#L639) · [20](新疆维吾尔自治区人口与计划生育条例.lean#L14) · [第 21 条 · 适用语境与选择办理](条文补录48101.lean#L668) · [第 22 条 · 各级职责](条文补录48101.lean#L165) · [第 23 条 · 县级以上职责](条文补录48101.lean#L351) · [第 24 条 · 县级以上职责](条文补录48101.lean#L364) · [第 25 条 · 县级以上职责](条文补录48101.lean#L377) · [第 26 条 · 完整前件与排除分支](条文补录48101.lean#L695) · [第 27 条 · 明列事项的承办核对](条文补录48101.lean#L723) · [第 28 条 · 前件和对应事项之事实前提](条文补录48101.lean#L541) · [第 29 条 · 并列行为核对](条文补录48101.lean#L751) · [第 30 条 · 按明文援引核对办理](条文补录48101.lean#L776) · [第 31 条 · 各级职责](条文补录48101.lean#L178) · [第 32 条 · 前件合读与履行义务](条文补录48101.lean#L805) · [第 33 条 · 两类引用要求核对](条文补录48101.lean#L269) · [第 34 条 · 正向行为及其限定核对](条文补录48101.lean#L852) · [第 35 条 · 前件合读与履行义务](条文补录48101.lean#L823) · [第 36 条 · 县级以上职责](条文补录48101.lean#L390) · [第 37 条 · 罚款区间](条文补录48101.lean#L880) · [第 38 条 · 罚款区间](条文补录48101.lean#L894) · [第 39 条 · 两类引用要求核对](条文补录48101.lean#L284) · [第 40 条 · 构成犯罪后依法追究的记录](条文补录48101.lean#L918) · [第 41 条 · 按条内指引核对完整前件与指定办理分支](条文补录48101.lean#L946) · [第 42 条 · 前件和对应事项之事实前提](条文补录48101.lean#L559) · [第 43 条 · 可选申请及提议](条文补录48101.lean#L974) · [第 44 条 · 何时开始施行](条文补录48101.lean#L1000) |
| [新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则](原文/新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda) | 28 | [第 1 条 · 制定目的与明列依据核对](条文补录14045.lean#L101) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 3 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 4 条 · 列明手段与对应事项核对](条文补录14067.lean#L26) · [第 5 条 · 同一义务下的连续要求记录](条文补录14004.lean#L130) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [7](新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则.lean#L11) · [第 8 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L156) · [第 9 条 · 活动期间的办理记录](条文补录14051.lean#L74) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L248) · [第 11 条 · 指定事件之后的办理记录](条文补录14051.lean#L90) · [12](新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则.lean#L32) · [第 13 条 · 指定主体共同办理的核对](条文补录14081.lean#L265) · [第 14 条 · 机构身份与应办事项记录](条文补录14089.lean#L298) · [第 15 条 · 适用语境与履行义务](条文补录14128.lean#L419) · [第 16 条 · 同句分段核对义务与义务](条文补录14101.lean#L174) · [第 17 条 · 明确要求的前件与履行记录](条文补录17201.lean#L594) · [第 18 条 · 义务限定核对·时间地点或场合](条文补录14114.lean#L12) · [第 19 条 · 完整前件与可选分支](条文补录14030.lean#L79) · [第 20 条 · 适用语境与履行义务](条文补录14128.lean#L436) · [第 21 条 · 义务和义务分句分别核对](条文补录14141.lean#L44) · [第 22 条 · 应为事项正反记录核对](条文补录14028.lean#L12) · [第 23 条 · 同一记录办理事项核对](条文补录14007.lean#L27) · [第 24 条 · 指定事件之后的办理记录](条文补录14051.lean#L106) · [第 25 条 · 机构身份与应办事项记录](条文补录14089.lean#L316) · [第 26 条 · 适用语境与履行义务](条文补录14128.lean#L453) · [第 27 条 · 适用语境与履行义务](条文补录14128.lean#L470) · [第 28 条 · 何时开始施行](条文补录14201.lean#L101) |
| [新疆维吾尔自治区人民代表大会代表议案处理办法](原文/新疆维吾尔自治区人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa) | 21 | [第 1 条 · 制定目的与明列依据核对](条文补录14045.lean#L119) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L30) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L334) · [5](新疆维吾尔自治区人民代表大会代表议案处理办法.lean#L11) · [第 6 条 · 列举事项的分项归属](条文补录14047.lean#L165) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 8 条 · 完整前件与应办分支](条文补录14030.lean#L96) · [第 9 条 · 适用语境与履行义务](条文补录14128.lean#L487) · [第 10 条 · 主语或事项与履行记录](条文补录14044.lean#L84) · [11](新疆维吾尔自治区人民代表大会代表议案处理办法.lean#L36) · [第 12 条 · 适用语境与履行义务](条文补录14128.lean#L504) · [第 13 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L66) · [第 14 条 · 适用语境与履行义务](条文补录14128.lean#L521) · [第 15 条 · 明示并列义务同案核对](条文补录14066.lean#L11) · [第 16 条 · 指定事件之后的办理记录](条文补录14051.lean#L122) · [第 17 条 · 机构身份与应办事项记录](条文补录14089.lean#L352) · [第 18 条 · 适用语境与选择办理](条文补录14128.lean#L538) · [第 19 条 · 同句分段核对义务与可选行为](条文补录14101.lean#L192) · [第 20 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 21 条 · 何时开始施行](条文补录14201.lean#L118) |
| [新疆维吾尔自治区人民代表大会常务委员会人事任免办法](原文/新疆维吾尔自治区人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L137) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L11) · [第 3 条 · 转引依据与办理记录](条文补录14069.lean#L122) · [第 4 条 · 活动期间的办理记录](条文补录14051.lean#L138) · [第 5 条 · 明列事项的承办核对](条文补录14060.lean#L12) · [第 6 条 · 活动期间的办理记录](条文补录14051.lean#L154) · [第 7 条 · 提请或提名与具体人事事项](条文补录23101.lean#L8) · [第 8 条 · 提请或提名与具体人事事项](条文补录23101.lean#L27) · [第 9 条 · 提请或提名与具体人事事项](条文补录23101.lean#L46) · [第 10 条 · 指定主体作出批准的核对](条文补录14081.lean#L282) · [第 11 条 · 提请或提名与具体人事事项](条文补录23101.lean#L65) · [第 12 条 · 主语或事项与履行记录](条文补录14044.lean#L102) · [第 13 条 · 提请或提名与具体人事事项](条文补录23101.lean#L84) · [第 14 条 · 可选事项正反记录核对](条文补录14028.lean#L32) · [第 15 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 16 条 · 适用语境与履行义务](条文补录14128.lean#L555) · [第 17 条 · 经指定机关办理的程序前提](条文补录29201.lean#L26) · [第 18 条 · 指定主体作出决定的核对](条文补录14081.lean#L299) · [19](新疆维吾尔自治区人民代表大会常务委员会人事任免办法.lean#L11) · [第 20 条 · 投票表决方式与适用事项](条文补录23101.lean#L103) · [第 21 条 · 转引依据与办理记录](条文补录14069.lean#L138) · [第 22 条 · 指定主体实际经办的核对](条文补录14081.lean#L316) · [第 23 条 · 适用语境与禁止行为](条文补录14128.lean#L572) · [第 24 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 25 条 · 完整前件与排除分支](条文补录14030.lean#L113) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 27 条 · 指定主体实际经办的核对](条文补录14081.lean#L333) · [第 28 条 · 转引依据与办理记录](条文补录14069.lean#L154) · [第 29 条 · 活动期间的办理记录](条文补录14051.lean#L170) · [第 30 条 · 适用语境与禁止行为](条文补录14128.lean#L589) · [第 31 条 · 提请或提名与具体人事事项](条文补录23101.lean#L122) · [第 32 条 · 活动期间的办理记录](条文补录14051.lean#L186) · [第 33 条 · 提请或提名与具体人事事项](条文补录23101.lean#L141) · [第 34 条 · 提请或提名与具体人事事项](条文补录23101.lean#L160) · [第 35 条 · 提请或提名与具体人事事项](条文补录23101.lean#L179) · [第 36 条 · 提请或提名与具体人事事项](条文补录23101.lean#L198) · [37](新疆维吾尔自治区人民代表大会常务委员会人事任免办法.lean#L26) · [第 38 条 · 办理管理主体](条文补录14037.lean#L12) · [第 39 条 · 何时开始施行](条文补录14201.lean#L146) |
| [新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例](原文/新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265) | 11 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L155) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [3](新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例.lean#L11) · [4](新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例.lean#L28) · [第 5 条 · 列举事项的分项归属](条文补录14047.lean#L182) · [第 6 条 · 前件和对应事项之同时办理](条文补录19501.lean#L62) · [第 7 条 · 分期最低次数核对](条文补录14079.lean#L11) · [第 8 条 · 职责清单中适用项目的记录](条文补录14047.lean#L199) · [第 9 条 · 指定主体实际经办的核对](条文补录14081.lean#L350) · [第 10 条 · 地方制度涉及的职责范围与受益对象](条文补录39201.lean#L24) · [第 11 条 · 何时开始施行](条文补录14201.lean#L163) |
| [新疆维吾尔自治区人民代表大会常务委员会组成人员守则](原文/新疆维吾尔自治区人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8) | 19 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L173) · [第 2 条 · 适用语境与履行义务](条文补录14128.lean#L606) · [第 3 条 · 适用语境与履行义务](条文补录14128.lean#L623) · [第 4 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 5 条 · 适用语境与履行义务](条文补录14128.lean#L640) · [第 6 条 · 适用语境与履行义务](条文补录14128.lean#L657) · [第 7 条 · 适用语境与履行义务](条文补录14128.lean#L674) · [8](新疆维吾尔自治区人民代表大会常务委员会组成人员守则.lean#L11) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L147) · [第 10 条 · 义务和义务分句分别核对](条文补录14141.lean#L60) · [第 11 条 · 同一义务下的连续要求记录](条文补录14004.lean#L164) · [第 12 条 · 正向行为及其限定核对](条文补录14115.lean#L28) · [第 13 条 · 适用语境与履行义务](条文补录14128.lean#L691) · [第 14 条 · 指定事件之后的办理记录](条文补录14051.lean#L202) · [第 15 条 · 未办手续禁止分支](条文补录14025.lean#L13) · [第 16 条 · 条款指定单位与人员的关系](条文补录32903.lean#L9) · [17](新疆维吾尔自治区人民代表大会常务委员会组成人员守则.lean#L24) · [第 18 条 · 地方制度与区域适用事项](条文补录41401.lean#L109) · [第 19 条 · 何时开始施行](条文补录18101.lean#L14) |
| [新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定](原文/新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L25) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 5 条 · 明示承办与办理环节](条文补录14014.lean#L26) · [第 6 条 · 限定方式与履行义务](条文补录14128.lean#L708) · [第 7 条 · 主语或事项与履行记录](条文补录14044.lean#L120) · [第 8 条 · 指定主体实际经办的核对](条文补录14081.lean#L367) · [9](新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [第 10 条 · 机构身份与可选事项记录](条文补录14089.lean#L370) · [第 11 条 · 列举事项的分项归属](条文补录14047.lean#L216) · [第 12 条 · 列举事项的分项归属](条文补录14047.lean#L233) · [13](新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L39) · [第 14 条 · 完整前件与应办分支](条文补录14030.lean#L130) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 16 条 · 机构身份与应办事项记录](条文补录14089.lean#L388) · [第 17 条 · 适用语境与履行义务](条文补录14128.lean#L725) · [第 18 条 · 转引依据与办理记录](条文补录14069.lean#L170) · [第 19 条 · 适用语境与履行义务](条文补录14128.lean#L742) · [第 20 条 · 完整前件与可选分支](条文补录14030.lean#L147) · [第 21 条 · 完整前件与应办分支](条文补录14030.lean#L164) · [第 22 条 · 机构身份与可选事项记录](条文补录14089.lean#L406) · [第 23 条 · 条件履责分支核对](条文补录14022.lean#L12) · [第 24 条 · 可选行为及其限定核对](条文补录14115.lean#L44) · [第 25 条 · 何时开始施行](条文补录14201.lean#L180) |
| [新疆维吾尔自治区人民代表大会常务委员会议事规则](原文/新疆维吾尔自治区人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L209) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 4 条 · 指定主体实际经办的核对](条文补录14081.lean#L384) · [第 5 条 · 主语或事项与履行记录](条文补录14044.lean#L138) · [第 6 条 · 指定主体作出决定的核对](条文补录14081.lean#L401) · [7](新疆维吾尔自治区人民代表大会常务委员会议事规则.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L181) · [第 9 条 · 指定事件之后的办理记录](条文补录14051.lean#L218) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L418) · [11](新疆维吾尔自治区人民代表大会常务委员会议事规则.lean#L29) · [第 12 条 · 机构身份与应办事项记录](条文补录14089.lean#L424) · [第 13 条 · 指定事件之前的办理记录](条文补录14051.lean#L234) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 15 条 · 适用语境与选择办理](条文补录14128.lean#L759) · [第 16 条 · 同一记录可选事项核对](条文补录14007.lean#L43) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 18 条 · 列举事项的分项归属](条文补录14047.lean#L250) · [第 19 条 · 完整前件与应办分支](条文补录14030.lean#L181) · [第 20 条 · 适用语境与履行义务](条文补录14128.lean#L776) · [第 21 条 · 主语或事项与履行记录](条文补录14044.lean#L156) · [第 22 条 · 转引依据与办理记录](条文补录14069.lean#L186) · [第 23 条 · 适用语境与选择办理](条文补录14128.lean#L793) · [第 24 条 · 会议议程入口核对](条文补录14010.lean#L12) · [第 25 条 · 议程及表决前阶段核对](条文补录14010.lean#L26) · [第 26 条 · 前一环节结束后的事项时序](条文补录14119.lean#L12) · [第 27 条 · 转引依据与办理记录](条文补录14069.lean#L202) · [第 28 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 29 条 · 明列事项的承办核对](条文补录14060.lean#L29) · [第 30 条 · 条件与规范方向核对](条文补录14049.lean#L26) · [第 31 条 · 同一事项中的两类活动记录](条文补录35001.lean#L10) · [第 32 条 · 送交审议或审核与办理记录](条文补录14123.lean#L13) · [第 33 条 · 完整前件与指定办理分支](条文补录14030.lean#L198) · [第 34 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L210) · [第 35 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L228) · [第 36 条 · 适用语境与履行义务](条文补录14128.lean#L810) · [第 37 条 · 适用语境与选择办理](条文补录14128.lean#L827) · [第 38 条 · 适用语境与选择办理](条文补录14128.lean#L844) · [第 39 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L84) · [第 40 条 · 撤回后终止审议或质询](条文补录18601.lean#L9) · [第 41 条 · 机构身份与应办事项记录](条文补录14089.lean#L442) · [第 42 条 · 指定事件之后的办理记录](条文补录14051.lean#L250) · [第 43 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L246) · [第 44 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L264) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 46 条 · 完整前件与应办分支](条文补录14030.lean#L215) · [第 47 条 · 适用语境与履行义务](条文补录14128.lean#L861) · [第 48 条 · 明列经办方与办理记录](条文补录14002.lean#L42) · [第 49 条 · 指定主体实际经办的核对](条文补录14081.lean#L435) · [第 50 条 · 地方制度与区域适用事项](条文补录41401.lean#L126) · [第 51 条 · 地方制度与区域适用事项](条文补录41401.lean#L143) · [第 52 条 · 何时开始施行](条文补录14201.lean#L197) |
| [新疆维吾尔自治区人民调解条例](原文/新疆维吾尔自治区人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L227) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L41) · [第 3 条 · 义务和禁令分句分别核对](条文补录14141.lean#L76) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L460) · [第 5 条 · 适用语境与履行义务](条文补录14128.lean#L878) · [第 6 条 · 转引依据与办理记录](条文补录14069.lean#L218) · [第 7 条 · 工作措施与目标分列核对](条文补录14106.lean#L107) · [第 8 条 · 机构身份与应办事项记录](条文补录14089.lean#L478) · [第 9 条 · 机构身份与应办事项记录](条文补录14089.lean#L496) · [第 10 条 · 职责清单中适用项目的记录](条文补录14047.lean#L267) · [第 11 条 · 许可条件与完整事项](条文补录14015.lean#L12) · [第 12 条 · 可选行为中的两个分支](条文补录14816.lean#L12) · [第 13 条 · 可选行为记录](条文补录14099.lean#L12) · [第 14 条 · 机构身份与应办事项记录](条文补录14089.lean#L514) · [第 15 条 · 同句分段核对义务与可选行为](条文补录14101.lean#L282) · [第 16 条 · 机构身份与应办事项记录](条文补录14089.lean#L532) · [第 17 条 · 适用语境与履行义务](条文补录14128.lean#L895) · [第 18 条 · 机构身份与应办事项记录](条文补录14089.lean#L550) · [第 19 条 · 机构身份与应办事项记录](条文补录14089.lean#L568) · [第 20 条 · 适用语境与履行义务](条文补录14128.lean#L912) · [第 21 条 · 列举事项的分项归属](条文补录14047.lean#L284) · [第 22 条 · 首项核对明列禁止](条文补录17501.lean#L138) · [第 23 条 · 条件与规范方向核对](条文补录14049.lean#L41) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [25](新疆维吾尔自治区人民调解条例.lean#L11) · [第 26 条 · 指定主体实际经办的核对](条文补录14081.lean#L452) · [第 27 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L102) · [第 28 条 · 完整前件与应办分支](条文补录14030.lean#L232) · [第 29 条 · 按项核对办理规定](条文补录14061.lean#L29) · [30](新疆维吾尔自治区人民调解条例.lean#L30) · [第 31 条 · 择一事由的触发](条文补录14047.lean#L301) · [第 32 条 · 完整前件与应办分支](条文补录14030.lean#L249) · [第 33 条 · 机构身份与应办事项记录](条文补录14089.lean#L586) · [第 34 条 · 指定事件之后的办理记录](条文补录14051.lean#L266) · [第 35 条 · 职责清单中适用项目的记录](条文补录14047.lean#L318) · [第 36 条 · 机构身份与应办事项记录](条文补录14089.lean#L604) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 38 条 · 机构身份与应办事项记录](条文补录14089.lean#L622) · [第 39 条 · 明列经办方与办理记录](条文补录14002.lean#L57) · [第 40 条 · 机构身份与应办事项记录](条文补录14089.lean#L640) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 42 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L300) · [第 43 条 · 机构身份与应办事项记录](条文补录14089.lean#L658) · [第 44 条 · 程度条件与前段情形分开核对](条文补录14029.lean#L120) · [第 45 条 · 责令事项及前提核对](条文补录14033.lean#L245) · [第 46 条 · 程度条件与前段情形分开核对](条文补录14029.lean#L138) · [第 47 条 · 何时开始施行](条文补录14201.lean#L231) |
| [新疆维吾尔自治区优化营商环境条例](原文/新疆维吾尔自治区优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L245) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L56) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L676) · [第 5 条 · 机构身份与职责记录](条文补录14089.lean#L694) · [第 6 条 · 指定主体实际经办的核对](条文补录14081.lean#L469) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L712) · [第 8 条 · 制度建设动作核对](条文补录14072.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14089.lean#L730) · [第 10 条 · 机构身份与应办事项记录](条文补录14089.lean#L748) · [第 11 条 · 机构身份与应办事项记录](条文补录14089.lean#L766) · [第 12 条 · 机构身份与应办事项记录](条文补录14089.lean#L784) · [第 13 条 · 禁止分支的明文例外](条文补录14137.lean#L30) · [第 14 条 · 转引依据与办理记录](条文补录14069.lean#L234) · [第 15 条 · 触发事实下的义务记录](条文补录14050.lean#L13) · [第 16 条 · 转引依据与办理记录](条文补录14069.lean#L250) · [17](新疆维吾尔自治区优化营商环境条例.lean#L11) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L155) · [第 19 条 · 同一义务下的连续要求记录](条文补录14004.lean#L198) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 21 条 · 机构身份与应办事项记录](条文补录14089.lean#L802) · [第 22 条 · 禁止事项明示除外核对](条文补录14053.lean#L11) · [第 23 条 · 机构身份与应办事项记录](条文补录14089.lean#L820) · [第 24 条 · 机构身份与应办事项记录](条文补录14089.lean#L838) · [第 25 条 · 同句分段核对权利与禁止](条文补录14101.lean#L318) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L856) · [第 27 条 · 机构身份与应办事项记录](条文补录14089.lean#L874) · [第 28 条 · 机构身份与应办事项记录](条文补录14089.lean#L892) · [第 29 条 · 完整引文语境下的履行义务](条文补录17801.lean#L173) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [31](新疆维吾尔自治区优化营商环境条例.lean#L28) · [第 32 条 · 机构身份与应办事项记录](条文补录14089.lean#L910) · [第 33 条 · 工作措施与目标分列核对](条文补录14106.lean#L126) · [第 34 条 · 机构身份与应办事项记录](条文补录14089.lean#L928) · [第 35 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L336) · [第 36 条 · 机构身份与应办事项记录](条文补录14089.lean#L946) · [第 37 条 · 遵照依据核对](条文补录14018.lean#L12) · [第 38 条 · 机构身份与应办事项记录](条文补录14089.lean#L964) · [第 39 条 · 推进职责核对](条文补录14104.lean#L13) · [第 40 条 · 机构身份与应办事项记录](条文补录14089.lean#L982) · [第 41 条 · 机构身份与应办事项记录](条文补录14089.lean#L1000) · [第 42 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L612) · [第 43 条 · 机构身份与应办事项记录](条文补录14089.lean#L1018) · [第 44 条 · 并列主体的禁止行为](条文补录14112.lean#L11) · [第 45 条 · 机构身份与应办事项记录](条文补录14089.lean#L1036) · [第 46 条 · 支持职责核对](条文补录14104.lean#L26) · [第 47 条 · 适用语境与履行义务](条文补录14128.lean#L929) · [第 48 条 · 同一义务下的连续要求记录](条文补录14004.lean#L215) · [第 49 条 · 同句分段核对义务与禁止](条文补录14101.lean#L354) · [第 50 条 · 主语或事项与履行记录](条文补录14044.lean#L174) · [第 51 条 · 机构身份与应办事项记录](条文补录14089.lean#L1054) · [第 52 条 · 另有规定例外核对](条文补录14054.lean#L11) · [第 53 条 · 义务分支的明文例外](条文补录14137.lean#L48) · [第 54 条 · 机构身份与应办事项记录](条文补录14089.lean#L1072) · [第 55 条 · 机构身份与应办事项记录](条文补录14089.lean#L1090) · [第 56 条 · 机构身份与应办事项记录](条文补录14089.lean#L1108) · [第 57 条 · 完整前件与应办分支](条文补录14030.lean#L266) · [第 58 条 · 适用语境与履行义务](条文补录14128.lean#L946) · [第 59 条 · 正向行为及其限定核对](条文补录14115.lean#L60) · [第 60 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 61 条 · 机构身份与应办事项记录](条文补录14089.lean#L1126) · [第 62 条 · 机构身份与应办事项记录](条文补录14089.lean#L1144) · [第 63 条 · 处分对象及认定核对](条文补录14033.lean#L263) · [第 64 条 · 责令事项及前提核对](条文补录14033.lean#L281) · [第 65 条 · 何时开始施行](条文补录14201.lean#L245) |
| [新疆维吾尔自治区体育发展条例](原文/新疆维吾尔自治区体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L263) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L71) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L1162) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L1180) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L1198) · [第 8 条 · 机构身份与应办事项记录](条文补录14089.lean#L1216) · [第 9 条 · 适用语境与选择办理](条文补录14128.lean#L963) · [第 10 条 · 明列依据与办理记录核对](条文补录14003.lean#L11) · [第 11 条 · 机构身份与应办事项记录](条文补录14089.lean#L1234) · [第 12 条 · 机构身份与应办事项记录](条文补录14089.lean#L1252) · [第 13 条 · 机构身份与应办事项记录](条文补录14089.lean#L1270) · [第 14 条 · 转引依据与办理记录](条文补录14069.lean#L266) · [第 15 条 · 机构身份与应办事项记录](条文补录14089.lean#L1288) · [16](新疆维吾尔自治区体育发展条例.lean#L11) · [第 17 条 · 转引依据与办理记录](条文补录14069.lean#L282) · [18](新疆维吾尔自治区体育发展条例.lean#L39) · [第 19 条 · 机构身份与应办事项记录](条文补录14089.lean#L1306) · [第 20 条 · 适用语境与履行义务](条文补录14128.lean#L980) · [第 21 条 · 指定主体实际经办的核对](条文补录14081.lean#L486) · [第 22 条 · 完整引文语境下的选择办理](条文补录17801.lean#L191) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 25 条 · 工作措施与目标分列核对](条文补录14106.lean#L145) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L1324) · [第 27 条 · 适用语境与履行义务](条文补录14128.lean#L997) · [第 28 条 · 完整前件与应办分支](条文补录14030.lean#L283) · [第 29 条 · 列举前两项分别核对](条文补录14056.lean#L28) · [第 30 条 · 机构身份与应办事项记录](条文补录14089.lean#L1342) · [第 31 条 · 机构身份与应办事项记录](条文补录14089.lean#L1360) · [第 32 条 · 机构身份与应办事项记录](条文补录14089.lean#L1378) · [第 33 条 · 机构身份与应办事项记录](条文补录14089.lean#L1396) · [第 34 条 · 适用语境与履行义务](条文补录14128.lean#L1014) · [第 35 条 · 转引依据与办理记录](条文补录14069.lean#L298) · [第 36 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L372) · [第 37 条 · 机构身份与应办事项记录](条文补录14089.lean#L1414) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 39 条 · 本法规的违反与遵守](条文补录32601.lean#L8) · [第 40 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 41 条 · 责令事项及前提核对](条文补录14033.lean#L299) · [第 42 条 · 刑事责任分支](条文补录14124.lean#L13) · [第 43 条 · 处分对象及认定核对](条文补录14033.lean#L317) · [第 44 条 · 何时开始施行](条文补录14201.lean#L259) |
| [新疆维吾尔自治区便民警务站条例](原文/新疆维吾尔自治区便民警务站条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f) | 20 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [第 3 条 · 地方制度与区域适用事项](条文补录41401.lean#L160) · [第 4 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L9) · [第 5 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [6](新疆维吾尔自治区便民警务站条例.lean#L11) · [7](新疆维吾尔自治区便民警务站条例.lean#L28) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 9 条 · 参照办理的可比性及事项](条文补录21601.lean#L26) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L630) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L648) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 13 条 · 地方制度与区域适用事项](条文补录41401.lean#L177) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 16 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 18 条 · 刑事责任分支](条文补录14421.lean#L13) · [第 19 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L62) · [第 20 条 · 何时开始施行](条文补录14407.lean#L56) |
| [新疆维吾尔自治区促进政务服务便利化条例](原文/新疆维吾尔自治区促进政务服务便利化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L281) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L48) · [第 3 条 · 地域边界与适用事项比对](条文补录14127.lean#L86) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L232) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L1432) · [第 6 条 · 机构身份与职责记录](条文补录14089.lean#L1450) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L1468) · [第 8 条 · 适用语境与履行义务](条文补录14128.lean#L1031) · [第 9 条 · 指定主体实际经办的核对](条文补录14081.lean#L503) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L520) · [第 11 条 · 同句分段核对义务与禁止](条文补录14101.lean#L390) · [第 12 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 13 条 · 同一义务下的连续要求记录](条文补录14004.lean#L249) · [第 14 条 · 指定主体实际经办的核对](条文补录14081.lean#L537) · [第 15 条 · 机构身份与应办事项记录](条文补录14089.lean#L1486) · [第 16 条 · 适用语境与履行义务](条文补录14128.lean#L1048) · [17](新疆维吾尔自治区促进政务服务便利化条例.lean#L11) · [第 18 条 · 按项核对办理规定](条文补录14061.lean#L46) · [19](新疆维吾尔自治区促进政务服务便利化条例.lean#L40) · [第 20 条 · 机构身份与禁止事项记录](条文补录14089.lean#L1504) · [第 21 条 · 适用语境与履行义务](条文补录14128.lean#L1065) · [第 22 条 · 适用语境与履行义务](条文补录14128.lean#L1082) · [第 23 条 · 机构身份与应办事项记录](条文补录14089.lean#L1522) · [第 24 条 · 机构身份与应办事项记录](条文补录14089.lean#L1540) · [第 25 条 · 机构身份与应办事项记录](条文补录14089.lean#L1558) · [第 26 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 27 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L30) · [第 28 条 · 同一义务下的连续要求记录](条文补录14004.lean#L266) · [第 29 条 · 义务履行逐份记录核对](条文补录14120.lean#L12) · [第 30 条 · 机构身份与应办事项记录](条文补录14089.lean#L1576) · [第 31 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 32 条 · 机构身份与应办事项记录](条文补录14089.lean#L1594) · [第 33 条 · 机构身份与应办事项记录](条文补录14089.lean#L1612) · [第 34 条 · 转引依据与办理记录](条文补录14069.lean#L314) · [第 35 条 · 机构身份与应办事项记录](条文补录14089.lean#L1630) · [第 36 条 · 适用语境与选择办理](条文补录14128.lean#L1099) · [第 37 条 · 机构身份与应办事项记录](条文补录14089.lean#L1648) · [第 38 条 · 指定主体共同办理的核对](条文补录14081.lean#L554) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 41 条 · 同一义务下的连续要求记录](条文补录14004.lean#L283) · [第 42 条 · 机构身份与应办事项记录](条文补录14089.lean#L1666) · [第 43 条 · 工作措施与目标分列核对](条文补录14106.lean#L164) · [第 44 条 · 机构身份与应办事项记录](条文补录14089.lean#L1684) · [第 45 条 · 限定方式与履行义务](条文补录14128.lean#L1116) · [第 46 条 · 制度建设动作核对](条文补录14072.lean#L26) · [第 47 条 · 责令事项及前提核对](条文补录14033.lean#L335) · [第 48 条 · 参照依据与可比性记录](条文补录14069.lean#L330) · [第 49 条 · 何时开始施行](条文补录14201.lean#L273) |
| [新疆维吾尔自治区促进新型墙体材料发展应用条例](原文/新疆维吾尔自治区促进新型墙体材料发展应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L299) · [第 2 条 · 适用语境与履行义务](条文补录14128.lean#L1133) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L66) · [第 4 条 · 主语或事项与履行记录](条文补录14044.lean#L192) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L1702) · [第 6 条 · 机构身份与应办事项记录](条文补录14089.lean#L1720) · [第 7 条 · 工作措施与目标分列核对](条文补录14106.lean#L183) · [第 8 条 · 机构身份与应办事项记录](条文补录14089.lean#L1738) · [第 9 条 · 指定主体共同办理的核对](条文补录14081.lean#L571) · [第 10 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [11](新疆维吾尔自治区促进新型墙体材料发展应用条例.lean#L11) · [第 12 条 · 后续条件和初始情形分开核对](条文补录14029.lean#L156) · [第 13 条 · 并列禁止记录核对](条文补录14016.lean#L32) · [第 14 条 · 机构身份与应办事项记录](条文补录14089.lean#L1756) · [第 15 条 · 适用语境与禁止行为](条文补录14128.lean#L1150) · [第 16 条 · 正向行为及其限定核对](条文补录14115.lean#L76) · [17](新疆维吾尔自治区促进新型墙体材料发展应用条例.lean#L30) · [第 18 条 · 刑事责任分支](条文补录14124.lean#L26) · [第 19 条 · 列举行为择一核对](条文补录14011.lean#L11) · [第 20 条 · 何时开始施行](条文补录14201.lean#L287) |
| [新疆维吾尔自治区保守国家秘密条例](原文/新疆维吾尔自治区保守国家秘密条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc) | 45 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [第 4 条 · 监督、指导与职权范围](条文补录21501.lean#L9) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 6 条 · 首项核对明列职责](条文补录17501.lean#L159) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [11](新疆维吾尔自治区保守国家秘密条例.lean#L11) · [第 12 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L316) · [第 13 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 15 条 · 适用语境与履行义务](条文补录14424.lean#L96) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 17 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 18 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 20 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 23 条 · 适用语境与选择办理](条文补录14424.lean#L113) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 27 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L666) · [第 30 条 · 原文指向的特定程序或职责分工](条文补录34601.lean#L10) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 32 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [33](新疆维吾尔自治区保守国家秘密条例.lean#L26) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 39 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 40 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 41 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 42 条 · 转引依据与办理记录](条文补录14411.lean#L42) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 44 条 · 前件合读与禁止行为](条文补录15301.lean#L1163) · [第 45 条 · 何时开始施行](条文补录14407.lean#L73) |
| [新疆维吾尔自治区信息化促进条例](原文/新疆维吾尔自治区信息化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录14043.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L39) · [第 3 条 · 适用语境与履行义务](条文补录14128.lean#L1167) · [4](新疆维吾尔自治区信息化促进条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录14075.lean#L11) · [第 6 条 · 两项措施逐项核对](条文补录14106.lean#L202) · [第 7 条 · 表彰和奖励适用对象核对](条文补录14026.lean#L12) · [8](新疆维吾尔自治区信息化促进条例.lean#L26) · [第 9 条 · 机构身份与职责记录](条文补录14089.lean#L1774) · [第 10 条 · 机构身份与应办事项记录](条文补录14089.lean#L1792) · [第 11 条 · 指定事件之后的办理记录](条文补录14051.lean#L282) · [第 12 条 · 完整前件与应办分支](条文补录14030.lean#L300) · [第 13 条 · 事项及完整规范内容核对·禁止行为](条文补录15201.lean#L11) · [第 14 条 · 机构身份与应办事项记录](条文补录14090.lean#L10) · [第 15 条 · 指定事件之后的办理记录](条文补录14051.lean#L298) · [第 16 条 · 计量要求的包含式下限](条文补录14076.lean#L11) · [第 17 条 · 适用语境与履行义务](条文补录14128.lean#L1184) · [第 18 条 · 机构身份与应办事项记录](条文补录14090.lean#L28) · [第 19 条 · 机构身份与应办事项记录](条文补录14090.lean#L46) · [第 20 条 · 同句分段核对义务与义务](条文补录14101.lean#L408) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L64) · [第 22 条 · 层级履行核对](条文补录14057.lean#L13) · [第 23 条 · 转引依据与办理记录](条文补录14069.lean#L346) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 25 条 · 机构身份与应办事项记录](条文补录14090.lean#L82) · [第 26 条 · 同一义务下的连续要求记录](条文补录14004.lean#L300) · [第 27 条 · 可选行为记录](条文补录14099.lean#L31) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 29 条 · 同一义务下的连续要求记录](条文补录14004.lean#L317) · [第 30 条 · 转引依据与办理记录](条文补录14812.lean#L10) · [第 31 条 · 主语或事项与履行记录](条文补录14044.lean#L210) · [第 32 条 · 转引依据与办理记录](条文补录14069.lean#L362) · [第 33 条 · 机构身份与应办事项记录](条文补录14090.lean#L100) · [第 34 条 · 适用语境与履行义务](条文补录14128.lean#L1201) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 36 条 · 同一义务下的连续要求记录](条文补录14004.lean#L334) · [第 37 条 · 适用语境与履行义务](条文补录14128.lean#L1218) · [第 38 条 · 适用语境与履行义务](条文补录14128.lean#L1235) · [第 39 条 · 正向行为及其限定核对](条文补录14115.lean#L92) · [第 40 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 41 条 · 刑事责任分支](条文补录14124.lean#L39) · [第 42 条 · 列举行为择一核对](条文补录14011.lean#L25) · [第 43 条 · 责令事项及前提核对](条文补录14033.lean#L353) · [第 44 条 · 处分对象及认定核对](条文补录14033.lean#L371) · [第 45 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L29) · [第 46 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L84) · [第 47 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 48 条 · 何时开始施行](条文补录14201.lean#L301) |
| [新疆维吾尔自治区信访条例](原文/新疆维吾尔自治区信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251) | 19 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L317) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L101) · [第 3 条 · 机构身份与应办事项记录](条文补录14090.lean#L118) · [第 4 条 · 同句分段核对义务与义务](条文补录14101.lean#L426) · [第 5 条 · 机构身份与应办事项记录](条文补录14090.lean#L136) · [第 6 条 · 转引依据与办理记录](条文补录14069.lean#L378) · [第 7 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [9](新疆维吾尔自治区信访条例.lean#L11) · [第 10 条 · 逐项要求的履行记录](条文补录14047.lean#L335) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 12 条 · 制度运行与推行核对](条文补录14072.lean#L41) · [13](新疆维吾尔自治区信访条例.lean#L30) · [第 14 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L174) · [第 15 条 · 处分对象及认定核对](条文补录14033.lean#L389) · [第 16 条 · 刑事责任分支](条文补录14124.lean#L52) · [第 17 条 · 责令事项及前提核对](条文补录14033.lean#L407) · [第 18 条 · 参照依据与可比性记录](条文补录14069.lean#L394) · [第 19 条 · 何时开始施行](条文补录14201.lean#L315) |
| [新疆维吾尔自治区公共图书馆条例](原文/新疆维吾尔自治区公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L335) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L116) · [第 3 条 · 同句分段核对义务与禁止](条文补录14101.lean#L444) · [第 4 条 · 机构身份与职责记录](条文补录14090.lean#L154) · [第 5 条 · 机构身份与应办事项记录](条文补录14090.lean#L172) · [第 6 条 · 机构身份与应办事项记录](条文补录14090.lean#L190) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L208) · [第 8 条 · 完整前件与应办分支](条文补录14030.lean#L317) · [第 9 条 · 机构身份与应办事项记录](条文补录14090.lean#L226) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 12 条 · 地方制度涉及的职责范围与受益对象](条文补录39201.lean#L41) · [第 13 条 · 适用语境与履行义务](条文补录14128.lean#L1252) · [第 14 条 · 适用语境与履行义务](条文补录14128.lean#L1269) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L244) · [第 16 条 · 适用语境与履行义务](条文补录14128.lean#L1286) · [第 17 条 · 适用语境与履行义务](条文补录14128.lean#L1303) · [第 18 条 · 同一义务下的连续要求记录](条文补录14004.lean#L351) · [19](新疆维吾尔自治区公共图书馆条例.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L262) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L280) · [第 22 条 · 正向行为及其限定核对](条文补录14115.lean#L108) · [23](新疆维吾尔自治区公共图书馆条例.lean#L31) · [第 24 条 · 适用语境与履行义务](条文补录14128.lean#L1320) · [第 25 条 · 同一义务下的连续要求记录](条文补录14004.lean#L368) · [第 26 条 · 适用语境与履行义务](条文补录14128.lean#L1337) · [第 27 条 · 同一义务下的连续要求记录](条文补录14004.lean#L385) · [第 28 条 · 转引依据与办理记录](条文补录14069.lean#L410) · [第 29 条 · 适用语境与履行义务](条文补录14128.lean#L1354) · [第 30 条 · 工作措施与目标分列核对](条文补录14106.lean#L221) · [第 31 条 · 单项政策用词核对](条文补录14109.lean#L10) · [第 32 条 · 两项措施逐项核对](条文补录14106.lean#L240) · [第 33 条 · 工作措施与目标分列核对](条文补录14106.lean#L259) · [第 34 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L11) · [第 35 条 · 何时开始施行](条文补录14201.lean#L332) |
| [新疆维吾尔自治区公路建设工程质量监督管理条例](原文/新疆维吾尔自治区公路建设工程质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L353) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L131) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L102) · [第 4 条 · 并列工作原则逐项记录](条文补录14110.lean#L29) · [第 5 条 · 属地管辖及办理职责核对](条文补录14087.lean#L11) · [第 6 条 · 机构身份与应办事项记录](条文补录14090.lean#L298) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L316) · [第 8 条 · 机构身份与应办事项记录](条文补录14090.lean#L334) · [第 9 条 · 适用语境与履行义务](条文补录14128.lean#L1371) · [10](新疆维吾尔自治区公路建设工程质量监督管理条例.lean#L11) · [第 11 条 · 同句分段核对义务与可选行为](条文补录14101.lean#L462) · [第 12 条 · 同一办理主体的机构身份与禁止事项记录](条文补录17601.lean#L10) · [第 13 条 · 向字限定与同案行为核对](条文补录14021.lean#L11) · [第 14 条 · 机构身份与应办事项记录](条文补录14090.lean#L352) · [第 15 条 · 明确事项核对](条文补录14042.lean#L12) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 17 条 · 完整前件与应办分支](条文补录14030.lean#L334) · [第 18 条 · 义务限定核对·依据或标准](条文补录14114.lean#L33) · [第 19 条 · 机构身份与应办事项记录](条文补录14090.lean#L370) · [第 20 条 · 转引依据与办理记录](条文补录14069.lean#L426) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L388) · [第 22 条 · 正向行为及其限定核对](条文补录14115.lean#L124) · [第 23 条 · 完整前件与禁止分支](条文补录14030.lean#L351) · [24](新疆维吾尔自治区公路建设工程质量监督管理条例.lean#L26) · [第 25 条 · 完整前件与禁止分支](条文补录14030.lean#L368) · [第 26 条 · 机构身份与应办事项记录](条文补录14090.lean#L406) · [第 27 条 · 机构身份与应办事项记录](条文补录14090.lean#L424) · [第 28 条 · 机构身份与应办事项记录](条文补录14090.lean#L442) · [第 29 条 · 正向行为及其限定核对](条文补录14115.lean#L140) · [第 30 条 · 条件与行为同案核对](条文补录14086.lean#L11) · [第 31 条 · 禁令和禁令分句分别核对](条文补录14141.lean#L92) · [第 32 条 · 指定事件之前的办理记录](条文补录14051.lean#L314) · [第 33 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L29) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L684) · [第 35 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 36 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L29) · [第 37 条 · 公路试验检测委托冲突](条文补录38401.lean#L6) · [第 38 条 · 机构身份与应办事项记录](条文补录14090.lean#L460) · [第 39 条 · 列举前两项分别核对](条文补录14056.lean#L45) · [第 40 条 · 义务和义务分句分别核对](条文补录14141.lean#L108) · [第 41 条 · 机构身份与应办事项记录](条文补录14090.lean#L478) · [第 42 条 · 列举行为择一核对](条文补录14011.lean#L39) · [第 43 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 45 条 · 列举行为择一核对](条文补录14011.lean#L53) · [第 46 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 47 条 · 转引依据与办理记录](条文补录14069.lean#L442) · [第 48 条 · 列举行为择一核对](条文补录14011.lean#L67) · [第 49 条 · 何时开始施行](条文补录14201.lean#L346) |
| [新疆维吾尔自治区关键信息基础设施安全保护条例](原文/新疆维吾尔自治区关键信息基础设施安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa) | 23 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14423.lean#L11) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 4 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 5 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L94) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [7](新疆维吾尔自治区关键信息基础设施安全保护条例.lean#L11) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L1217) · [第 9 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L112) · [第 10 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L129) · [第 11 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L25) · [第 12 条 · 地方制度与区域适用事项](条文补录41401.lean#L194) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 15 条 · 地方制度与区域适用事项](条文补录41401.lean#L211) · [第 16 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 17 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L72) · [第 18 条 · 地方制度与区域适用事项](条文补录41401.lean#L228) · [第 19 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [20](新疆维吾尔自治区关键信息基础设施安全保护条例.lean#L27) · [第 21 条 · 刑事责任分支](条文补录14421.lean#L26) · [第 22 条 · 处罚条件及认定核对](条文补录14406.lean#L11) · [第 23 条 · 何时开始施行](条文补录14407.lean#L87) |
| [新疆维吾尔自治区农业机械化促进条例](原文/新疆维吾尔自治区农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L371) · [第 2 条 · 适用语境与履行义务](条文补录14128.lean#L1388) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L120) · [第 4 条 · 机构身份与应办事项记录](条文补录14090.lean#L496) · [第 5 条 · 适用语境与履行义务](条文补录14128.lean#L1405) · [第 6 条 · 直接负责事项](条文补录14075.lean#L26) · [第 7 条 · 适用语境与履行义务](条文补录14128.lean#L1422) · [第 8 条 · 单项政策用词核对](条文补录14109.lean#L29) · [第 9 条 · 同句分段核对义务与义务](条文补录14101.lean#L480) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L514) · [第 11 条 · 同一记录办理事项核对](条文补录14007.lean#L59) · [第 12 条 · 明示主体的整句履行义务](条文补录15005.lean#L11) · [13](新疆维吾尔自治区农业机械化促进条例.lean#L11) · [第 14 条 · 完整引文语境下的选择办理](条文补录17801.lean#L209) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L532) · [第 16 条 · 机构身份与应办事项记录](条文补录14090.lean#L550) · [第 17 条 · 完整前件与应办分支](条文补录14030.lean#L385) · [第 18 条 · 建立与健全事项](条文补录14077.lean#L12) · [第 19 条 · 正向行为及其限定核对](条文补录14819.lean#L12) · [第 20 条 · 正向行为及其限定核对](条文补录14115.lean#L156) · [第 21 条 · 指定主体实际经办的核对](条文补录14081.lean#L588) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 23 条 · 机构身份与应办事项记录](条文补录14090.lean#L568) · [第 24 条 · 同句分段核对义务与义务](条文补录14101.lean#L498) · [第 25 条 · 指定主体实际经办的核对](条文补录14081.lean#L605) · [第 26 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L192) · [第 27 条 · 机构身份与应办事项记录](条文补录14090.lean#L586) · [第 28 条 · 机构身份与应办事项记录](条文补录14090.lean#L604) · [第 29 条 · 适用语境与履行义务](条文补录14128.lean#L1439) · [第 30 条 · 机构身份与应办事项记录](条文补录14090.lean#L622) · [第 31 条 · 机构身份与应办事项记录](条文补录14090.lean#L640) · [第 32 条 · 首项核对办理要求](条文补录17501.lean#L201) · [第 33 条 · 机构身份与应办事项记录](条文补录14090.lean#L658) · [第 34 条 · 机构身份与可选事项记录](条文补录14090.lean#L676) · [第 35 条 · 转引依据与办理记录](条文补录14069.lean#L458) · [第 36 条 · 工作措施与目标分列核对](条文补录14106.lean#L278) · [第 37 条 · 机构身份与应办事项记录](条文补录14090.lean#L694) · [第 38 条 · 同句分段核对义务与义务](条文补录14101.lean#L516) · [39](新疆维吾尔自治区农业机械化促进条例.lean#L33) · [第 40 条 · 处分对象与直接责任核对](条文补录14038.lean#L11) · [第 41 条 · 列举行为择一核对](条文补录14011.lean#L81) · [第 42 条 · 刑事责任分支](条文补录14124.lean#L65) · [第 43 条 · 转引依据与办理记录](条文补录14069.lean#L474) · [第 44 条 · 何时开始施行](条文补录14201.lean#L360) |
| [新疆维吾尔自治区农业机械安全监督管理条例](原文/新疆维吾尔自治区农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L138) · [第 3 条 · 完整前件与适用依据分支](条文补录14030.lean#L402) · [第 4 条 · 机构身份与应办事项记录](条文补录14090.lean#L712) · [第 5 条 · 机构身份与职责记录](条文补录14090.lean#L730) · [第 6 条 · 多项原则分项复核](条文补录14059.lean#L26) · [第 7 条 · 触发事实下的义务记录](条文补录14050.lean#L30) · [第 8 条 · 前件和对应事项之同时办理](条文补录19501.lean#L116) · [第 9 条 · 单项禁止记录核对](条文补录14016.lean#L52) · [第 10 条 · 条件或办理时点对应的完整前件与禁止分支](条文补录17401.lean#L62) · [第 11 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [第 12 条 · 直接禁止行为](条文补录14126.lean#L13) · [第 13 条 · 明示必要前提与行为顺序](条文补录23301.lean#L40) · [第 14 条 · 适用语境与禁止行为](条文补录14128.lean#L1456) · [第 15 条 · 列举禁令的行为命中](条文补录14047.lean#L352) · [第 16 条 · 活动期间的办理记录](条文补录14051.lean#L330) · [17](新疆维吾尔自治区农业机械安全监督管理条例.lean#L11) · [第 18 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L12) · [第 19 条 · 对应履行行为与禁止行为](条文补录14080.lean#L12) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L748) · [第 21 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 22 条 · 指定主体实际经办的核对](条文补录14081.lean#L622) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L1235) · [第 24 条 · 地方制度与区域适用事项](条文补录41401.lean#L245) · [第 25 条 · 地方制度与区域适用事项](条文补录41401.lean#L262) · [第 26 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [27](新疆维吾尔自治区农业机械安全监督管理条例.lean#L25) · [第 28 条 · 责令事项及前提核对](条文补录14033.lean#L425) · [第 29 条 · 刑事责任分支](条文补录14124.lean#L78) · [第 30 条 · 完整引文语境下的履行义务](条文补录17801.lean#L227) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 32 条 · 何时开始施行](条文补录14201.lean#L374) |
| [新疆维吾尔自治区农村公路条例](原文/新疆维吾尔自治区农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L389) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L146) · [第 3 条 · 原则的逐项及关联记录](条文补录14110.lean#L46) · [第 4 条 · 机构身份与应办事项记录](条文补录14090.lean#L766) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L639) · [第 6 条 · 机构身份与应办事项记录](条文补录14090.lean#L784) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L802) · [第 8 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L534) · [第 9 条 · 地方事项的权利保障与职责](条文补录36101.lean#L7) · [第 10 条 · 指定主体实际经办的核对](条文补录14081.lean#L656) · [第 11 条 · 指定主体实际经办的核对](条文补录14081.lean#L673) · [12](新疆维吾尔自治区农村公路条例.lean#L11) · [第 13 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L30) · [第 14 条 · 决定审批主体](条文补录14037.lean#L25) · [第 15 条 · 可选组织及规划](条文补录14039.lean#L12) · [第 16 条 · 机构身份与应办事项记录](条文补录14090.lean#L820) · [第 17 条 · 机构身份与应办事项记录](条文补录14090.lean#L838) · [第 18 条 · 后续时点下的义务记录](条文补录14050.lean#L47) · [第 19 条 · 经准许或通过后的事项时序](条文补录14119.lean#L30) · [第 20 条 · 同一义务下的连续要求记录](条文补录14004.lean#L402) · [第 21 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 22 条 · 指定主体实际经办的核对](条文补录14081.lean#L690) · [第 23 条 · 转引依据与办理记录](条文补录14069.lean#L490) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 25 条 · 工作措施与目标分列核对](条文补录14106.lean#L297) · [第 26 条 · 工作措施与目标分列核对](条文补录14106.lean#L316) · [第 27 条 · 加强工作](条文补录14008.lean#L12) · [第 28 条 · 机构身份与应办事项记录](条文补录14090.lean#L856) · [第 29 条 · 列举事项的分项归属](条文补录14047.lean#L369) · [第 30 条 · 转引依据与办理记录](条文补录14069.lean#L506) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 32 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 33 条 · 适用语境与履行义务](条文补录14128.lean#L1473) · [34](新疆维吾尔自治区农村公路条例.lean#L28) · [第 35 条 · 适用语境与履行义务](条文补录14128.lean#L1490) · [第 36 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L41) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 38 条 · 机构身份与应办事项记录](条文补录14090.lean#L874) · [第 39 条 · 指定主体实际经办的核对](条文补录14081.lean#L707) · [第 40 条 · 同一义务下的连续要求记录](条文补录14004.lean#L419) · [第 41 条 · 适用语境与履行义务](条文补录14128.lean#L1507) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 43 条 · 适用语境与选择办理](条文补录14128.lean#L1524) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 45 条 · 处分对象及认定核对](条文补录14033.lean#L443) · [第 46 条 · 处理依据转引核对](条文补录14033.lean#L461) · [第 47 条 · 条件许可行为](条文补录14105.lean#L12) · [第 48 条 · 责令事项及前提核对](条文补录14033.lean#L479) · [第 49 条 · 转引依据与办理记录](条文补录14069.lean#L522) · [第 50 条 · 何时开始施行](条文补录14201.lean#L388) |
| [新疆维吾尔自治区农村集体经济组织资产管理条例](原文/新疆维吾尔自治区农村集体经济组织资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L407) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L53) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L156) · [第 4 条 · 授权范围和办理记录](条文补录14017.lean#L29) · [第 5 条 · 分句前提与独立行权核查](条文补录19701.lean#L28) · [第 6 条 · 列举前两项归类核对](条文补录14056.lean#L62) · [第 7 条 · 并列主体的权利行使](条文补录14112.lean#L26) · [第 8 条 · 适用语境与履行义务](条文补录14128.lean#L1541) · [第 9 条 · 机构身份与权利行使记录](条文补录14090.lean#L892) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L910) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L928) · [第 12 条 · 指定主体实际经办的核对](条文补录14081.lean#L724) · [第 13 条 · 明示选择分句的行使与保留](条文补录30201.lean#L55) · [14](新疆维吾尔自治区农村集体经济组织资产管理条例.lean#L11) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 16 条 · 并列主体的禁止行为](条文补录14112.lean#L41) · [第 17 条 · 制度运行与推行核对](条文补录14072.lean#L56) · [18](新疆维吾尔自治区农村集体经济组织资产管理条例.lean#L29) · [第 19 条 · 建立与健全事项](条文补录14077.lean#L25) · [第 20 条 · 按项核对办理要求](条文补录14061.lean#L63) · [第 21 条 · 适用语境与履行义务](条文补录14128.lean#L1558) · [第 22 条 · 择一事由的触发](条文补录14047.lean#L386) · [第 23 条 · 责令事项及前提核对](条文补录14033.lean#L497) · [第 24 条 · 完整引文语境下的履行义务](条文补录17801.lean#L245) · [第 25 条 · 参照依据与可比性记录](条文补录14069.lean#L538) · [第 26 条 · 指定主体实际经办的核对](条文补录14081.lean#L741) · [第 27 条 · 何时开始施行](条文补录14201.lean#L402) |
| [新疆维吾尔自治区农田地膜管理条例](原文/新疆维吾尔自治区农田地膜管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L425) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L161) · [第 3 条 · 适用语境与履行义务](条文补录14128.lean#L1575) · [第 4 条 · 按项核对办理要求](条文补录14061.lean#L80) · [第 5 条 · 机构身份与职责记录](条文补录14090.lean#L946) · [第 6 条 · 机构身份与职责记录](条文补录14090.lean#L964) · [第 7 条 · 适用语境与履行义务](条文补录14128.lean#L1592) · [第 8 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 9 条 · 适用语境与履行义务](条文补录14128.lean#L1609) · [10](新疆维吾尔自治区农田地膜管理条例.lean#L11) · [第 11 条 · 转引依据与办理记录](条文补录14069.lean#L554) · [第 12 条 · 机构身份与应办事项记录](条文补录14090.lean#L982) · [第 13 条 · 机构身份与应办事项记录](条文补录14090.lean#L1000) · [第 14 条 · 机构身份与应办事项记录](条文补录14090.lean#L1018) · [第 15 条 · 政策表述与事项](条文补录14108.lean#L13) · [第 16 条 · 机构身份与应办事项记录](条文补录14090.lean#L1036) · [第 17 条 · 转引依据与办理记录](条文补录14069.lean#L570) · [第 18 条 · 机构身份与应办事项记录](条文补录14090.lean#L1054) · [19](新疆维吾尔自治区农田地膜管理条例.lean#L27) · [第 20 条 · 处分对象及认定核对](条文补录14033.lean#L515) · [第 21 条 · 责令事项及前提核对](条文补录14033.lean#L533) · [第 22 条 · 责令事项及前提核对](条文补录14033.lean#L551) · [第 23 条 · 责令事项及前提核对](条文补录14033.lean#L569) · [第 24 条 · 转引依据与办理记录](条文补录14069.lean#L586) · [第 25 条 · 何时开始施行](条文补录14201.lean#L419) |
| [新疆维吾尔自治区农田水利条例](原文/新疆维吾尔自治区农田水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L443) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L176) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L436) · [第 4 条 · 机构身份与应办事项记录](条文补录14090.lean#L1072) · [第 5 条 · 授权范围和办理记录](条文补录14017.lean#L46) · [6](新疆维吾尔自治区农田水利条例.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L1090) · [第 8 条 · 机构身份与应办事项记录](条文补录14090.lean#L1108) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 10 条 · 同一义务下的连续要求记录](条文补录14004.lean#L453) · [第 11 条 · 适用语境与履行义务](条文补录14128.lean#L1626) · [第 12 条 · 适用语境与履行义务](条文补录14128.lean#L1643) · [第 13 条 · 完整前件与应办分支](条文补录14030.lean#L419) · [14](新疆维吾尔自治区农田水利条例.lean#L28) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L1126) · [第 16 条 · 同一义务下的连续要求记录](条文补录14004.lean#L470) · [第 17 条 · 机构身份与应办事项记录](条文补录14090.lean#L1144) · [第 18 条 · 机构身份与应办事项记录](条文补录14090.lean#L1162) · [第 19 条 · 机构身份与职责记录](条文补录14090.lean#L1180) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L1198) · [第 21 条 · 政策表述与事项](条文补录14108.lean#L27) · [第 22 条 · 机构身份与应办事项记录](条文补录14090.lean#L1216) · [第 23 条 · 并列主体的权利行使](条文补录14112.lean#L56) · [第 24 条 · 机构身份与应办事项记录](条文补录14090.lean#L1234) · [第 25 条 · 机构身份与应办事项记录](条文补录14090.lean#L1252) · [第 26 条 · 机构身份与应办事项记录](条文补录14090.lean#L1270) · [第 27 条 · 处分对象及认定核对](条文补录14033.lean#L587) · [第 28 条 · 转引依据与办理记录](条文补录14069.lean#L602) · [第 29 条 · 何时开始施行](条文补录14201.lean#L433) |
| [新疆维吾尔自治区南疆地区普及高中阶段教育条例](原文/新疆维吾尔自治区南疆地区普及高中阶段教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L461) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L174) · [第 3 条 · 适用语境与履行义务](条文补录14128.lean#L1660) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 5 条 · 工作措施与目标分列核对](条文补录14106.lean#L335) · [第 6 条 · 工作措施与目标分列核对](条文补录14106.lean#L354) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录14040.lean#L11) · [第 8 条 · 机构身份与职责记录](条文补录14090.lean#L1288) · [第 9 条 · 机构身份与应办事项记录](条文补录14090.lean#L1306) · [第 10 条 · 工作措施与目标分列核对](条文补录14106.lean#L373) · [11](新疆维吾尔自治区南疆地区普及高中阶段教育条例.lean#L11) · [第 12 条 · 机构身份与应办事项记录](条文补录14090.lean#L1324) · [第 13 条 · 制度建立和完善分项核对](条文补录14072.lean#L71) · [14](新疆维吾尔自治区南疆地区普及高中阶段教育条例.lean#L29) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L1342) · [第 16 条 · 正向行为及其限定核对](条文补录14115.lean#L172) · [第 17 条 · 制度建设动作核对](条文补录14072.lean#L86) · [第 18 条 · 主语或事项与履行记录](条文补录14044.lean#L228) · [第 19 条 · 适用语境与履行义务](条文补录14128.lean#L1677) · [第 20 条 · 备案报送路径与载明机关](条文补录14055.lean#L10) · [第 21 条 · 机构身份与可选事项记录](条文补录14090.lean#L1360) · [第 22 条 · 机构身份与应办事项记录](条文补录14090.lean#L1378) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1289) · [第 24 条 · 按项核对明列禁止](条文补录14061.lean#L97) · [第 25 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L199) · [第 26 条 · 指定主体实际经办的核对](条文补录14081.lean#L758) · [第 27 条 · 机构身份与应办事项记录](条文补录14090.lean#L1396) · [第 28 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L47) · [第 29 条 · 责令事项及前提核对](条文补录14033.lean#L605) · [第 30 条 · 责令事项及前提核对](条文补录14033.lean#L623) · [第 31 条 · 转引依据与办理记录](条文补录14069.lean#L618) · [第 32 条 · 何时开始施行](条文补录14201.lean#L447) |
| [新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例](原文/新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05) | 31 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L41) · [第 3 条 · 直接适用与事项核对](条文补录14402.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14424.lean#L130) · [第 5 条 · 同一义务下的连续要求记录](条文补录14401.lean#L11) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 7 条 · 适用语境与履行义务](条文补录14424.lean#L147) · [第 8 条 · 机构身份与应办事项记录](条文补录14414.lean#L10) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L1307) · [第 10 条 · 适用语境与行使权利](条文补录14424.lean#L164) · [11](新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例.lean#L11) · [12](新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例.lean#L26) · [第 13 条 · 完整前件与应办分支](条文补录14405.lean#L11) · [第 14 条 · 机构身份与应办事项记录](条文补录14414.lean#L28) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 17 条 · 主语或事项与履行记录](条文补录14409.lean#L12) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 19 条 · 指定主体实际经办的核对](条文补录14413.lean#L10) · [第 20 条 · 同句分段核对义务与义务](条文补录14415.lean#L30) · [第 21 条 · 赔偿和致损归属核对](条文补录14406.lean#L29) · [第 22 条 · 适用语境与禁止行为](条文补录14424.lean#L181) · [第 23 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 25 条 · 义务事项明示除外核对](条文补录14410.lean#L11) · [第 26 条 · 机构身份与应办事项记录](条文补录14414.lean#L46) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 28 条 · 许可条件与完整事项](条文补录14403.lean#L12) · [第 29 条 · 处分对象及认定核对](条文补录14406.lean#L47) · [第 30 条 · 完整引文语境下的履行义务](条文补录17801.lean#L263) · [第 31 条 · 何时开始施行](条文补录14407.lean#L101) |
| [新疆维吾尔自治区厂务公开条例](原文/新疆维吾尔自治区厂务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L479) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L191) · [第 3 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 4 条 · 并列工作原则逐项记录](条文补录14110.lean#L63) · [第 5 条 · 机构身份与职责记录](条文补录14090.lean#L1414) · [第 6 条 · 机构身份与职责记录](条文补录14090.lean#L1432) · [第 7 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L216) · [第 8 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L233) · [10](新疆维吾尔自治区厂务公开条例.lean#L11) · [第 11 条 · 同一事项中的两类活动记录](条文补录35001.lean#L28) · [第 12 条 · 适用语境与履行义务](条文补录14128.lean#L1694) · [13](新疆维吾尔自治区厂务公开条例.lean#L31) · [第 14 条 · 适用语境与履行义务](条文补录14129.lean#L11) · [第 15 条 · 适用语境与行使权利](条文补录14129.lean#L28) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 17 条 · 刑事责任分支](条文补录14124.lean#L91) · [第 18 条 · 何时开始施行](条文补录14201.lean#L461) |
| [新疆维吾尔自治区历史文化名城街区和历史建筑保护条例](原文/新疆维吾尔自治区历史文化名城街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L497) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L206) · [第 3 条 · 机构身份与职责记录](条文补录14090.lean#L1450) · [第 4 条 · 并列工作原则逐项记录](条文补录14110.lean#L80) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L775) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 7 条 · 择一事由的触发](条文补录14047.lean#L403) · [第 8 条 · 择一事由的触发](条文补录14047.lean#L420) · [第 9 条 · 适用语境与履行义务](条文补录14129.lean#L45) · [第 10 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L210) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L1468) · [第 12 条 · 机构身份与应办事项记录](条文补录14090.lean#L1486) · [第 13 条 · 适用语境与履行义务](条文补录14129.lean#L62) · [第 14 条 · 适用语境与履行义务](条文补录14129.lean#L79) · [第 15 条 · 指定事件之后的办理记录](条文补录14051.lean#L346) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 17 条 · 适用语境与履行义务](条文补录14129.lean#L96) · [第 18 条 · 适用语境与履行义务](条文补录14129.lean#L113) · [第 19 条 · 机构身份与应办事项记录](条文补录14090.lean#L1504) · [20](新疆维吾尔自治区历史文化名城街区和历史建筑保护条例.lean#L11) · [第 21 条 · 报请批准或通过与结果记录](条文补录14123.lean#L30) · [第 22 条 · 机构身份与应办事项记录](条文补录14090.lean#L1522) · [第 23 条 · 适用语境与履行义务](条文补录14129.lean#L130) · [第 24 条 · 机构身份与应办事项记录](条文补录14090.lean#L1540) · [第 25 条 · 转引依据与办理记录](条文补录14069.lean#L634) · [第 26 条 · 机构身份与应办事项记录](条文补录14090.lean#L1558) · [第 27 条 · 责令事项及前提核对](条文补录14033.lean#L641) · [28](新疆维吾尔自治区历史文化名城街区和历史建筑保护条例.lean#L29) · [第 29 条 · 责令改正事项核对](条文补录14035.lean#L11) · [第 30 条 · 转引依据与办理记录](条文补录14069.lean#L650) · [第 31 条 · 程度条件与前段情形分开核对](条文补录14029.lean#L228) · [第 32 条 · 指定主体共同办理的核对](条文补录14081.lean#L792) · [第 33 条 · 转引依据与办理记录](条文补录14069.lean#L666) · [第 34 条 · 何时开始施行](条文补录14201.lean#L475) |
| [新疆维吾尔自治区去极端化条例](原文/新疆维吾尔自治区去极端化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171) | 52 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L221) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L192) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L487) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 6 条 · 同一事项中的两类活动记录](条文补录35001.lean#L46) · [第 7 条 · 并列主体的行为义务](条文补录14112.lean#L71) · [第 8 条 · 表彰、奖励适用对象核对](条文补录14026.lean#L27) · [第 9 条 · 列举禁令的行为命中](条文补录14047.lean#L437) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L702) · [第 11 条 · 适用语境与履行义务](条文补录14129.lean#L147) · [第 12 条 · 义务和禁令分句分别核对](条文补录14141.lean#L124) · [第 13 条 · 适用语境与履行义务](条文补录14129.lean#L164) · [第 14 条 · 适用语境与履行义务](条文补录14129.lean#L181) · [第 15 条 · 同一义务下的连续要求记录](条文补录14004.lean#L504) · [第 16 条 · 机构身份与应办事项记录](条文补录14090.lean#L1576) · [第 17 条 · 机构身份与可选事项记录](条文补录14090.lean#L1594) · [第 18 条 · 机构身份与应办事项记录](条文补录14090.lean#L1612) · [第 19 条 · 机构身份与应办事项记录](条文补录14090.lean#L1630) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L1648) · [第 22 条 · 机构身份与应办事项记录](条文补录14090.lean#L1666) · [第 23 条 · 机构身份与应办事项记录](条文补录14090.lean#L1684) · [第 24 条 · 机构身份与应办事项记录](条文补录14090.lean#L1702) · [第 25 条 · 机构身份与应办事项记录](条文补录14090.lean#L1720) · [第 26 条 · 组织开展职责核对](条文补录14104.lean#L39) · [第 27 条 · 适用语境与履行义务](条文补录14129.lean#L198) · [第 28 条 · 立即办理](条文补录14111.lean#L13) · [第 29 条 · 机构身份与应办事项记录](条文补录14090.lean#L1738) · [第 30 条 · 机构身份与应办事项记录](条文补录14090.lean#L1756) · [第 31 条 · 机构身份与应办事项记录](条文补录14090.lean#L1774) · [第 32 条 · 适用语境与履行义务](条文补录14129.lean#L215) · [第 33 条 · 机构身份与应办事项记录](条文补录14090.lean#L1792) · [第 34 条 · 适用语境与履行义务](条文补录14129.lean#L232) · [35](新疆维吾尔自治区去极端化条例.lean#L11) · [第 36 条 · 适用语境与履行义务](条文补录14129.lean#L249) · [37](新疆维吾尔自治区去极端化条例.lean#L28) · [第 38 条 · 适用语境与履行义务](条文补录14129.lean#L266) · [第 39 条 · 机构身份与应办事项记录](条文补录14091.lean#L10) · [第 40 条 · 同一义务下的连续要求记录](条文补录14004.lean#L521) · [第 41 条 · 机构身份与应办事项记录](条文补录14091.lean#L28) · [第 42 条 · 机构身份与应办事项记录](条文补录14091.lean#L46) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 44 条 · 适用语境与履行义务](条文补录14129.lean#L283) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [第 46 条 · 适用语境与履行义务](条文补录14129.lean#L300) · [第 47 条 · 适用语境与履行义务](条文补录14129.lean#L317) · [第 48 条 · 适用语境与履行义务](条文补录14129.lean#L334) · [第 49 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 50 条 · 责令事项及前提核对](条文补录14033.lean#L659) · [第 51 条 · 转引依据与办理记录](条文补录14069.lean#L682) · [第 52 条 · 何时开始施行](条文补录14201.lean#L489) |
| [新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则](原文/新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30) | 49 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 组织构成及任职来源](条文补录23101.lean#L236) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L183) · [第 4 条 · 完整引文语境下的选择办理](条文补录17801.lean#L281) · [第 5 条 · 本地机关的归属和特定职务](条文补录31401.lean#L57) · [第 6 条 · 指定主体实际经办的核对](条文补录14081.lean#L809) · [第 7 条 · 同句分段核对义务与禁止](条文补录14101.lean#L552) · [第 8 条 · 职责清单中适用项目的记录](条文补录14047.lean#L454) · [第 9 条 · 指定主体作出决定的核对](条文补录14081.lean#L826) · [第 10 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 11 条 · 术语与末尾属类同一对象核对](条文补录14139.lean#L11) · [第 12 条 · 适用语境与选择办理](条文补录14129.lean#L351) · [第 13 条 · 指定事件之后的办理记录](条文补录14051.lean#L362) · [第 14 条 · 完整引文语境下的履行义务](条文补录17801.lean#L299) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 16 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 17 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L27) · [第 18 条 · 指定主体实际经办的核对](条文补录14081.lean#L843) · [第 19 条 · 单独分句中的选择办理](条文补录16401.lean#L119) · [第 20 条 · 完整前件与可选分支](条文补录14030.lean#L436) · [第 21 条 · 选举文字和人员配备](条文补录39301.lean#L7) · [第 22 条 · 主语或事项与履行记录](条文补录14044.lean#L246) · [第 23 条 · 条款指定单位与人员的关系](条文补录32903.lean#L22) · [24](新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则.lean#L11) · [第 25 条 · 适用语境与履行义务](条文补录14129.lean#L368) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 27 条 · 选民名单调整的依据和确认](条文补录34701.lean#L10) · [第 28 条 · 停止行使选举权利的决定来源和时间](条文补录33001.lean#L9) · [第 29 条 · 首项核对列明范围](条文补录17501.lean#L222) · [第 30 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [第 31 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 32 条 · 指定事件之前的办理记录](条文补录14051.lean#L378) · [33](新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则.lean#L26) · [第 34 条 · 适用语境与履行义务](条文补录14129.lean#L385) · [第 35 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L10) · [第 36 条 · 转引依据与办理记录](条文补录14069.lean#L698) · [第 37 条 · 义务限定核对·接收方](条文补录14114.lean#L54) · [第 38 条 · 单项禁止记录核对](条文补录14016.lean#L72) · [第 39 条 · 机构身份与应办事项记录](条文补录14091.lean#L64) · [第 40 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 41 条 · 单独分句中的选择办理](条文补录16401.lean#L155) · [第 42 条 · 完整前件与可选分支](条文补录14030.lean#L453) · [第 43 条 · 适用语境与禁止行为](条文补录14129.lean#L402) · [第 44 条 · 办理场合下的可选路径记录](条文补录14050.lean#L64) · [第 45 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 46 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 47 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L44) · [第 48 条 · 补充转引与本地空缺记录](条文补录14069.lean#L714) · [第 49 条 · 何时开始施行](条文补录18101.lean#L31) |
| [新疆维吾尔自治区发展规划条例](原文/新疆维吾尔自治区发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L515) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L210) · [第 3 条 · 完整前件与适用依据分支](条文补录14030.lean#L470) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L82) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L100) · [第 6 条 · 主语或事项与履行记录](条文补录14044.lean#L264) · [第 7 条 · 分类列举的正向归入](条文补录21201.lean#L34) · [第 8 条 · 列举事项的分项归属](条文补录14047.lean#L471) · [第 9 条 · 适用语境与履行义务](条文补录14129.lean#L419) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 11 条 · 列举事项的分项归属](条文补录14047.lean#L488) · [第 12 条 · 列举事项的分项归属](条文补录14047.lean#L505) · [第 13 条 · 按项核对办理规定](条文补录14061.lean#L114) · [第 14 条 · 适用语境与履行义务](条文补录14129.lean#L436) · [第 15 条 · 会同机构与办理环节](条文补录14062.lean#L11) · [第 16 条 · 指定主体实际经办的核对](条文补录14081.lean#L860) · [第 17 条 · 逐项要求的履行记录](条文补录14047.lean#L522) · [第 18 条 · 指定主体实际经办的核对](条文补录14081.lean#L877) · [第 19 条 · 会同机构与办理环节](条文补录14062.lean#L26) · [第 20 条 · 按项核对办理规定](条文补录14061.lean#L131) · [21](新疆维吾尔自治区发展规划条例.lean#L11) · [第 22 条 · 指定主体实际经办的核对](条文补录14081.lean#L894) · [第 23 条 · 指定事件之前的办理记录](条文补录14051.lean#L394) · [第 24 条 · 前置时点下的义务记录](条文补录14050.lean#L81) · [第 25 条 · 指定事件之前的办理记录](条文补录14051.lean#L410) · [第 26 条 · 完整前件与禁止分支](条文补录14030.lean#L487) · [第 27 条 · 完整前件与应办分支](条文补录14030.lean#L504) · [第 28 条 · 指定主体实际经办的核对](条文补录14081.lean#L911) · [29](新疆维吾尔自治区发展规划条例.lean#L27) · [第 30 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 31 条 · 指定事件之后的办理记录](条文补录14051.lean#L426) · [第 32 条 · 明示办理依据和办理记录](条文补录14017.lean#L63) · [第 33 条 · 机构身份与应办事项记录](条文补录14091.lean#L118) · [第 34 条 · 前件和对应事项之同时办理](条文补录19501.lean#L152) · [第 35 条 · 指定事件之后的办理记录](条文补录14051.lean#L442) · [第 36 条 · 择一事由的触发](条文补录14047.lean#L539) · [第 37 条 · 机构身份与应办事项记录](条文补录14091.lean#L136) · [第 38 条 · 机构身份与应办事项记录](条文补录14091.lean#L154) · [第 39 条 · 机构身份与应办事项记录](条文补录14091.lean#L172) · [第 40 条 · 完整前件与应办分支](条文补录14030.lean#L521) · [第 41 条 · 同句分段核对可选行为与义务](条文补录14101.lean#L570) · [第 42 条 · 责令事项及前提核对](条文补录14033.lean#L677) · [第 43 条 · 处分对象与直接责任核对](条文补录14038.lean#L27) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 45 条 · 何时开始施行](条文补录14201.lean#L503) |
| [新疆维吾尔自治区口岸经济发展促进条例](原文/新疆维吾尔自治区口岸经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L533) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L236) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 4 条 · 适用语境与履行义务](条文补录14129.lean#L453) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L928) · [第 6 条 · 工作措施与目标分列核对](条文补录14106.lean#L392) · [第 7 条 · 转引依据与办理记录](条文补录14069.lean#L730) · [8](新疆维吾尔自治区口岸经济发展促进条例.lean#L11) · [9](新疆维吾尔自治区口岸经济发展促进条例.lean#L26) · [第 10 条 · 同一义务下的连续要求记录](条文补录14004.lean#L538) · [第 11 条 · 机构身份与应办事项记录](条文补录14091.lean#L190) · [第 12 条 · 机构身份与应办事项记录](条文补录14091.lean#L208) · [第 13 条 · 机构身份与应办事项记录](条文补录14091.lean#L226) · [第 14 条 · 适用语境与履行义务](条文补录14129.lean#L470) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 16 条 · 机构身份与应办事项记录](条文补录14091.lean#L244) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 18 条 · 适用语境与履行义务](条文补录14129.lean#L487) · [第 19 条 · 机构身份与应办事项记录](条文补录14091.lean#L262) · [第 20 条 · 机构身份与应办事项记录](条文补录14091.lean#L280) · [第 21 条 · 地方制度与区域适用事项](条文补录41401.lean#L279) · [第 22 条 · 转引依据与办理记录](条文补录14069.lean#L746) · [第 23 条 · 同一义务下的连续要求记录](条文补录14004.lean#L555) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 25 条 · 两项措施逐项核对](条文补录14106.lean#L411) · [第 26 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L411) · [第 27 条 · 机构身份与应办事项记录](条文补录14091.lean#L298) · [第 28 条 · 同一义务下的连续要求记录](条文补录14004.lean#L572) · [第 29 条 · 义务履行逐份记录核对](条文补录14120.lean#L30) · [第 30 条 · 机构身份与应办事项记录](条文补录14091.lean#L316) · [第 31 条 · 机构身份与应办事项记录](条文补录14091.lean#L334) · [第 32 条 · 适用语境与履行义务](条文补录14129.lean#L504) · [第 33 条 · 机构身份与应办事项记录](条文补录14091.lean#L352) · [第 34 条 · 机构身份与应办事项记录](条文补录14091.lean#L370) · [第 35 条 · 机构身份与应办事项记录](条文补录14091.lean#L388) · [第 36 条 · 指定主体实际经办的核对](条文补录14081.lean#L945) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 39 条 · 机构身份与应办事项记录](条文补录14091.lean#L406) · [第 40 条 · 适用语境与履行义务](条文补录14129.lean#L521) · [第 41 条 · 处分对象及认定核对](条文补录14033.lean#L695) · [第 42 条 · 转引依据与办理记录](条文补录14069.lean#L762) · [第 43 条 · 何时开始施行](条文补录14201.lean#L517) |
| [新疆维吾尔自治区司法鉴定条例](原文/新疆维吾尔自治区司法鉴定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5) | 68 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L551) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L251) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L228) · [第 4 条 · 适用语境与禁止行为](条文补录14129.lean#L538) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L962) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L424) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 9 条 · 实际情况和需要核对](条文补录14003.lean#L26) · [第 10 条 · 指定事件之后的办理记录](条文补录14051.lean#L458) · [第 11 条 · 适用语境与禁止行为](条文补录14129.lean#L555) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L215) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 14 条 · 义务和义务分句分别核对](条文补录14141.lean#L140) · [第 15 条 · 同一义务下的连续要求记录](条文补录14004.lean#L589) · [第 16 条 · 列举情形择一核对](条文补录14011.lean#L95) · [第 17 条 · 按项核对办理要求](条文补录14061.lean#L148) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 19 条 · 明示前提的承办核对](条文补录14060.lean#L46) · [20](新疆维吾尔自治区司法鉴定条例.lean#L11) · [第 21 条 · 转引依据与办理记录](条文补录14069.lean#L778) · [第 22 条 · 适用语境与选择办理](条文补录14129.lean#L572) · [第 23 条 · 完整前件与应办分支](条文补录14030.lean#L538) · [第 24 条 · 同句分段核对义务与禁止](条文补录14101.lean#L588) · [第 25 条 · 直接禁止行为](条文补录14126.lean#L26) · [第 26 条 · 择一事由的触发](条文补录14047.lean#L556) · [第 27 条 · 列举情形择一核对](条文补录14011.lean#L109) · [第 28 条 · 转引依据与办理记录](条文补录14069.lean#L794) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 30 条 · 列举前两项归类核对](条文补录14056.lean#L79) · [第 31 条 · 完整前件与应办分支](条文补录14030.lean#L555) · [第 32 条 · 指定主体实际经办的核对](条文补录14081.lean#L979) · [第 33 条 · 完整前件与应办分支](条文补录14030.lean#L572) · [第 34 条 · 适用语境与选择办理](条文补录14129.lean#L589) · [第 35 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L284) · [第 36 条 · 择一事由的触发](条文补录14047.lean#L573) · [第 37 条 · 完整前件与应办分支](条文补录14030.lean#L589) · [第 38 条 · 适用语境与选择办理](条文补录14129.lean#L606) · [第 39 条 · 选择分支的明文例外](条文补录14137.lean#L66) · [第 40 条 · 应为事项正反记录核对](条文补录14028.lean#L52) · [第 41 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L301) · [第 42 条 · 择一事由的触发](条文补录14047.lean#L590) · [第 43 条 · 择一事由的触发](条文补录14047.lean#L607) · [第 44 条 · 同句分段核对义务与可选行为](条文补录14101.lean#L606) · [第 45 条 · 适用语境与履行义务](条文补录14129.lean#L623) · [第 46 条 · 择一事由的触发](条文补录14047.lean#L624) · [第 47 条 · 择一事由的触发](条文补录14047.lean#L641) · [第 48 条 · 同句分段核对义务与可选行为](条文补录14101.lean#L624) · [第 49 条 · 同句分段核对义务与禁止](条文补录14101.lean#L642) · [第 50 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 51 条 · 触发事实下的义务记录](条文补录14050.lean#L98) · [第 52 条 · 机构身份与应办事项记录](条文补录14091.lean#L442) · [第 53 条 · 列举事项的分项归属](条文补录14047.lean#L658) · [第 54 条 · 指定主体实际经办的核对](条文补录14081.lean#L996) · [第 55 条 · 完整前件与应办分支](条文补录14030.lean#L606) · [第 56 条 · 明列经办方与办理记录](条文补录14002.lean#L72) · [57](新疆维吾尔自治区司法鉴定条例.lean#L30) · [第 58 条 · 责令停止事项核对](条文补录14035.lean#L26) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 61 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 62 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L318) · [第 63 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 64 条 · 指定主体实际经办的核对](条文补录14081.lean#L1013) · [第 65 条 · 追责前提及认定核对](条文补录14033.lean#L713) · [第 66 条 · 参照依据与可比性记录](条文补录14069.lean#L810) · [第 67 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 68 条 · 何时开始施行](条文补录14201.lean#L531) |
| [新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例](原文/新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L569) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录14139.lean#L26) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L606) · [第 5 条 · 明示承办与办理环节](条文补录14014.lean#L42) · [第 6 条 · 机构身份与职责记录](条文补录14091.lean#L460) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L478) · [第 8 条 · 适用语境与履行义务](条文补录14129.lean#L640) · [第 9 条 · 机构身份与应办事项记录](条文补录14091.lean#L496) · [第 10 条 · 列举事项的分项归属](条文补录14047.lean#L675) · [第 11 条 · 列举事项的分项归属](条文补录14047.lean#L692) · [第 12 条 · 登记备案要求](条文补录14027.lean#L11) · [第 13 条 · 列举事项的分项归属](条文补录14047.lean#L709) · [第 14 条 · 转引依据与办理记录](条文补录14069.lean#L826) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L514) · [第 16 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L660) · [第 17 条 · 完整前件与可选分支](条文补录14030.lean#L623) · [第 18 条 · 择一事由的触发](条文补录14047.lean#L726) · [第 19 条 · 适用语境与选择办理](条文补录14129.lean#L657) · [第 20 条 · 机构身份与应办事项记录](条文补录14091.lean#L532) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 22 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L48) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1523) · [第 24 条 · 指定事件之后的办理记录](条文补录14051.lean#L474) · [第 25 条 · 机构身份与职责记录](条文补录14091.lean#L550) · [26](新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 28 条 · 适用语境与履行义务](条文补录14129.lean#L674) · [第 29 条 · 完整前件与应办分支](条文补录14030.lean#L640) · [第 30 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L79) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 32 条 · 责令事项及前提核对](条文补录14033.lean#L731) · [第 33 条 · 完整前件与应办分支](条文补录14030.lean#L657) · [第 34 条 · 完整前件与可选分支](条文补录14030.lean#L674) · [35](新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L41) · [第 36 条 · 按项核对择一事由](条文补录14061.lean#L165) · [第 37 条 · 完整前件与可选分支](条文补录14030.lean#L691) · [第 38 条 · 完整前件与应办分支](条文补录14030.lean#L708) · [第 39 条 · 指定事件之后的办理记录](条文补录14051.lean#L490) · [第 40 条 · 指定事件之后的办理记录](条文补录14051.lean#L506) · [第 41 条 · 完整前件与应办分支](条文补录14030.lean#L725) · [第 42 条 · 机构身份与应办事项记录](条文补录14091.lean#L568) · [第 43 条 · 指定事件之后的办理记录](条文补录14051.lean#L522) · [第 44 条 · 机构身份与应办事项记录](条文补录14091.lean#L586) · [第 45 条 · 机构身份与应办事项记录](条文补录14091.lean#L604) · [第 46 条 · 机构身份与应办事项记录](条文补录14091.lean#L622) · [第 47 条 · 指定事件之后的办理记录](条文补录14051.lean#L538) · [第 48 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L93) · [第 49 条 · 机构身份与应办事项记录](条文补录14091.lean#L640) · [第 50 条 · 机构身份与应办事项记录](条文补录14091.lean#L658) · [第 51 条 · 完整前件与可选分支](条文补录14030.lean#L742) · [第 52 条 · 机构身份与应办事项记录](条文补录14091.lean#L676) · [第 53 条 · 义务和选项分句分别核对](条文补录14141.lean#L156) · [第 54 条 · 参照依据与可比性记录](条文补录14069.lean#L842) · [第 55 条 · 转引依据与办理记录](条文补录14069.lean#L858) · [第 56 条 · 适用语境与履行义务](条文补录14129.lean#L691) · [第 57 条 · 工作措施与目标分列核对](条文补录14106.lean#L430) · [第 58 条 · 何时开始施行](条文补录14201.lean#L545) |
| [新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例](原文/新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5) | 20 | [第 1 条 · 制定目的与明列依据核对](条文补录14045.lean#L587) · [第 2 条 · 适用语境与履行义务](条文补录14129.lean#L708) · [第 3 条 · 明示办理依据和办理记录](条文补录14017.lean#L80) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L1030) · [6](新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例.lean#L11) · [第 7 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L678) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L694) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [10](新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例.lean#L26) · [第 11 条 · 指定事件之后的办理记录](条文补录14051.lean#L554) · [第 12 条 · 转引依据与办理记录](条文补录14069.lean#L874) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L890) · [第 14 条 · 义务和禁令分句分别核对](条文补录14141.lean#L172) · [第 15 条 · 列举禁令的行为命中](条文补录14047.lean#L743) · [第 16 条 · 明列事项的承办核对](条文补录14060.lean#L63) · [第 17 条 · 列举行为择一核对](条文补录14011.lean#L123) · [第 18 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 19 条 · 完整引文语境下的履行义务](条文补录17801.lean#L317) · [第 20 条 · 何时开始施行](条文补录14201.lean#L559) |
| [新疆维吾尔自治区商品交易市场管理条例](原文/新疆维吾尔自治区商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L605) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L246) · [第 3 条 · 适用语境与履行义务](条文补录14129.lean#L725) · [第 4 条 · 机构身份与职责记录](条文补录14815.lean#L10) · [第 5 条 · 并列工作原则逐项记录](条文补录14110.lean#L97) · [第 6 条 · 并列工作原则逐项记录](条文补录14110.lean#L114) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L712) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L730) · [第 9 条 · 适用语境与履行义务](条文补录14129.lean#L742) · [第 10 条 · 逐项要求的履行记录](条文补录14047.lean#L760) · [第 11 条 · 同句分段核对义务与义务](条文补录14101.lean#L696) · [12](新疆维吾尔自治区商品交易市场管理条例.lean#L11) · [第 13 条 · 指定事件之后的办理记录](条文补录14051.lean#L570) · [第 14 条 · 机构身份与应办事项记录](条文补录14091.lean#L748) · [15](新疆维吾尔自治区商品交易市场管理条例.lean#L39) · [第 16 条 · 列举事项的分项归属](条文补录14047.lean#L777) · [第 17 条 · 适用语境与履行义务](条文补录14129.lean#L759) · [第 18 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L352) · [第 19 条 · 同一义务下的连续要求记录](条文补录14004.lean#L623) · [第 20 条 · 赔偿和致损归属核对](条文补录14033.lean#L749) · [第 21 条 · 禁令和禁令分句分别核对](条文补录14141.lean#L188) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L191) · [第 23 条 · 列举事项的分项归属](条文补录14047.lean#L794) · [第 24 条 · 义务和禁令分句分别核对](条文补录14141.lean#L204) · [第 25 条 · 适用语境与履行义务](条文补录14129.lean#L776) · [第 26 条 · 完整前件与适用依据分支](条文补录14030.lean#L759) · [第 27 条 · 适用语境与履行义务](条文补录14129.lean#L793) · [第 28 条 · 适用语境与履行义务](条文补录14129.lean#L810) · [第 29 条 · 机构身份与应办事项记录](条文补录14091.lean#L766) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L317) · [第 31 条 · 列举禁令的行为命中](条文补录14047.lean#L811) · [第 32 条 · 适用语境与履行义务](条文补录14129.lean#L827) · [第 33 条 · 职责清单中适用项目的记录](条文补录14047.lean#L828) · [第 34 条 · 前件合读与选择办理](条文补录15301.lean#L1559) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [第 36 条 · 禁止分支的明文例外](条文补录14137.lean#L84) · [第 37 条 · 机构身份与应办事项记录](条文补录14091.lean#L784) · [第 38 条 · 并列主体的禁止行为](条文补录14112.lean#L86) · [第 39 条 · 主语或事项与履行记录](条文补录14044.lean#L282) · [第 40 条 · 适用语境与行使权利](条文补录14129.lean#L844) · [第 41 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L243) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 44 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L28) · [第 45 条 · 刑事责任分支](条文补录14124.lean#L104) · [第 46 条 · 处分对象与直接责任核对](条文补录14038.lean#L43) · [第 47 条 · 条件许可行为](条文补录14105.lean#L25) · [第 48 条 · 转引依据与办理记录](条文补录14069.lean#L906) · [第 49 条 · 何时开始施行](条文补录14201.lean#L573) |
| [新疆维吾尔自治区喀什古城保护条例](原文/新疆维吾尔自治区喀什古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L623) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L67) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L640) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L802) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 6 条 · 可选行为记录](条文补录14099.lean#L50) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L820) · [8](新疆维吾尔自治区喀什古城保护条例.lean#L11) · [第 9 条 · 逐项要求的履行记录](条文补录14047.lean#L845) · [第 10 条 · 列举事项的分项归属](条文补录14047.lean#L862) · [第 11 条 · 主语或事项与履行记录](条文补录14044.lean#L300) · [第 12 条 · 适用语境与履行义务](条文补录14129.lean#L861) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L368) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 15 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 16 条 · 明示不符合或违反情形的依据核验](条文补录31301.lean#L43) · [第 17 条 · 指定主体实际经办的核对](条文补录14081.lean#L1047) · [第 18 条 · 机构身份与应办事项记录](条文补录14091.lean#L838) · [第 19 条 · 机构身份与应办事项记录](条文补录14091.lean#L856) · [第 20 条 · 指定主体实际经办的核对](条文补录14081.lean#L1064) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 22 条 · 工作措施与目标分列核对](条文补录14106.lean#L449) · [第 23 条 · 机构身份与应办事项记录](条文补录14091.lean#L874) · [第 24 条 · 适用语境与选择办理](条文补录14129.lean#L878) · [第 25 条 · 列举事项的分项归属](条文补录14047.lean#L879) · [第 26 条 · 工作措施与目标分列核对](条文补录14106.lean#L468) · [27](新疆维吾尔自治区喀什古城保护条例.lean#L29) · [第 28 条 · 处分对象及认定核对](条文补录14033.lean#L767) · [第 29 条 · 转引依据与办理记录](条文补录14069.lean#L922) · [第 30 条 · 何时开始施行](条文补录14201.lean#L587) |
| [新疆维吾尔自治区国家建设项目审计监督条例](原文/新疆维吾尔自治区国家建设项目审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L641) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L264) · [第 3 条 · 主语或事项与履行记录](条文补录14044.lean#L318) · [第 4 条 · 适用语境与履行义务](条文补录14129.lean#L895) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L892) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L910) · [第 7 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L714) · [8](新疆维吾尔自治区国家建设项目审计监督条例.lean#L11) · [第 9 条 · 主语或事项与履行记录](条文补录14044.lean#L336) · [第 10 条 · 完整前件与应办分支](条文补录14030.lean#L776) · [第 11 条 · 列举事项的分项归属](条文补录14047.lean#L896) · [第 12 条 · 列举事项的分项归属](条文补录14047.lean#L913) · [13](新疆维吾尔自治区国家建设项目审计监督条例.lean#L29) · [第 14 条 · 刑事责任分支](条文补录14124.lean#L117) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L928) · [第 16 条 · 机构身份与应办事项记录](条文补录14091.lean#L946) · [第 17 条 · 处罚条件及认定核对](条文补录14033.lean#L785) · [第 18 条 · 同版引款前件](条文补录14024.lean#L12) · [第 19 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L96) · [第 20 条 · 刑事责任分支](条文补录14124.lean#L130) · [第 21 条 · 何时开始施行](条文补录14201.lean#L601) |
| [新疆维吾尔自治区国防教育条例](原文/新疆维吾尔自治区国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165) | 25 | [第 1 条 · 所引规范类别与依据范围](条文补录32007.lean#L9) · [第 2 条 · 所引规范类别与依据范围](条文补录32007.lean#L24) · [第 3 条 · 公民教育的权利及义务并存](条文补录32501.lean#L8) · [第 4 条 · 地方制度与区域适用事项](条文补录41401.lean#L296) · [5](新疆维吾尔自治区国防教育条例.lean#L11) · [第 6 条 · 行政区域与归属范围](条文补录32001.lean#L8) · [第 7 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L61) · [第 8 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L9) · [第 9 条 · 按并列称谓核对人员和机关范围](条文补录32010.lean#L8) · [第 10 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L84) · [第 11 条 · 条款指定单位与人员的关系](条文补录32903.lean#L35) · [第 12 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L78) · [13](新疆维吾尔自治区国防教育条例.lean#L32) · [第 14 条 · 教育类别的明示区分](条文补录32502.lean#L8) · [第 15 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L24) · [第 16 条 · 列举的两种以上主体身份](条文补录32003.lean#L8) · [第 17 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L47) · [第 18 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L95) · [第 19 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L7) · [第 20 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L9) · [第 21 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L25) · [第 22 条 · 责任承担和处理环节的核对](条文补录32301.lean#L8) · [第 23 条 · 明示责任条件和处理类别](条文补录32302.lean#L8) · [第 24 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L112) · [第 25 条 · 何时开始施行](条文补录32005.lean#L14) |
| [新疆维吾尔自治区地下水资源管理条例](原文/新疆维吾尔自治区地下水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L659) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L282) · [第 3 条 · 主语或事项与履行记录](条文补录14044.lean#L354) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L657) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L964) · [第 6 条 · 转引依据与办理记录](条文补录14069.lean#L938) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L982) · [第 8 条 · 同句分段核对义务与义务](条文补录14101.lean#L732) · [第 9 条 · 机构身份与应办事项记录](条文补录14091.lean#L1000) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 11 条 · 机构身份与应办事项记录](条文补录14091.lean#L1018) · [第 12 条 · 主语或事项与履行记录](条文补录14044.lean#L372) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L954) · [第 14 条 · 同句分段核对义务与义务](条文补录14101.lean#L750) · [15](新疆维吾尔自治区地下水资源管理条例.lean#L11) · [第 16 条 · 同一义务下的连续要求记录](条文补录14004.lean#L674) · [第 17 条 · 择一事由和适用性核对](条文补录14085.lean#L12) · [第 18 条 · 转引依据与办理记录](条文补录14069.lean#L970) · [19](新疆维吾尔自治区地下水资源管理条例.lean#L33) · [第 20 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L768) · [第 21 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 22 条 · 适用语境与履行义务](条文补录14129.lean#L912) · [第 23 条 · 完整前件与可选分支](条文补录14030.lean#L793) · [第 24 条 · 条文明列的对象与对应事项](条文补录46401.lean#L7) · [第 25 条 · 首项核对明列禁止](条文补录17501.lean#L264) · [第 26 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L335) · [第 27 条 · 机构身份与应办事项记录](条文补录14091.lean#L1036) · [第 28 条 · 同句分段核对义务与禁止](条文补录14101.lean#L786) · [第 29 条 · 机构身份与应办事项记录](条文补录14091.lean#L1054) · [第 30 条 · 机构身份与应办事项记录](条文补录14091.lean#L1072) · [第 31 条 · 机构身份与应办事项记录](条文补录14091.lean#L1090) · [第 32 条 · 处分对象及认定核对](条文补录14033.lean#L803) · [第 33 条 · 责令事项及前提核对](条文补录14033.lean#L821) · [第 34 条 · 转引依据与办理记录](条文补录14069.lean#L986) · [第 35 条 · 何时开始施行](条文补录14201.lean#L615) |
| [新疆维吾尔自治区地质灾害防治条例](原文/新疆维吾尔自治区地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4) | 36 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L47) · [第 2 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L41) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [第 4 条 · 协作与治理中的角色分配](条文补录34501.lean#L9) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 6 条 · 适用语境与履行义务](条文补录14129.lean#L929) · [第 7 条 · 分工和事项分别核对](条文补录14041.lean#L25) · [第 8 条 · 适用语境与履行义务](条文补录14129.lean#L946) · [第 9 条 · 正向行为及其限定核对](条文补录14115.lean#L188) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 11 条 · 适用语境与履行义务](条文补录14129.lean#L963) · [第 12 条 · 适用语境与履行义务](条文补录14129.lean#L980) · [第 13 条 · 适用语境与履行义务](条文补录14129.lean#L997) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1577) · [第 15 条 · 适用语境与履行义务](条文补录14129.lean#L1014) · [第 16 条 · 直接禁止行为](条文补录14126.lean#L39) · [第 17 条 · 擅自行为禁止核对](条文补录14084.lean#L10) · [18](新疆维吾尔自治区地质灾害防治条例.lean#L11) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 20 条 · 适用语境与履行义务](条文补录14129.lean#L1031) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L1595) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 23 条 · 限定方式与履行义务](条文补录14129.lean#L1048) · [第 24 条 · 同句分段核对可选行为与禁止](条文补录14101.lean#L804) · [第 25 条 · 指定主体实际经办的核对](条文补录14081.lean#L1081) · [第 26 条 · 适用语境与履行义务](条文补录14129.lean#L1065) · [第 27 条 · 参照事件与行动次序核对](条文补录14086.lean#L26) · [第 28 条 · 适用语境与履行义务](条文补录14129.lean#L1082) · [第 29 条 · 适用语境与履行义务](条文补录14129.lean#L1099) · [第 30 条 · 分工和事项分别核对](条文补录14041.lean#L40) · [31](新疆维吾尔自治区地质灾害防治条例.lean#L26) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 34 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L79) · [第 35 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 36 条 · 何时开始施行](条文补录14201.lean#L629) |
| [新疆维吾尔自治区地质环境保护条例](原文/新疆维吾尔自治区地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L677) · [第 2 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 3 条 · 适用语境与履行义务](条文补录14129.lean#L1116) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L1108) · [第 5 条 · 机构身份与职责记录](条文补录14091.lean#L1126) · [第 6 条 · 明示并列义务同案核对](条文补录14066.lean#L27) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L1144) · [8](新疆维吾尔自治区地质环境保护条例.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14091.lean#L1162) · [第 10 条 · 转引依据与办理记录](条文补录14069.lean#L1002) · [第 11 条 · 机构身份与应办事项记录](条文补录14091.lean#L1180) · [第 12 条 · 适用语境与履行义务](条文补录14129.lean#L1133) · [第 13 条 · 正向行为及其限定核对](条文补录14115.lean#L204) · [第 14 条 · 指定主体实际经办的核对](条文补录14081.lean#L1098) · [第 15 条 · 适用语境与禁止行为](条文补录14129.lean#L1150) · [第 16 条 · 条件与行为同案核对](条文补录14086.lean#L41) · [第 17 条 · 适用语境与履行义务](条文补录14129.lean#L1167) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 19 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L246) · [20](新疆维吾尔自治区地质环境保护条例.lean#L25) · [第 21 条 · 地方制度与区域适用事项](条文补录41401.lean#L313) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 23 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L822) · [第 24 条 · 转引依据与办理记录](条文补录14069.lean#L1018) · [第 25 条 · 列举禁令的行为命中](条文补录14047.lean#L930) · [第 26 条 · 适用语境与履行义务](条文补录14129.lean#L1184) · [第 27 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L353) · [第 29 条 · 处罚条件及认定核对](条文补录14033.lean#L839) · [第 30 条 · 责令事项及前提核对](条文补录14033.lean#L857) · [第 31 条 · 何时开始施行](条文补录14201.lean#L643) |
| [新疆维吾尔自治区坎儿井保护条例](原文/新疆维吾尔自治区坎儿井保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L695) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L266) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 4 条 · 并列工作原则逐项记录](条文补录14110.lean#L131) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L1198) · [第 6 条 · 机构身份与职责记录](条文补录14091.lean#L1216) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L1234) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L1252) · [第 9 条 · 机构身份与应办事项记录](条文补录14091.lean#L1270) · [第 10 条 · 适用语境与履行义务](条文补录14129.lean#L1201) · [第 11 条 · 转引依据与办理记录](条文补录14069.lean#L1034) · [12](新疆维吾尔自治区坎儿井保护条例.lean#L11) · [第 13 条 · 经准许或通过后的事项时序](条文补录14119.lean#L48) · [14](新疆维吾尔自治区坎儿井保护条例.lean#L29) · [第 15 条 · 同句分段核对义务与义务](条文补录14101.lean#L840) · [第 16 条 · 明列依据与办理记录核对](条文补录14003.lean#L41) · [第 17 条 · 同句分段核对义务与禁止](条文补录14101.lean#L858) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L1649) · [第 19 条 · 条件与行为同案核对](条文补录14086.lean#L56) · [第 20 条 · 坎儿井暗渠重型车辆通行限制](条文补录41601.lean#L6) · [第 21 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L403) · [第 22 条 · 转引依据与办理记录](条文补录14069.lean#L1050) · [第 23 条 · 机构身份与可选事项记录](条文补录14091.lean#L1288) · [第 24 条 · 机构身份与应办事项记录](条文补录14091.lean#L1306) · [第 25 条 · 工作措施与目标分列核对](条文补录14106.lean#L487) · [第 26 条 · 条件与行为同案核对](条文补录14086.lean#L71) · [第 27 条 · 按明文援引核对办理](条文补录14122.lean#L12) · [第 28 条 · 制度运行与推行核对](条文补录14072.lean#L101) · [第 29 条 · 适用语境与履行义务](条文补录14129.lean#L1218) · [第 30 条 · 完整前件与应办分支](条文补录14030.lean#L810) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L264) · [第 32 条 · 同句分段核对权利与义务](条文补录14101.lean#L876) · [第 33 条 · 处分对象及认定核对](条文补录14033.lean#L875) · [第 34 条 · 转引依据与办理记录](条文补录14069.lean#L1066) · [第 35 条 · 何时开始施行](条文补录14201.lean#L657) |
| [新疆维吾尔自治区城市房屋权属登记条例](原文/新疆维吾尔自治区城市房屋权属登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6) | 68 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L713) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L281) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L300) · [第 4 条 · 房屋权利登记的物权效力](条文补录38301.lean#L7) · [第 5 条 · 属地管辖及办理职责核对](条文补录14087.lean#L26) · [第 6 条 · 范围含有明示项目](条文补录21201.lean#L56) · [第 7 条 · 文书及材料核对](条文补录14042.lean#L25) · [第 8 条 · 触发事实下的可选路径记录](条文补录14050.lean#L115) · [第 9 条 · 择一事由的触发](条文补录14047.lean#L947) · [第 10 条 · 义务和禁令分句分别核对](条文补录14141.lean#L220) · [第 11 条 · 职责清单中适用项目的记录](条文补录14047.lean#L964) · [第 12 条 · 转引依据与办理记录](条文补录14069.lean#L1082) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 14 条 · 条件授权分支核对](条文补录14022.lean#L26) · [第 15 条 · 附记的房屋部分与办理要求](条文补录38302.lean#L7) · [第 16 条 · 公开、自愿或无偿等行为限定](条文补录36402.lean#L29) · [17](新疆维吾尔自治区城市房屋权属登记条例.lean#L11) · [第 18 条 · 择一事由的触发](条文补录14047.lean#L981) · [第 19 条 · 列举情形择一核对](条文补录14011.lean#L137) · [第 20 条 · 完整前件与应办分支](条文补录14030.lean#L827) · [21](新疆维吾尔自治区城市房屋权属登记条例.lean#L39) · [第 22 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L282) · [第 23 条 · 机构身份与应办事项记录](条文补录14091.lean#L1324) · [第 24 条 · 机构身份与应办事项记录](条文补录14091.lean#L1342) · [第 25 条 · 机构身份与应办事项记录](条文补录14091.lean#L1360) · [第 26 条 · 择一事由的触发](条文补录14047.lean#L998) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1667) · [第 28 条 · 同句分段核对可选行为与义务](条文补录14101.lean#L894) · [第 29 条 · 指定主体实际经办的核对](条文补录14081.lean#L1115) · [第 30 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L300) · [第 31 条 · 适用语境与履行义务](条文补录14129.lean#L1235) · [第 32 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L420) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1685) · [第 34 条 · 完整前件与应办分支](条文补录14030.lean#L844) · [第 35 条 · 完整前件与应办分支](条文补录14030.lean#L861) · [第 36 条 · 按项核对办理要求](条文补录14061.lean#L182) · [第 37 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L318) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 39 条 · 按项核对办理要求](条文补录14061.lean#L199) · [第 40 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L336) · [第 41 条 · 完整前件与应办分支](条文补录14030.lean#L878) · [第 42 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L437) · [第 43 条 · 向字限定与同案行为核对](条文补录14021.lean#L26) · [第 44 条 · 择一事由的触发](条文补录14047.lean#L1015) · [第 45 条 · 按项核对择一事由](条文补录14061.lean#L216) · [第 46 条 · 列举情形择一核对](条文补录14011.lean#L151) · [第 47 条 · 义务中的两个备选分支](条文补录14100.lean#L12) · [第 48 条 · 可选行为记录](条文补录14099.lean#L69) · [第 49 条 · 同句分段核对义务与义务](条文补录14101.lean#L912) · [第 50 条 · 预告登记权利及其事项范围](条文补录37401.lean#L6) · [第 51 条 · 指定事件之后的办理记录](条文补录14051.lean#L586) · [第 52 条 · 完整前件与可选分支](条文补录14030.lean#L895) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L1703) · [第 54 条 · 完整前件与可选分支](条文补录14030.lean#L912) · [第 55 条 · 指定主体实际经办的核对](条文补录14081.lean#L1132) · [第 56 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 57 条 · 完整前件与应办分支](条文补录14030.lean#L929) · [第 58 条 · 限制处分的期间与权利范围](条文补录39302.lean#L7) · [第 59 条 · 完整前件与应办分支](条文补录14030.lean#L946) · [第 60 条 · 处分对象及认定核对](条文补录14033.lean#L893) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 62 条 · 刑事责任分支](条文补录14124.lean#L143) · [第 63 条 · 刑事责任分支](条文补录14124.lean#L156) · [第 64 条 · 处分对象及认定核对](条文补录14033.lean#L911) · [第 65 条 · 刑事责任分支](条文补录14124.lean#L169) · [第 66 条 · 同句分段核对义务与禁止](条文补录14101.lean#L930) · [第 67 条 · 参照依据与可比性记录](条文补录14069.lean#L1098) · [第 68 条 · 何时开始施行](条文补录14201.lean#L671) |
| [新疆维吾尔自治区城镇供热条例](原文/新疆维吾尔自治区城镇供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L731) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L296) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L691) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L1378) · [第 5 条 · 工作措施与目标分列核对](条文补录14106.lean#L506) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L1396) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L1414) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L1432) · [第 9 条 · 指定事件之前的办理记录](条文补录14051.lean#L602) · [第 10 条 · 适用语境与履行义务](条文补录14129.lean#L1252) · [第 11 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L354) · [第 12 条 · 明列经办方与办理记录](条文补录14002.lean#L87) · [第 13 条 · 机构身份与禁止事项记录](条文补录14091.lean#L1450) · [14](新疆维吾尔自治区城镇供热条例.lean#L11) · [第 15 条 · 机构身份与禁止事项记录](条文补录14091.lean#L1468) · [第 16 条 · 同句分段核对义务与禁止](条文补录14101.lean#L948) · [第 17 条 · 同句分段核对义务与禁止](条文补录14101.lean#L966) · [第 18 条 · 完整前件与应办分支](条文补录14030.lean#L963) · [第 19 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L65) · [第 20 条 · 列举前两项分别核对](条文补录14056.lean#L96) · [第 21 条 · 触发事实下的可选路径记录](条文补录14050.lean#L132) · [第 22 条 · 触发事实下的义务记录](条文补录14050.lean#L149) · [第 23 条 · 适用语境与履行义务](条文补录14129.lean#L1269) · [24](新疆维吾尔自治区城镇供热条例.lean#L34) · [第 25 条 · 机构身份与应办事项记录](条文补录14091.lean#L1486) · [第 26 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L984) · [第 27 条 · 触发事实下的义务记录](条文补录14050.lean#L166) · [第 28 条 · 逐项禁止与行为发生核对](条文补录14085.lean#L32) · [第 29 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L372) · [第 30 条 · 同句分段核对可选行为与义务](条文补录14101.lean#L1002) · [第 31 条 · 机构身份与应办事项记录](条文补录14091.lean#L1504) · [第 32 条 · 适用语境与履行义务](条文补录14129.lean#L1286) · [第 33 条 · 正向行为及其限定核对](条文补录14115.lean#L220) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 35 条 · 指定主体实际经办的核对](条文补录14081.lean#L1149) · [第 36 条 · 机构身份与应办事项记录](条文补录14091.lean#L1522) · [第 37 条 · 责令事项及前提核对](条文补录14033.lean#L929) · [第 38 条 · 责令事项及前提核对](条文补录14033.lean#L947) · [第 39 条 · 责令事项及前提核对](条文补录14033.lean#L965) · [第 40 条 · 责令事项及前提核对](条文补录14033.lean#L983) · [第 41 条 · 责令事项及前提核对](条文补录14033.lean#L1001) · [第 42 条 · 责令事项及前提核对](条文补录14033.lean#L1019) · [第 43 条 · 列举行为择一核对](条文补录14011.lean#L165) · [第 44 条 · 责令事项及前提核对](条文补录14033.lean#L1037) · [第 45 条 · 处分对象及认定核对](条文补录14033.lean#L1055) · [第 46 条 · 转引依据与办理记录](条文补录14069.lean#L1114) · [第 47 条 · 分项释义同一对象核对](条文补录14139.lean#L41) · [第 48 条 · 何时开始施行](条文补录14201.lean#L685) |
| [新疆维吾尔自治区城镇生活垃圾管理条例](原文/新疆维吾尔自治区城镇生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L749) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L311) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [4](新疆维吾尔自治区城镇生活垃圾管理条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L1166) · [第 6 条 · 同一义务下的连续要求记录](条文补录14004.lean#L708) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L1540) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L725) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L742) · [第 10 条 · 两项措施逐项核对](条文补录14106.lean#L525) · [第 11 条 · 两项措施逐项核对](条文补录14106.lean#L544) · [12](新疆维吾尔自治区城镇生活垃圾管理条例.lean#L30) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L1130) · [第 14 条 · 同一义务下的连续要求记录](条文补录14004.lean#L759) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L1558) · [第 16 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1020) · [第 17 条 · 禁令和义务分句分别核对](条文补录14141.lean#L236) · [第 18 条 · 机构身份与应办事项记录](条文补录14091.lean#L1576) · [第 19 条 · 机构身份与应办事项记录](条文补录14091.lean#L1594) · [第 20 条 · 机构身份与应办事项记录](条文补录14091.lean#L1612) · [第 21 条 · 机构身份与应办事项记录](条文补录14091.lean#L1630) · [第 22 条 · 同句分段核对可选行为与义务](条文补录14101.lean#L1038) · [第 23 条 · 适用语境与履行义务](条文补录14129.lean#L1303) · [第 24 条 · 工作措施与目标分列核对](条文补录14106.lean#L563) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L285) · [第 26 条 · 适用语境与履行义务](条文补录14129.lean#L1320) · [第 27 条 · 同句分段核对义务与义务](条文补录14101.lean#L1056) · [第 28 条 · 同句分段核对义务与义务](条文补录14101.lean#L1074) · [第 29 条 · 义务中的两项关联记录](条文补录14065.lean#L29) · [第 30 条 · 指定主体实际经办的核对](条文补录14081.lean#L1183) · [第 31 条 · 机构身份与应办事项记录](条文补录14091.lean#L1648) · [第 32 条 · 适用语境与选择办理](条文补录14129.lean#L1337) · [第 33 条 · 完整前件与适用依据分支](条文补录14030.lean#L980) · [第 34 条 · 完整前件与应办分支](条文补录14030.lean#L997) · [第 35 条 · 义务中的两个备选分支](条文补录14100.lean#L30) · [第 36 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 38 条 · 机构身份与应办事项记录](条文补录14091.lean#L1666) · [第 39 条 · 机构身份与应办事项记录](条文补录14091.lean#L1684) · [第 40 条 · 机构身份与应办事项记录](条文补录14091.lean#L1702) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L249) · [第 42 条 · 机构身份与应办事项记录](条文补录14091.lean#L1720) · [第 43 条 · 机构身份与应办事项记录](条文补录14091.lean#L1738) · [第 44 条 · 处分对象及认定核对](条文补录14033.lean#L1073) · [第 45 条 · 转引依据与办理记录](条文补录14069.lean#L1146) · [第 46 条 · 分项释义同一对象核对](条文补录14139.lean#L56) · [第 47 条 · 何时开始施行](条文补录14201.lean#L699) |
| [新疆维吾尔自治区塔里木河流域水资源管理条例](原文/新疆维吾尔自治区塔里木河流域水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L767) · [第 2 条 · 转引依据与办理记录](条文补录14069.lean#L1162) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1721) · [第 4 条 · 适用语境与履行义务](条文补录14129.lean#L1354) · [第 5 条 · 按项核对办理要求](条文补录14061.lean#L233) · [第 6 条 · 适用语境与禁止行为](条文补录14129.lean#L1371) · [第 7 条 · 同一义务下的连续要求记录](条文补录14004.lean#L776) · [第 8 条 · 适用语境与履行义务](条文补录14129.lean#L1388) · [第 9 条 · 并列主体的禁止行为](条文补录14112.lean#L101) · [第 10 条 · 职责清单中适用项目的记录](条文补录14047.lean#L1032) · [第 11 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [12](新疆维吾尔自治区塔里木河流域水资源管理条例.lean#L11) · [第 13 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L99) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 15 条 · 适用语境与履行义务](条文补录14129.lean#L1405) · [第 16 条 · 指定事件之后的办理记录](条文补录14051.lean#L618) · [第 17 条 · 备选经办方的同案记录](条文补录14002.lean#L102) · [第 18 条 · 机关承办候选逐项核对](条文补录14088.lean#L10) · [第 19 条 · 主语或事项与履行记录](条文补录14044.lean#L390) · [第 20 条 · 禁止分支的明文例外](条文补录14137.lean#L102) · [第 21 条 · 适用语境与履行义务](条文补录14129.lean#L1422) · [第 22 条 · 指定事件之后的办理记录](条文补录14051.lean#L634) · [第 23 条 · 指定事件之后的办理记录](条文补录14051.lean#L650) · [第 24 条 · 适用语境与履行义务](条文补录14129.lean#L1439) · [第 25 条 · 指定主体实际经办的核对](条文补录14081.lean#L1200) · [第 26 条 · 适用语境与选择办理](条文补录14129.lean#L1456) · [第 27 条 · 本地机关的归属和特定职务](条文补录31401.lean#L73) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 29 条 · 指定主体实际经办的核对](条文补录14081.lean#L1217) · [第 30 条 · 指定事件之后的办理记录](条文补录14051.lean#L666) · [第 31 条 · 指定事件之后的办理记录](条文补录14051.lean#L682) · [第 32 条 · 指定主体实际经办的核对](条文补录14081.lean#L1234) · [第 33 条 · 对字限定与同案行为核对](条文补录14021.lean#L41) · [第 34 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L390) · [第 35 条 · 机关承办候选逐项核对](条文补录14088.lean#L26) · [第 36 条 · 送交审议或审核与办理记录](条文补录14123.lean#L47) · [第 37 条 · 指定主体实际经办的核对](条文补录14081.lean#L1251) · [第 38 条 · 完整引文语境下的履行义务](条文补录17801.lean#L371) · [第 39 条 · 指定主体实际经办的核对](条文补录14081.lean#L1268) · [第 40 条 · 适用语境与履行义务](条文补录14129.lean#L1473) · [第 41 条 · 转引依据与办理记录](条文补录14069.lean#L1178) · [42](新疆维吾尔自治区塔里木河流域水资源管理条例.lean#L31) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 44 条 · 责令事项及前提核对](条文补录14033.lean#L1091) · [第 45 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 46 条 · 列举行为择一核对](条文补录14011.lean#L179) · [第 47 条 · 何时开始施行](条文补录14201.lean#L713) |
| [新疆维吾尔自治区大气污染防治条例](原文/新疆维吾尔自治区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b) | 69 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L785) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L326) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L793) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L1756) · [第 5 条 · 同一义务下的连续要求记录](条文补录14004.lean#L810) · [第 6 条 · 适用语境与履行义务](条文补录14129.lean#L1490) · [第 7 条 · 制度运行与推行核对](条文补录14813.lean#L11) · [第 8 条 · 明示办理依据和办理记录](条文补录14017.lean#L97) · [第 9 条 · 两项措施逐项核对](条文补录14106.lean#L582) · [第 10 条 · 机构身份与应办事项记录](条文补录14091.lean#L1774) · [第 11 条 · 机构身份与应办事项记录](条文补录14091.lean#L1792) · [第 12 条 · 机构身份与应办事项记录](条文补录14092.lean#L10) · [第 13 条 · 指定主体实际经办的核对](条文补录14081.lean#L1285) · [14](新疆维吾尔自治区大气污染防治条例.lean#L11) · [第 15 条 · 择一事由的触发](条文补录14047.lean#L1049) · [第 16 条 · 适用语境与履行义务](条文补录14129.lean#L1507) · [第 17 条 · 适用语境与履行义务](条文补录14129.lean#L1524) · [第 18 条 · 明列依据与办理记录核对](条文补录14003.lean#L56) · [第 19 条 · 适用语境与履行义务](条文补录14129.lean#L1541) · [20](新疆维吾尔自治区大气污染防治条例.lean#L24) · [第 21 条 · 适用语境与选择办理](条文补录14129.lean#L1558) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L28) · [第 23 条 · 机构身份与应办事项记录](条文补录14092.lean#L46) · [第 24 条 · 机构身份与应办事项记录](条文补录14092.lean#L64) · [第 25 条 · 指定主体实际经办的核对](条文补录14081.lean#L1302) · [第 26 条 · 工作措施与目标分列核对](条文补录14106.lean#L601) · [第 27 条 · 适用语境与履行义务](条文补录14129.lean#L1575) · [第 28 条 · 适用语境与履行义务](条文补录14129.lean#L1592) · [第 29 条 · 机构身份与应办事项记录](条文补录14092.lean#L82) · [第 30 条 · 适用语境与履行义务](条文补录14129.lean#L1609) · [第 31 条 · 同句分段核对义务与义务](条文补录14101.lean#L1092) · [第 32 条 · 完整前件与应办分支](条文补录14030.lean#L1014) · [第 33 条 · 义务履行逐份记录核对](条文补录14120.lean#L48) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L266) · [第 35 条 · 机构身份与应办事项记录](条文补录14092.lean#L100) · [第 36 条 · 机构身份与可选事项记录](条文补录14092.lean#L118) · [第 37 条 · 机构身份与应办事项记录](条文补录14092.lean#L136) · [第 38 条 · 主语或事项与履行记录](条文补录14044.lean#L408) · [第 39 条 · 义务和义务分句分别核对](条文补录14141.lean#L252) · [第 40 条 · 禁令和义务分句分别核对](条文补录14141.lean#L268) · [第 41 条 · 按项核对办理要求](条文补录14061.lean#L250) · [第 42 条 · 机构身份与应办事项记录](条文补录14092.lean#L154) · [第 43 条 · 同句分段核对义务与义务](条文补录14101.lean#L1110) · [第 44 条 · 同句分段核对义务与义务](条文补录14101.lean#L1128) · [第 45 条 · 机构身份与应办事项记录](条文补录14092.lean#L172) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 48 条 · 列举禁令的行为命中](条文补录14047.lean#L1066) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 50 条 · 工作措施与目标分列核对](条文补录14106.lean#L620) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L1793) · [第 52 条 · 明示主体的整句履行义务](条文补录14901.lean#L283) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 54 条 · 制度建设动作核对](条文补录14072.lean#L116) · [第 55 条 · 指定主体实际经办的核对](条文补录14081.lean#L1319) · [第 56 条 · 适用语境与履行义务](条文补录14129.lean#L1626) · [第 57 条 · 完整前件与应办分支](条文补录14030.lean#L1031) · [第 58 条 · 与字限定与同案行为核对](条文补录14021.lean#L56) · [第 59 条 · 机构身份与应办事项记录](条文补录14092.lean#L190) · [第 60 条 · 义务和义务分句分别核对](条文补录14141.lean#L284) · [第 61 条 · 处理依据转引核对](条文补录14033.lean#L1109) · [第 62 条 · 处分对象与直接责任核对](条文补录14038.lean#L59) · [第 63 条 · 责令改正事项核对](条文补录14035.lean#L41) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 65 条 · 责令事项及前提核对](条文补录14033.lean#L1127) · [第 66 条 · 责令事项及前提核对](条文补录14033.lean#L1145) · [第 67 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L44) · [第 68 条 · 赔偿和致损归属核对](条文补录14033.lean#L1163) · [第 69 条 · 何时开始施行](条文补录14201.lean#L727) |
| [新疆维吾尔自治区天山自然遗产地保护条例](原文/新疆维吾尔自治区天山自然遗产地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L803) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L81) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 4 条 · 并列工作原则逐项记录](条文补录14110.lean#L148) · [第 5 条 · 指定主体实际经办的核对](条文补录14081.lean#L1336) · [第 6 条 · 列举前两项分别核对](条文补录14056.lean#L113) · [第 7 条 · 机构身份与可选事项记录](条文补录14092.lean#L208) · [第 8 条 · 主语或事项与履行记录](条文补录14044.lean#L426) · [第 9 条 · 单项禁止记录核对](条文补录14016.lean#L92) · [第 10 条 · 机构身份与应办事项记录](条文补录14092.lean#L226) · [第 11 条 · 机构身份与应办事项记录](条文补录14092.lean#L244) · [第 12 条 · 适用语境与履行义务](条文补录14129.lean#L1643) · [13](新疆维吾尔自治区天山自然遗产地保护条例.lean#L11) · [第 14 条 · 指定事件之后的办理记录](条文补录14051.lean#L698) · [第 15 条 · 适用语境与履行义务](条文补录14129.lean#L1660) · [16](新疆维吾尔自治区天山自然遗产地保护条例.lean#L27) · [第 17 条 · 前件合读与禁止行为](条文补录15302.lean#L11) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L470) · [第 19 条 · 可选行为记录](条文补录14099.lean#L88) · [第 20 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L408) · [第 21 条 · 完整前件与应办分支](条文补录14030.lean#L1048) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L262) · [第 23 条 · 完整前件与应办分支](条文补录14030.lean#L1065) · [第 24 条 · 遵照依据核对](条文补录14018.lean#L25) · [第 25 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L130) · [第 26 条 · 处分对象与直接责任核对](条文补录14038.lean#L75) · [第 27 条 · 处分对象与直接责任核对](条文补录14038.lean#L91) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 31 条 · 责令事项及前提核对](条文补录14033.lean#L1181) · [第 32 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L147) · [第 33 条 · 转引依据与办理记录](条文补录14069.lean#L1194) · [第 34 条 · 何时开始施行](条文补录14201.lean#L741) |
| [新疆维吾尔自治区奶业条例](原文/新疆维吾尔自治区奶业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L821) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 3 条 · 适用语境与履行义务](条文补录14129.lean#L1677) · [第 4 条 · 机构身份与应办事项记录](条文补录14092.lean#L280) · [5](新疆维吾尔自治区奶业条例.lean#L11) · [第 6 条 · 适用语境与选择办理](条文补录14129.lean#L1694) · [第 7 条 · 明示办理依据和办理记录](条文补录14017.lean#L114) · [第 8 条 · 机构身份与应办事项记录](条文补录14092.lean#L298) · [第 9 条 · 机构身份与应办事项记录](条文补录14092.lean#L316) · [第 10 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L9) · [第 11 条 · 转引依据与办理记录](条文补录14069.lean#L1210) · [第 12 条 · 机构身份与应办事项记录](条文补录14092.lean#L334) · [第 13 条 · 适用语境与履行义务](条文补录14130.lean#L11) · [第 14 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L504) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 16 条 · 条件与行为同案核对](条文补录14086.lean#L86) · [第 17 条 · 适用语境与履行义务](条文补录14130.lean#L28) · [第 18 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L389) · [第 19 条 · 签署事项核对](条文补录14042.lean#L38) · [第 20 条 · 机构身份与应办事项记录](条文补录14092.lean#L352) · [第 21 条 · 首项核对明列禁止](条文补录17501.lean#L306) · [第 22 条 · 前件合读与选择办理](条文补录15302.lean#L29) · [第 23 条 · 列举前两项分别核对](条文补录14056.lean#L130) · [第 24 条 · 适用语境与履行义务](条文补录14130.lean#L45) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L370) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 27 条 · 机构身份与应办事项记录](条文补录14092.lean#L388) · [第 28 条 · 限定方式与履行义务](条文补录14130.lean#L62) · [第 29 条 · 完整前件与应办分支](条文补录14030.lean#L1082) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 31 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L471) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L720) · [第 33 条 · 完整前件与应办分支](条文补录14030.lean#L1099) · [第 34 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L99) · [第 35 条 · 机构身份与应办事项记录](条文补录14092.lean#L406) · [第 36 条 · 适用语境与履行义务](条文补录14130.lean#L79) · [第 37 条 · 机构身份与应办事项记录](条文补录14092.lean#L424) · [38](新疆维吾尔自治区奶业条例.lean#L28) · [第 39 条 · 处理依据转引核对](条文补录14033.lean#L1199) · [第 40 条 · 责令事项及前提核对](条文补录14033.lean#L1217) · [第 41 条 · 列举情形择一核对](条文补录14011.lean#L193) · [第 42 条 · 刑事责任分支](条文补录14124.lean#L182) · [第 43 条 · 转引依据与办理记录](条文补录14069.lean#L1226) · [第 44 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 45 条 · 何时开始施行](条文补录14201.lean#L758) |
| [新疆维吾尔自治区妇女权益保障条例](原文/新疆维吾尔自治区妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L839) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 3 条 · 机构身份与职责记录](条文补录14092.lean#L442) · [第 4 条 · 明示主体的整句履行义务](条文补录14901.lean#L300) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L460) · [第 6 条 · 机构身份与应办事项记录](条文补录14092.lean#L478) · [第 7 条 · 适用语境与履行义务](条文补录14130.lean#L96) · [第 8 条 · 同句分段核对可选行为与义务](条文补录14101.lean#L1146) · [第 9 条 · 机构身份与应办事项记录](条文补录14092.lean#L496) · [第 10 条 · 禁止行为与对象同案核对](条文补录14115.lean#L236) · [第 11 条 · 指定事件之后的办理记录](条文补录14051.lean#L714) · [第 12 条 · 机构身份与应办事项记录](条文补录14092.lean#L514) · [第 13 条 · 适用语境与履行义务](条文补录14130.lean#L113) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L47) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L65) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L83) · [第 17 条 · 完整引文语境下的行使权利](条文补录17801.lean#L407) · [第 18 条 · 机构身份与可选事项记录](条文补录14092.lean#L532) · [19](新疆维吾尔自治区妇女权益保障条例.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14092.lean#L550) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L317) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L568) · [第 23 条 · 办理场合下的义务记录](条文补录14050.lean#L183) · [第 24 条 · 机构身份与应办事项记录](条文补录14092.lean#L586) · [第 25 条 · 机构身份与禁止事项记录](条文补录14092.lean#L604) · [第 26 条 · 同句分段核对义务与义务](条文补录14101.lean#L1164) · [第 27 条 · 完整前件与行权分支](条文补录14030.lean#L1116) · [28](新疆维吾尔自治区妇女权益保障条例.lean#L33) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 30 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 31 条 · 政策表述与事项](条文补录14108.lean#L41) · [第 32 条 · 机构身份与应办事项记录](条文补录14092.lean#L622) · [第 33 条 · 处分对象及认定核对](条文补录14033.lean#L1235) · [第 34 条 · 转引依据与办理记录](条文补录14069.lean#L1242) · [第 35 条 · 何时开始施行](条文补录18101.lean#L48) |
| [新疆维吾尔自治区安全生产条例](原文/新疆维吾尔自治区安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 另有规定援引核对](条文补录14054.lean#L26) · [第 3 条 · 制度建设动作核对](条文补录14072.lean#L131) · [第 4 条 · 限定方式与履行义务](条文补录14130.lean#L130) · [5](新疆维吾尔自治区安全生产条例.lean#L11) · [6](新疆维吾尔自治区安全生产条例.lean#L27) · [第 7 条 · 正向行为及其限定核对](条文补录14115.lean#L252) · [第 8 条 · 指定主体实际经办的核对](条文补录14081.lean#L1353) · [第 9 条 · 指定主体实际经办的核对](条文补录14081.lean#L1370) · [第 10 条 · 制度运行与推行核对](条文补录14072.lean#L146) · [第 11 条 · 适用语境与履行义务](条文补录14130.lean#L147) · [第 12 条 · 首项核对列明范围](条文补录17501.lean#L327) · [第 13 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L83) · [第 14 条 · 适用语境与履行义务](条文补录14130.lean#L164) · [第 15 条 · 前件合读与选择办理](条文补录15302.lean#L101) · [第 16 条 · 适用语境与履行义务](条文补录14130.lean#L181) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 19 条 · 正向行为及其限定核对](条文补录14115.lean#L268) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L155) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 22 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L114) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L191) · [第 24 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 25 条 · 适用语境与禁止行为](条文补录14130.lean#L198) · [第 26 条 · 适用语境与履行义务](条文补录14130.lean#L215) · [第 27 条 · 适用语境与履行义务](条文补录14130.lean#L232) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 29 条 · 同一义务下的连续要求记录](条文补录14004.lean#L827) · [第 30 条 · 指定主体实际经办的核对](条文补录14081.lean#L1387) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L334) · [第 32 条 · 并列主体的禁止行为](条文补录14112.lean#L116) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L209) · [第 34 条 · 适用语境与履行义务](条文补录14130.lean#L249) · [第 35 条 · 及时办理](条文补录14111.lean#L26) · [第 36 条 · 组织职责核对](条文补录14104.lean#L52) · [第 37 条 · 单项政策用词核对](条文补录14109.lean#L48) · [第 38 条 · 正向行为及其限定核对](条文补录14115.lean#L284) · [第 39 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L738) · [第 40 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L756) · [第 41 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 42 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 43 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 45 条 · 处分对象及认定核对](条文补录14033.lean#L1253) · [第 46 条 · 完整引文语境下的履行义务](条文补录17801.lean#L425) · [第 47 条 · 何时开始施行](条文补录14201.lean#L772) |
| [新疆维吾尔自治区宗教事务条例](原文/新疆维吾尔自治区宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1) | 78 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L857) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L341) · [第 3 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L1182) · [第 4 条 · 多项原则分项复核](条文补录14059.lean#L41) · [第 5 条 · 适用语境与履行义务](条文补录14130.lean#L266) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 7 条 · 机构身份与应办事项记录](条文补录14092.lean#L640) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L844) · [第 9 条 · 转引依据与办理记录](条文补录14069.lean#L1258) · [第 10 条 · 转引依据与办理记录](条文补录14069.lean#L1274) · [第 11 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L488) · [第 12 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1200) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L1290) · [第 14 条 · 同一义务下的连续要求记录](条文补录14004.lean#L861) · [第 15 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L505) · [第 16 条 · 同一义务下的连续要求记录](条文补录14004.lean#L878) · [第 17 条 · 转引依据与办理记录](条文补录14069.lean#L1306) · [第 18 条 · 主语或事项与履行记录](条文补录14044.lean#L444) · [第 19 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 20 条 · 逐项要求的履行记录](条文补录14047.lean#L1083) · [第 21 条 · 指定事件之后的办理记录](条文补录14051.lean#L730) · [22](新疆维吾尔自治区宗教事务条例.lean#L11) · [第 23 条 · 经准许或通过后的事项时序](条文补录14119.lean#L66) · [第 24 条 · 完整前件与应办分支](条文补录14030.lean#L1133) · [第 25 条 · 转引依据与办理记录](条文补录14069.lean#L1322) · [第 26 条 · 主语或事项与履行记录](条文补录14044.lean#L462) · [第 27 条 · 适用语境与履行义务](条文补录14130.lean#L283) · [第 28 条 · 首项核对明列职责](条文补录17501.lean#L348) · [第 29 条 · 适用语境与选择办理](条文补录14130.lean#L300) · [第 30 条 · 适用语境与履行义务](条文补录14130.lean#L317) · [第 31 条 · 前件和对应事项之同时办理](条文补录19501.lean#L224) · [第 32 条 · 自养事业的收入用途](条文补录39303.lean#L7) · [第 33 条 · 转引依据与办理记录](条文补录14069.lean#L1338) · [第 34 条 · 备案报送与收件事实](条文补录14123.lean#L64) · [第 35 条 · 受保护事项及适用前提](条文补录23201.lean#L29) · [第 36 条 · 主语或事项与履行记录](条文补录14044.lean#L480) · [第 37 条 · 适用语境与履行义务](条文补录14130.lean#L334) · [第 38 条 · 列举禁令的行为命中](条文补录14047.lean#L1100) · [第 39 条 · 择一事由的触发](条文补录14047.lean#L1117) · [第 40 条 · 完整引文语境下的履行义务](条文补录17801.lean#L443) · [第 41 条 · 禁止分支的明文例外](条文补录14137.lean#L120) · [第 42 条 · 分句条件义务](条文补录14019.lean#L14) · [第 43 条 · 按引导语核对前两项义务](条文补录16301.lean#L521) · [第 44 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L164) · [第 45 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L426) · [第 46 条 · 适用语境与禁止行为](条文补录14130.lean#L351) · [第 47 条 · 禁令和禁令分句分别核对](条文补录14141.lean#L300) · [第 48 条 · 并列主体的禁止行为](条文补录14112.lean#L131) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 50 条 · 并列主体的禁止行为](条文补录14112.lean#L146) · [第 51 条 · 指定事件之后的办理记录](条文补录14051.lean#L746) · [第 52 条 · 适用语境与履行义务](条文补录14130.lean#L368) · [第 53 条 · 明确转引的办理依据及事项](条文补录21601.lean#L58) · [第 54 条 · 两项禁止](条文补录14019.lean#L27) · [第 55 条 · 义务中的两项关联记录](条文补录14065.lean#L46) · [56](新疆维吾尔自治区宗教事务条例.lean#L35) · [第 57 条 · 机构身份与应办事项记录](条文补录14092.lean#L658) · [第 58 条 · 同句分段核对义务与义务](条文补录14101.lean#L1218) · [第 59 条 · 刑事责任分支](条文补录14124.lean#L195) · [第 60 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L173) · [第 61 条 · 追责前提及认定核对](条文补录14033.lean#L1271) · [第 62 条 · 责令事项及前提核对](条文补录14033.lean#L1289) · [第 63 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 64 条 · 责令事项及前提核对](条文补录14033.lean#L1307) · [第 65 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L444) · [第 66 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L191) · [第 67 条 · 刑事责任分支](条文补录14124.lean#L208) · [第 68 条 · 刑事责任分支](条文补录14124.lean#L221) · [第 69 条 · 刑事责任分支](条文补录14124.lean#L234) · [第 70 条 · 刑事责任分支](条文补录14124.lean#L247) · [第 71 条 · 责令事项及前提核对](条文补录14033.lean#L1325) · [第 72 条 · 责令事项及前提核对](条文补录14033.lean#L1343) · [第 73 条 · 责令事项及前提核对](条文补录14033.lean#L1361) · [第 74 条 · 刑事责任分支](条文补录14124.lean#L260) · [第 75 条 · 刑事责任分支](条文补录14124.lean#L273) · [第 76 条 · 处罚条件及认定核对](条文补录14033.lean#L1379) · [第 77 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L462) · [第 78 条 · 何时开始施行](条文补录14201.lean#L786) |
| [新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法](原文/新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L875) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L356) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L318) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L676) · [第 6 条 · 机构身份与职责记录](条文补录14092.lean#L694) · [第 7 条 · 指定主体共同办理的核对](条文补录14081.lean#L1404) · [第 8 条 · 机构身份与应办事项记录](条文补录14092.lean#L712) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L351) · [10](新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法.lean#L11) · [11](新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法.lean#L36) · [第 12 条 · 指定主体实际经办的核对](条文补录14081.lean#L1421) · [第 13 条 · 机构身份与应办事项记录](条文补录14092.lean#L730) · [第 14 条 · 机构身份与应办事项记录](条文补录14092.lean#L748) · [第 15 条 · 机构身份与应办事项记录](条文补录14092.lean#L766) · [第 16 条 · 工作措施与目标分列核对](条文补录14106.lean#L639) · [第 17 条 · 机构身份与应办事项记录](条文补录14092.lean#L784) · [第 18 条 · 工作措施与目标分列核对](条文补录14106.lean#L658) · [第 19 条 · 单项政策用词核对](条文补录14109.lean#L67) · [第 20 条 · 机构身份与应办事项记录](条文补录14092.lean#L802) · [第 21 条 · 指定主体实际经办的核对](条文补录14081.lean#L1438) · [第 22 条 · 工作措施与目标分列核对](条文补录14106.lean#L677) · [第 23 条 · 工作措施与目标分列核对](条文补录14106.lean#L696) · [第 24 条 · 工作措施与目标分列核对](条文补录14106.lean#L715) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L820) · [第 26 条 · 机构身份与应办事项记录](条文补录14092.lean#L838) · [第 27 条 · 适用语境与履行义务](条文补录14130.lean#L385) · [第 28 条 · 机构身份与应办事项记录](条文补录14092.lean#L856) · [第 29 条 · 机构身份与应办事项记录](条文补录14092.lean#L874) · [第 30 条 · 适用语境与选择办理](条文补录14130.lean#L402) · [第 31 条 · 主语或事项与履行记录](条文补录14044.lean#L498) · [第 32 条 · 指定主体实际经办的核对](条文补录14081.lean#L1455) · [第 33 条 · 工作措施与目标分列核对](条文补录14106.lean#L734) · [第 34 条 · 机构身份与应办事项记录](条文补录14092.lean#L892) · [第 35 条 · 工作措施与目标分列核对](条文补录14106.lean#L753) · [第 36 条 · 适用语境与履行义务](条文补录14130.lean#L419) · [第 37 条 · 机构身份与应办事项记录](条文补录14092.lean#L910) · [第 38 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L1236) · [第 39 条 · 机构身份与应办事项记录](条文补录14092.lean#L928) · [第 40 条 · 工作措施与目标分列核对](条文补录14106.lean#L772) · [第 41 条 · 机构身份与应办事项记录](条文补录14092.lean#L946) · [第 42 条 · 机构身份与应办事项记录](条文补录14092.lean#L964) · [第 43 条 · 机构身份与应办事项记录](条文补录14092.lean#L982) · [第 44 条 · 机构身份与应办事项记录](条文补录14092.lean#L1000) · [第 45 条 · 机构身份与应办事项记录](条文补录14092.lean#L1018) · [第 46 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L1254) · [第 47 条 · 转引依据与办理记录](条文补录14069.lean#L1354) · [第 48 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1272) · [第 49 条 · 适用语境与行使权利](条文补录14130.lean#L436) · [第 50 条 · 机构身份与应办事项记录](条文补录14092.lean#L1036) · [第 51 条 · 禁止分支的明文例外](条文补录14137.lean#L138) · [第 52 条 · 机构身份与应办事项记录](条文补录14092.lean#L1054) · [第 53 条 · 机构身份与应办事项记录](条文补录14092.lean#L1072) · [第 54 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 55 条 · 机构身份与可选事项记录](条文补录14092.lean#L1090) · [第 56 条 · 处分对象与直接责任核对](条文补录14038.lean#L107) · [第 57 条 · 何时开始施行](条文补录14201.lean#L800) |
| [新疆维吾尔自治区实施《中华人民共和国人民防空法》办法](原文/新疆维吾尔自治区实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185) | 36 | [第 1 条 · 地方制度与区域适用事项](条文补录41401.lean#L330) · [第 2 条 · 行政职权、教育责任和公益事项的范围](条文补录46201.lean#L7) · [第 3 条 · 协作与治理中的角色分配](条文补录34501.lean#L26) · [第 4 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L24) · [第 5 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L41) · [第 6 条 · 列举的两种以上主体身份](条文补录32003.lean#L23) · [7](新疆维吾尔自治区实施《中华人民共和国人民防空法》办法.lean#L11) · [第 8 条 · 同一事项的多项并列要求](条文补录32012.lean#L8) · [第 9 条 · 本地事项的依据条件与匹配结果](条文补录32008.lean#L9) · [第 10 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L27) · [第 11 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L57) · [第 12 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L114) · [第 13 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L73) · [第 14 条 · 本地与国家依据的并列检查](条文补录32602.lean#L8) · [第 15 条 · 条文明列的对象与对应事项](条文补录46401.lean#L24) · [第 16 条 · 特定区域内外与界线核定](条文补录32002.lean#L8) · [第 17 条 · 特定区域内外与界线核定](条文补录32002.lean#L26) · [第 18 条 · 地方分句所列主体与事项类别](条文补录32013.lean#L8) · [19](新疆维吾尔自治区实施《中华人民共和国人民防空法》办法.lean#L32) · [第 20 条 · 本地事项的依据条件与匹配结果](条文补录32008.lean#L26) · [第 21 条 · 完整前件与排除分支](条文补录14030.lean#L1150) · [第 22 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L25) · [第 23 条 · 列举的两种以上主体身份](条文补录32003.lean#L38) · [第 24 条 · 机关与事项之间明示的程序关系](条文补录34802.lean#L10) · [第 25 条 · 完整前件与适用依据分支](条文补录14030.lean#L1167) · [第 26 条 · 地方分句所列主体与事项类别](条文补录32013.lean#L29) · [第 27 条 · 本地事项的依据条件与匹配结果](条文补录32008.lean#L43) · [第 28 条 · 分项核对（权属变更备案缺项）](条文补录46402.lean#L7) · [第 29 条 · 地方分句所列主体与事项类别](条文补录32013.lean#L50) · [第 30 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L45) · [第 31 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L63) · [第 32 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L129) · [第 33 条 · 刑事责任分支](条文补录14124.lean#L286) · [第 34 条 · 单位和所属人员的关联身份](条文补录32004.lean#L8) · [第 35 条 · 本级机关与本地层级的匹配](条文补录32014.lean#L9) · [第 36 条 · 何时开始施行](条文补录14201.lean#L814) |
| [新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法](原文/新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L893) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L371) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L677) · [第 4 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L61) · [第 5 条 · 适用语境与履行义务](条文补录14130.lean#L453) · [第 6 条 · 禁止行为与对象同案核对](条文补录14115.lean#L300) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [8](新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法.lean#L11) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L895) · [第 10 条 · 工作措施与目标分列核对](条文补录14106.lean#L791) · [第 11 条 · 鼓励和支持措施的记录](条文补录21101.lean#L278) · [第 12 条 · 按项核对可选方式](条文补录14061.lean#L267) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 14 条 · 机构身份与可选事项记录](条文补录14092.lean#L1108) · [第 15 条 · 触发事实下的义务记录](条文补录14050.lean#L200) · [第 16 条 · 工作措施与目标分列核对](条文补录14106.lean#L810) · [第 17 条 · 工作措施与目标分列核对](条文补录14106.lean#L829) · [第 18 条 · 转引依据与办理记录](条文补录14069.lean#L1370) · [第 19 条 · 同一义务下的连续要求记录](条文补录14004.lean#L912) · [第 20 条 · 适用语境与履行义务](条文补录14130.lean#L470) · [第 21 条 · 政策表述与事项](条文补录14108.lean#L55) · [第 22 条 · 适用语境与履行义务](条文补录14130.lean#L487) · [第 23 条 · 机构身份与应办事项记录](条文补录14092.lean#L1126) · [第 24 条 · 指定主体实际经办的核对](条文补录14081.lean#L1472) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L1144) · [26](新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法.lean#L43) · [第 27 条 · 同句分段核对义务与可选行为](条文补录14101.lean#L1290) · [第 28 条 · 列明手段与对应事项核对](条文补录14067.lean#L41) · [第 29 条 · 前件和对应事项之事后办理](条文补录19501.lean#L242) · [第 30 条 · 同一义务下的连续要求记录](条文补录14004.lean#L929) · [第 31 条 · 机构身份与应办事项记录](条文补录14092.lean#L1162) · [第 32 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 33 条 · 转引依据与办理记录](条文补录14069.lean#L1386) · [第 34 条 · 指定主体实际经办的核对](条文补录14081.lean#L1489) · [第 35 条 · 后续条件和初始情形分开核对](条文补录14029.lean#L480) · [第 36 条 · 转引依据与办理记录](条文补录14069.lean#L1402) · [第 37 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L41) · [第 38 条 · 何时开始施行](条文补录14201.lean#L828) |
| [新疆维吾尔自治区实施《中华人民共和国公路法》办法](原文/新疆维吾尔自治区实施《中华人民共和国公路法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L911) · [第 2 条 · 适用语境与履行义务](条文补录14130.lean#L504) · [第 3 条 · 机构身份与应办事项记录](条文补录14092.lean#L1180) · [第 4 条 · 指定主体实际经办的核对](条文补录14081.lean#L1506) · [5](新疆维吾尔自治区实施《中华人民共和国公路法》办法.lean#L11) · [第 6 条 · 完整前件与应办分支](条文补录14030.lean#L1184) · [第 7 条 · 适用语境与履行义务](条文补录14130.lean#L521) · [第 8 条 · 适用语境与履行义务](条文补录14130.lean#L538) · [第 9 条 · 完整前件与应办分支](条文补录14030.lean#L1201) · [第 10 条 · 列举事项的分项归属](条文补录14047.lean#L1134) · [第 11 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1308) · [第 12 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L1326) · [第 13 条 · 转引依据与办理记录](条文补录14069.lean#L1418) · [第 14 条 · 明列经办方与办理记录](条文补录14002.lean#L117) · [第 15 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L522) · [第 16 条 · 机构身份与应办事项记录](条文补录14092.lean#L1198) · [第 17 条 · 触发事实下的义务记录](条文补录14810.lean#L13) · [第 18 条 · 完整前件与应办分支](条文补录14030.lean#L1218) · [第 19 条 · 机构身份与应办事项记录](条文补录14092.lean#L1216) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [21](新疆维吾尔自治区实施《中华人民共和国公路法》办法.lean#L32) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L368) · [第 23 条 · 机构身份与应办事项记录](条文补录14092.lean#L1234) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L299) · [第 25 条 · 限定方式与履行义务](条文补录14130.lean#L555) · [第 26 条 · 转引依据与办理记录](条文补录14069.lean#L1434) · [第 27 条 · 主语或事项与履行记录](条文补录14044.lean#L516) · [第 28 条 · 指定主体实际经办的核对](条文补录14081.lean#L1523) · [第 29 条 · 机构身份与应办事项记录](条文补录14092.lean#L1252) · [第 30 条 · 处分对象及认定核对](条文补录14033.lean#L1397) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 32 条 · 刑事责任分支](条文补录14124.lean#L299) · [第 33 条 · 转引依据与办理记录](条文补录14069.lean#L1450) · [第 34 条 · 何时开始施行](条文补录14201.lean#L845) |
| [新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法](原文/新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9) | 16 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L929) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L156) · [第 3 条 · 机构身份与应办事项记录](条文补录14092.lean#L1270) · [第 4 条 · 指定主体实际经办的核对](条文补录14081.lean#L1540) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L1288) · [第 6 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L67) · [7](新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L589) · [第 9 条 · 首项核对列明范围](条文补录17501.lean#L369) · [第 10 条 · 前件合读与禁止行为](条文补录15302.lean#L317) · [第 11 条 · 两项措施逐项核对](条文补录14106.lean#L848) · [12](新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法.lean#L27) · [第 13 条 · 机构身份与应办事项记录](条文补录14092.lean#L1306) · [第 14 条 · 所据情况和办理记录](条文补录14017.lean#L131) · [第 15 条 · 转引依据与办理记录](条文补录14069.lean#L1466) · [第 16 条 · 何时开始施行](条文补录14201.lean#L859) |
| [新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法](原文/新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L947) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L386) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 5 条 · 适用语境与履行义务](条文补录14130.lean#L572) · [第 6 条 · 办理程度核对](条文补录14116.lean#L13) · [第 7 条 · 机构身份与应办事项记录](条文补录14092.lean#L1324) · [第 8 条 · 层级履行核对](条文补录14057.lean#L28) · [第 9 条 · 机构身份与应办事项记录](条文补录14092.lean#L1342) · [第 10 条 · 适用语境与履行义务](条文补录14130.lean#L589) · [第 11 条 · 机构身份与应办事项记录](条文补录14092.lean#L1360) · [第 12 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 13 条 · 义务履行逐份记录核对](条文补录14120.lean#L66) · [第 14 条 · 适用语境与禁止行为](条文补录14130.lean#L606) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L390) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L606) · [第 17 条 · 标准规范核对](条文补录14135.lean#L13) · [18](新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法.lean#L11) · [第 19 条 · 分句条件义务](条文补录14019.lean#L40) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L335) · [第 21 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L461) · [第 22 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [23](新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法.lean#L32) · [第 24 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L48) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L353) · [第 26 条 · 机构身份与应办事项记录](条文补录14092.lean#L1378) · [第 27 条 · 机构身份与应办事项记录](条文补录14092.lean#L1396) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L385) · [第 29 条 · 禁止行为逐份记录核对](条文补录14120.lean#L84) · [第 30 条 · 机构身份与应办事项记录](条文补录14092.lean#L1414) · [第 31 条 · 机构身份与应办事项记录](条文补录14092.lean#L1432) · [第 32 条 · 赔偿和致损归属核对](条文补录14033.lean#L1415) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 34 条 · 转引依据与办理记录](条文补录14069.lean#L1482) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 36 条 · 何时开始施行](条文补录14201.lean#L876) |
| [新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法](原文/新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L965) · [第 2 条 · 适用语境与履行义务](条文补录14130.lean#L623) · [第 3 条 · 机构身份与应办事项记录](条文补录14092.lean#L1450) · [第 4 条 · 机构身份与职责记录](条文补录14092.lean#L1468) · [5](新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法.lean#L11) · [第 6 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L498) · [第 7 条 · 适用语境与行使权利](条文补录14130.lean#L640) · [第 8 条 · 择一事由的触发](条文补录14047.lean#L1151) · [第 9 条 · 完整前件与应办分支](条文补录14030.lean#L1235) · [第 10 条 · 适用语境与履行义务](条文补录14130.lean#L657) · [第 11 条 · 并列主体的禁止行为](条文补录14112.lean#L161) · [第 12 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L181) · [13](新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法.lean#L27) · [第 14 条 · 完整前件与应办分支](条文补录14030.lean#L1252) · [第 15 条 · 完整前件与应办分支](条文补录14030.lean#L1269) · [第 16 条 · 完整前件与可选分支](条文补录14030.lean#L1286) · [第 17 条 · 指定主体实际经办的核对](条文补录14081.lean#L1557) · [第 18 条 · 适用语境与选择办理](条文补录14130.lean#L674) · [第 19 条 · 适用语境与履行义务](条文补录14130.lean#L691) · [第 20 条 · 完整前件与应办分支](条文补录14030.lean#L1303) · [第 21 条 · 适用语境与选择办理](条文补录14130.lean#L708) · [第 22 条 · 同句分段核对义务与可选行为](条文补录14101.lean#L1344) · [第 23 条 · 完整前件与可选分支](条文补录14030.lean#L1320) · [第 24 条 · 机构身份与应办事项记录](条文补录14092.lean#L1486) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L1504) · [第 26 条 · 两项措施逐项核对](条文补录14106.lean#L867) · [第 27 条 · 条件与行为同案核对](条文补录15002.lean#L11) · [第 28 条 · 转引依据与办理记录](条文补录14069.lean#L1498) · [第 29 条 · 正向行为及其限定核对](条文补录14819.lean#L28) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 31 条 · 转引依据与办理记录](条文补录14069.lean#L1514) · [第 32 条 · 同句分段核对义务与可选行为](条文补录14101.lean#L1362) · [第 33 条 · 后续条件和初始情形分开核对](条文补录14029.lean#L516) · [第 34 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L534) · [第 35 条 · 处分对象与直接责任核对](条文补录14038.lean#L123) · [第 36 条 · 完整引文语境下的履行义务](条文补录17801.lean#L479) · [第 37 条 · 条件与规范方向核对](条文补录14049.lean#L56) · [第 38 条 · 单独分句中的选择办理](条文补录16401.lean#L209) · [第 39 条 · 何时开始施行](条文补录14201.lean#L890) |
| [新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法](原文/新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L983) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L401) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L336) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 5 条 · 逐项要求的履行记录](条文补录14047.lean#L1168) · [第 6 条 · 机构身份与应办事项记录](条文补录14092.lean#L1522) · [第 7 条 · 机构身份与职责记录](条文补录14092.lean#L1540) · [第 8 条 · 机构身份与应办事项记录](条文补录14092.lean#L1558) · [第 9 条 · 机构身份与应办事项记录](条文补录14092.lean#L1576) · [第 10 条 · 单项禁止记录核对](条文补录14016.lean#L112) · [第 11 条 · 工作措施与目标分列核对](条文补录14106.lean#L886) · [第 12 条 · 义务和义务分句分别核对](条文补录14141.lean#L316) · [13](新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法.lean#L11) · [第 14 条 · 转引依据与办理记录](条文补录14069.lean#L1530) · [第 15 条 · 机构身份与应办事项记录](条文补录14092.lean#L1594) · [第 16 条 · 机构身份与应办事项记录](条文补录14092.lean#L1612) · [第 17 条 · 机构身份与应办事项记录](条文补录14092.lean#L1630) · [第 18 条 · 适用语境与履行义务](条文补录14130.lean#L725) · [19](新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法.lean#L40) · [第 20 条 · 择一事由和适用性核对](条文补录14085.lean#L52) · [第 21 条 · 转引依据与办理记录](条文补录14069.lean#L1546) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L1648) · [第 23 条 · 两项措施逐项核对](条文补录14106.lean#L905) · [第 24 条 · 机构身份与应办事项记录](条文补录14092.lean#L1666) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L1684) · [第 26 条 · 工作措施与目标分列核对](条文补录14106.lean#L924) · [第 27 条 · 机构身份与应办事项记录](条文补录14092.lean#L1702) · [第 28 条 · 指定主体实际经办的核对](条文补录14081.lean#L1574) · [第 29 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 30 条 · 明列依据与办理记录核对](条文补录14003.lean#L71) · [第 31 条 · 机构身份与可选事项记录](条文补录14092.lean#L1720) · [第 32 条 · 机构身份与应办事项记录](条文补录14092.lean#L1738) · [第 33 条 · 机构身份与应办事项记录](条文补录14092.lean#L1756) · [第 34 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 35 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 36 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L487) · [第 37 条 · 处分对象与直接责任核对](条文补录14038.lean#L139) · [第 38 条 · 列举情形择一核对](条文补录14011.lean#L207) · [第 39 条 · 何时开始施行](条文补录14201.lean#L904) |
| [新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法](原文/新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae) | 42 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L114) · [第 2 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L30) · [第 3 条 · 地方工作方针中的主次和定位](条文补录34502.lean#L9) · [第 4 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [5](新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法.lean#L11) · [第 6 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L103) · [第 7 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L71) · [第 8 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 9 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [10](新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法.lean#L28) · [第 11 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L89) · [第 12 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L72) · [第 13 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L165) · [第 15 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 16 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L105) · [第 17 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 18 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L227) · [第 19 条 · 行为限制对象与共同例外](条文补录27201.lean#L93) · [第 20 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L45) · [第 21 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L258) · [第 22 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L289) · [第 23 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L93) · [第 24 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 25 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L121) · [第 26 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L135) · [第 27 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L198) · [第 28 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L78) · [第 29 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L95) · [第 30 条 · 明示工作方针与协调关系](条文补录25101.lean#L29) · [第 31 条 · 明示依据与义务适用事项](条文补录25501.lean#L57) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [第 33 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 34 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L12) · [第 35 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L113) · [第 36 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L130) · [第 37 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L46) · [第 38 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L130) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L209) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 41 条 · 完整引文语境下的履行义务](条文补录17801.lean#L497) · [第 42 条 · 何时开始施行](条文补录18101.lean#L62) |
| [新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法](原文/新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 3 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L320) · [第 4 条 · 分工和事项分别核对](条文补录14408.lean#L10) · [第 5 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L78) · [第 6 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 7 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [8](新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法.lean#L11) · [第 9 条 · 办理程度核对](条文补录14420.lean#L13) · [第 10 条 · 整句前提与履行义务](条文补录27101.lean#L45) · [第 11 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L101) · [第 12 条 · 指定主体共同办理的核对](条文补录14413.lean#L27) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L371) · [第 14 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L411) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L402) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L419) · [第 18 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L147) · [第 19 条 · 首项核对办理要求](条文补录17501.lean#L432) · [第 20 条 · 整句前提与履行义务](条文补录27101.lean#L62) · [第 21 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 22 条 · 整句前提与履行义务](条文补录27101.lean#L79) · [第 23 条 · 主语或事项与履行记录](条文补录14809.lean#L12) · [第 24 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L556) · [25](新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法.lean#L29) · [第 26 条 · 地方制度涉及的职责范围与受益对象](条文补录39201.lean#L58) · [第 27 条 · 指定主体实际经办的核对](条文补录14413.lean#L44) · [第 28 条 · 公共事项、地方职责及规范适用范围](条文补录40401.lean#L7) · [第 29 条 · 及时办理](条文补录14418.lean#L13) · [第 30 条 · 完整前件与可选分支](条文补录14405.lean#L28) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 32 条 · 及时办理](条文补录14418.lean#L26) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L227) · [第 34 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L47) · [第 35 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L245) · [第 36 条 · 列举的两种以上主体身份](条文补录31801.lean#L38) · [第 37 条 · 完整前件与适用依据分支](条文补录14405.lean#L45) · [第 38 条 · 何时开始施行](条文补录14407.lean#L115) |
| [新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法](原文/新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216) | 64 | [第 1 条 · 所引规范类别与依据范围](条文补录32007.lean#L39) · [第 2 条 · 行政区域与归属范围](条文补录32001.lean#L26) · [第 3 条 · 条文明列的对象与对应事项](条文补录46401.lean#L41) · [第 4 条 · 协作与治理中的角色分配](条文补录34501.lean#L43) · [第 5 条 · 公共服务及行政工作列举的职责](条文补录45601.lean#L7) · [第 6 条 · 分项核对（目的和行为要件）](条文补录46403.lean#L7) · [第 7 条 · 条文明列的对象与对应事项](条文补录46401.lean#L58) · [第 8 条 · 办事时间与组织方式的限定](条文补录36403.lean#L10) · [第 9 条 · 按并列称谓核对人员和机关范围](条文补录32010.lean#L29) · [第 10 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 11 条 · 同一事项的多项并列要求](条文补录32012.lean#L23) · [第 12 条 · 县级以上机关的属地与职能](条文补录32015.lean#L9) · [第 13 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L57) · [第 14 条 · 分项核对（法院认定权限）](条文补录46404.lean#L7) · [第 15 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L144) · [第 16 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L89) · [第 17 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L159) · [第 18 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L174) · [第 19 条 · 制度或文件的指定形成与实施阶段](条文补录32017.lean#L9) · [第 20 条 · 明示禁止的行为与对象核对](条文补录34202.lean#L11) · [第 21 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L48) · [第 22 条 · 有关部门协作的角色与方向](条文补录32901.lean#L22) · [第 23 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L68) · [第 24 条 · 条文明列的对象与对应事项](条文补录46401.lean#L75) · [第 25 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L81) · [第 26 条 · 行政区域与归属范围](条文补录32001.lean#L44) · [第 27 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L88) · [第 28 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L73) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录32010.lean#L50) · [第 30 条 · 地方程序中的时间与方式要求](条文补录32016.lean#L9) · [第 31 条 · 明示许可的行为范围](条文补录34203.lean#L11) · [第 32 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L108) · [第 33 条 · 明示许可的行为范围](条文补录34203.lean#L25) · [第 34 条 · 地方程序中的时间与方式要求](条文补录32016.lean#L30) · [第 35 条 · 列举的两种以上主体身份](条文补录32003.lean#L53) · [第 36 条 · 地方分句所列主体与事项类别](条文补录32013.lean#L71) · [第 37 条 · 公共服务及行政工作列举的职责](条文补录45601.lean#L24) · [第 38 条 · 按并列称谓核对人员和机关范围](条文补录32010.lean#L71) · [第 39 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L129) · [第 40 条 · 分项核对（教育改造对象首项）](条文补录46405.lean#L7) · [第 41 条 · 分项核对（单独关押第三项）](条文补录46406.lean#L7) · [第 42 条 · 办事时间与组织方式的限定](条文补录36403.lean#L29) · [第 43 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L189) · [第 44 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L99) · [第 45 条 · 地方制度与区域适用事项](条文补录41401.lean#L347) · [第 46 条 · 地方制度与区域适用事项](条文补录41401.lean#L364) · [47](新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法.lean#L11) · [第 48 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L117) · [第 49 条 · 地方分句所列主体与事项类别](条文补录32013.lean#L92) · [50](新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法.lean#L27) · [第 51 条 · 地方分句所列主体与事项类别](条文补录32013.lean#L113) · [第 52 条 · 责任承担和处理环节的核对](条文补录32301.lean#L23) · [第 53 条 · 分项核对（第八十条转引）](条文补录46407.lean#L7) · [第 54 条 · 分项核对（第八十一条转引首项）](条文补录46408.lean#L7) · [第 55 条 · 按并列称谓核对人员和机关范围](条文补录32010.lean#L92) · [第 56 条 · 机关与事项之间明示的程序关系](条文补录34802.lean#L28) · [第 57 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L146) · [第 58 条 · 机关与事项之间明示的程序关系](条文补录34802.lean#L46) · [第 59 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L89) · [第 60 条 · 分项核对（第八十八条第二款转引）](条文补录46409.lean#L7) · [第 61 条 · 分项核对（第八十八条第一款转引）](条文补录46410.lean#L7) · [第 62 条 · 列举的两种以上主体身份](条文补录32003.lean#L68) · [第 63 条 · 所引规范类别与依据范围](条文补录32007.lean#L54) · [第 64 条 · 何时开始施行](条文补录32006.lean#L14) |
| [新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7) | 76 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1001) · [第 2 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 3 条 · 主语或事项与履行记录](条文补录14044.lean#L534) · [第 4 条 · 机构身份与应办事项记录](条文补录14092.lean#L1774) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L1792) · [第 6 条 · 指定主体实际经办的核对](条文补录14081.lean#L1591) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L335) · [第 8 条 · 主语或事项与履行记录](条文补录14044.lean#L552) · [第 9 条 · 适用语境与履行义务](条文补录14130.lean#L742) · [第 10 条 · 机构身份与应办事项记录](条文补录14093.lean#L10) · [第 11 条 · 指定主体实际经办的核对](条文补录14081.lean#L1608) · [第 12 条 · 机构身份与可选事项记录](条文补录14093.lean#L28) · [第 13 条 · 指定主体实际经办的核对](条文补录14081.lean#L1625) · [第 14 条 · 指定主体实际经办的核对](条文补录14081.lean#L1642) · [第 15 条 · 指定事件之前的办理记录](条文补录14051.lean#L762) · [第 16 条 · 机构身份与应办事项记录](条文补录14093.lean#L46) · [第 17 条 · 适用语境与选择办理](条文补录14130.lean#L759) · [第 18 条 · 列举事项的分项归属](条文补录14047.lean#L1185) · [第 19 条 · 同一义务下的连续要求记录](条文补录14004.lean#L946) · [第 20 条 · 列举事项的分项归属](条文补录14047.lean#L1202) · [第 21 条 · 交付表决与表决记录](条文补录14123.lean#L81) · [第 22 条 · 机构身份与应办事项记录](条文补录14093.lean#L64) · [第 23 条 · 同句分段核对义务与义务](条文补录14101.lean#L1380) · [第 24 条 · 完整前件与应办分支](条文补录14030.lean#L1337) · [第 25 条 · 列举事项的分项归属](条文补录14047.lean#L1219) · [第 26 条 · 同句分段核对义务与义务](条文补录14101.lean#L1398) · [第 27 条 · 指定主体实际经办的核对](条文补录14081.lean#L1659) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L573) · [第 29 条 · 适用语境与履行义务](条文补录14130.lean#L776) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L590) · [第 31 条 · 指定主体实际经办的核对](条文补录14081.lean#L1676) · [第 32 条 · 正向行为及其限定核对](条文补录14115.lean#L316) · [第 33 条 · 适用语境与履行义务](条文补录14130.lean#L793) · [第 34 条 · 适用语境与履行义务](条文补录14130.lean#L810) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 36 条 · 指定主体实际经办的核对](条文补录14081.lean#L1693) · [第 37 条 · 可选行为记录](条文补录14099.lean#L107) · [第 38 条 · 机构身份与应办事项记录](条文补录14093.lean#L82) · [第 39 条 · 适用语境与选择办理](条文补录14130.lean#L827) · [第 40 条 · 列举事项的分项归属](条文补录14047.lean#L1236) · [第 41 条 · 指定主体实际经办的核对](条文补录14082.lean#L10) · [第 42 条 · 指定事件之后的办理记录](条文补录14051.lean#L778) · [第 43 条 · 适用语境与选择办理](条文补录14130.lean#L844) · [第 44 条 · 列举事项的分项归属](条文补录14047.lean#L1253) · [第 45 条 · 送交审议或审核与办理记录](条文补录14123.lean#L98) · [第 46 条 · 明列经办方与办理记录](条文补录14002.lean#L132) · [第 47 条 · 主语或事项与履行记录](条文补录14044.lean#L570) · [第 48 条 · 转引依据与办理记录](条文补录14069.lean#L1562) · [第 49 条 · 适用语境与履行义务](条文补录14130.lean#L861) · [50](新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L11) · [第 51 条 · 机构身份与应办事项记录](条文补录14093.lean#L100) · [第 52 条 · 同一义务下的连续要求记录](条文补录14004.lean#L963) · [第 53 条 · 适用语境与履行义务](条文补录14130.lean#L878) · [第 54 条 · 可选行为中的两个分支](条文补录14100.lean#L48) · [第 55 条 · 适用语境与履行义务](条文补录14130.lean#L895) · [第 56 条 · 单独分句中的选择办理](条文补录16401.lean#L245) · [57](新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L33) · [第 58 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [第 59 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L215) · [第 60 条 · 机构身份与可选事项记录](条文补录14093.lean#L118) · [第 61 条 · 适用语境与禁止行为](条文补录14130.lean#L912) · [第 62 条 · 适用语境与选择办理](条文补录14130.lean#L929) · [第 63 条 · 机构身份与应办事项记录](条文补录14093.lean#L136) · [第 64 条 · 适用语境与选择办理](条文补录14130.lean#L946) · [第 65 条 · 列举事项的分项归属](条文补录14047.lean#L1270) · [第 66 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 67 条 · 指定主体作出决定的核对](条文补录14082.lean#L27) · [第 68 条 · 义务中的两项关联记录](条文补录14065.lean#L63) · [第 69 条 · 指定事件之前的办理记录](条文补录14051.lean#L794) · [第 70 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L66) · [第 71 条 · 机构身份与应办事项记录](条文补录14093.lean#L154) · [第 72 条 · 机关承办候选逐项核对](条文补录14088.lean#L42) · [第 73 条 · 可选行为及其限定核对](条文补录14115.lean#L332) · [第 74 条 · 指定主体实际经办的核对](条文补录14082.lean#L44) · [第 75 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L10) · [第 76 条 · 何时开始施行](条文补录27401.lean#L14) |
| [新疆维吾尔自治区实施《中华人民共和国国家安全法》办法](原文/新疆维吾尔自治区实施《中华人民共和国国家安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L416) · [第 3 条 · 协作与治理中的角色分配](条文补录34501.lean#L60) · [第 4 条 · 多项原则分项复核](条文补录14059.lean#L56) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [6](新疆维吾尔自治区实施《中华人民共和国国家安全法》办法.lean#L11) · [第 7 条 · 加强工作力度核对](条文补录14104.lean#L65) · [第 8 条 · 本级或同级预算列入核对](条文补录14020.lean#L11) · [第 9 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [10](新疆维吾尔自治区实施《中华人民共和国国家安全法》办法.lean#L29) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L696) · [第 12 条 · 工作措施与目标分列核对](条文补录14106.lean#L943) · [第 13 条 · 地方制度与区域适用事项](条文补录41401.lean#L381) · [第 14 条 · 正向行为及其限定核对](条文补录14115.lean#L348) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L407) · [第 16 条 · 同一记录办理事项核对](条文补录14007.lean#L75) · [第 17 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L146) · [第 18 条 · 工作措施与目标分列核对](条文补录14106.lean#L962) · [第 19 条 · 加强工作](条文补录14008.lean#L25) · [第 20 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L163) · [第 21 条 · 工作措施与目标分列核对](条文补录14106.lean#L981) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L354) · [第 23 条 · 工作措施与目标分列核对](条文补录14106.lean#L1000) · [第 24 条 · 明示义务主体与共同条件](条文补录27201.lean#L114) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L425) · [第 26 条 · 机构身份与应办事项记录](条文补录14093.lean#L172) · [第 27 条 · 明示办理主体与职责范围](条文补录27201.lean#L135) · [第 28 条 · 制度建立和完善分项核对](条文补录14072.lean#L161) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 30 条 · 同级机关与参照层级的匹配](条文补录30401.lean#L63) · [第 31 条 · 所据情况和办理记录](条文补录14017.lean#L148) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L443) · [第 33 条 · 同一记录办理事项核对](条文补录14007.lean#L91) · [第 34 条 · 地方制度与区域适用事项](条文补录41401.lean#L398) · [第 35 条 · 制度建立和完善分项核对](条文补录14072.lean#L176) · [第 36 条 · 责任承担和处理环节的核对](条文补录32301.lean#L39) · [第 37 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L263) · [第 38 条 · 何时开始施行](条文补录14201.lean#L918) |
| [新疆维吾尔自治区实施《中华人民共和国土地管理法》办法](原文/新疆维吾尔自治区实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee) | 59 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 适用语境与履行义务](条文补录14130.lean#L963) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L373) · [第 4 条 · 机构身份与应办事项记录](条文补录14093.lean#L190) · [第 5 条 · 指定主体实际经办的核对](条文补录14082.lean#L61) · [第 6 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L113) · [第 7 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L86) · [第 8 条 · 指定主体实际经办的核对](条文补录14082.lean#L78) · [第 9 条 · 适用语境与选择办理](条文补录14130.lean#L980) · [第 10 条 · 适用语境与履行义务](条文补录14130.lean#L997) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L461) · [第 12 条 · 另有规定转致核对](条文补录14036.lean#L12) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L479) · [第 14 条 · 机构身份与应办事项记录](条文补录14093.lean#L208) · [第 15 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L552) · [第 16 条 · 适用语境与禁止行为](条文补录14130.lean#L1014) · [第 17 条 · 完整前件与可选分支](条文补录14030.lean#L1354) · [第 18 条 · 机构身份与应办事项记录](条文补录14093.lean#L226) · [第 19 条 · 按项核对办理要求](条文补录14061.lean#L284) · [第 20 条 · 按项核对择一事由](条文补录14061.lean#L301) · [第 21 条 · 指定主体实际经办的核对](条文补录14082.lean#L95) · [第 22 条 · 指定主体实际经办的核对](条文补录14082.lean#L112) · [第 23 条 · 按项核对办理规定](条文补录14061.lean#L318) · [第 24 条 · 规定要求核对](条文补录14135.lean#L26) · [第 25 条 · 转引依据与办理记录](条文补录14069.lean#L1578) · [26](新疆维吾尔自治区实施《中华人民共和国土地管理法》办法.lean#L11) · [第 27 条 · 适用语境与履行义务](条文补录14130.lean#L1031) · [第 28 条 · 指定主体实际经办的核对](条文补录14082.lean#L129) · [第 29 条 · 完整前件与应办分支](条文补录14030.lean#L1371) · [第 30 条 · 机构身份与应办事项记录](条文补录14093.lean#L244) · [第 31 条 · 主语或事项与履行记录](条文补录14044.lean#L588) · [第 32 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L84) · [第 33 条 · 指定事件之前的办理记录](条文补录14051.lean#L810) · [第 34 条 · 参照依据与可比性记录](条文补录14069.lean#L1594) · [第 35 条 · 机构身份与应办事项记录](条文补录14093.lean#L262) · [第 36 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1416) · [第 37 条 · 同一义务下的连续要求记录](条文补录14004.lean#L980) · [第 38 条 · 正向行为及其限定核对](条文补录14115.lean#L364) · [第 39 条 · 机构身份与职责记录](条文补录14093.lean#L280) · [40](新疆维吾尔自治区实施《中华人民共和国土地管理法》办法.lean#L44) · [第 41 条 · 机构身份与应办事项记录](条文补录14093.lean#L298) · [第 42 条 · 逐项要求的履行记录](条文补录14047.lean#L1287) · [第 43 条 · 同句分段核对义务与义务](条文补录14101.lean#L1434) · [第 44 条 · 适用语境与履行义务](条文补录14130.lean#L1048) · [第 45 条 · 明示办理依据和办理记录](条文补录14017.lean#L165) · [第 46 条 · 机构身份与应办事项记录](条文补录14093.lean#L316) · [第 47 条 · 机构身份与应办事项记录](条文补录14093.lean#L334) · [第 48 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 49 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L607) · [第 50 条 · 义务和义务分句分别核对](条文补录14141.lean#L332) · [第 51 条 · 明示承办与办理环节](条文补录14014.lean#L58) · [第 52 条 · 前件和对应事项之事实前提](条文补录19501.lean#L314) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 54 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 55 条 · 完整前件与指定办理分支](条文补录14030.lean#L1388) · [第 56 条 · 处罚条件及认定核对](条文补录14033.lean#L1433) · [第 57 条 · 处分对象及认定核对](条文补录14033.lean#L1451) · [第 58 条 · 转引依据与办理记录](条文补录14070.lean#L10) · [第 59 条 · 何时开始施行](条文补录14201.lean#L932) |
| [新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法](原文/新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5) | 66 | [第 1 条 · 制定目的与本地前提核对](条文补录14045.lean#L1019) · [第 2 条 · 前件合读与履行义务](条文补录15302.lean#L497) · [第 3 条 · 同句分段核对义务与义务](条文补录14101.lean#L1452) · [第 4 条 · 分工和明示地域核对](条文补录14041.lean#L55) · [5](新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法.lean#L11) · [第 6 条 · 机构身份与应办事项记录](条文补录14093.lean#L352) · [第 7 条 · 并列主体的行为义务](条文补录14112.lean#L176) · [第 8 条 · 指定主体实际经办的核对](条文补录14082.lean#L146) · [第 9 条 · 同一义务下的连续要求记录](条文补录14004.lean#L997) · [第 10 条 · 限定方式与履行义务](条文补录14130.lean#L1065) · [第 11 条 · 指定事件之后的办理记录](条文补录14051.lean#L826) · [第 12 条 · 指定主体实际经办的核对](条文补录14082.lean#L163) · [第 13 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L1470) · [第 14 条 · 明示承办与办理环节](条文补录14014.lean#L74) · [第 15 条 · 主语或事项与履行记录](条文补录14044.lean#L606) · [第 16 条 · 完整前件与应办分支](条文补录14030.lean#L1405) · [第 17 条 · 适用语境与履行义务](条文补录14130.lean#L1082) · [第 18 条 · 直接禁止行为](条文补录14126.lean#L52) · [第 19 条 · 适用语境与履行义务](条文补录14130.lean#L1099) · [第 20 条 · 适用语境与履行义务](条文补录14130.lean#L1116) · [第 21 条 · 按项核对办理要求](条文补录14061.lean#L335) · [第 22 条 · 义务和义务分句分别核对](条文补录14141.lean#L348) · [第 23 条 · 完整前件与应办分支](条文补录14030.lean#L1422) · [第 24 条 · 转引依据与办理记录](条文补录14070.lean#L26) · [第 25 条 · 按项核对择一事由](条文补录14061.lean#L352) · [第 26 条 · 机构身份与应办事项记录](条文补录14093.lean#L370) · [第 27 条 · 列举事项的分项归属](条文补录14047.lean#L1304) · [第 28 条 · 指定主体实际经办的核对](条文补录14082.lean#L180) · [第 29 条 · 明列事项的承办核对](条文补录14060.lean#L80) · [第 30 条 · 正向行为及其限定核对](条文补录14115.lean#L380) · [第 31 条 · 完整前件与应办分支](条文补录14030.lean#L1439) · [第 32 条 · 义务和义务分句分别核对](条文补录14141.lean#L364) · [第 33 条 · 按项核对办理要求](条文补录14061.lean#L369) · [第 34 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L570) · [第 35 条 · 逐项要求的履行记录](条文补录14047.lean#L1321) · [第 36 条 · 列举事项的分项归属](条文补录14047.lean#L1338) · [第 37 条 · 完整前件与指定办理分支](条文补录14030.lean#L1456) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 39 条 · 逐项要求的履行记录](条文补录14047.lean#L1355) · [40](新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法.lean#L28) · [第 41 条 · 机构身份与禁止事项记录](条文补录14093.lean#L388) · [第 42 条 · 适用语境与选择办理](条文补录14130.lean#L1133) · [第 43 条 · 指定主体实际经办的核对](条文补录14082.lean#L197) · [第 44 条 · 明列经办方与办理记录](条文补录14002.lean#L147) · [第 45 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L674) · [第 46 条 · 机构身份与应办事项记录](条文补录14093.lean#L406) · [第 47 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 48 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L588) · [第 49 条 · 完整前件与应办分支](条文补录14030.lean#L1473) · [第 50 条 · 同句分段核对义务与义务](条文补录14101.lean#L1488) · [第 51 条 · 机构身份与应办事项记录](条文补录14093.lean#L424) · [第 52 条 · 指定主体实际经办的核对](条文补录14082.lean#L214) · [第 53 条 · 条件与行为同案核对](条文补录14086.lean#L101) · [第 54 条 · 机构身份与应办事项记录](条文补录14093.lean#L442) · [第 55 条 · 机构身份与应办事项记录](条文补录14093.lean#L460) · [第 56 条 · 责令事项及前提核对](条文补录14033.lean#L1469) · [第 57 条 · 责令事项及前提核对](条文补录14033.lean#L1487) · [第 58 条 · 处分对象与直接责任核对](条文补录14038.lean#L155) · [第 59 条 · 责令停止事项核对](条文补录14035.lean#L56) · [第 60 条 · 责令事项及前提核对](条文补录14033.lean#L1505) · [第 61 条 · 责令事项及前提核对](条文补录14033.lean#L1523) · [第 62 条 · 责令事项及前提核对](条文补录14033.lean#L1541) · [第 63 条 · 前件合读与选择办理](条文补录15302.lean#L515) · [第 64 条 · 处罚条件及认定核对](条文补录14033.lean#L1559) · [第 65 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L774) · [第 66 条 · 何时开始施行](条文补录14201.lean#L946) |
| [新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法](原文/新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59) | 29 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L715) · [第 3 条 · 指定主体实际经办的核对](条文补录14082.lean#L231) · [第 4 条 · 明示并列义务同案核对](条文补录14066.lean#L43) · [第 5 条 · 机构身份与可选事项记录](条文补录14093.lean#L478) · [第 6 条 · 明列经办方与办理记录](条文补录14002.lean#L162) · [第 7 条 · 同句分段核对义务与义务](条文补录14101.lean#L1506) · [第 8 条 · 完整引文语境下的选择办理](条文补录17801.lean#L515) · [第 9 条 · 转引依据与办理记录](条文补录14070.lean#L42) · [第 10 条 · 机构身份与可选事项记录](条文补录14093.lean#L496) · [第 11 条 · 适用语境与履行义务](条文补录14130.lean#L1150) · [第 12 条 · 适用语境与选择办理](条文补录14130.lean#L1167) · [第 13 条 · 指定主体实际经办的核对](条文补录14082.lean#L248) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [第 15 条 · 机构身份与应办事项记录](条文补录14093.lean#L514) · [第 16 条 · 指定主体实际经办的核对](条文补录14082.lean#L265) · [第 17 条 · 机构身份与应办事项记录](条文补录14093.lean#L532) · [18](新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [第 19 条 · 指定主体实际经办的核对](条文补录14082.lean#L282) · [第 20 条 · 列举事项的分项归属](条文补录14047.lean#L1372) · [第 21 条 · 适用语境与禁止行为](条文补录14130.lean#L1184) · [22](新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L32) · [第 23 条 · 明示承办与办理环节](条文补录14014.lean#L90) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L606) · [第 25 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L112) · [第 26 条 · 指定主体实际经办的核对](条文补录14082.lean#L299) · [第 27 条 · 直接适用与事项核对](条文补录14013.lean#L95) · [第 28 条 · 职责分配中的具体承办事项](条文补录21501.lean#L31) · [第 29 条 · 何时开始施行](条文补录14201.lean#L960) |
| [新疆维吾尔自治区实施《中华人民共和国就业促进法》办法](原文/新疆维吾尔自治区实施《中华人民共和国就业促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983) | 59 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1037) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L431) · [第 3 条 · 工作措施与目标分列核对](条文补录14106.lean#L1019) · [第 4 条 · 机构身份与应办事项记录](条文补录14093.lean#L550) · [第 5 条 · 机构身份与应办事项记录](条文补录14093.lean#L568) · [第 6 条 · 机构身份与职责记录](条文补录14093.lean#L586) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L533) · [第 8 条 · 适用语境与履行义务](条文补录14130.lean#L1201) · [第 9 条 · 机构身份与应办事项记录](条文补录14093.lean#L604) · [第 10 条 · 指定主体实际经办的核对](条文补录14082.lean#L316) · [第 11 条 · 机构身份与应办事项记录](条文补录14093.lean#L622) · [第 12 条 · 机构身份与应办事项记录](条文补录14093.lean#L640) · [第 13 条 · 适用语境与履行义务](条文补录14130.lean#L1218) · [第 14 条 · 机构身份与应办事项记录](条文补录14093.lean#L658) · [第 15 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1524) · [第 16 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1014) · [第 17 条 · 机构身份与应办事项记录](条文补录14093.lean#L676) · [18](新疆维吾尔自治区实施《中华人民共和国就业促进法》办法.lean#L11) · [第 19 条 · 机构身份与应办事项记录](条文补录14093.lean#L694) · [第 20 条 · 机构身份与应办事项记录](条文补录14093.lean#L712) · [第 21 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L351) · [第 22 条 · 机构身份与应办事项记录](条文补录14093.lean#L730) · [第 23 条 · 机构身份与应办事项记录](条文补录14093.lean#L748) · [第 24 条 · 机构身份与应办事项记录](条文补录14093.lean#L766) · [第 25 条 · 工作措施与目标分列核对](条文补录14106.lean#L1038) · [第 26 条 · 机构身份与应办事项记录](条文补录14093.lean#L784) · [第 27 条 · 机构身份与应办事项记录](条文补录14093.lean#L802) · [第 28 条 · 先义务后禁止分句核对](条文补录14134.lean#L12) · [第 29 条 · 禁令和禁令分句分别核对](条文补录14141.lean#L380) · [第 30 条 · 机构身份与应办事项记录](条文补录14093.lean#L820) · [第 31 条 · 机构身份与应办事项记录](条文补录14093.lean#L838) · [第 32 条 · 拒绝录用和解除劳动关系的歧视禁令](条文补录44601.lean#L7) · [第 33 条 · 机构身份与应办事项记录](条文补录14093.lean#L856) · [第 34 条 · 机构身份与应办事项记录](条文补录14093.lean#L874) · [第 35 条 · 机构身份与应办事项记录](条文补录14093.lean#L892) · [第 36 条 · 机构身份与应办事项记录](条文补录14093.lean#L910) · [第 37 条 · 机构身份与应办事项记录](条文补录14093.lean#L928) · [第 38 条 · 机构身份与应办事项记录](条文补录14093.lean#L946) · [第 39 条 · 机构身份与应办事项记录](条文补录14093.lean#L964) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L436) · [第 41 条 · 机构身份与应办事项记录](条文补录14093.lean#L982) · [第 42 条 · 转引依据与办理记录](条文补录14070.lean#L58) · [第 43 条 · 机构身份与可选事项记录](条文补录14093.lean#L1000) · [第 44 条 · 机构身份与应办事项记录](条文补录14093.lean#L1018) · [第 45 条 · 机构身份与应办事项记录](条文补录14093.lean#L1036) · [第 46 条 · 机构身份与应办事项记录](条文补录14093.lean#L1054) · [第 47 条 · 转引依据与办理记录](条文补录14070.lean#L74) · [第 48 条 · 层级履行核对](条文补录14057.lean#L43) · [第 49 条 · 机构身份与应办事项记录](条文补录14093.lean#L1072) · [第 50 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1031) · [第 51 条 · 机构身份与应办事项记录](条文补录14093.lean#L1090) · [52](新疆维吾尔自治区实施《中华人民共和国就业促进法》办法.lean#L27) · [第 53 条 · 机构身份与应办事项记录](条文补录14093.lean#L1108) · [第 54 条 · 处分对象与直接责任核对](条文补录14038.lean#L171) · [第 55 条 · 完整前件与可选分支](条文补录14030.lean#L1490) · [第 56 条 · 处罚条件及认定核对](条文补录14033.lean#L1577) · [第 57 条 · 责令事项及前提核对](条文补录14033.lean#L1595) · [第 58 条 · 转引依据与办理记录](条文补录14070.lean#L90) · [第 59 条 · 何时开始施行](条文补录14201.lean#L977) |
| [新疆维吾尔自治区实施《中华人民共和国工会法》办法](原文/新疆维吾尔自治区实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a) | 38 | [第 1 条 · 制定目的与本地前提核对](条文补录14045.lean#L1055) · [第 2 条 · 机构身份与应办事项记录](条文补录14093.lean#L1126) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L174) · [第 4 条 · 列举前两项归类核对](条文补录14056.lean#L147) · [第 5 条 · 指定主体实际经办的核对](条文补录14082.lean#L333) · [第 6 条 · 适用语境与选择办理](条文补录14130.lean#L1235) · [第 7 条 · 同句分段核对权利与义务](条文补录14101.lean#L1542) · [第 8 条 · 指定主体实际经办的核对](条文补录14082.lean#L350) · [第 9 条 · 适用语境与履行义务](条文补录14130.lean#L1252) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L392) · [第 11 条 · 机构身份与可选事项记录](条文补录14093.lean#L1144) · [第 12 条 · 指定主体实际经办的核对](条文补录14082.lean#L367) · [第 13 条 · 适用语境与禁止行为](条文补录14130.lean#L1269) · [第 14 条 · 机构身份与应办事项记录](条文补录14093.lean#L1162) · [第 15 条 · 指定主体实际经办的核对](条文补录14082.lean#L384) · [16](新疆维吾尔自治区实施《中华人民共和国工会法》办法.lean#L11) · [第 17 条 · 同句分段核对权利与义务](条文补录14101.lean#L1560) · [第 18 条 · 指定主体实际经办的核对](条文补录14082.lean#L401) · [第 19 条 · 机构身份与应办事项记录](条文补录14093.lean#L1180) · [第 20 条 · 列明单位的具体履职事项](条文补录23601.lean#L10) · [第 21 条 · 完整前件与行权分支](条文补录14030.lean#L1507) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L708) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L551) · [第 24 条 · 机构身份与应办事项记录](条文补录14093.lean#L1198) · [第 25 条 · 机构身份与应办事项记录](条文补录14093.lean#L1216) · [第 26 条 · 机构身份与应办事项记录](条文补录14093.lean#L1234) · [第 27 条 · 机构身份与职责记录](条文补录14093.lean#L1252) · [第 28 条 · 同句分段核对义务与义务](条文补录14101.lean#L1578) · [29](新疆维吾尔自治区实施《中华人民共和国工会法》办法.lean#L31) · [第 30 条 · 完整前件与应办分支](条文补录14030.lean#L1524) · [第 31 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 32 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1596) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L725) · [第 34 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L232) · [第 35 条 · 责令事项及前提核对](条文补录14033.lean#L1613) · [第 36 条 · 责令事项及前提核对](条文补录14033.lean#L1631) · [第 37 条 · 完整前件与适用依据分支](条文补录14030.lean#L1541) · [第 38 条 · 何时开始施行](条文补录27401.lean#L28) |
| [新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法](原文/新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1073) · [第 2 条 · 机构身份与应办事项记录](条文补录14093.lean#L1270) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 4 条 · 转引依据与办理记录](条文补录14070.lean#L106) · [第 5 条 · 适用语境与禁止行为](条文补录14130.lean#L1286) · [6](新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [7](新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L28) · [第 8 条 · 适用语境与履行义务](条文补录14130.lean#L1303) · [第 9 条 · 机构身份与应办事项记录](条文补录14093.lean#L1288) · [第 10 条 · 适用语境与履行义务](条文补录14130.lean#L1320) · [第 11 条 · 前件和对应事项之事实前提](条文补录19501.lean#L332) · [第 12 条 · 转引依据与办理记录](条文补录14070.lean#L122) · [第 13 条 · 明示权利分句的行使与保留](条文补录30201.lean#L124) · [第 14 条 · 转引依据与办理记录](条文补录14070.lean#L138) · [第 15 条 · 参照依据与可比性记录](条文补录14070.lean#L154) · [第 16 条 · 转引依据与办理记录](条文补录14070.lean#L170) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L453) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L569) · [第 19 条 · 转引依据与办理记录](条文补录14070.lean#L186) · [第 20 条 · 完整前件与应办分支](条文补录14030.lean#L1558) · [第 21 条 · 机构身份与应办事项记录](条文补录14093.lean#L1306) · [第 22 条 · 适用语境与履行义务](条文补录14130.lean#L1337) · [第 23 条 · 处理依据转引核对](条文补录14033.lean#L1649) · [第 24 条 · 适用语境与行使权利](条文补录14130.lean#L1354) · [第 25 条 · 参照依据与可比性记录](条文补录14070.lean#L202) · [第 26 条 · 何时开始施行](条文补录14201.lean#L991) |
| [新疆维吾尔自治区实施《中华人民共和国教师法》若干规定](原文/新疆维吾尔自治区实施《中华人民共和国教师法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7) | 30 | [第 1 条 · 制定目的与本地前提核对](条文补录14045.lean#L1091) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L109) · [第 3 条 · 转引依据与办理记录](条文补录14070.lean#L218) · [第 4 条 · 适用语境与履行义务](条文补录14130.lean#L1371) · [第 5 条 · 机构身份与应办事项记录](条文补录14093.lean#L1324) · [第 6 条 · 完整前件与应办分支](条文补录14030.lean#L1575) · [第 7 条 · 转引依据与办理记录](条文补录14070.lean#L234) · [第 8 条 · 机构身份与应办事项记录](条文补录14093.lean#L1342) · [第 9 条 · 义务履行逐份记录核对](条文补录14120.lean#L102) · [第 10 条 · 机构身份与应办事项记录](条文补录14093.lean#L1360) · [第 11 条 · 教育专项支出下限](条文补录36601.lean#L8) · [第 12 条 · 机构身份与应办事项记录](条文补录14093.lean#L1378) · [第 13 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L45) · [第 14 条 · 机构身份与应办事项记录](条文补录14093.lean#L1396) · [15](新疆维吾尔自治区实施《中华人民共和国教师法》若干规定.lean#L11) · [第 16 条 · 义务中的两项关联记录](条文补录14065.lean#L80) · [第 17 条 · 正向行为及其限定核对](条文补录14115.lean#L396) · [第 18 条 · 机构身份与应办事项记录](条文补录14093.lean#L1414) · [第 19 条 · 完整前件与指定办理分支](条文补录14030.lean#L1592) · [第 20 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 21 条 · 机构身份与应办事项记录](条文补录14093.lean#L1432) · [第 22 条 · 机构身份与应办事项记录](条文补录14093.lean#L1450) · [第 23 条 · 选项和禁令分句分别核对](条文补录14141.lean#L396) · [第 24 条 · 机构身份与可选事项记录](条文补录14093.lean#L1468) · [第 25 条 · 主语或事项与履行记录](条文补录14044.lean#L624) · [第 26 条 · 列举情形择一核对](条文补录14011.lean#L221) · [第 27 条 · 责令事项及前提核对](条文补录14033.lean#L1667) · [28](新疆维吾尔自治区实施《中华人民共和国教师法》若干规定.lean#L28) · [第 29 条 · 机关承办候选逐项核对](条文补录14088.lean#L58) · [第 30 条 · 何时开始施行](条文补录14201.lean#L1008) |
| [新疆维吾尔自治区实施《中华人民共和国文物保护法》办法](原文/新疆维吾尔自治区实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca) | 38 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L114) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L446) · [第 3 条 · 机构身份与职责记录](条文补录14093.lean#L1486) · [第 4 条 · 机构身份与应办事项记录](条文补录14093.lean#L1504) · [第 5 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L81) · [第 6 条 · 适用语境与履行义务](条文补录14130.lean#L1388) · [第 7 条 · 完整前件与适用依据分支](条文补录14030.lean#L1609) · [8](新疆维吾尔自治区实施《中华人民共和国文物保护法》办法.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14093.lean#L1522) · [第 10 条 · 指定主体实际经办的核对](条文补录14082.lean#L418) · [第 11 条 · 指定事件之后的办理记录](条文补录14051.lean#L842) · [第 12 条 · 指定主体实际经办的核对](条文补录14082.lean#L435) · [第 13 条 · 前件合读与禁止行为](条文补录15302.lean#L587) · [第 14 条 · 送交审议或审核与办理记录](条文补录14123.lean#L115) · [第 15 条 · 机构身份与应办事项记录](条文补录14093.lean#L1540) · [第 16 条 · 适用语境与选择办理](条文补录14130.lean#L1405) · [第 17 条 · 机构身份与应办事项记录](条文补录14093.lean#L1558) · [第 18 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L128) · [第 19 条 · 适用语境与禁止行为](条文补录14130.lean#L1422) · [第 20 条 · 适用语境与禁止行为](条文补录14130.lean#L1439) · [第 21 条 · 主语或事项与履行记录](条文补录14044.lean#L642) · [第 22 条 · 同句分段核对禁止与禁止](条文补录14101.lean#L1614) · [第 23 条 · 指定主体实际经办的核对](条文补录14082.lean#L452) · [第 24 条 · 并列主体的禁止行为](条文补录14112.lean#L191) · [第 25 条 · 指定主体实际经办的核对](条文补录14082.lean#L469) · [第 26 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1632) · [第 27 条 · 同句分段核对义务与义务](条文补录14101.lean#L1650) · [第 28 条 · 备案报送与收件事实](条文补录14123.lean#L132) · [第 29 条 · 正向行为及其限定核对](条文补录14819.lean#L44) · [第 30 条 · 完整前件与禁止分支](条文补录14030.lean#L1626) · [31](新疆维吾尔自治区实施《中华人民共和国文物保护法》办法.lean#L28) · [第 32 条 · 完整前件与应办分支](条文补录14030.lean#L1643) · [第 33 条 · 适用语境与禁止行为](条文补录14130.lean#L1456) · [第 34 条 · 责令事项核对](条文补录14121.lean#L12) · [第 35 条 · 责令事项及前提核对](条文补录14033.lean#L1685) · [第 36 条 · 完整引文语境下的履行义务](条文补录17801.lean#L533) · [第 37 条 · 列举行为择一核对](条文补录14011.lean#L235) · [第 38 条 · 何时开始施行](条文补录14201.lean#L1022) |
| [新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法](原文/新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1109) · [第 2 条 · 指定主体实际经办的核对](条文补录14082.lean#L486) · [第 3 条 · 所引规范类别与依据范围](条文补录31701.lean#L129) · [第 4 条 · 转引依据与办理记录](条文补录14070.lean#L250) · [第 5 条 · 适用语境与选择办理](条文补录14130.lean#L1473) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L742) · [第 7 条 · 机构身份与禁止事项记录](条文补录14093.lean#L1576) · [8](新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 9 条 · 机构身份与可选事项记录](条文补录14093.lean#L1594) · [第 10 条 · 主语或事项与履行记录](条文补录14044.lean#L660) · [第 11 条 · 主语或事项与履行记录](条文补录14044.lean#L678) · [第 12 条 · 列举事项的分项归属](条文补录14047.lean#L1389) · [第 13 条 · 机构身份与应办事项记录](条文补录14093.lean#L1612) · [第 14 条 · 机构身份与可选事项记录](条文补录14093.lean#L1630) · [15](新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法.lean#L28) · [第 16 条 · 限定方式与履行义务](条文补录14130.lean#L1490) · [第 17 条 · 机构身份与禁止事项记录](条文补录14093.lean#L1648) · [第 18 条 · 适用语境与履行义务](条文补录14130.lean#L1507) · [第 19 条 · 职责清单中适用项目的记录](条文补录14047.lean#L1406) · [第 20 条 · 机构身份与应办事项记录](条文补录14093.lean#L1666) · [第 21 条 · 机构身份与应办事项记录](条文补录14093.lean#L1684) · [第 22 条 · 机构身份与应办事项记录](条文补录14093.lean#L1702) · [第 23 条 · 机构身份与应办事项记录](条文补录14093.lean#L1720) · [第 24 条 · 同句分段核对义务与义务](条文补录14101.lean#L1668) · [第 25 条 · 完整前件与排除分支](条文补录14030.lean#L1660) · [第 26 条 · 责令事项及前提核对](条文补录14033.lean#L1703) · [第 27 条 · 处理依据转引核对](条文补录14033.lean#L1721) · [第 28 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 29 条 · 何时开始施行](条文补录14201.lean#L1036) |
| [新疆维吾尔自治区实施《中华人民共和国档案法》办法](原文/新疆维吾尔自治区实施《中华人民共和国档案法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1127) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L461) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1048) · [4](新疆维吾尔自治区实施《中华人民共和国档案法》办法.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14093.lean#L1738) · [第 6 条 · 机构身份与应办事项记录](条文补录14093.lean#L1756) · [第 7 条 · 两项措施逐项核对](条文补录14106.lean#L1057) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1065) · [第 9 条 · 两项措施逐项核对](条文补录14106.lean#L1076) · [第 10 条 · 表彰、奖励适用对象核对](条文补录14026.lean#L42) · [第 11 条 · 指定主体实际经办的核对](条文补录14082.lean#L503) · [第 12 条 · 机构身份与应办事项记录](条文补录14093.lean#L1774) · [第 13 条 · 机构身份与应办事项记录](条文补录14093.lean#L1792) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 15 条 · 转引依据与办理记录](条文补录14070.lean#L266) · [第 16 条 · 实际情况和需要核对](条文补录14003.lean#L86) · [第 17 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L525) · [第 18 条 · 明列经办方与办理记录](条文补录14002.lean#L177) · [第 19 条 · 指定主体实际经办的核对](条文补录14082.lean#L520) · [第 20 条 · 明示并列义务同案核对](条文补录14066.lean#L59) · [21](新疆维吾尔自治区实施《中华人民共和国档案法》办法.lean#L25) · [第 22 条 · 转引依据与办理记录](条文补录14070.lean#L282) · [第 23 条 · 工作措施与目标分列核对](条文补录14106.lean#L1095) · [第 24 条 · 机构身份与可选事项记录](条文补录14094.lean#L10) · [第 25 条 · 机构身份与应办事项记录](条文补录14094.lean#L28) · [第 26 条 · 完整前件与应办分支](条文补录14030.lean#L1677) · [第 27 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L62) · [第 28 条 · 适用语境与履行义务](条文补录14130.lean#L1524) · [第 29 条 · 机构身份与应办事项记录](条文补录14094.lean#L46) · [第 30 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1082) · [第 31 条 · 义务限定核对·依据或标准](条文补录14114.lean#L75) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L623) · [第 33 条 · 适用语境与禁止行为](条文补录14130.lean#L1541) · [第 34 条 · 机构身份与应办事项记录](条文补录14094.lean#L64) · [第 35 条 · 所引规范类别与依据范围](条文补录31701.lean#L144) · [第 36 条 · 机构身份与应办事项记录](条文补录14094.lean#L82) · [第 37 条 · 列举前两项分别核对](条文补录14056.lean#L164) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L641) · [第 39 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 40 条 · 对应履行行为与禁止行为](条文补录14080.lean#L33) · [第 41 条 · 义务限定核对·时机与频次](条文补录14114.lean#L96) · [第 42 条 · 机构身份与可选事项记录](条文补录14094.lean#L100) · [第 43 条 · 处分对象与直接责任核对](条文补录14038.lean#L187) · [第 44 条 · 处分对象及认定核对](条文补录14033.lean#L1739) · [第 45 条 · 转引依据与办理记录](条文补录14070.lean#L298) · [第 46 条 · 何时开始施行](条文补录14201.lean#L1050) |
| [新疆维吾尔自治区实施《中华人民共和国水土保持法》办法](原文/新疆维吾尔自治区实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 适用语境与履行义务](条文补录14130.lean#L1558) · [第 3 条 · 并列工作原则逐项记录](条文补录14110.lean#L165) · [第 4 条 · 义务和义务分句分别核对](条文补录14141.lean#L412) · [第 5 条 · 机构身份与职责记录](条文补录14094.lean#L118) · [第 6 条 · 机构身份与应办事项记录](条文补录14094.lean#L136) · [第 7 条 · 明列经办方与办理记录](条文补录14002.lean#L192) · [第 8 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1099) · [第 9 条 · 经准许或通过后的事项时序](条文补录14119.lean#L84) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 11 条 · 按项核对办理要求](条文补录14061.lean#L386) · [第 12 条 · 转引依据与办理记录](条文补录14070.lean#L314) · [第 13 条 · 适用语境与履行义务](条文补录14130.lean#L1575) · [第 14 条 · 机构身份与应办事项记录](条文补录14094.lean#L154) · [第 15 条 · 适用语境与履行义务](条文补录14130.lean#L1592) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L470) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L263) · [第 18 条 · 完整前件与禁止分支](条文补录14030.lean#L1694) · [19](新疆维吾尔自治区实施《中华人民共和国水土保持法》办法.lean#L11) · [20](新疆维吾尔自治区实施《中华人民共和国水土保持法》办法.lean#L40) · [第 21 条 · 转引依据与办理记录](条文补录14070.lean#L330) · [第 22 条 · 逐项要求的履行记录](条文补录14047.lean#L1423) · [第 23 条 · 适用语境与履行义务](条文补录14130.lean#L1609) · [第 24 条 · 限定方式与履行义务](条文补录14130.lean#L1626) · [第 25 条 · 机构身份与应办事项记录](条文补录14094.lean#L172) · [第 26 条 · 机构身份与应办事项记录](条文补录14094.lean#L190) · [第 27 条 · 机构身份与应办事项记录](条文补录14094.lean#L208) · [第 28 条 · 并列主体的禁止行为](条文补录14112.lean#L206) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L675) · [第 30 条 · 机构身份与应办事项记录](条文补录14094.lean#L226) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L759) · [第 32 条 · 责令事项及前提核对](条文补录14033.lean#L1757) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 34 条 · 列举行为择一核对](条文补录14011.lean#L249) · [第 35 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L281) · [第 36 条 · 处分对象与直接责任核对](条文补录14038.lean#L203) · [第 37 条 · 处罚条件及认定核对](条文补录14033.lean#L1775) · [第 38 条 · 何时开始施行](条文补录23801.lean#L14) |
| [新疆维吾尔自治区实施《中华人民共和国水法》办法](原文/新疆维吾尔自治区实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7) | 38 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L131) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L476) · [第 3 条 · 完整前件与适用依据分支](条文补录14031.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14094.lean#L244) · [第 5 条 · 同句分段核对可选行为与可选行为](条文补录14101.lean#L1686) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录14040.lean#L27) · [第 7 条 · 机构身份与应办事项记录](条文补录14094.lean#L262) · [第 8 条 · 同句分段核对义务与义务](条文补录14101.lean#L1704) · [第 9 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1722) · [第 10 条 · 适用语境与履行义务](条文补录14130.lean#L1643) · [第 11 条 · 适用语境与禁止行为](条文补录14130.lean#L1660) · [第 12 条 · 机构身份与应办事项记录](条文补录14094.lean#L280) · [第 13 条 · 并列工作原则逐项记录](条文补录14110.lean#L182) · [14](新疆维吾尔自治区实施《中华人民共和国水法》办法.lean#L11) · [第 15 条 · 指定事件之后的办理记录](条文补录14051.lean#L858) · [第 16 条 · 机构身份与应办事项记录](条文补录14094.lean#L298) · [第 17 条 · 适用语境与履行义务](条文补录14130.lean#L1677) · [第 18 条 · 报请批准或通过与结果记录](条文补录14123.lean#L149) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L300) · [第 20 条 · 适用语境与履行义务](条文补录14130.lean#L1694) · [第 21 条 · 机构身份与应办事项记录](条文补录14094.lean#L316) · [第 22 条 · 指定主体实际经办的核对](条文补录14082.lean#L537) · [第 23 条 · 转引依据与办理记录](条文补录14070.lean#L346) · [第 24 条 · 适用语境与履行义务](条文补录14131.lean#L11) · [第 25 条 · 主语或事项与履行记录](条文补录14044.lean#L696) · [第 26 条 · 完整前件与应办分支](条文补录14031.lean#L28) · [第 27 条 · 机构身份与应办事项记录](条文补录14094.lean#L334) · [第 28 条 · 机构身份与应办事项记录](条文补录14094.lean#L352) · [第 29 条 · 适用语境与履行义务](条文补录14131.lean#L28) · [第 30 条 · 指定事件之后的办理记录](条文补录14051.lean#L874) · [31](新疆维吾尔自治区实施《中华人民共和国水法》办法.lean#L28) · [第 32 条 · 指定主体实际经办的核对](条文补录14082.lean#L554) · [第 33 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1740) · [第 34 条 · 列举情形择一核对](条文补录14011.lean#L263) · [第 35 条 · 机关承办候选逐项核对](条文补录14088.lean#L74) · [第 36 条 · 责令事项及前提核对](条文补录14033.lean#L1793) · [第 37 条 · 处罚条件及认定核对](条文补录14034.lean#L11) · [第 38 条 · 何时开始施行](条文补录14201.lean#L1064) |
| [新疆维吾尔自治区实施《中华人民共和国测绘法》办法](原文/新疆维吾尔自治区实施《中华人民共和国测绘法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1145) · [第 2 条 · 适用语境与履行义务](条文补录14131.lean#L45) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L62) · [第 4 条 · 机构身份与职责记录](条文补录14094.lean#L370) · [第 5 条 · 单独分句中的禁止行为](条文补录16401.lean#L281) · [第 6 条 · 适用语境与履行义务](条文补录14131.lean#L79) · [第 7 条 · 机构身份与应办事项记录](条文补录14094.lean#L388) · [8](新疆维吾尔自治区实施《中华人民共和国测绘法》办法.lean#L11) · [第 9 条 · 制度运行与推行核对](条文补录14072.lean#L191) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 11 条 · 限定方式与履行义务](条文补录14131.lean#L96) · [第 12 条 · 主语或事项与履行记录](条文补录14044.lean#L714) · [第 13 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 14 条 · 转引依据与办理记录](条文补录14070.lean#L362) · [第 15 条 · 完整前件与应办分支](条文补录14031.lean#L45) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L487) · [第 17 条 · 转引依据与办理记录](条文补录14070.lean#L378) · [第 18 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1116) · [第 19 条 · 完整前件与应办分支](条文补录14031.lean#L62) · [第 20 条 · 指定主体实际经办的核对](条文补录14082.lean#L571) · [第 21 条 · 适用语境与禁止行为](条文补录14131.lean#L113) · [第 22 条 · 同句分段核对义务与禁止](条文补录14101.lean#L1758) · [第 23 条 · 指定主体实际经办的核对](条文补录14082.lean#L588) · [第 24 条 · 机构身份与应办事项记录](条文补录14094.lean#L406) · [第 25 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1133) · [第 26 条 · 机构身份与应办事项记录](条文补录14094.lean#L424) · [27](新疆维吾尔自治区实施《中华人民共和国测绘法》办法.lean#L30) · [第 28 条 · 前件合读与禁止行为](条文补录15302.lean#L641) · [第 29 条 · 建立与健全事项](条文补录14077.lean#L38) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L692) · [第 31 条 · 机构身份与应办事项记录](条文补录14094.lean#L442) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 33 条 · 指定事件之后的办理记录](条文补录14051.lean#L890) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L677) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L695) · [第 36 条 · 加强工作力度核对](条文补录14104.lean#L78) · [第 37 条 · 机构身份与应办事项记录](条文补录14094.lean#L460) · [第 38 条 · 机构身份与应办事项记录](条文补录14094.lean#L478) · [第 39 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L382) · [第 40 条 · 两项措施逐项核对](条文补录14106.lean#L1114) · [第 41 条 · 履职行为处分核对](条文补录14001.lean#L12) · [第 42 条 · 处理依据转引核对](条文补录14034.lean#L29) · [第 43 条 · 刑事责任分支](条文补录14124.lean#L312) · [第 44 条 · 刑事责任分支](条文补录14124.lean#L325) · [第 45 条 · 处罚条件及认定核对](条文补录14034.lean#L47) · [第 46 条 · 何时开始施行](条文补录14201.lean#L1078) |
| [新疆维吾尔自治区实施《中华人民共和国渔业法》办法](原文/新疆维吾尔自治区实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e) | 26 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L148) · [第 2 条 · 前件合读与履行义务](条文补录15302.lean#L713) · [第 3 条 · 机构身份与应办事项记录](条文补录14094.lean#L496) · [第 4 条 · 工作措施与目标分列核对](条文补录14106.lean#L1133) · [第 5 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L102) · [第 6 条 · 向字限定与同案行为核对](条文补录14021.lean#L71) · [7](新疆维吾尔自治区实施《中华人民共和国渔业法》办法.lean#L11) · [第 8 条 · 机构身份与应办事项记录](条文补录14094.lean#L514) · [第 9 条 · 县级以上职责](条文补录14117.lean#L14) · [第 10 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L413) · [第 11 条 · 单独分句中的禁止行为](条文补录16401.lean#L299) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L731) · [13](新疆维吾尔自治区实施《中华人民共和国渔业法》办法.lean#L25) · [第 14 条 · 并列主体的行为义务](条文补录14112.lean#L221) · [第 15 条 · 另有规定援引核对](条文补录14054.lean#L41) · [第 16 条 · 指定主体实际经办的核对](条文补录14082.lean#L605) · [第 17 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 18 条 · 适用语境与履行义务](条文补录14131.lean#L130) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L317) · [第 20 条 · 同句分段核对禁止与义务](条文补录14101.lean#L1776) · [第 21 条 · 机构身份与应办事项记录](条文补录14094.lean#L532) · [第 22 条 · 损害赔偿的分支记录](条文补录19101.lean#L10) · [第 23 条 · 同版引条前件](条文补录14024.lean#L30) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L299) · [第 25 条 · 所引规范类别与依据范围](条文补录31701.lean#L159) · [第 26 条 · 何时开始施行](条文补录14201.lean#L1092) |
| [新疆维吾尔自治区实施《中华人民共和国煤炭法》办法](原文/新疆维吾尔自治区实施《中华人民共和国煤炭法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1163) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L491) · [第 3 条 · 原则的逐项及关联记录](条文补录14110.lean#L199) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1150) · [第 5 条 · 主语或事项与履行记录](条文补录14044.lean#L732) · [第 6 条 · 机构身份与职责记录](条文补录14094.lean#L550) · [第 7 条 · 指定主体实际经办的核对](条文补录14082.lean#L622) · [8](新疆维吾尔自治区实施《中华人民共和国煤炭法》办法.lean#L11) · [第 9 条 · 报批后单项程序核对](条文补录14009.lean#L12) · [第 10 条 · 转引依据与办理记录](条文补录14070.lean#L394) · [第 11 条 · 转引依据与办理记录](条文补录14070.lean#L410) · [第 12 条 · 同句分段核对义务与义务](条文补录14101.lean#L1794) · [第 13 条 · 限定方式与履行义务](条文补录14131.lean#L147) · [第 14 条 · 前件合读与禁止行为](条文补录15302.lean#L749) · [第 15 条 · 机构身份与应办事项记录](条文补录14094.lean#L568) · [第 16 条 · 指定主体实际经办的核对](条文补录14082.lean#L639) · [第 17 条 · 指定主体实际经办的核对](条文补录14082.lean#L656) · [第 18 条 · 遵照依据核对](条文补录14018.lean#L38) · [第 19 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L147) · [第 20 条 · 适用语境与禁止行为](条文补录14131.lean#L164) · [第 21 条 · 适用语境与履行义务](条文补录14131.lean#L181) · [第 22 条 · 单独分句中的禁止行为](条文补录16401.lean#L335) · [第 23 条 · 权利行使正反记录核对](条文补录14028.lean#L72) · [第 24 条 · 主语或事项与履行记录](条文补录14044.lean#L750) · [25](新疆维吾尔自治区实施《中华人民共和国煤炭法》办法.lean#L32) · [第 26 条 · 适用语境与履行义务](条文补录14131.lean#L198) · [第 27 条 · 转引依据与办理记录](条文补录14070.lean#L426) · [第 28 条 · 何时开始施行](条文补录14201.lean#L1106) |
| [新疆维吾尔自治区实施《中华人民共和国献血法》若干规定](原文/新疆维吾尔自治区实施《中华人民共和国献血法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25) | 14 | [第 1 条 · 制定目的与本地前提核对](条文补录14045.lean#L1181) · [第 2 条 · 制度运行与推行核对](条文补录14072.lean#L206) · [第 3 条 · 办事时间与组织方式的限定](条文补录36403.lean#L48) · [第 4 条 · 完整引文语境下的选择办理](条文补录17801.lean#L551) · [第 5 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L114) · [6](新疆维吾尔自治区实施《中华人民共和国献血法》若干规定.lean#L11) · [第 7 条 · 临床用血互助金的金额](条文补录41801.lean#L6) · [第 8 条 · 处分对象与直接责任核对](条文补录14808.lean#L11) · [9](新疆维吾尔自治区实施《中华人民共和国献血法》若干规定.lean#L34) · [第 10 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L163) · [第 11 条 · 明示不符合或违反情形的依据核验](条文补录31301.lean#L60) · [第 12 条 · 明示依据与义务适用事项](条文补录25501.lean#L73) · [第 13 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 14 条 · 何时开始施行](条文补录23801.lean#L28) |
| [新疆维吾尔自治区实施《中华人民共和国种子法》办法](原文/新疆维吾尔自治区实施《中华人民共和国种子法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录15001.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L151) · [第 3 条 · 协作与治理中的角色分配](条文补录34501.lean#L77) · [第 4 条 · 结合特定情况办理](条文补录14058.lean#L12) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L767) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L504) · [第 8 条 · 前件合读与履行义务](条文补录15302.lean#L785) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L521) · [第 10 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L129) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L538) · [第 12 条 · 分句条件义务](条文补录14019.lean#L53) · [第 13 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L24) · [第 14 条 · 转引依据与办理记录](条文补录14070.lean#L442) · [第 15 条 · 同一记录办理事项核对](条文补录14802.lean#L11) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L793) · [17](新疆维吾尔自治区实施《中华人民共和国种子法》办法.lean#L11) · [第 18 条 · 指定主体实际经办的核对](条文补录14082.lean#L673) · [第 19 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 20 条 · 完整前件与应办分支](条文补录14031.lean#L79) · [第 21 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L170) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L317) · [第 23 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L156) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L555) · [第 25 条 · 义务中的两项关联记录](条文补录14065.lean#L97) · [第 26 条 · 前件合读与禁止行为](条文补录15302.lean#L803) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [第 28 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L147) · [29](新疆维吾尔自治区实施《中华人民共和国种子法》办法.lean#L32) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L572) · [第 31 条 · 机构身份与应办事项记录](条文补录14094.lean#L586) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L589) · [第 33 条 · 会同机构与办理环节](条文补录14062.lean#L41) · [第 34 条 · 制度建设动作核对](条文补录14072.lean#L221) · [第 35 条 · 前件合读与选择办理](条文补录15302.lean#L839) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L606) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L623) · [第 38 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L444) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L640) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L810) · [第 41 条 · 转引依据与办理记录](条文补录14070.lean#L458) · [第 42 条 · 完整前件与排除分支](条文补录14031.lean#L96) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 44 条 · 刑事责任分支](条文补录14124.lean#L338) · [第 45 条 · 转引依据与办理记录](条文补录14070.lean#L474) · [第 46 条 · 本法规的直接适用与参照](条文补录32603.lean#L8) · [第 47 条 · 何时开始施行](条文补录14201.lean#L1120) |
| [新疆维吾尔自治区实施《中华人民共和国节约能源法》办法](原文/新疆维吾尔自治区实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1199) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L506) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L734) · [第 4 条 · 机构身份与应办事项记录](条文补录14094.lean#L604) · [第 5 条 · 适用语境与履行义务](条文补录14131.lean#L215) · [第 6 条 · 转引依据与办理记录](条文补录14070.lean#L490) · [第 7 条 · 职责分配中的具体承办事项](条文补录21501.lean#L53) · [第 8 条 · 适用语境与履行义务](条文补录14131.lean#L232) · [第 9 条 · 机构身份与应办事项记录](条文补录14094.lean#L622) · [第 10 条 · 同句分段核对义务与权利](条文补录14817.lean#L12) · [第 11 条 · 机构身份与应办事项记录](条文补录14094.lean#L640) · [第 12 条 · 适用语境与履行义务](条文补录14131.lean#L249) · [13](新疆维吾尔自治区实施《中华人民共和国节约能源法》办法.lean#L11) · [第 14 条 · 可选行为记录](条文补录14099.lean#L126) · [第 15 条 · 适用语境与履行义务](条文补录14131.lean#L266) · [第 16 条 · 禁令中的两个并列分支](条文补录14100.lean#L66) · [第 17 条 · 转引依据与办理记录](条文补录14070.lean#L506) · [第 18 条 · 机构身份与应办事项记录](条文补录14094.lean#L658) · [第 19 条 · 单项政策用词核对](条文补录14109.lean#L86) · [第 20 条 · 按项核对列明工作](条文补录14061.lean#L403) · [第 21 条 · 机构身份与应办事项记录](条文补录14094.lean#L676) · [22](新疆维吾尔自治区实施《中华人民共和国节约能源法》办法.lean#L34) · [第 23 条 · 机构身份与应办事项记录](条文补录14094.lean#L694) · [第 24 条 · 机构身份与应办事项记录](条文补录14094.lean#L712) · [第 25 条 · 按项核对列明范围](条文补录14061.lean#L420) · [第 26 条 · 机构身份与应办事项记录](条文补录14094.lean#L730) · [第 27 条 · 机构身份与应办事项记录](条文补录14094.lean#L748) · [第 28 条 · 机构身份与应办事项记录](条文补录14094.lean#L766) · [第 29 条 · 机构身份与应办事项记录](条文补录14094.lean#L784) · [第 30 条 · 机构身份与应办事项记录](条文补录14094.lean#L802) · [第 31 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1167) · [第 32 条 · 适用语境与履行义务](条文补录14131.lean#L283) · [第 33 条 · 机构身份与应办事项记录](条文补录14094.lean#L820) · [第 34 条 · 加强工作](条文补录14008.lean#L38) · [第 35 条 · 机构身份与应办事项记录](条文补录14094.lean#L838) · [第 36 条 · 机构身份与应办事项记录](条文补录14094.lean#L856) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L709) · [第 38 条 · 两项措施逐项核对](条文补录14106.lean#L1152) · [第 39 条 · 工作措施与目标分列核对](条文补录14106.lean#L1171) · [第 40 条 · 机构身份与应办事项记录](条文补录14094.lean#L874) · [第 41 条 · 处理依据转引核对](条文补录14034.lean#L65) · [第 42 条 · 列举行为择一核对](条文补录14011.lean#L277) · [第 43 条 · 转引依据与办理记录](条文补录14070.lean#L522) · [第 44 条 · 何时开始施行](条文补录14201.lean#L1134) |
| [新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法](原文/新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248) | 92 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L165) · [第 2 条 · 并列主体的行为义务](条文补录14112.lean#L236) · [第 3 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 4 条 · 指定主体实际经办的核对](条文补录14082.lean#L690) · [第 5 条 · 适用语境与履行义务](条文补录14131.lean#L300) · [第 6 条 · 适用语境与履行义务](条文补录14131.lean#L317) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 9 条 · 适用语境与履行义务](条文补录14131.lean#L334) · [第 10 条 · 条件或办理时点对应的完整前件与排除分支](条文补录17401.lean#L164) · [第 11 条 · 完整前件与应办分支](条文补录14031.lean#L113) · [第 12 条 · 建立或设立事项](条文补录14077.lean#L51) · [第 13 条 · 适用语境与履行义务](条文补录14131.lean#L351) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L875) · [第 16 条 · 适用语境与履行义务](条文补录14131.lean#L368) · [第 17 条 · 适用语境与履行义务](条文补录14131.lean#L385) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L792) · [第 19 条 · 适用语境与选择办理](条文补录14131.lean#L402) · [第 20 条 · 适用语境与履行义务](条文补录14131.lean#L419) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L893) · [第 22 条 · 适用语境与禁止行为](条文补录14131.lean#L436) · [23](新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法.lean#L11) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L911) · [第 25 条 · 适用语境与禁止行为](条文补录14131.lean#L453) · [第 26 条 · 适用语境与履行义务](条文补录14131.lean#L470) · [第 27 条 · 完整引文语境下的履行义务](条文补录17801.lean#L569) · [第 28 条 · 义务中的两个备选分支](条文补录14100.lean#L84) · [第 29 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1184) · [第 30 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L181) · [第 31 条 · 法律法规转致](条文补录14124.lean#L351) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L929) · [第 33 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L624) · [第 34 条 · 完整引文语境下的履行义务](条文补录17801.lean#L587) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L947) · [第 36 条 · 择一事由和适用性核对](条文补录14085.lean#L72) · [第 37 条 · 逐项要求的履行记录](条文补录14047.lean#L1440) · [第 38 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L726) · [第 39 条 · 逐项要求的履行记录](条文补录14047.lean#L1457) · [第 40 条 · 逐项要求的履行记录](条文补录14047.lean#L1474) · [第 41 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L164) · [第 42 条 · 前件合读与履行义务](条文补录15302.lean#L965) · [第 43 条 · 适用语境与履行义务](条文补录14131.lean#L487) · [第 44 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L743) · [第 45 条 · 依指定依据办理](条文补录14111.lean#L39) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L657) · [第 47 条 · 机构身份与职责记录](条文补录14815.lean#L28) · [第 48 条 · 前件合读与履行义务](条文补录15302.lean#L983) · [第 49 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L605) · [第 50 条 · 前件合读与履行义务](条文补录15302.lean#L1001) · [第 51 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L204) · [第 52 条 · 前件合读与履行义务](条文补录15302.lean#L1019) · [第 53 条 · 前件合读与履行义务](条文补录15302.lean#L1037) · [54](新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法.lean#L28) · [第 55 条 · 分工和事项分别核对](条文补录14041.lean#L70) · [第 56 条 · 明示主体的整句履行义务](条文补录14901.lean#L674) · [第 57 条 · 前件合读与履行义务](条文补录15302.lean#L1055) · [第 58 条 · 明示主体的整句履行义务](条文补录14901.lean#L691) · [第 59 条 · 适用语境与履行义务](条文补录14131.lean#L504) · [第 60 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L219) · [第 61 条 · 地方制度与区域适用事项](条文补录41401.lean#L415) · [第 62 条 · 单独分句中的禁止行为](条文补录16401.lean#L353) · [第 63 条 · 处理依据转引核对](条文补录14034.lean#L83) · [第 64 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L64) · [第 65 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L760) · [第 66 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 67 条 · 内部条款的不符合或违反条件](条文补录32201.lean#L8) · [第 68 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L777) · [第 69 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L794) · [第 70 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 71 条 · 首项核对列明范围](条文补录17501.lean#L453) · [第 72 条 · 首项核对列明范围](条文补录17501.lean#L474) · [第 73 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 74 条 · 按引导语核对前两项的归属](条文补录16301.lean#L827) · [第 75 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 76 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L54) · [第 77 条 · 按引导语核对前两项的归属](条文补录16301.lean#L844) · [第 78 条 · 按引导语核对前两项的归属](条文补录16301.lean#L861) · [第 79 条 · 按引导语核对前两项的归属](条文补录16301.lean#L878) · [第 80 条 · 高速公路摩托车罚款](条文补录41602.lean#L6) · [第 81 条 · 同一地方版本的明示违项条件](条文补录29101.lean#L30) · [第 82 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L75) · [第 83 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L335) · [第 84 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L96) · [第 85 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L117) · [第 86 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L138) · [第 87 条 · 单独分句中的禁止行为](条文补录16401.lean#L371) · [第 88 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L137) · [第 89 条 · 直接禁止行为](条文补录14126.lean#L65) · [第 90 条 · 按引导语核对前两项的归属](条文补录16301.lean#L895) · [第 91 条 · 本办法以上含本数而以下不含](条文补录38402.lean#L6) · [第 92 条 · 何时开始施行](条文补录14201.lean#L1148) |
| [新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法](原文/新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd) | 27 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L165) · [第 3 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L544) · [4](新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法.lean#L11) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 6 条 · 明确转引的办理依据及事项](条文补录21601.lean#L74) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [第 8 条 · 前件合读与履行义务](条文补录15302.lean#L1073) · [第 9 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L120) · [第 10 条 · 前件合读与履行义务](条文补录15302.lean#L1091) · [第 11 条 · 前件合读与禁止行为](条文补录15302.lean#L1109) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L1127) · [第 13 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L475) · [第 14 条 · 前件合读与选择办理](条文补录15302.lean#L1145) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L1163) · [16](新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法.lean#L37) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L1181) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1199) · [第 19 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L77) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L181) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L389) · [第 22 条 · 前件合读与禁止行为](条文补录15302.lean#L1217) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1235) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L1253) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L1271) · [第 26 条 · 转引依据与办理记录](条文补录14411.lean#L58) · [第 27 条 · 何时开始施行](条文补录14407.lean#L129) |
| [新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法](原文/新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb) | 40 | [第 1 条 · 立法目的中相邻的多项目标](条文补录31004.lean#L11) · [第 2 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L10) · [第 3 条 · 明示工作方针与并列要求](条文补录31009.lean#L12) · [第 4 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L33) · [第 5 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L56) · [第 6 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L79) · [第 7 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L102) · [第 8 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L125) · [第 9 条 · 明示程序对象和机关层级范围](条文补录31007.lean#L148) · [10](新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法.lean#L11) · [第 11 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L165) · [第 12 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L188) · [第 13 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L211) · [第 14 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L229) · [第 15 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L247) · [第 16 条 · 明示禁止分句的触发与排除](条文补录31007.lean#L265) · [第 17 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L288) · [第 18 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L311) · [第 19 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L329) · [第 20 条 · 整句前提与履行义务](条文补录31010.lean#L11) · [第 21 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L352) · [第 22 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L375) · [第 23 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L393) · [第 24 条 · 整句前提与履行义务](条文补录31010.lean#L28) · [第 25 条 · 整句前提与履行义务](条文补录31010.lean#L45) · [第 26 条 · 明示鼓励分句的参与记录](条文补录31007.lean#L416) · [第 27 条 · 整句前提与履行义务](条文补录31010.lean#L62) · [第 28 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L439) · [第 29 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L462) · [第 30 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L485) · [第 31 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L508) · [第 32 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L531) · [第 33 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L554) · [34](新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法.lean#L30) · [第 35 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L577) · [第 36 条 · 明示鼓励分句的参与记录](条文补录31007.lean#L600) · [第 37 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L623) · [第 38 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录31003.lean#L10) · [第 39 条 · 所引规范类别与依据范围](条文补录31701.lean#L174) · [第 40 条 · 何时开始施行](条文补录32006.lean#L28) |
| [新疆维吾尔自治区实施《中华人民共和国防洪法》办法](原文/新疆维吾尔自治区实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def) | 40 | [第 1 条 · 立法目的中相邻的多项目标](条文补录31004.lean#L29) · [第 2 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L646) · [第 3 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L669) · [第 4 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L692) · [第 5 条 · 明示程序对象和机关层级范围](条文补录31007.lean#L710) · [第 6 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L727) · [第 7 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L745) · [第 8 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L768) · [第 9 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L791) · [第 10 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L814) · [第 11 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L837) · [第 12 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L860) · [第 13 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L883) · [第 14 条 · 制度实行的事项与前提](条文补录31008.lean#L12) · [第 15 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L906) · [第 16 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L929) · [第 17 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L952) · [第 18 条 · 整句前提与选择办理](条文补录31010.lean#L79) · [第 19 条 · 原列首项的适用要件与按项核对列明范围](条文补录31005.lean#L12) · [第 20 条 · 本级机关与本地层级的匹配](条文补录31007.lean#L975) · [第 21 条 · 明示办理主体与职责范围](条文补录31010.lean#L96) · [第 22 条 · 整句前提与履行义务](条文补录31010.lean#L117) · [第 23 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L993) · [第 24 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1016) · [第 25 条 · 明示选择分句的行使与保留](条文补录31007.lean#L1039) · [第 26 条 · 明示必办分句的履行与缺失](条文补录31007.lean#L1062) · [第 27 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1085) · [第 28 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1108) · [第 29 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1131) · [第 30 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1154) · [31](新疆维吾尔自治区实施《中华人民共和国防洪法》办法.lean#L11) · [第 32 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1177) · [33](新疆维吾尔自治区实施《中华人民共和国防洪法》办法.lean#L33) · [第 34 条 · 原列首项的适用要件与按项核对列明范围](条文补录31005.lean#L33) · [第 35 条 · 指定单位办理及其前提](条文补录31007.lean#L1200) · [第 36 条 · 整句前提与履行义务](条文补录31010.lean#L134) · [第 37 条 · 构成犯罪后依法追究的记录](条文补录31003.lean#L28) · [第 38 条 · 前件和对应事项之事实前提](条文补录31002.lean#L8) · [第 39 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1222) · [第 40 条 · 何时开始施行](条文补录32006.lean#L42) |
| [新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法](原文/新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a) | 50 | [第 1 条 · 立法目的中相邻的多项目标](条文补录31004.lean#L47) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录31001.lean#L11) · [第 3 条 · 明示工作方针与协调关系](条文补录31009.lean#L29) · [4](新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法.lean#L11) · [第 5 条 · 按并列称谓核对人员和机关范围](条文补录31007.lean#L1245) · [第 6 条 · 本级机关与本地层级的匹配](条文补录31007.lean#L1266) · [第 7 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1284) · [第 8 条 · 同一对象的两项工作措施分别核实](条文补录31008.lean#L31) · [第 9 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1307) · [第 10 条 · 整句前提与履行义务](条文补录31010.lean#L151) · [11](新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法.lean#L34) · [第 12 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1330) · [第 13 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1353) · [第 14 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1376) · [第 15 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1399) · [第 16 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1422) · [第 17 条 · 明示禁止分句的触发与排除](条文补录31007.lean#L1445) · [第 18 条 · 明示禁止分句的触发与排除](条文补录31007.lean#L1468) · [第 19 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L1491) · [第 20 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L1509) · [第 21 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1527) · [第 22 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1550) · [第 23 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1573) · [第 24 条 · 明示办理机关与程序步骤](条文补录31006.lean#L8) · [第 25 条 · 城市地震小区划要求](条文补录41603.lean#L6) · [第 26 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1596) · [第 27 条 · 整句前提与履行义务](条文补录31010.lean#L168) · [第 28 条 · 明示程序对象和机关层级范围](条文补录31007.lean#L1619) · [第 29 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L1636) · [第 30 条 · 报请办理环节与受文机关](条文补录31006.lean#L26) · [第 31 条 · 同一事项的主体范围与履行义务](条文补录31010.lean#L185) · [第 32 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L1654) · [第 33 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L1672) · [第 34 条 · 明示义务主体与共同条件](条文补录31010.lean#L202) · [第 35 条 · 整句前提与履行义务](条文补录31010.lean#L223) · [第 36 条 · 列举首项与共同条件之按项核对可选方式](条文补录31005.lean#L54) · [第 37 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1690) · [第 38 条 · 县级以上地方机关的种类和层级](条文补录31007.lean#L1713) · [第 39 条 · 明示程序对象和机关层级范围](条文补录31007.lean#L1731) · [第 40 条 · 整句前提与履行义务](条文补录31010.lean#L240) · [第 41 条 · 整句前提与履行义务](条文补录31010.lean#L257) · [第 42 条 · 整句前提与履行义务](条文补录31010.lean#L274) · [第 43 条 · 明示应办分句的履行与缺失](条文补录31007.lean#L1748) · [第 44 条 · 原列首项的适用要件与按项核对列明范围](条文补录31005.lean#L75) · [第 45 条 · 明示义务主体与共同条件](条文补录31010.lean#L291) · [第 46 条 · 整句前提与履行义务](条文补录31010.lean#L312) · [第 47 条 · 构成犯罪后依法追究的记录](条文补录31003.lean#L46) · [第 48 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录31003.lean#L64) · [第 49 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录31003.lean#L82) · [第 50 条 · 何时开始施行](条文补录32006.lean#L56) |
| [新疆维吾尔自治区实施宪法宣誓制度办法](原文/新疆维吾尔自治区实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41) | 9 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1217) · [2](新疆维吾尔自治区实施宪法宣誓制度办法.lean#L11) · [第 3 条 · 地方宣誓条款的承诺次序](条文补录32503.lean#L8) · [第 4 条 · 指定主体实际经办的核对](条文补录14082.lean#L707) · [第 5 条 · 适用语境与选择办理](条文补录14131.lean#L521) · [第 6 条 · 适用语境与履行义务](条文补录14131.lean#L538) · [第 7 条 · 转引依据与办理记录](条文补录14070.lean#L538) · [8](新疆维吾尔自治区实施宪法宣誓制度办法.lean#L48) · [第 9 条 · 何时开始施行](条文补录14201.lean#L1162) |
| [新疆维吾尔自治区家庭教育促进条例](原文/新疆维吾尔自治区家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L521) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L411) · [第 4 条 · 协作与治理中的角色分配](条文补录34501.lean#L94) · [5](新疆维吾尔自治区家庭教育促进条例.lean#L11) · [第 6 条 · 机构身份与职责记录](条文补录14094.lean#L892) · [第 7 条 · 逐项履行和适用性核对](条文补录14085.lean#L90) · [第 8 条 · 前件合读与履行义务](条文补录15302.lean#L1289) · [第 9 条 · 义务限定核对·共同参与](条文补录14114.lean#L117) · [10](新疆维吾尔自治区家庭教育促进条例.lean#L27) · [第 11 条 · 适用语境与履行义务](条文补录14131.lean#L555) · [第 12 条 · 工作措施与目标分列核对](条文补录14106.lean#L1190) · [第 13 条 · 职责清单中适用项目的记录](条文补录14047.lean#L1491) · [第 14 条 · 机构身份与应办事项记录](条文补录14094.lean#L910) · [第 15 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1201) · [第 16 条 · 工作措施与目标分列核对](条文补录14106.lean#L1209) · [第 17 条 · 两项措施逐项核对](条文补录14106.lean#L1228) · [第 18 条 · 两项措施逐项核对](条文补录14106.lean#L1247) · [第 19 条 · 可选行为记录](条文补录14099.lean#L145) · [第 20 条 · 适用语境与禁止行为](条文补录14131.lean#L572) · [第 21 条 · 协同职责核对](条文补录14104.lean#L91) · [第 22 条 · 结合情形核对](条文补录14018.lean#L51) · [第 23 条 · 同一办理主体的机构身份与应办事项记录](条文补录17601.lean#L28) · [第 24 条 · 机构身份与应办事项记录](条文补录14094.lean#L928) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L708) · [第 26 条 · 适用语境与履行义务](条文补录14131.lean#L589) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L1307) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L725) · [第 29 条 · 应为事项正反记录核对](条文补录14805.lean#L12) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L353) · [第 31 条 · 转引依据与办理记录](条文补录14070.lean#L554) · [第 32 条 · 何时开始施行](条文补录14201.lean#L1176) |
| [新疆维吾尔自治区平原天然林保护条例](原文/新疆维吾尔自治区平原天然林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32) | 36 | [第 1 条 · 所引规范类别与依据范围](条文补录32716.lean#L9) · [第 2 条 · 本法规的违反与遵守](条文补录32717.lean#L8) · [第 3 条 · 地方文件明列术语与完整释义](条文补录32709.lean#L12) · [第 4 条 · 按共同前提逐项核对前两项归属](条文补录32707.lean#L11) · [第 5 条 · 条文主体的义务与禁止类型](条文补录32725.lean#L28) · [第 6 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L9) · [7](新疆维吾尔自治区平原天然林保护条例.lean#L11) · [第 8 条 · 条文主体的义务与禁止类型](条文补录32725.lean#L48) · [第 9 条 · 明示鼓励分句的参与记录](条文补录32726.lean#L9) · [第 10 条 · 指定领域的行政办理机关与行为](条文补录32703.lean#L9) · [11](新疆维吾尔自治区平原天然林保护条例.lean#L27) · [第 12 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L24) · [第 13 条 · 特定人享有权益或待遇的条件](条文补录32735.lean#L26) · [第 14 条 · 明示禁止分句的触发与排除](条文补录32727.lean#L9) · [第 15 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L78) · [第 16 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L39) · [第 17 条 · 禁止性分句的行为核对](条文补录32728.lean#L9) · [第 18 条 · 明示的遵守事项与依据](条文补录32718.lean#L9) · [第 19 条 · 明示义务主体与共同条件](条文补录32737.lean#L9) · [第 20 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L101) · [第 21 条 · 条文主体的义务与禁止类型](条文补录32725.lean#L68) · [第 22 条 · 同一事项的主体范围与禁止行为](条文补录32738.lean#L11) · [第 23 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L54) · [第 24 条 · 本地与国家依据的并列检查](条文补录32712.lean#L23) · [第 25 条 · 所引规范类别与依据范围](条文补录32716.lean#L24) · [第 26 条 · 指定领域的行政办理机关与行为](条文补录32703.lean#L25) · [第 27 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L69) · [第 28 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L84) · [第 29 条 · 地方分句所列主体与事项类别](条文补录32729.lean#L8) · [第 30 条 · 内部条款的不符合或违反条件](条文补录32719.lean#L8) · [第 31 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L99) · [第 32 条 · 内部条款的不符合或违反条件](条文补录32719.lean#L23) · [第 33 条 · 明示责任条件和处理类别](条文补录32715.lean#L24) · [第 34 条 · 明示责任条件和处理类别](条文补录32715.lean#L40) · [第 35 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L114) · [第 36 条 · 何时开始施行](条文补录32705.lean#L28) |
| [新疆维吾尔自治区平安建设条例](原文/新疆维吾尔自治区平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1235) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L753) · [第 3 条 · 地域边界与适用事项比对](条文补录14127.lean#L536) · [第 4 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L192) · [第 5 条 · 并列工作原则逐项记录](条文补录14110.lean#L216) · [第 6 条 · 地方工作方针中的主次和定位](条文补录34502.lean#L26) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L1325) · [第 8 条 · 机构身份与应办事项记录](条文补录14094.lean#L946) · [第 9 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 10 条 · 机构身份与应办事项记录](条文补录14094.lean#L964) · [第 11 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L811) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L1343) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L1361) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L1379) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L130) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 17 条 · 明示义务主体与共同条件](条文补录27201.lean#L156) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L1397) · [第 20 条 · 制度建设动作核对](条文补录14072.lean#L236) · [第 21 条 · 机构身份与应办事项记录](条文补录14094.lean#L982) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L742) · [第 23 条 · 直接禁止行为](条文补录14126.lean#L78) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L1415) · [第 25 条 · 明示主体的整句履行义务](条文补录15005.lean#L28) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L1433) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L759) · [第 28 条 · 主语或事项与履行记录](条文补录14809.lean#L30) · [第 29 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L198) · [第 30 条 · 适用语境与履行义务](条文补录14131.lean#L606) · [第 31 条 · 机构身份与应办事项记录](条文补录14094.lean#L1000) · [第 32 条 · 完整引文语境下的履行义务](条文补录17801.lean#L623) · [第 33 条 · 主语或事项与履行记录](条文补录14044.lean#L768) · [第 34 条 · 适用语境与履行义务](条文补录14131.lean#L623) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L1451) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L776) · [第 37 条 · 适用语境与履行义务](条文补录14131.lean#L640) · [第 38 条 · 机构身份与应办事项记录](条文补录14094.lean#L1018) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L793) · [第 40 条 · 政策表述与事项](条文补录14108.lean#L69) · [第 41 条 · 机构身份与应办事项记录](条文补录14094.lean#L1036) · [第 42 条 · 依规办理核对](条文补录14032.lean#L12) · [第 43 条 · 指定主体实际经办的核对](条文补录14082.lean#L724) · [44](新疆维吾尔自治区平安建设条例.lean#L11) · [第 45 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L135) · [第 46 条 · 转引依据与办理记录](条文补录14070.lean#L570) · [第 47 条 · 地方制度与区域适用事项](条文补录41401.lean#L432) · [第 48 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L772) · [第 49 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L12) · [第 50 条 · 适用语境与选择办理](条文补录14131.lean#L657) · [第 51 条 · 指定主体实际经办的核对](条文补录14082.lean#L741) · [第 52 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L164) · [第 53 条 · 指定主体实际经办的核对](条文补录14082.lean#L758) · [第 54 条 · 适用语境与禁止行为](条文补录14131.lean#L674) · [55](新疆维吾尔自治区平安建设条例.lean#L26) · [第 56 条 · 刑事责任分支](条文补录14124.lean#L364) · [第 57 条 · 完整前件与适用依据分支](条文补录14031.lean#L130) · [第 58 条 · 何时开始施行](条文补录18101.lean#L76) |
| [新疆维吾尔自治区建筑市场管理条例](原文/新疆维吾尔自治区建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1253) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L354) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L691) · [第 4 条 · 适用语境与履行义务](条文补录14131.lean#L708) · [第 5 条 · 机构身份与应办事项记录](条文补录14094.lean#L1054) · [第 6 条 · 指定主体实际经办的核对](条文补录14082.lean#L775) · [第 7 条 · 并列主体的禁止行为](条文补录14112.lean#L251) · [8](新疆维吾尔自治区建筑市场管理条例.lean#L11) · [第 9 条 · 逐项要求的履行记录](条文补录14047.lean#L1508) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L912) · [第 11 条 · 转引依据与办理记录](条文补录14070.lean#L586) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L430) · [第 13 条 · 按项核对办理要求](条文补录14061.lean#L437) · [第 14 条 · 指定主体实际经办的核对](条文补录14082.lean#L792) · [第 15 条 · 触发事实下的义务记录](条文补录14050.lean#L217) · [第 16 条 · 列举禁令的行为命中](条文补录14047.lean#L1525) · [第 17 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1218) · [第 18 条 · 适用语境与选择办理](条文补录14131.lean#L725) · [第 19 条 · 按项核对可选方式](条文补录14061.lean#L454) · [第 20 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 21 条 · 列举禁令的行为命中](条文补录14047.lean#L1542) · [第 22 条 · 指定主体实际经办的核对](条文补录14082.lean#L809) · [第 23 条 · 适用语境与履行义务](条文补录14131.lean#L742) · [第 24 条 · 转引依据与办理记录](条文补录14070.lean#L602) · [第 25 条 · 并列分句核对义务与义务](条文补录16501.lean#L48) · [第 26 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 27 条 · 同句分段核对义务与义务](条文补录14102.lean#L30) · [28](新疆维吾尔自治区建筑市场管理条例.lean#L28) · [第 29 条 · 适用语境与履行义务](条文补录14131.lean#L759) · [第 30 条 · 参照事件与行动次序核对](条文补录14086.lean#L116) · [第 31 条 · 机构身份与应办事项记录](条文补录14094.lean#L1072) · [第 32 条 · 机构身份与应办事项记录](条文补录14094.lean#L1090) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L402) · [第 34 条 · 适用语境与履行义务](条文补录14131.lean#L776) · [第 35 条 · 转引依据与办理记录](条文补录14070.lean#L618) · [第 36 条 · 前件合读与履行义务](条文补录15302.lean#L1469) · [第 37 条 · 适用语境与履行义务](条文补录14131.lean#L793) · [第 38 条 · 办理程度核对](条文补录14116.lean#L26) · [第 39 条 · 适用语境与履行义务](条文补录14131.lean#L810) · [第 40 条 · 机构身份与应办事项记录](条文补录14094.lean#L1108) · [第 41 条 · 追责前提及认定核对](条文补录14034.lean#L101) · [第 42 条 · 列举行为择一核对](条文补录14011.lean#L291) · [第 43 条 · 排除适用与事项核对](条文补录14013.lean#L123) · [第 44 条 · 何时开始施行](条文补录14201.lean#L1190) |
| [新疆维吾尔自治区志愿服务条例](原文/新疆维吾尔自治区志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d) | 37 | [第 1 条 · 地方分句所引依据的类别与衔接方式](条文补录32720.lean#L8) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录32701.lean#L11) · [第 3 条 · 本地术语明示范围的正向核对](条文补录32710.lean#L12) · [第 4 条 · 明示办理主体与职责范围](条文补录32739.lean#L9) · [第 5 条 · 明示选择分句的行使与保留](条文补录32730.lean#L9) · [第 6 条 · 原列首项的适用要件与按项核对列明范围](条文补录32708.lean#L12) · [第 7 条 · 明示选择分句的行使与保留](条文补录32730.lean#L32) · [第 8 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L124) · [第 9 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L147) · [10](新疆维吾尔自治区志愿服务条例.lean#L11) · [第 11 条 · 分句明示机构与承办事项](条文补录32731.lean#L10) · [第 12 条 · 志愿者申请及组织批准](条文补录32801.lean#L7) · [13](新疆维吾尔自治区志愿服务条例.lean#L35) · [第 14 条 · 原列首项的适用要件与按项核对列明范围](条文补录32708.lean#L33) · [第 15 条 · 明示禁止分句的触发与排除](条文补录32727.lean#L32) · [第 16 条 · 明示鼓励分句的参与记录](条文补录32726.lean#L32) · [第 17 条 · 志愿服务的明列公益类别](条文补录32802.lean#L7) · [第 18 条 · 明示禁止分句的触发与排除](条文补录32727.lean#L55) · [第 19 条 · 志愿服务双方的关系及原则](条文补录32803.lean#L7) · [第 20 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L170) · [第 21 条 · 地方治理明确措施的记录](条文补录32732.lean#L31) · [第 22 条 · 志愿服务的经费来源](条文补录32804.lean#L7) · [第 23 条 · 监督主体与受监督对象](条文补录32740.lean#L8) · [第 24 条 · 明示鼓励分句的参与记录](条文补录32726.lean#L55) · [第 25 条 · 明示禁止分句的触发与排除](条文补录32727.lean#L78) · [第 26 条 · 县级以上地方机关的种类和层级](条文补录32722.lean#L27) · [第 27 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L193) · [第 28 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L216) · [第 29 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L239) · [第 30 条 · 按并列称谓核对人员和机关范围](条文补录32723.lean#L29) · [第 31 条 · 明示鼓励分句的参与记录](条文补录32726.lean#L78) · [第 32 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L262) · [第 33 条 · 责任承担和处理环节的核对](条文补录32714.lean#L23) · [第 34 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L285) · [第 35 条 · 责任承担和处理环节的核对](条文补录32714.lean#L39) · [第 36 条 · 明示责任条件和处理类别](条文补录32715.lean#L56) · [第 37 条 · 何时开始施行](条文补录32705.lean#L42) |
| [新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定](原文/新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6ce997516185) | 5 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L182) · [2](新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定.lean#L11) · [3](新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定.lean#L25) · [第 4 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L179) · [第 5 条 · 何时开始施行](条文补录14201.lean#L1204) |
| [新疆维吾尔自治区数据条例](原文/新疆维吾尔自治区数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227) | 64 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1271) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L551) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1235) · [第 4 条 · 机构身份与应办事项记录](条文补录14094.lean#L1126) · [第 5 条 · 指定主体实际经办的核对](条文补录14082.lean#L826) · [第 6 条 · 工作措施与目标分列核对](条文补录14106.lean#L1266) · [第 7 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1252) · [第 8 条 · 机构身份与应办事项记录](条文补录14094.lean#L1144) · [第 9 条 · 适用语境与履行义务](条文补录14131.lean#L827) · [第 10 条 · 机构身份与应办事项记录](条文补录14094.lean#L1162) · [11](新疆维吾尔自治区数据条例.lean#L11) · [第 12 条 · 完整引文语境下的履行义务](条文补录17801.lean#L659) · [第 13 条 · 机构身份与应办事项记录](条文补录14094.lean#L1180) · [第 14 条 · 机构身份与应办事项记录](条文补录14094.lean#L1198) · [第 15 条 · 适用语境与履行义务](条文补录14131.lean#L844) · [第 16 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1269) · [第 17 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1286) · [第 18 条 · 适用语境与履行义务](条文补录14131.lean#L861) · [第 19 条 · 适用语境与履行义务](条文补录14131.lean#L878) · [第 20 条 · 受保护事项及适用前提](条文补录23201.lean#L50) · [第 21 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1303) · [22](新疆维吾尔自治区数据条例.lean#L31) · [第 23 条 · 机构身份与应办事项记录](条文补录14094.lean#L1216) · [第 24 条 · 指定主体实际经办的核对](条文补录14082.lean#L843) · [第 25 条 · 适用语境与履行义务](条文补录14131.lean#L895) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L828) · [第 27 条 · 机构身份与应办事项记录](条文补录14094.lean#L1234) · [第 28 条 · 两项措施逐项核对](条文补录14106.lean#L1285) · [第 29 条 · 适用语境与履行义务](条文补录14131.lean#L912) · [第 30 条 · 完整前件与应办分支](条文补录14031.lean#L147) · [第 31 条 · 适用语境与履行义务](条文补录14131.lean#L929) · [第 32 条 · 机构身份与应办事项记录](条文补录14094.lean#L1252) · [第 33 条 · 同句分段核对义务与义务](条文补录14102.lean#L48) · [第 34 条 · 完整前件与应办分支](条文补录14031.lean#L164) · [第 35 条 · 义务中的两项关联记录](条文补录14065.lean#L114) · [第 36 条 · 完整前件与应办分支](条文补录14031.lean#L181) · [第 37 条 · 工作措施与目标分列核对](条文补录14818.lean#L12) · [第 38 条 · 两项措施逐项核对](条文补录14106.lean#L1304) · [第 39 条 · 同句分段核对义务与禁止](条文补录14102.lean#L66) · [第 40 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L791) · [第 41 条 · 指定主体共同办理的核对](条文补录14082.lean#L860) · [第 42 条 · 适用语境与履行义务](条文补录14131.lean#L946) · [第 43 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1320) · [第 44 条 · 同句分段核对可选行为与可选行为](条文补录14102.lean#L84) · [第 45 条 · 工作措施与目标分列核对](条文补录14106.lean#L1323) · [第 46 条 · 机构身份与应办事项记录](条文补录14094.lean#L1270) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L1487) · [第 48 条 · 机构身份与应办事项记录](条文补录14094.lean#L1288) · [第 49 条 · 两项措施逐项核对](条文补录14106.lean#L1342) · [第 50 条 · 机构身份与应办事项记录](条文补录14094.lean#L1306) · [第 51 条 · 机构身份与应办事项记录](条文补录14094.lean#L1324) · [第 52 条 · 明示主体的整句履行义务](条文补录14901.lean#L810) · [第 53 条 · 机构身份与应办事项记录](条文补录14094.lean#L1342) · [第 54 条 · 加强工作力度核对](条文补录14104.lean#L104) · [第 55 条 · 机构身份与应办事项记录](条文补录14094.lean#L1360) · [第 56 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1337) · [第 57 条 · 按引导语核对前两项义务](条文补录16301.lean#L929) · [第 58 条 · 触发事实下的义务记录](条文补录14050.lean#L234) · [第 59 条 · 明示办理依据和办理记录](条文补录14017.lean#L182) · [第 60 条 · 适用语境与履行义务](条文补录14131.lean#L963) · [第 61 条 · 列举行为择一核对](条文补录14011.lean#L305) · [第 62 条 · 转引依据与办理记录](条文补录14070.lean#L634) · [第 63 条 · 分项释义同一对象核对](条文补录14139.lean#L71) · [第 64 条 · 何时开始施行](条文补录14201.lean#L1221) |
| [新疆维吾尔自治区旅游促进条例](原文/新疆维吾尔自治区旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10) | 64 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1289) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L566) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L980) · [第 4 条 · 主语或事项与履行记录](条文补录14044.lean#L786) · [第 5 条 · 制度建设动作核对](条文补录14072.lean#L251) · [第 6 条 · 机构身份与应办事项记录](条文补录14094.lean#L1378) · [第 7 条 · 直接负责事项](条文补录14075.lean#L41) · [第 8 条 · 机构身份与应办事项记录](条文补录14094.lean#L1396) · [第 9 条 · 机构身份与应办事项记录](条文补录14094.lean#L1414) · [第 10 条 · 机构身份与应办事项记录](条文补录14094.lean#L1432) · [11](新疆维吾尔自治区旅游促进条例.lean#L11) · [第 12 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1354) · [第 13 条 · 适用语境与履行义务](条文补录14131.lean#L997) · [第 14 条 · 机构身份与可选事项记录](条文补录14094.lean#L1450) · [第 15 条 · 报请批准或通过与结果记录](条文补录14123.lean#L166) · [第 16 条 · 转引依据与办理记录](条文补录14070.lean#L650) · [第 17 条 · 分工和事项分别核对](条文补录14041.lean#L85) · [第 18 条 · 机构身份与应办事项记录](条文补录14094.lean#L1468) · [第 19 条 · 适用语境与履行义务](条文补录14131.lean#L1014) · [第 20 条 · 工作措施与目标分列核对](条文补录14106.lean#L1361) · [21](新疆维吾尔自治区旅游促进条例.lean#L27) · [第 22 条 · 机构身份与可选事项记录](条文补录14094.lean#L1486) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1505) · [第 24 条 · 机构身份与应办事项记录](条文补录14094.lean#L1504) · [第 25 条 · 机构身份与应办事项记录](条文补录14094.lean#L1522) · [第 26 条 · 适用语境与履行义务](条文补录14131.lean#L1031) · [第 27 条 · 机构身份与应办事项记录](条文补录14094.lean#L1540) · [第 28 条 · 机构身份与应办事项记录](条文补录14094.lean#L1558) · [第 29 条 · 机构身份与应办事项记录](条文补录14094.lean#L1576) · [第 30 条 · 指定主体实际经办的核对](条文补录14082.lean#L877) · [第 31 条 · 机构身份与应办事项记录](条文补录14094.lean#L1594) · [第 32 条 · 机构身份与应办事项记录](条文补录14094.lean#L1612) · [第 33 条 · 机构身份与应办事项记录](条文补录14094.lean#L1630) · [第 34 条 · 两项措施逐项核对](条文补录14106.lean#L1380) · [第 35 条 · 适用语境与履行义务](条文补录14131.lean#L1048) · [第 36 条 · 机构身份与应办事项记录](条文补录14094.lean#L1648) · [第 37 条 · 机构身份与应办事项记录](条文补录14094.lean#L1666) · [第 38 条 · 机构身份与应办事项记录](条文补录14094.lean#L1684) · [第 39 条 · 机构身份与应办事项记录](条文补录14094.lean#L1702) · [第 40 条 · 机构身份与应办事项记录](条文补录14094.lean#L1720) · [第 41 条 · 机构身份与应办事项记录](条文补录14094.lean#L1738) · [第 42 条 · 机构身份与应办事项记录](条文补录14094.lean#L1756) · [第 43 条 · 适用语境与履行义务](条文补录14131.lean#L1065) · [第 44 条 · 工作措施与目标分列核对](条文补录14106.lean#L1399) · [第 45 条 · 机构身份与应办事项记录](条文补录14094.lean#L1774) · [第 46 条 · 机构身份与应办事项记录](条文补录14094.lean#L1792) · [第 47 条 · 机构身份与应办事项记录](条文补录14095.lean#L10) · [第 48 条 · 机构身份与应办事项记录](条文补录14095.lean#L28) · [第 49 条 · 机构身份与应办事项记录](条文补录14095.lean#L46) · [第 50 条 · 工作措施与目标分列核对](条文补录14106.lean#L1418) · [第 51 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L810) · [第 52 条 · 明示主体的整句履行义务](条文补录14901.lean#L827) · [第 53 条 · 机构身份与应办事项记录](条文补录14095.lean#L64) · [第 54 条 · 机构身份与应办事项记录](条文补录14095.lean#L82) · [第 55 条 · 适用语境与履行义务](条文补录14131.lean#L1082) · [第 56 条 · 机构身份与应办事项记录](条文补录14095.lean#L100) · [第 57 条 · 机构身份与应办事项记录](条文补录14095.lean#L118) · [第 58 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L829) · [第 59 条 · 工作措施与目标分列核对](条文补录14106.lean#L1437) · [第 60 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1371) · [第 61 条 · 机构身份与应办事项记录](条文补录14095.lean#L136) · [第 62 条 · 处罚条件及认定核对](条文补录14034.lean#L119) · [第 63 条 · 履职行为处分核对](条文补录14001.lean#L26) · [第 64 条 · 何时开始施行](条文补录14201.lean#L1235) |
| [新疆维吾尔自治区未成年人保护条例](原文/新疆维吾尔自治区未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1307) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L372) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1388) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1405) · [第 5 条 · 禁令和禁令分句分别核对](条文补录14141.lean#L428) · [第 6 条 · 职责清单中适用项目的记录](条文补录14047.lean#L1559) · [第 7 条 · 适用语境与履行义务](条文补录14131.lean#L1099) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L425) · [第 9 条 · 分句条件义务](条文补录14019.lean#L66) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L946) · [第 11 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1422) · [第 12 条 · 同句分段核对义务与禁止](条文补录14102.lean#L102) · [第 13 条 · 适用语境与履行义务](条文补录14131.lean#L1116) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L1523) · [15](新疆维吾尔自治区未成年人保护条例.lean#L11) · [第 16 条 · 适用语境与履行义务](条文补录14131.lean#L1133) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L419) · [第 18 条 · 完整前件与应办分支](条文补录14031.lean#L198) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L436) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L1541) · [第 21 条 · 正向行为及其限定核对](条文补录14115.lean#L412) · [第 22 条 · 适用语境与履行义务](条文补录14131.lean#L1150) · [第 23 条 · 建立或设立事项](条文补录14077.lean#L64) · [第 24 条 · 限定方式与履行义务](条文补录14131.lean#L1167) · [第 25 条 · 适用语境与禁止行为](条文补录14131.lean#L1184) · [第 26 条 · 同句分段核对义务与义务](条文补录14102.lean#L120) · [第 27 条 · 适用语境与履行义务](条文补录14131.lean#L1201) · [第 28 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L138) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L1559) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L844) · [第 31 条 · 适用语境与履行义务](条文补录14131.lean#L1218) · [第 32 条 · 同一记录办理事项核对](条文补录14007.lean#L107) · [第 33 条 · 直接禁止行为](条文补录14126.lean#L91) · [第 34 条 · 机构身份与应办事项记录](条文补录14095.lean#L154) · [第 35 条 · 机构身份与应办事项记录](条文补录14095.lean#L172) · [第 36 条 · 机构身份与应办事项记录](条文补录14095.lean#L190) · [第 37 条 · 机构身份与应办事项记录](条文补录14095.lean#L208) · [第 38 条 · 机构身份与应办事项记录](条文补录14095.lean#L226) · [第 39 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L215) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L861) · [第 41 条 · 前件合读与履行义务](条文补录15302.lean#L1577) · [第 42 条 · 机构身份与应办事项记录](条文补录14095.lean#L244) · [第 43 条 · 遵照依据核对](条文补录14018.lean#L64) · [第 44 条 · 机构身份与应办事项记录](条文补录14095.lean#L262) · [第 45 条 · 义务履行逐份记录核对](条文补录14120.lean#L120) · [第 46 条 · 机构身份与应办事项记录](条文补录14095.lean#L280) · [第 47 条 · 两项政策用词核对](条文补录14109.lean#L105) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L878) · [第 49 条 · 适用语境与履行义务](条文补录14131.lean#L1235) · [50](新疆维吾尔自治区未成年人保护条例.lean#L31) · [第 51 条 · 适用语境与履行义务](条文补录14131.lean#L1252) · [第 52 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L642) · [第 53 条 · 刑事责任分支](条文补录14124.lean#L377) · [第 54 条 · 何时开始施行](条文补录14201.lean#L1249) |
| [新疆维吾尔自治区村民委员会选举办法](原文/新疆维吾尔自治区村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1325) · [第 2 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 3 条 · 所引规范类别与依据范围](条文补录31701.lean#L189) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1439) · [5](新疆维吾尔自治区村民委员会选举办法.lean#L11) · [第 6 条 · 并列主体的禁止行为](条文补录14112.lean#L266) · [第 7 条 · 适用语境与选择办理](条文补录14131.lean#L1269) · [第 8 条 · 同句分段核对义务与义务](条文补录14102.lean#L138) · [9](新疆维吾尔自治区村民委员会选举办法.lean#L26) · [第 10 条 · 主语或事项与履行记录](条文补录14044.lean#L804) · [第 11 条 · 职责清单中适用项目的记录](条文补录14047.lean#L1576) · [第 12 条 · 指定主体实际经办的核对](条文补录14082.lean#L894) · [第 13 条 · 机构身份与应办事项记录](条文补录14095.lean#L298) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L350) · [第 16 条 · 村民选举的年龄门槛与例外](条文补录33002.lean#L9) · [第 17 条 · 前件合读与禁止行为](条文补录15302.lean#L1595) · [第 18 条 · 择一事由和适用性核对](条文补录14085.lean#L107) · [第 19 条 · 机构身份与应办事项记录](条文补录14095.lean#L316) · [第 20 条 · 首项核对办理要求](条文补录17501.lean#L495) · [第 21 条 · 适用语境与履行义务](条文补录14131.lean#L1286) · [第 22 条 · 适用语境与禁止行为](条文补录14131.lean#L1303) · [第 23 条 · 指定事件之后的办理记录](条文补录14051.lean#L906) · [第 24 条 · 适用语境与禁止行为](条文补录14131.lean#L1320) · [第 25 条 · 适用语境与履行义务](条文补录14131.lean#L1337) · [第 26 条 · 明列经办方与办理记录](条文补录14002.lean#L207) · [第 27 条 · 同句分段核对义务与义务](条文补录14102.lean#L156) · [第 28 条 · 禁止事项正反记录核对](条文补录14028.lean#L92) · [第 29 条 · 完整引文语境下的选择办理](条文补录17801.lean#L677) · [第 30 条 · 指定事件之后的办理记录](条文补录14051.lean#L922) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L660) · [第 32 条 · 条件与行为同案核对](条文补录14814.lean#L11) · [第 33 条 · 办理事项与权限核对](条文补录14074.lean#L12) · [第 34 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L678) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 36 条 · 完整前件与适用依据分支](条文补录14031.lean#L215) · [第 37 条 · 应为事项正反记录核对](条文补录14028.lean#L112) · [第 38 条 · 指定事件之后的办理记录](条文补录14051.lean#L938) · [第 39 条 · 机构身份与应办事项记录](条文补录14095.lean#L334) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L963) · [第 41 条 · 义务履行逐份记录核对](条文补录14120.lean#L138) · [第 42 条 · 联名路径比例下限](条文补录14063.lean#L13) · [第 43 条 · 完整前件与可选分支](条文补录14031.lean#L232) · [第 44 条 · 适用语境与行使权利](条文补录14131.lean#L1354) · [第 45 条 · 转引依据与办理记录](条文补录14070.lean#L666) · [第 46 条 · 刑事责任分支](条文补录14124.lean#L390) · [第 47 条 · 列举行为择一核对](条文补录14011.lean#L319) · [第 48 条 · 责令事项及前提核对](条文补录14034.lean#L137) · [第 49 条 · 参照依据与可比性记录](条文补录14070.lean#L682) · [第 50 条 · 何时开始施行](条文补录14201.lean#L1266) |
| [新疆维吾尔自治区标准化条例](原文/新疆维吾尔自治区标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1343) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L249) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1456) · [第 4 条 · 适用语境与履行义务](条文补录14131.lean#L1371) · [第 5 条 · 可选行为记录](条文补录14099.lean#L164) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L895) · [第 7 条 · 适用语境与选择办理](条文补录14131.lean#L1388) · [第 8 条 · 转引依据与办理记录](条文补录14070.lean#L698) · [第 9 条 · 适用语境与选择办理](条文补录14131.lean#L1405) · [第 10 条 · 地方标准制定流程中的环节](条文补录37301.lean#L6) · [第 11 条 · 适用语境与履行义务](条文补录14131.lean#L1422) · [第 12 条 · 指定事件之后的办理记录](条文补录14051.lean#L954) · [第 13 条 · 正向行为及其限定核对](条文补录14115.lean#L428) · [第 14 条 · 同句分段核对义务与义务](条文补录14102.lean#L174) · [第 15 条 · 机构身份与应办事项记录](条文补录14095.lean#L352) · [第 16 条 · 适用语境与履行义务](条文补录14131.lean#L1439) · [第 17 条 · 指定事件之后的办理记录](条文补录14051.lean#L970) · [18](新疆维吾尔自治区标准化条例.lean#L11) · [第 19 条 · 机构身份与可选事项记录](条文补录14095.lean#L370) · [20](新疆维吾尔自治区标准化条例.lean#L36) · [第 21 条 · 适用语境与履行义务](条文补录14131.lean#L1456) · [第 22 条 · 指定主体实际经办的核对](条文补录14082.lean#L911) · [第 23 条 · 指定主体实际经办的核对](条文补录14082.lean#L928) · [第 24 条 · 许可条件与完整事项](条文补录14015.lean#L25) · [第 25 条 · 转引依据与办理记录](条文补录14070.lean#L714) · [第 26 条 · 转引依据与办理记录](条文补录14070.lean#L730) · [第 27 条 · 转引依据与办理记录](条文补录14070.lean#L746) · [第 28 条 · 机构身份与应办事项记录](条文补录14095.lean#L388) · [第 29 条 · 择一事由的触发](条文补录14047.lean#L1593) · [第 30 条 · 适用语境与履行义务](条文补录14131.lean#L1473) · [第 31 条 · 触发事实下的义务记录](条文补录14050.lean#L251) · [第 32 条 · 工作措施与目标分列核对](条文补录14106.lean#L1456) · [第 33 条 · 完整前件与应办分支](条文补录14031.lean#L249) · [第 34 条 · 同句分段核对义务与义务](条文补录14102.lean#L192) · [第 35 条 · 同句分段核对义务与义务](条文补录14102.lean#L210) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L810) · [第 37 条 · 机构身份与应办事项记录](条文补录14095.lean#L406) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L980) · [第 39 条 · 适用语境与履行义务](条文补录14131.lean#L1490) · [第 40 条 · 机构身份与可选事项记录](条文补录14095.lean#L424) · [第 41 条 · 适用语境与履行义务](条文补录14131.lean#L1507) · [第 42 条 · 鼓励和支持措施的记录](条文补录21101.lean#L449) · [第 43 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 44 条 · 机构身份与应办事项记录](条文补录14095.lean#L442) · [第 45 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L696) · [第 46 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1473) · [第 47 条 · 适用语境与履行义务](条文补录14131.lean#L1524) · [第 48 条 · 机构身份与应办事项记录](条文补录14095.lean#L460) · [第 49 条 · 适用语境与选择办理](条文补录14131.lean#L1541) · [第 50 条 · 处分对象及认定核对](条文补录14034.lean#L155) · [第 51 条 · 后续条件和初始情形分开核对](条文补录14029.lean#L714) · [第 52 条 · 后续条件和初始情形分开核对](条文补录14029.lean#L732) · [第 53 条 · 转引依据与办理记录](条文补录14070.lean#L762) · [第 54 条 · 何时开始施行](条文补录14201.lean#L1280) |
| [新疆维吾尔自治区棉花质量促进条例](原文/新疆维吾尔自治区棉花质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1361) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L581) · [第 3 条 · 适用语境与履行义务](条文补录14131.lean#L1558) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1490) · [第 5 条 · 机构身份与职责记录](条文补录14095.lean#L478) · [第 6 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1507) · [第 7 条 · 适用语境与履行义务](条文补录14131.lean#L1575) · [第 8 条 · 标准规范核对](条文补录14135.lean#L39) · [第 9 条 · 主语或事项与履行记录](条文补录14044.lean#L822) · [第 10 条 · 主语或事项与履行记录](条文补录14044.lean#L840) · [第 11 条 · 适用语境与履行义务](条文补录14131.lean#L1592) · [第 12 条 · 正向行为及其限定核对](条文补录14115.lean#L444) · [第 13 条 · 机构身份与应办事项记录](条文补录14095.lean#L496) · [第 14 条 · 适用语境与履行义务](条文补录14131.lean#L1609) · [第 15 条 · 同句分段核对义务与禁止](条文补录14102.lean#L228) · [第 16 条 · 直接禁止行为](条文补录14126.lean#L104) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L1613) · [第 18 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 19 条 · 机构身份与应办事项记录](条文补录14095.lean#L514) · [第 20 条 · 并列主体的权利行使](条文补录14112.lean#L281) · [第 21 条 · 前件合读与选择办理](条文补录15302.lean#L1631) · [第 22 条 · 适用语境与履行义务](条文补录14131.lean#L1626) · [第 23 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L601) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 25 条 · 工作措施与目标分列核对](条文补录14106.lean#L1475) · [26](新疆维吾尔自治区棉花质量促进条例.lean#L11) · [第 27 条 · 转引依据与办理记录](条文补录14070.lean#L778) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L639) · [第 29 条 · 明示承办与办理环节](条文补录14014.lean#L106) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L371) · [31](新疆维吾尔自治区棉花质量促进条例.lean#L30) · [第 32 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L845) · [第 33 条 · 责令事项及前提核对](条文补录14034.lean#L173) · [第 34 条 · 责令事项及前提核对](条文补录14034.lean#L191) · [第 35 条 · 刑事责任分支](条文补录14124.lean#L403) · [第 36 条 · 转引依据与办理记录](条文补录14070.lean#L794) · [第 37 条 · 何时开始施行](条文补录14201.lean#L1294) |
| [新疆维吾尔自治区民族团结进步工作条例](原文/新疆维吾尔自治区民族团结进步工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1379) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L596) · [第 3 条 · 公共服务及行政工作列举的职责](条文补录45601.lean#L41) · [第 4 条 · 地方制度与区域适用事项](条文补录41401.lean#L449) · [第 5 条 · 主语或事项与履行记录](条文补录14044.lean#L858) · [第 6 条 · 主语或事项与履行记录](条文补录14044.lean#L876) · [第 7 条 · 鼓励和支持措施的记录](条文补录21101.lean#L468) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L487) · [第 9 条 · 列举前两项归类核对](条文补录14056.lean#L181) · [第 10 条 · 义务履行逐份记录核对](条文补录14120.lean#L156) · [第 11 条 · 适用语境与履行义务](条文补录14131.lean#L1643) · [第 12 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1524) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L1649) · [第 14 条 · 适用语境与履行义务](条文补录14131.lean#L1660) · [第 15 条 · 机构身份与应办事项记录](条文补录14095.lean#L532) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L912) · [第 17 条 · 机构身份与应办事项记录](条文补录14095.lean#L550) · [第 18 条 · 机构身份与应办事项记录](条文补录14095.lean#L568) · [第 19 条 · 机构身份与应办事项记录](条文补录14095.lean#L586) · [第 20 条 · 机构身份与应办事项记录](条文补录14095.lean#L604) · [第 21 条 · 机构身份与应办事项记录](条文补录14095.lean#L622) · [第 22 条 · 义务履行逐份记录核对](条文补录14120.lean#L174) · [第 23 条 · 机构身份与应办事项记录](条文补录14095.lean#L640) · [第 24 条 · 机构身份与应办事项记录](条文补录14095.lean#L658) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L1667) · [26](新疆维吾尔自治区民族团结进步工作条例.lean#L11) · [第 27 条 · 正向行为及其限定核对](条文补录14115.lean#L460) · [第 28 条 · 机构身份与应办事项记录](条文补录14095.lean#L676) · [第 29 条 · 机构身份与应办事项记录](条文补录14095.lean#L694) · [第 30 条 · 适用语境与履行义务](条文补录14131.lean#L1677) · [第 31 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1541) · [第 32 条 · 整句前提与履行义务](条文补录27101.lean#L96) · [第 33 条 · 机构身份与应办事项记录](条文补录14095.lean#L712) · [第 34 条 · 机构身份与应办事项记录](条文补录14095.lean#L730) · [第 35 条 · 适用语境与履行义务](条文补录14131.lean#L1694) · [第 36 条 · 机构身份与应办事项记录](条文补录14095.lean#L748) · [第 37 条 · 适用语境与履行义务](条文补录14132.lean#L11) · [第 38 条 · 机构身份与应办事项记录](条文补录14095.lean#L766) · [第 39 条 · 适用语境与履行义务](条文补录14132.lean#L28) · [第 40 条 · 适用语境与履行义务](条文补录14132.lean#L45) · [第 41 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L246) · [第 42 条 · 禁止行为逐份记录核对](条文补录14120.lean#L192) · [第 43 条 · 并列主体的禁止行为](条文补录14112.lean#L296) · [第 44 条 · 前件合读与禁止行为](条文补录15302.lean#L1685) · [第 45 条 · 义务和禁令分句分别核对](条文补录14141.lean#L444) · [第 46 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L829) · [第 47 条 · 机构身份与应办事项记录](条文补录14095.lean#L784) · [48](新疆维吾尔自治区民族团结进步工作条例.lean#L28) · [第 49 条 · 机构身份与应办事项记录](条文补录14095.lean#L802) · [第 50 条 · 指定主体实际经办的核对](条文补录14082.lean#L945) · [第 51 条 · 逐年活动月份核对](条文补录14012.lean#L11) · [第 52 条 · 适用语境与选择办理](条文补录14132.lean#L62) · [第 53 条 · 适用语境与履行义务](条文补录14132.lean#L79) · [第 54 条 · 适用语境与履行义务](条文补录14132.lean#L96) · [第 55 条 · 列举情形择一核对](条文补录14011.lean#L333) · [第 56 条 · 司法机关追究分支](条文补录14124.lean#L416) · [第 57 条 · 司法机关追究分支](条文补录14124.lean#L429) · [第 58 条 · 责令事项及前提核对](条文补录14034.lean#L209) · [第 59 条 · 所引规范类别与依据范围](条文补录31701.lean#L204) · [第 60 条 · 何时开始施行](条文补录14201.lean#L1308) |
| [新疆维吾尔自治区民用爆炸物品安全管理条例](原文/新疆维吾尔自治区民用爆炸物品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec) | 21 | [第 1 条 · 所引规范类别与依据范围](条文补录32007.lean#L69) · [第 2 条 · 行政区域与归属范围](条文补录32001.lean#L62) · [3](新疆维吾尔自治区民用爆炸物品安全管理条例.lean#L11) · [第 4 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L234) · [第 5 条 · 条款指定单位与人员的关系](条文补录32903.lean#L48) · [第 6 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L148) · [第 7 条 · 条文明列的对象与对应事项](条文补录46401.lean#L92) · [第 8 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L168) · [第 9 条 · 本地事项的依据条件与匹配结果](条文补录32008.lean#L60) · [第 10 条 · 地方分句所列主体与事项类别](条文补录32013.lean#L134) · [第 11 条 · 条文主体的权限与职责类型](条文补录32402.lean#L8) · [第 12 条 · 地方程序中的时间与方式要求](条文补录32016.lean#L51) · [第 13 条 · 分项核对（证件核对）](条文补录47101.lean#L7) · [第 14 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L135) · [第 15 条 · 条文明列的对象与对应事项](条文补录46401.lean#L109) · [第 16 条 · 本地事项的依据条件与匹配结果](条文补录32008.lean#L77) · [第 17 条 · 列举的两种以上主体身份](条文补录32003.lean#L83) · [第 18 条 · 本地事项的依据条件与匹配结果](条文补录32008.lean#L94) · [第 19 条 · 明示责任条件和处理类别](条文补录32302.lean#L24) · [第 20 条 · 所引规范类别与依据范围](条文补录32007.lean#L84) · [第 21 条 · 何时开始施行](条文补录32006.lean#L70) |
| [新疆维吾尔自治区气候资源保护和开发利用条例](原文/新疆维吾尔自治区气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录14136.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L611) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L390) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1558) · [第 5 条 · 机构身份与应办事项记录](条文补录14095.lean#L820) · [第 6 条 · 适用语境与履行义务](条文补录14132.lean#L113) · [第 7 条 · 机构身份与应办事项记录](条文补录14095.lean#L838) · [第 8 条 · 机构身份与应办事项记录](条文补录14095.lean#L856) · [第 9 条 · 适用语境与履行义务](条文补录14132.lean#L130) · [第 10 条 · 转引依据与办理记录](条文补录14070.lean#L810) · [第 11 条 · 适用语境与履行义务](条文补录14132.lean#L147) · [12](新疆维吾尔自治区气候资源保护和开发利用条例.lean#L11) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L1721) · [第 14 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1575) · [第 15 条 · 机构身份与应办事项记录](条文补录14095.lean#L874) · [第 16 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1592) · [第 17 条 · 机构身份与应办事项记录](条文补录14095.lean#L892) · [第 18 条 · 机构身份与应办事项记录](条文补录14095.lean#L910) · [19](新疆维吾尔自治区气候资源保护和开发利用条例.lean#L35) · [第 20 条 · 转引依据与办理记录](条文补录14070.lean#L826) · [第 21 条 · 机构身份与应办事项记录](条文补录14095.lean#L928) · [第 22 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1609) · [第 23 条 · 指定主体共同办理的核对](条文补录14082.lean#L962) · [第 24 条 · 转引依据与办理记录](条文补录14070.lean#L842) · [第 25 条 · 列举禁令的行为命中](条文补录14047.lean#L1610) · [第 26 条 · 同句分段核对义务与义务](条文补录14102.lean#L264) · [第 27 条 · 义务和禁令分句分别核对](条文补录14141.lean#L460) · [第 28 条 · 机构身份与应办事项记录](条文补录14095.lean#L946) · [第 29 条 · 机构身份与应办事项记录](条文补录14095.lean#L964) · [第 30 条 · 机构身份与应办事项记录](条文补录14095.lean#L982) · [第 31 条 · 机构身份与应办事项记录](条文补录14095.lean#L1000) · [第 32 条 · 机构身份与应办事项记录](条文补录14095.lean#L1018) · [第 33 条 · 适用语境与选择办理](条文补录14132.lean#L164) · [第 34 条 · 机构身份与应办事项记录](条文补录14095.lean#L1036) · [第 35 条 · 适用语境与履行义务](条文补录14132.lean#L181) · [第 36 条 · 责令限期改正事项核对](条文补录14035.lean#L71) · [第 37 条 · 责令事项及前提核对](条文补录14034.lean#L227) · [第 38 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 39 条 · 明示承办与办理环节](条文补录14014.lean#L122) · [第 40 条 · 责令事项及前提核对](条文补录14034.lean#L245) · [第 41 条 · 处分对象与直接责任核对](条文补录14038.lean#L219) · [第 42 条 · 所引规范类别与依据范围](条文补录31701.lean#L219) · [第 43 条 · 分项释义同一对象核对](条文补录14139.lean#L86) · [第 44 条 · 何时开始施行](条文补录14201.lean#L1322) |
| [新疆维吾尔自治区气象灾害防御条例](原文/新疆维吾尔自治区气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed) | 40 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录14139.lean#L101) · [第 3 条 · 地方工作方针中的主次和定位](条文补录34502.lean#L43) · [4](新疆维吾尔自治区气象灾害防御条例.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录14132.lean#L198) · [第 6 条 · 适用语境与履行义务](条文补录14132.lean#L215) · [第 7 条 · 指定主体实际经办的核对](条文补录14082.lean#L979) · [第 8 条 · 适用语境与履行义务](条文补录14132.lean#L232) · [第 9 条 · 适用语境与履行义务](条文补录14132.lean#L249) · [10](新疆维吾尔自治区气象灾害防御条例.lean#L26) · [第 11 条 · 层级履行核对](条文补录14057.lean#L58) · [第 12 条 · 适用语境与履行义务](条文补录14132.lean#L266) · [第 13 条 · 适用语境与履行义务](条文补录14132.lean#L283) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L929) · [第 15 条 · 适用语境与履行义务](条文补录14132.lean#L300) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L1739) · [第 17 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L193) · [第 18 条 · 事项发生阶段核对](条文补录14049.lean#L71) · [第 19 条 · 机构身份与应办事项记录](条文补录14095.lean#L1054) · [第 20 条 · 适用语境与履行义务](条文补录14132.lean#L317) · [第 21 条 · 遵照依据核对](条文补录14018.lean#L77) · [第 22 条 · 适用语境与履行义务](条文补录14132.lean#L334) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1757) · [第 24 条 · 适用语境与履行义务](条文补录14132.lean#L351) · [第 25 条 · 适用语境与履行义务](条文补录14132.lean#L368) · [第 26 条 · 适用语境与履行义务](条文补录14132.lean#L385) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L1775) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L1793) · [第 29 条 · 前件合读与履行义务](条文补录15303.lean#L11) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L946) · [第 31 条 · 工作措施与目标分列核对](条文补录14106.lean#L1494) · [第 32 条 · 前件合读与履行义务](条文补录15303.lean#L29) · [第 33 条 · 完整前件与应办分支](条文补录14031.lean#L266) · [第 34 条 · 遵照依据核对](条文补录14018.lean#L90) · [第 35 条 · 义务接收对象核对](条文补录14118.lean#L12) · [第 36 条 · 机构身份与应办事项记录](条文补录14095.lean#L1072) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L963) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1031) · [第 39 条 · 适用语境与履行义务](条文补录14132.lean#L402) · [第 40 条 · 何时开始施行](条文补录14201.lean#L1336) |
| [新疆维吾尔自治区河道管理条例](原文/新疆维吾尔自治区河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1397) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L137) · [第 3 条 · 主语或事项与履行记录](条文补录14044.lean#L894) · [第 4 条 · 授权范围和办理记录](条文补录14017.lean#L199) · [第 5 条 · 明列依据与办理记录核对](条文补录14003.lean#L101) · [第 6 条 · 机构身份与应办事项记录](条文补录14095.lean#L1090) · [第 7 条 · 转引依据与办理记录](条文补录14070.lean#L858) · [第 8 条 · 并列主体义务核对](条文补录14113.lean#L11) · [第 9 条 · 表彰、奖励适用对象核对](条文补录14026.lean#L57) · [第 10 条 · 牵头方与会同方的同案记录](条文补录14002.lean#L222) · [第 11 条 · 指定事件之后的办理记录](条文补录14051.lean#L986) · [第 12 条 · 履行时间限定核对](条文补录14006.lean#L26) · [第 13 条 · 限定方式与履行义务](条文补录14132.lean#L419) · [第 14 条 · 条件与行为同案核对](条文补录14086.lean#L131) · [第 15 条 · 地方制度与区域适用事项](条文补录41401.lean#L483) · [第 16 条 · 所据情况和办理记录](条文补录14017.lean#L216) · [17](新疆维吾尔自治区河道管理条例.lean#L11) · [第 18 条 · 禁止行为与对象同案核对](条文补录14115.lean#L476) · [第 19 条 · 指定主体实际经办的核对](条文补录14082.lean#L996) · [20](新疆维吾尔自治区河道管理条例.lean#L27) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1048) · [第 22 条 · 首项核对列明范围](条文补录17501.lean#L516) · [第 23 条 · 指定主体实际经办的核对](条文补录14082.lean#L1013) · [第 24 条 · 机构身份与应办事项记录](条文补录14095.lean#L1108) · [第 25 条 · 转引依据与办理记录](条文补录14070.lean#L874) · [第 26 条 · 主语或事项与履行记录](条文补录14044.lean#L912) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L867) · [第 28 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L282) · [第 29 条 · 义务履行逐份记录核对](条文补录14120.lean#L210) · [第 30 条 · 前件合读与履行义务](条文补录15303.lean#L47) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L750) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L82) · [第 33 条 · 单独分句中的选择办理](条文补录16401.lean#L443) · [第 34 条 · 刑事责任分支](条文补录14124.lean#L442) · [第 35 条 · 处分对象及认定核对](条文补录14034.lean#L263) · [第 36 条 · 指定主体实际经办的核对](条文补录14082.lean#L1030) · [第 37 条 · 何时开始施行](条文补录14201.lean#L1350) |
| [新疆维吾尔自治区法治宣传教育条例](原文/新疆维吾尔自治区法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1415) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L626) · [第 3 条 · 适用语境与履行义务](条文补录14132.lean#L436) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L886) · [第 5 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1626) · [第 6 条 · 适用语境与履行义务](条文补录14132.lean#L453) · [第 7 条 · 地方制度与区域适用事项](条文补录41401.lean#L500) · [第 8 条 · 机构身份与应办事项记录](条文补录14095.lean#L1126) · [第 9 条 · 职责清单中适用项目的记录](条文补录14047.lean#L1627) · [第 10 条 · 机构身份与应办事项记录](条文补录14095.lean#L1144) · [第 11 条 · 机构身份与应办事项记录](条文补录14095.lean#L1162) · [第 12 条 · 机构身份与应办事项记录](条文补录14095.lean#L1180) · [第 13 条 · 指定事件之后的办理记录](条文补录14051.lean#L1002) · [第 14 条 · 适用语境与履行义务](条文补录14601.lean#L28) · [第 15 条 · 适用语境与履行义务](条文补录14132.lean#L470) · [第 16 条 · 机构身份与应办事项记录](条文补录14095.lean#L1198) · [第 17 条 · 机构身份与应办事项记录](条文补录14095.lean#L1216) · [第 18 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1643) · [19](新疆维吾尔自治区法治宣传教育条例.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14095.lean#L1234) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L980) · [第 22 条 · 地方制度与区域适用事项](条文补录41401.lean#L517) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L470) · [第 24 条 · 机构身份与应办事项记录](条文补录14095.lean#L1252) · [第 25 条 · 机构身份与应办事项记录](条文补录14095.lean#L1270) · [第 26 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1660) · [第 27 条 · 机构身份与应办事项记录](条文补录14095.lean#L1288) · [第 28 条 · 机构身份与应办事项记录](条文补录14095.lean#L1306) · [第 29 条 · 机构身份与应办事项记录](条文补录14095.lean#L1324) · [第 30 条 · 主语或事项与履行记录](条文补录14044.lean#L930) · [第 31 条 · 明示义务主体与共同条件](条文补录27201.lean#L177) · [第 32 条 · 正向行为及其限定核对](条文补录14115.lean#L492) · [第 33 条 · 同句分段核对义务与可选行为](条文补录14102.lean#L300) · [第 34 条 · 机构身份与应办事项记录](条文补录14095.lean#L1342) · [第 35 条 · 机构身份与应办事项记录](条文补录14095.lean#L1360) · [36](新疆维吾尔自治区法治宣传教育条例.lean#L39) · [第 37 条 · 明示承办与办理环节](条文补录14014.lean#L138) · [第 38 条 · 何时开始施行](条文补录14201.lean#L1367) |
| [新疆维吾尔自治区流动人口服务管理条例](原文/新疆维吾尔自治区流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1433) · [第 2 条 · 转引依据与办理记录](条文补录14070.lean#L890) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L210) · [第 4 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1677) · [第 5 条 · 制度运行与推行核对](条文补录14072.lean#L266) · [第 6 条 · 机构身份与职责记录](条文补录14095.lean#L1378) · [第 7 条 · 适用语境与履行义务](条文补录14132.lean#L487) · [第 8 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 9 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L77) · [第 10 条 · 机构身份与应办事项记录](条文补录14095.lean#L1396) · [第 11 条 · 指定主体实际经办的核对](条文补录14082.lean#L1047) · [第 12 条 · 流动人口信息采集项目](条文补录37302.lean#L6) · [第 13 条 · 适用语境与履行义务](条文补录14132.lean#L504) · [第 14 条 · 适用语境与禁止行为](条文补录14132.lean#L521) · [第 15 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 16 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L862) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L65) · [18](新疆维吾尔自治区流动人口服务管理条例.lean#L11) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L386) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L879) · [第 21 条 · 分句条件义务](条文补录14019.lean#L79) · [第 22 条 · 完整前件与应办分支](条文补录14031.lean#L283) · [第 23 条 · 前件合读与禁止行为](条文补录15303.lean#L83) · [第 24 条 · 按项核对办理要求](条文补录14061.lean#L471) · [第 25 条 · 按项核对可选方式](条文补录14061.lean#L488) · [第 26 条 · 机构身份与应办事项记录](条文补录14095.lean#L1414) · [第 27 条 · 适用语境与选择办理](条文补录14132.lean#L538) · [第 28 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L896) · [第 29 条 · 前件合读与履行义务](条文补录15303.lean#L101) · [30](新疆维吾尔自治区流动人口服务管理条例.lean#L38) · [第 31 条 · 机构身份与应办事项记录](条文补录14095.lean#L1432) · [第 32 条 · 机构身份与应办事项记录](条文补录14095.lean#L1450) · [第 33 条 · 机构身份与应办事项记录](条文补录14095.lean#L1468) · [第 34 条 · 机构身份与应办事项记录](条文补录14095.lean#L1486) · [第 35 条 · 适用语境与履行义务](条文补录14132.lean#L555) · [第 36 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L913) · [第 37 条 · 转引依据与办理记录](条文补录14070.lean#L906) · [第 38 条 · 何时开始施行](条文补录14201.lean#L1381) |
| [新疆维吾尔自治区消防条例](原文/新疆维吾尔自治区消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee) | 82 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L193) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L46) · [4](新疆维吾尔自治区消防条例.lean#L11) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 6 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L155) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 8 条 · 地方活动日的日期和历法](条文补录31101.lean#L8) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L487) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L504) · [第 11 条 · 前件合读与履行义务](条文补录15303.lean#L119) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L1065) · [第 13 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L930) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L461) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L997) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L137) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L521) · [第 18 条 · 前件合读与履行义务](条文补录15303.lean#L155) · [第 19 条 · 前件合读与履行义务](条文补录15303.lean#L173) · [第 20 条 · 适用语境与履行义务](条文补录14424.lean#L198) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L191) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L1014) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L538) · [第 24 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L62) · [第 25 条 · 前件合读与履行义务](条文补录15303.lean#L209) · [第 26 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L177) · [第 27 条 · 前件合读与禁止行为](条文补录15303.lean#L227) · [第 28 条 · 单独分句中的禁止行为](条文补录16401.lean#L479) · [第 29 条 · 完整引文语境下的履行义务](条文补录17801.lean#L695) · [第 30 条 · 明确要求的前件与履行记录](条文补录17201.lean#L847) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14806.lean#L12) · [第 32 条 · 条款中的公民权益与法定事项](条文补录47102.lean#L7) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L865) · [第 34 条 · 前件合读与禁止行为](条文补录15303.lean#L245) · [第 35 条 · 主语或事项与履行记录](条文补录14409.lean#L30) · [第 36 条 · 适用语境与履行义务](条文补录14424.lean#L215) · [第 37 条 · 前件合读与履行义务](条文补录15303.lean#L263) · [第 38 条 · 直接禁止行为](条文补录14422.lean#L13) · [第 39 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L883) · [第 40 条 · 机构身份与可选事项记录](条文补录14414.lean#L64) · [第 41 条 · 单独分句中的禁止行为](条文补录16401.lean#L497) · [第 42 条 · 前件合读与禁止行为](条文补录15303.lean#L281) · [第 43 条 · 前件合读与履行义务](条文补录15303.lean#L299) · [第 44 条 · 前件合读与履行义务](条文补录15303.lean#L317) · [第 45 条 · 分句条件义务](条文补录14404.lean#L14) · [第 46 条 · 前件合读与履行义务](条文补录15303.lean#L335) · [第 47 条 · 前件合读与履行义务](条文补录15303.lean#L353) · [第 48 条 · 首项明确行为的履行义务](条文补录18401.lean#L555) · [第 49 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L188) · [第 50 条 · 明示主体的整句履行义务](条文补录14901.lean#L1031) · [第 51 条 · 前件合读与履行义务](条文补录15303.lean#L371) · [第 52 条 · 前件合读与履行义务](条文补录15303.lean#L389) · [第 53 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L101) · [第 54 条 · 前件合读与履行义务](条文补录15303.lean#L407) · [第 55 条 · 前件合读与履行义务](条文补录15303.lean#L425) · [第 56 条 · 前件合读与履行义务](条文补录15303.lean#L443) · [第 57 条 · 明示主体的整句履行义务](条文补录14901.lean#L1048) · [第 58 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L901) · [第 59 条 · 前件合读与履行义务](条文补录15303.lean#L461) · [第 60 条 · 前件合读与履行义务](条文补录15303.lean#L479) · [第 61 条 · 前件合读与履行义务](条文补录15303.lean#L497) · [第 62 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L919) · [第 63 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L937) · [第 64 条 · 组织与个人的义务适用及履行](条文补录25401.lean#L9) · [第 65 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L59) · [第 66 条 · 专职消防队执勤车辆免通行费](条文补录41501.lean#L7) · [67](新疆维吾尔自治区消防条例.lean#L28) · [第 68 条 · 首项核对列明范围](条文补录17501.lean#L537) · [第 69 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L100) · [第 70 条 · 首项核对列明范围](条文补录17501.lean#L558) · [第 71 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L389) · [第 72 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L118) · [第 73 条 · 责任承担和处理环节的核对](条文补录32301.lean#L55) · [第 74 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L407) · [第 75 条 · 责任承担和处理环节的核对](条文补录32301.lean#L70) · [第 76 条 · 前件合读与履行义务](条文补录15303.lean#L515) · [第 77 条 · 指定主体实际经办的核对](条文补录14413.lean#L61) · [第 78 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L180) · [第 79 条 · 处分对象及认定核对](条文补录14406.lean#L65) · [第 80 条 · 追责前提及认定核对](条文补录14406.lean#L83) · [第 81 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1082) · [第 82 条 · 何时开始施行](条文补录14407.lean#L143) |
| [新疆维吾尔自治区涉案财物价格认定条例](原文/新疆维吾尔自治区涉案财物价格认定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1451) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L151) · [第 3 条 · 完整前件与适用依据分支](条文补录14031.lean#L300) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L572) · [第 5 条 · 机构身份与职责记录](条文补录14095.lean#L1504) · [第 6 条 · 适用语境与禁止行为](条文补录14132.lean#L589) · [7](新疆维吾尔自治区涉案财物价格认定条例.lean#L11) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L947) · [第 9 条 · 逐项要求的履行记录](条文补录14047.lean#L1644) · [第 10 条 · 完整前件与应办分支](条文补录14031.lean#L317) · [第 11 条 · 完整前件与应办分支](条文补录14031.lean#L334) · [第 12 条 · 列举情形择一核对](条文补录14011.lean#L347) · [第 13 条 · 并列主体的行为义务](条文补录14112.lean#L311) · [第 14 条 · 择一事由的触发](条文补录14047.lean#L1661) · [第 15 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L713) · [第 16 条 · 机构身份与应办事项记录](条文补录14095.lean#L1522) · [第 17 条 · 正向行为及其限定核对](条文补录14115.lean#L508) · [第 18 条 · 择一事由的触发](条文补录14047.lean#L1678) · [第 19 条 · 择一事由的触发](条文补录14047.lean#L1695) · [第 20 条 · 逐项要求的履行记录](条文补录14048.lean#L12) · [第 21 条 · 适用语境与选择办理](条文补录14132.lean#L606) · [第 22 条 · 义务分支的明文例外](条文补录14137.lean#L156) · [23](新疆维吾尔自治区涉案财物价格认定条例.lean#L27) · [第 24 条 · 机构身份与应办事项记录](条文补录14095.lean#L1540) · [第 25 条 · 处分对象及认定核对](条文补录14034.lean#L281) · [第 26 条 · 列举行为择一核对](条文补录14011.lean#L361) · [第 27 条 · 术语与末尾属类同一对象核对](条文补录14139.lean#L116) · [第 28 条 · 何时开始施行](条文补录14201.lean#L1395) |
| [新疆维吾尔自治区清真食品管理条例](原文/新疆维吾尔自治区清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1469) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L228) · [第 3 条 · 适用语境与履行义务](条文补录14132.lean#L623) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 5 条 · 机构身份与应办事项记录](条文补录14095.lean#L1558) · [第 6 条 · 正向行为及其限定核对](条文补录14115.lean#L524) · [第 7 条 · 按项核对办理要求](条文补录14061.lean#L505) · [8](新疆维吾尔自治区清真食品管理条例.lean#L11) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L572) · [第 10 条 · 指定主体实际经办的核对](条文补录14082.lean#L1064) · [第 11 条 · 直接禁止行为](条文补录14126.lean#L117) · [第 12 条 · 适用语境与禁止行为](条文补录14132.lean#L640) · [第 13 条 · 与字限定与同案行为核对](条文补录14021.lean#L86) · [第 14 条 · 适用语境与履行义务](条文补录14132.lean#L657) · [第 15 条 · 单项禁止记录核对](条文补录14016.lean#L132) · [第 16 条 · 同句分段核对义务与义务](条文补录14102.lean#L318) · [第 17 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 18 条 · 机构身份与应办事项记录](条文补录14095.lean#L1576) · [19](新疆维吾尔自治区清真食品管理条例.lean#L30) · [第 20 条 · 处罚条件及认定核对](条文补录14034.lean#L299) · [第 21 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L181) · [第 22 条 · 处罚条件及认定核对](条文补录14034.lean#L317) · [第 23 条 · 处分对象及认定核对](条文补录14034.lean#L335) · [第 24 条 · 何时开始施行](条文补录14201.lean#L1409) |
| [新疆维吾尔自治区湿地保护条例](原文/新疆维吾尔自治区湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411) | 35 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L207) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L905) · [第 4 条 · 指定主体实际经办的核对](条文补录14082.lean#L1081) · [第 5 条 · 机构身份与职责记录](条文补录14095.lean#L1594) · [第 6 条 · 机构身份与应办事项记录](条文补录14095.lean#L1612) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 8 条 · 机构身份与应办事项记录](条文补录14095.lean#L1630) · [第 9 条 · 工作措施与目标分列核对](条文补录15004.lean#L12) · [第 10 条 · 机构身份与应办事项记录](条文补录14095.lean#L1648) · [第 11 条 · 适用语境与履行义务](条文补录14132.lean#L674) · [第 12 条 · 指定事件之后的办理记录](条文补录14051.lean#L1018) · [第 13 条 · 工作措施与目标分列核对](条文补录14106.lean#L1513) · [第 14 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L768) · [第 15 条 · 指定主体实际经办的核对](条文补录14082.lean#L1098) · [第 16 条 · 明列依据与办理记录核对](条文补录14003.lean#L116) · [第 17 条 · 指定主体实际经办的核对](条文补录14082.lean#L1115) · [第 18 条 · 加强工作](条文补录14008.lean#L51) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L964) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L533) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L551) · [第 22 条 · 机构身份与应办事项记录](条文补录14095.lean#L1666) · [第 23 条 · 机构身份与应办事项记录](条文补录14095.lean#L1684) · [第 24 条 · 机构身份与应办事项记录](条文补录14095.lean#L1702) · [第 25 条 · 办理程度核对](条文补录14116.lean#L39) · [第 26 条 · 机构身份与应办事项记录](条文补录14095.lean#L1720) · [第 27 条 · 指定事件之后的办理记录](条文补录14051.lean#L1034) · [第 28 条 · 分工和事项分别核对](条文补录14041.lean#L100) · [29](新疆维吾尔自治区湿地保护条例.lean#L11) · [第 30 条 · 机构身份与应办事项记录](条文补录14095.lean#L1738) · [31](新疆维吾尔自治区湿地保护条例.lean#L37) · [第 32 条 · 责令事项及前提核对](条文补录14034.lean#L353) · [第 33 条 · 处分对象及认定核对](条文补录14034.lean#L371) · [第 34 条 · 转引依据与办理记录](条文补录14070.lean#L922) · [第 35 条 · 何时开始施行](条文补录14201.lean#L1423) |
| [新疆维吾尔自治区爱国卫生工作条例](原文/新疆维吾尔自治区爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e) | 44 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L641) · [第 3 条 · 并列工作原则逐项记录](条文补录14110.lean#L233) · [第 4 条 · 机构身份与应办事项记录](条文补录14095.lean#L1756) · [第 5 条 · 机构身份与职责记录](条文补录14095.lean#L1774) · [第 6 条 · 机构身份与职责记录](条文补录14095.lean#L1792) · [第 7 条 · 工作措施与目标分列核对](条文补录14106.lean#L1532) · [第 8 条 · 适用语境与履行义务](条文补录14132.lean#L691) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L525) · [第 10 条 · 转引依据与办理记录](条文补录14070.lean#L938) · [第 11 条 · 机构身份与应办事项记录](条文补录14096.lean#L10) · [第 12 条 · 机构身份与应办事项记录](条文补录14096.lean#L28) · [第 13 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L955) · [第 14 条 · 机构身份与应办事项记录](条文补录14096.lean#L46) · [第 15 条 · 列举禁令的行为命中](条文补录14048.lean#L29) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1099) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L589) · [第 18 条 · 单独分句中的禁止行为](条文补录16401.lean#L515) · [第 19 条 · 机构身份与应办事项记录](条文补录14096.lean#L64) · [第 20 条 · 同一义务下的连续要求记录](条文补录14004.lean#L1694) · [第 21 条 · 适用语境与履行义务](条文补录14132.lean#L708) · [第 22 条 · 机构身份与应办事项记录](条文补录14096.lean#L82) · [第 23 条 · 前件合读与履行义务](条文补录15303.lean#L569) · [第 24 条 · 同一义务下的连续要求记录](条文补录14005.lean#L11) · [第 25 条 · 列举事项的分项归属](条文补录14048.lean#L46) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L677) · [第 27 条 · 机构身份与应办事项记录](条文补录14096.lean#L100) · [第 28 条 · 单项禁止记录核对](条文补录14016.lean#L152) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1116) · [第 30 条 · 前件合读与履行义务](条文补录15303.lean#L587) · [第 31 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L156) · [第 32 条 · 前件合读与履行义务](条文补录15303.lean#L605) · [第 33 条 · 前件合读与履行义务](条文补录15303.lean#L623) · [第 34 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L156) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L606) · [第 36 条 · 机构身份与应办事项记录](条文补录14096.lean#L118) · [第 37 条 · 机构身份与应办事项记录](条文补录14096.lean#L136) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L1065) · [39](新疆维吾尔自治区爱国卫生工作条例.lean#L11) · [40](新疆维吾尔自治区爱国卫生工作条例.lean#L28) · [第 41 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L425) · [第 42 条 · 处分对象及认定核对](条文补录14034.lean#L389) · [第 43 条 · 转引依据与办理记录](条文补录14070.lean#L954) · [第 44 条 · 何时开始施行](条文补录14201.lean#L1437) |
| [新疆维吾尔自治区物业管理条例](原文/新疆维吾尔自治区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5) | 92 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1487) · [第 2 条 · 直接适用与事项核对](条文补录14013.lean#L165) · [第 3 条 · 适用语境与履行义务](条文补录14132.lean#L725) · [第 4 条 · 机构身份与应办事项记录](条文补录14096.lean#L154) · [第 5 条 · 职责清单中适用项目的记录](条文补录14048.lean#L63) · [第 6 条 · 明示公共机构与工作事项核对](条文补录15003.lean#L10) · [第 7 条 · 职责清单中适用项目的记录](条文补录14048.lean#L80) · [第 8 条 · 指定主体实际经办的核对](条文补录14082.lean#L1132) · [第 9 条 · 明示公职主体的承办范围](条文补录23601.lean#L32) · [第 10 条 · 正向行为及其限定核对](条文补录14115.lean#L540) · [第 11 条 · 机构身份与应办事项记录](条文补录14096.lean#L172) · [第 12 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L786) · [第 13 条 · 机构身份与应办事项记录](条文补录14096.lean#L190) · [14](新疆维吾尔自治区物业管理条例.lean#L11) · [第 15 条 · 完整前件与应办分支](条文补录14031.lean#L351) · [第 16 条 · 完整前件与应办分支](条文补录14031.lean#L368) · [第 17 条 · 适用语境与履行义务](条文补录14132.lean#L742) · [第 18 条 · 特定区域内外与界线核定](条文补录31601.lean#L44) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L981) · [第 20 条 · 指定主体共同办理的核对](条文补录14082.lean#L1149) · [第 21 条 · 适用语境与履行义务](条文补录14132.lean#L759) · [第 22 条 · 同句分段核对义务与可选行为](条文补录14102.lean#L336) · [第 23 条 · 职责清单中适用项目的记录](条文补录14048.lean#L97) · [第 24 条 · 列举事项的分项归属](条文补录14048.lean#L114) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1133) · [第 26 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L804) · [第 27 条 · 完整前件与应办分支](条文补录14031.lean#L385) · [第 28 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L998) · [第 29 条 · 完整前件与应办分支](条文补录14031.lean#L402) · [第 30 条 · 列举前两项归类核对](条文补录14056.lean#L198) · [第 31 条 · 机构身份与应办事项记录](条文补录14096.lean#L208) · [第 32 条 · 机构身份与应办事项记录](条文补录14096.lean#L226) · [第 33 条 · 机构身份与应办事项记录](条文补录14096.lean#L244) · [第 34 条 · 机构身份与应办事项记录](条文补录14096.lean#L262) · [第 35 条 · 列举禁令的行为命中](条文补录14048.lean#L131) · [第 36 条 · 择一事由的触发](条文补录14048.lean#L148) · [第 37 条 · 机构身份与应办事项记录](条文补录14096.lean#L280) · [第 38 条 · 择一事由的触发](条文补录14048.lean#L165) · [第 39 条 · 指定主体实际经办的核对](条文补录14082.lean#L1166) · [40](新疆维吾尔自治区物业管理条例.lean#L38) · [第 41 条 · 适用语境与履行义务](条文补录14132.lean#L776) · [第 42 条 · 适用语境与禁止行为](条文补录14132.lean#L793) · [第 43 条 · 适用语境与履行义务](条文补录14132.lean#L810) · [第 44 条 · 机构身份与应办事项记录](条文补录14096.lean#L298) · [第 45 条 · 按引导语核对前两项义务](条文补录16301.lean#L1150) · [第 46 条 · 按项核对办理要求](条文补录14061.lean#L522) · [第 47 条 · 工作措施与目标分列核对](条文补录14818.lean#L31) · [第 48 条 · 适用语境与履行义务](条文补录14132.lean#L827) · [第 49 条 · 赔偿和致损归属核对](条文补录14034.lean#L407) · [第 50 条 · 可选择行为与授权范围核对](条文补录36701.lean#L10) · [第 51 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L822) · [第 52 条 · 机构身份与应办事项记录](条文补录14096.lean#L316) · [第 53 条 · 机构身份与应办事项记录](条文补录14096.lean#L334) · [第 54 条 · 机构身份与禁止事项记录](条文补录14096.lean#L352) · [第 55 条 · 地方事项的权利保障与职责](条文补录36101.lean#L23) · [第 56 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1015) · [第 57 条 · 指定主体实际经办的核对](条文补录14082.lean#L1183) · [第 58 条 · 选项和义务分句分别核对](条文补录14141.lean#L476) · [第 59 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L840) · [第 60 条 · 完整前件与禁止分支](条文补录14031.lean#L419) · [第 61 条 · 完整前件与应办分支](条文补录14031.lean#L436) · [第 62 条 · 前件合读与选择办理](条文补录15303.lean#L641) · [第 63 条 · 应为事项正反记录核对](条文补录14028.lean#L132) · [第 64 条 · 完整前件与应办分支](条文补录14031.lean#L453) · [第 65 条 · 经准许或通过后的事项时序](条文补录14119.lean#L102) · [第 66 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L266) · [第 67 条 · 义务和禁令分句分别核对](条文补录14141.lean#L492) · [第 68 条 · 完整前件与禁止分支](条文补录14031.lean#L470) · [第 69 条 · 同句分段核对义务与禁止](条文补录14102.lean#L354) · [第 70 条 · 适用语境与履行义务](条文补录14132.lean#L844) · [第 71 条 · 机构身份与应办事项记录](条文补录14096.lean#L370) · [第 72 条 · 指定事件之后的办理记录](条文补录14051.lean#L1050) · [第 73 条 · 指定事件之后的办理记录](条文补录14051.lean#L1066) · [第 74 条 · 触发事实下的义务记录](条文补录14050.lean#L268) · [第 75 条 · 适用语境与履行义务](条文补录14132.lean#L861) · [第 76 条 · 单项禁止记录核对](条文补录14016.lean#L172) · [第 77 条 · 指定主体共同办理的核对](条文补录14082.lean#L1200) · [第 78 条 · 适用语境与履行义务](条文补录14132.lean#L878) · [第 79 条 · 同句分段核对可选行为与可选行为](条文补录14102.lean#L372) · [第 80 条 · 明列经办方与办理记录](条文补录14002.lean#L237) · [第 81 条 · 前件合读与选择办理](条文补录15303.lean#L659) · [第 82 条 · 刑事责任分支](条文补录14124.lean#L455) · [第 83 条 · 责令事项及前提核对](条文补录14034.lean#L425) · [第 84 条 · 责令事项及前提核对](条文补录14034.lean#L443) · [第 85 条 · 责令限期改正事项核对](条文补录14035.lean#L86) · [第 86 条 · 责令事项及前提核对](条文补录14034.lean#L461) · [第 87 条 · 责令事项及前提核对](条文补录14034.lean#L479) · [第 88 条 · 明示承办与办理环节](条文补录14014.lean#L154) · [第 89 条 · 责令事项及前提核对](条文补录14034.lean#L497) · [第 90 条 · 按项核对择一事由](条文补录14061.lean#L539) · [第 91 条 · 追责前提及认定核对](条文补录14034.lean#L515) · [第 92 条 · 何时开始施行](条文补录14201.lean#L1451) |
| [新疆维吾尔自治区玛纳斯非物质文化遗产保护条例](原文/新疆维吾尔自治区玛纳斯非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1505) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L656) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L408) · [第 4 条 · 明示工作方针与并列要求](条文补录25101.lean#L63) · [第 5 条 · 方针原则的适用记录](条文补录21101.lean#L544) · [第 6 条 · 机构身份与应办事项记录](条文补录14096.lean#L388) · [第 7 条 · 机构身份与职责记录](条文补录14096.lean#L406) · [第 8 条 · 工作措施与目标分列核对](条文补录14106.lean#L1551) · [第 9 条 · 两项措施逐项核对](条文补录14106.lean#L1570) · [10](新疆维吾尔自治区玛纳斯非物质文化遗产保护条例.lean#L11) · [第 11 条 · 列举事项的分项归属](条文补录14048.lean#L182) · [第 12 条 · 机构身份与应办事项记录](条文补录14096.lean#L424) · [第 13 条 · 制度建立和完善分项核对](条文补录14072.lean#L281) · [第 14 条 · 机构身份与应办事项记录](条文补录14096.lean#L442) · [第 15 条 · 同句分段核对义务与义务](条文补录14102.lean#L390) · [第 16 条 · 机构身份与可选事项记录](条文补录14096.lean#L460) · [第 17 条 · 机构身份与应办事项记录](条文补录14096.lean#L478) · [18](新疆维吾尔自治区玛纳斯非物质文化遗产保护条例.lean#L26) · [第 19 条 · 转引依据与办理记录](条文补录14070.lean#L970) · [第 20 条 · 适用语境与履行义务](条文补录14132.lean#L895) · [第 21 条 · 两项措施逐项核对](条文补录14106.lean#L1589) · [第 22 条 · 机构身份与可选事项记录](条文补录14096.lean#L496) · [第 23 条 · 机构身份与应办事项记录](条文补录14096.lean#L514) · [第 24 条 · 处分对象及认定核对](条文补录14034.lean#L533) · [第 25 条 · 转引依据与办理记录](条文补录14070.lean#L986) · [第 26 条 · 何时开始施行](条文补录14202.lean#L14) |
| [新疆维吾尔自治区环境保护条例](原文/新疆维吾尔自治区环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb) | 67 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1523) · [第 2 条 · 地方制度与区域适用事项](条文补录41401.lean#L534) · [第 3 条 · 地域边界与适用事项比对](条文补录14127.lean#L671) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L912) · [第 5 条 · 制度建设动作核对](条文补录14072.lean#L296) · [第 6 条 · 前件合读与履行义务](条文补录15303.lean#L677) · [第 7 条 · 正向行为及其限定核对](条文补录14115.lean#L556) · [第 8 条 · 机构身份与应办事项记录](条文补录14096.lean#L532) · [第 9 条 · 机构身份与应办事项记录](条文补录14096.lean#L550) · [第 10 条 · 适用语境与履行义务](条文补录14132.lean#L929) · [第 11 条 · 同一义务下的连续要求记录](条文补录14005.lean#L28) · [第 12 条 · 机构身份与应办事项记录](条文补录14096.lean#L568) · [第 13 条 · 机构身份与应办事项记录](条文补录14096.lean#L586) · [14](新疆维吾尔自治区环境保护条例.lean#L11) · [15](新疆维吾尔自治区环境保护条例.lean#L28) · [第 16 条 · 指定主体实际经办的核对](条文补录14082.lean#L1217) · [第 17 条 · 同一义务下的连续要求记录](条文补录14005.lean#L45) · [第 18 条 · 选项和选项分句分别核对](条文补录14141.lean#L508) · [第 19 条 · 适用语境与履行义务](条文补录14132.lean#L946) · [第 20 条 · 同句分段核对义务与义务](条文补录14102.lean#L408) · [第 21 条 · 机构身份与应办事项记录](条文补录14096.lean#L604) · [第 22 条 · 适用语境与履行义务](条文补录14132.lean#L963) · [第 23 条 · 前件合读与履行义务](条文补录15303.lean#L695) · [第 24 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L174) · [第 25 条 · 机构身份与应办事项记录](条文补录14096.lean#L622) · [第 26 条 · 机构身份与应办事项记录](条文补录14096.lean#L640) · [第 27 条 · 前件合读与履行义务](条文补录15303.lean#L713) · [第 28 条 · 机构身份与可选事项记录](条文补录14096.lean#L658) · [第 29 条 · 机构身份与应办事项记录](条文补录14096.lean#L676) · [第 30 条 · 同句分段核对禁止与义务](条文补录14102.lean#L426) · [第 31 条 · 指定主体实际经办的核对](条文补录14082.lean#L1234) · [第 32 条 · 指定主体实际经办的核对](条文补录14082.lean#L1251) · [第 33 条 · 前件合读与履行义务](条文补录15303.lean#L731) · [第 34 条 · 机构身份与应办事项记录](条文补录14096.lean#L694) · [第 35 条 · 前件合读与履行义务](条文补录15303.lean#L749) · [第 36 条 · 同句分段核对禁止与义务](条文补录14102.lean#L444) · [第 37 条 · 规定要求核对](条文补录14135.lean#L52) · [第 38 条 · 义务和义务分句分别核对](条文补录14141.lean#L524) · [第 39 条 · 适用语境与履行义务](条文补录14132.lean#L980) · [第 40 条 · 明列依据与办理记录核对](条文补录14003.lean#L131) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L623) · [第 42 条 · 指定事件之后的办理记录](条文补录14051.lean#L1082) · [第 43 条 · 机构身份与应办事项记录](条文补录14096.lean#L712) · [第 44 条 · 前件合读与履行义务](条文补录15303.lean#L767) · [第 45 条 · 明示义务主体与共同条件](条文补录27201.lean#L198) · [第 46 条 · 机构身份与应办事项记录](条文补录14096.lean#L730) · [第 47 条 · 分句条件义务](条文补录14019.lean#L92) · [第 48 条 · 前件合读与履行义务](条文补录15303.lean#L785) · [第 49 条 · 适用语境与禁止行为](条文补录14132.lean#L997) · [第 50 条 · 适用语境与履行义务](条文补录14132.lean#L1014) · [第 51 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1032) · [第 52 条 · 明示主体的整句履行义务](条文补录14901.lean#L1082) · [第 53 条 · 明示主体的整句履行义务](条文补录14901.lean#L1099) · [第 54 条 · 机构身份与可选事项记录](条文补录14096.lean#L748) · [第 55 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 56 条 · 责令事项及前提核对](条文补录14034.lean#L551) · [第 57 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L198) · [第 58 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L443) · [第 59 条 · 程度条件与前段情形分开核对](条文补录14029.lean#L858) · [第 60 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L48) · [第 61 条 · 处罚条件及认定核对](条文补录14034.lean#L569) · [第 62 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L461) · [第 63 条 · 首项核对列明范围](条文补录17501.lean#L579) · [第 64 条 · 处理依据转引核对](条文补录14034.lean#L587) · [第 65 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1167) · [第 66 条 · 刑事责任分支](条文补录14124.lean#L468) · [第 67 条 · 何时开始施行](条文补录14202.lean#L28) |
| [新疆维吾尔自治区畜禽屠宰管理条例](原文/新疆维吾尔自治区畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983) | 50 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L221) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L924) · [第 4 条 · 明示主体的整句履行义务](条文补录14901.lean#L1116) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L943) · [第 7 条 · 多项原则分项复核](条文补录14059.lean#L71) · [第 8 条 · 指定主体实际经办的核对](条文补录14082.lean#L1268) · [第 9 条 · 首项核对办理要求](条文补录17501.lean#L600) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L621) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L973) · [12](新疆维吾尔自治区畜禽屠宰管理条例.lean#L11) · [第 13 条 · 指定主体实际经办的核对](条文补录14082.lean#L1285) · [第 14 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L215) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L962) · [第 16 条 · 屠宰场所畜禽的检疫与凭证要求](条文补录44602.lean#L7) · [第 17 条 · 前件合读与禁止行为](条文补录15303.lean#L803) · [第 18 条 · 正向行为及其限定核对](条文补录14115.lean#L572) · [第 19 条 · 明示的遵守事项与依据](条文补录25501.lean#L89) · [第 20 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L506) · [第 21 条 · 适用语境与禁止行为](条文补录14132.lean#L1031) · [第 22 条 · 适用语境与禁止行为](条文补录14132.lean#L1048) · [第 23 条 · 前件合读与禁止行为](条文补录15303.lean#L821) · [第 24 条 · 指定主体实际经办的核对](条文补录14082.lean#L1302) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L991) · [第 26 条 · 首项核对明列禁止](条文补录17501.lean#L642) · [第 27 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L192) · [第 28 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L176) · [第 29 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L180) · [第 30 条 · 转引依据与办理记录](条文补录14070.lean#L1002) · [第 31 条 · 地方治理明确措施的记录](条文补录21101.lean#L563) · [第 32 条 · 同句分段核对义务与禁止](条文补录14102.lean#L462) · [第 33 条 · 机构身份与应办事项记录](条文补录14096.lean#L766) · [第 34 条 · 前件合读与履行义务](条文补录15303.lean#L839) · [第 35 条 · 同案两步履行核对](条文补录14064.lean#L10) · [第 36 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L232) · [37](新疆维吾尔自治区畜禽屠宰管理条例.lean#L42) · [第 38 条 · 责令事项及前提核对](条文补录14034.lean#L605) · [第 39 条 · 首项核对列明范围](条文补录17501.lean#L663) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L249) · [第 41 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L266) · [第 42 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L283) · [第 43 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L300) · [第 44 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L317) · [第 45 条 · 条件或办理时点对应的完整前件与禁止分支](条文补录17401.lean#L334) · [第 46 条 · 首项核对列明范围](条文补录17501.lean#L684) · [第 47 条 · 转引依据与办理记录](条文补录14070.lean#L1018) · [第 48 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L41) · [第 49 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 50 条 · 何时开始施行](条文补录14202.lean#L42) |
| [新疆维吾尔自治区矿产资源勘查投入监督管理规定](原文/新疆维吾尔自治区矿产资源勘查投入监督管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999) | 11 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1541) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L686) · [第 3 条 · 机构身份与应办事项记录](条文补录14096.lean#L784) · [第 4 条 · 前件合读与履行义务](条文补录15303.lean#L857) · [第 5 条 · 地方制度涉及的职责范围与受益对象](条文补录39201.lean#L75) · [6](新疆维吾尔自治区矿产资源勘查投入监督管理规定.lean#L11) · [第 7 条 · 择一事由的触发](条文补录14048.lean#L199) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L533) · [9](新疆维吾尔自治区矿产资源勘查投入监督管理规定.lean#L28) · [第 10 条 · 处分对象及认定核对](条文补录14034.lean#L623) · [第 11 条 · 何时开始施行](条文补录14202.lean#L56) |
| [新疆维吾尔自治区矿产资源管理条例](原文/新疆维吾尔自治区矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1559) · [第 2 条 · 适用语境与履行义务](条文补录14132.lean#L1065) · [第 3 条 · 地方制度与区域适用事项](条文补录41401.lean#L551) · [第 4 条 · 并列工作原则逐项记录](条文补录14110.lean#L250) · [第 5 条 · 正向行为及其限定核对](条文补录14115.lean#L588) · [第 6 条 · 转引依据与办理记录](条文补录14070.lean#L1034) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L715) · [第 8 条 · 适用语境与履行义务](条文补录14132.lean#L1082) · [第 9 条 · 职责清单中适用项目的记录](条文补录14048.lean#L216) · [第 10 条 · 行政区域与归属范围](条文补录31601.lean#L62) · [第 11 条 · 指定主体实际经办的核对](条文补录14082.lean#L1319) · [第 12 条 · 表彰和奖励适用对象核对](条文补录14026.lean#L72) · [第 13 条 · 转引依据与办理记录](条文补录14070.lean#L1050) · [第 14 条 · 前件合读与履行义务](条文补录15303.lean#L875) · [第 15 条 · 明列经办方与办理记录](条文补录14002.lean#L252) · [第 16 条 · 适用语境与履行义务](条文补录14820.lean#L11) · [17](新疆维吾尔自治区矿产资源管理条例.lean#L11) · [第 18 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L480) · [第 19 条 · 适用语境与履行义务](条文补录14132.lean#L1099) · [第 20 条 · 分句条件禁止](条文补录14019.lean#L105) · [第 21 条 · 同一义务下的连续要求记录](条文补录14005.lean#L62) · [第 22 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L876) · [第 23 条 · 适用语境与履行义务](条文补录14132.lean#L1116) · [第 24 条 · 逐项要求的履行记录](条文补录14048.lean#L233) · [第 25 条 · 机构身份与应办事项记录](条文补录14096.lean#L802) · [第 26 条 · 转引依据与办理记录](条文补录14070.lean#L1066) · [第 27 条 · 对字限定与同案行为核对](条文补录14021.lean#L101) · [第 28 条 · 处理依据转引核对](条文补录14034.lean#L641) · [第 29 条 · 完整前件与可选分支](条文补录14031.lean#L487) · [第 30 条 · 择一事由的触发](条文补录14048.lean#L250) · [第 31 条 · 指定主体实际经办的核对](条文补录14082.lean#L1336) · [第 32 条 · 完整前件与指定办理分支](条文补录14031.lean#L504) · [第 33 条 · 适用语境与履行义务](条文补录14132.lean#L1133) · [第 34 条 · 明示途径核对](条文补录14018.lean#L103) · [第 35 条 · 主语或事项与履行记录](条文补录14044.lean#L948) · [第 36 条 · 工作措施与目标分列核对](条文补录14106.lean#L1608) · [第 37 条 · 完整引文语境下的履行义务](条文补录17801.lean#L731) · [第 38 条 · 转引依据与办理记录](条文补录14070.lean#L1082) · [第 39 条 · 转引依据与办理记录](条文补录14070.lean#L1098) · [第 40 条 · 并列主体的禁止行为](条文补录14112.lean#L326) · [第 41 条 · 义务和禁令分句分别核对](条文补录14141.lean#L540) · [第 42 条 · 责令事项及前提核对](条文补录14034.lean#L659) · [第 43 条 · 首项核对列明范围](条文补录17501.lean#L705) · [第 44 条 · 处罚条件及认定核对](条文补录14034.lean#L677) · [45](新疆维吾尔自治区矿产资源管理条例.lean#L31) · [第 46 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 47 条 · 完整引文语境下的履行义务](条文补录17801.lean#L749) · [第 48 条 · 适用语境与行使权利](条文补录14132.lean#L1150) · [第 49 条 · 何时开始施行](条文补录14202.lean#L73) |
| [新疆维吾尔自治区社会信用条例](原文/新疆维吾尔自治区社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1577) · [第 2 条 · 完整前件与适用依据分支](条文补录14031.lean#L521) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L426) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L1167) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L78) · [第 7 条 · 适用语境与履行义务](条文补录14132.lean#L1184) · [第 8 条 · 政策表述与事项](条文补录14108.lean#L83) · [第 9 条 · 工作措施与目标分列核对](条文补录14106.lean#L1627) · [第 10 条 · 机构身份与应办事项记录](条文补录14096.lean#L820) · [第 11 条 · 适用语境与履行义务](条文补录14132.lean#L1201) · [第 12 条 · 推进职责核对](条文补录14104.lean#L117) · [第 13 条 · 机构身份与应办事项记录](条文补录14096.lean#L838) · [第 14 条 · 机构身份与应办事项记录](条文补录14096.lean#L856) · [第 15 条 · 同句分段核对义务与义务](条文补录14102.lean#L498) · [第 16 条 · 机构身份与应办事项记录](条文补录14096.lean#L874) · [第 17 条 · 政策表述与事项](条文补录14108.lean#L97) · [第 18 条 · 列明手段与对应事项核对](条文补录14067.lean#L56) · [第 19 条 · 正向行为及其限定核对](条文补录14115.lean#L604) · [20](新疆维吾尔自治区社会信用条例.lean#L11) · [第 21 条 · 机构身份与应办事项记录](条文补录14096.lean#L892) · [第 22 条 · 机构身份与应办事项记录](条文补录14096.lean#L910) · [第 23 条 · 适用语境与履行义务](条文补录14132.lean#L1218) · [第 24 条 · 完整前件与适用依据分支](条文补录14031.lean#L538) · [第 25 条 · 适用语境与选择办理](条文补录14132.lean#L1235) · [第 26 条 · 同一义务下的连续要求记录](条文补录14005.lean#L79) · [第 27 条 · 列举前两项分别核对](条文补录14056.lean#L215) · [第 28 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1218) · [第 29 条 · 所据情况和办理记录](条文补录14017.lean#L233) · [第 30 条 · 机构身份与应办事项记录](条文补录14096.lean#L928) · [第 31 条 · 机构身份与应办事项记录](条文补录14096.lean#L946) · [第 32 条 · 机构身份与应办事项记录](条文补录14096.lean#L964) · [第 33 条 · 地方制度涉及的职责范围与受益对象](条文补录39201.lean#L92) · [第 34 条 · 适用语境与履行义务](条文补录14132.lean#L1252) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1235) · [第 36 条 · 工作措施与目标分列核对](条文补录14106.lean#L1646) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1252) · [第 38 条 · 按项核对办理要求](条文补录14061.lean#L556) · [第 39 条 · 单项禁止记录核对](条文补录14016.lean#L192) · [第 40 条 · 转引依据与办理记录](条文补录14070.lean#L1114) · [第 41 条 · 条件与行为同案核对](条文补录14086.lean#L146) · [第 42 条 · 机构身份与应办事项记录](条文补录14096.lean#L982) · [第 43 条 · 适用语境与禁止行为](条文补录14132.lean#L1269) · [第 44 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L351) · [第 45 条 · 完整前件与可选分支](条文补录14031.lean#L555) · [46](新疆维吾尔自治区社会信用条例.lean#L27) · [第 47 条 · 完整前件与应办分支](条文补录14031.lean#L572) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1269) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1286) · [第 50 条 · 转引依据与办理记录](条文补录14070.lean#L1130) · [第 51 条 · 何时开始施行](条文补录14202.lean#L90) |
| [新疆维吾尔自治区社会科学普及条例](原文/新疆维吾尔自治区社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1595) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录14139.lean#L131) · [第 3 条 · 适用语境与履行义务](条文补录14132.lean#L1286) · [第 4 条 · 同一义务下的连续要求记录](条文补录14005.lean#L96) · [第 5 条 · 同一事项的多项并列要求](条文补录31901.lean#L38) · [第 6 条 · 转引依据与办理记录](条文补录14070.lean#L1146) · [第 7 条 · 所引规范类别与依据范围](条文补录31701.lean#L234) · [第 8 条 · 列举事项的分项归属](条文补录14048.lean#L267) · [第 9 条 · 活动期间的办理记录](条文补录14051.lean#L1098) · [第 10 条 · 适用语境与履行义务](条文补录14132.lean#L1303) · [第 11 条 · 机构身份与职责记录](条文补录14096.lean#L1000) · [第 12 条 · 机构身份与应办事项记录](条文补录14096.lean#L1018) · [第 13 条 · 义务履行逐份记录核对](条文补录14120.lean#L228) · [第 14 条 · 列举前两项归类核对](条文补录14056.lean#L232) · [第 15 条 · 机构身份与应办事项记录](条文补录14096.lean#L1036) · [第 16 条 · 同一义务下的连续要求记录](条文补录14005.lean#L113) · [第 17 条 · 适用语境与履行义务](条文补录14132.lean#L1320) · [第 18 条 · 机构身份与应办事项记录](条文补录14096.lean#L1054) · [第 19 条 · 适用语境与履行义务](条文补录14132.lean#L1337) · [第 20 条 · 机构身份与应办事项记录](条文补录14096.lean#L1072) · [第 21 条 · 机构身份与应办事项记录](条文补录14096.lean#L1090) · [第 22 条 · 机构身份与应办事项记录](条文补录14096.lean#L1108) · [第 23 条 · 机构身份与应办事项记录](条文补录14096.lean#L1126) · [第 24 条 · 机构身份与应办事项记录](条文补录14096.lean#L1144) · [第 25 条 · 适用语境与履行义务](条文补录14132.lean#L1354) · [第 26 条 · 适用语境与履行义务](条文补录14132.lean#L1371) · [第 27 条 · 适用语境与履行义务](条文补录14132.lean#L1388) · [第 28 条 · 机构身份与应办事项记录](条文补录14096.lean#L1162) · [29](新疆维吾尔自治区社会科学普及条例.lean#L11) · [第 30 条 · 机构身份与应办事项记录](条文补录14096.lean#L1180) · [第 31 条 · 正向行为及其限定核对](条文补录14115.lean#L620) · [第 32 条 · 机构身份与应办事项记录](条文补录14096.lean#L1198) · [第 33 条 · 机构身份与应办事项记录](条文补录14096.lean#L1216) · [第 34 条 · 机构身份与应办事项记录](条文补录14096.lean#L1234) · [第 35 条 · 机构身份与应办事项记录](条文补录14096.lean#L1252) · [第 36 条 · 机构身份与应办事项记录](条文补录14096.lean#L1270) · [37](新疆维吾尔自治区社会科学普及条例.lean#L32) · [第 38 条 · 机构身份与应办事项记录](条文补录14096.lean#L1288) · [第 39 条 · 机构身份与应办事项记录](条文补录14096.lean#L1306) · [第 40 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L96) · [第 41 条 · 刑事责任分支](条文补录14124.lean#L481) · [第 42 条 · 责令事项及前提核对](条文补录14034.lean#L695) · [第 43 条 · 责令事项及前提核对](条文补录14034.lean#L713) · [第 44 条 · 处分对象及认定核对](条文补录14034.lean#L731) · [第 45 条 · 何时开始施行](条文补录14202.lean#L104) |
| [新疆维吾尔自治区禁毒条例](原文/新疆维吾尔自治区禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38) | 56 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L65) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L80) · [第 3 条 · 地方工作方针中的主次和定位](条文补录34502.lean#L60) · [4](新疆维吾尔自治区禁毒条例.lean#L11) · [第 5 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L537) · [第 6 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L232) · [第 7 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L41) · [第 8 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L368) · [第 9 条 · 前件合读与履行义务](条文补录15303.lean#L893) · [第 10 条 · 地方活动月的月份和历法](条文补录31101.lean#L23) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L249) · [12](新疆维吾尔自治区禁毒条例.lean#L28) · [第 13 条 · 行动时效性核对](条文补录14420.lean#L26) · [第 14 条 · 正向行为及其限定核对](条文补录14419.lean#L12) · [第 15 条 · 明示义务主体与共同条件](条文补录27201.lean#L219) · [第 16 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L197) · [第 17 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L7) · [第 18 条 · 直接禁止行为](条文补录14422.lean#L26) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L640) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L911) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L929) · [第 22 条 · 明示办理机关与程序步骤](条文补录29201.lean#L44) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L657) · [第 24 条 · 明示义务主体与共同条件](条文补录27201.lean#L240) · [第 25 条 · 分句前提与独立义务核查](条文补录19701.lean#L113) · [第 26 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L266) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L674) · [第 28 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L198) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L551) · [第 30 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L147) · [第 31 条 · 分句前提与独立义务核查](条文补录19701.lean#L130) · [第 32 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L283) · [第 33 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L164) · [第 34 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L181) · [第 35 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L1009) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L981) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L691) · [第 38 条 · 列举的两种以上主体身份](条文补录31801.lean#L53) · [第 39 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1027) · [第 40 条 · 完整引文语境下的选择办理](条文补录17801.lean#L767) · [第 41 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L208) · [第 42 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L300) · [第 43 条 · 完整引文语境下的选择办理](条文补录17801.lean#L785) · [第 44 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L317) · [第 45 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L568) · [第 46 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L177) · [第 47 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L334) · [第 48 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L351) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L479) · [第 50 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L198) · [第 51 条 · 本法规的违反与遵守](条文补录32601.lean#L22) · [第 52 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L215) · [第 53 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 54 条 · 转引依据与办理记录](条文补录14411.lean#L74) · [第 55 条 · 条文明列的对象与对应事项](条文补录46401.lean#L126) · [第 56 条 · 何时开始施行](条文补录14407.lean#L157) |
| [新疆维吾尔自治区科学技术协会条例](原文/新疆维吾尔自治区科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1613) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L701) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L100) · [第 4 条 · 主语或事项与履行记录](条文补录14044.lean#L966) · [第 5 条 · 适用语境与履行义务](条文补录14132.lean#L1405) · [第 6 条 · 机构身份与应办事项记录](条文补录14096.lean#L1324) · [7](新疆维吾尔自治区科学技术协会条例.lean#L11) · [第 8 条 · 转引依据与办理记录](条文补录14070.lean#L1162) · [第 9 条 · 组织构成及任职来源](条文补录23101.lean#L255) · [第 10 条 · 同一义务下的连续要求记录](条文补录14005.lean#L130) · [第 11 条 · 适用语境与履行义务](条文补录14132.lean#L1422) · [第 12 条 · 前件合读与履行义务](条文补录15303.lean#L947) · [第 13 条 · 正向行为及其限定核对](条文补录14115.lean#L636) · [第 14 条 · 适用语境与履行义务](条文补录14132.lean#L1439) · [第 15 条 · 同一义务下的连续要求记录](条文补录14005.lean#L147) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L965) · [第 17 条 · 同一义务下的连续要求记录](条文补录14005.lean#L164) · [第 18 条 · 适用语境与履行义务](条文补录14132.lean#L1456) · [第 19 条 · 同一义务下的连续要求记录](条文补录14005.lean#L181) · [第 20 条 · 机构身份与应办事项记录](条文补录14096.lean#L1342) · [21](新疆维吾尔自治区科学技术协会条例.lean#L27) · [第 22 条 · 机构身份与应办事项记录](条文补录14096.lean#L1360) · [第 23 条 · 机构身份与应办事项记录](条文补录14096.lean#L1378) · [第 24 条 · 机构身份与应办事项记录](条文补录14096.lean#L1396) · [第 25 条 · 适用语境与履行义务](条文补录14132.lean#L1473) · [第 26 条 · 两类引用要求核对](条文补录14023.lean#L27) · [第 27 条 · 同一义务下的连续要求记录](条文补录14005.lean#L198) · [第 28 条 · 适用语境与禁止行为](条文补录14132.lean#L1490) · [第 29 条 · 刑事责任分支](条文补录14124.lean#L494) · [第 30 条 · 完整引文语境下的选择办理](条文补录17801.lean#L803) · [第 31 条 · 转引依据与办理记录](条文补录14070.lean#L1178) · [第 32 条 · 何时开始施行](条文补录14202.lean#L118) |
| [新疆维吾尔自治区科学技术普及条例](原文/新疆维吾尔自治区科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1631) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L246) · [第 3 条 · 地域边界与适用事项比对](条文补录14127.lean#L716) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L1507) · [第 5 条 · 单独分句中的履行义务](条文补录16401.lean#L569) · [第 6 条 · 工作措施与目标分列核对](条文补录14106.lean#L1665) · [第 7 条 · 表彰奖励适用对象核对](条文补录14026.lean#L87) · [第 8 条 · 机构身份与应办事项记录](条文补录14096.lean#L1414) · [第 9 条 · 机构身份与职责记录](条文补录14096.lean#L1432) · [第 10 条 · 机构身份与职责记录](条文补录14096.lean#L1450) · [第 11 条 · 前件合读与履行义务](条文补录15303.lean#L983) · [第 12 条 · 适用语境与履行义务](条文补录14132.lean#L1524) · [第 13 条 · 机构身份与应办事项记录](条文补录14096.lean#L1468) · [第 14 条 · 机构身份与应办事项记录](条文补录14096.lean#L1486) · [第 15 条 · 正向行为及其限定核对](条文补录14115.lean#L652) · [第 16 条 · 机构身份与应办事项记录](条文补录14096.lean#L1504) · [第 17 条 · 机构身份与应办事项记录](条文补录14096.lean#L1522) · [第 18 条 · 机构身份与应办事项记录](条文补录14096.lean#L1540) · [19](新疆维吾尔自治区科学技术普及条例.lean#L11) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L1001) · [第 21 条 · 机构身份与应办事项记录](条文补录14096.lean#L1558) · [第 22 条 · 同一义务下的连续要求记录](条文补录14005.lean#L215) · [第 23 条 · 机构身份与应办事项记录](条文补录14096.lean#L1576) · [第 24 条 · 两项措施逐项核对](条文补录14106.lean#L1684) · [第 25 条 · 同句分段核对义务与禁止](条文补录14102.lean#L516) · [第 26 条 · 机构身份与应办事项记录](条文补录14096.lean#L1594) · [27](新疆维吾尔自治区科学技术普及条例.lean#L35) · [第 28 条 · 转引依据与办理记录](条文补录14070.lean#L1194) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L587) · [第 30 条 · 刑事责任分支](条文补录14124.lean#L507) · [第 31 条 · 责令事项及前提核对](条文补录14034.lean#L749) · [第 32 条 · 责令事项及前提核对](条文补录14034.lean#L767) · [第 33 条 · 处分对象及认定核对](条文补录14034.lean#L785) · [第 34 条 · 处罚条件及认定核对](条文补录14034.lean#L803) · [第 35 条 · 何时开始施行](条文补录14202.lean#L132) |
| [新疆维吾尔自治区粮食安全保障条例](原文/新疆维吾尔自治区粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda) | 56 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1649) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L235) · [第 3 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L198) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L1541) · [第 5 条 · 机构身份与职责记录](条文补录14096.lean#L1612) · [第 6 条 · 机构身份与应办事项记录](条文补录14096.lean#L1630) · [第 7 条 · 机构身份与应办事项记录](条文补录14096.lean#L1648) · [第 8 条 · 机构身份与应办事项记录](条文补录14096.lean#L1666) · [第 9 条 · 适用语境与履行义务](条文补录14132.lean#L1558) · [第 10 条 · 机构身份与应办事项记录](条文补录14096.lean#L1684) · [第 11 条 · 机构身份与应办事项记录](条文补录14096.lean#L1702) · [第 12 条 · 机构身份与应办事项记录](条文补录14096.lean#L1720) · [第 13 条 · 加强工作力度核对](条文补录14104.lean#L130) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L599) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L1133) · [第 16 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L630) · [第 17 条 · 适用语境与履行义务](条文补录14132.lean#L1575) · [第 18 条 · 机构身份与应办事项记录](条文补录14096.lean#L1738) · [第 19 条 · 列明手段与对应事项核对](条文补录14067.lean#L71) · [第 20 条 · 同一义务下的连续要求记录](条文补录14005.lean#L232) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L1055) · [第 22 条 · 机构身份与应办事项记录](条文补录14096.lean#L1756) · [23](新疆维吾尔自治区粮食安全保障条例.lean#L11) · [第 24 条 · 机构身份与应办事项记录](条文补录14096.lean#L1774) · [第 25 条 · 机构身份与应办事项记录](条文补录14096.lean#L1792) · [第 26 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1049) · [27](新疆维吾尔自治区粮食安全保障条例.lean#L30) · [第 28 条 · 并列主体的禁止行为](条文补录14112.lean#L341) · [第 29 条 · 机构身份与应办事项记录](条文补录14097.lean#L10) · [第 30 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L534) · [第 31 条 · 机构身份与应办事项记录](条文补录14097.lean#L28) · [第 32 条 · 机构身份与应办事项记录](条文补录14097.lean#L46) · [第 33 条 · 机构身份与应办事项记录](条文补录14097.lean#L64) · [第 34 条 · 机构身份与应办事项记录](条文补录14097.lean#L82) · [第 35 条 · 同句分段核对义务与义务](条文补录14102.lean#L552) · [第 36 条 · 逐项禁止与行为发生核对](条文补录14085.lean#L123) · [第 37 条 · 建立与健全事项](条文补录14077.lean#L77) · [第 38 条 · 县级以上职责](条文补录14117.lean#L27) · [第 39 条 · 机构身份与应办事项记录](条文补录14097.lean#L100) · [第 40 条 · 机构身份与应办事项记录](条文补录14097.lean#L118) · [第 41 条 · 同句分段核对义务与禁止](条文补录14102.lean#L570) · [第 42 条 · 正向行为及其限定核对](条文补录14115.lean#L668) · [第 43 条 · 首项明确行为的履行义务](条文补录18401.lean#L725) · [第 44 条 · 转引依据与办理记录](条文补录14070.lean#L1210) · [第 45 条 · 机构身份与应办事项记录](条文补录14097.lean#L136) · [第 46 条 · 并列分句核对权利与义务](条文补录16501.lean#L66) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L1150) · [第 48 条 · 前件合读与履行义务](条文补录15303.lean#L1073) · [第 49 条 · 前件合读与履行义务](条文补录15303.lean#L1091) · [第 50 条 · 明示主体的整句履行义务](条文补录14901.lean#L1167) · [第 51 条 · 机构身份与应办事项记录](条文补录14097.lean#L154) · [第 52 条 · 刑事责任分支](条文补录14124.lean#L520) · [第 53 条 · 刑事责任分支](条文补录14124.lean#L533) · [第 54 条 · 处理依据转引核对](条文补录14034.lean#L821) · [第 55 条 · 直接适用与事项核对](条文补录14013.lean#L179) · [第 56 条 · 何时开始施行](条文补录14202.lean#L160) |
| [新疆维吾尔自治区红十字会条例](原文/新疆维吾尔自治区红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c) | 15 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1667) · [第 2 条 · 机构身份与应办事项记录](条文补录14097.lean#L172) · [第 3 条 · 适用语境与履行义务](条文补录14132.lean#L1592) · [第 4 条 · 前件合读与履行义务](条文补录15303.lean#L1109) · [第 5 条 · 机构身份与应办事项记录](条文补录14097.lean#L190) · [第 6 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L368) · [第 7 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L385) · [第 8 条 · 明示义务主体与共同条件](条文补录27201.lean#L282) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1045) · [第 10 条 · 工作措施与目标分列核对](条文补录14106.lean#L1703) · [第 11 条 · 前件合读与选择办理](条文补录15303.lean#L1127) · [12](新疆维吾尔自治区红十字会条例.lean#L11) · [13](新疆维吾尔自治区红十字会条例.lean#L28) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1019) · [第 15 条 · 何时开始施行](条文补录14202.lean#L174) |
| [新疆维吾尔自治区统计管理条例](原文/新疆维吾尔自治区统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1685) · [第 2 条 · 完整引文语境下的履行义务](条文补录17801.lean#L821) · [第 3 条 · 机构身份与职责记录](条文补录14097.lean#L208) · [第 4 条 · 县级以上机关的属地与职能](条文补录31401.lean#L153) · [5](新疆维吾尔自治区统计管理条例.lean#L11) · [第 6 条 · 同句分段核对义务与义务](条文补录14102.lean#L588) · [第 7 条 · 办理程度核对](条文补录14116.lean#L52) · [第 8 条 · 适用语境与禁止行为](条文补录14132.lean#L1609) · [第 9 条 · 机构身份与应办事项记录](条文补录14097.lean#L226) · [第 10 条 · 机构身份与应办事项记录](条文补录14097.lean#L244) · [11](新疆维吾尔自治区统计管理条例.lean#L32) · [第 12 条 · 适用语境与行使权利](条文补录14132.lean#L1626) · [第 13 条 · 指定主体实际经办的核对](条文补录14082.lean#L1353) · [第 14 条 · 单项禁止记录核对](条文补录14803.lean#L12) · [第 15 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L606) · [第 16 条 · 完整前件与应办分支](条文补录14031.lean#L589) · [第 17 条 · 首项明确行为的行使权利](条文补录18401.lean#L742) · [第 18 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L146) · [第 19 条 · 并列主体的权利行使](条文补录14112.lean#L356) · [第 20 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L385) · [第 21 条 · 条件与规范方向核对](条文补录14049.lean#L86) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L497) · [第 23 条 · 完整前件与指定办理分支](条文补录14031.lean#L606) · [第 24 条 · 刑事责任分支](条文补录14124.lean#L546) · [第 25 条 · 责令事项及前提核对](条文补录14034.lean#L839) · [第 26 条 · 责令事项及前提核对](条文补录14034.lean#L857) · [第 27 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L232) · [第 28 条 · 指定主体实际经办的核对](条文补录14082.lean#L1370) · [第 29 条 · 何时开始施行](条文补录14202.lean#L191) |
| [新疆维吾尔自治区维吾尔木卡姆艺术保护条例](原文/新疆维吾尔自治区维吾尔木卡姆艺术保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2) | 26 | [第 1 条 · 地方分句所引依据的类别与衔接方式](条文补录32720.lean#L30) · [第 2 条 · 本地术语明示范围的正向核对](条文补录32710.lean#L34) · [第 3 条 · 原列首项的适用要件与按项核对列明范围](条文补录32708.lean#L54) · [第 4 条 · 明示工作方针与并列要求](条文补录32733.lean#L12) · [第 5 条 · 条文主体的义务与禁止类型](条文补录32725.lean#L88) · [第 6 条 · 明示办理主体与职责范围](条文补录32739.lean#L30) · [第 7 条 · 指定领域的行政办理机关与行为](条文补录32703.lean#L41) · [第 8 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L129) · [第 9 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L308) · [第 10 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L144) · [第 11 条 · 明示鼓励分句的参与记录](条文补录32726.lean#L101) · [第 12 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L331) · [第 13 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L159) · [第 14 条 · 整句前提与履行义务](条文补录32734.lean#L28) · [15](新疆维吾尔自治区维吾尔木卡姆艺术保护条例.lean#L11) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录32707.lean#L28) · [第 17 条 · 明示鼓励分句的参与记录](条文补录32726.lean#L124) · [第 18 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L174) · [第 19 条 · 地方分句所列主体与事项类别](条文补录32729.lean#L29) · [第 20 条 · 明示应办分句的履行与缺失](条文补录32721.lean#L354) · [21](新疆维吾尔自治区维吾尔木卡姆艺术保护条例.lean#L26) · [第 22 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L189) · [第 23 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L204) · [第 24 条 · 部门的职能领域与原文称谓](条文补录32702.lean#L219) · [第 25 条 · 明示责任条件和处理类别](条文补录32715.lean#L72) · [第 26 条 · 何时开始施行](条文补录32705.lean#L56) |
| [新疆维吾尔自治区网络文明建设条例](原文/新疆维吾尔自治区网络文明建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0) | 33 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L155) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L731) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1038) · [第 4 条 · 适用语境与履行义务](条文补录14132.lean#L1643) · [第 5 条 · 工作措施与目标分列核对](条文补录14106.lean#L1722) · [第 6 条 · 指定主体实际经办的核对](条文补录14082.lean#L1387) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L262) · [第 8 条 · 同一义务下的连续要求记录](条文补录14005.lean#L249) · [第 9 条 · 按项核对政策支持](条文补录14061.lean#L573) · [第 10 条 · 首项核对政策支持](条文补录17501.lean#L726) · [11](新疆维吾尔自治区网络文明建设条例.lean#L11) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L605) · [第 13 条 · 机构身份与应办事项记录](条文补录14097.lean#L280) · [第 14 条 · 机构身份与应办事项记录](条文补录14097.lean#L298) · [第 15 条 · 机构身份与应办事项记录](条文补录14097.lean#L316) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L1184) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L829) · [第 18 条 · 机构身份与应办事项记录](条文补录14097.lean#L334) · [第 19 条 · 机构身份与应办事项记录](条文补录14097.lean#L352) · [第 20 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L624) · [21](新疆维吾尔自治区网络文明建设条例.lean#L27) · [第 22 条 · 正向行为及其限定核对](条文补录14115.lean#L684) · [第 23 条 · 同一义务下的连续要求记录](条文补录14005.lean#L266) · [第 24 条 · 加强工作力度核对](条文补录14104.lean#L143) · [第 25 条 · 机构身份与应办事项记录](条文补录14097.lean#L370) · [第 26 条 · 逐项履行和适用性核对](条文补录14085.lean#L142) · [第 27 条 · 工作措施与目标分列核对](条文补录14106.lean#L1741) · [第 28 条 · 加强工作力度核对](条文补录14104.lean#L156) · [第 29 条 · 同句分段核对义务与可选行为](条文补录14102.lean#L642) · [第 30 条 · 责令改正事项核对](条文补录14035.lean#L101) · [第 31 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L515) · [第 32 条 · 转引依据与办理记录](条文补录14070.lean#L1226) · [第 33 条 · 何时开始施行](条文补录14202.lean#L208) |
| [新疆维吾尔自治区老年人权益保障条例](原文/新疆维吾尔自治区老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1703) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L444) · [第 3 条 · 地域边界与适用事项比对](条文补录14127.lean#L746) · [第 4 条 · 并列工作原则逐项记录](条文补录14110.lean#L267) · [第 5 条 · 机构身份与应办事项记录](条文补录14097.lean#L388) · [第 6 条 · 工作措施与目标分列核对](条文补录14106.lean#L1760) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L406) · [第 8 条 · 同一义务下的连续要求记录](条文补录14005.lean#L283) · [第 9 条 · 机构身份与应办事项记录](条文补录14097.lean#L424) · [第 10 条 · 适用语境与履行义务](条文补录14820.lean#L28) · [第 11 条 · 工作措施与目标分列核对](条文补录14106.lean#L1779) · [第 12 条 · 同一义务下的连续要求记录](条文补录14005.lean#L300) · [第 13 条 · 适用语境与履行义务](条文补录14132.lean#L1660) · [14](新疆维吾尔自治区老年人权益保障条例.lean#L11) · [第 15 条 · 适用语境与禁止行为](条文补录14132.lean#L1677) · [第 16 条 · 办理场合下的义务记录](条文补录14050.lean#L285) · [第 17 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 18 条 · 行动合法性核对](条文补录14116.lean#L65) · [第 19 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L660) · [第 20 条 · 两项禁止](条文补录14019.lean#L118) · [第 21 条 · 指定主体实际经办的核对](条文补录14082.lean#L1404) · [第 22 条 · 机构身份与应办事项记录](条文补录14097.lean#L442) · [第 23 条 · 适用语境与选择办理](条文补录14132.lean#L1694) · [24](新疆维吾尔自治区老年人权益保障条例.lean#L32) · [第 25 条 · 机构身份与应办事项记录](条文补录14097.lean#L460) · [第 26 条 · 政策表述与事项](条文补录14108.lean#L111) · [第 27 条 · 机构身份与应办事项记录](条文补录14097.lean#L478) · [第 28 条 · 机构身份与应办事项记录](条文补录14097.lean#L496) · [第 29 条 · 机构身份与应办事项记录](条文补录14097.lean#L514) · [第 30 条 · 机构身份与可选事项记录](条文补录14097.lean#L532) · [第 31 条 · 机构身份与应办事项记录](条文补录14097.lean#L550) · [第 32 条 · 机构身份与应办事项记录](条文补录14097.lean#L568) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L1201) · [第 34 条 · 适用语境与履行义务](条文补录14133.lean#L11) · [第 35 条 · 前件合读与履行义务](条文补录15303.lean#L1145) · [第 36 条 · 机构身份与应办事项记录](条文补录14097.lean#L586) · [第 37 条 · 机构身份与应办事项记录](条文补录14097.lean#L604) · [第 38 条 · 机构身份与应办事项记录](条文补录14097.lean#L622) · [第 39 条 · 机构身份与应办事项记录](条文补录14097.lean#L640) · [第 40 条 · 两项措施逐项核对](条文补录14106.lean#L1798) · [第 41 条 · 机构身份与应办事项记录](条文补录14097.lean#L658) · [第 42 条 · 机构身份与应办事项记录](条文补录14097.lean#L676) · [第 43 条 · 后续条件和初始情形分开核对](条文补录14029.lean#L894) · [第 44 条 · 责令事项及前提核对](条文补录14034.lean#L875) · [第 45 条 · 处分对象及认定核对](条文补录14034.lean#L893) · [第 46 条 · 转引依据与办理记录](条文补录14070.lean#L1242) · [第 47 条 · 何时开始施行](条文补录14202.lean#L222) |
| [新疆维吾尔自治区职工代表大会条例](原文/新疆维吾尔自治区职工代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1721) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L761) · [第 3 条 · 机构身份与应办事项记录](条文补录14097.lean#L694) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1057) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L848) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L122) · [第 7 条 · 指定主体实际经办的核对](条文补录14082.lean#L1421) · [第 8 条 · 机构身份与应办事项记录](条文补录14097.lean#L712) · [第 9 条 · 适用语境与履行义务](条文补录14133.lean#L28) · [第 10 条 · 列举事项的分项归属](条文补录14048.lean#L284) · [第 11 条 · 列举事项的分项归属](条文补录14048.lean#L301) · [第 12 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L121) · [第 13 条 · 参照依据与可比性记录](条文补录14070.lean#L1258) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 15 条 · 同句分段核对禁止与义务](条文补录14102.lean#L678) · [第 16 条 · 适用语境与履行义务](条文补录14133.lean#L45) · [17](新疆维吾尔自治区职工代表大会条例.lean#L11) · [第 18 条 · 指定主体实际经办的核对](条文补录14082.lean#L1438) · [第 19 条 · 适用语境与履行义务](条文补录14133.lean#L62) · [第 20 条 · 列举事项的分项归属](条文补录14048.lean#L318) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1303) · [第 22 条 · 权利行使正反记录核对](条文补录14028.lean#L152) · [第 23 条 · 适用语境与禁止行为](条文补录14820.lean#L45) · [第 24 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L84) · [第 25 条 · 指定主体实际经办的核对](条文补录14082.lean#L1455) · [第 26 条 · 参照依据与可比性记录](条文补录14070.lean#L1274) · [第 27 条 · 指定主体实际经办的核对](条文补录14082.lean#L1472) · [第 28 条 · 可选行为记录](条文补录14099.lean#L183) · [第 29 条 · 机构身份与应办事项记录](条文补录14097.lean#L730) · [30](新疆维吾尔自治区职工代表大会条例.lean#L33) · [第 31 条 · 适用语境与履行义务](条文补录14133.lean#L79) · [第 32 条 · 指定主体实际经办的核对](条文补录14082.lean#L1489) · [第 33 条 · 职责清单中适用项目的记录](条文补录14048.lean#L335) · [第 34 条 · 适用语境与履行义务](条文补录14133.lean#L96) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1320) · [第 36 条 · 刑事责任分支](条文补录14124.lean#L559) · [第 37 条 · 适用语境与履行义务](条文补录14133.lean#L113) · [第 38 条 · 条件与行为同案核对](条文补录14086.lean#L161) · [第 39 条 · 参照依据与可比性记录](条文补录14070.lean#L1290) · [第 40 条 · 转引依据与办理记录](条文补录14070.lean#L1306) · [第 41 条 · 参照依据与可比性记录](条文补录14070.lean#L1322) · [第 42 条 · 何时开始施行](条文补录14202.lean#L236) |
| [新疆维吾尔自治区艾滋病防治条例](原文/新疆维吾尔自治区艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6) | 55 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L776) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1076) · [第 4 条 · 工作措施与目标分列核对](条文补录14106.lean#L1817) · [5](新疆维吾尔自治区艾滋病防治条例.lean#L11) · [第 6 条 · 适用语境与履行义务](条文补录14133.lean#L130) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L748) · [8](新疆维吾尔自治区艾滋病防治条例.lean#L35) · [第 9 条 · 机构身份与应办事项记录](条文补录14097.lean#L766) · [第 10 条 · 前件合读与履行义务](条文补录15303.lean#L1163) · [第 11 条 · 明示义务主体与共同条件](条文补录27201.lean#L303) · [第 12 条 · 适用语境与履行义务](条文补录14133.lean#L147) · [第 13 条 · 适用语境与履行义务](条文补录14133.lean#L164) · [第 14 条 · 前件合读与履行义务](条文补录15303.lean#L1181) · [第 15 条 · 机构身份与应办事项记录](条文补录14097.lean#L784) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L1199) · [第 17 条 · 机构身份与应办事项记录](条文补录14097.lean#L802) · [第 18 条 · 主语或事项与履行记录](条文补录14809.lean#L48) · [第 19 条 · 机构身份与应办事项记录](条文补录14097.lean#L820) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L1217) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L1235) · [第 22 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L219) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L623) · [第 24 条 · 前件合读与履行义务](条文补录15303.lean#L1253) · [第 25 条 · 前件合读与履行义务](条文补录15303.lean#L1271) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L641) · [第 27 条 · 前件合读与履行义务](条文补录15303.lean#L1289) · [第 28 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L661) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L218) · [第 30 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L219) · [第 31 条 · 义务中的两个备选分支](条文补录14816.lean#L30) · [第 32 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L240) · [第 33 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L402) · [第 34 条 · 明示的遵守事项与依据](条文补录25501.lean#L105) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L659) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L759) · [第 37 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L216) · [第 38 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L692) · [第 39 条 · 首项明确行为的履行义务](条文补录18401.lean#L776) · [第 40 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L75) · [第 41 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L197) · [第 42 条 · 前件合读与履行义务](条文补录15303.lean#L1307) · [第 43 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L723) · [第 44 条 · 前件合读与履行义务](条文补录15303.lean#L1325) · [第 45 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L76) · [第 46 条 · 刑事责任分支](条文补录14124.lean#L572) · [第 47 条 · 首项核对列明范围](条文补录17501.lean#L747) · [第 48 条 · 刑事责任分支](条文补录14124.lean#L585) · [第 49 条 · 所引规范类别与依据范围](条文补录31701.lean#L249) · [第 50 条 · 条款指定单位与人员的关系](条文补录32903.lean#L61) · [第 51 条 · 依法办理主体核对](条文补录14052.lean#L12) · [第 52 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 53 条 · 损害赔偿的分支记录](条文补录19101.lean#L64) · [第 54 条 · 追责前提及认定核对](条文补录14034.lean#L911) · [第 55 条 · 何时开始施行](条文补录14202.lean#L250) |
| [新疆维吾尔自治区行政执法监督条例](原文/新疆维吾尔自治区行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1739) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L791) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L462) · [第 4 条 · 同一义务下的连续要求记录](条文补录14005.lean#L317) · [第 5 条 · 机构身份与应办事项记录](条文补录14097.lean#L838) · [第 6 条 · 机构身份与应办事项记录](条文补录14097.lean#L856) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L874) · [第 8 条 · 转引依据与办理记录](条文补录14070.lean#L1338) · [第 9 条 · 机构身份与职责记录](条文补录14097.lean#L892) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L262) · [第 11 条 · 完整前件与适用依据分支](条文补录14031.lean#L623) · [12](新疆维吾尔自治区行政执法监督条例.lean#L11) · [第 13 条 · 实际情况和需要核对](条文补录14003.lean#L146) · [第 14 条 · 实际情况和需要核对](条文补录14003.lean#L161) · [第 15 条 · 行政执法监督事项的明示范围](条文补录37303.lean#L6) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1337) · [第 17 条 · 列举前两项归类核对](条文补录14056.lean#L249) · [第 18 条 · 列举事项的分项归属](条文补录14048.lean#L352) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1066) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1083) · [第 21 条 · 机构身份与应办事项记录](条文补录14097.lean#L910) · [第 22 条 · 机构身份与应办事项记录](条文补录14097.lean#L928) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1100) · [第 24 条 · 适用语境与禁止行为](条文补录14133.lean#L181) · [第 25 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L912) · [第 26 条 · 完整前件与可选分支](条文补录14031.lean#L640) · [第 27 条 · 列举情形择一核对](条文补录14011.lean#L375) · [28](新疆维吾尔自治区行政执法监督条例.lean#L27) · [第 29 条 · 指定主体实际经办的核对](条文补录14082.lean#L1506) · [第 30 条 · 机构身份与应办事项记录](条文补录14097.lean#L946) · [第 31 条 · 适用语境与履行义务](条文补录14133.lean#L198) · [第 32 条 · 适用语境与履行义务](条文补录14133.lean#L215) · [第 33 条 · 适用语境与履行义务](条文补录14133.lean#L232) · [第 34 条 · 列举行为择一核对](条文补录14011.lean#L389) · [第 35 条 · 刑事责任分支](条文补录14124.lean#L598) · [第 36 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L402) · [第 37 条 · 转引依据与办理记录](条文补录14070.lean#L1354) · [第 38 条 · 转引依据与办理记录](条文补录14070.lean#L1370) · [第 39 条 · 何时开始施行](条文补录14202.lean#L264) |
| [新疆维吾尔自治区街道人大工作条例](原文/新疆维吾尔自治区街道人大工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2) | 12 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1757) · [第 2 条 · 完整引文语境下的选择办理](条文补录17801.lean#L839) · [第 3 条 · 监督主体与受监督对象](条文补录23201.lean#L71) · [4](新疆维吾尔自治区街道人大工作条例.lean#L11) · [第 5 条 · 职责清单中适用项目的记录](条文补录14048.lean#L369) · [第 6 条 · 机构身份与应办事项记录](条文补录14097.lean#L964) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L982) · [第 8 条 · 机构身份与应办事项记录](条文补录14097.lean#L1000) · [第 9 条 · 机构身份与应办事项记录](条文补录14097.lean#L1018) · [第 10 条 · 正向行为及其限定核对](条文补录14115.lean#L700) · [11](新疆维吾尔自治区街道人大工作条例.lean#L32) · [第 12 条 · 何时开始施行](条文补录14202.lean#L278) |
| [新疆维吾尔自治区警务辅助人员管理条例](原文/新疆维吾尔自治区警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85) | 49 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L249) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L264) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1095) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L1218) · [第 6 条 · 明示公共机构与工作事项核对](条文补录15003.lean#L28) · [第 7 条 · 前件合读与履行义务](条文补录15303.lean#L1343) · [第 8 条 · 明确转引的办理依据及事项](条文补录21601.lean#L90) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L1235) · [第 10 条 · 前件合读与禁止行为](条文补录15303.lean#L1361) · [第 11 条 · 前件合读与履行义务](条文补录15303.lean#L1379) · [第 12 条 · 监督主体与受监督对象](条文补录23201.lean#L92) · [第 13 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1117) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1134) · [第 15 条 · 适用语境与选择办理](条文补录14424.lean#L232) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1151) · [17](新疆维吾尔自治区警务辅助人员管理条例.lean#L11) · [第 18 条 · 适用语境与履行义务](条文补录14424.lean#L249) · [第 19 条 · 前件合读与履行义务](条文补录15303.lean#L1397) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L857) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1354) · [第 22 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L215) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1168) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L198) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L1252) · [第 26 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L99) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L1269) · [第 28 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L283) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L422) · [第 30 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L300) · [第 31 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L79) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L1286) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L1303) · [第 34 条 · 前件合读与履行义务](条文补录15303.lean#L1415) · [第 35 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L96) · [第 36 条 · 前件合读与履行义务](条文补录15303.lean#L1433) · [第 37 条 · 适用语境与履行义务](条文补录14424.lean#L266) · [第 38 条 · 前件合读与选择办理](条文补录15303.lean#L1451) · [第 39 条 · 前件合读与履行义务](条文补录15303.lean#L1469) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L1320) · [第 41 条 · 机构身份与应办事项记录](条文补录14414.lean#L82) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L1337) · [43](新疆维吾尔自治区警务辅助人员管理条例.lean#L27) · [第 44 条 · 刑事责任分支](条文补录14421.lean#L39) · [第 45 条 · 刑事责任分支](条文补录14421.lean#L52) · [第 46 条 · 刑事责任分支](条文补录14421.lean#L65) · [第 47 条 · 转引依据与办理记录](条文补录14411.lean#L90) · [第 48 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 49 条 · 何时开始施行](条文补录14407.lean#L171) |
| [新疆维吾尔自治区计量监督管理条例](原文/新疆维吾尔自治区计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd) | 19 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1775) · [第 2 条 · 并列主体的行为义务](条文补录14112.lean#L371) · [第 3 条 · 指定主体实际经办的核对](条文补录14082.lean#L1523) · [第 4 条 · 机构身份与应办事项记录](条文补录14097.lean#L1036) · [第 5 条 · 转引依据与办理记录](条文补录14070.lean#L1386) · [第 6 条 · 并列主体的行为义务](条文补录14112.lean#L386) · [7](新疆维吾尔自治区计量监督管理条例.lean#L11) · [第 8 条 · 按明文援引核对办理](条文补录14122.lean#L31) · [第 9 条 · 适用语境与履行义务](条文补录14133.lean#L249) · [第 10 条 · 同句分段核对义务与义务](条文补录14102.lean#L696) · [第 11 条 · 适用语境与履行义务](条文补录14133.lean#L266) · [第 12 条 · 明示必要前提与行为顺序](条文补录23301.lean#L56) · [第 13 条 · 明列经办方与办理记录](条文补录14002.lean#L267) · [第 14 条 · 机构身份与应办事项记录](条文补录14097.lean#L1054) · [15](新疆维吾尔自治区计量监督管理条例.lean#L29) · [第 16 条 · 处分对象与直接责任核对](条文补录14038.lean#L235) · [第 17 条 · 转引依据与办理记录](条文补录14070.lean#L1402) · [第 18 条 · 行政区域与归属范围](条文补录31601.lean#L98) · [第 19 条 · 何时开始施行](条文补录14202.lean#L295) |
| [新疆维吾尔自治区质量促进条例](原文/新疆维吾尔自治区质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14045.lean#L1793) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L806) · [第 3 条 · 并列工作原则逐项记录](条文补录14110.lean#L284) · [4](新疆维吾尔自治区质量促进条例.lean#L11) · [第 5 条 · 机构身份与职责记录](条文补录14097.lean#L1072) · [第 6 条 · 按项核对办理要求](条文补录14061.lean#L590) · [第 7 条 · 机构身份与应办事项记录](条文补录14097.lean#L1090) · [第 8 条 · 工作措施与目标分列核对](条文补录14106.lean#L1836) · [第 9 条 · 工作措施与目标分列核对](条文补录14106.lean#L1855) · [第 10 条 · 机构身份与应办事项记录](条文补录14097.lean#L1108) · [第 11 条 · 机构身份与应办事项记录](条文补录14097.lean#L1126) · [第 12 条 · 正向行为及其限定核对](条文补录14115.lean#L716) · [第 13 条 · 工作措施与目标分列核对](条文补录14106.lean#L1874) · [第 14 条 · 指定主体实际经办的核对](条文补录14082.lean#L1540) · [第 15 条 · 工作措施与目标分列核对](条文补录14106.lean#L1893) · [第 16 条 · 机构身份与应办事项记录](条文补录14097.lean#L1144) · [第 17 条 · 机构身份与应办事项记录](条文补录14097.lean#L1162) · [第 18 条 · 机构身份与应办事项记录](条文补录14097.lean#L1180) · [第 19 条 · 工作措施与目标分列核对](条文补录14107.lean#L12) · [第 20 条 · 机构身份与应办事项记录](条文补录14097.lean#L1198) · [第 21 条 · 机构身份与应办事项记录](条文补录14097.lean#L1216) · [第 22 条 · 工作措施与目标分列核对](条文补录14107.lean#L31) · [第 23 条 · 机构身份与应办事项记录](条文补录14097.lean#L1234) · [第 24 条 · 支持职责核对](条文补录14104.lean#L169) · [第 25 条 · 机构身份与应办事项记录](条文补录14097.lean#L1252) · [第 26 条 · 机构身份与应办事项记录](条文补录14097.lean#L1270) · [第 27 条 · 机构身份与应办事项记录](条文补录14097.lean#L1288) · [第 28 条 · 机构身份与应办事项记录](条文补录14097.lean#L1306) · [29](新疆维吾尔自治区质量促进条例.lean#L26) · [第 30 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L419) · [第 31 条 · 机构身份与应办事项记录](条文补录14097.lean#L1324) · [第 32 条 · 机构身份与应办事项记录](条文补录14097.lean#L1342) · [第 33 条 · 适用语境与履行义务](条文补录14133.lean#L283) · [第 34 条 · 何时开始施行](条文补录14202.lean#L309) |
| [新疆维吾尔自治区边境管理条例](原文/新疆维吾尔自治区边境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L11) · [第 2 条 · 主语或事项与履行记录](条文补录14044.lean#L985) · [第 3 条 · 同一义务下的连续要求记录](条文补录14005.lean#L334) · [第 4 条 · 适用语境与履行义务](条文补录14133.lean#L300) · [5](新疆维吾尔自治区边境管理条例.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录14082.lean#L1557) · [第 7 条 · 适用语境与履行义务](条文补录14133.lean#L317) · [第 8 条 · 同句分段核对义务与禁止](条文补录14817.lean#L30) · [第 9 条 · 转引依据与办理记录](条文补录14070.lean#L1418) · [10](新疆维吾尔自治区边境管理条例.lean#L25) · [第 11 条 · 组织实施主体](条文补录14037.lean#L38) · [第 12 条 · 同一义务下的连续要求记录](条文补录14005.lean#L351) · [第 13 条 · 参照依据与可比性记录](条文补录14070.lean#L1434) · [第 14 条 · 适用语境与履行义务](条文补录14133.lean#L334) · [第 15 条 · 行为限制对象与共同例外](条文补录27201.lean#L324) · [第 16 条 · 适用语境与禁止行为](条文补录14133.lean#L351) · [第 17 条 · 明确转引的办理依据及事项](条文补录21601.lean#L106) · [第 18 条 · 职责主体与前置条件](条文补录19601.lean#L29) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1371) · [第 20 条 · 适用语境与禁止行为](条文补录14133.lean#L368) · [第 21 条 · 列举情形择一核对](条文补录14011.lean#L403) · [第 22 条 · 列举禁令的行为命中](条文补录14048.lean#L386) · [第 23 条 · 前件合读与选择办理](条文补录15303.lean#L1487) · [第 24 条 · 完整前件与应办分支](条文补录14031.lean#L657) · [第 25 条 · 前件合读与履行义务](条文补录15303.lean#L1505) · [第 26 条 · 前件合读与履行义务](条文补录15303.lean#L1523) · [第 27 条 · 直接禁止行为](条文补录14126.lean#L130) · [第 28 条 · 前件合读与履行义务](条文补录15303.lean#L1541) · [第 29 条 · 前件合读与履行义务](条文补录15303.lean#L1559) · [第 30 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L875) · [第 31 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L117) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L533) · [第 33 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L419) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1388) · [第 35 条 · 处罚条件及认定核对](条文补录14034.lean#L929) · [第 36 条 · 首项核对列明范围](条文补录17501.lean#L768) · [第 37 条 · 首项核对列明范围](条文补录17501.lean#L789) · [第 38 条 · 处分对象及认定核对](条文补录14034.lean#L947) · [第 39 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 40 条 · 完整引文语境下的履行义务](条文补录17801.lean#L893) · [第 41 条 · 计量要求的包含式下限](条文补录14076.lean#L25) · [第 42 条 · 完整前件与适用依据分支](条文补录14031.lean#L674) · [第 43 条 · 何时开始施行](条文补录14202.lean#L323) |
| [新疆维吾尔自治区道路运输条例](原文/新疆维吾尔自治区道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L29) · [第 2 条 · 前件合读与履行义务](条文补录15303.lean#L1595) · [第 3 条 · 完整前件与应办分支](条文补录14031.lean#L691) · [第 4 条 · 适用语境与履行义务](条文补录14133.lean#L385) · [第 5 条 · 指定主体实际经办的核对](条文补录14082.lean#L1574) · [第 6 条 · 机构身份与应办事项记录](条文补录14097.lean#L1360) · [第 7 条 · 工作措施与目标分列核对](条文补录14107.lean#L50) · [第 8 条 · 机构身份与应办事项记录](条文补录14097.lean#L1378) · [第 9 条 · 应为事项正反记录核对](条文补录14028.lean#L172) · [10](新疆维吾尔自治区道路运输条例.lean#L11) · [第 11 条 · 同案履行及禁止核对](条文补录14064.lean#L25) · [12](新疆维吾尔自治区道路运输条例.lean#L31) · [第 13 条 · 机构身份与应办事项记录](条文补录14097.lean#L1396) · [第 14 条 · 明示依据与义务适用事项](条文补录25501.lean#L121) · [第 15 条 · 适用语境与履行义务](条文补录14133.lean#L402) · [第 16 条 · 同句分段核对可选行为与义务](条文补录14102.lean#L714) · [第 17 条 · 指定事件之后的办理记录](条文补录14051.lean#L1114) · [第 18 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1063) · [第 19 条 · 机构身份与应办事项记录](条文补录14097.lean#L1414) · [第 20 条 · 机构身份与应办事项记录](条文补录14097.lean#L1432) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L1613) · [第 22 条 · 列举禁令的行为命中](条文补录14048.lean#L403) · [第 23 条 · 前件合读与选择办理](条文补录15303.lean#L1631) · [第 24 条 · 机构身份与应办事项记录](条文补录14097.lean#L1450) · [第 25 条 · 机构身份与应办事项记录](条文补录14097.lean#L1468) · [第 26 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1185) · [第 27 条 · 机构身份与应办事项记录](条文补录14097.lean#L1486) · [第 28 条 · 转引依据与办理记录](条文补录14070.lean#L1450) · [第 29 条 · 义务履行逐份记录核对](条文补录14120.lean#L246) · [第 30 条 · 正向行为及其限定核对](条文补录14115.lean#L732) · [第 31 条 · 所引规范类别与依据范围](条文补录31701.lean#L264) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L793) · [第 33 条 · 转引依据与办理记录](条文补录14070.lean#L1466) · [第 34 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L240) · [第 35 条 · 机构身份与应办事项记录](条文补录14097.lean#L1504) · [第 36 条 · 机构身份与应办事项记录](条文补录14097.lean#L1522) · [第 37 条 · 前件合读与履行义务](条文补录15303.lean#L1649) · [第 38 条 · 机构身份与应办事项记录](条文补录14097.lean#L1540) · [第 39 条 · 完整前件与适用依据分支](条文补录14031.lean#L708) · [第 40 条 · 前件合读与履行义务](条文补录15303.lean#L1667) · [第 41 条 · 与字限定与同案行为核对](条文补录14021.lean#L116) · [第 42 条 · 责令改正事项核对](条文补录14035.lean#L116) · [第 43 条 · 责令事项及前提核对](条文补录14034.lean#L965) · [第 44 条 · 适用语境与禁止行为](条文补录14133.lean#L419) · [第 45 条 · 转引依据与办理记录](条文补录14070.lean#L1482) · [第 46 条 · 列举行为择一核对](条文补录14011.lean#L417) · [第 47 条 · 前件合读与履行义务](条文补录15303.lean#L1685) · [第 48 条 · 何时开始施行](条文补录14202.lean#L354) |
| [新疆维吾尔自治区邮政条例](原文/新疆维吾尔自治区邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110) | 61 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L821) · [第 3 条 · 受保护事项及适用前提](条文补录23201.lean#L113) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 5 条 · 政策表述与事项](条文补录14108.lean#L125) · [第 6 条 · 机构身份与应办事项记录](条文补录14097.lean#L1558) · [第 7 条 · 单位及个人监督权核对](条文补录14125.lean#L11) · [第 8 条 · 同句分段核对义务与义务](条文补录14102.lean#L732) · [第 9 条 · 主语或事项与履行记录](条文补录14044.lean#L1003) · [第 10 条 · 明列经办方与办理记录](条文补录14002.lean#L282) · [第 11 条 · 机构身份与应办事项记录](条文补录14097.lean#L1576) · [第 12 条 · 机构身份与应办事项记录](条文补录14097.lean#L1594) · [第 13 条 · 机构身份与应办事项记录](条文补录14097.lean#L1612) · [14](新疆维吾尔自治区邮政条例.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14133.lean#L436) · [第 16 条 · 后续条件和初始情形分开核对](条文补录14029.lean#L930) · [第 17 条 · 适用语境与履行义务](条文补录14133.lean#L453) · [第 18 条 · 主语或事项与履行记录](条文补录14044.lean#L1021) · [第 19 条 · 机构身份与应办事项记录](条文补录14097.lean#L1630) · [第 20 条 · 办理场合下的可选路径记录](条文补录14050.lean#L302) · [第 21 条 · 机构身份与应办事项记录](条文补录14097.lean#L1648) · [第 22 条 · 完整前件与应办分支](条文补录14031.lean#L725) · [第 23 条 · 同句分段核对义务与禁止](条文补录14102.lean#L750) · [第 24 条 · 同句分段核对义务与义务](条文补录14102.lean#L768) · [第 25 条 · 前件合读与选择办理](条文补录15303.lean#L1703) · [第 26 条 · 转引依据与办理记录](条文补录14070.lean#L1498) · [第 27 条 · 列举禁令的行为命中](条文补录14048.lean#L420) · [第 28 条 · 适用语境与履行义务](条文补录14133.lean#L470) · [第 29 条 · 限定方式与履行义务](条文补录14133.lean#L487) · [第 30 条 · 完整前件与应办分支](条文补录14031.lean#L742) · [第 31 条 · 适用语境与履行义务](条文补录14133.lean#L504) · [第 32 条 · 义务中的两项关联记录](条文补录14065.lean#L131) · [第 33 条 · 同一义务下的连续要求记录](条文补录14005.lean#L368) · [第 34 条 · 主语或事项与履行记录](条文补录14044.lean#L1039) · [第 35 条 · 适用语境与履行义务](条文补录14133.lean#L521) · [第 36 条 · 列举禁令的行为命中](条文补录14048.lean#L437) · [第 37 条 · 地方制度与区域适用事项](条文补录41401.lean#L585) · [第 38 条 · 前件合读与履行义务](条文补录15303.lean#L1721) · [第 39 条 · 适用语境与履行义务](条文补录14133.lean#L538) · [第 40 条 · 适用语境与履行义务](条文补录14133.lean#L555) · [第 41 条 · 义务和义务分句分别核对](条文补录14141.lean#L556) · [第 42 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L334) · [第 43 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1202) · [第 44 条 · 首项核对办理要求](条文补录17501.lean#L810) · [第 45 条 · 适用语境与履行义务](条文补录14133.lean#L572) · [第 46 条 · 同一义务下的连续要求记录](条文补录14005.lean#L385) · [第 47 条 · 机构身份与应办事项记录](条文补录14097.lean#L1666) · [第 48 条 · 正向行为及其限定核对](条文补录14115.lean#L748) · [第 49 条 · 机构身份与应办事项记录](条文补录14097.lean#L1684) · [50](新疆维吾尔自治区邮政条例.lean#L29) · [第 51 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L786) · [第 52 条 · 列举行为择一核对](条文补录14011.lean#L431) · [第 53 条 · 责令事项及前提核对](条文补录14034.lean#L983) · [第 54 条 · 责令事项及前提核对](条文补录14034.lean#L1001) · [第 55 条 · 责令事项及前提核对](条文补录14034.lean#L1019) · [第 56 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L215) · [第 57 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L249) · [第 58 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L65) · [第 59 条 · 处分对象及认定核对](条文补录14034.lean#L1037) · [第 60 条 · 快递条款的延伸适用](条文补录40901.lean#L7) · [第 61 条 · 何时开始施行](条文补录14202.lean#L368) |
| [新疆维吾尔自治区野生植物保护条例](原文/新疆维吾尔自治区野生植物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4) | 32 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L173) · [第 2 条 · 明示的遵守事项与依据](条文补录25501.lean#L137) · [第 3 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L26) · [第 4 条 · 并列工作原则逐项记录](条文补录14110.lean#L301) · [第 5 条 · 机构身份与职责记录](条文补录14097.lean#L1702) · [6](新疆维吾尔自治区野生植物保护条例.lean#L11) · [第 7 条 · 明示主体的整句履行义务](条文补录15005.lean#L45) · [第 8 条 · 机构身份与应办事项记录](条文补录14097.lean#L1720) · [9](新疆维吾尔自治区野生植物保护条例.lean#L29) · [第 10 条 · 正向行为及其限定核对](条文补录14115.lean#L764) · [第 11 条 · 同句分段核对义务与义务](条文补录14102.lean#L804) · [第 12 条 · 直接禁止行为](条文补录14126.lean#L143) · [第 13 条 · 明列经办方与办理记录](条文补录14002.lean#L297) · [第 14 条 · 同句分段核对义务与可选行为](条文补录14102.lean#L822) · [第 15 条 · 转引依据与办理记录](条文补录14070.lean#L1514) · [第 16 条 · 主语或事项与履行记录](条文补录14044.lean#L1057) · [第 17 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L948) · [第 18 条 · 前件合读与履行义务](条文补录15303.lean#L1739) · [第 19 条 · 机构身份与应办事项记录](条文补录14097.lean#L1738) · [第 20 条 · 并列主体的行为义务](条文补录14112.lean#L401) · [第 21 条 · 同句分段核对义务与义务](条文补录14102.lean#L840) · [第 22 条 · 适用语境与履行义务](条文补录14133.lean#L589) · [第 23 条 · 适用语境与履行义务](条文补录14133.lean#L606) · [第 24 条 · 并列主体义务核对](条文补录14113.lean#L25) · [第 25 条 · 表彰和奖励适用对象核对](条文补录14026.lean#L102) · [第 26 条 · 刑事责任分支](条文补录14124.lean#L611) · [第 27 条 · 责令事项及前提核对](条文补录14034.lean#L1055) · [第 28 条 · 处罚条件及认定核对](条文补录14034.lean#L1073) · [第 29 条 · 机关承办候选逐项核对](条文补录14088.lean#L90) · [第 30 条 · 处分对象及认定核对](条文补录14034.lean#L1091) · [第 31 条 · 处罚条件及认定核对](条文补录14034.lean#L1109) · [第 32 条 · 何时开始施行](条文补录14202.lean#L382) |
| [新疆维吾尔自治区铁路安全条例](原文/新疆维吾尔自治区铁路安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4) | 46 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L155) · [第 2 条 · 地域和管理活动扩展核对](条文补录14140.lean#L12) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L80) · [第 4 条 · 指定主体实际经办的核对](条文补录14082.lean#L1591) · [第 5 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 6 条 · 适用语境与履行义务](条文补录14133.lean#L623) · [第 7 条 · 工作措施与目标分列核对](条文补录14107.lean#L69) · [第 8 条 · 同一义务下的连续要求记录](条文补录14005.lean#L402) · [第 9 条 · 及时办理](条文补录14111.lean#L52) · [第 10 条 · 工作措施与目标分列核对](条文补录14107.lean#L88) · [第 11 条 · 机构身份与应办事项记录](条文补录14097.lean#L1756) · [第 12 条 · 机构身份与应办事项记录](条文补录14097.lean#L1774) · [13](新疆维吾尔自治区铁路安全条例.lean#L11) · [第 14 条 · 前件合读与履行义务](条文补录15303.lean#L1757) · [第 15 条 · 并列主体的禁止行为](条文补录14112.lean#L416) · [第 16 条 · 列举前两项禁止核对](条文补录14056.lean#L266) · [第 17 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L436) · [第 18 条 · 分句条件义务](条文补录14019.lean#L131) · [第 19 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L249) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L677) · [第 21 条 · 适用语境与履行义务](条文补录14133.lean#L640) · [第 22 条 · 机构身份与应办事项记录](条文补录14097.lean#L1792) · [第 23 条 · 明列经办方与办理记录](条文补录14002.lean#L312) · [24](新疆维吾尔自治区铁路安全条例.lean#L25) · [第 25 条 · 明示依据与义务适用事项](条文补录25501.lean#L153) · [第 26 条 · 机构身份与应办事项记录](条文补录14098.lean#L10) · [第 27 条 · 条文明列的对象与对应事项](条文补录46401.lean#L143) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L810) · [第 29 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L74) · [第 30 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1219) · [第 31 条 · 机构身份与权利行使记录](条文补录14098.lean#L28) · [第 32 条 · 前件合读与履行义务](条文补录15303.lean#L1775) · [第 33 条 · 机构身份与应办事项记录](条文补录14098.lean#L46) · [第 34 条 · 指定主体实际经办的核对](条文补录14082.lean#L1608) · [第 35 条 · 适用语境与履行义务](条文补录14133.lean#L657) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L1354) · [第 37 条 · 正向行为及其限定核对](条文补录14115.lean#L780) · [第 38 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L232) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L1371) · [第 40 条 · 责令改正事项核对](条文补录14035.lean#L131) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L551) · [第 42 条 · 处分对象及认定核对](条文补录14034.lean#L1127) · [第 43 条 · 责令事项及前提核对](条文补录14034.lean#L1145) · [第 44 条 · 转引依据与办理记录](条文补录14070.lean#L1530) · [第 45 条 · 参照依据与可比性记录](条文补录14070.lean#L1546) · [第 46 条 · 何时开始施行](条文补录14202.lean#L396) |
| [新疆维吾尔自治区防范和惩治网络传播虚假信息条例](原文/新疆维吾尔自治区防范和惩治网络传播虚假信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed) | 21 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L173) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L836) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L480) · [4](新疆维吾尔自治区防范和惩治网络传播虚假信息条例.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录14133.lean#L674) · [第 6 条 · 前件合读与履行义务](条文补录15303.lean#L1793) · [第 7 条 · 单独分句中的禁止行为](条文补录16401.lean#L695) · [第 8 条 · 前件合读与履行义务](条文补录15304.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录14133.lean#L691) · [第 10 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L147) · [第 11 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L279) · [第 12 条 · 完整前件与禁止分支](条文补录14031.lean#L759) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1405) · [第 14 条 · 立即办理](条文补录14111.lean#L65) · [第 15 条 · 禁止行为与对象同案核对](条文补录14115.lean#L796) · [16](新疆维吾尔自治区防范和惩治网络传播虚假信息条例.lean#L26) · [第 17 条 · 责令事项核对](条文补录14121.lean#L26) · [第 18 条 · 责令改正事项核对](条文补录14035.lean#L146) · [第 19 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L83) · [第 20 条 · 处罚条件及认定核对](条文补录14034.lean#L1163) · [第 21 条 · 何时开始施行](条文补录14202.lean#L410) |
| [新疆维吾尔自治区集体协商条例](原文/新疆维吾尔自治区集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L851) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L498) · [第 4 条 · 机构身份与应办事项记录](条文补录14098.lean#L64) · [第 5 条 · 主语或事项与履行记录](条文补录14044.lean#L1075) · [第 6 条 · 适用语境与履行义务](条文补录14133.lean#L708) · [第 7 条 · 指定主体实际经办的核对](条文补录14082.lean#L1625) · [第 8 条 · 同句分段核对义务与义务](条文补录14102.lean#L858) · [第 9 条 · 转引依据与办理记录](条文补录14070.lean#L1562) · [第 10 条 · 可选行为记录](条文补录14099.lean#L202) · [第 11 条 · 机构身份与可选事项记录](条文补录14098.lean#L82) · [第 12 条 · 完整前件与应办分支](条文补录14031.lean#L776) · [第 13 条 · 条件与规范方向核对](条文补录14049.lean#L101) · [第 14 条 · 机构身份与应办事项记录](条文补录14098.lean#L100) · [第 15 条 · 限定方式与履行义务](条文补录14133.lean#L725) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1236) · [第 17 条 · 指定主体实际经办的核对](条文补录14082.lean#L1642) · [第 18 条 · 指定主体实际经办的核对](条文补录14082.lean#L1659) · [19](新疆维吾尔自治区集体协商条例.lean#L11) · [20](新疆维吾尔自治区集体协商条例.lean#L30) · [第 21 条 · 职责清单中适用项目的记录](条文补录14048.lean#L454) · [第 22 条 · 正向行为及其限定核对](条文补录14115.lean#L812) · [第 23 条 · 触发事实下的义务记录](条文补录14050.lean#L319) · [第 24 条 · 为字限定与同案行为核对](条文补录14021.lean#L131) · [第 25 条 · 同句分段核对禁止与禁止](条文补录14102.lean#L876) · [第 26 条 · 机构身份与应办事项记录](条文补录14098.lean#L118) · [第 27 条 · 列举事项的分项归属](条文补录14048.lean#L471) · [第 28 条 · 逐年办理](条文补录14111.lean#L78) · [第 29 条 · 转引依据与办理记录](条文补录14070.lean#L1578) · [第 30 条 · 指定事件之后的办理记录](条文补录14051.lean#L1130) · [第 31 条 · 机构身份与应办事项记录](条文补录14098.lean#L136) · [第 32 条 · 明示办理依据和办理记录](条文补录14017.lean#L250) · [第 33 条 · 完整前件与应办分支](条文补录14031.lean#L793) · [第 34 条 · 完整前件与应办分支](条文补录14031.lean#L810) · [第 35 条 · 前件和对应事项之同时办理](条文补录19501.lean#L440) · [第 36 条 · 适用语境与履行义务](条文补录14133.lean#L742) · [第 37 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L966) · [第 38 条 · 机构身份与可选事项记录](条文补录14098.lean#L154) · [第 39 条 · 指定主体实际经办的核对](条文补录14082.lean#L1676) · [第 40 条 · 同案两步履行核对](条文补录14064.lean#L40) · [第 41 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1114) · [第 42 条 · 机构身份与应办事项记录](条文补录14098.lean#L172) · [第 43 条 · 同句分段核对可选行为与义务](条文补录14102.lean#L894) · [第 44 条 · 两处明示条件及对应事项核对](条文补录14029.lean#L984) · [第 45 条 · 条件与行为同案核对](条文补录14086.lean#L176) · [第 46 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1253) · [第 47 条 · 明列依据与办理记录核对](条文补录14801.lean#L11) · [第 48 条 · 刑事责任分支](条文补录14124.lean#L624) · [第 49 条 · 处分对象及认定核对](条文补录14034.lean#L1181) · [第 50 条 · 转引依据与办理记录](条文补录14070.lean#L1594) · [第 51 条 · 转引依据与办理记录](条文补录14071.lean#L10) · [第 52 条 · 何时开始施行](条文补录14202.lean#L424) |
| [新疆维吾尔自治区非公有制企业工会条例](原文/新疆维吾尔自治区非公有制企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L866) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L144) · [第 4 条 · 适用语境与行使权利](条文补录14133.lean#L759) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1270) · [第 6 条 · 同一义务下的连续要求记录](条文补录14005.lean#L419) · [第 7 条 · 同句分段核对义务与义务](条文补录14102.lean#L912) · [8](新疆维吾尔自治区非公有制企业工会条例.lean#L11) · [第 9 条 · 同句分段核对义务与禁止](条文补录14102.lean#L930) · [10](新疆维吾尔自治区非公有制企业工会条例.lean#L28) · [第 11 条 · 地方制度涉及的职责范围与受益对象](条文补录39201.lean#L109) · [第 12 条 · 适用语境与履行义务](条文补录14133.lean#L776) · [第 13 条 · 适用语境与履行义务](条文补录14133.lean#L793) · [第 14 条 · 机构身份与应办事项记录](条文补录14098.lean#L190) · [第 15 条 · 适用语境与履行义务](条文补录14133.lean#L810) · [第 16 条 · 同句分段核对可选行为与可选行为](条文补录14102.lean#L948) · [第 17 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1287) · [第 18 条 · 主语或事项与履行记录](条文补录14044.lean#L1093) · [第 19 条 · 完整前件与应办分支](条文补录14031.lean#L827) · [第 20 条 · 同一主体整组行为的行使权利](条文补录17001.lean#L453) · [第 21 条 · 适用语境与履行义务](条文补录14133.lean#L827) · [第 22 条 · 适用语境与履行义务](条文补录14133.lean#L844) · [第 23 条 · 适用语境与履行义务](条文补录14133.lean#L861) · [第 24 条 · 适用语境与禁止行为](条文补录14133.lean#L878) · [第 25 条 · 同句分段核对义务与义务](条文补录14102.lean#L966) · [第 26 条 · 明列依据与办理记录核对](条文补录14003.lean#L176) · [第 27 条 · 适用语境与履行义务](条文补录14133.lean#L895) · [第 28 条 · 完整前件与应办分支](条文补录14031.lean#L844) · [第 29 条 · 同句分段核对义务与义务](条文补录14102.lean#L984) · [第 30 条 · 同句分段核对权利与义务](条文补录14102.lean#L1002) · [第 31 条 · 列举行为择一核对](条文补录14011.lean#L445) · [第 32 条 · 完整前件与可选分支](条文补录14031.lean#L861) · [第 33 条 · 追责前提及认定核对](条文补录14034.lean#L1199) · [第 34 条 · 何时开始施行](条文补录23801.lean#L42) |
| [新疆维吾尔自治区预防中小学生溺水若干规定](原文/新疆维吾尔自治区预防中小学生溺水若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0) | 10 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L191) · [第 2 条 · 适用语境与履行义务](条文补录14133.lean#L912) · [第 3 条 · 适用语境与履行义务](条文补录14133.lean#L929) · [第 4 条 · 正向行为及其限定核对](条文补录14115.lean#L828) · [5](新疆维吾尔自治区预防中小学生溺水若干规定.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录14082.lean#L1693) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L827) · [第 8 条 · 逐年活动月份核对](条文补录14012.lean#L26) · [9](新疆维吾尔自治区预防中小学生溺水若干规定.lean#L27) · [第 10 条 · 何时开始施行](条文补录14202.lean#L438) |
| [新疆维吾尔自治区预防未成年人犯罪条例](原文/新疆维吾尔自治区预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5) | 52 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L209) · [第 2 条 · 地域与主事项核对](条文补录14140.lean#L27) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L582) · [第 4 条 · 协同原则与两端核对](条文补录14103.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15304.lean#L29) · [第 6 条 · 列举前两项分别核对](条文补录14056.lean#L283) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1304) · [第 8 条 · 指定主体实际经办的核对](条文补录14083.lean#L10) · [第 9 条 · 同一义务下的连续要求记录](条文补录14005.lean#L436) · [第 10 条 · 明示办理依据核对](条文补录14138.lean#L10) · [第 11 条 · 协助职责核对](条文补录14104.lean#L182) · [第 12 条 · 并列行动分别核对](条文补录14064.lean#L55) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L1388) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L1405) · [第 15 条 · 适用语境与履行义务](条文补录14133.lean#L946) · [第 16 条 · 前件合读与履行义务](条文补录15304.lean#L47) · [第 17 条 · 机构身份与可选事项记录](条文补录14098.lean#L208) · [第 18 条 · 政策表述与事项](条文补录14108.lean#L139) · [第 19 条 · 政策表述与事项](条文补录14108.lean#L153) · [第 20 条 · 正向行为及其限定核对](条文补录14115.lean#L844) · [第 21 条 · 条件与规范方向核对](条文补录14049.lean#L116) · [第 22 条 · 指导职责核对](条文补录14104.lean#L195) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L1422) · [第 24 条 · 工作措施与目标分列核对](条文补录14107.lean#L107) · [25](新疆维吾尔自治区预防未成年人犯罪条例.lean#L11) · [第 26 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L239) · [第 27 条 · 同句分段核对可选行为与义务](条文补录14102.lean#L1020) · [第 28 条 · 单项禁止记录核对](条文补录14803.lean#L32) · [第 29 条 · 适用语境与履行义务](条文补录14133.lean#L963) · [第 30 条 · 适用语境与履行义务](条文补录14133.lean#L980) · [第 31 条 · 机构身份与应办事项记录](条文补录14098.lean#L226) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1321) · [第 33 条 · 明列经办方与办理记录](条文补录14002.lean#L327) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1422) · [第 35 条 · 适用语境与履行义务](条文补录14133.lean#L997) · [第 36 条 · 指定事件之后的办理记录](条文补录14051.lean#L1146) · [37](新疆维吾尔自治区预防未成年人犯罪条例.lean#L30) · [第 38 条 · 完整前件与应办分支](条文补录14031.lean#L878) · [第 39 条 · 适用语境与履行义务](条文补录14133.lean#L1014) · [第 40 条 · 前件合读与履行义务](条文补录15304.lean#L65) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L1439) · [第 42 条 · 前件合读与履行义务](条文补录15304.lean#L83) · [第 43 条 · 根据实际情况办理](条文补录14058.lean#L25) · [第 44 条 · 适用语境与禁止行为](条文补录14133.lean#L1031) · [第 45 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L569) · [第 46 条 · 责令事项及前提核对](条文补录14034.lean#L1217) · [第 47 条 · 后续条件和初始情形分开核对](条文补录14029.lean#L1002) · [第 48 条 · 处分对象及认定核对](条文补录14034.lean#L1235) · [第 49 条 · 转引依据与办理记录](条文补录14071.lean#L26) · [第 50 条 · 首项核对列明范围](条文补录17501.lean#L831) · [第 51 条 · 首项核对列明范围](条文补录17501.lean#L852) · [第 52 条 · 何时开始施行](条文补录14202.lean#L455) |
| [新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例](原文/新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L881) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14068.lean#L516) · [第 4 条 · 指定主体实际经办的核对](条文补录14083.lean#L27) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L280) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L298) · [第 7 条 · 工作措施与目标分列核对](条文补录14107.lean#L126) · [第 8 条 · 机构身份与应办事项记录](条文补录14098.lean#L244) · [第 9 条 · 适用语境与行使权利](条文补录14133.lean#L1048) · [第 10 条 · 主语或事项与履行记录](条文补录14044.lean#L1111) · [第 11 条 · 首项核对办理要求](条文补录17501.lean#L873) · [第 12 条 · 转引依据与办理记录](条文补录14071.lean#L42) · [13](新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例.lean#L11) · [第 14 条 · 分期最低次数核对](条文补录14079.lean#L25) · [第 15 条 · 适用语境与履行义务](条文补录14133.lean#L1065) · [第 16 条 · 适用语境与履行义务](条文补录14133.lean#L1082) · [第 17 条 · 职责清单中适用项目的记录](条文补录14048.lean#L488) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L232) · [第 19 条 · 小餐饮经营的补充条件](条文补录41502.lean#L7) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L713) · [第 21 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1338) · [22](新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例.lean#L28) · [第 23 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L210) · [第 24 条 · 前件合读与履行义务](条文补录15304.lean#L101) · [第 25 条 · 适用语境与履行义务](条文补录14133.lean#L1099) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1439) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1456) · [第 28 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1355) · [第 29 条 · 指定主体实际经办的核对](条文补录14083.lean#L44) · [第 30 条 · 机构身份与应办事项记录](条文补录14098.lean#L262) · [第 31 条 · 按引导语核对前两项义务](条文补录16301.lean#L1473) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1490) · [第 33 条 · 机构身份与应办事项记录](条文补录14098.lean#L280) · [第 34 条 · 前件合读与履行义务](条文补录15304.lean#L119) · [第 35 条 · 义务履行逐份记录核对](条文补录14120.lean#L264) · [第 36 条 · 机构身份与应办事项记录](条文补录14098.lean#L298) · [第 37 条 · 报批后单项程序核对](条文补录14009.lean#L25) · [第 38 条 · 机构身份与应办事项记录](条文补录14098.lean#L316) · [第 39 条 · 前件合读与履行义务](条文补录15304.lean#L137) · [第 40 条 · 完整前件与应办分支](条文补录14031.lean#L895) · [第 41 条 · 处罚条件及认定核对](条文补录14034.lean#L1253) · [第 42 条 · 明示承办与办理环节](条文补录14014.lean#L170) · [第 43 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L249) · [第 44 条 · 责令事项核对](条文补录14121.lean#L40) · [第 45 条 · 处罚条件及认定核对](条文补录14034.lean#L1271) · [第 46 条 · 责令限期改正事项核对](条文补录14035.lean#L161) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L587) · [第 48 条 · 责令限期改正事项核对](条文补录14035.lean#L176) · [第 49 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L351) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1507) · [第 51 条 · 刑事责任分支](条文补录14124.lean#L637) · [第 52 条 · 指定主体实际经办的核对](条文补录14083.lean#L61) · [第 53 条 · 转引依据与办理记录](条文补录14071.lean#L58) · [第 54 条 · 何时开始施行](条文补录14202.lean#L469) |
| [新疆维吾尔自治区高速公路条例](原文/新疆维吾尔自治区高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e) | 66 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14127.lean#L896) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1133) · [第 4 条 · 机构身份与应办事项记录](条文补录14098.lean#L334) · [第 5 条 · 指定主体实际经办的核对](条文补录14083.lean#L78) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L316) · [第 7 条 · 指定主体实际经办的核对](条文补录14083.lean#L95) · [第 8 条 · 指定主体共同办理的核对](条文补录14083.lean#L112) · [第 9 条 · 工作措施与目标分列核对](条文补录14107.lean#L145) · [第 10 条 · 机构身份与应办事项记录](条文补录14098.lean#L352) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L470) · [第 12 条 · 指定主体实际经办的核对](条文补录14083.lean#L129) · [第 13 条 · 同一义务下的连续要求记录](条文补录14005.lean#L453) · [第 14 条 · 同一义务下的连续要求记录](条文补录14005.lean#L470) · [第 15 条 · 明示依据与义务适用事项](条文补录25501.lean#L169) · [第 16 条 · 适用语境与履行义务](条文补录14133.lean#L1116) · [第 17 条 · 义务和义务分句分别核对](条文补录14141.lean#L572) · [第 18 条 · 前件合读与履行义务](条文补录15304.lean#L155) · [第 19 条 · 前件合读与履行义务](条文补录15304.lean#L173) · [第 20 条 · 同句分段核对义务与义务](条文补录14102.lean#L1038) · [第 21 条 · 完整前件与应办分支](条文补录14807.lean#L11) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L1456) · [23](新疆维吾尔自治区高速公路条例.lean#L11) · [第 24 条 · 指定主体实际经办的核对](条文补录14083.lean#L146) · [第 25 条 · 列举情形择一核对](条文补录14011.lean#L459) · [第 26 条 · 机构身份与可选事项记录](条文补录14098.lean#L370) · [第 27 条 · 机构身份与应办事项记录](条文补录14098.lean#L388) · [第 28 条 · 同句分段核对义务与义务](条文补录14102.lean#L1056) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L867) · [第 30 条 · 同句分段核对义务与义务](条文补录14102.lean#L1074) · [第 31 条 · 同句分段核对义务与可选行为](条文补录14102.lean#L1092) · [第 32 条 · 机构身份与应办事项记录](条文补录14098.lean#L406) · [第 33 条 · 机构身份与应办事项记录](条文补录14098.lean#L424) · [第 34 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L93) · [第 35 条 · 前件合读与履行义务](条文补录15304.lean#L191) · [第 36 条 · 机构身份与应办事项记录](条文补录14098.lean#L442) · [第 37 条 · 条件许可行为](条文补录14105.lean#L38) · [38](新疆维吾尔自治区高速公路条例.lean#L27) · [第 39 条 · 触发事实下的义务记录](条文补录14050.lean#L336) · [第 40 条 · 依指定依据办理](条文补录14111.lean#L91) · [第 41 条 · 适用语境与履行义务](条文补录14133.lean#L1133) · [第 42 条 · 直接禁止行为](条文补录14126.lean#L156) · [第 43 条 · 限定方式与履行义务](条文补录14133.lean#L1150) · [第 44 条 · 转引依据与办理记录](条文补录14071.lean#L74) · [第 45 条 · 单独分句中的履行义务](条文补录16401.lean#L731) · [第 46 条 · 指定主体共同办理的核对](条文补录14083.lean#L163) · [第 47 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1081) · [第 48 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1099) · [第 49 条 · 指定主体实际经办的核对](条文补录14083.lean#L180) · [第 50 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1117) · [第 51 条 · 适用语境与禁止行为](条文补录14133.lean#L1167) · [第 52 条 · 直接禁止行为](条文补录14126.lean#L169) · [第 53 条 · 适用语境与履行义务](条文补录14133.lean#L1184) · [第 54 条 · 前件合读与禁止行为](条文补录15304.lean#L209) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1524) · [第 56 条 · 高速公路隧道周围倾倒废弃物禁令](条文补录44901.lean#L6) · [第 57 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L605) · [第 58 条 · 责令事项及前提核对](条文补录14034.lean#L1289) · [第 59 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L136) · [第 60 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L623) · [第 62 条 · 转引依据与办理记录](条文补录14071.lean#L90) · [第 63 条 · 刑事责任分支](条文补录14124.lean#L650) · [第 64 条 · 分项释义同一对象核对](条文补录14139.lean#L146) · [第 65 条 · 参照依据与可比性记录](条文补录14071.lean#L106) · [第 66 条 · 何时开始施行](条文补录14202.lean#L483) |
| [石河子经济技术开发区管理条例](原文/石河子经济技术开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14046.lean#L119) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1152) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L601) · [第 5 条 · 组织与个人的义务适用及履行](条文补录25401.lean#L31) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L886) · [第 7 条 · 选项中的两项关联记录](条文补录14065.lean#L148) · [第 8 条 · 列举前两项归类核对](条文补录14056.lean#L300) · [第 9 条 · 特定区域内外与界线核定](条文补录31601.lean#L116) · [第 10 条 · 职责分配中的具体承办事项](条文补录21501.lean#L75) · [第 11 条 · 可选委托记录](条文补录14099.lean#L221) · [第 12 条 · 明列经办方与办理记录](条文补录14002.lean#L342) · [13](石河子经济技术开发区管理条例.lean#L11) · [第 14 条 · 完整前件与应办分支](条文补录14031.lean#L912) · [第 15 条 · 单独分句中的选择办理](条文补录16401.lean#L749) · [第 16 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L239) · [第 17 条 · 同一义务下的连续要求记录](条文补录14005.lean#L487) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L905) · [第 19 条 · 指定事件之后的办理记录](条文补录14051.lean#L1162) · [第 20 条 · 机构身份与应办事项记录](条文补录14098.lean#L460) · [第 21 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 22 条 · 备案报送与收件事实](条文补录14123.lean#L183) · [23](石河子经济技术开发区管理条例.lean#L27) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L620) · [第 25 条 · 同一义务下的连续要求记录](条文补录14005.lean#L504) · [第 26 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L94) · [第 27 条 · 工作措施与目标分列核对](条文补录14107.lean#L164) · [第 28 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L111) · [第 29 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L128) · [第 30 条 · 何时开始施行](条文补录14202.lean#L497) |
| [阿拉尔经济技术开发区条例](原文/阿拉尔经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录14043.lean#L48) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L39) · [第 3 条 · 并列工作原则逐项记录](条文补录14110.lean#L318) · [第 4 条 · 受保护事项及适用前提](条文补录23201.lean#L134) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L639) · [第 6 条 · 同一义务下的连续要求记录](条文补录14005.lean#L521) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L1372) · [第 8 条 · 职责分配中的具体承办事项](条文补录21501.lean#L97) · [第 9 条 · 特定区域内外与界线核定](条文补录31601.lean#L134) · [10](阿拉尔经济技术开发区条例.lean#L11) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L658) · [第 12 条 · 主语或事项与履行记录](条文补录14044.lean#L1129) · [第 13 条 · 本地机关的归属和特定职务](条文补录31401.lean#L169) · [第 14 条 · 同一义务下的连续要求记录](条文补录14005.lean#L538) · [第 15 条 · 前件合读与履行义务](条文补录15304.lean#L227) · [第 16 条 · 同句分段核对义务与义务](条文补录14102.lean#L1110) · [第 17 条 · 指定事件之后的办理记录](条文补录14051.lean#L1178) · [第 18 条 · 机构身份与应办事项记录](条文补录14098.lean#L478) · [19](阿拉尔经济技术开发区条例.lean#L26) · [第 20 条 · 工作措施与目标分列核对](条文补录14107.lean#L183) · [第 21 条 · 适用语境与履行义务](条文补录14133.lean#L1201) · [第 22 条 · 制度建设动作核对](条文补录14072.lean#L311) · [第 23 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L145) · [第 24 条 · 单项政策用词核对](条文补录14109.lean#L124) · [第 25 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L162) · [第 26 条 · 何时开始施行](条文补录14202.lean#L511) |
| [新疆维吾尔自治区乡村振兴促进条例](原文/新疆维吾尔自治区乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 6 条 · 义务](行为规范001.lean#L114) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L122) · [第 11 条 · 义务](行为规范001.lean#L126) · [第 12 条 · 义务](行为规范001.lean#L130) · [第 13 条 · 义务](行为规范001.lean#L134) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 15 条 · 义务](行为规范001.lean#L138) · [第 16 条 · 义务](行为规范001.lean#L142) · [第 17 条 · 义务](行为规范001.lean#L146) · [第 18 条 · 义务](行为规范001.lean#L150) · [第 19 条 · 义务](行为规范001.lean#L154) · [第 20 条 · 义务](行为规范001.lean#L158) · [第 21 条 · 义务](行为规范001.lean#L162) · [第 22 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L166) · [第 24 条 · 义务](行为规范001.lean#L170) · [第 25 条 · 义务](行为规范001.lean#L174) · [第 26 条 · 义务](行为规范001.lean#L178) · [第 27 条 · 义务](行为规范001.lean#L182) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L186) · [第 30 条 · 义务](行为规范001.lean#L190) · [第 31 条 · 义务](行为规范001.lean#L194) · [第 32 条 · 义务](行为规范001.lean#L198) · [第 33 条 · 义务](行为规范001.lean#L202) · [第 34 条 · 义务](行为规范001.lean#L206) · [第 35 条 · 义务](行为规范001.lean#L210) · [第 36 条 · 义务](行为规范001.lean#L214) · [第 37 条 · 义务](行为规范001.lean#L218) · [第 38 条 · 各级职责](条文补录701.lean#L14) · [第 39 条 · 并列三项任务](条文补录1101.lean#L13) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 41 条 · 义务](行为规范001.lean#L222) · [第 42 条 · 义务](行为规范001.lean#L226) · [第 43 条 · 义务](行为规范001.lean#L230) · [第 44 条 · 义务](行为规范001.lean#L234) · [第 45 条 · 义务](行为规范001.lean#L238) · [第 46 条 · 义务](行为规范001.lean#L242) · [第 47 条 · 义务](行为规范001.lean#L246) · [第 48 条 · 义务](行为规范001.lean#L250) · [第 49 条 · 义务](行为规范001.lean#L254) · [第 50 条 · 义务](行为规范001.lean#L258) · [第 51 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 52 条 · 义务](行为规范001.lean#L262) · [第 53 条 · 义务](行为规范001.lean#L266) · [第 54 条 · 义务](行为规范001.lean#L270) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 56 条 · 义务](行为规范001.lean#L274) · [第 57 条 · 办理程度核对](条文补录2501.lean#L13) · [第 58 条 · 县级以上职责](条文补录701.lean#L27) · [第 59 条 · 周期办理](条文补录1201.lean#L13) · [第 60 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 61 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 62 条 · 何时开始施行](条文补录001.lean#L14) |
| [新疆维吾尔自治区人民代表大会及其常务委员会立法条例](原文/新疆维吾尔自治区人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 9 条 · 并列两项任务](条文补录1101.lean#L26) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 11 条 · 明示途径核对](条文补录2701.lean#L38) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 13 条 · 组织职责核对](条文补录2801.lean#L13) · [第 14 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 15 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 16 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 18 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 19 条 · 可选决策程序](条文补录3101.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 报告报送要求](条文补录2401.lean#L11) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 29 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 31 条 · 分句条件义务](条文补录601.lean#L14) · [第 32 条 · 分句条件义务](条文补录601.lean#L27) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 决定审批主体](条文补录2201.lean#L12) · [第 36 条 · 决定审批主体](条文补录2201.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L38) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 39 条 · 条件义务](条文补录401.lean#L15) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 42 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 43 条 · 数量下限](条文补录101.lean#L13) · [第 44 条 · 可选决策程序](条文补录3101.lean#L54) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 可选办理方式](条文补录3101.lean#L82) · [第 47 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 50 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 51 条 · 交付表决与表决记录](条文补录11601.lean#L13) · [第 52 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 53 条 · 会同办理许可核对](条文补录4401.lean#L12) · [第 54 条 · 义务](行为规范001.lean#L281) · [第 55 条 · 完整引文语境下的履行义务](条文补录17801.lean#L137) · [第 56 条 · 征求职责核对](条文补录2801.lean#L26) · [第 57 条 · 清单义务适用](条文补录2001.lean#L13) · [第 58 条 · 制定编制主体](条文补录2201.lean#L51) · [第 59 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 60 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 61 条 · 期限余量](数值规则.lean#L11) · [第 62 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 63 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 64 条 · 报告报送要求](条文补录2401.lean#L24) · [第 65 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 66 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 67 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 68 条 · 过半数](条文补录101.lean#L24) · [第 69 条 · 及时办理](条文补录1201.lean#L26) · [第 70 条 · 义务](行为规范001.lean#L285) · [第 71 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 72 条 · 条件许可行为](条文补录901.lean#L12) · [第 73 条 · 日数余量](条文补录001.lean#L27) · [第 74 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 75 条 · 但书及除外情形与一般规则](条文补录23301.lean#L24) · [第 76 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 77 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 78 条 · 何时开始施行](条文补录14201.lean#L132) |
| [新疆维吾尔自治区人民代表大会议事规则](原文/新疆维吾尔自治区人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L88) · [第 4 条 · 决定审批主体](条文补录2201.lean#L64) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 6 条 · 比例下限](条文补录101.lean#L37) · [第 7 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 10 条 · 组织职责核对](条文补录2801.lean#L39) · [第 11 条 · 过半数](条文补录101.lean#L50) · [第 12 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 13 条 · 过半数](条文补录101.lean#L64) · [第 14 条 · 报告报送要求](条文补录2401.lean#L37) · [第 15 条 · 决定审批主体](条文补录2201.lean#L77) · [第 16 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 条件义务](条文补录401.lean#L41) · [第 19 条 · 条件许可行为](条文补录901.lean#L25) · [第 20 条 · 决定审批主体](条文补录2201.lean#L90) · [第 21 条 · 办理程度核对](条文补录2501.lean#L39) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 24 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 27 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 28 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 30 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 32 条 · 并列行为核对](条文补录2301.lean#L12) · [第 33 条 · 数量上限](条文补录101.lean#L79) · [第 34 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 35 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 36 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 38 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 40 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 41 条 · 阶段义务](条文补录501.lean#L15) · [第 42 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 43 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 44 条 · 登记备案要求](条文补录2401.lean#L50) · [第 45 条 · 条件义务](条文补录401.lean#L54) · [第 46 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 48 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 50 条 · 条件义务](条文补录401.lean#L67) · [第 51 条 · 可选行为记录](条文补录9901.lean#L12) · [第 52 条 · 主体许可行为](条文补录901.lean#L38) · [第 53 条 · 条件义务](条文补录401.lean#L80) · [第 54 条 · 义务](行为规范001.lean#L12) · [第 55 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 56 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 57 条 · 可选行为记录](条文补录9901.lean#L31) · [第 58 条 · 投票表决方式与适用事项](条文补录23101.lean#L217) · [第 59 条 · 过半数](条文补录101.lean#L90) · [第 60 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L27) · [第 61 条 · 行使条件与完整事项](条文补录2101.lean#L77) · [第 62 条 · 何时开始施行](条文补录14201.lean#L214) |
| [新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定](原文/新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55) | 11 | [第 1 条 · 地方制定条款所引依据](条文补录18201.lean#L199) · [第 2 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 3 条 · 单独分句中的禁止行为](条文补录16401.lean#L407) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 9 条 · 完整引文语境下的履行义务](条文补录17801.lean#L641) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 11 条 · 何时开始施行](条文补录36201.lean#L14) |
| [新疆维吾尔自治区民族团结进步模范区创建条例](原文/新疆维吾尔自治区民族团结进步模范区创建条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42) | 63 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 地方制度与区域适用事项](条文补录41401.lean#L466) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L848) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L1703) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L506) · [第 8 条 · 禁止](行为规范001.lean#L292) · [第 9 条 · 义务](行为规范001.lean#L296) · [第 10 条 · 义务](行为规范001.lean#L300) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L304) · [第 13 条 · 义务](行为规范001.lean#L308) · [第 14 条 · 义务](行为规范001.lean#L312) · [第 15 条 · 义务](行为规范001.lean#L316) · [第 16 条 · 义务](行为规范001.lean#L320) · [第 17 条 · 义务](行为规范001.lean#L324) · [第 18 条 · 义务](行为规范001.lean#L328) · [第 19 条 · 义务](行为规范001.lean#L332) · [第 20 条 · 义务](行为规范001.lean#L336) · [第 21 条 · 义务](行为规范001.lean#L340) · [第 22 条 · 义务](行为规范001.lean#L344) · [第 23 条 · 义务](行为规范001.lean#L348) · [第 24 条 · 推进职责核对](条文补录2801.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L352) · [第 26 条 · 义务](行为规范001.lean#L356) · [第 27 条 · 直接负责事项](条文补录801.lean#L11) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 31 条 · 义务](行为规范001.lean#L360) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 34 条 · 办理程度核对](条文补录2501.lean#L52) · [第 35 条 · 义务](行为规范001.lean#L364) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 39 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 40 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 41 条 · 鼓励支持职责核对](条文补录2801.lean#L78) · [第 42 条 · 义务](行为规范001.lean#L368) · [第 43 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 44 条 · 义务](行为规范001.lean#L372) · [第 45 条 · 义务](行为规范001.lean#L376) · [第 46 条 · 义务](行为规范001.lean#L380) · [第 47 条 · 全部条件](条文补录001.lean#L40) · [第 48 条 · 全部条件](条文补录001.lean#L65) · [第 49 条 · 条件义务](条文补录401.lean#L93) · [第 50 条 · 制定编制主体](条文补录2201.lean#L103) · [第 51 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L52) · [第 52 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 53 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 54 条 · 义务](行为规范001.lean#L384) · [第 55 条 · 义务](行为规范001.lean#L388) · [第 56 条 · 义务](行为规范001.lean#L392) · [第 57 条 · 义务](行为规范001.lean#L396) · [第 58 条 · 首项明确行为的行使权利](条文补录18401.lean#L453) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L997) · [第 61 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1014) · [第 62 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 63 条 · 何时开始施行](条文补录001.lean#L86) |
| [新疆维吾尔自治区矛盾纠纷多元化解条例](原文/新疆维吾尔自治区矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 按引导语核对前两项义务](条文补录16301.lean#L1184) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L69) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 8 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L403) · [第 11 条 · 推动职责核对](条文补录2801.lean#L104) · [第 12 条 · 并列三项任务](条文补录1101.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L407) · [第 14 条 · 义务](行为规范001.lean#L411) · [第 15 条 · 义务](行为规范001.lean#L415) · [第 16 条 · 义务](行为规范001.lean#L419) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 义务](行为规范001.lean#L423) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 21 条 · 并列三项任务](条文补录1101.lean#L52) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 23 条 · 各级职责](条文补录701.lean#L53) · [第 24 条 · 义务](行为规范001.lean#L427) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 26 条 · 义务](行为规范001.lean#L431) · [第 27 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 31 条 · 可选行为记录](条文补录9901.lean#L50) · [第 32 条 · 可选办理方式](条文补录3101.lean#L124) · [第 33 条 · 条件授权分支核对](条文补录14804.lean#L12) · [第 34 条 · 可选办理方式](条文补录3101.lean#L138) · [第 35 条 · 条件许可行为](条文补录901.lean#L51) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 39 条 · 条件义务](条文补录401.lean#L106) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 41 条 · 义务](行为规范001.lean#L435) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 43 条 · 义务](行为规范001.lean#L439) · [第 44 条 · 义务](行为规范001.lean#L443) · [第 45 条 · 推动职责核对](条文补录2801.lean#L130) · [第 46 条 · 并列四项任务](条文补录1101.lean#L65) · [第 47 条 · 义务](行为规范001.lean#L447) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 49 条 · 义务](行为规范001.lean#L451) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1201) · [第 51 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 52 条 · 何时开始施行](条文补录001.lean#L99) |
| [新疆维吾尔自治区科技创新条例](原文/新疆维吾尔自治区科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1000) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L58) · [第 7 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L197) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 12 条 · 义务](行为规范001.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L31) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L734) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L708) · [第 17 条 · 义务](行为规范001.lean#L35) · [第 18 条 · 明示义务主体与共同条件](条文补录27201.lean#L261) · [第 19 条 · 义务](行为规范001.lean#L39) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 政策表述与资格](条文补录1901.lean#L125) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 25 条 · 义务](行为规范001.lean#L43) · [第 26 条 · 义务](行为规范001.lean#L47) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 29 条 · 义务](行为规范001.lean#L51) · [第 30 条 · 义务](行为规范001.lean#L55) · [第 31 条 · 义务](行为规范001.lean#L59) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 33 条 · 机关与会议行为对应](条文补录29201.lean#L62) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L772) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L791) · [第 36 条 · 义务](行为规范001.lean#L63) · [第 37 条 · 层级履行核对](条文补录4701.lean#L13) · [第 38 条 · 义务](行为规范001.lean#L67) · [第 39 条 · 义务](行为规范001.lean#L71) · [第 40 条 · 义务](行为规范001.lean#L75) · [第 41 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 42 条 · 前件合读与履行义务](条文补录15303.lean#L1019) · [第 43 条 · 义务](行为规范001.lean#L79) · [第 44 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 45 条 · 义务](行为规范001.lean#L83) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 47 条 · 县级以上职责](条文补录701.lean#L66) · [第 48 条 · 地方制度与区域适用事项](条文补录41401.lean#L568) · [第 49 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L105) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L810) · [第 51 条 · 义务](行为规范001.lean#L87) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 54 条 · 义务](行为规范001.lean#L91) · [第 55 条 · 加强工作](条文补录1701.lean#L12) · [第 56 条 · 县级以上职责](条文补录701.lean#L79) · [第 57 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 58 条 · 办理程度核对](条文补录2501.lean#L65) · [第 59 条 · 义务](行为规范001.lean#L95) · [第 60 条 · 支持事项](条文补录1501.lean#L26) · [第 61 条 · 义务](行为规范001.lean#L99) · [第 62 条 · 义务](行为规范001.lean#L103) · [第 63 条 · 义务](行为规范001.lean#L107) · [第 64 条 · 前件合读与履行义务](条文补录15303.lean#L1037) · [第 65 条 · 县级以上职责](条文补录701.lean#L92) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 67 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 68 条 · 何时开始施行](条文补录14202.lean#L146) |
| [新疆维吾尔自治区通信设施建设和保护条例](原文/新疆维吾尔自治区通信设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14811.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L458) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L462) · [第 7 条 · 两项禁止](条文补录601.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L466) · [第 9 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 10 条 · 并列原则核对](条文补录1401.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L470) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 14 条 · 统筹职责核对](条文补录2801.lean#L156) · [第 15 条 · 无偿办理](条文补录1201.lean#L39) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L1577) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 18 条 · 义务与禁止](条文补录601.lean#L53) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 20 条 · 条件许可行为](条文补录901.lean#L64) · [第 21 条 · 义务](行为规范001.lean#L474) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 23 条 · 清单义务适用](条文补录2001.lean#L27) · [第 24 条 · 条件义务](条文补录401.lean#L119) · [第 25 条 · 分句条件义务](条文补录601.lean#L66) · [第 26 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L159) · [第 27 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L41) · [第 28 条 · 数量下限](条文补录101.lean#L104) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 30 条 · 罚款区间](数值规则.lean#L26) · [第 31 条 · 罚款区间](条文补录001.lean#L112) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L317) · [第 33 条 · 转引依据与办理记录](条文补录14812.lean#L26) · [第 34 条 · 何时开始施行](条文补录14202.lean#L340) |
| [霍尔果斯经济开发区条例](原文/霍尔果斯经济开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 5 条 · 鼓励事项](条文补录1501.lean#L40) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 10 条 · 分项义务](条文补录301.lean#L14) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 14 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L105) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L677) · [第 18 条 · 行为限制对象与共同例外](条文补录27201.lean#L345) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 21 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L458) · [第 23 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 28 条 · 并列原则核对](条文补录1401.lean#L26) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L924) · [第 30 条 · 鼓励事项](条文补录1501.lean#L54) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 32 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 35 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L943) · [第 37 条 · 可选行为记录](条文补录9901.lean#L69) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 39 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 40 条 · 前件合读与履行义务](条文补录15304.lean#L245) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 42 条 · 制定文件](条文补录1601.lean#L142) · [第 43 条 · 鼓励事项](条文补录1501.lean#L68) · [第 44 条 · 推动职责核对](条文补录2801.lean#L169) · [第 45 条 · 首项明确行为的履行义务](条文补录18401.lean#L844) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L962) · [第 47 条 · 何时开始施行](条文补录14202.lean#L525) |
| [关于坚决贯彻落实社会稳定和长治久安总目标坚定维护民族团结坚决反对民族分裂的决议](原文/关于坚决贯彻落实社会稳定和长治久安总目标坚定维护民族团结坚决反对民族分裂的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282187516350) | 待核 | [原文第 30 行](原文/关于坚决贯彻落实社会稳定和长治久安总目标坚定维护民族团结坚决反对民族分裂的决议.md?plain=1#L30) · [节选 · 工作要求](条文节选.lean#L8) |
| [关于强化实施科技兴新  推进创新驱动发展的决定](原文/关于强化实施科技兴新%20%20推进创新驱动发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa801388652c) | 待核 | [原文第 33 行](原文/关于强化实施科技兴新%20%20推进创新驱动发展的决定.md?plain=1#L33) · [节选 · 科技进步与创新的两项作用](条文节选.lean#L33) |
| [关于进一步加强民族团结维护社会稳定为新疆的开发建设创造更加良好的社会环境的决议](原文/关于进一步加强民族团结维护社会稳定为新疆的开发建设创造更加良好的社会环境的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa7af524308b) | 待核 | [原文第 39 行](原文/关于进一步加强民族团结维护社会稳定为新疆的开发建设创造更加良好的社会环境的决议.md?plain=1#L39) · [节选 · 工作要求](条文节选.lean#L53) |
| [新疆维吾尔自治区人民代表大会常务委员会关于1980年在全区开展县级直接选举的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于1980年在全区开展县级直接选举的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016da96e036d2ff4) | 待核 | [原文第 23 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于1980年在全区开展县级直接选举的决议.md?plain=1#L23) · [节选 · 县级直接选举的年度安排](条文节选.lean#L78) |
| [新疆维吾尔自治区人民代表大会常务委员会关于依法严厉打击严重暴力犯罪，坚决维护民族团结和社会稳定的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于依法严厉打击严重暴力犯罪，坚决维护民族团结和社会稳定的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa78195e64fa) | 待核 | [原文第 35 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于依法严厉打击严重暴力犯罪，坚决维护民族团结和社会稳定的决议.md?plain=1#L35) · [节选 · 工作要求](条文节选.lean#L98) |
| [新疆维吾尔自治区人民代表大会常务委员会关于全面使用维吾尔、哈萨克老文字的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于全面使用维吾尔、哈萨克老文字的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3232774f17f6) | 待核 | [原文第 23 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于全面使用维吾尔、哈萨克老文字的决议.md?plain=1#L23) · [节选 · 决议所列两种文字](条文节选.lean#L123) |
| [新疆维吾尔自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d1521141c7d) | 待核 | [原文第 29 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战的决定.md?plain=1#L29) · [节选 · 工作要求](条文节选.lean#L143) |
| [新疆维吾尔自治区人民代表大会常务委员会关于加强经济立法工作的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于加强经济立法工作的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3222db5d17a9) | 待核 | [原文第 25 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于加强经济立法工作的决议.md?plain=1#L25) · [节选 · 工作要求](条文节选.lean#L168) |
| [新疆维吾尔自治区人民代表大会常务委员会关于加强自身建设做好人大工作的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于加强自身建设做好人大工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32275a7d17bd) | 待核 | [原文第 34 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于加强自身建设做好人大工作的决定.md?plain=1#L34) · [节选 · 工作要求](条文节选.lean#L193) |
| [新疆维吾尔自治区人民代表大会常务委员会关于县、乡两级人民代表大会代表选举时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于县、乡两级人民代表大会代表选举时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da98c96e46466) | 待核 | [原文第 25 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于县、乡两级人民代表大会代表选举时间的决定.md?plain=1#L25) · [节选 · 所列选举层级](条文节选.lean#L218) |
| [新疆维吾尔自治区人民代表大会常务委员会关于坚决捍卫宪法和法律尊严依法严厉打击暴力恐怖犯罪的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于坚决捍卫宪法和法律尊严依法严厉打击暴力恐怖犯罪的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa7efa826520) | 待核 | [原文第 31 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于坚决捍卫宪法和法律尊严依法严厉打击暴力恐怖犯罪的决定.md?plain=1#L31) · [节选 · 工作要求](条文节选.lean#L238) |
| [新疆维吾尔自治区人民代表大会常务委员会关于批准自治区人民检察院设立三个派出机构的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于批准自治区人民检察院设立三个派出机构的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016da99810313018) | 待核 | [原文第 23 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于批准自治区人民检察院设立三个派出机构的决议.md?plain=1#L23) · [节选 · 批准设立的派出机构](条文节选.lean#L263) |
| [新疆维吾尔自治区人民代表大会常务委员会关于批准设立阿克苏塔里木地区人民检察院的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于批准设立阿克苏塔里木地区人民检察院的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa81be596532) | 待核 | [原文第 27 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于批准设立阿克苏塔里木地区人民检察院的决议.md?plain=1#L27) · [节选 · 阿克苏塔里木地区人民检察院的定位](条文节选.lean#L285) |
| [新疆维吾尔自治区人民代表大会常务委员会关于授权自治区人大常委会法制委员会承担地方性法规草案统一审议工作的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于授权自治区人大常委会法制委员会承担地方性法规草案统一审议工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa74605664f2) | 待核 | [原文第 24 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于授权自治区人大常委会法制委员会承担地方性法规草案统一审议工作的决定.md?plain=1#L24) · [节选 · 统一审议后提交的两份材料](条文节选.lean#L305) |
| [新疆维吾尔自治区人民代表大会常务委员会关于提高地方立法质量有关事项的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于提高地方立法质量有关事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3236f212180e) | 待核 | [原文第 31 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于提高地方立法质量有关事项的决定.md?plain=1#L31) · [节选 · 原则上不列入修改计划的年限条件](条文节选.lean#L325) |
| [新疆维吾尔自治区人民代表大会常务委员会关于深入学习贯彻落实中央、自治区党委重大决策部署，推进新疆跨越式发展和长治久安的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于深入学习贯彻落实中央、自治区党委重大决策部署，推进新疆跨越式发展和长治久安的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa81a6e430a1) | 待核 | [原文第 33 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于深入学习贯彻落实中央、自治区党委重大决策部署，推进新疆跨越式发展和长治久安的决议.md?plain=1#L33) · [节选 · 组织学习的主体范围](条文节选.lean#L344) |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定伊犁哈萨克自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定伊犁哈萨克自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3234e4541802) | 待核 | [原文第 31 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定伊犁哈萨克自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md?plain=1#L31) · [节选 · 自公布之日起算](条文节选.lean#L364) |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定克拉玛依市、昌吉回族自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定克拉玛依市、昌吉回族自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b4e1e30dd) | 待核 | [原文第 31 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定克拉玛依市、昌吉回族自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md?plain=1#L31) · [节选 · 自公布之日起算](条文节选.lean#L384) |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定博尔塔拉蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定博尔塔拉蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa84f33e6542) | 待核 | [原文第 29 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定博尔塔拉蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md?plain=1#L29) · [节选 · 自公布之日起算](条文节选.lean#L404) |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定哈密市人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定哈密市人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bb00d6eb1) | 待核 | [原文第 24 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定哈密市人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md?plain=1#L24) · [节选 · 自公布之日起算](条文节选.lean#L424) |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定巴音郭楞蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定巴音郭楞蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c54f637d1e76) | 待核 | [原文第 30 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定巴音郭楞蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md?plain=1#L30) · [节选 · 自公布之日起算](条文节选.lean#L444) |
| [新疆维吾尔自治区人民代表大会常务委员会关于紧紧围绕社会稳定和长治久安总目标  进一步发挥人大代表作用的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于紧紧围绕社会稳定和长治久安总目标%20%20进一步发挥人大代表作用的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f322a9f7c17ce) | 待核 | [原文第 51 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于紧紧围绕社会稳定和长治久安总目标%20%20进一步发挥人大代表作用的决议.md?plain=1#L51) · [节选 · 工作要求](条文节选.lean#L464) |
| [新疆维吾尔自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bb2133dd42c34) | 待核 | [原文第 33 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定.md?plain=1#L33) · [节选 · 原机关继续承担职责](条文节选.lean#L489) |
| [新疆维吾尔自治区人民代表大会常务委员会关于自治区资源税具体适用税率、计征方式及减免税办法的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于自治区资源税具体适用税率、计征方式及减免税办法的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a1fb18890412) | 待核 | [原文第 27 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于自治区资源税具体适用税率、计征方式及减免税办法的决定.md?plain=1#L27) · [节选 · 从量计征的资源税目](条文节选.lean#L511) |
| [新疆维吾尔自治区人民代表大会常务委员会关于规章设定行政罚款处罚限额的规定](原文/新疆维吾尔自治区人民代表大会常务委员会关于规章设定行政罚款处罚限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da99b45066487) | 待核 | [原文第 31 行](原文/新疆维吾尔自治区人民代表大会常务委员会关于规章设定行政罚款处罚限额的规定.md?plain=1#L31) · [节选 · 公民非经营活动罚款设定上限](条文节选.lean#L533) |
| [新疆维吾尔自治区农村集体经济审计条例](原文/新疆维吾尔自治区农村集体经济审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c5fb177630f) | 待核 | [原文第 28 行](原文/新疆维吾尔自治区农村集体经济审计条例.md?plain=1#L28) · [节选 · 适用范围](条文节选.lean#L552) |
| [新疆维吾尔自治区实施《中华人民共和国残疾人保障法》办法](原文/新疆维吾尔自治区实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128735d7e3153) | 待核 | [原文第 70 行](原文/新疆维吾尔自治区实施《中华人民共和国残疾人保障法》办法.md?plain=1#L70) · [节选 · 行为要求](条文节选.lean#L572) |
| [新疆维吾尔自治区电话和互联网用户真实身份信息登记管理条例](原文/新疆维吾尔自治区电话和互联网用户真实身份信息登记管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282598b067ff) | 待核 | [原文第 27 行](原文/新疆维吾尔自治区电话和互联网用户真实身份信息登记管理条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L597) |
| [新疆维吾尔自治区第五届人民代表大会第五次会议关于大会议案工作的决定](原文/新疆维吾尔自治区第五届人民代表大会第五次会议关于大会议案工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3210b4661762) | 待核 | [原文第 23 行](原文/新疆维吾尔自治区第五届人民代表大会第五次会议关于大会议案工作的决定.md?plain=1#L23) · [节选 · 代表提出议案](条文节选.lean#L617) |
| [新疆维吾尔自治区第五届人民代表大会第五次会议关于新疆维吾尔自治区第六届人民代表大会代表名额和选举问题的决议](原文/新疆维吾尔自治区第五届人民代表大会第五次会议关于新疆维吾尔自治区第六届人民代表大会代表名额和选举问题的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da96b901d6457) | 待核 | [原文第 29 行](原文/新疆维吾尔自治区第五届人民代表大会第五次会议关于新疆维吾尔自治区第六届人民代表大会代表名额和选举问题的决议.md?plain=1#L29) · [节选 · 人口特少县和自治县的代表名额下限](条文节选.lean#L639) |
| [新疆维吾尔自治区第六届人民代表大会第二次会议关于认真实施《中华人民共和国民族区域自治法》的决议](原文/新疆维吾尔自治区第六届人民代表大会第二次会议关于认真实施《中华人民共和国民族区域自治法》的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016da996be083011) | 待核 | [原文第 31 行](原文/新疆维吾尔自治区第六届人民代表大会第二次会议关于认真实施《中华人民共和国民族区域自治法》的决议.md?plain=1#L31) · [节选 · 决议中的人才培养对象](条文节选.lean#L658) |
| [新疆维吾尔自治区第六届人民代表大会第六次会议关于代表提出议案及其审议程序的决定](原文/新疆维吾尔自治区第六届人民代表大会第六次会议关于代表提出议案及其审议程序的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f320af111174a) | 待核 | [原文第 29 行](原文/新疆维吾尔自治区第六届人民代表大会第六次会议关于代表提出议案及其审议程序的决定.md?plain=1#L29) · [节选 · 代表联名提出议案的人数门槛](条文节选.lean#L680) |
| [新疆维吾尔自治区第六届人民代表大会第六次会议关于新疆维吾尔自治区第七届人民代表大会代表名额和选举问题的决议](原文/新疆维吾尔自治区第六届人民代表大会第六次会议关于新疆维吾尔自治区第七届人民代表大会代表名额和选举问题的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da9932c2d6478) | 待核 | [原文第 30 行](原文/新疆维吾尔自治区第六届人民代表大会第六次会议关于新疆维吾尔自治区第七届人民代表大会代表名额和选举问题的决议.md?plain=1#L30) · [节选 · 第七届自治区代表名额](条文节选.lean#L699) |
| [新疆维吾尔自治区第十二届人民代表大会常务委员会关于加强自身建设、提高工作水平的决定](原文/新疆维吾尔自治区第十二届人民代表大会常务委员会关于加强自身建设、提高工作水平的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f320dfd0b1755) | 待核 | [原文第 43 行](原文/新疆维吾尔自治区第十二届人民代表大会常务委员会关于加强自身建设、提高工作水平的决定.md?plain=1#L43) · [节选 · 实施情况监督的两类对象](条文节选.lean#L718) |
| [新疆维吾尔自治区语言文字工作条例](原文/新疆维吾尔自治区语言文字工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288789573ee9) | 待核 | [原文第 101 行](原文/新疆维吾尔自治区语言文字工作条例.md?plain=1#L101) · [节选 · 禁止](条文节选.lean#L738) |
| [新疆维吾尔自治区非物质文化遗产保护条例](原文/新疆维吾尔自治区非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71decdf02df6) | 待核 | [原文第 27 行](原文/新疆维吾尔自治区非物质文化遗产保护条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L763) |
