# 枣庄市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 21 件**　共归档 21 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 887 / 887 个可计条号，其中 866 条涉及具体规则，另有 21 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [枣庄市中小学校幼儿园周边环境管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af)

索引公布日 2025-11-24，施行日 2026-01-01。

> 第六条　公安、民政、司法行政、财政、人力资源和社会保障、生态环境、住房和城乡建设、交通运输、文化和旅游、卫生健康、应急管理、行政审批服务、市场监督管理、体育、城市管理、消防救援等部门单位按照各自职责，共同做好学校周边环境管理相关工作。

[第 6 条 · 条文明列的部门、单位及其他相关部门、单位 · 查看 Lean 形式化](枣庄市中小学校幼儿园周边环境管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文明列的部门、单位及其他相关部门、单位。公安、民政等相关部门、单位对学校周边环境管理事项按各自职责共同做好相关工作。 -/
inductive Department where
  | publicSecurity | civilAffairs | judicialAdministration | finance
  | humanResourcesAndSocialSecurity | ecologyAndEnvironment
  | housingAndUrbanRuralDevelopment | transport | cultureAndTourism
  | health | emergencyManagement | administrativeApprovalServices
  | marketRegulation | sports | urbanManagement | fireAndRescue
  | other (covered : Bool)

def coveredDepartment : Department → Bool
  | .other covered => covered
  | _ => true

def participatesInJointManagement (department : Department)
    (schoolSurroundingsManagement withinOwnRemit : Bool) : Bool :=
  coveredDepartment department && schoolSurroundingsManagement && withinOwnRemit

theorem coveredDepartmentParticipatesWithinItsRemit (department : Department)
    (schoolSurroundingsManagement withinOwnRemit : Bool) :
    participatesInJointManagement department schoolSurroundingsManagement withinOwnRemit = true ↔
      (coveredDepartment department = true ∧ schoolSurroundingsManagement = true) ∧ withinOwnRemit = true := by
  simp [participatesInJointManagement]

example : participatesInJointManagement .marketRegulation true true = true := by decide
example : participatesInJointManagement .finance true false = false := by decide
example : participatesInJointManagement (.other false) true true = false := by decide
```

</details>

> 第二十条　消防救援机构、公安派出所等单位应当根据职责分工开展学校周边场所消防安全检查，发现火灾隐患的，应当及时督促整改。

[第 20 条 · 发现火灾隐患后的行政督促 · 查看 Lean 形式化](枣庄市中小学校幼儿园周边环境管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现火灾隐患后的行政督促。职责范围内检查学校周边场所时发现火灾隐患的，应及时督促整改 -/
def mustUrgeRectification (nearSchool withinDuty hazardFound : Bool) : Bool :=
  nearSchool && withinDuty && hazardFound

theorem schoolFireRectification (nearSchool hazardFound : Bool) :
    mustUrgeRectification nearSchool false hazardFound = false := by
  cases nearSchool <;> rfl

example : mustUrgeRectification true true true = true := by decide
example : mustUrgeRectification true true false = false := by decide
```

</details>

> 第二十三条　公安、生态环境、城市管理等部门应当根据各自职责做好学校周边噪声监管，依法查处使用高音喇叭或者其他方式持续发出高噪声影响教育教学秩序的行为。

[第 23 条 · 影响教学秩序的持续高噪声 · 查看 Lean 形式化](枣庄市中小学校幼儿园周边环境管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 影响教学秩序的持续高噪声。近校持续发出高噪声且影响教育教学秩序的，不因采用非高音喇叭方式而排除查处 -/
def mustInvestigateNoise (nearSchool withinDuty sustainedHighNoise disruptsTeaching : Bool) :
    Bool :=
  nearSchool && withinDuty && sustainedHighNoise && disruptsTeaching

theorem schoolNoiseEnforcement (nearSchool withinDuty sustainedHighNoise : Bool) :
    mustInvestigateNoise nearSchool withinDuty sustainedHighNoise true =
      (nearSchool && withinDuty && sustainedHighNoise) := by
  simp [mustInvestigateNoise]

example : mustInvestigateNoise true true true true = true := by decide
example : mustInvestigateNoise true true true false = false := by decide
```

</details>

> 第三十一条　学校周边的文具店、玩具店、便利店、超市等场所销售的文具、玩具等应当符合国家或者行业标准，不得销售含有暴力、色情、恐怖等影响学生身心健康内容的文具、玩具。
> 禁止向学生提供手机或者其他游戏设备出租、寄存服务。
> 禁止向未成年人提供、销售管制刀具或者其他可能致人严重伤害的器具等物品。经营者难以判明购买者是否是未成年人的，应当要求其出示身份证件。

[第 31 条 · 学生手机或游戏设备服务 · 查看 Lean 形式化](枣庄市中小学校幼儿园周边环境管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生手机或游戏设备服务。禁止向学生提供手机或者其他游戏设备的出租、寄存服务 -/
def prohibitedDeviceService (student coveredDevice rental storage : Bool) : Bool :=
  student && coveredDevice && (rental || storage)

theorem studentDeviceService (rental : Bool) :
    prohibitedDeviceService true true rental true = true := by
  cases rental <;> rfl

example : prohibitedDeviceService true true true false = true := by decide
example : prohibitedDeviceService true false true false = false := by decide
```

</details>

### [枣庄市企业技术改造促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6)

索引公布日 2025-09-29，施行日 2025-12-01。

> 第六条　市、区（市）人民政府应当根据国家和省产业政策，引导、支持企业开展下列技术改造：
> （一）淘汰、置换、改造落后、低效产能，推动传统产业转型升级和产业结构调整；
> （二）更新改造生产工艺、技术、装备和配套设施，提高技术装备水平和劳动生产率；
> （三）实施数字化、网络化、智能化改造，推进制造业与大数据、人工智能等技术深度融合；
> （四）开展技术创新和科技成果产业化应用；
> （五）实施分散产能优化布局改造，推动产业链延伸和产业集聚发展；
> （六）实施增品种、提品质、创品牌提升改造，提高供给质量和水平；
> （七）实施节能减排降碳等绿色化改造；
> （八）实施产业基础能力提升改造；
> （九）实施安全设施改造；
> （十）国家和省、市鼓励的其他技术改造活动。

[第 6 条 · 节能绿色化改造引导支持 · 查看 Lean 形式化](枣庄市企业技术改造促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节能绿色化改造引导支持。符合国家和省产业政策的企业节能绿色化改造属于政府引导支持范围。 -/
def supportGreenUpgrade (alignedWithPolicies energySavingUpgrade : Bool) : Bool := alignedWithPolicies && energySavingUpgrade

theorem energySavingUpgradeSupported  : supportGreenUpgrade true true = true := by rfl

example : supportGreenUpgrade true true = true := by decide
example : supportGreenUpgrade true false = false := by decide
```

</details>

> 第十条　企业申请市级技术改造贷款贴息或者设备奖补的，应当按照市工业和信息化部门的要求提报相关材料，经区（市）工业和信息化部门初审后，由市工业和信息化部门提出拟支持项目名单和资金分配方案，报市财政部门进行合规性审核。对符合条件的技术改造项目，按照程序拨付资金。

[第 10 条 · 市级技术改造贷款贴息或设备奖补的审核流程 · 查看 Lean 形式化](枣庄市企业技术改造促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级技术改造贷款贴息或设备奖补的审核流程。申请需提报材料，经区（市）工信部门初审，市工信部门提出名单和资金分配方案后报市财政部门合规审核，项目符合条件方按程序拨付。 -/
def readyForDisbursement (materials districtReview cityProposal financeReview eligible : Bool) : Bool := materials && districtReview && cityProposal && financeReview && eligible

theorem financeReviewRequired  : readyForDisbursement true true true false true = false := by rfl

example : readyForDisbursement true true true true true = true := by decide
example : readyForDisbursement true true true true false = false := by decide
```

</details>

> 第十三条　支持企业与高等学校、科研机构开展多种形式的产学研合作，建设、改造、提升制造业创新中心、技术创新中心、检验检测中心、重点实验室等研发平台，加快高新技术成果转化应用。

[第 13 条 · 产学研合作主体 · 查看 Lean 形式化](枣庄市企业技术改造促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产学研合作主体。支持企业与高等学校或科研机构开展产学研合作。 -/
def supportsCollaboration (enterprise university researchInstitute : Bool) : Bool := enterprise && (university || researchInstitute)

theorem instituteCollaborationSupported  : supportsCollaboration true false true = true := by rfl

example : supportsCollaboration true true false = true := by decide
example : supportsCollaboration false true true = false := by decide
```

</details>

> 第十八条　鼓励企业实施安全技术改造，推进化工、煤矿、非煤矿山等重点领域应用安全应急先进技术装备，在关键风险位置推广应用工业机器人，增强安全生产感知、监测、预警、处置能力，降低安全风险，消除事故隐患，提高企业本质安全水平。

[第 18 条 · 政策鼓励范围 · 查看 Lean 形式化](枣庄市企业技术改造促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政策鼓励范围。企业安全技术改造属于本条所列鼓励事项。 -/
def coveredByEncouragement (enterprise safetyUpgrade : Bool) : Bool := enterprise && safetyUpgrade

theorem encouragementForSafetyUpgrades  : coveredByEncouragement true true = true := by rfl

example : coveredByEncouragement true true = true := by decide
example : coveredByEncouragement true false = false := by decide
```

</details>

> 第二十七条　企业实施技术改造，依法享受国家规定的固定资产加速折旧、研发费用税前加计扣除、专用设备抵免等税收优惠政策。

[第 27 条 · 国家规定的企业技术改造税收优惠 · 查看 Lean 形式化](枣庄市企业技术改造促进条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家规定的企业技术改造税收优惠。企业实施技术改造并依法符合国家规定时享受相应税收优惠。 -/
def qualifiesForTaxPreference (technicalUpgrade meetsNationalRequirements : Bool) : Bool := technicalUpgrade && meetsNationalRequirements

theorem nationalRequirementsApply  : qualifiesForTaxPreference true false = false := by rfl

example : qualifiesForTaxPreference true true = true := by decide
example : qualifiesForTaxPreference false true = false := by decide
```

</details>

### [枣庄市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906)

索引公布日 2025-03-25，施行日 2025-03-25。

> 第十二条　实行公共资源交易目录清单管理，交易目录、规则、结果、监管和信用等信息应当公开透明，市场主体有权获取信息，平等参与交易活动。
> 加强公共资源交易综合管理，强化一标一评、标后评估和交易绩效评估等事中事后监管。完善公共资源电子交易平台，推进公共资源交易全流程电子化，推广以电子保函等非现金形式提交投标保证金和履约保证金，降低市场主体交易成本，提高交易效率。

[第 12 条 · 公共资源交易信息公开 · 查看 Lean 形式化](枣庄市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共资源交易信息公开。交易目录、规则、结果、监管和信用信息均应公开透明 -/
def transactionDisclosure (directory rules results oversight credit : Bool) : Bool :=
  directory && rules && results && oversight && credit

theorem transactionDisclosureRequiresOversight (directory rules results credit : Bool) :
    transactionDisclosure directory rules results false credit = false := by
  simp [transactionDisclosure]

example : transactionDisclosure true true true true true = true := by decide
example : transactionDisclosure true true true true false = false := by decide
```

</details>

> 第二十一条　在开发区、工业园区等重点区域，合理设置教育、医疗、养老、托幼、人才公寓、职工公寓、公共交通、停车场等设施，提高公共服务水平。

[第 21 条 · 重点区域内公共服务设施的合理设置 · 查看 Lean 形式化](枣庄市优化营商环境条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点区域内公共服务设施的合理设置。开发区、工业园区等重点区域应合理设置条文列举的各类设施及其他适用设施，以提高公共服务水平。 -/
inductive Area where
  | developmentZone | industrialPark | otherPriorityArea | outsidePriorityArea

inductive Facility where
  | education | medicalCare | elderCare | childcare | talentApartments
  | employeeApartments | transit | parking | other (covered : Bool)

def coveredFacility : Facility → Bool
  | .other covered => covered
  | _ => true

def reasonablePlacementRequirement (area : Area) (facility : Facility) : Bool :=
  match area with
  | .outsidePriorityArea => false
  | _ => coveredFacility facility

theorem industrialParkTransitIsCovered :
    reasonablePlacementRequirement .industrialPark .transit = true := by decide

example : reasonablePlacementRequirement .developmentZone .parking = true := by decide
example : reasonablePlacementRequirement .otherPriorityArea .elderCare = true := by decide
example : reasonablePlacementRequirement .outsidePriorityArea .parking = false := by decide
```

</details>

> 第二十五条　优化市场主体退出流程，推进涉企注销登记业务协同，实现办理进度和结果实时共享。探索建立营业执照与许可证同步注销机制，构建便捷高效的市场退出制度。

[第 25 条 · 涉企注销登记信息共享 · 查看 Lean 形式化](枣庄市优化营商环境条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉企注销登记信息共享。办理进度及办理结果均应实时共享 -/
def enterpriseExitSharing (progressRealtime resultRealtime : Bool) : Bool :=
  progressRealtime && resultRealtime

theorem enterpriseExitRequiresResultSharing (progressRealtime : Bool) :
    enterpriseExitSharing progressRealtime false = false := by
  simp [enterpriseExitSharing]

example : enterpriseExitSharing true true = true := by decide
example : enterpriseExitSharing false true = false := by decide
```

</details>

> 第四十条　市、区（市）优化营商环境主管部门或者机构应当组织实施政务服务“好差评”制度，对政务服务质量进行评价，健全评价、反馈、整改、监督工作机制，强化评价数据综合分析和结果应用。

[第 40 条 · 政务服务评价工作机制 · 查看 Lean 形式化](枣庄市优化营商环境条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务评价工作机制。政务服务好差评工作机制应覆盖评价、反馈、整改和监督 -/
def serviceEvaluationMechanism (evaluation feedback rectification oversight : Bool) : Bool :=
  evaluation && feedback && rectification && oversight

theorem serviceEvaluationRequiresRectification (evaluation feedback oversight : Bool) :
    serviceEvaluationMechanism evaluation feedback false oversight = false := by
  simp [serviceEvaluationMechanism]

example : serviceEvaluationMechanism true true true true = true := by decide
example : serviceEvaluationMechanism true false true true = false := by decide
```

</details>

### [枣庄市停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69)

索引公布日 2024-01-29，施行日 2024-05-01。

> 第二十五条　除机械式立体停车场外，实行政府定价或者政府指导价的公共停车场，应当给予车辆不少于三十分钟的免费停放时间，医院、车站、机场、码头等配建停车场的免费停放时间应当适当延长。
> 军车、警车、消防车、救护车、工程抢险车、市政服务车等在执行公务时实行免费停放。

[第 25 条 · 停车免费时段及公务车辆免费 · 查看 Lean 形式化](枣庄市停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车免费时段及公务车辆免费。非机械式立体公共停车场实行政府定价或政府指导价时应至少免费三十分钟，医院等配建停车场在适用基础义务时适当延长，列举及同类车辆执行公务时免费 -/
inductive ParkingPriceRegime where
  | governmentSet | governmentGuided | other

def minimumFreeParkingRequired
    (publicLot mechanicalVertical : Bool) (regime : ParkingPriceRegime) : Bool :=
  publicLot && !mechanicalVertical && (match regime with
    | .governmentSet | .governmentGuided => true
    | .other => false)

def freeParkingTimeCompliant
    (publicLot mechanicalVertical qualifyingAttachedLot : Bool) (regime : ParkingPriceRegime)
    (freeMinutes : Nat) (appropriatelyExtended : Bool) : Bool :=
  !minimumFreeParkingRequired publicLot mechanicalVertical regime ||
    (decide (30 ≤ freeMinutes) && (!qualifyingAttachedLot ||
      (decide (30 < freeMinutes) && appropriatelyExtended)))

def officialVehicleParkingFreeRequired (coveredVehicle carryingOutOfficialDuty : Bool) : Bool :=
  coveredVehicle && carryingOutOfficialDuty

theorem guidedPriceStationRequiresExtension :
    freeParkingTimeCompliant true false true .governmentGuided 30 false = false ∧
      officialVehicleParkingFreeRequired true true = true := by decide

example : freeParkingTimeCompliant true false false .governmentSet 30 false = true := by decide
example : freeParkingTimeCompliant true false false .governmentSet 29 false = false := by decide
example : freeParkingTimeCompliant true true false .governmentGuided 0 false = true := by decide
example : officialVehicleParkingFreeRequired true false = false := by decide
```

</details>

### [枣庄市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27)

按索引 2026-05-28 公布版本，2026-05-28 施行。

> 第三十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其起草、修改的说明等通过枣庄日报、枣庄市人大门户网站等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。
> 征求意见可以采取实地调研，委托社情民意调查机构调查等多种形式进行。
> 向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 36 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](枣庄市制定地方性法规条例.lean#L13)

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

### [枣庄市古树名木保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed)

索引公布日 2019-02-15，施行日 2019-05-01。

> 第三条　古树名木保护实行属地管理、分级保护，坚持政府主导与社会参与相结合的原则。

[第 3 条 · 政府主导与社会参与相结合 · 查看 Lean 形式化](枣庄市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府主导与社会参与相结合。保护机制同时体现政府主导和社会参与。 -/
def combinedProtection (governmentLed publicParticipation : Bool) : Bool := governmentLed && publicParticipation

theorem participationIsRequired  : combinedProtection true false = false := by rfl

example : combinedProtection true true = true := by decide
example : combinedProtection false true = false := by decide
```

</details>

> 第十二条　区（市）古树名木主管部门按照下列规定，确定古树名木的养护单位或者个人（以下统称养护人）：
> （一）在机关、团体、学校、部队、企业、事业单位等用地范围内的古树名木，所在单位为养护人；
> （二）在铁路、公路、河流堤坝和水库湖渠用地范围内的古树名木，铁路、公路和水利设施的管理单位为养护人；
> （三）在自然保护区、风景名胜区、森林公园、湿地公园、地质公园、林场用地范围内的古树名木，该园区的管理单位为养护人；
> （四）在文物保护单位、宗教活动场所等用地范围内的古树名木，所在单位为养护人；
> （五）在园林绿化管理部门管理的公共绿地、公园、城市道路以及其他公共用地范围内的古树名木，城市园林绿化管理单位为养护人；
> （六）在私人庭院内的古树名木，庭院所有人或者管理人为养护人；
> （七）在其他区域的古树名木，由区（市）古树名木主管部门会同镇人民政府、街道办事处，按照所有权关系和管理职责协调所在地村民委员会、居民委员会确定养护人。

[第 12 条 · 私人庭院中的养护人 · 查看 Lean 形式化](枣庄市古树名木保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私人庭院中的养护人。庭院所有人或管理人为私人庭院内古树名木的养护人。 -/
def eligibleCourtyardCustodian (privateCourtyard owner manager : Bool) : Bool := privateCourtyard && (owner || manager)

theorem managerQualifies  : eligibleCourtyardCustodian true false true = true := by rfl

example : eligibleCourtyardCustodian true true false = true := by decide
example : eligibleCourtyardCustodian true false false = false := by decide
```

</details>

> 第十三条　古树名木实行养护人责任制。区（市）古树名木主管部门应当与养护人签订养护责任书，可以给予养护人适当补助。
> 养护人应当履行下列养护职责:
> （一）确定专门人员负责养护；
> （二）按照技术规范养护古树名木；
> （三）发现古树名木被盗，遭受有害生物危害或者人为、自然损害，生长势出现明显衰弱、濒危、死亡等情况的，应当及时报告区（市）古树名木主管部门。

[第 13 条 · 养护责任书 · 查看 Lean 形式化](枣庄市古树名木保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护责任书。区（市）主管部门应与养护人签订养护责任书，给予适当补助是可选事项。 -/
def agreementDutyMet (signed : Bool) (_subsidized : Bool) : Bool := signed

theorem signatureSufficesWithoutSubsidy  : agreementDutyMet true false = true := by rfl

example : agreementDutyMet true true = true := by decide
example : agreementDutyMet false true = false := by decide
```

</details>

> 第十六条　古树名木主管部门应当对古树名木进行定期检查、专业养护：
> （一）名木和一级保护的古树每半年至少组织检查一次；
> （二）二级保护的古树每年至少组织检查一次；
> （三）三级保护的古树和古树后续资源每三年至少组织检查一次。
> 检查情况记入古树名木图文档案和电子信息数据库。

[第 16 条 · 一级保护古树及名木检查和归档 · 查看 Lean 形式化](枣庄市古树名木保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护古树及名木检查和归档。每半年至少组织检查一次，检查情况同时记入图文档案及电子数据库。 -/
def inspectionDutyMet (inspections : Nat) (archiveRecorded databaseRecorded : Bool) : Bool := decide (1 ≤ inspections) && archiveRecorded && databaseRecorded

theorem missingDatabaseRecordFails  : inspectionDutyMet 1 true false = false := by rfl

example : inspectionDutyMet 1 true true = true := by decide
example : inspectionDutyMet 0 true true = false := by decide
```

</details>

> 第二十六条　枣庄高新区管委会参照区（市）人民政府做好古树名木保护管理工作。

[第 26 条 · 枣庄高新区管委会的管理依据 · 查看 Lean 形式化](枣庄市古树名木保护条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 枣庄高新区管委会的管理依据。枣庄高新区管委会参照区（市）人民政府开展保护管理。 -/
def referenceApplies (zaozhuangHighTechCommittee treeProtectionManagement : Bool) : Bool := zaozhuangHighTechCommittee && treeProtectionManagement

theorem committeeFollowsDistrictReference  : referenceApplies true true = true := by rfl

example : referenceApplies true true = true := by decide
example : referenceApplies false true = false := by decide
```

</details>

### [枣庄市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973)

索引公布日 2020-07-30，施行日 2020-09-01。

> 第二十三条　建设绿化项目时，禁止大面积单一种植草坪，乔灌木覆盖率应当占绿地总面积的百分之七十以上，乔木覆盖率不得低于乔灌木总量的百分之六十。

[第 23 条 · 绿化项目种植和覆盖标准 · 查看 Lean 形式化](枣庄市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化项目种植和覆盖标准。不得大面积单一种植草坪，乔灌木覆盖率至少百分之七十，乔木覆盖率至少为乔灌木总量的百分之六十 -/
def plantingCompliant (largeLawnOnly : Bool) (greenArea treeShrubCoverage treeCoverage : Nat) :
    Bool :=
  !largeLawnOnly && decide (70 * greenArea ≤ 100 * treeShrubCoverage) &&
    decide (60 * treeShrubCoverage ≤ 100 * treeCoverage)

theorem plantingAtThreshold (largeLawnOnly : Bool) :
    plantingCompliant largeLawnOnly 100 70 42 = !largeLawnOnly := by
  cases largeLawnOnly <;> decide

example : plantingCompliant false 100 70 42 = true := by decide
example : plantingCompliant false 100 70 41 = false := by decide
example : plantingCompliant false 100 69 42 = false := by decide
```

</details>

> 第二十四条　规划和建设管线时，应当按照有关规范与树木以及其他绿化设施保持适当距离，不得影响树形完整及其生长，必要时应当对树木采取保护措施。

[第 24 条 · 规划建设管线时的绿化保护 · 查看 Lean 形式化](枣庄市城市绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划建设管线时的绿化保护。管线应按规范保持适当距离且不影响树形完整和树木生长，必要时应采取保护措施 -/
def pipelineGreeneryCompliance (distanceConforming treeFormIntact growthUnaffected
    protectionNeeded protectedTrees : Bool) : Bool :=
  distanceConforming && treeFormIntact && growthUnaffected && (!protectionNeeded || protectedTrees)

theorem pipelineRequiresNecessaryProtection (distanceConforming treeFormIntact growthUnaffected :
    Bool) :
    pipelineGreeneryCompliance distanceConforming treeFormIntact growthUnaffected true false =
      false := by
  simp [pipelineGreeneryCompliance]

example : pipelineGreeneryCompliance true true true false false = true := by decide
example : pipelineGreeneryCompliance true true true true false = false := by decide
```

</details>

> 第三十三条　除抢险救灾外，砍伐、移植或者大修剪树木以及临时占用城市绿地的，应当在现场显著位置设置标志，注明施工单位、施工负责人以及监督电话等内容。
> 砍伐树木和临时占用城市绿地的，还应当注明批准机关、批准项目、批准期限等内容。

[第 33 条 · 树木作业与绿地临时占用的现场标志 · 查看 Lean 形式化](枣庄市城市绿化条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 树木作业与绿地临时占用的现场标志。抢险救灾除外，四类作业均须设现场标志，砍伐或临时占用还须注明批准事项 -/
def greenerySignDuties (emergency felling transplanting majorPruning temporaryUse : Bool) :
    Bool × Bool :=
  (!emergency && (felling || transplanting || majorPruning || temporaryUse),
   !emergency && (felling || temporaryUse))

theorem rescueExemptsGreenerySigns (felling transplanting majorPruning temporaryUse : Bool) :
    greenerySignDuties true felling transplanting majorPruning temporaryUse = (false, false) :=
  rfl

example : greenerySignDuties false false true false false = (true, false) := by decide
example : greenerySignDuties false false false false true = (true, true) := by decide
example : greenerySignDuties false false false false false = (false, false) := by decide
```

</details>

### [枣庄市山体保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc)

索引公布日 2017-12-04，施行日 2018-05-01。

> 第十一条　山体保护分为一级保护、二级保护和一般保护。

[第 11 条 · 山体保护等级 · 查看 Lean 形式化](枣庄市山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 山体保护等级。山体分为一级、二级和一般保护。 -/
inductive MountainProtectionGrade where
  | first | second | general
  deriving DecidableEq

def protectionGrades : List MountainProtectionGrade :=
  [.first, .second, .general]

theorem protectionGradesAreThree : protectionGrades.length = 3 := by decide

example : MountainProtectionGrade.general ∈ protectionGrades := by decide
example : protectionGrades.length ≠ 2 := by decide
```

</details>

> 第十二条　下列山体应当纳入一级保护：
> 1.  自然保护区、风景名胜区、地质公园、森林公园及其外围保护地带的山体；
> 2.  城区范围内的山体；
> （三）铁路、高速公路、机场专用道路两侧可视范围内的山体；
> （四）饮用水水源保护区内的山体；
> （五）历史文化名镇、历史文化名村、地质遗迹保护区以及不可移动文物保护范围内的山体；
> （六）其他需要纳入一级保护的山体。

[第 12 条 · 第二项城区范围内的山体 · 查看 Lean 形式化](枣庄市山体保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项城区范围内的山体。位于城区范围内的山体应纳入一级保护。 -/
def meetsUrbanFirstGradeCriterion (isMountain inUrbanArea : Bool) : Bool :=
  isMountain && inUrbanArea

theorem meetsUrbanFirstGradeCriterionInSpecifiedCase : meetsUrbanFirstGradeCriterion true true = true := by decide

example : meetsUrbanFirstGradeCriterion true true = true := by decide
example : meetsUrbanFirstGradeCriterion true false = false := by decide
```

</details>

> 第十四条　山体保护范围内一级和二级保护以外的山体纳入一般保护。

[第 14 条 · 一般保护划分 · 查看 Lean 形式化](枣庄市山体保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般保护划分。保护范围内未纳入一级或二级保护的山体纳入一般保护。 -/
def belongsToGeneralProtection (withinProtectionArea firstGrade secondGrade : Bool) : Bool :=
  withinProtectionArea && !(firstGrade || secondGrade)

theorem belongsToGeneralProtectionInSpecifiedCase : belongsToGeneralProtection true false false = true := by decide

example : belongsToGeneralProtection true false false = true := by decide
example : belongsToGeneralProtection true false true = false := by decide
```

</details>

> 第十八条　一级保护山体除下列项目外，禁止其他侵占、破坏山体的行为：
> （一）重要基础设施、公共服务设施；
> （二）必要的山体景观游赏设施；
> （三）军事、保密等特殊用途设施。

[第 18 条 · 第一、二项所列项目例外 · 查看 Lean 形式化](枣庄市山体保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二项所列项目例外。重要基础设施、公共服务设施或必要山体景观游赏设施属于所选项目例外。 -/
def isCivilProjectException (importantInfrastructure publicService necessaryScenicFacility : Bool) : Bool :=
  importantInfrastructure || publicService || necessaryScenicFacility

theorem isCivilProjectExceptionInSpecifiedCase : isCivilProjectException false true false = true := by decide

example : isCivilProjectException false true false = true := by decide
example : isCivilProjectException false false false = false := by decide
```

</details>

> 第二十四条　破损山体修复治理工作实行"谁开发谁修复、谁破坏谁治理"的责任机制，坚持边开发利用、边修复治理的原则。

[第 24 条 · 开发与破坏主体的修复治理责任 · 查看 Lean 形式化](枣庄市山体保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发与破坏主体的修复治理责任。开发主体承担修复责任，破坏主体承担治理责任。 -/
inductive RestorationDuty where
  | repair | remediate
  deriving DecidableEq

def mountainRestorationDuties (developed damaged : Bool) : List RestorationDuty :=
  (if developed then [.repair] else []) ++ (if damaged then [.remediate] else [])

theorem developerAndDamagerHasBothDuties :
    mountainRestorationDuties true true = [.repair, .remediate] := by decide

example : mountainRestorationDuties true false = [.repair] := by decide
example : RestorationDuty.repair ∉ mountainRestorationDuties false true := by decide
```

</details>

### [枣庄市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第九条　公民应当遵守交通文明行为规范：
> （一）机动车、非机动车、行人应当按照交通规则通行，主动让行执行紧急任务的警车、消防车、救护车、工程救险车。停放车辆规范有序，不在禁停区域停放车辆，不占用、堵塞、封闭疏散通道、安全出口、消防通道；
> （二）驾驶机动车时，应当礼让行人，通过积水路段减速慢行，正确使用远光灯，不以手持方式使用电话，不随意变道、穿插、超车，不违规鸣笛。驾驶人和乘车人不向车外抛撒物品；
> （三）驾驶非机动车时，不多人并排行驶，不违反规定进入机动车道、人行道行驶，不违反规定载人、载物，不急转急停、超速、逆行；
> （四）行人应当在人行道内行走，不闯红灯，横穿道路时走人行横道或者行人过街设施，不跨越、倚坐道路隔离设施；
> （五）乘坐公共交通工具时，应当自觉排队，先下后上，主动为老、弱、病、残、孕等特殊乘客让座，不携带危险物品，不携带和食用散发异味的食物，不影响驾驶员安全驾驶；
> （六）出租车驾驶员停靠车辆应当规范有序，保持车内整洁卫生，不得拒载，不得随意涨价；
> （七）不在车行道内拦车、停留、乞讨或者实施散发广告、兜售物品等妨碍交通安全的行为；
> （八）法律、法规规定的其他交通文明行为规范。

[第 9 条 · 第六项出租车经营规范 · 查看 Lean 形式化](枣庄市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项出租车经营规范。出租车驾驶员不得拒载或随意涨价。 -/
def taxiServiceComplies (refusesPassenger arbitrarilyRaisesFare : Bool) : Bool :=
  !(refusesPassenger || arbitrarilyRaisesFare)

theorem taxiServiceCompliesInSpecifiedCase : taxiServiceComplies false false = true := by decide

example : taxiServiceComplies false false = true := by decide
example : taxiServiceComplies true false = false := by decide
```

</details>

> 第十条　公民应当遵守社区文明行为规范：
> （一）邻里之间团结友爱，和睦共处，互相帮助，不干扰他人正常生活，文明处理矛盾纠纷；
> （二）不高空抛物，不私接管线，不乱搭乱建，不占用公用空间、绿地，不堵塞消防通道，不堵塞他人车库、储藏室，不占用他人停车位；
> （三）不在建筑内的公用走道、楼梯间、安全出口等公共区域停放电动车或者为其充电；
> （四）装修房屋时，严格按照规定时间施工，并采取有效措施，减轻、避免噪声、粉尘对周围居民的影响；
> （五）法律、法规规定的其他社区文明行为规范。

[第 10 条 · 第四项住宅装修 · 查看 Lean 形式化](枣庄市文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项住宅装修。装修须在规定时间施工并有效减轻或避免噪声、粉尘影响。 -/
def renovationComplies (duringAllowedHours effectiveMitigation : Bool) : Bool :=
  duringAllowedHours && effectiveMitigation

theorem renovationCompliesInSpecifiedCase : renovationComplies true true = true := by decide

example : renovationComplies true true = true := by decide
example : renovationComplies true false = false := by decide
```

</details>

> 第十九条　鼓励无偿献血和自愿捐献造血干细胞、遗体及器官。

[第 19 条 · 鼓励事项的范围 · 查看 Lean 形式化](枣庄市文明行为促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励事项的范围。分别核对无偿献血及自愿捐献造血干细胞、遗体或器官。此处只判断倡导范围，不推导强制义务或实际资格。 -/
inductive CivicDonation where
  | blood | stemCells | body | organs | other

def donationEncouraged (kind : CivicDonation) (unpaid voluntary : Bool) : Bool :=
  match kind with
  | .blood => unpaid
  | .stemCells | .body | .organs => voluntary
  | .other => false

theorem donationChoice (u : Bool) : donationEncouraged .organs u false = false := rfl
example : donationEncouraged .blood true true = true := rfl
example : donationEncouraged .blood false true = false := rfl
example : donationEncouraged .body false true = true := rfl
example : donationEncouraged .other true true = false := rfl
```

</details>

### [枣庄市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863537f2dc26b4)

索引公布日 2022-12-29，施行日 2023-01-01。

> 第一条　为了加强烟花爆竹燃放管理，保障公共安全和人身、财产安全，改善环境质量，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
> 本条例适用于本市行政区域内烟花爆竹的燃放及其管理活动。

[第 1 条 · 本市行政区域内的燃放及其管理活动 · 查看 Lean 形式化](枣庄市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内的燃放及其管理活动。属地与事项同时符合时纳入适用范围。 -/
def inScope (withinCity relatedActivity : Bool) : Bool := withinCity && relatedActivity

theorem localRelevantActivity  : inScope true true = true := by rfl

example : inScope true true = true := by decide
example : inScope false true = false := by decide
```

</details>

> 第三条　市、区（市）人民政府按照以下方式划定的区域禁止燃放烟花爆竹：
> （一）市人民政府划定枣庄高新区禁止燃放烟花爆竹的区域并向社会公告；
> （二）各区（市）人民政府在各自行政区域范围内划定禁止燃放烟花爆竹的区域并向社会公告。
> 市、区（市）人民政府可以对禁止燃放烟花爆竹的区域进行调整，并向社会公告。
> 根据经济社会发展需要，可以合理扩大禁止燃放烟花爆竹的区域，逐步实现全区域禁止燃放烟花爆竹。

[第 3 条 · 禁止区域划定或调整的公告义务 · 查看 Lean 形式化](枣庄市烟花爆竹燃放管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止区域划定或调整的公告义务。政府划定新区或调整既有禁止区域均须向社会公告。 -/
def requiresNotice (designated adjusted : Bool) : Bool := designated || adjusted

theorem adjustmentRequiresNotice (designated : Bool) : requiresNotice designated true = true := by cases designated <;> rfl

example : requiresNotice true false = true := by decide
example : requiresNotice false false = false := by decide
```

</details>

> 第四条　在禁止燃放烟花爆竹的区域外，下列场所禁止燃放烟花爆竹：
> （一）机关、事业单位办公场所；
> （二）文物保护单位；
> （三）车站、机场、码头等交通枢纽以及铁路线路安全保护区；
> （四）易燃易爆物品生产、经营、储存场所；
> （五）输变电、燃气、燃油等能源设施安全保护区，军事设施保护区；
> （六）医疗机构、幼儿园、学校、养老服务机构；
> （七）山林等重点防火区，大中型水库管理区；
> （八）旅游景区、商场、图书馆、博物馆、体育场馆等人员密集场所；
> （九）法律、法规规定的其他场所。

[第 4 条 · 划定禁止区域外的图书馆 · 查看 Lean 形式化](枣庄市烟花爆竹燃放管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定禁止区域外的图书馆。图书馆为本条所列场所，即使处于划定区域之外亦适用禁止规定。 -/
def prohibitedAtSite (insideRestrictedArea isLibrary : Bool) : Bool := insideRestrictedArea || isLibrary

theorem libraryOutsideZone  : prohibitedAtSite false true = true := by rfl

example : prohibitedAtSite false true = true := by decide
example : prohibitedAtSite false false = false := by decide
```

</details>

> 第五条　下列时段内，本市全区域禁止燃放烟花爆竹：
> （一）重污染天气应急响应期间；
> （二）中考、高考期间；
> （三）市人民政府依法确定的其他禁止燃放时段。

[第 5 条 · 全市适用的禁止时段 · 查看 Lean 形式化](枣庄市烟花爆竹燃放管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全市适用的禁止时段。重污染天气应急响应、中高考或市政府依法确定的其他时段触发全市禁止规定。 -/
def citywideRestriction (pollutionResponse entranceExam otherDesignated : Bool) : Bool := pollutionResponse || entranceExam || otherDesignated

theorem examPeriodAppliesCitywide (otherDesignated : Bool) : citywideRestriction false true otherDesignated = true := by rfl

example : citywideRestriction true false false = true := by decide
example : citywideRestriction false false false = false := by decide
```

</details>

> 第六条　市、区（市）人民政府应当在禁止燃放烟花爆竹的区域和场所，组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。
> 对违法燃放烟花爆竹的行为，任何单位和个人都有权进行劝阻或者向公安等部门举报，有关部门接到举报后应当及时查处并反馈，对举报人的信息应当予以保密。

[第 6 条 · 接到举报后的处理 · 查看 Lean 形式化](枣庄市烟花爆竹燃放管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接到举报后的处理。有关部门接到举报后，应当及时查处、反馈并保密举报人信息。 -/
def reportHandled (received timelyInvestigation feedback confidential : Bool) : Bool := !received || (timelyInvestigation && feedback && confidential)

theorem missingFeedbackFails  : reportHandled true true false true = false := by rfl

example : reportHandled true true true true = true := by decide
example : reportHandled true true true false = false := by decide
```

</details>

> 第七条　在禁止燃放烟花爆竹的区域、场所和时段内，从事婚庆、宴席、殡仪等服务的经营者应当告知服务对象禁止燃放烟花爆竹的规定，并不得为其提供燃放烟花爆竹服务；对服务对象燃放烟花爆竹的行为，应当予以劝阻，对不听劝阻的应当及时向公安机关报告。

[第 7 条 · 服务经营者报告义务 · 查看 Lean 形式化](枣庄市烟花爆竹燃放管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务经营者报告义务。禁止规定适用且服务对象不听劝阻时，经营者应及时向公安机关报告。 -/
def mustReport (restrictionApplies discouragementUnheeded : Bool) : Bool := restrictionApplies && discouragementUnheeded

theorem reportAfterUnheededDiscouragement  : mustReport true true = true := by rfl

example : mustReport true true = true := by decide
example : mustReport true false = false := by decide
```

</details>

### [枣庄市环城绿道管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62)

索引公布日 2021-08-02，施行日 2021-10-01。

> 第十二条　 环城绿道及其配套设施建设主要包括以下内容：
> 1.  绿化保护带和绿化隔离带等绿色生态基底构成的绿廊系统；
> 2.  机动车道、自行车道和步行道构成的道路系统；
> 3.  停车设施、绿道与其他交通系统的接驳设施等构成的交通衔接系统；
> 4.  交通信号和绿道指示标识、解说标识、警示标识等构成的标识系统；
> 5.  驿站、管理设施、商业服务设施、安全保障设施、无障碍设施、环境卫生设施等构成的服务设施系统；
> 6.  雕塑石刻、文化墙、地面喷涂等构成的文化展示和科普教育系统；
> 7.  景观元素、观光游乐设施、健身设施等构成的游憩健身系统。

[第 12 条 · 第二项道路系统 · 查看 Lean 形式化](枣庄市环城绿道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项道路系统。道路系统由机动车道、自行车道和步行道构成。 -/
def hasListedRoadComponents (motorLane bicycleLane footpath : Bool) : Bool :=
  motorLane && bicycleLane && footpath

theorem hasListedRoadComponentsInSpecifiedCase : hasListedRoadComponents true true true = true := by decide

example : hasListedRoadComponents true true true = true := by decide
example : hasListedRoadComponents true false true = false := by decide
```

</details>

> 第十六条　 环城绿道及其控制区内禁止下列行为：
> 1.  乱丢垃圾、擅自张贴涂写刻画等破坏环城绿道环境卫生以及整体景观的；
> 2.  占道经营、打场晒粮、堆放杂物等影响环城绿道正常使用的；
> 3.  违规搭建临时或者永久设施、建筑物、构筑物，违规建坟立碑的；
> （四）损坏花草树木、盗伐林木、滥伐林木的；
> （五）破坏环城绿道配套设施的；
> （六）擅自野外用火的；
> （七）法律、法规禁止的其他行为。

[第 16 条 · 第二项影响绿道正常使用的行为 · 查看 Lean 形式化](枣庄市环城绿道管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项影响绿道正常使用的行为。在绿道及其控制区内，占道经营、打场晒粮、堆放杂物等影响正常使用的行为属于禁止情形。 -/
def obstructiveGreenwayUseProhibited (inGreenwayOrControlArea impairsNormalUse streetTrading grainDrying storage : Bool) : Bool :=
  inGreenwayOrControlArea && impairsNormalUse && (streetTrading || grainDrying || storage)

theorem obstructiveGreenwayUseProhibitedInSpecifiedCase : obstructiveGreenwayUseProhibited true true false false true = true := by decide

example : obstructiveGreenwayUseProhibited true true false false true = true := by decide
example : obstructiveGreenwayUseProhibited true false false false true = false := by decide
```

</details>

### [枣庄市石榴产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a)

索引公布日 2024-09-27，施行日 2024-12-01。

> 第九条　鼓励按照鲜食、加工、观赏等方向开展多样化特色化育种，满足不同产业配套需求。
> 鼓励应用新技术培育早熟、抗寒、软籽、耐储、抗病虫害、裂果率低的优质品种，提升石榴产量和品质。

[第 9 条 · 首款列举的育种方向 · 查看 Lean 形式化](枣庄市石榴产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款列举的育种方向。鲜食、加工、观赏均属明确鼓励的方向。 -/
def isNamedBreedingPurpose (freshMarket processing ornamental : Bool) : Bool :=
  freshMarket || processing || ornamental

theorem isNamedBreedingPurposeInSpecifiedCase : isNamedBreedingPurpose false false true = true := by decide

example : isNamedBreedingPurpose false false true = true := by decide
example : isNamedBreedingPurpose false false false = false := by decide
```

</details>

> 第十一条　升级石榴种植管理模式，推行标准化种植，推动石榴精品种植示范园建设，提升绿色生产能力，促进石榴种植规模化、标准化、精品化。

[第 11 条 · 种植管理提升举措 · 查看 Lean 形式化](枣庄市石榴产业发展促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种植管理提升举措。标准化种植与精品种植示范园建设是明确推进的举措。 -/
def isNamedCultivationInitiative (standardizedCultivation premiumDemonstrationGarden : Bool) : Bool :=
  standardizedCultivation || premiumDemonstrationGarden

theorem isNamedCultivationInitiativeInSpecifiedCase : isNamedCultivationInitiative false true = true := by decide

example : isNamedCultivationInitiative false true = true := by decide
example : isNamedCultivationInitiative false false = false := by decide
```

</details>

> 第二十六条　石榴生产经营主体在生产经营过程中应当科学合理使用农药、肥料等农业投入品，不得使用国家禁止使用的农业投入品以及其他有毒有害物质，不得超范围、超剂量使用农业投入品危及石榴质量安全。
> 支持推广测土配方施肥、增施有机肥、病虫害绿色防控等技术，防止影响石榴品质和污染环境。

[第 26 条 · 农业投入品禁用规定 · 查看 Lean 形式化](枣庄市石榴产业发展促进条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业投入品禁用规定。生产经营中禁用国家禁用农业投入品及其他有毒有害物质。 -/
def triggersInputProhibition (prohibitedInput otherToxicMaterial : Bool) : Bool :=
  prohibitedInput || otherToxicMaterial

theorem triggersInputProhibitionInSpecifiedCase : triggersInputProhibition true false = true := by decide

example : triggersInputProhibition true false = true := by decide
example : triggersInputProhibition false false = false := by decide
```

</details>

> 第三十八条　挖掘“峄城石榴种植系统”作为中国重要农业文化遗产的经济、社会、文化、生态、科技价值，加强系统性保护和活态传承，促进农文旅融合发展。

[第 38 条 · 峄城石榴种植系统的遗产保护 · 查看 Lean 形式化](枣庄市石榴产业发展促进条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 峄城石榴种植系统的遗产保护。本条将系统性保护与活态传承并列为加强事项。 -/
def coversHeritageSafeguards (systematicProtection livingTransmission : Bool) : Bool :=
  systematicProtection && livingTransmission

theorem coversHeritageSafeguardsInSpecifiedCase : coversHeritageSafeguards true true = true := by decide

example : coversHeritageSafeguards true true = true := by decide
example : coversHeritageSafeguards true false = false := by decide
```

</details>

> 第五十七条　违反本条例规定，石榴生产经营主体在生产经营过程中使用国家禁止使用的农业投入品以及其他有毒有害物质的，依照《中华人民共和国农产品质量安全法》的有关规定处罚。

[第 57 条 · 违法用料处罚转介 · 查看 Lean 形式化](枣庄市石榴产业发展促进条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法用料处罚转介。石榴生产经营主体在生产经营中使用禁用投入品或其他有毒有害物质，依照农产品质量安全法有关规定处罚。 -/
def refersToAgriculturalQualitySafetyLaw (operator inProductionOrOperation prohibitedInput otherToxicMaterial : Bool) : Bool :=
  operator && inProductionOrOperation && (prohibitedInput || otherToxicMaterial)

theorem refersToAgriculturalQualitySafetyLawInSpecifiedCase : refersToAgriculturalQualitySafetyLaw true true true false = true := by decide

example : refersToAgriculturalQualitySafetyLaw true true true false = true := by decide
example : refersToAgriculturalQualitySafetyLaw true false true false = false := by decide
```

</details>

### [枣庄市网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270)

索引公布日 2022-12-25，施行日 2023-03-01。

> 第三条　本条例所称网格，是指在城乡社区、行政村以及其他特定空间区划之内划分的基层综合服务管理单元。
> 本条例所称网格化服务管理，是指以网格为基本服务管理单元，以网格化信息平台为支撑，整合基层服务管理资源，组织实施的基础信息采集、社情民意收集、法律政策宣传、民生事项服务、矛盾纠纷排查化解、安全隐患排查、社会治安防控等活动。

[第 3 条 · 网格化服务管理的单元和平台 · 查看 Lean 形式化](枣庄市网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化服务管理的单元和平台。网格化服务管理以网格为基本单元，以网格化信息平台为支撑。 -/
def hasGridAndPlatform (gridAsUnit platformSupport : Bool) : Bool := gridAsUnit && platformSupport

theorem platformSupportRequired  : hasGridAndPlatform true false = false := by rfl

example : hasGridAndPlatform true true = true := by decide
example : hasGridAndPlatform false true = false := by decide
```

</details>

> 第十五条　网格化服务管理工作主要包括下列内容：
> （一）基础信息采集。依法采集、登记、核实网格内的实有人口、房屋、单位和标准地址等基础数据、动态信息；
> （二）社情民意收集。收集村民、居民的意见、建议和要求，及时上报影响社会稳定的事件信息；
> （三）法律政策宣传。宣传劳动就业、社会保障、教育医疗、治安管理、婚姻家庭等方面的法律、法规和国家方针政策；
> （四）民生事项服务。协助办理公共事务、开展公益活动，为老弱病残、留守儿童等弱势群体以及特殊人群提供服务；
> （五）矛盾纠纷排查化解。排查上报网格内各类矛盾纠纷隐患，协助有关部门、单位做好化解处置工作；
> （六）安全隐患排查。走访巡查网格内居民和重点单位、重点场所，及时报告公共安全、卫生健康、城市管理和环境保护等领域的问题隐患；
> （七）社会治安防控。协助做好网格内流动人口和出租房屋服务管理等工作，指导群众落实治安防范措施；
> （八）其他事项。

[第 15 条 · 社情民意收集 · 查看 Lean 形式化](枣庄市网格化服务管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社情民意收集。收集居民和村民的意见、建议和要求属于网格化服务管理事项。 -/
def collectsPublicViews (villager resident opinion suggestion request : Bool) : Bool := (villager || resident) && (opinion || suggestion || request)

theorem villagerSuggestionIncluded  : collectsPublicViews true false false true false = true := by rfl

example : collectsPublicViews false true false false true = true := by decide
example : collectsPublicViews true false false false false = false := by decide
```

</details>

### [枣庄市锂电产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786)

索引公布日 2023-07-27，施行日 2023-10-01。

> 第九条　市人民政府设立由高等院校、科研机构、企业、行业协会和有关方面专家组成的锂电产业发展战略咨询专家委员会，为锂电产业发展规划编制、政策措施制定、关键技术攻关、重大项目推进等提供咨询意见。

[第 9 条 · 战略咨询专家委员会的组成 · 查看 Lean 形式化](枣庄市锂电产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 战略咨询专家委员会的组成。市人民政府设立由高等院校、科研机构、企业、行业协会和有关方面专家组成的委员会 -/
def committeeComposition (universities researchInstitutes enterprises industryAssociations
    relevantExperts : Bool) : Bool :=
  universities && researchInstitutes && enterprises && industryAssociations && relevantExperts

theorem committeeRequiresIndustryAssociation (universities researchInstitutes enterprises
    relevantExperts : Bool) :
    committeeComposition universities researchInstitutes enterprises false relevantExperts =
      false := by
  simp [committeeComposition]

example : committeeComposition true true true true true = true := by decide
example : committeeComposition true false true true true = false := by decide
```

</details>

> 第十八条　依托山东省锂电产业创新创业共同体平台开展产业共性技术攻关，系统推进成果转化、企业孵化、上市培育、公共平台搭建、人才引进培养等核心任务。

[第 18 条 · 共性技术攻关的平台依托及条文明列的核心任务 · 查看 Lean 形式化](枣庄市锂电产业发展促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共性技术攻关的平台依托及条文明列的核心任务。依托山东省锂电产业创新创业共同体平台开展产业共性技术攻关，并系统推进条文明列的六类核心任务。 -/
structure IndustryProgram where
  sharedTechnologyResearchOnConsortiumPlatform : Bool
  resultsCommercialization : Bool
  enterpriseIncubation : Bool
  listingPreparation : Bool
  publicPlatformDevelopment : Bool
  talentRecruitmentAndTraining : Bool

def coreTasksAdvanced (program : IndustryProgram) : Bool :=
  program.resultsCommercialization && program.enterpriseIncubation &&
    program.listingPreparation && program.publicPlatformDevelopment &&
    program.talentRecruitmentAndTraining

def implementsArticle18 (program : IndustryProgram) : Bool :=
  program.sharedTechnologyResearchOnConsortiumPlatform && coreTasksAdvanced program

theorem sharedTechnologyWorkAndCoreTasks (program : IndustryProgram) :
    implementsArticle18 program = true ↔
      program.sharedTechnologyResearchOnConsortiumPlatform = true ∧ coreTasksAdvanced program = true := by
  simp [implementsArticle18]

example : implementsArticle18 ⟨true, true, true, true, true, true⟩ = true := by decide
example : implementsArticle18 ⟨false, true, true, true, true, true⟩ = false := by decide
example : implementsArticle18 ⟨true, true, true, true, false, true⟩ = false := by decide
```

</details>

> 第三十条　对锂电产业在新增建设用地规划空间和计划指标配比上给予支持，保障锂电产业发展合理用地需求。采取弹性年期出让、先租后让、租让结合、长期租赁等多种灵活供地方式，做好锂电产业土地供应工作。

[第 30 条 · 新增建设用地支持 · 查看 Lean 形式化](枣庄市锂电产业发展促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增建设用地支持。对锂电产业在规划空间和计划指标配比两个方面给予支持 -/
def landSupport (planningSpace planAllocation : Bool) : Bool :=
  planningSpace && planAllocation

theorem landSupportRequiresAllocation (planningSpace : Bool) :
    landSupport planningSpace false = false := by
  simp [landSupport]

example : landSupport true true = true := by decide
example : landSupport true false = false := by decide
```

</details>

### [枣庄市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a)

索引公布日 2018-12-04，施行日 2019-03-01。

> 第二十三条　饮用水水源保护实行政府行政首长负责制和饮用水安全责任追究制。

[第 23 条 · 饮用水水源保护责任制度 · 查看 Lean 形式化](枣庄市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护责任制度。同时实行政府行政首长负责制和饮用水安全责任追究制 -/
def waterSourceAccountabilityMet (chiefResponsibility waterSafetyAccountability : Bool) : Bool :=
  chiefResponsibility && waterSafetyAccountability

theorem chiefAccountabilityAloneInsufficient :
    waterSourceAccountabilityMet true false = false := by decide

example : waterSourceAccountabilityMet true true = true := by decide
example : waterSourceAccountabilityMet false true = false := by decide
```

</details>

> 第三十一条　公安机关应当在饮用水水源保护区内划定危险化学品运输车辆限制通行的区域，会同住房城乡建设、交通运输等部门科学设置限行和限速标志；加强对饮用水水源保护区内危险化学品、危险废物等运输车辆的道路交通安全管理工作。

[第 31 条 · 饮用水水源保护区的道路交通管理职责 · 查看 Lean 形式化](枣庄市饮用水水源保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护区的道路交通管理职责。公安机关负责划定限制通行区域并加强危险品运输车辆道路交通安全管理，同时会同有关部门设置限行标志和限速标志 -/
def protectedZoneTrafficDutiesMet
    (areaDesignated restrictionSignsSetJointly speedSignsSetJointly safetyManagementStrengthened :
      Bool) : Bool :=
  areaDesignated && restrictionSignsSetJointly && speedSignsSetJointly &&
    safetyManagementStrengthened

theorem speedSignCoordinationRequired :
    protectedZoneTrafficDutiesMet true true false true = false := by decide

example : protectedZoneTrafficDutiesMet true true true true = true := by decide
example : protectedZoneTrafficDutiesMet false true true true = false := by decide
```

</details>

> 第三十二条　交通运输部门对穿越饮用水水源保护区内的公路、桥梁以及其他可能威胁饮用水水源安全的交通设施，应当监督建设单位或者管理单位设置独立的污染物收集、排放、处理系统或者隔离防护设施。

[第 32 条 · 穿越饮用水水源保护区交通设施的监督 · 查看 Lean 形式化](枣庄市饮用水水源保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 穿越饮用水水源保护区交通设施的监督。区内穿越公路、桥梁和其他可能威胁水源安全的交通设施属于监督对象，交通运输部门监督建设单位或管理单位设置独立污染物收集排放处理系统或隔离防护设施 -/
inductive TransportFacility where
  | highway | bridge | other

def waterProtectionOversightRequired
    (facility : TransportFacility) (crossesZone threatensWaterSource : Bool) : Bool :=
  crossesZone && (match facility with
    | .highway | .bridge => true
    | .other => threatensWaterSource)

def waterProtectionOversightMet
    (facility : TransportFacility)
    (crossesZone threatensWaterSource constructionUnitSupervised managementUnitSupervised
      independentCollectionDischargeTreatment isolationProtection : Bool) : Bool :=
  !waterProtectionOversightRequired facility crossesZone threatensWaterSource ||
    ((constructionUnitSupervised || managementUnitSupervised) &&
      (independentCollectionDischargeTreatment || isolationProtection))

theorem crossingBridgeMayUseIsolation :
    waterProtectionOversightRequired .bridge true false = true ∧
      waterProtectionOversightMet .bridge true false false true false true = true := by decide

example : waterProtectionOversightMet .highway true false true false true false = true := by decide
example : waterProtectionOversightMet .other true true true false false false = false := by decide
```

</details>

> 第四十五条　枣庄高新区管委会参照区（市）人民政府做好辖区内饮用水水源保护工作。

[第 45 条 · 枣庄高新区管委会辖区责任 · 查看 Lean 形式化](枣庄市饮用水水源保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 枣庄高新区管委会辖区责任。枣庄高新区管委会参照区（市）人民政府开展本辖区的饮用水水源保护 -/
inductive ReferenceProtectionRole where
  | highTechZoneCommittee | districtOrCityGovernment | other

def analogousProtectionDutyApplies (role : ReferenceProtectionRole) (withinJurisdiction : Bool) :
    Bool :=
  match role with
  | .highTechZoneCommittee => withinJurisdiction
  | .districtOrCityGovernment | .other => false

theorem highTechZoneDutyLimitedToJurisdiction (withinJurisdiction : Bool) :
    analogousProtectionDutyApplies .highTechZoneCommittee withinJurisdiction = true ↔
      withinJurisdiction = true := by
  cases withinJurisdiction <;> decide

example : analogousProtectionDutyApplies .highTechZoneCommittee true = true := by decide
example : analogousProtectionDutyApplies .highTechZoneCommittee false = false := by decide
```

</details>

### [枣庄市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2)

索引公布日 2026-07-27。

> 第四十七条　本条例自2026年10月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [枣庄市中小学校幼儿园周边环境管理条例](原文/枣庄市中小学校幼儿园周边环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [6](枣庄市中小学校幼儿园周边环境管理条例.lean#L70) · [第 7 条 · 村居委员会职责](条文补录701.lean#L14) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 权利和义务分句分别核对](条文补录10301.lean#L12) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L24) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L28) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 18 条 · 适用语境与履行义务](条文补录14205.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L32) · [20](枣庄市中小学校幼儿园周边环境管理条例.lean#L11) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [23](枣庄市中小学校幼儿园周边环境管理条例.lean#L26) · [第 24 条 · 分项义务](条文补录301.lean#L31) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 27 条 · 地方分句所列主体与事项类别](条文补录31001.lean#L8) · [第 28 条 · 标准规范核对](条文补录1401.lean#L13) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 30 条 · 分句条件义务](条文补录601.lean#L14) · [31](枣庄市中小学校幼儿园周边环境管理条例.lean#L43) · [第 32 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 33 条 · 周期办理](条文补录1201.lean#L26) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 35 条 · 分句条件义务](条文补录601.lean#L27) · [第 36 条 · 标准规范核对](条文补录1401.lean#L26) · [第 37 条 · 条件义务](条文补录401.lean#L28) · [第 38 条 · 责任转致核对](条文补录3301.lean#L12) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L14) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 42 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 43 条 · 何时开始施行](条文补录001.lean#L27) |
| [枣庄市企业技术改造促进条例](原文/枣庄市企业技术改造促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L50) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [6](枣庄市企业技术改造促进条例.lean#L11) · [第 7 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L43) · [10](枣庄市企业技术改造促进条例.lean#L33) · [第 11 条 · 支持职责核对](条文补录2801.lean#L26) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [13](枣庄市企业技术改造促进条例.lean#L45) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 15 条 · 并列四项任务](条文补录1101.lean#L13) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [18](枣庄市企业技术改造促进条例.lean#L57) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 义务](行为规范001.lean#L47) · [第 21 条 · 并列三项任务](条文补录1101.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L55) · [第 25 条 · 义务](行为规范001.lean#L59) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [27](枣庄市企业技术改造促进条例.lean#L69) · [第 28 条 · 如实提供](条文补录1201.lean#L39) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 32 条 · 义务](行为规范001.lean#L63) · [第 33 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 34 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 35 条 · 责任转致核对](条文补录3301.lean#L26) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 38 条 · 何时开始施行](条文补录001.lean#L40) |
| [枣庄市优化营商环境条例](原文/枣庄市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 期限余量](数值规则.lean#L24) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 11 条 · 可选办理依据核对](条文补录6301.lean#L10) · [12](枣庄市优化营商环境条例.lean#L11) · [第 13 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 义务](行为规范001.lean#L70) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 17 条 · 社会公开](条文补录1201.lean#L52) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 20 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [21](枣庄市优化营商环境条例.lean#L67) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [25](枣庄市优化营商环境条例.lean#L27) · [第 26 条 · 并列三项任务](条文补录1101.lean#L39) · [第 27 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 29 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 义务](行为规范001.lean#L74) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 32 条 · 推进职责核对](条文补录2801.lean#L65) · [第 33 条 · 义务](行为规范001.lean#L78) · [第 34 条 · 层级履行核对](条文补录4701.lean#L43) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 37 条 · 分句条件义务](条文补录601.lean#L40) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 39 条 · 规定要求核对](条文补录1401.lean#L39) · [40](枣庄市优化营商环境条例.lean#L42) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 42 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 44 条 · 条件义务](条文补录401.lean#L54) · [第 45 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 46 条 · 阶段义务](条文补录501.lean#L15) · [第 47 条 · 义务](行为规范001.lean#L82) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 49 条 · 适用语境与履行义务](条文补录14205.lean#L28) · [第 50 条 · 并列两项任务](条文补录1101.lean#L52) · [第 51 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 53 条 · 责任转致核对](条文补录3301.lean#L40) · [第 54 条 · 任一情形](条文补录001.lean#L53) · [第 55 条 · 何时开始施行](条文补录14202.lean#L14) |
| [枣庄市停车管理条例](原文/枣庄市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L112) · [第 8 条 · 义务](行为规范001.lean#L116) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 11 条 · 鼓励事项](条文补录1501.lean#L40) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [第 14 条 · 及时办理](条文补录1201.lean#L78) · [第 15 条 · 分项义务](条文补录301.lean#L124) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 19 条 · 义务](行为规范001.lean#L120) · [第 20 条 · 义务](行为规范001.lean#L124) · [第 21 条 · 义务](行为规范001.lean#L128) · [第 22 条 · 鼓励事项](条文补录1501.lean#L54) · [第 23 条 · 分句条件义务](条文补录601.lean#L53) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L26) · [25](枣庄市停车管理条例.lean#L11) · [第 26 条 · 期限余量](数值规则.lean#L50) · [第 27 条 · 分句条件义务](条文补录601.lean#L66) · [第 28 条 · 数量上限](条文补录101.lean#L13) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 30 条 · 禁止行为](条文补录001.lean#L161) · [第 31 条 · 禁止](行为规范001.lean#L132) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 34 条 · 提前量](条文补录101.lean#L32) · [第 35 条 · 责任转致核对](条文补录3301.lean#L68) · [第 36 条 · 罚款区间](条文补录001.lean#L178) · [第 37 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 40 条 · 何时开始施行](条文补录001.lean#L191) |
| [枣庄市制定地方性法规条例](原文/枣庄市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 5 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L194) · [第 9 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 14 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L104) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 20 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 23 条 · 过半数](条文补录101.lean#L57) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 条件义务](条文补录401.lean#L93) · [第 26 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 30 条 · 派员职责核对](条文补录2801.lean#L117) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 34 条 · 阶段义务](条文补录501.lean#L54) · [第 35 条 · 报告报送要求](条文补录2401.lean#L11) · [36](枣庄市制定地方性法规条例.lean#L13) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 40 条 · 过半数](条文补录101.lean#L70) · [第 41 条 · 可选决策程序](条文补录3101.lean#L82) · [第 42 条 · 可选办理方式](条文补录3101.lean#L96) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 45 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 47 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 48 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 50 条 · 决定审批主体](条文补录2201.lean#L38) · [第 51 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 52 条 · 过半数](条文补录101.lean#L85) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 54 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 55 条 · 办理程度核对](条文补录2501.lean#L65) · [第 56 条 · 行动时效性核对](条文补录2501.lean#L78) · [第 57 条 · 主体许可行为](条文补录901.lean#L12) · [第 58 条 · 并列行为核对](条文补录2301.lean#L12) · [第 59 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 60 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 61 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 62 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 63 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 64 条 · 条件义务](条文补录401.lean#L119) · [第 65 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 66 条 · 主体许可行为](条文补录901.lean#L25) · [第 67 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 68 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 69 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 70 条 · 何时开始施行](条文补录14202.lean#L28) |
| [枣庄市古树名木保护条例](原文/枣庄市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L161) · [3](枣庄市古树名木保护条例.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L88) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列两项任务](条文补录1101.lean#L130) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L201) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 10 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [12](枣庄市古树名木保护条例.lean#L23) · [13](枣庄市古树名木保护条例.lean#L42) · [第 14 条 · 鼓励事项](条文补录1501.lean#L68) · [第 15 条 · 义务](行为规范001.lean#L205) · [16](枣庄市古树名木保护条例.lean#L58) · [第 17 条 · 禁止行为](条文补录001.lean#L262) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 20 条 · 工作日数余量](条文补录001.lean#L279) · [第 21 条 · 责任转致核对](条文补录3301.lean#L96) · [第 22 条 · 罚款区间](条文补录001.lean#L293) · [第 23 条 · 罚款区间](数值规则.lean#L82) · [第 24 条 · 罚款区间](条文补录001.lean#L306) · [第 25 条 · 列举行为处分核对](条文补录3401.lean#L26) · [26](枣庄市古树名木保护条例.lean#L74) · [第 27 条 · 何时开始施行](条文补录001.lean#L323) |
| [枣庄市城市绿化条例](原文/枣庄市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 并列义务](条文补录401.lean#L145) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L219) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 10 条 · 条件义务](条文补录401.lean#L158) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 13 条 · 比例上限](条文补录101.lean#L98) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 16 条 · 义务](行为规范001.lean#L223) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 18 条 · 工作日数余量](条文补录001.lean#L349) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 21 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 22 条 · 比例下限](条文补录101.lean#L122) · [23](枣庄市城市绿化条例.lean#L11) · [24](枣庄市城市绿化条例.lean#L29) · [第 25 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 27 条 · 禁止](行为规范001.lean#L227) · [第 28 条 · 阶段义务](条文补录501.lean#L93) · [第 29 条 · 禁止行为](条文补录001.lean#L363) · [第 30 条 · 条件义务](条文补录401.lean#L171) · [第 31 条 · 禁止](行为规范001.lean#L231) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [33](枣庄市城市绿化条例.lean#L47) · [第 34 条 · 义务](行为规范001.lean#L235) · [第 35 条 · 责任转致核对](条文补录3301.lean#L124) · [第 36 条 · 罚款区间](条文补录001.lean#L385) · [第 37 条 · 责令事项及前提核对](条文补录14201.lean#L11) · [第 38 条 · 罚款区间](数值规则.lean#L95) · [第 39 条 · 罚款区间](条文补录001.lean#L398) · [第 40 条 · 罚款区间](条文补录001.lean#L411) · [第 41 条 · 罚款区间](条文补录001.lean#L427) · [第 42 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 46 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 47 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 48 条 · 何时开始施行](条文补录001.lean#L440) |
| [枣庄市山体保护条例](原文/枣庄市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 7 条 · 加强工作](条文补录1701.lean#L103) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 义务](行为规范001.lean#L265) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [11](枣庄市山体保护条例.lean#L11) · [12](枣庄市山体保护条例.lean#L28) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L46) · [14](枣庄市山体保护条例.lean#L47) · [第 15 条 · 任一情形](条文补录001.lean#L453) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [18](枣庄市山体保护条例.lean#L60) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 21 条 · 主体许可行为](条文补录901.lean#L51) · [第 22 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 23 条 · 条件义务](条文补录401.lean#L184) · [24](枣庄市山体保护条例.lean#L76) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 26 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 27 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 28 条 · 所列节点之后的承办核对](条文补录10601.lean#L46) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 33 条 · 直接负责事项](条文补录801.lean#L146) · [第 34 条 · 直接负责事项](条文补录801.lean#L161) · [第 35 条 · 直接负责事项](条文补录801.lean#L176) · [第 36 条 · 直接负责事项](条文补录801.lean#L191) · [第 37 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 38 条 · 直接负责事项](条文补录801.lean#L206) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 41 条 · 义务](行为规范001.lean#L269) · [第 42 条 · 主体许可行为](条文补录901.lean#L64) · [第 43 条 · 责任转致核对](条文补录3301.lean#L138) · [第 44 条 · 罚款区间](数值规则.lean#L108) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 47 条 · 何时开始施行](条文补录001.lean#L471) |
| [枣庄市文明行为促进条例](原文/枣庄市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L226) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [9](枣庄市文明行为促进条例.lean#L11) · [10](枣庄市文明行为促进条例.lean#L32) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L113) · [第 16 条 · 列举前两项分别核对](条文补录6101.lean#L130) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L307) · [19](枣庄市文明行为促进条例.lean#L50) · [第 20 条 · 并列两项任务](条文补录1101.lean#L195) · [第 21 条 · 会同办理](条文补录1201.lean#L156) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 24 条 · 加强工作](条文补录1701.lean#L116) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 26 条 · 加强工作](条文补录1701.lean#L129) · [第 27 条 · 推进职责核对](条文补录2801.lean#L156) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 30 条 · 鼓励事项](条文补录1501.lean#L138) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 33 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 34 条 · 主体权利行使](条文补录901.lean#L77) · [第 35 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 36 条 · 罚款区间](条文补录001.lean#L484) · [第 37 条 · 罚款区间](条文补录001.lean#L497) · [第 38 条 · 罚款上限](条文补录101.lean#L148) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 40 条 · 罚款区间](条文补录001.lean#L510) · [第 41 条 · 罚款区间](数值规则.lean#L121) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 44 条 · 何时开始施行](条文补录14401.lean#L14) |
| [枣庄市烟花爆竹燃放管理条例](原文/枣庄市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863537f2dc26b4) | 10 | [1](枣庄市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 直接负责事项](条文补录801.lean#L236) · [3](枣庄市烟花爆竹燃放管理条例.lean#L24) · [4](枣庄市烟花爆竹燃放管理条例.lean#L40) · [5](枣庄市烟花爆竹燃放管理条例.lean#L61) · [6](枣庄市烟花爆竹燃放管理条例.lean#L76) · [7](枣庄市烟花爆竹燃放管理条例.lean#L89) · [第 8 条 · 分项禁止](条文补录301.lean#L242) · [第 9 条 · 罚款区间](数值规则.lean#L134) · [第 10 条 · 何时开始施行](条文补录001.lean#L523) |
| [枣庄市环城绿道管理条例](原文/枣庄市环城绿道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 释义及其明列示例核对](条文补录9201.lean#L56) · [第 5 条 · 并列原则核对](条文补录1401.lean#L104) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 办理管理主体](条文补录2201.lean#L51) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 并列行为核对](条文补录2301.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L327) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L131) · [12](枣庄市环城绿道管理条例.lean#L11) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L208) · [16](枣庄市环城绿道管理条例.lean#L31) · [第 17 条 · 禁止](行为规范001.lean#L331) · [第 18 条 · 禁止](行为规范001.lean#L335) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 20 条 · 条件许可行为](条文补录901.lean#L90) · [第 21 条 · 免费办理](条文补录1201.lean#L221) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 23 条 · 罚款区间](数值规则.lean#L160) · [第 24 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 25 条 · 责任转致核对](条文补录3301.lean#L166) · [第 26 条 · 何时开始施行](条文补录001.lean#L582) |
| [枣庄市石榴产业发展促进条例](原文/枣庄市石榴产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L412) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 4 条 · 义务](行为规范001.lean#L377) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 义务](行为规范001.lean#L381) · [第 7 条 · 义务](行为规范001.lean#L385) · [第 8 条 · 义务](行为规范001.lean#L389) · [9](枣庄市石榴产业发展促进条例.lean#L11) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [11](枣庄市石榴产业发展促进条例.lean#L25) · [第 12 条 · 鼓励事项](条文补录1501.lean#L180) · [第 13 条 · 普遍禁止](条文补录701.lean#L66) · [第 14 条 · 义务](行为规范001.lean#L393) · [第 15 条 · 并列义务](条文补录401.lean#L223) · [第 16 条 · 义务](行为规范001.lean#L397) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 18 条 · 义务](行为规范001.lean#L401) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 22 条 · 义务](行为规范001.lean#L405) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 25 条 · 并列三项任务](条文补录1101.lean#L260) · [26](枣庄市石榴产业发展促进条例.lean#L38) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 28 条 · 周期办理](条文补录1201.lean#L273) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 30 条 · 办理程度核对](条文补录2501.lean#L143) · [第 31 条 · 并列三项任务](条文补录1101.lean#L273) · [第 32 条 · 支持职责核对](条文补录2801.lean#L169) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 35 条 · 鼓励事项](条文补录1501.lean#L194) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L433) · [38](枣庄市石榴产业发展促进条例.lean#L52) · [第 39 条 · 并列义务](条文补录401.lean#L236) · [第 40 条 · 并列五项任务](条文补录1101.lean#L286) · [第 41 条 · 鼓励事项](条文补录1501.lean#L208) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 43 条 · 并列三项任务](条文补录1101.lean#L299) · [第 44 条 · 加强工作](条文补录1701.lean#L168) · [第 45 条 · 政策表述与资格](条文补录1901.lean#L447) · [第 46 条 · 义务](行为规范001.lean#L409) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 48 条 · 义务](行为规范001.lean#L413) · [第 49 条 · 并列三项任务](条文补录1101.lean#L312) · [第 50 条 · 并列五项任务](条文补录1101.lean#L325) · [第 51 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 52 条 · 并列四项任务](条文补录1101.lean#L338) · [第 53 条 · 义务](行为规范001.lean#L417) · [第 54 条 · 责任转致核对](条文补录3301.lean#L194) · [第 55 条 · 责令事项核对](条文补录2601.lean#L12) · [第 56 条 · 罚款区间](数值规则.lean#L186) · [57](枣庄市石榴产业发展促进条例.lean#L65) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 59 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 60 条 · 何时开始施行](条文补录001.lean#L799) |
| [枣庄市网格化服务管理条例](原文/枣庄市网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L428) · [3](枣庄市网格化服务管理条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 职责分工事项](条文补录801.lean#L296) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 7 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L222) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 12 条 · 普遍禁止](条文补录701.lean#L79) · [第 13 条 · 禁止行为](条文补录001.lean#L812) · [第 14 条 · 条件义务](条文补录401.lean#L249) · [15](枣庄市网格化服务管理条例.lean#L24) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L424) · [第 19 条 · 并列义务](条文补录401.lean#L262) · [第 20 条 · 义务](行为规范001.lean#L428) · [第 21 条 · 义务](行为规范001.lean#L432) · [第 22 条 · 义务](行为规范001.lean#L436) · [第 23 条 · 义务](行为规范001.lean#L440) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 26 条 · 何时开始施行](条文补录001.lean#L830) |
| [枣庄市锂电产业发展促进条例](原文/枣庄市锂电产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L444) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L182) · [第 6 条 · 义务](行为规范001.lean#L447) · [第 7 条 · 义务](行为规范001.lean#L451) · [第 8 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [9](枣庄市锂电产业发展促进条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L455) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 12 条 · 并列两项任务](条文补录1101.lean#L351) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 14 条 · 鼓励事项](条文补录1501.lean#L236) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 16 条 · 义务](行为规范001.lean#L459) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L517) · [18](枣庄市锂电产业发展促进条例.lean#L54) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 24 条 · 层级履行核对](条文补录4701.lean#L133) · [第 25 条 · 义务](行为规范001.lean#L463) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 27 条 · 制定文件](条文补录1601.lean#L233) · [第 28 条 · 义务](行为规范001.lean#L467) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [30](枣庄市锂电产业发展促进条例.lean#L29) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 32 条 · 义务](行为规范001.lean#L471) · [第 33 条 · 鼓励事项](条文补录1501.lean#L250) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 35 条 · 并列行为核对](条文补录2301.lean#L54) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 39 条 · 期限余量](数值规则.lean#L199) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 41 条 · 义务](行为规范001.lean#L475) · [第 42 条 · 何时开始施行](条文补录001.lean#L843) |
| [枣庄市饮用水水源保护条例](原文/枣庄市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 层级职责核对](条文补录4701.lean#L148) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 层级履行核对](条文补录4701.lean#L163) · [第 7 条 · 并列义务](条文补录401.lean#L275) · [第 8 条 · 制定编制主体](条文补录2201.lean#L64) · [第 9 条 · 并列三项任务](条文补录1101.lean#L364) · [第 10 条 · 并列义务](条文补录401.lean#L288) · [第 11 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 15 条 · 义务](行为规范001.lean#L482) · [第 16 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 17 条 · 完整前件与应办分支](条文补录15001.lean#L11) · [第 18 条 · 按项核对明列禁止](条文补录9301.lean#L80) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 22 条 · 义务](行为规范001.lean#L486) · [23](枣庄市饮用水水源保护条例.lean#L11) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 25 条 · 并列三项任务](条文补录1101.lean#L377) · [第 26 条 · 分项义务](条文补录301.lean#L461) · [第 27 条 · 分项义务](条文补录301.lean#L479) · [第 28 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 29 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [31](枣庄市饮用水水源保护条例.lean#L25) · [32](枣庄市饮用水水源保护条例.lean#L42) · [第 33 条 · 加强工作](条文补录1701.lean#L194) · [第 34 条 · 组织活动](条文补录1701.lean#L207) · [第 35 条 · 及时办理](条文补录1201.lean#L286) · [第 36 条 · 义务](行为规范001.lean#L490) · [第 37 条 · 依规办理核对](条文补录3801.lean#L110) · [第 38 条 · 并列三项任务](条文补录1101.lean#L390) · [第 39 条 · 主体许可行为](条文补录901.lean#L103) · [第 40 条 · 责任转致核对](条文补录3301.lean#L208) · [第 41 条 · 罚款区间](数值规则.lean#L213) · [第 42 条 · 任一情形](条文补录001.lean#L856) · [第 43 条 · 罚款上限](条文补录101.lean#L193) · [第 44 条 · 列举行为处分核对](条文补录3401.lean#L68) · [45](枣庄市饮用水水源保护条例.lean#L71) · [第 46 条 · 何时开始施行](条文补录001.lean#L871) |
| [枣庄市传统村落保护条例](原文/枣庄市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L83) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 分项义务](条文补录301.lean#L101) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 8 条 · 并列两项任务](条文补录1101.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L89) · [第 10 条 · 必经手续要求](条文补录3501.lean#L13) · [第 11 条 · 日数余量](条文补录001.lean#L70) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 13 条 · 任一情形](条文补录001.lean#L85) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 17 条 · 义务](行为规范001.lean#L93) · [第 18 条 · 义务](行为规范001.lean#L97) · [第 19 条 · 可选行为记录](条文补录9901.lean#L12) · [第 20 条 · 禁止行为](条文补录001.lean#L103) · [第 21 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 22 条 · 并列两项任务](条文补录1101.lean#L78) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 25 条 · 义务](行为规范001.lean#L101) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 29 条 · 层级履行核对](条文补录4701.lean#L73) · [第 30 条 · 义务](行为规范001.lean#L105) · [第 31 条 · 周期办理](条文补录1201.lean#L65) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 34 条 · 责任转致核对](条文补录3301.lean#L54) · [第 35 条 · 罚款区间](数值规则.lean#L37) · [第 36 条 · 罚款区间](条文补录001.lean#L122) · [第 37 条 · 罚款区间](条文补录001.lean#L135) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 39 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 40 条 · 何时开始施行](条文补录001.lean#L148) |
| [枣庄市农村公路条例](原文/枣庄市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L144) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L139) · [第 7 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 8 条 · 规划方案核对](条文补录1401.lean#L52) · [第 9 条 · 组织实施主体](条文补录2201.lean#L12) · [第 10 条 · 征求职责核对](条文补录2801.lean#L91) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 13 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L12) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 明确事项核对](条文补录3001.lean#L12) · [第 18 条 · 加强工作](条文补录1701.lean#L38) · [第 19 条 · 分句条件义务](条文补录601.lean#L79) · [第 20 条 · 并列四项任务](条文补录1101.lean#L91) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 22 条 · 禁止行为](条文补录001.lean#L204) · [第 23 条 · 数量下限](条文补录101.lean#L45) · [第 24 条 · 禁止](行为规范001.lean#L143) · [第 25 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 27 条 · 可选行为记录](条文补录9901.lean#L50) · [第 28 条 · 义务](行为规范001.lean#L147) · [第 29 条 · 义务](行为规范001.lean#L151) · [第 30 条 · 并列两项任务](条文补录1101.lean#L104) · [第 31 条 · 义务](行为规范001.lean#L155) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 33 条 · 义务](行为规范001.lean#L159) · [第 34 条 · 义务](行为规范001.lean#L163) · [第 35 条 · 义务](行为规范001.lean#L167) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 37 条 · 组织实施主体](条文补录2201.lean#L25) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 39 条 · 并列两项任务](条文补录1101.lean#L117) · [第 40 条 · 义务](行为规范001.lean#L171) · [第 41 条 · 组织活动](条文补录1701.lean#L51) · [第 42 条 · 义务](行为规范001.lean#L175) · [第 43 条 · 义务](行为规范001.lean#L179) · [第 44 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 45 条 · 义务](行为规范001.lean#L183) · [第 46 条 · 义务](行为规范001.lean#L187) · [第 47 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 49 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 50 条 · 责任转致核对](条文补录3301.lean#L82) · [第 51 条 · 罚款区间](条文补录001.lean#L223) · [第 52 条 · 罚款区间](条文补录001.lean#L236) · [第 53 条 · 罚款区间](数值规则.lean#L69) · [第 54 条 · 条件义务](条文补录401.lean#L80) · [第 55 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 58 条 · 何时开始施行](条文补录001.lean#L249) |
| [枣庄市地名管理办法](原文/枣庄市地名管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5) | 10 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L180) · [第 3 条 · 并列三项任务](条文补录1101.lean#L143) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 5 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 6 条 · 义务](行为规范001.lean#L212) · [第 7 条 · 普遍禁止](条文补录701.lean#L27) · [第 8 条 · 会同办理](条文补录1201.lean#L91) · [第 9 条 · 及时办理](条文补录1201.lean#L104) · [第 10 条 · 何时开始施行](条文补录001.lean#L336) |
| [枣庄市大运河文化遗产保护条例](原文/枣庄市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L205) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 鼓励事项](条文补录1501.lean#L82) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 层级履行核对](条文补录4701.lean#L103) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 10 条 · 阶段义务](条文补录501.lean#L106) · [第 11 条 · 征求职责核对](条文补录2801.lean#L143) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 13 条 · 义务](行为规范001.lean#L242) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 15 条 · 阶段义务](条文补录501.lean#L119) · [第 16 条 · 及时办理](条文补录1201.lean#L130) · [第 17 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 19 条 · 加强工作](条文补录1701.lean#L64) · [第 20 条 · 并列五项任务](条文补录1101.lean#L156) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 22 条 · 义务](行为规范001.lean#L246) · [第 23 条 · 义务](行为规范001.lean#L250) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 25 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 27 条 · 层级履行核对](条文补录4701.lean#L118) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 并列四项任务](条文补录1101.lean#L169) · [第 30 条 · 加强工作](条文补录1701.lean#L90) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 33 条 · 结合情形核对](条文补录2701.lean#L25) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 35 条 · 适应关系核对](条文补录2701.lean#L38) · [第 36 条 · 义务](行为规范001.lean#L254) · [第 37 条 · 鼓励事项](条文补录1501.lean#L110) · [第 38 条 · 并列两项任务](条文补录1101.lean#L182) · [第 39 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 41 条 · 义务](行为规范001.lean#L258) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 44 条 · 罚款上限](条文补录101.lean#L137) · [第 45 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L30) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L130) · [47](施行日期.lean#L1) |
| [枣庄市燃气管理条例](原文/枣庄市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 并列三项任务](条文补录1101.lean#L208) · [第 7 条 · 义务](行为规范001.lean#L276) · [第 8 条 · 分句条件义务](条文补录601.lean#L105) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 规划方案核对](条文补录1401.lean#L91) · [第 13 条 · 日数余量](条文补录001.lean#L536) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 15 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 16 条 · 义务](行为规范001.lean#L280) · [第 17 条 · 分项义务](条文补录301.lean#L262) · [第 18 条 · 分项义务](条文补录301.lean#L283) · [第 19 条 · 义务](行为规范001.lean#L284) · [第 20 条 · 分项义务](条文补录301.lean#L304) · [第 21 条 · 义务](行为规范001.lean#L288) · [第 22 条 · 提前量](条文补录101.lean#L159) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 24 条 · 分句条件义务](条文补录601.lean#L118) · [第 25 条 · 任一情形](条文补录001.lean#L551) · [第 26 条 · 分项禁止](条文补录301.lean#L324) · [第 27 条 · 分项义务](条文补录301.lean#L352) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 29 条 · 义务](行为规范001.lean#L292) · [第 30 条 · 条件义务](条文补录401.lean#L197) · [第 31 条 · 普遍禁止](条文补录701.lean#L53) · [第 32 条 · 义务](行为规范001.lean#L296) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 34 条 · 义务](行为规范001.lean#L300) · [第 35 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 36 条 · 阶段义务](条文补录501.lean#L132) · [第 37 条 · 并列三项任务](条文补录1101.lean#L221) · [第 38 条 · 及时办理](条文补录1201.lean#L169) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 40 条 · 义务](行为规范001.lean#L304) · [第 41 条 · 并列三项任务](条文补录1101.lean#L234) · [第 42 条 · 义务](行为规范001.lean#L308) · [第 43 条 · 义务](行为规范001.lean#L312) · [第 44 条 · 义务](行为规范001.lean#L316) · [第 45 条 · 义务](行为规范001.lean#L320) · [第 46 条 · 立即办理](条文补录1201.lean#L182) · [第 47 条 · 立即办理](条文补录1201.lean#L195) · [第 48 条 · 责任转致核对](条文补录3301.lean#L152) · [第 49 条 · 罚款区间](数值规则.lean#L147) · [第 50 条 · 罚款区间](条文补录001.lean#L567) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 52 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [第 53 条 · 何时开始施行](条文补录14202.lean#L45) |
| [枣庄市电梯安全条例](原文/枣庄市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L370) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 直接负责事项](条文补录801.lean#L266) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 8 条 · 开展活动](条文补录1701.lean#L155) · [第 9 条 · 并列三项任务](条文补录1101.lean#L247) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 11 条 · 鼓励事项](条文补录1501.lean#L152) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 13 条 · 义务](行为规范001.lean#L342) · [第 14 条 · 义务](行为规范001.lean#L346) · [第 15 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L11) · [第 16 条 · 日数余量](条文补录001.lean#L595) · [第 17 条 · 择一事由和适用性核对](条文补录7901.lean#L48) · [第 18 条 · 并列原则核对](条文补录1401.lean#L117) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 22 条 · 日数余量](条文补录001.lean#L610) · [第 23 条 · 义务与禁止](条文补录601.lean#L144) · [第 24 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 25 条 · 期限余量](数值规则.lean#L173) · [第 26 条 · 分项禁止](条文补录301.lean#L388) · [第 27 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 28 条 · 日数余量](条文补录001.lean#L636) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 30 条 · 数量下限](条文补录101.lean#L172) · [第 31 条 · 阶段义务](条文补录501.lean#L145) · [第 32 条 · 工作日数余量](条文补录001.lean#L650) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 34 条 · 义务](行为规范001.lean#L350) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 36 条 · 义务](行为规范001.lean#L354) · [第 37 条 · 条件义务](条文补录401.lean#L210) · [第 38 条 · 任一情形](条文补录001.lean#L669) · [第 39 条 · 义务](行为规范001.lean#L358) · [第 40 条 · 义务](行为规范001.lean#L362) · [第 41 条 · 义务](行为规范001.lean#L366) · [第 42 条 · 立即办理](条文补录1201.lean#L234) · [第 43 条 · 阶段义务](条文补录501.lean#L158) · [第 44 条 · 立即办理](条文补录1201.lean#L247) · [第 45 条 · 立即办理](条文补录1201.lean#L260) · [第 46 条 · 义务](行为规范001.lean#L370) · [第 47 条 · 责任转致核对](条文补录3301.lean#L180) · [第 48 条 · 罚款区间](条文补录001.lean#L687) · [第 49 条 · 罚款区间](条文补录001.lean#L700) · [第 50 条 · 罚款区间](条文补录001.lean#L713) · [第 51 条 · 罚款区间](条文补录001.lean#L726) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 53 条 · 罚款区间](条文补录001.lean#L744) · [第 54 条 · 罚款区间](条文补录001.lean#L760) · [第 55 条 · 罚款区间](条文补录001.lean#L773) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 57 条 · 何时开始施行](条文补录001.lean#L786) |
