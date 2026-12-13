# 黔西南布依族苗族自治州地方性法规

[返回贵州省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 6 件**　共归档 6 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 171 / 171 个可计条号，其中 165 条涉及具体规则，另有 6 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

### [黔西南布依族苗族自治州万峰湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第三条　万峰湖保护区域按照保护与发展需要划分为保护区和控制区。保护区是指万峰湖最高蓄水位以下的区域。控制区是指保护区以外至分水岭之间根据自然环境、污染物排放、环境风险等因素划定的区域。具体范围由黔西南州人民政府划定并设立标识，向社会公布。

[第 3 条 · 万峰湖保护区域具体范围 · 查看 Lean 形式化](黔西南布依族苗族自治州万峰湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 万峰湖保护区域具体范围。州人民政府划定具体范围，设立标识并向社会公布。 -/
def boundaryAdministration (delimited marked published : Bool) : Bool :=
  delimited && marked && published

theorem boundaryAdministrationRequiresPublication (delimited marked published : Bool)
    (h : boundaryAdministration delimited marked published = true) : published = true := by
  cases delimited <;> cases marked <;> cases published <;> simp_all [boundaryAdministration]

example : boundaryAdministration true true true = true := rfl
example : boundaryAdministration true true false = false := rfl
```

</details>

> 第七条　黔西南州人民政府和万峰湖保护区域县级人民政府根据依法批准的珠江流域水生态环境保护规划和万峰湖保护实际需要，可以组织编制万峰湖生态环境保护与发展规划。
> 万峰湖生态环境保护与发展规划应当与国土空间规划、风景名胜区规划、水资源综合规划、岸线保护与利用规划等相互衔接。

[第 7 条 · 万峰湖生态环境保护与发展规划 · 查看 Lean 形式化](黔西南布依族苗族自治州万峰湖保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 万峰湖生态环境保护与发展规划。规划须与条文明列的国土空间、风景名胜区、水资源综合及岸线保护与利用规划相互衔接。 -/
def alignsWithListedPlans (spatial scenic water shoreline : Bool) : Bool :=
  spatial && scenic && water && shoreline

theorem listedPlansRequireShorelineAlignment (spatial scenic water shoreline : Bool)
    (h : alignsWithListedPlans spatial scenic water shoreline = true) : shoreline = true := by
  cases spatial <;> cases scenic <;> cases water <;> cases shoreline <;>
    simp_all [alignsWithListedPlans]

example : alignsWithListedPlans true true true true = true := rfl
example : alignsWithListedPlans true true false true = false := rfl
```

</details>

### [黔西南布依族苗族自治州人民防空工程维护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d)

索引公布日 2023-12-14，施行日 2024-01-01。

> 第一条　为了加强和规范人民防空工程维护管理工作，促进新型城镇化发展，确保人民防空工程的战时防护能力，保护人民群众生命财产安全，根据《中华人民共和国民法典》《中华人民共和国人民防空法》《贵州省人民防空条例》等法律、法规的规定，结合自治州实际，制定本条例。

[第 1 条 · 立法目的与依据 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的与依据。规范维护管理、促进新型城镇化并保护人民生命财产，依据有关法律法规并结合自治州实际。 -/
def civilDefenseMaintenanceEnactment (standardizesMaintenance promotesUrbanization preservesProtectiveCapacity protectsLifeAndProperty basedOnApplicableLaw reflectsLocalConditions : Bool) : Bool :=
  standardizesMaintenance && promotesUrbanization && preservesProtectiveCapacity && protectsLifeAndProperty && basedOnApplicableLaw && reflectsLocalConditions

theorem civilDefenseMaintenanceEnactmentIff (standardizesMaintenance promotesUrbanization preservesProtectiveCapacity protectsLifeAndProperty basedOnApplicableLaw reflectsLocalConditions : Bool) :
    civilDefenseMaintenanceEnactment standardizesMaintenance promotesUrbanization preservesProtectiveCapacity protectsLifeAndProperty basedOnApplicableLaw reflectsLocalConditions = true ↔ standardizesMaintenance = true ∧ promotesUrbanization = true ∧ preservesProtectiveCapacity = true ∧ protectsLifeAndProperty = true ∧ basedOnApplicableLaw = true ∧ reflectsLocalConditions = true := by
  simp [civilDefenseMaintenanceEnactment, Bool.and_eq_true, and_assoc]

example : civilDefenseMaintenanceEnactment true true true true true true = true := by decide
example : civilDefenseMaintenanceEnactment false true true true true true = false := by decide
example : civilDefenseMaintenanceEnactment true false true true true true = false := by decide
example : civilDefenseMaintenanceEnactment true true false true true true = false := by decide
example : civilDefenseMaintenanceEnactment true true true false true true = false := by decide
example : civilDefenseMaintenanceEnactment true true true true false true = false := by decide
example : civilDefenseMaintenanceEnactment true true true true true false = false := by decide
```

</details>

> 第二条　自治州行政区域内各类人民防空工程及其附属设施的维护管理工作，适用本条例。
> 人民防空工程包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室。
> 本条例所称人民防空工程维护管理是指对人民防空工程进行维修、保养、保护的计划、组织、指导和监督。

[第 2 条 · 维护管理适用范围 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护管理适用范围。自治州内各类人防工程及附属设施的维修、保养、保护的组织监督等管理工作受条例约束。 -/
inductive MaintainedProperty where
  | coveredProject | attachedFacility | other
  deriving DecidableEq
def civilDefenseMaintenanceScope (inPrefecture maintenanceManagement : Bool) (property : MaintainedProperty) : Bool :=
  inPrefecture && maintenanceManagement && (property != .other)
theorem civilDefenseMaintenanceScopeIff (inPrefecture maintenanceManagement : Bool) :
    civilDefenseMaintenanceScope inPrefecture maintenanceManagement .attachedFacility = true ↔
    inPrefecture = true ∧ maintenanceManagement = true := by
  simp [civilDefenseMaintenanceScope, Bool.and_eq_true]
example : civilDefenseMaintenanceScope true true .attachedFacility = true := by decide
example : civilDefenseMaintenanceScope false true .attachedFacility = false := by decide
```

</details>

> 第三条　城市新建民用建筑，应当依照法律、法规和有关规定修建防空地下室。因地质、地形等客观条件限制不宜修建的，建设单位经依法报请人民防空主管部门批准，可以不修建防空地下室，但应当缴纳易地建设费，由人民防空主管部门统一规划修建公用的人民防空工程。

[第 3 条 · 建造义务与易地建设 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建造义务与易地建设。新建民用建筑原则上依法修建；客观不宜并经批准可不建，但要缴纳易地建设费，主管部门统一规划修建。 -/
inductive CivilDefenseConstructionDuty where
  | build | payRelocationAndAuthorityPlansPublicWorks | outsideScope
  deriving DecidableEq
def civilDefenseConstructionDuty (newUrbanCivilBuilding objectivelyUnsuitable approved : Bool) :
    CivilDefenseConstructionDuty :=
  if newUrbanCivilBuilding then
    if objectivelyUnsuitable && approved then .payRelocationAndAuthorityPlansPublicWorks else .build
  else .outsideScope
theorem approvedAlternativeConstructionDuty (objectivelyUnsuitable approved : Bool) :
    civilDefenseConstructionDuty true objectivelyUnsuitable approved = .payRelocationAndAuthorityPlansPublicWorks ↔
    objectivelyUnsuitable = true ∧ approved = true := by
  cases objectivelyUnsuitable <;> cases approved <;> decide
example : civilDefenseConstructionDuty true true true = .payRelocationAndAuthorityPlansPublicWorks := by decide
example : civilDefenseConstructionDuty true true false = .build := by decide
```

</details>

> 第四条　县级以上人民政府人民防空主管部门负责监督检查、指导本行政区域内的人民防空工程维护管理工作。
> 县级以上人民政府发展和改革、工业和信息化、公安、财政、自然资源、住房和城乡建设、卫生健康、应急管理、国有资产监督管理、消防救援等部门，应当在各自的职责范围内依法开展人民防空工程维护管理监督检查工作。
> 乡镇人民政府、街道办事处应当协助有关部门开展人民防空工程维护管理监督检查工作。

[第 4 条 · 监督管理行政分工 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理行政分工。县级以上主管部门监督检查并指导，同级相关部门依法依职监督，乡镇和街道协助。 -/
def civilDefenseAuthorityAllocation (countyOrHigherCivilDefenseInspectsAndGuides relatedDepartmentsActWithinRemits townshipAndSubdistrictAssist : Bool) : Bool :=
  countyOrHigherCivilDefenseInspectsAndGuides && relatedDepartmentsActWithinRemits && townshipAndSubdistrictAssist

theorem civilDefenseAuthorityAllocationIff (countyOrHigherCivilDefenseInspectsAndGuides relatedDepartmentsActWithinRemits townshipAndSubdistrictAssist : Bool) :
    civilDefenseAuthorityAllocation countyOrHigherCivilDefenseInspectsAndGuides relatedDepartmentsActWithinRemits townshipAndSubdistrictAssist = true ↔ countyOrHigherCivilDefenseInspectsAndGuides = true ∧ relatedDepartmentsActWithinRemits = true ∧ townshipAndSubdistrictAssist = true := by
  simp [civilDefenseAuthorityAllocation, Bool.and_eq_true, and_assoc]

example : civilDefenseAuthorityAllocation true true true = true := by decide
example : civilDefenseAuthorityAllocation false true true = false := by decide
example : civilDefenseAuthorityAllocation true false true = false := by decide
example : civilDefenseAuthorityAllocation true true false = false := by decide
```

</details>

> 第五条　县级以上人民政府应当按照长期准备、重点建设、平战结合要求，组织修建能够适应战时使用需要的人民防空指挥工程、公用的人员掩蔽工程和疏散干道工程及附属设施。
> 支持鼓励企业事业组织、社会团体和个人投资修建人民防空工程，并按照规定享受优惠政策。

[第 5 条 · 建设组织和优惠政策 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设组织和优惠政策。县级以上政府组织建设适用工程，支持企业事业组织、社会团体和个人投资并按规定给予优惠。 -/
def civilDefenseConstructionGovernance (countyOrHigherGovernmentOrganizes longTermPreparation focusedConstruction integratedPeaceAndWartimeUse supportsEligiblePrivateAndCivicInvestment appliesPreferentialPoliciesUnderRules : Bool) : Bool :=
  countyOrHigherGovernmentOrganizes && longTermPreparation && focusedConstruction && integratedPeaceAndWartimeUse && supportsEligiblePrivateAndCivicInvestment && appliesPreferentialPoliciesUnderRules

theorem civilDefenseConstructionGovernanceIff (countyOrHigherGovernmentOrganizes longTermPreparation focusedConstruction integratedPeaceAndWartimeUse supportsEligiblePrivateAndCivicInvestment appliesPreferentialPoliciesUnderRules : Bool) :
    civilDefenseConstructionGovernance countyOrHigherGovernmentOrganizes longTermPreparation focusedConstruction integratedPeaceAndWartimeUse supportsEligiblePrivateAndCivicInvestment appliesPreferentialPoliciesUnderRules = true ↔ countyOrHigherGovernmentOrganizes = true ∧ longTermPreparation = true ∧ focusedConstruction = true ∧ integratedPeaceAndWartimeUse = true ∧ supportsEligiblePrivateAndCivicInvestment = true ∧ appliesPreferentialPoliciesUnderRules = true := by
  simp [civilDefenseConstructionGovernance, Bool.and_eq_true, and_assoc]

example : civilDefenseConstructionGovernance true true true true true true = true := by decide
example : civilDefenseConstructionGovernance false true true true true true = false := by decide
example : civilDefenseConstructionGovernance true false true true true true = false := by decide
example : civilDefenseConstructionGovernance true true false true true true = false := by decide
example : civilDefenseConstructionGovernance true true true false true true = false := by decide
example : civilDefenseConstructionGovernance true true true true false true = false := by decide
example : civilDefenseConstructionGovernance true true true true true false = false := by decide
```

</details>

> 第六条　除国防战备需要外，具有下列情形之一的，可以不修建防空地下室、不缴纳易地建设费：
> （一）工业厂房及附属配套设施等工业生产性建筑；
> （二）总建筑面积2000平方米以下的非居民住宅；
> （三）军队、武警部队营房设施；
> （四）法律、法规以及国家和省规定的其他情形。

[第 6 条 · 免建免缴情形 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免建免缴情形。无国防战备需要时，具备工业生产建筑、总建面二千平方米以下的非居民住宅、部队营房或另有规定任一情形可免建免缴。 -/
def civilDefenseWaiver (readinessRequires industrial nonresidential barracks otherExemption : Bool)
    (totalArea : Nat) : Bool :=
  !readinessRequires && (industrial || (nonresidential && decide (totalArea ≤ 2000)) || barracks || otherExemption)
theorem readinessPrecludesWaiver (industrial nonresidential barracks otherExemption : Bool) (totalArea : Nat) :
    civilDefenseWaiver true industrial nonresidential barracks otherExemption totalArea = false := by
  simp [civilDefenseWaiver]
example : civilDefenseWaiver false false true false false 2000 = true := by decide
example : civilDefenseWaiver false false true false false 2001 = false := by decide
example : civilDefenseWaiver true true false false false 100 = false := by decide
```

</details>

> 第七条　人民防空工程的所有权归属，依照《中华人民共和国民法典》等法律的规定确定。人民防空工程可以依法办理不动产登记，不动产登记机构应当在不动产登记簿和附栏注明人民防空工程。

[第 7 条 · 不动产登记 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不动产登记。适用登记注明义务时，登记簿和附栏均须注明。 -/
def designationRecorded (register annex : Bool) : Bool :=
  register && annex

theorem annotation_requires_annex (register : Bool) :
    designationRecorded register false = false := by
  cases register <;> rfl

example : designationRecorded true true = true := rfl
example : designationRecorded false true = false := rfl
```

</details>

> 第八条　人民防空工程的投资人是人民防空工程维护管理责任人，投资人与其他管理人、使用人另有约定的除外。
> 人民防空工程的维护管理经费由人民防空工程维护管理责任人承担。

[第 8 条 · 维护管理责任与费用 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护管理责任与费用。默认投资人承担责任，另有约定时从其约定；维护管理费用由所确定责任人承担。 -/
def responsibleForMaintenanceAndCost {Person : Type} (investor : Person) (agreement : Option Person) :
    Person × Person :=
  let responsible := agreement.getD investor
  (responsible, responsible)
theorem civilDefenseInvestorDefault {Person : Type} (investor : Person) :
    responsibleForMaintenanceAndCost investor none = (investor, investor) := by rfl
example : responsibleForMaintenanceAndCost 1 (some 2) = (2, 2) := by decide
example : responsibleForMaintenanceAndCost 1 (some 2) ≠ (1, 1) := by decide
```

</details>

> 第九条　人民防空工程维护管理责任人应当按照国家和省有关标准和规范，保持人民防空工程及其附属设施完好，确保人民防空工程处于良好使用状态，并符合下列要求：
> （一）工程结构及构件完好，工程无渗漏，构配件无破损、严重锈蚀等现象；
> （二）通风与空调、给排水、电气、通信、消防等系统运行正常；
> （三）防护、消防、防水、防汛等设施设备性能良好；
> （四）室内空气质量等符合国家和地方相关标准；
> （五）进出道路通畅，孔口伪装和地面附属设施完好；
> （六）工程平战转换所需的材料及预制构件，有专门地点存放并保持状态良好；
> （七）与备案的竣工验收文件一致，无擅自开洞、分隔内部空间和改变设计功能；
> （八）国家和省规定的其他要求。

[第 9 条 · 维护责任的行政合规节选 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护责任的行政合规节选。责任人依国家省级标准检查设施、使用状态和档案一致性，遵守不得擅自变更及其他法定要求。 -/
def civilDefenseMaintenanceGovernance (followsNationalAndProvincialStandards maintainsServiceableFacilities matchesFiledCompletionAcceptanceRecords noUnauthorizedAlteration meetsOtherApplicableRequirements : Bool) : Bool :=
  followsNationalAndProvincialStandards && maintainsServiceableFacilities && matchesFiledCompletionAcceptanceRecords && noUnauthorizedAlteration && meetsOtherApplicableRequirements

theorem civilDefenseMaintenanceGovernanceIff (followsNationalAndProvincialStandards maintainsServiceableFacilities matchesFiledCompletionAcceptanceRecords noUnauthorizedAlteration meetsOtherApplicableRequirements : Bool) :
    civilDefenseMaintenanceGovernance followsNationalAndProvincialStandards maintainsServiceableFacilities matchesFiledCompletionAcceptanceRecords noUnauthorizedAlteration meetsOtherApplicableRequirements = true ↔ followsNationalAndProvincialStandards = true ∧ maintainsServiceableFacilities = true ∧ matchesFiledCompletionAcceptanceRecords = true ∧ noUnauthorizedAlteration = true ∧ meetsOtherApplicableRequirements = true := by
  simp [civilDefenseMaintenanceGovernance, Bool.and_eq_true, and_assoc]

example : civilDefenseMaintenanceGovernance true true true true true = true := by decide
example : civilDefenseMaintenanceGovernance false true true true true = false := by decide
example : civilDefenseMaintenanceGovernance true false true true true = false := by decide
example : civilDefenseMaintenanceGovernance true true false true true = false := by decide
example : civilDefenseMaintenanceGovernance true true true false true = false := by decide
example : civilDefenseMaintenanceGovernance true true true true false = false := by decide
```

</details>

> 第十条　人民防空工程维护管理责任人是单位的，应当指定专人负责维护管理工作，建立健全岗位责任、定期检查维修保养、安全管理、消防管理、技能培训、档案管理等制度，按照人民防空工程维护管理技术规范执行维护保养措施。
> 维护管理责任单位变更的，原责任单位应当向新责任单位衔接落实维护管理工作，移交管理档案等资料，并报人民防空主管部门备案。

[第 10 条 · 单位维护制度及移交 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L212)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位维护制度及移交。责任人系单位时须设专人和管理制度、依规范维保；变更时原单位须衔接、移交资料并备案。 -/
def organizationMaintenanceCompliance (isOrganization designatedPerson systemsAndStandards : Bool) : Bool :=
  !isOrganization || (designatedPerson && systemsAndStandards)
def maintenanceHandoffCompliance (responsibleUnitChanges transitionComplete recordsTransferred filed : Bool) : Bool :=
  !responsibleUnitChanges || (transitionComplete && recordsTransferred && filed)
theorem maintenanceResponsibilityHandoffIff (transitionComplete recordsTransferred filed : Bool) :
    maintenanceHandoffCompliance true transitionComplete recordsTransferred filed = true ↔
    transitionComplete = true ∧ recordsTransferred = true ∧ filed = true := by
  simp [maintenanceHandoffCompliance, Bool.and_eq_true, and_assoc]
example : maintenanceHandoffCompliance true true true true = true := by decide
example : maintenanceHandoffCompliance true true true false = false := by decide
example : organizationMaintenanceCompliance true false true = false := by decide
```

</details>

> 第十一条　任何单位和个人不得有下列行为：
> （一）侵占、毁坏或者擅自改造、拆除人民防空工程及其附属设施；
> （二）向人民防空工程内排放污水、废气，倾倒垃圾或者其他废弃物；
> （三）在人民防空工程进出道路、孔口、出入口、口部专用通道设置障碍；
> （四）在危及人民防空工程及设施设备安全使用的范围内采石、挖砂、爆破、打桩、取土、伐木、破坏植被、修建地面或者地下建筑；
> （五）在人民防空工程内生产、经营或者储存易燃、易爆、剧毒、放射性和腐蚀性物品；
> （六）其他危害人民防空工程安全和防护功能的行为。

[第 11 条 · 维护安全禁止范围 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L230)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护安全禁止范围。按条文归类设施侵害、排放倾倒、设障、危及工程安全、违规危险品活动及其他危害行为。 -/
inductive CivilDefenseProhibitedConduct where
  | interferenceWithFacilities | dischargeOrDumping | obstruction | dangerousWork
  | dangerousMaterialsActivity | otherHarmfulConduct | unrelated
  deriving DecidableEq
def civilDefenseConductBanned (conduct : CivilDefenseProhibitedConduct) : Bool :=
  conduct != .unrelated
theorem civilDefenseDischargeProhibited : civilDefenseConductBanned .dischargeOrDumping = true := by decide
example : civilDefenseConductBanned .obstruction = true := by decide
example : civilDefenseConductBanned .unrelated = false := by decide
```

</details>

> 第十二条　除涉密的专项人民防空工程外，鼓励支持单位或者个人在不影响防护功能的前提下，按照有关规定开发利用人民防空工程，实行平战结合。
> 人民防空工程平时由投资人、管理人或者使用人使用管理，收益归其所有。平时利用人民防空工程，不得损坏人民防空工程及其附属设施，不得妨碍平战转换。

[第 12 条 · 平时利用、收益及约束 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L251)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时利用、收益及约束。非涉密专项工程依法使用且不影响防护功能时受鼓励；投资管理使用主体平时使用管理并取得收益，不得损坏设施或妨碍转换。 -/
def encouragesPeacetimeUse (secretSpecialProject compliesWithRules preservesProtectiveFunction : Bool) : Bool :=
  !secretSpecialProject && compliesWithRules && preservesProtectiveFunction
def peacetimeManagementAndRevenue (investor manager user : Bool) : Bool := investor || manager || user
def peacetimeUseComplies (damagesFacility hindersConversion : Bool) : Bool := !damagesFacility && !hindersConversion
theorem peacetimeUseConditions (secretSpecialProject compliesWithRules preservesProtectiveFunction : Bool) :
    encouragesPeacetimeUse secretSpecialProject compliesWithRules preservesProtectiveFunction = true ↔
    secretSpecialProject = false ∧ compliesWithRules = true ∧ preservesProtectiveFunction = true := by
  cases secretSpecialProject <;> cases compliesWithRules <;> cases preservesProtectiveFunction <;> decide
example : encouragesPeacetimeUse false true true = true := by decide
example : encouragesPeacetimeUse true true true = false := by decide
example : peacetimeUseComplies false true = false := by decide
```

</details>

> 第十三条　人民防空工程在战时或者抢险、救灾等紧急状态下，由政府统一调配使用，任何单位和个人应当服从，不得阻挠和干涉。

[第 13 条 · 应急统一调配 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L269)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急统一调配。战时、抢险救灾等紧急状态由政府统一调配，单位个人应服从、不得妨碍干涉。 -/
def emergencyAllocationCompliance (wartime emergency governmentAllocates obeys noObstructionOrInterference : Bool) : Bool :=
  !(wartime || emergency) || (governmentAllocates && obeys && noObstructionOrInterference)
theorem emergencyCivilDefenseAllocationIff (governmentAllocates obeys noObstructionOrInterference : Bool) :
    emergencyAllocationCompliance false true governmentAllocates obeys noObstructionOrInterference = true ↔
    governmentAllocates = true ∧ obeys = true ∧ noObstructionOrInterference = true := by
  simp [emergencyAllocationCompliance, Bool.and_eq_true, and_assoc]
example : emergencyAllocationCompliance false true true true true = true := by decide
example : emergencyAllocationCompliance true false true true false = false := by decide
```

</details>

> 第十四条　人民防空主管部门以及相关部门履行监督检查职责时，有权采取下列措施，人民防空工程维护管理责任人应当予以配合：
> （一）进入人民防空工程实地检查指导，查看工程维护管理情况、维修保养记录以及相关档案资料；
> （二）要求维护管理责任人就维护管理、安全使用等有关问题作出解释或者说明；
> （三）对检查中发现的事故隐患，责令限期整改排除；
> （四）制止危害或者影响人民防空工程安全和防护功能行为。
> 监督检查中发现的重大事故隐患，在排除过程中无法保证安全的，维护管理责任人应当划定危险警示区域，并确保其他部分安全使用。

[第 14 条 · 监督检查程序及重大隐患责任 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L283)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查程序及重大隐患责任。检查部门依法进行现场检查、查档、要求说明、责令整改和制止；责任人配合，符合重大隐患且排除中无法保证安全时须划定警示区并保证其他区域安全。 -/
def majorHazardCompliance (majorHazard safetyCannotBeEnsured warningArea otherAreasSafe : Bool) : Bool :=
  !(majorHazard && safetyCannotBeEnsured) || (warningArea && otherAreasSafe)
def inspectionProceduralCompliance (authorityActsWithinRemit responsiblePersonCooperates : Bool) : Bool :=
  authorityActsWithinRemit && responsiblePersonCooperates
theorem majorHazardWarningAreaIff (warningArea otherAreasSafe : Bool) :
    majorHazardCompliance true true warningArea otherAreasSafe = true ↔
    warningArea = true ∧ otherAreasSafe = true := by
  simp [majorHazardCompliance, Bool.and_eq_true]
example : majorHazardCompliance true true true true = true := by decide
example : majorHazardCompliance true true true false = false := by decide
```

</details>

> 第十五条　违反本条例第十一条第一项至第四项规定的，由县级以上人民政府人民防空主管部门给予警告，责令限期改正，对个人并可处以1000元以上5000元以下罚款，对单位并可处以1万元以上5万元以下罚款；造成损失的，应当依法赔偿。

[第 15 条 · 行政罚款数额 · 查看 Lean 形式化](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政罚款数额。如决定并处罚款，个人和单位分别适用各自的含端点金额区间。 -/
def fineWithinRange (isEntity : Bool) (yuan : Nat) : Bool :=
  if isEntity then decide (10000 ≤ yuan ∧ yuan ≤ 50000)
  else decide (1000 ≤ yuan ∧ yuan ≤ 5000)

theorem individual_ceiling_excludes_entity :
    fineWithinRange false 5000 = true ∧ fineWithinRange true 5000 = false := by
  decide

example : fineWithinRange true 50000 = true := rfl
example : fineWithinRange false 999 = false := rfl
```

</details>

### [黔西南布依族苗族自治州农民工人身损害救助服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0)

索引公布日 2024-11-29，施行日 2025-01-01。

> 第七条　实行农民工人身损害救助服务申请首问负责制。各级人民政府及有关部门和单位直接收到申请人救助服务申请的，应当予以登记，并按照下列规定作出处理：
> （一）属于本部门、本单位救助服务职责范围的，应当及时受理并组织开展救助服务；
> （二）属于其他有关部门、单位职责范围的，应当移送人力资源和社会保障部门，人力资源和社会保障部门应当在5个工作日内受理、分流、转办。

[第 7 条 · 直接收到申请时的登记和分流 · 查看 Lean 形式化](黔西南布依族苗族自治州农民工人身损害救助服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接收到申请时的登记和分流。按职责归属区分受理与移送，移送后人社部门有五个工作日办理 -/
def directApplicationCompliant
    (registered ownDuty timelyService referred routed : Bool)
    (routingWorkdays : Nat) : Prop :=
  registered = true ∧
    (if ownDuty then timelyService = true
     else referred = true ∧ routed = true ∧ routingWorkdays ≤ 5)

theorem transferWithinFive (registered timelyService referred routed : Bool) (days : Nat)
    (h : directApplicationCompliant registered false timelyService referred routed days) :
    days ≤ 5 := h.2.2.2

example : directApplicationCompliant true false false true true 5 := by
  unfold directApplicationCompliant
  decide

example : ¬ directApplicationCompliant true false false true true 6 := by
  unfold directApplicationCompliant
  decide
```

</details>

> 第八条　接到分流承办救助服务申请的部门、单位，对属于本部门、本单位职责范围的，应当在30日内或者在有关法律法规规定的期限内组织开展救助服务，并向转办的人力资源和社会保障部门书面报送情况；对不属于本部门、本单位职责范围的，应当自收到申请之日起3个工作日内提出异议，并说明理由。由转办的人力资源和社会保障部门报请县级以上人民政府明确办理单位。

[第 8 条 · 分流承办后的期限与反馈 · 查看 Lean 形式化](黔西南布依族苗族自治州农民工人身损害救助服务条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分流承办后的期限与反馈。职责范围内按适用期限开展并书面反馈，职责范围外三工作日内说明异议理由 -/
def routedApplicationCompliant (ownDuty : Bool) (statutoryDays : Option Nat)
    (serviceDays objectionWorkdays : Nat)
    (writtenReport objected explained referredForDesignation : Bool) : Prop :=
  if ownDuty then serviceDays ≤ statutoryDays.getD 30 ∧ writtenReport = true
  else objectionWorkdays ≤ 3 ∧ objected = true ∧ explained = true ∧
    referredForDesignation = true

theorem defaultServiceDeadline (days objectionDays : Nat)
    (reported objected explained referred : Bool)
    (h : routedApplicationCompliant true none days objectionDays
      reported objected explained referred) :
    days ≤ 30 ∧ reported = true := h

example : routedApplicationCompliant true (some 40) 38 0 true false false false := by
  unfold routedApplicationCompliant
  decide

example : ¬ routedApplicationCompliant false none 0 4 false true true true := by
  unfold routedApplicationCompliant
  decide
```

</details>

### [黔西南布依族苗族自治州反餐饮浪费条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500)

索引公布日 2025-08-18，施行日 2025-10-01。

> 第十七条　违反本条例第八条第一款第三项规定，餐饮服务经营者未主动对消费者进行防止食品浪费提示提醒的，由市场监督管理部门或者县级以上人民政府指定的部门责令改正，给予警告。
> 违反本条例第八条第二款规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由市场监督管理部门或者县级以上人民政府指定的部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。

[第 17 条 · 第二款 · 查看 Lean 形式化](黔西南布依族苗族自治州反餐饮浪费条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。经营者诱导或误导消费者超量点餐并造成明显浪费时责令改正、给予警告；拒不改正时另处罚款。 -/
def article17Fine (induced misled excessive obviousWaste refused : Bool) (yuan : Nat) : Prop :=
  (induced || misled) = true ∧ excessive = true ∧ obviousWaste = true ∧
    refused = true ∧ 1000 ≤ yuan ∧ yuan ≤ 10000

theorem article17FineEndpoints (induced misled : Bool) (h : (induced || misled) = true) :
    article17Fine induced misled true true true 1000 ∧
    article17Fine induced misled true true true 10000 := by
  exact ⟨⟨h, rfl, rfl, rfl, by decide, by decide⟩,
    ⟨h, rfl, rfl, rfl, by decide, by decide⟩⟩

example : article17Fine false true true true true 5000 := by
  unfold article17Fine
  decide

example : ¬ article17Fine true false true true false 5000 := by
  unfold article17Fine
  decide
```

</details>

> 第十八条　违反本条例第十条规定，设有食堂的单位未制定或者未实施防止食品浪费措施的，由县级以上人民政府指定的部门责令改正，给予警告。

[第 18 条 · 全文 · 查看 Lean 形式化](黔西南布依族苗族自治州反餐饮浪费条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。设有食堂的单位未制定或未实施防浪费措施，由指定部门责令改正并给予警告。 -/
def article18CorrectionAndWarning (hasCanteen formulated implemented : Bool) : Bool :=
  hasCanteen && (!formulated || !implemented)

theorem article18FailureToImplement (formulated : Bool) :
    article18CorrectionAndWarning true formulated false = true := by
  cases formulated <;> rfl

example : article18CorrectionAndWarning true false true = true := rfl
example : article18CorrectionAndWarning true true true = false := rfl
```

</details>

> 第二十一条　本条例自2025年10月1日起施行。

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [黔西南布依族苗族自治州古茶树资源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e)

索引公布日 2017-10-13，施行日 2017-12-01。

> 第十条　符合下列条件的单位和个人，由县级以上人民政府给予奖励：
> （一）对古茶树资源保护做出突出贡献的；
> （二）研究和合理开发利用古茶树资源取得显著成绩的；
> （三）对破坏古茶树资源的行为依法制止、检举，经查证属实的，或者协助有关部门查处破坏古茶树资源行为有功的。

[第 10 条 · 古茶树资源保护奖励 · 查看 Lean 形式化](黔西南布依族苗族自治州古茶树资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树资源保护奖励。突出保护贡献、研究和合理开发利用显著成绩、经查证属实的依法制止或检举、协助查处有功均可触发奖励。 -/
def qualifiesForReward
    (outstandingProtection significantResearchAndUse lawfulInterventionOrReport
      verified meritoriousAssistance : Bool) : Bool :=
  outstandingProtection || significantResearchAndUse ||
    (lawfulInterventionOrReport && verified) || meritoriousAssistance

theorem reward_requires_verification_without_other_grounds (reported verified : Bool) :
    qualifiesForReward false false reported verified false = (reported && verified) := by
  cases reported <;> cases verified <;> rfl

example : qualifiesForReward false false true true false = true := rfl
example : qualifiesForReward false false true false false = false := rfl
```

</details>

> 第十一条　县级人民政府应当在古茶树集中分布区域和濒危古茶树分布点划定保护范围，确定保护对象，设立保护标志。
> 集体林内古茶树由所在乡（镇）人民政府、街道办事处设立保护标志。
> 上述土地范围外的古茶树由县级林业主管部门设立保护标志。

[第 11 条 · 保护标志设立 · 查看 Lean 形式化](黔西南布依族苗族自治州古茶树资源保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护标志设立。按古茶树是否位于集体林确定设立保护标志的机关，并按集中分布或濒危分布确定县级人民政府的划定职责。 -/
inductive SignAuthority where
  | townshipOrSubdistrict
  | countyForestry

def signAuthority (collectiveForest : Bool) : SignAuthority :=
  if collectiveForest then .townshipOrSubdistrict else .countyForestry

def countyMustDesignate (concentrated endangeredSite : Bool) : Bool :=
  concentrated || endangeredSite

theorem endangered_site_requires_designation (concentrated : Bool) :
    countyMustDesignate concentrated true = true := by
  cases concentrated <;> rfl

example : countyMustDesignate false false = false := rfl
example : countyMustDesignate false true = true := rfl
example : signAuthority true = .townshipOrSubdistrict := rfl
example : signAuthority false = .countyForestry := rfl
```

</details>

> 第十四条　鼓励合法利用古茶树种质资源通过驯化、育种，培育新优茶品种。
> 鼓励、支持、依法利用四球茶、坡柳茶、七舍茶、八步茶等具有显明地方特色的古茶树资源开发高端特色茶产品。

[第 14 条 · 古茶树种质合法利用的支持 · 查看 Lean 形式化](黔西南布依族苗族自治州古茶树资源保护条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树种质合法利用的支持。依法利用古茶树种质培育新优茶；对所列地方特色古茶树资源开发高端特色茶产品给予鼓励和支持。 -/
def encouragesTeaVarietyDevelopment (ancientTeaGermplasm lawfulUse developsQualityVarieties : Bool) : Bool :=
  ancientTeaGermplasm && lawfulUse && developsQualityVarieties
def localTeaProductSupport (distinctiveRegionalAncientTea lawfulUse developsHighEndSpecialty : Bool) : Bool :=
  distinctiveRegionalAncientTea && lawfulUse && developsHighEndSpecialty
theorem localTeaSupportIff (distinctiveRegionalAncientTea lawfulUse developsHighEndSpecialty : Bool) :
    localTeaProductSupport distinctiveRegionalAncientTea lawfulUse developsHighEndSpecialty = true ↔
    distinctiveRegionalAncientTea = true ∧ lawfulUse = true ∧ developsHighEndSpecialty = true := by
  simp [localTeaProductSupport, Bool.and_eq_true, and_assoc]
example : localTeaProductSupport true true true = true := by decide
example : localTeaProductSupport true false true = false := by decide
```

</details>

### [黔西南布依族苗族自治州立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd)

按索引 2025-04-23 公布版本，2025-05-01 施行。

> 第二十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后，将地方性法规草案及其说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 25 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](黔西南布依族苗族自治州立法条例.lean#L13)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黔西南布依族苗族自治州万峰湖保护条例](原文/黔西南布依族苗族自治州万峰湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14007.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14009.lean#L12) · [3](黔西南布依族苗族自治州万峰湖保护条例.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录14021.lean#L11) · [第 6 条 · 机构身份与应办事项记录](条文补录14012.lean#L10) · [7](黔西南布依族苗族自治州万峰湖保护条例.lean#L26) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 9 条 · 限定方式与选择办理](条文补录14021.lean#L28) · [第 10 条 · 适用语境与履行义务](条文补录14021.lean#L45) · [第 11 条 · 机构身份与应办事项记录](条文补录14012.lean#L28) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 13 条 · 机构身份与应办事项记录](条文补录14012.lean#L46) · [第 14 条 · 适用语境与履行义务](条文补录14021.lean#L62) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 机构身份与应办事项记录](条文补录14012.lean#L64) · [第 17 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 20 条 · 责令事项及前提核对](条文补录14005.lean#L11) · [第 21 条 · 责令事项及前提核对](条文补录14005.lean#L29) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 23 条 · 处理依据转引核对](条文补录14005.lean#L47) · [第 24 条 · 何时开始施行](条文补录14201.lean#L14) |
| [黔西南布依族苗族自治州人民防空工程维护管理条例](原文/黔西南布依族苗族自治州人民防空工程维护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d) | 18 | [1](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L52) · [2](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L72) · [3](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L91) · [4](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L111) · [5](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L130) · [6](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L151) · [7](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L11) · [8](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L170) · [9](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L185) · [10](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L212) · [11](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L230) · [12](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L251) · [13](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L269) · [14](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L283) · [15](黔西南布依族苗族自治州人民防空工程维护管理条例.lean#L26) · [第 16 条 · 处理依据转引核对](条文补录14005.lean#L65) · [第 17 条 · 转引依据与办理记录](条文补录14010.lean#L10) · [第 18 条 · 何时开始施行](条文补录14201.lean#L28) |
| [黔西南布依族苗族自治州农民工人身损害救助服务条例](原文/黔西南布依族苗族自治州农民工人身损害救助服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14007.lean#L29) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14009.lean#L30) · [第 3 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14012.lean#L82) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 6 条 · 适用语境与履行义务](条文补录14021.lean#L79) · [7](黔西南布依族苗族自治州农民工人身损害救助服务条例.lean#L11) · [8](黔西南布依族苗族自治州农民工人身损害救助服务条例.lean#L37) · [第 9 条 · 完整前件与指定办理分支](条文补录14004.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14012.lean#L100) · [第 11 条 · 机构身份与可选事项记录](条文补录14012.lean#L118) · [第 12 条 · 转引依据与办理记录](条文补录14010.lean#L26) · [第 13 条 · 适用语境与履行义务](条文补录14021.lean#L96) · [第 14 条 · 正向行为及其限定核对](条文补录14018.lean#L12) · [第 15 条 · 同句分段核对权利与权利](条文补录14015.lean#L12) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 18 条 · 适用语境与履行义务](条文补录14021.lean#L113) · [第 19 条 · 完整前件与可选分支](条文补录14004.lean#L28) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 21 条 · 适用语境与履行义务](条文补录14021.lean#L130) · [第 22 条 · 列举情形择一核对](条文补录14002.lean#L11) · [第 23 条 · 参照依据与可比性记录](条文补录14010.lean#L42) · [第 24 条 · 处理依据转引核对](条文补录14005.lean#L83) · [第 25 条 · 何时开始施行](条文补录14201.lean#L42) |
| [黔西南布依族苗族自治州反餐饮浪费条例](原文/黔西南布依族苗族自治州反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990985a72a5500) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14007.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14020.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14012.lean#L136) · [第 5 条 · 机构身份与应办事项记录](条文补录14012.lean#L154) · [第 6 条 · 机构身份与应办事项记录](条文补录14012.lean#L172) · [第 7 条 · 指定主体实际经办的核对](条文补录14011.lean#L10) · [第 8 条 · 机构身份与禁止事项记录](条文补录14012.lean#L190) · [第 9 条 · 完整前件与应办分支](条文补录14004.lean#L45) · [第 10 条 · 机构身份与应办事项记录](条文补录14012.lean#L208) · [第 11 条 · 机构身份与应办事项记录](条文补录14012.lean#L226) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 13 条 · 适用语境与履行义务](条文补录14021.lean#L147) · [第 14 条 · 机构身份与应办事项记录](条文补录14012.lean#L244) · [第 15 条 · 直接禁止行为](条文补录14019.lean#L13) · [第 16 条 · 同句分段核对权利与义务](条文补录14015.lean#L30) · [17](黔西南布依族苗族自治州反餐饮浪费条例.lean#L11) · [18](黔西南布依族苗族自治州反餐饮浪费条例.lean#L35) · [第 19 条 · 责令改正事项核对](条文补录14006.lean#L11) · [第 20 条 · 处理依据转引核对](条文补录14005.lean#L101) · [21](施行日期.lean#L1) |
| [黔西南布依族苗族自治州古茶树资源保护条例](原文/黔西南布依族苗族自治州古茶树资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e) | 26 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14020.lean#L26) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 并列工作原则逐项记录](条文补录14016.lean#L12) · [第 5 条 · 机构身份与职责记录](条文补录14012.lean#L262) · [第 6 条 · 机构身份与应办事项记录](条文补录14012.lean#L280) · [第 7 条 · 适用语境与履行义务](条文补录14021.lean#L164) · [第 8 条 · 指定主体实际经办的核对](条文补录14011.lean#L27) · [第 9 条 · 机构身份与应办事项记录](条文补录14012.lean#L298) · [10](黔西南布依族苗族自治州古茶树资源保护条例.lean#L11) · [11](黔西南布依族苗族自治州古茶树资源保护条例.lean#L32) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [14](黔西南布依族苗族自治州古茶树资源保护条例.lean#L68) · [第 15 条 · 明示办理依据和办理记录](条文补录14003.lean#L12) · [第 16 条 · 可选行为记录](条文补录14013.lean#L12) · [第 17 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 18 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 20 条 · 列举前两项禁止核对](条文补录14008.lean#L11) · [第 21 条 · 禁令中的两个并列分支](条文补录14014.lean#L12) · [第 22 条 · 义务限定核对·时机与频次](条文补录14017.lean#L12) · [第 23 条 · 责令停止事项核对](条文补录14006.lean#L26) · [第 24 条 · 处分对象及认定核对](条文补录14005.lean#L119) · [第 25 条 · 处理依据转引核对](条文补录14005.lean#L137) · [第 26 条 · 何时开始施行](条文补录14201.lean#L56) |
| [黔西南布依族苗族自治州立法条例](原文/黔西南布依族苗族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [第 4 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 5 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 6 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 9 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 10 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 11 条 · 派员职责核对](条文补录2801.lean#L13) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 14 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 15 条 · 登记备案要求](条文补录2401.lean#L11) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 并列行为核对](条文补录2301.lean#L12) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 24 条 · 条件许可行为](条文补录901.lean#L12) · [25](黔西南布依族苗族自治州立法条例.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L14) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 报告报送要求](条文补录2401.lean#L24) · [第 29 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 30 条 · 可选办理方式](条文补录3101.lean#L26) · [第 31 条 · 过半数](条文补录101.lean#L26) · [第 32 条 · 可选决策程序](条文补录3101.lean#L40) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 34 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 35 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 36 条 · 报告报送要求](条文补录2401.lean#L37) · [第 37 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 38 条 · 报告报送要求](条文补录2401.lean#L50) · [第 39 条 · 日数余量](条文补录001.lean#L14) · [第 40 条 · 日数余量](条文补录001.lean#L27) · [第 41 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 42 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 43 条 · 主体许可行为](条文补录901.lean#L25) · [第 44 条 · 过半数](条文补录101.lean#L42) · [第 45 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 46 条 · 会同分工核对](条文补录4401.lean#L12) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 50 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 51 条 · 日数余量](条文补录001.lean#L43) · [第 52 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 53 条 · 日数余量](条文补录001.lean#L56) · [第 54 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 55 条 · 通知告知要求](条文补录2401.lean#L63) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 57 条 · 何时开始施行](条文补录14201.lean#L70) |
