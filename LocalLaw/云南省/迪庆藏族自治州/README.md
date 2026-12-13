# 迪庆藏族自治州地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 5 件**　共归档 5 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 196 / 196 个可计条号，其中 192 条涉及具体规则，另有 4 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [迪庆藏族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9)

索引公布日 2024-09-30，施行日 2025-01-01。

> 第四条　自治州、县（市）人民政府应当加强对乡村清洁工作的领导，将乡村清洁工作纳入国民经济和社会发展规划，所需经费列入同级财政预算，加强基础设施建设、运营和管理，建立健全考核评价机制。

[第 4 条 · 自治州、县（市）人民政府规划、经费、设施及考核义务 · 查看 Lean 形式化](迪庆藏族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府规划、经费、设施及考核义务。对纳入发展规划、经费列入同级财政预算、加强设施建设运营管理、建立健全考核评价机制分别建模。 -/
def cleaningAdministration (planning localBudget facilities evaluation : Bool) : Bool :=
  planning && localBudget && facilities && evaluation

theorem same_level_budget_required (planning facilities evaluation : Bool) :
    cleaningAdministration planning false facilities evaluation = false := by
  simp [cleaningAdministration]

example : cleaningAdministration true true true true = true := by decide
example : cleaningAdministration true true false true = false := by decide
```

</details>

> 第七条　村（居）民委员会、村（居）民小组可以通过村规民约（居民公约）约定乡村清洁内容，制定乡村清洁管理制度。鼓励通过“一事一议”等方式，确定保洁方式、保洁人员聘用、清洁费用收支等事项。宣传引导文明健康、绿色环保生活方式。
> 村（居）民委员会、村（居）民小组收取的清洁费应当专款专用，定期公布清洁费收支使用情况，接受群众监督。

[第 7 条 · 第二款清洁费管理 · 查看 Lean 形式化](迪庆藏族自治州乡村清洁条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款清洁费管理。对村（居）民委员会、村（居）民小组已收取清洁费的情形，合取专款专用、定期公布收支使用情况和接受群众监督。 -/
def collectedCleaningFeeManagement
    (earmarked periodicDisclosure publicOversight : Bool) : Bool :=
  earmarked && periodicDisclosure && publicOversight

theorem periodic_disclosure_required (earmarked publicOversight : Bool) :
    collectedCleaningFeeManagement earmarked false publicOversight = false := by
  simp [collectedCleaningFeeManagement]

example : collectedCleaningFeeManagement true true true = true := by decide
example : collectedCleaningFeeManagement true true false = false := by decide
```

</details>

> 第八条　村（居）民委员会、村（居）民小组负责本区域内的清洁工作，组织本区域村（居）民开展村道路、广场、沟渠、河流、公厕等公共区域的环境整治和净化、绿化、美化、亮化工作。

[第 8 条 · 村居组织的区域清洁及组织义务 · 查看 Lean 形式化](迪庆藏族自治州乡村清洁条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居组织的区域清洁及组织义务。村居委会或小组负责本区清洁并组织本区村居民整治和维护公共区域 -/
def villageCommitteePublicCleaning (committee residentsGroup ownArea publicArea organizesLocalResidents : Bool) : Bool :=
  (committee || residentsGroup) && ownArea && publicArea && organizesLocalResidents

theorem villageCommitteePublicCleaningBoundary :
    villageCommitteePublicCleaning true true true true true = true ∧ villageCommitteePublicCleaning true true true true false = false := by decide

example : villageCommitteePublicCleaning true true true true true = true := by decide
example : villageCommitteePublicCleaning true true true true false = false := by decide
```

</details>

> 第十九条　乡村集贸市场、公共活动场所、旅游景点、商店、餐馆、酒店等应当定期开展环境卫生保洁消杀工作，落实卫生防疫和灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物防治措施。

[第 19 条 · 乡村场所定期保洁卫生职责 · 查看 Lean 形式化](迪庆藏族自治州乡村清洁条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村场所定期保洁卫生职责。条列乡村场所应定期保洁消杀并落实卫生防疫措施 -/
def ruralVenueHygieneRequirement (listedRuralVenue periodicCleaning hygieneMeasuresImplemented : Bool) : Bool :=
  listedRuralVenue && periodicCleaning && hygieneMeasuresImplemented

theorem ruralVenueHygieneRequirementBoundary :
    ruralVenueHygieneRequirement true true true = true ∧ ruralVenueHygieneRequirement true true false = false := by decide

example : ruralVenueHygieneRequirement true true true = true := by decide
example : ruralVenueHygieneRequirement true true false = false := by decide
```

</details>

> 第二十六条　本条例自2025年1月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250101 day

theorem boundary : ¬ started 20241231 ∧ started 20250101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [迪庆藏族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9)

索引公布日 2025-04-01，施行日 2025-04-01。

> 第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。

[第 2 条 · 法规及立法行为 · 查看 Lean 形式化](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规及立法行为。三种法规的制定、修改和废止均适用条例 -/
inductive Instrument where
  | localRegulation | autonomyRegulation | separateRegulation | other
inductive LegislativeAct where
  | enact | amend | repeal | interpret
def inScope : Instrument → LegislativeAct → Bool
  | .other, _ | _, .interpret => false
  | _, _ => true
theorem amendmentInScope : inScope .autonomyRegulation .amend = true := rfl
example : inScope .separateRegulation .repeal = true := rfl
example : inScope .other .enact = false := rfl
```

</details>

> 第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。
> 地方性法规草案由自治州人民代表大会法制委员会（以下简称法制委员会）负责统一审议，自治条例、单行条例草案由自治州人民代表大会民族宗教与外事华侨委员会（以下简称民宗与外侨委员会）负责审议。

[第 8 条 · 草案分工 · 查看 Lean 形式化](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 草案分工。地方性法规草案由法制委员会统一审议，自治条例和单行条例由民宗与外侨委员会审议 -/
inductive DraftKind where
  | localRegulation | autonomyRegulation | separateRegulation
inductive Committee where
  | legalAffairs | ethnicReligiousForeignAndOverseasAffairs
def reviewingCommittee : DraftKind → Committee
  | .localRegulation => .legalAffairs
  | .autonomyRegulation | .separateRegulation => .ethnicReligiousForeignAndOverseasAffairs
theorem autonomyAndSeparateSameCommittee :
    reviewingCommittee .autonomyRegulation = reviewingCommittee .separateRegulation := rfl
example : reviewingCommittee .localRegulation = .legalAffairs := rfl
example : reviewingCommittee .separateRegulation ≠ .legalAffairs := by intro h; cases h
```

</details>

> 第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。

[第 9 条 · 常务委员会会议议程 · 查看 Lean 形式化](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会会议议程。项目未列入年度计划时通常不列入议程 -/
inductive AgendaDefault where
  | normallyExcluded | noExclusionOnThisGround
def agendaDefault (inAnnualPlan : Bool) : AgendaDefault :=
  if inAnnualPlan then .noExclusionOnThisGround else .normallyExcluded
theorem unplannedProjectNormallyExcluded :
    agendaDefault false = .normallyExcluded := rfl
example : agendaDefault true = .noExclusionOnThisGround := rfl
example : agendaDefault false ≠ .noExclusionOnThisGround := by intro h; cases h
```

</details>

> 第三十七条　常务委员会会议对地方性法规案进行第三次审议和多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 37 条 · 地方性法规案第三次及之后审议 · 查看 Lean 形式化](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规案第三次及之后审议。达到第三次审议时，法制委员会报告修改情况，分组会议审议修改稿 -/
def laterReviewSteps (localDraft : Bool) (reading : Nat) : Bool × Bool :=
  if localDraft && decide (3 ≤ reading) then (true, true) else (false, false)
theorem thirdOrLaterRequiresBoth (reading : Nat) (h : 3 ≤ reading) :
    laterReviewSteps true reading = (true, true) := by
  simp [laterReviewSteps, h]
example : laterReviewSteps true 4 = (true, true) := rfl
example : laterReviewSteps true 2 = (false, false) := rfl
```

</details>

> 第四十六条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由有关委员会根据省人民代表大会常务委员会提出的修改意见，进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 46 条 · 省级退回修改后的重新报批 · 查看 Lean 形式化](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级退回修改后的重新报批。有关委员会按退修意见审议修改并报告，经主任会议决定、州人大或其常委会审议通过后重新报批 -/
def readyForResubmission (returnedForRevision revisionAndReport directorsDecided
    congressPassed standingCommitteePassed : Bool) : Bool :=
  returnedForRevision && revisionAndReport && directorsDecided &&
    (congressPassed || standingCommitteePassed)
theorem directorsDecisionRequired (returned revision congress standing : Bool) :
    readyForResubmission returned revision false congress standing = false := by
  simp [readyForResubmission]
example : readyForResubmission true true true false true = true := rfl
example : readyForResubmission true true true false false = false := rfl
```

</details>

> 第五十一条　自治州人民代表大会及其常务委员会通过的法规解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。

[第 51 条 · 法规解释权限与效力 · 查看 Lean 形式化](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释权限与效力。州人大及其常委会通过的法规由常委会解释，解释与法规效力相同 -/
inductive AdoptingBody where
  | congress | standingCommittee | other
def interpretationRule : AdoptingBody → Option (AdoptingBody × Bool)
  | .congress | .standingCommittee => some (.standingCommittee, true)
  | .other => none
theorem congressRegulationInterpretation :
    interpretationRule .congress = some (.standingCommittee, true) := rfl
example : interpretationRule .standingCommittee = some (.standingCommittee, true) := rfl
example : interpretationRule .other = none := rfl
```

</details>

> 第五十六条　本条例自公布之日起施行。

[第 56 条 · 施行日期 · 查看 Lean 形式化](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。条例从索引载明的公布日 2025 年 4 月 1 日起施行 -/
def effectiveStartingPublication (dateCode : Nat) : Bool :=
  decide (20250401 ≤ dateCode)
theorem appliesOnPublicationDay : effectiveStartingPublication 20250401 = true := rfl
example : effectiveStartingPublication 20250402 = true := rfl
example : effectiveStartingPublication 20250331 = false := rfl
```

</details>

### [迪庆藏族自治州古树名木保护管理条例](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3)

索引公布日 2020-08-11，施行日 2021-01-01。

> 第十六条　在古树名木树冠垂直投影外5米范围周边，建设工程施工影响古树名木正常生长的，建设单位应当采取避让措施；无法避让的，建设单位应当在施工前制定保护方案并组织实施。古树名木行政主管部门可以根据古树名木保护的需要，向建设单位提出相应的保护要求，并加强监督检查。

[第 16 条 · 古树名木周边建设工程 · 查看 Lean 形式化](迪庆藏族自治州古树名木保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木周边建设工程。用已位于树冠垂直投影外侧的施工点至投影边界的厘米距离、是否影响生长及能否避让刻画建设单位义务。 -/
inductive ConstructionDuty where
  | none
  | avoid
  | planBeforeWorksAndImplement
  deriving DecidableEq

def constructionDuty
    (distanceCm : Nat) (affectsGrowth canAvoid : Bool) : ConstructionDuty :=
  if distanceCm ≤ 500 ∧ affectsGrowth = true then
    if canAvoid then .avoid else .planBeforeWorksAndImplement
  else
    .none

theorem unavoidableImpactRequiresProtectionPlan
    (distanceCm : Nat) (withinRange : distanceCm ≤ 500) :
    constructionDuty distanceCm true false = .planBeforeWorksAndImplement := by
  simp [constructionDuty, withinRange]

example : constructionDuty 500 true true = .avoid := by decide
example : constructionDuty 500 true false = .planBeforeWorksAndImplement := by decide
example : constructionDuty 501 true false = .none := by decide
```

</details>

> 第二十条　任何单位和个人不得擅自处理未经确认死亡并注销的古树名木。
> 古树名木死亡的，养护责任人应当及时向县级古树名木行政主管部门报告，经查明原因并且明确责任后，上报州级古树名木行政主管部门核准，予以注销。因人为因素故意导致古树名木死亡的，依法追究相关法律责任后核准注销。
> 除具有重要文化、景观、科研价值的应当采取相应措施予以保留外，已注销死亡的古树名木，可以由所有权人依法处置。

[第 20 条 · 已死亡古树名木的所有权人处置 · 查看 Lean 形式化](迪庆藏族自治州古树名木保护管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已死亡古树名木的所有权人处置。将确认死亡、已注销和重要文化、景观、科研价值作为本条所规定的处置条件。 -/
def ownerDisposalAllowed
    (deathConfirmed deregistered cultural landscape research : Bool) : Bool :=
  deathConfirmed && deregistered && !(cultural || landscape || research)

theorem retentionValuePrecludesOwnerDisposal
    (cultural landscape research : Bool)
    (hasRetentionValue : (cultural || landscape || research) = true) :
    ownerDisposalAllowed true true cultural landscape research = false := by
  simp [ownerDisposalAllowed, hasRetentionValue]

example : ownerDisposalAllowed true true false false false = true := rfl
example : ownerDisposalAllowed true true false true false = false := rfl
example : ownerDisposalAllowed true false false false false = false := rfl
```

</details>

### [迪庆藏族自治州非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249)

国家库镜像公布日 2023-08-09，施行日 2023-10-01。

> 第三十三条　自治州、县（市）人民政府补助本级代表性传承人传承经费应当每人每年不低于上一级代表性传承人补助经费的50%；对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。

[第 33 条 · 传承经费补助比例 · 查看 Lean 形式化](迪庆藏族自治州非物质文化遗产保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- reference 为上一级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 50 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 50 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 50 := by unfold meetsShare; decide
example : ¬ meetsShare 101 50 := by unfold meetsShare; decide
example : meetsShare 101 51 := by unfold meetsShare; decide
```

</details>

### [迪庆藏族自治州香格里拉城市管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3)

索引公布日 2018-10-09，施行日 2018-11-01。

> 第十一条　建筑施工现场应当符合相关要求，实行封闭施工管理，周边设置围档。围档高度不得低于1.8米，城区主要路段围档高度不得低于2.5米。
> 建筑施工现场出入口应当设置清洗设施，出入的运输车辆应当保持清洁。运输散装建筑材料、渣土等应当密闭、包扎或者覆盖，避免泄漏、遗撒。
> 建筑垃圾应当按照要求进行处置。

[第 11 条 · 第一款围挡高度 · 查看 Lean 形式化](迪庆藏族自治州香格里拉城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款围挡高度。施工围挡一般至少180厘米，城区主要路段至少250厘米 -/
def minimumEnclosureHeightCm (mainUrbanRoad : Bool) : Nat :=
  if mainUrbanRoad then 250 else 180

def enclosureHeightComplies (mainUrbanRoad : Bool) (heightCm : Nat) : Prop :=
  minimumEnclosureHeightCm mainUrbanRoad ≤ heightCm

theorem main_road_height_meets_general_minimum (height : Nat)
    (h : enclosureHeightComplies true height) : enclosureHeightComplies false height :=
  Nat.le_trans (by decide : 180 ≤ 250) h

example : enclosureHeightComplies true 250 := by
  unfold enclosureHeightComplies minimumEnclosureHeightCm
  decide
example : ¬ enclosureHeightComplies true 249 := by
  unfold enclosureHeightComplies minimumEnclosureHeightCm
  decide
```

</details>

> 第十八条　城市市容和环境卫生管理实行责任制。
> 建（构）筑物或者其他设施、场所的所有权人是市容和环境卫生责任人。所有权人、使用人、管理人之间约定管理责任的，从其约定。
> 市容和环境卫生责任人不明确的，由环境卫生主管部门确定。

[第 18 条 · 市容和环境卫生责任人 · 查看 Lean 形式化](迪庆藏族自治州香格里拉城市管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生责任人。有管理责任约定的从约定，责任人明确且无约定时以所有权人为责任人，责任人不明确时由环境卫生主管部门确定 -/
inductive Responsibility where
  | owner | agreedParty | authorityDetermination
  deriving DecidableEq

def sanitationResponsibility (agreement ownerIdentified : Bool) : Responsibility :=
  if agreement then .agreedParty
  else if ownerIdentified then .owner
  else .authorityDetermination

theorem authority_determines_unclear_responsibility :
    sanitationResponsibility false false = .authorityDetermination := rfl

example : sanitationResponsibility true true = .agreedParty := rfl
example : sanitationResponsibility false true ≠ .authorityDetermination := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [迪庆藏族自治州乡村清洁条例](原文/迪庆藏族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14008.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14025.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [4](迪庆藏族自治州乡村清洁条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14014.lean#L10) · [第 6 条 · 职责清单中适用项目的记录](条文补录14009.lean#L12) · [7](迪庆藏族自治州乡村清洁条例.lean#L26) · [8](迪庆藏族自治州乡村清洁条例.lean#L53) · [第 9 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 10 条 · 机构身份与职责记录](条文补录14016.lean#L10) · [第 11 条 · 适用语境与履行义务](条文补录14026.lean#L11) · [第 12 条 · 机构身份与应办事项记录](条文补录14016.lean#L28) · [第 13 条 · 机构身份与应办事项记录](条文补录14016.lean#L46) · [第 14 条 · 实际情况和需要核对](条文补录14001.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14016.lean#L64) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 18 条 · 机构身份与应办事项记录](条文补录14016.lean#L82) · [19](迪庆藏族自治州乡村清洁条例.lean#L67) · [第 20 条 · 机构身份与应办事项记录](条文补录14016.lean#L100) · [第 21 条 · 机构身份与应办事项记录](条文补录14016.lean#L118) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 23 条 · 适用语境与行使权利](条文补录14026.lean#L28) · [第 24 条 · 处理依据转引核对](条文补录14005.lean#L11) · [第 25 条 · 处理依据转引核对](条文补录14005.lean#L29) · [26](施行日期.lean#L1) |
| [迪庆藏族自治州人民代表大会及其常务委员会立法条例](原文/迪庆藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [8](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L27) · [9](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L45) · [第 10 条 · 办理程度核对](条文补录2501.lean#L13) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L13) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 28 条 · 可选决策程序](条文补录3101.lean#L40) · [第 29 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 30 条 · 派员职责核对](条文补录2801.lean#L26) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 条件义务](条文补录401.lean#L15) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 34 条 · 所列节点之后的承办核对](条文补录10601.lean#L46) · [第 35 条 · 过半数](条文补录101.lean#L26) · [第 36 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [37](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L59) · [第 38 条 · 可选决策程序](条文补录3101.lean#L54) · [第 39 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 40 条 · 数量下限](条文补录101.lean#L39) · [第 41 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 42 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 43 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 44 条 · 期限余量](数值规则.lean#L11) · [第 45 条 · 日数余量](条文补录001.lean#L14) · [46](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L72) · [第 47 条 · 义务](行为规范001.lean#L16) · [第 48 条 · 条件义务](条文补录401.lean#L28) · [第 49 条 · 报告报送要求](条文补录2401.lean#L11) · [第 50 条 · 数量下限](条文补录101.lean#L53) · [51](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L87) · [第 52 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 55 条 · 义务](行为规范001.lean#L20) · [56](迪庆藏族自治州人民代表大会及其常务委员会立法条例.lean#L102) |
| [迪庆藏族自治州古树名木保护管理条例](原文/迪庆藏族自治州古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14008.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14025.lean#L26) · [第 3 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14026.lean#L45) · [第 5 条 · 机构身份与应办事项记录](条文补录14016.lean#L136) · [第 6 条 · 指定主体实际经办的核对](条文补录14014.lean#L27) · [第 7 条 · 指定主体实际经办的核对](条文补录14014.lean#L44) · [第 8 条 · 制度运行与推行核对](条文补录14013.lean#L11) · [第 9 条 · 指定主体实际经办的核对](条文补录14014.lean#L61) · [第 10 条 · 机构身份与应办事项记录](条文补录14016.lean#L154) · [第 11 条 · 完整前件与可选分支](条文补录14004.lean#L11) · [第 12 条 · 指定主体实际经办的核对](条文补录14014.lean#L78) · [第 13 条 · 机构身份与应办事项记录](条文补录14016.lean#L172) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14026.lean#L62) · [16](迪庆藏族自治州古树名木保护管理条例.lean#L11) · [第 17 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L12) · [第 18 条 · 适用语境与履行义务](条文补录14026.lean#L79) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [20](迪庆藏族自治州古树名木保护管理条例.lean#L38) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 22 条 · 责令限期改正事项核对](条文补录14006.lean#L11) · [第 23 条 · 处罚条件及认定核对](条文补录14005.lean#L47) · [第 24 条 · 处分对象及认定核对](条文补录14005.lean#L65) · [第 25 条 · 转引依据与办理记录](条文补录14012.lean#L10) · [第 26 条 · 指定主体实际经办的核对](条文补录14014.lean#L95) · [第 27 条 · 转引依据与办理记录](条文补录14012.lean#L26) · [第 28 条 · 何时开始施行](条文补录14201.lean#L14) |
| [迪庆藏族自治州非物质文化遗产保护条例](原文/迪庆藏族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14008.lean#L47) · [第 2 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 3 条 · 完整前件与适用依据分支](条文补录14004.lean#L28) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 适用语境与履行义务](条文补录14026.lean#L96) · [第 6 条 · 机构身份与应办事项记录](条文补录14016.lean#L190) · [第 7 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 8 条 · 两项措施逐项核对](条文补录14019.lean#L12) · [第 9 条 · 同句分段核对可选行为与义务](条文补录14017.lean#L12) · [第 10 条 · 主语或事项与履行记录](条文补录14007.lean#L12) · [第 11 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 13 条 · 指定主体实际经办的核对](条文补录14014.lean#L112) · [第 14 条 · 指定主体实际经办的核对](条文补录14014.lean#L129) · [第 15 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 16 条 · 列举事项的分项归属](条文补录14009.lean#L29) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 18 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 19 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 20 条 · 指定主体实际经办的核对](条文补录14014.lean#L146) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 22 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 23 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 24 条 · 两项措施逐项核对](条文补录14019.lean#L31) · [第 25 条 · 并列主体的禁止行为](条文补录14020.lean#L11) · [第 26 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [第 27 条 · 指定主体实际经办的核对](条文补录14014.lean#L163) · [第 28 条 · 报请批准或通过与结果记录](条文补录14022.lean#L13) · [第 29 条 · 适用语境与履行义务](条文补录14026.lean#L113) · [第 30 条 · 职责清单中适用项目的记录](条文补录14009.lean#L46) · [第 31 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 32 条 · 适用语境与履行义务](条文补录14026.lean#L130) · [33](迪庆藏族自治州非物质文化遗产保护条例.lean#L12) · [第 34 条 · 工作措施与目标分列核对](条文补录14019.lean#L50) · [第 35 条 · 处分对象及认定核对](条文补录14005.lean#L83) · [第 36 条 · 刑事责任分支](条文补录14023.lean#L13) · [第 37 条 · 责令限期改正事项核对](条文补录14006.lean#L26) · [第 38 条 · 完整前件与适用依据分支](条文补录14004.lean#L45) · [第 39 条 · 转引依据与办理记录](条文补录14012.lean#L42) · [第 40 条 · 何时开始施行](条文补录14201.lean#L28) |
| [迪庆藏族自治州香格里拉城市管理条例](原文/迪庆藏族自治州香格里拉城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14008.lean#L65) · [第 2 条 · 指定主体实际经办的核对](条文补录14014.lean#L180) · [第 3 条 · 适用语境与履行义务](条文补录14026.lean#L147) · [第 4 条 · 机构身份与应办事项记录](条文补录14016.lean#L208) · [第 5 条 · 正向行为及其限定核对](条文补录14021.lean#L12) · [第 6 条 · 协同原则与两端核对](条文补录14018.lean#L11) · [第 7 条 · 同一义务下的连续要求记录](条文补录14002.lean#L113) · [第 8 条 · 同句分段核对义务与义务](条文补录14017.lean#L30) · [第 9 条 · 同一义务下的连续要求记录](条文补录14002.lean#L130) · [第 10 条 · 列举禁令的行为命中](条文补录14009.lean#L63) · [11](迪庆藏族自治州香格里拉城市管理条例.lean#L11) · [第 12 条 · 适用语境与履行义务](条文补录14026.lean#L164) · [第 13 条 · 同句分段核对义务与义务](条文补录14017.lean#L48) · [第 14 条 · 列举禁令的行为命中](条文补录14009.lean#L80) · [第 15 条 · 列举禁令的行为命中](条文补录14009.lean#L97) · [第 16 条 · 适用语境与履行义务](条文补录14026.lean#L181) · [第 17 条 · 正向行为及其限定核对](条文补录14021.lean#L28) · [18](迪庆藏族自治州香格里拉城市管理条例.lean#L35) · [第 19 条 · 适用语境与履行义务](条文补录14026.lean#L198) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 21 条 · 并列主体的行为义务](条文补录14020.lean#L26) · [第 22 条 · 禁令和禁令分句分别核对](条文补录14027.lean#L12) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 24 条 · 适用语境与履行义务](条文补录14026.lean#L215) · [第 25 条 · 直接禁止行为](条文补录14024.lean#L13) · [第 26 条 · 列举禁令的行为命中](条文补录14009.lean#L114) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 28 条 · 列举前两项禁止核对](条文补录14011.lean#L11) · [第 29 条 · 适用语境与选择办理](条文补录14026.lean#L232) · [第 30 条 · 同句分段核对义务与义务](条文补录14017.lean#L66) · [第 31 条 · 同句分段核对义务与义务](条文补录14017.lean#L84) · [第 32 条 · 适用语境与履行义务](条文补录14026.lean#L249) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 34 条 · 指定事件之后的办理记录](条文补录14010.lean#L10) · [第 35 条 · 逐项禁止与行为发生核对](条文补录14015.lean#L12) · [第 36 条 · 适用语境与履行义务](条文补录14026.lean#L266) · [第 37 条 · 同句分段核对义务与禁止](条文补录14017.lean#L102) · [第 38 条 · 适用语境与履行义务](条文补录14026.lean#L283) · [第 39 条 · 适用语境与禁止行为](条文补录14026.lean#L300) · [第 40 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 41 条 · 列举行为择一核对](条文补录14003.lean#L11) · [第 42 条 · 完整前件与适用依据分支](条文补录14004.lean#L62) · [第 43 条 · 责令事项及前提核对](条文补录14801.lean#L11) · [第 44 条 · 责令事项及前提核对](条文补录14005.lean#L101) · [第 45 条 · 机构身份与可选事项记录](条文补录14016.lean#L226) · [第 46 条 · 何时开始施行](条文补录14201.lean#L42) |
