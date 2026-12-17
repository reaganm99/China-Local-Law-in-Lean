# 邢台市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 868 / 868 个可计条号，其中 848 条涉及具体规则，另有 20 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [邢台市传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73)

索引公布日 2021-06-08，施行日 2021-07-01。

> 第八条　传统村落所在地村民委员会应当做好下列工作:
> （一）宣传传统村落保护的相关法律法规和保护知识，参与编制和实施传统村落保护发展规划；
> （二）依法组织村民会议或者村民代表会议，按照民主参与、民主决策、民主管理、民主监督的原则，将传统村落保护事项纳入村规民约，指导、督促村民按照保护要求合理使用传统建筑；
> （三）参与搜集、整理传统村落、传统建筑的数量、种类、分布、现状等基本信息；
> （四）收集、保护已经坍塌、散落的传统建筑构件，对有毁损危险的传统建筑进行登记，并及时向乡（镇）人民政府报告；
> （五）成立志愿保护队伍，加强日常保护和消防安全巡查，对违反传统村落保护规定的行为进行劝阻、制止，并及时向乡（镇）人民政府报告；
> （六）及时公示传统村落保护项目信息，包括项目规模、内容、实施方、合同和投资额等信息；
> （七）法律法规规定的其他工作。

[第 8 条 · 第六项 · 查看 Lean 形式化](邢台市传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项。所在地村民委员会须及时公示项目规模、内容、实施方、合同和投资额等项目信息 -/
def timelyProjectDisclosure
    (timely scale content implementer contract investment : Bool) : Prop :=
  timely = true ∧ scale = true ∧ content = true ∧ implementer = true ∧
    contract = true ∧ investment = true

theorem timelyDisclosureIncludesContractAndInvestment
    {timely scale content implementer contract investment : Bool}
    (disclosed : timelyProjectDisclosure timely scale content implementer contract investment) :
    contract = true ∧ investment = true :=
  disclosed.2.2.2.2

example : timelyProjectDisclosure true true true true true true := by
  unfold timelyProjectDisclosure
  decide

example : ¬ timelyProjectDisclosure true true true true false true := by
  unfold timelyProjectDisclosure
  decide
```

</details>

> 第二十条　传统建筑的所有权人和使用权人应当按照保护发展规划的要求，对传统建筑进行维护和修缮。
> 传统建筑的所有权人或者使用权人自筹资金修缮传统建筑的，市、县级人民政府可以给予财政补助、贷款贴息或奖励。

[第 20 条 · 第二款 · 查看 Lean 形式化](邢台市传统村落保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。传统建筑所有权人或使用权人为修缮自筹资金时，市、县级人民政府可给予财政补助、贷款贴息或奖励 -/
def eligibleForDiscretionaryRepairSupport
    (owner user repairsTraditionalBuilding selfFunded : Bool) : Prop :=
  (owner = true ∨ user = true) ∧ repairsTraditionalBuilding = true ∧ selfFunded = true

theorem eligibleRepairMayQualifyForSupport {owner user : Bool}
    (hasRight : owner = true ∨ user = true) :
    eligibleForDiscretionaryRepairSupport owner user true true :=
  ⟨hasRight, rfl, rfl⟩

example : eligibleForDiscretionaryRepairSupport false true true true := by
  unfold eligibleForDiscretionaryRepairSupport
  decide

example : ¬ eligibleForDiscretionaryRepairSupport true false true false := by
  unfold eligibleForDiscretionaryRepairSupport
  decide
```

</details>

### [邢台市住宅小区消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba)

索引公布日 2026-10-15，施行日 2026-11-09。

> 第五条　市、县级人民政府应急管理部门对本行政区域内住宅小区的消防工作实施监督管理，并由本级人民政府消防救援机构负责实施。
> 市、县级人民政府住房和城乡建设、公安、市场监管、自然资源和规划等其他有关部门按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，在各自职责范围内做好住宅小区消防安全工作。

[第 5 条 · 第五条监督管辖 · 查看 Lean 形式化](邢台市住宅小区消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条监督管辖。市、县级应急管理部门对本行政区域内住宅小区的消防工作实施监督管理。 -/
inductive Level where
  | city | county | other
  deriving DecidableEq

def emergencySupervision (level : Level) (withinArea residentialCommunity : Bool) : Bool :=
  (level == .city || level == .county) && withinArea && residentialCommunity

theorem county_emergency_supervision :
    emergencySupervision .county true true = true := by decide

example : emergencySupervision .city true true = true := by decide
example : emergencySupervision .county false true = false := by decide
```

</details>

> 第九条　实行物业管理的住宅小区，物业服务人应当依法依约对管理区域内的共用消防设施进行维护管理，提供消防安全防范服务。物业服务人包括物业服务企业和其他管理人。
> 未实行物业管理的住宅小区，应当明确各方消防安全责任，并确定责任人对共用疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理。

[第 9 条 · 第九条责任归属 · 查看 Lean 形式化](邢台市住宅小区消防安全管理规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条责任归属。实行物业管理时由物业服务人承担规定职责，其他管理人也可属物业服务人。未实行物业管理时应明确各方责任并确定责任人。 -/
inductive ResponsibleParty where
  | serviceEnterprise | otherManager | designatedPerson
  deriving DecidableEq

def requiredRole (managedByPropertyService : Bool) (role : ResponsibleParty) : Bool :=
  if managedByPropertyService then role != .designatedPerson
  else role == .designatedPerson

theorem unmanaged_requires_designation :
    requiredRole false .designatedPerson = true := by decide

example : requiredRole true .otherManager = true := by decide
example : requiredRole false .serviceEnterprise = false := by decide
```

</details>

> 第二十五条　本规定自2026年11月9日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261109 day

theorem boundary : ¬ started 20261108 ∧ started 20261109 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [邢台市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023)

索引公布日 2020-10-15，施行日 2021-01-01。

> 第十条　广播、电视、报刊、网络等媒体应当做好有关养犬管理和养犬卫生防疫知识的宣传工作。

[第 10 条 · 媒体宣传职责 · 查看 Lean 形式化](邢台市养犬管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体宣传职责。对广播、电视、报刊、网络等媒体建模养犬管理与卫生防疫知识的宣传义务，限于宣传义务。 -/
inductive PublicityChannel where
  | radio | television | periodical | online | otherMedia | nonMedia

def dogPublicityDuties : PublicityChannel → Bool × Bool
  | .nonMedia => (false, false)
  | _ => (true, true)

theorem radioHasBothPublicityDuties : dogPublicityDuties .radio = (true, true) := rfl

example : dogPublicityDuties .online = (true, true) := rfl
example : dogPublicityDuties .nonMedia = (false, false) := rfl
```

</details>

> 第十二条　任何单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。
> 养犬管理相关部门应当公布举报、投诉电话，及时登记和处理举报、投诉信息，并将处理结果及时向投诉人、举报人反馈，同时为举报人、投诉人保密。
> 对查证属实的举报，相关单位应当予以适当物质奖励。

[第 12 条 · 违法养犬举报的奖励和保密 · 查看 Lean 形式化](邢台市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法养犬举报的奖励和保密。处理违法养犬举报时对举报人保密，查证属实时另给予适当物质奖励 -/
def reportDuties (isReport verified : Bool) : Bool × Bool :=
  (isReport, isReport && verified)

theorem verifiedReportPreservesConfidentialityAndEarnsReward :
    reportDuties true true = (true, true) := rfl

example : reportDuties true true = (true, true) := by decide
example : reportDuties true false = (true, false) := by decide
```

</details>

> 第十八条　重点管理区内养犬人应每年携带犬只、免疫证明以及养犬登记证到公安机关办理年检手续。

[第 18 条 · 重点管理区养犬人的年检和携带材料 · 查看 Lean 形式化](邢台市养犬管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区养犬人的年检和携带材料。重点管理区养犬人每年到公安机关办理年检，携带犬只、免疫证明和登记证。 -/
def annualInspectionOutstanding (ownerInKeyArea checkedThisYear : Bool) : Bool :=
  ownerInKeyArea && !checkedThisYear
example : annualInspectionOutstanding true false = true := rfl
example : annualInspectionOutstanding true true = false := rfl

-- 逐年按同一年检事项核对，以下只检查所需材料和受理机关。

def presentsAnnualInspectionItems
    (ownerInKeyArea atPublicSecurity bringsDog immunizationCertificate registration : Bool) :
    Bool :=
  ownerInKeyArea && atPublicSecurity && bringsDog &&
    immunizationCertificate && registration

theorem missingRegistrationFailsAnnualInspectionRequirements :
    presentsAnnualInspectionItems true true true true false = false := rfl

example : presentsAnnualInspectionItems true true true true true = true := rfl
example : presentsAnnualInspectionItems true false true true true = false := rfl
```

</details>

> 第四十三条　养犬人违反本条例规定，受到行政处罚的，相关信息依法计入社会信用信息公示系统。行政处罚累计超过三次或者被没收犬只的，五年内不予办理养犬登记。

[第 43 条 · 五年内不予办理养犬登记 · 查看 Lean 形式化](邢台市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五年内不予办理养犬登记。违反条例的行政处罚累计超过三次或者被没收犬只，适用五年登记限制 -/
def registrationBarred (penaltyCount : Nat) (confiscated withinFiveYears : Bool) : Bool :=
  withinFiveYears && (decide (penaltyCount > 3) || confiscated)

theorem confiscationTriggersRegistrationBar (penaltyCount : Nat) :
    registrationBarred penaltyCount true true = true := by
  simp [registrationBarred]

example : registrationBarred 4 false true = true := by decide
example : registrationBarred 3 false true = false := by decide
example : registrationBarred 1 true true = true := by decide
example : registrationBarred 4 true false = false := by decide
```

</details>

### [邢台市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508)

索引公布日 2024-06-13，施行日 2024-07-01。

> 第二十五条　在历史文化名镇、名村、街区核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
> 在历史文化名镇、名村、街区核心保护范围内，新建、扩建必要的基础设施和公共服务设施的，应当依法办理建设工程规划许可证或者乡村建设规划许可证。
> 鼓励聘用传统工匠，采用传统工艺和传统材料，严格保护历史格局、街巷肌理和传统风貌。

[第 25 条 · 核心保护范围内新建与扩建 · 查看 Lean 形式化](邢台市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护范围内新建与扩建。在历史文化名镇、名村、街区核心保护范围内，新建、扩建一般禁止。必要的基础设施和公共服务设施属于例外，应依法办理适用的规划许可证。 -/
inductive ConstructionActivity where
  | newBuild
  | expansion
  | other

inductive ProtectedAreaFacility where
  | necessaryInfrastructure
  | necessaryPublicService
  | other

inductive CoreAreaRule where
  | prohibited
  | planningPermitRequired
  | outsideScope
  deriving DecidableEq

def coreAreaConstructionRule (inCoveredCoreArea : Bool) (activity : ConstructionActivity)
    (facility : ProtectedAreaFacility) : CoreAreaRule :=
  let qualifyingActivity := match activity with
    | .newBuild | .expansion => true
    | .other => false
  if inCoveredCoreArea && qualifyingActivity then
    match facility with
    | .necessaryInfrastructure | .necessaryPublicService => .planningPermitRequired
    | .other => .prohibited
  else .outsideScope

theorem necessaryPublicServiceExpansionNeedsPermit :
    coreAreaConstructionRule true .expansion .necessaryPublicService = .planningPermitRequired := by
  decide

example : coreAreaConstructionRule true .newBuild .necessaryInfrastructure = .planningPermitRequired := by
  decide

example : coreAreaConstructionRule true .newBuild .other = .prohibited := by decide

example : coreAreaConstructionRule false .expansion .other = .outsideScope := by decide
```

</details>

> 第二十八条　市、县级人民政府应当按照保护规划的要求，采用“绣花”、“织补”等微改造方式，优先安排并组织相关部门建设和改善历史文化名镇、名村、街区保护范围内的道路、供（排）水、电力、环卫、消防等基础设施和公共服务设施。
> 在历史文化名镇、名村、街区保护范围内，确因保护需要，无法按照现行技术标准和规范设置基础设施的，住房和城乡建设、城市管理、交通运输、水务、消防等主管部门应当在各自职责范围内，制定相应的保障方案。

[第 28 条 · 基础设施保障方案义务 · 查看 Lean 形式化](邢台市历史文化名城保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基础设施保障方案义务。在历史文化名镇、名村、街区保护范围内，确因保护需要无法按照现行技术标准和规范设置基础设施时，主管部门应在各自职责范围内制定保障方案。 -/
def infrastructureSafeguardPlanRequired (inCoveredProtectionArea unableToMeetStandards : Bool)
    (causedByProtectionNeeds withinDepartmentResponsibility : Bool) : Bool :=
  inCoveredProtectionArea && unableToMeetStandards && causedByProtectionNeeds &&
    withinDepartmentResponsibility

theorem competentDepartmentMustPlanForProtectionConstraint :
    infrastructureSafeguardPlanRequired true true true true = true := by decide

example : infrastructureSafeguardPlanRequired true true true false = false := by decide

example : infrastructureSafeguardPlanRequired true true false true = false := by decide

example : infrastructureSafeguardPlanRequired true false true true = false := by decide
```

</details>

### [邢台市古树名木保护规定](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98)

索引公布日 2026-06-15，施行日 2026-07-01。

> 第九条　对古树按照下列标准实行分级保护：
> （一）树龄500年以上的，实行一级保护；
> （二）树龄300年以上不满500年的，实行二级保护；
> （三）树龄100年以上不满300年的，实行三级保护。
> 对名木均实行一级保护，不受树龄限制。

[第 9 条 · 古树名木保护等级 · 查看 Lean 形式化](邢台市古树名木保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木保护等级。名木一律一级；其余按树龄500、300、100年三个下限依次分为一级、二级、三级 -/
inductive ProtectionGrade where
  | first | second | third
  deriving DecidableEq

def protectionGrade (notable : Bool) (age : Nat) : Option ProtectionGrade :=
  if notable then some .first
  else if 500 ≤ age then some .first
  else if 300 ≤ age then some .second
  else if 100 ≤ age then some .third
  else none

theorem protectionOverridesAgeAndClassifiesMiddleBand (age : Nat) :
    protectionGrade true age = some .first ∧
    (300 ≤ age → age < 500 → protectionGrade false age = some .second) := by
  constructor
  · rfl
  · intro lower upper
    simp [protectionGrade, Nat.not_le.mpr upper, lower]

example : protectionGrade true 25 = some .first := by decide
example : protectionGrade false 299 = some .third := by decide
example : protectionGrade false 300 = some .second := by decide
example : protectionGrade false 499 = some .second := by decide
example : protectionGrade false 500 = some .first := by decide
example : protectionGrade false 99 = none := by decide
```

</details>

> 第十五条　县级人民政府古树名木主管部门应当按照有利于加强古树名木日常养护的原则，按照下列规定明确有关单位、个人作为古树名木的日常养护责任人：
> （一）国家机关、部队、社会团体、企事业单位和文物保护单位、宗教活动场所等用地范围内的古树名木，其所在单位为日常养护责任人；
> （二）机场、铁路、公路、河道、湖泊、水库等用地范围内的古树名木，其经营管理单位为日常养护责任人；
> （三）自然保护地、林场等用地范围内的古树名木，其管理单位为日常养护责任人；
> （四）城镇道路、公园、广场、绿地、游园等公共设施用地范围内的古树名木，其管理单位为日常养护责任人；
> （五）城镇居住小区和居民庭院范围内非个人所有的古树名木，业主委托的物业管理企业或者街道办事处为日常养护责任人；
> （六）农村集体土地上的古树名木，其土地使用权人为日常养护责任人；
> （七）古树名木属于个人所有的，其所有权人为日常养护责任人。
> 按照前款规定，仍存在权属不清或者日常养护责任人无力承担日常养护责任等情形的，由县级人民政府古树名木主管部门协调确定。

[第 15 条 · 第一款第五项及第二款适用于城镇居住小区和居民庭院的日常养护责任 · 查看 Lean 形式化](邢台市古树名木保护规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第五项及第二款适用于城镇居住小区和居民庭院的日常养护责任。对非个人所有的古树名木，通常由业主委托的物业管理企业或者街道办事处负责；权属仍不清或责任人无力承担时，由县级主管部门协调确定 -/
inductive ResidentialCareAssignment where
  | entrustedPropertyCompanyOrStreetOffice
  | countyAuthorityCoordinates
  deriving DecidableEq

def nonPersonalResidentialCare
    (ownershipRemainsUnclear caretakerUnable : Bool) : ResidentialCareAssignment :=
  if ownershipRemainsUnclear || caretakerUnable then .countyAuthorityCoordinates
  else .entrustedPropertyCompanyOrStreetOffice

theorem residentialCareNeedsCoordination (ownershipRemainsUnclear caretakerUnable : Bool)
    (trigger : ownershipRemainsUnclear = true ∨ caretakerUnable = true) :
    nonPersonalResidentialCare ownershipRemainsUnclear caretakerUnable =
      .countyAuthorityCoordinates := by
  rcases trigger with unclear | unable
  · simp [nonPersonalResidentialCare, unclear]
  · simp [nonPersonalResidentialCare, unable]

example : nonPersonalResidentialCare true false = .countyAuthorityCoordinates := by decide
example : nonPersonalResidentialCare false true = .countyAuthorityCoordinates := by decide
example : nonPersonalResidentialCare false false =
    .entrustedPropertyCompanyOrStreetOffice := by decide
```

</details>

> 第二十三条　在不损害古树名木及其生长环境的前提下，可以开展下列活动：
> （一）合理利用本市古槐、古柏、古牡丹、古板栗等古树名木资源开展保护技术、遗传育种、生物学等科学研究，推广应用科研成果；
> （二）结合历史文化名城保护、传统村落保护和红色文化、泉城文化等文化品牌传承教育以及传统节庆、民俗等，系统收集整理古树名木相关的民间传说、名人轶事、诗词歌赋等文化资料，挖掘古树名木的历史和文化价值，讲好古树名木故事，传承古树名木文化；
> （三）开展科普宣教和乡土文化教育，促进古树名木资源与生态旅游、研学实践、文创开发等产业融合发展；
> （四）古树名木属于传统经济树种的，相关权利人依法开展必要的生产经营活动。

[第 23 条 · 古树名木文化活动的许可条件 · 查看 Lean 形式化](邢台市古树名木保护规定.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木文化活动的许可条件。不损害古树及生长环境时可以开展文化资料整理或科普教育等列明活动 -/
def ancientTreeCulturalUsePermitted (harmsTree harmsGrowingEnvironment culturalDocumentation publicEducation : Bool) : Bool :=
  !harmsTree && !harmsGrowingEnvironment && (culturalDocumentation || publicEducation)

theorem ancientTreeCulturalUsePermittedBoundary :
    ancientTreeCulturalUsePermitted false false true true = true ∧ ancientTreeCulturalUsePermitted true false true true = false := by decide

example : ancientTreeCulturalUsePermitted false false true true = true := by decide
example : ancientTreeCulturalUsePermitted true false true true = false := by decide
```

</details>

### [邢台市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc)

按索引 2025-06-11 公布版本，2025-07-01 施行。

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](邢台市地方立法条例.lean#L13)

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

### [邢台市城乡生活垃圾处理一体化管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988)

索引公布日 2019-01-23，施行日 2019-01-01。

> 第八条　城乡生活垃圾分为以下四类：
> （一）可回收垃圾，是指适宜回收和资源利用的生活垃圾。主要包括：废纸，废塑料，废金属，废包装物，废旧纺织物，废弃电器电子产品，废玻璃，废纸塑铝复合包装等。
> （二）易腐垃圾，是指餐厨废弃物、家庭厨余垃圾和农业生产、集贸市场产生的容易腐烂的有机垃圾。主要包括：相关单位食堂、宾馆、饭店、家庭等产生的餐厨垃圾，农业生产过程中产生的有机废弃物，农贸市场、农产品批发市场产生的蔬菜瓜果垃圾、腐肉、肉碎骨、蛋壳、畜禽产品内脏等。
> （三）有害垃圾，是指对人体健康、自然环境造成直接或者潜在危害的生活垃圾。主要包括：废电池（镉镍电池、氧化汞电池、铅蓄电池等），废荧光灯管（日光灯管、节能灯等），废温度计，废血压计，废药品及其包装物，废油漆、溶剂及其包装物，废杀虫剂、消毒剂及其包装物，废胶片及废相纸等。
> （四）其他垃圾，是指前三项以外的生活垃圾。

[第 8 条 · 生活垃圾四类及类别示例 · 查看 Lean 形式化](邢台市城乡生活垃圾处理一体化管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾四类及类别示例。以各分项的代表性废弃物建模；其他垃圾对应前三项以外的生活垃圾。 -/
inductive WasteCategory where
  | recyclable | perishable | hazardous | other
  deriving DecidableEq

inductive HouseholdWasteExample where
  | wastePaper | vegetableScraps | spentFluorescentTube | outsideFirstThree

def wasteCategory : HouseholdWasteExample → WasteCategory
  | .wastePaper => .recyclable
  | .vegetableScraps => .perishable
  | .spentFluorescentTube => .hazardous
  | .outsideFirstThree => .other

theorem wastePaperIsRecyclable : wasteCategory .wastePaper = .recyclable := rfl

example : wasteCategory .vegetableScraps = .perishable := rfl
example : wasteCategory .spentFluorescentTube = .hazardous := rfl
example : wasteCategory .outsideFirstThree ≠ .recyclable := by decide
```

</details>

> 第二十四条　市、县级人民政府应当积极探索生活垃圾分类新模式，城镇地区财政部门应当在年度预算中列支专项费用，作为开展生活垃圾分类和低价值回收物回收的激励资金。

[第 24 条 · 城镇地区财政部门的专项费用安排 · 查看 Lean 形式化](邢台市城乡生活垃圾处理一体化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇地区财政部门的专项费用安排。在年度预算中列支专项费用，用于生活垃圾分类及低价值回收物回收激励 -/
def incentiveBudgetMet (annualSpecialExpense fundsSorting fundsLowValueRecovery : Bool) : Bool :=
  annualSpecialExpense && fundsSorting && fundsLowValueRecovery

theorem omittingRecoveryIncentiveFails (annualSpecialExpense fundsSorting : Bool) :
    incentiveBudgetMet annualSpecialExpense fundsSorting false = false := by
  simp [incentiveBudgetMet]

example : incentiveBudgetMet true true true = true := by decide
example : incentiveBudgetMet false true true = false := by decide
```

</details>

> 第三十九条　违反本条例第二十三条第二款规定，未按规定缴纳垃圾处理费的，由市、县级人民政府环境卫生行政主管部门责令限期缴纳。逾期不缴纳的，对单位处应当缴纳的垃圾处理费三倍以下且不超过三万元的罚款；对个人处应当缴纳的生活垃圾处理费三倍以下且不超过一千元的罚款。

[第 39 条 · 对责令限期缴费后仍逾期未缴者的罚款上限 · 查看 Lean 形式化](邢台市城乡生活垃圾处理一体化管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对责令限期缴费后仍逾期未缴者的罚款上限。逾期未缴才适用此罚款，单位上限为应缴费三倍与三万元的较小值，个人上限为应缴费三倍与一千元的较小值，金额按元建模 -/
def overdueFineCap (orderedToPay overdueUnpaid isUnit : Bool) (fee : Nat) : Option Nat :=
  if orderedToPay && overdueUnpaid then
    some (min (3 * fee) (if isUnit then 30000 else 1000))
  else none

theorem unitFineCapRespectsBothLimits (fee : Nat) :
    ∃ cap, overdueFineCap true true true fee = some cap ∧ cap ≤ 3 * fee ∧ cap ≤ 30000 := by
  exact ⟨min (3 * fee) 30000, rfl, Nat.min_le_left _ _, Nat.min_le_right _ _⟩

example : overdueFineCap true true false 500 = some 1000 := by decide
example : overdueFineCap true true true 8000 = some 24000 := by decide
example : overdueFineCap true false false 500 = none := by decide
```

</details>

### [邢台市城市供热条例](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f)

索引公布日 2021-08-06，施行日 2021-09-01。

> 第九条　集中供热管网覆盖范围以外的区域，以及集中供热管网负荷已满区域，新建建筑或未接入集中供热的既有建筑，应采用其他清洁能源供热方式供热，并逐步纳入统一的集中供热范围。

[第 9 条 · 其他清洁能源供热与逐步纳入集中供热 · 查看 Lean 形式化](邢台市城市供热条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他清洁能源供热与逐步纳入集中供热。地区在集中供热管网外或管网负荷已满，且属于新建建筑或未接入的既有建筑时，两项供热要求均适用。 -/
def heatingRequirements (outsideNetwork atCapacity newBuilding alreadyConnected : Bool) :
    Bool × Bool :=
  let covered := (outsideNetwork || atCapacity) && (newBuilding || !alreadyConnected)
  (covered, covered)

theorem capacityReachedRequiresCleanHeating :
    heatingRequirements false true false false = (true, true) := rfl

example : heatingRequirements true false true false = (true, true) := rfl
example : heatingRequirements false true false true = (false, false) := rfl
```

</details>

> 第十四条　需要并入集中供热管网的新用户，应在本采暖期上一年度的九月三十日前向供热单位递交申请。用热单位应在当年六月三十日前办理完供热用热手续。

[第 14 条 · 首句的新用户并网申请和第二句的用热单位手续期限 · 查看 Lean 形式化](邢台市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句的新用户并网申请和第二句的用热单位手续期限。需并入集中供热管网的新用户须在本采暖期上一年度九月三十日前向供热单位递交申请，用热单位须在当年六月三十日前办完供热用热手续 -/
def heatingConnectionDeadlinesComply
    (newUserNeedsConnection isHeatUsingUnit applicationTimelyToSupplier proceduresTimely : Bool) :
    Bool :=
  (!newUserNeedsConnection || applicationTimelyToSupplier) &&
    (!isHeatUsingUnit || proceduresTimely)

theorem timelyProceduresDoNotCureLateConnectionApplication :
    heatingConnectionDeadlinesComply true true false true = false := rfl

example : heatingConnectionDeadlinesComply true true true true = true := rfl
example : heatingConnectionDeadlinesComply true true true false = false := rfl
example : heatingConnectionDeadlinesComply false true false true = true := rfl
```

</details>

> 第三十二条　单位或者个人造成供热设施（单位或者个人负责维护部分除外）损坏，应当及时通知供热单位组织抢修，并承担相应的抢修费用。
> 应对重大突发事件，需要政府投资的，由同级人民政府批准。

[第 32 条 · 第一款的供热设施损坏 · 查看 Lean 形式化](邢台市城市供热条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的供热设施损坏。单位或个人造成供热设施损坏且损坏部分不由单位或个人负责维护的，应及时通知供热单位组织抢修并承担相应费用 -/
def heatingDamageResponseComplies
    (causedDamage privatelyMaintained notifiedSupplierTimely coversRepairCosts : Bool) : Bool :=
  !(causedDamage && !privatelyMaintained) || (notifiedSupplierTimely && coversRepairCosts)

theorem notificationAloneDoesNotSatisfyRepairDuties :
    heatingDamageResponseComplies true false true false = false := rfl

example : heatingDamageResponseComplies true false true true = true := rfl
example : heatingDamageResponseComplies true false true false = false := rfl
example : heatingDamageResponseComplies true true false false = true := rfl
```

</details>

> 第三十三条　市、县级人民政府和相关部门工作人员在供热管理过程中，有玩忽职守、滥用职权、徇私舞弊、不作为等行为的，依法给予处分，构成犯罪的依法追究刑事责任。

[第 33 条 · 供热管理人员处分及刑事责任 · 查看 Lean 形式化](邢台市城市供热条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热管理人员处分及刑事责任。以条文列举的不当行为判断处分；是否构成犯罪作为独立事实输入，构成犯罪的依法追究。 -/
def heatingStaffConsequences (neglect abuse favoritism inaction crime : Bool) :
    Bool × Bool :=
  let misconduct := neglect || abuse || favoritism || inaction
  (misconduct, misconduct && crime)

theorem inactionWithoutCrimeTriggersDiscipline :
    heatingStaffConsequences false false false true false = (true, false) := rfl

example : heatingStaffConsequences false true false false true = (true, true) := rfl
example : heatingStaffConsequences false false false false false = (false, false) := rfl
```

</details>

### [邢台市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548)

索引公布日 2023-04-12，施行日 2023-05-01。

> 第二条　本市行政区域内市、县级人民政府所在地的城区城市市容和环境卫生管理活动，适用本条例。
> 前款规定以外的建制镇的城区，经上一级人民政府决定，可以参照本条例执行。

[第 2 条 · 管理活动的地域适用范围 · 查看 Lean 形式化](邢台市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理活动的地域适用范围。本市市、县级政府所在地城区的相关管理活动直接适用，其他建制镇城区须经上一级政府决定才可参照执行 -/
inductive SanitationApplicability where
  | direct | mayReference | outsideClause
  deriving DecidableEq

def sanitationApplicability
    (withinCity cityOrCountySeatUrbanArea otherEstablishedTownUrbanArea
     higherGovernmentDecision : Bool) : SanitationApplicability :=
  if !withinCity then .outsideClause
  else if cityOrCountySeatUrbanArea then .direct
  else if otherEstablishedTownUrbanArea && higherGovernmentDecision then .mayReference
  else .outsideClause

theorem townMayReferenceWithDecision :
    sanitationApplicability true false true true = .mayReference := rfl

example : sanitationApplicability true true false false = .direct := rfl
example : sanitationApplicability true false true false ≠ .mayReference := by decide
example : sanitationApplicability false true false true = .outsideClause := rfl
```

</details>

> 第三十条　占用公共场地的停车泊位应当保持地面硬化铺装平整、完好，标志标线规范、清晰，地面硬化铺装或者标志标线出现缺损、剥落的，其所有权人或者管理人应当及时维护、修整。

[第 30 条 · 公共场地停车泊位维护 · 查看 Lean 形式化](邢台市城市市容和环境卫生管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场地停车泊位维护。占用公共场地的停车泊位，铺装或标志标线出现缺损、剥落时，所有权人或管理人须及时维护、修整 -/
def timelyParkingRepairRequired
    (occupiesPublicSite pavementDamagedOrPeeling markingsDamagedOrPeeling : Bool) : Bool :=
  occupiesPublicSite && (pavementDamagedOrPeeling || markingsDamagedOrPeeling)

theorem publicParkingDamageTriggersRepair (pavement markings : Bool) :
    timelyParkingRepairRequired true pavement markings = (pavement || markings) := by
  simp [timelyParkingRepairRequired]

example : timelyParkingRepairRequired true false true = true := rfl
example : timelyParkingRepairRequired true false false = false := rfl
example : timelyParkingRepairRequired false true false = false := rfl
```

</details>

### [邢台市城镇供水用水条例](https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a)

索引公布日 2020-06-12，施行日 2020-07-01。

> 第五条　市、县级人民政府确定的城镇供水主管部门负责本辖区供水用水的监督管理工作。
> 发展改革、财政、规划、住建、生态环境、卫生健康、城市管理、水行政主管部门、公安、应急管理、市场监管等部门，按照各自职责，做好城镇供水用水的相关管理工作。
> 镇人民政府、街道办事处应当配合有关部门做好本行政区域内供水用水的组织、协调和指导工作。

[第 5 条 · 第一款的主管部门监督管理职责 · 查看 Lean 形式化](邢台市城镇供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的主管部门监督管理职责。市或县级人民政府确定的主管部门负责本辖区供水用水监督管理 -/
inductive DesignatingGovernment where
  | municipal | countyLevel | other

def hasSupervisoryResponsibility (designator : DesignatingGovernment)
    (withinJurisdiction : Bool) : Bool :=
  match designator with
  | .municipal | .countyLevel => withinJurisdiction
  | .other => false

theorem outside_jurisdiction_excluded (designator : DesignatingGovernment) :
    hasSupervisoryResponsibility designator false = false := by
  cases designator <;> rfl

example : hasSupervisoryResponsibility .countyLevel true = true := by decide
example : hasSupervisoryResponsibility .other true = false := by decide
```

</details>

> 第十条　新建、改建、扩建的城镇公共供水设施，在投入使用或者与城镇公共供水管网系统连接通水前，应当清洗、消毒，水质经具有资质的机构检测合格后，方可投入使用。

[第 10 条 · 新改扩建供水设施投入使用条件 · 查看 Lean 形式化](邢台市城镇供水用水条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新改扩建供水设施投入使用条件。投用或接通公共管网前完成法定准备，水质经有资质机构检测合格后才能投入使用 -/
def utilityWaterTestingGate (newRenovatedOrExpanded publicSupplyFacility statutoryPreparationsComplete qualifiedTester waterQualityPassed : Bool) : Bool :=
  newRenovatedOrExpanded && publicSupplyFacility && statutoryPreparationsComplete && qualifiedTester && waterQualityPassed

theorem utilityWaterTestingGateBoundary :
    utilityWaterTestingGate true true true true true = true ∧ utilityWaterTestingGate true true true true false = false := by decide

example : utilityWaterTestingGate true true true true true = true := by decide
example : utilityWaterTestingGate true true true true false = false := by decide
```

</details>

> 第十四条　新建、改建、扩建项目应当根据需要同时配套建设相应规模的城镇公共供水设施。
> 建设工程配套建设的供水设施应当与主体工程同步设计、同步施工、同步验收交付使用。

[第 14 条 · 第二款的配套设施建设同步要求 · 查看 Lean 形式化](邢台市城镇供水用水条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的配套设施建设同步要求。配套供水设施应当与主体工程同步设计、施工和验收交付使用 -/
def synchronizedWaterFacility (design construction acceptanceAndDelivery : Prop) : Prop :=
  design ∧ construction ∧ acceptanceAndDelivery

theorem no_compliance_without_synchronized_construction
    {design construction acceptanceAndDelivery : Prop} (missing : ¬ construction) :
    ¬ synchronizedWaterFacility design construction acceptanceAndDelivery := by
  intro compliant
  exact missing compliant.2.1

example : synchronizedWaterFacility True True True := by
  unfold synchronizedWaterFacility
  decide

example : ¬ synchronizedWaterFacility True False True := by
  unfold synchronizedWaterFacility
  decide
```

</details>

> 第三十四条　二次供水是指将城镇公共供水和自建设施供水的生活饮用水，经贮存、加压或者通过水处理设备采用过滤、吸附、软化、消毒等措施再处理后，由管道输送给用户的供水方式。

[第 34 条 · 二次供水的法定定义 · 查看 Lean 形式化](邢台市城镇供水用水条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水的法定定义。城镇公共供水或自建设施供水的生活饮用水再处理后由管道输送给用户 -/
def secondarySupplyScope (potableWater publicSupply selfBuiltSupply processedAgain pipedToUser : Bool) : Bool :=
  potableWater && (publicSupply || selfBuiltSupply) && processedAgain && pipedToUser

theorem secondarySupplyScopeBoundary :
    secondarySupplyScope true true true true true = true ∧ secondarySupplyScope true true true true false = false := by decide

example : secondarySupplyScope true true true true true = true := by decide
example : secondarySupplyScope true true true true false = false := by decide
```

</details>

### [邢台市家庭教育促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70)

索引公布日 2026-06-15，施行日 2026-07-01。

> 第三十七条　中小学校、幼儿园应当重点关注留守未成年人和困境未成年人的特殊需求，帮助、指导其父母或者其他监护人实施家庭教育。

[第 37 条 · 特定未成年人的家庭教育支持 · 查看 Lean 形式化](邢台市家庭教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定未成年人的家庭教育支持。在中小学校和幼儿园中，留守或困境任一情形触发重点关注及向父母或其他监护人提供帮助指导的要求 -/
def needsTargetedFamilyEducationSupport
    (primaryOrSecondarySchool kindergarten leftBehind inDifficulty : Bool) : Bool :=
  (primaryOrSecondarySchool || kindergarten) && (leftBehind || inDifficulty)

theorem targetedFamilyEducationSupportConditions
    (school kindergarten leftBehind inDifficulty : Bool) :
    needsTargetedFamilyEducationSupport school kindergarten leftBehind inDifficulty = true ↔
      (school = true ∨ kindergarten = true) ∧ (leftBehind = true ∨ inDifficulty = true) := by
  cases school <;> cases kindergarten <;> cases leftBehind <;> cases inDifficulty <;> decide

example : needsTargetedFamilyEducationSupport false true false true = true := by decide
example : needsTargetedFamilyEducationSupport true false false false = false := by decide
```

</details>

> 第三十九条　具备条件的中小学校、幼儿园应当在教育行政部门的指导下，为家庭教育指导服务站点开展公益性家庭教育指导服务提供师资、课程等支持。

[第 39 条 · 公益性家庭教育指导服务支持 · 查看 Lean 形式化](邢台市家庭教育促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性家庭教育指导服务支持。具备条件的中小学校和幼儿园在教育行政部门指导下为站点开展公益指导服务提供师资、课程等支持 -/
def publicFamilyEducationSupportSatisfied
    (school kindergarten capable underEducationGuidance providesSupport : Bool) : Bool :=
  !((school || kindergarten) && capable) || (underEducationGuidance && providesSupport)

theorem publicFamilyEducationSupportRequirements (guidance support : Bool) :
    publicFamilyEducationSupportSatisfied false true true guidance support = true ↔
      guidance = true ∧ support = true := by
  cases guidance <;> cases support <;> decide

example : publicFamilyEducationSupportSatisfied true false true true true = true := by decide
example : publicFamilyEducationSupportSatisfied false true true false true = false := by decide
example : publicFamilyEducationSupportSatisfied false true false true false = true := by decide
```

</details>

### [邢台市工业企业大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083)

索引公布日 2019-12-18，施行日 2020-01-01。

> 第十条　市、县级人民政府根据本行政区域内环境容量，可制定重点企业大气污染物排污总量控制方案，将重点大气污染物排污总量控制指标分配到排污单位，控制或逐步削减大气污染物的排放量，满足区域环境容量要求，并逐步达到环境空气质量标准。排污单位不得超过分配的总量控制指标排放大气污染物。

[第 10 条 · 排污单位获分配总量控制指标后的排放上限 · 查看 Lean 形式化](邢台市工业企业大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污单位获分配总量控制指标后的排放上限。使用相同计量单位记录实际排放总量和已分配的总量控制指标，排放总量不得超过该指标 -/
def meetsAllocatedLimit (emitted allocated : Nat) : Prop := emitted ≤ allocated

theorem additional_emissions_exceed_limit {emitted additional allocated : Nat}
    (h : allocated - emitted < additional) :
    ¬ meetsAllocatedLimit (emitted + additional) allocated := by
  unfold meetsAllocatedLimit
  omega

example : meetsAllocatedLimit 40 40 := by
  unfold meetsAllocatedLimit
  decide

example : ¬ meetsAllocatedLimit 41 40 := by
  unfold meetsAllocatedLimit
  decide
```

</details>

> 第十四条　城市建成区、生态红线控制区内的高排放、高污染企业，应当逐步进行搬迁、改造或者转型、退出,加快破解重化围城。

[第 14 条 · 城市建成区或生态红线控制区内高排放、高污染企业的措施义务 · 查看 Lean 形式化](邢台市工业企业大气污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区或生态红线控制区内高排放、高污染企业的措施义务。属于条文所指高排放、高污染企业且位于任一区域时，应逐步搬迁、改造、转型或退出 -/
def transitionMeasureMet (builtUp redLine coveredEnterprise relocated upgraded
    transformed exited : Bool) : Prop :=
  (builtUp = true ∨ redLine = true) → coveredEnterprise = true →
    relocated = true ∨ upgraded = true ∨ transformed = true ∨ exited = true

theorem covered_enterprise_requires_measure {builtUp redLine : Bool}
    (location : builtUp = true ∨ redLine = true) :
    ¬ transitionMeasureMet builtUp redLine true false false false false := by
  intro h
  have measures := h location rfl
  simp at measures

example : transitionMeasureMet false true true false false true false := by
  unfold transitionMeasureMet
  decide

example : ¬ transitionMeasureMet true false true false false false false := by
  unfold transitionMeasureMet
  decide

example : transitionMeasureMet false false true false false false false := by
  unfold transitionMeasureMet
  decide
```

</details>

### [邢台市工业遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de)

索引公布日 2019-12-18，施行日 2020-01-01。

> 第十八条　对于体现本市工业特色的工业遗存给予优先认定。
> 对具有一定历史影响的，小、多、散的工业遗存，可以以集群的形式予以认定。

[第 18 条 · 第二款集群认定方式 · 查看 Lean 形式化](邢台市工业遗产保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款集群认定方式。具有一定历史影响并且小、多、散的工业遗存可以采用集群认定方式 -/
def clusterEligible (historical small numerous dispersed : Bool) : Bool :=
  historical && small && numerous && dispersed

theorem clusterNeedsHistoricalInfluence (historical : Bool) :
    clusterEligible historical true true true = historical := by cases historical <;> decide

example : clusterEligible true true true true = true := by decide
example : clusterEligible true true true false = false := by decide
```

</details>

> 第十九条　工业遗产集中成片、工业风貌保存完整、具有一定规模，能反映出某一历史时期或某种产业类型的典型风貌特色、有较高历史价值的区域，由市人民政府列为工业遗产保护区，进行整体保护和利用。

[第 19 条 · 工业遗产保护区条件 · 查看 Lean 形式化](邢台市工业遗产保护与利用条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业遗产保护区条件。集中成片、风貌完整、达到相当规模并具典型风貌和较高历史价值的区域由市政府列为保护区 -/
def industrialHeritageDesignation (clusteredHeritage intactCharacter sufficientScale representativeCharacter substantialHistoricalValue : Bool) : Bool :=
  clusteredHeritage && intactCharacter && sufficientScale && representativeCharacter && substantialHistoricalValue

theorem industrialHeritageDesignationBoundary :
    industrialHeritageDesignation true true true true true = true ∧ industrialHeritageDesignation true true true true false = false := by decide

example : industrialHeritageDesignation true true true true true = true := by decide
example : industrialHeritageDesignation true true true true false = false := by decide
```

</details>

> 第二十七条　禁止下列破坏或者危害工业遗产的行为：
> 1.  在工业遗产或者保护设施上涂污、刻划、张贴、攀登等行为；
> （二）擅自移动、拆除、损坏保护标识、界桩和其他工业遗产保护设施等行为；
> （三）擅自采矿、采砂、采石、取土、打井、挖建沟渠池塘等改变地形地貌的行为；
> （四）擅自迁移、拆除工业遗产等行为；
> （五）其他有损工业遗产保护的行为。

[第 27 条 · 禁止擅自迁移或拆除工业遗产 · 查看 Lean 形式化](邢台市工业遗产保护与利用条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止擅自迁移或拆除工业遗产。未经允许不得迁移拆除工业遗产 -/
def industrialHeritageRelocationBan (industrialHeritage relocation demolition authorized : Bool) : Bool :=
  industrialHeritage && (relocation || demolition) && !authorized

theorem industrialHeritageRelocationBanBoundary :
    industrialHeritageRelocationBan true true true false = true ∧ industrialHeritageRelocationBan true true true true = false := by decide

example : industrialHeritageRelocationBan true true true false = true := by decide
example : industrialHeritageRelocationBan true true true true = false := by decide
```

</details>

> 第三十条　工业遗产核心物项损毁并无法修复，不再符合认定条件，需移出工业遗产名录的，按照程序报市人民政府批准后实施。原工业遗产所有权人及有关方面不得继续使用"邢台市工业遗产"字样和相关标志、标识。

[第 30 条 · 名录移出程序 · 查看 Lean 形式化](邢台市工业遗产保护与利用条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名录移出程序。核心物项损毁且不能修复、遗产不再符合认定条件且需移出时，报经市人民政府批准后实施 -/
def removalMayProceed
    (coreDamaged repairable stillQualified removalNeeded cityApproved : Bool) : Bool :=
  coreDamaged && !repairable && !stillQualified && removalNeeded && cityApproved

theorem removalRequiresCityApproval (approved : Bool) :
    removalMayProceed true false false true approved = approved := by cases approved <;> decide

example : removalMayProceed true false false true true = true := by decide
example : removalMayProceed true true false true true = false := by decide
```

</details>

> 第三十六条　鼓励和支持工业遗产所有权人将符合开放条件的工业遗产向公众开放。

[第 36 条 · 鼓励所有权人开放符合条件的遗产 · 查看 Lean 形式化](邢台市工业遗产保护与利用条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励所有权人开放符合条件的遗产。鼓励支持工业遗产所有权人将符合开放条件的遗产向公众开放 -/
def heritageOpeningEncouraged (industrialHeritageOwner meetsOpeningConditions publicAccess : Bool) : Bool :=
  industrialHeritageOwner && meetsOpeningConditions && publicAccess

theorem heritageOpeningEncouragedBoundary :
    heritageOpeningEncouraged true true true = true ∧ heritageOpeningEncouraged true true false = false := by decide

example : heritageOpeningEncouraged true true true = true := by decide
example : heritageOpeningEncouraged true true false = false := by decide
```

</details>

### [邢台市快递业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85)

索引公布日 2024-04-10，施行日 2024-06-01。

> 第十六条　快件出现外包装明显破损、重量与寄递详情单记载明显不符等情况的，智能快件箱使用企业不得使用智能快件箱投递。
> 寄递详情单注明快件内件物品为生鲜产品、贵重物品的，智能快件箱使用企业不得使用智能快件箱投递，与寄件人另有约定的除外。

[第 16 条 · 条文列举情形的智能快件箱投递限制 · 查看 Lean 形式化](邢台市快递业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文列举情形的智能快件箱投递限制。明显破损或重量明显不符单独触发禁止，另行约定的例外适用于寄递详情单注明生鲜或贵重的情形 -/
def lockerDeliveryProhibited
    (visibleDamage clearWeightMismatch listedFresh listedValuable senderAgreement : Bool) :
    Bool :=
  visibleDamage || clearWeightMismatch ||
    ((listedFresh || listedValuable) && !senderAgreement)

theorem agreement_retains_damage_and_weight_restrictions
    (damage mismatch fresh valuable : Bool) :
    lockerDeliveryProhibited damage mismatch fresh valuable true = (damage || mismatch) := by
  simp [lockerDeliveryProhibited]

example : lockerDeliveryProhibited false true true false true = true := by decide
example : lockerDeliveryProhibited false false true true true = false := by decide
example : lockerDeliveryProhibited false false false true false = true := by decide
```

</details>

> 第二十四条　邮政管理部门根据履行监督管理职责的需要，可以要求快递企业报告企业有关经营、服务质量和从业人员权益保护等情况，快递企业应当如实报告，不得隐匿、销毁、转移原始资料。

[第 24 条 · 监管报告要求及快递企业履行 · 查看 Lean 形式化](邢台市快递业发展促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管报告要求及快递企业履行。邮政管理部门因履职需要可要求报告，快递企业应如实报告并不得隐匿、销毁或转移原始资料 -/
def compliesWithRequiredReport
    (oversightNeed requested truthful concealed destroyed transferred : Bool) : Bool :=
  !(oversightNeed && requested) || (truthful && !(concealed || destroyed || transferred))

theorem truthful_report_still_requires_preserving_originals
    (concealed destroyed transferred : Bool) :
    compliesWithRequiredReport true true true concealed destroyed transferred =
      !(concealed || destroyed || transferred) := by
  simp [compliesWithRequiredReport]

example : compliesWithRequiredReport true true true false false false = true := by decide
example : compliesWithRequiredReport true true true false false true = false := by decide
example : compliesWithRequiredReport true true false false false false = false := by decide
```

</details>

### [邢台市政务服务条例](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5)

索引公布日 2023-08-07，施行日 2023-09-01。

> 第二十条　符合国家规定的电子签名、电子印章、电子证照、电子档案与手写签名、实物印章、纸质证照、纸质档案具有同等法律效力，除法律、法规另有规定外，电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的材料。市、县级人民政府及其政务服务管理部门、政务服务机构应当加强电子签名、电子印章、电子证照和电子档案在政务服务领域的互信互认和推广应用。

[第 20 条 · 电子证照和加盖电子印章的电子材料 · 查看 Lean 形式化](邢台市政务服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子证照和加盖电子印章的电子材料。在符合国家规定并无法律、法规另有规定时，两类电子材料可用于办理政务服务事项 -/
def ordinaryElectronicMaterialRoute
    (compliant electronicCredential stampedElectronicDocument separateLegalRule : Bool) : Bool :=
  compliant && (electronicCredential || stampedElectronicDocument) && !separateLegalRule

theorem electronicMaterialRouteRequiresComplianceAndNoSeparateRule
    (compliant credential stamped separateRule : Bool)
    (usable : ordinaryElectronicMaterialRoute compliant credential stamped separateRule = true) :
    compliant = true ∧ separateRule = false := by
  cases compliant <;> cases credential <;> cases stamped <;> cases separateRule <;>
    simp_all [ordinaryElectronicMaterialRoute]

example : ordinaryElectronicMaterialRoute true false true false = true := by decide
example : ordinaryElectronicMaterialRoute true true false true = false := by decide
```

</details>

> 第四十六条　按照法律、行政法规规定或者经国务院批准收取费用的，应当公布事项名称、收费依据和收费标准，并提供便捷的缴费方式，使用合法、有效的票据。
> 除法律、行政法规另有规定或者经国务院批准外，政务服务机构提供政务服务不得收取任何费用。

[第 46 条 · 政务服务收费依据与公开义务 · 查看 Lean 形式化](邢台市政务服务条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务收费依据与公开义务。法律、行政法规规定或者国务院批准构成列明收费依据，依此收费须公开事项名称、依据及标准 -/
def feeAuthority (providedByLawOrAdministrativeRegulation approvedByStateCouncil : Bool) : Bool :=
  providedByLawOrAdministrativeRegulation || approvedByStateCouncil

def feeBasisAndDisclosureMet
    (providedByLawOrAdministrativeRegulation approvedByStateCouncil
      itemDisclosed basisDisclosed rateDisclosed : Bool) : Bool :=
  feeAuthority providedByLawOrAdministrativeRegulation approvedByStateCouncil &&
    itemDisclosed && basisDisclosed && rateDisclosed

theorem disclosureCannotSubstituteForFeeAuthority
    (itemDisclosed basisDisclosed rateDisclosed : Bool) :
    feeBasisAndDisclosureMet false false itemDisclosed basisDisclosed rateDisclosed = false := by
  rfl

example : feeBasisAndDisclosureMet false true true true true = true := by decide
example : feeBasisAndDisclosureMet true false true true false = false := by decide
```

</details>

### [邢台市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48)

索引公布日 2021-12-08，施行日 2022-01-01。

> 第十二条　支持、鼓励单位和个人关心关爱空巢老人、留守儿童、失独家庭、残疾人、传染病人和外来务工人员未成年子女等特殊群体，为其平等参与社会生活提供设施、信息和服务便利。

[第 12 条 · 为特殊群体平等参与提供便利 · 查看 Lean 形式化](邢台市文明行为促进条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 为特殊群体平等参与提供便利。支持鼓励单位个人向所列特殊群体提供设施、信息或服务便利 -/
def inclusionSupportEncouraged (unitOrIndividual protectedPopulation facilityAccess informationAccess serviceAccess : Bool) : Bool :=
  unitOrIndividual && protectedPopulation && (facilityAccess || informationAccess || serviceAccess)

theorem inclusionSupportEncouragedBoundary :
    inclusionSupportEncouraged true true true true true = true ∧ inclusionSupportEncouraged true false true true true = false := by decide

example : inclusionSupportEncouraged true true true true true = true := by decide
example : inclusionSupportEncouraged true false true true true = false := by decide
```

</details>

> 第三十一条　违反本条例规定，实施在住宅小区公共区域堆放杂物，遛犬不牵绳、不及时清理粪便，在禁止燃放烟花爆竹的区域或者时段燃放烟花爆竹等不文明行为的，依照《邢台市物业管理条例》《邢台市养犬管理条例》《邢台市禁止燃放烟花爆竹规定》等地方性法规的规定处理。

[第 31 条 · 列明不文明行为依地方条例处理 · 查看 Lean 形式化](邢台市文明行为促进条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明不文明行为依地方条例处理。住宅小区公共区域堆杂物、违规遛犬或在禁止区域时段燃放烟花爆竹等适用相应地方条例 -/
def localEnforcementReferral (violatesCivilityRegulation commonAreaClutter unlawfulDogWalking prohibitedFireworks : Bool) : Bool :=
  violatesCivilityRegulation && (commonAreaClutter || unlawfulDogWalking || prohibitedFireworks)

theorem localEnforcementReferralBoundary :
    localEnforcementReferral true true true true = true ∧ localEnforcementReferral false true true true = false := by decide

example : localEnforcementReferral true true true true = true := by decide
example : localEnforcementReferral false true true true = false := by decide
```

</details>

> 第三十二条　 违反本条例规定实施不文明行为应当受到行政处罚，当事人主动消除或者减轻违法行为危害后果的，应当依法从轻、减轻处罚。

[第 32 条 · 主动消除或者减轻危害后果 · 查看 Lean 形式化](邢台市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主动消除或者减轻危害后果。违反本条例实施不文明行为且应受行政处罚时，当事人主动消除或者减轻违法危害后果的，应依法从轻、减轻处罚 -/
def leniencyRequired (punishableViolation voluntaryElimination voluntaryReduction : Bool) :
    Bool :=
  punishableViolation && (voluntaryElimination || voluntaryReduction)

theorem eitherVoluntaryRemedyTriggersLeniency
    (punishableViolation voluntaryElimination voluntaryReduction : Bool) :
    leniencyRequired punishableViolation voluntaryElimination voluntaryReduction = true ↔
      punishableViolation = true ∧
        (voluntaryElimination = true ∨ voluntaryReduction = true) := by
  cases punishableViolation <;> cases voluntaryElimination <;>
    cases voluntaryReduction <;> decide

example : leniencyRequired true true false = true := by decide
example : leniencyRequired true false true = true := by decide
example : leniencyRequired false true true = false := by decide
example : leniencyRequired true false false = false := by decide
```

</details>

> 第三十三条　实施本条例规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律、法规规定的行政处罚幅度内从重处罚。

[第 33 条 · 从重处罚的适用门槛和法定幅度 · 查看 Lean 形式化](邢台市文明行为促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从重处罚的适用门槛和法定幅度。实施本条例规定的不文明行为，拒不改正或多次违反时，执法部门可在法定幅度内从重处罚 -/
def aggravationPermitted (coveredConduct refusesCorrection repeatedViolation
    withinStatutoryRange : Bool) : Bool :=
  coveredConduct && (refusesCorrection || repeatedViolation) && withinStatutoryRange

theorem eitherAggravatingCircumstanceRemainsBounded
    (coveredConduct refusesCorrection repeatedViolation withinStatutoryRange : Bool) :
    aggravationPermitted coveredConduct refusesCorrection repeatedViolation
      withinStatutoryRange = true ↔
      coveredConduct = true ∧ withinStatutoryRange = true ∧
        (refusesCorrection = true ∨ repeatedViolation = true) := by
  cases coveredConduct <;> cases refusesCorrection <;>
    cases repeatedViolation <;> cases withinStatutoryRange <;> decide

example : aggravationPermitted true true false true = true := by decide
example : aggravationPermitted true false true true = true := by decide
example : aggravationPermitted true true true false = false := by decide
example : aggravationPermitted true false false true = false := by decide
```

</details>

### [邢台市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab)

索引公布日 2018-03-29，施行日 2018-06-01。

> 第十三条　需从事河道采砂活动的单位或者个人，应当向河道（段）属地县级人民政府行政许可部门提出河道采砂许可申请。

[第 13 条 · 申请主体和受理机关 · 查看 Lean 形式化](邢台市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请主体和受理机关。拟从事河道采砂的单位或者个人，须向河道或河段属地县级人民政府行政许可部门提出许可申请 -/
inductive SandPermitApplicant where
  | organization | individual
  deriving DecidableEq

def sandPermitFilingCompliant (_ : SandPermitApplicant)
    (intendsExtraction submitted localCountyLicensingDepartment : Bool) : Bool :=
  !intendsExtraction || (submitted && localCountyLicensingDepartment)

theorem nonlocal_filing_fails_for_intending_applicant
    (applicant : SandPermitApplicant) (submitted : Bool) :
    sandPermitFilingCompliant applicant true submitted false = false := by
  cases submitted <;> rfl

example : sandPermitFilingCompliant .organization true true true = true := by decide
example : sandPermitFilingCompliant .individual true false true = false := by decide
```

</details>

> 第二十六条　市、县、乡三级河长不能正确履行河道采砂监管职责，造成生态环境损害的，严格按照有关规定追究责任。

[第 26 条 · 河长监管责任 · 查看 Lean 形式化](邢台市河道采砂管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长监管责任。市、县、乡三级河长未正确履行河道采砂监管职责且该失职造成生态环境损害时，依有关规定追责 -/
inductive RiverChiefLevel where
  | city | county | township
  deriving DecidableEq

def sandSupervisionAccountability (_ : RiverChiefLevel)
    (properlyPerformed causedEnvironmentalDamage : Bool) : Bool :=
  !properlyPerformed && causedEnvironmentalDamage

theorem failed_supervision_requires_caused_damage (level : RiverChiefLevel)
    {causedEnvironmentalDamage : Bool}
    (triggered : sandSupervisionAccountability level false causedEnvironmentalDamage = true) :
    causedEnvironmentalDamage = true := by
  simpa [sandSupervisionAccountability] using triggered

example : sandSupervisionAccountability .county false true = true := by decide
example : sandSupervisionAccountability .township false false = false := by decide
```

</details>

### [邢台市百泉泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96)

索引公布日 2025-06-11，施行日 2025-07-01。

> 第五条　市和有关县级人民政府相关部门按照职责做好下列百泉泉域水资源保护工作：
> （一）水行政主管部门负责对百泉泉域水资源实施监督管理；
> （二）生态环境主管部门负责对百泉泉域保护范围内的水污染防治实施统一监督管理并做好农业面源污染防治监督指导工作；
> （三）自然资源和规划主管部门负责对百泉泉域保护范围内的建设项目用地和矿产资源开发利用实施监督管理；
> （四）农业农村主管部门负责对百泉泉域保护范围内的绿色农业技术推广和畜禽养殖废弃物综合利用进行指导和服务；
> （五）林业草原主管部门负责对百泉泉域保护范围内水源地水源涵养林、护岸林的规划和建设实施监督管理；
> （六）环境卫生等主管部门负责指导百泉泉域保护范围内的城乡生活垃圾收集、转运工作。
> 住房城乡建设、城市管理、生态环境等主管部门按照职责分工，组织开展城镇、乡村污水管网建设和运维服务。
> 市和有关县级人民政府发展改革、财政、公安、交通运输、文化和旅游、卫生健康等主管部门按照职责分工，负责百泉泉域水资源保护的有关工作。

[第 5 条 · 第一款第一、二项部门职责 · 查看 Lean 形式化](邢台市百泉泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一、二项部门职责。区分水资源监督管理、水污染防治统一监督管理、农业面源污染防治监督指导 -/
inductive SelectedDuty where
  | waterResourceOversight
  | pollutionPreventionOversight
  | agriculturalPollutionGuidance
  deriving DecidableEq

inductive SelectedDepartment where
  | waterAdministration
  | ecologicalEnvironment
  deriving DecidableEq

def responsibleDepartment : SelectedDuty → SelectedDepartment
  | .waterResourceOversight => .waterAdministration
  | .pollutionPreventionOversight | .agriculturalPollutionGuidance => .ecologicalEnvironment

theorem waterAndEnvironmentAssignments (duty : SelectedDuty) :
    responsibleDepartment duty = .ecologicalEnvironment ↔
      duty = .pollutionPreventionOversight ∨ duty = .agriculturalPollutionGuidance := by
  cases duty <;> decide

example : responsibleDepartment .agriculturalPollutionGuidance = .ecologicalEnvironment := by decide
example : responsibleDepartment .waterResourceOversight ≠ .ecologicalEnvironment := by decide
```

</details>

> 第三十三条　直接从百泉泉域保护范围的地下或者排泄区取用水资源的单位和个人，应当按照国家取水许可制度和水资源有偿使用制度的规定，向取水许可审批机关申请领取取水许可证。法律、法规另有规定的情形除外。
> 取得取水许可证的单位和个人，应当按照批准的年度取水计划取水并缴纳水资源税。

[第 33 条 · 第一款取水许可申请条件 · 查看 Lean 形式化](邢台市百泉泉域水资源保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款取水许可申请条件。单位或个人直接从保护范围的地下或排泄区取水，且无法律法规另有规定时，应申请取水许可证 -/
def waterPermitApplicationRequired
    (protectedArea direct underground dischargeArea statutoryException : Bool) : Bool :=
  protectedArea && direct && (underground || dischargeArea) && !statutoryException

theorem permitApplicationConditions
    (area direct underground discharge exception : Bool) :
    waterPermitApplicationRequired area direct underground discharge exception = true ↔
      area = true ∧ direct = true ∧ (underground = true ∨ discharge = true) ∧
        exception = false := by
  cases area <;> cases direct <;> cases underground <;> cases discharge <;> cases exception <;> decide

example : waterPermitApplicationRequired true true false true false = true := by decide
example : waterPermitApplicationRequired true true true false true = false := by decide
```

</details>

### [邢台市社会信用促进条例](https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041)

索引公布日 2022-06-08，施行日 2022-07-01。

> 第三十四条　信用主体有权知晓其信用信息采集、使用等情况，以及其信用报告载明的信息来源和变动理由。
> 市、县级社会信用主管部门、公共信用信息提供单位，应当依法通过信用门户网站、移动终端、自助服务终端、服务窗口等提供信息查询服务。
> 未经信用主体书面授权，任何单位和个人不得查询其非公开的信用信息，法律、法规另有规定的除外。

[第 34 条 · 非公开信用信息查询 · 查看 Lean 形式化](邢台市社会信用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非公开信用信息查询。查询非公开信用信息须经信用主体书面授权，法律、法规另有规定的除外 -/
def creditQueryBarred (nonpublic writtenAuthorization statutoryException : Bool) : Bool :=
  nonpublic && !(writtenAuthorization || statutoryException)

theorem nonpublicQueryBarredWithoutAuthorizationOrException
    (writtenAuthorization statutoryException : Bool) :
    creditQueryBarred true writtenAuthorization statutoryException = true ↔
      writtenAuthorization = false ∧ statutoryException = false := by
  cases writtenAuthorization <;> cases statutoryException <;>
    unfold creditQueryBarred <;> decide

example : creditQueryBarred true false false = true := by decide
example : creditQueryBarred true true false = false := by decide
example : creditQueryBarred true false true = false := by decide
```

</details>

> 第三十五条　信用主体失信信息披露期限依照国家、省和市的有关规定执行。失信信息披露期限届满的，市、县级社会信用主管部门应当将该信息从信用门户网站、查询界面删除，转档保存，不得对外公示或者提供查询。

[第 35 条 · 失信信息披露期限届满后的处理 · 查看 Lean 形式化](邢台市社会信用促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失信信息披露期限届满后的处理。披露期限届满后，市、县级社会信用主管部门应从信用门户网站和查询界面删除信息，转档保存，并停止对外公示和提供查询 -/
def expiredCreditDisclosureHandled (expired portalRemoved queryInterfaceRemoved
    archived publicDisplay externalQuery : Bool) : Bool :=
  !expired ||
    (portalRemoved && queryInterfaceRemoved && archived && !publicDisplay && !externalQuery)

theorem expiredDisclosureCannotRemainQueryable
    (portalRemoved queryInterfaceRemoved archived publicDisplay : Bool) :
    expiredCreditDisclosureHandled true portalRemoved queryInterfaceRemoved
      archived publicDisplay true = false := by
  cases portalRemoved <;> cases queryInterfaceRemoved <;>
    cases archived <;> cases publicDisplay <;> decide

example : expiredCreditDisclosureHandled true true true true false false = true := by decide
example : expiredCreditDisclosureHandled true true false true false false = false := by decide
example : expiredCreditDisclosureHandled true true true true false true = false := by decide
```

</details>

### [邢台市禁止燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a)

索引公布日 2020-10-15，施行日 2020-11-01。

> 第四条　在禁止燃放区外，以下场所禁止燃放烟花爆竹：
> （一）党政机关办公区、医疗机构、幼儿园、学校、敬老院、公园、商场、影剧院、文物保护单位、大型文化体育场所、档案馆、集贸市场等公共场所；
> （二）车站、飞机场等交通枢纽以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存单位；
> （四）输变电设施安全保护区内及通讯线路附近；
> （五）山林、草原和林地、绿地等重点防火区；
> （六）重要军事区域。
> 前款所列场所，市、县级人民政府应当组织设置禁止燃放烟花爆竹的警示标志，并做好安全提示和防范工作。

[第 4 条 · 禁放区外列举的非军事场所及政府警示职责 · 查看 Lean 形式化](邢台市禁止燃放烟花爆竹规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区外列举的非军事场所及政府警示职责。以场所是否属于前五项和是否在禁放区外判断本条限制及警示标志义务；省略军事区域和具体防范工作。 -/
def civilVenueRules (outside listedCivilVenue : Bool) : Bool × Bool :=
  let covered := outside && listedCivilVenue
  (covered, covered)

theorem listedCivilVenueRequiresWarning : civilVenueRules true true = (true, true) := rfl

example : civilVenueRules true true = (true, true) := rfl
example : civilVenueRules true false = (false, false) := rfl
```

</details>

> 第五条　市、县级人民政府应当依据重污染天气的预警级别，按照规定程序，及时启动应急预案，通过媒体向社会发布重污染天气预警信息，实施全区域禁止燃放烟花爆竹等应急响应措施。
> 实施全区域禁止燃放烟花爆竹应急响应措施的，市、县级人民政府应当通过媒体向社会发布禁止燃放烟花爆竹的公告。

[第 5 条 · 政府的媒体公告义务 · 查看 Lean 形式化](邢台市禁止燃放烟花爆竹规定.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府的媒体公告义务。区分重污染天气启动应急预案时的预警发布与采取全域禁放时的专项公告。 -/
def mediaNotices (emergencyPlanActive regionwideBan : Bool) : Bool × Bool :=
  (emergencyPlanActive, regionwideBan)

theorem responseWithBanRequiresBothNotices :
    mediaNotices true true = (true, true) := rfl

example : mediaNotices true true = (true, true) := rfl
example : mediaNotices true false = (true, false) := rfl
```

</details>

> 第十一条　公民、法人和其他组织对违法燃放烟花爆竹的行为，有权向公安机关举报。公安机关应设立专门的举报电话，收到举报后应当按职责权限及时调查处理或移交相关部门。对举报属实的，应当给予奖励，具体办法由市人民政府制定。

[第 11 条 · 举报奖励触发条件 · 查看 Lean 形式化](邢台市禁止燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报奖励触发条件。向公安机关举报的事项属于本条所指违法行为且举报属实的，应给予奖励 -/
def rewardRequired (reportWithinScope reportConfirmed : Bool) : Bool :=
  reportWithinScope && reportConfirmed

theorem unconfirmedReportDoesNotTriggerReward (reportWithinScope : Bool) :
    rewardRequired reportWithinScope false = false := by
  cases reportWithinScope <;> decide

example : rewardRequired true true = true := by decide
example : rewardRequired true false = false := by decide
example : rewardRequired false true = false := by decide
```

</details>

> 第十二条　任何单位和个人违反本规定并受到行政处罚的，相关信息依法计入社会信用信息公示系统。

[第 12 条 · 行政处罚信息归集触发条件 · 查看 Lean 形式化](邢台市禁止燃放烟花爆竹规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚信息归集触发条件。单位或个人违反本规定并受到行政处罚的，相关信息依法计入社会信用信息公示系统 -/
def creditEntryRequired (violatedRegulation administrativelyPenalized : Bool) : Bool :=
  violatedRegulation && administrativelyPenalized

theorem creditEntryRequiresViolation (violatedRegulation : Bool)
    (entry : creditEntryRequired violatedRegulation true = true) :
    violatedRegulation = true := by
  cases violatedRegulation with
  | false => contradiction
  | true => rfl

example : creditEntryRequired true true = true := by decide
example : creditEntryRequired true false = false := by decide
example : creditEntryRequired false true = false := by decide
```

</details>

> 第十三条　有关行政管理部门及其工作人员在禁止燃放烟花爆竹管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 13 条 · 有关部门及其工作人员的直接责任人员处分 · 查看 Lean 形式化](邢台市禁止燃放烟花爆竹规定.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门及其工作人员的直接责任人员处分。玩忽职守、滥用职权或徇私舞弊且承担直接责任时，依本条应依法给予处分。 -/
def disciplineDue (directlyResponsible neglect abuse favoritism : Bool) : Bool :=
  directlyResponsible && (neglect || abuse || favoritism)

theorem abuseTriggersDisciplineForDirectlyResponsible (neglect favoritism : Bool) :
    disciplineDue true neglect true favoritism = true := by
  cases neglect <;> rfl

example : disciplineDue true false false true = true := rfl
example : disciplineDue false true true true = false := rfl
```

</details>

### [邢台市邢窑文化保护传承利用条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef)

索引公布日 2024-10-09，施行日 2024-11-01。

> 第十条　下列与邢窑文化相关的资源应当直接列入保护名录：
> （一）已经公布的不可移动文物；
> （二）已经认定的可移动文物；
> （三）已经公布为历史建筑的建筑物、构筑物；
> （四）已经公布为工业遗产的窑址、厂址、矿场等工业文化遗存；
> （五）已经公布的非物质文化遗产代表性项目及其代表性传承人、工艺美术大师；
> （六）法律、法规规定应当保护的其他邢窑文化资源。

[第 10 条 · 保护名录直接列入 · 查看 Lean 形式化](邢台市邢窑文化保护传承利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录直接列入。资源与邢窑文化相关，且符合六项所列身份或法定保护情形之一时应直接列入 -/
def shouldListDirectly (related publishedImmovable recognizedMovable publishedHistoric
    publishedIndustrial publishedIntangibleGroup otherwiseProtected : Bool) : Bool :=
  related && (publishedImmovable || recognizedMovable || publishedHistoric ||
    publishedIndustrial || publishedIntangibleGroup || otherwiseProtected)

theorem publishedHistoricBuildingQualifies
    (immovable movable industrial intangible other : Bool) :
    shouldListDirectly true immovable movable true industrial intangible other = true := by
  simp [shouldListDirectly]

example : shouldListDirectly true false true false false false false = true := by decide
example : shouldListDirectly false false true false false false false = false := by decide
```

</details>

> 第十三条　邢窑文化资源保护名录实行动态管理。已列入保护名录的邢窑文化资源，有下列情形之一的，应当退出保护名录：
> （一）邢窑文化资源灭失或者丧失保护价值的；
> （二）非物质文化遗产代表性传承人、技艺代表人或者工艺美术大师被依法取消资格的；
> （三）其他应当退出保护名录的情形。
> 有上述情形之一的，由邢窑文化资源所在地县级人民政府文化和旅游主管部门核实，经市人民政府文化和旅游主管部门审查，报请市人民政府核准后退出保护名录，并向社会公布。

[第 13 条 · 保护名录退出及公布 · 查看 Lean 形式化](邢台市邢窑文化保护传承利用条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录退出及公布。已列入的资源出现法定退出事由后，须经县级主管部门核实、市级主管部门审查及市政府核准，退出后向社会公布 -/
def shouldRemoveAndPublish (listed lost lostProtectionValue qualificationRevoked
    otherGround countyVerified cityReviewed municipalityApproved : Bool) : Bool :=
  listed && (lost || lostProtectionValue || qualificationRevoked || otherGround) &&
    countyVerified && cityReviewed && municipalityApproved

theorem municipalApprovalRequiredForRemoval
    (listed lost lostValue revoked other verified reviewed : Bool) :
    shouldRemoveAndPublish listed lost lostValue revoked other verified reviewed false = false := by
  simp [shouldRemoveAndPublish]

example : shouldRemoveAndPublish true false false true false true true true = true := by decide
example : shouldRemoveAndPublish true false false true false false true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [邢台市传统村落保护条例](原文/邢台市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 制定编制主体](条文补录2201.lean#L12) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L12) · [8](邢台市传统村落保护条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 普遍禁止](条文补录701.lean#L14) · [第 13 条 · 规划方案核对](条文补录1401.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 禁止行为](条文补录001.lean#L14) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 17 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 18 条 · 规划方案核对](条文补录1401.lean#L26) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [20](邢台市传统村落保护条例.lean#L42) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [第 23 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 24 条 · 鼓励事项](条文补录1501.lean#L12) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 27 条 · 任一情形](条文补录001.lean#L33) · [第 28 条 · 罚款区间](条文补录001.lean#L51) · [第 29 条 · 罚款区间](条文补录001.lean#L64) · [第 30 条 · 罚款区间](条文补录001.lean#L77) · [第 31 条 · 罚款区间](数值规则.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L90) |
| [邢台市住宅小区消防安全管理规定](原文/邢台市住宅小区消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [5](邢台市住宅小区消防安全管理规定.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 规定要求核对](条文补录1401.lean#L39) · [9](邢台市住宅小区消防安全管理规定.lean#L30) · [第 10 条 · 义务](行为规范001.lean#L27) · [第 11 条 · 并列两项任务](条文补录1101.lean#L13) · [第 12 条 · 两项禁止](条文补录601.lean#L27) · [第 13 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 14 条 · 并列两项任务](条文补录1101.lean#L26) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L31) · [第 20 条 · 鼓励事项](条文补录1501.lean#L26) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 罚款区间](条文补录001.lean#L103) · [第 23 条 · 罚款区间](条文补录001.lean#L116) · [第 24 条 · 责任转致核对](条文补录3301.lean#L26) · [25](施行日期.lean#L1) |
| [邢台市养犬管理条例](原文/邢台市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 明示办理主体与职责范围](条文补录27201.lean#L9) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [10](邢台市养犬管理条例.lean#L54) · [第 11 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [12](邢台市养犬管理条例.lean#L11) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L38) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 日数余量](条文补录001.lean#L129) · [18](邢台市养犬管理条例.lean#L71) · [第 19 条 · 日数余量](条文补录001.lean#L149) · [第 20 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 21 条 · 并列公开核对](条文补录2301.lean#L12) · [第 22 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 23 条 · 直接禁止行为](条文补录14803.lean#L13) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 25 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 28 条 · 公告发布主体](条文补录2201.lean#L25) · [第 29 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 30 条 · 期限余量](数值规则.lean#L24) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 33 条 · 分项义务](条文补录301.lean#L31) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 35 条 · 罚款区间](条文补录001.lean#L165) · [第 36 条 · 罚款区间](条文补录001.lean#L178) · [第 37 条 · 罚款区间](条文补录001.lean#L191) · [第 38 条 · 罚款区间](条文补录001.lean#L204) · [第 39 条 · 罚款区间](条文补录001.lean#L217) · [第 40 条 · 罚款区间](条文补录001.lean#L232) · [第 41 条 · 罚款区间](条文补录001.lean#L245) · [第 42 条 · 罚款区间](条文补录001.lean#L258) · [43](邢台市养犬管理条例.lean#L27) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 45 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 46 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 47 条 · 何时开始施行](条文补录001.lean#L271) |
| [邢台市历史文化名城保护条例](原文/邢台市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 支持事项](条文补录1501.lean#L40) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L45) · [第 10 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 层级履行核对](条文补录4701.lean#L58) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 列举情形之一](条文补录301.lean#L51) · [第 18 条 · 周期办理](条文补录1201.lean#L13) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 清单义务适用](条文补录2001.lean#L41) · [第 22 条 · 主体许可行为](条文补录901.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L49) · [第 24 条 · 规定要求核对](条文补录1401.lean#L52) · [25](邢台市历史文化名城保护条例.lean#L11) · [第 26 条 · 普遍禁止](条文补录701.lean#L66) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L12) · [28](邢台市历史文化名城保护条例.lean#L56) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 33 条 · 罚款区间](数值规则.lean#L38) · [第 34 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 35 条 · 何时开始施行](条文补录001.lean#L284) |
| [邢台市古树名木保护规定](原文/邢台市古树名木保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L73) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 7 条 · 并列三项任务](条文补录1101.lean#L39) · [第 8 条 · 条件许可行为](条文补录901.lean#L25) · [9](邢台市古树名木保护规定.lean#L11) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L56) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L26) · [15](邢台市古树名木保护规定.lean#L46) · [第 16 条 · 义务](行为规范001.lean#L60) · [第 17 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 18 条 · 期限余量](数值规则.lean#L51) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [23](邢台市古树名木保护规定.lean#L92) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 26 条 · 及时办理](条文补录1201.lean#L39) · [第 27 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 29 条 · 并列行为核对](条文补录2301.lean#L26) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 31 条 · 何时开始施行](条文补录001.lean#L297) |
| [邢台市地方立法条例](原文/邢台市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L67) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 6 条 · 阶段义务](条文补录501.lean#L54) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 可选行为记录](条文补录9901.lean#L12) · [第 9 条 · 及时办理](条文补录1201.lean#L52) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 15 条 · 分项义务](条文补录301.lean#L89) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L13) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 29 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 34 条 · 条件义务](条文补录401.lean#L67) · [第 35 条 · 阶段义务](条文补录501.lean#L67) · [第 36 条 · 报告报送要求](条文补录2401.lean#L11) · [37](邢台市地方立法条例.lean#L13) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 39 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 41 条 · 过半数](条文补录101.lean#L26) · [第 42 条 · 可选决策程序](条文补录3101.lean#L54) · [第 43 条 · 可选办理方式](条文补录3101.lean#L68) · [第 44 条 · 报告报送要求](条文补录2401.lean#L24) · [第 45 条 · 及时办理](条文补录1201.lean#L65) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 47 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 48 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 49 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 50 条 · 决定审批主体](条文补录2201.lean#L38) · [第 51 条 · 过半数](条文补录101.lean#L41) · [第 52 条 · 报告报送要求](条文补录2401.lean#L37) · [第 53 条 · 公告发布主体](条文补录2201.lean#L51) · [第 54 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 56 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 57 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 58 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 59 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 60 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 61 条 · 主体权利行使](条文补录901.lean#L38) · [第 62 条 · 日数余量](条文补录001.lean#L310) · [第 63 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 64 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 65 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 66 条 · 任一情形](条文补录001.lean#L325) · [第 67 条 · 条件义务](条文补录401.lean#L80) · [第 68 条 · 日数余量](条文补录001.lean#L343) · [第 69 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 70 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 71 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 72 条 · 义务](行为规范001.lean#L71) · [第 73 条 · 义务](行为规范001.lean#L75) · [第 74 条 · 何时开始施行](条文补录14201.lean#L14) |
| [邢台市城乡生活垃圾处理一体化管理条例](原文/邢台市城乡生活垃圾处理一体化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L82) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [8](邢台市城乡生活垃圾处理一体化管理条例.lean#L54) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 层级履行核对](条文补录4701.lean#L73) · [第 11 条 · 并列义务](条文补录401.lean#L93) · [第 12 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 13 条 · 并列两项任务](条文补录1101.lean#L52) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 15 条 · 普遍禁止](条文补录701.lean#L79) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 17 条 · 政策表述与方式](条文补录1901.lean#L69) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 19 条 · 条件义务](条文补录401.lean#L106) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 22 条 · 禁止](行为规范001.lean#L86) · [第 23 条 · 直接负责事项](条文补录801.lean#L56) · [24](邢台市城乡生活垃圾处理一体化管理条例.lean#L11) · [第 25 条 · 条件义务](条文补录401.lean#L119) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 27 条 · 层级履行核对](条文补录4701.lean#L88) · [第 28 条 · 会同办理](条文补录1201.lean#L78) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 30 条 · 并列行为核对](条文补录2301.lean#L40) · [第 31 条 · 任一情形](条文补录001.lean#L358) · [第 32 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L375) · [第 34 条 · 罚款区间](条文补录001.lean#L388) · [第 35 条 · 罚款区间](数值规则.lean#L65) · [第 36 条 · 罚款区间](条文补录001.lean#L401) · [第 37 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L414) · [39](邢台市城乡生活垃圾处理一体化管理条例.lean#L26) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 41 条 · 何时开始施行](条文补录001.lean#L427) |
| [邢台市城市供热条例](原文/邢台市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 层级履行核对](条文补录4701.lean#L103) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 并列行为核对](条文补录2301.lean#L54) · [第 8 条 · 履行时间限定核对](条文补录6201.lean#L10) · [9](邢台市城市供热条例.lean#L56) · [第 10 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L12) · [第 11 条 · 提前量](条文补录101.lean#L55) · [第 12 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L25) · [14](邢台市城市供热条例.lean#L11) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 期限余量](数值规则.lean#L78) · [第 17 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 18 条 · 可选决策程序](条文补录3101.lean#L82) · [第 19 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 20 条 · 分项义务](条文补录301.lean#L141) · [第 21 条 · 分项禁止](条文补录301.lean#L162) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 24 条 · 标准规范核对](条文补录1401.lean#L65) · [第 25 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 26 条 · 赔偿和致损归属核对](条文补录13701.lean#L11) · [第 27 条 · 禁止行为](条文补录001.lean#L440) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 30 条 · 阶段义务](条文补录501.lean#L80) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L92) · [32](邢台市城市供热条例.lean#L29) · [33](邢台市城市供热条例.lean#L72) · [第 34 条 · 罚款区间](条文补录001.lean#L462) · [第 35 条 · 罚款区间](条文补录001.lean#L480) · [第 36 条 · 倍数罚款](条文补录101.lean#L68) · [第 37 条 · 罚款区间](条文补录001.lean#L496) · [第 38 条 · 法律法规转致](条文补录1001.lean#L39) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 41 条 · 何时开始施行](条文补录001.lean#L509) |
| [邢台市城市市容和环境卫生管理条例](原文/邢台市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](邢台市城市市容和环境卫生管理条例.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 明示途径核对](条文补录2701.lean#L51) · [第 7 条 · 并列义务](条文补录401.lean#L132) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 9 条 · 决定审批主体](条文补录2201.lean#L64) · [第 10 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 11 条 · 加强工作](条文补录1701.lean#L51) · [第 12 条 · 义务](行为规范001.lean#L93) · [第 13 条 · 会同分工核对](条文补录4401.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L145) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 前件与履行记录](条文补录10701.lean#L67) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 19 条 · 层级履行核对](条文补录4701.lean#L118) · [第 20 条 · 清单义务适用](条文补录2001.lean#L55) · [第 21 条 · 普遍禁止](条文补录701.lean#L105) · [第 22 条 · 条件义务](条文补录401.lean#L158) · [第 23 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 24 条 · 禁止](行为规范001.lean#L97) · [第 25 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 26 条 · 义务与禁止](条文补录601.lean#L105) · [第 27 条 · 禁止](行为规范001.lean#L101) · [第 28 条 · 层级履行核对](条文补录4701.lean#L133) · [第 29 条 · 两项禁止](条文补录601.lean#L118) · [30](邢台市城市市容和环境卫生管理条例.lean#L36) · [第 31 条 · 条件义务](条文补录401.lean#L171) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 33 条 · 及时办理](条文补录1201.lean#L91) · [第 34 条 · 层级履行核对](条文补录4701.lean#L148) · [第 35 条 · 两项禁止](条文补录601.lean#L131) · [第 36 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 38 条 · 条件下的义务与禁止](条文补录601.lean#L144) · [第 39 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 40 条 · 义务](行为规范001.lean#L105) · [第 41 条 · 义务](行为规范001.lean#L109) · [第 42 条 · 义务](行为规范001.lean#L113) · [第 43 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 44 条 · 两项禁止](条文补录601.lean#L157) · [第 45 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 47 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 48 条 · 分句条件义务](条文补录601.lean#L170) · [第 49 条 · 义务](行为规范001.lean#L117) · [第 50 条 · 义务](行为规范001.lean#L121) · [第 51 条 · 义务](行为规范001.lean#L125) · [第 52 条 · 罚款区间](条文补录001.lean#L522) · [第 53 条 · 罚款区间](条文补录001.lean#L535) · [第 54 条 · 罚款区间](条文补录001.lean#L548) · [第 55 条 · 罚款区间](条文补录001.lean#L561) · [第 56 条 · 罚款区间](条文补录001.lean#L574) · [第 57 条 · 罚款区间](条文补录001.lean#L587) · [第 58 条 · 罚款区间](条文补录001.lean#L600) · [第 59 条 · 罚款区间](数值规则.lean#L91) · [第 60 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 61 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 62 条 · 何时开始施行](条文补录001.lean#L613) |
| [邢台市城镇供水用水条例](原文/邢台市城镇供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L186) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [5](邢台市城镇供水用水条例.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 标准规范核对](条文补录1401.lean#L78) · [第 9 条 · 分句条件义务](条文补录601.lean#L183) · [10](邢台市城镇供水用水条例.lean#L67) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 层级履行核对](条文补录4701.lean#L163) · [第 13 条 · 并列行为核对](条文补录2301.lean#L68) · [14](邢台市城镇供水用水条例.lean#L34) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 16 条 · 分句条件义务](条文补录601.lean#L196) · [第 17 条 · 条件禁止](条文补录401.lean#L184) · [第 18 条 · 办理管理主体](条文补录2201.lean#L77) · [第 19 条 · 义务](行为规范001.lean#L132) · [第 20 条 · 会同办理](条文补录1201.lean#L117) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 23 条 · 义务](行为规范001.lean#L136) · [第 24 条 · 义务](行为规范001.lean#L140) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 26 条 · 义务](行为规范001.lean#L144) · [第 27 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 28 条 · 条件义务](条文补录401.lean#L197) · [第 29 条 · 分项义务](条文补录301.lean#L202) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 31 条 · 义务](行为规范001.lean#L148) · [第 32 条 · 提前量](条文补录101.lean#L82) · [第 33 条 · 数量下限](条文补录101.lean#L95) · [34](邢台市城镇供水用水条例.lean#L81) · [第 35 条 · 条件义务](条文补录401.lean#L210) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 37 条 · 阶段义务](条文补录501.lean#L93) · [第 38 条 · 义务](行为规范001.lean#L152) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 40 条 · 义务](行为规范001.lean#L156) · [第 41 条 · 阶段义务](条文补录501.lean#L106) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 44 条 · 阶段义务](条文补录501.lean#L119) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 46 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L80) · [第 47 条 · 罚款区间](数值规则.lean#L104) · [第 48 条 · 罚款区间](条文补录001.lean#L626) · [第 49 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 50 条 · 何时开始施行](条文补录001.lean#L647) |
| [邢台市家庭教育促进条例](原文/邢台市家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L225) · [第 3 条 · 清单义务适用](条文补录2001.lean#L69) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 5 条 · 制定文件](条文补录1601.lean#L155) · [第 6 条 · 清单义务适用](条文补录2001.lean#L83) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 分项义务](条文补录301.lean#L242) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 14 条 · 及时办理](条文补录1201.lean#L130) · [第 15 条 · 单独分句中的选择办理](条文补录16401.lean#L65) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 20 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 22 条 · 义务](行为规范001.lean#L163) · [第 23 条 · 义务](行为规范001.lean#L167) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 27 条 · 鼓励事项](条文补录1501.lean#L96) · [第 28 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 30 条 · 鼓励支持职责核对](条文补录2801.lean#L39) · [第 31 条 · 结合情形核对](条文补录2701.lean#L64) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 33 条 · 制定编制主体](条文补录2201.lean#L90) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 36 条 · 及时办理](条文补录1201.lean#L143) · [37](邢台市家庭教育促进条例.lean#L11) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [39](邢台市家庭教育促进条例.lean#L29) · [第 40 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 41 条 · 阶段义务](条文补录501.lean#L132) · [第 42 条 · 周期办理](条文补录1201.lean#L156) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 45 条 · 义务](行为规范001.lean#L171) · [第 46 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 47 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 48 条 · 何时开始施行](条文补录001.lean#L660) |
| [邢台市工业企业大气污染防治条例](原文/邢台市工业企业大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 层级履行核对](条文补录4701.lean#L178) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L178) · [第 7 条 · 公示公开要求](条文补录2401.lean#L50) · [第 8 条 · 并列四项任务](条文补录1101.lean#L65) · [第 9 条 · 分句条件禁止](条文补录601.lean#L248) · [10](邢台市工业企业大气污染防治条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L182) · [第 12 条 · 义务](行为规范001.lean#L186) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L125) · [14](邢台市工业企业大气污染防治条例.lean#L32) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 16 条 · 明示途径核对](条文补录2701.lean#L77) · [第 17 条 · 条件义务](条文补录401.lean#L223) · [第 18 条 · 数量下限](条文补录101.lean#L116) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 义务](行为规范001.lean#L190) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 22 条 · 罚款区间](条文补录001.lean#L673) · [第 23 条 · 罚款区间](条文补录001.lean#L689) · [第 24 条 · 罚款区间](条文补录001.lean#L706) · [第 25 条 · 罚款区间](数值规则.lean#L123) · [第 26 条 · 罚款区间](条文补录001.lean#L725) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 29 条 · 何时开始施行](条文补录14201.lean#L28) |
| [邢台市工业遗产保护与利用条例](原文/邢台市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 7 条 · 会同办理](条文补录1201.lean#L169) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 9 条 · 主体权利行使](条文补录901.lean#L51) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 11 条 · 列举事迹择一核对](条文补录4201.lean#L25) · [第 12 条 · 并列义务](条文补录401.lean#L236) · [第 13 条 · 阶段义务](条文补录501.lean#L145) · [第 14 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L30) · [第 15 条 · 义务](行为规范001.lean#L197) · [第 16 条 · 义务](行为规范001.lean#L201) · [第 17 条 · 列举条件择一核对](条文补录4201.lean#L39) · [18](邢台市工业遗产保护与利用条例.lean#L11) · [19](邢台市工业遗产保护与利用条例.lean#L51) · [第 20 条 · 义务](行为规范001.lean#L205) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L209) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 25 条 · 规划方案核对](条文补录1401.lean#L91) · [第 26 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [27](邢台市工业遗产保护与利用条例.lean#L65) · [第 28 条 · 完整前件与应办分支](条文补录13201.lean#L45) · [第 29 条 · 阶段义务](条文补录501.lean#L158) · [30](邢台市工业遗产保护与利用条例.lean#L26) · [第 31 条 · 规划方案核对](条文补录1401.lean#L104) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 35 条 · 鼓励事项](条文补录1501.lean#L124) · [36](邢台市工业遗产保护与利用条例.lean#L84) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 39 条 · 罚款区间](条文补录001.lean#L739) · [第 40 条 · 罚款区间](条文补录001.lean#L752) · [第 41 条 · 罚款区间](条文补录001.lean#L765) · [第 42 条 · 罚款区间](数值规则.lean#L136) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 45 条 · 何时开始施行](条文补录001.lean#L778) |
| [邢台市快递业发展促进条例](原文/邢台市快递业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 并列义务](条文补录401.lean#L249) · [第 6 条 · 义务](行为规范001.lean#L216) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L220) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 13 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 14 条 · 义务](行为规范001.lean#L224) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L261) · [16](邢台市快递业发展促进条例.lean#L11) · [第 17 条 · 期限余量](数值规则.lean#L149) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 19 条 · 义务](行为规范001.lean#L228) · [第 20 条 · 并列两项任务](条文补录1101.lean#L78) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 22 条 · 义务与禁止](条文补录601.lean#L287) · [第 23 条 · 禁止行为与对象同案核对](条文补录14202.lean#L12) · [24](邢台市快递业发展促进条例.lean#L32) · [第 25 条 · 义务](行为规范001.lean#L232) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 27 条 · 罚款区间](条文补录001.lean#L791) · [第 28 条 · 罚款区间](条文补录001.lean#L805) · [第 29 条 · 罚款区间](条文补录001.lean#L818) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 32 条 · 责任转致核对](条文补录3301.lean#L96) · [第 33 条 · 何时开始施行](条文补录001.lean#L831) |
| [邢台市政务服务条例](原文/邢台市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 地域和事项](条文补录301.lean#L277) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 8 条 · 并列原则核对](条文补录1401.lean#L130) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 10 条 · 分句条件义务](条文补录601.lean#L300) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 16 条 · 义务](行为规范001.lean#L239) · [第 17 条 · 阶段禁止](条文补录501.lean#L171) · [第 18 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 19 条 · 工作日数余量](条文补录001.lean#L844) · [20](邢台市政务服务条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 24 条 · 条件义务](条文补录401.lean#L262) · [第 25 条 · 阶段义务](条文补录501.lean#L184) · [第 26 条 · 义务](行为规范001.lean#L243) · [第 27 条 · 分句条件义务](条文补录601.lean#L326) · [第 28 条 · 阶段义务](条文补录501.lean#L197) · [第 29 条 · 阶段义务](条文补录501.lean#L210) · [第 30 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 31 条 · 可选事项正反记录核对](条文补录9701.lean#L192) · [第 32 条 · 分句条件义务](条文补录601.lean#L339) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 34 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 35 条 · 主体许可行为](条文补录901.lean#L64) · [第 36 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 38 条 · 禁止](行为规范001.lean#L247) · [第 39 条 · 条件义务](条文补录401.lean#L275) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 41 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 42 条 · 义务](行为规范001.lean#L251) · [第 43 条 · 期限余量](数值规则.lean#L163) · [第 44 条 · 数量上限](条文补录101.lean#L129) · [第 45 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [46](邢台市政务服务条例.lean#L30) · [第 47 条 · 社会公开](条文补录1201.lean#L182) · [第 48 条 · 并列五项任务](条文补录1101.lean#L91) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 52 条 · 主体权利行使](条文补录901.lean#L77) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 56 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 58 条 · 责任转致核对](条文补录3301.lean#L110) · [第 59 条 · 何时开始施行](条文补录001.lean#L858) |
| [邢台市文明行为促进条例](原文/邢台市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L293) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L258) · [第 7 条 · 义务](行为规范001.lean#L262) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L237) · [12](邢台市文明行为促进条例.lean#L66) · [第 13 条 · 鼓励事项](条文补录1501.lean#L138) · [第 14 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 21 条 · 并列四项任务](条文补录1101.lean#L104) · [第 22 条 · 义务](行为规范001.lean#L266) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 24 条 · 层级履行核对](条文补录4701.lean#L193) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 26 条 · 层级履行核对](条文补录4701.lean#L208) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 28 条 · 鼓励事项](条文补录1501.lean#L152) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [31](邢台市文明行为促进条例.lean#L80) · [32](邢台市文明行为促进条例.lean#L11) · [33](邢台市文明行为促进条例.lean#L33) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L124) · [第 36 条 · 何时开始施行](条文补录001.lean#L871) |
| [邢台市河道采砂管理条例](原文/邢台市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab) | 32 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 会同办理](条文补录1201.lean#L195) · [第 6 条 · 分句条件义务](条文补录601.lean#L365) · [第 7 条 · 办理程度核对](条文补录2501.lean#L65) · [第 8 条 · 分项义务](条文补录301.lean#L310) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 10 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 11 条 · 普遍禁止](条文补录701.lean#L144) · [第 12 条 · 直接负责事项](条文补录801.lean#L146) · [13](邢台市河道采砂管理条例.lean#L11) · [第 14 条 · 清单义务适用](条文补录2001.lean#L97) · [第 15 条 · 期限余量](数值规则.lean#L176) · [第 16 条 · 组织实施主体](条文补录2201.lean#L103) · [第 17 条 · 义务](行为规范001.lean#L273) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 25 条 · 义务](行为规范001.lean#L277) · [26](邢台市河道采砂管理条例.lean#L32) · [第 27 条 · 列举行为行政处分核对](条文补录3401.lean#L54) · [第 28 条 · 罚款区间](条文补录001.lean#L884) · [第 29 条 · 罚款区间](条文补录001.lean#L897) · [第 30 条 · 罚款区间](条文补录001.lean#L910) · [第 31 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 32 条 · 何时开始施行](条文补录001.lean#L923) |
| [邢台市百泉泉域水资源保护条例](原文/邢台市百泉泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 义务](行为规范001.lean#L284) · [5](邢台市百泉泉域水资源保护条例.lean#L11) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L288) · [第 8 条 · 义务](行为规范001.lean#L292) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 11 条 · 义务](行为规范001.lean#L296) · [第 12 条 · 阶段义务](条文补录501.lean#L223) · [第 13 条 · 义务](行为规范001.lean#L300) · [第 14 条 · 会同办理](条文补录1201.lean#L234) · [第 15 条 · 办理管理主体](条文补录2201.lean#L116) · [第 16 条 · 义务](行为规范001.lean#L304) · [第 17 条 · 义务](行为规范001.lean#L308) · [第 18 条 · 义务](行为规范001.lean#L312) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 20 条 · 义务](行为规范001.lean#L316) · [第 21 条 · 义务](行为规范001.lean#L320) · [第 22 条 · 义务](行为规范001.lean#L324) · [第 23 条 · 义务](行为规范001.lean#L328) · [第 24 条 · 义务](行为规范001.lean#L332) · [第 25 条 · 义务](行为规范001.lean#L336) · [第 26 条 · 义务](行为规范001.lean#L340) · [第 27 条 · 义务](行为规范001.lean#L344) · [第 28 条 · 义务](行为规范001.lean#L348) · [第 29 条 · 义务](行为规范001.lean#L352) · [第 30 条 · 禁止](行为规范001.lean#L356) · [第 31 条 · 义务](行为规范001.lean#L360) · [第 32 条 · 条件义务](条文补录401.lean#L288) · [33](邢台市百泉泉域水资源保护条例.lean#L47) · [第 34 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 35 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 36 条 · 义务](行为规范001.lean#L364) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 39 条 · 义务](行为规范001.lean#L368) · [第 40 条 · 义务](行为规范001.lean#L372) · [第 41 条 · 责任转致核对](条文补录3301.lean#L138) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 43 条 · 罚款区间](数值规则.lean#L190) · [第 44 条 · 罚款区间](条文补录001.lean#L936) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 46 条 · 何时开始施行](条文补录001.lean#L951) |
| [邢台市社会信用促进条例](原文/邢台市社会信用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域及另有规定](条文补录301.lean#L333) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L122) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L379) · [第 8 条 · 并列四项任务](条文补录1101.lean#L117) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 11 条 · 办理程度核对](条文补录2501.lean#L91) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 17 条 · 禁止事项正反记录核对](条文补录9701.lean#L252) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 19 条 · 层级履行核对](条文补录4701.lean#L223) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 22 条 · 及时办理](条文补录1201.lean#L260) · [第 23 条 · 分句条件义务](条文补录601.lean#L391) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 25 条 · 可选会同行为记录](条文补录9901.lean#L31) · [第 26 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 30 条 · 义务](行为规范001.lean#L383) · [第 31 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 32 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 33 条 · 分项禁止](条文补录301.lean#L352) · [34](邢台市社会信用促进条例.lean#L11) · [35](邢台市社会信用促进条例.lean#L32) · [第 36 条 · 工作日数余量](条文补录001.lean#L964) · [第 37 条 · 工作日数余量](条文补录001.lean#L980) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 39 条 · 可选事项正反记录核对](条文补录9701.lean#L272) · [第 40 条 · 工作日数余量](条文补录001.lean#L993) · [第 41 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 42 条 · 并列四项任务](条文补录1101.lean#L130) · [第 43 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 44 条 · 并列四项任务](条文补录1101.lean#L143) · [第 45 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 47 条 · 罚款区间](数值规则.lean#L203) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 49 条 · 何时开始施行](条文补录001.lean#L1006) |
| [邢台市禁止燃放烟花爆竹规定](原文/邢台市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a) | 17 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L372) · [第 3 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L10) · [4](邢台市禁止燃放烟花爆竹规定.lean#L56) · [5](邢台市禁止燃放烟花爆竹规定.lean#L77) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 7 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 8 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 9 条 · 条件义务](条文补录401.lean#L301) · [第 10 条 · 分句条件义务](条文补录601.lean#L404) · [11](邢台市禁止燃放烟花爆竹规定.lean#L11) · [12](邢台市禁止燃放烟花爆竹规定.lean#L27) · [13](邢台市禁止燃放烟花爆竹规定.lean#L92) · [第 14 条 · 治安管理处罚转引记录](条文补录19101.lean#L10) · [第 15 条 · 罚款区间](数值规则.lean#L219) · [第 16 条 · 罚款区间](条文补录001.lean#L1019) · [第 17 条 · 处理依据转引核对](条文补录14401.lean#L11) |
| [邢台市邢窑文化保护传承利用条例](原文/邢台市邢窑文化保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L388) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 5 条 · 义务](行为规范001.lean#L390) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 义务](行为规范001.lean#L394) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 9 条 · 义务](行为规范001.lean#L398) · [10](邢台市邢窑文化保护传承利用条例.lean#L11) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 12 条 · 数量下限](条文补录101.lean#L140) · [13](邢台市邢窑文化保护传承利用条例.lean#L35) · [第 14 条 · 并列行为核对](条文补录2301.lean#L82) · [第 15 条 · 义务](行为规范001.lean#L402) · [第 16 条 · 义务](行为规范001.lean#L406) · [第 17 条 · 义务](行为规范001.lean#L410) · [第 18 条 · 义务](行为规范001.lean#L414) · [第 19 条 · 层级履行核对](条文补录4701.lean#L238) · [第 20 条 · 义务](行为规范001.lean#L418) · [第 21 条 · 义务](行为规范001.lean#L422) · [第 22 条 · 义务](行为规范001.lean#L426) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 24 条 · 义务](行为规范001.lean#L430) · [第 25 条 · 义务](行为规范001.lean#L434) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 27 条 · 义务](行为规范001.lean#L438) · [第 28 条 · 义务](行为规范001.lean#L442) · [第 29 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 31 条 · 义务](行为规范001.lean#L446) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 35 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 36 条 · 何时开始施行](条文补录001.lean#L1033) |
| [邢台市物业管理条例](原文/邢台市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e696b72292f) | 待核 | [原文第 49 行](原文/邢台市物业管理条例.md?plain=1#L49) · [节选 · 适用范围](条文节选.lean#L8) |
