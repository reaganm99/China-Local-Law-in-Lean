# 吕梁市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 27 件**　共归档 27 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 931 / 931 个可计条号，其中 904 条涉及具体规则，另有 27 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [吕梁市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c)

索引公布日 2023-09-26，施行日 2023-11-01。

> 第十八条　列入年度建设计划的中小学校、幼儿园，按照下列方式确定建设主体：
> （一）以划拨方式供地的公办中小学校、幼儿园，由政府投资建设或者社会主体捐建。
> （二）以划拨方式供地的非营利性民办中小学校、幼儿园，由建设用地使用权人建设；
> （三）以出让方式供地的中小学校、幼儿园，由建设用地使用权人建设。

[第 18 条 · 年度建设计划中的划拨供地 · 查看 Lean 形式化](吕梁市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度建设计划中的划拨供地。划拨供地的公办学校由政府投资建设或社会主体捐建 -/
def governmentConstructionAllowed (annual allocated publicSchool : Bool) : Bool :=
  annual && allocated && publicSchool

theorem allocatedPublicGovernmentAllowed :
    governmentConstructionAllowed true true true = true := by decide

example : governmentConstructionAllowed false true true = false := by decide
example : governmentConstructionAllowed true false true = false := by decide
```

</details>

### [吕梁市乡村绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb)

索引公布日 2024-04-08，施行日 2024-05-01。

> 第三条　乡村绿化应当坚持保护优先、统一规划、因地制宜、社会参与的原则，促进自然生态与人居环境可持续发展。

[第 3 条 · 乡村绿化原则 · 查看 Lean 形式化](吕梁市乡村绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村绿化原则。乡村绿化同时考虑保护优先、统一规划、因地制宜和社会参与。 -/
def GreeningPrinciples (protection planning localFit participation : Bool) : Prop :=
  protection = true ∧ planning = true ∧ localFit = true ∧ participation = true

theorem participation_required {protection planning localFit participation : Bool}
    (h : GreeningPrinciples protection planning localFit participation) :
    participation = true := h.2.2.2

example : GreeningPrinciples true true true true := by
  unfold GreeningPrinciples
  decide

example : ¬ GreeningPrinciples true true true false := by
  unfold GreeningPrinciples
  decide
```

</details>

> 第十九条　县（市、区）人民政府应当对新造幼林地、未成林地以及其他应当封山育林的林（草）地组织封山育林，公布封育范围和封育期限，设立封育标志，落实封育措施。

[第 19 条 · 县级政府封山育林 · 查看 Lean 形式化](吕梁市乡村绿化条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级政府封山育林。新造幼林地、未成林地及其他应封育林草地触发组织封育、公布范围及期限、设标和落实措施的义务。 -/
def ClosureDuty (young immature otherEligible organized scopePublished
    deadlinePublished marked measuresApplied : Bool) : Prop :=
  (young = true ∨ immature = true ∨ otherEligible = true) →
    organized = true ∧ scopePublished = true ∧ deadlinePublished = true ∧
    marked = true ∧ measuresApplied = true

theorem young_forest_deadline {immature otherEligible organized scopePublished
    deadlinePublished marked measuresApplied : Bool}
    (h : ClosureDuty true immature otherEligible organized scopePublished
      deadlinePublished marked measuresApplied) : deadlinePublished = true :=
  (h (Or.inl rfl)).2.2.1

example : ClosureDuty false true false true true true true true := by
  unfold ClosureDuty
  decide

example : ¬ ClosureDuty false false true true true false true true := by
  unfold ClosureDuty
  decide
```

</details>

### [吕梁市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8)

索引公布日 2024-11-28，施行日 2024-11-28。

> 第三十一条　拟经常务委员会一次审议即交付表决的法规案，在常务委员会分组审议后，法制委员会根据各方面意见进行统一审议，提出审议结果的报告和法规草案修改表决稿，交付表决。

[第 31 条 · 拟一次审议即交付表决的法规案 · 查看 Lean 形式化](吕梁市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拟一次审议即交付表决的法规案。记录分组审议后统一审议交付表决所涉材料 -/
def singleReviewRecord (groupReview unifiedReview report amendedVotingDraft : Bool) : Bool :=
  groupReview && unifiedReview && report && amendedVotingDraft

theorem singleReviewNeedsReport (groups unified draft : Bool) :
    singleReviewRecord groups unified false draft = false := by
  cases groups <;> cases unified <;> rfl

example : singleReviewRecord true true true true = true := rfl
example : singleReviewRecord true true true false = false := rfl
```

</details>

> 第四十一条　法规解释草案经常务委员会会议审议，由市人民代表大会法制委员会根据常务委员会组成人员的意见进行统一审议，提出法规解释草案表决稿。

[第 41 条 · 地方性法规解释草案 · 查看 Lean 形式化](吕梁市人民代表大会及其常务委员会立法程序规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规解释草案。记录常委会会议审议、法制委员会依常委会组成人员意见统一审议和提出表决稿 -/
def interpretationDraftProcedure
    (standingCommitteeReview unifiedReviewBasedOnMemberViews votingDraft : Bool) : Prop :=
  standingCommitteeReview = true ∧ unifiedReviewBasedOnMemberViews = true ∧ votingDraft = true

theorem interpretationDraftProcedureSteps (meeting unified draft : Bool)
    (completed : interpretationDraftProcedure meeting unified draft) :
    meeting = true ∧ draft = true :=
  ⟨completed.1, completed.2.2⟩

example : interpretationDraftProcedure true true true := by
  unfold interpretationDraftProcedure
  decide
example : ¬ interpretationDraftProcedure true false true := by
  unfold interpretationDraftProcedure
  decide
```

</details>

### [吕梁市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8)

国家库镜像公布日 2024-11-27，施行日 2025-05-01。

> 第六条　市、县（市、区）人民政府发展和改革、公安、民政、规划和自然资源、生态环境、城市管理、卫生健康、市场监督管理、行政审批、能源、人民防空、消防救援等部门和机构，按照各自职责，做好住宅物业管理相关工作。

[第 6 条 · 市、县（市、区）住宅物业管理职责 · 查看 Lean 形式化](吕梁市住宅物业管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）住宅物业管理职责。政府有关部门和机构在各自职责范围内做好住宅物业管理相关工作。 -/
def article6Duty (municipalOrCounty listedBody withinRemit : Bool) : Bool :=
  municipalOrCounty && listedBody && withinRemit

theorem propertyWorkWithinRemit :
    article6Duty true true true = true := rfl

example : article6Duty true true false = false := rfl
example : article6Duty false true true = false := rfl
```

</details>

> 第十七条　业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则、选举产生业主委员会之日起成立。

[第 17 条 · 首届业主大会成立 · 查看 Lean 形式化](吕梁市住宅物业管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首届业主大会成立。首次会议表决通过管理规约和大会议事规则并选举产生业主委员会，业主大会自当日起成立。 -/
def article17EstablishmentDate (firstMeetingDate : Nat)
    (conventionPassed rulesPassed committeeElected : Bool) : Option Nat :=
  if conventionPassed && rulesPassed && committeeElected then some firstMeetingDate else none

theorem ownersAssemblyEstablishedOnFirstMeetingDate (day : Nat) :
    article17EstablishmentDate day true true true = some day := rfl

example : article17EstablishmentDate 4 true true true = some 4 := rfl
example : article17EstablishmentDate 4 true false true = none := rfl
```

</details>

> 第三十八条　物业服务人应当在物业服务区域的显著位置公示下列信息：
> （一）物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话；
> （二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
> （三）电梯、消防、监控安防、电力等专业设施设备日常维修保养单位的名称、资质、联系方式和应急处置措施等；
> （四）由物业服务人经营、管理的物业共有部分、共用设施设备的经营与收益情况；
> （五）住宅专项维修资金的使用情况；
> （六）其他依照法律、法规和物业服务合同、管理规约应当公布的信息。
> 前款第一项至第三项信息应当长期公示并及时更新；第四项、第五项信息应当每年至少公示一次，公示时间不得少于六十日。

[第 38 条 · 年度公示期限 · 查看 Lean 形式化](吕梁市住宅物业管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 考察适用项目在一个年度中只安排一次公示的情形。none 表示没有公示。 -/
def meetsRequirement (notice : Option Nat) : Bool :=
  match notice with
  | none => false
  | some days => decide (60 ≤ days)

theorem first_sufficient_duration (days : Nat) :
    (meetsRequirement (some days) = false ∧
      meetsRequirement (some (days + 1)) = true) ↔ days + 1 = 60 := by
  simp [meetsRequirement]
  omega

example : meetsRequirement none = false := by decide
example : meetsRequirement (some 59) = false := by decide
example : meetsRequirement (some 60) = true := by decide
```

</details>

### [吕梁市停车条例](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a)

索引公布日 2022-12-13，施行日 2023-01-01。

> 第三十一条　非机动车驾驶人应当按照标志、标线标明的方向，将非机动车有序停放在非机动车停车设施内。

[第 31 条 · 非机动车停车 · 查看 Lean 形式化](吕梁市停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非机动车停车。停车地点、方向和秩序须同时合规 -/
def nonMotorParkingCompliant (insideFacility correctDirection orderly : Bool) : Bool :=
  insideFacility && correctDirection && orderly

theorem nonMotorParkingRejectsWrongDirection (insideFacility orderly : Bool) :
    nonMotorParkingCompliant insideFacility false orderly = false := by
  cases insideFacility <;> cases orderly <;> decide

example : nonMotorParkingCompliant true true true = true := by decide
example : nonMotorParkingCompliant true true false = false := by decide
```

</details>

> 第三十九条　违反本条例规定，在公共通行区域机动车不按规定停放，公安机关交通管理部门可以指出违法行为，并予以口头警告，责令改正；拒不改正的，按照下列规定处罚：
> 不在停车泊位内停放的，处一百元罚款，并可以拖移车辆到指定地点；
> 在停车泊位内不按规定时间、方向停放的，处一百元罚款，并可以拖移车辆到指定地点；
> （三）在政府设置的免费停车设施内，车辆连续停放超过七十二小时的，处两百元罚款，并可以拖移车辆到指定地点。

[第 39 条 · 第三项罚款条件 · 查看 Lean 形式化](吕梁市停车条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项罚款条件。公共通行区域内机动车在政府设置的免费停车设施连续停放超过七十二小时，经责令仍拒不改正的处两百元罚款 -/
def freeParkingFine (publicPassage governmentFreeParking refusedCorrection : Bool)
    (hours : Nat) : Bool :=
  publicPassage && governmentFreeParking && refusedCorrection && decide (72 < hours)

theorem freeParkingNoFineAtSeventyTwo
    (publicPassage governmentFreeParking refusedCorrection : Bool) :
    freeParkingFine publicPassage governmentFreeParking refusedCorrection 72 = false := by
  cases publicPassage <;> cases governmentFreeParking <;> cases refusedCorrection <;> decide

example : freeParkingFine true true true 73 = true := by decide
example : freeParkingFine true true false 73 = false := by decide
```

</details>

### [吕梁市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce)

索引公布日 2021-08-04，施行日 2021-10-01。

> 第十一条　古树实行分级保护：
> （一）树龄五百年以上的树木为一级古树，实行一级保护；
> （二）树龄三百年以上不满五百年的树木为二级古树，实行 二级保护；
> （三）树龄一百年以上不满三百年的树木为三级古树，实行 三级保护。
> 城市建成区范围内的三级古树实行二级保护，二级古树实行 一级保护。
> 城市建成区范围内树龄八十年以上不满一百年的树木作为古树后续资源，参照古树实行三级保护。
> 名木不受树龄限制，实行一级保护。

[第 11 条 · 古树等级及保护级别 · 查看 Lean 形式化](吕梁市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树等级及保护级别。按树龄分级，并适用建成区上调及名木特别规则 -/
inductive Protection where
  | first | second | third
  deriving DecidableEq

def ancientTreeGrade (age : Nat) : Option Protection :=
  if 500 ≤ age then some .first
  else if 300 ≤ age then some .second
  else if 100 ≤ age then some .third
  else none

def treeProtection (age : Nat) (builtUp notable : Bool) : Option Protection :=
  if notable then some .first
  else
    match ancientTreeGrade age, builtUp with
    | some .second, true => some .first
    | some .third, true => some .second
    | none, true => if 80 ≤ age then some .third else none
    | grade, _ => grade

theorem urbanThirdClassProtection (age : Nat)
    (h : ancientTreeGrade age = some .third) :
    treeProtection age true false = some .second := by
  simp [treeProtection, h]

example : treeProtection 80 true false = some .third := by decide
example : treeProtection 80 false false = none := by decide
example : treeProtection 0 false true = some .first := by decide
```

</details>

> 第二十二条　县（市、区）人民政府应当对认定公布的古树
> 名木保护经费按每年株均不低于一千元列入同级财政预算，市人
> 民政府应当对认定公布的一级古树及名木按每年株均一千元给予补助，统筹用于古树名木资源普查、认定、检查、养护、宣传、
> 培训、科研等费用。古树群的保护经费根据实际需要列入市、县（市、区）财政预算。

[第 22 条 · 已认定公布的单株年度经费 · 查看 Lean 形式化](吕梁市古树名木保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已认定公布的单株年度经费。县级财政预算按每株每年不少于一千元计算，一级古树及名木另适用市级补助 -/
def countyTreeBudgetMeetsFloor (published : Bool) (annualPerTree : Nat) : Prop :=
  published = true → 1000 ≤ annualPerTree

def cityTreeSubsidy (published firstGrade notable : Bool) : Nat :=
  if published && (firstGrade || notable) then 1000 else 0

theorem belowCountyTreeBudgetFloor (annualPerTree : Nat) (h : annualPerTree < 1000) :
    ¬ countyTreeBudgetMeetsFloor true annualPerTree := by
  intro meets
  exact (Nat.not_le_of_gt h) (meets rfl)

example : countyTreeBudgetMeetsFloor true 1000 := by
  unfold countyTreeBudgetMeetsFloor
  decide
example : ¬ countyTreeBudgetMeetsFloor true 999 := by
  unfold countyTreeBudgetMeetsFloor
  decide
example : cityTreeSubsidy true false true = 1000 := by decide
example : cityTreeSubsidy true false false = 0 := by decide
```

</details>

### [吕梁市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973)

索引公布日 2022-12-13，施行日 2023-01-01。

> 第二十七条　因同一个工程项目需砍伐城市大树超过两株，或移植城市大树、实施大修剪超过十株，应当在工程规划设计阶段进行专项论证，采取听证会、公示等形式，就砍伐、移植树木种类和数量、修剪程度等征求公众意见，接受社会监督。

[第 27 条 · 同一工程项目中城市大树砍伐数量的触发条件 · 查看 Lean 形式化](吕梁市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一工程项目中城市大树砍伐数量的触发条件。需砍伐超过两株时，应在工程规划设计阶段专项论证并征求公众意见。 -/
def removalTriggersReview (treeCount : Nat) : Bool :=
  decide (2 < treeCount)

theorem twoRemovalsBelowThreshold : removalTriggersReview 2 = false := by
  decide

example : removalTriggersReview 3 = true := by decide
example : removalTriggersReview 1 = false := by decide
```

</details>

> 第三十六条　本条例所称城市绿化规划，主要指城市绿地系统规划。
> 本条例所称城市绿地，包括公园绿地、防护绿地、广场用地绿地、附属绿地、区域绿地等。
> 本条例所称城市大树，是指除古树名木和古树后备资源外，树龄在二十年以上的城市树木，或者胸径在二十厘米以上的落叶乔木，或者株高六米（地径十八厘米以上）的常绿乔木。

[第 36 条 · 城市大树的树龄和落叶乔木胸径认定路径 · 查看 Lean 形式化](吕梁市城市绿化条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市大树的树龄和落叶乔木胸径认定路径。古树名木和古树后备资源均排除。对其余城市树木，树龄满二十年或属于胸径满二十厘米的落叶乔木，任一情形满足即符合所建模的认定路径。 -/
def qualifiesByAgeOrTrunk (age diameter : Nat)
    (historic reserve deciduous : Bool) : Bool :=
  !historic && !reserve &&
    (decide (20 ≤ age) || (deciduous && decide (20 ≤ diameter)))

theorem reserveTreeExcluded (age diameter : Nat) (historic deciduous : Bool) :
    qualifiesByAgeOrTrunk age diameter historic true deciduous = false := by
  cases historic <;> simp [qualifiesByAgeOrTrunk]

example : qualifiesByAgeOrTrunk 19 20 false false true = true := by decide
example : qualifiesByAgeOrTrunk 19 19 false false true = false := by decide
```

</details>

### [吕梁市城市道路挖掘管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0)

索引公布日 2020-12-01，施行日 2021-01-01。

> 第八条　因工程建设需要挖掘城市道路的单位，应当在每年年底前向市政管理部门申报下一年度挖掘工程计划，市政管理部门根据申报制定城市道路年度建设计划，严格控制重复开挖，同一路段上的不同挖掘工程安排在同一时段内进行，特殊路段挖掘采取非开挖技术。

[第 8 条 · 城市道路挖掘工程年度计划 · 查看 Lean 形式化](吕梁市城市道路挖掘管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路挖掘工程年度计划。同一路段的不同挖掘工程应安排在同一时段进行。 -/
def requiresCoordinatedScheduling (sameSegment distinctProjects : Bool) : Bool :=
  sameSegment && distinctProjects

theorem coordination_requires_same_segment_and_distinct_projects
    (sameSegment distinctProjects : Bool) :
    requiresCoordinatedScheduling sameSegment distinctProjects = true ↔
      sameSegment = true ∧ distinctProjects = true := by
  cases sameSegment <;> cases distinctProjects <;> decide

example : requiresCoordinatedScheduling true true = true := by decide
example : requiresCoordinatedScheduling false true = false := by decide
example : requiresCoordinatedScheduling true false = false := by decide
```

</details>

> 第十三条　城市道路下敷设的管线发生故障需要紧急抢修的，管线单位可以先行挖掘抢修，同时通知市政管理部门和公安交通管理部门，并在二十四小时内按照规定补办手续。

[第 13 条 · 城市道路地下管线紧急抢修后的补办手续 · 查看 Lean 形式化](吕梁市城市道路挖掘管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路地下管线紧急抢修后的补办手续。对本条适用的抢修，补办手续的时限为二十四小时内。经过时间使用非负整数小时。 -/
def meetsFilingDeadline (elapsedHours : Nat) : Prop :=
  elapsedHours ≤ 24

theorem filing_deadline_includes_twenty_four_hours (elapsedHours : Nat)
    (hoursAtMostDeadline : elapsedHours ≤ 24) : meetsFilingDeadline elapsedHours :=
  hoursAtMostDeadline

theorem filing_after_deadline_fails (elapsedHours : Nat) (late : 24 < elapsedHours) :
    ¬ meetsFilingDeadline elapsedHours := by
  exact Nat.not_le_of_gt late

example : meetsFilingDeadline 24 := by unfold meetsFilingDeadline; decide
example : ¬ meetsFilingDeadline 25 := by unfold meetsFilingDeadline; decide
```

</details>

### [吕梁市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0)

索引公布日 2021-09-30，施行日 2021-09-30。

> 第十三条　禁煤区内，禁止新建、扩建燃用高污染燃料设施；除燃煤电厂、集中供热站和原料生产使用企业外，禁止销售、储存、运输、燃用煤炭及其制品。

[第 13 条 · 禁煤区两类活动 · 查看 Lean 形式化](吕梁市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁煤区两类活动。燃用高污染燃料设施的新建和扩建一律禁止，三类主体的例外只针对煤炭及其制品的销售、储存、运输和燃用 -/
inductive CoalActor where
  | coalPlant | centralHeating | productionUse | other

inductive CoalActivity where
  | newHighPollutionFacility | expandedHighPollutionFacility
  | sellCoal | storeCoal | transportCoal | burnCoal

def coalZoneProhibits (inZone : Bool) (actor : CoalActor) (activity : CoalActivity) : Bool :=
  inZone && (match activity with
  | .newHighPollutionFacility | .expandedHighPollutionFacility => true
  | .sellCoal | .storeCoal | .transportCoal | .burnCoal =>
    match actor with
    | .other => true
    | _ => false)

theorem coalExceptionDoesNotCoverFacility (actor : CoalActor) :
    coalZoneProhibits true actor .newHighPollutionFacility = true ∧
    coalZoneProhibits true actor .expandedHighPollutionFacility = true := by
  exact ⟨rfl, rfl⟩

example : coalZoneProhibits true .other .transportCoal = true := rfl
example : coalZoneProhibits true .centralHeating .transportCoal = false := rfl
example : coalZoneProhibits false .other .newHighPollutionFacility = false := rfl
```

</details>

> 第十五条　工业企业应当遵守下列规定，防治大气环境污染；
> （一）不得新建、改建、扩建列入高污染行业退出目录的工业项目；
> （二）不得生产、进口、销售、使用列入淘汰目录的设备和产品；
> （三）不得采用列入淘汰目录的工艺；
> （四）按照有关规定设置大气污染物排放口及其标志、永久性监测点位、采样监测平台，安装和使用自动监测设备，配合生态环境主管部门的实时监督监测；
> （五）重点污染企业采用清洁生产工艺，配套建设除尘、脱
> 硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施；
> （六）在市、县（市、区）人民政府启动重污染天气应急预案后，及时启动重污染天气应急响应操作方案，落实应急减排措施；
> （七）在重污染天气集中出现的季节，严格执行市、县（市、区）人民政府组织实施的错峰生产、施工、运输的规定。

[第 15 条 · 第五项重点污染企业排放控制 · 查看 Lean 形式化](吕梁市大气污染防治条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项重点污染企业排放控制。重点污染企业须采用清洁生产工艺并配套建设相应装置，或者采取技术改造等其他排放控制措施 -/
def meetsKeyEnterpriseControl (cleanProcess supportingDevices alternativeControl : Bool) : Bool :=
  (cleanProcess && supportingDevices) || alternativeControl

theorem cleanProcessAndDevicesRequiredWithoutAlternative (cleanProcess supportingDevices : Bool) :
    meetsKeyEnterpriseControl cleanProcess supportingDevices false = true ↔
      cleanProcess = true ∧ supportingDevices = true := by
  cases cleanProcess <;> cases supportingDevices <;> decide

example : meetsKeyEnterpriseControl true false false = false := rfl
example : meetsKeyEnterpriseControl false false true = true := rfl
example : meetsKeyEnterpriseControl true true false = true := rfl
```

</details>

### [吕梁市工业固体废物利用条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d)

索引公布日 2025-08-02，施行日 2025-09-01。

> 第八条　市人民政府工业和信息化部门应当通过本级财政预算安排设立工业固体废物利用产业专项扶持资金，重点支持新兴的高附加值、高技术含量的工业固体废物利用产业发展。对工业固体废物产生单位、利用单位研发工业固体废物高质综合利用关键核心技术并实现产业化应用的，根据研发投入的一定比例给予奖励。
> 市、县（市、区）人民政府科技部门应当组织符合高新技术企业认定条件的工业固体废物利用单位，参加高新技术企业评定。对创建国家级、省级及市级重点实验室、技术创新中心、中试基地等的工业固体废物利用单位，科技部门应当一次性给予相应的建设经费支持。
> 市、县（市、区）人民政府发展和改革部门应当支持符合条件的大宗工业固体废物利用项目争取节能降碳专项资金。
> 市、县（市、区）税务部门应当对符合条件的工业固体废物利用单位落实所得税减免、环境保护税减免、增值税即征即退等优惠政策。

[第 8 条 · 研发投入奖励 · 查看 Lean 形式化](吕梁市工业固体废物利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研发投入奖励。产生单位或利用单位研发高质综合利用关键核心技术并实现产业化应用，可进入按研发投入比例给予奖励的情形 -/
def researchReward (generator user coreTech industrialUse : Bool) : Bool :=
  (generator || user) && coreTech && industrialUse

theorem rewardRequiresIndustrialUse (g u c i : Bool)
    (h : researchReward g u c i = true) : i = true := by
  cases i <;> simp_all [researchReward]

example : researchReward false true true true = true := by decide
example : researchReward true false true false = false := by decide
```

</details>

> 第十八条　市、县（市、区）人民政府生态环境、公安、规划和自然资源、林业、应急管理、市场监督管理等部门，应当及时查处工业固体废物利用过程中的违法行为。

[第 18 条 · 生态环境部门及时查处 · 查看 Lean 形式化](吕梁市工业固体废物利用条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境部门及时查处。以市县两级生态环境部门为例，对其职责范围内工业固体废物利用过程中的违法行为及时查处 -/
def timelyInvestigation (municipal county withinRemit inUtilization violation : Bool) : Bool :=
  (municipal || county) && withinRemit && inUtilization && violation

theorem investigationRequiresViolation (m c r u v : Bool)
    (h : timelyInvestigation m c r u v = true) : v = true ∧ u = true := by
  cases u <;> cases v <;> simp_all [timelyInvestigation]

example : timelyInvestigation false true true true true = true := by decide
example : timelyInvestigation true false true false true = false := by decide
```

</details>

### [吕梁市志愿服务条例](https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77)

索引公布日 2025-08-05，施行日 2025-10-01。

> 第二条　本条例适用于在本市行政区域内开展的志愿服务以及与志愿服务有关的活动。

[第 2 条 · 地域和活动范围 · 查看 Lean 形式化](吕梁市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和活动范围。市内开展的志愿服务及相关活动适用本条例 -/
def inScope (withinCity volunteerService relatedActivity : Bool) : Bool :=
  withinCity && (volunteerService || relatedActivity)

theorem local_activity_in_scope (withinCity volunteerService relatedActivity : Bool) :
    inScope withinCity volunteerService relatedActivity = true ↔
      withinCity = true ∧ (volunteerService = true ∨ relatedActivity = true) := by
  simp [inScope]

example : inScope true false true = true := by decide
example : inScope false true true = false := by decide
example : inScope true false false = false := by decide
```

</details>

> 第十二条　志愿服务组织、提供志愿服务的其他组织开展志愿服务活动时，应当为志愿者提供下列保障：
> （一）公开志愿服务项目内容及其相关信息，保障志愿者知情权和选择权；
> （二）指导和帮助志愿者完成注册，如实记录志愿服务信息；
> （三）开展相关知识、技能培训和安全教育；
> （四）必要的卫生、医疗、交通、餐饮、住宿、通讯等保障；
> （五）开展应急救援或者其他有安全风险的志愿服务活动前，购买相应人身意外伤害保险；
> （六）法律法规规定的其他保障。

[第 12 条 · 第二项的注册及记录保障 · 查看 Lean 形式化](吕梁市志愿服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的注册及记录保障。开展志愿服务活动的组织应指导和帮助注册，并如实记录志愿服务信息 -/
def registrationSafeguard (guidesAndHelpsRegistration truthfulRecord : Bool) : Bool :=
  guidesAndHelpsRegistration && truthfulRecord

theorem registration_without_record_insufficient (guidesAndHelpsRegistration : Bool) :
    registrationSafeguard guidesAndHelpsRegistration false = false := by
  simp [registrationSafeguard]

example : registrationSafeguard true true = true := by decide
example : registrationSafeguard true false = false := by decide
example : registrationSafeguard false true = false := by decide
```

</details>

### [吕梁市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc)

索引公布日 2017-12-14，施行日 2018-01-01。

> 第十五条　城乡规划、园林绿化、城市管理、市容环境卫生、经济主管部门等在各自职责范围内对扬尘污染防治实施监督管理。

[第 15 条 · 扬尘污染防治的部门监管分工 · 查看 Lean 形式化](吕梁市扬尘污染防治条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染防治的部门监管分工。城乡规划等主管部门在各自职责范围内监管扬尘污染防治。 -/
def article15Supervision (competentDepartment withinRemit : Bool) : Bool :=
  competentDepartment && withinRemit

theorem dustSupervisionWithinRemit :
    article15Supervision true true = true := rfl

example : article15Supervision true true = true := rfl
example : article15Supervision true false = false := rfl
```

</details>

> 第十七条　工程建设单位应当履行下列职责：
> 1.  对建设工程扬尘污染防治负主体责任；
> 2.  在工程预算中列入扬尘污染防治费用，并足额拨付施工单位，专款专用；
> （三）在建设项目环境影响评价文件中包括扬尘污染防治措施；
> （四）在招标文件中要求投标人制定施工现场扬尘污染防治措施，并作为评标内容，在工程承包合同中明确施工单位扬尘污染防治责任。

[第 17 条 · 工程建设单位的扬尘污染防治职责 · 查看 Lean 形式化](吕梁市扬尘污染防治条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程建设单位的扬尘污染防治职责。建设单位负主体责任，预算列支、足额拨付施工单位并专款专用，环评纳入防治措施，招标文件要求投标人制定措施并纳入评标，承包合同明确施工单位责任。 -/
def article17DutiesMet (primaryResponsibility budgeted paidInFull earmarked
    impactAssessmentIncludesMeasures tenderRequiresMeasures evaluationIncludesMeasures
    contractAssignsResponsibility : Bool) : Bool :=
  primaryResponsibility && budgeted && paidInFull && earmarked &&
    impactAssessmentIncludesMeasures && tenderRequiresMeasures &&
    evaluationIncludesMeasures && contractAssignsResponsibility

theorem constructionDustDutiesAreCumulative :
    article17DutiesMet true true true true true true true true = true ∧
    article17DutiesMet true true true false true true true true = false ∧
    article17DutiesMet true true true true true true false true = false :=
  ⟨rfl, rfl, rfl⟩

example : article17DutiesMet true true true true true true true true = true := rfl
example : article17DutiesMet true true true true true true true false = false := rfl
```

</details>

> 第十九条　工程建设项目监理单位应当将扬尘污染防治纳入工程监理范围，对未按扬尘污染防治实施方案施工的，应当要求施工单位立即改正，并且及时报告工程建设单位以及相关主管部门。
> 3.  防治措施

[第 19 条 · 监理单位发现偏离施工方案后的处置 · 查看 Lean 形式化](吕梁市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监理单位发现偏离施工方案后的处置。偏离方案时要求立即改正，并及时向建设单位及主管部门报告。 -/
def hasRequiredDustResponse (deviates demandsCorrection reportsOwner reportsAuthority : Bool) : Bool :=
  !deviates || (demandsCorrection && reportsOwner && reportsAuthority)

theorem missingAuthorityReportFails :
    hasRequiredDustResponse true true true false = false := by decide

example : hasRequiredDustResponse true true true true = true := by decide
example : hasRequiredDustResponse true false true true = false := by decide
```

</details>

> 第三十八条　违反本条例规定，建筑工地或者贮存易产生扬尘的物料未采取有效措施防治扬尘污染受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。

[第 38 条 · 扬尘违法的按日连续处罚 · 查看 Lean 形式化](吕梁市扬尘污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘违法的按日连续处罚。对未有效防尘、已受罚款并被责令改正而拒不改正的情形，自责令改正次日起可以按原罚款数额按日处罚。 -/
def dailyDustPenaltyAvailable (covered ineffective fined ordered refuses : Bool)
    (orderDay currentDay originalFine dailyFine : Nat) : Bool :=
  covered && ineffective && fined && ordered && refuses &&
    decide (orderDay < currentDay) && (originalFine == dailyFine)

theorem orderDayTooEarly :
    dailyDustPenaltyAvailable true true true true true 10 10 800 800 = false := by decide

example : dailyDustPenaltyAvailable true true true true true 10 11 800 800 = true := by decide
example : dailyDustPenaltyAvailable true true true true false 10 11 800 800 = false := by decide
```

</details>

### [吕梁市控制和查处违法建设条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5)

索引公布日 2023-04-05，施行日 2023-05-01。

> 第三条　本条例所称违法建设，是指违反城乡规划或者国土空间规划及其相关法律、法规的下列情形：
> （一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
> （二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
> （三）未经批准进行临时建设、未按照批准内容进行临时建设或者临时建设工程超过批准的使用期限未拆除的；
> （四）其他违反城乡规划或者国土空间规划及其相关法律、法规规定的。
> 《中华人民共和国城乡规划法》施行前已建成的建设工程，是否属于违法建设，依照建设时施行的法律、法规和城乡规划予以认定，但根据现行城乡规划或者国土空间规划和法律、法规不认定为违法建设的除外。
> 违反城乡规划的事实持续存在的，属于违法建设的继续状态。

[第 3 条 · 第三项 · 查看 Lean 形式化](吕梁市控制和查处违法建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。未经批准、违反批准内容或者超过批准使用期限仍未拆除的临时建设属于列举情形 -/
def temporaryViolation (approved complies overdue removed : Bool) : Bool :=
  !approved || !complies || (overdue && !removed)

theorem overdueTemporaryWork : temporaryViolation true true true false = true := by decide

example : temporaryViolation false true false false = true := by decide
example : temporaryViolation true true true true = false := by decide
```

</details>

> 第十二条　市、县（市、区）人民政府相关部门应当依法履行下列控制和查处违法建设联动职责：
> （一）不动产登记部门不得为违法建设工程办理不动产登记；
> （二）行政审批主管部门对应当取得而未取得建设工程规划许可证或者乡村建设规划许可证的建设工程，不得核发施工许可证，对认定的违法建设工程，不得办理预售许可证、竣工验收备案；
> （三）住房和城乡建设主管部门在监督检查中发现违法建设的，责令停止施工，及时移送有权机关；
> （四）公安机关依照法定职责协助查处违法建设，及时处置以暴力、威胁或者其他方法阻碍执行公务的违法行为；
> （五）其他相关部门按照各自职责和指导协调机构的要求，做好控制和查处违法建设工作。

[第 12 条 · 第二项施工许可 · 查看 Lean 形式化](吕梁市控制和查处违法建设条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项施工许可。工程依法应当取得适用的规划许可证而未取得时，行政审批主管部门不得核发施工许可证 -/
def constructionPermitProhibited (planningPermitRequired planningPermitHeld : Bool) : Bool :=
  planningPermitRequired && !planningPermitHeld

theorem constructionPermitBar :
    constructionPermitProhibited true false = true := by decide

example : constructionPermitProhibited true true = false := by decide
example : constructionPermitProhibited false false = false := by decide
```

</details>

### [吕梁市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e)

索引公布日 2021-09-30，施行日 2021-10-01。

> 第十四条　公民应当维护生态环境，遵守下列规定：
> （一）不得践踏、攀摘、损毁公共绿地的树木、花草；
> （二）不得向河道、水库、湖泊等水体和沿岸丢弃废弃物及违法排放污水；
> （三）不得在政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地；
> （四）不得露天焚烧秸秆、落叶等产生烟尘污染的物质；
> （五）不得非法猎捕、交易、运输和食用野生动物；
> （六）其他维护生态环境文明行为规范。

[第 14 条 · 第三项 · 查看 Lean 形式化](吕梁市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。同时处于政府禁止的时段和区域时，不得露天烧烤食品或者为其提供场地 -/
def outdoorBarbecueProhibited (prohibitedPeriod prohibitedArea barbecues providesSite : Bool) : Bool :=
  prohibitedPeriod && prohibitedArea && (barbecues || providesSite)

theorem providingSiteInProhibitedPeriodAndArea :
    outdoorBarbecueProhibited true true false true = true := by decide

example : outdoorBarbecueProhibited true true true false = true := by decide
example : outdoorBarbecueProhibited true false true true = false := by decide
example : outdoorBarbecueProhibited false true false true = false := by decide
```

</details>

> 第四十一条　市、县（市、区）精神文明建设指导委员会、人民政府及其有关部门应当建立不文明行为公开曝光制度，对情节严重的不文明行为依法予以公开曝光，涉及国家秘密、商业秘密、未成年人个人信息以及法律、法规规定不得公开曝光的信息除外。

[第 41 条 · 公开曝光的严重情节门槛和列明的例外 · 查看 Lean 形式化](吕梁市文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开曝光的严重情节门槛和列明的例外。情节严重的不文明行为依法公开曝光，含列明的任一类例外信息时不满足本条曝光条件 -/
def meetsPublicDisclosureCriteria
    (serious stateSecret commercialSecret minorInformation otherwiseBarred : Bool) : Bool :=
  serious && !(stateSecret || commercialSecret || minorInformation || otherwiseBarred)

theorem minorInformationExcludesDisclosure (stateSecret commercialSecret otherwiseBarred : Bool) :
    meetsPublicDisclosureCriteria true stateSecret commercialSecret true otherwiseBarred = false := by
  cases stateSecret <;> cases commercialSecret <;> cases otherwiseBarred <;> decide

example : meetsPublicDisclosureCriteria true false false false false = true := by decide
example : meetsPublicDisclosureCriteria true false true false false = false := by decide
example : meetsPublicDisclosureCriteria false false false false false = false := by decide
```

</details>

### [吕梁市机动车和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a)

索引公布日 2018-10-11，施行日 2018-11-01。

> 第十四条　在本市销售的车用燃料应当不低于本市执行的阶段性标准，销售单位应当在经营场所显著位置标示销售产品的有关标准。

[第 14 条 · 在本市销售的车用燃料 · 查看 Lean 形式化](吕梁市机动车和非道路移动机械排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在本市销售的车用燃料。销售的燃料应达到本市执行的阶段性标准，显著位置还应标示有关标准。 -/
def fuelSaleMeetsRequirements (grade localMinimum : Nat) (prominentNotice : Bool) : Bool :=
  decide (localMinimum ≤ grade) && prominentNotice

theorem fuelGradeWithoutNoticeFails (grade localMinimum : Nat) :
    fuelSaleMeetsRequirements grade localMinimum false = false := by
  simp [fuelSaleMeetsRequirements]

example : fuelSaleMeetsRequirements 5 5 true = true := by decide
example : fuelSaleMeetsRequirements 4 5 true = false := by decide
```

</details>

> 第二十四条　城市人民政府根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。环境保护主管部门对禁止区域进行实时监控。

[第 24 条 · 高排放机械禁用区划定及公布 · 查看 Lean 形式化](吕梁市机动车和非道路移动机械排气污染防治条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高排放机械禁用区划定及公布。城市政府依据大气环境质量划定且公布区划，环保主管部门负责监督 -/
def mobileMachineryExclusionZoneDuty (cityGovernment basedOnAirQuality exclusionAreaDesignated publiclyAnnounced : Bool) : Bool :=
  cityGovernment && basedOnAirQuality && exclusionAreaDesignated && publiclyAnnounced

theorem mobileMachineryExclusionZoneDutyBoundary :
    mobileMachineryExclusionZoneDuty true true true true = true ∧ mobileMachineryExclusionZoneDuty true true true false = false := by decide

example : mobileMachineryExclusionZoneDuty true true true true = true := by decide
example : mobileMachineryExclusionZoneDuty true true true false = false := by decide
```

</details>

> 第三十条　违反本条例规定，施工单位使用排放不合格的非道路移动机械进入施工现场作业的，或者非道路移动机械未按照规定加装、更换污染控制装置的，由县级以上人民政府环境保护等主管部门按照职责责令施工单位改正，处五千元的罚款。

[第 30 条 · 施工现场使用非道路移动机械或未依规配置污染控制装置 · 查看 Lean 形式化](吕梁市机动车和非道路移动机械排气污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场使用非道路移动机械或未依规配置污染控制装置。使用排放不合格机械进入现场作业，或未依规加装、更换污染控制装置，均触发五千元罚款。 -/
def siteEquipmentFine
    (usedOnSite emissionsNoncompliant requiredDeviceWorkOmitted : Bool) : Option Nat :=
  if (usedOnSite && emissionsNoncompliant) || requiredDeviceWorkOmitted then
    some 5000
  else
    none

theorem noncompliantOnsiteUseTriggersFine (deviceWorkOmitted : Bool) :
    siteEquipmentFine true true deviceWorkOmitted = some 5000 := by
  rfl

example : siteEquipmentFine false false true = some 5000 := by decide
example : siteEquipmentFine false true false = none := by decide
```

</details>

### [吕梁市村民自建房用作经营场所质量安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870)

索引公布日 2022-01-20，施行日 2022-03-01。

> 第六条　村民自建房用作经营场所的，房屋所有权人应当委托有资质的鉴定机构按照经营项目要求的房屋质量安全标准进行技术鉴定。

[第 6 条 · 用作经营场所的村民自建房 · 查看 Lean 形式化](吕梁市村民自建房用作经营场所质量安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用作经营场所的村民自建房。所有权人须委托有资质的鉴定机构，依经营项目要求的房屋质量安全标准进行技术鉴定。 -/
def assessmentMeetsRequirements
    (ownerCommissioned qualified projectStandards assessed : Bool) : Bool :=
  ownerCommissioned && qualified && projectStandards && assessed

theorem unqualifiedAssessmentInsufficient (a b c : Bool) :
    assessmentMeetsRequirements a false b c = false := by
  cases a <;> rfl

example : assessmentMeetsRequirements true true true true = true := by decide
example : assessmentMeetsRequirements true true false true = false := by decide
```

</details>

> 第十条　村民自建房出租、出借他人用作经营场所时，房屋所有权人应当将房屋主体承重结构、使用年限和结构改造情况等事项，在房屋租赁、借用合同中注明，或者以其他书面方式告知经营者。

[第 10 条 · 出租或出借村民自建房供他人经营时的告知 · 查看 Lean 形式化](吕梁市村民自建房用作经营场所质量安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租或出借村民自建房供他人经营时的告知。所有权人须就主体承重结构、使用年限、结构改造情况等事项，通过合同注明或其他书面方式告知经营者。模型列出明示三类事项，并以参数涵盖其他应告知事项。 -/
def writtenDisclosure
    (structureDisclosed age alterations otherRequiredDetails inContract otherWritten : Bool) : Bool :=
  structureDisclosed && age && alterations && otherRequiredDetails && (inContract || otherWritten)

theorem otherWrittenNoticeSuffices :
    writtenDisclosure true true true true false true = true := by decide

example : writtenDisclosure true true true true true false = true := by decide
example : writtenDisclosure true true false true true false = false := by decide
example : writtenDisclosure true true true true false false = false := by decide
```

</details>

### [吕梁市柳林泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf)

索引公布日 2017-01-24，施行日 2017-03-01。

> 第四条　柳林泉域水资源保护工作应当坚持统一规划、分级管理，水量与水质保护并重，合理开发与持续利用相协调的原则。

[第 4 条 · 柳林泉域水资源保护工作的原则 · 查看 Lean 形式化](吕梁市柳林泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 柳林泉域水资源保护工作的原则。以四项布尔条件分别表示统一规划、分级管理、水量与水质保护并重、合理开发与持续利用相协调。 -/
def protectionPrinciples (unifiedPlanning tieredManagement equalProtection coordinatedUse : Bool) : Bool :=
  unifiedPlanning && tieredManagement && equalProtection && coordinatedUse

theorem protectionPrinciplesRequireCoordination (coordinatedUse : Bool) :
    protectionPrinciples true true true coordinatedUse = coordinatedUse := by
  rfl

example : protectionPrinciples true true true true = true := by decide
example : protectionPrinciples true true true false = false := by decide
```

</details>

> 第二十条　取用孔隙、裂隙地下水或者地表水的，按有关规定应当报经县（区）水行政主管部门审批，领取取水许可证；取用岩溶地下水的，按有关规定应当报经市水行政主管部门审批，领取取水许可证。

[第 20 条 · 柳林泉域水资源取水审批 · 查看 Lean 形式化](吕梁市柳林泉域水资源保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 柳林泉域水资源取水审批。按四类水源确定县区或市级水行政主管部门，同时核对是否已领取取水许可证。 -/
inductive WithdrawalSource where
  | poreGroundwater | fissureGroundwater | surfaceWater | karstGroundwater

inductive WaterAuthority where
  | countyOrDistrict | city
  deriving DecidableEq

def requiredWaterAuthority : WithdrawalSource → WaterAuthority
  | .karstGroundwater => .city
  | .poreGroundwater | .fissureGroundwater | .surfaceWater => .countyOrDistrict

def compliantWithdrawal (source : WithdrawalSource) (approvedBy : WaterAuthority)
    (hasPermit : Bool) : Bool :=
  decide (approvedBy = requiredWaterAuthority source) && hasPermit

theorem karstWithdrawalRequiresCityAndPermit (approvedBy : WaterAuthority) (hasPermit : Bool) :
    compliantWithdrawal .karstGroundwater approvedBy hasPermit = true ↔
      approvedBy = .city ∧ hasPermit = true := by
  cases approvedBy <;> cases hasPermit <;> decide

example : compliantWithdrawal .poreGroundwater .countyOrDistrict true = true := by decide
example : compliantWithdrawal .karstGroundwater .countyOrDistrict true = false := by decide
example : compliantWithdrawal .karstGroundwater .city false = false := by decide
```

</details>

### [吕梁市横泉水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666)

索引公布日 2019-12-02，施行日 2020-01-01。

> 第八条　任何单位和个人都有保护水源的义务，有权对损害水源水环境的行为进行阻止、举报。生态环境、水行政等管理部门根据各自职责受理举报并及时处理，对举报者的信息予以保密。
> 市、县人民政府对在水源水环境保护工作中做出显著成绩的单位和个人，应当给予表彰奖励。

[第 8 条 · 水源水环境保护举报 · 查看 Lean 形式化](吕梁市横泉水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源水环境保护举报。在本部门职责范围内受理损害水源水环境的举报时，部门须及时处理并保密。 -/
def reportDuties (waterDamageReport inRemit : Bool) : Bool × Bool :=
  let triggered := waterDamageReport && inRemit
  (triggered, triggered)

theorem inRemitReportRequiresTimelyHandlingAndConfidentiality :
    reportDuties true true = (true, true) := rfl

example : reportDuties true false = (false, false) := rfl
example : reportDuties false true = (false, false) := rfl
```

</details>

> 第二十五条　市、县人民政府应当组织制定水源污染事故应急处置方案,发生或者可能发生造成饮用水水源污染的突发性事故时,应当依法启动相应的应急方案,做好应急供水准备。
> 保护区、准保护区内可能发生水污染事故的企业事业单位、供水单位应当制定水污染事故应急方案，落实预警、预防机制和保障措施，提高水污染事故防范和处置能力。
> 法律责任

[第 25 条 · 水源污染事故应急方案适用条件 · 查看 Lean 形式化](吕梁市横泉水库饮用水水源保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源污染事故应急方案适用条件。市、县人民政府在突发性事故已经或可能造成饮用水水源污染时，依法启动相应方案并做好应急供水准备。 -/
def governmentResponseDuties (suddenAccident actualPollution possiblePollution : Bool) :
    Bool × Bool :=
  let triggered := suddenAccident && (actualPollution || possiblePollution)
  (triggered, triggered)

theorem eitherPollutionConditionTriggersResponseDuties (actual possible : Bool)
    (h : actual || possible = true) :
    governmentResponseDuties true actual possible = (true, true) := by
  cases actual <;> cases possible <;> simp_all [governmentResponseDuties]

example : governmentResponseDuties true false true = (true, true) := rfl
example : governmentResponseDuties true false false = (false, false) := rfl
```

</details>

### [吕梁市水土保持条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6)

索引公布日 2025-08-04，施行日 2025-10-01。

> 第十七条　在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库的周边，土地所有权人、使用权人或者有关管理单位应当根据实地地形、土壤、水文等条件营造涵养水源、保持水土的植物保护带。
> 禁止占用和破坏植物保护带。

[第 17 条 · 植物保护带营造 · 查看 Lean 形式化](吕梁市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 植物保护带营造。在条文所列地带，土地所有权人、使用权人或者有关管理单位负有根据实地条件营造植物保护带的义务。 -/
inductive Site where
  | gullySlope | gullyBank | riverbank | lakePerimeter | reservoirPerimeter | other

inductive Actor where
  | owner | user | managementUnit | other

def mustEstablish (site : Site) (actor : Actor) : Bool :=
  match site, actor with
  | .other, _ => false
  | _, .other => false
  | _, _ => true

theorem riverbankUserMustEstablish : mustEstablish .riverbank .user = true := rfl

example : mustEstablish .reservoirPerimeter .managementUnit = true := rfl
example : mustEstablish .other .owner = false := rfl
example : mustEstablish .gullySlope .other = false := rfl
```

</details>

> 第十九条　水土保持方案分为报告书和报告表。
> 征占地面积五公顷以上或者挖填土石方总量五万立方米以上的生产建设项目，应当编制水土保持方案报告书；征占地面积0.5公顷以上、不足五公顷或者挖填土石方总量一千立方米以上、不足五万立方米的生产建设项目，应当编制水土保持方案报告表。
> 征占地面积不足0.5公顷并且挖填土石方总量不足一千立方米的生产建设项目，不需要编制水土保持方案，但是应当按照水土保持有关技术标准，做好水土流失防治工作。

[第 19 条 · 生产建设项目报告书与方案豁免 · 查看 Lean 形式化](吕梁市水土保持条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产建设项目报告书与方案豁免。征占地满五公顷或挖填土石方满五万立方米触发报告书；面积和土石方均低于各自最低门槛时免编方案，仍须做好水土流失防治。面积以平方米计。 -/
def needsFullReport (areaSqM earthworkCuM : Nat) : Bool :=
  decide (50000 ≤ areaSqM ∨ 50000 ≤ earthworkCuM)

def exemptFromPlan (areaSqM earthworkCuM : Nat) : Bool :=
  decide (areaSqM < 5000 ∧ earthworkCuM < 1000)

theorem exemptionEndsAtAreaThreshold :
    exemptFromPlan 4999 999 = true ∧ exemptFromPlan 5000 999 = false :=
  ⟨rfl, rfl⟩

example : exemptFromPlan 4999 1000 = false := rfl
example : needsFullReport 0 50000 = true := rfl
example : needsFullReport 49999 49999 = false := rfl
```

</details>

> 第四十四条　本条例自2025年10月1日起施行。

[第 44 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [吕梁市水污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7)

索引公布日 2019-12-02，施行日 2020-01-01。

> 第十四条　市、县（市、区）人民政府及其有关部门应当采取下列措施，防治工业水污染：
> （一）合理确定产业布局，禁止新建、扩建高污染、高耗能、高耗水、高风险项目；
> （二）合理布局开发区、工业聚集区产业和规模，新建、改建、扩建项目充分考虑园区环境容量的承载能力，引导企业项目有序进入和退出园区；
> (三）依法对水污染较重的企业实施技术改造或者关闭、搬迁、转产；
> （四）依法淘汰严重污染水环境的落后工艺和设备。

[第 14 条 · 第二项的园区环境容量要求 · 查看 Lean 形式化](吕梁市水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的园区环境容量要求。对新建、改建或扩建项目建模，检查是否已充分考虑园区环境容量 -/
inductive ParkProject where
  | newBuild | modification | expansion | other

def capacityReviewSatisfied (project : ParkProject) (reviewed : Bool) : Bool :=
  match project with
  | .newBuild | .modification | .expansion => reviewed
  | .other => true

theorem expansionRequiresCapacityReview (reviewed : Bool)
    (satisfied : capacityReviewSatisfied .expansion reviewed = true) :
    reviewed = true := satisfied

example : capacityReviewSatisfied .modification true = true := by decide
example : capacityReviewSatisfied .newBuild false = false := by decide
```

</details>

> 第十五条　工业企业应当遵守下列规定，防治工业废水污染：
> （一）依法设置排污口；
> （二）采取有效措施，收集和处理产生的全部废水；
> （三）工业污水进行预处理后，达到行业水污染排放标准的，方可向集中处理设施排放；
> （四）含有毒有害污染物的工业废水分类收集和处理，不得稀释排放；
> （五）化工企业、涉重金属企业对废水分道收集、单管输送和单独处置；
> （六）不得利用渗井、渗坑、裂隙、溶洞灌注或者私设暗管等方式排放水污染物；
> （七）不得通过篡改、伪造、毁灭监测数据或者不正常运行防治污染设施等逃避监管的方式排放水污染物；
> （八）工业企业、工业集聚区外排废水达到水污染物综合排放地方标准。

[第 15 条 · 第三项的集中处理设施排放条件 · 查看 Lean 形式化](吕梁市水污染防治条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项的集中处理设施排放条件。将预处理和达到行业水污染排放标准作为排放至集中处理设施的两个必要条件 -/
def meetsCentralDischargeConditions (pretreated meetsIndustryStandard : Bool) : Bool :=
  pretreated && meetsIndustryStandard

theorem standardAloneInsufficient (meetsIndustryStandard : Bool) :
    meetsCentralDischargeConditions false meetsIndustryStandard = false := rfl

example : meetsCentralDischargeConditions true true = true := by decide
example : meetsCentralDischargeConditions true false = false := by decide
```

</details>

> 第十九条　规模化畜禽养殖场（小区）、屠宰场应当配套建设畜禽粪便、污水综合利用或者无害化处理设施，并保障其正常运行，保证污水达标排放。

[第 19 条 · 规模化畜禽养殖场（小区）及屠宰场的配套环保义务 · 查看 Lean 形式化](吕梁市水污染防治条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规模化畜禽养殖场（小区）及屠宰场的配套环保义务。应配建畜禽粪便和污水综合利用或无害化处理设施，保障正常运行及污水达标排放。 -/
def article19DutyMet (reuseFacility treatmentFacility operational compliantDischarge : Bool) :
    Bool :=
  (reuseFacility || treatmentFacility) && operational && compliantDischarge

theorem facilityAlternativeRequiresOperationAndCompliantDischarge
    (reuseFacility treatmentFacility : Bool) :
    article19DutyMet reuseFacility treatmentFacility true true =
      (reuseFacility || treatmentFacility) ∧
    article19DutyMet reuseFacility treatmentFacility false true = false ∧
    article19DutyMet reuseFacility treatmentFacility true false = false := by
  cases reuseFacility <;> cases treatmentFacility <;> decide

example : article19DutyMet false true true true = true := rfl
example : article19DutyMet true false true false = false := rfl
```

</details>

### [吕梁市河道管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143)

索引公布日 2020-08-04，施行日 2020-10-01。

> 第十二条　对河道管理范围内阻水障碍物，按照“谁设障、谁清除”的原则，由设障者承担清除责任。

[第 12 条 · 河道管理范围内阻水障碍物 · 查看 Lean 形式化](吕梁市河道管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围内阻水障碍物。阻水障碍物由设障者负责清除。 -/
def article12ResponsibleParty (placer : Nat) (withinManagedArea obstructsFlow : Bool) :
    Option Nat :=
  if withinManagedArea && obstructsFlow then some placer else none

theorem obstructionRemovalAssignedToPlacer (placer : Nat) :
    article12ResponsibleParty placer true true = some placer := rfl

example : article12ResponsibleParty 10 true true = some 10 := rfl
example : article12ResponsibleParty 10 false true = none := rfl
```

</details>

> 第二十一条　在河道管理范围内，禁止从事下列活动：
> （一）建设或者弃置妨碍行洪的建筑物、构筑物；
> （二）设置拦河渔具；
> （三）倾倒、堆放、掩埋矿渣、石渣、煤灰、垃圾；
> （四）清洗装贮过油类或者有毒污染物的车辆、容器；
> （五）超标排放污水；
> （六）影响河势稳定、危害河岸堤防安全、妨碍河道行洪的其他活动。
> 在行洪河道内，禁止种植阻碍行洪的高秆作物、林木（堤防防护林、河道防浪林除外）。
> 在河道水面，禁止布设妨碍行洪、影响水环境的光能风能发电、餐饮娱乐、旅游等设施。

[第 21 条 · 第二款林木种植 · 查看 Lean 形式化](吕梁市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款林木种植。行洪河道内禁止种植阻碍行洪的林木，堤防防护林和河道防浪林除外 -/
def treePlantingProhibited
    (inFloodChannel obstructsFlood leveeForest waveForest : Bool) : Bool :=
  inFloodChannel && obstructsFlood && !leveeForest && !waveForest

theorem ordinaryTreesProhibitedInFloodChannel (inside obstructs levee wave : Bool) :
    treePlantingProhibited inside obstructs levee wave = true ↔
      inside = true ∧ obstructs = true ∧ levee = false ∧ wave = false := by
  cases inside <;> cases obstructs <;> cases levee <;> cases wave <;> decide

example : treePlantingProhibited true true false false = true := rfl
example : treePlantingProhibited true true true false = false := rfl
example : treePlantingProhibited true true false true = false := rfl
```

</details>

> 第二十三条　在堤防和护堤地，禁止建房、安装设施（河道和水工程管理设施除外）、放牧、开渠、打井、耕种、挖窖、葬坟、晒粮、存放物料（防汛物料除外）、开采地下资源、考古发掘以及开展集市贸易活动。
> 在堤防保护范围内，禁止从事危害堤防安全的活动。

[第 23 条 · 第一款物料存放 · 查看 Lean 形式化](吕梁市河道管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款物料存放。在堤防或者护堤地禁止存放物料，防汛物料除外 -/
def materialStorageProhibited (onLevee onProtectedLand forFloodControl : Bool) : Bool :=
  (onLevee || onProtectedLand) && !forFloodControl

theorem storageExceptionsApplyAtBothSites (levee protectedLand floodControl : Bool) :
    materialStorageProhibited levee protectedLand floodControl = true ↔
      (levee = true ∨ protectedLand = true) ∧ floodControl = false := by
  cases levee <;> cases protectedLand <;> cases floodControl <;> decide

example : materialStorageProhibited false true false = true := rfl
example : materialStorageProhibited true false true = false := rfl
```

</details>

### [吕梁市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d)

索引公布日 2020-12-01，施行日 2021-01-01。

> 第三条　本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能的两轮自行车。
> 以车载蓄电池作为能源驱动的滑板车、独轮车、平衡车等器械不属于电动自行车，不得在道路上行驶。

[第 3 条 · 电动自行车定义第一款 · 查看 Lean 形式化](吕梁市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车定义第一款。合取刻画车辆形态、辅助能源、脚踏能力及两种电动模式 -/
def electricBicycle (twoWheels batteryAssist pedals pedalAssist electricDrive : Bool) : Bool :=
  twoWheels && batteryAssist && pedals && pedalAssist && electricDrive

theorem noPedalsExcludesBicycle (twoWheels batteryAssist pedalAssist electricDrive : Bool) :
    electricBicycle twoWheels batteryAssist false pedalAssist electricDrive = false := by
  simp [electricBicycle]

example : electricBicycle true true true true true = true := by decide
example : electricBicycle true true true false true = false := by decide
```

</details>

> 第二十一条　有下列情形之一的，电动自行车所有人应当向公安机关交通管理部门申请注销登记：
> 灭失或者遗失的；
> 因质量问题退车的；
> 由于损坏不再使用的；
> 其他需要注销的情形。

[第 21 条 · 所有人申请注销登记 · 查看 Lean 形式化](吕梁市电动自行车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所有人申请注销登记。对灭失、遗失、质量退车、损坏停用及其他需注销情形分别判断 -/
def cancellationRequired (destroyed lost qualityReturn damaged discontinued otherGround : Bool) : Bool :=
  destroyed || lost || qualityReturn || (damaged && discontinued) || otherGround

theorem damageAloneInsufficient (damaged : Bool) :
    cancellationRequired false false false damaged false false = false := by
  simp [cancellationRequired]

example : cancellationRequired false false false true true false = true := by decide
example : cancellationRequired false false false true false false = false := by decide
```

</details>

> 第三十三条　电动自行车停放、充电时，不得有下列行为：
> 在建筑内的首层门厅、共用走道、楼梯间、疏散通道、安全出口等公共区域停放或者充电；
> 在人员密集场所内为电动自行车充电；
> 圈占、遮挡消火栓或者占用防火间距；
> 违反安全用电要求乱拉电线和插座充电；
> 使用老化、破损的蓄电池、充电器、插座；
> （六）其他违反消防安全规定的行为。

[第 33 条 · 公共区域停放充电及人员密集场所充电禁令 · 查看 Lean 形式化](吕梁市电动自行车管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共区域停放充电及人员密集场所充电禁令。条列建筑公共区域不得停车或充电，人员密集场所禁止充电 -/
def electricBicycleCommonAreaRestrictions (electricBicycle listedIndoorCommonArea parking charging crowdedVenue : Bool) : Bool :=
  electricBicycle && ((listedIndoorCommonArea && (parking || charging)) || (crowdedVenue && charging))

theorem electricBicycleCommonAreaRestrictionsBoundary :
    electricBicycleCommonAreaRestrictions true true true true true = true ∧ electricBicycleCommonAreaRestrictions false true true true true = false := by decide

example : electricBicycleCommonAreaRestrictions true true true true true = true := by decide
example : electricBicycleCommonAreaRestrictions false true true true true = false := by decide
```

</details>

### [吕梁市电梯使用安全条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd)

索引公布日 2018-12-11，施行日 2019-01-01。

> 第十五条　电梯使用单位应当按照下列办法确定：
> （一）新安装电梯未移交业主的，项目建设单位为电梯使用单位；
> （二）委托物业服务机构或者其他单位管理的，受委托人为电梯使用单位；
> （三）未委托物业服务机构或者其他单位管理的，电梯属于单一所有权人的，该所有权人为电梯使用单位；共有产权的，所有权人应当通过书面协议确定电梯使用单位；
> （四）出租、出借或者以其他方式转移含有电梯的场所使用权的，应当约定使用单位；没有约定的，电梯所有权人为使用单位；
> （五）使用单位不明确的，由电梯所在地乡（镇）人民政府、街道办事处协调确定，未确定使用单位的电梯不得投入使用。

[第 15 条 · 第（四）项 · 查看 Lean 形式化](吕梁市电梯使用安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（四）项。含有电梯的场所使用权转移后，以约定者为使用单位；欠缺约定时由电梯所有权人担任 -/
def resolveTransferredSite (siteTransferred : Bool) (agreement : Option Nat)
    (elevatorOwner : Nat) : Option Nat :=
  if siteTransferred then some (agreement.getD elevatorOwner) else none

theorem resolveTransferredSite_withoutAgreement (elevatorOwner : Nat) :
    resolveTransferredSite true none elevatorOwner = some elevatorOwner := rfl

example : resolveTransferredSite true (some 9) 3 = some 9 := rfl
example : resolveTransferredSite false none 3 = none := rfl
```

</details>

> 第十九条　电梯维护保养单位不得有下列行为：
> 以恶意低价、商业贿赂等不正当竞争手段获取维护保养业务；
> 采用更改软件程序、变动硬件设施、设置主板控制器密码等方式设置技术障碍；
> 出借、出租相关资质证书。

[第 19 条 · 维保资质及不正当竞争禁令 · 查看 Lean 形式化](吕梁市电梯使用安全条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维保资质及不正当竞争禁令。维保单位不得用不正当竞争获取业务或出借出租资质证书 -/
def elevatorServiceCredentialMisuse (elevatorMaintenanceCompany unfairCompetitionForBusiness lendsCertificate rentsCertificate : Bool) : Bool :=
  elevatorMaintenanceCompany && (unfairCompetitionForBusiness || lendsCertificate || rentsCertificate)

theorem elevatorServiceCredentialMisuseBoundary :
    elevatorServiceCredentialMisuse true true true true = true ∧ elevatorServiceCredentialMisuse false true true true = false := by decide

example : elevatorServiceCredentialMisuse true true true true = true := by decide
example : elevatorServiceCredentialMisuse false true true true = false := by decide
```

</details>

> 第二十一条　依法设立的电梯检验机构在本行政区域内从事电梯检验活动，应当遵守下列规定：
> （一）向电梯监督管理部门备案登记；
> （二）规范开展检验活动，客观及时出具检验报告；
> （三）发现电梯存在重大安全隐患及时告知电梯使用单位并报告电梯监督管理部门;
> （四）建立检验数据信息传输网络，实时向电梯监督管理部门上传检验结果；
> （五）对电梯使用单位或者所有权人提出的检验结果异议在10日内书面答复;
> （六）建立质量、技术管理制度和电梯安全检验技术档案；
> （七）不得从事或者参与电梯生产经营活动。

[第 21 条 · 第（五）项 · 查看 Lean 形式化](吕梁市电梯使用安全条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（五）项。检验机构对使用单位或所有权人提出的检验结果异议须于十日内书面答复 -/
inductive Objector where
  | operatingEntity
  | owner
  | other

def followsInspectionReplyRule (objector : Objector) (written : Bool) (days : Nat) : Bool :=
  match objector with
  | .operatingEntity | .owner => written && decide (days ≤ 10)
  | .other => true

theorem writtenReplyOnDayTen (objector : Objector) :
    followsInspectionReplyRule objector true 10 = true := by
  cases objector <;> decide

example : followsInspectionReplyRule .owner true 11 = false := by decide
example : followsInspectionReplyRule .operatingEntity false 3 = false := by decide
example : followsInspectionReplyRule .owner true 10 = true := by decide
```

</details>

### [吕梁市碛口古镇保护条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc)

索引公布日 2019-12-02，施行日 2020-01-01。

> 第三条　本条例所称碛口古镇（以下简称古镇），是指古镇相接的黄河中线以东，西头村东湫水河岸以西，卧虎山山脊线外100米以南，河南坪所傍山山脊线以北（包括麒麟滩）之间的区域。

[第 3 条 · 古镇地理范围 · 查看 Lean 形式化](吕梁市碛口古镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古镇地理范围。以条文划定的四至为界，并明确包括麒麟滩 -/
def inAncientTown (eastOfYellowRiver westOfQiuRiver southOfWohuBoundary
    northOfHenanpingRidge onQilintan : Bool) : Bool :=
  (eastOfYellowRiver && westOfQiuRiver && southOfWohuBoundary &&
    northOfHenanpingRidge) || onQilintan

theorem outside_without_all_boundaries_or_qilintan (east west south north : Bool)
    (outside : (east && west && south && north) = false) :
    inAncientTown east west south north false = false := by
  simpa [inAncientTown] using outside

example : inAncientTown true true true true false = true := by decide
example : inAncientTown true true false true false = false := by decide
example : inAncientTown true true false true true = true := by decide
```

</details>

> 第二十四条　在古镇保护范围内未经相关部门批准不得从事下列活动：
> （一）开设店铺；
> （二）从事住宿、餐饮、娱乐业；
> （三）开办博物馆、展览馆、图书馆、纪念馆、民俗传习馆所；
> （四）开办手工作坊，制作工艺品及旅游产品；
> （五）举办大型表演活动；
> （六）设置宣传促销点；
> （七）举办商品展销活动;
> （八）拍摄电影电视；
> （九）设置商业广告、标牌；
> （十）从事导游活动。
>   法律责任

[第 24 条 · 第一项与第七项 · 查看 Lean 形式化](吕梁市碛口古镇保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项与第七项。在古镇保护范围内开设店铺或者举办商品展销活动，未经相关部门批准不得进行 -/
def listedTradeProhibited (inProtectedArea opensShop holdsTradeFair approved : Bool) : Bool :=
  inProtectedArea && (opensShop || holdsTradeFair) && !approved

theorem listed_trade_without_approval_prohibited (shop fair : Bool)
    (listed : (shop || fair) = true) :
    listedTradeProhibited true shop fair false = true := by
  simp [listedTradeProhibited, listed]

example : listedTradeProhibited true false true false = true := by decide
example : listedTradeProhibited true true false true = false := by decide
example : listedTradeProhibited false true false false = false := by decide
```

</details>

### [吕梁市禁牧休牧条例](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad)

索引公布日 2022-01-20，施行日 2022-10-01。

> 第八条　本市在下列区域实行禁牧：
> （一）新造林地、未成林地、幼林地、特种用途林地和封山育林区；
> （二）严重退化、沙化、盐碱化、水土流失以及生态脆弱区的林地和草地；
> （三）自然保护区；
> （四）法律、法规规定禁牧的其他区域。

[第 8 条 · 第二项林草地和第三项自然保护区 · 查看 Lean 形式化](吕梁市禁牧休牧条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项林草地和第三项自然保护区。自然保护区实行禁牧。第二项以林地或草地及所列情形为条件 -/
def grazingBanUnderItemsTwoOrThree
    (forestOrGrass severelyDegraded desertified salinized eroded
      ecologicallyFragile natureReserve : Bool) : Bool :=
  (forestOrGrass &&
    (severelyDegraded || desertified || salinized || eroded || ecologicallyFragile)) ||
    natureReserve

theorem degradedWoodOrGrassCovered (desertified salinized eroded fragile reserve : Bool) :
    grazingBanUnderItemsTwoOrThree true true desertified salinized eroded fragile reserve = true := by
  simp [grazingBanUnderItemsTwoOrThree]

example : grazingBanUnderItemsTwoOrThree true false false false false true false = true := by decide
example : grazingBanUnderItemsTwoOrThree false false true false false false false = false := by decide
```

</details>

> 第二十条　违反本条例规定，在实行禁牧休牧的区域和期限内放牧的，由市、县（市、区）人民政府林草主管部门责令停止放牧，给予警告，并对牲畜所有者处以每个羊单位十元罚款。

[第 20 条 · 牲畜所有者罚款金额 · 查看 Lean 形式化](吕梁市禁牧休牧条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 牲畜所有者罚款金额。违规放牧发生在实行禁牧休牧的区域和期限内，罚款按每个羊单位十元计算 -/
def grazingOwnerFineInYuan (inApplicableRegion inApplicablePeriod grazed : Bool)
    (sheepUnits : Nat) : Option Nat :=
  if inApplicableRegion && inApplicablePeriod && grazed then some (10 * sheepUnits)
  else none

theorem oneMoreSheepUnitAddsTen (units : Nat) :
    grazingOwnerFineInYuan true true true (units + 1) =
      (grazingOwnerFineInYuan true true true units).map (· + 10) := by
  simp [grazingOwnerFineInYuan, Nat.mul_add]

example : grazingOwnerFineInYuan true true true 7 = some 70 := by decide
example : grazingOwnerFineInYuan true false true 7 = none := by decide
```

</details>

### [吕梁市集中供热条例](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb)

索引公布日 2023-09-26，施行日 2023-11-01。

> 第二十二条　集中供热期内，在室外温度不低于供热系统最低设计温度且建筑围护结构符合当时供热设计规范标准和室内供热系统正常运行条件下，供热单位应当保证住宅热用户卧室、起居室的室温不低于18℃；其他部位的室温应当符合国家住宅设计规范的温度要求。供用热合同另有约定的，从其约定。
> 非住宅热用户的室内温度标准，由供用热双方通过合同约定。

[第 22 条 · 住宅卧室和起居室的法定默认温度 · 查看 Lean 形式化](吕梁市集中供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅卧室和起居室的法定默认温度。供热期内满足室外、围护和运行条件，且合同无另约时，默认下限为18℃ -/
def defaultHeatingMinimumApplies (heatingSeason : Bool) (outside designMinimum : Int)
    (envelopeCompliant systemNormal differentContractTerm : Bool) : Prop :=
  heatingSeason = true ∧ designMinimum ≤ outside ∧ envelopeCompliant = true ∧
    systemNormal = true ∧ differentContractTerm = false

def missesDefaultHeatingMinimum (heatingSeason : Bool) (outside designMinimum : Int)
    (envelopeCompliant systemNormal differentContractTerm : Bool) (inside : Int) : Prop :=
  defaultHeatingMinimumApplies heatingSeason outside designMinimum envelopeCompliant
    systemNormal differentContractTerm ∧ inside < 18

theorem belowDefaultHeatingMinimum (season : Bool) (outside designMinimum inside : Int)
    (envelope normal contract : Bool)
    (conditions : defaultHeatingMinimumApplies season outside designMinimum envelope normal contract)
    (cold : inside < 18) :
    missesDefaultHeatingMinimum season outside designMinimum envelope normal contract inside :=
  ⟨conditions, cold⟩

example : missesDefaultHeatingMinimum true (-10) (-10) true true false 17 := by
  unfold missesDefaultHeatingMinimum defaultHeatingMinimumApplies
  decide

example : ¬ missesDefaultHeatingMinimum true (-10) (-10) true true false 18 := by
  unfold missesDefaultHeatingMinimum defaultHeatingMinimumApplies
  decide

example : ¬ missesDefaultHeatingMinimum true (-10) (-10) true true true 17 := by
  unfold missesDefaultHeatingMinimum defaultHeatingMinimumApplies
  decide
```

</details>

> 第三十九条　供热设施的维修、养护、更新、改造责任，按下列规定划分：
> （一）热源厂区外至建筑区划外之间的集中供热设施，由供热单位负责；
> （二）建筑区划内二次加压设施由供热单位负责，其他供热配套设施保修期内由建设单位负责，保修期外由全体业主负责。
> （三）住宅热用户入户阀门以内的供热设施由热用户负责。
> 非住宅热用户供热设施的维护和管理由供用热双方通过合同约定。

[第 39 条 · 按设施类别划分责任 · 查看 Lean 形式化](吕梁市集中供热条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按设施类别划分责任。区划内其他供热配套设施的责任在保修期结束后由建设单位转为全体业主 -/
inductive HeatingFacility where
  | exteriorNetwork | secondaryPressurization | otherShared (underWarranty : Bool)
  | residentialInsideValve | nonResidential
  deriving DecidableEq

inductive FacilityAssignee where
  | heatingSupplier | constructionEntity | allOwners | heatUser | byContract
  deriving DecidableEq

def facilityAssignee : HeatingFacility → FacilityAssignee
  | .exteriorNetwork | .secondaryPressurization => .heatingSupplier
  | .otherShared true => .constructionEntity
  | .otherShared false => .allOwners
  | .residentialInsideValve => .heatUser
  | .nonResidential => .byContract

theorem sharedFacilityWarrantyChangesAssignee :
    facilityAssignee (.otherShared true) ≠ facilityAssignee (.otherShared false) := by decide

example : facilityAssignee (.otherShared false) = .allOwners := rfl
example : facilityAssignee (.otherShared true) ≠ .allOwners := by decide
```

</details>

### [吕梁市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab)

索引公布日 2017-10-11，施行日 2017-11-01。

> 第十六条　对客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，市、县（市、区）文化主管部门应当建立记忆项目名录，组织开展调查，收集相关资料和实物，建立文字、图片、音像等资料档案库。

[第 16 条 · 代表性项目记忆名录 · 查看 Lean 形式化](吕梁市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表性项目记忆名录。代表性项目的客观存续条件已经消失或者基本消失时，触发建立记忆项目名录的要求。 -/
def requiresMemoryList (representative lost substantiallyLost : Bool) : Bool :=
  representative && (lost || substantiallyLost)

theorem substantialLossTriggersMemoryList (lost : Bool) :
    requiresMemoryList true lost true = true := by
  cases lost <;> decide

example : requiresMemoryList true true false = true := by decide
example : requiresMemoryList true false false = false := by decide
```

</details>

> 第十八条　对具有生产性技艺和社会需求，能够转化为文化产品和文化服务的非物质文化遗产代表性项目，市、县（市、区）人民政府及其有关部门应当扶持、引导、规范其合理开发利用。
> 任何单位和个人开发利用非物质文化遗产项目，应当保持传统工艺流程的整体性和核心技艺的真实性。
> 基于非物质文化遗产所产生的著作权、商标权等知识产权，依法予以保护。

[第 18 条 · 生产性技艺项目合理开发利用 · 查看 Lean 形式化](吕梁市非物质文化遗产保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产性技艺项目合理开发利用。扶持、引导和规范合理开发利用的条件包括代表性、生产性技艺、社会需求和可转化为文化产品和文化服务。 -/
def requiresDevelopmentSupport (representative productive demand convertible : Bool) : Bool :=
  representative && productive && demand && convertible

theorem noDemandDoesNotTriggerSupport (representative productive convertible : Bool) :
    requiresDevelopmentSupport representative productive false convertible = false := by
  cases representative <;> cases productive <;> cases convertible <;> decide

example : requiresDevelopmentSupport true true true true = true := by decide
example : requiresDevelopmentSupport true true true false = false := by decide
```

</details>

> 第十九条　市、县（市、区）人民政府对非物质文化遗产代表性项目数量集中、特色鲜明、形式和内涵保持完整的村镇、街区或者特定区域，可以依法设立文化生态保护区，实施整体保护。
> 市、县（市、区）文化主管部门应当会同规划、国土资源等部门制定保护区专项规划，报本级人民政府批准后实施。文化生态保护区的历史风貌和传统文化生态应予以保持，不得破坏其依存的自然景观和人居环境。

[第 19 条 · 文化生态保护区设立 · 查看 Lean 形式化](吕梁市非物质文化遗产保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化生态保护区设立。村镇、街区或特定区域内代表性项目数量集中、特色鲜明且形式和内涵保持完整时，满足该款列出的区域条件。 -/
def meetsEcologicalAreaConditions
    (eligibleArea clustered distinctive intactForm intactContent : Bool) : Bool :=
  eligibleArea && clustered && distinctive && intactForm && intactContent

theorem incompleteContentPreventsEligibility :
    meetsEcologicalAreaConditions true true true true false = false := by decide

example : meetsEcologicalAreaConditions true true true true true = true := by decide
example : meetsEcologicalAreaConditions true false true true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [吕梁市中小学校幼儿园规划建设条例](原文/吕梁市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 期限余量](数值规则.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 分项义务](条文补录301.lean#L14) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 14 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 17 条 · 普遍禁止](条文补录701.lean#L27) · [18](吕梁市中小学校幼儿园规划建设条例.lean#L11) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 办理程度核对](条文补录2501.lean#L13) · [第 22 条 · 阶段义务](条文补录501.lean#L15) · [第 23 条 · 禁止](行为规范001.lean#L24) · [第 24 条 · 分项义务](条文补录301.lean#L35) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 26 条 · 责任转致核对](条文补录3301.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L14) |
| [吕梁市乡村绿化条例](原文/吕梁市乡村绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录14201.lean#L11) · [3](吕梁市乡村绿化条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 义务](行为规范001.lean#L35) · [第 8 条 · 比例下限](条文补录101.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L39) · [第 10 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 11 条 · 禁止](行为规范001.lean#L43) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L47) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L25) · [19](吕梁市乡村绿化条例.lean#L31) · [第 20 条 · 实施事项](条文补录1701.lean#L25) · [第 21 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 23 条 · 责任转致核对](条文补录3301.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L51) · [第 25 条 · 何时开始施行](条文补录001.lean#L27) |
| [吕梁市人民代表大会及其常务委员会立法程序规定](原文/吕梁市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L58) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L62) · [第 6 条 · 报告报送要求](条文补录2401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L66) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 10 条 · 义务](行为规范001.lean#L70) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 14 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 15 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 过半数](条文补录101.lean#L33) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 22 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 过半数](条文补录101.lean#L46) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L25) · [31](吕梁市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 32 条 · 听取职责核对](条文补录2801.lean#L13) · [第 33 条 · 数量下限](条文补录101.lean#L60) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 36 条 · 期限余量](数值规则.lean#L26) · [第 37 条 · 公告发布主体](条文补录2201.lean#L12) · [第 38 条 · 办理管理主体](条文补录2201.lean#L25) · [第 39 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 40 条 · 义务](行为规范001.lean#L74) · [41](吕梁市人民代表大会及其常务委员会立法程序规定.lean#L26) · [第 42 条 · 过半数](条文补录101.lean#L71) · [第 43 条 · 主体许可行为](条文补录901.lean#L12) · [第 44 条 · 何时开始施行](条文补录14202.lean#L14) |
| [吕梁市住宅物业管理条例](原文/吕梁市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L56) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L13) · [第 5 条 · 分项义务](条文补录301.lean#L72) · [6](吕梁市住宅物业管理条例.lean#L49) · [第 7 条 · 分项义务](条文补录301.lean#L96) · [第 8 条 · 义务](行为规范001.lean#L81) · [第 9 条 · 义务](行为规范001.lean#L85) · [第 10 条 · 并列义务](条文补录401.lean#L54) · [第 11 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 13 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 14 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 15 条 · 日数余量](条文补录001.lean#L40) · [第 16 条 · 日数余量](条文补录001.lean#L55) · [17](吕梁市住宅物业管理条例.lean#L63) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 19 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 20 条 · 日数余量](条文补录001.lean#L77) · [第 21 条 · 日数余量](条文补录001.lean#L92) · [第 22 条 · 清单职责适用](条文补录2001.lean#L13) · [第 23 条 · 日数余量](条文补录001.lean#L107) · [第 24 条 · 分项禁止](条文补录301.lean#L120) · [第 25 条 · 日数余量](条文补录001.lean#L130) · [第 26 条 · 日数余量](条文补录001.lean#L145) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [第 28 条 · 分句条件义务](条文补录601.lean#L79) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 30 条 · 阶段义务](条文补录501.lean#L28) · [第 31 条 · 明确事项核对](条文补录3001.lean#L25) · [第 32 条 · 日数余量](条文补录001.lean#L162) · [第 33 条 · 分项义务](条文补录301.lean#L145) · [第 34 条 · 禁止行为](条文补录001.lean#L177) · [第 35 条 · 会同办理](条文补录1201.lean#L39) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 37 条 · 条件禁止](条文补录401.lean#L80) · [38](吕梁市住宅物业管理条例.lean#L12) · [第 39 条 · 另有约定例外核对](条文补录8001.lean#L11) · [第 40 条 · 义务和权利分句分别核对](条文补录10301.lean#L12) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 42 条 · 条件义务](条文补录401.lean#L93) · [第 43 条 · 分项禁止](条文补录301.lean#L169) · [第 44 条 · 条件义务](条文补录401.lean#L106) · [第 45 条 · 条件义务](条文补录401.lean#L119) · [第 46 条 · 条件义务](条文补录401.lean#L132) · [第 47 条 · 条件许可行为](条文补录901.lean#L25) · [第 48 条 · 条件义务](条文补录401.lean#L145) · [第 49 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 50 条 · 条件义务](条文补录401.lean#L158) · [第 51 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 52 条 · 条件义务](条文补录401.lean#L171) · [第 53 条 · 责任转致核对](条文补录3301.lean#L40) · [第 54 条 · 任一情形](条文补录001.lean#L199) · [第 55 条 · 罚款区间](条文补录001.lean#L215) · [第 56 条 · 分句条件义务](条文补录601.lean#L92) · [第 57 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 59 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 60 条 · 何时开始施行](条文补录001.lean#L234) |
| [吕梁市停车条例](原文/吕梁市停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 排除适用与事项核对](条文补录14201.lean#L25) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L92) · [第 7 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 8 条 · 同句分段核对权利与义务](条文补录13001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L96) · [第 10 条 · 标准规范核对](条文补录1401.lean#L13) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 13 条 · 可选办理方式](条文补录3101.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L100) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [第 16 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 18 条 · 阶段义务](条文补录501.lean#L54) · [第 19 条 · 制定编制主体](条文补录2201.lean#L38) · [第 20 条 · 可选办理方式](条文补录3101.lean#L54) · [第 21 条 · 鼓励事项](条文补录1501.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L104) · [第 23 条 · 期限余量](数值规则.lean#L39) · [第 24 条 · 条件义务](条文补录401.lean#L184) · [第 25 条 · 义务](行为规范001.lean#L108) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 28 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 30 条 · 数量上限](条文补录101.lean#L84) · [31](吕梁市停车条例.lean#L11) · [第 32 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 33 条 · 责任转致核对](条文补录3301.lean#L54) · [第 34 条 · 责令事项核对](条文补录2601.lean#L12) · [第 35 条 · 罚款区间](条文补录001.lean#L247) · [第 36 条 · 罚款区间](条文补录001.lean#L260) · [第 37 条 · 限期指令核对](条文补录2601.lean#L26) · [第 38 条 · 罚款区间](条文补录001.lean#L273) · [39](吕梁市停车条例.lean#L26) · [第 40 条 · 罚款区间](条文补录001.lean#L286) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 42 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 43 条 · 何时开始施行](条文补录001.lean#L299) |
| [吕梁市古树名木保护条例](原文/吕梁市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L198) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 并列公开核对](条文补录2301.lean#L12) · [11](吕梁市古树名木保护条例.lean#L11) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 13 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 15 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 16 条 · 条件义务](条文补录401.lean#L197) · [第 17 条 · 分项义务](条文补录301.lean#L215) · [第 18 条 · 层级履行核对](条文补录4701.lean#L28) · [第 19 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 20 条 · 及时办理](条文补录1201.lean#L52) · [第 21 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [22](吕梁市古树名木保护条例.lean#L50) · [第 23 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 24 条 · 并列公开核对](条文补录2301.lean#L26) · [第 25 条 · 普遍禁止](条文补录701.lean#L53) · [第 26 条 · 禁止行为](条文补录001.lean#L312) · [第 27 条 · 条件义务](条文补录401.lean#L210) · [第 28 条 · 条件义务](条文补录401.lean#L223) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 32 条 · 责任转致核对](条文补录3301.lean#L68) · [第 33 条 · 罚款区间](数值规则.lean#L60) · [第 34 条 · 罚款区间](条文补录001.lean#L332) · [第 35 条 · 罚款区间](条文补录001.lean#L351) · [第 36 条 · 罚款区间](条文补录001.lean#L374) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 39 条 · 何时开始施行](条文补录001.lean#L390) |
| [吕梁市城市绿化条例](原文/吕梁市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L115) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 义务](行为规范001.lean#L119) · [第 9 条 · 义务](行为规范001.lean#L123) · [第 10 条 · 义务](行为规范001.lean#L127) · [第 11 条 · 数量下限](条文补录101.lean#L101) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 13 条 · 分句条件义务](条文补录601.lean#L118) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 通知告知要求](条文补录2401.lean#L37) · [第 17 条 · 期限余量](数值规则.lean#L76) · [第 18 条 · 义务](行为规范001.lean#L131) · [第 19 条 · 分项义务](条文补录301.lean#L236) · [第 20 条 · 条件义务](条文补录401.lean#L236) · [第 21 条 · 分项义务](条文补录301.lean#L256) · [第 22 条 · 禁止](行为规范001.lean#L135) · [第 23 条 · 禁止](行为规范001.lean#L139) · [第 24 条 · 禁止](行为规范001.lean#L143) · [第 25 条 · 禁止](行为规范001.lean#L147) · [第 26 条 · 禁止](行为规范001.lean#L151) · [27](吕梁市城市绿化条例.lean#L11) · [第 28 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 29 条 · 及时办理](条文补录1201.lean#L65) · [第 30 条 · 责任转致核对](条文补录3301.lean#L82) · [第 31 条 · 责令事项核对](条文补录2601.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L403) · [第 33 条 · 罚款区间](条文补录001.lean#L416) · [第 34 条 · 罚款区间](条文补录001.lean#L430) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L12) · [36](吕梁市城市绿化条例.lean#L25) · [第 37 条 · 制定编制主体](条文补录2201.lean#L51) · [第 38 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 39 条 · 何时开始施行](条文补录001.lean#L451) |
| [吕梁市城市道路挖掘管理条例](原文/吕梁市城市道路挖掘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0) | 19 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 5 条 · 并列四项任务](条文补录1101.lean#L26) · [第 6 条 · 及时办理](条文补录1201.lean#L78) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L10) · [8](吕梁市城市道路挖掘管理条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L158) · [第 10 条 · 提前量](条文补录101.lean#L122) · [第 11 条 · 分项义务](条文补录301.lean#L294) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [13](吕梁市城市道路挖掘管理条例.lean#L29) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 15 条 · 罚款上限](条文补录101.lean#L134) · [第 16 条 · 罚款上限](条文补录101.lean#L145) · [第 17 条 · 罚款上限](条文补录101.lean#L156) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 19 条 · 何时开始施行](条文补录001.lean#L464) |
| [吕梁市大气污染防治条例](原文/吕梁市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 分项义务](条文补录301.lean#L317) · [第 6 条 · 义务](行为规范001.lean#L165) · [第 7 条 · 并列行为核对](条文补录2301.lean#L40) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 9 条 · 制定编制主体](条文补录2201.lean#L64) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [13](吕梁市大气污染防治条例.lean#L11) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L29) · [15](吕梁市大气污染防治条例.lean#L40) · [第 16 条 · 并列行为核对](条文补录2301.lean#L54) · [第 17 条 · 并列行为核对](条文补录2301.lean#L68) · [第 18 条 · 分项义务](条文补录301.lean#L341) · [第 19 条 · 罚款区间](数值规则.lean#L91) · [第 20 条 · 罚款区间](条文补录001.lean#L477) · [第 21 条 · 罚款区间](条文补录001.lean#L490) · [第 22 条 · 罚款区间](条文补录001.lean#L503) · [第 23 条 · 罚款区间](条文补录001.lean#L516) · [第 24 条 · 罚款区间](条文补录001.lean#L529) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 26 条 · 何时开始施行](条文补录14202.lean#L31) |
| [吕梁市工业固体废物利用条例](原文/吕梁市工业固体废物利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L359) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 明示途径核对](条文补录2701.lean#L25) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L103) · [8](吕梁市工业固体废物利用条例.lean#L11) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 鼓励事项](条文补录1501.lean#L40) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 会同办理](条文补录1201.lean#L91) · [第 14 条 · 符合要求核对](条文补录3801.lean#L54) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 17 条 · 义务](行为规范001.lean#L172) · [18](吕梁市工业固体废物利用条例.lean#L29) · [第 19 条 · 期限余量](数值规则.lean#L104) · [第 20 条 · 倍数罚款](条文补录101.lean#L167) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 23 条 · 何时开始施行](条文补录001.lean#L542) |
| [吕梁市志愿服务条例](原文/吕梁市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [2](吕梁市志愿服务条例.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 4 条 · 分项义务](条文补录301.lean#L377) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 条件禁止](条文补录401.lean#L249) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 阶段义务](条文补录501.lean#L80) · [12](吕梁市志愿服务条例.lean#L28) · [第 13 条 · 分句条件义务](条文补录601.lean#L131) · [第 14 条 · 鼓励事项](条文补录1501.lean#L54) · [第 15 条 · 会同办理](条文补录1201.lean#L104) · [第 16 条 · 何时开始施行](条文补录001.lean#L555) |
| [吕梁市扬尘污染防治条例](原文/吕梁市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L399) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L179) · [第 6 条 · 义务](行为规范001.lean#L183) · [第 7 条 · 义务](行为规范001.lean#L187) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 分项义务](条文补录301.lean#L416) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 11 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [15](吕梁市扬尘污染防治条例.lean#L52) · [第 16 条 · 义务](行为规范001.lean#L191) · [17](吕梁市扬尘污染防治条例.lean#L66) · [第 18 条 · 义务](行为规范001.lean#L195) · [19](吕梁市扬尘污染防治条例.lean#L11) · [第 20 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L436) · [第 22 条 · 分项义务](条文补录301.lean#L454) · [第 23 条 · 分项义务](条文补录301.lean#L473) · [第 24 条 · 分项义务](条文补录301.lean#L491) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 分句条件义务](条文补录601.lean#L157) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 29 条 · 责任转致核对](条文补录3301.lean#L96) · [第 30 条 · 罚款区间](条文补录001.lean#L568) · [第 31 条 · 罚款区间](条文补录001.lean#L581) · [第 32 条 · 罚款区间](条文补录001.lean#L594) · [第 33 条 · 罚款区间](条文补录001.lean#L607) · [第 34 条 · 罚款区间](数值规则.lean#L118) · [第 35 条 · 罚款区间](条文补录001.lean#L620) · [第 36 条 · 罚款区间](条文补录001.lean#L633) · [第 37 条 · 罚款区间](条文补录001.lean#L646) · [38](吕梁市扬尘污染防治条例.lean#L26) · [第 39 条 · 罚款区间](条文补录001.lean#L659) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 42 条 · 何时开始施行](条文补录001.lean#L672) |
| [吕梁市控制和查处违法建设条例](原文/吕梁市控制和查处违法建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [3](吕梁市控制和查处违法建设条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 6 条 · 及时办理](条文补录1201.lean#L117) · [第 7 条 · 并列义务](条文补录401.lean#L262) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 9 条 · 社会公开](条文补录1201.lean#L130) · [第 10 条 · 分句条件义务](条文补录601.lean#L170) · [第 11 条 · 明示途径核对](条文补录2701.lean#L51) · [12](吕梁市控制和查处违法建设条例.lean#L30) · [第 13 条 · 分项义务](条文补录301.lean#L511) · [第 14 条 · 列举情形之一](条文补录301.lean#L529) · [第 15 条 · 列举情形之一](条文补录301.lean#L547) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 17 条 · 条件许可行为](条文补录901.lean#L38) · [第 18 条 · 条件许可行为](条文补录901.lean#L51) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 20 条 · 阶段义务](条文补录501.lean#L93) · [第 21 条 · 分句条件义务](条文补录601.lean#L196) · [第 22 条 · 期限余量](数值规则.lean#L131) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 24 条 · 数量下限](条文补录101.lean#L181) · [第 25 条 · 罚款区间](条文补录001.lean#L685) · [第 26 条 · 罚款区间](条文补录001.lean#L698) · [第 27 条 · 罚款区间](条文补录001.lean#L711) · [第 28 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 30 条 · 责任转致核对](条文补录3301.lean#L110) · [第 31 条 · 何时开始施行](条文补录001.lean#L724) |
| [吕梁市文明行为促进条例](原文/吕梁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L567) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 并列两项任务](条文补录1101.lean#L52) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 村居委员会职责](条文补录701.lean#L79) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 义务](行为规范001.lean#L202) · [第 9 条 · 制定文件](条文补录1601.lean#L155) · [第 10 条 · 义务](行为规范001.lean#L206) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [14](吕梁市文明行为促进条例.lean#L11) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 19 条 · 制定文件](条文补录1601.lean#L168) · [第 20 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L71) · [第 22 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L90) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 28 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 30 条 · 并列两项任务](条文补录1101.lean#L65) · [第 31 条 · 鼓励事项](条文补录1501.lean#L82) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 33 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 34 条 · 并列行为核对](条文补录2301.lean#L82) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 37 条 · 并列两项任务](条文补录1101.lean#L78) · [第 38 条 · 条件许可行为](条文补录901.lean#L64) · [第 39 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 40 条 · 可选办理方式](条文补录3101.lean#L68) · [41](吕梁市文明行为促进条例.lean#L32) · [第 42 条 · 鼓励事项](条文补录1501.lean#L96) · [第 43 条 · 责任转致核对](条文补录3301.lean#L124) · [第 44 条 · 罚款区间](条文补录001.lean#L737) · [第 45 条 · 罚款区间](条文补录001.lean#L750) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 47 条 · 罚款区间](条文补录001.lean#L763) · [第 48 条 · 罚款区间](数值规则.lean#L146) · [第 49 条 · 罚款上限](条文补录101.lean#L193) · [第 50 条 · 罚款区间](条文补录001.lean#L779) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 52 条 · 罚款区间](条文补录001.lean#L793) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 54 条 · 何时开始施行](条文补录001.lean#L809) |
| [吕梁市机动车和非道路移动机械排气污染防治条例](原文/吕梁市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L584) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 分项义务](条文补录301.lean#L600) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 分项义务](条文补录301.lean#L623) · [第 7 条 · 直接负责事项](条文补录801.lean#L131) · [第 8 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L41) · [第 9 条 · 直接负责事项](条文补录801.lean#L146) · [第 10 条 · 直接负责事项](条文补录801.lean#L161) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [14](吕梁市机动车和非道路移动机械排气污染防治条例.lean#L11) · [第 15 条 · 义务与禁止](条文补录601.lean#L222) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L107) · [第 18 条 · 分项义务](条文补录301.lean#L644) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 21 条 · 会同职责核对](条文补录2801.lean#L39) · [第 22 条 · 制定编制主体](条文补录2201.lean#L77) · [第 23 条 · 会同办理](条文补录1201.lean#L143) · [24](吕梁市机动车和非道路移动机械排气污染防治条例.lean#L55) · [第 25 条 · 加强工作](条文补录1701.lean#L64) · [第 26 条 · 清单义务适用](条文补录2001.lean#L27) · [第 27 条 · 责任转致核对](条文补录3301.lean#L138) · [第 28 条 · 罚款区间](数值规则.lean#L159) · [第 29 条 · 责令事项核对](条文补录2601.lean#L54) · [30](吕梁市机动车和非道路移动机械排气污染防治条例.lean#L26) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 32 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 33 条 · 何时开始施行](条文补录001.lean#L822) |
| [吕梁市村民自建房用作经营场所质量安全管理条例](原文/吕梁市村民自建房用作经营场所质量安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L665) · [第 3 条 · 义务](行为规范001.lean#L213) · [第 4 条 · 村居委员会职责](条文补录701.lean#L92) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L27) · [6](吕梁市村民自建房用作经营场所质量安全管理条例.lean#L11) · [第 7 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 8 条 · 期限余量](数值规则.lean#L172) · [第 9 条 · 条件义务](条文补录401.lean#L275) · [10](吕梁市村民自建房用作经营场所质量安全管理条例.lean#L27) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 12 条 · 分项禁止](条文补录301.lean#L682) · [第 13 条 · 任一情形](条文补录001.lean#L835) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 15 条 · 分句条件义务](条文补录601.lean#L235) · [第 16 条 · 责任转致核对](条文补录3301.lean#L152) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 18 条 · 何时开始施行](条文补录001.lean#L853) |
| [吕梁市柳林泉域水资源保护条例](原文/吕梁市柳林泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录14201.lean#L39) · [4](吕梁市柳林泉域水资源保护条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 加强工作](条文补录1701.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L220) · [第 9 条 · 协调关系核对](条文补录2701.lean#L64) · [第 10 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 11 条 · 禁止行为](条文补录001.lean#L866) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 13 条 · 分项义务](条文补录301.lean#L705) · [第 14 条 · 分项义务](条文补录301.lean#L726) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 16 条 · 并列两项任务](条文补录1101.lean#L91) · [第 17 条 · 加强工作](条文补录1701.lean#L103) · [第 18 条 · 决定审批主体](条文补录2201.lean#L90) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [20](吕梁市柳林泉域水资源保护条例.lean#L26) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 任一情形](条文补录001.lean#L888) · [第 23 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 25 条 · 分项义务](条文补录301.lean#L744) · [第 26 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 27 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 28 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 29 条 · 任一情形](条文补录001.lean#L906) · [第 30 条 · 罚款区间](数值规则.lean#L186) · [第 31 条 · 罚款区间](条文补录001.lean#L923) · [第 32 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 33 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 35 条 · 何时开始施行](条文补录001.lean#L937) |
| [吕梁市横泉水库饮用水水源保护条例](原文/吕梁市横泉水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 并列两项任务](条文补录1101.lean#L104) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 义务](行为规范001.lean#L227) · [8](吕梁市横泉水库饮用水水源保护条例.lean#L11) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 10 条 · 义务](行为规范001.lean#L231) · [第 11 条 · 义务](行为规范001.lean#L235) · [第 12 条 · 分项禁止](条文补录301.lean#L764) · [第 13 条 · 分项禁止](条文补录301.lean#L784) · [第 14 条 · 禁止行为](条文补录001.lean#L950) · [第 15 条 · 义务](行为规范001.lean#L239) · [第 16 条 · 义务](行为规范001.lean#L243) · [第 17 条 · 义务](行为规范001.lean#L247) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 19 条 · 加强工作](条文补录1701.lean#L116) · [第 20 条 · 义务](行为规范001.lean#L251) · [第 21 条 · 义务](行为规范001.lean#L255) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 23 条 · 义务](行为规范001.lean#L259) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [25](吕梁市横泉水库饮用水水源保护条例.lean#L27) · [第 26 条 · 责任转致核对](条文补录3301.lean#L166) · [第 27 条 · 罚款区间](条文补录001.lean#L967) · [第 28 条 · 罚款区间](条文补录001.lean#L983) · [第 29 条 · 罚款区间](条文补录001.lean#L1000) · [第 30 条 · 罚款区间](数值规则.lean#L199) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 32 条 · 何时开始施行](条文补录001.lean#L1013) |
| [吕梁市水土保持条例](原文/吕梁市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L807) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 加强工作](条文补录1701.lean#L129) · [第 7 条 · 制定文件](条文补录1601.lean#L207) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 9 条 · 条件义务](条文补录401.lean#L288) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 条件义务](条文补录401.lean#L301) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 16 条 · 并列行为核对](条文补录2301.lean#L96) · [17](吕梁市水土保持条例.lean#L11) · [第 18 条 · 依法履行事项核对](条文补录5501.lean#L12) · [19](吕梁市水土保持条例.lean#L35) · [第 20 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 26 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 27 条 · 并列两项任务](条文补录1101.lean#L117) · [第 28 条 · 阶段义务](条文补录501.lean#L119) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 30 条 · 条件义务](条文补录401.lean#L314) · [第 31 条 · 比例下限](条文补录101.lean#L204) · [第 32 条 · 加强工作](条文补录1701.lean#L142) · [第 33 条 · 分句条件义务](条文补录601.lean#L248) · [第 34 条 · 办理程度核对](条文补录2501.lean#L78) · [第 35 条 · 层级履行核对](条文补录4701.lean#L73) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 37 条 · 责任转致核对](条文补录3301.lean#L180) · [第 38 条 · 罚款区间](条文补录001.lean#L1026) · [第 39 条 · 罚款区间](条文补录001.lean#L1039) · [第 40 条 · 罚款区间](条文补录001.lean#L1056) · [第 41 条 · 倍数罚款](条文补录101.lean#L219) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 43 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [44](施行日期.lean#L1) |
| [吕梁市水污染防治条例](原文/吕梁市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L823) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 职责分工事项](条文补录801.lean#L236) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 并列行为核对](条文补录2301.lean#L110) · [第 12 条 · 并列三项任务](条文补录1101.lean#L130) · [第 13 条 · 数量下限](条文补录101.lean#L236) · [14](吕梁市水污染防治条例.lean#L11) · [15](吕梁市水污染防治条例.lean#L35) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 17 条 · 并列行为核对](条文补录2301.lean#L124) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L117) · [19](吕梁市水污染防治条例.lean#L67) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 24 条 · 罚款区间](条文补录001.lean#L1072) · [第 25 条 · 罚款区间](条文补录001.lean#L1088) · [第 26 条 · 期限余量](数值规则.lean#L212) · [第 27 条 · 任一情形](条文补录001.lean#L1105) · [第 28 条 · 何时开始施行](条文补录001.lean#L1122) |
| [吕梁市河道管理条例](原文/吕梁市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143) | 41 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 6 条 · 村居委员会职责](条文补录701.lean#L131) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 8 条 · 规定要求核对](条文补录1401.lean#L52) · [第 9 条 · 并列两项任务](条文补录1101.lean#L143) · [第 10 条 · 组织开展职责核对](条文补录2801.lean#L65) · [第 11 条 · 标准规范核对](条文补录1401.lean#L65) · [12](吕梁市河道管理条例.lean#L64) · [第 13 条 · 条件义务](条文补录401.lean#L327) · [第 14 条 · 并列两项任务](条文补录1101.lean#L156) · [第 15 条 · 并列行为核对](条文补录2301.lean#L138) · [第 16 条 · 加强工作](条文补录1701.lean#L168) · [第 17 条 · 周期办理](条文补录1201.lean#L156) · [第 18 条 · 制定文件](条文补录1601.lean#L259) · [第 19 条 · 及时办理](条文补录1201.lean#L169) · [第 20 条 · 阶段义务](条文补录501.lean#L132) · [21](吕梁市河道管理条例.lean#L11) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L143) · [23](吕梁市河道管理条例.lean#L37) · [第 24 条 · 标准规范核对](条文补录1401.lean#L78) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 26 条 · 条件下的两项禁止](条文补录601.lean#L261) · [第 27 条 · 编制文件](条文补录1601.lean#L272) · [第 28 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 31 条 · 并列两项任务](条文补录1101.lean#L169) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 34 条 · 分句条件义务](条文补录601.lean#L274) · [第 35 条 · 阶段义务](条文补录501.lean#L145) · [第 36 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 37 条 · 适用语境与禁止行为](条文补录14803.lean#L11) · [第 38 条 · 责任转致核对](条文补录3301.lean#L194) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 40 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 41 条 · 何时开始施行](条文补录001.lean#L1135) |
| [吕梁市电动自行车管理条例](原文/吕梁市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L839) · [3](吕梁市电动自行车管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 加强工作](条文补录1701.lean#L181) · [第 6 条 · 直接负责事项](条文补录801.lean#L251) · [第 7 条 · 并列两项任务](条文补录1101.lean#L182) · [第 8 条 · 鼓励事项](条文补录1501.lean#L124) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 10 条 · 标准规范核对](条文补录1401.lean#L104) · [第 11 条 · 分项义务](条文补录301.lean#L855) · [第 12 条 · 分项义务](条文补录301.lean#L873) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 14 条 · 鼓励事项](条文补录1501.lean#L138) · [第 15 条 · 日数余量](条文补录001.lean#L1148) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 条件义务](条文补录401.lean#L340) · [第 18 条 · 期限余量](数值规则.lean#L226) · [第 19 条 · 义务](行为规范001.lean#L266) · [第 20 条 · 义务](行为规范001.lean#L270) · [21](吕梁市电动自行车管理条例.lean#L27) · [第 22 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 23 条 · 年满周岁](条文补录101.lean#L248) · [第 24 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 25 条 · 禁止行为](条文补录001.lean#L1165) · [第 26 条 · 逐项分工核对](条文补录4301.lean#L44) · [第 27 条 · 未满周岁](条文补录101.lean#L265) · [第 28 条 · 义务](行为规范001.lean#L274) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 32 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [33](吕梁市电动自行车管理条例.lean#L56) · [第 34 条 · 责任转致核对](条文补录3301.lean#L208) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 37 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L80) · [第 38 条 · 任一情形](条文补录001.lean#L1184) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 40 条 · 罚款区间](条文补录001.lean#L1199) · [第 41 条 · 罚款区间](条文补录001.lean#L1213) · [第 42 条 · 罚款区间](条文补录001.lean#L1226) · [第 43 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 44 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 46 条 · 义务](行为规范001.lean#L278) · [第 47 条 · 何时开始施行](条文补录001.lean#L1239) |
| [吕梁市电梯使用安全条例](原文/吕梁市电梯使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L891) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 7 条 · 并列两项任务](条文补录1101.lean#L195) · [第 8 条 · 鼓励事项](条文补录1501.lean#L152) · [第 9 条 · 适应关系核对](条文补录2701.lean#L77) · [第 10 条 · 日数余量](条文补录001.lean#L1252) · [第 11 条 · 清单义务适用](条文补录2001.lean#L41) · [第 12 条 · 分项义务](条文补录301.lean#L908) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 14 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [15](吕梁市电梯使用安全条例.lean#L11) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 数量下限](条文补录101.lean#L285) · [19](吕梁市电梯使用安全条例.lean#L71) · [第 20 条 · 义务](行为规范001.lean#L285) · [21](吕梁市电梯使用安全条例.lean#L31) · [第 22 条 · 列举情形之一](条文补录301.lean#L926) · [第 23 条 · 罚款区间](条文补录001.lean#L1265) · [第 24 条 · 罚款区间](数值规则.lean#L240) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 26 条 · 责任转致核对](条文补录3301.lean#L222) · [第 27 条 · 何时开始施行](条文补录14202.lean#L45) |
| [吕梁市碛口古镇保护条例](原文/吕梁市碛口古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 并列原则核对](条文补录1401.lean#L117) · [3](吕梁市碛口古镇保护条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L292) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 6 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L296) · [第 8 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 9 条 · 规划方案核对](条文补录1401.lean#L130) · [第 10 条 · 指定事件之后的办理记录](条文补录14801.lean#L10) · [第 11 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 12 条 · 并列两项任务](条文补录1101.lean#L208) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 14 条 · 普遍禁止](条文补录701.lean#L157) · [第 15 条 · 义务](行为规范001.lean#L300) · [第 16 条 · 义务](行为规范001.lean#L304) · [第 17 条 · 禁止行为](条文补录001.lean#L1282) · [第 18 条 · 分项禁止](条文补录301.lean#L948) · [第 19 条 · 禁止行为](条文补录001.lean#L1307) · [第 20 条 · 禁止行为](条文补录001.lean#L1323) · [第 21 条 · 并列两项任务](条文补录1101.lean#L221) · [第 22 条 · 义务](行为规范001.lean#L308) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [24](吕梁市碛口古镇保护条例.lean#L30) · [第 25 条 · 责任转致核对](条文补录3301.lean#L236) · [第 26 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 27 条 · 罚款区间](条文补录001.lean#L1340) · [第 28 条 · 罚款区间](数值规则.lean#L253) · [第 29 条 · 可选行为记录](条文补录9901.lean#L12) · [第 30 条 · 何时开始施行](条文补录001.lean#L1356) |
| [吕梁市禁牧休牧条例](原文/吕梁市禁牧休牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 5 条 · 村居委员会职责](条文补录701.lean#L170) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 7 条 · 加强工作](条文补录1701.lean#L194) · [8](吕梁市禁牧休牧条例.lean#L11) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 10 条 · 义务](行为规范001.lean#L315) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L195) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 并列两项任务](条文补录1101.lean#L234) · [第 16 条 · 层级履行核对](条文补录4701.lean#L88) · [第 17 条 · 并列三项任务](条文补录1101.lean#L247) · [第 18 条 · 结合情形核对](条文补录2701.lean#L90) · [第 19 条 · 责任转致核对](条文补录3301.lean#L250) · [20](吕梁市禁牧休牧条例.lean#L34) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 23 条 · 何时开始施行](条文补录001.lean#L1369) |
| [吕梁市集中供热条例](原文/吕梁市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb) | 57 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L968) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 义务](行为规范001.lean#L322) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L208) · [第 10 条 · 条件义务](条文补录401.lean#L353) · [第 11 条 · 办理管理主体](条文补录2201.lean#L103) · [第 12 条 · 标准规范核对](条文补录1401.lean#L156) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 14 条 · 阶段义务](条文补录501.lean#L171) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 16 条 · 可选决策程序](条文补录3101.lean#L82) · [第 17 条 · 层级履行核对](条文补录4701.lean#L103) · [第 18 条 · 分项义务](条文补录301.lean#L984) · [第 19 条 · 并列行为核对](条文补录2301.lean#L152) · [第 20 条 · 会同办理](条文补录1201.lean#L195) · [第 21 条 · 义务](行为规范001.lean#L326) · [22](吕梁市集中供热条例.lean#L11) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 24 条 · 期限余量](数值规则.lean#L268) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 26 条 · 层级履行核对](条文补录4701.lean#L118) · [第 27 条 · 义务](行为规范001.lean#L330) · [第 28 条 · 义务](行为规范001.lean#L334) · [第 29 条 · 工作日数余量](条文补录001.lean#L1382) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 31 条 · 日数余量](条文补录001.lean#L1399) · [第 32 条 · 公示公开要求](条文补录2401.lean#L50) · [第 33 条 · 分项禁止](条文补录301.lean#L1008) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 35 条 · 日数余量](条文补录001.lean#L1416) · [第 36 条 · 条件义务](条文补录401.lean#L366) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 38 条 · 日数余量](条文补录001.lean#L1429) · [39](吕梁市集中供热条例.lean#L46) · [第 40 条 · 分句条件义务](条文补录601.lean#L287) · [第 41 条 · 并列义务](条文补录401.lean#L379) · [第 42 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 43 条 · 条件义务](条文补录401.lean#L392) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 45 条 · 条件义务](条文补录401.lean#L405) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 47 条 · 立即办理](条文补录1201.lean#L208) · [第 48 条 · 责任转致核对](条文补录3301.lean#L264) · [第 49 条 · 罚款区间](条文补录001.lean#L1442) · [第 50 条 · 罚款区间](条文补录001.lean#L1455) · [第 51 条 · 罚款区间](条文补录001.lean#L1468) · [第 52 条 · 罚款区间](条文补录001.lean#L1481) · [第 53 条 · 罚款区间](条文补录001.lean#L1494) · [第 54 条 · 罚款区间](条文补录001.lean#L1508) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 56 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 57 条 · 何时开始施行](条文补录001.lean#L1522) |
| [吕梁市非物质文化遗产保护条例](原文/吕梁市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 3 条 · 地域和事项](条文补录301.lean#L1031) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 6 条 · 分项义务](条文补录301.lean#L1047) · [第 7 条 · 职责分工事项](条文补录801.lean#L296) · [第 8 条 · 加强工作](条文补录1701.lean#L207) · [第 9 条 · 层级履行核对](条文补录4701.lean#L133) · [第 10 条 · 并列两项任务](条文补录1101.lean#L260) · [第 11 条 · 会同职责核对](条文补录2801.lean#L78) · [第 12 条 · 条件义务](条文补录401.lean#L418) · [第 13 条 · 并列行为核对](条文补录2301.lean#L166) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L363) · [16](吕梁市非物质文化遗产保护条例.lean#L11) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L103) · [18](吕梁市非物质文化遗产保护条例.lean#L26) · [19](吕梁市非物质文化遗产保护条例.lean#L43) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 21 条 · 组织活动](条文补录1701.lean#L220) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 23 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 27 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 28 条 · 何时开始施行](条文补录14202.lean#L59) |
