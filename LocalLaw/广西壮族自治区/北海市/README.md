# 北海市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 494 / 494 个可计条号，其中 481 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [北海市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f)

索引公布日 2024-08-16，施行日 2024-10-01。

> 第三条　养犬管理实行政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。

[第 3 条 · 养犬管理的四方参与原则 · 查看 Lean 形式化](北海市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬管理的四方参与原则。四类参与方式相结合 -/
def combinedGovernance (government keeper community publicOversight : Bool) : Bool :=
  government && keeper && community && publicOversight

theorem noCommunityNoCombinedGovernance (g k p : Bool) :
    combinedGovernance g k false p = false := by cases g <;> cases k <;> rfl

example : combinedGovernance true true true true = true := rfl
example : combinedGovernance true true false true = false := rfl
```

</details>

> 第六条　公安机关是养犬管理工作的主管部门，负责重点管理区内的养犬登记、犬只收容，建立养犬管理信息系统，对禁止养犬区和重点管理区狂犬、流浪犬进行控制和处置，依法查处养犬违法行为。
> 农业农村主管部门负责犬只狂犬病诊断、免疫、检疫、疫情监测，犬只经营市场、收容救助场所的防疫条件审查，犬只诊疗活动、犬只无害化处理的监督管理等工作。
> 卫生健康主管部门负责预防狂犬病的健康教育、狂犬病疫情预防监控等工作。
> 市场监督管理部门负责从事犬只经营活动的市场主体登记和监督管理工作。
> 城市管理综合执法部门负责查处因养犬影响市容环境卫生的行为，配合查处违法携犬出户、无证养犬等行为。
> 发展和改革、教育、财政、自然资源、住房和城乡建设、旅游文体、市政管理等有关部门在各自职责范围内做好养犬管理工作。

[第 6 条 · 公安机关在重点管理区的登记和收容职责 · 查看 Lean 形式化](北海市养犬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关在重点管理区的登记和收容职责。同时落实区内养犬登记和犬只收容 -/
def keyAreaPoliceServices (register shelter : Bool) : Bool := register && shelter

theorem registrationAloneInsufficient : keyAreaPoliceServices true false = false := rfl

example : keyAreaPoliceServices true true = true := rfl
example : keyAreaPoliceServices false true = false := rfl
```

</details>

> 第九条　任何单位和个人对违法养犬行为有权进行劝阻，并可以通过政务服务便民热线或者直接向有关部门投诉和举报。有关部门应当及时处理，将处理情况告知投诉人或者举报人，并对投诉人或者举报人的信息予以保密。

[第 9 条 · 违法养犬投诉举报渠道及有关部门后续义务 · 查看 Lean 形式化](北海市养犬管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法养犬投诉举报渠道及有关部门后续义务。便民热线和直接反映任一即可，部门须及时处理、反馈和保密 -/
def dogComplaintChannel (hotline direct : Bool) : Bool := hotline || direct

def dogComplaintHandling (prompt notice confidential : Bool) : Bool :=
  prompt && notice && confidential

theorem hotlineWithoutConfidentialityInsufficient (direct : Bool) :
    dogComplaintChannel true direct = true ∧ dogComplaintHandling true true false = false :=
  ⟨rfl, rfl⟩

example : dogComplaintChannel false true && dogComplaintHandling true true true = true := rfl
example : dogComplaintChannel true false && dogComplaintHandling true false true = false := rfl
```

</details>

> 第二十七条　犬只死亡的，养犬人及从事犬只收容、诊疗、经营等活动的单位和个人应当按照动物防疫相关规定，对犬只尸体进行无害化处理，不得随意丢弃。

[第 27 条 · 限犬只死亡后的随意丢弃禁令 · 查看 Lean 形式化](北海市养犬管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限犬只死亡后的随意丢弃禁令。犬只死亡后，养犬人及从事犬只收容、诊疗、经营等活动的单位和个人不得随意丢弃犬只尸体。 -/
def violatesDiscardProhibition (dogDied keeper coveredActivity arbitraryDiscard : Bool) : Bool :=
  dogDied && (keeper || coveredActivity) && arbitraryDiscard

theorem coveredActivityTriggersDiscardProhibition (keeper : Bool) :
    violatesDiscardProhibition true keeper true true = true := by
  cases keeper <;> decide

example : violatesDiscardProhibition true true false true = true := by decide
example : violatesDiscardProhibition true false false true = false := by decide
example : violatesDiscardProhibition true true true false = false := by decide
```

</details>

### [北海市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c)

索引公布日 2021-10-13，施行日 2021-12-01。

> 第五条　市场监督管理部门是农贸市场的主管部门，负责农贸市场的综合监督管理。
> 商务部门负责组织编制农贸市场专项规划，指导农贸市场网点规划布局。
> 农业农村部门负责对农贸市场的动物防疫条件进行审查和监督管理。
> 卫生健康部门负责对农贸市场爱国卫生、病媒生物预防控制工作实施监督管理。
> 公安、自然资源、环境卫生、住房城乡建设、行政审批、消防救援、综合执法等有关部门在各自的职责范围内，对农贸市场实施监督管理。

[第 5 条 · 商务部门的农贸市场规划职责 · 查看 Lean 形式化](北海市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商务部门的农贸市场规划职责。组织编制专项规划并指导网点规划布局 -/
def commercePlanningDuties (specialPlan layoutGuidance : Bool) : Bool :=
  specialPlan && layoutGuidance

theorem planningWithoutLayoutGuidance : commercePlanningDuties true false = false := rfl

example : commercePlanningDuties true true = true := rfl
example : commercePlanningDuties false true = false := rfl
```

</details>

> 第九条　农贸市场建设与管理规范应当对下列事项作出规定：
> （一）农贸市场的建设标准，包括食品检测、应急通道、道路、停车场、公共厕所、垃圾分类收集、污水处理、水电、监控等设备设施建设要求；
> （二）农贸市场的不同功能区域设施标准；
> （三）农贸市场的具体管理制度、管理机构和专职管理人员要求；
> （四）法律、法规规定的其他事项。

[第 9 条 · 建设与管理规范的功能区及管理要求 · 查看 Lean 形式化](北海市农贸市场管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设与管理规范的功能区及管理要求。规范应包括各功能区设施标准和管理制度、机构、专职人员要求 -/
def marketManagementStandards (zoneFacilities rules organization fullTimeStaff : Bool) : Bool :=
  zoneFacilities && rules && organization && fullTimeStaff

theorem personnelRequirementsNecessary : marketManagementStandards true true true false = false := rfl

example : marketManagementStandards true true true true = true := rfl
example : marketManagementStandards true false true true = false := rfl
```

</details>

> 第十一条　本条例实施前已建成的不符合本市、县农贸市场建设与管理规范要求的农贸市场，市、县（区）人民政府应当采取有效措施组织、督促市场开办者进行升级改造。

[第 11 条 · 既有不合规农贸市场升级改造 · 查看 Lean 形式化](北海市农贸市场管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有不合规农贸市场升级改造。条例实施前已建成且不符合当地规范时，属地政府应组织并督促开办者升级改造 -/
def marketUpgradeRequired (builtBefore conforms : Bool) : Bool :=
  builtBefore && !conforms

def marketUpgradeGovernmentDuties (organize urge : Bool) : Bool := organize && urge

theorem compliantLegacyMarketNoUpgradeTrigger :
    marketUpgradeRequired true true = false := rfl

example : marketUpgradeRequired true false && marketUpgradeGovernmentDuties true true = true := rfl
example : marketUpgradeRequired false false = false := rfl
```

</details>

> 第十八条　市场开办者应当按照相关防疫要求，履行防疫职责：
> （一）活禽经营应当具备相关动物防疫条件，实行存放区、宰杀区、售卖区分区域管理；
> （二）做好防疫消毒和病媒生物防控工作，指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施；
> （三）发生重大新发突发传染病、动植物疫情时，应当依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
> （四）法律、法规规定的其他义务。

[第 18 条 · 第三项，限市场开办者的配合义务 · 查看 Lean 形式化](北海市农贸市场管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项，限市场开办者的配合义务。重大新发突发传染病或动植物疫情发生时，市场开办者负有配合有关部门开展相关工作的义务。 -/
def cooperationRequired (marketOrganizer majorEmergingOutbreak animalOrPlantOutbreak : Bool) : Bool :=
  marketOrganizer && (majorEmergingOutbreak || animalOrPlantOutbreak)

theorem cooperationRequiredDuringAnimalOrPlantOutbreak (majorEmergingOutbreak : Bool) :
    cooperationRequired true majorEmergingOutbreak true = true := by
  cases majorEmergingOutbreak <;> decide

example : cooperationRequired true true false = true := by decide
example : cooperationRequired true false false = false := by decide
example : cooperationRequired false false true = false := by decide
```

</details>

> 第十九条　市场开办者应当按照下列要求，履行公共安全职责：
> （一）建立安全生产与消防安全制度，配备消防和应急救援人员，定期组织安全培训和消防演练。定期对消防设施、器材进行维护，保持疏散通道和消防通道畅通；
> （二）定期进行安全事故隐患排查治理，及时制止场内危害公共安全的行为；
> （三）法律、法规规定的其他义务。

[第 19 条 · 第一项，限制度及人员配置责任 · 查看 Lean 形式化](北海市农贸市场管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项，限制度及人员配置责任。市场开办者须建立安全生产制度和消防安全制度，并配置消防和应急救援人员。 -/
def meetsInstitutionalDuties
    (productionSafetySystem fireSafetySystem firePersonnel emergencyPersonnel : Bool) : Bool :=
  productionSafetySystem && fireSafetySystem && firePersonnel && emergencyPersonnel

theorem emergencyPersonnelStillRequired (productionSafetySystem fireSafetySystem : Bool) :
    meetsInstitutionalDuties productionSafetySystem fireSafetySystem true false = false := by
  cases productionSafetySystem <;> cases fireSafetySystem <;> decide

example : meetsInstitutionalDuties true true true true = true := by decide
example : meetsInstitutionalDuties true false true true = false := by decide
```

</details>

### [北海市合浦汉墓群保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f)

索引公布日 2018-08-07，施行日 2018-09-01。

> 第十三条　合浦汉墓群的保护范围划分为重点保护区和一般保护区。
> 重点保护区和一般保护区的具体范围见附件。

[第 13 条 · 汉墓群保护范围分区 · 查看 Lean 形式化](北海市合浦汉墓群保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汉墓群保护范围分区。保护范围划分为重点保护区和一般保护区，具体范围以附件为准。 -/
def inProtectionScope (inKeyZone inGeneralZone : Bool) : Bool :=
  inKeyZone || inGeneralZone

theorem keyZoneInProtectionScope (inGeneralZone : Bool) :
    inProtectionScope true inGeneralZone = true := by rfl

example : inProtectionScope false true = true := by decide
example : inProtectionScope false false = false := by decide
```

</details>

> 第十四条　合浦汉墓群的建设控制地带划分为一类建设控制地带和二类建设控制地带。
> 一类建设控制地带和二类建设控制地带的具体范围见附件。

[第 14 条 · 汉墓群建设控制地带分区 · 查看 Lean 形式化](北海市合浦汉墓群保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汉墓群建设控制地带分区。建设控制地带划分为一类和二类，具体范围以附件为准。 -/
def inConstructionControlBelt (inClassOne inClassTwo : Bool) : Bool :=
  inClassOne || inClassTwo

theorem classOneInControlBelt (inClassTwo : Bool) :
    inConstructionControlBelt true inClassTwo = true := by rfl

example : inConstructionControlBelt false true = true := by decide
example : inConstructionControlBelt false false = false := by decide
```

</details>

> 第二十条　合浦汉墓群的保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。但是，因特殊情况需要在合浦汉墓群的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证合浦汉墓群的安全，并经自治区人民政府批准，在批准前应当征得国务院文物行政部门同意。

[第 20 条 · 保护范围内其他建设工程的例外条件 · 查看 Lean 形式化](北海市合浦汉墓群保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内其他建设工程的例外条件。因特殊情况需要开展其他建设工程的，须保证汉墓群安全，先征得国务院文物行政部门同意，再经自治区人民政府批准。 -/
def otherConstructionException
    (specialNeed siteProtected priorNationalConsent regionalApproval : Bool) : Bool :=
  specialNeed && siteProtected && priorNationalConsent && regionalApproval

theorem priorConsentRequired (specialNeed siteProtected regionalApproval : Bool) :
    otherConstructionException specialNeed siteProtected false regionalApproval = false := by
  cases specialNeed <;> cases siteProtected <;> rfl

example : otherConstructionException true true true true = true := by decide
example : otherConstructionException true true true false = false := by decide
```

</details>

### [北海市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722)

索引公布日 2026-08-11，施行日 2026-09-01。

> 第十五条　照明设施的所有权人或者经营管理人，应当保持照明设施的完好，出现污损、破损、断亮或者其他影响城市容貌情形的，应当及时清洁、维修或者更换。

[第 15 条 · 照明设施影响市容时的维护义务 · 查看 Lean 形式化](北海市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 照明设施影响市容时的维护义务。污损、破损、断亮或其他影响市容情形触发及时清洁维修或更换 -/
def lightingMaintenanceRequired (dirty broken outage otherAppearanceImpact : Bool) : Bool :=
  dirty || broken || outage || otherAppearanceImpact

theorem outageTriggersLightingMaintenance :
    lightingMaintenanceRequired false false true false = true := rfl

example : lightingMaintenanceRequired true false false false = true := rfl
example : lightingMaintenanceRequired false false false false = false := rfl
```

</details>

> 第二十一条　在公共区域设置的各种护栏、杆线、路牌、箱、亭、健身器械、城市雕塑等设施，应当保持整洁、完好。因缺损、废弃等影响市容或者存在安全隐患的，所有权人或者经营管理人应当及时修复、更换或者清除。
> 禁止在前款规定的设施处晾晒、吊挂物品。

[第 21 条 · 公共区域设施的修复和禁止吊挂要求 · 查看 Lean 形式化](北海市城市市容和环境卫生管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共区域设施的修复和禁止吊挂要求。影响市容或存在安全隐患触发及时修复、更换或清除，另禁晾晒吊挂 -/
def publicFixtureRemedyRequired (appearanceImpact hazard : Bool) : Bool :=
  appearanceImpact || hazard

def publicFixtureUseProhibited (drying hanging : Bool) : Bool := drying || hanging

theorem hazardTriggersPublicFixtureRemedy (appearanceImpact : Bool) :
    publicFixtureRemedyRequired appearanceImpact true = true := by cases appearanceImpact <;> rfl

example : publicFixtureRemedyRequired true false && publicFixtureUseProhibited false true = true := rfl
example : publicFixtureRemedyRequired false false || publicFixtureUseProhibited false false = false := rfl
```

</details>

> 第二十二条　依附于城市道路建设各种管线的检查井（箱）和沟渠的所有权人或者管理人，应当在检查井（箱）盖、沟盖的相应部位设置标志，逐一编号登记。
> 所有权人或者管理人应当保持检查井（箱）盖、沟盖完好、正位，发现移位、破损或者缺失的，应当及时采取设置警示标志、护栏等临时防护措施，并在二十四小时内予以正位、修复或者补缺。

[第 22 条 · 检查井盖、沟盖异常后临时防护和恢复期限 · 查看 Lean 形式化](北海市城市市容和环境卫生管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查井盖、沟盖异常后临时防护和恢复期限。发现异常后须及时采取临时防护且二十四小时内恢复、修复或补缺 -/
def coverIncidentHandled (promptTemporaryProtection : Bool) (hoursToRestore : Nat) : Bool :=
  promptTemporaryProtection && decide (hoursToRestore ≤ 24)

theorem coverRestorationAfterDeadline (hours : Nat) (late : 24 < hours) :
    coverIncidentHandled true hours = false := by
  simp [coverIncidentHandled, Nat.not_le_of_gt late]

example : coverIncidentHandled true 24 = true := rfl
example : coverIncidentHandled true 25 = false := rfl
example : coverIncidentHandled false 12 = false := rfl
```

</details>

> 第六十二条　本条例自2026年9月1日起施行。

[第 62 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [北海市民宿管理和促进条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e)

索引公布日 2023-06-15，施行日 2023-07-01。

> 第六条　文化和旅游部门负责民宿的发展协调工作，宣传贯彻等级民宿标准，统筹开展等级民宿评定和产品推介活动，支持、引导民宿创建品牌，指导开展民宿经营管理业务培训。
> 公安机关负责民宿治安管理工作，指导和监督民宿经营者安装、维护治安管理信息系统，配置必要的安全防范设施。
> 市场监督管理部门负责民宿经营主体的商事登记，依法查处无照经营行为，负责食品安全监督管理，指导和监管民宿价格和收费，定期向相关部门推送民宿登记信息。
> 自然资源部门会同农业农村部门监督管理民宿农村集体建设用地使用权的流转，负责民宿建设用地地质灾害预防和治理工作。
> 消防部门依法对民宿经营者履行法定消防安全职责情况实施监督抽查，建立日常监管机制，指导开展民宿消防安全隐患整治和民宿消防安全培训工作。
> 卫生健康部门负责民宿卫生监督管理，加强防疫管理，做好民宿经营场所卫生许可和从业人员健康审查。
> 发展和改革、住房和城乡建设、生态环境、农业农村、商务、应急管理、综合行政执法、行政审批等部门在各自职责范围内做好民宿经营的监督管理工作。

[第 6 条 · 市场监管部门商事登记及登记信息推送职责 · 查看 Lean 形式化](北海市民宿管理和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监管部门商事登记及登记信息推送职责。检查民宿经营主体商事登记和定期向相关部门推送登记信息。 -/
def registrationDutiesMet (registersOperators sharesRegularlyWithRelevantDepartments : Bool) : Bool :=
  registersOperators && sharesRegularlyWithRelevantDepartments

theorem registrationDoesNotReplaceRegularSharing :
    registrationDutiesMet true false = false := by decide

example : registrationDutiesMet true true = true := by decide
example : registrationDutiesMet false true = false := by decide
```

</details>

> 第十八条　民宿经营者应当保持环境卫生整洁，加强卫生管理，公共用品用具应当一客一换一消毒，禁止重复使用一次性用品用具，直接为消费者服务的人员应当持有健康证明。
> 民宿经营者应当按照公共场所卫生管理有关规定，做好经营场所和相关设施的消毒，按照有关规定设置防鼠、防蚊、防蝇、防蟑螂等设施。
> 发生突发公共卫生事件时，民宿经营者应当按照有关规定，配合有关部门实施预防、控制措施，落实相应传染病疫情控制处置措施，必要时，按照规定采取停止营业、封闭有关区域、封存相关物品等有效应对措施。

[第 18 条 · 民宿一次性用品用具重复使用禁令 · 查看 Lean 形式化](北海市民宿管理和促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民宿一次性用品用具重复使用禁令。一次性用品用具且发生重复使用时，构成该项禁令所禁止的行为。 -/
def prohibitedDisposableReuse (disposable reused : Bool) : Bool :=
  disposable && reused

theorem reusingDisposableGuestSuppliesIsProhibited :
    prohibitedDisposableReuse true true = true := by decide

example : prohibitedDisposableReuse true false = false := by decide
example : prohibitedDisposableReuse false true = false := by decide
```

</details>

### [北海市海上丝绸之路史迹保护条例](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079)

索引公布日 2019-12-18，施行日 2019-12-30。

> 第一条　为了加强北海市海上丝绸之路史迹（以下简称"海丝史迹"）的有效保护和合理利用，继承中华民族优秀的历史文化遗产，弘扬海上丝绸之路精神，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《广西壮族自治区文物保护条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 遗产保护与利用两项立法目的 · 查看 Lean 形式化](北海市海上丝绸之路史迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗产保护与利用两项立法目的。采用有效保护与合理利用并行的目标条件。 -/
def servesProtectionAndUse (protects usesReasonably : Bool) : Bool :=
  protects && usesReasonably

theorem useAloneMissesHeritagePurpose :
    servesProtectionAndUse false true = false := by decide

example : servesProtectionAndUse true true = true := by decide
example : servesProtectionAndUse true false = false := by decide
```

</details>

> 第十四条　海丝史迹所在地县（区）人民政府应当依法组织海丝史迹管理机构采取下列保护措施：
> （一）在保护范围边界设置保护标志及其说明、界标、标志碑（牌）和其他保护设施，在建设控制地带边界设置界标和标志碑（牌）；
> （二）完善文物记录档案，建立健全海丝史迹信息数据库，配置保护设施，加强对出土文物的保护；
> （三）建立海丝史迹监测系统，加强日常监测、定期监测和反应性监测，负责对海丝史迹进行巡查，及时制止各种违法行为；
> （四）做好安全防范工作，落实防火、防盗、防水、防虫、防坍塌、防台风等安全措施，制定应急预案，及时向有关主管部门报告险情；
> （五）完善海丝史迹本体保护措施，整治海丝史迹周边环境；
> （六）落实法律、法规和海丝史迹保护规划规定的其他保护措施。

[第 14 条 · 第二项档案、数据库两项措施 · 查看 Lean 形式化](北海市海上丝绸之路史迹保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项档案、数据库两项措施。所在地县区政府依法组织史迹管理机构完善记录档案并建立健全信息数据库。 -/
def recordMeasuresComplete (archivesImproved databaseEstablishedAndImproved : Bool) : Bool :=
  archivesImproved && databaseEstablishedAndImproved

theorem archivesAloneDoNotCompleteRecordMeasures :
    recordMeasuresComplete true false = false := by decide

example : recordMeasuresComplete true true = true := by decide
example : recordMeasuresComplete false true = false := by decide
```

</details>

> 第十五条　海丝史迹的保护范围内不得进行与海丝史迹保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在海丝史迹的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证海丝史迹的安全，并依法履行审批手续。
> 经批准在海丝史迹的建设控制地带内进行的建设工程，应当与海丝史迹周围的环境风貌相协调，不得危及海丝史迹的安全，不得破坏海丝史迹的历史风貌。

[第 15 条 · 保护范围内特殊情形涉建工程的审批 · 查看 Lean 形式化](北海市海上丝绸之路史迹保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内特殊情形涉建工程的审批。对保护范围内因特殊情况需要的其他建设工程，标记依法履行审批手续的要求。 -/
def specialConstructionApprovalRequired (insideProtectedArea specialNeed : Bool) : Bool :=
  insideProtectedArea && specialNeed

theorem specialWorksInsideRequireApproval :
    specialConstructionApprovalRequired true true = true := by decide

example : specialConstructionApprovalRequired false true = false := by decide
example : specialConstructionApprovalRequired true false = false := by decide
```

</details>

### [北海市涠洲岛生态环境保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356)

索引公布日 2018-06-20，施行日 2018-07-01。

> 第二条　本条例适用于涠洲岛、斜阳岛岛屿及其海岸线向外6公里的海域范围,该范围以下简称涠洲岛生态环境保护范围。
> 在前款规定范围内从事生态环境保护以及相关开发利用和管理活动的单位和个人，应当遵守本条例。

[第 2 条 · 两岛及周边海域的地理范围与活动范围 · 查看 Lean 形式化](北海市涠洲岛生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两岛及周边海域的地理范围与活动范围。两岛陆地及海岸线向外六公里内海域，从事保护或相关开发利用和管理活动须遵守 -/
def islandProtectionArea (onEitherIsland relevantSea : Bool) (metres : Nat) : Bool :=
  onEitherIsland || (relevantSea && decide (metres ≤ 6000))

def islandRegulationApplies (inArea protection relatedUse relatedManagement : Bool) : Bool :=
  inArea && (protection || relatedUse || relatedManagement)

theorem sixKilometreBoundaryIncluded : islandProtectionArea false true 6000 = true := rfl

example : islandRegulationApplies (islandProtectionArea false true 6000) false true false = true := rfl
example : islandRegulationApplies (islandProtectionArea false true 6001) true false false = false := rfl
```

</details>

> 第二十二条　涠洲岛生态环境保护范围为野生鸟类禁猎区，禁止以任何方式猎捕、杀害和销售野生鸟类。

[第 22 条 · 生态环境保护范围内野生鸟类禁猎与禁售 · 查看 Lean 形式化](北海市涠洲岛生态环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境保护范围内野生鸟类禁猎与禁售。保护范围内捕猎、杀害、销售野生鸟类任一受禁 -/
def wildBirdActivityProhibited (inArea hunting killing selling : Bool) : Bool :=
  inArea && (hunting || killing || selling)

theorem wildBirdSaleProhibitedWithoutHunting :
    wildBirdActivityProhibited true false false true = true := rfl

example : wildBirdActivityProhibited true true false false = true := rfl
example : wildBirdActivityProhibited false false false true = false := rfl
```

</details>

> 第二十三条　禁止制造、销售、使用国家和自治区禁用的渔具。
> 禁止炸鱼、毒鱼、电鱼和使用高压水枪、电子射枪、拖网等破坏渔业资源的工具进行捕捞。

[第 23 条 · 禁用渔具的制造、销售、使用 · 查看 Lean 形式化](北海市涠洲岛生态环境保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁用渔具的制造、销售、使用。限于首款，国家或自治区禁用的渔具不得制造、销售或使用 -/
def bannedGearActivity (nationalBan regionalBan manufacture sell use : Bool) : Bool :=
  (nationalBan || regionalBan) && (manufacture || sell || use)

theorem regionalGearBanBarsSale : bannedGearActivity false true false true false = true := rfl

example : bannedGearActivity true false true false false = true := rfl
example : bannedGearActivity false false false false true = false := rfl
```

</details>

> 第三十一条　涠洲岛旅游发展应当以生态环境承载力为前提，旅游项目、景点和线路的规划、建设应当符合生态环境保护的要求，上岛游客实行总量控制。

[第 31 条 · 涠洲岛旅游发展及上岛游客管控 · 查看 Lean 形式化](北海市涠洲岛生态环境保护条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涠洲岛旅游发展及上岛游客管控。旅游发展以生态环境承载力为前提，旅游项目、景点和线路的规划和建设须符合生态环境保护要求，上岛游客实行总量控制。 -/
def meetsTourismRequirements
    (respectsCapacity planningComplies constructionComplies controlsVisitorTotal : Bool) : Bool :=
  respectsCapacity && planningComplies && constructionComplies && controlsVisitorTotal

theorem visitorCapRequired (planningComplies constructionComplies : Bool) :
    meetsTourismRequirements true planningComplies constructionComplies false = false := by
  cases planningComplies <;> cases constructionComplies <;> decide

example : meetsTourismRequirements true true true true = true := by decide
example : meetsTourismRequirements false true true true = false := by decide
```

</details>

> 第三十三条　严格控制在沙滩、海上经营游乐项目的类型及数量。经依法批准经营的旅游项目实行安全责任业主负责制。

[第 33 条 · 沙滩、海上游乐项目管控与旅游项目业主责任 · 查看 Lean 形式化](北海市涠洲岛生态环境保护条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沙滩、海上游乐项目管控与旅游项目业主责任。在沙滩或者海上经营的游乐项目须严格控制类型及数量，经依法批准经营的旅游项目由该项目业主承担安全责任。 -/
def strictTypesAndCountsControl (recreation onBeach offshore : Bool) : Bool :=
  recreation && (onBeach || offshore)

def ownerResponsibleForSafety (tourismProject lawfullyApproved : Bool) : Bool :=
  tourismProject && lawfullyApproved

theorem offshoreRecreationControlAndApprovedOwnerResponsibility (onBeach : Bool) :
    strictTypesAndCountsControl true onBeach true = true ∧
    ownerResponsibleForSafety true true = true := by
  cases onBeach <;> decide

example : strictTypesAndCountsControl true true false = true := by decide
example : strictTypesAndCountsControl true false false = false := by decide
example : ownerResponsibleForSafety true false = false := by decide
```

</details>

### [北海市矿产资源保护条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24)

索引公布日 2020-04-14，施行日 2020-05-01。

> 第二十六条　本条例自2020年5月1日开始实施。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](北海市矿产资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。本条例自2020年5月1日开始实施。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedStatedStartDate (validDateYYYYMMDD : Nat) : Bool :=
  decide (20200501 ≤ validDateYYYYMMDD)

theorem startsOnStatedDate : reachedStatedStartDate 20200501 = true := by decide

example : reachedStatedStartDate 20200430 = false := by decide
example : reachedStatedStartDate 20200502 = true := by decide
```

</details>

### [北海市立法条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce)

按索引 2025-10-01 公布版本，2025-10-01 施行。

> 第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。
> 向社会公开征求意见的时间一般不少于三十日。
> 向社会公开征求意见的情况，由常务委员会法制工作机构负责收集并研究处理。

[第 48 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](北海市立法条例.lean#L13)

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

> 第六十八条　在市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。

[第 68 条 · 地方性法规标准文本 · 查看 Lean 形式化](北海市立法条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规标准文本。登载于市人民代表大会常务委员会公报的地方性法规文本具有标准文本地位。 -/
def standardTextUnderArticle68 (localRegulation publishedInMunicipalStandingCommitteeGazette : Bool)
    : Bool :=
  localRegulation && publishedInMunicipalStandingCommitteeGazette

theorem localRegulationTextRequired (publishedInGazette : Bool) :
    standardTextUnderArticle68 false publishedInGazette = false := by
  cases publishedInGazette <;> decide

example : standardTextUnderArticle68 true true = true := by decide
example : standardTextUnderArticle68 true false = false := by decide
```

</details>

### [北海市网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6)

索引公布日 2025-07-31，施行日 2025-09-01。

> 第十条　网格长具体负责本网格内网格化服务管理事项的落实，开展宣传法律法规、采集基础信息、走访服务群众、排查风险隐患、化解矛盾纠纷和信息上报等网格化服务管理工作。
> 网格员负责协助网格长开展网格化服务管理工作，及时向网格长上报有关信息。

[第 10 条 · 网格工作中的信息上报 · 查看 Lean 形式化](北海市网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格工作中的信息上报。网格员及时向网格长上报有关信息。 -/
inductive GridRole where
  | leader
  | member
  deriving DecidableEq

def memberReportValid (recipient : GridRole) (timely : Bool) : Bool :=
  decide (recipient = .leader) && timely

theorem timelyLeaderReport : memberReportValid .leader true = true := by decide

example : memberReportValid .member true = false := by decide
example : memberReportValid .leader false = false := by decide
```

</details>

### [北海市重点历史文化街区保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c)

索引公布日 2018-12-14，施行日 2018-12-30。

> 第三条　重点历史文化街区保护范围包括核心保护范围和建设控制地带，具体以经批准公布的保护规划确定的范围为准。

[第 3 条 · 经批准公布的保护规划与两类分区 · 查看 Lean 形式化](北海市重点历史文化街区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准公布的保护规划与两类分区。以经批准公布的规划所划定核心保护范围或建设控制地带为准。 -/
def withinPlanProtectionArea (approved published core controlZone : Bool) : Bool :=
  approved && published && (core || controlZone)

theorem unpublishedPlanCannotDefineProtectedArea :
    withinPlanProtectionArea true false true false = false := by decide

example : withinPlanProtectionArea true true false true = true := by decide
example : withinPlanProtectionArea true true false false = false := by decide
```

</details>

> 第四条　重点历史文化街区的保护遵循政府主导、公众参与、保护优先、科学规划、合理利用的原则。

[第 4 条 · 街区保护的原则 · 查看 Lean 形式化](北海市重点历史文化街区保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街区保护的原则。同时检查政府主导、公众参与、保护优先、科学规划与合理利用。 -/
def followsDistrictProtectionPrinciples
    (governmentLead publicParticipation protectionFirst scientificPlanning reasonableUse : Bool) : Bool :=
  governmentLead && publicParticipation && protectionFirst && scientificPlanning && reasonableUse

theorem publicParticipationRemainsRequired :
    followsDistrictProtectionPrinciples true false true true true = false := by decide

example : followsDistrictProtectionPrinciples true true true true true = true := by decide
example : followsDistrictProtectionPrinciples true true false true true = false := by decide
```

</details>

> 第二十二条　重点历史文化街区核心保护范围内的消防设施、消防通道，应当按照有关的消防技术标准和规范设置，并保持消防通道畅通。确因保护重点历史文化街区的需要，无法按照标准和规范设置的，由市、县人民政府消防主管部门会同同级城乡规划主管部门制订相应的防火安全保障方案，并由消防主管部门监督方案的实施。

[第 22 条 · 核心保护范围内特殊情形的方案会同制订程序 · 查看 Lean 形式化](北海市重点历史文化街区保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护范围内特殊情形的方案会同制订程序。核心保护范围内确因保护街区需要且无法按标准规范设置时，触发同级主管部门会同制订方案程序。 -/
def jointPlanProcedureRequired (inCore conservationNeed cannotMeetStandards : Bool) : Bool :=
  inCore && conservationNeed && cannotMeetStandards

theorem departureAloneDoesNotTriggerJointPlan :
    jointPlanProcedureRequired true false true = false := by decide

example : jointPlanProcedureRequired true true true = true := by decide
example : jointPlanProcedureRequired false true true = false := by decide
```

</details>

> 第二十七条　重点历史文化街区核心保护范围内的交通管理由市、县人民政府公安机关交通管理部门根据保护规划要求，针对各重点历史文化街区的实际情况制定车辆通行、停放等管理规定，并负责组织实施。

[第 27 条 · 制定核心保护范围车辆管理规定所依据的条件 · 查看 Lean 形式化](北海市重点历史文化街区保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定核心保护范围车辆管理规定所依据的条件。核心保护范围车辆管理规定应依据保护规划要求并结合街区实际情况。 -/
def trafficRuleBasesMet (followsProtectionPlan reflectsDistrictConditions : Bool) : Bool :=
  followsProtectionPlan && reflectsDistrictConditions

theorem districtConditionsMustInformTrafficRules :
    trafficRuleBasesMet true false = false := by decide

example : trafficRuleBasesMet true true = true := by decide
example : trafficRuleBasesMet false true = false := by decide
```

</details>

### [北海市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9)

索引公布日 2022-12-09，施行日 2022-12-20。

> 第四条　非物质文化遗产保护和传承坚持以社会主义核心价值观为引领，铸牢中华民族共同体意识，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府负责、部门协同、社会参与的原则，注重非物质文化遗产的真实性、整体性和传承性。

[第 4 条 · 政府负责、部门协同、社会参与原则 · 查看 Lean 形式化](北海市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府负责、部门协同、社会参与原则。同时检查非物质文化遗产保护和传承的三项治理原则。 -/
def followsHeritageGovernance (governmentResponsibility departmentCoordination publicParticipation : Bool) : Bool :=
  governmentResponsibility && departmentCoordination && publicParticipation

theorem governmentCoordinationStillNeedsParticipation :
    followsHeritageGovernance true true false = false := by decide

example : followsHeritageGovernance true true true = true := by decide
example : followsHeritageGovernance true false true = false := by decide
```

</details>

> 第八条　文化和旅游主管部门依法对本行政区域内非物质文化遗产开展调查，建立非物质文化遗产档案和数据库，加强档案数字化建设，妥善保存相关实物和资料，除依法应当保密的外，档案及相关数据信息应当予以公开。

[第 8 条 · 档案及相关数据信息公开例外 · 查看 Lean 形式化](北海市非物质文化遗产保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案及相关数据信息公开例外。对档案及相关数据信息，依法应当保密时排除本条一般公开义务。 -/
def heritageDisclosureRequired (isArchiveOrRelatedData legallyConfidential : Bool) : Bool :=
  isArchiveOrRelatedData && !legallyConfidential

theorem legallyConfidentialArchivesExempt :
    heritageDisclosureRequired true true = false := by decide

example : heritageDisclosureRequired true false = true := by decide
example : heritageDisclosureRequired false false = false := by decide
```

</details>

> 第二十二条　市人民政府普及推广有地方特色的非物质文化遗产知识，指导、支持在中小学开设非物质文化遗产特色课程。

[第 22 条 · 市政府两项推广职责 · 查看 Lean 形式化](北海市非物质文化遗产保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府两项推广职责。检查市政府是否普及推广地方特色非遗知识，并指导、支持中小学开设特色课程。 -/
def localHeritageEducationMet (promotesKnowledge guidesCourses supportsCourses : Bool) : Bool :=
  promotesKnowledge && guidesCourses && supportsCourses

theorem knowledgePromotionDoesNotReplaceCourseSupport :
    localHeritageEducationMet true true false = false := by decide

example : localHeritageEducationMet true true true = true := by decide
example : localHeritageEducationMet true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [北海市养犬管理条例](原文/北海市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [3](北海市养犬管理条例.lean#L11) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 5 条 · 并列四项任务](条文补录1101.lean#L13) · [6](北海市养犬管理条例.lean#L25) · [第 7 条 · 主体许可行为](条文补录901.lean#L12) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L13) · [9](北海市养犬管理条例.lean#L42) · [第 10 条 · 期限余量](数值规则.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L14) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 13 条 · 日数余量](条文补录001.lean#L31) · [第 14 条 · 全部条件](条文补录001.lean#L47) · [第 15 条 · 全部条件](条文补录001.lean#L63) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 日数余量](条文补录001.lean#L79) · [第 18 条 · 周期办理](条文补录1201.lean#L13) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 20 条 · 禁止行为](条文补录001.lean#L97) · [第 21 条 · 分项义务](条文补录301.lean#L14) · [第 22 条 · 立即办理](条文补录1201.lean#L26) · [第 23 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L12) · [第 25 条 · 日数余量](条文补录001.lean#L119) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [27](北海市养犬管理条例.lean#L69) · [第 28 条 · 法律法规转致](条文补录1001.lean#L13) · [第 29 条 · 罚款区间](条文补录001.lean#L133) · [第 30 条 · 罚款区间](条文补录001.lean#L150) · [第 31 条 · 责令事项及前提核对](条文补录14401.lean#L11) · [第 32 条 · 罚款区间](条文补录001.lean#L169) · [第 33 条 · 何时开始施行](条文补录001.lean#L182) |
| [北海市农贸市场管理条例](原文/北海市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L38) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [5](北海市农贸市场管理条例.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 阶段禁止](条文补录501.lean#L15) · [第 8 条 · 规定要求核对](条文补录1401.lean#L13) · [9](北海市农贸市场管理条例.lean#L28) · [第 10 条 · 会同办理](条文补录1201.lean#L39) · [11](北海市农贸市场管理条例.lean#L45) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 提前量](条文补录101.lean#L13) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 15 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [18](北海市农贸市场管理条例.lean#L71) · [19](北海市农贸市场管理条例.lean#L91) · [第 20 条 · 数量下限](条文补录101.lean#L26) · [第 21 条 · 法律法规转致](条文补录1001.lean#L26) · [第 22 条 · 罚款区间](数值规则.lean#L27) · [第 23 条 · 罚款区间](条文补录001.lean#L195) · [第 24 条 · 罚款区间](条文补录001.lean#L211) · [第 25 条 · 罚款区间](条文补录001.lean#L226) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 27 条 · 何时开始施行](条文补录14402.lean#L14) |
| [北海市合浦汉墓群保护条例](原文/北海市合浦汉墓群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 直接负责事项](条文补录801.lean#L41) · [第 8 条 · 主体许可行为](条文补录901.lean#L25) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 11 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L38) · [13](北海市合浦汉墓群保护条例.lean#L11) · [14](北海市合浦汉墓群保护条例.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L23) · [第 16 条 · 义务](行为规范001.lean#L27) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L31) · [第 19 条 · 禁止行为](条文补录001.lean#L241) · [20](北海市合浦汉墓群保护条例.lean#L41) · [第 21 条 · 禁止行为](条文补录001.lean#L262) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 24 条 · 阶段义务](条文补录501.lean#L41) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 可选办理方式](条文补录3101.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L35) · [第 28 条 · 义务](行为规范001.lean#L39) · [第 29 条 · 法律法规转致](条文补录1001.lean#L39) · [第 30 条 · 罚款区间](条文补录001.lean#L278) · [第 31 条 · 罚款区间](数值规则.lean#L47) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 33 条 · 罚款区间](条文补录001.lean#L296) · [第 34 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 35 条 · 何时开始施行](条文补录14201.lean#L14) |
| [北海市城市市容和环境卫生管理条例](原文/北海市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L46) · [第 8 条 · 及时办理](条文补录1201.lean#L52) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 分项义务](条文补录301.lean#L54) · [第 13 条 · 标准规范核对](条文补录1401.lean#L26) · [第 14 条 · 禁止](行为规范001.lean#L50) · [15](北海市城市市容和环境卫生管理条例.lean#L11) · [第 16 条 · 规定要求核对](条文补录1401.lean#L39) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 18 条 · 禁止](行为规范001.lean#L54) · [第 19 条 · 禁止](行为规范001.lean#L58) · [第 20 条 · 禁止](行为规范001.lean#L62) · [21](北海市城市市容和环境卫生管理条例.lean#L25) · [22](北海市城市市容和环境卫生管理条例.lean#L42) · [第 23 条 · 两项禁止](条文补录601.lean#L14) · [第 24 条 · 标准规范核对](条文补录1401.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L66) · [第 26 条 · 禁止行为](条文补录001.lean#L309) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 28 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 29 条 · 禁止行为](条文补录001.lean#L327) · [第 30 条 · 明示途径核对](条文补录2701.lean#L12) · [第 31 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 32 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 34 条 · 并列三项任务](条文补录1101.lean#L26) · [第 35 条 · 普遍禁止](条文补录701.lean#L14) · [第 36 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 38 条 · 法律法规转致](条文补录1001.lean#L52) · [第 39 条 · 罚款区间](条文补录001.lean#L345) · [第 40 条 · 罚款区间](条文补录001.lean#L358) · [第 41 条 · 罚款区间](条文补录001.lean#L371) · [第 42 条 · 罚款区间](条文补录001.lean#L384) · [第 43 条 · 罚款区间](条文补录001.lean#L397) · [第 44 条 · 罚款区间](条文补录001.lean#L410) · [第 45 条 · 罚款区间](条文补录001.lean#L423) · [第 46 条 · 罚款区间](条文补录001.lean#L436) · [第 47 条 · 罚款区间](条文补录001.lean#L450) · [第 48 条 · 罚款区间](条文补录001.lean#L464) · [第 49 条 · 罚款区间](条文补录001.lean#L477) · [第 50 条 · 罚款区间](条文补录001.lean#L491) · [第 51 条 · 罚款区间](条文补录001.lean#L504) · [第 52 条 · 罚款区间](条文补录001.lean#L517) · [第 53 条 · 罚款区间](条文补录001.lean#L530) · [第 54 条 · 罚款区间](条文补录001.lean#L543) · [第 55 条 · 罚款区间](条文补录001.lean#L557) · [第 56 条 · 罚款区间](条文补录001.lean#L570) · [第 57 条 · 罚款区间](条文补录001.lean#L583) · [第 58 条 · 罚款区间](条文补录001.lean#L596) · [第 59 条 · 处罚条件及认定核对](条文补录14401.lean#L29) · [第 60 条 · 罚款区间](条文补录001.lean#L609) · [第 61 条 · 罚款区间](条文补录001.lean#L622) · [62](施行日期.lean#L1) |
| [北海市民宿管理和促进条例](原文/北海市民宿管理和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L94) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 并列四项任务](条文补录1101.lean#L39) · [6](北海市民宿管理和促进条例.lean#L11) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 条件义务](条文补录401.lean#L28) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 11 条 · 条件下的两项禁止](条文补录601.lean#L66) · [第 12 条 · 分句条件义务](条文补录601.lean#L79) · [第 13 条 · 加强工作](条文补录1701.lean#L38) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 17 条 · 义务](行为规范001.lean#L96) · [18](北海市民宿管理和促进条例.lean#L31) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 22 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 23 条 · 主体许可行为](条文补录901.lean#L51) · [第 24 条 · 义务](行为规范001.lean#L100) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 26 条 · 法律法规转致](条文补录1001.lean#L78) · [第 27 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 28 条 · 何时开始施行](条文补录001.lean#L707) |
| [北海市海上丝绸之路史迹保护条例](原文/北海市海上丝绸之路史迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079) | 30 | [1](北海市海上丝绸之路史迹保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L110) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 10 条 · 公示公开要求](条文补录2401.lean#L11) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 12 条 · 义务](行为规范001.lean#L107) · [第 13 条 · 组织职责核对](条文补录2801.lean#L52) · [14](北海市海上丝绸之路史迹保护条例.lean#L25) · [15](北海市海上丝绸之路史迹保护条例.lean#L45) · [第 16 条 · 日数余量](条文补录001.lean#L720) · [第 17 条 · 列举前两项禁止核对](条文补录6101.lean#L28) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 20 条 · 规定要求核对](条文补录1401.lean#L91) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 22 条 · 并列三项任务](条文补录1101.lean#L52) · [第 23 条 · 并列两项任务](条文补录1101.lean#L65) · [第 24 条 · 并列两项任务](条文补录1101.lean#L78) · [第 25 条 · 法律法规转致](条文补录1001.lean#L91) · [第 26 条 · 罚款区间](条文补录001.lean#L734) · [第 27 条 · 罚款区间](数值规则.lean#L73) · [第 28 条 · 罚款区间](条文补录001.lean#L749) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 30 条 · 何时开始施行](条文补录001.lean#L767) |
| [北海市涠洲岛生态环境保护条例](原文/北海市涠洲岛生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](北海市涠洲岛生态环境保护条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 条件许可行为](条文补录901.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L114) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 公示公开要求](条文补录2401.lean#L24) · [第 9 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L122) · [第 11 条 · 义务](行为规范001.lean#L126) · [第 12 条 · 义务](行为规范001.lean#L130) · [第 13 条 · 义务](行为规范001.lean#L134) · [第 14 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L138) · [第 18 条 · 列举前两项禁止核对](条文补录6101.lean#L45) · [第 19 条 · 禁止行为](条文补录001.lean#L780) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 21 条 · 义务](行为规范001.lean#L142) · [22](北海市涠洲岛生态环境保护条例.lean#L28) · [23](北海市涠洲岛生态环境保护条例.lean#L42) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 26 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 27 条 · 规划方案核对](条文补录1401.lean#L104) · [第 28 条 · 依法许可事项核对](条文补录5501.lean#L26) · [第 29 条 · 制定文件](条文补录1601.lean#L116) · [第 30 条 · 条件义务](条文补录401.lean#L41) · [31](北海市涠洲岛生态环境保护条例.lean#L66) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [33](北海市涠洲岛生态环境保护条例.lean#L82) · [第 34 条 · 规定要求核对](条文补录1401.lean#L117) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 39 条 · 法律法规转致](条文补录1001.lean#L104) · [第 40 条 · 罚款区间](条文补录001.lean#L798) · [第 41 条 · 罚款区间](条文补录001.lean#L813) · [第 42 条 · 罚款区间](数值规则.lean#L86) · [第 43 条 · 限期指令核对](条文补录2601.lean#L40) · [第 44 条 · 罚款区间](条文补录001.lean#L828) · [第 45 条 · 罚款区间](条文补录001.lean#L841) · [第 46 条 · 倍数罚款](条文补录101.lean#L65) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 48 条 · 何时开始施行](条文补录14402.lean#L28) |
| [北海市矿产资源保护条例](原文/北海市矿产资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 4 条 · 并列五项任务](条文补录1101.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 9 条 · 条件义务](条文补录401.lean#L54) · [第 10 条 · 决定审批主体](条文补录2201.lean#L25) · [第 11 条 · 规定要求核对](条文补录1401.lean#L130) · [第 12 条 · 分句条件义务](条文补录601.lean#L105) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 14 条 · 条件禁止](条文补录401.lean#L67) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 两项禁止](条文补录601.lean#L118) · [第 18 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 19 条 · 并列时效核对](条文补录2301.lean#L12) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 21 条 · 法律法规转致](条文补录1001.lean#L130) · [第 22 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 23 条 · 责令事项核对](条文补录2601.lean#L54) · [第 24 条 · 罚款区间](数值规则.lean#L99) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L143) · [26](北海市矿产资源保护条例.lean#L11) |
| [北海市立法条例](原文/北海市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 10 条 · 主体许可行为](条文补录901.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L149) · [第 12 条 · 并列行为核对](条文补录2301.lean#L26) · [第 13 条 · 决定审批主体](条文补录2201.lean#L38) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 18 条 · 书面方式](条文补录1201.lean#L78) · [第 19 条 · 组织实施主体](条文补录2201.lean#L51) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 23 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L78) · [第 26 条 · 决定审批主体](条文补录2201.lean#L64) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 31 条 · 过半数](条文补录101.lean#L79) · [第 32 条 · 决定审批主体](条文补录2201.lean#L77) · [第 33 条 · 条件义务](条文补录401.lean#L80) · [第 34 条 · 明确事项核对](条文补录3001.lean#L12) · [第 35 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 38 条 · 过半数](条文补录101.lean#L92) · [第 39 条 · 可选决策程序](条文补录3101.lean#L68) · [第 40 条 · 可选办理方式](条文补录3101.lean#L82) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 42 条 · 派员职责核对](条文补录2801.lean#L91) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 45 条 · 阶段义务](条文补录501.lean#L80) · [第 46 条 · 阶段义务](条文补录501.lean#L93) · [第 47 条 · 报告报送要求](条文补录2401.lean#L37) · [48](北海市立法条例.lean#L13) · [第 49 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 50 条 · 并列行为核对](条文补录2301.lean#L40) · [第 51 条 · 可选决策程序](条文补录3101.lean#L96) · [第 52 条 · 日数余量](条文补录001.lean#L854) · [第 53 条 · 条件义务](条文补录401.lean#L93) · [第 54 条 · 办理管理主体](条文补录2201.lean#L90) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 56 条 · 限定方式与选择办理](条文补录13801.lean#L11) · [第 57 条 · 会同机构与办理环节](条文补录14801.lean#L11) · [第 58 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 59 条 · 日数余量](条文补录001.lean#L868) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 61 条 · 日数余量](条文补录001.lean#L881) · [第 62 条 · 办理管理主体](条文补录2201.lean#L103) · [第 63 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 64 条 · 条件许可行为](条文补录901.lean#L90) · [第 65 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 66 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 67 条 · 遵照依据核对](条文补录2701.lean#L38) · [68](北海市立法条例.lean#L45) · [第 69 条 · 及时办理](条文补录1201.lean#L91) · [第 70 条 · 条件义务](条文补录401.lean#L106) · [第 71 条 · 直接负责事项](条文补录801.lean#L131) · [第 72 条 · 条件义务](条文补录401.lean#L119) · [第 73 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 74 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 75 条 · 义务](行为规范001.lean#L153) · [第 76 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 77 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 78 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 79 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 80 条 · 何时开始施行](条文补录14201.lean#L28) |
| [北海市网格化服务管理条例](原文/北海市网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L127) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 任一情形](条文补录001.lean#L894) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L160) · [第 9 条 · 匹配关系核对](条文补录2701.lean#L51) · [10](北海市网格化服务管理条例.lean#L11) · [第 11 条 · 并列两项任务](条文补录1101.lean#L104) · [第 12 条 · 并列义务](条文补录401.lean#L132) · [第 13 条 · 条件禁止](条文补录401.lean#L145) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 15 条 · 并列五项任务](条文补录1101.lean#L117) · [第 16 条 · 义务](行为规范001.lean#L164) · [第 17 条 · 义务](行为规范001.lean#L168) · [第 18 条 · 分句条件义务](条文补录601.lean#L131) · [第 19 条 · 分项义务](条文补录301.lean#L145) · [第 20 条 · 义务](行为规范001.lean#L172) · [第 21 条 · 及时办理](条文补录1201.lean#L104) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 24 条 · 何时开始施行](条文补录001.lean#L912) |
| [北海市重点历史文化街区保护条例](原文/北海市重点历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](北海市重点历史文化街区保护条例.lean#L11) · [4](北海市重点历史文化街区保护条例.lean#L25) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 制定编制主体](条文补录2201.lean#L116) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 10 条 · 并列公开核对](条文补录2301.lean#L54) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 13 条 · 规划方案核对](条文补录1401.lean#L143) · [第 14 条 · 数量下限](条文补录101.lean#L105) · [第 15 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 17 条 · 主体许可行为](条文补录901.lean#L103) · [第 18 条 · 普遍禁止](条文补录701.lean#L40) · [第 19 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 20 条 · 规划方案核对](条文补录1401.lean#L156) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [22](北海市重点历史文化街区保护条例.lean#L40) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 25 条 · 义务](行为规范001.lean#L179) · [第 26 条 · 职责分工事项](条文补录801.lean#L161) · [27](北海市重点历史文化街区保护条例.lean#L54) · [第 28 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 29 条 · 法律法规转致](条文补录1001.lean#L156) · [第 30 条 · 罚款区间](数值规则.lean#L112) · [第 31 条 · 同版引款前件](条文补录10201.lean#L12) · [第 32 条 · 同版引款前件](条文补录10201.lean#L30) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 34 条 · 同版引条前件](条文补录10201.lean#L48) · [第 35 条 · 会同分工核对](条文补录4401.lean#L12) · [第 36 条 · 何时开始施行](条文补录14201.lean#L45) |
| [北海市非物质文化遗产保护条例](原文/北海市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L163) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [4](北海市非物质文化遗产保护条例.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [8](北海市非物质文化遗产保护条例.lean#L25) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 10 条 · 义务](行为规范001.lean#L186) · [第 11 条 · 会同办理](条文补录1201.lean#L117) · [第 12 条 · 及时办理](条文补录1201.lean#L130) · [第 13 条 · 明示途径核对](条文补录2701.lean#L64) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 16 条 · 加强工作](条文补录1701.lean#L64) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 18 条 · 开展活动](条文补录1701.lean#L77) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 20 条 · 推动职责核对](条文补录2801.lean#L104) · [第 21 条 · 鼓励事项](条文补录1501.lean#L40) · [22](北海市非物质文化遗产保护条例.lean#L39) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 24 条 · 义务](行为规范001.lean#L190) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 26 条 · 法律法规转致](条文补录1001.lean#L169) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 28 条 · 何时开始施行](条文补录001.lean#L925) |
| [北海市城市绿化条例](原文/北海市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 组织开展职责核对](条文补录2801.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L73) · [第 8 条 · 工作日数余量](条文补录001.lean#L635) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 11 条 · 比例下限](条文补录101.lean#L44) · [第 12 条 · 主体许可行为](条文补录901.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L77) · [第 14 条 · 分句条件义务](条文补录601.lean#L27) · [第 15 条 · 组织实施主体](条文补录2201.lean#L12) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 18 条 · 并列原则核对](条文补录1401.lean#L65) · [第 19 条 · 列举情形之一](条文补录301.lean#L73) · [第 20 条 · 条件义务](条文补录401.lean#L15) · [第 21 条 · 禁止](行为规范001.lean#L81) · [第 22 条 · 工作日数余量](条文补录001.lean#L650) · [第 23 条 · 分句条件义务](条文补录601.lean#L40) · [第 24 条 · 义务与禁止](条文补录601.lean#L53) · [第 25 条 · 禁止](行为规范001.lean#L85) · [第 26 条 · 禁止行为](条文补录001.lean#L663) · [第 27 条 · 义务](行为规范001.lean#L89) · [第 28 条 · 法律法规转致](条文补录1001.lean#L65) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 30 条 · 罚款区间](数值规则.lean#L60) · [第 31 条 · 责令事项核对](条文补录2601.lean#L12) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 33 条 · 限期指令核对](条文补录2601.lean#L26) · [第 34 条 · 罚款区间](条文补录001.lean#L681) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 36 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 37 条 · 何时开始施行](条文补录001.lean#L694) |
