# 呼和浩特市地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 65 件**　共归档 65 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,483 / 2,483 个可计条号，其中 2,421 条涉及具体规则，另有 62 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [呼和浩特市中心城区环城水带保护条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6)

索引公布日 2024-08-01，施行日 2024-09-01。

> 第二条　本条例适用于呼和浩特中心城区环城水带（以下简称环城水带）的规划建设、保护利用和监督管理。
> 本条例所称环城水带，是指北至京藏高速，南至银河南街，东至哈拉沁路、万通路，西至西二环快速路，包含东河、小黑河、扎达盖河、乌里沙河流经中心城区的河道、滨水绿地及其附属设施。

[第 2 条 · 环城水带设施的空间范围及事项适用 · 查看 Lean 形式化](呼和浩特市中心城区环城水带保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环城水带设施的空间范围及事项适用。对位于所列界址范围、属于列举河流中心城区河道或其滨水绿地、附属设施的对象，条例适用于规划建设、保护利用和监督管理。 -/
inductive WaterBeltActivity where
  | planningAndConstruction | protectionAndUse | supervisionAndManagement | other

def waterBeltActivityCovered (withinBoundaries listedRiverFeature : Bool) :
    WaterBeltActivity → Bool
  | .planningAndConstruction | .protectionAndUse | .supervisionAndManagement =>
      withinBoundaries && listedRiverFeature
  | .other => false

theorem boundaryForCoveredWaterBeltActivities (withinBoundaries : Bool) :
    waterBeltActivityCovered withinBoundaries true .planningAndConstruction = withinBoundaries ∧
    waterBeltActivityCovered withinBoundaries true .protectionAndUse = withinBoundaries ∧
    waterBeltActivityCovered withinBoundaries true .supervisionAndManagement = withinBoundaries := by
  simp [waterBeltActivityCovered]

example : waterBeltActivityCovered true true .supervisionAndManagement = true := rfl
example : waterBeltActivityCovered false true .protectionAndUse = false := rfl
example : waterBeltActivityCovered true false .planningAndConstruction = false := rfl
```

</details>

> 第十二条　市人民政府和新城区、回民区、玉泉区、赛罕区人民政府生态环境主管部门负责依法定期开展水环境监测，通报监测数据。
> 市人民政府和新城区、回民区、玉泉区、赛罕区人民政府水行政主管部门负责实施环城水带内水资源的管理工作，对环城水带内河道、河岸护堤、防护栏、水资源开发利用等基础情况定期进行调查，建立和完善水资源档案和动态保护体系，及时补充更新环城水带内水资源档案。

[第 12 条 · 市及四区主管部门的监测和调查分工 · 查看 Lean 形式化](呼和浩特市中心城区环城水带保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市及四区主管部门的监测和调查分工。市及四区生态环境主管部门定期监测水环境并通报数据，水行政主管部门定期调查环城水带水资源等基础情况。 -/
inductive WaterBeltDepartment where
  | ecology | waterAdministration

inductive WaterBeltTask where
  | periodicMonitoring | reportMonitoringData | periodicSurvey

def assignedWaterBeltTask (listedGovernment : Bool) :
    WaterBeltDepartment → WaterBeltTask → Bool
  | .ecology, .periodicMonitoring | .ecology, .reportMonitoringData
  | .waterAdministration, .periodicSurvey => listedGovernment
  | _, _ => false

theorem monitoringAndSurveyAssignedByDepartment (listedGovernment : Bool)
    (office : WaterBeltDepartment) :
    (assignedWaterBeltTask listedGovernment office .periodicMonitoring = true ∧
      assignedWaterBeltTask listedGovernment office .reportMonitoringData = true ↔
      listedGovernment = true ∧ office = .ecology) ∧
    (assignedWaterBeltTask listedGovernment office .periodicSurvey = true ↔
      listedGovernment = true ∧ office = .waterAdministration) := by
  cases office <;> simp [assignedWaterBeltTask]

example : assignedWaterBeltTask true .ecology .reportMonitoringData = true := rfl
example : assignedWaterBeltTask true .waterAdministration .periodicMonitoring = false := rfl
example : assignedWaterBeltTask false .waterAdministration .periodicSurvey = false := rfl
```

</details>

### [呼和浩特市人民代表大会代表工作条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第八条　代表联组活动每半年至少一次；代表小组活动每季度至少一次。

[第 8 条 · 代表联组和代表小组的活动频次 · 查看 Lean 形式化](呼和浩特市人民代表大会代表工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表联组和代表小组的活动频次。在所考察半年内，联组至少活动一次，小组在该半年各季度至少活动一次。 -/
def meetsHalfYearActivityFrequency (jointGroup firstQuarter secondQuarter : Nat) : Bool :=
  decide (1 ≤ jointGroup ∧ 1 ≤ firstQuarter ∧ 1 ≤ secondQuarter)

theorem minimumMeetingFrequencies : meetsHalfYearActivityFrequency 1 1 1 = true := by decide

example : meetsHalfYearActivityFrequency 3 2 1 = true := by decide
example : meetsHalfYearActivityFrequency 1 2 0 = false := by decide
example : meetsHalfYearActivityFrequency 0 2 2 = false := by decide
```

</details>

> 第二十五条　常务委员会主任、副主任要定期接待代表。

[第 25 条 · 常委会负责人接待代表 · 查看 Lean 形式化](呼和浩特市人民代表大会代表工作条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会负责人接待代表。常委会主任、副主任须定期接待代表。 -/
def delegateReception (chairOrViceChair regularReception : Bool) : Bool :=
  !(chairOrViceChair) || (regularReception)
theorem delegateReceptionRequired (regularReception : Bool) :
    delegateReception true regularReception = true ↔ regularReception = true := by
  simp [delegateReception]
example : delegateReception true true = true := by decide
example : delegateReception true false = false := by decide
```

</details>

> 第二十六条　常务委员会组成人员到基层视察、调查研究，要走访所在地的代表，听取他们的意见和要求。

[第 26 条 · 基层调研走访 · 查看 Lean 形式化](呼和浩特市人民代表大会代表工作条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层调研走访。常委会组成人员下基层视察调研时，走访当地代表、听取意见和要求。 -/
def grassrootsDelegateConsultation (standingCommitteeMember grassrootsInspectionOrResearch visitsLocalDelegates hearsViewsAndRequests : Bool) : Bool :=
  !(standingCommitteeMember && grassrootsInspectionOrResearch) || (visitsLocalDelegates && hearsViewsAndRequests)
theorem grassrootsDelegateConsultationRequired (visitsLocalDelegates hearsViewsAndRequests : Bool) :
    grassrootsDelegateConsultation true true visitsLocalDelegates hearsViewsAndRequests = true ↔ visitsLocalDelegates = true ∧ hearsViewsAndRequests = true := by
  simp [grassrootsDelegateConsultation, Bool.and_eq_true]
example : grassrootsDelegateConsultation true true true true = true := by decide
example : grassrootsDelegateConsultation true true false true = false := by decide
```

</details>

> 第三十条　各旗县区人民代表大会常务委员会、呼和浩特警备区政治工作处要指定一名代表工作联络员，负责本旗县区和解放军、武警代表联组、代表小组活动的联络、组织工作，并与市人民代表大会常务委员会代表工作部门保持联系。

[第 30 条 · 联络员与职责 · 查看 Lean 形式化](呼和浩特市人民代表大会代表工作条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联络员与职责。相应各单位指定一名联络员，负责活动联络组织并联系市人大常委会代表工作部门。 -/
def delegateLiaisonCompliance (qualifyingUnit : Bool) (liaisons : Nat)
    (organizesActivities maintainsCityContact : Bool) : Bool :=
  !qualifyingUnit || ((liaisons == 1) && organizesActivities && maintainsCityContact)
theorem delegateLiaisonSingleAppointment (liaisons : Nat) :
    delegateLiaisonCompliance true liaisons true true = true ↔ liaisons = 1 := by
  simp [delegateLiaisonCompliance]
example : delegateLiaisonCompliance true 1 true true = true := by decide
example : delegateLiaisonCompliance true 2 true true = false := by decide
```

</details>

> 第三十九条　代表在市人民代表大会闭会期间，参加由市人民代表大会常务委员会或者委托下一级人民代表大会常务委员会组织代表活动所占用的时间，每年为十五天左右，代表所在单位必须给予时间保障。

[第 39 条 · 闭会期间组织代表活动的时间保障 · 查看 Lean 形式化](呼和浩特市人民代表大会代表工作条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间组织代表活动的时间保障。闭会期间，由市人大常委会组织或委托下一级人大常委会组织的代表活动，每年占用时间约十五天，代表所在单位须给予时间保障。模型刻画时间保障义务的活动范围。 -/
inductive RepresentativeActivityOrganizer where
  | cityStandingCommittee
  | lowerStandingCommittee (entrustedByCity : Bool)
  | other

def requiresRepresentativeActivityTimeProtection (inRecess : Bool)
    (organizer : RepresentativeActivityOrganizer) : Bool :=
  inRecess && (match organizer with
    | .cityStandingCommittee => true
    | .lowerStandingCommittee entrustedByCity => entrustedByCity
    | .other => false)

theorem delegatedActivityTimeProtection :
    requiresRepresentativeActivityTimeProtection true (.lowerStandingCommittee true) = true := rfl

example : requiresRepresentativeActivityTimeProtection true .cityStandingCommittee = true := by decide
example : requiresRepresentativeActivityTimeProtection true (.lowerStandingCommittee false) = false := by decide
example : requiresRepresentativeActivityTimeProtection false .cityStandingCommittee = false := by decide
```

</details>

### [呼和浩特市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第三十五条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，由分组会议进行审议。
> 提案人的说明应当阐明立法的目的、依据、必要性、法规规范的主要内容、对重大问题的协调情况和起草过程。

[第 35 条 · 常委会首次审议的会务安排 · 查看 Lean 形式化](呼和浩特市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会首次审议的会务安排。全体会议听取提案人说明，并由分组会议审议。 -/
def firstReviewProcedure (plenaryHearsSponsor groupReviews : Bool) : Bool :=
  plenaryHearsSponsor && groupReviews

theorem firstReviewRequiresGroupReview (plenaryHearsSponsor : Bool) :
    firstReviewProcedure plenaryHearsSponsor false = false := by
  simp [firstReviewProcedure]

example : firstReviewProcedure true true = true := by decide
example : firstReviewProcedure true false = false := by decide
```

</details>

> 第五十七条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规的，可以按照本条例规定的程序重新提出，由主席团或者常务委员会主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 57 条 · 未获通过的地方性法规案重新提出 · 查看 Lean 形式化](呼和浩特市人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过的地方性法规案重新提出。法规案未获通过且提案人认为必须制定时，可以按规定程序重新提出。 -/
def resubmissionAvailable (voteFailed sponsorFindsNecessary followsProcedure : Bool) : Bool :=
  voteFailed && sponsorFindsNecessary && followsProcedure

theorem resubmissionRequiresNecessity (voteFailed followsProcedure : Bool) :
    resubmissionAvailable voteFailed false followsProcedure = false := by
  simp [resubmissionAvailable]

example : resubmissionAvailable true true true = true := by decide
example : resubmissionAvailable true false true = false := by decide
example : resubmissionAvailable true true false = false := by decide
```

</details>

### [呼和浩特市人民代表大会常务委员会工作条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94)

索引公布日 2022-10-09，施行日 2022-10-09。

> 第十三条　常务委员会主任因为健康情况不能工作或者缺位的时候，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止。

[第 13 条 · 代理主任的起始条件 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代理主任的起始条件。健康原因不能工作或缺位时，由常委会在副主任中推选一人代理 -/
def actingChairStart (unableForHealth vacant committeeSelected deputy : Bool) : Bool :=
  (unableForHealth || vacant) && committeeSelected && deputy

theorem vacancyRequiresSelectedDeputy (vacant committeeSelected deputy : Bool) :
    actingChairStart false vacant committeeSelected deputy =
      (vacant && committeeSelected && deputy) := rfl

example : actingChairStart false true true true = true := rfl
example : actingChairStart false true true false = false := rfl
example : actingChairStart false false true true = false := rfl
example : actingChairStart true false true true = true := rfl
```

</details>

> 第十四条　在市人民代表大会闭会期间，决定副市长的个别任免；市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长因故不能担任职务的时候，根据主任会议的提名，从市人民政府、市监察委员会、市中级人民法院、市人民检察院副职领导人员中决定代理的人选；决定代理检察长，须报自治区人民检察院和自治区人民代表大会常务委员会备案。

[第 14 条 · 决定代理检察长与备案 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 决定代理检察长与备案。闭会期间因故不能任职，根据主任会议提名从副职领导人员中决定代理检察长，并报自治区检察院和人大常委会备案 -/
def meetsActingChiefProsecutorRequirements
    (recess incumbentUnable nominated deputy regionalProcuratorate regionalStandingCommittee : Bool) : Bool :=
  recess && incumbentUnable && nominated && deputy && regionalProcuratorate && regionalStandingCommittee

theorem actingChiefProsecutorRequiresBothFilings
    (regionalProcuratorate regionalStandingCommittee : Bool) :
    meetsActingChiefProsecutorRequirements true true true true
      regionalProcuratorate regionalStandingCommittee =
      (regionalProcuratorate && regionalStandingCommittee) := rfl

example : meetsActingChiefProsecutorRequirements true true true true true true = true := rfl
example : meetsActingChiefProsecutorRequirements true true true true true false = false := rfl
example : meetsActingChiefProsecutorRequirements true true true true false true = false := rfl
```

</details>

> 第二十六条　常务委员会举行会议时，召开全体会议，并召开分组会议和联组会议。

[第 26 条 · 常委会会议形式 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会工作条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议形式。常委会开会时须召开全体会议、分组会议和联组会议。 -/
def standingCommitteeConferenceFormats (standingCommitteeConvenes plenary groupMeetings jointGroupMeetings : Bool) : Bool :=
  !(standingCommitteeConvenes) || (plenary && groupMeetings && jointGroupMeetings)
theorem standingCommitteeConferenceFormatsRequired (plenary groupMeetings jointGroupMeetings : Bool) :
    standingCommitteeConferenceFormats true plenary groupMeetings jointGroupMeetings = true ↔ plenary = true ∧ groupMeetings = true ∧ jointGroupMeetings = true := by
  simp [standingCommitteeConferenceFormats, Bool.and_eq_true, and_assoc]
example : standingCommitteeConferenceFormats true true true true = true := by decide
example : standingCommitteeConferenceFormats true false true true = false := by decide
```

</details>

> 第三十六条　常务委员会主任、副主任和秘书长组成主任会议，处理常务委员会的重要日常工作。

[第 36 条 · 主任会议组成及职能 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会工作条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任会议组成及职能。主任、副主任及秘书长组成主任会议，处理常委会重要日常工作。 -/
def standingCommitteeChairsMeeting (chairParticipates deputyChairsParticipate secretaryGeneralParticipates handlesImportantDailyBusiness : Bool) : Bool :=
  chairParticipates && deputyChairsParticipate && secretaryGeneralParticipates && handlesImportantDailyBusiness

theorem standingCommitteeChairsMeetingIff (chairParticipates deputyChairsParticipate secretaryGeneralParticipates handlesImportantDailyBusiness : Bool) :
    standingCommitteeChairsMeeting chairParticipates deputyChairsParticipate secretaryGeneralParticipates handlesImportantDailyBusiness = true ↔ chairParticipates = true ∧ deputyChairsParticipate = true ∧ secretaryGeneralParticipates = true ∧ handlesImportantDailyBusiness = true := by
  simp [standingCommitteeChairsMeeting, Bool.and_eq_true, and_assoc]

example : standingCommitteeChairsMeeting true true true true = true := by decide
example : standingCommitteeChairsMeeting false true true true = false := by decide
example : standingCommitteeChairsMeeting true false true true = false := by decide
example : standingCommitteeChairsMeeting true true false true = false := by decide
example : standingCommitteeChairsMeeting true true true false = false := by decide
```

</details>

> 第四十六条　专门委员会主任委员主持专门委员会的会议和工作，副主任委员协助主任委员工作。
> 专门委员会下设办公室，承办专门委员会的日常工作。

[第 46 条 · 专门委员会分工 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会工作条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门委员会分工。主任委员主持，副主任委员协助，办公室承办日常工作。 -/
inductive SpecialCommitteeRole where
  | chair | deputy | office
inductive SpecialCommitteeDuty where
  | presiding | assisting | dailyBusiness
  deriving DecidableEq
def specialCommitteeDuty : SpecialCommitteeRole → SpecialCommitteeDuty
  | .chair => .presiding
  | .deputy => .assisting
  | .office => .dailyBusiness
theorem specialCommitteeOfficeDailyBusiness : specialCommitteeDuty .office = .dailyBusiness := by rfl
example : specialCommitteeDuty .chair = .presiding := by decide
example : specialCommitteeDuty .office ≠ .presiding := by decide
```

</details>

> 第五十四条　常务委员会要组织代表进行多种形式的视察活动。
> 常务委员会组成人员要有计划地进行视察和调查研究，并提出报告。

[第 54 条 · 组织视察和报告 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会工作条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织视察和报告。常委会组织代表多形式视察；组成人员须计划视察调研并提出报告。 -/
def committeeInspectionArrangements (organizesVariedDelegateInspections membersInspectAndResearchAsPlanned membersSubmitReports : Bool) : Bool :=
  organizesVariedDelegateInspections && membersInspectAndResearchAsPlanned && membersSubmitReports

theorem committeeInspectionArrangementsIff (organizesVariedDelegateInspections membersInspectAndResearchAsPlanned membersSubmitReports : Bool) :
    committeeInspectionArrangements organizesVariedDelegateInspections membersInspectAndResearchAsPlanned membersSubmitReports = true ↔ organizesVariedDelegateInspections = true ∧ membersInspectAndResearchAsPlanned = true ∧ membersSubmitReports = true := by
  simp [committeeInspectionArrangements, Bool.and_eq_true, and_assoc]

example : committeeInspectionArrangements true true true = true := by decide
example : committeeInspectionArrangements false true true = false := by decide
example : committeeInspectionArrangements true false true = false := by decide
example : committeeInspectionArrangements true true false = false := by decide
```

</details>

### [呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第八条　本市建立讨论、决定重大事项议题协调机制，沟通协商重大事项议题。
> 提请市人大常委会讨论、决定的重大事项议题，应当在每年年底向市人大常委会提出，由市人大常委会主任会议决定列入常委会年度工作计划。
> 未列入市人大常委会年度工作计划，确需提请市人大常委会讨论、决定的重大事项议题，有关国家机关可以向市人大常委会提出，由市人大常委会主任会议决定列入常委会会议议题。

[第 8 条 · 年度工作计划外议题 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度工作计划外议题。未列入年度工作计划且确需提请的重大事项议题，可由有关国家机关提出；列入会议议题由主任会议决定。 -/
def offPlanSubmission (outsidePlan necessary relevantAgency : Bool) : Bool :=
  outsidePlan && necessary && relevantAgency

def offPlanAgenda (outsidePlan necessary relevantAgency directorsDecision : Bool) : Bool :=
  offPlanSubmission outsidePlan necessary relevantAgency && directorsDecision

theorem offPlanAgendaNeedsDirectorsDecision (outsidePlan necessary relevantAgency : Bool) :
    offPlanAgenda outsidePlan necessary relevantAgency false = false := by
  simp [offPlanAgenda]

example : offPlanAgenda true true true true = true := by decide
example : offPlanAgenda true false true true = false := by decide
example : offPlanAgenda true true true false = false := by decide
```

</details>

> 第九条　提请市人大常委会审议的重大事项议案或者报告，包括以下主要内容：
> （一）该重大事项的基本情况和需要解决的问题；
> （二）与该重大事项有关的法律、法规、规章和政策依据；
> （三）决策方案及其可行性说明；
> （四）与该重大事项有关的统计数据、调查论证报告等资料。

[第 9 条 · 重大事项议案或报告的主要内容 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项议案或报告的主要内容。提请审议的议案或报告须包括基本情况和待解决问题、相关依据、方案与可行性说明以及相关资料。 -/
def reportComplete
    (facts problems grounds proposal feasibility materials : Bool) : Bool :=
  facts && problems && grounds && proposal && feasibility && materials

theorem missingFeasibilityMakesReportIncomplete
    (facts problems grounds proposal materials : Bool) :
    reportComplete facts problems grounds proposal false materials = false := by
  simp [reportComplete]

example : reportComplete true true true true true true = true := by decide
example : reportComplete true true true true true false = false := by decide
```

</details>

> 第十三条　依照本规定应当提请市人大常委会讨论、决定的重大事项，有关国家机关自行作出决定的，由市人大常委会责令其纠正或者依法予以撤销。
> 依照本规定应当向市人大常委会报告的重大事项，有关国家机关未按照要求报告的应当作出说明，并由市人大常委会责令其限期报告。

[第 13 条 · 违反提请或报告要求的处理 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反提请或报告要求的处理。依法须提请却自行决定的，应责令纠正或依法撤销；依法须报告却未按要求报告的，应作说明并被责令限期报告。 -/
def correctionOrLawfulRevocation (submissionRequired agencyDecidedItself : Bool) : Bool :=
  submissionRequired && agencyDecidedItself

def explanationAndDeadlineOrder (reportRequired failedToReportAsRequired : Bool) : Bool :=
  reportRequired && failedToReportAsRequired

theorem noRequiredReportNoReportingRemedy (failedToReportAsRequired : Bool) :
    explanationAndDeadlineOrder false failedToReportAsRequired = false := by rfl

example : correctionOrLawfulRevocation true true = true := by decide
example : correctionOrLawfulRevocation true false = false := by decide
example : explanationAndDeadlineOrder true true = true := by decide
example : explanationAndDeadlineOrder false true = false := by decide
```

</details>

### [呼和浩特市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第十三条　常务委员会会议公开举行。常务委员会会议会期、议程、日程和会议情况予以公开。必要时，经主任会议决定，可以暂不公开有关议程。

[第 13 条 · 常委会会议有关议程的暂不公开 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议有关议程的暂不公开。必要时经主任会议决定，可以暂不公开有关议程。 -/
def agendaWithholding (necessary directorsDecided : Bool) : Bool :=
  necessary && directorsDecided

theorem agendaWithholding_requiresDecision {necessary directorsDecided : Bool}
    (h : agendaWithholding necessary directorsDecided = true) :
    directorsDecided = true := (Bool.and_eq_true_iff.mp h).2

example : agendaWithholding true true = true := by decide
example : agendaWithholding true false = false := by decide
example : agendaWithholding false true = false := by decide
```

</details>

> 第十六条　在常务委员会会议举行时，常务委员会组成人员一人提出的对议案的修正案，获得常务委员会组成人员四人以上附议的，由主任会议决定是否提请常务委员会会议审议，或者先交有关专门委员会审议，提出报告，再决定是否提请常务委员会会议审议。

[第 16 条 · 常委会会议期间一名组成人员提出的议案修正案 · 查看 Lean 形式化](呼和浩特市人民代表大会常务委员会议事规则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议期间一名组成人员提出的议案修正案。会议期间由一名组成人员提出且至少四名组成人员附议时，主任会议可以直接决定是否提请审议，也可先请专门委员会审议并报告，再作决定。 -/
inductive AmendmentReviewRoute where
  | directDecision
  | committeeReview (reportSubmitted : Bool)

def amendmentReviewRoute (inSession individualMemberProposed : Bool)
    (memberSeconders : Nat) (route : AmendmentReviewRoute) : Prop :=
  inSession = true ∧ individualMemberProposed = true ∧ 4 ≤ memberSeconders ∧
    match route with
    | .directDecision => True
    | .committeeReview reportSubmitted => reportSubmitted = true

theorem amendmentReviewRoute_committeeReport {inSession memberProposed : Bool}
    {seconders : Nat} {reportSubmitted : Bool}
    (h : amendmentReviewRoute inSession memberProposed seconders
      (.committeeReview reportSubmitted)) :
    reportSubmitted = true := h.2.2.2

example : amendmentReviewRoute true true 4 .directDecision := by
  unfold amendmentReviewRoute
  decide

example : amendmentReviewRoute true true 4 (.committeeReview true) := by
  unfold amendmentReviewRoute
  decide

example : ¬ amendmentReviewRoute true true 3 .directDecision := by
  unfold amendmentReviewRoute
  decide

example : ¬ amendmentReviewRoute true true 4 (.committeeReview false) := by
  unfold amendmentReviewRoute
  decide
```

</details>

### [呼和浩特市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258)

索引公布日 2023-04-07，施行日 2023-05-01。

> 第二十七条　一个代表团或者十人以上的代表联名提出的议案，经主席团决定不列入本次会议议程的，交有关的专门委员会或者市人民代表大会常务委员会的工作机构在市人民代表大会闭会后进行审议、办理。有关的专门委员会或者市人民代表大会常务委员会的工作机构审议、研究后，向市人民代表大会常务委员会提出审议、办理情况的报告，经市人民代表大会常务委员会会议审议通过后，印发市人民代表大会下次会议。

[第 27 条 · 未列入议程的议案交办 · 查看 Lean 形式化](呼和浩特市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未列入议程的议案交办。一个代表团提出或至少十名代表联名提出，且主席团决定不列入本次会议议程的，交有关机构闭会后审议、办理。 -/
def postSessionReferral (delegation : Bool) (signers : Nat) (excludedByPresidium : Bool) : Prop :=
  (delegation = true ∨ 10 ≤ signers) ∧ excludedByPresidium = true

theorem postSessionReferralIff (delegation : Bool) (signers : Nat) (excluded : Bool) :
    postSessionReferral delegation signers excluded ↔
      (delegation = true ∧ excluded = true) ∨ (10 ≤ signers ∧ excluded = true) := by
  unfold postSessionReferral
  constructor
  · rintro ⟨h | h, he⟩
    · exact Or.inl ⟨h, he⟩
    · exact Or.inr ⟨h, he⟩
  · rintro (⟨h, he⟩ | ⟨h, he⟩)
    · exact ⟨Or.inl h, he⟩
    · exact ⟨Or.inr h, he⟩

example : postSessionReferral false 10 true := by unfold postSessionReferral; decide
example : ¬ postSessionReferral false 9 true := by unfold postSessionReferral; decide
example : ¬ postSessionReferral true 10 false := by unfold postSessionReferral; decide
```

</details>

> 第三十一条　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照有关程序审议后，决定提请市人民代表大会审议。
> 市人民代表大会常务委员会对准备提请市人民代表大会审议的地方性法规案，应当将地方性法规草案向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。

[第 31 条 · 法规草案公开征求意见 · 查看 Lean 形式化](呼和浩特市人民代表大会议事规则.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规草案公开征求意见。市人大常委会对准备提请市人大审议的地方性法规案，应当公开草案征求意见，但经主任会议决定不公布的除外。 -/
def publicationRequired (readyForSubmission noPublicationDecision : Bool) : Bool :=
  readyForSubmission && !noPublicationDecision

theorem publicationRequiredUnlessExempt (ready exempt : Bool) :
    publicationRequired ready exempt = true ↔ ready = true ∧ exempt = false := by
  cases ready <;> cases exempt <;> decide

example : publicationRequired true false = true := by decide
example : publicationRequired true true = false := by decide
example : publicationRequired false false = false := by decide
```

</details>

### [呼和浩特市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a)

索引公布日 2023-08-03，施行日 2023-10-01。

> 第三十一条　鼓励物业服务人建设智慧物业管理服务平台，采用新技术、新方法，在电梯、消防、给排水等重要设施布设传感器，促进智能化建设与物业管理深度融合，推动物业服务向智能、绿色方向发展，提升物业智慧管理服务水平。

[第 31 条 · 重要设施传感器布设示例 · 查看 Lean 形式化](呼和浩特市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要设施传感器布设示例。识别条文明示的电梯、消防、给排水设施，并描述物业服务人建设平台时采用新技术或新方法布设传感器的情形。 -/
inductive SensorFacility where
  | elevator | fireProtection | waterSupplyAndDrainage | other
  deriving DecidableEq

def namedSensorPlan (facility : SensorFacility) (serviceProvider platform newTechnology
    newMethod sensors : Bool) : Bool :=
  serviceProvider && platform && (newTechnology || newMethod) && sensors &&
    (decide (facility = .elevator) || decide (facility = .fireProtection) ||
      decide (facility = .waterSupplyAndDrainage))

theorem sensorPlanRequiresPlatform (facility : SensorFacility) (provider technology method sensors : Bool) :
    namedSensorPlan facility provider false technology method sensors = false := by
  cases provider <;> rfl

example : namedSensorPlan .waterSupplyAndDrainage true true false true true = true := by decide
example : namedSensorPlan .elevator true true false false true = false := by decide
```

</details>

> 第三十二条　鼓励物业服务人探索“物业服务＋生活服务”模式，通过线上线下服务融合发展，向养老、托幼、家政、文化、健康、房屋经纪、快递收发等领域延伸，满足居民多样化多层次居住生活需求。

[第 32 条 · 物业服务延伸的列举领域及服务渠道 · 查看 Lean 形式化](呼和浩特市住宅小区物业管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务延伸的列举领域及服务渠道。所建模的延伸模式同时具有线上和线下服务，并延伸到条文明示领域之一。 -/
inductive ExtensionField where
  | elderCare | childcare | housekeeping | culture | health | brokerage | parcels | other

def namedExtensionField : ExtensionField → Bool
  | .other => false
  | _ => true

def hasIntegratedNamedExtension (field : ExtensionField) (online offline : Bool) : Bool :=
  online && offline && namedExtensionField field

theorem integratedExtensionNeedsOffline (field : ExtensionField) (online : Bool) :
    hasIntegratedNamedExtension field online false = false := by
  cases online <;> rfl

example : hasIntegratedNamedExtension .parcels true true = true := by decide
example : hasIntegratedNamedExtension .childcare true false = false := by decide
```

</details>

### [呼和浩特市促进中医药发展办法](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第六条　市、旗县区人民政府应当将中医药事业发展经费列入本级财政预算，保障中医药事业发展。争取国家和自治区医药卫生、民族文化融合发展、科技研发等方面的项目资金，用于中医药事业发展。

[第 6 条 · 第一款财政预算 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款财政预算。市和旗县区政府须将事业发展经费列入本级财政预算 -/
def localBudgetRequirement (cityOrBannerCountyDistrict ownBudget : Bool) : Bool :=
  !cityOrBannerCountyDistrict || ownBudget

theorem coveredGovernmentBudgetRequirement (ownBudget : Bool) :
    localBudgetRequirement true ownBudget = ownBudget := by
  cases ownBudget <;> decide

example : localBudgetRequirement true true = true := by decide
example : localBudgetRequirement true false = false := by decide
```

</details>

> 第七条　市、旗县区人民政府可以设立蒙医药事业发展基金，通过市场化运作的方式，为蒙医药事业发展筹措资金，保障蒙医药事业可持续健康发展。
> 鼓励公民、法人和其他组织等社会力量通过捐赠、资助等方式支持发展蒙医药事业，市、旗县区人民政府应当对做出突出贡献的单位和个人给予表彰奖励。

[第 7 条 · 第二款表彰奖励 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款表彰奖励。市和旗县区政府对有突出贡献的单位和个人负有表彰奖励义务 -/
def contributionAwardDue (unit individual outstanding : Bool) : Bool :=
  (unit || individual) && outstanding

theorem unitOrIndividualAward (outstanding : Bool) :
    contributionAwardDue true false outstanding = outstanding ∧
      contributionAwardDue false true outstanding = outstanding := by
  cases outstanding <;> decide

example : contributionAwardDue false true true = true := by decide
example : contributionAwardDue true false false = false := by decide
```

</details>

> 第八条　市、旗县区人民政府卫生健康行政主管部门应当建立和完善蒙医药从业人员继续教育培训机制，每年继续教育培训率应当达到100%。蒙医医疗以及科研机构，应当按照每年不低于10%的比例选派蒙医药从业人员到高级别医疗机构以及教学科研机构学习深造，提高业务水平。

[第 8 条 · 继续教育年度比例 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 继续教育年度比例。继续教育培训率须达到百分之百，医疗及科研机构年度选派比例不得低于百分之十 -/
def annualEducationTargets (personnel trained selected : Nat) : Prop :=
  trained = personnel ∧ personnel ≤ 10 * selected

theorem tenPersonnelThresholds (trained selected : Nat) :
    annualEducationTargets 10 trained selected ↔ trained = 10 ∧ 1 ≤ selected := by
  unfold annualEducationTargets
  omega

example : annualEducationTargets 10 10 1 := by unfold annualEducationTargets; decide
example : ¬ annualEducationTargets 10 10 0 := by unfold annualEducationTargets; decide
example : ¬ annualEducationTargets 10 9 1 := by unfold annualEducationTargets; decide
```

</details>

> 第九条　市、旗县区人民政府卫生健康行政主管部门以及医疗和科研机构，应当建立蒙医药骨干人才培养、引进机制。医疗和科研机构在人才引进、聘任技术岗位、绩效工资分配时应当向蒙医药从业人员倾斜，重点突出蒙医药特色专业和优秀人才。
> 公立医疗和科研机构在编制外聘用的蒙医药从业人员的专业技术职务晋升及基本薪酬标准，参照事业编制人员标准执行。

[第 9 条 · 第二款编外聘用待遇 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款编外聘用待遇。公立医疗和科研机构编外聘用的蒙医药从业人员，其专业技术职务晋升及基本薪酬标准参照事业编制人员标准 -/
def usesEstablishedStaffStandards (coveredPublicInstitution outsideEstablishment practitioner : Bool) : Bool :=
  coveredPublicInstitution && outsideEstablishment && practitioner

theorem contractPersonnelReferenceConditions (outsideEstablishment practitioner : Bool) :
    usesEstablishedStaffStandards true outsideEstablishment practitioner = true ↔
      outsideEstablishment = true ∧ practitioner = true := by
  cases outsideEstablishment <;> cases practitioner <;> decide

example : usesEstablishedStaffStandards true true true = true := by decide
example : usesEstablishedStaffStandards false true true = false := by decide
```

</details>

> 第十五条　推广设立名医工作室，鼓励知名蒙医药专家带徒授业，传授蒙医药理论、学术思想、临床经验和诊疗技法，发挥蒙医专家在蒙医诊疗、蒙医药历史文化传承等方面的作用。

[第 15 条 · 蒙医药传承的行政安排 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蒙医药传承的行政安排。推广工作室，鼓励知名专家带徒授业并在服务和历史文化传承方面发挥作用。 -/
def mongolianMedicineMentorshipPolicy (promotesExpertStudios encouragesExpertApprenticeships promotesTeachingAndKnowledgeTransmission supportsExpertsServiceAndCulturalRoles : Bool) : Bool :=
  promotesExpertStudios && encouragesExpertApprenticeships && promotesTeachingAndKnowledgeTransmission && supportsExpertsServiceAndCulturalRoles

theorem mongolianMedicineMentorshipPolicyIff (promotesExpertStudios encouragesExpertApprenticeships promotesTeachingAndKnowledgeTransmission supportsExpertsServiceAndCulturalRoles : Bool) :
    mongolianMedicineMentorshipPolicy promotesExpertStudios encouragesExpertApprenticeships promotesTeachingAndKnowledgeTransmission supportsExpertsServiceAndCulturalRoles = true ↔ promotesExpertStudios = true ∧ encouragesExpertApprenticeships = true ∧ promotesTeachingAndKnowledgeTransmission = true ∧ supportsExpertsServiceAndCulturalRoles = true := by
  simp [mongolianMedicineMentorshipPolicy, Bool.and_eq_true, and_assoc]

example : mongolianMedicineMentorshipPolicy true true true true = true := by decide
example : mongolianMedicineMentorshipPolicy false true true true = false := by decide
example : mongolianMedicineMentorshipPolicy true false true true = false := by decide
example : mongolianMedicineMentorshipPolicy true true false true = false := by decide
example : mongolianMedicineMentorshipPolicy true true true false = false := by decide
```

</details>

> 第十六条　鼓励支持将符合条件的蒙医医疗服务项目、蒙药成药、院内制剂和饮片纳入医疗保障范围。

[第 16 条 · 蒙医药医保支持 · 查看 Lean 形式化](呼和浩特市促进中医药发展办法.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蒙医药医保支持。鼓励符合资格的所列蒙医项目以及蒙药类别进入医保。 -/
def mongolianMedicineInsuranceSupport (coveredServiceOrMedicine qualifies : Bool) : Bool :=
  coveredServiceOrMedicine && qualifies
theorem mongolianMedicineInsuranceSupportIff (coveredServiceOrMedicine qualifies : Bool) :
    mongolianMedicineInsuranceSupport coveredServiceOrMedicine qualifies = true ↔
    coveredServiceOrMedicine = true ∧ qualifies = true := by
  simp [mongolianMedicineInsuranceSupport, Bool.and_eq_true]
example : mongolianMedicineInsuranceSupport true true = true := by decide
example : mongolianMedicineInsuranceSupport true false = false := by decide
```

</details>

### [呼和浩特市全民义务植树条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a)

国家库快照版本 4028abcc612777930161288c9a01430a。

> 第十条　义务植树的林木权属，按土地所有权和使用权确定。在城市规划绿地和国有土地上使用义务劳动栽植的树木，林权归经营管理这些土地的单位所有；在农村集体所有土地上使用义务劳动栽植的树木，林权归集体单位所有。另有协议或者合同的，按协议或者合同确定。
> 林权确定后，由旗县级以上人民政府发给权属证书。

[第 10 条 · 义务植树林木权属 · 查看 Lean 形式化](呼和浩特市全民义务植树条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 义务植树林木权属。另有协议或合同的优先依约确定，否则按规定的土地类别确定权属。 -/
inductive PlantingLand where
  | urbanGreenOrState
  | ruralCollective
  deriving DecidableEq

def plantingOwner (land : PlantingLand) (manager collective : Nat)
    (agreement : Option Nat) : Nat :=
  match agreement with
  | some owner => owner
  | none => match land with
    | .urbanGreenOrState => manager
    | .ruralCollective => collective

theorem agreementDeterminesOwner (land : PlantingLand) (manager collective owner : Nat) :
    plantingOwner land manager collective (some owner) = owner := rfl

example : plantingOwner .urbanGreenOrState 1 2 (some 3) = 3 := rfl
example : plantingOwner .ruralCollective 1 2 none ≠ 1 := by decide
```

</details>

> 第十一条　义务植树的苗木由绿化委员会提供，绿化委员会提供的苗木必须是适应当地生长的二级以上优质苗木。
> 义务栽植的树木，实行管护责任制。未成活前由栽种者或者确定的其他人员管护。成活后由绿化委员会办公室移交林权所有者或者指定的单位或者个人管护。
> 单位或者个人应当确保其栽植的树木的成活率，移交验收时必须达到国家和自治区规定的标准。成活率未达到要求的，由未完成任务的单位和个人或者管护单位进行补植，补植所需费用，由补植单位或者个人自理。

[第 11 条 · 移交验收与补植 · 查看 Lean 形式化](呼和浩特市全民义务植树条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移交验收与补植。移交验收时成活率须同时达到国家和自治区规定的标准，否则须补植。 -/
def replantRequired (survival national regional : Nat) : Prop :=
  ¬ (national ≤ survival ∧ regional ≤ survival)

theorem replantBelowEitherStandard (survival national regional : Nat)
    (below : survival < national ∨ survival < regional) :
    replantRequired survival national regional := by
  intro met
  cases below with
  | inl h => exact (Nat.not_lt_of_ge met.1) h
  | inr h => exact (Nat.not_lt_of_ge met.2) h

example : replantRequired 85 80 90 := by unfold replantRequired; decide
example : ¬ replantRequired 90 80 90 := by unfold replantRequired; decide
```

</details>

> 第十九条　对义务植树工作组织不力，没有完成任务的单位，由旗、县、区人民政府及开发区绿化委员会责令限期完成，逾期未完成的，给予通报批评。

[第 19 条 · 植树整改和通报 · 查看 Lean 形式化](呼和浩特市全民义务植树条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 植树整改和通报。组织不力且任务未完成的单位须被责令限期完成，逾期仍不完成的通报。 -/
def plantingCompletionOrderRequired (poorOrganization unfinished : Bool) : Bool :=
  poorOrganization && unfinished
def plantingPublicCriticismRequired (completionOrder deadlinePassed stillUnfinished : Bool) : Bool :=
  completionOrder && deadlinePassed && stillUnfinished
theorem latePlantingFailurePublicCriticism (deadlinePassed stillUnfinished : Bool) :
    plantingPublicCriticismRequired true deadlinePassed stillUnfinished = true ↔
    deadlinePassed = true ∧ stillUnfinished = true := by
  simp [plantingPublicCriticismRequired, Bool.and_eq_true]
example : plantingPublicCriticismRequired true true true = true := by decide
example : plantingPublicCriticismRequired true false true = false := by decide
```

</details>

### [呼和浩特市公路路政管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d)

索引公布日 2025-12-08，施行日 2025-12-08。

> 第十三条　在公路、公路用地、建筑控制区范围内修建桥梁、渡槽、架设或者埋设电缆、电线及利用桥涵设置电缆、电线、管道的，按下列规定办理：
> （一）所修建、架设或者埋设的设施应当符合公路工程技术标准的要求；
> （二）修建工程应当事先经有关交通运输主管部门同意，影响交通安全的，还须征得有关公安机关交通管理部门的同意。

[第 13 条 · 条文列举的涉路设施工程 · 查看 Lean 形式化](呼和浩特市公路路政管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文列举的涉路设施工程。设施符合工程技术标准，事先取得交通运输主管部门同意，影响交通安全时还须取得公安交通管理部门同意。 -/
def roadWorksMeetRequirements
    (technicalStandard priorTransportConsent affectsTrafficSafety policeConsent : Bool) : Bool :=
  technicalStandard && priorTransportConsent && (!affectsTrafficSafety || policeConsent)

theorem trafficImpactRequiresPoliceConsent (standard transport police : Bool)
    (h : roadWorksMeetRequirements standard transport true police = true) :
    police = true := by
  cases police <;> simp_all [roadWorksMeetRequirements]

example : roadWorksMeetRequirements true true false false = true := by decide
example : roadWorksMeetRequirements true true true false = false := by decide
example : roadWorksMeetRequirements true true true true = true := by decide
```

</details>

> 第十七条　禁止毁坏或者擅自移动、涂改、拆除交通标志、标识、界碑、护栏、隔离栅、护网及其他公路设施。

[第 17 条 · 对列举或属于兜底范围的公路设施实施毁坏、移动、涂改或拆除 · 查看 Lean 形式化](呼和浩特市公路路政管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对列举或属于兜底范围的公路设施实施毁坏、移动、涂改或拆除。毁坏公路设施一律禁止，移动、涂改、拆除在擅自实施时禁止。 -/
inductive RoadFacilityAction where
  | damage | move | alter | remove | other

def roadFacilityActionProhibited (action : RoadFacilityAction) (authorized : Bool) : Bool :=
  match action with
  | .damage => true
  | .move | .alter | .remove => !authorized
  | .other => false

theorem damageIsProhibited (authorized : Bool) :
    roadFacilityActionProhibited .damage authorized = true := rfl

example : roadFacilityActionProhibited .move false = true := by decide
example : roadFacilityActionProhibited .remove true = false := by decide
```

</details>

### [呼和浩特市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2)

2020年7月23日内蒙古自治区人大常委会批准修正。

> 第十六条　重点养犬管理区内，每户限养一只犬，不得饲养烈性犬和有攻击性的大型犬，具体品种由市公安机关确定并公布。

[第 16 条 · 全文 · 查看 Lean 形式化](呼和浩特市养犬管理规定.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsKeepingRule (dogs : Nat) (keepsProhibitedBreed : Bool) : Prop :=
  dogs ≤ 1 ∧ keepsProhibitedBreed = false

theorem one_dog_iff (keepsProhibitedBreed : Bool) :
    meetsKeepingRule 1 keepsProhibitedBreed ↔ keepsProhibitedBreed = false := by
  simp [meetsKeepingRule]

example : meetsKeepingRule 1 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 2 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 1 true := by
  unfold meetsKeepingRule
  decide
```

</details>

### [呼和浩特市再生水利用管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d)

索引公布日 2025-10-11，施行日 2025-10-11。

> 第三条　本条例所称再生水，是指污水经净化处理后，水质达到国家再生水水质标准，可在一定范围内重复使用的非饮用水。
> 本条例所称再生水利用设施，是指再生水厂、输配水管网、加压泵站以及其他附属设施和自建再生水循环利用设施。

[第 3 条 · 再生水定义 · 查看 Lean 形式化](呼和浩特市再生水利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再生水定义。净化处理后的污水达到国家再生水水质标准，可在一定范围内重复使用且属于非饮用水 -/
def reclaimedWater (treatedSewage meetsStandard reusable nonPotable : Bool) : Bool :=
  treatedSewage && meetsStandard && reusable && nonPotable

theorem reclaimedWater_requiresStandard (treatedSewage reusable nonPotable : Bool) :
    reclaimedWater treatedSewage false reusable nonPotable = false := by
  cases treatedSewage <;> rfl

example : reclaimedWater true true true true = true := by decide
example : reclaimedWater true true false true = false := by decide
```

</details>

### [呼和浩特市博物馆发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448)

索引公布日 2024-06-11，施行日 2024-07-01。

> 第二十一条　博物馆应当加强库房管理和藏品安全管理，建立健全安全技术防范和消防安全管理制度，逐步实现智慧管理、智慧保护。完善应急处理机制，开展公共设施及公共活动的安全评价，依法配置安全保护设备和人员，防范各类安全事故发生。

[第 21 条 · 库房与藏品两项管理职责 · 查看 Lean 形式化](呼和浩特市博物馆发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 库房与藏品两项管理职责。对博物馆分别核对加强库房管理与加强藏品安全管理的记录，仅核对条首两项。 -/
def museumManagement (isMuseum storeManagement collectionManagement : Bool) : Bool :=
  isMuseum && storeManagement && collectionManagement

theorem bothManagementRecords (a b : Bool) :
    museumManagement true a b = true ↔ a = true ∧ b = true := by
  simp [museumManagement]

example : museumManagement true true true = true := rfl
example : museumManagement true false true = false := rfl
example : museumManagement true true false = false := rfl
```

</details>

### [呼和浩特市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297)

索引公布日 2026-06-04，施行日 2026-08-15。

> 第二十条　散生古树名木的保护范围为树冠垂直投影向外五米，树冠偏斜的，还应按根系生长的实际，设置相应的保护范围。古树群的保护范围为林缘向外五米。
> 古树名木保护范围内不得实施挖坑取土、使用明火、焚烧、排放烟气、堆放重物、倾倒易燃易爆物品或者有毒有害物质及融雪剂、铺设非通透性硬化地面及其他损害古树名木生长环境的行为。
> 对古树名木保护范围的土壤，应当采取措施保持透水、透气性。

[第 20 条 · 古树名木保护范围划定 · 查看 Lean 形式化](呼和浩特市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木保护范围划定。散生古树名木以树冠垂直投影为基准，古树群以林缘为基准，均向外五米；树冠偏斜的散生古树名木还应根据根系实际生长设置相应保护范围。 -/
inductive BoundaryReference where
  | canopyProjection | woodlandEdge
  deriving DecidableEq

inductive ProtectedTreeSubject where
  | individual (leaningCanopy : Bool)
  | grove

def boundaryReference : ProtectedTreeSubject → BoundaryReference
  | .individual _ => .canopyProjection
  | .grove => .woodlandEdge

def baseDistanceInMetres : Nat := 5

def requiresRootBasedDelineation : ProtectedTreeSubject → Bool
  | .individual leaningCanopy => leaningCanopy
  | .grove => false

theorem leaning_single_tree_requires_root_based_delineation
    (subject : ProtectedTreeSubject)
    (h : requiresRootBasedDelineation subject = true) :
    subject = .individual true ∧ boundaryReference subject = .canopyProjection := by
  cases subject with
  | individual leaningCanopy =>
    cases leaningCanopy <;> simp_all [requiresRootBasedDelineation, boundaryReference]
  | grove => simp [requiresRootBasedDelineation] at h

example : requiresRootBasedDelineation (.individual true) = true := by decide
example : requiresRootBasedDelineation (.individual false) = false := by decide
example : boundaryReference .grove = .woodlandEdge := by decide
```

</details>

### [呼和浩特市国防教育条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be)

国家库快照版本 4028abcc612777930161282e5c4671be。

> 第一条　为了普及和加强国防教育，增强全民的国防观念，促进国防建设和社会主义精神文明建设，弘扬爱国主义精神，根据《中华人民共和国国防法》、《中华人民共和国国防教育法》及有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的精神文明建设与爱国主义 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的精神文明建设与爱国主义。记录两项目的的合取 -/
def art1CivilPurposes (civilization patriotism : Bool) : Bool :=
  civilization && patriotism

theorem art1BothPurposes (civilization : Bool) :
    art1CivilPurposes civilization false = false := by
  cases civilization <;> decide

example : art1CivilPurposes true true = true := by decide
example : art1CivilPurposes false true = false := by decide
```

</details>

> 第二条　国防教育贯彻全民参与、长期坚持、讲求实效的方针，实行经常教育和集中教育相结合、普及教育和重点教育相结合、理论教育和行为教育相结合的原则，针对不同对象，确定相应的教育内容，分类组织实施。

[第 2 条 · 一般教学组织原则 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般教学组织原则。经常教育与集中教育应结合，选择其中一类不能满足这一原则 -/
def art2EducationalPair (regularEducation concentratedEducation : Bool) : Bool :=
  regularEducation && concentratedEducation

theorem art2RegularAndConcentrated (concentratedEducation : Bool) :
    art2EducationalPair true concentratedEducation = concentratedEducation := by
  cases concentratedEducation <;> decide

example : art2EducationalPair true true = true := by decide
example : art2EducationalPair false true = false := by decide
```

</details>

> 第三条　市和旗县区人民政府领导本行政区域内的国防教育工作。驻地军事机关协助和支持地方人民政府开展国防教育。

[第 3 条 · 领导分工 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 领导分工。市及旗县区政府领导本区域国防教育，驻地军事机关提供协助和支持。 -/
inductive Category3 where
  | municipalGovernmentLead
  | bannerGovernmentLead
  | countyGovernmentLead
  | districtGovernmentLead
  | residentMilitarySupport
  | residentMilitaryLead

def coveredByArticle3 : Category3 → Bool
  | .municipalGovernmentLead => true
  | .bannerGovernmentLead => true
  | .countyGovernmentLead => true
  | .districtGovernmentLead => true
  | .residentMilitarySupport => true
  | .residentMilitaryLead => false

theorem article3CoversListedCases : coveredByArticle3 .municipalGovernmentLead = true ∧ coveredByArticle3 .bannerGovernmentLead = true ∧ coveredByArticle3 .countyGovernmentLead = true ∧ coveredByArticle3 .districtGovernmentLead = true ∧ coveredByArticle3 .residentMilitarySupport = true ∧ coveredByArticle3 .residentMilitaryLead = false := by decide

example : coveredByArticle3 .municipalGovernmentLead = true := rfl
example : coveredByArticle3 .residentMilitaryLead = false := rfl
```

</details>

> 第四条　市人民政府以国防教育联席会议的形式实施对国防教育的组织领导。联席会议每年至少召开一次，召集人由市长或者副市长担任。
> 联席会议的具体工作由市人民政府国防教育工作机构承办。

[第 4 条 · 联席会议 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L173)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联席会议。每年至少召开一次联席会议，由市长或副市长召集，市政府国防教育工作机构承办具体工作。 -/
inductive SessionConvener where
  | mayor | deputyMayor | staffMember

def permittedConvener : SessionConvener → Bool
  | .mayor | .deputyMayor => true
  | .staffMember => false

def annualSessionSatisfied (count : Nat) (convener : SessionConvener) : Bool :=
  decide (1 ≤ count) && permittedConvener convener

theorem article4RequiresAnnualMeeting (convener : SessionConvener) :
    annualSessionSatisfied 0 convener = false := rfl

example : annualSessionSatisfied 1 .deputyMayor = true := rfl
example : annualSessionSatisfied 2 .staffMember = false := rfl
```

</details>

> 第六条　有关行政部门和单位结合各自职能履行下列职责:
> （一）教育行政部门应当将国防教育列入教育工作计划，加强对学校国防教育的组织、指导、监督和考核；
> （二）民政、人力资源和社会保障、司法行政部门应当结合拥军优属、安置转业复员退伍军人、法制宣传开展国防教育活动；
> （三）文化、新闻出版、广播电影电视部门应当根据形势和任务的需要，做好国防教育宣传工作；
> （四）广播电台、电视台、报社、政府信息网络等媒体应当开设国防教育栏目和专题节目，宣传和普及国防教育知识；
> （五）工会、共产主义青年团、妇女联合会以及其他有关社会团体，协助各级人民政府开展多种形式的国防教育活动；
> （六）征兵、国防科研生产、国民经济动员、人民防空、国防交通、军事设施保护、邮政、通讯等工作的主管部门，应当依照有关法律法规的规定开展国防教育工作。

[第 6 条 · 第四项的一般媒体宣传形式 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项的一般媒体宣传形式。有关媒体应开设栏目和专题节目 -/
def art6MediaFormats (column specialProgram : Bool) : Bool := column && specialProgram

theorem art6NeedsSpecialProgram (column : Bool) :
    art6MediaFormats column false = false := by
  cases column <;> decide

example : art6MediaFormats true true = true := by decide
example : art6MediaFormats false true = false := by decide
```

</details>

> 第七条　国防教育分为重点教育和普及教育。对国家机关、社会团体的工作人员，企业事业单位、基层群众性自治组织的负责人，民兵和预备役人员，高等院校、高级中学和相当于高级中学的学生进行重点教育；对其他人员进行普及教育。
> 国家机关、社会团体、学校和其他企业事业单位负责人，应当履行国防教育的组织领导责任，并带头参加国防教育活动。

[第 7 条 · 教育对象分流 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育对象分流。规定的人员接受重点教育，其他人员接受普及教育。机关、社会团体、学校等单位负责人承担组织领导责任并带头参与。 -/
inductive Category7 where
  | stateOrganStaff
  | socialGroupStaff
  | enterpriseHead
  | institutionHead
  | autonomousOrganizationHead
  | militiaMember
  | reservist
  | higherEducationStudent
  | seniorSecondaryStudent
  | equivalentSecondaryStudent
  | otherPerson

def coveredByArticle7 : Category7 → Bool
  | .stateOrganStaff => true
  | .socialGroupStaff => true
  | .enterpriseHead => true
  | .institutionHead => true
  | .autonomousOrganizationHead => true
  | .militiaMember => true
  | .reservist => true
  | .higherEducationStudent => true
  | .seniorSecondaryStudent => true
  | .equivalentSecondaryStudent => true
  | .otherPerson => false

theorem article7CoversListedCases : coveredByArticle7 .stateOrganStaff = true ∧ coveredByArticle7 .socialGroupStaff = true ∧ coveredByArticle7 .enterpriseHead = true ∧ coveredByArticle7 .institutionHead = true ∧ coveredByArticle7 .autonomousOrganizationHead = true ∧ coveredByArticle7 .militiaMember = true ∧ coveredByArticle7 .reservist = true ∧ coveredByArticle7 .higherEducationStudent = true ∧ coveredByArticle7 .seniorSecondaryStudent = true ∧ coveredByArticle7 .equivalentSecondaryStudent = true ∧ coveredByArticle7 .otherPerson = false := by decide

example : coveredByArticle7 .stateOrganStaff = true := rfl
example : coveredByArticle7 .otherPerson = false := rfl
```

</details>

> 第八条　重点教育的对象应当学习国防理论、国防建设、国防科技、国防法律法规、国防形势与任务和武装力量建设等知识，并掌握一定的军事技能。
> 普及教育的对象应当学习国防历史、国防常识、国防形势、国防法律法规、国家安全、公共安全和民族团结等基本知识。

[第 8 条 · 普及教育主题 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L232)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普及教育主题。普及教育对象学习国防历史、常识、形势、法律法规，以及国家安全、公共安全和民族团结等基本知识。 -/
inductive Category8 where
  | defenseHistory
  | defenseBasics
  | defenseSituation
  | defenseLaw
  | nationalSafety
  | publicSafety
  | ethnicUnity
  | commercialAccounting

def coveredByArticle8 : Category8 → Bool
  | .defenseHistory => true
  | .defenseBasics => true
  | .defenseSituation => true
  | .defenseLaw => true
  | .nationalSafety => true
  | .publicSafety => true
  | .ethnicUnity => true
  | .commercialAccounting => false

theorem article8CoversListedCases : coveredByArticle8 .defenseHistory = true ∧ coveredByArticle8 .defenseBasics = true ∧ coveredByArticle8 .defenseSituation = true ∧ coveredByArticle8 .defenseLaw = true ∧ coveredByArticle8 .nationalSafety = true ∧ coveredByArticle8 .publicSafety = true ∧ coveredByArticle8 .ethnicUnity = true ∧ coveredByArticle8 .commercialAccounting = false := by decide

example : coveredByArticle8 .defenseHistory = true := rfl
example : coveredByArticle8 .commercialAccounting = false := rfl
```

</details>

> 第十二条　小学和初级中学应当将国防教育的内容纳入有关课程，采取课堂教学与课外教学相结合的方法，通过少年军校、军事夏令营等形式对学生进行国防教育。

[第 12 条 · 学校适用范围 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L263)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校适用范围。小学和初中将国防教育纳入有关课程，采用课堂和课外教学相结合的方式。 -/
inductive Category12 where
  | primary
  | juniorSecondary
  | university

def coveredByArticle12 : Category12 → Bool
  | .primary => true
  | .juniorSecondary => true
  | .university => false

theorem article12CoversListedCases : coveredByArticle12 .primary = true ∧ coveredByArticle12 .juniorSecondary = true ∧ coveredByArticle12 .university = false := by decide

example : coveredByArticle12 .primary = true := rfl
example : coveredByArticle12 .university = false := rfl
```

</details>

> 第十四条　民兵、预备役人员应当结合政治教育、组织整顿、军事训练、执行勤务、征兵工作以及重大节日进行国防教育。

[第 14 条 · 教育结合场合 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L283)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育结合场合。对民兵及预备役人员开展教育可结合政治教育、重大节日等本条所列场合。 -/
inductive Category14 where
  | politicalEducation
  | majorHoliday
  | privateCommercialPromotion

def coveredByArticle14 : Category14 → Bool
  | .politicalEducation => true
  | .majorHoliday => true
  | .privateCommercialPromotion => false

theorem article14CoversListedCases : coveredByArticle14 .politicalEducation = true ∧ coveredByArticle14 .majorHoliday = true ∧ coveredByArticle14 .privateCommercialPromotion = false := by decide

example : coveredByArticle14 .politicalEducation = true := rfl
example : coveredByArticle14 .privateCommercialPromotion = false := rfl
```

</details>

> 第十八条　市和旗县区人民政府鼓励社会组织或者个人以捐资、捐物等形式资助国防教育事业，支持国防教育工作。

[第 18 条 · 社会资助的明列实例 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会资助的明列实例。社会组织或个人以捐资、捐物形式资助受到鼓励；仅识别明列实例 -/
def art18ListedDonation (funds goods : Bool) : Bool := funds || goods

theorem art18GoodsQualify (funds : Bool) :
    art18ListedDonation funds true = true := by
  cases funds <;> decide

example : art18ListedDonation true false = true := by decide
example : art18ListedDonation false false = false := by decide
```

</details>

> 第二十一条　市和旗县区人民政府国防教育工作机构根据本地区本部门的特点和实际情况，依据国防教育大纲，编写宣传材料，利用音像、电子读物、网络等现代化教育教学手段，宣传和普及国防知识。

[第 21 条 · 宣传材料编写与现代媒介宣传 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传材料编写与现代媒介宣传。编写宣传材料和利用现代媒介宣传是所选部分的两项工作 -/
def art21PublicityWork (materials modernMedia : Bool) : Bool :=
  materials && modernMedia

theorem art21MediaRequiresMaterials (materials : Bool) :
    art21PublicityWork materials true = materials := by
  cases materials <;> decide

example : art21PublicityWork true true = true := by decide
example : art21PublicityWork true false = false := by decide
```

</details>

> 第二十二条　市国防教育工作机构负责组织、协调有关单位从热爱国防教育事业、具备国防知识和必要的军事技能人员中选拔专兼职教员。根据需要聘用军地有关专家学者，组建国防教育讲师团，为普及和加强国防教育提供师资保障。

[第 22 条 · 师资组织 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L303)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 师资组织。市工作机构组织协调有关单位选拔专兼职教员，并可按需聘请军地有关专家学者组建讲师团。 -/
inductive Category22 where
  | municipalCoordination
  | fullTimeInstructor
  | partTimeInstructor
  | expertsAsNeeded
  | automaticAppointment

def coveredByArticle22 : Category22 → Bool
  | .municipalCoordination => true
  | .fullTimeInstructor => true
  | .partTimeInstructor => true
  | .expertsAsNeeded => true
  | .automaticAppointment => false

theorem article22CoversListedCases : coveredByArticle22 .municipalCoordination = true ∧ coveredByArticle22 .fullTimeInstructor = true ∧ coveredByArticle22 .partTimeInstructor = true ∧ coveredByArticle22 .expertsAsNeeded = true ∧ coveredByArticle22 .automaticAppointment = false := by decide

example : coveredByArticle22 .municipalCoordination = true := rfl
example : coveredByArticle22 .automaticAppointment = false := rfl
```

</details>

> 第二十四条　市和旗县区人民政府对在国防教育工作中做出显著成绩的单位和个人，应当给予表彰和奖励。

[第 24 条 · 行政表彰与奖励 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政表彰与奖励。对成绩显著的单位和个人应同时给予表彰和奖励 -/
def art24RecognitionSatisfied (distinction commendation reward : Bool) : Bool :=
  !distinction || (commendation && reward)

theorem art24RewardRequired (commendation : Bool) :
    art24RecognitionSatisfied true commendation false = false := by
  cases commendation <;> decide

example : art24RecognitionSatisfied true true true = true := by decide
example : art24RecognitionSatisfied false false false = true := by decide
```

</details>

> 第二十五条　有下列行为之一的，依照《中华人民共和国国防教育法》的有关规定处理:
> （一）拒不开展国防教育活动的；
> （二）挪用、克扣国防教育经费的；
> （三）干扰、妨碍国防教育工作和活动秩序的；
> （四）负责国防教育的国家工作人员玩忽职守、滥用职权、徇私舞弊的。

[第 25 条 · 第二项经费处理事由 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项经费处理事由。挪用或克扣经费任一成立，即属于按所引法律处理的事由 -/
def art25FundingReferral (diversion withholding : Bool) : Bool := diversion || withholding

theorem art25WithholdingSuffices (diversion : Bool) :
    art25FundingReferral diversion true = true := by
  cases diversion <;> decide

example : art25FundingReferral true false = true := by decide
example : art25FundingReferral false false = false := by decide
```

</details>

> 第二十六条　本条例自2011年3月1日起施行。
> PAGE
> - 1 -

[第 26 条 · 施行日期 · 查看 Lean 形式化](呼和浩特市国防教育条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。原文规定自2011年3月1日起施行，采用年月日的八位十进制编码 -/
def art26StartReached (date : Nat) : Bool := decide (20110301 ≤ date)

theorem art26StartIncluded : art26StartReached 20110301 = true := by decide

example : art26StartReached 20110228 = false := by decide
example : art26StartReached 20110302 = true := by decide
```

</details>

### [呼和浩特市地名管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第十一条　新建住宅区、建筑物的门牌、楼牌、户牌号应当按照下列规定编排：
> （一）门牌号码，东西走向的以东端为起点编排，南北走向的以北端为起点编排，其他走向偏东的以东端为起点，偏北的以北端为起点编排；西与北侧为单号，东与南侧为双号；
> （二）楼牌号码，按自东向西或者自北向南的顺序编排。建筑物、住宅楼的单元门号按自东向西或者自北向南的顺序编排。户排号按楼层从下到上编排，同楼层从左到右编排。

[第 11 条 · 第一项门牌编号 · 查看 Lean 形式化](呼和浩特市地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项门牌编号。按道路走向决定起点，并按所在侧检查号码奇偶 -/
inductive Cardinal where
  | east | north | west | south
  deriving DecidableEq
inductive Alignment where
  | eastWest | northSouth | eastBiased | northBiased
def numberingStart : Alignment → Cardinal
  | .eastWest | .eastBiased => .east
  | .northSouth | .northBiased => .north
def doorNumberFits (alignment : Alignment) (start side : Cardinal) (number : Nat) : Prop :=
  start = numberingStart alignment ∧
    number % 2 = (match side with | .north | .west => 1 | .east | .south => 0)
theorem northSideEvenFails (alignment : Alignment) (start : Cardinal) (number : Nat)
    (even : number % 2 = 0) : ¬ doorNumberFits alignment start .north number := by
  intro fits
  have impossible : (0 : Nat) = 1 := even.symm.trans fits.2
  cases impossible
example : doorNumberFits .eastBiased .east .west 11 := by unfold doorNumberFits numberingStart; decide
example : ¬ doorNumberFits .northSouth .east .west 11 := by unfold doorNumberFits numberingStart; decide
```

</details>

> 第十八条　符合本条例规定，经市和旗县区人民政府地名行政主管部门和专业部门公布的地名为标准地名。

[第 18 条 · 标准地名公布条件 · 查看 Lean 形式化](呼和浩特市地名管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准地名公布条件。符合条例且经市与旗县区相关地名行政主管部门和专业部门公布的地名属标准地名。 -/
def hohhotStandardPlaceName (compliesWithRegulation publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments : Bool) : Bool :=
  compliesWithRegulation && publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments

theorem hohhotStandardPlaceNameIff (compliesWithRegulation publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments : Bool) :
    hohhotStandardPlaceName compliesWithRegulation publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments = true ↔ compliesWithRegulation = true ∧ publishedByRelevantPlaceNameAuthoritiesAndProfessionalDepartments = true := by
  simp [hohhotStandardPlaceName, Bool.and_eq_true]

example : hohhotStandardPlaceName true true = true := by decide
example : hohhotStandardPlaceName false true = false := by decide
example : hohhotStandardPlaceName true false = false := by decide
```

</details>

> 第二十四条　下列地名标志应当按照规定位置设置：
> （一）街、路、巷地名标志，在起止点及交叉处20米以内设置，相邻交叉处距离较长的，可以在中间增设路名标志。街、路地名标志应当设置在距地面3米处，巷地名标志应当设置在距地面2.4至2.6米处；
> （二）门牌应当设置在门右侧墙上、距地面2米处；
> （三）楼牌应当设置在楼外墙两侧、距地面4米处。
> 前款规定以外的其他地名标志，可以根据实际需要和环境条件，在适当的位置设置。

[第 24 条 · 第一项常规设置位置 · 查看 Lean 形式化](呼和浩特市地名管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项常规设置位置。以厘米计量，街路巷基本设置点距离上限均为二十米，街路高度三米，巷标志高度二百四十至二百六十厘米 -/
inductive SignKind where
  | street | road | alley
def regularSignPlacement (kind : SignKind) (distanceCm heightCm : Nat) : Prop :=
  distanceCm ≤ 2000 ∧
    (match kind with | .street | .road => heightCm = 300
                     | .alley => 240 ≤ heightCm ∧ heightCm ≤ 260)
theorem distantAlleySignFails (distanceCm heightCm : Nat) (far : 2000 < distanceCm) :
    ¬ regularSignPlacement .alley distanceCm heightCm := by
  intro fits
  exact Nat.not_le_of_gt far fits.1
example : regularSignPlacement .alley 2000 260 := by unfold regularSignPlacement; decide
example : ¬ regularSignPlacement .alley 2000 261 := by unfold regularSignPlacement; decide
```

</details>

### [呼和浩特市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第九条　城市总体规划、镇总体规划的规划期限一般为二十年，乡规划、村庄规划的规划期限一般为十年。城市总体规划还应当对城市更长远的发展作出预测。

[第 9 条 · 通常规划期限和城市总体规划的远期预测 · 查看 Lean 形式化](呼和浩特市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常规划期限和城市总体规划的远期预测。城市、镇总体规划通常为二十年，乡、村庄规划通常为十年；城市总体规划另有远期预测要求。 -/
inductive PlanningKind where
  | city | town | township | village

def matchesOrdinaryPlan (kind : PlanningKind) (years : Nat) (hasForecast : Bool) : Bool :=
  match kind with
  | .city => (years == 20) && hasForecast
  | .town => years == 20
  | .township | .village => years == 10

theorem township_plan_accepts_ten_years :
    matchesOrdinaryPlan .township 10 false = true := by decide

example : matchesOrdinaryPlan .city 20 true = true := by decide
example : matchesOrdinaryPlan .city 20 false = false := by decide
```

</details>

> 第二十二条　城乡规划确定的饮用水源地、生态绿地、自然资源与历史文化遗产保护区域，以及山体、湖泊、湿地、河流等因生态环境保护、景观特色塑造需要特别控制的区域，应当划定建设管制区域，制定专门的管理措施和规划设计导则，严格控制和有效指导区域内的建设。

[第 22 条 · 需管制区域的划定和专门规划管理文件 · 查看 Lean 形式化](呼和浩特市城乡规划条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 需管制区域的划定和专门规划管理文件。适用区域内，须划定建设管制区域，并制定专门管理措施与规划设计导则。 -/
def hasPlanningControls (coveredArea designated measures guidelines : Bool) : Bool :=
  !coveredArea || (designated && measures && guidelines)

theorem controlled_area_requires_design_guidelines (designated measures : Bool) :
    hasPlanningControls true designated measures false = false := by
  cases designated <;> cases measures <;> decide

example : hasPlanningControls true true true true = true := by decide
example : hasPlanningControls true true false true = false := by decide
```

</details>

### [呼和浩特市城市中小学幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557)

索引公布日 2021-11-26，施行日 2021-11-26。

> 第六条　市规划行政主管部门会同教育、国土和发展改革等行政主管部门，编制本市城市中小学、幼儿园布局规划，经市人民政府批准后公布实施。各区人民政府应当依据本市城市中小学、幼儿园布局规划，编制本区中小学、幼儿园布局方案，确定中小学、幼儿园建设用地位置和界线。
> 城市中小学、幼儿园布局规划因城市发展和人口变化确需调整、变更的，应当由区人民政府提出，经市教育、规划行政主管部门同意，报市人民政府批准。

[第 6 条 · 第二款布局规划调整 · 查看 Lean 形式化](呼和浩特市城市中小学幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款布局规划调整。城市发展和人口变化导致确需调整时，区政府提出，市教育和规划主管部门同意，市政府批准。 -/
def layoutAdjustmentProcedure (required districtProposal educationConsent planningConsent cityApproval : Bool) : Bool :=
  required && districtProposal && educationConsent && planningConsent && cityApproval

theorem layoutAdjustmentRequiresCityApproval (required district education planning : Bool) :
    layoutAdjustmentProcedure required district education planning false = false := by
  simp [layoutAdjustmentProcedure]

example : layoutAdjustmentProcedure true true true true true = true := by decide
example : layoutAdjustmentProcedure true true false true true = false := by decide
```

</details>

> 第九条　中小学、幼儿园的生均用地标准，应当符合下列规定：
> （一）新区开发建设的中小学、幼儿园，中学生均用地不低于20平方米，小学生均用地不低于15平方米，幼儿园生均用地不低于13平方米；
> （二）旧城区改造建设的中小学、幼儿园，中学生均用地不低于15平方米，小学生均用地不低于12平方米，幼儿园生均用地不低于10平方米；
> （三）职业中学和寄宿制学校应当根据需要适当提高生均用地标准。

[第 9 条 · 第一至三项生均用地 · 查看 Lean 形式化](呼和浩特市城市中小学幼儿园规划建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至三项生均用地。以整数面积和学生人数交叉相乘检验基础标准，职业中学和寄宿制学校所需的额外面积按外部评估录入。 -/
inductive SchoolLevel where
  | middle | primary | kindergarten

def minimumAreaPerStudent (newDistrict : Bool) (level : SchoolLevel) : Nat :=
  match newDistrict, level with
  | true, .middle => 20
  | true, .primary => 15
  | true, .kindergarten => 13
  | false, .middle => 15
  | false, .primary => 12
  | false, .kindergarten => 10

def landAreaMeetsStandard (newDistrict : Bool) (level : SchoolLevel)
    (students area extraPerStudent : Nat) : Prop :=
  0 < students ∧ students * (minimumAreaPerStudent newDistrict level + extraPerStudent) ≤ area

theorem oldDistrictPrimaryBase (students area : Nat) :
    landAreaMeetsStandard false .primary students area 0 ↔
      0 < students ∧ students * 12 ≤ area := by rfl

example : landAreaMeetsStandard false .primary 10 120 0 := by
  unfold landAreaMeetsStandard minimumAreaPerStudent
  decide
example : ¬ landAreaMeetsStandard true .middle 10 209 1 := by
  unfold landAreaMeetsStandard minimumAreaPerStudent
  decide
```

</details>

> 第十四条　城市新区开发时按规划配套建设的中小学、幼儿园，应当与开发建设项目同时规划、同时征地、同时设计、同时交付使用。

[第 14 条 · 新区按规划配套建设 · 查看 Lean 形式化](呼和浩特市城市中小学幼儿园规划建设条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新区按规划配套建设。在城市新区开发按规划配建学校、幼儿园时，检验与开发项目的四项同步。 -/
def coordinatedSchoolConstruction (newDistrictPlannedSupport
    planning landAcquisition design delivery : Bool) : Bool :=
  !newDistrictPlannedSupport || (planning && landAcquisition && design && delivery)

theorem nonsynchronousDeliveryFails (planning landAcquisition design : Bool) :
    coordinatedSchoolConstruction true planning landAcquisition design false = false := by
  simp [coordinatedSchoolConstruction]

example : coordinatedSchoolConstruction true true true true true = true := by decide
example : coordinatedSchoolConstruction true true false true true = false := by decide
```

</details>

### [呼和浩特市城市供水用水条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887)

索引公布日 2025-10-11，施行日 2025-10-11。

> 第十一条　建设工程配套建设的供水设施，应当与主体工程同步设计、同步施工、同步验收交付使用。

[第 11 条 · 配套供水设施 · 查看 Lean 形式化](呼和浩特市城市供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套供水设施。检查设计、施工、验收交付使用三个阶段与主体工程是否同步 -/
def supplyStagesAligned (design construction acceptanceAndHandover : Bool) : Bool :=
  design && construction && acceptanceAndHandover

theorem handover_required :
    supplyStagesAligned true true false = false := rfl

example : supplyStagesAligned true true true = true := rfl
example : supplyStagesAligned true false true = false := rfl
```

</details>

> 第十四条　在分质分类供水规划确定的供水区域内，新建住宅应当配套建设双管网、直饮水（深度净化水）等供水设施，已建住宅具备改造条件的，逐步实现分质分类供水。

[第 14 条 · 规划供水区域内的住宅 · 查看 Lean 形式化](呼和浩特市城市供水用水条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划供水区域内的住宅。以是否位于规划区域、是否新建以及已建住宅是否具备改造条件分别建模 -/
inductive SupplyRequirement where
  | newFacilities
  | phasedSupply
  | outsideModeledCases

def housingSupplyRequirement
    (inPlanningArea newHousing retrofitEligible : Bool) : SupplyRequirement :=
  if inPlanningArea then
    if newHousing then .newFacilities
    else if retrofitEligible then .phasedSupply
    else .outsideModeledCases
  else .outsideModeledCases

theorem existing_eligible_uses_phased_supply :
    housingSupplyRequirement true false true = .phasedSupply := rfl

example : housingSupplyRequirement true true false = .newFacilities := rfl
example : housingSupplyRequirement true false false = .outsideModeledCases := rfl
example : housingSupplyRequirement false false true = .outsideModeledCases := rfl
```

</details>

### [呼和浩特市城市供热管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409)

索引公布日 2023-12-13，施行日 2023-12-13。

> 第九条　因城市规划、建设、环保等原因需要拆除、改造原有供热设施的，建设单位应当与供热行政主管部门协商、确定替代热源，热源单位和原供热单位应当在规定期限内配合完成。

[第 9 条 · 因规划、建设、环保等原因需拆除或改造原有供热设施 · 查看 Lean 形式化](呼和浩特市城市供热管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因规划、建设、环保等原因需拆除或改造原有供热设施。建设单位须与供热行政主管部门协商并确定替代热源，热源单位和原供热单位须在规定期限内配合完成 -/
def replacementDutiesMet
    (consulted replacementChosen sourceCooperatedOnTime originalCooperatedOnTime : Prop) :
    Prop :=
  consulted ∧ replacementChosen ∧ sourceCooperatedOnTime ∧ originalCooperatedOnTime

theorem replacementRequiresBothProviders :
    ¬ replacementDutiesMet True True False True ∧
    ¬ replacementDutiesMet True True True False := by
  simp [replacementDutiesMet]

example : replacementDutiesMet True True True True := by
  simp [replacementDutiesMet]
example : ¬ replacementDutiesMet True False True True := by
  simp [replacementDutiesMet]
```

</details>

> 第二十七条　因下列情形之一，热用户室内温度达不到规定标准的，供热单位不承担相应责任：
> （一）室内供热设施不能正常使用的；
> （二）未采取正常保温措施的；
> （三）擅自改变室内供热设施、增加供热面积、改变用热性质的；
> （四）室内装修或者其他设施严重遮挡散热器，影响供热效果的；
> （五）未按照规定交纳热费的；
> （六）拒绝、阻挠供热单位正常检修、抢修的。
> 因上述原因给其他热用户造成损失的，由责任人负责赔偿。

[第 27 条 · 第一款第二、四项的对应责任免除 · 查看 Lean 形式化](呼和浩特市城市供热管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二、四项的对应责任免除。室温未达标且系未采取正常保温措施，或系严重遮挡散热器并影响供热效果时，供热单位不承担相应责任 -/
def heatLiabilityExemption
    (belowStandard causedByMissingInsulation causedByObstruction severeObstruction affectsHeating :
      Prop) : Prop :=
  belowStandard ∧
    (causedByMissingInsulation ∨ (causedByObstruction ∧ severeObstruction ∧ affectsHeating))

theorem obstructionNeedsEffectAndShortfall :
    ¬ heatLiabilityExemption True False True True False ∧
    ¬ heatLiabilityExemption False False True True True := by
  simp [heatLiabilityExemption]

example : heatLiabilityExemption True False True True True := by
  simp [heatLiabilityExemption]
example : ¬ heatLiabilityExemption True False False True True := by
  simp [heatLiabilityExemption]
```

</details>

### [呼和浩特市城市公共汽车客运管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826)

国家库快照版本 4028abcc61277793016128917e9a4826。

> 第十八条　城市公共汽车驾驶员应当依法取得市交通运输行政主管部门核发的驾驶员客运服务资格证后，方可从事公共汽车驾驶活动。
> 从事公共汽车客运服务的乘务员、调度员经培训考核合格后，方可上岗。

[第 18 条 · 驾驶员、乘务员和调度员的上岗条件 · 查看 Lean 形式化](呼和浩特市城市公共汽车客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驾驶员、乘务员和调度员的上岗条件。驾驶员须取得客运服务资格证，乘务员和调度员须通过培训考核 -/
inductive BusRole where
  | driver
  | attendant
  | dispatcher

def meetsRoleRequirement (role : BusRole) (certified trained : Bool) : Bool :=
  match role with
  | .driver => certified
  | .attendant | .dispatcher => trained

theorem supportRoleNeedsTraining (role : BusRole) (certified : Bool)
    (h : role = .attendant ∨ role = .dispatcher) :
    meetsRoleRequirement role certified false = false := by
  rcases h with rfl | rfl <;> rfl

example : meetsRoleRequirement .driver true false = true := rfl
example : meetsRoleRequirement .attendant true false = false := rfl
```

</details>

> 第二十七条　因特殊情况，需要临时变更运营线路或者站点的，经营者应当提前在站点张贴公告和变更线路图，必要时应当通过新闻媒体向社会公告。

[第 27 条 · 特殊情况需要临时变更线路或站点 · 查看 Lean 形式化](呼和浩特市城市公共汽车客运管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情况需要临时变更线路或站点。须提前在站点张贴公告及变更线路图，必要时还须通过新闻媒体公告 -/
def temporaryChangeNotice (notice map mediaNeeded mediaNotice : Bool) : Bool :=
  notice && map && (!mediaNeeded || mediaNotice)

theorem mediaNoticeRequiredWhenNecessary (notice map : Bool) :
    temporaryChangeNotice notice map true false = false := by
  simp [temporaryChangeNotice]

example : temporaryChangeNotice true true false false = true := rfl
example : temporaryChangeNotice true false true true = false := rfl
```

</details>

### [呼和浩特市城市房地产交易管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第九条　具有下列情形之一的房地产，应当按规定办理有关手续后方可转让：
> （一）经改建、扩建的房屋，应当先办理权属变更登记；
> （二）产权人死亡，其继承人应当先办理权属转移登记；
> （三）房屋所有权人委托他人对房屋进行处分，办理不动产登记时，应当与受托人共同到不动产登记机构现场签订授权委托书，但授权委托书经公证的除外；
> （四）法律、法规规定的其他情形。

[第 9 条 · 前三项所列转让手续 · 查看 Lean 形式化](呼和浩特市城市房地产交易管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前三项所列转让手续。改建扩建、继承、委托处分分别触发前置手续，经公证的委托书免于现场签订。 -/
def transferProceduresMet (changed transferred delegated changeRegistered successionRegistered jointSigned notarized : Bool) : Bool :=
  (!changed || changeRegistered) && (!transferred || successionRegistered) &&
    (!delegated || (jointSigned || notarized))

theorem notarizedTransferConditions (changed transferred changeRegistered successionRegistered : Bool) :
    transferProceduresMet changed transferred true changeRegistered successionRegistered false true =
      ((!changed || changeRegistered) && (!transferred || successionRegistered)) := by
  simp [transferProceduresMet]

example : transferProceduresMet true true true true true false true = true := by decide
example : transferProceduresMet true false true false false false true = false := by decide
```

</details>

> 第二十二条　抵押权人对抵押房地产的处分，因下列情况而中止：
> （一）抵押权人请求中止的；
> （二）抵押人申请愿意并证明能够及时履行债务，并经抵押权人同意的；
> （三）发现被拍卖抵押物有权属争议的；
> （四）诉讼或者仲裁中的抵押房地产；
> （五）其他应当中止的情况。

[第 22 条 · 抵押房地产处分中止 · 查看 Lean 形式化](呼和浩特市城市房地产交易管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抵押房地产处分中止。抵押人申请并愿意履行债务、证明能够及时履行、且抵押权人同意时须中止处分。 -/
def suspendDisposition (creditorRequests debtorAppliesWilling demonstratesTimely creditorConsents
    auctionTitleDispute proceedings otherGround : Bool) : Bool :=
  creditorRequests || (debtorAppliesWilling && demonstratesTimely && creditorConsents) ||
    auctionTitleDispute || proceedings || otherGround

theorem noConsentNoSuspension (debtorAppliesWilling demonstratesTimely : Bool) :
    suspendDisposition false debtorAppliesWilling demonstratesTimely false false false false = false := by
  simp [suspendDisposition]

example : suspendDisposition false true true true false false false = true := by decide
example : suspendDisposition false true false true false false false = false := by decide
```

</details>

### [呼和浩特市城市排水管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65)

索引公布日 2025-10-11，施行日 2025-10-11。

> 第四条　市、区人民政府住房和城乡建设主管部门是城市排水主管部门，负责本行政区域内城市排水的监督管理工作。
> 发展改革、工业和信息化、公安、财政、自然资源、生态环境、水行政、卫生健康、应急管理、市场监督管理、行政审批和政务服务、城市管理等部门按照各自职责做好城市排水相关工作。

[第 4 条 · 第一款规定的城市排水监管职责 · 查看 Lean 形式化](呼和浩特市城市排水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款规定的城市排水监管职责。市或区住建主管部门在本行政区域负责监管 -/
def drainageOversight (municipalOrDistrict housingAuthority withinJurisdiction : Bool) : Bool :=
  municipalOrDistrict && housingAuthority && withinJurisdiction

theorem drainageOversight_iff (l h j : Bool) :
    drainageOversight l h j = true ↔ l = true ∧ h = true ∧ j = true := by
  cases l <;> cases h <;> cases j <;> decide

example : drainageOversight true true true = true := rfl
example : drainageOversight true true false = false := rfl
```

</details>

> 第十九条　城市排水主管部门应当在汛期前对公共排水设施进行全面检查，发现问题的，责成有关单位限期处理；加强对涵洞、隧道、老旧小区、地下空间等易涝区域的巡查，配备必要的强制排水设施和装备。

[第 19 条 · 首句的检查及限期处理 · 查看 Lean 形式化](呼和浩特市城市排水管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句的检查及限期处理。主管部门汛期前全面检查公共排水设施，发现问题则责成有关单位限期处理 -/
def inspectionRequired (beforeFloodSeason publicFacility : Bool) : Bool :=
  beforeFloodSeason && publicFacility

def correctionOrder (beforeFloodSeason publicFacility problemFound : Bool) : Bool :=
  inspectionRequired beforeFloodSeason publicFacility && problemFound

theorem correctionOrder_iff (s f p : Bool) :
    correctionOrder s f p = true ↔ s = true ∧ f = true ∧ p = true := by
  cases s <;> cases f <;> cases p <;> decide

example : correctionOrder true true true = true := rfl
example : inspectionRequired true true = true ∧ correctionOrder true true false = false :=
  ⟨rfl, rfl⟩
```

</details>

### [呼和浩特市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第十条　编制城市绿地系统规划，按照均衡发展的原则确定绿化目标和布局，规定各类绿地的保护原则，按照规定的标准确定绿化用地面积，分层次合理布局，按照普遍绿化与重点绿化相结合的要求，形成完整的城市绿化体系。

[第 10 条 · 绿地规划原则 · 查看 Lean 形式化](呼和浩特市城市绿化条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿地规划原则。绿地规划须均衡设目标布局，确立各类绿地保护原则，依标准定面积并分层布局，衔接普遍和重点绿化。 -/
def urbanGreenSpacePlanningPrinciples (balancedGoalsAndLayout protectionByGreenSpaceType areaMeetsPrescribedStandard layeredLayout combinesGeneralAndPriorityGreening completeUrbanSystem : Bool) : Bool :=
  balancedGoalsAndLayout && protectionByGreenSpaceType && areaMeetsPrescribedStandard && layeredLayout && combinesGeneralAndPriorityGreening && completeUrbanSystem

theorem urbanGreenSpacePlanningPrinciplesIff (balancedGoalsAndLayout protectionByGreenSpaceType areaMeetsPrescribedStandard layeredLayout combinesGeneralAndPriorityGreening completeUrbanSystem : Bool) :
    urbanGreenSpacePlanningPrinciples balancedGoalsAndLayout protectionByGreenSpaceType areaMeetsPrescribedStandard layeredLayout combinesGeneralAndPriorityGreening completeUrbanSystem = true ↔ balancedGoalsAndLayout = true ∧ protectionByGreenSpaceType = true ∧ areaMeetsPrescribedStandard = true ∧ layeredLayout = true ∧ combinesGeneralAndPriorityGreening = true ∧ completeUrbanSystem = true := by
  simp [urbanGreenSpacePlanningPrinciples, Bool.and_eq_true, and_assoc]

example : urbanGreenSpacePlanningPrinciples true true true true true true = true := by decide
example : urbanGreenSpacePlanningPrinciples false true true true true true = false := by decide
example : urbanGreenSpacePlanningPrinciples true false true true true true = false := by decide
example : urbanGreenSpacePlanningPrinciples true true false true true true = false := by decide
example : urbanGreenSpacePlanningPrinciples true true true false true true = false := by decide
example : urbanGreenSpacePlanningPrinciples true true true true false true = false := by decide
example : urbanGreenSpacePlanningPrinciples true true true true true false = false := by decide
```

</details>

> 第四十四条　违反本条例第十六条规定，未经批准或者未按照批准的绿化工程设计方案进行施工的，责令停止施工，限期改正或者采取其他补救措施；竣工验收不合格或者绿化工程未在主体工程竣工后的第一个绿化季节内完成的，责令限期改正，处绿化工程造价百分之五以上百分之十以下的罚款。

[第 44 条 · 验收及完工罚款 · 查看 Lean 形式化](呼和浩特市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 验收及完工罚款。验收不合格或未在首个绿化季节完工时，罚款比例为工程造价的百分之五至百分之十 -/
def completionFine (passed finished : Bool) (cost fine : Nat) : Prop :=
  (passed = false ∨ finished = false) ∧ 5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost

theorem fineWhenAcceptancePassed (finished : Bool) (cost fine : Nat) :
    completionFine true finished cost fine ↔
      finished = false ∧ 5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost := by
  simp [completionFine]

example : completionFine true false 200 10 := by unfold completionFine; decide
example : ¬ completionFine false true 200 21 := by unfold completionFine; decide
```

</details>

> 第五十九条　本条例所称城市绿地包括：
> （一）公园绿地，指城市中向公众开放，以游憩为主要功能，兼具生态、景观、文教和应急避险等功能，有一定游憩和服务设施的绿地，包括综合公园、社区公园、专类公园等；
> （二）防护绿地，指用地独立，具有卫生、隔离、安全、生态防护功能，游人不宜进入的绿地。主要包括卫生隔离防护绿地、道路及铁路防护绿地、高压走廊防护绿地、公用设施防护绿地等；
> （三）广场用地，指以游憩、纪念、集会和避险等功能为主的城市公共活动场地。绿化占地比例宜大于或等于百分之三十五；绿化占地比例大于或等于百分之六十五的广场用地计入公园绿地；
> （四）附属绿地，指附属于各类城市建设用地（除“绿地与广场用地”）的绿化用地。包括居住用地、公共管理与公共服务用地、商业服务业设施用地、工业用地、物流仓储用地、道路与交通设施用地、公用设施用地等用地中的绿地。
> 本条例所称绿地率，指绿地面积占建设用地总面积的比例。
> 本条例所称城市绿线，指本市中心城区城镇开发边界内各类绿地范围的控制线。包括已建成绿地范围的控制线和规划预留绿地范围的控制线，以及中心城区城镇开发边界内的各类风景名胜和水源地等生态区域的控制线。
> 本条例所称城市绿化主管部门，是指市人民政府绿化行政主管部门、区人民政府绿化行政主管部门和市经济技术开发区管委会绿化行政主管部门。

[第 59 条 · 广场用地分类 · 查看 Lean 形式化](呼和浩特市城市绿化条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广场用地分类。广场用地绿化占地比例达到百分之六十五时计入公园绿地 -/
def squareCountsAsPark (green total : Nat) : Prop :=
  0 < total ∧ 65 * total ≤ 100 * green

theorem belowParkThreshold (green total : Nat) (h : 100 * green < 65 * total) :
    ¬ squareCountsAsPark green total := by
  intro qualifies
  exact (Nat.not_lt_of_ge qualifies.2) h

example : squareCountsAsPark 13 20 := by unfold squareCountsAsPark; decide
example : ¬ squareCountsAsPark 12 20 := by unfold squareCountsAsPark; decide
```

</details>

### [呼和浩特市城市道路设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea)

国家库快照版本 4028abcc61277793016128864b913dea。

> 第二十四条　  经批准实施封闭道路施工，或者占用、挖掘道路施工工期在三日以上的，市公安交通管理部门和公交公司应当于开工七日前在新闻媒体上刊登施工通告、交通疏导方案和相关公交线路临时调整方案，在封闭道路及相邻路段设置告知牌，公布道路封闭情况和封闭时间，建设单位负责向群众做好解释宣传工作。

[第 24 条 · 施工预告的适用条件 · 查看 Lean 形式化](呼和浩特市城市道路设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工预告的适用条件。经批准的封闭道路施工，或者工期三日以上的占用、挖掘道路施工触发预告义务。 -/
def noticeRequired (approvedClosure occupationOrExcavation : Bool) (durationDays : Nat) : Prop :=
  approvedClosure = true ∨ (occupationOrExcavation = true ∧ 3 ≤ durationDays)

theorem occupation_at_least_three_triggers_notice (approvedClosure : Bool) (days : Nat)
    (threshold : 3 ≤ days) : noticeRequired approvedClosure true days :=
  Or.inr ⟨rfl, threshold⟩

example : noticeRequired false true 3 := by unfold noticeRequired; decide
example : ¬ noticeRequired false true 2 := by unfold noticeRequired; decide
example : noticeRequired true false 1 := by unfold noticeRequired; decide
```

</details>

> 第三十五条　违反本条例规定，设在城市道路上的各类管线检查井（箱）及其附属设施，因缺损或沉降影响交通安全时，有关产权单位未及时补缺或修复，对他人造成人身伤害或者财产损失的，产权单位应当依法给予赔偿。

[第 35 条 · 产权单位赔偿的适用条件 · 查看 Lean 形式化](呼和浩特市城市道路设施管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产权单位赔偿的适用条件。道路上管线检查井等设施缺损或沉降影响交通安全，产权单位未及时补缺或修复，并造成他人人身伤害或者财产损失。 -/
def ownerCompensation (defect subsidence impairsTrafficSafety delayedRepair
    personalInjury propertyLoss : Bool) : Prop :=
  (defect = true ∨ subsidence = true) ∧ impairsTrafficSafety = true ∧
    delayedRepair = true ∧ (personalInjury = true ∨ propertyLoss = true)

theorem property_damage_suffices_with_other_conditions :
    ownerCompensation true false true true false true := by
  unfold ownerCompensation
  decide

example : ownerCompensation false true true true true false := by unfold ownerCompensation; decide
example : ¬ ownerCompensation true false true false true true := by unfold ownerCompensation; decide
```

</details>

### [呼和浩特市基本菜田保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c)

国家库快照版本 4028abcc612777930161282dd8b6712c。

> 第十九条　基本菜田被征用、占用前，应当按照“先补后占、占一补一”的原则，由市和旗县区人民政府负责在同等级的后备菜田中补足。

[第 19 条 · 基本菜田征用、占用前的补足 · 查看 Lean 形式化](呼和浩特市基本菜田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本菜田征用、占用前的补足。同等级后备菜田须在占用之前补足，补充面积至少等于所占面积。 -/
def replacementComplies
    (occupiedArea replacementArea : Nat) (prior sameGrade : Bool) : Prop :=
  prior = true ∧ sameGrade = true ∧ occupiedArea ≤ replacementArea

theorem replacementAreaEnough {occupied replacement : Nat} {prior grade : Bool}
    (h : replacementComplies occupied replacement prior grade) : occupied ≤ replacement :=
  h.2.2

example : replacementComplies 12 12 true true := by
  unfold replacementComplies
  decide

example : ¬ replacementComplies 12 15 false true := by
  unfold replacementComplies
  decide

example : ¬ replacementComplies 12 11 true true := by
  unfold replacementComplies
  decide
```

</details>

> 第二十一条　基本菜田生产环境受法律保护，任何单位和个人应当遵守下列规定:
> （一）禁止侵占或者损坏基本菜田的基础设施；
> （二）禁止在基本菜田中使用国家明令禁用的农药等化学投入品；
> （三）禁止占用基本菜田建窑、建坟、发展林果业和挖塘养鱼或者擅自建房、挖砂、采石、采矿、取土；
> （四）禁止向基本菜田和灌溉渠系内倾倒或者排放有害物质；
> （五）禁止破坏基本菜田的其他活动。

[第 21 条 · 第二十一条第一项与第四项 · 查看 Lean 形式化](呼和浩特市基本菜田保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条第一项与第四项。禁止侵占或损坏基本菜田基础设施，也禁止向基本菜田或灌溉渠系倾倒或排放有害物质。 -/
def selectedEnvironmentalProhibition
    (encroaches infrastructureDamage harmfulDisposal targetsField targetsCanal : Bool) : Prop :=
  encroaches = true ∨ infrastructureDamage = true ∨
    (harmfulDisposal = true ∧ (targetsField = true ∨ targetsCanal = true))

theorem canalDischargeProhibited {encroaches damage field : Bool} :
    selectedEnvironmentalProhibition encroaches damage true field true :=
  Or.inr (Or.inr ⟨rfl, Or.inr rfl⟩)

example : selectedEnvironmentalProhibition false true false false false := by
  unfold selectedEnvironmentalProhibition
  decide

example : ¬ selectedEnvironmentalProhibition false false false true true := by
  unfold selectedEnvironmentalProhibition
  decide
```

</details>

### [呼和浩特市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第三十条　企业事业单位和其他生产经营者在生产经营活动中产生恶臭气体的，应当科学选址，设置合理的防护距离，并安装净化装置或者采取其他措施，防止排放恶臭气体。
> 旗县区的城市建成区、城市新区、开发区和其他依法需要特殊保护的区域内禁止焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。

[第 30 条 · 第一款恶臭排放防治措施 · 查看 Lean 形式化](呼和浩特市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款恶臭排放防治措施。产生恶臭气体的经营者须科学选址并留出合理防护距离，且安装净化装置或采取其他防止排放的措施 -/
def odorControls (site distance purifier otherMeasure : Bool) : Bool :=
  site && distance && (purifier || otherMeasure)

theorem odorControlsAtSuitableSite (purifier otherMeasure : Bool) :
    odorControls true true purifier otherMeasure = (purifier || otherMeasure) := rfl

example : odorControls true true false true = true := by decide
example : odorControls true true false false = false := by decide
example : odorControls true false true false = false := by decide
```

</details>

> 第三十五条　市人民政府会同包头市、鄂尔多斯市、乌兰察布市人民政府，建立重污染天气应急联动机制，及时通报预警和应急响应有关信息，加强区域预警联动，在重污染天气时段同步实施联合应对措施。

[第 35 条 · 重污染天气时段的联合应对 · 查看 Lean 形式化](呼和浩特市大气污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气时段的联合应对。在重污染天气时段，呼和浩特与包头、鄂尔多斯、乌兰察布应同步实施联合应对措施 -/
def jointResponseRequired (heavyPollution : Bool) : Bool := heavyPollution

def jointResponseMet (hohhot baotou ordos ulanqab synchronized : Bool) : Bool :=
  hohhot && baotou && ordos && ulanqab && synchronized

theorem jointResponseNeedsFourthCity (hohhot baotou ordos synchronized : Bool) :
    jointResponseMet hohhot baotou ordos false synchronized = false := by
  simp [jointResponseMet]

example : jointResponseRequired true = true ∧
    jointResponseMet true true true true true = true := by decide
example : jointResponseMet true true true true false = false := by decide
```

</details>

> 第三十六条　本市与包头市、鄂尔多斯市、乌兰察布市共同推动呼包鄂乌区域大气污染防治科研合作，组织开展区域大气污染成因、溯源和防治政策、标准、措施等重大问题的联合研究，推动大气污染防治技术成果共享，加强技术交流和联合培训，提高区域大气污染防治水平。

[第 36 条 · 呼包鄂乌科研协作 · 查看 Lean 形式化](呼和浩特市大气污染防治条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 呼包鄂乌科研协作。与包头鄂尔多斯乌兰察布开展污染联合研究、技术共享、交流联合培训。 -/
def regionalAirPollutionResearch (cooperationWithBaotou cooperationWithOrdos cooperationWithUlanqab jointCausalAndSourceResearch jointPolicyStandardAndMeasureResearch sharesTechnologyOutcomes technicalExchangeAndJointTraining : Bool) : Bool :=
  cooperationWithBaotou && cooperationWithOrdos && cooperationWithUlanqab && jointCausalAndSourceResearch && jointPolicyStandardAndMeasureResearch && sharesTechnologyOutcomes && technicalExchangeAndJointTraining

theorem regionalAirPollutionResearchIff (cooperationWithBaotou cooperationWithOrdos cooperationWithUlanqab jointCausalAndSourceResearch jointPolicyStandardAndMeasureResearch sharesTechnologyOutcomes technicalExchangeAndJointTraining : Bool) :
    regionalAirPollutionResearch cooperationWithBaotou cooperationWithOrdos cooperationWithUlanqab jointCausalAndSourceResearch jointPolicyStandardAndMeasureResearch sharesTechnologyOutcomes technicalExchangeAndJointTraining = true ↔ cooperationWithBaotou = true ∧ cooperationWithOrdos = true ∧ cooperationWithUlanqab = true ∧ jointCausalAndSourceResearch = true ∧ jointPolicyStandardAndMeasureResearch = true ∧ sharesTechnologyOutcomes = true ∧ technicalExchangeAndJointTraining = true := by
  simp [regionalAirPollutionResearch, Bool.and_eq_true, and_assoc]

example : regionalAirPollutionResearch true true true true true true true = true := by decide
example : regionalAirPollutionResearch false true true true true true true = false := by decide
example : regionalAirPollutionResearch true false true true true true true = false := by decide
example : regionalAirPollutionResearch true true false true true true true = false := by decide
example : regionalAirPollutionResearch true true true false true true true = false := by decide
example : regionalAirPollutionResearch true true true true false true true = false := by decide
example : regionalAirPollutionResearch true true true true true false true = false := by decide
example : regionalAirPollutionResearch true true true true true true false = false := by decide
```

</details>

### [呼和浩特市大青山前坡生态保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82)

索引公布日 2019-01-19，施行日 2019-04-01。

> 第十八条　市人民政府和土默特左旗、新城区、回民区、赛罕区人民政府生态环境主管部门应当采取措施，加强大青山前坡生态保护区域内的饮用水水源地保护。依法划定畜禽养殖的禁养区和限养区并向社会公布。引导和鼓励发展生态农业，优化种植结构，推广植物病虫害综合防治和配方施肥技术，防止造成水体污染。

[第 18 条 · 畜禽养殖禁养区和限养区 · 查看 Lean 形式化](呼和浩特市大青山前坡生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽养殖禁养区和限养区。依法划定两类区域并向社会公布。 -/
def zoningMeasuresComplete (prohibitedZone restrictedZone publicNotice : Bool) : Bool :=
  prohibitedZone && restrictedZone && publicNotice

theorem publicationDoesNotReplaceRestrictedDesignation (prohibitedZone : Bool) :
    zoningMeasuresComplete prohibitedZone false true = false := by
  cases prohibitedZone <;> decide

example : zoningMeasuresComplete true true true = true := by decide
example : zoningMeasuresComplete true true false = false := by decide
```

</details>

> 第二十一条　土默特左旗、新城区、回民区、赛罕区人民政府以及市林业和草原、应急管理等主管部门，应当组织所辖区域内各单位、居民建立防火联防机制，制定防火公约，监督检查大青山前坡生态保护区域内的防火工作。

[第 21 条 · 所辖区域的防火联防工作 · 查看 Lean 形式化](呼和浩特市大青山前坡生态保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所辖区域的防火联防工作。有关政府和主管部门组织建立联防机制、制定公约并开展监督检查。 -/
def jointPreventionWorkComplete (jointMechanism agreement inspection : Bool) : Bool :=
  jointMechanism && agreement && inspection

theorem inspectionStillRequired (inspection : Bool) :
    jointPreventionWorkComplete true true inspection = inspection := by
  cases inspection <;> decide

example : jointPreventionWorkComplete true true true = true := by decide
example : jointPreventionWorkComplete true false true = false := by decide
```

</details>

### [呼和浩特市大黑河郊野公园生态保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第三条　大黑河郊野公园边界范围东至大黑河与四环路交叉处，西至省道103线，南至南四环，北至南三环，具体四至范围由大黑河郊野公园总体规划确定。

[第 3 条 · 四至与规划 · 查看 Lean 形式化](呼和浩特市大黑河郊野公园生态保护条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四至与规划。东至大黑河与四环路交叉处，西至省道103线，南至南四环，北至南三环，具体四至由总体规划确定。 -/
inductive ParkDirection where
  | east | west | south | north

def parkBoundaryLandmark : ParkDirection → String
  | .east => "大黑河与四环路交叉处"
  | .west => "省道103线"
  | .south => "南四环"
  | .north => "南三环"

def specificBoundarySource : String := "大黑河郊野公园总体规划"

theorem article3SetsBoundaryLandmarks :
    parkBoundaryLandmark .east = "大黑河与四环路交叉处" ∧
    parkBoundaryLandmark .west = "省道103线" ∧
    parkBoundaryLandmark .south = "南四环" ∧
    parkBoundaryLandmark .north = "南三环" ∧
    specificBoundarySource = "大黑河郊野公园总体规划" := by decide

example : parkBoundaryLandmark .west = "省道103线" := rfl
example : parkBoundaryLandmark .north ≠ "南四环" := by decide
```

</details>

> 第十七条　市和土默特左旗、玉泉区、赛罕区人民政府林业草原、生态环境、水务、农牧等部门，应当对大黑河郊野公园生态保护区域内的动物、植物、水环境等实施动态监测，定期开展林草地防火以及病虫害防治工作，评价生态环境适宜性，并制定保护措施。

[第 17 条 · 主管部门在生态保护区域内的保护职责 · 查看 Lean 形式化](呼和浩特市大黑河郊野公园生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门在生态保护区域内的保护职责。动态监测、定期防火及病虫害防治、适宜性评价和制定保护措施均须落实 -/
def Article17DutiesMet
    (monitoring firePrevention pestControl assessment protectionMeasures : Bool) : Prop :=
  monitoring = true ∧ firePrevention = true ∧ pestControl = true ∧
    assessment = true ∧ protectionMeasures = true

theorem suitabilityAssessmentRequired {monitoring firePrevention pestControl assessment measures : Bool}
    (h : Article17DutiesMet monitoring firePrevention pestControl assessment measures) :
    assessment = true :=
  h.2.2.2.1

example : Article17DutiesMet true true true true true := by
  unfold Article17DutiesMet
  decide

example : ¬ Article17DutiesMet true true true false true := by
  unfold Article17DutiesMet
  decide
```

</details>

> 第二十三条　大黑河郊野公园生态保护区域内经营服务网点设置应当统一规划、合理布局，与景观和环境相协调，严格控制经营服务网点数量，禁止设立各类私人会所会馆等场所。

[第 23 条 · 生态保护区域内经营服务网点的设置 · 查看 Lean 形式化](呼和浩特市大黑河郊野公园生态保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护区域内经营服务网点的设置。统一规划和合理布局须同时符合景观环境协调、数量严格控制及禁止私人会所会馆的要求 -/
def Article23OutletAllowed
    (unifiedPlanning reasonableLayout landscapeFit environmentFit controlledCount privateClub : Bool) : Prop :=
  unifiedPlanning = true ∧ reasonableLayout = true ∧ landscapeFit = true ∧
    environmentFit = true ∧ controlledCount = true ∧ privateClub = false

theorem privateClubExcluded {planning layout landscape environment count : Bool} :
    ¬ Article23OutletAllowed planning layout landscape environment count true := by
  intro h
  have impossible : true = false := h.2.2.2.2.2
  cases impossible

example : Article23OutletAllowed true true true true true false := by
  unfold Article23OutletAllowed
  decide

example : ¬ Article23OutletAllowed true true true false true false := by
  unfold Article23OutletAllowed
  decide
```

</details>

### [呼和浩特市实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b)

索引公布日 2025-10-11，施行日 2025-10-11。

> 第十条　基层工会委员会有女会员十人以上的设女职工委员会，不足十人的设女职工委员。

[第 10 条 · 基层工会女职工组织形式 · 查看 Lean 形式化](呼和浩特市实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层工会女职工组织形式。女会员达到十人设委员会，低于十人设委员 -/
inductive WomenRepresentation where
  | committee | member
  deriving DecidableEq

def womenRepresentation (womenMembers : Nat) : WomenRepresentation :=
  if 10 ≤ womenMembers then .committee else .member

theorem womenCommitteeAtTen : womenRepresentation 10 = .committee := by decide

example : womenRepresentation 9 = .member := by decide
example : womenRepresentation 11 = .committee := by decide
```

</details>

> 第十六条　根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作。

[第 16 条 · 工会受托协作 · 查看 Lean 形式化](呼和浩特市实施《中华人民共和国工会法》办法.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会受托协作。政府委托后工会与有关部门合作评选、表彰、培养和管理劳模及先进生产工作者。 -/
def unionHonorsAdministration (governmentEntrusted modelWorkerOrAdvancedWorker coordinatesWithOtherDepartments participatesInSelection participatesInRecognition participatesInDevelopment participatesInManagement : Bool) : Bool :=
  !(governmentEntrusted && modelWorkerOrAdvancedWorker) || (coordinatesWithOtherDepartments && participatesInSelection && participatesInRecognition && participatesInDevelopment && participatesInManagement)
theorem unionHonorsAdministrationRequired (coordinatesWithOtherDepartments participatesInSelection participatesInRecognition participatesInDevelopment participatesInManagement : Bool) :
    unionHonorsAdministration true true coordinatesWithOtherDepartments participatesInSelection participatesInRecognition participatesInDevelopment participatesInManagement = true ↔ coordinatesWithOtherDepartments = true ∧ participatesInSelection = true ∧ participatesInRecognition = true ∧ participatesInDevelopment = true ∧ participatesInManagement = true := by
  simp [unionHonorsAdministration, Bool.and_eq_true, and_assoc]
example : unionHonorsAdministration true true true true true true true = true := by decide
example : unionHonorsAdministration true true false true true true true = false := by decide
```

</details>

> 第十八条　企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度，工会有权要求纠正，保障职工依法行使民主管理的权利。
> 法律、法规规定的应当提交职工大会或者职工代表大会审议、通过、决定的事项，企业、事业单位、社会组织应当依法办理。

[第 18 条 · 违反民主管理制度时的纠正权 · 查看 Lean 形式化](呼和浩特市实施《中华人民共和国工会法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反民主管理制度时的纠正权。企业、事业单位或社会组织违反职代会制度或其他民主管理制度时，工会有权要求纠正 -/
inductive OrganizationKind where
  | enterprise | publicInstitution | socialOrganization | other

def unionMayRequestCorrection (kind : OrganizationKind)
    (violatesCongressSystem violatesOtherDemocraticSystem : Bool) : Bool :=
  match kind with
  | .enterprise | .publicInstitution | .socialOrganization =>
      violatesCongressSystem || violatesOtherDemocraticSystem
  | .other => false

theorem otherSystemViolationSuffices :
    unionMayRequestCorrection .socialOrganization false true = true := rfl

example : unionMayRequestCorrection .publicInstitution true false = true := rfl
example : unionMayRequestCorrection .enterprise false false = false := rfl
```

</details>

### [呼和浩特市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15)

索引公布日 2025-12-08，施行日 2025-12-08。

> 第十六条　出租汽车驾驶员有下列情形之一的，由发证机关注销其从业资格证。从业资格证被注销的，应当及时收回；无法收回的，由发证机关公告作废：
> （一）持证人死亡的；
> （二）持证人申请注销的；
> （三）持证人年龄超过六十五周岁的；
> （四）持证人机动车驾驶证被注销或者被吊销的；
> （五）出租汽车驾驶员从业资格证被撤销的；
> （六）因身体健康等其他原因不宜继续从事出租汽车客运服务的。

[第 16 条 · 年龄触发的从业资格注销及证件处理 · 查看 Lean 形式化](呼和浩特市客运出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年龄触发的从业资格注销及证件处理。超过六十五周岁构成独立的注销事由；注销后不能收回证件的，由发证机关公告作废。 -/
def ageGroundForCancellation (age : Nat) : Prop := 65 < age

def noticeRequired (cancelled recoverable : Bool) : Prop :=
  cancelled = true ∧ recoverable = false

theorem ageAndUnrecoverableRequireNotice (age : Nat) (recoverable : Bool)
    (old : 65 < age) (unrecoverable : recoverable = false) :
    ageGroundForCancellation age ∧ noticeRequired true recoverable :=
  ⟨old, rfl, unrecoverable⟩

example : ageGroundForCancellation 66 := by unfold ageGroundForCancellation; decide
example : ¬ ageGroundForCancellation 65 := by unfold ageGroundForCancellation; decide
example : ¬ noticeRequired true true := by unfold noticeRequired; decide
```

</details>

> 第二十七条　出租汽车驾驶员应当优先运送老、幼、病、残、孕、现役军人乘客，需要帮助的，应当提供帮助。

[第 27 条 · 出租车优先和协助 · 查看 Lean 形式化](呼和浩特市客运出租汽车管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租车优先和协助。司机优先运送老幼病残孕及现役军人，需要帮助的应提供。 -/
def taxiDriverPassengerCompliance (priorityCategory needsHelp priorityProvided assistanceProvided : Bool) : Bool :=
  (!priorityCategory || priorityProvided) && (!needsHelp || assistanceProvided)
theorem priorityPassengerAssistanceIff (priorityProvided assistanceProvided : Bool) :
    taxiDriverPassengerCompliance true true priorityProvided assistanceProvided = true ↔
    priorityProvided = true ∧ assistanceProvided = true := by
  simp [taxiDriverPassengerCompliance, Bool.and_eq_true]
example : taxiDriverPassengerCompliance true true true true = true := by decide
example : taxiDriverPassengerCompliance true true true false = false := by decide
```

</details>

> 第三十四条　交通运输主管部门扣押车辆的期限不得超过三十日；情况复杂的，经交通运输主管部门负责人批准可以延长，但是延长期限不得超过三十日。

[第 34 条 · 车辆扣押的初始期限与延长条件 · 查看 Lean 形式化](呼和浩特市客运出租汽车管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆扣押的初始期限与延长条件。初始期限至多三十日；延长须情况复杂并获主管部门负责人批准，延长期限同样至多三十日。 -/
def detentionTimeCompliant
    (initial extension : Nat) (complex approved : Bool) : Prop :=
  initial ≤ 30 ∧ (extension = 0 ∨
    (complex = true ∧ approved = true ∧ extension ≤ 30))

theorem extensionOverThirtyFails (initial extension : Nat)
    (complex approved : Bool) (tooLong : 30 < extension) :
    ¬ detentionTimeCompliant initial extension complex approved := by
  intro compliant
  rcases compliant.2 with zero | ⟨_, _, bound⟩
  · omega
  · omega

example : detentionTimeCompliant 30 30 true true := by unfold detentionTimeCompliant; decide
example : ¬ detentionTimeCompliant 20 5 true false := by unfold detentionTimeCompliant; decide
example : detentionTimeCompliant 30 0 false false := by unfold detentionTimeCompliant; decide
```

</details>

### [呼和浩特市就业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5)

索引公布日 2025-12-05，施行日 2026-01-01。

> 第二十二条　市、旗县区人民政府人力资源和社会保障行政部门对离校两年内的高校毕业生、就业困难人员、返乡入乡农牧民工、退役军人等人员，首次创办小微企业或者从事个体经营的，根据正常运营时间和吸纳就业人数，按照规定给予创业补贴。

[第 22 条 · 高校毕业生首次创业 · 查看 Lean 形式化](呼和浩特市就业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高校毕业生首次创业。将离校两年内和首次经营形态作为本条所列高校毕业生申请情形的条件，保留运营时间和吸纳就业人数供依规定评定。 -/
inductive BusinessForm where
  | microOrSmallEnterprise | individualBusiness | other

def graduateSubsidyBranch (yearsSinceLeaving : Nat) (firstBusiness : Bool)
    (form : BusinessForm) : Bool :=
  decide (yearsSinceLeaving ≤ 2) && firstBusiness &&
    (match form with
    | .microOrSmallEnterprise | .individualBusiness => true
    | .other => false)

theorem outsideGraduateWindow (years : Nat) (firstBusiness : Bool) (form : BusinessForm)
    (late : 2 < years) : graduateSubsidyBranch years firstBusiness form = false := by
  simp [graduateSubsidyBranch, Nat.not_le.mpr late]

example : graduateSubsidyBranch 2 true .individualBusiness = true := by decide
example : graduateSubsidyBranch 1 false .microOrSmallEnterprise = false := by decide
```

</details>

> 第四十八条　妇女依法享有与男子平等的劳动权利。保障妇女在就业创业、职业发展、技能培训、劳动报酬、职业健康与安全等方面的权益。
> 用人单位招用人员，除国家规定的不适合妇女的工种或者岗位外，不得以性别为由拒绝录用妇女或者提高对妇女的录用标准；不得以婚姻、生育状况作为录用条件；不得在劳动合同和规章制度中规定限制女职工结婚、生育的内容。

[第 48 条 · 用人单位招用人员的性别与婚育条件 · 查看 Lean 形式化](呼和浩特市就业促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位招用人员的性别与婚育条件。国家规定的不适合妇女的工种或者岗位例外仅用于性别拒录和提高录用标准两项。 -/
inductive HiringAction where
  | sexBasedRefusal | sexBasedHigherStandard | marriageCondition | birthCondition

def prohibitedHiringAction (nationalJobException : Bool) : HiringAction → Bool
  | .sexBasedRefusal | .sexBasedHigherStandard => !nationalJobException
  | .marriageCondition | .birthCondition => true

theorem exceptionPreservesMaritalAndBirthBan :
    prohibitedHiringAction true .marriageCondition = true ∧
      prohibitedHiringAction true .birthCondition = true := by decide

example : prohibitedHiringAction false .sexBasedHigherStandard = true := rfl
example : prohibitedHiringAction true .sexBasedRefusal = false := rfl
```

</details>

### [呼和浩特市废弃食用油脂管理条例](https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3)

索引公布日 2021-08-24，施行日 2021-08-24。

> 第二条　本条例所称废弃食用油脂，是指餐饮业、食品加工业在生产经营活动中产生的不能再食用的动植物油脂，包括炸制老油、火锅油、泔水油、含油脂废水经油水分离器或者隔油设施分离出的不可再食用的油脂。

[第 2 条 · 废弃食用油脂的定义 · 查看 Lean 形式化](呼和浩特市废弃食用油脂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 废弃食用油脂的定义。以餐饮业或食品加工业的生产经营活动所产生的动植物油脂为对象，核对其是否已不能再食用。 -/
inductive ProductionSector where
  | catering | foodProcessing | other

def isWasteOil : ProductionSector → Bool → Bool → Bool
  | .catering, animalOrVegetable, inedible
  | .foodProcessing, animalOrVegetable, inedible => animalOrVegetable && inedible
  | .other, _, _ => false

theorem wasteOilDefinition (sector : ProductionSector) (animalOrVegetable inedible : Bool) :
    isWasteOil sector animalOrVegetable inedible = true ↔
      (sector = .catering ∨ sector = .foodProcessing) ∧
        animalOrVegetable = true ∧ inedible = true := by
  cases sector <;> simp [isWasteOil]

example : isWasteOil .foodProcessing true true = true := rfl
example : isWasteOil .catering true false = false := rfl
example : isWasteOil .other true true = false := rfl
```

</details>

> 第三条　本市行政区域内从事餐饮、食品加工和其他产生排放废弃食用油脂的单位和个体经营者（以下简称产生排放单位）及从事收集、贮存、加工、处置、运输废弃食用油脂的单位和个人（以下简称收集加工单位），均应遵守本条例。

[第 3 条 · 本市行政区域内的适用主体 · 查看 Lean 形式化](呼和浩特市废弃食用油脂管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内的适用主体。核对产生排放单位和收集加工单位两个主体组别及地域条件。各组的输入表示已符合本条对经营活动和主体身份的规定。 -/
def mustComply (withinCity qualifyingDischarger qualifyingHandler : Bool) : Bool :=
  withinCity && (qualifyingDischarger || qualifyingHandler)

theorem localApplicability (withinCity qualifyingDischarger qualifyingHandler : Bool) :
    mustComply withinCity qualifyingDischarger qualifyingHandler = true ↔
      withinCity = true ∧ (qualifyingDischarger = true ∨ qualifyingHandler = true) := by
  simp [mustComply]

example : mustComply true true false = true := rfl
example : mustComply true false true = true := rfl
example : mustComply false true true = false := rfl
example : mustComply true false false = false := rfl
```

</details>

### [呼和浩特市建设工程招标投标管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259)

索引公布日 2025-08-07，施行日 2025-09-01。

> 第二十八条　依法必须进行招标的建设工程的评标专家，应当从评标专家库中随机抽取。
> 技术复杂、专业性强或者国家有特殊要求的依法必须进行招标的建设工程，采取随机抽取方式确定的专家难以胜任评标工作的，招标人可以依法直接确定评标专家，并向住房和城乡建设行政主管部门报告。

[第 28 条 · 必须招标工程评标专家的直接确定例外 · 查看 Lean 形式化](呼和浩特市建设工程招标投标管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 必须招标工程评标专家的直接确定例外。三类特征之一与随机抽取难以胜任须同时成立 -/
def directExpertException (mandatory complex specialized specialRequirement inadequate : Bool) : Bool :=
  mandatory && (complex || specialized || specialRequirement) && inadequate

theorem directExpertExceptionFailsWithoutInadequacy (mandatory complex specialized specialRequirement : Bool) :
    directExpertException mandatory complex specialized specialRequirement false = false := by
  simp [directExpertException]

example : directExpertException true false true false true = true := by decide
example : directExpertException true false true false false = false := by decide
```

</details>

> 第四十一条　招标人要求中标人提供履约保证金或者其他形式履约担保的，招标人应当同时向中标人提供工程款支付担保，工程款支付担保金额不得低于履约担保金额。

[第 41 条 · 要求履约担保时的工程款支付担保 · 查看 Lean 形式化](呼和浩特市建设工程招标投标管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 要求履约担保时的工程款支付担保。须同时提供工程款支付担保，金额不得低于履约担保金额 -/
def paymentGuaranteeSatisfied (performanceRequired givenConcurrently : Bool)
    (performanceAmount paymentAmount : Nat) : Bool :=
  !performanceRequired || (givenConcurrently && decide (performanceAmount ≤ paymentAmount))

theorem equalAmountInsufficientWithoutConcurrentGuarantee (amount : Nat) :
    paymentGuaranteeSatisfied true false amount amount = false := by
  simp [paymentGuaranteeSatisfied]

example : paymentGuaranteeSatisfied true true 100 100 = true := by decide
example : paymentGuaranteeSatisfied true true 100 99 = false := by decide
```

</details>

### [呼和浩特市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740)

索引公布日 2018-11-08，施行日 2019-01-01。

> 第八条　房屋所有权人是房屋使用安全责任人。房屋属于国家所有的，管理单位是房屋使用安全责任人。房屋所有权人下落不明或者权属不清的，房屋实际使用人或者管理人应当承担房屋安全责任。房屋所有权人与实际使用人、管理人不一致的，房屋所有权人不得以与实际使用人、管理人之间的约定为由拒绝承担房屋使用安全责任。

[第 8 条 · 所有权人下落不明或权属不清时的房屋安全责任 · 查看 Lean 形式化](呼和浩特市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所有权人下落不明或权属不清时的房屋安全责任。两个事由任一成立即可触发实际使用人或者管理人承担责任 -/
def fallbackResponsibility (ownerMissing titleUnclear : Bool) : Bool :=
  ownerMissing || titleUnclear

theorem uncertainTitleTriggersFallback (ownerMissing : Bool) :
    fallbackResponsibility ownerMissing true = true := by
  cases ownerMissing <;> rfl

example : fallbackResponsibility true false = true := by decide
example : fallbackResponsibility false false = false := by decide
```

</details>

> 第三十条　市、旗县区人民政府应当设立统筹资金，对特殊困难群体房屋安全鉴定、危险房屋治理及临时安置等活动进行适当补助。

[第 30 条 · 统筹资金所列三类活动的补助条件 · 查看 Lean 形式化](呼和浩特市房屋使用安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统筹资金所列三类活动的补助条件。特殊困难群体与所列活动类别共同限定本模型中的补助范围 -/
inductive HousingActivity
  | appraisal | remediation | temporaryResettlement | other

def withinListedSubsidyScope (specialHardship : Bool) (activity : HousingActivity) : Bool :=
  specialHardship && match activity with
  | .appraisal | .remediation | .temporaryResettlement => true
  | .other => false

theorem listedActivitiesRequireSpecialHardship (activity : HousingActivity) :
    withinListedSubsidyScope false activity = false := by
  rfl

example : withinListedSubsidyScope true .temporaryResettlement = true := by decide
example : withinListedSubsidyScope false .remediation = false := by decide
example : withinListedSubsidyScope true .other = false := by decide
```

</details>

### [呼和浩特市接诉即办工作条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0)

索引公布日 2022-12-28，施行日 2023-01-01。

> 第十二条　建立健全与110报警服务台转接转办、日常联动、应急会商机制。明确属于110报警服务台受理范围内的诉求，以一键转接方式及时转交；对职责边界不清或者职责交叉的实行首接负责制。实现信息数据互联互通、工单警单双向流转、受理反馈闭环运行、对接事项跟踪督办和智能监管。

[第 12 条 · 与报警台转接协作 · 查看 Lean 形式化](呼和浩特市接诉即办工作条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与报警台转接协作。属110范围一键及时转交，职责不清交叉时首接负责；健全联动、应急会商和数据工单反馈督办。 -/
def firstContactResponsible (unclearResponsibilities overlappingResponsibilities : Bool) : Bool :=
  unclearResponsibilities || overlappingResponsibilities
def callTransferComplies (clearlyWithin110Scope oneClickPromptTransfer : Bool) : Bool :=
  !clearlyWithin110Scope || oneClickPromptTransfer
def hotlineInteroperation (jointDailyWork emergencyConsultation interoperableData bidirectionalTickets
    feedbackClosedLoop trackedAndSupervised : Bool) : Bool :=
  jointDailyWork && emergencyConsultation && interoperableData && bidirectionalTickets &&
  feedbackClosedLoop && trackedAndSupervised
theorem firstContactResponsibilityIff (unclearResponsibilities overlappingResponsibilities : Bool) :
    firstContactResponsible unclearResponsibilities overlappingResponsibilities = true ↔
    unclearResponsibilities = true ∨ overlappingResponsibilities = true := by
  simp [firstContactResponsible, Bool.or_eq_true]
example : firstContactResponsible false true = true := by decide
example : firstContactResponsible false false = false := by decide
example : callTransferComplies true false = false := by decide
```

</details>

> 第十六条　承办单位应当按照下列规定的时限办理诉求：
> （一）对于突发事件、易引发不稳定情况、影响公民基本生活的紧急情况，以及可能造成公民生命财产损失的诉求，二小时内办结或者反馈办理情况；
> （二）对于水电气热等公民基本生活保障的诉求，二十四小时内办结或者反馈办理情况；
> （三）对于其他事项的诉求，按照轻重缓急，五至十个工作日内办结或者反馈办理情况；
> （四）对于需经法律程序处理的诉求，应当按照法定程序和时限办结。

[第 16 条 · 第一、二项的小时期限 · 查看 Lean 形式化](呼和浩特市接诉即办工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二项的小时期限。对第一项紧急诉求适用二小时的办结或反馈期限，对第二项基本生活保障诉求适用二十四小时期限。 -/
inductive HourlyRequest where
  | urgent | basicServices

def responseWithinHours (category : HourlyRequest) (elapsedHours : Nat) : Prop :=
  elapsedHours ≤ (match category with | .urgent => 2 | .basicServices => 24)

theorem hourlyDeadlineInclusive (category : HourlyRequest) :
    responseWithinHours category (match category with | .urgent => 2 | .basicServices => 24) := by
  exact Nat.le_refl _

example : responseWithinHours .urgent 2 := by unfold responseWithinHours; decide
example : ¬ responseWithinHours .urgent 3 := by unfold responseWithinHours; decide
example : responseWithinHours .basicServices 24 := by unfold responseWithinHours; decide
example : ¬ responseWithinHours .basicServices 25 := by unfold responseWithinHours; decide
```

</details>

> 第二十三条　对于超出承办单位职责范围的或者法定时限的诉求,可以通过志愿者组织解决的，在征得诉求人同意后由接诉即办工作管理部门与志愿者组织沟通对接，通过社会公益力量办理。

[第 23 条 · 志愿组织协同办理条件 · 查看 Lean 形式化](呼和浩特市接诉即办工作条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿组织协同办理条件。诉求超出职责范围或者法定时限，并可通过志愿者组织解决时，取得诉求人同意后由工作管理部门对接。 -/
def volunteerCoordination (outsideRemit outsideTime resolvable consent : Bool) : Bool :=
  (outsideRemit || outsideTime) && resolvable && consent

theorem noCoordinationWithoutConsent (outsideRemit outsideTime resolvable : Bool) :
    volunteerCoordination outsideRemit outsideTime resolvable false = false := by
  simp [volunteerCoordination]

example : volunteerCoordination false true true true = true := rfl
example : volunteerCoordination true false false true = false := rfl
example : volunteerCoordination true true true false = false := rfl
```

</details>

### [呼和浩特市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb)

索引公布日 2020-12-09，施行日 2021-03-01。

> 第八条　维护公共秩序，遵守下列规定：
> 升国旗、唱国歌、祭奠烈士、参观英雄烈士纪念设施时，保持庄严肃穆；
> 在公共场所，衣着整洁，言行举止文明得当，不喧哗、滋扰他人；
> 观看展览、体育比赛、文艺演出、电影等，服从现场管理，遵守场馆秩序，文明观演；
> 商业促销和组织娱乐、健身等活动合理选择时间和场地，使用音响设备的，应当控制音量，不得干扰他人正常生产生活；
> 等候公共服务、使用公共设施、参加公共活动时，相互礼让，依次排队，乘坐公共交通工具时有序上下，主动为老弱病残孕和其他有需要的乘客让座；
> 文明就医，不得在医疗场所聚众滋事；
> （七）文明旅游，尊重当地习俗、传统文化和宗教信仰，爱护文物古迹和旅游设施，保持环境卫生；
> （八）携犬出户用犬绳牵领、戴嘴套，不得危害他人人身安全；
> （九）维护网络秩序，理性表达、文明互动，拒绝网络暴力；抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
> （十）其他维护公共秩序的规定。

[第 8 条 · 商业促销和组织娱乐、健身等活动使用音响 · 查看 Lean 形式化](呼和浩特市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业促销和组织娱乐、健身等活动使用音响。使用音响时应控制音量并避免干扰他人正常生产生活 -/
def amplifiedEventMeetsNoiseRule (usesAudio controlsVolume disrupts : Bool) : Bool :=
  !usesAudio || (controlsVolume && !disrupts)

theorem amplifiedEventFailsIfDisruptive (controlsVolume : Bool) :
    amplifiedEventMeetsNoiseRule true controlsVolume true = false := by
  cases controlsVolume <;> decide

example : amplifiedEventMeetsNoiseRule true true false = true := by decide
example : amplifiedEventMeetsNoiseRule true false false = false := by decide
```

</details>

> 第九条　维护公共环境卫生，遵守下列规定：
> （一）不得随地吐痰、便溺，乱扔果皮、烟蒂、纸屑、口香糖、包装盒（袋）等废弃物；
> （二）文明如厕，保持公厕卫生，爱护公厕设施；
> 维护公共场所和公共设施整洁，不违反规定涂写、刻划、张贴；
> （四）不得从建筑物、构筑物向外抛掷物品；
> （五）不得在道路、居民区和其他公共区域搭设灵棚，焚烧、抛撒丧葬祭奠物品；
> （六）不得在室内公共场所和公共交通工具内吸烟；
> 在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
> （八）患有传染病时，配合相关检验、隔离治疗等措施，如实提供有关情况;
> 集贸市场、便民网点和流动摊位商户保持摊位周边清洁；
> 不得在景观河道、湖泊内游泳、捕鱼及实施其他危害水体、妨碍景观的行为；
> （十一）其他维护公共环境卫生的规定。

[第 9 条 · 市场、网点和流动摊位商户的周边清洁 · 查看 Lean 形式化](呼和浩特市文明行为促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场、网点和流动摊位商户的周边清洁。集贸市场、便民网点和流动摊位商户应保持摊位周边清洁 -/
inductive VendorSite where
  | market | convenienceOutlet | mobileStall | other

def vendorMeetsSurroundingsRule (site : VendorSite) (keepsSurroundingsClean : Bool) : Bool :=
  match site with
  | .market | .convenienceOutlet | .mobileStall => keepsSurroundingsClean
  | .other => true

theorem convenienceVendorFailsIfSurroundingsUnclean :
    vendorMeetsSurroundingsRule .convenienceOutlet false = false := by decide

example : vendorMeetsSurroundingsRule .market true = true := by decide
example : vendorMeetsSurroundingsRule .mobileStall false = false := by decide
```

</details>

### [呼和浩特市旅游管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b)

国家库快照版本 4028abcc6127779301612883c5843c1b。

> 第三十三条　旅游经营者在旅游活动中享有下列权利:
> (一)拒绝任何单位和个人强行推销的商品、强行安置的人员和设置与旅游经营业务无关的项目的要求，拒绝违规的收费、罚款和摊派;
> (二)拒绝向不遵守法律、法规和社会公德，且不听从劝诫的旅游者提供服务;
> (三)拒绝旅游行政执法人员未出示证件实施检查;
> (四)法律、法规规定的其他权利。

[第 33 条 · 第二项拒绝提供服务 · 查看 Lean 形式化](呼和浩特市旅游管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项拒绝提供服务。旅游者违反适用规范且不听从劝诫时，旅游经营者可拒绝向其提供服务 -/
def refusalUnderItemTwo (violatesApplicableNorm ignoresAdmonition : Bool) : Bool :=
  violatesApplicableNorm && ignoresAdmonition

theorem refusal_after_unheeded_warning (violatesApplicableNorm : Bool) :
    refusalUnderItemTwo violatesApplicableNorm true = violatesApplicableNorm := by
  cases violatesApplicableNorm <;> rfl

example : refusalUnderItemTwo true true = true := by decide
example : refusalUnderItemTwo true false = false := by decide
```

</details>

> 第四十一条　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼;逾期既不申请复议，又不提起诉讼，也不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。

[第 41 条 · 申请法院强制执行 · 查看 Lean 形式化](呼和浩特市旅游管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请法院强制执行。逾期未申请复议、未提起诉讼且未履行行政处罚决定的，作出处罚决定的机关可以申请法院强制执行 -/
def mayApplyForEnforcement (deadlinePassed reviewFiled lawsuitFiled penaltyPerformed : Bool) :
    Bool :=
  deadlinePassed && !reviewFiled && !lawsuitFiled && !penaltyPerformed

theorem enforcement_after_deadline (deadlinePassed : Bool) :
    mayApplyForEnforcement deadlinePassed false false false = deadlinePassed := by
  cases deadlinePassed <;> rfl

example : mayApplyForEnforcement true false false false = true := by decide
example : mayApplyForEnforcement true false true false = false := by decide
example : mayApplyForEnforcement true false false true = false := by decide
```

</details>

### [呼和浩特市村庄集镇规划建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888)

国家库快照版本 4028abcc6127779301612891e7304888。

> 第十二条　村民使用集体土地新建住宅、乡镇企业、公用设施、公益事业的，必须经乡（镇）人民政府审核，旗县级人民政府建设行政主管部门审查同意，并出具《村庄、集镇规划选址意见书》后，方可向旗县级以上人民政府土地管理部门办理用地手续。

[第 12 条 · 村民使用集体土地新建条列项目 · 查看 Lean 形式化](呼和浩特市村庄集镇规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民使用集体土地新建条列项目。将乡镇审核、旗县建设部门同意和取得规划选址意见书作为办理用地手续的前置条件 -/
def landProcedureReady (townReview countyApproval siteOpinion : Bool) : Bool :=
  townReview && countyApproval && siteOpinion

theorem missingSiteOpinion (townReview countyApproval : Bool) :
    landProcedureReady townReview countyApproval false = false := by
  cases townReview <;> cases countyApproval <;> decide

example : landProcedureReady true true true = true := by decide
example : landProcedureReady true false true = false := by decide
```

</details>

> 第十六条　《村庄、集镇规划选址意见书》有效期为一年，期满未取得用地批准文件的，该意见书自行失效。

[第 16 条 · 选址意见书有效期 · 查看 Lean 形式化](呼和浩特市村庄集镇规划建设管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选址意见书有效期。有效期一年，期满未取得用地批准文件则自行失效，期限计算由调用方按历法提供。 -/
def planningOpinionAutomaticallyExpired (oneYearElapsed landUseApproved : Bool) : Bool :=
  oneYearElapsed && !landUseApproved
theorem planningOpinionExpiryIff (oneYearElapsed landUseApproved : Bool) :
    planningOpinionAutomaticallyExpired oneYearElapsed landUseApproved = true ↔
    oneYearElapsed = true ∧ landUseApproved = false := by
  cases oneYearElapsed <;> cases landUseApproved <;> decide
example : planningOpinionAutomaticallyExpired true false = true := by decide
example : planningOpinionAutomaticallyExpired true true = false := by decide
```

</details>

> 第二十条　国道、省道沿线的村庄、集镇，其所有建设项目必须在公路的一侧进行建设。
> 临近公路的各类建筑物、构筑物边缘或者设施边缘与公路边沟外缘距离，国道不少于２０米，省道不少于１５米，县道不少于１０米，乡道不少于５米。

[第 20 条 · 临近公路的项目边缘及国道省道沿线建设布局 · 查看 Lean 形式化](呼和浩特市村庄集镇规划建设管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临近公路的项目边缘及国道省道沿线建设布局。以厘米计边缘距边沟外缘的最小距离，国道、省道沿线村庄集镇另须在公路一侧建设 -/
inductive RoadClass where
  | national | provincial | county | township

def minimumOffsetCm : RoadClass → Nat
  | .national => 2000
  | .provincial => 1500
  | .county => 1000
  | .township => 500

def roadsideCompliance (road : RoadClass) (offsetCm : Nat)
    (villageAlongRoad onOneSide : Bool) : Bool :=
  let layoutOK := match road with
    | .national | .provincial => !villageAlongRoad || onOneSide
    | .county | .township => true
  decide (minimumOffsetCm road ≤ offsetCm) && layoutOK

theorem provincialRoadRequiresOneSide (offsetCm : Nat) :
    roadsideCompliance .provincial offsetCm true false = false := by
  simp [roadsideCompliance]

example : roadsideCompliance .national 2000 true true = true := by decide
example : roadsideCompliance .township 499 true true = false := by decide
```

</details>

> 第二十一条　在村庄、集镇规划区内，凡建筑跨度、跨径６米以上，高４５米以上或者二层以上（含二层）的建筑工程，必须由取得相应设计资格证书的单位进行设计，或者选用适合当地的通用设计、标准设施。

[第 21 条 · 资格设计的工程门槛 · 查看 Lean 形式化](呼和浩特市村庄集镇规划建设管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资格设计的工程门槛。规划区内达到所列跨度、跨径、高度或层数门槛的，须由相应资格单位设计，或选用适合当地的通用设计、标准设施；尺寸以厘米表示。 -/
def qualifyingBuildingDesignRequired (inPlanningZone : Bool) (span height storeys : Nat) : Bool :=
  inPlanningZone && decide (600 ≤ span ∨ 450 ≤ height ∨ 2 ≤ storeys)
def qualifyingBuildingDesignComplies (needsQualifiedDesign qualifiedFirm suitableStandardDesignOrFacilities : Bool) : Bool :=
  !needsQualifiedDesign || qualifiedFirm || suitableStandardDesignOrFacilities
theorem twoStoreyDesignRequirement (span height : Nat) :
    qualifyingBuildingDesignRequired true span height 2 = true := by
  simp [qualifyingBuildingDesignRequired]
example : qualifyingBuildingDesignRequired true 599 449 1 = false := by decide
example : qualifyingBuildingDesignRequired true 600 449 1 = true := by decide
example : qualifyingBuildingDesignComplies true false false = false := by decide
```

</details>

> 第二十二条　在村庄、集镇规划区内，凡建筑跨度在６米、高度４５米以内或者二层以下小型民用建筑工程，可以由具有设计能力和实践经验的技术人员进行设计，但要符合建筑工程设计规范要求。

[第 22 条 · 小型民用建筑设计人 · 查看 Lean 形式化](呼和浩特市村庄集镇规划建设管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型民用建筑设计人。规划区内属于本条规定的小型民用建筑工程，具备设计能力及实践经验的技术人员可以设计，但须符合规范。尺寸以厘米表示。 -/
def smallCivilBuildingDesignPermitted (planningZone smallCivilBuilding capable experienced followsCode : Bool)
    (span height storeys : Nat) : Bool :=
  planningZone && smallCivilBuilding && decide ((span ≤ 600 ∧ height ≤ 450) ∨ storeys < 2) &&
    capable && experienced && followsCode
theorem smallCivilBuildingDesignCompliance (capable experienced followsCode : Bool) :
    smallCivilBuildingDesignPermitted true true capable experienced followsCode 500 400 1 = true ↔
    capable = true ∧ experienced = true ∧ followsCode = true := by
  simp [smallCivilBuildingDesignPermitted, Bool.and_eq_true, and_assoc]
example : smallCivilBuildingDesignPermitted true true true true true 500 400 1 = true := by decide
example : smallCivilBuildingDesignPermitted true true true false true 500 400 1 = false := by decide
```

</details>

### [呼和浩特市残疾人保障条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a)

索引公布日 2009-11-27，施行日 2010-03-01。

> 第十八条　企业、非全额拨款的事业单位、民办非企业单位的残疾人就业保障金由地税部门依法征收，交财政专户存储，专款专用，并接受同级财政、审计部门监督检查。
> 未足额缴纳或者未经批准逾期不缴纳残疾人就业保障金的，由征收部门责令限期缴纳；逾期仍不缴纳的，从欠缴之日起按日加收千分之五的滞纳金。滞纳金的加收不得超过应缴纳的残疾人就业保障金。

[第 18 条 · 第二款 · 查看 Lean 形式化](呼和浩特市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。未足额缴纳或未经批准逾期不缴纳，且责令限期后仍未缴纳的，模型以千分之一货币单位计算滞纳金，上限为应缴保障金 -/
def lateFeeMilli (due arrears days : Nat)
    (underpaid overdue approved unpaidAfterOrder : Bool) : Nat :=
  if (underpaid || (overdue && !approved)) && unpaidAfterOrder then
    min (due * 1000) (arrears * days * 5)
  else 0

theorem lateFeeCapped (due arrears days : Nat)
    (underpaid overdue approved unpaidAfterOrder : Bool) :
    lateFeeMilli due arrears days underpaid overdue approved unpaidAfterOrder ≤ due * 1000 := by
  unfold lateFeeMilli
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

example : lateFeeMilli 100 80 2 true false false true = 800 := by decide
example : lateFeeMilli 100 100 201 false true false true = 100000 := by decide
example : lateFeeMilli 100 100 201 false true true true = 0 := by decide
example : lateFeeMilli 100 80 2 true false false false = 0 := by decide
```

</details>

> 第二十一条　市和旗县区人民政府应当制定、完善有关政策，扶持兴办福利企业，对增加安置残疾人就业的福利企业给予一次性补贴；对扩大再生产的福利企业，给予贷款利息补贴；给福利企业的残疾职工办理意外伤害保险；对缴纳基本养老保险费的贫困残疾人个体工商户给予适当补贴。

[第 21 条 · 福利企业补贴 · 查看 Lean 形式化](呼和浩特市残疾人保障条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 福利企业补贴。福利企业增加安置残疾人就业和扩大再生产分别触发一次性补贴和贷款利息补贴 -/
def enterpriseSubsidies (welfare addedPlacements expanded : Bool) : Bool × Bool :=
  (welfare && addedPlacements, welfare && expanded)

theorem bothSubsidies (welfare addedPlacements expanded : Bool) :
    enterpriseSubsidies welfare addedPlacements expanded = (true, true) ↔
      welfare = true ∧ addedPlacements = true ∧ expanded = true := by
  cases welfare <;> cases addedPlacements <;> cases expanded <;> decide

example : enterpriseSubsidies true true true = (true, true) := by decide
example : enterpriseSubsidies true true false = (true, false) := by decide
example : enterpriseSubsidies false true true = (false, false) := by decide
```

</details>

> 第二十三条　政府采购在同等条件下，优先购买残疾人集中就业单位的产品和服务。

[第 23 条 · 政府采购优先适用条件 · 查看 Lean 形式化](呼和浩特市残疾人保障条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府采购优先适用条件。同等条件下政府采购优先购买残疾人集中就业单位产品服务。 -/
def disabilityEmploymentProcurementPreference (governmentProcurement equalConditions producerIsConcentratedDisabilityEmploymentUnit coveredProductsOrServices : Bool) : Bool :=
  governmentProcurement && equalConditions && producerIsConcentratedDisabilityEmploymentUnit && coveredProductsOrServices

theorem disabilityEmploymentProcurementPreferenceIff (governmentProcurement equalConditions producerIsConcentratedDisabilityEmploymentUnit coveredProductsOrServices : Bool) :
    disabilityEmploymentProcurementPreference governmentProcurement equalConditions producerIsConcentratedDisabilityEmploymentUnit coveredProductsOrServices = true ↔ governmentProcurement = true ∧ equalConditions = true ∧ producerIsConcentratedDisabilityEmploymentUnit = true ∧ coveredProductsOrServices = true := by
  simp [disabilityEmploymentProcurementPreference, Bool.and_eq_true, and_assoc]

example : disabilityEmploymentProcurementPreference true true true true = true := by decide
example : disabilityEmploymentProcurementPreference false true true true = false := by decide
example : disabilityEmploymentProcurementPreference true false true true = false := by decide
example : disabilityEmploymentProcurementPreference true true false true = false := by decide
example : disabilityEmploymentProcurementPreference true true true false = false := by decide
```

</details>

> 第二十四条　市和旗县区公共图书馆、图书阅览室设立盲文读物、盲人有声读物图书室，并采取多种方式为盲人阅读提供方便。

[第 24 条 · 公共图书服务无障碍 · 查看 Lean 形式化](呼和浩特市残疾人保障条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共图书服务无障碍。市旗县区公共图书馆或阅览室须设置盲文和有声读物图书室并提供阅读便利。 -/
def accessiblePublicLibrary (cityOrCountyPublicLibraryOrReadingRoom brailleMaterials audioMaterials variedReadingAssistance : Bool) : Bool :=
  !(cityOrCountyPublicLibraryOrReadingRoom) || (brailleMaterials && audioMaterials && variedReadingAssistance)
theorem accessiblePublicLibraryRequired (brailleMaterials audioMaterials variedReadingAssistance : Bool) :
    accessiblePublicLibrary true brailleMaterials audioMaterials variedReadingAssistance = true ↔ brailleMaterials = true ∧ audioMaterials = true ∧ variedReadingAssistance = true := by
  simp [accessiblePublicLibrary, Bool.and_eq_true, and_assoc]
example : accessiblePublicLibrary true true true true = true := by decide
example : accessiblePublicLibrary true false true true = false := by decide
```

</details>

### [呼和浩特市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6)

索引公布日 2025-06-09，施行日 2025-06-20。

> 第二十一条　实行土葬的地区，应当加强管理，积极创造条件，有计划有步骤地推行火葬。
> 土葬区内的人员自愿火葬的，他人不得干涉，所在地旗县区人民政府民政部门应当提供便利。

[第 21 条 · 土葬区自愿火葬的民政便利义务 · 查看 Lean 形式化](呼和浩特市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土葬区自愿火葬的民政便利义务。土葬区人员自愿火葬时，所在地旗县区民政部门负有提供便利的义务。 -/
def CivilAffairsFacilitationRequired
    (inBurialDistrict voluntary localCivilAffairs : Bool) : Prop :=
  inBurialDistrict = true ∧ voluntary = true ∧ localCivilAffairs = true

theorem localCivilAffairsMustFacilitate {district voluntary localDepartment : Bool}
    (hd : district = true) (hv : voluntary = true) (hl : localDepartment = true) :
    CivilAffairsFacilitationRequired district voluntary localDepartment :=
  ⟨hd, hv, hl⟩

example : CivilAffairsFacilitationRequired true true true := by
  unfold CivilAffairsFacilitationRequired
  decide
example : ¬ CivilAffairsFacilitationRequired true false true := by
  unfold CivilAffairsFacilitationRequired
  decide
```

</details>

> 第四十三条　经营性公墓、骨灰堂应当按不低于年度营业额的百分之三提取应急维护保障金，实行专账管理。
> 应急维护保障金应当用于墓地饱和后的应急维护，在民政部门监督下专款专用，不得挪作他用。

[第 43 条 · 经营性殡葬设施保障金的民政监督 · 查看 Lean 形式化](呼和浩特市殡葬管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性殡葬设施保障金的民政监督。经营性公墓与骨灰堂按不低于年度营业额百分之三提取保障金并专账管理，资金在民政部门监督下用于墓地饱和后的应急维护。 -/
def MaintenanceFundCompliant (turnover reserve : Nat)
    (separateAccount dedicatedPostSaturationMaintenance civilAffairsSupervision : Bool) : Prop :=
  3 * turnover ≤ 100 * reserve ∧ separateAccount = true ∧
    dedicatedPostSaturationMaintenance = true ∧ civilAffairsSupervision = true

theorem fundBelowMinimumFails {turnover reserve : Nat}
    {account maintenance supervision : Bool} (shortfall : 100 * reserve < 3 * turnover) :
    ¬ MaintenanceFundCompliant turnover reserve account maintenance supervision := by
  intro compliant
  exact Nat.not_lt_of_ge compliant.1 shortfall

example : MaintenanceFundCompliant 100 3 true true true := by
  unfold MaintenanceFundCompliant
  decide
example : ¬ MaintenanceFundCompliant 100 2 true true true := by
  unfold MaintenanceFundCompliant
  decide
example : ¬ MaintenanceFundCompliant 100 3 true true false := by
  unfold MaintenanceFundCompliant
  decide
```

</details>

### [呼和浩特市气象条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0)

索引公布日 2025-08-07，施行日 2025-08-07。

> 第十五条　广播、电视、报纸、网络等媒体和电信运营企业刊登、播发的气象预报和灾害性天气警报，必须是旗县级以上气象主管机构所属气象台站直接提供的适时气象信息，并标明发布时间和气象台站名称，且按照规定，及时、准确、无偿向用户发送或者刊登适时灾害性天气预报和气象灾害预警信号等信息。

[第 15 条 · 气象信息刊播 · 查看 Lean 形式化](呼和浩特市气象条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象信息刊播。媒体和电信运营企业刊播预警信息须核对来源、时效和署名，并按规定履行用户发布义务 -/
def weatherPublicationCompliant (qualifiedStation direct current timeMarked stationMarked
    alertsSentOnTime alertsAccurate alertsFree alertsPerRules : Bool) : Bool :=
  qualifiedStation && direct && current && timeMarked && stationMarked &&
    alertsSentOnTime && alertsAccurate && alertsFree && alertsPerRules

theorem indirectForecastFails (qualifiedStation current timeMarked stationMarked
    alertsSentOnTime alertsAccurate alertsFree alertsPerRules : Bool) :
    weatherPublicationCompliant qualifiedStation false current timeMarked stationMarked
      alertsSentOnTime alertsAccurate alertsFree alertsPerRules = false := by
  simp [weatherPublicationCompliant]

example : weatherPublicationCompliant true true true true true true true true true = true := rfl
example : weatherPublicationCompliant true true true true false true true true true = false := rfl
```

</details>

> 第十六条　机场、客运车站、地铁、旅游景区等公共场所和高速公路、城市主干道的运营单位或者管理单位，应当在收到气象主管机构所属气象台站提供的灾害性天气警报或者气象灾害预警信号后，及时向公众提示，并根据预报预警变化情况及时更新。

[第 16 条 · 公共场所与道路预警提示 · 查看 Lean 形式化](呼和浩特市气象条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所与道路预警提示。运营或管理单位收到所属气象台站提供的警报或预警信号后及时提示，预报预警变化时及时更新 -/
def publicAlertCompliant (coveredOperator stationWarning stationSignal changed timelyNotice timelyUpdate :
    Bool) : Bool :=
  !(coveredOperator && (stationWarning || stationSignal)) ||
    (timelyNotice && (!changed || timelyUpdate))

theorem changedAlertRequiresUpdate (warning signal : Bool)
    (received : (warning || signal) = true) :
    publicAlertCompliant true warning signal true true false = false := by
  simp [publicAlertCompliant, received]

example : publicAlertCompliant true false true true true true = true := rfl
example : publicAlertCompliant true true false true true false = false := rfl
```

</details>

### [呼和浩特市水土保持条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第三条　水土保持工作坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持政府组织、公众参与、分区防治、分类指导、分级负责、多措并举、强化责任、加强监管的原则。

[第 3 条 · 水土保持原则 · 查看 Lean 形式化](呼和浩特市水土保持条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持原则。工作遵循条文规定的领导、主线与八方面治理原则。 -/
def soilConservationGovernance (partyLeadership nationalCommunityAwareness governmentOrganization publicParticipation zonalPrevention classifiedGuidance tieredResponsibility multipleMeasures strengthenedAccountability strongerOversight : Bool) : Bool :=
  partyLeadership && nationalCommunityAwareness && governmentOrganization && publicParticipation && zonalPrevention && classifiedGuidance && tieredResponsibility && multipleMeasures && strengthenedAccountability && strongerOversight

theorem soilConservationGovernanceIff (partyLeadership nationalCommunityAwareness governmentOrganization publicParticipation zonalPrevention classifiedGuidance tieredResponsibility multipleMeasures strengthenedAccountability strongerOversight : Bool) :
    soilConservationGovernance partyLeadership nationalCommunityAwareness governmentOrganization publicParticipation zonalPrevention classifiedGuidance tieredResponsibility multipleMeasures strengthenedAccountability strongerOversight = true ↔ partyLeadership = true ∧ nationalCommunityAwareness = true ∧ governmentOrganization = true ∧ publicParticipation = true ∧ zonalPrevention = true ∧ classifiedGuidance = true ∧ tieredResponsibility = true ∧ multipleMeasures = true ∧ strengthenedAccountability = true ∧ strongerOversight = true := by
  simp [soilConservationGovernance, Bool.and_eq_true, and_assoc]

example : soilConservationGovernance true true true true true true true true true true = true := by decide
example : soilConservationGovernance false true true true true true true true true true = false := by decide
example : soilConservationGovernance true false true true true true true true true true = false := by decide
example : soilConservationGovernance true true false true true true true true true true = false := by decide
example : soilConservationGovernance true true true false true true true true true true = false := by decide
example : soilConservationGovernance true true true true false true true true true true = false := by decide
example : soilConservationGovernance true true true true true false true true true true = false := by decide
example : soilConservationGovernance true true true true true true false true true true = false := by decide
example : soilConservationGovernance true true true true true true true false true true = false := by decide
example : soilConservationGovernance true true true true true true true true false true = false := by decide
example : soilConservationGovernance true true true true true true true true true false = false := by decide
```

</details>

> 第十五条　依法应当编制水土保持方案的建设单位应当按照批准的水土保持方案有关内容进行施工，实施水土保持方案的资金应当专项用于预防和治理水土流失。

[第 15 条 · 施工方案与专款用途 · 查看 Lean 形式化](呼和浩特市水土保持条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工方案与专款用途。依法应编制方案的建设单位按批准方案施工，方案资金专项用于预防和治理水土流失。 -/
def soilPlanCompliance (planRequired buildsToApprovedPlan fundsOnlyForErosionControl : Bool) : Bool :=
  !planRequired || (buildsToApprovedPlan && fundsOnlyForErosionControl)
theorem soilPlanAndEarmarkedFunds (buildsToApprovedPlan fundsOnlyForErosionControl : Bool) :
    soilPlanCompliance true buildsToApprovedPlan fundsOnlyForErosionControl = true ↔
    buildsToApprovedPlan = true ∧ fundsOnlyForErosionControl = true := by
  simp [soilPlanCompliance, Bool.and_eq_true]
example : soilPlanCompliance true true true = true := by decide
example : soilPlanCompliance true true false = false := by decide
```

</details>

> 第二十一条　市、旗县区人民政府根据水土保持规划确定的治理目标和任务，有计划地在水土流失重点预防区和重点治理区开展水土保持重点工程建设，组织有关部门和单位对水土流失进行综合治理，在人力、财力、物力上给予重点扶持。
> 黄土丘陵沟壑区以小流域为单元，开展坡耕地整治，采取合理配置水土保持林草和沟道工程措施；
> 土石山区实施封育保护、退耕还林还草、水源保护、裸岩裸地治理工程，严格控制开山采石，采取山、水、田、林、路综合治理措施；
> 平原区采取营造水土保持林、平整土地、构筑农田林网及建设河堤、渠坡生物和工程护坡等措施；
> 沙化区采取布设植物沙障、营造防风固沙林等措施。

[第 21 条 · 水土保持重点工程建设 · 查看 Lean 形式化](呼和浩特市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持重点工程建设。市、旗县区人民政府依照水土保持规划确定的治理目标和任务，有计划地在重点预防区和重点治理区开展重点工程建设。 -/
inductive ConservationArea where
  | priorityPrevention | priorityTreatment | other

def plannedPriorityWorks (area : ConservationArea) (followsPlan scheduled : Bool) : Bool :=
  followsPlan && scheduled && (match area with
    | .priorityPrevention | .priorityTreatment => true
    | .other => false)

theorem priorityWorksArea (area : ConservationArea) :
    plannedPriorityWorks area true true = true ↔
      area = .priorityPrevention ∨ area = .priorityTreatment := by
  cases area <;> simp [plannedPriorityWorks]

example : plannedPriorityWorks .priorityPrevention true true = true := rfl
example : plannedPriorityWorks .priorityTreatment true true = true := rfl
example : plannedPriorityWorks .other true true = false := rfl
example : plannedPriorityWorks .priorityTreatment false true = false := rfl
```

</details>

> 第二十八条　违反本条例规定的行为，《中华人民共和国水土保持法》《中华人民共和国黄河保护法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 28 条 · 已有具体处罚规定时的适用规则 · 查看 Lean 形式化](呼和浩特市水土保持条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有具体处罚规定时的适用规则。对违反本条例的行为，有关法律、法规已经作出具体处罚规定的，从其规定。 -/
def followsExistingPenalty (ordinanceViolation specificApplicablePenalty : Bool) : Bool :=
  ordinanceViolation && specificApplicablePenalty

theorem existingPenaltyRequiresBothConditions (ordinanceViolation specificApplicablePenalty : Bool)
    (applicable : followsExistingPenalty ordinanceViolation specificApplicablePenalty = true) :
    ordinanceViolation = true ∧ specificApplicablePenalty = true := by
  simpa [followsExistingPenalty] using applicable

example : followsExistingPenalty true true = true := rfl
example : followsExistingPenalty true false = false := rfl
example : followsExistingPenalty false true = false := rfl
```

</details>

### [呼和浩特市水资源管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd)

索引公布日 2025-10-11，施行日 2025-11-01。

> 第三十二条　单位或者个人直接从河流、湖泊或者地下取用水资源的，除本条例第三十三条规定的情形外，应当向水行政主管部门或者流域管理机构申请领取取水许可证，并依法缴纳水资源税。

[第 32 条 · 直接取水的许可和税收 · 查看 Lean 形式化](呼和浩特市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接取水的许可和税收。单位或个人直接自列明水源取水且不属于第三十三条例外时，同时承担申请许可和依法缴税的义务 -/
inductive WaterSource where
  | river | lake | groundwater | other

def listedWaterSource : WaterSource → Bool
  | .river | .lake | .groundwater => true
  | .other => false

def directWithdrawalDuties (source : WaterSource) (direct exempt : Bool) : Prop :=
  listedWaterSource source = true ∧ direct = true ∧ exempt = false

theorem directWithdrawalDuties_iff (source : WaterSource) (direct exempt : Bool) :
    directWithdrawalDuties source direct exempt ↔
      (source = .river ∨ source = .lake ∨ source = .groundwater) ∧
        direct = true ∧ exempt = false := by
  cases source <;> simp [directWithdrawalDuties, listedWaterSource]

example : directWithdrawalDuties .river true false := by
  simp [directWithdrawalDuties, listedWaterSource]
example : ¬ directWithdrawalDuties .lake true true := by
  simp [directWithdrawalDuties, listedWaterSource]
```

</details>

> 第三十三条　下列情形不需要申请领取取水许可证：
> （一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；
> （二）家庭生活和零星散养、圈养畜禽饮用年取水1000立方米以下的；
> （三）为保障地下工程施工安全和生产安全必须进行临时应急取（排）水的；
> （四）为消除对公共安全或者公共利益的危害临时应急取水的；
> （五）为农业抗旱和维护生态与环境必须临时应急取水的；
> （六）法律、法规规定的其他情形。
> 前款第三项、第四项规定的取水，应当及时报水行政主管部门备案；第五项规定的取水，应当经水行政主管部门同意。

[第 33 条 · 第一款第二项 · 查看 Lean 形式化](呼和浩特市水资源管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二项。家庭生活和零星散养、圈养畜禽饮用年取水1000立方米以下免申请许可 -/
def domesticWithdrawalExemption (qualifyingUse : Bool) (annualCubicMeters : Nat) : Bool :=
  qualifyingUse && decide (annualCubicMeters ≤ 1000)

theorem domesticWithdrawalExemption_iff (qualifyingUse : Bool) (annualCubicMeters : Nat) :
    domesticWithdrawalExemption qualifyingUse annualCubicMeters = true ↔
      qualifyingUse = true ∧ annualCubicMeters ≤ 1000 := by
  simp [domesticWithdrawalExemption]

example : domesticWithdrawalExemption true 1000 = true := by decide
example : domesticWithdrawalExemption true 1001 = false := by decide
example : domesticWithdrawalExemption false 999 = false := by decide
```

</details>

### [呼和浩特市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17)

索引公布日 2024-08-01，施行日 2024-09-01。

> 第二十四条　禁止对海绵城市设施实施下列危害行为：
> （一）向海绵城市设施倾倒垃圾、渣土、施工泥浆、粪便等易堵塞物；
> （二）向海绵城市设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
> （三）向海绵城市设施倾倒融雪剂或者含融雪剂的冰雪；
> （四）其他危害海绵城市设施安全的行为。

[第 24 条 · 海绵城市设施危害行为 · 查看 Lean 形式化](呼和浩特市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市设施危害行为。倾倒易堵塞物或者融雪剂类物质即命中相应的禁止情形。 -/
def article24DumpingProhibited (intoFacility clogging deicer saltedSnow : Bool) : Bool :=
  intoFacility && (clogging || deicer || saltedSnow)

theorem saltedSnowDumpingProhibited (clogging deicer : Bool) :
    article24DumpingProhibited true clogging deicer true = true := by
  cases clogging <;> cases deicer <;> decide

example : article24DumpingProhibited true true false false = true := by decide
example : article24DumpingProhibited false false true false = false := by decide
```

</details>

### [呼和浩特市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c)

索引公布日 2026-06-04，施行日 2026-08-15。

> 第二条　本市行政区域内湿地的保护、利用、修复及相关管理活动，适用本条例。
> 本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。

[第 2 条 · 第二条第二款 · 查看 Lean 形式化](呼和浩特市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条第二款。区分显著生态功能、积水类型以及水田和人工养殖水域、滩涂等除外情形 -/
inductive WetlandSurface where
  | waterloggedLand | waters | tidalFlat | paddy | other
  deriving DecidableEq

def isWetland (surface : WetlandSurface)
    (significantEcology artificial usedForAquaculture perennial seasonal : Bool) : Bool :=
  let isWaterArea := match surface with
    | .waters | .tidalFlat => true
    | _ => false
  let isWetGround := surface == .waterloggedLand || isWaterArea
  significantEcology && (perennial || seasonal) && isWetGround &&
    !(artificial && isWaterArea && usedForAquaculture)

theorem artificialAquacultureWaterExcluded :
    isWetland .waters true true true true false = false := by decide

example : isWetland .waters true true false false true = true := by decide
example : isWetland .paddy true true false true true = false := by decide
```

</details>

> 第八条　湿地实行分级管理和名录制度。按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地。本市范围内一般湿地分为市级湿地和其他一般湿地。
> 国家重要湿地、自治区级重要湿地名录的确定和调整，依照国家、自治区有关规定执行。
> 市级湿地和其他一般湿地名录的确定及调整，分别由市、旗县区人民政府林业草原主管部门会同有关部门提出，经本级人民政府批准后发布，并报自治区人民政府林业草原主管部门备案。

[第 8 条 · 第八条第三款 · 查看 Lean 形式化](呼和浩特市湿地保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第三款。区分市级湿地与其他一般湿地名录的提出机关及本级批准，并核验发布及备案 -/
inductive GeneralWetlandList where
  | municipal | other

def generalListProcedureComplete (kind : GeneralWetlandList)
    (cityDepartmentProposed countyDepartmentProposed jointlyProposed
     cityApproved countyApproved releasedAfterApproval regionalFiled : Bool) : Bool :=
  let proposed := match kind with
    | .municipal => cityDepartmentProposed
    | .other => countyDepartmentProposed
  let approved := match kind with
    | .municipal => cityApproved
    | .other => countyApproved
  proposed && jointlyProposed && approved && releasedAfterApproval && regionalFiled

theorem countyApprovalRequired :
    generalListProcedureComplete .other true true true true false true true = false := by
  decide

example : generalListProcedureComplete .other false true true false true true true = true := by decide
example : generalListProcedureComplete .municipal true false true true false true false = false := by decide
```

</details>

### [呼和浩特市烟花爆竹安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6)

索引公布日 2026-08-03，施行日 2026-09-01。

> 第一条　为了加强烟花爆竹安全管理，预防爆炸、火灾等事故发生，防治环境污染，保障公共安全和人身、财产安全，营造文明、和谐、健康的社会风尚，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的环境与社会风尚 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的环境与社会风尚。防治环境污染及营造文明和谐健康的社会风尚均列入目的 -/
def art1CivicPurposes (pollutionPrevention civicCulture : Bool) : Bool :=
  pollutionPrevention && civicCulture

theorem art1NeedsSocialPurpose (pollutionPrevention : Bool) :
    art1CivicPurposes pollutionPrevention false = false := by
  cases pollutionPrevention <;> decide

example : art1CivicPurposes true true = true := by decide
example : art1CivicPurposes false true = false := by decide
```

</details>

> 第三条　烟花爆竹安全管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持安全第一、预防为主、综合治理，政府主导、属地管理、部门联动，企业主责、公众参与、社会共治的原则。

[第 3 条 · 安全管理原则 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全管理原则。条文规定领导、工作主线、风险治理和政府、部门、企业、公众的治理安排。 -/
def fireworksGovernance (partyLeadership nationalCommunityAwareness safetyFirst preventionFirst comprehensiveGovernance governmentLeadership territorialManagement agencyCoordination enterprisePrimaryResponsibility publicParticipation socialCoGovernance : Bool) : Bool :=
  partyLeadership && nationalCommunityAwareness && safetyFirst && preventionFirst && comprehensiveGovernance && governmentLeadership && territorialManagement && agencyCoordination && enterprisePrimaryResponsibility && publicParticipation && socialCoGovernance

theorem fireworksGovernanceIff (partyLeadership nationalCommunityAwareness safetyFirst preventionFirst comprehensiveGovernance governmentLeadership territorialManagement agencyCoordination enterprisePrimaryResponsibility publicParticipation socialCoGovernance : Bool) :
    fireworksGovernance partyLeadership nationalCommunityAwareness safetyFirst preventionFirst comprehensiveGovernance governmentLeadership territorialManagement agencyCoordination enterprisePrimaryResponsibility publicParticipation socialCoGovernance = true ↔ partyLeadership = true ∧ nationalCommunityAwareness = true ∧ safetyFirst = true ∧ preventionFirst = true ∧ comprehensiveGovernance = true ∧ governmentLeadership = true ∧ territorialManagement = true ∧ agencyCoordination = true ∧ enterprisePrimaryResponsibility = true ∧ publicParticipation = true ∧ socialCoGovernance = true := by
  simp [fireworksGovernance, Bool.and_eq_true, and_assoc]

example : fireworksGovernance true true true true true true true true true true true = true := by decide
example : fireworksGovernance false true true true true true true true true true true = false := by decide
example : fireworksGovernance true false true true true true true true true true true = false := by decide
example : fireworksGovernance true true false true true true true true true true true = false := by decide
example : fireworksGovernance true true true false true true true true true true true = false := by decide
example : fireworksGovernance true true true true false true true true true true true = false := by decide
example : fireworksGovernance true true true true true false true true true true true = false := by decide
example : fireworksGovernance true true true true true true false true true true true = false := by decide
example : fireworksGovernance true true true true true true true false true true true = false := by decide
example : fireworksGovernance true true true true true true true true false true true = false := by decide
example : fireworksGovernance true true true true true true true true true false true = false := by decide
example : fireworksGovernance true true true true true true true true true true false = false := by decide
```

</details>

> 第四条　市、旗县区人民政府应当加强对烟花爆竹安全管理工作的领导，建立健全协调机制，所需经费列入本级财政预算。

[第 4 条 · 本级财政预算 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级财政预算。所需经费应列入本级财政预算 -/
def art4BudgetCovers (required appropriatedAtSameLevel : Nat) : Bool :=
  decide (required ≤ appropriatedAtSameLevel)

theorem art4BudgetShortfall (required appropriatedAtSameLevel : Nat)
    (shortfall : appropriatedAtSameLevel < required) :
    art4BudgetCovers required appropriatedAtSameLevel = false := by
  exact decide_eq_false (Nat.not_le_of_lt shortfall)

example : art4BudgetCovers 10 10 = true := by decide
example : art4BudgetCovers 10 9 = false := by decide
```

</details>

> 第七条　任何单位和个人有权对违法生产、经营、运输、储存、燃放烟花爆竹的行为进行举报，有关机关接到举报后应当及时处理并向举报人反馈，对举报人的信息应当予以保密。

[第 7 条 · 机关接报后的程序 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关接报后的程序。机关接到举报后及时处理、向举报人反馈并保护举报人信息 -/
def art7ReportResponse (received timely feedback confidential : Bool) : Bool :=
  !received || (timely && feedback && confidential)

theorem art7FeedbackRequired (timely confidential : Bool) :
    art7ReportResponse true timely false confidential = false := by
  cases timely <;> cases confidential <;> decide

example : art7ReportResponse true true true true = true := by decide
example : art7ReportResponse true true true false = false := by decide
```

</details>

> 第九条　禁止任何单位和个人在本市行政区域内非法生产烟花爆竹。

[第 9 条 · 非法生产禁止范围 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非法生产禁止范围。本市内任何单位或个人均不得非法生产烟花爆竹。 -/
def fireworksManufactureBanned (insideCity unlawfulManufacture : Bool) : Bool :=
  insideCity && unlawfulManufacture
theorem unlawfulFireworksManufactureBan (insideCity unlawfulManufacture : Bool) :
    fireworksManufactureBanned insideCity unlawfulManufacture = true ↔
    insideCity = true ∧ unlawfulManufacture = true := by simp [fireworksManufactureBanned, Bool.and_eq_true]
example : fireworksManufactureBanned true true = true := by decide
example : fireworksManufactureBanned false true = false := by decide
```

</details>

> 第十八条　禁止携带烟花爆竹搭乘公共交通工具。
> 禁止托运、邮寄、快递烟花爆竹或者在托运、邮寄、快递的行李、包裹和邮件中夹带烟花爆竹。

[第 18 条 · 交通和托寄禁止 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通和托寄禁止。禁止携带烟花爆竹乘公共交通，禁止托运、邮寄、快递或在相关行李、包裹、邮件中夹带。 -/
inductive TransportMode where
  | carriedOnPublicTransport | consign | mail | express | includedInConsignedLuggage
  | includedInMail | includedInExpressParcel | other
  deriving DecidableEq
def fireworksCarriageBanned (containsFireworks : Bool) (mode : TransportMode) : Bool :=
  containsFireworks && (mode != .other)
theorem fireworksCarriageBanIff (containsFireworks : Bool) (mode : TransportMode) :
    fireworksCarriageBanned containsFireworks mode = true ↔ containsFireworks = true ∧ mode ≠ .other := by
  cases containsFireworks <;> cases mode <;> decide
example : fireworksCarriageBanned true .includedInMail = true := by decide
example : fireworksCarriageBanned false .mail = false := by decide
```

</details>

> 第十九条　下列地点禁止燃放烟花爆竹：
> （一）文物保护单位、博物馆、档案馆安全保护区内；
> （二）车站、码头、机场、轨道交通等交通枢纽以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、销售、储存单位以及周边距离100米范围内；
> （四）大型能源动力设施，水利设施，水、电、燃气、热力供应设施以及输变电设施安全保护区内；
> （五）医疗机构、幼儿园、中小学校、敬老院；
> （六）军事禁区、军事设施保护区；
> （七）山林、草原、苗圃等重点防火区；
> （八）隧道、立交桥、过街天桥、地下管道、地下行人道、防空洞、竖井；
> （九）建筑物内、屋顶、阳台、窗台、楼道等场所；
> （十）市、旗县区人民政府规定的禁止燃放烟花爆竹的其他地点。
> 前款规定禁止燃放烟花爆竹的地点，由有关单位设置明显的禁止燃放警示标志，并负责管理。

[第 19 条 · 禁放地点和管理义务 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放地点和管理义务。模型按原文分类核对禁放地点；有关单位设置明显禁放警示标志并负责管理。 -/
inductive DischargeSite where
  | heritageMuseumOrArchiveProtectedArea | transportHubOrRailProtectedArea
  | flammableOrExplosiveGoodsOperator | aroundFlammableOrExplosiveGoodsOperator (metres : Nat)
  | infrastructureProtectedArea | healthSchoolChildcareOrEldercare
  | militaryProhibitedOrProtectedArea | keyFirePreventionArea | listedTransitStructure
  | buildingRoofBalconyWindowsillOrCorridor | governmentDesignated | other

def fireworksDischargeBanned : DischargeSite → Bool
  | .aroundFlammableOrExplosiveGoodsOperator metres => decide (metres ≤ 100)
  | .other => false
  | _ => true

def fireworksSiteManagement (site : DischargeSite) (conspicuousSign managed : Bool) : Bool :=
  !fireworksDischargeBanned site || (conspicuousSign && managed)

theorem fireworksRadiusBoundary (metres : Nat) :
    fireworksDischargeBanned (.aroundFlammableOrExplosiveGoodsOperator metres) = true ↔ metres ≤ 100 := by
  simp [fireworksDischargeBanned]

example : fireworksDischargeBanned (.aroundFlammableOrExplosiveGoodsOperator 100) = true := by decide
example : fireworksDischargeBanned (.aroundFlammableOrExplosiveGoodsOperator 101) = false := by decide
example : fireworksSiteManagement .governmentDesignated true false = false := by decide
```

</details>

> 第二十条　市、旗县区人民政府可以根据实际情况确定禁止燃放烟花爆竹的时段和区域，并可以根据本行政区域的实际情况予以调整。
> 土默特左旗、托克托县、和林格尔县、清水河县、武川县禁止燃放的时段和区域由旗县人民政府确定，并及时向市人民政府报告。
> 新城区、回民区、玉泉区、赛罕区禁止燃放的时段和区域可以由市人民政府确定。重大庆典活动或者春节等传统节日期间，经市人民政府确定，可以在指定的时段和区域内燃放烟花爆竹。
> 确定和调整禁止燃放时段和区域应当向社会公布。

[第 20 条 · 末款的向社会公布义务 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款的向社会公布义务。确定或调整相关安排均须向社会公布 -/
def art20PublicationSatisfied (determined adjusted published : Bool) : Bool :=
  !(determined || adjusted) || published

theorem art20AdjustmentRequiresPublication (determined : Bool) :
    art20PublicationSatisfied determined true false = false := by
  cases determined <;> decide

example : art20PublicationSatisfied true false true = true := by decide
example : art20PublicationSatisfied true false false = false := by decide
```

</details>

> 第二十五条　鼓励村（居）民委员会和业主委员会依法将燃放烟花爆竹的相关内容纳入村规民约、居民公约、管理规约，倡导不燃放、少燃放或者指定地点燃放，劝阻违法燃放行为，引导村民、居民、业主依法、安全、文明燃放烟花爆竹。

[第 25 条 · 基层自治倡导 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层自治倡导。鼓励有关委员会依法纳入自治规约，倡导少放、不放或定点燃放，劝阻违法并引导合法、安全、文明燃放。 -/
def fireworksLocalGovernance (eligibleCommittee lawfulInclusionInLocalRules advocatesReducedOrDesignatedUse discouragesUnlawfulUse promotesLawfulSafeCivilUse : Bool) : Bool :=
  eligibleCommittee && lawfulInclusionInLocalRules && advocatesReducedOrDesignatedUse && discouragesUnlawfulUse && promotesLawfulSafeCivilUse

theorem fireworksLocalGovernanceIff (eligibleCommittee lawfulInclusionInLocalRules advocatesReducedOrDesignatedUse discouragesUnlawfulUse promotesLawfulSafeCivilUse : Bool) :
    fireworksLocalGovernance eligibleCommittee lawfulInclusionInLocalRules advocatesReducedOrDesignatedUse discouragesUnlawfulUse promotesLawfulSafeCivilUse = true ↔ eligibleCommittee = true ∧ lawfulInclusionInLocalRules = true ∧ advocatesReducedOrDesignatedUse = true ∧ discouragesUnlawfulUse = true ∧ promotesLawfulSafeCivilUse = true := by
  simp [fireworksLocalGovernance, Bool.and_eq_true, and_assoc]

example : fireworksLocalGovernance true true true true true = true := by decide
example : fireworksLocalGovernance false true true true true = false := by decide
example : fireworksLocalGovernance true false true true true = false := by decide
example : fireworksLocalGovernance true true false true true = false := by decide
example : fireworksLocalGovernance true true true false true = false := by decide
example : fireworksLocalGovernance true true true true false = false := by decide
```

</details>

> 第二十七条　违反本条例规定的行为，《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 27 条 · 具体处罚优先适用 · 查看 Lean 形式化](呼和浩特市烟花爆竹安全管理条例.lean#L199)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体处罚优先适用。已有相关法律法规具体处罚规定的，从其规定。 -/
def followsExistingFireworksPenalty (localViolation environmentalCode safetyRegulation otherLaw : Bool) : Bool :=
  localViolation && (environmentalCode || safetyRegulation || otherLaw)
theorem fireworksPenaltyReferenceIff (localViolation environmentalCode safetyRegulation otherLaw : Bool) :
    followsExistingFireworksPenalty localViolation environmentalCode safetyRegulation otherLaw = true ↔
    localViolation = true ∧ (environmentalCode = true ∨ safetyRegulation = true ∨ otherLaw = true) := by
  simp [followsExistingFireworksPenalty, Bool.and_eq_true, Bool.or_eq_true, or_assoc]
example : followsExistingFireworksPenalty true false true false = true := by decide
example : followsExistingFireworksPenalty true false false false = false := by decide
```

</details>

### [呼和浩特市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35)

索引公布日 2023-12-13，施行日 2023-12-13。

> 第十九条　取得《燃气经营许可证》的燃气经营者增设或者取消加气站、瓶装供应站、气化站等各类供应站（点），应当依法向发证机关申请变更许可范围，增设站（点）未申请变更许可范围的，按无证经营查处。

[第 19 条 · 持证经营者变更许可范围的申请义务与增设未申请的处理 · 查看 Lean 形式化](呼和浩特市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持证经营者变更许可范围的申请义务与增设未申请的处理。已有经营许可证时，增设或取消供应站点均须申请变更。条文仅就增设且未申请的情形规定按无证经营查处。 -/
inductive StationChange where
  | addition | removal | unchanged

def mustApplyForScopeChange : StationChange → Bool
  | .addition | .removal => true
  | .unchanged => false

def listedUnlicensedEnforcement (change : StationChange) (applied : Bool) : Bool :=
  match change with
  | .addition => !applied
  | .removal | .unchanged => false

theorem licensedStationChangeRules (change : StationChange) (applied : Bool) :
    (mustApplyForScopeChange change = true ↔
      change = .addition ∨ change = .removal) ∧
    (listedUnlicensedEnforcement change applied = true ↔
      change = .addition ∧ applied = false) := by
  cases change <;> cases applied <;> simp [mustApplyForScopeChange, listedUnlicensedEnforcement]

example : mustApplyForScopeChange .removal = true := rfl
example : listedUnlicensedEnforcement .addition false = true := rfl
example : listedUnlicensedEnforcement .addition true = false := rfl
example : listedUnlicensedEnforcement .removal false = false := rfl
```

</details>

> 第三十七条　新建住宅小区必须设计和安装智能燃气计量表、安全自闭阀，费用列入工程造价支出，建设单位不得向业主另行收取费用。

[第 37 条 · 新建住宅小区列明设施的费用安排 · 查看 Lean 形式化](呼和浩特市燃气管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建住宅小区列明设施的费用安排。列明设施费用应列入工程造价支出，建设单位不得向业主另行收取该费用。 -/
def listedCostArrangementComplies (includedInProjectCost separatelyCharged : Bool) : Bool :=
  includedInProjectCost && !separatelyCharged

theorem newResidentialCostConditions (includedInProjectCost separatelyCharged : Bool) :
    listedCostArrangementComplies includedInProjectCost separatelyCharged = true ↔
      includedInProjectCost = true ∧ separatelyCharged = false := by
  cases includedInProjectCost <;> cases separatelyCharged <;> decide

example : listedCostArrangementComplies true false = true := rfl
example : listedCostArrangementComplies true true = false := rfl
example : listedCostArrangementComplies false false = false := rfl
```

</details>

### [呼和浩特市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189)

国家库快照版本 4028abcc612777930161282003126189。

> 第五条　 市和旗县区爱国卫生运动委员会(以下简称爱卫会)在同级人民政府的领导下,组织开展辖区内的爱国卫生工作。
> 呼和浩特经济技术开发区和呼和浩特金山高新技术产业开发区，负责所辖区域内的爱国卫生工作。

[第 5 条 · 行政组织职责 · 查看 Lean 形式化](呼和浩特市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政组织职责。市及旗县区爱卫会在同级政府领导下组织辖区工作，两开发区负责所辖区域工作。 -/
def committeeOrganizes (municipalOrCountyCommittee inJurisdiction underPeerGovernment : Bool) : Bool :=
  municipalOrCountyCommittee && inJurisdiction && underPeerGovernment

theorem municipal_organization_requires_local_scope_and_leadership
    (localArea leadership : Bool) (h : committeeOrganizes true localArea leadership = true) :
    localArea = true ∧ leadership = true := by
  cases localArea <;> cases leadership <;> simp_all [committeeOrganizes]

example : committeeOrganizes true true true = true := by decide
example : committeeOrganizes true false true = false := by decide
```

</details>

> 第十四条　 实行市容环境卫生责任区制度的区域，责任人应当包市容环境卫生、包绿化美化、包管理，严格落实“门前三包”责任。

[第 14 条 · 环境卫生责任区制度 · 查看 Lean 形式化](呼和浩特市爱国卫生工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生责任区制度。制度适用区域的责任人须履行市容环境卫生、绿化美化和管理三项责任。 -/
def fulfilsAreaDuties (covered sanitation landscaping management : Bool) : Bool :=
  !covered || (sanitation && landscaping && management)

theorem all_three_duties_apply_in_covered_area
    (sanitation landscaping management : Bool)
    (h : fulfilsAreaDuties true sanitation landscaping management = true) :
    sanitation = true ∧ landscaping = true ∧ management = true := by
  cases sanitation <;> cases landscaping <;> cases management <;>
    simp_all [fulfilsAreaDuties]

example : fulfilsAreaDuties true true true true = true := by decide
example : fulfilsAreaDuties true true false true = false := by decide
```

</details>

### [呼和浩特市生物制造产业创新发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98)

索引公布日 2026-09-21，施行日 2026-10-15。

> 第十二条　市、有关旗县区人民政府应当利用生物制造龙头企业集聚、创新体系健全、发酵产能领先等产业发展基础，发挥本地区位、气候、能源、算力、原料等方面的比较优势，建立科技、要素、场景、资本等一体化招商引资推进机制，遵循公平竞争、非歧视原则，加快重点项目引进。
> 支持各类主体举办生物制造领域全国性赛事，承办、参加国际国内产业技术论坛、博览会、创新发展大会等活动，提升呼和浩特生物制造产业影响力，吸引产业链上下游企业集聚落地。

[第 12 条 · 第一款招商引资的公平竞争和非歧视要求 · 查看 Lean 形式化](呼和浩特市生物制造产业创新发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款招商引资的公平竞争和非歧视要求。招商引资的推进工作应同时遵循公平竞争和非歧视原则。 -/
def investmentPrinciples (fairCompetition nonDiscrimination : Bool) : Bool :=
  fairCompetition && nonDiscrimination

theorem investmentPrinciplesRequireBoth (fairCompetition nonDiscrimination : Bool) :
    investmentPrinciples fairCompetition nonDiscrimination = true ↔
      fairCompetition = true ∧ nonDiscrimination = true := by
  cases fairCompetition <;> cases nonDiscrimination <;> decide

example : investmentPrinciples true true = true := rfl
example : investmentPrinciples true false = false := rfl
```

</details>

> 第二十七条　市、有关旗县区人民政府及其有关部门应当开展生物制造领域的科学普及，宣传生物资源和生态环境保护、生物安全、生物制造等知识，为生物制造产业发展营造良好社会环境。

[第 27 条 · 科普和宣传职责的行政主体 · 查看 Lean 形式化](呼和浩特市生物制造产业创新发展促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普和宣传职责的行政主体。市人民政府和有关旗县区人民政府，以及其有关部门，承担本条的科普和宣传职责。 -/
inductive OutreachAuthority where
  | municipalGovernment
  | countyGovernment (concerned : Bool)
  | department (ofListedGovernment concerned : Bool)

def owesOutreachDuty : OutreachAuthority → Bool
  | .municipalGovernment => true
  | .countyGovernment concerned => concerned
  | .department ofListedGovernment concerned => ofListedGovernment && concerned

theorem outreachDutyCoversListedAuthorities (ofListedGovernment concerned : Bool) :
    owesOutreachDuty (.department ofListedGovernment concerned) = true ↔
      ofListedGovernment = true ∧ concerned = true := by
  cases ofListedGovernment <;> cases concerned <;> decide

example : owesOutreachDuty (.countyGovernment true) = true := rfl
example : owesOutreachDuty (.department true false) = false := rfl
```

</details>

> 第三十条　本条例自2026年10月15日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261015 day

theorem boundary : ¬ started 20261014 ∧ started 20261015 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [呼和浩特市电动自行车消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68)

索引公布日 2022-12-28，施行日 2023-01-01。

> 第十条　任何组织和个人有权对违反电动自行车消防安全管理行为进行投诉举报，有关部门应当及时受理并依法调查处理。对实名投诉举报实行限时回复，为实名投诉举报人保密。

[第 10 条 · 投诉举报处理 · 查看 Lean 形式化](呼和浩特市电动自行车消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报处理。有关部门及时受理并依法调查处理属于本条的投诉举报；实名投诉举报另有期限内回复和保密义务 -/
structure ComplaintDuties where
  timelyAcceptance : Bool
  lawfulInvestigationAndDisposition : Bool
  replyWithinTimeLimit : Bool
  protectIdentity : Bool
  deriving DecidableEq

def complaintDuties (coveredViolation realName : Bool) : ComplaintDuties where
  timelyAcceptance := coveredViolation
  lawfulInvestigationAndDisposition := coveredViolation
  replyWithinTimeLimit := coveredViolation && realName
  protectIdentity := coveredViolation && realName

theorem namedComplaintRequiresFourDuties :
    complaintDuties true true = ⟨true, true, true, true⟩ := rfl

example : (complaintDuties true true).protectIdentity = true := rfl
example : complaintDuties true false = ⟨true, true, false, false⟩ := rfl
example : complaintDuties false true = ⟨false, false, false, false⟩ := rfl
```

</details>

> 第二十五条　违反本条例规定的行为，《中华人民共和国消防法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 25 条 · 其他法律法规具体处罚规定的适用 · 查看 Lean 形式化](呼和浩特市电动自行车消防安全管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他法律法规具体处罚规定的适用。违反本条例且其他有关法律法规已有具体处罚规定时，适用该具体规定 -/
inductive ExternalPenaltyRule where
  | absent
  | general
  | specific
  deriving DecidableEq

def applyExternalPenaltyRule (violatesOrdinance : Bool) (rule : ExternalPenaltyRule) : Bool :=
  violatesOrdinance && decide (rule = .specific)

theorem concretePenaltyRuleApplies (violatesOrdinance : Bool) (rule : ExternalPenaltyRule) :
    applyExternalPenaltyRule violatesOrdinance rule = true ↔
      violatesOrdinance = true ∧ rule = .specific := by
  cases violatesOrdinance <;> cases rule <;> decide

example : applyExternalPenaltyRule true .specific = true := by decide
example : applyExternalPenaltyRule true .general = false := by decide
example : applyExternalPenaltyRule false .specific = false := by decide
```

</details>

### [呼和浩特市社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7)

索引公布日 2010-12-20，施行日 2010-12-20。

> 第二条　社会治安综合治理是全社会的责任，各级人民政府要组织社会各方面的力量，依靠广大人民群众，运用政治、经济、行政、法律、文化、教育等手段，通过打击、防范、教育、管理、建设、改造等方面的工作，整治社会治安，预防和减少犯罪，创造稳定的社会环境。

[第 2 条 · 治理手段 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理手段。各级政府应组织社会各方力量、依靠群众，可运用政治、经济、行政、法律、文化和教育手段。 -/
inductive Category2 where
  | political
  | economic
  | administrative
  | legal
  | cultural
  | educational
  | inventoryAudit

def coveredByArticle2 : Category2 → Bool
  | .political => true
  | .economic => true
  | .administrative => true
  | .legal => true
  | .cultural => true
  | .educational => true
  | .inventoryAudit => false

theorem article2CoversListedCases : coveredByArticle2 .political = true ∧ coveredByArticle2 .economic = true ∧ coveredByArticle2 .administrative = true ∧ coveredByArticle2 .legal = true ∧ coveredByArticle2 .cultural = true ∧ coveredByArticle2 .educational = true ∧ coveredByArticle2 .inventoryAudit = false := by decide

example : coveredByArticle2 .political = true := rfl
example : coveredByArticle2 .inventoryAudit = false := rfl
```

</details>

> 第三条　社会治安综合治理，要实行谁主管谁负责；打防并举，标本兼治，重在治本；条块结合，以块为主，属地管理的原则。

[第 3 条 · 责任与属地原则 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任与属地原则。主管者负责，打防并举，标本兼治且重在治本，并实行条块结合、以块为主、属地管理。 -/
inductive Category3 where
  | supervisorAccountability
  | enforcementAndPrevention
  | symptomsAndCauses
  | priorityToCauses
  | functionalTerritorialCoordination
  | territorialPriority
  | territorialAdministration
  | centralizedOnly

def coveredByArticle3 : Category3 → Bool
  | .supervisorAccountability => true
  | .enforcementAndPrevention => true
  | .symptomsAndCauses => true
  | .priorityToCauses => true
  | .functionalTerritorialCoordination => true
  | .territorialPriority => true
  | .territorialAdministration => true
  | .centralizedOnly => false

theorem article3CoversListedCases : coveredByArticle3 .supervisorAccountability = true ∧ coveredByArticle3 .enforcementAndPrevention = true ∧ coveredByArticle3 .symptomsAndCauses = true ∧ coveredByArticle3 .priorityToCauses = true ∧ coveredByArticle3 .functionalTerritorialCoordination = true ∧ coveredByArticle3 .territorialPriority = true ∧ coveredByArticle3 .territorialAdministration = true ∧ coveredByArticle3 .centralizedOnly = false := by decide

example : coveredByArticle3 .supervisorAccountability = true := rfl
example : coveredByArticle3 .centralizedOnly = false := rfl
```

</details>

> 第四条　国家机关、社会团体、企业事业单位，要建立、健全内部安全责任制。责任制要同责任人的政治荣誉、经济利益相结合，作为考核政绩、评选先进、晋级的重要内容。

[第 4 条 · 考核用途 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 考核用途。单位将责任制与责任人政治荣誉和经济利益相结合，纳入政绩考核、评先和晋级。 -/
inductive Category4 where
  | performanceAssessment
  | modelSelection
  | promotion
  | publicProcurement

def coveredByArticle4 : Category4 → Bool
  | .performanceAssessment => true
  | .modelSelection => true
  | .promotion => true
  | .publicProcurement => false

theorem article4CoversListedCases : coveredByArticle4 .performanceAssessment = true ∧ coveredByArticle4 .modelSelection = true ∧ coveredByArticle4 .promotion = true ∧ coveredByArticle4 .publicProcurement = false := by decide

example : coveredByArticle4 .performanceAssessment = true := rfl
example : coveredByArticle4 .publicProcurement = false := rfl
```

</details>

> 第七条　公安司法部门要依法打击危害社会治安的刑事犯罪分子，查处、取缔卖淫嫖娼、制作贩卖传播淫秽物品、拐卖妇女儿童、种吸贩毒品、聚众赌博和利用封建迷信骗财害人的犯罪活动，加强法制宣传、安全预防、治安管理和罪犯改造等工作。

[第 7 条 · 法制宣传 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法制宣传。公安司法部门应加强法制宣传。 -/
inductive Category7 where
  | publicSecurity
  | justiceDepartment
  | privateBusiness

def coveredByArticle7 : Category7 → Bool
  | .publicSecurity => true
  | .justiceDepartment => true
  | .privateBusiness => false

theorem article7CoversListedCases : coveredByArticle7 .publicSecurity = true ∧ coveredByArticle7 .justiceDepartment = true ∧ coveredByArticle7 .privateBusiness = false := by decide

example : coveredByArticle7 .publicSecurity = true := rfl
example : coveredByArticle7 .privateBusiness = false := rfl
```

</details>

> 第十条　家长或者监护人要加强对未成年人和被监护人的教育、管理，认真履行家长和监护人的责任。

[第 10 条 · 教育管理责任 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育管理责任。家长或监护人应加强对未成年人和被监护人的教育、管理，履行相应责任。 -/
inductive Category10 where
  | parent
  | guardian
  | unrelatedPerson

def coveredByArticle10 : Category10 → Bool
  | .parent => true
  | .guardian => true
  | .unrelatedPerson => false

theorem article10CoversListedCases : coveredByArticle10 .parent = true ∧ coveredByArticle10 .guardian = true ∧ coveredByArticle10 .unrelatedPerson = false := by decide

example : coveredByArticle10 .parent = true := rfl
example : coveredByArticle10 .unrelatedPerson = false := rfl
```

</details>

> 第十一条　国家机关、社会团体、企业事业单位、居民委员会、村民委员会要建立健全治安保卫组织，制定治安防范措施，做好防盗、防火、防破坏、防治安灾害事故等工作。
> 人民武装部门和民兵组织要参与维护社会治安工作。

[第 11 条 · 组织建设职责 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织建设职责。国家机关、社会团体、企事业单位、居委会及村委会应建立健全治安保卫组织。 -/
inductive Category11 where
  | stateOrgan
  | socialGroup
  | enterprise
  | publicInstitution
  | residentsCommittee
  | villagersCommittee
  | individualResident

def coveredByArticle11 : Category11 → Bool
  | .stateOrgan => true
  | .socialGroup => true
  | .enterprise => true
  | .publicInstitution => true
  | .residentsCommittee => true
  | .villagersCommittee => true
  | .individualResident => false

theorem article11CoversListedCases : coveredByArticle11 .stateOrgan = true ∧ coveredByArticle11 .socialGroup = true ∧ coveredByArticle11 .enterprise = true ∧ coveredByArticle11 .publicInstitution = true ∧ coveredByArticle11 .residentsCommittee = true ∧ coveredByArticle11 .villagersCommittee = true ∧ coveredByArticle11 .individualResident = false := by decide

example : coveredByArticle11 .stateOrgan = true := rfl
example : coveredByArticle11 .individualResident = false := rfl
```

</details>

> 第十二条　街道办事处、乡镇人民政府要充分发挥居民委员会、村民委员会在维护社会治安工作中的作用。

[第 12 条 · 基层委员会参与 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层委员会参与。街道办事处和乡镇政府应充分发挥居委会、村委会在维护治安中的作用。 -/
inductive Category12 where
  | subdistrictOffice
  | townshipGovernment
  | townGovernment
  | privateEmployer

def coveredByArticle12 : Category12 → Bool
  | .subdistrictOffice => true
  | .townshipGovernment => true
  | .townGovernment => true
  | .privateEmployer => false

theorem article12CoversListedCases : coveredByArticle12 .subdistrictOffice = true ∧ coveredByArticle12 .townshipGovernment = true ∧ coveredByArticle12 .townGovernment = true ∧ coveredByArticle12 .privateEmployer = false := by decide

example : coveredByArticle12 .subdistrictOffice = true := rfl
example : coveredByArticle12 .privateEmployer = false := rfl
```

</details>

> 第十三条　公安派出所会同居民委员会，根据居民住宅区的实际情况，划分责任区，采取有效看护办法，预防刑事、治安案件的发生。

[第 13 条 · 住宅区工作协作主体 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L231)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区工作协作主体。公安派出所会同居委会承担本条住宅区预防工作。 -/
inductive Category13 where
  | policeStation
  | residentsCommittee
  | propertyDeveloper

def coveredByArticle13 : Category13 → Bool
  | .policeStation => true
  | .residentsCommittee => true
  | .propertyDeveloper => false

theorem article13CoversListedCases : coveredByArticle13 .policeStation = true ∧ coveredByArticle13 .residentsCommittee = true ∧ coveredByArticle13 .propertyDeveloper = false := by decide

example : coveredByArticle13 .policeStation = true := rfl
example : coveredByArticle13 .propertyDeveloper = false := rfl
```

</details>

> 第十四条　街道办事处、乡镇人民政府要建立健全人民调解组织，充分发挥人民调解组织的作用。
> 基层人民法院要加强对人民调解组织的业务指导。

[第 14 条 · 人民调解的组织职责和业务指导 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解的组织职责和业务指导。街道办事处、乡镇人民政府负责建立健全和发挥调解组织作用，基层人民法院负责业务指导 -/
inductive MediationAuthority where
  | streetOffice
  | townshipGovernment
  | basicCourt

def fulfillsMediationDuty (authority : MediationAuthority)
    (organizationEstablished organizationEffective guidanceStrengthened : Bool) : Bool :=
  match authority with
  | .streetOffice | .townshipGovernment => organizationEstablished && organizationEffective
  | .basicCourt => guidanceStrengthened

theorem townshipSetupRequired (effective : Bool) :
    fulfillsMediationDuty .townshipGovernment false effective true = false := rfl

example : fulfillsMediationDuty .streetOffice true true false = true := rfl
example : fulfillsMediationDuty .basicCourt true true false = false := rfl
```

</details>

> 第十五条　加强治安防范，建立、健全防范网络：
> （一）公安机关负责主要街道巡逻和重点公共场所的治安保卫工作；
> （二）街道办事处组织管区内的治安防范工作，并配合公安派出所加强街巷巡逻；
> （三）居民委员会应配合公安派出所，组织居民区（院）的治安防范工作；
> （四）村民委员会配合公安派出所组织本村的治安防范工作。

[第 15 条 · 社区组织分工 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L251)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区组织分工。街道办事处、居委会和村委会分别组织管区、居民区和本村的治安防范工作。 -/
inductive Category15 where
  | officeJurisdiction
  | committeeResidentialArea
  | committeeVillage
  | committeeOtherVillage

def coveredByArticle15 : Category15 → Bool
  | .officeJurisdiction => true
  | .committeeResidentialArea => true
  | .committeeVillage => true
  | .committeeOtherVillage => false

theorem article15CoversListedCases : coveredByArticle15 .officeJurisdiction = true ∧ coveredByArticle15 .committeeResidentialArea = true ∧ coveredByArticle15 .committeeVillage = true ∧ coveredByArticle15 .committeeOtherVillage = false := by decide

example : coveredByArticle15 .officeJurisdiction = true := rfl
example : coveredByArticle15 .committeeOtherVillage = false := rfl
```

</details>

> 第十六条　宾馆、饭店、舞厅、旅游点、放像馆、影剧院、商场、火车站、汽车站、民航机场等公共场所，都要配备专职、兼职保卫人员或者保安服务人员，维护社会治安和公共秩序。

[第 16 条 · 公共场所人员选项 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L277)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所人员选项。条文列举的公共场所应配备专职或兼职保卫人员，或者保安服务人员。 -/
inductive Category16 where
  | fullTimeSecurityStaff
  | partTimeSecurityStaff
  | securityServiceStaff
  | ordinaryCustomer

def coveredByArticle16 : Category16 → Bool
  | .fullTimeSecurityStaff => true
  | .partTimeSecurityStaff => true
  | .securityServiceStaff => true
  | .ordinaryCustomer => false

theorem article16CoversListedCases : coveredByArticle16 .fullTimeSecurityStaff = true ∧ coveredByArticle16 .partTimeSecurityStaff = true ∧ coveredByArticle16 .securityServiceStaff = true ∧ coveredByArticle16 .ordinaryCustomer = false := by decide

example : coveredByArticle16 .fullTimeSecurityStaff = true := rfl
example : coveredByArticle16 .ordinaryCustomer = false := rfl
```

</details>

> 第十七条　商业网点集中的街道、集贸市场、大型商场等地域，由公安部门负责、工商、税务、物价、标准计量、卫生防疫、城管等部门参加，组成联防组织，共同维护市场秩序。

[第 17 条 · 协调分工 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L299)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协调分工。市场秩序协调由公安负责，工商、税务、物价、标准计量、卫生防疫和城管等部门参加。 -/
inductive Category17 where
  | publicSecurityLead
  | commerceParticipant
  | taxParticipant
  | priceParticipant
  | metrologyParticipant
  | publicHealthParticipant
  | urbanManagementParticipant
  | publicHealthLead

def coveredByArticle17 : Category17 → Bool
  | .publicSecurityLead => true
  | .commerceParticipant => true
  | .taxParticipant => true
  | .priceParticipant => true
  | .metrologyParticipant => true
  | .publicHealthParticipant => true
  | .urbanManagementParticipant => true
  | .publicHealthLead => false

theorem article17CoversListedCases : coveredByArticle17 .publicSecurityLead = true ∧ coveredByArticle17 .commerceParticipant = true ∧ coveredByArticle17 .taxParticipant = true ∧ coveredByArticle17 .priceParticipant = true ∧ coveredByArticle17 .metrologyParticipant = true ∧ coveredByArticle17 .publicHealthParticipant = true ∧ coveredByArticle17 .urbanManagementParticipant = true ∧ coveredByArticle17 .publicHealthLead = false := by decide

example : coveredByArticle17 .publicSecurityLead = true := rfl
example : coveredByArticle17 .publicHealthLead = false := rfl
```

</details>

> 第十九条　加强单位内部治安保卫工作，确保公共财产安全和生产经营活动的正常进行：
> （一）坚持门卫、值班、夜间巡逻制度；
> （二）严格执行枪支弹药和管制刀具的管理制度；
> （三）严格执行易燃、易爆、剧毒、放射源等危险物品的生产、贮存、运输、使用、保管、销售的有关管理规定；
> （四）严格执行现金、票证的管理、使用规定；
> （五）严格执行稀有金属材料、贵重非金属材料及其产品的管理制度；
> （六）严格执行国家文物管理制度；
> （七）严格执行废旧金属收购管理制度；
> （八）财政、金融、保险等部门要加强护卫力量，要害部位应安装安全技术防范设施；
> （九）配备设置相应的消防器材、设备和设施，消除火险隐患，预防火灾事故的发生；
> （十）加强职工思想政治工作，调解内部纠纷，化解内部矛盾，预防违法犯罪。

[第 19 条 · 单位内部民事管理 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L329)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位内部民事管理。单位应遵守现金票证、稀有金属及贵重非金属材料及产品、文物和废旧金属收购管理规定，并开展职工思想政治工作及内部纠纷调解。 -/
inductive Category19 where
  | cashAndVouchers
  | rareAndValuableMaterials
  | culturalRelics
  | scrapMetalPurchasing
  | staffEducation
  | internalDisputeMediation
  | consumerProductPricing

def coveredByArticle19 : Category19 → Bool
  | .cashAndVouchers => true
  | .rareAndValuableMaterials => true
  | .culturalRelics => true
  | .scrapMetalPurchasing => true
  | .staffEducation => true
  | .internalDisputeMediation => true
  | .consumerProductPricing => false

theorem article19CoversListedCases : coveredByArticle19 .cashAndVouchers = true ∧ coveredByArticle19 .rareAndValuableMaterials = true ∧ coveredByArticle19 .culturalRelics = true ∧ coveredByArticle19 .scrapMetalPurchasing = true ∧ coveredByArticle19 .staffEducation = true ∧ coveredByArticle19 .internalDisputeMediation = true ∧ coveredByArticle19 .consumerProductPricing = false := by decide

example : coveredByArticle19 .cashAndVouchers = true := rfl
example : coveredByArticle19 .consumerProductPricing = false := rfl
```

</details>

> 第二十三条　报纸、广播、电视等新闻部门，要及时宣传报道勇于同违法犯罪分子作斗争和维护社会治安的先进人物的事迹。

[第 23 条 · 及时报道责任 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L367)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 及时报道责任。新闻部门应及时报道勇于与违法犯罪分子作斗争和维护社会治安的先进人物事迹。 -/
inductive Category23 where
  | newspaper
  | radio
  | television
  | privateDiary

def coveredByArticle23 : Category23 → Bool
  | .newspaper => true
  | .radio => true
  | .television => true
  | .privateDiary => false

theorem article23CoversListedCases : coveredByArticle23 .newspaper = true ∧ coveredByArticle23 .radio = true ∧ coveredByArticle23 .television = true ∧ coveredByArticle23 .privateDiary = false := by decide

example : coveredByArticle23 .newspaper = true := rfl
example : coveredByArticle23 .privateDiary = false := rfl
```

</details>

> 第二十五条　执法机关人员，必须严格依法办事，不得徇私舞弊，要各司其职，相互配合，保护公民合法权益，维护社会治安。

[第 25 条 · 依法履职、协作与公民权益保护 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法履职、协作与公民权益保护。抽取执法人员依法办事、不徇私舞弊、各司其职、相互配合及保护公民合法权益 -/
def fulfillsSelectedOfficialDuties (actsLawfully engagesInFavoritism
    performsAssignedRole cooperates protectsRights : Bool) : Bool :=
  actsLawfully && !engagesInFavoritism && performsAssignedRole && cooperates && protectsRights

theorem favoritismDefeatsDuties (lawful assigned cooperation rights : Bool) :
    fulfillsSelectedOfficialDuties lawful true assigned cooperation rights = false := by
  cases lawful <;> rfl

example : fulfillsSelectedOfficialDuties true false true true true = true := rfl
example : fulfillsSelectedOfficialDuties true false true true false = false := rfl
```

</details>

> 第二十七条　对与违法犯罪分子作斗争受伤的公民，各医疗单位必须积极抢救治疗。

[第 27 条 · 医疗单位的救助义务 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L389)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗单位的救助义务。医疗单位应积极救助治疗因与违法犯罪分子作斗争而受伤的公民。 -/
def article27Duty (medicalUnit citizen injured dueToIntervention : Bool) : Bool :=
  medicalUnit && citizen && injured && dueToIntervention

theorem article27RequiresCausalInjury (unit citizen injury cause : Bool)
    (duty : article27Duty unit citizen injury cause = true) :
    injury = true ∧ cause = true := by
  cases unit <;> cases citizen <;> cases injury <;> cases cause <;> simp_all [article27Duty]

example : article27Duty true true true true = true := rfl
example : article27Duty true true true false = false := rfl
```

</details>

> 第二十八条　对见义勇为受伤致残的公民，各级人民政府及有关部门根据致残程度和有关规定，妥善解决其工作、医疗和生活等问题。

[第 28 条 · 致残后的政府协调事项 · 查看 Lean 形式化](呼和浩特市社会治安综合治理条例.lean#L405)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 致残后的政府协调事项。各级政府及有关部门依致残程度和有关规定妥善解决见义勇为致残公民的工作、医疗、生活等问题。 -/
inductive Category28 where
  | work
  | medicalCare
  | dailyLiving
  | propertyTransfer

def coveredByArticle28 : Category28 → Bool
  | .work => true
  | .medicalCare => true
  | .dailyLiving => true
  | .propertyTransfer => false

theorem article28CoversListedCases : coveredByArticle28 .work = true ∧ coveredByArticle28 .medicalCare = true ∧ coveredByArticle28 .dailyLiving = true ∧ coveredByArticle28 .propertyTransfer = false := by decide

example : coveredByArticle28 .work = true := rfl
example : coveredByArticle28 .propertyTransfer = false := rfl
```

</details>

### [呼和浩特市社会治理促进条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1)

索引公布日 2022-09-30，施行日 2022-11-01。

> 第十五条　依法管理宗教事务，防范利用宗教名义从事违法犯罪活动，防范化解宗教领域风险隐患，广泛深入开展宣传教育。

[第 15 条 · 宗教事务治理要求 · 查看 Lean 形式化](呼和浩特市社会治理促进条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宗教事务治理要求。依法管理宗教事务，预防借宗教名义违法，并化解风险、开展宣传教育。 -/
def religiousAffairsGovernance (administersLawfully preventsUnlawfulActivityInNameOfReligion addressesRisks conductsEducation : Bool) : Bool :=
  administersLawfully && preventsUnlawfulActivityInNameOfReligion && addressesRisks && conductsEducation

theorem religiousAffairsGovernanceIff (administersLawfully preventsUnlawfulActivityInNameOfReligion addressesRisks conductsEducation : Bool) :
    religiousAffairsGovernance administersLawfully preventsUnlawfulActivityInNameOfReligion addressesRisks conductsEducation = true ↔ administersLawfully = true ∧ preventsUnlawfulActivityInNameOfReligion = true ∧ addressesRisks = true ∧ conductsEducation = true := by
  simp [religiousAffairsGovernance, Bool.and_eq_true, and_assoc]

example : religiousAffairsGovernance true true true true = true := by decide
example : religiousAffairsGovernance false true true true = false := by decide
example : religiousAffairsGovernance true false true true = false := by decide
example : religiousAffairsGovernance true true false true = false := by decide
example : religiousAffairsGovernance true true true false = false := by decide
```

</details>

> 第十八条　社会治安防控工作应当坚持预防为主、打防并举、专群结合、群防群治，形成城乡统筹布局、网上网下融合、人防物防技防相结合的大防控工作格局。

[第 18 条 · 社会防控原则 · 查看 Lean 形式化](呼和浩特市社会治理促进条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会防控原则。实行预防为主、打防并举、专群结合和群防群治，并统筹城乡、融合线上线下和多种防控方式。 -/
def communitySafetyPolicy (preventionFirst preventionAndEnforcement professionalAndPublicCooperation communityAction urbanRuralCoordination onlineOfflineIntegration integratedSafetyMethods : Bool) : Bool :=
  preventionFirst && preventionAndEnforcement && professionalAndPublicCooperation && communityAction && urbanRuralCoordination && onlineOfflineIntegration && integratedSafetyMethods

theorem communitySafetyPolicyIff (preventionFirst preventionAndEnforcement professionalAndPublicCooperation communityAction urbanRuralCoordination onlineOfflineIntegration integratedSafetyMethods : Bool) :
    communitySafetyPolicy preventionFirst preventionAndEnforcement professionalAndPublicCooperation communityAction urbanRuralCoordination onlineOfflineIntegration integratedSafetyMethods = true ↔ preventionFirst = true ∧ preventionAndEnforcement = true ∧ professionalAndPublicCooperation = true ∧ communityAction = true ∧ urbanRuralCoordination = true ∧ onlineOfflineIntegration = true ∧ integratedSafetyMethods = true := by
  simp [communitySafetyPolicy, Bool.and_eq_true, and_assoc]

example : communitySafetyPolicy true true true true true true true = true := by decide
example : communitySafetyPolicy false true true true true true true = false := by decide
example : communitySafetyPolicy true false true true true true true = false := by decide
example : communitySafetyPolicy true true false true true true true = false := by decide
example : communitySafetyPolicy true true true false true true true = false := by decide
example : communitySafetyPolicy true true true true false true true = false := by decide
example : communitySafetyPolicy true true true true true false true = false := by decide
example : communitySafetyPolicy true true true true true true false = false := by decide
```

</details>

> 第四十三条　市人民政府设立12345为民服务热线，规范接诉即办工作，畅通公众诉求表达、利益协调、权益救济通道，引导公众依法依规合理表达利益诉求。
> 在受理来信、来访和网上投诉中，发现可能影响社会稳定的事项和信息，应当依法及时处理，有效化解社会矛盾纠纷。
> 矛盾纠纷涉及两个以上部门的，应当协商处理，在职责范围内应当依法及时采取措施，防止不良影响的产生、扩大。协商不成的，本级社会治安综合治理中心应当指定部门牵头调解；对跨地区矛盾纠纷，由涉及地区的上一级社会治安综合治理中心负责组织调解。

[第 43 条 · 第三款同地区的跨部门纠纷 · 查看 Lean 形式化](呼和浩特市社会治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款同地区的跨部门纠纷。涉及两个以上部门的纠纷应协商处理，协商不成时由本级社会治安综合治理中心指定部门牵头调解 -/
def departmentCoordinationRequired (departmentCount : Nat) : Prop :=
  2 ≤ departmentCount

def leadMediatorDesignationRequired
    (departmentCount : Nat) (sameDistrict coordinationFailed : Bool) : Prop :=
  departmentCoordinationRequired departmentCount ∧
    sameDistrict = true ∧ coordinationFailed = true

theorem failedCoordinationRequiresDesignation
    (departmentCount : Nat) (h : departmentCoordinationRequired departmentCount) :
    leadMediatorDesignationRequired departmentCount true true :=
  ⟨h, rfl, rfl⟩

example : leadMediatorDesignationRequired 2 true true := by
  unfold leadMediatorDesignationRequired departmentCoordinationRequired
  decide

example : ¬ leadMediatorDesignationRequired 1 true true := by
  unfold leadMediatorDesignationRequired departmentCoordinationRequired
  decide

example : ¬ leadMediatorDesignationRequired 3 true false := by
  unfold leadMediatorDesignationRequired departmentCoordinationRequired
  decide
```

</details>

> 第六十二条　人民团体、企业事业单位、其他社会组织和个人违反本条例规定，未依法履行社会治理职责，有关主管部门应当责令限期整改，并可以通报批评。

[第 62 条 · 主管部门责令限期整改与通报批评 · 查看 Lean 形式化](呼和浩特市社会治理促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门责令限期整改与通报批评。条文所列主体违反条例规定且未依法履行社会治理职责时，主管部门应责令限期整改，并可通报批评 -/
inductive GovernanceMeasure where
  | orderCorrectionByDeadline
  | issueCriticismNotice

inductive GovernanceMeasureStatus where
  | required
  | permitted
  deriving DecidableEq

def governanceMeasureStatus
    (coveredActor violatedRegulation failedToPerformDuty : Bool)
    (measure : GovernanceMeasure) : Option GovernanceMeasureStatus :=
  if coveredActor && violatedRegulation && failedToPerformDuty then
    match measure with
    | .orderCorrectionByDeadline => some .required
    | .issueCriticismNotice => some .permitted
  else none

theorem failureToPerformTriggersAdministrativeMeasures :
    governanceMeasureStatus true true true .orderCorrectionByDeadline = some .required ∧
    governanceMeasureStatus true true true .issueCriticismNotice = some .permitted :=
  ⟨rfl, rfl⟩

example : governanceMeasureStatus true true true .issueCriticismNotice = some .permitted :=
  rfl

example : governanceMeasureStatus true false true .orderCorrectionByDeadline = none :=
  rfl

example : governanceMeasureStatus true true false .issueCriticismNotice = none :=
  rfl
```

</details>

### [呼和浩特市科学技术进步促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185)

国家库快照版本 4028abcc612777930161281ffee76185。

> 第九条　本市鼓励和支持电子信息、生物制药、新材料、新能源等战略性新兴产业的研究开发。

[第 9 条 · 战略产业研发政策 · 查看 Lean 形式化](呼和浩特市科学技术进步促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 战略产业研发政策。本市鼓励和支持所列战略性新兴产业研发。 -/
def emergingIndustryResearchSupported (strategicEmergingIndustry researchAndDevelopment : Bool) : Bool :=
  strategicEmergingIndustry && researchAndDevelopment
theorem emergingIndustryResearchSupportIff (strategicEmergingIndustry researchAndDevelopment : Bool) :
    emergingIndustryResearchSupported strategicEmergingIndustry researchAndDevelopment = true ↔
    strategicEmergingIndustry = true ∧ researchAndDevelopment = true := by
  simp [emergingIndustryResearchSupported, Bool.and_eq_true]
example : emergingIndustryResearchSupported true true = true := by decide
example : emergingIndustryResearchSupported true false = false := by decide
```

</details>

> 第十七条　本市设立科技型企业创新资金，资助高新技术企业和科技成长型企业开展技术创新，推动科技型企业创新创业。

[第 17 条 · 创新资金资助对象和活动 · 查看 Lean 形式化](呼和浩特市科学技术进步促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新资金资助对象和活动。资助对象为高新技术企业或者科技成长型企业，活动为技术创新 -/
def innovationFundingScope (highTech growing innovation : Bool) : Bool :=
  (highTech || growing) && innovation

theorem innovationFundingRequiresInnovation (highTech growing : Bool) :
    innovationFundingScope highTech growing false = false := by
  cases highTech <;> cases growing <;> decide

example : innovationFundingScope false true true = true := by decide
example : innovationFundingScope false false true = false := by decide
```

</details>

> 第二十八条　单位和个人在新技术、新产品开发或者科技成果申报中采取欺骗手段获取奖励的，由批准和奖励部门取消其已取得的奖励，追回奖金，依法给予处分，向社会公布其违法行为，并且取消其在五年内申报科技计划项目和获得奖励的资格。

[第 28 条 · 骗取科技奖励的五年资格限制 · 查看 Lean 形式化](呼和浩特市科学技术进步促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骗取科技奖励的五年资格限制。在列举活动中以欺骗手段获取奖励的，五年内取消申报科技计划项目和获得奖励资格 -/
def rewardDisqualification (coveredActivity fraud awardObtained : Bool)
    (completedYears : Nat) : Bool :=
  coveredActivity && fraud && awardObtained && decide (completedYears < 5)

theorem fiveYearsEndsDisqualification (coveredActivity fraud awardObtained : Bool)
    (completedYears : Nat) (elapsed : 5 ≤ completedYears) :
    rewardDisqualification coveredActivity fraud awardObtained completedYears = false := by
  simp [rewardDisqualification, Nat.not_lt.mpr elapsed]

example : rewardDisqualification true true true 4 = true := by decide
example : rewardDisqualification true true true 5 = false := by decide
example : rewardDisqualification true true false 4 = false := by decide
```

</details>

### [呼和浩特市网络虚假信息治理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7)

索引公布日 2026-08-03，施行日 2026-09-01。

> 第三条　网络虚假信息治理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻总体国家安全观，以培育和践行社会主义核心价值观为根本，形成党委领导、政府管理、企业履责、社会监督、网民自律等多主体参与，经济、法律、技术等多种手段相结合的综合治网格局。

[第 3 条 · 治理组织原则 · 查看 Lean 形式化](呼和浩特市网络虚假信息治理办法.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理组织原则。条文规定党的领导、工作主线、总体国家安全观和核心价值观，以及多主体与多手段治理安排。 -/
def falseInformationGovernance (partyLeadership nationalCommunityAwareness overallNationalSecurity coreSocialistValues partyCommitteeLeadership governmentManagement enterpriseResponsibility publicOversight userSelfRegulation combinedEconomicLegalTechnicalApproach : Bool) : Bool :=
  partyLeadership && nationalCommunityAwareness && overallNationalSecurity && coreSocialistValues && partyCommitteeLeadership && governmentManagement && enterpriseResponsibility && publicOversight && userSelfRegulation && combinedEconomicLegalTechnicalApproach

theorem falseInformationGovernanceIff (partyLeadership nationalCommunityAwareness overallNationalSecurity coreSocialistValues partyCommitteeLeadership governmentManagement enterpriseResponsibility publicOversight userSelfRegulation combinedEconomicLegalTechnicalApproach : Bool) :
    falseInformationGovernance partyLeadership nationalCommunityAwareness overallNationalSecurity coreSocialistValues partyCommitteeLeadership governmentManagement enterpriseResponsibility publicOversight userSelfRegulation combinedEconomicLegalTechnicalApproach = true ↔ partyLeadership = true ∧ nationalCommunityAwareness = true ∧ overallNationalSecurity = true ∧ coreSocialistValues = true ∧ partyCommitteeLeadership = true ∧ governmentManagement = true ∧ enterpriseResponsibility = true ∧ publicOversight = true ∧ userSelfRegulation = true ∧ combinedEconomicLegalTechnicalApproach = true := by
  simp [falseInformationGovernance, Bool.and_eq_true, and_assoc]

example : falseInformationGovernance true true true true true true true true true true = true := by decide
example : falseInformationGovernance false true true true true true true true true true = false := by decide
example : falseInformationGovernance true false true true true true true true true true = false := by decide
example : falseInformationGovernance true true false true true true true true true true = false := by decide
example : falseInformationGovernance true true true false true true true true true true = false := by decide
example : falseInformationGovernance true true true true false true true true true true = false := by decide
example : falseInformationGovernance true true true true true false true true true true = false := by decide
example : falseInformationGovernance true true true true true true false true true true = false := by decide
example : falseInformationGovernance true true true true true true true false true true = false := by decide
example : falseInformationGovernance true true true true true true true true false true = false := by decide
example : falseInformationGovernance true true true true true true true true true false = false := by decide
```

</details>

> 第十六条　网信部门和有关主管部门应当对网络信息内容服务平台履行网络信息内容管理主体责任情况开展监督检查，发现网络信息内容服务平台存在网络虚假信息的，应当要求网络信息内容服务平台停止传输，依法采取删除、屏蔽、断开链接等处置措施。
> 网络信息内容服务平台对网信部门和有关部门依法实施的监督检查和处置措施，应当予以配合。

[第 16 条 · 第二款的平台配合义务 · 查看 Lean 形式化](呼和浩特市网络虚假信息治理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的平台配合义务。网信部门或者有关部门依法实施监督检查或处置措施时，网络信息内容服务平台应当配合。 -/
inductive DepartmentAction where
  | inspection
  | handlingMeasure
  | other

def platformCooperationDuty (competentDepartment lawfullyConducted : Bool)
    (action : DepartmentAction) : Bool :=
  competentDepartment && lawfullyConducted &&
    (match action with
      | .inspection | .handlingMeasure => true
      | .other => false)

theorem platformMustCooperateWithLawfulDepartmentAction (action : DepartmentAction)
    (covered : action = .inspection ∨ action = .handlingMeasure) :
    platformCooperationDuty true true action = true := by
  rcases covered with rfl | rfl <;> rfl

example : platformCooperationDuty true true .inspection = true := by decide
example : platformCooperationDuty true true .handlingMeasure = true := by decide
example : platformCooperationDuty true false .inspection = false := by decide
example : platformCooperationDuty false true .handlingMeasure = false := by decide
```

</details>

> 第二十三条　违反本办法规定的行为，《中华人民共和国网络安全法》、国务院《互联网信息服务管理办法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 23 条 · 已有具体处罚规定时的适用规则 · 查看 Lean 形式化](呼和浩特市网络虚假信息治理办法.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有具体处罚规定时的适用规则。行为违反本办法且有关法律、法规已有具体处罚规定时，从其规定。 -/
def followExistingPenaltyRule (breach hasSpecificPenaltyInRelevantLaw : Bool) : Bool :=
  breach && hasSpecificPenaltyInRelevantLaw

theorem existingSpecificPenaltyRuleAppliesWhenBothConditionsHold
    (breach hasSpecificPenaltyInRelevantLaw : Bool) :
    followExistingPenaltyRule breach hasSpecificPenaltyInRelevantLaw = true ↔
      breach = true ∧ hasSpecificPenaltyInRelevantLaw = true := by
  cases breach <;> cases hasSpecificPenaltyInRelevantLaw <;> decide

example : followExistingPenaltyRule true true = true := by decide
example : followExistingPenaltyRule true false = false := by decide
example : followExistingPenaltyRule false true = false := by decide
```

</details>

### [呼和浩特市耕地污染防治办法](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第九条　按照要求，市人民政府农业农村主管部门至少每五年开展一次耕地质量等级评价。

[第 9 条 · 耕地质量等级评价频次 · 查看 Lean 形式化](呼和浩特市耕地污染防治办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 耕地质量等级评价频次。以完整年度间隔表示评价频次上限。 -/
def timelyAssessment (elapsedYears : Nat) : Prop := elapsedYears ≤ 5

theorem assessmentLateAfterFiveYears (elapsedYears : Nat) (late : 5 < elapsedYears) :
    ¬ timelyAssessment elapsedYears :=
  Nat.not_le_of_gt late

example : timelyAssessment 5 := by unfold timelyAssessment; decide
example : ¬ timelyAssessment 6 := by unfold timelyAssessment; decide
```

</details>

> 第二十二条　按照“谁污染，谁治理”原则，造成耕地污染的单位或者个人应当承担治理与修复的主体责任；污染责任人无法认定的，耕地使用权人应当实施修复。
> 任何组织和个人对污染耕地的行为，均有向负有耕地污染防治监督管理职责的部门报告或者举报的权利。

[第 22 条 · 治理与修复责任主体 · 查看 Lean 形式化](呼和浩特市耕地污染防治办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理与修复责任主体。在污染责任主体可认定时由其承担治理与修复主体责任，否则由耕地使用权人实施修复。 -/
inductive RemediationDuty where
  | cleanupAndRestoration (polluter : Nat)
  | restoration (useRightHolder : Nat)
  deriving DecidableEq

def remediationDuty (polluter : Option Nat) (useRightHolder : Nat) : RemediationDuty :=
  match polluter with
  | some identified => .cleanupAndRestoration identified
  | none => .restoration useRightHolder

theorem identifiedPolluterHasPrimaryDuty (polluter useRightHolder : Nat) :
    remediationDuty (some polluter) useRightHolder = .cleanupAndRestoration polluter ∧
    remediationDuty (some polluter) useRightHolder ≠ .restoration useRightHolder := by
  constructor
  · rfl
  · intro differentDuties
    cases differentDuties

example : remediationDuty none 2 = .restoration 2 := by decide
example : remediationDuty (some 1) 2 ≠ .restoration 2 := by decide
```

</details>

### [呼和浩特市节约用水管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f)

索引公布日 2025-10-11，施行日 2025-10-11。

> 第三十条　新建、改建、扩建的农业灌溉建设项目，在向水行政主管部门报送取水许可申请时，应当提交建设项目水资源论证报告书，不需要编制建设项目水资源论证报告书的，应当提交建设项目水资源论证表。
> 新建、改建、扩建的农业灌溉设施应当符合节水灌溉标准；已建成的灌溉设施不符合节水灌溉标准的，应当有计划地完成节水改造。

[第 30 条 · 新建、改建、扩建的农业灌溉建设项目申请取水许可 · 查看 Lean 形式化](呼和浩特市节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建的农业灌溉建设项目申请取水许可。报送申请时，按是否需要编制水资源论证报告书，确定提交报告书或者论证表。 -/
inductive WaterAssessmentDocument where
  | report
  | form
  deriving DecidableEq

def requiredWaterAssessment (coveredProject submittingApplication needsReport : Bool) :
    Option WaterAssessmentDocument :=
  if coveredProject && submittingApplication then
    some (if needsReport then .report else .form)
  else
    none

theorem reportRequiredOnApplication :
    requiredWaterAssessment true true true = some .report := rfl

example : requiredWaterAssessment true true false = some .form := rfl
example : requiredWaterAssessment true false true = none := rfl
example : requiredWaterAssessment false true true = none := rfl
```

</details>

### [呼和浩特市草原丝绸之路公园文化轴带保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a)

索引公布日 2024-10-08，施行日 2024-12-01。

> 第二十五条　违反本条例规定的行为，《中华人民共和国公共文化服务保障法》《中华人民共和国城乡规划法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 25 条 · 既有处罚规定的适用 · 查看 Lean 形式化](呼和浩特市草原丝绸之路公园文化轴带保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有处罚规定的适用。违反本条例且有关法律、法规已就该行为作出具体处罚规定的，从其规定。 -/
def followsExistingPenalty (violatesOrdinance hasSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenalty

theorem no_specific_penalty_no_referral :
    followsExistingPenalty true false = false := by
  rfl

example : followsExistingPenalty true true = true := by
  rfl

example : followsExistingPenalty false true = false := by
  rfl
```

</details>

### [呼和浩特市街道办事处工作条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b)

索引公布日 2023-06-07，施行日 2023-07-01。

> 第二条　街道办事处是区人民政府的派出机关，在辖区内承担公共服务、公共管理、公共安全等工作，依法履行综合管理、统筹协调、应急处置和行政执法等职责，反映居民的意见和要求。

[第 2 条 · 机构性质及职责 · 查看 Lean 形式化](呼和浩特市街道办事处工作条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构性质及职责。街道办事处为区政府派出机关，在辖区内承担公共服务、管理、安全等工作，依法履行综合管理、统筹协调、应急处置、行政执法等职责，反映居民意见要求。 -/
inductive Category2 where
  | publicServices
  | publicAdministration
  | publicSafety
  | generalManagement
  | coordination
  | emergencyResponse
  | administrativeEnforcement
  | representingResidentViews
  | judicialAdjudication

def coveredByArticle2 : Category2 → Bool
  | .publicServices => true
  | .publicAdministration => true
  | .publicSafety => true
  | .generalManagement => true
  | .coordination => true
  | .emergencyResponse => true
  | .administrativeEnforcement => true
  | .representingResidentViews => true
  | .judicialAdjudication => false

theorem article2CoversListedCases : coveredByArticle2 .publicServices = true ∧ coveredByArticle2 .publicAdministration = true ∧ coveredByArticle2 .publicSafety = true ∧ coveredByArticle2 .generalManagement = true ∧ coveredByArticle2 .coordination = true ∧ coveredByArticle2 .emergencyResponse = true ∧ coveredByArticle2 .administrativeEnforcement = true ∧ coveredByArticle2 .representingResidentViews = true ∧ coveredByArticle2 .judicialAdjudication = false := by decide

example : coveredByArticle2 .publicServices = true := rfl
example : coveredByArticle2 .judicialAdjudication = false := rfl
```

</details>

> 第三十条　街道办事处应当统筹协调驻区单位向居民有序开放文化、体育、生活、养老助残等服务资源，参与社区服务、环境治理、社会治安综合治理等活动；驻区单位应当予以支持。

[第 30 条 · 驻区单位服务资源开放的统筹协调 · 查看 Lean 形式化](呼和浩特市街道办事处工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驻区单位服务资源开放的统筹协调。街道办事处统筹协调驻区单位向居民有序开放服务资源，驻区单位应予支持。这里只处理面向居民开放服务资源的协调事项。 -/
def residentResourceCoordination (localUnitServiceResource residentAccess orderlyOpening : Bool) :
    Bool :=
  localUnitServiceResource && (residentAccess && orderlyOpening)

theorem residentResourceCoordinationIff (serviceResource residents orderly : Bool) :
    residentResourceCoordination serviceResource residents orderly = true ↔
      serviceResource = true ∧ residents = true ∧ orderly = true := by
  cases serviceResource <;> cases residents <;> cases orderly <;> decide

example : residentResourceCoordination true true true = true := by decide
example : residentResourceCoordination true false true = false := by decide
```

</details>

> 第三十二条　街道办事处应当推进辖区平安建设工作，建立健全辖区维稳、治安、禁毒、安全风险防范工作机制，动员、引导和组织辖区居民、企业事业单位开展治安联防联控联治；及时处置居民委员会反映的突出风险、突出问题，维护辖区安全稳定。

[第 32 条 · 居民委员会反映的突出问题及时处置 · 查看 Lean 形式化](呼和浩特市街道办事处工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会反映的突出问题及时处置。街道办事处应当及时处置居民委员会反映的突出问题。这里只处理条文中的突出问题。 -/
def promptHandlingRequired (reportedByResidentsCommittee outstandingProblem : Bool) : Bool :=
  reportedByResidentsCommittee && outstandingProblem

theorem promptHandlingIff (reported outstanding : Bool) :
    promptHandlingRequired reported outstanding = true ↔
      reported = true ∧ outstanding = true := by
  cases reported <;> cases outstanding <;> decide

example : promptHandlingRequired true true = true := by decide
example : promptHandlingRequired false true = false := by decide
example : promptHandlingRequired true false = false := by decide
```

</details>

### [呼和浩特市长城保护条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6)

索引公布日 2022-11-25，施行日 2023-01-01。

> 第一条　为了加强长城保护，规范长城利用行为，挖掘长城价值，传承长城文化，铸牢中华民族共同体意识，根据《中华人民共和国文物保护法》、国务院《长城保护条例》《内蒙古自治区文物保护条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 制定依据中的明确引文 · 查看 Lean 形式化](呼和浩特市长城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据中的明确引文。分别记录该条明确列举的国家法律、国务院条例和自治区条例。 -/
inductive WallCitationLevel where
  | nationalLaw | stateCouncilRegulation | autonomousRegionRegulation
  deriving DecidableEq

inductive NamedWallCitation where
  | culturalRelicsLaw | greatWallRegulation | innerMongoliaCulturalRelicsRegulation

def wallCitationLevel : NamedWallCitation → WallCitationLevel
  | .culturalRelicsLaw => .nationalLaw
  | .greatWallRegulation => .stateCouncilRegulation
  | .innerMongoliaCulturalRelicsRegulation => .autonomousRegionRegulation

theorem wallRegulationHasStateCouncilLevel :
    wallCitationLevel .greatWallRegulation = .stateCouncilRegulation := rfl

example : wallCitationLevel .culturalRelicsLaw = .nationalLaw := rfl
example : wallCitationLevel .innerMongoliaCulturalRelicsRegulation ≠ .nationalLaw := by decide
```

</details>

> 第十四条　建立长城保护市、旗县区两级联动协调机制，及时通报相关信息。落实分段管理责任，明确协作要求，做好管理衔接，确保长城点段巡查、看护、管理全覆盖。

[第 14 条 · 长城点段全覆盖 · 查看 Lean 形式化](呼和浩特市长城保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长城点段全覆盖。对给定的点段清单逐一检查巡查、看护和管理。 -/
structure WallSegmentChecks where
  patrol : Bool
  care : Bool
  management : Bool

def segmentCovered (segment : WallSegmentChecks) : Bool :=
  segment.patrol && segment.care && segment.management

def allSegmentsCovered (segments : List WallSegmentChecks) : Bool :=
  segments.all segmentCovered

theorem missingCarePreventsCoverage (segment : WallSegmentChecks) (segments : List WallSegmentChecks)
    (member : segment ∈ segments) (missingCare : segment.care = false) :
    allSegmentsCovered segments = false := by
  cases coverage : allSegmentsCovered segments with
  | false => rfl
  | true =>
    have covered := (List.all_eq_true.mp coverage) segment member
    simp [segmentCovered, missingCare] at covered

example : allSegmentsCovered [⟨true, true, true⟩, ⟨true, true, true⟩] = true := by decide
example : allSegmentsCovered [⟨true, true, true⟩, ⟨true, false, true⟩] = false := by decide
```

</details>

### [呼和浩特市院前医疗急救服务条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b)

索引公布日 2025-12-05，施行日 2025-12-30。

> 第三条　院前医疗急救服务工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持生命至上理念，遵循政府主导、社会参与，统筹规划、合理配置，资源共享、安全高效的原则。

[第 3 条 · 院前服务原则 · 查看 Lean 形式化](呼和浩特市院前医疗急救服务条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 院前服务原则。院前急救服务遵循工作领导、主线、生命至上与政府主导、社会参与、统筹配置、资源共享、安全高效等原则。 -/
def prehospitalServiceGovernance (partyLeadership nationalCommunityAwareness lifeFirst governmentLeadership socialParticipation coordinatedPlanning reasonableAllocation resourceSharing safetyAndEfficiency : Bool) : Bool :=
  partyLeadership && nationalCommunityAwareness && lifeFirst && governmentLeadership && socialParticipation && coordinatedPlanning && reasonableAllocation && resourceSharing && safetyAndEfficiency

theorem prehospitalServiceGovernanceIff (partyLeadership nationalCommunityAwareness lifeFirst governmentLeadership socialParticipation coordinatedPlanning reasonableAllocation resourceSharing safetyAndEfficiency : Bool) :
    prehospitalServiceGovernance partyLeadership nationalCommunityAwareness lifeFirst governmentLeadership socialParticipation coordinatedPlanning reasonableAllocation resourceSharing safetyAndEfficiency = true ↔ partyLeadership = true ∧ nationalCommunityAwareness = true ∧ lifeFirst = true ∧ governmentLeadership = true ∧ socialParticipation = true ∧ coordinatedPlanning = true ∧ reasonableAllocation = true ∧ resourceSharing = true ∧ safetyAndEfficiency = true := by
  simp [prehospitalServiceGovernance, Bool.and_eq_true, and_assoc]

example : prehospitalServiceGovernance true true true true true true true true true = true := by decide
example : prehospitalServiceGovernance false true true true true true true true true = false := by decide
example : prehospitalServiceGovernance true false true true true true true true true = false := by decide
example : prehospitalServiceGovernance true true false true true true true true true = false := by decide
example : prehospitalServiceGovernance true true true false true true true true true = false := by decide
example : prehospitalServiceGovernance true true true true false true true true true = false := by decide
example : prehospitalServiceGovernance true true true true true false true true true = false := by decide
example : prehospitalServiceGovernance true true true true true true false true true = false := by decide
example : prehospitalServiceGovernance true true true true true true true false true = false := by decide
example : prehospitalServiceGovernance true true true true true true true true false = false := by decide
```

</details>

> 第四条　院前医疗急救服务是政府举办的公益性事业，是公共卫生服务体系、医疗保障体系以及城市安全运行保障的重要组成部分。
> 院前医疗急救服务和非急救医疗转运服务实行分类管理。

[第 4 条 · 事业性质和分类管理 · 查看 Lean 形式化](呼和浩特市院前医疗急救服务条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事业性质和分类管理。院前急救是政府举办的公益事业，属于公卫、医疗保障和城市安全保障体系。院前急救和非急救转运分类管理。 -/
inductive MedicalTransportService where
  | prehospitalEmergency | nonEmergencyTransfer
inductive MedicalTransportCategory where
  | publicEmergencyService | nonEmergencyTransferService
  deriving DecidableEq
def medicalTransportCategory : MedicalTransportService → MedicalTransportCategory
  | .prehospitalEmergency => .publicEmergencyService
  | .nonEmergencyTransfer => .nonEmergencyTransferService
def fulfillsPublicEmergencyMandate (governmentProvided publicInterest publicHealth
    medicalSecurity citySafety : Bool) : Bool :=
  governmentProvided && publicInterest && publicHealth && medicalSecurity && citySafety
theorem differentTransferManagementCategories :
    medicalTransportCategory .prehospitalEmergency ≠ medicalTransportCategory .nonEmergencyTransfer := by decide
example : medicalTransportCategory .prehospitalEmergency = .publicEmergencyService := by decide
example : medicalTransportCategory .nonEmergencyTransfer ≠ .publicEmergencyService := by decide
example : fulfillsPublicEmergencyMandate true true false true true = false := by decide
```

</details>

> 第九条　本市加强与周边城市开展院前医疗急救服务的交流与合作，推动区域院前医疗急救服务事业一体化高质量发展。

[第 9 条 · 区域协作 · 查看 Lean 形式化](呼和浩特市院前医疗急救服务条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协作。加强与周边城市院前急救服务交流合作，推动区域一体化高质量发展。 -/
def regionalPrehospitalCooperation (exchangesWithNeighboringCities cooperatesWithNeighboringCities promotesRegionalIntegration promotesHighQualityDevelopment : Bool) : Bool :=
  exchangesWithNeighboringCities && cooperatesWithNeighboringCities && promotesRegionalIntegration && promotesHighQualityDevelopment

theorem regionalPrehospitalCooperationIff (exchangesWithNeighboringCities cooperatesWithNeighboringCities promotesRegionalIntegration promotesHighQualityDevelopment : Bool) :
    regionalPrehospitalCooperation exchangesWithNeighboringCities cooperatesWithNeighboringCities promotesRegionalIntegration promotesHighQualityDevelopment = true ↔ exchangesWithNeighboringCities = true ∧ cooperatesWithNeighboringCities = true ∧ promotesRegionalIntegration = true ∧ promotesHighQualityDevelopment = true := by
  simp [regionalPrehospitalCooperation, Bool.and_eq_true, and_assoc]

example : regionalPrehospitalCooperation true true true true = true := by decide
example : regionalPrehospitalCooperation false true true true = false := by decide
example : regionalPrehospitalCooperation true false true true = false := by decide
example : regionalPrehospitalCooperation true true false true = false := by decide
example : regionalPrehospitalCooperation true true true false = false := by decide
```

</details>

> 第十六条　120医疗急救（指挥）中心、旗县急救分中心、急救站（点）不得擅自停业、中断提供院前医疗急救服务，不得擅自减少院前医疗急救人员。
> 120医疗急救（指挥）中心、旗县急救分中心、急救站（点）因故停业、中断提供院前医疗急救服务的，应当于停业、中断服务前两个月向市人民政府卫生健康主管部门报告，市人民政府卫生健康主管部门应当采取必要措施确保该区域的院前医疗急救服务不受影响。

[第 16 条 · 因故停业或中断服务的报告期限 · 查看 Lean 形式化](呼和浩特市院前医疗急救服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因故停业或中断服务的报告期限。对条文所列机构的因故停业或服务中断，报告须至少提前两个月送达市人民政府卫生健康主管部门。 -/
def noticeMeetsDeadline (suspending interrupting : Bool)
    (monthsInAdvance : Nat) : Prop :=
  (suspending = true ∨ interrupting = true) → 2 ≤ monthsInAdvance

theorem interruptionRequiresAdvanceReport (suspending : Bool) (months : Nat)
    (complies : noticeMeetsDeadline suspending true months) : 2 ≤ months :=
  complies (Or.inr rfl)

example : noticeMeetsDeadline true false 2 := by unfold noticeMeetsDeadline; decide
example : ¬ noticeMeetsDeadline false true 1 := by unfold noticeMeetsDeadline; decide
```

</details>

> 第十八条　从事院前医疗急救服务的救护车应当配备三至五名随车急救人员，包括医师、护士、驾驶员；有条件的可以配备医疗救护员、担架员等辅助人员，参与急救服务工作。
> 急救人员开展院前医疗急救服务时，应当穿着统一院前医疗急救服装，规范服务。

[第 18 条 · 随车人员人数与岗位配置 · 查看 Lean 形式化](呼和浩特市院前医疗急救服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 随车人员人数与岗位配置。随车人员总数须为三至五名，并须包含医师、护士和驾驶员。 -/
def staffingMeetsRequirements (count : Nat) (physician nurse driver : Bool) :
    Prop :=
  3 ≤ count ∧ count ≤ 5 ∧ physician = true ∧ nurse = true ∧ driver = true

theorem missingDriverFailsStaffing (count : Nat) (physician nurse : Bool) :
    ¬ staffingMeetsRequirements count physician nurse false := by
  intro meets
  exact Bool.noConfusion meets.2.2.2.2

example : staffingMeetsRequirements 5 true true true := by
  unfold staffingMeetsRequirements
  decide
example : ¬ staffingMeetsRequirements 4 true true false := by
  unfold staffingMeetsRequirements
  decide
```

</details>

### [呼和浩特经济技术开发区条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1)

索引公布日 2025-06-09，施行日 2025-07-01。

> 第十五条　管委会应当根据市本级国民经济和社会发展规划、国土空间总体规划及相关专项规划，严格落实“三区三线”相关管控规则，结合开发区发展需要，组织编制开发区总体发展规划和各类专项规划，科学规划开发区区域布局，明确发展目标、产业方向、生态环境保护、安全生产、保障措施等内容。

[第 15 条 · 管委会组织编制开发区总体发展规划和各类专项规划 · 查看 Lean 形式化](呼和浩特经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会组织编制开发区总体发展规划和各类专项规划。编制过程应以三类有关规划为依据，落实三区三线管控并结合开发区发展需要。此处只检查编制依据和约束。 -/
def planningBasisMet
    (cityDevelopmentPlan spatialPlan relevantSpecialPlans controlRules developmentNeeds : Bool) :
    Bool :=
  cityDevelopmentPlan && spatialPlan && relevantSpecialPlans && controlRules && developmentNeeds

theorem planningRequiresAllReferencePlans (city spatial special controls needs : Bool)
    (h : planningBasisMet city spatial special controls needs = true) :
    city = true ∧ spatial = true ∧ special = true := by
  simpa [planningBasisMet, Bool.and_eq_true, and_assoc] using
    (show (city && spatial && special) = true from by
      cases city <;> cases spatial <;> cases special <;> simp_all [planningBasisMet])

example : planningBasisMet true true true true true = true := by decide
example : planningBasisMet true true false true true = false := by decide
example : planningBasisMet true true true false true = false := by decide
```

</details>

> 第三十二条　开发区应当加快发展众创空间、中试平台等创新创业服务平台，为企业和创新创业者提供研究开发、成果转化等专业服务，助力创新创业。
> 支持开发区培育建设一批国家级和自治区级重点实验室、技术创新中心、企业技术中心、工业设计中心等创新平台，为产业转型发展提供保障。

[第 32 条 · 创新创业服务平台为企业和创新创业者提供的专业服务 · 查看 Lean 形式化](呼和浩特经济技术开发区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新创业服务平台为企业和创新创业者提供的专业服务。模型检查受益对象是否为企业或创新创业者，以及服务是否属于研究开发、成果转化或其他专业服务。 -/
inductive PlatformService where
  | researchAndDevelopment | resultsTransfer | otherProfessional | nonprofessional

def innovationServiceInScope
    (enterprise entrepreneur : Bool) (service : PlatformService) : Bool :=
  (enterprise || entrepreneur) &&
    match service with
    | .researchAndDevelopment | .resultsTransfer | .otherProfessional => true
    | .nonprofessional => false

theorem researchServiceRequiresEligibleRecipient (enterprise entrepreneur : Bool) :
    innovationServiceInScope enterprise entrepreneur .researchAndDevelopment = true ↔
      enterprise = true ∨ entrepreneur = true := by
  cases enterprise <;> cases entrepreneur <;> decide

example : innovationServiceInScope false true .resultsTransfer = true := by decide
example : innovationServiceInScope false false .researchAndDevelopment = false := by decide
example : innovationServiceInScope true false .nonprofessional = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [呼和浩特市中心城区环城水带保护条例](原文/呼和浩特市中心城区环城水带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](呼和浩特市中心城区环城水带保护条例.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 组织开展活动](条文补录1701.lean#L12) · [第 7 条 · 权利行使对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 规定要求核对](条文补录1401.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L28) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [12](呼和浩特市中心城区环城水带保护条例.lean#L36) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 分句条件禁止](条文补录601.lean#L14) · [第 15 条 · 及时办理](条文补录1201.lean#L13) · [第 16 条 · 义务](行为规范001.lean#L154) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 18 条 · 标准规范核对](条文补录1401.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 规定要求核对](条文补录1401.lean#L39) · [第 21 条 · 禁止行为](条文补录001.lean#L14) · [第 22 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 罚款区间](条文补录001.lean#L38) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 27 条 · 何时开始施行](条文补录001.lean#L52) |
| [呼和浩特市人民代表大会代表工作条例](原文/呼和浩特市人民代表大会代表工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 3 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L161) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 清单义务适用](条文补录2001.lean#L13) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [8](呼和浩特市人民代表大会代表工作条例.lean#L11) · [第 9 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 10 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 11 条 · 所列节点之前的承办核对](条文补录10601.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L28) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 主体许可行为](条文补录901.lean#L12) · [第 18 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 19 条 · 主体许可行为](条文补录901.lean#L25) · [第 20 条 · 主体许可行为](条文补录901.lean#L38) · [第 21 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 24 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [25](呼和浩特市人民代表大会代表工作条例.lean#L59) · [26](呼和浩特市人民代表大会代表工作条例.lean#L72) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 28 条 · 条件许可行为](条文补录901.lean#L51) · [第 29 条 · 直接负责事项](条文补录801.lean#L26) · [30](呼和浩特市人民代表大会代表工作条例.lean#L85) · [第 31 条 · 义务](行为规范001.lean#L165) · [第 32 条 · 主体权利行使](条文补录901.lean#L64) · [第 33 条 · 数量上限](条文补录101.lean#L13) · [第 34 条 · 任一情形](条文补录001.lean#L65) · [第 35 条 · 列举情形之一](条文补录301.lean#L14) · [第 36 条 · 任一情形](条文补录001.lean#L84) · [第 37 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [39](呼和浩特市人民代表大会代表工作条例.lean#L25) · [第 40 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 41 条 · 及时办理](条文补录1201.lean#L26) · [第 42 条 · 条件与规范方向核对](条文补录14803.lean#L11) · [第 43 条 · 办理管理主体](条文补录2201.lean#L12) · [第 44 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 45 条 · 何时开始施行](条文补录14201.lean#L14) |
| [呼和浩特市人民代表大会及其常务委员会立法条例](原文/呼和浩特市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 及时办理](条文补录1201.lean#L39) · [第 4 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 制定编制主体](条文补录2201.lean#L25) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 11 条 · 会同职责核对](条文补录2801.lean#L26) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 14 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 16 条 · 制定文件](条文补录1601.lean#L25) · [第 17 条 · 可选行为及其限定核对](条文补录7601.lean#L28) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [第 19 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L39) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 29 条 · 过半数](条文补录101.lean#L25) · [第 30 条 · 条件许可行为](条文补录901.lean#L77) · [第 31 条 · 条件义务](条文补录401.lean#L54) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 33 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L26) · [35](呼和浩特市人民代表大会及其常务委员会立法条例.lean#L11) · [第 36 条 · 派员职责核对](条文补录2801.lean#L52) · [第 37 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 38 条 · 条件义务](条文补录401.lean#L67) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 40 条 · 报告报送要求](条文补录2401.lean#L11) · [第 41 条 · 数量下限](条文补录101.lean#L38) · [第 42 条 · 过半数](条文补录101.lean#L49) · [第 43 条 · 可选决策程序](条文补录3101.lean#L110) · [第 44 条 · 可选决策程序](条文补录3101.lean#L124) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 46 条 · 可选决策程序](条文补录3101.lean#L138) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 48 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 51 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 53 条 · 过半数](条文补录101.lean#L66) · [第 54 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 55 条 · 并列行为核对](条文补录2301.lean#L12) · [第 56 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [57](呼和浩特市人民代表大会及其常务委员会立法条例.lean#L27) · [第 58 条 · 义务](行为规范001.lean#L20) · [第 59 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 60 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 61 条 · 条件义务](条文补录401.lean#L80) · [第 62 条 · 决定审批主体](条文补录2201.lean#L38) · [第 63 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 64 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 65 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 66 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 67 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 68 条 · 何时开始施行](条文补录14201.lean#L31) |
| [呼和浩特市人民代表大会常务委员会工作条例](原文/呼和浩特市人民代表大会常务委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 10 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 11 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [13](呼和浩特市人民代表大会常务委员会工作条例.lean#L11) · [14](呼和浩特市人民代表大会常务委员会工作条例.lean#L28) · [第 15 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 17 条 · 活动期间的办理记录](条文补录13601.lean#L10) · [第 18 条 · 活动期间的办理记录](条文补录13601.lean#L26) · [第 19 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 20 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 21 条 · 立即办理](条文补录1201.lean#L52) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 23 条 · 条件许可行为](条文补录901.lean#L90) · [第 24 条 · 过半数](条文补录101.lean#L79) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [26](呼和浩特市人民代表大会常务委员会工作条例.lean#L57) · [第 27 条 · 并列行为核对](条文补录2301.lean#L26) · [第 28 条 · 阶段义务](条文补录501.lean#L67) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 31 条 · 报告报送要求](条文补录2401.lean#L24) · [第 32 条 · 过半数](条文补录101.lean#L92) · [第 33 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 34 条 · 指定承办关系与权限](条文补录21501.lean#L9) · [第 35 条 · 协同办理与事项范围](条文补录21501.lean#L31) · [36](呼和浩特市人民代表大会常务委员会工作条例.lean#L70) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 38 条 · 职责清单中适用项目的记录](条文补录12801.lean#L80) · [第 39 条 · 职责分配中的具体承办事项](条文补录21501.lean#L53) · [第 40 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L180) · [第 42 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 43 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 44 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 45 条 · 领导关系与事项归属](条文补录23201.lean#L29) · [46](呼和浩特市人民代表大会常务委员会工作条例.lean#L88) · [第 47 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 49 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 50 条 · 义务](行为规范001.lean#L27) · [第 51 条 · 并列四项任务](条文补录1101.lean#L13) · [第 52 条 · 听取职责核对](条文补录2801.lean#L78) · [第 53 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [54](呼和浩特市人民代表大会常务委员会工作条例.lean#L107) · [第 55 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 56 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 57 条 · 何时开始施行](条文补录14201.lean#L48) |
| [呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定](原文/呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee) | 15 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 6 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L68) · [8](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [9](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L32) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 11 条 · 条件许可行为](条文补录901.lean#L103) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [13](呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定.lean#L53) · [第 14 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 15 条 · 何时开始施行](条文补录14201.lean#L65) |
| [呼和浩特市人民代表大会常务委员会议事规则](原文/呼和浩特市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062) | 39 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L12) · [第 2 条 · 义务](行为规范001.lean#L34) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L38) · [第 5 条 · 决定审批主体](条文补录2201.lean#L51) · [第 6 条 · 过半数](条文补录101.lean#L105) · [第 7 条 · 制定编制主体](条文补录2201.lean#L64) · [第 8 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 10 条 · 及时办理](条文补录1201.lean#L65) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 12 条 · 及时办理](条文补录1201.lean#L78) · [13](呼和浩特市人民代表大会常务委员会议事规则.lean#L11) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L82) · [16](呼和浩特市人民代表大会常务委员会议事规则.lean#L27) · [第 17 条 · 附件内容核对](条文补录3001.lean#L25) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 20 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 22 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 24 条 · 条件许可行为](条文补录901.lean#L116) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 26 条 · 选项中的两项关联记录](条文补录11901.lean#L12) · [第 27 条 · 及时办理](条文补录1201.lean#L91) · [第 28 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 29 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 30 条 · 分句条件义务](条文补录601.lean#L53) · [第 31 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 32 条 · 撤回后终止审议或质询](条文补录18601.lean#L26) · [第 33 条 · 代表发言表决范围](条文补录18601.lean#L44) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 35 条 · 过半数](条文补录101.lean#L121) · [第 36 条 · 修正案优先表决](条文补录18601.lean#L61) · [第 37 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 38 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 39 条 · 何时开始施行](条文补录14201.lean#L79) |
| [呼和浩特市人民代表大会议事规则](原文/呼和浩特市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 工作措施与目标分列核对](条文补录14203.lean#L12) · [第 5 条 · 决定审批主体](条文补录2201.lean#L77) · [第 6 条 · 办理程度核对](条文补录2501.lean#L26) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 8 条 · 按项核对审议与决定事项](条文补录9301.lean#L80) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 12 条 · 比例下限](条文补录101.lean#L136) · [第 13 条 · 按项核对列明工作](条文补录9301.lean#L97) · [第 14 条 · 可选行为记录](条文补录9901.lean#L31) · [第 15 条 · 可选行为记录](条文补录9901.lean#L50) · [第 16 条 · 过半数](条文补录101.lean#L151) · [第 17 条 · 备选经办方的同案记录](条文补录12401.lean#L42) · [第 18 条 · 按项核对审议与决定事项](条文补录9301.lean#L114) · [第 19 条 · 报告报送要求](条文补录2401.lean#L37) · [第 20 条 · 过半数](条文补录101.lean#L165) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 22 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 23 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 26 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [27](呼和浩特市人民代表大会议事规则.lean#L11) · [第 28 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 29 条 · 组织实施主体](条文补录2201.lean#L90) · [第 30 条 · 过半数](条文补录101.lean#L179) · [31](呼和浩特市人民代表大会议事规则.lean#L35) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L222) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 34 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 35 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 36 条 · 义务](行为规范001.lean#L172) · [第 37 条 · 报告报送要求](条文补录2401.lean#L50) · [第 38 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 39 条 · 决定审批主体](条文补录2201.lean#L103) · [第 40 条 · 阶段义务](条文补录501.lean#L93) · [第 41 条 · 报告报送要求](条文补录2401.lean#L63) · [第 42 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 43 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 44 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 45 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 46 条 · 数量下限](条文补录101.lean#L195) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 48 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 50 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 54 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 55 条 · 可选行为记录](条文补录9901.lean#L69) · [第 56 条 · 主体许可行为](条文补录901.lean#L129) · [第 57 条 · 条件义务](条文补录401.lean#L93) · [第 58 条 · 义务](行为规范001.lean#L176) · [第 59 条 · 特定发言或表决不受追究](条文补录23201.lean#L50) · [第 60 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 61 条 · 可选行为记录](条文补录9901.lean#L88) · [第 62 条 · 过半数](条文补录101.lean#L212) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 64 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 65 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 66 条 · 及时办理](条文补录1201.lean#L104) · [第 67 条 · 何时开始施行](条文补录001.lean#L104) |
| [呼和浩特市住宅小区物业管理条例](原文/呼和浩特市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 鼓励事项](条文补录1501.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L26) · [第 6 条 · 并列两项任务](条文补录1101.lean#L39) · [第 7 条 · 清单职责适用](条文补录2001.lean#L41) · [第 8 条 · 清单职责适用](条文补录2001.lean#L55) · [第 9 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 11 条 · 分句条件义务](条文补录601.lean#L66) · [第 12 条 · 直接负责事项](条文补录801.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L183) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 义务](行为规范001.lean#L187) · [第 16 条 · 可选行为记录](条文补录9901.lean#L107) · [第 17 条 · 全部条件](条文补录001.lean#L117) · [第 18 条 · 公示公开要求](条文补录2401.lean#L76) · [第 19 条 · 日数余量](条文补录001.lean#L136) · [第 20 条 · 并列行为核对](条文补录2301.lean#L40) · [第 21 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 22 条 · 日数余量](条文补录001.lean#L154) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 24 条 · 期限余量](数值规则.lean#L26) · [第 25 条 · 主体许可行为](条文补录901.lean#L142) · [第 26 条 · 义务](行为规范001.lean#L191) · [第 27 条 · 义务](行为规范001.lean#L195) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L236) · [第 29 条 · 办理管理主体](条文补录2201.lean#L116) · [第 30 条 · 并列四项任务](条文补录1101.lean#L52) · [31](呼和浩特市住宅小区物业管理条例.lean#L11) · [32](呼和浩特市住宅小区物业管理条例.lean#L33) · [第 33 条 · 义务](行为规范001.lean#L199) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 36 条 · 配合职责核对](条文补录2801.lean#L91) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 38 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 39 条 · 日数余量](条文补录001.lean#L168) · [第 40 条 · 可选行为记录](条文补录9901.lean#L126) · [第 41 条 · 禁止行为](条文补录001.lean#L181) · [第 42 条 · 阶段义务](条文补录501.lean#L106) · [第 43 条 · 层级履行核对](条文补录4701.lean#L13) · [第 44 条 · 必经手续要求](条文补录3501.lean#L13) · [第 45 条 · 明示途径核对](条文补录2701.lean#L12) · [第 46 条 · 义务](行为规范001.lean#L203) · [第 47 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 48 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 49 条 · 罚款区间](条文补录001.lean#L200) · [第 50 条 · 罚款区间](条文补录001.lean#L213) · [第 51 条 · 限期指令核对](条文补录2601.lean#L12) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 53 条 · 何时开始施行](条文补录001.lean#L226) |
| [呼和浩特市促进中医药发展办法](原文/呼和浩特市促进中医药发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a) | 21 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [6](呼和浩特市促进中医药发展办法.lean#L11) · [7](呼和浩特市促进中医药发展办法.lean#L26) · [8](呼和浩特市促进中医药发展办法.lean#L43) · [9](呼和浩特市促进中医药发展办法.lean#L60) · [第 10 条 · 阶段义务](条文补录501.lean#L119) · [第 11 条 · 会同办理](条文补录1201.lean#L117) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 加强工作](条文补录1701.lean#L25) · [第 14 条 · 并列两项任务](条文补录1101.lean#L65) · [15](呼和浩特市促进中医药发展办法.lean#L87) · [16](呼和浩特市促进中医药发展办法.lean#L105) · [第 17 条 · 并列两项任务](条文补录1101.lean#L78) · [第 18 条 · 条件义务](条文补录401.lean#L106) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 20 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 21 条 · 何时开始施行](条文补录14401.lean#L14) |
| [呼和浩特市全民义务植树条例](原文/呼和浩特市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 义务](行为规范001.lean#L210) · [第 3 条 · 同版术语与属类核对](条文补录14205.lean#L12) · [第 4 条 · 未满周岁](条文补录101.lean#L225) · [第 5 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [10](呼和浩特市全民义务植树条例.lean#L11) · [11](呼和浩特市全民义务植树条例.lean#L36) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 15 条 · 加强工作](条文补录1701.lean#L38) · [第 16 条 · 办理程度核对](条文补录2501.lean#L65) · [第 17 条 · 及时办理](条文补录1201.lean#L130) · [第 18 条 · 列举事迹择一核对](条文补录4201.lean#L11) · [19](呼和浩特市全民义务植树条例.lean#L67) · [第 20 条 · 任一情形](条文补录001.lean#L239) · [第 21 条 · 条件许可行为](条文补录901.lean#L155) · [第 22 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 23 条 · 何时开始施行](条文补录14201.lean#L96) |
| [呼和浩特市公路路政管理条例](原文/呼和浩特市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L32) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 9 条 · 禁止行为](条文补录001.lean#L255) · [第 10 条 · 数量下限](条文补录101.lean#L237) · [第 11 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 12 条 · 禁止](行为规范001.lean#L217) · [13](呼和浩特市公路路政管理条例.lean#L11) · [第 14 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 16 条 · 分句条件义务](条文补录601.lean#L105) · [17](呼和浩特市公路路政管理条例.lean#L31) · [第 18 条 · 标准规范核对](条文补录1401.lean#L65) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L119) · [第 21 条 · 明示途径核对](条文补录2701.lean#L25) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 23 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 24 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 26 条 · 罚款区间](数值规则.lean#L39) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 何时开始施行](条文补录14201.lean#L110) |
| [呼和浩特市养犬管理规定](原文/呼和浩特市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 可选行为记录](条文补录9901.lean#L145) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 6 条 · 分项义务](条文补录301.lean#L49) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 8 条 · 分项义务](条文补录301.lean#L71) · [第 9 条 · 职责分工事项](条文补录801.lean#L71) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 鼓励事项](条文补录1501.lean#L54) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [第 15 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [16](呼和浩特市养犬管理规定.lean#L15) · [第 17 条 · 清单义务适用](条文补录2001.lean#L69) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 19 条 · 日数余量](条文补录001.lean#L275) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 21 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 24 条 · 罚款区间](条文补录001.lean#L288) · [第 25 条 · 罚款区间](条文补录001.lean#L301) · [第 26 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 27 条 · 罚款区间](条文补录001.lean#L314) · [第 28 条 · 罚款区间](条文补录001.lean#L330) · [第 29 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 30 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 31 条 · 何时开始施行](条文补录14201.lean#L127) |
| [呼和浩特市再生水利用管理条例](原文/呼和浩特市再生水利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [3](呼和浩特市再生水利用管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 并列五项任务](条文补录1101.lean#L91) · [第 7 条 · 义务](行为规范001.lean#L224) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 10 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 11 条 · 阶段义务](条文补录501.lean#L132) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 15 条 · 提前量](条文补录101.lean#L254) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L145) · [第 19 条 · 分项义务](条文补录301.lean#L105) · [第 20 条 · 禁止行为](条文补录001.lean#L343) · [第 21 条 · 任一情形](条文补录001.lean#L362) · [第 22 条 · 罚款区间](条文补录001.lean#L378) · [第 23 条 · 罚款区间](数值规则.lean#L52) · [第 24 条 · 罚款区间](条文补录001.lean#L391) · [第 25 条 · 罚款区间](条文补录001.lean#L404) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 27 条 · 何时开始施行](条文补录14201.lean#L141) |
| [呼和浩特市博物馆发展促进条例](原文/呼和浩特市博物馆发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L231) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 11 条 · 标准规范核对](条文补录1401.lean#L78) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 13 条 · 义务](行为规范001.lean#L235) · [第 14 条 · 并列依据核对](条文补录2301.lean#L54) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 16 条 · 推动职责核对](条文补录2801.lean#L130) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 18 条 · 并列两项任务](条文补录1101.lean#L104) · [第 19 条 · 义务](行为规范001.lean#L239) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L64) · [21](呼和浩特市博物馆发展促进条例.lean#L11) · [第 22 条 · 文书及材料核对](条文补录3001.lean#L90) · [第 23 条 · 条件义务](条文补录401.lean#L158) · [第 24 条 · 可选行为记录](条文补录9901.lean#L164) · [第 25 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 29 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 30 条 · 鼓励事项](条文补录1501.lean#L68) · [第 31 条 · 并列四项任务](条文补录1101.lean#L117) · [第 32 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 35 条 · 并列三项任务](条文补录1101.lean#L130) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 38 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 40 条 · 组织职责核对](条文补录2801.lean#L143) · [第 41 条 · 加强工作](条文补录1701.lean#L64) · [第 42 条 · 义务](行为规范001.lean#L243) · [第 43 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 45 条 · 何时开始施行](条文补录001.lean#L419) |
| [呼和浩特市古树名木保护条例](原文/呼和浩特市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 6 条 · 并列四项任务](条文补录1101.lean#L143) · [第 7 条 · 分句条件义务](条文补录601.lean#L144) · [第 8 条 · 鼓励事项](条文补录1501.lean#L82) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 10 条 · 及时办理](条文补录1201.lean#L143) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 12 条 · 义务](行为规范001.lean#L250) · [第 13 条 · 义务](行为规范001.lean#L254) · [第 14 条 · 日数余量](条文补录001.lean#L432) · [第 15 条 · 义务](行为规范001.lean#L258) · [第 16 条 · 义务](行为规范001.lean#L262) · [第 17 条 · 及时办理](条文补录1201.lean#L156) · [第 18 条 · 义务](行为规范001.lean#L266) · [第 19 条 · 普遍禁止](条文补录701.lean#L53) · [20](呼和浩特市古树名木保护条例.lean#L11) · [第 21 条 · 禁止行为](条文补录001.lean#L456) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 23 条 · 义务](行为规范001.lean#L270) · [第 24 条 · 期限余量](数值规则.lean#L65) · [第 25 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 26 条 · 罚款区间](条文补录001.lean#L475) · [第 27 条 · 罚款区间](条文补录001.lean#L488) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 29 条 · 何时开始施行](条文补录14201.lean#L155) |
| [呼和浩特市国防教育条例](原文/呼和浩特市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be) | 26 | [1](呼和浩特市国防教育条例.lean#L11) · [2](呼和浩特市国防教育条例.lean#L26) · [3](呼和浩特市国防教育条例.lean#L147) · [4](呼和浩特市国防教育条例.lean#L173) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [6](呼和浩特市国防教育条例.lean#L41) · [7](呼和浩特市国防教育条例.lean#L195) · [8](呼和浩特市国防教育条例.lean#L232) · [第 9 条 · 数量下限](条文补录101.lean#L265) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L45) · [12](呼和浩特市国防教育条例.lean#L263) · [第 13 条 · 义务](行为规范001.lean#L49) · [14](呼和浩特市国防教育条例.lean#L283) · [第 15 条 · 义务](行为规范001.lean#L53) · [第 16 条 · 主体许可行为](条文补录901.lean#L168) · [第 17 条 · 义务](行为规范001.lean#L57) · [18](呼和浩特市国防教育条例.lean#L61) · [第 19 条 · 义务](行为规范001.lean#L61) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [21](呼和浩特市国防教育条例.lean#L75) · [22](呼和浩特市国防教育条例.lean#L303) · [第 23 条 · 义务](行为规范001.lean#L65) · [24](呼和浩特市国防教育条例.lean#L90) · [25](呼和浩特市国防教育条例.lean#L105) · [26](呼和浩特市国防教育条例.lean#L123) |
| [呼和浩特市地名管理条例](原文/呼和浩特市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 4 条 · 条件义务](条文补录401.lean#L171) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L277) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 8 条 · 义务](行为规范001.lean#L281) · [第 9 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [11](呼和浩特市地名管理条例.lean#L11) · [第 12 条 · 期限余量](数值规则.lean#L78) · [第 13 条 · 日数余量](条文补录001.lean#L502) · [第 14 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 15 条 · 符合要求核对](条文补录3801.lean#L12) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 17 条 · 规定要求核对](条文补录1401.lean#L91) · [18](呼和浩特市地名管理条例.lean#L69) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 23 条 · 规定要求核对](条文补录1401.lean#L104) · [24](呼和浩特市地名管理条例.lean#L37) · [第 25 条 · 禁止](行为规范001.lean#L285) · [第 26 条 · 任一情形](条文补录001.lean#L517) · [第 27 条 · 工作日数余量](条文补录001.lean#L534) · [第 28 条 · 鼓励事项](条文补录1501.lean#L110) · [第 29 条 · 义务](行为规范001.lean#L289) · [第 30 条 · 条件义务](条文补录401.lean#L184) · [第 31 条 · 罚款区间](条文补录001.lean#L547) · [第 32 条 · 限期指令核对](条文补录2601.lean#L26) · [第 33 条 · 倍数罚款](条文补录101.lean#L276) · [第 34 条 · 罚款区间](条文补录001.lean#L560) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 36 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 37 条 · 何时开始施行](条文补录14201.lean#L169) |
| [呼和浩特市城乡规划条例](原文/呼和浩特市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 4 条 · 各级职责](条文补录701.lean#L66) · [第 5 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 7 条 · 并列三项任务](条文补录1101.lean#L156) · [第 8 条 · 直接负责事项](条文补录801.lean#L161) · [9](呼和浩特市城乡规划条例.lean#L11) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 11 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 12 条 · 阶段义务](条文补录501.lean#L145) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 15 条 · 分项义务](条文补录301.lean#L142) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L250) · [第 17 条 · 阶段义务](条文补录501.lean#L158) · [第 18 条 · 阶段义务](条文补录501.lean#L171) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 数量下限](条文补录101.lean#L290) · [第 21 条 · 义务](行为规范001.lean#L296) · [22](呼和浩特市城乡规划条例.lean#L31) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 26 条 · 公示公开要求](条文补录2401.lean#L89) · [第 27 条 · 条件义务](条文补录401.lean#L197) · [第 28 条 · 义务](行为规范001.lean#L300) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 31 条 · 如实提供](条文补录1201.lean#L182) · [第 32 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 34 条 · 数量上限](条文补录101.lean#L302) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 36 条 · 数量上限](条文补录101.lean#L313) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 39 条 · 数量上限](条文补录101.lean#L327) · [第 40 条 · 条件许可行为](条文补录901.lean#L181) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 42 条 · 数量上限](条文补录101.lean#L339) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 44 条 · 阶段义务](条文补录501.lean#L184) · [第 45 条 · 数量下限](条文补录101.lean#L350) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 47 条 · 阶段义务](条文补录501.lean#L197) · [第 48 条 · 向字限定与同案行为核对](条文补录8101.lean#L116) · [第 49 条 · 阶段义务](条文补录501.lean#L210) · [第 50 条 · 数量上限](条文补录101.lean#L362) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 54 条 · 两项禁止](条文补录601.lean#L157) · [第 55 条 · 条件义务](条文补录401.lean#L210) · [第 56 条 · 并列行为核对](条文补录2301.lean#L68) · [第 57 条 · 条件义务](条文补录401.lean#L223) · [第 58 条 · 任一情形](条文补录001.lean#L573) · [第 59 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 60 条 · 分句条件义务](条文补录601.lean#L170) · [第 61 条 · 义务](行为规范001.lean#L304) · [第 62 条 · 义务](行为规范001.lean#L308) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 64 条 · 义务与禁止](条文补录601.lean#L183) · [第 65 条 · 阶段义务](条文补录501.lean#L223) · [第 66 条 · 并列公开核对](条文补录2301.lean#L82) · [第 67 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 68 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 69 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 70 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 71 条 · 条件义务](条文补录401.lean#L236) · [第 72 条 · 罚款区间](数值规则.lean#L92) · [第 73 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 75 条 · 主体许可行为](条文补录901.lean#L194) · [第 76 条 · 何时开始施行](条文补录14201.lean#L183) |
| [呼和浩特市城市中小学幼儿园规划建设条例](原文/呼和浩特市城市中小学幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 5 条 · 适应关系核对](条文补录2701.lean#L51) · [6](呼和浩特市城市中小学幼儿园规划建设条例.lean#L11) · [第 7 条 · 阶段义务](条文补录501.lean#L236) · [第 8 条 · 清单义务适用](条文补录2001.lean#L83) · [9](呼和浩特市城市中小学幼儿园规划建设条例.lean#L27) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 11 条 · 办理管理主体](条文补录2201.lean#L129) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [14](呼和浩特市城市中小学幼儿园规划建设条例.lean#L62) · [第 15 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 限期指令核对](条文补录2601.lean#L40) · [第 18 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 21 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 24 条 · 可选事项正反记录核对](条文补录9701.lean#L252) · [第 25 条 · 何时开始施行](条文补录14201.lean#L197) |
| [呼和浩特市城市供水用水条例](原文/呼和浩特市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887) | 69 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 适用语境与行使权利](条文补录13801.lean#L45) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L315) · [第 6 条 · 义务](行为规范001.lean#L319) · [第 7 条 · 义务](行为规范001.lean#L323) · [第 8 条 · 义务](行为规范001.lean#L327) · [第 9 条 · 分句条件义务](条文补录601.lean#L196) · [第 10 条 · 并列行为核对](条文补录2301.lean#L96) · [11](呼和浩特市城市供水用水条例.lean#L11) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L10) · [14](呼和浩特市城市供水用水条例.lean#L25) · [第 15 条 · 日数余量](条文补录001.lean#L591) · [第 16 条 · 并列行为核对](条文补录2301.lean#L110) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 18 条 · 义务](行为规范001.lean#L331) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 21 条 · 标准规范核对](条文补录1401.lean#L117) · [第 22 条 · 义务](行为规范001.lean#L335) · [第 23 条 · 义务](行为规范001.lean#L339) · [第 24 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 25 条 · 办理管理主体](条文补录2201.lean#L142) · [第 26 条 · 义务](行为规范001.lean#L343) · [第 27 条 · 分句条件义务](条文补录601.lean#L209) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 29 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 30 条 · 义务](行为规范001.lean#L347) · [第 31 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 33 条 · 提前量](条文补录101.lean#L375) · [第 34 条 · 工作日数余量](条文补录001.lean#L606) · [第 35 条 · 义务](行为规范001.lean#L351) · [第 36 条 · 义务](行为规范001.lean#L355) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 38 条 · 义务和义务分句分别核对](条文补录14204.lean#L12) · [第 39 条 · 日数余量](条文补录001.lean#L620) · [第 40 条 · 条件义务](条文补录401.lean#L249) · [第 41 条 · 可选委托、授权及邀请](条文补录3101.lean#L264) · [第 42 条 · 义务](行为规范001.lean#L359) · [第 43 条 · 工作日数余量](条文补录001.lean#L633) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 45 条 · 提前量](条文补录101.lean#L387) · [第 46 条 · 分项禁止](条文补录301.lean#L164) · [第 47 条 · 义务](行为规范001.lean#L363) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 49 条 · 义务](行为规范001.lean#L367) · [第 50 条 · 义务](行为规范001.lean#L371) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 52 条 · 义务](行为规范001.lean#L375) · [第 53 条 · 义务](行为规范001.lean#L379) · [第 54 条 · 鼓励事项](条文补录1501.lean#L124) · [第 55 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 56 条 · 罚款区间](条文补录001.lean#L646) · [第 57 条 · 罚款区间](条文补录001.lean#L659) · [第 58 条 · 罚款区间](条文补录001.lean#L672) · [第 59 条 · 罚款区间](条文补录001.lean#L685) · [第 60 条 · 罚款区间](条文补录001.lean#L698) · [第 61 条 · 罚款区间](数值规则.lean#L105) · [第 62 条 · 罚款区间](条文补录001.lean#L711) · [第 63 条 · 罚款区间](条文补录001.lean#L724) · [第 64 条 · 罚款区间](条文补录001.lean#L737) · [第 65 条 · 限期指令核对](条文补录2601.lean#L54) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 67 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 68 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 69 条 · 何时开始施行](条文补录14201.lean#L211) |
| [呼和浩特市城市供热管理条例](原文/呼和浩特市城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 并列原则核对](条文补录1401.lean#L130) · [第 6 条 · 制定编制主体](条文补录2201.lean#L155) · [第 7 条 · 分句条件义务](条文补录601.lean#L222) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L130) · [9](呼和浩特市城市供热管理条例.lean#L11) · [第 10 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 11 条 · 清单义务适用](条文补录2001.lean#L97) · [第 12 条 · 办理程度核对](条文补录2501.lean#L156) · [第 13 条 · 阶段义务](条文补录501.lean#L249) · [第 14 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 15 条 · 条件许可行为](条文补录901.lean#L207) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 17 条 · 阶段义务](条文补录501.lean#L262) · [第 18 条 · 禁止行为](条文补录001.lean#L750) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 21 条 · 义务](行为规范001.lean#L386) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 23 条 · 日数余量](条文补录001.lean#L770) · [第 24 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 25 条 · 阶段义务](条文补录501.lean#L275) · [第 26 条 · 义务](行为规范001.lean#L390) · [27](呼和浩特市城市供热管理条例.lean#L31) · [第 28 条 · 义务](行为规范001.lean#L394) · [第 29 条 · 配合职责核对](条文补录2801.lean#L169) · [第 30 条 · 禁止行为](条文补录001.lean#L787) · [第 31 条 · 列举前两项分别核对](条文补录6101.lean#L130) · [第 32 条 · 并列行为核对](条文补录2301.lean#L124) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 34 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 35 条 · 义务](行为规范001.lean#L398) · [第 36 条 · 义务](行为规范001.lean#L402) · [第 37 条 · 义务](行为规范001.lean#L406) · [第 38 条 · 阶段义务](条文补录501.lean#L288) · [第 39 条 · 阶段义务](条文补录501.lean#L301) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 41 条 · 期限余量](数值规则.lean#L118) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 43 条 · 罚款区间](条文补录001.lean#L805) · [第 44 条 · 罚款区间](条文补录001.lean#L818) · [第 45 条 · 罚款区间](条文补录001.lean#L831) · [第 46 条 · 罚款区间](条文补录001.lean#L852) · [第 47 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 48 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 49 条 · 可选行为逐份记录核对](条文补录9101.lean#L120) · [第 50 条 · 可选参照与事项核对](条文补录8501.lean#L95) · [第 51 条 · 何时开始施行](条文补录14201.lean#L225) |
| [呼和浩特市城市公共汽车客运管理条例](原文/呼和浩特市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [第 5 条 · 并列原则核对](条文补录1401.lean#L143) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 7 条 · 义务](行为规范001.lean#L413) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 9 条 · 义务](行为规范001.lean#L417) · [第 10 条 · 义务](行为规范001.lean#L421) · [第 11 条 · 协调关系核对](条文补录2701.lean#L77) · [第 12 条 · 必经手续要求](条文补录3501.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L425) · [第 14 条 · 依规办理核对](条文补录3801.lean#L54) · [第 15 条 · 义务](行为规范001.lean#L429) · [第 16 条 · 条件义务](条文补录401.lean#L262) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [18](呼和浩特市城市公共汽车客运管理条例.lean#L11) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 20 条 · 期限余量](数值规则.lean#L132) · [第 21 条 · 分项义务](条文补录301.lean#L189) · [第 22 条 · 分项义务](条文补录301.lean#L214) · [第 23 条 · 规定要求核对](条文补录1401.lean#L156) · [第 24 条 · 分项义务](条文补录301.lean#L236) · [第 25 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 26 条 · 任一情形](条文补录001.lean#L865) · [27](呼和浩特市城市公共汽车客运管理条例.lean#L35) · [第 28 条 · 义务](行为规范001.lean#L433) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 30 条 · 分项禁止](条文补录301.lean#L257) · [第 31 条 · 罚款区间](条文补录001.lean#L881) · [第 32 条 · 罚款区间](条文补录001.lean#L894) · [第 33 条 · 罚款区间](条文补录001.lean#L910) · [第 34 条 · 罚款区间](条文补录001.lean#L923) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 可选行为逐份记录核对](条文补录9101.lean#L138) · [第 37 条 · 可选参照与事项核对](条文补录8501.lean#L109) · [第 38 条 · 何时开始施行](条文补录14201.lean#L239) |
| [呼和浩特市城市房地产交易管理条例](原文/呼和浩特市城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 直接负责事项](条文补录801.lean#L206) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 5 条 · 适用语境与行使权利](条文补录13801.lean#L79) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 8 条 · 阶段义务](条文补录501.lean#L314) · [9](呼和浩特市城市房地产交易管理条例.lean#L11) · [第 10 条 · 日数余量](条文补录001.lean#L938) · [第 11 条 · 并列义务](条文补录401.lean#L275) · [第 12 条 · 主语或事项与履行记录](条文补录14202.lean#L12) · [第 13 条 · 登记备案要求](条文补录2401.lean#L102) · [第 14 条 · 条件义务](条文补录401.lean#L288) · [第 15 条 · 适用语境与禁止行为](条文补录13801.lean#L96) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 17 条 · 清单义务适用](条文补录2001.lean#L111) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 19 条 · 办理场合下的义务记录](条文补录12301.lean#L13) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 21 条 · 列举情形之一](条文补录301.lean#L276) · [22](呼和浩特市城市房地产交易管理条例.lean#L32) · [第 23 条 · 参照事件与行动次序核对](条文补录8201.lean#L41) · [第 24 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 25 条 · 全部条件](条文补录001.lean#L952) · [第 26 条 · 期限余量](数值规则.lean#L146) · [第 27 条 · 义务](行为规范001.lean#L440) · [第 28 条 · 监督主体与受监督对象](条文补录23201.lean#L71) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 30 条 · 登记备案要求](条文补录2401.lean#L115) · [第 31 条 · 禁止行为](条文补录001.lean#L968) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 35 条 · 可选参照与事项核对](条文补录8501.lean#L123) · [第 36 条 · 何时开始施行](条文补录18101.lean#L14) |
| [呼和浩特市城市排水管理条例](原文/呼和浩特市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 地域和事项](条文补录301.lean#L297) · [4](呼和浩特市城市排水管理条例.lean#L11) · [第 5 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 9 条 · 条件义务](条文补录401.lean#L301) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 15 条 · 并列义务](条文补录401.lean#L314) · [第 16 条 · 分项义务](条文补录301.lean#L313) · [第 17 条 · 义务](行为规范001.lean#L447) · [第 18 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [19](呼和浩特市城市排水管理条例.lean#L27) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L125) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 22 条 · 义务接收对象核对](条文补录2901.lean#L110) · [第 23 条 · 及时办理](条文补录1201.lean#L208) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 26 条 · 罚款区间](数值规则.lean#L160) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 29 条 · 何时开始施行](条文补录14201.lean#L253) |
| [呼和浩特市城市绿化条例](原文/呼和浩特市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 事前履责分支核对](条文补录3701.lean#L180) · [第 9 条 · 规划方案核对](条文补录1401.lean#L169) · [10](呼和浩特市城市绿化条例.lean#L60) · [第 11 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 14 条 · 数量下限](条文补录101.lean#L399) · [第 15 条 · 并列原则核对](条文补录1401.lean#L182) · [第 16 条 · 两项明确义务](条文补录601.lean#L274) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 18 条 · 义务](行为规范001.lean#L454) · [第 19 条 · 鼓励事项](条文补录1501.lean#L138) · [第 20 条 · 与字限定与同案行为核对](条文补录8101.lean#L146) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 条件义务](条文补录401.lean#L327) · [第 26 条 · 期限余量](数值规则.lean#L173) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 28 条 · 任一情形](条文补录001.lean#L986) · [第 29 条 · 任一情形](条文补录001.lean#L1003) · [第 30 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 31 条 · 禁止行为](条文补录001.lean#L1021) · [第 32 条 · 日数余量](条文补录001.lean#L1044) · [第 33 条 · 条件义务](条文补录401.lean#L340) · [第 34 条 · 组织实施主体](条文补录2201.lean#L168) · [第 35 条 · 并列行为核对](条文补录2301.lean#L138) · [第 36 条 · 义务和义务分句分别核对](条文补录14204.lean#L28) · [第 37 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 39 条 · 层级职责核对](条文补录4701.lean#L43) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 41 条 · 条件义务](条文补录401.lean#L353) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [44](呼和浩特市城市绿化条例.lean#L11) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 46 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 47 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 48 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 49 条 · 责令事项及前提核对](条文补录13701.lean#L137) · [第 50 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 51 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 52 条 · 罚款区间](条文补录001.lean#L1057) · [第 53 条 · 罚款区间](条文补录001.lean#L1070) · [第 54 条 · 责令事项及前提核对](条文补录13701.lean#L191) · [第 55 条 · 责令事项及前提核对](条文补录13701.lean#L209) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 57 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 58 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [59](呼和浩特市城市绿化条例.lean#L27) · [第 60 条 · 何时开始施行](条文补录14201.lean#L267) |
| [呼和浩特市城市道路设施管理条例](原文/呼和浩特市城市道路设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L46) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 6 条 · 层级履行核对](条文补录4701.lean#L58) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L461) · [第 9 条 · 义务](行为规范001.lean#L465) · [第 10 条 · 条件义务](条文补录401.lean#L366) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 13 条 · 阶段义务](条文补录501.lean#L327) · [第 14 条 · 条件禁止](条文补录401.lean#L379) · [第 15 条 · 义务](行为规范001.lean#L469) · [第 16 条 · 并列行为核对](条文补录2301.lean#L152) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 18 条 · 阶段义务](条文补录501.lean#L340) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 20 条 · 禁止行为](条文补录001.lean#L1083) · [第 21 条 · 条件义务](条文补录401.lean#L392) · [第 22 条 · 条件义务](条文补录401.lean#L405) · [第 23 条 · 日数余量](条文补录001.lean#L1101) · [24](呼和浩特市城市道路设施管理条例.lean#L11) · [第 25 条 · 分句条件义务](条文补录601.lean#L287) · [第 26 条 · 工作日数余量](条文补录001.lean#L1121) · [第 27 条 · 比例下限](条文补录101.lean#L413) · [第 28 条 · 并列行为核对](条文补录2301.lean#L166) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 31 条 · 罚款区间](条文补录001.lean#L1134) · [第 32 条 · 限期指令核对](条文补录2601.lean#L68) · [第 33 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L47) · [第 34 条 · 罚款区间](数值规则.lean#L188) · [35](呼和浩特市城市道路设施管理条例.lean#L27) · [第 36 条 · 罚款区间](条文补录001.lean#L1147) · [第 37 条 · 罚款区间](条文补录001.lean#L1160) · [第 38 条 · 罚款上限](条文补录101.lean#L427) · [第 39 条 · 罚款上限](条文补录101.lean#L442) · [第 40 条 · 罚款区间](条文补录001.lean#L1178) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L193) · [第 43 条 · 何时开始施行](条文补录14201.lean#L281) |
| [呼和浩特市基本菜田保护条例](原文/呼和浩特市基本菜田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L333) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L476) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L194) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 11 条 · 分句条件义务](条文补录601.lean#L326) · [第 12 条 · 义务](行为规范001.lean#L480) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 15 条 · 义务](行为规范001.lean#L484) · [第 16 条 · 条件义务](条文补录401.lean#L418) · [第 17 条 · 完整前件与排除分支](条文补录13201.lean#L11) · [第 18 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [19](呼和浩特市基本菜田保护条例.lean#L11) · [第 20 条 · 依法办理主体核对](条文补录5501.lean#L26) · [21](呼和浩特市基本菜田保护条例.lean#L36) · [第 22 条 · 责令事项核对](条文补录2601.lean#L82) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 24 条 · 明示途径核对](条文补录2701.lean#L103) · [第 25 条 · 罚款上限](条文补录101.lean#L453) · [第 26 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 27 条 · 赔偿和致损归属核对](条文补录13701.lean#L227) · [第 28 条 · 罚款区间](数值规则.lean#L201) · [第 29 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 31 条 · 何时开始施行](条文补录14201.lean#L295) |
| [呼和浩特市大气污染防治条例](原文/呼和浩特市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L349) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 公示公开要求](条文补录2401.lean#L128) · [第 6 条 · 职责分工事项](条文补录801.lean#L251) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L491) · [第 10 条 · 及时办理](条文补录1201.lean#L234) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 12 条 · 分句条件义务](条文补录601.lean#L352) · [第 13 条 · 主体权利行使](条文补录901.lean#L220) · [第 14 条 · 层级职责核对](条文补录4701.lean#L73) · [第 15 条 · 义务](行为规范001.lean#L495) · [第 16 条 · 办理程度核对](条文补录2501.lean#L182) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 18 条 · 义务](行为规范001.lean#L499) · [第 19 条 · 义务](行为规范001.lean#L503) · [第 20 条 · 普遍禁止](条文补录701.lean#L79) · [第 21 条 · 主体许可行为](条文补录901.lean#L233) · [第 22 条 · 并列行为核对](条文补录2301.lean#L180) · [第 23 条 · 分句条件禁止](条文补录601.lean#L365) · [第 24 条 · 鼓励事项](条文补录1501.lean#L152) · [第 25 条 · 义务](行为规范001.lean#L507) · [第 26 条 · 分句条件义务](条文补录601.lean#L378) · [第 27 条 · 义务](行为规范001.lean#L511) · [第 28 条 · 义务](行为规范001.lean#L515) · [第 29 条 · 数量下限](条文补录101.lean#L464) · [30](呼和浩特市大气污染防治条例.lean#L11) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 32 条 · 义务](行为规范001.lean#L519) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 34 条 · 多项原则分项复核](条文补录5901.lean#L56) · [35](呼和浩特市大气污染防治条例.lean#L27) · [36](呼和浩特市大气污染防治条例.lean#L55) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 38 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 39 条 · 处理依据转引核对](条文补录13701.lean#L245) · [第 40 条 · 罚款区间](数值规则.lean#L214) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 42 条 · 何时开始施行](条文补录14201.lean#L309) |
| [呼和浩特市大青山前坡生态保护条例](原文/呼和浩特市大青山前坡生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 10 条 · 义务](行为规范001.lean#L526) · [第 11 条 · 条件义务](条文补录401.lean#L431) · [第 12 条 · 条件义务](条文补录401.lean#L444) · [第 13 条 · 清单禁止适用](条文补录2001.lean#L139) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [18](呼和浩特市大青山前坡生态保护条例.lean#L11) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L267) · [21](呼和浩特市大青山前坡生态保护条例.lean#L26) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 23 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 24 条 · 规定要求核对](条文补录1401.lean#L195) · [第 25 条 · 明示途径核对](条文补录2701.lean#L116) · [第 26 条 · 罚款区间](条文补录001.lean#L1191) · [第 27 条 · 罚款区间](条文补录001.lean#L1204) · [第 28 条 · 罚款区间](数值规则.lean#L227) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 30 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 31 条 · 何时开始施行](条文补录14201.lean#L323) |
| [呼和浩特市大黑河郊野公园生态保护条例](原文/呼和浩特市大黑河郊野公园生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [3](呼和浩特市大黑河郊野公园生态保护条例.lean#L68) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 直接负责事项](条文补录801.lean#L296) · [第 7 条 · 并列义务](条文补录401.lean#L457) · [第 8 条 · 加强工作](条文补录1701.lean#L77) · [第 9 条 · 权利行使对象核对](条文补录2901.lean#L124) · [第 10 条 · 义务](行为规范001.lean#L533) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 12 条 · 清单禁止适用](条文补录2001.lean#L153) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 14 条 · 条件义务](条文补录401.lean#L470) · [第 15 条 · 义务](行为规范001.lean#L537) · [第 16 条 · 禁止行为](条文补录001.lean#L1218) · [17](呼和浩特市大黑河郊野公园生态保护条例.lean#L11) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 19 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L541) · [第 22 条 · 义务](行为规范001.lean#L545) · [23](呼和浩特市大黑河郊野公园生态保护条例.lean#L34) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 25 条 · 分句条件义务](条文补录601.lean#L391) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 28 条 · 处理依据转引核对](条文补录13701.lean#L263) · [第 29 条 · 罚款区间](条文补录001.lean#L1243) · [第 30 条 · 罚款区间](数值规则.lean#L240) · [第 31 条 · 任一情形](条文补录001.lean#L1257) · [第 32 条 · 何时开始施行](条文补录14201.lean#L337) |
| [呼和浩特市实施《中华人民共和国工会法》办法](原文/呼和浩特市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b) | 32 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L326) · [第 2 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 3 条 · 支持职责核对](条文补录2801.lean#L195) · [第 4 条 · 分项义务](条文补录301.lean#L365) · [第 5 条 · 普遍禁止](条文补录701.lean#L92) · [第 6 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 7 条 · 主体许可行为](条文补录901.lean#L246) · [第 8 条 · 禁止](行为规范001.lean#L72) · [第 9 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [10](呼和浩特市实施《中华人民共和国工会法》办法.lean#L11) · [第 11 条 · 可选行为记录](条文补录9901.lean#L183) · [第 12 条 · 可选事项正反记录核对](条文补录9701.lean#L392) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 14 条 · 阶段义务](条文补录501.lean#L353) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [16](呼和浩特市实施《中华人民共和国工会法》办法.lean#L60) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [18](呼和浩特市实施《中华人民共和国工会法》办法.lean#L28) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 20 条 · 依规办理核对](条文补录3801.lean#L96) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 22 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 23 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 25 条 · 分项义务](条文补录301.lean#L385) · [第 26 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L281) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 32 条 · 何时开始施行](条文补录18101.lean#L28) |
| [呼和浩特市客运出租汽车管理条例](原文/呼和浩特市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L406) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 义务](行为规范001.lean#L552) · [第 6 条 · 主语或事项与履行记录](条文补录14202.lean#L30) · [第 7 条 · 义务](行为规范001.lean#L556) · [第 8 条 · 义务](行为规范001.lean#L560) · [第 9 条 · 制定编制主体](条文补录2201.lean#L181) · [第 10 条 · 日数余量](条文补录001.lean#L1274) · [第 11 条 · 可选办理方式](条文补录3101.lean#L278) · [第 12 条 · 清单义务适用](条文补录2001.lean#L167) · [第 13 条 · 任一情形](条文补录001.lean#L1287) · [第 14 条 · 列举情形之一](条文补录301.lean#L423) · [第 15 条 · 分项义务](条文补录301.lean#L444) · [16](呼和浩特市客运出租汽车管理条例.lean#L11) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 19 条 · 条件许可行为](条文补录901.lean#L259) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L198) · [第 21 条 · 分项义务](条文补录301.lean#L468) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L215) · [第 23 条 · 分项义务](条文补录301.lean#L488) · [第 24 条 · 任一情形](条文补录001.lean#L1304) · [第 25 条 · 任一情形](条文补录001.lean#L1326) · [第 26 条 · 规定要求核对](条文补录1401.lean#L208) · [27](呼和浩特市客运出租汽车管理条例.lean#L68) · [第 28 条 · 义务](行为规范001.lean#L564) · [第 29 条 · 义务](行为规范001.lean#L568) · [第 30 条 · 义务](行为规范001.lean#L572) · [第 31 条 · 义务](行为规范001.lean#L576) · [第 32 条 · 义务](行为规范001.lean#L580) · [第 33 条 · 义务](行为规范001.lean#L584) · [34](呼和浩特市客运出租汽车管理条例.lean#L36) · [第 35 条 · 义务](行为规范001.lean#L588) · [第 36 条 · 义务](行为规范001.lean#L592) · [第 37 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 38 条 · 条件义务](条文补录401.lean#L483) · [第 39 条 · 罚款区间](条文补录001.lean#L1342) · [第 40 条 · 罚款区间](条文补录001.lean#L1360) · [第 41 条 · 罚款区间](条文补录001.lean#L1373) · [第 42 条 · 罚款区间](条文补录001.lean#L1386) · [第 43 条 · 限期指令核对](条文补录2601.lean#L96) · [第 44 条 · 罚款区间](数值规则.lean#L253) · [第 45 条 · 任一情形](条文补录001.lean#L1401) · [第 46 条 · 罚款区间](条文补录001.lean#L1418) · [第 47 条 · 罚款区间](条文补录001.lean#L1439) · [第 48 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 49 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 50 条 · 何时开始施行](条文补录14201.lean#L351) |
| [呼和浩特市就业促进条例](原文/呼和浩特市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L518) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 4 条 · 鼓励事项](条文补录1501.lean#L166) · [第 5 条 · 并列三项任务](条文补录1101.lean#L169) · [第 6 条 · 职责分工事项](条文补录801.lean#L326) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L222) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 11 条 · 工作措施与目标分列核对](条文补录14203.lean#L31) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 13 条 · 工作措施与目标分列核对](条文补录14203.lean#L50) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 15 条 · 并列两项任务](条文补录1101.lean#L182) · [第 16 条 · 加强工作](条文补录1701.lean#L90) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [22](呼和浩特市就业促进条例.lean#L11) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 25 条 · 并列四项任务](条文补录1101.lean#L195) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 27 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 29 条 · 分句条件义务](条文补录601.lean#L404) · [第 30 条 · 条件义务](条文补录401.lean#L496) · [第 31 条 · 职责分工事项](条文补录801.lean#L341) · [第 32 条 · 如实提供](条文补录1201.lean#L260) · [第 33 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 35 条 · 制度建设动作核对](条文补录7201.lean#L86) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 38 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 39 条 · 实际情况和需要核对](条文补录7401.lean#L56) · [第 40 条 · 结合特定情况办理](条文补录1801.lean#L90) · [第 41 条 · 加强工作](条文补录1701.lean#L103) · [第 42 条 · 数量下限](条文补录101.lean#L478) · [第 43 条 · 阶段义务](条文补录501.lean#L366) · [第 44 条 · 并列三项任务](条文补录1101.lean#L208) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 46 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 47 条 · 前件合读与禁止行为](条文补录15301.lean#L209) · [48](呼和浩特市就业促进条例.lean#L33) · [第 49 条 · 并列两项任务](条文补录1101.lean#L221) · [第 50 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 51 条 · 并列义务](条文补录401.lean#L509) · [第 52 条 · 加强工作](条文补录1701.lean#L116) · [第 53 条 · 加强工作](条文补录1701.lean#L129) · [第 54 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 56 条 · 处理依据转引核对](条文补录13701.lean#L299) · [第 57 条 · 何时开始施行](条文补录001.lean#L1453) |
| [呼和浩特市废弃食用油脂管理条例](原文/呼和浩特市废弃食用油脂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [2](呼和浩特市废弃食用油脂管理条例.lean#L11) · [3](呼和浩特市废弃食用油脂管理条例.lean#L34) · [第 4 条 · 职责分工事项](条文补录801.lean#L356) · [第 5 条 · 义务](行为规范001.lean#L599) · [第 6 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 7 条 · 分项义务](条文补录301.lean#L534) · [第 8 条 · 禁止行为](条文补录001.lean#L1466) · [第 9 条 · 分项义务](条文补录301.lean#L553) · [第 10 条 · 禁止行为](条文补录001.lean#L1482) · [第 11 条 · 罚款区间](条文补录001.lean#L1498) · [第 12 条 · 罚款区间](数值规则.lean#L266) · [第 13 条 · 罚款区间](条文补录001.lean#L1517) · [第 14 条 · 任一情形](条文补录001.lean#L1530) · [第 15 条 · 何时开始施行](条文补录14201.lean#L365) |
| [呼和浩特市建设工程招标投标管理条例](原文/呼和浩特市建设工程招标投标管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L574) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 7 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 8 条 · 禁止](行为规范001.lean#L606) · [第 9 条 · 条件权利行使](条文补录901.lean#L272) · [第 10 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L284) · [第 12 条 · 条件义务](条文补录401.lean#L522) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 14 条 · 条件禁止](条文补录401.lean#L535) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 17 条 · 任一情形](条文补录001.lean#L1547) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 20 条 · 事前授权分支核对](条文补录3701.lean#L250) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 22 条 · 任一情形](条文补录001.lean#L1565) · [第 23 条 · 禁止行为](条文补录001.lean#L1582) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L227) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [28](呼和浩特市建设工程招标投标管理条例.lean#L11) · [第 29 条 · 禁止行为](条文补录001.lean#L1600) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 32 条 · 可选行为记录](条文补录9901.lean#L202) · [第 33 条 · 阶段义务](条文补录501.lean#L379) · [第 34 条 · 条件下的义务与禁止](条文补录601.lean#L417) · [第 35 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L30) · [第 36 条 · 数量上限](条文补录101.lean#L491) · [第 37 条 · 鼓励事项](条文补录1501.lean#L180) · [第 38 条 · 清单义务适用](条文补录2001.lean#L181) · [第 39 条 · 日数余量](条文补录001.lean#L1621) · [第 40 条 · 期限余量](数值规则.lean#L283) · [41](呼和浩特市建设工程招标投标管理条例.lean#L27) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 43 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 44 条 · 任一情形](条文补录001.lean#L1636) · [第 45 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 46 条 · 按项核对明列职责](条文补录9301.lean#L301) · [第 47 条 · 处理依据转引核对](条文补录13701.lean#L317) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 50 条 · 何时开始施行](条文补录001.lean#L1655) |
| [呼和浩特市房屋使用安全管理条例](原文/呼和浩特市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 6 条 · 义务](行为规范001.lean#L613) · [第 7 条 · 分句条件义务](条文补录601.lean#L430) · [8](呼和浩特市房屋使用安全管理条例.lean#L11) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 10 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 11 条 · 条件义务](条文补录401.lean#L548) · [第 12 条 · 分句条件义务](条文补录601.lean#L443) · [第 13 条 · 及时办理](条文补录1201.lean#L273) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 15 条 · 条件许可行为](条文补录901.lean#L285) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 19 条 · 分句条件义务](条文补录601.lean#L456) · [第 20 条 · 阶段义务](条文补录501.lean#L392) · [第 21 条 · 阶段义务](条文补录501.lean#L405) · [第 22 条 · 期限余量](数值规则.lean#L298) · [第 23 条 · 条件权利行使](条文补录901.lean#L298) · [第 24 条 · 及时办理](条文补录1201.lean#L286) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 26 条 · 备案报送路径与载明机关](条文补录14804.lean#L10) · [第 27 条 · 条件下的两项禁止](条文补录601.lean#L469) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 29 条 · 条件许可行为](条文补录901.lean#L311) · [30](呼和浩特市房屋使用安全管理条例.lean#L26) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 32 条 · 义务](行为规范001.lean#L617) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 34 条 · 列举情形之一](条文补录301.lean#L590) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 37 条 · 分项义务](条文补录301.lean#L609) · [第 38 条 · 分项义务](条文补录301.lean#L633) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 40 条 · 义务](行为规范001.lean#L621) · [第 41 条 · 责令事项及前提核对](条文补录13701.lean#L335) · [第 42 条 · 及时办理](条文补录1201.lean#L299) · [第 43 条 · 罚款区间](条文补录001.lean#L1668) · [第 44 条 · 罚款区间](条文补录001.lean#L1682) · [第 45 条 · 罚款区间](条文补录001.lean#L1695) · [第 46 条 · 罚款区间](条文补录001.lean#L1712) · [第 47 条 · 罚款区间](条文补录001.lean#L1725) · [第 48 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L28) · [第 49 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 50 条 · 何时开始施行](条文补录14201.lean#L379) |
| [呼和浩特市接诉即办工作条例](原文/呼和浩特市接诉即办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 4 条 · 层级职责核对](条文补录4701.lean#L88) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 7 条 · 明示途径核对](条文补录2701.lean#L155) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 9 条 · 可选手段及所属事项核对](条文补录9001.lean#L41) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 11 条 · 触发事实下的可选路径记录](条文补录12301.lean#L30) · [12](呼和浩特市接诉即办工作条例.lean#L61) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L335) · [16](呼和浩特市接诉即办工作条例.lean#L11) · [第 17 条 · 分句条件义务](条文补录601.lean#L482) · [第 18 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 19 条 · 义务](行为规范001.lean#L79) · [第 20 条 · 及时办理](条文补录1201.lean#L312) · [第 21 条 · 阶段义务](条文补录501.lean#L418) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L311) · [23](呼和浩特市接诉即办工作条例.lean#L35) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 25 条 · 周期办理](条文补录1201.lean#L325) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L352) · [第 27 条 · 办理程度核对](条文补录2501.lean#L234) · [第 28 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [第 29 条 · 义务](行为规范001.lean#L83) · [第 30 条 · 及时办理](条文补录1201.lean#L338) · [第 31 条 · 及时办理](条文补录1201.lean#L351) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 33 条 · 征求职责核对](条文补录2801.lean#L208) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L124) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 37 条 · 何时开始施行](条文补录14201.lean#L393) |
| [呼和浩特市文明行为促进条例](原文/呼和浩特市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 6 条 · 办理程度核对](条文补录2501.lean#L247) · [第 7 条 · 义务](行为规范001.lean#L90) · [8](呼和浩特市文明行为促进条例.lean#L11) · [9](呼和浩特市文明行为促进条例.lean#L36) · [第 10 条 · 分句条件义务](条文补录601.lean#L495) · [第 11 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 12 条 · 分句条件禁止](条文补录601.lean#L508) · [第 13 条 · 首项核对办理规定](条文补录17501.lean#L33) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 15 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L88) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 19 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 23 条 · 结合特定情况办理](条文补录1801.lean#L103) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 28 条 · 并列两项任务](条文补录1101.lean#L234) · [第 29 条 · 义务](行为规范001.lean#L94) · [第 30 条 · 组织开展活动](条文补录1701.lean#L142) · [第 31 条 · 制定文件](条文补录1601.lean#L363) · [第 32 条 · 鼓励事项](条文补录1501.lean#L194) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 34 条 · 义务](行为规范001.lean#L98) · [第 35 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 36 条 · 何时开始施行](条文补录14201.lean#L407) |
| [呼和浩特市旅游管理条例](原文/呼和浩特市旅游管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L656) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 7 条 · 协调关系核对](条文补录2701.lean#L168) · [第 8 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 11 条 · 义务](行为规范001.lean#L628) · [第 12 条 · 义务](行为规范001.lean#L632) · [第 13 条 · 主体许可行为](条文补录901.lean#L324) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L148) · [第 17 条 · 条件禁止](条文补录401.lean#L561) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 19 条 · 条件许可行为](条文补录901.lean#L337) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L152) · [第 21 条 · 义务](行为规范001.lean#L636) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L166) · [第 24 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L102) · [第 25 条 · 义务](行为规范001.lean#L640) · [第 26 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 29 条 · 工作日数余量](条文补录001.lean#L1738) · [第 30 条 · 日数余量](条文补录001.lean#L1751) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L369) · [33](呼和浩特市旅游管理条例.lean#L11) · [第 34 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L182) · [第 35 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L1765) · [第 37 条 · 罚款区间](条文补录001.lean#L1782) · [第 38 条 · 罚款区间](条文补录001.lean#L1798) · [第 39 条 · 罚款区间](数值规则.lean#L312) · [第 40 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [41](呼和浩特市旅游管理条例.lean#L30) · [第 42 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 43 条 · 何时开始施行](条文补录14201.lean#L421) |
| [呼和浩特市村庄集镇规划建设管理条例](原文/呼和浩特市村庄集镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 6 条 · 规划方案核对](条文补录1401.lean#L234) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 10 条 · 并列工作原则逐项记录](条文补录11101.lean#L63) · [第 11 条 · 办理程度核对](条文补录2501.lean#L260) · [12](呼和浩特市村庄集镇规划建设管理条例.lean#L11) · [第 13 条 · 分项义务](条文补录301.lean#L672) · [第 14 条 · 条件义务](条文补录401.lean#L574) · [第 15 条 · 全部条件](条文补录001.lean#L1815) · [16](呼和浩特市村庄集镇规划建设管理条例.lean#L65) · [第 17 条 · 规划方案核对](条文补录1401.lean#L247) · [第 18 条 · 清单义务适用](条文补录2001.lean#L195) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L70) · [20](呼和浩特市村庄集镇规划建设管理条例.lean#L26) · [21](呼和浩特市村庄集镇规划建设管理条例.lean#L79) · [22](呼和浩特市村庄集镇规划建设管理条例.lean#L95) · [第 23 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 26 条 · 事前手续条件分支](条文补录3501.lean#L55) · [第 27 条 · 办理管理主体](条文补录2201.lean#L194) · [第 28 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L31) · [第 29 条 · 条件义务](条文补录401.lean#L587) · [第 30 条 · 义务](行为规范001.lean#L647) · [第 31 条 · 义务](行为规范001.lean#L651) · [第 32 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 35 条 · 责令事项及前提核对](条文补录13701.lean#L353) · [第 36 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 37 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 40 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 41 条 · 何时开始施行](条文补录14201.lean#L435) |
| [呼和浩特市残疾人保障条例](原文/呼和浩特市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 4 条 · 义务](行为规范001.lean#L105) · [第 5 条 · 义务](行为规范001.lean#L109) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 9 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 10 条 · 义务](行为规范001.lean#L113) · [第 11 条 · 义务](行为规范001.lean#L117) · [第 12 条 · 条件义务](条文补录401.lean#L600) · [第 13 条 · 义务](行为规范001.lean#L121) · [第 14 条 · 义务](行为规范001.lean#L125) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [18](呼和浩特市残疾人保障条例.lean#L11) · [第 19 条 · 禁止](行为规范001.lean#L129) · [第 20 条 · 义务](行为规范001.lean#L133) · [21](呼和浩特市残疾人保障条例.lean#L36) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L100) · [23](呼和浩特市残疾人保障条例.lean#L63) · [24](呼和浩特市残疾人保障条例.lean#L81) · [第 25 条 · 逐项权利行使核对](条文补录7901.lean#L12) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 28 条 · 并列行为核对](条文补录2301.lean#L194) · [第 29 条 · 条件权利行使](条文补录901.lean#L350) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 31 条 · 何时开始施行](条文补录14201.lean#L452) |
| [呼和浩特市殡葬管理条例](原文/呼和浩特市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L691) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 9 条 · 义务](行为规范001.lean#L658) · [第 10 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 13 条 · 标准规范核对](条文补录1401.lean#L260) · [第 14 条 · 期限余量](数值规则.lean#L325) · [第 15 条 · 普遍禁止](条文补录701.lean#L118) · [第 16 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 18 条 · 禁止行为](条文补录001.lean#L1831) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 20 条 · 条件义务](条文补录401.lean#L613) · [21](呼和浩特市殡葬管理条例.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L662) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 24 条 · 义务](行为规范001.lean#L666) · [第 25 条 · 义务](行为规范001.lean#L670) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 27 条 · 办理程度核对](条文补录2501.lean#L286) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 29 条 · 义务](行为规范001.lean#L674) · [第 30 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 31 条 · 阶段禁止](条文补录501.lean#L431) · [第 32 条 · 义务](行为规范001.lean#L678) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 34 条 · 义务和禁令分句分别核对](条文补录14204.lean#L44) · [第 35 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L682) · [第 37 条 · 批准或同意等前提](条文补录501.lean#L444) · [第 38 条 · 义务](行为规范001.lean#L686) · [第 39 条 · 日数余量](条文补录001.lean#L1847) · [第 40 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 42 条 · 履行方式限定核对](条文补录6201.lean#L42) · [43](呼和浩特市殡葬管理条例.lean#L33) · [第 44 条 · 办理程度核对](条文补录2501.lean#L299) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L371) · [第 46 条 · 罚款区间](条文补录001.lean#L1860) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 48 条 · 罚款上限](条文补录101.lean#L504) · [第 49 条 · 罚款区间](条文补录001.lean#L1873) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 51 条 · 倍数罚款](条文补录101.lean#L515) · [第 52 条 · 倍数罚款](条文补录101.lean#L530) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 54 条 · 可选行为逐份记录核对](条文补录9101.lean#L300) · [第 55 条 · 何时开始施行](条文补录001.lean#L1886) |
| [呼和浩特市气象条例](原文/呼和浩特市气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0) | 29 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 5 条 · 加强工作](条文补录1701.lean#L168) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L693) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 11 条 · 普遍禁止](条文补录701.lean#L131) · [第 12 条 · 明示途径核对](条文补录2701.lean#L194) · [第 13 条 · 标准规范核对](条文补录1401.lean#L273) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L390) · [15](呼和浩特市气象条例.lean#L11) · [16](呼和浩特市气象条例.lean#L30) · [第 17 条 · 加强工作](条文补录1701.lean#L181) · [第 18 条 · 鼓励事项](条文补录1501.lean#L222) · [第 19 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 20 条 · 义务](行为规范001.lean#L697) · [第 21 条 · 加强工作](条文补录1701.lean#L194) · [第 22 条 · 明示的遵守事项与依据](条文补录25501.lean#L9) · [第 23 条 · 规定要求核对](条文补录1401.lean#L286) · [第 24 条 · 普遍禁止](条文补录701.lean#L144) · [第 25 条 · 并列义务](条文补录401.lean#L626) · [第 26 条 · 处理依据转引核对](条文补录13701.lean#L389) · [第 27 条 · 罚款区间](数值规则.lean#L340) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 29 条 · 何时开始施行](条文补录14201.lean#L466) |
| [呼和浩特市水土保持条例](原文/呼和浩特市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889) | 30 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [3](呼和浩特市水土保持条例.lean#L65) · [第 4 条 · 加强工作](条文补录1701.lean#L207) · [第 5 条 · 职责分工事项](条文补录801.lean#L431) · [第 6 条 · 通过字限定与同案行为核对](条文补录8101.lean#L161) · [第 7 条 · 并列义务](条文补录401.lean#L639) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 征求职责核对](条文补录2801.lean#L234) · [第 11 条 · 并列工作原则逐项记录](条文补录11101.lean#L80) · [第 12 条 · 并列公开核对](条文补录2301.lean#L208) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 14 条 · 清单义务适用](条文补录2001.lean#L209) · [15](呼和浩特市水土保持条例.lean#L89) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 18 条 · 禁止](行为规范001.lean#L704) · [第 19 条 · 及时办理](条文补录1201.lean#L377) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [21](呼和浩特市水土保持条例.lean#L11) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 23 条 · 并列两项任务](条文补录1101.lean#L247) · [第 24 条 · 加强工作](条文补录1701.lean#L220) · [第 25 条 · 期限余量](数值规则.lean#L355) · [第 26 条 · 标准规范核对](条文补录1401.lean#L299) · [第 27 条 · 加强工作](条文补录1701.lean#L233) · [28](呼和浩特市水土保持条例.lean#L38) · [第 29 条 · 列举行为行政处分核对](条文补录3401.lean#L54) · [第 30 条 · 何时开始施行](条文补录14201.lean#L480) |
| [呼和浩特市水资源管理条例](原文/呼和浩特市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L707) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 加强工作](条文补录1701.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 并列两项任务](条文补录1101.lean#L260) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 9 条 · 规划方案核对](条文补录1401.lean#L312) · [第 10 条 · 阶段义务](条文补录501.lean#L457) · [第 11 条 · 条件禁止](条文补录401.lean#L652) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L312) · [第 13 条 · 会同办理](条文补录1201.lean#L390) · [第 14 条 · 并列行为核对](条文补录2301.lean#L222) · [第 15 条 · 义务](行为规范001.lean#L711) · [第 16 条 · 明示途径核对](条文补录2701.lean#L207) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L325) · [第 18 条 · 组织实施主体](条文补录2201.lean#L207) · [第 19 条 · 义务](行为规范001.lean#L715) · [第 20 条 · 义务](行为规范001.lean#L719) · [第 21 条 · 禁止行为与对象同案核对](条文补录7601.lean#L268) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 23 条 · 条件义务](条文补录401.lean#L665) · [第 24 条 · 两项禁止](条文补录601.lean#L547) · [第 25 条 · 加强工作](条文补录1701.lean#L259) · [第 26 条 · 分句条件义务](条文补录601.lean#L560) · [第 27 条 · 前件合读与禁止行为](条文补录15301.lean#L353) · [第 28 条 · 义务](行为规范001.lean#L723) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L338) · [第 30 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 31 条 · 加强工作](条文补录1701.lean#L272) · [32](呼和浩特市水资源管理条例.lean#L11) · [33](呼和浩特市水资源管理条例.lean#L37) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 35 条 · 直接负责事项](条文补录801.lean#L461) · [第 36 条 · 普遍禁止](条文补录701.lean#L157) · [第 37 条 · 条件义务](条文补录401.lean#L678) · [第 38 条 · 及时办理](条文补录1201.lean#L403) · [第 39 条 · 义务](行为规范001.lean#L727) · [第 40 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 41 条 · 并列两项任务](条文补录1101.lean#L273) · [第 42 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 43 条 · 对字限定与同案行为核对](条文补录8101.lean#L176) · [第 44 条 · 禁止事项正反记录核对](条文补录9701.lean#L572) · [第 45 条 · 结合情形核对](条文补录2701.lean#L220) · [第 46 条 · 处理依据转引核对](条文补录13701.lean#L407) · [第 47 条 · 罚款区间](数值规则.lean#L372) · [第 48 条 · 罚款区间](条文补录001.lean#L1899) · [第 49 条 · 罚款区间](条文补录001.lean#L1912) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 51 条 · 何时开始施行](条文补录001.lean#L1925) |
| [呼和浩特市海绵城市建设管理条例](原文/呼和浩特市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L724) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 4 条 · 并列四项任务](条文补录1101.lean#L286) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 并列两项任务](条文补录1101.lean#L299) · [第 7 条 · 并列两项任务](条文补录1101.lean#L312) · [第 8 条 · 并列四项任务](条文补录1101.lean#L325) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 10 条 · 会同办理](条文补录1201.lean#L416) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 12 条 · 阶段义务](条文补录501.lean#L470) · [第 13 条 · 义务](行为规范001.lean#L734) · [第 14 条 · 义务](行为规范001.lean#L738) · [第 15 条 · 义务](行为规范001.lean#L742) · [第 16 条 · 组织活动](条文补录1701.lean#L285) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L386) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L403) · [第 20 条 · 将字限定与同案行为核对](条文补录8101.lean#L191) · [第 21 条 · 义务](行为规范001.lean#L746) · [第 22 条 · 义务](行为规范001.lean#L750) · [第 23 条 · 禁止](行为规范001.lean#L754) · [24](呼和浩特市海绵城市建设管理条例.lean#L11) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L206) · [第 26 条 · 义务](行为规范001.lean#L758) · [第 27 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L62) · [第 28 条 · 直接负责事项](条文补录801.lean#L491) · [第 29 条 · 清单许可适用](条文补录2001.lean#L223) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L425) · [第 31 条 · 罚款区间](数值规则.lean#L385) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 33 条 · 何时开始施行](条文补录001.lean#L1938) |
| [呼和浩特市湿地保护条例](原文/呼和浩特市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c) | 24 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [2](呼和浩特市湿地保护条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 6 条 · 会同办理](条文补录1201.lean#L429) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L168) · [8](呼和浩特市湿地保护条例.lean#L36) · [第 9 条 · 普遍禁止](条文补录701.lean#L170) · [第 10 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 11 条 · 许可条件与方式](条文补录2101.lean#L181) · [第 12 条 · 并列行为核对](条文补录2301.lean#L236) · [第 13 条 · 阶段义务](条文补录501.lean#L483) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 15 条 · 分句条件义务](条文补录601.lean#L586) · [第 16 条 · 阶段义务](条文补录501.lean#L496) · [第 17 条 · 直接负责事项](条文补录801.lean#L521) · [第 18 条 · 义务](行为规范001.lean#L140) · [第 19 条 · 擅自行为禁止核对](条文补录15001.lean#L10) · [第 20 条 · 处理依据转引核对](条文补录13701.lean#L443) · [第 21 条 · 责令停止事项核对](条文补录8901.lean#L26) · [第 22 条 · 限期指令核对](条文补录2601.lean#L110) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 24 条 · 何时开始施行](条文补录14201.lean#L494) |
| [呼和浩特市烟花爆竹安全管理条例](原文/呼和浩特市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6) | 31 | [1](呼和浩特市烟花爆竹安全管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L741) · [3](呼和浩特市烟花爆竹安全管理条例.lean#L85) · [4](呼和浩特市烟花爆竹安全管理条例.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 6 条 · 义务](行为规范001.lean#L765) · [7](呼和浩特市烟花爆竹安全管理条例.lean#L42) · [第 8 条 · 义务](行为规范001.lean#L769) · [9](呼和浩特市烟花爆竹安全管理条例.lean#L110) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 11 条 · 禁止](行为规范001.lean#L773) · [第 12 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 14 条 · 义务](行为规范001.lean#L777) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 16 条 · 明确适用的标准或规范](条文补录25501.lean#L25) · [第 17 条 · 前件合读与履行义务](条文补录16002.lean#L11) · [18](呼和浩特市烟花爆竹安全管理条例.lean#L123) · [19](呼和浩特市烟花爆竹安全管理条例.lean#L141) · [20](呼和浩特市烟花爆竹安全管理条例.lean#L57) · [第 21 条 · 会同办理](条文补录1201.lean#L442) · [第 22 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 23 条 · 并列义务](条文补录401.lean#L691) · [第 24 条 · 条件义务](条文补录401.lean#L704) · [25](呼和浩特市烟花爆竹安全管理条例.lean#L180) · [第 26 条 · 地方行动与政策成效分开记录](条文补录16001.lean#L12) · [27](呼和浩特市烟花爆竹安全管理条例.lean#L199) · [第 28 条 · 罚款区间](数值规则.lean#L398) · [第 29 条 · 罚款区间](条文补录001.lean#L1951) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 31 条 · 何时开始施行](条文补录001.lean#L1964) |
| [呼和浩特市燃气管理条例](原文/呼和浩特市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L784) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 8 条 · 义务](行为规范001.lean#L788) · [第 9 条 · 义务](行为规范001.lean#L792) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 12 条 · 条件义务](条文补录401.lean#L717) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 14 条 · 日数余量](条文补录001.lean#L1977) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 16 条 · 并列行为核对](条文补录2301.lean#L250) · [第 17 条 · 办理管理主体](条文补录2201.lean#L220) · [第 18 条 · 分句条件义务](条文补录601.lean#L599) · [19](呼和浩特市燃气管理条例.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L796) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 22 条 · 分句条件禁止](条文补录601.lean#L612) · [第 23 条 · 义务](行为规范001.lean#L800) · [第 24 条 · 同一记录可选事项核对](条文补录6701.lean#L267) · [第 25 条 · 义务](行为规范001.lean#L804) · [第 26 条 · 义务](行为规范001.lean#L808) · [第 27 条 · 禁止](行为规范001.lean#L812) · [第 28 条 · 分项义务](条文补录301.lean#L757) · [第 29 条 · 分项义务](条文补录301.lean#L779) · [第 30 条 · 分项义务](条文补录301.lean#L806) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 32 条 · 阶段义务](条文补录501.lean#L509) · [第 33 条 · 数量下限](条文补录101.lean#L544) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 35 条 · 禁止行为](条文补录001.lean#L1991) · [第 36 条 · 分项义务](条文补录301.lean#L827) · [37](呼和浩特市燃气管理条例.lean#L40) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 39 条 · 义务](行为规范001.lean#L816) · [第 40 条 · 义务](行为规范001.lean#L820) · [第 41 条 · 禁止行为](条文补录001.lean#L2016) · [第 42 条 · 日数余量](条文补录001.lean#L2035) · [第 43 条 · 周期办理](条文补录1201.lean#L455) · [第 44 条 · 分项义务](条文补录301.lean#L849) · [第 45 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L199) · [第 46 条 · 义务与禁止](条文补录601.lean#L625) · [第 47 条 · 期限余量](数值规则.lean#L411) · [第 48 条 · 义务](行为规范001.lean#L824) · [第 49 条 · 义务](行为规范001.lean#L828) · [第 50 条 · 条件义务](条文补录401.lean#L730) · [第 51 条 · 条件下的义务与禁止](条文补录601.lean#L638) · [第 52 条 · 条件许可行为](条文补录901.lean#L363) · [第 53 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 54 条 · 罚款区间](条文补录001.lean#L2052) · [第 55 条 · 罚款区间](条文补录001.lean#L2069) · [第 56 条 · 罚款区间](条文补录001.lean#L2082) · [第 57 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 58 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 59 条 · 何时开始施行](条文补录14201.lean#L508) |
| [呼和浩特市爱国卫生工作条例](原文/呼和浩特市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 4 条 · 义务](行为规范001.lean#L835) · [5](呼和浩特市爱国卫生工作条例.lean#L11) · [第 6 条 · 逐年办理](条文补录1201.lean#L468) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 8 条 · 义务](行为规范001.lean#L839) · [第 9 条 · 并列两项任务](条文补录1101.lean#L338) · [第 10 条 · 义务](行为规范001.lean#L843) · [第 11 条 · 义务](行为规范001.lean#L847) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 13 条 · 义务](行为规范001.lean#L851) · [14](呼和浩特市爱国卫生工作条例.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L855) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 17 条 · 义务](行为规范001.lean#L859) · [第 18 条 · 并列两项任务](条文补录1101.lean#L351) · [第 19 条 · 义务](行为规范001.lean#L863) · [第 20 条 · 义务](行为规范001.lean#L867) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L249) · [第 22 条 · 列举前两项分别核对](条文补录6101.lean#L215) · [第 23 条 · 义务](行为规范001.lean#L871) · [第 24 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 26 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 27 条 · 期限余量](数值规则.lean#L424) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 29 条 · 义务](行为规范001.lean#L875) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 32 条 · 先义务后禁止分句核对](条文补录4901.lean#L46) · [第 33 条 · 义务](行为规范001.lean#L879) · [第 34 条 · 并列三项任务](条文补录1101.lean#L364) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 36 条 · 开展活动](条文补录1701.lean#L298) · [第 37 条 · 数量下限](条文补录101.lean#L556) · [第 38 条 · 义务](行为规范001.lean#L883) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 40 条 · 相邻行为分别核对权利与可选行为](条文补录17701.lean#L12) · [第 41 条 · 日数余量](条文补录001.lean#L2099) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 43 条 · 罚款区间](条文补录001.lean#L2113) · [第 44 条 · 罚款区间](条文补录001.lean#L2126) · [第 45 条 · 罚款区间](条文补录001.lean#L2139) · [第 46 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 47 条 · 何时开始施行](条文补录14201.lean#L522) |
| [呼和浩特市生物制造产业创新发展促进条例](原文/呼和浩特市生物制造产业创新发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98) | 30 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L867) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 4 条 · 加强工作](条文补录1701.lean#L311) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 7 条 · 义务](行为规范001.lean#L890) · [第 8 条 · 义务](行为规范001.lean#L894) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L441) · [12](呼和浩特市生物制造产业创新发展促进条例.lean#L11) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 17 条 · 加强工作](条文补录1701.lean#L324) · [第 18 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 19 条 · 加强工作](条文补录1701.lean#L337) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 21 条 · 并列三项任务](条文补录1101.lean#L377) · [第 22 条 · 并列三项任务](条文补录1101.lean#L390) · [第 23 条 · 并列两项任务](条文补录1101.lean#L403) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 25 条 · 加强工作](条文补录1701.lean#L350) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [27](呼和浩特市生物制造产业创新发展促进条例.lean#L28) · [第 28 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L364) · [30](施行日期.lean#L1) |
| [呼和浩特市电动自行车消防安全管理条例](原文/呼和浩特市电动自行车消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L884) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 4 条 · 加强工作](条文补录1701.lean#L363) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 6 条 · 分项义务](条文补录301.lean#L900) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 9 条 · 并列义务](条文补录401.lean#L743) · [10](呼和浩特市电动自行车消防安全管理条例.lean#L11) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 12 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 13 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 14 条 · 鼓励事项](条文补录1501.lean#L236) · [第 15 条 · 鼓励事项](条文补录1501.lean#L250) · [第 16 条 · 鼓励事项](条文补录1501.lean#L264) · [第 17 条 · 正向行为及其限定核对](条文补录14805.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L920) · [第 19 条 · 分项义务](条文补录301.lean#L939) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 21 条 · 鼓励事项](条文补录1501.lean#L278) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 23 条 · 禁止行为](条文补录001.lean#L2152) · [第 24 条 · 周期办理](条文补录1201.lean#L481) · [25](呼和浩特市电动自行车消防安全管理条例.lean#L36) · [第 26 条 · 罚款区间](条文补录001.lean#L2171) · [第 27 条 · 罚款区间](数值规则.lean#L438) · [第 28 条 · 罚款区间](条文补录001.lean#L2184) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 30 条 · 参照执行与事项核对](条文补录8501.lean#L235) · [第 31 条 · 何时开始施行](条文补录14401.lean#L28) |
| [呼和浩特市社会治安综合治理条例](原文/呼和浩特市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7) | 34 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [2](呼和浩特市社会治安综合治理条例.lean#L60) · [3](呼和浩特市社会治安综合治理条例.lean#L88) · [4](呼和浩特市社会治安综合治理条例.lean#L118) · [第 5 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 6 条 · 直接适用与事项核对](条文补录8501.lean#L249) · [7](呼和浩特市社会治安综合治理条例.lean#L140) · [第 8 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L50) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L442) · [10](呼和浩特市社会治安综合治理条例.lean#L160) · [11](呼和浩特市社会治安综合治理条例.lean#L180) · [12](呼和浩特市社会治安综合治理条例.lean#L209) · [13](呼和浩特市社会治安综合治理条例.lean#L231) · [14](呼和浩特市社会治安综合治理条例.lean#L11) · [15](呼和浩特市社会治安综合治理条例.lean#L251) · [16](呼和浩特市社会治安综合治理条例.lean#L277) · [17](呼和浩特市社会治安综合治理条例.lean#L299) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [19](呼和浩特市社会治安综合治理条例.lean#L329) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 21 条 · 并列原则分项复核](条文补录5901.lean#L146) · [第 22 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [23](呼和浩特市社会治安综合治理条例.lean#L367) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [25](呼和浩特市社会治安综合治理条例.lean#L34) · [第 26 条 · 明列依据与办理记录核对](条文补录14801.lean#L11) · [27](呼和浩特市社会治安综合治理条例.lean#L389) · [28](呼和浩特市社会治安综合治理条例.lean#L405) · [第 29 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L216) · [第 30 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L233) · [第 31 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 32 条 · 期限余量](数值规则.lean#L451) · [第 33 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [第 34 条 · 何时开始施行](条文补录14401.lean#L42) |
| [呼和浩特市社会治理促进条例](原文/呼和浩特市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L958) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 8 条 · 义务](行为规范001.lean#L901) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 10 条 · 推动职责核对](条文补录2801.lean#L273) · [第 11 条 · 并列行为核对](条文补录2301.lean#L264) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [15](呼和浩特市社会治理促进条例.lean#L90) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 17 条 · 两项禁止](条文补录601.lean#L651) · [18](呼和浩特市社会治理促进条例.lean#L108) · [第 19 条 · 推进职责核对](条文补录2801.lean#L286) · [第 20 条 · 义务](行为规范001.lean#L905) · [第 21 条 · 义务](行为规范001.lean#L909) · [第 22 条 · 义务](行为规范001.lean#L913) · [第 23 条 · 义务](行为规范001.lean#L917) · [第 24 条 · 义务](行为规范001.lean#L921) · [第 25 条 · 义务](行为规范001.lean#L925) · [第 26 条 · 并列两项任务](条文补录1101.lean#L416) · [第 27 条 · 职责分工事项](条文补录801.lean#L581) · [第 28 条 · 并列三项任务](条文补录1101.lean#L429) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 31 条 · 义务](行为规范001.lean#L929) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 33 条 · 义务](行为规范001.lean#L933) · [第 34 条 · 义务](行为规范001.lean#L937) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 36 条 · 义务](行为规范001.lean#L941) · [第 37 条 · 义务](行为规范001.lean#L945) · [第 38 条 · 义务](行为规范001.lean#L949) · [第 39 条 · 可选行为记录](条文补录9901.lean#L221) · [第 40 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 41 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [43](呼和浩特市社会治理促进条例.lean#L11) · [第 44 条 · 许可条件与方式](条文补录2101.lean#L194) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 46 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 47 条 · 义务](行为规范001.lean#L953) · [第 48 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 49 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 50 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 51 条 · 分句条件义务](条文补录601.lean#L664) · [第 52 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 54 条 · 鼓励事项](条文补录1501.lean#L306) · [第 55 条 · 乡镇和街道职责](条文补录701.lean#L287) · [第 56 条 · 并列两项任务](条文补录1101.lean#L442) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 58 条 · 列举情形之一](条文补录301.lean#L974) · [第 59 条 · 及时办理](条文补录1201.lean#L494) · [第 60 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L390) · [62](呼和浩特市社会治理促进条例.lean#L43) · [第 63 条 · 何时开始施行](条文补录001.lean#L2197) |
| [呼和浩特市科学技术进步促进条例](原文/呼和浩特市科学技术进步促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L995) · [第 3 条 · 层级职责核对](条文补录4701.lean#L103) · [第 4 条 · 职责分工事项](条文补录801.lean#L596) · [第 5 条 · 并列两项任务](条文补录1101.lean#L455) · [第 6 条 · 直接负责事项](条文补录801.lean#L611) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 8 条 · 工作措施与目标分列核对](条文补录14203.lean#L69) · [9](呼和浩特市科学技术进步促进条例.lean#L54) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 11 条 · 并列两项任务](条文补录1101.lean#L468) · [第 12 条 · 工作措施与目标分列核对](条文补录14203.lean#L88) · [第 13 条 · 义务](行为规范001.lean#L147) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 15 条 · 并列两项任务](条文补录1101.lean#L481) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L335) · [17](呼和浩特市科学技术进步促进条例.lean#L11) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 22 条 · 鼓励事项](条文补录1501.lean#L320) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 25 条 · 并列公开核对](条文补录2301.lean#L278) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L259) · [28](呼和浩特市科学技术进步促进条例.lean#L26) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 31 条 · 何时开始施行](条文补录14201.lean#L536) |
| [呼和浩特市网络虚假信息治理办法](原文/呼和浩特市网络虚假信息治理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7) | 26 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L1011) · [3](呼和浩特市网络虚假信息治理办法.lean#L67) · [第 4 条 · 并列四项任务](条文补录1101.lean#L494) · [第 5 条 · 直接负责事项](条文补录801.lean#L626) · [第 6 条 · 并列三项任务](条文补录1101.lean#L507) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 9 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 11 条 · 分句条件禁止](条文补录601.lean#L690) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 14 条 · 及时办理](条文补录1201.lean#L520) · [第 15 条 · 义务](行为规范001.lean#L960) · [16](呼和浩特市网络虚假信息治理办法.lean#L11) · [第 17 条 · 履行双限定核对](条文补录6201.lean#L58) · [第 18 条 · 及时办理](条文补录1201.lean#L533) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L480) · [第 20 条 · 义务](行为规范001.lean#L964) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L429) · [23](呼和浩特市网络虚假信息治理办法.lean#L39) · [第 24 条 · 处罚条件及认定核对](条文补录13701.lean#L461) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 26 条 · 何时开始施行](条文补录001.lean#L2210) |
| [呼和浩特市耕地污染防治办法](原文/呼和浩特市耕地污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L1028) · [第 3 条 · 原则适用核对](条文补录3801.lean#L152) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 5 条 · 职责分工事项](条文补录801.lean#L641) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L493) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [9](呼和浩特市耕地污染防治办法.lean#L11) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 13 条 · 主语或事项与履行记录](条文补录14202.lean#L48) · [第 14 条 · 结合特定情况办理](条文补录1801.lean#L155) · [第 15 条 · 工作措施与目标分列核对](条文补录14203.lean#L107) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L283) · [第 18 条 · 会同办理](条文补录1201.lean#L546) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 21 条 · 义务](行为规范001.lean#L971) · [22](呼和浩特市耕地污染防治办法.lean#L25) · [第 23 条 · 处理依据转引核对](条文补录13701.lean#L479) · [第 24 条 · 罚款上限](条文补录101.lean#L568) · [第 25 条 · 罚款区间](条文补录001.lean#L2223) · [第 26 条 · 罚款区间](数值规则.lean#L464) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 28 条 · 何时开始施行](条文补录14201.lean#L550) |
| [呼和浩特市节约用水管理条例](原文/呼和浩特市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1044) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 加强工作](条文补录1701.lean#L376) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 组织开展职责核对](条文补录2801.lean#L299) · [第 7 条 · 义务](行为规范001.lean#L978) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 9 条 · 明确事项核对](条文补录3001.lean#L103) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 11 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 14 条 · 阶段义务](条文补录501.lean#L522) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 18 条 · 制定编制主体](条文补录2201.lean#L233) · [第 19 条 · 并列义务](条文补录401.lean#L756) · [第 20 条 · 条件许可行为](条文补录901.lean#L376) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L190) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 23 条 · 周期办理](条文补录1201.lean#L559) · [第 24 条 · 鼓励事项](条文补录1501.lean#L334) · [第 25 条 · 制定编制主体](条文补录2201.lean#L246) · [第 26 条 · 组织职责核对](条文补录2801.lean#L312) · [第 27 条 · 并列行为核对](条文补录2301.lean#L292) · [第 28 条 · 并列行为核对](条文补录2301.lean#L306) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L507) · [30](呼和浩特市节约用水管理条例.lean#L11) · [第 31 条 · 可选办理方式](条文补录3101.lean#L292) · [第 32 条 · 普遍禁止](条文补录701.lean#L300) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L497) · [第 34 条 · 任一情形](条文补录001.lean#L2238) · [第 35 条 · 限期指令核对](条文补录2601.lean#L124) · [第 36 条 · 罚款区间](条文补录001.lean#L2253) · [第 37 条 · 罚款区间](数值规则.lean#L477) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 39 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 40 条 · 何时开始施行](条文补录14201.lean#L564) |
| [呼和浩特市草原丝绸之路公园文化轴带保护条例](原文/呼和浩特市草原丝绸之路公园文化轴带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 4 条 · 加强工作](条文补录1701.lean#L389) · [第 5 条 · 直接负责事项](条文补录801.lean#L671) · [第 6 条 · 组织开展活动](条文补录1701.lean#L402) · [第 7 条 · 鼓励事项](条文补录1501.lean#L348) · [第 8 条 · 主体权利行使](条文补录901.lean#L389) · [第 9 条 · 分句条件义务](条文补录601.lean#L716) · [第 10 条 · 规定要求核对](条文补录1401.lean#L325) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L181) · [第 12 条 · 规划方案核对](条文补录1401.lean#L338) · [第 13 条 · 规划方案核对](条文补录1401.lean#L351) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 16 条 · 义务](行为规范001.lean#L985) · [第 17 条 · 义务](行为规范001.lean#L989) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 19 条 · 义务](行为规范001.lean#L993) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L325) · [第 21 条 · 鼓励事项](条文补录1501.lean#L362) · [第 22 条 · 条件义务](条文补录401.lean#L769) · [第 23 条 · 并列两项任务](条文补录1101.lean#L520) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L520) · [25](呼和浩特市草原丝绸之路公园文化轴带保护条例.lean#L11) · [第 26 条 · 罚款区间](数值规则.lean#L492) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 28 条 · 何时开始施行](条文补录001.lean#L2268) |
| [呼和浩特市街道办事处工作条例](原文/呼和浩特市街道办事处工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [2](呼和浩特市街道办事处工作条例.lean#L55) · [第 3 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 4 条 · 层级履行核对](条文补录4701.lean#L118) · [第 5 条 · 义务](行为规范001.lean#L1000) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L338) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 10 条 · 会同职责核对](条文补录2801.lean#L351) · [第 11 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 12 条 · 分项义务](条文补录301.lean#L1060) · [第 13 条 · 适用语境与禁止行为](条文补录13801.lean#L232) · [第 14 条 · 义务](行为规范001.lean#L1004) · [第 15 条 · 办理程度核对](条文补录2501.lean#L364) · [第 16 条 · 实际情况和需要核对](条文补录7401.lean#L116) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L205) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 19 条 · 配合职责核对](条文补录2801.lean#L364) · [第 20 条 · 配合职责核对](条文补录2801.lean#L377) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 24 条 · 并列三项任务](条文补录1101.lean#L533) · [第 25 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 26 条 · 分句条件义务](条文补录601.lean#L729) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 28 条 · 并列两项任务](条文补录1101.lean#L546) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [30](呼和浩特市街道办事处工作条例.lean#L11) · [第 31 条 · 推动职责核对](条文补录2801.lean#L390) · [32](呼和浩特市街道办事处工作条例.lean#L28) · [第 33 条 · 及时办理](条文补录1201.lean#L572) · [第 34 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 36 条 · 鼓励支持职责核对](条文补录2801.lean#L403) · [第 37 条 · 层级履行核对](条文补录4701.lean#L133) · [第 38 条 · 并列两项任务](条文补录1101.lean#L559) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L506) · [第 40 条 · 并列行为核对](条文补录2301.lean#L320) · [第 41 条 · 加强工作](条文补录1701.lean#L415) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 44 条 · 可选组织及规划](条文补录3101.lean#L306) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L515) · [第 46 条 · 责令事项及前提核对](条文补录13701.lean#L533) · [第 47 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 48 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 49 条 · 何时开始施行](条文补录001.lean#L2281) |
| [呼和浩特市长城保护条例](原文/呼和浩特市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6) | 32 | [1](呼和浩特市长城保护条例.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L377) · [第 6 条 · 直接负责事项](条文补录801.lean#L686) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 9 条 · 明示途径核对](条文补录2701.lean#L298) · [第 10 条 · 义务](行为规范001.lean#L1011) · [第 11 条 · 义务](行为规范001.lean#L1015) · [第 12 条 · 条件许可行为](条文补录901.lean#L402) · [第 13 条 · 义务](行为规范001.lean#L1019) · [14](呼和浩特市长城保护条例.lean#L34) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L742) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L772) · [第 17 条 · 分项义务](条文补录301.lean#L1083) · [第 18 条 · 协调关系核对](条文补录2701.lean#L311) · [第 19 条 · 义务](行为规范001.lean#L1023) · [第 20 条 · 加强工作](条文补录1701.lean#L428) · [第 21 条 · 条件义务](条文补录401.lean#L782) · [第 22 条 · 条件义务](条文补录401.lean#L795) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L92) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L533) · [第 26 条 · 义务](行为规范001.lean#L1027) · [第 27 条 · 阶段义务](条文补录501.lean#L535) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L166) · [第 29 条 · 罚款区间](数值规则.lean#L505) · [第 30 条 · 罚款区间](条文补录001.lean#L2294) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 32 条 · 何时开始施行](条文补录001.lean#L2308) |
| [呼和浩特市院前医疗急救服务条例](原文/呼和浩特市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L1104) · [3](呼和浩特市院前医疗急救服务条例.lean#L60) · [4](呼和浩特市院前医疗急救服务条例.lean#L83) · [第 5 条 · 义务](行为规范001.lean#L1034) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 7 条 · 职责分工事项](条文补录801.lean#L701) · [第 8 条 · 义务](行为规范001.lean#L1038) · [9](呼和浩特市院前医疗急救服务条例.lean#L106) · [第 10 条 · 明示途径核对](条文补录2701.lean#L324) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 12 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 13 条 · 分项义务](条文补录301.lean#L1122) · [第 14 条 · 分项义务](条文补录301.lean#L1147) · [第 15 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [16](呼和浩特市院前医疗急救服务条例.lean#L11) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L585) · [18](呼和浩特市院前医疗急救服务条例.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L1042) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 21 条 · 条件义务](条文补录401.lean#L808) · [第 22 条 · 义务](行为规范001.lean#L1046) · [第 23 条 · 义务](行为规范001.lean#L1050) · [第 24 条 · 鼓励事项](条文补录1501.lean#L376) · [第 25 条 · 义务](行为规范001.lean#L1054) · [第 26 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 28 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L31) · [第 29 条 · 禁止行为](条文补录001.lean#L2321) · [第 30 条 · 加强工作](条文补录1701.lean#L441) · [第 31 条 · 可选组织及规划](条文补录3101.lean#L320) · [第 32 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L83) · [第 33 条 · 罚款区间](条文补录001.lean#L2343) · [第 34 条 · 罚款区间](条文补录001.lean#L2360) · [第 35 条 · 罚款区间](数值规则.lean#L518) · [第 36 条 · 罚款区间](条文补录001.lean#L2373) · [第 37 条 · 罚款区间](条文补录001.lean#L2386) · [第 38 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 40 条 · 何时开始施行](条文补录001.lean#L2402) |
| [呼和浩特经济技术开发区条例](原文/呼和浩特经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 义务](行为规范001.lean#L1061) · [第 5 条 · 直接负责事项](条文补录801.lean#L716) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 7 条 · 分项义务](条文补录301.lean#L1170) · [第 8 条 · 义务](行为规范001.lean#L1065) · [第 9 条 · 义务](行为规范001.lean#L1069) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 11 条 · 并列原则分项复核](条文补录5901.lean#L221) · [第 12 条 · 可选行为记录](条文补录9901.lean#L240) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 14 条 · 义务](行为规范001.lean#L1073) · [15](呼和浩特经济技术开发区条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L1077) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 20 条 · 授权范围和办理记录](条文补录10901.lean#L165) · [第 21 条 · 鼓励事项](条文补录1501.lean#L390) · [第 22 条 · 办理程度核对](条文补录2501.lean#L390) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 24 条 · 加强工作](条文补录1701.lean#L454) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 26 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 27 条 · 推动职责核对](条文补录2801.lean#L429) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L49) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L442) · [32](呼和浩特经济技术开发区条例.lean#L32) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 34 条 · 工作措施与目标分列核对](条文补录14203.lean#L126) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 36 条 · 义务](行为规范001.lean#L1081) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L610) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L636) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L649) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L455) · [第 43 条 · 会同职责核对](条文补录2801.lean#L468) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 48 条 · 参照执行与事项核对](条文补录8501.lean#L263) · [第 49 条 · 何时开始施行](条文补录001.lean#L2415) |
| [呼和浩特市实施《中华人民共和国集会游行示威法》规定](原文/呼和浩特市实施《中华人民共和国集会游行示威法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287de74c38c1) | 待核 | [原文第 148 行](原文/呼和浩特市实施《中华人民共和国集会游行示威法》规定.md?plain=1#L148) · [节选 · 自公布之日起算](条文节选.lean#L8) |
| [呼和浩特市民办教育促进条例](原文/呼和浩特市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db83cb56c5594) | 待核 | [原文第 114 行](原文/呼和浩特市民办教育促进条例.md?plain=1#L114) · [节选 · 禁止](条文节选.lean#L28) |
