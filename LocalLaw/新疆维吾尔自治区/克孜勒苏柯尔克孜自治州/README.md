# 克孜勒苏柯尔克孜自治州地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 330 / 330 个可计条号，其中 320 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [克孜勒苏柯尔克孜自治州乡村环境治理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176999c0d132cf2)

索引公布日 2020-12-18，施行日 2021-01-01。

> 第一条　为了加强乡村环境治理，有效改善和保护乡村环境，持续推进乡村生态文明建设，根据有关法律、法规，结合自治州实际，制定本条例。

[第 1 条 · 乡村环境条例制定目的 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村环境条例制定目的。改善保护乡村环境并推进乡村生态文明建设 -/
def villageEnvironmentalPurposes (environmentalGovernance improvesAndProtectsVillageEnvironment advancesEcologicalDevelopment : Bool) : Bool :=
  environmentalGovernance && improvesAndProtectsVillageEnvironment && advancesEcologicalDevelopment

theorem villageEnvironmentalPurposesBoundary :
    villageEnvironmentalPurposes true true true = true ∧ villageEnvironmentalPurposes true true false = false := by decide

example : villageEnvironmentalPurposes true true true = true := by decide
example : villageEnvironmentalPurposes true true false = false := by decide
```

</details>

> 第二条　自治州行政区域内乡村环境治理及其有关管理活动，适用本条例。
> 本条例所称乡村环境治理是指以乡村垃圾、生活污水、农业面源污染治理和提升村容乡貌为主要内容，对乡村环境进行规划、建设、管理和监督的活动。

[第 2 条 · 管理活动和地域适用 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理活动和地域适用。州域内乡村垃圾、生活污水、农业面源污染治理和村容提升相关规划建设管理监督适用 -/
def villageEnvironmentalScope (withinPrefecture ruralArea waste sewage diffusePollution villageAppearance : Bool) : Bool :=
  withinPrefecture && ruralArea && (waste || sewage || diffusePollution || villageAppearance)

theorem villageEnvironmentalScopeBoundary :
    villageEnvironmentalScope true true true true true true = true ∧ villageEnvironmentalScope true false true true true true = false := by decide

example : villageEnvironmentalScope true true true true true true = true := by decide
example : villageEnvironmentalScope true false true true true true = false := by decide
```

</details>

> 第三条　乡村环境治理坚持政府引导、村（居）民主体、因地制宜、统筹规划、示范引领、建设和管理并重的原则。

[第 3 条 · 工作原则 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。实行政府引导村居民主体、因地制宜统筹规划、示范引领并建管并重 -/
def villageEnvironmentalPrinciples (governmentGuidance villagersPrimary locallyAdapted coordinatedPlanning demonstration buildingAndManagement : Bool) : Bool :=
  governmentGuidance && villagersPrimary && locallyAdapted && coordinatedPlanning && demonstration && buildingAndManagement

theorem villageEnvironmentalPrinciplesBoundary :
    villageEnvironmentalPrinciples true true true true true true = true ∧ villageEnvironmentalPrinciples true true true true true false = false := by decide

example : villageEnvironmentalPrinciples true true true true true true = true := by decide
example : villageEnvironmentalPrinciples true true true true true false = false := by decide
```

</details>

> 第四条　县级以上人民政府组织领导本行政区域内乡村环境治理工作，建立乡村环境治理议事协调机制，及时处理有关重大事项。
> 乡（镇）人民政府负责本行政区域内乡村环境治理具体工作。
> 村（居）民委员会应当依法将乡村环境治理纳入村规民约，并组织村（居）民开展乡村环境治理活动。
> 县级以上人民政府农业农村、生态环境、自然资源、住房和城乡建设、林业和草原、发展与改革、财政、民政、公安、教育、司法、水利、文化和旅游、扶贫、卫生与健康、科学与技术、交通运输、畜牧兽医等主管部门，按照各自职责，负责乡村环境治理的相关工作。

[第 4 条 · 村居委会纳入村规民约并组织治理 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居委会纳入村规民约并组织治理。村居委会依法在村规民约纳入乡村环境治理并组织村居民开展 -/
def villageCommitteeEnvironmentalDuty (villageOrResidentCommittee includedInCommunityCovenant organizesResidents : Bool) : Bool :=
  villageOrResidentCommittee && includedInCommunityCovenant && organizesResidents

theorem villageCommitteeEnvironmentalDutyBoundary :
    villageCommitteeEnvironmentalDuty true true true = true ∧ villageCommitteeEnvironmentalDuty true true false = false := by decide

example : villageCommitteeEnvironmentalDuty true true true = true := by decide
example : villageCommitteeEnvironmentalDuty true true false = false := by decide
```

</details>

> 第五条　县级以上人民政府应当加大乡村环境治理的财政投入，建立政府积极扶持、集体经济投入、社会资金支持、受益主体付费等多元化投入机制。
> 鼓励社会力量参与乡村环境治理活动。鼓励通过捐资捐物、结对帮扶等形式支持乡村环境治理工作。

[第 5 条 · 县级以上政府多元投入机制 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府多元投入机制。政府加大财政投入并建立政府集体社会和受益主体投入机制 -/
def countyEnvironmentalFunding (atLeastCountyGovernment fiscalInvestment diversifiedFunding : Bool) : Bool :=
  atLeastCountyGovernment && fiscalInvestment && diversifiedFunding

theorem countyEnvironmentalFundingBoundary :
    countyEnvironmentalFunding true true true = true ∧ countyEnvironmentalFunding true true false = false := by decide

example : countyEnvironmentalFunding true true true = true := by decide
example : countyEnvironmentalFunding true true false = false := by decide
```

</details>

> 第六条　各级人民政府应当加强乡村环境治理宣传工作，提高社会公众参与乡村环境治理的意识，形成全社会共同爱护乡村环境的良好风尚。
> 新闻媒体应当对乡村环境治理进行公益宣传、舆论监督。

[第 6 条 · 新闻媒体公益宣传与监督 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻媒体公益宣传与监督。媒体对乡村环境治理作公益宣传和舆论监督 -/
def mediaRuralEnvironmentResponsibility (newsMedia ruralEnvironmentTopic publicServiceCommunication publicOpinionSupervision : Bool) : Bool :=
  newsMedia && ruralEnvironmentTopic && publicServiceCommunication && publicOpinionSupervision

theorem mediaRuralEnvironmentResponsibilityBoundary :
    mediaRuralEnvironmentResponsibility true true true true = true ∧ mediaRuralEnvironmentResponsibility true true true false = false := by decide

example : mediaRuralEnvironmentResponsibility true true true true = true := by decide
example : mediaRuralEnvironmentResponsibility true true true false = false := by decide
```

</details>

> 第七条　任何单位和个人都有义务维护乡村环境治理成果，有权劝阻、举报影响乡村环境治理的行为。
> 县级以上人民政府有关主管部门应当在本行政区域建立投诉举报制度，设立举报信箱，公布投诉电话和其他联系方式，及时查处影响乡村环境治理的行为。

[第 7 条 · 第二款 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。将投诉举报机制、举报信箱、联系方式公开及及时查处作为主管部门的并列义务。 -/
def complaintAdministration (system mailbox phone otherContact promptHandling : Bool) : Bool :=
  system && mailbox && phone && otherContact && promptHandling

theorem complaint_phone_required (system mailbox otherContact promptHandling : Bool) :
    complaintAdministration system mailbox false otherContact promptHandling = false := by
  simp [complaintAdministration]

example : complaintAdministration true true true true true = true := by decide
example : complaintAdministration true true true false true = false := by decide
```

</details>

> 第八条　县级以上人民政府应当建立乡村环境治理联合督查机制，定期开展联合督查活动。
> 乡（镇）人民政府应当发挥网格长、联户长的监督管理和带头示范作用，定期组织村（居）民委员会开展乡村环境治理活动。

[第 8 条 · 联合督查机制 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合督查机制。县级以上政府建立联合督查机制并定期联合督查 -/
def jointRuralSupervision (atLeastCountyGovernment jointSupervisionMechanism periodicJointVisits : Bool) : Bool :=
  atLeastCountyGovernment && jointSupervisionMechanism && periodicJointVisits

theorem jointRuralSupervisionBoundary :
    jointRuralSupervision true true true = true ∧ jointRuralSupervision true true false = false := by decide

example : jointRuralSupervision true true true = true := by decide
example : jointRuralSupervision true true false = false := by decide
```

</details>

> 第九条　县级以上人民政府应当建立科学合理的乡村环境治理工作绩效考核体系，将乡村环境治理工作纳入年度考核工作内容。

[第 9 条 · 年度考核纳入乡村治理 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度考核纳入乡村治理。县级以上政府建立乡村环境治理绩效体系并纳入年度考核 -/
def annualEnvironmentalPerformance (atLeastCountyGovernment performanceSystem assessedAnnually : Bool) : Bool :=
  atLeastCountyGovernment && performanceSystem && assessedAnnually

theorem annualEnvironmentalPerformanceBoundary :
    annualEnvironmentalPerformance true true true = true ∧ annualEnvironmentalPerformance true true false = false := by decide

example : annualEnvironmentalPerformance true true true = true := by decide
example : annualEnvironmentalPerformance true true false = false := by decide
```

</details>

> 第十条　县级以上人民政府对在乡村环境治理中成绩显著的单位和个人,给予表彰和奖励。

[第 10 条 · 突出成绩奖励 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出成绩奖励。县级以上人民政府对乡村环境治理中成绩显著主体给予表彰奖励 -/
def villageEnvironmentAward (atLeastCountyGovernment unitOrIndividual outstandingVillageEnvironmentalWork : Bool) : Bool :=
  atLeastCountyGovernment && unitOrIndividual && outstandingVillageEnvironmentalWork

theorem villageEnvironmentAwardBoundary :
    villageEnvironmentAward true true true = true ∧ villageEnvironmentAward true true false = false := by decide

example : villageEnvironmentAward true true true = true := by decide
example : villageEnvironmentAward true true false = false := by decide
```

</details>

> 第十一条　县（市）人民政府自然资源主管部门组织编制村庄规划，应当明确乡村环境治理内容，经本级人民政府批准后实施。

[第 11 条 · 村庄规划内容和批准程序 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄规划内容和批准程序。将明确乡村环境治理内容、获本级人民政府批准且批准先于实施作为两项要求。 -/
def villagePlanImplementation
    (environmentContent sameLevelApproval approvalBeforeImplementation : Bool) : Bool :=
  environmentContent && sameLevelApproval && approvalBeforeImplementation

theorem approval_must_precede_implementation (content approved : Bool) :
    villagePlanImplementation content approved false = false := by
  cases content <;> cases approved <;> decide

example : villagePlanImplementation true true true = true := by decide
example : villagePlanImplementation true false true = false := by decide
```

</details>

> 第十二条　各级人民政府应当加强下列乡村基础设施建设：
> （一）生活饮用水、燃气、供热、排水设施；
> （二）公共厕所和生活垃圾、建筑垃圾、生活污水处理设施；
> （三）道路、公园、广场、园林绿化设施；
> （四）农用薄膜、粪污、农药（兽药）包装物、屠宰废弃物处理设施；
> （五）其他乡村基础设施。

[第 12 条 · 各级政府建设范围 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L186)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级政府建设范围。加强条列供排水燃气等乡村基础设施建设 -/
def governmentRuralInfrastructureDuty (government ruralInfrastructure utilities sanitation publicSpace agriculturalWasteManagement : Bool) : Bool :=
  government && ruralInfrastructure && (utilities || sanitation || publicSpace || agriculturalWasteManagement)

theorem governmentRuralInfrastructureDutyBoundary :
    governmentRuralInfrastructureDuty true true true true true true = true ∧ governmentRuralInfrastructureDuty true false true true true true = false := by decide

example : governmentRuralInfrastructureDuty true true true true true true = true := by decide
example : governmentRuralInfrastructureDuty true false true true true true = false := by decide
```

</details>

> 第十三条　乡村基础设施建设应当依法履行有关审批手续，符合国家和自治区相关行业标准和技术规范，实行共建共享，避免重复建设，降低治理成本。

[第 13 条 · 依法审批和共建共享 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L205)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法审批和共建共享。农村基础设施建设依法办理审批并符合国家自治区标准，实行共建共享 -/
def ruralInfrastructureApproval (ruralInfrastructureConstruction lawfulApproval applicableStandards jointDevelopmentAndSharing : Bool) : Bool :=
  ruralInfrastructureConstruction && lawfulApproval && applicableStandards && jointDevelopmentAndSharing

theorem ruralInfrastructureApprovalBoundary :
    ruralInfrastructureApproval true true true true = true ∧ ruralInfrastructureApproval true true true false = false := by decide

example : ruralInfrastructureApproval true true true true = true := by decide
example : ruralInfrastructureApproval true true true false = false := by decide
```

</details>

> 第十四条　乡村基础设施的所有权人应当加强对基础设施的管理和维护，也可以依法委托其他机构和自然人管理和维护。
> 县级以上人民政府有关主管部门应当对乡村基础设施运行、管理和维护定期进行监督检查。

[第 14 条 · 所有权人及受托管理维护 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L219)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所有权人及受托管理维护。乡村基础设施所有权人管理维护或依法委托其他机构个人管理维护 -/
def infrastructureDelegation (ruralInfrastructure ownerMaintenance lawfulDelegation : Bool) : Bool :=
  ruralInfrastructure && (ownerMaintenance || lawfulDelegation)

theorem infrastructureDelegationBoundary :
    infrastructureDelegation true true true = true ∧ infrastructureDelegation false true true = false := by decide

example : infrastructureDelegation true true true = true := by decide
example : infrastructureDelegation false true true = false := by decide
```

</details>

> 第十五条　各级人民政府应当加强乡村煤改电工作,支持农村推广使用天然气、太阳能、电能等清洁能源，提高农村清洁能源普及率。

[第 15 条 · 政府乡村清洁能源推广职责 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L234)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府乡村清洁能源推广职责。推进农村煤改电并支持使用条列清洁能源 -/
def cleanEnergyPromotion (government ruralArea cleanEnergyPromotion : Bool) : Bool :=
  government && ruralArea && cleanEnergyPromotion

theorem cleanEnergyPromotionBoundary :
    cleanEnergyPromotion true true true = true ∧ cleanEnergyPromotion true true false = false := by decide

example : cleanEnergyPromotion true true true = true := by decide
example : cleanEnergyPromotion true true false = false := by decide
```

</details>

> 第十六条　县级以上人民政府住房和城乡建设主管部门应当科学确定农村垃圾分类、收集、转运、处置模式，逐步实现农村垃圾分类减量和资源化利用。

[第 16 条 · 住建部门的垃圾处理模式确定 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L248)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住建部门的垃圾处理模式确定。县级以上住建主管部门科学确定农村垃圾分类收集转运处置模式 -/
def ruralWasteManagementPlanning (atLeastCountyHousingDepartment ruralWaste modeForSortingCollectionTransferDisposal : Bool) : Bool :=
  atLeastCountyHousingDepartment && ruralWaste && modeForSortingCollectionTransferDisposal

theorem ruralWasteManagementPlanningBoundary :
    ruralWasteManagementPlanning true true true = true ∧ ruralWasteManagementPlanning true true false = false := by decide

example : ruralWasteManagementPlanning true true true = true := by decide
example : ruralWasteManagementPlanning true true false = false := by decide
```

</details>

> 第十七条　距县城垃圾无害化处理设施较近的，或者位于环境敏感区域的乡村，应当采用城乡一体化处理模式。距县城垃圾无害化处理设施较远的乡村，应当采用乡镇集中处理模式。偏远乡村应当采用自建或者与附近乡村就近就地建设垃圾处理设施的处理模式。

[第 17 条 · 城乡一体化处理适用 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L262)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡一体化处理适用。近县城垃圾处理设施或处于环境敏感区的乡村采用城乡一体化模式 -/
def integratedUrbanRuralWasteTreatment (ruralArea closeToCountyTreatmentPlant environmentallySensitiveArea : Bool) : Bool :=
  ruralArea && (closeToCountyTreatmentPlant || environmentallySensitiveArea)

theorem integratedUrbanRuralWasteTreatmentBoundary :
    integratedUrbanRuralWasteTreatment true true true = true ∧ integratedUrbanRuralWasteTreatment false true true = false := by decide

example : integratedUrbanRuralWasteTreatment true true true = true := by decide
example : integratedUrbanRuralWasteTreatment false true true = false := by decide
```

</details>

> 第十八条　建筑垃圾、医疗垃圾等应当按照国家和自治区的有关规定妥善处置，不得混入生活垃圾收集站、收集容器和垃圾处置场。

[第 18 条 · 建筑医疗垃圾禁止混入生活垃圾设施 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L276)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑医疗垃圾禁止混入生活垃圾设施。建筑医疗等垃圾依法妥善处理，禁止混入生活垃圾设施 -/
def constructionMedicalWasteMixingProhibited (constructionWaste medicalWaste otherCoveredWaste mixedIntoHouseholdWasteFacility : Bool) : Bool :=
  (constructionWaste || medicalWaste || otherCoveredWaste) && mixedIntoHouseholdWasteFacility

theorem constructionMedicalWasteMixingProhibitedBoundary :
    constructionMedicalWasteMixingProhibited true true true true = true ∧ constructionMedicalWasteMixingProhibited true true true false = false := by decide

example : constructionMedicalWasteMixingProhibited true true true true = true := by decide
example : constructionMedicalWasteMixingProhibited true true true false = false := by decide
```

</details>

> 第十九条　农村垃圾清扫、投放实行责任人制度。责任人按照下列规定确定：
> （一）村（居）民的宅基地、承包地，村（居）民为责任人；
> （二）村（社区）范围内的道路、河流、林地、湿地、水塘、沟渠等公共区域，村（居）民委员会为责任人；
> （三）集市、农贸市场，管理者为责任人；
> （四）旅游、餐饮、娱乐等经营场所，经营者为责任人；
> （五）公园、广场、公共绿地等公共场所，管理者为责任人；
> （六）机关、企事业单位、社会团体以及其他组织的办公、生产经营场所，该单位为责任人；
> （七）公路、铁路、车站，管理者为责任人；
> （八）施工现场，施工单位为责任人。
> 除前款规定外，其他区域无法确定责任人的，由所在地乡（镇）人民政府确定。

[第 19 条 · 无法确定垃圾责任人的认定 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L290)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无法确定垃圾责任人的认定。其他区域无法确定责任人的由当地乡镇政府确定 -/
def ruralWasteResidualAssignment (outsideListedCases responsibleActorUnidentifiable localTownshipGovernment : Bool) : Bool :=
  outsideListedCases && responsibleActorUnidentifiable && localTownshipGovernment

theorem ruralWasteResidualAssignmentBoundary :
    ruralWasteResidualAssignment true true true = true ∧ ruralWasteResidualAssignment true true false = false := by decide

example : ruralWasteResidualAssignment true true true = true := by decide
example : ruralWasteResidualAssignment true true false = false := by decide
```

</details>

> 第二十条　县（市）人民政府应当建设废旧物资集中回收点，按照有关规定对废旧物资进行收集、贮存、运输和处理。

[第 20 条 · 县市政府建设集中回收点 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L313)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县市政府建设集中回收点。县市政府设集中回收点并依规处理废旧物资 -/
def countyRecyclableCollectionPoints (countyCityGovernment centralizedCollectionPoint compliantWasteMaterialManagement : Bool) : Bool :=
  countyCityGovernment && centralizedCollectionPoint && compliantWasteMaterialManagement

theorem countyRecyclableCollectionPointsBoundary :
    countyRecyclableCollectionPoints true true true = true ∧ countyRecyclableCollectionPoints true true false = false := by decide

example : countyRecyclableCollectionPoints true true true = true := by decide
example : countyRecyclableCollectionPoints true true false = false := by decide
```

</details>

> 第二十一条　任何单位和个人不得实施下列行为：
> （一）随意堆放、弃置、倾倒、焚烧垃圾；
> （二）擅自将城市建筑垃圾、医疗垃圾、生活垃圾、工业废物等向农村转移、倾倒、填埋；
> （三）擅自拆除、关闭、停用农村垃圾收集、转运、处置设施、场所或者改变其用途；
> （四）法律、法规规定的其他行为。

[第 21 条 · 城市废物向农村转移处置的禁止 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L327)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市废物向农村转移处置的禁止。未经许可不得向农村转移倾倒填埋所列城市废物 -/
def unauthorizedTransferOfUrbanWaste (listedUrbanWaste towardRuralArea transferring tipping burying authorized : Bool) : Bool :=
  listedUrbanWaste && towardRuralArea && (transferring || tipping || burying) && !authorized

theorem unauthorizedTransferOfUrbanWasteBoundary :
    unauthorizedTransferOfUrbanWaste true true true true true false = true ∧ unauthorizedTransferOfUrbanWaste true true true true true true = false := by decide

example : unauthorizedTransferOfUrbanWaste true true true true true false = true := by decide
example : unauthorizedTransferOfUrbanWaste true true true true true true = false := by decide
```

</details>

> 第二十二条　县级以上人民政府生态环境主管部门应当根据农村的人口密度、自然资源和经济条件，科学确定农村生活污水处理模式。

[第 22 条 · 生态环境部门确定污水处理模式 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L345)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境部门确定污水处理模式。县级以上生态环境主管部门结合人口密度、自然资源和经济条件确定模式 -/
def ruralSewageModeDetermination (atLeastCountyEnvironmentalDepartment populationDensityConsidered resourcesConsidered economyConsidered : Bool) : Bool :=
  atLeastCountyEnvironmentalDepartment && populationDensityConsidered && resourcesConsidered && economyConsidered

theorem ruralSewageModeDeterminationBoundary :
    ruralSewageModeDetermination true true true true = true ∧ ruralSewageModeDetermination true true true false = false := by decide

example : ruralSewageModeDetermination true true true true = true := by decide
example : ruralSewageModeDetermination true true true false = false := by decide
```

</details>

> 第二十三条　与中心城区生活污水处理设施相邻的乡村，应当将生活污水纳入城镇管网集中处理；人口比较集中、经济条件较好的乡村，应当建设集中污水处理设施；居住分散、地形条件复杂、人口较少或者不具备管网建设条件的乡村，应当采用以户、联户为单位建设小型污水处理设施，或者利用就近污水处置设施进行处理。

[第 23 条 · 邻近城区设施纳入管网 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L359)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邻近城区设施纳入管网。与中心城区生活污水设施相邻的乡村将生活污水纳入城镇管网集中处置 -/
def urbanSewageNetworkConnection (ruralArea adjacentToCentralCityFacility domesticSewage connectedToTownNetwork : Bool) : Bool :=
  ruralArea && adjacentToCentralCityFacility && domesticSewage && connectedToTownNetwork

theorem urbanSewageNetworkConnectionBoundary :
    urbanSewageNetworkConnection true true true true = true ∧ urbanSewageNetworkConnection true true true false = false := by decide

example : urbanSewageNetworkConnection true true true true = true := by decide
example : urbanSewageNetworkConnection true true true false = false := by decide
```

</details>

> 第二十四条　县（市）人民政府应当按照经济适用、村（居）民接受、方便维护的要求，科学确定农村厕所建设改造标准，合理选择改造模式。
> 县级以上人民政府卫生与健康主管部门应当加强农村厕所建设改造的技术规范指导，推进卫生厕所普及。

[第 24 条 · 县市改厕标准与选择 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L373)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县市改厕标准与选择。县市政府按经济适用、村居民接受及维护便利确定建设改造标准 -/
def ruralToiletRenovationStandards (countyCityGovernment economicallySuitable acceptableToResidents easyMaintenance : Bool) : Bool :=
  countyCityGovernment && economicallySuitable && acceptableToResidents && easyMaintenance

theorem ruralToiletRenovationStandardsBoundary :
    ruralToiletRenovationStandards true true true true = true ∧ ruralToiletRenovationStandards true true true false = false := by decide

example : ruralToiletRenovationStandards true true true true = true := by decide
example : ruralToiletRenovationStandards true true true false = false := by decide
```

</details>

> 第二十五条　乡（镇）人民政府应当组织对农村河塘、沟渠定期实施清淤疏浚，采取综合措施恢复水生态，消除农村黑臭水体。

[第 25 条 · 乡镇政府水环境治理 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L388)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇政府水环境治理。乡镇政府组织定期治理农村河塘沟渠并采取措施恢复水生态 -/
def ruralWaterRestorationDuty (townshipGovernment ruralPondRiverOrChannel periodicMaintenance ecologicalRestoration : Bool) : Bool :=
  townshipGovernment && ruralPondRiverOrChannel && periodicMaintenance && ecologicalRestoration

theorem ruralWaterRestorationDutyBoundary :
    ruralWaterRestorationDuty true true true true = true ∧ ruralWaterRestorationDuty true true true false = false := by decide

example : ruralWaterRestorationDuty true true true true = true := by decide
example : ruralWaterRestorationDuty true true true false = false := by decide
```

</details>

> 第二十六条　任何单位和个人不得实施下列行为：
> （一）向河道、湖泊、湿地、水库、池塘、沟渠等倾倒垃圾和其他废弃物；
> （二）损毁污水管网、处理设施或者向其倾倒垃圾、渣土、施工泥浆等废弃物；
> （三）法律、法规规定的其他行为。

[第 26 条 · 乡村水体的禁倒废弃物义务 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L402)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村水体的禁倒废弃物义务。禁止向列举水体倾倒垃圾及其他废弃物 -/
def ruralWaterWasteDisposalBan (listedWaterBody waste dumping : Bool) : Bool :=
  listedWaterBody && waste && dumping

theorem ruralWaterWasteDisposalBanBoundary :
    ruralWaterWasteDisposalBan true true true = true ∧ ruralWaterWasteDisposalBan true true false = false := by decide

example : ruralWaterWasteDisposalBan true true true = true := by decide
example : ruralWaterWasteDisposalBan true true false = false := by decide
```

</details>

> 第二十七条　县（市）人民政府应当推广使用有机肥、生物农药和标准农用薄膜,鼓励使用生物可降解农用薄膜，实现农业绿色发展。

[第 27 条 · 县市推广绿色农用投入 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L419)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县市推广绿色农用投入。县市政府应推广条列绿色农用投入品并鼓励使用可降解农膜 -/
def greenAgriculturalInputsPromotion (countyCityGovernment organicFertilizer biologicalPesticide standardAgriculturalFilm : Bool) : Bool :=
  countyCityGovernment && (organicFertilizer || biologicalPesticide || standardAgriculturalFilm)

theorem greenAgriculturalInputsPromotionBoundary :
    greenAgriculturalInputsPromotion true true true true = true ∧ greenAgriculturalInputsPromotion false true true true = false := by decide

example : greenAgriculturalInputsPromotion true true true true = true := by decide
example : greenAgriculturalInputsPromotion false true true true = false := by decide
```

</details>

> 第二十八条　鼓励农作物秸秆有效利用，弃用秸秆应当就地粉碎还田。支持农作物秸秆综合利用企业运用市场化模式处理秸秆。鼓励秸秆打捆、青贮（黄贮）进入养殖场、养殖户。
> 鼓励集中建设堆肥场，有效利用养殖（厕所）粪污、过剩秸秆、蔬果菜叶和生活垃圾中的可堆肥物。

[第 28 条 · 秸秆有效利用及企业市场化 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L433)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 秸秆有效利用及企业市场化。鼓励有效利用农作物秸秆并支持企业市场化处理 -/
def strawUtilizationEncouraged (cropStraw effectiveUtilization commercialUtilizationEnterprise : Bool) : Bool :=
  cropStraw && (effectiveUtilization || commercialUtilizationEnterprise)

theorem strawUtilizationEncouragedBoundary :
    strawUtilizationEncouraged true true true = true ∧ strawUtilizationEncouraged false true true = false := by decide

example : strawUtilizationEncouraged true true true = true := by decide
example : strawUtilizationEncouraged false true true = false := by decide
```

</details>

> 第二十九条　县级以上人民政府应当按照统筹规划、合理布局的原则，组织建设病死动物无害化处理公共设施，按照国家、自治区有关规定进行无害化处理。

[第 29 条 · 公共设施建设主管和依据 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L448)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施建设主管和依据。县级以上政府按统筹规划合理布局建设病死动物无害化处理公共设施 -/
def animalDisposalInfrastructurePlanning (atLeastCountyGovernment publicDisposalFacility coordinatedPlan reasonableLayout : Bool) : Bool :=
  atLeastCountyGovernment && publicDisposalFacility && coordinatedPlan && reasonableLayout

theorem animalDisposalInfrastructurePlanningBoundary :
    animalDisposalInfrastructurePlanning true true true true = true ∧ animalDisposalInfrastructurePlanning true true true false = false := by decide

example : animalDisposalInfrastructurePlanning true true true true = true := by decide
example : animalDisposalInfrastructurePlanning true true true false = false := by decide
```

</details>

> 第三十条　县级以上人民政府农业农村和生态环境主管部门应当采取多种形式，开展农业投入品包装物、农用薄膜回收处理的宣传和教育，加强农村面源污染防治监督管理。
> 农业投入品生产者、销售者和使用者应当及时回收农药、化肥、兽药等农业投入品的包装废弃物和农用薄膜，并将农业投入品的包装废弃物交由专门机构或组织进行无害化处理。

[第 30 条 · 农用投入品包装废弃物和农膜回收责任 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L462)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农用投入品包装废弃物和农膜回收责任。生产销售使用者须及时回收，包装废弃物交专门机构组织处置 -/
def agriculturalWasteRecoveryResponsibility (producer seller user listedAgriculturalWaste timelyCollection packagingWaste specializedHandover : Bool) : Bool :=
  (producer || seller || user) && listedAgriculturalWaste && timelyCollection && (!packagingWaste || specializedHandover)

theorem agriculturalWasteRecoveryResponsibilityBoundary :
    agriculturalWasteRecoveryResponsibility true true true true true true true = true ∧ agriculturalWasteRecoveryResponsibility true true true true true true false = false := by decide

example : agriculturalWasteRecoveryResponsibility true true true true true true true = true := by decide
example : agriculturalWasteRecoveryResponsibility true true true true true true false = false := by decide
```

</details>

> 第三十一条　任何单位和个人不得实施下列行为：
> （一）露天焚烧秸秆、树枝、落叶和杂草；
> （二）随意丢弃、掩埋、焚烧病死畜禽；
> （三）随意丢弃农药、化肥、兽药等农业投入品的包装废弃物或者农用薄膜；
> （四）法律、法规规定的其他行为。

[第 31 条 · 列明农业废物的随意丢弃禁令 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L477)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明农业废物的随意丢弃禁令。不得随意丢弃农业投入品包装废弃物或农用薄膜 -/
def ruralAgriculturalWasteDisposalBan (arbitraryDisposal agriculturalInputPackaging agriculturalFilm : Bool) : Bool :=
  arbitraryDisposal && (agriculturalInputPackaging || agriculturalFilm)

theorem ruralAgriculturalWasteDisposalBanBoundary :
    ruralAgriculturalWasteDisposalBan true true true = true ∧ ruralAgriculturalWasteDisposalBan false true true = false := by decide

example : ruralAgriculturalWasteDisposalBan true true true = true := by decide
example : ruralAgriculturalWasteDisposalBan false true true = false := by decide
```

</details>

> 第三十二条　乡村建设应当突出乡土特色和文化民俗，保护传统村落、文化乡村和历史文物、历史建筑等。
> 乡村道路、庭院应当干净、整洁，沿街建筑物和构筑物外形应当清洁、美观。

[第 32 条 · 乡村建设的风貌保护 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L495)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村建设的风貌保护。乡村建设突出本地文化民俗并保护传统村落、历史文物建筑 -/
def villageHeritageDesignProtection (villageConstruction respectsLocalCulture protectsTraditionalOrHistoricalHeritage : Bool) : Bool :=
  villageConstruction && respectsLocalCulture && protectsTraditionalOrHistoricalHeritage

theorem villageHeritageDesignProtectionBoundary :
    villageHeritageDesignProtection true true true = true ∧ villageHeritageDesignProtection true true false = false := by decide

example : villageHeritageDesignProtection true true true = true := by decide
example : villageHeritageDesignProtection true true false = false := by decide
```

</details>

> 第三十三条　户外广告设施、招牌、标牌的设置以及语言文字的使用，应当符合有关法律、法规的规定。
> 设置广告的单位或者个人应当加强广告设施的日常维护管理和安全检查，图案、文字显示不全或者污损的，应当及时修复。

[第 33 条 · 户外广告设置者的修复责任 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L510)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告设置者的修复责任。图案文字显示不全或污损应及时修复 -/
def outdoorAdvertisementRepairDuty (advertisementInstaller incompleteDisplay dirtyOrDamaged repairedPromptly : Bool) : Bool :=
  advertisementInstaller && (incompleteDisplay || dirtyOrDamaged) && repairedPromptly

theorem outdoorAdvertisementRepairDutyBoundary :
    outdoorAdvertisementRepairDuty true true true true = true ∧ outdoorAdvertisementRepairDuty true true true false = false := by decide

example : outdoorAdvertisementRepairDuty true true true true = true := by decide
example : outdoorAdvertisementRepairDuty true true true false = false := by decide
```

</details>

> 第三十四条　家庭畜禽养殖场所建设应当科学规划，严格实行生活区、养殖区、种植区分离。畜禽养殖区应当整洁、卫生。

[第 34 条 · 家庭畜禽场所布局义务 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L525)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭畜禽场所布局义务。家庭畜禽养殖场所严格分离生活养殖种植区并保持养殖区卫生 -/
def householdLivestockZoning (householdLivestockVenue separatedLivingBreedingAndPlanting cleanBreedingZone : Bool) : Bool :=
  householdLivestockVenue && separatedLivingBreedingAndPlanting && cleanBreedingZone

theorem householdLivestockZoningBoundary :
    householdLivestockZoning true true true = true ∧ householdLivestockZoning true true false = false := by decide

example : householdLivestockZoning true true true = true := by decide
example : householdLivestockZoning true true false = false := by decide
```

</details>

> 第三十五条　县（市）、乡（镇）人民政府应当加强农村庭院和屋顶雨水、积水、积雪的科学泄流指导和宣传教育，防止造成房屋坍塌。

[第 35 条 · 庭院屋顶排水积雪的指导宣传义务 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L539)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 庭院屋顶排水积雪的指导宣传义务。县市及乡镇政府加强农村庭院屋顶管理指导和宣传教育 -/
def ruralWaterSnowDrainageEducation (countyCityOrTownshipGovernment ruralRoofOrCourtyard guidanceAndEducation : Bool) : Bool :=
  countyCityOrTownshipGovernment && ruralRoofOrCourtyard && guidanceAndEducation

theorem ruralWaterSnowDrainageEducationBoundary :
    ruralWaterSnowDrainageEducation true true true = true ∧ ruralWaterSnowDrainageEducation true true false = false := by decide

example : ruralWaterSnowDrainageEducation true true true = true := by decide
example : ruralWaterSnowDrainageEducation true true false = false := by decide
```

</details>

> 第三十六条　县（市）人民政府卫生与健康主管部门应当加强对农村病媒生物防制工作的指导监督。
> 村（居）民委员会应当定期组织灭杀老鼠、蚊子、苍蝇、蟑螂、跳蚤等活动，消灭病媒生物孳生的条件。

[第 36 条 · 主管部门指导监督职责 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L553)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门指导监督职责。县市卫健部门负责农村病媒生物防制的指导监督 -/
def ruralVectorGuidanceResponsibility (countyCityHealthAuthority ruralVectorPrevention guidanceAndOversight : Bool) : Bool :=
  countyCityHealthAuthority && ruralVectorPrevention && guidanceAndOversight

theorem ruralVectorGuidanceResponsibilityBoundary :
    ruralVectorGuidanceResponsibility true true true = true ∧ ruralVectorGuidanceResponsibility true true false = false := by decide

example : ruralVectorGuidanceResponsibility true true true = true := by decide
example : ruralVectorGuidanceResponsibility true true false = false := by decide
```

</details>

> 第三十七条　县（市）人民政府应当加强殡葬管理，革除丧葬陋习，推行绿色生态殡葬，倡导文明新风。
> 乡（镇）人民政府应当加强公墓的统一规划和集中管理。

[第 37 条 · 乡镇政府公墓管理职责 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L568)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇政府公墓管理职责。乡镇政府加强公墓统一规划及集中管理 -/
def townshipCemeteryGovernance (townshipGovernment cemetery unifiedPlanning centralizedManagement : Bool) : Bool :=
  townshipGovernment && cemetery && unifiedPlanning && centralizedManagement

theorem townshipCemeteryGovernanceBoundary :
    townshipCemeteryGovernance true true true true = true ∧ townshipCemeteryGovernance true true true false = false := by decide

example : townshipCemeteryGovernance true true true true = true := by decide
example : townshipCemeteryGovernance true true true false = false := by decide
```

</details>

> 第三十八条　任何单位和个人不得实施下列行为：
> （一）随地便溺、乱扔杂物；
> （二）在公共设施上悬挂物件，刻画、张贴和喷涂小广告；
> （三）在农村公路上打草晒粮，堆垛柴草、粪土和建筑残料等杂物，摆摊设点、设置障碍或者挖沟引水，利用边沟灌溉、排放污染物；
> （四）违规搭建生产生活用房和畜禽养殖棚圈；
> （五）侵占、损毁公共绿地、广场、道路及其配套设施；
> （六）在公共场所乱停乱放车辆、农机具；
> （七）破坏、损坏农村公路及其附属设施，或者损坏、擅自移动、涂改公路标志；
> （八）在公墓之外埋葬或者擅自建造坟墓；
> （九）法律、法规规定的其他行为。

[第 38 条 · 公共绿地广场道路侵占损毁禁令 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L583)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共绿地广场道路侵占损毁禁令。单位或个人不得侵占损毁公共绿地、广场、道路及配套设施 -/
def publicGreenSpaceDamageBan (unitOrPerson publicGreenSpace square roadwayOrAssociatedInfrastructure encroachment damage : Bool) : Bool :=
  unitOrPerson && (publicGreenSpace || square || roadwayOrAssociatedInfrastructure) && (encroachment || damage)

theorem publicGreenSpaceDamageBanBoundary :
    publicGreenSpaceDamageBan true true true true true true = true ∧ publicGreenSpaceDamageBan false true true true true true = false := by decide

example : publicGreenSpaceDamageBan true true true true true true = true := by decide
example : publicGreenSpaceDamageBan false true true true true true = false := by decide
```

</details>

> 第三十九条　违反本条例规定，有下列行为之一的，由县（市）人民政府住房和城乡建设、生态环境、卫生与健康主管部门按照各自职责责令改正，并按照下列规定予以处罚：
> （一）擅自将城市建筑垃圾、医疗垃圾、生活垃圾、工业废物等向农村转移、倾倒、填埋的，处一万元以上五万元以下罚款；
> （二）在公共设施上悬挂物件，刻画、张贴和喷涂小广告，处五十元以上二百元以下罚款；
> （三）侵占、损毁公共绿地、广场、道路及其配套设施，处二百元以上五百元以下罚款；造成损失的，依法予以赔偿。

[第 39 条 · 三类违法行为的法定罚款区间 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L606)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类违法行为的法定罚款区间。擅自向农村转移倾倒填埋条列废物罚一万至五万元，公共设施悬挂刻画张贴小广告等罚五十至二百元，侵占损毁所列公共空间及设施罚二百至五百元 -/
inductive RuralEnvironmentalOffense where
  | unauthorizedWasteTransfer | publicFacilityPosting | publicSpaceDamage

def ruralEnvironmentalFineAllowed (offense : RuralEnvironmentalOffense) (yuan : Nat) : Bool :=
  match offense with
  | .unauthorizedWasteTransfer => decide (10000 ≤ yuan ∧ yuan ≤ 50000)
  | .publicFacilityPosting => decide (50 ≤ yuan ∧ yuan ≤ 200)
  | .publicSpaceDamage => decide (200 ≤ yuan ∧ yuan ≤ 500)

theorem ruralEnvironmentalFineBounds :
    ruralEnvironmentalFineAllowed .unauthorizedWasteTransfer 10000 = true ∧
    ruralEnvironmentalFineAllowed .unauthorizedWasteTransfer 50000 = true ∧
    ruralEnvironmentalFineAllowed .publicFacilityPosting 201 = false ∧
    ruralEnvironmentalFineAllowed .publicSpaceDamage 199 = false := by decide

example : ruralEnvironmentalFineAllowed .publicFacilityPosting 50 = true := by decide
example : ruralEnvironmentalFineAllowed .publicSpaceDamage 501 = false := by decide
```

</details>

> 第四十条　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规执行。

[第 40 条 · 其他违法行为的处罚法源 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L632)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违法行为的处罚法源。违反条例应当予以处罚的其他行为，适用有关法律法规开展处罚 -/
def crossReferencedPenalty (otherRegulationViolation legallyPunishable : Bool) : Bool :=
  otherRegulationViolation && legallyPunishable

theorem crossReferencedPenaltyBoundary :
    crossReferencedPenalty true true = true ∧ crossReferencedPenalty true false = false := by decide

example : crossReferencedPenalty true true = true := by decide
example : crossReferencedPenalty true false = false := by decide
```

</details>

> 第四十一条　本条例自2021年1月1日起施行。

[第 41 条 · 何时开始施行 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L646)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自2021年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def ruralEnvironmentalRegulationEffective (date : Nat) : Bool :=
  decide (20210101 ≤ date)

theorem ruralEnvironmentalRegulationEffectiveBoundary :
    ruralEnvironmentalRegulationEffective 20210101 = true ∧ ruralEnvironmentalRegulationEffective 20201231 = false := by decide

example : ruralEnvironmentalRegulationEffective 20210101 = true := by decide
example : ruralEnvironmentalRegulationEffective 20201231 = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758)

按索引 2025-04-23 公布版本，2025-05-01 施行。

> 第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 35 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [克孜勒苏柯尔克孜自治州人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5)

索引公布日 2025-04-23，施行日 2025-05-01。

> 第三条　自治州人民代表大会议事活动坚持以人民为中心，发展全过程人民民主，实行民主集中制原则，充分发扬民主，集体行使职权。

[第 3 条 · 集体行使职权 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体行使职权。议事活动中的职权由自治州人民代表大会集体行使。 -/
def collectiveExerciseCompliant (democracyDeliberated collectiveExercise : Bool) : Bool :=
  democracyDeliberated && collectiveExercise

theorem individualExerciseFails (democracyDeliberated : Bool) :
    collectiveExerciseCompliant democracyDeliberated false = false := by
  simp [collectiveExerciseCompliant]

example : collectiveExerciseCompliant true true = true := by decide
example : collectiveExerciseCompliant true false = false := by decide
```

</details>

> 第十三条　主席团第一次会议分两个阶段举行，第一阶段会议由自治州人民代表大会常务委员会主任召集并主持，推选主席团常务主席；第二阶段会议由推选出的主席团常务主席主持。

[第 13 条 · 主席团第一次会议的阶段、召集与主持 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团第一次会议的阶段、召集与主持。第一阶段由自治州人大常委会主任召集和主持，并推选主席团常务主席。第二阶段由推选出的常务主席主持。 -/
def firstPresidiumMeetingCompliant
    (directorConvened directorChaired executiveChairsElected electedChairChaired : Bool) : Bool :=
  directorConvened && directorChaired && executiveChairsElected && electedChairChaired

theorem secondStageRequiresElectedChair (convened chaired elected : Bool) :
    firstPresidiumMeetingCompliant convened chaired elected false = false := by
  simp [firstPresidiumMeetingCompliant]

example : firstPresidiumMeetingCompliant true true true true = true := by decide
example : firstPresidiumMeetingCompliant true true true false = false := by decide
```

</details>

> 第三十五条　自治州国民经济和社会发展计划、自治州预算经自治州人民代表大会批准后，在执行过程中必须作部分调整的，自治州人民政府应当将调整方案提请自治州人民代表大会常务委员会审查和批准。

[第 35 条 · 已经批准的计划或预算在执行中必须部分调整时的提请程序 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已经批准的计划或预算在执行中必须部分调整时的提请程序。自治州人民政府应向自治州人大常委会提请审查和批准调整方案。 -/
def adjustmentFilingCompliant
    (approved implementing partialAdjustmentRequired requestedReview requestedApproval : Bool) :
    Bool :=
  !(approved && implementing && partialAdjustmentRequired) ||
    (requestedReview && requestedApproval)

theorem reviewRequestAloneInsufficient :
    adjustmentFilingCompliant true true true true false = false := by decide

example : adjustmentFilingCompliant true true true true true = true := by decide
example : adjustmentFilingCompliant true true true false true = false := by decide
```

</details>

> 第五十八条　自治州人民代表大会选举产生的自治州人民代表大会常务委员会组成人员，自治州人民政府州长、副州长，自治州监察委员会主任，自治州中级人民法院院长，自治州人民检察院检察长，自治州出席自治区人民代表大会代表，通过的自治州人民代表大会专门委员会组成人员，以自治州人民代表大会公告形式予以公布。

[第 58 条 · 所列选举和通过事项的公布形式 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列选举和通过事项的公布形式。所列选举结果及通过的专门委员会组成人员均以自治州人民代表大会公告公布。 -/
inductive PublicationMatter where
  | standingCommitteeMember | governor | deputyGovernor | supervisionCommissionDirector
  | intermediateCourtPresident | chiefProcurator | regionalCongressDelegate
  | specialCommitteeMember | other
  deriving DecidableEq

def article58PublicationRequired : PublicationMatter → Bool
  | .other => false
  | _ => true

def article58PublicationCompliant (matter : PublicationMatter)
    (publishedByCongressAnnouncement : Bool) : Bool :=
  !article58PublicationRequired matter || publishedByCongressAnnouncement

theorem governorElectionRequiresCongressAnnouncement :
    article58PublicationCompliant .governor false = false := by decide

example : article58PublicationCompliant .specialCommitteeMember true = true := by decide
example : article58PublicationCompliant .regionalCongressDelegate false = false := by decide
```

</details>

> 第六十一条　自治州人民代表大会会议使用国家通用语言文字和柯尔克孜、维吾尔语言文字。

[第 61 条 · 大会会议使用的三种语言文字 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会会议使用的三种语言文字。会议使用国家通用语言文字、柯尔克孜语言文字和维吾尔语言文字。 -/
def meetingLanguagesCompliant (nationalCommon kirgiz uyghur : Bool) : Bool :=
  nationalCommon && kirgiz && uyghur

theorem meetingUsesBothNamedMinorityLanguages (nationalCommon kirgiz uyghur : Bool)
    (compliant : meetingLanguagesCompliant nationalCommon kirgiz uyghur = true) :
    kirgiz = true ∧ uyghur = true := by
  cases nationalCommon <;> cases kirgiz <;> cases uyghur <;>
    simp_all [meetingLanguagesCompliant]

example : meetingLanguagesCompliant true true true = true := by decide
example : meetingLanguagesCompliant true false true = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州城市供热管理条例](https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da)

索引公布日 2022-08-24，施行日 2022-10-01。

> 第九条　州、县（市）人民政府住房和城乡建设主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划，组织编制本行政区域城市供热专项规划，报本级人民政府批准后组织实施。
> 经批准的城市供热专项规划，任何单位和个人不得擅自变更；确需变更的，应当依法报原批准机关批准。

[第 9 条 · 经批准的城市供热专项规划变更 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州城市供热管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准的城市供热专项规划变更。确需变更已经批准的专项规划时，应依法报原批准机关批准。 -/
def heatingPlanChange (necessary submittedLawfully originalAuthorityApproved : Bool) :
    Bool :=
  necessary && submittedLawfully && originalAuthorityApproved

theorem other_authority_cannot_approve_heating_plan_change (submittedLawfully : Bool) :
    heatingPlanChange true submittedLawfully false = false := by
  cases submittedLawfully <;> rfl

example : heatingPlanChange true true true = true := rfl
example : heatingPlanChange false true true = false := rfl
```

</details>

> 第三十二条　具备分户控制条件的热用户可以在每年9月15日前申请停热或者恢复用热。供热企业应当办理相应手续，不得设置限制条件拒绝办理停热或者恢复用热手续。
> 办理停热的热用户应当在供热期开始前向供热企业交纳供热设施运行基础费，供热设施运行基础费不得超过应交纳热费的50％。

[第 32 条 · 停热或恢复申请及停热基础费 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州城市供热管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停热或恢复申请及停热基础费。具备分户控制条件的热用户可在九月十五日前提出申请。办理停热的，基础费应在供热期开始前交纳，金额不超过应交热费的一半。 -/
def eligibleHeatingServiceApplication (individualControl : Bool) (month day : Nat) :
    Bool :=
  individualControl && (decide (month < 9) || (decide (month = 9) && decide (day < 15)))

def compliantSuspendedHeatingBaseFee (paidBeforeHeatingSeason : Bool)
    (baseFee requiredHeatingFee : Nat) : Bool :=
  paidBeforeHeatingSeason && decide (2 * baseFee ≤ requiredHeatingFee)

theorem half_heating_charge_meets_base_fee_cap (baseFee : Nat) :
    compliantSuspendedHeatingBaseFee true baseFee (2 * baseFee) = true := by
  simp [compliantSuspendedHeatingBaseFee]

example : eligibleHeatingServiceApplication true 9 14 = true := by decide
example : eligibleHeatingServiceApplication true 9 15 = false := by decide
example : compliantSuspendedHeatingBaseFee true 50 100 = true := by decide
example : compliantSuspendedHeatingBaseFee true 51 100 = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e)

索引公布日 2024-08-13，施行日 2024-08-13。

> 第十三条　社会投资建设的公共停车场、专用停车场，其所有权人可以自行经营管理，也可以委托专业停车场管理单位进行经营管理。
> 政府投资建设的公共停车场、路内停车泊位应当纳入公共资源交易目录，通过招投标等方式确定经营主体。

[第 13 条 · 政府投资停车设施的经营主体确定 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资停车设施的经营主体确定。政府投资建设的公共停车场、路内停车泊位应纳入公共资源交易目录并通过招投标等方式确定经营主体 -/
inductive ParkingKind where
  | publicLot | dedicatedLot | onStreet
  deriving DecidableEq

def publicResourceProcedureApplies (governmentFunded : Bool) (kind : ParkingKind) : Prop :=
  governmentFunded = true ∧ (kind = .publicLot ∨ kind = .onStreet)

def publicResourceProcedureMet (governmentFunded : Bool) (kind : ParkingKind)
    (listed operatorSelectedByTransaction : Bool) : Prop :=
  publicResourceProcedureApplies governmentFunded kind →
    listed = true ∧ operatorSelectedByTransaction = true

theorem publicParkingNeedsDirectory :
    ¬ publicResourceProcedureMet true .publicLot false true := by
  unfold publicResourceProcedureMet publicResourceProcedureApplies
  decide

example : publicResourceProcedureMet true .onStreet true true := by
  unfold publicResourceProcedureMet publicResourceProcedureApplies
  decide
example : ¬ publicResourceProcedureMet true .onStreet true false := by
  unfold publicResourceProcedureMet publicResourceProcedureApplies
  decide
```

</details>

> 第十四条　机动车停放服务费根据不同停车场的性质和特点，分别实行政府指导价和市场调节价。
> 实行政府指导价的，由县（市）人民政府发展和改革部门根据定价权限，会同相关部门制定差别化的停车服务收费标准，报本级人民政府批准后公布实施。
> 实行市场调节价的，由停车场经营者依照价格相关法律、法规，根据市场规律和合理盈利原则确定收费标准，并在醒目位置公示。市场监管部门应当加强监督管理。

[第 14 条 · 政府指导价的收费标准公布实施 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府指导价的收费标准公布实施。政府指导价由县（市）发展和改革部门依定价权限会同相关部门制定差别化标准，经本级政府批准后公布实施 -/
def guidedRateReady (withinAuthority jointlySetDifferentiatedRate approved : Bool) : Bool :=
  withinAuthority && jointlySetDifferentiatedRate && approved

theorem guidedRateRequiresApproval (withinAuthority jointlySetDifferentiatedRate : Bool) :
    guidedRateReady withinAuthority jointlySetDifferentiatedRate false = false := by
  cases withinAuthority <;> cases jointlySetDifferentiatedRate <;> decide

example : guidedRateReady true true true = true := by decide
example : guidedRateReady true false true = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e)

索引公布日 2025-10-27，施行日 2025-12-01。

> 第七条　自治州、县（市）人民政府住房和城乡建设主管部门应当会同相关部门，依法编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案。

[第 7 条 · 发展规划的批准、实施与备案 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展规划的批准、实施与备案。以批准与组织实施的事件先后顺序及向上一级燃气管理部门备案的状态核验规划流程。 -/
def developmentPlanProcedureMet
    (approvalStep implementationStep : Nat) (filedWithSuperiorGasDepartment : Bool) : Prop :=
  approvalStep < implementationStep ∧ filedWithSuperiorGasDepartment = true

theorem filingDoesNotCurePrematureImplementation
    (approvalStep implementationStep : Nat) (premature : implementationStep ≤ approvalStep) :
    ¬ developmentPlanProcedureMet approvalStep implementationStep true := by
  intro met
  exact (Nat.not_lt_of_ge premature) met.1

example : developmentPlanProcedureMet 1 2 true := by
  unfold developmentPlanProcedureMet
  decide
example : ¬ developmentPlanProcedureMet 1 2 false := by
  unfold developmentPlanProcedureMet
  decide
```

</details>

> 第二十条　县（市）人民政府应当建立燃气救助资金，对优抚对象、享受居民最低生活保障待遇的家庭和其他特殊困难群体，可以给予燃气费用补助，具体办法由县（市）人民政府制定。

[第 20 条 · 燃气费用补助的对象范围 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州燃气管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气费用补助的对象范围。以优抚对象、低保家庭和其他特殊困难群体三类之一判断是否属于可以给予费用补助的对象。 -/
def withinSubsidyRecipientScope
    (preferentialTreatment minimumLivingAllowance otherSpecialHardship : Bool) : Bool :=
  preferentialTreatment || minimumLivingAllowance || otherSpecialHardship

theorem otherSpecialHardshipSuffices (preferentialTreatment minimumLivingAllowance : Bool) :
    withinSubsidyRecipientScope preferentialTreatment minimumLivingAllowance true = true := by
  simp [withinSubsidyRecipientScope]

example : withinSubsidyRecipientScope false false true = true := by decide
example : withinSubsidyRecipientScope false false false = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州绿色矿山建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05)

索引公布日 2024-08-13，施行日 2024-08-13。

> 第八条　新建矿山在采矿权出让时应当将相关绿色矿山建设要求和违约责任纳入出让合同，生产矿山在办理采矿权延续、变更手续时，应当明确绿色矿山建设达标时限和要求。

[第 8 条 · 生产矿山采矿权的延续与变更 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产矿山采矿权的延续与变更。生产矿山办理采矿权延续或变更时，应明确绿色矿山建设达标时限和要求。 -/
def productionMineMustSpecifyDeadlineAndRequirements
    (producingMine renewal change : Bool) : Bool :=
  producingMine && (renewal || change)

theorem changeAloneTriggersProductionMineDuty (producingMine : Bool) :
    productionMineMustSpecifyDeadlineAndRequirements producingMine false true = producingMine := by
  cases producingMine <;> rfl

example : productionMineMustSpecifyDeadlineAndRequirements true true false = true := by decide
example : productionMineMustSpecifyDeadlineAndRequirements true false false = false := by decide
```

</details>

> 第十三条　矿山企业应当落实矿山环境生态修复及边开采、边修复等相关要求，执行矿山开发利用、生态修复、环境保护等方案，按照国家、自治区有关规定，足额计提和规范使用矿山地质环境治理恢复基金。
> 矿山企业应当定期向矿山所在地县级以上自然资源主管部门报告上一年度矿山地质环境治理恢复基金的设立、提取、使用及《矿山地质环境保护与土地复垦方案》执行等情况，并录入全国矿业权人勘查开采信息管理系统。

[第 13 条 · 上一年度情况的报告和录入 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上一年度情况的报告和录入。矿山企业应定期向矿山所在地县级以上自然资源主管部门报告上一年度基金设立、提取、使用和保护与土地复垦方案执行等情况，并录入全国矿业权人勘查开采信息管理系统。 -/
def annualReportingComplies
    (periodicReportToCompetentDepartment fundEstablishmentCovered fundWithdrawalsCovered fundUseCovered
      planImplementationCovered enteredInNationalSystem : Bool) : Bool :=
  periodicReportToCompetentDepartment && fundEstablishmentCovered && fundWithdrawalsCovered && fundUseCovered &&
    planImplementationCovered && enteredInNationalSystem

theorem missingSystemEntryFails
    (periodicReportToCompetentDepartment fundEstablishmentCovered fundWithdrawalsCovered fundUseCovered
      planImplementationCovered : Bool) :
    annualReportingComplies periodicReportToCompetentDepartment fundEstablishmentCovered fundWithdrawalsCovered
      fundUseCovered planImplementationCovered false = false := by
  simp [annualReportingComplies]

example : annualReportingComplies true true true true true true = true := by decide
example : annualReportingComplies true true false true true true = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c)

索引公布日 2026-06-10，施行日 2026-07-01。

> 第八条　用人单位应当按照国家和自治区相关法律、法规的规定以及合同约定，按时足额支付农民工工资。
> 用人单位与农民工依法解除或者终止劳动关系的，应当在解除或者终止劳动关系时一次性付清农民工工资。

[第 8 条 · 依法解除或终止农民工劳动关系时的工资结清 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法解除或终止农民工劳动关系时的工资结清。劳动关系依法解除或终止时，用人单位应当一次性付清农民工工资。 -/
inductive EmploymentEnd where
  | lawfulRescission | lawfulTermination
  | other

def finalWageRequirementMet (event : EmploymentEnd)
    (paidAtEnd paidInOnePayment paidInFull : Bool) : Bool :=
  match event with
  | .lawfulRescission | .lawfulTermination =>
    paidAtEnd && paidInOnePayment && paidInFull
  | .other => true

theorem lateSettlementFails :
    finalWageRequirementMet .lawfulTermination false true true = false := rfl

example : finalWageRequirementMet .lawfulRescission true true true = true := rfl
example : finalWageRequirementMet .lawfulRescission true false true = false := rfl
example : finalWageRequirementMet .lawfulTermination true true false = false := rfl
```

</details>

> 第十二条　自治州、县（市）人民政府应当建立健全农民工工资保障应急周转金制度。
> 用人单位一时难以支付拖欠的农民工工资或者欠薪逃匿的，自治州、县（市）人民政府及时动用应急周转金，先行垫付部分工资或者基本生活费，帮助解决被拖欠工资农民工的临时生活困难。
> 对已经垫付的应急周转金，自治州、县（市）人民政府应当依法向拖欠农民工工资的用人单位进行追偿。

[第 12 条 · 农民工欠薪应急周转金的先行垫付和追偿 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农民工欠薪应急周转金的先行垫付和追偿。欠薪暂时难以支付或欠薪逃匿时，政府及时动用周转金先行垫付部分工资或基本生活费。对已垫付的周转金依法向欠薪用人单位追偿。 -/
def wageAdvanceRequired (wagesOverdue temporarilyUnable employerAbsconded : Bool) : Bool :=
  wagesOverdue && (temporarilyUnable || employerAbsconded)

def recoveryRequired (wagesOverdue advancePaid : Bool) : Bool :=
  wagesOverdue && advancePaid

theorem abscondingTriggersAdvance (temporarilyUnable : Bool) :
    wageAdvanceRequired true temporarilyUnable true = true := by
  cases temporarilyUnable <;> rfl

example : wageAdvanceRequired true true false = true := rfl
example : wageAdvanceRequired true false false = false := rfl
example : recoveryRequired true true = true := rfl
example : recoveryRequired true false = false := rfl
```

</details>

> 第十七条　本条例自2026年7月1日起施行。

[第 17 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904)

索引公布日 2023-12-26，施行日 2023-12-26。

> 第十二条　自治州和有关县（市）人民政府及其有关部门应当建立阿图什无花果品牌运营管理制度，完善品牌培育、推介、保护机制，依法保护阿图什无花果地理标志保护产品，加强阿图什无花果区域公用品牌建设，引导和扶持生产经营主体培育企业品牌和产品品牌，对获得国内外有机标准、全球良好农业规范GAP标准、区域公用品牌等认证的阿图什无花果生产经营主体，给予补助或者奖励。

[第 12 条 · 认证补助或奖励 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认证补助或奖励。相关人民政府及其部门对获列明认证的阿图什无花果生产经营主体给予补助或奖励 -/
def owesCertifiedProducerSupport
    (figOperator organic gap regionalBrand otherRecognized : Bool) : Bool :=
  figOperator && (organic || gap || regionalBrand || otherRecognized)

theorem gapCertificationTriggersSupport (organic regionalBrand otherRecognized : Bool) :
    owesCertifiedProducerSupport true organic true regionalBrand otherRecognized = true := by
  cases organic <;> rfl

example : owesCertifiedProducerSupport true false false true false = true := by decide
example : owesCertifiedProducerSupport true false false false false = false := by decide
```

</details>

> 第十八条　自治州和有关县（市）人民政府应当将促进阿图什无花果产业发展经费列入财政预算，加大资本引入，统筹利用相关资金，支持无花果产业发展。
> 鼓励金融机构在信贷、投资等方面对无花果生产经营主体给予支持，鼓励保险机构根据无花果产业发展需要开发保险品种，扩大无花果产业保险覆盖面。

[第 18 条 · 第一款政府财政安排 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政府财政安排。自治州和有关县（市）人民政府须将产业发展经费列入财政预算，加大资本引入并统筹利用相关资金 -/
def satisfiesFigFundingDuties
    (autonomousPrefecture relevantCountyOrCity budgeted capitalIncreased fundsCoordinated : Bool) : Bool :=
  !(autonomousPrefecture || relevantCountyOrCity) ||
    (budgeted && capitalIncreased && fundsCoordinated)

theorem coveredBudgetRequiresAppropriation (capitalIncreased fundsCoordinated : Bool) :
    satisfiesFigFundingDuties true false false capitalIncreased fundsCoordinated = false := by
  rfl

example : satisfiesFigFundingDuties false true true true true = true := by decide
example : satisfiesFigFundingDuties false true false true true = false := by decide
```

</details>

### [克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定](https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069)

索引公布日 2024-12-18，施行日 2025-01-01。

> 第三条　任何单位和个人有权对违反餐饮服务业环境污染防治的行为进行投诉和举报。接到投诉或者举报的部门，应当按照管理权限及时进行查处，并将处理结果告知投诉人或者举报人。

[第 3 条 · 投诉或举报的部门处理与反馈 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉或举报的部门处理与反馈。接到投诉或举报的部门，应按照管理权限及时查处，并将处理结果告知投诉人或者举报人。 -/
def complaintHandlingCompliant (complaintReceived reportReceived withinAuthority
    timely notified : Bool) : Prop :=
  (complaintReceived = true ∨ reportReceived = true) →
    withinAuthority = true ∧ timely = true ∧ notified = true

theorem unnotifiedReportFailsHandling {complaintReceived withinAuthority timely : Bool} :
    ¬ complaintHandlingCompliant complaintReceived true withinAuthority timely false := by
  intro compliant
  exact Bool.noConfusion (compliant (Or.inr rfl)).2.2

example : complaintHandlingCompliant true false true true true := by
  unfold complaintHandlingCompliant
  decide

example : ¬ complaintHandlingCompliant true false true false true := by
  unfold complaintHandlingCompliant
  decide
```

</details>

> 第四条　餐饮服务业发展规划，应当符合环境功能区和污染防治要求，推进餐饮服务场所与居民住宅楼分离，建设相对独立的餐饮服务场所集聚经营区。
> 具备条件的餐饮服务场所集聚经营区，应当建设专门的油烟集中处理设施。

[第 4 条 · 餐饮服务业发展规划的要求 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐饮服务业发展规划的要求。餐饮服务业发展规划应当符合环境功能区和污染防治要求，推进餐饮服务场所与居民住宅楼分离，并建设相对独立的集聚经营区。 -/
def cateringPlanCompliant (zoning pollutionPrevention promotesSeparation
    buildsIndependentCluster : Bool) : Prop :=
  zoning = true ∧ pollutionPrevention = true ∧ promotesSeparation = true ∧
    buildsIndependentCluster = true

theorem planMeetsBothEnvironmentalRequirements
    {zoning pollutionPrevention promotesSeparation buildsIndependentCluster : Bool}
    (plan : cateringPlanCompliant zoning pollutionPrevention promotesSeparation
      buildsIndependentCluster) : zoning = true ∧ pollutionPrevention = true :=
  ⟨plan.1, plan.2.1⟩

example : cateringPlanCompliant true true true true := by
  unfold cateringPlanCompliant
  decide

example : ¬ cateringPlanCompliant true true false true := by
  unfold cateringPlanCompliant
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [克孜勒苏柯尔克孜自治州乡村环境治理条例](原文/克孜勒苏柯尔克孜自治州乡村环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176999c0d132cf2) | 41 | [1](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L53) · [2](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L67) · [3](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L82) · [4](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L96) · [5](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L113) · [6](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L128) · [7](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L11) · [8](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L143) · [9](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L158) · [10](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L172) · [11](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L27) · [12](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L186) · [13](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L205) · [14](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L219) · [15](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L234) · [16](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L248) · [17](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L262) · [18](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L276) · [19](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L290) · [20](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L313) · [21](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L327) · [22](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L345) · [23](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L359) · [24](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L373) · [25](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L388) · [26](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L402) · [27](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L419) · [28](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L433) · [29](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L448) · [30](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L462) · [31](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L477) · [32](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L495) · [33](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L510) · [34](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L525) · [35](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L539) · [36](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L553) · [37](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L568) · [38](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L583) · [39](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L606) · [40](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L632) · [41](克孜勒苏柯尔克孜自治州乡村环境治理条例.lean#L646) |
| [克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例](原文/克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 12 条 · 任一情形](条文补录001.lean#L14) · [第 13 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L13) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 21 条 · 报告报送要求](条文补录2401.lean#L11) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 23 条 · 交付表决与表决记录](条文补录11601.lean#L13) · [第 24 条 · 日数余量](条文补录001.lean#L29) · [第 25 条 · 分句条件义务](条文补录601.lean#L14) · [第 26 条 · 听取职责核对](条文补录2801.lean#L26) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 29 条 · 决定审批主体](条文补录2201.lean#L12) · [第 30 条 · 决定审批主体](条文补录2201.lean#L25) · [第 31 条 · 决定审批主体](条文补录2201.lean#L38) · [第 32 条 · 条件许可行为](条文补录901.lean#L25) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 34 条 · 报告报送要求](条文补录2401.lean#L24) · [35](克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 36 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 38 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 39 条 · 可选决策程序](条文补录3101.lean#L40) · [第 40 条 · 可选决策程序](条文补录3101.lean#L54) · [第 41 条 · 可选办理方式](条文补录3101.lean#L68) · [第 42 条 · 日数余量](条文补录001.lean#L42) · [第 43 条 · 条件义务](条文补录401.lean#L15) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 45 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 48 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 49 条 · 日数余量](条文补录001.lean#L55) · [第 50 条 · 办理程度核对](条文补录2501.lean#L13) · [第 51 条 · 阶段义务](条文补录501.lean#L15) · [第 52 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 53 条 · 报告报送要求](条文补录2401.lean#L37) · [第 54 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 55 条 · 公示公开要求](条文补录2401.lean#L50) · [第 56 条 · 过半数](条文补录101.lean#L13) · [第 57 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 58 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 59 条 · 及时办理](条文补录1201.lean#L13) · [第 60 条 · 日数余量](条文补录001.lean#L69) · [第 61 条 · 义务](行为规范001.lean#L12) · [第 62 条 · 条件义务](条文补录401.lean#L28) · [第 63 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 64 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 65 条 · 会同办理许可核对](条文补录4401.lean#L12) · [第 66 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 67 条 · 何时开始施行](条文补录14201.lean#L14) |
| [克孜勒苏柯尔克孜自治州人民代表大会议事规则](原文/克孜勒苏柯尔克孜自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [3](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L11) · [第 4 条 · 决定审批主体](条文补录2201.lean#L51) · [第 5 条 · 比例下限](条文补录101.lean#L26) · [第 6 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 7 条 · 可选行为记录](条文补录9901.lean#L12) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 过半数](条文补录101.lean#L40) · [第 11 条 · 组织职责核对](条文补录2801.lean#L39) · [第 12 条 · 过半数](条文补录101.lean#L54) · [13](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L26) · [第 14 条 · 过半数](条文补录101.lean#L82) · [第 15 条 · 报告报送要求](条文补录2401.lean#L63) · [第 16 条 · 决定审批主体](条文补录2201.lean#L64) · [第 17 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 分句条件义务](条文补录601.lean#L27) · [第 20 条 · 条件许可行为](条文补录901.lean#L38) · [第 21 条 · 决定审批主体](条文补录2201.lean#L77) · [第 22 条 · 办理程度核对](条文补录2501.lean#L39) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 30 条 · 并列行为核对](条文补录2301.lean#L12) · [第 31 条 · 数量上限](条文补录101.lean#L101) · [第 32 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 34 条 · 义务接收对象核对](条文补录2901.lean#L12) · [35](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L42) · [第 36 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 38 条 · 主体许可行为](条文补录901.lean#L51) · [第 39 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 40 条 · 阶段义务](条文补录501.lean#L41) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 42 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 43 条 · 登记备案要求](条文补录2401.lean#L76) · [第 44 条 · 条件义务](条文补录401.lean#L54) · [第 45 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 48 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 49 条 · 条件义务](条文补录401.lean#L67) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 51 条 · 主体许可行为](条文补录901.lean#L64) · [第 52 条 · 条件义务](条文补录401.lean#L80) · [第 53 条 · 义务](行为规范001.lean#L19) · [第 54 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 55 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 56 条 · 可选行为记录](条文补录9901.lean#L31) · [第 57 条 · 过半数](条文补录101.lean#L114) · [58](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L59) · [第 59 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 60 条 · 及时办理](条文补录1201.lean#L26) · [61](克孜勒苏柯尔克孜自治州人民代表大会议事规则.lean#L84) · [第 62 条 · 行使条件与完整事项](条文补录2101.lean#L77) · [第 63 条 · 何时开始施行](条文补录001.lean#L82) |
| [克孜勒苏柯尔克孜自治州城市供热管理条例](原文/克孜勒苏柯尔克孜自治州城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14024.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14025.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14019.lean#L10) · [第 5 条 · 机构身份与职责记录](条文补录14019.lean#L28) · [第 6 条 · 机构身份与应办事项记录](条文补录14019.lean#L46) · [第 7 条 · 机构身份与应办事项记录](条文补录14019.lean#L64) · [第 8 条 · 机构身份与应办事项记录](条文补录14019.lean#L82) · [9](克孜勒苏柯尔克孜自治州城市供热管理条例.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14019.lean#L100) · [第 11 条 · 适用语境与履行义务](条文补录14025.lean#L28) · [第 12 条 · 适用语境与履行义务](条文补录14025.lean#L45) · [第 13 条 · 主语或事项与履行记录](条文补录14010.lean#L12) · [第 14 条 · 机构身份与应办事项记录](条文补录14019.lean#L118) · [第 15 条 · 转引依据与办理记录](条文补录14016.lean#L10) · [第 16 条 · 按项核对办理规定](条文补录14012.lean#L12) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 20 条 · 限定方式与履行义务](条文补录14025.lean#L62) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 22 条 · 指定主体共同办理的核对](条文补录14017.lean#L10) · [第 23 条 · 指定主体实际经办的核对](条文补录14017.lean#L27) · [第 24 条 · 适用语境与履行义务](条文补录14025.lean#L79) · [第 25 条 · 赔偿和致损归属核对](条文补录14008.lean#L11) · [第 26 条 · 履行时间限定核对](条文补录14003.lean#L10) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 29 条 · 机构身份与应办事项记录](条文补录14019.lean#L136) · [第 30 条 · 同句分段核对义务与义务](条文补录14020.lean#L12) · [第 31 条 · 转引依据与办理记录](条文补录14016.lean#L26) · [32](克孜勒苏柯尔克孜自治州城市供热管理条例.lean#L28) · [第 33 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 34 条 · 逐项禁止与行为发生核对](条文补录14018.lean#L12) · [第 35 条 · 责令限期改正事项核对](条文补录14009.lean#L11) · [第 36 条 · 责令事项及前提核对](条文补录14008.lean#L29) · [第 37 条 · 处分对象及认定核对](条文补录14008.lean#L47) · [第 38 条 · 转引依据与办理记录](条文补录14016.lean#L42) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 40 条 · 何时开始施行](条文补录14201.lean#L28) |
| [克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例](原文/克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L29) · [第 2 条 · 排除适用与事项核对](条文补录14005.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录14010.lean#L30) · [第 4 条 · 机构身份与应办事项记录](条文补录14019.lean#L154) · [第 5 条 · 指定主体实际经办的核对](条文补录14017.lean#L44) · [第 6 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录14025.lean#L96) · [第 8 条 · 并列工作原则逐项记录](条文补录14022.lean#L12) · [第 9 条 · 工作措施与目标分列核对](条文补录14021.lean#L12) · [第 10 条 · 适用语境与履行义务](条文补录14025.lean#L113) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L172) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [13](克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.lean#L11) · [14](克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.lean#L41) · [第 15 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 16 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 18 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 19 条 · 处分对象及认定核对](条文补录14008.lean#L65) · [第 20 条 · 转引依据与办理记录](条文补录14016.lean#L58) · [第 21 条 · 何时开始施行](条文补录14201.lean#L42) |
| [克孜勒苏柯尔克孜自治州燃气管理条例](原文/克孜勒苏柯尔克孜自治州燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e) | 23 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 机构身份与应办事项记录](条文补录14019.lean#L190) · [第 4 条 · 指定主体实际经办的核对](条文补录14017.lean#L61) · [第 5 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 6 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [7](克孜勒苏柯尔克孜自治州燃气管理条例.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L208) · [第 10 条 · 正向行为及其限定核对](条文补录14023.lean#L12) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 13 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 15 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 16 条 · 适用语境与禁止行为](条文补录14025.lean#L130) · [第 17 条 · 指定主体实际经办的核对](条文补录14017.lean#L78) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 19 条 · 分句条件义务](条文补录14006.lean#L14) · [20](克孜勒苏柯尔克孜自治州燃气管理条例.lean#L33) · [第 21 条 · 处分对象及认定核对](条文补录14008.lean#L83) · [第 22 条 · 转引依据与办理记录](条文补录14016.lean#L74) · [第 23 条 · 何时开始施行](条文补录14201.lean#L59) |
| [克孜勒苏柯尔克孜自治州绿色矿山建设促进条例](原文/克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14024.lean#L26) · [第 3 条 · 并列工作原则逐项记录](条文补录14022.lean#L29) · [第 4 条 · 适用语境与履行义务](条文补录14025.lean#L147) · [第 5 条 · 机构身份与应办事项记录](条文补录14019.lean#L226) · [第 6 条 · 机构身份与职责记录](条文补录14019.lean#L244) · [第 7 条 · 机构身份与应办事项记录](条文补录14019.lean#L262) · [8](克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L280) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L298) · [第 12 条 · 机构身份与应办事项记录](条文补录14019.lean#L316) · [13](克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.lean#L27) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 15 条 · 机构身份与应办事项记录](条文补录14019.lean#L334) · [第 16 条 · 指定主体实际经办的核对](条文补录14017.lean#L95) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 18 条 · 适用语境与履行义务](条文补录14025.lean#L164) · [第 19 条 · 适用语境与履行义务](条文补录14025.lean#L181) · [第 20 条 · 机构身份与应办事项记录](条文补录14019.lean#L352) · [第 21 条 · 工作措施与目标分列核对](条文补录14021.lean#L31) · [第 22 条 · 完整前件与适用依据分支](条文补录14007.lean#L11) · [第 23 条 · 同句分段核对权利与义务](条文补录14020.lean#L30) · [第 24 条 · 处分对象及认定核对](条文补录14008.lean#L101) · [第 25 条 · 转引依据与办理记录](条文补录14016.lean#L90) · [第 26 条 · 何时开始施行](条文补录14201.lean#L73) |
| [克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例](原文/克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14024.lean#L41) · [第 3 条 · 主语或事项与履行记录](条文补录14010.lean#L48) · [第 4 条 · 机构身份与应办事项记录](条文补录14019.lean#L370) · [第 5 条 · 可选行为及其限定核对](条文补录14023.lean#L28) · [第 6 条 · 指定主体实际经办的核对](条文补录14017.lean#L112) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [8](克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L388) · [第 10 条 · 完整前件与指定办理分支](条文补录14007.lean#L28) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L406) · [12](克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.lean#L35) · [第 13 条 · 义务中的两项关联记录](条文补录14013.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录14025.lean#L198) · [第 15 条 · 列明手段与对应事项核对](条文补录14014.lean#L11) · [第 16 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [17](施行日期.lean#L1) |
| [克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例](原文/克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14024.lean#L56) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14015.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14025.lean#L215) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 6 条 · 适用语境与履行义务](条文补录14025.lean#L232) · [第 7 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录14002.lean#L113) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L424) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 11 条 · 主语或事项与履行记录](条文补录14010.lean#L66) · [12](克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14019.lean#L442) · [第 14 条 · 适用语境与履行义务](条文补录14025.lean#L249) · [第 15 条 · 适用语境与履行义务](条文补录14025.lean#L266) · [第 16 条 · 适用语境与履行义务](条文补录14025.lean#L283) · [第 17 条 · 同一义务下的连续要求记录](条文补录14002.lean#L130) · [18](克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.lean#L27) · [第 19 条 · 处分对象及认定核对](条文补录14008.lean#L119) · [第 20 条 · 处罚条件及认定核对](条文补录14008.lean#L137) · [第 21 条 · 何时开始施行](条文补录14201.lean#L90) |
| [克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定](原文/克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069) | 11 | [第 1 条 · 地域边界与适用事项比对](条文补录14024.lean#L71) · [第 2 条 · 指定主体实际经办的核对](条文补录14017.lean#L129) · [3](克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.lean#L11) · [4](克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.lean#L34) · [第 5 条 · 完整前件与应办分支](条文补录14007.lean#L45) · [第 6 条 · 同句分段核对义务与禁止](条文补录14020.lean#L48) · [第 7 条 · 同一记录可选事项核对](条文补录14004.lean#L11) · [第 8 条 · 机构身份与应办事项记录](条文补录14019.lean#L460) · [第 9 条 · 机构身份与禁止事项记录](条文补录14019.lean#L478) · [第 10 条 · 转引依据与办理记录](条文补录14016.lean#L106) · [第 11 条 · 何时开始施行](条文补录14201.lean#L107) |
