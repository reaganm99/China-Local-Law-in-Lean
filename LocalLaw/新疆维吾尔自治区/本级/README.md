# 新疆维吾尔自治区地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **210 件**。其中 174 件合计 **7,136 条**，36 件条数待核。已开始 46 件，含 249 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中国（新疆）自由贸易试验区条例](原文/中国（新疆）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b) | 62 | [15](中国（新疆）自由贸易试验区条例.lean#L11) · [59](中国（新疆）自由贸易试验区条例.lean#L32) |
| [喀什经济开发区条例](原文/喀什经济开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd) | 41 | [29](喀什经济开发区条例.lean#L11) · [35](喀什经济开发区条例.lean#L27) |
| [库车经济技术开发区条例](原文/库车经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553) | 20 | [13](库车经济技术开发区条例.lean#L11) · [19](库车经济技术开发区条例.lean#L37) |
| [新疆塔城重点开发开放试验区条例](原文/新疆塔城重点开发开放试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54) | 52 | [20](新疆塔城重点开发开放试验区条例.lean#L11) · [48](新疆塔城重点开发开放试验区条例.lean#L27) |
| [新疆维吾尔自治区专业技术人员继续教育条例](原文/新疆维吾尔自治区专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302) | 25 | [11](新疆维吾尔自治区专业技术人员继续教育条例.lean#L11) · [17](新疆维吾尔自治区专业技术人员继续教育条例.lean#L30) |
| [新疆维吾尔自治区专利促进与保护条例](原文/新疆维吾尔自治区专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5) | 46 | [14](新疆维吾尔自治区专利促进与保护条例.lean#L11) · [27](新疆维吾尔自治区专利促进与保护条例.lean#L28) |
| [新疆维吾尔自治区中医药条例](原文/新疆维吾尔自治区中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038) | 56 | [46](新疆维吾尔自治区中医药条例.lean#L11) · [47](新疆维吾尔自治区中医药条例.lean#L28) |
| [新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例](原文/新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb) | 47 | [14](新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例.lean#L11) · [22](新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例.lean#L34) |
| [新疆维吾尔自治区产品质量监督条例](原文/新疆维吾尔自治区产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b) | 35 | [9](新疆维吾尔自治区产品质量监督条例.lean#L11) · [11](新疆维吾尔自治区产品质量监督条例.lean#L29) |
| [新疆维吾尔自治区人口与计划生育条例](原文/新疆维吾尔自治区人口与计划生育条例.md) | [法源](https://wjw.xinjiang.gov.cn/hfpc/zcwj/202206/08522918e7484cdc9813a66a90635d3b.shtml) | 44 | [20](新疆维吾尔自治区人口与计划生育条例.lean#L14) |
| [新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则](原文/新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda) | 28 | [7](新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则.lean#L11) · [12](新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则.lean#L32) |
| [新疆维吾尔自治区人民代表大会代表议案处理办法](原文/新疆维吾尔自治区人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa) | 21 | [5](新疆维吾尔自治区人民代表大会代表议案处理办法.lean#L11) · [11](新疆维吾尔自治区人民代表大会代表议案处理办法.lean#L36) |
| [新疆维吾尔自治区人民代表大会常务委员会人事任免办法](原文/新疆维吾尔自治区人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9) | 39 | [19](新疆维吾尔自治区人民代表大会常务委员会人事任免办法.lean#L11) · [37](新疆维吾尔自治区人民代表大会常务委员会人事任免办法.lean#L26) |
| [新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例](原文/新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265) | 11 | [3](新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例.lean#L11) · [4](新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例.lean#L28) |
| [新疆维吾尔自治区人民代表大会常务委员会组成人员守则](原文/新疆维吾尔自治区人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8) | 19 | [8](新疆维吾尔自治区人民代表大会常务委员会组成人员守则.lean#L11) · [17](新疆维吾尔自治区人民代表大会常务委员会组成人员守则.lean#L24) |
| [新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定](原文/新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913) | 25 | [9](新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [13](新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定.lean#L39) |
| [新疆维吾尔自治区人民代表大会常务委员会议事规则](原文/新疆维吾尔自治区人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f) | 52 | [7](新疆维吾尔自治区人民代表大会常务委员会议事规则.lean#L11) · [11](新疆维吾尔自治区人民代表大会常务委员会议事规则.lean#L29) |
| [新疆维吾尔自治区人民调解条例](原文/新疆维吾尔自治区人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2) | 47 | [25](新疆维吾尔自治区人民调解条例.lean#L11) · [30](新疆维吾尔自治区人民调解条例.lean#L30) |
| [新疆维吾尔自治区优化营商环境条例](原文/新疆维吾尔自治区优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488) | 65 | [17](新疆维吾尔自治区优化营商环境条例.lean#L11) · [31](新疆维吾尔自治区优化营商环境条例.lean#L28) |
| [新疆维吾尔自治区体育发展条例](原文/新疆维吾尔自治区体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d) | 44 | [16](新疆维吾尔自治区体育发展条例.lean#L11) · [18](新疆维吾尔自治区体育发展条例.lean#L39) |
| [新疆维吾尔自治区便民警务站条例](原文/新疆维吾尔自治区便民警务站条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f) | 20 | [6](新疆维吾尔自治区便民警务站条例.lean#L11) · [7](新疆维吾尔自治区便民警务站条例.lean#L28) |
| [新疆维吾尔自治区促进政务服务便利化条例](原文/新疆维吾尔自治区促进政务服务便利化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281) | 49 | [17](新疆维吾尔自治区促进政务服务便利化条例.lean#L11) · [19](新疆维吾尔自治区促进政务服务便利化条例.lean#L40) |
| [新疆维吾尔自治区促进新型墙体材料发展应用条例](原文/新疆维吾尔自治区促进新型墙体材料发展应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2) | 20 | [11](新疆维吾尔自治区促进新型墙体材料发展应用条例.lean#L11) · [17](新疆维吾尔自治区促进新型墙体材料发展应用条例.lean#L30) |
| [新疆维吾尔自治区保守国家秘密条例](原文/新疆维吾尔自治区保守国家秘密条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc) | 45 | [11](新疆维吾尔自治区保守国家秘密条例.lean#L11) · [33](新疆维吾尔自治区保守国家秘密条例.lean#L26) |
| [新疆维吾尔自治区信息化促进条例](原文/新疆维吾尔自治区信息化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab) | 48 | [4](新疆维吾尔自治区信息化促进条例.lean#L11) · [8](新疆维吾尔自治区信息化促进条例.lean#L26) |
| [新疆维吾尔自治区宗教事务条例](原文/新疆维吾尔自治区宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1) | 78 | [22](新疆维吾尔自治区宗教事务条例.lean#L11) · [56](新疆维吾尔自治区宗教事务条例.lean#L35) |
| [新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法](原文/新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed) | 57 | [10](新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法.lean#L11) · [11](新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法.lean#L36) |
| [新疆维吾尔自治区实施《中华人民共和国人民防空法》办法](原文/新疆维吾尔自治区实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185) | 36 | [7](新疆维吾尔自治区实施《中华人民共和国人民防空法》办法.lean#L11) · [19](新疆维吾尔自治区实施《中华人民共和国人民防空法》办法.lean#L32) |
| [新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法](原文/新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660) | 38 | [8](新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法.lean#L11) · [26](新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法.lean#L43) |
| [新疆维吾尔自治区实施《中华人民共和国公路法》办法](原文/新疆维吾尔自治区实施《中华人民共和国公路法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4) | 34 | [5](新疆维吾尔自治区实施《中华人民共和国公路法》办法.lean#L11) · [21](新疆维吾尔自治区实施《中华人民共和国公路法》办法.lean#L32) |
| [新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法](原文/新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9) | 16 | [7](新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法.lean#L11) · [12](新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法.lean#L27) |
| [新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法](原文/新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3) | 36 | [18](新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法.lean#L11) · [23](新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法.lean#L32) |
| [新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法](原文/新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86) | 39 | [5](新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法.lean#L11) · [13](新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法.lean#L27) |
| [新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法](原文/新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7) | 39 | [13](新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法.lean#L11) · [19](新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法.lean#L40) |
| [新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法](原文/新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae) | 42 | [5](新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法.lean#L11) · [10](新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法.lean#L28) |
| [新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法](原文/新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072) | 38 | [8](新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法.lean#L11) · [25](新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法.lean#L29) |
| [新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法](原文/新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216) | 64 | [47](新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法.lean#L11) · [50](新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法.lean#L27) |
| [新疆维吾尔自治区乡村振兴促进条例](原文/新疆维吾尔自治区乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7) | 62 | [第 6 条 · 义务](行为规范001.lean#L114) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 10 条 · 义务](行为规范001.lean#L122) · [第 11 条 · 义务](行为规范001.lean#L126) · [第 12 条 · 义务](行为规范001.lean#L130) · [第 13 条 · 义务](行为规范001.lean#L134) · [第 15 条 · 义务](行为规范001.lean#L138) · [第 16 条 · 义务](行为规范001.lean#L142) · [第 17 条 · 义务](行为规范001.lean#L146) · [第 18 条 · 义务](行为规范001.lean#L150) · [第 19 条 · 义务](行为规范001.lean#L154) · [第 20 条 · 义务](行为规范001.lean#L158) · [第 21 条 · 义务](行为规范001.lean#L162) · [第 23 条 · 义务](行为规范001.lean#L166) · [第 24 条 · 义务](行为规范001.lean#L170) · [第 25 条 · 义务](行为规范001.lean#L174) · [第 26 条 · 义务](行为规范001.lean#L178) · [第 27 条 · 义务](行为规范001.lean#L182) · [第 29 条 · 义务](行为规范001.lean#L186) · [第 30 条 · 义务](行为规范001.lean#L190) · [第 31 条 · 义务](行为规范001.lean#L194) · [第 32 条 · 义务](行为规范001.lean#L198) · [第 33 条 · 义务](行为规范001.lean#L202) · [第 34 条 · 义务](行为规范001.lean#L206) · [第 35 条 · 义务](行为规范001.lean#L210) · [第 36 条 · 义务](行为规范001.lean#L214) · [第 37 条 · 义务](行为规范001.lean#L218) · [第 38 条 · 各级职责](条文补录701.lean#L14) · [第 39 条 · 并列三项任务](条文补录1101.lean#L13) · [第 41 条 · 义务](行为规范001.lean#L222) · [第 42 条 · 义务](行为规范001.lean#L226) · [第 43 条 · 义务](行为规范001.lean#L230) · [第 44 条 · 义务](行为规范001.lean#L234) · [第 45 条 · 义务](行为规范001.lean#L238) · [第 46 条 · 义务](行为规范001.lean#L242) · [第 47 条 · 义务](行为规范001.lean#L246) · [第 48 条 · 义务](行为规范001.lean#L250) · [第 49 条 · 义务](行为规范001.lean#L254) · [第 50 条 · 义务](行为规范001.lean#L258) · [第 52 条 · 义务](行为规范001.lean#L262) · [第 53 条 · 义务](行为规范001.lean#L266) · [第 54 条 · 义务](行为规范001.lean#L270) · [第 56 条 · 义务](行为规范001.lean#L274) · [第 58 条 · 县级以上职责](条文补录701.lean#L27) · [第 59 条 · 周期办理](条文补录1201.lean#L13) · [第 62 条 · 施行日](条文补录001.lean#L14) |
| [新疆维吾尔自治区人民代表大会及其常务委员会立法条例](原文/新疆维吾尔自治区人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28) | 78 | [第 9 条 · 并列两项任务](条文补录1101.lean#L26) · [第 31 条 · 分句条件义务](条文补录601.lean#L14) · [第 32 条 · 分句条件义务](条文补录601.lean#L27) · [第 39 条 · 条件义务](条文补录401.lean#L15) · [第 43 条 · 数量下限](条文补录101.lean#L13) · [第 54 条 · 义务](行为规范001.lean#L281) · [第 61 条 · 期限余量](数值规则.lean#L11) · [第 68 条 · 过半数](条文补录101.lean#L24) · [第 69 条 · 及时办理](条文补录1201.lean#L26) · [第 70 条 · 义务](行为规范001.lean#L285) · [第 72 条 · 条件许可行为](条文补录901.lean#L12) · [第 73 条 · 日数余量](条文补录001.lean#L27) |
| [新疆维吾尔自治区人民代表大会议事规则](原文/新疆维吾尔自治区人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1) | 62 | [第 6 条 · 比例下限](条文补录101.lean#L37) · [第 11 条 · 过半数](条文补录101.lean#L50) · [第 13 条 · 过半数](条文补录101.lean#L64) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 条件义务](条文补录401.lean#L41) · [第 19 条 · 条件许可行为](条文补录901.lean#L25) · [第 33 条 · 数量上限](条文补录101.lean#L79) · [第 41 条 · 阶段义务](条文补录501.lean#L15) · [第 45 条 · 条件义务](条文补录401.lean#L54) · [第 50 条 · 条件义务](条文补录401.lean#L67) · [第 52 条 · 主体许可行为](条文补录901.lean#L38) · [第 53 条 · 条件义务](条文补录401.lean#L80) · [第 54 条 · 义务](行为规范001.lean#L12) · [第 59 条 · 过半数](条文补录101.lean#L90) |
| [新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定](原文/新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55) | 11 | [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) |
| [新疆维吾尔自治区民族团结进步模范区创建条例](原文/新疆维吾尔自治区民族团结进步模范区创建条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42) | 63 | [第 8 条 · 禁止](行为规范001.lean#L292) · [第 9 条 · 义务](行为规范001.lean#L296) · [第 10 条 · 义务](行为规范001.lean#L300) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L304) · [第 13 条 · 义务](行为规范001.lean#L308) · [第 14 条 · 义务](行为规范001.lean#L312) · [第 15 条 · 义务](行为规范001.lean#L316) · [第 16 条 · 义务](行为规范001.lean#L320) · [第 17 条 · 义务](行为规范001.lean#L324) · [第 18 条 · 义务](行为规范001.lean#L328) · [第 19 条 · 义务](行为规范001.lean#L332) · [第 20 条 · 义务](行为规范001.lean#L336) · [第 21 条 · 义务](行为规范001.lean#L340) · [第 22 条 · 义务](行为规范001.lean#L344) · [第 23 条 · 义务](行为规范001.lean#L348) · [第 25 条 · 义务](行为规范001.lean#L352) · [第 26 条 · 义务](行为规范001.lean#L356) · [第 27 条 · 直接负责事项](条文补录801.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L360) · [第 35 条 · 义务](行为规范001.lean#L364) · [第 42 条 · 义务](行为规范001.lean#L368) · [第 44 条 · 义务](行为规范001.lean#L372) · [第 45 条 · 义务](行为规范001.lean#L376) · [第 46 条 · 义务](行为规范001.lean#L380) · [第 47 条 · 全部条件](条文补录001.lean#L40) · [第 48 条 · 全部条件](条文补录001.lean#L65) · [第 49 条 · 条件义务](条文补录401.lean#L93) · [第 54 条 · 义务](行为规范001.lean#L384) · [第 55 条 · 义务](行为规范001.lean#L388) · [第 56 条 · 义务](行为规范001.lean#L392) · [第 57 条 · 义务](行为规范001.lean#L396) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 63 条 · 施行日](条文补录001.lean#L86) |
| [新疆维吾尔自治区矛盾纠纷多元化解条例](原文/新疆维吾尔自治区矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a) | 52 | [第 10 条 · 义务](行为规范001.lean#L403) · [第 12 条 · 并列三项任务](条文补录1101.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L407) · [第 14 条 · 义务](行为规范001.lean#L411) · [第 15 条 · 义务](行为规范001.lean#L415) · [第 16 条 · 义务](行为规范001.lean#L419) · [第 19 条 · 义务](行为规范001.lean#L423) · [第 21 条 · 并列三项任务](条文补录1101.lean#L52) · [第 23 条 · 各级职责](条文补录701.lean#L53) · [第 24 条 · 义务](行为规范001.lean#L427) · [第 26 条 · 义务](行为规范001.lean#L431) · [第 35 条 · 条件许可行为](条文补录901.lean#L51) · [第 39 条 · 条件义务](条文补录401.lean#L106) · [第 41 条 · 义务](行为规范001.lean#L435) · [第 43 条 · 义务](行为规范001.lean#L439) · [第 44 条 · 义务](行为规范001.lean#L443) · [第 46 条 · 并列四项任务](条文补录1101.lean#L65) · [第 47 条 · 义务](行为规范001.lean#L447) · [第 49 条 · 义务](行为规范001.lean#L451) · [第 52 条 · 施行日](条文补录001.lean#L99) |
| [新疆维吾尔自治区科技创新条例](原文/新疆维吾尔自治区科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f) | 68 | [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 12 条 · 义务](行为规范001.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 义务](行为规范001.lean#L35) · [第 19 条 · 义务](行为规范001.lean#L39) · [第 25 条 · 义务](行为规范001.lean#L43) · [第 26 条 · 义务](行为规范001.lean#L47) · [第 29 条 · 义务](行为规范001.lean#L51) · [第 30 条 · 义务](行为规范001.lean#L55) · [第 31 条 · 义务](行为规范001.lean#L59) · [第 36 条 · 义务](行为规范001.lean#L63) · [第 38 条 · 义务](行为规范001.lean#L67) · [第 39 条 · 义务](行为规范001.lean#L71) · [第 40 条 · 义务](行为规范001.lean#L75) · [第 43 条 · 义务](行为规范001.lean#L79) · [第 45 条 · 义务](行为规范001.lean#L83) · [第 47 条 · 县级以上职责](条文补录701.lean#L66) · [第 51 条 · 义务](行为规范001.lean#L87) · [第 54 条 · 义务](行为规范001.lean#L91) · [第 56 条 · 县级以上职责](条文补录701.lean#L79) · [第 59 条 · 义务](行为规范001.lean#L95) · [第 61 条 · 义务](行为规范001.lean#L99) · [第 62 条 · 义务](行为规范001.lean#L103) · [第 63 条 · 义务](行为规范001.lean#L107) · [第 65 条 · 县级以上职责](条文补录701.lean#L92) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L26) |
| [新疆维吾尔自治区通信设施建设和保护条例](原文/新疆维吾尔自治区通信设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522) | 34 | [第 4 条 · 义务](行为规范001.lean#L458) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L462) · [第 7 条 · 两项禁止](条文补录601.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L466) · [第 10 条 · 并列原则核对](条文补录1401.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L470) · [第 15 条 · 无偿办理](条文补录1201.lean#L39) · [第 18 条 · 义务与禁止](条文补录601.lean#L53) · [第 20 条 · 条件许可行为](条文补录901.lean#L64) · [第 21 条 · 义务](行为规范001.lean#L474) · [第 24 条 · 条件义务](条文补录401.lean#L119) · [第 25 条 · 分句条件义务](条文补录601.lean#L66) · [第 28 条 · 数量下限](条文补录101.lean#L104) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 30 条 · 罚款区间](数值规则.lean#L26) · [第 31 条 · 罚款区间](条文补录001.lean#L112) |
| [霍尔果斯经济开发区条例](原文/霍尔果斯经济开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc) | 47 | [第 10 条 · 分项义务](条文补录301.lean#L14) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 28 条 · 并列原则核对](条文补录1401.lean#L26) |
| [关于坚决贯彻落实社会稳定和长治久安总目标坚定维护民族团结坚决反对民族分裂的决议](原文/关于坚决贯彻落实社会稳定和长治久安总目标坚定维护民族团结坚决反对民族分裂的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282187516350) | 待核 | — |
| [关于强化实施科技兴新  推进创新驱动发展的决定](原文/关于强化实施科技兴新%20%20推进创新驱动发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa801388652c) | 待核 | — |
| [关于进一步加强民族团结维护社会稳定为新疆的开发建设创造更加良好的社会环境的决议](原文/关于进一步加强民族团结维护社会稳定为新疆的开发建设创造更加良好的社会环境的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa7af524308b) | 待核 | — |
| [博尔塔拉蒙古自治州城市机动车停车场管理条例](原文/博尔塔拉蒙古自治州城市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7) | 29 | — |
| [新疆维吾尔自治区义务植树条例](原文/新疆维吾尔自治区义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514) | 23 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于1980年在全区开展县级直接选举的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于1980年在全区开展县级直接选举的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016da96e036d2ff4) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于依法严厉打击严重暴力犯罪，坚决维护民族团结和社会稳定的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于依法严厉打击严重暴力犯罪，坚决维护民族团结和社会稳定的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa78195e64fa) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于全面使用维吾尔、哈萨克老文字的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于全面使用维吾尔、哈萨克老文字的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3232774f17f6) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d1521141c7d) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于加强经济立法工作的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于加强经济立法工作的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3222db5d17a9) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于加强自身建设做好人大工作的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于加强自身建设做好人大工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32275a7d17bd) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于县、乡两级人民代表大会代表选举时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于县、乡两级人民代表大会代表选举时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da98c96e46466) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于坚决捍卫宪法和法律尊严依法严厉打击暴力恐怖犯罪的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于坚决捍卫宪法和法律尊严依法严厉打击暴力恐怖犯罪的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa7efa826520) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于批准自治区人民检察院设立三个派出机构的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于批准自治区人民检察院设立三个派出机构的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016da99810313018) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于批准设立阿克苏塔里木地区人民检察院的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于批准设立阿克苏塔里木地区人民检察院的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa81be596532) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于授权自治区人大常委会法制委员会承担地方性法规草案统一审议工作的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于授权自治区人大常委会法制委员会承担地方性法规草案统一审议工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa74605664f2) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于提高地方立法质量有关事项的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于提高地方立法质量有关事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3236f212180e) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于深入学习贯彻落实中央、自治区党委重大决策部署，推进新疆跨越式发展和长治久安的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于深入学习贯彻落实中央、自治区党委重大决策部署，推进新疆跨越式发展和长治久安的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa81a6e430a1) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定伊犁哈萨克自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定伊犁哈萨克自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3234e4541802) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定克拉玛依市、昌吉回族自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定克拉玛依市、昌吉回族自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b4e1e30dd) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定博尔塔拉蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定博尔塔拉蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa84f33e6542) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定哈密市人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定哈密市人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bb00d6eb1) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于确定巴音郭楞蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于确定巴音郭楞蒙古自治州人民代表大会及其常务委员会开始制定地方性法规的时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c54f637d1e76) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于紧紧围绕社会稳定和长治久安总目标  进一步发挥人大代表作用的决议](原文/新疆维吾尔自治区人民代表大会常务委员会关于紧紧围绕社会稳定和长治久安总目标%20%20进一步发挥人大代表作用的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f322a9f7c17ce) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bb2133dd42c34) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于自治区资源税具体适用税率、计征方式及减免税办法的决定](原文/新疆维吾尔自治区人民代表大会常务委员会关于自治区资源税具体适用税率、计征方式及减免税办法的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a1fb18890412) | 待核 | — |
| [新疆维吾尔自治区人民代表大会常务委员会关于规章设定行政罚款处罚限额的规定](原文/新疆维吾尔自治区人民代表大会常务委员会关于规章设定行政罚款处罚限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da99b45066487) | 待核 | — |
| [新疆维吾尔自治区信访条例](原文/新疆维吾尔自治区信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251) | 19 | — |
| [新疆维吾尔自治区公共图书馆条例](原文/新疆维吾尔自治区公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed) | 35 | — |
| [新疆维吾尔自治区公路建设工程质量监督管理条例](原文/新疆维吾尔自治区公路建设工程质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31) | 49 | — |
| [新疆维吾尔自治区关键信息基础设施安全保护条例](原文/新疆维吾尔自治区关键信息基础设施安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa) | 23 | — |
| [新疆维吾尔自治区农业机械化促进条例](原文/新疆维吾尔自治区农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2) | 44 | — |
| [新疆维吾尔自治区农业机械安全监督管理条例](原文/新疆维吾尔自治区农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9) | 32 | — |
| [新疆维吾尔自治区农村公路条例](原文/新疆维吾尔自治区农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be) | 50 | — |
| [新疆维吾尔自治区农村集体经济审计条例](原文/新疆维吾尔自治区农村集体经济审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c5fb177630f) | 待核 | — |
| [新疆维吾尔自治区农村集体经济组织资产管理条例](原文/新疆维吾尔自治区农村集体经济组织资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb) | 27 | — |
| [新疆维吾尔自治区农田地膜管理条例](原文/新疆维吾尔自治区农田地膜管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036) | 25 | — |
| [新疆维吾尔自治区农田水利条例](原文/新疆维吾尔自治区农田水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e) | 29 | — |
| [新疆维吾尔自治区南疆地区普及高中阶段教育条例](原文/新疆维吾尔自治区南疆地区普及高中阶段教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d) | 32 | — |
| [新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例](原文/新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05) | 31 | — |
| [新疆维吾尔自治区厂务公开条例](原文/新疆维吾尔自治区厂务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281) | 18 | — |
| [新疆维吾尔自治区历史文化名城街区和历史建筑保护条例](原文/新疆维吾尔自治区历史文化名城街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300) | 34 | — |
| [新疆维吾尔自治区去极端化条例](原文/新疆维吾尔自治区去极端化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171) | 52 | — |
| [新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则](原文/新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30) | 49 | — |
| [新疆维吾尔自治区发展规划条例](原文/新疆维吾尔自治区发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e) | 45 | — |
| [新疆维吾尔自治区口岸经济发展促进条例](原文/新疆维吾尔自治区口岸经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe) | 43 | — |
| [新疆维吾尔自治区司法鉴定条例](原文/新疆维吾尔自治区司法鉴定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5) | 68 | — |
| [新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例](原文/新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320) | 58 | — |
| [新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例](原文/新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5) | 20 | — |
| [新疆维吾尔自治区商品交易市场管理条例](原文/新疆维吾尔自治区商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0) | 49 | — |
| [新疆维吾尔自治区喀什古城保护条例](原文/新疆维吾尔自治区喀什古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1) | 30 | — |
| [新疆维吾尔自治区国家建设项目审计监督条例](原文/新疆维吾尔自治区国家建设项目审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c) | 21 | — |
| [新疆维吾尔自治区国防教育条例](原文/新疆维吾尔自治区国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165) | 25 | — |
| [新疆维吾尔自治区地下水资源管理条例](原文/新疆维吾尔自治区地下水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3) | 35 | — |
| [新疆维吾尔自治区地质灾害防治条例](原文/新疆维吾尔自治区地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4) | 36 | — |
| [新疆维吾尔自治区地质环境保护条例](原文/新疆维吾尔自治区地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9) | 31 | — |
| [新疆维吾尔自治区坎儿井保护条例](原文/新疆维吾尔自治区坎儿井保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3) | 35 | — |
| [新疆维吾尔自治区城市房屋权属登记条例](原文/新疆维吾尔自治区城市房屋权属登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6) | 68 | — |
| [新疆维吾尔自治区城镇供热条例](原文/新疆维吾尔自治区城镇供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d) | 48 | — |
| [新疆维吾尔自治区城镇生活垃圾管理条例](原文/新疆维吾尔自治区城镇生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e) | 47 | — |
| [新疆维吾尔自治区塔里木河流域水资源管理条例](原文/新疆维吾尔自治区塔里木河流域水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76) | 47 | — |
| [新疆维吾尔自治区大气污染防治条例](原文/新疆维吾尔自治区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b) | 69 | — |
| [新疆维吾尔自治区天山自然遗产地保护条例](原文/新疆维吾尔自治区天山自然遗产地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0) | 34 | — |
| [新疆维吾尔自治区奶业条例](原文/新疆维吾尔自治区奶业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300) | 45 | — |
| [新疆维吾尔自治区妇女权益保障条例](原文/新疆维吾尔自治区妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645) | 35 | — |
| [新疆维吾尔自治区安全生产条例](原文/新疆维吾尔自治区安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6) | 47 | — |
| [新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7) | 76 | — |
| [新疆维吾尔自治区实施《中华人民共和国国家安全法》办法](原文/新疆维吾尔自治区实施《中华人民共和国国家安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639) | 38 | — |
| [新疆维吾尔自治区实施《中华人民共和国土地管理法》办法](原文/新疆维吾尔自治区实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee) | 59 | — |
| [新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法](原文/新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5) | 66 | — |
| [新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法](原文/新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59) | 29 | — |
| [新疆维吾尔自治区实施《中华人民共和国就业促进法》办法](原文/新疆维吾尔自治区实施《中华人民共和国就业促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983) | 59 | — |
| [新疆维吾尔自治区实施《中华人民共和国工会法》办法](原文/新疆维吾尔自治区实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a) | 38 | — |
| [新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法](原文/新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50) | 26 | — |
| [新疆维吾尔自治区实施《中华人民共和国教师法》若干规定](原文/新疆维吾尔自治区实施《中华人民共和国教师法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7) | 30 | — |
| [新疆维吾尔自治区实施《中华人民共和国文物保护法》办法](原文/新疆维吾尔自治区实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca) | 38 | — |
| [新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法](原文/新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1) | 29 | — |
| [新疆维吾尔自治区实施《中华人民共和国档案法》办法](原文/新疆维吾尔自治区实施《中华人民共和国档案法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3) | 46 | — |
| [新疆维吾尔自治区实施《中华人民共和国残疾人保障法》办法](原文/新疆维吾尔自治区实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128735d7e3153) | 待核 | — |
| [新疆维吾尔自治区实施《中华人民共和国水土保持法》办法](原文/新疆维吾尔自治区实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2) | 38 | — |
| [新疆维吾尔自治区实施《中华人民共和国水法》办法](原文/新疆维吾尔自治区实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7) | 38 | — |
| [新疆维吾尔自治区实施《中华人民共和国测绘法》办法](原文/新疆维吾尔自治区实施《中华人民共和国测绘法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb) | 46 | — |
| [新疆维吾尔自治区实施《中华人民共和国渔业法》办法](原文/新疆维吾尔自治区实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e) | 26 | — |
| [新疆维吾尔自治区实施《中华人民共和国煤炭法》办法](原文/新疆维吾尔自治区实施《中华人民共和国煤炭法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331) | 28 | — |
| [新疆维吾尔自治区实施《中华人民共和国献血法》若干规定](原文/新疆维吾尔自治区实施《中华人民共和国献血法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25) | 14 | — |
| [新疆维吾尔自治区实施《中华人民共和国种子法》办法](原文/新疆维吾尔自治区实施《中华人民共和国种子法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b) | 47 | — |
| [新疆维吾尔自治区实施《中华人民共和国节约能源法》办法](原文/新疆维吾尔自治区实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d) | 44 | — |
| [新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法](原文/新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248) | 92 | — |
| [新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法](原文/新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd) | 27 | — |
| [新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法](原文/新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb) | 40 | — |
| [新疆维吾尔自治区实施《中华人民共和国防洪法》办法](原文/新疆维吾尔自治区实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def) | 40 | — |
| [新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法](原文/新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a) | 50 | — |
| [新疆维吾尔自治区实施宪法宣誓制度办法](原文/新疆维吾尔自治区实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016787cd0e441c41) | 9 | — |
| [新疆维吾尔自治区家庭教育促进条例](原文/新疆维吾尔自治区家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653) | 32 | — |
| [新疆维吾尔自治区平原天然林保护条例](原文/新疆维吾尔自治区平原天然林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32) | 36 | — |
| [新疆维吾尔自治区平安建设条例](原文/新疆维吾尔自治区平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60) | 58 | — |
| [新疆维吾尔自治区建筑市场管理条例](原文/新疆维吾尔自治区建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1) | 44 | — |
| [新疆维吾尔自治区志愿服务条例](原文/新疆维吾尔自治区志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d) | 37 | — |
| [新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定](原文/新疆维吾尔自治区执行《中华人民共和国收养法》的补充规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6ce997516185) | 5 | — |
| [新疆维吾尔自治区数据条例](原文/新疆维吾尔自治区数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227) | 64 | — |
| [新疆维吾尔自治区旅游促进条例](原文/新疆维吾尔自治区旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10) | 64 | — |
| [新疆维吾尔自治区未成年人保护条例](原文/新疆维吾尔自治区未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a) | 54 | — |
| [新疆维吾尔自治区村民委员会选举办法](原文/新疆维吾尔自治区村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0) | 50 | — |
| [新疆维吾尔自治区标准化条例](原文/新疆维吾尔自治区标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab) | 54 | — |
| [新疆维吾尔自治区棉花质量促进条例](原文/新疆维吾尔自治区棉花质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927) | 37 | — |
| [新疆维吾尔自治区民族团结进步工作条例](原文/新疆维吾尔自治区民族团结进步工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3) | 60 | — |
| [新疆维吾尔自治区民用爆炸物品安全管理条例](原文/新疆维吾尔自治区民用爆炸物品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec) | 21 | — |
| [新疆维吾尔自治区气候资源保护和开发利用条例](原文/新疆维吾尔自治区气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3) | 44 | — |
| [新疆维吾尔自治区气象灾害防御条例](原文/新疆维吾尔自治区气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed) | 40 | — |
| [新疆维吾尔自治区河道管理条例](原文/新疆维吾尔自治区河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356) | 37 | — |
| [新疆维吾尔自治区法治宣传教育条例](原文/新疆维吾尔自治区法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18) | 38 | — |
| [新疆维吾尔自治区流动人口服务管理条例](原文/新疆维吾尔自治区流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96) | 38 | — |
| [新疆维吾尔自治区消防条例](原文/新疆维吾尔自治区消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee) | 82 | — |
| [新疆维吾尔自治区涉案财物价格认定条例](原文/新疆维吾尔自治区涉案财物价格认定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9) | 28 | — |
| [新疆维吾尔自治区清真食品管理条例](原文/新疆维吾尔自治区清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63) | 24 | — |
| [新疆维吾尔自治区湿地保护条例](原文/新疆维吾尔自治区湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411) | 35 | — |
| [新疆维吾尔自治区爱国卫生工作条例](原文/新疆维吾尔自治区爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e) | 44 | — |
| [新疆维吾尔自治区物业管理条例](原文/新疆维吾尔自治区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5) | 92 | — |
| [新疆维吾尔自治区玛纳斯非物质文化遗产保护条例](原文/新疆维吾尔自治区玛纳斯非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872) | 26 | — |
| [新疆维吾尔自治区环境保护条例](原文/新疆维吾尔自治区环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb) | 67 | — |
| [新疆维吾尔自治区电话和互联网用户真实身份信息登记管理条例](原文/新疆维吾尔自治区电话和互联网用户真实身份信息登记管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282598b067ff) | 待核 | — |
| [新疆维吾尔自治区畜禽屠宰管理条例](原文/新疆维吾尔自治区畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983) | 50 | — |
| [新疆维吾尔自治区矿产资源勘查投入监督管理规定](原文/新疆维吾尔自治区矿产资源勘查投入监督管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999) | 11 | — |
| [新疆维吾尔自治区矿产资源管理条例](原文/新疆维吾尔自治区矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4) | 49 | — |
| [新疆维吾尔自治区社会信用条例](原文/新疆维吾尔自治区社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd) | 51 | — |
| [新疆维吾尔自治区社会科学普及条例](原文/新疆维吾尔自治区社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f) | 45 | — |
| [新疆维吾尔自治区禁毒条例](原文/新疆维吾尔自治区禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38) | 56 | — |
| [新疆维吾尔自治区科学技术协会条例](原文/新疆维吾尔自治区科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706) | 32 | — |
| [新疆维吾尔自治区科学技术普及条例](原文/新疆维吾尔自治区科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778) | 35 | — |
| [新疆维吾尔自治区第五届人民代表大会第五次会议关于大会议案工作的决定](原文/新疆维吾尔自治区第五届人民代表大会第五次会议关于大会议案工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3210b4661762) | 待核 | — |
| [新疆维吾尔自治区第五届人民代表大会第五次会议关于新疆维吾尔自治区第六届人民代表大会代表名额和选举问题的决议](原文/新疆维吾尔自治区第五届人民代表大会第五次会议关于新疆维吾尔自治区第六届人民代表大会代表名额和选举问题的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da96b901d6457) | 待核 | — |
| [新疆维吾尔自治区第六届人民代表大会第二次会议关于认真实施《中华人民共和国民族区域自治法》的决议](原文/新疆维吾尔自治区第六届人民代表大会第二次会议关于认真实施《中华人民共和国民族区域自治法》的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016da996be083011) | 待核 | — |
| [新疆维吾尔自治区第六届人民代表大会第六次会议关于代表提出议案及其审议程序的决定](原文/新疆维吾尔自治区第六届人民代表大会第六次会议关于代表提出议案及其审议程序的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f320af111174a) | 待核 | — |
| [新疆维吾尔自治区第六届人民代表大会第六次会议关于新疆维吾尔自治区第七届人民代表大会代表名额和选举问题的决议](原文/新疆维吾尔自治区第六届人民代表大会第六次会议关于新疆维吾尔自治区第七届人民代表大会代表名额和选举问题的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016da9932c2d6478) | 待核 | — |
| [新疆维吾尔自治区第十二届人民代表大会常务委员会关于加强自身建设、提高工作水平的决定](原文/新疆维吾尔自治区第十二届人民代表大会常务委员会关于加强自身建设、提高工作水平的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f320dfd0b1755) | 待核 | — |
| [新疆维吾尔自治区粮食安全保障条例](原文/新疆维吾尔自治区粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda) | 56 | — |
| [新疆维吾尔自治区红十字会条例](原文/新疆维吾尔自治区红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c) | 15 | — |
| [新疆维吾尔自治区统计管理条例](原文/新疆维吾尔自治区统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529) | 29 | — |
| [新疆维吾尔自治区维吾尔木卡姆艺术保护条例](原文/新疆维吾尔自治区维吾尔木卡姆艺术保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2) | 26 | — |
| [新疆维吾尔自治区网络文明建设条例](原文/新疆维吾尔自治区网络文明建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0) | 33 | — |
| [新疆维吾尔自治区老年人权益保障条例](原文/新疆维吾尔自治区老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b) | 47 | — |
| [新疆维吾尔自治区职工代表大会条例](原文/新疆维吾尔自治区职工代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da) | 42 | — |
| [新疆维吾尔自治区艾滋病防治条例](原文/新疆维吾尔自治区艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6) | 55 | — |
| [新疆维吾尔自治区行政执法监督条例](原文/新疆维吾尔自治区行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9) | 39 | — |
| [新疆维吾尔自治区街道人大工作条例](原文/新疆维吾尔自治区街道人大工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813ca99901816060f51126d2) | 12 | — |
| [新疆维吾尔自治区警务辅助人员管理条例](原文/新疆维吾尔自治区警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85) | 49 | — |
| [新疆维吾尔自治区计量监督管理条例](原文/新疆维吾尔自治区计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd) | 19 | — |
| [新疆维吾尔自治区语言文字工作条例](原文/新疆维吾尔自治区语言文字工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288789573ee9) | 待核 | — |
| [新疆维吾尔自治区质量促进条例](原文/新疆维吾尔自治区质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c) | 34 | — |
| [新疆维吾尔自治区边境管理条例](原文/新疆维吾尔自治区边境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f) | 43 | — |
| [新疆维吾尔自治区道路运输条例](原文/新疆维吾尔自治区道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4) | 48 | — |
| [新疆维吾尔自治区邮政条例](原文/新疆维吾尔自治区邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110) | 61 | — |
| [新疆维吾尔自治区野生植物保护条例](原文/新疆维吾尔自治区野生植物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4) | 32 | — |
| [新疆维吾尔自治区铁路安全条例](原文/新疆维吾尔自治区铁路安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4) | 46 | — |
| [新疆维吾尔自治区防范和惩治网络传播虚假信息条例](原文/新疆维吾尔自治区防范和惩治网络传播虚假信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed) | 21 | — |
| [新疆维吾尔自治区集体协商条例](原文/新疆维吾尔自治区集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726) | 52 | — |
| [新疆维吾尔自治区非公有制企业工会条例](原文/新疆维吾尔自治区非公有制企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f) | 34 | — |
| [新疆维吾尔自治区非物质文化遗产保护条例](原文/新疆维吾尔自治区非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71decdf02df6) | 待核 | — |
| [新疆维吾尔自治区预防中小学生溺水若干规定](原文/新疆维吾尔自治区预防中小学生溺水若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0) | 10 | — |
| [新疆维吾尔自治区预防未成年人犯罪条例](原文/新疆维吾尔自治区预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5) | 52 | — |
| [新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例](原文/新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d) | 54 | — |
| [新疆维吾尔自治区高速公路条例](原文/新疆维吾尔自治区高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e) | 66 | — |
| [石河子经济技术开发区管理条例](原文/石河子经济技术开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96) | 30 | — |
| [阿拉尔经济技术开发区条例](原文/阿拉尔经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4) | 26 | — |
