# 林芝市地方性法规

[返回西藏自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 434 / 434 个可计条号，其中 425 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [林芝市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756)

索引公布日 2024-12-06，施行日 2024-12-06。

> 第二条　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻新时代党的治藏方略，聚焦“四件大事”、聚力“四个创建”，依照法定职权和法定程序举行会议、开展工作。

[第 2 条 · 常委会会议与工作 · 查看 Lean 形式化](林芝市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议与工作。核对法定职权和法定程序两项条件 -/
def article2 (authority procedure : Bool) : Bool :=
  authority && procedure

theorem statutoryProcessNeedsAuthority (procedure : Bool) : article2 false procedure = false := by
  simp [article2]

example : article2 true true = true := by decide
example : article2 true false = false := by decide
```

</details>

> 第三条　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。

[第 3 条 · 全过程人民民主 · 查看 Lean 形式化](林芝市人民代表大会常务委员会议事规则.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全过程人民民主。核对密切联系、听取意见与建议、体现人民意志和保障人民权益 -/
def article3 (contact listening respectingWill protectingRights : Bool) : Bool :=
  contact && listening && respectingWill && protectingRights

theorem publicParticipationRequiresListening (contact will rights : Bool) : article3 contact false will rights = false := by
  simp [article3]

example : article3 true true true true = true := by decide
example : article3 true true true false = false := by decide
```

</details>

> 第十七条　常务委员会会议运用现代信息技术，推进会议文件资料电子化，为常务委员会组成人员和列席人员履职提供便利和服务。

[第 17 条 · 会议文件电子化 · 查看 Lean 形式化](林芝市人民代表大会常务委员会议事规则.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议文件电子化。以委员和列席人员同时受到履职便利为服务范围 -/
def article17 (electronic helpsMembers helpsAttendees : Bool) : Bool :=
  electronic && helpsMembers && helpsAttendees

theorem electronicServiceIncludesAttendees : article17 true true false = false := by
  decide

example : article17 true true true = true := by decide
example : article17 true true false = false := by decide
```

</details>

> 第二十二条　常务委员会全体会议听取议案说明后，召开分组会议进行审议；必要时，召开联组会议进行审议。

[第 22 条 · 议案审议 · 查看 Lean 形式化](林芝市人民代表大会常务委员会议事规则.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案审议。听取议案说明后召开分组会议，必要时还召开联组会议 -/
def article22 (heard grouped jointNeeded jointHeld : Bool) : Bool :=
  !heard || (grouped && (!jointNeeded || jointHeld))

theorem jointMeetingDoesNotReplaceGroups (needed : Bool) : article22 true false needed true = false := by
  simp [article22]

example : article22 true true false false = true := by decide
example : article22 true true true false = false := by decide
```

</details>

> 第三十四条　质询案在主任会议作出交受质询机关答复的决定前，提案人要求撤回的，该质询案自行失效。
> 主任会议作出交受质询机关答复的决定以后，提案人要求撤回的，该议案自行失效。

[第 34 条 · 质询案撤回 · 查看 Lean 形式化](林芝市人民代表大会常务委员会议事规则.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案撤回。提案人要求撤回时，交答复决定作出前后均自行失效 -/
inductive ReferralStage where
  | beforeDecision
  | afterDecision

def automaticallyInvalidated (stage : ReferralStage) (requestedByProposer : Bool) : Bool :=
  match stage with
  | .beforeDecision => requestedByProposer
  | .afterDecision => requestedByProposer

theorem withdrawalInvalidatesInBothStages (stage : ReferralStage) :
    automaticallyInvalidated stage true = true := by
  cases stage <;> rfl

example : automaticallyInvalidated .afterDecision true = true := by decide
example : automaticallyInvalidated .beforeDecision false = false := by decide
```

</details>

> 第三十五条　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。

[第 35 条 · 特定问题调查委员会 · 查看 Lean 形式化](林芝市人民代表大会常务委员会议事规则.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定问题调查委员会。核对职权范围、需要决议决定及重大事实不清三项许可条件 -/
def article35 (withinPower decisionNeeded unclear : Bool) : Bool :=
  withinPower && decisionNeeded && unclear

theorem investigationNeedsUnclearMaterialFacts (power needed : Bool) : article35 power needed false = false := by
  simp [article35]

example : article35 true true true = true := by decide
example : article35 true false true = false := by decide
```

</details>

### [林芝市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000)

索引公布日 2025-06-05，施行日 2025-06-05。

> 第三条　市人民代表大会坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持以人民为中心，坚持和发展全过程人民民主，始终同各族人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益，接受人民监督。

[第 3 条 · 人大联系人民与监督 · 查看 Lean 形式化](林芝市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人大联系人民与监督。倾听意见建议和接受人民监督是并列要求。 -/
def publicParticipationCondition (heard : Bool) (supervised : Bool) : Bool :=
  heard && supervised

theorem publicParticipation_iff (heard : Bool) (supervised : Bool) :
    publicParticipationCondition heard supervised = true ↔ heard = true ∧ supervised = true := by
  simp [publicParticipationCondition, Bool.and_eq_true]

example : publicParticipationCondition true true = true := by decide
example : publicParticipationCondition true false = false := by decide
```

</details>

> 第二十五条　市人民代表大会举行新闻发布会、记者会，根据需要设新闻发言人。
> 市人民代表大会全体会议通过报刊、广播、电视、网络等进行公开报道。

[第 25 条 · 全体会议公开报道 · 查看 Lean 形式化](林芝市人民代表大会议事规则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全体会议公开报道。全体会议通过报刊、广播、电视、网络等公开报道。 -/
def publicReportingCondition (plenary : Bool) (publicReport : Bool) : Bool :=
  !plenary || publicReport

theorem publicReporting_iff (plenary : Bool) (publicReport : Bool) :
    publicReportingCondition plenary publicReport = true ↔ plenary = false ∨ publicReport = true := by
  simp [publicReportingCondition, Bool.or_eq_true]

example : publicReportingCondition true true = true := by decide
example : publicReportingCondition true false = false := by decide
```

</details>

### [林芝市出租房安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c)

索引公布日 2024-12-06，施行日 2025-01-01。

> 第二条　本市行政区域内出租房的租赁、治安、消防等安全管理及其监督活动，适用本条例。
> 本条例所称出租房，是指出租人将其房屋依照约定交付承租人使用、收益，承租人支付租金，用于居住、生产经营的各类房屋；不包括民宿、旅馆业客房。

[第 2 条 · 房屋租赁安全管理适用范围 · 查看 Lean 形式化](林芝市出租房安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋租赁安全管理适用范围。以市内安全管理及监督为范围，并核对约定交付供使用收益、付租、用途和两类排除项 -/
def article2 (inCity safetyActivity delivered rent qualifyingUse homestay hotel : Bool) : Bool :=
  inCity && safetyActivity && delivered && rent && qualifyingUse && !homestay && !hotel

theorem hotelRoomsExcludedFromRentalScope (city activity delivered rent use stay : Bool) : article2 city activity delivered rent use stay true = false := by
  simp [article2]

example : article2 true true true true true false false = true := by decide
example : article2 true true true true true true false = false := by decide
```

</details>

> 第十条　任何单位和个人对在房屋租赁安全管理过程中获悉的相关房屋及个人信息，应当依法予以保密，不得泄露、出售或者非法提供给他人。

[第 10 条 · 租赁管理信息保密 · 查看 Lean 形式化](林芝市出租房安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 租赁管理信息保密。对管理中获悉的房屋或个人信息，核对保密及禁止泄露、出售或非法提供的要求 -/
def article10 (learnedInManagement covered keptConfidential disclosed sold unlawfullyProvided : Bool) : Bool :=
  !(learnedInManagement && covered) || (keptConfidential && !disclosed && !sold && !unlawfullyProvided)

theorem sellingCoveredInformationViolatesConfidentiality (kept disclosed provided : Bool) : article10 true true kept disclosed true provided = false := by
  simp [article10]

example : article10 true true true false false false = true := by decide
example : article10 true true true false false true = false := by decide
```

</details>

> 第十八条　公安机关对出租房实行治安管理，建立信息登记、安全检查等管理制度。

[第 18 条 · 出租房治安管理制度 · 查看 Lean 形式化](林芝市出租房安全管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租房治安管理制度。核对公安机关建立信息登记和安全检查两项行政制度 -/
def article18 (registrationSystem inspectionSystem : Bool) : Bool :=
  registrationSystem && inspectionSystem

theorem registrationAloneInsufficient : article18 true false = false := by
  decide

example : article18 true true = true := by decide
example : article18 true false = false := by decide
```

</details>

> 第二十二条　出租房应当符合下列消防安全要求：
> （一）疏散楼梯、疏散通道、安全出口、逃生窗等设施的设置符合国家、自治区消防技术标准；
> （二）建筑外窗一般不得设置影响逃生和灭火救援的障碍物，确需安装金属栅栏等设施的，应当便于从内部开启；
> （三）建筑外墙装修装饰、建筑屋面使用以及广告牌等设施的设置，不得影响防火、逃生和灭火救援；
> （四）按照消防安全技术标准，在出入口、主要通道等公共区域方便取用的位置配备灭火、逃生器材，并保证其正常使用；
> （五）法律、法规规定的其他消防安全要求。
> 集中式租赁住房出租人应当在每间居室以及公共区域安装火灾探测报警器或者智能火灾预警装置，在公共区域安装应急照明灯，并在每间居室张贴应急疏散路线图。
> 鼓励在出租住房安装简易消防设施，配备防烟面罩、强光手电筒、救生缓降器、自救呼吸器等逃生辅助装置。

[第 22 条 · 出租房消防合规 · 查看 Lean 形式化](林芝市出租房安全管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租房消防合规。抽象核对技术标准合规与集中式租赁住房的附加合规要求 -/
def article22 (generalCompliance centralized extraCompliance : Bool) : Bool :=
  generalCompliance && (!centralized || extraCompliance)

theorem centralizedRentalsRequireAdditionalCompliance : article22 true true false = false := by
  decide

example : article22 true false false = true := by decide
example : article22 true true false = false := by decide
```

</details>

> 第二十三条　出租人、承租人不得实施下列不符合消防安全要求的行为：
> （一）违反消防安全要求分隔房屋；
> （二）违反规定在出租房所在建筑的公共部位堆放可燃物；
> （三）违反规定在出租房内生产、储存、销售、使用、销毁易燃、易爆危险品；
> （四）私拉乱接电线、超负荷用电，违反规定在出租房内安装、使用电器、燃气设施。
> （五）法律、法规规定的其他危害消防安全的行为。

[第 23 条 · 禁止违反出租房消防要求 · 查看 Lean 形式化](林芝市出租房安全管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止违反出租房消防要求。核对出租人或承租人违规分隔房屋的禁止条款 -/
def article23 (landlord tenant unlawfulPartition : Bool) : Bool :=
  (landlord || tenant) && unlawfulPartition

theorem unlawfulPartitionByTenantProhibited : article23 false true true = true := by
  decide

example : article23 true false true = true := by decide
example : article23 true false false = false := by decide
```

</details>

> 第三十七条　违反本条例规定应当给予处罚的其他行为，按照有关法律、法规的规定执行。

[第 37 条 · 其他应处罚行为 · 查看 Lean 形式化](林芝市出租房安全管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他应处罚行为。对违反本条例且应处罚的其他行为转引有关法律法规 -/
def article37 (otherAct violatesRegulation punishable : Bool) : Bool :=
  otherAct && violatesRegulation && punishable

theorem crossReferenceRequiresPunishableViolation (otherAct : Bool) : article37 otherAct true false = false := by
  simp [article37]

example : article37 true true true = true := by decide
example : article37 true true false = false := by decide
```

</details>

### [林芝市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b)

索引公布日 2024-12-06，施行日 2024-12-06。

> 第十条　市人民代表大会常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排。

[第 10 条 · 地方立法统筹形式 · 查看 Lean 形式化](林芝市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方立法统筹形式。常委会通过立法规划、年度计划等形式统筹立法。 -/
def legislativeCoordinationCondition (planning : Bool) (annualPlan : Bool) (otherForm : Bool) : Bool :=
  planning || annualPlan || otherForm

theorem legislativeCoordination_iff (planning : Bool) (annualPlan : Bool) (otherForm : Bool) :
    legislativeCoordinationCondition planning annualPlan otherForm = true ↔ (planning = true ∨ annualPlan = true) ∨ otherForm = true := by
  simp [legislativeCoordinationCondition, Bool.or_eq_true]

example : legislativeCoordinationCondition false true false = true := by decide
example : legislativeCoordinationCondition false false false = false := by decide
```

</details>

> 第十九条　在市人民代表大会闭会期间，向市人民代表大会提出的法规案，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会依据本条例的有关程序审议后，决定提请市人民代表大会会议审议的，由市人民代表大会常务委员会或者提案人向大会全体会议作说明。

[第 19 条 · 闭会期间法规案的说明程序 · 查看 Lean 形式化](林芝市地方立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间法规案的说明程序。常委会依程序审议并决定提请大会会议审议后，由常委会或提案人向大会全体会议说明。 -/
def billExplanationCondition (recess : Bool) (reviewed : Bool) (referred : Bool) (committeeExplains : Bool) (sponsorExplains : Bool) : Bool :=
  recess && reviewed && referred && (committeeExplains || sponsorExplains)

theorem billExplanation_iff (recess : Bool) (reviewed : Bool) (referred : Bool) (committeeExplains : Bool) (sponsorExplains : Bool) :
    billExplanationCondition recess reviewed referred committeeExplains sponsorExplains = true ↔ ((recess = true ∧ reviewed = true) ∧ referred = true) ∧ (committeeExplains = true ∨ sponsorExplains = true) := by
  simp [billExplanationCondition, Bool.and_eq_true, Bool.or_eq_true]

example : billExplanationCondition true true true false true = true := by decide
example : billExplanationCondition true true false false true = false := by decide
```

</details>

> 第二十条　市人民代表大会常务委员会依照前款规定审议法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈。

[第 20 条 · 征求代表意见及反馈 · 查看 Lean 形式化](林芝市地方立法条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征求代表意见及反馈。常委会依前条程序审议时，须通过多种形式征求代表意见并反馈。 -/
def representativeFeedbackCondition (coveredReview : Bool) (multipleForms : Bool) (feedback : Bool) : Bool :=
  !coveredReview || (multipleForms && feedback)

theorem representativeFeedback_iff (coveredReview : Bool) (multipleForms : Bool) (feedback : Bool) :
    representativeFeedbackCondition coveredReview multipleForms feedback = true ↔ coveredReview = false ∨ (multipleForms = true ∧ feedback = true) := by
  simp [representativeFeedbackCondition, Bool.and_eq_true, Bool.or_eq_true]

example : representativeFeedbackCondition true true true = true := by decide
example : representativeFeedbackCondition true true false = false := by decide
```

</details>

> 第四十五条　列入市人民代表大会常务委员会审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，搁置审议满两年的，或者因暂不交付表决经过两年没有再列入市人民代表大会常务委员会会议议程审议的，市人民代表大会常务委员会主任会议可以决定终止审议，并向市人民代表大会常务委员会报告，必要时，市人民代表大会常务委员会主任会议也可以决定延期审议。

[第 45 条 · 主任会议终止审议权限 · 查看 Lean 形式化](林芝市地方立法条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任会议终止审议权限。因重大分歧搁置满两年，或者因暂不表决满两年且未再列入议程，主任会议可决定终止审议并报告。 -/
def terminateDeliberationCondition (listed : Bool) (majorDisagreement : Bool) (voteDeferred : Bool) (neverRelisted : Bool) (shelvedYears : Nat) (deferredYears : Nat) : Bool :=
  listed && ((majorDisagreement && decide (2 ≤ shelvedYears)) || ((voteDeferred && neverRelisted) && decide (2 ≤ deferredYears)))

theorem terminateDeliberation_iff (listed : Bool) (majorDisagreement : Bool) (voteDeferred : Bool) (neverRelisted : Bool) (shelvedYears : Nat) (deferredYears : Nat) :
    terminateDeliberationCondition listed majorDisagreement voteDeferred neverRelisted shelvedYears deferredYears = true ↔ listed = true ∧ ((majorDisagreement = true ∧ 2 ≤ shelvedYears) ∨ ((voteDeferred = true ∧ neverRelisted = true) ∧ 2 ≤ deferredYears)) := by
  simp [terminateDeliberationCondition, Bool.and_eq_true, Bool.or_eq_true]

example : terminateDeliberationCondition true true false false 2 0 = true := by decide
example : terminateDeliberationCondition true true true false 1 2 = false := by decide
```

</details>

> 第四十六条　市人民代表大会及其常务委员会制定地方性法规，应当在拟审议通过三十日前，书面征求自治区人民代表大会有关专门委员会或常委会有关工作机构的意见。

[第 46 条 · 书面征求自治区人大有关机构意见 · 查看 Lean 形式化](林芝市地方立法条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面征求自治区人大有关机构意见。市人大及其常委会应在拟审议通过三十日前书面征求自治区人大有关专门委员会或常委会有关工作机构意见。 -/
def consultationDeadlineCondition (written : Bool) (properBody : Bool) (daysBefore : Nat) : Bool :=
  written && properBody && decide (30 ≤ daysBefore)

theorem consultationDeadline_iff (written : Bool) (properBody : Bool) (daysBefore : Nat) :
    consultationDeadlineCondition written properBody daysBefore = true ↔ (written = true ∧ properBody = true) ∧ 30 ≤ daysBefore := by
  simp [consultationDeadlineCondition, Bool.and_eq_true]

example : consultationDeadlineCondition true true 30 = true := by decide
example : consultationDeadlineCondition true true 29 = false := by decide
```

</details>

> 第五十四条　交付市人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由市人民代表大会主席团或者常务委员会主任会议决定是否列入会议议程。

[第 54 条 · 未获通过法规案重新提出 · 查看 Lean 形式化](林芝市地方立法条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过法规案重新提出。全体会议表决未通过的法规案，提案人认为必须制定的，可依规定程序重新提出。 -/
def resubmitBillCondition (failedVote : Bool) (sponsorDeemsNecessary : Bool) (procedureFollowed : Bool) : Bool :=
  failedVote && sponsorDeemsNecessary && procedureFollowed

theorem resubmitBill_iff (failedVote : Bool) (sponsorDeemsNecessary : Bool) (procedureFollowed : Bool) :
    resubmitBillCondition failedVote sponsorDeemsNecessary procedureFollowed = true ↔ (failedVote = true ∧ sponsorDeemsNecessary = true) ∧ procedureFollowed = true := by
  simp [resubmitBillCondition, Bool.and_eq_true]

example : resubmitBillCondition true true true = true := by decide
example : resubmitBillCondition true false true = false := by decide
```

</details>

### [林芝市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03)

索引公布日 2022-04-02，施行日 2022-06-01。

> 第二十六条　机动车辆、非机动车辆停放应当遵守“规范停车、不越线、不越界”的原则，不得占用或者堵塞盲行道、消防通道、疏散通道等专用通道，不得在人行道、公交站点、广场、步行街、城市绿地及其他公共场所乱停乱放、越线停车，不得有碍市容市貌和环境卫生整洁。

[第 26 条 · 机动车、非机动车停车限制 · 查看 Lean 形式化](林芝市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车、非机动车停车限制。禁止占用或者堵塞专用通道，禁止在公共场所乱停或越线停车。 -/
def parkingViolationCondition (blocksReservedRoute : Bool) (publicPlace : Bool) (disorderlyOrOverLine : Bool) : Bool :=
  blocksReservedRoute || (publicPlace && disorderlyOrOverLine)

theorem parkingViolation_iff (blocksReservedRoute : Bool) (publicPlace : Bool) (disorderlyOrOverLine : Bool) :
    parkingViolationCondition blocksReservedRoute publicPlace disorderlyOrOverLine = true ↔ blocksReservedRoute = true ∨ (publicPlace = true ∧ disorderlyOrOverLine = true) := by
  simp [parkingViolationCondition, Bool.and_eq_true, Bool.or_eq_true]

example : parkingViolationCondition false true true = true := by decide
example : parkingViolationCondition false false true = false := by decide
```

</details>

> 第三十七条　医疗机构、科研单位、屠宰场、生物制品厂、畜牧兽医等单位和私营者产生的危险废物，应当按照国家相关规定处理。

[第 37 条 · 危险废物的管理规范适用 · 查看 Lean 形式化](林芝市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险废物的管理规范适用。所列单位和私营者产生的危险废物依国家相关规定处理。 -/
def nationalWasteRulesCondition (coveredGenerator : Bool) (hazardousWaste : Bool) : Bool :=
  coveredGenerator && hazardousWaste

theorem nationalWasteRules_iff (coveredGenerator : Bool) (hazardousWaste : Bool) :
    nationalWasteRulesCondition coveredGenerator hazardousWaste = true ↔ coveredGenerator = true ∧ hazardousWaste = true := by
  simp [nationalWasteRulesCondition, Bool.and_eq_true]

example : nationalWasteRulesCondition true true = true := by decide
example : nationalWasteRulesCondition true false = false := by decide
```

</details>

> 第五十条　违反本条例第二十八条规定的，予以警告，责令改正，拒不改正的，予以没收，并按照家畜每头二百元、家禽每只一百元的标准处以罚款。

[第 50 条 · 拒不改正后的罚款计量 · 查看 Lean 形式化](林芝市市容和环境卫生管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正后的罚款计量。违反第二十八条的先警告并责令改正，拒不改正的没收并按家畜每头二百元、家禽每只一百元罚款。 -/
def fine (violated refused : Bool) (livestock poultry : Nat) : Nat :=
  if violated && refused then 200 * livestock + 100 * poultry else 0

theorem fineOnRefusal (livestock poultry : Nat) :
    fine true true livestock poultry = 200 * livestock + 100 * poultry := by
  rfl

example : fine true true 2 3 = 700 := by decide
example : fine true false 2 3 = 0 := by decide
```

</details>

> 第五十六条　本条例规定的代为履行费用及造成的损失由违法行为人承担；违法行为人拒不履行给付义务的，依法追偿。

[第 56 条 · 代为履行费用和损失的追偿 · 查看 Lean 形式化](林芝市市容和环境卫生管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代为履行费用和损失的追偿。代为履行费用及造成的损失由违法行为人承担，拒不履行给付义务的依法追偿。 -/
def recoverSubstitutePerformanceCondition (violator : Bool) (coveredPayment : Bool) (refused : Bool) : Bool :=
  violator && coveredPayment && refused

theorem recoverSubstitutePerformance_iff (violator : Bool) (coveredPayment : Bool) (refused : Bool) :
    recoverSubstitutePerformanceCondition violator coveredPayment refused = true ↔ (violator = true ∧ coveredPayment = true) ∧ refused = true := by
  simp [recoverSubstitutePerformanceCondition, Bool.and_eq_true]

example : recoverSubstitutePerformanceCondition true true true = true := by decide
example : recoverSubstitutePerformanceCondition true true false = false := by decide
```

</details>

### [林芝市生态公益林保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e)

索引公布日 2019-12-05，施行日 2020-01-01。

> 第二条　本条例所称生态公益林，是指维护和改善生态环境，保持生态平衡，维护生物多样性，满足社会需求和可持续发展为主体功能，依据国家规定和有关标准划定，并纳入中央财政森林生态效益补偿基金范围的森林、林木和林地，包括防护林和特种用途林。
> 本市行政区域内的生态公益林分为国家级公益林和地方重点公益林。

[第 2 条 · 生态公益林行政分类 · 查看 Lean 形式化](林芝市生态公益林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态公益林行政分类。核对主体功能、依法划定和纳入中央财政补偿基金范围 -/
def article2 (forestCategory primaryFunctions designated coveredByFund : Bool) : Bool :=
  forestCategory && primaryFunctions && designated && coveredByFund

theorem designationAloneDoesNotEstablishFundCoverage (forest functions : Bool) : article2 forest functions true false = false := by
  simp [article2]

example : article2 true true true true = true := by decide
example : article2 true true true false = false := by decide
```

</details>

> 第十条　一级国家级公益林按照国家对生态保护红线的管控要求予以保护，其范围内不得开展任何生产经营活动；二级国家级公益林范围内，以不破坏森林植被和生物多样性为前提，经自治区人民政府批准，可以合理利用林地资源和森林景观资源，适度开展林下种养殖和森林游憩等非木质资源开发活动。

[第 10 条 · 国家级公益林的非木质资源开发审批 · 查看 Lean 形式化](林芝市生态公益林保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家级公益林的非木质资源开发审批。一级公益林禁止生产经营，二级的适度非木质开发还须符合保护条件并取得自治区政府批准 -/
def article10 (levelTwo moderateNonTimber protectedResources approved : Bool) : Bool :=
  levelTwo && moderateNonTimber && protectedResources && approved

theorem levelTwoDevelopmentNeedsApproval (moderate resourcesProtected : Bool) : article10 true moderate resourcesProtected false = false := by
  simp [article10]

example : article10 true true true true = true := by decide
example : article10 false true true true = false := by decide
```

</details>

> 第十七条　市、县（区）人民政府林业和草原主管部门负责组织生态公益林的森林病虫害检疫和防治工作，加强病虫害防治体系建设，定期对病虫害发生、发展情况进行预警预报，制定防控预案，实现减灾防灾。

[第 17 条 · 林业和草原主管部门职责 · 查看 Lean 形式化](林芝市生态公益林保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林业和草原主管部门职责。抽象核对体系建设、定期预警预报、制定预案三项管理职责 -/
def article17 (system regularForecasts plan : Bool) : Bool :=
  system && regularForecasts && plan

theorem forestryAdministrationNeedsRegularForecasts : article17 true false true = false := by
  decide

example : article17 true true true = true := by decide
example : article17 true false true = false := by decide
```

</details>

> 第二十五条　护林组长、村级护林员应当履行下列职责：
> 制止破坏生态公益林及其他违反林业管理规定的行为并及时上报；
> 宣传生态公益林保护管理规定，维护生态公益林保护设施和界标（牌）；
> （三）及时报告疑似森林病虫害疫情、野生动物疫源疫病；
> （四）收集清理管护区内白色垃圾和各类废弃物；
> （五）法律、法规规定的其他管护职责。

[第 25 条 · 护林职责 · 查看 Lean 形式化](林芝市生态公益林保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 护林职责。核对制止并上报破坏行为、宣传规定、维护设施与清理废弃物四项职责 -/
def article25 (stops reports publicizes maintains cleans : Bool) : Bool :=
  stops && reports && publicizes && maintains && cleans

theorem stoppingDamageRequiresReporting (publicizes maintains cleans : Bool) : article25 true false publicizes maintains cleans = false := by
  simp [article25]

example : article25 true true true true true = true := by decide
example : article25 true false true true true = false := by decide
```

</details>

> 第三十条　森林生态效益补偿基金由中央财政预算安排，用于生态公益林的营造、抚育、保护和管理，包括管护补助和公共管护等支出。

[第 30 条 · 森林生态效益补偿基金 · 查看 Lean 形式化](林芝市生态公益林保护条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林生态效益补偿基金。核对中央财政预算来源及所列公益林支出用途 -/
def article30 (central afforestation tending protection management : Bool) : Bool :=
  central && (afforestation || tending || protection || management)

theorem fundNeedsCentralBudgetAndQualifyingUse : article30 true false false false false = false := by
  decide

example : article30 true false false false true = true := by decide
example : article30 false false false true false = false := by decide
```

</details>

> 第三十七条　国家机关工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）未经有关程序审核审批，擅自批准占用生态公益林林地的；
> （二）对病虫害防治不利，对盗伐滥伐和乱征滥占生态公益林地打击不力等人为因素造成生态公益林资源减少、质量下降的；
> （三）挪用、挤占、截留、贪污森林生态效益补偿基金、森林植被恢复费和扣减的管护补助资金的；
> （四）其他滥用职权、玩忽职守、徇私舞弊造成生态公益林毁坏的。

[第 37 条 · 国家机关工作人员处分 · 查看 Lean 形式化](林芝市生态公益林保护条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家机关工作人员处分。对擅批占地、基金相关违法和致使公益林毁坏的其他职务违法核对行政处分触发条件 -/
def article37 (stateWorker unauthorizedApproval fundMisconduct otherMisconductCausedDamage : Bool) : Bool :=
  stateWorker && (unauthorizedApproval || fundMisconduct || otherMisconductCausedDamage)

theorem unauthorizedApprovalTriggersDiscipline (fund damage : Bool) : article37 true true fund damage = true := by
  simp [article37]

example : article37 true false true false = true := by decide
example : article37 true false false false = false := by decide
```

</details>

### [林芝市红色文化资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258)

索引公布日 2023-12-06，施行日 2024-01-01。

> 第三条　本条例所称红色文化资源，是指中国共产党领导各族人民在革命、建设、改革进程中和中国特色社会主义新时代伟大实践中，在本市行政区域内形成的具有历史价值、教育意义、纪念意义的红色文化物质资源和精神资源：
> （一）重要机构、会议、事件、战役、战斗的遗址或者旧址；
> （二）重要人物和具有重要影响的英雄烈士的故居、旧居、活动地、殉难地和遗物；
> （三）烈士陵园和纪念堂馆、碑亭、雕塑等纪念设施或者场所；
> （四）重要的著作、手稿、文电、报刊、影像、文件、代表性的文学、艺术作品等文献资料和档案资料；
> （五）其他与红色文化相关的具有代表性的遗址、遗迹、实物和纪念设施。

[第 3 条 · 红色文化资源的认定范围 · 查看 Lean 形式化](林芝市红色文化资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化资源的认定范围。形成地点、形成背景、所列价值与资源类别共同限定认定范围。 -/
def resourceScopeCondition (localOrigin : Bool) (coveredContext : Bool) (qualifyingValue : Bool) (listedCategory : Bool) : Bool :=
  localOrigin && coveredContext && qualifyingValue && listedCategory

theorem resourceScope_iff (localOrigin : Bool) (coveredContext : Bool) (qualifyingValue : Bool) (listedCategory : Bool) :
    resourceScopeCondition localOrigin coveredContext qualifyingValue listedCategory = true ↔ ((localOrigin = true ∧ coveredContext = true) ∧ qualifyingValue = true) ∧ listedCategory = true := by
  simp [resourceScopeCondition, Bool.and_eq_true]

example : resourceScopeCondition true true true true = true := by decide
example : resourceScopeCondition false true true true = false := by decide
```

</details>

> 第五条　红色文化资源保护利用工作，遵循党委领导、人大监督、政府负责、部门协同、社会参与的工作机制。

[第 5 条 · 保护利用工作机制 · 查看 Lean 形式化](林芝市红色文化资源保护利用条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护利用工作机制。保护利用工作遵循党委领导、人大监督、政府负责、部门协同、社会参与。 -/
def workMechanismCondition (partyLead : Bool) (congressOversight : Bool) (governmentResponsibility : Bool) (departmentCoordination : Bool) (publicParticipation : Bool) : Bool :=
  partyLead && congressOversight && governmentResponsibility && departmentCoordination && publicParticipation

theorem workMechanism_iff (partyLead : Bool) (congressOversight : Bool) (governmentResponsibility : Bool) (departmentCoordination : Bool) (publicParticipation : Bool) :
    workMechanismCondition partyLead congressOversight governmentResponsibility departmentCoordination publicParticipation = true ↔ (((partyLead = true ∧ congressOversight = true) ∧ governmentResponsibility = true) ∧ departmentCoordination = true) ∧ publicParticipation = true := by
  simp [workMechanismCondition, Bool.and_eq_true]

example : workMechanismCondition true true true true true = true := by decide
example : workMechanismCondition true true true true false = false := by decide
```

</details>

> 第八条　市、县（市、区）人民政府成立由相关领域专业人士组成的红色文化资源保护利用专家委员会，对红色文化资源调查认定和保护管理等工作提供咨询、论证、评审等意见。

[第 8 条 · 专家委员会的组成与职责 · 查看 Lean 形式化](林芝市红色文化资源保护利用条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会的组成与职责。市、县级政府成立专业人士组成的专家委员会，提供咨询、论证、评审等意见。 -/
def expertCommitteeCondition (formed : Bool) (professionalMembers : Bool) (providesOpinion : Bool) : Bool :=
  formed && professionalMembers && providesOpinion

theorem expertCommittee_iff (formed : Bool) (professionalMembers : Bool) (providesOpinion : Bool) :
    expertCommitteeCondition formed professionalMembers providesOpinion = true ↔ (formed = true ∧ professionalMembers = true) ∧ providesOpinion = true := by
  simp [expertCommitteeCondition, Bool.and_eq_true]

example : expertCommitteeCondition true true true = true := by decide
example : expertCommitteeCondition true false true = false := by decide
```

</details>

> 第二十八条　市、县（市、区）人民政府应当深入挖掘本行政区域红色文化资源的历史价值和时代内涵，推进重点文物保护单位、重点爱国主义教育基地等红色文化资源开放共享，组织开展国防教育、爱国主义教育、革命传统教育和民族团结进步教育，传承红色文化，弘扬老西藏精神、两路精神，铸牢中华民族共同体意识。

[第 28 条 · 红色文化资源开放共享 · 查看 Lean 形式化](林芝市红色文化资源保护利用条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化资源开放共享。市、县级政府推进重点文物保护单位、重点爱国主义教育基地等红色文化资源开放共享。 -/
def sharedAccessCondition (coveredGovernment : Bool) (coveredResource : Bool) (promoted : Bool) : Bool :=
  !(coveredGovernment && coveredResource) || promoted

theorem sharedAccess_iff (coveredGovernment : Bool) (coveredResource : Bool) (promoted : Bool) :
    sharedAccessCondition coveredGovernment coveredResource promoted = true ↔ (coveredGovernment = false ∨ coveredResource = false) ∨ promoted = true := by
  simp [sharedAccessCondition, Bool.or_eq_true]

example : sharedAccessCondition true true true = true := by decide
example : sharedAccessCondition true true false = false := by decide
```

</details>

### [林芝市雅鲁藏布江保护条例](https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea)

索引公布日 2023-04-03，施行日 2023-05-01。

> 第二条　本条例适用于本市雅鲁藏布江流域生态和生物多样性保护、污染防治、绿色发展、跨区域协作等活动。
> 本条例所称雅鲁藏布江流域，是指本市行政区域内由雅鲁藏布江干流、支流、湖泊、湿地等形成的集水区域。

[第 2 条 · 流域及条例适用范围 · 查看 Lean 形式化](林芝市雅鲁藏布江保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域及条例适用范围。核对市内集水区域和流域保护、污染防治、绿色发展、跨区域协作的活动类型 -/
def article2 (withinCity catchment qualifyingActivity : Bool) : Bool :=
  withinCity && catchment && qualifyingActivity

theorem scopeIsLimitedToMunicipalCatchment (catchment activity : Bool) : article2 false catchment activity = false := by
  simp [article2]

example : article2 true true true = true := by decide
example : article2 true false true = false := by decide
```

</details>

> 第五条　雅鲁藏布江流域村(居)民委员会协助乡(镇)人民政府、街道办事处做好雅鲁藏布江流域生态和生物多样性保护具体工作。鼓励将雅鲁藏布江流域生态和生物多样性保护纳入村规民约、居民公约。

[第 5 条 · 基层协助与自治公约 · 查看 Lean 形式化](林芝市雅鲁藏布江保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层协助与自治公约。核对流域村居委会协助所列基层机关的职责，民约纳入另属鼓励事项 -/
structure CommitteeActions where
  assistanceSatisfied : Bool
  conventionEncouragementTaken : Bool

def article5 (basinCommittee assists includedInConvention : Bool) : CommitteeActions :=
  ⟨!basinCommittee || assists, basinCommittee && includedInConvention⟩

theorem localConventionDoesNotReplaceAssistance :
    (article5 true false true).assistanceSatisfied = false ∧
    (article5 true false true).conventionEncouragementTaken = true := by decide

example : (article5 true true false).assistanceSatisfied = true := by decide
example : (article5 true false true).assistanceSatisfied = false := by decide
```

</details>

> 第二十九条　雅鲁藏布江流域化学品生产企业以及工业集聚区、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等运营、管理单位，应当采取防渗漏、防垮塌等措施，按照国家相关标准建设地下水水质监测井进行监测，防止地下水污染。

[第 29 条 · 地下水污染防治义务 · 查看 Lean 形式化](林芝市雅鲁藏布江保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水污染防治义务。抽象核对流域内所列单位采取污染预防措施和开展符合标准的地下水监测 -/
def article29 (listedBasinOperator preventiveMeasures compliantMonitoring : Bool) : Bool :=
  !listedBasinOperator || (preventiveMeasures && compliantMonitoring)

theorem groundwaterMonitoringDoesNotReplacePrevention : article29 true false true = false := by
  decide

example : article29 true true true = true := by decide
example : article29 true true false = false := by decide
```

</details>

> 第三十二条　市、雅鲁藏布江流域县（区）人民政府农业农村等有关主管部门应当指导农业生产者科学合理施用化肥和农药，推广有机肥使用，推进农作物秸秆综合利用、农用薄膜与农业投入品包装等回收处置，防止农业面源污染。
> 市、雅鲁藏布江流域县(区)人民政府应当依法划定畜禽规模养殖禁养区，指导、监督养殖活动，推广生态养殖。畜禽规模养殖场、养殖小区应当根据污染防治需要，配套建设相应的设施或者委托他人对畜禽尸体、粪便、污水等废弃物进行综合利用和无害化处理。

[第 32 条 · 农业投入品包装和农膜回收 · 查看 Lean 形式化](林芝市雅鲁藏布江保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业投入品包装和农膜回收。市及流域县区有关主管部门推进所列农用材料回收处置 -/
def article32 (coveredDepartment promotesFilmRecycling promotesPackagingRecycling : Bool) : Bool :=
  !coveredDepartment || (promotesFilmRecycling && promotesPackagingRecycling)

theorem agriculturalRecyclingDutyAppliesToCoveredDepartments : article32 true true false = false := by
  decide

example : article32 true true true = true := by decide
example : article32 true false true = false := by decide
```

</details>

> 第三十三条　在雅鲁藏布江流域从事水产养殖应当保护水域生态环境，科学确定养殖密度,合理投饵和使用药物,防止污染水环境。
> 禁止从事对水体有污染的网箱、网栏养殖。

[第 33 条 · 水体污染养殖的禁止范围 · 查看 Lean 形式化](林芝市雅鲁藏布江保护条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水体污染养殖的禁止范围。禁止流域内有水体污染的网箱或网栏养殖 -/
def article33 (inBasin cage enclosure polluting : Bool) : Bool :=
  inBasin && (cage || enclosure) && polluting

theorem pollutingNetEnclosureProhibited : article33 true false true true = true := by
  decide

example : article33 true true false true = true := by decide
example : article33 true false true false = false := by decide
```

</details>

> 第四十九条　雅鲁藏布江流域县（区）人民政府参照市级协作机制，建立相应的跨区域协作机制。

[第 49 条 · 县区跨区域协作机制 · 查看 Lean 形式化](林芝市雅鲁藏布江保护条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县区跨区域协作机制。流域县区政府须参照市级协作机制建立相应机制 -/
def article49 (basinCounty refersToMunicipal establishesMechanism : Bool) : Bool :=
  !basinCounty || (refersToMunicipal && establishesMechanism)

theorem municipalReferenceAloneIsInsufficient : article49 true true false = false := by
  decide

example : article49 true true true = true := by decide
example : article49 true true false = false := by decide
```

</details>

### [林芝市民宿发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869)

索引公布日 2025-12-02。

> 第二十九条　本条例自2026年2月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [林芝市人民代表大会常务委员会议事规则](原文/林芝市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](林芝市人民代表大会常务委员会议事规则.lean#L11) · [3](林芝市人民代表大会常务委员会议事规则.lean#L25) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 6 条 · 决定审批主体](条文补录2201.lean#L12) · [第 7 条 · 过半数](条文补录101.lean#L13) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 10 条 · 制定编制主体](条文补录2201.lean#L25) · [第 11 条 · 条件义务](条文补录401.lean#L28) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 制定编制主体](条文补录2201.lean#L38) · [第 16 条 · 办理程度核对](条文补录2501.lean#L13) · [17](林芝市人民代表大会常务委员会议事规则.lean#L39) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 20 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [22](林芝市人民代表大会常务委员会议事规则.lean#L53) · [第 23 条 · 条件义务](条文补录401.lean#L41) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 25 条 · 可选委托记录](条文补录9901.lean#L12) · [第 26 条 · 按项核对审议与决定事项](条文补录9301.lean#L12) · [第 27 条 · 及时办理](条文补录1201.lean#L26) · [第 28 条 · 条件许可行为](条文补录901.lean#L12) · [第 29 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 30 条 · 条件许可行为](条文补录901.lean#L25) · [第 31 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 32 条 · 条件义务](条文补录401.lean#L54) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [34](林芝市人民代表大会常务委员会议事规则.lean#L67) · [35](林芝市人民代表大会常务委员会议事规则.lean#L89) · [第 36 条 · 义务](行为规范001.lean#L12) · [第 37 条 · 可选决策程序](条文补录3101.lean#L40) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 39 条 · 过半数](条文补录101.lean#L28) · [第 40 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 41 条 · 可选行为记录](条文补录9901.lean#L31) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 43 条 · 决定审批主体](条文补录2201.lean#L51) · [第 44 条 · 办理管理主体](条文补录2201.lean#L64) · [第 45 条 · 办理管理主体](条文补录2201.lean#L77) · [第 46 条 · 并列行为核对](条文补录2301.lean#L12) · [第 47 条 · 决定审批主体](条文补录2201.lean#L90) · [第 48 条 · 何时开始施行](条文补录14401.lean#L14) |
| [林芝市人民代表大会议事规则](原文/林芝市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [3](林芝市人民代表大会议事规则.lean#L11) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 决定审批主体](条文补录2201.lean#L103) · [第 7 条 · 比例下限](条文补录101.lean#L42) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 可选行为记录](条文补录9901.lean#L50) · [第 11 条 · 办理程度核对](条文补录2501.lean#L26) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 13 条 · 可选行为记录](条文补录9901.lean#L69) · [第 14 条 · 过半数](条文补录101.lean#L56) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 16 条 · 过半数](条文补录101.lean#L74) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 18 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 决定审批主体](条文补录2201.lean#L116) · [第 21 条 · 可选行为记录](条文补录9901.lean#L88) · [第 22 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L25) · [25](林芝市人民代表大会议事规则.lean#L26) · [第 26 条 · 决定审批主体](条文补录2201.lean#L129) · [第 27 条 · 办理程度核对](条文补录2501.lean#L39) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 及时办理](条文补录1201.lean#L39) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 32 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 35 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 36 条 · 数量上限](条文补录101.lean#L97) · [第 37 条 · 报告报送要求](条文补录2401.lean#L11) · [第 38 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 39 条 · 及时办理](条文补录1201.lean#L52) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 42 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 44 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 45 条 · 公示公开要求](条文补录2401.lean#L24) · [第 46 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 47 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 49 条 · 条件义务](条文补录401.lean#L80) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 51 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 52 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 53 条 · 分句条件义务](条文补录601.lean#L27) · [第 54 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 55 条 · 主体许可行为](条文补录901.lean#L38) · [第 56 条 · 主体许可行为](条文补录901.lean#L51) · [第 57 条 · 条件义务](条文补录401.lean#L93) · [第 58 条 · 义务](行为规范001.lean#L23) · [第 59 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 60 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 61 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 63 条 · 过半数](条文补录101.lean#L110) · [第 64 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 66 条 · 及时办理](条文补录1201.lean#L65) · [第 67 条 · 何时开始施行](条文补录14201.lean#L14) |
| [林芝市出租房安全管理条例](原文/林芝市出租房安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [2](林芝市出租房安全管理条例.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 协助职责核对](条文补录2801.lean#L26) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [10](林芝市出租房安全管理条例.lean#L26) · [第 11 条 · 任一情形](条文补录001.lean#L14) · [第 12 条 · 两项禁止](条文补录601.lean#L40) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 15 条 · 鼓励事项](条文补录1501.lean#L26) · [第 16 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 17 条 · 期限余量](数值规则.lean#L11) · [18](林芝市出租房安全管理条例.lean#L40) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 未满周岁](条文补录101.lean#L124) · [第 21 条 · 分项义务](条文补录301.lean#L14) · [22](林芝市出租房安全管理条例.lean#L54) · [23](林芝市出租房安全管理条例.lean#L75) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 阶段义务](条文补录501.lean#L28) · [第 27 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 条件许可行为](条文补录901.lean#L64) · [第 29 条 · 分句条件义务](条文补录601.lean#L53) · [第 30 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 正向行为及其限定核对](条文补录14804.lean#L12) · [第 32 条 · 直接负责事项](条文补录801.lean#L26) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 34 条 · 罚款上限](条文补录101.lean#L141) · [第 35 条 · 罚款区间](条文补录001.lean#L32) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L12) · [37](林芝市出租房安全管理条例.lean#L94) · [第 38 条 · 何时开始施行](条文补录001.lean#L45) |
| [林芝市地方立法条例](原文/林芝市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L30) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [10](林芝市地方立法条例.lean#L11) · [第 11 条 · 征求职责核对](条文补录2801.lean#L39) · [第 12 条 · 办理程度核对](条文补录2501.lean#L52) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 15 条 · 清单许可适用](条文补录2001.lean#L27) · [第 16 条 · 清单义务适用](条文补录2001.lean#L41) · [第 17 条 · 分句条件义务](条文补录601.lean#L79) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [19](林芝市地方立法条例.lean#L26) · [20](林芝市地方立法条例.lean#L41) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L52) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 28 条 · 过半数](条文补录101.lean#L152) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 30 条 · 条件义务](条文补录401.lean#L132) · [第 31 条 · 过半数](条文补录101.lean#L165) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 33 条 · 阶段义务](条文补录501.lean#L41) · [第 34 条 · 分句条件义务](条文补录601.lean#L92) · [第 35 条 · 决定审批主体](条文补录2201.lean#L142) · [第 36 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 37 条 · 过半数](条文补录101.lean#L179) · [第 38 条 · 过半数](条文补录101.lean#L193) · [第 39 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 40 条 · 数量下限](条文补录101.lean#L207) · [第 41 条 · 条件义务](条文补录401.lean#L145) · [第 42 条 · 条件义务](条文补录401.lean#L158) · [第 43 条 · 报告报送要求](条文补录2401.lean#L37) · [第 44 条 · 并列行为核对](条文补录2301.lean#L26) · [45](林芝市地方立法条例.lean#L56) · [46](林芝市地方立法条例.lean#L71) · [第 47 条 · 期限余量](数值规则.lean#L25) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 49 条 · 登记备案要求](条文补录2401.lean#L50) · [第 50 条 · 清单义务适用](条文补录2001.lean#L55) · [第 51 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 53 条 · 议程前撤回权核对](条文补录3901.lean#L57) · [54](林芝市地方立法条例.lean#L86) · [第 55 条 · 及时办理](条文补录1201.lean#L78) · [第 56 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 57 条 · 主体许可行为](条文补录901.lean#L77) · [第 58 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 59 条 · 过半数](条文补录101.lean#L220) · [第 60 条 · 清单许可适用](条文补录2001.lean#L69) · [第 61 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 62 条 · 何时开始施行](条文补录14401.lean#L31) |
| [林芝市市容和环境卫生管理条例](原文/林芝市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 及时办理](条文补录1201.lean#L91) · [第 9 条 · 义务与禁止](条文补录601.lean#L105) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 分项义务](条文补录301.lean#L35) · [第 12 条 · 并列三项任务](条文补录1101.lean#L39) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 14 条 · 分项义务](条文补录301.lean#L58) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 16 条 · 条件义务](条文补录401.lean#L171) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 禁止](行为规范001.lean#L37) · [第 19 条 · 办理程度核对](条文补录2501.lean#L65) · [第 20 条 · 规定要求核对](条文补录1401.lean#L13) · [第 21 条 · 禁止](行为规范001.lean#L41) · [第 22 条 · 分项禁止](条文补录301.lean#L76) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 24 条 · 及时办理](条文补录1201.lean#L104) · [第 25 条 · 普遍禁止](条文补录701.lean#L27) · [26](林芝市市容和环境卫生管理条例.lean#L11) · [第 27 条 · 并列两项任务](条文补录1101.lean#L52) · [第 28 条 · 分项禁止](条文补录301.lean#L97) · [第 29 条 · 规定要求核对](条文补录1401.lean#L26) · [第 30 条 · 层级履行核对](条文补录4701.lean#L28) · [第 31 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 33 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 34 条 · 义务](行为规范001.lean#L45) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 36 条 · 明示办理依据核对](条文补录6301.lean#L10) · [37](林芝市市容和环境卫生管理条例.lean#L26) · [第 38 条 · 日数余量](条文补录001.lean#L58) · [第 39 条 · 普遍禁止](条文补录701.lean#L40) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 41 条 · 条件权利行使](条文补录901.lean#L90) · [第 42 条 · 加强工作](条文补录1701.lean#L25) · [第 43 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 44 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L75) · [第 46 条 · 同版引款前件](条文补录10201.lean#L12) · [第 47 条 · 罚款上限](条文补录101.lean#L236) · [第 48 条 · 罚款区间](条文补录001.lean#L88) · [第 49 条 · 罚款区间](条文补录001.lean#L101) · [50](林芝市市容和环境卫生管理条例.lean#L41) · [第 51 条 · 罚款区间](条文补录001.lean#L114) · [第 52 条 · 罚款区间](条文补录001.lean#L127) · [第 53 条 · 罚款区间](数值规则.lean#L38) · [第 54 条 · 罚款区间](条文补录001.lean#L140) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L13) · [56](林芝市市容和环境卫生管理条例.lean#L56) · [第 57 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 58 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 59 条 · 何时开始施行](条文补录14201.lean#L31) |
| [林芝市生态公益林保护条例](原文/林芝市生态公益林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](林芝市生态公益林保护条例.lean#L11) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L79) · [第 6 条 · 机构职责及分工核对](条文补录14803.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L71) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L12) · [10](林芝市生态公益林保护条例.lean#L26) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 13 条 · 禁止行为](条文补录001.lean#L153) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L75) · [17](林芝市生态公益林保护条例.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L79) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 义务](行为规范001.lean#L83) · [第 21 条 · 层级履行核对](条文补录4701.lean#L43) · [第 22 条 · 直接负责事项](条文补录801.lean#L71) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 24 条 · 分项义务](条文补录301.lean#L155) · [25](林芝市生态公益林保护条例.lean#L54) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 27 条 · 分句条件义务](条文补录601.lean#L144) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 并列两项任务](条文补录1101.lean#L78) · [30](林芝市生态公益林保护条例.lean#L73) · [第 31 条 · 周期办理](条文补录1201.lean#L130) · [第 32 条 · 制定编制主体](条文补录2201.lean#L155) · [第 33 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 34 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 35 条 · 同版引条前件](条文补录10201.lean#L30) · [第 36 条 · 处理依据转引核对](条文补录13701.lean#L29) · [37](林芝市生态公益林保护条例.lean#L87) · [第 38 条 · 可选行为逐份记录核对](条文补录9101.lean#L84) · [第 39 条 · 何时开始施行](条文补录001.lean#L173) |
| [林芝市红色文化资源保护利用条例](原文/林芝市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L173) · [3](林芝市红色文化资源保护利用条例.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [5](林芝市红色文化资源保护利用条例.lean#L31) · [第 6 条 · 并列五项任务](条文补录1101.lean#L91) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [8](林芝市红色文化资源保护利用条例.lean#L46) · [第 9 条 · 各级职责](条文补录701.lean#L92) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 11 条 · 登记备案要求](条文补录2401.lean#L63) · [第 12 条 · 会同办理](条文补录1201.lean#L143) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 14 条 · 制定编制主体](条文补录2201.lean#L168) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 18 条 · 层级履行核对](条文补录4701.lean#L58) · [第 19 条 · 禁止行为](条文补录001.lean#L186) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 22 条 · 分项义务](条文补录301.lean#L189) · [第 23 条 · 条件许可行为](条文补录901.lean#L103) · [第 24 条 · 立即办理](条文补录1201.lean#L156) · [第 25 条 · 会同办理](条文补录1201.lean#L169) · [第 26 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 27 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [28](林芝市红色文化资源保护利用条例.lean#L61) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 30 条 · 加强工作](条文补录1701.lean#L38) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 34 条 · 鼓励事项](条文补录1501.lean#L82) · [第 35 条 · 罚款上限](条文补录101.lean#L247) · [第 36 条 · 责令事项核对](条文补录2601.lean#L12) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 38 条 · 法律法规转致](条文补录1001.lean#L39) · [第 39 条 · 何时开始施行](条文补录001.lean#L206) |
| [林芝市雅鲁藏布江保护条例](原文/林芝市雅鲁藏布江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](林芝市雅鲁藏布江保护条例.lean#L11) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [5](林芝市雅鲁藏布江保护条例.lean#L26) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 并列依据核对](条文补录2301.lean#L68) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 11 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 12 条 · 规划方案核对](条文补录1401.lean#L39) · [第 13 条 · 并列两项任务](条文补录1101.lean#L104) · [第 14 条 · 义务](行为规范001.lean#L90) · [第 15 条 · 加强工作](条文补录1701.lean#L64) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 17 条 · 组织活动](条文补录1701.lean#L77) · [第 18 条 · 办理程度核对](条文补录2501.lean#L91) · [第 19 条 · 并列两项任务](条文补录1101.lean#L117) · [第 20 条 · 加强工作](条文补录1701.lean#L90) · [第 21 条 · 办理程度核对](条文补录2501.lean#L104) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 25 条 · 明示途径核对](条文补录2701.lean#L25) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 28 条 · 并列三项任务](条文补录1101.lean#L130) · [29](林芝市雅鲁藏布江保护条例.lean#L45) · [第 30 条 · 并列三项任务](条文补录1101.lean#L143) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [32](林芝市雅鲁藏布江保护条例.lean#L59) · [33](林芝市雅鲁藏布江保护条例.lean#L74) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 35 条 · 办理程度核对](条文补录2501.lean#L117) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 37 条 · 组织职责核对](条文补录2801.lean#L104) · [第 38 条 · 并列三项任务](条文补录1101.lean#L156) · [第 39 条 · 并列三项任务](条文补录1101.lean#L169) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 41 条 · 并列三项任务](条文补录1101.lean#L182) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 45 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 46 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 48 条 · 制度建设动作核对](条文补录7201.lean#L41) · [49](林芝市雅鲁藏布江保护条例.lean#L89) · [第 50 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 51 条 · 法律法规转致](条文补录1001.lean#L52) · [第 52 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 53 条 · 何时开始施行](条文补录001.lean#L219) |
| [林芝市民宿发展促进条例](原文/林芝市民宿发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L116) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列三项任务](条文补录1101.lean#L65) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L52) · [第 8 条 · 统筹推进职责核对](条文补录2801.lean#L78) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L56) · [第 12 条 · 制定文件](条文补录1601.lean#L51) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 14 条 · 分项义务](条文补录301.lean#L134) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L60) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [第 18 条 · 条件义务](条文补录401.lean#L197) · [第 19 条 · 履行时间限定核对](条文补录14802.lean#L10) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 22 条 · 并列行为核对](条文补录2301.lean#L40) · [第 23 条 · 义务](行为规范001.lean#L64) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 26 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [第 27 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L11) · [第 28 条 · 法律法规转致](条文补录1001.lean#L26) · [29](施行日期.lean#L1) |
