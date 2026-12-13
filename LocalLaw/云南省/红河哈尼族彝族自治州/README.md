# 红河哈尼族彝族自治州地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 5 件**　共归档 5 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 204 / 204 个可计条号，其中 200 条涉及具体规则，另有 4 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b)

索引公布日 2025-04-01，施行日 2025-04-01。

> 第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。以法规类别和处理动作判断适用范围 -/
inductive Instrument where
  | localRegulation | autonomyRegulation | separateRegulation | other
inductive LegislativeAct where
  | enact | amend | repeal | explain
def coveredByArticleTwo : Instrument → LegislativeAct → Bool
  | .other, _ | _, .explain => false
  | _, _ => true
theorem autonomyRegulationRepealCovered : coveredByArticleTwo .autonomyRegulation .repeal = true := rfl
example : coveredByArticleTwo .separateRegulation .amend = true := rfl
example : coveredByArticleTwo .other .enact = false := rfl
```

</details>

> 第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。

[第 8 条 · 有关委员会职权 · 查看 Lean 形式化](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关委员会职权。自治州人大专门委员会、常委会工作委员会依法有权审议、研究法规案 -/
inductive Committee where
  | special | working | other
inductive BillReviewAct where
  | deliberate | study
def committeeMayHandleBill : Committee → BillReviewAct → Bool → Bool
  | .special, _, lawful | .working, _, lawful => lawful
  | .other, _, _ => false
theorem workingCommitteeMayStudy : committeeMayHandleBill .working .study true = true := rfl
example : committeeMayHandleBill .special .deliberate true = true := rfl
example : committeeMayHandleBill .working .deliberate false = false := rfl
```

</details>

> 第三十九条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 39 条 · 三次或多次审议 · 查看 Lean 形式化](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三次或多次审议。常委会审议第三次及以后须由法制委员会作修改情况报告并由分组会议审议修改稿 -/
def laterReviewRequirements (reviewNumber : Nat) : Bool × Bool :=
  if 3 ≤ reviewNumber then (true, true) else (false, false)
theorem thirdReviewRequiresReportAndGroupReview : laterReviewRequirements 3 = (true, true) := by decide
example : laterReviewRequirements 4 = (true, true) := by decide
example : laterReviewRequirements 2 = (false, false) := by decide
```

</details>

> 第四十一条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。

[第 41 条 · 分组审议意见简报 · 查看 Lean 形式化](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分组审议意见简报。工作人员全面准确记录，工作机构整理后发送会议并分送有关委员会 -/
def briefingProcedure (complete accurate organized toSession toLegal toLegalAffairs toOtherRelevant : Bool) : Bool :=
  complete && accurate && organized && toSession && toLegal && toLegalAffairs && toOtherRelevant
theorem missingLegalAffairsWorkingCommitteeFails :
    briefingProcedure true true true true true false true = false := rfl
example : briefingProcedure true true true true true true true = true := rfl
example : briefingProcedure true false true true true true true = false := rfl
```

</details>

> 第四十四条　报请批准的法规，云南省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会、民族外事侨务委员会或者有关委员会根据云南省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 44 条 · 退回修改后重新报批 · 查看 Lean 形式化](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退回修改后重新报批。列明的委员会依省常委会修改意见审议修改并报告，经主任会议决定后由州人大或常委会审议通过再报批 -/
inductive RevisingCommittee where
  | legal | ethnicForeignOverseas | otherRelevant | unrelated
def resubmissionReady (committee : RevisingCommittee)
    (reviewedAndRevisedPerComments report directorsDecision assemblyPass standingPass : Bool) : Bool :=
  let authorized := match committee with
    | .unrelated => false
    | _ => true
  authorized && reviewedAndRevisedPerComments && report && directorsDecision && (assemblyPass || standingPass)
theorem standingCommitteePassageSuffices :
    resubmissionReady .legal true true true false true = true := rfl
example : resubmissionReady .ethnicForeignOverseas true true true true false = true := rfl
example : resubmissionReady .otherRelevant true true false true false = false := rfl
```

</details>

> 第四十七条　自治州人民代表大会及其常务委员会制定的法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。

[第 47 条 · 解释机关与效力 · 查看 Lean 形式化](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解释机关与效力。州常委会解释州人大及其常委会制定的法规，该解释与法规同等效力 -/
inductive Organ where
  | prefecturalAssembly | prefecturalStandingCommittee | other
def interpretationHasEqualForce (enactor interpreter : Organ) : Bool :=
  match enactor, interpreter with
  | .prefecturalAssembly, .prefecturalStandingCommittee
  | .prefecturalStandingCommittee, .prefecturalStandingCommittee => true
  | _, _ => false
theorem standingCommitteeInterpretationHasEqualForce :
    interpretationHasEqualForce .prefecturalAssembly .prefecturalStandingCommittee = true := rfl
example : interpretationHasEqualForce .prefecturalStandingCommittee .prefecturalStandingCommittee = true := rfl
example : interpretationHasEqualForce .prefecturalAssembly .prefecturalAssembly = false := rfl
```

</details>

> 第五十四条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。

[第 54 条 · 区域协同立法 · 查看 Lean 形式化](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法。根据区域协调发展需要与有关设区市或自治州人大及其常委会协同制定地方性法规 -/
inductive Partner where
  | relevantDistrictedCity | relevantAutonomousPrefecture | other
inductive Region where
  | ownPrefecture | relevantRegion | other
def regionalLegislationPermitted (need : Bool) (partner : Partner) (region : Region) : Bool :=
  match partner, region with
  | .other, _ | _, .other => false
  | _, _ => need
theorem relevantRegionPermitted :
    regionalLegislationPermitted true .relevantAutonomousPrefecture .relevantRegion = true := rfl
example : regionalLegislationPermitted true .relevantDistrictedCity .ownPrefecture = true := rfl
example : regionalLegislationPermitted false .relevantDistrictedCity .ownPrefecture = false := rfl
```

</details>

> 第五十八条　本条例自公布之日起施行。

[第 58 条 · 施行起点 · 查看 Lean 形式化](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。法规档案所载公布日为2025年4月1日，条例自该日起施行 -/
def commencementReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20250401 ≤ dateYYYYMMDD)
theorem publicationDayStartsApplication : commencementReached 20250401 = true := by decide
example : commencementReached 20250402 = true := by decide
example : commencementReached 20250331 = false := by decide
```

</details>

### [红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805)

索引公布日 2019-12-12，施行日 2020-03-01。

> 第二条　本条例所称的大屯海（含中海）、长桥海、三角海（以下简称三海）是蒙自市、个旧市、开远市行政区域内具有生产用水功能和自然生态特性的高原湖泊。

[第 2 条 · 全文 · 查看 Lean 形式化](红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。三海指大屯海（含中海）、长桥海及三角海。 -/
def threeLakes2 : List String := ["大屯海", "中海", "长桥海", "三角海"]
def isNamedLake2 (name : String) : Bool := threeLakes2.contains name
theorem middleLakeIncluded2 : isNamedLake2 "中海" = true := by decide
example : isNamedLake2 "长桥海" = true := by decide
example : isNamedLake2 "异龙湖" = false := by decide
```

</details>

> 第四条　三海水质以《地表水环境质量标准》（GB3838---2002）III类为目标，科学治理，改善、提高水质。

[第 4 条 · 全文 · 查看 Lean 形式化](红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。三海水质治理以GB3838—2002第III类为目标。 -/
def matchesWaterQualityTarget4 (standardNumber targetClass : Nat) : Bool :=
  decide (standardNumber = 3838 ∧ targetClass = 3)
theorem waterTargetIII4 : matchesWaterQualityTarget4 3838 3 = true := by decide
example : matchesWaterQualityTarget4 3838 3 = true := by decide
example : matchesWaterQualityTarget4 3838 4 = false := by decide
```

</details>

> 第十二条　州人民政府及其有关部门组织编制涉及三海的城乡规划、土地利用规划和有关专项规划时，应当对三海流域的环境影响作出专项说明。
> 保护管理范围内的建设项目应当依法进行环境影响评价。

[第 12 条 · 建设项目环境影响评价 · 查看 Lean 形式化](红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目环境影响评价。保护管理范围内的建设项目应当依法进行环境影响评价 -/
def projectAssessmentRequired (inManagementArea constructionProject : Bool) : Bool :=
  inManagementArea && constructionProject

theorem outsideOrNonProjectHasNoAssessmentDuty (inArea project : Bool)
    (outsideScope : inArea = false ∨ project = false) :
    projectAssessmentRequired inArea project = false := by
  rcases outsideScope with h | h <;> simp [projectAssessmentRequired, h]

example : projectAssessmentRequired true true = true := by decide
example : projectAssessmentRequired false true = false := by decide
example : projectAssessmentRequired true false = false := by decide
```

</details>

> 第十三条　州人民政府应当加强对三海的保护管理。一级保护区内不得新建、改建、扩建与三海保护管理无关的建筑物、构筑物。经州级以上人民政府批准的建设项目除外。
> 一级保护区内已经建成的与三海保护管理无关的建筑物、构筑物，确需拆除的，由州人民政府依法予以拆除。

[第 13 条 · 一级保护区建设限制 · 查看 Lean 形式化](红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区建设限制。一级保护区内禁止新建、改建、扩建与保护管理无关的建筑物、构筑物，州级以上人民政府批准的建设项目除外 -/
def primaryZoneConstructionProhibited
    (inPrimaryZone coveredConstruction unrelatedToProtection approvedByPrefectureOrAbove : Bool) :
    Bool :=
  inPrimaryZone && coveredConstruction && unrelatedToProtection && !approvedByPrefectureOrAbove

theorem approvalExemptsPrimaryZoneConstruction (inZone construction unrelated : Bool) :
    primaryZoneConstructionProhibited inZone construction unrelated true = false := by
  simp [primaryZoneConstructionProhibited]

example : primaryZoneConstructionProhibited true true true false = true := by decide
example : primaryZoneConstructionProhibited true true true true = false := by decide
example : primaryZoneConstructionProhibited true true false false = false := by decide
```

</details>

### [红河哈尼族彝族自治州留守儿童关爱保护条例](https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca)

索引公布日 2025-08-01，施行日 2025-09-01。

> 第九条　留守儿童的父母应当依法委托具有照护能力的完全民事行为能力人代为照护留守儿童，并及时将委托照护情况及务工地点、联系方式等信息告知留守儿童所在学校、幼儿园和实际居住地的村（居）民委员会。
> 被委托人应当对留守儿童依法履行照护职责，为留守儿童提供生活、健康、情感、安全等方面的照护，不得让留守儿童脱离照护单独生活，不得侵害留守儿童的合法权益。

[第 9 条 · 第一款受托人资格与告知 · 查看 Lean 形式化](红河哈尼族彝族自治州留守儿童关爱保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款受托人资格与告知。父母应当依法委托具有照护能力的完全民事行为能力人，并及时告知就读学校或幼儿园及实际居住地村（居）民委员会相关信息。 -/
def delegatedCareChecks
    (fullCivilCapacity careCapability timelySchoolNotice timelyResidenceNotice : Bool) : Bool :=
  fullCivilCapacity && careCapability && timelySchoolNotice && timelyResidenceNotice

theorem delegatedCareRequiresLocalNotice
    (capacity capability schoolNotice : Bool) :
    delegatedCareChecks capacity capability schoolNotice false = false := by
  simp [delegatedCareChecks]

example : delegatedCareChecks true true true true = true := by decide
example : delegatedCareChecks false true true true = false := by decide
```

</details>

> 第二十一条　鼓励外出务工的父母携带未成年子女共同生活或者一方留家照料。
> 携带适龄未成年子女跨县域务工的，务工地县级人民政府应当在入园、入学等方面予以保障。

[第 21 条 · 第二款务工地入园入学保障 · 查看 Lean 形式化](红河哈尼族彝族自治州留守儿童关爱保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款务工地入园入学保障。携带适龄未成年子女跨县域务工的，务工地县级人民政府应当在入园、入学等方面予以保障。 -/
def destinationCountyEducationDuty (crossCountyWork accompanied eligibleMinor : Bool) : Bool :=
  crossCountyWork && accompanied && eligibleMinor

theorem accompaniedCrossCountyWorkTriggersEducationGuarantee
    (crossCountyWork accompanied eligibleMinor : Bool)
    (crosses : crossCountyWork = true) (travels : accompanied = true)
    (eligible : eligibleMinor = true) :
    destinationCountyEducationDuty crossCountyWork accompanied eligibleMinor = true := by
  simp [destinationCountyEducationDuty, crosses, travels, eligible]

example : destinationCountyEducationDuty true true true = true := by decide
example : destinationCountyEducationDuty true false true = false := by decide
```

</details>

> 第三十四条　本条例自2025年9月1日起施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250901 day

theorem boundary : ¬ started 20250831 ∧ started 20250901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [红河哈尼族彝族自治州蒙自城市管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600)

索引公布日 2025-04-01，施行日 2025-05-01。

> 第十五条　市人民政府应当按照城市规划建设市政公用设施，定期维护，确保设施完好、安全，并设置规范的标志标牌。
> 市政公用配套设施应当与主体工程同步设计、同步施工、同步验收、同步交付使用。
> 公共图书馆、博物馆、纪念馆、公园、公厕等市政公用设施应当免费向公众开放。
> 市政公用设施经验收合格后应当移交相关职能部门维护管理。

[第 15 条 · 市政公用配套设施 · 查看 Lean 形式化](红河哈尼族彝族自治州蒙自城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政公用配套设施。核对配套设施与主体工程同步设计、施工、验收及交付使用。 -/
def coordinatedFacilities (design build accept deliver : Bool) : Bool :=
  design && build && accept && deliver

theorem coordinationRequiresJointDelivery (design build accept deliver : Bool)
    (h : coordinatedFacilities design build accept deliver = true) : deliver = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : coordinatedFacilities true true true true = true := rfl
example : coordinatedFacilities true true false true = false := rfl
```

</details>

> 第二十四条　大型户外广告设置须经市人民政府有关部门批准。利用公共资源设置户外广告的，应当规划一定比例公益广告空间设施。
> 设置户外广告和招牌的公共空间使用权应当依法取得。

[第 24 条 · 户外广告设置手续 · 查看 Lean 形式化](红河哈尼族彝族自治州蒙自城市管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告设置手续。核对大型户外广告审批、利用公共资源时规划公益广告空间，以及公共空间使用权依法取得三项要求。 -/
def outdoorAdvertisementChecks (large usesPublicResources usesPublicSpace
    approved publicServiceSpacePlanned useRightObtained : Bool) : Bool :=
  (!large || approved) &&
  (!usesPublicResources || publicServiceSpacePlanned) &&
  (!usesPublicSpace || useRightObtained)

theorem largeAdvertisementNeedsApproval :
    outdoorAdvertisementChecks true true true false true true = false := rfl

example : outdoorAdvertisementChecks true true true true true true = true := rfl
example : outdoorAdvertisementChecks false true true false false true = false := rfl
```

</details>

### [红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49)

索引公布日 2018-08-20，施行日 2018-09-01。

> 第十条　州、县（市）人民政府文化行政主管部门专家评审委员会，对拟认定为本级或者推荐为上一级非遗代表性传承人的名单进行评审。

[第 10 条 · 全文 · 查看 Lean 形式化](红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。州县市文化主管部门专家评审委员会评审拟本级认定或上级推荐的传承人名单。 -/
def expertHeritageReview10 (prefectureOrCountyCulturePanel representativeInheritorCandidate ownLevelRecognition higherLevelRecommendation : Bool) : Bool := prefectureOrCountyCulturePanel && representativeInheritorCandidate && (ownLevelRecognition || higherLevelRecommendation)
theorem expertHeritageReview10Positive : expertHeritageReview10 true true false true = true := rfl
example : expertHeritageReview10 true true false true = true := rfl
example : expertHeritageReview10 true true false false = false := rfl
```

</details>

> 第十一条　州、县（市）人民政府文化行政主管部门审议专家评审委员会意见后，拟定非遗代表性传承人名单并向社会公示，公示期为15天。公示期内有异议的，文化行政主管部门应当复核，并予以答复。
> 州、县（市）人民政府文化行政主管部门根据公示结果，确定非遗代表性传承人名单，予以公布。

[第 11 条 · 拟定名单的公示和公示期内异议的处理 · 查看 Lean 形式化](红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拟定名单的公示和公示期内异议的处理。公示期为十五天，期内有异议时须复核并答复。 -/
def noticeAndObjectionCompliant (noticeDays : Nat)
    (timelyObjection reviewed replied : Bool) : Bool :=
  decide (noticeDays = 15) && (!timelyObjection || (reviewed && replied))

theorem timelyObjectionRequiresReviewAndReply (days : Nat) (reviewed replied : Bool)
    (h : noticeAndObjectionCompliant days true reviewed replied = true) :
    reviewed = true ∧ replied = true := by
  cases reviewed <;> cases replied <;> simp [noticeAndObjectionCompliant] at h ⊢

example : noticeAndObjectionCompliant 15 true true true = true := by decide
example : noticeAndObjectionCompliant 15 true true false = false := by decide
example : noticeAndObjectionCompliant 14 false false false = false := by decide
```

</details>

> 第二十一条　开展非遗项目及代表性传承人调查，应当征得调查对象的同意，尊重其风俗习惯，不得损害其合法权益。
> 任何单位和个人不得诋毁、贬损非遗代表性传承人，干扰、破坏非遗代表性传承人的传承活动。

[第 21 条 · 非遗项目及代表性传承人调查的条件 · 查看 Lean 形式化](红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非遗项目及代表性传承人调查的条件。调查须征得对象同意、尊重其风俗习惯且不损害其合法权益。 -/
def surveyCompliant (consented respectedCustoms harmedLawfulRights : Bool) : Bool :=
  consented && respectedCustoms && !harmedLawfulRights

theorem surveyRequiresConsentAndRespect (c r h : Bool)
    (compliant : surveyCompliant c r h = true) : c = true ∧ r = true := by
  cases c <;> cases r <;> simp [surveyCompliant] at compliant ⊢

example : surveyCompliant true true false = true := by decide
example : surveyCompliant true true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例](原文/红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [8](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L27) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 16 条 · 可选行为记录](条文补录9901.lean#L12) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L13) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 24 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 报告报送要求](条文补录2401.lean#L11) · [第 27 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 可选决策程序](条文补录3101.lean#L26) · [第 30 条 · 可选办理方式](条文补录3101.lean#L40) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 33 条 · 阶段义务](条文补录501.lean#L28) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 过半数](条文补录101.lean#L26) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 38 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [39](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L43) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L68) · [41](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L54) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 43 条 · 期限余量](数值规则.lean#L11) · [44](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L66) · [第 45 条 · 日数余量](条文补录001.lean#L14) · [第 46 条 · 日数余量](条文补录001.lean#L29) · [47](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L84) · [第 48 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 49 条 · 条件义务](条文补录401.lean#L28) · [第 50 条 · 数量下限](条文补录101.lean#L39) · [第 51 条 · 义务](行为规范001.lean#L16) · [第 52 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [54](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L101) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 56 条 · 义务](行为规范001.lean#L20) · [第 57 条 · 义务](行为规范001.lean#L24) · [58](红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例.lean#L119) |
| [红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例](原文/红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L11) · [2](红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例.lean#L58) · [第 3 条 · 主语或事项与履行记录](条文补录14009.lean#L12) · [4](红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例.lean#L69) · [第 5 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 6 条 · 并列工作原则逐项记录](条文补录14022.lean#L12) · [第 7 条 · 机构身份与应办事项记录](条文补录14018.lean#L10) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 9 条 · 机构身份与应办事项记录](条文补录14018.lean#L28) · [第 10 条 · 单位及个人监督权核对](条文补录14026.lean#L11) · [第 11 条 · 同句分段核对义务与义务](条文补录14019.lean#L12) · [12](红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例.lean#L11) · [13](红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例.lean#L29) · [第 14 条 · 适用语境与履行义务](条文补录14028.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14028.lean#L28) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 18 条 · 正向行为及其限定核对](条文补录14024.lean#L12) · [第 19 条 · 正向行为及其限定核对](条文补录14024.lean#L28) · [第 20 条 · 正向行为及其限定核对](条文补录14024.lean#L44) · [第 21 条 · 机构身份与应办事项记录](条文补录14018.lean#L46) · [第 22 条 · 机构身份与应办事项记录](条文补录14018.lean#L64) · [第 23 条 · 机构身份与应办事项记录](条文补录14018.lean#L82) · [第 24 条 · 适用语境与履行义务](条文补录14028.lean#L45) · [第 25 条 · 单项禁止记录核对](条文补录14004.lean#L12) · [第 26 条 · 指定主体作出决定的核对](条文补录14016.lean#L10) · [第 27 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 28 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 29 条 · 处罚条件及认定核对](条文补录14006.lean#L11) · [第 30 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 31 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L11) · [第 32 条 · 处罚条件及认定核对](条文补录14006.lean#L29) · [第 33 条 · 处分对象及认定核对](条文补录14006.lean#L47) · [第 34 条 · 何时开始施行](条文补录14201.lean#L14) |
| [红河哈尼族彝族自治州留守儿童关爱保护条例](原文/红河哈尼族彝族自治州留守儿童关爱保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14003.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14028.lean#L62) · [第 5 条 · 机构身份与职责记录](条文补录14018.lean#L100) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [第 7 条 · 适用语境与履行义务](条文补录14028.lean#L79) · [第 8 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [9](红河哈尼族彝族自治州留守儿童关爱保护条例.lean#L11) · [第 10 条 · 适用语境与履行义务](条文补录14028.lean#L96) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 12 条 · 工作措施与目标分列核对](条文补录14020.lean#L12) · [第 13 条 · 适用语境与履行义务](条文补录14028.lean#L113) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 16 条 · 同一义务下的连续要求记录](条文补录14003.lean#L28) · [第 17 条 · 适用语境与选择办理](条文补录14028.lean#L130) · [第 18 条 · 机构身份与应办事项记录](条文补录14018.lean#L118) · [第 19 条 · 机构身份与应办事项记录](条文补录14018.lean#L136) · [第 20 条 · 机构身份与应办事项记录](条文补录14018.lean#L154) · [21](红河哈尼族彝族自治州留守儿童关爱保护条例.lean#L29) · [第 22 条 · 正向行为及其限定核对](条文补录14024.lean#L60) · [第 23 条 · 同一义务下的连续要求记录](条文补录14003.lean#L45) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 26 条 · 机构身份与应办事项记录](条文补录14018.lean#L172) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 28 条 · 适用语境与选择办理](条文补录14028.lean#L147) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 30 条 · 处分对象与直接责任核对](条文补录14007.lean#L11) · [第 31 条 · 刑事责任分支](条文补录14025.lean#L13) · [第 32 条 · 处理依据转引核对](条文补录14006.lean#L65) · [第 33 条 · 转引依据与办理记录](条文补录14014.lean#L10) · [34](施行日期.lean#L1) |
| [红河哈尼族彝族自治州蒙自城市管理条例](原文/红河哈尼族彝族自治州蒙自城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L26) · [第 3 条 · 适用语境与履行义务](条文补录14028.lean#L164) · [第 4 条 · 机构身份与应办事项记录](条文补录14018.lean#L190) · [第 5 条 · 指定主体实际经办的核对](条文补录14016.lean#L27) · [第 6 条 · 机构身份与权利行使记录](条文补录14018.lean#L208) · [第 7 条 · 同一义务下的连续要求记录](条文补录14003.lean#L62) · [第 8 条 · 机构身份与应办事项记录](条文补录14018.lean#L226) · [第 9 条 · 同句分段核对禁止与义务](条文补录14019.lean#L30) · [第 10 条 · 并列主体的禁止行为](条文补录14023.lean#L11) · [第 11 条 · 机构身份与应办事项记录](条文补录14018.lean#L244) · [第 12 条 · 机构身份与应办事项记录](条文补录14018.lean#L262) · [第 13 条 · 机构身份与应办事项记录](条文补录14018.lean#L280) · [第 14 条 · 制度建立和完善分项核对](条文补录14015.lean#L11) · [15](红河哈尼族彝族自治州蒙自城市管理条例.lean#L11) · [第 16 条 · 适用语境与禁止行为](条文补录14028.lean#L181) · [第 17 条 · 逐项要求的履行记录](条文补录14011.lean#L12) · [第 18 条 · 同句分段核对义务与义务](条文补录14019.lean#L48) · [第 19 条 · 适用语境与履行义务](条文补录14028.lean#L198) · [第 20 条 · 同句分段核对义务与禁止](条文补录14019.lean#L66) · [第 21 条 · 主语或事项与履行记录](条文补录14009.lean#L30) · [第 22 条 · 并列主体的禁止行为](条文补录14023.lean#L26) · [第 23 条 · 限定方式与履行义务](条文补录14028.lean#L215) · [24](红河哈尼族彝族自治州蒙自城市管理条例.lean#L29) · [第 25 条 · 机构身份与应办事项记录](条文补录14018.lean#L298) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 27 条 · 适用语境与履行义务](条文补录14028.lean#L232) · [第 28 条 · 单项政策用词核对](条文补录14021.lean#L10) · [第 29 条 · 同一义务下的连续要求记录](条文补录14003.lean#L79) · [第 30 条 · 机构身份与职责记录](条文补录14018.lean#L316) · [第 31 条 · 逐项禁止与行为发生核对](条文补录14017.lean#L12) · [第 32 条 · 适用语境与履行义务](条文补录14028.lean#L249) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 34 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 35 条 · 适用语境与履行义务](条文补录14028.lean#L266) · [第 36 条 · 机构身份与可选事项记录](条文补录14018.lean#L334) · [第 37 条 · 机构身份与应办事项记录](条文补录14018.lean#L352) · [第 38 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 39 条 · 适用语境与选择办理](条文补录14028.lean#L283) · [第 40 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 42 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 43 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 44 条 · 分工和事项分别核对](条文补录14008.lean#L10) · [第 45 条 · 刑事责任分支](条文补录14025.lean#L26) · [第 46 条 · 处分对象及认定核对](条文补录14006.lean#L83) · [第 47 条 · 指定主体实际经办的核对](条文补录14016.lean#L44) · [第 48 条 · 何时开始施行](条文补录14201.lean#L28) |
| [红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例](原文/红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L65) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域边界与适用事项比对](条文补录14027.lean#L41) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 明列依据与办理记录核对](条文补录14002.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录14016.lean#L61) · [第 7 条 · 适用语境与选择办理](条文补录14028.lean#L300) · [第 8 条 · 列举前两项分别核对](条文补录14012.lean#L11) · [第 9 条 · 逐项要求的履行记录](条文补录14011.lean#L29) · [10](红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例.lean#L56) · [11](红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例.lean#L11) · [第 12 条 · 机构身份与可选事项记录](条文补录14018.lean#L370) · [第 13 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L63) · [第 14 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L80) · [第 15 条 · 机构身份与应办事项记录](条文补录14018.lean#L388) · [第 16 条 · 机构身份与应办事项记录](条文补录14018.lean#L406) · [第 17 条 · 机构身份与应办事项记录](条文补录14018.lean#L424) · [第 18 条 · 列举事项的分项归属](条文补录14011.lean#L46) · [第 19 条 · 列明手段与对应事项核对](条文补录14013.lean#L11) · [第 20 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [21](红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例.lean#L30) · [第 22 条 · 机构身份与应办事项记录](条文补录14018.lean#L442) · [第 23 条 · 机构身份与应办事项记录](条文补录14018.lean#L460) · [第 24 条 · 正向行为及其限定核对](条文补录14024.lean#L76) · [第 25 条 · 机构身份与应办事项记录](条文补录14018.lean#L478) · [第 26 条 · 机构身份与应办事项记录](条文补录14018.lean#L496) · [第 27 条 · 两处明示条件及对应事项核对](条文补录14005.lean#L12) · [第 28 条 · 刑事责任分支](条文补录14025.lean#L39) · [第 29 条 · 刑事责任分支](条文补录14025.lean#L52) · [第 30 条 · 何时开始施行](条文补录14201.lean#L42) |
