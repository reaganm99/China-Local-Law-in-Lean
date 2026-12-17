# 铁岭市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 431 / 431 个可计条号，其中 420 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [铁岭市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a)

索引公布日 2024-08-12，施行日 2024-09-01。

> 第十七条　有下列情形之一的项目，一般不列入年度立法计划：
> （一）相应的法律、行政法规、省地方性法规正在制定或者修改，即将出台的，或者相关管理体制即将发生变化的；
> （二）制定属于实施性的地方性法规，相应的法律、行政法规、省地方性法规实施不满一年的，但法律、行政法规、省地方性法规有特殊要求的除外；
> （三）通过制定政府规章能够有效规范的；
> （四）其他不宜列入的情形。

[第 17 条 · 年度立法计划第二项 · 查看 Lean 形式化](铁岭市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度立法计划第二项。属实施性地方性法规且相应上位规范实施不满一年时，一般不列入年度立法计划，上位规范有特殊要求的除外。 -/
def recentLawGround (implementing : Bool) (months : Nat) (specialRequirement : Bool) : Prop :=
  implementing = true ∧ months < 12 ∧ specialRequirement = false

theorem specialRequirementExcludesRecentLawGround (months : Nat) (specialRequirement : Bool)
    (h : months < 12) :
    recentLawGround true months specialRequirement ↔ specialRequirement = false :=
  ⟨fun ground => ground.2.2, fun ordinary => ⟨rfl, h, ordinary⟩⟩

example : recentLawGround true 11 false := by
  unfold recentLawGround
  decide

example : ¬ recentLawGround true 11 true := by
  unfold recentLawGround
  decide

example : ¬ recentLawGround true 12 false := by
  unfold recentLawGround
  decide
```

</details>

> 第六十九条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 69 条 · 法规案表决未通过后的重新提出 · 查看 Lean 形式化](铁岭市人民代表大会及其常务委员会立法条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案表决未通过后的重新提出。全体会议表决未通过且提案人认为必须制定的法规案，可依法重新提出。原在市人民代表大会未获通过的，重新提出后应提请市人民代表大会审议决定。 -/
inductive VotingBody where
  | assembly
  | standingCommittee
  deriving DecidableEq

def mayResubmit (failedFullVote necessary followsProcedure : Bool) : Prop :=
  failedFullVote = true ∧ necessary = true ∧ followsProcedure = true

def mustReferToAssembly (body : VotingBody)
    (failedFullVote necessary followsProcedure resubmitted : Bool) : Prop :=
  mayResubmit failedFullVote necessary followsProcedure ∧ resubmitted = true ∧
    body = .assembly

theorem renewedAssemblyBillGoesToAssembly (body : VotingBody)
    (failedFullVote necessary followsProcedure : Bool)
    (h : mayResubmit failedFullVote necessary followsProcedure) :
    mustReferToAssembly body failedFullVote necessary followsProcedure true ↔
      body = .assembly :=
  ⟨fun referral => referral.2.2, fun assembly => ⟨h, rfl, assembly⟩⟩

example : mustReferToAssembly .assembly true true true true := by
  unfold mustReferToAssembly mayResubmit
  decide

example : ¬ mustReferToAssembly .standingCommittee true true true true := by
  unfold mustReferToAssembly mayResubmit
  decide

example : ¬ mayResubmit true true false := by
  unfold mayResubmit
  decide
```

</details>

### [铁岭市农村生活垃圾分类及资源化利用管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5)

索引公布日 2026-08-12，施行日 2026-08-12。

> 第六条　村（居）民委员会在乡（镇）人民政府、街道办事处的指导、支持和帮助下，组织开展本村（社区）生活垃圾的清扫、分类、收集、贮存、运输及利用工作。
> （一）通过村（居）民会议，修改完善村规民约（居民公约），建立生活垃圾分类及资源化利用工作制度，将生活垃圾分类及资源化利用工作纳入其中，对农村生活垃圾管理的义务和奖惩等作出约定；
> （二）制定本村（社区）生活垃圾分类及资源化利用工作具体落实措施；
> （三）组建保洁员队伍，制定保洁员工作职责，并监督实施；配备生活垃圾清扫、分类、投放、收集、运输、处置的设备和工具；
> （四）开展环境卫生治理工作，保持村容整洁卫生，建设生活垃圾分类贮存场所；
> （五）充分发挥网格员制度优势，对单位、家庭和个人开展生活垃圾分类及资源化利用工作情况进行监督、指导；
> （六）法律法规规定的生活垃圾分类及资源化利用工作的其他事项。

[第 6 条 · 村规民约或居民公约中的生活垃圾管理制度 · 查看 Lean 形式化](铁岭市农村生活垃圾分类及资源化利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村规民约或居民公约中的生活垃圾管理制度。通过村（居）民会议完善村规民约或居民公约，建立并纳入分类及资源化利用制度，约定管理义务和奖惩 -/
def villageCovenantProcess (residentMeeting revisedCovenant establishesSystem
    incorporatesSystem statesDuties statesRewardsAndPenalties : Bool) : Bool :=
  residentMeeting && revisedCovenant && establishesSystem && incorporatesSystem &&
    statesDuties && statesRewardsAndPenalties

theorem villageCovenantRequiresResidentMeeting :
    villageCovenantProcess false true true true true true = false := by decide

example : villageCovenantProcess true true true true true true = true := by decide
example : villageCovenantProcess true true true true false true = false := by decide
```

</details>

> 第十六条　任何单位和个人都有权对违反本条例的行为进行劝阻、举报和投诉。
> 县（市、区）人民政府住房和城乡建设行政主管部门、乡（镇）人民政府、街道办事处，应当建立举报投诉制度，公布举报投诉电话、信箱和电子邮箱等。
> 接到举报的机关应当依法及时处理，并对举报人的相关信息予以保密；对实名举报并查证属实的，给予表扬和奖励。

[第 16 条 · 举报的处理与表扬奖励 · 查看 Lean 形式化](铁岭市农村生活垃圾分类及资源化利用管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报的处理与表扬奖励。受理机关依法及时处理且保密；对实名举报且查证属实的给予表扬和奖励 -/
structure ReportDuties where
  handlePromptly : Bool
  maintainConfidentiality : Bool
  commendAndReward : Bool
deriving DecidableEq

def receivedReportDuties (realName verified : Bool) : ReportDuties :=
  ⟨true, true, realName && verified⟩

theorem unverifiedReportStillHandledConfidentially :
    receivedReportDuties true false = ⟨true, true, false⟩ := by decide

example : receivedReportDuties true true = ⟨true, true, true⟩ := by decide
example : receivedReportDuties false true = ⟨true, true, false⟩ := by decide
```

</details>

> 第十八条　本条例未规定法律责任的行为，法律法规有相关规定的，从其规定。

[第 18 条 · 未设法律责任时的适用规则 · 查看 Lean 形式化](铁岭市农村生活垃圾分类及资源化利用管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未设法律责任时的适用规则。条例未规定该行为的法律责任且法律法规有相关规定时，从其规定 -/
def applyExternalLiabilityRule (localLiabilitySpecified externalProvisionApplies : Bool) : Bool :=
  !localLiabilitySpecified && externalProvisionApplies

theorem noFallbackWithoutApplicableExternalRule (localLiabilitySpecified : Bool) :
    applyExternalLiabilityRule localLiabilitySpecified false = false := by
  cases localLiabilitySpecified <;> decide

example : applyExternalLiabilityRule false true = true := by decide
example : applyExternalLiabilityRule true true = false := by decide
```

</details>

### [铁岭市城市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973)

索引公布日 2025-04-03，施行日 2025-05-01。

> 第十二条　待建土地、空闲厂区、边角空地等闲置场所，经土地使用权人同意，可以设置临时公共停车场。
> 设置临时公共停车场，由市、县（市、区）人民政府组织，住房城乡建设部门负责，会同公安机关交通管理、城市管理、自然资源、发展改革、交通运输、应急管理、消防救援等部门或者单位，通过联席会议等工作协调机制进行审定。

[第 12 条 · 在闲置场所设置临时公共停车场 · 查看 Lean 形式化](铁岭市城市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在闲置场所设置临时公共停车场。闲置场所须有土地使用权人同意，政府组织、住建部门负责并会同有关部门或单位通过协调机制审定 -/
def temporaryLotConditions (idleSite landUseHolderConsent governmentOrganized
    housingDepartmentLed coordinatedApproval : Bool) : Bool :=
  idleSite && landUseHolderConsent && governmentOrganized && housingDepartmentLed && coordinatedApproval

theorem temporaryLotRequiresConsent (idleSite governmentOrganized housingDepartmentLed coordinatedApproval : Bool) :
    temporaryLotConditions idleSite false governmentOrganized housingDepartmentLed coordinatedApproval = false := by
  simp [temporaryLotConditions]

example : temporaryLotConditions true true true true true = true := by decide
example : temporaryLotConditions true true true true false = false := by decide
```

</details>

> 第二十七条　机动车驾驶人驾驶机动车在非禁止停车的道路路边临时停车时，应当紧靠道路右侧，不得妨碍其他车辆、行人通行，且机动车驾驶人不得离车，上下人员或者装卸物品后，立即驶离。

[第 27 条 · 非禁停道路的路边临时停车 · 查看 Lean 形式化](铁岭市城市机动车停车管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非禁停道路的路边临时停车。紧靠道路右侧，不妨碍其他车辆或行人通行，驾驶人留在车内，在上下人或装卸完毕后立即驶离 -/
def temporaryStopComplies (atRightEdge obstructsVehicles obstructsPedestrians
    driverRemains operationFinished promptlyDeparts : Bool) : Bool :=
  atRightEdge && !obstructsVehicles && !obstructsPedestrians && driverRemains &&
    (!operationFinished || promptlyDeparts)

theorem temporaryStopMustNotObstructPedestrians :
    temporaryStopComplies true false true true true true = false := by decide

example : temporaryStopComplies true false false true true true = true := by decide
example : temporaryStopComplies true false false true true false = false := by decide
example : temporaryStopComplies true false false true false false = true := by decide
```

</details>

> 第二十九条　违反本条例第二十六条第一项至第四项和第二十七条关于机动车在公共停车泊位、道路停车泊位停车和临时停车规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
> 机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，由公安机关交通管理部门处一百元罚款，并可以依法将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。公安机关交通管理部门拖车不得向当事人收取费用，并应当及时告知当事人停放地点。

[第 29 条 · 指定停车违法行为的一百元罚款 · 查看 Lean 形式化](铁岭市城市机动车停车管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定停车违法行为的一百元罚款。以违反第二十六条第一至四项或第二十七条为前提，驾驶人不在现场或拒绝立即驶离，并且妨碍车辆或行人通行时，处一百元罚款 -/
def parkingFine (coveredViolation driverPresent refusesImmediateDeparture obstructsPassage : Bool) : Option Nat :=
  if coveredViolation && (!driverPresent || refusesImmediateDeparture) && obstructsPassage
  then some 100
  else none

theorem refusalWithObstructionTriggersFine : parkingFine true true true true = some 100 := by decide

example : parkingFine true false false true = some 100 := by decide
example : parkingFine true false false false = none := by decide
example : parkingFine true true false true = none := by decide
```

</details>

### [铁岭市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4)

索引公布日 2026-08-12，施行日 2026-08-12。

> 第五条　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，所需经费列入同级财政预算。
> 市、县（市、区）人民政府相关主管部门应当按照各自职责加强协作，共同做好文明行为促进工作。
> 乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，确定责任部门和专门人员，推进工作落实。
> 居（村）民委员会应当加强文明行为的宣传、教育和引导，协助做好文明行为促进相关工作。

[第 5 条 · 文明行为促进工作的计划和预算 · 查看 Lean 形式化](铁岭市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作的计划和预算。市、县（市、区）人民政府应将相关工作同时纳入国民经济和社会发展规划、年度计划，并将所需经费列入同级财政预算。 -/
def governmentPlanningCompliant (developmentPlan annualPlan sameLevelBudget : Bool) : Bool :=
  developmentPlan && annualPlan && sameLevelBudget

theorem planningWithoutBudgetFails :
    governmentPlanningCompliant true true false = false := by decide

example : governmentPlanningCompliant true true true = true := by decide
example : governmentPlanningCompliant true false true = false := by decide
```

</details>

> 第十九条　在维护校园秩序方面，自觉遵守下列文明行为规范：
> （一）维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚；
> （二）教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严；
> （三）学生应当学习践行文明礼仪礼节，尊重教师，友爱同学，自觉抵制校园欺凌行为；
> （四）其他维护校园秩序的文明行为规范。

[第 19 条 · 教育工作者维护校园秩序的要求 · 查看 Lean 形式化](铁岭市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育工作者维护校园秩序的要求。教育工作者应加强师德修养、文明教学、关爱学生并尊重学生人格尊严。各项履行情况由个案给定。 -/
def educatorConductCompliant (ethics civilTeaching care respectDignity : Bool) : Bool :=
  ethics && civilTeaching && care && respectDignity

theorem lackOfRespectViolatesEducatorRule (ethics civilTeaching care : Bool) :
    educatorConductCompliant ethics civilTeaching care false = false := by
  simp [educatorConductCompliant]

example : educatorConductCompliant true true true true = true := by decide
example : educatorConductCompliant true true true false = false := by decide
```

</details>

> 第二十二条　市、县（市、区）人民政府及有关部门，应当建立健全下列文明行为表彰激励机制：
> （一）志愿服务激励机制。对在志愿服务事业发展中作出突出贡献的志愿者、志愿服务组织予以表彰、奖励；
> （二）慈善公益激励机制。对从事慈善公益活动表现突出的，按照有关规定予以奖励；
> （三）见义勇为激励机制。落实见义勇为伤亡人员保护、优待、抚恤补助政策，尊重、保护、帮助和奖励见义勇为人员；
> （四）法律、法规规定的其他表彰激励机制。

[第 22 条 · 志愿服务表彰与奖励 · 查看 Lean 形式化](铁岭市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务表彰与奖励。市、县（市、区）人民政府及有关部门对在志愿服务事业发展中作出突出贡献的志愿者或志愿服务组织予以表彰和奖励。突出贡献由外部给定。 -/
def volunteerRecognitionDue (volunteer organization outstandingContribution : Bool) : Bool :=
  (volunteer || organization) && outstandingContribution

theorem outstandingOrganizationQualifies (volunteer : Bool) :
    volunteerRecognitionDue volunteer true true = true := by
  simp [volunteerRecognitionDue]

example : volunteerRecognitionDue true false true = true := by decide
example : volunteerRecognitionDue false true false = false := by decide
example : volunteerRecognitionDue false false true = false := by decide
```

</details>

### [铁岭市新能源发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4)

索引公布日 2026-02-03，施行日 2026-03-01。

> 第二十九条　市、县（市、区）发展改革、自然资源和生态环境等部门应当在各自职责范围内，依法对新能源项目的工程建设、生态环境保护和安全生产以及土地复垦、植被恢复等工作实施监管，加强监管协同，提升监管效能，及时查处违法行为。

[第 29 条 · 新能源项目行政监管 · 查看 Lean 形式化](铁岭市新能源发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新能源项目行政监管。市、县（市、区）有关部门依法在各自职责范围内监管新能源项目的列举事项，同时加强监管协同并及时查处违法行为。 -/
inductive SupervisionMatter where
  | construction
  | environmentalProtection
  | workplaceSafety
  | landReclamation
  | vegetationRestoration

def meetsProjectSupervision (withinDuty supervisedLawfully coordinated violation
    handledTimely : SupervisionMatter → Bool) : Prop :=
  ∀ matter, withinDuty matter = true →
    supervisedLawfully matter = true ∧ coordinated matter = true ∧
      (violation matter = true → handledTimely matter = true)

theorem violationRequiresTimelyHandling
    (withinDuty supervisedLawfully coordinated violation handledTimely :
      SupervisionMatter → Bool)
    (matter : SupervisionMatter)
    (h : meetsProjectSupervision withinDuty supervisedLawfully coordinated violation handledTimely)
    (assigned : withinDuty matter = true) (found : violation matter = true) :
    handledTimely matter = true :=
  (h matter assigned).2.2 found

example : meetsProjectSupervision (fun _ => true) (fun _ => true) (fun _ => true)
    (fun _ => true) (fun _ => true) :=
  fun _ _ => ⟨rfl, rfl, fun _ => rfl⟩

example : ¬ meetsProjectSupervision (fun _ => true) (fun _ => true) (fun _ => true)
    (fun _ => true) (fun _ => false) := by
  intro supervision
  cases violationRequiresTimelyHandling _ _ _ _ _ .landReclamation supervision rfl rfl
```

</details>

> 第四十条　本条例自2026年3月1日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [铁岭市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a)

索引公布日 2023-10-16，施行日 2023-12-01。

> 第二十六条　公安、交通主管部门应当根据气象主管机构对城市道路、高速公路和城市轨道交通沿线的天气实况监测和预报预警信息，及时调整交通疏导和管制措施，避免和减轻气象灾害对道路交通的影响。

[第 26 条 · 依据气象信息调整交通措施 · 查看 Lean 形式化](铁岭市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依据气象信息调整交通措施。公安、交通主管部门应当根据气象主管机构对规定交通线路的天气实况监测和预报预警信息，及时调整交通疏导和管制措施。 -/
inductive TrafficAuthority where
  | publicSecurity
  | transport
  | other
  deriving DecidableEq

inductive RouteKind where
  | urbanRoad
  | expressway
  | urbanRail
  | other
  deriving DecidableEq

def weatherArticleApplies (authority : TrafficAuthority) (route : RouteKind) : Prop :=
  (authority = .publicSecurity ∨ authority = .transport) ∧
    (route = .urbanRoad ∨ route = .expressway ∨ route = .urbanRail)

def satisfiesWeatherAdjustment (authority : TrafficAuthority) (route : RouteKind)
    (usesMeteorologicalInformation timelyGuidance timelyControl : Bool) : Prop :=
  weatherArticleApplies authority route →
    usesMeteorologicalInformation = true ∧ timelyGuidance = true ∧ timelyControl = true

theorem guidanceAloneIsInsufficient (authority : TrafficAuthority) (route : RouteKind)
    (h : weatherArticleApplies authority route) :
    ¬ satisfiesWeatherAdjustment authority route true true false := by
  intro adjustment
  cases (adjustment h).2.2

example : satisfiesWeatherAdjustment .transport .urbanRoad true true true :=
  fun _ => ⟨rfl, rfl, rfl⟩

example : ¬ satisfiesWeatherAdjustment .publicSecurity .expressway true true false :=
  guidanceAloneIsInsufficient .publicSecurity .expressway ⟨Or.inl rfl, Or.inr (Or.inl rfl)⟩
```

</details>

### [铁岭市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35)

国家库镜像公布日 2024-06-12，施行日 2024-07-01。

> 第三十八条　业主委员会会议由主任召集和主持，主任因故不能履行职责，可以委托副主任召集。
> 三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的，应当召开业主委员会会议。业主委员会会议每年至少召开一次。
> 召开业主委员会会议，应当有过半数委员出席。业主委员会作出决定应当经全体委员半数以上同意。
> 业主委员会的决定应当自决定作出之日起三日内，在物业管理区域内显著位置进行不少于七日的公告。
> 业主委员会委员不能委托代理人参加会议。

[第 38 条 · 业主委员会会议 · 查看 Lean 形式化](铁岭市物业管理条例.lean#L12)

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

### [铁岭市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683)

索引公布日 2020-05-18，施行日 2020-08-01。

> 第七条　电动车所有人应当在规定时间内持下列材料，向公安机关交通管理部门申请办理登记：
> （一）电动车所有人的身份证明；
> （二）购车发票等车辆来源证明；
> （三）车辆出厂合格证明；
> （四）申请残疾人电动轮椅车登记的，需要提供《中华人民共和国残疾人证》和县级以上医院对其具有驾驶体能的相关证明；
> （五）法律法规规定应当提交的其他证明、凭证。

[第 7 条 · 登记申请的材料 · 查看 Lean 形式化](铁岭市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记申请的材料。所有人身份证明、车辆来源及出厂合格证明和依法要求的其他材料按规定提交；残疾人电动轮椅车另需残疾人证和县级以上医院出具的驾驶体能相关证明 -/
def registrationMaterialsComplete (identity origin factory otherRequired wheelchair disabilityCard fitnessEvidence : Bool) : Bool :=
  identity && origin && factory && otherRequired && (!wheelchair || (disabilityCard && fitnessEvidence))

theorem wheelchairNeedsFitnessEvidence :
    registrationMaterialsComplete true true true true true true false = false := by decide

example : registrationMaterialsComplete true true true true true true true = true := by decide
example : registrationMaterialsComplete true true true true false false false = true := by decide
example : registrationMaterialsComplete true false true true false false false = false := by decide
```

</details>

> 第九条　邮政、快递、环卫等专用电动车需要加装载物车箱和遮雨蓬的，应当按照规定的外形尺寸、箱体颜色等标准加装，经公安机关交通管理部门查验同意后，方可申请办理登记、备案。

[第 9 条 · 专用电动车加装后的登记、备案申请条件 · 查看 Lean 形式化](铁岭市电动车管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专用电动车加装后的登记、备案申请条件。对需加装载物车箱和遮雨蓬的邮政、快递、环卫等专用电动车，加装须符合有关标准并经公安交管部门查验同意 -/
def meetsEquipmentApplicationCondition (installationMeetsStandards trafficApproval : Bool) : Bool :=
  installationMeetsStandards && trafficApproval

theorem equipmentRequiresTrafficApproval (installationMeetsStandards : Bool) :
    meetsEquipmentApplicationCondition installationMeetsStandards false = false := by
  cases installationMeetsStandards <;> decide

example : meetsEquipmentApplicationCondition true true = true := by decide
example : meetsEquipmentApplicationCondition false true = false := by decide
```

</details>

> 第十一条　电动车应当在规定位置悬挂公安机关交通管理部门核发的号牌、临时号牌后，方可上道路行驶。

[第 11 条 · 第十一条全文 · 查看 Lean 形式化](铁岭市电动车管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条全文。电动车上道路行驶前，须在规定位置悬挂公安机关交通管理部门核发的号牌或临时号牌。 -/
inductive Plate where
  | regular
  | temporary
  | absent

def satisfiesRoadUsePlateRequirement (plate : Plate)
    (issuedByTrafficPolice displayedAtRequiredPosition : Bool) : Bool :=
  match plate with
  | .regular | .temporary => issuedByTrafficPolice && displayedAtRequiredPosition
  | .absent => false

theorem temporaryPlateHasSameConditions (issued positioned : Bool) :
    satisfiesRoadUsePlateRequirement .temporary issued positioned =
      satisfiesRoadUsePlateRequirement .regular issued positioned := rfl

example : satisfiesRoadUsePlateRequirement .temporary true true = true := by decide
example : satisfiesRoadUsePlateRequirement .regular false true = false := by decide
example : satisfiesRoadUsePlateRequirement .temporary true false = false := by decide
example : satisfiesRoadUsePlateRequirement .absent true true = false := by decide
```

</details>

> 第二十七条　本条例施行之前购买（以开具发票时间为准）的电动车，所有人应当在本条例施行之日起6个月内，向居住地所在辖区公安机关交通管理部门申请登记、备案，逾期不申请登记、备案的，不得上道路行驶。

[第 27 条 · 施行前购车的登记、备案过渡期 · 查看 Lean 形式化](铁岭市电动车管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行前购车的登记、备案过渡期。以发票时间确定是否属施行前购车；施行之日起六个月内须向居住地辖区公安交管部门申请，逾期未申请不得上道路行驶 -/
def barredByTransitionRule (invoicePredatesEffectiveDate pastSixMonthDeadline timelyApplicationInHomeJurisdiction : Bool) : Bool :=
  invoicePredatesEffectiveDate && pastSixMonthDeadline && !timelyApplicationInHomeJurisdiction

theorem preEffectiveVehicleAfterDeadline (timelyApplicationInHomeJurisdiction : Bool) :
    barredByTransitionRule true true timelyApplicationInHomeJurisdiction =
      !timelyApplicationInHomeJurisdiction := by
  cases timelyApplicationInHomeJurisdiction <;> decide

example : barredByTransitionRule true true false = true := by decide
example : barredByTransitionRule true false false = false := by decide
example : barredByTransitionRule false true false = false := by decide
```

</details>

### [铁岭市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd)

索引公布日 2026-08-12，施行日 2026-08-12。

> 第九条　畜禽养殖专业户、养殖散户对染疫畜禽及其粪便、尸体等废弃物，应当依法进行无害化处理，不得随意处置。

[第 9 条 · 第九条全文 · 查看 Lean 形式化](铁岭市畜禽养殖污染防治条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条全文。畜禽养殖专业户、养殖散户处理染疫畜禽及其粪便、尸体等废弃物，须依法进行无害化处理且不得随意处置。 -/
inductive Keeper where
  | specializedHousehold
  | smallholder
  | other

def isCoveredKeeper : Keeper → Bool
  | .specializedHousehold | .smallholder => true
  | .other => false

def meetsArticle9 (keeper : Keeper)
    (coveredLivestockOrWaste lawfullyRenderedHarmless disposedArbitrarily : Bool) : Bool :=
  !(isCoveredKeeper keeper && coveredLivestockOrWaste) ||
    (lawfullyRenderedHarmless && !disposedArbitrarily)

theorem arbitraryDisposalViolatesArticle9 (keeper : Keeper)
    (covered : isCoveredKeeper keeper = true) (treated : Bool) :
    meetsArticle9 keeper true treated true = false := by
  simp [meetsArticle9, covered]

example : meetsArticle9 .smallholder true true false = true := by decide
example : meetsArticle9 .specializedHousehold true false false = false := by decide
example : meetsArticle9 .specializedHousehold true true true = false := by decide
example : meetsArticle9 .other true false true = true := by decide
```

</details>

> 第十四条　因畜牧业发展规划、国土空间规划调整以及划定禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合整治，确需关闭或者搬迁现有畜禽养殖场所，致使其遭受经济损失的，应当依法予以补偿。

[第 14 条 · 行政补偿要件 · 查看 Lean 形式化](铁岭市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政补偿要件。符合本条列举事由且确需关闭或者搬迁现有场所，并因此遭受经济损失的，应依法补偿。 -/
def compensationRequired (statutoryCause closureNecessary relocationNecessary lossCaused : Bool) : Bool :=
  statutoryCause && (closureNecessary || relocationNecessary) && lossCaused

theorem compensationRequired_iff (statutoryCause closureNecessary relocationNecessary lossCaused : Bool) :
    compensationRequired statutoryCause closureNecessary relocationNecessary lossCaused = true ↔
      statutoryCause = true ∧
        (closureNecessary = true ∨ relocationNecessary = true) ∧ lossCaused = true := by
  simp [compensationRequired, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : compensationRequired true true false true = true := by decide
example : compensationRequired true false true true = true := by decide
example : compensationRequired true true false false = false := by decide
example : compensationRequired false true false true = false := by decide
example : compensationRequired true false false true = false := by decide
```

</details>

### [铁岭莲花湖国家湿地公园保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9)

索引公布日 2019-04-04，施行日 2019-04-04。

> 第一条　为加强对铁岭莲花湖国家湿地公园(以下简称湿地公园）的保护和管理，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 第一条全文 · 查看 Lean 形式化](铁岭莲花湖国家湿地公园保护管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一条全文。以加强铁岭莲花湖国家湿地公园的保护和管理为制定目的，根据有关法律、法规并结合本市实际。 -/
def reflectsStatedEnactmentRationale
    (protectsLianhuaLake managesLianhuaLake basedOnRelevantLaw accountsForTieling : Bool) :
    Bool :=
  protectsLianhuaLake && managesLianhuaLake && basedOnRelevantLaw && accountsForTieling

theorem protectionAloneIsIncomplete (legalBasis localCircumstances : Bool) :
    reflectsStatedEnactmentRationale true false legalBasis localCircumstances = false := by
  cases legalBasis <;> cases localCircumstances <;> decide

example : reflectsStatedEnactmentRationale true true true true = true := by decide
example : reflectsStatedEnactmentRationale true false true true = false := by decide
example : reflectsStatedEnactmentRationale true true true false = false := by decide
```

</details>

> 第十二条　在湿地公园从事下列建设活动，须经市林业行政主管部门审核后，方可依法办理有关手续：
> （一）设置游船路线（含码头、景观等设施）。
> （二）设置雕塑、塑像、大型标志物及构筑桥梁。
> （三）设置大型广告牌等户外设施。
> （四）设立商业服务网点。
> （五）其他建设活动。

[第 12 条 · 湿地公园内所列建设活动的审核程序 · 查看 Lean 形式化](铁岭莲花湖国家湿地公园保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地公园内所列建设活动的审核程序。在公园内设置商业服务网点、大型广告牌等户外设施及条文规定的其他建设活动，须先经市林业行政主管部门审核，再依法办理有关手续 -/
def constructionMeetsReviewCondition (insidePark coveredConstruction municipalForestryReviewed : Bool) : Bool :=
  !(insidePark && coveredConstruction) || municipalForestryReviewed

theorem parkConstructionRequiresForestryReview :
    constructionMeetsReviewCondition true true false = false := by decide

example : constructionMeetsReviewCondition true true true = true := by decide
example : constructionMeetsReviewCondition false true false = true := by decide
```

</details>

> 第十五条　除国家另有规定外，湿地公园禁止下列行为：
> （一）开（围）垦、填埋湿地，排放湿地水资源。
> （二）挖沙、采矿。
> （三）倾倒有毒有害物质、废弃物、垃圾。
> （四）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等任何不符合湿地公园主体功能定位的开发建设活动。
> （五）捡拾鸟卵或者非法收售鸟卵。
> （六）猎捕受保护的野生动物，破坏候鸟等野生动物繁殖、栖息地或者鱼类洄游通道。
> （七）引进可能造成湿地公园生态环境破坏的外来物种。
> （八）砍伐、移出、损毁树木，损坏绿地。
> （九）擅自放牧、捕捞、挖塘、挖沟、筑坝、取土、取水、排污。
> （十）擅自进行种植、养殖或者放生活动。
> （十一）在景观物上涂写、刻划、张贴。
> （十二）损坏游览设备等公共服务设施和其他设施。
> （十三）野外用火，在禁烟场所吸烟。
> （十四）擅自移动或者破坏湿地公园的界碑、界桩、标志牌。
> （十五）其他破坏湿地公园的行为。

[第 15 条 · 湿地公园景观物和公共服务设施保护 · 查看 Lean 形式化](铁岭莲花湖国家湿地公园保护管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地公园景观物和公共服务设施保护。在湿地公园内，除国家另有规定外，禁止在景观物上涂写、刻划、张贴，以及损坏游览设备等公共服务设施和其他设施 -/
def visitorConductProhibited (insidePark nationalException altersLandscapeObject damagesFacility : Bool) : Bool :=
  insidePark && !nationalException && (altersLandscapeObject || damagesFacility)

theorem nationalExceptionToVisitorFacilityBan (insidePark altersLandscapeObject damagesFacility : Bool) :
    visitorConductProhibited insidePark true altersLandscapeObject damagesFacility = false := by
  simp [visitorConductProhibited]

example : visitorConductProhibited true false false true = true := by decide
example : visitorConductProhibited true false true false = true := by decide
example : visitorConductProhibited true false false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [铁岭市人民代表大会及其常务委员会立法条例](原文/铁岭市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 13 条 · 公示公开要求](条文补录2401.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 16 条 · 任一情形](条文补录001.lean#L14) · [17](铁岭市人民代表大会及其常务委员会立法条例.lean#L11) · [第 18 条 · 阶段义务](条文补录501.lean#L15) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 21 条 · 义务](行为规范001.lean#L23) · [第 22 条 · 条件许可行为](条文补录901.lean#L12) · [第 23 条 · 征求职责核对](条文补录2801.lean#L13) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 28 条 · 派员职责核对](条文补录2801.lean#L26) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 32 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 36 条 · 条件义务](条文补录401.lean#L15) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 38 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 40 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 42 条 · 阶段义务](条文补录501.lean#L28) · [第 43 条 · 条件许可行为](条文补录901.lean#L38) · [第 44 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 45 条 · 派员职责核对](条文补录2801.lean#L39) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 47 条 · 条件义务](条文补录401.lean#L28) · [第 48 条 · 阶段义务](条文补录501.lean#L41) · [第 49 条 · 报告报送要求](条文补录2401.lean#L24) · [第 50 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 51 条 · 数量下限](条文补录101.lean#L26) · [第 52 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 54 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 55 条 · 过半数](条文补录101.lean#L38) · [第 56 条 · 可选决策程序](条文补录3101.lean#L96) · [第 57 条 · 可选办理方式](条文补录3101.lean#L110) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 59 条 · 登记备案要求](条文补录2401.lean#L37) · [第 60 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 61 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 62 条 · 过半数](条文补录101.lean#L53) · [第 63 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 64 条 · 条件许可行为](条文补录901.lean#L51) · [第 65 条 · 列举情形之一](条文补录301.lean#L14) · [第 66 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 67 条 · 并列行为核对](条文补录2301.lean#L26) · [第 68 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [69](铁岭市人民代表大会及其常务委员会立法条例.lean#L40) · [第 70 条 · 条件义务](条文补录401.lean#L41) · [第 71 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 72 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 73 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 74 条 · 决定审批主体](条文补录2201.lean#L25) · [第 75 条 · 报告报送要求](条文补录2401.lean#L50) · [第 76 条 · 何时开始施行](条文补录14201.lean#L14) |
| [铁岭市农村生活垃圾分类及资源化利用管理条例](原文/铁岭市农村生活垃圾分类及资源化利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [6](铁岭市农村生活垃圾分类及资源化利用管理条例.lean#L11) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 9 条 · 并列义务](条文补录401.lean#L54) · [第 10 条 · 制定文件](条文补录1601.lean#L12) · [第 11 条 · 普遍禁止](条文补录701.lean#L14) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [16](铁岭市农村生活垃圾分类及资源化利用管理条例.lean#L33) · [第 17 条 · 另有规定转致核对](条文补录3301.lean#L12) · [18](铁岭市农村生活垃圾分类及资源化利用管理条例.lean#L55) · [第 19 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 20 条 · 何时开始施行](条文补录14201.lean#L28) |
| [铁岭市城市机动车停车管理条例](原文/铁岭市城市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录15002.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 并列两项任务](条文补录1101.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L41) · [第 9 条 · 义务](行为规范001.lean#L45) · [第 10 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 11 条 · 主语或事项与履行记录](条文补录15001.lean#L12) · [12](铁岭市城市机动车停车管理条例.lean#L11) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 15 条 · 组织活动](条文补录1701.lean#L12) · [第 16 条 · 并列义务](条文补录401.lean#L93) · [第 17 条 · 期限余量](数值规则.lean#L26) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 19 条 · 分项义务](条文补录301.lean#L36) · [第 20 条 · 分句条件义务](条文补录601.lean#L40) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 22 条 · 分项禁止](条文补录301.lean#L58) · [第 23 条 · 制定文件](条文补录1601.lean#L51) · [第 24 条 · 鼓励事项](条文补录1501.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L83) · [第 26 条 · 分项义务](条文补录301.lean#L104) · [27](铁岭市城市机动车停车管理条例.lean#L28) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L65) · [29](铁岭市城市机动车停车管理条例.lean#L45) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 31 条 · 法律法规转致](条文补录1001.lean#L65) · [第 32 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L238) |
| [铁岭市文明行为促进条例](原文/铁岭市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [5](铁岭市文明行为促进条例.lean#L11) · [第 6 条 · 办理程度核对](条文补录2501.lean#L13) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 18 条 · 首项核对办理规定](条文补录17501.lean#L33) · [19](铁岭市文明行为促进条例.lean#L28) · [第 20 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 21 条 · 首项核对政策支持](条文补录17501.lean#L54) · [22](铁岭市文明行为促进条例.lean#L47) · [第 23 条 · 周期办理](条文补录1201.lean#L52) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 26 条 · 并列两项任务](条文补录1101.lean#L26) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 29 条 · 首项明确行为的行使权利](条文补录18401.lean#L11) · [第 30 条 · 责任转致核对](条文补录3301.lean#L26) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 33 条 · 何时开始施行](条文补录14201.lean#L56) |
| [铁岭市新能源发展促进条例](原文/铁岭市新能源发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 并列三项任务](条文补录1101.lean#L39) · [第 7 条 · 并列三项任务](条文补录1101.lean#L52) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 周期办理](条文补录1201.lean#L65) · [第 10 条 · 征求职责核对](条文补录2801.lean#L65) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 13 条 · 层级履行核对](条文补录4701.lean#L13) · [第 14 条 · 并列三项任务](条文补录1101.lean#L65) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 17 条 · 支持事项](条文补录1501.lean#L26) · [第 18 条 · 并列两项任务](条文补录1101.lean#L78) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L52) · [第 21 条 · 并列三项任务](条文补录1101.lean#L91) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 24 条 · 层级履行核对](条文补录4701.lean#L43) · [第 25 条 · 义务](行为规范001.lean#L56) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 27 条 · 规定要求核对](条文补录1401.lean#L65) · [第 28 条 · 标准规范核对](条文补录1401.lean#L78) · [29](铁岭市新能源发展促进条例.lean#L11) · [第 30 条 · 普遍禁止](条文补录701.lean#L66) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 32 条 · 义务](行为规范001.lean#L60) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 34 条 · 条件义务](条文补录401.lean#L106) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 37 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 39 条 · 法律法规转致](条文补录1001.lean#L104) · [40](施行日期.lean#L1) |
| [铁岭市气象灾害防御条例](原文/铁岭市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L142) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 并列三项任务](条文补录1101.lean#L104) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 9 条 · 层级履行核对](条文补录4701.lean#L58) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 12 条 · 会同办理](条文补录1201.lean#L78) · [第 13 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 14 条 · 加强工作](条文补录1701.lean#L25) · [第 15 条 · 并列两项任务](条文补录1101.lean#L117) · [第 16 条 · 及时办理](条文补录1201.lean#L91) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 19 条 · 普遍禁止](条文补录701.lean#L92) · [第 20 条 · 义务与禁止](条文补录601.lean#L79) · [第 21 条 · 结合情形核对](条文补录2701.lean#L25) · [第 22 条 · 义务](行为规范001.lean#L67) · [第 23 条 · 义务](行为规范001.lean#L71) · [第 24 条 · 义务](行为规范001.lean#L75) · [第 25 条 · 义务](行为规范001.lean#L79) · [26](铁岭市气象灾害防御条例.lean#L11) · [第 27 条 · 周期办理](条文补录1201.lean#L104) · [第 28 条 · 罚款上限](条文补录101.lean#L87) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 31 条 · 何时开始施行](条文补录001.lean#L251) |
| [铁岭市物业管理条例](原文/铁岭市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L159) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 7 条 · 村居委员会职责](条文补录701.lean#L105) · [第 8 条 · 义务](行为规范001.lean#L86) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 11 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L90) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 14 条 · 日数余量](条文补录001.lean#L264) · [第 15 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 20 条 · 日数余量](条文补录001.lean#L277) · [第 21 条 · 阶段义务](条文补录501.lean#L93) · [第 22 条 · 义务](行为规范001.lean#L94) · [第 23 条 · 办理管理主体](条文补录2201.lean#L38) · [第 24 条 · 主体许可行为](条文补录901.lean#L64) · [第 25 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 26 条 · 分项义务](条文补录301.lean#L176) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 28 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 29 条 · 日数余量](条文补录001.lean#L299) · [第 30 条 · 清单义务适用](条文补录2001.lean#L13) · [第 31 条 · 数量下限](条文补录101.lean#L101) · [第 32 条 · 日数余量](条文补录001.lean#L313) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 34 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 35 条 · 列举情形之一](条文补录301.lean#L199) · [第 36 条 · 日数余量](条文补录001.lean#L328) · [第 37 条 · 分项义务](条文补录301.lean#L219) · [38](铁岭市物业管理条例.lean#L12) · [第 39 条 · 日数余量](条文补录001.lean#L350) · [第 40 条 · 分项禁止](条文补录301.lean#L245) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 42 条 · 数量下限](条文补录101.lean#L119) · [第 43 条 · 日数余量](条文补录001.lean#L371) · [第 44 条 · 任一情形](条文补录001.lean#L386) · [第 45 条 · 日数余量](条文补录001.lean#L403) · [第 46 条 · 日数余量](条文补录001.lean#L419) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 50 条 · 数量下限](条文补录101.lean#L140) · [第 51 条 · 清单权利适用](条文补录2001.lean#L27) · [第 52 条 · 依法许可事项核对](条文补录14803.lean#L12) · [第 53 条 · 数量上限](条文补录101.lean#L154) · [第 54 条 · 条件义务](条文补录401.lean#L132) · [第 55 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 56 条 · 分句条件义务](条文补录601.lean#L105) · [第 57 条 · 分项禁止](条文补录301.lean#L270) · [第 58 条 · 日数余量](条文补录001.lean#L434) · [第 59 条 · 分句条件义务](条文补录601.lean#L118) · [第 60 条 · 数量下限](条文补录101.lean#L168) · [第 61 条 · 义务](行为规范001.lean#L98) · [第 62 条 · 组织职责核对](条文补录2801.lean#L78) · [第 63 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 64 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 65 条 · 义务](行为规范001.lean#L102) · [第 66 条 · 义务](行为规范001.lean#L106) · [第 67 条 · 分句条件义务](条文补录601.lean#L131) · [第 68 条 · 并列行为核对](条文补录2301.lean#L40) · [第 69 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 70 条 · 周期办理](条文补录1201.lean#L117) · [第 71 条 · 并列义务](条文补录401.lean#L145) · [第 72 条 · 办理管理主体](条文补录2201.lean#L51) · [第 73 条 · 分句条件义务](条文补录601.lean#L157) · [第 74 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 75 条 · 罚款区间](条文补录001.lean#L449) · [第 76 条 · 罚款区间](条文补录001.lean#L466) · [第 77 条 · 罚款区间](条文补录001.lean#L483) · [第 78 条 · 罚款区间](条文补录001.lean#L500) · [第 79 条 · 同版引款前件](条文补录10201.lean#L12) · [第 80 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 82 条 · 法律法规转致](条文补录1001.lean#L130) · [第 83 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 84 条 · 何时开始施行](条文补录001.lean#L517) |
| [铁岭市电动车管理条例](原文/铁岭市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 标准规范核对](条文补录1401.lean#L91) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [7](铁岭市电动车管理条例.lean#L11) · [第 8 条 · 完整前件与排除分支](条文补录14802.lean#L11) · [9](铁岭市电动车管理条例.lean#L31) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [11](铁岭市电动车管理条例.lean#L73) · [第 12 条 · 普遍禁止](条文补录701.lean#L118) · [第 13 条 · 义务](行为规范001.lean#L113) · [第 14 条 · 鼓励事项](条文补录1501.lean#L68) · [第 15 条 · 年满周岁](条文补录101.lean#L182) · [第 16 条 · 分项义务](条文补录301.lean#L299) · [第 17 条 · 年满周岁](条文补录101.lean#L194) · [第 18 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 19 条 · 条件禁止](条文补录401.lean#L158) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L171) · [第 23 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 24 条 · 罚款区间](数值规则.lean#L52) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 26 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [27](铁岭市电动车管理条例.lean#L46) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 29 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 30 条 · 制定编制主体](条文补录2201.lean#L64) · [第 31 条 · 何时开始施行](条文补录001.lean#L530) |
| [铁岭市畜禽养殖污染防治条例](原文/铁岭市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 并列四项任务](条文补录1101.lean#L130) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 鼓励事项](条文补录1501.lean#L82) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L64) · [9](铁岭市畜禽养殖污染防治条例.lean#L41) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 周期办理](条文补录1201.lean#L130) · [第 12 条 · 及时办理](条文补录1201.lean#L143) · [第 13 条 · 制定文件](条文补录1601.lean#L129) · [14](铁岭市畜禽养殖污染防治条例.lean#L11) · [第 15 条 · 罚款区间](数值规则.lean#L67) · [第 16 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 17 条 · 法律法规转致](条文补录1001.lean#L156) · [第 18 条 · 何时开始施行](条文补录14201.lean#L70) |
| [铁岭莲花湖国家湿地公园保护管理条例](原文/铁岭莲花湖国家湿地公园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9) | 24 | [1](铁岭莲花湖国家湿地公园保护管理条例.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L120) · [第 7 条 · 义务](行为规范001.lean#L124) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 规定要求核对](条文补录1401.lean#L104) · [第 11 条 · 及时办理](条文补录1201.lean#L156) · [12](铁岭莲花湖国家湿地公园保护管理条例.lean#L11) · [第 13 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [15](铁岭莲花湖国家湿地公园保护管理条例.lean#L30) · [第 16 条 · 数量上限](条文补录101.lean#L209) · [第 17 条 · 必经手续要求](条文补录3501.lean#L27) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 罚款区间](数值规则.lean#L81) · [第 20 条 · 责令事项核对](条文补录2601.lean#L12) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 22 条 · 本项后果与明列前提下的处理依据转引核对](条文补录19301.lean#L10) · [第 23 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 24 条 · 何时开始施行](条文补录14201.lean#L84) |
| [铁岭市城市市容和环境卫生管理条例](原文/铁岭市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 法律法规转致](条文补录1001.lean#L13) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 罚款区间](条文补录001.lean#L31) · [第 9 条 · 罚款区间](条文补录001.lean#L57) · [第 10 条 · 标准规范核对](条文补录1401.lean#L13) · [第 11 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 12 条 · 规划方案核对](条文补录1401.lean#L26) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 14 条 · 标准规范核对](条文补录1401.lean#L39) · [第 15 条 · 罚款区间](条文补录001.lean#L73) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 17 条 · 罚款区间](条文补录001.lean#L95) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 21 条 · 罚款区间](条文补录001.lean#L110) · [第 22 条 · 普遍禁止](条文补录701.lean#L27) · [第 23 条 · 罚款区间](条文补录001.lean#L130) · [第 24 条 · 义务](行为规范001.lean#L30) · [第 25 条 · 倍数罚款](条文补录101.lean#L70) · [第 26 条 · 罚款区间](数值规则.lean#L11) · [第 27 条 · 分句条件义务](条文补录601.lean#L27) · [第 28 条 · 罚款区间](条文补录001.lean#L147) · [第 29 条 · 义务](行为规范001.lean#L34) · [第 30 条 · 罚款区间](条文补录001.lean#L163) · [第 31 条 · 普遍禁止](条文补录701.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L178) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 34 条 · 罚款区间](条文补录001.lean#L200) · [第 35 条 · 及时办理](条文补录1201.lean#L39) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 37 条 · 罚款区间](条文补录001.lean#L224) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 41 条 · 何时开始施行](条文补录14201.lean#L42) |
| [铁岭市城乡规划条例](原文/铁岭市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806609c4813) | 待核 | [原文第 191 行](原文/铁岭市城乡规划条例.md?plain=1#L191) · [节选 · 行为要求](条文节选.lean#L8) |
