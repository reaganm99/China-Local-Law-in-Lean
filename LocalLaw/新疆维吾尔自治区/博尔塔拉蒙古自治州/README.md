# 博尔塔拉蒙古自治州地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 466 / 466 个可计条号，其中 453 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952)

按索引 2025-04-17 公布版本，2025-05-01 施行。

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [博尔塔拉蒙古自治州人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91)

索引公布日 2026-06-17，施行日 2026-07-01。

> 第十一条　常务委员会举行会议的七日前，常务委员会办事机构应当将开会日期、地点、建议会议议程等事项，通知常务委员会组成人员以及列席人员；临时召集的会议，可以临时通知。
> 地方性法规草案、具有法规性质的决议、决定草案及起草说明、审议结果的报告和相关资料，常务委员会办事机构应当在举行会议的五日前发送常务委员会组成人员。

[第 11 条 · 第一款的开会通知期限 · 查看 Lean 形式化](博尔塔拉蒙古自治州人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的开会通知期限。通常应在举行会议的七日前通知，临时召集的会议可临时通知。 -/
def MeetingNoticeTimely (speciallyConvened : Bool) (daysInAdvance : Nat) : Prop :=
  speciallyConvened = true ∨ 7 ≤ daysInAdvance

theorem ordinary_notice_below_seven_fails (daysInAdvance : Nat)
    (h : daysInAdvance < 7) : ¬ MeetingNoticeTimely false daysInAdvance := by
  simpa [MeetingNoticeTimely] using Nat.not_le_of_lt h

example : MeetingNoticeTimely false 7 := by unfold MeetingNoticeTimely; decide
example : MeetingNoticeTimely true 0 := by unfold MeetingNoticeTimely; decide
example : ¬ MeetingNoticeTimely false 6 := by unfold MeetingNoticeTimely; decide
```

</details>

> 第四十七条　出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员应当按表决器，可以表示赞成，可以表示反对，也可以表示弃权。
> 表决议案和报告，由常务委员会全体组成人员的过半数通过。
> 表决结果由会议主持人当场宣布。

[第 47 条 · 第二款的议案和报告表决门槛 · 查看 Lean 形式化](博尔塔拉蒙古自治州人民代表大会常务委员会议事规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的议案和报告表决门槛。赞成票须超过常务委员会全体组成人员的半数。 -/
def VotePasses (members approvals : Nat) : Prop :=
  members < 2 * approvals

theorem exact_half_fails_passage (members approvals : Nat)
    (h : members = 2 * approvals) : ¬ VotePasses members approvals := by
  simp [VotePasses, h]

example : VotePasses 20 11 := by unfold VotePasses; decide
example : ¬ VotePasses 20 10 := by unfold VotePasses; decide
```

</details>

### [博尔塔拉蒙古自治州农田防护林保护条例](https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47)

索引公布日 2022-12-08，施行日 2023-01-01。

> 第八条　自治州人民政府林业和草原主管部门应当会同有关部门编制农田防护林建设和保护规划并纳入国土空间规划，报本级人民政府批准后实施。
> 县（市）人民政府林业和草原主管部门应当根据自治州农田防护林建设和保护规划编制本级农田防护林建设和保护规划，报本级人民政府批准后实施，并报自治州人民政府林业和草原主管部门备案。
> 农田防护林建设和保护规划应当向社会公布，接受社会监督。

[第 8 条 · 县（市）级农田防护林规划 · 查看 Lean 形式化](博尔塔拉蒙古自治州农田防护林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）级农田防护林规划。县（市）级规划按照自治州规划编制，报本级人民政府批准后实施，报自治州林业和草原主管部门备案，并向社会公布接受监督。模型单列规划编制和管理要求的核对项。 -/
def countyShelterbeltPlanRequirements
    (basedOnPrefecturePlan approvedByCounty filedWithPrefecture published : Bool) : Bool :=
  basedOnPrefecturePlan && approvedByCounty && filedWithPrefecture && published

theorem countyPlanNeedsFiling :
    countyShelterbeltPlanRequirements true true false true = false := rfl

example : countyShelterbeltPlanRequirements true true true true = true := rfl
example : countyShelterbeltPlanRequirements true false true true = false := rfl
```

</details>

> 第九条　农田防护林建设和保护规划应当包括农田防护林发展目标、用地、建设、保护、管理、水资源保障、防火和有害生物防治等内容，并与林草发展、防沙治沙等专项规划相衔接。
> 经批准的农田防护林建设和保护规划不得擅自变更，确需变更的，应当按照原批准程序执行。

[第 9 条 · 批准规划的变更限制 · 查看 Lean 形式化](博尔塔拉蒙古自治州农田防护林保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准规划的变更限制。批准规划不得擅变，确需变更仍按原批准程序执行 -/
def shelterbeltPlanAmendmentProcedure (approvedShelterbeltPlan necessaryAmendment originalApprovalProcedure : Bool) : Bool :=
  approvedShelterbeltPlan && necessaryAmendment && originalApprovalProcedure

theorem shelterbeltPlanAmendmentProcedureBoundary :
    shelterbeltPlanAmendmentProcedure true true true = true ∧ shelterbeltPlanAmendmentProcedure true true false = false := by decide

example : shelterbeltPlanAmendmentProcedure true true true = true := by decide
example : shelterbeltPlanAmendmentProcedure true true false = false := by decide
```

</details>

> 第十九条　不得擅自占用或者征收、征用农田防护林地或者改变农田防护林地用途。确需占用或者征收、征用农田防护林地或者改变农田防护林地用途的，应当依法办理相关手续，支付相关费用。

[第 19 条 · 农田防护林地的占用、征收、征用和变更用途 · 查看 Lean 形式化](博尔塔拉蒙古自治州农田防护林保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农田防护林地的占用、征收、征用和变更用途。确需占用、征收、征用或改变用途时，须依法办理相关手续并支付相关费用。 -/
def shelterbeltLandActionRequirements
    (necessary lawfulFormalities feesPaid : Bool) : Bool :=
  necessary && lawfulFormalities && feesPaid

theorem paymentAloneIsInsufficient (necessary : Bool) :
    shelterbeltLandActionRequirements necessary false true = false := by
  cases necessary <;> rfl

example : shelterbeltLandActionRequirements true true true = true := rfl
example : shelterbeltLandActionRequirements true true false = false := rfl
```

</details>

### [博尔塔拉蒙古自治州冷水鱼产业促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156)

索引公布日 2023-07-03，施行日 2023-08-01。

> 第十条　自治州和有关县（市）人民政府及其有关部门应当建立健全冷水鱼品牌运营管理制度，完善冷水鱼区域公用品牌、企业品牌和产品品牌培育、推介、保护机制，增强品牌市场竞争力。对获得地理标志农产品、有机农产品、绿色食品、名特优新农产品、国家现代农业全产业链标准化示范基地等冷水鱼生产经营主体，给予补助或者奖励。

[第 10 条 · 指定认定或资质的补助奖励 · 查看 Lean 形式化](博尔塔拉蒙古自治州冷水鱼产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定认定或资质的补助奖励。取得所列认定或资质的冷水鱼生产经营主体应获补助或奖励。参数 otherRecognition 代表条文等字包含的其他认定或资质。 -/
def qualifiesForBrandSupport
    (operator geo organic green specialty demonstration otherRecognition : Bool) : Bool :=
  operator && (geo || organic || green || specialty || demonstration || otherRecognition)

theorem organicRecognitionQualifies (green specialty demonstration otherRecognition : Bool) :
    qualifiesForBrandSupport true false true green specialty demonstration otherRecognition = true := by
  rfl

example : qualifiesForBrandSupport true false false false false true false = true := by decide
example : qualifiesForBrandSupport false true false false false false false = false := by decide
```

</details>

> 第十四条　自治州和有关县（市）人民政府应当将冷水鱼产业发展经费列入财政预算，统筹利用相关资金，支持冷水鱼产业发展。鼓励社会资本加大对冷水鱼产业的投入。
> 鼓励金融机构在信贷、投资等方面对冷水鱼生产经营主体给予支持，鼓励保险机构根据冷水鱼产业发展的需要开发保险品种，扩大冷水鱼产业保险覆盖面。

[第 14 条 · 产业发展经费的财政安排 · 查看 Lean 形式化](博尔塔拉蒙古自治州冷水鱼产业促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业发展经费的财政安排。自治州和有关县（市）政府须将发展经费列入预算，并统筹利用相关资金支持产业发展。 -/
def meetsFundingDuties (autonomousPrefecture relevantCounty budgeted coordinated : Bool) : Bool :=
  !(autonomousPrefecture || relevantCounty) || (budgeted && coordinated)

theorem budgetAloneDoesNotSatisfyDuties (autonomousPrefecture relevantCounty : Bool)
    (applicable : (autonomousPrefecture || relevantCounty) = true) :
    meetsFundingDuties autonomousPrefecture relevantCounty true false = false := by
  simp [meetsFundingDuties, applicable]

example : meetsFundingDuties false true true true = true := by decide
example : meetsFundingDuties true false false true = false := by decide
```

</details>

### [博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a)

索引公布日 2020-12-25，施行日 2021-03-01。

> 第十二条　博河流域各类规划应当符合国土空间规划、博河流域生态环境保护总体规划的要求，依法进行规划环境影响评价。各类规划之间应当相互衔接，实行多规合一。
> 编制各类规划以及按照规划进行的资源开发等建设项目，涉及公民、法人和其他组织利益的，有关主管部门应当通过听证会等形式听取利害关系人的意见。

[第 12 条 · 第二款听取利害关系人意见 · 查看 Lean 形式化](博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款听取利害关系人意见。编制流域规划或按规划进行资源开发等建设项目，涉及公民、法人或其他组织利益的，有关主管部门应当通过听证会等形式听取意见。 -/
def mustHearInterestedParties
    (preparingPlan projectUnderPlan affectsCitizen affectsLegalPerson affectsOtherOrganization : Bool) : Bool :=
  (preparingPlan || projectUnderPlan) && (affectsCitizen || affectsLegalPerson || affectsOtherOrganization)

theorem planning_or_project_requires_hearing_when_interests_affected
    (preparingPlan projectUnderPlan affectsCitizen affectsLegalPerson affectsOtherOrganization : Bool) :
    mustHearInterestedParties preparingPlan projectUnderPlan affectsCitizen affectsLegalPerson affectsOtherOrganization = true ↔
      (preparingPlan = true ∨ projectUnderPlan = true) ∧
      (affectsCitizen = true ∨ affectsLegalPerson = true ∨ affectsOtherOrganization = true) := by
  cases preparingPlan <;> cases projectUnderPlan <;> cases affectsCitizen <;>
    cases affectsLegalPerson <;> cases affectsOtherOrganization <;> decide

example : mustHearInterestedParties false true false true false = true := by decide
example : mustHearInterestedParties true false false false false = false := by decide
example : mustHearInterestedParties false false true false false = false := by decide
```

</details>

> 第二十条　县（市）级以上人民政府水行政主管部门对取用水总量已达到或者超过控制指标的区域，暂停审批新增取水；对取用水总量接近控制指标的区域，限制审批新增取水。

[第 20 条 · 新增取水审批管控 · 查看 Lean 形式化](博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增取水审批管控。取用水总量达到或超过控制指标时暂停审批，低于但接近指标时限制审批。条文未量化接近程度，以布尔事实输入。 -/
inductive WithdrawalApprovalControl where
  | suspended
  | restricted
  | noMeasureUnderThisArticle
  deriving DecidableEq

def withdrawalApprovalControl (total limit : Nat) (nearLimit : Bool) : WithdrawalApprovalControl :=
  if limit ≤ total then .suspended
  else if nearLimit then .restricted
  else .noMeasureUnderThisArticle

theorem withdrawal_approval_suspended_at_or_above_limit
    (total limit : Nat) (nearLimit : Bool) (reached : limit ≤ total) :
    withdrawalApprovalControl total limit nearLimit = .suspended := by
  simp [withdrawalApprovalControl, reached]

example : withdrawalApprovalControl 100 100 true = .suspended := by decide
example : withdrawalApprovalControl 99 100 true = .restricted := by decide
example : withdrawalApprovalControl 80 100 false = .noMeasureUnderThisArticle := by decide
```

</details>

> 第二十二条　博河流域内河流洪水防治应当蓄泄兼施，发挥河道行洪能力和水库调蓄洪水的功能，加强河道防护，因地制宜采取定期清淤疏浚等措施，保持行洪畅通。

[第 22 条 · 博河流域河流洪水防治职责 · 查看 Lean 形式化](博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 博河流域河流洪水防治职责。流域河流兼顾蓄泄，发挥河道行洪和水库调蓄功能并保持行洪通畅 -/
def bortalaFloodManagementPrinciples (inBortalaRiverBasin retainsAndDischargesFloodwater usesRiverAndReservoirFunctions preservesFlow : Bool) : Bool :=
  inBortalaRiverBasin && retainsAndDischargesFloodwater && usesRiverAndReservoirFunctions && preservesFlow

theorem bortalaFloodManagementPrinciplesBoundary :
    bortalaFloodManagementPrinciples true true true true = true ∧ bortalaFloodManagementPrinciples true true true false = false := by decide

example : bortalaFloodManagementPrinciples true true true true = true := by decide
example : bortalaFloodManagementPrinciples true true true false = false := by decide
```

</details>

### [博尔塔拉蒙古自治州康养旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480)

索引公布日 2024-10-17，施行日 2025-01-01。

> 第八条　自治州、县（市）人民政府应当结合当地生态康养资源禀赋、特色历史文化、旅游发展产业现状等，按照资源整合、产业融合、全域联动的要求，组织编制本行政区域内康养旅游专项规划。并对康养旅游专项规划实施情况进行评估，评估结果向社会公布。

[第 8 条 · 专项规划实施评估及结果公开 · 查看 Lean 形式化](博尔塔拉蒙古自治州康养旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划实施评估及结果公开。自治州、县市人民政府须对康养旅游专项规划的实施情况进行评估，并向社会公布结果。 -/
def article8MeetsEvaluationAndPublication (evaluated publiclyReleased : Bool) : Bool :=
  evaluated && publiclyReleased

theorem article8_announcement_required (evaluated : Bool) :
    article8MeetsEvaluationAndPublication evaluated false = false := by
  simp [article8MeetsEvaluationAndPublication]

example : article8MeetsEvaluationAndPublication true true = true := by decide
example : article8MeetsEvaluationAndPublication true false = false := by decide
```

</details>

> 第九条　新建、改建、扩建康养旅游项目、公共文化设施、公共服务设施和旅游设施，应当符合康养旅游专项规划，其建筑规模和风格应当与周围景观相协调，不得破坏康养旅游环境和生态环境。

[第 9 条 · 相关新建、改建、扩建项目的规划与景观要求 · 查看 Lean 形式化](博尔塔拉蒙古自治州康养旅游促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关新建、改建、扩建项目的规划与景观要求。相关建设活动应当符合专项规划，建筑规模和风格分别与周围景观协调。 -/
def article9MeetsPlanningAndLandscape (followsPlan scaleFits styleFits : Bool) : Bool :=
  followsPlan && scaleFits && styleFits

theorem article9_style_coordination_required (followsPlan scaleFits : Bool) :
    article9MeetsPlanningAndLandscape followsPlan scaleFits false = false := by
  simp [article9MeetsPlanningAndLandscape]

example : article9MeetsPlanningAndLandscape true true true = true := by decide
example : article9MeetsPlanningAndLandscape true true false = false := by decide
```

</details>

### [博尔塔拉蒙古自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806)

索引公布日 2023-12-07，施行日 2024-01-01。

> 第十一条　公民应当维护公共卫生，自觉遵守下列规定：
> （一）维护公共场所干净、整洁，不随地吐痰、便溺、乱扔废弃物；
> （二）按标识分类投放生活垃圾；
> （三）遵守公共场所禁止吸烟的有关规定；
> （四）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩；
> （五）不在禁止区域露天焚烧树枝、落叶和枯草等产生烟尘污染的物质；
> （六）文明用餐，推行分餐制、使用公筷公勺；
> （七）野外宿营或者就餐时不污染、不破坏生态环境；
> （八）爱护园林、绿地和水体，积极参加义务植树；
> （九）其他公共卫生文明行为规范。

[第 11 条 · 第（一）项中随地吐痰与乱扔废弃物的两项禁令。 · 查看 Lean 形式化](博尔塔拉蒙古自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）项中随地吐痰与乱扔废弃物的两项禁令。。公共场所不得随地吐痰或乱扔废弃物。 -/
def publicLitterAndSpittingCompliance (noSpitting noLittering : Bool) : Bool :=
  noSpitting && noLittering

theorem littering_fails_public_hygiene (noSpitting : Bool) : publicLitterAndSpittingCompliance noSpitting false = false := by
  cases noSpitting <;> rfl

example : publicLitterAndSpittingCompliance true true = true := rfl
example : publicLitterAndSpittingCompliance true false = false := rfl
```

</details>

> 第十二条　公民应当文明出行，自觉遵守下列规定：
> （一）驾驶机动车应当礼让行人，主动让行正在执行紧急任务的警车、消防车、救护车、工程救险车等，非紧急情况时不占用应急车道；
> （二）驾驶非机动车应当按照规定车道和交通信号指示灯通行，不逆向行驶，过斑马线有骑行线时可在骑行线内骑行通过，未设立骑行线应当下车推行通过斑马线；
> （三）驾驶、乘坐机动车应当使用安全带，驾驶、乘坐摩托车、电动自行车应当佩戴安全头盔，车辆行驶中驾驶人员不浏览手持电子设备；
> （四）在规定地点停放车辆，不占用盲道、消防车通道等；
> （五）乘坐公共交通工具时，主动为老、弱、病、残、孕和携带婴幼儿的乘客让座，不干扰驾驶人安全驾驶；
> （六）行人应当按照交通信号指示灯通行，不乱穿马路、翻越护栏，通过路口或者横穿马路时，不浏览手持电子设备、嬉闹；
> （七）其他交通文明行为规范。

[第 12 条 · 第（二）项有关非机动车车道与信号灯的要求。 · 查看 Lean 形式化](博尔塔拉蒙古自治州文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项有关非机动车车道与信号灯的要求。。驾驶非机动车应按规定车道和交通信号指示灯通行。 -/
def nonMotorTrafficCompliance (usesRequiredLane obeysSignals : Bool) : Bool :=
  usesRequiredLane && obeysSignals

theorem ignoring_signal_fails_traffic_rule (usesRequiredLane : Bool) : nonMotorTrafficCompliance usesRequiredLane false = false := by
  cases usesRequiredLane <;> rfl

example : nonMotorTrafficCompliance true true = true := rfl
example : nonMotorTrafficCompliance true false = false := rfl
```

</details>

> 第十三条　公民应当维护村（社区）公共文明，自觉遵守下列规定：
> （一）邻里之间和睦相处，依法、友善处理矛盾纠纷；
> （二）不从建筑物、构筑物内向外抛掷物品；
> （三）不违法搭建建筑物、构筑物；
> （四）不在消防通道、疏散通道、安全出口等停放车辆或者堆放物品，在指定区域为电动车（充电设施设备）充电；
> （五）控制室内噪声，避免干扰他人正常生活，进行装修装饰作业时，合理安排时间，及时清理建筑垃圾，遵守噪声管理等有关规定；
> （六）不违反规定饲养烈性犬、大型犬，遛犬牵绳，犬便即时清理，不随意遗弃犬只；
> （七）其他村（社区）文明行为规范。

[第 13 条 · 第（六）项遛犬牵绳与犬便清理要求。 · 查看 Lean 形式化](博尔塔拉蒙古自治州文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（六）项遛犬牵绳与犬便清理要求。。遛犬应牵绳，犬便须即时清理。 -/
def dogWalkingCompliance (leashed wasteCleanedImmediately : Bool) : Bool :=
  leashed && wasteCleanedImmediately

theorem delayed_cleanup_fails_dog_walking_rule (leashed : Bool) : dogWalkingCompliance leashed false = false := by
  cases leashed <;> rfl

example : dogWalkingCompliance true true = true := rfl
example : dogWalkingCompliance true false = false := rfl
```

</details>

> 第十四条　公民应当文明旅游观光，自觉遵守下列规定：
> （一）尊重当地历史文化传统、风俗习惯和宗教信仰；
> （二）服从景区、景点管理规定，爱护景区、景点公共设施，不随意采摘花木、踩踏草坪或者损毁绿化设施；
> （三）爱护文物古迹以及其他重要历史文化遗产，不攀爬、损坏、刻划、涂画文物古迹，不违反规定拍照、录像；
> （四）保护野生动物生境，不惊吓或者违反规定向野生动物投喂食物；
> （五）其他旅游文明行为规范。

[第 14 条 · 第（三）项禁止攀爬与损坏文物古迹。 · 查看 Lean 形式化](博尔塔拉蒙古自治州文明行为促进条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项禁止攀爬与损坏文物古迹。。旅游观光时不得攀爬或损坏文物古迹。 -/
def heritageVisitCompliance (noClimbing noDamage : Bool) : Bool :=
  noClimbing && noDamage

theorem damage_fails_heritage_visit_rule (noClimbing : Bool) : heritageVisitCompliance noClimbing false = false := by
  cases noClimbing <;> rfl

example : heritageVisitCompliance true true = true := rfl
example : heritageVisitCompliance true false = false := rfl
```

</details>

> 第十五条　公民应当维护医疗秩序，自觉遵守下列规定：
> （一）遵守医疗机构有关就诊、检查、治疗的规定，听从工作人员指引，配合开展诊疗活动，保持诊疗场所的整洁和安静；
> （二）患有传染病或者与传染病患者密切接触的，依法配合相关隔离治疗、健康管理等措施，如实提供有关情况；
> （三）尊重和理解医护人员，通过合法途径处理医疗纠纷，不扰乱医疗秩序；
> （四）医务人员应当关心爱护、平等对待患者，尊重患者的知情权、同意权，保护患者隐私，维护患者合法权益，不对患者实施过度医疗；
> （五）其他医疗文明行为规范。

[第 15 条 · 第（三）项医疗纠纷处理程序与秩序。 · 查看 Lean 形式化](博尔塔拉蒙古自治州文明行为促进条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项医疗纠纷处理程序与秩序。。通过合法途径处理医疗纠纷，不扰乱医疗秩序。 -/
def medicalDisputeCompliance (usesLawfulChannel maintainsOrder : Bool) : Bool :=
  usesLawfulChannel && maintainsOrder

theorem disrupting_order_fails_dispute_rule (usesLawfulChannel : Bool) : medicalDisputeCompliance usesLawfulChannel false = false := by
  cases usesLawfulChannel <;> rfl

example : medicalDisputeCompliance true true = true := rfl
example : medicalDisputeCompliance true false = false := rfl
```

</details>

> 第十七条　公民应当维护网络文明，自觉遵守下列规定：
> （一）维护网络安全，遵守网络秩序；
> （二）不编造、发布、传播低俗、淫秽、暴力、危害国家安全和公共秩序等信息和网络谣言；
> （三）尊重他人隐私，不非法公开他人个人信息；
> （四）使用文明语言，拒绝网络暴力；
> （五）其他网络文明行为规范。

[第 17 条 · 第（四）项网络用语和网络暴力规范。 · 查看 Lean 形式化](博尔塔拉蒙古自治州文明行为促进条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（四）项网络用语和网络暴力规范。。使用文明语言，拒绝网络暴力。 -/
def onlineConductCompliance (civilLanguage rejectsOnlineAbuse : Bool) : Bool :=
  civilLanguage && rejectsOnlineAbuse

theorem accepting_abuse_fails_online_conduct_rule (civilLanguage : Bool) : onlineConductCompliance civilLanguage false = false := by
  cases civilLanguage <;> rfl

example : onlineConductCompliance true true = true := rfl
example : onlineConductCompliance true false = false := rfl
```

</details>

> 第十九条　公民应当践行绿色发展理念，倡导下列文明健康绿色环保的生活方式和行为：
> （一）节约水、电、气等资源；
> （二）优先选择乘坐、使用公共交通工具或者非机动车出行；
> （三）优先使用节能电器、节水器具等绿色产品；
> （四）优先使用可循环利用产品，减少使用一次性用品；
> （五）爱惜粮食，合理点餐，节约用餐；
> （六）移风易俗，节俭办理节庆、婚丧嫁娶、祭扫等事宜；
> （七）其他文明健康绿色环保的生活方式和行为。

[第 19 条 · 第（二）项倡导的出行方式。 · 查看 Lean 形式化](博尔塔拉蒙古自治州文明行为促进条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项倡导的出行方式。。倡导优先选择公共交通工具或者非机动车出行。 -/
def encouragedTravel (publicTransport nonMotorVehicle : Bool) : Bool :=
  publicTransport || nonMotorVehicle

theorem non_motor_travel_is_encouraged (publicTransport : Bool) :
    encouragedTravel publicTransport true = true := by
  cases publicTransport <;> rfl

example : encouragedTravel false true = true := rfl
example : encouragedTravel false false = false := rfl
```

</details>

> 第二十条　公民应当弘扬社会正气，倡导参与下列文明行为：
> （一）参加抢险救灾救人、依法制止违法犯罪等见义勇为行为；
> （二）无偿献血和依法捐献造血干细胞、人体组织、人体器官、遗体；
> （三）参加扶老、助残、济困、助学、赈灾、医疗救助等慈善公益、志愿服务活动；
> （四）其他弘扬社会正气的文明行为。

[第 20 条 · 第（三）项倡导参与的扶老和助学活动。 · 查看 Lean 形式化](博尔塔拉蒙古自治州文明行为促进条例.lean#L155)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项倡导参与的扶老和助学活动。。倡导参与扶老、助学等慈善公益和志愿服务。 -/
def encouragedService (elderlySupport educationSupport : Bool) : Bool :=
  elderlySupport || educationSupport

theorem education_support_is_encouraged (elderlySupport : Bool) :
    encouragedService elderlySupport true = true := by
  cases elderlySupport <;> rfl

example : encouragedService true false = true := rfl
example : encouragedService false false = false := rfl
```

</details>

> 第三十八条　违反本条例实施不文明行为，当事人自愿参加社会服务的，可以依法从轻、减轻或者不予行政处罚。

[第 38 条 · 自愿参加社会服务时适用从轻、减轻或者不予行政处罚的条件。 · 查看 Lean 形式化](博尔塔拉蒙古自治州文明行为促进条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自愿参加社会服务时适用从轻、减轻或者不予行政处罚的条件。。违反本条例实施不文明行为的当事人自愿参加社会服务时，可以依法从轻、减轻或者不予行政处罚。 -/
def serviceBasedPenaltyDiscretion (violatesRegulation participates voluntary lawful : Bool) : Bool :=
  violatesRegulation && participates && voluntary && lawful

theorem involuntary_service_does_not_trigger_rule (lawful : Bool) :
    serviceBasedPenaltyDiscretion true true false lawful = false := rfl

example : serviceBasedPenaltyDiscretion true true true true = true := rfl
example : serviceBasedPenaltyDiscretion true false true true = false := rfl
```

</details>

### [博尔塔拉蒙古自治州精河枸杞产业促进条例](https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6)

索引公布日 2022-12-08，施行日 2023-01-01。

> 第八条　自治州人民政府应当组织林业和草原、农业农村主管部门和有关县（市）人民政府编制精河枸杞产业发展方案，并向社会公布。
> 精河枸杞产业发展方案应当包括发展目标、具体措施、扶持政策等内容，并符合国土空间规划、生态环境保护规划等的要求。

[第 8 条 · 精河枸杞产业发展方案的公布、列明内容与规划约束 · 查看 Lean 形式化](博尔塔拉蒙古自治州精河枸杞产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 精河枸杞产业发展方案的公布、列明内容与规划约束。产业发展方案须向社会公布，须包括发展目标、具体措施和扶持政策，且须符合国土空间规划、生态环境保护规划等要求。仅检查列明的事项。 -/
abbrev PlanCompliant (published hasGoals hasMeasures hasSupportPolicies
    conformsToSpatialPlan conformsToEnvironmentalPlan : Bool) : Prop :=
  published = true ∧ hasGoals = true ∧ hasMeasures = true ∧ hasSupportPolicies = true ∧
    conformsToSpatialPlan = true ∧ conformsToEnvironmentalPlan = true

theorem unpublished_plan_fails : ¬ PlanCompliant false true true true true true := by
  decide

example : PlanCompliant true true true true true true := by decide
example : ¬ PlanCompliant true true true false true true := by decide
```

</details>

> 第三十六条　精河枸杞区域公用品牌持有者应当严格执行准入管理规范，提升产品外在形态、内在品质、包装标识的统一性，定期评估授权对象的品牌使用情况，并对授权对象进行动态调整。
> 鼓励精河枸杞生产经营主体申请使用精河枸杞区域公用品牌。禁止未经授权或者违反管理规范使用精河枸杞区域公用品牌。

[第 36 条 · 第二款区域公用品牌使用禁令 · 查看 Lean 形式化](博尔塔拉蒙古自治州精河枸杞产业促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款区域公用品牌使用禁令。使用精河枸杞区域公用品牌，未经授权或者违反管理规范即属于该款所禁止的使用。 -/
abbrev BrandUseProhibited (usesBrand authorized compliesWithRules : Bool) : Prop :=
  usesBrand = true ∧ (authorized = false ∨ compliesWithRules = false)

theorem authorization_does_not_cure_noncompliance :
    BrandUseProhibited true true false :=
  ⟨rfl, Or.inr rfl⟩

example : BrandUseProhibited true false true := by decide
example : ¬ BrandUseProhibited true true true := by decide
```

</details>

### [博尔塔拉蒙古自治州语言文字工作管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39)

索引公布日 2017-06-21，施行日 2017-10-01。

> 第六条　国家通用语言文字、蒙古语言文字、维吾尔语言文字为自治州通用语言文字。

[第 6 条 · 自治州通用语言文字的法定列举。 · 查看 Lean 形式化](博尔塔拉蒙古自治州语言文字工作管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州通用语言文字的法定列举。。列举国家通用、蒙古和维吾尔语言文字。 -/
inductive LanguageKind where
  | national | mongolian | uyghur | other

def commonLanguage : LanguageKind → Bool
  | .national | .mongolian | .uyghur => true
  | .other => false

theorem other_not_common : commonLanguage .other = false := rfl

example : commonLanguage .uyghur = true := rfl
example : commonLanguage .other = false := rfl
```

</details>

> 第十六条　乡（镇）以上人民代表大会和村（居）民委员会的换届选举，印制选民证、选民名单、候选人名单、选票、当选证书等文本，在使用国家通用语言文字和蒙古语言文字的同时，根据需要选用其他少数民族语言文字中的一种。

[第 16 条 · 有关换届选举印制文本的语言文字要求。 · 查看 Lean 形式化](博尔塔拉蒙古自治州语言文字工作管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关换届选举印制文本的语言文字要求。。国家通用语言文字及蒙古语言文字均需使用。需要时另选一种其他少数民族语言文字。 -/
def electionTextLanguages (national mongolian needed : Bool) (additional : Nat) : Bool :=
  national && mongolian && (!needed || additional == 1)

theorem needed_language_cannot_be_omitted :
    electionTextLanguages true true true 0 = false := rfl

example : electionTextLanguages true true true 1 = true := rfl
example : electionTextLanguages true true true 2 = false := rfl
```

</details>

> 第十八条　有下列情形之一的，应当在使用规范国家通用语言文字、蒙古语言文字的同时，根据需要选用其他通用语言文字。
> （一）单位名称、门牌、印章、证件、公文和印有单位名称的信笺、信封等用字；
> （二）公共场所、公用设施以及公共服务行业的名称牌、指示牌、标识牌、招牌、说明书、宣传材料等用字；
> （三）公益广告等用字；
> （四）自治州行政区域内地名用字，县（市、管理委员会）和乡（镇、场）、村（队）界线上设立的界桩用字；
> （五）铁路、公路、民航站名等用字；
> （六）其他社会用字。

[第 18 条 · 单位名称用字的语言文字要求。 · 查看 Lean 形式化](博尔塔拉蒙古自治州语言文字工作管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位名称用字的语言文字要求。。使用规范国家通用语言文字及蒙古语言文字，有需要时另选其他通用语言文字。 -/
def entityNameLanguages (standardNational mongolian needed additionalCommon : Bool) : Bool :=
  standardNational && mongolian && (!needed || additionalCommon)

theorem needed_common_language_cannot_be_omitted :
    entityNameLanguages true true true false = false := rfl

example : entityNameLanguages true true false false = true := rfl
example : entityNameLanguages true true true false = false := rfl
```

</details>

> 第二十七条　对依照本条例作出的行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。

[第 27 条 · 对依本条例作出行政处罚不服的救济途径。 · 查看 Lean 形式化](博尔塔拉蒙古自治州语言文字工作管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对依本条例作出行政处罚不服的救济途径。。对该处罚不服时可依法申请复议或提起行政诉讼。 -/
inductive Remedy where
  | review | litigation

def penaltyRemedy (underRegulation contests lawfulReview lawfulLitigation : Bool)
    (remedy : Remedy) : Bool :=
  underRegulation && contests && (match remedy with
    | .review => lawfulReview
    | .litigation => lawfulLitigation)

theorem review_independent_of_litigation (lawfulLitigation : Bool) :
    penaltyRemedy true true true lawfulLitigation .review = true := rfl

example : penaltyRemedy true true false true .litigation = true := rfl
example : penaltyRemedy true false true true .review = false := rfl
```

</details>

### [博尔塔拉蒙古自治州赛里木湖保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d)

索引公布日 2019-11-30，施行日 2019-11-30。

> 第二条　赛里木湖位于博尔塔拉蒙古自治州行政区域内，其范围以国务院批准的赛里木湖风景名胜区总体规划划定的范围为准。

[第 2 条 · 赛里木湖范围划定依据 · 查看 Lean 形式化](博尔塔拉蒙古自治州赛里木湖保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赛里木湖范围划定依据。以国务院批准的赛里木湖风景名胜区总体规划划定范围为准 -/
def sayramLakeOfficialScope (designatedByScenicAreaMasterPlan approvedByStateCouncil : Bool) : Bool :=
  designatedByScenicAreaMasterPlan && approvedByStateCouncil

theorem sayramLakeOfficialScopeBoundary :
    sayramLakeOfficialScope true true = true ∧ sayramLakeOfficialScope true false = false := by decide

example : sayramLakeOfficialScope true true = true := by decide
example : sayramLakeOfficialScope true false = false := by decide
```

</details>

> 第十条　经批准的总体规划、控制性详细规划、修建性详细规划和各类专项规划不得擅自修改，确需修改的应当依法进行。
> 在赛里木湖范围内进行保护、建设、利用、管理等活动，应当符合赛里木湖总体规划、控制性规划、修建性详细规划和各类专项规划。

[第 10 条 · 第二款规划符合要求 · 查看 Lean 形式化](博尔塔拉蒙古自治州赛里木湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规划符合要求。赛里木湖范围内的有关活动应当符合总体、控制性、修建性详细和各类专项规划。 -/
def Art10PlanCompliance (inLake general regulatory constructionDetailed special : Bool) : Prop :=
  inLake = true → general = true ∧ regulatory = true ∧ constructionDetailed = true ∧ special = true

theorem inScopeRequiresSpecialPlans (general regulatory constructionDetailed special : Bool)
    (compliant : Art10PlanCompliance true general regulatory constructionDetailed special) :
    special = true :=
  (compliant rfl).2.2.2

example : Art10PlanCompliance true true true true true := by
  intro _
  decide
example : ¬ Art10PlanCompliance true true true true false := by
  intro compliant
  cases inScopeRequiresSpecialPlans true true true false compliant
```

</details>

> 第十二条　赛里木湖特级保护区范围内，不得建设任何人工设施，除特定区域外不得开展游览活动。

[第 12 条 · 特级保护区人工设施及游览禁令 · 查看 Lean 形式化](博尔塔拉蒙古自治州赛里木湖保护条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特级保护区人工设施及游览禁令。特级保护区内禁止建设人工设施，特定区域之外禁止游览 -/
def specialLakeZoneProhibitions (insideSpecialZone buildsArtificialFacility touring inDesignatedTourArea : Bool) : Bool :=
  insideSpecialZone && (buildsArtificialFacility || (touring && !inDesignatedTourArea))

theorem specialLakeZoneProhibitionsBoundary :
    specialLakeZoneProhibitions true true true true = true ∧ specialLakeZoneProhibitions true false true true = false := by decide

example : specialLakeZoneProhibitions true true true true = true := by decide
example : specialLakeZoneProhibitions true false true true = false := by decide
```

</details>

> 第三十三条　赛里木湖管理机构应当对保护范围内的商业网点统一规划，统筹管理。
> 从事商业、餐饮、住宿、娱乐、旅游、交通运输等经营活动的单位和个人，应当依法办理相关手续后，在指定的区域、地点、许可范围内从事经营活动。

[第 33 条 · 第二款经营活动手续和范围 · 查看 Lean 形式化](博尔塔拉蒙古自治州赛里木湖保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款经营活动手续和范围。列明经营活动须先依法办理相关手续，并在指定区域、地点及许可范围内进行。 -/
def Art33BusinessCompliance (formalitiesBefore designatedArea designatedLocation permitScope : Bool) : Bool :=
  formalitiesBefore && designatedArea && designatedLocation && permitScope

theorem wrongLocationFailsBusinessRule (designatedArea permitScope : Bool) :
    Art33BusinessCompliance true designatedArea false permitScope = false := by
  simp [Art33BusinessCompliance]

example : Art33BusinessCompliance true true true true = true := by decide
example : Art33BusinessCompliance true true false true = false := by decide
```

</details>

### [博尔塔拉蒙古自治州达勒特古城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f)

索引公布日 2026-10-19，施行日 2026-11-01。

> 第四条　自治州人民政府应当加强对古城遗址保护工作的统筹规划，协调解决古城遗址保护、管理、文化传承和利用工作中的重大事项、重大问题。
> 博乐市人民政府应当将古城遗址保护事业纳入国民经济和社会发展规划，将古城遗址保护所需经费列入本级财政预算，完善古城遗址保护机制，协调解决与古城遗址保护有关的问题。
> 达勒特镇人民政府按照职责做好古城遗址保护相关工作。古城遗址所在地村民委员会协助做好古城遗址保护工作。

[第 4 条 · 博乐市人民政府的规划和预算义务 · 查看 Lean 形式化](博尔塔拉蒙古自治州达勒特古城遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 博乐市人民政府的规划和预算义务。博乐市人民政府应将保护事业纳入国民经济和社会发展规划，并将保护所需经费纳入本级财政预算。 -/
def followsPlanningAndBudgetRule (inDevelopmentPlan inCityBudget : Bool) : Bool :=
  inDevelopmentPlan && inCityBudget

theorem planningAndBudgetAreBothRequired (inDevelopmentPlan inCityBudget : Bool) :
    followsPlanningAndBudgetRule inDevelopmentPlan inCityBudget = true ↔
      inDevelopmentPlan = true ∧ inCityBudget = true := by
  cases inDevelopmentPlan <;> cases inCityBudget <;> decide

example : followsPlanningAndBudgetRule true true = true := by decide
example : followsPlanningAndBudgetRule true false = false := by decide
```

</details>

> 第十九条　博乐市人民政府应当统筹协调古城遗址保护与群众生产生活需要，建设完善基础设施和公共服务设施。因古城遗址保护需要，实施土地征收、征用的，应当依照土地管理法律、法规规定的权限和程序办理。
> 博乐市人民政府应当建立古城遗址保护补偿机制，因古城遗址保护对单位和个人合法权益造成损失的，依法给予补偿。

[第 19 条 · 古城遗址保护造成合法权益损失的补偿 · 查看 Lean 形式化](博尔塔拉蒙古自治州达勒特古城遗址保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城遗址保护造成合法权益损失的补偿。因古城遗址保护造成单位或个人合法权益损失的，依法给予补偿。 -/
inductive Claimant where
  | organization
  | individual
  | other

def compensationTriggered (claimant : Claimant) (lossOfLawfulInterest causedByProtection : Bool) : Bool :=
  match claimant with
  | .organization | .individual => lossOfLawfulInterest && causedByProtection
  | .other => false

theorem protectionLossTriggersCompensation (claimant : Claimant)
    (eligible : claimant = .organization ∨ claimant = .individual) :
    compensationTriggered claimant true true = true := by
  rcases eligible with h | h <;> rw [h] <;> rfl

example : compensationTriggered .organization true true = true := by decide
example : compensationTriggered .individual true false = false := by decide
```

</details>

> 第三十一条　本条例自2026年11月1日起施行。

[第 31 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [博尔塔拉蒙古自治州阿拉山口综合保税区管理条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244)

索引公布日 2025-11-07，施行日 2026-01-01。

> 第八条　综保区内土地开发利用应当符合国土空间规划，并优先用于高附加值、高技术含量的产业项目；鼓励多层厂房、立体仓储等节约集约用地模式，未经批准不得擅自改变土地用途。

[第 8 条 · 综保区土地开发利用的规划及用途条件 · 查看 Lean 形式化](博尔塔拉蒙古自治州阿拉山口综合保税区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综保区土地开发利用的规划及用途条件。区内土地开发利用须符合国土空间规划，用途变更须经批准。 -/
def bondedZoneLandUse (fitsPlan useChanges approval : Prop) : Prop :=
  fitsPlan ∧ (useChanges → approval)

theorem approvedChangeStillRequiresPlanningCompliance {fitsPlan : Prop}
    (h : bondedZoneLandUse fitsPlan True True) : fitsPlan :=
  h.1

example : bondedZoneLandUse True True True := by
  simp [bondedZoneLandUse]

example : ¬ bondedZoneLandUse True True False := by
  simp [bondedZoneLandUse]
```

</details>

> 第二十二条　管委会对重点产业、对外贸易、外事翻译等急需的高层次人才、高技能领军人才、特殊人才，可以实行一事一议、一人一策。

[第 22 条 · 急需人才的个案政策 · 查看 Lean 形式化](博尔塔拉蒙古自治州阿拉山口综合保税区管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急需人才的个案政策。管委会可对重点产业、对外贸易、外事翻译等急需的高层次人才、高技能领军人才和特殊人才实行一事一议、一人一策。 -/
def individualTalentPolicy
    (urgentlyNeeded highLevel skilledLeader specialTalent : Prop) : Prop :=
  urgentlyNeeded ∧ (highLevel ∨ skilledLeader ∨ specialTalent)

theorem urgentSkillLeaderQualifiesForIndividualPolicy {urgent highLevel leader special : Prop}
    (hUrgent : urgent) (hLeader : leader) :
    individualTalentPolicy urgent highLevel leader special :=
  ⟨hUrgent, Or.inr (Or.inl hLeader)⟩

example : individualTalentPolicy True False False True := by
  simp [individualTalentPolicy]

example : ¬ individualTalentPolicy False True True True := by
  simp [individualTalentPolicy]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例](原文/博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 可选行为记录](条文补录9901.lean#L12) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 8 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 9 条 · 可选决策程序](条文补录3101.lean#L12) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 12 条 · 办理程度核对](条文补录2501.lean#L13) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 报告报送要求](条文补录2401.lean#L11) · [第 24 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 26 条 · 过半数](条文补录101.lean#L13) · [第 27 条 · 分句条件义务](条文补录601.lean#L14) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 31 条 · 决定审批主体](条文补录2201.lean#L12) · [第 32 条 · 决定审批主体](条文补录2201.lean#L25) · [第 33 条 · 决定审批主体](条文补录2201.lean#L38) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 报告报送要求](条文补录2401.lean#L24) · [37](博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 38 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 39 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 41 条 · 过半数](条文补录101.lean#L27) · [第 42 条 · 可选决策程序](条文补录3101.lean#L68) · [第 43 条 · 可选办理方式](条文补录3101.lean#L82) · [第 44 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 45 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 46 条 · 并列行为核对](条文补录2301.lean#L12) · [第 47 条 · 日数余量](条文补录001.lean#L14) · [第 48 条 · 派员职责核对](条文补录2801.lean#L13) · [第 49 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 50 条 · 条件义务](条文补录401.lean#L41) · [第 51 条 · 条件许可行为](条文补录901.lean#L12) · [第 52 条 · 并列两项任务](条文补录1101.lean#L13) · [第 53 条 · 义务](行为规范001.lean#L12) · [第 54 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 55 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 56 条 · 何时开始施行](条文补录14201.lean#L14) |
| [博尔塔拉蒙古自治州人民代表大会常务委员会议事规则](原文/博尔塔拉蒙古自治州人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14014.lean#L11) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 指定主体实际经办的核对](条文补录14028.lean#L10) · [第 5 条 · 主语或事项与履行记录](条文补录14013.lean#L12) · [第 6 条 · 指定主体作出决定的核对](条文补录14028.lean#L27) · [第 7 条 · 机构身份与应办事项记录](条文补录14029.lean#L10) · [第 8 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 9 条 · 指定事件之后的办理记录](条文补录14018.lean#L10) · [第 10 条 · 指定主体实际经办的核对](条文补录14028.lean#L44) · [11](博尔塔拉蒙古自治州人民代表大会常务委员会议事规则.lean#L11) · [第 12 条 · 指定事件之前的办理记录](条文补录14018.lean#L26) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 14 条 · 适用语境与选择办理](条文补录14043.lean#L11) · [第 15 条 · 同一记录可选事项核对](条文补录14003.lean#L11) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 所据情况和办理记录](条文补录14007.lean#L12) · [第 18 条 · 同句分段核对义务与可选行为](条文补录14030.lean#L12) · [第 19 条 · 列举事项的分项归属](条文补录14015.lean#L12) · [第 20 条 · 完整前件与应办分支](条文补录14009.lean#L11) · [第 21 条 · 适用语境与履行义务](条文补录14043.lean#L28) · [第 22 条 · 主语或事项与履行记录](条文补录14013.lean#L30) · [第 23 条 · 转引依据与办理记录](条文补录14024.lean#L10) · [第 24 条 · 适用语境与选择办理](条文补录14043.lean#L45) · [第 25 条 · 会议议程入口核对](条文补录14005.lean#L12) · [第 26 条 · 议程及表决前阶段核对](条文补录14005.lean#L26) · [第 27 条 · 前一环节结束后的事项时序](条文补录14039.lean#L12) · [第 28 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 29 条 · 明列事项的承办核对](条文补录14020.lean#L12) · [第 30 条 · 条件与规范方向核对](条文补录14016.lean#L11) · [第 31 条 · 适用语境与履行义务](条文补录14043.lean#L62) · [第 32 条 · 送交审议或审核与办理记录](条文补录14040.lean#L13) · [第 33 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 34 条 · 同句分段核对可选行为与可选行为](条文补录14030.lean#L30) · [第 35 条 · 同句分段核对可选行为与可选行为](条文补录14030.lean#L48) · [第 36 条 · 适用语境与履行义务](条文补录14043.lean#L79) · [第 37 条 · 适用语境与选择办理](条文补录14043.lean#L96) · [第 38 条 · 适用语境与选择办理](条文补录14043.lean#L113) · [第 39 条 · 两处明示条件及对应事项核对](条文补录14008.lean#L12) · [第 40 条 · 撤回后终止审议或质询](条文补录18601.lean#L26) · [第 41 条 · 机构身份与应办事项记录](条文补录14029.lean#L28) · [第 42 条 · 指定事件之后的办理记录](条文补录14018.lean#L42) · [第 43 条 · 同句分段核对可选行为与可选行为](条文补录14030.lean#L66) · [第 44 条 · 计量要求的包含式上限](条文补录14026.lean#L11) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 46 条 · 完整前件与应办分支](条文补录14009.lean#L28) · [47](博尔塔拉蒙古自治州人民代表大会常务委员会议事规则.lean#L28) · [第 48 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 49 条 · 备案报送与收件事实](条文补录14040.lean#L30) · [第 50 条 · 何时开始施行](条文补录14201.lean#L28) |
| [博尔塔拉蒙古自治州农田防护林保护条例](原文/博尔塔拉蒙古自治州农田防护林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47) | 28 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 5 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 6 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 7 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L11) · [8](博尔塔拉蒙古自治州农田防护林保护条例.lean#L11) · [9](博尔塔拉蒙古自治州农田防护林保护条例.lean#L54) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 13 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 14 条 · 指定单位办理及其前提](条文补录23601.lean#L32) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 17 条 · 正向行为及其限定核对](条文补录14405.lean#L12) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [19](博尔塔拉蒙古自治州农田防护林保护条例.lean#L28) · [第 20 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 22 条 · 机构身份与应办事项记录](条文补录14404.lean#L10) · [第 23 条 · 适用语境与履行义务](条文补录14407.lean#L11) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 26 条 · 刑事责任分支](条文补录14406.lean#L13) · [第 27 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 28 条 · 何时开始施行](条文补录14402.lean#L14) |
| [博尔塔拉蒙古自治州冷水鱼产业促进条例](原文/博尔塔拉蒙古自治州冷水鱼产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156) | 18 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14014.lean#L29) · [第 2 条 · 适用语境与履行义务](条文补录14043.lean#L130) · [第 3 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14043.lean#L147) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 6 条 · 适用语境与履行义务](条文补录14043.lean#L164) · [第 7 条 · 适用语境与履行义务](条文补录14043.lean#L181) · [第 8 条 · 适用语境与履行义务](条文补录14043.lean#L198) · [第 9 条 · 机构身份与应办事项记录](条文补录14029.lean#L46) · [10](博尔塔拉蒙古自治州冷水鱼产业促进条例.lean#L11) · [第 11 条 · 适用语境与选择办理](条文补录14043.lean#L215) · [第 12 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 13 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [14](博尔塔拉蒙古自治州冷水鱼产业促进条例.lean#L27) · [第 15 条 · 机构身份与应办事项记录](条文补录14029.lean#L64) · [第 16 条 · 刑事责任分支](条文补录14041.lean#L13) · [第 17 条 · 处罚条件及认定核对](条文补录14010.lean#L11) · [第 18 条 · 何时开始施行](条文补录14201.lean#L42) |
| [博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例](原文/博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14014.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录14006.lean#L11) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14043.lean#L232) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录14012.lean#L11) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 7 条 · 政策表述与事项](条文补录14033.lean#L13) · [第 8 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 9 条 · 机构身份与应办事项记录](条文补录14029.lean#L82) · [第 10 条 · 机构身份与应办事项记录](条文补录14029.lean#L100) · [第 11 条 · 义务限定核对·共同参与](条文补录14036.lean#L12) · [12](博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例.lean#L11) · [第 13 条 · 机构身份与应办事项记录](条文补录14029.lean#L118) · [第 14 条 · 适用语境与履行义务](条文补录14043.lean#L249) · [第 15 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [第 16 条 · 机构身份与应办事项记录](条文补录14029.lean#L136) · [第 17 条 · 同一义务下的连续要求记录](条文补录14002.lean#L113) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 19 条 · 机构身份与应办事项记录](条文补录14029.lean#L154) · [20](博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例.lean#L33) · [第 21 条 · 加强工作力度核对](条文补录14031.lean#L13) · [22](博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例.lean#L68) · [第 23 条 · 机构身份与应办事项记录](条文补录14029.lean#L172) · [第 24 条 · 完整前件与应办分支](条文补录14009.lean#L45) · [第 25 条 · 转引依据与办理记录](条文补录14024.lean#L26) · [第 26 条 · 适用语境与履行义务](条文补录14043.lean#L266) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 28 条 · 同句分段核对义务与禁止](条文补录14030.lean#L84) · [第 29 条 · 机构身份与应办事项记录](条文补录14029.lean#L190) · [第 30 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L9) · [第 31 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 32 条 · 指定主体实际经办的核对](条文补录14028.lean#L61) · [第 33 条 · 机构身份与应办事项记录](条文补录14029.lean#L208) · [第 34 条 · 适用语境与履行义务](条文补录14043.lean#L283) · [第 35 条 · 加强工作](条文补录14004.lean#L12) · [第 36 条 · 办理程度核对](条文补录14038.lean#L13) · [第 37 条 · 机构身份与应办事项记录](条文补录14029.lean#L226) · [第 38 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 39 条 · 处罚条件及认定核对](条文补录14010.lean#L29) · [第 40 条 · 处分对象及认定核对](条文补录14010.lean#L47) · [第 41 条 · 何时开始施行](条文补录14201.lean#L56) |
| [博尔塔拉蒙古自治州康养旅游促进条例](原文/博尔塔拉蒙古自治州康养旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14014.lean#L65) · [第 2 条 · 完整前件与适用依据分支](条文补录14009.lean#L62) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 同一义务下的连续要求记录](条文补录14002.lean#L130) · [第 5 条 · 机构身份与应办事项记录](条文补录14029.lean#L244) · [第 6 条 · 指定主体实际经办的核对](条文补录14028.lean#L78) · [第 7 条 · 适用语境与履行义务](条文补录14043.lean#L300) · [8](博尔塔拉蒙古自治州康养旅游促进条例.lean#L11) · [9](博尔塔拉蒙古自治州康养旅游促进条例.lean#L26) · [第 10 条 · 同一义务下的连续要求记录](条文补录14002.lean#L147) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 12 条 · 正向行为及其限定核对](条文补录14037.lean#L12) · [第 13 条 · 工作措施与目标分列核对](条文补录14032.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录14043.lean#L317) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 17 条 · 适用语境与履行义务](条文补录14043.lean#L334) · [第 18 条 · 同一义务下的连续要求记录](条文补录14002.lean#L164) · [第 19 条 · 同一义务下的连续要求记录](条文补录14002.lean#L181) · [第 20 条 · 指定主体实际经办的核对](条文补录14028.lean#L95) · [第 21 条 · 适用语境与履行义务](条文补录14043.lean#L351) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 24 条 · 正向行为及其限定核对](条文补录14037.lean#L28) · [第 25 条 · 适用语境与履行义务](条文补录14043.lean#L368) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 27 条 · 处分对象及认定核对](条文补录14010.lean#L65) · [第 28 条 · 何时开始施行](条文补录14201.lean#L70) |
| [博尔塔拉蒙古自治州文明行为促进条例](原文/博尔塔拉蒙古自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 村居委员会职责](条文补录701.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 义务](行为规范001.lean#L27) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [11](博尔塔拉蒙古自治州文明行为促进条例.lean#L11) · [12](博尔塔拉蒙古自治州文明行为促进条例.lean#L34) · [13](博尔塔拉蒙古自治州文明行为促进条例.lean#L55) · [14](博尔塔拉蒙古自治州文明行为促进条例.lean#L76) · [15](博尔塔拉蒙古自治州文明行为促进条例.lean#L95) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L32) · [17](博尔塔拉蒙古自治州文明行为促进条例.lean#L114) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L49) · [19](博尔塔拉蒙古自治州文明行为促进条例.lean#L133) · [20](博尔塔拉蒙古自治州文明行为促进条例.lean#L155) · [第 21 条 · 周期办理](条文补录1201.lean#L13) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L31) · [第 24 条 · 义务](行为规范001.lean#L35) · [第 25 条 · 义务](行为规范001.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L43) · [第 27 条 · 义务](行为规范001.lean#L47) · [第 28 条 · 义务](行为规范001.lean#L51) · [第 29 条 · 义务](行为规范001.lean#L55) · [第 30 条 · 义务](行为规范001.lean#L59) · [第 31 条 · 义务](行为规范001.lean#L63) · [第 32 条 · 义务](行为规范001.lean#L67) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 35 条 · 并列义务](条文补录401.lean#L54) · [第 36 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L13) · [38](博尔塔拉蒙古自治州文明行为促进条例.lean#L174) · [第 39 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 40 条 · 何时开始施行](条文补录001.lean#L27) |
| [博尔塔拉蒙古自治州精河枸杞产业促进条例](原文/博尔塔拉蒙古自治州精河枸杞产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6) | 46 | [第 1 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 2 条 · 地域边界与适用事项比对](条文补录14042.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14802.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录14037.lean#L44) · [第 5 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 6 条 · 适用语境与履行义务](条文补录14043.lean#L385) · [第 7 条 · 机构身份与应办事项记录](条文补录14029.lean#L262) · [8](博尔塔拉蒙古自治州精河枸杞产业促进条例.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录14037.lean#L60) · [第 10 条 · 同一义务下的连续要求记录](条文补录14002.lean#L198) · [第 11 条 · 正向行为及其限定核对](条文补录14037.lean#L76) · [第 12 条 · 适用语境与履行义务](条文补录14043.lean#L402) · [第 13 条 · 适用语境与选择办理](条文补录14043.lean#L419) · [第 14 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14043.lean#L436) · [第 16 条 · 同一义务下的连续要求记录](条文补录14002.lean#L215) · [第 17 条 · 适用语境与履行义务](条文补录14802.lean#L28) · [第 18 条 · 同一义务下的连续要求记录](条文补录14002.lean#L232) · [第 19 条 · 政策表述与事项](条文补录14033.lean#L27) · [第 20 条 · 机构身份与应办事项记录](条文补录14029.lean#L280) · [第 21 条 · 适用语境与履行义务](条文补录14043.lean#L453) · [第 22 条 · 同一义务下的连续要求记录](条文补录14002.lean#L249) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 25 条 · 适用语境与禁止行为](条文补录14043.lean#L470) · [第 26 条 · 同一义务下的连续要求记录](条文补录14002.lean#L266) · [第 27 条 · 适用语境与履行义务](条文补录14043.lean#L487) · [第 28 条 · 指定主体实际经办的核对](条文补录14028.lean#L112) · [第 29 条 · 转引依据与办理记录](条文补录14024.lean#L42) · [第 30 条 · 同一义务下的连续要求记录](条文补录14002.lean#L283) · [第 31 条 · 正向行为及其限定核对](条文补录14037.lean#L92) · [第 32 条 · 同一义务下的连续要求记录](条文补录14002.lean#L300) · [第 33 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 35 条 · 同一义务下的连续要求记录](条文补录14002.lean#L317) · [36](博尔塔拉蒙古自治州精河枸杞产业促进条例.lean#L28) · [第 37 条 · 转引依据与办理记录](条文补录14024.lean#L58) · [第 38 条 · 适用语境与履行义务](条文补录14043.lean#L504) · [第 39 条 · 列举禁令的行为命中](条文补录14015.lean#L29) · [第 40 条 · 同一义务下的连续要求记录](条文补录14801.lean#L28) · [第 41 条 · 正向行为及其限定核对](条文补录14037.lean#L108) · [第 42 条 · 处分对象及认定核对](条文补录14010.lean#L83) · [第 43 条 · 处罚条件及认定核对](条文补录14010.lean#L101) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录14023.lean#L12) · [第 45 条 · 本法规术语与完整定义的双向比对](条文补录14023.lean#L30) · [第 46 条 · 何时开始施行](条文补录14201.lean#L84) |
| [博尔塔拉蒙古自治州语言文字工作管理条例](原文/博尔塔拉蒙古自治州语言文字工作管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 3 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 4 条 · 义务](行为规范001.lean#L74) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [6](博尔塔拉蒙古自治州语言文字工作管理条例.lean#L11) · [第 7 条 · 清单义务适用](条文补录2001.lean#L27) · [第 8 条 · 按项核对明列职责](条文补录9301.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L78) · [第 10 条 · 加强工作](条文补录1701.lean#L12) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [16](博尔塔拉蒙古自治州语言文字工作管理条例.lean#L28) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [18](博尔塔拉蒙古自治州语言文字工作管理条例.lean#L42) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 阶段义务](条文补录501.lean#L54) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 24 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 25 条 · 罚款区间](数值规则.lean#L11) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [27](博尔塔拉蒙古自治州语言文字工作管理条例.lean#L62) · [第 28 条 · 何时开始施行](条文补录001.lean#L40) |
| [博尔塔拉蒙古自治州赛里木湖保护条例](原文/博尔塔拉蒙古自治州赛里木湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14014.lean#L83) · [2](博尔塔拉蒙古自治州赛里木湖保护条例.lean#L58) · [第 3 条 · 完整前件与适用依据分支](条文补录14009.lean#L79) · [第 4 条 · 同一义务下的连续要求记录](条文补录14002.lean#L334) · [第 5 条 · 政策表述与事项](条文补录14033.lean#L41) · [第 6 条 · 适用语境与履行义务](条文补录14043.lean#L521) · [第 7 条 · 职责清单中适用项目的记录](条文补录14015.lean#L46) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 9 条 · 适用语境与行使权利](条文补录14043.lean#L538) · [10](博尔塔拉蒙古自治州赛里木湖保护条例.lean#L11) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [12](博尔塔拉蒙古自治州赛里木湖保护条例.lean#L72) · [第 13 条 · 禁令和禁令分句分别核对](条文补录14044.lean#L12) · [第 14 条 · 适用语境与选择办理](条文补录14043.lean#L555) · [第 15 条 · 会同办理](条文补录14034.lean#L13) · [第 16 条 · 并列主体的行为义务](条文补录14035.lean#L11) · [第 17 条 · 机构身份与应办事项记录](条文补录14029.lean#L298) · [第 18 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 19 条 · 机构身份与应办事项记录](条文补录14029.lean#L316) · [第 20 条 · 机构身份与应办事项记录](条文补录14029.lean#L334) · [第 21 条 · 义务中的两项关联记录](条文补录14022.lean#L12) · [第 22 条 · 机构身份与应办事项记录](条文补录14029.lean#L352) · [第 23 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 24 条 · 按项核对办理要求](条文补录14021.lean#L12) · [第 25 条 · 机构身份与应办事项记录](条文补录14029.lean#L370) · [第 26 条 · 同句分段核对义务与禁止](条文补录14030.lean#L102) · [第 27 条 · 同句分段核对义务与义务](条文补录14030.lean#L120) · [第 28 条 · 同句分段核对义务与禁止](条文补录14030.lean#L138) · [第 29 条 · 触发事实下的义务记录](条文补录14017.lean#L13) · [第 30 条 · 义务和义务分句分别核对](条文补录14044.lean#L28) · [第 31 条 · 机构身份与应办事项记录](条文补录14029.lean#L388) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [33](博尔塔拉蒙古自治州赛里木湖保护条例.lean#L32) · [第 34 条 · 制度运行与推行核对](条文补录14025.lean#L11) · [第 35 条 · 责令改正事项核对](条文补录14011.lean#L11) · [第 36 条 · 责令事项及前提核对](条文补录14010.lean#L119) · [第 37 条 · 责令事项及前提核对](条文补录14010.lean#L137) · [第 38 条 · 责令事项及前提核对](条文补录14010.lean#L155) · [第 39 条 · 处理依据转引核对](条文补录14010.lean#L173) · [第 40 条 · 处分对象及认定核对](条文补录14010.lean#L191) · [第 41 条 · 何时开始施行](条文补录14201.lean#L98) |
| [博尔塔拉蒙古自治州达勒特古城遗址保护条例](原文/博尔塔拉蒙古自治州达勒特古城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f) | 31 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14006.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [4](博尔塔拉蒙古自治州达勒特古城遗址保护条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14028.lean#L129) · [第 6 条 · 列举前两项归类核对](条文补录14019.lean#L11) · [第 7 条 · 同句分段核对义务与义务](条文补录14030.lean#L156) · [第 8 条 · 机构身份与应办事项记录](条文补录14029.lean#L406) · [第 9 条 · 机构身份与应办事项记录](条文补录14029.lean#L424) · [第 10 条 · 适用语境与履行义务](条文补录14043.lean#L572) · [第 11 条 · 指定主体实际经办的核对](条文补录14028.lean#L146) · [第 12 条 · 列举事项的分项归属](条文补录14015.lean#L63) · [第 13 条 · 指定主体实际经办的核对](条文补录14028.lean#L163) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 15 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 16 条 · 转引依据与办理记录](条文补录14024.lean#L74) · [第 17 条 · 适用语境与履行义务](条文补录14043.lean#L589) · [第 18 条 · 列举禁令的行为命中](条文补录14015.lean#L80) · [19](博尔塔拉蒙古自治州达勒特古城遗址保护条例.lean#L29) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 21 条 · 适用语境与履行义务](条文补录14043.lean#L606) · [第 22 条 · 同一义务下的连续要求记录](条文补录14002.lean#L351) · [第 23 条 · 工作措施与目标分列核对](条文补录14032.lean#L31) · [第 24 条 · 工作措施与目标分列核对](条文补录14032.lean#L50) · [第 25 条 · 主语或事项与履行记录](条文补录14013.lean#L48) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 27 条 · 两项措施逐项核对](条文补录14032.lean#L69) · [第 28 条 · 工作措施与目标分列核对](条文补录14032.lean#L88) · [第 29 条 · 处分对象及认定核对](条文补录14010.lean#L209) · [第 30 条 · 转引依据与办理记录](条文补录14024.lean#L90) · [31](施行日期.lean#L1) |
| [博尔塔拉蒙古自治州阿拉山口综合保税区管理条例](原文/博尔塔拉蒙古自治州阿拉山口综合保税区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14014.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同一义务下的连续要求记录](条文补录14002.lean#L368) · [第 4 条 · 职责清单中适用项目的记录](条文补录14015.lean#L97) · [第 5 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 6 条 · 转引依据与办理记录](条文补录14024.lean#L106) · [第 7 条 · 适用语境与选择办理](条文补录14043.lean#L623) · [8](博尔塔拉蒙古自治州阿拉山口综合保税区管理条例.lean#L11) · [第 9 条 · 建立或设立事项](条文补录14027.lean#L12) · [第 10 条 · 指定主体实际经办的核对](条文补录14028.lean#L180) · [第 11 条 · 同一义务下的连续要求记录](条文补录14002.lean#L385) · [第 12 条 · 适用语境与履行义务](条文补录14043.lean#L640) · [第 13 条 · 适用语境与履行义务](条文补录14043.lean#L657) · [第 14 条 · 适用语境与履行义务](条文补录14043.lean#L674) · [第 15 条 · 指定主体实际经办的核对](条文补录14028.lean#L197) · [第 16 条 · 适用语境与履行义务](条文补录14043.lean#L691) · [第 17 条 · 同一义务下的连续要求记录](条文补录14002.lean#L402) · [第 18 条 · 同一义务下的连续要求记录](条文补录14002.lean#L419) · [第 19 条 · 适用语境与履行义务](条文补录14043.lean#L708) · [第 20 条 · 指定主体实际经办的核对](条文补录14028.lean#L214) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [22](博尔塔拉蒙古自治州阿拉山口综合保税区管理条例.lean#L29) · [第 23 条 · 工作措施与目标分列核对](条文补录14032.lean#L107) · [第 24 条 · 适用语境与履行义务](条文补录14043.lean#L725) · [第 25 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 26 条 · 转引依据与办理记录](条文补录14024.lean#L122) · [第 27 条 · 工作措施与目标分列核对](条文补录14032.lean#L126) · [第 28 条 · 同一义务下的连续要求记录](条文补录14002.lean#L436) · [第 29 条 · 适用语境与履行义务](条文补录14043.lean#L742) · [第 30 条 · 何时开始施行](条文补录14201.lean#L112) |
| [博尔塔拉蒙古自治州城市机动车停车场管理条例](../本级/原文/博尔塔拉蒙古自治州城市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13e9f7b70da7) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录48101.lean#L36) · [第 2 条 · 排除适用与事项核对](条文补录48101.lean#L64) · [第 3 条 · 同版术语与属类核对](条文补录48101.lean#L89) · [第 4 条 · 直接负责事项](条文补录48101.lean#L116) · [第 5 条 · 直接负责事项](条文补录48101.lean#L131) · [第 6 条 · 鼓励事项](条文补录48101.lean#L157) · [第 7 条 · 条件义务](条文补录48101.lean#L185) · [第 8 条 · 条件下的两项义务](条文补录48101.lean#L224) · [第 9 条 · 明示主体的整句履行义务](条文补录48101.lean#L247) · [第 10 条 · 主语或事项与履行记录](条文补录48101.lean#L275) · [第 11 条 · 阶段义务](条文补录48101.lean#L307) · [第 12 条 · 选项和义务分句分别核对](条文补录48101.lean#L331) · [第 13 条 · 许可条件与完整事项](条文补录48101.lean#L358) · [第 14 条 · 明示公共机构与工作事项核对](条文补录48101.lean#L380) · [第 15 条 · 条件义务](条文补录48101.lean#L198) · [第 16 条 · 并列行为核对](条文补录48101.lean#L409) · [第 17 条 · 义务履行逐份记录核对](条文补录48101.lean#L434) · [第 18 条 · 标准规范核对](条文补录48101.lean#L464) · [第 19 条 · 并列四项任务](条文补录48101.lean#L489) · [第 20 条 · 并列公开核对](条文补录48101.lean#L513) · [第 21 条 · 报批后两项程序核对](条文补录48101.lean#L538) · [第 22 条 · 行动合法性核对](条文补录48101.lean#L563) · [第 23 条 · 分项义务](条文补录48101.lean#L589) · [第 24 条 · 两条可选路径核对](条文补录48101.lean#L623) · [第 25 条 · 条件下的义务与禁止](条文补录48101.lean#L650) · [第 26 条 · 地方行动与政策成效分开记录](条文补录48101.lean#L674) · [第 27 条 · 刑事责任分支](条文补录48101.lean#L705) · [第 28 条 · 转引依据与办理记录](条文补录48101.lean#L727) · [第 29 条 · 何时开始施行](条文补录48101.lean#L755) |
