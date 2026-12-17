# 宁夏回族自治区地方性法规

[返回宁夏回族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 194 件**　共归档 194 件，其中 13 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 7,856 / 7,856 个可计条号，其中 7,675 条涉及具体规则，另有 181 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宁夏回族自治区专业技术人员继续教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5)

索引公布日 2001-07-20，施行日 2001-10-01。

> 第七条　专业技术人员接受继续教育，应当履行下列义务：
> （一）遵守继续教育有关法律、法规；
> （二）服从所在单位的安排，完成学习任务；
> （三）接受继续教育后应当返回原单位工作，但与单位另有约定的除外。

[第 7 条 · 专业技术人员接受继续教育期间及结束后的义务 · 查看 Lean 形式化](宁夏回族自治区专业技术人员继续教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业技术人员接受继续教育期间及结束后的义务。须遵守有关法律法规、服从单位安排并完成学习任务。结束后须回原单位工作，另有约定的除外。 -/
def article7Duties (obeysLaw followsArrangement completesStudy returned hasAgreement : Bool) : Bool :=
  obeysLaw && followsArrangement && completesStudy && (returned || hasAgreement)

theorem article7_agreement_exception (obeysLaw followsArrangement completesStudy returned : Bool) :
    article7Duties obeysLaw followsArrangement completesStudy returned true =
      (obeysLaw && followsArrangement && completesStudy) := by
  simp [article7Duties]

example : article7Duties true true true false true = true := by decide
example : article7Duties true true true false false = false := by decide
example : article7Duties true true false true true = false := by decide
```

</details>

> 第十三条　继续教育可以采取下列形式：
> （一）参加高等院校、科研院所、学术团体和继续教育培训机构、基地举办的进修班、研修班和培训班；
> （二）到教学、科研、生产单位学习；
> （三）参加国内外学术会议、学术讲座；
> （四）出国进修；
> （五）参加相近专业高一层次的学历教育或者第二学历教育；
> （六）有计划、有组织、有考核的自学；
> （七）其他形式的继续教育活动。

[第 13 条 · 继续教育可采用的形式 · 查看 Lean 形式化](宁夏回族自治区专业技术人员继续教育条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 继续教育可采用的形式。列举形式中的自学须有计划、有组织、有考核，另设其他继续教育活动的类别。 -/
inductive Article13Format where
  | organizedCourse
  | workplaceStudy
  | academicEvent
  | studyAbroad
  | degreeEducation
  | selfStudy (planned organized assessed : Bool)
  | otherContinuingEducation

def article13FormatAllowed : Article13Format → Bool
  | .selfStudy planned organized assessed => planned && organized && assessed
  | _ => true

theorem article13_self_study_requires_assessment (planned organized : Bool) :
    article13FormatAllowed (.selfStudy planned organized false) = false := by
  simp [article13FormatAllowed]

example : article13FormatAllowed (.selfStudy true true true) = true := by decide
example : article13FormatAllowed (.selfStudy false true true) = false := by decide
```

</details>

### [宁夏回族自治区中医药条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad)

索引公布日 2020-11-25，施行日 2021-01-01。

> 第四条　县级以上人民政府应当将中医药事业纳入国民经济和社会发展规划，将中医药事业发展经费纳入本级财政预算，建立健全中医药管理、服务和保障体系，统筹推进中医药事业发展。

[第 4 条 · 县级以上人民政府的规划、预算及保障责任 · 查看 Lean 形式化](宁夏回族自治区中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的规划、预算及保障责任。将中医药事业列入发展规划，将发展经费列入本级财政预算，并建立健全管理、服务和保障体系。 -/
def developmentDutiesMet (inPlan inLocalBudget management services safeguards : Bool) : Bool :=
  inPlan && inLocalBudget && management && services && safeguards

theorem developmentDutiesRequireBudget (p m s g : Bool) :
    developmentDutiesMet p false m s g = false := by
  cases p <;> rfl

example : developmentDutiesMet true true true true true = true := rfl
example : developmentDutiesMet true false true true true = false := rfl
```

</details>

> 第十二条　政府举办的中医医疗机构不得擅自合并、撤销或者改变中医医疗性质。确需合并、撤销或者改变中医医疗性质的，应当征求上一级人民政府中医药主管部门的意见。设区的市人民政府中医药主管部门对县级人民政府设立的中医医疗机构合并、撤销或者改变中医医疗性质的意见，应当报自治区人民政府中医药主管部门备案。

[第 12 条 · 政府举办的中医医疗机构变更程序 · 查看 Lean 形式化](宁夏回族自治区中医药条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府举办的中医医疗机构变更程序。确需合并、撤销或者改变中医医疗性质的，应当征求上一级人民政府中医药主管部门的意见。设区的市主管部门对县级政府设立机构作出的意见还须报自治区主管部门备案。 -/
def institutionalChangeProcedureMet
    (necessary soughtSuperiorOpinion cityOpinionOnCountyInstitution filedWithRegion : Bool) : Bool :=
  necessary && soughtSuperiorOpinion && (!cityOpinionOnCountyInstitution || filedWithRegion)

theorem cityOpinionRequiresFiling (necessary sought : Bool) :
    institutionalChangeProcedureMet necessary sought true false = false := by
  cases necessary <;> cases sought <;> rfl

example : institutionalChangeProcedureMet true true true true = true := rfl
example : institutionalChangeProcedureMet true true true false = false := rfl
example : institutionalChangeProcedureMet true true false false = true := rfl
```

</details>

### [宁夏回族自治区乡、镇人民政府工作条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d)

索引公布日 2019-03-26，施行日 2019-03-26。

> 第四条　乡、镇人民政府实行乡长、镇长负责制。乡长、镇长召集主持乡、镇人民政府办公会议，研究决定乡、镇人民政府工作中的重要事项。政府办公会议由乡长、副乡长，镇长、副镇长组成，有关人员可以列席。

[第 4 条 · 乡、镇政府办公会议的组织 · 查看 Lean 形式化](宁夏回族自治区乡、镇人民政府工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡、镇政府办公会议的组织。乡长或镇长召集并主持会议，研究决定重要事项；相应正副职组成会议。 -/
def meetingOrganization (headConvenes headChairs deputiesIncluded studiesImportantMatters : Bool) : Bool :=
  headConvenes && headChairs && deputiesIncluded && studiesImportantMatters

theorem deputyChairFails (convenes deputies matters : Bool) :
    meetingOrganization convenes false deputies matters = false := by
  cases convenes <;> rfl

example : meetingOrganization true true true true = true := rfl
example : meetingOrganization true true false true = false := rfl
```

</details>

> 第八条　乡、镇人民政府工作人员必须坚持四项基本原则，遵纪守法、发扬民主、实事求是、廉洁奉公，密切联系群众，接受群众监督，全心全意为人民服务。

[第 8 条 · 乡、镇政府工作人员的群众工作要求 · 查看 Lean 形式化](宁夏回族自治区乡、镇人民政府工作条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡、镇政府工作人员的群众工作要求。工作人员应密切联系群众、接受群众监督并全心全意为人民服务。 -/
def publicFacingDuties (maintainsContact acceptsOversight servesPeople : Bool) : Bool :=
  maintainsContact && acceptsOversight && servesPeople

theorem missingPublicOversight (contact service : Bool) :
    publicFacingDuties contact false service = false := by
  cases contact <;> rfl

example : publicFacingDuties true true true = true := rfl
example : publicFacingDuties true true false = false := rfl
```

</details>

### [宁夏回族自治区乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d)

索引公布日 2023-09-23，施行日 2023-11-01。

> 第十三条　县级人民政府指导乡（镇）人民政府编制村庄规划，坚持尊重农民意愿、方便群众生产生活、保持乡村功能和特色的原则，因地制宜、科学合理安排村庄布局，分类有序推进村庄建设。
> 乡（镇）人民政府组织编制村庄规划应当经村民会议或者村民代表会议讨论同意，报上一级人民政府批准后实施。

[第 13 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。乡（镇）人民政府组织编制的村庄规划须经村民会议或村民代表会议讨论同意，并报上一级人民政府批准后实施。 -/
def villagePlanReady (villageConsent representativeConsent superiorApproval : Bool) : Bool :=
  (villageConsent || representativeConsent) && superiorApproval

theorem villagePlanRequiresMeetingConsent (superiorApproval : Bool) :
    villagePlanReady false false superiorApproval = false := by
  rfl

example : villagePlanReady false true true = true := by decide
example : villagePlanReady true false false = false := by decide
```

</details>

> 第六十六条　各级人民政府及农业农村等部门应当依法对农村土地经营权流转进行指导和管理，探索建立农村土地经营权流转风险防范和保障机制，引导农村土地经营权规范有序流转。
> 农村土地经营权流转不得改变土地所有权的性质和土地的农业用途，不得破坏农业综合生产能力和乡村生态环境，不得损害农民、农村集体经济组织的合法权益。

[第 66 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区乡村振兴促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。农村土地经营权流转不得改变所有权性质或农业用途，不得破坏农业综合生产能力或乡村生态环境，不得损害农民或农村集体经济组织合法权益。 -/
def transferComplies (ownershipChanged agriculturalUseChanged productiveCapacityDamaged
    ecologyDamaged farmerRightsHarmed collectiveRightsHarmed : Bool) : Bool :=
  !(ownershipChanged || agriculturalUseChanged || productiveCapacityDamaged ||
    ecologyDamaged || farmerRightsHarmed || collectiveRightsHarmed)

theorem changeOfAgriculturalUsePreventsCompliance
    (ownership capacity ecology farmer collective : Bool) :
    transferComplies ownership true capacity ecology farmer collective = false := by
  cases ownership <;> rfl

example : transferComplies false false false false false false = true := by decide
example : transferComplies false false false false false true = false := by decide
```

</details>

### [宁夏回族自治区乡镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0)

索引公布日 2022-07-29，施行日 2022-09-01。

> 第十四条　乡、镇人民代表大会举行会议的时候，主席团和乡、镇人民政府可以提出属于乡、镇人民代表大会职权范围内的议案，由主席团决定提交大会审议。
> 乡、镇人民代表大会代表五人以上联名，可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，由主席团决定是否列入大会议程。
> 向人民代表大会提出的议案，在交付大会表决前，提案人要求撤回的，对该项议案的审议即行终止。

[第 14 条 · 五名代表联名提出议案 · 查看 Lean 形式化](宁夏回族自治区乡镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五名代表联名提出议案。大会举行会议时，五名以上代表可以联名提出本级人大职权范围内的议案。 -/
def jointMotionEligible (inSession withinAuthority : Bool) (signers : Nat) : Prop :=
  inSession = true ∧ withinAuthority = true ∧ 5 ≤ signers

theorem jointMotionAtThreshold (inSession withinAuthority : Bool) :
    jointMotionEligible inSession withinAuthority 5 ↔
      inSession = true ∧ withinAuthority = true := by
  simp [jointMotionEligible]

example : jointMotionEligible true true 5 := by
  unfold jointMotionEligible
  decide

example : ¬ jointMotionEligible true true 4 := by
  unfold jointMotionEligible
  decide
```

</details>

> 第二十条　乡、镇人民代表大会举行会议的时候，代表十人以上联名可以书面提出对本级人民政府的质询案，由主席团决定交乡、镇人民政府。乡、镇人民政府必须在会议中答复。

[第 20 条 · 会议期间书面提出联名质询案 · 查看 Lean 形式化](宁夏回族自治区乡镇人民代表大会工作条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议期间书面提出联名质询案。大会举行会议时，十名以上代表可以联名书面提出对本级人民政府的质询案。 -/
def jointInquiryEligible (inSession inWriting targetsOwnGovernment : Bool)
    (signers : Nat) : Prop :=
  inSession = true ∧ inWriting = true ∧ targetsOwnGovernment = true ∧ 10 ≤ signers

theorem jointInquiryAtThreshold (inSession inWriting targetsOwnGovernment : Bool) :
    jointInquiryEligible inSession inWriting targetsOwnGovernment 10 ↔
      inSession = true ∧ inWriting = true ∧ targetsOwnGovernment = true := by
  simp [jointInquiryEligible]

example : jointInquiryEligible true true true 10 := by
  unfold jointInquiryEligible
  decide

example : ¬ jointInquiryEligible true false true 12 := by
  unfold jointInquiryEligible
  decide
```

</details>

### [宁夏回族自治区交通运输综合行政执法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b)

索引公布日 2025-03-28，施行日 2025-05-01。

> 第五条　县级以上人民政府应当建立健全交通运输综合行政执法体制，完善执法监督和执法保障机制，统筹协调解决行政执法工作中的重大问题，并将交通运输综合行政执法经费列入本级财政预算。

[第 5 条 · 第五条财政预算职责 · 查看 Lean 形式化](宁夏回族自治区交通运输综合行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条财政预算职责。县级以上人民政府应将交通运输综合行政执法经费列入本级财政预算。 -/
def budgetDutyMet (atLeastCounty includedInOwnBudget : Bool) : Bool :=
  !atLeastCounty || includedInOwnBudget

theorem omittedBudgetViolatesDuty :
    budgetDutyMet true false = false := rfl

example : budgetDutyMet true true = true := rfl
example : budgetDutyMet false false = true := rfl
```

</details>

> 第十条　自治区人民政府交通运输主管部门应当编制全区交通运输综合行政执法事项目录，明确执法事项、实施主体、实施依据、责任层级等内容，及时向社会公布。
> 设区的市、县（市、区）人民政府交通运输主管部门可以结合本地实际补充编制本级交通运输综合行政执法事项目录，及时向社会公布，并报自治区人民政府交通运输主管部门备案。
> 交通运输综合行政执法事项目录应当根据编制依据的变化及时进行动态调整，并向社会公布。

[第 10 条 · 第十条第二款 · 查看 Lean 形式化](宁夏回族自治区交通运输综合行政执法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条第二款。设区的市和县级交通运输主管部门补充编制本级目录时，应及时公布并向自治区交通运输主管部门备案。 -/
def supplementDutiesMet (supplemented timelyPublished filedWithRegion : Bool) : Bool :=
  !supplemented || (timelyPublished && filedWithRegion)

theorem publicationAloneInsufficient :
    supplementDutiesMet true true false = false := rfl

example : supplementDutiesMet true true true = true := rfl
example : supplementDutiesMet true false true = false := rfl
```

</details>

### [宁夏回族自治区产品质量监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5)

索引公布日 2005-03-25。

> 第十一条　监督抽查不得向被抽查者收费，所需检验费用由自治区财政部门核拨。统一监督检查、定期监督检查和日常监督检查所需的检验费用，按照国家和自治区有关规定执行。

[第 11 条 · 监督抽查的检验费用 · 查看 Lean 形式化](宁夏回族自治区产品质量监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督抽查的检验费用。监督抽查不得向被抽查者收费，所需检验费用由自治区财政部门核拨。 -/
def spotCheckFundingCompliant (chargesInspectedParty regionalFinanceAllocates : Bool) : Bool :=
  !chargesInspectedParty && regionalFinanceAllocates

theorem chargingViolatesSpotCheckFunding (regionalFinanceAllocates : Bool) :
    spotCheckFundingCompliant true regionalFinanceAllocates = false := by
  rfl

example : spotCheckFundingCompliant false true = true := rfl
example : spotCheckFundingCompliant false false = false := rfl
```

</details>

> 第十四条　产品质量监督检查结果应当告知被检查者；监督抽查，统一监督检查、定期监督检查结果，应当向社会公布。
> 产品质量监督管理部门在监督检查中，经检验有严重质量问题的产品，应当查封或者扣押，并依法向社会及时公布企业名称和产品名称。

[第 14 条 · 第一款监督检查结果告知与公布 · 查看 Lean 形式化](宁夏回族自治区产品质量监督管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款监督检查结果告知与公布。各类检查结果均应告知被检查者，监督抽查、统一监督检查和定期监督检查的结果还应向社会公布。 -/
inductive InspectionKind where
  | spot | unified | periodic | daily

def resultsDisclosureCompliant (kind : InspectionKind) (notified published : Bool) : Bool :=
  match kind with
  | .spot | .unified | .periodic => notified && published
  | .daily => notified

theorem periodicCheckRequiresPublication (notified : Bool) :
    resultsDisclosureCompliant .periodic notified false = false := by
  cases notified <;> rfl

example : resultsDisclosureCompliant .spot true true = true := rfl
example : resultsDisclosureCompliant .unified false true = false := rfl
example : resultsDisclosureCompliant .daily true false = true := rfl
```

</details>

### [宁夏回族自治区人口与计划生育条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24)

2021年11月30日第八次修正。

> 第三十八条　符合法律、法规规定，办理婚姻登记、生育子女的夫妻，享受下列福利待遇：
> （一）享受十天婚假，参加婚检的，增加三天婚假；
> （二）女方除享受国家规定的产假外，增加六十天产假；
> （三）男方享受二十五天护理假；
> （四）在子女零至三周岁期间，每年给予夫妻双方各十天育儿假。
> 婚假、产假、护理假和育儿假期间工资福利待遇不变。

[第 38 条 · 第一款第一项 · 查看 Lean 形式化](宁夏回族自治区人口与计划生育条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def marriageDays (checked : Bool) : Nat :=
  10 + if checked then 3 else 0

theorem aboveTen (checked : Bool) :
    10 < marriageDays checked ↔ checked = true ∧ marriageDays checked = 13 := by
  cases checked <;> decide

example : marriageDays false = 10 := by decide
example : marriageDays true = 13 := by decide
```

</details>

### [宁夏回族自治区人才市场条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5)

索引公布日 2019-03-26，施行日 2019-03-26。

> 第八条　设立人才中介服务机构应当具备下列条件:
> （一）具有明确的机构名称、业务范围和机构章程；
> （二）有开展中介服务活动的固定场所、设施和相应的资金;
> （三）有三名以上经过岗位培训并取得自治区人民政府人力资源社会保障行政部门颁发的人才中介服务资格证书的专职人员;
> （四）能够独立承担民事责任;
> （五）其他依法应当具备的条件。

[第 8 条 · 人才中介服务机构的设立条件 · 查看 Lean 形式化](宁夏回族自治区人才市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才中介服务机构的设立条件。核查各项设立条件及符合所列培训和资格要求的专职人员数量。 -/
def establishmentConditions (governance premises civilCapacity otherConditions : Bool)
    (qualifiedFullTimeStaff : Nat) : Bool :=
  governance && premises && decide (3 ≤ qualifiedFullTimeStaff) && civilCapacity && otherConditions

theorem personnelShortfall (staff : Nat) (h : staff < 3) :
    establishmentConditions true true true true staff = false := by
  simp [establishmentConditions, Nat.not_le.mpr h]

example : establishmentConditions true true true true 3 = true := by decide
example : establishmentConditions true true true true 2 = false := by decide
```

</details>

> 第三十一条　人才流动发生争议，当事人有合同约定的，按合同约定处理；当事人没有合同约定的，协商解决；协商不成的，当事人应当在争议发生之日起六十日内，以书面形式向人事、劳动争议仲裁机构申请仲裁；对仲裁不服的，可以向人民法院提起诉讼。

[第 31 条 · 人才流动争议的书面仲裁申请 · 查看 Lean 形式化](宁夏回族自治区人才市场条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才流动争议的书面仲裁申请。有合同约定的按约定处理。无合同约定且协商不成时，应自争议发生之日起六十日内书面申请仲裁。 -/
def requiresArbitrationApplication (contractTerms negotiationsFailed : Bool) : Bool :=
  !contractTerms && negotiationsFailed

def followsArbitrationApplicationRule (contractTerms negotiationsFailed written : Bool)
    (elapsedDays : Nat) : Bool :=
  !(requiresArbitrationApplication contractTerms negotiationsFailed) ||
    (written && decide (elapsedDays ≤ 60))

theorem writtenArbitrationDeadline (days : Nat) :
    followsArbitrationApplicationRule false true true days = true ↔ days ≤ 60 := by
  simp [followsArbitrationApplicationRule, requiresArbitrationApplication]

example : followsArbitrationApplicationRule false true true 60 = true := by decide
example : followsArbitrationApplicationRule false true true 61 = false := by decide
example : followsArbitrationApplicationRule false true false 59 = false := by decide
example : followsArbitrationApplicationRule true true false 61 = true := by decide
```

</details>

### [宁夏回族自治区人才资源开发条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5)

索引公布日 2009-05-27。

> 第十七条　专业人才聚集的高等院校、科研单位，大型企业，经自治区人才工作主管部门委托，可以评审本单位的副高级以下专业技术职务任职资格，并给予被聘任人员相关待遇。
> 鼓励企业事业单位和其他组织制定实施本单位的专业技术职务任职资格评聘办法，被聘任人员享受本单位规定的相关待遇。

[第 17 条 · 第一款的本单位评审权限 · 查看 Lean 形式化](宁夏回族自治区人才资源开发条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的本单位评审权限。评审主体为专业人才聚集的高等院校或科研单位，或者大型企业，且须受自治区人才工作主管部门委托，限于本单位的副高级以下专业技术职务任职资格。 -/
def reviewAllowed (eligibleBody delegated ownUnit atMostDeputySenior : Bool) : Bool :=
  eligibleBody && delegated && ownUnit && atMostDeputySenior

theorem delegated_review (eligibleBody delegated ownUnit atMostDeputySenior : Bool) :
    reviewAllowed eligibleBody delegated ownUnit atMostDeputySenior = true ↔
      eligibleBody = true ∧ delegated = true ∧ ownUnit = true ∧
        atMostDeputySenior = true := by
  simp [reviewAllowed, Bool.and_eq_true, and_assoc]

example : reviewAllowed true true true true = true := by decide
example : reviewAllowed true false true true = false := by decide
example : reviewAllowed true true true false = false := by decide
```

</details>

> 第十九条　企业事业单位根据工作需要，可以聘请已经退休具有正高级职称的人才或者其他急需的人才。

[第 19 条 · 企业事业单位按工作需要聘请人才 · 查看 Lean 形式化](宁夏回族自治区人才资源开发条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业事业单位按工作需要聘请人才。具备工作需要时，可聘请已退休且具有正高级职称的人才，或者其他急需人才。 -/
def mayHire (workNeed retired fullSenior otherUrgentlyNeeded : Bool) : Bool :=
  workNeed && ((retired && fullSenior) || otherUrgentlyNeeded)

theorem employment_conditions (workNeed retired fullSenior otherUrgentlyNeeded : Bool) :
    mayHire workNeed retired fullSenior otherUrgentlyNeeded = true ↔
      workNeed = true ∧ ((retired = true ∧ fullSenior = true) ∨
        otherUrgentlyNeeded = true) := by
  simp [mayHire, Bool.and_eq_true, Bool.or_eq_true]

example : mayHire true true true false = true := by decide
example : mayHire true false false true = true := by decide
example : mayHire false true true true = false := by decide
example : mayHire true true false false = false := by decide
```

</details>

### [宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49)

索引公布日 2019-09-27，施行日 2019-11-01。

> 第十一条　代表建议、批评和意见，可以由代表一人提出，可以由代表联名提出，也可以由代表团提出。联名提出的，领衔代表应当采取适当方式组织联名的代表充分酝酿讨论，使联名的代表了解建议、批评和意见的内容，真实表达代表的意愿。代表团提出的，应当经代表团全体代表的过半数同意，由代表团负责人签署。

[第 11 条 · 代表团提出建议、批评和意见 · 查看 Lean 形式化](宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表团提出建议、批评和意见。全体代表过半数同意，且负责人签署。 -/
def delegationSubmission (total approvals : Nat) (leaderSigned : Bool) : Prop :=
  total < 2 * approvals ∧ leaderSigned = true

theorem delegation_exact_half_insufficient (approvals : Nat) :
    ¬ delegationSubmission (2 * approvals) approvals true := by
  intro h
  exact Nat.lt_irrefl _ h.1

example : delegationSubmission 9 5 true := by
  unfold delegationSubmission
  decide
example : ¬ delegationSubmission 9 5 false := by
  unfold delegationSubmission
  decide
```

</details>

> 第二十四条　代表建议、批评和意见的办理情况应当自交办之日起三个月内答复代表。涉及面广、处理难度大的建议、批评和意见，经交办机构同意，应当自交办之日起六个月内答复代表。

[第 24 条 · 从交办之日起的答复期限 · 查看 Lean 形式化](宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从交办之日起的答复期限。通常三个月；涉及面广且处理难度大，并经交办机构同意时，期限为六个月。 -/
def replyDeadlineMonths (wide difficult approved : Bool) : Nat :=
  if wide && difficult && approved then 6 else 3

theorem reply_deadline_without_approval (wide difficult : Bool) :
    replyDeadlineMonths wide difficult false = 3 := by
  cases wide <;> cases difficult <;> rfl

example : 6 ≤ replyDeadlineMonths true true true := by decide
example : ¬ 6 ≤ replyDeadlineMonths true false true := by decide
```

</details>

### [宁夏回族自治区人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d)

索引公布日 2024-03-26，施行日 2024-03-26。

> 第七条　一个代表团或者代表十人以上联名，可以向自治区人民代表大会提出法规案，由主席团决定是否列入会议议程，或者先交有关专门委员会审议、提出是否列入会议议程的意见，再由主席团决定是否列入会议议程。
> 专门委员会审议的时候，可以邀请提案人列席会议，发表意见。

[第 7 条 · 第一款联名提案资格 · 查看 Lean 形式化](宁夏回族自治区人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款联名提案资格。代表团可以提出法规案，代表联名时须至少十人。 -/
def canSubmitAssemblyBill (byDelegation : Bool) (jointRepresentatives : Nat) : Prop :=
  byDelegation = true ∨ 10 ≤ jointRepresentatives

theorem jointProposalThreshold (jointRepresentatives : Nat) :
    canSubmitAssemblyBill false jointRepresentatives ↔ 10 ≤ jointRepresentatives := by
  simp [canSubmitAssemblyBill]

example : canSubmitAssemblyBill true 0 := by unfold canSubmitAssemblyBill; decide
example : canSubmitAssemblyBill false 10 := by unfold canSubmitAssemblyBill; decide
example : ¬ canSubmitAssemblyBill false 9 := by unfold canSubmitAssemblyBill; decide
```

</details>

> 第二十条　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
> 常务委员会会议审议法规案时，应当邀请有关的自治区人民代表大会代表列席会议。

[第 20 条 · 第一款草案分发期限 · 查看 Lean 形式化](宁夏回族自治区人民代表大会及其常务委员会立法程序规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款草案分发期限。已列入常务委员会会议议程的法规案，一般应至少提前七日分发草案，特殊情况除外。 -/
def circulationDeadlineMet
    (onAgenda specialCase : Bool) (daysBeforeMeeting : Option Nat) : Prop :=
  onAgenda = false ∨ specialCase = true ∨
    match daysBeforeMeeting with
    | some days => 7 ≤ days
    | none => False

theorem ordinaryCirculationDeadline (days : Nat) :
    circulationDeadlineMet true false (some days) ↔ 7 ≤ days := by
  simp [circulationDeadlineMet]

example : circulationDeadlineMet true false (some 7) := by unfold circulationDeadlineMet; decide
example : ¬ circulationDeadlineMet true false (some 6) := by unfold circulationDeadlineMet; decide
example : circulationDeadlineMet true true none := by unfold circulationDeadlineMet; decide
```

</details>

### [宁夏回族自治区人民代表大会常务委员会人事任免工作条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd)

索引公布日 2018-04-03，施行日 2018-04-03。

> 第十条　提请常务委员会任命的国家机关工作人员未获通过的，根据工作需要和本人条件，经进一步考察了解后，提名人可以再次提名。再次提名仍未通过的，本届内不得再提名为同一职务的人选。

[第 10 条 · 未获通过后的再次提名 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会人事任免工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过后的再次提名。工作需要、本人条件及进一步考察是再次提名的条件，同届同一职务已有两次未通过时禁止再次提名。 -/
def mayRenominate (needed suitable examined failedTwice : Bool) : Bool :=
  needed && suitable && examined && !failedTwice

theorem twoFailuresBarRenomination (needed suitable examined : Bool) :
    mayRenominate needed suitable examined true = false := by
  simp [mayRenominate]

example : mayRenominate true true true false = true := by decide
example : mayRenominate true true false false = false := by decide
```

</details>

> 第三十四条　表决时常务委员会组成人员可以赞成，可以反对，也可以弃权。
> 表决须经常务委员会全体组成人员过半数赞成方为通过。
> 表决结果由会议主持人当场宣布。

[第 34 条 · 常务委员会表决门槛 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会人事任免工作条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会表决门槛。通过所需赞成票须超过常务委员会全体组成人员半数。 -/
def votePasses (members yesVotes : Nat) : Prop :=
  members < 2 * yesVotes

theorem halfDoesNotPass (yesVotes : Nat) :
    ¬ votePasses (2 * yesVotes) yesVotes := by
  simp [votePasses]

example : votePasses 10 6 := by unfold votePasses; decide
example : ¬ votePasses 10 5 := by unfold votePasses; decide
```

</details>

### [宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第三条　列入自治区人大常委会会议议程的地方性法规草案中涉及下列内容，应当将法规草案及其起草、修改的说明等向社会公示，征求意见，但是经自治区人大常委会主任会议决定不公示的除外：
> （一）涉及全区经济、社会发展重大问题的；
> （二） 对公民、法人或者其他组织权利、义务有重大影响的；
> （三）设置行政许可事项或者行政收费项目的；
> （四）设置行政处罚或者行政强制措施较多的；
> （五）其他需要广泛听取意见、搜集信息的。

[第 3 条 · 列入会议议程的地方性法规草案的公示条件 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入会议议程的地方性法规草案的公示条件。五类事项满足其一时原则上应公示征求意见，主任会议决定不公示的除外 -/
def publicationRequired (onAgenda majorDevelopment majorRights licensingOrFees
    manySanctionsOrMeasures broadInput withholdingDecision : Bool) : Bool :=
  onAgenda && (majorDevelopment || majorRights || licensingOrFees ||
    manySanctionsOrMeasures || broadInput) && !withholdingDecision

theorem withholdingDecisionPreventsDuty (a b c d e f : Bool) :
    publicationRequired a b c d e f true = false := by
  simp [publicationRequired]

example : publicationRequired true false false true false false false = true := by decide
example : publicationRequired true false false true false false true = false := by decide
example : publicationRequired false false false true false false false = false := by decide
```

</details>

> 第七条　公示地方性法规草案的载体主要是《宁夏日报》等新闻媒体或者宁夏人大常委会网站。
> 新闻单位或者宁夏人大常委会网站应当自收到地方性法规草案文本之日起五日内免费刊登、发表。

[第 7 条 · 新闻单位或自治区人大常委会网站收到草案文本后的刊发义务 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻单位或自治区人大常委会网站收到草案文本后的刊发义务。按自收文之日起的期限日数检查是否在五日内免费刊发 -/
def timelyFreePublication (dayFromReceipt : Nat) (published freeOfCharge : Bool) : Bool :=
  decide (dayFromReceipt ≤ 5) && published && freeOfCharge

theorem publicationAfterDeadlineFails (day : Nat) (published freeOfCharge : Bool)
    (late : 5 < day) : timelyFreePublication day published freeOfCharge = false := by
  simp [timelyFreePublication, Nat.not_le.mpr late]

example : timelyFreePublication 5 true true = true := by decide
example : timelyFreePublication 6 true true = false := by decide
example : timelyFreePublication 5 true false = false := by decide
```

</details>

### [宁夏回族自治区人民代表大会常务委员会立法听证条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第十一条　听证机构应当在举行立法听证会十五日前发布公告，公布立法听证会的时间、地点、听证内容及陈述人报名的条件、办法等。
> 立法听证会公告应当在自治区级新闻媒体及网站上刊播。

[第 11 条 · 立法听证会公告 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会立法听证条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法听证会公告。公告须至少提前十五日发布，载明听证时间、地点、内容及陈述人报名条件、办法，并在自治区级新闻媒体及网站刊播。 -/
def noticeComplies (daysBefore : Nat) (hasRequiredContents media website : Bool) : Bool :=
  decide (15 ≤ daysBefore) && hasRequiredContents && media && website

theorem short_notice_fails {daysBefore : Nat} (h : daysBefore < 15)
    (contents media website : Bool) :
    noticeComplies daysBefore contents media website = false := by
  simp [noticeComplies, Nat.not_le_of_lt h]

example : noticeComplies 15 true true true = true := by decide
example : noticeComplies 14 true true true = false := by decide
example : noticeComplies 15 true true false = false := by decide
```

</details>

> 第二十二条　立法听证会工作人员应当制作书面听证记录。听证记录由主持人、记录人签名并存档备查。

[第 22 条 · 立法听证会书面记录 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会立法听证条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法听证会书面记录。工作人员制作书面记录，由主持人和记录人签名并存档备查。 -/
def hearingRecordComplies (written chairSigned recorderSigned archived : Bool) : Bool :=
  written && chairSigned && recorderSigned && archived

theorem missing_recorder_signature_fails (written chairSigned archived : Bool) :
    hearingRecordComplies written chairSigned false archived = false := by
  simp [hearingRecordComplies]

example : hearingRecordComplies true true true true = true := by decide
example : hearingRecordComplies true true false true = false := by decide
```

</details>

### [宁夏回族自治区人民代表大会常务委员会组成人员守则](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c)

索引公布日 2024-03-26，施行日 2024-03-26。

> 第十三条　常务委员会组成人员应当全程出席常务委员会会议。因病或者其他特殊原因不能出席的，应当通过常务委员会办公厅向秘书长书面请假。
> 常务委员会办公厅向常务委员会主任或者主持日常工作的副主任报告常务委员会组成人员出席会议的情况和缺席的原因，每年度统计通报常委会组成人员本年度出席常务委员会会议情况。

[第 13 条 · 常委会会议出席和请假 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会组成人员守则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议出席和请假。不能出席须有因病或其他特殊原因，并经办公厅向秘书长书面请假。 -/
def attendanceCompliant (fullAttendance illness specialReason writtenViaOfficeToSecretaryGeneral : Bool) : Prop :=
  fullAttendance = true ∨
    ((illness = true ∨ specialReason = true) ∧ writtenViaOfficeToSecretaryGeneral = true)

theorem absence_requires_reason_and_written_leave
    (illness specialReason written : Bool)
    (h : attendanceCompliant false illness specialReason written) :
    (illness = true ∨ specialReason = true) ∧ written = true := by
  rcases h with h | h
  · cases h
  · exact h

example : attendanceCompliant false false true true := by
  exact Or.inr ⟨Or.inr rfl, rfl⟩

example : ¬ attendanceCompliant false true false false := by
  intro h
  cases (absence_requires_reason_and_written_leave true false false h).2
```

</details>

> 第十七条　出席会议的常务委员会组成人员应当履行参加表决的法定职责，并服从依法表决的结果。
> 会议主持人宣布议案交付表决后，常务委员会组成人员不得再对该议案发表意见，但与表决有关的程序问题除外。

[第 17 条 · 交付表决后的发言 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会组成人员守则.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付表决后的发言。宣布交付表决后，禁止再对该议案发表非表决程序意见。 -/
def opinionBarred (voteAnnounced concernsVotingProcedure : Bool) : Bool :=
  voteAnnounced && !concernsVotingProcedure

theorem voting_procedure_exception :
    opinionBarred true true = false := rfl

example : opinionBarred true false = true := rfl

example : opinionBarred false false = false := rfl
```

</details>

### [宁夏回族自治区人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a)

索引公布日 2022-07-29，施行日 2022-09-01。

> 第八条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
> 遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。

[第 8 条 · 会议出席与开会人数 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议出席与开会人数。全体组成人员过半数出席方能举行会议；特殊情况下经主任会议决定可采用网络视频方式出席。 -/
def meetingAttendanceSufficient (total attending : Nat)
    (usesVideo specialCase directorsApproved : Bool) : Prop :=
  total < 2 * attending ∧
    (usesVideo = false ∨ (specialCase = true ∧ directorsApproved = true))

theorem halfAttendanceInsufficient (attending : Nat) (usesVideo specialCase approved : Bool) :
    ¬ meetingAttendanceSufficient (2 * attending) attending usesVideo specialCase approved := by
  intro h
  exact (Nat.lt_irrefl _) h.1

example : meetingAttendanceSufficient 30 16 true true true := by
  unfold meetingAttendanceSufficient
  decide

example : ¬ meetingAttendanceSufficient 30 16 true true false := by
  unfold meetingAttendanceSufficient
  decide
```

</details>

> 第三十六条　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案。
> 质询案必须写明质询对象、质询的问题和内容。

[第 36 条 · 会议期间书面提出质询案 · 查看 Lean 形式化](宁夏回族自治区人民代表大会常务委员会议事规则.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议期间书面提出质询案。法定机关是质询对象，五名以上组成人员在会议期间联名书面提出，写明对象、问题和内容。 -/
def inquiryMayBeFiled (signers : Nat)
    (duringSession written eligibleTarget statesTarget statesQuestion statesContent : Bool) : Prop :=
  5 ≤ signers ∧ duringSession = true ∧ written = true ∧ eligibleTarget = true ∧
    statesTarget = true ∧ statesQuestion = true ∧ statesContent = true

theorem fourSignersInsufficient (session written target identified question content : Bool) :
    ¬ inquiryMayBeFiled 4 session written target identified question content := by
  intro h
  exact (by decide : ¬ 5 ≤ 4) h.1

example : inquiryMayBeFiled 5 true true true true true true := by
  unfold inquiryMayBeFiled
  decide

example : ¬ inquiryMayBeFiled 7 true true true true true false := by
  unfold inquiryMayBeFiled
  decide
```

</details>

### [宁夏回族自治区人民武装工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c)

索引公布日 1999-08-13。

> 第三十五条　乡、镇、街道和企业事业单位，应当把本单位民兵、预备役日常工作所需经费纳入单位年度财务预算和经费开支计划，以保障民兵、预备役工作的开展。
> 民兵、预备役部队和国防动员委员会举行重大活动所需经费，由各级人民政府和军事机关共同负担解决。

[第 35 条 · 单位日常工作经费的年度安排 · 查看 Lean 形式化](宁夏回族自治区人民武装工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位日常工作经费的年度安排。乡、镇、街道和企业事业单位将日常工作所需经费同时列入年度财务预算和经费开支计划。 -/
def dailyFundingIncluded (annualBudget spendingPlan : Bool) : Bool :=
  annualBudget && spendingPlan

theorem annualBudgetAloneInsufficient :
    dailyFundingIncluded true false = false := rfl

example : dailyFundingIncluded true true = true := rfl
example : dailyFundingIncluded false true = false := rfl
```

</details>

> 第四十条　在人民武装工作中做出显著成绩的单位和个人，由县级以上人民政府、军事机关给予表彰、奖励。
> 对民兵、预备役基层组织和个人的奖励分为嘉奖，记三等功、二等功、一等功，授予荣誉称号。嘉奖由基层人民武装部决定，记三等功、二等功、一等功和授予荣誉称号分别由县（市、市辖区）人民武装部、预备役部队、军分区和宁夏军区会同地方同级人民政府决定。

[第 40 条 · 第一款的表彰、奖励条件 · 查看 Lean 形式化](宁夏回族自治区人民武装工作条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的表彰、奖励条件。县级以上人民政府、军事机关给予作出显著成绩的单位和个人表彰、奖励。 -/
inductive RecognitionRecipient where
  | organization
  | individual

def recognitionEligible (recipient : RecognitionRecipient) (significant : Bool) : Bool :=
  match recipient with
  | .organization | .individual => significant

theorem recognitionRequiresSignificantAchievement (recipient : RecognitionRecipient) :
    recognitionEligible recipient true = true ∧ recognitionEligible recipient false = false := by
  cases recipient <;> exact ⟨rfl, rfl⟩

example : recognitionEligible .organization true = true := rfl
example : recognitionEligible .individual false = false := rfl
```

</details>

### [宁夏回族自治区人民调解条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第二十三条　人民调解委员会不得受理下列纠纷：
> （一）法律、法规规定由专门机关管辖处理的；
> （二）法律、法规禁止采用人民调解方式解决的；
> （三）仲裁机构、行政机关、司法机关已经受理或者处理，且未告知人民调解委员会进行调解的。

[第 23 条 · 人民调解委员会的纠纷受理 · 查看 Lean 形式化](宁夏回族自治区人民调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解委员会的纠纷受理。专属管辖、禁止人民调解、其他机关已受理或处理且未告知进行调解，均构成不予受理事由。 -/
def disputeAcceptanceBar (reserved prohibited handled notified : Bool) : Bool :=
  reserved || prohibited || (handled && !notified)

theorem noticeRemovesPriorHandlingBar (reserved prohibited : Bool) :
    disputeAcceptanceBar reserved prohibited true true = (reserved || prohibited) := by
  cases reserved <;> cases prohibited <;> rfl

example : disputeAcceptanceBar false false true false = true := by decide
example : disputeAcceptanceBar false false true true = false := by decide
```

</details>

> 第二十六条　人民调解员有下列情形之一的，应当自行回避，当事人有权以口头或者书面方式申请回避：
> （一）是纠纷当事人的；
> （二）与纠纷当事人有利害关系的；
> （三）与纠纷当事人有其他关系，可能影响对纠纷公正调解的。

[第 26 条 · 人民调解员回避 · 查看 Lean 形式化](宁夏回族自治区人民调解条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解员回避。调解员是当事人、与当事人有利害关系，或者存在可能影响公正调解的其他关系时，应自行回避。 -/
def mediatorMustRecuse (isParty hasInterest otherRelationship impartialityRisk : Bool) : Bool :=
  isParty || hasInterest || (otherRelationship && impartialityRisk)

theorem otherRelationshipNeedsImpartialityRisk (otherRelationship : Bool) :
    mediatorMustRecuse false false otherRelationship false = false := by
  cases otherRelationship <;> rfl

example : mediatorMustRecuse false false true true = true := by decide
example : mediatorMustRecuse false false true false = false := by decide
```

</details>

### [宁夏回族自治区价格条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee)

索引公布日 2017-07-26，施行日 2017-09-01。

> 第十一条　经营者开展商品或者服务优惠促销活动的，应当在经营场所的显著位置明示优惠促销方式、规则、期限、范围，以及相关限制性条件等内容。
> 未明示或者隐蔽标识、标识不清的，应当视为无限制性条件。

[第 11 条 · 优惠促销限制条件 · 查看 Lean 形式化](宁夏回族自治区价格条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优惠促销限制条件。未明示、隐蔽标识或者标识不清的限制条件视为无限制。 -/
def promotionRestrictionApplies (disclosed hidden clear : Bool) : Bool :=
  disclosed && !hidden && clear

theorem promotionRestrictionRequiresClearDisplay (disclosed hidden clear : Bool)
    (h : promotionRestrictionApplies disclosed hidden clear = true) :
    disclosed = true ∧ hidden = false ∧ clear = true := by
  cases disclosed <;> cases hidden <;> cases clear <;> simp_all [promotionRestrictionApplies]

example : promotionRestrictionApplies true false true = true := rfl
example : promotionRestrictionApplies true true true = false := rfl
example : promotionRestrictionApplies true false false = false := rfl
example : promotionRestrictionApplies false false true = false := rfl
```

</details>

> 第十八条　制定、调整政府指导价或者政府定价进行成本监审的，应当核定定价成本，并向社会公开成本监审结论。暂时不具备成本监审条件的项目，可以制定试行价格，试行价格的期限不得超过两年。
> 成本监审由政府定价机构组织实施，也可以委托第三方实施。

[第 18 条 · 政府指导价或者政府定价的试行价格 · 查看 Lean 形式化](宁夏回族自治区价格条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府指导价或者政府定价的试行价格。暂不具备成本监审条件的项目可制定不超过两年的试行价格。 -/
def trialPriceAllowed (temporarilyCannotReview : Bool) (termYears : Nat) : Prop :=
  temporarilyCannotReview = true ∧ termYears ≤ 2

theorem trialPriceTermAtMostTwoYears (temporarilyCannotReview : Bool) (termYears : Nat)
    (h : trialPriceAllowed temporarilyCannotReview termYears) : termYears ≤ 2 :=
  h.2

example : trialPriceAllowed true 2 := by unfold trialPriceAllowed; decide
example : ¬ trialPriceAllowed true 3 := by unfold trialPriceAllowed; decide
example : ¬ trialPriceAllowed false 2 := by unfold trialPriceAllowed; decide
```

</details>

### [宁夏回族自治区企业民主管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e)

索引公布日 2010-12-03，施行日 2011-02-01。

> 第八条　职工有选举和被选举为职工代表大会代表（以下简称职工代表）的权利。
> 职工代表由职工民主选举产生，可以竞选和连选连任。
> 选举职工代表可以分选区进行，应当有本选区全体职工三分之二以上参加。候选人应获得参会人员过半数同意方能当选。
> 职工代表与企业依法解除或终止劳动关系的，其代表资格自行终止。职工代表出现缺额时，原选区应按规定补选。

[第 8 条 · 职工代表分选区选举 · 查看 Lean 形式化](宁夏回族自治区企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工代表分选区选举。出席职工达到选区全体职工三分之二，且赞成票超过参会人数半数。 -/
def districtElection (workers present yesVotes : Nat) : Prop :=
  2 * workers ≤ 3 * present ∧ present < 2 * yesVotes

theorem districtElectionThresholds {workers present yesVotes : Nat}
    (elected : districtElection workers present yesVotes) :
    2 * workers ≤ 3 * present ∧ present < 2 * yesVotes :=
  elected

example : districtElection 12 8 5 := by unfold districtElection; decide
example : ¬ districtElection 12 8 4 := by unfold districtElection; decide
example : ¬ districtElection 12 7 7 := by unfold districtElection; decide
```

</details>

> 第十四条　职工（代表）大会实行少数服从多数的原则。
> 职工（代表）大会通过选举和表决的事项应当采取无记名投票方式，并经全体职工（代表）的过半数同意始得通过。
> 职工（代表）大会依法决定的事项，对企业及企业全体职工具有约束力，非经职工（代表）大会同意不得变更或撤销。
> 职工（代表）大会通过的决议、决定和提案需要修改时，应当提请职工（代表）大会重新审议、表决。

[第 14 条 · 职工（代表）大会选举和表决 · 查看 Lean 形式化](宁夏回族自治区企业民主管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工（代表）大会选举和表决。使用无记名投票，并取得全体职工（代表）过半数同意。 -/
def assemblyVotePasses (secret : Bool) (total yesVotes : Nat) : Prop :=
  secret = true ∧ total < 2 * yesVotes

theorem exactHalfFails {secret : Bool} {total yesVotes : Nat}
    (half : total = 2 * yesVotes) : ¬ assemblyVotePasses secret total yesVotes := by
  intro passed
  exact (Nat.lt_irrefl _) (half ▸ passed.2)

example : assemblyVotePasses true 12 7 := by unfold assemblyVotePasses; decide
example : ¬ assemblyVotePasses true 12 6 := by unfold assemblyVotePasses; decide
example : ¬ assemblyVotePasses false 12 12 := by unfold assemblyVotePasses; decide
```

</details>

### [宁夏回族自治区优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f)

索引公布日 2022-04-18，施行日 2022-06-01。

> 第三十七条　县级以上人民政府和有关部门应当推行工程建设项目联合测绘、联合审图、联合验收等制度，提高审批时效。经联合审查后，除法律、法规规定外，其他部门不得再进行单项技术审查。

[第 37 条 · 联合审查后的单项技术审查 · 查看 Lean 形式化](宁夏回族自治区优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合审查后的单项技术审查。已经联合审查且无法律、法规另行规定时，其他部门不得再进行单项技术审查。 -/
def repeatTechnicalReviewBar (jointReviewDone statutoryException : Bool) : Bool :=
  jointReviewDone && !statutoryException

theorem repeatTechnicalReviewBarConditions (jointReviewDone statutoryException : Bool) :
    repeatTechnicalReviewBar jointReviewDone statutoryException = true ↔
      jointReviewDone = true ∧ statutoryException = false := by
  cases jointReviewDone <;> cases statutoryException <;> decide

example : repeatTechnicalReviewBar true false = true := by decide
example : repeatTechnicalReviewBar true true = false := by decide
example : repeatTechnicalReviewBar false false = false := by decide
```

</details>

> 第六十一条　对市场主体违法行为轻微并及时改正，没有造成社会危害后果的，依法不予行政处罚。初次违法且危害后果轻微并及时改正的，依法可以不予行政处罚。

[第 61 条 · 市场主体轻微违法的两类不予行政处罚情形 · 查看 Lean 形式化](宁夏回族自治区优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场主体轻微违法的两类不予行政处罚情形。轻微违法、及时改正且无社会危害后果的依法不罚；初次违法、危害后果轻微且及时改正的依法可以不罚。 -/
def mandatoryNoPenalty (minorViolation timelyCorrection noSocialHarm : Bool) : Bool :=
  minorViolation && timelyCorrection && noSocialHarm

def discretionaryNoPenalty (firstViolation minorHarm timelyCorrection : Bool) : Bool :=
  firstViolation && minorHarm && timelyCorrection

theorem noPenaltyRequiresPromptCorrection
    (minorViolation noSocialHarm firstViolation minorHarm timelyCorrection : Bool)
    (eligible : mandatoryNoPenalty minorViolation timelyCorrection noSocialHarm = true ∨
      discretionaryNoPenalty firstViolation minorHarm timelyCorrection = true) :
    timelyCorrection = true := by
  cases timelyCorrection with
  | false => simp [mandatoryNoPenalty, discretionaryNoPenalty] at eligible
  | true => rfl

example : mandatoryNoPenalty true true true = true := by decide
example : mandatoryNoPenalty true false true = false := by decide
example : discretionaryNoPenalty true true true = true := by decide
example : discretionaryNoPenalty false true true = false := by decide
```

</details>

### [宁夏回族自治区体育发展条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83)

索引公布日 2025-07-31，施行日 2025-10-01。

> 第十九条　学校应当坚持健康第一的教育理念，建立健康知识、基本运动技能与专项运动技能相结合的体育教学模式，提高体育教学质量。
> 学校必须按照国家有关规定，开齐开足体育课，确保体育课时不被占用，将校内开展的学生课外体育活动纳入教学计划，与体育课教学内容相衔接，保障中小学生每天综合体育活动时间不低于二小时。
> 幼儿园应当开展适合学前儿童身心特点的体育活动，培养体育兴趣爱好，保证体育活动时间和质量。

[第 19 条 · 中小学生每日综合体育活动时间 · 查看 Lean 形式化](宁夏回族自治区体育发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学生每日综合体育活动时间。最低时长按分钟计为120分钟。 -/
def meetsDailyActivityMinimum (minutes : Nat) : Prop := 120 ≤ minutes

theorem dailyActivityBoundary :
    meetsDailyActivityMinimum 120 ∧ ¬ meetsDailyActivityMinimum 119 := by
  unfold meetsDailyActivityMinimum
  decide

example : meetsDailyActivityMinimum 150 := by
  unfold meetsDailyActivityMinimum
  decide
example : ¬ meetsDailyActivityMinimum 90 := by
  unfold meetsDailyActivityMinimum
  decide
```

</details>

> 第二十二条　县级以上人民政府教育、体育行政部门应当整合各级各类青少年体育赛事，建立分学段、跨区域的青少年体育赛事体系，组织开展校内、校际、跨区域体育比赛。
> 学校应当每学年至少举办一次全校性的体育运动会。自治区每三年举办一次学生运动会。县（市、区）每年至少举办一次学生运动会。

[第 22 条 · 学校与县（市、区）学生体育赛事 · 查看 Lean 形式化](宁夏回族自治区体育发展条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校与县（市、区）学生体育赛事。学校每学年至少办一次全校运动会，县（市、区）每年至少办一次学生运动会。 -/
def meetsLocalSchoolGamesMinimum (wholeSchoolGamesPerSchoolYear countyGamesPerYear : Nat) : Prop :=
  1 ≤ wholeSchoolGamesPerSchoolYear ∧ 1 ≤ countyGamesPerYear

theorem localSchoolGamesMinimum (schoolGames countyGames : Nat)
    (h : meetsLocalSchoolGamesMinimum schoolGames countyGames) :
    1 ≤ countyGames ∧ 1 ≤ schoolGames :=
  ⟨h.2, h.1⟩

example : meetsLocalSchoolGamesMinimum 2 1 := by
  unfold meetsLocalSchoolGamesMinimum
  decide
example : ¬ meetsLocalSchoolGamesMinimum 0 3 := by
  unfold meetsLocalSchoolGamesMinimum
  decide
example : ¬ meetsLocalSchoolGamesMinimum 3 0 := by
  unfold meetsLocalSchoolGamesMinimum
  decide
```

</details>

### [宁夏回族自治区供热条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c)

索引公布日 2025-09-29，施行日 2025-11-01。

> 第十一条　建设单位对供热工程组织竣工验收时，应当书面通知有关供热单位参加。供热工程未经验收或者验收不合格的，不得投入使用。
> 建设单位应当自供热工程竣工验收合格之日起十五日内，向供热主管部门备案。

[第 11 条 · 第二款备案期限 · 查看 Lean 形式化](宁夏回族自治区供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款备案期限。竣工验收合格后十五日内向供热主管部门备案 -/
def completionFilingCompliant (accepted correctAuthority : Bool) (elapsedDays : Nat) : Bool :=
  accepted && correctAuthority && decide (elapsedDays ≤ 15)

theorem filingOnDayFifteen :
    completionFilingCompliant true true 15 = true := by decide

example : completionFilingCompliant true true 16 = false := by decide
example : completionFilingCompliant true false 10 = false := by decide
```

</details>

> 第二十五条　供热期内供热单位不得擅自停止供热，但因设备故障或者不可抗力原因停止供热的，供热单位应当及时通知热用户，并立即组织抢修，恢复供热，同时报告供热主管部门。
> 供热单位连续停止供热七十二小时以上或者一个采暖期累计停止供热七日以上，对采暖费退还有合同约定的，从其约定；无合同约定的，按照停止供热天数采暖费的二倍向热用户退还采暖费；造成损失的，依法承担赔偿责任。

[第 25 条 · 第二款无约定采暖费退还 · 查看 Lean 形式化](宁夏回族自治区供热条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款无约定采暖费退还。连续停热满七十二小时或一个采暖期累计停热满七日且无退款约定的，按停热天数采暖费的二倍退款 -/
def statutoryHeatingRefund (continuousHours seasonalDays : Nat)
    (contractTerms : Bool) (outageCharges : Nat) : Option Nat :=
  if (decide (72 ≤ continuousHours) || decide (7 ≤ seasonalDays)) && !contractTerms
  then some (2 * outageCharges)
  else none

theorem cumulativeOutageQualifies (charges : Nat) :
    statutoryHeatingRefund 71 7 false charges = some (2 * charges) := by rfl

example : statutoryHeatingRefund 72 3 false 85 = some 170 := by decide
example : statutoryHeatingRefund 71 6 false 85 = none := by decide
example : statutoryHeatingRefund 72 7 true 85 = none := by decide
```

</details>

### [宁夏回族自治区供用电条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9)

索引公布日 2019-09-27，施行日 2019-09-27。

> 第十五条　与供电企业签订供用电合同的用户转让合同中约定的权利义务的，应当与供电企业签订变更合同。未签订变更合同的，由原用户承担权利义务。

[第 15 条 · 供用电合同权利义务转让后的变更及原用户责任 · 查看 Lean 形式化](宁夏回族自治区供用电条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供用电合同权利义务转让后的变更及原用户责任。已经签订供用电合同的用户转让约定的权利义务时，须与供电企业签订变更合同。未签订变更合同的，权利义务由原用户承担。 -/
def OriginalUserRetains (signed transferred amended : Bool) : Prop :=
  signed = true ∧ transferred = true ∧ amended = false

theorem original_user_retains_without_amendment {signed transferred amended : Bool}
    (contract : signed = true) (transfer : transferred = true)
    (noAmendment : amended = false) :
    OriginalUserRetains signed transferred amended :=
  ⟨contract, transfer, noAmendment⟩

example : OriginalUserRetains true true false := by
  unfold OriginalUserRetains
  decide

example : ¬ OriginalUserRetains true true true := by
  unfold OriginalUserRetains
  decide
```

</details>

> 第三十六条　用户对供电需求、供电质量、计量装置的记录、电价执行、电费收取、用电检查等有异议的，有权向供电企业查询；供电企业应当自受理查询之日起七日内答复。逾期不答复或者对答复有异议的，用户可以向电力、市场监督管理等行政主管部门投诉，有关部门应当受理。

[第 36 条 · 用户异议查询的七日期限及投诉条件 · 查看 Lean 形式化](宁夏回族自治区供用电条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用户异议查询的七日期限及投诉条件。用户向供电企业查询后，自受理之日起七日内应当答复。逾期未答复或者用户对答复有异议时，用户可以向有关行政主管部门投诉。模型以受理和本条列举的异议事项为前提。 -/
def MayComplainAfterInquiry (elapsedDays : Nat) (replyReceived replyDisputed : Bool) : Prop :=
  (7 < elapsedDays ∧ replyReceived = false) ∨
    (replyReceived = true ∧ replyDisputed = true)

theorem complaint_after_unanswered_deadline {elapsedDays : Nat}
    (late : 7 < elapsedDays) :
    MayComplainAfterInquiry elapsedDays false false :=
  Or.inl ⟨late, rfl⟩

example : MayComplainAfterInquiry 8 false false := by
  unfold MayComplainAfterInquiry
  decide

example : ¬ MayComplainAfterInquiry 7 false false := by
  unfold MayComplainAfterInquiry
  decide

example : MayComplainAfterInquiry 3 true true := by
  unfold MayComplainAfterInquiry
  decide
```

</details>

### [宁夏回族自治区促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8)

索引公布日 2018-09-14，施行日 2018-11-01。

> 第十四条　利用财政资金资助的应用类科技项目，应当在项目完成后一年内实施转化。逾期未实施转化的，组织实施该项目的政府有关部门、管理机构可以授权他人实施成果转化，成果研发团队或者完成人拥有优先转化权。

[第 14 条 · 财政资助应用类项目逾期转化 · 查看 Lean 形式化](宁夏回族自治区促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政资助应用类项目逾期转化。财政资助的应用类项目完成满一年且仍未转化时，组织实施机关可授权他人转化。模型以一年期限是否已经届满为输入。 -/
def mayAuthorizeThirdParty (publiclyFunded applied deadlineExpired convertedByDeadline : Bool) : Bool :=
  publiclyFunded && applied && deadlineExpired && !convertedByDeadline

theorem thirdPartyAuthorizationConditions (publiclyFunded applied deadlineExpired convertedByDeadline : Bool) :
    mayAuthorizeThirdParty publiclyFunded applied deadlineExpired convertedByDeadline = true ↔
      publiclyFunded = true ∧ applied = true ∧ deadlineExpired = true ∧ convertedByDeadline = false := by
  cases publiclyFunded <;> cases applied <;> cases deadlineExpired <;> cases convertedByDeadline <;> decide

example : mayAuthorizeThirdParty true true true false = true := by decide
example : mayAuthorizeThirdParty true true true true = false := by decide
example : mayAuthorizeThirdParty true true false false = false := by decide
```

</details>

> 第四十二条　在科技成果转化活动中骗取奖励和荣誉称号、诈骗钱财、非法牟利的，由县级以上人民政府科学技术行政部门或者其他有关部门依照管理职责责令改正，对相关单位和个人予以通报批评，取消该奖励和荣誉称号，处以一万元以上十万元以下的罚款；有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下的罚款；给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。

[第 42 条 · 违法所得倍数罚款 · 查看 Lean 形式化](宁夏回族自治区促进科技成果转化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法所得倍数罚款。已构成本条规定的违法且存在违法所得时，另处所得一至三倍罚款。以同一最小货币单位计量。 -/
def gainFineInRange (coveredViolation : Bool) (gain fine : Nat) : Bool :=
  coveredViolation && decide (0 < gain ∧ gain ≤ fine ∧ fine ≤ 3 * gain)

theorem gainFineUpperEndpoint (gain : Nat) (positive : 0 < gain) :
    gainFineInRange true gain (3 * gain) = true := by
  have lower : gain ≤ 3 * gain := by omega
  simp [gainFineInRange, positive, lower]

example : gainFineInRange true 15000 45000 = true := by decide
example : gainFineInRange true 15000 45001 = false := by decide
example : gainFineInRange true 0 0 = false := by decide
```

</details>

### [宁夏回族自治区保护消费者合法权益条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第十五条　从事供电、供水、供热、供气的经营者，应当严格按照计量标准、价格收取费用，定期对设备进行检查维护，保证设备正常使用。不得限定消费者向其指定的经营者购买商品；不得擅自增加收费项目或者提高收费标准；不得强制消费者代收费用。
> 因计量不准或者不按规定标准而多收的费用，应当退还消费者。因所供电、水、热、气的质量不合格而造成消费者财产损失和人身损害的，应当赔偿消费者的损失。

[第 15 条 · 供电、供水、供热、供气多收费退还 · 查看 Lean 形式化](宁夏回族自治区保护消费者合法权益条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供电、供水、供热、供气多收费退还。计量不准或不按规定标准导致多收费用的，退还消费者。 -/
def utilityRefundDue (overcharged inaccurateMeasurement departedFromStandard : Bool) : Bool :=
  overcharged && (inaccurateMeasurement || departedFromStandard)

theorem noUtilityRefundWithoutOvercharge (measurement standard : Bool) :
    utilityRefundDue false measurement standard = false := by
  rfl

example : utilityRefundDue true false true = true := by decide
example : utilityRefundDue false true true = false := by decide
```

</details>

> 第二十四条　县级以上人民政府及有关部门应当支持消费者协会和其他消费者组织开展工作。为消费者协会提供必要的经费和工作条件，保障其职责的正常履行。
> 对消费者协会提出的查询，有关部门应当在15日内作出答复；拒不答复的，消费者协会可向有关部门的本级人民政府或者上级机关报告，也可向社会披露。

[第 24 条 · 有关部门答复消费者协会查询 · 查看 Lean 形式化](宁夏回族自治区保护消费者合法权益条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门答复消费者协会查询。有关部门应在十五日内答复消费者协会查询。 -/
def associationReplyTimely (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 15

theorem associationReplyDeadlineBoundary :
    associationReplyTimely 15 ∧ ¬ associationReplyTimely 16 := by
  unfold associationReplyTimely
  decide

example : associationReplyTimely 14 := by unfold associationReplyTimely; decide
example : ¬ associationReplyTimely 20 := by unfold associationReplyTimely; decide
```

</details>

### [宁夏回族自治区全民阅读促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877)

索引公布日 2020-11-25，施行日 2021-01-01。

> 第十一条　公共图书馆应当通过开展公益性讲座、阅读指导、读书交流、演讲诵读、图书互换共享等活动，推广全民阅读。
> 全民阅读公共服务设施管理单位应当向社会公布其服务项目、开放时间等，并按照国家和自治区有关规定，向公众免费开放。鼓励全民阅读公共服务设施在法定节假日、公休日期间适当延长开放时间，保障公众的阅读需求。

[第 11 条 · 全民阅读公共服务设施的管理单位 · 查看 Lean 形式化](宁夏回族自治区全民阅读促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全民阅读公共服务设施的管理单位。向社会公布服务项目和开放时间，并按有关规定免费向公众开放。 -/
def readingFacilityAccess (servicesPublished hoursPublished freeAccess : Bool) : Bool :=
  servicesPublished && hoursPublished && freeAccess

theorem freeAccessRequiredDespiteDisclosure (freeAccess : Bool) :
    readingFacilityAccess true true freeAccess = freeAccess := rfl

example : readingFacilityAccess true true true = true := by decide
example : readingFacilityAccess true true false = false := by decide
example : readingFacilityAccess true false true = false := by decide
```

</details>

> 第二十九条　任何单位和个人不得侵占、损坏或者擅自拆除全民阅读公共服务设施，不得擅自改变全民阅读公共服务设施的功能和用途。
> 因城乡建设确需拆除全民阅读公共服务设施或者改变其功能、用途的，应当不低于原有的规模和标准重建、改建。

[第 29 条 · 城乡建设确需拆除全民阅读公共服务设施或者改变其功能、用途时的重建、改建要求 · 查看 Lean 形式化](宁夏回族自治区全民阅读促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡建设确需拆除全民阅读公共服务设施或者改变其功能、用途时的重建、改建要求。重建或改建的规模和标准分别不得低于原有水平。模型以自然数表示可比较的规模与标准等级。 -/
def readingFacilityReplacement
    (originalSize originalStandard replacementSize replacementStandard : Nat) : Prop :=
  originalSize ≤ replacementSize ∧ originalStandard ≤ replacementStandard

theorem replacementMustMeetBothMinimums
    (originalSize originalStandard replacementSize replacementStandard : Nat)
    (belowMinimum : replacementSize < originalSize ∨ replacementStandard < originalStandard) :
    ¬ readingFacilityReplacement originalSize originalStandard replacementSize replacementStandard := by
  intro meets
  rcases belowMinimum with size | standard
  · exact (Nat.not_lt_of_ge meets.1) size
  · exact (Nat.not_lt_of_ge meets.2) standard

example : readingFacilityReplacement 100 3 100 4 := by
  unfold readingFacilityReplacement
  decide
example : ¬ readingFacilityReplacement 100 3 200 2 := by
  unfold readingFacilityReplacement
  decide
```

</details>

### [宁夏回族自治区公共卫生服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第三十三条　卫生健康行政部门、专业公共卫生机构、公立医院、基层医疗卫生机构和承担公共卫生服务的其他医疗卫生机构及其工作人员履行公共卫生服务职责时，应当自觉接受社会和公民的监督。不履行或者不正确履行公共卫生服务职责的，单位和个人有权举报。接到举报的有关主管部门，应当及时调查处理。

[第 33 条 · 第二、三句，公共卫生服务职责的举报与处理 · 查看 Lean 形式化](宁夏回族自治区公共卫生服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三句，公共卫生服务职责的举报与处理。职责不履行或不正确履行时，单位和个人有权举报。有关主管部门收到举报后应及时调查处理。 -/
def article33CanReport (omittedDuty improperlyPerformed : Bool) : Bool :=
  omittedDuty || improperlyPerformed

def article33FollowupSatisfied (departmentReceived timelyInvestigation timelyHandling : Bool) : Bool :=
  !departmentReceived || (timelyInvestigation && timelyHandling)

theorem article33_reporting_and_followup :
    article33CanReport true false = true ∧
    article33CanReport false true = true ∧
    ∀ investigation handling,
      article33FollowupSatisfied true investigation handling = true ↔
        investigation = true ∧ handling = true := by
  refine ⟨rfl, rfl, ?_⟩
  intro investigation handling
  cases investigation <;> cases handling <;> decide

example : article33CanReport false false = false := rfl
example : article33FollowupSatisfied true true false = false := rfl
example : article33FollowupSatisfied true true true = true := rfl
```

</details>

> 第三十六条　县级以上人民政府及其有关部门、专业公共卫生机构、公立医院侵占、挪用公共卫生服务资金的，由相关有权机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。

[第 36 条 · 指定机构侵占或挪用公共卫生服务资金的后果 · 查看 Lean 形式化](宁夏回族自治区公共卫生服务促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定机构侵占或挪用公共卫生服务资金的后果。县级以上人民政府及其有关部门、专业公共卫生机构和公立医院侵占或挪用该资金时，由有权机关责令限期改正。情节严重时，另对直接负责的主管人员和其他直接责任人员依法给予处分。 -/
def article36CorrectionRequired (coveredBody encroached diverted : Bool) : Bool :=
  coveredBody && (encroached || diverted)

def article36DisciplineRequired (coveredBody encroached diverted serious : Bool) : Bool :=
  article36CorrectionRequired coveredBody encroached diverted && serious

theorem article36_discipline_requires_seriousness
    (coveredBody encroached diverted : Bool) :
    article36DisciplineRequired coveredBody encroached diverted false = false := by
  unfold article36DisciplineRequired
  cases article36CorrectionRequired coveredBody encroached diverted <;> rfl

example : article36DisciplineRequired true false true true = true := rfl
example : article36CorrectionRequired true false true = true := rfl
example : article36DisciplineRequired false true false true = false := rfl
```

</details>

### [宁夏回族自治区公共文化服务保障条例](https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23)

索引公布日 2022-07-29，施行日 2022-09-01。

> 第十六条　任何单位和个人不得侵占、挪用、擅自拆除公共文化设施，不得擅自改变公共文化设施的功能、用途或者妨碍其正常运行，不得将公共文化设施用于与公共文化服务无关的商业经营活动。
> 因城乡建设确需拆除公共文化设施或者改变其功能、用途的，应当依法重建、改建，并坚持先建设后拆除或者建设拆除同时进行。建设拆除同时进行的，所在地县级以上人民政府及其有关部门应当合理安排过渡性公共文化设施，保证公共文化服务不间断。

[第 16 条 · 因城乡建设确需拆除公共文化设施的情形 · 查看 Lean 形式化](宁夏回族自治区公共文化服务保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因城乡建设确需拆除公共文化设施的情形。依法重建或改建，须先建设后拆除，或同时进行且安排过渡设施以保证服务不间断 -/
def removalMeetsRequirements (lawfulRebuildOrAdapt buildFirst simultaneous interim uninterrupted : Bool) : Bool :=
  lawfulRebuildOrAdapt && (buildFirst || (simultaneous && interim && uninterrupted))

theorem simultaneousRemovalNeedsInterimFacility :
    removalMeetsRequirements true false true false true = false := by decide

example : removalMeetsRequirements true false true true true = true := by decide
example : removalMeetsRequirements true false true true false = false := by decide
example : removalMeetsRequirements true true false false false = true := by decide
```

</details>

> 第二十五条　公共文化设施应当根据其功能、特点，按照国家和自治区有关规定向公众免费或者优惠开放。
> 公共文化设施开放收取费用的，应当每月定期向中小学生免费开放，并按照国家和自治区有关规定对未成年人、老年人、现（退）役军人、消防救援人员、残疾人等免费或者优惠开放。

[第 25 条 · 收费开放的公共文化设施 · 查看 Lean 形式化](宁夏回族自治区公共文化服务保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费开放的公共文化设施。每月定期向中小学生免费开放，并依规定向规定群体免费或优惠开放 -/
def paidOpeningMeetsRequirements (monthlyFreeForStudents freeOrDiscountedForProtectedGroups : Bool) : Bool :=
  monthlyFreeForStudents && freeOrDiscountedForProtectedGroups

theorem paidFacilityNeedsMonthlyFreeStudentAccess (groupAccess : Bool) :
    paidOpeningMeetsRequirements false groupAccess = false := by rfl

example : paidOpeningMeetsRequirements true true = true := by decide
example : paidOpeningMeetsRequirements true false = false := by decide
```

</details>

### [宁夏回族自治区公安机关警务辅助人员条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e)

索引公布日 2020-09-27，施行日 2021-01-01。

> 第十七条　自治区公安机关应当会同同级人力资源社会保障、财政部门核定全区辅警薪酬标准，报自治区人民政府批准后实施。
> 辅警薪酬标准实行动态调整机制。

[第 17 条 · 限全区辅警薪酬标准的核定和实施程序。 · 查看 Lean 形式化](宁夏回族自治区公安机关警务辅助人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限全区辅警薪酬标准的核定和实施程序。。核定由自治区公安机关会同同级人社、财政部门进行，实施以前须经自治区人民政府批准。 -/
def salaryImplementation (jointReview laborFinanceReview approved : Bool) : Bool :=
  jointReview && laborFinanceReview && approved

theorem salaryImplementationRequiresApproval (approved : Bool) :
    salaryImplementation true true approved = approved := by
  cases approved <;> rfl

example : salaryImplementation true true true = true := rfl
example : salaryImplementation true true false = false := rfl
```

</details>

> 第十九条　辅警和其所在的公安机关应当依法参加基本养老、医疗、工伤、失业、生育等社会保险，缴存住房公积金。
> 公安机关应当为辅警办理人身意外伤害保险，定期组织辅警参加健康检查。
> 辅警享有的假期和其他相关待遇，执行国家和自治区有关规定。

[第 19 条 · 限第一款所列基本社会保险与住房公积金事项。 · 查看 Lean 形式化](宁夏回族自治区公安机关警务辅助人员条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限第一款所列基本社会保险与住房公积金事项。。所列五项基本社会保险均应依法参加，并应缴存住房公积金。 -/
structure Benefits where
  pension : Bool
  medical : Bool
  injury : Bool
  unemployment : Bool
  maternity : Bool
  housingFund : Bool

def listedBenefitsSatisfied (benefits : Benefits) : Bool :=
  benefits.pension && benefits.medical && benefits.injury &&
    benefits.unemployment && benefits.maternity && benefits.housingFund

theorem housingContributionDoesNotReplaceInjuryInsurance (injury : Bool) :
    listedBenefitsSatisfied ⟨true, true, injury, true, true, true⟩ = injury := by
  cases injury <;> rfl

example : listedBenefitsSatisfied ⟨true, true, true, true, true, true⟩ = true := rfl
example : listedBenefitsSatisfied ⟨true, true, false, true, true, true⟩ = false := rfl
```

</details>

### [宁夏回族自治区公民举报保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51)

索引公布日 1991-12-28。

> 第七条　各级举报机构应在接到举报后的十五日内做出处理决定。属于举报机构受理范围，举报事实基本清楚的署名举报，告知举报人予以受理；不属举报机构受理范围的，告知举报人向有管辖权的单位投诉，也可经举报人同意转办。
> 属于举报机构受理范围，举报事实基本清楚的匿名举报，应及时办理。

[第 7 条 · 署名举报的受理告知 · 查看 Lean 形式化](宁夏回族自治区公民举报保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 署名举报的受理告知。处理决定以接到举报后十五日内为限，对属受理范围、事实基本清楚的署名举报告知予以受理。 -/
def timelyNamedAcceptance (days : Nat) (inScope clearFacts signed : Bool) : Prop :=
  days ≤ 15 ∧ inScope = true ∧ clearFacts = true ∧ signed = true

theorem timelyNamedAcceptanceConditions (days : Nat) (inScope clearFacts signed : Bool)
    (h : timelyNamedAcceptance days inScope clearFacts signed) :
    days ≤ 15 ∧ inScope = true :=
  ⟨h.1, h.2.1⟩

example : timelyNamedAcceptance 15 true true true := by
  unfold timelyNamedAcceptance
  decide

example : ¬ timelyNamedAcceptance 16 true true true := by
  unfold timelyNamedAcceptance
  decide

example : ¬ timelyNamedAcceptance 15 true true false := by
  unfold timelyNamedAcceptance
  decide
```

</details>

> 第九条　举报人对举报案件处理结果有异议的，可在接到答复后十五日内，向办案单位申请复议。办案单位应在接到复议申请后的一个月内，将复议结果告知举报人。

[第 9 条 · 举报处理结果复议申请与复议结果告知期限 · 查看 Lean 形式化](宁夏回族自治区公民举报保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报处理结果复议申请与复议结果告知期限。举报人对处理结果有异议的，可在接到答复后十五日内向办案单位申请复议；办案单位应自收到申请起一个月内告知结果。 -/
def complaintReviewTimely (disagrees : Bool) (daysFromReply monthsFromApplication : Nat) :
    Prop :=
  disagrees = true ∧ daysFromReply ≤ 15 ∧ monthsFromApplication ≤ 1

theorem reviewNoticeWithinOneMonth (disagrees : Bool) (days months : Nat)
    (h : complaintReviewTimely disagrees days months) : months ≤ 1 :=
  h.2.2

example : complaintReviewTimely true 15 1 := by
  unfold complaintReviewTimely
  decide

example : ¬ complaintReviewTimely true 16 1 := by
  unfold complaintReviewTimely
  decide

example : ¬ complaintReviewTimely true 15 2 := by
  unfold complaintReviewTimely
  decide
```

</details>

### [宁夏回族自治区公证条例](https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557)

索引公布日 2021-09-24，施行日 2021-11-01。

> 第二十六条　公证机构收到当事人提出的公证申请后，应当当场决定是否受理。当事人提交的证明材料不齐全或者不符合法定情形的，公证机构应当在三个工作日内一次性告知当事人需要补充的全部材料内容；逾期不告知的，自收到申请材料之日起即为受理。不予受理的，应当说明理由并书面告知当事人。
> 凡是能够通过有效证照证明或者部门间信息共享核验的证明材料，公证机构不得让当事人重复提供。

[第 26 条 · 证明材料补正告知 · 查看 Lean 形式化](宁夏回族自治区公证条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证明材料补正告知。材料不齐全或不符合法定情形时，三个工作日内未一次性告知全部需补充材料内容的，自收到申请材料之日起视为受理。 -/
def deemedAcceptedFromReceipt (complete conforms timelyFullNotice : Bool) : Bool :=
  (!complete || !conforms) && !timelyFullNotice

theorem completeMaterialsDoNotTriggerDeemedAcceptance (notice : Bool) :
    deemedAcceptedFromReceipt true true notice = false := rfl

example : deemedAcceptedFromReceipt true false false = true := by decide
example : deemedAcceptedFromReceipt false true true = false := by decide
```

</details>

> 第三十条　公证机构经审查，认为当事人提供的证明材料真实、合法、充分，申请公证的事项真实、合法的，应当自受理公证申请之日起十五个工作日内出具公证书。但是，因不可抗力、补充证明材料或者需要核实有关情况的，所需时间不计算在期限内，并应当及时告知当事人或者其代理人。

[第 30 条 · 符合出证条件的公证申请 · 查看 Lean 形式化](宁夏回族自治区公证条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合出证条件的公证申请。证明材料真实、合法且充分，公证事项真实、合法时，以自受理日起十五个工作日为出证期限，法定事由所需时间不计入。 -/
def issuanceRequired (evidenceTrue evidenceLawful sufficient matterTrue matterLawful : Bool) : Bool :=
  evidenceTrue && evidenceLawful && sufficient && matterTrue && matterLawful

def meetsIssuanceDeadline (elapsed excluded : Nat) : Prop :=
  elapsed - excluded ≤ 15

theorem issuanceAtAdjustedDeadline (excluded : Nat) :
    meetsIssuanceDeadline (excluded + 15) excluded := by
  unfold meetsIssuanceDeadline
  omega

example : issuanceRequired true true true true true = true ∧
    meetsIssuanceDeadline 19 4 := by
  unfold meetsIssuanceDeadline
  decide

example : issuanceRequired true true false true true = false ∧
    ¬ meetsIssuanceDeadline 20 4 := by
  unfold meetsIssuanceDeadline
  decide
```

</details>

### [宁夏回族自治区公路路政管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645)

索引公布日 2020-06-09，施行日 2020-06-09。

> 第二十八条　本条例所称公路两侧建筑控制区是指公路用地外缘以外一定距离的区域，其距离的标准是：
> （一）高速公路和一级公路不少于三十米；
> （二）国道不少于二十米；
> （三）省道不少于十五米；
> （四）县道不少于十米；
> （五）乡道不少于五米。
> 建筑控制区划定后，县级以上人民政府交通运输主管部门应当设置标桩、界桩。

[第 28 条 · 第一款 · 查看 Lean 形式化](宁夏回族自治区公路路政管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。按公路类别确定建筑控制区从公路用地外缘起算的最低距离。 -/
inductive RoadCategory where
  | expresswayOrFirstClass | national | provincial | county | township

def controlZoneMinimumMetres : RoadCategory → Nat
  | .expresswayOrFirstClass => 30
  | .national => 20
  | .provincial => 15
  | .county => 10
  | .township => 5

def meetsControlZoneMinimum (category : RoadCategory) (metres : Nat) : Prop :=
  controlZoneMinimumMetres category ≤ metres

theorem firstClassMinimumExceedsNationalByTen :
    controlZoneMinimumMetres .expresswayOrFirstClass =
      controlZoneMinimumMetres .national + 10 := rfl

example : meetsControlZoneMinimum .provincial 15 := by
  unfold meetsControlZoneMinimum controlZoneMinimumMetres
  decide
example : ¬ meetsControlZoneMinimum .provincial 14 := by
  unfold meetsControlZoneMinimum controlZoneMinimumMetres
  decide
```

</details>

> 第三十三条　在公路两侧的建筑物与公路路肩边缘之间填土打地坪的，应当报交通运输主管部门批准，并负责重建公路排水设施，其地坪标高必须低于公路路肩三十厘米以上。对公路路产造成损失的，应当给予补偿。

[第 33 条 · 地坪施工条件及路产损失补偿 · 查看 Lean 形式化](宁夏回族自治区公路路政管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地坪施工条件及路产损失补偿。在建筑物与路肩边缘之间填土打地坪应经批准、重建排水设施，地坪较路肩低至少三十厘米。造成路产损失时还须补偿。 -/
def compliesWithGradingRules (approved drainageRebuilt roadPropertyLoss compensated : Prop)
    (belowShoulderCm : Nat) : Prop :=
  approved ∧ drainageRebuilt ∧ 30 ≤ belowShoulderCm ∧ (roadPropertyLoss → compensated)

theorem lossRequiresCompensation (approved rebuilt loss compensated : Prop) (depth : Nat)
    (h : compliesWithGradingRules approved rebuilt loss compensated depth)
    (damaged : loss) : compensated :=
  h.2.2.2 damaged

example : compliesWithGradingRules True True False False 30 := by
  unfold compliesWithGradingRules
  decide
example : ¬ compliesWithGradingRules True True True False 30 := by
  unfold compliesWithGradingRules
  decide
example : ¬ compliesWithGradingRules True True True True 29 := by
  unfold compliesWithGradingRules
  decide
```

</details>

### [宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第四条　自然保护区所在地的县级以上人民政府应当加强对自然保护区建设的统筹协调，完善支持自然保护区建设的政策措施，将自然保护区建设纳入国民经济和社会发展相关规划。

[第 4 条 · 保护区建设规划 · 查看 Lean 形式化](宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区建设规划。所在地县级以上人民政府应当统筹协调、完善支持措施并纳入相关规划。 -/
def reservePlanningCompliant (inJurisdiction countyOrAbove coordinated support planned : Bool) : Bool :=
  !(inJurisdiction && countyOrAbove) || (coordinated && support && planned)

theorem planningRequiresAllMeasures (coordinated support planned : Bool) :
    reservePlanningCompliant true true coordinated support planned =
      (coordinated && support && planned) := by
  rfl

example : reservePlanningCompliant true true true true true = true := by decide
example : reservePlanningCompliant true true true false true = false := by decide
```

</details>

> 第十六条　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。

[第 16 条 · 行政处罚救济 · 查看 Lean 形式化](宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚救济。当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。 -/
def reservePenaltyRemedy (party contestsPenalty lawfulReview lawfulLitigation : Bool) : Bool :=
  party && contestsPenalty && (lawfulReview || lawfulLitigation)

theorem eitherLawfulRemedySuffices (lawfulReview lawfulLitigation : Bool) :
    reservePenaltyRemedy true true lawfulReview lawfulLitigation =
      (lawfulReview || lawfulLitigation) := by
  rfl

example : reservePenaltyRemedy true true false true = true := by decide
example : reservePenaltyRemedy true true true false = true := by decide
example : reservePenaltyRemedy false true true true = false := by decide
```

</details>

### [宁夏回族自治区养老服务促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9)

索引公布日 2016-11-30，施行日 2017-01-01。

> 第二十三条　养老机构应当依法设立。
> 养老机构因暂停或者终止养老服务的，应当提前六十日向民政部门提交老年人安置方案。民政部门、养老机构所在社区，应当协调监督做好相关事宜。

[第 23 条 · 第二款前句 · 查看 Lean 形式化](宁夏回族自治区养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款前句。暂停或者终止养老服务的养老机构应提前至少六十日向民政部门提交安置方案。 -/
def placementPlanTimely (suspending terminating submittedToCivilAffairs : Bool)
    (daysBefore : Nat) : Prop :=
  suspending = true ∨ terminating = true →
    submittedToCivilAffairs = true ∧ 60 ≤ daysBefore

theorem placementDeadlineSameForSuspensionAndTermination (filed : Bool) (days : Nat) :
    placementPlanTimely true false filed days ↔ placementPlanTimely false true filed days := by
  simp [placementPlanTimely]

example : placementPlanTimely true false true 60 := by
  simp [placementPlanTimely]

example : ¬ placementPlanTimely false true true 59 := by
  simp [placementPlanTimely]
```

</details>

> 第三十一条　自治区财政应当每年统筹安排一定资金，用于养老服务设施建设和养老服务工作。
> 对符合条件的养老机构及其他养老服务组织，县级以上人民政府应当给予建设补贴和运营补贴。
> 县级以上人民政府本级福利彩票公益金的百分之五十以上应当用于发展养老服务业。

[第 31 条 · 第三款 · 查看 Lean 形式化](宁夏回族自治区养老服务促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。县级以上人民政府本级福利彩票公益金用于发展养老服务业的比例至少为百分之五十。 -/
def eldercareFundingFloorMet (total allocated : Nat) : Prop :=
  total ≤ 2 * allocated

theorem eldercareFundingFloorMonotone {total allocated increased : Nat}
    (funded : eldercareFundingFloorMet total allocated) (more : allocated ≤ increased) :
    eldercareFundingFloorMet total increased :=
  Nat.le_trans funded (Nat.mul_le_mul_left 2 more)

example : eldercareFundingFloorMet 100 50 := by
  unfold eldercareFundingFloorMet
  decide

example : ¬ eldercareFundingFloorMet 101 50 := by
  unfold eldercareFundingFloorMet
  decide
```

</details>

### [宁夏回族自治区农业机械化促进条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0)

索引公布日 2019-09-27，施行日 2019-09-27。

> 第二十六条　县级以上人民政府应当安排农机购置补贴专项资金，对农民和农业生产经营组织购买国家和自治区支持推广的具有先进性适用性的农业机械给予补贴。

[第 26 条 · 农机购置补贴对象 · 查看 Lean 形式化](宁夏回族自治区农业机械化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农机购置补贴对象。农民或农业生产经营组织购买国家和自治区支持推广的先进适用农机，属于本条补贴对象。 -/
def purchaseSubsidyEligible (farmer operator nationalSupport regionalSupport advanced applicable : Bool) : Bool :=
  (farmer || operator) && nationalSupport && regionalSupport && advanced && applicable

theorem purchaseSubsidyRequiresBothSupports (farmer operator nationalSupport regionalSupport advanced applicable : Bool)
    (eligible : purchaseSubsidyEligible farmer operator nationalSupport regionalSupport advanced applicable = true) :
    nationalSupport = true ∧ regionalSupport = true := by
  simp [purchaseSubsidyEligible, Bool.and_eq_true] at eligible
  exact ⟨eligible.1.1.1.2, eligible.1.1.2⟩

example : purchaseSubsidyEligible false true true true true true = true := by decide
example : purchaseSubsidyEligible true false true false true true = false := by decide
```

</details>

> 第二十七条　国家投资购置的大中型农业机械变卖、报废，应当按规定报批。变卖、报废所得的资金应当用于购买、更新农业机械及其设备，不得挪用。
> 农村集体经济组织所有的大中型农业机械变卖、报废所得资金的使用，应当经农村集体经济组织全体成员或者成员代表会集体决定。

[第 27 条 · 农村集体所有大中型农机处置所得的使用 · 查看 Lean 形式化](宁夏回族自治区农业机械化促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体所有大中型农机处置所得的使用。使用变卖或报废所得资金，应经全体成员或者成员代表会集体决定。 -/
def collectiveProceedsUseApproved (allMembers representativeMeeting : Bool) : Bool :=
  allMembers || representativeMeeting

theorem collectiveProceedsRequireDecision (allMembers representativeMeeting : Bool)
    (approved : collectiveProceedsUseApproved allMembers representativeMeeting = true) :
    allMembers = true ∨ representativeMeeting = true := by
  simpa [collectiveProceedsUseApproved, Bool.or_eq_true] using approved

example : collectiveProceedsUseApproved false true = true := by decide
example : collectiveProceedsUseApproved false false = false := by decide
```

</details>

### [宁夏回族自治区农业机械安全监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9)

索引公布日 2011-01-07，施行日 2011-03-01。

> 第四条　县级以上人民政府应当保障农业机械安全监督管理的技术装备、宣传教育和基础设施建设的财政投入，将农业机械安全监督管理经费列入本级财政预算。
> 县级以上人民政府应当对农民购买农业机械给予补贴，对农业机械登记、检验以及使用操作的培训、考试、审验等实行免费管理。

[第 4 条 · 第一款财政投入和经费预算 · 查看 Lean 形式化](宁夏回族自治区农业机械安全监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款财政投入和经费预算。技术装备、宣传教育与基础设施均应有财政投入，监管经费应列入本级预算。 -/
def agriculturalFundingCompliant (equipment education infrastructure budgeted : Bool) : Bool :=
  equipment && education && infrastructure && budgeted

theorem agriculturalBudgetRequired (equipment education infrastructure : Bool) :
    agriculturalFundingCompliant equipment education infrastructure false = false := by
  cases equipment <;> cases education <;> cases infrastructure <;> rfl

example : agriculturalFundingCompliant true true true true = true := by decide
example : agriculturalFundingCompliant true false true true = false := by decide
```

</details>

> 第二十六条　县级以上人民政府农业机械化主管部门应当建立值班制度，并向社会公布值班电话，保持通讯畅通，及时受理举报投诉。

[第 26 条 · 值班和举报投诉受理 · 查看 Lean 形式化](宁夏回族自治区农业机械安全监督管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 值班和举报投诉受理。主管部门应建立值班制度、向社会公布值班电话、保持通讯畅通并及时受理举报投诉。 -/
def dutyReceptionCompliant (dutySystem phonePublished reachable timelyReception : Bool) : Bool :=
  dutySystem && phonePublished && reachable && timelyReception

theorem dutyContactAccessible (dutySystem phonePublished reachable timelyReception : Bool)
    (compliant : dutyReceptionCompliant dutySystem phonePublished reachable timelyReception = true) :
    phonePublished = true ∧ reachable = true := by
  simpa [dutyReceptionCompliant, Bool.and_eq_true] using
    (show phonePublished && reachable = true from by
      cases dutySystem <;> cases phonePublished <;> cases reachable <;> cases timelyReception <;>
        simp_all [dutyReceptionCompliant])

example : dutyReceptionCompliant true true true true = true := by decide
example : dutyReceptionCompliant true true true false = false := by decide
```

</details>

### [宁夏回族自治区农村公路条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03)

索引公布日 2017-09-28，施行日 2017-11-01。

> 第十一条　新建、改建和扩建农村公路，其相应的公路附属设施应当与公路主体工程同时设计、同时施工、同时交付使用。
> 农村公路建设项目应当依法进行验收；未经验收或者验收不合格的，不得交付使用。

[第 11 条 · 第二款交付限制 · 查看 Lean 形式化](宁夏回族自治区农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款交付限制。未验收或者验收不合格不得交付。 -/
def deliveryBarred (accepted passed : Bool) : Bool :=
  !accepted || !passed

theorem failedAcceptanceBarsDelivery (accepted : Bool) :
    deliveryBarred accepted false = true := by
  cases accepted <;> rfl

example : deliveryBarred false false = true := by decide
example : deliveryBarred true true = false := by decide
```

</details>

> 第十四条　农村公路建设项目的建设单位应当建立工程档案，保存工程资料，竣工验收合格后移交农村公路养护单位。

[第 14 条 · 竣工验收后的档案移交 · 查看 Lean 形式化](宁夏回族自治区农村公路条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收后的档案移交。建设单位于竣工验收合格后向养护单位移交工程档案。 -/
def archiveTransferDue (completionInspected passed : Bool) : Bool :=
  completionInspected && passed

theorem noTransferTriggerBeforeCompletedAcceptance (passed : Bool) :
    archiveTransferDue false passed = false := rfl

example : archiveTransferDue true true = true := by decide
example : archiveTransferDue true false = false := by decide
```

</details>

### [宁夏回族自治区农村集体经济承包合同管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35)

索引公布日 2015-05-20。

> 第六条　具有生产经营能力的农村集体经济组织的成员或者村民承包经营本集体经济组织或者村民委员会发包项目的是承包方。本集体经济组织或者村民委员会以外的单位和个人，持有合法证明，由有担保能力的第三者担保或者有相应财产抵押，经发包方同意，也可以成为承包方。
> 在同等条件下，本集体经济组织成员或者本村村民有优先承包权。

[第 6 条 · 外部单位和个人承包 · 查看 Lean 形式化](宁夏回族自治区农村集体经济承包合同管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外部单位和个人承包。合法证明、担保或抵押及发包方同意 -/
def outsideContractorEligible (proof guarantee mortgage consent : Bool) : Bool :=
  proof && (guarantee || mortgage) && consent

theorem outsideContractorConditions (proof guarantee mortgage consent : Bool) :
    outsideContractorEligible proof guarantee mortgage consent = true ↔
      proof = true ∧ (guarantee = true ∨ mortgage = true) ∧ consent = true := by
  cases proof <;> cases guarantee <;> cases mortgage <;> cases consent <;> decide

example : outsideContractorEligible true false true true = true := by decide
example : outsideContractorEligible true true false false = false := by decide
```

</details>

> 第十三条　当事人要求变更或者解除承包合同时，应当由双方协商达成书面协议，经合同管理机关审核同意。经过鉴证或者公证的承包合同变更或者解除还应向原鉴证或者公证机关备案。

[第 13 条 · 申请变更或解除承包合同 · 查看 Lean 形式化](宁夏回族自治区农村集体经济承包合同管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请变更或解除承包合同。双方达成书面协议并经管理机关审核同意，曾鉴证或公证的还须向原机关备案 -/
def changeProcedureComplete (writtenAgreement managementApproval previouslyCertifiedOrNotarized filedWithOriginalAuthority : Bool) : Bool :=
  writtenAgreement && managementApproval && (!previouslyCertifiedOrNotarized || filedWithOriginalAuthority)

theorem recordedContractNeedsFiling (agreement approval : Bool) :
    changeProcedureComplete agreement approval true false = false := by
  cases agreement <;> cases approval <;> decide

example : changeProcedureComplete true true false false = true := by decide
example : changeProcedureComplete true true true false = false := by decide
```

</details>

### [宁夏回族自治区刑事被害人困难救助条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1)

索引公布日 2009-11-19，施行日 2010-01-01。

> 第七条　刑事被害人或者其近亲属申请困难救助，办案机关应当在受理困难救助申请之日起十个工作日内提出是否给予救助的意见，并对决定给予救助的，办理相关的审批手续。
> 对已经获得一次性救助或者困难救助申请已由其他机关受理尚未办结的，不予受理。
> 对不予受理的，办案机关应当在五个工作日内书面通知救助申请人。

[第 7 条 · 第二款、第三款 · 查看 Lean 形式化](宁夏回族自治区刑事被害人困难救助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款、第三款。已经获得一次性救助，或者其他机关已受理且尚未办结的，不予受理。对不予受理的，在五个工作日内书面通知申请人。 -/
def barredApplication (alreadyHelped acceptedElsewhere resolvedElsewhere : Bool) : Bool :=
  alreadyHelped || (acceptedElsewhere && !resolvedElsewhere)

def refusalNoticeComplies (written : Bool) (workdays : Nat) : Bool :=
  written && decide (workdays ≤ 5)

theorem pending_elsewhere_notice (alreadyHelped written : Bool) (workdays : Nat) :
    barredApplication alreadyHelped true false = true ∧
      (refusalNoticeComplies written workdays = true ↔ written = true ∧ workdays ≤ 5) := by
  cases alreadyHelped <;> cases written <;> simp [barredApplication, refusalNoticeComplies]

example : barredApplication false true false = true := by decide
example : barredApplication false true true = false := by decide
example : refusalNoticeComplies true 5 = true := by decide
example : refusalNoticeComplies true 6 = false := by decide
```

</details>

> 第九条　救助金额应当根据刑事被害人实际损害后果和犯罪嫌疑人、被告人及其他赔偿义务人实际赔偿情况以及刑事被害人的家庭经济状况、维持最低生活水平所必需的支出等情况确定。
> 救助金额一般不超过一万元。极其特殊困难的，最高救助金额不超过五万元。

[第 9 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区刑事被害人困难救助条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。一般情形的救助金额上限为一万元，极其特殊困难情形的上限为五万元。金额以元计。 -/
def aidCap (exceptional : Bool) : Nat :=
  if exceptional then 50000 else 10000

def withinAidCap (exceptional : Bool) (yuan : Nat) : Prop :=
  yuan ≤ aidCap exceptional

theorem ordinary_amount_within_exceptional_cap (yuan : Nat)
    (h : withinAidCap false yuan) : withinAidCap true yuan :=
  Nat.le_trans h (by decide : aidCap false ≤ aidCap true)

example : withinAidCap false 10000 := by unfold withinAidCap; decide
example : ¬ withinAidCap false 10001 := by unfold withinAidCap; decide
example : withinAidCap true 50000 := by unfold withinAidCap; decide
example : ¬ withinAidCap true 50001 := by unfold withinAidCap; decide
```

</details>

### [宁夏回族自治区创业与就业促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1)

国家库快照版本 4028abcc612777930161283929d078a1。

> 第十七条　设立职业中介机构应当具备下列条件：
> （一）有明确的章程和管理制度；
> （二）有开展业务必备的固定场所、办公设施和不少于三万元的开办资金；
> （三）有三名以上具备相应职业资格的专职工作人员；
> （四）法律、法规规定的其他条件。

[第 17 条 · 职业中介机构设立条件 · 查看 Lean 形式化](宁夏回族自治区创业与就业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业中介机构设立条件。明确章程和管理制度、具备固定场所和办公设施、开办资金不少于三万元、至少三名有相应职业资格的专职工作人员，并满足其他法定条件。 -/
def AgencySetup (charter rules premises equipment other : Prop)
    (capital qualifiedStaff : Nat) : Prop :=
  charter ∧ rules ∧ premises ∧ equipment ∧
    30000 ≤ capital ∧ 3 ≤ qualifiedStaff ∧ other

theorem agency_meets_both_minima {charter rules premises equipment other : Prop}
    {capital qualifiedStaff : Nat}
    (h : AgencySetup charter rules premises equipment other capital qualifiedStaff) :
    30000 ≤ capital ∧ 3 ≤ qualifiedStaff :=
  ⟨h.2.2.2.2.1, h.2.2.2.2.2.1⟩

example : AgencySetup True True True True True 30000 3 := by
  unfold AgencySetup
  decide

example : ¬ AgencySetup True True True True True 29999 3 := by
  unfold AgencySetup
  decide

example : ¬ AgencySetup True True True True True 30000 2 := by
  unfold AgencySetup
  decide
```

</details>

> 第三十条　企业新招就业困难人员并与其签订一年以上期限劳动合同，依法缴纳社会保险费的，政府在相应期限内按实际新招人数给予社会保险补贴和岗位补贴，并可以享受贷款担保和贴息。
> 社会保险补贴和岗位补贴期限，除对距法定退休年龄不足五年的人员可延长至退休外，其余人员不超过三年。

[第 30 条 · 新招就业困难人员的社会保险补贴和岗位补贴 · 查看 Lean 形式化](宁夏回族自治区创业与就业促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新招就业困难人员的社会保险补贴和岗位补贴。新招就业困难人员且订立至少一年劳动合同并依法缴纳社会保险费。一般补贴不超过三年，距法定退休不足五年时可延长至退休。按整月表示期限，仅模型化资格及期限上限。 -/
def SubsidyConditions (newHire inDifficulty insurancePaid : Prop)
    (contractMonths monthsUntilRetirement subsidyMonths : Nat) : Prop :=
  newHire ∧ inDifficulty ∧ insurancePaid ∧ 12 ≤ contractMonths ∧
    (subsidyMonths ≤ 36 ∨
      (monthsUntilRetirement < 60 ∧ subsidyMonths ≤ monthsUntilRetirement))

theorem at_least_five_years_caps_subsidy
    {newHire inDifficulty insurancePaid : Prop}
    {contractMonths monthsUntilRetirement subsidyMonths : Nat}
    (h : SubsidyConditions newHire inDifficulty insurancePaid
      contractMonths monthsUntilRetirement subsidyMonths)
    (retirement : 60 ≤ monthsUntilRetirement) : subsidyMonths ≤ 36 := by
  rcases h.2.2.2.2 with ordinary | extension
  · exact ordinary
  · exact (Nat.not_lt_of_ge retirement extension.1).elim

example : SubsidyConditions True True True 59 59 59 := by
  unfold SubsidyConditions
  decide

example : ¬ SubsidyConditions True True True 60 60 37 := by
  unfold SubsidyConditions
  decide

example : ¬ SubsidyConditions True True True 11 59 10 := by
  unfold SubsidyConditions
  decide
```

</details>

### [宁夏回族自治区动物防疫条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c)

索引公布日 2021-11-30，施行日 2021-11-30。

> 第四条　县级以上人民政府应当将动物防疫工作纳入国民经济和社会发展规划，加强乡（镇）、街道办事处动物防疫组织和村级防疫员队伍建设，将动物疫病的监测、预防、控制、净化、消灭、检疫和病死动物的无害化处理，以及监督管理所需经费列入本级财政预算。

[第 4 条 · 规划、组织与预算管理 · 查看 Lean 形式化](宁夏回族自治区动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划、组织与预算管理。县级以上政府统筹规划、基层组织建设及本级经费预算。 -/
def administrativeSupport (planned townshipOrganization villageStaffing budgeted : Bool) : Bool :=
  planned && townshipOrganization && villageStaffing && budgeted

theorem villageStaffingRequired (townshipOrganization : Bool) :
    administrativeSupport true townshipOrganization false true = false := by
  cases townshipOrganization <;> decide

example : administrativeSupport true true true true = true := by decide
example : administrativeSupport true true true false = false := by decide
```

</details>

> 第四十六条　当事人对具体行政行为不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。

[第 46 条 · 具体行政行为的救济途径 · 查看 Lean 形式化](宁夏回族自治区动物防疫条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体行政行为的救济途径。当事人对具体行政行为不服时，可以依法申请行政复议，也可以向人民法院提起行政诉讼。 -/
def selectedAdministrativeRemedy (objects review litigation : Bool) : Bool :=
  objects && (review || litigation)

theorem eitherRemedySuffices (review litigation : Bool)
    (h : review = true ∨ litigation = true) :
    selectedAdministrativeRemedy true review litigation = true := by
  rcases h with h | h
  · simp [selectedAdministrativeRemedy, h]
  · simp [selectedAdministrativeRemedy, h]

example : selectedAdministrativeRemedy true false true = true := by decide
example : selectedAdministrativeRemedy true false false = false := by decide
```

</details>

### [宁夏回族自治区劳动合同条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93)

索引公布日 2005-03-25。

> 第十二条　订立劳动合同，用人单位的法定代表人、负责人或者其委托代理人应当与劳动者在劳动合同文本上签字或者盖章并注明日期，一式两份，用人单位和劳动者各执一份。
> 劳动合同当事人可以约定劳动合同的起始时间，未约定起始时间的，以当事人签字或者盖章的时间为准；当事人签字或者盖章时间不一致的，以最后一方签字或者盖章的时间为准。
> 劳动合同示范文本由自治区劳动保障行政部门制定，并向社会公布。

[第 12 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区劳动合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。有约定的按约定确定起始时间；无约定的按最后一方签字或者盖章的时间确定。 -/
def contractStartDate (agreed : Option Nat) (employerSigned workerSigned : Nat) : Nat :=
  agreed.getD (max employerSigned workerSigned)

theorem laterWorkerSignatureControls (employerSigned workerSigned : Nat)
    (later : employerSigned ≤ workerSigned) :
    contractStartDate none employerSigned workerSigned = workerSigned := by
  simpa [contractStartDate] using Nat.max_eq_right later

example : contractStartDate (some 15) 3 5 = 15 := by decide
example : contractStartDate none 3 5 ≠ 3 := by decide
```

</details>

> 第十七条　劳动合同当事人可以对由用人单位出资招用、培训或者提供其他特殊待遇的劳动者的服务期作出约定。但约定的服务期限不得超过劳动合同期。

[第 17 条 · 服务期约定 · 查看 Lean 形式化](宁夏回族自治区劳动合同条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务期约定。由用人单位出资招用、培训或者提供其他特殊待遇的劳动者可以约定服务期，约定服务期不得超过劳动合同期。 -/
def serviceTermPermitted (fundedRecruitment fundedTraining specialTreatment : Bool)
    (serviceTerm contractTerm : Nat) : Prop :=
  (fundedRecruitment = true ∨ fundedTraining = true ∨ specialTreatment = true) ∧
    serviceTerm ≤ contractTerm

theorem fundingDoesNotExtendContractTerm (serviceTerm contractTerm : Nat)
    (tooLong : contractTerm < serviceTerm) :
    ¬ serviceTermPermitted false true false serviceTerm contractTerm := by
  intro permitted
  exact Nat.not_le_of_lt tooLong permitted.2

example : serviceTermPermitted false true false 12 12 := by unfold serviceTermPermitted; decide
example : ¬ serviceTermPermitted false false false 6 12 := by unfold serviceTermPermitted; decide
```

</details>

### [宁夏回族自治区厂务公开条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b)

索引公布日 2006-07-21。

> 第九条　厂务公开的基本形式是职工大会或者职工代表大会。在职工大会或者职工代表大会闭会期间，可以通过职工代表团（组）长联席会、厂情发布会、情况通报会等形式公开。
> 企业应当设立固定的厂务公开栏，及时公布应当公开的事项，公布的时间不得少于十五日。
> 厂务公开的一般性和临时性事项可以通过内部信息网络、广播、电视、内部报刊、墙报等形式进行。

[第 9 条 · 企业在固定厂务公开栏公布应当公开的事项 · 查看 Lean 形式化](宁夏回族自治区厂务公开条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业在固定厂务公开栏公布应当公开的事项。企业须在固定厂务公开栏及时公布应当公开的事项，公布时间至少十五日。 -/
def noticeBoardPostingCompliant (fixedBoard timely : Bool) (days : Nat) : Prop :=
  fixedBoard = true ∧ timely = true ∧ 15 ≤ days

theorem noticeBoardCompliancePreservedByLongerPosting
    (fixedBoard timely : Bool) (days longer : Nat)
    (compliant : noticeBoardPostingCompliant fixedBoard timely days)
    (extended : days ≤ longer) :
    noticeBoardPostingCompliant fixedBoard timely longer :=
  ⟨compliant.1, compliant.2.1, Nat.le_trans compliant.2.2 extended⟩

example : noticeBoardPostingCompliant true true 15 := by
  unfold noticeBoardPostingCompliant
  decide
example : ¬ noticeBoardPostingCompliant true true 14 := by
  unfold noticeBoardPostingCompliant
  decide
```

</details>

> 第十条　企业的工会应当采取多种形式组织职工对本单位厂务公开工作情况进行经常性监督，并将职工的意见和建议及时反馈给单位厂务公开工作机构。
> 企业的厂务公开工作机构对工会反馈的意见和建议，应当在三十日内给予答复或者说明，对需要整改的事项提出整改措施。

[第 10 条 · 企业厂务公开工作机构处理工会反馈的意见和建议 · 查看 Lean 形式化](宁夏回族自治区厂务公开条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业厂务公开工作机构处理工会反馈的意见和建议。机构应在三十日内答复或者说明，对需要整改的事项提出整改措施。 -/
def unionFeedbackHandled (days : Nat) (answered explained needsRemediation proposedMeasures : Bool) : Prop :=
  days ≤ 30 ∧ (answered = true ∨ explained = true) ∧
    (needsRemediation = true → proposedMeasures = true)

theorem requiredRemediationCannotBeOmitted (days : Nat) (answered explained : Bool) :
    ¬ unionFeedbackHandled days answered explained true false := by
  intro handled
  have impossible : false = true := handled.2.2 rfl
  cases impossible

example : unionFeedbackHandled 30 false true true true := by
  unfold unionFeedbackHandled
  decide
example : ¬ unionFeedbackHandled 30 true false true false := by
  unfold unionFeedbackHandled
  decide
example : ¬ unionFeedbackHandled 31 true false false false := by
  unfold unionFeedbackHandled
  decide
```

</details>

### [宁夏回族自治区反不正当竞争条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a)

索引公布日 2012-03-29。

> 第八条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。
> 有下列情形之一的，不属于不正当竞争行为：
> （一）销售鲜活商品；
> （二）处理有效期限即将到期的商品或者其他积压的商品；
> （三）季节性降价；
> （四）因清偿债务、转产、歇业降价销售商品。

[第 8 条 · 全条 · 查看 Lean 形式化](宁夏回族自治区反不正当竞争条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。以排挤竞争对手为目的且低于成本的销售，若不属于四项例外，即触发本条禁止。 -/
def belowCostSaleProhibited (price cost : Nat) (exclusionPurpose freshGoods
    nearExpiryOrBacklogged seasonal debtConversionOrClosure : Bool) : Prop :=
  price < cost ∧ exclusionPurpose = true ∧ freshGoods = false ∧
    nearExpiryOrBacklogged = false ∧ seasonal = false ∧ debtConversionOrClosure = false

theorem seasonalReductionException (price cost : Nat)
    (exclusionPurpose freshGoods nearExpiryOrBacklogged debtConversionOrClosure : Bool) :
    ¬ belowCostSaleProhibited price cost exclusionPurpose freshGoods
      nearExpiryOrBacklogged true debtConversionOrClosure := by
  simp [belowCostSaleProhibited]

example : belowCostSaleProhibited 9 10 true false false false false := by
  unfold belowCostSaleProhibited
  decide

example : ¬ belowCostSaleProhibited 10 10 true false false false false := by
  unfold belowCostSaleProhibited
  decide
```

</details>

> 第二十八条　监督检查部门工作人员在检查不正当竞争行为时，执法人员不得少于两人，并应当向当事人或者有关人员出示检查证件；经营者有商业秘密的，应当为其保密。

[第 28 条 · 全条 · 查看 Lean 形式化](宁夏回族自治区反不正当竞争条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。检查时执法人员至少两人，且应出示检查证件；存在商业秘密时还须保密。 -/
def inspectionCompliant (officers : Nat) (credentialsShown hasTradeSecret
    secrecyPreserved : Bool) : Prop :=
  2 ≤ officers ∧ credentialsShown = true ∧
    (hasTradeSecret = true → secrecyPreserved = true)

theorem oneOfficerInsufficient (credentialsShown hasTradeSecret secrecyPreserved : Bool) :
    ¬ inspectionCompliant 1 credentialsShown hasTradeSecret secrecyPreserved := by
  intro compliant
  have impossible : ¬ (2 ≤ (1 : Nat)) := by decide
  exact impossible compliant.1

example : inspectionCompliant 2 true false false := by
  unfold inspectionCompliant
  decide

example : ¬ inspectionCompliant 2 true true false := by
  unfold inspectionCompliant
  decide
```

</details>

### [宁夏回族自治区发展中医条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da)

索引公布日 2002-03-28，施行日 2002-09-01。

> 第六条　县级以上人民政府卫生行政部门主管本行政区域内的中医工作。
> 自治区、设区的市人民政府卫生行政部门内应当设置中医管理机构。县（市、市辖区）人民政府卫生行政部门应当配备中医专职管理人员。
> 县级以上人民政府计划、财政、人事、劳动和社会保障、教育、科技、药品监督管理等部门，按照职责分工共同做好发展中医工作。

[第 6 条 · 自治区、设区的市和县级人民政府卫生行政部门内部管理配置 · 查看 Lean 形式化](宁夏回族自治区发展中医条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区、设区的市和县级人民政府卫生行政部门内部管理配置。自治区、设区的市设置中医管理机构，县（市、市辖区）配备中医专职管理人员。 -/
inductive AdministrationLevel where
  | autonomousRegion
  | cityWithDistricts
  | countyLevel

def staffingCompliant (level : AdministrationLevel)
    (hasManagementOffice hasDedicatedStaff : Bool) : Bool :=
  match level with
  | .autonomousRegion | .cityWithDistricts => hasManagementOffice
  | .countyLevel => hasDedicatedStaff

theorem regionalAndCityInstitution (hasManagementOffice hasDedicatedStaff : Bool) :
    staffingCompliant .autonomousRegion hasManagementOffice hasDedicatedStaff =
      staffingCompliant .cityWithDistricts hasManagementOffice hasDedicatedStaff := by
  rfl

example : staffingCompliant .countyLevel false true = true := by decide
example : staffingCompliant .cityWithDistricts false true = false := by decide
```

</details>

> 第十三条　各级人民政府卫生行政部门和财政部门应当加强中医经费的管理。中医事业费和中医专项经费实行专款专用，不得挪用、克扣、截留。

[第 13 条 · 中医事业费与中医专项经费的用途管理 · 查看 Lean 形式化](宁夏回族自治区发展中医条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中医事业费与中医专项经费的用途管理。两类经费均须专款专用，并禁止挪用、克扣和截留。 -/
inductive TcmFunds where
  | operating
  | special

def fundsUseCompliant (_funds : TcmFunds)
    (earmarked diverted deducted withheld : Bool) : Bool :=
  earmarked && !diverted && !deducted && !withheld

theorem withholdingFailsEarmarking (funds : TcmFunds)
    (earmarked diverted deducted : Bool) :
    fundsUseCompliant funds earmarked diverted deducted true = false := by
  cases earmarked <;> cases diverted <;> cases deducted <;> rfl

example : fundsUseCompliant .operating true false false false = true := by decide
example : fundsUseCompliant .special true false true false = false := by decide
```

</details>

### [宁夏回族自治区司法鉴定管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4)

索引公布日 2023-09-23，施行日 2023-11-01。

> 第十三条　司法鉴定许可证件自颁发之日起五年内有效。有效期届满需要延续的，司法鉴定机构、司法鉴定人应当在届满三十日前提出延续申请。
> 司法鉴定许可证件的登记事项发生变化的，司法鉴定机构、司法鉴定人应当及时提出变更申请。
> 司法鉴定许可证件延续、变更的，执行本条例第九条、第十条、第十二条的规定。

[第 13 条 · 第一款续期申请期限、第二款登记事项变更 · 查看 Lean 形式化](宁夏回族自治区司法鉴定管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款续期申请期限、第二款登记事项变更。以申请日距有效期届满的天数表示续期申请期限；登记事项变化触发及时提出变更申请的要求。 -/
def article13ApplicationDuties
    (needsRenewal registrationChanged timelyChangeApplication : Bool)
    (daysBeforeExpiry : Nat) : Prop :=
  (needsRenewal = true → 30 ≤ daysBeforeExpiry) ∧
    (registrationChanged = true → timelyChangeApplication = true)

theorem article13_renewal_and_change (timelyChangeApplication : Bool)
    (daysBeforeExpiry : Nat) :
    article13ApplicationDuties true true timelyChangeApplication daysBeforeExpiry ↔
      30 ≤ daysBeforeExpiry ∧ timelyChangeApplication = true := by
  simp [article13ApplicationDuties]

example : article13ApplicationDuties true true true 30 := by
  unfold article13ApplicationDuties
  decide

example : ¬ article13ApplicationDuties true true true 29 := by
  unfold article13ApplicationDuties
  decide

example : ¬ article13ApplicationDuties false true false 0 := by
  unfold article13ApplicationDuties
  decide
```

</details>

> 第三十六条　自治区人民政府司法行政部门按年度编制司法鉴定机构、司法鉴定人名册并予以公告，名册实行动态管理。
> 对增加、依法注销或者撤销登记的司法鉴定机构、司法鉴定人，应当及时更新电子名册并向社会公告。

[第 36 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区司法鉴定管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。增加、依法注销或撤销登记时，及时更新电子名册并向社会公告。 -/
def article36RosterDuties
    (added lawfullyCancelled revoked timelyUpdated publiclyAnnounced : Bool) : Prop :=
  (added = true ∨ lawfullyCancelled = true ∨ revoked = true) →
    timelyUpdated = true ∧ publiclyAnnounced = true

theorem article36_cancellation_requires_update_and_notice
    (added revoked timelyUpdated publiclyAnnounced : Bool) :
    article36RosterDuties added true revoked timelyUpdated publiclyAnnounced ↔
      timelyUpdated = true ∧ publiclyAnnounced = true := by
  simp [article36RosterDuties]

example : article36RosterDuties true false false true true := by
  simp [article36RosterDuties]

example : ¬ article36RosterDuties false false true true false := by
  simp [article36RosterDuties]
```

</details>

### [宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第十三条　规范性文件应当自公布之日起三十日内报送备案。
> 报送备案时，应当一并报送纸质文本和电子文本。
> 制定机关应当将备案报告、政府令或者公告、有关修改或者废止的决定、规范性文件文本以及说明等有关文件（以下简称备案文件）的纸质文本装订成册，一式五份报送备案。
> 电子文本应当通过备案审查信息平台报送。报送的电子文本应当包括全部备案文件，并符合相关格式标准和要求。

[第 13 条 · 规范性文件报送备案 · 查看 Lean 形式化](宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规范性文件报送备案。公布之日起三十日内一并报送装订成册的一式五份纸本及通过备案审查信息平台提交的完整合格式电子文本。 -/
def filingSubmissionCompliant (elapsedDays paperCopies : Nat)
    (submittedTogether boundPaperIncludesFilingDocuments
      electronicSentThroughPlatform electronicComplete electronicFormatValid : Prop) : Prop :=
  elapsedDays ≤ 30 ∧ paperCopies = 5 ∧ submittedTogether ∧
    boundPaperIncludesFilingDocuments ∧ electronicSentThroughPlatform ∧
    electronicComplete ∧ electronicFormatValid

theorem filingRequiresDeadlineAndCopyCount
    {elapsedDays paperCopies : Nat}
    {submittedTogether boundPaperIncludesFilingDocuments electronicSentThroughPlatform
      electronicComplete electronicFormatValid : Prop}
    (compliant : filingSubmissionCompliant elapsedDays paperCopies submittedTogether
      boundPaperIncludesFilingDocuments electronicSentThroughPlatform electronicComplete
      electronicFormatValid) :
    elapsedDays ≤ 30 ∧ paperCopies = 5 :=
  ⟨compliant.1, compliant.2.1⟩

example : filingSubmissionCompliant 30 5 True True True True True := by
  unfold filingSubmissionCompliant
  decide
example : ¬ filingSubmissionCompliant 31 5 True True True True True := by
  unfold filingSubmissionCompliant
  decide
example : ¬ filingSubmissionCompliant 30 4 True True True True True := by
  unfold filingSubmissionCompliant
  decide
```

</details>

> 第十四条　备案审查工作机构应当自收到备案文件之日起十日内进行形式审查，对符合法定范围、备案文件齐全、符合格式标准和要求的，予以备案登记并通过备案审查信息平台发送电子回执；对不符合法定范围、备案文件不齐全或者不符合格式标准和要求的，以电子指令形式予以退回并说明理由。
> 因备案文件不齐全或者不符合格式标准和要求被退回的，制定机关应当自收到电子指令之日起十日内重新报送备案。

[第 14 条 · 备案文件形式审查与退回后的重新报送 · 查看 Lean 形式化](宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案文件形式审查与退回后的重新报送。法定范围、齐全性与格式要求均通过时予以登记。因文件不齐全或格式不合要求退回时，自收到电子指令起十日内重新报送。 -/
def registrableAfterFormalReview (inScope complete validFormat : Prop) : Prop :=
  inScope ∧ complete ∧ validFormat

def formalReviewResubmissionRequired
    (returnedForIncompleteDocuments returnedForInvalidFormat : Prop) : Prop :=
  returnedForIncompleteDocuments ∨ returnedForInvalidFormat

def resubmissionMeetsDeadline (daysAfterElectronicInstruction : Nat) : Prop :=
  daysAfterElectronicInstruction ≤ 10

theorem scopeOnlyReturnDoesNotTriggerResubmission :
    ¬ formalReviewResubmissionRequired False False := by
  unfold formalReviewResubmissionRequired
  decide

example : registrableAfterFormalReview True True True := by
  unfold registrableAfterFormalReview
  decide
example : ¬ registrableAfterFormalReview True True False := by
  unfold registrableAfterFormalReview
  decide
example : formalReviewResubmissionRequired False True := by
  unfold formalReviewResubmissionRequired
  decide
example : resubmissionMeetsDeadline 10 := by
  unfold resubmissionMeetsDeadline
  decide
example : ¬ resubmissionMeetsDeadline 11 := by
  unfold resubmissionMeetsDeadline
  decide
```

</details>

### [宁夏回族自治区固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第九条　任何单位和个人都有权对造成固体废物污染环境的单位和个人进行投诉、举报。
> 接到投诉、举报的部门应当及时处理并对举报人的相关信息予以保密；举报内容查证属实的，应当按照规定给予奖励。

[第 9 条 · 接报部门的处理、保密与奖励职责 · 查看 Lean 形式化](宁夏回族自治区固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接报部门的处理、保密与奖励职责。接报后应及时处理并保护举报人信息。举报查证属实的还应按规定奖励。 -/
def meetsReportDuties
    (verified timely confidential rewardedAsRequired : Bool) : Bool :=
  timely && confidential && (!verified || rewardedAsRequired)

theorem verifiedReportRequiresReward (timely confidential : Bool) :
    meetsReportDuties true timely confidential false = false := by
  simp [meetsReportDuties]

example : meetsReportDuties false true true false = true := by decide
example : meetsReportDuties true true true true = true := by decide
example : meetsReportDuties true true false true = false := by decide
```

</details>

> 第三十八条　县级以上人民政府应当按照产生者付费原则，建立生活垃圾处理收费制度。
> 县级以上人民政府制定生活垃圾处理收费标准，应当根据本地实际，结合生活垃圾分类情况，体现分类计价、计量收费等差别化管理，充分征求公众意见，并向社会公布。
> 鼓励创新生活垃圾处理收费模式，探索生活垃圾计量收费。

[第 38 条 · 生活垃圾处理收费标准制定要求 · 查看 Lean 形式化](宁夏回族自治区固体废物污染环境防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾处理收费标准制定要求。县级以上人民政府制定收费标准应依本地实际、结合分类、体现差别化管理、充分征求公众意见并公开。 -/
def meetsFeeStandardRequirements
    (reflectsLocalConditions considersSorting differentiatesFees consulted published : Bool) : Bool :=
  reflectsLocalConditions && considersSorting && differentiatesFees && consulted && published

theorem publicationWithoutConsultationFails (localConditions sorting differentiation : Bool) :
    meetsFeeStandardRequirements localConditions sorting differentiation false true = false := by
  simp [meetsFeeStandardRequirements]

example : meetsFeeStandardRequirements true true true true true = true := by decide
example : meetsFeeStandardRequirements true true true true false = false := by decide
```

</details>

### [宁夏回族自治区国土空间规划条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第十六条　国土空间规划报送审批前，组织编制机关应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不得少于三十日。
> 国土空间规划组织编制机关应当在国土空间规划批准后三十日内将国土空间规划向社会公布。法律、行政法规规定不得公开的内容除外。

[第 16 条 · 国土空间规划审批前征求意见和批准后公布 · 查看 Lean 形式化](宁夏回族自治区国土空间规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国土空间规划审批前征求意见和批准后公布。报批前公告规划草案并征求专家和公众意见，公告至少三十日。批准后三十日内向社会公布可公开内容。 -/
def planningPublicationComplies
    (draftAnnounced expertOpinionsSolicited publicOpinionsSolicited : Bool)
    (draftNoticeDays : Nat) (publicationDayForDisclosableContent : Option Nat) : Bool :=
  draftAnnounced && expertOpinionsSolicited && publicOpinionsSolicited &&
    decide (30 ≤ draftNoticeDays) &&
    match publicationDayForDisclosableContent with
    | some day => decide (day ≤ 30)
    | none => false

theorem planningPublication_compliesAtThirtyDays :
    planningPublicationComplies true true true 30 (some 30) = true := by decide

example : planningPublicationComplies true true true 31 (some 29) = true := by decide
example : planningPublicationComplies true true true 29 (some 30) = false := by decide
example : planningPublicationComplies true true true 30 (some 31) = false := by decide
```

</details>

> 第五十三条　建设工程竣工验收前，建设单位或者个人应当向设区的市、县（市、区）人民政府自然资源主管部门申请规划核实。设区的市、县（市、区）人民政府自然资源主管部门应当自受理申请之日起十日内对建设工程是否符合规划许可内容进行核实。
> 未经核实或者经核实不符合规划许可内容的，建设单位或者个人不得组织竣工验收。

[第 53 条 · 工程竣工验收前的规划核实 · 查看 Lean 形式化](宁夏回族自治区国土空间规划条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程竣工验收前的规划核实。主管部门应在受理后十日内核实是否符合规划许可。未经核实或者核实不符合许可内容的，建设单位或者个人不得组织竣工验收。 -/
def planningVerificationTimely (daysSinceAcceptance : Nat) : Bool :=
  decide (daysSinceAcceptance ≤ 10)

def completionAcceptanceProhibited (verificationResult : Option Bool) : Bool :=
  verificationResult != some true

theorem completionAcceptanceProhibited_withoutConformingVerification
    (result : Option Bool) (h : result ≠ some true) :
    completionAcceptanceProhibited result = true := by
  cases result with
  | none => decide
  | some conforms =>
    cases conforms with
    | false => decide
    | true => exact False.elim (h rfl)

example : completionAcceptanceProhibited none = true := by decide
example : completionAcceptanceProhibited (some true) = false := by decide
example : planningVerificationTimely 10 = true := by decide
example : planningVerificationTimely 11 = false := by decide
```

</details>

### [宁夏回族自治区土地管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd)

索引公布日 2022-11-04，施行日 2023-01-01。

> 第八条　经依法批准的国土空间规划应当严格执行，任何组织和个人不得擅自修改。因国家重大战略调整、重大项目建设或者行政区划调整等确需修改规划的，经原规划审批机关同意后，按照法定程序进行修改。

[第 8 条 · 经依法批准的国土空间规划的修改 · 查看 Lean 形式化](宁夏回族自治区土地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经依法批准的国土空间规划的修改。确需修改经依法批准的国土空间规划时，应先经原规划审批机关同意，再按法定程序修改。 -/
def article8AmendmentConditions (necessary priorOriginalConsent statutoryProcedure : Bool) : Bool :=
  necessary && priorOriginalConsent && statutoryProcedure

theorem amendment_requires_original_authority_consent (necessary statutoryProcedure : Bool) :
    article8AmendmentConditions necessary false statutoryProcedure = false := by
  simp [article8AmendmentConditions]

example : article8AmendmentConditions true true true = true := by decide
example : article8AmendmentConditions true true false = false := by decide
```

</details>

> 第三十七条　因公共利益需要依法对农民集体所有土地实施征收的，实施征收的人民政府应当发布拟征收土地预公告。
> 征收土地预公告应当包括征收范围、征收目的、开展土地现状调查以及相关工作安排等内容。征收土地预公告应当采用有利于社会公众知晓的方式，在拟征收土地所在的乡（镇）和村、村民小组范围内发布，预公告时间不少于十个工作日。
> 预公告发布后，任何单位和个人不得在拟征地范围内抢栽抢建。违反规定的，对抢栽抢建的部分不予补偿。

[第 37 条 · 集体土地征收预公告的期限、发布与内容 · 查看 Lean 形式化](宁夏回族自治区土地管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体土地征收预公告的期限、发布与内容。征收预公告应列明征收范围、目的、调查和相关安排，以便公众知晓的方式在相关乡镇、村、村民小组范围发布，且不少于十个工作日。 -/
def article37NoticeRequirements (workingDays : Nat)
    (hasRequiredContent publicAccessible township village villagersGroup : Bool) : Prop :=
  10 ≤ workingDays ∧ hasRequiredContent = true ∧ publicAccessible = true ∧
    township = true ∧ village = true ∧ villagersGroup = true

theorem notice_has_minimum_duration (days : Nat) (content access township village group : Bool)
    (h : article37NoticeRequirements days content access township village group) : 10 ≤ days :=
  h.1

example : article37NoticeRequirements 10 true true true true true := by
  unfold article37NoticeRequirements
  decide
example : ¬ article37NoticeRequirements 9 true true true true true := by
  unfold article37NoticeRequirements
  decide
```

</details>

### [宁夏回族自治区土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十二条　自治区人民政府对国家土壤污染风险管控标准中未作规定的项目，可以制定地方土壤污染风险管控标准；对国家土壤污染风险管控标准中已作规定的项目，可以制定严于国家土壤污染风险管控标准的地方土壤污染风险管控标准，并予以公布。

[第 12 条 · 自治区人民政府制定地方土壤污染风险管控标准的条件 · 查看 Lean 形式化](宁夏回族自治区土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区人民政府制定地方土壤污染风险管控标准的条件。国家标准未规定的项目可以制定地方标准，已有国家标准的项目须采用更严格的地方标准并予以公布。 -/
def localSoilStandardCompliant (nationallyRegulated stricterThanNational published : Bool) :
    Bool :=
  !nationallyRegulated || (stricterThanNational && published)

theorem existingNationalStandardRequiresStricterPublishedStandard
    {regulated stricter published : Bool} (national : regulated = true)
    (h : localSoilStandardCompliant regulated stricter published = true) :
    stricter = true ∧ published = true := by
  simpa [localSoilStandardCompliant, national, Bool.and_eq_true] using h

example : localSoilStandardCompliant true true true = true := by decide
example : localSoilStandardCompliant true true false = false := by decide
example : localSoilStandardCompliant true false true = false := by decide
example : localSoilStandardCompliant false false true = true := by decide
```

</details>

> 第十五条　各类涉及土地利用的规划和可能造成土壤污染的建设项目，应当依法进行环境影响评价。环境影响评价文件应当包括对土壤可能造成的不良影响以及应当采取的相应预防措施等内容。

[第 15 条 · 土地利用规划与可能造成土壤污染的建设项目的环境影响评价 · 查看 Lean 形式化](宁夏回族自治区土壤污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地利用规划与可能造成土壤污染的建设项目的环境影响评价。两类情形均须依法进行环境影响评价，文件应载明土壤可能受到的不良影响和相应预防措施等内容。 -/
def soilAssessmentCompliant (landUsePlan possiblyPollutingConstruction lawfulAssessment
    describesSoilImpacts describesPrevention : Bool) : Bool :=
  !(landUsePlan || possiblyPollutingConstruction) ||
    (lawfulAssessment && describesSoilImpacts && describesPrevention)

theorem triggeredAssessmentRequiresBothSoilDisclosures
    {plan construction assessed impacts prevention : Bool}
    (trigger : (plan || construction) = true)
    (h : soilAssessmentCompliant plan construction assessed impacts prevention = true) :
    assessed = true ∧ impacts = true ∧ prevention = true := by
  unfold soilAssessmentCompliant at h
  rw [trigger] at h
  simp only [Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

example : soilAssessmentCompliant true false true true true = true := by decide
example : soilAssessmentCompliant false true true true false = false := by decide
example : soilAssessmentCompliant false true false true true = false := by decide
```

</details>

### [宁夏回族自治区地名条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537)

索引公布日 2013-07-31，施行日 2013-10-01。

> 第八条　设区的市、县（市、区）地名主管部门应当会同有关部门编制本行政区域地名规划，报本级人民政府批准后组织实施。
> 经批准的地名规划，任何单位和个人不得擅自变更；确需变更的，应当报原批准机关批准。
> 编制城乡规划和专项规划涉及地名的，应当征求地名主管部门的意见。

[第 8 条 · 第八条第二、三款 · 查看 Lean 形式化](宁夏回族自治区地名条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第二、三款。确需变更已批准地名规划的，报原批准机关批准。城乡规划和专项规划涉及地名的，征求地名主管部门意见。 -/
def approvedPlanChangeAllowed (necessary originalApproval : Bool) : Bool :=
  necessary && originalApproval

def namingAuthorityConsultationRequired (urbanRuralPlan specialPlan involvesPlaceNames : Bool) : Bool :=
  (urbanRuralPlan || specialPlan) && involvesPlaceNames

theorem approved_plan_change_requires_original_approval (necessary originalApproval : Bool) :
    approvedPlanChangeAllowed necessary originalApproval = true →
      necessary = true ∧ originalApproval = true := by
  cases necessary <;> cases originalApproval <;> simp [approvedPlanChangeAllowed]

example : approvedPlanChangeAllowed true true = true := by decide
example : approvedPlanChangeAllowed true false = false := by decide
example : namingAuthorityConsultationRequired false true true = true := by decide
example : namingAuthorityConsultationRequired true false false = false := by decide
```

</details>

> 第十三条　下列地名在命名、更名前，应当予以公示，并组织论证或者听证：
> （一）有重大影响的地名；
> （二）列入历史地名保护名录的地名；
> （三）历史文化名城、名镇、名村；
> （四）风景名胜、文物保护单位；
> （五）公众争议较大的地名。

[第 13 条 · 第十三条 · 查看 Lean 形式化](宁夏回族自治区地名条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条。五类地名之一命名、更名前，先公示并组织论证或者听证。 -/
def priorPlaceNameProcedureRequired
    (majorImpact protectedHistorical historicSettlement scenicOrCulturalSite disputed : Bool) : Bool :=
  majorImpact || protectedHistorical || historicSettlement || scenicOrCulturalSite || disputed

def priorPlaceNameProcedureSatisfied (required publicized reviewed heard : Bool) : Bool :=
  !required || (publicized && (reviewed || heard))

theorem covered_name_requires_publicity_and_review (publicized reviewed heard : Bool) :
    priorPlaceNameProcedureSatisfied true publicized reviewed heard = true ↔
      publicized = true ∧ (reviewed = true ∨ heard = true) := by
  cases publicized <;> cases reviewed <;> cases heard <;> decide

example : priorPlaceNameProcedureRequired false true false false false = true := by decide
example : priorPlaceNameProcedureSatisfied true true false true = true := by decide
example : priorPlaceNameProcedureSatisfied true false true true = false := by decide
```

</details>

### [宁夏回族自治区地方储备粮管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a)

索引公布日 2023-08-02，施行日 2023-10-01。

> 第十一条　自治区人民政府根据国家规定，结合自治区经济社会发展和人口变化情况，确定和调整自治区储备粮规模和品种。自治区发展改革、粮食和储备行政管理部门应当会同财政部门提出自治区储备粮规模、品种和总体布局方案，每三至五年核定一次，报自治区人民政府批准后实施。

[第 11 条 · 自治区储备粮规模、品种和总体布局方案核定实施 · 查看 Lean 形式化](宁夏回族自治区地方储备粮管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区储备粮规模、品种和总体布局方案核定实施。以整年表示核定间隔，三至五年核定一次，须经自治区人民政府批准后实施。 -/
def regionalPlanReview (years : Nat) (governmentApproved : Prop) : Prop :=
  3 ≤ years ∧ years ≤ 5 ∧ governmentApproved

theorem six_year_interval_outside_review_cycle (governmentApproved : Prop) :
    ¬ regionalPlanReview 6 governmentApproved :=
  fun h => (by decide : ¬ (6 ≤ 5)) h.2.1

example : regionalPlanReview 3 True := by simp [regionalPlanReview]

example : ¬ regionalPlanReview 5 False := by simp [regionalPlanReview]
```

</details>

> 第二十八条　储备粮原粮轮换出库后，轮换架空期不得超过四个月；因特殊情况超过四个月的，应当报请县级以上人民政府粮食和储备行政管理部门批准，最多可以延长二个月，延长期内承储主体不享受保管费用补贴。

[第 28 条 · 原粮轮换出库后的架空期及保管费用补贴 · 查看 Lean 形式化](宁夏回族自治区地方储备粮管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原粮轮换出库后的架空期及保管费用补贴。以整月表示架空期，通常不超过四个月。特殊情况经有权粮食和储备行政管理部门批准可延长至六个月，延长期内不享受保管费用补贴。 -/
def rotationVacancyRequirements (months : Nat)
    (special approved extensionSubsidized : Prop) : Prop :=
  months ≤ 4 ∨
    (4 < months ∧ months ≤ 6 ∧ special ∧ approved ∧ ¬ extensionSubsidized)

theorem extended_vacancy_conditions (months : Nat) (special approved extensionSubsidized : Prop)
    (extended : 4 < months)
    (h : rotationVacancyRequirements months special approved extensionSubsidized) :
    months ≤ 6 ∧ special ∧ approved ∧ ¬ extensionSubsidized :=
  h.elim (fun within => False.elim (Nat.not_le_of_gt extended within)) And.right

example : rotationVacancyRequirements 6 True True False := by
  simp [rotationVacancyRequirements]

example : ¬ rotationVacancyRequirements 6 True True True := by
  simp [rotationVacancyRequirements]

example : ¬ rotationVacancyRequirements 7 True True False := by
  simp [rotationVacancyRequirements]
```

</details>

### [宁夏回族自治区城市房地产开发经营管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第六条　设立房地产开发企业，除应当符合有关法律、行政法规规定的企业设立条件外，还应当具备下列条件：
> （一）有一百万元以上的注册资本；
> （二）有四名以上持有资格证书的房地产专业、建筑工程专业的专职技术人员，二名以上持有资格证书的专职会计人员。

[第 6 条 · 房地产开发企业设立条件 · 查看 Lean 形式化](宁夏回族自治区城市房地产开发经营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房地产开发企业设立条件。除一般法定设立条件外，注册资本至少一百万元，符合资格的专职技术人员至少四名，符合资格的专职会计人员至少二名。 -/
def article6Establishment (generalConditions : Prop)
    (registeredCapitalYuan qualifiedTechnicalStaff qualifiedAccountants : Nat) : Prop :=
  generalConditions ∧ 1000000 ≤ registeredCapitalYuan ∧
    4 ≤ qualifiedTechnicalStaff ∧ 2 ≤ qualifiedAccountants

theorem article6_minimum_requirements (generalConditions : Prop)
    (hGeneral : generalConditions) : article6Establishment generalConditions 1000000 4 2 :=
  ⟨hGeneral, Nat.le_refl _, Nat.le_refl _, Nat.le_refl _⟩

example : article6Establishment True 1000000 4 2 := by
  unfold article6Establishment
  decide

example : ¬ article6Establishment True 1000000 4 1 := by
  unfold article6Establishment
  decide
```

</details>

> 第十条　房地产开发企业资质按照企业条件分为一级资质、二级资质，承担相应规模的房地产开发项目：
> （一）一级资质的房地产开发企业承担的开发项目规模不受限制；
> （二）二级资质的房地产开发企业承担的开发项目建筑面积不得超过二十五万平方米；
> 房地产开发项目分期开发的，其建筑面积按总规模计算。
> 房地产开发企业不得越级承担开发项目。
> 房地产开发企业的资质等级核定标准，按照国家和自治区有关规定执行。

[第 10 条 · 房地产开发企业资质等级与项目建设规模 · 查看 Lean 形式化](宁夏回族自治区城市房地产开发经营管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房地产开发企业资质等级与项目建设规模。一级资质无规模限制。二级资质的建筑面积上限为二十五万平方米，分期开发按各期合计计算。 -/
inductive Article10Grade where
  | first
  | second

def article10ProjectScale (grade : Article10Grade) (phaseAreasSquareMeters : List Nat) : Prop :=
  match grade with
  | .first => True
  | .second => phaseAreasSquareMeters.sum ≤ 250000

theorem article10_grade_two_over_limit (phaseAreasSquareMeters : List Nat)
    (hOver : 250000 < phaseAreasSquareMeters.sum) :
    ¬ article10ProjectScale .second phaseAreasSquareMeters :=
  Nat.not_le_of_lt hOver

example : article10ProjectScale .second [150000, 100000] := by
  unfold article10ProjectScale
  decide

example : ¬ article10ProjectScale .second [150000, 100001] := by
  unfold article10ProjectScale
  decide

example : article10ProjectScale .first [150000, 100001] := by
  unfold article10ProjectScale
  decide
```

</details>

### [宁夏回族自治区城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第六条　城市人民政府应当把城市绿化建设纳入国民经济和社会发展计划，组织自然资源主管部门和城市绿化行政主管部门共同编制城市绿化规划，并将城市绿化规划纳入国土空间规划，制定出分期实施计划，由城市绿化行政主管部门组织实施。

[第 6 条 · 城市绿化规划的编制、纳入及实施 · 查看 Lean 形式化](宁夏回族自治区城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿化规划的编制、纳入及实施。城市绿化建设应纳入国民经济和社会发展计划。城市政府组织自然资源和城市绿化主管部门共同编制规划，将其纳入国土空间规划，制定分期实施计划，并由城市绿化主管部门组织实施。 -/
def greenPlanningDutiesMet
    (inDevelopmentPlan jointlyPrepared inSpatialPlan phasedPlan implementedByGreenAuthority : Bool) : Bool :=
  inDevelopmentPlan && jointlyPrepared && inSpatialPlan && phasedPlan && implementedByGreenAuthority

theorem greenPlanningRequiresSpatialInclusion (d j p i : Bool) :
    greenPlanningDutiesMet d j false p i = false := by
  cases d <;> cases j <;> rfl

example : greenPlanningDutiesMet true true true true true = true := rfl
example : greenPlanningDutiesMet true true false true true = false := rfl
```

</details>

> 第十二条　城市新建、扩建、改建工程项目和开发住宅小区，需要绿化的，其基本建设投资中应当包括配套的绿化建设投资。
> 机关、团体、企事业单位，应当根据本单位的绿化需要和有关规定，安排绿化经费。

[第 12 条 · 城市工程项目和住宅小区开发的配套绿化投资 · 查看 Lean 形式化](宁夏回族自治区城市绿化管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市工程项目和住宅小区开发的配套绿化投资。城市新建、扩建、改建工程项目和住宅小区开发需要绿化的，应将配套绿化投资纳入基本建设投资。 -/
inductive ProjectKind where
  | newConstruction | expansion | reconstruction | housingDevelopment | other

def greenInvestmentRequirementMet (kind : ProjectKind)
    (needsGreening includedInCapitalInvestment : Bool) : Bool :=
  match kind with
  | .other => true
  | _ => !needsGreening || includedInCapitalInvestment

theorem coveredProjectNeedsGreenInvestment (kind : ProjectKind) (covered : kind ≠ .other) :
    greenInvestmentRequirementMet kind true false = false := by
  cases kind <;> first | rfl | exact (covered rfl).elim

example : greenInvestmentRequirementMet .housingDevelopment true true = true := rfl
example : greenInvestmentRequirementMet .expansion true false = false := rfl
example : greenInvestmentRequirementMet .reconstruction false false = true := rfl
```

</details>

### [宁夏回族自治区城镇地下管线管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce)

索引公布日 2017-07-26，施行日 2017-09-01。

> 第七条　设区的市和县（市）人民政府城乡规划主管部门、地下管线综合管理部门应当会同有关行业主管部门，根据空间规划、城市或者镇规划，编制地下管线综合规划和综合管廊建设专项规划，报本级人民政府批准后实施。
> 经批准的地下管线综合规划和综合管廊建设专项规划，任何单位和个人不得擅自改变；确需改变的，应当报请本级人民政府批准。

[第 7 条 · 已批准的地下管线综合规划和综合管廊建设专项规划的变更 · 查看 Lean 形式化](宁夏回族自治区城镇地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准的地下管线综合规划和综合管廊建设专项规划的变更。确需变更已批准规划的，应报请本级人民政府批准。 -/
def approvedPlanChange (changeNecessary approvedBySameLevel : Bool) : Bool :=
  changeNecessary && approvedBySameLevel

theorem changeWithoutApprovalFails (necessary : Bool) :
    approvedPlanChange necessary false = false := by
  cases necessary <;> rfl

example : approvedPlanChange true true = true := rfl
example : approvedPlanChange true false = false := rfl
```

</details>

> 第二十五条　进入综合管廊的地下管线权属单位应当向综合管廊运营单位缴纳入廊费和日常维护费。
> 收费标准由综合管廊所在地设区的市、县（市）人民政府组织价格、住房城乡建设等主管部门进行协调，通过开展成本调查、专家论证、委托第三方机构评估等形式，为供需双方协商确定收费标准提供参考。

[第 25 条 · 入廊地下管线权属单位的缴费 · 查看 Lean 形式化](宁夏回族自治区城镇地下管线管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入廊地下管线权属单位的缴费。管线入廊后，权属单位应向运营单位缴纳入廊费和日常维护费。 -/
def corridorFeeCompliance (entered entranceFeePaid maintenanceFeePaid : Bool) : Bool :=
  !entered || (entranceFeePaid && maintenanceFeePaid)

theorem entranceFeeAloneInsufficient (entranceFeePaid : Bool) :
    corridorFeeCompliance true entranceFeePaid false = false := by
  cases entranceFeePaid <;> rfl

example : corridorFeeCompliance true true true = true := rfl
example : corridorFeeCompliance true true false = false := rfl
example : corridorFeeCompliance false false false = true := rfl
```

</details>

### [宁夏回族自治区基本农田保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e)

索引公布日 2000-11-17，施行日 2001-01-01。

> 第十八条　基本农田保护区划定后，县级以上人民政府应当与下一级人民政府签订基本农田保护责任书；乡（镇）人民政府应当与农村集体经济组织或者村民委员会签订基本农田保护责任书。
> 基本农田保护责任书应当包括下列内容：
> （一）基本农田的范围、面积；
> （二）基本农田的地力等级；
> （三）保护措施；
> （四）当事人的权利与义务；
> （五）奖励与处罚。
> 基本农田保护责任书的式样由自治区人民政府统一规定。

[第 18 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区基本农田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。基本农田保护责任书应包括范围和面积、地力等级、保护措施、当事人权利义务及奖励处罚。 -/
def responsibilityBookComplete (scope area grade measures rights duties rewards penalties : Bool) :
    Bool :=
  scope && (area && (grade && (measures && (rights && (duties && (rewards && penalties))))))

theorem responsibilityBookRequiresPenalty (scope area grade measures rights duties rewards : Bool) :
    responsibilityBookComplete scope area grade measures rights duties rewards false = false := by
  simp [responsibilityBookComplete]

example : responsibilityBookComplete true true true true true true true true = true := by decide
example : responsibilityBookComplete true false true true true true true true = false := by decide
```

</details>

> 第三十八条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。逾期不申请复议，不提起诉讼，又不履行行政处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。
> 

[第 38 条 · 第二句 · 查看 Lean 形式化](宁夏回族自治区基本农田保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。当事人逾期不申请复议、不提起诉讼且不履行行政处罚决定时，由作出处罚决定的机关申请人民法院强制执行。 -/
def enforcementApplicationRequired (deadlineElapsed reviewRequested lawsuitFiled complied : Bool) :
    Bool :=
  deadlineElapsed && (!reviewRequested && (!lawsuitFiled && !complied))

theorem lawsuitPreventsEnforcementTrigger (elapsed review complied : Bool) :
    enforcementApplicationRequired elapsed review true complied = false := by
  simp [enforcementApplicationRequired]

example : enforcementApplicationRequired true false false false = true := by decide
example : enforcementApplicationRequired true true false false = false := by decide
```

</details>

### [宁夏回族自治区大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第四条　县级以上人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入。

[第 4 条 · 第四条规划和财政投入职责 · 查看 Lean 形式化](宁夏回族自治区大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条规划和财政投入职责。县级以上政府应将大气污染防治纳入国民经济和社会发展规划，并加大财政投入。 -/
def planningAndFundingMet (atLeastCounty inDevelopmentPlan increasedFunding : Bool) : Bool :=
  !atLeastCounty || (inDevelopmentPlan && increasedFunding)

theorem planningAndFundingRequired (inPlan increased : Bool) :
    planningAndFundingMet true inPlan increased = true ↔
      inPlan = true ∧ increased = true := by
  cases inPlan <;> cases increased <;> decide

example : planningAndFundingMet true true true = true := rfl
example : planningAndFundingMet true false true = false := rfl
```

</details>

> 第四十三条　县级以上人民政府每年在向本级人民代表大会或者人大常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当报告大气环境质量限期达标规划执行情况，并向社会公开，接受监督。

[第 43 条 · 第四十三条年度报告和公开职责 · 查看 Lean 形式化](宁夏回族自治区大气污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十三条年度报告和公开职责。县级以上人民政府每年向本级人大或其常委会报告生态环境事项时，应报告限期达标规划执行情况并向社会公开。 -/
def attainmentReportingMet (atLeastCounty annualReportToLocalLegislature
    reportedImplementation disclosedPublicly : Bool) : Bool :=
  !(atLeastCounty && annualReportToLocalLegislature) ||
    (reportedImplementation && disclosedPublicly)

theorem reportWithoutPublicationInsufficient :
    attainmentReportingMet true true true false = false := rfl

example : attainmentReportingMet true true true true = true := rfl
example : attainmentReportingMet true true false true = false := rfl
```

</details>

### [宁夏回族自治区奶产业发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5)

索引公布日 2024-09-26，施行日 2024-11-01。

> 第五条　县级以上人民政府应当加强对奶产业发展工作的领导，完善奶产业发展扶持、保障政策措施，将奶产业发展经费纳入本级财政预算。

[第 5 条 · 县级以上人民政府奶产业发展职责 · 查看 Lean 形式化](宁夏回族自治区奶产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府奶产业发展职责。县级以上人民政府应加强领导、完善扶持与保障政策措施，并将发展经费纳入本级财政预算。 -/
def countyOrAboveDevelopmentCompliant
    (strengthensLeadership improvesSupportAndSafeguards includesInOwnBudget : Bool) : Bool :=
  strengthensLeadership && improvesSupportAndSafeguards && includesInOwnBudget

theorem budgetInclusionRemainsRequired :
    countyOrAboveDevelopmentCompliant true true false = false := rfl

example : countyOrAboveDevelopmentCompliant true true true = true := rfl
example : countyOrAboveDevelopmentCompliant true false true = false := rfl
```

</details>

> 第七条　自治区人民政府农业农村主管部门会同有关部门制定自治区奶产业发展规划，报自治区人民政府批准后实施。
> 设区的市、县（市、区）人民政府应当根据自治区奶产业发展规划，结合本行政区域资源条件和市场需求，优化调整生产布局，合理确定奶牛养殖规模。

[第 7 条 · 第一款自治区奶产业发展规划的制定与实施 · 查看 Lean 形式化](宁夏回族自治区奶产业发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款自治区奶产业发展规划的制定与实施。自治区农业农村主管部门会同有关部门制定规划，经自治区人民政府批准后实施。 -/
def regionalPlanImplementationCompliant
    (draftedWithRelevantDepartments approvedBeforeImplementation : Bool) : Bool :=
  draftedWithRelevantDepartments && approvedBeforeImplementation

theorem jointDraftNeedsPriorApproval :
    regionalPlanImplementationCompliant true false = false := rfl

example : regionalPlanImplementationCompliant true true = true := rfl
example : regionalPlanImplementationCompliant false true = false := rfl
```

</details>

### [宁夏回族自治区妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50)

索引公布日 2019-09-27，施行日 2019-11-01。

> 第二十二条　学校在招生、录取时，除国家明确规定的特殊专业外，不得以性别为由拒绝录取女性学生、限制录取比例，或者对女性学生提高录取标准。

[第 22 条 · 学校招生和录取中的性别限制 · 查看 Lean 形式化](宁夏回族自治区妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校招生和录取中的性别限制。国家明确规定的特殊专业属于本条限制的例外。其他专业不得因性别拒录女性、限制录取比例或提高录取标准。 -/
def violatesAdmissionsRule (nationallyDesignatedSpecialProgram genderBased refusal
    limitsShare raisesStandard : Bool) : Bool :=
  !nationallyDesignatedSpecialProgram && genderBased && (refusal || limitsShare || raisesStandard)

theorem ordinaryProgramDiscrimination (refusal limitsShare raisesStandard : Bool) :
    violatesAdmissionsRule false true refusal limitsShare raisesStandard =
      (refusal || limitsShare || raisesStandard) := rfl

example : violatesAdmissionsRule false true false true false = true := by decide
example : violatesAdmissionsRule true true false true false = false := by decide
example : violatesAdmissionsRule false false true false false = false := by decide
```

</details>

> 第三十八条　农村土地承包期内，妇女婚后在新居住地未取得承包地的，发包方不得收回其原承包地；妇女离婚或者丧偶，仍在原居住地生活或者离开原居住地但在新居住地未取得承包地的，发包方不得收回其原承包地。

[第 38 条 · 农村土地承包期内原承包地的保护 · 查看 Lean 形式化](宁夏回族自治区妇女权益保障条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村土地承包期内原承包地的保护。婚后在新居住地未取得承包地的，离婚或丧偶后仍在原居住地生活的，或者离开原居住地但在新居住地未取得承包地的，发包方不得收回原承包地。 -/
inductive LandholderStatus where
  | married | divorcedOrWidowed

def barsTakingBackOriginalLand (withinContractTerm : Bool) (status : LandholderStatus)
    (remainsAtOriginalResidence acquiredLandAtNewResidence : Bool) : Bool :=
  withinContractTerm &&
    (match status with
    | .married => !acquiredLandAtNewResidence
    | .divorcedOrWidowed => remainsAtOriginalResidence || !acquiredLandAtNewResidence)

theorem protectsFormerLandAtOriginalResidence (acquired : Bool) :
    barsTakingBackOriginalLand true .divorcedOrWidowed true acquired = true := rfl

example : barsTakingBackOriginalLand true .married false false = true := by decide
example : barsTakingBackOriginalLand true .divorcedOrWidowed false true = false := by decide
example : barsTakingBackOriginalLand false .divorcedOrWidowed true false = false := by decide
```

</details>

### [宁夏回族自治区安全生产条例](https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3)

索引公布日 2022-07-29，施行日 2022-10-01。

> 第十七条　生产经营单位的全员安全生产责任制，应当明确从主要负责人到一线从业人员的安全生产责任，以及各部门、各岗位的责任人员、责任范围、责任内容和考核标准。
> 生产经营单位应当至少每年对全员安全生产责任制落实情况进行一次考核，考核结果作为从业人员职务调整、收入分配等的重要依据，并在本单位公示。

[第 17 条 · 第二款的年度责任制考核 · 查看 Lean 形式化](宁夏回族自治区安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的年度责任制考核。每年至少考核一次，结果须作为职务调整、收入分配等的重要依据并在本单位公示。 -/
def assessmentCompliant (yearlyCount : Nat) (usedAsBasis postedInternally : Bool) : Prop :=
  1 ≤ yearlyCount ∧ usedAsBasis = true ∧ postedInternally = true

theorem annual_assessment_conditions (yearlyCount : Nat) (usedAsBasis postedInternally : Bool)
    (countPositive : 0 < yearlyCount) (basis : usedAsBasis = true)
    (disclosed : postedInternally = true) :
    assessmentCompliant yearlyCount usedAsBasis postedInternally :=
  ⟨countPositive, basis, disclosed⟩

example : assessmentCompliant 1 true true := by unfold assessmentCompliant; decide
example : ¬ assessmentCompliant 0 true true := by unfold assessmentCompliant; decide
example : ¬ assessmentCompliant 2 true false := by unfold assessmentCompliant; decide
```

</details>

> 第十八条　生产经营单位的主要负责人应当定期主持召开安全生产例会，听取工作汇报，研究解决安全生产重大问题，每年向职工大会或者职工代表大会报告安全生产工作和个人履行安全生产管理职责的情况。

[第 18 条 · 年度职工报告 · 查看 Lean 形式化](宁夏回族自治区安全生产条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度职工报告。主要负责人每年向职工大会或职工代表大会报告安全生产工作和个人履职情况。 -/
def annualReportCompliant (workersMeeting delegatesMeeting reportsWork reportsOwnDuties : Bool) : Bool :=
  (workersMeeting || delegatesMeeting) && (reportsWork && reportsOwnDuties)

theorem annual_report_conditions (workersMeeting delegatesMeeting reportsWork reportsOwnDuties : Bool) :
    annualReportCompliant workersMeeting delegatesMeeting reportsWork reportsOwnDuties = true ↔
      (workersMeeting = true ∨ delegatesMeeting = true) ∧
        reportsWork = true ∧ reportsOwnDuties = true := by
  simp [annualReportCompliant, Bool.and_eq_true, Bool.or_eq_true]

example : annualReportCompliant false true true true = true := by decide
example : annualReportCompliant true false true false = false := by decide
example : annualReportCompliant false false true true = false := by decide
```

</details>

### [宁夏回族自治区宗教事务条例](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb)

索引公布日 2023-08-02，施行日 2023-10-01。

> 第十七条　宗教活动场所的筹备设立事项，应当在批准的筹备设立期限内完成。筹备设立期限一般不超过五年。
> 未在批准期限内完成宗教活动场所筹备设立事项的，经筹备设立批准机关同意后可以延长，延长期限不超过二年。在延长期限内仍未完成的，由筹备设立批准机关注销行政许可。提出筹备设立申请的宗教团体应当做好相关善后事宜。

[第 17 条 · 宗教活动场所筹备设立期限延长 · 查看 Lean 形式化](宁夏回族自治区宗教事务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宗教活动场所筹备设立期限延长。原批准期限内未完成的，经原批准机关同意可延长，延长期限不超过二年。 -/
def preparationExtension (unfinished approved : Bool) (years : Nat) : Prop :=
  unfinished = true ∧ approved = true ∧ years ≤ 2

theorem extension_at_most_two_years (unfinished approved : Bool) (years : Nat)
    (h : preparationExtension unfinished approved years) : years ≤ 2 :=
  h.2.2

example : preparationExtension true true 2 := by
  unfold preparationExtension
  decide
example : ¬ preparationExtension true false 1 := by
  unfold preparationExtension
  decide
example : ¬ preparationExtension true true 3 := by
  unfold preparationExtension
  decide
```

</details>

> 第十九条　宗教活动场所因合并、自行解散等终止的，或者变更名称、地址、负责人等登记内容的，应当到原登记机关办理相应的注销或者变更登记手续。宗教活动场所办理注销变更登记手续后应当向所在地宗教团体告知注销变更情况。
> 宗教活动场所未按照规定办理注销登记手续，在原登记管理机关告知后十五个工作日内仍未依法办理的，原登记管理机关应当协调所在地宗教团体依法予以注销登记。

[第 19 条 · 未办注销登记时原登记管理机关的协调义务 · 查看 Lean 形式化](宁夏回族自治区宗教事务条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未办注销登记时原登记管理机关的协调义务。应办注销而未办，经原登记管理机关告知且十五个工作日内仍未依法办理时，应协调所在地宗教团体依法注销。 -/
def cancellationCoordination (overdueAtNotice notified stillUnfiled : Bool)
    (workdaysSinceNotice : Nat) : Prop :=
  overdueAtNotice = true ∧ notified = true ∧ stillUnfiled = true ∧
    15 ≤ workdaysSinceNotice

theorem coordination_requires_notice (overdueAtNotice stillUnfiled : Bool) (days : Nat) :
    ¬ cancellationCoordination overdueAtNotice false stillUnfiled days := by
  intro h
  cases h.2.1

example : cancellationCoordination true true true 15 := by
  unfold cancellationCoordination
  decide
example : ¬ cancellationCoordination true true true 14 := by
  unfold cancellationCoordination
  decide
example : ¬ cancellationCoordination true true false 16 := by
  unfold cancellationCoordination
  decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8)

国家库快照版本 2c90e5ba6200715a01638ffca04151d8。

> 第四条　县级以上人民政府负担的人民防空经费应当列入同级财政预算，其增长比例应当与人民防空需求和国民经济发展水平相适应。
> 负有人民防空建设任务的国家机关、社会团体、企业事业单位以及其他组织应当按照国家和自治区的规定负担人民防空费用。

[第 4 条 · 同级财政预算 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级财政预算。县级以上政府负担的经费应列入同级财政预算。 -/
def sameLevelBudgetRequired (countyOrAbove governmentBearsCost : Bool) : Bool :=
  countyOrAbove && governmentBearsCost

theorem budgetDutyRequiresBoth (countyOrAbove governmentBearsCost : Bool) :
    sameLevelBudgetRequired countyOrAbove governmentBearsCost = true ↔
      countyOrAbove = true ∧ governmentBearsCost = true := by
  simp [sameLevelBudgetRequired]

example : sameLevelBudgetRequired true true = true := by decide
example : sameLevelBudgetRequired false true = false := by decide
```

</details>

> 第四十二条　当事人对人民防空主管部门作出的行政处罚决定不服的，可以依法申请复议或者提起行政诉讼；逾期不申请复议，也不提起行政诉讼，又不履行的，由作出处罚决定的机关申请人民法院强制执行。
> 

[第 42 条 · 行政处罚的申请强制执行条件 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国人民防空法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚的申请强制执行条件。期限届满且未申请行政复议、未提起行政诉讼且未履行时，原行政机关申请人民法院强制执行。 -/
def requiresEnforcementApplication
    (expired soughtReview filedSuit complied : Bool) : Bool :=
  expired && !soughtReview && !filedSuit && !complied

theorem lawsuitPrecludesApplication (expired soughtReview complied : Bool) :
    requiresEnforcementApplication expired soughtReview true complied = false := by
  simp [requiresEnforcementApplication]

example : requiresEnforcementApplication true false false false = true := by decide
example : requiresEnforcementApplication true true false false = false := by decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第二十九条　对公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日前向当地人民法院起诉，人民法院应在选举日以前作出判决。人民法院的判决为最后决定。

[第 29 条 · 对公布的选民名单提出异议后的委员会和法院程序 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对公布的选民名单提出异议后的委员会和法院程序。分别检查公布后五日内申诉、委员会三日内决定、不服而在距选举至少五日时向当地法院起诉、法院于选举日前判决 -/
def voterListComplaintInTime (daysFromPublication : Nat) : Bool :=
  decide (daysFromPublication ≤ 5)

def committeeDecisionInTime (daysFromComplaint : Nat) : Bool :=
  decide (daysFromComplaint ≤ 3)

def localCourtChallengeAvailable (disagreesWithDecision : Bool) (daysBeforeElection : Nat) : Bool :=
  disagreesWithDecision && decide (5 ≤ daysBeforeElection)

def courtJudgmentInTime (judgmentDay electionDay : Nat) : Bool :=
  decide (judgmentDay < electionDay)

theorem courtChallengeRequiresDisagreement (days : Nat)
    (available : localCourtChallengeAvailable false days = true) : False := by
  simp [localCourtChallengeAvailable] at available

example : voterListComplaintInTime 5 && committeeDecisionInTime 3 &&
    localCourtChallengeAvailable true 5 && courtJudgmentInTime 19 20 = true := by decide
example : localCourtChallengeAvailable true 4 = false := by decide
example : courtJudgmentInTime 20 20 = false := by decide
```

</details>

> 第五十三条　对于县级人民代表大会代表，原选区选民五十人以上联名，对于乡级的人民代表大会代表，原选区选民三十人以上联名，可以向县级的人民代表大会常务委员会书面提出罢免要求，罢免要求应当写明罢免理由。
> 被提出罢免的代表有权在选民会议上提出申辩意见，也可以书面提出申辩意见。
> 县级的人民代表大会常务委员会应当将罢免要求和被提出罢免的代表的书面申辩意见印发原选区选民。
> 表决罢免要求，由县级的人民代表大会常务委员会派有关负责人员主持。

[第 53 条 · 向县级人大常委会书面提出罢免要求 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向县级人大常委会书面提出罢免要求。原选区选民联名门槛随被提请罢免的代表层级而变，并须书面载明罢免理由 -/
inductive RecallTarget where
  | county
  | township

def recallRequestMayBeFiled (target : RecallTarget) (originalDistrictSignatures : Nat)
    (written givesReasons : Bool) : Bool :=
  let threshold := match target with
    | .county => 50
    | .township => 30
  decide (threshold ≤ originalDistrictSignatures) && written && givesReasons

theorem fiftySignaturesMeetCountyThreshold :
    recallRequestMayBeFiled .county 50 true true = true := by decide

example : recallRequestMayBeFiled .township 30 true true = true := by decide
example : recallRequestMayBeFiled .county 49 true true = false := by decide
example : recallRequestMayBeFiled .township 30 true false = false := by decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6)

索引公布日 2021-11-30，施行日 2021-11-30。

> 第二十三条　农业技术推广专项资金，实行项目管理，专款专用，任何单位和个人不得截留、挪用。

[第 23 条 · 农业技术推广专项资金管理 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业技术推广专项资金管理。专项资金实行项目管理和专款专用，不得截留或挪用。 -/
def earmarkedFundsComply (byProject earmarked withheld diverted : Bool) : Bool :=
  byProject && earmarked && !withheld && !diverted

theorem withholding_or_diversion_fails (earmarked withheld diverted : Bool)
    (h : withheld = true ∨ diverted = true) :
    earmarkedFundsComply true earmarked withheld diverted = false := by
  rcases h with h | h <;> simp [earmarkedFundsComply, h]

example : earmarkedFundsComply true true false false = true := by decide
example : earmarkedFundsComply true true false true = false := by decide
```

</details>

> 第二十八条　自治区、设区的市、县（市、区）农业技术推广机构的人员编制，由同级机构编制管理部门按国家和自治区有关规定测算确定。
> 乡（镇）农业技术推广机构的人员编制，由县（市、区）机构编制管理部门按国家和自治区有关规定测算后确定，其缺额可以通过招聘等方式补充。

[第 28 条 · 农业技术推广机构人员编制的测算确定 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国农业技术推广法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业技术推广机构人员编制的测算确定。自治区、设区的市、县级机构由同级机构编制管理部门测算确定，乡镇机构由县级机构编制管理部门测算确定，均适用国家和自治区有关规定。 -/
inductive StaffingTier where
  | region | city | county | township
  deriving DecidableEq

def staffingAuthority : StaffingTier → StaffingTier
  | .township => .county
  | tier => tier

def staffingDeterminationComplies (institution determiningBody : StaffingTier)
    (calculatedUnderRules : Bool) : Bool :=
  decide (determiningBody = staffingAuthority institution) && calculatedUnderRules

theorem township_cannot_set_own_staffing (calculatedUnderRules : Bool) :
    staffingDeterminationComplies .township .township calculatedUnderRules = false := by
  simp [staffingDeterminationComplies, staffingAuthority]

example : staffingDeterminationComplies .township .county true = true := by decide
example : staffingDeterminationComplies .county .city true = false := by decide
example : staffingDeterminationComplies .city .city false = false := by decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f)

索引公布日 2025-09-29，施行日 2025-09-29。

> 第四条　县级以上人民政府统一领导、协调本行政区域内的农产品质量安全工作，将农产品质量安全工作纳入本级国民经济和社会发展规划，农产品质量安全监督管理经费纳入本级财政预算，并建立健全农产品质量安全监督管理体系和服务体系。

[第 4 条 · 县级以上人民政府的规划、预算及体系建设 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的规划、预算及体系建设。将工作纳入本级发展规划、将监督管理经费纳入本级财政预算，并建立健全监督管理体系和服务体系。 -/
def planningBudgetSystemsMet (inPlan inBudget oversightSystem serviceSystem : Bool) : Bool :=
  inPlan && inBudget && oversightSystem && serviceSystem

theorem budget_required_even_with_planning_and_systems (inBudget : Bool) :
    planningBudgetSystemsMet true inBudget true true = true ↔ inBudget = true := by
  cases inBudget <;> decide

example : planningBudgetSystemsMet true true true true = true := rfl

example : planningBudgetSystemsMet true false true true = false := rfl
```

</details>

> 第四十一条　县级以上人民政府农业农村主管部门应当建立农产品质量安全违法行为举报制度。对举报的事项，属于本部门职责的，应当及时受理，并进行核实、处理、答复；对不属于本部门职责的，应当及时移送有权处理的部门调查处理，并告知举报人。

[第 41 条 · 主管部门对农产品质量安全违法行为举报的处理 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门对农产品质量安全违法行为举报的处理。属本部门职责须及时受理并核实、处理、答复，否则须及时移送有权部门并告知举报人。 -/
def complaintHandled (withinJurisdiction promptAcceptance verified processed replied
    promptReferralToCompetentDepartment notified : Bool) : Prop :=
  if withinJurisdiction then
    promptAcceptance = true ∧ verified = true ∧ processed = true ∧ replied = true
  else
    promptReferralToCompetentDepartment = true ∧ notified = true

theorem outside_jurisdiction_requires_referral_and_notice
    (accepted verified processed replied referred notified : Bool)
    (h : complaintHandled false accepted verified processed replied referred notified) :
    referred = true ∧ notified = true := h

example : complaintHandled true true true true true false false :=
  ⟨rfl, rfl, rfl, rfl⟩

example : ¬ complaintHandled false false false false false true false := by
  intro h
  cases (outside_jurisdiction_requires_referral_and_notice
    false false false false true false h).2
```

</details>

### [宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59)

索引公布日 2025-09-29，施行日 2025-11-01。

> 第十九条　专项工作报告由人民政府、监察委员会、人民法院或者人民检察院的负责人向本级人民代表大会常务委员会报告；人民政府负责人因故不能到会报告的，也可以委托有关部门主要负责人报告。有关部门主要负责人作报告前，专项工作报告应当经人民政府负责人审定。

[第 19 条 · 专项工作报告的报告人 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项工作报告的报告人。法定机关负责人可以作报告；政府负责人因故不能到会时，可委托有关部门主要负责人作已由政府负责人审定的报告。 -/
inductive SpecialReportPresenter where
  | supervisedAuthorityHead
  | relevantDepartmentPrincipal
  | other

def specialReportPresenterAllowed (presenter : SpecialReportPresenter)
    (governmentHeadUnavailable delegated approvedReport : Bool) : Prop :=
  match presenter with
  | .supervisedAuthorityHead => True
  | .relevantDepartmentPrincipal =>
    governmentHeadUnavailable = true ∧ delegated = true ∧ approvedReport = true
  | .other => False

theorem delegatedPresenterNeedsApproval (unavailable delegated : Bool) :
    ¬ specialReportPresenterAllowed .relevantDepartmentPrincipal unavailable delegated false := by
  simp [specialReportPresenterAllowed]

example : specialReportPresenterAllowed .relevantDepartmentPrincipal true true true := by
  unfold specialReportPresenterAllowed
  decide

example : ¬ specialReportPresenterAllowed .relevantDepartmentPrincipal false true true := by
  unfold specialReportPresenterAllowed
  decide
```

</details>

> 第二十四条　县级以上人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准，并报告本年度上一阶段预算的执行情况。
> 常务委员会会议举行的三十日前，人民政府应当将本级决算草案提交本级人民代表大会有关专门委员会进行初步审查，或者送交本级人民代表大会常务委员会有关工作机构征求意见。

[第 24 条 · 县级以上政府提请审查批准本级决算草案 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府提请审查批准本级决算草案。每年六月至九月提请审查批准上一年度本级决算草案并报告本年度上一阶段预算执行情况；会议举行三十日前走初步审查或者征求意见程序。 -/
def accountsSubmissionCompliant (submissionMonth daysBeforeMeeting : Nat)
    (priorYearLocalDraft currentBudgetExecutionReported committeePreReview
      workingBodyConsultation : Bool) : Prop :=
  6 ≤ submissionMonth ∧ submissionMonth ≤ 9 ∧
    priorYearLocalDraft = true ∧ currentBudgetExecutionReported = true ∧
    30 ≤ daysBeforeMeeting ∧ (committeePreReview = true ∨ workingBodyConsultation = true)

theorem twentyNineDaysInsufficient (month : Nat) (draft report review consultation : Bool) :
    ¬ accountsSubmissionCompliant month 29 draft report review consultation := by
  simp [accountsSubmissionCompliant]

example : accountsSubmissionCompliant 6 30 true true false true := by
  unfold accountsSubmissionCompliant
  decide

example : ¬ accountsSubmissionCompliant 10 35 true true true false := by
  unfold accountsSubmissionCompliant
  decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国国防教育法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a)

索引公布日 2019-03-26，施行日 2019-03-26。

> 第四条　县级以上人民政府应当将国防教育纳入国民经济和社会发展计划，在财政预算中保障国防教育所需的经费，并根据财政收入的增长逐步增加。
> 鼓励社会组织和个人捐助国防教育事业。

[第 4 条 · 县级以上人民政府的计划与预算职责 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国国防教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的计划与预算职责。将国防教育纳入发展计划，在财政预算中保障经费，并随财政收入增长逐步增加经费。 -/
def educationFundingCompliant
    (inDevelopmentPlan budgetProvided revenueGrew fundingIncreased : Bool) : Bool :=
  inDevelopmentPlan && budgetProvided && (!revenueGrew || fundingIncreased)

theorem revenueGrowthRequiresFundingIncrease (inDevelopmentPlan budgetProvided : Bool) :
    educationFundingCompliant inDevelopmentPlan budgetProvided true false = false := by
  cases inDevelopmentPlan <;> cases budgetProvided <;> rfl

example : educationFundingCompliant true true true true = true := rfl
example : educationFundingCompliant true true true false = false := rfl
example : educationFundingCompliant true true false false = true := rfl
```

</details>

> 第十七条　设区的市、县（市、区）国防教育委员会应当将本地区年度开展国防教育工作的情况，报送自治区国防教育委员会。
> 县级以上国防教育委员会应当建立和完善国防教育工作档案。

[第 17 条 · 年度报送与工作档案 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国国防教育法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度报送与工作档案。设区的市、县（市、区）国防教育委员会须报送年度工作情况，县级以上委员会须建立和完善档案。 -/
inductive ReportingCommittee where
  | autonomousRegion
  | districtCity
  | county

def educationRecordsCompliant
    (committee : ReportingCommittee) (reportsToRegion maintainsArchives : Bool) : Bool :=
  match committee with
  | .autonomousRegion => maintainsArchives
  | .districtCity | .county => reportsToRegion && maintainsArchives

theorem archivesAloneInsufficientForLocalCommittees :
    educationRecordsCompliant .districtCity false true = false ∧
    educationRecordsCompliant .county false true = false := ⟨rfl, rfl⟩

example : educationRecordsCompliant .county true true = true := rfl
example : educationRecordsCompliant .districtCity true false = false := rfl
example : educationRecordsCompliant .autonomousRegion false true = true := rfl
```

</details>

### [宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第十三条　居民委员会实行差额选举，候选人一般应当多于应选名额一至二人。
> 居民选举委员会应当在选举日的七日前，以姓名笔画为序公布被提名的候选人名单。

[第 13 条 · 差额选举及候选人名单公布 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 差额选举及候选人名单公布。差额一般为一至二人，候选人名单须按姓名笔画排序并于选举日七日前公布。 -/
def ordinaryCandidateProcedure (seats candidates daysBefore : Nat) (strokeOrder : Bool) : Prop :=
  seats + 1 ≤ candidates ∧ candidates ≤ seats + 2 ∧ 7 ≤ daysBefore ∧ strokeOrder = true

theorem twoExtraCandidatesMeetOrdinaryProcedure (seats daysBefore : Nat)
    (timely : 7 ≤ daysBefore) :
    ordinaryCandidateProcedure seats (seats + 2) daysBefore true := by
  exact ⟨Nat.le_succ _, Nat.le_refl _, timely, rfl⟩

example : ordinaryCandidateProcedure 5 7 7 true := by
  unfold ordinaryCandidateProcedure
  decide
example : ¬ ordinaryCandidateProcedure 5 7 6 true := by
  unfold ordinaryCandidateProcedure
  decide
```

</details>

> 第十六条　居民会议由本社区十八周岁以上的居民组成。召开居民会议，应当有全体十八周岁以上的本社区居民或者户的代表的过半数参加。居民会议所作决定，应当经到会人员的过半数通过。
> 居民代表会议由居民委员会成员和居民代表组成，有三分之二以上的组成人员参加方可召开。居民代表会议所作决定，应当经到会组成人员的过半数通过。
> 召开居民会议、居民代表会议，根据需要可以邀请驻本社区的机关、团体、部队、企业事业组织等派代表列席。

[第 16 条 · 居民代表会议召开与决定通过 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民代表会议召开与决定通过。居民代表会议须有三分之二以上的组成人员参加，决定须经到会组成人员过半数通过。 -/
def representativeDecisionThresholds (members present inFavor : Nat) : Prop :=
  2 * members ≤ 3 * present ∧ present < 2 * inFavor

theorem exactTwoThirdsAttendanceSufficesWithMajority (members present inFavor : Nat)
    (quorum : 2 * members = 3 * present) (majority : present < 2 * inFavor) :
    representativeDecisionThresholds members present inFavor :=
  ⟨Nat.le_of_eq quorum, majority⟩

example : representativeDecisionThresholds 15 10 6 := by
  unfold representativeDecisionThresholds
  decide
example : ¬ representativeDecisionThresholds 15 10 5 := by
  unfold representativeDecisionThresholds
  decide
example : ¬ representativeDecisionThresholds 15 9 6 := by
  unfold representativeDecisionThresholds
  decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713)

索引公布日 2024-05-30，施行日 2024-05-30。

> 第七条　用人单位有会员二十五人以上的，应当建立基层工会委员会；不足二十五人的，可以单独建立基层工会委员会，也可以由两个以上单位的会员联合建立基层工会委员会，组织会员开展活动。
> 工会推动非公有制企业、社会组织采取单独组建、区域联合组建、行业共同组建等方式建立工会组织，扩大工会组织覆盖面。

[第 7 条 · 用人单位基层工会委员会 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位基层工会委员会。会员达到二十五人的用人单位应当建立基层工会委员会；不足二十五人的可单独建立，也可由两个以上单位联合建立。 -/
def basicCommitteeRequired (members : Nat) : Prop :=
  25 ≤ members

def smallUnitJointCommitteeAllowed (members units : Nat) : Prop :=
  members < 25 ∧ 2 ≤ units

theorem smallUnitJointCommitteeNeedsTwoUnits (members units : Nat)
    (h : smallUnitJointCommitteeAllowed members units) :
    ¬ basicCommitteeRequired members ∧ 2 ≤ units :=
  ⟨Nat.not_le_of_gt h.1, h.2⟩

example : basicCommitteeRequired 25 := by unfold basicCommitteeRequired; decide
example : ¬ basicCommitteeRequired 24 := by unfold basicCommitteeRequired; decide
example : smallUnitJointCommitteeAllowed 24 2 := by unfold smallUnitJointCommitteeAllowed; decide
example : ¬ smallUnitJointCommitteeAllowed 24 1 := by unfold smallUnitJointCommitteeAllowed; decide
```

</details>

> 第十三条　基层工会委员会每届任期三年或者五年。县级以上地方总工会委员会和产业工会委员会每届任期五年。
> 基层工会委员会定期召开会员大会或者会员代表大会，讨论决定工会工作的重大问题。经基层工会委员会或者三分之一以上的工会会员提议，可以临时召开会员大会或者会员代表大会。

[第 13 条 · 临时会员大会或者会员代表大会 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国工会法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时会员大会或者会员代表大会。基层工会委员会提议或者至少三分之一的工会会员提议时，可以临时召开会员大会或者会员代表大会。 -/
def temporaryMeetingAllowed (committeeProposed : Bool) (support total : Nat) : Prop :=
  committeeProposed = true ∨ total ≤ 3 * support

theorem temporaryMeetingWithoutCommitteeNeedsThird (support total : Nat)
    (h : temporaryMeetingAllowed false support total) : total ≤ 3 * support := by
  simpa [temporaryMeetingAllowed] using h

example : temporaryMeetingAllowed true 0 60 := by unfold temporaryMeetingAllowed; decide
example : temporaryMeetingAllowed false 20 60 := by unfold temporaryMeetingAllowed; decide
example : ¬ temporaryMeetingAllowed false 19 60 := by unfold temporaryMeetingAllowed; decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364)

索引公布日 2011-12-01。

> 第十条　符合申请购买经济适用住房条件的归侨、侨眷，因住房困难申请购买经济适用住房的，有关单位应当予以优先解决。

[第 10 条 · 经济适用住房优先安排 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济适用住房优先安排。归侨、侨眷具备购房资格且因住房困难提出申请，触发优先安排。 -/
def priorityHousing (returnedOrFamily eligible appliedDueToHousingDifficulty : Bool) : Prop :=
  returnedOrFamily = true ∧ eligible = true ∧ appliedDueToHousingDifficulty = true

theorem housingPriorityRequiresEligibility {returnedOrFamily eligible applied : Bool}
    (priority : priorityHousing returnedOrFamily eligible applied) : eligible = true :=
  priority.2.1

example : priorityHousing true true true := by unfold priorityHousing; decide
example : ¬ priorityHousing true false true := by unfold priorityHousing; decide
example : ¬ priorityHousing true true false := by unfold priorityHousing; decide
```

</details>

> 第十一条　依法征用、征收归侨、侨眷的城市私有房屋及其附属物的，应当依法合理补偿，妥善安置，同等条件下给予照顾。
> 因村庄和集镇统一规划建设征收归侨、侨眷的私有房屋及其附属物，应当按照不低于原建筑面积给予安排住房或者按照市场价给予合理补偿。

[第 11 条 · 村庄、集镇统一规划建设征收的安置或补偿 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄、集镇统一规划建设征收的安置或补偿。征收归侨、侨眷私房及其附属物时，可依面积下限安排住房，或依市场价给予合理补偿。 -/
def ruralTakingRemedy (originalArea : Nat) (replacementArea : Option Nat)
    (reasonableMarketCompensation : Bool) : Prop :=
  (∃ area, replacementArea = some area ∧ originalArea ≤ area) ∨
    reasonableMarketCompensation = true

theorem undersizedHousingRequiresCompensation {original area : Nat} {compensated : Bool}
    (smaller : area < original)
    (compliant : ruralTakingRemedy original (some area) compensated) : compensated = true := by
  rcases compliant with ⟨replacement, matching, sufficient⟩ | payment
  · have equal : area = replacement := Option.some.inj matching
    exact False.elim (Nat.not_lt_of_ge (equal.symm ▸ sufficient) smaller)
  · exact payment

example : ruralTakingRemedy 80 (some 80) false := Or.inl ⟨80, rfl, by decide⟩
example : ruralTakingRemedy 80 none true := Or.inr rfl
example : ¬ ruralTakingRemedy 80 (some 79) false := by
  intro compliant
  have impossible := undersizedHousingRequiresCompensation (by decide) compliant
  contradiction
```

</details>

### [宁夏回族自治区实施《中华人民共和国教师法》办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第六条　各级各类学校及其他教育机构，应当执行国家规定的教师资格制度。教师资格的认定，按照国务院《教师资格条例》和自治区的有关规定办理。
> 取得教师资格的人员首次任教，应当试用六个月至一年。试用期满后，根据考核结果由学校决定是否聘任。
> 不具备教师资格的人员不得从事教学工作。

[第 6 条 · 取得教师资格的人员首次任教试用期限 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国教师法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取得教师资格的人员首次任教试用期限。以整月表达试用期限，允许区间为六到十二个月，含两个端点。 -/
def validFirstTeachingProbation (months : Nat) : Prop :=
  6 ≤ months ∧ months ≤ 12

theorem firstTeachingProbationAboveMinimum {months : Nat}
    (valid : validFirstTeachingProbation months) : months - 6 ≤ 6 := by
  unfold validFirstTeachingProbation at valid
  omega

example : validFirstTeachingProbation 6 ∧ validFirstTeachingProbation 12 := by
  unfold validFirstTeachingProbation
  decide

example : ¬ validFirstTeachingProbation 5 ∧ ¬ validFirstTeachingProbation 13 := by
  unfold validFirstTeachingProbation
  decide
```

</details>

> 第十五条　在中小学从事教育教学工作满三十年以上的男性教师和满二十五年以上的女性教师，退休时享受其基本工资百分之百的退休金待遇，国家规定的其他津贴按照有关规定继续享受。

[第 15 条 · 中小学教师退休时享受其基本工资百分之百的退休金待遇 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国教师法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学教师退休时享受其基本工资百分之百的退休金待遇。以在中小学从事教育教学工作的整年为口径，男性至少三十年、女性至少二十五年，且处于退休时。 -/
def fullRetirementPension (retiring male : Bool) (schoolTeachingYears : Nat) : Prop :=
  retiring = true ∧ (if male then 30 else 25) ≤ schoolTeachingYears

theorem fullRetirementPensionRequiresService {retiring male : Bool} {years : Nat}
    (eligible : fullRetirementPension retiring male years) :
    retiring = true ∧ (male = true → 30 ≤ years) ∧ (male = false → 25 ≤ years) := by
  refine ⟨eligible.1, ?_, ?_⟩
  · intro isMale
    simpa [isMale] using eligible.2
  · intro isFemale
    simpa [isFemale] using eligible.2

example : fullRetirementPension true true 30 ∧ fullRetirementPension true false 25 := by
  unfold fullRetirementPension
  decide

example : ¬ fullRetirementPension true true 29 ∧ ¬ fullRetirementPension true false 24 := by
  unfold fullRetirementPension
  decide

example : ¬ fullRetirementPension false false 30 := by
  unfold fullRetirementPension
  decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国文物保护法》办法](https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第十五条　在文物保护单位建设控制地带内修建的建筑物或者构筑物，其形式、高度、体量、色调等必须与文物保护单位周围的环境风貌相协调。其设计方案应当征得同级文物行政主管部门的同意，并报同级城乡建设规划部门批准。

[第 15 条 · 文物保护单位建设控制地带内新修建筑物或构筑物 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国文物保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物保护单位建设控制地带内新修建筑物或构筑物。风貌须协调，设计方案须征得同级文物行政主管部门同意并获同级城乡建设规划部门批准。 -/
def meetsControlledZoneConstructionRequirements
    (harmonizes heritageConsent planningApproval : Bool) : Bool :=
  harmonizes && heritageConsent && planningApproval

theorem planningApprovalRequired (harmonizes heritageConsent : Bool) :
    meetsControlledZoneConstructionRequirements harmonizes heritageConsent false = false := by
  simp [meetsControlledZoneConstructionRequirements]

example : meetsControlledZoneConstructionRequirements true true true = true := by decide
example : meetsControlledZoneConstructionRequirements true false true = false := by decide
```

</details>

> 第十六条　被列为旅游景点的文物保护单位，由文物行政主管部门指导具体管理部门制定保护方案；保护方案由文物保护单位的管理者负责实施。
> 被列为旅游景点的文物保护单位，其管理者应当将门票收入中不低于20%的资金专户储存，专门用于文物保护单位本体的修缮和保养，并将年度提取的资金数额和使用情况通报文物行政主管部门和财政部门，接受文物行政主管部门和财政部门的监督检查。

[第 16 条 · 被列为旅游景点的文物保护单位门票收入专户提取比例 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国文物保护法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被列为旅游景点的文物保护单位门票收入专户提取比例。专户提取额至少为门票收入的百分之二十，用同一货币单位交叉相乘。 -/
def meetsTicketReserveMinimum (ticketReceipts reserved : Nat) : Prop :=
  ticketReceipts ≤ 5 * reserved

theorem ticketReserveAtThreshold (reserved : Nat) :
    meetsTicketReserveMinimum (5 * reserved) reserved := Nat.le_refl _

example : meetsTicketReserveMinimum 103 21 := by
  unfold meetsTicketReserveMinimum
  decide
example : ¬ meetsTicketReserveMinimum 103 20 := by
  unfold meetsTicketReserveMinimum
  decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7)

索引公布日 2025-11-21，施行日 2026-01-01。

> 第十二条　学校、幼儿园应当建立健全以主要负责人为第一责任人的未成年人保护工作制度，确定一名负责人分管未成年人保护工作，明确未成年人保护工作机构或者人员。
> 学校、幼儿园应当畅通家校沟通渠道，建立健全家庭教育指导制度，通过教师家访、学校开放日、家长接待日、召开家长会或者设立家长学校等形式，加强与未成年人的父母或者其他监护人的交流联系，及时反映和了解未成年人情况，共同做好未成年人教育和保护。

[第 12 条 · 第一款保护工作制度 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款保护工作制度。学校、幼儿园须建立主要负责人负首责的制度，确定一名分管负责人，明确机构或人员 -/
def protectionGovernanceCompliant (headResponsible : Bool) (leads : Nat)
    (officeAssigned staffAssigned : Bool) : Bool :=
  headResponsible && decide (leads = 1) && (officeAssigned || staffAssigned)

theorem designatedOfficeSuffices :
    protectionGovernanceCompliant true 1 true false = true := by decide

example : protectionGovernanceCompliant true 1 false true = true := by decide
example : protectionGovernanceCompliant true 2 true true = false := by decide
example : protectionGovernanceCompliant true 1 false false = false := by decide
```

</details>

> 第二十四条　任何组织或者个人不得违法披露未成年人的姓名、住所、照片、图像以及其他可能识别未成年人身份的信息。对于合法披露的信息可能产生负面影响的，应当采取技术处理，确保未成年人身份无法识别。
> 任何组织或者个人发布、转载、传播涉及未成年人的新闻报道等信息，应当客观、审慎、适度，不得虚构、夸大或者歪曲。

[第 24 条 · 第一款身份信息披露 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款身份信息披露。披露须合法，合法披露可能产生负面影响时须以技术处理确保身份无法识别 -/
def disclosureCompliant (lawful adverseImpact technicalTreatment unidentifiable : Bool) : Bool :=
  lawful && (!adverseImpact || (technicalTreatment && unidentifiable))

theorem lawfulAdverseDisclosureRequiresBoth (treated hidden : Bool) :
    disclosureCompliant true true treated hidden = (treated && hidden) := by rfl

example : disclosureCompliant true true true true = true := by decide
example : disclosureCompliant true true true false = false := by decide
example : disclosureCompliant false false true true = false := by decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第十三条　人数较多或者居住分散的村，可以设立村民代表会议，讨论决定村民会议授权的事项。村民代表会议由村民委员会成员和村民代表组成，村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。

[第 13 条 · 村民代表会议的组成人员比例 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民代表会议的组成人员比例。模型核对村民代表占组成人员至少五分之四且妇女村民代表占组成人员至少三分之一的两项要求。 -/
def RepresentativeCompositionRatios (members representatives womenRepresentatives : Nat) : Prop :=
  4 * members ≤ 5 * representatives ∧ members ≤ 3 * womenRepresentatives

theorem insufficient_women_prevents_composition_compliance
    {members representatives womenRepresentatives : Nat}
    (shortfall : 3 * womenRepresentatives < members) :
    ¬ RepresentativeCompositionRatios members representatives womenRepresentatives :=
  fun qualified => Nat.not_le_of_lt shortfall qualified.2

example : RepresentativeCompositionRatios 30 24 10 := by
  unfold RepresentativeCompositionRatios
  decide

example : ¬ RepresentativeCompositionRatios 30 24 9 := by
  unfold RepresentativeCompositionRatios
  decide
```

</details>

> 第十八条　召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
> 召开村民小组会议，村民小组组长应当提前通知村民拟讨论的具体事项，并做好村民小组会议记录。村民小组会议记录应当包括时间、地点、会议内容、决定事项等。

[第 18 条 · 村民小组会议的出席比例和决定表决比例 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民小组会议的出席比例和决定表决比例。出席需达到本小组成年村民人数或户数相应基数的三分之二，户数口径以出席的户代表为单位。决定须获得到会人员过半数同意。 -/
def GroupDecisionPasses (adults adultAttendees households householdRepresentatives attendees approvals : Nat) :
    Prop :=
  (2 * adults ≤ 3 * adultAttendees ∨ 2 * households ≤ 3 * householdRepresentatives) ∧
    attendees < 2 * approvals

theorem half_of_attendees_cannot_approve
    {adults adultAttendees households householdRepresentatives attendees approvals : Nat}
    (atMostHalf : 2 * approvals ≤ attendees) :
    ¬ GroupDecisionPasses adults adultAttendees households householdRepresentatives attendees approvals :=
  fun passed => Nat.not_lt_of_ge atMostHalf passed.2

example : GroupDecisionPasses 12 8 9 5 8 5 := by
  unfold GroupDecisionPasses
  decide

example : GroupDecisionPasses 12 7 9 6 8 5 := by
  unfold GroupDecisionPasses
  decide

example : ¬ GroupDecisionPasses 12 8 9 5 8 4 := by
  unfold GroupDecisionPasses
  decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国标准化法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47)

索引公布日 1997-02-20，施行日 1997-02-20。

> 第十一条　地方标准发布后，自治区人民政府标准化行政主管部门应当在三十日内，分别向国务院标准化行政主管部门和有关行政主管部门备案。地方标准在相应的国家标准、行业标准实施后，自行废止。法律、行政法规另有规定的除外。

[第 11 条 · 地方标准自行废止 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国标准化法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方标准自行废止。相应国家标准或行业标准实施后，地方标准自行废止，法律或行政法规另有规定的除外。 -/
def automaticallyRepealed (nationalImplemented industryImplemented statutoryException : Bool) : Bool :=
  (nationalImplemented || industryImplemented) && !statutoryException

theorem exceptionPreventsAutomaticRepeal (nationalImplemented industryImplemented : Bool) :
    automaticallyRepealed nationalImplemented industryImplemented true = false := by
  simp [automaticallyRepealed]

example : automaticallyRepealed false true false = true := by decide
example : automaticallyRepealed false false false = false := by decide
example : automaticallyRepealed true true true = false := by decide
```

</details>

> 第十二条　企业产品没有国家标准、行业标准和地方标准的，企业应当制定企业标准，作为组织生产、检验和经销活动的依据；已有国家标准、行业标准或地方标准的，鼓励企业制定严于国家标准、行业标准和地方标准的企业标准，在企业内部适用。

[第 12 条 · 企业产品标准制定 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国标准化法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业产品标准制定。企业产品同时没有国家标准、行业标准和地方标准时，企业应制定企业标准。 -/
def enterpriseStandardRequired (national industry localStandard : Bool) : Bool :=
  !(national || industry || localStandard)

theorem enterpriseStandardRequiredExactlyWhenNoExistingStandard (national industry localStandard : Bool) :
    enterpriseStandardRequired national industry localStandard = true ↔
      national = false ∧ industry = false ∧ localStandard = false := by
  cases national <;> cases industry <;> cases localStandard <;> decide

example : enterpriseStandardRequired false false false = true := by decide
example : enterpriseStandardRequired false false true = false := by decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国残疾人保障法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91)

索引公布日 2010-12-03。

> 第十九条　各级人民政府应当加强特殊教育师资力量培训和特殊教育信息化建设，推进特殊教育课程改革和创新，提高特殊教育的质量和水平。
> 师范院校应当有计划地举办特殊教育师资班或者开设特殊教育课程，培养、培训特殊教育师资。
> 特殊教育教师和经考试合格后从事残疾人手语翻译的残疾人工作者，享受特殊教育津贴。从事特殊教育满十五年并在特殊教育岗位退休的，其特殊教育津贴继续保留。

[第 19 条 · 退休后保留特殊教育津贴 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国残疾人保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退休后保留特殊教育津贴。从事特殊教育满十五年且在特殊教育岗位退休的，继续保留特殊教育津贴。 -/
def retainsSpecialEducationAllowance (years : Nat) (retiredInSpecialEducationPost : Bool) : Prop :=
  15 ≤ years ∧ retiredInSpecialEducationPost = true

theorem allowanceRetentionRequiresBothConditions (years : Nat) (post : Bool)
    (h : retainsSpecialEducationAllowance years post) : 15 ≤ years ∧ post = true := by
  exact h

example : retainsSpecialEducationAllowance 15 true := by
  unfold retainsSpecialEducationAllowance
  decide
example : ¬ retainsSpecialEducationAllowance 14 true := by
  unfold retainsSpecialEducationAllowance
  decide
example : ¬ retainsSpecialEducationAllowance 20 false := by
  unfold retainsSpecialEducationAllowance
  decide
```

</details>

> 第二十二条　用人单位应当按照不低于本单位在职职工总数百分之一点五的比例安排残疾人就业，安置残疾人未达到比例的应当缴纳残疾人就业保障金。具体实施办法由自治区人民政府制定。

[第 22 条 · 用人单位残疾人就业比例 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国残疾人保障法》办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位残疾人就业比例。安置残疾人就业低于在职职工总数百分之一点五的单位应缴纳残疾人就业保障金。 -/
def employmentFundDue (employees placed : Nat) : Prop :=
  200 * placed < 3 * employees

theorem employmentFundNotDueAtQuota (employees placed : Nat)
    (h : 200 * placed = 3 * employees) : ¬ employmentFundDue employees placed := by
  unfold employmentFundDue
  rw [h]
  exact Nat.lt_irrefl _

example : employmentFundDue 200 2 := by unfold employmentFundDue; decide
example : ¬ employmentFundDue 200 3 := by unfold employmentFundDue; decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国水土保持法》办法](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第七条　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等方面的规划，以及重大产业和工程布局等实施方案，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。

[第 7 条 · 实施过程中可能造成水土流失的有关规划和实施方案 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国水土保持法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施过程中可能造成水土流失的有关规划和实施方案。编制机关须在规划中提出水土流失预防和治理对策措施，并在报请审批前征求本级人民政府水行政主管部门意见。 -/
def erosionPlanningRequirements (measuresInPlan priorConsultation : Bool) : Bool :=
  measuresInPlan && priorConsultation

theorem priorConsultationRequiredWithMeasures (priorConsultation : Bool) :
    erosionPlanningRequirements true priorConsultation = priorConsultation := rfl

example : erosionPlanningRequirements true true = true := by decide
example : erosionPlanningRequirements true false = false := by decide
example : erosionPlanningRequirements false true = false := by decide
```

</details>

> 第十八条　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏地貌植被或者水土保持设施，不能恢复原有水土保持功能的，应当缴纳水土保持补偿费。

[第 18 条 · 指定区域内的生产建设项目或其他生产建设活动的水土保持补偿费 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国水土保持法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定区域内的生产建设项目或其他生产建设活动的水土保持补偿费。位于法定区域，损坏地貌植被或水土保持设施且原有水土保持功能不能恢复时，应当缴费。 -/
def erosionCompensationFeeDue
    (coveredArea landformOrVegetationDamage facilityDamage functionRestorable : Bool) : Bool :=
  coveredArea && (landformOrVegetationDamage || facilityDamage) && !functionRestorable

theorem restorableFunctionPrecludesFeeTrigger
    (coveredArea landformOrVegetationDamage facilityDamage : Bool) :
    erosionCompensationFeeDue coveredArea landformOrVegetationDamage facilityDamage true = false := by
  simp [erosionCompensationFeeDue]

example : erosionCompensationFeeDue true false true false = true := by decide
example : erosionCompensationFeeDue true true false true = false := by decide
example : erosionCompensationFeeDue false true true false = false := by decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国水法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第二十一条　农村集体经济组织或者其成员依法在其本集体所有土地上修建小型水库，应当符合所在流域、区域的水资源综合规划，按照以下规定，经审查同意后方可开工建设：
> （一）水库库容在一百万立方米以下的，由设区的市人民政府水行政主管部门批准，报自治区人民政府水行政主管部门备案；
> （二）水库库容在一百万立方米以上（含一百万立方米），由设区的市人民政府水行政主管部门提出申请，报自治区人民政府水行政主管部门批准。

[第 21 条 · 农村集体经济组织或其成员依法在本集体土地上修建小型水库 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国水法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体经济组织或其成员依法在本集体土地上修建小型水库。符合所在流域、区域综合规划，低于一百万立方米由设区的市水行政主管部门批准并报自治区水行政主管部门备案，达到该量由市级提出申请并报自治区批准 -/
def reservoirStartMeetsRequirements (capacityM3 : Nat)
    (planConforms cityApproval regionalFiling cityApplication regionalApproval : Bool) : Bool :=
  planConforms &&
    (if capacityM3 < 1000000 then cityApproval && regionalFiling
     else cityApplication && regionalApproval)

theorem millionAtRegionalApprovalThreshold :
    reservoirStartMeetsRequirements 1000000 true true true false false = false := by decide

example : reservoirStartMeetsRequirements 999999 true true true false false = true := by decide
example : reservoirStartMeetsRequirements 1000000 true false false true true = true := by decide
example : reservoirStartMeetsRequirements 999999 true true false false false = false := by decide
```

</details>

> 第四十七条　新建、改建、扩建建设工程项目，应当制订节水措施方案，配套建设节水设施。节水设施应当与主体工程同时设计、同时施工、同时投产使用。节水设施竣工后，未经验收或者验收不合格的，不得投入使用。
> 已建成的项目未安装、使用节水型用水器具的，应当逐步更换。

[第 47 条 · 新建、改建、扩建工程的配套节水设施 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国水法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建工程的配套节水设施。制订节水措施方案并建设配套节水设施，与主体工程同时设计、施工、投产使用，竣工验收合格后才可投入使用 -/
def waterSavingUseMeetsRequirements (plan built designedTogether constructedTogether
    commissionedTogether acceptancePassed : Bool) : Bool :=
  plan && built && designedTogether && constructedTogether && commissionedTogether && acceptancePassed

theorem waterSavingUseRequiresPassedAcceptance :
    waterSavingUseMeetsRequirements true true true true true false = false := by decide

example : waterSavingUseMeetsRequirements true true true true true true = true := by decide
example : waterSavingUseMeetsRequirements true true true false true true = false := by decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国消防法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第五条　县级以上人民政府应当履行《消防法》规定的职责，将公共消防设施建设和消防业务经费纳入本级财政预算，建立消防工作联席会议制度，做好重大火灾事故的应急救援和善后处理工作。
> 乡（镇）人民政府和街道办事处，应当督促本行政区域内的单位和个人做好消防工作，指导、支持和帮助村（居）民委员会制定防火安全公约，进行防火安全检查，协助做好火灾事故善后处理工作。

[第 5 条 · 限第一款县级以上人民政府本级财政预算。 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国消防法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限第一款县级以上人民政府本级财政预算。。应同时将公共消防设施建设经费和消防业务经费纳入本级财政预算。 -/
def localBudgetSatisfies (facilityConstruction operatingCosts : Bool) : Bool :=
  facilityConstruction && operatingCosts

theorem budgetAlsoIncludesOperatingCosts (operatingCosts : Bool) :
    localBudgetSatisfies true operatingCosts = operatingCosts := by
  cases operatingCosts <;> rfl

example : localBudgetSatisfies true true = true := rfl
example : localBudgetSatisfies true false = false := rfl
```

</details>

> 第十二条　县级以上人民政府应当保障国家综合性消防救援队（站）和消防装备等公共消防设施建设所需经费。

[第 12 条 · 限建设所需经费的保障责任。 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国消防法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限建设所需经费的保障责任。。县级以上人民政府应保障公共消防设施建设所需经费，列举队站和装备两类。 -/
def listedFundingDuty (countyOrAbove station equipment : Bool) : Bool :=
  countyOrAbove && (station || equipment)

theorem listedProjectsAtCountyLevelRequireFunding (countyOrAbove equipment : Bool) :
    listedFundingDuty countyOrAbove true equipment = countyOrAbove := by
  cases countyOrAbove <;> rfl

example : listedFundingDuty true false true = true := rfl
example : listedFundingDuty false true true = false := rfl
```

</details>

### [宁夏回族自治区实施《中华人民共和国矿山安全法》办法](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588)

索引公布日 1998-08-06，施行日 1998-10-01。

> 第三十二条　矿山企业应当从维简费或当年固定资产更新和技术改造资金中，提取不低于２０％的矿山安全技术措施费用，用于预防矿山事故、职业危害、职工安全培训和改善矿山安全生产条件。

[第 32 条 · 矿山安全技术措施费用最低提取比例 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国矿山安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿山安全技术措施费用最低提取比例。以所选法定资金来源为基数，提取金额不得低于百分之二十，以同一货币单位比较。 -/
def minimumReserveMet (fund reserve : Nat) : Prop :=
  fund ≤ 5 * reserve

theorem belowMinimumReserveFails (fund reserve : Nat)
    (h : 5 * reserve < fund) : ¬ minimumReserveMet fund reserve :=
  Nat.not_le_of_gt h

example : minimumReserveMet 100 20 := by
  unfold minimumReserveMet
  decide

example : ¬ minimumReserveMet 101 20 := by
  unfold minimumReserveMet
  decide
```

</details>

> 第四十六条　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
> 当事人逾期不申请复议也不向人民法院起诉、又不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。

[第 46 条 · 行政处罚决定的法院强制执行申请条件 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国矿山安全法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚决定的法院强制执行申请条件。当事人逾期既不申请行政复议也不起诉且不履行处罚决定时，作出处罚决定的机关可以申请人民法院强制执行。 -/
def enforcementRequestConditions
    (deadlinePassed filedReview filedSuit complied : Bool) : Prop :=
  deadlinePassed = true ∧ filedReview = false ∧ filedSuit = false ∧ complied = false

theorem timelySuitPrecludesEnforcementRequest (expired review complied : Bool) :
    ¬ enforcementRequestConditions expired review true complied := by
  intro h
  have suit : true = false := h.2.2.1
  cases suit

example : enforcementRequestConditions true false false false := by
  unfold enforcementRequestConditions
  decide

example : ¬ enforcementRequestConditions false false false false := by
  unfold enforcementRequestConditions
  decide

example : ¬ enforcementRequestConditions true false true false := by
  unfold enforcementRequestConditions
  decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国红十字会法》办法](https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565)

索引公布日 2022-07-29，施行日 2022-09-01。

> 第十六条　红十字会接受的捐赠款物，必须用于社会救助和公益事业。
> 红十字会发放捐赠款物时，应当尊重捐赠人的意愿，并向捐赠人通报捐赠款物的发放情况。对不适合救助对象需要的捐赠物资，征得捐赠人同意，并报上一级红十字会批准，可以依法变卖或者义卖，变卖、义卖所得款项仍用于原救助对象。

[第 16 条 · 不适合救助对象需要的捐赠物资 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国红十字会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不适合救助对象需要的捐赠物资。依法变卖或者义卖前须征得捐赠人同意并经上一级红十字会批准，所得仍用于原救助对象。 -/
def maySellDonation (unsuitable donorConsents approved lawful : Bool) : Bool :=
  unsuitable && donorConsents && approved && lawful

theorem upperLevelApprovalIsNecessary (unsuitable consent lawful : Bool) :
    maySellDonation unsuitable consent false lawful = false := by
  cases unsuitable <;> cases consent <;> rfl

example : maySellDonation true true true true = true := by decide
example : maySellDonation true false true true = false := by decide
```

</details>

> 第十九条　县级以上红十字会应当建立健全对接受的捐赠款物的监督检查制度。
> 县级以上红十字会应当依法聘请独立第三方机构对捐赠款物的收入和使用情况进行审计，并将审计结果向社会公布。
> 县级以上红十字会应当建立健全信息公开制度，在统一的信息平台及时向社会公布捐赠款物的收入和使用情况，接受社会监督。涉及国家秘密、商业秘密、个人隐私以及捐赠人不同意公开信息的，不得公开。

[第 19 条 · 县级以上红十字会捐赠款物收支公开例外 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国红十字会法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上红十字会捐赠款物收支公开例外。涉及国家秘密、商业秘密、个人隐私或者捐赠人不同意公开的信息不得公开。 -/
def donationDisclosureBarred
    (stateSecret tradeSecret personalPrivacy donorObjects : Bool) : Bool :=
  stateSecret || tradeSecret || personalPrivacy || donorObjects

theorem donorObjectionBarsDisclosure
    (stateSecret tradeSecret personalPrivacy : Bool) :
    donationDisclosureBarred stateSecret tradeSecret personalPrivacy true = true := by
  simp [donationDisclosureBarred]

example : donationDisclosureBarred false true false false = true := by decide
example : donationDisclosureBarred false false false false = false := by decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国节约能源法》办法](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b)

索引公布日 2019-09-27，施行日 2019-09-27。

> 第二十七条　重点用能单位应当设立能源管理岗位，指定能源管理负责人，并报节能行政主管部门和有关部门备案。
> 年综合能源消费总量十万吨标准煤以上的重点用能单位，应当有专门负责用能管理的机构，并报自治区节能行政主管部门及有关部门备案。

[第 27 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国节约能源法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。年综合能源消费总量达到十万吨标准煤的重点用能单位须设专门机构，向自治区节能行政主管部门及有关部门备案。 -/
def requiresDedicatedManagement (keyUser : Prop) (annualCoalEquivalentTonnes : Nat) : Prop :=
  keyUser ∧ 100000 ≤ annualCoalEquivalentTonnes

def meetsDedicatedManagementRules (keyUser dedicatedOffice filedWithRegionalAuthority
    filedWithRelevantDepartments : Prop) (annualCoalEquivalentTonnes : Nat) : Prop :=
  requiresDedicatedManagement keyUser annualCoalEquivalentTonnes →
    dedicatedOffice ∧ filedWithRegionalAuthority ∧ filedWithRelevantDepartments

theorem atThresholdRequiresDedicatedManagement (keyUser : Prop) (h : keyUser) :
    requiresDedicatedManagement keyUser 100000 :=
  ⟨h, Nat.le_refl _⟩

example : meetsDedicatedManagementRules True False False False 99999 :=
  fun h => (by decide : ¬ (100000 ≤ 99999)) h.2 |>.elim
example : ¬ meetsDedicatedManagementRules True True True False 100000 :=
  fun h => (h (atThresholdRequiresDedicatedManagement True True.intro)).2.2
```

</details>

> 第五十一条　违反本办法规定，重点用能单位未按规定报送能源利用状况报告或者报告内容不实的，由县级以上人民政府节能行政主管部门责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款。

[第 51 条 · 重点用能单位能源利用状况报告处罚 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国节约能源法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点用能单位能源利用状况报告处罚。未按规定报送或报告内容不实触发限期改正，逾期未改正触发一万元至五万元罚款。 -/
def reportViolation (keyUser filedAsRequired reportAccurate : Prop) : Prop :=
  keyUser ∧ (¬ filedAsRequired ∨ ¬ reportAccurate)

def reportFineAllowed (keyUser filedAsRequired reportAccurate overdueUncorrected : Prop)
    (yuan : Nat) : Prop :=
  reportViolation keyUser filedAsRequired reportAccurate ∧ overdueUncorrected ∧
    10000 ≤ yuan ∧ yuan ≤ 50000

theorem properAccurateReportExcludesFine (keyUser filed accurate overdue : Prop) (yuan : Nat)
    (hf : filed) (ha : accurate) : ¬ reportFineAllowed keyUser filed accurate overdue yuan :=
  fun h => h.1.2.elim (fun missing => missing hf) (fun falseContent => falseContent ha)

example : reportFineAllowed True True False True 50000 := by
  unfold reportFineAllowed reportViolation
  decide
example : ¬ reportFineAllowed True False True False 10000 := by
  unfold reportFineAllowed reportViolation
  decide
example : ¬ reportFineAllowed True True False True 50001 := by
  unfold reportFineAllowed reportViolation
  decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce)

索引公布日 2026-07-31，施行日 2026-09-01。

> 第十四条　鼓励建立退役军人创业孵化基地、创业园区，为退役军人提供经营场地、投资融资等方面的优惠服务。对符合国家和自治区规定的退役军人创业孵化基地、创业园区，可以给予奖补资金。
> 鼓励金融机构提供符合退役军人创业需求的金融产品和服务，扩大退役军人信贷服务覆盖面。
> 支持、鼓励符合条件的退役军人创办的中小企业申请高新技术企业、专精特新中小企业认定和参与科技型中小企业评价。

[第 14 条 · 创业载体奖补 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创业载体奖补。退役军人创业孵化基地或创业园区同时符合国家和自治区规定的，可以给予奖补资金。 -/
def eligibleForIncubatorAward (incubator park national regional : Bool) : Bool :=
  (incubator || park) && national && regional

theorem eligibleParkRequiresBothStandards (national regional : Bool) :
    eligibleForIncubatorAward false true national regional = (national && regional) := by
  rfl

example : eligibleForIncubatorAward true false true true = true := by decide
example : eligibleForIncubatorAward false true true false = false := by decide
example : eligibleForIncubatorAward false false true true = false := by decide
```

</details>

> 第十八条　退役军人申请保障性住房，对符合条件的应当优先予以安排。
> 享受国家定期抚恤补助的退役军人承租公共租赁住房、保障性租赁住房，应当根据家庭困难程度适当给予租金减免。

[第 18 条 · 保障性租赁住房租金减免 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保障性租赁住房租金减免。享受国家定期抚恤补助的退役军人承租公共租赁住房或保障性租赁住房时，应按家庭困难程度适当减免租金。 -/
def rentReductionRuleApplies (veteran regularPension publicRental affordableRental : Bool) : Bool :=
  veteran && regularPension && (publicRental || affordableRental)

theorem publicAndAffordableRentHaveSameConditions (veteran regularPension : Bool) :
    rentReductionRuleApplies veteran regularPension true false =
    rentReductionRuleApplies veteran regularPension false true := by
  rfl

example : rentReductionRuleApplies true true true false = true := by decide
example : rentReductionRuleApplies true true false true = true := by decide
example : rentReductionRuleApplies true false true true = false := by decide
```

</details>

### [宁夏回族自治区实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec)

索引公布日 1997-10-17。

> 第八条　凡以国家机关、政党、社会团体、企业事业单位名义申请组织或参加集会、游行、示威的，必须经该单位负责人批准，在申请书上签名，并加盖单位公章。组织集会、游行、示威单位签名的负责人即为集会、游行、示威的负责人。

[第 8 条 · 以单位名义申请的手续 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以单位名义申请的手续。以所列单位名义申请组织或参加时，须经单位负责人批准，由其在申请书上签名，并加盖单位公章。 -/
def organizationalApplicationFormalities (inOrganizationName approved signed sealed : Bool) : Prop :=
  inOrganizationName = true → approved = true ∧ signed = true ∧ sealed = true

theorem organizationalApplicationRequiresSeal (approved signed : Bool)
    (compliant : organizationalApplicationFormalities true approved signed false) : False := by
  have sealProof := (compliant rfl).2.2
  cases sealProof

example : organizationalApplicationFormalities true true true true := by
  simp [organizationalApplicationFormalities]

example : ¬ organizationalApplicationFormalities true true true false := by
  simp [organizationalApplicationFormalities]
```

</details>

> 第十条　集会、游行、示威的负责人，对主管机关不许可集会、游行、示威决定不服的，可以自接到决定通知之日起三日内，向同级人民政府申请复议。人民政府应当在接到申请复议书之日起三日内作出决定。

[第 10 条 · 行政复议两项期限 · 查看 Lean 形式化](宁夏回族自治区实施《中华人民共和国集会游行示威法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政复议两项期限。负责人不服不许可决定的，可自收到通知起三日内向同级人民政府申请复议；人民政府须在收到申请书起三日内作出决定。 -/
def reviewProcedureTimely (sameLevelGovernment : Bool)
    (daysFromNoticeToApplication daysFromReceiptToDecision : Nat) : Prop :=
  sameLevelGovernment = true ∧ daysFromNoticeToApplication ≤ 3 ∧ daysFromReceiptToDecision ≤ 3

theorem reviewPeriodsSumAtMostSix {sameLevel : Bool} {applicationDays decisionDays : Nat}
    (timely : reviewProcedureTimely sameLevel applicationDays decisionDays) :
    applicationDays + decisionDays ≤ 6 :=
  Nat.add_le_add timely.2.1 timely.2.2

example : reviewProcedureTimely true 3 3 := by
  unfold reviewProcedureTimely
  decide

example : ¬ reviewProcedureTimely true 2 4 := by
  unfold reviewProcedureTimely
  decide
```

</details>

### [宁夏回族自治区实施宪法宣誓制度办法](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1)

索引公布日 2018-04-03，施行日 2018-04-03。

> 第八条　宣誓仪式一般应当在国家工作人员依照法定程序产生后当即进行，遇有特殊情况时应当在三个月内进行。

[第 8 条 · 宪法宣誓仪式时间 · 查看 Lean 形式化](宁夏回族自治区实施宪法宣誓制度办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宪法宣誓仪式时间。一般应当在国家工作人员依法产生后当即举行，特殊情况应在三个月内举行。 -/
def oathOnTime (special immediate withinThreeMonths : Bool) : Bool :=
  if special then withinThreeMonths else immediate

theorem specialOathWithinThreeMonths (immediate withinThreeMonths : Bool)
    (onTime : oathOnTime true immediate withinThreeMonths = true) :
    withinThreeMonths = true := by
  simpa [oathOnTime] using onTime

example : oathOnTime true false true = true := by decide
example : oathOnTime false false true = false := by decide
```

</details>

> 第九条　宣誓仪式根据情况，可以采取单独宣誓或者集体宣誓的形式。
> 单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词；诵读誓词后，宣誓人报本人姓名。
> 宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。宣誓仪式应当奏唱中华人民共和国国歌。

[第 9 条 · 两类宣誓仪式共同适用的场所与国歌要求 · 查看 Lean 形式化](宁夏回族自治区实施宪法宣誓制度办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类宣誓仪式共同适用的场所与国歌要求。场所应当庄重、严肃，悬挂国旗或者国徽，并在仪式中奏唱国歌。 -/
def oathVenueCompliant (solemn flag emblem anthem : Bool) : Bool :=
  solemn && (flag || emblem) && anthem

theorem oathVenueRequiresAnthem (solemn flag emblem : Bool) :
    oathVenueCompliant solemn flag emblem false = false := by
  simp [oathVenueCompliant]

example : oathVenueCompliant true false true true = true := by decide
example : oathVenueCompliant true true true false = false := by decide
```

</details>

### [宁夏回族自治区审计监督条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第十条　县级以上人民政府审计机关对本级人民政府和上一级审计机关负责并报告工作，审计业务以上级审计机关领导为主。
> 审计机关根据工作需要，经本级人民政府批准，可以在其审计管辖范围内设立派出机构。派出机构根据审计机关的授权，依法进行审计工作。

[第 10 条 · 第二款设立派出机构 · 查看 Lean 形式化](宁夏回族自治区审计监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款设立派出机构。派出机构设立须有工作需要、经本级政府批准并位于审计管辖范围内。 -/
def canEstablishAuditBranch (needed approved inJurisdiction : Bool) : Prop :=
  needed = true ∧ approved = true ∧ inJurisdiction = true

theorem auditBranchApprovedInJurisdiction (needed approved inJurisdiction : Bool)
    (eligible : canEstablishAuditBranch needed approved inJurisdiction) :
    approved = true ∧ inJurisdiction = true :=
  eligible.2

example : canEstablishAuditBranch true true true := by unfold canEstablishAuditBranch; decide
example : ¬canEstablishAuditBranch true false true := by unfold canEstablishAuditBranch; decide
```

</details>

> 第三十四条　审计机关应当根据审计项目计划确定的审计事项组成审计组，并在实施审计三日前，向被审计对象送达审计通知书。因特殊情况，经县级以上人民政府审计机关负责人批准，审计机关可以直接持审计通知书进行审计。
> 被审计单位应当配合审计机关的工作，并提供必要的工作条件。

[第 34 条 · 第一款审计通知期限及特别程序 · 查看 Lean 形式化](宁夏回族自治区审计监督条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款审计通知期限及特别程序。通常至少提前三日向被审计对象送达通知书。特殊情况经县级以上人民政府审计机关负责人批准后，可以直接持通知书进行审计。 -/
def auditNoticeCompliant (delivered carried special approved : Bool) (leadDays : Nat) : Prop :=
  (delivered = true ∧ 3 ≤ leadDays) ∨
  (carried = true ∧ special = true ∧ approved = true)

theorem shortAuditNoticeRequiresExceptionApproval (delivered carried special approved : Bool)
    (leadDays : Nat) (short : leadDays < 3)
    (compliant : auditNoticeCompliant delivered carried special approved leadDays) :
    special = true ∧ approved = true := by
  rcases compliant with regular | exceptional
  · exact False.elim (Nat.not_le_of_lt short regular.2)
  · exact exceptional.2

example : auditNoticeCompliant true false false false 3 := by unfold auditNoticeCompliant; decide
example : auditNoticeCompliant false true true true 0 := by unfold auditNoticeCompliant; decide
example : ¬auditNoticeCompliant false true true false 0 := by unfold auditNoticeCompliant; decide
```

</details>

### [宁夏回族自治区家庭服务业条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00)

索引公布日 2011-12-28，施行日 2012-03-01。

> 第十五条　家庭服务经营者应当与家庭服务消费者订立家庭服务合同，家庭服务合同一般采用书面形式。家庭服务经营者提供一次性或者临时家庭服务的，也可以采用口头或者双方认可的其他形式订立合同。
> 家庭服务经营者在订立家庭服务合同时应当向家庭服务消费者说明家庭服务人员基本情况、服务价格、服务标准等信息。

[第 15 条 · 第一款口头订立合同的例外 · 查看 Lean 形式化](宁夏回族自治区家庭服务业条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款口头订立合同的例外。一次性或临时家庭服务可口头订立合同。 -/
def oralFormAllowed (oneTime temporary : Bool) : Bool :=
  oneTime || temporary

theorem temporaryServiceAllowsOralForm (oneTime : Bool) :
    oralFormAllowed oneTime true = true := by
  cases oneTime <;> rfl

example : oralFormAllowed true false = true := by decide
example : oralFormAllowed false false = false := by decide
```

</details>

> 第十九条　家庭服务经营者应当依法从事家庭服务经营活动，不得有下列行为：
> （一）扣押家庭服务人员居民身份证或者其他证件；
> （二）向家庭服务人员收取抵押金或者要求家庭服务人员提供担保；
> （三）招用未满十六周岁或者不能提供合法有效身份证明的人员从事家庭服务工作。

[第 19 条 · 第三项招用禁止条件 · 查看 Lean 形式化](宁夏回族自治区家庭服务业条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项招用禁止条件。经营者不得招用未满十六周岁或不能提供合法有效身份证明的人员从事家庭服务。 -/
def hiringBarred (age : Nat) (validIdentification : Bool) : Bool :=
  decide (age < 16) || !validIdentification

theorem underSixteenBarsHiring (age : Nat) (validIdentification : Bool)
    (underage : age < 16) : hiringBarred age validIdentification = true := by
  simp [hiringBarred, underage]

example : hiringBarred 16 false = true := by decide
example : hiringBarred 16 true = false := by decide
```

</details>

### [宁夏回族自治区岩画保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0)

索引公布日 2017-03-30，施行日 2017-03-30。

> 第二十三条　人民法院、人民检察院、公安机关、海关和工商行政管理部门依法收缴的岩画，应当登记造册，妥善保管，在结案后三十日内无偿移交文物主管部门指定的国有文物收藏单位收藏。
> 鼓励单位和个人将所收集的岩画捐献给当地文物主管部门研究收藏。

[第 23 条 · 依法收缴岩画的结案后移交 · 查看 Lean 形式化](宁夏回族自治区岩画保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法收缴岩画的结案后移交。结案后三十日内无偿移交文物主管部门指定的国有文物收藏单位 -/
def seizedRockArtTransferCompliant (daysAfterClosure : Nat)
    (withoutCharge designatedStateCollection : Bool) : Prop :=
  daysAfterClosure ≤ 30 ∧ withoutCharge = true ∧ designatedStateCollection = true

theorem transferDeadline (days : Nat) :
    seizedRockArtTransferCompliant days true true ↔ days ≤ 30 := by
  simp [seizedRockArtTransferCompliant]

example : seizedRockArtTransferCompliant 30 true true := by
  unfold seizedRockArtTransferCompliant
  decide
example : ¬seizedRockArtTransferCompliant 31 true true := by
  unfold seizedRockArtTransferCompliant
  decide
```

</details>

> 第二十七条　利用岩画开辟参观旅游景点的，应当由县级以上人民政府制定利用方案和保护措施，征得上一级人民政府文物主管部门同意后，报自治区人民政府审核批准。
> 未经批准，任何单位或者个人不得利用岩画点开辟参观旅游景点。

[第 27 条 · 开辟岩画参观旅游景点 · 查看 Lean 形式化](宁夏回族自治区岩画保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开辟岩画参观旅游景点。县级以上人民政府制定利用方案和保护措施，征得上一级人民政府文物主管部门同意并报自治区人民政府审核批准 -/
def rockArtTourismProcedureComplete (usePlan protectionMeasures higherHeritageConsent regionalApproval : Bool) : Bool :=
  usePlan && protectionMeasures && higherHeritageConsent && regionalApproval

theorem tourismRequiresRegionalApproval (plan measures consent : Bool) :
    rockArtTourismProcedureComplete plan measures consent false = false := by
  cases plan <;> cases measures <;> cases consent <;> decide

example : rockArtTourismProcedureComplete true true true true = true := by decide
example : rockArtTourismProcedureComplete true false true true = false := by decide
```

</details>

### [宁夏回族自治区市容环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641)

索引公布日 2023-08-02，施行日 2023-10-01。

> 第二十三条　对道路范围外停放、影响城市市容环境的废弃汽车，市容环境卫生行政主管部门依据相关法律法规，组织引导车辆所有人自行清理和依法处置。
> 互联网租赁自行车运营企业应当履行企业主体责任，遵守设区的市、县（市、区）人民政府及其有关部门允许的投放范围、数量和相关管理要求，有序投放车辆，对车辆规范停放实施跟踪管理，加强车辆日常养护，及时回收故障、破损、废弃车辆。承租人应当文明使用互联网租赁车辆，使用后有序停放。

[第 23 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区市容环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。互联网租赁自行车运营企业的投放应符合主管机关允许的范围、数量及相关管理要求。 -/
def deploymentComplies (withinArea followsRequirements : Bool) (quantity limit : Nat) : Bool :=
  withinArea && decide (quantity ≤ limit) && followsRequirements

theorem excess_bicycles_fail_deployment_check
    (withinArea followsRequirements : Bool) (quantity limit : Nat) (h : limit < quantity) :
    deploymentComplies withinArea followsRequirements quantity limit = false := by
  simp [deploymentComplies, Nat.not_le.mpr h]

example : deploymentComplies true true 100 100 = true := by decide
example : deploymentComplies true true 101 100 = false := by decide
example : deploymentComplies false true 90 100 = false := by decide
```

</details>

> 第二十八条　一切单位和个人，都不得在城市建筑物、设施以及树木上涂写、刻画。
> 单位和个人在城市建筑物、设施上张挂、张贴宣传品等，应当经市容环境卫生行政主管部门或者其他有关部门批准。

[第 28 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区市容环境卫生管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。单位或个人在城市建筑物、设施上张挂或张贴宣传品，应经市容环境卫生行政主管部门或其他有关部门批准。 -/
def violatesPostingApproval (onCityBuildingOrFacility hangsOrPosts : Bool)
    (sanitationApproval otherCompetentApproval : Bool) : Bool :=
  onCityBuildingOrFacility && hangsOrPosts && !(sanitationApproval || otherCompetentApproval)

theorem city_posting_requires_approval (sanitationApproval otherCompetentApproval : Bool) :
    violatesPostingApproval true true sanitationApproval otherCompetentApproval = true ↔
      sanitationApproval = false ∧ otherCompetentApproval = false := by
  cases sanitationApproval <;> cases otherCompetentApproval <;> decide

example : violatesPostingApproval true true false false = true := by decide
example : violatesPostingApproval true true false true = false := by decide
example : violatesPostingApproval false true false false = false := by decide
```

</details>

### [宁夏回族自治区建筑管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第十三条　建设单位应当自领取施工许可证之日起三个月内开工。因故不能按期开工的，应当向发证机关申请延期；延期以两次为限，每次不得超过三个月。不开工又不申请延期或超过延期时限的，施工许可证自行废止。

[第 13 条 · 开工期限及延期次数与时长 · 查看 Lean 形式化](宁夏回族自治区建筑管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开工期限及延期次数与时长。初始开工期限三个月。依法申请延期，每次最多三个月，最多两次。列表记录已获准的延期月数，模型采用整月。 -/
def TimelyStart (elapsedMonths : Nat) (approvedExtensions : List Nat) : Prop :=
  approvedExtensions.length ≤ 2 ∧
    (∀ months ∈ approvedExtensions, months ≤ 3) ∧
    elapsedMonths ≤ 3 + approvedExtensions.sum

theorem compliant_start_within_nine_months
    {elapsedMonths : Nat} {approvedExtensions : List Nat}
    (h : TimelyStart elapsedMonths approvedExtensions) : elapsedMonths ≤ 9 := by
  rcases h with ⟨count, limits, elapsed⟩
  rcases approvedExtensions with _ | ⟨first, rest⟩
  · simp at elapsed
    omega
  rcases rest with _ | ⟨second, more⟩
  · have bound := limits first (by simp)
    simp at elapsed
    omega
  rcases more with _ | ⟨third, remaining⟩
  · have firstBound := limits first (by simp)
    have secondBound := limits second (by simp)
    simp at elapsed
    omega
  · simp at count

example : TimelyStart 9 [3, 3] := by
  unfold TimelyStart
  simp

example : ¬ TimelyStart 8 [2, 2] := by
  unfold TimelyStart
  simp

example : ¬ TimelyStart 6 [1, 1, 1] := by
  unfold TimelyStart
  simp
```

</details>

> 第二十三条　禁止倒手转包工程。
> 建筑工程总承包单位可以将承包工程中的非主体工程发包给具有相应资质条件的分包单位，但是，除总承包合同中约定的分包外，必须经建设单位同意。分包单位不得将分包工程再分包。施工总承包的，建筑工程主体结构的施工必须由总承包单位自行完成。

[第 23 条 · 总承包单位分包非主体工程 · 查看 Lean 形式化](宁夏回族自治区建筑管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总承包单位分包非主体工程。非主体工程可以分包给具备相应资质的分包单位。除总承包合同约定的分包外，须经建设单位同意。 -/
def SubcontractAllowed (nonMain qualified inContract ownerConsents : Prop) : Prop :=
  nonMain ∧ qualified ∧ (inContract ∨ ownerConsents)

theorem unlisted_subcontract_needs_owner_consent
    {nonMain qualified inContract ownerConsents : Prop}
    (allowed : SubcontractAllowed nonMain qualified inContract ownerConsents)
    (unlisted : ¬ inContract) : ownerConsents :=
  allowed.2.2.resolve_left unlisted

example : SubcontractAllowed True True True False := by
  unfold SubcontractAllowed
  decide

example : ¬ SubcontractAllowed True True False False := by
  unfold SubcontractAllowed
  decide

example : ¬ SubcontractAllowed False True True True := by
  unfold SubcontractAllowed
  decide
```

</details>

### [宁夏回族自治区建设工程勘察设计管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3)

索引公布日 2020-06-09，施行日 2020-06-09。

> 第八条　建设工程勘察、设计单位变更名称、地址、隶属关系、法定代表人的，应当在变更后三十日内向自治区建设行政主管部门备案。
> 建设工程勘察、设计单位分立、合并以及终止业务活动的，应当在分立、合并、终止业务后三十日内向原发证机关申请重新办理资质审查手续或者注销资质证书。

[第 8 条 · 单位变更备案期限 · 查看 Lean 形式化](宁夏回族自治区建设工程勘察设计管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位变更备案期限。名称等事项变更应在三十日内向自治区建设行政主管部门备案。 -/
def changeFilingCompliant (elapsedDays : Nat) (filedWithRegionalAuthority : Bool) : Bool :=
  decide (elapsedDays ≤ 30) && filedWithRegionalAuthority

theorem filingDeadlineBoundary :
    changeFilingCompliant 30 true = true ∧ changeFilingCompliant 31 true = false := by decide

example : changeFilingCompliant 20 true = true := by decide
example : changeFilingCompliant 20 false = false := by decide
```

</details>

> 第十六条　公开招标的，招标人应当在招标公告中明确是否给予未中标单位经济补偿及补偿金额；邀请招标的，应当给未中标单位经济补偿，补偿金额应当在邀请书中明确。
> 招标单位或者中标单位使用投标单位未中标的勘察、设计方案的，应当征得投标单位同意并付给使用费。

[第 16 条 · 未中标方案的使用 · 查看 Lean 形式化](宁夏回族自治区建设工程勘察设计管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未中标方案的使用。招标单位或中标单位使用未中标方案时须取得投标单位同意并支付使用费。 -/
def proposalUseCompliant (used consent feePaid : Bool) : Bool :=
  !used || (consent && feePaid)

theorem useRequiresConsentAndPayment (consent feePaid : Bool)
    (h : consent = false ∨ feePaid = false) :
    proposalUseCompliant true consent feePaid = false := by
  rcases h with h | h
  · simp [proposalUseCompliant, h]
  · simp [proposalUseCompliant, h]

example : proposalUseCompliant true true true = true := by decide
example : proposalUseCompliant true false true = false := by decide
```

</details>

### [宁夏回族自治区建设工程造价管理条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e)

索引公布日 2024-08-01，施行日 2024-08-01。

> 第十七条　全部使用国有资金投资或者国有资金投资占主导地位的建设工程，投资估算、设计概算经项目审批部门批准后，建设、设计单位不得擅自扩大建设规模，不得增加建设内容，不得提高建设标准。工程项目建设中确需调整的，应当经原审批部门批准。

[第 17 条 · 国有资金工程调整 · 查看 Lean 形式化](宁夏回族自治区建设工程造价管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有资金工程调整。国有资金全额投入或占主导且投资估算和设计概算已经批准时，确需调整的应经原审批部门批准。 -/
def coveredAdjustment (fullyStateFunded stateDominant estimateApproved designEstimateApproved necessaryAdjustment : Bool) : Bool :=
  (fullyStateFunded || stateDominant) && estimateApproved && designEstimateApproved && necessaryAdjustment

def adjustmentComplies (covered originalAuthorityApproved : Bool) : Bool :=
  !covered || originalAuthorityApproved

theorem necessaryAdjustmentRequiresOriginalApproval
    (fullyStateFunded stateDominant : Bool)
    (funding : (fullyStateFunded || stateDominant) = true) :
    adjustmentComplies (coveredAdjustment fullyStateFunded stateDominant true true true) false = false := by
  simp [adjustmentComplies, coveredAdjustment, funding]

example : adjustmentComplies (coveredAdjustment false true true true true) true = true := by decide
example : adjustmentComplies (coveredAdjustment true false true true true) false = false := by decide
```

</details>

> 第二十四条　建设工程交付使用前应当办理工程结算手续。不办理工程结算手续的，工程不得交付使用。建设单位应当在签署工程竣工结算书之日起三十日内，向工程所在地县级以上人民政府建设行政主管部门报送工程结算信息。
> 政府投资建设项目推行施工过程结算，简化竣工结算。

[第 24 条 · 工程结算及信息报送 · 查看 Lean 形式化](宁夏回族自治区建设工程造价管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程结算及信息报送。交付前应办理结算，签署竣工结算书后应于三十日内向工程所在地有管辖权的建设行政主管部门报送信息。 -/
def deliveryAndFilingComply (settledBeforeDelivery localCompetentAuthority : Bool) (daysSinceSigning : Nat) : Prop :=
  settledBeforeDelivery = true ∧ localCompetentAuthority = true ∧ daysSinceSigning ≤ 30

theorem timelyFilingDoesNotReplaceSettlement (daysSinceSigning : Nat) :
    ¬ deliveryAndFilingComply false true daysSinceSigning := by
  simp [deliveryAndFilingComply]

example : deliveryAndFilingComply true true 30 := by unfold deliveryAndFilingComply; decide
example : ¬ deliveryAndFilingComply true true 31 := by unfold deliveryAndFilingComply; decide
```

</details>

### [宁夏回族自治区开发区高质量发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2)

索引公布日 2025-11-21，施行日 2026-01-01。

> 第七条　县级以上人民政府应当根据管理权限和开发区承接能力，将符合开发区功能定位、产业发展需要的经济管理权限赋予开发区管理机构，赋权事项实行清单管理、动态调整，并向社会公布。
> 对不适宜赋予开发区管理机构的经济管理权限，应当通过延伸服务窗口等方式，为开发区企业提供高效便捷的服务。

[第 7 条 · 经济管理权限赋予 · 查看 Lean 形式化](宁夏回族自治区开发区高质量发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济管理权限赋予。以政府管理权限、开发区承接能力、功能定位和产业发展需要判定赋权条件。 -/
def meetsGrantConditions (withinAuthority capacity fitsFunction neededByIndustry : Bool) : Bool :=
  withinAuthority && capacity && fitsFunction && neededByIndustry

theorem grantBlockedOutsideAuthority (capacity fitsFunction neededByIndustry : Bool) :
    meetsGrantConditions false capacity fitsFunction neededByIndustry = false := rfl

example : meetsGrantConditions true true true true = true := by decide
example : meetsGrantConditions true false true true = false := by decide
```

</details>

> 第三十六条　对因改革创新、先行先试出现失误或者偏差的开发区管理机构工作人员，符合干部干事创业容错纠错机制相关政策规定的，可以依法依规从轻、减轻或者免予处理。

[第 36 条 · 容错纠错处理 · 查看 Lean 形式化](宁夏回族自治区开发区高质量发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 容错纠错处理。开发区管理机构工作人员因改革创新或者先行先试出现失误或者偏差且符合有关容错纠错政策时，可依法依规考虑从轻、减轻或者免予处理。 -/
def meetsToleranceConditions
    (managementStaff reformInnovation pilotAttempt error deviation policySatisfied : Bool) : Bool :=
  managementStaff && (reformInnovation || pilotAttempt) && (error || deviation) && policySatisfied

theorem policyRequiredForTolerance (managementStaff reformInnovation pilotAttempt error deviation : Bool) :
    meetsToleranceConditions managementStaff reformInnovation pilotAttempt error deviation false = false := by
  simp [meetsToleranceConditions]

example : meetsToleranceConditions true false true false true true = true := by decide
example : meetsToleranceConditions true true false true false false = false := by decide
```

</details>

### [宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d)

索引公布日 2020-07-28，施行日 2020-09-01。

> 第十六条　引黄古灌区遗产所在地县级以上人民政府水行政主管部门应当按照下列标准划定古灌溉工程及其伴生的历史文化遗存的管理范围：
> （一）古渠干渠渠堤外坡脚向外三十米；
> （二）古渠支渠渠堤外坡脚向外十五米；
> （三）水闸、涵洞、渡槽、水车外沿向外二百米；
> （四）由古灌溉工程伴生的桥梁、碑刻等历史文化遗存外沿向外十五米。

[第 16 条 · 古灌溉工程及其伴生历史文化遗存管理范围的向外距离 · 查看 Lean 形式化](宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古灌溉工程及其伴生历史文化遗存管理范围的向外距离。用法定测量起点至外侧位置的整米距离表示各项划界标准。 -/
inductive HeritageEdge where
  | mainCanal | branchCanal | hydraulicStructure | culturalRelic

def managementExtent : HeritageEdge → Nat
  | .mainCanal => 30
  | .branchCanal => 15
  | .hydraulicStructure => 200
  | .culturalRelic => 15

def withinManagementExtent (edge : HeritageEdge) (outwardMeters : Nat) : Prop :=
  outwardMeters ≤ managementExtent edge

theorem hydraulicStructureWithin200 (distance : Nat) :
    withinManagementExtent .hydraulicStructure distance ↔ distance ≤ 200 :=
  Iff.rfl

example : withinManagementExtent .mainCanal 30 := by
  unfold withinManagementExtent managementExtent
  decide

example : ¬ withinManagementExtent .branchCanal 16 := by
  unfold withinManagementExtent managementExtent
  decide
```

</details>

> 第二十一条　禁止擅自占用、填堵古渠渠道或者改道。
> 确需占用、填堵或者改道的，应当报请自治区人民政府批准后实施。

[第 21 条 · 占用、填堵古渠渠道或者改道的实施条件 · 查看 Lean 形式化](宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用、填堵古渠渠道或者改道的实施条件。对本条列举的活动，须确需实施并事先取得自治区人民政府批准。 -/
inductive AncientCanalChange where
  | occupy | block | divert

def canalChangeMeetsConditions (_change : AncientCanalChange)
    (necessary regionalApproval : Bool) : Bool :=
  necessary && regionalApproval

theorem unapprovedDiversionFails :
    canalChangeMeetsConditions .divert true false = false := rfl

example : canalChangeMeetsConditions .occupy true true = true := rfl
example : canalChangeMeetsConditions .block false true = false := rfl
```

</details>

### [宁夏回族自治区征兵工作条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9)

索引公布日 2024-08-01，施行日 2024-09-01。

> 第三十二条　县级以上人民政府可以采取购买人身意外伤害保险等措施，为应征公民提供相应的权益保障。应征公民按照兵役机关通知，返乡、返校参加应征的，应征地县级人民政府兵役机关可以按照有关规定给予差旅费补助。

[第 32 条 · 第二款差旅费补助 · 查看 Lean 形式化](宁夏回族自治区征兵工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款差旅费补助。应征公民依通知返乡或返校参加应征的，应征地县级人民政府兵役机关可以按照有关规定给予差旅费补助。 -/
def travelSubsidyConditions
    (followedNotice returnedHome returnedToSchool participated meetsRules : Bool) : Bool :=
  followedNotice && (returnedHome || returnedToSchool) && participated && meetsRules

theorem travelSubsidyForNotifiedReturnToSchool (returnedHome : Bool) :
    travelSubsidyConditions true returnedHome true true true = true := by
  cases returnedHome <;> rfl

example : travelSubsidyConditions true true false true true = true := by decide
example : travelSubsidyConditions false true true true true = false := by decide
example : travelSubsidyConditions true false false true true = false := by decide
```

</details>

> 第三十三条　普通高等学校学生被征集服现役，享有复学升学、考研加分、学费资助和减免、就业创业扶持等优惠政策；学校可以结合实际，制定本校鼓励学生应征入伍的优待措施。

[第 33 条 · 普通高校学生教育及就业待遇 · 查看 Lean 形式化](宁夏回族自治区征兵工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通高校学生教育及就业待遇。普通高校学生被征集服现役的，享有复学升学、考研加分、学费资助和减免及就业创业扶持等政策待遇。 -/
inductive StudentPolicy where
  | continuedEducation
  | graduateExamBonus
  | tuitionSupport
  | employmentSupport

def studentPolicyCovered
    (ordinaryHigherEducationStudent qualifyingStatus : Bool) (_policy : StudentPolicy) : Bool :=
  ordinaryHigherEducationStudent && qualifyingStatus

theorem coveredStudentReceivesAllListedPolicyCategories
    (policy : StudentPolicy) : studentPolicyCovered true true policy = true := by
  rfl

example : studentPolicyCovered true true .tuitionSupport = true := by decide
example : studentPolicyCovered false true .continuedEducation = false := by decide
example : studentPolicyCovered true false .employmentSupport = false := by decide
```

</details>

### [宁夏回族自治区志愿服务条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5)

索引公布日 2019-07-17，施行日 2019-09-01。

> 第十一条　志愿服务组织可以通过志愿服务信息系统或者其他适当方式招募志愿者。招募志愿者时，应当公布服务内容、志愿者条件、招募人数等信息，并告知在志愿服务过程中可能发生的风险以及风险防范措施。

[第 11 条 · 志愿者招募时的信息公布与告知 · 查看 Lean 形式化](宁夏回族自治区志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿者招募时的信息公布与告知。招募时公布服务内容、志愿者条件和招募人数，并告知可能发生的风险及防范措施。 -/
def recruitmentDisclosure (service qualifications headcount risks precautions : Bool) : Bool :=
  service && qualifications && headcount && risks && precautions

theorem recruitment_missing_precautions (service qualifications headcount risks : Bool) :
    recruitmentDisclosure service qualifications headcount risks false = false := by
  simp [recruitmentDisclosure]

example : recruitmentDisclosure true true true true true = true := by decide
example : recruitmentDisclosure true true false true true = false := by decide
```

</details>

> 第三十五条　志愿服务组织未按照本条例规定记录志愿服务信息或者出具志愿服务记录证明的，由民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。

[第 35 条 · 志愿服务记录和证明的逾期处理 · 查看 Lean 形式化](宁夏回族自治区志愿服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务记录和证明的逾期处理。未依规定记录服务信息或者出具记录证明，由民政部门警告并责令限期改正。逾期未改正时责令限期停止活动，并可通报。 -/
def volunteerRecordEnforcement (recordOmitted certificateOmitted overdueUncorrected : Bool) :
    Bool × Bool × Bool :=
  let requiresCorrection := recordOmitted || certificateOmitted
  let stopForPeriod := requiresCorrection && overdueUncorrected
  (requiresCorrection, stopForPeriod, stopForPeriod)

theorem overdue_record_omission (certificateOmitted : Bool) :
    volunteerRecordEnforcement true certificateOmitted true = (true, true, true) := by
  simp [volunteerRecordEnforcement]

example : volunteerRecordEnforcement false true false = (true, false, false) := by decide
example : volunteerRecordEnforcement false false true = (false, false, false) := by decide
```

</details>

### [宁夏回族自治区慈善条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add)

索引公布日 2025-09-29，施行日 2025-11-01。

> 第十九条　慈善组织开展公开募捐活动，应当依法制定募捐方案，并在开展公开募捐活动十日前将募捐方案报送民政部门备案。对备案材料齐全的，民政部门予以备案并向社会公开；备案材料不齐全的，应当自收到备案材料之日起五日内一次性书面告知需要补交的材料，慈善组织应当自收到书面告知之日起五日内提交补交材料。
> 慈善组织开展的每一项公开募捐活动应当单独备案，不得合并备案，不得用同一个公开募捐备案编号开展多项公开募捐活动。

[第 19 条 · 第一款关于公开募捐备案及补交的期限 · 查看 Lean 形式化](宁夏回族自治区慈善条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款关于公开募捐备案及补交的期限。方案应于活动十日前报送。材料不齐全时，民政部门应在收件后五日内一次性书面通知，慈善组织应在收通知后五日内补交。以自然数表示各阶段经过日数。 -/
def timelyPublicFundraisingFiling (daysBeforeStart : Nat) : Prop :=
  10 ≤ daysBeforeStart

def timelyIncompleteFilingResponse (daysToNotice daysToSupplement : Nat)
    (singleWrittenNotice : Bool) : Prop :=
  daysToNotice ≤ 5 ∧ daysToSupplement ≤ 5 ∧ singleWrittenNotice = true

theorem supplementIntervalAtMostTen {daysToNotice daysToSupplement : Nat}
    {singleWrittenNotice : Bool}
    (h : timelyIncompleteFilingResponse daysToNotice daysToSupplement singleWrittenNotice) :
    daysToNotice + daysToSupplement ≤ 10 := by
  exact Nat.add_le_add h.1 h.2.1

example : timelyPublicFundraisingFiling 10 ∧ timelyIncompleteFilingResponse 5 5 true := by
  unfold timelyPublicFundraisingFiling timelyIncompleteFilingResponse
  decide

example : ¬ timelyIncompleteFilingResponse 6 4 true := by
  unfold timelyIncompleteFilingResponse
  decide
```

</details>

> 第三十六条　慈善组织受委托对社区慈善项目进行管理的，应当在慈善项目设立三十日内通过国家统一的慈善信息平台将项目名称、设立时间、存续情况、业务范围等进行公开。
> 慈善组织为社区慈善项目开展公开募捐活动，应当依法进行公开募捐活动备案和信息公开。

[第 36 条 · 第一款关于受委托管理的社区慈善项目公开 · 查看 Lean 形式化](宁夏回族自治区慈善条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款关于受委托管理的社区慈善项目公开。慈善组织受委托管理社区慈善项目时，项目设立后三十日内通过国家统一慈善信息平台公开项目名称、设立时间、存续情况和业务范围。 -/
def delegatedProjectDisclosure (elapsedDays : Nat)
    (onNationalPlatform namePublished establishmentTimePublished statusPublished
      scopePublished : Bool) : Prop :=
  elapsedDays ≤ 30 ∧ onNationalPlatform = true ∧ namePublished = true ∧
    establishmentTimePublished = true ∧ statusPublished = true ∧ scopePublished = true

theorem disclosureOnDayThirtyOneIsLate (onPlatform name time status scope : Bool) :
    ¬ delegatedProjectDisclosure 31 onPlatform name time status scope := by
  intro h
  exact (by decide : ¬ (31 : Nat) ≤ 30) h.1

example : delegatedProjectDisclosure 30 true true true true true := by
  unfold delegatedProjectDisclosure
  decide

example : ¬ delegatedProjectDisclosure 20 true true true false true := by
  unfold delegatedProjectDisclosure
  decide
```

</details>

### [宁夏回族自治区技术市场管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289)

索引公布日 2019-03-26，施行日 2019-03-26。

> 第十七条　技术合同的研究开发方、转让方、顾问方和服务方应当自合同成立之日起30日内，向所在地的技术市场主管部门申请认定登记。
> 从区外引进技术，技术受让方应当自合同成立之日起30日内，向所在地技术市场主管部门备案。

[第 17 条 · 合同认定登记与备案 · 查看 Lean 形式化](宁夏回族自治区技术市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合同认定登记与备案。研究开发方、转让方、顾问方和服务方申请认定登记，区外引进技术的受让方办理备案。两项手续均以合同成立后30日为期限，并向所在地技术市场主管部门办理。 -/
inductive ContractParty17 where
  | developer | transferor | consultant | serviceProvider | transferee | other

def registrationRequired17 : ContractParty17 → Bool
  | .developer | .transferor | .consultant | .serviceProvider => true
  | _ => false

def filingRequired17 (party : ContractParty17) (introducedFromOutside : Bool) : Bool :=
  match party with
  | .transferee => introducedFromOutside
  | _ => false

def timelyLocalSubmission17 (daysSinceFormation : Nat) (toLocalAuthority : Bool) : Bool :=
  toLocalAuthority && decide (daysSinceFormation ≤ 30)

theorem outsideTransfereeFilingOnDayThirty :
    filingRequired17 .transferee true && timelyLocalSubmission17 30 true = true := by decide

example : registrationRequired17 .consultant && timelyLocalSubmission17 12 true = true := by decide
example : filingRequired17 .transferee true && timelyLocalSubmission17 31 true = false := by decide
example : timelyLocalSubmission17 10 false = false := by decide
```

</details>

> 第二十条　当事人对技术市场主管部门的认定结论有异议的，可以在收到认定结论之日起15日内，按行政复议程序申请复议。

[第 20 条 · 行政复议申请 · 查看 Lean 形式化](宁夏回族自治区技术市场管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政复议申请。当事人对主管部门的认定结论有异议的，可以在收到结论后15日内按行政复议程序申请复议。 -/
def mayApplyForReview20
    (isParty disputesFinding followsReviewProcedure : Bool) (daysSinceReceipt : Nat) : Bool :=
  isParty && disputesFinding && followsReviewProcedure && decide (daysSinceReceipt ≤ 15)

theorem reviewApplicationDeadline :
    mayApplyForReview20 true true true 15 = true ∧
    mayApplyForReview20 true true true 16 = false := by decide

example : mayApplyForReview20 true true true 8 = true := by decide
example : mayApplyForReview20 true true false 8 = false := by decide
```

</details>

### [宁夏回族自治区抗旱防汛条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27)

索引公布日 2011-09-18，施行日 2011-11-01。

> 第七条　县级以上人民政府应当将抗旱防汛工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并在城市维护建设税中安排一定比例的资金，用于城市防洪排涝和水源工程建设。

[第 7 条 · 县级以上人民政府的规划、预算和资金安排 · 查看 Lean 形式化](宁夏回族自治区抗旱防汛条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的规划、预算和资金安排。将纳入发展规划、列入本级财政预算以及按规定用途安排城市维护建设税资金视为三项并行要求。 -/
def Article7FundingComplete
    (inDevelopmentPlan inLocalBudget earmarkedMaintenanceTax : Bool) : Prop :=
  inDevelopmentPlan = true ∧ inLocalBudget = true ∧ earmarkedMaintenanceTax = true

theorem article7_budget_required {p b t : Bool}
    (h : Article7FundingComplete p b t) : b = true :=
  h.2.1

example : Article7FundingComplete true true true := by
  unfold Article7FundingComplete
  decide

example : ¬ Article7FundingComplete true false true := by
  unfold Article7FundingComplete
  decide
```

</details>

> 第十八条　县级以上人民政府抗旱防汛指挥机构应当组织编制本行政区域的抗旱防汛应急预案，经上一级抗旱防汛指挥机构审查同意，报本级人民政府批准后实施。

[第 18 条 · 县级以上抗旱防汛指挥机构的预案审批程序 · 查看 Lean 形式化](宁夏回族自治区抗旱防汛条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上抗旱防汛指挥机构的预案审批程序。拟实施的应急预案由指挥机构组织编制，先经上一级指挥机构审查同意，再报本级政府批准。 -/
def Article18PlanProcedureComplete
    (organizedDraft superiorAssent localApproval approvalAfterAssent : Bool) : Prop :=
  organizedDraft = true ∧ superiorAssent = true ∧ localApproval = true ∧
    approvalAfterAssent = true

theorem article18_superior_review_required {d a o : Bool} :
    ¬ Article18PlanProcedureComplete d false a o :=
  fun h => Bool.noConfusion h.2.1

example : Article18PlanProcedureComplete true true true true := by
  unfold Article18PlanProcedureComplete
  decide

example : ¬ Article18PlanProcedureComplete true true true false := by
  unfold Article18PlanProcedureComplete
  decide
```

</details>

### [宁夏回族自治区收费公路管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7)

索引公布日 2006-09-27。

> 第十六条　政府还贷公路车辆通行费收入应当纳入自治区财政专户，严格实行收支两条线管理，除必要的收费公路管理、养护费用从财政部门批准的车辆通行费预算中列支外，全部用于偿还贷款和集资款本息，不得挪作他用。
> 政府还贷公路的附属设施（含广告、加油站、光缆、服务区等）管理的收入，实行收支两条线，纳入自治区财政专户，全部用于偿还贷款本息，不得挪作他用。

[第 16 条 · 政府还贷公路收入的列支用途 · 查看 Lean 形式化](宁夏回族自治区收费公路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府还贷公路收入的列支用途。通行费收入可用于还款及财政核准预算中的必要管理养护，附属设施收入全部用于偿还贷款本息。 -/
inductive RevenueSource where
  | toll | ancillary

inductive RevenueUse where
  | loanDebt | raisedFundsDebt | managementOrMaintenance | other

def permittedRevenueUse (source : RevenueSource) (use : RevenueUse)
    (necessary budgetApproved : Bool) : Bool :=
  match source, use with
  | _, .loanDebt => true
  | .toll, .raisedFundsDebt => true
  | .toll, .managementOrMaintenance => necessary && budgetApproved
  | _, _ => false

theorem ancillaryRevenueLoanOnly (use : RevenueUse) (necessary budgetApproved : Bool) :
    permittedRevenueUse .ancillary use necessary budgetApproved = true ↔
      use = .loanDebt := by
  cases use <;> simp [permittedRevenueUse]

example : permittedRevenueUse .toll .managementOrMaintenance true true = true := rfl
example : permittedRevenueUse .toll .managementOrMaintenance true false = false := rfl
```

</details>

> 第十七条　政府还贷公路的收费期限，最长不得超过二十年；经营性公路的收费期限，最长不得超过三十年。

[第 17 条 · 收费期限上限 · 查看 Lean 形式化](宁夏回族自治区收费公路管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费期限上限。政府还贷公路最长收费二十年，经营性公路最长收费三十年。 -/
inductive TollRoadKind where
  | governmentRepayment | commercial

def withinTollTermLimit (kind : TollRoadKind) (years : Nat) : Prop :=
  years ≤ (match kind with
    | .governmentRepayment => 20
    | .commercial => 30)

theorem commercialOnlyTermRange (years : Nat) (overTwenty : 20 < years)
    (atMostThirty : years ≤ 30) :
    withinTollTermLimit .commercial years ∧ ¬ withinTollTermLimit .governmentRepayment years :=
  ⟨atMostThirty, Nat.not_le_of_gt overTwenty⟩

example : withinTollTermLimit .governmentRepayment 20 := by unfold withinTollTermLimit; decide
example : ¬ withinTollTermLimit .commercial 31 := by unfold withinTollTermLimit; decide
```

</details>

### [宁夏回族自治区政府非税收入管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7)

索引公布日 2014-07-23，施行日 2014-09-01。

> 第九条　执收单位依法委托其他单位征收的，应当将委托事项报自治区财政部门备案。
> 执收单位应当监督受委托单位的征收行为，并对征收行为的后果承担法律责任；受委托单位应当在委托范围内以执收单位的名义征收非税收入，不得转委托。

[第 9 条 · 受委托单位征收 · 查看 Lean 形式化](宁夏回族自治区政府非税收入管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受委托单位征收。征收须在委托范围内，以执收单位名义实施，且不得转委托。 -/
def delegatedCollection (withinScope inCollectorName subdelegates : Bool) : Prop :=
  (withinScope && inCollectorName && !subdelegates) = true

theorem delegatedCollection_noSubdelegation (withinScope inCollectorName subdelegates : Bool)
    (h : delegatedCollection withinScope inCollectorName subdelegates) :
    subdelegates = false := by
  cases withinScope <;> cases inCollectorName <;> cases subdelegates <;> simp [delegatedCollection] at h ⊢

example : delegatedCollection true true false := by simp [delegatedCollection]
example : ¬ delegatedCollection true true true := by simp [delegatedCollection]
```

</details>

> 第十八条　非税收入应当直接缴入国库，或者通过财政汇缴结算账户按照规定期限划转国库。国家和自治区规定缴入财政专户的除外。
> 任何单位和个人不得隐瞒、截留、滞留、挤占、坐支、挪用、私分或者变相私分非税收入资金。

[第 18 条 · 非税收入缴库路径 · 查看 Lean 形式化](宁夏回族自治区政府非税收入管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非税收入缴库路径。依法缴入财政专户的属于缴库规则的例外，其他收入须直接缴库或经财政汇缴结算账户按期划转。 -/
def treasuryRoute (specialAccountException directDeposit timelySettlementTransfer : Bool) : Prop :=
  (specialAccountException || directDeposit || timelySettlementTransfer) = true

theorem treasuryRoute_requiresTimelyTransfer (timelySettlementTransfer : Bool)
    (h : treasuryRoute false false timelySettlementTransfer) :
    timelySettlementTransfer = true := by
  simpa [treasuryRoute] using h

example : treasuryRoute true false false := by simp [treasuryRoute]
example : ¬ treasuryRoute false false false := by simp [treasuryRoute]
```

</details>

### [宁夏回族自治区教育督导条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9)

索引公布日 2004-07-29。

> 第八条　教育督导人员应当具备下列条件：
> （一）坚持党的基本路线，热爱社会主义教育事业；
> （二）熟悉教育法律、法规和方针、政策，有较高的理论水平和实际工作能力；
> （三）具有大学本科以上学历或者高级专业技术职务，有七年以上教育工作经历；
> （四）坚持原则、作风正派、办事公道、身体健康。

[第 8 条 · 教育督导人员任职条件 · 查看 Lean 形式化](宁夏回族自治区教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育督导人员任职条件。任职条件包括政治与职业要求、专业能力、学历或职务、工作经历及品行健康。 -/
def supervisorEligible (politicalAndProfessionalCommitment legalPolicyKnowledge
    theoryAndPractice bachelorOrAbove seniorTechnicalPosition
    integrityFairnessAndHealth : Bool) (educationYears : Nat) : Bool :=
  politicalAndProfessionalCommitment && legalPolicyKnowledge && theoryAndPractice &&
    (bachelorOrAbove || seniorTechnicalPosition) &&
    integrityFairnessAndHealth && decide (7 ≤ educationYears)

theorem eligibilityFailsBelowSevenYears (educationYears : Nat)
    (h : educationYears < 7) :
    supervisorEligible true true true true true true educationYears = false := by
  simp [supervisorEligible, Nat.not_le_of_gt h]

example : supervisorEligible true true true false true true 7 = true := by decide
example : supervisorEligible true true true false false true 10 = false := by decide
```

</details>

> 第二十条　被督导单位应当自收到督导结论之日起30日内，将整改措施和整改情况书面报告教育督导机构。
> 被督导单位对督导结论有异议的，可以自收到督导结论之日起15日内，向作出督导结论的教育督导机构或者上一级教育督导机构提出申诉。教育督导机构应当自收到申诉之日起30日内，作出答复，并通知被督导单位。

[第 20 条 · 督导结论的整改报告和申诉 · 查看 Lean 形式化](宁夏回族自治区教育督导条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 督导结论的整改报告和申诉。整改书面报告须在收到结论后三十日内提交督导机构。对结论有异议时，可在十五日内向作出结论的机构或其上一级机构申诉。收到申诉的机构须在三十日内答复并通知。 -/
def rectificationReportTimely (daysSinceReceipt : Nat)
    (writtenToSupervisionAgency includesMeasures includesStatus : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 30) && writtenToSupervisionAgency &&
    includesMeasures && includesStatus

def supervisionAppealTimely (daysSinceReceipt : Nat)
    (disagrees toIssuingAgency toNextHigherAgency : Bool) : Bool :=
  disagrees && (toIssuingAgency || toNextHigherAgency) &&
    decide (daysSinceReceipt ≤ 15)

def supervisionAppealReplyTimely (daysSinceAppealReceipt : Nat)
    (replyMade supervisedUnitNotified : Bool) : Bool :=
  decide (daysSinceAppealReceipt ≤ 30) && replyMade && supervisedUnitNotified

theorem daySixteenReportButNoAppeal :
    rectificationReportTimely 16 true true true = true ∧
    supervisionAppealTimely 16 true true false = false := by decide

example : supervisionAppealTimely 15 true false true = true := by decide
example : rectificationReportTimely 30 true false true = false := by decide
example : supervisionAppealReplyTimely 30 true true = true := by decide
example : supervisionAppealReplyTimely 31 true true = false := by decide
```

</details>

### [宁夏回族自治区散装水泥促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983)

索引公布日 2013-11-27，施行日 2014-01-01。

> 第十条　新建、扩建、改建水泥生产项目，应当按照散装水泥发放能力不低于百分之七十的标准进行设计和建设。

[第 10 条 · 水泥生产项目设计与建设 · 查看 Lean 形式化](宁夏回族自治区散装水泥促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水泥生产项目设计与建设。对新建、扩建和改建项目分别检查散装水泥发放能力下限。 -/
inductive CementProjectKind where
  | newBuild | expansion | renovation | other

def meetsDispatchStandard (kind : CementProjectKind) (dispatchPercent : Nat) : Prop :=
  match kind with
  | .newBuild | .expansion | .renovation => 70 ≤ dispatchPercent
  | .other => True

theorem below_threshold_fails (kind : CementProjectKind) (dispatchPercent : Nat)
    (covered : kind ≠ .other) (below : dispatchPercent < 70) :
    ¬ meetsDispatchStandard kind dispatchPercent := by
  cases kind with
  | newBuild => exact Nat.not_le_of_lt below
  | expansion => exact Nat.not_le_of_lt below
  | renovation => exact Nat.not_le_of_lt below
  | other => exact False.elim (covered rfl)

example : meetsDispatchStandard .expansion 70 := by unfold meetsDispatchStandard; decide
example : ¬ meetsDispatchStandard .renovation 69 := by unfold meetsDispatchStandard; decide
```

</details>

> 第十六条　违反本条例第十一条规定，预拌混凝土和预拌砂浆生产企业使用袋装水泥进行生产的，由县级以上人民政府散装水泥主管部门责令限期改正；逾期不改正的，按照使用袋装水泥量处以每吨一百元罚款。

[第 16 条 · 预拌混凝土和预拌砂浆生产企业违规使用袋装水泥 · 查看 Lean 形式化](宁夏回族自治区散装水泥促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预拌混凝土和预拌砂浆生产企业违规使用袋装水泥。按违规、逾期未改正两个条件区分限期改正和罚款，金额按整吨用量计算。 -/
def cementEnforcement (coveredProducer usedBagged overdueUncorrected : Bool)
    (baggedTonnes : Nat) : Bool × Option Nat :=
  let violation := coveredProducer && usedBagged
  (violation, if violation && overdueUncorrected then some (100 * baggedTonnes) else none)

theorem timely_correction_avoids_fine (baggedTonnes : Nat) :
    cementEnforcement true true false baggedTonnes = (true, none) := rfl

example : cementEnforcement true true true 6 = (true, some 600) := rfl
example : cementEnforcement true false true 6 = (false, none) := rfl
```

</details>

### [宁夏回族自治区数据条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373)

索引公布日 2025-11-21，施行日 2026-01-01。

> 第十二条　自治区建立健全公共数据资源登记制度。
> 自治区、设区的市人民政府数据主管部门负责公共数据资源登记管理，对公共数据资源登记机构进行监督。公共数据资源登记机构由自治区、设区的市人民政府确定。
> 公共管理和公共服务机构应当对纳入授权运营范围的公共数据资源进行登记。鼓励对未纳入授权运营范围的公共数据资源进行登记。

[第 12 条 · 第三款授权运营公共数据资源登记 · 查看 Lean 形式化](宁夏回族自治区数据条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款授权运营公共数据资源登记。公共管理和公共服务机构对纳入授权运营范围的公共数据资源承担登记义务。 -/
def publicDataRegistrationRequired
    (publicManagementOrService publicResource withinAuthorizedOperation : Bool) : Bool :=
  publicManagementOrService && publicResource && withinAuthorizedOperation

theorem authorizedPublicDataRequiresRegistration :
    publicDataRegistrationRequired true true true = true ∧
    publicDataRegistrationRequired true true false = false := by decide

example : publicDataRegistrationRequired true true true = true := by decide
example : publicDataRegistrationRequired false true true = false := by decide
```

</details>

> 第十七条　鼓励个人汇聚来源于多个途径的本人个人信息相关数据，在依法保障安全的前提下，通过授权使用等方式依法参与数据创新应用，实现个人信息相关数据的价值。
> 处理敏感个人信息应当取得个人的单独同意；法律、行政法规规定处理敏感个人信息应当取得书面同意的，从其规定。
> 个人请求查阅、复制其个人信息的，个人信息处理者应当及时提供。法律、行政法规另有规定的除外。

[第 17 条 · 第三款查阅、复制个人信息 · 查看 Lean 形式化](宁夏回族自治区数据条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款查阅、复制个人信息。本人要求查阅或复制其个人信息时，处理者应及时提供，法律、行政法规另有规定的情形除外。 -/
def mustProvidePersonalInformation
    (ownInformation requestsAccess requestsCopy statutoryException : Bool) : Bool :=
  ownInformation && (requestsAccess || requestsCopy) && !statutoryException

theorem personalCopyRequestSubjectToException (requestsAccess statutoryException : Bool) :
    mustProvidePersonalInformation true requestsAccess true statutoryException =
      !statutoryException := by
  cases requestsAccess <;> cases statutoryException <;> decide

example : mustProvidePersonalInformation true true false false = true := by decide
example : mustProvidePersonalInformation true false true true = false := by decide
```

</details>

### [宁夏回族自治区旅游条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa)

索引公布日 2020-11-25，施行日 2020-11-25。

> 第三十二条　利用公共资源建设的旅游景区的门票实行政府定价或者政府指导价，严格控制价格上涨；已收回投资成本的，应当相应降低价格或者取消收费。

[第 32 条 · 公共资源建设景区的门票价格 · 查看 Lean 形式化](宁夏回族自治区旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共资源建设景区的门票价格。公共资源建设景区适用政府定价或政府指导价，收回投资成本后还应降价或者免收费。 -/
def ticketPricingRequirements
    (governmentPrice governmentGuidedPrice investmentRecovered
      priceReduced feeWaived : Bool) : Bool :=
  (governmentPrice || governmentGuidedPrice) &&
    (!investmentRecovered || priceReduced || feeWaived)

theorem recovered_cost_requires_price_relief
    (governmentPrice governmentGuidedPrice priceReduced feeWaived : Bool) :
    ticketPricingRequirements governmentPrice governmentGuidedPrice true priceReduced feeWaived =
      ((governmentPrice || governmentGuidedPrice) && (priceReduced || feeWaived)) := by
  simp [ticketPricingRequirements]

example : ticketPricingRequirements false true true false true = true := by decide
example : ticketPricingRequirements true false true false false = false := by decide
```

</details>

> 第四十二条　县级以上人民政府应当完善旅游投诉机制，指定或者设立统一的旅游投诉受理机构，公布旅游投诉受理地点、电话、网络地址等信息，受理投诉。
> 文化和旅游主管部门和有关部门接到旅游投诉后，应当当即作出处理。不能当即处理，属于本部门职责范围的，应当自接到投诉之日起四十日内作出处理；属于其他部门的，应当在三个工作日内移交有关部门处理，并告知投诉者。旅游投诉受理机构、受移交部门之间不得相互推诿。

[第 42 条 · 不能当即处理的旅游投诉 · 查看 Lean 形式化](宁夏回族自治区旅游条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不能当即处理的旅游投诉。属于本部门职责的，自接到投诉起四十日内处理。属于其他部门职责的，三个工作日内移交，并告知投诉者。 -/
def delayedComplaintRequirements (withinJurisdiction : Bool)
    (handledInDays transferredInWorkingDays : Option Nat) (complainantNotified : Bool) :
    Prop :=
  if withinJurisdiction then
    ∃ days : Nat, handledInDays = some days ∧ days ≤ 40
  else
    (∃ days : Nat, transferredInWorkingDays = some days ∧ days ≤ 3) ∧
      complainantNotified = true

theorem outside_jurisdiction_requires_transfer_and_notice
    (handledInDays transferredInWorkingDays : Option Nat) (complainantNotified : Bool) :
    delayedComplaintRequirements false handledInDays transferredInWorkingDays complainantNotified ↔
      (∃ days : Nat, transferredInWorkingDays = some days ∧ days ≤ 3) ∧
        complainantNotified = true := by
  simp [delayedComplaintRequirements]

example : delayedComplaintRequirements false none (some 3) true := by
  exact ⟨⟨3, rfl, by decide⟩, rfl⟩

example : ¬ delayedComplaintRequirements false none (some 3) false := by
  intro h
  exact Bool.noConfusion h.2
```

</details>

### [宁夏回族自治区机动车和非道路移动机械排放污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第八条　县级以上人民政府应当依照国家鼓励政策，在本行政区域内推广使用节能环保型和新能源机动车、非道路移动机械。
> 国家机关和其他使用财政性资金的公共机构应当优先采购新能源机动车和非道路移动机械。

[第 8 条 · 公共机构采购 · 查看 Lean 形式化](宁夏回族自治区机动车和非道路移动机械排放污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共机构采购。国家机关和其他使用财政性资金的公共机构应优先采购新能源机动车及非道路移动机械。 -/
def purchasePriority (stateBody publicBody fiscalFunds motorVehicle mobileMachine : Bool) : Prop :=
  (stateBody = true ∨ (publicBody = true ∧ fiscalFunds = true)) ∧
    (motorVehicle = true ∨ mobileMachine = true)
theorem priorityAppliesIff (stateBody publicBody fiscalFunds motorVehicle mobileMachine : Bool) :
    purchasePriority stateBody publicBody fiscalFunds motorVehicle mobileMachine ↔
      (stateBody = true ∧ (motorVehicle = true ∨ mobileMachine = true)) ∨
      ((publicBody = true ∧ fiscalFunds = true) ∧ (motorVehicle = true ∨ mobileMachine = true)) := by
  constructor
  · rintro ⟨agency | funded, equipment⟩
    · exact Or.inl ⟨agency, equipment⟩
    · exact Or.inr ⟨funded, equipment⟩
  · rintro (⟨agency, equipment⟩ | ⟨funded, equipment⟩)
    · exact ⟨Or.inl agency, equipment⟩
    · exact ⟨Or.inr funded, equipment⟩
example : purchasePriority false true true false true := by unfold purchasePriority; decide
example : ¬ purchasePriority false true false true false := by unfold purchasePriority; decide
```

</details>

> 第十八条　县级以上人民政府可以根据大气环境质量状况，划定高排放非道路移动机械禁止使用区域；划定时应当公开征求公众意见，并在实施三十日之前向社会公告。

[第 18 条 · 划定禁用区的程序 · 查看 Lean 形式化](宁夏回族自治区机动车和非道路移动机械排放污染防治条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定禁用区的程序。县级以上人民政府划定高排放非道路移动机械禁用区时公开征求意见，且至少提前三十日向社会公告。 -/
def designationProcedure (publicConsultation : Bool) (noticeDay effectiveDay : Nat) : Prop :=
  publicConsultation = true ∧ noticeDay + 30 ≤ effectiveDay
theorem lateNoticeInsufficient (consulted : Bool) (noticeDay effectiveDay : Nat)
    (late : effectiveDay < noticeDay + 30) :
    ¬ designationProcedure consulted noticeDay effectiveDay :=
  fun compliance => Nat.not_le_of_lt late compliance.2
example : designationProcedure true 10 40 := by unfold designationProcedure; decide
example : ¬ designationProcedure true 10 39 := by unfold designationProcedure; decide
example : ¬ designationProcedure false 10 50 := by unfold designationProcedure; decide
```

</details>

### [宁夏回族自治区村民委员会选举办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d)

索引公布日 2019-03-26，施行日 2019-03-26。

> 第二十三条　村民委员会成员实行差额选举。村民委员会主任、副主任正式候选人名额应当分别比应选名额多一人；委员正式候选人名额应当比应选名额多一至二人。

[第 23 条 · 差额选举正式候选人名额 · 查看 Lean 形式化](宁夏回族自治区村民委员会选举办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 差额选举正式候选人名额。主任、副主任分别多一人，委员多一至二人。 -/
def candidateCountsValid (director deputy members directorCandidates deputyCandidates memberCandidates : Nat) : Prop :=
  directorCandidates = director + 1 ∧ deputyCandidates = deputy + 1 ∧
  (memberCandidates = members + 1 ∨ memberCandidates = members + 2)

theorem twoExtraMembersAllowed (director deputy members : Nat) :
    candidateCountsValid director deputy members (director + 1) (deputy + 1) (members + 2) :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : candidateCountsValid 1 1 3 2 2 5 := by unfold candidateCountsValid; decide
example : ¬ candidateCountsValid 1 1 3 2 2 6 := by unfold candidateCountsValid; decide
```

</details>

> 第三十条　收回选票等于或者少于发出选票数的，选举有效；收回选票数多于发出选票数的选举无效。
> 每一选票所选的人数，等于或者少于应选人数的有效，多于应选人数的无效。选票书写模糊无法辩认的部分或者不按规定填写的部分无效。选举工作人员对选票有争议的，应当提交村民选举委员会认定。
> 有效票、无效票，都应计算为参加投票的村民人数。

[第 30 条 · 回收选票总数与发出总数 · 查看 Lean 形式化](宁夏回族自治区村民委员会选举办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 回收选票总数与发出总数。回收数超过发出数时，为计数超额导致的选举无效。 -/
def returnCountValid (issued returned : Nat) : Prop :=
  returned ≤ issued

def selectionCountValid (seats selected : Nat) : Prop :=
  selected ≤ seats

theorem overReturnFailsCountCheck (issued returned : Nat) (h : issued < returned) :
    ¬ returnCountValid issued returned :=
  Nat.not_le.mpr h

example : returnCountValid 85 85 ∧ selectionCountValid 3 3 := by
  unfold returnCountValid selectionCountValid
  decide
example : ¬ returnCountValid 85 86 ∧ selectionCountValid 3 2 := by
  unfold returnCountValid selectionCountValid
  decide
```

</details>

### [宁夏回族自治区枸杞产业促进条例](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493)

索引公布日 2022-06-02，施行日 2022-07-01。

> 第十八条　自治区人民政府应当将通过自治区级鉴定的枸杞生产、加工机械设备纳入农机具购置补贴范围。
> 对购买纳入农机具购置补贴范围的枸杞生产、加工机械设备的生产经营者，按照有关规定给予补贴优惠。

[第 18 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区枸杞产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。生产经营者购买纳入农机具购置补贴范围的枸杞生产或加工机械设备，并符合有关规定时，给予补贴优惠。 -/
def qualifiesForEquipmentSubsidy
    (isOperator isGojiEquipment listed purchased meetsOtherRules : Bool) : Prop :=
  isOperator = true ∧ isGojiEquipment = true ∧ listed = true ∧
    purchased = true ∧ meetsOtherRules = true

theorem purchaseRequiredForSubsidy {operator equipment listed purchased other : Bool}
    (h : qualifiesForEquipmentSubsidy operator equipment listed purchased other) :
    purchased = true := h.2.2.2.1

example : qualifiesForEquipmentSubsidy true true true true true := by
  unfold qualifiesForEquipmentSubsidy
  decide

example : ¬ qualifiesForEquipmentSubsidy true true true false true := by
  unfold qualifiesForEquipmentSubsidy
  decide
```

</details>

> 第四十八条　违反本条例规定，未执行枸杞种植信息登记备案制度或者进货检查验收、出厂检验、批发销售记录制度的，由县级以上人民政府林业草原（枸杞）管理部门或者市场监督管理部门依据职权责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业。

[第 48 条 · 罚款条件及金额 · 查看 Lean 形式化](宁夏回族自治区枸杞产业促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款条件及金额。违反所列登记或记录制度且拒不改正的，罚款五千元以上五万元以下。 -/
def qualifiesForRecordkeepingFine
    (violatedRecordkeeping refusedCorrection : Bool) (amount : Nat) : Prop :=
  violatedRecordkeeping = true ∧ refusedCorrection = true ∧
    5000 ≤ amount ∧ amount ≤ 50000

theorem noFineAfterCorrection (violated : Bool) (amount : Nat) :
    ¬ qualifiesForRecordkeepingFine violated false amount := by
  intro h
  cases h.2.1

example : qualifiesForRecordkeepingFine true true 5000 := by
  unfold qualifiesForRecordkeepingFine
  decide

example : ¬ qualifiesForRecordkeepingFine true true 50001 := by
  unfold qualifiesForRecordkeepingFine
  decide
```

</details>

### [宁夏回族自治区档案条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129)

索引公布日 2024-09-26，施行日 2025-01-01。

> 第二十八条　档案馆应当明确档案利用的条件、方式、范围和程序等，在档案利用接待场所和官方网站公布相关信息，强化服务功能，创新服务形式，多途径、多渠道、全方位推进档案利用服务线上线下融合。
> 档案馆提供社会利用的档案，应当逐步实现以复制件代替原件。数字、微缩以及其他复制形式的档案复制件，载有档案保管单位签章标识的，具有与原件同等的效力。

[第 28 条 · 第二款档案复制件效力 · 查看 Lean 形式化](宁夏回族自治区档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款档案复制件效力。具有档案保管单位签章标识的复制件，与原件具有同等效力。 -/
def hasOriginalForce (archiveCopy custodianSeal : Bool) : Bool :=
  archiveCopy && custodianSeal

theorem archiveCopyWithCustodianSealQualifies :
    hasOriginalForce true true = true := by decide

example : hasOriginalForce true false = false := by decide
example : hasOriginalForce false true = false := by decide
```

</details>

> 第三十一条　单位和个人持有身份证、护照、介绍信等合法证明，可以利用已经开放的档案。
> 档案馆不按规定开放利用档案的，单位和个人可以向档案主管部门投诉，接到投诉的档案主管部门应当依法开展调查处理，及时将处理结果告知投诉人。

[第 31 条 · 第一款已开放档案利用 · 查看 Lean 形式化](宁夏回族自治区档案条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款已开放档案利用。单位和个人持有合法证明时，可以利用已经开放的档案。 -/
def mayUseOpenArchive (hasLawfulProof archiveOpen : Bool) : Bool :=
  hasLawfulProof && archiveOpen

theorem closedArchiveFailsOpenAccessRule (hasLawfulProof : Bool) :
    mayUseOpenArchive hasLawfulProof false = false := by
  cases hasLawfulProof <;> decide

example : mayUseOpenArchive true true = true := by decide
example : mayUseOpenArchive false true = false := by decide
```

</details>

### [宁夏回族自治区民族团结进步促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a)

索引公布日 2026-05-22，施行日 2026-09-01。

> 第三十九条　县级以上人民政府应当将铸牢中华民族共同体意识、促进民族团结进步工作纳入国民经济和社会发展规划及年度计划，并将相关工作经费列入本级财政预算。

[第 39 条 · 县级以上人民政府的规划、年度计划和预算义务 · 查看 Lean 形式化](宁夏回族自治区民族团结进步促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的规划、年度计划和预算义务。相关工作纳入国民经济和社会发展规划及年度计划，工作经费列入本级财政预算。 -/
def workInclusionCompliant (countyOrAbove inDevelopmentPlan inAnnualPlan inOwnBudget : Bool) : Bool :=
  !countyOrAbove || (inDevelopmentPlan && inAnnualPlan && inOwnBudget)

theorem inclusion_requires_all_three (development annual budget : Bool) :
    workInclusionCompliant true development annual budget = true ↔
      development = true ∧ annual = true ∧ budget = true := by
  cases development <;> cases annual <;> cases budget <;> decide

example : workInclusionCompliant true true true true = true := by decide
example : workInclusionCompliant true true true false = false := by decide
```

</details>

> 第四十五条　机场、车站、医院、商场、宾馆、旅游景区等公共服务场所应当将铸牢中华民族共同体意识融入自律规范、规章制度，向各族群众提供同等服务。

[第 45 条 · 公共服务场所的同等服务义务 · 查看 Lean 形式化](宁夏回族自治区民族团结进步促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务场所的同等服务义务。公共服务场所须向各族群众提供同等服务，并将有关要求融入自律规范和规章制度。 -/
def publicVenueCompliant (publicVenue inSelfRegulation inRules equalService : Bool) : Bool :=
  !publicVenue || (inSelfRegulation && inRules && equalService)

theorem venues_require_rules_and_equal_service (selfRegulation rules equalService : Bool) :
    publicVenueCompliant true selfRegulation rules equalService = true ↔
      selfRegulation = true ∧ rules = true ∧ equalService = true := by
  cases selfRegulation <;> cases rules <;> cases equalService <;> decide

example : publicVenueCompliant true true true true = true := by decide
example : publicVenueCompliant true true true false = false := by decide
```

</details>

### [宁夏回族自治区民营经济促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e)

索引公布日 2026-07-31，施行日 2026-11-01。

> 第二十二条　县级以上人民政府及其自然资源主管部门应当完善土地供应机制，根据民营经济组织用地需求，推行工业用地标准地供应，推进长期租赁、先租后让、弹性年期出让等方式供应土地。对新产业新业态实施差别化用地政策，保障产业融合发展的合理用地需求。
> 已取得国有建设用地使用权的工业用地，在符合国土空间规划、不改变用途的前提下，提高土地利用率和增加容积率的，不再增收土地价款。

[第 22 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区民营经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。已取得国有建设用地使用权的工业用地，在符合规划且用途不变的前提下提高土地利用率和增加容积率，适用不再增收土地价款的规定。 -/
def noAdditionalLandPrice (industrial hasRight planConformity sameUse
    increasedUtilization increasedFloorAreaRatio : Bool) : Bool :=
  industrial && hasRight && planConformity && sameUse &&
    increasedUtilization && increasedFloorAreaRatio

theorem industrialLandPriceConditions (industrial hasRight planConformity
    increasedUtilization increasedFloorAreaRatio : Bool) :
    noAdditionalLandPrice industrial hasRight planConformity false
      increasedUtilization increasedFloorAreaRatio = false := by
  simp [noAdditionalLandPrice]

example : noAdditionalLandPrice true true true true true true = true := rfl
example : noAdditionalLandPrice true true true true true false = false := rfl
```

</details>

> 第三十五条　自治区人民政府应当安排促进民营经济发展专项资金，支持民营经济组织发展。设区的市、县级人民政府可以根据实际安排促进民营经济发展专项资金。

[第 35 条 · 专项资金安排 · 查看 Lean 形式化](宁夏回族自治区民营经济促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金安排。自治区人民政府应当安排专项资金，设区的市和县级人民政府可以根据实际安排。 -/
inductive FundingGovernment where
  | autonomousRegion | cityWithDistricts | county

inductive FundingArrangement where
  | required | permittedAccordingToCircumstances
  deriving DecidableEq

def specialFundingArrangement : FundingGovernment → FundingArrangement
  | .autonomousRegion => .required
  | .cityWithDistricts | .county => .permittedAccordingToCircumstances

theorem fundingRuleByLevel :
    specialFundingArrangement .cityWithDistricts = specialFundingArrangement .county := rfl

example : specialFundingArrangement .autonomousRegion = .required := rfl
example : specialFundingArrangement .county ≠ .required := by decide
```

</details>

### [宁夏回族自治区气象条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6)

索引公布日 2020-11-25，施行日 2020-11-25。

> 第十二条　广播、电视、报刊等新闻单位以及声讯服务系统、计算机网络、无线寻呼系统、电子屏幕等媒介，公开向社会播发、刊登和传播气象预报和灾害性天气警报，必须使用当地气象主管机构所属的气象台站直接提供的适时气象信息，并标明发布气象台站的名称和发布时间。通过传播气象信息获得的收益，应当提取一部分支持气象事业的发展。

[第 12 条 · 社会公开传播气象信息 · 查看 Lean 形式化](宁夏回族自治区气象条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会公开传播气象信息。使用当地气象主管机构所属台站直接提供的适时信息，并标明台站名称和发布时间。 -/
def weatherPublicationCompliant
    (localStationDirect timely stationNamed releaseTimeShown : Bool) : Bool :=
  localStationDirect && timely && stationNamed && releaseTimeShown

theorem weatherPublicationRequiresAttribution (direct timely name time : Bool)
    (h : weatherPublicationCompliant direct timely name time = true) :
    name = true ∧ time = true := by
  cases direct <;> cases timely <;> cases name <;> cases time <;>
    simp_all [weatherPublicationCompliant]

example : weatherPublicationCompliant true true true true = true := by decide
example : weatherPublicationCompliant true true true false = false := by decide
```

</details>

> 第十六条　各级气象台站在确保公益性气象无偿服务的前提下，根据用户需要，可以依法开展以下气象科技有偿服务：
> （一）专为用户需要加工制作的专业、专项气象预报、警报，气象情报；
> （二)为诉讼、保险索赔以及为非气象机构气象探测数据提供气象鉴证；
> （三）专为工程项目设计、建设提供气候论证和为大气环境影响评价提供的统计、加工、分析的气象资料；
> （四）气象专用计量器具、设备的检定和维修；
> （五）气象科技培训、咨询，气象科研成果转让。

[第 16 条 · 气象台站有偿服务 · 查看 Lean 形式化](宁夏回族自治区气象条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象台站有偿服务。依法开展列举的有偿服务须保障公益性气象无偿服务，并根据用户需要开展。 -/
def paidWeatherServiceEligible
    (freeServiceProtected userNeedsService listedService lawful : Bool) : Bool :=
  freeServiceProtected && userNeedsService && listedService && lawful

theorem paidWeatherServicePreservesFreeService (freeService demand listed lawful : Bool)
    (h : paidWeatherServiceEligible freeService demand listed lawful = true) :
    freeService = true := by
  cases freeService <;> simp_all [paidWeatherServiceEligible]

example : paidWeatherServiceEligible true true true true = true := by decide
example : paidWeatherServiceEligible false true true true = false := by decide
```

</details>

### [宁夏回族自治区气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc)

索引公布日 2020-11-25，施行日 2020-11-25。

> 第五条　县级以上人民政府应当加强对气象灾害防御工作的领导，建立健全气象灾害防御工作的协调机制，将气象灾害防御工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，并根据经济社会发展和气象灾害防御工作的需要相应加大投入。

[第 5 条 · 第五条的规划、预算与投入要求 · 查看 Lean 形式化](宁夏回族自治区气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条的规划、预算与投入要求。县级以上人民政府须将工作纳入本级规划，经费列入本级预算，并按需要相应加大投入。 -/
def fundingRequirementsMet (inDevelopmentPlan inBudget needsIncrease increased : Bool) : Bool :=
  inDevelopmentPlan && inBudget && (!needsIncrease || increased)

theorem additionalFundingNecessary (increased : Bool) :
    fundingRequirementsMet true true true increased = increased := by
  cases increased <;> decide

example : fundingRequirementsMet true true false false = true := by decide
example : fundingRequirementsMet true true true false = false := by decide
```

</details>

> 第三十六条　当事人对行政处罚决定不服的，可以依法申请复议或者提起行政诉讼；逾期不申请复议，也不提起诉讼，又不履行处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。

[第 36 条 · 第三十六条的法院强制执行申请 · 查看 Lean 形式化](宁夏回族自治区气象灾害防御条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十六条的法院强制执行申请。复议与起诉期限届满而二者均未提出，当事人又未履行处罚决定时，由作出处罚决定的机关申请法院强制执行。 -/
def enforcementApplicationRequired (periodsExpired reconsideration lawsuit performed : Bool) : Bool :=
  periodsExpired && !reconsideration && !lawsuit && !performed

theorem lawsuitPrecludesApplication (expired reconsideration performed : Bool) :
    enforcementApplicationRequired expired reconsideration true performed = false := by
  cases expired <;> cases reconsideration <;> cases performed <;> decide

example : enforcementApplicationRequired true false false false = true := by decide
example : enforcementApplicationRequired true true false false = false := by decide
```

</details>

### [宁夏回族自治区水工程管理条例](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0)

索引公布日 2022-06-02，施行日 2022-06-02。

> 第三十三条　农业灌溉用水实行计划管理。水工程管理机构根据用水申请和可供水量进行总量平衡，编制年度供用水计划，报有管辖权的水行政主管部门批准后实施。
> 用水户年度内用水过程发生变化，确需调整用水指标的，由用水户向有管辖权的水工程管理机构提出申请。
> 水工程管理机构应当与农业用水户签订计划供用水协议，明确双方的责任以及权利、义务。

[第 33 条 · 农业灌溉年度供用水计划及指标调整 · 查看 Lean 形式化](宁夏回族自治区水工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业灌溉年度供用水计划及指标调整。年度计划根据用水申请和可供水量进行总量平衡后编制，经有管辖权的水行政主管部门批准后实施。年度内用水过程变化且确需调整指标时，由用水户提出申请。 -/
def annualPlanReady (balanced compiled approved : Bool) : Bool :=
  balanced && compiled && approved

def adjustmentApplicationRequired (usageChanged adjustmentNeeded : Bool) : Bool :=
  usageChanged && adjustmentNeeded

theorem annualPlanRequiresApproval (balanced compiled : Bool) :
    annualPlanReady balanced compiled false = false := by
  cases balanced <;> cases compiled <;> rfl

example : annualPlanReady true true true = true := rfl
example : annualPlanReady true true false = false := rfl
example : adjustmentApplicationRequired true true = true := rfl
example : adjustmentApplicationRequired true false = false := rfl
```

</details>

> 第三十四条　超计划用水的，应当向水工程管理机构提出超计划用水申请。
> 因水源或气象等原因，水工程管理机构可以变更供水计划，并应当及时告知用水户，报上级主管部门备案。
> 因自然灾害等特殊情况确需变更供水计划的，基层水工程管理组织有权作出减轻灾害的紧急措施。

[第 34 条 · 因水源、气象等原因变更供水计划 · 查看 Lean 形式化](宁夏回族自治区水工程管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因水源、气象等原因变更供水计划。水工程管理机构因水源或气象等原因变更计划时，应及时告知用水户并报上级主管部门备案。 -/
def planChangeProcedure (coveredCause timelyNotice filedAbove : Bool) : Bool :=
  coveredCause && timelyNotice && filedAbove

theorem planChangeRequiresNoticeAndFiling (cause notice filing : Bool)
    (h : planChangeProcedure cause notice filing = true) :
    notice = true ∧ filing = true := by
  cases cause <;> cases notice <;> cases filing <;> simp_all [planChangeProcedure]

example : planChangeProcedure true true true = true := rfl
example : planChangeProcedure true true false = false := rfl
example : planChangeProcedure true false true = false := rfl
```

</details>

### [宁夏回族自治区水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第六条　县级以上人民政府实行水生态环境保护目标责任制和考核评价制度，将水生态环境质量目标完成情况和水污染防治重点工作完成情况，纳入对本级人民政府有关部门和下一级人民政府及其负责人考核评价的内容。考核结果应当向社会公开。

[第 6 条 · 县级以上人民政府的考核评价和结果公开 · 查看 Lean 形式化](宁夏回族自治区水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的考核评价和结果公开。考核须涵盖水生态环境质量目标和重点工作两项完成情况，考核结果须公开。 -/
def waterAssessment (qualityTargetReviewed keyWorkReviewed resultPublished : Bool) : Prop :=
  qualityTargetReviewed = true ∧ keyWorkReviewed = true ∧ resultPublished = true

theorem waterAssessment_iff (qualityTargetReviewed keyWorkReviewed resultPublished : Bool) :
    waterAssessment qualityTargetReviewed keyWorkReviewed resultPublished ↔
      qualityTargetReviewed = true ∧ keyWorkReviewed = true ∧ resultPublished = true := Iff.rfl

example : waterAssessment true true true := by unfold waterAssessment; decide
example : ¬ waterAssessment true true false := by unfold waterAssessment; decide
```

</details>

> 第十条　任何单位和个人都有义务保护水生态环境，并有权对污染损害水生态环境的行为进行检举。接到检举的部门应当依法受理、查处；不属于本部门职责的，应当及时移交有权处理的部门查处。

[第 10 条 · 收到水生态环境检举的部门 · 查看 Lean 形式化](宁夏回族自治区水污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到水生态环境检举的部门。按职责区分依法受理查处和及时移交有权部门两条程序。 -/
def waterReportProcedure (withinJurisdiction locallyAccepted locallyInvestigated timelyReferred : Bool) : Prop :=
  if withinJurisdiction then locallyAccepted = true ∧ locallyInvestigated = true
  else timelyReferred = true

theorem waterReportOutsideJurisdiction_iff (accepted investigated referred : Bool) :
    waterReportProcedure false accepted investigated referred ↔ referred = true := Iff.rfl

example : waterReportProcedure false false false true := by unfold waterReportProcedure; decide
example : ¬ waterReportProcedure true true false true := by unfold waterReportProcedure; decide
```

</details>

### [宁夏回族自治区水资源管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第十一条　国民经济和社会发展规划、国土空间总体规划的编制以及重大产业政策的制定，应当与水资源条件和防洪要求相适应，并进行科学论证。
> 工业、农业、畜牧业、林草业、能源、交通运输、旅游、自然资源开发等专项规划和开发区、新区规划等，涉及水资源开发利用的，应当进行规划水资源论证。未经论证或者经论证不符合水资源强制性约束控制指标的，规划审批机关不得批准该规划。

[第 11 条 · 第二款规划水资源论证 · 查看 Lean 形式化](宁夏回族自治区水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规划水资源论证。涉及水资源开发利用的所列规划，未经论证或论证未达强制控制指标，审批机关不得批准。 -/
def approvalBarred (inScope assessed meetsIndicators : Bool) : Bool :=
  inScope && (!assessed || !meetsIndicators)

theorem unassessed_plan_barred (meetsIndicators : Bool) :
    approvalBarred true false meetsIndicators = true := by
  cases meetsIndicators <;> rfl

example : approvalBarred true true false = true := rfl
example : approvalBarred true true true = false := rfl
```

</details>

> 第二十条　自治区实行强制性用水定额管理制度，以及高耗水产业准入负面清单和淘汰类高耗水产业目录制度。
> 用水定额由自治区人民政府有关行业主管部门提出，经自治区人民政府水行政、标准化主管部门审核同意后，由自治区人民政府公布，并报国务院水行政、标准化主管部门备案。
> 用水单位应当严格执行强制性用水定额，超过强制性用水定额的，应当限期实施节水技术改造。
> 对列入高耗水产业准入负面清单和淘汰类高耗水产业目录的建设项目，取水申请不予批准。

[第 20 条 · 第三款超定额用水 · 查看 Lean 形式化](宁夏回族自治区水资源管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款超定额用水。用水超过强制性用水定额的单位应限期实施节水技术改造。 -/
def retrofitRequired (usage quota : Nat) : Prop :=
  quota < usage

theorem quota_equality_excluded (quota : Nat) :
    ¬ retrofitRequired quota quota := by
  exact Nat.lt_irrefl quota

example : retrofitRequired 101 100 := by unfold retrofitRequired; decide
example : ¬ retrofitRequired 99 100 := by unfold retrofitRequired; decide
```

</details>

### [宁夏回族自治区污染物排放管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十六条　实行排污许可管理的企业事业单位和其他生产经营者变更名称、住所、法定代表人或者主要负责人的，应当自变更之日起三十日内，向审批部门申请办理排污许可证变更手续。
> 实行排污许可管理的企业事业单位和其他生产经营者适用的污染物排放标准、重点污染物总量控制要求发生变化，需要对排污许可证进行变更的，审批部门可以依法对排污许可证相应事项进行变更。

[第 16 条 · 排污许可证变更申请 · 查看 Lean 形式化](宁夏回族自治区污染物排放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污许可证变更申请。在实行排污许可管理的前提下，四类主体信息任一变更即须在三十日内申请。 -/
def mustApplyForPermitChange (managed name residence representative principal : Bool) : Bool :=
  managed && (name || residence || representative || principal)

def permitChangeRequirementMet (managed name residence representative principal : Bool)
    (daysAfterChange : Nat) : Bool :=
  !mustApplyForPermitChange managed name residence representative principal ||
    decide (daysAfterChange ≤ 30)

theorem permitChangeDeadlineBoundary (managed name residence representative principal : Bool)
    (h : mustApplyForPermitChange managed name residence representative principal = true) :
    permitChangeRequirementMet managed name residence representative principal 30 = true ∧
    permitChangeRequirementMet managed name residence representative principal 31 = false := by
  simp [permitChangeRequirementMet, h]

example : permitChangeRequirementMet true false true false false 30 = true := by decide
example : permitChangeRequirementMet true false false false true 31 = false := by decide
```

</details>

> 第十七条　排污许可证有效期届满，实行排污许可管理的企业事业单位和其他生产经营者需要继续排放污染物的，应当于排污许可证有效期届满六十日前向审批部门提出申请。审批部门应当自受理申请之日起二十日内完成审查；对符合条件的予以延续，对不符合条件的不予延续并书面说明理由。

[第 17 条 · 排污许可证延续时限 · 查看 Lean 形式化](宁夏回族自治区污染物排放管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污许可证延续时限。届满后需要继续排放的申请人应至少提前六十日提出延续申请。审批部门自受理起二十日内完成审查。 -/
def renewalTimingMet (daysBeforeExpiry daysAfterAcceptance : Nat) : Bool :=
  decide (60 ≤ daysBeforeExpiry) && decide (daysAfterAcceptance ≤ 20)

theorem renewalTimingBounds (daysBeforeExpiry daysAfterAcceptance : Nat)
    (h : renewalTimingMet daysBeforeExpiry daysAfterAcceptance = true) :
    60 ≤ daysBeforeExpiry ∧ daysAfterAcceptance ≤ 20 := by
  simpa [renewalTimingMet] using h

example : renewalTimingMet 60 20 = true := by decide
example : renewalTimingMet 59 20 = false := by decide
example : renewalTimingMet 60 21 = false := by decide
```

</details>

### [宁夏回族自治区河湖管理保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8)

索引公布日 2019-07-17，施行日 2019-09-01。

> 第十七条　自治区建立河湖生态评估制度。
> 自治区人民政府水行政主管部门会同相关主管部门依据国家有关规定，制定河湖生态评估办法，经自治区人民政府批准后实施。
> 河湖生态评估结果应当作为河湖生态修复和保护的依据。

[第 17 条 · 生态评估办法的实施及结果使用 · 查看 Lean 形式化](宁夏回族自治区河湖管理保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态评估办法的实施及结果使用。水行政主管部门会同相关主管部门制定办法，并经自治区政府批准后实施。评估结果应作为生态修复和保护依据。 -/
def ecologicalAssessmentProcedure
    (jointlyDrafted followsNationalRules approved resultsUsed : Bool) : Bool :=
  jointlyDrafted && followsNationalRules && approved && resultsUsed

theorem ecologicalAssessmentProcedureRequiresApproval (drafted follows approved used : Bool)
    (h : ecologicalAssessmentProcedure drafted follows approved used = true) :
    approved = true := by
  cases approved <;> simp_all [ecologicalAssessmentProcedure]

example : ecologicalAssessmentProcedure true true true true = true := by decide
example : ecologicalAssessmentProcedure true true false true = false := by decide
```

</details>

> 第二十条　各级人民政府应当建立河湖日常监督管理巡查制度，对河湖实行动态监管。
> 河湖跨行政区域的，应当明确日常监督管理巡查的界线，确保河湖相邻水域的管理保护相互衔接。

[第 20 条 · 跨行政区域河湖的日常巡查 · 查看 Lean 形式化](宁夏回族自治区河湖管理保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区域河湖的日常巡查。各级政府建立日常巡查制度并动态监管。河湖跨行政区域时，还须明确巡查界线并衔接相邻水域管理保护。 -/
def dailyPatrolArrangement
    (crossesBoundary routinePatrol dynamicOversight boundariesDefined coordinated : Bool) : Bool :=
  routinePatrol && dynamicOversight &&
    (!crossesBoundary || (boundariesDefined && coordinated))

theorem crossBoundaryPatrolRequiresCoordination (patrol oversight boundary coordinated : Bool)
    (h : dailyPatrolArrangement true patrol oversight boundary coordinated = true) :
    boundary = true ∧ coordinated = true := by
  simp [dailyPatrolArrangement] at h
  exact h.2

example : dailyPatrolArrangement false true true false false = true := by decide
example : dailyPatrolArrangement true true true true false = false := by decide
```

</details>

### [宁夏回族自治区法制宣传教育条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256)

索引公布日 2005-01-10。

> 第十七条　教育行政部门应当将法制宣传教育的内容列入教学大纲，并组织实施，做到计划、教材、课时、师资落实。
> 各类学校应当根据教学大纲和教育特点，保证完成法制教育课时教学任务，组织参加社会实践活动，提高青少年的法律素质。
> 国家机关、社会团体和其他组织应当结合各自的职能，加强对青少年的法制宣传教育工作，健全和完善学校、家庭、社会共同参与、齐抓共管的工作制度。

[第 17 条 · 教育行政部门的教学实施保障 · 查看 Lean 形式化](宁夏回族自治区法制宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育行政部门的教学实施保障。把内容列入教学大纲并组织实施，同时落实计划、教材、课时和师资。 -/
def teachingReady (inSyllabus implemented plan materials hours teachers : Bool) : Bool :=
  inSyllabus && implemented && plan && materials && hours && teachers

theorem teachingHoursRequired (inSyllabus implemented plan materials teachers : Bool) :
    teachingReady inSyllabus implemented plan materials false teachers = false := by
  simp [teachingReady]

example : teachingReady true true true true true true = true := by decide
example : teachingReady true true true true false true = false := by decide
```

</details>

> 第二十四条　行政执法人员应当经法律知识考试或者考核合格后，方可授予执法资格；考试、考核由有关主管部门组织实施。

[第 24 条 · 行政执法资格的法律知识测评前置条件 · 查看 Lean 形式化](宁夏回族自治区法制宣传教育条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法资格的法律知识测评前置条件。法律知识考试合格或考核合格，满足授予资格的测评前置条件。 -/
def assessmentPassed (examPassed evaluationPassed : Bool) : Bool :=
  examPassed || evaluationPassed

theorem eitherAssessmentSuffices (examPassed evaluationPassed : Bool)
    (passed : examPassed = true ∨ evaluationPassed = true) :
    assessmentPassed examPassed evaluationPassed = true := by
  rcases passed with h | h <;> simp [assessmentPassed, h]

example : assessmentPassed false true = true := by decide
example : assessmentPassed false false = false := by decide
```

</details>

### [宁夏回族自治区法律援助条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6)

索引公布日 2026-07-31，施行日 2026-07-31。

> 第四条　县级以上人民政府应当将法律援助工作纳入国民经济和社会发展规划、基本公共服务体系，将法律援助经费列入本级财政预算，建立动态调整机制，保障法律援助事业与本地区的经济社会协调发展。
> 自治区财政设立法律援助专项补贴资金，对市、县（市、区）给予补贴。鼓励社会组织和个人为法律援助提供捐助。
> 法律援助经费应当专款专用，接受财政、审计部门的监督。

[第 4 条 · 县级以上人民政府的法律援助经费保障（第一款、第三款） · 查看 Lean 形式化](宁夏回族自治区法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的法律援助经费保障（第一款、第三款）。经费列入本级财政预算，建立动态调整机制，专款专用，并接受财政、审计监督。 -/
def aidFundingRequirements (inBudget hasAdjustment dedicated financeOversight auditOversight : Bool) : Bool :=
  inBudget && hasAdjustment && dedicated && financeOversight && auditOversight

theorem budgetDoesNotReplaceAdjustment (dedicated financeOversight auditOversight : Bool) :
    aidFundingRequirements true false dedicated financeOversight auditOversight = false := by
  rfl

example : aidFundingRequirements true true true true true = true := by decide
example : aidFundingRequirements true true true true false = false := by decide
```

</details>

> 第十七条　法律援助机构应当自收到法律援助申请之日起七日内进行审查，作出是否给予法律援助的决定。决定给予法律援助的，应当自作出决定之日起三日内指派法律援助人员为受援人提供法律援助；决定不给予法律援助的，应当书面告知申请人，并说明理由。
> 申请人提交的申请材料不齐全的，法律援助机构应当一次性告知申请人需要补充的材料或者要求申请人作出说明。申请人未按要求补充材料或者作出说明的，视为撤回申请。

[第 17 条 · 法律援助机构审查、决定及后续办理时限（第一款） · 查看 Lean 形式化](宁夏回族自治区法律援助条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助机构审查、决定及后续办理时限（第一款）。自收到申请之日起七日内审查并作出决定。给予援助的，决定后三日内指派；不给予的，须书面告知并说明理由。 -/
inductive AidOutcome where
  | granted (daysFromDecisionToAssignment : Nat)
  | denied (writtenNotice reasonsGiven : Bool)

def aidDecisionRequirements (daysFromReceiptToDecision : Nat) (outcome : AidOutcome) : Bool :=
  decide (daysFromReceiptToDecision ≤ 7) &&
    match outcome with
    | .granted days => decide (days ≤ 3)
    | .denied written reasons => written && reasons

theorem lateDecisionFailsBothOutcomes (days : Nat) (outcome : AidOutcome)
    (late : 7 < days) : aidDecisionRequirements days outcome = false := by
  simp [aidDecisionRequirements, Nat.not_le.mpr late]

example : aidDecisionRequirements 7 (.granted 3) = true := by decide
example : aidDecisionRequirements 7 (.granted 4) = false := by decide
example : aidDecisionRequirements 7 (.denied true true) = true := by decide
example : aidDecisionRequirements 7 (.denied true false) = false := by decide
```

</details>

### [宁夏回族自治区法治宣传教育条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a)

索引公布日 2023-11-30，施行日 2023-11-30。

> 第十三条　国家机关、社会团体、企业事业单位和其他组织应当建立健全法治宣传教育工作机构，落实‘谁执法谁普法、谁管理谁普法、谁服务谁普法’的普法责任制，结合执法管理和服务工作进行法治宣传教育，并面向社会开展普法。
> 国家机关应当制定普法责任清单，明确宣传的法律法规、预期目标、措施方法、责任人员等内容。普法责任清单应当向社会公布，受社会监督。

[第 13 条 · 国家机关普法责任清单 · 查看 Lean 形式化](宁夏回族自治区法治宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家机关普法责任清单。清单应明确法律法规、预期目标、措施方法、责任人员，并向社会公布、受社会监督。 -/
def publicityListCompliant
    (laws goals methods responsibleStaff published publicOversight : Bool) : Prop :=
  laws = true ∧ goals = true ∧ methods = true ∧ responsibleStaff = true ∧
    published = true ∧ publicOversight = true

theorem publicityListRequirements
    (laws goals methods responsibleStaff published publicOversight : Bool)
    (h : publicityListCompliant laws goals methods responsibleStaff published publicOversight) :
    responsibleStaff = true ∧ published = true :=
  ⟨h.2.2.2.1, h.2.2.2.2.1⟩

example : publicityListCompliant true true true true true true := by
  unfold publicityListCompliant
  decide

example : ¬ publicityListCompliant true true true true false true := by
  unfold publicityListCompliant
  decide
```

</details>

> 第二十四条　行政执法人员应当经法律知识考试或者考核合格后，方可授予执法资格；考试、考核由有关主管部门组织实施。

[第 24 条 · 行政执法人员执法资格授予 · 查看 Lean 形式化](宁夏回族自治区法治宣传教育条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法人员执法资格授予。授予资格前须通过主管部门组织的法律知识考试或考核。 -/
def grantCompliesWithLegalKnowledgeRule
    (granted passedExam passedAssessment : Bool) : Prop :=
  granted = true → passedExam = true ∨ passedAssessment = true

theorem noGrantWithoutPassing (granted : Bool)
    (h : grantCompliesWithLegalKnowledgeRule granted false false) :
    granted = false := by
  cases granted <;> simp_all [grantCompliesWithLegalKnowledgeRule]

example : grantCompliesWithLegalKnowledgeRule true false true := by
  unfold grantCompliesWithLegalKnowledgeRule
  decide

example : ¬ grantCompliesWithLegalKnowledgeRule true false false := by
  unfold grantCompliesWithLegalKnowledgeRule
  decide
```

</details>

### [宁夏回族自治区测绘管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6)

索引公布日 2021-11-30，施行日 2021-11-30。

> 第十三条　县级以上人民政府应当把本行政区域内基础测绘工作纳入国民经济和社会发展年度计划，并将基础测绘经费列入本级财政预算。
> 基础测绘的具体管理办法，由自治区人民政府制定。

[第 13 条 · 第一款，已确定为县级以上政府辖区内的基础测绘工作 · 查看 Lean 形式化](宁夏回族自治区测绘管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，已确定为县级以上政府辖区内的基础测绘工作。基础测绘工作须纳入年度计划，经费须列入本级财政预算。 -/
def basicSurveyPlanning (annualPlan localBudget : Bool) : Bool :=
  annualPlan && localBudget

theorem basicSurveyPlanningRequiresBoth (annualPlan localBudget : Bool) :
    basicSurveyPlanning annualPlan localBudget = true ↔
      annualPlan = true ∧ localBudget = true := by
  cases annualPlan <;> cases localBudget <;> decide

example : basicSurveyPlanning true true = true := by decide
example : basicSurveyPlanning true false = false := by decide
```

</details>

> 第二十条　自治区人民政府自然资源主管部门负责全区基础测绘成果的接收、搜集、整理、储存，定期编制自治区测绘成果目录并向社会公布。
> 使用财政资金的测绘项目和使用财政资金的建设工程测绘项目，有关部门在批准立项前，应当征求自然资源主管部门的意见，有适宜测绘成果的，应当充分利用已有的测绘成果，避免重复测绘。

[第 20 条 · 第二款，财政资金测绘项目或财政资金建设工程测绘项目 · 查看 Lean 形式化](宁夏回族自治区测绘管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，财政资金测绘项目或财政资金建设工程测绘项目。批准立项前须征求自然资源主管部门意见，有适宜成果时须充分利用。 -/
def publicSurveyApproval (consultedBefore suitableExisting fullyReused : Bool) : Bool :=
  consultedBefore && (!suitableExisting || fullyReused)

theorem suitableResultsRequireReuseAndConsultation (consultedBefore fullyReused : Bool) :
    publicSurveyApproval consultedBefore true fullyReused = true ↔
      consultedBefore = true ∧ fullyReused = true := by
  cases consultedBefore <;> cases fullyReused <;> decide

example : publicSurveyApproval true false false = true := by decide
example : publicSurveyApproval true true false = false := by decide
example : publicSurveyApproval false true true = false := by decide
```

</details>

### [宁夏回族自治区清真食品管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第六条　各级人民政府应当加强有关法律、法规和民族政策的宣传、教育，积极引导各民族群众相互尊重、相互包容。
> 任何单位和个人，应当尊重回族等少数民族的清真饮食习惯。
> 对于违反本条例的行为，任何单位和个人都有权向有关主管部门举报。

[第 6 条 · 第三款 · 查看 Lean 形式化](宁夏回族自治区清真食品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。任何单位或者个人均可就违反本条例的行为向有关主管部门举报。 -/
inductive Article6Reporter where
  | organization
  | individual

def article6ReportAllowed (_ : Article6Reporter) (violation competentRecipient : Bool) : Bool :=
  violation && competentRecipient

theorem article6_report_right (reporter : Article6Reporter) :
    article6ReportAllowed reporter true true = true := by
  rfl

example : article6ReportAllowed .organization true true = true := by decide
example : article6ReportAllowed .individual true false = false := by decide
```

</details>

> 第四十五条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；当事人逾期不申请复议，不提起诉讼，又不履行行政处罚决定的，由作出行政处罚决定的部门依照《中华人民共和国行政处罚法》的规定执行。

[第 45 条 · 全条 · 查看 Lean 形式化](宁夏回族自治区清真食品管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。当事人不服行政处罚决定可依法申请复议或提起诉讼。逾期未申请复议、未提起诉讼且未履行决定时，由作出决定的部门依法执行。 -/
def article45ReviewOrSuitAvailable (disagrees : Bool) : Bool := disagrees

def article45DepartmentEnforces (deadlinePassed reviewFiled suitFiled performed : Bool) : Bool :=
  deadlinePassed && !reviewFiled && !suitFiled && !performed

theorem article45_enforcement_conditions :
    article45DepartmentEnforces true false false false = true := by
  decide

example : article45DepartmentEnforces true true false false = false := by decide
example : article45DepartmentEnforces true false true false = false := by decide
example : article45DepartmentEnforces true false false true = false := by decide
```

</details>

### [宁夏回族自治区湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e)

索引公布日 2024-05-30，施行日 2024-05-30。

> 第六条　县级以上人民政府应当将湿地保护纳入国民经济和社会发展规划，并将开展湿地保护修复工作所需经费按照事权划分原则列入预算。

[第 6 条 · 湿地保护规划与预算 · 查看 Lean 形式化](宁夏回族自治区湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地保护规划与预算。县级以上政府须将湿地保护纳入发展规划，并按照事权划分将保护修复经费列入预算。 -/
def wetlandPlanningBudget (countyOrAbove inPlan budgetByResponsibility : Bool) : Bool :=
  !countyOrAbove || (inPlan && budgetByResponsibility)

theorem wetlandPlanningBudgetNeedsBoth (inPlan budgetByResponsibility : Bool) :
    wetlandPlanningBudget true inPlan budgetByResponsibility = true ↔
      inPlan = true ∧ budgetByResponsibility = true := by
  cases inPlan <;> cases budgetByResponsibility <;> decide

example : wetlandPlanningBudget true true true = true := by decide
example : wetlandPlanningBudget true true false = false := by decide
```

</details>

> 第二十八条　因保护湿地给湿地所有者或者经营者合法权益造成损失的，应当按照有关规定予以补偿。

[第 28 条 · 湿地保护补偿 · 查看 Lean 形式化](宁夏回族自治区湿地保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地保护补偿。保护湿地造成湿地所有者或者经营者合法权益损失的，应按照有关规定补偿。 -/
def wetlandCompensation (owner operator protectionCausedLawfulLoss : Bool) : Bool :=
  (owner || operator) && protectionCausedLawfulLoss

theorem compensationNeedsQualifyingLoss (owner operator : Bool) :
    wetlandCompensation owner operator false = false := by
  simp [wetlandCompensation]

example : wetlandCompensation false true true = true := by decide
example : wetlandCompensation true false false = false := by decide
```

</details>

### [宁夏回族自治区烟花爆竹安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8)

索引公布日 2022-11-04，施行日 2022-11-04。

> 第七条　任何单位或者个人有权对违法生产、经营、运输、储存、邮寄、燃放烟花爆竹的行为进行举报，各级人民政府及其有关部门应当对有功人员予以表彰或者奖励。
> 

[第 7 条 · 举报表彰与奖励 · 查看 Lean 形式化](宁夏回族自治区烟花爆竹安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报表彰与奖励。对举报有功人员应予表彰或奖励。 -/
def reporterTreatmentCompliant (meritorious recognition reward : Bool) : Bool :=
  !meritorious || recognition || reward

theorem meritoriousReporterReceivesRecognitionOrReward (recognition reward : Bool)
    (h : reporterTreatmentCompliant true recognition reward = true) :
    recognition = true ∨ reward = true := by
  cases recognition <;> cases reward <;> simp_all [reporterTreatmentCompliant]

example : reporterTreatmentCompliant true false true = true := by decide
example : reporterTreatmentCompliant true false false = false := by decide
```

</details>

> 第三十条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。

[第 30 条 · 行政处罚救济 · 查看 Lean 形式化](宁夏回族自治区烟花爆竹安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚救济。当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。 -/
inductive PenaltyRemedy where
  | reconsideration
  | litigation

def article30RemedyListed (isPenaltyDecision disputedByParty lawful : Bool)
    (_remedy : PenaltyRemedy) : Bool :=
  isPenaltyDecision && disputedByParty && lawful

theorem disputedPenaltyHasBothListedRemedies :
    article30RemedyListed true true true .reconsideration = true ∧
    article30RemedyListed true true true .litigation = true := by decide

example : article30RemedyListed true true true .litigation = true := by decide
example : article30RemedyListed true false true .reconsideration = false := by decide
```

</details>

### [宁夏回族自治区燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea)

索引公布日 2023-09-23，施行日 2023-11-01。

> 第二十三条　管道燃气的用气量，应当以法定计量检定机构检定合格的燃气计量装置的记录为准。
> 燃气用户对管道燃气计量有异议的，可以按照有关规定委托法定计量检定机构检定，经检定误差在法定范围的，检定费用由燃气用户承担；检定误差超过法定范围的，由燃气经营企业承担，并由燃气经营企业免费更换燃气计量装置，退还多收取的燃气费。

[第 23 条 · 管道燃气计量异议的检定费用与处理 · 查看 Lean 形式化](宁夏回族自治区燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管道燃气计量异议的检定费用与处理。按法定机构的检定误差是否超出法定范围区分费用承担主体。超范围时，企业还须免费更换装置并退还多收费用。 -/
def userPays (outsideRange : Bool) : Bool := !outsideRange
def enterpriseDuties (outsideRange : Bool) : Bool × Bool × Bool :=
  (outsideRange, outsideRange, outsideRange)
theorem excess_error_triggers_enterprise_duties :
    enterpriseDuties true = (true, true, true) ∧ userPays true = false := by
  decide
example : userPays false = true := by decide
example : enterpriseDuties false = (false, false, false) := by decide
```

</details>

> 第五十一条　违反本条例规定，未取得燃气经营许可证从事燃气经营活动的，由燃气管理部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
> 违反本条例规定，燃气经营企业不按照燃气经营许可证的规定从事燃气经营活动的，由燃气管理部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。

[第 51 条 · 燃气经营许可违法的罚款、没收和吊销 · 查看 Lean 形式化](宁夏回族自治区燃气管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气经营许可违法的罚款、没收和吊销。无证经营与超出许可规定经营的罚款区间不同。有违法所得时没收，持证但违反许可规定且情节严重时吊销许可证。 -/
inductive LicenseViolation where
  | unlicensed
  | outsideLicense
def fineWithinRange (violation : LicenseViolation) (yuan : Nat) : Bool :=
  match violation with
  | .unlicensed => decide (50000 ≤ yuan ∧ yuan ≤ 500000)
  | .outsideLicense => decide (30000 ≤ yuan ∧ yuan ≤ 200000)
def confiscateProceeds (hasUnlawfulProceeds : Bool) : Bool := hasUnlawfulProceeds
def revokeLicense (violation : LicenseViolation) (serious : Bool) : Bool :=
  match violation with
  | .unlicensed => false
  | .outsideLicense => serious
theorem license_violation_fine_ranges_overlap :
    fineWithinRange .unlicensed 50000 = true ∧
    fineWithinRange .outsideLicense 50000 = true := by decide
example : fineWithinRange .unlicensed 49999 = false := by decide
example : fineWithinRange .outsideLicense 200001 = false := by decide
example : confiscateProceeds true = true ∧ revokeLicense .outsideLicense true = true := by decide
example : revokeLicense .outsideLicense false = false := by decide
```

</details>

### [宁夏回族自治区爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b)

索引公布日 2022-11-04，施行日 2023-01-01。

> 第四条　县级以上人民政府应当加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，在部门设置、职能调整、人员配备、经费投入等方面予以保障。
> 乡镇人民政府、街道办事处负责本辖区的爱国卫生工作，组织动员机关、团体、企事业单位、其他组织和个人参加爱国卫生活动。
> 村（居）民委员会应当协助乡镇人民政府和街道办事处开展爱国卫生工作。

[第 4 条 · 县级以上人民政府的规划与保障 · 查看 Lean 形式化](宁夏回族自治区爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的规划与保障。县级以上政府须将爱国卫生工作纳入发展规划，并在部门设置、职能调整、人员配备和经费投入等方面提供保障。 -/
def countyPlanningAndSupport (inDevelopmentPlan departmentSetup roleAdjustment staffing funding : Bool) : Bool :=
  inDevelopmentPlan && departmentSetup && roleAdjustment && staffing && funding

theorem countyPlanningWithListedSupport (inDevelopmentPlan : Bool) :
    countyPlanningAndSupport inDevelopmentPlan true true true true = inDevelopmentPlan := by
  cases inDevelopmentPlan <;> rfl

example : countyPlanningAndSupport true true true true true = true := rfl
example : countyPlanningAndSupport true true true true false = false := rfl
```

</details>

> 第四十一条　县级以上人民政府应当建立健全卫生创建制度，组织评审卫生城镇、健康社区、健康单位等创建活动，及时向社会公布创建结果，对达标单位予以命名通报。

[第 41 条 · 县级以上人民政府的卫生创建工作 · 查看 Lean 形式化](宁夏回族自治区爱国卫生工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的卫生创建工作。县级以上政府须健全制度、组织评审、及时公开结果，并对达标单位予以命名通报。 -/
def creationReviewDutiesMet (systemEstablished reviewOrganized resultsPublishedPromptly qualified namedAndAnnounced : Bool) : Bool :=
  systemEstablished && reviewOrganized && resultsPublishedPromptly &&
    (!qualified || namedAndAnnounced)

theorem qualifiedUnitNeedsNamingNotice :
    creationReviewDutiesMet true true true true false = false := rfl

example : creationReviewDutiesMet true true true true true = true := rfl
example : creationReviewDutiesMet true true true false false = true := rfl
example : creationReviewDutiesMet true true false true true = false := rfl
```

</details>

### [宁夏回族自治区物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f)

索引公布日 2025-09-29，施行日 2025-09-29。

> 第十四条　物业管理区域内，交付业主的专有部分建筑面积达到建筑总面积百分之五十以上的，建设单位应当向物业所在地的街道办事处或者乡（镇）人民政府书面申请成立业主大会。
> 街道办事处、乡（镇）人民政府应当自接到申请之日起六十日内，负责组织、指导成立首次业主大会会议筹备组。
> 筹备组成员名单确定后，应当将其成员名单和工作职责在物业管理区域内显著位置公示。
> 筹备组应当自成立之日起六十日内组织召开首次业主大会会议。

[第 14 条 · 成立业主大会的书面申请 · 查看 Lean 形式化](宁夏回族自治区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成立业主大会的书面申请。以交付业主的专有部分建筑面积占建筑总面积的比例确定建设单位的书面申请义务，面积以同一单位计且总面积为正。 -/
def ownersMeetingApplicationRequired (delivered total : Nat) : Prop :=
  0 < total ∧ total ≤ 2 * delivered

theorem applicationRequiredAtHalf (delivered : Nat) (positive : 0 < delivered) :
    ownersMeetingApplicationRequired delivered (2 * delivered) := by
  unfold ownersMeetingApplicationRequired
  omega

example : ownersMeetingApplicationRequired 50 100 := by
  unfold ownersMeetingApplicationRequired
  decide

example : ¬ ownersMeetingApplicationRequired 49 100 := by
  unfold ownersMeetingApplicationRequired
  decide
```

</details>

> 第三十四条　利用业主共有部分进行经营性活动的，应当在征得相关业主、业主大会、物业服务企业的书面同意后，按照规定办理有关手续。共有部分产生的收益应当公开，并纳入专项维修资金专户或者由业主大会决定其用途。

[第 34 条 · 共有部分经营的书面同意 · 查看 Lean 形式化](宁夏回族自治区物业管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有部分经营的书面同意。利用业主共有部分经营时，办理有关手续前须取得相关业主、业主大会和物业服务企业的书面同意。 -/
def businessConsentsComplete (owners assembly manager : Bool) : Bool :=
  owners && assembly && manager

theorem assemblyConsentNecessary (owners manager : Bool) :
    businessConsentsComplete owners false manager = false := by
  cases owners <;> cases manager <;> rfl

example : businessConsentsComplete true true true = true := rfl
example : businessConsentsComplete true true false = false := rfl
```

</details>

### [宁夏回族自治区生态保护红线管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第十六条　县级以上人民政府及其有关部门对不符合国家有关规定和政策的有限人为活动，不得办理相关审批、核准或者备案手续。法律、法规另有规定的，从其规定。

[第 16 条 · 有限人为活动的手续 · 查看 Lean 形式化](宁夏回族自治区生态保护红线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有限人为活动的手续。不符合国家有关规定和政策的有限人为活动，排除法律法规另有规定时，主管机关不得办理审批、核准或备案。 -/
def processingBarred (limited authority compliant statutoryException : Bool) : Bool :=
  limited && authority && !compliant && !statutoryException

theorem noncompliance_blocks_processing :
    processingBarred true true false false = true := rfl

example : processingBarred true true false true = false := rfl
example : processingBarred true true true false = false := rfl
```

</details>

> 第二十九条　违反本条例规定，破坏或者擅自改变生态保护红线标识标牌的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处以五百元以上五千元以下罚款。

[第 29 条 · 标识标牌违法逾期罚款 · 查看 Lean 形式化](宁夏回族自治区生态保护红线管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标识标牌违法逾期罚款。破坏或者擅自改变标识标牌且逾期不改正的，罚款为五百元以上五千元以下。 -/
def signFineFits (damaged unauthorizedChange overdueUncorrected : Bool)
    (yuan : Nat) : Prop :=
  (damaged = true ∨ unauthorizedChange = true) ∧
    overdueUncorrected = true ∧ 500 ≤ yuan ∧ yuan ≤ 5000

theorem sign_fine_inclusive_endpoints :
    signFineFits true false true 500 ∧ signFineFits false true true 5000 := by
  unfold signFineFits
  decide

example : signFineFits false true true 2000 := by unfold signFineFits; decide
example : ¬ signFineFits true false false 2000 := by unfold signFineFits; decide
example : ¬ signFineFits true false true 5001 := by unfold signFineFits; decide
```

</details>

### [宁夏回族自治区生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十五条　建设项目的生态环境影响报告书、生态环境影响报告表未依法经审批部门审查或者审查后未予批准的，或者未经原审批部门重新审核同意的，建设单位不得开工建设。

[第 15 条 · 建设项目环境影响文件与开工 · 查看 Lean 形式化](宁夏回族自治区生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目环境影响文件与开工。依法审查、批准以及需要时取得原审批部门重新审核同意，均是该条涉及的开工条件。 -/
def startBarred (reviewed approved needsRecheck recheckAgreed : Bool) : Prop :=
  reviewed = false ∨ approved = false ∨
    (needsRecheck = true ∧ recheckAgreed = false)

theorem startBarred_iff (reviewed approved needsRecheck recheckAgreed : Bool) :
    startBarred reviewed approved needsRecheck recheckAgreed ↔
      ¬ (reviewed = true ∧ approved = true ∧
        (needsRecheck = false ∨ recheckAgreed = true)) := by
  cases reviewed <;> cases approved <;> cases needsRecheck <;>
    cases recheckAgreed <;> simp [startBarred]

example : startBarred true true true false := by unfold startBarred; decide
example : ¬ startBarred true true false false := by unfold startBarred; decide
```

</details>

> 第十六条　对超过重点污染物排放总量控制指标或者未完成生态环境质量目标的地区，自治区人民政府生态环境主管部门应当暂停审批该地区新增重点污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。

[第 16 条 · 新增重点污染物排放总量建设项目的环评审批 · 查看 Lean 形式化](宁夏回族自治区生态环境保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增重点污染物排放总量建设项目的环评审批。地区超过排放总量控制指标或者未完成环境质量目标时，自治区生态环境主管部门应暂停审批该地区新增重点污染物排放总量项目的相应环评文件。 -/
def pauseApproval (addsKeyEmissions exceedsCap missesQualityTarget : Bool) : Prop :=
  addsKeyEmissions = true ∧ (exceedsCap = true ∨ missesQualityTarget = true)

theorem pauseApproval_iff (addsKeyEmissions exceedsCap missesQualityTarget : Bool) :
    pauseApproval addsKeyEmissions exceedsCap missesQualityTarget ↔
      (addsKeyEmissions = true ∧ exceedsCap = true) ∨
        (addsKeyEmissions = true ∧ missesQualityTarget = true) := by
  unfold pauseApproval
  exact and_or_left

example : pauseApproval true false true := by unfold pauseApproval; decide
example : ¬ pauseApproval false true true := by unfold pauseApproval; decide
```

</details>

### [宁夏回族自治区生态环境教育条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2)

索引公布日 2026-09-24，施行日 2026-11-01。

> 第二十一条　实行排污许可重点管理的单位和新建项目单位的负责人，应当每年接受不少于一次的生态环境主管部门组织的生态环境教育培训。
> 企业生态环境保护设施运行管理人员应当接受生态环境、人力资源社会保障部门组织的生态环境教育培训。

[第 21 条 · 第一款年度培训 · 查看 Lean 形式化](宁夏回族自治区生态环境教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款年度培训。重点排污许可管理单位或新建项目单位负责人每年须参加至少一次主管部门组织的培训。 -/
def annualTrainingMet (priorityPermit newProject : Bool) (departmentSessions : Nat) : Prop :=
  (priorityPermit = true ∨ newProject = true) → 1 ≤ departmentSessions
theorem annualTrainingRejectsZero (priorityPermit newProject : Bool)
    (covered : priorityPermit = true ∨ newProject = true) :
    ¬ annualTrainingMet priorityPermit newProject 0 := by
  intro compliant
  exact (by decide : ¬ (1 ≤ (0 : Nat))) (compliant covered)
example : annualTrainingMet false true 1 := by
  unfold annualTrainingMet
  decide
example : ¬ annualTrainingMet true false 0 := by
  apply annualTrainingRejectsZero
  exact Or.inl rfl
```

</details>

> 第二十六条　县级以上人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当将生态环境教育工作情况纳入报告内容，接受监督检查。

[第 26 条 · 年度报告范围与内容 · 查看 Lean 形式化](宁夏回族自治区生态环境教育条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度报告范围与内容。县级以上人民政府每年向本级人大或其常委会报告生态环境状况和目标完成情况时，应纳入生态环境教育工作情况。 -/
inductive ReportRecipient where
  | sameLevelCongress | sameLevelStandingCommittee | other
  deriving DecidableEq
def educationReportMet (countyOrAbove : Bool) (recipient : ReportRecipient)
    (annualStatusAndGoals includesEducation : Bool) : Prop :=
  (countyOrAbove = true ∧ annualStatusAndGoals = true ∧
    (recipient = .sameLevelCongress ∨ recipient = .sameLevelStandingCommittee)) →
      includesEducation = true
theorem standingCommitteeReportMustIncludeEducation :
    ¬ educationReportMet true .sameLevelStandingCommittee true false := by
  unfold educationReportMet
  decide
example : educationReportMet true .sameLevelCongress true true := by
  unfold educationReportMet
  decide
example : ¬ educationReportMet true .sameLevelCongress true false := by
  unfold educationReportMet
  decide
```

</details>

### [宁夏回族自治区生活饮用水卫生监督管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25)

索引公布日 2019-09-27，施行日 2019-11-01。

> 第四条　县级以上人民政府领导本行政区域内生活饮用水卫生安全工作，建立健全生活饮用水卫生监督管理工作协调保障机制和信息共享机制。
> 县级以上人民政府应当将生活饮用水卫生安全工作纳入国民经济和社会发展计划，将生活饮用水卫生监督管理工作所需经费纳入本级财政预算。

[第 4 条 · 县级以上人民政府的规划和预算义务 · 查看 Lean 形式化](宁夏回族自治区生活饮用水卫生监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的规划和预算义务。生活饮用水卫生安全工作纳入国民经济和社会发展计划，监督管理经费纳入本级财政预算。 -/
def planningAndBudget (inDevelopmentPlan inOwnBudget : Bool) : Bool :=
  inDevelopmentPlan && inOwnBudget

theorem planningAndBudgetRequiresBoth (plan budget : Bool) :
    planningAndBudget plan budget = true ↔ plan = true ∧ budget = true := by
  simp [planningAndBudget]

example : planningAndBudget true true = true := rfl
example : planningAndBudget true false = false := rfl
```

</details>

> 第三十四条　卫生健康、生态环境、城市供水、水行政等主管部门应当向社会公布生活饮用水卫生安全投诉举报电话。
> 任何单位和个人发现违反生活饮用水卫生管理规定的行为或者生活饮用水水质疑似受到污染的，可以向卫生健康主管部门和其他有关部门投诉举报。受理部门应当根据职责权限及时处理。

[第 34 条 · 单位与个人投诉举报的事由 · 查看 Lean 形式化](宁夏回族自治区生活饮用水卫生监督管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位与个人投诉举报的事由。发现违反生活饮用水卫生管理规定的行为，或者发现生活饮用水水质疑似受到污染，均可投诉举报。 -/
def complaintGround (foundViolation suspectedContamination : Bool) : Bool :=
  foundViolation || suspectedContamination

theorem complaintGroundEither (violation suspicion : Bool) :
    complaintGround violation suspicion = true ↔ violation = true ∨ suspicion = true := by
  simp [complaintGround]

example : complaintGround false true = true := rfl
example : complaintGround true false = true := rfl
example : complaintGround false false = false := rfl
```

</details>

### [宁夏回族自治区电力设施保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f)

索引公布日 2012-09-25。

> 第九条　县级以上人民政府应当将城乡电网建设与改造规划纳入城乡建设总体规划。
> 电力管理部门应当会同住房和城乡建设等有关部门、电力企业编制城乡电网建设与改造规划，经本级人民政府批准后实施。电力企业应当按照规划做好电力设施建设与改造工作。

[第 9 条 · 城乡电网建设与改造规划的纳入、编制和批准 · 查看 Lean 形式化](宁夏回族自治区电力设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡电网建设与改造规划的纳入、编制和批准。县级以上政府将电网建设改造规划纳入城乡建设总体规划。电力管理部门会同有关部门及电力企业编制，经本级政府批准后实施。 -/
def gridPlanProcedure (included jointPreparation localApproval : Bool) : Bool :=
  included && (jointPreparation && localApproval)

theorem gridPlanRequiresJointPreparationAndApproval
    (included jointPreparation localApproval : Bool)
    (h : gridPlanProcedure included jointPreparation localApproval = true) :
    jointPreparation = true ∧ localApproval = true := by
  cases included <;> cases jointPreparation <;> cases localApproval <;>
    simp_all [gridPlanProcedure]

example : gridPlanProcedure true true true = true := by decide
example : gridPlanProcedure true true false = false := by decide
```

</details>

> 第十四条　新建、改建、扩建电力设施，应当坚持保护耕地、合理利用土地的原则。
> 电力设施项目使用土地，应当依照有关法律、法规办理；依法征用土地的，应当支付土地补偿费和安置补偿费。
> 输电线路工程杆、塔基用地可以不办理用地预审和土地征收（用）手续，应当给予合理补偿。

[第 14 条 · 第二、三款的土地补偿 · 查看 Lean 形式化](宁夏回族自治区电力设施保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款的土地补偿。依法征用土地应支付土地补偿费及安置补偿费。输电线路工程杆、塔基用地适用相应手续例外时仍须给予合理补偿。 -/
inductive CompensationCase where
  | lawfulRequisition
  | towerFootingProcedureException

def compensationCompliant (landUse : CompensationCase)
    (landFee resettlementFee reasonableCompensation : Bool) : Bool :=
  match landUse with
  | .lawfulRequisition => landFee && resettlementFee
  | .towerFootingProcedureException => reasonableCompensation

theorem towerFootingExceptionRetainsReasonableCompensation
    (landFee resettlementFee reasonableCompensation : Bool)
    (h : compensationCompliant .towerFootingProcedureException landFee
      resettlementFee reasonableCompensation = true) :
    reasonableCompensation = true := by
  simpa [compensationCompliant] using h

example : compensationCompliant .towerFootingProcedureException false false true = true := by decide
example : compensationCompliant .lawfulRequisition true false true = false := by decide
```

</details>

### [宁夏回族自治区电动自行车管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58)

索引公布日 2024-09-26，施行日 2025-01-01。

> 第八条　电动自行车所有权发生转移的，受让人应当自车辆交付之日起三十日内向公安机关交通管理部门申请转移登记；电动自行车登记内容发生变更的，所有人应当及时申请变更登记；电动自行车遗失、灭失的，所有人应当申请注销登记。
> 电动自行车号牌损坏、遗失的，所有人应当及时申请补办。

[第 8 条 · 所有权转移登记 · 查看 Lean 形式化](宁夏回族自治区电动自行车管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所有权转移登记。受让人自车辆交付之日起三十日内向公安机关交通管理部门申请。 -/
def TransferApplicationCompliant (elapsedDays : Nat) (toTrafficPolice : Bool) : Prop :=
  elapsedDays ≤ 30 ∧ toTrafficPolice = true

theorem transferWithinDeadline (elapsedDays : Nat) (toTrafficPolice : Bool)
    (timely : elapsedDays ≤ 30) (correctAuthority : toTrafficPolice = true) :
    TransferApplicationCompliant elapsedDays toTrafficPolice :=
  ⟨timely, correctAuthority⟩

example : TransferApplicationCompliant 30 true := by unfold TransferApplicationCompliant; decide
example : ¬ TransferApplicationCompliant 31 true := by unfold TransferApplicationCompliant; decide
example : ¬ TransferApplicationCompliant 29 false := by unfold TransferApplicationCompliant; decide
```

</details>

> 第二十九条　公安机关交通管理部门依法扣留的拼装、改装、加装的电动自行车，应当当场出具凭证并告知当事人在规定期限内接受处理。当事人接受处理的，应当及时返还被扣留的电动自行车，逾期未接受处理且经公告三个月仍未接受处理的，公安机关交通管理部门依法处理。

[第 29 条 · 扣留车辆逾期未处理 · 查看 Lean 形式化](宁夏回族自治区电动自行车管理规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扣留车辆逾期未处理。当事人逾期未接受处理且经公告三个月仍未接受处理的，由公安机关交通管理部门依法处理。 -/
def DispositionRequired (overdue announced stillUnresolved : Bool) (noticeMonths : Nat) : Prop :=
  overdue = true ∧ announced = true ∧ 3 ≤ noticeMonths ∧ stillUnresolved = true

theorem dispositionAfterNotice (overdue announced stillUnresolved : Bool) (noticeMonths : Nat)
    (late : overdue = true) (notice : announced = true) (elapsed : 3 ≤ noticeMonths)
    (pending : stillUnresolved = true) :
    DispositionRequired overdue announced stillUnresolved noticeMonths :=
  ⟨late, notice, elapsed, pending⟩

example : DispositionRequired true true true 3 := by unfold DispositionRequired; decide
example : ¬ DispositionRequired true true true 2 := by unfold DispositionRequired; decide
example : ¬ DispositionRequired true true false 3 := by unfold DispositionRequired; decide
```

</details>

### [宁夏回族自治区畜禽屠宰管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c)

索引公布日 2017-11-30，施行日 2018-01-01。

> 第五条　县级以上人民政府应当建立畜禽产品质量安全追溯监管体系和畜禽屠宰监督管理工作协调机制，将畜禽屠宰监督管理所需经费纳入本级财政预算。

[第 5 条 · 财政预算及工作协调 · 查看 Lean 形式化](宁夏回族自治区畜禽屠宰管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算及工作协调。县级以上人民政府将监督管理所需经费纳入本级财政预算，并建立监督管理工作协调机制。 -/
def art5BudgetAndCoordination (inOwnBudget coordinationEstablished : Bool) : Bool :=
  inOwnBudget && coordinationEstablished

theorem art5_missing_budget (coordinationEstablished : Bool) :
    art5BudgetAndCoordination false coordinationEstablished = false := by
  rfl

example : art5BudgetAndCoordination true true = true := by decide
example : art5BudgetAndCoordination true false = false := by decide
```

</details>

> 第三十四条　县级以上人民政府畜牧兽医主管部门应当建立投诉举报制度，公布投诉举报电话、信箱或者电子邮箱，受理违反本条例规定行为的投诉举报，并依法及时处理。

[第 34 条 · 投诉举报办理 · 查看 Lean 形式化](宁夏回族自治区畜禽屠宰管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报办理。主管部门建立投诉举报制度，公布电话、信箱或电子邮箱，受理投诉举报并依法及时处理。 -/
def art34ComplaintProcedure
    (systemEstablished phonePublished mailboxPublished emailPublished
      accepted lawfullyHandledInTime : Bool) : Bool :=
  systemEstablished && (phonePublished || mailboxPublished || emailPublished) &&
    accepted && lawfullyHandledInTime

theorem art34_no_contact_channel (systemEstablished accepted handled : Bool) :
    art34ComplaintProcedure systemEstablished false false false accepted handled = false := by
  cases systemEstablished <;> rfl

example : art34ComplaintProcedure true false true false true true = true := by decide
example : art34ComplaintProcedure true true false false true false = false := by decide
```

</details>

### [宁夏回族自治区眼角膜捐献条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b)

索引公布日 2020-07-28，施行日 2020-09-01。

> 第四条　县级以上人民政府应当建立健全眼角膜捐献工作机制，保障眼角膜捐献工作有关经费。

[第 4 条 · 县级以上人民政府的行政保障 · 查看 Lean 形式化](宁夏回族自治区眼角膜捐献条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的行政保障。同时建立健全工作机制并保障有关经费。 -/
def administrativeSupport (mechanism funding : Bool) : Bool :=
  mechanism && funding

theorem missingFundingFailsArticle4 (mechanism : Bool) :
    administrativeSupport mechanism false = false := by
  cases mechanism <;> decide

example : administrativeSupport true true = true := by decide
example : administrativeSupport true false = false := by decide
```

</details>

> 第六条　红十字会应当向社会公布眼角膜捐献登记机构的地址、联系方式、工作时间和工作流程。

[第 6 条 · 红十字会的登记服务信息公开 · 查看 Lean 形式化](宁夏回族自治区眼角膜捐献条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红十字会的登记服务信息公开。面向社会公布登记机构地址、联系方式、工作时间和工作流程。 -/
def registrationDisclosure (publicNotice address contact hours workflow : Bool) : Bool :=
  publicNotice && address && contact && hours && workflow

theorem missingWorkflowFailsArticle6
    (publicNotice address contact hours : Bool) :
    registrationDisclosure publicNotice address contact hours false = false := by
  simp [registrationDisclosure]

example : registrationDisclosure true true true true true = true := by decide
example : registrationDisclosure true true true true false = false := by decide
```

</details>

### [宁夏回族自治区知识产权保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85)

索引公布日 2024-09-26，施行日 2024-11-01。

> 第二十三条　知识产权纠纷经负有知识产权管理职责的部门和依法设立的调解组织调解达成调解协议的，双方当事人可以自调解协议生效之日起三十日内共同向有管辖权的人民法院申请司法确认，人民法院应当依法予以审查，并作出是否确认的决定。

[第 23 条 · 调解协议司法确认申请 · 查看 Lean 形式化](宁夏回族自治区知识产权保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调解协议司法确认申请。符合法定调解来源的协议生效后，双方可在三十日内共同向有管辖权的法院申请。 -/
def mayApplyForConfirmation (qualifiedAgreement jointFiling competentCourt : Bool)
    (elapsedDays : Nat) : Bool :=
  qualifiedAgreement && jointFiling && competentCourt && decide (elapsedDays ≤ 30)

theorem jointConfirmationOnDayThirty :
    mayApplyForConfirmation true true true 30 = true := by decide

example : mayApplyForConfirmation true true true 31 = false := by decide
example : mayApplyForConfirmation true false true 10 = false := by decide
```

</details>

> 第五十七条　负有知识产权管理职责的部门在查处知识产权侵权案件时，当事人达成和解协议或者调解协议并实际履行，且不损害第三方合法权益的，可以依法从轻或者减轻行政处罚；违法行为轻微并及时改正，没有造成危害后果的，不予行政处罚。

[第 57 条 · 知识产权侵权案件的处罚裁量 · 查看 Lean 形式化](宁夏回族自治区知识产权保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权侵权案件的处罚裁量。和解或调解协议实际履行且不损害第三方合法权益时，可依法从轻或减轻处罚。轻微违法及时改正且无危害后果时不予处罚。 -/
def agreementMitigation (settled mediated performed thirdPartyHarmed : Bool) : Bool :=
  (settled || mediated) && performed && !thirdPartyHarmed

def noAdministrativePenalty (minor timelyCorrection harmfulConsequences : Bool) : Bool :=
  minor && timelyCorrection && !harmfulConsequences

theorem thirdPartyHarmPrecludesAgreementMitigation (settled mediated performed : Bool) :
    agreementMitigation settled mediated performed true = false := by
  cases settled <;> cases mediated <;> cases performed <;> decide

example : agreementMitigation false true true false = true := by decide
example : agreementMitigation true false false false = false := by decide
example : noAdministrativePenalty true true false = true := by decide
example : noAdministrativePenalty true false false = false := by decide
```

</details>

### [宁夏回族自治区矿产资源管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae)

索引公布日 2025-09-29，施行日 2025-09-29。

> 第十九条　县级以上人民政府自然资源主管部门在审批发证后，应当将有关资料报上级自然资源主管部门备案。

[第 19 条 · 审批发证后的逐级备案 · 查看 Lean 形式化](宁夏回族自治区矿产资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审批发证后的逐级备案。县级以上人民政府自然资源主管部门审批发证后，将有关资料报上级自然资源主管部门备案。 -/
def superiorFilingDue (countyOrAbove approved issued : Bool) : Bool :=
  countyOrAbove && approved && issued

theorem filingRequiresApprovalAndIssuance (countyOrAbove approved : Bool) :
    superiorFilingDue countyOrAbove approved false = false := by
  simp [superiorFilingDue]

example : superiorFilingDue true true true = true := by decide
example : superiorFilingDue true true false = false := by decide
example : superiorFilingDue false true true = false := by decide
```

</details>

> 第三十四条　上级自然资源主管部门对下级自然资源主管部门的违法或者不适当行政管理行为，有权予以撤销。对下级自然资源主管部门应当给予探矿权人、采矿权人行政处罚而不给予行政处罚的，有权责令改正。

[第 34 条 · 行政处罚遗漏的监督 · 查看 Lean 形式化](宁夏回族自治区矿产资源管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚遗漏的监督。下级自然资源主管部门应当给予探矿权人或采矿权人行政处罚而未给予的，上级自然资源主管部门有权责令改正。 -/
def mayOrderPenaltyCorrection (isRightsHolder penaltyRequired penaltyIssued : Bool) : Bool :=
  isRightsHolder && penaltyRequired && !penaltyIssued

theorem issuedPenaltyRemovesOmission (isRightsHolder penaltyRequired : Bool) :
    mayOrderPenaltyCorrection isRightsHolder penaltyRequired true = false := by
  simp [mayOrderPenaltyCorrection]

example : mayOrderPenaltyCorrection true true false = true := by decide
example : mayOrderPenaltyCorrection true true true = false := by decide
example : mayOrderPenaltyCorrection true false false = false := by decide
```

</details>

### [宁夏回族自治区社会保障资金审计监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b)

索引公布日 2010-01-16，施行日 2010-03-01。

> 第十二条　审计机关对被审计单位进行审计后，应当对审计事项出具审计报告或者作出审计决定。
> 审计机关应当在出具审计报告或者作出审计决定之日起五日内将审计报告或者审计决定送达被审计单位。审计决定自送达之日起生效。

[第 12 条 · 审计报告或审计决定的送达 · 查看 Lean 形式化](宁夏回族自治区社会保障资金审计监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计报告或审计决定的送达。从出具报告或作出决定起算，五日以内送达。 -/
def article12TimelyDelivery (elapsedDays : Nat) : Bool :=
  decide (elapsedDays ≤ 5)
theorem article12_delivery_boundary :
    article12TimelyDelivery 5 = true ∧ article12TimelyDelivery 6 = false := by decide
example : article12TimelyDelivery 0 = true := by decide
example : article12TimelyDelivery 7 = false := by decide
```

</details>

> 第二十五条　对被审计单位违反社会保障资金管理规定的财务收支行为，由审计机关责令改正，可以通报批评，给予警告，并按照本条例第二十四条的规定对违法取得的资产作出处理；有违法所得的，处以违法所得一倍以上五倍以下罚款；没有违法所得的，处以五千元以上五万元以下罚款。

[第 25 条 · 违规财务收支行为罚款幅度 · 查看 Lean 形式化](宁夏回族自治区社会保障资金审计监督条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规财务收支行为罚款幅度。有违法所得的按一至五倍计，无违法所得的按五千至五万元计，端点均计入。模型以零元表示无违法所得。 -/
def article25FineInRange (illegalIncome fine : Nat) : Bool :=
  if illegalIncome = 0 then decide (5000 ≤ fine ∧ fine ≤ 50000)
  else decide (illegalIncome ≤ fine ∧ fine ≤ 5 * illegalIncome)
theorem article25_income_cap (income : Nat) (h : income ≠ 0) :
    article25FineInRange income (5 * income) = true := by
  simp only [article25FineInRange, if_neg h, Nat.le_refl, and_true, decide_eq_true_eq]
  omega
example : article25FineInRange 0 50000 = true := by decide
example : article25FineInRange 0 4999 = false := by decide
example : article25FineInRange 2000 10001 = false := by decide
```

</details>

### [宁夏回族自治区社会信用条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第三十九条　县级以上人民政府及其有关部门可以将无失信记录，且有下列守信记录之一的信用主体列为守信激励对象：
> （一）有关部门实施信用分级分类监管确定的信用状况良好的；
> （二）受到国家机关和有关组织表彰、奖励的；
> （三）参与抢险救灾、见义勇为、社会公益、志愿服务、慈善捐助等，表现突出的；
> （四）国家和自治区规定的其他可以列为守信激励对象的情形。

[第 39 条 · 守信激励对象的信用记录条件 · 查看 Lean 形式化](宁夏回族自治区社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 守信激励对象的信用记录条件。信用主体须无失信记录，并具有四类守信记录中的至少一类。 -/
def qualifiesForIncentive (dishonest goodCredit awarded outstanding other : Bool) : Bool :=
  !dishonest && (goodCredit || awarded || outstanding || other)

theorem dishonestRecordBarsIncentive (goodCredit awarded outstanding other : Bool) :
    qualifiesForIncentive true goodCredit awarded outstanding other = false := rfl

example : qualifiesForIncentive false false true false false = true := rfl
example : qualifiesForIncentive false false false false false = false := rfl
```

</details>

> 第五十五条　信用主体依法享有信用信息修复的权利。除法律、法规和国务院政策文件明确规定不可修复的情形外，信用主体主动履行义务、纠正失信行为、消除不利影响的，可以按照规定提出信用修复申请。

[第 55 条 · 信用修复申请的实体前提 · 查看 Lean 形式化](宁夏回族自治区社会信用条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用修复申请的实体前提。排除明确规定不得修复的情形后，还须具备主动履行义务、纠正失信行为和消除不利影响三个条件。 -/
def qualifiesToApplyForRepair (excluded performed corrected removedImpact : Bool) : Bool :=
  !excluded && performed && corrected && removedImpact

theorem expressExclusionBarsRepairApplication (performed corrected removedImpact : Bool) :
    qualifiesToApplyForRepair true performed corrected removedImpact = false := rfl

example : qualifiesToApplyForRepair false true true true = true := rfl
example : qualifiesToApplyForRepair false true true false = false := rfl
```

</details>

### [宁夏回族自治区社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8)

索引公布日 1996-12-20。

> 第五条　自治区和地、市、县（区）及大中型企业事业单位成立社会治安综合治理委员会，委员会由有关部门负责人员组成。
> 县以上社会治安综合治理委员会下设办公室，负责日常工作。

[第 5 条 · 委员会设置与日常办事机构 · 查看 Lean 形式化](宁夏回族自治区社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会设置与日常办事机构。自治区、地、市、县（区）及大中型企事业单位须成立委员会并由有关部门负责人员组成；县以上委员会另须下设负责日常工作的办公室。 -/
def committeeAdministration
    (mustEstablish countyOrAbove established properMembers dailyOffice : Bool) : Bool :=
  (!mustEstablish || (established && properMembers)) &&
    (!countyOrAbove || dailyOffice)

theorem countyCommitteeNeedsDailyOffice (dailyOffice : Bool) :
    committeeAdministration true true true true dailyOffice = dailyOffice := by
  cases dailyOffice <;> decide

example : committeeAdministration true false true true false = true := by decide
example : committeeAdministration true true true true false = false := by decide
example : committeeAdministration true false true false true = false := by decide
```

</details>

> 第六条　各级人民政府应当将社会治安综合治理工作所需经费，列入财政预算。
> 国家机关、社会团体和企业事业单位应当安排必要的经费，用于社会治安综合治理工作。
> 县以上社会治安综合治理委员会应当设立奖励基金，用于奖励对维护社会治安秩序作出突出贡献的单位和个人。

[第 6 条 · 财政预算、单位经费与基金设立 · 查看 Lean 形式化](宁夏回族自治区社会治安综合治理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算、单位经费与基金设立。各级政府应列入财政预算，国家机关、社会团体和企事业单位应安排必要经费，县以上委员会应设立奖励基金。 -/
def fundingAdministration
    (government coveredOrganization countyCommittee budget allocation fund : Bool) : Bool :=
  (!government || budget) && (!coveredOrganization || allocation) &&
    (!countyCommittee || fund)

theorem countyFundRequiredAlongsideFunding (budget allocation fund : Bool) :
    fundingAdministration true true true budget allocation fund =
      (budget && allocation && fund) := by
  cases budget <;> cases allocation <;> cases fund <;> decide

example : fundingAdministration true true true true true true = true := by decide
example : fundingAdministration true true true true true false = false := by decide
example : fundingAdministration true true false true false false = false := by decide
```

</details>

### [宁夏回族自治区社会科学普及条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906)

索引公布日 2012-08-01，施行日 2012-10-01。

> 第七条　各级人民政府应当加强对社会科学普及工作的领导，将社会科学普及工作纳入国民经济和社会发展规划及年度计划，制定促进社会科学普及工作发展的具体措施，为开展社会科学普及工作提供保障。
> 县级以上人民政府应当建立社会科学普及工作协调制度，加强对社会科学普及工作的组织协调和督促检查。

[第 7 条 · 第一款规划和计划义务 · 查看 Lean 形式化](宁夏回族自治区社会科学普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款规划和计划义务。各级政府都应将社会科学普及工作纳入国民经济和社会发展规划及年度计划，本模型仅检查这两个纳入事项。 -/
def plansIncludePopularization (developmentPlan annualPlan : Bool) : Bool :=
  developmentPlan && annualPlan

theorem annual_plan_alone_insufficient :
    plansIncludePopularization false true = false := rfl

example : plansIncludePopularization true true = true := rfl
example : plansIncludePopularization true false = false := rfl
```

</details>

> 第十七条　社会科学普及经费和捐赠款物应当用于社会科学普及事业，任何组织和个人不得挪用、挤占和截留。

[第 17 条 · 经费和捐赠款物的用途 · 查看 Lean 形式化](宁夏回族自治区社会科学普及条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费和捐赠款物的用途。同时检查是否用于社会科学普及事业，以及是否存在挪用、挤占或截留。 -/
def properUse (forPopularization diverted crowdedOut withheld : Bool) : Bool :=
  forPopularization && !(diverted || crowdedOut || withheld)

theorem withholding_fails_use_check (diverted crowdedOut : Bool) :
    properUse true diverted crowdedOut true = false := by
  cases diverted <;> cases crowdedOut <;> rfl

example : properUse true false false false = true := rfl
example : properUse true false true false = false := rfl
```

</details>

### [宁夏回族自治区禁毒条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第三条　县级以上人民政府应当将禁毒工作纳入国民经济和社会发展规划，制定专项规划和年度计划。
> 县级以上人民政府应当将禁毒工作经费列入本级财政预算，建立稳定的经费保障机制。

[第 3 条 · 县级以上人民政府的行政规划和经费 · 查看 Lean 形式化](宁夏回族自治区禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的行政规划和经费。县级以上人民政府应当统筹发展规划、专项规划和年度计划，并在本级财政预算中安排经费及建立稳定保障机制。 -/
def fundingDutyMet (includedInOwnBudget stableFundingMechanism : Bool) : Bool :=
  includedInOwnBudget && stableFundingMechanism

theorem budgetAloneDoesNotSatisfyFundingDuty :
    fundingDutyMet true false = false := by decide

example : fundingDutyMet true true = true := by decide
example : fundingDutyMet false true = false := by decide
```

</details>

> 第八条　县级以上人民政府及其教育主管部门应当加强对学校禁毒教育工作的组织领导，将禁毒教育纳入学校教育教学内容和考试内容并进行督导。学校每学期安排禁毒教育不少于两课时。
> 公安、司法行政、卫生健康、市场监督管理等主管部门应当协助教育主管部门、学校开展禁毒教育，推动学校禁毒教育与家庭、社会禁毒教育有效衔接。
> 学校禁毒教育工作应当接受所在地教育主管部门和禁毒委员会办公室的指导和监督。

[第 8 条 · 学校公益教育课时 · 查看 Lean 形式化](宁夏回族自治区禁毒条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校公益教育课时。学校每学期应安排至少两课时的专题教育。 -/
def termHoursMeetRequirement (hours : Nat) : Prop :=
  2 ≤ hours

theorem fewerThanTwoHoursFailsTermRequirement (hours : Nat) (shortfall : hours < 2) :
    ¬ termHoursMeetRequirement hours := by
  exact Nat.not_le_of_gt shortfall

example : termHoursMeetRequirement 2 := by unfold termHoursMeetRequirement; decide
example : ¬ termHoursMeetRequirement 1 := by unfold termHoursMeetRequirement; decide
```

</details>

### [宁夏回族自治区禁牧封育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797)

索引公布日 2011-01-07，施行日 2011-03-01。

> 第十九条　县级以上人民政府农牧、林业主管部门和乡（镇）人民政府应当建立禁牧区域的巡查制度、举报制度和情况通报制度，加强对禁牧封育工作的监督检查。
> 对违反本条例规定的行为，公民有权举报；接到举报的农牧、林业主管部门或者乡（镇）人民政府应当及时受理查处。

[第 19 条 · 举报受理查处 · 查看 Lean 形式化](宁夏回族自治区禁牧封育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报受理查处。农牧主管部门、林业主管部门或者乡镇人民政府收到违反本条例行为的举报时，应当及时受理查处。 -/
def timelyHandlingRequired
    (reportsViolation received agricultureDepartment forestryDepartment townshipGovernment : Bool) : Bool :=
  reportsViolation && received && (agricultureDepartment || forestryDepartment || townshipGovernment)

theorem listedRecipientHandlesReport (agricultureDepartment forestryDepartment townshipGovernment : Bool)
    (listed : (agricultureDepartment || forestryDepartment || townshipGovernment) = true) :
    timelyHandlingRequired true true agricultureDepartment forestryDepartment townshipGovernment = true := by
  simpa [timelyHandlingRequired] using listed

example : timelyHandlingRequired true true false true false = true := by decide
example : timelyHandlingRequired true false true false false = false := by decide
```

</details>

> 第二十三条　违反本条例第九条第二项规定，破坏、擅自移动禁牧标志、围栏设施的，由县级以上人民政府农牧、林业主管部门或者乡（镇）人民政府责令限期恢复原状，并处一百元以上二千元以下的罚款；逾期不恢复的，由农牧、林业主管部门按照各自职责代为恢复，所需费用由违法者承担。

[第 23 条 · 设施破坏或擅自移动的罚款及代为恢复条件 · 查看 Lean 形式化](宁夏回族自治区禁牧封育条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施破坏或擅自移动的罚款及代为恢复条件。破坏或者擅自移动有关标志、围栏设施的罚款为一百元以上二千元以下。责任人逾期不恢复时，由农牧、林业主管部门按职责代为恢复，费用由违法者承担。 -/
def facilityFineAllowed (yuan : Nat) : Prop :=
  100 ≤ yuan ∧ yuan ≤ 2000

def substituteRestorationRequired (deadlinePassed restored : Bool) : Bool :=
  deadlinePassed && !restored

theorem facilityFineWithinBounds (yuan : Nat) (allowed : facilityFineAllowed yuan) :
    100 ≤ yuan ∧ yuan ≤ 2000 := allowed

theorem substituteRestorationWhenOverdue :
    substituteRestorationRequired true false = true := rfl

example : facilityFineAllowed 100 ∧ facilityFineAllowed 2000 := by
  unfold facilityFineAllowed
  decide
example : ¬ facilityFineAllowed 2001 := by unfold facilityFineAllowed; decide
example : substituteRestorationRequired true true = false := by decide
```

</details>

### [宁夏回族自治区私营企业工会条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140)

索引公布日 2000-11-17，施行日 2001-01-01。

> 第六条　私营企业有工会会员十人以上的，建立基层工会委员会；不足十人的，设组织员一人，组织会员开展工作；有会员一百五十人以上的，设专职工会主席或者副主席。
> 私营企业中少数民族工会会员较多的，工会委员会中应有少数民族委员。
> 私营企业工会有女职工会员十人以上的，工会应当成立女职工委员会，女职工会员不足十人的，推选产生一名女职工委员。

[第 6 条 · 私营企业工会组织与岗位的会员人数门槛 · 查看 Lean 形式化](宁夏回族自治区私营企业工会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私营企业工会组织与岗位的会员人数门槛。分别以工会会员总人数和女职工会员人数确定委员会、组织员、专职岗位及女职工委员要求。 -/
def grassrootsCommitteeRequired (memberCount : Nat) : Prop := 10 ≤ memberCount
def singleOrganizerRequired (memberCount : Nat) : Prop := memberCount < 10
def fullTimeOfficerRequired (memberCount : Nat) : Prop := 150 ≤ memberCount
def womenCommitteeRequired (womenMemberCount : Nat) : Prop := 10 ≤ womenMemberCount
def singleWomanRepresentativeRequired (womenMemberCount : Nat) : Prop :=
  womenMemberCount < 10

theorem fullTimeOfficerRequiresCommittee (members : Nat)
    (h : fullTimeOfficerRequired members) : grassrootsCommitteeRequired members :=
  Nat.le_trans (by decide : 10 ≤ 150) h

example : fullTimeOfficerRequired 150 := by
  unfold fullTimeOfficerRequired
  decide

example : ¬ womenCommitteeRequired 9 := by
  unfold womenCommitteeRequired
  decide
```

</details>

> 第十七条　私营企业工会主席、副主席任职期间未经本工会委员会并报上一级工会组织同意，私营企业不得解除其劳动合同。
> 私营企业调动、处分、辞退担任工会主席、副主席的职工，应当事先征得上一级工会的同意。

[第 17 条 · 私营企业工会主席、副主席任职期间劳动合同解除程序 · 查看 Lean 形式化](宁夏回族自治区私营企业工会条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私营企业工会主席、副主席任职期间劳动合同解除程序。以任职期间解除劳动合同为范围，检查本工会委员会同意和报上一级工会组织同意两项条件。 -/
def terminationConsentSatisfied (committeeConsent upperUnionConsent : Bool) : Bool :=
  committeeConsent && upperUnionConsent

theorem committeeConsentCannotBeOmitted :
    terminationConsentSatisfied false true = false := rfl

example : terminationConsentSatisfied true true = true := rfl
example : terminationConsentSatisfied true false = false := rfl
```

</details>

### [宁夏回族自治区科学技术协会条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd)

索引公布日 2000-07-21，施行日 2000-10-01。

> 第十条　各级科协代表大会和它选举产生的委员会是本级科协的领导机构，变更或者撤销选举产生的科协领导机构，必须按照科协章程规定程序进行，并报上一级科协备案。

[第 10 条 · 选举产生的科协领导机构的变更及撤销 · 查看 Lean 形式化](宁夏回族自治区科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举产生的科协领导机构的变更及撤销。变更或撤销选举产生的领导机构，必须按科协章程程序进行并向上一级科协备案。 -/
def leadershipProcedureSatisfied
    (elected changed revoked followedCharter filedWithUpperAssociation : Bool) : Bool :=
  !(elected && (changed || revoked)) || (followedCharter && filedWithUpperAssociation)

theorem electedLeadershipChangeRequiresFiling
    (revoked followedCharter filedWithUpperAssociation : Bool)
    (satisfied : leadershipProcedureSatisfied true true revoked followedCharter
      filedWithUpperAssociation = true) : filedWithUpperAssociation = true := by
  cases filedWithUpperAssociation <;> cases followedCharter <;> cases revoked <;>
    simp_all [leadershipProcedureSatisfied]

example : leadershipProcedureSatisfied true false true true true = true := by decide
example : leadershipProcedureSatisfied true false true true false = false := by decide
```

</details>

> 第二十四条　各级人民政府划拨给科协的经费应当列入年度财政预算；对科协科普专项经费的投入，应当随着财政收入的增加予以增加。
> 科协经费的收支接受财政、审计部门的监督和检查。

[第 24 条 · 年度财政预算和科普专项经费增量 · 查看 Lean 形式化](宁夏回族自治区科学技术协会条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度财政预算和科普专项经费增量。政府划拨给科协的经费列入年度财政预算，财政收入增加时科普专项经费投入也应增加。 -/
def associationBudgetRequirements
    (allocated includedInAnnualBudget : Bool)
    (oldRevenue newRevenue oldFunding newFunding : Nat) : Prop :=
  (allocated = true → includedInAnnualBudget = true) ∧
    (oldRevenue < newRevenue → oldFunding < newFunding)

theorem risingRevenueRequiresHigherOutreachFunding
    (allocated includedInAnnualBudget : Bool)
    (oldRevenue newRevenue oldFunding newFunding : Nat)
    (requirements : associationBudgetRequirements allocated includedInAnnualBudget
      oldRevenue newRevenue oldFunding newFunding)
    (revenueRose : oldRevenue < newRevenue) : oldFunding < newFunding :=
  requirements.2 revenueRose

example : associationBudgetRequirements true true 100 110 10 11 := by
  unfold associationBudgetRequirements
  decide

example : ¬ associationBudgetRequirements true true 100 110 10 10 := by
  unfold associationBudgetRequirements
  decide

example : ¬ associationBudgetRequirements true false 100 100 10 10 := by
  unfold associationBudgetRequirements
  decide
```

</details>

### [宁夏回族自治区科学技术普及条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf)

索引公布日 2026-09-24，施行日 2026-11-01。

> 第二十六条　综合类报纸、期刊、广播电台、电视台应当开设科普专栏、栏目或者转播科普节目，开展公益科普宣传，发布科普公益广告。综合性互联网平台应当开设科普网页或者科普专区。

[第 26 条 · 综合类传统媒体和综合性互联网平台的科普发布 · 查看 Lean 形式化](宁夏回族自治区科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合类传统媒体和综合性互联网平台的科普发布。综合类传统媒体可在设置科普专栏栏目和转播科普节目之间选择，并须开展公益科普宣传与发布科普公益广告。综合性互联网平台须设置科普网页或专区。 -/
def generalMediaScienceOutreach (column rebroadcast publicity publicAds : Bool) : Bool :=
  (column || rebroadcast) && publicity && publicAds

def generalPlatformScienceOutreach (webpage dedicatedArea : Bool) : Bool :=
  webpage || dedicatedArea

theorem rebroadcast_preserves_publicity_requirements (column publicity publicAds : Bool) :
    generalMediaScienceOutreach column true publicity publicAds = (publicity && publicAds) := by
  simp [generalMediaScienceOutreach]

example : generalMediaScienceOutreach false true true true = true := by decide
example : generalMediaScienceOutreach true false true false = false := by decide
example : generalPlatformScienceOutreach false true = true := by decide
example : generalPlatformScienceOutreach false false = false := by decide
```

</details>

> 第四十一条　县级以上人民政府根据需要组织建设综合型科普场馆和专业型科普场馆，加强对现有科普场馆、设施的利用、维修和改造升级；暂无条件建设的，应当配备流动科技馆或者科普大篷车。
> 政府投资建设的科普场馆应当配备必要的专职人员，常年免费向公众开放，并不得擅自改为他用。
> 鼓励国家机关、企业事业单位、社会组织等将其具有科普功能的展馆、展厅向青少年开放，推动科普资源有效利用。

[第 41 条 · 暂无条件建设科普场馆的替代配备及政府投资场馆管理 · 查看 Lean 形式化](宁夏回族自治区科学技术普及条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂无条件建设科普场馆的替代配备及政府投资场馆管理。暂无条件建设时须配备流动科技馆或科普大篷车。政府投资场馆须配备必要的专职人员，常年向公众免费开放，且不得擅自改为他用。 -/
def scienceVenueFallback (canBuild mobileMuseum scienceCaravan : Bool) : Bool :=
  canBuild || mobileMuseum || scienceCaravan

def publiclyFundedVenueManagement (necessaryStaff freeYearRound unauthorizedRepurposing : Bool) : Bool :=
  necessaryStaff && freeYearRound && !unauthorizedRepurposing

theorem science_caravan_satisfies_fallback (mobileMuseum : Bool) :
    scienceVenueFallback false mobileMuseum true = true := by
  simp [scienceVenueFallback]

example : scienceVenueFallback false true false = true := by decide
example : scienceVenueFallback false false false = false := by decide
example : publiclyFundedVenueManagement true true false = true := by decide
example : publiclyFundedVenueManagement true true true = false := by decide
```

</details>

### [宁夏回族自治区科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第二十三条　利用财政性资金设立的科学技术研究开发机构、高等学校等获得的职务科技成果，应当依法将不低于百分之八十的转化净收入作为对完成、转化职务科技成果做出重要贡献的集体和个人的奖励和报酬，其中对研发和成果转化做出主要贡献人员的奖励份额不低于奖励总额的百分之五十。
> 科学技术研究开发机构、高等学校等单位的科学技术人员开展技术开发、技术咨询、技术服务等活动，可以按照科技成果转化有关规定提取奖酬金。

[第 23 条 · 第一款关于规定范围内职务科技成果的转化奖酬比例 · 查看 Lean 形式化](宁夏回族自治区科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款关于规定范围内职务科技成果的转化奖酬比例。利用财政性资金设立的科研机构、高等学校等取得的职务科技成果，奖励报酬至少占转化净收入的百分之八十，主要贡献人员的份额至少占奖励总额的百分之五十。以同一最小货币单位计量各金额。 -/
def conversionRewardMinimums (netIncome totalRewards principalRewards : Nat) : Prop :=
  4 * netIncome ≤ 5 * totalRewards ∧ totalRewards ≤ 2 * principalRewards

theorem principalContributorsReceiveAtLeastFortyPercent
    {netIncome totalRewards principalRewards : Nat}
    (h : conversionRewardMinimums netIncome totalRewards principalRewards) :
    2 * netIncome ≤ 5 * principalRewards := by
  obtain ⟨totalMinimum, principalMinimum⟩ := h
  omega

example : conversionRewardMinimums 100 80 40 := by
  unfold conversionRewardMinimums
  decide

example : ¬ conversionRewardMinimums 100 90 44 := by
  unfold conversionRewardMinimums
  decide
```

</details>

> 第四十四条　县级以上人民政府应当建立科学技术人员创新创业容错免责机制。
> 对承担财政性资金支持的探索性强、风险高的科学技术研究开发项目的科学技术人员，原始记录等能够证明已经履行了勤勉尽责义务仍不能完成该项目的，予以免责。

[第 44 条 · 第二款关于承担特定科研项目的科学技术人员免责 · 查看 Lean 形式化](宁夏回族自治区科学技术进步条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款关于承担特定科研项目的科学技术人员免责。项目受到财政性资金支持且探索性强、风险高，项目仍未能完成，原始记录等能够证明承担人员已履行勤勉尽责义务时，予以免责。 -/
def researchFailureExemption
    (fiscalFunding highlyExploratory highRisk projectUncompleted evidenceOfDueDiligence : Bool) :
    Bool :=
  fiscalFunding && highlyExploratory && highRisk && projectUncompleted && evidenceOfDueDiligence

theorem exemptionRequiresEvidenceOfDueDiligence
    (funded exploratory risky uncompleted : Bool) :
    researchFailureExemption funded exploratory risky uncompleted false = false := by
  simp [researchFailureExemption]

example : researchFailureExemption true true true true true = true := by decide

example : researchFailureExemption true true false true true = false := by decide
```

</details>

### [宁夏回族自治区突发事件应对条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82)

索引公布日 2025-09-29，施行日 2025-09-29。

> 第七条　县级以上人民政府应当将突发事件应对工作所需经费列入财政预算，保证突发事件应对需要。
> 鼓励公民、法人和其他组织为突发事件处置工作提供物资、资金、技术支持和捐赠。

[第 7 条 · 经费预算保障 · 查看 Lean 形式化](宁夏回族自治区突发事件应对条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费预算保障。县级以上人民政府应当将应对工作所需经费列入财政预算，保证应对需要。 -/
def budgetDutySatisfied7
    (atLeastCounty includesRequiredFunding coversResponseNeeds : Bool) : Bool :=
  !atLeastCounty || (includesRequiredFunding && coversResponseNeeds)

theorem budgetMustCoverResponseNeeds (included sufficient : Bool) :
    budgetDutySatisfied7 true included sufficient = true ↔
    included = true ∧ sufficient = true := by
  cases included <;> cases sufficient <;> decide

example : budgetDutySatisfied7 true true true = true := by decide
example : budgetDutySatisfied7 true true false = false := by decide
```

</details>

> 第三十五条　县级以上人民政府及其部门为应对突发事件的紧急需要，可以征用单位和个人的设备、设施、场地、交通工具等财产。被征用的财产在使用完毕或者突发事件应急处置工作结束后，应当及时返还。财产被征用或者征用后毁损、灭失的，应当给予公平、合理的补偿。

[第 35 条 · 征用财产的返还和补偿 · 查看 Lean 形式化](宁夏回族自治区突发事件应对条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征用财产的返还和补偿。使用完毕或应急处置结束后应当及时返还被征用财产。财产被征用或征用后毁损、灭失的，应当给予公平合理的补偿。 -/
def promptReturnRequired35 (requisitioned useFinished responseEnded : Bool) : Bool :=
  requisitioned && (useFinished || responseEnded)

def fairReasonableCompensationRequired35 (requisitioned : Bool) : Bool :=
  requisitioned

theorem returnAfterUseEvenBeforeResponseEnds :
    promptReturnRequired35 true true false = true := by decide

example : promptReturnRequired35 true false true = true := by decide
example : promptReturnRequired35 true false false = false := by decide
example : fairReasonableCompensationRequired35 true = true := by decide
```

</details>

### [宁夏回族自治区粮食安全保障条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200)

索引公布日 2025-11-21，施行日 2026-01-01。

> 第二十二条　自治区人民政府应当建立粮食风险基金，主要用于支持粮食储备、维护粮食流通秩序、稳定粮食市场等。
> 设区的市、县（市、区）人民政府可以根据实际建立粮食风险基金。

[第 22 条 · 自治区、设区的市和县级政府建立粮食风险基金 · 查看 Lean 形式化](宁夏回族自治区粮食安全保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治区、设区的市和县级政府建立粮食风险基金。自治区政府应当建立基金，设区的市和县级政府可以根据实际建立。 -/
inductive Article22GovernmentLevel where
  | region
  | cityWithDistricts
  | county

def Article22MayEstablish
    (level : Article22GovernmentLevel) (localCircumstancesSupport : Bool) : Bool :=
  match level with
  | .region => true
  | .cityWithDistricts | .county => localCircumstancesSupport

def Article22MustEstablish (level : Article22GovernmentLevel) : Bool :=
  match level with
  | .region => true
  | .cityWithDistricts | .county => false

theorem article22_region_must_establish (localCircumstancesSupport : Bool) :
    Article22MustEstablish .region = true ∧
      Article22MayEstablish .region localCircumstancesSupport = true :=
  ⟨rfl, rfl⟩

example : Article22MayEstablish .cityWithDistricts true = true := rfl

example : Article22MustEstablish .cityWithDistricts = false := rfl
```

</details>

> 第二十四条　县级以上人民政府农业农村、粮食和储备、市场监督管理等有关部门应当加强粮食质量检验能力建设，依法开展粮食生产、储备、流通、加工等环节的粮食质量安全监督管理工作，完善保障粮食质量安全的相关风险监测、检验和追溯等制度。
> 开展保障粮食质量安全风险监测、检验等检查活动所需的必要合理费用，应当列入本级财政预算。

[第 24 条 · 保障粮食质量安全的检查费用预算 · 查看 Lean 形式化](宁夏回族自治区粮食安全保障条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保障粮食质量安全的检查费用预算。费用来自保障粮食质量安全的检查活动，并且必要、合理时，应列入本级财政预算。 -/
def Article24BudgetRequired
    (forGrainQualitySafetyCheck necessary reasonable : Bool) : Prop :=
  forGrainQualitySafetyCheck = true ∧ necessary = true ∧ reasonable = true

theorem article24_qualifying_cost_budgeted {c n r : Bool}
    (hCheck : c = true) (hNecessary : n = true) (hReasonable : r = true) :
    Article24BudgetRequired c n r :=
  ⟨hCheck, hNecessary, hReasonable⟩

example : Article24BudgetRequired true true true := by
  unfold Article24BudgetRequired
  decide

example : ¬ Article24BudgetRequired true true false := by
  unfold Article24BudgetRequired
  decide
```

</details>

### [宁夏回族自治区精神卫生条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a)

索引公布日 2025-07-31，施行日 2025-09-01。

> 第二十三条　县级以上人民政府及其有关部门应当采取有效措施，扶持有劳动能力的精神障碍患者从事力所能及的劳动，并为已经康复的人员提供职业技能培训和就业指导。
> 病情稳定的精神障碍患者有就业意愿且具备就业能力的，精神障碍社区康复机构可以推荐其就业，并协助做好就业引导。
> 对安排精神障碍患者就业的用人单位，依法给予税收优惠，并按照规定在生产、经营、技术、资金、物资、场地等方面给予扶持。

[第 23 条 · 第二款社区康复机构推荐就业条件 · 查看 Lean 形式化](宁夏回族自治区精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款社区康复机构推荐就业条件。第二款规定的推荐就业以病情稳定、有就业意愿且具备就业能力为条件。 -/
def eligibleForEmploymentRecommendation (stable willing able : Bool) : Bool :=
  stable && willing && able

theorem employmentRecommendationWithCapacity (stable willing : Bool) :
    eligibleForEmploymentRecommendation stable willing true = true ↔
      stable = true ∧ willing = true := by
  cases stable <;> cases willing <;> decide

example : eligibleForEmploymentRecommendation true true true = true := rfl
example : eligibleForEmploymentRecommendation true true false = false := rfl
```

</details>

> 第三十条　县级人民政府应当落实严重精神障碍患者监护补贴制度，引导、督促监护人履行监护责任，并可以根据实际情况对补贴标准和范围实行动态调整。
> 鼓励有条件的县级以上人民政府及有关部门为严重精神障碍患者购买第三方责任保险。

[第 30 条 · 监护补贴制度动态调整 · 查看 Lean 形式化](宁夏回族自治区精神卫生条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护补贴制度动态调整。县级人民政府可根据实际情况动态调整监护补贴标准和范围。 -/
inductive SubsidyAdjustment where
  | standard | scope | both

def withinSubsidyAdjustmentAuthorization (countyGovernment basedOnCircumstances : Bool)
    (_subject : SubsidyAdjustment) : Bool :=
  countyGovernment && basedOnCircumstances

theorem countyMayAdjustSubsidyBasedOnCircumstances (subject : SubsidyAdjustment) :
    withinSubsidyAdjustmentAuthorization true true subject = true :=
  rfl

example : withinSubsidyAdjustmentAuthorization true true .both = true := rfl
example : withinSubsidyAdjustmentAuthorization true false .scope = false := rfl
```

</details>

### [宁夏回族自治区结核病防治条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442)

索引公布日 2002-07-25。

> 第四条　各级人民政府应当加强对结核病防治工作的领导，将结核病防治工作纳入国民经济和社会发展规划。

[第 4 条 · 政府领导与发展规划 · 查看 Lean 形式化](宁夏回族自治区结核病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府领导与发展规划。各级人民政府应当加强领导，并将相关工作纳入国民经济和社会发展规划。 -/
def governmentPlanning (strengthensLeadership includesInDevelopmentPlan : Bool) : Prop :=
  (strengthensLeadership && includesInDevelopmentPlan) = true

theorem governmentPlanning_leadershipAloneInsufficient :
    ¬ governmentPlanning true false := by simp [governmentPlanning]

example : governmentPlanning true true := by simp [governmentPlanning]
example : ¬ governmentPlanning false true := by simp [governmentPlanning]
```

</details>

> 第三十四条　当事人对卫生行政部门的行政处罚决定不服的，可以依法申请行政复议；也可以依法向人民法院起诉。

[第 34 条 · 行政处罚救济 · 查看 Lean 形式化](宁夏回族自治区结核病防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚救济。当事人对卫生行政部门的行政处罚决定不服时，可以依法申请行政复议或者依法向人民法院起诉。 -/
inductive PenaltyRemedy where
  | reconsideration
  | litigation

def penaltyRemedy (contestsDecision meetsReviewRequirements meetsSuitRequirements : Bool)
    (route : PenaltyRemedy) : Prop :=
  (contestsDecision && match route with
    | .reconsideration => meetsReviewRequirements
    | .litigation => meetsSuitRequirements) = true

theorem penaltyRemedy_bothRoutesAvailable (route : PenaltyRemedy) :
    penaltyRemedy true true true route := by
  cases route <;> simp [penaltyRemedy]

example : penaltyRemedy true true false .reconsideration := by simp [penaltyRemedy]
example : ¬ penaltyRemedy true true false .litigation := by simp [penaltyRemedy]
```

</details>

### [宁夏回族自治区统计管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc)

索引公布日 2017-03-30，施行日 2017-03-30。

> 第三条　  县级以上人民政府应当设立统计部门，主管本行政区域内的统计工作；乡（镇）人民政府和街道办事处应当配备统计人员，负责做好管辖范围内的统计工作。\
> 县级以上人民政府的其他工作部门，应当设置统计机构或者配备统计人员，并指定统计负责人，组织和协调本部门及所属单位的统计工作。\
> 企业事业组织应当设立统计机构或者配备专职、兼职统计人员，并指定统计负责人，负责做好本单位的统计工作。\

[第 3 条 · 企业事业组织统计机构及人员配备 · 查看 Lean 形式化](宁夏回族自治区统计管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业事业组织统计机构及人员配备。企业事业组织须设立统计机构或配备专职、兼职统计人员，并指定统计负责人。 -/
def enterpriseStatisticsStaffing (hasInstitution hasFullTimeStaff
    hasPartTimeStaff hasDesignatedLead : Bool) : Bool :=
  (hasInstitution || hasFullTimeStaff || hasPartTimeStaff) && hasDesignatedLead

theorem partTimeStaffWithDesignatedLead (institution fullTime : Bool) :
    enterpriseStatisticsStaffing institution fullTime true true = true := by
  simp [enterpriseStatisticsStaffing]

example : enterpriseStatisticsStaffing true false false true = true := by decide
example : enterpriseStatisticsStaffing true true true false = false := by decide
```

</details>

> 第二十二条　  违反本条例，擅自编制、公布和翻印县级以上行政区域基本统计资料、制发非法统计报表的或者不建立统计原始记录、原始凭证、统计台账的，由县级以上人民政府统计部门责令改正，属于国家工作人员的，对直接负责的主管人员和其他直接责任人员，依法给予处分。\

[第 22 条 · 统计资料管理违法行为的纠正与处分 · 查看 Lean 形式化](宁夏回族自治区统计管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统计资料管理违法行为的纠正与处分。所列统计违法行为触发县级以上人民政府统计部门责令改正。属于国家工作人员的直接负责主管人员和其他直接责任人员依法受处分。 -/
def statisticsCorrectionRequired (unauthorizedCompilation unauthorizedPublication
    unauthorizedReprint illegalForms missingOriginalRecords missingOriginalVouchers
    missingStatisticsLedger : Bool) : Bool :=
  unauthorizedCompilation || unauthorizedPublication || unauthorizedReprint ||
    illegalForms || missingOriginalRecords || missingOriginalVouchers ||
    missingStatisticsLedger

def statisticsDisciplineRequired (violation stateEmployee responsibleSupervisor
    otherDirectlyResponsible : Bool) : Bool :=
  violation && stateEmployee && (responsibleSupervisor || otherDirectlyResponsible)

theorem disciplineRequiresStateEmployee (violation supervisor other : Bool) :
    statisticsDisciplineRequired violation false supervisor other = false := by
  simp [statisticsDisciplineRequired]

example : statisticsDisciplineRequired
    (statisticsCorrectionRequired false false false true false false false)
    true false true = true := by decide
example : statisticsDisciplineRequired
    (statisticsCorrectionRequired false false false false false false true)
    true false false = false := by decide
```

</details>

### [宁夏回族自治区绿色建筑发展条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第八条　绿色建筑按照技术应用水平和评价要求，由低到高划分为基本级、一星级、二星级、三星级四个等级。
> 国土空间规划确定的城镇建设用地范围内新建民用建筑，按照绿色建筑标准进行规划、设计、建设。
> 使用国有资金投资或者国家融资的大型公共建筑，应当采用二星级以上绿色建筑标准进行规划、设计、建设。鼓励其他建筑按照二星级以上绿色建筑标准进行建设。

[第 8 条 · 新建民用建筑及大型公共建筑的绿色建筑等级 · 查看 Lean 形式化](宁夏回族自治区绿色建筑发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建民用建筑及大型公共建筑的绿色建筑等级。用零表示基本级，一级至三级表示一至三星级，按规划区、新建民用属性和大型公共建筑资金条件确定最低等级。 -/
def minimumGreenStars (urbanConstructionLand newCivil largePublic stateFunds stateFinancing : Bool) :
    Option Nat :=
  if largePublic && (stateFunds || stateFinancing) then some 2
  else if urbanConstructionLand && newCivil then some 0
  else none

theorem state_financed_large_public_minimum (urbanConstructionLand newCivil stateFunds : Bool) :
    minimumGreenStars urbanConstructionLand newCivil true stateFunds true = some 2 := by
  cases stateFunds <;> rfl

example : minimumGreenStars true true false false false = some 0 := rfl
example : minimumGreenStars false true false true false = none := rfl
```

</details>

> 第二十八条　鼓励城镇集中开发建设的区域规划建设区域建筑能源供应系统、城市再生水系统和雨水综合利用系统。
> 规划用地面积二万平方米以上的新建建筑同步建设雨水收集利用系统。

[第 28 条 · 新建建筑同步建设雨水收集利用系统 · 查看 Lean 形式化](宁夏回族自治区绿色建筑发展条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建建筑同步建设雨水收集利用系统。以规划用地面积二万平方米为含本数门槛，仅对新建建筑触发同步建设。 -/
def requiresRainwaterCollection (newBuilding : Bool) (plannedSquareMetres : Nat) : Prop :=
  newBuilding = true ∧ 20000 ≤ plannedSquareMetres

theorem new_building_at_or_above_threshold (plannedSquareMetres : Nat)
    (threshold : 20000 ≤ plannedSquareMetres) :
    requiresRainwaterCollection true plannedSquareMetres := ⟨rfl, threshold⟩

example : requiresRainwaterCollection true 20000 := by unfold requiresRainwaterCollection; decide
example : ¬ requiresRainwaterCollection true 19999 := by unfold requiresRainwaterCollection; decide
example : ¬ requiresRainwaterCollection false 25000 := by unfold requiresRainwaterCollection; decide
```

</details>

### [宁夏回族自治区老年人权益保障条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d)

索引公布日 2018-11-29，施行日 2019-01-01。

> 第十二条　赡养人应当履行经济上供养老年人的义务,确保老年人享受不低于家庭平均生活水平；对低收入单独居住的老年人，赡养人应当按月或者按照约定时间给付赡养费，提供生活必需品。

[第 12 条 · 低收入单独居住老年人的赡养费与生活必需品 · 查看 Lean 形式化](宁夏回族自治区老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低收入单独居住老年人的赡养费与生活必需品。对低收入且单独居住的老年人，给付赡养费可按月或按约定时间，同时应提供生活必需品。 -/
def specificSupportSatisfied
    (lowIncome livesAlone paidMonthly paidAsAgreed necessitiesProvided : Bool) : Bool :=
  !(lowIncome && livesAlone) || ((paidMonthly || paidAsAgreed) && necessitiesProvided)

theorem necessitiesRequiredAlongsideSupport (paidMonthly paidAsAgreed : Bool) :
    specificSupportSatisfied true true paidMonthly paidAsAgreed false = false := by
  cases paidMonthly <;> cases paidAsAgreed <;> decide

example : specificSupportSatisfied true true false true true = true := by decide
example : specificSupportSatisfied true true false false true = false := by decide
```

</details>

> 第十七条　老年人与子女或者其他亲属共同出资购买、建造的房屋，老年人依法享有相应的房屋所有权和居住权。老年人将其名下唯一住房转让给子女或者其他赡养人的，子女或者其他赡养人应当保证老年人继续居住的权利。

[第 17 条 · 转让名下唯一住房后的继续居住保障 · 查看 Lean 形式化](宁夏回族自治区老年人权益保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转让名下唯一住房后的继续居住保障。老年人将名下唯一住房转让给子女或其他赡养人时，受让人应保证其继续居住。 -/
def mustPreserveResidence
    (soleDwelling transferred transfereeChild transfereeOtherSupporter : Bool) : Bool :=
  soleDwelling && transferred && (transfereeChild || transfereeOtherSupporter)

theorem childTransfereeMustPreserveResidence (otherSupporter : Bool) :
    mustPreserveResidence true true true otherSupporter = true := by
  cases otherSupporter <;> decide

example : mustPreserveResidence true true false true = true := by decide
example : mustPreserveResidence false true true false = false := by decide
```

</details>

### [宁夏回族自治区节约用水条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1)

索引公布日 2025-03-28，施行日 2025-05-01。

> 第十三条　依法制定地方用水定额，由自治区人民政府有关行业主管部门提出，经本级水行政、标准化主管部门审核同意后，由自治区人民政府公布，并按照规定报送备案。
> 用水定额应当根据经济社会发展水平、水资源状况、产业结构变化和技术进步等情况适时修订。

[第 13 条 · 地方用水定额制定 · 查看 Lean 形式化](宁夏回族自治区节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方用水定额制定。有关行业主管部门提出定额，经本级水行政及标准化主管部门审核同意后，由自治区人民政府公布并按规定备案。 -/
def quotaProcedure (industryProposal : Bool) (waterApproval standardsApproval publication : Nat)
    (publishedByRegion filedAsRequired : Bool) : Prop :=
  industryProposal = true ∧ waterApproval < publication ∧ standardsApproval < publication ∧
    publishedByRegion = true ∧ filedAsRequired = true
theorem publicationBeforeApprovalInsufficient
    (proposed published filed : Bool) (waterApproval standardsApproval publication : Nat)
    (early : publication ≤ waterApproval ∨ publication ≤ standardsApproval) :
    ¬ quotaProcedure proposed waterApproval standardsApproval publication published filed := by
  intro compliance
  cases early with
  | inl water => exact Nat.not_lt_of_ge water compliance.2.1
  | inr standards => exact Nat.not_lt_of_ge standards compliance.2.2.1
example : quotaProcedure true 1 2 3 true true := by unfold quotaProcedure; decide
example : ¬ quotaProcedure true 1 4 3 true true := by unfold quotaProcedure; decide
example : ¬ quotaProcedure true 1 2 3 true false := by unfold quotaProcedure; decide
```

</details>

> 第三十一条　县级以上人民政府有关部门应当加强对公共供水管网设施运行的监督管理，支持和推动老旧供水管网设施改造。
> 公共供水企业和自建用水管网设施的单位应当加强供水、用水管网设施运行和维护管理，建立供水、用水管网设施漏损控制体系，采取措施控制水的漏损。超出供水管网设施漏损控制国家标准的漏水损失，不得计入公共供水企业定价成本。

[第 31 条 · 供水企业定价成本 · 查看 Lean 形式化](宁夏回族自治区节约用水条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水企业定价成本。超出国家漏损控制标准的漏水损失不得计入公共供水企业定价成本。 -/
def leakageCostRestriction (publicSupplier excessLossIncluded : Bool) (loss standard : Nat) : Prop :=
  publicSupplier = true → standard < loss → excessLossIncluded = false
theorem excessLossInclusionViolates (loss standard : Nat) (above : standard < loss) :
    ¬ leakageCostRestriction true true loss standard := by
  intro compliant
  cases compliant rfl above
example : leakageCostRestriction true false 11 10 := by unfold leakageCostRestriction; decide
example : leakageCostRestriction true true 10 10 := by unfold leakageCostRestriction; decide
example : ¬ leakageCostRestriction true true 11 10 := by unfold leakageCostRestriction; decide
```

</details>

### [宁夏回族自治区行政复议条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f)

索引公布日 2024-08-01，施行日 2024-10-01。

> 第十八条　行政复议机关收到行政复议申请书后，认为申请材料不齐全或者表述不清的，无法判断行政复议申请是否符合《中华人民共和国行政复议法》第三十条第一款规定的，应当自收到申请之日起五日内一次性书面通知申请人补正，并说明理由。
> 申请人应当自收到补正通知之日起十日内提交补正材料。有正当理由不能按期补正的，行政复议机关可以延长合理的补正期限。无正当理由逾期不补正的，视为申请人放弃行政复议申请，并记录在案。

[第 18 条 · 收到补正通知后提交补正材料 · 查看 Lean 形式化](宁夏回族自治区行政复议条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到补正通知后提交补正材料。收到通知后十日内补正，无正当理由逾期未补正视为放弃。 -/
def deemedAbandoned (daysSinceNotice : Nat) (submittedWithinTenDays goodReason : Bool) : Prop :=
  10 < daysSinceNotice ∧ submittedWithinTenDays = false ∧ goodReason = false

theorem goodReasonPreventsDeemedAbandonment (days : Nat) (submitted : Bool) :
    ¬ deemedAbandoned days submitted true := by
  intro h
  cases h.2.2

example : deemedAbandoned 11 false false := by unfold deemedAbandoned; decide
example : ¬ deemedAbandoned 10 false false := by unfold deemedAbandoned; decide
```

</details>

> 第三十九条　行政复议期间，被申请人不得自行向申请人和其他有关单位或者个人收集证据。
> 有下列情形之一的，被申请人经行政复议机构同意，可以补充有关证据：
> （一）被申请人作出行政行为时已经收集，但是因不可抗力等正当事由不能提供；
> （二）申请人或者第三人在行政复议过程中，提出了在被申请人作出行政行为过程中没有提出的理由或者证据。

[第 39 条 · 被申请人补充有关证据的许可条件 · 查看 Lean 形式化](宁夏回族自治区行政复议条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被申请人补充有关证据的许可条件。行政复议机构同意，并且有原证据因正当事由不能提供或复议中新提出理由、证据的情形。 -/
def maySupplementEvidence (consent previouslyCollected validReason newGroundOrEvidence : Bool) : Prop :=
  consent = true ∧ ((previouslyCollected = true ∧ validReason = true) ∨ newGroundOrEvidence = true)

theorem newMaterialAllowsSupplementWithConsent (previouslyCollected validReason : Bool) :
    maySupplementEvidence true previouslyCollected validReason true :=
  ⟨rfl, Or.inr rfl⟩

example : maySupplementEvidence true true true false := by unfold maySupplementEvidence; decide
example : ¬ maySupplementEvidence false true true true := by unfold maySupplementEvidence; decide
```

</details>

### [宁夏回族自治区行政执法监督条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38)

索引公布日 2021-11-30，施行日 2021-11-30。

> 第十五条　行政执法主体应当建立举报、投诉制度，确定受理举报、投诉的机构和人员，公布举报、投诉电话，接受公民、法人和其他组织对其行政执法活动的监督。
> 行政执法主体收到举报、投诉后应当在法定期限内予以答复，没有法定期限的，应当在七个工作日内予以答复。

[第 15 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区行政执法监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。收到举报、投诉后依法定期限答复；没有法定期限时，七个工作日内答复。 -/
def oversightReplyTimely (statutoryLimit : Option Nat) (elapsedDays : Nat) : Prop :=
  match statutoryLimit with
  | some limit => elapsedDays ≤ limit
  | none => elapsedDays ≤ 7

theorem defaultReplyLimitIsSevenWorkingDays {elapsedWorkingDays : Nat}
    (h : oversightReplyTimely none elapsedWorkingDays) : elapsedWorkingDays ≤ 7 := h

example : oversightReplyTimely none 7 := by
  unfold oversightReplyTimely
  decide

example : ¬ oversightReplyTimely (some 5) 6 := by
  unfold oversightReplyTimely
  decide
```

</details>

> 第二十四条　在实施行政执法监督过程中，监督机关或监督机构认为需要举行听证的；公民、法人和其他组织要求举行听证，监督机关、监督机构认为有必要的，应当举行听证。

[第 24 条 · 听证义务 · 查看 Lean 形式化](宁夏回族自治区行政执法监督条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 听证义务。监督机关或机构认为需要听证，或者收到公民、法人或其他组织的申请并认为有必要时，应当举行听证。 -/
def hearingRequired
    (authorityInitiates qualifyingRequest authorityFindsNecessary : Bool) : Prop :=
  authorityInitiates = true ∨
    (qualifyingRequest = true ∧ authorityFindsNecessary = true)

theorem requestAloneDoesNotRequireHearing :
    ¬ hearingRequired false true false := by
  unfold hearingRequired
  decide

example : hearingRequired false true true := by
  unfold hearingRequired
  decide

example : ¬ hearingRequired false false true := by
  unfold hearingRequired
  decide
```

</details>

### [宁夏回族自治区见义勇为人员奖励和保护条例](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c)

索引公布日 2021-09-24，施行日 2021-11-01。

> 第十条　见义勇为工作机构应当自收到申请、推荐材料之日起二十个工作日内作出确认或者不予确认见义勇为人员的决定，并书面告知申请人、推荐人。情况复杂的，不能在规定期限内作出确认决定的，可以延长十个工作日，并告知申请人、推荐人。
> 需要以有关部门的处理、鉴定结论作为确认依据的，所需时间不计入确认期限。

[第 10 条 · 确认决定工作日期限 · 查看 Lean 形式化](宁夏回族自治区见义勇为人员奖励和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确认决定工作日期限。自收到材料起通常为二十个工作日。情况复杂且不能按期作出决定时，可以延长十个工作日，并应告知相关申请人、推荐人。作为确认依据所需的有关部门处理、鉴定时间不计入。 -/
def decisionDayLimit (complex cannotDecideInTime notified : Bool) : Nat :=
  if complex && cannotDecideInTime && notified then 30 else 20

def decisionWithinLimit (elapsed excluded : Nat)
    (complex cannotDecideInTime notified : Bool) : Bool :=
  decide (elapsed ≤ decisionDayLimit complex cannotDecideInTime notified + excluded)

theorem simpleCaseKeepsTwentyDayLimit (cannotDecideInTime : Bool) :
    decisionDayLimit false cannotDecideInTime true = 20 := by rfl

example : decisionWithinLimit 25 5 false false false = true := by decide
example : decisionWithinLimit 31 0 true true true = false := by decide
example : decisionWithinLimit 30 0 true true true = true := by decide
example : decisionWithinLimit 21 0 true true false = false := by decide
```

</details>

> 第二十五条　住房和城乡建设部门对符合保障性住房条件的城市见义勇为人员家庭，应当优先纳入住房保障体系，优先配租、配售或者发放住房补贴。对符合农村危房改造条件的见义勇为人员家庭，应当优先予以安排。

[第 25 条 · 住房保障和农村危房改造优先安排 · 查看 Lean 形式化](宁夏回族自治区见义勇为人员奖励和保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住房保障和农村危房改造优先安排。城市见义勇为人员家庭符合保障性住房条件时，享受住房保障优先安排。见义勇为人员家庭符合农村危房改造条件时，享受相应的优先安排。 -/
def priorityForUrbanHousing (recognizedHousehold urban eligible : Bool) : Bool :=
  recognizedHousehold && urban && eligible

def priorityForRuralRenovation (recognizedHousehold eligible : Bool) : Bool :=
  recognizedHousehold && eligible

theorem housingPriorityRequiresRecognizedHousehold (urban housingEligible renovationEligible : Bool) :
    priorityForUrbanHousing false urban housingEligible = false ∧
      priorityForRuralRenovation false renovationEligible = false := by
  exact ⟨rfl, rfl⟩

example : priorityForUrbanHousing true true true = true := by decide
example : priorityForUrbanHousing true false true = false := by decide
example : priorityForRuralRenovation true true = true := by decide
example : priorityForRuralRenovation true false = false := by decide
```

</details>

### [宁夏回族自治区计算机信息系统安全保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e)

索引公布日 2009-07-31，施行日 2009-10-01。

> 第二十四条　  计算机信息系统安全等级测评机构和从事计算机信息系统安全保护工作的人员，应当保守用户秘密, 不得泄露用户信息，不得擅自占有、使用用户的信息资源。

[第 24 条 · 用户秘密和信息资源权益 · 查看 Lean 形式化](宁夏回族自治区计算机信息系统安全保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用户秘密和信息资源权益。适用机构和人员须保守用户秘密，不得泄露用户信息或者擅自占有、使用用户的信息资源。 -/
def userInformationObligationsMet (assessmentInstitution protectionWorker preservesSecrets
    disclosesInformation unauthorizedPossession unauthorizedUse : Bool) : Bool :=
  !(assessmentInstitution || protectionWorker) ||
    (preservesSecrets && !disclosesInformation && !unauthorizedPossession && !unauthorizedUse)

theorem either_covered_role_triggers_user_protection
    (assessmentInstitution protectionWorker preservesSecrets disclosesInformation
      unauthorizedPossession unauthorizedUse : Bool)
    (covered : assessmentInstitution = true ∨ protectionWorker = true) :
    userInformationObligationsMet assessmentInstitution protectionWorker preservesSecrets
      disclosesInformation unauthorizedPossession unauthorizedUse = true ↔
      preservesSecrets = true ∧ disclosesInformation = false ∧
        unauthorizedPossession = false ∧ unauthorizedUse = false := by
  rcases covered with h | h
  · simp [userInformationObligationsMet, h, and_assoc]
  · simp [userInformationObligationsMet, h, and_assoc]

example : userInformationObligationsMet true false true false false false = true := by decide
example : userInformationObligationsMet false true true false false true = false := by decide
```

</details>

> 第三十一条　公民、法人和其他组织发现有危害计算机信息系统安全违法行为的，有权向公安机关举报。公安机关应当公布接受举报电子邮箱、电话等，并为举报人保守秘密。

[第 31 条 · 举报权及举报人保密保障 · 查看 Lean 形式化](宁夏回族自治区计算机信息系统安全保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报权及举报人保密保障。公民、法人和其他组织发现条文所指违法行为，有权向公安机关举报；公安机关须公布举报联系方式，并为举报人保守秘密。 -/
inductive ReportingParty where
  | citizen
  | legalPerson
  | otherOrganization
  | outsideScope

def eligibleReportingParty : ReportingParty → Bool
  | .citizen | .legalPerson | .otherOrganization => true
  | .outsideScope => false

def mayReportToPublicSecurity (party : ReportingParty) (discoveredViolation : Bool) : Bool :=
  eligibleReportingParty party && discoveredViolation

def publicSecurityReportingDutiesMet (contactPublished secrecyPreserved : Bool) : Bool :=
  contactPublished && secrecyPreserved

theorem discovery_gives_eligible_reporter_reporting_right (party : ReportingParty) :
    mayReportToPublicSecurity party true = true ↔
      party = .citizen ∨ party = .legalPerson ∨ party = .otherOrganization := by
  cases party <;> simp [mayReportToPublicSecurity, eligibleReportingParty]

example : mayReportToPublicSecurity .otherOrganization true = true := by decide
example : mayReportToPublicSecurity .citizen false = false := by decide
example : publicSecurityReportingDutiesMet true true = true := by decide
example : publicSecurityReportingDutiesMet true false = false := by decide
```

</details>

### [宁夏回族自治区财政监督条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341)

索引公布日 2019-03-26，施行日 2019-03-26。

> 第十三条　财政部门根据监督工作的需要，可以聘请具备相应资格的机构或者专业人员，协助开展财政监督工作。
> 财政部门进行监督时，应当出示行政执法证件，财政监督人员不得少于二人。

[第 13 条 · 第二款 · 查看 Lean 形式化](宁夏回族自治区财政监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。财政部门进行监督时，应出示行政执法证件，财政监督人员至少二人。 -/
def supervisionRequirements (credentialsShown : Bool) (supervisors : Nat) : Prop :=
  credentialsShown = true ∧ 2 ≤ supervisors

theorem oneSupervisorInsufficient (credentialsShown : Bool) :
    ¬ supervisionRequirements credentialsShown 1 := by
  intro requirements
  exact (by decide : ¬ 2 ≤ 1) requirements.2

example : supervisionRequirements true 2 := by unfold supervisionRequirements; decide
example : ¬ supervisionRequirements false 3 := by unfold supervisionRequirements; decide
```

</details>

> 第十六条　财政部门在监督结束前，应当书面征求被监督对象的意见。
> 被监督对象对财政监督的基本情况、认定的事实、发现的问题和相关证据、材料有异议的，应当自收到征求意见函之日起十日内，将书面意见送交财政部门。被监督对象未在规定期限内提出异议的，视为无异议。
> 财政部门应当自收到被监督对象的书面意见之日起十日内，对其进行复核，并将复核结果书面告知被监督对象。

[第 16 条 · 书面异议与复核期限 · 查看 Lean 形式化](宁夏回族自治区财政监督条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面异议与复核期限。被监督对象应在收到征求意见函之日起十日内送交书面异议，财政部门应在收到书面意见之日起十日内复核并书面告知结果。日数按各自起算事件分别输入。 -/
def objectionTimely (writtenSubmitted : Bool) (daysFromNotice : Nat) : Prop :=
  writtenSubmitted = true ∧ daysFromNotice ≤ 10

def reviewRequirements (reviewed notifiedInWriting : Bool) (daysFromOpinion : Nat) : Prop :=
  reviewed = true ∧ notifiedInWriting = true ∧ daysFromOpinion ≤ 10

theorem reviewDeadlineOnTenthDay : reviewRequirements true true 10 :=
  ⟨rfl, rfl, Nat.le_refl 10⟩

example : objectionTimely true 10 := by unfold objectionTimely; decide
example : ¬ objectionTimely true 11 := by unfold objectionTimely; decide
example : ¬ reviewRequirements true true 11 := by unfold reviewRequirements; decide
example : ¬ reviewRequirements true false 10 := by unfold reviewRequirements; decide
```

</details>

### [宁夏回族自治区贺兰山东麓葡萄酒产区保护条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece)

索引公布日 2024-03-26，施行日 2024-05-01。

> 第十五条　依法取得产区土地使用权的，应当按照国土空间规划确定的用途开发、利用土地，不得擅自改变土地用途。
> 连续二年不开发、利用土地的，依照有关法律、行政法规处理。

[第 15 条 · 产区内依法取得使用权的土地 · 查看 Lean 形式化](宁夏回族自治区贺兰山东麓葡萄酒产区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产区内依法取得使用权的土地。连续二年未开发、利用土地的，依照有关法律、行政法规处理。 -/
def idleLandHandlingTriggered (lawfulRightInRegion : Bool) (consecutiveIdleYears : Nat) :
    Prop :=
  lawfulRightInRegion = true ∧ 2 ≤ consecutiveIdleYears

theorem idleLandBelowTwoYearsDoesNotTrigger (right : Bool) (years : Nat)
    (h : years < 2) : ¬ idleLandHandlingTriggered right years := by
  intro triggered
  exact Nat.not_lt_of_ge triggered.2 h

example : idleLandHandlingTriggered true 2 := by
  unfold idleLandHandlingTriggered
  decide
example : ¬ idleLandHandlingTriggered true 1 := by
  unfold idleLandHandlingTriggered
  decide
```

</details>

> 第十八条　产区内新建、改建、扩建葡萄酒庄，应当由产区管理机构组织评估论证。经评估论证符合要求的，按照有关规定办理项目建设手续。
> 葡萄酒庄以外的葡萄酒产业建设项目按照有关规定办理。

[第 18 条 · 产区内新建、改建、扩建葡萄酒庄 · 查看 Lean 形式化](宁夏回族自治区贺兰山东麓葡萄酒产区保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产区内新建、改建、扩建葡萄酒庄。适用的葡萄酒庄项目须由产区管理机构组织评估论证，经评估论证符合要求后按有关规定办理建设手续。 -/
def wineryProjectProcedureReady
    (coveredWineryProject agencyOrganizedAssessment meetsRequirements : Bool) : Bool :=
  coveredWineryProject && agencyOrganizedAssessment && meetsRequirements

theorem wineryProcedureRequiresFavorableAssessment (covered organized meets : Bool)
    (h : wineryProjectProcedureReady covered organized meets = true) :
    organized = true ∧ meets = true := by
  cases covered <;> cases organized <;> cases meets <;>
    simp_all [wineryProjectProcedureReady]

example : wineryProjectProcedureReady true true true = true := by decide
example : wineryProjectProcedureReady true true false = false := by decide
```

</details>

### [宁夏回族自治区进出口商品检验监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3)

索引公布日 1997-06-12，施行日 1997-08-01。

> 第三十一条　从事进出口商品贸易的企业，应当及时向宁夏商检机构提供进出口商品的计划、合同、协议及进口到货和商品流向情况。

[第 31 条 · 第三十一条的企业信息提供义务 · 查看 Lean 形式化](宁夏回族自治区进出口商品检验监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十一条的企业信息提供义务。进出口商品贸易企业应及时向宁夏商检机构提供计划、合同、协议、进口到货和商品流向情况。 -/
def reportingComplete (timely plans contracts agreements arrivals flows : Bool) : Bool :=
  timely && plans && contracts && agreements && arrivals && flows

theorem commodityFlowRequired (flows : Bool) :
    reportingComplete true true true true true flows = flows := by
  cases flows <;> decide

example : reportingComplete true true true true true true = true := by decide
example : reportingComplete true true true true false true = false := by decide
```

</details>

> 第四十三条　当事人对商检机构的处罚决定不服的，可以自收到处罚通知之日起30日内，向作出处罚决定的商检机构或者其上级商检机构申请复议。当事人对复议决定不服的，可以自收到复议决定书之日起30日内，向人民法院提起诉讼。
> 当事人逾期不申请复议，也不提起诉讼，又不履行处罚决定的，由作出处罚决定的商检机构申请人民法院强制执行。

[第 43 条 · 第四十三条首款的复议和诉讼期限 · 查看 Lean 形式化](宁夏回族自治区进出口商品检验监督管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十三条首款的复议和诉讼期限。自收到处罚通知之日起三十日内可以向原机关或者其上级机关申请复议。自收到复议决定书之日起三十日内可以向人民法院起诉。 -/
def timelyReconsideration (daysSinceNotice : Nat) (originalAgency superiorAgency : Bool) : Bool :=
  decide (daysSinceNotice ≤ 30) && (originalAgency || superiorAgency)

def timelyCourtAction (daysSinceReconsiderationDecision : Nat) (filedInCourt : Bool) : Bool :=
  decide (daysSinceReconsiderationDecision ≤ 30) && filedInCourt

theorem reconsiderationDeadlineBoundary (original superior : Bool) :
    timelyReconsideration 30 original superior = (original || superior) ∧
      timelyReconsideration 31 original superior = false := by
  cases original <;> cases superior <;> decide

example : timelyReconsideration 30 false true = true := by decide
example : timelyReconsideration 10 false false = false := by decide
example : timelyCourtAction 30 true = true := by decide
example : timelyCourtAction 31 true = false := by decide
```

</details>

### [宁夏回族自治区道路交通安全条例](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf)

索引公布日 2022-11-04，施行日 2022-11-04。

> 第十八条　申请非机动车登记，应当提交车辆所有人身份证明和车辆来历证明。申请残疾人机动轮椅车登记的，还应当提交县级以上医院或者残疾人联合会出具的下肢残疾证明。
> 残疾人机动轮椅车只可过户给符合规定条件的残疾人。

[第 18 条 · 非机动车登记申请材料 · 查看 Lean 形式化](宁夏回族自治区道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非机动车登记申请材料。非机动车登记需提供车辆所有人身份证明和车辆来历证明。残疾人机动轮椅车还需县级以上医院或者残疾人联合会出具的下肢残疾证明。 -/
def nonMotorRegistrationPapers
    (ownerId vehicleOrigin poweredWheelchair hospitalProof federationProof : Bool) : Bool :=
  ownerId && vehicleOrigin && (!poweredWheelchair || hospitalProof || federationProof)

theorem wheelchairRequiresDisabilityProof (ownerId vehicleOrigin : Bool) :
    nonMotorRegistrationPapers ownerId vehicleOrigin true false false = false := by
  cases ownerId <;> cases vehicleOrigin <;> rfl

example : nonMotorRegistrationPapers true true true false true = true := rfl
example : nonMotorRegistrationPapers true true true false false = false := rfl
example : nonMotorRegistrationPapers true true false false false = true := rfl
```

</details>

> 第二十条　申领机动车驾驶证的，申请人应当提供真实、合法、有效的证明、凭证。机动车驾驶证记载的机动车驾驶人信息发生变化、机动车驾驶证损毁无法辨认的，应当在三十日内到机动车驾驶证核发地公安机关交通管理部门办理换证手续；驾驶人联系方式发生变化的，应当及时告知驾驶证核发地的公安机关交通管理部门或者农业农村主管部门。

[第 20 条 · 机动车驾驶证换证手续 · 查看 Lean 形式化](宁夏回族自治区道路交通安全条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车驾驶证换证手续。驾驶证记载的驾驶人信息发生变化或者证件损毁无法辨认时，应在三十日内到核发地公安机关交通管理部门办理换证。 -/
def replacementProcedureSatisfied
    (recordChanged unreadableDamage atIssuingAuthority : Bool) (elapsedDays : Nat) : Bool :=
  !(recordChanged || unreadableDamage) ||
    (atIssuingAuthority && decide (elapsedDays ≤ 30))

theorem replacementAfterDeadlineFails
    (recordChanged unreadableDamage atIssuingAuthority : Bool) (elapsedDays : Nat)
    (trigger : (recordChanged || unreadableDamage) = true) (late : 30 < elapsedDays) :
    replacementProcedureSatisfied recordChanged unreadableDamage atIssuingAuthority
      elapsedDays = false := by
  simp [replacementProcedureSatisfied, trigger, Nat.not_le_of_lt late]

example : replacementProcedureSatisfied true false true 30 = true := rfl
example : replacementProcedureSatisfied false true true 31 = false := rfl
example : replacementProcedureSatisfied true false false 1 = false := rfl
```

</details>

### [宁夏回族自治区道路运输管理条例](https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d)

索引公布日 2024-08-01，施行日 2024-08-01。

> 第十七条　客运班线经营权期限为四年至八年。同一客运线路有三个以上申请人的，交通运输主管部门应当通过招标形式作出许可决定。客运班线经营权转让应当依法进行。
> 交通运输主管部门应当根据客运班线经营者的车辆类型等级、班线类别和资质条件等确定经营权期限。
> 客运班线经营权期限届满需要延续经营的，经营者应当在期限届满三十日前向原许可机构重新提出申请。

[第 17 条 · 客运班线经营权许可期限与招标 · 查看 Lean 形式化](宁夏回族自治区道路运输管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运班线经营权许可期限与招标。经营权期限为四年至八年，同一线路有三个以上申请人时须通过招标作出许可决定。 -/
def routeLicenseProcedure (years applicants : Nat) (decidedByTender : Bool) : Prop :=
  4 ≤ years ∧ years ≤ 8 ∧ (3 ≤ applicants → decidedByTender = true)

theorem routeLicenseAtThreeApplicants_iff (years : Nat) (decidedByTender : Bool) :
    routeLicenseProcedure years 3 decidedByTender ↔
      4 ≤ years ∧ years ≤ 8 ∧ decidedByTender = true := by
  constructor
  · rintro ⟨minYears, maxYears, tender⟩
    exact ⟨minYears, maxYears, tender (by decide)⟩
  · rintro ⟨minYears, maxYears, tender⟩
    exact ⟨minYears, maxYears, fun _ => tender⟩

example : routeLicenseProcedure 8 3 true := by unfold routeLicenseProcedure; decide
example : ¬ routeLicenseProcedure 4 3 false := by unfold routeLicenseProcedure; decide
example : ¬ routeLicenseProcedure 9 2 false := by unfold routeLicenseProcedure; decide
```

</details>

> 第二十三条　从事城市公共汽车客运经营和出租汽车客运经营的，应当向县级以上人民政府交通运输主管部门提出申请。交通运输主管部门应当自受理申请之日起二十日内，作出许可或者不予许可的决定；不予许可的，应当书面通知申请人并说明理由。
> 城市公共汽车客运经营权和出租汽车经营权转让应当依法进行。

[第 23 条 · 城市公共汽车和出租汽车客运经营许可决定程序 · 查看 Lean 形式化](宁夏回族自治区道路运输管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公共汽车和出租汽车客运经营许可决定程序。从受理之日起二十日内作出决定，不予许可须书面通知并说明理由。 -/
def transportLicenseProcedure (daysFromAcceptance : Nat)
    (granted writtenNotice reasonsGiven : Bool) : Prop :=
  daysFromAcceptance ≤ 20 ∧ (granted = false → writtenNotice = true ∧ reasonsGiven = true)

theorem transportLicenseDenial_iff (days : Nat) (writtenNotice reasonsGiven : Bool) :
    transportLicenseProcedure days false writtenNotice reasonsGiven ↔
      days ≤ 20 ∧ writtenNotice = true ∧ reasonsGiven = true := by
  constructor
  · rintro ⟨timely, notice⟩
    exact ⟨timely, notice rfl⟩
  · rintro ⟨timely, written, reasons⟩
    exact ⟨timely, fun _ => ⟨written, reasons⟩⟩

example : transportLicenseProcedure 20 false true true := by unfold transportLicenseProcedure; decide
example : ¬ transportLicenseProcedure 20 false true false := by unfold transportLicenseProcedure; decide
example : ¬ transportLicenseProcedure 21 true true true := by unfold transportLicenseProcedure; decide
```

</details>

### [宁夏回族自治区邮政条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa)

索引公布日 2015-05-20。

> 第十一条　建设城镇居民住宅楼应当设置接收邮件的信报箱，并按照国家规定的标准验收。建设单位未按照国家规定的标准设置信报箱的，由邮政管理部门责令限期改正；逾期未改正的，由邮政管理部门指定其他单位设置信报箱，所需费用由该居民住宅楼的建设单位承担。

[第 11 条 · 城镇居民住宅楼信报箱逾期未改正 · 查看 Lean 形式化](宁夏回族自治区邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇居民住宅楼信报箱逾期未改正。建设单位未按标准设置信报箱且逾期未改正时，邮政管理部门指定其他单位设置，建设单位承担费用。 -/
def replacementAtBuilderExpense (nonstandard overdue uncorrected : Bool) : Bool :=
  nonstandard && overdue && uncorrected

theorem before_deadline_no_substitution (nonstandard uncorrected : Bool) :
    replacementAtBuilderExpense nonstandard false uncorrected = false := by
  cases nonstandard <;> rfl

example : replacementAtBuilderExpense true true true = true := rfl
example : replacementAtBuilderExpense true true false = false := rfl
```

</details>

> 第四十二条　邮政企业、快递企业应当及时、妥善处理用户对服务质量提出的异议。
> 用户对企业处理结果不满意的，可以向邮政管理部门申诉，邮政管理部门应当依法处理，自接到申诉之日起三十日内答复申诉人。

[第 42 条 · 第二款申诉答复期限 · 查看 Lean 形式化](宁夏回族自治区邮政条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款申诉答复期限。用户对处理结果不满意可以申诉，邮政管理部门应在收到申诉之日起三十日内答复。 -/
def withinReplyDeadline (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 30

theorem reply_on_day_thirty : withinReplyDeadline 30 := by
  unfold withinReplyDeadline
  decide

example : withinReplyDeadline 29 := by unfold withinReplyDeadline; decide
example : ¬ withinReplyDeadline 31 := by unfold withinReplyDeadline; decide
```

</details>

### [宁夏回族自治区野生动物保护实施办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932)

索引公布日 2012-03-29。

> 第二十五条　破坏野生动物生存环境和主要栖息繁衍场所的，由市、县（区）林业行政主管部门或国家级自然保护区管理机构制止破坏，责令限期恢复原状，并可处以所造成直接经济损失五倍以下的罚款。

[第 25 条 · 恢复原状与可处罚款 · 查看 Lean 形式化](宁夏回族自治区野生动物保护实施办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恢复原状与可处罚款。对本条规定的破坏行为应责令限期恢复原状，可处罚款的上限为直接经济损失的五倍。 -/
def restorationDispositionMet (restorationOrdered : Bool) (directLoss : Nat)
    (fine : Option Nat) : Bool :=
  restorationOrdered && (match fine with
    | none => true
    | some amount => decide (amount ≤ 5 * directLoss))

theorem restorationOrderFineBound (ordered : Bool) (loss amount : Nat)
    (h : restorationDispositionMet ordered loss (some amount) = true) :
    ordered = true ∧ amount ≤ 5 * loss := by
  simpa [restorationDispositionMet] using h

example : restorationDispositionMet true 10 (some 50) = true := by decide
example : restorationDispositionMet true 10 (some 51) = false := by decide
example : restorationDispositionMet false 10 none = false := by decide
```

</details>

> 第三十三条　当事人对行政处罚决定不服的，可以在接到处罚通知之日起十五日内，向作出处罚决定机关的上一级机关申请复议；对上一级机关的复议决定不服的，可以在接到复议决定通知之日起十五日内，向人民法院起诉。当事人也可以在接到处罚通知之日起十五日内，直接向人民法院起诉。当事人逾期不申请复议或者不向人民法院起诉又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
> 

[第 33 条 · 处罚争议的两段救济期限 · 查看 Lean 形式化](宁夏回族自治区野生动物保护实施办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚争议的两段救济期限。收到处罚通知后，申请复议和直接起诉均适用十五日。对复议决定不服而起诉，期限从收到复议决定通知起另行计算。 -/
inductive PenaltyChallengeRoute where
  | reconsideration
  | directSuit
  | suitAfterReconsideration

def penaltyChallengeTimely (route : PenaltyChallengeRoute)
    (daysAfterPenaltyNotice daysAfterReconsiderationNotice : Nat) : Bool :=
  match route with
  | .reconsideration | .directSuit => decide (daysAfterPenaltyNotice ≤ 15)
  | .suitAfterReconsideration => decide (daysAfterReconsiderationNotice ≤ 15)

theorem penaltyChallengeFifteenDayBoundary (otherDays : Nat) :
    penaltyChallengeTimely .reconsideration 15 otherDays = true ∧
    penaltyChallengeTimely .directSuit 16 otherDays = false ∧
    penaltyChallengeTimely .suitAfterReconsideration otherDays 15 = true ∧
    penaltyChallengeTimely .suitAfterReconsideration otherDays 16 = false := by
  simp [penaltyChallengeTimely]

example : penaltyChallengeTimely .directSuit 15 0 = true := by decide
example : penaltyChallengeTimely .suitAfterReconsideration 42 16 = false := by decide
```

</details>

### [宁夏回族自治区长城保护条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991)

索引公布日 2021-11-30，施行日 2022-01-01。

> 第十二条　自治区人民政府应当按照国家长城保护总体规划的要求，划定本行政区域内长城的保护范围和建设控制地带，并予以公布。
> 自治区人民政府文物主管部门应当将公布的保护范围和建设控制地带依法报备案。

[第 12 条 · 长城保护范围与建设控制地带的划定、公布和备案 · 查看 Lean 形式化](宁夏回族自治区长城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长城保护范围与建设控制地带的划定、公布和备案。自治区政府依据总体规划划定两类区域并公布。自治区文物主管部门依法对已公布的两类区域报备案。 -/
def wallDesignationProcedure
    (followsPlan protectionDesignated controlDesignated published protectionFiled controlFiled : Bool) :
    Bool :=
  followsPlan && protectionDesignated && controlDesignated && published &&
    (protectionFiled && controlFiled)

theorem wallDesignationRequiresBothFilings (plan protection control published a b : Bool)
    (h : wallDesignationProcedure plan protection control published a b = true) :
    a = true ∧ b = true := by
  simp [wallDesignationProcedure] at h
  exact h.2

example : wallDesignationProcedure true true true true true true = true := by decide
example : wallDesignationProcedure true true true true true false = false := by decide
```

</details>

> 第三十条　长城点段辟为参观游览区的，应当坚持科学规划、原状保护的原则，并具备下列条件：
> （一）该长城点段的安全状况适宜公众参观游览;
> （二）该长城点段有明确的保护机构，已依法划定保护范围、建设控制地带，并已建立保护标志、档案;
> （三）符合国家长城保护总体规划要求。
> 长城参观游览区的经营性收入应当优先用于长城保护。
> 在长城参观游览区内举行活动，其人数不得超过核定的容量指标。

[第 30 条 · 长城参观游览区举行活动的容量限制 · 查看 Lean 形式化](宁夏回族自治区长城保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长城参观游览区举行活动的容量限制。在参观游览区举行活动，人数不得超过核定容量。 -/
def visitorActivityCapacity (inVisitorArea : Bool) (attendees capacity : Nat) : Prop :=
  inVisitorArea = true → attendees ≤ capacity

theorem visitorActivityExceedingCapacityFails (attendees capacity : Nat)
    (h : capacity < attendees) : ¬ visitorActivityCapacity true attendees capacity := by
  intro compliant
  exact Nat.not_le_of_gt h (compliant rfl)

example : visitorActivityCapacity true 120 120 := by
  intro _
  decide
example : ¬ visitorActivityCapacity true 121 120 := by
  exact visitorActivityExceedingCapacityFails 121 120 (by decide)
```

</details>

### [宁夏回族自治区防沙治沙条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3)

索引公布日 2019-03-26，施行日 2019-03-26。

> 第十条　县级以上人民政府应当依据上一级人民政府的防沙治沙规划，结合沙化土地状况及其所发挥的生态、经济和社会功能，组织编制本行政区域防沙治沙规划，报上一级人民政府批准后实施。
> 防沙治沙规划应当与土地利用规划、水资源规划、环境保护规划相衔接。

[第 10 条 · 县级以上政府防沙治沙规划的实施与衔接 · 查看 Lean 形式化](宁夏回族自治区防沙治沙条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府防沙治沙规划的实施与衔接。上一级人民政府批准后实施，规划与土地利用、水资源、环境保护规划相衔接。 -/
def planReady (approved landUse waterResources environmentalProtection : Bool) : Bool :=
  approved && landUse && waterResources && environmentalProtection

theorem planNeedsApproval (landUse waterResources environmentalProtection : Bool) :
    planReady false landUse waterResources environmentalProtection = false := by
  simp [planReady]

example : planReady true true true true = true := by decide
example : planReady true true false true = false := by decide
```

</details>

> 第二十三条　在沙化土地范围内从事开发建设活动的，应当依法进行环境影响评价和水资源论证，并将防沙治沙工程设施建设和生态保护措施的实施纳入开发建设项目。对可能造成水土流失、土地沙化、破坏生态环境的开发建设项目，不得批准立项。

[第 23 条 · 沙化土地范围内开发建设项目立项的禁止情形 · 查看 Lean 形式化](宁夏回族自治区防沙治沙条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沙化土地范围内开发建设项目立项的禁止情形。项目可能造成水土流失、土地沙化或生态环境破坏时不得批准立项。 -/
def approvalBar (soilErosion desertification ecologicalDamage : Bool) : Bool :=
  soilErosion || desertification || ecologicalDamage

theorem anyListedRiskTriggersBar (soilErosion desertification ecologicalDamage : Bool)
    (risk : soilErosion = true ∨ desertification = true ∨ ecologicalDamage = true) :
    approvalBar soilErosion desertification ecologicalDamage = true := by
  rcases risk with h | h | h <;> simp [approvalBar, h]

example : approvalBar false true false = true := by decide
example : approvalBar false false false = false := by decide
```

</details>

### [宁夏回族自治区防震减灾条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3)

索引公布日 2013-05-29，施行日 2013-07-01。

> 第三条　  县级以上人民政府应当加强对防震减灾工作的领导，将防震减灾工作纳入本级国民经济和社会发展总体规划，所需经费列入本级财政年度预算，并引导社会力量加大对各类工程设施和城乡建筑抗震设防的投入，建立与经济社会发展水平相适应的防震减灾投入机制。
> 县级以上人民政府应当建立健全防震减灾工作机构，加强防震减灾工作队伍建设和人才培养，完善防震减灾工作体系。

[第 3 条 · 县级以上人民政府防震减灾总体规划、年度预算及工作机构（第一款、第二款） · 查看 Lean 形式化](宁夏回族自治区防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府防震减灾总体规划、年度预算及工作机构（第一款、第二款）。防震减灾工作纳入本级总体规划，经费列入本级财政年度预算，并建立健全防震减灾工作机构。 -/
def planningBudgetOrganization (inPlan inAnnualBudget institutionsEstablished : Bool) : Bool :=
  inPlan && inAnnualBudget && institutionsEstablished

theorem planAndOrganizationDoNotReplaceBudget :
    planningBudgetOrganization true false true = false := by
  rfl

example : planningBudgetOrganization true true true = true := by decide
example : planningBudgetOrganization true true false = false := by decide
```

</details>

> 第四条　自治区人民政府抗震救灾指挥机构负责统一领导、指挥和协调全区抗震救灾工作。设区的市、县(市、区)人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作。
> 地震工作主管部门或者机构(以下统称地震工作主管部门)，承担本级人民政府抗震救灾指挥机构的日常工作。

[第 4 条 · 抗震救灾指挥机构工作范围及日常工作分工 · 查看 Lean 形式化](宁夏回族自治区防震减灾条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抗震救灾指挥机构工作范围及日常工作分工。自治区指挥机构负责全区，设区市和县级指挥机构分别负责本行政区域；地震工作主管部门承担本级指挥机构日常工作。 -/
inductive CommandLevel where
  | autonomousRegion | prefectureCity | county

inductive CommandScope where
  | wholeRegion | ownJurisdiction
  deriving DecidableEq

def requiredScope : CommandLevel → CommandScope
  | .autonomousRegion => .wholeRegion
  | .prefectureCity | .county => .ownJurisdiction

def commandResponsibilities (level : CommandLevel) (scope : CommandScope)
    (dailyWorkBySameLevelEarthquakeDepartment : Bool) : Bool :=
  decide (scope = requiredScope level) && dailyWorkBySameLevelEarthquakeDepartment

theorem cityRequiresLocalScopeAndSameLevelDepartment (scope : CommandScope) (daily : Bool) :
    commandResponsibilities .prefectureCity scope daily = true ↔
      scope = .ownJurisdiction ∧ daily = true := by
  simp [commandResponsibilities, requiredScope]

example : commandResponsibilities .autonomousRegion .wholeRegion true = true := by decide
example : commandResponsibilities .county .wholeRegion true = false := by decide
example : commandResponsibilities .prefectureCity .ownJurisdiction false = false := by decide
```

</details>

### [宁夏回族自治区非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323)

索引公布日 2021-07-30，施行日 2021-09-01。

> 第二十一条　县级以上人民政府文化和旅游主管部门应当将拟列入非物质文化遗产代表性项目名录的项目向社会公示，征求公众意见。公示时间不得少于二十日。

[第 21 条 · 拟列入代表性项目名录的项目公示 · 查看 Lean 形式化](宁夏回族自治区非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拟列入代表性项目名录的项目公示。项目须向社会公示、征求公众意见，且公示至少二十日。 -/
def heritageNoticeCompliant (published solicitsFeedback : Bool) (days : Nat) : Prop :=
  published = true ∧ solicitsFeedback = true ∧ 20 ≤ days

theorem shortNoticeFails (published solicitsFeedback : Bool) (days : Nat)
    (h : days < 20) : ¬ heritageNoticeCompliant published solicitsFeedback days :=
  fun compliant => (Nat.not_le_of_gt h) compliant.2.2

example : heritageNoticeCompliant true true 20 := by
  unfold heritageNoticeCompliant
  decide

example : ¬ heritageNoticeCompliant true true 19 := by
  unfold heritageNoticeCompliant
  decide
```

</details>

> 第二十七条　县级以上人民政府文化和旅游主管部门可以认定非物质文化遗产代表性项目保护单位，并通过补助、奖励等方式支持其开展相关保护工作。
> 代表性项目保护单位应当具备下列条件：
> （一）有该项目代表性传承人或者相对完整的资料、实物；
> （二）具备制定和实施该项目保护计划的能力；
> （三）具备开展传承、展示活动的场所和条件。

[第 27 条 · 代表性项目保护单位条件 · 查看 Lean 形式化](宁夏回族自治区非物质文化遗产保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表性项目保护单位条件。须具备代表性传承人或相对完整的资料和实物，具备制定和实施保护计划的能力，并具备传承、展示活动的场所和条件。 -/
def protectionUnitQualified
    (inheritor completeHoldings canPlanAndImplement venueAndConditions : Bool) : Prop :=
  (inheritor = true ∨ completeHoldings = true) ∧
    canPlanAndImplement = true ∧ venueAndConditions = true

theorem protectionUnitHasInheritorOrHoldings
    (inheritor completeHoldings canPlanAndImplement venueAndConditions : Bool)
    (h : protectionUnitQualified inheritor completeHoldings canPlanAndImplement venueAndConditions) :
    inheritor = true ∨ completeHoldings = true :=
  h.1

example : protectionUnitQualified false true true true := by
  unfold protectionUnitQualified
  decide

example : ¬ protectionUnitQualified true false true false := by
  unfold protectionUnitQualified
  decide
```

</details>

### [宁夏回族自治区预算审查监督条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2)

索引公布日 2018-11-29，施行日 2019-01-01。

> 第十八条　县级以上各级人民代表大会财政经济委员会、常务委员会有关工作机构对本级预算草案初步方案提出的初步审查意见或者研究意见，交本级人民政府财政部门研究处理。财政部门应当在收到初步审查意见或者研究意见后十日内，将研究处理情况以书面报告形式予以反馈。
> 县级以上各级人民代表大会常务委员会应当将初步审查意见或者研究意见和本级人民政府、财政部门反馈的处理情况报告，印发本级人大代表。

[第 18 条 · 第一款，财政部门收到初步审查意见或研究意见后的反馈 · 查看 Lean 形式化](宁夏回族自治区预算审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，财政部门收到初步审查意见或研究意见后的反馈。收到意见后十日内书面反馈研究处理情况。 -/
def draftBudgetResponse (daysAfterReceipt : Nat) (writtenReport : Bool) : Prop :=
  daysAfterReceipt ≤ 10 ∧ writtenReport = true

theorem draftBudgetResponseRequiresWrittenTimelyReport (daysAfterReceipt : Nat) :
    draftBudgetResponse daysAfterReceipt true ↔ daysAfterReceipt ≤ 10 := by
  simp [draftBudgetResponse]

example : draftBudgetResponse 10 true := by unfold draftBudgetResponse; decide
example : ¬ draftBudgetResponse 11 true := by unfold draftBudgetResponse; decide
example : ¬ draftBudgetResponse 5 false := by unfold draftBudgetResponse; decide
```

</details>

> 第二十六条　经县级以上各级人民代表大会批准的预算，在执行中出现下列情况之一的，应当进行预算调整：
> （一）需要增加或者减少预算总支出的；
> （二）需要调入预算稳定调节基金的；
> （三）需要调减预算安排的重点支出数额的；
> （四）需要增加举借债务数额的。

[第 26 条 · 已由县级以上人大批准且处于执行中的预算 · 查看 Lean 形式化](宁夏回族自治区预算审查监督条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已由县级以上人大批准且处于执行中的预算。总支出增减、调入预算稳定调节基金、重点支出调减、举借债务增加的需要均触发预算调整。 -/
def budgetAdjustmentRequired
    (changeTotal transferStabilizationFund reducePriority increaseBorrowing : Bool) : Bool :=
  changeTotal || transferStabilizationFund || reducePriority || increaseBorrowing

theorem increasedBorrowingRequiresBudgetAdjustment
    (changeTotal transferStabilizationFund reducePriority : Bool) :
    budgetAdjustmentRequired changeTotal transferStabilizationFund reducePriority true = true := by
  simp [budgetAdjustmentRequired]

example : budgetAdjustmentRequired false true false false = true := by decide
example : budgetAdjustmentRequired false false false false = false := by decide
```

</details>

### [宁夏回族自治区预防接种管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9)

索引公布日 2008-11-28，施行日 2009-01-01。

> 第三十六条　卫生行政主管部门和食品药品监督管理部门应当建立举报制度，公布举报电话、信箱或者电子邮箱，受理对违反本条例规定行为的举报，并及时依法进行处理。

[第 36 条 · 全条 · 查看 Lean 形式化](宁夏回族自治区预防接种管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。主管部门须建立举报制度，公布电话、信箱或电子邮箱，受理举报并及时依法处理。 -/
def article36ReportSystemCompliant
    (system phone mailbox email accepts timelyLawfulHandling : Bool) : Bool :=
  system && (phone || mailbox || email) && accepts && timelyLawfulHandling

theorem article36_report_channel_requirement :
    article36ReportSystemCompliant true false false true true true = true ∧
      article36ReportSystemCompliant true false false false true true = false := by
  decide

example : article36ReportSystemCompliant true false true false true true = true := by decide
example : article36ReportSystemCompliant true true false false true false = false := by decide
```

</details>

> 第四十八条　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。逾期不申请行政复议，也不提起行政诉讼，又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。

[第 48 条 · 全条 · 查看 Lean 形式化](宁夏回族自治区预防接种管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。当事人不服可依法申请复议或向法院起诉。逾期未申请复议、未起诉且未履行决定的，由作出处罚决定的机关向法院申请强制执行。 -/
def article48ReviewOrSuitAvailable (disagrees : Bool) : Bool := disagrees

def article48AuthorityAppliesToCourt (deadlinePassed reviewFiled suitFiled performed : Bool) : Bool :=
  deadlinePassed && !reviewFiled && !suitFiled && !performed

theorem article48_court_enforcement_application :
    article48AuthorityAppliesToCourt true false false false = true := by
  decide

example : article48AuthorityAppliesToCourt true false false false = true := by decide
example : article48AuthorityAppliesToCourt true false true false = false := by decide
example : article48AuthorityAppliesToCourt false false false false = false := by decide
```

</details>

### [宁夏回族自治区预防未成年人犯罪条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c)

国家库快照版本 4028abcc6127779301612873359b312c。

> 第十一条　各级教育行政部门、学校应当将法制教育、素质教育与安全文明校园创建活动结合起来，将学校法制教育、心理健康教育、预防未成年人犯罪工作纳入教学评估内容，定期进行考核。
> 教育行政部门应当将预防未成年人犯罪的法律知识纳入教师继续教育内容，教师接受法制教育每学期不少于八课时。
> 教育行政部门应当将未成年学生法制教育纳入教育教学计划，学生接受法制教育每学期不少于八课时。

[第 11 条 · 每学期法制教育课时 · 查看 Lean 形式化](宁夏回族自治区预防未成年人犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 每学期法制教育课时。教师和未成年学生接受法制教育每学期各不少于八课时。 -/
def legalEducationHours (teacherHours studentHours : Nat) : Prop :=
  8 ≤ teacherHours ∧ 8 ≤ studentHours

theorem legalEducationNeedsBothThresholds (teacherHours studentHours : Nat) :
    legalEducationHours teacherHours studentHours →
      8 ≤ min teacherHours studentHours := by
  intro hours
  unfold legalEducationHours at hours
  omega

example : legalEducationHours 8 8 := by unfold legalEducationHours; decide
example : ¬ legalEducationHours 12 7 := by unfold legalEducationHours; decide
```

</details>

> 第二十条　乡镇人民政府、街道办事处应当组织、指导本辖区内的居民委员会、村民委员会、具有教育功能的单位在寒暑假期间开展有益于未成年人身心健康的活动。
> 各级人民政府民政部门、乡镇人民政府、街道办事处、居民委员会、村民委员会应当为贫困、单亲或者失去父母、父母外出务工等家庭中的未成年人提供必要的帮助和教育资助。

[第 20 条 · 未成年人教育资助 · 查看 Lean 形式化](宁夏回族自治区预防未成年人犯罪条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人教育资助。本模型列举贫困、单亲、失去父母及父母外出务工四类，需要提供必要的帮助和教育资助。 -/
def listedEducationAid (minor poor singleParent lostParents parentsWorkAway : Bool) : Bool :=
  minor && (poor || singleParent || lostParents || parentsWorkAway)

theorem educationAidNeedsMinor (poor singleParent lostParents parentsWorkAway : Bool) :
    listedEducationAid false poor singleParent lostParents parentsWorkAway = false := by
  rfl

example : listedEducationAid true false true false false = true := by decide
example : listedEducationAid false true false false false = false := by decide
```

</details>

### [宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912)

索引公布日 2019-03-26，施行日 2019-03-26。

> 第十一条　登记证和备案卡应当记载经营者姓名、性别、生产经营项目、生产经营地址、有效期、编号、监督管理机构、监督管理人员、投诉举报电话以及发证日期和发证部门等内容。登记证的有效期限为三年，备案卡的有效期限为一年。
> 任何单位和个人不得伪造、变造、冒用、出租、出借或者以其他形式转让登记证或者备案卡。
> 核发登记证、备案卡不得收取任何费用。

[第 11 条 · 证卡期限及核发费用 · 查看 Lean 形式化](宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证卡期限及核发费用。登记证有效期三年，备案卡有效期一年，核发不得收费。 -/
inductive StallCredential where
  | registration
  | filing

def credentialTerm : StallCredential → Nat
  | .registration => 3
  | .filing => 1

def compliantIssue (credential : StallCredential) (years fee : Nat) : Prop :=
  years = credentialTerm credential ∧ fee = 0

theorem filingCardHasOneYearAndNoIssueFee (years fee : Nat)
    (h : compliantIssue .filing years fee) : years = 1 ∧ fee = 0 := h

example : compliantIssue .registration 3 0 := by unfold compliantIssue; decide
example : ¬ compliantIssue .filing 1 1 := by unfold compliantIssue; decide
```

</details>

> 第二十三条　食品小作坊应当建立批发记录台帐，如实记录批发食品的名称、规格、数量、购货者名称及联系方式、销售日期等内容，或者保留载有相关信息的销售票据。记录、票据的保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。

[第 23 条 · 批发记录及保存期限 · 查看 Lean 形式化](宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批发记录及保存期限。如实留存批发台账或含相关信息的销售票据；明确保质期的至少保存至期满后六个月，否则至少保存二年。 -/
def wholesaleRecordCompliant (ledgerComplete receiptComplete : Bool)
    (monthsToExpiry : Option Nat) (retainedMonths : Nat) : Prop :=
  (ledgerComplete = true ∨ receiptComplete = true) ∧
    (match monthsToExpiry with
     | some months => months + 6
     | none => 24) ≤ retainedMonths

theorem retentionWithoutSpecifiedShelfLife (ledger receipt : Bool) (retained : Nat)
    (h : wholesaleRecordCompliant ledger receipt none retained) : 24 ≤ retained :=
  h.2

example : wholesaleRecordCompliant false true (some 8) 14 := by
  unfold wholesaleRecordCompliant
  decide

example : ¬ wholesaleRecordCompliant true false none 23 := by
  unfold wholesaleRecordCompliant
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [宁夏回族自治区专业技术人员继续教育条例](原文/宁夏回族自治区专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14869.lean#L11) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14870.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录14870.lean#L28) · [第 6 条 · 列举首项与共同条件之按项核对权利行使](条文补录18701.lean#L12) · [7](宁夏回族自治区专业技术人员继续教育条例.lean#L11) · [第 8 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 9 条 · 同句分段核对可选行为与可选行为](条文补录14849.lean#L12) · [第 10 条 · 机构身份与应办事项记录](条文补录14847.lean#L10) · [第 11 条 · 适用语境与履行义务](条文补录14870.lean#L45) · [第 12 条 · 适用语境与履行义务](条文补录14870.lean#L62) · [13](宁夏回族自治区专业技术人员继续教育条例.lean#L31) · [第 14 条 · 制度运行与推行核对](条文补录14841.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14870.lean#L79) · [第 16 条 · 制度运行与推行核对](条文补录14841.lean#L26) · [第 17 条 · 机构身份与应办事项记录](条文补录14847.lean#L28) · [第 18 条 · 备选经办方的同案记录](条文补录14802.lean#L12) · [第 19 条 · 内部条款的不符合或违反条件](条文补录32201.lean#L8) · [第 20 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 21 条 · 处分对象及认定核对](条文补录14821.lean#L11) · [第 22 条 · 两处明示条件及对应事项核对](条文补录14818.lean#L12) · [第 23 条 · 参照依据与可比性记录](条文补录14840.lean#L10) · [第 24 条 · 何时开始施行](条文补录14201.lean#L14) |
| [宁夏回族自治区中医药条例](原文/宁夏回族自治区中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad) | 57 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [4](宁夏回族自治区中医药条例.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 7 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 8 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 11 条 · 依指定依据办理](条文补录14406.lean#L13) · [12](宁夏回族自治区中医药条例.lean#L26) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 18 条 · 机构身份与应办事项记录](条文补录14405.lean#L10) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 20 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 25 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 26 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 27 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 30 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 31 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L11) · [第 32 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 34 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L9) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 39 条 · 适用语境与选择办理](条文补录14409.lean#L11) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L353) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 43 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 44 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 50 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 51 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 53 条 · 处理依据转引核对](条文补录14402.lean#L11) · [第 54 条 · 刑事责任分支](条文补录14407.lean#L13) · [第 55 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 56 条 · 刑事责任分支](条文补录14407.lean#L26) · [第 57 条 · 何时开始施行](条文补录14403.lean#L14) |
| [宁夏回族自治区乡、镇人民政府工作条例](原文/宁夏回族自治区乡、镇人民政府工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d) | 11 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L29) · [第 2 条 · 前件和对应事项之期间办理](条文补录19501.lean#L8) · [第 3 条 · 指定主体实际经办的核对](条文补录14844.lean#L10) · [4](宁夏回族自治区乡、镇人民政府工作条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14844.lean#L27) · [第 6 条 · 列举首项与共同条件之按项核对明列职责](条文补录18701.lean#L54) · [第 7 条 · 制度运行与推行核对](条文补录14841.lean#L41) · [8](宁夏回族自治区乡、镇人民政府工作条例.lean#L26) · [第 9 条 · 指定主体实际经办的核对](条文补录14074.lean#L10) · [第 10 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 11 条 · 何时开始施行](条文补录14201.lean#L28) |
| [宁夏回族自治区乡村振兴促进条例](原文/宁夏回族自治区乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d) | 72 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录14043.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14081.lean#L10) · [第 6 条 · 机构身份与职责记录](条文补录14081.lean#L28) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 8 条 · 机构身份与应办事项记录](条文补录14081.lean#L46) · [第 9 条 · 机构身份与应办事项记录](条文补录14081.lean#L64) · [第 10 条 · 机构身份与应办事项记录](条文补录14081.lean#L82) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L28) · [第 12 条 · 机构身份与应办事项记录](条文补录14081.lean#L100) · [13](宁夏回族自治区乡村振兴促进条例.lean#L11) · [第 14 条 · 机构身份与应办事项记录](条文补录14081.lean#L118) · [第 15 条 · 机构身份与应办事项记录](条文补录14081.lean#L136) · [第 16 条 · 机构身份与应办事项记录](条文补录14081.lean#L154) · [第 17 条 · 办理程度核对](条文补录14110.lean#L13) · [第 18 条 · 机构身份与应办事项记录](条文补录14081.lean#L172) · [第 19 条 · 机构身份与应办事项记录](条文补录14081.lean#L190) · [第 20 条 · 明示主体的整句履行义务](条文补录15004.lean#L11) · [第 21 条 · 机构身份与应办事项记录](条文补录14081.lean#L208) · [第 22 条 · 机构身份与应办事项记录](条文补录14081.lean#L226) · [第 23 条 · 机构身份与应办事项记录](条文补录14081.lean#L244) · [第 24 条 · 机构身份与应办事项记录](条文补录14081.lean#L262) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 26 条 · 机构身份与应办事项记录](条文补录14081.lean#L280) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 28 条 · 机构身份与应办事项记录](条文补录14081.lean#L298) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 31 条 · 工作措施与目标分列核对](条文补录14100.lean#L12) · [第 32 条 · 同句分段核对义务与可选行为](条文补录14095.lean#L12) · [第 33 条 · 机构身份与应办事项记录](条文补录14081.lean#L316) · [第 34 条 · 机构身份与应办事项记录](条文补录14081.lean#L334) · [第 35 条 · 机构身份与应办事项记录](条文补录14081.lean#L352) · [第 36 条 · 机构身份与应办事项记录](条文补录14081.lean#L370) · [第 37 条 · 机构身份与应办事项记录](条文补录14081.lean#L388) · [第 38 条 · 机构身份与应办事项记录](条文补录14081.lean#L406) · [第 39 条 · 机构身份与应办事项记录](条文补录14081.lean#L424) · [第 40 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L126) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 42 条 · 机构身份与应办事项记录](条文补录14081.lean#L442) · [第 43 条 · 正向行为及其限定核对](条文补录14109.lean#L12) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 45 条 · 指定主体实际经办的核对](条文补录14074.lean#L27) · [第 46 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 47 条 · 机构身份与应办事项记录](条文补录14081.lean#L460) · [第 48 条 · 机构身份与应办事项记录](条文补录14081.lean#L478) · [第 49 条 · 机构身份与应办事项记录](条文补录14081.lean#L496) · [第 50 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 51 条 · 机构身份与应办事项记录](条文补录14081.lean#L514) · [第 52 条 · 两项措施逐项核对](条文补录14100.lean#L31) · [第 53 条 · 机构身份与应办事项记录](条文补录14081.lean#L532) · [第 54 条 · 机构身份与应办事项记录](条文补录14081.lean#L550) · [第 55 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 57 条 · 机构身份与应办事项记录](条文补录14081.lean#L568) · [第 58 条 · 机构身份与应办事项记录](条文补录14081.lean#L586) · [第 59 条 · 机构身份与应办事项记录](条文补录14081.lean#L604) · [第 60 条 · 机构身份与应办事项记录](条文补录14081.lean#L622) · [第 61 条 · 机构身份与应办事项记录](条文补录14081.lean#L640) · [第 62 条 · 机构身份与应办事项记录](条文补录14081.lean#L658) · [第 63 条 · 适用语境与履行义务](条文补录14120.lean#L11) · [第 64 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 65 条 · 机构身份与应办事项记录](条文补录14081.lean#L676) · [66](宁夏回族自治区乡村振兴促进条例.lean#L27) · [第 67 条 · 机构身份与应办事项记录](条文补录14081.lean#L694) · [第 68 条 · 机构身份与应办事项记录](条文补录14081.lean#L712) · [第 69 条 · 机构身份与应办事项记录](条文补录14081.lean#L730) · [第 70 条 · 处理依据转引核对](条文补录14031.lean#L11) · [第 71 条 · 完整前件与适用依据分支](条文补录14029.lean#L11) · [第 72 条 · 何时开始施行](条文补录14201.lean#L45) |
| [宁夏回族自治区乡镇人民代表大会工作条例](原文/宁夏回族自治区乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0) | 46 | [第 1 条 · 立法目的中相邻的多项目标](条文补录32712.lean#L11) · [第 2 条 · 地方机关的辖区与机构类别](条文补录32731.lean#L9) · [第 3 条 · 监督主体与受监督对象](条文补录32753.lean#L8) · [第 4 条 · 组织构成及任职来源](条文补录32722.lean#L8) · [第 5 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L8) · [第 6 条 · 地方会议名义任期](条文补录32723.lean#L9) · [第 7 条 · 机关与会议行为对应](条文补录32724.lean#L8) · [第 8 条 · 条文主体的权限与职责类型](条文补录32733.lean#L8) · [第 9 条 · 地方机关的辖区与机构类别](条文补录32731.lean#L25) · [第 10 条 · 明示办理机关与程序步骤](条文补录32725.lean#L8) · [第 11 条 · 审议与决定的明示主体](条文补录32726.lean#L8) · [第 12 条 · 本级机关与本地层级的匹配](条文补录32734.lean#L9) · [第 13 条 · 明示选择分句的行使与保留](条文补录32735.lean#L9) · [14](宁夏回族自治区乡镇人民代表大会工作条例.lean#L11) · [第 15 条 · 指定单位办理及其前提](条文补录32736.lean#L10) · [第 16 条 · 机关与会议行为对应](条文补录32724.lean#L26) · [第 17 条 · 明示选择分句的行使与保留](条文补录32735.lean#L32) · [第 18 条 · 明示选择分句的行使与保留](条文补录32735.lean#L55) · [第 19 条 · 分句前提与独立选择许可核查](条文补录32754.lean#L11) · [20](宁夏回族自治区乡镇人民代表大会工作条例.lean#L34) · [第 21 条 · 同一事项的主体范围与选择办理](条文补录32755.lean#L11) · [第 22 条 · 审议与决定的明示主体](条文补录32726.lean#L27) · [第 23 条 · 明示禁止分句的触发与排除](条文补录32737.lean#L9) · [第 24 条 · 原列首项的适用要件与按项核对列明范围](条文补录32714.lean#L12) · [第 25 条 · 同一事项的主体范围与选择办理](条文补录32755.lean#L28) · [第 26 条 · 经指定机关办理的程序前提](条文补录32727.lean#L8) · [第 27 条 · 上一级机关与直接上级的匹配](条文补录32738.lean#L9) · [第 28 条 · 地方治理明确措施的记录](条文补录32749.lean#L12) · [第 29 条 · 向特定机关报告或申请](条文补录32728.lean#L8) · [第 30 条 · 前件和对应事项之事实前提](条文补录32706.lean#L8) · [第 31 条 · 本级机关与本地层级的匹配](条文补录32734.lean#L27) · [第 32 条 · 明示选择分句的行使与保留](条文补录32735.lean#L78) · [第 33 条 · 本地机关的归属和特定职务](条文补录32739.lean#L9) · [第 34 条 · 本地机关的归属和特定职务](条文补录32739.lean#L25) · [第 35 条 · 特定发言或表决不受追究](条文补录32756.lean#L8) · [第 36 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L28) · [第 37 条 · 整句前提与履行义务](条文补录32757.lean#L11) · [第 38 条 · 明示选择分句的行使与保留](条文补录32735.lean#L101) · [第 39 条 · 明示权利分句的行使与保留](条文补录32740.lean#L9) · [第 40 条 · 乡镇代表出缺的补选选区](条文补录32801.lean#L7) · [第 41 条 · 明示程序对象和机关层级范围](条文补录32741.lean#L8) · [第 42 条 · 明示办理主体与职责范围](条文补录32758.lean#L9) · [第 43 条 · 本地机关的归属和特定职务](条文补录32739.lean#L41) · [第 44 条 · 指定经费与列支范围之本级或同级预算列入核对](条文补录32705.lean#L11) · [第 45 条 · 地方治理明确措施的记录](条文补录32749.lean#L31) · [第 46 条 · 何时开始施行](条文补录32709.lean#L14) |
| [宁夏回族自治区交通运输综合行政执法条例](原文/宁夏回族自治区交通运输综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b) | 41 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L26) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录14129.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L45) · [5](宁夏回族自治区交通运输综合行政执法条例.lean#L11) · [第 6 条 · 列举事项的分项归属](条文补录14045.lean#L12) · [第 7 条 · 列举事项的分项归属](条文补录14045.lean#L29) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 9 条 · 机构身份与应办事项记录](条文补录14081.lean#L748) · [10](宁夏回族自治区交通运输综合行政执法条例.lean#L25) · [第 11 条 · 同案两步履行核对](条文补录14060.lean#L10) · [第 12 条 · 机构身份与应办事项记录](条文补录14081.lean#L766) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 14 条 · 必经手续要求](条文补录14026.lean#L13) · [第 15 条 · 列举禁令的行为命中](条文补录14045.lean#L46) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 17 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 18 条 · 同句分段核对可选行为与义务](条文补录14095.lean#L30) · [第 19 条 · 机构身份与应办事项记录](条文补录14081.lean#L784) · [第 20 条 · 机构身份与应办事项记录](条文补录14081.lean#L802) · [第 21 条 · 机构身份与应办事项记录](条文补录14081.lean#L820) · [第 22 条 · 限定方式与履行义务](条文补录14120.lean#L28) · [第 23 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 24 条 · 机构身份与应办事项记录](条文补录14081.lean#L838) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 28 条 · 义务限定核对·依据或标准](条文补录14108.lean#L12) · [第 29 条 · 机构身份与应办事项记录](条文补录14081.lean#L856) · [第 30 条 · 机构身份与应办事项记录](条文补录14081.lean#L874) · [第 31 条 · 机构身份与可选事项记录](条文补录14081.lean#L892) · [第 32 条 · 机构身份与应办事项记录](条文补录14081.lean#L910) · [第 33 条 · 制度建立和完善分项核对](条文补录14067.lean#L11) · [第 34 条 · 机构身份与应办事项记录](条文补录14081.lean#L928) · [第 35 条 · 机构身份与应办事项记录](条文补录14081.lean#L946) · [第 36 条 · 机构身份与应办事项记录](条文补录14081.lean#L964) · [第 37 条 · 机构身份与应办事项记录](条文补录14081.lean#L982) · [第 38 条 · 处理依据转引核对](条文补录14031.lean#L29) · [第 39 条 · 处分对象及认定核对](条文补录14031.lean#L47) · [第 40 条 · 刑事责任分支](条文补录14116.lean#L13) · [第 41 条 · 何时开始施行](条文补录14201.lean#L59) |
| [宁夏回族自治区产品质量监督管理条例](原文/宁夏回族自治区产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L47) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 3 条 · 机构身份与应办事项记录](条文补录14081.lean#L1000) · [第 4 条 · 机构身份与应办事项记录](条文补录14847.lean#L46) · [第 5 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 6 条 · 并列主体的权利行使](条文补录14856.lean#L11) · [第 7 条 · 可选行为记录](条文补录14848.lean#L12) · [第 8 条 · 制度运行与推行核对](条文补录14841.lean#L56) · [第 9 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L75) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L587) · [11](宁夏回族自治区产品质量监督管理条例.lean#L11) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L605) · [第 13 条 · 将字限定与同案行为核对](条文补录14812.lean#L11) · [14](宁夏回族自治区产品质量监督管理条例.lean#L26) · [第 15 条 · 义务和禁令分句分别核对](条文补录14873.lean#L12) · [第 16 条 · 同一记录可选事项核对](条文补录14806.lean#L11) · [第 17 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L96) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L623) · [第 19 条 · 限定方式与履行义务](条文补录14870.lean#L96) · [第 20 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 21 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 23 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L117) · [第 24 条 · 适用语境与履行义务](条文补录14870.lean#L113) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 26 条 · 同一义务下的连续要求记录](条文补录14804.lean#L11) · [第 27 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L138) · [第 28 条 · 适用语境与禁止行为](条文补录14870.lean#L130) · [第 29 条 · 适用语境与履行义务](条文补录14870.lean#L147) · [第 30 条 · 完整前件与应办分支](条文补录14029.lean#L28) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 32 条 · 完整前件与可选分支](条文补录14029.lean#L45) · [第 33 条 · 机关承办候选逐项核对](条文补录14846.lean#L10) · [第 34 条 · 转引依据与办理记录](条文补录14065.lean#L10) · [第 35 条 · 刑事责任分支](条文补录14866.lean#L13) · [第 36 条 · 刑事责任分支](条文补录14866.lean#L26) · [第 37 条 · 责令事项及前提核对](条文补录14821.lean#L29) · [第 38 条 · 赔偿和致损归属核对](条文补录14821.lean#L47) · [第 39 条 · 处罚条件及认定核对](条文补录14821.lean#L65) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 41 条 · 责令事项及前提核对](条文补录14821.lean#L83) · [第 42 条 · 赔偿和致损归属核对](条文补录14821.lean#L101) · [第 43 条 · 处理依据转引核对](条文补录14821.lean#L119) · [第 44 条 · 完整前件与可选分支](条文补录14819.lean#L11) · [第 45 条 · 刑事责任分支](条文补录14866.lean#L39) · [第 46 条 · 何时开始施行](条文补录14201.lean#L73) |
| [宁夏回族自治区人口与计划生育条例](原文/宁夏回族自治区人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L29) · [第 2 条 · 适用语境与履行义务](条文补录14120.lean#L45) · [第 3 条 · 多项原则分项复核](条文补录14055.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14074.lean#L44) · [第 5 条 · 适用语境与履行义务](条文补录14120.lean#L62) · [第 6 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 7 条 · 转引依据与办理记录](条文补录14065.lean#L26) · [第 8 条 · 机构身份与应办事项记录](条文补录14081.lean#L1018) · [第 9 条 · 机构身份与应办事项记录](条文补录14081.lean#L1036) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 11 条 · 工作措施与目标分列核对](条文补录14100.lean#L50) · [第 12 条 · 机构身份与应办事项记录](条文补录14081.lean#L1054) · [第 13 条 · 工作措施与目标分列核对](条文补录14100.lean#L69) · [第 14 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L10) · [第 15 条 · 机构身份与应办事项记录](条文补录14081.lean#L1072) · [第 16 条 · 正向行为及其限定核对](条文补录14109.lean#L28) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 18 条 · 机构身份与应办事项记录](条文补录14081.lean#L1090) · [第 19 条 · 机构身份与应办事项记录](条文补录14081.lean#L1108) · [第 20 条 · 主语或事项与履行记录](条文补录14043.lean#L30) · [第 21 条 · 机构身份与应办事项记录](条文补录14081.lean#L1126) · [第 22 条 · 机构身份与应办事项记录](条文补录14081.lean#L1144) · [第 23 条 · 适用语境与选择办理](条文补录14120.lean#L79) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 25 条 · 转引依据与办理记录](条文补录14065.lean#L42) · [第 26 条 · 转引依据与办理记录](条文补录14065.lean#L58) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 31 条 · 直接禁止行为](条文补录14868.lean#L13) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 33 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 35 条 · 公开、自愿或无偿等行为限定](条文补录36401.lean#L10) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 37 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [38](宁夏回族自治区人口与计划生育条例.lean#L16) · [第 39 条 · 机构身份与禁止事项记录](条文补录14081.lean#L1162) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 41 条 · 机构身份与应办事项记录](条文补录14081.lean#L1180) · [第 42 条 · 完整前件与可选分支](条文补录14029.lean#L62) · [第 43 条 · 适用语境与履行义务](条文补录14120.lean#L96) · [第 44 条 · 按项核对办理规定](条文补录14057.lean#L12) · [第 45 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L12) · [第 46 条 · 完整前件与应办分支](条文补录14029.lean#L79) · [第 47 条 · 机构身份与应办事项记录](条文补录14081.lean#L1198) · [第 48 条 · 首项明确行为的行使权利](条文补录18401.lean#L28) · [第 49 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 50 条 · 机构身份与应办事项记录](条文补录14081.lean#L1216) · [第 51 条 · 主语或事项与履行记录](条文补录14043.lean#L48) · [第 52 条 · 机构身份与应办事项记录](条文补录14081.lean#L1234) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 54 条 · 刑事责任分支](条文补录14116.lean#L26) · [第 55 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 56 条 · 刑事责任分支](条文补录14116.lean#L39) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 58 条 · 责令事项及前提核对](条文补录14031.lean#L65) · [第 59 条 · 列举行为择一核对](条文补录14010.lean#L11) · [第 60 条 · 何时开始施行](条文补录14201.lean#L87) |
| [宁夏回族自治区人才市场条例](原文/宁夏回族自治区人才市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5) | 44 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 适用语境与履行义务](条文补录14120.lean#L113) · [第 4 条 · 机构身份与应办事项记录](条文补录14081.lean#L1252) · [第 5 条 · 机构身份与职责记录](条文补录14081.lean#L1270) · [第 6 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 7 条 · 明示条件下不受特定限制](条文补录23201.lean#L8) · [8](宁夏回族自治区人才市场条例.lean#L11) · [第 9 条 · 完整前件与指定办理分支](条文补录14029.lean#L96) · [第 10 条 · 完整前件与应办分支](条文补录14029.lean#L113) · [第 11 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L30) · [第 12 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 13 条 · 按项核对可选方式](条文补录14057.lean#L29) · [第 14 条 · 机构身份与应办事项记录](条文补录14081.lean#L1288) · [第 15 条 · 列举禁令的行为命中](条文补录14045.lean#L63) · [第 16 条 · 机构身份与应办事项记录](条文补录14081.lean#L1306) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 19 条 · 同一记录可选事项核对](条文补录14006.lean#L11) · [第 20 条 · 对应履行行为与禁止行为](条文补录14073.lean#L12) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 22 条 · 完整前件与应办分支](条文补录14029.lean#L130) · [第 23 条 · 主语或事项与履行记录](条文补录14043.lean#L66) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 27 条 · 列举禁令的行为命中](条文补录14045.lean#L80) · [第 28 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 30 条 · 事项及完整规范内容核对·禁止行为](条文补录15201.lean#L11) · [31](宁夏回族自治区人才市场条例.lean#L32) · [第 32 条 · 职责清单中适用项目的记录](条文补录14045.lean#L97) · [第 33 条 · 机构身份与应办事项记录](条文补录14081.lean#L1324) · [第 34 条 · 机构身份与应办事项记录](条文补录14081.lean#L1342) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 39 条 · 赔偿和致损归属核对](条文补录14031.lean#L83) · [第 40 条 · 赔偿和致损归属核对](条文补录14031.lean#L101) · [第 41 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L137) · [第 42 条 · 单独分句中的选择办理](条文补录16401.lean#L119) · [第 43 条 · 处分对象及认定核对](条文补录14031.lean#L119) · [第 44 条 · 何时开始施行](条文补录14201.lean#L101) |
| [宁夏回族自治区人才资源开发条例](原文/宁夏回族自治区人才资源开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L47) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L12) · [第 3 条 · 适用语境与履行义务](条文补录14120.lean#L130) · [第 4 条 · 地方制度与区域适用事项](条文补录41401.lean#L7) · [第 5 条 · 主语或事项与履行记录](条文补录14043.lean#L84) · [第 6 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 7 条 · 同一事项中的两类活动记录](条文补录35001.lean#L10) · [第 8 条 · 将字限定与同案行为核对](条文补录14020.lean#L11) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 11 条 · 机构身份与应办事项记录](条文补录14081.lean#L1360) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 13 条 · 机构身份与应办事项记录](条文补录14081.lean#L1378) · [第 14 条 · 适用语境与履行义务](条文补录14120.lean#L147) · [第 15 条 · 同一义务下的连续要求记录](条文补录14003.lean#L62) · [第 16 条 · 指定主体实际经办的核对](条文补录14074.lean#L61) · [17](宁夏回族自治区人才资源开发条例.lean#L11) · [第 18 条 · 机构身份与应办事项记录](条文补录14081.lean#L1396) · [19](宁夏回族自治区人才资源开发条例.lean#L30) · [第 20 条 · 机构身份与应办事项记录](条文补录14081.lean#L1414) · [第 21 条 · 义务履行逐份记录核对](条文补录14112.lean#L12) · [第 22 条 · 机构身份与应办事项记录](条文补录14081.lean#L1432) · [第 23 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 24 条 · 工作措施与目标分列核对](条文补录14100.lean#L88) · [第 25 条 · 适用语境与履行义务](条文补录14120.lean#L164) · [第 26 条 · 制度建设动作核对](条文补录14067.lean#L26) · [第 27 条 · 机构身份与应办事项记录](条文补录14081.lean#L1450) · [第 28 条 · 机构身份与应办事项记录](条文补录14081.lean#L1468) · [第 29 条 · 对字限定与同案行为核对](条文补录14020.lean#L26) · [第 30 条 · 同句分段核对义务与义务](条文补录14095.lean#L48) · [第 31 条 · 处分对象及认定核对](条文补录14031.lean#L137) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 33 条 · 何时开始施行](条文补录14201.lean#L115) |
| [宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例](原文/宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L65) · [第 2 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 3 条 · 地方制度与区域适用事项](条文补录41401.lean#L24) · [第 4 条 · 机构身份与应办事项记录](条文补录14081.lean#L1486) · [第 5 条 · 同句分段核对义务与义务](条文补录14095.lean#L66) · [第 6 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L96) · [第 7 条 · 适用语境与履行义务](条文补录14120.lean#L181) · [第 8 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L27) · [第 9 条 · 适用语境与履行义务](条文补录14120.lean#L198) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [11](宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例.lean#L11) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 13 条 · 指定主体实际经办的核对](条文补录14074.lean#L78) · [第 14 条 · 适用语境与选择办理](条文补录14120.lean#L215) · [第 15 条 · 指定事件之后的办理记录](条文补录14049.lean#L10) · [第 16 条 · 指定主体实际经办的核对](条文补录14074.lean#L95) · [第 17 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L48) · [第 18 条 · 适用语境与禁止行为](条文补录14120.lean#L232) · [第 19 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 20 条 · 机构身份与应办事项记录](条文补录14081.lean#L1504) · [第 21 条 · 机构身份与应办事项记录](条文补录14081.lean#L1522) · [第 22 条 · 同句分段核对义务与义务](条文补录14095.lean#L84) · [第 23 条 · 同句分段核对义务与义务](条文补录14095.lean#L102) · [24](宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例.lean#L31) · [第 25 条 · 机构身份与应办事项记录](条文补录14081.lean#L1540) · [第 26 条 · 同一记录办理事项核对](条文补录14006.lean#L27) · [第 27 条 · 同一义务下的连续要求记录](条文补录14003.lean#L79) · [第 28 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L66) · [第 29 条 · 指定事件之后的办理记录](条文补录14049.lean#L26) · [第 30 条 · 义务和义务分句分别核对](条文补录14130.lean#L12) · [第 31 条 · 机构身份与应办事项记录](条文补录14081.lean#L1558) · [第 32 条 · 适用语境与履行义务](条文补录14120.lean#L249) · [第 33 条 · 限定方式与履行义务](条文补录14120.lean#L266) · [第 34 条 · 同一义务下的连续要求记录](条文补录14003.lean#L96) · [第 35 条 · 适用语境与选择办理](条文补录14120.lean#L283) · [第 36 条 · 选项和选项分句分别核对](条文补录14130.lean#L28) · [第 37 条 · 适用语境与选择办理](条文补录14120.lean#L300) · [第 38 条 · 前件和对应事项之事后办理](条文补录19501.lean#L44) · [第 39 条 · 机构身份与应办事项记录](条文补录14081.lean#L1576) · [第 40 条 · 联名路径人数下限](条文补录14059.lean#L13) · [第 41 条 · 适用语境与履行义务](条文补录14120.lean#L317) · [第 42 条 · 刑事责任分支](条文补录14116.lean#L52) · [第 43 条 · 指定主体实际经办的核对](条文补录14074.lean#L112) · [第 44 条 · 参照依据与可比性记录](条文补录14065.lean#L74) · [第 45 条 · 何时开始施行](条文补录14201.lean#L129) |
| [宁夏回族自治区人民代表大会及其常务委员会立法程序规定](原文/宁夏回族自治区人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d) | 59 | [第 1 条 · 立法目的中相邻的多项目标](条文补录32712.lean#L29) · [第 2 条 · 本法规的直接适用与参照](条文补录32716.lean#L8) · [第 3 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L9) · [第 4 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L32) · [第 5 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L48) · [第 6 条 · 明示选择分句的行使与保留](条文补录32735.lean#L124) · [7](宁夏回族自治区人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 8 条 · 本法规的直接适用与参照](条文补录32716.lean#L22) · [第 9 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L55) · [第 10 条 · 明示办理机关与程序步骤](条文补录32725.lean#L26) · [第 11 条 · 明示程序对象和机关层级范围](条文补录32741.lean#L25) · [第 12 条 · 明示程序对象和机关层级范围](条文补录32741.lean#L42) · [第 13 条 · 经指定机关办理的程序前提](条文补录32727.lean#L26) · [第 14 条 · 原句承办机关与指定办理环节](条文补录32702.lean#L10) · [第 15 条 · 明示程序对象和机关层级范围](条文补录32741.lean#L59) · [第 16 条 · 明示程序对象和机关层级范围](条文补录32741.lean#L76) · [第 17 条 · 明示办理机关与程序步骤](条文补录32725.lean#L44) · [第 18 条 · 明示选择分句的行使与保留](条文补录32735.lean#L147) · [第 19 条 · 明示选择分句的行使与保留](条文补录32735.lean#L170) · [20](宁夏回族自治区人民代表大会及其常务委员会立法程序规定.lean#L28) · [第 21 条 · 同一事项的主体范围与选择办理](条文补录32755.lean#L45) · [第 22 条 · 整句前提与履行义务](条文补录32757.lean#L28) · [第 23 条 · 明示选择分句的行使与保留](条文补录32735.lean#L193) · [第 24 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L78) · [第 25 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L101) · [第 26 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L68) · [第 27 条 · 但书及除外情形与一般规则](条文补录32707.lean#L8) · [第 28 条 · 提请议决的对象和环节](条文补录32729.lean#L8) · [第 29 条 · 经指定机关办理的程序前提](条文补录32727.lean#L44) · [第 30 条 · 明示选择分句的行使与保留](条文补录32735.lean#L216) · [第 31 条 · 条文主体的权限与职责类型](条文补录32733.lean#L28) · [第 32 条 · 经指定机关办理的程序前提](条文补录32727.lean#L62) · [第 33 条 · 明示办理机关与程序步骤](条文补录32725.lean#L62) · [第 34 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L124) · [第 35 条 · 明示程序对象和机关层级范围](条文补录32741.lean#L93) · [第 36 条 · 经指定机关办理的程序前提](条文补录32727.lean#L80) · [第 37 条 · 明示办理机关与程序步骤](条文补录32725.lean#L80) · [第 38 条 · 地方措施的行为与目标分别核实](条文补录32750.lean#L12) · [第 39 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L147) · [第 40 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L88) · [第 41 条 · 同一事项的主体范围与选择办理](条文补录32755.lean#L62) · [第 42 条 · 整句前提与履行义务](条文补录32757.lean#L45) · [第 43 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L170) · [第 44 条 · 向特定机关报告或申请](条文补录32728.lean#L26) · [第 45 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L193) · [第 46 条 · 条文主体的权限与职责类型](条文补录32733.lean#L48) · [第 47 条 · 同一事项的主体范围与履行义务](条文补录32759.lean#L11) · [第 48 条 · 同一事项的主体范围与履行义务](条文补录32759.lean#L28) · [第 49 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L216) · [第 50 条 · 同一事项的主体范围与履行义务](条文补录32759.lean#L45) · [第 51 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L239) · [第 52 条 · 同一事项的主体范围与履行义务](条文补录32759.lean#L62) · [第 53 条 · 条文主体的权限与职责类型](条文补录32733.lean#L68) · [第 54 条 · 地方机关的辖区与机构类别](条文补录32731.lean#L41) · [第 55 条 · 明示程序对象和机关层级范围](条文补录32741.lean#L110) · [第 56 条 · 明示办理机关与程序步骤](条文补录32725.lean#L98) · [第 57 条 · 地方解释的效力层级](条文补录32730.lean#L9) · [第 58 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L262) · [第 59 条 · 何时开始施行](条文补录32710.lean#L14) |
| [宁夏回族自治区人民代表大会常务委员会人事任免工作条例](原文/宁夏回族自治区人民代表大会常务委员会人事任免工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L83) · [第 2 条 · 适用语境与履行义务](条文补录14120.lean#L334) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 9 条 · 完整前件与排除分支](条文补录14029.lean#L147) · [10](宁夏回族自治区人民代表大会常务委员会人事任免工作条例.lean#L11) · [第 11 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L12) · [第 12 条 · 条件与行为同案核对](条文补录14079.lean#L11) · [第 13 条 · 完整前件与应办分支](条文补录14819.lean#L28) · [第 14 条 · 指定主体实际经办的核对](条文补录14074.lean#L129) · [第 15 条 · 同句分段核对禁止与义务](条文补录14095.lean#L120) · [第 16 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 17 条 · 办理事项与权限核对](条文补录14068.lean#L12) · [第 18 条 · 提请或提名与具体人事事项](条文补录23101.lean#L8) · [第 19 条 · 办理事项与权限核对](条文补录14068.lean#L30) · [第 20 条 · 办理事项与权限核对](条文补录14068.lean#L48) · [第 21 条 · 明示办理机关与程序步骤](条文补录29201.lean#L8) · [第 22 条 · 经准许或通过后的事项时序](条文补录14111.lean#L12) · [第 23 条 · 联名路径人数下限](条文补录14059.lean#L30) · [第 24 条 · 同句分段核对义务与义务](条文补录14095.lean#L138) · [第 25 条 · 指定主体作出决定的核对](条文补录14074.lean#L146) · [第 26 条 · 适用语境与履行义务](条文补录14120.lean#L351) · [第 27 条 · 前件和对应事项之同时办理](条文补录19501.lean#L62) · [第 28 条 · 适用语境与履行义务](条文补录14120.lean#L368) · [第 29 条 · 单独分句中的选择办理](条文补录16401.lean#L155) · [第 30 条 · 明列经办方与办理记录](条文补录14001.lean#L27) · [第 31 条 · 适用语境与履行义务](条文补录14120.lean#L385) · [第 32 条 · 指定主体实际经办的核对](条文补录14074.lean#L163) · [第 33 条 · 同句分段核对义务与可选行为](条文补录14095.lean#L156) · [34](宁夏回族自治区人民代表大会常务委员会人事任免工作条例.lean#L26) · [第 35 条 · 指定主体实际经办的核对](条文补录14074.lean#L180) · [第 36 条 · 机构身份与应办事项记录](条文补录14081.lean#L1594) · [第 37 条 · 同一记录办理事项核对](条文补录14006.lean#L43) · [第 38 条 · 同句分段核对禁止与禁止](条文补录14849.lean#L30) · [第 39 条 · 完整前件与应办分支](条文补录14029.lean#L164) · [第 40 条 · 参照依据与可比性记录](条文补录14065.lean#L90) · [第 41 条 · 何时开始施行](条文补录14201.lean#L143) |
| [宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定](原文/宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0) | 12 | [第 1 条 · 制定目的与明列依据核对](条文补录14829.lean#L65) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [3](宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定.lean#L11) · [第 4 条 · 主语或事项与履行记录](条文补录14828.lean#L12) · [第 5 条 · 明列经办方与办理记录](条文补录14802.lean#L27) · [第 6 条 · 明示承办与办理环节](条文补录14808.lean#L10) · [7](宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定.lean#L34) · [第 8 条 · 义务限定核对·时机与频次](条文补录14858.lean#L12) · [第 9 条 · 适用语境与履行义务](条文补录14870.lean#L164) · [第 10 条 · 本地机关的归属和特定职务](条文补录31401.lean#L41) · [第 11 条 · 参照依据与可比性记录](条文补录14840.lean#L26) · [第 12 条 · 何时开始施行](条文补录14201.lean#L160) |
| [宁夏回族自治区人民代表大会常务委员会立法听证条例](原文/宁夏回族自治区人民代表大会常务委员会立法听证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L83) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L130) · [第 3 条 · 适用语境与履行义务](条文补录14120.lean#L402) · [第 4 条 · 定义的属类与限定语核对](条文补录14822.lean#L11) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 6 条 · 指定主体作出决定的核对](条文补录14844.lean#L44) · [第 7 条 · 适用语境与选择办理](条文补录14870.lean#L181) · [第 8 条 · 明示承办与办理环节](条文补录14808.lean#L26) · [第 9 条 · 指定事件之前的办理记录](条文补录14832.lean#L10) · [第 10 条 · 适用语境与履行义务](条文补录14120.lean#L419) · [11](宁夏回族自治区人民代表大会常务委员会立法听证条例.lean#L11) · [第 12 条 · 转引依据与办理记录](条文补录14840.lean#L42) · [第 13 条 · 义务和选项分句分别核对](条文补录14873.lean#L28) · [第 14 条 · 适用语境与履行义务](条文补录14870.lean#L198) · [第 15 条 · 适用语境与履行义务](条文补录14870.lean#L215) · [第 16 条 · 指定主体实际经办的核对](条文补录14844.lean#L61) · [第 17 条 · 机构身份与可选事项记录](条文补录14847.lean#L64) · [第 18 条 · 适用语境与履行义务](条文补录14870.lean#L232) · [第 19 条 · 义务限定核对·所涉对象](条文补录14858.lean#L33) · [第 20 条 · 同句分段核对可选行为与可选行为](条文补录14849.lean#L48) · [第 21 条 · 指定事件之后的办理记录](条文补录14832.lean#L26) · [22](宁夏回族自治区人民代表大会常务委员会立法听证条例.lean#L29) · [第 23 条 · 指定事件之后的办理记录](条文补录14832.lean#L42) · [第 24 条 · 同一义务下的连续要求记录](条文补录14804.lean#L28) · [第 25 条 · 机构身份与应办事项记录](条文补录14847.lean#L82) · [第 26 条 · 参照依据与可比性记录](条文补录14840.lean#L58) · [第 27 条 · 何时开始施行](条文补录14201.lean#L174) |
| [宁夏回族自治区人民代表大会常务委员会组成人员守则](原文/宁夏回族自治区人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L101) · [第 2 条 · 主语或事项与履行记录](条文补录14043.lean#L102) · [第 3 条 · 同一义务下的连续要求记录](条文补录14003.lean#L113) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L130) · [第 5 条 · 适用语境与履行义务](条文补录14120.lean#L436) · [第 6 条 · 适用语境与履行义务](条文补录14120.lean#L453) · [第 7 条 · 适用语境与履行义务](条文补录14120.lean#L470) · [第 8 条 · 适用语境与履行义务](条文补录14120.lean#L487) · [第 9 条 · 适用语境与履行义务](条文补录14120.lean#L504) · [第 10 条 · 主语或事项与履行记录](条文补录14043.lean#L120) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L147) · [第 12 条 · 同一义务下的连续要求记录](条文补录14003.lean#L164) · [13](宁夏回族自治区人民代表大会常务委员会组成人员守则.lean#L11) · [第 14 条 · 主语或事项与履行记录](条文补录14043.lean#L138) · [第 15 条 · 指定事件之前的办理记录](条文补录14049.lean#L42) · [第 16 条 · 主语或事项与履行记录](条文补录14043.lean#L156) · [17](宁夏回族自治区人民代表大会常务委员会组成人员守则.lean#L36) · [第 18 条 · 同一义务下的连续要求记录](条文补录14003.lean#L181) · [第 19 条 · 适用语境与履行义务](条文补录14120.lean#L521) · [第 20 条 · 完整前件与应办分支](条文补录14029.lean#L181) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 22 条 · 适用语境与履行义务](条文补录14120.lean#L538) · [第 23 条 · 适用语境与履行义务](条文补录14120.lean#L555) · [第 24 条 · 处理依据转引核对](条文补录14031.lean#L155) · [第 25 条 · 何时开始施行](条文补录18101.lean#L14) |
| [宁夏回族自治区人民代表大会常务委员会议事规则](原文/宁夏回族自治区人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L119) · [第 2 条 · 明列依据与办理记录核对](条文补录14002.lean#L11) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 4 条 · 指定主体实际经办的核对](条文补录14074.lean#L197) · [第 5 条 · 主语或事项与履行记录](条文补录14043.lean#L174) · [第 6 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L174) · [第 7 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [8](宁夏回族自治区人民代表大会常务委员会议事规则.lean#L11) · [第 9 条 · 指定主体实际经办的核对](条文补录14074.lean#L214) · [第 10 条 · 单独分句中的选择办理](条文补录16401.lean#L173) · [第 11 条 · 适用语境与履行义务](条文补录14120.lean#L572) · [第 12 条 · 适用语境与选择办理](条文补录14120.lean#L589) · [第 13 条 · 所据情况和办理记录](条文补录14016.lean#L12) · [第 14 条 · 机构身份与应办事项记录](条文补录14081.lean#L1612) · [第 15 条 · 可选行为记录](条文补录14093.lean#L12) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L875) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 18 条 · 指定主体实际经办的核对](条文补录14074.lean#L231) · [第 19 条 · 明列经办方与办理记录](条文补录14001.lean#L42) · [第 20 条 · 主语或事项与履行记录](条文补录14043.lean#L192) · [第 21 条 · 适用语境与履行义务](条文补录14120.lean#L606) · [第 22 条 · 可选委托记录](条文补录14093.lean#L31) · [第 23 条 · 适用语境与履行义务](条文补录14120.lean#L623) · [第 24 条 · 适用语境与选择办理](条文补录14120.lean#L640) · [第 25 条 · 适用语境与选择办理](条文补录14120.lean#L657) · [第 26 条 · 议程及表决前阶段核对](条文补录14009.lean#L12) · [第 27 条 · 暂缓表决记录](条文补录14093.lean#L50) · [第 28 条 · 指定主体实际经办的核对](条文补录14074.lean#L248) · [第 29 条 · 适用语境与履行义务](条文补录14120.lean#L674) · [第 30 条 · 指定事件之后的办理记录](条文补录14049.lean#L58) · [第 31 条 · 机构身份与可选事项记录](条文补录14081.lean#L1630) · [第 32 条 · 机构身份与可选事项记录](条文补录14081.lean#L1648) · [第 33 条 · 适用语境与履行义务](条文补录14120.lean#L691) · [第 34 条 · 机构身份与可选事项记录](条文补录14081.lean#L1666) · [第 35 条 · 适用语境与选择办理](条文补录14120.lean#L708) · [36](宁夏回族自治区人民代表大会常务委员会议事规则.lean#L35) · [第 37 条 · 机构身份与应办事项记录](条文补录14081.lean#L1684) · [第 38 条 · 撤回后终止审议或质询](条文补录18601.lean#L9) · [第 39 条 · 机构身份与可选事项记录](条文补录14081.lean#L1702) · [第 40 条 · 主语或事项与履行记录](条文补录14043.lean#L210) · [第 41 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L192) · [第 42 条 · 适用语境与履行义务](条文补录14120.lean#L725) · [第 43 条 · 修正案优先表决](条文补录18601.lean#L27) · [第 44 条 · 投票表决方式与适用事项](条文补录23101.lean#L27) · [第 45 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 46 条 · 何时开始施行](条文补录14201.lean#L188) |
| [宁夏回族自治区人民武装工作条例](原文/宁夏回族自治区人民武装工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c) | 46 | [第 1 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L10) · [第 2 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L8) · [第 3 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L7) · [第 4 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L24) · [第 5 条 · 同级机关与参照层级的匹配](条文补录32008.lean#L9) · [第 6 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L9) · [第 7 条 · 公开、自愿或无偿等行为限定](条文补录36401.lean#L29) · [第 8 条 · 专职干部任职条件的并列要求](条文补录44601.lean#L7) · [第 9 条 · 地方分句中的行为和依据核对](条文补录32010.lean#L9) · [第 10 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L9) · [第 11 条 · 公民预备役登记适用](条文补录41501.lean#L7) · [第 12 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L29) · [第 13 条 · 地方条文的公共服务对象和行政事项](条文补录45101.lean#L7) · [第 14 条 · 地方制度与区域适用事项](条文补录41401.lean#L58) · [第 15 条 · 办事时间与组织方式的限定](条文补录36402.lean#L10) · [第 16 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L9) · [第 17 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L25) · [第 18 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L27) · [第 19 条 · 主体及健全、落实两项要求](条文补录48103.lean#L8) · [第 20 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L41) · [第 21 条 · 地方分句所列主体与事项类别](条文补录32012.lean#L8) · [第 22 条 · 条款指定单位与人员的关系](条文补录32901.lean#L9) · [第 23 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L47) · [第 24 条 · 地方制度与区域适用事项](条文补录41401.lean#L75) · [第 25 条 · 地方条文的公共服务对象和行政事项](条文补录45101.lean#L24) · [第 26 条 · 地方分句中的行为和依据核对](条文补录32010.lean#L30) · [第 27 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L29) · [第 28 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L45) · [第 29 条 · 上下级机关和本级机构的对应](条文补录36301.lean#L11) · [第 30 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L25) · [第 31 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L41) · [第 32 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L10) · [第 33 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L57) · [第 34 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L44) · [35](宁夏回族自治区人民武装工作条例.lean#L11) · [第 36 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L57) · [第 37 条 · 条款指定单位与人员的关系](条文补录32901.lean#L22) · [第 38 条 · 许可、同意及未获批准的前提](条文补录36801.lean#L9) · [第 39 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [40](宁夏回族自治区人民武装工作条例.lean#L26) · [第 41 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L61) · [第 42 条 · 同级机关与参照层级的匹配](条文补录32008.lean#L27) · [第 43 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L50) · [第 44 条 · 明示责任条件和处理类别](条文补录32301.lean#L8) · [第 45 条 · 地方分句中的行为和依据核对](条文补录32010.lean#L51) · [第 46 条 · 何时开始施行](条文补录32003.lean#L14) |
| [宁夏回族自治区人民调解条例](原文/宁夏回族自治区人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录14042.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L41) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L30) · [第 4 条 · 逐项要求的履行记录](条文补录14045.lean#L114) · [第 5 条 · 机构身份与应办事项记录](条文补录14081.lean#L1720) · [第 6 条 · 指定主体实际经办的核对](条文补录14074.lean#L265) · [第 7 条 · 指定主体实际经办的核对](条文补录14074.lean#L282) · [第 8 条 · 转引依据与办理记录](条文补录14065.lean#L106) · [第 9 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L27) · [第 10 条 · 指定主体实际经办的核对](条文补录14074.lean#L299) · [第 11 条 · 机构身份与可选事项记录](条文补录14081.lean#L1738) · [第 12 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14081.lean#L1756) · [第 14 条 · 两项措施逐项核对](条文补录14100.lean#L107) · [第 15 条 · 主语或事项与履行记录](条文补录14043.lean#L228) · [第 16 条 · 列举事项的分项归属](条文补录14045.lean#L131) · [第 17 条 · 适用语境与履行义务](条文补录14120.lean#L742) · [第 18 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 19 条 · 择一事由的触发](条文补录14045.lean#L148) · [第 20 条 · 机构身份与可选事项记录](条文补录14081.lean#L1774) · [第 21 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L210) · [第 22 条 · 指定主体实际经办的核对](条文补录14074.lean#L316) · [23](宁夏回族自治区人民调解条例.lean#L11) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 25 条 · 同句分段核对义务与可选行为](条文补录14095.lean#L228) · [26](宁夏回族自治区人民调解条例.lean#L29) · [第 27 条 · 义务限定核对·依据或标准](条文补录14108.lean#L33) · [第 28 条 · 前件和对应事项之事后办理](条文补录19501.lean#L116) · [第 29 条 · 机构身份与应办事项记录](条文补录14081.lean#L1792) · [第 30 条 · 适用语境与履行义务](条文补录14120.lean#L759) · [第 31 条 · 按项核对办理要求](条文补录14057.lean#L46) · [第 32 条 · 指定主体实际经办的核对](条文补录14074.lean#L333) · [第 33 条 · 机构身份与应办事项记录](条文补录14082.lean#L10) · [第 34 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L183) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 36 条 · 完整前件与可选分支](条文补录14029.lean#L198) · [第 37 条 · 程度条件与前段情形分开核对](条文补录14028.lean#L84) · [第 38 条 · 刑事责任分支](条文补录14116.lean#L65) · [第 39 条 · 程度条件与前段情形分开核对](条文补录14028.lean#L102) · [第 40 条 · 何时开始施行](条文补录14201.lean#L222) |
| [宁夏回族自治区价格条例](原文/宁夏回族自治区价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L137) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L56) · [第 3 条 · 机构身份与应办事项记录](条文补录14082.lean#L28) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录14040.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录14120.lean#L776) · [第 6 条 · 列举事项的分项归属](条文补录14045.lean#L165) · [第 7 条 · 机构身份与应办事项记录](条文补录14082.lean#L46) · [第 8 条 · 列举禁令的行为命中](条文补录14045.lean#L182) · [第 9 条 · 完整前件与应办分支](条文补录14029.lean#L215) · [第 10 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [11](宁夏回族自治区价格条例.lean#L11) · [第 12 条 · 适用语境与履行义务](条文补录14120.lean#L793) · [第 13 条 · 机构身份与应办事项记录](条文补录14082.lean#L64) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 15 条 · 适用语境与履行义务](条文补录14120.lean#L810) · [第 16 条 · 适用语境与履行义务](条文补录14120.lean#L827) · [第 17 条 · 完整前件与应办分支](条文补录14029.lean#L232) · [18](宁夏回族自治区价格条例.lean#L30) · [第 19 条 · 适用语境与履行义务](条文补录14120.lean#L844) · [第 20 条 · 机构身份与应办事项记录](条文补录14082.lean#L82) · [第 21 条 · 限定方式与履行义务](条文补录14870.lean#L249) · [第 22 条 · 同一义务下的连续要求记录](条文补录14003.lean#L198) · [第 23 条 · 机构身份与应办事项记录](条文补录14082.lean#L100) · [第 24 条 · 机构身份与应办事项记录](条文补录14082.lean#L118) · [第 25 条 · 适用语境与选择办理](条文补录14120.lean#L861) · [第 26 条 · 机构身份与应办事项记录](条文补录14082.lean#L136) · [第 27 条 · 列举前两项分别核对](条文补录14053.lean#L11) · [第 28 条 · 正向行为及其限定核对](条文补录14859.lean#L12) · [第 29 条 · 机构身份与应办事项记录](条文补录14082.lean#L154) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 31 条 · 择一事由的触发](条文补录14045.lean#L199) · [第 32 条 · 机构身份与应办事项记录](条文补录14082.lean#L172) · [第 33 条 · 并列主体的权利行使](条文补录14856.lean#L26) · [第 34 条 · 处理依据转引核对](条文补录14031.lean#L173) · [第 35 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 36 条 · 条件许可行为](条文补录14099.lean#L12) · [第 37 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 38 条 · 履职行为处分核对](条文补录14801.lean#L12) · [第 39 条 · 何时开始施行](条文补录14201.lean#L236) |
| [宁夏回族自治区企业民主管理条例](原文/宁夏回族自治区企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L155) · [第 2 条 · 直接适用与事项核对](条文补录14012.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14003.lean#L215) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 5 条 · 适用语境与履行义务](条文补录14120.lean#L878) · [第 6 条 · 列举事项的分项归属](条文补录14045.lean#L216) · [第 7 条 · 逐项权利行使核对](条文补录14078.lean#L12) · [8](宁夏回族自治区企业民主管理条例.lean#L11) · [第 9 条 · 列举事项的分项归属](条文补录14045.lean#L233) · [第 10 条 · 列举前两项归类核对](条文补录14053.lean#L28) · [第 11 条 · 指定主体实际经办的核对](条文补录14074.lean#L350) · [第 12 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 13 条 · 机构身份与应办事项记录](条文补录14082.lean#L190) · [14](宁夏回族自治区企业民主管理条例.lean#L31) · [第 15 条 · 适用语境与选择办理](条文补录14120.lean#L895) · [第 16 条 · 适用语境与履行义务](条文补录14120.lean#L912) · [第 17 条 · 同一义务下的连续要求记录](条文补录14003.lean#L232) · [第 18 条 · 同一义务下的连续要求记录](条文补录14003.lean#L249) · [第 19 条 · 限定方式与选择办理](条文补录14120.lean#L929) · [第 20 条 · 职责清单中适用项目的记录](条文补录14045.lean#L250) · [第 21 条 · 适用语境与履行义务](条文补录14120.lean#L946) · [第 22 条 · 正向行为及其限定核对](条文补录14109.lean#L44) · [第 23 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 25 条 · 同句分段核对义务与义务](条文补录14095.lean#L246) · [第 26 条 · 适用语境与履行义务](条文补录14120.lean#L963) · [第 27 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L120) · [第 28 条 · 可选行为记录](条文补录14093.lean#L69) · [第 29 条 · 指定主体实际经办的核对](条文补录14074.lean#L367) · [第 30 条 · 同一义务下的连续要求记录](条文补录14003.lean#L266) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 32 条 · 同一记录办理事项核对](条文补录14006.lean#L59) · [第 33 条 · 机构身份与应办事项记录](条文补录14082.lean#L208) · [第 34 条 · 适用语境与履行义务](条文补录14120.lean#L980) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 36 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 37 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L155) · [第 38 条 · 责令事项及前提核对](条文补录14031.lean#L191) · [第 39 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 40 条 · 处分对象及认定核对](条文补录14031.lean#L209) · [第 41 条 · 参照依据与可比性记录](条文补录14065.lean#L122) · [第 42 条 · 转引依据与办理记录](条文补录14065.lean#L138) · [第 43 条 · 何时开始施行](条文补录14201.lean#L250) |
| [宁夏回族自治区优化营商环境条例](原文/宁夏回族自治区优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f) | 70 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L173) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L71) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L48) · [第 4 条 · 适用语境与履行义务](条文补录14120.lean#L997) · [第 5 条 · 机构身份与应办事项记录](条文补录14082.lean#L226) · [第 6 条 · 机构身份与职责记录](条文补录14082.lean#L244) · [第 7 条 · 指定主体实际经办的核对](条文补录14074.lean#L384) · [第 8 条 · 适用语境与履行义务](条文补录14120.lean#L1014) · [第 9 条 · 机构身份与应办事项记录](条文补录14082.lean#L262) · [第 10 条 · 义务限定核对·依据或标准](条文补录14108.lean#L54) · [第 11 条 · 转引依据与办理记录](条文补录14065.lean#L154) · [第 12 条 · 机构身份与应办事项记录](条文补录14082.lean#L280) · [第 13 条 · 受保护事项及适用前提](条文补录23201.lean#L29) · [第 14 条 · 工作措施与目标分列核对](条文补录14100.lean#L126) · [第 15 条 · 机构身份与应办事项记录](条文补录14082.lean#L298) · [第 16 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 17 条 · 同句分段核对义务与禁止](条文补录14095.lean#L264) · [第 18 条 · 工作措施与目标分列核对](条文补录14100.lean#L145) · [第 19 条 · 机构身份与应办事项记录](条文补录14082.lean#L316) · [第 20 条 · 同句分段核对义务与禁止](条文补录14095.lean#L282) · [第 21 条 · 适用语境与履行义务](条文补录14870.lean#L266) · [第 22 条 · 机构身份与应办事项记录](条文补录14082.lean#L334) · [第 23 条 · 机构身份与应办事项记录](条文补录14082.lean#L352) · [第 24 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L300) · [第 25 条 · 两项措施逐项核对](条文补录14100.lean#L164) · [第 26 条 · 转引依据与办理记录](条文补录14065.lean#L170) · [第 27 条 · 机构身份与可选事项记录](条文补录14082.lean#L370) · [第 28 条 · 机构身份与应办事项记录](条文补录14082.lean#L388) · [第 29 条 · 机构身份与应办事项记录](条文补录14082.lean#L406) · [第 30 条 · 机构身份与应办事项记录](条文补录14082.lean#L424) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 32 条 · 同句分段核对可选行为与禁止](条文补录14095.lean#L318) · [第 33 条 · 同一义务下的连续要求记录](条文补录14003.lean#L283) · [第 34 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L336) · [第 35 条 · 机构身份与应办事项记录](条文补录14082.lean#L442) · [第 36 条 · 机构身份与应办事项记录](条文补录14082.lean#L460) · [37](宁夏回族自治区优化营商环境条例.lean#L11) · [第 38 条 · 机构身份与应办事项记录](条文补录14082.lean#L478) · [第 39 条 · 机构身份与应办事项记录](条文补录14082.lean#L496) · [第 40 条 · 机构身份与应办事项记录](条文补录14082.lean#L514) · [第 41 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L67) · [第 42 条 · 机构身份与应办事项记录](条文补录14847.lean#L100) · [第 43 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 44 条 · 并列行为核对](条文补录14837.lean#L12) · [第 45 条 · 机构身份与应办事项记录](条文补录14082.lean#L532) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 47 条 · 机构身份与应办事项记录](条文补录14082.lean#L550) · [第 48 条 · 机构身份与应办事项记录](条文补录14082.lean#L568) · [第 49 条 · 机构身份与应办事项记录](条文补录14082.lean#L586) · [第 50 条 · 机构身份与应办事项记录](条文补录14082.lean#L604) · [第 51 条 · 工作措施与目标分列核对](条文补录14100.lean#L183) · [第 52 条 · 工作措施与目标分列核对](条文补录14100.lean#L202) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 54 条 · 机构身份与应办事项记录](条文补录14082.lean#L622) · [第 55 条 · 机构身份与应办事项记录](条文补录14082.lean#L640) · [第 56 条 · 机构身份与应办事项记录](条文补录14082.lean#L658) · [第 57 条 · 主语或事项与履行记录](条文补录14043.lean#L246) · [第 58 条 · 适用语境与履行义务](条文补录14120.lean#L1031) · [第 59 条 · 制度建立和完善分项核对](条文补录14067.lean#L41) · [第 60 条 · 单项禁止记录核对](条文补录14015.lean#L12) · [61](宁夏回族自治区优化营商环境条例.lean#L28) · [第 62 条 · 正向行为及其限定核对](条文补录14109.lean#L60) · [第 63 条 · 适用语境与履行义务](条文补录14120.lean#L1048) · [第 64 条 · 工作措施与目标分列核对](条文补录14100.lean#L221) · [第 65 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 66 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 67 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 68 条 · 处理依据转引核对](条文补录14031.lean#L227) · [第 69 条 · 完整前件与适用依据分支](条文补录14029.lean#L249) · [第 70 条 · 何时开始施行](条文补录14201.lean#L264) |
| [宁夏回族自治区体育发展条例](原文/宁夏回族自治区体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L191) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L86) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 机构身份与应办事项记录](条文补录14082.lean#L676) · [第 5 条 · 适用语境与履行义务](条文补录14120.lean#L1065) · [第 6 条 · 机构身份与应办事项记录](条文补录14082.lean#L694) · [第 7 条 · 机构身份与应办事项记录](条文补录14082.lean#L712) · [第 8 条 · 同一义务下的连续要求记录](条文补录14003.lean#L300) · [第 9 条 · 转引依据与办理记录](条文补录14065.lean#L186) · [第 10 条 · 机构身份与应办事项记录](条文补录14082.lean#L730) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L317) · [第 12 条 · 分工和事项分别核对](条文补录14041.lean#L10) · [第 13 条 · 机构身份与应办事项记录](条文补录14082.lean#L748) · [第 14 条 · 机构身份与应办事项记录](条文补录14082.lean#L766) · [第 15 条 · 机构身份与应办事项记录](条文补录14082.lean#L784) · [第 16 条 · 机构身份与应办事项记录](条文补录14082.lean#L802) · [第 17 条 · 机构身份与应办事项记录](条文补录14082.lean#L820) · [第 18 条 · 机构身份与应办事项记录](条文补录14082.lean#L838) · [19](宁夏回族自治区体育发展条例.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14082.lean#L856) · [第 21 条 · 机构身份与应办事项记录](条文补录14082.lean#L874) · [22](宁夏回族自治区体育发展条例.lean#L32) · [第 23 条 · 指定主体实际经办的核对](条文补录14074.lean#L401) · [第 24 条 · 工作措施与目标分列核对](条文补录14100.lean#L240) · [第 25 条 · 加强工作力度核对](条文补录14098.lean#L13) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 31 条 · 支持职责核对](条文补录14098.lean#L26) · [第 32 条 · 两项措施逐项核对](条文补录14100.lean#L259) · [第 33 条 · 机构身份与应办事项记录](条文补录14082.lean#L892) · [第 34 条 · 机构身份与应办事项记录](条文补录14082.lean#L910) · [第 35 条 · 机构身份与应办事项记录](条文补录14082.lean#L928) · [第 36 条 · 机构身份与应办事项记录](条文补录14082.lean#L946) · [第 37 条 · 机构身份与应办事项记录](条文补录14082.lean#L964) · [第 38 条 · 两项措施逐项核对](条文补录14100.lean#L278) · [第 39 条 · 机构身份与应办事项记录](条文补录14082.lean#L982) · [第 40 条 · 工作措施与目标分列核对](条文补录14100.lean#L297) · [第 41 条 · 工作措施与目标分列核对](条文补录14100.lean#L316) · [第 42 条 · 两项措施逐项核对](条文补录14100.lean#L335) · [第 43 条 · 制度建设动作核对](条文补录14067.lean#L56) · [第 44 条 · 机构身份与应办事项记录](条文补录14082.lean#L1000) · [第 45 条 · 机构身份与应办事项记录](条文补录14082.lean#L1018) · [第 46 条 · 主语或事项与履行记录](条文补录14043.lean#L264) · [第 47 条 · 制度建设动作核对](条文补录14067.lean#L71) · [第 48 条 · 并列禁止记录核对](条文补录14015.lean#L32) · [第 49 条 · 机构身份与应办事项记录](条文补录14082.lean#L1036) · [第 50 条 · 机构身份与应办事项记录](条文补录14082.lean#L1054) · [第 51 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 52 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 53 条 · 机构身份与应办事项记录](条文补录14082.lean#L1072) · [第 54 条 · 授权范围和办理记录](条文补录14810.lean#L12) · [第 55 条 · 同一义务下的连续要求记录](条文补录14003.lean#L334) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 57 条 · 机构身份与应办事项记录](条文补录14082.lean#L1090) · [第 58 条 · 处分对象及认定核对](条文补录14031.lean#L245) · [第 59 条 · 处理依据转引核对](条文补录14031.lean#L263) · [第 60 条 · 何时开始施行](条文补录14201.lean#L278) |
| [宁夏回族自治区供热条例](原文/宁夏回族自治区供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c) | 63 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L209) · [第 2 条 · 完整前件与适用依据分支](条文补录14029.lean#L266) · [第 3 条 · 并列工作原则逐项记录](条文补录14104.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14082.lean#L1108) · [第 5 条 · 职责分配中的具体承办事项](条文补录21501.lean#L31) · [第 6 条 · 机构身份与应办事项记录](条文补录14082.lean#L1126) · [第 7 条 · 机构身份与应办事项记录](条文补录14082.lean#L1144) · [第 8 条 · 同句分段核对禁止与义务](条文补录14095.lean#L354) · [第 9 条 · 机构身份与可选事项记录](条文补录14082.lean#L1162) · [第 10 条 · 主语或事项与履行记录](条文补录14043.lean#L282) · [11](宁夏回族自治区供热条例.lean#L11) · [第 12 条 · 单项禁止记录核对](条文补录14015.lean#L52) · [第 13 条 · 适用语境与禁止行为](条文补录14120.lean#L1082) · [第 14 条 · 同句分段核对义务与义务](条文补录14095.lean#L372) · [第 15 条 · 机构身份与应办事项记录](条文补录14082.lean#L1180) · [第 16 条 · 机构身份与应办事项记录](条文补录14082.lean#L1198) · [第 17 条 · 机构身份与应办事项记录](条文补录14082.lean#L1216) · [第 18 条 · 逐项要求的履行记录](条文补录14045.lean#L267) · [第 19 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L138) · [第 20 条 · 同句分段核对义务与禁止](条文补录14095.lean#L390) · [第 21 条 · 同句分段核对义务与禁止](条文补录14095.lean#L408) · [第 22 条 · 同句分段核对义务与义务](条文补录14095.lean#L426) · [第 23 条 · 同句分段核对义务与义务](条文补录14095.lean#L444) · [第 24 条 · 完整前件与可选分支](条文补录14029.lean#L283) · [25](宁夏回族自治区供热条例.lean#L26) · [第 26 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L156) · [第 27 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L233) · [第 28 条 · 机构身份与应办事项记录](条文补录14082.lean#L1234) · [第 29 条 · 列举禁令的行为命中](条文补录14045.lean#L284) · [第 30 条 · 按项核对择一事由](条文补录14057.lean#L63) · [第 31 条 · 机构身份与可选事项记录](条文补录14082.lean#L1252) · [第 32 条 · 机构身份与应办事项记录](条文补录14082.lean#L1270) · [第 33 条 · 主语或事项与履行记录](条文补录14043.lean#L300) · [第 34 条 · 指定主体共同办理的核对](条文补录14074.lean#L418) · [第 35 条 · 触发事实下的义务记录](条文补录14048.lean#L13) · [第 36 条 · 机构身份与禁止事项记录](条文补录14082.lean#L1288) · [第 37 条 · 机构身份与应办事项记录](条文补录14082.lean#L1306) · [第 38 条 · 同句分段核对义务与义务](条文补录14095.lean#L462) · [第 39 条 · 机构身份与应办事项记录](条文补录14082.lean#L1324) · [第 40 条 · 明示办理依据核对](条文补录14128.lean#L10) · [第 41 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 42 条 · 事项发生阶段核对](条文补录14047.lean#L11) · [第 43 条 · 机构身份与应办事项记录](条文补录14082.lean#L1342) · [第 44 条 · 适用语境与履行义务](条文补录14120.lean#L1099) · [第 45 条 · 主语或事项与履行记录](条文补录14043.lean#L318) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 47 条 · 机构身份与应办事项记录](条文补录14082.lean#L1360) · [第 48 条 · 机构身份与应办事项记录](条文补录14082.lean#L1378) · [第 49 条 · 机构身份与应办事项记录](条文补录14082.lean#L1396) · [第 50 条 · 处理依据转引核对](条文补录14031.lean#L281) · [第 51 条 · 责令事项及前提核对](条文补录14031.lean#L299) · [第 52 条 · 责令事项及前提核对](条文补录14031.lean#L317) · [第 53 条 · 责令事项及前提核对](条文补录14031.lean#L335) · [第 54 条 · 责令限期改正事项核对](条文补录14035.lean#L11) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 56 条 · 责令事项及前提核对](条文补录14031.lean#L353) · [第 57 条 · 责令事项及前提核对](条文补录14031.lean#L371) · [第 58 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 59 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 60 条 · 明示承办与办理环节](条文补录14013.lean#L10) · [第 61 条 · 处分对象与直接责任核对](条文补录14038.lean#L11) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 63 条 · 何时开始施行](条文补录14201.lean#L292) |
| [宁夏回族自治区供用电条例](原文/宁夏回族自治区供用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L227) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L101) · [第 3 条 · 直接负责事项](条文补录14069.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14082.lean#L1414) · [第 5 条 · 机构身份与应办事项记录](条文补录14082.lean#L1432) · [第 6 条 · 并列主体的权利行使](条文补录14106.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14082.lean#L1450) · [第 8 条 · 机构身份与应办事项记录](条文补录14082.lean#L1468) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 10 条 · 可选行为记录](条文补录14093.lean#L88) · [第 11 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 12 条 · 完整前件与应办分支](条文补录14029.lean#L300) · [第 13 条 · 报请批准或通过与结果记录](条文补录14115.lean#L13) · [第 14 条 · 同一义务下的连续要求记录](条文补录14003.lean#L351) · [15](宁夏回族自治区供用电条例.lean#L11) · [第 16 条 · 同句分段核对义务与义务](条文补录14095.lean#L480) · [第 17 条 · 择一事由的触发](条文补录14045.lean#L301) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 19 条 · 适用语境与履行义务](条文补录14120.lean#L1116) · [第 20 条 · 机构身份与应办事项记录](条文补录14082.lean#L1486) · [第 21 条 · 机构身份与应办事项记录](条文补录14082.lean#L1504) · [第 22 条 · 分句条件义务](条文补录14018.lean#L14) · [第 23 条 · 完整前件与应办分支](条文补录14029.lean#L317) · [第 24 条 · 适用语境与履行义务](条文补录14120.lean#L1133) · [第 25 条 · 正向行为及其限定核对](条文补录14109.lean#L76) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L191) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 28 条 · 逐项禁止与行为发生核对](条文补录14078.lean#L29) · [第 29 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L47) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 31 条 · 机构身份与应办事项记录](条文补录14082.lean#L1522) · [第 32 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 33 条 · 列举禁令的行为命中](条文补录14045.lean#L318) · [第 34 条 · 机构身份与禁止事项记录](条文补录14082.lean#L1540) · [第 35 条 · 机构身份与应办事项记录](条文补录14082.lean#L1558) · [36](宁夏回族自治区供用电条例.lean#L33) · [第 37 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L498) · [第 38 条 · 机构身份与应办事项记录](条文补录14082.lean#L1576) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 40 条 · 适用语境与履行义务](条文补录14120.lean#L1150) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 42 条 · 责令事项及前提核对](条文补录14031.lean#L389) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 44 条 · 责令事项及前提核对](条文补录14031.lean#L407) · [第 45 条 · 责令事项及前提核对](条文补录14031.lean#L425) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 47 条 · 责令事项及前提核对](条文补录14031.lean#L443) · [第 48 条 · 责令事项及前提核对](条文补录14031.lean#L461) · [第 49 条 · 处分对象及认定核对](条文补录14031.lean#L479) · [第 50 条 · 刑事责任分支](条文补录14116.lean#L78) · [第 51 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L66) · [第 52 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 53 条 · 何时开始施行](条文补录14201.lean#L306) |
| [宁夏回族自治区促进科技成果转化条例](原文/宁夏回族自治区促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L245) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L116) · [第 3 条 · 同一义务下的连续要求记录](条文补录14003.lean#L368) · [第 4 条 · 机构身份与应办事项记录](条文补录14082.lean#L1594) · [第 5 条 · 授权范围和办理记录](条文补录14016.lean#L29) · [第 6 条 · 适用语境与履行义务](条文补录14120.lean#L1167) · [第 7 条 · 机构身份与应办事项记录](条文补录14082.lean#L1612) · [第 8 条 · 后续时点下的义务记录](条文补录14048.lean#L30) · [第 9 条 · 按项核对政策支持](条文补录14057.lean#L80) · [第 10 条 · 机构身份与应办事项记录](条文补录14082.lean#L1630) · [第 11 条 · 机构身份与应办事项记录](条文补录14082.lean#L1648) · [第 12 条 · 正向行为及其限定核对](条文补录14109.lean#L92) · [第 13 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L516) · [14](宁夏回族自治区促进科技成果转化条例.lean#L11) · [第 15 条 · 指定主体实际经办的核对](条文补录14074.lean#L435) · [第 16 条 · 政策表述与事项](条文补录14102.lean#L13) · [第 17 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 18 条 · 机构身份与应办事项记录](条文补录14082.lean#L1666) · [第 19 条 · 两项措施逐项核对](条文补录14100.lean#L354) · [第 20 条 · 机构身份与应办事项记录](条文补录14082.lean#L1684) · [第 21 条 · 制度建立和完善分项核对](条文补录14067.lean#L86) · [第 22 条 · 机构身份与应办事项记录](条文补录14082.lean#L1702) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 24 条 · 列明手段与对应事项核对](条文补录14063.lean#L11) · [第 25 条 · 机构身份与应办事项记录](条文补录14082.lean#L1720) · [第 26 条 · 工作措施与目标分列核对](条文补录14100.lean#L373) · [第 27 条 · 适用语境与履行义务](条文补录14120.lean#L1184) · [第 28 条 · 机构身份与应办事项记录](条文补录14082.lean#L1738) · [第 29 条 · 列明手段与对应事项核对](条文补录14063.lean#L26) · [第 30 条 · 指定主体实际经办的核对](条文补录14074.lean#L452) · [第 31 条 · 同一义务下的连续要求记录](条文补录14003.lean#L385) · [第 32 条 · 机构身份与可选事项记录](条文补录14082.lean#L1756) · [第 33 条 · 指定主体实际经办的核对](条文补录14074.lean#L469) · [第 34 条 · 指定主体实际经办的核对](条文补录14074.lean#L486) · [第 35 条 · 指定主体实际经办的核对](条文补录14074.lean#L503) · [第 36 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L73) · [第 37 条 · 明列经办方与办理记录](条文补录14001.lean#L57) · [第 38 条 · 转引依据与办理记录](条文补录14065.lean#L202) · [第 39 条 · 处理依据转引核对](条文补录14031.lean#L497) · [第 40 条 · 程度条件与前段情形分开核对](条文补录14028.lean#L174) · [第 41 条 · 后续条件和初始情形分开核对](条文补录14028.lean#L192) · [42](宁夏回族自治区促进科技成果转化条例.lean#L28) · [第 43 条 · 追责前提及认定核对](条文补录14031.lean#L515) · [第 44 条 · 分项释义同一对象核对](条文补录14129.lean#L26) · [第 45 条 · 何时开始施行](条文补录14201.lean#L320) |
| [宁夏回族自治区保护消费者合法权益条例](原文/宁夏回族自治区保护消费者合法权益条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L101) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L12) · [第 3 条 · 同句分段核对义务与义务](条文补录14849.lean#L66) · [第 4 条 · 并列主体的权利行使](条文补录14856.lean#L41) · [第 5 条 · 列举首项与共同条件之按项核对权利行使](条文补录18701.lean#L159) · [第 6 条 · 明文权利的行使记录](条文补录19201.lean#L45) · [第 7 条 · 转引依据与办理记录](条文补录14065.lean#L218) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 9 条 · 适用语境与履行义务](条文补录14870.lean#L283) · [第 10 条 · 明示主体的整句禁止行为](条文补录14901.lean#L249) · [第 11 条 · 遵照依据核对](条文补录14017.lean#L12) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 13 条 · 转引依据与办理记录](条文补录14840.lean#L74) · [第 14 条 · 同句分段核对义务与禁止](条文补录14849.lean#L84) · [15](宁夏回族自治区保护消费者合法权益条例.lean#L11) · [第 16 条 · 赔偿和致损归属核对](条文补录14821.lean#L137) · [第 17 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L209) · [第 18 条 · 完整前件与应办分支](条文补录14029.lean#L334) · [第 19 条 · 应为事项正反记录核对](条文补录14817.lean#L12) · [第 20 条 · 同句分段核对义务与禁止](条文补录14849.lean#L102) · [第 21 条 · 同句分段核对义务与禁止](条文补录14095.lean#L534) · [第 22 条 · 适用语境与履行义务](条文补录14870.lean#L300) · [第 23 条 · 列举首项与共同条件之按项核对明列职责](条文补录18701.lean#L180) · [24](宁夏回族自治区保护消费者合法权益条例.lean#L27) · [第 25 条 · 禁令和禁令分句分别核对](条文补录14873.lean#L44) · [第 26 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L201) · [第 27 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L552) · [第 28 条 · 主语或事项与履行记录](条文补录14043.lean#L336) · [第 29 条 · 机构身份与应办事项记录](条文补录14847.lean#L118) · [第 30 条 · 处理依据转引核对](条文补录14031.lean#L533) · [第 31 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 32 条 · 处理依据转引核对](条文补录14821.lean#L155) · [第 33 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 34 条 · 赔偿和致损归属核对](条文补录14821.lean#L173) · [第 35 条 · 司法机关追究分支](条文补录14116.lean#L91) · [第 36 条 · 处罚条件及认定核对](条文补录14821.lean#L191) · [第 37 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 38 条 · 处分对象及认定核对](条文补录14821.lean#L209) · [第 39 条 · 另有规定援引核对](条文补录14833.lean#L11) · [第 40 条 · 何时开始施行](条文补录14201.lean#L334) |
| [宁夏回族自治区全民阅读促进条例](原文/宁夏回族自治区全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L263) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L131) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 机构身份与应办事项记录](条文补录14082.lean#L1774) · [第 5 条 · 机构身份与应办事项记录](条文补录14082.lean#L1792) · [第 6 条 · 明示办理依据和办理记录](条文补录14016.lean#L46) · [第 7 条 · 同一义务下的连续要求记录](条文补录14003.lean#L402) · [第 8 条 · 机构身份与应办事项记录](条文补录14083.lean#L10) · [第 9 条 · 机构身份与应办事项记录](条文补录14083.lean#L28) · [第 10 条 · 工作措施与目标分列核对](条文补录14100.lean#L392) · [11](宁夏回族自治区全民阅读促进条例.lean#L11) · [第 12 条 · 指定主体实际经办的核对](条文补录14074.lean#L520) · [第 13 条 · 机构身份与应办事项记录](条文补录14083.lean#L46) · [第 14 条 · 同一义务下的连续要求记录](条文补录14003.lean#L419) · [第 15 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L240) · [第 16 条 · 机构身份与应办事项记录](条文补录14083.lean#L64) · [第 17 条 · 机构身份与应办事项记录](条文补录14083.lean#L82) · [第 18 条 · 两项措施逐项核对](条文补录14100.lean#L411) · [第 19 条 · 两项措施逐项核对](条文补录14100.lean#L430) · [第 20 条 · 指定日期所在周的归属](条文补录31101.lean#L8) · [第 21 条 · 同一义务下的连续要求记录](条文补录14003.lean#L436) · [第 22 条 · 适用语境与履行义务](条文补录14120.lean#L1201) · [第 23 条 · 遵照依据核对](条文补录14017.lean#L25) · [第 24 条 · 机构身份与应办事项记录](条文补录14083.lean#L100) · [第 25 条 · 机构身份与应办事项记录](条文补录14083.lean#L118) · [第 26 条 · 机构身份与应办事项记录](条文补录14083.lean#L136) · [第 27 条 · 适用语境与履行义务](条文补录14120.lean#L1218) · [第 28 条 · 机构身份与应办事项记录](条文补录14083.lean#L154) · [29](宁夏回族自治区全民阅读促进条例.lean#L27) · [第 30 条 · 处分对象与直接责任核对](条文补录14038.lean#L27) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L210) · [第 32 条 · 刑事责任分支](条文补录14116.lean#L104) · [第 33 条 · 何时开始施行](条文补录14201.lean#L348) |
| [宁夏回族自治区公共卫生服务促进条例](原文/宁夏回族自治区公共卫生服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345) | 39 | [第 1 条 · 立法目的中相邻的多项目标](条文补录32712.lean#L47) · [第 2 条 · 本法规的直接适用与参照](条文补录32716.lean#L36) · [第 3 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L285) · [第 4 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L9) · [第 5 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L108) · [第 6 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L128) · [第 7 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L148) · [第 8 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L168) · [第 9 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L188) · [第 10 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L208) · [第 11 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L228) · [第 12 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L248) · [第 13 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L268) · [第 14 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L288) · [第 15 条 · 明示义务主体与共同条件](条文补录32760.lean#L9) · [第 16 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L24) · [第 17 条 · 县级以上地方机关的种类和层级](条文补录32743.lean#L9) · [第 18 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L39) · [第 19 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L54) · [第 20 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L69) · [第 21 条 · 制度建立的事项与责任范围](条文补录32751.lean#L12) · [第 22 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L308) · [第 23 条 · 县级以上地方机关的种类和层级](条文补录32743.lean#L27) · [第 24 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L84) · [第 25 条 · 按并列称谓核对人员和机关范围](条文补录32744.lean#L8) · [第 26 条 · 按并列称谓核对人员和机关范围](条文补录32744.lean#L29) · [第 27 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L99) · [第 28 条 · 县级以上地方机关的种类和层级](条文补录32743.lean#L45) · [第 29 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L114) · [第 30 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L308) · [第 31 条 · 制度建立的事项与责任范围](条文补录32751.lean#L31) · [第 32 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L331) · [33](宁夏回族自治区公共卫生服务促进条例.lean#L11) · [第 34 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L328) · [第 35 条 · 明示责任条件和处理类别](条文补录32717.lean#L8) · [36](宁夏回族自治区公共卫生服务促进条例.lean#L36) · [第 37 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L129) · [第 38 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L144) · [第 39 条 · 何时开始施行](条文补录32711.lean#L14) |
| [宁夏回族自治区公共文化服务保障条例](原文/宁夏回族自治区公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L281) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L146) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L84) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L453) · [第 5 条 · 工作措施与目标分列核对](条文补录14100.lean#L449) · [第 6 条 · 机构身份与应办事项记录](条文补录14083.lean#L172) · [第 7 条 · 机构身份与职责记录](条文补录14083.lean#L190) · [第 8 条 · 机构身份与应办事项记录](条文补录14083.lean#L208) · [第 9 条 · 机构身份与应办事项记录](条文补录14083.lean#L226) · [第 10 条 · 机构身份与应办事项记录](条文补录14083.lean#L244) · [第 11 条 · 机构身份与应办事项记录](条文补录14083.lean#L262) · [第 12 条 · 机构身份与应办事项记录](条文补录14083.lean#L280) · [第 13 条 · 机构身份与应办事项记录](条文补录14083.lean#L298) · [第 14 条 · 机构身份与应办事项记录](条文补录14083.lean#L316) · [第 15 条 · 转引依据与办理记录](条文补录14065.lean#L234) · [16](宁夏回族自治区公共文化服务保障条例.lean#L11) · [第 17 条 · 转引依据与办理记录](条文补录14065.lean#L250) · [第 18 条 · 机构身份与应办事项记录](条文补录14083.lean#L334) · [第 19 条 · 机构身份与应办事项记录](条文补录14083.lean#L352) · [第 20 条 · 机构身份与应办事项记录](条文补录14083.lean#L370) · [第 21 条 · 机构身份与应办事项记录](条文补录14083.lean#L388) · [第 22 条 · 机构身份与应办事项记录](条文补录14083.lean#L406) · [第 23 条 · 同句分段核对权利与可选行为](条文补录14095.lean#L570) · [第 24 条 · 机构身份与应办事项记录](条文补录14083.lean#L424) · [25](宁夏回族自治区公共文化服务保障条例.lean#L27) · [第 26 条 · 两项措施逐项核对](条文补录14100.lean#L468) · [第 27 条 · 机构身份与应办事项记录](条文补录14083.lean#L442) · [第 28 条 · 机构身份与应办事项记录](条文补录14083.lean#L460) · [第 29 条 · 机构身份与应办事项记录](条文补录14083.lean#L478) · [第 30 条 · 机构身份与应办事项记录](条文补录14083.lean#L496) · [第 31 条 · 制度建设动作核对](条文补录14067.lean#L101) · [第 32 条 · 机构身份与应办事项记录](条文补录14083.lean#L514) · [第 33 条 · 机构身份与应办事项记录](条文补录14083.lean#L532) · [第 34 条 · 适用语境与履行义务](条文补录14120.lean#L1235) · [第 35 条 · 机构身份与可选事项记录](条文补录14083.lean#L550) · [第 36 条 · 机构身份与应办事项记录](条文补录14083.lean#L568) · [第 37 条 · 指定主体实际经办的核对](条文补录14074.lean#L537) · [第 38 条 · 转引依据与办理记录](条文补录14065.lean#L266) · [第 39 条 · 机构身份与可选事项记录](条文补录14083.lean#L586) · [第 40 条 · 工作措施与目标分列核对](条文补录14100.lean#L487) · [第 41 条 · 工作措施与目标分列核对](条文补录14100.lean#L506) · [第 42 条 · 机构身份与应办事项记录](条文补录14083.lean#L604) · [第 43 条 · 机构身份与应办事项记录](条文补录14083.lean#L622) · [第 44 条 · 同一义务下的连续要求记录](条文补录14003.lean#L470) · [第 45 条 · 机构身份与可选事项记录](条文补录14083.lean#L640) · [第 46 条 · 明示主体的整句履行义务](条文补录14901.lean#L266) · [第 47 条 · 机构身份与应办事项记录](条文补录14083.lean#L658) · [第 48 条 · 机构身份与可选事项记录](条文补录14083.lean#L676) · [第 49 条 · 机构身份与应办事项记录](条文补录14083.lean#L694) · [第 50 条 · 机构身份与应办事项记录](条文补录14083.lean#L712) · [第 51 条 · 程度条件与前段情形分开核对](条文补录14028.lean#L228) · [第 52 条 · 刑事责任分支](条文补录14116.lean#L117) · [第 53 条 · 处理依据转引核对](条文补录14031.lean#L551) · [第 54 条 · 何时开始施行](条文补录14201.lean#L362) |
| [宁夏回族自治区公安机关警务辅助人员条例](原文/宁夏回族自治区公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e) | 30 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L283) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L250) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 8 条 · 报请办理环节与受文机关](条文补录29201.lean#L44) · [第 9 条 · 前件和对应事项之事后办理](条文补录19501.lean#L134) · [第 10 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L267) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 12 条 · 前件和对应事项之事后办理](条文补录19501.lean#L152) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L1163) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L301) · [17](宁夏回族自治区公安机关警务辅助人员条例.lean#L11) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [19](宁夏回族自治区公安机关警务辅助人员条例.lean#L27) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 21 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L164) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L300) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L317) · [第 26 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 27 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L227) · [第 28 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L245) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L1217) · [第 30 条 · 何时开始施行](条文补录14403.lean#L28) |
| [宁夏回族自治区公民举报保护条例](原文/宁夏回族自治区公民举报保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录14872.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L30) · [第 3 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L73) · [第 4 条 · 适用语境与选择办理](条文补录14870.lean#L317) · [第 5 条 · 遵守执行核对](条文补录14820.lean#L12) · [第 6 条 · 适用语境与禁止行为](条文补录14870.lean#L334) · [7](宁夏回族自治区公民举报保护条例.lean#L11) · [第 8 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L30) · [9](宁夏回族自治区公民举报保护条例.lean#L37) · [第 10 条 · 适用语境与禁止行为](条文补录14870.lean#L351) · [第 11 条 · 适用语境与行使权利](条文补录14120.lean#L1252) · [第 12 条 · 处分对象及认定核对](条文补录14821.lean#L227) · [第 13 条 · 刑事责任分支](条文补录14866.lean#L52) · [第 14 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L44) · [第 15 条 · 指定主体实际经办的核对](条文补录14844.lean#L78) · [第 16 条 · 适用语境与禁止行为](条文补录14870.lean#L368) · [第 17 条 · 刑事责任分支](条文补录14866.lean#L65) · [第 18 条 · 何时开始施行](条文补录14201.lean#L376) |
| [宁夏回族自治区公证条例](原文/宁夏回族自治区公证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L299) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L161) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L102) · [第 4 条 · 并列工作原则逐项记录](条文补录14104.lean#L29) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 6 条 · 机构身份与应办事项记录](条文补录14083.lean#L730) · [第 7 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 8 条 · 指定主体实际经办的核对](条文补录14074.lean#L554) · [第 9 条 · 适用语境与履行义务](条文补录14120.lean#L1269) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 11 条 · 按项核对可选方式](条文补录14057.lean#L97) · [第 12 条 · 指定主体实际经办的核对](条文补录14074.lean#L571) · [第 13 条 · 工作措施与目标分列核对](条文补录14100.lean#L525) · [第 14 条 · 正向行为及其限定核对](条文补录14109.lean#L108) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L164) · [第 16 条 · 指定主体实际经办的核对](条文补录14074.lean#L588) · [第 17 条 · 机构身份与应办事项记录](条文补录14083.lean#L748) · [第 18 条 · 指定主体实际经办的核对](条文补录14074.lean#L605) · [第 19 条 · 适用语境与禁止行为](条文补录14120.lean#L1286) · [第 20 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L85) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L181) · [第 22 条 · 机构身份与可选事项记录](条文补录14083.lean#L766) · [第 23 条 · 机构身份与应办事项记录](条文补录14083.lean#L784) · [第 24 条 · 适用语境与禁止行为](条文补录14120.lean#L1303) · [第 25 条 · 适用语境与履行义务](条文补录14120.lean#L1320) · [26](宁夏回族自治区公证条例.lean#L11) · [第 27 条 · 触发事实下的义务记录](条文补录14048.lean#L47) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 29 条 · 机构身份与应办事项记录](条文补录14083.lean#L802) · [30](宁夏回族自治区公证条例.lean#L26) · [第 31 条 · 条件履责分支核对](条文补录14023.lean#L12) · [第 32 条 · 择一事由的触发](条文补录14045.lean#L335) · [第 33 条 · 适用语境与选择办理](条文补录14120.lean#L1337) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L334) · [第 35 条 · 制度建设动作核对](条文补录14067.lean#L116) · [第 36 条 · 完整前件与应办分支](条文补录14029.lean#L351) · [第 37 条 · 同一义务下的连续要求记录](条文补录14003.lean#L487) · [第 38 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 39 条 · 机构身份与可选事项记录](条文补录14083.lean#L820) · [第 40 条 · 处理依据转引核对](条文补录14031.lean#L569) · [第 41 条 · 赔偿和致损归属核对](条文补录14031.lean#L587) · [第 42 条 · 处分对象及认定核对](条文补录14031.lean#L605) · [第 43 条 · 何时开始施行](条文补录14201.lean#L393) |
| [宁夏回族自治区公路路政管理条例](原文/宁夏回族自治区公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L317) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L176) · [第 3 条 · 地方制度与区域适用事项](条文补录41401.lean#L92) · [第 4 条 · 适用语境与履行义务](条文补录14120.lean#L1354) · [第 5 条 · 适用语境与履行义务](条文补录14120.lean#L1371) · [第 6 条 · 适用语境与禁止行为](条文补录14120.lean#L1388) · [第 7 条 · 直接禁止行为](条文补录14118.lean#L13) · [第 8 条 · 机构身份与职责记录](条文补录14083.lean#L838) · [第 9 条 · 职责清单中适用项目的记录](条文补录14045.lean#L352) · [第 10 条 · 事项发生阶段核对](条文补录14047.lean#L26) · [第 11 条 · 转引依据与办理记录](条文补录14065.lean#L282) · [第 12 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L335) · [第 13 条 · 并列主体的禁止行为](条文补录14106.lean#L26) · [第 14 条 · 同句分段核对义务与义务](条文补录14095.lean#L588) · [第 15 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L65) · [第 16 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L9) · [第 17 条 · 触发事实下的义务记录](条文补录14048.lean#L64) · [第 18 条 · 主语或事项与履行记录](条文补录14043.lean#L354) · [第 19 条 · 直接禁止行为](条文补录14118.lean#L26) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L1253) · [第 21 条 · 适用语境与禁止行为](条文补录14120.lean#L1405) · [第 22 条 · 触发事实下的义务记录](条文补录14048.lean#L81) · [第 23 条 · 禁止行为明示修饰语核对](条文补录14109.lean#L124) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L246) · [第 25 条 · 适用语境与履行义务](条文补录14120.lean#L1422) · [第 26 条 · 直接禁止行为](条文补录14118.lean#L39) · [第 27 条 · 义务和义务分句分别核对](条文补录14130.lean#L44) · [28](宁夏回族自治区公路路政管理条例.lean#L11) · [第 29 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 30 条 · 事项发生阶段核对](条文补录14047.lean#L41) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 32 条 · 指定主体共同办理的核对](条文补录14074.lean#L622) · [33](宁夏回族自治区公路路政管理条例.lean#L46) · [第 34 条 · 按项核对办理规定](条文补录14057.lean#L114) · [第 35 条 · 转引依据与办理记录](条文补录14065.lean#L298) · [第 36 条 · 责令停止事项核对](条文补录14035.lean#L26) · [第 37 条 · 列举行为择一核对](条文补录14010.lean#L25) · [第 38 条 · 责令停止事项核对](条文补录14035.lean#L41) · [第 39 条 · 责令事项及前提核对](条文补录14031.lean#L623) · [第 40 条 · 责令事项及前提核对](条文补录14031.lean#L641) · [第 41 条 · 处罚条件及认定核对](条文补录14031.lean#L659) · [第 42 条 · 责令事项及前提核对](条文补录14031.lean#L677) · [第 43 条 · 指定事件之后的办理记录](条文补录14049.lean#L74) · [第 44 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 45 条 · 追责前提及认定核对](条文补录14031.lean#L695) · [第 46 条 · 条件许可行为](条文补录14099.lean#L25) · [第 47 条 · 处分对象及认定核对](条文补录14031.lean#L713) · [第 48 条 · 指定主体共同办理的核对](条文补录14074.lean#L639) · [第 49 条 · 范围含有明示项目](条文补录21201.lean#L56) · [第 50 条 · 何时开始施行](条文补录14201.lean#L407) |
| [宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例](原文/宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba) | 19 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L335) · [第 2 条 · 适用语境与履行义务](条文补录14120.lean#L1439) · [第 3 条 · 指定主体实际经办的核对](条文补录14074.lean#L656) · [4](宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例.lean#L11) · [第 5 条 · 工作措施与目标分列核对](条文补录14100.lean#L544) · [第 6 条 · 禁止分支的明文例外](条文补录14127.lean#L12) · [第 7 条 · 地方制度与区域适用事项](条文补录41401.lean#L109) · [第 8 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L1289) · [第 10 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L181) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L504) · [第 12 条 · 完整前件与应办分支](条文补录14029.lean#L368) · [第 13 条 · 直接禁止行为](条文补录14118.lean#L52) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L351) · [第 15 条 · 处理依据转引核对](条文补录14031.lean#L731) · [16](宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例.lean#L27) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 18 条 · 处分对象及认定核对](条文补录14031.lean#L749) · [第 19 条 · 何时开始施行](条文补录14201.lean#L421) |
| [宁夏回族自治区养老服务促进条例](原文/宁夏回族自治区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L353) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L191) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 机构身份与应办事项记录](条文补录14083.lean#L856) · [第 5 条 · 机构身份与职责记录](条文补录14083.lean#L874) · [第 6 条 · 同一义务下的连续要求记录](条文补录14003.lean#L521) · [第 7 条 · 适用语境与履行义务](条文补录14120.lean#L1456) · [第 8 条 · 表彰和奖励适用对象核对](条文补录14816.lean#L12) · [第 9 条 · 适用语境与履行义务](条文补录14120.lean#L1473) · [第 10 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L7) · [第 11 条 · 完整前件与应办分支](条文补录14029.lean#L385) · [第 12 条 · 机构身份与应办事项记录](条文补录14083.lean#L892) · [第 13 条 · 机构身份与应办事项记录](条文补录14083.lean#L910) · [第 14 条 · 转引依据与办理记录](条文补录14065.lean#L314) · [第 15 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L606) · [第 16 条 · 机构身份与应办事项记录](条文补录14083.lean#L928) · [第 17 条 · 机构身份与应办事项记录](条文补录14083.lean#L946) · [第 18 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 19 条 · 工作措施与目标分列核对](条文补录14100.lean#L563) · [第 20 条 · 两项措施逐项核对](条文补录14100.lean#L582) · [第 21 条 · 机构身份与应办事项记录](条文补录14083.lean#L964) · [第 22 条 · 工作措施与目标分列核对](条文补录14100.lean#L601) · [23](宁夏回族自治区养老服务促进条例.lean#L11) · [第 24 条 · 机构身份与应办事项记录](条文补录14083.lean#L982) · [第 25 条 · 两项措施逐项核对](条文补录14100.lean#L620) · [第 26 条 · 机构身份与应办事项记录](条文补录14083.lean#L1000) · [第 27 条 · 机构身份与应办事项记录](条文补录14083.lean#L1018) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L368) · [第 29 条 · 明示主体的整句选择办理](条文补录14901.lean#L385) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [31](宁夏回族自治区养老服务促进条例.lean#L32) · [第 32 条 · 义务履行逐份记录核对](条文补录14112.lean#L30) · [第 33 条 · 机构身份与应办事项记录](条文补录14083.lean#L1036) · [第 34 条 · 适用语境与履行义务](条文补录14120.lean#L1490) · [第 35 条 · 正向行为及其限定核对](条文补录14109.lean#L140) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L402) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 38 条 · 同一义务下的连续要求记录](条文补录14003.lean#L538) · [第 39 条 · 同句分段核对义务与可选行为](条文补录14095.lean#L624) · [第 40 条 · 工作措施与目标分列核对](条文补录14100.lean#L639) · [第 41 条 · 机构身份与应办事项记录](条文补录14083.lean#L1054) · [第 42 条 · 机构身份与应办事项记录](条文补录14083.lean#L1072) · [第 43 条 · 机构身份与应办事项记录](条文补录14083.lean#L1090) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 45 条 · 机构身份与应办事项记录](条文补录14847.lean#L136) · [第 46 条 · 处分对象及认定核对](条文补录14031.lean#L767) · [第 47 条 · 责令事项及前提核对](条文补录14031.lean#L785) · [第 48 条 · 责令事项及前提核对](条文补录14031.lean#L803) · [第 49 条 · 刑事责任分支](条文补录14116.lean#L130) · [第 50 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L198) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 52 条 · 何时开始施行](条文补录14201.lean#L435) |
| [宁夏回族自治区农业机械化促进条例](原文/宁夏回族自治区农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L119) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L48) · [第 3 条 · 完整前件与适用依据分支](条文补录14029.lean#L402) · [第 4 条 · 义务履行逐份记录核对](条文补录14863.lean#L12) · [第 5 条 · 分工和明示地域核对](条文补录14826.lean#L10) · [第 6 条 · 机构身份与应办事项记录](条文补录14847.lean#L154) · [第 7 条 · 报请批准或通过与结果记录](条文补录14115.lean#L30) · [第 8 条 · 义务履行逐份记录核对](条文补录14112.lean#L48) · [第 9 条 · 适用语境与履行义务](条文补录14120.lean#L1507) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L103) · [第 11 条 · 适用语境与履行义务](条文补录14870.lean#L385) · [第 12 条 · 适用语境与履行义务](条文补录14120.lean#L1524) · [第 13 条 · 同一义务下的连续要求记录](条文补录14804.lean#L45) · [第 14 条 · 条件与行为同案核对](条文补录14845.lean#L11) · [第 15 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 16 条 · 首项核对明列禁止](条文补录17501.lean#L96) · [第 17 条 · 正向行为及其限定核对](条文补录14859.lean#L28) · [第 18 条 · 适用语境与履行义务](条文补录14870.lean#L402) · [第 19 条 · 正向行为及其限定核对](条文补录14859.lean#L44) · [第 20 条 · 机构身份与应办事项记录](条文补录14847.lean#L172) · [第 21 条 · 机构身份与应办事项记录](条文补录14847.lean#L190) · [第 22 条 · 机构身份与应办事项记录](条文补录14847.lean#L208) · [第 23 条 · 机构身份与应办事项记录](条文补录14847.lean#L226) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L121) · [第 25 条 · 工作措施与目标分列核对](条文补录14853.lean#L12) · [26](宁夏回族自治区农业机械化促进条例.lean#L11) · [27](宁夏回族自治区农业机械化促进条例.lean#L28) · [第 28 条 · 机构身份与应办事项记录](条文补录14847.lean#L244) · [第 29 条 · 工作措施与目标分列核对](条文补录14853.lean#L31) · [第 30 条 · 并列主体的禁止行为](条文补录14856.lean#L56) · [第 31 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 32 条 · 转引依据与办理记录](条文补录14840.lean#L90) · [第 33 条 · 处理依据转引核对](条文补录14821.lean#L245) · [第 34 条 · 责令事项及前提核对](条文补录14031.lean#L821) · [第 35 条 · 责令事项及前提核对](条文补录14821.lean#L263) · [第 36 条 · 责令事项及前提核对](条文补录14821.lean#L281) · [第 37 条 · 处分对象及认定核对](条文补录14031.lean#L839) · [第 38 条 · 选项和选项分句分别核对](条文补录14873.lean#L60) · [第 39 条 · 同句分段核对可选行为与可选行为](条文补录14849.lean#L120) · [第 40 条 · 何时开始施行](条文补录14201.lean#L449) |
| [宁夏回族自治区农业机械安全监督管理条例](原文/宁夏回族自治区农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 适用语境与履行义务](条文补录14120.lean#L1541) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [4](宁夏回族自治区农业机械安全监督管理条例.lean#L11) · [第 5 条 · 机构身份与职责记录](条文补录14083.lean#L1108) · [第 6 条 · 两项政策用词核对](条文补录14103.lean#L10) · [第 7 条 · 适用语境与履行义务](条文补录14120.lean#L1558) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L232) · [第 9 条 · 完整前件与应办分支](条文补录14029.lean#L419) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 11 条 · 完整前件与应办分支](条文补录14029.lean#L436) · [第 12 条 · 同句分段核对义务与义务](条文补录14095.lean#L642) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L209) · [第 14 条 · 完整前件与应办分支](条文补录14029.lean#L453) · [第 15 条 · 完整前件与应办分支](条文补录14029.lean#L470) · [第 16 条 · 分句条件义务](条文补录14018.lean#L27) · [第 17 条 · 同句分段核对义务与义务](条文补录14095.lean#L660) · [第 18 条 · 完整前件与应办分支](条文补录14029.lean#L487) · [第 19 条 · 完整前件与禁止分支](条文补录14029.lean#L504) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L249) · [第 21 条 · 机构身份与应办事项记录](条文补录14083.lean#L1126) · [第 22 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 23 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 24 条 · 明示规范层次和符合性](条文补录34601.lean#L10) · [第 25 条 · 分类列举的正向归入](条文补录21201.lean#L78) · [26](宁夏回族自治区农业机械安全监督管理条例.lean#L27) · [第 27 条 · 适用语境与履行义务](条文补录14120.lean#L1575) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 29 条 · 适用语境与履行义务](条文补录14120.lean#L1592) · [第 30 条 · 责令事项及前提核对](条文补录14031.lean#L857) · [第 31 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 32 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 33 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 34 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L28) · [第 35 条 · 完整前件与应办分支](条文补录14029.lean#L521) · [第 36 条 · 处分对象及认定核对](条文补录14031.lean#L875) · [第 37 条 · 完整前件与可选分支](条文补录14029.lean#L538) · [第 38 条 · 何时开始施行](条文补录14201.lean#L463) |
| [宁夏回族自治区农村公路条例](原文/宁夏回族自治区农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L371) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L206) · [第 3 条 · 适用语境与履行义务](条文补录14120.lean#L1609) · [第 4 条 · 机构身份与应办事项记录](条文补录14083.lean#L1144) · [第 5 条 · 机构身份与应办事项记录](条文补录14083.lean#L1162) · [第 6 条 · 机构身份与职责记录](条文补录14847.lean#L262) · [第 7 条 · 并列主体的禁止行为](条文补录14106.lean#L41) · [第 8 条 · 适用语境与履行义务](条文补录14120.lean#L1626) · [第 9 条 · 指定事件之后的办理记录](条文补录14049.lean#L90) · [第 10 条 · 指定主体实际经办的核对](条文补录14074.lean#L673) · [11](宁夏回族自治区农村公路条例.lean#L11) · [第 12 条 · 完整前件与应办分支](条文补录14029.lean#L555) · [第 13 条 · 制度运行与推行核对](条文补录14067.lean#L131) · [14](宁夏回族自治区农村公路条例.lean#L27) · [第 15 条 · 机构身份与应办事项记录](条文补录14083.lean#L1180) · [第 16 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L678) · [第 17 条 · 完整前件与指定办理分支](条文补录14819.lean#L45) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 19 条 · 机构身份与职责记录](条文补录14083.lean#L1198) · [第 20 条 · 同句分段核对禁止与义务](条文补录14095.lean#L696) · [第 21 条 · 公路用地以外的建筑控制区](条文补录37001.lean#L6) · [第 22 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L369) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 24 条 · 并列主体的禁止行为](条文补录14106.lean#L56) · [第 25 条 · 适用语境与履行义务](条文补录14120.lean#L1643) · [第 26 条 · 适用语境与履行义务](条文补录14120.lean#L1660) · [第 27 条 · 工作措施与目标分列核对](条文补录14100.lean#L658) · [第 28 条 · 同一义务下的连续要求记录](条文补录14003.lean#L555) · [第 29 条 · 主语或事项与履行记录](条文补录14043.lean#L372) · [第 30 条 · 工作措施与目标分列核对](条文补录14100.lean#L677) · [第 31 条 · 机构身份与可选事项记录](条文补录14083.lean#L1216) · [第 32 条 · 列明手段与对应事项核对](条文补录14063.lean#L41) · [第 33 条 · 适用语境与禁止行为](条文补录14120.lean#L1677) · [第 34 条 · 机构身份与应办事项记录](条文补录14083.lean#L1234) · [第 35 条 · 处理依据转引核对](条文补录14031.lean#L893) · [第 36 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 37 条 · 追责前提及认定核对](条文补录14031.lean#L911) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 39 条 · 何时开始施行](条文补录14201.lean#L477) |
| [宁夏回族自治区农村集体经济承包合同管理条例](原文/宁夏回族自治区农村集体经济承包合同管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L389) · [第 2 条 · 同版术语及简称与属类核对](条文补录14131.lean#L12) · [第 3 条 · 地域边界与适用事项比对](条文补录14119.lean#L221) · [第 4 条 · 主语或事项与履行记录](条文补录14043.lean#L390) · [第 5 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L61) · [6](宁夏回族自治区农村集体经济承包合同管理条例.lean#L11) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 9 条 · 指定事件之前的办理记录](条文补录14049.lean#L106) · [第 10 条 · 指定事件之后的办理记录](条文补录14049.lean#L122) · [第 11 条 · 按项核对办理要求](条文补录14057.lean#L131) · [第 12 条 · 择一事由的触发](条文补录14045.lean#L369) · [13](宁夏回族自治区农村集体经济承包合同管理条例.lean#L28) · [第 14 条 · 后续时点下的禁令记录](条文补录14048.lean#L98) · [第 15 条 · 选择表述中的任一活动记录](条文补录35002.lean#L10) · [第 16 条 · 完整前件与应办分支](条文补录14029.lean#L572) · [第 17 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L386) · [第 18 条 · 指定主体实际经办的核对](条文补录14074.lean#L690) · [第 19 条 · 适用语境与履行义务](条文补录14120.lean#L1694) · [第 20 条 · 择一事由和适用性核对](条文补录14078.lean#L49) · [第 21 条 · 择一事由和适用性核对](条文补录14078.lean#L66) · [第 22 条 · 适用语境与选择办理](条文补录14121.lean#L11) · [第 23 条 · 完整前件与可选分支](条文补录14029.lean#L589) · [第 24 条 · 主语或事项与履行记录](条文补录14043.lean#L408) · [第 25 条 · 属地管辖及办理职责核对](条文补录14080.lean#L11) · [第 26 条 · 职责清单中适用项目的记录](条文补录14045.lean#L386) · [第 27 条 · 司法机关追究分支](条文补录14116.lean#L143) · [第 28 条 · 何时开始施行](条文补录14201.lean#L491) |
| [宁夏回族自治区刑事被害人困难救助条例](原文/宁夏回族自治区刑事被害人困难救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1) | 16 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 4 条 · 正向行为及其限定核对](条文补录14109.lean#L156) · [第 5 条 · 单独分句中的选择办理](条文补录16401.lean#L227) · [第 6 条 · 明示并列义务同案核对](条文补录14062.lean#L11) · [7](宁夏回族自治区刑事被害人困难救助条例.lean#L11) · [第 8 条 · 列举情形择一核对](条文补录14010.lean#L39) · [9](宁夏回族自治区刑事被害人困难救助条例.lean#L34) · [第 10 条 · 机构身份与应办事项记录](条文补录14083.lean#L1252) · [第 11 条 · 条件履责分支核对](条文补录14813.lean#L12) · [第 12 条 · 完整前件与应办分支](条文补录14029.lean#L606) · [第 13 条 · 逐年办理](条文补录14105.lean#L13) · [第 14 条 · 机构身份与应办事项记录](条文补录14083.lean#L1270) · [第 15 条 · 列举情形择一核对](条文补录14010.lean#L53) · [第 16 条 · 何时开始施行](条文补录14201.lean#L508) |
| [宁夏回族自治区创业与就业促进条例](原文/宁夏回族自治区创业与就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1) | 40 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L236) · [第 3 条 · 机构身份与应办事项记录](条文补录14083.lean#L1288) · [第 4 条 · 机构身份与应办事项记录](条文补录14083.lean#L1306) · [第 5 条 · 适用语境与履行义务](条文补录14121.lean#L28) · [第 6 条 · 同句分段核对义务与义务](条文补录14095.lean#L714) · [第 7 条 · 机构身份与应办事项记录](条文补录14083.lean#L1324) · [第 8 条 · 机构身份与应办事项记录](条文补录14083.lean#L1342) · [第 9 条 · 机构身份与应办事项记录](条文补录14083.lean#L1360) · [第 10 条 · 机构身份与应办事项记录](条文补录14083.lean#L1378) · [第 11 条 · 自主创业及自谋职业优惠](条文补录38301.lean#L7) · [第 12 条 · 机构身份与应办事项记录](条文补录14083.lean#L1396) · [第 13 条 · 机构身份与应办事项记录](条文补录14083.lean#L1414) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 15 条 · 机构身份与可选事项记录](条文补录14083.lean#L1432) · [第 16 条 · 机构身份与应办事项记录](条文补录14083.lean#L1450) · [17](宁夏回族自治区创业与就业促进条例.lean#L11) · [第 18 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L264) · [第 19 条 · 机构身份与应办事项记录](条文补录14083.lean#L1468) · [第 20 条 · 义务履行逐份记录核对](条文补录14112.lean#L66) · [第 21 条 · 指定主体实际经办的核对](条文补录14074.lean#L707) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L419) · [第 23 条 · 机构身份与应办事项记录](条文补录14083.lean#L1486) · [第 24 条 · 机构身份与应办事项记录](条文补录14083.lean#L1504) · [第 25 条 · 同一义务下的连续要求记录](条文补录14003.lean#L572) · [第 26 条 · 正向行为及其限定核对](条文补录14109.lean#L172) · [第 27 条 · 机构身份与应办事项记录](条文补录14083.lean#L1522) · [第 28 条 · 机构身份与应办事项记录](条文补录14083.lean#L1540) · [第 29 条 · 机构身份与应办事项记录](条文补录14083.lean#L1558) · [30](宁夏回族自治区创业与就业促进条例.lean#L43) · [第 31 条 · 另有规定援引核对](条文补录14052.lean#L11) · [第 32 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [第 33 条 · 机构身份与应办事项记录](条文补录14083.lean#L1576) · [第 34 条 · 机构身份与应办事项记录](条文补录14083.lean#L1594) · [第 35 条 · 机构身份与应办事项记录](条文补录14083.lean#L1612) · [第 36 条 · 机构身份与应办事项记录](条文补录14083.lean#L1630) · [第 37 条 · 刑事责任分支](条文补录14116.lean#L156) · [第 38 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 39 条 · 追责前提及认定核对](条文补录14821.lean#L299) · [第 40 条 · 何时开始施行](条文补录14201.lean#L522) |
| [宁夏回族自治区动物防疫条例](原文/宁夏回族自治区动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c) | 48 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 3 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L103) · [4](宁夏回族自治区动物防疫条例.lean#L11) · [第 5 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L134) · [第 6 条 · 地方制度与区域适用事项](条文补录41401.lean#L126) · [第 7 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L165) · [第 8 条 · 明示办理机关与程序步骤](条文补录29201.lean#L62) · [第 9 条 · 前件合读与禁止行为](条文补录15301.lean#L1361) · [第 10 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 11 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L41) · [第 12 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L78) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 15 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 16 条 · 本地机关的归属和特定职务](条文补录31401.lean#L89) · [第 17 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 18 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L227) · [第 19 条 · 同级机关与参照层级的匹配](条文补录30401.lean#L9) · [第 20 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L55) · [第 21 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 22 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L27) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 24 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L7) · [第 25 条 · 经指定机关办理的程序前提](条文补录29201.lean#L80) · [第 26 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L25) · [第 27 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 29 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 30 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L258) · [第 31 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 32 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L58) · [第 33 条 · 明确适用的标准或规范](条文补录25501.lean#L25) · [第 34 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L139) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 38 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 40 条 · 本地机关的归属和特定职务](条文补录31401.lean#L105) · [第 41 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L84) · [第 42 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 43 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L99) · [第 44 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L263) · [46](宁夏回族自治区动物防疫条例.lean#L26) · [第 47 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 48 条 · 何时开始施行](条文补录18101.lean#L31) |
| [宁夏回族自治区劳动合同条例](原文/宁夏回族自治区劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L137) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L66) · [第 4 条 · 并列工作原则逐项记录](条文补录14855.lean#L12) · [第 5 条 · 同一义务下的连续要求记录](条文补录14804.lean#L62) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录14825.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14847.lean#L280) · [第 8 条 · 主语或事项与履行记录](条文补录14828.lean#L30) · [第 9 条 · 机构身份与应办事项记录](条文补录14847.lean#L298) · [第 10 条 · 同句分段核对权利与义务](条文补录14849.lean#L138) · [第 11 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L78) · [12](宁夏回族自治区劳动合同条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14847.lean#L316) · [第 14 条 · 并列禁止记录核对](条文补录14015.lean#L72) · [第 15 条 · 计量要求的包含式上限](条文补录14842.lean#L11) · [第 16 条 · 完整前件与禁止分支](条文补录14819.lean#L62) · [17](宁夏回族自治区劳动合同条例.lean#L29) · [第 18 条 · 适用语境与禁止行为](条文补录14870.lean#L419) · [第 19 条 · 可选行为记录](条文补录14848.lean#L31) · [第 20 条 · 限定方式与履行义务](条文补录14870.lean#L436) · [第 21 条 · 完整前件与应办分支](条文补录14819.lean#L79) · [第 22 条 · 明列依据与办理记录核对](条文补录14803.lean#L11) · [第 23 条 · 与字限定与同案行为核对](条文补录14812.lean#L26) · [第 24 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L222) · [第 25 条 · 适用语境与选择办理](条文补录14870.lean#L453) · [第 26 条 · 完整前件与应办分支](条文补录14819.lean#L96) · [第 27 条 · 完整前件与可选分支](条文补录14819.lean#L113) · [第 28 条 · 适用语境与履行义务](条文补录14870.lean#L470) · [第 29 条 · 完整前件与应办分支](条文补录14819.lean#L130) · [第 30 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L243) · [第 31 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L264) · [第 32 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L285) · [第 33 条 · 完整前件与应办分支](条文补录14819.lean#L147) · [第 34 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L306) · [第 35 条 · 完整前件与应办分支](条文补录14819.lean#L164) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [第 37 条 · 前件合读与禁止行为](条文补录15301.lean#L1469) · [第 38 条 · 机构身份与应办事项记录](条文补录14847.lean#L334) · [第 39 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L215) · [第 40 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L232) · [第 41 条 · 机构身份与应办事项记录](条文补录14847.lean#L352) · [第 42 条 · 完整前件与指定办理分支](条文补录14029.lean#L623) · [第 43 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 44 条 · 机构身份与应办事项记录](条文补录14847.lean#L370) · [第 45 条 · 适用语境与选择办理](条文补录14870.lean#L487) · [第 46 条 · 责令事项及前提核对](条文补录14821.lean#L317) · [第 47 条 · 明列经办方与办理记录](条文补录14802.lean#L42) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L281) · [第 49 条 · 责令事项及前提核对](条文补录14821.lean#L335) · [第 50 条 · 正向行为及其限定核对](条文补录14859.lean#L60) · [第 51 条 · 责令事项及前提核对](条文补录14821.lean#L353) · [第 52 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L64) · [第 53 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L299) · [第 54 条 · 赔偿和致损归属核对](条文补录14821.lean#L371) · [第 55 条 · 处分对象及认定核对](条文补录14821.lean#L389) · [第 56 条 · 完整前件与可选分支](条文补录14819.lean#L181) · [第 57 条 · 何时开始施行](条文补录14201.lean#L536) |
| [宁夏回族自治区厂务公开条例](原文/宁夏回族自治区厂务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b) | 15 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L155) · [第 2 条 · 按明文援引核对办理](条文补录14864.lean#L12) · [第 3 条 · 指定主体实际经办的核对](条文补录14844.lean#L95) · [第 4 条 · 主语或事项与履行记录](条文补录14828.lean#L48) · [第 5 条 · 分工和事项分别核对](条文补录14826.lean#L25) · [第 6 条 · 正向行为及其限定核对](条文补录14859.lean#L76) · [第 7 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L79) · [第 8 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L327) · [9](宁夏回族自治区厂务公开条例.lean#L11) · [10](宁夏回族自治区厂务公开条例.lean#L35) · [第 11 条 · 应为事项正反记录核对](条文补录14817.lean#L32) · [第 12 条 · 组织及个人监督权核对](条文补录14867.lean#L11) · [第 13 条 · 县级以上机关的属地与职能](条文补录31401.lean#L121) · [第 14 条 · 参照依据与可比性记录](条文补录14840.lean#L106) · [第 15 条 · 何时开始施行](条文补录14201.lean#L550) |
| [宁夏回族自治区反不正当竞争条例](原文/宁夏回族自治区反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L407) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L44) · [第 3 条 · 适用语境与履行义务](条文补录14870.lean#L504) · [第 4 条 · 完整前件与适用依据分支](条文补录14819.lean#L198) · [第 5 条 · 机构身份与应办事项记录](条文补录14847.lean#L388) · [第 6 条 · 并列主体的权利行使](条文补录14856.lean#L71) · [第 7 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L348) · [8](宁夏回族自治区反不正当竞争条例.lean#L11) · [第 9 条 · 适用语境与禁止行为](条文补录14870.lean#L521) · [第 10 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L369) · [第 11 条 · 禁止行为明示修饰语核对](条文补录14859.lean#L92) · [第 12 条 · 商品标志虚假表示的首项](条文补录41502.lean#L7) · [第 13 条 · 适用语境与禁止行为](条文补录14870.lean#L538) · [第 14 条 · 公共政策、机构分工与行政管理事项](条文补录41701.lean#L7) · [第 15 条 · 适用语境与禁止行为](条文补录14870.lean#L555) · [第 16 条 · 串通报价的禁止情形](条文补录38302.lean#L7) · [第 17 条 · 串通投标的首项情形](条文补录41503.lean#L7) · [第 18 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L390) · [第 19 条 · 适用语境与禁止行为](条文补录14870.lean#L572) · [第 20 条 · 适用语境与禁止行为](条文补录14870.lean#L589) · [第 21 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L411) · [第 22 条 · 适用语境与禁止行为](条文补录14870.lean#L606) · [第 23 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L432) · [第 24 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L453) · [第 25 条 · 机构身份与禁止事项记录](条文补录14847.lean#L406) · [第 26 条 · 前件合读与禁止行为](条文补录15301.lean#L1487) · [第 27 条 · 指定主体实际经办的核对](条文补录14844.lean#L112) · [28](宁夏回族自治区反不正当竞争条例.lean#L40) · [第 29 条 · 列举首项与共同条件之按项核对明列职责](条文补录18701.lean#L474) · [第 30 条 · 后续时点下的义务记录](条文补录14831.lean#L13) · [第 31 条 · 赔偿和致损归属核对](条文补录14821.lean#L407) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L249) · [第 33 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L266) · [第 34 条 · 处理依据转引核对](条文补录14821.lean#L425) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 36 条 · 责令限期改正事项核对](条文补录14035.lean#L56) · [第 37 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L283) · [第 38 条 · 同版引条前件](条文补录14814.lean#L12) · [第 39 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L29) · [第 40 条 · 同版引条前件](条文补录14025.lean#L12) · [第 41 条 · 同版引条前件](条文补录14025.lean#L30) · [第 42 条 · 同版引条前件](条文补录14025.lean#L48) · [第 43 条 · 同版引条前件](条文补录14814.lean#L30) · [第 44 条 · 追责前提及认定核对](条文补录14821.lean#L443) · [第 45 条 · 同版引条前件](条文补录14814.lean#L48) · [第 46 条 · 责令事项及前提核对](条文补录14821.lean#L461) · [第 47 条 · 不正当竞争有关财物的可处罚款](条文补录41601.lean#L6) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L335) · [第 49 条 · 条件与规范方向核对](条文补录14830.lean#L11) · [第 50 条 · 处分对象及认定核对](条文补录14031.lean#L929) · [第 51 条 · 何时开始施行](条文补录14201.lean#L564) |
| [宁夏回族自治区发展中医条例](原文/宁夏回族自治区发展中医条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da) | 38 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 5 条 · 机构身份与应办事项记录](条文补录14847.lean#L424) · [6](宁夏回族自治区发展中医条例.lean#L11) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L436) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L1523) · [第 9 条 · 指定主体实际经办的核对](条文补录14844.lean#L129) · [第 10 条 · 机构身份与应办事项记录](条文补录14847.lean#L442) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 12 条 · 机构身份与应办事项记录](条文补录14847.lean#L460) · [13](宁夏回族自治区发展中医条例.lean#L37) · [第 14 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L495) · [第 15 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L516) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1559) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1577) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1595) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L453) · [第 25 条 · 适用语境与履行义务](条文补录14870.lean#L623) · [第 26 条 · 同一记录办理事项核对](条文补录14006.lean#L75) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L470) · [第 28 条 · 指定事件之后的办理记录](条文补录14832.lean#L58) · [第 29 条 · 指定主体实际经办的核对](条文补录14844.lean#L146) · [第 30 条 · 指定主体共同办理的核对](条文补录14844.lean#L163) · [第 31 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 32 条 · 机构身份与应办事项记录](条文补录14847.lean#L478) · [第 33 条 · 机构身份与应办事项记录](条文补录14847.lean#L496) · [第 34 条 · 责令事项及前提核对](条文补录14821.lean#L479) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L353) · [第 36 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L82) · [第 37 条 · 处分对象及认定核对](条文补录14821.lean#L497) · [第 38 条 · 何时开始施行](条文补录14201.lean#L578) |
| [宁夏回族自治区司法鉴定管理条例](原文/宁夏回族自治区司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L425) · [第 2 条 · 转引依据与办理记录](条文补录14065.lean#L330) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L120) · [第 4 条 · 适用语境与禁止行为](条文补录14121.lean#L45) · [第 5 条 · 适用语境与履行义务](条文补录14121.lean#L62) · [第 6 条 · 机构身份与职责记录](条文补录14083.lean#L1648) · [第 7 条 · 同一义务下的连续要求记录](条文补录14003.lean#L589) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 9 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L300) · [第 10 条 · 择一事由的触发](条文补录14045.lean#L403) · [第 11 条 · 完整前件与应办分支](条文补录14029.lean#L640) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L263) · [13](宁夏回族自治区司法鉴定管理条例.lean#L11) · [第 14 条 · 完整前件与应办分支](条文补录14029.lean#L657) · [第 15 条 · 择一事由的触发](条文补录14045.lean#L420) · [第 16 条 · 列举前两项分别核对](条文补录14053.lean#L45) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 18 条 · 列举前两项归类核对](条文补录14053.lean#L62) · [第 19 条 · 机构身份与可选事项记录](条文补录14083.lean#L1666) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 21 条 · 完整前件与应办分支](条文补录14029.lean#L674) · [第 22 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L282) · [第 23 条 · 逐项要求的履行记录](条文补录14045.lean#L437) · [第 24 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L437) · [第 25 条 · 同句分段核对义务与可选行为](条文补录14095.lean#L732) · [第 26 条 · 择一事由的触发](条文补录14045.lean#L454) · [第 27 条 · 择一事由的触发](条文补录14045.lean#L471) · [第 28 条 · 择一事由的触发](条文补录14045.lean#L488) · [第 29 条 · 择一事由的触发](条文补录14045.lean#L505) · [第 30 条 · 应为事项正反记录核对](条文补录14027.lean#L12) · [第 31 条 · 适用语境与禁止行为](条文补录14121.lean#L79) · [第 32 条 · 完整前件与应办分支](条文补录14029.lean#L691) · [第 33 条 · 适用语境与履行义务](条文补录14121.lean#L96) · [第 34 条 · 机构身份与应办事项记录](条文补录14083.lean#L1684) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [36](宁夏回族自治区司法鉴定管理条例.lean#L42) · [第 37 条 · 指定主体实际经办的核对](条文补录14074.lean#L724) · [第 38 条 · 机构身份与应办事项记录](条文补录14083.lean#L1702) · [第 39 条 · 同一义务下的连续要求记录](条文补录14003.lean#L606) · [第 40 条 · 转引依据与办理记录](条文补录14065.lean#L346) · [第 41 条 · 指定主体共同办理的核对](条文补录14074.lean#L741) · [第 42 条 · 处理依据转引核对](条文补录14031.lean#L947) · [第 43 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L471) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 45 条 · 赔偿和致损归属核对](条文补录14031.lean#L965) · [第 46 条 · 处分对象及认定核对](条文补录14031.lean#L983) · [第 47 条 · 前件合读与禁止行为](条文补录15301.lean#L1649) · [第 48 条 · 何时开始施行](条文补录14201.lean#L592) |
| [宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例](原文/宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L443) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 5 条 · 机构身份与应办事项记录](条文补录14083.lean#L1720) · [第 6 条 · 授权范围和办理记录](条文补录14016.lean#L63) · [第 7 条 · 机构身份与应办事项记录](条文补录14083.lean#L1738) · [第 8 条 · 同一义务下的连续要求记录](条文补录14003.lean#L623) · [第 9 条 · 机构身份与应办事项记录](条文补录14083.lean#L1756) · [第 10 条 · 列举事项的分项归属](条文补录14045.lean#L522) · [第 11 条 · 列举事项的分项归属](条文补录14045.lean#L539) · [第 12 条 · 指定主体实际经办的核对](条文补录14074.lean#L758) · [13](宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [14](宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例.lean#L46) · [第 15 条 · 机构身份与应办事项记录](条文补录14083.lean#L1774) · [第 16 条 · 机构身份与应办事项记录](条文补录14083.lean#L1792) · [第 17 条 · 机构身份与应办事项记录](条文补录14084.lean#L10) · [第 18 条 · 工作措施与目标分列核对](条文补录14100.lean#L696) · [第 19 条 · 指定主体实际经办的核对](条文补录14074.lean#L775) · [第 20 条 · 完整前件与应办分支](条文补录14029.lean#L708) · [第 21 条 · 指定主体实际经办的核对](条文补录14074.lean#L792) · [第 22 条 · 择一事由的触发](条文补录14045.lean#L556) · [第 23 条 · 适用语境与选择办理](条文补录14121.lean#L113) · [第 24 条 · 机构身份与应办事项记录](条文补录14084.lean#L28) · [第 25 条 · 完整前件与应办分支](条文补录14029.lean#L725) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 28 条 · 完整前件与指定办理分支](条文补录14029.lean#L742) · [第 29 条 · 同句分段核对可选行为与义务](条文补录14095.lean#L750) · [第 30 条 · 可选行为记录](条文补录14093.lean#L107) · [第 31 条 · 指定主体实际经办的核对](条文补录14074.lean#L809) · [第 32 条 · 指定主体实际经办的核对](条文补录14074.lean#L826) · [第 33 条 · 机构身份与应办事项记录](条文补录14084.lean#L46) · [第 34 条 · 指定事件之后的办理记录](条文补录14049.lean#L138) · [第 35 条 · 适用语境与选择办理](条文补录14121.lean#L130) · [第 36 条 · 指定主体实际经办的核对](条文补录14074.lean#L843) · [第 37 条 · 完整前件与应办分支](条文补录14029.lean#L759) · [第 38 条 · 按项核对可选方式](条文补录14057.lean#L148) · [第 39 条 · 完整前件与应办分支](条文补录14029.lean#L776) · [第 40 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L317) · [第 41 条 · 同句分段核对义务与可选行为](条文补录14095.lean#L768) · [第 42 条 · 指定事件之后的办理记录](条文补录14049.lean#L154) · [第 43 条 · 机构身份与应办事项记录](条文补录14084.lean#L64) · [第 44 条 · 指定事件之后的办理记录](条文补录14049.lean#L170) · [第 45 条 · 机构身份与应办事项记录](条文补录14084.lean#L82) · [第 46 条 · 机构身份与应办事项记录](条文补录14084.lean#L100) · [第 47 条 · 机构身份与应办事项记录](条文补录14084.lean#L118) · [第 48 条 · 机构身份与应办事项记录](条文补录14084.lean#L136) · [第 49 条 · 指定主体实际经办的核对](条文补录14074.lean#L860) · [第 50 条 · 机构身份与应办事项记录](条文补录14084.lean#L154) · [第 51 条 · 机构身份与应办事项记录](条文补录14084.lean#L172) · [第 52 条 · 列举情形择一核对](条文补录14010.lean#L67) · [第 53 条 · 机构身份与应办事项记录](条文补录14084.lean#L190) · [第 54 条 · 何时开始施行](条文补录14201.lean#L606) |
| [宁夏回族自治区固体废物污染环境防治条例](原文/宁夏回族自治区固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c) | 62 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L461) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [第 3 条 · 多项原则分项复核](条文补录14055.lean#L26) · [第 4 条 · 适用语境与履行义务](条文补录14121.lean#L147) · [第 5 条 · 机构身份与应办事项记录](条文补录14084.lean#L208) · [第 6 条 · 指定主体实际经办的核对](条文补录14074.lean#L877) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L487) · [第 8 条 · 机构身份与应办事项记录](条文补录14084.lean#L226) · [9](宁夏回族自治区固体废物污染环境防治条例.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14084.lean#L244) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 12 条 · 转引依据与办理记录](条文补录14065.lean#L362) · [第 13 条 · 完整前件与应办分支](条文补录14029.lean#L793) · [第 14 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L504) · [第 16 条 · 明列经办方与办理记录](条文补录14001.lean#L72) · [第 17 条 · 单项政策用词核对](条文补录14103.lean#L29) · [第 18 条 · 政策表述与事项](条文补录14102.lean#L27) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1667) · [第 20 条 · 机构身份与应办事项记录](条文补录14084.lean#L262) · [第 21 条 · 机构身份与应办事项记录](条文补录14084.lean#L280) · [第 22 条 · 机构身份与应办事项记录](条文补录14084.lean#L298) · [第 23 条 · 办理场合与履行记录](条文补录14043.lean#L426) · [第 24 条 · 同一义务下的连续要求记录](条文补录14003.lean#L640) · [第 25 条 · 指定事件之后的办理记录](条文补录14049.lean#L186) · [第 26 条 · 适用语境与履行义务](条文补录14121.lean#L164) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L521) · [第 28 条 · 机构身份与应办事项记录](条文补录14084.lean#L316) · [第 29 条 · 机构身份与应办事项记录](条文补录14084.lean#L334) · [第 30 条 · 机构身份与应办事项记录](条文补录14084.lean#L352) · [第 31 条 · 适用语境与履行义务](条文补录14121.lean#L181) · [第 32 条 · 适用语境与履行义务](条文补录14121.lean#L198) · [第 33 条 · 并列主体的行为义务](条文补录14106.lean#L71) · [第 34 条 · 机构身份与禁止事项记录](条文补录14084.lean#L370) · [第 35 条 · 逐项履行和适用性核对](条文补录14078.lean#L85) · [第 36 条 · 完整前件与应办分支](条文补录14029.lean#L810) · [第 37 条 · 机构身份与职责记录](条文补录14084.lean#L388) · [38](宁夏回族自治区固体废物污染环境防治条例.lean#L29) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L538) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L1685) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L1703) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L555) · [第 43 条 · 分句条件义务](条文补录14018.lean#L40) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L572) · [第 45 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L289) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L1721) · [第 47 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L114) · [第 48 条 · 机构身份与应办事项记录](条文补录14084.lean#L406) · [第 49 条 · 机构身份与应办事项记录](条文补录14084.lean#L424) · [第 50 条 · 机构身份与应办事项记录](条文补录14084.lean#L442) · [第 51 条 · 机构身份与应办事项记录](条文补录14084.lean#L460) · [第 52 条 · 转引依据与办理记录](条文补录14840.lean#L122) · [第 53 条 · 机构身份与应办事项记录](条文补录14084.lean#L478) · [第 54 条 · 两项措施逐项核对](条文补录14100.lean#L715) · [第 55 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L75) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 57 条 · 处分对象及认定核对](条文补录14031.lean#L1001) · [第 58 条 · 处理依据转引核对](条文补录14031.lean#L1019) · [第 59 条 · 责令改正事项核对](条文补录14035.lean#L71) · [第 60 条 · 明示承办与办理环节](条文补录14013.lean#L26) · [第 61 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 62 条 · 何时开始施行](条文补录14201.lean#L620) |
| [宁夏回族自治区国土空间规划条例](原文/宁夏回族自治区国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be) | 76 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L479) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L251) · [第 3 条 · 适用语境与履行义务](条文补录14121.lean#L215) · [第 4 条 · 并列主体的行为义务](条文补录14106.lean#L86) · [第 5 条 · 适用语境与选择办理](条文补录14121.lean#L232) · [第 6 条 · 机构身份与应办事项记录](条文补录14084.lean#L496) · [第 7 条 · 机构身份与职责记录](条文补录14084.lean#L514) · [第 8 条 · 机构身份与应办事项记录](条文补录14084.lean#L532) · [第 9 条 · 适用语境与履行义务](条文补录14121.lean#L249) · [第 10 条 · 机构身份与应办事项记录](条文补录14084.lean#L550) · [第 11 条 · 主语或事项与履行记录](条文补录14043.lean#L444) · [第 12 条 · 机构身份与应办事项记录](条文补录14084.lean#L568) · [第 13 条 · 同一义务下的连续要求记录](条文补录14003.lean#L657) · [第 14 条 · 适用语境与选择办理](条文补录14121.lean#L266) · [第 15 条 · 机构身份与应办事项记录](条文补录14084.lean#L586) · [16](宁夏回族自治区国土空间规划条例.lean#L11) · [第 17 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 18 条 · 组织实施主体](条文补录14037.lean#L12) · [第 19 条 · 择一事由的触发](条文补录14045.lean#L573) · [第 20 条 · 条内完整释义与用语一致性](条文补录19401.lean#L30) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 22 条 · 转引依据与办理记录](条文补录14065.lean#L378) · [第 23 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L138) · [第 24 条 · 报请批准或通过与结果记录](条文补录14115.lean#L47) · [第 25 条 · 指定主体实际经办的核对](条文补录14074.lean#L894) · [第 26 条 · 同一义务下的连续要求记录](条文补录14003.lean#L674) · [第 27 条 · 完整前件与适用依据分支](条文补录14029.lean#L827) · [第 28 条 · 机构身份与应办事项记录](条文补录14084.lean#L604) · [第 29 条 · 直接禁止行为](条文补录14118.lean#L65) · [第 30 条 · 适用语境与履行义务](条文补录14121.lean#L283) · [第 31 条 · 完整前件与应办分支](条文补录14029.lean#L844) · [第 32 条 · 机构身份与应办事项记录](条文补录14084.lean#L622) · [第 33 条 · 机构身份与应办事项记录](条文补录14084.lean#L640) · [第 34 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L786) · [第 35 条 · 适用语境与禁止行为](条文补录14121.lean#L300) · [第 36 条 · 机构身份与应办事项记录](条文补录14084.lean#L658) · [第 37 条 · 适用语境与履行义务](条文补录14121.lean#L317) · [第 38 条 · 指定主体实际经办的核对](条文补录14074.lean#L911) · [第 39 条 · 同一义务下的连续要求记录](条文补录14003.lean#L691) · [第 40 条 · 机构身份与可选事项记录](条文补录14084.lean#L676) · [第 41 条 · 同句分段核对义务与义务](条文补录14095.lean#L804) · [第 42 条 · 适用语境与履行义务](条文补录14121.lean#L334) · [第 43 条 · 适用语境与履行义务](条文补录14121.lean#L351) · [第 44 条 · 列举事项的分项归属](条文补录14045.lean#L590) · [第 45 条 · 完整前件与应办分支](条文补录14029.lean#L861) · [第 46 条 · 同句分段核对义务与义务](条文补录14095.lean#L822) · [第 47 条 · 明列经办方与办理记录](条文补录14001.lean#L87) · [第 48 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L300) · [第 49 条 · 完整前件与应办分支](条文补录14029.lean#L878) · [第 50 条 · 转引依据与办理记录](条文补录14065.lean#L394) · [第 51 条 · 义务限定核对·时间地点或场合](条文补录14108.lean#L75) · [第 52 条 · 指定事件之前的办理记录](条文补录14049.lean#L202) · [53](宁夏回族自治区国土空间规划条例.lean#L33) · [第 54 条 · 完整前件与应办分支](条文补录14029.lean#L895) · [第 55 条 · 机构身份与应办事项记录](条文补录14084.lean#L694) · [第 56 条 · 限定方式与履行义务](条文补录14121.lean#L368) · [第 57 条 · 机构身份与应办事项记录](条文补录14084.lean#L712) · [第 58 条 · 机构身份与应办事项记录](条文补录14084.lean#L730) · [第 59 条 · 机构身份与应办事项记录](条文补录14084.lean#L748) · [第 60 条 · 同句分段核对义务与禁止](条文补录14095.lean#L840) · [第 61 条 · 适用语境与履行义务](条文补录14121.lean#L385) · [第 62 条 · 机构身份与应办事项记录](条文补录14084.lean#L766) · [第 63 条 · 机构身份与应办事项记录](条文补录14084.lean#L784) · [第 64 条 · 同句分段核对权利与权利](条文补录14095.lean#L858) · [第 65 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L371) · [第 66 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L334) · [第 67 条 · 处分对象与直接责任核对](条文补录14038.lean#L43) · [第 68 条 · 责令事项及前提核对](条文补录14031.lean#L1037) · [第 69 条 · 责令事项及前提核对](条文补录14031.lean#L1055) · [第 70 条 · 责令停止事项核对](条文补录14035.lean#L86) · [第 71 条 · 后续条件和初始情形分开核对](条文补录14028.lean#L318) · [第 72 条 · 列举情形择一核对](条文补录14010.lean#L81) · [第 73 条 · 责令事项及前提核对](条文补录14031.lean#L1073) · [第 74 条 · 前件合读与选择办理](条文补录15301.lean#L1757) · [第 75 条 · 处理依据转引核对](条文补录14031.lean#L1091) · [第 76 条 · 何时开始施行](条文补录14201.lean#L634) |
| [宁夏回族自治区土地管理条例](原文/宁夏回族自治区土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd) | 68 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L497) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L266) · [第 3 条 · 适用语境与履行义务](条文补录14121.lean#L402) · [第 4 条 · 机构身份与应办事项记录](条文补录14084.lean#L802) · [第 5 条 · 机构身份与职责记录](条文补录14084.lean#L820) · [第 6 条 · 工作措施与目标分列核对](条文补录14100.lean#L734) · [第 7 条 · 机构身份与应办事项记录](条文补录14084.lean#L838) · [8](宁夏回族自治区土地管理条例.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14084.lean#L856) · [第 10 条 · 同句分段核对禁止与可选行为](条文补录14095.lean#L876) · [第 11 条 · 机构身份与应办事项记录](条文补录14084.lean#L874) · [第 12 条 · 机构身份与应办事项记录](条文补录14084.lean#L892) · [第 13 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L336) · [第 14 条 · 同句分段核对义务与义务](条文补录14095.lean#L894) · [第 15 条 · 机构身份与应办事项记录](条文补录14084.lean#L910) · [第 16 条 · 机构身份与应办事项记录](条文补录14084.lean#L928) · [第 17 条 · 义务和选项分句分别核对](条文补录14130.lean#L60) · [第 18 条 · 机构身份与应办事项记录](条文补录14084.lean#L946) · [第 19 条 · 机构身份与应办事项记录](条文补录14084.lean#L964) · [第 20 条 · 机构身份与应办事项记录](条文补录14084.lean#L982) · [第 21 条 · 禁令和禁令分句分别核对](条文补录14130.lean#L76) · [第 22 条 · 主语或事项与履行记录](条文补录14043.lean#L462) · [第 23 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L156) · [第 24 条 · 可选行为中的两个分支](条文补录14094.lean#L12) · [第 25 条 · 机构身份与应办事项记录](条文补录14084.lean#L1000) · [第 26 条 · 完整前件与指定办理分支](条文补录14029.lean#L912) · [第 27 条 · 机构身份与应办事项记录](条文补录14847.lean#L514) · [第 28 条 · 工作措施与目标分列核对](条文补录14100.lean#L753) · [第 29 条 · 机构身份与应办事项记录](条文补录14084.lean#L1018) · [第 30 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L354) · [第 31 条 · 转引依据与办理记录](条文补录14065.lean#L410) · [第 32 条 · 机构身份与应办事项记录](条文补录14084.lean#L1036) · [第 33 条 · 主语或事项与履行记录](条文补录14043.lean#L480) · [第 34 条 · 完整前件与应办分支](条文补录14029.lean#L929) · [第 35 条 · 指定主体实际经办的核对](条文补录14074.lean#L928) · [第 36 条 · 分工和事项分别核对](条文补录14826.lean#L40) · [37](宁夏回族自治区土地管理条例.lean#L26) · [第 38 条 · 指定事件之后的办理记录](条文补录14049.lean#L218) · [第 39 条 · 组织职责核对](条文补录14851.lean#L13) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L589) · [第 41 条 · 机构身份与应办事项记录](条文补录14084.lean#L1054) · [第 42 条 · 机构身份与应办事项记录](条文补录14084.lean#L1072) · [第 43 条 · 指定事件之后的办理记录](条文补录14049.lean#L234) · [第 44 条 · 指定主体实际经办的核对](条文补录14074.lean#L945) · [第 45 条 · 适用语境与履行义务](条文补录14121.lean#L419) · [第 46 条 · 应为事项正反记录核对](条文补录14817.lean#L52) · [第 47 条 · 义务中的两项关联记录](条文补录14061.lean#L12) · [第 48 条 · 完整前件与应办分支](条文补录14029.lean#L946) · [第 49 条 · 指定主体实际经办的核对](条文补录14074.lean#L962) · [第 50 条 · 机构身份与可选事项记录](条文补录14084.lean#L1090) · [第 51 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L372) · [第 52 条 · 转引依据与办理记录](条文补录14065.lean#L426) · [第 53 条 · 转引依据与办理记录](条文补录14065.lean#L442) · [第 54 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L390) · [第 55 条 · 机构身份与应办事项记录](条文补录14084.lean#L1108) · [第 56 条 · 可选办理方式](条文补录14039.lean#L12) · [第 57 条 · 义务和禁令分句分别核对](条文补录14130.lean#L92) · [第 58 条 · 适用语境与履行义务](条文补录14870.lean#L640) · [第 59 条 · 机构身份与应办事项记录](条文补录14084.lean#L1126) · [第 60 条 · 工作措施与目标分列核对](条文补录14100.lean#L772) · [第 61 条 · 适用语境与履行义务](条文补录14121.lean#L436) · [第 62 条 · 机构身份与应办事项记录](条文补录14084.lean#L1144) · [第 63 条 · 处分对象与直接责任核对](条文补录14038.lean#L59) · [第 64 条 · 刑事责任分支](条文补录14116.lean#L169) · [第 65 条 · 赔偿和致损归属核对](条文补录14031.lean#L1109) · [第 66 条 · 处理依据转引核对](条文补录14031.lean#L1127) · [第 67 条 · 参照依据与可比性记录](条文补录14065.lean#L458) · [第 68 条 · 何时开始施行](条文补录14201.lean#L648) |
| [宁夏回族自治区土壤污染防治条例](原文/宁夏回族自治区土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L515) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L281) · [第 3 条 · 同一义务下的连续要求记录](条文补录14003.lean#L708) · [第 4 条 · 机构身份与应办事项记录](条文补录14084.lean#L1162) · [第 5 条 · 指定主体实际经办的核对](条文补录14074.lean#L979) · [第 6 条 · 限定方式与履行义务](条文补录14121.lean#L453) · [第 7 条 · 指定主体实际经办的核对](条文补录14074.lean#L996) · [第 8 条 · 指定主体实际经办的核对](条文补录14074.lean#L1013) · [第 9 条 · 适用语境与选择办理](条文补录14121.lean#L470) · [第 10 条 · 机构身份与应办事项记录](条文补录14084.lean#L1180) · [第 11 条 · 同句分段核对义务与义务](条文补录14095.lean#L912) · [12](宁夏回族自治区土壤污染防治条例.lean#L11) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 14 条 · 制度运行与推行核对](条文补录14067.lean#L146) · [15](宁夏回族自治区土壤污染防治条例.lean#L31) · [第 16 条 · 及时办理](条文补录14105.lean#L26) · [第 17 条 · 适用语境与履行义务](条文补录14121.lean#L487) · [第 18 条 · 完整前件与应办分支](条文补录14029.lean#L963) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 20 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L157) · [第 21 条 · 适用语境与履行义务](条文补录14121.lean#L504) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 23 条 · 正向行为及其限定核对](条文补录14109.lean#L188) · [第 24 条 · 适用语境与履行义务](条文补录14121.lean#L521) · [第 25 条 · 机构身份与应办事项记录](条文补录14084.lean#L1198) · [第 26 条 · 机构身份与应办事项记录](条文补录14084.lean#L1216) · [第 27 条 · 会同机构与办理环节](条文补录14058.lean#L11) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1793) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L11) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L29) · [第 31 条 · 适用语境与履行义务](条文补录14121.lean#L538) · [第 32 条 · 机构身份与应办事项记录](条文补录14084.lean#L1234) · [第 33 条 · 机构身份与应办事项记录](条文补录14084.lean#L1252) · [第 34 条 · 转引依据与办理记录](条文补录14065.lean#L474) · [第 35 条 · 适用语境与履行义务](条文补录14121.lean#L555) · [第 36 条 · 机构身份与应办事项记录](条文补录14084.lean#L1270) · [第 37 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L505) · [第 38 条 · 转引依据与办理记录](条文补录14065.lean#L490) · [第 39 条 · 适用语境与履行义务](条文补录14121.lean#L572) · [第 40 条 · 活动期间的办理记录](条文补录14049.lean#L250) · [第 41 条 · 完整前件与应办分支](条文补录14029.lean#L980) · [第 42 条 · 会同办理](条文补录14105.lean#L39) · [第 43 条 · 转引依据与办理记录](条文补录14065.lean#L506) · [第 44 条 · 机构身份与应办事项记录](条文补录14084.lean#L1288) · [第 45 条 · 机构身份与应办事项记录](条文补录14084.lean#L1306) · [第 46 条 · 处分对象及认定核对](条文补录14031.lean#L1145) · [第 47 条 · 条件许可行为](条文补录14099.lean#L38) · [第 48 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 49 条 · 责令事项及前提核对](条文补录14031.lean#L1163) · [第 50 条 · 法律行政法规转致](条文补录14116.lean#L182) · [第 51 条 · 何时开始施行](条文补录14201.lean#L662) |
| [宁夏回族自治区地名条例](原文/宁夏回族自治区地名条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537) | 38 | [第 1 条 · 立法目的中相邻的多项目标](条文补录32712.lean#L65) · [第 2 条 · 本法规的直接适用与参照](条文补录32716.lean#L50) · [第 3 条 · 原列首项的适用要件与按项核对列明范围](条文补录32714.lean#L33) · [第 4 条 · 按属地及机关层级核对办理主体](条文补录32745.lean#L10) · [第 5 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L348) · [第 6 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L354) · [第 7 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L368) · [8](宁夏回族自治区地名条例.lean#L11) · [第 9 条 · 原列首项的适用要件与按项核对办理要求](条文补录32715.lean#L12) · [第 10 条 · 禁止性分句的行为核对](条文补录32746.lean#L9) · [第 11 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L377) · [第 12 条 · 本地法规内部条款定位及引用条件](条文补录32718.lean#L8) · [13](宁夏回族自治区地名条例.lean#L34) · [第 14 条 · 明示禁止分句的触发与排除](条文补录32737.lean#L32) · [第 15 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L388) · [第 16 条 · 事项与原文指定办理方](条文补录32708.lean#L11) · [第 17 条 · 明示禁止分句的触发与排除](条文补录32737.lean#L55) · [第 18 条 · 禁止性分句的行为核对](条文补录32746.lean#L32) · [第 19 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L400) · [第 20 条 · 原列首项的适用要件与按项核对列明范围](条文补录32714.lean#L54) · [第 21 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L423) · [第 22 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L408) · [第 23 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L428) · [第 24 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L448) · [第 25 条 · 本地法规内部条款定位及引用条件](条文补录32718.lean#L23) · [第 26 条 · 同一事项的主体范围与履行义务](条文补录32759.lean#L79) · [第 27 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L446) · [第 28 条 · 地方分句所列主体与事项类别](条文补录32747.lean#L8) · [第 29 条 · 明示办理主体与职责范围](条文补录32758.lean#L30) · [第 30 条 · 明示鼓励分句的参与记录](条文补录32748.lean#L9) · [第 31 条 · 明示程序对象和机关层级范围](条文补录32741.lean#L127) · [第 32 条 · 本法规的直接适用与参照](条文补录32716.lean#L64) · [第 33 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L468) · [第 34 条 · 责任承担和处理环节的核对](条文补录32719.lean#L8) · [第 35 条 · 责任承担和处理环节的核对](条文补录32719.lean#L24) · [第 36 条 · 本法规的违反与遵守](条文补录32720.lean#L8) · [第 37 条 · 按共同前提逐项核对前两项归属](条文补录32713.lean#L11) · [第 38 条 · 何时开始施行](条文补录32711.lean#L28) |
| [宁夏回族自治区地方储备粮管理条例](原文/宁夏回族自治区地方储备粮管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L533) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L296) · [第 3 条 · 并列措施记录核对](条文补录14104.lean#L46) · [第 4 条 · 适用语境与履行义务](条文补录14121.lean#L589) · [第 5 条 · 机构身份与应办事项记录](条文补录14084.lean#L1324) · [第 6 条 · 机构身份与职责记录](条文补录14084.lean#L1342) · [第 7 条 · 明示办理依据和办理记录](条文补录14016.lean#L80) · [第 8 条 · 适用语境与履行义务](条文补录14121.lean#L606) · [第 9 条 · 工作措施与目标分列核对](条文补录14100.lean#L791) · [第 10 条 · 必经手续要求](条文补录14026.lean#L27) · [11](宁夏回族自治区地方储备粮管理条例.lean#L11) · [第 12 条 · 可选行为记录](条文补录14093.lean#L126) · [第 13 条 · 明列事项的承办核对](条文补录14056.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录14121.lean#L623) · [第 15 条 · 同句分段核对义务与义务](条文补录14095.lean#L930) · [第 16 条 · 限定方式与禁止行为](条文补录14121.lean#L640) · [第 17 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L45) · [第 18 条 · 列举前两项分别核对](条文补录14053.lean#L79) · [第 19 条 · 列举前两项分别核对](条文补录14053.lean#L96) · [第 20 条 · 同一义务下的连续要求记录](条文补录14003.lean#L725) · [第 21 条 · 适用语境与履行义务](条文补录14121.lean#L657) · [第 22 条 · 逐项禁止与行为发生核对](条文补录14078.lean#L103) · [第 23 条 · 限定方式与履行义务](条文补录14121.lean#L674) · [第 24 条 · 指定主体实际经办的核对](条文补录14074.lean#L1030) · [第 25 条 · 同句分段核对义务与义务](条文补录14095.lean#L948) · [第 26 条 · 适用语境与履行义务](条文补录14121.lean#L691) · [第 27 条 · 义务和选项分句分别核对](条文补录14130.lean#L108) · [28](宁夏回族自治区地方储备粮管理条例.lean#L27) · [第 29 条 · 同句分段核对义务与义务](条文补录14095.lean#L966) · [第 30 条 · 指定主体实际经办的核对](条文补录14074.lean#L1047) · [第 31 条 · 机构身份与应办事项记录](条文补录14084.lean#L1360) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L606) · [第 33 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L522) · [第 34 条 · 适用语境与履行义务](条文补录14121.lean#L708) · [第 35 条 · 并列主体的禁止行为](条文补录14106.lean#L101) · [第 36 条 · 办理管理主体](条文补录14037.lean#L25) · [第 37 条 · 机构身份与应办事项记录](条文补录14084.lean#L1378) · [第 38 条 · 会同机构与办理环节](条文补录14058.lean#L26) · [第 39 条 · 机构身份与应办事项记录](条文补录14084.lean#L1396) · [第 40 条 · 同句分段核对义务与义务](条文补录14095.lean#L984) · [第 41 条 · 机构身份与应办事项记录](条文补录14084.lean#L1414) · [第 42 条 · 层级履行核对](条文补录14054.lean#L13) · [第 43 条 · 完整前件与适用依据分支](条文补录14029.lean#L997) · [第 44 条 · 处分对象及认定核对](条文补录14031.lean#L1181) · [第 45 条 · 责令事项核对](条文补录14113.lean#L12) · [第 46 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L174) · [第 47 条 · 列明范围的单向归入](条文补录19401.lean#L48) · [第 48 条 · 何时开始施行](条文补录14201.lean#L676) |
| [宁夏回族自治区城市房地产开发经营管理条例](原文/宁夏回族自治区城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L551) · [第 2 条 · 适用语境与履行义务](条文补录14121.lean#L725) · [第 3 条 · 同一义务下的连续要求记录](条文补录14003.lean#L742) · [第 4 条 · 机构身份与职责记录](条文补录14084.lean#L1432) · [第 5 条 · 术语与末尾属类同一对象核对](条文补录14129.lean#L41) · [6](宁夏回族自治区城市房地产开发经营管理条例.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录14121.lean#L742) · [第 8 条 · 完整前件与禁止分支](条文补录14029.lean#L1014) · [第 9 条 · 逐项要求的履行记录](条文补录14045.lean#L607) · [10](宁夏回族自治区城市房地产开发经营管理条例.lean#L35) · [第 11 条 · 按项核对办理规定](条文补录14057.lean#L165) · [第 12 条 · 完整前件与应办分支](条文补录14029.lean#L1031) · [第 13 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1002) · [第 14 条 · 同版术语与属类核对](条文补录14131.lean#L29) · [第 15 条 · 适用语境与履行义务](条文补录14121.lean#L759) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L47) · [第 17 条 · 主语或事项与履行记录](条文补录14043.lean#L498) · [第 18 条 · 机构身份与应办事项记录](条文补录14084.lean#L1450) · [第 19 条 · 机构身份与应办事项记录](条文补录14084.lean#L1468) · [第 20 条 · 义务限定核对·依据或标准](条文补录14108.lean#L96) · [第 21 条 · 机构身份与应办事项记录](条文补录14084.lean#L1486) · [第 22 条 · 机构身份与应办事项记录](条文补录14084.lean#L1504) · [第 23 条 · 机构身份与应办事项记录](条文补录14084.lean#L1522) · [第 24 条 · 经准许或通过后的事项时序](条文补录14111.lean#L30) · [第 25 条 · 机构身份与应办事项记录](条文补录14084.lean#L1540) · [第 26 条 · 同版术语与属类核对](条文补录14131.lean#L46) · [第 27 条 · 逐项要求的履行记录](条文补录14045.lean#L624) · [第 28 条 · 转引依据与办理记录](条文补录14065.lean#L522) · [第 29 条 · 应为事项正反记录核对](条文补录14027.lean#L32) · [第 30 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L1020) · [第 31 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1038) · [第 32 条 · 逐项要求的履行记录](条文补录14045.lean#L641) · [第 33 条 · 逐项要求的履行记录](条文补录14045.lean#L658) · [第 34 条 · 适用语境与履行义务](条文补录14121.lean#L776) · [第 35 条 · 同句分段核对禁止与义务](条文补录14095.lean#L1056) · [第 36 条 · 指定主体实际经办的核对](条文补录14074.lean#L1064) · [第 37 条 · 机构身份与应办事项记录](条文补录14084.lean#L1558) · [第 38 条 · 指定事件之前的办理记录](条文补录14049.lean#L266) · [第 39 条 · 赔偿和致损归属核对](条文补录14031.lean#L1199) · [第 40 条 · 指定主体实际经办的核对](条文补录14074.lean#L1081) · [第 41 条 · 责令事项及前提核对](条文补录14031.lean#L1217) · [第 42 条 · 责令事项及前提核对](条文补录14031.lean#L1235) · [第 43 条 · 责令事项及前提核对](条文补录14031.lean#L1253) · [第 44 条 · 列举行为择一核对](条文补录14010.lean#L95) · [第 45 条 · 责令事项及前提核对](条文补录14031.lean#L1271) · [第 46 条 · 责令事项及前提核对](条文补录14031.lean#L1289) · [第 47 条 · 处罚条件及认定核对](条文补录14031.lean#L1307) · [第 48 条 · 追责前提及认定核对](条文补录14031.lean#L1325) · [第 49 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 50 条 · 何时开始施行](条文补录14201.lean#L690) |
| [宁夏回族自治区城市绿化管理条例](原文/宁夏回族自治区城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L569) · [第 2 条 · 直接适用与事项核对](条文补录14012.lean#L25) · [第 3 条 · 机构身份与应办事项记录](条文补录14084.lean#L1576) · [第 4 条 · 转引依据与办理记录](条文补录14065.lean#L538) · [第 5 条 · 并列主体的权利行使](条文补录14106.lean#L116) · [6](宁夏回族自治区城市绿化管理条例.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L65) · [第 8 条 · 转引依据与办理记录](条文补录14065.lean#L554) · [第 9 条 · 正向行为及其限定核对](条文补录14109.lean#L204) · [第 10 条 · 转引依据与办理记录](条文补录14065.lean#L570) · [第 11 条 · 完整前件与应办分支](条文补录14029.lean#L1048) · [12](宁夏回族自治区城市绿化管理条例.lean#L27) · [第 13 条 · 适用语境与履行义务](条文补录14121.lean#L793) · [第 14 条 · 同句分段核对义务与义务](条文补录14095.lean#L1074) · [第 15 条 · 主语或事项与履行记录](条文补录14043.lean#L516) · [第 16 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L48) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 18 条 · 适用语境与禁止行为](条文补录14121.lean#L810) · [第 19 条 · 转引依据与办理记录](条文补录14065.lean#L586) · [第 20 条 · 转引依据与办理记录](条文补录14065.lean#L602) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L385) · [第 22 条 · 按项核对办理规定](条文补录14057.lean#L182) · [第 23 条 · 转引依据与办理记录](条文补录14065.lean#L618) · [第 24 条 · 主语或事项与履行记录](条文补录14043.lean#L534) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 26 条 · 明列经办方与办理记录](条文补录14001.lean#L102) · [第 27 条 · 机构身份与应办事项记录](条文补录14084.lean#L1594) · [第 28 条 · 转引依据与办理记录](条文补录14065.lean#L634) · [第 29 条 · 责令事项及前提核对](条文补录14031.lean#L1343) · [第 30 条 · 责令事项及前提核对](条文补录14031.lean#L1361) · [第 31 条 · 责令事项及前提核对](条文补录14031.lean#L1379) · [第 32 条 · 条件与规范方向核对](条文补录14047.lean#L56) · [第 33 条 · 责令事项及前提核对](条文补录14031.lean#L1397) · [第 34 条 · 列举行为择一核对](条文补录14010.lean#L109) · [第 35 条 · 处分对象及认定核对](条文补录14031.lean#L1415) · [第 36 条 · 处分对象及认定核对](条文补录14031.lean#L1433) · [第 37 条 · 处罚条件及认定核对](条文补录14031.lean#L1451) · [第 38 条 · 处理依据转引核对](条文补录14031.lean#L1469) · [第 39 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 40 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 41 条 · 参照依据与可比性记录](条文补录14065.lean#L650) · [第 42 条 · 何时开始施行](条文补录14201.lean#L704) |
| [宁夏回族自治区城镇地下管线管理条例](原文/宁夏回族自治区城镇地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L587) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L311) · [第 3 条 · 地方制度与区域适用事项](条文补录41401.lean#L143) · [第 4 条 · 适用语境与履行义务](条文补录14121.lean#L827) · [第 5 条 · 机构身份与应办事项记录](条文补录14084.lean#L1612) · [第 6 条 · 指定主体实际经办的核对](条文补录14074.lean#L1098) · [7](宁夏回族自治区城镇地下管线管理条例.lean#L11) · [第 8 条 · 主语或事项与履行记录](条文补录14043.lean#L552) · [第 9 条 · 适用语境与履行义务](条文补录14121.lean#L844) · [第 10 条 · 限定方式与履行义务](条文补录14121.lean#L861) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L759) · [第 12 条 · 向字限定与同案行为核对](条文补录14020.lean#L41) · [第 13 条 · 机构身份与应办事项记录](条文补录14084.lean#L1630) · [第 14 条 · 指定事件之前的办理记录](条文补录14049.lean#L282) · [第 15 条 · 完整前件与应办分支](条文补录14029.lean#L1065) · [第 16 条 · 按项核对办理要求](条文补录14057.lean#L199) · [第 17 条 · 机构身份与应办事项记录](条文补录14084.lean#L1648) · [第 18 条 · 明确要求的前件与履行记录](条文补录17201.lean#L175) · [第 19 条 · 义务履行逐份记录核对](条文补录14112.lean#L84) · [第 20 条 · 机构身份与应办事项记录](条文补录14084.lean#L1666) · [第 21 条 · 机构身份与应办事项记录](条文补录14084.lean#L1684) · [第 22 条 · 适用语境与履行义务](条文补录14121.lean#L878) · [第 23 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 24 条 · 同句分段核对义务与义务](条文补录14095.lean#L1092) · [25](宁夏回族自治区城镇地下管线管理条例.lean#L27) · [第 26 条 · 机构身份与职责记录](条文补录14084.lean#L1702) · [第 27 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 28 条 · 正向行为及其限定核对](条文补录14109.lean#L220) · [第 29 条 · 触发事实下的可选路径记录](条文补录14048.lean#L115) · [第 30 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L537) · [第 31 条 · 同句分段核对禁止与义务](条文补录14095.lean#L1110) · [第 32 条 · 条件与行为同案核对](条文补录14079.lean#L26) · [第 33 条 · 机构身份与应办事项记录](条文补录14084.lean#L1720) · [第 34 条 · 建立或设立事项](条文补录14071.lean#L12) · [第 35 条 · 适用语境与履行义务](条文补录14121.lean#L895) · [第 36 条 · 机构身份与应办事项记录](条文补录14084.lean#L1738) · [第 37 条 · 完整前件与应办分支](条文补录14029.lean#L1082) · [第 38 条 · 责令限期改正事项核对](条文补录14035.lean#L101) · [第 39 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L96) · [第 40 条 · 责令事项及前提核对](条文补录14031.lean#L1487) · [第 41 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 42 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L113) · [第 43 条 · 责令事项及前提核对](条文补录14031.lean#L1505) · [第 44 条 · 处分对象及认定核对](条文补录14031.lean#L1523) · [第 45 条 · 何时开始施行](条文补录14201.lean#L718) |
| [宁夏回族自治区基本农田保护条例](原文/宁夏回族自治区基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L605) · [第 2 条 · 工作措施与目标分列核对](条文补录14853.lean#L50) · [第 3 条 · 地域边界与适用事项比对](条文补录14869.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 5 条 · 明列经办方与办理记录](条文补录14802.lean#L57) · [第 6 条 · 转引依据与办理记录](条文补录14840.lean#L138) · [第 7 条 · 单位及个人监督权核对](条文补录14117.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14870.lean#L657) · [第 9 条 · 适用语境与履行义务](条文补录14121.lean#L912) · [第 10 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L558) · [第 11 条 · 地方制度与区域适用事项](条文补录41401.lean#L160) · [第 12 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L579) · [第 13 条 · 指定主体共同办理的核对](条文补录14844.lean#L180) · [第 14 条 · 限定方式与履行义务](条文补录14870.lean#L674) · [第 15 条 · 指定主体实际经办的核对](条文补录14844.lean#L197) · [第 16 条 · 适用语境与禁止行为](条文补录14870.lean#L691) · [第 17 条 · 机构身份与应办事项记录](条文补录14847.lean#L532) · [18](宁夏回族自治区基本农田保护条例.lean#L11) · [第 19 条 · 机构身份与应办事项记录](条文补录14847.lean#L550) · [第 20 条 · 前件合读与禁止行为](条文补录15302.lean#L83) · [第 21 条 · 完整前件与应办分支](条文补录14819.lean#L215) · [第 22 条 · 适用语境与履行义务](条文补录14121.lean#L929) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L101) · [第 24 条 · 工作措施与目标分列核对](条文补录14853.lean#L69) · [第 25 条 · 可选行为记录](条文补录14848.lean#L50) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 27 条 · 直接禁止行为](条文补录14868.lean#L26) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L155) · [第 30 条 · 牵头方与会同方的同案记录](条文补录14001.lean#L117) · [第 31 条 · 适用语境与履行义务](条文补录14870.lean#L708) · [第 32 条 · 适用语境与履行义务](条文补录14870.lean#L725) · [第 33 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L63) · [第 34 条 · 明示承办与办理环节](条文补录14808.lean#L42) · [第 35 条 · 责令事项及前提核对](条文补录14821.lean#L515) · [第 36 条 · 责令事项及前提核对](条文补录14821.lean#L533) · [第 37 条 · 追责前提及认定核对](条文补录14821.lean#L551) · [38](宁夏回族自治区基本农田保护条例.lean#L34) · [第 39 条 · 何时开始施行](条文补录14201.lean#L732) |
| [宁夏回族自治区大气污染防治条例](原文/宁夏回族自治区大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L623) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L326) · [第 3 条 · 机构身份与应办事项记录](条文补录14084.lean#L1756) · [4](宁夏回族自治区大气污染防治条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14074.lean#L1115) · [第 6 条 · 制度运行与推行核对](条文补录14841.lean#L71) · [第 7 条 · 义务和义务分句分别核对](条文补录14130.lean#L124) · [第 8 条 · 机构身份与应办事项记录](条文补录14084.lean#L1774) · [第 9 条 · 适用语境与履行义务](条文补录14121.lean#L946) · [第 10 条 · 机构身份与应办事项记录](条文补录14084.lean#L1792) · [第 11 条 · 直接禁止行为](条文补录14118.lean#L78) · [第 12 条 · 机构身份与应办事项记录](条文补录14085.lean#L10) · [第 13 条 · 机构身份与应办事项记录](条文补录14085.lean#L28) · [第 14 条 · 指定主体实际经办的核对](条文补录14074.lean#L1132) · [第 15 条 · 适用语境与履行义务](条文补录14121.lean#L963) · [第 16 条 · 政策表述与事项](条文补录14102.lean#L41) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 18 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 19 条 · 机构身份与应办事项记录](条文补录14085.lean#L46) · [第 20 条 · 机构身份与应办事项记录](条文补录14085.lean#L64) · [第 21 条 · 适用语境与履行义务](条文补录14121.lean#L980) · [第 22 条 · 适用语境与履行义务](条文补录14121.lean#L997) · [第 23 条 · 义务和禁令分句分别核对](条文补录14130.lean#L140) · [第 24 条 · 机构身份与应办事项记录](条文补录14085.lean#L82) · [第 25 条 · 机构身份与应办事项记录](条文补录14085.lean#L100) · [第 26 条 · 机构身份与应办事项记录](条文补录14085.lean#L118) · [第 27 条 · 机构身份与应办事项记录](条文补录14085.lean#L136) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 29 条 · 机构身份与应办事项记录](条文补录14085.lean#L154) · [第 30 条 · 机构身份与应办事项记录](条文补录14085.lean#L172) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L281) · [第 32 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 33 条 · 禁令和禁令分句分别核对](条文补录14130.lean#L156) · [第 34 条 · 机构身份与应办事项记录](条文补录14085.lean#L190) · [第 35 条 · 正向行为及其限定核对](条文补录14109.lean#L236) · [第 36 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L193) · [第 37 条 · 指定主体共同办理的核对](条文补录14074.lean#L1149) · [第 38 条 · 正向行为及其限定核对](条文补录14109.lean#L252) · [第 39 条 · 机构身份与应办事项记录](条文补录14085.lean#L208) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L623) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L640) · [第 42 条 · 适用语境与选择办理](条文补录14870.lean#L742) · [43](宁夏回族自治区大气污染防治条例.lean#L27) · [第 44 条 · 处理依据转引核对](条文补录14031.lean#L1541) · [第 45 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L408) · [第 46 条 · 处分对象及认定核对](条文补录14031.lean#L1559) · [第 47 条 · 何时开始施行](条文补录14201.lean#L746) |
| [宁夏回族自治区奶产业发展条例](原文/宁夏回族自治区奶产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L641) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L341) · [第 3 条 · 并列工作原则逐项记录](条文补录14104.lean#L63) · [第 4 条 · 工作措施与目标分列核对](条文补录14100.lean#L810) · [5](宁夏回族自治区奶产业发展条例.lean#L11) · [第 6 条 · 机构身份与职责记录](条文补录14085.lean#L226) · [7](宁夏回族自治区奶产业发展条例.lean#L26) · [第 8 条 · 机构身份与应办事项记录](条文补录14085.lean#L244) · [第 9 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L354) · [第 10 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L320) · [第 11 条 · 机构身份与应办事项记录](条文补录14085.lean#L262) · [第 12 条 · 适用语境与履行义务](条文补录14121.lean#L1014) · [第 13 条 · 明示规范层次和符合性](条文补录34601.lean#L30) · [第 14 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 16 条 · 机构身份与应办事项记录](条文补录14085.lean#L280) · [第 17 条 · 机构身份与应办事项记录](条文补录14085.lean#L298) · [第 18 条 · 办事时间与组织方式的限定](条文补录36402.lean#L29) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L191) · [第 20 条 · 适用语境与履行义务](条文补录14121.lean#L1031) · [第 21 条 · 同一义务下的连续要求记录](条文补录14003.lean#L776) · [第 22 条 · 单独分句中的禁止行为](条文补录16401.lean#L299) · [第 23 条 · 适用语境与履行义务](条文补录14121.lean#L1048) · [第 24 条 · 管理制度、保护对象和法定职责的列举范围](条文补录46301.lean#L7) · [第 25 条 · 直接禁止行为](条文补录14118.lean#L91) · [第 26 条 · 适用语境与禁止行为](条文补录14121.lean#L1065) · [第 27 条 · 机构身份与禁止事项记录](条文补录14085.lean#L316) · [第 28 条 · 完整前件与应办分支](条文补录14029.lean#L1099) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L209) · [第 30 条 · 同一义务下的连续要求记录](条文补录14003.lean#L793) · [第 31 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L556) · [第 32 条 · 指定主体实际经办的核对](条文补录14074.lean#L1166) · [第 33 条 · 两项措施逐项核对](条文补录14100.lean#L829) · [第 34 条 · 两项措施逐项核对](条文补录14100.lean#L848) · [第 35 条 · 机构身份与应办事项记录](条文补录14085.lean#L334) · [第 36 条 · 机构身份与应办事项记录](条文补录14085.lean#L352) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L657) · [第 38 条 · 工作措施与目标分列核对](条文补录14100.lean#L867) · [第 39 条 · 机构身份与应办事项记录](条文补录14085.lean#L370) · [第 40 条 · 机构身份与应办事项记录](条文补录14085.lean#L388) · [第 41 条 · 适用语境与履行义务](条文补录14121.lean#L1082) · [第 42 条 · 工作措施与目标分列核对](条文补录14100.lean#L886) · [第 43 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 44 条 · 机构身份与应办事项记录](条文补录14085.lean#L406) · [第 45 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 46 条 · 机构身份与应办事项记录](条文补录14085.lean#L424) · [第 47 条 · 机构身份与应办事项记录](条文补录14085.lean#L442) · [第 48 条 · 对字限定与同案行为核对](条文补录14020.lean#L56) · [第 49 条 · 机构身份与应办事项记录](条文补录14085.lean#L460) · [第 50 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 51 条 · 鼓励和支持措施的记录](条文补录21101.lean#L69) · [第 52 条 · 机构身份与应办事项记录](条文补录14085.lean#L478) · [第 53 条 · 机构身份与应办事项记录](条文补录14085.lean#L496) · [第 54 条 · 机构身份与应办事项记录](条文补录14085.lean#L514) · [第 55 条 · 处分对象及认定核对](条文补录14031.lean#L1577) · [第 56 条 · 处理依据转引核对](条文补录14031.lean#L1595) · [第 57 条 · 参照依据与可比性记录](条文补录14065.lean#L666) · [第 58 条 · 何时开始施行](条文补录14201.lean#L760) |
| [宁夏回族自治区妇女权益保障条例](原文/宁夏回族自治区妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50) | 65 | [第 1 条 · 制定目的与混合依据核对](条文补录14042.lean#L30) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L356) · [第 3 条 · 主语或事项与履行记录](条文补录14043.lean#L570) · [第 4 条 · 指定主体实际经办的核对](条文补录14074.lean#L1183) · [第 5 条 · 机构身份与应办事项记录](条文补录14085.lean#L532) · [第 6 条 · 职责清单中适用项目的记录](条文补录14045.lean#L675) · [第 7 条 · 按项核对明列职责](条文补录14057.lean#L216) · [第 8 条 · 机构身份与应办事项记录](条文补录14085.lean#L550) · [第 9 条 · 职责清单中适用项目的记录](条文补录14045.lean#L692) · [第 10 条 · 工作措施与目标分列核对](条文补录14100.lean#L905) · [第 11 条 · 指定主体实际经办的核对](条文补录14074.lean#L1200) · [第 12 条 · 适用语境与行使权利](条文补录14121.lean#L1099) · [第 13 条 · 适用语境与履行义务](条文补录14121.lean#L1116) · [第 14 条 · 同句分段核对义务与义务](条文补录14095.lean#L1128) · [第 15 条 · 机构身份与应办事项记录](条文补录14085.lean#L568) · [第 16 条 · 机构身份与可选事项记录](条文补录14085.lean#L586) · [第 17 条 · 机构身份与应办事项记录](条文补录14085.lean#L604) · [第 18 条 · 机构身份与应办事项记录](条文补录14085.lean#L622) · [第 19 条 · 机构身份与可选事项记录](条文补录14085.lean#L640) · [第 20 条 · 机构身份与应办事项记录](条文补录14085.lean#L658) · [第 21 条 · 机构身份与应办事项记录](条文补录14085.lean#L676) · [22](宁夏回族自治区妇女权益保障条例.lean#L11) · [第 23 条 · 机构身份与应办事项记录](条文补录14085.lean#L694) · [第 24 条 · 机构身份与应办事项记录](条文补录14085.lean#L712) · [第 25 条 · 机构身份与应办事项记录](条文补录14085.lean#L730) · [第 26 条 · 明示前提的承办核对](条文补录14056.lean#L29) · [第 27 条 · 适用语境与禁止行为](条文补录14121.lean#L1133) · [第 28 条 · 机构身份与应办事项记录](条文补录14085.lean#L748) · [第 29 条 · 机构身份与应办事项记录](条文补录14085.lean#L766) · [第 30 条 · 机构身份与应办事项记录](条文补录14085.lean#L784) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L674) · [第 32 条 · 机构身份与应办事项记录](条文补录14085.lean#L802) · [第 33 条 · 明文权利的行使记录](条文补录19201.lean#L62) · [第 34 条 · 同句分段核对权利与禁止](条文补录14095.lean#L1146) · [第 35 条 · 完整前件与应办分支](条文补录14029.lean#L1116) · [第 36 条 · 工作措施与目标分列核对](条文补录14100.lean#L924) · [第 37 条 · 机构身份与应办事项记录](条文补录14085.lean#L820) · [38](宁夏回族自治区妇女权益保障条例.lean#L28) · [第 39 条 · 适用语境与禁止行为](条文补录14121.lean#L1150) · [第 40 条 · 机构身份与应办事项记录](条文补录14085.lean#L838) · [第 41 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L402) · [第 42 条 · 禁令和禁令分句分别核对](条文补录14130.lean#L172) · [第 43 条 · 机构身份与应办事项记录](条文补录14085.lean#L856) · [第 44 条 · 适用语境与履行义务](条文补录14121.lean#L1167) · [第 45 条 · 禁令和禁令分句分别核对](条文补录14130.lean#L188) · [第 46 条 · 地方制度与区域适用事项](条文补录41401.lean#L177) · [第 47 条 · 列举禁令的行为命中](条文补录14045.lean#L709) · [第 48 条 · 机构身份与应办事项记录](条文补录14085.lean#L874) · [第 49 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 50 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L351) · [第 51 条 · 适用语境与禁止行为](条文补录14121.lean#L1184) · [第 52 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L382) · [第 53 条 · 另有规定援引核对](条文补录14052.lean#L26) · [第 54 条 · 相邻行为分别核对权利与可选行为](条文补录17701.lean#L30) · [第 55 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L351) · [第 56 条 · 程度条件与前段情形分开核对](条文补录14028.lean#L426) · [第 57 条 · 处罚条件及认定核对](条文补录14031.lean#L1613) · [第 58 条 · 处罚条件及认定核对](条文补录14031.lean#L1631) · [第 59 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L389) · [第 60 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L368) · [第 61 条 · 责令事项及前提核对](条文补录14031.lean#L1649) · [第 62 条 · 责令事项及前提核对](条文补录14031.lean#L1667) · [第 63 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L407) · [第 64 条 · 处分对象及认定核对](条文补录14031.lean#L1685) · [第 65 条 · 何时开始施行](条文补录14201.lean#L774) |
| [宁夏回族自治区安全生产条例](原文/宁夏回族自治区安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3) | 67 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L385) · [第 3 条 · 适用语境与履行义务](条文补录14121.lean#L1201) · [第 4 条 · 适用语境与履行义务](条文补录14121.lean#L1218) · [第 5 条 · 明示承办与办理环节](条文补录14808.lean#L58) · [第 6 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L137) · [第 7 条 · 适用语境与履行义务](条文补录14121.lean#L1235) · [第 8 条 · 指定主体实际经办的核对](条文补录14074.lean#L1217) · [第 9 条 · 适用语境与履行义务](条文补录14121.lean#L1252) · [第 10 条 · 适用语境与履行义务](条文补录14121.lean#L1269) · [第 11 条 · 适用语境与履行义务](条文补录14121.lean#L1286) · [第 12 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 14 条 · 完整引文语境下的行使权利](条文补录17801.lean#L83) · [第 15 条 · 指定主体实际经办的核对](条文补录14074.lean#L1234) · [第 16 条 · 适用语境与履行义务](条文补录14121.lean#L1303) · [17](宁夏回族自治区安全生产条例.lean#L11) · [18](宁夏回族自治区安全生产条例.lean#L30) · [第 19 条 · 完整前件与应办分支](条文补录14029.lean#L1133) · [第 20 条 · 适用语境与履行义务](条文补录14121.lean#L1320) · [第 21 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 23 条 · 分句条件义务](条文补录14018.lean#L53) · [第 24 条 · 及时办理](条文补录14105.lean#L52) · [第 25 条 · 适用语境与履行义务](条文补录14121.lean#L1337) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L573) · [第 27 条 · 单项政策用词核对](条文补录14103.lean#L48) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 29 条 · 适用语境与履行义务](条文补录14121.lean#L1354) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 31 条 · 机构身份与应办事项记录](条文补录14085.lean#L892) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L691) · [第 33 条 · 适用语境与履行义务](条文补录14121.lean#L1371) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [第 35 条 · 适用语境与禁止行为](条文补录14121.lean#L1388) · [第 36 条 · 前件合读与履行义务](条文补录15302.lean#L299) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L317) · [第 38 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L335) · [第 40 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 41 条 · 履行时间限定核对](条文补录14005.lean#L10) · [第 42 条 · 机构身份与应办事项记录](条文补录14085.lean#L910) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L708) · [第 44 条 · 适用语境与履行义务](条文补录14121.lean#L1405) · [第 45 条 · 明示主体的整句履行义务](条文补录14901.lean#L725) · [第 46 条 · 适用语境与履行义务](条文补录14121.lean#L1422) · [第 47 条 · 可选办理方式](条文补录14039.lean#L26) · [第 48 条 · 机构身份与应办事项记录](条文补录14085.lean#L928) · [第 49 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L130) · [第 50 条 · 适用语境与履行义务](条文补录14121.lean#L1439) · [第 51 条 · 应为事项正反记录核对](条文补录14817.lean#L72) · [第 52 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 53 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L211) · [第 54 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L230) · [第 55 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L248) · [第 56 条 · 单独分句中的履行义务](条文补录16401.lean#L317) · [第 57 条 · 前件合读与禁止行为](条文补录15302.lean#L353) · [第 58 条 · 明示主体的整句履行义务](条文补录14901.lean#L742) · [第 59 条 · 明示主体的整句履行义务](条文补录14901.lean#L759) · [第 60 条 · 刑事责任分支](条文补录14116.lean#L195) · [第 61 条 · 处分对象及认定核对](条文补录14031.lean#L1703) · [第 62 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L130) · [第 63 条 · 责令事项及前提核对](条文补录14031.lean#L1721) · [第 64 条 · 刑事责任分支](条文补录14116.lean#L208) · [第 65 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 66 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L425) · [第 67 条 · 何时开始施行](条文补录23801.lean#L14) |
| [宁夏回族自治区宗教事务条例](原文/宁夏回族自治区宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb) | 76 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L659) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L371) · [第 3 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1164) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 5 条 · 主语或事项与履行记录](条文补录14043.lean#L588) · [第 6 条 · 同句分段核对义务与禁止](条文补录14095.lean#L1182) · [第 7 条 · 禁止行为与对象同案核对](条文补录14109.lean#L268) · [第 8 条 · 前件合读与禁止行为](条文补录15302.lean#L371) · [第 9 条 · 机构身份与应办事项记录](条文补录14085.lean#L946) · [第 10 条 · 指定事件之后的办理记录](条文补录14049.lean#L298) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L810) · [第 12 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L590) · [第 13 条 · 按项核对办理要求](条文补录14057.lean#L233) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L607) · [第 15 条 · 并列工作原则逐项记录](条文补录14104.lean#L80) · [第 16 条 · 指定事件之前的办理记录](条文补录14049.lean#L314) · [17](宁夏回族自治区宗教事务条例.lean#L11) · [第 18 条 · 同句分段核对义务与禁止](条文补录14095.lean#L1200) · [19](宁夏回族自治区宗教事务条例.lean#L34) · [第 20 条 · 义务限定核对·时间地点或场合](条文补录14108.lean#L117) · [第 21 条 · 同句分段核对义务与禁止](条文补录14095.lean#L1218) · [第 22 条 · 适用语境与禁止行为](条文补录14121.lean#L1456) · [第 23 条 · 机构身份与应办事项记录](条文补录14085.lean#L964) · [第 24 条 · 宗教活动场所命名的一般禁令](条文补录38303.lean#L7) · [第 25 条 · 适用语境与禁止行为](条文补录14121.lean#L1473) · [第 26 条 · 首项核对明列职责](条文补录17501.lean#L201) · [第 27 条 · 机构身份与应办事项记录](条文补录14085.lean#L982) · [第 28 条 · 同句分段核对义务与义务](条文补录14095.lean#L1236) · [第 29 条 · 转引依据与办理记录](条文补录14065.lean#L682) · [第 30 条 · 转引依据与办理记录](条文补录14065.lean#L698) · [第 31 条 · 明列依据与办理记录核对](条文补录14002.lean#L26) · [第 32 条 · 同句分段核对义务与禁止](条文补录14095.lean#L1254) · [第 33 条 · 完整前件与可选分支](条文补录14029.lean#L1150) · [第 34 条 · 转引依据与办理记录](条文补录14065.lean#L714) · [第 35 条 · 适用语境与履行义务](条文补录14121.lean#L1490) · [第 36 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L444) · [第 37 条 · 择一事由的触发](条文补录14045.lean#L726) · [第 38 条 · 地方制度与区域适用事项](条文补录41401.lean#L194) · [第 39 条 · 完整前件与应办分支](条文补录14819.lean#L232) · [第 40 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1272) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L776) · [第 42 条 · 适用语境与禁止行为](条文补录14121.lean#L1507) · [第 43 条 · 指定主体实际经办的核对](条文补录14074.lean#L1251) · [第 44 条 · 机构身份与应办事项记录](条文补录14085.lean#L1000) · [第 45 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1290) · [第 46 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1308) · [第 47 条 · 适用语境与履行义务](条文补录14121.lean#L1524) · [第 48 条 · 机构身份与应办事项记录](条文补录14085.lean#L1018) · [第 49 条 · 主语或事项与履行记录](条文补录15001.lean#L12) · [第 50 条 · 同句分段核对义务与禁止](条文补录14095.lean#L1326) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 52 条 · 向特定机关报告或申请](条文补录29201.lean#L98) · [第 53 条 · 加强工作](条文补录14007.lean#L12) · [第 54 条 · 同句分段核对义务与禁止](条文补录14095.lean#L1344) · [第 55 条 · 机构身份与可选事项记录](条文补录14085.lean#L1036) · [第 56 条 · 适用语境与履行义务](条文补录14121.lean#L1541) · [第 57 条 · 选项和选项分句分别核对](条文补录14130.lean#L204) · [第 58 条 · 正向行为及其限定核对](条文补录14109.lean#L284) · [第 59 条 · 适用语境与履行义务](条文补录14121.lean#L1558) · [第 60 条 · 禁令和禁令分句分别核对](条文补录14130.lean#L220) · [第 61 条 · 完整前件与应办分支](条文补录14029.lean#L1167) · [第 62 条 · 机构身份与应办事项记录](条文补录14085.lean#L1054) · [第 63 条 · 主语或事项与履行记录](条文补录14043.lean#L606) · [第 64 条 · 机构身份与可选事项记录](条文补录14085.lean#L1072) · [第 65 条 · 机构身份与应办事项记录](条文补录14085.lean#L1090) · [第 66 条 · 正向行为及其限定核对](条文补录14109.lean#L300) · [第 67 条 · 列举前两项分别核对](条文补录14053.lean#L113) · [第 68 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 69 条 · 列举前两项分别核对](条文补录14053.lean#L130) · [第 70 条 · 处理依据转引核对](条文补录14031.lean#L1739) · [第 71 条 · 列举行为择一核对](条文补录14010.lean#L123) · [第 72 条 · 处罚条件及认定核对](条文补录14031.lean#L1757) · [第 73 条 · 责令事项及前提核对](条文补录14031.lean#L1775) · [第 74 条 · 牵头方与会同方的同案记录](条文补录14001.lean#L132) · [第 75 条 · 刑事责任分支](条文补录14116.lean#L221) · [第 76 条 · 何时开始施行](条文补录14201.lean#L788) |
| [宁夏回族自治区实施《中华人民共和国人民防空法》办法](原文/宁夏回族自治区实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8) | 43 | [第 1 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L26) · [第 2 条 · 行政区域与归属范围](条文补录32001.lean#L8) · [第 3 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L129) · [4](宁夏回族自治区实施《中华人民共和国人民防空法》办法.lean#L11) · [第 5 条 · 列举的两种以上主体身份](条文补录32002.lean#L8) · [第 6 条 · 同一事项的多项并列要求](条文补录32013.lean#L8) · [第 7 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L63) · [第 8 条 · 行政区域与归属范围](条文补录32001.lean#L26) · [第 9 条 · 制度或文件的指定形成与实施阶段](条文补录32017.lean#L9) · [第 10 条 · 条文明列的对象与对应事项](条文补录46401.lean#L7) · [第 11 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L26) · [第 12 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L41) · [第 13 条 · 本级机关与本地层级的匹配](条文补录32014.lean#L9) · [第 14 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L57) · [第 15 条 · 规划许可证颁发的限制](条文补录41504.lean#L7) · [第 16 条 · 条文明列的对象与对应事项](条文补录46401.lean#L24) · [第 17 条 · 条文主体的权限与职责类型](条文补录32401.lean#L8) · [第 18 条 · 条文明列的对象与对应事项](条文补录46401.lean#L41) · [第 19 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L65) · [第 20 条 · 地方分句所列主体与事项类别](条文补录32012.lean#L29) · [第 21 条 · 地方分句所列主体与事项类别](条文补录32012.lean#L50) · [第 22 条 · 条文主体的义务与禁止类型](条文补录32402.lean#L8) · [第 23 条 · 同一事项的多项并列要求](条文补录32013.lean#L23) · [第 24 条 · 行政区域与归属范围](条文补录32001.lean#L44) · [第 25 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L73) · [第 26 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L81) · [第 27 条 · 地方程序中的时间与方式要求](条文补录32015.lean#L9) · [第 28 条 · 本级机关与本地层级的匹配](条文补录32014.lean#L27) · [第 29 条 · 县级以上机关的属地与职能](条文补录32016.lean#L9) · [第 30 条 · 县级以上机关的属地与职能](条文补录32016.lean#L25) · [第 31 条 · 条文明列的对象与对应事项](条文补录46401.lean#L58) · [第 32 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L144) · [第 33 条 · 条文明列的对象与对应事项](条文补录46401.lean#L75) · [第 34 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L159) · [第 35 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L174) · [第 36 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L189) · [第 37 条 · 条款指定单位与人员的关系](条文补录32901.lean#L35) · [第 38 条 · 地方制度与区域适用事项](条文补录41401.lean#L211) · [第 39 条 · 明示不符合或违反情形的依据核验](条文补录32005.lean#L9) · [第 40 条 · 明示不符合或违反情形的依据核验](条文补录32005.lean#L26) · [第 41 条 · 明示责任条件和处理类别](条文补录32301.lean#L24) · [42](宁夏回族自治区实施《中华人民共和国人民防空法》办法.lean#L28) · [第 43 条 · 何时开始施行](条文补录14201.lean#L802) |
| [宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则](原文/宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796) | 62 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 方针原则的适用记录](条文补录21101.lean#L88) · [第 3 条 · 指定主体实际经办的核对](条文补录14074.lean#L1268) · [第 4 条 · 一次选举单一投票权](条文补录29401.lean#L8) · [第 5 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L78) · [第 6 条 · 指定主体实际经办的核对](条文补录14074.lean#L1285) · [第 7 条 · 机构身份与应办事项记录](条文补录14085.lean#L1108) · [第 8 条 · 指定主体实际经办的核对](条文补录14074.lean#L1302) · [第 9 条 · 职责清单中适用项目的记录](条文补录14045.lean#L743) · [第 10 条 · 适用语境与选择办理](条文补录14121.lean#L1575) · [第 11 条 · 指定主体实际经办的核对](条文补录14074.lean#L1319) · [第 12 条 · 指定主体实际经办的核对](条文补录14074.lean#L1336) · [第 13 条 · 指定主体实际经办的核对](条文补录14074.lean#L1353) · [第 14 条 · 完整引文语境下的选择办理](条文补录17801.lean#L101) · [第 15 条 · 明示并列义务同案核对](条文补录14062.lean#L27) · [第 16 条 · 指定主体实际经办的核对](条文补录14074.lean#L1370) · [第 17 条 · 选举资格年龄及政治权利例外](条文补录37002.lean#L6) · [第 18 条 · 可选行为记录](条文补录15002.lean#L12) · [第 19 条 · 停止行使选举权利的决定来源和时间](条文补录33001.lean#L9) · [第 20 条 · 适用语境与选择办理](条文补录14121.lean#L1592) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L119) · [第 22 条 · 本地机关的归属和特定职务](条文补录31401.lean#L153) · [第 23 条 · 同句分段核对可选行为与可选行为](条文补录14849.lean#L156) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 25 条 · 后续时点下的可选路径记录](条文补录14048.lean#L132) · [第 26 条 · 完整前件与可选分支](条文补录14029.lean#L1184) · [第 27 条 · 可选行为记录](条文补录14093.lean#L145) · [第 28 条 · 指定事件之后的办理记录](条文补录14049.lean#L330) · [29](宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L11) · [第 30 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L28) · [第 31 条 · 同句分段核对义务与禁止](条文补录14095.lean#L1362) · [第 32 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 33 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 34 条 · 适用语境与禁止行为](条文补录14121.lean#L1609) · [第 35 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L48) · [第 36 条 · 禁令中的两个并列分支](条文补录14094.lean#L30) · [第 37 条 · 并列主体的禁止行为](条文补录14106.lean#L131) · [第 38 条 · 指定主体实际经办的核对](条文补录14074.lean#L1387) · [第 39 条 · 机构身份与应办事项记录](条文补录14085.lean#L1126) · [第 40 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L72) · [第 41 条 · 适用语境与禁止行为](条文补录14121.lean#L1626) · [第 42 条 · 完整前件与可选分支](条文补录14029.lean#L1201) · [第 43 条 · 完整引文语境下的选择办理](条文补录17801.lean#L137) · [第 44 条 · 适用语境与禁止行为](条文补录14121.lean#L1643) · [第 45 条 · 指定事件之后的办理记录](条文补录14049.lean#L346) · [第 46 条 · 投出票数与投票人数的上界](条文补录21801.lean#L8) · [第 47 条 · 应为事项正反记录核对](条文补录14027.lean#L52) · [第 48 条 · 指定事件之后的办理记录](条文补录14049.lean#L362) · [第 49 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 50 条 · 适用语境与禁止行为](条文补录14870.lean#L759) · [第 51 条 · 适用语境与行使权利](条文补录14121.lean#L1660) · [第 52 条 · 指定事件之后的办理记录](条文补录14049.lean#L378) · [53](宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L37) · [第 54 条 · 投票表决方式与适用事项](条文补录23101.lean#L46) · [第 55 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 56 条 · 指定主体实际经办的核对](条文补录14074.lean#L1404) · [第 57 条 · 完整前件与应办分支](条文补录14029.lean#L1218) · [第 58 条 · 指定主体实际经办的核对](条文补录14074.lean#L1421) · [第 59 条 · 明列事项的承办核对](条文补录14834.lean#L12) · [第 60 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L402) · [第 61 条 · 适用语境与行使权利](条文补录14870.lean#L776) · [第 62 条 · 何时开始施行](条文补录18101.lean#L45) |
| [宁夏回族自治区实施《中华人民共和国农业技术推广法》办法](原文/宁夏回族自治区实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6) | 36 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L156) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L266) · [第 4 条 · 义务履行逐份记录核对](条文补录14863.lean#L30) · [第 5 条 · 机构身份与应办事项记录](条文补录14847.lean#L568) · [第 6 条 · 指定主体实际经办的核对](条文补录14844.lean#L214) · [第 7 条 · 两项措施逐项核对](条文补录14853.lean#L88) · [第 8 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L52) · [第 9 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 11 条 · 适用语境与履行义务](条文补录14121.lean#L1677) · [第 12 条 · 政策表述与事项](条文补录14102.lean#L55) · [第 13 条 · 适用语境与履行义务](条文补录14870.lean#L793) · [第 14 条 · 选项和选项分句分别核对](条文补录14873.lean#L76) · [第 15 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L600) · [第 16 条 · 义务履行逐份记录核对](条文补录14863.lean#L48) · [第 17 条 · 明列事项的承办核对](条文补录14834.lean#L29) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L284) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 20 条 · 机构身份与应办事项记录](条文补录14847.lean#L586) · [第 21 条 · 机构身份与应办事项记录](条文补录14847.lean#L604) · [第 22 条 · 指定主体实际经办的核对](条文补录14074.lean#L1438) · [23](宁夏回族自治区实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 24 条 · 主语或事项与履行记录](条文补录14828.lean#L66) · [第 25 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L155) · [第 26 条 · 机构身份与应办事项记录](条文补录14847.lean#L622) · [第 27 条 · 主语或事项与履行记录](条文补录14828.lean#L84) · [28](宁夏回族自治区实施《中华人民共和国农业技术推广法》办法.lean#L27) · [第 29 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L621) · [第 30 条 · 机构身份与可选事项记录](条文补录14847.lean#L640) · [第 31 条 · 适用语境与禁止行为](条文补录14870.lean#L810) · [第 32 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L642) · [第 33 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L100) · [第 34 条 · 条件许可行为](条文补录14099.lean#L51) · [第 35 条 · 处分对象与直接责任核对](条文补录14824.lean#L11) · [第 36 条 · 何时开始施行](条文补录14201.lean#L816) |
| [宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法](原文/宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L677) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L386) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L174) · [4](宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法.lean#L11) · [第 5 条 · 机构身份与职责记录](条文补录14085.lean#L1144) · [第 6 条 · 机构身份与应办事项记录](条文补录14085.lean#L1162) · [第 7 条 · 适用语境与履行义务](条文补录14121.lean#L1694) · [第 8 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L413) · [第 9 条 · 并列主体的禁止行为](条文补录14106.lean#L146) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 11 条 · 报批后单项程序核对](条文补录14008.lean#L12) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L407) · [第 13 条 · 义务履行逐份记录核对](条文补录14112.lean#L102) · [第 14 条 · 机构身份与应办事项记录](条文补录14085.lean#L1180) · [第 15 条 · 完整前件与应办分支](条文补录14029.lean#L1235) · [第 16 条 · 层级履行核对](条文补录14054.lean#L28) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L425) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L443) · [第 19 条 · 正向行为及其限定核对](条文补录14109.lean#L316) · [第 20 条 · 适用语境与履行义务](条文补录14122.lean#L11) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 23 条 · 两项措施逐项核对](条文补录14100.lean#L943) · [第 24 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L453) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L461) · [第 27 条 · 机构身份与应办事项记录](条文补录14085.lean#L1198) · [第 28 条 · 主语或事项与履行记录](条文补录14043.lean#L624) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L487) · [第 31 条 · 同句分段核对义务与义务](条文补录14095.lean#L1380) · [第 32 条 · 主语或事项与履行记录](条文补录14043.lean#L642) · [第 33 条 · 适用语境与履行义务](条文补录14122.lean#L28) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 35 条 · 机构身份与职责记录](条文补录14085.lean#L1216) · [第 36 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 37 条 · 适用语境与履行义务](条文补录14122.lean#L45) · [第 38 条 · 许可条件与完整事项](条文补录14014.lean#L12) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L479) · [第 40 条 · 机构身份与应办事项记录](条文补录14085.lean#L1234) · [41](宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法.lean#L27) · [第 42 条 · 处理依据转引核对](条文补录14031.lean#L1793) · [第 43 条 · 赔偿和致损归属核对](条文补录14032.lean#L11) · [第 44 条 · 处分对象及认定核对](条文补录14032.lean#L29) · [第 45 条 · 何时开始施行](条文补录14201.lean#L833) |
| [宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L695) · [第 2 条 · 转引依据与办理记录](条文补录14065.lean#L730) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L497) · [第 4 条 · 机构身份与应办事项记录](条文补录14085.lean#L1252) · [第 5 条 · 机构身份与应办事项记录](条文补录14085.lean#L1270) · [第 6 条 · 适用语境与选择办理](条文补录14122.lean#L62) · [第 7 条 · 列明手段与对应事项核对](条文补录14063.lean#L56) · [第 8 条 · 指定主体实际经办的核对](条文补录14074.lean#L1455) · [第 9 条 · 主语或事项与履行记录](条文补录14043.lean#L660) · [第 10 条 · 适用语境与履行义务](条文补录14122.lean#L79) · [第 11 条 · 机构身份与应办事项记录](条文补录14085.lean#L1288) · [第 12 条 · 机构身份与可选事项记录](条文补录14085.lean#L1306) · [第 13 条 · 指定事件之前的办理记录](条文补录14049.lean#L394) · [第 14 条 · 机构身份与可选事项记录](条文补录14085.lean#L1324) · [第 15 条 · 机构身份与可选事项记录](条文补录14085.lean#L1342) · [第 16 条 · 主语或事项与履行记录](条文补录14043.lean#L678) · [第 17 条 · 指定事件之前的办理记录](条文补录14049.lean#L410) · [第 18 条 · 指定事件之后的办理记录](条文补录14049.lean#L426) · [19](宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L11) · [第 20 条 · 列举事项的分项归属](条文补录14045.lean#L760) · [第 21 条 · 机构身份与可选事项记录](条文补录14085.lean#L1360) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 23 条 · 适用语境与选择办理](条文补录14122.lean#L96) · [24](宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L41) · [第 25 条 · 指定主体实际经办的核对](条文补录14074.lean#L1472) · [第 26 条 · 指定主体实际经办的核对](条文补录14074.lean#L1489) · [第 27 条 · 列举事项的分项归属](条文补录14045.lean#L777) · [第 28 条 · 应为事项正反记录核对](条文补录14027.lean#L72) · [第 29 条 · 应为事项正反记录核对](条文补录14027.lean#L92) · [第 30 条 · 机构身份与应办事项记录](条文补录14085.lean#L1378) · [第 31 条 · 机构身份与应办事项记录](条文补录14085.lean#L1396) · [第 32 条 · 机构身份与应办事项记录](条文补录14085.lean#L1414) · [第 33 条 · 机构身份与应办事项记录](条文补录14085.lean#L1432) · [第 34 条 · 适用语境与选择办理](条文补录14122.lean#L113) · [第 35 条 · 机构身份与应办事项记录](条文补录14085.lean#L1450) · [第 36 条 · 指定主体实际经办的核对](条文补录14074.lean#L1506) · [第 37 条 · 适用语境与选择办理](条文补录14122.lean#L130) · [第 38 条 · 适用语境与选择办理](条文补录14122.lean#L147) · [第 39 条 · 列举事项的分项归属](条文补录14045.lean#L794) · [第 40 条 · 适用语境与履行义务](条文补录14122.lean#L164) · [第 41 条 · 转引依据与办理记录](条文补录14065.lean#L746) · [第 42 条 · 机构身份与应办事项记录](条文补录14085.lean#L1468) · [第 43 条 · 适用语境与履行义务](条文补录14122.lean#L181) · [第 44 条 · 机构身份与应办事项记录](条文补录14085.lean#L1486) · [第 45 条 · 机构身份与可选事项记录](条文补录14085.lean#L1504) · [第 46 条 · 明列经办方与办理记录](条文补录14001.lean#L147) · [第 47 条 · 指定事件之前的办理记录](条文补录14049.lean#L442) · [第 48 条 · 活动期间的办理记录](条文补录14049.lean#L458) · [第 49 条 · 适用语境与履行义务](条文补录14122.lean#L198) · [第 50 条 · 指定主体实际经办的核对](条文补录14074.lean#L1523) · [第 51 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L1398) · [第 52 条 · 机构身份与可选事项记录](条文补录14085.lean#L1522) · [第 53 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L96) · [第 54 条 · 按项核对可选方式](条文补录14057.lean#L250) · [第 55 条 · 适用语境与选择办理](条文补录14122.lean#L215) · [第 56 条 · 指定主体实际经办的核对](条文补录14074.lean#L1540) · [第 57 条 · 何时开始施行](条文补录14201.lean#L847) |
| [宁夏回族自治区实施《中华人民共和国国防教育法》办法](原文/宁夏回族自治区实施《中华人民共和国国防教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a) | 21 | [第 1 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L42) · [第 2 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L71) · [第 3 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L73) · [4](宁夏回族自治区实施《中华人民共和国国防教育法》办法.lean#L11) · [第 5 条 · 教育类别的明示区分](条文补录32501.lean#L8) · [第 6 条 · 全民国防教育日的日历条件](条文补录38401.lean#L6) · [第 7 条 · 同一事项中的两类活动记录](条文补录35001.lean#L28) · [第 8 条 · 所引规范类别与依据范围](条文补录32006.lean#L9) · [第 9 条 · 法定作为要求与同一事项的履行状态](条文补录36701.lean#L10) · [第 10 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L89) · [第 11 条 · 制度或文件的指定形成与实施阶段](条文补录32017.lean#L26) · [第 12 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L89) · [第 13 条 · 条文主体的义务与禁止类型](条文补录32402.lean#L28) · [第 14 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L83) · [第 15 条 · 地方分句所列主体与事项类别](条文补录32012.lean#L71) · [第 16 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L92) · [17](宁夏回族自治区实施《中华人民共和国国防教育法》办法.lean#L29) · [第 18 条 · 地方机关的辖区与机构类别](条文补录32011.lean#L105) · [第 19 条 · 县级以上地方机关的种类和层级](条文补录32009.lean#L99) · [第 20 条 · 列举的两种以上主体身份](条文补录32002.lean#L23) · [第 21 条 · 何时开始施行](条文补录32003.lean#L28) |
| [宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法](原文/宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39) | 27 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 指定主体实际经办的核对](条文补录14074.lean#L1557) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 4 条 · 机构身份与职责记录](条文补录14085.lean#L1540) · [第 5 条 · 备选经办方的同案记录](条文补录14001.lean#L162) · [第 6 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L105) · [第 7 条 · 指定主体实际经办的核对](条文补录14074.lean#L1574) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L641) · [第 9 条 · 适用语境与履行义务](条文补录14122.lean#L232) · [第 10 条 · 指定主体实际经办的核对](条文补录14074.lean#L1591) · [第 11 条 · 指定主体实际经办的核对](条文补录14074.lean#L1608) · [第 12 条 · 明列事项的承办核对](条文补录14056.lean#L46) · [13](宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [第 14 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 15 条 · 条件与行为同案核对](条文补录14079.lean#L41) · [16](宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法.lean#L32) · [第 17 条 · 同句分段核对义务与可选行为](条文补录14095.lean#L1416) · [第 18 条 · 列举事项的分项归属](条文补录14045.lean#L811) · [第 19 条 · 机构身份与应办事项记录](条文补录14085.lean#L1558) · [第 20 条 · 同一义务下的连续要求记录](条文补录14003.lean#L827) · [第 21 条 · 适用语境与履行义务](条文补录14122.lean#L249) · [第 22 条 · 指定主体实际经办的核对](条文补录14074.lean#L1625) · [第 23 条 · 正向行为及其限定核对](条文补录14109.lean#L332) · [第 24 条 · 指定主体实际经办的核对](条文补录14074.lean#L1642) · [第 25 条 · 机构身份与应办事项记录](条文补录14085.lean#L1576) · [第 26 条 · 办理场合下的义务记录](条文补录14048.lean#L149) · [第 27 条 · 何时开始施行](条文补录14201.lean#L861) |
| [宁夏回族自治区实施《中华人民共和国工会法》办法](原文/宁夏回族自治区实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L713) · [第 2 条 · 同一义务下的连续要求记录](条文补录14003.lean#L844) · [第 3 条 · 适用语境与禁止行为](条文补录14122.lean#L266) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 6 条 · 机构身份与应办事项记录](条文补录14085.lean#L1594) · [7](宁夏回族自治区实施《中华人民共和国工会法》办法.lean#L11) · [第 8 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1434) · [第 9 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L462) · [第 10 条 · 机构身份与可选事项记录](条文补录14085.lean#L1612) · [第 11 条 · 指定主体实际经办的核对](条文补录14074.lean#L1659) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [13](宁夏回族自治区实施《中华人民共和国工会法》办法.lean#L33) · [第 14 条 · 同句分段核对可选行为与禁止](条文补录14095.lean#L1452) · [第 15 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1470) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 17 条 · 完整前件与行权分支](条文补录14029.lean#L1252) · [第 18 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 19 条 · 机构身份与可选事项记录](条文补录14085.lean#L1630) · [第 20 条 · 完整前件与应办分支](条文补录14029.lean#L1269) · [第 21 条 · 指定主体实际经办的核对](条文补录14074.lean#L1676) · [第 22 条 · 适用语境与行使权利](条文补录14122.lean#L283) · [第 23 条 · 机构身份与应办事项记录](条文补录14085.lean#L1648) · [第 24 条 · 指定主体实际经办的核对](条文补录14074.lean#L1693) · [第 25 条 · 机构身份与可选事项记录](条文补录14085.lean#L1666) · [第 26 条 · 同一义务下的连续要求记录](条文补录14003.lean#L861) · [第 27 条 · 列明手段与对应事项核对](条文补录14063.lean#L71) · [第 28 条 · 有关部门协作的角色与方向](条文补录32902.lean#L9) · [第 29 条 · 适用语境与履行义务](条文补录14122.lean#L300) · [第 30 条 · 机构身份与应办事项记录](条文补录14085.lean#L1684) · [第 31 条 · 机构身份与应办事项记录](条文补录14085.lean#L1702) · [第 32 条 · 机构身份与应办事项记录](条文补录14085.lean#L1720) · [第 33 条 · 同句分段核对义务与义务](条文补录14095.lean#L1488) · [第 34 条 · 转引依据与办理记录](条文补录14065.lean#L762) · [第 35 条 · 触发事实下的义务记录](条文补录14048.lean#L166) · [第 36 条 · 指定主体实际经办的核对](条文补录14075.lean#L10) · [第 37 条 · 机构身份与应办事项记录](条文补录14085.lean#L1738) · [第 38 条 · 向字限定与同案行为核对](条文补录14020.lean#L71) · [第 39 条 · 指定主体实际经办的核对](条文补录14075.lean#L27) · [第 40 条 · 机构身份与应办事项记录](条文补录14085.lean#L1756) · [第 41 条 · 机构身份与可选事项记录](条文补录14085.lean#L1774) · [第 42 条 · 机构身份与应办事项记录](条文补录14085.lean#L1792) · [第 43 条 · 并列主体的禁止行为](条文补录14106.lean#L161) · [第 44 条 · 完整前件与应办分支](条文补录14029.lean#L1286) · [第 45 条 · 指定主体实际经办的核对](条文补录14075.lean#L44) · [第 46 条 · 完整前件与行权分支](条文补录14029.lean#L1303) · [第 47 条 · 列举行为择一核对](条文补录14010.lean#L137) · [第 48 条 · 列举情形择一核对](条文补录14010.lean#L151) · [第 49 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L658) · [第 50 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L419) · [第 51 条 · 责令事项及前提核对](条文补录14032.lean#L47) · [第 52 条 · 责令事项及前提核对](条文补录14032.lean#L65) · [第 53 条 · 何时开始施行](条文补录14201.lean#L875) |
| [宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法](原文/宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364) | 32 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L84) · [第 3 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [第 4 条 · 适用语境与履行义务](条文补录14870.lean#L827) · [第 5 条 · 转引依据与办理记录](条文补录14840.lean#L154) · [第 6 条 · 首项明确行为的选择办理](条文补录18401.lean#L300) · [第 7 条 · 适用语境与履行义务](条文补录14122.lean#L317) · [第 8 条 · 适用语境与履行义务](条文补录14870.lean#L844) · [第 9 条 · 完整前件与应办分支](条文补录14029.lean#L1320) · [10](宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [11](宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L27) · [第 12 条 · 同句分段核对可选行为与可选行为](条文补录14849.lean#L174) · [第 13 条 · 同句分段核对禁止与禁止](条文补录14849.lean#L192) · [第 14 条 · 义务和禁令分句分别核对](条文补录14873.lean#L92) · [第 15 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 16 条 · 机构身份与应办事项记录](条文补录14847.lean#L658) · [第 17 条 · 适用语境与禁止行为](条文补录14870.lean#L861) · [第 18 条 · 完整前件与可选分支](条文补录14819.lean#L249) · [第 19 条 · 后续时点下的义务记录](条文补录14831.lean#L30) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L335) · [第 21 条 · 完整前件与应办分支](条文补录14819.lean#L266) · [第 22 条 · 完整前件与应办分支](条文补录14029.lean#L1337) · [第 23 条 · 同一义务下的连续要求记录](条文补录14804.lean#L79) · [第 24 条 · 适用语境与履行义务](条文补录14870.lean#L878) · [第 25 条 · 同句分段核对禁止与禁止](条文补录14849.lean#L210) · [第 26 条 · 分句前提与独立行权核查](条文补录19701.lean#L45) · [第 27 条 · 同句分段核对义务与可选行为](条文补录14849.lean#L228) · [第 28 条 · 追责前提及认定核对](条文补录14821.lean#L569) · [第 29 条 · 条件与规范方向核对](条文补录14830.lean#L26) · [第 30 条 · 处分对象及认定核对](条文补录14032.lean#L83) · [第 31 条 · 参照依据与可比性记录](条文补录14840.lean#L170) · [第 32 条 · 何时开始施行](条文补录14201.lean#L889) |
| [宁夏回族自治区实施《中华人民共和国教师法》办法](原文/宁夏回族自治区实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L173) · [第 2 条 · 地域边界与适用事项比对](条文补录14869.lean#L41) · [第 3 条 · 义务履行逐份记录核对](条文补录14863.lean#L66) · [第 4 条 · 指定主体实际经办的核对](条文补录14844.lean#L231) · [第 5 条 · 正向行为及其限定核对](条文补录14859.lean#L108) · [6](宁夏回族自治区实施《中华人民共和国教师法》办法.lean#L11) · [第 7 条 · 转引依据与办理记录](条文补录14065.lean#L778) · [第 8 条 · 适用语境与履行义务](条文补录14122.lean#L334) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L793) · [第 10 条 · 同一义务下的连续要求记录](条文补录14804.lean#L96) · [第 11 条 · 机构身份与应办事项记录](条文补录14847.lean#L676) · [第 12 条 · 主语或事项与履行记录](条文补录14828.lean#L102) · [第 13 条 · 办理管理主体](条文补录14823.lean#L12) · [第 14 条 · 指定主体共同办理的核对](条文补录14844.lean#L248) · [15](宁夏回族自治区实施《中华人民共和国教师法》办法.lean#L34) · [第 16 条 · 主语或事项与履行记录](条文补录14043.lean#L696) · [第 17 条 · 机构身份与应办事项记录](条文补录14847.lean#L694) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L810) · [第 19 条 · 机构身份与应办事项记录](条文补录14847.lean#L712) · [第 20 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 21 条 · 主语或事项与履行记录](条文补录14828.lean#L120) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L436) · [第 23 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L663) · [第 24 条 · 可选行为记录](条文补录14848.lean#L69) · [第 25 条 · 何时开始施行](条文补录14201.lean#L903) |
| [宁夏回族自治区实施《中华人民共和国文物保护法》办法](原文/宁夏回族自治区实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L191) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 3 条 · 指定主体实际经办的核对](条文补录14075.lean#L61) · [第 4 条 · 机构身份与应办事项记录](条文补录14847.lean#L730) · [第 5 条 · 行政区域与归属范围](条文补录31601.lean#L62) · [第 6 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L684) · [第 7 条 · 明文义务的履行记录](条文补录19201.lean#L79) · [第 8 条 · 明列经办方与办理记录](条文补录14001.lean#L177) · [第 9 条 · 适用语境与禁止行为](条文补录14870.lean#L895) · [第 10 条 · 同句分段核对义务与义务](条文补录14849.lean#L246) · [第 11 条 · 适用语境与履行义务](条文补录14870.lean#L912) · [第 12 条 · 指定主体实际经办的核对](条文补录14844.lean#L265) · [第 13 条 · 完整前件与应办分支](条文补录14819.lean#L283) · [第 14 条 · 特定区域内外与界线核定](条文补录31601.lean#L80) · [15](宁夏回族自治区实施《中华人民共和国文物保护法》办法.lean#L11) · [16](宁夏回族自治区实施《中华人民共和国文物保护法》办法.lean#L27) · [第 17 条 · 完整前件与应办分支](条文补录14029.lean#L1354) · [第 18 条 · 适用语境与履行义务](条文补录14122.lean#L351) · [第 19 条 · 完整前件与应办分支](条文补录14819.lean#L300) · [第 20 条 · 完整前件与应办分支](条文补录14819.lean#L317) · [第 21 条 · 两处明示条件及对应事项核对](条文补录14818.lean#L30) · [第 22 条 · 指定事件之后的办理记录](条文补录14049.lean#L474) · [第 23 条 · 机构身份与应办事项记录](条文补录14086.lean#L10) · [第 24 条 · 适用语境与履行义务](条文补录14122.lean#L368) · [第 25 条 · 机构身份与应办事项记录](条文补录14086.lean#L28) · [第 26 条 · 适用语境与履行义务](条文补录14870.lean#L929) · [第 27 条 · 机构身份与应办事项记录](条文补录14086.lean#L46) · [第 28 条 · 但书及除外情形与一般规则](条文补录23301.lean#L24) · [第 29 条 · 加强工作](条文补录14007.lean#L25) · [第 30 条 · 转引依据与办理记录](条文补录14840.lean#L186) · [第 31 条 · 完整前件与应办分支](条文补录14819.lean#L334) · [第 32 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L147) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L443) · [第 34 条 · 责令事项及前提核对](条文补录14821.lean#L587) · [第 35 条 · 责令事项及前提核对](条文补录14821.lean#L605) · [第 36 条 · 条件许可行为](条文补录14852.lean#L12) · [第 37 条 · 何时开始施行](条文补录14201.lean#L917) |
| [宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定](原文/宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7) | 28 | [第 1 条 · 正向行为及其限定核对](条文补录14109.lean#L348) · [第 2 条 · 机构身份与应办事项记录](条文补录14086.lean#L64) · [第 3 条 · 机构身份与应办事项记录](条文补录14086.lean#L82) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L302) · [第 5 条 · 单独分句中的履行义务](条文补录16401.lean#L353) · [第 6 条 · 义务和禁令分句分别核对](条文补录14130.lean#L236) · [第 7 条 · 机构身份与应办事项记录](条文补录14086.lean#L100) · [第 8 条 · 建立与健全事项](条文补录14071.lean#L25) · [第 9 条 · 适用语境与履行义务](条文补录14122.lean#L385) · [第 10 条 · 机构身份与应办事项记录](条文补录14086.lean#L118) · [第 11 条 · 建立与健全事项](条文补录14071.lean#L38) · [12](宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定.lean#L11) · [第 13 条 · 适用语境与选择办理](条文补录14122.lean#L402) · [第 14 条 · 同一义务下的连续要求记录](条文补录14003.lean#L878) · [第 15 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 16 条 · 前件合读与禁止行为](条文补录15302.lean#L515) · [第 17 条 · 完整前件与禁止分支](条文补录14029.lean#L1371) · [第 18 条 · 前件合读与禁止行为](条文补录15302.lean#L533) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L551) · [第 20 条 · 及时办理](条文补录14105.lean#L65) · [第 21 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 22 条 · 适用语境与履行义务](条文补录14122.lean#L419) · [第 23 条 · 前件合读与选择办理](条文补录15302.lean#L569) · [24](宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定.lean#L28) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L461) · [第 26 条 · 处分对象及认定核对](条文补录14032.lean#L101) · [第 27 条 · 处理依据转引核对](条文补录14032.lean#L119) · [第 28 条 · 何时开始施行](条文补录14201.lean#L931) |
| [宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法](原文/宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b) | 34 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [第 2 条 · 指定主体实际经办的核对](条文补录14075.lean#L78) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 4 条 · 机构身份与职责记录](条文补录14086.lean#L136) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 6 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L93) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L675) · [第 8 条 · 条文主体的权限与职责类型](条文补录32401.lean#L28) · [第 9 条 · 适用语境与履行义务](条文补录14122.lean#L436) · [第 10 条 · 职责清单中适用项目的记录](条文补录14045.lean#L828) · [第 11 条 · 指定主体实际经办的核对](条文补录14075.lean#L95) · [第 12 条 · 机构身份与权利行使记录](条文补录14086.lean#L154) · [13](宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 14 条 · 适用语境与履行义务](条文补录14122.lean#L453) · [第 15 条 · 择一事由的触发](条文补录14045.lean#L845) · [第 16 条 · 列举前两项归类核对](条文补录14053.lean#L147) · [第 17 条 · 同句分段核对义务与可选行为](条文补录14095.lean#L1506) · [18](宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法.lean#L33) · [第 19 条 · 机构身份与应办事项记录](条文补录14086.lean#L172) · [第 20 条 · 机构身份与应办事项记录](条文补录14086.lean#L190) · [第 21 条 · 机构身份与应办事项记录](条文补录14086.lean#L208) · [第 22 条 · 条件与规范方向核对](条文补录14047.lean#L71) · [第 23 条 · 指定主体实际经办的核对](条文补录14075.lean#L112) · [第 24 条 · 所据情况和办理记录](条文补录14016.lean#L97) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L692) · [第 26 条 · 指定主体实际经办的核对](条文补录14075.lean#L129) · [第 27 条 · 正向行为及其限定核对](条文补录14109.lean#L364) · [第 28 条 · 适用语境与履行义务](条文补录14122.lean#L470) · [第 29 条 · 适用语境与履行义务](条文补录14122.lean#L487) · [第 30 条 · 指定主体实际经办的核对](条文补录14075.lean#L146) · [第 31 条 · 机构身份与应办事项记录](条文补录14086.lean#L226) · [第 32 条 · 机构身份与应办事项记录](条文补录14086.lean#L244) · [第 33 条 · 前件与履行记录](条文补录14043.lean#L714) · [第 34 条 · 何时开始施行](条文补录14201.lean#L945) |
| [宁夏回族自治区实施《中华人民共和国标准化法》办法](原文/宁夏回族自治区实施《中华人民共和国标准化法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L209) · [第 2 条 · 适用语境与履行义务](条文补录14870.lean#L946) · [第 3 条 · 主语或事项与履行记录](条文补录14828.lean#L138) · [第 4 条 · 职责分工事项](条文补录14069.lean#L26) · [第 5 条 · 机构身份与应办事项记录](条文补录14847.lean#L748) · [第 6 条 · 工作措施与目标分列核对](条文补录14853.lean#L107) · [第 7 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L320) · [第 8 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L705) · [第 9 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L726) · [第 10 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L453) · [11](宁夏回族自治区实施《中华人民共和国标准化法》办法.lean#L11) · [12](宁夏回族自治区实施《中华人民共和国标准化法》办法.lean#L27) · [第 13 条 · 指定事件之后的办理记录](条文补录14832.lean#L74) · [第 14 条 · 转引依据与办理记录](条文补录14840.lean#L202) · [第 15 条 · 并列主体的行为义务](条文补录14856.lean#L86) · [第 16 条 · 完整前件与应办分支](条文补录14819.lean#L351) · [第 17 条 · 完整前件与应办分支](条文补录14819.lean#L368) · [第 18 条 · 义务限定核对·依据或标准](条文补录14858.lean#L54) · [第 19 条 · 主语或事项与履行记录](条文补录14828.lean#L156) · [第 20 条 · 适用语境与履行义务](条文补录14870.lean#L963) · [第 21 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L747) · [第 22 条 · 义务限定核对·依据或标准](条文补录14858.lean#L75) · [第 23 条 · 制度运行与推行核对](条文补录14841.lean#L86) · [第 24 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L768) · [第 25 条 · 履行时间限定核对](条文补录14805.lean#L10) · [第 26 条 · 完整前件与行权分支](条文补录14029.lean#L1388) · [第 27 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 28 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L479) · [第 29 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L789) · [第 30 条 · 责令事项及前提核对](条文补录14821.lean#L623) · [第 31 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L62) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 33 条 · 处分对象及认定核对](条文补录14821.lean#L641) · [第 34 条 · 何时开始施行](条文补录14201.lean#L959) |
| [宁夏回族自治区实施《中华人民共和国残疾人保障法》办法](原文/宁夏回族自治区实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91) | 46 | [第 1 条 · 制定目的中多项目标核对](条文补录14044.lean#L731) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L401) · [第 3 条 · 机构身份与应办事项记录](条文补录14086.lean#L262) · [第 4 条 · 机构身份与应办事项记录](条文补录14086.lean#L280) · [第 5 条 · 明文权利的行使记录](条文补录19201.lean#L96) · [第 6 条 · 公开、自愿或无偿等行为限定](条文补录36401.lean#L48) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L827) · [第 8 条 · 两项措施逐项核对](条文补录14853.lean#L126) · [第 9 条 · 适用语境与履行义务](条文补录14122.lean#L504) · [第 10 条 · 适用语境与履行义务](条文补录14122.lean#L521) · [第 11 条 · 机构身份与应办事项记录](条文补录14086.lean#L298) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L587) · [第 13 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L411) · [第 14 条 · 机构身份与应办事项记录](条文补录14086.lean#L316) · [第 15 条 · 机构身份与应办事项记录](条文补录14086.lean#L334) · [第 16 条 · 机构身份与应办事项记录](条文补录14086.lean#L352) · [第 17 条 · 主语或事项与履行记录](条文补录14043.lean#L732) · [第 18 条 · 指定主体实际经办的核对](条文补录14075.lean#L163) · [19](宁夏回族自治区实施《中华人民共和国残疾人保障法》办法.lean#L11) · [第 20 条 · 适用语境与履行义务](条文补录14122.lean#L538) · [第 21 条 · 适用语境与履行义务](条文补录14122.lean#L555) · [22](宁夏回族自治区实施《中华人民共和国残疾人保障法》办法.lean#L35) · [第 23 条 · 机构身份与应办事项记录](条文补录14086.lean#L370) · [第 24 条 · 两项措施逐项核对](条文补录14100.lean#L962) · [第 25 条 · 指定主体实际经办的核对](条文补录14075.lean#L180) · [第 26 条 · 同句分段核对义务与义务](条文补录14095.lean#L1524) · [第 27 条 · 机构身份与应办事项记录](条文补录14086.lean#L388) · [第 28 条 · 适用语境与履行义务](条文补录14122.lean#L572) · [第 29 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L480) · [第 30 条 · 义务履行逐份记录核对](条文补录14112.lean#L120) · [第 31 条 · 机构身份与应办事项记录](条文补录14086.lean#L406) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 33 条 · 适用语境与选择办理](条文补录14122.lean#L589) · [第 34 条 · 农村义务性筹资筹劳费用豁免](条文补录36901.lean#L7) · [第 35 条 · 指定主体实际经办的核对](条文补录14075.lean#L197) · [第 36 条 · 可选行为及其限定核对](条文补录14109.lean#L380) · [第 37 条 · 适用语境与履行义务](条文补录14122.lean#L606) · [第 38 条 · 机构身份与应办事项记录](条文补录14086.lean#L424) · [第 39 条 · 机构身份与应办事项记录](条文补录14086.lean#L442) · [第 40 条 · 机构身份与应办事项记录](条文补录14086.lean#L460) · [第 41 条 · 机构身份与应办事项记录](条文补录14086.lean#L478) · [第 42 条 · 处理依据转引核对](条文补录14032.lean#L137) · [第 43 条 · 处分对象与直接责任核对](条文补录14038.lean#L75) · [第 44 条 · 后续条件和初始情形分开核对](条文补录14028.lean#L498) · [第 45 条 · 程度条件与前段情形分开核对](条文补录14028.lean#L516) · [第 46 条 · 何时开始施行](条文补录14201.lean#L976) |
| [宁夏回族自治区实施《中华人民共和国水土保持法》办法](原文/宁夏回族自治区实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be) | 26 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L114) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L416) · [第 3 条 · 机构身份与职责记录](条文补录14086.lean#L496) · [第 4 条 · 机构身份与应办事项记录](条文补录14086.lean#L514) · [第 5 条 · 机构身份与应办事项记录](条文补录14086.lean#L532) · [第 6 条 · 机构身份与应办事项记录](条文补录14086.lean#L550) · [7](宁夏回族自治区实施《中华人民共和国水土保持法》办法.lean#L11) · [第 8 条 · 同句分段核对义务与禁止](条文补录14095.lean#L1542) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L709) · [第 10 条 · 单独分句中的禁止行为](条文补录16401.lean#L371) · [第 11 条 · 适用语境与履行义务](条文补录14122.lean#L623) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 13 条 · 机构身份与应办事项记录](条文补录14086.lean#L568) · [第 14 条 · 主语或事项与履行记录](条文补录14043.lean#L750) · [第 15 条 · 同一记录办理事项核对](条文补录14006.lean#L91) · [第 16 条 · 机构身份与应办事项记录](条文补录14086.lean#L586) · [第 17 条 · 指定事件之后的办理记录](条文补录14049.lean#L490) · [18](宁夏回族自治区实施《中华人民共和国水土保持法》办法.lean#L26) · [第 19 条 · 适用语境与选择办理](条文补录14122.lean#L640) · [第 20 条 · 可选委托记录](条文补录14093.lean#L164) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L497) · [第 22 条 · 责令事项及前提核对](条文补录14032.lean#L155) · [第 23 条 · 责令事项及前提核对](条文补录14032.lean#L173) · [第 24 条 · 处理依据转引核对](条文补录14032.lean#L191) · [第 25 条 · 处分对象及认定核对](条文补录14032.lean#L209) · [第 26 条 · 何时开始施行](条文补录14201.lean#L990) |
| [宁夏回族自治区实施《中华人民共和国水法》办法](原文/宁夏回族自治区实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a) | 56 | [第 1 条 · 制定目的与本地前提核对](条文补录14044.lean#L749) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L431) · [第 3 条 · 制度实行的事项与前提](条文补录25201.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L895) · [第 5 条 · 机构身份与应办事项记录](条文补录14086.lean#L604) · [第 6 条 · 机构身份与应办事项记录](条文补录14086.lean#L622) · [第 7 条 · 并列主体义务核对](条文补录14107.lean#L11) · [第 8 条 · 明列经办方与办理记录](条文补录14001.lean#L192) · [第 9 条 · 指定主体实际经办的核对](条文补录14075.lean#L214) · [第 10 条 · 按分工核对各方职责与具体任务](条文补录14040.lean#L27) · [第 11 条 · 适用语境与履行义务](条文补录14122.lean#L657) · [第 12 条 · 报请批准或通过与结果记录](条文补录14115.lean#L64) · [第 13 条 · 同句分段核对义务与义务](条文补录14095.lean#L1560) · [第 14 条 · 本级或同级预算列入核对](条文补录14019.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14122.lean#L674) · [第 16 条 · 义务中的两项关联记录](条文补录14061.lean#L29) · [第 17 条 · 适用语境与履行义务](条文补录14122.lean#L691) · [第 18 条 · 并列工作原则逐项记录](条文补录14104.lean#L97) · [第 19 条 · 主语或事项与履行记录](条文补录14043.lean#L768) · [第 20 条 · 完整前件与应办分支](条文补录14029.lean#L1405) · [21](宁夏回族自治区实施《中华人民共和国水法》办法.lean#L11) · [第 22 条 · 同一义务下的连续要求记录](条文补录14003.lean#L912) · [第 23 条 · 适用语境与履行义务](条文补录14122.lean#L708) · [第 24 条 · 适用语境与履行义务](条文补录14122.lean#L725) · [第 25 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L726) · [第 26 条 · 逐项要求的履行记录](条文补录14045.lean#L862) · [第 27 条 · 指定事件之后的办理记录](条文补录14049.lean#L506) · [第 28 条 · 完整前件与应办分支](条文补录14029.lean#L1422) · [第 29 条 · 主语或事项与履行记录](条文补录14043.lean#L786) · [第 30 条 · 同句分段核对义务与义务](条文补录14095.lean#L1578) · [第 31 条 · 指定事件之后的办理记录](条文补录14049.lean#L522) · [第 32 条 · 机构身份与应办事项记录](条文补录14086.lean#L640) · [第 33 条 · 明列经办方与办理记录](条文补录14001.lean#L207) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L844) · [第 35 条 · 完整前件与应办分支](条文补录14029.lean#L1439) · [第 36 条 · 指定主体实际经办的核对](条文补录14075.lean#L231) · [第 37 条 · 适用语境与履行义务](条文补录14122.lean#L742) · [第 38 条 · 送交审议或审核与办理记录](条文补录14115.lean#L81) · [第 39 条 · 指定主体实际经办的核对](条文补录14075.lean#L248) · [第 40 条 · 同一义务下的连续要求记录](条文补录14003.lean#L929) · [第 41 条 · 完整前件与禁止分支](条文补录14819.lean#L385) · [第 42 条 · 适用语境与履行义务](条文补录14122.lean#L759) · [第 43 条 · 机构身份与应办事项记录](条文补录14086.lean#L658) · [第 44 条 · 机构身份与应办事项记录](条文补录14086.lean#L676) · [第 45 条 · 机构身份与应办事项记录](条文补录14086.lean#L694) · [第 46 条 · 机构身份与应办事项记录](条文补录14086.lean#L712) · [47](宁夏回族自治区实施《中华人民共和国水法》办法.lean#L31) · [第 48 条 · 工作措施与目标分列核对](条文补录14100.lean#L981) · [第 49 条 · 机构身份与应办事项记录](条文补录14086.lean#L730) · [第 50 条 · 机构身份与应办事项记录](条文补录14086.lean#L748) · [第 51 条 · 处理依据转引核对](条文补录14032.lean#L227) · [第 52 条 · 列举行为择一核对](条文补录14010.lean#L165) · [第 53 条 · 刑事责任分支](条文补录14116.lean#L234) · [第 54 条 · 列举行为择一核对](条文补录14010.lean#L179) · [第 55 条 · 条件许可行为](条文补录14099.lean#L64) · [第 56 条 · 何时开始施行](条文补录14201.lean#L1004) |
| [宁夏回族自治区实施《中华人民共和国消防法》办法](原文/宁夏回族自治区实施《中华人民共和国消防法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076) | 41 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 4 条 · 地方活动日的日期和历法](条文补录31101.lean#L22) · [5](宁夏回族自治区实施《中华人民共和国消防法》办法.lean#L11) · [第 6 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L74) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L861) · [第 8 条 · 前件合读与履行义务](条文补录15302.lean#L623) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L641) · [第 10 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 11 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [12](宁夏回族自治区实施《中华人民共和国消防法》办法.lean#L27) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L338) · [第 15 条 · 完整前件与禁止分支](条文补录14401.lean#L11) · [第 16 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L121) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L677) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L356) · [第 19 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L878) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L389) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L317) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L895) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L695) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L407) · [第 28 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L470) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L912) · [第 31 条 · 机构身份与应办事项记录](条文补录14405.lean#L28) · [第 32 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L130) · [第 33 条 · 单独分句中的禁止行为](条文补录16401.lean#L425) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L929) · [第 35 条 · 刑事责任分支](条文补录14407.lean#L39) · [第 36 条 · 刑事责任分支](条文补录14407.lean#L52) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L515) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L314) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L147) · [第 40 条 · 完整前件与可选分支](条文补录14401.lean#L28) · [第 41 条 · 何时开始施行](条文补录14403.lean#L42) |
| [宁夏回族自治区实施《中华人民共和国矿山安全法》办法](原文/宁夏回族自治区实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588) | 47 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L131) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 3 条 · 适用语境与履行义务](条文补录14122.lean#L776) · [第 4 条 · 转引依据与办理记录](条文补录14065.lean#L794) · [第 5 条 · 正向行为及其限定核对](条文补录14109.lean#L396) · [第 6 条 · 地方制度与区域适用事项](条文补录41401.lean#L228) · [第 7 条 · 完整前件与禁止分支](条文补录14029.lean#L1456) · [第 8 条 · 适用语境与履行义务](条文补录14122.lean#L793) · [第 9 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L164) · [第 10 条 · 前件合读与履行义务](条文补录15302.lean#L713) · [第 11 条 · 转引依据与办理记录](条文补录14065.lean#L810) · [第 12 条 · 地方制度与区域适用事项](条文补录41401.lean#L245) · [第 13 条 · 适用语境与履行义务](条文补录14122.lean#L810) · [第 14 条 · 适用语境与履行义务](条文补录14122.lean#L827) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [第 16 条 · 适用语境与履行义务](条文补录14122.lean#L844) · [第 17 条 · 适用语境与履行义务](条文补录14122.lean#L861) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 19 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L101) · [第 20 条 · 同句分段核对义务与义务](条文补录14095.lean#L1596) · [第 21 条 · 分项核对（规程适用）](条文补录47101.lean#L7) · [第 22 条 · 条文明列的对象与对应事项](条文补录46401.lean#L92) · [第 23 条 · 机构身份与应办事项记录](条文补录14086.lean#L766) · [第 24 条 · 机构身份与应办事项记录](条文补录14086.lean#L784) · [第 25 条 · 适用语境与履行义务](条文补录14122.lean#L878) · [第 26 条 · 完整前件与禁止分支](条文补录14029.lean#L1473) · [第 27 条 · 分期最低次数核对](条文补录14072.lean#L11) · [第 28 条 · 适用语境与履行义务](条文补录14122.lean#L895) · [第 29 条 · 周期办理](条文补录14105.lean#L78) · [第 30 条 · 明示并列义务同案核对](条文补录14062.lean#L43) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L731) · [32](宁夏回族自治区实施《中华人民共和国矿山安全法》办法.lean#L11) · [第 33 条 · 机构身份与应办事项记录](条文补录14086.lean#L802) · [第 34 条 · 地方制度与区域适用事项](条文补录41401.lean#L262) · [第 35 条 · 适用语境与行使权利](条文补录14122.lean#L912) · [第 36 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L81) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L946) · [第 38 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L749) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L487) · [第 41 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L374) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L222) · [第 43 条 · 责令事项及前提核对](条文补录14032.lean#L245) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 45 条 · 处分对象及认定核对](条文补录14032.lean#L263) · [46](宁夏回族自治区实施《中华人民共和国矿山安全法》办法.lean#L31) · [第 47 条 · 何时开始施行](条文补录14201.lean#L1018) |
| [宁夏回族自治区实施《中华人民共和国红十字会法》办法](原文/宁夏回族自治区实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565) | 24 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L148) · [第 2 条 · 完整前件与可选分支](条文补录14029.lean#L1490) · [第 3 条 · 主语或事项与履行记录](条文补录14043.lean#L804) · [第 4 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L33) · [第 5 条 · 适用语境与履行义务](条文补录14122.lean#L929) · [第 6 条 · 机构身份与应办事项记录](条文补录14086.lean#L820) · [第 7 条 · 适用语境与履行义务](条文补录14122.lean#L946) · [第 8 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L392) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L410) · [第 10 条 · 组织和机构的层级门槛](条文补录36302.lean#L11) · [第 11 条 · 机构身份与应办事项记录](条文补录14086.lean#L838) · [第 12 条 · 机构身份与应办事项记录](条文补录14086.lean#L856) · [第 13 条 · 机构身份与应办事项记录](条文补录14086.lean#L874) · [第 14 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 15 条 · 适用语境与选择办理](条文补录14122.lean#L963) · [16](宁夏回族自治区实施《中华人民共和国红十字会法》办法.lean#L11) · [第 17 条 · 适用语境与禁止行为](条文补录14122.lean#L980) · [第 18 条 · 机构身份与应办事项记录](条文补录14086.lean#L892) · [19](宁夏回族自治区实施《中华人民共和国红十字会法》办法.lean#L27) · [第 20 条 · 禁止行为与对象同案核对](条文补录14109.lean#L412) · [第 21 条 · 适用语境与履行义务](条文补录14122.lean#L997) · [第 22 条 · 适用语境与禁止行为](条文补录14122.lean#L1014) · [第 23 条 · 处理依据转引核对](条文补录14032.lean#L281) · [第 24 条 · 何时开始施行](条文补录14201.lean#L1032) |
| [宁夏回族自治区实施《中华人民共和国节约能源法》办法](原文/宁夏回族自治区实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b) | 56 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L767) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L446) · [第 3 条 · 制度运行与推行核对](条文补录14067.lean#L161) · [第 4 条 · 机构身份与应办事项记录](条文补录14086.lean#L910) · [第 5 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 6 条 · 同一义务下的连续要求记录](条文补录14003.lean#L946) · [第 7 条 · 适用语境与履行义务](条文补录14122.lean#L1031) · [第 8 条 · 触发事实下的义务记录](条文补录14048.lean#L183) · [第 9 条 · 适用语境与履行义务](条文补录14122.lean#L1048) · [第 10 条 · 机构身份与应办事项记录](条文补录14086.lean#L928) · [第 11 条 · 列举禁令的行为命中](条文补录14045.lean#L879) · [第 12 条 · 机构身份与应办事项记录](条文补录14086.lean#L946) · [第 13 条 · 机构身份与应办事项记录](条文补录14086.lean#L964) · [第 14 条 · 同句分段核对义务与义务](条文补录14095.lean#L1614) · [第 15 条 · 适用语境与履行义务](条文补录14122.lean#L1065) · [第 16 条 · 工作措施与目标分列核对](条文补录14100.lean#L1000) · [第 17 条 · 完整前件与应办分支](条文补录14029.lean#L1507) · [第 18 条 · 适用语境与履行义务](条文补录14122.lean#L1082) · [第 19 条 · 机构身份与应办事项记录](条文补录14086.lean#L982) · [第 20 条 · 机构身份与应办事项记录](条文补录14086.lean#L1000) · [第 21 条 · 明示并列义务同案核对](条文补录14062.lean#L59) · [第 22 条 · 机构身份与应办事项记录](条文补录14086.lean#L1018) · [第 23 条 · 适用语境与履行义务](条文补录14122.lean#L1099) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L767) · [第 25 条 · 机构身份与应办事项记录](条文补录14086.lean#L1036) · [第 26 条 · 主语或事项与履行记录](条文补录14043.lean#L822) · [27](宁夏回族自治区实施《中华人民共和国节约能源法》办法.lean#L11) · [第 28 条 · 机构身份与应办事项记录](条文补录14086.lean#L1054) · [第 29 条 · 机构身份与应办事项记录](条文补录14086.lean#L1072) · [第 30 条 · 列举禁令的行为命中](条文补录14045.lean#L896) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L785) · [第 32 条 · 机构身份与应办事项记录](条文补录14086.lean#L1090) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 34 条 · 并列主体的行为义务](条文补录14106.lean#L176) · [第 35 条 · 单项政策用词核对](条文补录14103.lean#L67) · [第 36 条 · 适用语境与履行义务](条文补录14122.lean#L1116) · [第 37 条 · 适用语境与履行义务](条文补录14122.lean#L1133) · [第 38 条 · 同一义务下的连续要求记录](条文补录14003.lean#L963) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L332) · [第 40 条 · 机构身份与应办事项记录](条文补录14086.lean#L1108) · [第 41 条 · 指定主体实际经办的核对](条文补录14075.lean#L265) · [第 42 条 · 按项核对政策支持](条文补录14057.lean#L267) · [第 43 条 · 工作措施与目标分列核对](条文补录14100.lean#L1019) · [第 44 条 · 机构身份与应办事项记录](条文补录14086.lean#L1126) · [第 45 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L533) · [第 46 条 · 责令事项及前提核对](条文补录14032.lean#L299) · [第 47 条 · 责令事项及前提核对](条文补录14032.lean#L317) · [第 48 条 · 明列经办方与办理记录](条文补录14001.lean#L222) · [第 49 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L504) · [第 50 条 · 责令事项及前提核对](条文补录14032.lean#L335) · [51](宁夏回族自治区实施《中华人民共和国节约能源法》办法.lean#L34) · [第 52 条 · 列举情形择一核对](条文补录14010.lean#L193) · [第 53 条 · 处分对象及认定核对](条文补录14032.lean#L353) · [第 54 条 · 处分对象及认定核对](条文补录14032.lean#L371) · [第 55 条 · 触发事实下的可选路径记录](条文补录14048.lean#L200) · [第 56 条 · 何时开始施行](条文补录14201.lean#L1046) |
| [宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定](原文/宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a7559637ce) | 32 | [第 1 条 · 前件合读与履行义务](条文补录15302.lean#L803) · [第 2 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L839) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L760) · [第 5 条 · 完整引文语境下的履行义务](条文补录17801.lean#L173) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L875) · [第 8 条 · 前件合读与履行义务](条文补录15302.lean#L893) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L911) · [第 10 条 · 前件合读与履行义务](条文补录15302.lean#L929) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L947) · [第 12 条 · 前件合读与选择办理](条文补录15302.lean#L965) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L983) · [14](宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定.lean#L11) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L1001) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [18](宁夏回族自治区实施《中华人民共和国退役军人保障法》若干规定.lean#L29) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L1019) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L1037) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L1055) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L1073) · [第 23 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L1091) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L1109) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L1127) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L1145) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L1163) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L1181) · [第 31 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L551) · [第 32 条 · 何时开始施行](条文补录18101.lean#L62) |
| [宁夏回族自治区实施《中华人民共和国集会游行示威法》办法](原文/宁夏回族自治区实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L785) · [第 2 条 · 适用语境与履行义务](条文补录14122.lean#L1150) · [第 3 条 · 限定方式与履行义务](条文补录14122.lean#L1167) · [第 4 条 · 参照事件与行动次序核对](条文补录14079.lean#L56) · [第 5 条 · 上一级机关与直接上级的匹配](条文补录30401.lean#L99) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 7 条 · 主语或事项与履行记录](条文补录14043.lean#L840) · [8](宁夏回族自治区实施《中华人民共和国集会游行示威法》办法.lean#L11) · [第 9 条 · 完整前件与应办分支](条文补录14029.lean#L1524) · [10](宁夏回族自治区实施《中华人民共和国集会游行示威法》办法.lean#L30) · [第 11 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L1632) · [第 12 条 · 择一事由的触发](条文补录14045.lean#L913) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 14 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L54) · [第 15 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L66) · [第 16 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L777) · [第 17 条 · 整句前提与禁止行为](条文补录27101.lean#L11) · [第 18 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L794) · [第 20 条 · 追责前提及认定核对](条文补录14032.lean#L389) · [第 21 条 · 完整前件与适用依据分支](条文补录14029.lean#L1541) · [第 22 条 · 指定主体实际经办的核对](条文补录14075.lean#L282) · [第 23 条 · 何时开始施行](条文补录14201.lean#L1060) |
| [宁夏回族自治区实施宪法宣誓制度办法](原文/宁夏回族自治区实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b78b4fdb37e1) | 11 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L803) · [第 2 条 · 办理场合与履行记录](条文补录14043.lean#L858) · [第 3 条 · 地方宣誓条款的承诺次序](条文补录32502.lean#L8) · [第 4 条 · 指定事件之后的办理记录](条文补录14049.lean#L538) · [第 5 条 · 指定主体实际经办的核对](条文补录14075.lean#L299) · [第 6 条 · 指定主体实际经办的核对](条文补录14075.lean#L316) · [第 7 条 · 指定主体实际经办的核对](条文补录14075.lean#L333) · [8](宁夏回族自治区实施宪法宣誓制度办法.lean#L11) · [9](宁夏回族自治区实施宪法宣誓制度办法.lean#L27) · [第 10 条 · 转引依据与办理记录](条文补录14065.lean#L826) · [第 11 条 · 何时开始施行](条文补录14201.lean#L1077) |
| [宁夏回族自治区审计监督条例](原文/宁夏回族自治区审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L821) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L461) · [第 3 条 · 指定主体实际经办的核对](条文补录14075.lean#L350) · [第 4 条 · 义务和义务分句分别核对](条文补录14130.lean#L252) · [第 5 条 · 机构身份与应办事项记录](条文补录14086.lean#L1144) · [第 6 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 7 条 · 明示办理依据和办理记录](条文补录14016.lean#L114) · [第 8 条 · 适用语境与履行义务](条文补录14122.lean#L1184) · [第 9 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L117) · [10](宁夏回族自治区审计监督条例.lean#L11) · [第 11 条 · 完整前件与禁止分支](条文补录14029.lean#L1558) · [第 12 条 · 主语或事项与履行记录](条文补录14043.lean#L876) · [第 13 条 · 适用语境与履行义务](条文补录14122.lean#L1201) · [第 14 条 · 完整前件与应办分支](条文补录14029.lean#L1575) · [第 15 条 · 两项禁止](条文补录14018.lean#L66) · [第 16 条 · 完整引文语境下的履行义务](条文补录17801.lean#L191) · [第 17 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 18 条 · 指定主体实际经办的核对](条文补录14075.lean#L367) · [第 19 条 · 指定主体实际经办的核对](条文补录14075.lean#L384) · [第 20 条 · 可选行为记录](条文补录14093.lean#L183) · [第 21 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L95) · [第 22 条 · 指定主体实际经办的核对](条文补录14075.lean#L401) · [第 23 条 · 转引依据与办理记录](条文补录14065.lean#L842) · [第 24 条 · 首项明确行为的行使权利](条文补录18401.lean#L351) · [第 25 条 · 同句分段核对义务与义务](条文补录14095.lean#L1650) · [第 26 条 · 追责前提及认定核对](条文补录14032.lean#L407) · [第 27 条 · 机构身份与权利行使记录](条文补录14086.lean#L1162) · [第 28 条 · 同句分段核对权利与权利](条文补录14095.lean#L1668) · [第 29 条 · 适用语境与行使权利](条文补录14122.lean#L1218) · [第 30 条 · 逐项禁止与行为发生核对](条文补录14078.lean#L125) · [第 31 条 · 单项禁止记录核对](条文补录14015.lean#L92) · [第 32 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L12) · [第 33 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L1686) · [34](宁夏回族自治区审计监督条例.lean#L28) · [第 35 条 · 参照事件与行动次序核对](条文补录14079.lean#L71) · [第 36 条 · 机构身份与应办事项记录](条文补录14086.lean#L1180) · [第 37 条 · 机构身份与应办事项记录](条文补录14086.lean#L1198) · [第 38 条 · 条件许可行为](条文补录14099.lean#L77) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 40 条 · 按项核对办理要求](条文补录14057.lean#L284) · [第 41 条 · 处理依据转引核对](条文补录14032.lean#L425) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L350) · [第 43 条 · 转引依据与办理记录](条文补录14065.lean#L858) · [第 44 条 · 追责前提及认定核对](条文补录14032.lean#L443) · [第 45 条 · 机构身份与应办事项记录](条文补录14086.lean#L1216) · [第 46 条 · 完整前件与可选分支](条文补录14029.lean#L1592) · [第 47 条 · 刑事责任分支](条文补录14116.lean#L247) · [第 48 条 · 处分对象及认定核对](条文补录14032.lean#L461) · [第 49 条 · 何时开始施行](条文补录14201.lean#L1094) |
| [宁夏回族自治区家庭服务业条例](原文/宁夏回族自治区家庭服务业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L839) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L476) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L192) · [第 4 条 · 适用语境与履行义务](条文补录14122.lean#L1235) · [第 5 条 · 同一义务下的连续要求记录](条文补录14003.lean#L980) · [第 6 条 · 层级职责核对](条文补录14054.lean#L43) · [第 7 条 · 机构身份与职责记录](条文补录14086.lean#L1234) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L963) · [第 9 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L210) · [第 10 条 · 遵照依据核对](条文补录14017.lean#L38) · [第 11 条 · 机构身份与应办事项记录](条文补录14086.lean#L1252) · [第 12 条 · 机构身份与应办事项记录](条文补录14086.lean#L1270) · [第 13 条 · 机构身份与应办事项记录](条文补录14086.lean#L1288) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L1199) · [15](宁夏回族自治区家庭服务业条例.lean#L11) · [第 16 条 · 列举事项的分项归属](条文补录14045.lean#L930) · [第 17 条 · 机构身份与应办事项记录](条文补录14086.lean#L1306) · [第 18 条 · 机构身份与应办事项记录](条文补录14086.lean#L1324) · [19](宁夏回族自治区家庭服务业条例.lean#L27) · [第 20 条 · 择一事由的触发](条文补录14045.lean#L947) · [第 21 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L43) · [第 22 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L84) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 24 条 · 逐项要求的履行记录](条文补录14045.lean#L964) · [第 25 条 · 正向行为及其限定核对](条文补录14109.lean#L428) · [第 26 条 · 完整前件与应办分支](条文补录14029.lean#L1609) · [第 27 条 · 择一事由的触发](条文补录14045.lean#L981) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L1217) · [第 29 条 · 适用语境与行使权利](条文补录14122.lean#L1252) · [第 30 条 · 转引依据与办理记录](条文补录14065.lean#L874) · [第 31 条 · 择一事由的触发](条文补录14045.lean#L998) · [第 32 条 · 择一事由的触发](条文补录14045.lean#L1015) · [第 33 条 · 完整前件与应办分支](条文补录14029.lean#L1626) · [第 34 条 · 完整前件与应办分支](条文补录14029.lean#L1643) · [第 35 条 · 机构身份与应办事项记录](条文补录14086.lean#L1342) · [第 36 条 · 机构身份与应办事项记录](条文补录14086.lean#L1360) · [第 37 条 · 机构身份与应办事项记录](条文补录14086.lean#L1378) · [第 38 条 · 机构身份与应办事项记录](条文补录14086.lean#L1396) · [第 39 条 · 列举事项的分项归属](条文补录14045.lean#L1032) · [第 40 条 · 机构身份与应办事项记录](条文补录14086.lean#L1414) · [第 41 条 · 处理依据转引核对](条文补录14032.lean#L479) · [第 42 条 · 追责前提及认定核对](条文补录14032.lean#L497) · [第 43 条 · 赔偿和致损归属核对](条文补录14032.lean#L515) · [第 44 条 · 办理事项与权限核对](条文补录14068.lean#L66) · [第 45 条 · 赔偿和致损归属核对](条文补录14032.lean#L533) · [第 46 条 · 处分对象及认定核对](条文补录14032.lean#L551) · [第 47 条 · 可选办理方式](条文补录14039.lean#L40) · [第 48 条 · 何时开始施行](条文补录14201.lean#L1108) |
| [宁夏回族自治区岩画保护条例](原文/宁夏回族自治区岩画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0) | 33 | [第 1 条 · 制定目的与明列依据核对](条文补录14044.lean#L857) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L491) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L228) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L997) · [第 5 条 · 指定主体实际经办的核对](条文补录14075.lean#L418) · [第 6 条 · 并列主体义务核对](条文补录14107.lean#L25) · [第 7 条 · 机构身份与应办事项记录](条文补录14086.lean#L1432) · [第 8 条 · 备选经办方的同案记录](条文补录14001.lean#L237) · [第 9 条 · 机构身份与应办事项记录](条文补录14086.lean#L1450) · [第 10 条 · 机构身份与可选事项记录](条文补录14086.lean#L1468) · [第 11 条 · 并列工作原则逐项记录](条文补录14104.lean#L114) · [第 12 条 · 适用语境与禁止行为](条文补录14122.lean#L1269) · [第 13 条 · 同句分段核对义务与义务](条文补录14095.lean#L1704) · [第 14 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L534) · [第 15 条 · 机构身份与可选事项记录](条文补录14086.lean#L1486) · [第 16 条 · 机构身份与应办事项记录](条文补录14086.lean#L1504) · [第 17 条 · 完整前件与应办分支](条文补录14029.lean#L1660) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1235) · [第 19 条 · 列举禁令的行为命中](条文补录14045.lean#L1049) · [第 20 条 · 条文明列的对象与对应事项](条文补录46401.lean#L109) · [第 21 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1722) · [第 22 条 · 完整前件与应办分支](条文补录14029.lean#L1677) · [23](宁夏回族自治区岩画保护条例.lean#L11) · [第 24 条 · 正向行为及其限定核对](条文补录14109.lean#L444) · [第 25 条 · 完整前件与应办分支](条文补录14819.lean#L402) · [第 26 条 · 指定主体实际经办的核对](条文补录14075.lean#L435) · [27](宁夏回族自治区岩画保护条例.lean#L32) · [第 28 条 · 转引依据与办理记录](条文补录14065.lean#L890) · [第 29 条 · 同句分段核对义务与禁止](条文补录14095.lean#L1740) · [第 30 条 · 处罚条件及认定核对](条文补录14032.lean#L569) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L569) · [第 32 条 · 处分对象及认定核对](条文补录14032.lean#L587) · [第 33 条 · 何时开始施行](条文补录14201.lean#L1122) |
| [宁夏回族自治区市容环境卫生管理条例](原文/宁夏回族自治区市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L227) · [第 2 条 · 直接适用与事项核对](条文补录14807.lean#L11) · [第 3 条 · 机构身份与应办事项记录](条文补录14847.lean#L766) · [第 4 条 · 指定主体实际经办的核对](条文补录14844.lean#L282) · [第 5 条 · 机构身份与应办事项记录](条文补录14847.lean#L784) · [第 6 条 · 两项措施逐项核对](条文补录14853.lean#L145) · [第 7 条 · 明列经办方与办理记录](条文补录14802.lean#L72) · [第 8 条 · 市容环境卫生活动周](条文补录38402.lean#L6) · [第 9 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L246) · [第 10 条 · 机构身份与应办事项记录](条文补录14847.lean#L802) · [第 11 条 · 同一义务下的连续要求记录](条文补录14804.lean#L113) · [第 12 条 · 适用语境与履行义务](条文补录14870.lean#L980) · [第 13 条 · 主语或事项与履行记录](条文补录14828.lean#L174) · [第 14 条 · 适用语境与履行义务](条文补录14122.lean#L1286) · [第 15 条 · 机构身份与应办事项记录](条文补录14847.lean#L820) · [第 16 条 · 制度运行与推行核对](条文补录14841.lean#L101) · [第 17 条 · 指定主体实际经办的核对](条文补录14844.lean#L299) · [第 18 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L810) · [第 19 条 · 同句分段核对义务与义务](条文补录14849.lean#L264) · [第 20 条 · 主语或事项与履行记录](条文补录14828.lean#L192) · [第 21 条 · 义务和义务分句分别核对](条文补录14873.lean#L108) · [第 22 条 · 并列主体的行为义务](条文补录14106.lean#L191) · [23](宁夏回族自治区市容环境卫生管理条例.lean#L11) · [第 24 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L101) · [第 25 条 · 同句分段核对义务与义务](条文补录14849.lean#L282) · [第 26 条 · 主语或事项与履行记录](条文补录14828.lean#L210) · [第 27 条 · 多项原则分项复核](条文补录14055.lean#L41) · [28](宁夏回族自治区市容环境卫生管理条例.lean#L29) · [第 29 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L831) · [第 30 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L852) · [第 31 条 · 并列主体的禁止行为](条文补录14856.lean#L101) · [第 32 条 · 适用语境与履行义务](条文补录14870.lean#L997) · [第 33 条 · 禁止事项明示除外核对](条文补录14051.lean#L11) · [第 34 条 · 制度运行与推行核对](条文补录14841.lean#L116) · [第 35 条 · 机构身份与应办事项记录](条文补录14847.lean#L838) · [第 36 条 · 机构身份与应办事项记录](条文补录14847.lean#L856) · [第 37 条 · 同句分段核对禁止与禁止](条文补录14095.lean#L1758) · [第 38 条 · 机构身份与应办事项记录](条文补录14086.lean#L1522) · [第 39 条 · 同一记录办理事项核对](条文补录14806.lean#L27) · [第 40 条 · 主语或事项与履行记录](条文补录14828.lean#L228) · [第 41 条 · 首项核对列明范围](条文补录17501.lean#L243) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L980) · [第 43 条 · 责令事项及前提核对](条文补录14821.lean#L659) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 45 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 46 条 · 处理依据转引核对](条文补录14032.lean#L605) · [第 47 条 · 条件许可行为](条文补录14852.lean#L25) · [第 48 条 · 参照依据与可比性记录](条文补录14840.lean#L218) · [第 49 条 · 何时开始施行](条文补录14201.lean#L1136) |
| [宁夏回族自治区建筑管理条例](原文/宁夏回族自治区建筑管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674) | 67 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L875) · [第 2 条 · 完整前件与适用依据分支](条文补录14029.lean#L1694) · [第 3 条 · 指定主体实际经办的核对](条文补录14075.lean#L452) · [第 4 条 · 机构身份与应办事项记录](条文补录14086.lean#L1540) · [第 5 条 · 机构身份与应办事项记录](条文补录14086.lean#L1558) · [第 6 条 · 并列主体的禁止行为](条文补录14106.lean#L206) · [第 7 条 · 适用语境与履行义务](条文补录14122.lean#L1303) · [第 8 条 · 指定事件之后的办理记录](条文补录14049.lean#L554) · [第 9 条 · 适用语境与履行义务](条文补录14122.lean#L1320) · [第 10 条 · 指定主体实际经办的核对](条文补录14075.lean#L469) · [第 11 条 · 完整前件与适用依据分支](条文补录14030.lean#L11) · [第 12 条 · 机构身份与应办事项记录](条文补录14086.lean#L1576) · [13](宁夏回族自治区建筑管理条例.lean#L11) · [第 14 条 · 同句分段核对义务与义务](条文补录14095.lean#L1776) · [第 15 条 · 转引依据与办理记录](条文补录14065.lean#L906) · [第 16 条 · 逐项要求的履行记录](条文补录14045.lean#L1066) · [第 17 条 · 逐项要求的履行记录](条文补录14045.lean#L1083) · [第 18 条 · 分项程序中的适用步骤记录](条文补录14045.lean#L1100) · [第 19 条 · 机构身份与禁止事项记录](条文补录14086.lean#L1594) · [第 20 条 · 义务中的两项关联记录](条文补录14061.lean#L46) · [第 21 条 · 同句分段核对可选行为与可选行为](条文补录14095.lean#L1794) · [第 22 条 · 完整前件与禁止分支](条文补录14030.lean#L28) · [23](宁夏回族自治区建筑管理条例.lean#L51) · [第 24 条 · 直接禁止行为](条文补录14118.lean#L104) · [第 25 条 · 并列禁止记录核对](条文补录14015.lean#L112) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L443) · [第 27 条 · 完整前件与应办分支](条文补录14030.lean#L45) · [第 28 条 · 适用语境与履行义务](条文补录14122.lean#L1337) · [第 29 条 · 机构身份与禁止事项记录](条文补录14086.lean#L1612) · [第 30 条 · 机构身份与禁止事项记录](条文补录14086.lean#L1630) · [第 31 条 · 前件合读与选择办理](条文补录15302.lean#L1253) · [第 32 条 · 指定主体实际经办的核对](条文补录14075.lean#L486) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L997) · [第 34 条 · 机构身份与应办事项记录](条文补录14086.lean#L1648) · [第 35 条 · 机构身份与应办事项记录](条文补录14086.lean#L1666) · [第 36 条 · 适用语境与履行义务](条文补录14122.lean#L1354) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L1271) · [第 38 条 · 条件与规范方向核对](条文补录14047.lean#L86) · [第 39 条 · 同句分段核对义务与义务](条文补录14096.lean#L12) · [第 40 条 · 适用语境与履行义务](条文补录14122.lean#L1371) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 42 条 · 指定主体实际经办的核对](条文补录14075.lean#L503) · [第 43 条 · 正向行为及其限定核对](条文补录14109.lean#L460) · [第 44 条 · 机构身份与应办事项记录](条文补录14086.lean#L1684) · [第 45 条 · 前件合读与履行义务](条文补录15302.lean#L1289) · [第 46 条 · 主语或事项与履行记录](条文补录14043.lean#L894) · [第 47 条 · 适用语境与履行义务](条文补录14122.lean#L1388) · [第 48 条 · 机构身份与应办事项记录](条文补录14086.lean#L1702) · [第 49 条 · 同句分段核对禁止与义务](条文补录14096.lean#L30) · [第 50 条 · 转引依据与办理记录](条文补录14065.lean#L922) · [第 51 条 · 机构身份与应办事项记录](条文补录14086.lean#L1720) · [第 52 条 · 机构身份与应办事项记录](条文补录14086.lean#L1738) · [第 53 条 · 适用语境与履行义务](条文补录14122.lean#L1405) · [第 54 条 · 正向行为及其限定核对](条文补录14109.lean#L476) · [第 55 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L46) · [第 56 条 · 列举行为择一核对](条文补录14010.lean#L207) · [第 57 条 · 责令事项及前提核对](条文补录14032.lean#L623) · [第 58 条 · 前件合读与选择办理](条文补录15302.lean#L1307) · [第 59 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L587) · [第 60 条 · 刑事责任分支](条文补录14116.lean#L260) · [第 61 条 · 另有规定援引核对](条文补录14052.lean#L41) · [第 62 条 · 处分对象及认定核对](条文补录14032.lean#L641) · [第 63 条 · 赔偿和致损归属核对](条文补录14032.lean#L659) · [第 64 条 · 处分对象及认定核对](条文补录14032.lean#L677) · [第 65 条 · 责令改正事项核对](条文补录14035.lean#L116) · [第 66 条 · 排除适用与事项核对](条文补录14012.lean#L39) · [第 67 条 · 何时开始施行](条文补录14201.lean#L1150) |
| [宁夏回族自治区建设工程勘察设计管理条例](原文/宁夏回族自治区建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3) | 44 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 适用语境与履行义务](条文补录14870.lean#L1014) · [第 3 条 · 适用语境与履行义务](条文补录14870.lean#L1031) · [第 4 条 · 指定主体实际经办的核对](条文补录14844.lean#L316) · [第 5 条 · 适用语境与行使权利](条文补录14870.lean#L1048) · [第 6 条 · 适用语境与履行义务](条文补录14870.lean#L1065) · [第 7 条 · 送交审议或审核与办理记录](条文补录14865.lean#L13) · [8](宁夏回族自治区建设工程勘察设计管理条例.lean#L11) · [第 9 条 · 指定主体实际经办的核对](条文补录14075.lean#L520) · [第 10 条 · 转引依据与办理记录](条文补录14840.lean#L234) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L1325) · [第 12 条 · 指定主体实际经办的核对](条文补录14844.lean#L333) · [第 13 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L873) · [第 14 条 · 转引依据与办理记录](条文补录14840.lean#L250) · [第 15 条 · 适用语境与履行义务](条文补录14870.lean#L1082) · [16](宁夏回族自治区建设工程勘察设计管理条例.lean#L26) · [第 17 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L894) · [第 18 条 · 同句分段核对可选行为与可选行为](条文补录14849.lean#L300) · [第 19 条 · 同一义务下的连续要求记录](条文补录14804.lean#L130) · [第 20 条 · 机构身份与应办事项记录](条文补录14847.lean#L874) · [第 21 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L915) · [第 22 条 · 明示记载内容核对](条文补录14827.lean#L12) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [第 24 条 · 机构身份与应办事项记录](条文补录14086.lean#L1756) · [第 25 条 · 主语或事项与履行记录](条文补录14828.lean#L246) · [第 26 条 · 适用语境与禁止行为](条文补录14870.lean#L1099) · [第 27 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L79) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [第 29 条 · 适用语境与履行义务](条文补录14122.lean#L1422) · [第 30 条 · 机构身份与禁止事项记录](条文补录14847.lean#L892) · [第 31 条 · 机构身份与应办事项记录](条文补录14847.lean#L910) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L64) · [第 33 条 · 责令事项及前提核对](条文补录14821.lean#L677) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 35 条 · 损害赔偿的分支记录](条文补录19101.lean#L118) · [第 36 条 · 责令事项及前提核对](条文补录14821.lean#L695) · [第 37 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L605) · [第 38 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L936) · [第 39 条 · 责令事项及前提核对](条文补录14821.lean#L713) · [第 40 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 41 条 · 条件许可行为](条文补录14852.lean#L38) · [第 42 条 · 处分对象及认定核对](条文补录14821.lean#L731) · [第 43 条 · 独立分句的排除适用与事项核对](条文补录16801.lean#L151) · [第 44 条 · 何时开始施行](条文补录14201.lean#L1164) |
| [宁夏回族自治区建设工程造价管理条例](原文/宁夏回族自治区建设工程造价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e) | 43 | [第 1 条 · 制定目的与明列依据核对](条文补录14044.lean#L893) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L506) · [第 3 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L30) · [第 4 条 · 适用语境与履行义务](条文补录14122.lean#L1439) · [第 5 条 · 列举事项的分项归属](条文补录14045.lean#L1117) · [第 6 条 · 逐项要求的履行记录](条文补录14045.lean#L1134) · [第 7 条 · 机构身份与应办事项记录](条文补录14086.lean#L1774) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L1014) · [第 9 条 · 送交审议或审核与办理记录](条文补录14115.lean#L98) · [第 10 条 · 同句分段核对义务与义务](条文补录14096.lean#L48) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1014) · [第 12 条 · 适用语境与履行义务](条文补录14122.lean#L1456) · [第 13 条 · 适用语境与选择办理](条文补录14122.lean#L1473) · [第 14 条 · 完整前件与应办分支](条文补录14030.lean#L62) · [第 15 条 · 适用语境与履行义务](条文补录14122.lean#L1490) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L811) · [17](宁夏回族自治区建设工程造价管理条例.lean#L11) · [第 18 条 · 同句分段核对义务与禁止](条文补录14096.lean#L66) · [第 19 条 · 机构身份与应办事项记录](条文补录14086.lean#L1792) · [第 20 条 · 机构身份与应办事项记录](条文补录14087.lean#L10) · [第 21 条 · 同句分段核对义务与禁止](条文补录14096.lean#L84) · [第 22 条 · 适用语境与履行义务](条文补录14122.lean#L1507) · [第 23 条 · 主语或事项与履行记录](条文补录14043.lean#L912) · [24](宁夏回族自治区建设工程造价管理条例.lean#L31) · [第 25 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L102) · [第 26 条 · 同句分段核对义务与禁止](条文补录14096.lean#L120) · [第 27 条 · 正向行为及其限定核对](条文补录14109.lean#L492) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L209) · [第 29 条 · 列举禁令的行为命中](条文补录14045.lean#L1151) · [第 30 条 · 列举禁令的行为命中](条文补录14045.lean#L1168) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 32 条 · 机构身份与应办事项记录](条文补录14087.lean#L28) · [第 33 条 · 机构身份与应办事项记录](条文补录14087.lean#L46) · [第 34 条 · 履行时间限定核对](条文补录14005.lean#L26) · [第 35 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L102) · [第 36 条 · 责令事项及前提核对](条文补录14032.lean#L695) · [第 37 条 · 责令事项及前提核对](条文补录14032.lean#L713) · [第 38 条 · 责令事项及前提核对](条文补录14032.lean#L731) · [第 39 条 · 责令事项及前提核对](条文补录14032.lean#L749) · [第 40 条 · 责令事项及前提核对](条文补录14032.lean#L767) · [第 41 条 · 处分对象及认定核对](条文补录14032.lean#L785) · [第 42 条 · 条件许可行为](条文补录14099.lean#L90) · [第 43 条 · 何时开始施行](条文补录14201.lean#L1178) |
| [宁夏回族自治区开发区高质量发展促进条例](原文/宁夏回族自治区开发区高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L911) · [第 2 条 · 完整前件与适用依据分支](条文补录14030.lean#L79) · [第 3 条 · 并列工作原则逐项记录](条文补录14104.lean#L131) · [第 4 条 · 机构身份与应办事项记录](条文补录14087.lean#L64) · [第 5 条 · 分工和事项分别核对](条文补录14041.lean#L25) · [第 6 条 · 列举前两项归类核对](条文补录14053.lean#L164) · [7](宁夏回族自治区开发区高质量发展促进条例.lean#L11) · [第 8 条 · 明列经办方与办理记录](条文补录14001.lean#L252) · [第 9 条 · 可选行为记录](条文补录14093.lean#L202) · [第 10 条 · 机构身份与应办事项记录](条文补录14087.lean#L82) · [第 11 条 · 机构身份与应办事项记录](条文补录14087.lean#L100) · [第 12 条 · 工作措施与目标分列核对](条文补录14100.lean#L1038) · [第 13 条 · 机构身份与应办事项记录](条文补录14087.lean#L118) · [第 14 条 · 适用语境与履行义务](条文补录14122.lean#L1524) · [第 15 条 · 机构身份与应办事项记录](条文补录14087.lean#L136) · [第 16 条 · 机构身份与应办事项记录](条文补录14087.lean#L154) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L1031) · [第 18 条 · 完整前件与指定办理分支](条文补录14030.lean#L96) · [第 19 条 · 机构身份与应办事项记录](条文补录14087.lean#L172) · [第 20 条 · 机构身份与应办事项记录](条文补录14087.lean#L190) · [第 21 条 · 机构身份与应办事项记录](条文补录14087.lean#L208) · [第 22 条 · 机构身份与应办事项记录](条文补录14087.lean#L226) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1343) · [第 24 条 · 机构身份与应办事项记录](条文补录14087.lean#L244) · [第 25 条 · 机构身份与应办事项记录](条文补录14087.lean#L262) · [第 26 条 · 统筹职责核对](条文补录14098.lean#L39) · [第 27 条 · 机构身份与应办事项记录](条文补录14087.lean#L280) · [第 28 条 · 工作措施与目标分列核对](条文补录14100.lean#L1057) · [第 29 条 · 机构身份与应办事项记录](条文补录14087.lean#L298) · [第 30 条 · 机构身份与应办事项记录](条文补录14087.lean#L316) · [第 31 条 · 适用语境与履行义务](条文补录14122.lean#L1541) · [第 32 条 · 机构身份与应办事项记录](条文补录14087.lean#L334) · [第 33 条 · 工作措施与目标分列核对](条文补录14100.lean#L1076) · [第 34 条 · 机构身份与应办事项记录](条文补录14087.lean#L352) · [第 35 条 · 机构身份与应办事项记录](条文补录14087.lean#L370) · [36](宁夏回族自治区开发区高质量发展促进条例.lean#L26) · [第 37 条 · 程度条件与前段情形分开核对](条文补录14028.lean#L552) · [第 38 条 · 参照依据与可比性记录](条文补录14065.lean#L938) · [第 39 条 · 何时开始施行](条文补录14201.lean#L1192) |
| [宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例](原文/宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L929) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L521) · [第 3 条 · 引黄古灌区遗产的定义](条文补录39101.lean#L6) · [第 4 条 · 转引依据与办理记录](条文补录14065.lean#L954) · [第 5 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1031) · [第 6 条 · 机构身份与应办事项记录](条文补录14087.lean#L388) · [第 7 条 · 机构身份与应办事项记录](条文补录14087.lean#L406) · [第 8 条 · 机构身份与应办事项记录](条文补录14087.lean#L424) · [第 9 条 · 并列主体的权利行使](条文补录14106.lean#L221) · [第 10 条 · 机构身份与应办事项记录](条文补录14087.lean#L442) · [第 11 条 · 同句分段核对禁止与义务](条文补录14096.lean#L138) · [第 12 条 · 同句分段核对禁止与义务](条文补录14096.lean#L156) · [第 13 条 · 适用语境与履行义务](条文补录14122.lean#L1558) · [第 14 条 · 办理要求中的列举方式核对](条文补录14063.lean#L86) · [第 15 条 · 明确要求的前件与履行记录](条文补录17201.lean#L428) · [16](宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例.lean#L11) · [第 17 条 · 可选行为记录](条文补录14093.lean#L221) · [第 18 条 · 机构身份与应办事项记录](条文补录14087.lean#L460) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L264) · [第 20 条 · 适用语境与履行义务](条文补录14122.lean#L1575) · [21](宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例.lean#L44) · [第 22 条 · 适用语境与履行义务](条文补录14122.lean#L1592) · [第 23 条 · 机构身份与应办事项记录](条文补录14087.lean#L478) · [第 24 条 · 列举事项的分项归属](条文补录14045.lean#L1185) · [第 25 条 · 同句分段核对义务与可选行为](条文补录14096.lean#L174) · [第 26 条 · 责令事项及前提核对](条文补录14032.lean#L803) · [第 27 条 · 处罚转致核对](条文补录14036.lean#L12) · [第 28 条 · 处分对象及认定核对](条文补录14032.lean#L821) · [第 29 条 · 何时开始施行](条文补录14201.lean#L1206) |
| [宁夏回族自治区征兵工作条例](原文/宁夏回族自治区征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9) | 41 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L165) · [第 3 条 · 协作与治理中的角色分配](条文补录34501.lean#L9) · [第 4 条 · 明示主体的整句履行义务](条文补录15004.lean#L28) · [第 5 条 · 前件合读与履行义务](条文补录15302.lean#L1361) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L828) · [第 7 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 8 条 · 前件合读与选择办理](条文补录15302.lean#L1379) · [第 9 条 · 职责主体与前置条件](条文补录19601.lean#L51) · [第 10 条 · 适用语境与履行义务](条文补录14122.lean#L1609) · [第 11 条 · 机构身份与应办事项记录](条文补录14087.lean#L496) · [第 12 条 · 机构身份与应办事项记录](条文补录14087.lean#L514) · [第 13 条 · 明示主体的整句履行义务](条文补录15004.lean#L45) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L461) · [第 16 条 · 职责主体与前置条件](条文补录19601.lean#L73) · [第 17 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 18 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 19 条 · 义务履行逐份记录核对](条文补录14112.lean#L138) · [第 20 条 · 指定办理主体与事项](条文补录19601.lean#L95) · [第 21 条 · 适用语境与履行义务](条文补录14122.lean#L1626) · [第 22 条 · 机构身份与应办事项记录](条文补录14087.lean#L532) · [第 23 条 · 机构身份与应办事项记录](条文补录14087.lean#L550) · [第 24 条 · 机构身份与应办事项记录](条文补录14087.lean#L568) · [第 25 条 · 适用语境与履行义务](条文补录14122.lean#L1643) · [第 26 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 27 条 · 适用语境与履行义务](条文补录14122.lean#L1660) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L1397) · [第 29 条 · 指定主体实际经办的核对](条文补录14075.lean#L537) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [第 31 条 · 指定主体实际经办的核对](条文补录14075.lean#L554) · [32](宁夏回族自治区征兵工作条例.lean#L11) · [33](宁夏回族自治区征兵工作条例.lean#L28) · [第 34 条 · 前件合读与选择办理](条文补录15302.lean#L1415) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L521) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L538) · [第 37 条 · 新兵被除名的定额并处罚款区间](条文补录44701.lean#L6) · [第 38 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L82) · [第 39 条 · 按项核对择一事由](条文补录14057.lean#L301) · [第 40 条 · 处理依据转引核对](条文补录14032.lean#L839) · [第 41 条 · 何时开始施行](条文补录14201.lean#L1220) |
| [宁夏回族自治区志愿服务条例](原文/宁夏回族自治区志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L947) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L536) · [第 3 条 · 机构身份与应办事项记录](条文补录14087.lean#L586) · [第 4 条 · 机构身份与职责记录](条文补录14087.lean#L604) · [第 5 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1048) · [第 6 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1065) · [第 7 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L264) · [第 8 条 · 适用语境与履行义务](条文补录14122.lean#L1677) · [第 9 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L192) · [第 10 条 · 同句分段核对义务与义务](条文补录14096.lean#L210) · [11](宁夏回族自治区志愿服务条例.lean#L11) · [第 12 条 · 完整前件与应办分支](条文补录14030.lean#L113) · [第 13 条 · 机构身份与可选事项记录](条文补录14087.lean#L622) · [第 14 条 · 机构身份与应办事项记录](条文补录14087.lean#L640) · [第 15 条 · 工作措施与目标分列核对](条文补录14100.lean#L1095) · [第 16 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L228) · [第 17 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L246) · [第 18 条 · 机构身份与应办事项记录](条文补录14087.lean#L658) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L446) · [第 20 条 · 两项措施逐项核对](条文补录14100.lean#L1114) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L1433) · [第 22 条 · 并列禁止记录核对](条文补录14015.lean#L132) · [第 23 条 · 适用语境与选择办理](条文补录14122.lean#L1694) · [第 24 条 · 机构身份与应办事项记录](条文补录14087.lean#L676) · [第 25 条 · 主语或事项与履行记录](条文补录14043.lean#L930) · [第 26 条 · 机构身份与应办事项记录](条文补录14087.lean#L694) · [第 27 条 · 同句分段核对义务与可选行为](条文补录14096.lean#L264) · [第 28 条 · 机构身份与可选事项记录](条文补录14087.lean#L712) · [第 29 条 · 适用语境与履行义务](条文补录14123.lean#L11) · [第 30 条 · 指定主体实际经办的核对](条文补录14075.lean#L571) · [第 31 条 · 工作措施与目标分列核对](条文补录14100.lean#L1133) · [第 32 条 · 同句分段核对义务与禁止](条文补录14096.lean#L282) · [第 33 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L300) · [第 34 条 · 处理依据转引核对](条文补录14032.lean#L857) · [35](宁夏回族自治区志愿服务条例.lean#L26) · [第 36 条 · 指定主体实际经办的核对](条文补录14075.lean#L588) · [第 37 条 · 处分对象与直接责任核对](条文补录14038.lean#L91) · [第 38 条 · 机构身份与可选事项记录](条文补录14087.lean#L730) · [第 39 条 · 何时开始施行](条文补录14201.lean#L1234) |
| [宁夏回族自治区慈善条例](原文/宁夏回族自治区慈善条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L965) · [第 2 条 · 直接适用与事项核对](条文补录14012.lean#L53) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L845) · [第 4 条 · 正向行为及其限定核对](条文补录14109.lean#L508) · [第 5 条 · 机构身份与应办事项记录](条文补录14087.lean#L748) · [第 6 条 · 适用语境与履行义务](条文补录14123.lean#L28) · [第 7 条 · 机构身份与应办事项记录](条文补录14087.lean#L766) · [第 8 条 · 机构身份与应办事项记录](条文补录14087.lean#L784) · [第 9 条 · 适用语境与履行义务](条文补录14123.lean#L45) · [第 10 条 · 逐项要求的履行记录](条文补录14045.lean#L1202) · [第 11 条 · 同句分段核对义务与禁止](条文补录14096.lean#L318) · [第 12 条 · 指定事件之后的办理记录](条文补录14049.lean#L570) · [第 13 条 · 机构身份与应办事项记录](条文补录14087.lean#L802) · [第 14 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L336) · [第 15 条 · 工作措施与目标分列核对](条文补录14100.lean#L1152) · [第 16 条 · 同句分段核对义务与禁止](条文补录14096.lean#L354) · [第 17 条 · 适用语境与选择办理](条文补录14123.lean#L62) · [第 18 条 · 适用语境与禁止行为](条文补录14123.lean#L79) · [19](宁夏回族自治区慈善条例.lean#L11) · [第 20 条 · 主语或事项与履行记录](条文补录14043.lean#L948) · [第 21 条 · 同句分段核对义务与可选行为](条文补录14096.lean#L372) · [第 22 条 · 适用语境与选择办理](条文补录14123.lean#L96) · [第 23 条 · 并列禁止记录核对](条文补录14015.lean#L152) · [第 24 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L390) · [第 25 条 · 适用语境与选择办理](条文补录14123.lean#L113) · [第 26 条 · 明示办理依据和办理记录](条文补录14016.lean#L131) · [第 27 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L227) · [第 28 条 · 转引依据与办理记录](条文补录14065.lean#L970) · [第 29 条 · 适用语境与选择办理](条文补录14123.lean#L130) · [第 30 条 · 机构身份与应办事项记录](条文补录14087.lean#L820) · [第 31 条 · 工作措施与目标分列核对](条文补录14100.lean#L1171) · [第 32 条 · 工作措施与目标分列核对](条文补录14100.lean#L1190) · [第 33 条 · 机构身份与应办事项记录](条文补录14087.lean#L838) · [第 34 条 · 机构身份与可选事项记录](条文补录14087.lean#L856) · [第 35 条 · 逐项要求的履行记录](条文补录14045.lean#L1219) · [36](宁夏回族自治区慈善条例.lean#L38) · [第 37 条 · 义务限定核对·行为方式](条文补录14108.lean#L138) · [第 38 条 · 机构身份与可选事项记录](条文补录14087.lean#L874) · [第 39 条 · 机构身份与应办事项记录](条文补录14087.lean#L892) · [第 40 条 · 明确要求的前件与履行记录](条文补录17201.lean#L464) · [第 41 条 · 前件合读与履行义务](条文补录15302.lean#L1451) · [第 42 条 · 机构身份与应办事项记录](条文补录14087.lean#L910) · [第 43 条 · 机构身份与应办事项记录](条文补录14087.lean#L928) · [第 44 条 · 机构身份与可选事项记录](条文补录14087.lean#L946) · [第 45 条 · 工作措施与目标分列核对](条文补录14100.lean#L1209) · [第 46 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L862) · [第 47 条 · 机构身份与应办事项记录](条文补录14087.lean#L964) · [第 48 条 · 适用语境与履行义务](条文补录14123.lean#L147) · [第 49 条 · 两项措施逐项核对](条文补录14100.lean#L1228) · [第 50 条 · 指定主体实际经办的核对](条文补录14075.lean#L605) · [第 51 条 · 工作措施与目标分列核对](条文补录14100.lean#L1247) · [第 52 条 · 机构身份与应办事项记录](条文补录14087.lean#L982) · [第 53 条 · 机构身份与应办事项记录](条文补录14087.lean#L1000) · [第 54 条 · 及时办理](条文补录14105.lean#L91) · [第 55 条 · 适用语境与选择办理](条文补录14123.lean#L164) · [第 56 条 · 处理依据转引核对](条文补录14032.lean#L875) · [第 57 条 · 参照依据与可比性记录](条文补录14065.lean#L986) · [第 58 条 · 何时开始施行](条文补录14201.lean#L1248) |
| [宁夏回族自治区技术市场管理条例](原文/宁夏回族自治区技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L245) · [第 2 条 · 直接适用与事项核对](条文补录14807.lean#L25) · [第 3 条 · 主语或事项与履行记录](条文补录14043.lean#L966) · [第 4 条 · 机构身份与应办事项记录](条文补录14087.lean#L1018) · [第 5 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L957) · [第 6 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L978) · [第 7 条 · 适用语境与履行义务](条文补录14123.lean#L181) · [第 8 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L102) · [第 9 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L999) · [第 10 条 · 适用语境与选择办理](条文补录14870.lean#L1116) · [第 11 条 · 主语或事项与履行记录](条文补录14828.lean#L264) · [第 12 条 · 转引依据与办理记录](条文补录14065.lean#L1002) · [第 13 条 · 适用语境与履行义务](条文补录14870.lean#L1133) · [第 14 条 · 正向行为及其限定核对](条文补录14859.lean#L124) · [第 15 条 · 同句分段核对义务与禁止](条文补录14096.lean#L408) · [第 16 条 · 制度运行与推行核对](条文补录14841.lean#L146) · [17](宁夏回族自治区技术市场管理条例.lean#L11) · [第 18 条 · 机构身份与应办事项记录](条文补录14847.lean#L928) · [第 19 条 · 完整前件与应办分支](条文补录14030.lean#L130) · [20](宁夏回族自治区技术市场管理条例.lean#L39) · [第 21 条 · 指定主体实际经办的核对](条文补录14844.lean#L350) · [第 22 条 · 机构身份与可选事项记录](条文补录14847.lean#L946) · [第 23 条 · 指定事件之后的办理记录](条文补录14832.lean#L90) · [第 24 条 · 机构身份与应办事项记录](条文补录14087.lean#L1036) · [第 25 条 · 处罚条件及认定核对](条文补录14821.lean#L749) · [第 26 条 · 处罚条件及认定核对](条文补录14821.lean#L767) · [第 27 条 · 公告发布主体](条文补录14823.lean#L25) · [第 28 条 · 条件权利行使](条文补录14852.lean#L51) · [第 29 条 · 处分对象及认定核对](条文补录14821.lean#L785) · [第 30 条 · 转引依据与办理记录](条文补录14065.lean#L1018) · [第 31 条 · 何时开始施行](条文补录14201.lean#L1262) |
| [宁夏回族自治区抗旱防汛条例](原文/宁夏回族自治区抗旱防汛条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L551) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L192) · [第 4 条 · 本地机关的归属和特定职务](条文补录31401.lean#L169) · [第 5 条 · 机构身份与职责记录](条文补录14087.lean#L1054) · [第 6 条 · 适用语境与履行义务](条文补录14123.lean#L198) · [7](宁夏回族自治区抗旱防汛条例.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录14109.lean#L524) · [第 9 条 · 适用语境与履行义务](条文补录14123.lean#L215) · [第 10 条 · 机构身份与应办事项记录](条文补录14087.lean#L1072) · [第 11 条 · 机构身份与应办事项记录](条文补录14087.lean#L1090) · [第 12 条 · 指定主体实际经办的核对](条文补录14075.lean#L622) · [第 13 条 · 机构身份与应办事项记录](条文补录14087.lean#L1108) · [第 14 条 · 机构身份与应办事项记录](条文补录14087.lean#L1126) · [第 15 条 · 转引依据与办理记录](条文补录14065.lean#L1034) · [第 16 条 · 适用语境与履行义务](条文补录14123.lean#L232) · [第 17 条 · 机构身份与应办事项记录](条文补录14087.lean#L1144) · [18](宁夏回族自治区抗旱防汛条例.lean#L32) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L1048) · [第 20 条 · 机构身份与应办事项记录](条文补录14087.lean#L1162) · [第 21 条 · 两类引用要求核对](条文补录14024.lean#L12) · [第 22 条 · 并列主体的禁止行为](条文补录14106.lean#L236) · [第 23 条 · 指定主体实际经办的核对](条文补录14075.lean#L639) · [第 24 条 · 适用语境与履行义务](条文补录14123.lean#L249) · [第 25 条 · 条件与行为同案核对](条文补录14079.lean#L86) · [第 26 条 · 同一记录可选事项核对](条文补录14006.lean#L107) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L1469) · [第 28 条 · 指定主体实际经办的核对](条文补录14075.lean#L656) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L1487) · [第 30 条 · 同句分段核对义务与禁止](条文补录14096.lean#L426) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L1505) · [第 32 条 · 限定方式与禁止行为](条文补录14123.lean#L266) · [第 33 条 · 工作措施与目标分列核对](条文补录14100.lean#L1266) · [第 34 条 · 适用语境与履行义务](条文补录14123.lean#L283) · [第 35 条 · 同句分段核对义务与禁止](条文补录14096.lean#L444) · [第 36 条 · 责令事项及前提核对](条文补录14032.lean#L893) · [第 37 条 · 责令事项核对](条文补录14113.lean#L26) · [第 38 条 · 处分对象与直接责任核对](条文补录14038.lean#L107) · [第 39 条 · 刑事责任分支](条文补录14116.lean#L273) · [第 40 条 · 何时开始施行](条文补录14201.lean#L1276) |
| [宁夏回族自治区收费公路管理条例](原文/宁夏回族自治区收费公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L263) · [第 2 条 · 完整前件与适用依据分支](条文补录14819.lean#L419) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L120) · [第 4 条 · 事前手续条件分支](条文补录14815.lean#L13) · [第 5 条 · 指定主体实际经办的核对](条文补录14844.lean#L367) · [第 6 条 · 指定主体实际经办的核对](条文补录14844.lean#L384) · [第 7 条 · 适用语境与履行义务](条文补录14870.lean#L1150) · [第 8 条 · 普遍禁止](条文补录14861.lean#L14) · [第 9 条 · 前件合读与选择办理](条文补录15302.lean#L1523) · [第 10 条 · 并列禁止记录核对](条文补录14809.lean#L12) · [第 11 条 · 首项明确行为的禁止行为](条文补录18401.lean#L402) · [第 12 条 · 明示选择分句的行使与保留](条文补录30201.lean#L124) · [第 13 条 · 适用语境与履行义务](条文补录14870.lean#L1167) · [第 14 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L59) · [第 15 条 · 适用语境与履行义务](条文补录14123.lean#L300) · [16](宁夏回族自治区收费公路管理条例.lean#L11) · [17](宁夏回族自治区收费公路管理条例.lean#L39) · [第 18 条 · 应为事项正反记录核对](条文补录14817.lean#L92) · [第 19 条 · 转引依据与办理记录](条文补录14840.lean#L266) · [第 20 条 · 同一义务下的连续要求记录](条文补录14804.lean#L147) · [第 21 条 · 适用语境与履行义务](条文补录14870.lean#L1184) · [第 22 条 · 同句分段核对义务与禁止](条文补录14849.lean#L318) · [第 23 条 · 适用语境与履行义务](条文补录14870.lean#L1201) · [第 24 条 · 可选行为及其限定核对](条文补录14859.lean#L140) · [第 25 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L1020) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L1541) · [第 27 条 · 义务和权利分句分别核对](条文补录14873.lean#L124) · [第 28 条 · 并列主体的禁止行为](条文补录14856.lean#L116) · [第 29 条 · 正向行为及其限定核对](条文补录14859.lean#L156) · [第 30 条 · 转引依据与办理记录](条文补录14840.lean#L282) · [第 31 条 · 责令事项及前提核对](条文补录14821.lean#L803) · [第 32 条 · 两处明示条件及对应事项核对](条文补录14818.lean#L48) · [第 33 条 · 完整前件与指定办理分支](条文补录14030.lean#L147) · [第 34 条 · 责令事项及前提核对](条文补录14821.lean#L821) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L623) · [第 36 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L181) · [第 37 条 · 后续条件和初始情形分开核对](条文补录14818.lean#L66) · [第 38 条 · 前件合读与选择办理](条文补录15302.lean#L1559) · [第 39 条 · 处分对象及认定核对](条文补录14821.lean#L839) · [第 40 条 · 何时开始施行](条文补录14201.lean#L1290) |
| [宁夏回族自治区政府非税收入管理条例](原文/宁夏回族自治区政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L983) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L566) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L879) · [第 4 条 · 指定主体实际经办的核对](条文补录14075.lean#L673) · [第 5 条 · 机构身份与应办事项记录](条文补录14087.lean#L1180) · [第 6 条 · 机构身份与职责记录](条文补录14087.lean#L1198) · [第 7 条 · 并列主体的权利行使](条文补录14106.lean#L251) · [第 8 条 · 机构身份与应办事项记录](条文补录14087.lean#L1216) · [9](宁夏回族自治区政府非税收入管理条例.lean#L11) · [第 10 条 · 逐项履行和适用性核对](条文补录14078.lean#L142) · [第 11 条 · 禁止行为逐份记录核对](条文补录14112.lean#L156) · [第 12 条 · 完整前件与适用依据分支](条文补录14030.lean#L164) · [第 13 条 · 并列主体的禁止行为](条文补录14106.lean#L266) · [第 14 条 · 机构身份与应办事项记录](条文补录14087.lean#L1234) · [第 15 条 · 完整前件与应办分支](条文补录14030.lean#L181) · [第 16 条 · 触发事实下的义务记录](条文补录14048.lean#L217) · [第 17 条 · 多项原则分项复核](条文补录14055.lean#L56) · [18](宁夏回族自治区政府非税收入管理条例.lean#L28) · [第 19 条 · 机构身份与应办事项记录](条文补录14087.lean#L1252) · [第 20 条 · 机构身份与应办事项记录](条文补录14087.lean#L1270) · [第 21 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L164) · [第 22 条 · 处罚条件及认定核对](条文补录14032.lean#L911) · [第 23 条 · 责令事项及前提核对](条文补录14032.lean#L929) · [第 24 条 · 处分对象及认定核对](条文补录14032.lean#L947) · [第 25 条 · 何时开始施行](条文补录14201.lean#L1304) |
| [宁夏回族自治区教育督导条例](原文/宁夏回族自治区教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L281) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L138) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L156) · [第 4 条 · 主语或事项与履行记录](条文补录14828.lean#L282) · [第 5 条 · 机构身份与应办事项记录](条文补录14847.lean#L964) · [第 6 条 · 机构身份与应办事项记录](条文补录14847.lean#L982) · [第 7 条 · 机构身份与可选事项记录](条文补录14847.lean#L1000) · [8](宁夏回族自治区教育督导条例.lean#L11) · [第 9 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1041) · [第 10 条 · 机构身份与应办事项记录](条文补录14847.lean#L1018) · [第 11 条 · 条内完整释义与用语一致性](条文补录19401.lean#L70) · [第 12 条 · 适用语境与履行义务](条文补录14870.lean#L1218) · [第 13 条 · 适用语境与选择办理](条文补录14870.lean#L1235) · [第 14 条 · 列举首项与共同条件之按项核对可选方式](条文补录18701.lean#L1062) · [第 15 条 · 适用语境与履行义务](条文补录14870.lean#L1252) · [第 16 条 · 可选行为记录](条文补录14093.lean#L240) · [第 17 条 · 适用语境与履行义务](条文补录14870.lean#L1269) · [第 18 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L1083) · [第 19 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L1104) · [20](宁夏回族自治区教育督导条例.lean#L35) · [第 21 条 · 机构身份与应办事项记录](条文补录14847.lean#L1036) · [第 22 条 · 刑事责任分支](条文补录14866.lean#L78) · [第 23 条 · 处分对象及实施权限核对](条文补录14038.lean#L123) · [第 24 条 · 何时开始施行](条文补录14201.lean#L1318) |
| [宁夏回族自治区散装水泥促进条例](原文/宁夏回族自治区散装水泥促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983) | 19 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1001) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L210) · [第 3 条 · 地域边界与适用事项比对](条文补录14119.lean#L581) · [第 4 条 · 适用语境与履行义务](条文补录14123.lean#L317) · [第 5 条 · 机构身份与应办事项记录](条文补录14087.lean#L1288) · [第 6 条 · 机构身份与应办事项记录](条文补录14087.lean#L1306) · [第 7 条 · 转引依据与办理记录](条文补录14065.lean#L1050) · [第 8 条 · 单项政策用词核对](条文补录14103.lean#L86) · [第 9 条 · 指定主体实际经办的核对](条文补录14075.lean#L690) · [10](宁夏回族自治区散装水泥促进条例.lean#L11) · [第 11 条 · 机构身份与禁止事项记录](条文补录14087.lean#L1324) · [第 12 条 · 明列经办方与办理记录](条文补录14001.lean#L267) · [第 13 条 · 完整前件与应办分支](条文补录14030.lean#L198) · [第 14 条 · 适用语境与履行义务](条文补录14123.lean#L334) · [第 15 条 · 机构身份与应办事项记录](条文补录14087.lean#L1342) · [16](宁夏回族自治区散装水泥促进条例.lean#L36) · [第 17 条 · 责令事项及前提核对](条文补录14032.lean#L965) · [第 18 条 · 处分对象及认定核对](条文补录14032.lean#L983) · [第 19 条 · 何时开始施行](条文补录14201.lean#L1332) |
| [宁夏回族自治区数据条例](原文/宁夏回族自治区数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1019) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L596) · [第 3 条 · 分项释义同一对象核对](条文补录14129.lean#L56) · [第 4 条 · 并列工作原则逐项记录](条文补录14104.lean#L148) · [第 5 条 · 机构身份与应办事项记录](条文补录14087.lean#L1360) · [第 6 条 · 机构身份与职责记录](条文补录14087.lean#L1378) · [第 7 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1082) · [第 8 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L570) · [第 9 条 · 指定主体实际经办的核对](条文补录14075.lean#L707) · [第 10 条 · 机构身份与应办事项记录](条文补录14087.lean#L1396) · [第 11 条 · 机构身份与应办事项记录](条文补录14087.lean#L1414) · [12](宁夏回族自治区数据条例.lean#L11) · [第 13 条 · 同句分段核对权利与义务](条文补录14096.lean#L462) · [第 14 条 · 适用语境与履行义务](条文补录14123.lean#L351) · [第 15 条 · 统筹职责核对](条文补录14098.lean#L52) · [第 16 条 · 指定主体实际经办的核对](条文补录14075.lean#L724) · [17](宁夏回族自治区数据条例.lean#L29) · [第 18 条 · 指定主体实际经办的核对](条文补录14075.lean#L741) · [第 19 条 · 机构身份与应办事项记录](条文补录14087.lean#L1432) · [第 20 条 · 机构身份与应办事项记录](条文补录14087.lean#L1450) · [第 21 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1099) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L386) · [第 23 条 · 单类引用要求核对](条文补录14024.lean#L27) · [第 24 条 · 指定主体实际经办的核对](条文补录14075.lean#L758) · [第 25 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L588) · [第 26 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1116) · [第 27 条 · 直接禁止行为](条文补录14118.lean#L117) · [第 28 条 · 机构身份与应办事项记录](条文补录14087.lean#L1468) · [第 29 条 · 机构身份与应办事项记录](条文补录14087.lean#L1486) · [第 30 条 · 两项措施逐项核对](条文补录14100.lean#L1285) · [第 31 条 · 同句分段核对义务与禁止](条文补录14096.lean#L480) · [第 32 条 · 机构身份与应办事项记录](条文补录14087.lean#L1504) · [第 33 条 · 转引依据与办理记录](条文补录14065.lean#L1066) · [第 34 条 · 义务限定核对·依据或标准](条文补录14108.lean#L159) · [第 35 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1133) · [第 36 条 · 机构身份与应办事项记录](条文补录14087.lean#L1522) · [第 37 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 38 条 · 机构身份与应办事项记录](条文补录14087.lean#L1540) · [第 39 条 · 机构身份与应办事项记录](条文补录14087.lean#L1558) · [第 40 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1150) · [第 41 条 · 明示义务主体与共同条件](条文补录27201.lean#L114) · [第 42 条 · 机构身份与应办事项记录](条文补录14087.lean#L1576) · [第 43 条 · 机构身份与应办事项记录](条文补录14087.lean#L1594) · [第 44 条 · 机构身份与应办事项记录](条文补录14087.lean#L1612) · [第 45 条 · 适用语境与履行义务](条文补录14123.lean#L368) · [第 46 条 · 前件合读与履行义务](条文补录15302.lean#L1577) · [第 47 条 · 机构身份与应办事项记录](条文补录14087.lean#L1630) · [第 48 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1167) · [第 49 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [第 50 条 · 机构身份与应办事项记录](条文补录14087.lean#L1648) · [第 51 条 · 适用语境与履行义务](条文补录14123.lean#L385) · [第 52 条 · 按引导语核对前两项义务](条文补录16301.lean#L674) · [第 53 条 · 工作措施与目标分列核对](条文补录14100.lean#L1304) · [第 54 条 · 指定主体实际经办的核对](条文补录14075.lean#L775) · [第 55 条 · 处理依据转引核对](条文补录14032.lean#L1001) · [第 56 条 · 处分对象与直接责任核对](条文补录14038.lean#L139) · [第 57 条 · 列举情形择一核对](条文补录14010.lean#L221) · [第 58 条 · 何时开始施行](条文补录14201.lean#L1346) |
| [宁夏回族自治区旅游条例](原文/宁夏回族自治区旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa) | 51 | [第 1 条 · 立法目的中相邻的多项目标](条文补录32712.lean#L83) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录32701.lean#L11) · [第 3 条 · 明示工作方针与协调关系](条文补录32752.lean#L12) · [第 4 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L488) · [第 5 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L159) · [第 6 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L508) · [第 7 条 · 地方措施的行为与目标分别核实](条文补录32750.lean#L31) · [第 8 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L174) · [第 9 条 · 指定领域的行政办理机关与行为](条文补录32704.lean#L9) · [第 10 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L189) · [第 11 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L469) · [第 12 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L204) · [第 13 条 · 整句前提与禁止行为](条文补录32761.lean#L11) · [第 14 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L492) · [第 15 条 · 条文主体的权限与职责类型](条文补录32733.lean#L88) · [第 16 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L219) · [第 17 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L528) · [第 18 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L515) · [第 19 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L234) · [第 20 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L249) · [第 21 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L264) · [第 22 条 · 条文主体的权限与职责类型](条文补录32733.lean#L108) · [第 23 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L548) · [第 24 条 · 地方措施的行为与目标分别核实](条文补录32750.lean#L50) · [第 25 条 · 同一事项的主体范围与履行义务](条文补录32759.lean#L96) · [第 26 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L568) · [第 27 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L588) · [第 28 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L608) · [第 29 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L279) · [第 30 条 · 明示禁止分句的触发与排除](条文补录32737.lean#L78) · [第 31 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L294) · [32](宁夏回族自治区旅游条例.lean#L11) · [第 33 条 · 兜底项列明的依据及事项类型](条文补录32721.lean#L8) · [第 34 条 · 兜底项列明的依据及事项类型](条文补录32721.lean#L30) · [第 35 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L628) · [第 36 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L648) · [第 37 条 · 同一事项的主体范围与履行义务](条文补录32759.lean#L113) · [第 38 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L538) · [第 39 条 · 条文主体的义务与禁止类型](条文补录32732.lean#L668) · [第 40 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L309) · [第 41 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L324) · [42](宁夏回族自治区旅游条例.lean#L31) · [第 43 条 · 明示应办分句的履行与缺失](条文补录32742.lean#L561) · [第 44 条 · 明示责任条件和处理类别](条文补录32717.lean#L24) · [第 45 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L339) · [第 46 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L354) · [第 47 条 · 责任承担和处理环节的核对](条文补录32719.lean#L40) · [第 48 条 · 责任承担和处理环节的核对](条文补录32719.lean#L56) · [第 49 条 · 部门的职能领域与原文称谓](条文补录32703.lean#L369) · [第 50 条 · 本法规的违反与遵守](条文补录32720.lean#L22) · [第 51 条 · 何时开始施行](条文补录32711.lean#L42) |
| [宁夏回族自治区机动车和非道路移动机械排放污染防治条例](原文/宁夏回族自治区机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1037) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L611) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L282) · [第 4 条 · 多项原则分项复核](条文补录14055.lean#L71) · [第 5 条 · 机构身份与应办事项记录](条文补录14087.lean#L1666) · [第 6 条 · 指定主体实际经办的核对](条文补录14075.lean#L792) · [第 7 条 · 机构身份与应办事项记录](条文补录14087.lean#L1684) · [8](宁夏回族自治区机动车和非道路移动机械排放污染防治条例.lean#L11) · [第 9 条 · 完整前件与应办分支](条文补录14030.lean#L215) · [第 10 条 · 指定主体共同办理的核对](条文补录14075.lean#L809) · [第 11 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L77) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L1595) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [第 14 条 · 机构身份与应办事项记录](条文补录14087.lean#L1702) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L1613) · [第 16 条 · 机构身份与应办事项记录](条文补录14087.lean#L1720) · [第 17 条 · 机构身份与应办事项记录](条文补录14087.lean#L1738) · [18](宁夏回族自治区机动车和非道路移动机械排放污染防治条例.lean#L34) · [第 19 条 · 并列主体的禁止行为](条文补录14106.lean#L281) · [第 20 条 · 适用语境与履行义务](条文补录14123.lean#L402) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L1631) · [第 22 条 · 处分对象及认定核对](条文补录14032.lean#L1019) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L641) · [第 24 条 · 责令事项及前提核对](条文补录14032.lean#L1037) · [第 25 条 · 刑事责任分支](条文补录14116.lean#L286) · [第 26 条 · 何时开始施行](条文补录14201.lean#L1360) |
| [宁夏回族自治区村民委员会选举办法](原文/宁夏回族自治区村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1055) · [第 2 条 · 同句分段核对义务与义务](条文补录14096.lean#L498) · [第 3 条 · 适用语境与禁止行为](条文补录14123.lean#L419) · [第 4 条 · 适用语境与履行义务](条文补录14123.lean#L436) · [第 5 条 · 指定主体实际经办的核对](条文补录14075.lean#L826) · [第 6 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L135) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 8 条 · 职责清单中适用项目的记录](条文补录14045.lean#L1236) · [第 9 条 · 指定事件之后的办理记录](条文补录14049.lean#L586) · [第 10 条 · 职责清单中适用项目的记录](条文补录14045.lean#L1253) · [第 11 条 · 择一事由的触发](条文补录14045.lean#L1270) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L896) · [第 14 条 · 机构身份与应办事项记录](条文补录14087.lean#L1756) · [第 15 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L913) · [第 16 条 · 机构身份与应办事项记录](条文补录14087.lean#L1774) · [第 17 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L516) · [第 18 条 · 列举事项的分项归属](条文补录14045.lean#L1287) · [第 19 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L534) · [第 20 条 · 完整前件与应办分支](条文补录14030.lean#L232) · [第 21 条 · 指定事件之后的办理记录](条文补录14049.lean#L602) · [第 22 条 · 指定事件之后的办理记录](条文补录14049.lean#L618) · [23](宁夏回族自治区村民委员会选举办法.lean#L11) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L422) · [第 25 条 · 指定事件之后的办理记录](条文补录14049.lean#L634) · [第 26 条 · 适用语境与禁止行为](条文补录14123.lean#L453) · [第 27 条 · 触发事实下的可选路径记录](条文补录14048.lean#L234) · [第 28 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L552) · [第 29 条 · 指定事件之后的办理记录](条文补录14049.lean#L650) · [30](宁夏回族自治区村民委员会选举办法.lean#L27) · [第 31 条 · 按候选职务合计所得票数](条文补录37101.lean#L6) · [第 32 条 · 同句分段核对义务与义务](条文补录14096.lean#L570) · [第 33 条 · 适用语境与选择办理](条文补录14123.lean#L470) · [第 34 条 · 指定主体实际经办的核对](条文补录14075.lean#L843) · [第 35 条 · 转引依据与办理记录](条文补录14065.lean#L1082) · [第 36 条 · 适用语境与履行义务](条文补录14123.lean#L487) · [第 37 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L113) · [第 38 条 · 同句分段核对义务与禁止](条文补录14096.lean#L588) · [第 39 条 · 择一事由的触发](条文补录14045.lean#L1304) · [第 40 条 · 机构身份与应办事项记录](条文补录14087.lean#L1792) · [第 41 条 · 指定主体实际经办的核对](条文补录14075.lean#L860) · [第 42 条 · 完整前件与可选分支](条文补录14030.lean#L249) · [第 43 条 · 列举情形择一核对](条文补录14010.lean#L235) · [第 44 条 · 指定事件之后的办理记录](条文补录14049.lean#L666) · [第 45 条 · 指定事件之后的办理记录](条文补录14049.lean#L682) · [第 46 条 · 完整前件与应办分支](条文补录14030.lean#L266) · [第 47 条 · 本法规的直接适用与参照](条文补录32601.lean#L8) · [第 48 条 · 条件与行为同案核对](条文补录14079.lean#L101) · [第 49 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L198) · [第 50 条 · 列举行为择一核对](条文补录14010.lean#L249) · [第 51 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L659) · [第 52 条 · 何时开始施行](条文补录14201.lean#L1374) |
| [宁夏回族自治区枸杞产业促进条例](原文/宁夏回族自治区枸杞产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1073) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L626) · [第 3 条 · 适用语境与履行义务](条文补录14123.lean#L504) · [第 4 条 · 工作措施与目标分列核对](条文补录14100.lean#L1323) · [第 5 条 · 机构身份与职责记录](条文补录14088.lean#L10) · [第 6 条 · 机构身份与应办事项记录](条文补录14088.lean#L28) · [第 7 条 · 机构身份与应办事项记录](条文补录14088.lean#L46) · [第 8 条 · 明示办理依据和办理记录](条文补录14016.lean#L148) · [第 9 条 · 机构身份与应办事项记录](条文补录14088.lean#L64) · [第 10 条 · 工作措施与目标分列核对](条文补录14100.lean#L1342) · [第 11 条 · 机构身份与应办事项记录](条文补录14088.lean#L82) · [第 12 条 · 机构身份与应办事项记录](条文补录14088.lean#L100) · [第 13 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [第 14 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1184) · [第 15 条 · 会同机构与办理环节](条文补录14058.lean#L41) · [第 16 条 · 适用语境与履行义务](条文补录14123.lean#L521) · [第 17 条 · 指定主体实际经办的核对](条文补录14075.lean#L877) · [18](宁夏回族自治区枸杞产业促进条例.lean#L11) · [第 19 条 · 机构身份与应办事项记录](条文补录14088.lean#L118) · [第 20 条 · 机构身份与应办事项记录](条文补录14088.lean#L136) · [第 21 条 · 机构身份与应办事项记录](条文补录14088.lean#L154) · [第 22 条 · 机构身份与应办事项记录](条文补录14088.lean#L172) · [第 23 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1201) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 25 条 · 适用语境与履行义务](条文补录14123.lean#L538) · [第 26 条 · 禁令中的两个并列分支](条文补录14094.lean#L48) · [第 27 条 · 完整前件与可选分支](条文补录14030.lean#L283) · [第 28 条 · 政策表述与事项](条文补录14102.lean#L69) · [第 29 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1218) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L419) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L1649) · [第 32 条 · 机构身份与应办事项记录](条文补录14088.lean#L190) · [第 33 条 · 并列禁止记录核对](条文补录14015.lean#L172) · [第 34 条 · 正向行为及其限定核对](条文补录14109.lean#L540) · [第 35 条 · 指定主体实际经办的核对](条文补录14075.lean#L894) · [第 36 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1235) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L1667) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L1685) · [第 39 条 · 机构身份与应办事项记录](条文补录14088.lean#L208) · [第 40 条 · 限定方式与履行义务](条文补录14123.lean#L555) · [第 41 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L77) · [第 42 条 · 完整前件与应办分支](条文补录14030.lean#L300) · [第 43 条 · 向特定机关报告或申请](条文补录29201.lean#L116) · [第 44 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L147) · [第 45 条 · 行为限制对象与共同例外](条文补录27201.lean#L156) · [第 46 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L119) · [第 47 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L153) · [48](宁夏回族自治区枸杞产业促进条例.lean#L34) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L440) · [第 50 条 · 明示承办与办理环节](条文补录14013.lean#L42) · [第 51 条 · 责令事项及前提核对](条文补录14032.lean#L1055) · [第 52 条 · 立即指令核对](条文补录14113.lean#L40) · [第 53 条 · 追责前提及认定核对](条文补录14032.lean#L1073) · [第 54 条 · 处理依据转引核对](条文补录14032.lean#L1091) · [第 55 条 · 何时开始施行](条文补录14201.lean#L1391) |
| [宁夏回族自治区档案条例](原文/宁夏回族自治区档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1091) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L641) · [第 3 条 · 适用语境与履行义务](条文补录14123.lean#L572) · [第 4 条 · 机构身份与应办事项记录](条文补录14088.lean#L226) · [第 5 条 · 机构身份与应办事项记录](条文补录14088.lean#L244) · [第 6 条 · 转引依据与办理记录](条文补录14065.lean#L1098) · [第 7 条 · 职责清单中适用项目的记录](条文补录14045.lean#L1321) · [第 8 条 · 机构身份与应办事项记录](条文补录14088.lean#L262) · [第 9 条 · 机构身份与应办事项记录](条文补录14088.lean#L280) · [第 10 条 · 转引依据与办理记录](条文补录14065.lean#L1114) · [第 11 条 · 适用语境与履行义务](条文补录14123.lean#L589) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 13 条 · 机构身份与职责记录](条文补录14088.lean#L298) · [第 14 条 · 适用语境与履行义务](条文补录14123.lean#L606) · [第 15 条 · 同句分段核对义务与禁止](条文补录14096.lean#L606) · [第 16 条 · 机构身份与应办事项记录](条文补录14088.lean#L316) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L1065) · [第 18 条 · 机构身份与应办事项记录](条文补录14088.lean#L334) · [第 19 条 · 适用语境与选择办理](条文补录14123.lean#L623) · [第 20 条 · 同句分段核对禁止与禁止](条文补录14096.lean#L624) · [第 21 条 · 正向行为及其限定核对](条文补录14109.lean#L556) · [第 22 条 · 适用语境与履行义务](条文补录14123.lean#L640) · [第 23 条 · 转引依据与办理记录](条文补录14065.lean#L1130) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L606) · [第 25 条 · 指定主体实际经办的核对](条文补录14075.lean#L911) · [第 26 条 · 遵照依据核对](条文补录14017.lean#L51) · [第 27 条 · 可选行为记录](条文补录14093.lean#L259) · [28](宁夏回族自治区档案条例.lean#L11) · [第 29 条 · 主语或事项与履行记录](条文补录14043.lean#L984) · [第 30 条 · 适用语境与履行义务](条文补录14123.lean#L657) · [31](宁夏回族自治区档案条例.lean#L26) · [第 32 条 · 同句分段核对义务与义务](条文补录14096.lean#L642) · [第 33 条 · 工作措施与目标分列核对](条文补录14100.lean#L1361) · [第 34 条 · 适用语境与履行义务](条文补录14123.lean#L674) · [第 35 条 · 限定方式与履行义务](条文补录14123.lean#L691) · [第 36 条 · 适用语境与选择办理](条文补录14123.lean#L708) · [第 37 条 · 适用语境与选择办理](条文补录14123.lean#L725) · [第 38 条 · 明示办理依据和办理记录](条文补录14016.lean#L165) · [第 39 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1252) · [第 40 条 · 机构身份与应办事项记录](条文补录14088.lean#L352) · [第 41 条 · 机构身份与应办事项记录](条文补录14088.lean#L370) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L930) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L947) · [第 44 条 · 机构身份与应办事项记录](条文补录14088.lean#L388) · [第 45 条 · 机构身份与应办事项记录](条文补录14088.lean#L406) · [第 46 条 · 机构身份与可选事项记录](条文补录14088.lean#L424) · [第 47 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 48 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L215) · [第 49 条 · 处分对象及认定核对](条文补录14032.lean#L1109) · [第 50 条 · 处理依据转引核对](条文补录14032.lean#L1127) · [第 51 条 · 何时开始施行](条文补录14201.lean#L1405) |
| [宁夏回族自治区民族团结进步促进条例](原文/宁夏回族自治区民族团结进步促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a) | 56 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1109) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 3 条 · 主语或事项与履行记录](条文补录14043.lean#L1002) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L525) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L544) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 7 条 · 机构身份与职责记录](条文补录14088.lean#L442) · [第 8 条 · 主语或事项与履行记录](条文补录14043.lean#L1020) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [第 10 条 · 指定主体实际经办的核对](条文补录14075.lean#L928) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 12 条 · 机构身份与应办事项记录](条文补录14088.lean#L460) · [第 13 条 · 机构身份与应办事项记录](条文补录14088.lean#L478) · [第 14 条 · 单项政策用词核对](条文补录14103.lean#L105) · [第 15 条 · 适用语境与履行义务](条文补录14123.lean#L742) · [第 16 条 · 机构身份与应办事项记录](条文补录14088.lean#L496) · [第 17 条 · 适用语境与履行义务](条文补录14123.lean#L759) · [第 18 条 · 机构身份与应办事项记录](条文补录14088.lean#L514) · [第 19 条 · 机构身份与应办事项记录](条文补录14088.lean#L532) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L479) · [第 21 条 · 机构身份与应办事项记录](条文补录14088.lean#L550) · [第 22 条 · 机构身份与应办事项记录](条文补录14088.lean#L568) · [第 23 条 · 适用语境与履行义务](条文补录14123.lean#L776) · [第 24 条 · 机构身份与应办事项记录](条文补录14088.lean#L586) · [第 25 条 · 机构身份与应办事项记录](条文补录14088.lean#L604) · [第 26 条 · 机构身份与应办事项记录](条文补录14088.lean#L622) · [第 27 条 · 机构身份与应办事项记录](条文补录14088.lean#L640) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [第 29 条 · 机构身份与应办事项记录](条文补录14088.lean#L658) · [第 30 条 · 机构身份与应办事项记录](条文补录14088.lean#L676) · [第 31 条 · 机构身份与应办事项记录](条文补录14088.lean#L694) · [第 32 条 · 主语或事项与履行记录](条文补录14043.lean#L1038) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [第 34 条 · 并列措施记录核对](条文补录14104.lean#L165) · [第 35 条 · 机构身份与应办事项记录](条文补录14088.lean#L712) · [第 36 条 · 机构身份与应办事项记录](条文补录14088.lean#L730) · [第 37 条 · 机构身份与应办事项记录](条文补录14088.lean#L748) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L1082) · [39](宁夏回族自治区民族团结进步促进条例.lean#L11) · [第 40 条 · 工作措施与目标分列核对](条文补录14100.lean#L1380) · [第 41 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 42 条 · 适用语境与履行义务](条文补录14123.lean#L793) · [第 43 条 · 机构身份与应办事项记录](条文补录14088.lean#L766) · [第 44 条 · 正向行为及其限定核对](条文补录14109.lean#L572) · [45](宁夏回族自治区民族团结进步促进条例.lean#L27) · [第 46 条 · 机构身份与应办事项记录](条文补录14088.lean#L784) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L1703) · [第 48 条 · 正向行为及其限定核对](条文补录14109.lean#L588) · [第 49 条 · 机构身份与应办事项记录](条文补录14088.lean#L802) · [第 50 条 · 机构身份与应办事项记录](条文补录14088.lean#L820) · [第 51 条 · 机构身份与应办事项记录](条文补录14088.lean#L838) · [第 52 条 · 机构身份与应办事项记录](条文补录14088.lean#L856) · [第 53 条 · 转引依据与办理记录](条文补录14065.lean#L1146) · [第 54 条 · 单位和所属人员的关联身份](条文补录31801.lean#L23) · [第 55 条 · 处理依据转引核对](条文补录14032.lean#L1145) · [第 56 条 · 何时开始施行](条文补录14201.lean#L1419) |
| [宁夏回族自治区民营经济促进条例](原文/宁夏回族自治区民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1127) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L656) · [第 3 条 · 并列工作原则逐项记录](条文补录14104.lean#L182) · [第 4 条 · 机构身份与应办事项记录](条文补录14088.lean#L874) · [第 5 条 · 机构身份与职责记录](条文补录14088.lean#L892) · [第 6 条 · 机构身份与应办事项记录](条文补录14088.lean#L910) · [第 7 条 · 机构身份与应办事项记录](条文补录14088.lean#L928) · [第 8 条 · 工作措施与目标分列核对](条文补录14100.lean#L1399) · [第 9 条 · 机构身份与应办事项记录](条文补录14088.lean#L946) · [第 10 条 · 机构身份与应办事项记录](条文补录14088.lean#L964) · [第 11 条 · 适用语境与履行义务](条文补录14123.lean#L810) · [第 12 条 · 机构身份与职责记录](条文补录14088.lean#L982) · [第 13 条 · 机构身份与应办事项记录](条文补录14088.lean#L1000) · [第 14 条 · 完整前件与适用依据分支](条文补录14030.lean#L317) · [第 15 条 · 工作措施与目标分列核对](条文补录14100.lean#L1418) · [第 16 条 · 机构身份与应办事项记录](条文补录14088.lean#L1018) · [第 17 条 · 机构身份与应办事项记录](条文补录14088.lean#L1036) · [第 18 条 · 工作措施与目标分列核对](条文补录14100.lean#L1437) · [第 19 条 · 机构身份与应办事项记录](条文补录14088.lean#L1054) · [第 20 条 · 列明手段与对应事项核对](条文补录14063.lean#L101) · [第 21 条 · 转引依据与办理记录](条文补录14065.lean#L1162) · [22](宁夏回族自治区民营经济促进条例.lean#L11) · [第 23 条 · 工作措施与目标分列核对](条文补录14100.lean#L1456) · [第 24 条 · 机构身份与应办事项记录](条文补录14088.lean#L1072) · [第 25 条 · 机构身份与应办事项记录](条文补录14088.lean#L1090) · [第 26 条 · 机构身份与应办事项记录](条文补录14088.lean#L1108) · [第 27 条 · 工作措施与目标分列核对](条文补录14100.lean#L1475) · [第 28 条 · 机构身份与应办事项记录](条文补录14088.lean#L1126) · [第 29 条 · 指定主体实际经办的核对](条文补录14075.lean#L945) · [第 30 条 · 指定主体实际经办的核对](条文补录14075.lean#L962) · [第 31 条 · 工作措施与目标分列核对](条文补录14100.lean#L1494) · [第 32 条 · 地方制度与区域适用事项](条文补录41401.lean#L279) · [第 33 条 · 机构身份与应办事项记录](条文补录14088.lean#L1144) · [第 34 条 · 适用语境与履行义务](条文补录14123.lean#L827) · [35](宁夏回族自治区民营经济促进条例.lean#L31) · [第 36 条 · 指定主体实际经办的核对](条文补录14075.lean#L979) · [第 37 条 · 指定主体实际经办的核对](条文补录14075.lean#L996) · [第 38 条 · 机构身份与应办事项记录](条文补录14088.lean#L1162) · [第 39 条 · 机构身份与应办事项记录](条文补录14088.lean#L1180) · [第 40 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L624) · [第 41 条 · 分句条件义务](条文补录14018.lean#L79) · [第 42 条 · 完整前件与可选分支](条文补录14030.lean#L334) · [第 43 条 · 机构身份与应办事项记录](条文补录14088.lean#L1198) · [第 44 条 · 机构身份与应办事项记录](条文补录14088.lean#L1216) · [第 45 条 · 机构身份与应办事项记录](条文补录14088.lean#L1234) · [第 46 条 · 适用语境与履行义务](条文补录14123.lean#L844) · [第 47 条 · 明列经办方与办理记录](条文补录14001.lean#L282) · [第 48 条 · 机构身份与应办事项记录](条文补录14088.lean#L1252) · [第 49 条 · 机构身份与应办事项记录](条文补录14088.lean#L1270) · [第 50 条 · 适用语境与履行义务](条文补录14123.lean#L861) · [第 51 条 · 完整前件与可选分支](条文补录14030.lean#L351) · [第 52 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L100) · [第 53 条 · 处理依据转引核对](条文补录14032.lean#L1163) · [第 54 条 · 何时开始施行](条文补录14201.lean#L1433) |
| [宁夏回族自治区气象条例](原文/宁夏回族自治区气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L155) · [第 2 条 · 适用语境与履行义务](条文补录14123.lean#L878) · [第 3 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L171) · [第 4 条 · 机构身份与应办事项记录](条文补录14088.lean#L1288) · [第 5 条 · 备选经办方的同案记录](条文补录14001.lean#L297) · [第 6 条 · 机构身份与职责记录](条文补录14088.lean#L1306) · [第 7 条 · 适用语境与禁止行为](条文补录14123.lean#L895) · [第 8 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L62) · [第 9 条 · 机构身份与应办事项记录](条文补录14088.lean#L1324) · [第 10 条 · 指定主体实际经办的核对](条文补录14075.lean#L1013) · [第 11 条 · 明列事项的承办核对](条文补录14056.lean#L63) · [12](宁夏回族自治区气象条例.lean#L11) · [第 13 条 · 完整前件与应办分支](条文补录14030.lean#L368) · [第 14 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L204) · [第 15 条 · 与字限定与同案行为核对](条文补录14020.lean#L86) · [16](宁夏回族自治区气象条例.lean#L29) · [第 17 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L219) · [第 18 条 · 正向行为及其限定核对](条文补录14109.lean#L604) · [第 19 条 · 适用语境与履行义务](条文补录14123.lean#L912) · [第 20 条 · 适用语境与履行义务](条文补录14123.lean#L929) · [第 21 条 · 机构身份与职责记录](条文补录14088.lean#L1342) · [第 22 条 · 适用语境与履行义务](条文补录14123.lean#L946) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1721) · [第 24 条 · 机构身份与应办事项记录](条文补录14088.lean#L1360) · [第 25 条 · 适用语境与履行义务](条文补录14123.lean#L963) · [第 26 条 · 责令事项及前提核对](条文补录14032.lean#L1181) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L677) · [第 28 条 · 刑事责任分支](条文补录14116.lean#L299) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L695) · [第 30 条 · 责令改正事项核对](条文补录14035.lean#L131) · [第 31 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L136) · [第 32 条 · 何时开始施行](条文补录14202.lean#L14) |
| [宁夏回族自治区气象灾害防御条例](原文/宁夏回族自治区气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L173) · [第 2 条 · 适用语境与履行义务](条文补录14123.lean#L980) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L228) · [第 4 条 · 适用语境与履行义务](条文补录14123.lean#L997) · [5](宁夏回族自治区气象灾害防御条例.lean#L11) · [第 6 条 · 适用语境与履行义务](条文补录14123.lean#L1014) · [第 7 条 · 适用语境与履行义务](条文补录14123.lean#L1031) · [第 8 条 · 适用语境与履行义务](条文补录14123.lean#L1048) · [第 9 条 · 同一记录办理事项核对](条文补录14006.lean#L123) · [第 10 条 · 逐项履行和适用性核对](条文补录14078.lean#L160) · [第 11 条 · 适用语境与履行义务](条文补录14123.lean#L1065) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L1099) · [第 13 条 · 加强工作力度核对](条文补录14098.lean#L65) · [第 14 条 · 适用语境与履行义务](条文补录14123.lean#L1082) · [第 15 条 · 机构身份与应办事项记录](条文补录14088.lean#L1378) · [第 16 条 · 适用语境与禁止行为](条文补录14123.lean#L1099) · [第 17 条 · 指定主体实际经办的核对](条文补录14075.lean#L1030) · [第 18 条 · 遵照依据核对](条文补录14017.lean#L64) · [第 19 条 · 机构身份与应办事项记录](条文补录14088.lean#L1396) · [第 20 条 · 适用语境与履行义务](条文补录14123.lean#L1116) · [第 21 条 · 适用语境与履行义务](条文补录14123.lean#L1133) · [第 22 条 · 适用语境与履行义务](条文补录14123.lean#L1150) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1739) · [第 24 条 · 完整前件与适用依据分支](条文补录14030.lean#L385) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L482) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L500) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L436) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L1116) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L1757) · [第 30 条 · 首项核对列明范围](条文补录17501.lean#L285) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L1133) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L708) · [第 33 条 · 刑事责任分支](条文补录14116.lean#L312) · [第 34 条 · 并列处理与改正命令](条文补录32302.lean#L8) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L725) · [36](宁夏回族自治区气象灾害防御条例.lean#L26) · [第 37 条 · 何时开始施行](条文补录14202.lean#L28) |
| [宁夏回族自治区水工程管理条例](原文/宁夏回族自治区水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L299) · [第 2 条 · 地域边界与适用事项比对](条文补录14869.lean#L56) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 4 条 · 机构身份与应办事项记录](条文补录14847.lean#L1054) · [第 5 条 · 明文义务的履行记录](条文补录19201.lean#L113) · [第 6 条 · 备选经办方的同案记录](条文补录14802.lean#L87) · [第 7 条 · 主语或事项与履行记录](条文补录14828.lean#L300) · [第 8 条 · 主语或事项与履行记录](条文补录14828.lean#L318) · [第 9 条 · 同一义务下的连续要求记录](条文补录14804.lean#L164) · [第 10 条 · 明列依据与办理记录核对](条文补录14803.lean#L26) · [第 11 条 · 机构身份与应办事项记录](条文补录14847.lean#L1072) · [第 12 条 · 职责主体与前置条件](条文补录19601.lean#L117) · [第 13 条 · 可选行为记录](条文补录14093.lean#L278) · [第 14 条 · 完整前件与应办分支](条文补录14819.lean#L436) · [第 15 条 · 适用语境与选择办理](条文补录14870.lean#L1286) · [第 16 条 · 两处明示条件及对应事项核对](条文补录14818.lean#L84) · [第 17 条 · 明确适用的标准或规范](条文补录25501.lean#L41) · [第 18 条 · 前件合读与禁止行为](条文补录15302.lean#L1775) · [第 19 条 · 适用语境与履行义务](条文补录14870.lean#L1303) · [第 20 条 · 报请批准或通过与结果记录](条文补录14865.lean#L30) · [第 21 条 · 明列经办方与办理记录](条文补录14802.lean#L102) · [第 22 条 · 禁令和禁令分句分别核对](条文补录14873.lean#L140) · [第 23 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L30) · [第 24 条 · 行政区域与归属范围](条文补录31601.lean#L98) · [第 25 条 · 明列经办方与办理记录](条文补录14802.lean#L117) · [第 26 条 · 特定区域内外与界线核定](条文补录31601.lean#L116) · [第 27 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1125) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L1793) · [第 29 条 · 事项发生阶段核对](条文补录14830.lean#L41) · [第 30 条 · 适用语境与履行义务](条文补录14870.lean#L1320) · [第 31 条 · 机构身份与应办事项记录](条文补录14847.lean#L1090) · [第 32 条 · 单独分句中的履行义务](条文补录16401.lean#L497) · [33](宁夏回族自治区水工程管理条例.lean#L11) · [34](宁夏回族自治区水工程管理条例.lean#L33) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L458) · [第 36 条 · 工作措施与目标分列核对](条文补录14853.lean#L164) · [第 37 条 · 明列依据与办理记录核对](条文补录14803.lean#L41) · [第 38 条 · 单独分句中的履行义务](条文补录16401.lean#L515) · [第 39 条 · 处理依据转引核对](条文补录14032.lean#L1199) · [第 40 条 · 同版引条前件](条文补录14814.lean#L66) · [第 41 条 · 责令事项及前提核对](条文补录14821.lean#L857) · [第 42 条 · 责令事项及前提核对](条文补录14821.lean#L875) · [第 43 条 · 责令事项及前提核对](条文补录14032.lean#L1217) · [第 44 条 · 赔偿和致损归属核对](条文补录14821.lean#L893) · [第 45 条 · 条件许可行为](条文补录14099.lean#L103) · [第 46 条 · 处分对象及认定核对](条文补录14032.lean#L1235) · [第 47 条 · 参照依据与可比性记录](条文补录14065.lean#L1178) · [第 48 条 · 何时开始施行](条文补录14202.lean#L42) |
| [宁夏回族自治区水污染防治条例](原文/宁夏回族自治区水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1145) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L671) · [第 3 条 · 适用语境与履行义务](条文补录14123.lean#L1167) · [第 4 条 · 机构身份与应办事项记录](条文补录14088.lean#L1414) · [第 5 条 · 指定主体实际经办的核对](条文补录14075.lean#L1047) · [6](宁夏回族自治区水污染防治条例.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14088.lean#L1432) · [第 8 条 · 两项措施逐项核对](条文补录14100.lean#L1513) · [第 9 条 · 机构身份与应办事项记录](条文补录14088.lean#L1450) · [10](宁夏回族自治区水污染防治条例.lean#L26) · [第 11 条 · 机构身份与应办事项记录](条文补录14088.lean#L1468) · [第 12 条 · 适用语境与履行义务](条文补录14123.lean#L1184) · [第 13 条 · 适用语境与履行义务](条文补录14123.lean#L1201) · [第 14 条 · 转引依据与办理记录](条文补录14065.lean#L1194) · [第 15 条 · 适用语境与履行义务](条文补录14123.lean#L1218) · [第 16 条 · 机构身份与应办事项记录](条文补录14088.lean#L1486) · [第 17 条 · 机构身份与应办事项记录](条文补录14088.lean#L1504) · [第 18 条 · 主语或事项与履行记录](条文补录14043.lean#L1056) · [第 19 条 · 并列主体的禁止行为](条文补录14106.lean#L296) · [第 20 条 · 机构身份与应办事项记录](条文补录14088.lean#L1522) · [第 21 条 · 主语或事项与履行记录](条文补录14043.lean#L1074) · [第 22 条 · 前件合读与履行义务](条文补录15303.lean#L11) · [第 23 条 · 机构身份与应办事项记录](条文补录14088.lean#L1540) · [第 24 条 · 机构身份与应办事项记录](条文补录14088.lean#L1558) · [第 25 条 · 机构身份与应办事项记录](条文补录14088.lean#L1576) · [第 26 条 · 机构身份与应办事项记录](条文补录14088.lean#L1594) · [第 27 条 · 同一记录办理事项核对](条文补录14006.lean#L139) · [第 28 条 · 前件合读与履行义务](条文补录15303.lean#L29) · [第 29 条 · 前件合读与履行义务](条文补录15303.lean#L47) · [第 30 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L444) · [第 31 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L475) · [第 32 条 · 前件合读与履行义务](条文补录15303.lean#L65) · [第 33 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L164) · [第 34 条 · 限定方式与禁止行为](条文补录14123.lean#L1235) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L1150) · [第 36 条 · 机构身份与应办事项记录](条文补录14088.lean#L1612) · [第 37 条 · 机构身份与应办事项记录](条文补录14088.lean#L1630) · [第 38 条 · 机构身份与应办事项记录](条文补录14088.lean#L1648) · [第 39 条 · 完整前件与应办分支](条文补录14030.lean#L402) · [第 40 条 · 机构身份与应办事项记录](条文补录14088.lean#L1666) · [第 41 条 · 适用语境与履行义务](条文补录14123.lean#L1252) · [第 42 条 · 机构身份与应办事项记录](条文补录14088.lean#L1684) · [第 43 条 · 义务限定核对·共同参与](条文补录14108.lean#L180) · [第 44 条 · 机构身份与应办事项记录](条文补录14088.lean#L1702) · [第 45 条 · 转引依据与办理记录](条文补录14065.lean#L1210) · [第 46 条 · 遵照依据核对](条文补录14017.lean#L77) · [第 47 条 · 机构身份与应办事项记录](条文补录14088.lean#L1720) · [第 48 条 · 指定事件之后的办理记录](条文补录14049.lean#L698) · [第 49 条 · 单项政策用词核对](条文补录14103.lean#L124) · [第 50 条 · 处理依据转引核对](条文补录14032.lean#L1253) · [第 51 条 · 处分对象与直接责任核对](条文补录14038.lean#L155) · [第 52 条 · 何时开始施行](条文补录14202.lean#L56) |
| [宁夏回族自治区水资源管理条例](原文/宁夏回族自治区水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1163) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L686) · [第 3 条 · 制度运行与推行核对](条文补录14067.lean#L176) · [第 4 条 · 机构身份与应办事项记录](条文补录14088.lean#L1738) · [第 5 条 · 机构身份与应办事项记录](条文补录14088.lean#L1756) · [第 6 条 · 机构身份与职责记录](条文补录14088.lean#L1774) · [第 7 条 · 机构身份与应办事项记录](条文补录14088.lean#L1792) · [第 8 条 · 单项政策用词核对](条文补录14103.lean#L143) · [第 9 条 · 转引依据与办理记录](条文补录14065.lean#L1226) · [第 10 条 · 指定事件之后的办理记录](条文补录14049.lean#L714) · [11](宁夏回族自治区水资源管理条例.lean#L11) · [第 12 条 · 机构身份与应办事项记录](条文补录14089.lean#L10) · [第 13 条 · 机构身份与应办事项记录](条文补录14089.lean#L28) · [第 14 条 · 机构身份与应办事项记录](条文补录14089.lean#L46) · [第 15 条 · 事前手续条件分支](条文补录14026.lean#L41) · [第 16 条 · 主语或事项与履行记录](条文补录14043.lean#L1092) · [第 17 条 · 同句分段核对义务与义务](条文补录14096.lean#L660) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L518) · [第 19 条 · 指定事件之后的办理记录](条文补录14049.lean#L730) · [20](宁夏回族自治区水资源管理条例.lean#L27) · [第 21 条 · 完整前件与应办分支](条文补录14030.lean#L419) · [第 22 条 · 机构身份与应办事项记录](条文补录14089.lean#L64) · [第 23 条 · 机构身份与应办事项记录](条文补录14089.lean#L82) · [第 24 条 · 机构身份与应办事项记录](条文补录14089.lean#L100) · [第 25 条 · 机构身份与应办事项记录](条文补录14089.lean#L118) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 27 条 · 指定主体实际经办的核对](条文补录14075.lean#L1064) · [第 28 条 · 明列经办方与办理记录](条文补录14001.lean#L312) · [第 29 条 · 机构身份与应办事项记录](条文补录14089.lean#L136) · [第 30 条 · 同句分段核对禁止与禁止](条文补录14096.lean#L678) · [第 31 条 · 同句分段核对义务与义务](条文补录14096.lean#L696) · [第 32 条 · 会同机构与办理环节](条文补录14835.lean#L11) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L1167) · [第 34 条 · 义务和禁令分句分别核对](条文补录14130.lean#L268) · [第 35 条 · 适用语境与履行义务](条文补录14123.lean#L1269) · [第 36 条 · 机构身份与应办事项记录](条文补录14089.lean#L154) · [第 37 条 · 处分对象与直接责任核对](条文补录14038.lean#L171) · [第 38 条 · 列举情形择一核对](条文补录14010.lean#L263) · [第 39 条 · 责令事项及前提核对](条文补录14032.lean#L1271) · [第 40 条 · 何时开始施行](条文补录14202.lean#L70) |
| [宁夏回族自治区污染物排放管理条例](原文/宁夏回族自治区污染物排放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1181) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L701) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L246) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L172) · [第 5 条 · 机构身份与应办事项记录](条文补录14089.lean#L190) · [第 6 条 · 转引依据与办理记录](条文补录14065.lean#L1242) · [第 7 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L300) · [第 8 条 · 机构身份与应办事项记录](条文补录14089.lean#L208) · [第 9 条 · 指定主体实际经办的核对](条文补录14075.lean#L1081) · [第 10 条 · 机构身份与应办事项记录](条文补录14089.lean#L226) · [第 11 条 · 首项核对办理要求](条文补录17501.lean#L306) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L964) · [第 13 条 · 机构身份与应办事项记录](条文补录14089.lean#L244) · [第 14 条 · 适用语境与履行义务](条文补录14123.lean#L1286) · [第 15 条 · 条件与行为同案核对](条文补录14079.lean#L116) · [16](宁夏回族自治区污染物排放管理条例.lean#L11) · [17](宁夏回族自治区污染物排放管理条例.lean#L34) · [第 18 条 · 列举前两项分别核对](条文补录14053.lean#L181) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L533) · [第 20 条 · 列举前两项分别核对](条文补录14053.lean#L198) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L742) · [第 22 条 · 适用语境与履行义务](条文补录14123.lean#L1303) · [第 23 条 · 机构身份与应办事项记录](条文补录14089.lean#L262) · [第 24 条 · 义务限定核对·共同参与](条文补录14108.lean#L201) · [第 25 条 · 义务和义务分句分别核对](条文补录14130.lean#L284) · [第 26 条 · 制度建立和完善分项核对](条文补录14067.lean#L191) · [第 27 条 · 适用语境与履行义务](条文补录14123.lean#L1320) · [第 28 条 · 处分对象及认定核对](条文补录14032.lean#L1289) · [第 29 条 · 处理依据转引核对](条文补录14032.lean#L1307) · [第 30 条 · 何时开始施行](条文补录14202.lean#L84) |
| [宁夏回族自治区河湖管理保护条例](原文/宁夏回族自治区河湖管理保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1199) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L716) · [第 3 条 · 适用语境与履行义务](条文补录14123.lean#L1337) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L280) · [第 5 条 · 机构身份与职责记录](条文补录14089.lean#L298) · [第 6 条 · 机构身份与应办事项记录](条文补录14089.lean#L316) · [第 7 条 · 指定主体实际经办的核对](条文补录14075.lean#L1098) · [第 8 条 · 完整前件与应办分支](条文补录14030.lean#L436) · [第 9 条 · 工作措施与目标分列核对](条文补录14100.lean#L1532) · [第 10 条 · 明列经办方与办理记录](条文补录14001.lean#L327) · [第 11 条 · 工作措施与目标分列核对](条文补录14100.lean#L1551) · [第 12 条 · 机构身份与应办事项记录](条文补录14089.lean#L334) · [第 13 条 · 适用语境与履行义务](条文补录14123.lean#L1354) · [第 14 条 · 机构身份与应办事项记录](条文补录14089.lean#L352) · [第 15 条 · 机构身份与应办事项记录](条文补录14089.lean#L370) · [第 16 条 · 机构身份与应办事项记录](条文补录14089.lean#L388) · [17](宁夏回族自治区河湖管理保护条例.lean#L11) · [第 18 条 · 工作措施与目标分列核对](条文补录14100.lean#L1570) · [第 19 条 · 建立与健全事项](条文补录14071.lean#L51) · [20](宁夏回族自治区河湖管理保护条例.lean#L30) · [第 21 条 · 机构身份与应办事项记录](条文补录14089.lean#L406) · [第 22 条 · 机构身份与应办事项记录](条文补录14089.lean#L424) · [第 23 条 · 机构身份与应办事项记录](条文补录14089.lean#L442) · [第 24 条 · 加强工作力度核对](条文补录14098.lean#L78) · [第 25 条 · 追责前提及认定核对](条文补录14032.lean#L1325) · [第 26 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L47) · [第 27 条 · 处理依据转引核对](条文补录14032.lean#L1343) · [第 28 条 · 何时开始施行](条文补录14202.lean#L98) |
| [宁夏回族自治区法制宣传教育条例](原文/宁夏回族自治区法制宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L317) · [第 2 条 · 地域边界与适用事项比对](条文补录14869.lean#L71) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 4 条 · 适用语境与履行义务](条文补录14123.lean#L1371) · [第 5 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 6 条 · 机构身份与职责记录](条文补录14847.lean#L1108) · [第 7 条 · 适用语境与履行义务](条文补录14870.lean#L1337) · [第 8 条 · 同一义务下的连续要求记录](条文补录14804.lean#L181) · [第 9 条 · 机构身份与应办事项记录](条文补录14847.lean#L1126) · [第 10 条 · 前件合读与履行义务](条文补录15303.lean#L83) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1269) · [第 12 条 · 机构身份与应办事项记录](条文补录14847.lean#L1144) · [第 13 条 · 正向行为及其限定核对](条文补录14859.lean#L172) · [第 14 条 · 列举首项与共同条件之按项核对明列职责](条文补录18701.lean#L1146) · [第 15 条 · 机构身份与应办事项记录](条文补录14847.lean#L1162) · [第 16 条 · 机构身份与应办事项记录](条文补录14847.lean#L1180) · [17](宁夏回族自治区法制宣传教育条例.lean#L11) · [第 18 条 · 机构身份与应办事项记录](条文补录14847.lean#L1198) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L1184) · [第 20 条 · 适用语境与履行义务](条文补录14870.lean#L1354) · [第 21 条 · 机构身份与应办事项记录](条文补录14847.lean#L1216) · [第 22 条 · 制度运行与推行核对](条文补录14841.lean#L161) · [第 23 条 · 机构身份与应办事项记录](条文补录14847.lean#L1234) · [24](宁夏回族自治区法制宣传教育条例.lean#L28) · [第 25 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L96) · [第 26 条 · 机构身份与应办事项记录](条文补录14847.lean#L1252) · [第 27 条 · 机构身份与应办事项记录](条文补录14847.lean#L1270) · [第 28 条 · 机构身份与应办事项记录](条文补录14847.lean#L1288) · [第 29 条 · 主语或事项与履行记录](条文补录14828.lean#L336) · [第 30 条 · 处分对象及认定核对](条文补录14821.lean#L911) · [第 31 条 · 处分对象及认定核对](条文补录14821.lean#L929) · [第 32 条 · 何时开始施行](条文补录14202.lean#L112) |
| [宁夏回族自治区法律援助条例](原文/宁夏回族自治区法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1217) · [第 2 条 · 直接适用与事项核对](条文补录14012.lean#L67) · [第 3 条 · 并列工作原则逐项记录](条文补录14104.lean#L199) · [4](宁夏回族自治区法律援助条例.lean#L11) · [第 5 条 · 明列依据与办理记录核对](条文补录14002.lean#L41) · [第 6 条 · 机构身份与应办事项记录](条文补录14089.lean#L460) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L478) · [第 8 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1286) · [第 9 条 · 逐项权限核对](条文补录14077.lean#L12) · [第 10 条 · 指定主体实际经办的核对](条文补录14075.lean#L1115) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L759) · [第 12 条 · 列举情形择一核对](条文补录14010.lean#L277) · [第 13 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L555) · [第 14 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 15 条 · 列举前两项分别核对](条文补录14053.lean#L215) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [17](宁夏回族自治区法律援助条例.lean#L28) · [第 18 条 · 同句分段核对可选行为与义务](条文补录14096.lean#L714) · [第 19 条 · 机构身份与应办事项记录](条文补录14089.lean#L496) · [第 20 条 · 同句分段核对权利与义务](条文补录14096.lean#L732) · [第 21 条 · 机构身份与应办事项记录](条文补录14089.lean#L514) · [第 22 条 · 义务分支的明文例外](条文补录14127.lean#L30) · [第 23 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L981) · [第 24 条 · 同句分段核对可选行为与义务](条文补录14096.lean#L750) · [第 25 条 · 择一事由的触发](条文补录14045.lean#L1338) · [第 26 条 · 触发事实下的义务记录](条文补录14048.lean#L251) · [第 27 条 · 机构身份与应办事项记录](条文补录14089.lean#L532) · [第 28 条 · 触发事实下的可选路径记录](条文补录14048.lean#L268) · [第 29 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L793) · [第 30 条 · 机构身份与应办事项记录](条文补录14089.lean#L550) · [第 31 条 · 指定主体共同办理的核对](条文补录14075.lean#L1132) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L810) · [第 33 条 · 处分对象及认定核对](条文补录14032.lean#L1361) · [第 34 条 · 处理依据转引核对](条文补录14032.lean#L1379) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L998) · [第 36 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L114) · [第 37 条 · 何时开始施行](条文补录14202.lean#L126) |
| [宁夏回族自治区法治宣传教育条例](原文/宁夏回族自治区法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L335) · [第 2 条 · 地域边界与适用事项比对](条文补录14869.lean#L86) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1303) · [第 5 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L155) · [第 6 条 · 机构身份与职责记录](条文补录14089.lean#L568) · [第 7 条 · 适用语境与履行义务](条文补录14870.lean#L1371) · [第 8 条 · 同一义务下的连续要求记录](条文补录14804.lean#L198) · [第 9 条 · 机构身份与应办事项记录](条文补录14847.lean#L1306) · [第 10 条 · 前件合读与履行义务](条文补录15303.lean#L101) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1320) · [第 12 条 · 机构身份与应办事项记录](条文补录14847.lean#L1324) · [13](宁夏回族自治区法治宣传教育条例.lean#L11) · [第 14 条 · 列举首项与共同条件之按项核对明列职责](条文补录18701.lean#L1167) · [第 15 条 · 机构身份与应办事项记录](条文补录14847.lean#L1342) · [第 16 条 · 机构身份与应办事项记录](条文补录14847.lean#L1360) · [第 17 条 · 机构身份与应办事项记录](条文补录14847.lean#L1378) · [第 18 条 · 机构身份与应办事项记录](条文补录14847.lean#L1396) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L1201) · [第 20 条 · 适用语境与履行义务](条文补录14870.lean#L1388) · [第 21 条 · 机构身份与应办事项记录](条文补录14089.lean#L586) · [第 22 条 · 制度运行与推行核对](条文补录14841.lean#L176) · [第 23 条 · 机构身份与应办事项记录](条文补录14847.lean#L1414) · [24](宁夏回族自治区法治宣传教育条例.lean#L36) · [第 25 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L118) · [第 26 条 · 机构身份与应办事项记录](条文补录14847.lean#L1432) · [第 27 条 · 机构身份与应办事项记录](条文补录14847.lean#L1450) · [第 28 条 · 机构身份与应办事项记录](条文补录14847.lean#L1468) · [第 29 条 · 主语或事项与履行记录](条文补录14043.lean#L1110) · [第 30 条 · 处分对象及认定核对](条文补录14821.lean#L947) · [第 31 条 · 处分对象及认定核对](条文补录14032.lean#L1397) · [第 32 条 · 何时开始施行](条文补录14202.lean#L140) |
| [宁夏回族自治区测绘管理条例](原文/宁夏回族自治区测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L353) · [第 2 条 · 适用语境与履行义务](条文补录14870.lean#L1405) · [第 3 条 · 指定主体实际经办的核对](条文补录14844.lean#L401) · [第 4 条 · 同一义务下的连续要求记录](条文补录14804.lean#L215) · [第 5 条 · 并列主体的行为义务](条文补录14856.lean#L131) · [第 6 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L1188) · [第 7 条 · 同句分段核对义务与义务](条文补录14849.lean#L336) · [第 8 条 · 指定主体实际经办的核对](条文补录14075.lean#L1149) · [第 9 条 · 适用语境与履行义务](条文补录14123.lean#L1388) · [第 10 条 · 完整前件与应办分支](条文补录14819.lean#L453) · [第 11 条 · 主语或事项与履行记录](条文补录14828.lean#L354) · [第 12 条 · 报请批准或通过与结果记录](条文补录14115.lean#L115) · [13](宁夏回族自治区测绘管理条例.lean#L11) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L827) · [第 15 条 · 适用语境与履行义务](条文补录14870.lean#L1422) · [第 16 条 · 限定方式与禁止行为](条文补录14123.lean#L1405) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L119) · [第 18 条 · 完整前件与应办分支](条文补录14030.lean#L453) · [第 19 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L642) · [20](宁夏回族自治区测绘管理条例.lean#L28) · [第 21 条 · 适用语境与履行义务](条文补录14870.lean#L1439) · [第 22 条 · 前件合读与履行义务](条文补录15303.lean#L137) · [第 23 条 · 适用语境与履行义务](条文补录14123.lean#L1422) · [第 24 条 · 前件合读与履行义务](条文补录15303.lean#L155) · [第 25 条 · 明确要求的前件与履行记录](条文补录17201.lean#L536) · [第 26 条 · 适用语境与履行义务](条文补录14123.lean#L1439) · [第 27 条 · 指定事件之后的办理记录](条文补录14049.lean#L746) · [第 28 条 · 同一义务下的连续要求记录](条文补录14804.lean#L232) · [第 29 条 · 明示承办与办理环节](条文补录14013.lean#L58) · [第 30 条 · 明列事项的承办核对](条文补录14056.lean#L80) · [第 31 条 · 适用语境与禁止行为](条文补录14870.lean#L1456) · [第 32 条 · 并列主体义务核对](条文补录14857.lean#L11) · [第 33 条 · 机构身份与应办事项记录](条文补录14089.lean#L604) · [第 34 条 · 责令事项及前提核对](条文补录14821.lean#L965) · [第 35 条 · 责令事项及前提核对](条文补录14032.lean#L1415) · [第 36 条 · 责令事项及前提核对](条文补录14821.lean#L983) · [第 37 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L118) · [第 38 条 · 损害赔偿的分支记录](条文补录19101.lean#L154) · [第 39 条 · 明示承办与办理环节](条文补录14013.lean#L74) · [第 40 条 · 完整前件与可选分支](条文补录14819.lean#L470) · [第 41 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L232) · [第 42 条 · 分项释义同一对象核对](条文补录14129.lean#L71) · [第 43 条 · 何时开始施行](条文补录14202.lean#L154) |
| [宁夏回族自治区清真食品管理条例](原文/宁夏回族自治区清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1235) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L264) · [第 3 条 · 适用语境与履行义务](条文补录14123.lean#L1456) · [第 4 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L28) · [第 5 条 · 正向行为及其限定核对](条文补录14109.lean#L620) · [6](宁夏回族自治区清真食品管理条例.lean#L11) · [第 7 条 · 工作措施与目标分列核对](条文补录14100.lean#L1589) · [第 8 条 · 并列主体的禁止行为](条文补录14106.lean#L311) · [第 9 条 · 完整前件与应办分支](条文补录14030.lean#L470) · [第 10 条 · 适用语境与履行义务](条文补录14123.lean#L1473) · [第 11 条 · 机构身份与应办事项记录](条文补录14089.lean#L622) · [第 12 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L170) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L453) · [第 14 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L193) · [第 15 条 · 遵照依据核对](条文补录14017.lean#L90) · [第 16 条 · 同句分段核对义务与义务](条文补录14096.lean#L768) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L173) · [第 18 条 · 适用语境与履行义务](条文补录14123.lean#L1490) · [第 19 条 · 适用语境与禁止行为](条文补录14123.lean#L1507) · [第 20 条 · 同一事项中的两类活动记录](条文补录35001.lean#L46) · [第 21 条 · 分句条件禁止](条文补录14018.lean#L92) · [第 22 条 · 单项禁止记录核对](条文补录14015.lean#L192) · [第 23 条 · 完整前件与应办分支](条文补录14030.lean#L487) · [第 24 条 · 分句条件禁止](条文补录14018.lean#L105) · [第 25 条 · 机构身份与应办事项记录](条文补录14089.lean#L640) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L658) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1015) · [第 28 条 · 及时办理](条文补录14105.lean#L104) · [第 29 条 · 机构身份与应办事项记录](条文补录14089.lean#L676) · [第 30 条 · 处罚条件及认定核对](条文补录14032.lean#L1433) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L713) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L476) · [第 33 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L234) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L731) · [第 35 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L42) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L749) · [第 37 条 · 处罚条件及认定核对](条文补录14032.lean#L1451) · [第 38 条 · 责令事项及前提核对](条文补录14032.lean#L1469) · [第 39 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L136) · [第 40 条 · 责任承担和处理环节的核对](条文补录32303.lean#L8) · [第 41 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L76) · [第 42 条 · 处罚条件及认定核对](条文补录14032.lean#L1487) · [第 43 条 · 处罚条件及认定核对](条文补录14032.lean#L1505) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L572) · [45](宁夏回族自治区清真食品管理条例.lean#L32) · [第 46 条 · 处分对象及认定核对](条文补录14032.lean#L1523) · [第 47 条 · 完整前件与应办分支](条文补录14030.lean#L504) · [第 48 条 · 何时开始施行](条文补录14202.lean#L168) |
| [宁夏回族自治区湿地保护条例](原文/宁夏回族自治区湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 完整前件与适用依据分支](条文补录14030.lean#L521) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L554) · [第 4 条 · 适用语境与履行义务](条文补录14123.lean#L1524) · [第 5 条 · 机构身份与职责记录](条文补录14089.lean#L694) · [6](宁夏回族自治区湿地保护条例.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L712) · [第 8 条 · 前件合读与履行义务](条文补录15303.lean#L191) · [第 9 条 · 机构身份与应办事项记录](条文补录14089.lean#L730) · [第 10 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1337) · [第 11 条 · 履行时间限定核对](条文补录14005.lean#L42) · [第 12 条 · 机构身份与应办事项记录](条文补录14089.lean#L748) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L209) · [第 14 条 · 适用语境与履行义务](条文补录14123.lean#L1541) · [第 15 条 · 机构身份与应办事项记录](条文补录14089.lean#L766) · [第 16 条 · 指定主体共同办理的核对](条文补录14075.lean#L1166) · [第 17 条 · 适用语境与履行义务](条文补录14123.lean#L1558) · [第 18 条 · 报请批准或通过与结果记录](条文补录15003.lean#L13) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 20 条 · 并列主体的禁止行为](条文补录14106.lean#L326) · [第 21 条 · 适用语境与履行义务](条文补录14123.lean#L1575) · [第 22 条 · 机构身份与应办事项记录](条文补录14089.lean#L784) · [第 23 条 · 机构身份与应办事项记录](条文补录14089.lean#L802) · [第 24 条 · 机构身份与应办事项记录](条文补录14089.lean#L820) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L506) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L838) · [第 27 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1032) · [28](宁夏回族自治区湿地保护条例.lean#L27) · [第 29 条 · 正向行为及其限定核对](条文补录14109.lean#L636) · [第 30 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L176) · [第 31 条 · 完整前件与禁止分支](条文补录14030.lean#L538) · [第 32 条 · 限定方式与履行义务](条文补录14123.lean#L1592) · [第 33 条 · 完整前件与禁止分支](条文补录14030.lean#L555) · [第 34 条 · 义务限定核对·依据或标准](条文补录14108.lean#L222) · [第 35 条 · 处罚条件及认定核对](条文补录14032.lean#L1541) · [第 36 条 · 责令事项及前提核对](条文补录14032.lean#L1559) · [第 37 条 · 责令事项及前提核对](条文补录14032.lean#L1577) · [第 38 条 · 处分对象及认定核对](条文补录14032.lean#L1595) · [第 39 条 · 何时开始施行](条文补录14202.lean#L182) |
| [宁夏回族自治区烟花爆竹安全管理条例](原文/宁夏回族自治区烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8) | 32 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L179) · [第 3 条 · 分项核对（定义中的用途条件）](条文补录47102.lean#L7) · [第 4 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L95) · [第 5 条 · 明示义务主体与共同条件](条文补录27201.lean#L177) · [第 6 条 · 履行时间限定核对](条文补录14805.lean#L26) · [7](宁夏回族自治区烟花爆竹安全管理条例.lean#L11) · [第 8 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 9 条 · 行为限制对象与共同例外](条文补录27201.lean#L198) · [第 10 条 · 明确适用的标准或规范](条文补录25501.lean#L57) · [第 11 条 · 列举的两种以上主体身份](条文补录31801.lean#L37) · [第 12 条 · 条款中的公民权益与法定事项](条文补录47103.lean#L7) · [第 13 条 · 明示义务主体与共同条件](条文补录27201.lean#L219) · [第 14 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L95) · [第 15 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L216) · [第 16 条 · 适用语境与履行义务](条文补录14870.lean#L1473) · [第 17 条 · 地方制度与区域适用事项](条文补录41401.lean#L296) · [第 18 条 · 两类标准或规定的适用分支](条文补录31301.lean#L94) · [第 19 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L189) · [第 20 条 · 地方制度与区域适用事项](条文补录41401.lean#L313) · [第 21 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L207) · [第 22 条 · 分项核对（燃放禁令兜底项）](条文补录46402.lean#L7) · [第 23 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L197) · [第 24 条 · 处理依据转引核对](条文补录14402.lean#L29) · [第 25 条 · 列举的两种以上主体身份](条文补录31801.lean#L52) · [第 26 条 · 本法规的违反与遵守](条文补录32602.lean#L8) · [第 27 条 · 治安管理处罚转引记录](条文补录19101.lean#L172) · [第 28 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L190) · [第 29 条 · 处分对象及认定核对](条文补录14821.lean#L1001) · [30](宁夏回族自治区烟花爆竹安全管理条例.lean#L28) · [第 31 条 · 条文明列的对象与对应事项](条文补录46401.lean#L126) · [第 32 条 · 何时开始施行](条文补录14403.lean#L56) |
| [宁夏回族自治区燃气管理条例](原文/宁夏回族自治区燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea) | 57 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L191) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L193) · [第 3 条 · 适用语境与履行义务](条文补录14123.lean#L1609) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L856) · [第 5 条 · 前件合读与履行义务](条文补录15303.lean#L227) · [第 6 条 · 对字限定与同案行为核对](条文补录14020.lean#L101) · [第 7 条 · 两项措施逐项核对](条文补录14100.lean#L1608) · [第 8 条 · 机构身份与应办事项记录](条文补录14089.lean#L874) · [第 9 条 · 同句分段核对禁止与义务](条文补录14096.lean#L786) · [第 10 条 · 机构身份与应办事项记录](条文补录14089.lean#L892) · [第 11 条 · 适用语境与履行义务](条文补录14123.lean#L1626) · [第 12 条 · 同句分段核对义务与义务](条文补录14096.lean#L804) · [第 13 条 · 适用语境与履行义务](条文补录14123.lean#L1643) · [第 14 条 · 正向行为及其限定核对](条文补录14109.lean#L652) · [第 15 条 · 适用语境与履行义务](条文补录14123.lean#L1660) · [第 16 条 · 适用语境与履行义务](条文补录14123.lean#L1677) · [第 17 条 · 机构身份与应办事项记录](条文补录14089.lean#L910) · [第 18 条 · 列举禁令的行为命中](条文补录14045.lean#L1355) · [第 19 条 · 工作措施与目标分列核对](条文补录14100.lean#L1627) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L844) · [第 21 条 · 指定主体实际经办的核对](条文补录14075.lean#L1183) · [第 22 条 · 前件合读与履行义务](条文补录15303.lean#L245) · [23](宁夏回族自治区燃气管理条例.lean#L11) · [第 24 条 · 同句分段核对义务与禁止](条文补录14096.lean#L822) · [第 25 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1354) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L928) · [第 27 条 · 条件与行为同案核对](条文补录14079.lean#L131) · [第 28 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L861) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L878) · [第 30 条 · 前件合读与履行义务](条文补录15303.lean#L263) · [第 31 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L249) · [第 32 条 · 明列经办方与办理记录](条文补录14001.lean#L342) · [第 33 条 · 适用语境与履行义务](条文补录14123.lean#L1694) · [第 34 条 · 前件合读与履行义务](条文补录15303.lean#L281) · [第 35 条 · 指定主体实际经办的核对](条文补录14075.lean#L1200) · [第 36 条 · 条件与行为同案核对](条文补录14079.lean#L146) · [第 37 条 · 履行时间限定核对](条文补录14005.lean#L58) · [第 38 条 · 前件合读与履行义务](条文补录15303.lean#L299) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L1218) · [第 40 条 · 前件合读与履行义务](条文补录15303.lean#L317) · [第 41 条 · 前件合读与履行义务](条文补录15303.lean#L335) · [第 42 条 · 前一环节结束后的事项时序](条文补录14862.lean#L12) · [第 43 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L181) · [第 44 条 · 前件合读与履行义务](条文补录15303.lean#L353) · [第 45 条 · 两项措施逐项核对](条文补录14100.lean#L1646) · [第 46 条 · 制定文件](条文补录14071.lean#L64) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L1235) · [第 48 条 · 机构身份与应办事项记录](条文补录14089.lean#L946) · [第 49 条 · 机构身份与应办事项记录](条文补录14089.lean#L964) · [第 50 条 · 处分对象及认定核对](条文补录14032.lean#L1613) · [51](宁夏回族自治区燃气管理条例.lean#L26) · [第 52 条 · 列举情形择一核对](条文补录14010.lean#L291) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L895) · [第 54 条 · 刑事责任分支](条文补录14116.lean#L325) · [第 55 条 · 处理依据转引核对](条文补录14032.lean#L1631) · [第 56 条 · 释义及其明列示例核对](条文补录14129.lean#L86) · [第 57 条 · 何时开始施行](条文补录14202.lean#L196) |
| [宁夏回族自治区爱国卫生工作条例](原文/宁夏回族自治区爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b) | 52 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L731) · [第 3 条 · 前件合读与履行义务](条文补录15303.lean#L371) · [4](宁夏回族自治区爱国卫生工作条例.lean#L11) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L1049) · [第 6 条 · 前件合读与履行义务](条文补录15303.lean#L389) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L982) · [第 8 条 · 适用语境与履行义务](条文补录14124.lean#L11) · [第 9 条 · 机构身份与可选事项记录](条文补录14089.lean#L1000) · [第 10 条 · 机构身份与应办事项记录](条文补录14089.lean#L1018) · [第 11 条 · 主语或事项与履行记录](条文补录14043.lean#L1128) · [第 12 条 · 工作措施与目标分列核对](条文补录14100.lean#L1665) · [第 13 条 · 遵照依据核对](条文补录14017.lean#L103) · [第 14 条 · 机构身份与应办事项记录](条文补录14089.lean#L1036) · [第 15 条 · 同句分段核对义务与禁止](条文补录14096.lean#L840) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L912) · [第 17 条 · 机构身份与应办事项记录](条文补录14089.lean#L1054) · [第 18 条 · 机构身份与应办事项记录](条文补录14089.lean#L1072) · [第 19 条 · 并列主体的禁止行为](条文补录14106.lean#L341) · [第 20 条 · 禁止分支的明文例外](条文补录14127.lean#L48) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L470) · [第 22 条 · 前件合读与履行义务](条文补录15303.lean#L407) · [第 23 条 · 前件合读与履行义务](条文补录15303.lean#L425) · [第 24 条 · 列举的两种以上主体身份](条文补录31801.lean#L67) · [第 25 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 26 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L225) · [第 27 条 · 明示义务主体与共同条件](条文补录27201.lean#L240) · [第 28 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L135) · [第 29 条 · 条文主体的义务与禁止类型](条文补录32402.lean#L48) · [第 30 条 · 机构身份与应办事项记录](条文补录14089.lean#L1090) · [第 31 条 · 明列依据与办理记录核对](条文补录14002.lean#L56) · [第 32 条 · 机构身份与应办事项记录](条文补录14089.lean#L1108) · [第 33 条 · 列举事项的分项归属](条文补录14045.lean#L1372) · [第 34 条 · 适用语境与履行义务](条文补录14124.lean#L28) · [第 35 条 · 机构身份与应办事项记录](条文补录14089.lean#L1126) · [第 36 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1066) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L929) · [第 38 条 · 单项禁止记录核对](条文补录14015.lean#L212) · [第 39 条 · 机构身份与应办事项记录](条文补录14089.lean#L1144) · [第 40 条 · 制度建立和完善分项核对](条文补录14067.lean#L206) · [41](宁夏回族自治区爱国卫生工作条例.lean#L28) · [第 42 条 · 机构身份与应办事项记录](条文补录14089.lean#L1162) · [第 43 条 · 适用语境与履行义务](条文补录14124.lean#L45) · [第 44 条 · 机构身份与应办事项记录](条文补录14089.lean#L1180) · [第 45 条 · 适用语境与履行义务](条文补录14124.lean#L62) · [第 46 条 · 处理依据转引核对](条文补录14032.lean#L1649) · [第 47 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L266) · [第 48 条 · 责令事项及前提核对](条文补录14032.lean#L1667) · [第 49 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L154) · [第 50 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L172) · [第 51 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L208) · [第 52 条 · 何时开始施行](条文补录27401.lean#L14) |
| [宁夏回族自治区物业管理条例](原文/宁夏回族自治区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f) | 59 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1253) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L746) · [第 3 条 · 指定主体实际经办的核对](条文补录14075.lean#L1217) · [第 4 条 · 完整前件与应办分支](条文补录14030.lean#L572) · [第 5 条 · 转引依据与办理记录](条文补录14065.lean#L1258) · [第 6 条 · 逐项要求的履行记录](条文补录14045.lean#L1389) · [第 7 条 · 指定主体实际经办的核对](条文补录14075.lean#L1234) · [第 8 条 · 机构身份与可选事项记录](条文补录14089.lean#L1198) · [第 9 条 · 义务和义务分句分别核对](条文补录14130.lean#L300) · [第 10 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 11 条 · 指定主体实际经办的核对](条文补录14075.lean#L1251) · [第 12 条 · 指定事件之前的办理记录](条文补录14049.lean#L762) · [第 13 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L589) · [14](宁夏回族自治区物业管理条例.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14089.lean#L1216) · [第 16 条 · 职责清单中适用项目的记录](条文补录14045.lean#L1406) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1083) · [第 18 条 · 机构身份与应办事项记录](条文补录14089.lean#L1234) · [第 19 条 · 后续条件和初始情形分开核对](条文补录14028.lean#L660) · [第 20 条 · 适用语境与选择办理](条文补录14124.lean#L79) · [第 21 条 · 逐项要求的履行记录](条文补录14045.lean#L1423) · [第 22 条 · 追责前提及认定核对](条文补录14032.lean#L1685) · [第 23 条 · 义务分支的明文例外](条文补录14127.lean#L66) · [第 24 条 · 单项禁止记录核对](条文补录14015.lean#L232) · [第 25 条 · 完整前件与可选分支](条文补录14030.lean#L589) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L1252) · [第 27 条 · 完整前件与应办分支](条文补录14030.lean#L606) · [第 28 条 · 指定主体共同办理的核对](条文补录14075.lean#L1268) · [第 29 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 30 条 · 前件合读与履行义务](条文补录15303.lean#L443) · [第 31 条 · 完整前件与行权分支](条文补录14030.lean#L623) · [第 32 条 · 转引依据与办理记录](条文补录14065.lean#L1274) · [第 33 条 · 适用语境与履行义务](条文补录14124.lean#L96) · [34](宁夏回族自治区物业管理条例.lean#L35) · [第 35 条 · 机构身份与应办事项记录](条文补录14089.lean#L1270) · [第 36 条 · 完整前件与应办分支](条文补录14030.lean#L640) · [第 37 条 · 适用语境与履行义务](条文补录14124.lean#L113) · [第 38 条 · 指定事件之前的办理记录](条文补录14049.lean#L778) · [第 39 条 · 完整前件与禁止分支](条文补录14030.lean#L657) · [第 40 条 · 机构身份与应办事项记录](条文补录14089.lean#L1288) · [第 41 条 · 条件与行为同案核对](条文补录14079.lean#L161) · [第 42 条 · 适用语境与履行义务](条文补录14124.lean#L130) · [第 43 条 · 可选行为记录](条文补录14848.lean#L88) · [第 44 条 · 同句分段核对义务与禁止](条文补录14096.lean#L858) · [第 45 条 · 适用语境与履行义务](条文补录14124.lean#L147) · [第 46 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L181) · [第 47 条 · 机构身份与应办事项记录](条文补录14089.lean#L1306) · [第 48 条 · 机构身份与应办事项记录](条文补录14089.lean#L1324) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L767) · [第 50 条 · 责令事项及前提核对](条文补录14032.lean#L1703) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L785) · [第 52 条 · 责令事项及前提核对](条文补录14032.lean#L1721) · [第 53 条 · 责令限期改正事项核对](条文补录14035.lean#L146) · [第 54 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L198) · [第 55 条 · 后续条件和初始情形分开核对](条文补录14028.lean#L678) · [第 56 条 · 处分对象及认定核对](条文补录14032.lean#L1739) · [第 57 条 · 处理依据转引核对](条文补录14032.lean#L1757) · [第 58 条 · 首项核对列明范围](条文补录17501.lean#L327) · [第 59 条 · 何时开始施行](条文补录14202.lean#L210) |
| [宁夏回族自治区生态保护红线管理条例](原文/宁夏回族自治区生态保护红线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1271) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L761) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L282) · [第 4 条 · 适用语境与履行义务](条文补录14124.lean#L164) · [第 5 条 · 机构身份与职责记录](条文补录14089.lean#L1342) · [第 6 条 · 机构身份与应办事项记录](条文补录14089.lean#L1360) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L1378) · [第 8 条 · 同句分段核对权利与义务](条文补录14096.lean#L876) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1100) · [第 10 条 · 前一环节结束后的事项时序](条文补录14111.lean#L48) · [第 11 条 · 限定方式与禁止行为](条文补录14124.lean#L181) · [第 12 条 · 机构身份与应办事项记录](条文补录14089.lean#L1396) · [第 13 条 · 机构身份与应办事项记录](条文补录14089.lean#L1414) · [第 14 条 · 机构身份与应办事项记录](条文补录14089.lean#L1432) · [第 15 条 · 明列依据与办理记录核对](条文补录14002.lean#L71) · [16](宁夏回族自治区生态保护红线管理条例.lean#L11) · [第 17 条 · 完整前件与适用依据分支](条文补录14030.lean#L674) · [第 18 条 · 机构身份与应办事项记录](条文补录14089.lean#L1450) · [第 19 条 · 前件合读与履行义务](条文补录15303.lean#L461) · [第 20 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1371) · [第 21 条 · 明示办理依据和办理记录](条文补录14016.lean#L182) · [第 22 条 · 适用语境与履行义务](条文补录14124.lean#L198) · [第 23 条 · 适用语境与履行义务](条文补录14124.lean#L215) · [第 24 条 · 指定主体实际经办的核对](条文补录14075.lean#L1285) · [第 25 条 · 机构身份与应办事项记录](条文补录14089.lean#L1468) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L1486) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L1252) · [第 28 条 · 赔偿和致损归属核对](条文补录14032.lean#L1775) · [29](宁夏回族自治区生态保护红线管理条例.lean#L25) · [第 30 条 · 处分对象与直接责任核对](条文补录14038.lean#L187) · [第 31 条 · 何时开始施行](条文补录14202.lean#L224) |
| [宁夏回族自治区生态环境保护条例](原文/宁夏回族自治区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1289) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L776) · [第 3 条 · 适用语境与履行义务](条文补录14124.lean#L232) · [第 4 条 · 机构身份与应办事项记录](条文补录14089.lean#L1504) · [第 5 条 · 制度建立和完善分项核对](条文补录14067.lean#L221) · [第 6 条 · 指定主体实际经办的核对](条文补录14075.lean#L1302) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L1522) · [第 8 条 · 转引依据与办理记录](条文补录14065.lean#L1290) · [第 9 条 · 转引依据与办理记录](条文补录14065.lean#L1306) · [第 10 条 · 转引依据与办理记录](条文补录14065.lean#L1322) · [第 11 条 · 会同办理义务核对](条文补录14034.lean#L12) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L946) · [第 13 条 · 机构身份与应办事项记录](条文补录14089.lean#L1540) · [第 14 条 · 适用语境与履行义务](条文补录14124.lean#L249) · [15](宁夏回族自治区生态环境保护条例.lean#L11) · [16](宁夏回族自治区生态环境保护条例.lean#L30) · [第 17 条 · 机构身份与应办事项记录](条文补录14089.lean#L1558) · [第 18 条 · 主语或事项与履行记录](条文补录14043.lean#L1146) · [第 19 条 · 适用语境与行使权利](条文补录14124.lean#L266) · [第 20 条 · 指定主体实际经办的核对](条文补录14075.lean#L1319) · [第 21 条 · 适用语境与履行义务](条文补录14124.lean#L283) · [第 22 条 · 适用语境与履行义务](条文补录14124.lean#L300) · [第 23 条 · 转引依据与办理记录](条文补录14065.lean#L1338) · [第 24 条 · 适用语境与履行义务](条文补录14124.lean#L317) · [第 25 条 · 加强工作](条文补录14007.lean#L38) · [第 26 条 · 机构身份与应办事项记录](条文补录14089.lean#L1576) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L551) · [第 28 条 · 前件合读与履行义务](条文补录15303.lean#L479) · [第 29 条 · 正向行为及其限定核对](条文补录14109.lean#L668) · [第 30 条 · 转引依据与办理记录](条文补录14065.lean#L1354) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L569) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L963) · [第 33 条 · 主语或事项与履行记录](条文补录14043.lean#L1164) · [第 34 条 · 同句分段核对义务与禁止](条文补录14096.lean#L894) · [第 35 条 · 主语或事项与履行记录](条文补录14043.lean#L1182) · [第 36 条 · 前件合读与履行义务](条文补录15303.lean#L497) · [第 37 条 · 适用语境与履行义务](条文补录14124.lean#L334) · [第 38 条 · 机构身份与应办事项记录](条文补录14089.lean#L1594) · [第 39 条 · 机构身份与应办事项记录](条文补录14089.lean#L1612) · [第 40 条 · 纳入或列入事项](条文补录14071.lean#L77) · [第 41 条 · 适用语境与履行义务](条文补录14124.lean#L351) · [第 42 条 · 首项核对办理要求](条文补录17501.lean#L348) · [第 43 条 · 履行时间限定核对](条文补录14005.lean#L74) · [第 44 条 · 适用语境与履行义务](条文补录14124.lean#L368) · [第 45 条 · 机构身份与应办事项记录](条文补录14089.lean#L1630) · [第 46 条 · 指定主体共同办理的核对](条文补录14075.lean#L1336) · [第 47 条 · 机构身份与应办事项记录](条文补录14089.lean#L1648) · [第 48 条 · 完整前件与应办分支](条文补录14030.lean#L691) · [第 49 条 · 及时办理](条文补录14105.lean#L117) · [第 50 条 · 处理依据转引核对](条文补录14032.lean#L1793) · [第 51 条 · 处分对象及认定核对](条文补录14033.lean#L11) · [第 52 条 · 何时开始施行](条文补录14202.lean#L238) |
| [宁夏回族自治区生态环境教育条例](原文/宁夏回族自治区生态环境教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1307) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L791) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L300) · [第 4 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L218) · [第 5 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1388) · [第 6 条 · 逐年活动指定周核对](条文补录14011.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14089.lean#L1666) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1117) · [第 9 条 · 机构身份与应办事项记录](条文补录14089.lean#L1684) · [第 10 条 · 将字限定与同案行为核对](条文补录14020.lean#L116) · [第 11 条 · 结合情形核对](条文补录14017.lean#L116) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L1269) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L1286) · [第 14 条 · 适用语境与履行义务](条文补录14124.lean#L385) · [第 15 条 · 机构身份与应办事项记录](条文补录14089.lean#L1702) · [第 16 条 · 适用语境与履行义务](条文补录14124.lean#L402) · [第 17 条 · 机构身份与应办事项记录](条文补录14089.lean#L1720) · [第 18 条 · 适用语境与履行义务](条文补录14124.lean#L419) · [第 19 条 · 适用语境与履行义务](条文补录14124.lean#L436) · [第 20 条 · 机构身份与应办事项记录](条文补录14089.lean#L1738) · [21](宁夏回族自治区生态环境教育条例.lean#L11) · [第 22 条 · 应为事项正反记录核对](条文补录14027.lean#L112) · [第 23 条 · 适用语境与履行义务](条文补录14124.lean#L453) · [第 24 条 · 机构身份与应办事项记录](条文补录14089.lean#L1756) · [第 25 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1405) · [26](宁夏回族自治区生态环境教育条例.lean#L31) · [第 27 条 · 机构身份与应办事项记录](条文补录14089.lean#L1774) · [第 28 条 · 明示承办与办理环节](条文补录14013.lean#L90) · [第 29 条 · 机构身份与应办事项记录](条文补录14089.lean#L1792) · [第 30 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1134) · [第 31 条 · 后续条件和初始情形分开核对](条文补录14028.lean#L696) · [第 32 条 · 何时开始施行](条文补录14202.lean#L252) |
| [宁夏回族自治区生活饮用水卫生监督管理条例](原文/宁夏回族自治区生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25) | 44 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L806) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [4](宁夏回族自治区生活饮用水卫生监督管理条例.lean#L11) · [第 5 条 · 机构身份与职责记录](条文补录14090.lean#L10) · [第 6 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1422) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L28) · [第 8 条 · 指定事件之后的办理记录](条文补录14049.lean#L794) · [第 9 条 · 适用语境与履行义务](条文补录14124.lean#L470) · [第 10 条 · 完整前件与禁止分支](条文补录14030.lean#L708) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L487) · [第 12 条 · 前件合读与选择办理](条文补录15303.lean#L515) · [第 13 条 · 地方制度与区域适用事项](条文补录41401.lean#L330) · [第 14 条 · 适用语境与选择办理](条文补录14124.lean#L487) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L980) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L997) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L533) · [第 18 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L714) · [第 19 条 · 限定方式与履行义务](条文补录14870.lean#L1490) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L551) · [第 21 条 · 正向行为及其限定核对](条文补录14109.lean#L684) · [第 22 条 · 适用语境与履行义务](条文补录14124.lean#L504) · [第 23 条 · 前件合读与履行义务](条文补录15303.lean#L569) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L572) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L1303) · [第 26 条 · 前件合读与履行义务](条文补录15303.lean#L587) · [第 27 条 · 向特定机关报告或申请](条文补录29201.lean#L134) · [第 28 条 · 前件合读与履行义务](条文补录15303.lean#L605) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L606) · [第 30 条 · 适用语境与履行义务](条文补录14124.lean#L521) · [第 31 条 · 分工和事项分别核对](条文补录14041.lean#L40) · [第 32 条 · 机构身份与应办事项记录](条文补录14090.lean#L46) · [第 33 条 · 前件合读与履行义务](条文补录15303.lean#L623) · [34](宁夏回族自治区生活饮用水卫生监督管理条例.lean#L27) · [第 35 条 · 处理依据转引核对](条文补录14033.lean#L29) · [第 36 条 · 处分对象及认定核对](条文补录14033.lean#L47) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L803) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1014) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1031) · [第 40 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L215) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1048) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L821) · [第 43 条 · 首项核对列明范围](条文补录17501.lean#L369) · [第 44 条 · 何时开始施行](条文补录14202.lean#L266) |
| [宁夏回族自治区电力设施保护条例](原文/宁夏回族自治区电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1325) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L318) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 5 条 · 机构身份与职责记录](条文补录14090.lean#L64) · [第 6 条 · 适用语境与履行义务](条文补录14124.lean#L538) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L1320) · [第 8 条 · 明文义务的履行记录](条文补录19201.lean#L130) · [9](宁夏回族自治区电力设施保护条例.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L82) · [第 11 条 · 直接禁止行为](条文补录14118.lean#L130) · [第 12 条 · 主语或事项与履行记录](条文补录14043.lean#L1200) · [第 13 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L29) · [14](宁夏回族自治区电力设施保护条例.lean#L30) · [第 15 条 · 转引依据与办理记录](条文补录14065.lean#L1370) · [第 16 条 · 同句分段核对可选行为与义务](条文补录14096.lean#L912) · [第 17 条 · 完整前件与应办分支](条文补录14030.lean#L725) · [第 18 条 · 列举禁令的行为命中](条文补录14045.lean#L1440) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L390) · [第 20 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 21 条 · 地方制度与区域适用事项](条文补录41401.lean#L347) · [第 22 条 · 地方制度与区域适用事项](条文补录41401.lean#L364) · [第 23 条 · 地方制度与区域适用事项](条文补录41401.lean#L381) · [第 24 条 · 同版术语与属类核对](条文补录14874.lean#L12) · [第 25 条 · 分项释义同一对象核对](条文补录14129.lean#L101) · [第 26 条 · 释义的正向归入](条文补录21201.lean#L100) · [第 27 条 · 适用语境与履行义务](条文补录14124.lean#L555) · [第 28 条 · 机构身份与应办事项记录](条文补录14090.lean#L100) · [第 29 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L79) · [第 30 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L1209) · [第 31 条 · 分项核对（标志牌保护）](条文补录46403.lean#L7) · [第 32 条 · 单独分句中的禁止行为](条文补录16401.lean#L587) · [第 33 条 · 地方制度与区域适用事项](条文补录41401.lean#L398) · [第 34 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L130) · [第 35 条 · 列举事项的分项归属](条文补录14045.lean#L1457) · [第 36 条 · 履行时间限定核对](条文补录14005.lean#L90) · [第 37 条 · 完整引文语境下的行使权利](条文补录17801.lean#L245) · [第 38 条 · 限定方式与履行义务](条文补录14124.lean#L572) · [第 39 条 · 适用语境与履行义务](条文补录14124.lean#L589) · [第 40 条 · 责令事项及前提核对](条文补录14033.lean#L65) · [第 41 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L12) · [第 42 条 · 责令事项及前提核对](条文补录14821.lean#L1019) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L839) · [第 44 条 · 赔偿和致损归属核对](条文补录14033.lean#L83) · [第 45 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L623) · [第 46 条 · 刑事责任分支](条文补录14116.lean#L338) · [第 47 条 · 条件许可行为](条文补录14099.lean#L116) · [第 48 条 · 责令事项及前提核对](条文补录14033.lean#L101) · [第 49 条 · 刑事责任分支](条文补录14116.lean#L351) · [第 50 条 · 何时开始施行](条文补录14202.lean#L280) |
| [宁夏回族自治区电动自行车管理规定](原文/宁夏回族自治区电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L209) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L821) · [第 3 条 · 机构身份与应办事项记录](条文补录14090.lean#L118) · [第 4 条 · 机构身份与职责记录](条文补录14847.lean#L1486) · [第 5 条 · 单独分句中的履行义务](条文补录16401.lean#L605) · [第 6 条 · 列举禁令的行为命中](条文补录14045.lean#L1474) · [第 7 条 · 适用语境与选择办理](条文补录14124.lean#L606) · [8](宁夏回族自治区电动自行车管理规定.lean#L11) · [第 9 条 · 同句分段核对义务与禁止](条文补录14849.lean#L354) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L1065) · [第 11 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1082) · [第 12 条 · 适用语境与履行义务](条文补录14124.lean#L623) · [第 13 条 · 机构身份与应办事项记录](条文补录14090.lean#L136) · [第 14 条 · 完整前件与可选分支](条文补录14030.lean#L742) · [第 15 条 · 适用语境与履行义务](条文补录14124.lean#L640) · [第 16 条 · 机构身份与应办事项记录](条文补录14090.lean#L154) · [第 17 条 · 同句分段核对义务与禁止](条文补录14096.lean#L930) · [第 18 条 · 机构身份与应办事项记录](条文补录14090.lean#L172) · [第 19 条 · 明确要求的前件与履行记录](条文补录17201.lean#L590) · [第 20 条 · 适用语境与履行义务](条文补录14124.lean#L657) · [第 21 条 · 工作措施与目标分列核对](条文补录14853.lean#L183) · [第 22 条 · 刑事责任分支](条文补录14116.lean#L364) · [第 23 条 · 责令改正事项核对](条文补录14035.lean#L161) · [第 24 条 · 责令事项及前提核对](条文补录14033.lean#L119) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L857) · [第 26 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L283) · [第 27 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L232) · [第 28 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L249) · [29](宁夏回族自治区电动自行车管理规定.lean#L29) · [第 30 条 · 计量要求的包含式上限](条文补录14070.lean#L11) · [第 31 条 · 参照依据与可比性记录](条文补录14065.lean#L1386) · [第 32 条 · 何时开始施行](条文补录14202.lean#L294) |
| [宁夏回族自治区畜禽屠宰管理条例](原文/宁夏回族自治区畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c) | 48 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L227) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L207) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L318) · [第 4 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L263) · [5](宁夏回族自治区畜禽屠宰管理条例.lean#L11) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L1337) · [第 7 条 · 同一事项中的两类活动记录](条文补录35001.lean#L64) · [第 8 条 · 多项原则分项复核](条文补录14055.lean#L86) · [第 9 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L608) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L626) · [第 11 条 · 整句前提与履行义务](条文补录27101.lean#L45) · [第 12 条 · 明示必要前提与行为顺序](条文补录23301.lean#L40) · [第 13 条 · 明确要求的前件与履行记录](条文补录17201.lean#L644) · [第 14 条 · 明确要求的前件与履行记录](条文补录17201.lean#L662) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L680) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L698) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L716) · [第 18 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L7) · [第 19 条 · 明确要求的前件与履行记录](条文补录17201.lean#L734) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L504) · [第 21 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L281) · [第 22 条 · 条件或办理时点对应的完整前件与禁止分支](条文补录17401.lean#L300) · [第 23 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L752) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L521) · [第 25 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L317) · [第 26 条 · 指定主体实际经办的核对](条文补录14075.lean#L1353) · [第 27 条 · 查验记录及凭证保存期限](条文补录41602.lean#L6) · [第 28 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L299) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L239) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L770) · [第 31 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L112) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L1354) · [第 33 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L243) · [34](宁夏回族自治区畜禽屠宰管理条例.lean#L26) · [第 35 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L264) · [第 36 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L279) · [第 37 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L249) · [第 38 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L261) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L334) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L351) · [第 41 条 · 刑事责任分支](条文补录14116.lean#L377) · [第 42 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L279) · [第 43 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L368) · [第 44 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L297) · [第 45 条 · 刑事责任分支](条文补录14116.lean#L390) · [第 46 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L190) · [第 47 条 · 处分条件和处分记录](条文补录19101.lean#L226) · [第 48 条 · 何时开始施行](条文补录14202.lean#L308) |
| [宁夏回族自治区眼角膜捐献条例](原文/宁夏回族自治区眼角膜捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b) | 21 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L245) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L836) · [第 3 条 · 并列禁止记录核对](条文补录14015.lean#L252) · [4](宁夏回族自治区眼角膜捐献条例.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录14124.lean#L674) · [6](宁夏回族自治区眼角膜捐献条例.lean#L26) · [第 7 条 · 同句分段核对可选行为与义务](条文补录14096.lean#L948) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L1371) · [第 9 条 · 转引依据与办理记录](条文补录14065.lean#L1402) · [第 10 条 · 前件合读与履行义务](条文补录15303.lean#L641) · [第 11 条 · 适用语境与履行义务](条文补录14124.lean#L691) · [第 12 条 · 前件合读与履行义务](条文补录15303.lean#L659) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L623) · [第 14 条 · 适用语境与履行义务](条文补录14124.lean#L708) · [第 15 条 · 前件合读与选择办理](条文补录15303.lean#L677) · [第 16 条 · 刑事责任分支](条文补录14116.lean#L403) · [第 17 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L875) · [第 18 条 · 责令事项及前提核对](条文补录14033.lean#L137) · [第 19 条 · 处分对象及认定核对](条文补录14033.lean#L155) · [第 20 条 · 处理依据转引核对](条文补录14033.lean#L173) · [第 21 条 · 何时开始施行](条文补录14202.lean#L322) |
| [宁夏回族自治区知识产权保护条例](原文/宁夏回族自治区知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1343) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L851) · [第 3 条 · 单项禁止记录核对](条文补录14015.lean#L272) · [第 4 条 · 机构身份与应办事项记录](条文补录14090.lean#L190) · [第 5 条 · 机构身份与应办事项记录](条文补录14090.lean#L208) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录14825.lean#L27) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L226) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L1388) · [第 9 条 · 转引依据与办理记录](条文补录14065.lean#L1418) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L244) · [第 11 条 · 正向行为及其限定核对](条文补录14109.lean#L700) · [第 12 条 · 同一记录办理事项核对](条文补录14006.lean#L155) · [第 13 条 · 机构身份与应办事项记录](条文补录14090.lean#L262) · [第 14 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1439) · [第 15 条 · 适用语境与履行义务](条文补录14124.lean#L725) · [第 16 条 · 限定方式与履行义务](条文补录14124.lean#L742) · [第 17 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L266) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1151) · [第 19 条 · 适用语境与履行义务](条文补录14870.lean#L1507) · [第 20 条 · 指定主体实际经办的核对](条文补录14075.lean#L1370) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L280) · [第 22 条 · 机构身份与应办事项记录](条文补录14090.lean#L298) · [23](宁夏回族自治区知识产权保护条例.lean#L11) · [第 24 条 · 正向行为及其限定核对](条文补录14109.lean#L716) · [第 25 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1456) · [第 26 条 · 机构身份与应办事项记录](条文补录14090.lean#L316) · [第 27 条 · 指定主体实际经办的核对](条文补录14075.lean#L1387) · [第 28 条 · 工作措施与目标分列核对](条文补录14100.lean#L1684) · [第 29 条 · 明列依据与办理记录核对](条文补录14002.lean#L86) · [第 30 条 · 机构身份与应办事项记录](条文补录14090.lean#L334) · [第 31 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L966) · [第 32 条 · 政策表述与事项](条文补录14102.lean#L83) · [第 33 条 · 并列主体的行为义务](条文补录14106.lean#L356) · [第 34 条 · 指定主体实际经办的核对](条文补录14075.lean#L1404) · [第 35 条 · 机构身份与应办事项记录](条文补录14090.lean#L352) · [第 36 条 · 机构身份与应办事项记录](条文补录14090.lean#L370) · [第 37 条 · 列明手段与对应事项核对](条文补录14063.lean#L116) · [第 38 条 · 机构身份与应办事项记录](条文补录14090.lean#L388) · [第 39 条 · 机构身份与应办事项记录](条文补录14090.lean#L406) · [第 40 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1473) · [第 41 条 · 机构身份与应办事项记录](条文补录14090.lean#L424) · [第 42 条 · 两项措施逐项核对](条文补录14100.lean#L1703) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 44 条 · 指定主体实际经办的核对](条文补录14075.lean#L1421) · [第 45 条 · 工作措施与目标分列核对](条文补录14100.lean#L1722) · [第 46 条 · 机构身份与应办事项记录](条文补录14090.lean#L442) · [第 47 条 · 机构身份与应办事项记录](条文补录14090.lean#L460) · [第 48 条 · 机构身份与应办事项记录](条文补录14090.lean#L478) · [第 49 条 · 单类引用要求核对](条文补录14024.lean#L42) · [第 50 条 · 前件和对应事项之事实前提](条文补录19501.lean#L494) · [第 51 条 · 正向行为及其限定核对](条文补录14109.lean#L732) · [第 52 条 · 正向行为及其限定核对](条文补录14109.lean#L748) · [第 53 条 · 机构身份与应办事项记录](条文补录14090.lean#L496) · [第 54 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1490) · [第 55 条 · 机构身份与应办事项记录](条文补录14090.lean#L514) · [第 56 条 · 处理依据转引核对](条文补录14033.lean#L191) · [57](宁夏回族自治区知识产权保护条例.lean#L26) · [第 58 条 · 责令事项及前提核对](条文补录14033.lean#L209) · [第 59 条 · 处分对象及认定核对](条文补录14033.lean#L227) · [第 60 条 · 何时开始施行](条文补录14202.lean#L336) |
| [宁夏回族自治区矿产资源管理条例](原文/宁夏回族自治区矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1361) · [第 2 条 · 适用语境与履行义务](条文补录14124.lean#L759) · [第 3 条 · 机构身份与应办事项记录](条文补录14090.lean#L532) · [第 4 条 · 完整前件与应办分支](条文补录14030.lean#L759) · [第 5 条 · 主语或事项与履行记录](条文补录14043.lean#L1218) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L639) · [第 7 条 · 工作措施与目标分列核对](条文补录14100.lean#L1741) · [第 8 条 · 指定主体实际经办的核对](条文补录14075.lean#L1438) · [第 9 条 · 转引依据与办理记录](条文补录14065.lean#L1434) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 11 条 · 禁令中的两个并列分支](条文补录14094.lean#L66) · [第 12 条 · 同句分段核对禁止与禁止](条文补录14096.lean#L984) · [第 13 条 · 适用语境与履行义务](条文补录14124.lean#L776) · [第 14 条 · 转引依据与办理记录](条文补录14065.lean#L1450) · [第 15 条 · 转引依据与办理记录](条文补录14065.lean#L1466) · [第 16 条 · 同句分段核对义务与义务](条文补录14096.lean#L1002) · [第 17 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 18 条 · 另有规定例外核对](条文补录14052.lean#L56) · [19](宁夏回族自治区矿产资源管理条例.lean#L11) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L695) · [第 21 条 · 对应履行行为与禁止行为](条文补录14843.lean#L12) · [第 22 条 · 转引依据与办理记录](条文补录14065.lean#L1482) · [第 23 条 · 适用语境与履行义务](条文补录14124.lean#L793) · [第 24 条 · 完整前件与应办分支](条文补录14030.lean#L776) · [第 25 条 · 义务中的两项关联记录](条文补录14061.lean#L63) · [第 26 条 · 适用语境与履行义务](条文补录14124.lean#L810) · [第 27 条 · 主语或事项与履行记录](条文补录14043.lean#L1236) · [第 28 条 · 前件合读与履行义务](条文补录15303.lean#L713) · [第 29 条 · 同句分段核对禁止与义务](条文补录14096.lean#L1020) · [第 30 条 · 责令事项及前提核对](条文补录14033.lean#L245) · [第 31 条 · 责令事项及前提核对](条文补录14033.lean#L263) · [第 32 条 · 责令事项及前提核对](条文补录14033.lean#L281) · [第 33 条 · 责令事项及前提核对](条文补录14033.lean#L299) · [34](宁夏回族自治区矿产资源管理条例.lean#L27) · [第 35 条 · 处罚条件及认定核对](条文补录14033.lean#L317) · [第 36 条 · 列举行为择一核对](条文补录14010.lean#L305) · [第 37 条 · 处理依据转引核对](条文补录14033.lean#L335) · [第 38 条 · 何时开始施行](条文补录14202.lean#L350) |
| [宁夏回族自治区社会保障资金审计监督条例](原文/宁夏回族自治区社会保障资金审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1379) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L866) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L336) · [第 4 条 · 转引依据与办理记录](条文补录14065.lean#L1498) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1168) · [第 6 条 · 列举事项的分项归属](条文补录14045.lean#L1491) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L550) · [第 8 条 · 可选行为中的两个分支](条文补录14094.lean#L84) · [第 9 条 · 明示主体的整句选择办理](条文补录14901.lean#L1405) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L568) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L586) · [12](宁夏回族自治区社会保障资金审计监督条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14090.lean#L604) · [第 14 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L893) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L622) · [第 16 条 · 条件权利行使](条文补录14099.lean#L129) · [第 17 条 · 同句分段核对权利与禁止](条文补录14096.lean#L1038) · [第 18 条 · 条件权利行使](条文补录14099.lean#L142) · [第 19 条 · 适用语境与行使权利](条文补录14124.lean#L827) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L317) · [第 21 条 · 同句分段核对义务与可选行为](条文补录14096.lean#L1056) · [第 22 条 · 明示并列义务同案核对](条文补录14062.lean#L75) · [第 23 条 · 责令改正事项核对](条文补录14035.lean#L176) · [第 24 条 · 按项核对办理要求](条文补录14057.lean#L318) · [25](宁夏回族自治区社会保障资金审计监督条例.lean#L24) · [第 26 条 · 刑事责任分支](条文补录14116.lean#L416) · [第 27 条 · 刑事责任分支](条文补录14116.lean#L429) · [第 28 条 · 完整前件与可选分支](条文补录14030.lean#L793) · [第 29 条 · 处分对象及认定核对](条文补录14033.lean#L353) · [第 30 条 · 何时开始施行](条文补录14202.lean#L367) |
| [宁夏回族自治区社会信用条例](原文/宁夏回族自治区社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41) | 68 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1397) · [第 2 条 · 完整前件与适用依据分支](条文补录14030.lean#L810) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L354) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 5 条 · 加强工作力度核对](条文补录14098.lean#L91) · [第 6 条 · 机构身份与职责记录](条文补录14090.lean#L640) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L658) · [第 8 条 · 正向行为及其限定核对](条文补录14109.lean#L764) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 10 条 · 工作措施与目标分列核对](条文补录14100.lean#L1760) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L676) · [第 12 条 · 转引依据与办理记录](条文补录14065.lean#L1514) · [第 13 条 · 制度建立和完善分项核对](条文补录14067.lean#L236) · [第 14 条 · 机构身份与应办事项记录](条文补录14090.lean#L694) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L712) · [第 16 条 · 适用语境与履行义务](条文补录14124.lean#L844) · [第 17 条 · 机构身份与应办事项记录](条文补录14090.lean#L730) · [第 18 条 · 适用语境与履行义务](条文补录14124.lean#L861) · [第 19 条 · 机构身份与应办事项记录](条文补录14090.lean#L748) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L766) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L784) · [第 22 条 · 机构身份与应办事项记录](条文补录14090.lean#L802) · [第 23 条 · 机构身份与应办事项记录](条文补录14090.lean#L820) · [第 24 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L372) · [第 25 条 · 指定主体实际经办的核对](条文补录14075.lean#L1455) · [第 26 条 · 正向行为及其限定核对](条文补录14109.lean#L780) · [第 27 条 · 适用语境与履行义务](条文补录14124.lean#L878) · [第 28 条 · 同句分段核对义务与禁止](条文补录14096.lean#L1074) · [第 29 条 · 同句分段核对义务与可选行为](条文补录14096.lean#L1092) · [第 30 条 · 单项政策用词核对](条文补录14103.lean#L162) · [第 31 条 · 适用语境与履行义务](条文补录14124.lean#L895) · [第 32 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L1110) · [第 33 条 · 机构身份与应办事项记录](条文补录14090.lean#L838) · [第 34 条 · 适用语境与履行义务](条文补录14124.lean#L912) · [第 35 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L198) · [第 36 条 · 首项核对明列禁止](条文补录17501.lean#L411) · [第 37 条 · 授权范围和办理记录](条文补录14016.lean#L199) · [第 38 条 · 机构身份与应办事项记录](条文补录14090.lean#L856) · [39](宁夏回族自治区社会信用条例.lean#L11) · [第 40 条 · 指定主体实际经办的核对](条文补录14075.lean#L1472) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1185) · [第 42 条 · 明示办理依据和办理记录](条文补录14016.lean#L216) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1099) · [第 44 条 · 同句分段核对义务与义务](条文补录14096.lean#L1128) · [第 45 条 · 报请批准或通过与结果记录](条文补录14115.lean#L132) · [第 46 条 · 并列主体的禁止行为](条文补录14106.lean#L371) · [第 47 条 · 机构身份与应办事项记录](条文补录14090.lean#L874) · [第 48 条 · 政策表述与事项](条文补录14102.lean#L97) · [第 49 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L215) · [第 50 条 · 相邻行为分别核对权利与权利](条文补录17701.lean#L120) · [第 51 条 · 适用语境与履行义务](条文补录14124.lean#L929) · [第 52 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L732) · [第 53 条 · 完整前件与应办分支](条文补录14030.lean#L827) · [第 54 条 · 同句分段核对义务与义务](条文补录14096.lean#L1146) · [55](宁夏回族自治区社会信用条例.lean#L29) · [第 56 条 · 机构身份与禁止事项记录](条文补录14090.lean#L892) · [第 57 条 · 机构身份与应办事项记录](条文补录14090.lean#L910) · [第 58 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1507) · [第 59 条 · 机构身份与应办事项记录](条文补录14090.lean#L928) · [第 60 条 · 正向行为及其限定核对](条文补录14109.lean#L796) · [第 61 条 · 工作措施与目标分列核对](条文补录14100.lean#L1779) · [第 62 条 · 工作措施与目标分列核对](条文补录14100.lean#L1798) · [第 63 条 · 政策表述与事项](条文补录14102.lean#L111) · [第 64 条 · 同句分段核对义务与义务](条文补录14096.lean#L1164) · [第 65 条 · 处理依据转引核对](条文补录14033.lean#L371) · [第 66 条 · 刑事责任分支](条文补录14116.lean#L442) · [第 67 条 · 刑事责任分支](条文补录14116.lean#L455) · [第 68 条 · 何时开始施行](条文补录14202.lean#L381) |
| [宁夏回族自治区社会治安综合治理条例](原文/宁夏回族自治区社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8) | 22 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L263) · [第 2 条 · 地方制度与区域适用事项](条文补录41401.lean#L415) · [第 3 条 · 地方制度与区域适用事项](条文补录41401.lean#L432) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [5](宁夏回族自治区社会治安综合治理条例.lean#L11) · [6](宁夏回族自治区社会治安综合治理条例.lean#L30) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 8 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1230) · [第 9 条 · 列举的两种以上主体身份](条文补录31801.lean#L82) · [第 10 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [第 11 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1251) · [第 12 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L112) · [第 13 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1272) · [第 14 条 · 明示公职主体的承办范围](条文补录23601.lean#L32) · [第 15 条 · 直接禁止行为](条文补录14868.lean#L39) · [第 16 条 · 地方制度与区域适用事项](条文补录41401.lean#L449) · [第 17 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L112) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 19 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1293) · [第 20 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L640) · [第 21 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1314) · [第 22 条 · 何时开始施行](条文补录14403.lean#L70) |
| [宁夏回族自治区社会科学普及条例](原文/宁夏回族自治区社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1415) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L881) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录14129.lean#L116) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1524) · [第 5 条 · 两项措施逐项核对](条文补录14100.lean#L1817) · [第 6 条 · 主语或事项与履行记录](条文补录14043.lean#L1254) · [7](宁夏回族自治区社会科学普及条例.lean#L11) · [第 8 条 · 机构身份与应办事项记录](条文补录14090.lean#L946) · [第 9 条 · 机构身份与应办事项记录](条文补录14090.lean#L964) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L982) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L1000) · [第 12 条 · 机构身份与应办事项记录](条文补录14090.lean#L1018) · [第 13 条 · 机构身份与应办事项记录](条文补录14090.lean#L1036) · [第 14 条 · 可选行为记录](条文补录14093.lean#L297) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L1054) · [第 16 条 · 机构身份与应办事项记录](条文补录14090.lean#L1072) · [17](宁夏回族自治区社会科学普及条例.lean#L26) · [第 18 条 · 前件合读与履行义务](条文补录15303.lean#L731) · [第 19 条 · 转引依据与办理记录](条文补录14065.lean#L1530) · [第 20 条 · 适用语境与履行义务](条文补录14124.lean#L946) · [第 21 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L929) · [第 22 条 · 责令事项及前提核对](条文补录14033.lean#L389) · [第 23 条 · 条件与规范方向核对](条文补录14047.lean#L101) · [第 24 条 · 处分对象及认定核对](条文补录14033.lean#L407) · [第 25 条 · 何时开始施行](条文补录14202.lean#L395) |
| [宁夏回族自治区禁毒条例](原文/宁夏回族自治区禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0) | 52 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L65) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L134) · [3](宁夏回族自治区禁毒条例.lean#L11) · [第 4 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L147) · [第 5 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L232) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 7 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L249) · [8](宁夏回族自治区禁毒条例.lean#L26) · [第 9 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L266) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L788) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L806) · [第 12 条 · 条文明列的对象与对应事项](条文补录46401.lean#L143) · [第 13 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L72) · [第 14 条 · 直接禁止行为](条文补录14408.lean#L13) · [第 15 条 · 前件合读与履行义务](条文补录15303.lean#L749) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L767) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L785) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L538) · [第 19 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L294) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L641) · [第 21 条 · 地方制度与区域适用事项](条文补录41401.lean#L466) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L283) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L824) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L842) · [第 25 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L239) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L555) · [第 27 条 · 完整引文语境下的选择办理](条文补录17801.lean#L335) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L572) · [第 29 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L300) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L860) · [第 31 条 · 地方制度与区域适用事项](条文补录41401.lean#L483) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L878) · [第 33 条 · 前件合读与履行义务](条文补录15303.lean#L803) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L530) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L317) · [第 37 条 · 首项明确行为的选择办理](条文补录18401.lean#L589) · [第 38 条 · 首项明确行为的选择办理](条文补录18401.lean#L606) · [第 39 条 · 明确要求的前件与履行记录](条文补录17201.lean#L896) · [第 40 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L334) · [第 41 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L351) · [第 42 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L368) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L548) · [第 44 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L385) · [第 45 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L244) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L947) · [第 47 条 · 列举的两种以上主体身份](条文补录31801.lean#L97) · [第 48 条 · 单独分句中的选择办理](条文补录16401.lean#L659) · [第 49 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 50 条 · 处理依据转引核对](条文补录14402.lean#L47) · [第 51 条 · 刑事责任分支](条文补录14407.lean#L65) · [第 52 条 · 何时开始施行](条文补录14403.lean#L87) |
| [宁夏回族自治区禁牧封育条例](原文/宁夏回族自治区禁牧封育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1433) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L896) · [第 3 条 · 地方制度与区域适用事项](条文补录41401.lean#L500) · [第 4 条 · 适用语境与履行义务](条文补录14124.lean#L963) · [第 5 条 · 机构身份与职责记录](条文补录14090.lean#L1090) · [第 6 条 · 职责分工事项](条文补录14069.lean#L41) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L1108) · [第 8 条 · 指定主体作出决定的核对](条文补录14075.lean#L1489) · [第 9 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1287) · [第 10 条 · 逐项要求的履行记录](条文补录14045.lean#L1508) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L1126) · [第 12 条 · 列明手段与对应事项核对](条文补录14063.lean#L131) · [第 13 条 · 机构身份与应办事项记录](条文补录14090.lean#L1144) · [第 14 条 · 适用语境与履行义务](条文补录14124.lean#L980) · [第 15 条 · 机构身份与应办事项记录](条文补录14090.lean#L1162) · [第 16 条 · 适用语境与履行义务](条文补录14124.lean#L997) · [第 17 条 · 机构身份与应办事项记录](条文补录14090.lean#L1180) · [第 18 条 · 指定主体实际经办的核对](条文补录14075.lean#L1506) · [19](宁夏回族自治区禁牧封育条例.lean#L11) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1304) · [第 21 条 · 同句分段核对义务与禁止](条文补录14096.lean#L1182) · [第 22 条 · 责令改正事项核对](条文补录14035.lean#L191) · [23](宁夏回族自治区禁牧封育条例.lean#L29) · [第 24 条 · 处分对象及认定核对](条文补录14033.lean#L425) · [第 25 条 · 刑事责任分支](条文补录14116.lean#L468) · [第 26 条 · 完整前件与可选分支](条文补录14030.lean#L844) · [第 27 条 · 何时开始施行](条文补录14202.lean#L409) |
| [宁夏回族自治区私营企业工会条例](原文/宁夏回族自治区私营企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L371) · [第 2 条 · 地域边界与适用事项比对](条文补录14869.lean#L101) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L122) · [第 4 条 · 指定主体实际经办的核对](条文补录14844.lean#L418) · [第 5 条 · 机构身份与应办事项记录](条文补录14847.lean#L1504) · [6](宁夏回族自治区私营企业工会条例.lean#L11) · [第 7 条 · 限定方式与选择办理](条文补录14870.lean#L1541) · [第 8 条 · 工作措施与目标分列核对](条文补录14100.lean#L1836) · [第 9 条 · 指定主体实际经办的核对](条文补录14844.lean#L435) · [第 10 条 · 私营企业工会人选与所有人回避](条文补录39301.lean#L7) · [第 11 条 · 列举首项与共同条件之按项核对权利行使](条文补录18701.lean#L1335) · [第 12 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1356) · [第 13 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L69) · [第 14 条 · 适用语境与履行义务](条文补录14870.lean#L1558) · [第 15 条 · 指定主体实际经办的核对](条文补录14844.lean#L452) · [第 16 条 · 机构身份与应办事项记录](条文补录14847.lean#L1522) · [17](宁夏回族自治区私营企业工会条例.lean#L37) · [第 18 条 · 列举首项与共同条件之按项核对办理规定](条文补录18701.lean#L1377) · [第 19 条 · 完整前件与指定办理分支](条文补录14819.lean#L487) · [第 20 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1398) · [第 21 条 · 司法机关追究分支](条文补录14866.lean#L91) · [第 22 条 · 程度条件与前段情形分开核对](条文补录14818.lean#L102) · [第 23 条 · 何时开始施行](条文补录14202.lean#L423) |
| [宁夏回族自治区科学技术协会条例](原文/宁夏回族自治区科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L389) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L88) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L144) · [第 4 条 · 转引依据与办理记录](条文补录14840.lean#L298) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L278) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 8 条 · 机构身份与应办事项记录](条文补录14847.lean#L1540) · [第 9 条 · 适用语境与履行义务](条文补录14124.lean#L1014) · [10](宁夏回族自治区科学技术协会条例.lean#L11) · [第 11 条 · 机构定位的正向归入](条文补录21201.lean#L166) · [第 12 条 · 转引依据与办理记录](条文补录14840.lean#L314) · [第 13 条 · 同一义务下的连续要求记录](条文补录14804.lean#L249) · [第 14 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 15 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L88) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L821) · [第 17 条 · 适用语境与履行义务](条文补录14870.lean#L1575) · [第 18 条 · 可选行为记录](条文补录14848.lean#L107) · [第 19 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 20 条 · 适用语境与履行义务](条文补录14870.lean#L1592) · [第 21 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L138) · [第 22 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L96) · [第 23 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L137) · [24](宁夏回族自治区科学技术协会条例.lean#L30) · [第 25 条 · 机构身份与应办事项记录](条文补录14847.lean#L1558) · [第 26 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L262) · [第 27 条 · 转引依据与办理记录](条文补录14840.lean#L330) · [第 28 条 · 适用语境与禁止行为](条文补录14870.lean#L1609) · [第 29 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L208) · [第 30 条 · 处分对象及认定核对](条文补录14821.lean#L1037) · [第 31 条 · 何时开始施行](条文补录14202.lean#L437) |
| [宁夏回族自治区科学技术普及条例](原文/宁夏回族自治区科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录14042.lean#L48) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L911) · [第 3 条 · 适用语境与履行义务](条文补录14124.lean#L1031) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L677) · [第 5 条 · 并列主体的禁止行为](条文补录14106.lean#L386) · [第 6 条 · 同句分段核对义务与可选行为](条文补录14096.lean#L1200) · [第 7 条 · 转引依据与办理记录](条文补录14065.lean#L1546) · [第 8 条 · 机构身份与应办事项记录](条文补录14090.lean#L1198) · [第 9 条 · 层级职责核对](条文补录14054.lean#L58) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L1216) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L1234) · [第 12 条 · 机构身份与应办事项记录](条文补录14090.lean#L1252) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L1439) · [第 14 条 · 机构身份与应办事项记录](条文补录14090.lean#L1270) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L1456) · [第 16 条 · 职责分工事项](条文补录14069.lean#L56) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 18 条 · 适用语境与履行义务](条文补录14124.lean#L1048) · [第 19 条 · 机构身份与应办事项记录](条文补录14090.lean#L1288) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L839) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L857) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L677) · [第 23 条 · 前件合读与履行义务](条文补录15303.lean#L875) · [第 24 条 · 前件合读与履行义务](条文补录15303.lean#L893) · [第 25 条 · 机构身份与应办事项记录](条文补录14090.lean#L1306) · [26](宁夏回族自治区科学技术普及条例.lean#L11) · [第 27 条 · 实际情况和需要核对](条文补录14002.lean#L101) · [第 28 条 · 机构身份与应办事项记录](条文补录14090.lean#L1324) · [第 29 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1541) · [第 30 条 · 机构身份与应办事项记录](条文补录14090.lean#L1342) · [第 31 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1558) · [第 32 条 · 工作措施与目标分列核对](条文补录14100.lean#L1855) · [第 33 条 · 同句分段核对义务与义务](条文补录14096.lean#L1218) · [第 34 条 · 工作措施与目标分列核对](条文补录14100.lean#L1874) · [第 35 条 · 适用语境与履行义务](条文补录14124.lean#L1065) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 37 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L715) · [第 38 条 · 适用语境与选择办理](条文补录14124.lean#L1082) · [第 39 条 · 机构身份与应办事项记录](条文补录14090.lean#L1360) · [第 40 条 · 机构身份与应办事项记录](条文补录14090.lean#L1378) · [41](宁夏回族自治区科学技术普及条例.lean#L31) · [第 42 条 · 机构身份与应办事项记录](条文补录14090.lean#L1396) · [第 43 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L113) · [第 44 条 · 法定作为要求与同一事项的履行状态](条文补录36701.lean#L29) · [第 45 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1575) · [第 46 条 · 正向行为及其限定核对](条文补录14109.lean#L812) · [第 47 条 · 后续条件和初始情形分开核对](条文补录14028.lean#L750) · [第 48 条 · 处理依据转引核对](条文补录14033.lean#L443) · [第 49 条 · 何时开始施行](条文补录14202.lean#L451) |
| [宁夏回族自治区科学技术进步条例](原文/宁夏回族自治区科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07) | 66 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1451) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L926) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 4 条 · 制度建设动作核对](条文补录14067.lean#L251) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 6 条 · 机构身份与应办事项记录](条文补录14090.lean#L1414) · [第 7 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1592) · [第 8 条 · 工作措施与目标分列核对](条文补录14100.lean#L1893) · [第 9 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1609) · [第 10 条 · 机构身份与应办事项记录](条文补录14090.lean#L1432) · [第 11 条 · 两项措施逐项核对](条文补录14101.lean#L12) · [第 12 条 · 工作措施与目标分列核对](条文补录14101.lean#L31) · [第 13 条 · 指定主体实际经办的核对](条文补录14075.lean#L1523) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L734) · [第 15 条 · 指定主体实际经办的核对](条文补录14075.lean#L1540) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 17 条 · 两项措施逐项核对](条文补录14101.lean#L50) · [第 18 条 · 机构身份与应办事项记录](条文补录14090.lean#L1450) · [第 19 条 · 机构身份与应办事项记录](条文补录14090.lean#L1468) · [第 20 条 · 机构身份与应办事项记录](条文补录14090.lean#L1486) · [第 21 条 · 机构身份与应办事项记录](条文补录14090.lean#L1504) · [第 22 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L768) · [23](宁夏回族自治区科学技术进步条例.lean#L11) · [第 24 条 · 制度建立和完善分项核对](条文补录14067.lean#L266) · [第 25 条 · 转引依据与办理记录](条文补录14065.lean#L1562) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L772) · [第 27 条 · 制度建立和完善分项核对](条文补录14067.lean#L281) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L791) · [第 29 条 · 机构身份与应办事项记录](条文补录14090.lean#L1522) · [第 30 条 · 前件合读与履行义务](条文补录15303.lean#L911) · [第 31 条 · 工作措施与目标分列核对](条文补录14101.lean#L69) · [第 32 条 · 地方治理明确措施的记录](条文补录21101.lean#L335) · [第 33 条 · 机构身份与应办事项记录](条文补录14090.lean#L1540) · [第 34 条 · 工作措施与目标分列核对](条文补录14101.lean#L88) · [第 35 条 · 工作措施与目标分列核对](条文补录14101.lean#L107) · [第 36 条 · 明示主体的整句履行义务](条文补录15004.lean#L62) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L1473) · [第 38 条 · 两项措施逐项核对](条文补录14101.lean#L126) · [第 39 条 · 机构身份与应办事项记录](条文补录14090.lean#L1558) · [第 40 条 · 工作措施与目标分列核对](条文补录14101.lean#L145) · [第 41 条 · 两条可选路径核对](条文补录14022.lean#L11) · [第 42 条 · 建立与健全事项](条文补录14071.lean#L90) · [第 43 条 · 机构身份与应办事项记录](条文补录14090.lean#L1576) · [44](宁夏回族自治区科学技术进步条例.lean#L35) · [第 45 条 · 机构身份与应办事项记录](条文补录14090.lean#L1594) · [第 46 条 · 工作措施与目标分列核对](条文补录14101.lean#L164) · [第 47 条 · 工作措施与目标分列核对](条文补录14101.lean#L183) · [第 48 条 · 指定主体实际经办的核对](条文补录14075.lean#L1557) · [第 49 条 · 工作措施与目标分列核对](条文补录14101.lean#L202) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L810) · [第 51 条 · 同句分段核对义务与义务](条文补录14096.lean#L1236) · [第 52 条 · 机构身份与应办事项记录](条文补录14090.lean#L1612) · [第 53 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L829) · [第 54 条 · 机构身份与应办事项记录](条文补录14090.lean#L1630) · [第 55 条 · 转引依据与办理记录](条文补录14065.lean#L1578) · [第 56 条 · 适用语境与履行义务](条文补录14124.lean#L1099) · [第 57 条 · 机构身份与应办事项记录](条文补录14090.lean#L1648) · [第 58 条 · 选择分支的明文例外](条文补录14127.lean#L84) · [第 59 条 · 主语或事项与履行记录](条文补录14043.lean#L1272) · [第 60 条 · 机构身份与应办事项记录](条文补录14090.lean#L1666) · [第 61 条 · 前件合读与履行义务](条文补录15303.lean#L929) · [第 62 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1626) · [第 63 条 · 机构身份与应办事项记录](条文补录14090.lean#L1684) · [第 64 条 · 处分对象及认定核对](条文补录14033.lean#L461) · [第 65 条 · 刑事责任分支](条文补录14116.lean#L481) · [第 66 条 · 何时开始施行](条文补录14202.lean#L465) |
| [宁夏回族自治区突发事件应对条例](原文/宁夏回族自治区突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82) | 42 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L281) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L39) · [第 3 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L848) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L867) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L1490) · [7](宁夏回族自治区突发事件应对条例.lean#L11) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L1507) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L1524) · [第 10 条 · 列举的两种以上主体身份](条文补录31801.lean#L112) · [第 11 条 · 前件合读与履行义务](条文补录15303.lean#L947) · [第 12 条 · 前件合读与履行义务](条文补录15303.lean#L965) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 14 条 · 前件合读与履行义务](条文补录15303.lean#L983) · [第 15 条 · 前件合读与履行义务](条文补录15303.lean#L1001) · [第 16 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L262) · [第 17 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L385) · [第 18 条 · 同一事项中的两类活动记录](条文补录35001.lean#L82) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L1541) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L402) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L1558) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L1575) · [第 23 条 · 工作措施与目标分列核对](条文补录14101.lean#L221) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L1592) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L1609) · [第 26 条 · 前件合读与履行义务](条文补录15303.lean#L1019) · [第 27 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L285) · [第 28 条 · 前件合读与履行义务](条文补录15303.lean#L1037) · [第 29 条 · 适用语境与履行义务](条文补录14124.lean#L1116) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L623) · [第 31 条 · 前件合读与履行义务](条文补录15303.lean#L1055) · [第 32 条 · 可选行为及其限定核对](条文补录14109.lean#L828) · [第 33 条 · 整句前提与履行义务](条文补录27101.lean#L62) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L1626) · [35](宁夏回族自治区突发事件应对条例.lean#L29) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L419) · [第 37 条 · 依法履行事项核对](条文补录14050.lean#L12) · [第 38 条 · 前件合读与选择办理](条文补录15303.lean#L1073) · [第 39 条 · 处理依据转引核对](条文补录14033.lean#L479) · [第 40 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L965) · [第 41 条 · 追责前提及认定核对](条文补录14033.lean#L497) · [第 42 条 · 何时开始施行](条文补录14202.lean#L479) |
| [宁夏回族自治区粮食安全保障条例](原文/宁夏回族自治区粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1469) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L221) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 4 条 · 机构身份与应办事项记录](条文补录14090.lean#L1702) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录14040.lean#L43) · [第 6 条 · 机构身份与应办事项记录](条文补录14090.lean#L1720) · [第 7 条 · 机构身份与应办事项记录](条文补录14090.lean#L1738) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L886) · [第 9 条 · 机构身份与应办事项记录](条文补录14090.lean#L1756) · [第 10 条 · 适用语境与履行义务](条文补录14124.lean#L1133) · [第 11 条 · 机构身份与应办事项记录](条文补录14090.lean#L1774) · [第 12 条 · 指定主体实际经办的核对](条文补录14075.lean#L1574) · [第 13 条 · 加强工作力度核对](条文补录14098.lean#L104) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L568) · [第 15 条 · 转引依据与办理记录](条文补录14065.lean#L1594) · [第 16 条 · 机构身份与应办事项记录](条文补录14090.lean#L1792) · [第 17 条 · 正向行为及其限定核对](条文补录14109.lean#L844) · [第 18 条 · 机构身份与应办事项记录](条文补录14091.lean#L10) · [第 19 条 · 指定事件之后的办理记录](条文补录14049.lean#L810) · [第 20 条 · 机构身份与应办事项记录](条文补录14091.lean#L28) · [第 21 条 · 机构身份与应办事项记录](条文补录14091.lean#L46) · [22](宁夏回族自治区粮食安全保障条例.lean#L11) · [第 23 条 · 机构身份与应办事项记录](条文补录14091.lean#L64) · [24](宁夏回族自治区粮食安全保障条例.lean#L42) · [第 25 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L599) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L1643) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L1660) · [第 28 条 · 制度建立和完善分项核对](条文补录14067.lean#L296) · [第 29 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L436) · [第 30 条 · 机构身份与应办事项记录](条文补录14091.lean#L82) · [第 31 条 · 机构身份与应办事项记录](条文补录14091.lean#L100) · [第 32 条 · 机构身份与应办事项记录](条文补录14091.lean#L118) · [第 33 条 · 处理依据转引核对](条文补录14033.lean#L515) · [第 34 条 · 文内指定范围与参照适用](条文补录21301.lean#L11) · [第 35 条 · 何时开始施行](条文补录14202.lean#L493) |
| [宁夏回族自治区精神卫生条例](原文/宁夏回族自治区精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1487) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L235) · [第 3 条 · 主语或事项与履行记录](条文补录14043.lean#L1290) · [第 4 条 · 纳入或列入事项](条文补录14071.lean#L103) · [第 5 条 · 指定主体实际经办的核对](条文补录14075.lean#L1591) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L136) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L154) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L1677) · [第 9 条 · 前件合读与履行义务](条文补录15303.lean#L1091) · [第 10 条 · 同句分段核对禁止与禁止](条文补录14096.lean#L1254) · [第 11 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1643) · [第 12 条 · 机构身份与应办事项记录](条文补录14091.lean#L172) · [第 13 条 · 机构身份与应办事项记录](条文补录14847.lean#L1576) · [第 14 条 · 机构身份与应办事项记录](条文补录14091.lean#L190) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L1694) · [第 16 条 · 明示主体的整句履行义务](条文补录14902.lean#L11) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L914) · [第 18 条 · 前件合读与禁止行为](条文补录15303.lean#L1109) · [第 19 条 · 明确要求的前件与履行记录](条文补录17201.lean#L932) · [第 20 条 · 前件合读与履行义务](条文补录15303.lean#L1127) · [第 21 条 · 适用语境与履行义务](条文补录14124.lean#L1150) · [第 22 条 · 适用语境与履行义务](条文补录14124.lean#L1167) · [23](宁夏回族自治区精神卫生条例.lean#L11) · [第 24 条 · 适用语境与履行义务](条文补录14124.lean#L1184) · [第 25 条 · 适用语境与履行义务](条文补录14124.lean#L1201) · [第 26 条 · 行动与明示依据核对](条文补录14110.lean#L26) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L905) · [第 28 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 29 条 · 适用语境与履行义务](条文补录14124.lean#L1218) · [30](宁夏回族自治区精神卫生条例.lean#L29) · [第 31 条 · 处理依据转引核对](条文补录14033.lean#L533) · [第 32 条 · 何时开始施行](条文补录14202.lean#L507) |
| [宁夏回族自治区结核病防治条例](原文/宁夏回族自治区结核病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442) | 37 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L83) · [第 2 条 · 适用语境与履行义务](条文补录14870.lean#L1626) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [4](宁夏回族自治区结核病防治条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14844.lean#L469) · [第 6 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L1419) · [第 7 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L1440) · [第 8 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1461) · [第 9 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L129) · [第 10 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1482) · [第 11 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L309) · [第 12 条 · 限定方式与履行义务](条文补录14870.lean#L1643) · [第 13 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L146) · [第 14 条 · 条文主体的义务与禁止类型](条文补录32402.lean#L68) · [第 15 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L138) · [第 16 条 · 本地法规内部条款定位及引用条件](条文补录32202.lean#L8) · [第 17 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L163) · [第 18 条 · 同句分段核对义务与义务](条文补录14849.lean#L372) · [第 19 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L93) · [第 20 条 · 工作措施与目标分列核对](条文补录14853.lean#L221) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L1145) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L640) · [第 23 条 · 地方管理事项的主体与适用清单](条文补录44801.lean#L92) · [第 24 条 · 前件合读与履行义务](条文补录15303.lean#L1163) · [第 25 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L24) · [第 26 条 · 完整前件与应办分支](条文补录14819.lean#L504) · [第 27 条 · 前件合读与履行义务](条文补录15303.lean#L1181) · [第 28 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L180) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L983) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1001) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1019) · [第 32 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L283) · [第 33 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L226) · [34](宁夏回族自治区结核病防治条例.lean#L25) · [第 35 条 · 处分对象及认定核对](条文补录14821.lean#L1055) · [第 36 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L197) · [第 37 条 · 何时开始施行](条文补录14202.lean#L521) |
| [宁夏回族自治区统计管理条例](原文/宁夏回族自治区统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14829.lean#L407) · [第 2 条 · 转引依据与办理记录](条文补录14840.lean#L346) · [3](宁夏回族自治区统计管理条例.lean#L11) · [第 4 条 · 领导关系与事项归属](条文补录23201.lean#L50) · [第 5 条 · 机构身份与应办事项记录](条文补录14847.lean#L1594) · [第 6 条 · 同一义务下的连续要求记录](条文补录14804.lean#L266) · [第 7 条 · 制度运行与推行核对](条文补录14841.lean#L191) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L208) · [第 9 条 · 正向行为及其限定核对](条文补录14859.lean#L188) · [第 10 条 · 义务和义务分句分别核对](条文补录14873.lean#L156) · [第 11 条 · 适用语境与禁止行为](条文补录14870.lean#L1660) · [第 12 条 · 主语或事项与履行记录](条文补录14828.lean#L372) · [第 13 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L950) · [第 14 条 · 适用语境与履行义务](条文补录14870.lean#L1677) · [第 15 条 · 同句分段核对禁止与禁止](条文补录14849.lean#L390) · [第 16 条 · 同句分段核对禁止与禁止](条文补录14849.lean#L408) · [第 17 条 · 首项明确行为的行使权利](条文补录18401.lean#L657) · [第 18 条 · 机构身份与应办事项记录](条文补录14847.lean#L1612) · [第 19 条 · 前件合读与履行义务](条文补录15303.lean#L1199) · [第 20 条 · 正向行为及其限定核对](条文补录14859.lean#L204) · [第 21 条 · 机关承办候选逐项核对](条文补录14846.lean#L26) · [22](宁夏回族自治区统计管理条例.lean#L29) · [第 23 条 · 责令事项及前提核对](条文补录14821.lean#L1073) · [第 24 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L657) · [第 25 条 · 处分对象及认定核对](条文补录14821.lean#L1091) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1037) · [第 27 条 · 条件许可行为](条文补录14852.lean#L64) · [第 28 条 · 何时开始施行](条文补录14202.lean#L535) |
| [宁夏回族自治区绿色建筑发展条例](原文/宁夏回族自治区绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1505) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L941) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L390) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L226) · [第 5 条 · 机构身份与职责记录](条文补录14091.lean#L244) · [第 6 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1660) · [第 7 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1677) · [8](宁夏回族自治区绿色建筑发展条例.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录14124.lean#L1235) · [第 10 条 · 完整前件与应办分支](条文补录14030.lean#L861) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L695) · [第 12 条 · 同句分段核对义务与义务](条文补录14096.lean#L1272) · [第 13 条 · 责令事项及前提核对](条文补录14033.lean#L551) · [第 14 条 · 机构身份与应办事项记录](条文补录14091.lean#L262) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L280) · [第 16 条 · 按项核对办理要求](条文补录14057.lean#L335) · [第 17 条 · 逐项履行和适用性核对](条文补录14078.lean#L180) · [第 18 条 · 适用语境与禁止行为](条文补录14124.lean#L1252) · [第 19 条 · 适用语境与履行义务](条文补录14124.lean#L1269) · [第 20 条 · 适用语境与履行义务](条文补录14124.lean#L1286) · [第 21 条 · 同一义务下的连续要求记录](条文补录14003.lean#L1694) · [第 22 条 · 机构身份与应办事项记录](条文补录14091.lean#L298) · [第 23 条 · 机构身份与应办事项记录](条文补录14091.lean#L316) · [第 24 条 · 明示并列义务同案核对](条文补录14062.lean#L91) · [第 25 条 · 适用语境与履行义务](条文补录14124.lean#L1303) · [第 26 条 · 完整前件与应办分支](条文补录14030.lean#L878) · [第 27 条 · 同一义务下的连续要求记录](条文补录14004.lean#L11) · [28](宁夏回族自治区绿色建筑发展条例.lean#L31) · [第 29 条 · 适用语境与履行义务](条文补录14124.lean#L1320) · [第 30 条 · 同一义务下的连续要求记录](条文补录14004.lean#L28) · [第 31 条 · 适用语境与履行义务](条文补录14124.lean#L1337) · [第 32 条 · 同一义务下的连续要求记录](条文补录14004.lean#L45) · [第 33 条 · 按项核对办理要求](条文补录14057.lean#L352) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L566) · [第 35 条 · 主语或事项与履行记录](条文补录14043.lean#L1308) · [第 36 条 · 工作措施与目标分列核对](条文补录14101.lean#L240) · [第 37 条 · 工作措施与目标分列核对](条文补录14101.lean#L259) · [第 38 条 · 工作措施与目标分列核对](条文补录14101.lean#L278) · [第 39 条 · 处理依据转引核对](条文补录14033.lean#L569) · [第 40 条 · 列举行为择一核对](条文补录14010.lean#L319) · [第 41 条 · 责令事项及前提核对](条文补录14033.lean#L587) · [第 42 条 · 列举行为择一核对](条文补录14010.lean#L333) · [第 43 条 · 责令事项及前提核对](条文补录14033.lean#L605) · [第 44 条 · 处分对象及认定核对](条文补录14033.lean#L623) · [第 45 条 · 参照依据与可比性记录](条文补录14066.lean#L10) · [第 46 条 · 何时开始施行](条文补录14202.lean#L552) |
| [宁夏回族自治区老年人权益保障条例](原文/宁夏回族自治区老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1523) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L956) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L62) · [第 4 条 · 直接禁止行为](条文补录14118.lean#L143) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L334) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L352) · [第 7 条 · 机构身份与职责记录](条文补录14091.lean#L370) · [第 8 条 · 转引依据与办理记录](条文补录14066.lean#L26) · [第 9 条 · 地方活动月的月份和历法](条文补录31101.lean#L37) · [第 10 条 · 适用语境与履行义务](条文补录14124.lean#L1354) · [第 11 条 · 适用语境与禁止行为](条文补录14124.lean#L1371) · [12](宁夏回族自治区老年人权益保障条例.lean#L11) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L1217) · [第 14 条 · 同句分段核对义务与义务](条文补录14096.lean#L1290) · [第 15 条 · 明文义务的履行记录](条文补录19201.lean#L147) · [第 16 条 · 完整前件与行权分支](条文补录14030.lean#L895) · [17](宁夏回族自治区老年人权益保障条例.lean#L27) · [第 18 条 · 同句分段核对禁止与禁止](条文补录14096.lean#L1308) · [第 19 条 · 明示主体的整句履行义务](条文补录14902.lean#L28) · [第 20 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L968) · [第 21 条 · 工作措施与目标分列核对](条文补录14101.lean#L297) · [第 22 条 · 机构身份与应办事项记录](条文补录14091.lean#L388) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L584) · [第 24 条 · 适用语境与禁止行为](条文补录14124.lean#L1388) · [第 25 条 · 适用语境与履行义务](条文补录14124.lean#L1405) · [第 26 条 · 机构身份与应办事项记录](条文补录14091.lean#L406) · [第 27 条 · 机构身份与应办事项记录](条文补录14091.lean#L424) · [第 28 条 · 适用语境与履行义务](条文补录14124.lean#L1422) · [第 29 条 · 机构身份与应办事项记录](条文补录14091.lean#L442) · [第 30 条 · 机构身份与应办事项记录](条文补录14091.lean#L460) · [第 31 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L453) · [第 32 条 · 机构身份与应办事项记录](条文补录14091.lean#L478) · [第 33 条 · 工作措施与目标分列核对](条文补录14853.lean#L240) · [第 34 条 · 工作措施与目标分列核对](条文补录14101.lean#L316) · [第 35 条 · 完整前件与可选分支](条文补录14030.lean#L912) · [第 36 条 · 同句分段核对义务与义务](条文补录14096.lean#L1326) · [第 37 条 · 机构身份与应办事项记录](条文补录14091.lean#L496) · [第 38 条 · 机构身份与应办事项记录](条文补录14091.lean#L514) · [第 39 条 · 机构身份与应办事项记录](条文补录14091.lean#L532) · [第 40 条 · 机构身份与应办事项记录](条文补录14091.lean#L550) · [第 41 条 · 适用语境与禁止行为](条文补录14124.lean#L1439) · [第 42 条 · 机构身份与应办事项记录](条文补录14091.lean#L568) · [第 43 条 · 完整前件与行权分支](条文补录14030.lean#L929) · [第 44 条 · 责令事项及前提核对](条文补录14033.lean#L641) · [第 45 条 · 刑事责任分支](条文补录14116.lean#L494) · [第 46 条 · 条件与规范方向核对](条文补录14047.lean#L116) · [第 47 条 · 处理依据转引核对](条文补录14033.lean#L659) · [第 48 条 · 何时开始施行](条文补录14202.lean#L566) |
| [宁夏回族自治区节约用水条例](原文/宁夏回族自治区节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1541) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L971) · [第 3 条 · 并列工作原则逐项记录](条文补录14104.lean#L216) · [第 4 条 · 工作措施与目标分列核对](条文补录14101.lean#L335) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L586) · [第 6 条 · 机构身份与职责记录](条文补录14091.lean#L604) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L622) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L640) · [第 9 条 · 并列主体的行为义务](条文补录14106.lean#L401) · [第 10 条 · 工作措施与目标分列核对](条文补录14101.lean#L354) · [第 11 条 · 适用语境与履行义务](条文补录14124.lean#L1456) · [第 12 条 · 逐项要求的履行记录](条文补录14045.lean#L1525) · [13](宁夏回族自治区节约用水条例.lean#L11) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L658) · [第 16 条 · 适用语境与履行义务](条文补录14124.lean#L1473) · [第 17 条 · 同句分段核对义务与义务](条文补录14096.lean#L1344) · [第 18 条 · 适用语境与履行义务](条文补录14124.lean#L1490) · [第 19 条 · 转引依据与办理记录](条文补录14066.lean#L42) · [第 20 条 · 机构身份与禁止事项记录](条文补录14091.lean#L676) · [第 21 条 · 限定方式与履行义务](条文补录14124.lean#L1507) · [第 22 条 · 机构身份与应办事项记录](条文补录14091.lean#L694) · [第 23 条 · 机构身份与应办事项记录](条文补录14091.lean#L712) · [第 24 条 · 机构身份与应办事项记录](条文补录14091.lean#L730) · [第 25 条 · 机构身份与应办事项记录](条文补录14091.lean#L748) · [第 26 条 · 同一义务下的连续要求记录](条文补录14004.lean#L79) · [第 27 条 · 同案履行及禁止核对](条文补录14060.lean#L25) · [第 28 条 · 机构身份与应办事项记录](条文补录14091.lean#L766) · [第 29 条 · 工作措施与目标分列核对](条文补录14101.lean#L373) · [第 30 条 · 机构身份与应办事项记录](条文补录14091.lean#L784) · [31](宁夏回族自治区节约用水条例.lean#L33) · [第 32 条 · 机构身份与应办事项记录](条文补录14091.lean#L802) · [第 33 条 · 机构身份与应办事项记录](条文补录14091.lean#L820) · [第 34 条 · 适用语境与履行义务](条文补录14124.lean#L1524) · [第 35 条 · 机构身份与应办事项记录](条文补录14091.lean#L838) · [第 36 条 · 机构身份与应办事项记录](条文补录14091.lean#L856) · [第 37 条 · 两项政策用词核对](条文补录14103.lean#L181) · [第 38 条 · 工作措施与目标分列核对](条文补录14101.lean#L392) · [第 39 条 · 机构身份与应办事项记录](条文补录14091.lean#L874) · [第 40 条 · 明示主体的整句履行义务](条文补录14902.lean#L45) · [第 41 条 · 适用语境与禁止行为](条文补录14124.lean#L1541) · [第 42 条 · 同句分段核对权利与义务](条文补录14096.lean#L1362) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1116) · [第 44 条 · 责令事项及前提核对](条文补录14033.lean#L677) · [第 45 条 · 处罚条件及认定核对](条文补录14033.lean#L695) · [第 46 条 · 处分对象及认定核对](条文补录14033.lean#L713) · [第 47 条 · 处理依据转引核对](条文补录14033.lean#L731) · [第 48 条 · 何时开始施行](条文补录14202.lean#L580) |
| [宁夏回族自治区行政复议条例](原文/宁夏回族自治区行政复议条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f) | 68 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1559) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L986) · [第 3 条 · 主语或事项与履行记录](条文补录14043.lean#L1326) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L892) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L910) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L928) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L946) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L964) · [第 9 条 · 机构身份与应办事项记录](条文补录14091.lean#L982) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L602) · [第 11 条 · 但书及除外情形与一般规则](条文补录23301.lean#L56) · [第 12 条 · 完整前件与排除分支](条文补录14030.lean#L946) · [第 13 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L1380) · [第 14 条 · 完整前件与可选分支](条文补录14030.lean#L963) · [第 15 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L786) · [第 16 条 · 逐项要求的履行记录](条文补录14045.lean#L1542) · [第 17 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L804) · [18](宁夏回族自治区行政复议条例.lean#L11) · [第 19 条 · 机构身份与应办事项记录](条文补录14091.lean#L1000) · [第 20 条 · 正向行为及其限定核对](条文补录14109.lean#L860) · [第 21 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L156) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L620) · [第 23 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L114) · [第 24 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L177) · [第 25 条 · 完整前件与应办分支](条文补录14030.lean#L980) · [第 26 条 · 限定方式与履行义务](条文补录14124.lean#L1558) · [第 27 条 · 同句分段核对义务与可选行为](条文补录14096.lean#L1398) · [第 28 条 · 办理管理主体](条文补录14037.lean#L38) · [第 29 条 · 指定事件之后的办理记录](条文补录14049.lean#L826) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1321) · [第 31 条 · 完整前件与应办分支](条文补录14030.lean#L997) · [第 32 条 · 同句分段核对义务与义务](条文补录14096.lean#L1416) · [第 33 条 · 完整前件与可选分支](条文补录14030.lean#L1014) · [第 34 条 · 同句分段核对义务与义务](条文补录14096.lean#L1434) · [第 35 条 · 择一事由的触发](条文补录14045.lean#L1559) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1133) · [第 37 条 · 逐项要求的履行记录](条文补录14045.lean#L1576) · [第 38 条 · 同句分段核对义务与禁止](条文补录14096.lean#L1452) · [39](宁夏回族自治区行政复议条例.lean#L28) · [第 40 条 · 原文指向的特定程序或职责分工](条文补录34602.lean#L10) · [第 41 条 · 主语或事项与履行记录](条文补录14043.lean#L1344) · [第 42 条 · 完整前件与应办分支](条文补录14030.lean#L1031) · [第 43 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L822) · [第 44 条 · 指定主体实际经办的核对](条文补录14075.lean#L1608) · [第 45 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L674) · [第 46 条 · 责令事项及前提核对](条文补录14033.lean#L749) · [第 47 条 · 责令事项及前提核对](条文补录14033.lean#L767) · [第 48 条 · 前件合读与履行义务](条文补录15303.lean#L1235) · [第 49 条 · 机构身份与应办事项记录](条文补录14091.lean#L1018) · [第 50 条 · 完整前件与应办分支](条文补录14030.lean#L1048) · [第 51 条 · 可选行为记录](条文补录14093.lean#L316) · [第 52 条 · 适用语境与选择办理](条文补录14124.lean#L1575) · [第 53 条 · 完整前件与可选分支](条文补录14030.lean#L1065) · [第 54 条 · 指定主体实际经办的核对](条文补录14075.lean#L1625) · [第 55 条 · 机构身份与应办事项记录](条文补录14091.lean#L1036) · [第 56 条 · 机构身份与应办事项记录](条文补录14091.lean#L1054) · [第 57 条 · 义务履行逐份记录核对](条文补录14112.lean#L174) · [第 58 条 · 机构身份与应办事项记录](条文补录14091.lean#L1072) · [第 59 条 · 机构身份与应办事项记录](条文补录14091.lean#L1090) · [第 60 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L244) · [第 61 条 · 刑事责任分支](条文补录14116.lean#L507) · [第 62 条 · 刑事责任分支](条文补录14116.lean#L520) · [第 63 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1055) · [第 64 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L156) · [第 65 条 · 明示承办与办理环节](条文补录14013.lean#L106) · [第 66 条 · 处理依据转引核对](条文补录14033.lean#L785) · [第 67 条 · 单项禁止记录核对](条文补录14015.lean#L292) · [第 68 条 · 何时开始施行](条文补录14202.lean#L594) |
| [宁夏回族自治区行政执法监督条例](原文/宁夏回族自治区行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38) | 30 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L299) · [第 2 条 · 地域边界与适用事项比对](条文补录14869.lean#L116) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14839.lean#L174) · [第 4 条 · 适用语境与履行义务](条文补录14870.lean#L1694) · [第 5 条 · 同一义务下的连续要求记录](条文补录14004.lean#L96) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L188) · [第 7 条 · 机构身份与应办事项记录](条文补录14847.lean#L1630) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L674) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L691) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L1150) · [第 11 条 · 明示主体的整句履行义务](条文补录14902.lean#L62) · [第 12 条 · 义务限定核对·行为方式](条文补录14108.lean#L243) · [第 13 条 · 同句分段核对义务与义务](条文补录14849.lean#L426) · [第 14 条 · 办理程度核对](条文补录14860.lean#L13) · [15](宁夏回族自治区行政执法监督条例.lean#L11) · [第 16 条 · 明示主体的整句履行义务](条文补录14902.lean#L79) · [第 17 条 · 参照依据与可比性记录](条文补录14840.lean#L362) · [第 18 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L1503) · [第 19 条 · 适用语境与履行义务](条文补录14871.lean#L11) · [第 20 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1524) · [第 21 条 · 分句条件义务](条文补录14811.lean#L14) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L708) · [第 23 条 · 适用语境与履行义务](条文补录14871.lean#L28) · [24](宁夏回族自治区行政执法监督条例.lean#L33) · [第 25 条 · 适用语境与履行义务](条文补录14871.lean#L45) · [第 26 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L300) · [第 27 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L402) · [第 28 条 · 完整前件与可选分支](条文补录14819.lean#L521) · [第 29 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L198) · [第 30 条 · 何时开始施行](条文补录14202.lean#L608) |
| [宁夏回族自治区见义勇为人员奖励和保护条例](原文/宁夏回族自治区见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1577) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L1001) · [第 3 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L130) · [第 4 条 · 适用语境与履行义务](条文补录14124.lean#L1592) · [第 5 条 · 转引依据与办理记录](条文补录14066.lean#L58) · [第 6 条 · 同一义务下的连续要求记录](条文补录14804.lean#L283) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1338) · [第 8 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L1470) · [第 9 条 · 前件合读与履行义务](条文补录15303.lean#L1253) · [10](宁夏回族自治区见义勇为人员奖励和保护条例.lean#L11) · [第 11 条 · 同句分段核对义务与禁止](条文补录14096.lean#L1488) · [第 12 条 · 适用语境与履行义务](条文补录14124.lean#L1609) · [第 13 条 · 完整前件与应办分支](条文补录14819.lean#L538) · [第 14 条 · 按项核对办理要求](条文补录14057.lean#L369) · [第 15 条 · 明列经办方与办理记录](条文补录14001.lean#L357) · [第 16 条 · 指定主体实际经办的核对](条文补录14075.lean#L1642) · [第 17 条 · 机构身份与应办事项记录](条文补录14847.lean#L1648) · [第 18 条 · 加强工作力度核对](条文补录14098.lean#L117) · [第 19 条 · 明确要求的前件与履行记录](条文补录17201.lean#L986) · [第 20 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L419) · [第 21 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L58) · [第 22 条 · 按明文援引核对办理](条文补录14114.lean#L12) · [第 23 条 · 义务和禁令分句分别核对](条文补录14873.lean#L172) · [第 24 条 · 机构身份与应办事项记录](条文补录14091.lean#L1108) · [25](宁夏回族自治区见义勇为人员奖励和保护条例.lean#L32) · [第 26 条 · 完整前件与应办分支](条文补录14030.lean#L1082) · [第 27 条 · 机构身份与应办事项记录](条文补录14091.lean#L1126) · [第 28 条 · 完整前件与应办分支](条文补录14030.lean#L1099) · [第 29 条 · 前件合读与履行义务](条文补录15303.lean#L1271) · [第 30 条 · 将字限定与同案行为核对](条文补录14020.lean#L131) · [第 31 条 · 同一义务下的连续要求记录](条文补录14004.lean#L113) · [第 32 条 · 监督主体与受监督对象](条文补录23201.lean#L71) · [第 33 条 · 单项政策用词核对](条文补录14854.lean#L10) · [第 34 条 · 处理依据转引核对](条文补录14033.lean#L803) · [第 35 条 · 后续条件和初始情形分开核对](条文补录14028.lean#L840) · [第 36 条 · 处分对象及认定核对](条文补录14033.lean#L821) · [第 37 条 · 追责前提及认定核对](条文补录14033.lean#L839) · [第 38 条 · 刑事责任分支](条文补录14116.lean#L533) · [第 39 条 · 条件授权分支核对](条文补录14813.lean#L26) · [第 40 条 · 参照依据与可比性记录](条文补录14066.lean#L74) · [第 41 条 · 直接适用与事项核对](条文补录14012.lean#L81) · [第 42 条 · 何时开始施行](条文补录14202.lean#L622) |
| [宁夏回族自治区计算机信息系统安全保护条例](原文/宁夏回族自治区计算机信息系统安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e) | 40 | [第 1 条 · 制定目的与明列依据核对](条文补录14044.lean#L1595) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L1016) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L280) · [第 4 条 · 限定方式与履行义务](条文补录14124.lean#L1626) · [第 5 条 · 按项核对办理规定](条文补录14057.lean#L386) · [第 6 条 · 前件与履行记录](条文补录14043.lean#L1362) · [第 7 条 · 逐年办理](条文补录14105.lean#L130) · [第 8 条 · 前件合读与履行义务](条文补录15303.lean#L1289) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L713) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L924) · [第 11 条 · 公共服务及行政工作列举的职责](条文补录45601.lean#L7) · [第 12 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L89) · [第 13 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L324) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L638) · [第 15 条 · 条文主体的义务与禁止类型](条文补录32402.lean#L88) · [第 16 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L137) · [第 17 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1167) · [第 18 条 · 行为限制对象与共同例外](条文补录27201.lean#L261) · [第 19 条 · 逐项履行和适用性核对](条文补录14078.lean#L197) · [第 20 条 · 适用语境与履行义务](条文补录14124.lean#L1643) · [第 21 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L470) · [第 22 条 · 前件合读与履行义务](条文补录15303.lean#L1307) · [第 23 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L308) · [24](宁夏回族自治区计算机信息系统安全保护条例.lean#L11) · [第 25 条 · 适用语境与履行义务](条文补录14124.lean#L1660) · [第 26 条 · 明示主体的整句履行义务](条文补录14902.lean#L96) · [第 27 条 · 前件合读与履行义务](条文补录15303.lean#L1325) · [第 28 条 · 适用语境与履行义务](条文补录14124.lean#L1677) · [第 29 条 · 明示主体的整句选择办理](条文补录15004.lean#L79) · [第 30 条 · 对字限定与同案行为核对](条文补录14020.lean#L146) · [31](宁夏回族自治区计算机信息系统安全保护条例.lean#L36) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1073) · [第 33 条 · 刑事责任分支](条文补录14116.lean#L546) · [第 34 条 · 完整引文语境下的选择办理](条文补录17801.lean#L353) · [第 35 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L93) · [第 36 条 · 分句条件义务](条文补录14018.lean#L118) · [第 37 条 · 刑事责任分支](条文补录14116.lean#L559) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1184) · [第 39 条 · 分项释义同一对象核对](条文补录14129.lean#L131) · [第 40 条 · 何时开始施行](条文补录14202.lean#L636) |
| [宁夏回族自治区财政监督条例](原文/宁夏回族自治区财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1613) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L53) · [第 3 条 · 同一义务下的连续要求记录](条文补录14004.lean#L130) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L1144) · [第 5 条 · 适用语境与禁止行为](条文补录14124.lean#L1694) · [第 6 条 · 适用语境与行使权利](条文补录14125.lean#L11) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1355) · [第 8 条 · 指定主体实际经办的核对](条文补录14075.lean#L1659) · [第 9 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L1506) · [第 10 条 · 列举事项的分项归属](条文补录14045.lean#L1593) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L731) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L354) · [13](宁夏回族自治区财政监督条例.lean#L11) · [第 14 条 · 完整前件与应办分支](条文补录14030.lean#L1116) · [第 15 条 · 对应履行行为与禁止行为](条文补录14073.lean#L33) · [16](宁夏回族自治区财政监督条例.lean#L28) · [第 17 条 · 处罚条件及认定核对](条文补录14033.lean#L857) · [第 18 条 · 行使条件与完整事项](条文补录14014.lean#L25) · [第 19 条 · 机构身份与应办事项记录](条文补录14091.lean#L1162) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1201) · [第 21 条 · 条件许可行为](条文补录14099.lean#L155) · [第 22 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1372) · [第 23 条 · 何时开始施行](条文补录14202.lean#L650) |
| [宁夏回族自治区贺兰山东麓葡萄酒产区保护条例](原文/宁夏回族自治区贺兰山东麓葡萄酒产区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1631) · [第 2 条 · 直接适用与事项核对](条文补录14012.lean#L95) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L336) · [第 4 条 · 适用语境与履行义务](条文补录14125.lean#L28) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L1180) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L1198) · [第 7 条 · 机构身份与应办事项记录](条文补录14091.lean#L1216) · [第 8 条 · 机构身份与应办事项记录](条文补录14091.lean#L1234) · [第 9 条 · 机构身份与应办事项记录](条文补录14091.lean#L1252) · [第 10 条 · 单独分句中的禁止行为](条文补录16401.lean#L749) · [第 11 条 · 完整前件与应办分支](条文补录14030.lean#L1133) · [第 12 条 · 明列依据与办理记录核对](条文补录14002.lean#L116) · [第 13 条 · 两项措施逐项核对](条文补录14101.lean#L411) · [第 14 条 · 机构身份与应办事项记录](条文补录14091.lean#L1270) · [15](宁夏回族自治区贺兰山东麓葡萄酒产区保护条例.lean#L11) · [第 16 条 · 机构身份与应办事项记录](条文补录14091.lean#L1288) · [第 17 条 · 机构身份与应办事项记录](条文补录14091.lean#L1306) · [18](宁夏回族自治区贺兰山东麓葡萄酒产区保护条例.lean#L33) · [第 19 条 · 完整前件与适用依据分支](条文补录14030.lean#L1150) · [第 20 条 · 工作措施与目标分列核对](条文补录14101.lean#L430) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L1343) · [第 22 条 · 机构身份与应办事项记录](条文补录14091.lean#L1324) · [第 23 条 · 明示主体的整句履行义务](条文补录14902.lean#L113) · [第 24 条 · 前件合读与履行义务](条文补录15303.lean#L1361) · [第 25 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L219) · [第 26 条 · 前件合读与履行义务](条文补录15303.lean#L1379) · [第 27 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L140) · [第 28 条 · 主语或事项与履行记录](条文补录14043.lean#L1380) · [第 29 条 · 列举禁令的行为命中](条文补录14045.lean#L1610) · [第 30 条 · 工作措施与目标分列核对](条文补录14101.lean#L449) · [第 31 条 · 前件合读与履行义务](条文补录15303.lean#L1397) · [第 32 条 · 适用语境与履行义务](条文补录14125.lean#L45) · [第 33 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L943) · [第 34 条 · 可选行为记录](条文补录14093.lean#L335) · [第 35 条 · 列举禁令的行为命中](条文补录14045.lean#L1627) · [第 36 条 · 机构身份与应办事项记录](条文补录14091.lean#L1342) · [第 37 条 · 机构身份与应办事项记录](条文补录14091.lean#L1360) · [第 38 条 · 机构身份与应办事项记录](条文补录14091.lean#L1378) · [第 39 条 · 加强工作力度核对](条文补录14098.lean#L130) · [第 40 条 · 机构身份与应办事项记录](条文补录14091.lean#L1396) · [第 41 条 · 指定主体实际经办的核对](条文补录14075.lean#L1676) · [第 42 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L962) · [第 43 条 · 制度建设动作核对](条文补录14067.lean#L311) · [第 44 条 · 工作措施与目标分列核对](条文补录14101.lean#L468) · [第 45 条 · 机构身份与应办事项记录](条文补录14091.lean#L1414) · [第 46 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L298) · [第 47 条 · 指定主体实际经办的核对](条文补录14075.lean#L1693) · [第 48 条 · 机构身份与应办事项记录](条文补录14091.lean#L1432) · [第 49 条 · 处理依据转引核对](条文补录14033.lean#L875) · [第 50 条 · 责令事项及前提核对](条文补录14033.lean#L893) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1091) · [第 52 条 · 立即指令核对](条文补录14113.lean#L54) · [第 53 条 · 处分对象及认定核对](条文补录14033.lean#L911) · [第 54 条 · 参照依据与可比性记录](条文补录14066.lean#L90) · [第 55 条 · 何时开始施行](条文补录14202.lean#L664) |
| [宁夏回族自治区进出口商品检验监督管理条例](原文/宁夏回族自治区进出口商品检验监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3) | 45 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L165) · [第 2 条 · 前件合读与履行义务](条文补录15303.lean#L1415) · [第 3 条 · 职责主体与前置条件](条文补录19601.lean#L139) · [第 4 条 · 前件合读与选择办理](条文补录15303.lean#L1433) · [第 5 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L691) · [第 6 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L708) · [第 7 条 · 明示必要前提与行为顺序](条文补录23301.lean#L72) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录14858.lean#L96) · [第 9 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L725) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L656) · [第 11 条 · 前件和对应事项之事后办理](条文补录19501.lean#L674) · [第 12 条 · 适用语境与履行义务](条文补录14871.lean#L62) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L1451) · [第 14 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L240) · [第 15 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L742) · [第 16 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L317) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L1469) · [第 18 条 · 条件与规范方向核对](条文补录14404.lean#L11) · [第 19 条 · 前件合读与履行义务](条文补录15303.lean#L1487) · [第 20 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L759) · [第 21 条 · 明示必要前提与行为顺序](条文补录23301.lean#L88) · [第 22 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1004) · [第 23 条 · 单独分句中的选择办理](条文补录16401.lean#L767) · [第 24 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1545) · [第 25 条 · 完整前件与应办分支](条文补录14401.lean#L45) · [第 26 条 · 明示办理依据和办理记录](条文补录14810.lean#L29) · [第 27 条 · 同一事项中的两类活动记录](条文补录35001.lean#L100) · [第 28 条 · 正向行为及其限定核对](条文补录14859.lean#L220) · [第 29 条 · 指定主体实际经办的核对](条文补录14844.lean#L486) · [第 30 条 · 分句明示机构与承办事项](条文补录16201.lean#L208) · [31](宁夏回族自治区进出口商品检验监督管理条例.lean#L11) · [第 32 条 · 前件合读与履行义务](条文补录15303.lean#L1505) · [第 33 条 · 单独分句中的禁止行为](条文补录16401.lean#L785) · [第 34 条 · 前件合读与履行义务](条文补录15303.lean#L1523) · [第 35 条 · 地方制度涉及的职责范围与受益对象](条文补录39201.lean#L24) · [第 36 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L776) · [第 37 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L793) · [第 38 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1566) · [第 39 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1587) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L436) · [第 41 条 · 刑事责任分支](条文补录14866.lean#L104) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1109) · [43](宁夏回族自治区进出口商品检验监督管理条例.lean#L26) · [第 44 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L1127) · [第 45 条 · 何时开始施行](条文补录14403.lean#L101) |
| [宁夏回族自治区道路交通安全条例](原文/宁夏回族自治区道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf) | 105 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L317) · [第 2 条 · 主语或事项与履行记录](条文补录14043.lean#L1398) · [第 3 条 · 机构身份与应办事项记录](条文补录14091.lean#L1450) · [第 4 条 · 适用语境与履行义务](条文补录14125.lean#L62) · [第 5 条 · 适用语境与履行义务](条文补录14125.lean#L79) · [第 6 条 · 适用语境与履行义务](条文补录14871.lean#L79) · [第 7 条 · 直接禁止行为](条文补录14118.lean#L156) · [第 8 条 · 明示主体的整句履行义务](条文补录14902.lean#L130) · [第 9 条 · 适用语境与履行义务](条文补录14125.lean#L96) · [第 10 条 · 完整引文语境下的履行义务](条文补录17801.lean#L371) · [第 11 条 · 适用语境与履行义务](条文补录14125.lean#L113) · [第 12 条 · 制度运行与推行核对](条文补录14841.lean#L206) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L1541) · [第 14 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1022) · [第 15 条 · 完整前件与禁止分支](条文补录14030.lean#L1167) · [第 16 条 · 前件合读与履行义务](条文补录15303.lean#L1559) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L725) · [18](宁夏回族自治区道路交通安全条例.lean#L11) · [第 19 条 · 前件合读与履行义务](条文补录15303.lean#L1577) · [20](宁夏回族自治区道路交通安全条例.lean#L29) · [第 21 条 · 同句分段核对义务与禁止](条文补录14096.lean#L1524) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1040) · [第 23 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L453) · [第 24 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L129) · [第 25 条 · 前件合读与履行义务](条文补录15303.lean#L1595) · [第 26 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L487) · [第 27 条 · 适用语境与禁止行为](条文补录14125.lean#L130) · [第 28 条 · 适用语境与履行义务](条文补录14125.lean#L147) · [第 29 条 · 适用语境与禁止行为](条文补录14871.lean#L96) · [第 30 条 · 适用语境与履行义务](条文补录14125.lean#L164) · [第 31 条 · 适用语境与禁止行为](条文补录14125.lean#L181) · [第 32 条 · 同句分段核对禁止与禁止](条文补录14096.lean#L1542) · [第 33 条 · 适用语境与禁止行为](条文补录14125.lean#L198) · [第 34 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L1608) · [第 35 条 · 前件合读与履行义务](条文补录15303.lean#L1613) · [第 36 条 · 同句分段核对禁止与禁止](条文补录14096.lean#L1560) · [第 37 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1058) · [第 38 条 · 首项核对办理要求](条文补录17501.lean#L432) · [第 39 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1389) · [第 40 条 · 适用语境与履行义务](条文补录14125.lean#L215) · [第 41 条 · 同句分段核对禁止与禁止](条文补录14096.lean#L1578) · [第 42 条 · 办理场合下的义务记录](条文补录14048.lean#L285) · [第 43 条 · 驾驶人与乘车人迅速撤离义务的例外](条文补录44602.lean#L7) · [第 44 条 · 同案履行及禁止核对](条文补录14836.lean#L10) · [第 45 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L147) · [第 46 条 · 前件合读与履行义务](条文补录15303.lean#L1631) · [第 47 条 · 适用语境与禁止行为](条文补录14125.lean#L232) · [第 48 条 · 限定方式与履行义务](条文补录14871.lean#L113) · [第 49 条 · 前件合读与选择办理](条文补录15303.lean#L1649) · [第 50 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L1629) · [第 51 条 · 逐项要求的履行记录](条文补录14045.lean#L1644) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1218) · [第 53 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1406) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1235) · [第 55 条 · 适用语境与禁止行为](条文补录14125.lean#L249) · [第 56 条 · 前件合读与履行义务](条文补录15303.lean#L1667) · [第 57 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L1650) · [第 58 条 · 适用语境与履行义务](条文补录14125.lean#L266) · [第 59 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L331) · [第 60 条 · 单项禁止记录核对](条文补录14015.lean#L312) · [第 61 条 · 依指定依据办理](条文补录14105.lean#L143) · [第 62 条 · 前件合读与履行义务](条文补录15303.lean#L1685) · [第 63 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L261) · [第 64 条 · 前件合读与履行义务](条文补录15303.lean#L1703) · [第 65 条 · 前件合读与禁止行为](条文补录15303.lean#L1721) · [第 66 条 · 完整引文语境下的选择办理](条文补录17801.lean#L389) · [第 67 条 · 明示主体的整句履行义务](条文补录14902.lean#L147) · [第 68 条 · 前件合读与履行义务](条文补录15303.lean#L1739) · [第 69 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L470) · [第 70 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L1145) · [第 71 条 · 指定事件之后的办理记录](条文补录14832.lean#L106) · [第 72 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L1163) · [第 73 条 · 前件合读与履行义务](条文补录15303.lean#L1757) · [第 74 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L810) · [第 75 条 · 明示主体的整句履行义务](条文补录14902.lean#L164) · [第 76 条 · 并列分句核对义务与义务](条文补录16501.lean#L48) · [第 77 条 · 前件合读与履行义务](条文补录15303.lean#L1775) · [第 78 条 · 适用语境与履行义务](条文补录14125.lean#L283) · [第 79 条 · 条件或办理时点对应的完整前件与禁止分支](条文补录17401.lean#L487) · [第 80 条 · 前件合读与履行义务](条文补录15303.lean#L1793) · [第 81 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1671) · [第 82 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1692) · [第 83 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1713) · [第 84 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1734) · [第 85 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1755) · [第 86 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1776) · [第 87 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1797) · [第 88 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1818) · [第 89 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1839) · [第 90 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1860) · [第 91 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1881) · [第 92 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1181) · [第 93 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1902) · [第 94 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L65) · [第 95 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1923) · [第 96 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1944) · [第 97 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1965) · [第 98 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L339) · [第 99 条 · 条件与规范方向核对](条文补录14047.lean#L131) · [第 100 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L334) · [第 101 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L83) · [第 102 条 · 责令事项及前提核对](条文补录14033.lean#L929) · [第 103 条 · 责令事项及前提核对](条文补录14033.lean#L947) · [第 104 条 · 首项核对列明范围](条文补录17501.lean#L453) · [第 105 条 · 何时开始施行](条文补录14202.lean#L678) |
| [宁夏回族自治区道路运输管理条例](原文/宁夏回族自治区道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1649) · [第 2 条 · 完整前件与适用依据分支](条文补录14030.lean#L1184) · [第 3 条 · 适用语境与履行义务](条文补录14125.lean#L300) · [第 4 条 · 机构身份与应办事项记录](条文补录14091.lean#L1468) · [第 5 条 · 指定主体实际经办的核对](条文补录14076.lean#L10) · [第 6 条 · 机构身份与应办事项记录](条文补录14091.lean#L1486) · [第 7 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L858) · [第 8 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L10) · [第 9 条 · 同句分段核对义务与义务](条文补录14096.lean#L1596) · [第 10 条 · 完整前件与应办分支](条文补录14030.lean#L1201) · [第 11 条 · 适用语境与禁止行为](条文补录14125.lean#L317) · [第 12 条 · 列举禁令的行为命中](条文补录14045.lean#L1661) · [第 13 条 · 机构身份与应办事项记录](条文补录14091.lean#L1504) · [第 14 条 · 前件合读与履行义务](条文补录15304.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14091.lean#L1522) · [第 16 条 · 机构身份与应办事项记录](条文补录14091.lean#L1540) · [17](宁夏回族自治区道路运输管理条例.lean#L11) · [第 18 条 · 同句分段核对义务与禁止](条文补录14096.lean#L1614) · [第 19 条 · 机构身份与应办事项记录](条文补录14091.lean#L1558) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1423) · [第 21 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1440) · [第 22 条 · 列举前两项分别核对](条文补录14053.lean#L232) · [23](宁夏回族自治区道路运输管理条例.lean#L34) · [第 24 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L354) · [第 25 条 · 逐项要求的履行记录](条文补录14045.lean#L1678) · [第 26 条 · 适用语境与履行义务](条文补录14125.lean#L334) · [第 27 条 · 前件合读与履行义务](条文补录15304.lean#L29) · [第 28 条 · 前件合读与履行义务](条文补录15304.lean#L47) · [第 29 条 · 机构身份与应办事项记录](条文补录14091.lean#L1576) · [第 30 条 · 义务履行逐份记录核对](条文补录14112.lean#L192) · [第 31 条 · 明示义务主体与共同条件](条文补录27201.lean#L282) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1252) · [第 33 条 · 逐项要求的履行记录](条文补录14045.lean#L1695) · [第 34 条 · 适用语境与履行义务](条文补录14125.lean#L351) · [第 35 条 · 义务履行逐份记录核对](条文补录14112.lean#L210) · [第 36 条 · 适用语境与履行义务](条文补录14125.lean#L368) · [第 37 条 · 前件合读与履行义务](条文补录15304.lean#L65) · [第 38 条 · 机构身份与应办事项记录](条文补录14091.lean#L1594) · [第 39 条 · 赔偿和致损归属核对](条文补录14033.lean#L965) · [第 40 条 · 前件合读与履行义务](条文补录15304.lean#L83) · [第 41 条 · 适用语境与禁止行为](条文补录14125.lean#L385) · [第 42 条 · 机构身份与应办事项记录](条文补录14091.lean#L1612) · [第 43 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L333) · [第 44 条 · 赔偿和致损归属核对](条文补录14033.lean#L983) · [第 45 条 · 首项明确行为的履行义务](条文补录18401.lean#L742) · [第 46 条 · 处理依据转引核对](条文补录14033.lean#L1001) · [第 47 条 · 处罚条件及认定核对](条文补录14033.lean#L1019) · [第 48 条 · 责令事项及前提核对](条文补录14033.lean#L1037) · [第 49 条 · 明列经办方与办理记录](条文补录14001.lean#L372) · [第 50 条 · 条件许可行为](条文补录14099.lean#L168) · [第 51 条 · 处分对象及认定核对](条文补录14033.lean#L1055) · [第 52 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L827) · [第 53 条 · 何时开始施行](条文补录14202.lean#L692) |
| [宁夏回族自治区邮政条例](原文/宁夏回族自治区邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa) | 55 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L1031) · [第 3 条 · 机构身份与应办事项记录](条文补录14091.lean#L1630) · [第 4 条 · 直接负责事项](条文补录14069.lean#L71) · [第 5 条 · 机构身份与应办事项记录](条文补录14091.lean#L1648) · [第 6 条 · 并列主体义务核对](条文补录14107.lean#L39) · [第 7 条 · 同一义务下的连续要求记录](条文补录14004.lean#L147) · [第 8 条 · 适用语境与履行义务](条文补录14125.lean#L402) · [第 9 条 · 正向行为及其限定核对](条文补录14109.lean#L876) · [第 10 条 · 主语或事项与履行记录](条文补录14043.lean#L1416) · [11](宁夏回族自治区邮政条例.lean#L11) · [第 12 条 · 明列经办方与办理记录](条文补录14001.lean#L387) · [第 13 条 · 机构身份与应办事项记录](条文补录14091.lean#L1666) · [第 14 条 · 同句分段核对义务与义务](条文补录14096.lean#L1632) · [第 15 条 · 同句分段核对义务与禁止](条文补录14096.lean#L1650) · [第 16 条 · 机构身份与应办事项记录](条文补录14091.lean#L1684) · [第 17 条 · 同句分段核对禁止与义务](条文补录14096.lean#L1668) · [第 18 条 · 机构身份与应办事项记录](条文补录14091.lean#L1702) · [第 19 条 · 禁止分支的明文例外](条文补录14127.lean#L102) · [第 20 条 · 适用语境与履行义务](条文补录14125.lean#L419) · [第 21 条 · 列举禁令的行为命中](条文补录14046.lean#L12) · [第 22 条 · 赔偿和致损归属核对](条文补录14033.lean#L1073) · [第 23 条 · 义务中的两项关联记录](条文补录14061.lean#L80) · [第 24 条 · 同句分段核对禁止与禁止](条文补录14096.lean#L1686) · [第 25 条 · 适用语境与履行义务](条文补录14125.lean#L436) · [第 26 条 · 适用语境与履行义务](条文补录14125.lean#L453) · [第 27 条 · 赔偿和致损归属核对](条文补录14033.lean#L1091) · [第 28 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L67) · [第 29 条 · 机构身份与应办事项记录](条文补录14091.lean#L1720) · [第 30 条 · 机构身份与应办事项记录](条文补录14091.lean#L1738) · [第 31 条 · 机构身份与应办事项记录](条文补录14091.lean#L1756) · [第 32 条 · 禁止分支的明文例外](条文补录14127.lean#L120) · [第 33 条 · 指定主体实际经办的核对](条文补录14076.lean#L27) · [第 34 条 · 适用语境与履行义务](条文补录14125.lean#L470) · [第 35 条 · 前件和对应事项之同时办理](条文补录19501.lean#L692) · [第 36 条 · 限定方式与履行义务](条文补录14125.lean#L487) · [第 37 条 · 两项措施逐项核对](条文补录14101.lean#L487) · [第 38 条 · 清单许可适用](条文补录14021.lean#L13) · [第 39 条 · 及时办理](条文补录14105.lean#L156) · [第 40 条 · 完整前件与指定办理分支](条文补录14030.lean#L1218) · [第 41 条 · 列举禁令的行为命中](条文补录14046.lean#L29) · [42](宁夏回族自治区邮政条例.lean#L26) · [第 43 条 · 按引导语核对前两项义务](条文补录16301.lean#L1269) · [第 44 条 · 机构身份与应办事项记录](条文补录14091.lean#L1774) · [第 45 条 · 适用语境与履行义务](条文补录14125.lean#L504) · [第 46 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L504) · [第 47 条 · 完整前件与指定办理分支](条文补录14030.lean#L1235) · [第 48 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L844) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1286) · [第 50 条 · 刑事责任分支](条文补录14116.lean#L572) · [第 51 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L101) · [第 52 条 · 条件许可行为](条文补录14099.lean#L181) · [第 53 条 · 刑事责任分支](条文补录14116.lean#L585) · [第 54 条 · 同版术语与属类核对](条文补录14131.lean#L63) · [第 55 条 · 何时开始施行](条文补录14202.lean#L706) |
| [宁夏回族自治区野生动物保护实施办法](原文/宁夏回族自治区野生动物保护实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932) | 34 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L182) · [第 2 条 · 明示的遵守事项与依据](条文补录25501.lean#L73) · [第 3 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L1986) · [第 4 条 · 单独分句中的禁止行为](条文补录16401.lean#L803) · [第 5 条 · 前件合读与履行义务](条文补录15304.lean#L101) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L226) · [第 7 条 · 转引依据与办理记录](条文补录14840.lean#L378) · [第 8 条 · 前件合读与履行义务](条文补录15304.lean#L119) · [第 9 条 · 前件合读与履行义务](条文补录15304.lean#L137) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L244) · [第 11 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L407) · [第 12 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L354) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L759) · [第 14 条 · 前件和对应事项之同时办理](条文补录19501.lean#L710) · [第 15 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L164) · [第 16 条 · 前件合读与履行义务](条文补录15304.lean#L155) · [第 17 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L135) · [第 18 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L861) · [第 19 条 · 前件合读与履行义务](条文补录15304.lean#L173) · [第 20 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L41) · [第 21 条 · 前件合读与履行义务](条文补录15304.lean#L191) · [第 22 条 · 前件合读与履行义务](条文补录15304.lean#L209) · [第 23 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L2007) · [第 24 条 · 本法规的违反与遵守](条文补录32602.lean#L22) · [25](宁夏回族自治区野生动物保护实施办法.lean#L11) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1199) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1217) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1235) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L878) · [第 30 条 · 证件违法并处项目与罚款范围](条文补录46404.lean#L6) · [第 31 条 · 追责前提及认定核对](条文补录14821.lean#L1109) · [第 32 条 · 处分对象及认定核对](条文补录14821.lean#L1127) · [33](宁夏回族自治区野生动物保护实施办法.lean#L31) · [第 34 条 · 何时开始施行](条文补录14403.lean#L115) |
| [宁夏回族自治区长城保护条例](原文/宁夏回族自治区长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1667) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L1046) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L408) · [第 4 条 · 前件合读与履行义务](条文补录15304.lean#L227) · [第 5 条 · 机构身份与职责记录](条文补录14091.lean#L1792) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L316) · [第 7 条 · 机构身份与应办事项记录](条文补录14092.lean#L10) · [第 8 条 · 适用语境与履行义务](条文补录14125.lean#L521) · [第 9 条 · 主语或事项与履行记录](条文补录14043.lean#L1434) · [第 10 条 · 适用语境与履行义务](条文补录14125.lean#L538) · [第 11 条 · 适用语境与履行义务](条文补录14125.lean#L555) · [12](宁夏回族自治区长城保护条例.lean#L11) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L821) · [第 14 条 · 主语或事项与履行记录](条文补录14043.lean#L1452) · [第 15 条 · 适用语境与履行义务](条文补录14125.lean#L572) · [第 16 条 · 机构身份与应办事项记录](条文补录14092.lean#L28) · [第 17 条 · 同句分段核对义务与可选行为](条文补录14096.lean#L1704) · [第 18 条 · 适用语境与履行义务](条文补录14125.lean#L589) · [第 19 条 · 机构身份与可选事项记录](条文补录14092.lean#L46) · [第 20 条 · 机构身份与应办事项记录](条文补录14092.lean#L64) · [第 21 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1457) · [第 22 条 · 正向行为及其限定核对](条文补录14109.lean#L892) · [第 23 条 · 条件与行为同案核对](条文补录14845.lean#L26) · [第 24 条 · 同一义务下的连续要求记录](条文补录14004.lean#L164) · [第 25 条 · 列举禁令的行为命中](条文补录14046.lean#L46) · [第 26 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L162) · [第 27 条 · 适用语境与履行义务](条文补录14125.lean#L606) · [第 28 条 · 适用语境与履行义务](条文补录14125.lean#L623) · [第 29 条 · 适用语境与履行义务](条文补录14125.lean#L640) · [30](宁夏回族自治区长城保护条例.lean#L32) · [第 31 条 · 组织开展职责核对](条文补录14098.lean#L143) · [第 32 条 · 工作措施与目标分列核对](条文补录14101.lean#L506) · [第 33 条 · 同一义务下的连续要求记录](条文补录14004.lean#L181) · [第 34 条 · 前件合读与履行义务](条文补录15304.lean#L245) · [第 35 条 · 刑事责任分支](条文补录14116.lean#L598) · [第 36 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L521) · [第 37 条 · 处理依据转引核对](条文补录14033.lean#L1109) · [第 38 条 · 责令改正事项核对](条文补录14035.lean#L206) · [第 39 条 · 处理依据转引核对](条文补录14033.lean#L1127) · [第 40 条 · 何时开始施行](条文补录14202.lean#L720) |
| [宁夏回族自治区防沙治沙条例](原文/宁夏回族自治区防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3) | 44 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L1061) · [第 3 条 · 机构身份与职责记录](条文补录14092.lean#L82) · [第 4 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L47) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L100) · [第 6 条 · 机构身份与应办事项记录](条文补录14092.lean#L118) · [第 7 条 · 义务履行逐份记录核对](条文补录14112.lean#L228) · [第 8 条 · 机构身份与应办事项记录](条文补录14092.lean#L136) · [第 9 条 · 机构身份与应办事项记录](条文补录14092.lean#L154) · [10](宁夏回族自治区防沙治沙条例.lean#L11) · [第 11 条 · 报请批准或通过与结果记录](条文补录14115.lean#L149) · [第 12 条 · 主语或事项与履行记录](条文补录14043.lean#L1470) · [第 13 条 · 适用语境与选择办理](条文补录14125.lean#L657) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L839) · [第 15 条 · 完整前件与应办分支](条文补录14030.lean#L1252) · [第 16 条 · 同句分段核对禁止与义务](条文补录14096.lean#L1722) · [第 17 条 · 前件合读与履行义务](条文补录15304.lean#L263) · [第 18 条 · 机构身份与应办事项记录](条文补录14092.lean#L172) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L303) · [第 20 条 · 机构身份与应办事项记录](条文补录14092.lean#L190) · [第 21 条 · 转引依据与办理记录](条文补录14066.lean#L106) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L208) · [23](宁夏回族自治区防沙治沙条例.lean#L27) · [第 24 条 · 适用语境与履行义务](条文补录14125.lean#L674) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L226) · [第 26 条 · 指定主体实际经办的核对](条文补录14076.lean#L44) · [第 27 条 · 机构身份与应办事项记录](条文补录14092.lean#L244) · [第 28 条 · 列明手段与对应事项核对](条文补录14063.lean#L146) · [第 29 条 · 机构身份与应办事项记录](条文补录14092.lean#L262) · [第 30 条 · 同句分段核对可选行为与可选行为](条文补录14096.lean#L1740) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L876) · [第 32 条 · 前件和对应事项之事后办理](条文补录19501.lean#L728) · [第 33 条 · 主语或事项与履行记录](条文补录14043.lean#L1488) · [第 34 条 · 机构身份与应办事项记录](条文补录14092.lean#L280) · [第 35 条 · 转引依据与办理记录](条文补录14066.lean#L122) · [第 36 条 · 鼓励支持职责核对](条文补录14098.lean#L156) · [第 37 条 · 适用语境与履行义务](条文补录14125.lean#L691) · [第 38 条 · 责令事项及前提核对](条文补录14033.lean#L1145) · [第 39 条 · 处分对象及认定核对](条文补录14033.lean#L1163) · [第 40 条 · 同版引款前件](条文补录14025.lean#L66) · [第 41 条 · 责令事项及前提核对](条文补录14033.lean#L1181) · [第 42 条 · 条件许可行为](条文补录14099.lean#L194) · [第 43 条 · 处分对象及认定核对](条文补录14033.lean#L1199) · [第 44 条 · 何时开始施行](条文补录14202.lean#L734) |
| [宁夏回族自治区防震减灾条例](原文/宁夏回族自治区防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3) | 50 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L199) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L1076) · [3](宁夏回族自治区防震减灾条例.lean#L11) · [4](宁夏回族自治区防震减灾条例.lean#L27) · [第 5 条 · 适用语境与履行义务](条文补录14125.lean#L708) · [第 6 条 · 逐年活动所在周核对](条文补录14011.lean#L26) · [第 7 条 · 指定主体实际经办的核对](条文补录14076.lean#L61) · [第 8 条 · 适用语境与履行义务](条文补录14125.lean#L725) · [第 9 条 · 机构身份与应办事项记录](条文补录14092.lean#L298) · [第 10 条 · 首项核对办理要求](条文补录17501.lean#L474) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L504) · [第 12 条 · 同一义务下的连续要求记录](条文补录14004.lean#L198) · [第 13 条 · 限定方式与履行义务](条文补录14125.lean#L742) · [第 14 条 · 转引依据与办理记录](条文补录14066.lean#L138) · [第 15 条 · 适用语境与履行义务](条文补录14125.lean#L759) · [第 16 条 · 明示并列义务同案核对](条文补录14062.lean#L107) · [第 17 条 · 机构身份与应办事项记录](条文补录14092.lean#L316) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L425) · [第 19 条 · 机构身份与应办事项记录](条文补录14092.lean#L334) · [第 20 条 · 适用语境与履行义务](条文补录14125.lean#L776) · [第 21 条 · 机构身份与应办事项记录](条文补录14092.lean#L352) · [第 22 条 · 转引依据与办理记录](条文补录14066.lean#L154) · [第 23 条 · 条件与行为同案核对](条文补录14079.lean#L176) · [第 24 条 · 层级职责核对](条文补录14054.lean#L73) · [第 25 条 · 指定主体实际经办的核对](条文补录14076.lean#L78) · [第 26 条 · 机构身份与应办事项记录](条文补录14092.lean#L370) · [第 27 条 · 机构身份与应办事项记录](条文补录14092.lean#L388) · [第 28 条 · 明示主体的整句履行义务](条文补录15004.lean#L96) · [第 29 条 · 明示主体的整句履行义务](条文补录14902.lean#L181) · [第 30 条 · 首项核对办理要求](条文补录17501.lean#L495) · [第 31 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L1474) · [第 32 条 · 履行时间限定核对](条文补录14005.lean#L106) · [第 33 条 · 明示主体的整句履行义务](条文补录14902.lean#L198) · [第 34 条 · 适用语境与履行义务](条文补录14125.lean#L793) · [第 35 条 · 前件合读与履行义务](条文补录15304.lean#L281) · [第 36 条 · 正向行为及其限定核对](条文补录14109.lean#L908) · [第 37 条 · 机构身份与应办事项记录](条文补录14092.lean#L406) · [第 38 条 · 适用语境与履行义务](条文补录14125.lean#L810) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1303) · [第 40 条 · 前件合读与履行义务](条文补录15304.lean#L299) · [第 41 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L521) · [第 42 条 · 按项核对择一事由](条文补录14057.lean#L403) · [第 43 条 · 责令事项及前提核对](条文补录14033.lean#L1217) · [第 44 条 · 责令事项及前提核对](条文补录14033.lean#L1235) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1253) · [第 46 条 · 处分对象与直接责任核对](条文补录14038.lean#L203) · [第 47 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L119) · [第 48 条 · 追责前提及认定核对](条文补录14033.lean#L1253) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1320) · [第 50 条 · 何时开始施行](条文补录14202.lean#L748) |
| [宁夏回族自治区非物质文化遗产保护条例](原文/宁夏回族自治区非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1685) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L1091) · [第 3 条 · 完整前件与适用依据分支](条文补录14030.lean#L1269) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L1076) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L424) · [第 6 条 · 机构身份与职责记录](条文补录14092.lean#L442) · [第 7 条 · 适用语境与履行义务](条文补录14125.lean#L827) · [第 8 条 · 机构身份与应办事项记录](条文补录14092.lean#L460) · [第 9 条 · 适用语境与履行义务](条文补录14125.lean#L844) · [第 10 条 · 机构身份与应办事项记录](条文补录14092.lean#L478) · [第 11 条 · 明示主体的整句选择办理](条文补录14902.lean#L215) · [第 12 条 · 主语或事项与履行记录](条文补录14043.lean#L1506) · [第 13 条 · 机构身份与应办事项记录](条文补录14092.lean#L496) · [第 14 条 · 指定事件之后的办理记录](条文补录14049.lean#L842) · [第 15 条 · 指定事件之后的办理记录](条文补录14049.lean#L858) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L981) · [第 17 条 · 机构身份与可选事项记录](条文补录14092.lean#L514) · [第 18 条 · 机构身份与职责记录](条文补录14092.lean#L532) · [第 19 条 · 机构身份与应办事项记录](条文补录14092.lean#L550) · [第 20 条 · 机构身份与应办事项记录](条文补录14092.lean#L568) · [21](宁夏回族自治区非物质文化遗产保护条例.lean#L11) · [第 22 条 · 所据情况和办理记录](条文补录14016.lean#L233) · [第 23 条 · 选项和选项分句分别核对](条文补录14130.lean#L316) · [第 24 条 · 机构身份与应办事项记录](条文补录14092.lean#L586) · [第 25 条 · 办理行为及其法定或书面要求](条文补录36403.lean#L29) · [第 26 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L894) · [27](宁夏回族自治区非物质文化遗产保护条例.lean#L31) · [第 28 条 · 按项核对办理要求](条文补录14057.lean#L420) · [第 29 条 · 明列依据与可选行为核对](条文补录14002.lean#L131) · [第 30 条 · 机构身份与应办事项记录](条文补录14092.lean#L604) · [第 31 条 · 机构身份与应办事项记录](条文补录14092.lean#L622) · [第 32 条 · 义务和选项分句分别核对](条文补录14130.lean#L332) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1000) · [第 34 条 · 机构身份与可选事项记录](条文补录14092.lean#L640) · [第 35 条 · 机构身份与应办事项记录](条文补录14092.lean#L658) · [第 36 条 · 机构身份与应办事项记录](条文补录14092.lean#L676) · [第 37 条 · 适用语境与履行义务](条文补录14125.lean#L861) · [第 38 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L75) · [第 39 条 · 机构身份与应办事项记录](条文补录14092.lean#L694) · [第 40 条 · 可选行为记录](条文补录14093.lean#L354) · [第 41 条 · 机构身份与应办事项记录](条文补录14092.lean#L712) · [第 42 条 · 机构身份与应办事项记录](条文补录14092.lean#L730) · [第 43 条 · 机构身份与应办事项记录](条文补录14092.lean#L748) · [第 44 条 · 并列主体的禁止行为](条文补录14106.lean#L416) · [第 45 条 · 机构身份与应办事项记录](条文补录14092.lean#L766) · [第 46 条 · 机构身份与应办事项记录](条文补录14092.lean#L784) · [第 47 条 · 同一义务下的连续要求记录](条文补录14004.lean#L215) · [第 48 条 · 机构身份与应办事项记录](条文补录14092.lean#L802) · [第 49 条 · 机构身份与应办事项记录](条文补录14092.lean#L820) · [第 50 条 · 义务和禁令分句分别核对](条文补录14130.lean#L348) · [第 51 条 · 刑事责任分支](条文补录14116.lean#L611) · [第 52 条 · 处分对象及认定核对](条文补录14033.lean#L1271) · [第 53 条 · 责令事项及前提核对](条文补录14033.lean#L1289) · [第 54 条 · 何时开始施行](条文补录14202.lean#L762) |
| [宁夏回族自治区预算审查监督条例](原文/宁夏回族自治区预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1703) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L1106) · [第 3 条 · 适用语境与履行义务](条文补录14125.lean#L878) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L262) · [第 5 条 · 指定主体实际经办的核对](条文补录14076.lean#L95) · [第 6 条 · 同一义务下的连续要求记录](条文补录14004.lean#L232) · [第 7 条 · 机构身份与可选事项记录](条文补录14092.lean#L838) · [第 8 条 · 机构身份与应办事项记录](条文补录14092.lean#L856) · [第 9 条 · 机构身份与可选事项记录](条文补录14092.lean#L874) · [第 10 条 · 同句分段核对义务与禁止](条文补录14096.lean#L1758) · [第 11 条 · 机构身份与应办事项记录](条文补录14092.lean#L892) · [第 12 条 · 指定主体实际经办的核对](条文补录14076.lean#L112) · [第 13 条 · 机构身份与应办事项记录](条文补录14092.lean#L910) · [第 14 条 · 适用语境与履行义务](条文补录14125.lean#L895) · [第 15 条 · 机构身份与可选事项记录](条文补录14092.lean#L928) · [第 16 条 · 机构身份与应办事项记录](条文补录14092.lean#L946) · [第 17 条 · 机构身份与应办事项记录](条文补录14092.lean#L964) · [18](宁夏回族自治区预算审查监督条例.lean#L11) · [第 19 条 · 列举事项的分项归属](条文补录14046.lean#L63) · [第 20 条 · 同句分段核对义务与义务](条文补录14096.lean#L1776) · [第 21 条 · 列举事项的分项归属](条文补录14046.lean#L80) · [第 22 条 · 机构身份与应办事项记录](条文补录14092.lean#L982) · [第 23 条 · 机构身份与应办事项记录](条文补录14092.lean#L1000) · [第 24 条 · 机构身份与可选事项记录](条文补录14092.lean#L1018) · [第 25 条 · 机构身份与应办事项记录](条文补录14092.lean#L1036) · [26](宁夏回族自治区预算审查监督条例.lean#L28) · [第 27 条 · 适用语境与履行义务](条文补录14125.lean#L912) · [第 28 条 · 按项核对办理要求](条文补录14057.lean#L437) · [第 29 条 · 机构身份与应办事项记录](条文补录14092.lean#L1054) · [第 30 条 · 机构身份与应办事项记录](条文补录14092.lean#L1072) · [第 31 条 · 机构身份与应办事项记录](条文补录14092.lean#L1090) · [第 32 条 · 列举事项的分项归属](条文补录14046.lean#L97) · [第 33 条 · 转引依据与办理记录](条文补录14066.lean#L170) · [第 34 条 · 机构身份与应办事项记录](条文补录14092.lean#L1108) · [第 35 条 · 机构身份与应办事项记录](条文补录14092.lean#L1126) · [第 36 条 · 列举事项的分项归属](条文补录14046.lean#L114) · [第 37 条 · 机构身份与应办事项记录](条文补录14092.lean#L1144) · [第 38 条 · 机构身份与应办事项记录](条文补录14092.lean#L1162) · [第 39 条 · 机构身份与应办事项记录](条文补录14092.lean#L1180) · [第 40 条 · 机构身份与应办事项记录](条文补录14092.lean#L1198) · [第 41 条 · 同句分段核对义务与可选行为](条文补录14096.lean#L1794) · [第 42 条 · 处理依据转引核对](条文补录14033.lean#L1307) · [第 43 条 · 责令事项及前提核对](条文补录14033.lean#L1325) · [第 44 条 · 何时开始施行](条文补录14202.lean#L776) |
| [宁夏回族自治区预防接种管理条例](原文/宁夏回族自治区预防接种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9) | 50 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 2 条 · 地域边界与适用事项比对](条文补录14119.lean#L1121) · [第 3 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L538) · [第 4 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L630) · [第 5 条 · 适用语境与履行义务](条文补录14125.lean#L929) · [第 6 条 · 适用语境与履行义务](条文补录14125.lean#L946) · [第 7 条 · 条文主体的义务与禁止类型](条文补录32402.lean#L108) · [第 8 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L661) · [第 9 条 · 并列主体的禁止行为](条文补录14106.lean#L431) · [第 10 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L555) · [第 11 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L156) · [第 12 条 · 条文明列的对象与对应事项](条文补录46401.lean#L160) · [第 13 条 · 前件合读与履行义务](条文补录15304.lean#L317) · [第 14 条 · 前件合读与履行义务](条文补录15304.lean#L335) · [第 15 条 · 机构身份与应办事项记录](条文补录14092.lean#L1216) · [第 16 条 · 前件合读与履行义务](条文补录15304.lean#L353) · [第 17 条 · 报请办理环节与受文机关](条文补录29201.lean#L152) · [第 18 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L377) · [第 19 条 · 同一事项的多项并列要求](条文补录31901.lean#L38) · [第 20 条 · 前件合读与履行义务](条文补录15304.lean#L371) · [第 21 条 · 分项核对（异常反应定义）](条文补录46405.lean#L7) · [第 22 条 · 并列原则核对](条文补录14126.lean#L13) · [第 23 条 · 前件合读与履行义务](条文补录15304.lean#L389) · [第 24 条 · 向特定机关报告或申请](条文补录29201.lean#L170) · [第 25 条 · 指定主体实际经办的核对](条文补录14076.lean#L129) · [第 26 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L1271) · [第 27 条 · 前件合读与履行义务](条文补录15304.lean#L407) · [第 28 条 · 同句分段核对义务与禁止](条文补录14097.lean#L12) · [第 29 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L692) · [第 30 条 · 机构身份与应办事项记录](条文补录14092.lean#L1234) · [第 31 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L177) · [第 32 条 · 免费办理](条文补录14105.lean#L169) · [第 33 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L1019) · [第 34 条 · 层级履行核对](条文补录14054.lean#L88) · [第 35 条 · 前件合读与履行义务](条文补录15304.lean#L425) · [36](宁夏回族自治区预防接种管理条例.lean#L11) · [第 37 条 · 及时办理](条文补录14105.lean#L182) · [第 38 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L1289) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L1307) · [第 40 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L351) · [第 41 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L368) · [第 42 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L281) · [第 43 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L538) · [第 44 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L262) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1325) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1343) · [第 47 条 · 责令改正事项核对](条文补录14035.lean#L221) · [48](宁夏回族自治区预防接种管理条例.lean#L28) · [第 49 条 · 条文明列的对象与对应事项](条文补录46401.lean#L177) · [第 50 条 · 何时开始施行](条文补录18101.lean#L76) |
| [宁夏回族自治区预防未成年人犯罪条例](原文/宁夏回族自治区预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录14872.lean#L26) · [第 2 条 · 协同原则与两端核对](条文补录14850.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14871.lean#L130) · [第 4 条 · 适用语境与履行义务](条文补录14871.lean#L147) · [第 5 条 · 同一记录办理事项核对](条文补录14806.lean#L43) · [第 6 条 · 义务和禁令分句分别核对](条文补录14873.lean#L188) · [第 7 条 · 完整引文语境下的履行义务](条文补录17801.lean#L443) · [第 8 条 · 适用语境与禁止行为](条文补录14871.lean#L164) · [第 9 条 · 办理依据核对](条文补录14820.lean#L26) · [第 10 条 · 分句条件义务](条文补录14811.lean#L27) · [11](宁夏回族自治区预防未成年人犯罪条例.lean#L11) · [第 12 条 · 明示主体的整句履行义务](条文补录14902.lean#L232) · [第 13 条 · 适用语境与履行义务](条文补录14871.lean#L181) · [第 14 条 · 履行时间限定核对](条文补录14805.lean#L42) · [第 15 条 · 机构身份与应办事项记录](条文补录14847.lean#L1666) · [第 16 条 · 适用语境与履行义务](条文补录14871.lean#L198) · [第 17 条 · 机构身份与应办事项记录](条文补录14847.lean#L1684) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L746) · [第 19 条 · 机构身份与应办事项记录](条文补录14847.lean#L1702) · [20](宁夏回族自治区预防未成年人犯罪条例.lean#L31) · [第 21 条 · 适用语境与禁止行为](条文补录14871.lean#L215) · [第 22 条 · 机构身份与应办事项记录](条文补录14847.lean#L1720) · [第 23 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L895) · [第 24 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L107) · [第 25 条 · 适用语境与禁止行为](条文补录14871.lean#L232) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L857) · [第 27 条 · 前件合读与履行义务](条文补录15304.lean#L443) · [第 28 条 · 完整前件与应办分支](条文补录14819.lean#L555) · [第 29 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L2028) · [第 30 条 · 前件合读与履行义务](条文补录15304.lean#L461) · [第 31 条 · 为字限定与同案行为核对](条文补录14812.lean#L41) · [第 32 条 · 并列行为核对](条文补录14837.lean#L26) · [第 33 条 · 完整前件与应办分支](条文补录14819.lean#L572) · [第 34 条 · 所引规范类别与依据范围](条文补录31701.lean#L99) · [第 35 条 · 适用语境与履行义务](条文补录14871.lean#L249) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L912) · [第 37 条 · 处分对象及认定核对](条文补录14821.lean#L1145) · [第 38 条 · 处罚条件及认定核对](条文补录14821.lean#L1163) · [第 39 条 · 处罚条件及认定核对](条文补录14821.lean#L1181) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1361) · [第 41 条 · 处分对象与直接责任核对](条文补录14824.lean#L27) · [第 42 条 · 责令事项及前提核对](条文补录14821.lean#L1199) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1379) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L1397) · [第 45 条 · 处分对象及认定核对](条文补录14821.lean#L1217) · [第 46 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L48) · [第 47 条 · 何时开始施行](条文补录14202.lean#L790) |
| [宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例](原文/宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14044.lean#L1721) · [第 2 条 · 主语或事项与履行记录](条文补录14043.lean#L1524) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14064.lean#L426) · [第 4 条 · 机构身份与应办事项记录](条文补录14092.lean#L1252) · [第 5 条 · 机构身份与应办事项记录](条文补录14092.lean#L1270) · [第 6 条 · 机构身份与职责记录](条文补录14092.lean#L1288) · [第 7 条 · 机构身份与应办事项记录](条文补录14092.lean#L1306) · [第 8 条 · 机构身份与应办事项记录](条文补录14092.lean#L1324) · [第 9 条 · 指定主体实际经办的核对](条文补录14076.lean#L146) · [第 10 条 · 两处明示条件及对应事项核对](条文补录14028.lean#L912) · [11](宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例.lean#L11) · [第 12 条 · 适用语境与履行义务](条文补录14125.lean#L963) · [第 13 条 · 地方制度与区域适用事项](条文补录41401.lean#L517) · [第 14 条 · 适用语境与禁止行为](条文补录14125.lean#L980) · [第 15 条 · 主语或事项与履行记录](条文补录14043.lean#L1542) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1337) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L164) · [第 18 条 · 完整前件与应办分支](条文补录14030.lean#L1286) · [第 19 条 · 逐项要求的履行记录](条文补录14046.lean#L131) · [第 20 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L181) · [第 21 条 · 首项核对列明范围](条文补录17501.lean#L516) · [第 22 条 · 适用语境与履行义务](条文补录14125.lean#L997) · [23](宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例.lean#L35) · [第 24 条 · 机构身份与应办事项记录](条文补录14092.lean#L1342) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1491) · [第 26 条 · 机构身份与应办事项记录](条文补录14092.lean#L1360) · [第 27 条 · 同一义务下的连续要求记录](条文补录14004.lean#L249) · [第 28 条 · 明确要求的前件与履行记录](条文补录17201.lean#L1095) · [第 29 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L174) · [第 30 条 · 转引依据与办理记录](条文补录14066.lean#L186) · [第 31 条 · 机构身份与应办事项记录](条文补录14092.lean#L1378) · [第 32 条 · 前件合读与履行义务](条文补录15304.lean#L479) · [第 33 条 · 前件合读与履行义务](条文补录15304.lean#L497) · [第 34 条 · 处罚条件及认定核对](条文补录14033.lean#L1343) · [第 35 条 · 处罚条件及认定核对](条文补录14033.lean#L1361) · [第 36 条 · 限期指令核对](条文补录14113.lean#L68) · [第 37 条 · 限期指令核对](条文补录14113.lean#L82) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1354) · [第 39 条 · 明示承办与办理环节](条文补录14013.lean#L122) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1371) · [第 41 条 · 明示承办与办理环节](条文补录14013.lean#L138) · [第 42 条 · 刑事责任分支](条文补录14116.lean#L624) · [第 43 条 · 何时开始施行](条文补录14202.lean#L804) |
| [宁夏回族自治区人民代表大会议事规则](原文/宁夏回族自治区人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 3 条 · 义务](行为规范001.lean#L12) · [第 4 条 · 决定审批主体](条文补录2201.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 比例下限](条文补录101.lean#L13) · [第 7 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 8 条 · 可选行为记录](条文补录9901.lean#L12) · [第 9 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 10 条 · 过半数](条文补录101.lean#L27) · [第 11 条 · 过半数](条文补录101.lean#L44) · [第 12 条 · 过半数](条文补录101.lean#L59) · [第 13 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 14 条 · 报告报送要求](条文补录2401.lean#L11) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 16 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 20 条 · 决定审批主体](条文补录2201.lean#L25) · [第 21 条 · 决定审批主体](条文补录2201.lean#L38) · [第 22 条 · 办理程度核对](条文补录2501.lean#L13) · [第 23 条 · 文件送达要求](条文补录2401.lean#L24) · [第 24 条 · 明示途径核对](条文补录2701.lean#L12) · [第 25 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 向特定机关报告或申请](条文补录29201.lean#L26) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 32 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 33 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 34 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 38 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 39 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 40 条 · 制定文件](条文补录1601.lean#L12) · [第 41 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 42 条 · 数量下限](条文补录101.lean#L73) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 44 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 45 条 · 前件和对应事项之事后办理](条文补录19501.lean#L80) · [第 46 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 47 条 · 前件和对应事项之事后办理](条文补录19501.lean#L98) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 51 条 · 通知告知要求](条文补录2401.lean#L37) · [第 52 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 54 条 · 条件义务](条文补录401.lean#L28) · [第 55 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 56 条 · 撤回后终止审议或质询](条文补录18601.lean#L44) · [第 57 条 · 可选行为记录](条文补录9901.lean#L31) · [第 58 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 59 条 · 条件义务](条文补录401.lean#L41) · [第 60 条 · 义务](行为规范001.lean#L16) · [第 61 条 · 代表发言表决范围](条文补录18601.lean#L62) · [第 62 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 63 条 · 报告报送要求](条文补录2401.lean#L50) · [第 64 条 · 过半数](条文补录101.lean#L86) · [第 65 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 66 条 · 本地机关的归属和特定职务](条文补录31401.lean#L57) · [第 67 条 · 地方制度与区域适用事项](条文补录41401.lean#L41) · [第 68 条 · 及时办理](条文补录1201.lean#L13) · [第 69 条 · 办理管理主体](条文补录2201.lean#L51) · [第 70 条 · 何时开始施行](条文补录14201.lean#L205) |
| [宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例](原文/宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 12 条 · 并列依据核对](条文补录2301.lean#L12) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 18 条 · 义务](行为规范001.lean#L35) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 20 条 · 义务](行为规范001.lean#L39) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 23 条 · 义务](行为规范001.lean#L43) · [第 24 条 · 义务](行为规范001.lean#L47) · [第 25 条 · 义务](行为规范001.lean#L51) · [第 26 条 · 义务](行为规范001.lean#L55) · [第 27 条 · 义务](行为规范001.lean#L59) · [第 28 条 · 义务](行为规范001.lean#L63) · [第 29 条 · 义务](行为规范001.lean#L67) · [第 30 条 · 义务](行为规范001.lean#L71) · [第 31 条 · 义务](行为规范001.lean#L75) · [第 32 条 · 义务](行为规范001.lean#L79) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 34 条 · 义务](行为规范001.lean#L83) · [第 35 条 · 义务](行为规范001.lean#L87) · [第 36 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 37 条 · 制度运行与推行核对](条文补录14841.lean#L131) · [第 38 条 · 适应关系核对](条文补录2701.lean#L38) · [第 39 条 · 义务](行为规范001.lean#L91) · [第 40 条 · 义务](行为规范001.lean#L95) · [第 41 条 · 义务](行为规范001.lean#L99) · [第 42 条 · 义务](行为规范001.lean#L103) · [第 43 条 · 义务](行为规范001.lean#L107) · [第 44 条 · 义务](行为规范001.lean#L111) · [第 45 条 · 义务](行为规范001.lean#L115) · [第 46 条 · 义务](行为规范001.lean#L119) · [第 47 条 · 义务](行为规范001.lean#L123) · [第 48 条 · 地方立法依据及事项（链接取显示文字）](条文补录45401.lean#L7) · [第 49 条 · 义务](行为规范001.lean#L127) · [第 50 条 · 义务](行为规范001.lean#L131) · [第 51 条 · 义务](行为规范001.lean#L135) · [第 52 条 · 义务](行为规范001.lean#L139) · [第 53 条 · 支持职责核对](条文补录2801.lean#L26) · [第 54 条 · 义务](行为规范001.lean#L143) · [第 55 条 · 义务](行为规范001.lean#L147) · [第 56 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L60) · [第 57 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 58 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 59 条 · 义务](行为规范001.lean#L151) · [第 60 条 · 义务](行为规范001.lean#L155) · [第 61 条 · 义务](行为规范001.lean#L159) · [第 62 条 · 义务](行为规范001.lean#L163) · [第 63 条 · 义务](行为规范001.lean#L167) · [第 64 条 · 义务](行为规范001.lean#L171) · [第 65 条 · 义务](行为规范001.lean#L175) · [第 66 条 · 义务](行为规范001.lean#L179) · [第 67 条 · 义务](行为规范001.lean#L183) · [第 68 条 · 义务](行为规范001.lean#L187) · [第 69 条 · 义务](行为规范001.lean#L191) · [第 70 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 71 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 72 条 · 义务](行为规范001.lean#L195) · [第 73 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 74 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L60) · [第 75 条 · 义务](行为规范001.lean#L199) · [第 76 条 · 义务](行为规范001.lean#L203) · [第 77 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 78 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 79 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 80 条 · 何时开始施行](条文补录001.lean#L14) |
| [宁夏回族自治区社会救助条例](原文/宁夏回族自治区社会救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 制度建立和完善分项核对](条文补录7201.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L210) · [第 6 条 · 工作措施与目标分列核对](条文补录14853.lean#L202) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L214) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L218) · [第 11 条 · 最低生活保障给付条件](条文补录36902.lean#L7) · [第 12 条 · 明示途径核对](条文补录2701.lean#L51) · [第 13 条 · 可选决策程序](条文补录3101.lean#L54) · [第 14 条 · 并列义务](条文补录401.lean#L67) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1202) · [第 16 条 · 条件许可行为](条文补录901.lean#L12) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 18 条 · 年满周岁](条文补录101.lean#L99) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1219) · [第 20 条 · 可选决策程序](条文补录3101.lean#L68) · [第 21 条 · 条件许可行为](条文补录901.lean#L25) · [第 22 条 · 主体许可行为](条文补录901.lean#L38) · [第 23 条 · 义务](行为规范001.lean#L222) · [第 24 条 · 并列两项任务](条文补录1101.lean#L26) · [第 25 条 · 本地机关的归属和特定职务](条文补录31401.lean#L185) · [第 26 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L537) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1236) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1253) · [第 29 条 · 义务](行为规范001.lean#L226) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1270) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 33 条 · 地方制度涉及的职责范围与受益对象](条文补录39201.lean#L7) · [第 34 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 35 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 38 条 · 就业救助的四类困难对象](条文补录38304.lean#L7) · [第 39 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L260) · [第 40 条 · 明示途径核对](条文补录2701.lean#L64) · [第 41 条 · 并列行为核对](条文补录2301.lean#L26) · [第 42 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 43 条 · 受灾人员救助情形](条文补录36903.lean#L7) · [第 44 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L315) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 46 条 · 县级以上职责](条文补录701.lean#L14) · [第 47 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 48 条 · 因灾临时生活救助条件](条文补录36904.lean#L7) · [第 49 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 50 条 · 任一情形](条文补录001.lean#L27) · [第 51 条 · 列明手段与对应事项核对](条文补录14838.lean#L11) · [第 52 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 53 条 · 阶段义务](条文补录501.lean#L15) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 55 条 · 义务](行为规范001.lean#L230) · [第 56 条 · 立即办理](条文补录1201.lean#L26) · [第 57 条 · 明示主体的整句履行义务](条文补录14901.lean#L1422) · [第 58 条 · 义务](行为规范001.lean#L234) · [第 59 条 · 义务](行为规范001.lean#L238) · [第 60 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 61 条 · 义务](行为规范001.lean#L242) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 63 条 · 义务](行为规范001.lean#L246) · [第 64 条 · 条件义务](条文补录401.lean#L80) · [第 65 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 66 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 67 条 · 条件义务](条文补录401.lean#L93) · [第 68 条 · 条件义务](条文补录401.lean#L106) · [第 69 条 · 义务](行为规范001.lean#L250) · [第 70 条 · 如实提供](条文补录1201.lean#L39) · [第 71 条 · 前件和对应事项之事实前提](条文补录19501.lean#L512) · [第 72 条 · 及时办理](条文补录1201.lean#L52) · [第 73 条 · 义务](行为规范001.lean#L254) · [第 74 条 · 适用语境与禁止行为](条文补录14870.lean#L1524) · [第 75 条 · 义务](行为规范001.lean#L258) · [第 76 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 77 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L96) · [第 78 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 79 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L911) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 81 条 · 法律法规转致](条文补录1001.lean#L39) · [第 82 条 · 何时开始施行](条文补录001.lean#L44) |
| [关于促进民族团结进步创建活动的决定](原文/关于促进民族团结进步创建活动的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a53c069c06c2) | 待核 | [原文第 23 行](原文/关于促进民族团结进步创建活动的决定.md?plain=1#L23) · [节选 · 行为要求](条文节选.lean#L8) |
| [宁夏回族自治区中小企业促进条例](原文/宁夏回族自治区中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f301806531c28065ac) | 待核 | [原文第 203 行](原文/宁夏回族自治区中小企业促进条例.md?plain=1#L203) · [节选 · 禁止](条文节选.lean#L33) |
| [宁夏回族自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战建设美丽新宁夏的决议](原文/宁夏回族自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战建设美丽新宁夏的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a823ec180a07) | 待核 | [原文第 35 行](原文/宁夏回族自治区人民代表大会常务委员会关于全面加强生态环境保护依法推动打好污染防治攻坚战建设美丽新宁夏的决议.md?plain=1#L35) · [节选 · 工作要求](条文节选.lean#L58) |
| [宁夏回族自治区人民代表大会常务委员会关于宁夏回族自治区耕地占用税适用税额的决定](原文/宁夏回族自治区人民代表大会常务委员会关于宁夏回族自治区耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1aa0d28c592a) | 待核 | [原文第 37 行](原文/宁夏回族自治区人民代表大会常务委员会关于宁夏回族自治区耕地占用税适用税额的决定.md?plain=1#L37) · [节选 · 原文所列起始日期](条文节选.lean#L83) |
| [宁夏回族自治区人民代表大会常务委员会关于实施《中华人民共和国行政处罚法》行政罚款限额的规定](原文/宁夏回族自治区人民代表大会常务委员会关于实施《中华人民共和国行政处罚法》行政罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53fe1da786f) | 待核 | [原文第 28 行](原文/宁夏回族自治区人民代表大会常务委员会关于实施《中华人民共和国行政处罚法》行政罚款限额的规定.md?plain=1#L28) · [节选 · 非经营活动罚款设定上限](条文节选.lean#L102) |
| [宁夏回族自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区的地方性法规规定的行政机关职责调整问题的决定](原文/宁夏回族自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区的地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679744eb0b1db8) | 待核 | [原文第 26 行](原文/宁夏回族自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区的地方性法规规定的行政机关职责调整问题的决定.md?plain=1#L26) · [节选 · 原机关继续承担职责](条文节选.lean#L121) |
| [宁夏回族自治区农村集体经济审计条例](原文/宁夏回族自治区农村集体经济审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016391134de43d25) | 待核 | [原文第 145 行](原文/宁夏回族自治区农村集体经济审计条例.md?plain=1#L145) · [节选 · 行为要求](条文节选.lean#L143) |
| [宁夏回族自治区农村集体资产管理条例](原文/宁夏回族自治区农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016391449125564d) | 待核 | [原文第 46 行](原文/宁夏回族自治区农村集体资产管理条例.md?plain=1#L46) · [节选 · 适用范围](条文节选.lean#L168) |
| [宁夏回族自治区劳动保障监察条例](原文/宁夏回族自治区劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ef770522) | 待核 | [原文第 50 行](原文/宁夏回族自治区劳动保障监察条例.md?plain=1#L50) · [节选 · 禁止](条文节选.lean#L188) |
| [宁夏回族自治区商品交易市场管理条例](原文/宁夏回族自治区商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac3571442527) | 待核 | [原文第 46 行](原文/宁夏回族自治区商品交易市场管理条例.md?plain=1#L46) · [节选 · 适用范围](条文节选.lean#L213) |
| [宁夏回族自治区实施《中华人民共和国渔业法》办法](原文/宁夏回族自治区实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ebccf7e37) | 待核 | [原文第 119 行](原文/宁夏回族自治区实施《中华人民共和国渔业法》办法.md?plain=1#L119) · [节选 · 禁止](条文节选.lean#L233) |
| [宁夏回族自治区技术市场促进条例](原文/宁夏回族自治区技术市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffb3d07e28c0) | 待核 | [原文第 43 行](原文/宁夏回族自治区技术市场促进条例.md?plain=1#L43) · [节选 · 适用范围](条文节选.lean#L258) |
| [宁夏回族自治区草原管理条例](原文/宁夏回族自治区草原管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eef24f2891182) | 待核 | [原文第 43 行](原文/宁夏回族自治区草原管理条例.md?plain=1#L43) · [节选 · 适用范围](条文节选.lean#L278) |
