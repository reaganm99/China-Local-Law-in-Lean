# 宁德市地方性法规

[返回福建省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 3 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 513 / 513 个可计条号，其中 498 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宁德市三都澳海域环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第十二条　三都澳海域养殖单位和个人对海水养殖、捕捞过程中产生的病死鱼、饲料袋等垃圾应当集中收集，运至陆地场所作无害化处理、循环再利用或者其他环保措施处置，禁止将生产、生活垃圾直排入海。

[第 12 条 · 三都澳海域生产生活垃圾的排放 · 查看 Lean 形式化](宁德市三都澳海域环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三都澳海域生产生活垃圾的排放。生产、生活垃圾禁止直排入海 -/
def marineWasteDischargeProhibited
    (inSanduBay directToSea productionWaste householdWaste : Bool) : Bool :=
  inSanduBay && directToSea && (productionWaste || householdWaste)

theorem direct_discharge_of_either_waste_category_is_prohibited
    (productionWaste householdWaste : Bool)
    (hCategory : productionWaste = true ∨ householdWaste = true) :
    marineWasteDischargeProhibited true true productionWaste householdWaste = true := by
  rcases hCategory with hProduction | hHousehold
  · simp [marineWasteDischargeProhibited, hProduction]
  · simp [marineWasteDischargeProhibited, hHousehold]

example : marineWasteDischargeProhibited true true false true = true := by decide
example : marineWasteDischargeProhibited true false true false = false := by decide
```

</details>

### [宁德市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd)

按索引 2025-03-28 公布版本，2025-03-28 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当将法规草案在宁德人大网或者闽东日报上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](宁德市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [宁德市噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54)

索引公布日 2026-09-29，施行日 2026-12-01。

> 第二十三条　在噪声敏感建筑物集中区域内，禁止使用高音广播喇叭，但有下列情形之一的除外：
> （一）市、县（市、区）人民政府组织或批准的庆祝、宣传活动以及大型文体活动；
> （二）各类学校举办运动会、升旗仪式，以及开展广播体操、眼保健操等活动；
> （三）抢险救灾等紧急情况；
> （四）市、县（市、区）人民政府规定的其他特殊情形。

[第 23 条 · 噪声敏感建筑物集中区域内使用高音广播喇叭 · 查看 Lean 形式化](宁德市噪声污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 噪声敏感建筑物集中区域内使用高音广播喇叭。区域内使用高音广播喇叭原则上禁止，四类法定情形排除该条禁止 -/
def loudspeakerProhibited
    (sensitiveArea usingLoudspeaker governmentEvent schoolEvent emergency specialCase : Bool) :
    Bool :=
  sensitiveArea && usingLoudspeaker &&
    !(governmentEvent || schoolEvent || emergency || specialCase)

theorem prohibition_excludes_all_listed_exceptions
    (governmentEvent schoolEvent emergency specialCase : Bool)
    (h : loudspeakerProhibited true true governmentEvent schoolEvent emergency specialCase =
      true) :
    governmentEvent = false ∧ schoolEvent = false ∧ emergency = false ∧
      specialCase = false := by
  cases governmentEvent <;> cases schoolEvent <;> cases emergency <;> cases specialCase <;>
    simp_all [loudspeakerProhibited]

example : loudspeakerProhibited true true false false false false = true := by decide
example : loudspeakerProhibited true true false false true false = false := by decide
example : loudspeakerProhibited false true false false false false = false := by decide
```

</details>

> 第三十七条　本条例自2026年12月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [宁德市城市停车场建设管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a)

索引公布日 2018-06-06，施行日 2018-10-01。

> 第二十八条　路内停车泊位可以收费，但在夜间免费停放,具体免费停放时段由公安机关交通管理部门按照道路通行情况及周边停车需求确定。

[第 28 条 · 路内停车泊位收费 · 查看 Lean 形式化](宁德市城市停车场建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 路内停车泊位收费。确定的夜间免费时段禁止收费 -/
def noParkingCharge (onStreet freeNightPeriod : Bool) : Bool :=
  onStreet && freeNightPeriod

theorem no_charge_during_free_period (onStreet freeNightPeriod : Bool)
    (hStreet : onStreet = true) (hPeriod : freeNightPeriod = true) :
    noParkingCharge onStreet freeNightPeriod = true := by
  simp [noParkingCharge, hStreet, hPeriod]

example : noParkingCharge true true = true := by decide
example : noParkingCharge true false = false := by decide
```

</details>

> 第三十七条　机动车停放者违反本条例第三十二条第二款规定，在路内停车泊位停放机动车持续超过二十四小时的，由公安机关交通管理部门责令改正，并处以一百元的罚款。机动车停放者不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，公安机关交通管理部门可以将该机动车拖移至不妨碍交通的地点或者指定的地点停放。

[第 37 条 · 路内机动车连续停车超时 · 查看 Lean 形式化](宁德市城市停车场建设管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 路内机动车连续停车超时。路内机动车连续停车超过二十四小时且违反第三十二条第二款时责令改正并罚一百元 -/
def overstayFine (violatesParkingRule : Bool) (continuousHours : Nat) : Nat :=
  if violatesParkingRule && decide (24 < continuousHours) then 100 else 0

theorem no_fine_at_exactly_twenty_four_hours (violatesParkingRule : Bool) :
    overstayFine violatesParkingRule 24 = 0 := by
  cases violatesParkingRule <;> decide

example : overstayFine true 25 = 100 := by decide
example : overstayFine true 24 = 0 := by decide
example : overstayFine false 25 = 0 := by decide
```

</details>

### [宁德市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9)

索引公布日 2020-10-09，施行日 2020-11-01。

> 第三十八条　市、县（市、区）人民政府根据本行政区域的实际情况，制定燃放烟花爆竹管理规定，明确限制或者禁止燃放烟花爆竹的时间、区域和种类。

[第 38 条 · 地方政府制定管理规定的程序和内容要素 · 查看 Lean 形式化](宁德市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府制定管理规定的程序和内容要素。市、县级政府依据行政区域实际情况制定规定，并明确管制时间、区域和种类 -/
inductive RulemakingGovernment where
  | city | county | other

def managementRuleMeetsRequirements (government : RulemakingGovernment)
    (reflectsLocalCircumstances specifiesTime specifiesArea specifiesKind : Bool) : Bool :=
  match government with
  | .city | .county => reflectsLocalCircumstances && specifiesTime && specifiesArea && specifiesKind
  | .other => false

theorem missingAreaFailsRequirements (government : RulemakingGovernment)
    (localCircumstances time kind : Bool) :
    managementRuleMeetsRequirements government localCircumstances time false kind = false := by
  cases government <;> simp [managementRuleMeetsRequirements]

example : managementRuleMeetsRequirements .county true true true true = true := by decide
example : managementRuleMeetsRequirements .other true true true true = false := by decide
```

</details>

### [宁德市幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5)

索引公布日 2019-06-04，施行日 2019-10-01。

> 第二十条　配建幼儿园不符合规划条件或者建设要求，自然资源、住房和城乡建设等部门应当督促建设单位及时整改，整改到位之前，该居民住宅区不得办理竣工验收。

[第 20 条 · 配建幼儿园的整改和住宅区竣工验收限制 · 查看 Lean 形式化](宁德市幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配建幼儿园的整改和住宅区竣工验收限制。配建幼儿园有规划条件或建设要求方面的不符合时，主管部门应督促整改。整改到位前住宅区不得办理竣工验收。 -/
def rectificationRequired (planningConditionsMet constructionRequirementsMet : Prop) :
    Prop :=
  ¬planningConditionsMet ∨ ¬constructionRequirementsMet

def acceptanceBarred (planningConditionsMet constructionRequirementsMet corrected : Prop) :
    Prop :=
  rectificationRequired planningConditionsMet constructionRequirementsMet ∧ ¬corrected

theorem eitherDefectBlocksAcceptanceUntilCorrected
    (planningConditionsMet constructionRequirementsMet corrected : Prop)
    (defect : ¬planningConditionsMet ∨ ¬constructionRequirementsMet)
    (pending : ¬corrected) :
    acceptanceBarred planningConditionsMet constructionRequirementsMet corrected :=
  ⟨defect, pending⟩

example : acceptanceBarred True False False := by
  unfold acceptanceBarred rectificationRequired
  decide

example : ¬acceptanceBarred False True True := by
  unfold acceptanceBarred rectificationRequired
  decide
```

</details>

### [宁德市木拱廊桥保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84)

索引公布日 2023-11-28，施行日 2024-01-01。

> 第八条　木拱廊桥所在地村（居）民委员会做好以下工作：
> （一）制定村规民约，指导、督促村（居）民按照木拱廊桥保护管理要求，合理使用木拱廊桥；
> （二）协助开展木拱廊桥的灾害预防、施救等工作；
> （三）收集、保护散落的木拱廊桥构件，并及时向乡（镇）人民政府、街道办事处报告；
> （四）劝阻、制止违反木拱廊桥保护管理规定的行为。

[第 8 条 · 村（居）民委员会对散落木拱廊桥构件的收集、保护和报告 · 查看 Lean 形式化](宁德市木拱廊桥保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民委员会对散落木拱廊桥构件的收集、保护和报告。所在地的村（居）民委员会应收集、保护散落构件并及时向相应乡镇政府或街道办事处报告。 -/
def componentDutyFulfilled (collected safeguarded reportedInTime : Prop) : Prop :=
  collected ∧ safeguarded ∧ reportedInTime

theorem missingReportLeavesComponentDutyUnfulfilled
    (collected safeguarded reportedInTime : Prop) (missingReport : ¬reportedInTime) :
    ¬componentDutyFulfilled collected safeguarded reportedInTime :=
  fun fulfilled => missingReport fulfilled.2.2

example : componentDutyFulfilled True True True := by
  unfold componentDutyFulfilled
  decide

example : ¬componentDutyFulfilled True True False := by
  unfold componentDutyFulfilled
  decide
```

</details>

> 第二十六条　违反本条例规定，破坏木拱廊桥的行为，法律规定的机关和有关组织可以依法提起公益诉讼。

[第 26 条 · 破坏木拱廊桥的公益诉讼主体和行为条件 · 查看 Lean 形式化](宁德市木拱廊桥保护管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破坏木拱廊桥的公益诉讼主体和行为条件。违反本条例且破坏木拱廊桥时，法律规定的机关和有关组织可以依法提起公益诉讼。 -/
def publicInterestSuitConditions (violatesRegulation damagesBridge statutoryStanding : Prop) :
    Prop :=
  violatesRegulation ∧ damagesBridge ∧ statutoryStanding

theorem publicInterestSuitRequiresStatutoryStanding
    (violatesRegulation damagesBridge statutoryStanding : Prop)
    (conditions : publicInterestSuitConditions violatesRegulation damagesBridge statutoryStanding) :
    statutoryStanding :=
  conditions.2.2

example : publicInterestSuitConditions True True True := by
  unfold publicInterestSuitConditions
  decide

example : ¬publicInterestSuitConditions True True False := by
  unfold publicInterestSuitConditions
  decide
```

</details>

### [宁德市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d)

索引公布日 2022-08-02，施行日 2022-10-01。

> 第十四条　市、县（市、区）人民政府应当组织自然资源、住房和城乡建设、公安机关交通管理、交通运输、城市管理等有关行政主管部门科学规划，合理设置电动自行车专用道或者非机动车道，非机动车信号灯和隔离护栏，为电动自行车通行提供条件。

[第 14 条 · 电动自行车通行设施中的车道选择和配套设施 · 查看 Lean 形式化](宁德市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车通行设施中的车道选择和配套设施。规范所列车道可选电动自行车专用道或者非机动车道，并列有非机动车信号灯和隔离护栏。 -/
def listedFacilitiesPresent (dedicatedLane nonMotorLane nonMotorSignal barrier : Prop) : Prop :=
  (dedicatedLane ∨ nonMotorLane) ∧ nonMotorSignal ∧ barrier

theorem eitherLaneSatisfiesLaneRequirement
    (dedicatedLane nonMotorLane nonMotorSignal barrier : Prop)
    (lane : dedicatedLane ∨ nonMotorLane) (signal : nonMotorSignal) (guardrail : barrier) :
    listedFacilitiesPresent dedicatedLane nonMotorLane nonMotorSignal barrier :=
  ⟨lane, signal, guardrail⟩

example : listedFacilitiesPresent False True True True := by
  unfold listedFacilitiesPresent
  decide

example : ¬listedFacilitiesPresent True False True False := by
  unfold listedFacilitiesPresent
  decide
```

</details>

### [宁德市畲族文化保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c)

索引公布日 2017-05-31，施行日 2017-07-01。

> 第十七条　对具有重大价值的优秀畲族文化，市、县（市、区）人民政府支持有关单位和个人申报省级、国家级文物保护单位或非物质文化遗产代表性项目。

[第 17 条 · 市、县级人民政府的申报支持 · 查看 Lean 形式化](宁德市畲族文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级人民政府的申报支持。对具有重大价值的优秀畲族文化，支持单位和个人申报省级或国家级文物保护单位或非遗代表性项目 -/
inductive GovernmentLevel where
  | city | county | other

inductive DesignationLevel where
  | provincial | national | other

inductive DesignationKind where
  | protectedCulturalSite | representativeIntangibleHeritage | other

def supportsCulturalDesignation (government : GovernmentLevel) (excellentSheCulture greatValue : Bool)
    (level : DesignationLevel) (kind : DesignationKind) : Bool :=
  match government, level, kind with
  | .other, _, _ | _, .other, _ | _, _, .other => false
  | _, _, _ => excellentSheCulture && greatValue

theorem citySupportsNationalHeritageApplication :
    supportsCulturalDesignation .city true true .national .representativeIntangibleHeritage = true := rfl

example : supportsCulturalDesignation .county true true .provincial .protectedCulturalSite = true := by decide
example : supportsCulturalDesignation .city true false .national .representativeIntangibleHeritage = false := by decide
```

</details>

### [宁德市矛盾纠纷多元化解条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47)

索引公布日 2026-04-01，施行日 2026-05-01。

> 第十四条　涉及房屋征收、社会保障、治安管理、交通事故损害赔偿、医疗卫生、消费者权益等依法可以由行政机关调解的行政争议或者民事纠纷，当事人可以向有关行政机关提交行政调解申请。
> 行政机关裁决民事纠纷应当先行调解，达成调解协议的，由行政机关制作调解协议书；调解不成或者法定不适用调解的，行政机关应当及时作出裁决。
> 当事人对行政裁决不服的，属于人民法院受案范围的，可以依法提起民事诉讼，或者对行政裁决行为提起行政诉讼并依法申请人民法院一并解决相关民事纠纷。

[第 14 条 · 行政调解申请与民事纠纷裁决程序 · 查看 Lean 形式化](宁德市矛盾纠纷多元化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政调解申请与民事纠纷裁决程序。依法可由行政机关调解时当事人可申请。民事纠纷先行调解，达成协议则制作协议书，调解失败或法定不适用则及时裁决 -/
def mayApplyForAdministrativeMediation (legallyMediable : Bool) : Prop :=
  legallyMediable = true

inductive MediationStatus where
  | pending | agreement | unsuccessful | legallyInapplicable

inductive CivilDisputeStep where
  | mediateFirst | prepareAgreement | decidePromptly
  deriving DecidableEq

def civilDisputeStep : MediationStatus → CivilDisputeStep
  | .pending => .mediateFirst
  | .agreement => .prepareAgreement
  | .unsuccessful | .legallyInapplicable => .decidePromptly

def maySeekJudicialRelief (challengesDecision withinCourtJurisdiction : Bool) : Bool :=
  challengesDecision && withinCourtJurisdiction

theorem unsuccessfulMediationRequiresDecision :
    civilDisputeStep .unsuccessful = .decidePromptly := rfl

example : civilDisputeStep .agreement = .prepareAgreement := by decide
example : civilDisputeStep .pending ≠ .decidePromptly := by decide
example : maySeekJudicialRelief true false = false := by decide
```

</details>

### [宁德市红色文化遗存保护条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4)

索引公布日 2025-08-04，施行日 2025-08-04。

> 第九条　红色文化遗存保护名录公布之日起六个月内，应当完成保护标志的设置。县（市、区）退役军人事务主管部门负责设置烈士纪念设施的保护标志；县（市、区）民政主管部门负责设置除烈士纪念设施以外未列入革命文物的不可移动红色文化遗存的保护标志。保护标志内容应当包括名称、保护级别、史实说明、认定机关、认定日期、保护责任人等。

[第 9 条 · 保护名录公布后的保护标志设置期限及县级部门分工 · 查看 Lean 形式化](宁德市红色文化遗存保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录公布后的保护标志设置期限及县级部门分工。六个月内完成设置。烈士纪念设施由退役军人事务主管部门负责，其他未列入革命文物的不可移动红色文化遗存由民政主管部门负责。 -/
inductive SignDepartment where
  | veteransAffairs
  | civilAffairs
  deriving DecidableEq

def signDepartment (martyrFacility immovable revolutionaryRelic : Bool) :
    Option SignDepartment :=
  if martyrFacility then some .veteransAffairs
  else if immovable && !revolutionaryRelic then some .civilAffairs
  else none

def withinSignDeadline (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ 6

theorem civilAffairsSignOverdue (elapsedMonths : Nat) (h : 6 < elapsedMonths) :
    signDepartment false true false = some .civilAffairs ∧
      ¬withinSignDeadline elapsedMonths :=
  ⟨rfl, Nat.not_le_of_gt h⟩

example : signDepartment true true false = some .veteransAffairs := rfl
example : signDepartment false true true = none := rfl
example : withinSignDeadline 6 := by
  unfold withinSignDeadline
  decide
```

</details>

> 第十条　市、县（市、区）人民政府文化和旅游主管部门应当会同党史方志、民政、退役军人事务等部门在本条例实施后一年内编制红色文化遗存保护利用专项规划，经本级人民政府批准后实施，报同级人民代表大会常务委员会备案。

[第 10 条 · 专项规划编制期限、实施前批准和备案 · 查看 Lean 形式化](宁德市红色文化遗存保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划编制期限、实施前批准和备案。本条例实施后一年内编制，经本级政府批准后实施，并向同级人大常委会备案。 -/
def planProceduralRequirements
    (monthsToPrepare : Nat) (approvedBeforeImplementation filed : Prop) : Prop :=
  monthsToPrepare ≤ 12 ∧ approvedBeforeImplementation ∧ filed

theorem missingApprovalFailsPlanRequirements
    (monthsToPrepare : Nat) (approvedBeforeImplementation filed : Prop)
    (missingApproval : ¬approvedBeforeImplementation) :
    ¬planProceduralRequirements monthsToPrepare approvedBeforeImplementation filed :=
  fun requirements => missingApproval requirements.2.1

example : planProceduralRequirements 12 True True := by
  unfold planProceduralRequirements
  decide

example : ¬planProceduralRequirements 13 True True := by
  unfold planProceduralRequirements
  decide
```

</details>

### [宁德市霍童溪流域保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第十条　市、相关县（区）人民政府每年向同级人民代表大会常务委员会报告流域保护工作情况。

[第 10 条 · 全条 · 查看 Lean 形式化](宁德市霍童溪流域保护条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市和相关县（区）人民政府每年向同级人大常委会报告流域保护工作情况。 -/
inductive GovernmentLevel where
  | city
  | relevantCountyOrDistrict
  | other
  deriving DecidableEq

def AnnualReportCompliant (government committee : GovernmentLevel)
    (reportCount : Nat) (reportsBasinProtection : Bool) : Prop :=
  (government = .city ∨ government = .relevantCountyOrDistrict) ∧
  committee = government ∧ 1 ≤ reportCount ∧ reportsBasinProtection = true

theorem annualReportRequirements (government committee : GovernmentLevel)
    (reportCount : Nat) (reportsBasinProtection : Bool)
    (h : AnnualReportCompliant government committee reportCount reportsBasinProtection) :
    committee = government ∧ 1 ≤ reportCount ∧ reportsBasinProtection = true :=
  h.2

example : AnnualReportCompliant .relevantCountyOrDistrict .relevantCountyOrDistrict 1 true := by
  unfold AnnualReportCompliant
  decide

example : ¬ AnnualReportCompliant .relevantCountyOrDistrict .city 1 true := by
  unfold AnnualReportCompliant
  decide

example : ¬ AnnualReportCompliant .city .city 0 true := by
  unfold AnnualReportCompliant
  decide
```

</details>

> 第十三条　严格防治工业、城镇生活、农业面源等环境污染。
> 向流域排放的工业废水不得低于《污水综合排放标准》一级标准和行业相关水污染物排放标准；向流域排放的城镇集中式生活污水不得低于国家或地方要求的排放标准。

[第 13 条 · 向霍童溪流域排放工业废水 · 查看 Lean 形式化](宁德市霍童溪流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向霍童溪流域排放工业废水。工业废水须同时达到综合一级标准和行业相关排放标准 -/
def industrialDischargeViolatesArticle
    (toBasin meetsGradeOne meetsIndustryStandard : Bool) : Bool :=
  toBasin && !(meetsGradeOne && meetsIndustryStandard)

theorem general_standard_alone_is_insufficient (meetsIndustryStandard : Bool)
    (hIndustry : meetsIndustryStandard = false) :
    industrialDischargeViolatesArticle true true meetsIndustryStandard = true := by
  simp [industrialDischargeViolatesArticle, hIndustry]

example : industrialDischargeViolatesArticle true true false = true := by decide
example : industrialDischargeViolatesArticle true true true = false := by decide
example : industrialDischargeViolatesArticle false false false = false := by decide
```

</details>

> 第十五条　流域内水电站应当按照生态环境保护要求，保障河流生态用水：
> （一）在规定的时限内建成或者改造完成生态泄流设施；
> （二）安装下泄流量在线监控装置并与生态环境主管部门监控平台联网；
> （三）除特殊规定之外，每天二十四小时不间断放水，落实最小生态下泄流量。
> 流域内水电站已建成但无法落实生态下泄流量且只有单一发电功能的水电站，应当分批有序退出，具体办法由市人民政府制定。

[第 15 条 · 霍童溪流域已建水电站分批退出 · 查看 Lean 形式化](宁德市霍童溪流域保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 霍童溪流域已建水电站分批退出。已建且无法落实生态下泄流量并且只有单一发电功能的流域水电站应分批有序退出 -/
def phasedExitRequired (inBasin built canProvideFlow generationOnly : Bool) : Bool :=
  inBasin && built && !canProvideFlow && generationOnly

theorem exit_requires_single_generation_function
    (inBasin built canProvideFlow generationOnly : Bool)
    (h : phasedExitRequired inBasin built canProvideFlow generationOnly = true) :
    generationOnly = true := by
  cases generationOnly <;> simp_all [phasedExitRequired]

example : phasedExitRequired true true false true = true := by decide
example : phasedExitRequired true true false false = false := by decide
example : phasedExitRequired true true true true = false := by decide
```

</details>

> 第三十六条　本条例所称流域干流为：棠口溪、霍童溪；主要一级支流为：赤溪、北溪、吴松溪、三涧溪、西山溪、金造溪、后垄溪、梅溪、前溪、双溪、洋中溪、白玉溪、黛溪、金山溪、桃源溪等河流。

[第 36 条 · 全条中的干流定义与具名主要一级支流 · 查看 Lean 形式化](宁德市霍童溪流域保护条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条中的干流定义与具名主要一级支流。干流为棠口溪和霍童溪。主要一级支流名录含十五条具名河流，等字保留将其他河流纳入的可能。 -/
def IsMainStem (river : String) : Prop :=
  river = "棠口溪" ∨ river = "霍童溪"

def namedPrimaryTributaries : List String :=
  ["赤溪", "北溪", "吴松溪", "三涧溪", "西山溪", "金造溪", "后垄溪", "梅溪",
   "前溪", "双溪", "洋中溪", "白玉溪", "黛溪", "金山溪", "桃源溪"]

def IsMainPrimaryTributary (additional : String → Prop) (river : String) : Prop :=
  river ∈ namedPrimaryTributaries ∨ additional river

theorem namedTributaryIncluded (additional : String → Prop) (river : String)
    (h : river ∈ namedPrimaryTributaries) : IsMainPrimaryTributary additional river :=
  Or.inl h

example : IsMainStem "棠口溪" := by
  unfold IsMainStem
  decide

example : ¬ IsMainStem "白玉溪" := by
  unfold IsMainStem
  decide

example (additional : String → Prop) : IsMainPrimaryTributary additional "桃源溪" := by
  apply namedTributaryIncluded
  decide

example : ¬ ("霍童溪" ∈ namedPrimaryTributaries) := by decide
```

</details>

### [宁德市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第三条　饮用水水源地保护坚持科学规划、保护优先、防治结合、公众参与、损害担责、确保安全的原则。

[第 3 条 · 保护原则 · 查看 Lean 形式化](宁德市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。以六项原则均纳入为原则完整性检查 -/
def sourceProtectionPrinciples (scientificPlanning protectionFirst preventionAndControl
    participation liability safety : Bool) : Bool :=
  scientificPlanning && protectionFirst && preventionAndControl &&
    participation && liability && safety

theorem noCompletenessWithoutParticipation (planning priority prevention liability safety : Bool) :
    sourceProtectionPrinciples planning priority prevention false liability safety = false := by
  simp [sourceProtectionPrinciples]

example : sourceProtectionPrinciples true true true true true true = true := by decide
example : sourceProtectionPrinciples true true true true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [宁德市三都澳海域环境保护条例](原文/宁德市三都澳海域环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 并列行为核对](条文补录2301.lean#L12) · [第 6 条 · 并列义务](条文补录401.lean#L15) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [12](宁德市三都澳海域环境保护条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 15 条 · 向字限定与同案行为核对](条文补录14802.lean#L11) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 18 条 · 并列两项任务](条文补录1101.lean#L13) · [第 19 条 · 普遍禁止](条文补录701.lean#L14) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 数量下限](条文补录101.lean#L13) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 25 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L24) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 29 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 30 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 31 条 · 分句条件义务](条文补录601.lean#L14) · [第 32 条 · 责任转致核对](条文补录3301.lean#L12) · [第 33 条 · 罚款区间](数值规则.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 35 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 36 条 · 何时开始施行](条文补录14201.lean#L14) |
| [宁德市人民代表大会及其常务委员会立法条例](原文/宁德市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L26) · [第 9 条 · 报告报送要求](条文补录2401.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L35) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 13 条 · 条件义务](条文补录401.lean#L28) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 16 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 18 条 · 条件义务](条文补录401.lean#L41) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 过半数](条文补录101.lean#L26) · [第 28 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 31 条 · 分句条件义务](条文补录601.lean#L27) · [第 32 条 · 条件义务](条文补录401.lean#L54) · [第 33 条 · 条件义务](条文补录401.lean#L67) · [34](宁德市人民代表大会及其常务委员会立法条例.lean#L13) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 36 条 · 可选决策程序](条文补录3101.lean#L68) · [第 37 条 · 过半数](条文补录101.lean#L39) · [第 38 条 · 可选决策程序](条文补录3101.lean#L82) · [第 39 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 40 条 · 日数余量](条文补录001.lean#L14) · [第 41 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 42 条 · 及时办理](条文补录1201.lean#L13) · [第 43 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 44 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 45 条 · 过半数](条文补录101.lean#L52) · [第 46 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 47 条 · 公示公开要求](条文补录2401.lean#L24) · [第 48 条 · 条件义务](条文补录401.lean#L80) · [第 49 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 50 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 51 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 52 条 · 义务](行为规范001.lean#L39) · [第 53 条 · 条件义务](条文补录401.lean#L93) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 55 条 · 行使选择权的主体范围](条文补录27201.lean#L9) · [第 56 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 57 条 · 何时开始施行](条文补录14201.lean#L28) |
| [宁德市噪声污染防治条例](原文/宁德市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L53) · [第 6 条 · 条件义务](条文补录401.lean#L106) · [第 7 条 · 义务](行为规范001.lean#L57) · [第 8 条 · 提前量](条文补录101.lean#L67) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L61) · [第 11 条 · 及时办理](条文补录1201.lean#L26) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L65) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 17 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 18 条 · 组织职责核对](条文补录2801.lean#L26) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 明示途径核对](条文补录2701.lean#L25) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [23](宁德市噪声污染防治条例.lean#L11) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 28 条 · 明示途径核对](条文补录2701.lean#L38) · [第 29 条 · 法律法规转致](条文补录1001.lean#L26) · [第 30 条 · 罚款区间](条文补录001.lean#L40) · [第 31 条 · 罚款区间](条文补录001.lean#L55) · [第 32 条 · 罚款区间](条文补录001.lean#L68) · [第 33 条 · 罚款区间](条文补录001.lean#L84) · [第 34 条 · 罚款区间](条文补录001.lean#L97) · [第 35 条 · 罚款区间](条文补录001.lean#L110) · [第 36 条 · 罚款区间](条文补录001.lean#L123) · [37](施行日期.lean#L1) |
| [宁德市城市停车场建设管理条例](原文/宁德市城市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 单项禁止记录核对](条文补录14801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L72) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 11 条 · 义务](行为规范001.lean#L76) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 条件禁止](条文补录401.lean#L119) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 可选办理方式](条文补录3101.lean#L96) · [第 17 条 · 禁止](行为规范001.lean#L80) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 19 条 · 条件义务](条文补录401.lean#L132) · [第 20 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L30) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 23 条 · 义务](行为规范001.lean#L84) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 26 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 27 条 · 分句条件义务](条文补录601.lean#L66) · [28](宁德市城市停车场建设管理条例.lean#L11) · [第 29 条 · 决定审批主体](条文补录2201.lean#L12) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 31 条 · 禁止](行为规范001.lean#L88) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 34 条 · 罚款区间](数值规则.lean#L37) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 36 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [37](宁德市城市停车场建设管理条例.lean#L27) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 39 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 40 条 · 何时开始施行](条文补录001.lean#L139) |
| [宁德市城市市容和环境卫生管理条例](原文/宁德市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9) | 59 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L49) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 9 条 · 办理管理主体](条文补录2201.lean#L25) · [第 10 条 · 分项义务](条文补录301.lean#L65) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 分项义务](条文补录301.lean#L85) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L95) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 16 条 · 分句条件义务](条文补录601.lean#L79) · [第 17 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 21 条 · 并列行为核对](条文补录2301.lean#L40) · [第 22 条 · 普遍禁止](条文补录701.lean#L27) · [第 23 条 · 分句条件义务](条文补录601.lean#L92) · [第 24 条 · 义务](行为规范001.lean#L99) · [第 25 条 · 条件义务](条文补录401.lean#L145) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 依规办理核对](条文补录3801.lean#L40) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 29 条 · 禁止行为](条文补录001.lean#L152) · [第 30 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 32 条 · 会同办理](条文补录1201.lean#L39) · [第 33 条 · 分句条件义务](条文补录601.lean#L118) · [第 34 条 · 条件义务](条文补录401.lean#L158) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L51) · [38](宁德市城市市容和环境卫生管理条例.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L103) · [第 40 条 · 职责分工事项](条文补录801.lean#L56) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L173) · [第 44 条 · 罚款区间](数值规则.lean#L53) · [第 45 条 · 罚款区间](条文补录001.lean#L186) · [第 46 条 · 罚款区间](条文补录001.lean#L199) · [第 47 条 · 罚款区间](条文补录001.lean#L212) · [第 48 条 · 罚款区间](条文补录001.lean#L225) · [第 49 条 · 罚款区间](条文补录001.lean#L238) · [第 50 条 · 罚款区间](条文补录001.lean#L251) · [第 51 条 · 罚款区间](条文补录001.lean#L264) · [第 52 条 · 罚款区间](条文补录001.lean#L277) · [第 53 条 · 罚款区间](条文补录001.lean#L290) · [第 54 条 · 罚款区间](条文补录001.lean#L305) · [第 55 条 · 罚款区间](条文补录001.lean#L321) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 58 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 59 条 · 何时开始施行](条文补录001.lean#L334) |
| [宁德市幼儿园规划建设条例](原文/宁德市幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L105) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 7 条 · 并列行为核对](条文补录2301.lean#L54) · [第 8 条 · 分项义务](条文补录301.lean#L121) · [第 9 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 10 条 · 日数余量](条文补录001.lean#L347) · [第 11 条 · 会同办理](条文补录1201.lean#L52) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 数量下限](条文补录101.lean#L78) · [第 15 条 · 分句条件义务](条文补录601.lean#L131) · [第 16 条 · 及时办理](条文补录1201.lean#L65) · [第 17 条 · 书面方式](条文补录1201.lean#L78) · [第 18 条 · 制定编制主体](条文补录2201.lean#L38) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [20](宁德市幼儿园规划建设条例.lean#L11) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 23 条 · 条件禁止](条文补录401.lean#L171) · [第 24 条 · 法律法规转致](条文补录1001.lean#L65) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 26 条 · 罚款区间](数值规则.lean#L66) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 28 条 · 何时开始施行](条文补录001.lean#L361) |
| [宁德市木拱廊桥保护管理条例](原文/宁德市木拱廊桥保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [8](宁德市木拱廊桥保护管理条例.lean#L11) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 10 条 · 会同办理](条文补录1201.lean#L104) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 12 条 · 组织实施主体](条文补录2201.lean#L51) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 14 条 · 层级履行核对](条文补录4701.lean#L43) · [第 15 条 · 分句条件义务](条文补录601.lean#L144) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 18 条 · 组织活动](条文补录1701.lean#L51) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 21 条 · 可选办理方式](条文补录3101.lean#L124) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 23 条 · 禁止行为](条文补录001.lean#L646) · [第 24 条 · 法律法规转致](条文补录1001.lean#L91) · [第 25 条 · 罚款区间](数值规则.lean#L99) · [26](宁德市木拱廊桥保护管理条例.lean#L36) · [第 27 条 · 何时开始施行](条文补录001.lean#L665) |
| [宁德市电动自行车管理条例](原文/宁德市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L154) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L125) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 标准规范核对](条文补录1401.lean#L65) · [第 8 条 · 条件义务](条文补录401.lean#L197) · [第 9 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 10 条 · 义务与禁止](条文补录601.lean#L183) · [第 11 条 · 鼓励事项](条文补录1501.lean#L54) · [第 12 条 · 加强工作](条文补录1701.lean#L64) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L77) · [14](宁德市电动自行车管理条例.lean#L11) · [第 15 条 · 年满周岁](条文补录101.lean#L104) · [第 16 条 · 分项义务](条文补录301.lean#L170) · [第 17 条 · 未满周岁](条文补录101.lean#L117) · [第 18 条 · 并列行为核对](条文补录2301.lean#L82) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 20 条 · 禁止行为](条文补录001.lean#L678) · [第 21 条 · 及时办理](条文补录1201.lean#L117) · [第 22 条 · 法律法规转致](条文补录1001.lean#L104) · [第 23 条 · 罚款区间](条文补录001.lean#L696) · [第 24 条 · 罚款区间](数值规则.lean#L117) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 26 条 · 罚款区间](条文补录001.lean#L709) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 29 条 · 何时开始施行](条文补录001.lean#L723) |
| [宁德市畲族文化保护条例](原文/宁德市畲族文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L195) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 会同职责核对](条文补录2801.lean#L39) · [第 10 条 · 数量下限](条文补录101.lean#L134) · [第 11 条 · 组织职责核对](条文补录2801.lean#L52) · [第 12 条 · 并列三项任务](条文补录1101.lean#L26) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 14 条 · 规划方案核对](条文补录1401.lean#L78) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 16 条 · 层级履行核对](条文补录4701.lean#L58) · [17](宁德市畲族文化保护条例.lean#L11) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 21 条 · 并列义务](条文补录401.lean#L210) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 24 条 · 层级履行核对](条文补录4701.lean#L73) · [第 25 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 28 条 · 何时开始施行](条文补录001.lean#L736) |
| [宁德市矛盾纠纷多元化解条例](原文/宁德市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 各级职责](条文补录701.lean#L53) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 各级职责](条文补录701.lean#L66) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 9 条 · 各级职责](条文补录701.lean#L79) · [第 10 条 · 会同办理](条文补录1201.lean#L130) · [第 11 条 · 结合情形核对](条文补录2701.lean#L64) · [第 12 条 · 主体许可行为](条文补录901.lean#L25) · [第 13 条 · 选项和义务分句分别核对](条文补录10301.lean#L28) · [14](宁德市矛盾纠纷多元化解条例.lean#L11) · [第 15 条 · 条件许可行为](条文补录901.lean#L38) · [第 16 条 · 鼓励事项](条文补录1501.lean#L82) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 18 条 · 加强工作](条文补录1701.lean#L77) · [第 19 条 · 义务](行为规范001.lean#L132) · [第 20 条 · 义务](行为规范001.lean#L136) · [第 21 条 · 并列行为核对](条文补录2301.lean#L96) · [第 22 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L140) · [第 24 条 · 义务](行为规范001.lean#L144) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 27 条 · 明示途径核对](条文补录2701.lean#L77) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 29 条 · 何时开始施行](条文补录001.lean#L749) |
| [宁德市红色文化遗存保护条例](原文/宁德市红色文化遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 机构身份与职责记录](条文补录15001.lean#L10) · [第 7 条 · 会同办理](条文补录1201.lean#L143) · [第 8 条 · 组织实施主体](条文补录2201.lean#L64) · [9](宁德市红色文化遗存保护条例.lean#L11) · [10](宁德市红色文化遗存保护条例.lean#L41) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 分项义务](条文补录301.lean#L211) · [第 15 条 · 登记备案要求](条文补录2401.lean#L37) · [第 16 条 · 分项禁止](条文补录301.lean#L231) · [第 17 条 · 并列两项任务](条文补录1101.lean#L39) · [第 18 条 · 鼓励事项](条文补录1501.lean#L96) · [第 19 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 22 条 · 鼓励事项](条文补录1501.lean#L110) · [第 23 条 · 加强工作](条文补录1701.lean#L90) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 层级履行核对](条文补录4701.lean#L88) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 27 条 · 罚款区间](数值规则.lean#L130) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 29 条 · 何时开始施行](条文补录14201.lean#L45) |
| [宁德市霍童溪流域保护条例](原文/宁德市霍童溪流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 转引依据与办理记录](条文补录14202.lean#L10) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 7 条 · 制定编制主体](条文补录2201.lean#L77) · [第 8 条 · 义务](行为规范001.lean#L151) · [第 9 条 · 并列三项任务](条文补录1101.lean#L52) · [10](宁德市霍童溪流域保护条例.lean#L62) · [第 11 条 · 符合要求核对](条文补录3801.lean#L68) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [13](宁德市霍童溪流域保护条例.lean#L11) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L156) · [15](宁德市霍童溪流域保护条例.lean#L30) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 17 条 · 职责分工事项](条文补录801.lean#L161) · [第 18 条 · 义务](行为规范001.lean#L155) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 21 条 · 禁止行为](条文补录001.lean#L762) · [第 22 条 · 义务](行为规范001.lean#L159) · [第 23 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 28 条 · 并列义务](条文补录401.lean#L223) · [第 29 条 · 组织活动](条文补录1701.lean#L103) · [第 30 条 · 义务](行为规范001.lean#L163) · [第 31 条 · 明示途径核对](条文补录2701.lean#L90) · [第 32 条 · 法律法规转致](条文补录1001.lean#L156) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 34 条 · 罚款区间](数值规则.lean#L143) · [第 35 条 · 罚款上限](条文补录101.lean#L147) · [36](宁德市霍童溪流域保护条例.lean#L96) · [第 37 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L34) · [第 38 条 · 何时开始施行](条文补录14201.lean#L59) |
| [宁德市饮用水水源地保护条例](原文/宁德市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [3](宁德市饮用水水源地保护条例.lean#L11) · [第 4 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 并列三项任务](条文补录1101.lean#L65) · [第 8 条 · 阶段义务](条文补录501.lean#L28) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L103) · [第 10 条 · 并列两项任务](条文补录1101.lean#L78) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 普遍禁止](条文补录701.lean#L92) · [第 13 条 · 并列行为核对](条文补录2301.lean#L110) · [第 14 条 · 禁止行为](条文补录001.lean#L784) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 16 条 · 分句条件义务](条文补录601.lean#L196) · [第 17 条 · 禁止行为](条文补录001.lean#L805) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 20 条 · 分句条件义务](条文补录601.lean#L209) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [第 22 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 23 条 · 标准规范核对](条文补录1401.lean#L91) · [第 24 条 · 并列四项任务](条文补录1101.lean#L91) · [第 25 条 · 法律法规转致](条文补录1001.lean#L169) · [第 26 条 · 罚款区间](数值规则.lean#L156) · [第 27 条 · 罚款区间](条文补录001.lean#L822) · [第 28 条 · 任一情形](条文补录001.lean#L835) · [第 29 条 · 何时开始施行](条文补录14201.lean#L73) |
| [宁德市公筷公勺使用规定](原文/宁德市公筷公勺使用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b89eaf2d3b8a) | 6 | [第 1 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 2 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 3 条 · 条件权利行使](条文补录901.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L46) · [第 5 条 · 罚款区间](数值规则.lean#L24) · [第 6 条 · 何时开始施行](条文补录001.lean#L27) |
| [宁德市户外广告和招牌设置管理条例](原文/宁德市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L138) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L110) · [第 7 条 · 会同办理](条文补录1201.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L114) · [第 9 条 · 并列行为核对](条文补录2301.lean#L68) · [第 10 条 · 义务](行为规范001.lean#L118) · [第 11 条 · 任一情形](条文补录001.lean#L374) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 14 条 · 工作日数余量](条文补录001.lean#L396) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 16 条 · 日数余量](条文补录001.lean#L417) · [第 17 条 · 工作日数余量](条文补录001.lean#L434) · [第 18 条 · 数量上限](条文补录101.lean#L92) · [第 19 条 · 可选决策程序](条文补录3101.lean#L110) · [第 20 条 · 期限余量](数值规则.lean#L80) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 日数余量](条文补录001.lean#L453) · [第 23 条 · 日数余量](条文补录001.lean#L467) · [第 24 条 · 日数余量](条文补录001.lean#L486) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 26 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 27 条 · 责任转致核对](条文补录3301.lean#L40) · [第 28 条 · 罚款区间](条文补录001.lean#L503) · [第 29 条 · 罚款区间](条文补录001.lean#L516) · [第 30 条 · 罚款区间](条文补录001.lean#L529) · [第 31 条 · 罚款区间](条文补录001.lean#L542) · [第 32 条 · 罚款区间](条文补录001.lean#L555) · [第 33 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 34 条 · 罚款区间](条文补录001.lean#L568) · [第 35 条 · 罚款区间](条文补录001.lean#L581) · [第 36 条 · 罚款区间](条文补录001.lean#L594) · [第 37 条 · 罚款区间](条文补录001.lean#L607) · [第 38 条 · 罚款区间](条文补录001.lean#L620) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 41 条 · 何时开始施行](条文补录001.lean#L633) |
| [宁德市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/宁德市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e1853c04528) | 待核 | [原文第 29 行](原文/宁德市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md?plain=1#L29) · [节选 · 闽江流域协同保护的四项措施](条文节选.lean#L8) |
| [宁德市城市内河管理条例](原文/宁德市城市内河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19bad38554f31) | 待核 | [原文第 37 行](原文/宁德市城市内河管理条例.md?plain=1#L37) · [节选 · 行为要求](条文节选.lean#L32) |
| [宁德市扬尘污染防治条例](原文/宁德市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bac582c0cc7) | 待核 | [原文第 27 行](原文/宁德市扬尘污染防治条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L57) |
