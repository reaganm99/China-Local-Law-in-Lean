# 七台河市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 435 / 435 个可计条号，其中 423 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [七台河市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d)

索引公布日 2024-10-31，施行日 2024-10-31。

> 第六十九条　经常务委员会会议表决未获通过的地方性法规案，如果提案人认为必须制定地方性法规的，可以依照本章规定的程序重新提出。

[第 69 条 · 表决未通过的地方性法规案重新提出 · 查看 Lean 形式化](七台河市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未通过的地方性法规案重新提出。常务委员会表决未通过后，提案人认为必须制定的，可依本章程序重新提出。 -/
def article69MayResubmit (failedVote sponsorDeemsNecessary followsChapterProcedure : Bool) : Bool :=
  failedVote && sponsorDeemsNecessary && followsChapterProcedure

theorem article69_failed_bill_may_be_resubmitted :
    article69MayResubmit true true true = true := by decide

example : article69MayResubmit true true true = true := by decide
example : article69MayResubmit true true false = false := by decide
```

</details>

> 第七十八条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得与该地方性法规的基本原则相抵触。

[第 78 条 · 市人民代表大会闭会时常务委员会部分补充修改法规 · 查看 Lean 形式化](七台河市人民代表大会及其常务委员会立法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会闭会时常务委员会部分补充修改法规。市人大闭会时，常委会可以部分补充和修改市人大制定的地方性法规，但不得抵触其基本原则。 -/
def article78MayAmend (assemblyInRecess assemblyEnacted partialChange conflicts : Bool) : Bool :=
  assemblyInRecess && assemblyEnacted && partialChange && !conflicts

theorem article78_conflicting_amendment_not_authorized :
    article78MayAmend true true true true = false := by decide

example : article78MayAmend true true true false = true := by decide
example : article78MayAmend false true true false = false := by decide
```

</details>

### [七台河市倭肯河流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413)

索引公布日 2026-09-22，施行日 2026-09-22。

> 第七条　倭肯河流域水环境保护实行河长制，分级分段组织领导本行政区域内倭肯河流域的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。

[第 7 条 · 第七条的河长制组织范围 · 查看 Lean 形式化](七台河市倭肯河流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条的河长制组织范围。对本行政区域内所负责河段的水资源保护、水域岸线管理、水污染防治、水环境治理工作，实行分级分段组织领导 -/
inductive RiverWork where
  | resourceProtection
  | shorelineManagement
  | pollutionPrevention
  | environmentManagement
  | other
  deriving DecidableEq

def leadsRiverWork (inJurisdiction assignedSegment : Bool) (work : RiverWork) : Prop :=
  inJurisdiction = true ∧ assignedSegment = true ∧ work ≠ .other

theorem assignedSegmentCoversFourDuties (inJurisdiction assignedSegment : Bool)
    (within : inJurisdiction = true) (assigned : assignedSegment = true) :
    leadsRiverWork inJurisdiction assignedSegment .resourceProtection ∧
    leadsRiverWork inJurisdiction assignedSegment .shorelineManagement ∧
    leadsRiverWork inJurisdiction assignedSegment .pollutionPrevention ∧
    leadsRiverWork inJurisdiction assignedSegment .environmentManagement := by
  simp [leadsRiverWork, within, assigned]

example : leadsRiverWork true true .shorelineManagement := by
  unfold leadsRiverWork
  decide

example : ¬ leadsRiverWork true false .resourceProtection := by
  unfold leadsRiverWork
  decide
```

</details>

### [七台河市医疗废物管理若干规定](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435)

索引公布日 2026-09-22，施行日 2026-09-22。

> 第一条　为了加强对医疗废物的管理，防止危害公众健康、污染环境，根据《中华人民共和国生态环境法典》、《中华人民共和国传染病防治法》、《医疗废物管理条例》等有关法律、法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](七台河市医疗废物管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强管理、防止危害公众健康、防止污染环境是制定目的。 -/
inductive LegislativeAim where
  | strengthenManagement
  | protectPublicHealth
  | preventPollution
  | generateRevenue

def isLegislativePurpose : LegislativeAim → Bool
  | .strengthenManagement | .protectPublicHealth | .preventPollution => true
  | .generateRevenue => false

theorem environmentProtectionIsLegislativePurpose :
    isLegislativePurpose .preventPollution = true := rfl

example : isLegislativePurpose .protectPublicHealth = true := rfl
example : isLegislativePurpose .generateRevenue = false := rfl
```

</details>

> 第三条　本规定所称医疗废物，是指医疗卫生机构、科研院所、大中专院校等在医疗、预防、保健、计划生育技术服务、医学科研、教学、尸体检查、采供血和其他相关活动中产生的具有直接或间接感染性、毒性以及其他危害性的废物，包括医疗机构收治的传染病人和疑似传染病人产生的生活垃圾。

[第 3 条 · 医疗废物行政分类 · 查看 Lean 形式化](七台河市医疗废物管理若干规定.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗废物行政分类。所列机构在相关活动产生具有感染性、毒性等危害性废物，及医疗机构收治的确诊或疑似传染病患者产生的生活垃圾，进入本规定医疗废物范围。 -/
def medicalWasteClassification (coveredInstitution relatedActivity infectiousDirectlyOrIndirectly toxic
    otherwiseHarmful admittedConfirmedOrSuspectedPatient householdWaste : Bool) : Bool :=
  (coveredInstitution && relatedActivity && (infectiousDirectlyOrIndirectly || toxic || otherwiseHarmful)) ||
    (admittedConfirmedOrSuspectedPatient && householdWaste)
theorem admittedSuspectedPatientWaste :
    medicalWasteClassification false false false false false true true = true := by decide
example : medicalWasteClassification true true false true false false false = true := by decide
example : medicalWasteClassification true true false false false false true = false := by decide
```

</details>

> 第十条　县级以上人民政府卫生健康主管部门、生态环境主管部门或者其他有关部门，未按照本规定履行监督检查职责，发现医疗卫生机构和医疗废物集中处置单位的违法行为不及时处理，以及有其他玩忽职守、失职、渎职行为的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；造成传染病传播或者环境污染事故的，对主要负责人、负有责任的主管人员和其他直接责任人员依法给予降级、撤职、开除的行政处分。

[第 10 条 · 未履行监督检查职责的一般行政责任 · 查看 Lean 形式化](七台河市医疗废物管理若干规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未履行监督检查职责的一般行政责任。对县级以上人民政府有关主管部门未依法履行本规定所设监督检查职责的情形，由本级人民政府或者上级人民政府有关部门责令改正、通报批评。 -/
structure OversightOmission where
  relevantDepartmentAtCountyLevelOrAbove : Bool
  failedToPerformRequiredInspection : Bool

inductive AdministrativeMeasure where
  | orderCorrection
  | circulateCriticism
  deriving DecidableEq

def measuresForOversightOmission (facts : OversightOmission) : List AdministrativeMeasure :=
  if facts.relevantDepartmentAtCountyLevelOrAbove && facts.failedToPerformRequiredInspection then
    [.orderCorrection, .circulateCriticism]
  else []

theorem oversightFailureTriggersBothMeasures :
    measuresForOversightOmission ⟨true, true⟩ =
      [.orderCorrection, .circulateCriticism] := rfl

example : measuresForOversightOmission ⟨true, false⟩ = [] := rfl
example : measuresForOversightOmission ⟨false, true⟩ = [] := rfl
```

</details>

### [七台河市城市公园条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b)

索引公布日 2018-07-02，施行日 2018-08-08。

> 第十九条　公园管理单位应当按照下列要求做好公园设备设施、园林景观和园容园貌保护工作：
> （一）公园内园林绿化良好、动植物得到有效保护；
> （二）公园内植被品种适生、美观、无病虫害；
> （三）保持公园现有水域面积，不得擅自减少或改变用途，并保持水体清洁；
> （四）环境卫生整洁，符合城市卫生有关标准和要求，清冰雪不得使用融雪剂；
> （五）及时更换、修复损毁、缺失的设施。

[第 19 条 · 公园管理单位的水域保护义务 · 查看 Lean 形式化](七台河市城市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园管理单位的水域保护义务。水域面积应保持，禁止擅自减少或改变用途，且应保持水体清洁。 -/
def article19WaterCompliant (areaMaintained unauthorizedReduction unauthorizedRepurposing clean : Bool) : Bool :=
  areaMaintained && !unauthorizedReduction && !unauthorizedRepurposing && clean

theorem article19_area_loss_fails (reduction repurposing clean : Bool) :
    article19WaterCompliant false reduction repurposing clean = false := by
  rfl

example : article19WaterCompliant true false false true = true := by decide
example : article19WaterCompliant true false true true = false := by decide
```

</details>

> 第二十条　公园入口处应当设置游园示意图、公园简介、游园须知、禁止行为警示标识;园内各路口应当设置引导标识;园内危险区域应当设置警示标识;园内健身、游乐等设施应当设置安全提示标识。
> 园内各类标识应当规范清晰、整洁完备，标识文字应当用规范的汉字，可以根据需要增加外文标识。

[第 20 条 · 公园入口标识及文字要求 · 查看 Lean 形式化](七台河市城市公园条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园入口标识及文字要求。入口应有游园示意图、公园简介、游园须知和禁止行为警示标识，标识应当规范清晰、整洁完备，文字使用规范汉字。 -/
def article20EntranceCompliant
    (map introduction visitorNotice prohibitionSign tidyClear standardChinese : Bool) : Bool :=
  map && introduction && visitorNotice && prohibitionSign && tidyClear && standardChinese

theorem article20_foreign_text_cannot_substitute :
    article20EntranceCompliant true true true true true false = false := by
  decide

example : article20EntranceCompliant true true true true true true = true := by decide
example : article20EntranceCompliant true true false true true true = false := by decide
```

</details>

> 第三十四条　除老、幼、病、残等专用非机动车，执行公务的公安、消防、救护、抢险等特种车辆，公园的作业车辆外，其他车辆不得进入公园。

[第 34 条 · 车辆入园禁令的例外 · 查看 Lean 形式化](七台河市城市公园条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆入园禁令的例外。供老幼病残等使用的专用非机动车、执行公务的特种车辆和公园作业车辆不受本条入园禁令。 -/
def article34Exempt (dedicatedNonMotor specialVehicle onOfficialDuty parkWork : Bool) : Bool :=
  dedicatedNonMotor || (specialVehicle && onOfficialDuty) || parkWork

theorem article34_special_vehicle_off_duty_barred :
    article34Exempt false true false false = false := by decide

example : article34Exempt false true true false = true := by decide
example : article34Exempt false false false false = false := by decide
```

</details>

### [七台河市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742)

索引公布日 2023-06-28，施行日 2023-08-01。

> 第二十三条　城市绿化管理责任人应当按照有关城市绿化养护技术规范和标准，建立健全养护管理制度，制定防灾减灾、防治病虫害等措施，及时补种缺损苗木，保持绿化设施完好和树木花草繁茂。

[第 23 条 · 第二十三条的养护管理制度与绿化设施义务 · 查看 Lean 形式化](七台河市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条的养护管理制度与绿化设施义务。城市绿化管理责任人应依有关养护规范和标准建立健全养护管理制度并保持绿化设施完好 -/
def selectedMaintenanceDutiesMet (responsible systemMeetsStandards
    facilitiesIntact : Bool) : Prop :=
  responsible = true → systemMeetsStandards = true ∧ facilitiesIntact = true

theorem intactFacilitiesRequiredEvenWithSystem (systemMeetsStandards facilitiesIntact : Bool)
    (systemPresent : systemMeetsStandards = true) :
    selectedMaintenanceDutiesMet true systemMeetsStandards facilitiesIntact ↔
    facilitiesIntact = true := by
  simp [selectedMaintenanceDutiesMet, systemPresent]

example : selectedMaintenanceDutiesMet true true true := by
  unfold selectedMaintenanceDutiesMet
  decide

example : ¬ selectedMaintenanceDutiesMet true true false := by
  unfold selectedMaintenanceDutiesMet
  decide
```

</details>

### [七台河市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2)

索引公布日 2025-07-31，施行日 2025-09-01。

> 第三条　本条例所称建筑垃圾，是指建设单位、施工单位、个人等新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及装饰装修房屋过程中产生的弃土、弃料和其他固体废物。

[第 3 条 · 第三条所列产生过程与废物种类 · 查看 Lean 形式化](七台河市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条所列产生过程与废物种类。工程或房屋装饰装修过程中产生的弃土、弃料和其他固体废物属于建筑垃圾 -/
inductive WasteOrigin where
  | newConstruction | alteration | expansion | demolition | homeDecoration | unrelated
  deriving DecidableEq

inductive WasteKind where
  | spoil | discardedMaterial | otherSolid | nonSolid
  deriving DecidableEq

def isConstructionWaste (origin : WasteOrigin) (kind : WasteKind) : Prop :=
  origin ≠ .unrelated ∧ kind ≠ .nonSolid

theorem listedProcessIncludesThreeSolidWasteKinds (origin : WasteOrigin)
    (listed : origin ≠ .unrelated) :
    isConstructionWaste origin .spoil ∧ isConstructionWaste origin .discardedMaterial ∧
    isConstructionWaste origin .otherSolid := by
  simp [isConstructionWaste, listed]

example : isConstructionWaste .homeDecoration .discardedMaterial := by
  unfold isConstructionWaste
  decide

example : ¬ isConstructionWaste .unrelated .spoil := by
  unfold isConstructionWaste
  decide
```

</details>

> 第二十一条　建筑垃圾运输、处置费用由产生建筑垃圾的单位和个人承担，具体由产生建筑垃圾的单位和个人与建筑垃圾运输单位、处置单位协商确定。

[第 21 条 · 第二十一条的运输和处置费用 · 查看 Lean 形式化](七台河市建筑垃圾管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条的运输和处置费用。产生建筑垃圾的单位和个人承担运输、处置费用，具体费用由产生者与运输单位、处置单位协商确定 -/
def owesTransportAndDisposalFees (generatesWaste : Bool) (transport disposal : Nat) :
    Option (Nat × Nat) :=
  if generatesWaste then some (transport, disposal) else none

def feeNegotiationPartiesPresent (generator transporter disposer : Bool) : Prop :=
  generator = true ∧ transporter = true ∧ disposer = true

theorem generatorOwesBothAndNegotiationRequiresOperators (transport disposal : Nat)
    (transporter disposer : Bool) :
    owesTransportAndDisposalFees true transport disposal = some (transport, disposal) ∧
      (feeNegotiationPartiesPresent true transporter disposer ↔
        transporter = true ∧ disposer = true) := by
  simp [owesTransportAndDisposalFees, feeNegotiationPartiesPresent]

example : feeNegotiationPartiesPresent true true true := by
  unfold feeNegotiationPartiesPresent
  decide

example : ¬ feeNegotiationPartiesPresent true true false := by
  unfold feeNegotiationPartiesPresent
  decide
```

</details>

### [七台河市文明祭祀条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425)

索引公布日 2026-09-22，施行日 2026-09-22。

> 第十七条　任何组织和个人有权对违反本条例的行为进行投诉和举报，民政及有关部门应当及时进行处理，并将处理结果告知投诉人或者举报人。

[第 17 条 · 投诉举报后的部门处理程序 · 查看 Lean 形式化](七台河市文明祭祀条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报后的部门处理程序。任何组织和个人可以投诉或举报违法行为，有关部门应及时处理并向投诉人或举报人告知结果。 -/
def article17ResponseCompliant (complaint report timelyHandled notifiedSubmitter : Bool) : Bool :=
  !(complaint || report) || (timelyHandled && notifiedSubmitter)

theorem article17_timely_handling_alone_insufficient (report : Bool) :
    article17ResponseCompliant true report true false = false := by
  rfl

example : article17ResponseCompliant false true true true = true := by decide
example : article17ResponseCompliant false true false true = false := by decide
```

</details>

### [七台河市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f)

国家库镜像公布日 2020-12-29，施行日 2021-03-05。

> 第一条　为了弘扬和践行[社会主义核心价值观](https://baike.sogou.com/lemma/ShowInnerLink.htm?lemmaId=7717245&ss_c=ssc.citiao.link)，推进本市治理体系和治理能力现代化，引导和规范公民行为，提高公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的价值观、治理现代化、公民行为和文明程度目标 · 查看 Lean 形式化](七台河市文明行为促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的价值观、治理现代化、公民行为和文明程度目标。本条列明弘扬和践行社会主义核心价值观、推进本市治理体系和治理能力现代化、引导和规范公民行为、提高公民文明素养和社会文明程度四方面目的。制定依据和当地实际属于制定背景。 -/
inductive Purpose where
  | promoteCoreValues
  | practiceCoreValues
  | modernizeGovernanceSystem
  | modernizeGovernanceCapacity
  | guideCitizenConduct
  | regulateCitizenConduct
  | improveCivicLiteracy
  | improveSocialCivility
  | increaseCityRevenue
  deriving DecidableEq

def declaredPurposes : List Purpose :=
  [.promoteCoreValues, .practiceCoreValues, .modernizeGovernanceSystem,
   .modernizeGovernanceCapacity, .guideCitizenConduct, .regulateCitizenConduct,
   .improveCivicLiteracy, .improveSocialCivility]

theorem civilizationPurposeCoversCitizenAndSociety :
    Purpose.improveCivicLiteracy ∈ declaredPurposes ∧
    Purpose.improveSocialCivility ∈ declaredPurposes := by
  decide

example : Purpose.modernizeGovernanceCapacity ∈ declaredPurposes := by decide
example : Purpose.increaseCityRevenue ∉ declaredPurposes := by decide
```

</details>

> 第十条　全市各类学校每年至少开展一次"抗联精神、矿工精神、冠军精神"主题教育活动。

[第 10 条 · 学校主题教育 · 查看 Lean 形式化](七台河市文明行为促进条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [七台河市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1)

索引公布日 2022-08-30，施行日 2022-11-01。

> 第十四条　住宅小区周边道路在不影响通行的条件下，公安机关交通管理部门应当施划设置免费道路停车泊位。
> 住宅小区周边道路具备夜间、法定节假日等时段性停车条件的，公安机关交通管理部门可以施划设置限时段免费道路停车泊位，明示临时停放时段。

[第 14 条 · 住宅小区周边道路的免费停车泊位 · 查看 Lean 形式化](七台河市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区周边道路的免费停车泊位。不影响通行时应当施划免费泊位，具备时段性停车条件时可设置限时段免费泊位，并明示临时停放时段。 -/
def article14OrdinaryBaysRequired (residentialAdjacent trafficUnaffected : Bool) : Bool :=
  residentialAdjacent && trafficUnaffected

def article14TimedBaysCompliant
    (residentialAdjacent timeSuitable installed periodDisplayed : Bool) : Bool :=
  !installed || (residentialAdjacent && timeSuitable && periodDisplayed)

theorem article14_timed_bay_requires_notice :
    article14TimedBaysCompliant true true true false = false := by decide

example : article14TimedBaysCompliant true true true true = true := by decide
example : article14OrdinaryBaysRequired true false = false := by decide
```

</details>

> 第十六条　城市管理主管部门会同自然资源、住房和城乡建设、公安机关交通管理等部门，在征得相关权利人同意后，可以利用待建土地、桥下空间、边角空地等闲置场所，依法设置临时停车场。

[第 16 条 · 利用闲置场所设置临时停车场 · 查看 Lean 形式化](七台河市机动车停车条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用闲置场所设置临时停车场。城市管理主管部门会同相关部门，征得权利人同意后，可依法利用闲置场所设置临时停车场。 -/
def article16MayEstablish (idleSite coordinated holderConsent lawful : Bool) : Bool :=
  idleSite && coordinated && holderConsent && lawful

theorem article16_parking_site_requires_consent :
    article16MayEstablish true true false true = false := by decide

example : article16MayEstablish true true true true = true := by decide
example : article16MayEstablish true false true true = false := by decide
```

</details>

> 第二十七条　违反本条例第二十二条第三项规定，占用医院、学校、商场等公众聚集场所或者城市主干路免费停车泊位持续停车超过四十八小时的，由公安机关交通管理部门和城市管理主管部门按照各自职责责令改正，拒不改正的，处一百元罚款。

[第 27 条 · 指定免费泊位持续停车违规的处理 · 查看 Lean 形式化](七台河市机动车停车条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定免费泊位持续停车违规的处理。违反第二十二条第三项并在所列免费泊位连续停车超过48小时的，先责令改正，拒不改正处100元罚款。 -/
def article27CorrectionRequired (coveredFreeBay violatesArticle22 : Bool) (hours : Nat) : Bool :=
  coveredFreeBay && violatesArticle22 && decide (48 < hours)

def article27Fine (coveredFreeBay violatesArticle22 : Bool) (hours : Nat)
    (refusedCorrection : Bool) : Nat :=
  if article27CorrectionRequired coveredFreeBay violatesArticle22 hours && refusedCorrection
  then 100 else 0

theorem article27_exactly_48_no_fine :
    article27Fine true true 48 true = 0 := by decide

example : article27Fine true true 49 true = 100 := by decide
example : article27Fine true true 49 false = 0 := by decide
```

</details>

### [七台河市美丽乡村建设条例](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b)

索引公布日 2023-11-02，施行日 2023-12-01。

> 第三十五条　国家机关及其工作人员、村民委员会及其成员、农村集体经济组织及其成员在美丽乡村建设工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 35 条 · 美丽乡村建设工作中的处分 · 查看 Lean 形式化](七台河市美丽乡村建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 美丽乡村建设工作中的处分。列明主体在美丽乡村建设工作中有滥用职权、玩忽职守或徇私舞弊行为，且尚不构成犯罪时，依法处分直接负责的主管人员及其他直接责任人员。 -/
inductive RuralConstructionActor where
  | stateOrgan | stateOrganStaff
  | villageCommittee | villageCommitteeMember
  | ruralCollectiveEconomicOrganization | ruralCollectiveEconomicOrganizationMember
  | other

def coveredActor : RuralConstructionActor → Bool
  | .other => false
  | _ => true

inductive DirectResponsibility where
  | responsibleSupervisor | otherDirectlyResponsiblePerson | none

def isDirectlyResponsible : DirectResponsibility → Bool
  | .none => false
  | _ => true

def article35DisciplineApplies (actor : RuralConstructionActor)
    (inConstructionWork abusesPower neglectsDuty commitsFavoritism constitutesCrime : Bool)
    (responsibility : DirectResponsibility) : Bool :=
  coveredActor actor && inConstructionWork &&
    (abusesPower || neglectsDuty || commitsFavoritism) &&
    !constitutesCrime && isDirectlyResponsible responsibility

theorem crimeExcludesArticle35Discipline (actor : RuralConstructionActor)
    (inConstructionWork abusesPower neglectsDuty commitsFavoritism : Bool)
    (responsibility : DirectResponsibility) :
    article35DisciplineApplies actor inConstructionWork abusesPower neglectsDuty
      commitsFavoritism true responsibility = false := by
  simp [article35DisciplineApplies]

example : article35DisciplineApplies .villageCommitteeMember true false true false false
    .otherDirectlyResponsiblePerson = true := by decide

example : article35DisciplineApplies .villageCommitteeMember true false true false true
    .otherDirectlyResponsiblePerson = false := by decide

example : article35DisciplineApplies .stateOrgan true true false false false .none = false := by decide
```

</details>

### [七台河市冰雪产业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4)

索引公布日 2025-11-27。

> 第二十二条　本条例自2026年1月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [七台河市人民代表大会及其常务委员会立法条例](原文/七台河市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d) | 96 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L16) · [第 20 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L20) · [第 23 条 · 任一情形](条文补录001.lean#L14) · [第 24 条 · 明确事项核对](条文补录3001.lean#L25) · [第 25 条 · 及时办理](条文补录1201.lean#L13) · [第 26 条 · 办理程度核对](条文补录2501.lean#L13) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L24) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 30 条 · 可选办理方式](条文补录3101.lean#L12) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 33 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 35 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 36 条 · 派员职责核对](条文补录2801.lean#L13) · [第 37 条 · 决定审批主体](条文补录2201.lean#L12) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 40 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 41 条 · 过半数](条文补录101.lean#L13) · [第 42 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 43 条 · 条件许可行为](条文补录901.lean#L12) · [第 44 条 · 条件义务](条文补录401.lean#L28) · [第 45 条 · 决定审批主体](条文补录2201.lean#L25) · [第 46 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 47 条 · 并列行为核对](条文补录2301.lean#L12) · [第 48 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 49 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 51 条 · 派员职责核对](条文补录2801.lean#L26) · [第 52 条 · 阶段义务](条文补录501.lean#L15) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 54 条 · 数量下限](条文补录101.lean#L27) · [第 55 条 · 并列行为核对](条文补录2301.lean#L26) · [第 56 条 · 可选决策程序](条文补录3101.lean#L68) · [第 57 条 · 分项义务](条文补录301.lean#L14) · [第 58 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 59 条 · 条件义务](条文补录401.lean#L41) · [第 60 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 61 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 63 条 · 阶段义务](条文补录501.lean#L28) · [第 64 条 · 条件许可行为](条文补录901.lean#L25) · [第 65 条 · 条件义务](条文补录401.lean#L54) · [第 66 条 · 过半数](条文补录101.lean#L39) · [第 67 条 · 可选决策程序](条文补录3101.lean#L82) · [第 68 条 · 可选办理方式](条文补录3101.lean#L96) · [69](七台河市人民代表大会及其常务委员会立法条例.lean#L11) · [第 70 条 · 阶段义务](条文补录501.lean#L41) · [第 71 条 · 阶段义务](条文补录501.lean#L54) · [第 72 条 · 及时办理](条文补录1201.lean#L26) · [第 73 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 74 条 · 期限余量](数值规则.lean#L11) · [第 75 条 · 义务](行为规范001.lean#L28) · [第 76 条 · 分项义务](条文补录301.lean#L35) · [第 77 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [78](七台河市人民代表大会及其常务委员会立法条例.lean#L25) · [第 79 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 80 条 · 任一情形](条文补录001.lean#L32) · [第 81 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 82 条 · 制定编制主体](条文补录2201.lean#L38) · [第 83 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 84 条 · 过半数](条文补录101.lean#L52) · [第 85 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 86 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 87 条 · 日数余量](条文补录001.lean#L47) · [第 88 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 89 条 · 条件许可行为](条文补录901.lean#L38) · [第 90 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 91 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 92 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 93 条 · 主体许可行为](条文补录901.lean#L51) · [第 94 条 · 办理管理主体](条文补录2201.lean#L51) · [第 95 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 96 条 · 何时开始施行](条文补录14201.lean#L14) |
| [七台河市倭肯河流域水环境保护条例](原文/七台河市倭肯河流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 分项义务](条文补录301.lean#L54) · [7](七台河市倭肯河流域水环境保护条例.lean#L11) · [第 8 条 · 层级权限核对](条文补录4701.lean#L13) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 11 条 · 社会公开](条文补录1201.lean#L39) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L35) · [第 15 条 · 义务](行为规范001.lean#L39) · [第 16 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L43) · [第 19 条 · 义务](行为规范001.lean#L47) · [第 20 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 21 条 · 明示途径核对](条文补录2701.lean#L38) · [第 22 条 · 并列行为核对](条文补录2301.lean#L40) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 24 条 · 及时办理](条文补录1201.lean#L52) · [第 25 条 · 办理程度核对](条文补录2501.lean#L39) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 27 条 · 并列两项任务](条文补录1101.lean#L26) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 层级履行核对](条文补录4701.lean#L43) · [第 31 条 · 法律法规转致](条文补录1001.lean#L13) · [第 32 条 · 罚款区间](条文补录001.lean#L61) · [第 33 条 · 罚款区间](数值规则.lean#L25) · [第 34 条 · 何时开始施行](条文补录14201.lean#L28) |
| [七台河市医疗废物管理若干规定](原文/七台河市医疗废物管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435) | 15 | [1](七台河市医疗废物管理若干规定.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [3](七台河市医疗废物管理若干规定.lean#L68) · [第 4 条 · 县级以上职责](条文补录701.lean#L27) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 义务](行为规范001.lean#L54) · [第 7 条 · 数量上限](条文补录101.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L58) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [10](七台河市医疗废物管理若干规定.lean#L32) · [第 11 条 · 罚款区间](条文补录001.lean#L74) · [第 12 条 · 罚款区间](数值规则.lean#L38) · [第 13 条 · 罚款区间](条文补录001.lean#L87) · [第 14 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 15 条 · 何时开始施行](条文补录14401.lean#L14) |
| [七台河市城市公园条例](原文/七台河市城市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L105) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 社会公开](条文补录1201.lean#L78) · [第 7 条 · 并列义务](条文补录401.lean#L80) · [第 8 条 · 义务](行为规范001.lean#L65) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 13 条 · 规定要求核对](条文补录1401.lean#L13) · [第 14 条 · 两项禁止](条文补录601.lean#L27) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 17 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L12) · [19](七台河市城市公园条例.lean#L11) · [20](七台河市城市公园条例.lean#L31) · [第 21 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 24 条 · 并列行为核对](条文补录2301.lean#L68) · [第 25 条 · 义务](行为规范001.lean#L69) · [第 26 条 · 分项禁止](条文补录301.lean#L121) · [第 27 条 · 义务](行为规范001.lean#L73) · [第 28 条 · 分句条件义务](条文补录601.lean#L40) · [第 29 条 · 义务](行为规范001.lean#L77) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [第 31 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 32 条 · 义务](行为规范001.lean#L81) · [第 33 条 · 规定要求核对](条文补录1401.lean#L26) · [34](七台河市城市公园条例.lean#L48) · [第 35 条 · 罚款区间](数值规则.lean#L53) · [第 36 条 · 限期指令核对](条文补录2601.lean#L12) · [第 37 条 · 罚款区间](条文补录001.lean#L105) · [第 38 条 · 分句条件义务](条文补录601.lean#L53) · [第 39 条 · 罚款区间](条文补录001.lean#L118) · [第 40 条 · 同版引款前件](条文补录10201.lean#L12) · [第 41 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 42 条 · 何时开始施行](条文补录001.lean#L131) |
| [七台河市城市绿化条例](原文/七台河市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L149) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 社会公开](条文补录1201.lean#L91) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [第 10 条 · 并列义务](条文补录401.lean#L106) · [第 11 条 · 会同办理](条文补录1201.lean#L104) · [第 12 条 · 标准规范核对](条文补录1401.lean#L39) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 14 条 · 义务](行为规范001.lean#L88) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 分项义务](条文补录301.lean#L165) · [第 19 条 · 办理管理主体](条文补录2201.lean#L64) · [第 20 条 · 禁止](行为规范001.lean#L92) · [第 21 条 · 条件义务](条文补录401.lean#L119) · [第 22 条 · 义务](行为规范001.lean#L96) · [23](七台河市城市绿化条例.lean#L11) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 25 条 · 阶段义务](条文补录501.lean#L67) · [第 26 条 · 禁止](行为规范001.lean#L100) · [第 27 条 · 禁止](行为规范001.lean#L104) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 29 条 · 禁止行为](条文补录001.lean#L144) · [第 30 条 · 法律法规转致](条文补录1001.lean#L26) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 32 条 · 倍数罚款](条文补录101.lean#L78) · [第 33 条 · 罚款区间](数值规则.lean#L66) · [第 34 条 · 倍数罚款](条文补录101.lean#L92) · [第 35 条 · 倍数罚款](条文补录101.lean#L107) · [第 36 条 · 罚款区间](条文补录001.lean#L162) · [第 37 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 38 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 39 条 · 何时开始施行](条文补录001.lean#L182) |
| [七台河市建筑垃圾管理条例](原文/七台河市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L186) · [3](七台河市建筑垃圾管理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L111) · [第 6 条 · 并列三项任务](条文补录1101.lean#L78) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 8 条 · 分项义务](条文补录301.lean#L202) · [第 9 条 · 义务](行为规范001.lean#L115) · [第 10 条 · 主体权利行使](条文补录901.lean#L64) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L119) · [第 13 条 · 义务](行为规范001.lean#L123) · [第 14 条 · 办理管理主体](条文补录2201.lean#L77) · [第 15 条 · 分项义务](条文补录301.lean#L220) · [第 16 条 · 分项义务](条文补录301.lean#L240) · [第 17 条 · 禁止](行为规范001.lean#L127) · [第 18 条 · 日数余量](条文补录001.lean#L195) · [第 19 条 · 义务](行为规范001.lean#L131) · [第 20 条 · 义务](行为规范001.lean#L135) · [21](七台河市建筑垃圾管理条例.lean#L41) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 23 条 · 分项义务](条文补录301.lean#L259) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 25 条 · 鼓励事项](条文补录1501.lean#L40) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L209) · [第 28 条 · 罚款区间](数值规则.lean#L79) · [第 29 条 · 罚款区间](条文补录001.lean#L222) · [第 30 条 · 罚款区间](条文补录001.lean#L235) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 32 条 · 何时开始施行](条文补录001.lean#L248) |
| [七台河市文明祭祀条例](原文/七台河市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 并列三项任务](条文补录1101.lean#L91) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L142) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L146) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 11 条 · 规定要求核对](条文补录1401.lean#L52) · [第 12 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 13 条 · 罚款区间](条文补录001.lean#L261) · [第 14 条 · 罚款区间](数值规则.lean#L92) · [第 15 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 16 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [17](七台河市文明祭祀条例.lean#L11) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 19 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 20 条 · 何时开始施行](条文补录14201.lean#L42) |
| [七台河市文明行为促进条例](原文/七台河市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f) | 36 | [1](七台河市文明行为促进条例.lean#L41) · [第 2 条 · 地域边界与适用事项比对](条文补录14801.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 适用语境与履行义务](条文补录14802.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L153) · [10](七台河市文明行为促进条例.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 12 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 18 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 20 条 · 鼓励事项](条文补录1501.lean#L54) · [第 21 条 · 鼓励事项](条文补录1501.lean#L68) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 23 条 · 鼓励事项](条文补录1501.lean#L82) · [第 24 条 · 禁止行为](条文补录001.lean#L274) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 26 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 27 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 28 条 · 禁止行为](条文补录001.lean#L293) · [第 29 条 · 义务](行为规范001.lean#L157) · [第 30 条 · 条件许可行为](条文补录901.lean#L77) · [第 31 条 · 责任转致核对](条文补录3301.lean#L54) · [第 32 条 · 罚款区间](条文补录001.lean#L310) · [第 33 条 · 罚款区间](条文补录001.lean#L324) · [第 34 条 · 罚款区间](条文补录001.lean#L337) · [第 35 条 · 罚款区间](条文补录001.lean#L350) · [第 36 条 · 何时开始施行](条文补录001.lean#L365) |
| [七台河市机动车停车条例](原文/七台河市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L280) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 并列两项任务](条文补录1101.lean#L104) · [第 7 条 · 义务](行为规范001.lean#L164) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 10 条 · 鼓励事项](条文补录1501.lean#L96) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 12 条 · 会同办理](条文补录1201.lean#L130) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [14](七台河市机动车停车条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L168) · [16](七台河市机动车停车条例.lean#L30) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 18 条 · 两项禁止](条文补录601.lean#L79) · [第 19 条 · 政策表述与资格](条文补录1901.lean#L139) · [第 20 条 · 并列义务](条文补录401.lean#L145) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 22 条 · 分项义务](条文补录301.lean#L296) · [第 23 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 24 条 · 两项禁止](条文补录601.lean#L92) · [第 25 条 · 禁止](行为规范001.lean#L172) · [第 26 条 · 法律法规转致](条文补录1001.lean#L39) · [27](七台河市机动车停车条例.lean#L44) · [第 28 条 · 罚款区间](数值规则.lean#L105) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 30 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 31 条 · 何时开始施行](条文补录001.lean#L378) |
| [七台河市美丽乡村建设条例](原文/七台河市美丽乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L336) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 6 条 · 并列两项任务](条文补录1101.lean#L130) · [第 7 条 · 义务](行为规范001.lean#L198) · [第 8 条 · 并列两项任务](条文补录1101.lean#L143) · [第 9 条 · 加强工作](条文补录1701.lean#L64) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 规划方案核对](条文补录1401.lean#L78) · [第 12 条 · 鼓励事项](条文补录1501.lean#L138) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L202) · [第 15 条 · 并列两项任务](条文补录1101.lean#L156) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 17 条 · 鼓励职责核对](条文补录2801.lean#L52) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 20 条 · 义务](行为规范001.lean#L206) · [第 21 条 · 及时办理](条文补录1201.lean#L156) · [第 22 条 · 制定文件](条文补录1601.lean#L90) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 24 条 · 层级履行核对](条文补录4701.lean#L118) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 26 条 · 及时办理](条文补录1201.lean#L169) · [第 27 条 · 义务](行为规范001.lean#L210) · [第 28 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 29 条 · 分项禁止](条文补录301.lean#L352) · [第 30 条 · 条件义务](条文补录401.lean#L158) · [第 31 条 · 罚款区间](条文补录001.lean#L410) · [第 32 条 · 罚款区间](条文补录001.lean#L423) · [第 33 条 · 罚款区间](条文补录001.lean#L436) · [第 34 条 · 罚款区间](数值规则.lean#L135) · [35](七台河市美丽乡村建设条例.lean#L11) · [第 36 条 · 法律法规转致](条文补录1001.lean#L52) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 38 条 · 何时开始施行](条文补录001.lean#L449) |
| [七台河市冰雪产业促进条例](原文/七台河市冰雪产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L73) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 编制文件](条文补录1601.lean#L25) · [第 6 条 · 层级履行核对](条文补录4701.lean#L58) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 8 条 · 并列三项任务](条文补录1101.lean#L39) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 加强工作](条文补录1701.lean#L12) · [第 12 条 · 并列两项任务](条文补录1101.lean#L52) · [第 13 条 · 加强工作](条文补录1701.lean#L25) · [第 14 条 · 层级履行核对](条文补录4701.lean#L73) · [第 15 条 · 层级履行核对](条文补录4701.lean#L88) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L97) · [22](施行日期.lean#L1) |
| [七台河市煤矸石污染环境防治和综合利用条例](原文/七台河市煤矸石污染环境防治和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 明示途径核对](条文补录2701.lean#L51) · [第 5 条 · 并列两项任务](条文补录1101.lean#L117) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 分项义务](条文补录301.lean#L318) · [第 8 条 · 办理管理主体](条文补录2201.lean#L90) · [第 9 条 · 并列公开核对](条文补录2301.lean#L82) · [第 10 条 · 义务](行为规范001.lean#L179) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L183) · [第 13 条 · 数量上限](条文补录101.lean#L121) · [第 14 条 · 标准规范核对](条文补录1401.lean#L65) · [第 15 条 · 如实提供](条文补录1201.lean#L143) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L187) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 21 条 · 义务](行为规范001.lean#L191) · [第 22 条 · 支持事项](条文补录1501.lean#L110) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 24 条 · 鼓励事项](条文补录1501.lean#L124) · [第 25 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 26 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 27 条 · 罚款区间](条文补录001.lean#L391) · [第 28 条 · 罚款区间](数值规则.lean#L122) · [第 29 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 30 条 · 何时开始施行](条文补录14201.lean#L56) |
| [七台河市东北抗联文化遗存保护利用条例](原文/七台河市东北抗联文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be3c3ee4a328e) | 待核 | [原文第 27 行](原文/七台河市东北抗联文化遗存保护利用条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L8) |
