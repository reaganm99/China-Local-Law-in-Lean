# 昆明市地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 74 件**　共归档 74 件，其中 3 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,827 / 2,827 个可计条号，其中 2,757 条涉及具体规则，另有 70 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [昆明市中小学幼儿园场地校舍建设保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219)

国家库快照版本 4028abcc61277793016127d2de191219。

> 第二条　本条例所称中小学、幼儿园，包括国家、企业事业单位、社会团体、其他社会组织、公民个人以及中外合作依法举办的全日制普通中学、小学、幼儿园、中等职业学校和特殊教育学校。

[第 2 条 · 学校与幼儿园定义 · 查看 Lean 形式化](昆明市中小学幼儿园场地校舍建设保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校与幼儿园定义。法定类别的全日制学校或幼儿园须依法举办 -/
def coveredSchoolDefinition (fullTimeListedType lawfullyEstablished : Bool) : Bool :=
  fullTimeListedType && lawfullyEstablished

theorem coveredSchoolDefinitionRequiresFulltimelistedtype (fullTimeListedType lawfullyEstablished : Bool)
    (h : coveredSchoolDefinition fullTimeListedType lawfullyEstablished = true) : fullTimeListedType = true := by
  simp [coveredSchoolDefinition, Bool.and_eq_true] at h
  exact h.1

example : coveredSchoolDefinition true true = true := by decide
example : coveredSchoolDefinition true false = false := by decide
```

</details>

### [昆明市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c)

索引公布日 2023-06-15，施行日 2023-06-15。

> 第四十二条　列入大会议程的地方性法规案、议案，不列入大会议程的议案的审议和程序，代表提出的建议、批评和意见的处理办法，另行规定，并依照执行。

[第 42 条 · 全文 · 查看 Lean 形式化](昆明市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列入或未列入议程议案与代表建议等依另行规定程序执行。 -/
def congressSeparateRules42 (agendaLocalRegulation agendaMotion nonAgendaMotion deputyProposal appliesSeparatelyPrescribedProcedure : Bool) : Bool := (agendaLocalRegulation || agendaMotion || nonAgendaMotion || deputyProposal) && appliesSeparatelyPrescribedProcedure
theorem congressSeparateRules42Positive : congressSeparateRules42 false false false true true = true := rfl
example : congressSeparateRules42 false false false true true = true := rfl
example : congressSeparateRules42 false false false true false = false := rfl
```

</details>

### [昆明市人民防空工程管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf)

索引公布日 2023-12-14，施行日 2024-01-01。

> 第一条　为了加强人民防空工程管理，提高人民防空工程的战备效益、社会效益和经济效益，保护人民生命和财产安全，根据《中华人民共和国人民防空法》《云南省实施〈中华人民共和国人民防空法〉办法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将加强工程管理与保护人民生命财产安全列为目的 -/
def civilDefensePurpose (strengthenManagement protectLifeAndProperty : Bool) : Bool :=
  strengthenManagement && protectLifeAndProperty

theorem civilDefensePurposeRequiresStrengthenmanagement (strengthenManagement protectLifeAndProperty : Bool)
    (h : civilDefensePurpose strengthenManagement protectLifeAndProperty = true) : strengthenManagement = true := by
  simp [civilDefensePurpose, Bool.and_eq_true] at h
  exact h.1

example : civilDefensePurpose true true = true := by decide
example : civilDefensePurpose true false = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府应当组织人民防空主管部门会同自然资源规划部门共同编制人民防空工程建设专项规划，并将其纳入国土空间规划，同时在国土空间详细规划中明确人民防空工程主要建设指标。

[第 4 条 · 规划编制程序 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划编制程序。主管部门与自然资源规划部门共同编制并纳入国土空间规划 -/
def planningProcedure (jointlyPrepared includedInSpatialPlan : Bool) : Bool :=
  jointlyPrepared && includedInSpatialPlan

theorem planningProcedureRequiresJointlyprepared (jointlyPrepared includedInSpatialPlan : Bool)
    (h : planningProcedure jointlyPrepared includedInSpatialPlan = true) : jointlyPrepared = true := by
  simp [planningProcedure, Bool.and_eq_true] at h
  exact h.1

example : planningProcedure true true = true := by decide
example : planningProcedure true false = false := by decide
```

</details>

> 第五条　重要经济目标建设应当落实人民防空需要，其规划设计应当征求市、县（市、区）人民防空主管部门的意见。
> 本条例所称重要经济目标，包括重要的工矿企业、科研基地、交通枢纽、通信枢纽、桥梁、水库、仓库、电站等。

[第 5 条 · 规划设计征求意见 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划设计征求意见。重要经济目标的规划设计应征求人民防空主管部门意见 -/
def consultationCompliance (importantEconomicTarget authorityConsulted : Bool) : Bool :=
  !importantEconomicTarget || authorityConsulted

theorem consultationComplianceWhenTriggered (authorityConsulted : Bool)
    (h : consultationCompliance true authorityConsulted = true) : authorityConsulted = true := by
  simpa [consultationCompliance] using h

example : consultationCompliance true true = true := by decide
example : consultationCompliance true false = false := by decide
example : consultationCompliance false false = true := by decide
```

</details>

> 第六条　城市公共绿地、广场、操场和市政道路开发利用地下空间的，应当充分考虑人民防空需要，兼顾人民防空功能，修建人民防空工程的面积不得低于地下总建筑面积的百分之五十。

[第 6 条 · 行政面积门槛 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L212)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政面积门槛。列举公共场地地下开发，防空工程面积至少占地下总建筑面积50%。 -/
def coveredCivilDefenseArea6 (coveredPublicSite : Bool) (defenseArea totalUndergroundArea : Nat) : Bool :=
  coveredPublicSite && decide (totalUndergroundArea ≤ 2 * defenseArea)
theorem undergroundAreaThreshold6 : coveredCivilDefenseArea6 true 100 200 = true := by decide
example : coveredCivilDefenseArea6 true 101 200 = true := by decide
example : coveredCivilDefenseArea6 true 99 200 = false := by decide
```

</details>

> 第八条　人民防空工程建设主体和所需经费来源按照下列规定确定：
> （一）市、县（市、区）人民政府人民防空指挥工程、公用的人员掩蔽工程和疏散干道工程，由市、县（市、区）人民防空主管部门负责组织修建，所需经费由同级人民政府统筹安排；
> （二）防空专业队、医疗救护、物资储备等专用工程，由有关部门分别负责组织修建，所需经费由有关部门自筹或者财政安排；
> （三）有关单位负责修建本单位的人员与物资掩蔽工程，所需经费由有关单位承担；
> （四）城镇开发边界范围内新建民用建筑应当依法修建防空地下室，由建设单位负责组织修建，所需经费由建设单位承担。

[第 8 条 · 第四项建设责任和费用 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项建设责任和费用。依法负有修建义务的建设单位负责组织修建并承担经费 -/
def developerResponsibility (organizesConstruction fundsConstruction : Bool) : Bool :=
  organizesConstruction && fundsConstruction

theorem developerResponsibilityRequiresOrganizesconstruction (organizesConstruction fundsConstruction : Bool)
    (h : developerResponsibility organizesConstruction fundsConstruction = true) : organizesConstruction = true := by
  simp [developerResponsibility, Bool.and_eq_true] at h
  exact h.1

example : developerResponsibility true true = true := by decide
example : developerResponsibility true false = false := by decide
```

</details>

> 第九条　建设人民防空工程应当依法取得建设用地使用权。
> 结合地面民用建筑修建的防空地下室一般应当与地面建筑同步规划、设计、施工、验收，防空地下室可以按照国家标准在项目用地范围内统筹修建。
> 防空地下室的抗力等级和战时用途，由市、县（市、区）人民防空主管部门按照人民防空工程建设专项规划和工作需要确定，应当修建的防空地下室面积按照有关规定执行。

[第 9 条 · 建设用地使用权 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地使用权。建设人民防空工程应依法取得建设用地使用权 -/
def landUseCompliance (buildsCivilDefenseProject holdsLawfulLandUseRight : Bool) : Bool :=
  !buildsCivilDefenseProject || holdsLawfulLandUseRight

theorem landUseComplianceWhenTriggered (holdsLawfulLandUseRight : Bool)
    (h : landUseCompliance true holdsLawfulLandUseRight = true) : holdsLawfulLandUseRight = true := by
  simpa [landUseCompliance] using h

example : landUseCompliance true true = true := by decide
example : landUseCompliance true false = false := by decide
example : landUseCompliance false false = true := by decide
```

</details>

> 第十一条　人民防空工程易地建设费纳入预算管理，统筹安排并专项用于防空地下室易地建设或者公共人民防空工程等人民防空建设，任何单位和个人不得侵占、挪用或者截留。

[第 11 条 · 易地建设费预算管理 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地建设费预算管理。费用纳入预算管理并专项用于规定用途 -/
def relocationFeeManagement (budgeted usedForDesignatedPurpose : Bool) : Bool :=
  budgeted && usedForDesignatedPurpose

theorem relocationFeeManagementRequiresBudgeted (budgeted usedForDesignatedPurpose : Bool)
    (h : relocationFeeManagement budgeted usedForDesignatedPurpose = true) : budgeted = true := by
  simp [relocationFeeManagement, Bool.and_eq_true] at h
  exact h.1

example : relocationFeeManagement true true = true := by decide
example : relocationFeeManagement true false = false := by decide
```

</details>

> 第十二条　按照人民防空工程建设专项规划要求，新建人民防空工程应当与相邻地下工程连通的，由建设单位负责修建，所需经费纳入项目预算。

[第 12 条 · 项目预算 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目预算。规划要求连通时所需经费纳入项目预算 -/
def projectBudgetCompliance (planRequiresConnection costsInProjectBudget : Bool) : Bool :=
  !planRequiresConnection || costsInProjectBudget

theorem projectBudgetComplianceWhenTriggered (costsInProjectBudget : Bool)
    (h : projectBudgetCompliance true costsInProjectBudget = true) : costsInProjectBudget = true := by
  simpa [projectBudgetCompliance] using h

example : projectBudgetCompliance true true = true := by decide
example : projectBudgetCompliance true false = false := by decide
example : projectBudgetCompliance false false = true := by decide
```

</details>

> 第十八条　人民防空工程的平时使用不得减损防护效能，不得增加平战转换成本。

[第 18 条 · 管理约束 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L223)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理约束。人民防空工程平时使用不得降低防护效能或增加转换成本。 -/
def civilDefensePeacetimeConstraint18 (peacetimeUse reducedProtectiveEffectiveness higherConversionCost : Bool) : Bool := peacetimeUse && !reducedProtectiveEffectiveness && !higherConversionCost
theorem civilDefensePeacetimeConstraint18Positive : civilDefensePeacetimeConstraint18 true false false = true := rfl
example : civilDefensePeacetimeConstraint18 true false false = true := rfl
example : civilDefensePeacetimeConstraint18 true false true = false := rfl
```

</details>

> 第二十条　租赁使用人民防空工程的，出租人应当明确告知承租人该租赁物属于人民防空工程，以及应当承担的人民防空相关义务。

[第 20 条 · 租赁告知 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 租赁告知。出租人须告知租赁物性质及承租人应承担的相关义务 -/
def leaseDisclosure (natureDisclosed obligationsDisclosed : Bool) : Bool :=
  natureDisclosed && obligationsDisclosed

theorem leaseDisclosureRequiresNaturedisclosed (natureDisclosed obligationsDisclosed : Bool)
    (h : leaseDisclosure natureDisclosed obligationsDisclosed = true) : natureDisclosed = true := by
  simp [leaseDisclosure, Bool.and_eq_true] at h
  exact h.1

example : leaseDisclosure true true = true := by decide
example : leaseDisclosure true false = false := by decide
```

</details>

> 第二十一条　除法律、法规另有规定外，人民防空工程维护管理责任人以及维护管理费用按照下列规定确定：
> （一）市、县（市、区）人民政府人民防空指挥工程、公用的人员掩蔽工程和疏散干道工程，由市、县（市、区）人民防空主管部门负责维护和管理，所需费用列入同级财政预算；
> （二）防空专业队、医疗救护、物资储备等专用工程以及本单位人员、物资掩蔽工程，由有关部门、单位负责维护管理并承担有关费用；
> （三）防空地下室、社会投资建设的人民防空工程由投资人或者使用人按照有关规定负责维护管理并承担有关费用。

[第 21 条 · 第三项维护责任与经费 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项维护责任与经费。投资人或使用人依法负责维护管理并承担相关费用 -/
def investorOrUserDuties (maintainsProject coversMaintenanceCosts : Bool) : Bool :=
  maintainsProject && coversMaintenanceCosts

theorem investorOrUserDutiesRequiresMaintainsproject (maintainsProject coversMaintenanceCosts : Bool)
    (h : investorOrUserDuties maintainsProject coversMaintenanceCosts = true) : maintainsProject = true := by
  simp [investorOrUserDuties, Bool.and_eq_true] at h
  exact h.1

example : investorOrUserDuties true true = true := by decide
example : investorOrUserDuties true false = false := by decide
```

</details>

> 第二十二条　市、县（市、区）人民防空主管部门应当与人民防空工程维护管理责任人签订人民防空工程维护管理责任书，明确维护管理责任的具体要求以及相关责任等内容。

[第 22 条 · 责任书内容 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任书内容。签订的维护管理责任书须明确具体要求和相关责任 -/
def maintenanceAgreement (requirementsSpecified responsibilitiesSpecified : Bool) : Bool :=
  requirementsSpecified && responsibilitiesSpecified

theorem maintenanceAgreementRequiresRequirementsspecified (requirementsSpecified responsibilitiesSpecified : Bool)
    (h : maintenanceAgreement requirementsSpecified responsibilitiesSpecified = true) : requirementsSpecified = true := by
  simp [maintenanceAgreement, Bool.and_eq_true] at h
  exact h.1

example : maintenanceAgreement true true = true := by decide
example : maintenanceAgreement true false = false := by decide
```

</details>

> 第二十三条　市、县（市、区）人民防空主管部门履行监督管理职责时，有权采取下列措施：
> （一）要求有关单位和个人提供与监督检查事项相关的文件资料；
> （二）要求有关单位和个人就监督检查事项作出解释和说明；
> （三）进入人民防空工程进行现场检查；
> （四）责令有关单位和个人停止相关违法行为；
> （五）法律、法规规定的其他措施。

[第 23 条 · 监督文件资料相关性 · 查看 Lean 形式化](昆明市人民防空工程管理条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督文件资料相关性。按第一项要求提供的文件资料应当与检查事项相关 -/
def documentRequestCompliance (requestsDocumentsUnderItemOne documentsRelevant : Bool) : Bool :=
  !requestsDocumentsUnderItemOne || documentsRelevant

theorem documentRequestComplianceWhenTriggered (documentsRelevant : Bool)
    (h : documentRequestCompliance true documentsRelevant = true) : documentsRelevant = true := by
  simpa [documentRequestCompliance] using h

example : documentRequestCompliance true true = true := by decide
example : documentRequestCompliance true false = false := by decide
example : documentRequestCompliance false false = true := by decide
```

</details>

### [昆明市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd)

国家库快照版本 4028abcc61277793016127d7e4df16dd。

> 第四十七条　公共汽车客运驾驶员违反本条例规定，拒载乘客、中途甩客、滞站揽客或者到站不停的，处以100元以上500元以下罚款：

[第 47 条 · 全文 · 查看 Lean 形式化](昆明市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。公交驾驶员实施拒载、甩客、滞站揽客或到站不停，罚100至500元。 -/
def busFineAuthorized47 (busDriver refusal abandons delayedSolicitation skipsStop : Bool) (amount : Nat) : Bool :=
  busDriver && (refusal || abandons || delayedSolicitation || skipsStop) &&
    decide (100 ≤ amount ∧ amount ≤ 500)
theorem busFineBoundary47 : busFineAuthorized47 true false false false true 100 = true := by decide
example : busFineAuthorized47 true true false false false 500 = true := by decide
example : busFineAuthorized47 true true false false false 501 = false := by decide
```

</details>

### [昆明市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de)

国家库快照版本 4028abcc61277793016127e3d47722de。

> 第八条　农业（畜牧）行政管理部门的职责：
> （一）设立动物疫病免疫注射站（点），对犬只进行检疫、免疫，并查处违反《中华人民共和国动物防疫法》的行为;
> （二）办理《犬只免疫证》；
> （三）确定烈性犬的品种，并向社会公布；
> （四）配合公安机关做好犬只留检所的管理工作；
> （五）建立犬只养殖、免疫及疫病监测预警、预报信息系统。

[第 8 条 · 农业畜牧部门的办证及烈性犬品种管理职责 · 查看 Lean 形式化](昆明市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业畜牧部门的办证及烈性犬品种管理职责。办理犬只免疫证，确定烈性犬品种并向社会公布。 -/
inductive DogAdministrationTask where
  | issueCertificate | determineBreeds | publishBreeds | payVictimExpenses
def agricultureDepartmentRole (task : DogAdministrationTask) : Bool :=
  match task with
  | .issueCertificate | .determineBreeds | .publishBreeds => true
  | .payVictimExpenses => false
theorem certificateIsDepartmentDuty : agricultureDepartmentRole .issueCertificate = true := rfl
example : agricultureDepartmentRole .publishBreeds = true := rfl
example : agricultureDepartmentRole .payVictimExpenses = false := rfl
```

</details>

> 第十四条　单位和个人饲养犬只的，应当办理《犬只免疫证》，并按期到农业（畜牧）行政管理部门设立的动物疫病免疫注射站（点），为犬只注射狂犬病等疫病疫苗。

[第 14 条 · 单位及个人饲养犬只的办证义务 · 查看 Lean 形式化](昆明市养犬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位及个人饲养犬只的办证义务。饲养犬只的单位和个人应办理犬只免疫证。 -/
inductive DogKeeper where
  | organization | individual
def requiresDogCertificate (keeper : DogKeeper) (keepsDog : Bool) : Bool :=
  match keeper with
  | .organization | .individual => keepsDog
theorem organizationKeepingDogNeedsCertificate : requiresDogCertificate .organization true = true := rfl
example : requiresDogCertificate .individual true = true := rfl
example : requiresDogCertificate .individual false = false := rfl
```

</details>

> 第二十六条　犬只伤害他人的，养犬人应当立即将伤者送疾病预防控制中心注射人用狂犬病疫苗，及时送医疗机构诊治，并承担相应的医疗费用和法律责任。
> 养犬人、动物诊疗机构发现犬只患有疑似狂犬病或者人畜共患传染疫病时，应当及时报告农业（畜牧）行政管理部门处置。

[第 26 条 · 犬只伤人时养犬人的费用与责任 · 查看 Lean 形式化](昆明市养犬管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只伤人时养犬人的费用与责任。犬只伤害他人时，养犬人承担相应医疗费用及法律责任。 -/
def meetsDogInjuryObligations (injuredOther paidExpenses assumedLiability : Bool) : Bool :=
  !injuredOther || (paidExpenses && assumedLiability)
theorem liabilityAloneDoesNotCoverExpenses : meetsDogInjuryObligations true false true = false := rfl
example : meetsDogInjuryObligations true true true = true := rfl
example : meetsDogInjuryObligations true true false = false := rfl
```

</details>

### [昆明市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e)

索引公布日 2021-12-09，施行日 2022-01-01。

> 第二十七条　养老机构对依法登记、备案承诺、履约服务、质量安全、应急管理、消防安全、食品药品、传染病预防、设施设备、康复辅具、安全值守等承担主体责任，主要负责人是第一责任人。

[第 27 条 · 全文 · 查看 Lean 形式化](昆明市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。养老机构对列举事项负主体责任，主要负责人为第一责任人。 -/
def elderCareResponsiblePerson27 (eldercareInstitution statutoryMatter institutionResponsibility primaryOfficerResponsibility : Bool) : Bool := eldercareInstitution && statutoryMatter && (institutionResponsibility || primaryOfficerResponsibility)
theorem elderCareResponsiblePerson27Positive : elderCareResponsiblePerson27 true true false true = true := rfl
example : elderCareResponsiblePerson27 true true false true = true := rfl
example : elderCareResponsiblePerson27 true true false false = false := rfl
```

</details>

### [昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4)

索引公布日 2020-09-30，施行日 2020-09-30。

> 第二条　人大街道工委是区（市）人民代表大会常务委员会（以下简称人大常委会）在街道设立的工作机构，在区（市）人大常委会和中国共产党街道工作委员会领导下开展工作，对区（市）人大常委会负责并报告工作。

[第 2 条 · 人大街道工委的机构性质、领导与报告关系 · 查看 Lean 形式化](昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人大街道工委的机构性质、领导与报告关系。区（市）人大常委会在街道设立工委，会同街道党工委领导其工作，工委向人大常委会负责并报告。 -/
def committeeArrangement (setUpByStandingCommittee underStandingCommittee underPartyCommittee accountable reports : Bool) : Bool :=
  setUpByStandingCommittee && underStandingCommittee && underPartyCommittee && accountable && reports

theorem leadershipDoesNotReplaceReporting (setup council party accountable : Bool) :
    committeeArrangement setup council party accountable false = false := by
  simp [committeeArrangement]

example : committeeArrangement true true true true true = true := by decide
example : committeeArrangement true true false true true = false := by decide
```

</details>

### [昆明市发展规划条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3)

国家库快照版本 4028abcc61277793016127d7dc3d16d3。

> 第九条　区域发展规划以跨行政区的特定区域国民经济和社会发展为编制对象，是该区域国民经济和社会发展的全面部署和总体安排，是编制该区域年度计划、各类专项发展规划的依据。

[第 9 条 · 区域发展规划的跨行政区范围和用途 · 查看 Lean 形式化](昆明市发展规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域发展规划的跨行政区范围和用途。以特定跨行政区的经济社会发展为对象，作为该区年度计划和专项发展规划依据 -/
def regionalDevelopmentPlanBasis (crossAdministrativeArea economicAndSocialDevelopment annualPlanBasis specializedPlanBasis : Bool) : Bool :=
  crossAdministrativeArea && economicAndSocialDevelopment && (annualPlanBasis || specializedPlanBasis)

theorem regionalDevelopmentPlanBasisBoundary :
    regionalDevelopmentPlanBasis true true true true = true ∧ regionalDevelopmentPlanBasis true false true true = false := by decide

example : regionalDevelopmentPlanBasis true true true true = true := by decide
example : regionalDevelopmentPlanBasis true false true true = false := by decide
```

</details>

### [昆明市地下水保护条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188)

索引公布日 2026-04-02，施行日 2026-05-01。

> 第二十七条　除第二十五条第一款规定的情形外，可能危害建筑物安全的区域应当禁止新增取用地下水，并逐步削减地下水取水量。

[第 27 条 · 新增禁令 · 查看 Lean 形式化](昆明市地下水保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增禁令。建筑安全可能受危害区域禁止新增取水并逐步削减，法定例外除外。 -/
def groundwaterSafetyRestriction27 (possibleBuildingHarm newExtraction paragraph25Exception : Bool) : Bool := possibleBuildingHarm && newExtraction && !paragraph25Exception
theorem groundwaterSafetyRestriction27Positive : groundwaterSafetyRestriction27 true true false = true := rfl
example : groundwaterSafetyRestriction27 true true false = true := rfl
example : groundwaterSafetyRestriction27 true true true = false := rfl
```

</details>

> 第四十条　本条例自2026年5月1日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [昆明市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7)

索引公布日 2026-09-30，施行日 2026-09-30。

> 第一条　为了加强城市市容和环境卫生管理，创建整洁、优美、文明的城市环境，保障公民身体健康，促进社会主义物质文明和精神文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国行政处罚法》、国务院《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](昆明市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列明加强管理、建设整洁优美文明的城市环境、保障身体健康和促进两个文明建设的目的 -/
def appearanceAims (management : Bool) (urbanEnvironment : Bool) (publicHealth : Bool) (materialCivilization : Bool) (culturalCivilization : Bool) : Bool := management && urbanEnvironment && publicHealth && materialCivilization && culturalCivilization

theorem appearanceAimsAll : appearanceAims true true true true true = true := by decide

example : appearanceAims false true true true true = false := by decide
example : appearanceAims true true true true true = true := by decide
```

</details>

> 第三条　城市市容和环境卫生管理工作坚持统一领导、分级负责、属地管理、社会监督与公众参与相结合的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](昆明市城市市容和环境卫生管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。同时体现统一领导、分级负责、属地管理、社会监督和公众参与 -/
def managementPrinciples (centralLeadership : Bool) (tieredResponsibility : Bool) (localAdministration : Bool) (socialOversight : Bool) (publicParticipation : Bool) : Bool := centralLeadership && tieredResponsibility && localAdministration && socialOversight && publicParticipation

theorem managementPrinciplesAll : managementPrinciples true true true true true = true := by decide

example : managementPrinciples false true true true true = false := by decide
example : managementPrinciples true true true true true = true := by decide
```

</details>

> 第十四条　城市临街单位和个人应当做到：
> （一）店面整洁有序，店面招牌按照规定设置，无店外经营、乱摆摊点、乱堆乱放、乱停车辆；
> （二）门前区域无烟头、纸屑、果皮、积水、污渍，无乱涂乱画、喷涂小广告等行为；
> （三）门前绿地内无倾倒垃圾、摊晒衣物、堆放物料，无在树木上拴挂物品、倚树盖房搭棚等行为。

[第 14 条 · 临街单位和个人的义务 · 查看 Lean 形式化](昆明市城市市容和环境卫生管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临街单位和个人的义务。同时检查门面秩序和招牌、门前地面卫生和涂写、门前绿地卫生和树木使用 -/
def frontageCompliance (orderlyFront : Bool) (lawfulSign : Bool) (noOutdoorDisorder : Bool) (cleanEntrance : Bool) (noGraffiti : Bool) (noGreenSpaceMisuse : Bool) (noTreeMisuse : Bool) : Bool := orderlyFront && lawfulSign && noOutdoorDisorder && cleanEntrance && noGraffiti && noGreenSpaceMisuse && noTreeMisuse

theorem frontageComplianceAll : frontageCompliance true true true true true true true = true := by decide

example : frontageCompliance false true true true true true true = false := by decide
example : frontageCompliance true true true true true true true = true := by decide
```

</details>

> 第二十五条　城市环境卫生清扫保洁的管理，按下列分工负责：
> （一）城市道路，由辖区城市管理部门负责；
> （二）居住区及周边街、巷，由街道办事处或者居住区管理部门负责；
> （三）桥梁、隧道、高速公路、城市快速路、轨道交通、铁路由经营管理单位负责；
> （四）文化、体育、娱乐、游览、公园、机场、车站、码头等公共场所，由管理单位负责；
> （五）建设工地由建设单位负责，整治土地、建设用地由土地使用权单位负责；
> （六）商业区、集贸市场由经营管理单位负责；
> （七）公共厕所、垃圾中转站及其他公共环境卫生设施由管理单位负责；
> （八）各机关、团体、企业、事业单位的卫生责任区，由各单位负责。

[第 25 条 · 环境卫生清扫保洁分工 · 查看 Lean 形式化](昆明市城市市容和环境卫生管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生清扫保洁分工。按地点分配管理主体，居住区及周边街巷可由街道办或居住区管理部门负责 -/
inductive CleaningSite where
  | road | residential | transport | publicVenue | construction | land
  | commercial | sanitation | institutional

inductive CleaningManager where
  | districtCityManagement | streetOffice | residentialAdministration
  | operator | venueAdministration | developer | landUseRightHolder | institution
  deriving DecidableEq

def cleaningManagers : CleaningSite → List CleaningManager
  | .road => [.districtCityManagement]
  | .residential => [.streetOffice, .residentialAdministration]
  | .transport => [.operator]
  | .publicVenue => [.venueAdministration]
  | .construction => [.developer]
  | .land => [.landUseRightHolder]
  | .commercial => [.operator]
  | .sanitation => [.venueAdministration]
  | .institutional => [.institution]

theorem residentialCleaningAlternatives :
    cleaningManagers .residential = [.streetOffice, .residentialAdministration] := rfl

example : CleaningManager.landUseRightHolder ∈ cleaningManagers .land := by decide
example : CleaningManager.landUseRightHolder ∉ cleaningManagers .construction := by decide
```

</details>

> 第四十一条　侮辱、殴打城市市容和环境卫生工作者的，由公安机关依法处罚。

[第 41 条 · 法定处罚机关 · 查看 Lean 形式化](昆明市城市市容和环境卫生管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定处罚机关。对侮辱、殴打市容环境卫生工作者的行为，由公安机关依法处罚 -/
def policePenaltyApplies (insultedWorker assaultedWorker : Bool) : Bool :=
  insultedWorker || assaultedWorker

theorem insultingWorkerTriggersPolicePenalty : policePenaltyApplies true false = true := rfl

example : policePenaltyApplies false true = true := by decide
example : policePenaltyApplies false false = false := by decide
```

</details>

> 第四十三条　城市市容和环境卫生执法人员在工作中玩忽职守、徇私舞弊、滥用职权的，由其所在单位、上级主管部门或者监察机关依法给予处分，构成犯罪的，依法追究刑事责任。

[第 43 条 · 执法人员责任 · 查看 Lean 形式化](昆明市城市市容和环境卫生管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法人员责任。对玩忽职守、徇私舞弊、滥用职权的依法给予处分，构成犯罪的依法追究刑事责任 -/
def enforcementAccountability (dereliction favoritism abuse constitutesCrime : Bool) :
    Bool × Bool :=
  let misconduct := dereliction || favoritism || abuse
  (misconduct, misconduct && constitutesCrime)

theorem criminalAbuseTriggersBoth :
    enforcementAccountability false false true true = (true, true) := rfl

example : enforcementAccountability false true false false = (true, false) := by decide
example : enforcementAccountability false false false false = (false, false) := by decide
```

</details>

> 第四十五条　本条例以面积为单位进行处罚的，不足一平方米按一平方米计算；以体积为单位进行处罚的，不足一立方米按一立方米计算。

[第 45 条 · 面积和体积的处罚计算单位 · 查看 Lean 形式化](昆明市城市市容和环境卫生管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 面积和体积的处罚计算单位。输入以百分之一平方米或立方米表示，未达一单位时按一单位计 -/
def penaltyHundredths (quantity : Nat) : Nat := max 100 quantity

theorem belowOnePenaltyUnit : penaltyHundredths 99 = 100 := by decide

example : penaltyHundredths 100 = 100 := by decide
example : penaltyHundredths 101 = 101 := by decide
```

</details>

### [昆明市城市节约用水管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322)

国家库快照版本 4028abcc61277793016127e41f1c2322。

> 第十六条　经批准开凿的地下水井，取用地下水应装表计量，缴纳地下水资源费和污水处理费，纳入计划用水管理。

[第 16 条 · 批准水井取水管理 · 查看 Lean 形式化](昆明市城市节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准水井取水管理。获批地下水井取水须装表计量、缴水资源及处理费并纳入计划。 -/
def groundwaterWellAdministration (approvedGroundwaterWell extractsGroundwater measuresWithMeter paysGroundwaterResourceFee paysWastewaterTreatmentFee includedInPlannedUse : Bool) : Bool :=
  !(approvedGroundwaterWell && extractsGroundwater) || (measuresWithMeter && paysGroundwaterResourceFee && paysWastewaterTreatmentFee && includedInPlannedUse)
theorem groundwaterWellAdministrationRequired (measuresWithMeter paysGroundwaterResourceFee paysWastewaterTreatmentFee includedInPlannedUse : Bool) :
    groundwaterWellAdministration true true measuresWithMeter paysGroundwaterResourceFee paysWastewaterTreatmentFee includedInPlannedUse = true ↔ measuresWithMeter = true ∧ paysGroundwaterResourceFee = true ∧ paysWastewaterTreatmentFee = true ∧ includedInPlannedUse = true := by
  simp [groundwaterWellAdministration, Bool.and_eq_true, and_assoc]
example : groundwaterWellAdministration true true true true true true = true := by decide
example : groundwaterWellAdministration true true false true true true = false := by decide
```

</details>

> 第三十二条　积极采用低洼草坪、渗水地面等雨水收集利用方法节约用水。

[第 32 条 · 雨水利用倡导 · 查看 Lean 形式化](昆明市城市节约用水管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 雨水利用倡导。积极采用低洼草坪、透水地面等集雨措施，节约用水。 -/
def rainwaterConservationApproach (usesRainwaterCollectionMethod servesWaterConservation : Bool) : Bool :=
  usesRainwaterCollectionMethod && servesWaterConservation

theorem rainwaterConservationApproachIff (usesRainwaterCollectionMethod servesWaterConservation : Bool) :
    rainwaterConservationApproach usesRainwaterCollectionMethod servesWaterConservation = true ↔ usesRainwaterCollectionMethod = true ∧ servesWaterConservation = true := by
  simp [rainwaterConservationApproach, Bool.and_eq_true]

example : rainwaterConservationApproach true true = true := by decide
example : rainwaterConservationApproach false true = false := by decide
example : rainwaterConservationApproach true false = false := by decide
```

</details>

> 第三十九条　再生水的管道、水箱等外部设施表面应涂成浅绿色，并严禁与自来水、地下水供水管道直接连接，出水口必须标有"非饮用水"字样和其他明显标志。

[第 39 条 · 再生水标识及隔离 · 查看 Lean 形式化](昆明市城市节约用水管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再生水标识及隔离。外表浅绿色，禁止直接连自来水或地下水管道，出水口有非饮用水字样及醒目标识。 -/
def reclaimedWaterCompliance (lightGreen directlyConnectedTap directlyConnectedGroundwater
    markedNonPotable conspicuousOtherMark : Bool) : Bool :=
  lightGreen && !directlyConnectedTap && !directlyConnectedGroundwater && markedNonPotable && conspicuousOtherMark
theorem reclaimedPipingSeparation (directlyConnectedTap directlyConnectedGroundwater : Bool) :
    reclaimedWaterCompliance true directlyConnectedTap directlyConnectedGroundwater true true = true ↔
    directlyConnectedTap = false ∧ directlyConnectedGroundwater = false := by
  cases directlyConnectedTap <;> cases directlyConnectedGroundwater <;> decide
example : reclaimedWaterCompliance true false false true true = true := by decide
example : reclaimedWaterCompliance true false true true true = false := by decide
```

</details>

### [昆明市城镇绿化条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c)

索引公布日 2026-09-30，施行日 2026-09-30。

> 第八条　每年的一月和六月为植树月。

[第 8 条 · 植树月 · 查看 Lean 形式化](昆明市城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 植树月。每年一月和六月为植树月。 -/
def isTreePlantingMonth (month : Nat) : Bool := (month == 1) || (month == 6)
theorem januaryAndJuneArePlantingMonths :
    isTreePlantingMonth 1 = true ∧ isTreePlantingMonth 6 = true := ⟨rfl, rfl⟩
example : isTreePlantingMonth 6 = true := rfl
example : isTreePlantingMonth 7 = false := rfl
```

</details>

> 第二十条　鼓励、扶持单位和个人发展苗木产业，以满足城镇绿化建设的需要。

[第 20 条 · 苗木产业发展 · 查看 Lean 形式化](昆明市城镇绿化条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 苗木产业发展。以满足城镇绿化建设需要为目的，鼓励和扶持单位和个人发展苗木产业。 -/
inductive GreeningActor where
  | organization | individual
def encouragedForUrbanGreening (actor : GreeningActor) (developsNurseryIndustry : Bool) : Bool :=
  match actor with
  | .organization | .individual => developsNurseryIndustry
theorem individualNurseryDevelopmentIsSupported :
    encouragedForUrbanGreening .individual true = true := rfl
example : encouragedForUrbanGreening .organization true = true := rfl
example : encouragedForUrbanGreening .organization false = false := rfl
```

</details>

### [昆明市学校食品安全管理条例](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=104270)

2025年10月31日市人大常委会通过，2025年11月26日省人大常委会批准。

> 第二十九条　学校食堂、供餐单位应当对每餐次食品成品进行留样，按照品种将留样食品分别盛放于清洗消毒后的专用密闭容器内，在专用冷藏设备中存放48小时以上。每个品种留样量应当满足检验检测需要，并符合国家要求。

[第 29 条 · 首句中的留样时长 · 查看 Lean 形式化](昆明市学校食品安全管理条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def keptLongEnough (start finish : Nat) : Prop :=
  start + 48 * 60 * 60 ≤ finish

theorem laterStartControls (a b finish : Nat) :
    (keptLongEnough a finish ∧ keptLongEnough b finish) ↔
      max a b + 172800 ≤ finish := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172800 ∧ ¬ keptLongEnough 1 172800 := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172801 ∧ keptLongEnough 1 172801 := by
  unfold keptLongEnough
  omega
```

</details>

### [昆明市工资支付条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763)

索引公布日 2019-05-31，施行日 2019-09-01。

> 第二十五条　劳动者请事假的，用人单位仅可扣减事假期间的工资。

[第 25 条 · 全文 · 查看 Lean 形式化](昆明市工资支付条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。事假仅可扣减事假期间工资。 -/
def personalLeaveDeduction25 (employeePersonalLeave employerDeduction wagesOnlyForLeavePeriod : Bool) : Bool := employeePersonalLeave && employerDeduction && wagesOnlyForLeavePeriod
theorem personalLeaveDeduction25Positive : personalLeaveDeduction25 true true true = true := rfl
example : personalLeaveDeduction25 true true true = true := rfl
example : personalLeaveDeduction25 true true false = false := rfl
```

</details>

### [昆明市建设区域性国际中心城市促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec)

索引公布日 2018-06-04，施行日 2018-06-04。

> 第三条　本市区域性国际中心城市建设目标是：打造区域性国际综合枢纽，建设区域性国际经济贸易中心、科技创新中心、金融服务中心、人文交流中心，提升世界春城花都、历史文化名城、中国健康之城三大城市品牌，到本世纪中叶把昆明建设成立足西南、面向全国、辐射南亚东南亚的区域性国际中心城市。

[第 3 条 · 区域性国际中心城市建设目标 · 查看 Lean 形式化](昆明市建设区域性国际中心城市促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域性国际中心城市建设目标。条文分别列出综合枢纽、四类中心和三项城市品牌，以本世纪中叶为总体建设目标时点。 -/
inductive Goal where
  | integratedHub | trade | innovation | finance | culturalExchange
  | springCity | historicCity | healthyCity
  deriving DecidableEq

inductive GoalCategory where
  | hub | center | brand
  deriving DecidableEq

def goalCategory : Goal → GoalCategory
  | .integratedHub => .hub
  | .trade | .innovation | .finance | .culturalExchange => .center
  | .springCity | .historicCity | .healthyCity => .brand

def overallTargetPeriod : String := "本世纪中叶"

theorem financeAndHistoricBrandAreGoals :
    goalCategory .finance = .center ∧ goalCategory .historicCity = .brand :=
  ⟨rfl, rfl⟩

example : goalCategory .integratedHub = .hub := rfl
example : goalCategory .springCity ≠ .center := by decide
```

</details>

### [昆明市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4)

索引公布日 2018-09-30，施行日 2018-12-01。

> 第十一条　鼓励无偿献血和依法自愿捐献造血干细胞、遗体及人体组织器官。

[第 11 条 · 行政倡导 · 查看 Lean 形式化](昆明市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政倡导。鼓励无偿献血及依法自愿捐献造血干细胞、遗体和器官组织。 -/
def voluntaryCivicDonation11 (unpaidBlood stemCells bodyOrTissues lawful voluntary : Bool) : Bool := (unpaidBlood || stemCells || bodyOrTissues) && lawful && voluntary
theorem voluntaryCivicDonation11Positive : voluntaryCivicDonation11 false false true true true = true := rfl
example : voluntaryCivicDonation11 false false true true true = true := rfl
example : voluntaryCivicDonation11 false false true true false = false := rfl
```

</details>

### [昆明市文物保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103)

索引公布日 2004-06-24。

> 第三条　本市文物保护工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循政府主导、社会参与、属地管理的原则。

[第 3 条 · 文物保护方针与原则 · 查看 Lean 形式化](昆明市文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物保护方针与原则。条文将保护为主等四项列为工作方针，将政府主导、社会参与、属地管理列为原则。 -/
inductive ProtectionItem where
  | primaryProtection | rescueFirst | reasonableUse | strongerManagement
  | governmentLeadership | publicParticipation | territorialManagement

def isProtectionPrinciple : ProtectionItem → Bool
  | .governmentLeadership | .publicParticipation | .territorialManagement => true
  | .primaryProtection | .rescueFirst | .reasonableUse | .strongerManagement => false

theorem rescueAndParticipationHaveDistinctRoles :
    isProtectionPrinciple .rescueFirst = false ∧
    isProtectionPrinciple .publicParticipation = true :=
  ⟨rfl, rfl⟩

example : isProtectionPrinciple .territorialManagement = true := rfl
example : isProtectionPrinciple .reasonableUse = false := rfl
```

</details>

> 第五条　本市行政区域内地下、河流、湖泊中遗存的一切文物，属于国家所有。
> 古文化遗址、古墓葬、石窟寺属于国家所有。国家指定保护的纪念性建筑物、古建筑、石刻、壁画、近代现代代表性建筑等不可移动文物，除国家另有规定的以外，属于国家所有。
> 国有不可移动文物的所有权不因其所依附的土地所有权或者使用权的改变而改变。

[第 5 条 · 档案所列文物的国家所有规则 · 查看 Lean 形式化](昆明市文物保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案所列文物的国家所有规则。市域内地下、河流、湖泊中遗存的文物及列明的遗址等属于国家所有；国家指定保护的其他不可移动文物适用国家另有规定的例外。 -/
inductive HeritageBasis where
  | localUndergroundRiverOrLake | ancientSiteTombOrGrotto | designatedImmovable | other

def establishesStateOwnership (basis : HeritageBasis) (separateStateProvision : Bool) : Bool :=
  match basis with
  | .localUndergroundRiverOrLake | .ancientSiteTombOrGrotto => true
  | .designatedImmovable => !separateStateProvision
  | .other => false

inductive LandRightChange where
  | ownership | useRight

def altersStateOwnershipOfImmovable : LandRightChange → Bool
  | .ownership | .useRight => false

theorem separateStateProvisionBlocksDefault :
    establishesStateOwnership .designatedImmovable true = false := rfl

example : establishesStateOwnership .designatedImmovable false = true := rfl
example : establishesStateOwnership .other false = false := rfl
example : altersStateOwnershipOfImmovable .useRight = false := rfl
```

</details>

### [昆明市旅游业监察条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26)

索引公布日 2019-08-07，施行日 2019-08-07。

> 第八条　旅游业监察采用年度审查、日常检查、联合检查、电子信息检查和案件专查等方式。

[第 8 条 · 旅游监察列明方式 · 查看 Lean 形式化](昆明市旅游业监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游监察列明方式。旅游业监察可采用年度审查、日常检查、联合检查、电子信息检查和案件专查 -/
def tourismInspectionMethods (tourismOversight annualReview routineCheck jointCheck informationCheck caseSpecificCheck : Bool) : Bool :=
  tourismOversight && (annualReview || routineCheck || jointCheck || informationCheck || caseSpecificCheck)

theorem tourismInspectionMethodsBoundary :
    tourismInspectionMethods true true true true true true = true ∧ tourismInspectionMethods false true true true true true = false := by decide

example : tourismInspectionMethods true true true true true true = true := by decide
example : tourismInspectionMethods false true true true true true = false := by decide
```

</details>

### [昆明市机动车客运行业治安管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d)

国家库快照版本 4028abcc61277793016127d327ed125d。

> 第一条　为了加强机动车客运行业治安管理，保障公民的人身、财产安全，维护经营者的合法权益，根据《中华人民共和国治安管理处罚法》和有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](昆明市机动车客运行业治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列明行业管理、公民人身及财产安全、经营者合法权益等目的 -/
def passengerTransportAims (industryAdministration : Bool) (personalSafety : Bool) (propertySafety : Bool) (operatorRights : Bool) : Bool := industryAdministration && personalSafety && propertySafety && operatorRights

theorem passengerTransportAimsAll : passengerTransportAims true true true true = true := by decide

example : passengerTransportAims false true true true = false := by decide
example : passengerTransportAims true true true true = true := by decide
```

</details>

> 第三条　对机动车客运行业的治安管理坚持管理与服务相结合的原则，实行治安备案制度。

[第 3 条 · 管理原则和制度 · 查看 Lean 形式化](昆明市机动车客运行业治安管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则和制度。管理与服务相结合，实行备案制度 -/
def administrationAndService (administration : Bool) (service : Bool) (filing : Bool) : Bool := administration && service && filing

theorem administrationAndServiceAll : administrationAndService true true true = true := by decide

example : administrationAndService false true true = false := by decide
example : administrationAndService true true true = true := by decide
```

</details>

> 第七条　对备案材料齐全的予以备案，对客运车辆发放由昆明市公安局统一印制的治安备案标识，治安备案不得收取费用。

[第 7 条 · 备案材料与费用 · 查看 Lean 形式化](昆明市机动车客运行业治安管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案材料与费用。材料齐全予以备案，车辆获统一印制标识，备案免费 -/
def transportFiling (materialsComplete passengerVehicle : Bool) : Bool × Bool × Nat :=
  (materialsComplete, materialsComplete && passengerVehicle, 0)

theorem completeVehicleFiling : transportFiling true true = (true, true, 0) := rfl

example : transportFiling false true = (false, false, 0) := by decide
example : transportFiling true false = (true, false, 0) := by decide
```

</details>

> 第八条　机动车客运行业从业人员从业时，应当向当地公安部门备案并提供下列材料：
> （一）本人居民身份证或者户口簿、居住证等有效证件;
> （二）驾驶证和从业资格证；
> （三）所属单位相关证明。

[第 8 条 · 从业人员备案材料 · 查看 Lean 形式化](昆明市机动车客运行业治安管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从业人员备案材料。有效身份证件、驾驶证、从业资格证和所属单位证明均须提供 -/
def workerFilingMaterials (validIdentityDocument : Bool) (driverLicense : Bool) (professionalQualification : Bool) (affiliationProof : Bool) : Bool := validIdentityDocument && driverLicense && professionalQualification && affiliationProof

theorem workerFilingMaterialsAll : workerFilingMaterials true true true true = true := by decide

example : workerFilingMaterials false true true true = false := by decide
example : workerFilingMaterials true true true true = true := by decide
```

</details>

> 第十四条　机动车客运行业的从业人员应当遵守下列规定:
> （一）宣传安全乘车常识,维护乘车秩序，安全行车，文明客运；
> （二）发现乘客携带易燃、易爆、管制器具等危险、违禁物品上车的，予以制止，制止不听的，及时报告公安部门；
> （三）跨备案区域客运的，及时向所属单位治安保卫部门报告；
> （四）客运中发生治安、刑事案件，及时报警，并协助公安部门维护案发现场秩序；
> （五）对乘客和租用者遗失在车上的财物，除可以及时归还失主的，送交行业主管部门或者公安部门；
> （六）参加公安部门组织的治安防范教育培训；
> （七）不得在客运机动车辆上擅自安装无线对讲装置。

[第 14 条 · 车上遗失财物的处理 · 查看 Lean 形式化](昆明市机动车客运行业治安管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车上遗失财物的处理。能够及时归还失主的及时归还，其余送交行业主管部门或公安部门 -/
inductive LostPropertyRecipient where
  | owner | industryAuthority | police
  deriving DecidableEq

def lostPropertyRecipients (canReturnPromptly : Bool) : List LostPropertyRecipient :=
  if canReturnPromptly then [.owner] else [.industryAuthority, .police]

theorem lostPropertyCustodyAlternatives :
    lostPropertyRecipients false = [.industryAuthority, .police] := rfl

example : LostPropertyRecipient.owner ∈ lostPropertyRecipients true := by decide
example : LostPropertyRecipient.owner ∉ lostPropertyRecipients false := by decide
```

</details>

> 第十六条　违反本条例第六条、第八条、第九条、规定的,由公安部门责令限期备案；逾期不备案的，对单位处以3000元罚款；对个人处以200元罚款。

[第 16 条 · 未备案处罚 · 查看 Lean 形式化](昆明市机动车客运行业治安管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未备案处罚。违反第六、八、九条责令限期备案，逾期仍未备案按单位或个人分别罚款 -/
def lateFilingFine (violation missedDeadline organization : Bool) : Option Nat :=
  if violation && missedDeadline then some (if organization then 3000 else 200) else none

theorem lateOrganizationFine : lateFilingFine true true true = some 3000 := rfl

example : lateFilingFine true true false = some 200 := by decide
example : lateFilingFine true false true = none := by decide
```

</details>

> 第十八条　违反本条例第十三条第（一）、（三）项规定的，由公安部门处以警告并责令限期改正；逾期不改正的，处以100元罚款。
> 违反本条例第十三条第（二）、（四）项规定的，由公安部门责令限期改正；逾期不改正的，处以50元罚款。

[第 18 条 · 逾期未改的处罚及警告 · 查看 Lean 形式化](昆明市机动车客运行业治安管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未改的处罚及警告。第一、三项违规伴随警告，逾期未改罚一百元，第二、四项违规逾期未改罚五十元 -/
inductive VehicleViolation where
  | itemOne | itemTwo | itemThree | itemFour

def correctionResult (violation : VehicleViolation) (late : Bool) : Bool × Option Nat :=
  match violation with
  | .itemOne | .itemThree => (true, if late then some 100 else none)
  | .itemTwo | .itemFour => (false, if late then some 50 else none)

theorem firstItemLateCorrection : correctionResult .itemOne true = (true, some 100) := rfl

example : correctionResult .itemFour true = (false, some 50) := by decide
example : correctionResult .itemThree false = (true, none) := by decide
```

</details>

> 第十九条　违反本条例第十五条第（三）项规定的，由公安部门处以200元罚款。

[第 19 条 · 损坏设施设备或备案标识的罚款 · 查看 Lean 形式化](昆明市机动车客运行业治安管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损坏设施设备或备案标识的罚款。违反第十五条第三项由公安部门罚二百元 -/
def damageFine (damagedProtectiveEquipment damagedFilingMark : Bool) : Option Nat :=
  if damagedProtectiveEquipment || damagedFilingMark then some 200 else none

theorem filingMarkDamageFine : damageFine false true = some 200 := rfl

example : damageFine true false = some 200 := by decide
example : damageFine false false = none := by decide
```

</details>

> 第二十二条　本条例自2011年1月1日起施行。

[第 22 条 · 施行起点 · 查看 Lean 形式化](昆明市机动车客运行业治安管理条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。以年月日编码核对二〇一一年一月一日及前一日 -/
def atOrAfterFilingStart (yyyymmdd : Nat) : Bool := decide (20110101 ≤ yyyymmdd)

theorem filingStartDateInclusive : atOrAfterFilingStart 20110101 = true := by decide

example : atOrAfterFilingStart 20101231 = false := by decide
example : atOrAfterFilingStart 20110102 = true := by decide
```

</details>

### [昆明市村务公开条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500)

国家库快照版本 4028abcc61277793016127e5e3132500。

> 第十七条　村务公开监督小组和民主理财小组成员报酬经村民代表会议讨论确定。

[第 17 条 · 全文 · 查看 Lean 形式化](昆明市村务公开条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。村务公开监督及民主理财组报酬由村民代表会议讨论确定。 -/
def villageGroupCompensation17 (publicAffairsOversightMember democraticFinanceMember villageRepresentativesMeeting deliberationDeterminesPay : Bool) : Bool := (publicAffairsOversightMember || democraticFinanceMember) && villageRepresentativesMeeting && deliberationDeterminesPay
theorem villageGroupCompensation17Positive : villageGroupCompensation17 false true true true = true := rfl
example : villageGroupCompensation17 false true true true = true := rfl
example : villageGroupCompensation17 false true false true = false := rfl
```

</details>

### [昆明市松华坝水库保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6)

国家库快照版本 4028abcc61277793016127f110ab30d6。

> 第二条　松华坝水库径流区629.8平方公里及水库枢纽工程为松华坝水库水源保护区（以下简称水源保护区）范围。

[第 2 条 · 松华坝水库水源保护区构成 · 查看 Lean 形式化](昆明市松华坝水库保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 松华坝水库水源保护区构成。保护区包括松华坝水库径流区629.8平方公里和水库枢纽工程。 -/
def runoffAreaTenthsKm2 : Nat := 6298

def inWaterSourceArea (inRunoffArea inHydraulicHub : Bool) : Bool :=
  inRunoffArea || inHydraulicHub

theorem hydraulicHubInWaterSourceArea (runoff : Bool) :
    inWaterSourceArea runoff true = true := by simp [inWaterSourceArea]

example : inWaterSourceArea true false = true ∧ runoffAreaTenthsKm2 = 6298 := by decide
example : inWaterSourceArea false false = false := by decide
```

</details>

> 第八条　水源保护区范围按照水域功能和防护要求，划分为一、二、三级保护区：
> （一）一级保护区为水库正常水位线（黄海高程1965.5米）沿地表外延200米的水域和陆域内；冷水河、牧羊河河道上口线两侧沿地表外延100米的区域内；
> （二）二级保护区为一级保护区外延1500米的区域内；
> （三）三级保护区为一、二级保护区以外的径流区域。

[第 8 条 · 松华坝水库三级保护区边界 · 查看 Lean 形式化](昆明市松华坝水库保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 松华坝水库三级保护区边界。一级按正常水位线和两条河道上口线的地表外延确定，二级按一级外延确定，三级为其余径流区域。 -/
def normalWaterLevelDecimetres : Nat := 19655

def protectionTier (reservoirSurface riverBankSurface firstTierOutward : Option Nat)
    (inRunoffArea : Bool) : Option Nat :=
  if reservoirSurface.any (· ≤ 200) || riverBankSurface.any (· ≤ 100) then some 1
  else if firstTierOutward.any (· ≤ 1500) then some 2
  else if inRunoffArea then some 3 else none

theorem firstTierTakesPriority (distance : Nat) (river outward : Option Nat) (runoff : Bool)
    (inside : distance ≤ 200) : protectionTier (some distance) river outward runoff = some 1 := by
  simp [protectionTier, inside]

example : protectionTier none (some 100) (some 1500) true = some 1 := by decide
example : protectionTier (some 201) (some 101) (some 1500) true = some 2 := by decide
example : protectionTier none none (some 1501) true = some 3 := by decide
example : protectionTier none none (some 1501) false = none := by decide
```

</details>

> 第十五条　按照水域功能水质标准和防护要求，对进入水源保护区的外来人员及车辆实行有效控制。

[第 15 条 · 外来人员及车辆进入水源保护区时的管理对象 · 查看 Lean 形式化](昆明市松华坝水库保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外来人员及车辆进入水源保护区时的管理对象。外来人员及车辆进入水源保护区时，按水域功能水质标准和防护要求实行控制。 -/
inductive EntrySubject where
  | outsidePerson | vehicle | other
  deriving DecidableEq

def coveredEntry (enters : Bool) (subject : EntrySubject) : Bool :=
  enters && (decide (subject = .outsidePerson) || decide (subject = .vehicle))

theorem entryIsRequiredForCoverage (subject : EntrySubject) :
    coveredEntry false subject = false := rfl

example : coveredEntry true .outsidePerson = true ∧ coveredEntry true .vehicle = true := by decide
example : coveredEntry true .other = false := by decide
```

</details>

> 第十七条　水源保护区发展生态农业，推广平衡施肥和生物防治技术，提倡施用生物肥、有机肥和生物农药。

[第 17 条 · 生态农业及有机肥倡导 · 查看 Lean 形式化](昆明市松华坝水库保护条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态农业及有机肥倡导。水源保护区发展生态农业，推广平衡施肥，提倡施用有机肥。模型覆盖上述三项，不含生物防治相关细节。 -/
inductive AgriculturalPolicy where
  | developEcologicalAgriculture | promoteBalancedFertilization | encourageOrganicFertilizer

def appliesAgriculturalPolicy (inProtectionArea : Bool) (policy : AgriculturalPolicy) : Bool :=
  match policy with
  | .developEcologicalAgriculture => inProtectionArea
  | .promoteBalancedFertilization => inProtectionArea
  | .encourageOrganicFertilizer => inProtectionArea

theorem outsideAreaDoesNotTriggerPolicy (policy : AgriculturalPolicy) :
    appliesAgriculturalPolicy false policy = false := by cases policy <;> rfl

example : appliesAgriculturalPolicy true .promoteBalancedFertilization = true := by decide
example : appliesAgriculturalPolicy false .encourageOrganicFertilizer = false := by decide
```

</details>

> 第三十一条　违反本条例第十一条第（二）、（三）、（四）项，第十二条第（五）、（六）、（七）项，第十三条第（三）、（六）、（七）项规定的，由县级以上水、环境保护、林业、农业、公安等行政主管部门依照有关法律法规的规定给予处罚。

[第 31 条 · 本条转引的违法款项和行政处罚机关层级 · 查看 Lean 形式化](昆明市松华坝水库保护条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条转引的违法款项和行政处罚机关层级。本条将九个款项的违法行为交由县级以上有关行政主管部门依法处罚。 -/
def listedViolation (article item : Nat) : Bool :=
  match article with
  | 11 => [2, 3, 4].contains item
  | 12 => [5, 6, 7].contains item
  | 13 => [3, 6, 7].contains item
  | _ => false

def referredForAdministrativePenalty (article item : Nat)
    (atLeastCounty competentDepartment : Bool) : Bool :=
  listedViolation article item && atLeastCounty && competentDepartment

theorem articleTwelveSixRequiresCountyLevel (atLeastCounty competent : Bool) :
    referredForAdministrativePenalty 12 6 atLeastCounty competent =
      (atLeastCounty && competent) := rfl

example : referredForAdministrativePenalty 13 3 true true = true := by decide
example : referredForAdministrativePenalty 13 5 true true = false := by decide
example : referredForAdministrativePenalty 11 2 false true = false := by decide
```

</details>

### [昆明市残疾人保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a)

国家库快照版本 4028abcc61277793016127da52e2193a。

> 第四条　村（居）民委员会从事残疾人工作的专（兼）职工作人员的待遇不低于村（居）民委员会其他专(兼)职工作人员的待遇。

[第 4 条 · 村居民委员会工作人员待遇 · 查看 Lean 形式化](昆明市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居民委员会工作人员待遇。残疾人工作专兼职人员待遇不低于其他专兼职人员待遇。 -/
def meetsTreatmentFloor (disabilityWorkerTreatment otherWorkerTreatment : Nat) : Prop :=
  otherWorkerTreatment ≤ disabilityWorkerTreatment
theorem equalTreatmentMeetsFloor (amount : Nat) : meetsTreatmentFloor amount amount := Nat.le_refl amount
example : meetsTreatmentFloor 120 100 := by unfold meetsTreatmentFloor; decide
example : ¬ meetsTreatmentFloor 99 100 := by unfold meetsTreatmentFloor; decide
```

</details>

> 第十六条　残疾人参加城乡居民基本养老保险，市、县（市、区）人民政府按照最低参保缴费档次对个人缴费部分给予全额补助。
> 残疾人参加城乡居民基本医疗保险，市、县（市、区）人民政府对个人参保缴费部分给予全额补助。

[第 16 条 · 居民养老及医疗保险个人缴费补助 · 查看 Lean 形式化](昆明市残疾人保障条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民养老及医疗保险个人缴费补助。市和县级政府全额补助，养老保险按最低缴费档次，医疗保险按个人参保缴费额。 -/
inductive ResidentInsurance where
  | pension | medical
def requiredSubsidy (insurance : ResidentInsurance) (minTier personalContribution : Nat) : Nat :=
  match insurance with
  | .pension => minTier
  | .medical => personalContribution
theorem positivePensionFloorRequiresSubsidy (tier contribution : Nat) (positive : 0 < tier) :
    0 < requiredSubsidy .pension tier contribution := positive
example : requiredSubsidy .pension 100 200 = 100 := rfl
example : requiredSubsidy .medical 100 200 ≠ 100 := by unfold requiredSubsidy; decide
```

</details>

> 第二十三条　本条例自2016年1月1日之日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](昆明市残疾人保障条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自2016年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCommencement (date : Nat) : Bool := decide (20160101 ≤ date)
theorem commencementIncludesFirstDay : onOrAfterCommencement 20160101 = true := rfl
example : onOrAfterCommencement 20151231 = false := rfl
example : onOrAfterCommencement 20160102 = true := rfl
```

</details>

### [昆明市民办教育促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e)

国家库快照版本 4028abcc61277793016127e80767273e。

> 第三条　民办教育是教育事业的重要组成部分，民办学校与公办学校具有同等的法律地位。

[第 3 条 · 民办教育与民办学校法律地位 · 查看 Lean 形式化](昆明市民办教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民办教育与民办学校法律地位。民办教育属于教育事业的重要组成部分，民办和公办学校的法律地位同等。 -/
inductive SchoolType where
  | privateSchool | publicSchool
  deriving DecidableEq

inductive LegalStanding where
  | school | outsideSchoolComparison
  deriving DecidableEq

def legalStandingUnderArticle3 : Option SchoolType → LegalStanding
  | some .privateSchool | some .publicSchool => .school
  | none => .outsideSchoolComparison

def privateEducationRole : String := "教育事业的重要组成部分"

theorem privateAndPublicSchoolsHaveEqualLegalStanding :
    legalStandingUnderArticle3 (some .privateSchool) =
    legalStandingUnderArticle3 (some .publicSchool) := rfl

example : legalStandingUnderArticle3 (some .privateSchool) = .school := rfl
example : legalStandingUnderArticle3 none ≠ .school := by decide
```

</details>

### [昆明市消防条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e)

索引公布日 2019-08-07，施行日 2019-08-07。

> 第二十九条　在下列场所内禁止吸烟、使用明火、燃放烟花爆竹：
> （一）生产、储存、装卸易燃易爆危险品的场所；
> （二）存放可燃物品的仓库区、堆场；
> （三）销售可燃物品的商场；
> （四）具有火灾、爆炸危险的其他场所。

[第 29 条 · 行政禁令 · 查看 Lean 形式化](昆明市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政禁令。所列火灾风险场所不得吸烟明火或燃放。 -/
def fireRiskVenueConduct29 (listedFireRiskPlace smoking openFlame fireworks : Bool) : Bool := listedFireRiskPlace && (smoking || openFlame || fireworks)
theorem fireRiskVenueConduct29Positive : fireRiskVenueConduct29 true false false true = true := rfl
example : fireRiskVenueConduct29 true false false true = true := rfl
example : fireRiskVenueConduct29 false false false true = false := rfl
```

</details>

> 第三十七条　政府专职消防队参照国家综合性消防救援队的有关规定建立执勤、训练、工作、生活制度，保证执勤训练、灭火救援和其他任务的完成。

[第 37 条 · 组织工作制度 · 查看 Lean 形式化](昆明市消防条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织工作制度。政府专职消防队参照国家相关规定建立执勤训练及工作生活制度。 -/
def fullTimeFireServiceRules37 (governmentFullTimeFireTeam nationalReference dutyRules trainingRules workAndLifeRules : Bool) : Bool := governmentFullTimeFireTeam && nationalReference && dutyRules && trainingRules && workAndLifeRules
theorem fullTimeFireServiceRules37Positive : fullTimeFireServiceRules37 true true true true true = true := rfl
example : fullTimeFireServiceRules37 true true true true true = true := rfl
example : fullTimeFireServiceRules37 true true true false true = false := rfl
```

</details>

### [昆明市清水海保护条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8)

索引公布日 2026-09-30，施行日 2026-09-30。

> 第二条　本条例所称的清水海包括清水海水源保护区和清水海输水工程设施保护区。

[第 2 条 · 清水海的法规范围 · 查看 Lean 形式化](昆明市清水海保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清水海的法规范围。清水海包括水源保护区和输水工程设施保护区。 -/
def inQingshuihai (inWaterSourceArea inConveyanceProtectionArea : Bool) : Bool :=
  inWaterSourceArea || inConveyanceProtectionArea

theorem conveyanceFacilityInQingshuihai (waterSource : Bool) :
    inQingshuihai waterSource true = true := by simp [inQingshuihai]

example : inQingshuihai true false = true := by decide
example : inQingshuihai false false = false := by decide
```

</details>

> 第九条　清水海水源保护区总面积314.81平方公里，划分为一级饮用水源保护区（以下简称一级保护区）、二级饮用水源保护区（以下简称二级保护区），包括清水海水库、石桥河水库、板桥河水库、新田河水库、金钟山水库和塌鼻子龙潭径流区。

[第 9 条 · 清水海水源保护区面积、等级和地域列举 · 查看 Lean 形式化](昆明市清水海保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清水海水源保护区面积、等级和地域列举。保护区共314.81平方公里，分一级与二级，地域包括五处水库和塌鼻子龙潭径流区。 -/
inductive WaterSourceSite where
  | qingshuihai | shiqiaohe | banqiaohe | xintianhe | jinzhongshan | tabiziLongtanRunoff | other
  deriving DecidableEq

def waterAreaHundredthsKm2 : Nat := 31481

def recognizedWaterSourceDesignation (site : WaterSourceSite) (tier : Nat) : Bool :=
  decide (site ≠ .other) && (tier == 1 || tier == 2)

theorem tabiziCoveredAtSecondTier :
    recognizedWaterSourceDesignation .tabiziLongtanRunoff 2 = true := by decide

example : recognizedWaterSourceDesignation .shiqiaohe 1 = true := by decide
example : recognizedWaterSourceDesignation .jinzhongshan 3 = false := by decide
example : recognizedWaterSourceDesignation .other 1 = false := by decide
```

</details>

> 第十二条　清水海输水工程设施保护区划分为管理范围和保护范围。
> 清水海输水工程设施保护区的管理范围包括箱涵、渡槽、倒虹吸及隧洞的工程征地区域。
> 清水海输水工程设施保护区的保护范围包括箱涵、渡槽、倒虹吸及隧洞两侧水平外延50米以内的区域。

[第 12 条 · 输水工程设施管理范围及保护范围 · 查看 Lean 形式化](昆明市清水海保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输水工程设施管理范围及保护范围。箱涵、渡槽、倒虹吸及隧洞的工程征地区域属管理范围，设施两侧水平外延50米以内属保护范围。 -/
inductive ConveyanceFacility where
  | boxCulvert | aqueduct | invertedSiphon | tunnel | other
  deriving DecidableEq

def inManagementExtent (facility : ConveyanceFacility) (inAcquiredLand : Bool) : Bool :=
  decide (facility ≠ .other) && inAcquiredLand

def inProtectionExtent (facility : ConveyanceFacility) (sideDistanceCm : Nat) : Bool :=
  decide (facility ≠ .other) && decide (sideDistanceCm ≤ 5000)

theorem fiftyMetresWithinProtectionExtent (facility : ConveyanceFacility)
    (covered : facility ≠ .other) : inProtectionExtent facility 5000 = true := by
  simp [inProtectionExtent, covered]

example : inManagementExtent .aqueduct true = true := by decide
example : inManagementExtent .invertedSiphon false = false := by decide
example : inProtectionExtent .tunnel 5001 = false := by decide
```

</details>

### [昆明市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17)

索引公布日 2026-09-30，施行日 2026-09-30。

> 第一条　为了加强新时代爱国卫生工作，全面改善城乡人居环境，提高公民健康水平，根据《中华人民共和国基本医疗卫生与健康促进法》、《中华人民共和国传染病防治法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强新时代爱国卫生工作、改善城乡人居环境、提高公民健康水平 -/
def sanitationAims (strongerWork : Bool) (betterLivingEnvironment : Bool) (higherPublicHealth : Bool) : Bool := strongerWork && betterLivingEnvironment && higherPublicHealth

theorem sanitationAimsAll : sanitationAims true true true = true := by decide

example : sanitationAims false true true = false := by decide
example : sanitationAims true true true = true := by decide
```

</details>

> 第三条　爱国卫生工作坚持以人民健康为中心，由政府主导，实行部门协同、属地管理、社会参与，预防为主、群防群控，依法科学治理、全民共建共享的原则。

[第 3 条 · 工作原则 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。以人民健康为中心，纳入政府主导、部门协同、属地管理、社会参与、预防为主、群防群控、依法科学治理和全民共建共享 -/
def patrioticHealthPrinciples (publicHealth : Bool) (governmentLeadership : Bool) (agencyCoordination : Bool) (localAdministration : Bool) (publicParticipation : Bool) (prevention : Bool) (jointPrevention : Bool) (lawfulScientificGovernance : Bool) (sharedParticipation : Bool) : Bool := publicHealth && governmentLeadership && agencyCoordination && localAdministration && publicParticipation && prevention && jointPrevention && lawfulScientificGovernance && sharedParticipation

theorem patrioticHealthPrinciplesAll : patrioticHealthPrinciples true true true true true true true true true = true := by decide

example : patrioticHealthPrinciples false true true true true true true true true = false := by decide
example : patrioticHealthPrinciples true true true true true true true true true = true := by decide
```

</details>

> 第六条　每年四月的全国爱国卫生活动月，集中开展爱国卫生主题活动和主题宣传，普及爱国卫生知识。

[第 6 条 · 全国爱国卫生活动月 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全国爱国卫生活动月。每年四月集中开展主题活动、主题宣传和知识普及 -/
def intensiveSanitationActivityMonth (month : Nat) : Bool := month == 4

theorem aprilActivityMonth : intensiveSanitationActivityMonth 4 = true := by decide

example : intensiveSanitationActivityMonth 3 = false := by decide
example : intensiveSanitationActivityMonth 5 = false := by decide
```

</details>

> 第八条　市、县（市、区）爱国卫生运动委员会（以下简称爱卫会）由本级人民政府有关部门和相关单位组成，在本级人民政府领导下负责组织、统筹、协调、监督本行政区域的爱国卫生工作，组织动员单位和个人参加爱国卫生活动。
> 爱卫会办公室（以下简称爱卫办）是爱卫会的办事机构，应当配置专职的爱国卫生工作人员，承担本级爱卫会的日常工作。

[第 8 条 · 爱卫会与爱卫办职责 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱卫会与爱卫办职责。爱卫会负责组织、统筹、协调、监督和动员，爱卫办配专职工作人员并承担日常工作 -/
inductive HealthBody where
  | committee | office

inductive HealthDuty where
  | organize | plan | coordinate | supervise | mobilize | assignFullTimeStaff | dailyWork
  deriving DecidableEq

def healthDuties : HealthBody → List HealthDuty
  | .committee => [.organize, .plan, .coordinate, .supervise, .mobilize]
  | .office => [.assignFullTimeStaff, .dailyWork]

theorem committeeOfficeDuties :
    healthDuties .office = [.assignFullTimeStaff, .dailyWork] := rfl

example : HealthDuty.mobilize ∈ healthDuties .committee := by decide
example : HealthDuty.dailyWork ∉ healthDuties .committee := by decide
```

</details>

> 第十一条　市、县（市、区）卫生健康、发展改革、教育体育、科技、公安、财政、民政、人力资源社会保障、生态环境、住房城乡建设、交通运输、农业农村、林草、水务、商务、文化和旅游、广电、市场监管、应急管理、自然资源规划、城市管理、滇池管理、司法行政，工会、共青团、妇联、新闻媒体等有关部门和单位，应当在各自职责范围内做好爱国卫生工作。

[第 11 条 · 部门职责范围 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门职责范围。明列部门和相关单位在各自职责范围内承担工作 -/
def sanitationAgencyDuty (listedOrRelevant withinRemit : Bool) : Bool :=
  listedOrRelevant && withinRemit

theorem listedAgencyWithinRemit : sanitationAgencyDuty true true = true := rfl

example : sanitationAgencyDuty true false = false := by decide
example : sanitationAgencyDuty false true = false := by decide
```

</details>

> 第十三条　在发生公共卫生事件和自然灾害等突发事件时，各级爱卫会应当在本级人民政府领导下，加强组织和协调，动员单位和个人参与爱国卫生工作，落实联防联控、群防群治措施。

[第 13 条 · 突发事件中的组织协调 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发事件中的组织协调。在本级政府领导下加强组织协调，动员单位和个人，落实联防联控和群防群治 -/
def emergencyCoordination (governmentLeadership : Bool) (organization : Bool) (coordination : Bool) (mobilizeOrganizations : Bool) (mobilizeIndividuals : Bool) (jointResponse : Bool) (communityResponse : Bool) : Bool := governmentLeadership && organization && coordination && mobilizeOrganizations && mobilizeIndividuals && jointResponse && communityResponse

theorem emergencyCoordinationAll : emergencyCoordination true true true true true true true = true := by decide

example : emergencyCoordination false true true true true true true = false := by decide
example : emergencyCoordination true true true true true true true = true := by decide
```

</details>

> 第十七条　实施全民健康生活方式行动，建设健康社区、健康单位、健康家庭，开展以下健康教育和健康促进活动：
> （一）医疗卫生机构应当组织医务人员学习掌握健康科普知识，在诊疗过程中对患者开展健康教育；
> （二）教育体育主管部门应当按照国家和省有关要求开设健康教育课程，学校、幼儿园应当开展健康教育活动，普及健康知识，培养学生、幼儿健康的生活方式和行为习惯；
> （三）机关、企业事业单位、人民团体和社会组织应当对单位职工开展健康知识普及活动，培养职工自我保健能力，倡导对职工开展健康检查和健康指导；
> （四）广播电视、报刊、网站等各类媒体应当开展健康知识公益宣传，在传染病流行或者突发公共卫生事件期间，应当配合有关部门宣传健康知识、警示健康风险；
> （五）车站、机场、广场、公园、商场等人群集中的公共场所的经营者或者管理者应当结合实际情况，设置健康教育宣传栏或者其他宣传平台，普及健康知识。

[第 17 条 · 公共场所的健康教育宣传 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所的健康教育宣传。人员集中的公共场所可设置宣传栏或其他宣传平台 -/
def healthEducationPlatform (noticeBoard alternativePlatform : Bool) : Bool :=
  noticeBoard || alternativePlatform

theorem publicVenueEducationAlternatives :
    healthEducationPlatform true false = true ∧ healthEducationPlatform false true = true :=
  by decide

example : healthEducationPlatform false false = false := by decide
example : healthEducationPlatform true true = true := by decide
```

</details>

> 第十八条　学校、医疗机构、集贸市场、室内公共场所、公园、广场、车站（码头）、机场、旅游景区、高速公路服务区等公众场所应当配置数量足够、质量达标、使用方便、管理到位的洗手设施。

[第 18 条 · 公众场所洗手设施 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众场所洗手设施。设施须数量足够、质量达标、使用方便、管理到位 -/
def handwashingFacilities (enough : Bool) (meetsQuality : Bool) (convenient : Bool) (managed : Bool) : Bool := enough && meetsQuality && convenient && managed

theorem handwashingFacilitiesAll : handwashingFacilities true true true true = true := by decide

example : handwashingFacilities false true true true = false := by decide
example : handwashingFacilities true true true true = true := by decide
```

</details>

> 第二十六条　宾馆（旅馆、旅店）、洗浴、文化娱乐、美容美发等公共场所及其卫生设施应当科学实施清洁消毒，符合国家卫生标准。

[第 26 条 · 公共场所的国家卫生标准 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所的国家卫生标准。公共场所及其卫生设施须符合国家卫生标准 -/
def publicVenueStandards (venueCompliant facilitiesCompliant : Bool) : Bool :=
  venueCompliant && facilitiesCompliant

theorem venueAndFacilitiesStandard : publicVenueStandards true true = true := rfl

example : publicVenueStandards true false = false := by decide
example : publicVenueStandards false true = false := by decide
```

</details>

> 第二十七条　集贸市场应当制定和实施环境卫生、疫情防控、食品安全、野生动物及活禽交易监管、周边环境清理、标准化改造等管理措施，全面提升集贸市场环境卫生水平。

[第 27 条 · 集贸市场环境卫生管理 · 查看 Lean 形式化](昆明市爱国卫生工作条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集贸市场环境卫生管理。集贸市场须制定并实施环境卫生、周边环境清理和标准化改造等管理措施 -/
def marketMeasureProcess (adopted implemented : Bool) : Bool := adopted && implemented

theorem marketMeasuresAdoptedAndImplemented : marketMeasureProcess true true = true := rfl

example : marketMeasureProcess true false = false := by decide
example : marketMeasureProcess false true = false := by decide
```

</details>

### [昆明市特种行业和公共场所治安管理条例](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee)

索引公布日 2023-04-13，施行日 2023-05-01。

> 第九条　开锁服务业从业人员需经公安机关采集信息和治安培训。

[第 9 条 · 从业人员的信息采集和治安培训义务 · 查看 Lean 形式化](昆明市特种行业和公共场所治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从业人员的信息采集和治安培训义务。开锁服务业从业人员须经公安机关采集信息及治安培训 -/
def locksmithEmploymentAdministrativeRequirement (locksmithWorker informationCollectedByPolice publicSecurityTraining : Bool) : Bool :=
  locksmithWorker && informationCollectedByPolice && publicSecurityTraining

theorem locksmithEmploymentAdministrativeRequirementBoundary :
    locksmithEmploymentAdministrativeRequirement true true true = true ∧ locksmithEmploymentAdministrativeRequirement true true false = false := by decide

example : locksmithEmploymentAdministrativeRequirement true true true = true := by decide
example : locksmithEmploymentAdministrativeRequirement true true false = false := by decide
```

</details>

### [昆明市献血条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047)

索引公布日 2018-06-04，施行日 2018-09-01。

> 第一条　为了保证医疗临床用血的需要和安全，保障无偿献血工作健康发展，弘扬人道主义精神，根据《中华人民共和国献血法》以及相关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](昆明市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将保障无偿献血工作健康发展和弘扬人道主义列为目的 -/
def donationPolicyPurpose (supportVoluntaryDonation promoteHumanitarianism : Bool) : Bool :=
  supportVoluntaryDonation && promoteHumanitarianism

theorem donationPolicyPurposeRequiresSupportvoluntarydonation (supportVoluntaryDonation promoteHumanitarianism : Bool)
    (h : donationPolicyPurpose supportVoluntaryDonation promoteHumanitarianism = true) : supportVoluntaryDonation = true := by
  simp [donationPolicyPurpose, Bool.and_eq_true] at h
  exact h.1

example : donationPolicyPurpose true true = true := by decide
example : donationPolicyPurpose true false = false := by decide
```

</details>

> 第十一条　县（市、区）人民政府和开发（度假）区管委会负责组织实施献血计划。
> 未完成年度献血相关工作的单位和社区，不予推荐申报文明单位、文明社区评选。

[第 11 条 · 文明单位和文明社区推荐 · 查看 Lean 形式化](昆明市献血条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明单位和文明社区推荐。单位和社区未完成年度献血相关工作时不予推荐申报 -/
def nominationCompliance (annualWorkIncomplete nominationWithheld : Bool) : Bool :=
  !annualWorkIncomplete || nominationWithheld

theorem nominationComplianceWhenTriggered (nominationWithheld : Bool)
    (h : nominationCompliance true nominationWithheld = true) : nominationWithheld = true := by
  simpa [nominationCompliance] using h

example : nominationCompliance true true = true := by decide
example : nominationCompliance true false = false := by decide
example : nominationCompliance false false = true := by decide
```

</details>

> 第十四条　发生临床用血供应紧张、突发事件需要应急用血，或者因可预见的重大事件需要紧急备血时，卫生行政管理部门应当按照应急保障机制，启动应急预案。

[第 14 条 · 预案启动程序 · 查看 Lean 形式化](昆明市献血条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预案启动程序。可预见的重大事件需要紧急备血时启动应急预案 -/
def emergencyPlanCompliance (foreseeableEventRequiresReserve planActivated : Bool) : Bool :=
  !foreseeableEventRequiresReserve || planActivated

theorem emergencyPlanComplianceWhenTriggered (planActivated : Bool)
    (h : emergencyPlanCompliance true planActivated = true) : planActivated = true := by
  simpa [emergencyPlanCompliance] using h

example : emergencyPlanCompliance true true = true := by decide
example : emergencyPlanCompliance true false = false := by decide
example : emergencyPlanCompliance false false = true := by decide
```

</details>

> 第十七条　献血者献血后，由血站依法颁发《无偿献血证》。

[第 17 条 · 献血凭证 · 查看 Lean 形式化](昆明市献血条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血凭证。献血后由血站依法颁发无偿献血证 -/
def certificateCompliance (donationCompleted certificateIssuedByBloodCenter : Bool) : Bool :=
  !donationCompleted || certificateIssuedByBloodCenter

theorem certificateComplianceWhenTriggered (certificateIssuedByBloodCenter : Bool)
    (h : certificateCompliance true certificateIssuedByBloodCenter = true) : certificateIssuedByBloodCenter = true := by
  simpa [certificateCompliance] using h

example : certificateCompliance true true = true := by decide
example : certificateCompliance true false = false := by decide
example : certificateCompliance false false = true := by decide
```

</details>

> 第十九条　公民临床用血时，应当按照国家规定交付血液采集、储存、分离、检验等临床用血费用。
> 献血者及其配偶和直系亲属可以按照下列规定免交临床用血费用。全血每200毫升按1次计算，机采血小板每1个治疗单位按1次计算：
> （一）献血满5次的，本人终生免交临床用血费用；
> （二）献血不足5次的，自献血之日起5年内按照献血量的三倍本人免交临床用血费用；超过5年的，本人免交与献血量等量的临床用血费用；
> （三）献血者的配偶和直系亲属可以免交与献血量等量的临床用血费用。

[第 19 条 · 本人费用减免第一项 · 查看 Lean 形式化](昆明市献血条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本人费用减免第一项。献血满五次的本人享有终生减免 -/
def lifetimeExemption (donationCount : Nat) : Bool :=
  decide (5 ≤ donationCount)

theorem fewerThanFiveIneligible (donationCount : Nat)
    (h : donationCount < 5) : lifetimeExemption donationCount = false := by
  simp [lifetimeExemption, Nat.not_le.mpr h]

example : lifetimeExemption 5 = true := by decide
example : lifetimeExemption 4 = false := by decide
```

</details>

> 第二十三条　荣获国家无偿献血奉献奖的献血者和无偿献血志愿服务终身荣誉奖的志愿者，享受下列"三优四免一补"待遇：
> （一）同等条件下优先提供就业岗位，优先推荐就业，优先保障子女入托、入学；
> （二）免费游览政府投资主办的公园、旅游风景区等场所；免交公立医疗机构普通门诊诊查费，享受优先诊疗；享受每年一次由用血医疗机构提供的基本项目免费健康体检；免费乘坐城市轨道交通和公共汽车；
> （三）对符合条件的灵活就业人员给予相应社保补贴。

[第 23 条 · 公共交通待遇 · 查看 Lean 形式化](昆明市献血条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通待遇。获得该条所列荣誉的献血者或志愿者享受免费乘坐城市轨道交通和公共汽车待遇 -/
def transitBenefitCompliance (eligibleAwardRecipient freeUrbanTransitProvided : Bool) : Bool :=
  !eligibleAwardRecipient || freeUrbanTransitProvided

theorem transitBenefitComplianceWhenTriggered (freeUrbanTransitProvided : Bool)
    (h : transitBenefitCompliance true freeUrbanTransitProvided = true) : freeUrbanTransitProvided = true := by
  simpa [transitBenefitCompliance] using h

example : transitBenefitCompliance true true = true := by decide
example : transitBenefitCompliance true false = false := by decide
example : transitBenefitCompliance false false = true := by decide
```

</details>

> 第二十五条　市人民政府对未完成年度献血计划的县（市、区）人民政府、开发（度假）区管委会给予通报批评；对未按照本条例履行职责的相关部门和单位给予通报批评。

[第 25 条 · 年度计划通报批评 · 查看 Lean 形式化](昆明市献血条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度计划通报批评。相关政府或管委会未完成年度计划时市政府给予通报批评 -/
def annualPlanNotice (localAuthorityMissedAnnualPlan municipalCriticismIssued : Bool) : Bool :=
  !localAuthorityMissedAnnualPlan || municipalCriticismIssued

theorem annualPlanNoticeWhenTriggered (municipalCriticismIssued : Bool)
    (h : annualPlanNotice true municipalCriticismIssued = true) : municipalCriticismIssued = true := by
  simpa [annualPlanNotice] using h

example : annualPlanNotice true true = true := by decide
example : annualPlanNotice true false = false := by decide
example : annualPlanNotice false false = true := by decide
```

</details>

### [昆明市生猪屠宰管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136)

索引公布日 2024-12-09，施行日 2025-01-01。

> 第一条　为了加强生猪屠宰管理，保证生猪产品质量安全，保障人民身体健康，根据《中华人民共和国畜牧法》、《中华人民共和国动物防疫法》、《中华人民共和国食品安全法》、《生猪屠宰管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](昆明市生猪屠宰管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将加强屠宰管理与保障产品质量安全列为目的 -/
def slaughterPolicyPurpose (strengthenManagement protectProductSafety : Bool) : Bool :=
  strengthenManagement && protectProductSafety

theorem slaughterPolicyPurposeRequiresStrengthenmanagement (strengthenManagement protectProductSafety : Bool)
    (h : slaughterPolicyPurpose strengthenManagement protectProductSafety = true) : strengthenManagement = true := by
  simp [slaughterPolicyPurpose, Bool.and_eq_true] at h
  exact h.1

example : slaughterPolicyPurpose true true = true := by decide
example : slaughterPolicyPurpose true false = false := by decide
```

</details>

> 第八条　从事生猪屠宰、生猪产品生产经营的单位和个人，应当做好消毒、检测、隔离、无害化处理等动物防疫工作，承担动物防疫相关责任。

[第 8 条 · 动物防疫责任主体 · 查看 Lean 形式化](昆明市生猪屠宰管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 动物防疫责任主体。从事屠宰或者产品生产经营的单位与个人承担防疫相关责任 -/
def operatorDutyCompliance (engagesInCoveredBusiness assumesPreventionDuties : Bool) : Bool :=
  !engagesInCoveredBusiness || assumesPreventionDuties

theorem operatorDutyComplianceWhenTriggered (assumesPreventionDuties : Bool)
    (h : operatorDutyCompliance true assumesPreventionDuties = true) : assumesPreventionDuties = true := by
  simpa [operatorDutyCompliance] using h

example : operatorDutyCompliance true true = true := by decide
example : operatorDutyCompliance true false = false := by decide
example : operatorDutyCompliance false false = true := by decide
```

</details>

> 第十八条　生猪定点屠宰厂（场）屠宰生猪，应当遵守国家规定的操作规程、技术要求和生猪屠宰质量管理规范，并严格执行消毒技术规范。发生动物疫情时，应当按照国务院农业农村主管部门的规定，开展动物疫病检测，做好动物疫情排查和报告。

[第 18 条 · 疫情报告义务 · 查看 Lean 形式化](昆明市生猪屠宰管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫情报告义务。指定屠宰厂发生动物疫情时履行报告义务 -/
def outbreakReportCompliance (animalOutbreakOccurs reportMade : Bool) : Bool :=
  !animalOutbreakOccurs || reportMade

theorem outbreakReportComplianceWhenTriggered (reportMade : Bool)
    (h : outbreakReportCompliance true reportMade = true) : reportMade = true := by
  simpa [outbreakReportCompliance] using h

example : outbreakReportCompliance true true = true := by decide
example : outbreakReportCompliance true false = false := by decide
example : outbreakReportCompliance false false = true := by decide
```

</details>

> 第十九条　生猪定点屠宰厂（场）屠宰生猪应当符合操作规程和技术要求，严禁下列行为：
> （一）屠宰未经检疫或者经检疫不合格的生猪；
> （二）屠宰病死或者死因不明的生猪；
> （三）屠宰注水或者注入其他物质的生猪；
> （四）使用对人体有害的物质；
> （五）违反法律、法规、规章规定的其他行为。

[第 19 条 · 检疫手续 · 查看 Lean 形式化](昆明市生猪屠宰管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫手续。禁止屠宰未经检疫的生猪 -/
def inspectionPrerequisite (slaughtersPig inspectionCompleted : Bool) : Bool :=
  !slaughtersPig || inspectionCompleted

theorem inspectionPrerequisiteWhenTriggered (inspectionCompleted : Bool)
    (h : inspectionPrerequisite true inspectionCompleted = true) : inspectionCompleted = true := by
  simpa [inspectionPrerequisite] using h

example : inspectionPrerequisite true true = true := by decide
example : inspectionPrerequisite true false = false := by decide
example : inspectionPrerequisite false false = true := by decide
```

</details>

> 第二十一条　市、县（市、区）人民政府农业农村主管部门向依法设置的生猪定点屠宰厂（场）派驻官方兽医实施生猪屠宰检疫。检疫合格的，出具检疫证明、加施检疫标志，并在检疫证明、检疫标志上签字或者盖章，对检疫结论负责。
> 未经检疫或者经检疫不合格的生猪产品，不得出厂（场）。经检疫不合格的生猪及生猪产品，应当在市、县（市、区）人民政府农业农村主管部门的监督下，按照国家有关规定处理。
> 生猪定点屠宰厂（场）的兽医卫生检验人员，应当协助官方兽医实施检疫。

[第 21 条 · 检疫合格证明与标志 · 查看 Lean 形式化](昆明市生猪屠宰管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫合格证明与标志。检疫合格时出具证明并加施标志 -/
def successfulInspectionDocumentation (certificateIssued markApplied : Bool) : Bool :=
  certificateIssued && markApplied

theorem successfulInspectionDocumentationRequiresCertificateissued (certificateIssued markApplied : Bool)
    (h : successfulInspectionDocumentation certificateIssued markApplied = true) : certificateIssued = true := by
  simp [successfulInspectionDocumentation, Bool.and_eq_true] at h
  exact h.1

example : successfulInspectionDocumentation true true = true := by decide
example : successfulInspectionDocumentation true false = false := by decide
```

</details>

> 第二十四条　生猪定点屠宰厂（场）对其生产的生猪产品质量安全负责，发现其生产的生猪产品不符合食品安全标准、有证据证明可能危害人体健康、染疫或者疑似染疫的，应当立即停止屠宰，报告市、县（市、区）人民政府农业农村主管部门，通知销售者或者委托人，召回已经销售的生猪产品，并记录通知和召回情况。
> 生猪定点屠宰厂（场）应当对召回的生猪产品采取无害化处理等措施，防止其再次流入市场。

[第 24 条 · 召回通知和召回记录 · 查看 Lean 形式化](昆明市生猪屠宰管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 召回通知和召回记录。召回程序应记录通知和召回情况 -/
def recallRecords (notificationRecorded recallRecorded : Bool) : Bool :=
  notificationRecorded && recallRecorded

theorem recallRecordsRequiresNotificationrecorded (notificationRecorded recallRecorded : Bool)
    (h : recallRecords notificationRecorded recallRecorded = true) : notificationRecorded = true := by
  simp [recallRecords, Bool.and_eq_true] at h
  exact h.1

example : recallRecords true true = true := by decide
example : recallRecords true false = false := by decide
```

</details>

> 第三十条　生猪产品经营者储存生猪产品，应当保证生猪产品安全，定期对储存场所进行检查、清洁和消毒，确保储存环境的卫生安全。

[第 30 条 · 储存场所检查 · 查看 Lean 形式化](昆明市生猪屠宰管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 储存场所检查。经营者储存生猪产品时须定期检查储存场所 -/
def storageInspectionCompliance (operatorStoresPorkProducts premisesRegularlyInspected : Bool) : Bool :=
  !operatorStoresPorkProducts || premisesRegularlyInspected

theorem storageInspectionComplianceWhenTriggered (premisesRegularlyInspected : Bool)
    (h : storageInspectionCompliance true premisesRegularlyInspected = true) : premisesRegularlyInspected = true := by
  simpa [storageInspectionCompliance] using h

example : storageInspectionCompliance true true = true := by decide
example : storageInspectionCompliance true false = false := by decide
example : storageInspectionCompliance false false = true := by decide
```

</details>

> 第四十条　本条例所称生猪产品，是指生猪屠宰后未经加工的胴体、肉、脂、脏器、血液、骨、头、蹄、皮。

[第 40 条 · 生猪产品定义 · 查看 Lean 形式化](昆明市生猪屠宰管理条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生猪产品定义。生猪屠宰后未经加工的法定部位属于生猪产品 -/
def porkProductDefinition (listedPart unprocessedAfterSlaughter : Bool) : Bool :=
  listedPart && unprocessedAfterSlaughter

theorem porkProductDefinitionRequiresListedpart (listedPart unprocessedAfterSlaughter : Bool)
    (h : porkProductDefinition listedPart unprocessedAfterSlaughter = true) : listedPart = true := by
  simp [porkProductDefinition, Bool.and_eq_true] at h
  exact h.1

example : porkProductDefinition true true = true := by decide
example : porkProductDefinition true false = false := by decide
```

</details>

### [昆明市石寨山大遗址保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c)

索引公布日 2024-12-09，施行日 2025-05-01。

> 第三条　本条例所称石寨山大遗址，位于昆明市晋宁区行政区域内，由全国重点文物保护单位石寨山古墓群和河泊所遗址及其保护区划内相关历史文化遗存共同组成。

[第 3 条 · 大遗址的范围 · 查看 Lean 形式化](昆明市石寨山大遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大遗址的范围。古墓群、河泊所遗址和保护区划内相关遗存共同组成大遗址，位于晋宁区。 -/
inductive SiteComponent where
  | ancientTombs | hebosuo | relatedRemains
def isSiteComponent (inJinning : Bool) (component : SiteComponent) (withinBoundary : Bool) : Bool :=
  inJinning && (match component with
  | .ancientTombs | .hebosuo => true
  | .relatedRemains => withinBoundary)
theorem relatedRemainsOutsideBoundaryExcluded : isSiteComponent true .relatedRemains false = false := rfl
example : isSiteComponent true .hebosuo false = true := rfl
example : isSiteComponent false .ancientTombs true = false := rfl
```

</details>

> 第十三条　在石寨山大遗址保护范围内不得进行与文物保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行与文物保护无关的建设工程或者爆破、钻探、挖掘等作业的，应当依法报经批准，并保证文物安全。

[第 13 条 · 保护范围内无关建设工程的行政条件 · 查看 Lean 形式化](昆明市石寨山大遗址保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内无关建设工程的行政条件。与文物保护无关的工程原则上禁止，特殊情形须依法批准并保证文物安全。 -/
def meetsConstructionRule (inside unrelated special approved heritageSafe : Bool) : Bool :=
  !(inside && unrelated) || (special && approved && heritageSafe)
theorem exceptionRequiresApproval (special heritageSafe : Bool) :
    meetsConstructionRule true true special false heritageSafe = false := by cases special <;> rfl
example : meetsConstructionRule true true true true true = true := rfl
example : meetsConstructionRule true true true true false = false := rfl
```

</details>

### [昆明市石林风景名胜区保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c)

索引公布日 2026-09-30，施行日 2026-09-30。

> 第十三条　各级保护区和禁止相关活动区域的具体界线，由石林风景名胜区管理机构依据《石林风景名胜区总体规划》划定，并设立界桩（碑）。

[第 13 条 · 全文 · 查看 Lean 形式化](昆明市石林风景名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。各保护区与禁活动区由石林管理机构依据总体规划划定并设界标。 -/
def shilinBoundaryDuty13 (managementAgency protectionZone prohibitedActivityArea followsMasterPlan boundaryMarkers : Bool) : Bool := managementAgency && (protectionZone || prohibitedActivityArea) && followsMasterPlan && boundaryMarkers
theorem shilinBoundaryDuty13Positive : shilinBoundaryDuty13 true false true true true = true := rfl
example : shilinBoundaryDuty13 true false true true true = true := rfl
example : shilinBoundaryDuty13 true false true true false = false := rfl
```

</details>

### [昆明市社会医疗保险条例](https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945)

索引公布日 2022-04-14，施行日 2022-07-01。

> 第十条　本市医疗保险统筹区内职工基本医疗保险和城乡居民基本医疗保险的参保人员按照规定参加职工大额医疗费用补助和城乡居民大病保险，对参保人员发生的高额医疗费用，按照规定标准予以保障。

[第 10 条 · 补助和大病险的适用对象 · 查看 Lean 形式化](昆明市社会医疗保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补助和大病险的适用对象。统筹区内职工和城乡居民基本医保参保人依规定进入相应高额费用保障 -/
def highMedicalCostProtection (withinCoordinationArea employeePlan employeeHighCostSupport residentPlan residentSeriousIllnessInsurance meetsEligibilityRules : Bool) : Bool :=
  withinCoordinationArea && ((employeePlan && employeeHighCostSupport) || (residentPlan && residentSeriousIllnessInsurance)) && meetsEligibilityRules

theorem highMedicalCostProtectionBoundary :
    highMedicalCostProtection true true true true true true = true ∧ highMedicalCostProtection true true true true true false = false := by decide

example : highMedicalCostProtection true true true true true true = true := by decide
example : highMedicalCostProtection true true true true true false = false := by decide
```

</details>

> 第十一条　职工大额医疗费用补助费由用人单位和职工按照规定缴纳，灵活就业人员由个人按照规定自行缴纳。
> 城乡居民大病保险费从城乡居民基本医疗保险基金划拨，居民个人不缴费。

[第 11 条 · 城乡居民大病保险资金来源 · 查看 Lean 形式化](昆明市社会医疗保险条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡居民大病保险资金来源。城乡居民大病保险费由基本医保基金划拨而非居民个人缴费 -/
def residentSeriousIllnessNoPersonalContribution (residentSeriousIllnessInsurance basicInsuranceFundAllocation residentPersonalContribution : Bool) : Bool :=
  residentSeriousIllnessInsurance && basicInsuranceFundAllocation && !residentPersonalContribution

theorem residentSeriousIllnessNoPersonalContributionBoundary :
    residentSeriousIllnessNoPersonalContribution true true false = true ∧ residentSeriousIllnessNoPersonalContribution true true true = false := by decide

example : residentSeriousIllnessNoPersonalContribution true true false = true := by decide
example : residentSeriousIllnessNoPersonalContribution true true true = false := by decide
```

</details>

> 第十二条　昆明市职工基本医疗保险费和职工大额医疗费用补助缴费基数和费率、城乡居民基本医疗保险的个人缴费标准和政府补助标准，依据经济社会发展水平、社会医疗保险基金运行等情况按照有关规定适时作相应调整。

[第 12 条 · 缴费基数费率与补助标准调整依据 · 查看 Lean 形式化](昆明市社会医疗保险条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缴费基数费率与补助标准调整依据。条列缴费和补助标准根据经济社会发展及医保基金运行等依法适时调整 -/
def medicalPremiumAdjustmentBasis (coveredPremiumOrSubsidyStandard economicSocialAssessment fundOperationsAssessment statutoryAdjustment : Bool) : Bool :=
  coveredPremiumOrSubsidyStandard && economicSocialAssessment && fundOperationsAssessment && statutoryAdjustment

theorem medicalPremiumAdjustmentBasisBoundary :
    medicalPremiumAdjustmentBasis true true true true = true ∧ medicalPremiumAdjustmentBasis true true true false = false := by decide

example : medicalPremiumAdjustmentBasis true true true true = true := by decide
example : medicalPremiumAdjustmentBasis true true true false = false := by decide
```

</details>

> 第十五条　参保人可以按照规定转换不同险种，并享受相应医疗保险待遇，但是转换前已经缴纳的基本医疗保险费不予退还。

[第 15 条 · 险种转换前缴费不退还 · 查看 Lean 形式化](昆明市社会医疗保险条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 险种转换前缴费不退还。参保人按规定转换险种后，转换前已缴基本医保费不退 -/
def preConversionPremiumRefundProhibited (insuredPerson switchedInsurance basicPremiumPaidBeforeSwitch : Bool) : Bool :=
  insuredPerson && switchedInsurance && basicPremiumPaidBeforeSwitch

theorem preConversionPremiumRefundProhibitedBoundary :
    preConversionPremiumRefundProhibited true true true = true ∧ preConversionPremiumRefundProhibited true true false = false := by decide

example : preConversionPremiumRefundProhibited true true true = true := by decide
example : preConversionPremiumRefundProhibited true true false = false := by decide
```

</details>

> 第二十一条　社会医疗保险基金由用人单位和参保人员缴纳的医疗保险费、政府补助资金、社会捐助资金、滞纳金、利息以及其他资金构成。

[第 21 条 · 社会医疗保险基金构成 · 查看 Lean 形式化](昆明市社会医疗保险条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会医疗保险基金构成。基金包括保险缴费、政府补助、社会捐助、滞纳金、利息及其他资金 -/
def medicalFundSources (socialMedicalInsuranceFund premium governmentSubsidy donation lateFee interest otherFunding : Bool) : Bool :=
  socialMedicalInsuranceFund && (premium || governmentSubsidy || donation || lateFee || interest || otherFunding)

theorem medicalFundSourcesBoundary :
    medicalFundSources true true true true true true true = true ∧ medicalFundSources false true true true true true true = false := by decide

example : medicalFundSources true true true true true true true = true := by decide
example : medicalFundSources false true true true true true true = false := by decide
```

</details>

> 第四十六条　生育保险按照国家和省、市有关规定与职工基本医疗保险合并实施。

[第 46 条 · 生育保险合并实施 · 查看 Lean 形式化](昆明市社会医疗保险条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生育保险合并实施。依据国家省市有关规定将生育保险与职工基本医保合并实施 -/
def maternityInsuranceIntegration (maternityInsurance employeeBasicMedicalInsurance combinedImplementationUnderRules : Bool) : Bool :=
  maternityInsurance && employeeBasicMedicalInsurance && combinedImplementationUnderRules

theorem maternityInsuranceIntegrationBoundary :
    maternityInsuranceIntegration true true true = true ∧ maternityInsuranceIntegration true true false = false := by decide

example : maternityInsuranceIntegration true true true = true := by decide
example : maternityInsuranceIntegration true true false = false := by decide
```

</details>

### [昆明市科学技术进步与创新条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7)

索引公布日 2024-12-09，施行日 2025-01-01。

> 第十九条　探索赋予科学技术人员职务科技成果所有权或者长期使用权制度。支持科学技术研究开发机构、高等学校、医疗卫生机构、企业依法依规建立本单位科技成果转化管理及收益分配制度。

[第 19 条 · 第二句 · 查看 Lean 形式化](昆明市科学技术进步与创新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。支持所列机构依规建立成果转化管理与收益分配制度。 -/
def innovationTransferInstitutions19 (researchInstitute university healthcareInstitution business lawfulSystem transferManagement revenueDistribution : Bool) : Bool := (researchInstitute || university || healthcareInstitution || business) && lawfulSystem && transferManagement && revenueDistribution
theorem innovationTransferInstitutions19Positive : innovationTransferInstitutions19 false false false true true true true = true := rfl
example : innovationTransferInstitutions19 false false false true true true true = true := rfl
example : innovationTransferInstitutions19 false false false true false true true = false := rfl
```

</details>

> 第四十六条　利用财政性资金设立的科学技术研究开发机构、高等学校和企业，在推进科技管理改革、开展科学技术研究开发、实施科技成果转化活动过程中，相关负责人锐意创新探索，出现决策失误、偏差，但尽到合理注意义务和监督管理职责，未牟取非法利益的，依法免除其决策责任。

[第 46 条 · 全文 · 查看 Lean 形式化](昆明市科学技术进步与创新条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。财政资金设立主体的负责人创新决策失误但尽注意监察义务且无非法利益，依法免责。 -/
def researchDecisionExemption46 (publiclyFundedInstitution coveredInnovationActivity responsiblePerson mistakeOrDeviation reasonableCare oversightPerformed illegalBenefit : Bool) : Bool := publiclyFundedInstitution && coveredInnovationActivity && responsiblePerson && mistakeOrDeviation && reasonableCare && oversightPerformed && !illegalBenefit
theorem researchDecisionExemption46Positive : researchDecisionExemption46 true true true true true true false = true := rfl
example : researchDecisionExemption46 true true true true true true false = true := rfl
example : researchDecisionExemption46 true true true true true true true = false := rfl
```

</details>

### [昆明滇池国家旅游度假区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873)

国家库快照版本 4028abcc61277793016127c799ab0873。

> 第二条　度假区是经国务院批准设立，以发展旅游、度假及其相关产业为主的特定区域。

[第 2 条 · 度假区的设立和主要产业 · 查看 Lean 形式化](昆明滇池国家旅游度假区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 度假区的设立和主要产业。度假区经国务院批准设立，以旅游、度假及相关产业为主。 -/
def designatedResort (stateCouncilApproval relevantIndustriesPredominate : Bool) : Bool :=
  stateCouncilApproval && relevantIndustriesPredominate

theorem stateCouncilApprovalRequired (industries : Bool) :
    designatedResort false industries = false := rfl

example : designatedResort true true = true := by decide
example : designatedResort true false = false := by decide
```

</details>

> 第三条　本条例适用于度假区内从事与本条例相关活动的单位和个人。

[第 3 条 · 度假区条例的适用主体和活动 · 查看 Lean 形式化](昆明滇池国家旅游度假区条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 度假区条例的适用主体和活动。在度假区内从事与条例相关活动的单位和个人适用本条例。 -/
inductive Actor where
  | unit | individual

def resortOrdinanceApplies (actor : Actor) (inside relevantActivity : Bool) : Bool :=
  match actor with
  | .unit => inside && relevantActivity
  | .individual => inside && relevantActivity

theorem activityOutsideResortExcluded (actor : Actor) (relevant : Bool) :
    resortOrdinanceApplies actor false relevant = false := by cases actor <;> rfl

example : resortOrdinanceApplies .unit true true = true := by decide
example : resortOrdinanceApplies .individual true true = true := by decide
example : resortOrdinanceApplies .individual true false = false := by decide
```

</details>

### [昆明经济技术开发区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da)

国家库快照版本 4028abcc612777930161282f604d72da。

> 第二条　经开区是经国务院批准设立的国家级开发区；是以发展信息产业、高新技术产业、出口加工业、现代制造业、现代服务业为主的多功能综合工业园区；是合理规划产业布局、发展循环经济、吸引外来投资的特定区域；是管理体制改革和制度创新的试验示范区。

[第 2 条 · 开发区的批准与主要产业定位 · 查看 Lean 形式化](昆明经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区的批准与主要产业定位。经开区属于国务院批准设立的国家级开发区，列举五类主要发展产业。 -/
inductive Industry where
  | information | highTechnology | exportProcessing | modernManufacturing | modernServices | other
  deriving DecidableEq

def kunmingZoneClassification : String × String := ("国务院", "国家级开发区")

def primaryIndustry : Industry → Bool
  | .information | .highTechnology | .exportProcessing | .modernManufacturing | .modernServices => true
  | .other => false

theorem modernServicesArePrimary : primaryIndustry .modernServices = true := rfl

example : kunmingZoneClassification = ("国务院", "国家级开发区") := rfl
example : primaryIndustry .other = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [昆明市中小学幼儿园场地校舍建设保护条例](原文/昆明市中小学幼儿园场地校舍建设保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](昆明市中小学幼儿园场地校舍建设保护条例.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L36) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 规划方案核对](条文补录1401.lean#L13) · [第 7 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 10 条 · 组织实施主体](条文补录2201.lean#L12) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 前置时点下的禁令记录](条文补录12301.lean#L13) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 禁止](行为规范001.lean#L94) · [第 19 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L98) · [第 22 条 · 责令改正主体](条文补录2201.lean#L25) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 24 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 25 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 26 条 · 限期指令核对](条文补录2601.lean#L12) · [第 27 条 · 限期指令核对](条文补录2601.lean#L26) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L14) |
| [昆明市人民代表大会议事规则](原文/昆明市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c) | 79 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 5 条 · 义务](行为规范001.lean#L23) · [第 6 条 · 决定审批主体](条文补录2201.lean#L51) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 8 条 · 比例下限](条文补录101.lean#L50) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L46) · [第 10 条 · 听取职责核对](条文补录2801.lean#L65) · [第 11 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 15 条 · 按项核对审议与决定事项](条文补录9301.lean#L63) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 17 条 · 过半数](条文补录101.lean#L63) · [第 18 条 · 按项核对审议与决定事项](条文补录9301.lean#L80) · [第 19 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 20 条 · 报告报送要求](条文补录2401.lean#L76) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 22 条 · 机关与会议行为对应](条文补录29201.lean#L26) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 24 条 · 按时办理](条文补录1201.lean#L26) · [第 25 条 · 条件义务](条文补录401.lean#L54) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 27 条 · 决定审批主体](条文补录2201.lean#L64) · [第 28 条 · 期间履责分支核对](条文补录3701.lean#L68) · [第 29 条 · 办理程度核对](条文补录2501.lean#L26) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 31 条 · 并列行为核对](条文补录2301.lean#L40) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 34 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 39 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 40 条 · 可选行为记录](条文补录9901.lean#L50) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [42](昆明市人民代表大会议事规则.lean#L11) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 46 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 47 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 49 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 50 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 51 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 52 条 · 决定审批主体](条文补录2201.lean#L77) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 54 条 · 数量下限](条文补录101.lean#L78) · [第 55 条 · 如实提供](条文补录1201.lean#L39) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 57 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 58 条 · 组织实施主体](条文补录2201.lean#L90) · [第 59 条 · 阶段义务](条文补录501.lean#L41) · [第 60 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 61 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 62 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 64 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 65 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 66 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 67 条 · 条件义务](条文补录401.lean#L67) · [第 68 条 · 可选行为记录](条文补录9901.lean#L69) · [第 69 条 · 主体许可行为](条文补录901.lean#L25) · [第 70 条 · 条件义务](条文补录401.lean#L80) · [第 71 条 · 义务](行为规范001.lean#L27) · [第 72 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 73 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 74 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 75 条 · 过半数](条文补录101.lean#L89) · [第 76 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 77 条 · 公告发布主体](条文补录2201.lean#L103) · [第 78 条 · 及时办理](条文补录1201.lean#L52) · [第 79 条 · 何时开始施行](条文补录14201.lean#L79) |
| [昆明市人民防空工程管理条例](原文/昆明市人民防空工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf) | 27 | [1](昆明市人民防空工程管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [4](昆明市人民防空工程管理条例.lean#L27) · [5](昆明市人民防空工程管理条例.lean#L43) · [6](昆明市人民防空工程管理条例.lean#L212) · [第 7 条 · 条件禁止](条文补录401.lean#L93) · [8](昆明市人民防空工程管理条例.lean#L60) · [9](昆明市人民防空工程管理条例.lean#L80) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L65) · [11](昆明市人民防空工程管理条例.lean#L98) · [12](昆明市人民防空工程管理条例.lean#L114) · [第 13 条 · 条件许可行为](条文补录901.lean#L38) · [第 14 条 · 分项义务](条文补录301.lean#L69) · [第 15 条 · 义务](行为规范001.lean#L191) · [第 16 条 · 义务](行为规范001.lean#L195) · [第 17 条 · 及时办理](条文补录1201.lean#L78) · [18](昆明市人民防空工程管理条例.lean#L223) · [第 19 条 · 义务与禁止](条文补录601.lean#L27) · [20](昆明市人民防空工程管理条例.lean#L130) · [21](昆明市人民防空工程管理条例.lean#L146) · [22](昆明市人民防空工程管理条例.lean#L165) · [23](昆明市人民防空工程管理条例.lean#L181) · [第 24 条 · 禁止](行为规范001.lean#L199) · [第 25 条 · 法律法规转致](条文补录1001.lean#L39) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 27 条 · 何时开始施行](条文补录001.lean#L45) |
| [昆明市公共汽车客运条例](原文/昆明市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L206) · [第 9 条 · 义务](行为规范001.lean#L210) · [第 10 条 · 加强工作](条文补录1701.lean#L25) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 依规办理核对](条文补录3801.lean#L26) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 17 条 · 全部条件](条文补录001.lean#L58) · [第 18 条 · 全部条件](条文补录001.lean#L78) · [第 19 条 · 日数余量](条文补录001.lean#L96) · [第 20 条 · 阶段义务](条文补录501.lean#L80) · [第 21 条 · 条件义务](条文补录401.lean#L106) · [第 22 条 · 必经手续要求](条文补录3501.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L214) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 28 条 · 分项义务](条文补录301.lean#L89) · [第 29 条 · 分项义务](条文补录301.lean#L111) · [第 30 条 · 分项义务](条文补录301.lean#L131) · [第 31 条 · 分项义务](条文补录301.lean#L153) · [第 32 条 · 义务](行为规范001.lean#L218) · [第 33 条 · 期限余量](数值规则.lean#L41) · [第 34 条 · 义务](行为规范001.lean#L222) · [第 35 条 · 职责分工事项](条文补录801.lean#L41) · [第 36 条 · 加强工作](条文补录1701.lean#L38) · [第 37 条 · 义务](行为规范001.lean#L226) · [第 38 条 · 义务](行为规范001.lean#L230) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 40 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 41 条 · 并列分句核对禁止与禁止](条文补录16501.lean#L12) · [第 42 条 · 义务](行为规范001.lean#L234) · [第 43 条 · 任一情形](条文补录001.lean#L109) · [第 44 条 · 罚款区间](条文补录001.lean#L127) · [第 45 条 · 罚款区间](条文补录001.lean#L140) · [第 46 条 · 任一情形](条文补录001.lean#L153) · [47](昆明市公共汽车客运条例.lean#L11) · [第 48 条 · 任一情形](条文补录001.lean#L170) · [第 49 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 51 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 52 条 · 何时开始施行](条文补录14201.lean#L96) |
| [昆明市养犬管理条例](原文/昆明市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 6 条 · 义务](行为规范001.lean#L248) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [8](昆明市养犬管理条例.lean#L11) · [第 9 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 10 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L29) · [第 11 条 · 直接负责事项](条文补录801.lean#L86) · [第 12 条 · 直接负责事项](条文补录801.lean#L101) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [14](昆明市养犬管理条例.lean#L31) · [第 15 条 · 分项义务](条文补录301.lean#L176) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L196) · [第 22 条 · 分项义务](条文补录301.lean#L215) · [第 23 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 24 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [26](昆明市养犬管理条例.lean#L45) · [第 27 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 28 条 · 罚款区间](条文补录001.lean#L225) · [第 29 条 · 限期指令核对](条文补录2601.lean#L54) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 33 条 · 罚款区间](数值规则.lean#L68) · [第 34 条 · 罚款区间](条文补录001.lean#L238) · [第 35 条 · 罚款区间](条文补录001.lean#L253) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 37 条 · 罚款区间](条文补录001.lean#L268) · [第 38 条 · 罚款区间](条文补录001.lean#L282) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 40 条 · 何时开始施行](条文补录14401.lean#L14) |
| [昆明市养老服务促进条例](原文/昆明市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L236) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L255) · [第 9 条 · 义务](行为规范001.lean#L259) · [第 10 条 · 阶段义务](条文补录501.lean#L93) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 12 条 · 支持职责核对](条文补录2801.lean#L91) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 14 条 · 条件义务](条文补录401.lean#L132) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 22 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 25 条 · 义务](行为规范001.lean#L263) · [第 26 条 · 义务](行为规范001.lean#L267) · [27](昆明市养老服务促进条例.lean#L11) · [第 28 条 · 督促职责核对](条文补录2801.lean#L104) · [第 29 条 · 制定文件](条文补录1601.lean#L103) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 31 条 · 义务](行为规范001.lean#L271) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 34 条 · 并列依据核对](条文补录2301.lean#L54) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 36 条 · 义务](行为规范001.lean#L275) · [第 37 条 · 会同办理](条文补录1201.lean#L91) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 41 条 · 并列两项任务](条文补录1101.lean#L13) · [第 42 条 · 工作措施与目标分列核对](条文补录15001.lean#L12) · [第 43 条 · 鼓励事项](条文补录1501.lean#L68) · [第 44 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 45 条 · 并列义务](条文补录401.lean#L145) · [第 46 条 · 期限余量](数值规则.lean#L81) · [第 47 条 · 义务与禁止](条文补录601.lean#L53) · [第 48 条 · 义务](行为规范001.lean#L279) · [第 49 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 50 条 · 并列义务](条文补录401.lean#L158) · [第 51 条 · 义务](行为规范001.lean#L283) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 53 条 · 限期指令核对](条文补录2601.lean#L68) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 56 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 57 条 · 何时开始施行](条文补录001.lean#L295) |
| [昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例](原文/昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4) | 16 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [2](昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 分项义务](条文补录301.lean#L273) · [第 5 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 6 条 · 禁止行为与对象同案核对](条文补录7601.lean#L124) · [第 7 条 · 数量下限](条文补录101.lean#L116) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 10 条 · 如实提供](条文补录1201.lean#L104) · [第 11 条 · 条件义务](条文补录401.lean#L171) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 13 条 · 周期办理](条文补录1201.lean#L117) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 16 条 · 何时开始施行](条文补录14201.lean#L138) |
| [昆明市发展规划条例](原文/昆明市发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 8 条 · 清单义务适用](条文补录2001.lean#L27) · [9](昆明市发展规划条例.lean#L11) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 11 条 · 组织实施主体](条文补录2201.lean#L116) · [第 12 条 · 分项义务](条文补录301.lean#L319) · [第 13 条 · 范围含有明示项目](条文补录21201.lean#L34) · [第 14 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 15 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 17 条 · 组织职责核对](条文补录2801.lean#L143) · [第 18 条 · 制定编制主体](条文补录2201.lean#L129) · [第 19 条 · 工作日数余量](条文补录001.lean#L416) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 21 条 · 期限余量](数值规则.lean#L121) · [第 22 条 · 组织实施主体](条文补录2201.lean#L142) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 并列行为核对](条文补录2301.lean#L82) · [第 26 条 · 任一情形](条文补录001.lean#L433) · [第 27 条 · 阶段义务](条文补录501.lean#L106) · [第 28 条 · 责令事项核对](条文补录2601.lean#L82) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 31 条 · 何时开始施行](条文补录14201.lean#L169) |
| [昆明市地下水保护条例](原文/昆明市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L337) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 并列两项任务](条文补录1101.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L309) · [第 8 条 · 社会公开](条文补录1201.lean#L156) · [第 9 条 · 公示公开要求](条文补录2401.lean#L89) · [第 10 条 · 会同办理](条文补录1201.lean#L169) · [第 11 条 · 适应关系核对](条文补录2701.lean#L77) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 15 条 · 法律行政法规转致](条文补录1001.lean#L182) · [第 16 条 · 规划方案核对](条文补录1401.lean#L65) · [第 17 条 · 工作日数余量](条文补录001.lean#L451) · [第 18 条 · 立即办理](条文补录1201.lean#L182) · [第 19 条 · 义务](行为规范001.lean#L313) · [第 20 条 · 并列行为核对](条文补录2301.lean#L96) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 23 条 · 加强工作](条文补录1701.lean#L77) · [第 24 条 · 义务](行为规范001.lean#L317) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [27](昆明市地下水保护条例.lean#L11) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 29 条 · 禁止行为](条文补录001.lean#L466) · [第 30 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 31 条 · 加强工作](条文补录1701.lean#L90) · [第 32 条 · 明示途径核对](条文补录2701.lean#L103) · [第 33 条 · 周期办理](条文补录1201.lean#L195) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 35 条 · 禁止](行为规范001.lean#L321) · [第 36 条 · 开展活动](条文补录1701.lean#L103) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 38 条 · 罚款区间](条文补录001.lean#L483) · [第 39 条 · 法律法规转致](条文补录1001.lean#L208) · [40](施行日期.lean#L1) |
| [昆明市城市市容和环境卫生管理条例](原文/昆明市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7) | 46 | [1](昆明市城市市容和环境卫生管理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](昆明市城市市容和环境卫生管理条例.lean#L23) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L184) · [第 11 条 · 分句条件义务](条文补录601.lean#L157) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 13 条 · 罚款区间](条文补录001.lean#L752) · [14](昆明市城市市容和环境卫生管理条例.lean#L35) · [第 15 条 · 罚款区间](数值规则.lean#L174) · [第 16 条 · 罚款区间](条文补录001.lean#L768) · [第 17 条 · 罚款区间](条文补录001.lean#L782) · [第 18 条 · 罚款区间](条文补录001.lean#L796) · [第 19 条 · 罚款区间](条文补录001.lean#L811) · [第 20 条 · 罚款区间](条文补录001.lean#L827) · [第 21 条 · 罚款区间](条文补录001.lean#L841) · [第 22 条 · 罚款区间](条文补录001.lean#L858) · [第 23 条 · 罚款区间](条文补录001.lean#L874) · [第 24 条 · 罚款区间](条文补录001.lean#L889) · [25](昆明市城市市容和环境卫生管理条例.lean#L50) · [第 26 条 · 义务](行为规范001.lean#L401) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 29 条 · 罚款区间](条文补录001.lean#L908) · [第 30 条 · 罚款区间](条文补录001.lean#L922) · [第 31 条 · 罚款区间](条文补录001.lean#L936) · [第 32 条 · 罚款区间](条文补录001.lean#L951) · [第 33 条 · 及时办理](条文补录1201.lean#L286) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 35 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 36 条 · 阶段义务](条文补录501.lean#L197) · [第 37 条 · 义务](行为规范001.lean#L405) · [第 38 条 · 办理管理主体](条文补录2201.lean#L220) · [第 39 条 · 普遍禁止](条文补录701.lean#L79) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L299) · [41](昆明市城市市容和环境卫生管理条例.lean#L89) · [第 42 条 · 行动合法性核对](条文补录2501.lean#L52) · [43](昆明市城市市容和环境卫生管理条例.lean#L102) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L273) · [45](昆明市城市市容和环境卫生管理条例.lean#L118) · [第 46 条 · 何时开始施行](条文补录14201.lean#L225) |
| [昆明市城市节约用水管理条例](原文/昆明市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 职责分工事项](条文补录801.lean#L251) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 6 条 · 义务](行为规范001.lean#L435) · [第 7 条 · 列举条件择一核对](条文补录4201.lean#L25) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 11 条 · 义务](行为规范001.lean#L439) · [第 12 条 · 条件义务](条文补录401.lean#L405) · [第 13 条 · 并列原则核对](条文补录1401.lean#L130) · [第 14 条 · 可选办理方式](条文补录3101.lean#L96) · [第 15 条 · 制定编制主体](条文补录2201.lean#L233) · [16](昆明市城市节约用水管理条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L443) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L173) · [第 20 条 · 报告报送要求](条文补录2401.lean#L115) · [第 21 条 · 制定文件](条文补录1601.lean#L298) · [第 22 条 · 期限余量](数值规则.lean#L202) · [第 23 条 · 阶段义务](条文补录501.lean#L249) · [第 24 条 · 义务](行为规范001.lean#L447) · [第 25 条 · 义务](行为规范001.lean#L451) · [第 26 条 · 义务](行为规范001.lean#L455) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 28 条 · 立即办理](条文补录1201.lean#L325) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 30 条 · 并列行为核对](条文补录2301.lean#L124) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L166) · [32](昆明市城市节约用水管理条例.lean#L24) · [第 33 条 · 义务](行为规范001.lean#L459) · [第 34 条 · 可选行为及其限定核对](条文补录7601.lean#L204) · [第 35 条 · 列举条件择一核对](条文补录4201.lean#L39) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 37 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 38 条 · 阶段义务](条文补录501.lean#L262) · [39](昆明市城市节约用水管理条例.lean#L40) · [第 40 条 · 鼓励事项](条文补录1501.lean#L110) · [第 41 条 · 制定编制主体](条文补录2201.lean#L246) · [第 42 条 · 提前量](条文补录101.lean#L184) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 44 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 46 条 · 任一情形](条文补录001.lean#L993) · [第 47 条 · 任一情形](条文补录001.lean#L1013) · [第 48 条 · 任一情形](条文补录001.lean#L1030) · [第 49 条 · 罚款区间](条文补录001.lean#L1045) · [第 50 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 51 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 52 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 54 条 · 何时开始施行](条文补录14201.lean#L253) |
| [昆明市城镇绿化条例](原文/昆明市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 主体权利行使](条文补录901.lean#L116) · [第 7 条 · 可选办理方式](条文补录3101.lean#L110) · [8](昆明市城镇绿化条例.lean#L11) · [第 9 条 · 明确事项核对](条文补录3001.lean#L64) · [第 10 条 · 条件义务](条文补录401.lean#L509) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 14 条 · 标准规范核对](条文补录1401.lean#L169) · [第 15 条 · 数量下限](条文补录101.lean#L223) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 19 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [20](昆明市城镇绿化条例.lean#L22) · [第 21 条 · 加强工作](条文补录1701.lean#L129) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 25 条 · 直接负责事项](条文补录801.lean#L281) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 28 条 · 义务](行为规范001.lean#L575) · [第 29 条 · 禁止](行为规范001.lean#L579) · [第 30 条 · 决定审批主体](条文补录2201.lean#L298) · [第 31 条 · 条件义务](条文补录401.lean#L522) · [第 32 条 · 条件义务](条文补录401.lean#L535) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 35 条 · 禁止行为](条文补录001.lean#L1347) · [第 36 条 · 条件义务](条文补录401.lean#L548) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 39 条 · 禁止](行为规范001.lean#L583) · [第 40 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 41 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 42 条 · 限期指令核对](条文补录2601.lean#L96) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 44 条 · 罚款区间](数值规则.lean#L259) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L390) · [第 47 条 · 何时开始施行](条文补录14201.lean#L309) |
| [昆明市学校食品安全管理条例](原文/昆明市学校食品安全管理条例.md) | [法源](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=104270) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L36) · [第 2 条 · 地域和事项](条文补录48101.lean#L64) · [第 3 条 · 多项原则分项复核](条文补录48101.lean#L90) · [第 4 条 · 明示公共机构与工作事项核对](条文补录48101.lean#L114) · [第 5 条 · 明示公共机构与工作事项核对](条文补录48101.lean#L132) · [第 6 条 · 建立与健全事项](条文补录48101.lean#L161) · [第 7 条 · 同一记录办理事项核对](条文补录48101.lean#L210) · [第 8 条 · 并列行为核对](条文补录48101.lean#L253) · [第 9 条 · 建立或设立事项](条文补录48101.lean#L292) · [第 10 条 · 及时办理](条文补录48101.lean#L317) · [第 11 条 · 条款中的公民权益与法定事项](条文补录48101.lean#L349) · [第 12 条 · 正向行为及其限定核对](条文补录48101.lean#L377) · [第 13 条 · 建立与健全事项](条文补录48101.lean#L174) · [第 14 条 · 鼓励事项](条文补录48101.lean#L436) · [第 15 条 · 直接禁止行为](条文补录48101.lean#L476) · [第 16 条 · 并列行为核对](条文补录48101.lean#L267) · [第 17 条 · 条件下的两项义务](条文补录48101.lean#L515) · [第 18 条 · 建立与健全事项](条文补录48101.lean#L187) · [第 19 条 · 同一记录办理事项核对](条文补录48101.lean#L226) · [第 20 条 · 及时办理](条文补录48101.lean#L330) · [第 21 条 · 数量下限](条文补录48101.lean#L540) · [第 22 条 · 并列两项任务](条文补录48101.lean#L564) · [第 23 条 · 正向行为及其限定核对](条文补录48101.lean#L393) · [第 24 条 · 两项义务分句核对](条文补录48101.lean#L601) · [第 25 条 · 义务中的两项关联记录](条文补录48101.lean#L629) · [第 26 条 · 前件合读与履行义务](条文补录48101.lean#L656) · [第 27 条 · 分项核对（采购使用禁令）](条文补录48101.lean#L680) · [第 28 条 · 根据实际情况办理](条文补录48101.lean#L714) · [29](昆明市学校食品安全管理条例.lean#L14) · [第 30 条 · 规定要求核对](条文补录48101.lean#L739) · [第 31 条 · 并列两项任务](条文补录48101.lean#L577) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录48101.lean#L763) · [第 33 条 · 并列三项任务](条文补录48101.lean#L793) · [第 34 条 · 鼓励事项](条文补录48101.lean#L450) · [第 35 条 · 组织活动](条文补录48101.lean#L817) · [第 36 条 · 直接禁止行为](条文补录48101.lean#L489) · [第 37 条 · 纳入或列入事项](条文补录48101.lean#L841) · [第 38 条 · 正向行为及其限定核对](条文补录48101.lean#L409) · [第 39 条 · 明示承办与办理环节](条文补录48101.lean#L863) · [第 40 条 · 刑事责任分支](条文补录48101.lean#L891) · [第 41 条 · 法律法规转致](条文补录48101.lean#L916) · [第 42 条 · 何时开始施行](条文补录48101.lean#L941) |
| [昆明市工资支付条例](原文/昆明市工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 6 条 · 义务](行为规范001.lean#L686) · [第 7 条 · 列举前两项分别核对](条文补录6101.lean#L147) · [第 8 条 · 按时办理](条文补录1201.lean#L429) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 10 条 · 义务](行为规范001.lean#L690) · [第 11 条 · 条件义务](条文补录401.lean#L665) · [第 12 条 · 并列行为核对](条文补录2301.lean#L166) · [第 13 条 · 期限余量](数值规则.lean#L317) · [第 14 条 · 可选行为记录](条文补录9901.lean#L88) · [第 15 条 · 条件义务](条文补录401.lean#L678) · [第 16 条 · 任一情形](条文补录001.lean#L1647) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 18 条 · 条件义务](条文补录401.lean#L691) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 21 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 22 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 23 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [25](昆明市工资支付条例.lean#L11) · [第 26 条 · 数量上限](条文补录101.lean#L246) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L442) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 29 条 · 说明与告知内容核对](条文补录3001.lean#L77) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 33 条 · 并列两项任务](条文补录1101.lean#L78) · [第 34 条 · 选项和义务分句分别核对](条文补录10301.lean#L60) · [第 35 条 · 条件义务](条文补录401.lean#L704) · [第 36 条 · 任一情形](条文补录001.lean#L1664) · [第 37 条 · 条件许可行为](条文补录901.lean#L155) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 39 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 40 条 · 条件义务](条文补录401.lean#L717) · [第 41 条 · 罚款区间](条文补录001.lean#L1683) · [第 42 条 · 罚款区间](条文补录001.lean#L1702) · [第 43 条 · 罚款区间](条文补录001.lean#L1720) · [第 44 条 · 罚款区间](条文补录001.lean#L1733) · [第 45 条 · 限期指令核对](条文补录2601.lean#L124) · [第 46 条 · 罚款区间](条文补录001.lean#L1746) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 48 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 49 条 · 何时开始施行](条文补录14201.lean#L379) |
| [昆明市建设区域性国际中心城市促进条例](原文/昆明市建设区域性国际中心城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [3](昆明市建设区域性国际中心城市促进条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 5 条 · 义务](行为规范001.lean#L34) · [第 6 条 · 层级履行核对](条文补录4701.lean#L103) · [第 7 条 · 统筹职责核对](条文补录2801.lean#L260) · [第 8 条 · 推进职责核对](条文补录2801.lean#L273) · [第 9 条 · 推进职责核对](条文补录2801.lean#L286) · [第 10 条 · 推进职责核对](条文补录2801.lean#L299) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 17 条 · 并列三项任务](条文补录1101.lean#L91) · [第 18 条 · 层级履行核对](条文补录4701.lean#L118) · [第 19 条 · 支持职责核对](条文补录2801.lean#L312) · [第 20 条 · 加强工作](条文补录1701.lean#L142) · [第 21 条 · 层级履行核对](条文补录4701.lean#L133) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 24 条 · 义务](行为规范001.lean#L38) · [第 25 条 · 并列两项任务](条文补录1101.lean#L104) · [第 26 条 · 义务](行为规范001.lean#L42) · [第 27 条 · 义务](行为规范001.lean#L46) · [第 28 条 · 义务](行为规范001.lean#L50) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 30 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 31 条 · 何时开始施行](条文补录14201.lean#L393) |
| [昆明市文明行为促进条例](原文/昆明市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 5 条 · 村居委员会职责](条文补录701.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L727) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 8 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L283) · [第 9 条 · 鼓励事项](条文补录1501.lean#L124) · [第 10 条 · 并列行为核对](条文补录2301.lean#L194) · [11](昆明市文明行为促进条例.lean#L11) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 15 条 · 鼓励事项](条文补录1501.lean#L166) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 19 条 · 并列两项任务](条文补录1101.lean#L117) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 21 条 · 并列义务](条文补录401.lean#L795) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L338) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L480) · [第 25 条 · 加强工作](条文补录1701.lean#L155) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L493) · [第 27 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 28 条 · 办理程度核对](条文补录2501.lean#L130) · [第 29 条 · 主体权利行使](条文补录901.lean#L168) · [第 30 条 · 并列义务](条文补录401.lean#L808) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L351) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 34 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 37 条 · 何时开始施行](条文补录001.lean#L1820) |
| [昆明市文物保护条例](原文/昆明市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103) | 41 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L65) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [3](昆明市文物保护条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [5](昆明市文物保护条例.lean#L32) · [第 6 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 8 条 · 决定审批主体](条文补录2201.lean#L350) · [第 9 条 · 并列行为核对](条文补录2301.lean#L208) · [第 10 条 · 直接负责事项](条文补录801.lean#L356) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 12 条 · 协调关系核对](条文补录2701.lean#L207) · [第 13 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L190) · [第 16 条 · 条件义务](条文补录401.lean#L821) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 18 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 20 条 · 阶段义务](条文补录501.lean#L379) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 22 条 · 阶段义务](条文补录501.lean#L392) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 26 条 · 阶段禁止](条文补录501.lean#L405) · [第 27 条 · 日数余量](条文补录001.lean#L1862) · [第 28 条 · 鼓励事项](条文补录1501.lean#L208) · [第 29 条 · 并列两项任务](条文补录1101.lean#L130) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 31 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L300) · [第 32 条 · 加强工作](条文补录1701.lean#L168) · [第 33 条 · 日数余量](条文补录001.lean#L1875) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 35 条 · 罚款区间](条文补录001.lean#L1888) · [第 36 条 · 罚款区间](条文补录001.lean#L1903) · [第 37 条 · 罚款区间](条文补录001.lean#L1918) · [第 38 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 39 条 · 罚款区间](数值规则.lean#L357) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 41 条 · 何时开始施行](条文补录14201.lean#L438) |
| [昆明市旅游业监察条例](原文/昆明市旅游业监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 机构身份与职责记录](条文补录14807.lean#L10) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 7 条 · 逐项权利行使核对](条文补录7901.lean#L47) · [8](昆明市旅游业监察条例.lean#L11) · [第 9 条 · 选项和义务分句分别核对](条文补录10301.lean#L76) · [第 10 条 · 义务](行为规范001.lean#L734) · [第 11 条 · 分项义务](条文补录301.lean#L781) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 14 条 · 期限余量](数值规则.lean#L370) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 16 条 · 义务](行为规范001.lean#L738) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [第 18 条 · 义务](行为规范001.lean#L742) · [第 19 条 · 登记备案要求](条文补录2401.lean#L154) · [第 20 条 · 禁止](行为规范001.lean#L746) · [第 21 条 · 禁止行为](条文补录001.lean#L1931) · [第 22 条 · 禁止行为](条文补录001.lean#L1956) · [第 23 条 · 禁止](行为规范001.lean#L750) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 26 条 · 立即办理](条文补录1201.lean#L468) · [第 27 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 28 条 · 罚款区间](条文补录001.lean#L1971) · [第 29 条 · 罚款区间](条文补录001.lean#L1984) · [第 30 条 · 罚款区间](条文补录001.lean#L1997) · [第 31 条 · 罚款区间](条文补录001.lean#L2011) · [第 32 条 · 罚款区间](条文补录001.lean#L2026) · [第 33 条 · 罚款区间](条文补录001.lean#L2039) · [第 34 条 · 罚款区间](条文补录001.lean#L2052) · [第 35 条 · 罚款区间](条文补录001.lean#L2065) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 37 条 · 赔偿和致损归属核对](条文补录13701.lean#L227) · [第 38 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 39 条 · 何时开始施行](条文补录14201.lean#L452) |
| [昆明市机动车客运行业治安管理条例](原文/昆明市机动车客运行业治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d) | 22 | [1](昆明市机动车客运行业治安管理条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [3](昆明市机动车客运行业治安管理条例.lean#L23) · [第 4 条 · 职责分工事项](条文补录801.lean#L371) · [第 5 条 · 义务](行为规范001.lean#L757) · [第 6 条 · 期限余量](数值规则.lean#L383) · [7](昆明市机动车客运行业治安管理条例.lean#L35) · [8](昆明市机动车客运行业治安管理条例.lean#L48) · [第 9 条 · 任一情形](条文补录001.lean#L2078) · [第 10 条 · 义务](行为规范001.lean#L761) · [第 11 条 · 分项义务](条文补录301.lean#L801) · [第 12 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 13 条 · 首项核对办理要求](条文补录17501.lean#L33) · [14](昆明市机动车客运行业治安管理条例.lean#L63) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [16](昆明市机动车客运行业治安管理条例.lean#L88) · [第 17 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [18](昆明市机动车客运行业治安管理条例.lean#L101) · [19](昆明市机动车客运行业治安管理条例.lean#L120) · [第 20 条 · 条件许可行为](条文补录901.lean#L181) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L481) · [22](昆明市机动车客运行业治安管理条例.lean#L133) |
| [昆明市村务公开条例](原文/昆明市村务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 6 条 · 直接负责事项](条文补录801.lean#L386) · [第 7 条 · 列举前两项分别核对](条文补录6101.lean#L215) · [第 8 条 · 列举前两项分别核对](条文补录6101.lean#L232) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L249) · [第 10 条 · 联名路径比例下限](条文补录11001.lean#L30) · [第 11 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 12 条 · 可选行为记录](条文补录9901.lean#L107) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 14 条 · 日数余量](条文补录001.lean#L2097) · [第 15 条 · 数量下限](条文补录101.lean#L269) · [第 16 条 · 数量下限](条文补录101.lean#L280) · [17](昆明市村务公开条例.lean#L11) · [第 18 条 · 期限余量](数值规则.lean#L398) · [第 19 条 · 两项禁止](条文补录601.lean#L404) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 21 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 22 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 24 条 · 何时开始施行](条文补录14201.lean#L466) |
| [昆明市松华坝水库保护条例](原文/昆明市松华坝水库保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [2](昆明市松华坝水库保护条例.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L768) · [第 6 条 · 直接负责事项](条文补录801.lean#L401) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [8](昆明市松华坝水库保护条例.lean#L27) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 11 条 · 禁止行为](条文补录001.lean#L2111) · [第 12 条 · 禁止行为](条文补录001.lean#L2132) · [第 13 条 · 禁止行为](条文补录001.lean#L2152) · [第 14 条 · 规定要求核对](条文补录1401.lean#L195) · [15](昆明市松华坝水库保护条例.lean#L52) · [第 16 条 · 并列措施记录核对](条文补录11101.lean#L12) · [17](昆明市松华坝水库保护条例.lean#L70) · [第 18 条 · 并列行为核对](条文补录2301.lean#L222) · [第 19 条 · 并列三项任务](条文补录1101.lean#L143) · [第 20 条 · 义务](行为规范001.lean#L772) · [第 21 条 · 分项义务](条文补录301.lean#L821) · [第 22 条 · 分项义务](条文补录301.lean#L842) · [第 23 条 · 分项义务](条文补录301.lean#L862) · [第 24 条 · 分项义务](条文补录301.lean#L881) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 26 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 27 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 28 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 29 条 · 立即办理](条文补录1201.lean#L481) · [第 30 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [31](昆明市松华坝水库保护条例.lean#L90) · [第 32 条 · 罚款区间](条文补录001.lean#L2173) · [第 33 条 · 罚款区间](数值规则.lean#L413) · [第 34 条 · 罚款区间](条文补录001.lean#L2186) · [第 35 条 · 同版引项前件](条文补录10201.lean#L30) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 37 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 38 条 · 可选参照与事项核对](条文补录8501.lean#L151) · [第 39 条 · 何时开始施行](条文补录14201.lean#L480) |
| [昆明市残疾人保障条例](原文/昆明市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L900) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L157) · [4](昆明市残疾人保障条例.lean#L11) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 6 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 7 条 · 鼓励事项](条文补录1501.lean#L236) · [第 8 条 · 义务](行为规范001.lean#L57) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L558) · [第 11 条 · 前件和对应事项之事后办理](条文补录19501.lean#L44) · [第 12 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L222) · [第 14 条 · 鼓励事项](条文补录1501.lean#L250) · [第 15 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [16](昆明市残疾人保障条例.lean#L22) · [第 17 条 · 分句条件义务](条文补录601.lean#L430) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L61) · [第 21 条 · 鼓励事项](条文补录1501.lean#L264) · [第 22 条 · 处理依据转引核对](条文补录13701.lean#L245) · [23](昆明市残疾人保障条例.lean#L39) |
| [昆明市民办教育促进条例](原文/昆明市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e80767273e) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [3](昆明市民办教育促进条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 制定编制主体](条文补录2201.lean#L376) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 7 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 8 条 · 可选行为记录](条文补录9901.lean#L126) · [第 9 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 10 条 · 主体许可行为](条文补录901.lean#L207) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 13 条 · 直接负责事项](条文补录801.lean#L446) · [第 14 条 · 义务](行为规范001.lean#L801) · [第 15 条 · 义务](行为规范001.lean#L805) · [第 16 条 · 义务](行为规范001.lean#L809) · [第 17 条 · 全部条件](条文补录001.lean#L2387) · [第 18 条 · 义务](行为规范001.lean#L813) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 20 条 · 限期指令核对](条文补录2601.lean#L138) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 22 条 · 何时开始施行](条文补录14201.lean#L522) |
| [昆明市消防条例](原文/昆明市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L351) · [第 7 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L368) · [第 10 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L165) · [第 11 条 · 首项核对办理要求](条文补录17501.lean#L75) · [第 12 条 · 清单义务适用](条文补录2001.lean#L125) · [第 13 条 · 分句条件义务](条文补录601.lean#L456) · [第 14 条 · 义务与禁止](条文补录601.lean#L469) · [第 15 条 · 数量下限](条文补录101.lean#L304) · [第 16 条 · 义务](行为规范001.lean#L827) · [第 17 条 · 分句条件义务](条文补录601.lean#L482) · [第 18 条 · 周期办理](条文补录1201.lean#L533) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 20 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 23 条 · 条件禁止](条文补录401.lean#L860) · [第 24 条 · 分句条件义务](条文补录601.lean#L495) · [第 25 条 · 分项义务](条文补录301.lean#L937) · [第 26 条 · 分项义务](条文补录301.lean#L957) · [第 27 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 28 条 · 分项义务](条文补录301.lean#L978) · [29](昆明市消防条例.lean#L11) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 31 条 · 分句条件义务](条文补录601.lean#L508) · [第 32 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [37](昆明市消防条例.lean#L25) · [第 38 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 40 条 · 组织职责核对](条文补录2801.lean#L390) · [第 41 条 · 分项义务](条文补录301.lean#L997) · [第 42 条 · 立即办理](条文补录1201.lean#L546) · [第 43 条 · 条件义务](条文补录401.lean#L873) · [第 44 条 · 制定文件](条文补录1601.lean#L662) · [第 45 条 · 批准或同意等前提](条文补录501.lean#L457) · [第 46 条 · 办理管理主体](条文补录2201.lean#L389) · [第 47 条 · 并列四项任务](条文补录1101.lean#L195) · [第 48 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 49 条 · 义务](行为规范001.lean#L831) · [第 50 条 · 依指定依据办理](条文补录1201.lean#L559) · [第 51 条 · 罚款区间](数值规则.lean#L466) · [第 52 条 · 罚款区间](条文补录001.lean#L2469) · [第 53 条 · 罚款区间](条文补录001.lean#L2482) · [第 54 条 · 罚款区间](条文补录001.lean#L2495) · [第 55 条 · 罚款区间](条文补录001.lean#L2508) · [第 56 条 · 罚款区间](条文补录001.lean#L2521) · [第 57 条 · 罚款区间](条文补录001.lean#L2534) · [第 58 条 · 罚款区间](条文补录001.lean#L2547) · [第 59 条 · 罚款区间](条文补录001.lean#L2562) · [第 60 条 · 罚款区间](条文补录001.lean#L2577) · [第 61 条 · 罚款区间](条文补录001.lean#L2590) · [第 62 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 63 条 · 法律法规转致](条文补录1001.lean#L546) · [第 64 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L28) · [第 65 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 66 条 · 何时开始施行](条文补录14401.lean#L28) |
| [昆明市清水海保护条例](原文/昆明市清水海保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [2](昆明市清水海保护条例.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 4 条 · 并列原则核对](条文补录1401.lean#L260) · [第 5 条 · 并列两项任务](条文补录1101.lean#L208) · [第 6 条 · 并列两项任务](条文补录1101.lean#L221) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 8 条 · 主体权利行使](条文补录901.lean#L220) · [9](昆明市清水海保护条例.lean#L25) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [12](昆明市清水海保护条例.lean#L46) · [第 13 条 · 制定编制主体](条文补录2201.lean#L402) · [第 14 条 · 条件义务](条文补录401.lean#L886) · [第 15 条 · 分项禁止](条文补录301.lean#L1019) · [第 16 条 · 分项禁止](条文补录301.lean#L1050) · [第 17 条 · 禁止行为](条文补录001.lean#L2603) · [第 18 条 · 禁止行为](条文补录001.lean#L2619) · [第 19 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 20 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 22 条 · 制定编制主体](条文补录2201.lean#L415) · [第 23 条 · 分项义务](条文补录301.lean#L1077) · [第 24 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 26 条 · 分项义务](条文补录301.lean#L1099) · [第 27 条 · 公示公开要求](条文补录2401.lean#L180) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 29 条 · 罚款区间](数值规则.lean#L479) · [第 30 条 · 罚款区间](条文补录001.lean#L2636) · [第 31 条 · 罚款区间](条文补录001.lean#L2649) · [第 32 条 · 罚款上限](条文补录101.lean#L316) · [第 33 条 · 罚款区间](条文补录002.lean#L14) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L559) · [第 35 条 · 何时开始施行](条文补录14201.lean#L567) |
| [昆明市爱国卫生工作条例](原文/昆明市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17) | 46 | [1](昆明市爱国卫生工作条例.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [3](昆明市爱国卫生工作条例.lean#L23) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [6](昆明市爱国卫生工作条例.lean#L35) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [8](昆明市爱国卫生工作条例.lean#L47) · [第 9 条 · 村居委员会职责](条文补录701.lean#L196) · [第 10 条 · 分项义务](条文补录301.lean#L1215) · [11](昆明市爱国卫生工作条例.lean#L70) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L701) · [13](昆明市爱国卫生工作条例.lean#L83) · [第 14 条 · 组织开展职责核对](条文补录2801.lean#L403) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L321) · [17](昆明市爱国卫生工作条例.lean#L95) · [18](昆明市爱国卫生工作条例.lean#L115) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 21 条 · 并列三项任务](条文补录1101.lean#L247) · [第 22 条 · 清单义务适用](条文补录2001.lean#L153) · [第 23 条 · 条件义务](条文补录401.lean#L951) · [第 24 条 · 并列义务](条文补录401.lean#L964) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [26](昆明市爱国卫生工作条例.lean#L127) · [27](昆明市爱国卫生工作条例.lean#L140) · [第 28 条 · 义务](行为规范001.lean#L868) · [第 29 条 · 加强工作](条文补录1701.lean#L194) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 31 条 · 组织开展活动](条文补录1701.lean#L207) · [第 32 条 · 及时办理](条文补录1201.lean#L624) · [第 33 条 · 同一记录可选事项核对](条文补录6701.lean#L315) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 35 条 · 阶段义务](条文补录501.lean#L470) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 39 条 · 阶段义务](条文补录501.lean#L483) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L727) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 42 条 · 罚款区间](数值规则.lean#L518) · [第 43 条 · 罚款区间](条文补录002.lean#L268) · [第 44 条 · 罚款区间](条文补录002.lean#L282) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 46 条 · 何时开始施行](条文补录14201.lean#L609) |
| [昆明市特种行业和公共场所治安管理条例](原文/昆明市特种行业和公共场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee) | 25 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L54) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L740) · [第 6 条 · 分项义务](条文补录301.lean#L1317) · [第 7 条 · 工作日数余量](条文补录002.lean#L352) · [第 8 条 · 日数余量](条文补录002.lean#L374) · [9](昆明市特种行业和公共场所治安管理条例.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L977) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 12 条 · 分项义务](条文补录301.lean#L1339) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 14 条 · 分项义务](条文补录301.lean#L1359) · [第 15 条 · 分项义务](条文补录301.lean#L1378) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 17 条 · 条件禁止](条文补录401.lean#L990) · [第 18 条 · 分项义务](条文补录301.lean#L1398) · [第 19 条 · 法律法规转致](条文补录1001.lean#L637) · [第 20 条 · 罚款区间](条文补录002.lean#L390) · [第 21 条 · 罚款区间](条文补录002.lean#L403) · [第 22 条 · 罚款区间](数值规则.lean#L544) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 25 条 · 何时开始施行](条文补录14401.lean#L42) |
| [昆明市献血条例](原文/昆明市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047) | 27 | [1](昆明市献血条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1423) · [第 3 条 · 加强工作](条文补录1701.lean#L220) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L894) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 7 条 · 义务](行为规范001.lean#L898) · [第 8 条 · 义务](行为规范001.lean#L902) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 10 条 · 决定审批主体](条文补录2201.lean#L441) · [11](昆明市献血条例.lean#L27) · [第 12 条 · 数量下限](条文补录101.lean#L396) · [第 13 条 · 义务](行为规范001.lean#L906) · [14](昆明市献血条例.lean#L44) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 16 条 · 并列方式核对](条文补录2301.lean#L278) · [17](昆明市献血条例.lean#L60) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [19](昆明市献血条例.lean#L76) · [第 20 条 · 条件许可行为](条文补录901.lean#L246) · [第 21 条 · 列举条件择一核对](条文补录4201.lean#L179) · [第 22 条 · 可选办理方式](条文补录3101.lean#L152) · [23](昆明市献血条例.lean#L95) · [第 24 条 · 罚款区间](数值规则.lean#L557) · [25](昆明市献血条例.lean#L114) · [第 26 条 · 完整前件与适用依据分支](条文补录13201.lean#L96) · [第 27 条 · 何时开始施行](条文补录002.lean#L416) |
| [昆明市生猪屠宰管理条例](原文/昆明市生猪屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136) | 41 | [1](昆明市生猪屠宰管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1508) · [第 3 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 4 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 5 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 6 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [8](昆明市生猪屠宰管理条例.lean#L27) · [第 9 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 10 条 · 全部条件](条文补录002.lean#L524) · [第 11 条 · 全部条件](条文补录002.lean#L542) · [第 12 条 · 清单义务适用](条文补录2001.lean#L195) · [第 13 条 · 条件义务](条文补录401.lean#L1016) · [第 14 条 · 普遍禁止](条文补录701.lean#L222) · [第 15 条 · 期限余量](数值规则.lean#L586) · [第 16 条 · 数量下限](条文补录101.lean#L410) · [第 17 条 · 数量下限](条文补录101.lean#L421) · [18](昆明市生猪屠宰管理条例.lean#L43) · [19](昆明市生猪屠宰管理条例.lean#L59) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L507) · [21](昆明市生猪屠宰管理条例.lean#L80) · [第 22 条 · 数量下限](条文补录101.lean#L432) · [第 23 条 · 明示途径核对](条文补录2701.lean#L272) · [24](昆明市生猪屠宰管理条例.lean#L98) · [第 25 条 · 数量下限](条文补录101.lean#L443) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 28 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 29 条 · 数量下限](条文补录101.lean#L455) · [30](昆明市生猪屠宰管理条例.lean#L115) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 34 条 · 清单许可适用](条文补录2001.lean#L209) · [第 35 条 · 数量下限](条文补录101.lean#L467) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 37 条 · 倍数罚款](条文补录101.lean#L479) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 39 条 · 责任转致核对](条文补录3301.lean#L68) · [40](昆明市生猪屠宰管理条例.lean#L131) · [第 41 条 · 何时开始施行](条文补录002.lean#L562) |
| [昆明市石寨山大遗址保护条例](原文/昆明市石寨山大遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [3](昆明市石寨山大遗址保护条例.lean#L11) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L971) · [第 6 条 · 直接负责事项](条文补录801.lean#L506) · [第 7 条 · 分项义务](条文补录301.lean#L1540) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 义务](行为规范001.lean#L975) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L317) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L102) · [13](昆明市石寨山大遗址保护条例.lean#L26) · [第 14 条 · 禁止行为](条文补录002.lean#L592) · [第 15 条 · 条件义务](条文补录401.lean#L1029) · [第 16 条 · 规定要求核对](条文补录1401.lean#L325) · [第 17 条 · 及时办理](条文补录1201.lean#L676) · [第 18 条 · 并列行为核对](条文补录2301.lean#L292) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 22 条 · 鼓励事项](条文补录1501.lean#L404) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 25 条 · 何时开始施行](条文补录002.lean#L609) |
| [昆明市石林风景名胜区保护条例](原文/昆明市石林风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 7 条 · 阶段义务](条文补录501.lean#L535) · [第 8 条 · 公示公开要求](条文补录2401.lean#L206) · [第 9 条 · 适用语境与禁止行为](条文补录13801.lean#L300) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 12 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [13](昆明市石林风景名胜区保护条例.lean#L11) · [第 14 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 16 条 · 前件和对应事项之事后办理](条文补录19501.lean#L80) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 18 条 · 并列行为核对](条文补录2301.lean#L306) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 20 条 · 及时办理](条文补录1201.lean#L702) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 23 条 · 义务](行为规范001.lean#L982) · [第 24 条 · 义务](行为规范001.lean#L986) · [第 25 条 · 义务](行为规范001.lean#L990) · [第 26 条 · 义务](行为规范001.lean#L994) · [第 27 条 · 义务](行为规范001.lean#L998) · [第 28 条 · 义务](行为规范001.lean#L1002) · [第 29 条 · 并列行为核对](条文补录2301.lean#L320) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L235) · [第 31 条 · 义务](行为规范001.lean#L1006) · [第 32 条 · 分句条件禁止](条文补录601.lean#L586) · [第 33 条 · 罚款区间](条文补录002.lean#L622) · [第 34 条 · 罚款区间](数值规则.lean#L613) · [第 35 条 · 罚款区间](条文补录002.lean#L635) · [第 36 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 38 条 · 何时开始施行](条文补录14201.lean#L651) |
| [昆明市社会医疗保险条例](原文/昆明市社会医疗保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 4 条 · 适应关系核对](条文补录2701.lean#L298) · [第 5 条 · 加强工作](条文补录1701.lean#L259) · [第 6 条 · 直接负责事项](条文补录801.lean#L521) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [10](昆明市社会医疗保险条例.lean#L11) · [11](昆明市社会医疗保险条例.lean#L25) · [12](昆明市社会医疗保险条例.lean#L40) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L695) · [第 14 条 · 数量下限](条文补录101.lean#L494) · [15](昆明市社会医疗保险条例.lean#L54) · [第 16 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 19 条 · 鼓励事项](条文补录1501.lean#L418) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [21](昆明市社会医疗保险条例.lean#L68) · [第 22 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L65) · [第 23 条 · 可选行为记录](条文补录9901.lean#L145) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 25 条 · 加强工作](条文补录1701.lean#L272) · [第 26 条 · 义务](行为规范001.lean#L1013) · [第 27 条 · 义务](行为规范001.lean#L1017) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L715) · [第 29 条 · 条件义务](条文补录401.lean#L1042) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 31 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 33 条 · 办理程度核对](条文补录2501.lean#L195) · [第 34 条 · 义务与禁止](条文补录601.lean#L599) · [第 35 条 · 加强工作](条文补录1701.lean#L285) · [第 36 条 · 义务](行为规范001.lean#L1021) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 39 条 · 义务](行为规范001.lean#L1025) · [第 40 条 · 义务](行为规范001.lean#L1029) · [第 41 条 · 义务](行为规范001.lean#L1033) · [第 42 条 · 主体权利行使](条文补录901.lean#L259) · [第 43 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L741) · [46](昆明市社会医疗保险条例.lean#L82) · [第 47 条 · 何时开始施行](条文补录002.lean#L648) |
| [昆明市科学技术进步与创新条例](原文/昆明市科学技术进步与创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1564) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 5 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 6 条 · 分项义务](条文补录301.lean#L1580) · [第 7 条 · 职责分工事项](条文补录801.lean#L536) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 9 条 · 并列三项任务](条文补录1101.lean#L325) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 13 条 · 义务](行为规范001.lean#L1040) · [第 14 条 · 层级履行核对](条文补录4701.lean#L223) · [第 15 条 · 并列四项任务](条文补录1101.lean#L338) · [第 16 条 · 层级履行核对](条文补录4701.lean#L238) · [第 17 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 18 条 · 并列三项任务](条文补录1101.lean#L351) · [19](昆明市科学技术进步与创新条例.lean#L11) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 24 条 · 义务](行为规范001.lean#L1044) · [第 25 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L202) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 27 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 28 条 · 支持事项](条文补录1501.lean#L432) · [第 29 条 · 并列四项任务](条文补录1101.lean#L364) · [第 30 条 · 鼓励事项](条文补录1501.lean#L446) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 32 条 · 鼓励事项](条文补录1501.lean#L460) · [第 33 条 · 并列两项任务](条文补录1101.lean#L377) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 36 条 · 并列行为核对](条文补录2301.lean#L334) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 38 条 · 鼓励事项](条文补录1501.lean#L474) · [第 39 条 · 义务](行为规范001.lean#L1048) · [第 40 条 · 义务](行为规范001.lean#L1052) · [第 41 条 · 义务](行为规范001.lean#L1056) · [第 42 条 · 义务](行为规范001.lean#L1060) · [第 43 条 · 义务](行为规范001.lean#L1064) · [第 44 条 · 并列两项任务](条文补录1101.lean#L390) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [46](昆明市科学技术进步与创新条例.lean#L21) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 48 条 · 责令事项核对](条文补录2601.lean#L180) · [第 49 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 50 条 · 责任转致核对](条文补录3301.lean#L82) · [第 51 条 · 何时开始施行](条文补录002.lean#L661) |
| [昆明滇池国家旅游度假区条例](原文/昆明滇池国家旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [2](昆明滇池国家旅游度假区条例.lean#L11) · [3](昆明滇池国家旅游度假区条例.lean#L25) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L176) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 6 条 · 分项义务](条文补录301.lean#L1940) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 9 条 · 义务](行为规范001.lean#L68) · [第 10 条 · 支持职责核对](条文补录2801.lean#L481) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 12 条 · 义务](行为规范001.lean#L72) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 16 条 · 鼓励事项](条文补录1501.lean#L586) · [第 17 条 · 鼓励事项](条文补录1501.lean#L600) · [第 18 条 · 鼓励事项](条文补录1501.lean#L614) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L494) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 21 条 · 明列经办方与办理记录](条文补录12401.lean#L132) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 23 条 · 参照依据与可比性记录](条文补录13501.lean#L42) · [第 24 条 · 何时开始施行](条文补录14201.lean#L721) |
| [昆明经济技术开发区条例](原文/昆明经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [2](昆明经济技术开发区条例.lean#L11) · [第 3 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 4 条 · 支持职责核对](条文补录2801.lean#L507) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 6 条 · 分项义务](条文补录301.lean#L1965) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 9 条 · 义务](行为规范001.lean#L79) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 13 条 · 义务](行为规范001.lean#L83) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 18 条 · 依规办理核对](条文补录3801.lean#L264) · [第 19 条 · 规定要求核对](条文补录1401.lean#L351) · [第 20 条 · 义务](行为规范001.lean#L87) · [第 21 条 · 制度建设动作核对](条文补录7201.lean#L236) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 23 条 · 鼓励事项](条文补录1501.lean#L628) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 25 条 · 鼓励事项](条文补录1501.lean#L642) · [第 26 条 · 机关承办候选逐项核对](条文补录6601.lean#L90) · [第 27 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 28 条 · 参照依据与可比性记录](条文补录13501.lean#L58) · [第 29 条 · 何时开始施行](条文补录14201.lean#L735) |
| [昆明市中小学生体质健康促进条例](原文/昆明市中小学生体质健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 明示途径核对](条文补录2701.lean#L12) · [第 5 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 6 条 · 普遍禁止](条文补录701.lean#L14) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 逐年办理](条文补录1201.lean#L13) · [第 9 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L105) · [第 11 条 · 义务](行为规范001.lean#L109) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L113) · [第 14 条 · 义务](行为规范001.lean#L117) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L121) · [第 18 条 · 义务](行为规范001.lean#L125) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L129) · [第 21 条 · 义务](行为规范001.lean#L133) · [第 22 条 · 义务](行为规范001.lean#L137) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 24 条 · 义务](行为规范001.lean#L141) · [第 25 条 · 义务](行为规范001.lean#L145) · [第 26 条 · 义务](行为规范001.lean#L149) · [第 27 条 · 义务](行为规范001.lean#L153) · [第 28 条 · 义务](行为规范001.lean#L157) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 30 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 32 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 33 条 · 协助职责核对](条文补录2801.lean#L13) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 35 条 · 义务](行为规范001.lean#L161) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 37 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 38 条 · 任一情形](条文补录001.lean#L14) · [第 39 条 · 何时开始施行](条文补录14201.lean#L31) |
| [昆明市人民代表大会代表议案处理程序的规定](原文/昆明市人民代表大会代表议案处理程序的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 完整前件与可选分支](条文补录13201.lean#L11) · [第 7 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 11 条 · 前件与履行记录](条文补录10701.lean#L30) · [第 12 条 · 报告报送要求](条文补录2401.lean#L11) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 20 条 · 何时开始施行](条文补录14201.lean#L45) |
| [昆明市人民代表大会及其常务委员会立法条例](原文/昆明市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L168) · [第 7 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 公告发布主体](条文补录2201.lean#L38) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L26) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 24 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 报告报送要求](条文补录2401.lean#L37) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 29 条 · 可选行为记录](条文补录9901.lean#L12) · [第 30 条 · 可选办理方式](条文补录3101.lean#L26) · [第 31 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 32 条 · 派员职责核对](条文补录2801.lean#L39) · [第 33 条 · 派员职责核对](条文补录2801.lean#L52) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 35 条 · 阶段义务](条文补录501.lean#L28) · [第 36 条 · 条件义务](条文补录401.lean#L28) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 38 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 39 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 41 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 42 条 · 数量下限](条文补录101.lean#L26) · [第 43 条 · 报告报送要求](条文补录2401.lean#L50) · [第 44 条 · 过半数](条文补录101.lean#L37) · [第 45 条 · 期限余量](数值规则.lean#L27) · [第 46 条 · 日数余量](条文补录001.lean#L30) · [第 47 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 48 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 49 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 50 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 51 条 · 义务](行为规范001.lean#L172) · [第 52 条 · 条件义务](条文补录401.lean#L41) · [第 53 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 54 条 · 报告报送要求](条文补录2401.lean#L63) · [第 55 条 · 义务](行为规范001.lean#L176) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 57 条 · 义务](行为规范001.lean#L180) · [第 58 条 · 义务](行为规范001.lean#L184) · [第 59 条 · 何时开始施行](条文补录14201.lean#L62) |
| [昆明市公园条例](原文/昆明市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 6 条 · 条件义务](条文补录401.lean#L119) · [第 7 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L241) · [第 10 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 16 条 · 符合要求核对](条文补录3801.lean#L40) · [第 17 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 18 条 · 禁止行为](条文补录001.lean#L186) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 20 条 · 罚款区间](数值规则.lean#L55) · [第 21 条 · 罚款区间](条文补录001.lean#L208) · [第 22 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 23 条 · 限期指令核对](条文补录2601.lean#L40) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 25 条 · 何时开始施行](条文补录14201.lean#L110) |
| [昆明市再生资源回收管理条例](原文/昆明市再生资源回收管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 12 条 · 分项义务](条文补录301.lean#L253) · [第 13 条 · 配合职责核对](条文补录2801.lean#L117) · [第 14 条 · 配合职责核对](条文补录2801.lean#L130) · [第 15 条 · 义务](行为规范001.lean#L290) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 17 条 · 义务](行为规范001.lean#L294) · [第 18 条 · 规划方案核对](条文补录1401.lean#L26) · [第 19 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 21 条 · 义务](行为规范001.lean#L298) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 23 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 24 条 · 明示途径核对](条文补录2701.lean#L38) · [第 25 条 · 数量下限](条文补录101.lean#L105) · [第 26 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 27 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 28 条 · 义务](行为规范001.lean#L302) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 30 条 · 罚款区间](条文补录001.lean#L308) · [第 31 条 · 罚款区间](条文补录001.lean#L321) · [第 32 条 · 罚款区间](数值规则.lean#L95) · [第 33 条 · 罚款区间](条文补录001.lean#L334) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 何时开始施行](条文补录14201.lean#L124) |
| [昆明市历史文化名城保护条例](原文/昆明市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 8 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 主体权利行使](条文补录901.lean#L51) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 择一事由的触发](条文补录12801.lean#L46) · [第 13 条 · 数量下限](条文补录101.lean#L127) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 15 条 · 周期办理](条文补录1201.lean#L130) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 分项义务](条文补录301.lean#L296) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 工作日数余量](条文补录001.lean#L347) · [第 21 条 · 分句条件义务](条文补录601.lean#L66) · [第 22 条 · 协调关系核对](条文补录2701.lean#L51) · [第 23 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 25 条 · 及时办理](条文补录1201.lean#L143) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 29 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 30 条 · 前置时点下的义务记录](条文补录12301.lean#L30) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 32 条 · 分句条件义务](条文补录601.lean#L79) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 36 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 38 条 · 罚款区间](条文补录001.lean#L362) · [第 39 条 · 罚款区间](条文补录001.lean#L377) · [第 40 条 · 罚款区间](数值规则.lean#L108) · [第 41 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 42 条 · 罚款区间](条文补录001.lean#L390) · [第 43 条 · 罚款区间](条文补录001.lean#L403) · [第 44 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 46 条 · 何时开始施行](条文补录14201.lean#L155) |
| [昆明市城乡规划条例](原文/昆明市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 规定要求核对](条文补录1401.lean#L91) · [第 5 条 · 普遍义务](条文补录701.lean#L66) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 8 条 · 义务](行为规范001.lean#L328) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 11 条 · 组织实施主体](条文补录2201.lean#L155) · [第 12 条 · 组织实施主体](条文补录2201.lean#L168) · [第 13 条 · 法律法规转致](条文补录1001.lean#L221) · [第 14 条 · 组织实施主体](条文补录2201.lean#L181) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 16 条 · 阶段义务](条文补录501.lean#L119) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 18 条 · 阶段义务](条文补录501.lean#L132) · [第 19 条 · 制定文件](条文补录1601.lean#L207) · [第 20 条 · 义务](行为规范001.lean#L332) · [第 21 条 · 条件义务](条文补录401.lean#L197) · [第 22 条 · 任一情形](条文补录001.lean#L496) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 24 条 · 条件禁止](条文补录401.lean#L210) · [第 25 条 · 期限余量](数值规则.lean#L134) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 27 条 · 事前履责分支核对](条文补录3701.lean#L96) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 32 条 · 阶段禁止](条文补录501.lean#L145) · [第 33 条 · 条件义务](条文补录401.lean#L223) · [第 34 条 · 义务](行为规范001.lean#L336) · [第 35 条 · 条件义务](条文补录401.lean#L236) · [第 36 条 · 数量下限](条文补录101.lean#L139) · [第 37 条 · 办理管理主体](条文补录2201.lean#L194) · [第 38 条 · 任一情形](条文补录001.lean#L513) · [第 39 条 · 条件义务](条文补录401.lean#L249) · [第 40 条 · 数量上限](条文补录101.lean#L151) · [第 41 条 · 任一情形](条文补录001.lean#L531) · [第 42 条 · 条件义务](条文补录401.lean#L262) · [第 43 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 44 条 · 规定要求核对](条文补录1401.lean#L104) · [第 45 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 46 条 · 加强工作](条文补录1701.lean#L116) · [第 47 条 · 并列义务](条文补录401.lean#L275) · [第 48 条 · 义务与禁止](条文补录601.lean#L92) · [第 49 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 50 条 · 及时办理](条文补录1201.lean#L221) · [第 51 条 · 及时办理](条文补录1201.lean#L234) · [第 52 条 · 任一情形](条文补录001.lean#L548) · [第 53 条 · 列举情形之一](条文补录301.lean#L354) · [第 54 条 · 任一情形](条文补录001.lean#L566) · [第 55 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 56 条 · 倍数罚款](条文补录101.lean#L163) · [第 57 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L45) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 59 条 · 任一情形](条文补录001.lean#L584) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 61 条 · 任一情形](条文补录001.lean#L606) · [第 62 条 · 罚款区间](条文补录001.lean#L623) · [第 63 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 64 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 65 条 · 何时开始施行](条文补录14201.lean#L183) |
| [昆明市城市供水用水管理条例](原文/昆明市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L376) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 鼓励事项](条文补录1501.lean#L96) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 8 条 · 分句条件义务](条文补录601.lean#L105) · [第 9 条 · 分句条件义务](条文补录601.lean#L118) · [第 10 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 11 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L343) · [第 13 条 · 义务](行为规范001.lean#L347) · [第 14 条 · 并列行为核对](条文补录2301.lean#L110) · [第 15 条 · 义务](行为规范001.lean#L351) · [第 16 条 · 社会公开](条文补录1201.lean#L247) · [第 17 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 18 条 · 并列义务](条文补录401.lean#L288) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 20 条 · 阶段义务](条文补录501.lean#L158) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 22 条 · 义务](行为规范001.lean#L355) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 24 条 · 禁止](行为规范001.lean#L359) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 28 条 · 制定文件](条文补录1601.lean#L220) · [第 29 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 31 条 · 分句条件义务](条文补录601.lean#L144) · [第 32 条 · 指定承办关系与权限](条文补录21501.lean#L31) · [第 33 条 · 条件许可行为](条文补录901.lean#L64) · [第 34 条 · 禁止行为](条文补录001.lean#L636) · [第 35 条 · 条件义务](条文补录401.lean#L301) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 38 条 · 签署事项核对](条文补录3001.lean#L51) · [第 39 条 · 义务](行为规范001.lean#L363) · [第 40 条 · 立即办理](条文补录1201.lean#L260) · [第 41 条 · 罚款区间](数值规则.lean#L148) · [第 42 条 · 任一情形](条文补录001.lean#L653) · [第 43 条 · 罚款区间](条文补录001.lean#L670) · [第 44 条 · 罚款区间](条文补录001.lean#L685) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 49 条 · 何时开始施行](条文补录14201.lean#L197) |
| [昆明市城市地下管线管理条例](原文/昆明市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 层级职责核对](条文补录4701.lean#L43) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 义务](行为规范001.lean#L370) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 7 条 · 义务](行为规范001.lean#L374) · [第 8 条 · 编制文件](条文补录1601.lean#L233) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 10 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 11 条 · 阶段义务](条文补录501.lean#L171) · [第 12 条 · 完整前件与排除分支](条文补录13201.lean#L28) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 14 条 · 义务](行为规范001.lean#L378) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 16 条 · 条件义务](条文补录401.lean#L314) · [第 17 条 · 条件义务](条文补录401.lean#L327) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 19 条 · 通知告知要求](条文补录2401.lean#L102) · [第 20 条 · 办理管理主体](条文补录2201.lean#L207) · [第 21 条 · 条件义务](条文补录401.lean#L340) · [第 22 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L382) · [第 24 条 · 制定文件](条文补录1601.lean#L246) · [第 25 条 · 条件义务](条文补录401.lean#L353) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 27 条 · 义务](行为规范001.lean#L386) · [第 28 条 · 义务](行为规范001.lean#L390) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 30 条 · 条件义务](条文补录401.lean#L366) · [第 31 条 · 条件义务](条文补录401.lean#L379) · [第 32 条 · 义务](行为规范001.lean#L394) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 34 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 35 条 · 罚款区间](条文补录001.lean#L700) · [第 36 条 · 罚款区间](条文补录001.lean#L713) · [第 37 条 · 罚款区间](数值规则.lean#L161) · [第 38 条 · 罚款区间](条文补录001.lean#L726) · [第 39 条 · 罚款区间](条文补录001.lean#L739) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 41 条 · 何时开始施行](条文补录14201.lean#L211) |
| [昆明市城市管理综合行政执法条例](原文/昆明市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 义务](行为规范001.lean#L412) · [第 6 条 · 配合职责核对](条文补录2801.lean#L182) · [第 7 条 · 明示承办与办理环节](条文补录14801.lean#L10) · [第 8 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 12 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 14 条 · 条件禁止](条文补录401.lean#L392) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 16 条 · 清单许可适用](条文补录2001.lean#L41) · [第 17 条 · 日数余量](条文补录001.lean#L965) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 19 条 · 阶段义务](条文补录501.lean#L210) · [第 20 条 · 日数余量](条文补录001.lean#L979) · [第 21 条 · 阶段义务](条文补录501.lean#L223) · [第 22 条 · 阶段义务](条文补录501.lean#L236) · [第 23 条 · 分句条件义务](条文补录601.lean#L183) · [第 24 条 · 义务](行为规范001.lean#L416) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 26 条 · 义务](行为规范001.lean#L420) · [第 27 条 · 期限余量](数值规则.lean#L188) · [第 28 条 · 及时办理](条文补录1201.lean#L312) · [第 29 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L424) · [第 31 条 · 义务](行为规范001.lean#L428) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 34 条 · 条件许可行为](条文补录901.lean#L77) · [第 35 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 37 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 39 条 · 何时开始施行](条文补录14201.lean#L239) |
| [昆明市城市轨道交通管理条例](原文/昆明市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 地域和事项](条文补录301.lean#L392) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L466) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 7 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 8 条 · 规定要求核对](条文补录1401.lean#L143) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 10 条 · 听取职责核对](条文补录2801.lean#L195) · [第 11 条 · 义务](行为规范001.lean#L470) · [第 12 条 · 标准规范核对](条文补录1401.lean#L156) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 14 条 · 配合职责核对](条文补录2801.lean#L208) · [第 15 条 · 条件义务](条文补录401.lean#L418) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 18 条 · 完整前件与指定办理分支](条文补录13201.lean#L62) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 20 条 · 数量下限](条文补录101.lean#L195) · [第 21 条 · 报告报送要求](条文补录2401.lean#L128) · [第 22 条 · 义务](行为规范001.lean#L474) · [第 23 条 · 登记备案要求](条文补录2401.lean#L141) · [第 24 条 · 义务](行为规范001.lean#L478) · [第 25 条 · 义务](行为规范001.lean#L482) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 27 条 · 条件下的义务与禁止](条文补录601.lean#L196) · [第 28 条 · 义务](行为规范001.lean#L486) · [第 29 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 30 条 · 制定编制主体](条文补录2201.lean#L259) · [第 31 条 · 条件义务](条文补录401.lean#L431) · [第 32 条 · 义务](行为规范001.lean#L490) · [第 33 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 34 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L164) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 36 条 · 必经手续要求](条文补录3501.lean#L41) · [第 37 条 · 期限余量](数值规则.lean#L216) · [第 38 条 · 主体许可行为](条文补录901.lean#L90) · [第 39 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 40 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 41 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 43 条 · 禁止事项正反记录核对](条文补录9701.lean#L152) · [第 44 条 · 义务](行为规范001.lean#L494) · [第 45 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 46 条 · 义务](行为规范001.lean#L498) · [第 47 条 · 义务](行为规范001.lean#L502) · [第 48 条 · 义务](行为规范001.lean#L506) · [第 49 条 · 义务](行为规范001.lean#L510) · [第 50 条 · 并列义务](条文补录401.lean#L444) · [第 51 条 · 及时办理](条文补录1201.lean#L338) · [第 52 条 · 条件义务](条文补录401.lean#L457) · [第 53 条 · 配合职责核对](条文补录2801.lean#L221) · [第 54 条 · 分句条件义务](条文补录601.lean#L209) · [第 55 条 · 禁止行为](条文补录001.lean#L1058) · [第 56 条 · 罚款区间](条文补录001.lean#L1081) · [第 57 条 · 任一情形](条文补录001.lean#L1094) · [第 58 条 · 同版引条前件](条文补录10201.lean#L12) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 60 条 · 罚款区间](条文补录001.lean#L1113) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 62 条 · 何时开始施行](条文补录14201.lean#L267) |
| [昆明市城市道路管理条例](原文/昆明市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 6 条 · 主体权利行使](条文补录901.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L517) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 9 条 · 条件义务](条文补录401.lean#L470) · [第 10 条 · 协调关系核对](条文补录2701.lean#L129) · [第 11 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 12 条 · 办理管理主体](条文补录2201.lean#L272) · [第 13 条 · 分句条件义务](条文补录601.lean#L222) · [第 14 条 · 清单义务适用](条文补录2001.lean#L55) · [第 15 条 · 前一环节结束后的事项时序](条文补录11201.lean#L66) · [第 16 条 · 办理程度核对](条文补录2501.lean#L65) · [第 17 条 · 办理管理主体](条文补录2201.lean#L285) · [第 18 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L101) · [第 19 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 20 条 · 数量下限](条文补录101.lean#L206) · [第 21 条 · 制定文件](条文补录1601.lean#L324) · [第 22 条 · 主语或事项与履行记录](条文补录14804.lean#L12) · [第 23 条 · 禁止行为](条文补录001.lean#L1133) · [第 24 条 · 分项义务](条文补录301.lean#L408) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 26 条 · 分项义务](条文补录301.lean#L429) · [第 27 条 · 明示办理依据和办理记录](条文补录14802.lean#L12) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 29 条 · 报请办理环节与受文机关](条文补录29201.lean#L44) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 32 条 · 罚款区间](数值规则.lean#L229) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 35 条 · 何时开始施行](条文补录14201.lean#L281) |
| [昆明市城镇排水与污水处理条例](原文/昆明市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 并列义务](条文补录401.lean#L483) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 义务](行为规范001.lean#L524) · [第 8 条 · 禁止行为与对象同案核对](条文补录7601.lean#L220) · [第 9 条 · 层级履行核对](条文补录4701.lean#L73) · [第 10 条 · 分句条件禁止](条文补录601.lean#L248) · [第 11 条 · 并列禁止记录核对](条文补录10101.lean#L52) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 13 条 · 期限余量](数值规则.lean#L246) · [第 14 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 16 条 · 义务](行为规范001.lean#L528) · [第 17 条 · 阶段义务](条文补录501.lean#L275) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L288) · [第 20 条 · 任一情形](条文补录001.lean#L1153) · [第 21 条 · 条件义务](条文补录401.lean#L496) · [第 22 条 · 义务](行为规范001.lean#L532) · [第 23 条 · 全部条件](条文补录001.lean#L1171) · [第 24 条 · 并列时效核对](条文补录2301.lean#L138) · [第 25 条 · 义务](行为规范001.lean#L536) · [第 26 条 · 义务](行为规范001.lean#L540) · [第 27 条 · 义务](行为规范001.lean#L544) · [第 28 条 · 阶段义务](条文补录501.lean#L301) · [第 29 条 · 义务](行为规范001.lean#L548) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 31 条 · 层级履行核对](条文补录4701.lean#L88) · [第 32 条 · 义务](行为规范001.lean#L552) · [第 33 条 · 普遍禁止](条文补录701.lean#L92) · [第 34 条 · 义务](行为规范001.lean#L556) · [第 35 条 · 立即办理](条文补录1201.lean#L351) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 38 条 · 义务](行为规范001.lean#L560) · [第 39 条 · 义务](行为规范001.lean#L564) · [第 40 条 · 阶段义务](条文补录501.lean#L314) · [第 41 条 · 禁止行为](条文补录001.lean#L1189) · [第 42 条 · 义务](行为规范001.lean#L568) · [第 43 条 · 阶段义务](条文补录501.lean#L327) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 45 条 · 罚款区间](条文补录001.lean#L1210) · [第 46 条 · 罚款区间](条文补录001.lean#L1223) · [第 47 条 · 罚款区间](条文补录001.lean#L1237) · [第 48 条 · 罚款区间](条文补录001.lean#L1251) · [第 49 条 · 罚款区间](条文补录001.lean#L1265) · [第 50 条 · 罚款区间](条文补录001.lean#L1278) · [第 51 条 · 罚款区间](条文补录001.lean#L1292) · [第 52 条 · 罚款区间](条文补录001.lean#L1305) · [第 53 条 · 罚款区间](条文补录001.lean#L1318) · [第 54 条 · 罚款区间](条文补录001.lean#L1331) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L351) · [第 56 条 · 释义及其明列示例核对](条文补录9201.lean#L56) · [第 57 条 · 何时开始施行](条文补录14201.lean#L295) |
| [昆明市大气污染防治条例](原文/昆明市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 5 条 · 义务](行为规范001.lean#L590) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 9 条 · 义务](行为规范001.lean#L594) · [第 10 条 · 主体权利行使](条文补录901.lean#L129) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 12 条 · 并列义务](条文补录401.lean#L561) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 14 条 · 实际情况和需要核对](条文补录7401.lean#L101) · [第 15 条 · 义务](行为规范001.lean#L598) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 17 条 · 工作日数余量](条文补录001.lean#L1367) · [第 18 条 · 并列义务](条文补录401.lean#L574) · [第 19 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 20 条 · 如实提供](条文补录1201.lean#L377) · [第 21 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 22 条 · 义务](行为规范001.lean#L602) · [第 23 条 · 义务](行为规范001.lean#L606) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 25 条 · 义务](行为规范001.lean#L610) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 31 条 · 并列义务](条文补录401.lean#L587) · [第 32 条 · 主体许可行为](条文补录901.lean#L142) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 34 条 · 义务](行为规范001.lean#L614) · [第 35 条 · 及时办理](条文补录1201.lean#L390) · [第 36 条 · 分句条件义务](条文补录601.lean#L300) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 38 条 · 并列两项任务](条文补录1101.lean#L39) · [第 39 条 · 及时办理](条文补录1201.lean#L403) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 44 条 · 条件义务](条文补录401.lean#L600) · [第 45 条 · 义务](行为规范001.lean#L618) · [第 46 条 · 义务](行为规范001.lean#L622) · [第 47 条 · 并列两项任务](条文补录1101.lean#L52) · [第 48 条 · 条件义务](条文补录401.lean#L613) · [第 49 条 · 普遍义务](条文补录701.lean#L105) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 51 条 · 罚款区间](条文补录001.lean#L1382) · [第 52 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 53 条 · 罚款区间](条文补录001.lean#L1395) · [第 54 条 · 罚款区间](数值规则.lean#L273) · [第 55 条 · 责令事项核对](条文补录2601.lean#L110) · [第 56 条 · 罚款区间](条文补录001.lean#L1414) · [第 57 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 58 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 59 条 · 何时开始施行](条文补录14201.lean#L323) |
| [昆明市学校安全条例](原文/昆明市学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 5 条 · 分项义务](条文补录301.lean#L14) · [第 6 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 8 条 · 首项核对明列职责](条文补录17501.lean#L12) · [第 9 条 · 义务与禁止](条文补录601.lean#L313) · [第 10 条 · 规定要求核对](条文补录1401.lean#L182) · [第 11 条 · 分句条件义务](条文补录601.lean#L326) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 13 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 15 条 · 指导职责核对](条文补录2801.lean#L234) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 22 条 · 何时开始施行](条文补录14201.lean#L337) |
| [昆明市安全生产条例](原文/昆明市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L451) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 并列两项任务](条文补录1101.lean#L65) · [第 6 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L629) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 9 条 · 义务](行为规范001.lean#L633) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 12 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 13 条 · 义务](行为规范001.lean#L637) · [第 14 条 · 分项义务](条文补录301.lean#L467) · [第 15 条 · 义务](行为规范001.lean#L641) · [第 16 条 · 义务](行为规范001.lean#L645) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 18 条 · 并列义务](条文补录401.lean#L626) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L299) · [第 20 条 · 并列公开核对](条文补录2301.lean#L152) · [第 21 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 23 条 · 处理依据转引核对](条文补录13701.lean#L155) · [第 24 条 · 何时开始施行](条文补录001.lean#L1429) |
| [昆明市客运出租汽车管理条例](原文/昆明市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 地域和事项](条文补录301.lean#L487) · [第 4 条 · 行动优先性核对](条文补录2501.lean#L91) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 7 条 · 义务](行为规范001.lean#L652) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 10 条 · 条件义务](条文补录401.lean#L639) · [第 11 条 · 数量上限](条文补录101.lean#L234) · [第 12 条 · 分项义务](条文补录301.lean#L503) · [第 13 条 · 全部条件](条文补录001.lean#L1442) · [第 14 条 · 期限余量](数值规则.lean#L286) · [第 15 条 · 全部条件](条文补录001.lean#L1460) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L416) · [第 17 条 · 全部条件](条文补录001.lean#L1480) · [第 18 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 20 条 · 分句条件义务](条文补录601.lean#L339) · [第 21 条 · 列举情形之一](条文补录301.lean#L524) · [第 22 条 · 分项义务](条文补录301.lean#L545) · [第 23 条 · 分项义务](条文补录301.lean#L566) · [第 24 条 · 阶段禁止](条文补录501.lean#L340) · [第 25 条 · 逐项履行和适用性核对](条文补录7901.lean#L29) · [第 26 条 · 日数余量](条文补录001.lean#L1499) · [第 27 条 · 分项义务](条文补录301.lean#L590) · [第 28 条 · 分项义务](条文补录301.lean#L612) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 30 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 31 条 · 义务](行为规范001.lean#L656) · [第 32 条 · 禁止](行为规范001.lean#L660) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 34 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 36 条 · 义务](行为规范001.lean#L664) · [第 37 条 · 义务](行为规范001.lean#L668) · [第 38 条 · 义务](行为规范001.lean#L672) · [第 39 条 · 工作日数余量](条文补录001.lean#L1527) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 41 条 · 日数余量](条文补录001.lean#L1545) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 43 条 · 任一情形](条文补录001.lean#L1564) · [第 44 条 · 罚款区间](条文补录001.lean#L1579) · [第 45 条 · 罚款区间](条文补录001.lean#L1596) · [第 46 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 47 条 · 罚款区间](条文补录001.lean#L1616) · [第 48 条 · 责令改正主体](条文补录2201.lean#L311) · [第 49 条 · 任一情形](条文补录001.lean#L1630) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 51 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 52 条 · 何时开始施行](条文补录14201.lean#L351) |
| [昆明市工会劳动法律监督条例](原文/昆明市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 地域和事项](条文补录301.lean#L635) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 9 条 · 职责清单中适用项目的记录](条文补录12801.lean#L97) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 11 条 · 直接负责事项](条文补录801.lean#L296) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 13 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 15 条 · 清单义务适用](条文补录2001.lean#L83) · [第 16 条 · 义务](行为规范001.lean#L679) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L160) · [第 18 条 · 分项义务](条文补录301.lean#L651) · [第 19 条 · 期限余量](数值规则.lean#L299) · [第 20 条 · 备选经办方的同案记录](条文补录12401.lean#L57) · [第 21 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 24 条 · 条件义务](条文补录401.lean#L652) · [第 25 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 26 条 · 何时开始施行](条文补录14201.lean#L365) |
| [昆明市志愿服务条例](原文/昆明市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9) | 37 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L669) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 7 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L685) · [第 10 条 · 分项义务](条文补录301.lean#L705) · [第 11 条 · 义务](行为规范001.lean#L697) · [第 12 条 · 义务](行为规范001.lean#L701) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 14 条 · 适应关系核对](条文补录2701.lean#L181) · [第 15 条 · 阶段义务](条文补录501.lean#L353) · [第 16 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L55) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 19 条 · 分项义务](条文补录301.lean#L723) · [第 20 条 · 阶段义务](条文补录501.lean#L366) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 22 条 · 同一记录可选事项核对](条文补录6701.lean#L219) · [第 23 条 · 及时办理](条文补录1201.lean#L455) · [第 24 条 · 任一情形](条文补录001.lean#L1759) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 26 条 · 禁止](行为规范001.lean#L705) · [第 27 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 29 条 · 鼓励支持职责核对](条文补录2801.lean#L325) · [第 30 条 · 层级履行核对](条文补录4701.lean#L148) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 32 条 · 条件义务](条文补录401.lean#L730) · [第 33 条 · 条件义务](条文补录401.lean#L743) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 35 条 · 可选办理方式](条文补录3101.lean#L138) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 37 条 · 何时开始施行](条文补录14201.lean#L410) |
| [昆明市户外广告管理条例](原文/昆明市户外广告管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 6 条 · 直接负责事项](条文补录801.lean#L326) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 8 条 · 分项义务](条文补录301.lean#L742) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 10 条 · 必经手续要求](条文补录3501.lean#L55) · [第 11 条 · 并列行为核对](条文补录2301.lean#L180) · [第 12 条 · 条件义务](条文补录401.lean#L756) · [第 13 条 · 条件义务](条文补录401.lean#L769) · [第 14 条 · 条件义务](条文补录401.lean#L782) · [第 15 条 · 指定主体共同办理的核对](条文补录13901.lean#L129) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 17 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L266) · [第 18 条 · 禁止行为与对象同案核对](条文补录7601.lean#L316) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L332) · [第 20 条 · 制定编制主体](条文补录2201.lean#L324) · [第 21 条 · 义务](行为规范001.lean#L712) · [第 22 条 · 提前量](条文补录101.lean#L258) · [第 23 条 · 清单许可适用](条文补录2001.lean#L97) · [第 24 条 · 义务](行为规范001.lean#L716) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 26 条 · 禁止](行为规范001.lean#L720) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 28 条 · 权利行使对象核对](条文补录2901.lean#L68) · [第 29 条 · 任一情形](条文补录001.lean#L1776) · [第 30 条 · 任一情形](条文补录001.lean#L1791) · [第 31 条 · 罚款区间](数值规则.lean#L330) · [第 32 条 · 罚款区间](条文补录001.lean#L1807) · [第 33 条 · 办理管理主体](条文补录2201.lean#L337) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 35 条 · 何时开始施行](条文补录14201.lean#L424) |
| [昆明市文明观赏红嘴鸥规定](原文/昆明市文明观赏红嘴鸥规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b81b1fb350069) | 7 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 分项义务](条文补录301.lean#L763) · [第 4 条 · 禁止行为](条文补录001.lean#L1833) · [第 5 条 · 罚款区间](数值规则.lean#L343) · [第 6 条 · 层级履行核对](条文补录4701.lean#L163) · [第 7 条 · 何时开始施行](条文补录001.lean#L1849) |
| [昆明市档案条例](原文/昆明市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 6 条 · 任一情形](条文补录001.lean#L2199) · [第 7 条 · 直接负责事项](条文补录801.lean#L416) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 9 条 · 登记备案要求](条文补录2401.lean#L167) · [第 10 条 · 并列行为核对](条文补录2301.lean#L236) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 14 条 · 并列行为核对](条文补录2301.lean#L250) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 16 条 · 任一情形](条文补录001.lean#L2217) · [第 17 条 · 鼓励事项](条文补录1501.lean#L222) · [第 18 条 · 主体许可行为](条文补录901.lean#L194) · [第 19 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 23 条 · 日数余量](条文补录001.lean#L2235) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L325) · [第 25 条 · 义务](行为规范001.lean#L779) · [第 26 条 · 义务](行为规范001.lean#L783) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 31 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 33 条 · 条件义务](条文补录401.lean#L834) · [第 34 条 · 规定要求核对](条文补录1401.lean#L221) · [第 35 条 · 可选事项正反记录核对](条文补录9701.lean#L232) · [第 36 条 · 阶段禁止](条文补录501.lean#L418) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 38 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 39 条 · 期限余量](数值规则.lean#L426) · [第 40 条 · 义务](行为规范001.lean#L787) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 42 条 · 罚款区间](条文补录001.lean#L2254) · [第 43 条 · 同版引项前件](条文补录10201.lean#L48) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 45 条 · 何时开始施行](条文补录14201.lean#L494) |
| [昆明市殡葬管理条例](原文/昆明市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L162) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 4 条 · 义务](行为规范001.lean#L794) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 8 条 · 条件义务](条文补录401.lean#L847) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 11 条 · 日数余量](条文补录001.lean#L2273) · [第 12 条 · 办理管理主体](条文补录2201.lean#L363) · [第 13 条 · 鼓励事项](条文补录1501.lean#L278) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 15 条 · 普遍禁止](条文补录701.lean#L170) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 17 条 · 阶段义务](条文补录501.lean#L431) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 19 条 · 日数余量](条文补录001.lean#L2287) · [第 20 条 · 规划方案核对](条文补录1401.lean#L234) · [第 21 条 · 按项核对明列禁止](条文补录9301.lean#L131) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 26 条 · 禁止行为](条文补录001.lean#L2303) · [第 27 条 · 罚款区间](条文补录001.lean#L2320) · [第 28 条 · 罚款区间](条文补录001.lean#L2333) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 30 条 · 罚款区间](数值规则.lean#L440) · [第 31 条 · 罚款区间](条文补录001.lean#L2346) · [第 32 条 · 同版引款前件](条文补录10201.lean#L66) · [第 33 条 · 罚款区间](条文补录001.lean#L2360) · [第 34 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 35 条 · 罚款区间](条文补录001.lean#L2373) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 37 条 · 何时开始施行](条文补录14201.lean#L508) |
| [昆明市民营经济发展促进条例](原文/昆明市民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 5 条 · 并列三项任务](条文补录1101.lean#L156) · [第 6 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 7 条 · 周期办理](条文补录1201.lean#L494) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 9 条 · 周期办理](条文补录1201.lean#L507) · [第 10 条 · 并列两项任务](条文补录1101.lean#L169) · [第 11 条 · 层级履行核对](条文补录4701.lean#L178) · [第 12 条 · 为字限定与同案行为核对](条文补录8101.lean#L86) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 14 条 · 及时办理](条文补录1201.lean#L520) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L584) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 17 条 · 鼓励职责核对](条文补录2801.lean#L377) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 19 条 · 鼓励事项](条文补录1501.lean#L306) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L610) · [第 21 条 · 并列两项任务](条文补录1101.lean#L182) · [第 22 条 · 支持事项](条文补录1501.lean#L320) · [第 23 条 · 鼓励事项](条文补录1501.lean#L334) · [第 24 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 28 条 · 清单禁止适用](条文补录2001.lean#L111) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 30 条 · 何时开始施行](条文补录14201.lean#L536) |
| [昆明市流动人口服务管理条例](原文/昆明市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 阶段义务](条文补录501.lean#L444) · [第 5 条 · 数量下限](条文补录101.lean#L291) · [第 6 条 · 职责分工事项](条文补录801.lean#L461) · [第 7 条 · 分项义务](条文补录301.lean#L916) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 10 条 · 工作日数余量](条文补录001.lean#L2405) · [第 11 条 · 工作日数余量](条文补录001.lean#L2418) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L266) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 15 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 21 条 · 禁止](行为规范001.lean#L820) · [第 22 条 · 期限余量](数值规则.lean#L453) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 24 条 · 罚款区间](条文补录001.lean#L2441) · [第 25 条 · 罚款区间](条文补录001.lean#L2454) · [第 26 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 27 条 · 何时开始施行](条文补录14201.lean#L550) |
| [昆明市清真食品管理条例](原文/昆明市清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L1118) · [第 4 条 · 并列两项任务](条文补录1101.lean#L234) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 层级履行核对](条文补录4701.lean#L193) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 9 条 · 制度运行与推行核对](条文补录14806.lean#L11) · [第 10 条 · 清单义务适用](条文补录2001.lean#L139) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L402) · [第 12 条 · 期限余量](数值规则.lean#L492) · [第 13 条 · 条件义务](条文补录401.lean#L899) · [第 14 条 · 义务](行为规范001.lean#L838) · [第 15 条 · 条件义务](条文补录401.lean#L912) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 17 条 · 符合要求核对](条文补录3801.lean#L194) · [第 18 条 · 适用语境与禁止行为](条文补录13801.lean#L232) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 22 条 · 义务](行为规范001.lean#L842) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L300) · [第 25 条 · 按引导语核对前两项义务](条文补录16301.lean#L419) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 27 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 28 条 · 义务](行为规范001.lean#L846) · [第 29 条 · 罚款区间](条文补录002.lean#L27) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 31 条 · 条件许可行为](条文补录901.lean#L233) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 33 条 · 何时开始施行](条文补录14201.lean#L581) |
| [昆明市燃气管理条例](原文/昆明市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L1134) · [第 3 条 · 加强工作](条文补录1701.lean#L181) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L78) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L436) · [第 7 条 · 义务](行为规范001.lean#L853) · [第 8 条 · 完整前件与指定办理分支](条文补录13201.lean#L79) · [第 9 条 · 规划方案核对](条文补录1401.lean#L273) · [第 10 条 · 条件义务](条文补录401.lean#L925) · [第 11 条 · 日数余量](条文补录002.lean#L45) · [第 12 条 · 会同办理](条文补录1201.lean#L572) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 14 条 · 全部条件](条文补录002.lean#L59) · [第 15 条 · 全部条件](条文补录002.lean#L80) · [第 16 条 · 报告报送要求](条文补录2401.lean#L193) · [第 17 条 · 数量下限](条文补录101.lean#L327) · [第 18 条 · 提前量](条文补录101.lean#L345) · [第 19 条 · 分项义务](条文补录301.lean#L1150) · [第 20 条 · 分项义务](条文补录301.lean#L1172) · [第 21 条 · 按时办理](条文补录1201.lean#L585) · [第 22 条 · 周期办理](条文补录1201.lean#L598) · [第 23 条 · 禁止行为](条文补录002.lean#L99) · [第 24 条 · 义务](行为规范001.lean#L857) · [第 25 条 · 周期办理](条文补录1201.lean#L611) · [第 26 条 · 全部条件](条文补录002.lean#L122) · [第 27 条 · 分项义务](条文补录301.lean#L1191) · [第 28 条 · 禁止行为](条文补录002.lean#L142) · [第 29 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 32 条 · 义务](行为规范001.lean#L861) · [第 33 条 · 普遍禁止](条文补录701.lean#L183) · [第 34 条 · 条件义务](条文补录401.lean#L938) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 37 条 · 罚款区间](条文补录002.lean#L164) · [第 38 条 · 限期指令核对](条文补录2601.lean#L152) · [第 39 条 · 罚款区间](条文补录002.lean#L177) · [第 40 条 · 罚款区间](条文补录002.lean#L190) · [第 41 条 · 罚款区间](条文补录002.lean#L203) · [第 42 条 · 罚款区间](条文补录002.lean#L216) · [第 43 条 · 罚款区间](条文补录002.lean#L229) · [第 44 条 · 罚款区间](条文补录002.lean#L242) · [第 45 条 · 罚款区间](条文补录002.lean#L255) · [第 46 条 · 罚款区间](数值规则.lean#L505) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 48 条 · 何时开始施行](条文补录14201.lean#L595) |
| [昆明市物业管理条例](原文/昆明市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L177) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 6 条 · 义务](行为规范001.lean#L875) · [第 7 条 · 清单职责适用](条文补录2001.lean#L167) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 9 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L216) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 11 条 · 按项核对权利行使](条文补录9301.lean#L148) · [第 12 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 13 条 · 清单义务适用](条文补录2001.lean#L181) · [第 14 条 · 组织构成及任职来源](条文补录23101.lean#L8) · [第 15 条 · 适用语境与选择办理](条文补录13801.lean#L249) · [第 16 条 · 期限余量](数值规则.lean#L531) · [第 17 条 · 分项义务](条文补录301.lean#L1237) · [第 18 条 · 分项禁止](条文补录301.lean#L1264) · [第 19 条 · 日数余量](条文补录002.lean#L295) · [第 20 条 · 并列行为核对](条文补录2301.lean#L264) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 22 条 · 规定要求核对](条文补录1401.lean#L299) · [第 23 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 25 条 · 批准或同意等前提](条文补录501.lean#L496) · [第 26 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 27 条 · 及时办理](条文补录1201.lean#L637) · [第 28 条 · 明示途径核对](条文补录2701.lean#L259) · [第 29 条 · 分句条件义务](条文补录601.lean#L534) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 31 条 · 数量上限](条文补录101.lean#L360) · [第 32 条 · 日数余量](条文补录002.lean#L308) · [第 33 条 · 办理管理主体](条文补录2201.lean#L428) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 35 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 37 条 · 义务](行为规范001.lean#L879) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 39 条 · 义务](行为规范001.lean#L883) · [第 40 条 · 义务](行为规范001.lean#L887) · [第 41 条 · 并列两项任务](条文补录1101.lean#L260) · [第 42 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 43 条 · 提前量](条文补录101.lean#L371) · [第 44 条 · 日数余量](条文补录002.lean#L323) · [第 45 条 · 数量上限](条文补录101.lean#L383) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 47 条 · 分项禁止](条文补录301.lean#L1290) · [第 48 条 · 分句条件义务](条文补录601.lean#L547) · [第 49 条 · 分句条件义务](条文补录601.lean#L560) · [第 50 条 · 阶段义务](条文补录501.lean#L509) · [第 51 条 · 及时办理](条文补录1201.lean#L650) · [第 52 条 · 法律法规转致](条文补录1001.lean#L611) · [第 53 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 55 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 56 条 · 何时开始施行](条文补录002.lean#L339) |
| [昆明市生活垃圾管理条例](原文/昆明市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 3 条 · 原则适用核对](条文补录3801.lean#L208) · [第 4 条 · 转引依据与办理记录](条文补录14805.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L209) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 7 条 · 并列两项任务](条文补录1101.lean#L273) · [第 8 条 · 规定要求核对](条文补录1401.lean#L312) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 11 条 · 政策表述与方式](条文补录1901.lean#L349) · [第 12 条 · 义务](行为规范001.lean#L913) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 14 条 · 并列义务](条文补录401.lean#L1003) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L494) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 18 条 · 义务](行为规范001.lean#L917) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 20 条 · 义务](行为规范001.lean#L921) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 24 条 · 分项义务](条文补录301.lean#L1439) · [第 25 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L96) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 28 条 · 分项义务](条文补录301.lean#L1461) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 30 条 · 分项义务](条文补录301.lean#L1482) · [第 31 条 · 首项明确行为的选择办理](条文补录18401.lean#L147) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 33 条 · 阶段义务](条文补录501.lean#L522) · [第 34 条 · 并列三项任务](条文补录1101.lean#L286) · [第 35 条 · 逐项权限核对](条文补录4301.lean#L28) · [第 36 条 · 义务](行为规范001.lean#L925) · [第 37 条 · 罚款区间](数值规则.lean#L573) · [第 38 条 · 罚款区间](条文补录002.lean#L429) · [第 39 条 · 罚款区间](条文补录002.lean#L443) · [第 40 条 · 罚款区间](条文补录002.lean#L456) · [第 41 条 · 罚款区间](条文补录002.lean#L473) · [第 42 条 · 责令事项核对](条文补录2601.lean#L166) · [第 43 条 · 任一情形](条文补录002.lean#L486) · [第 44 条 · 罚款区间](条文补录002.lean#L503) · [第 45 条 · 法律法规转致](条文补录1001.lean#L663) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 47 条 · 何时开始施行](条文补录14201.lean#L623) |
| [昆明市知识产权促进与保护条例](原文/昆明市知识产权促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1524) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L792) · [第 6 条 · 直接负责事项](条文补录801.lean#L491) · [第 7 条 · 加强工作](条文补录1701.lean#L233) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L805) · [第 9 条 · 机构身份与应办事项记录](条文补录14807.lean#L28) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 11 条 · 层级履行核对](条文补录4701.lean#L208) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 13 条 · 义务](行为规范001.lean#L932) · [第 14 条 · 鼓励事项](条文补录1501.lean#L362) · [第 15 条 · 并列三项任务](条文补录1101.lean#L299) · [第 16 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 18 条 · 义务](行为规范001.lean#L936) · [第 19 条 · 加强工作](条文补录1701.lean#L246) · [第 20 条 · 并列四项任务](条文补录1101.lean#L312) · [第 21 条 · 鼓励事项](条文补录1501.lean#L390) · [第 22 条 · 制度建设动作核对](条文补录7201.lean#L206) · [第 23 条 · 义务](行为规范001.lean#L940) · [第 24 条 · 义务](行为规范001.lean#L944) · [第 25 条 · 义务](行为规范001.lean#L948) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 27 条 · 会同职责核对](条文补录2801.lean#L416) · [第 28 条 · 义务](行为规范001.lean#L952) · [第 29 条 · 义务](行为规范001.lean#L956) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 31 条 · 及时办理](条文补录1201.lean#L663) · [第 32 条 · 义务](行为规范001.lean#L960) · [第 33 条 · 义务](行为规范001.lean#L964) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L429) · [第 35 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 36 条 · 配合职责核对](条文补录2801.lean#L442) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 38 条 · 任一情形](条文补录002.lean#L575) · [第 39 条 · 罚款区间](数值规则.lean#L600) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 41 条 · 明列经办方与办理记录](条文补录12401.lean#L102) · [第 42 条 · 备选经办方的同案记录](条文补录12401.lean#L117) · [第 43 条 · 何时开始施行](条文补录14201.lean#L637) |
| [昆明市老年人权益保障条例](原文/昆明市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L1602) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 6 条 · 鼓励事项](条文补录1501.lean#L488) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 8 条 · 层级履行核对](条文补录4701.lean#L253) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 10 条 · 协助职责核对](条文补录2801.lean#L455) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 12 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 13 条 · 工作日数余量](条文补录002.lean#L674) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 15 条 · 同句分段核对权利与禁止](条文补录13001.lean#L48) · [第 16 条 · 限定方式与履行义务](条文补录13801.lean#L334) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 18 条 · 阶段义务](条文补录501.lean#L548) · [第 19 条 · 并列两项任务](条文补录1101.lean#L403) · [第 20 条 · 并列两项任务](条文补录1101.lean#L416) · [第 21 条 · 公示公开要求](条文补录2401.lean#L219) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L831) · [第 23 条 · 义务](行为规范001.lean#L1071) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 25 条 · 鼓励事项](条文补录1501.lean#L502) · [第 26 条 · 并列两项任务](条文补录1101.lean#L429) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 28 条 · 分句条件义务](条文补录601.lean#L612) · [第 29 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 32 条 · 年满周岁](条文补录101.lean#L506) · [第 33 条 · 义务](行为规范001.lean#L1075) · [第 34 条 · 编制文件](条文补录1601.lean#L844) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 36 条 · 结合情形核对](条文补录2701.lean#L324) · [第 37 条 · 擅自行为限制](条文补录1301.lean#L611) · [第 38 条 · 为字限定与同案行为核对](条文补录8101.lean#L116) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L516) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 41 条 · 可选行为记录](条文补录9901.lean#L164) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 43 条 · 义务](行为规范001.lean#L1079) · [第 44 条 · 加强工作](条文补录1701.lean#L298) · [第 45 条 · 年满周岁](条文补录101.lean#L519) · [第 46 条 · 支持事项](条文补录1501.lean#L530) · [第 47 条 · 村居委员会职责](条文补录701.lean#L274) · [第 48 条 · 并列两项任务](条文补录1101.lean#L442) · [第 49 条 · 层级履行核对](条文补录4701.lean#L268) · [第 50 条 · 纳入或列入事项](条文补录1601.lean#L857) · [第 51 条 · 任一情形](条文补录002.lean#L688) · [第 52 条 · 及时办理](条文补录1201.lean#L728) · [第 53 条 · 期限余量](数值规则.lean#L626) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 57 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 60 条 · 何时开始施行](条文补录14201.lean#L665) |
| [昆明市节约能源条例](原文/昆明市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258) | 46 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L101) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L100) · [第 6 条 · 开展活动](条文补录1701.lean#L311) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 8 条 · 层级履行核对](条文补录4701.lean#L283) · [第 9 条 · 义务](行为规范001.lean#L1086) · [第 10 条 · 并列义务](条文补录401.lean#L1055) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 13 条 · 分句条件义务](条文补录601.lean#L625) · [第 14 条 · 义务](行为规范001.lean#L1090) · [第 15 条 · 加强工作](条文补录1701.lean#L324) · [第 16 条 · 任一情形](条文补录002.lean#L707) · [第 17 条 · 会同办理](条文补录1201.lean#L741) · [第 18 条 · 分句条件禁止](条文补录601.lean#L638) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L883) · [第 20 条 · 义务](行为规范001.lean#L1094) · [第 21 条 · 义务](行为规范001.lean#L1098) · [第 22 条 · 义务](行为规范001.lean#L1102) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 24 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 25 条 · 阶段义务](条文补录501.lean#L561) · [第 26 条 · 行动优先性核对](条文补录2501.lean#L221) · [第 27 条 · 并列行为核对](条文补录2301.lean#L348) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L221) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L468) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 31 条 · 并列三项任务](条文补录1101.lean#L455) · [第 32 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L259) · [第 33 条 · 层级履行核对](条文补录4701.lean#L298) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 35 条 · 按项核对政策支持](条文补录9301.lean#L216) · [第 36 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 38 条 · 罚款区间](数值规则.lean#L643) · [第 39 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 40 条 · 罚款区间](条文补录002.lean#L725) · [第 41 条 · 罚款区间](条文补录002.lean#L738) · [第 42 条 · 罚款区间](条文补录002.lean#L751) · [第 43 条 · 罚款区间](条文补录002.lean#L764) · [第 44 条 · 同版引条前件](条文补录10201.lean#L84) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 46 条 · 何时开始施行](条文补录14201.lean#L679) |
| [昆明市道路交通安全条例](原文/昆明市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 3 条 · 各级职责](条文补录701.lean#L287) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录14803.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 6 条 · 鼓励事项](条文补录1501.lean#L544) · [第 7 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 9 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L164) · [第 10 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 11 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L78) · [第 12 条 · 义务](行为规范001.lean#L1109) · [第 13 条 · 义务](行为规范001.lean#L1113) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 15 条 · 直接禁止行为](条文补录14808.lean#L13) · [第 16 条 · 标准规范核对](条文补录1401.lean#L338) · [第 17 条 · 在字限定与同案行为核对](条文补录8101.lean#L146) · [第 18 条 · 义务](行为规范001.lean#L1117) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 22 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L48) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 24 条 · 义务](行为规范001.lean#L1121) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 26 条 · 分项义务](条文补录301.lean#L1619) · [第 27 条 · 分项义务](条文补录301.lean#L1644) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 30 条 · 分项义务](条文补录301.lean#L1663) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 32 条 · 分项义务](条文补录301.lean#L1683) · [第 33 条 · 阶段义务](条文补录501.lean#L574) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 35 条 · 分项义务](条文补录301.lean#L1702) · [第 36 条 · 分项义务](条文补录301.lean#L1721) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 38 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 39 条 · 禁止行为](条文补录002.lean#L777) · [第 40 条 · 禁止行为](条文补录002.lean#L796) · [第 41 条 · 年满周岁](条文补录101.lean#L532) · [第 42 条 · 同案履行及禁止核对](条文补录6001.lean#L265) · [第 43 条 · 分项义务](条文补录301.lean#L1739) · [第 44 条 · 禁止行为](条文补录002.lean#L813) · [第 45 条 · 分项义务](条文补录301.lean#L1758) · [第 46 条 · 分项义务](条文补录301.lean#L1778) · [第 47 条 · 分项义务](条文补录301.lean#L1798) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 49 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 50 条 · 任一情形](条文补录002.lean#L834) · [第 51 条 · 义务](行为规范001.lean#L1125) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 53 条 · 及时办理](条文补录1201.lean#L754) · [第 54 条 · 同案履行及禁止核对](条文补录6001.lean#L280) · [第 55 条 · 条件许可行为](条文补录901.lean#L272) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 57 条 · 可选办理方式](条文补录3101.lean#L166) · [第 58 条 · 主语或事项与履行记录](条文补录14804.lean#L30) · [第 59 条 · 首项明确行为的选择办理](条文补录18401.lean#L215) · [第 60 条 · 前件合读与选择办理](条文补录15301.lean#L785) · [第 61 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 62 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 64 条 · 义务](行为规范001.lean#L1129) · [第 65 条 · 分句条件禁止](条文补录601.lean#L703) · [第 66 条 · 分项义务](条文补录301.lean#L1818) · [第 67 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 68 条 · 条件义务](条文补录401.lean#L1068) · [第 69 条 · 条件许可行为](条文补录901.lean#L285) · [第 70 条 · 倍数罚款](条文补录101.lean#L546) · [第 71 条 · 任一情形](条文补录002.lean#L849) · [第 72 条 · 列举情形之一](条文补录301.lean#L1840) · [第 73 条 · 任一情形](条文补录002.lean#L871) · [第 74 条 · 任一情形](条文补录002.lean#L890) · [第 75 条 · 任一情形](条文补录002.lean#L907) · [第 76 条 · 任一情形](条文补录002.lean#L923) · [第 77 条 · 任一情形](条文补录002.lean#L939) · [第 78 条 · 罚款区间](条文补录002.lean#L960) · [第 79 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 80 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 81 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L198) · [第 82 条 · 罚款区间](数值规则.lean#L656) · [第 83 条 · 罚款区间](条文补录002.lean#L979) · [第 84 条 · 罚款区间](条文补录002.lean#L992) · [第 85 条 · 任一情形](条文补录002.lean#L1006) · [第 86 条 · 罚款区间](条文补录002.lean#L1021) · [第 87 条 · 前件合读与选择办理](条文补录15301.lean#L803) · [第 88 条 · 何时开始施行](条文补录14201.lean#L693) |
| [昆明市非物质文化遗产保护条例](原文/昆明市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1862) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 义务和禁令分句分别核对](条文补录10301.lean#L108) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L300) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 7 条 · 直接负责事项](条文补录801.lean#L551) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L896) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L909) · [第 12 条 · 并列行为核对](条文补录2301.lean#L362) · [第 13 条 · 普遍禁止](条文补录701.lean#L313) · [第 14 条 · 并列行为核对](条文补录2301.lean#L376) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L922) · [第 18 条 · 并列原则分项复核](条文补录5901.lean#L161) · [第 19 条 · 明示途径核对](条文补录2701.lean#L350) · [第 20 条 · 条件许可行为](条文补录901.lean#L298) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L558) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L935) · [第 23 条 · 鼓励事项](条文补录1501.lean#L572) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 27 条 · 组织实施事项](条文补录1701.lean#L337) · [第 28 条 · 层级履行核对](条文补录4701.lean#L313) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 30 条 · 罚款区间](数值规则.lean#L669) · [第 31 条 · 限期指令核对](条文补录2601.lean#L194) · [第 32 条 · 何时开始施行](条文补录002.lean#L1035) |
| [昆明市预防职务犯罪工作条例](原文/昆明市预防职务犯罪工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 4 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 6 条 · 制度运行与推行核对](条文补录14806.lean#L26) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L948) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L961) · [第 9 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 11 条 · 分项义务](条文补录301.lean#L1878) · [第 12 条 · 分项义务](条文补录301.lean#L1899) · [第 13 条 · 分项义务](条文补录301.lean#L1921) · [第 14 条 · 义务](行为规范001.lean#L1136) · [第 15 条 · 并列三项任务](条文补录1101.lean#L468) · [第 16 条 · 清单义务适用](条文补录2001.lean#L223) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 18 条 · 清单义务适用](条文补录2001.lean#L237) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 20 条 · 期限余量](数值规则.lean#L682) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L974) · [第 22 条 · 适用语境与行使权利](条文补录13801.lean#L368) · [第 23 条 · 分句条件义务](条文补录601.lean#L716) · [第 24 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 26 条 · 何时开始施行](条文补录14201.lean#L707) |
| [昆明高新技术产业开发区条例](原文/昆明高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 3 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 5 条 · 义务](行为规范001.lean#L1143) · [第 6 条 · 清单职责适用](条文补录2001.lean#L251) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 9 条 · 义务](行为规范001.lean#L1147) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 11 条 · 为字限定与同案行为核对](条文补录8101.lean#L161) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L1013) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 15 条 · 列举条件择一核对](条文补录4201.lean#L207) · [第 16 条 · 期限余量](数值规则.lean#L697) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 18 条 · 义务](行为规范001.lean#L1151) · [第 19 条 · 义务](行为规范001.lean#L1155) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 21 条 · 义务](行为规范001.lean#L1159) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 24 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 25 条 · 鼓励事项](条文补录1501.lean#L656) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 28 条 · 义务和义务分句分别核对](条文补录10301.lean#L124) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 30 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 31 条 · 追责前提及认定核对](条文补录13701.lean#L281) · [第 32 条 · 参照依据与可比性记录](条文补录13501.lean#L74) · [第 33 条 · 何时开始施行](条文补录14201.lean#L749) |
| [昆明市城市房地产交易管理条例](原文/昆明市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da4da21935) | 待核 | [原文第 44 行](原文/昆明市城市房地产交易管理条例.md?plain=1#L44) · [节选 · 适用范围](条文节选.lean#L8) |
| [昆明市森林防火条例](原文/昆明市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4cae113d1) | 待核 | [原文第 43 行](原文/昆明市森林防火条例.md?plain=1#L43) · [节选 · 适用范围](条文节选.lean#L28) |
| [昆明市气象灾害防御条例](原文/昆明市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d28d6705e) | 待核 | [原文第 25 行](原文/昆明市气象灾害防御条例.md?plain=1#L25) · [节选 · 适用范围](条文节选.lean#L48) |
