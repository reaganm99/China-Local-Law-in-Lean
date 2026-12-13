# 温州市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 29 件**　共归档 29 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 952 / 952 个可计条号，其中 923 条涉及具体规则，另有 29 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [温州市“两个健康”先行区建设促进条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd)

索引公布日 2021-12-06，施行日 2022-01-01。

> 第二十一条　有关部门办理政务服务事项，需要申请人提供评估、评价、论证、鉴定等报告的，推行多评合一、一评多用。申请人可以自行或者委托有关中介机构对具有关联性、能合并开展的事项内容整合编制报告，由有关部门开展联合审查，法律、法规另有规定的除外。

[第 21 条 · 政务服务报告整合与联合审查 · 查看 Lean 形式化](温州市“两个健康”先行区建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务报告整合与联合审查。在办理事项要求申请人提供报告时，相关且可合并的事项可以整合编报，由有关部门联合审查，法律法规另有规定的除外 -/
def combinedReview (reportRequired related mergeable separateProvision : Bool) : Bool :=
  reportRequired && related && mergeable && !separateProvision

theorem separateProvisionBlocksCombinedReview (required related mergeable : Bool) :
    combinedReview required related mergeable true = false := by
  simp [combinedReview]

example : combinedReview true true true false = true := by decide
example : combinedReview true true false false = false := by decide
example : combinedReview true true true true = false := by decide
```

</details>

> 第四十六条　对新时代“两个健康”先行区建设工作探索中出现失误，但同时符合下列条件的，可以予以免责或者减轻责任：
> （一）符合国家和省确定的改革方向；
> （二）未违反法律、法规的禁止性、义务性规定；
> （三）决策程序符合法律、法规规定；
> （四）勤勉尽责、未牟取私利；
> （五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。

[第 46 条 · 建设探索失误的免责或减责条件 · 查看 Lean 形式化](温州市“两个健康”先行区建设促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设探索失误的免责或减责条件。探索中出现失误时，免责或减责须同时满足改革方向、禁止性和义务性规定、决策程序、勤勉且未牟私，以及三种补救结果之一 -/
def mayWaiveOrReduce (explorationError reformAligned noProhibitionBreach noDutyBreach
    lawfulProcedure diligent noPrivateGain recoveredLoss removedImpact preventedHarm : Bool) : Bool :=
  explorationError && reformAligned && noProhibitionBreach && noDutyBreach &&
    lawfulProcedure && diligent && noPrivateGain &&
    (recoveredLoss || removedImpact || preventedHarm)

theorem preventedHarmSatisfiesRemedy (recoveredLoss removedImpact : Bool) :
    mayWaiveOrReduce true true true true true true true recoveredLoss removedImpact true = true := by
  simp [mayWaiveOrReduce]

example : mayWaiveOrReduce true true true true true true true false true false = true := by decide
example : mayWaiveOrReduce true true true true true true true false false false = false := by decide
example : mayWaiveOrReduce true true true true false true true false false true = false := by decide
```

</details>

### [温州市企业商业秘密保护规定](https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc)

索引公布日 2024-10-08，施行日 2024-12-01。

> 第六条　企业应当对本单位合法拥有的技术信息、经营信息等商业信息进行核查、识别，确定需要纳入商业秘密管理的商业信息范围，并可以根据需要采取文字、数据、符号、图形、图像、视频和音频等方式记录商业秘密。

[第 6 条 · 核查识别及确定管理范围 · 查看 Lean 形式化](温州市企业商业秘密保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核查识别及确定管理范围。以依法持有商业信息为前提，检查核查、识别、确定管理范围三项步骤 -/
def managementScopeComplete (verified identified scopeSet : Bool) : Bool :=
  verified && identified && scopeSet

theorem managementScopeRequiresThreeSteps (verified identified scopeSet : Bool) :
    managementScopeComplete verified identified scopeSet = true ↔
    verified = true ∧ identified = true ∧ scopeSet = true := by
  cases verified <;> cases identified <;> cases scopeSet <;> decide

example : managementScopeComplete true true true = true := by decide
example : managementScopeComplete true true false = false := by decide
```

</details>

> 第十条　企业向行政机关、依法具有管理公共事务职能的组织提供的资料、信息中涉及商业秘密的，应当予以显著标识或者书面说明，并可以提出明确的保密要求；商业秘密不属于必须提供内容的，企业有权不予提供，也可以采取隐藏或者删除涉密信息、对涉密信息进行模糊化处理等隐密措施。
> 行政机关、依法具有管理公共事务职能的组织应当对行政管理过程中获取的涉及企业商业秘密的资料、信息依法履行保密义务。

[第 10 条 · 提供涉商业秘密资料时的标识或书面说明 · 查看 Lean 形式化](温州市企业商业秘密保护规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提供涉商业秘密资料时的标识或书面说明。适用第一款所列提供场景时，显著标识与书面说明为可选的两种方式 -/
def identificationRequirementMet (coveredDisclosure marked written : Bool) : Bool :=
  !coveredDisclosure || marked || written

theorem identificationAllowsEitherMethod (marked written : Bool) :
    identificationRequirementMet true marked written = true ↔
    marked = true ∨ written = true := by
  cases marked <;> cases written <;> decide

example : identificationRequirementMet true false true = true := by decide
example : identificationRequirementMet true false false = false := by decide
```

</details>

> 第十二条　市场监督管理部门会同经济和信息化、科技、公安、司法行政、商务、国际贸易促进、工商联等部门和单位统筹相关领域涉外专家、信息、沟通渠道等资源，向企业提供国际公约和境外法律咨询、政策指导、跟踪研判、风险预警、维权支持等服务，指导企业开展商业秘密境外保护，支持其维护合法权益。

[第 12 条 · 境外保护支持服务 · 查看 Lean 形式化](温州市企业商业秘密保护规定.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 境外保护支持服务。市场监管部门会同相关部门和单位统筹境外专家、信息与沟通资源，为企业提供相关法律政策咨询、跟踪研判、预警和维权支持等服务。 -/
def overseasTradeSecretProtectionServices (marketRegulationLeadsCoordination coordinatesWithRelevantBodies coordinatesForeignExperts coordinatesInformation coordinatesCommunicationChannels offersInternationalAndForeignLegalAdvice offersPolicyGuidance tracksAndAssesses warnsOfRisk supportsProtectionAndEnforcement : Bool) : Bool :=
  marketRegulationLeadsCoordination && coordinatesWithRelevantBodies && coordinatesForeignExperts && coordinatesInformation && coordinatesCommunicationChannels && offersInternationalAndForeignLegalAdvice && offersPolicyGuidance && tracksAndAssesses && warnsOfRisk && supportsProtectionAndEnforcement

theorem overseasTradeSecretProtectionServicesIff (marketRegulationLeadsCoordination coordinatesWithRelevantBodies coordinatesForeignExperts coordinatesInformation coordinatesCommunicationChannels offersInternationalAndForeignLegalAdvice offersPolicyGuidance tracksAndAssesses warnsOfRisk supportsProtectionAndEnforcement : Bool) :
    overseasTradeSecretProtectionServices marketRegulationLeadsCoordination coordinatesWithRelevantBodies coordinatesForeignExperts coordinatesInformation coordinatesCommunicationChannels offersInternationalAndForeignLegalAdvice offersPolicyGuidance tracksAndAssesses warnsOfRisk supportsProtectionAndEnforcement = true ↔ marketRegulationLeadsCoordination = true ∧ coordinatesWithRelevantBodies = true ∧ coordinatesForeignExperts = true ∧ coordinatesInformation = true ∧ coordinatesCommunicationChannels = true ∧ offersInternationalAndForeignLegalAdvice = true ∧ offersPolicyGuidance = true ∧ tracksAndAssesses = true ∧ warnsOfRisk = true ∧ supportsProtectionAndEnforcement = true := by
  simp [overseasTradeSecretProtectionServices, Bool.and_eq_true, and_assoc]

example : overseasTradeSecretProtectionServices true true true true true true true true true true = true := by decide
example : overseasTradeSecretProtectionServices false true true true true true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true false true true true true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true false true true true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true false true true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true false true true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true false true true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true true false true true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true true true false true true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true true true true false true = false := by decide
example : overseasTradeSecretProtectionServices true true true true true true true true true false = false := by decide
```

</details>

### [温州市儿童友好城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6)

索引公布日 2025-04-07，施行日 2025-06-01。

> 第九条　市人民政府建立儿童友好城市建设指标体系，定期测算儿童友好城市发展指数，并作为儿童友好城市建设工作成效评估、政府督查等的重要依据。
> 测算儿童友好城市发展指数，应当注重结合儿童及其父母或者其他监护人的获得感和满意度。

[第 9 条 · 第二款 · 查看 Lean 形式化](温州市儿童友好城市建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。测算发展指数时，兼顾儿童本人以及父母或其他监护人的获得感和满意度 -/
def indexPerspectives (childGain childSatisfaction parentGain parentSatisfaction
    guardianGain guardianSatisfaction : Bool) : Bool :=
  childGain && childSatisfaction &&
    ((parentGain && parentSatisfaction) || (guardianGain && guardianSatisfaction))

theorem indexNeedsAdultPerspective (childGain childSatisfaction parentGain
    parentSatisfaction guardianGain guardianSatisfaction : Bool)
    (hp : (parentGain && parentSatisfaction) = false)
    (hg : (guardianGain && guardianSatisfaction) = false) :
    indexPerspectives childGain childSatisfaction parentGain parentSatisfaction
      guardianGain guardianSatisfaction = false := by
  simp [indexPerspectives, hp, hg]

example : indexPerspectives true true false false true true = true := by decide
example : indexPerspectives true true true false false true = false := by decide
```

</details>

> 第十六条　市、县（市、区）卫生健康、文化广电旅游、市场监督管理等部门应当按照各自职责落实监督抽查和风险监测，依法对涉及儿童的食品、药品、玩具、用具和游戏游艺设备、游乐设施开展监督管理。
> 教育、卫生健康、市场监督管理等部门应当监督、指导学校、幼儿园、托育机构加强食堂运营管理规范化建设，加强食品采购、贮存、加工、供餐和餐饮具清洗消毒等各环节管理，完善家长代表参与校园食品安全监督检查、满意度测评等工作机制，开展合理膳食、反食品浪费和食品安全教育，为在校、在园、在托集中用餐儿童提供均衡营养、健康安全膳食。

[第 16 条 · 第二款中家长代表参与机制 · 查看 Lean 形式化](温州市儿童友好城市建设促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款中家长代表参与机制。在食堂运营管理监督指导中，完善家长代表参与食品安全监督检查和满意度测评等机制 -/
def parentParticipationMechanisms (inspection satisfactionSurvey : Bool) : Bool :=
  inspection && satisfactionSurvey

theorem parentInspectionAloneInsufficient (inspection : Bool) :
    parentParticipationMechanisms inspection false = false := by
  simp [parentParticipationMechanisms]

example : parentParticipationMechanisms true true = true := by decide
example : parentParticipationMechanisms true false = false := by decide
```

</details>

### [温州市全民健身促进条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff)

索引公布日 2023-06-05，施行日 2023-07-01。

> 第七条　市、县（市、区）体育行政部门应当会同相关部门，组织编制全民健身设施布局专项规划，经同级自然资源和规划主管部门审查后，报本级人民政府批准实施。
> 全民健身设施布局专项规划可以与公共体育设施建设专项规划合并编制，并与教育、文化、卫生、旅游等相关专项规划保持衔接协调。市体育行政部门会同市自然资源和规划等部门加强对县（市、区）全民健身设施布局专项规划编制的指导。

[第 7 条 · 第七条第一款 · 查看 Lean 形式化](温州市全民健身促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第一款。市、县（市、区）体育行政部门会同有关部门组织编制专项规划，由同级自然资源和规划主管部门先审查，再报本级人民政府批准实施 -/
def LayoutPlanProcedure (jointDraft sameLevelReview ownLevelSubmission : Bool)
    (reviewStep submissionStep : Nat) : Prop :=
  jointDraft = true ∧ sameLevelReview = true ∧ ownLevelSubmission = true ∧
    reviewStep < submissionStep

theorem reviewPrecedesSubmission {jointDraft sameLevelReview ownLevelSubmission : Bool}
    {reviewStep submissionStep : Nat}
    (h : LayoutPlanProcedure jointDraft sameLevelReview ownLevelSubmission reviewStep submissionStep) :
    reviewStep < submissionStep :=
  h.2.2.2

example : LayoutPlanProcedure true true true 2 3 := by unfold LayoutPlanProcedure; decide
example : ¬ LayoutPlanProcedure true true true 3 3 := by unfold LayoutPlanProcedure; decide
example : ¬ LayoutPlanProcedure true false true 2 3 := by unfold LayoutPlanProcedure; decide
```

</details>

> 第二十七条　由社会力量运营管理的政府投资建设的全民健身设施应当向公众免费开放，确有必要的，可以适当收取费用。开放时间应当覆盖晨晚练、公休日、法定节假日等公众健身高峰时段。

[第 27 条 · 第二十七条 · 查看 Lean 形式化](温州市全民健身促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条。对社会力量运营管理的政府投资建设设施，向公众免费开放，确有必要时可适当收费，开放时间还须覆盖晨晚练、公休日、法定节假日等高峰 -/
def PublicFitnessOpening (governmentBuilt socialOperator publicAccess charges necessary proportionate
    peakCoverage : Bool) : Prop :=
  (governmentBuilt = true ∧ socialOperator = true) →
    publicAccess = true ∧ (charges = true → necessary = true ∧ proportionate = true) ∧
      peakCoverage = true

theorem paidOpeningRequiresBoth
    {publicAccess necessary proportionate peakCoverage : Bool}
    (h : PublicFitnessOpening true true publicAccess true necessary proportionate peakCoverage) :
    necessary = true ∧ proportionate = true :=
  (h ⟨rfl, rfl⟩).2.1 rfl

example : PublicFitnessOpening true true true false false false true := by
  unfold PublicFitnessOpening
  decide
example : PublicFitnessOpening true true true true true true true := by
  unfold PublicFitnessOpening
  decide
example : ¬ PublicFitnessOpening true true true true false true true := by
  unfold PublicFitnessOpening
  decide
example : ¬ PublicFitnessOpening true true true false false false false := by
  unfold PublicFitnessOpening
  decide
```

</details>

### [温州市全民阅读促进条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43)

索引公布日 2021-12-06，施行日 2022-01-01。

> 第五条　市、县(市、区)设立全民阅读指导委员会,负责指导、协调和推进本行政区域内全民阅读促进工作。全民阅读指导委员会办事机构设在本级新闻出版主管部门。

[第 5 条 · 市与县级全民阅读机构 · 查看 Lean 形式化](温州市全民阅读促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市与县级全民阅读机构。市和县级均设立指导委员会，由其负责本区域的指导、协调和推进工作，办事机构设于本级新闻出版主管部门。 -/
inductive ReadingLevel where
  | city | county | township

inductive ReadingDuty where
  | guide | coordinate | advance

inductive ReadingDepartment where
  | pressAndPublication

def readingCommitteeEstablished : ReadingLevel → Bool
  | .city | .county => true
  | .township => false

def readingCommitteeDuties (level : ReadingLevel) (withinRegion : Bool) :
    List ReadingDuty :=
  if readingCommitteeEstablished level && withinRegion then
    [.guide, .coordinate, .advance]
  else []

def readingOfficeHost (level : ReadingLevel) :
    Option (ReadingLevel × ReadingDepartment) :=
  if readingCommitteeEstablished level then some (level, .pressAndPublication) else none

theorem countyCommitteeDuties :
    readingCommitteeDuties .county true = [.guide, .coordinate, .advance] := rfl

example : readingOfficeHost .city = some (.city, .pressAndPublication) := rfl
example : readingCommitteeDuties .county false = [] := rfl
example : readingOfficeHost .township = none := rfl
```

</details>

> 第二十七条　市、县(市、区)人民政府应当保障农村留守儿童、低收入家庭儿童、城市流动儿童等儿童群体的基本阅读需求,提供必要的阅读资源。外来务工人员随迁子女纳入当地全民阅读服务保障范围。
> 市、县(市、区)教育、财政主管部门应当对农村留守儿童、低收入家庭儿童或者城市流动儿童占比较高的幼儿园和中小学校给予阅读经费扶持。

[第 27 条 · 第二款列举的幼儿园和中小学阅读经费扶持 · 查看 Lean 形式化](温州市全民阅读促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款列举的幼儿园和中小学阅读经费扶持。列举的三类儿童中任一类占比较高时，教育、财政主管部门应当给予阅读经费扶持；不设具体占比阈值。 -/
def readingFundingEligible (kindergarten primaryOrSecondary ruralLeftBehind lowIncome urbanMigrant : Bool) : Bool :=
  (kindergarten || primaryOrSecondary) && (ruralLeftBehind || lowIncome || urbanMigrant)

theorem migrantChildrenShareQualifies (kindergarten primaryOrSecondary ruralLeftBehind lowIncome : Bool)
    (h : (kindergarten || primaryOrSecondary) = true) :
    readingFundingEligible kindergarten primaryOrSecondary ruralLeftBehind lowIncome true = true := by
  simp [readingFundingEligible, h]

example : readingFundingEligible false true false true false = true := by decide
example : readingFundingEligible false false true false false = false := by decide
example : readingFundingEligible true false false false false = false := by decide
```

</details>

> 第二十八条　政府设立的公共图书馆应当为老年人提供符合其特点和需求的阅读资源及设施,开展老年人阅读辅导和交流分享等活动。
> 老年学校、养老服务机构等以老年人为服务对象的单位,应当为老年人提供阅读服务或者阅读便利。

[第 28 条 · 第二款以老年人为服务对象单位的义务 · 查看 Lean 形式化](温州市全民阅读促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款以老年人为服务对象单位的义务。以老年人为服务对象的单位应当提供阅读服务或者阅读便利。 -/
def seniorReadingDutyMet (servesSeniors readingService readingConvenience : Bool) : Bool :=
  !servesSeniors || (readingService || readingConvenience)

theorem readingConvenienceSuffices (servesSeniors readingService : Bool) :
    seniorReadingDutyMet servesSeniors readingService true = true := by
  simp [seniorReadingDutyMet]

example : seniorReadingDutyMet true true false = true := by decide
example : seniorReadingDutyMet true false false = false := by decide
```

</details>

### [温州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773)

索引公布日 2020-04-07，施行日 2020-07-01。

> 第八条　农业农村部门履行以下职责：
> （一）犬只免疫、检疫和防疫监管，犬只疫情的监测与控制；
> （二）犬只电子身份标识植入与监管；
> （三）犬只诊疗活动监管；
> （四）法律、法规规定的其他职责。

[第 8 条 · 农业农村部门的监管事项 · 查看 Lean 形式化](温州市养犬管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村部门的监管事项。农业农村部门承担犬只诊疗活动监管和法律、法规规定的其他职责。 -/
inductive DogAdministrativeMatter where
  | clinicalOversight | otherMatter

def agricultureDepartmentDuty (matter : DogAdministrativeMatter)
    (assignedByLawOrRegulation : Bool) : Bool :=
  match matter with
  | .clinicalOversight => true
  | .otherMatter => assignedByLawOrRegulation

theorem dogClinicalOversightAssigned :
    agricultureDepartmentDuty .clinicalOversight false = true := rfl

example : agricultureDepartmentDuty .otherMatter true = true := rfl
example : agricultureDepartmentDuty .otherMatter false = false := rfl
```

</details>

> 第二十二条　限养区内，因犬只生育超过限养数量或者其他原因不符合登记条件，不能办理养犬登记的，养犬人应当将犬只自行妥善处置或者送交犬只收容留检场所。

[第 22 条 · 限养区内不能办理的养犬登记 · 查看 Lean 形式化](温州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限养区内不能办理的养犬登记。因生育超量或因其他原因不符合登记条件，且不能登记时，须自行妥善处置或送收容留检场所。 -/
def article22DisposalOK (restricted excessFromBirth otherwiseIneligible
    cannotRegister disposedProperly delivered : Bool) : Bool :=
  !(restricted && (excessFromBirth || otherwiseIneligible) && cannotRegister) ||
    disposedProperly || delivered

theorem article22_disposal_alternatives (disposedProperly delivered : Bool) :
    article22DisposalOK true true false true disposedProperly delivered =
      (disposedProperly || delivered) := rfl

example : article22DisposalOK true false true true false true = true := rfl
example : article22DisposalOK true true false true false false = false := rfl
```

</details>

> 第二十四条　从事犬只养殖、销售、运输、诊疗等活动的单位和个人发现犬只患有或者疑似患有狂犬病等疫病或者因疫病死亡的，应当立即报告农业农村部门，并采取隔离控制措施防止动物疫情扩散。
> 发生犬只狂犬病等疫病的，市、县（市、区）人民政府农业农村部门应当划定疫点、疫区、受威胁区，市、县（市、区）人民政府根据需要组织有关部门和单位采取隔离、扑杀、销毁、消毒、无害化处理等措施，养犬人应当配合。

[第 24 条 · 经营主体报告义务及养犬人配合义务 · 查看 Lean 形式化](温州市养犬管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营主体报告义务及养犬人配合义务。相关活动的单位、个人发现条文规定情形时须立即报告农业农村部门。养犬人须配合政府依法组织的处置。 -/
inductive DogActivity where
  | breeding | sales | transport | clinicalCare | otherCovered | outsideScope

inductive DogReportRecipient where
  | agricultureDepartment

def immediateDogReport (activity : DogActivity) (discoveredStatutoryCase : Bool) :
    Option DogReportRecipient :=
  match activity with
  | .outsideScope => none
  | .breeding | .sales | .transport | .clinicalCare | .otherCovered =>
    if discoveredStatutoryCase then some .agricultureDepartment else none

def dogKeeperMustCooperate (keeper governmentOrganizedResponse : Bool) : Bool :=
  keeper && governmentOrganizedResponse

theorem carrierMustReportImmediately :
    immediateDogReport .transport true = some .agricultureDepartment := rfl

example : immediateDogReport .transport false = none := rfl
example : immediateDogReport .outsideScope true = none := rfl
example : dogKeeperMustCooperate true true = true := rfl
example : dogKeeperMustCooperate false true = false := rfl
```

</details>

> 第三十六条　养犬人违反本条例规定，一年内被行政处罚三次以上或者被没收犬只的，自最后一次行政处罚作出之日起三年内不予办理养犬登记。

[第 36 条 · 违法养犬人的登记限制 · 查看 Lean 形式化](温州市养犬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法养犬人的登记限制。违反条例且一年内被行政处罚至少三次或被没收犬只的，以最后一次行政处罚作出日为起点，在三年内不办理登记。 -/
def article36RegistrationBar (violated confiscated withinThreeYears : Bool)
    (penaltiesWithinOneYear : Nat) : Bool :=
  violated && (decide (3 ≤ penaltiesWithinOneYear) || confiscated) && withinThreeYears

theorem article36_threshold_or_confiscation (confiscated : Bool) (penalties : Nat) :
    article36RegistrationBar true confiscated true 3 = true ∧
      article36RegistrationBar true true true penalties = true := by
  constructor
  · rfl
  · simp [article36RegistrationBar]

example : article36RegistrationBar true true true 1 = true := rfl
example : article36RegistrationBar true false true 2 = false := rfl
example : article36RegistrationBar true true false 4 = false := rfl
```

</details>

### [温州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2)

索引公布日 2016-04-19。

> 第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经常务委员会主任会议决定，可以经过一次常务委员会会议审议后交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于法规草案审议结果的报告，由分组会议进行审议；提案人为法制委员会的，不再听取法规草案审议结果的报告。

[第 30 条 · 地方性法规案一次审议及会议报告 · 查看 Lean 形式化](温州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规案一次审议及会议报告。调整事项较为单一或仅部分修改、各方面意见比较一致且经主任会议决定时，可以一次审议后交付表决。一次审议中，依法制委员会是否为提案人确定是否另听取审议结果报告。 -/
def canVoteAfterOneReview (singleSubject partialRevision generalAgreement directorsDecision : Bool) : Bool :=
  (singleSubject || partialRevision) && generalAgreement && directorsDecision

def hearReviewResultsAtSingleReview (legalCommitteeProposed : Bool) : Bool :=
  !legalCommitteeProposed

theorem single_review_requires_directors_decision (singleSubject partialRevision generalAgreement : Bool) :
    canVoteAfterOneReview singleSubject partialRevision generalAgreement false = false := by
  simp [canVoteAfterOneReview]

example : canVoteAfterOneReview false true true true = true := by decide
example : canVoteAfterOneReview true false false true = false := by decide
example : hearReviewResultsAtSingleReview true = false := by decide
example : hearReviewResultsAtSingleReview false = true := by decide
```

</details>

> 第四十五条　地方性法规被废止的，除由其他地方性法规规定废止该法规的以外，由市人民代表大会常务委员会发布公告予以公布。
> 地方性法规被修改的，应当公布新的法规文本。

[第 45 条 · 地方性法规废止公告及修改后文本公布 · 查看 Lean 形式化](温州市制定地方性法规条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规废止公告及修改后文本公布。废止一般由市人大常委会公告；由其他地方性法规规定废止时适用例外。修改后应公布新的法规文本。 -/
def repealAnnouncementRequired (repealed repealedByOtherLaw : Bool) : Bool :=
  repealed && !repealedByOtherLaw

def revisedTextPublicationRequired (amended : Bool) : Bool := amended

theorem repeal_exception_preserves_publication_rule :
    repealAnnouncementRequired true true = false ∧ revisedTextPublicationRequired true = true := by
  decide

example : repealAnnouncementRequired true false = true := by decide
example : repealAnnouncementRequired true true = false := by decide
example : revisedTextPublicationRequired false = false := by decide
```

</details>

### [温州市危险住宅处置规定](https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d)

索引公布日 2017-12-06，施行日 2018-03-01。

> 第八条　危险住宅的解危处置，应当结合住宅实际状况，分类采取下列方式：
> （一）危险住宅经维修加固可以继续使用的，或者经文物主管部门依法认定具有保护价值的，可以采取维修加固的方式。
> （二）危险住宅重建符合国家以及省有关规定的，可以申请重建。申请异地重建并依法获得批准的，在异地重建前应当先行拆除原有危险住宅。
> （三）危险住宅重建不符合国家以及省有关规定的，可以由政府征收、购买或者产权调换。
> 前款所列处置方式的具体实施办法，由县（市、区）人民政府制定。
> 与危险住宅毗连的建筑必须同时处置才能解危的，应当一并予以处置。
> 违反城乡规划以及水利、交通运输、土地管理等法律、法规建造的住宅，依照有关法律、法规的规定处置。

[第 8 条 · 第一款第二项首句及第三项 · 查看 Lean 形式化](温州市危险住宅处置规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二项首句及第三项。重建符合国家和省有关规定的，可以申请重建。重建不符合有关规定的，可以由政府征收、购买或者产权调换。 -/
def mayApplyToRebuild (meetsNationalRules meetsProvincialRules : Bool) : Bool :=
  meetsNationalRules && meetsProvincialRules

def governmentDispositionCondition (meetsNationalRules meetsProvincialRules : Bool) : Bool :=
  !meetsNationalRules || !meetsProvincialRules

theorem rebuildAndGovernmentDispositionConditions (national provincial : Bool)
    (hn : national = true) (hp : provincial = true) :
    mayApplyToRebuild national provincial = true ∧
      governmentDispositionCondition national provincial = false := by
  simp [mayApplyToRebuild, governmentDispositionCondition, hn, hp]

example : mayApplyToRebuild true true = true := by decide
example : mayApplyToRebuild true false = false ∧
    governmentDispositionCondition true false = true := by decide
example : governmentDispositionCondition false true = true := by decide
```

</details>

### [温州市城市绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073)

2017年10月31日市人大常委会通过，2017年11月30日省人大常委会批准。

> 第十条　除历史文化风貌区域、安全需要等特殊情况以外，温瑞塘河保护区内一般应当按照下列标准建设公共绿地：
> （一）温瑞塘河骨干河道沿岸每侧不少于三十米；
> （二）温瑞塘河重要河道沿岸每侧不少于十米；
> （三）温瑞塘河一般河道沿岸每侧不少于五米。
> 其他河道两侧公共绿地建设标准由市、县（市、区）人民政府规定。
> 鼓励城市主干道沿线和河道两侧单位实施开放式绿化。

[第 10 条 · 第一款第一至三项 · 查看 Lean 形式化](温州市城市绿化条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Channel where
  | main | important | ordinary

def minimumCm : Channel → Nat
  | .main => 3000
  | .important => 1000
  | .ordinary => 500

def bothBanks (kind : Channel) (a b : Nat) : Prop :=
  minimumCm kind ≤ a ∧ minimumCm kind ≤ b

theorem narrowerBank (kind : Channel) (a b : Nat) :
    bothBanks kind a b ↔ minimumCm kind ≤ min a b := by
  unfold bothBanks
  omega

example : ¬ bothBanks .main 2900 3100 := by unfold bothBanks minimumCm; simp
example : bothBanks .ordinary 500 501 := by unfold bothBanks minimumCm; simp
```

</details>

### [温州市家政服务条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966)

索引公布日 2021-04-07，施行日 2021-08-01。

> 第十八条　鼓励发展员工制家政服务机构，支持员工制家政服务机构加强品牌建设和连锁发展。
> 市、县（市、区）人民政府以及有关单位可以采取下列措施，促进员工制家政服务机构的发展：
> （一）提供免费的职业培训；
> （二）优先支持建设职工集体宿舍或者提供园区配建的职工宿舍；
> （三）对已签订劳动合同且符合其他法定条件的，可以经批准实行特殊工时工作制度；
> （四）按照规定给予社会保险和商业保险补贴；
> （五）支持拓展多元化融资渠道，鼓励金融机构加大金融和保险扶持力度，降低融资及参保成本；
> （六）其他相关促进措施。

[第 18 条 · 第三项特殊工时促进措施 · 查看 Lean 形式化](温州市家政服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项特殊工时促进措施。员工制家政机构的特殊工时安排要求劳动合同、其他法定条件和批准 -/
def specialHoursAllowed (employeeBased signed otherLegal approved : Bool) : Prop :=
  employeeBased = true ∧ signed = true ∧ otherLegal = true ∧ approved = true

theorem specialHoursRequiresAllConditions {employeeBased signed otherLegal approved : Bool}
    (h : specialHoursAllowed employeeBased signed otherLegal approved) :
    signed = true ∧ otherLegal = true ∧ approved = true :=
  h.2

example : specialHoursAllowed true true true true := by
  unfold specialHoursAllowed
  decide
example : ¬ specialHoursAllowed true true true false := by
  unfold specialHoursAllowed
  decide
```

</details>

> 第二十九条　在月子中心、养老服务机构等固定场所集中开展相关服务的，参照本条例执行。

[第 29 条 · 相关服务的参照执行范围 · 查看 Lean 形式化](温州市家政服务条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关服务的参照执行范围。对固定场所集中开展的相关服务设定参照执行规则 -/
def appliesByReference (relatedService fixedSite centralizedDelivery : Bool) : Prop :=
  relatedService = true ∧ fixedSite = true ∧ centralizedDelivery = true

theorem referenceRequiresCentralizedDelivery {relatedService fixedSite : Bool} :
    ¬ appliesByReference relatedService fixedSite false := by
  intro h
  exact Bool.noConfusion h.2.2

example : appliesByReference true true true := by
  unfold appliesByReference
  decide
example : ¬ appliesByReference true false true := by
  unfold appliesByReference
  decide
```

</details>

### [温州市居家养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1)

索引公布日 2022-06-08，施行日 2022-07-01。

> 第十八条　市、县（市、区）人民政府建立养老服务需求评估制度，对居家老年人的家庭经济情况、身体状况、养老服务需求等进行评估。
> 县（市、区）民政部门会同乡镇人民政府、街道办事处，根据养老服务需求评估结果，确定居家养老基本公共服务对象名单及其照护等级、服务标准，并向社会公示。

[第 18 条 · 第二款的评估结果与公示 · 查看 Lean 形式化](温州市居家养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的评估结果与公示。根据评估确定对象名单及其照护等级和服务标准，并向社会公示 -/
def article18ListedSteps (assessmentUsed listSet careLevelSet serviceStandardSet published :
    Bool) : Bool :=
  assessmentUsed && listSet && careLevelSet && serviceStandardSet && published

theorem article18_publication_required :
    article18ListedSteps true true true true false = false := rfl

example : article18ListedSteps true true true true true = true := rfl
example : article18ListedSteps true true false true true = false := rfl
```

</details>

> 第三十三条　市、县（市、区）人民政府按照规定对居家养老服务机构给予相应建设补助。
> 县（市、区）人民政府对符合条件的居家养老服务机构给予日常运营补贴。

[第 33 条 · 第二款日常运营补贴的对象 · 查看 Lean 形式化](温州市居家养老服务促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款日常运营补贴的对象。补贴对象须同时是居家养老服务机构且符合条件，具体条件作为输入 -/
def article33OperatingSubsidyRecipient (homeCareInstitution eligible : Bool) : Bool :=
  homeCareInstitution && eligible

theorem article33_eligibility_required (homeCareInstitution : Bool) :
    article33OperatingSubsidyRecipient homeCareInstitution false = false := by
  cases homeCareInstitution <;> rfl

example : article33OperatingSubsidyRecipient true true = true := rfl
example : article33OperatingSubsidyRecipient false true = false := rfl
```

</details>

> 第三十四条　居家养老服务设施用水、用电、用气等价格，按照居民生活类价格执行。

[第 34 条 · 养老设施价格 · 查看 Lean 形式化](温州市居家养老服务促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老设施价格。居家养老服务设施水、电、气等价格按居民生活类执行。 -/
inductive UtilitySupply where
  | water | electricity | gas | otherSimilarSupply | unrelated
  deriving DecidableEq

def residentialTariffRequired (homeCareFacility : Bool) (supply : UtilitySupply) : Bool :=
  homeCareFacility && (supply != .unrelated)

theorem homeCareUtilityTariffs :
    residentialTariffRequired true .water = true ∧
    residentialTariffRequired true .electricity = true ∧
    residentialTariffRequired true .gas = true := by decide

example : residentialTariffRequired true .gas = true := by decide
example : residentialTariffRequired false .gas = false := by decide
example : residentialTariffRequired true .unrelated = false := by decide
```

</details>

### [温州市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第二十四条　市、县（市）规划主管部门应当会同市场监管、市容环境卫生、公安等部门，根据城市总体规划、城市容貌标准的要求和本条例的规定，编制户外广告设施设置专项规划，经本级人民政府批准后公布实施。
> 市、县（市）市容环境卫生主管部门应当会同规划、市场监管、公安等部门，根据户外广告设施设置专项规划和城市容貌标准等规定，编制户外广告设施设置技术规范，经本级人民政府批准后公布实施。

[第 24 条 · 户外广告设施设置专项规划的编制和公布实施 · 查看 Lean 形式化](温州市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告设施设置专项规划的编制和公布实施。市、县（市）规划主管部门会同有关部门，依据城市总体规划、城市容貌标准和本条例编制专项规划，经本级人民政府批准后公布实施 -/
def planPublicationPrerequisites
    (jointlyPrepared basedOnOverallPlan basedOnAppearanceStandards basedOnOrdinance : Bool)
    (preparationCompletedAt sameLevelApprovalAt publishedAt implementedAt : Nat) : Prop :=
  jointlyPrepared = true ∧ basedOnOverallPlan = true ∧
    basedOnAppearanceStandards = true ∧ basedOnOrdinance = true ∧
    preparationCompletedAt < sameLevelApprovalAt ∧
    sameLevelApprovalAt < publishedAt ∧ publishedAt ≤ implementedAt

theorem planPublicationRequiresJointPreparationAndAllBases
    (jointlyPrepared overallPlan appearanceStandards ordinance : Bool)
    (prepared approved published implemented : Nat)
    (requirements : planPublicationPrerequisites
      jointlyPrepared overallPlan appearanceStandards ordinance prepared approved published implemented) :
    jointlyPrepared = true ∧ overallPlan = true ∧
      appearanceStandards = true ∧ ordinance = true :=
  ⟨requirements.1, requirements.2.1, requirements.2.2.1, requirements.2.2.2.1⟩

example : planPublicationPrerequisites true true true true 0 1 2 2 := by
  unfold planPublicationPrerequisites
  decide

example : ¬ planPublicationPrerequisites true true true false 0 1 2 3 := by
  unfold planPublicationPrerequisites
  decide

example : ¬ planPublicationPrerequisites true true true true 0 2 1 3 := by
  unfold planPublicationPrerequisites
  decide
```

</details>

> 第二十六条　利用城市道路、桥梁、公路、铁路、机场、车站、码头、公交站点、广场、绿地以及其他公共场所、公共设施和各类国有产权性质的建（构）筑物设置户外商业广告，应当通过招标、拍卖等方式有偿取得利用公共场所、公共设施等设置广告的使用权。使用权期限届满后，设置人应当拆除设施，恢复原状。

[第 26 条 · 公共场所等户外商业广告使用权期限届满 · 查看 Lean 形式化](温州市市容和环境卫生管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所等户外商业广告使用权期限届满。利用条文所列场所、设施或国有产权建构筑物设置户外商业广告，使用权届满时设置人应拆除设施并恢复原状 -/
def adRemovalAndRestorationRequired
    (usesCoveredProperty commercialOutdoorAd rightExpired : Bool) : Bool :=
  usesCoveredProperty && commercialOutdoorAd && rightExpired

theorem expiredCommercialAdTriggersRestoration :
    adRemovalAndRestorationRequired true true true = true := rfl

example : adRemovalAndRestorationRequired true true true = true := rfl
example : adRemovalAndRestorationRequired true true false = false := rfl
example : adRemovalAndRestorationRequired true false true = false := rfl
```

</details>

### [温州市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307)

索引公布日 2022-08-11，施行日 2022-10-01。

> 第十一条　建设单位应当依法及时组织市政设施建设工程竣工验收并履行备案手续。
> 建设单位应当在工程竣工验收备案之日起三十个工作日内，将市政设施移交接收管理单位养护、维修，依照本条例第十二条第二款规定由建设单位负责养护、维修的除外。未按时移交的，由建设单位承担移交前的养护、维修责任及其费用，并接受城市管理部门监督指导。
> 养护和维修

[第 11 条 · 竣工验收备案后的设施移交 · 查看 Lean 形式化](温州市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收备案后的设施移交。第十二条第二款所列情形除外，建设单位应在备案之日起三十个工作日内移交。 -/
def lateHandoverObligation (retainedUnderArt12 handedOverOnTime : Bool)
    (workingDaysSinceFiling : Nat) : Prop :=
  retainedUnderArt12 = false ∧ handedOverOnTime = false ∧ 30 < workingDaysSinceFiling

theorem lateHandoverObligation_iff (retainedUnderArt12 handedOverOnTime : Bool)
    (workingDaysSinceFiling : Nat) :
    lateHandoverObligation retainedUnderArt12 handedOverOnTime workingDaysSinceFiling ↔
      31 ≤ workingDaysSinceFiling ∧
        ¬ (retainedUnderArt12 = true ∨ handedOverOnTime = true) := by
  cases retainedUnderArt12 <;> cases handedOverOnTime <;>
    simp [lateHandoverObligation, Nat.lt_iff_add_one_le]

example : lateHandoverObligation false false 31 := by
  unfold lateHandoverObligation
  decide

example : ¬ lateHandoverObligation false false 30 := by
  unfold lateHandoverObligation
  decide
```

</details>

> 第二十四条　建筑区划内用于公众通行、与城镇道路衔接的开放式场地，产权人或者管理人应当保持地面平坦、完好，有缺损的及时补缺或者修复，并接受城市管理部门的监督指导。
> 经产权人与城市管理部门协商一致，可以将前款规定的开放式场地移交城市管理部门确定的养护维修单位负责养护、维修。

[第 24 条 · 开放式场地移交养护维修 · 查看 Lean 形式化](温州市市政设施管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开放式场地移交养护维修。建筑区划内供公众通行、与城镇道路衔接的开放式场地，经产权人与城市管理部门协商一致可移交。 -/
def mayTransferOpenSite (openWithinDevelopment publicPassage connectedToTownRoad
    ownerAndDepartmentAgree : Bool) : Prop :=
  openWithinDevelopment = true ∧ publicPassage = true ∧ connectedToTownRoad = true ∧
    ownerAndDepartmentAgree = true

theorem noAgreementPrecludesTransfer (openWithinDevelopment publicPassage
    connectedToTownRoad : Bool) :
    ¬ mayTransferOpenSite openWithinDevelopment publicPassage connectedToTownRoad false := by
  simp [mayTransferOpenSite]

example : mayTransferOpenSite true true true true := by
  unfold mayTransferOpenSite
  decide

example : ¬ mayTransferOpenSite true true false true := by
  unfold mayTransferOpenSite
  decide
```

</details>

### [温州市教育设施规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709)

索引公布日 2024-12-09，施行日 2025-01-01。

> 第二十四条　在教育设施或其规划用地周边选址建设的其他建设项目，可能影响教育设施正常使用的，自然资源和规划主管部门在核发建设项目用地预审与选址意见书或者确定规划条件前，应当及时征求教育设施使用单位、相关教育主管部门的意见。
> 前款规定的建设项目确将影响教育设施正常使用的，建设单位应当与教育设施使用单位、教育主管部门先行协商解决。涉及教育设施改建的，按照不低于原建设标准组织实施。

[第 24 条 · 教育设施周边项目的征求意见程序 · 查看 Lean 形式化](温州市教育设施规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育设施周边项目的征求意见程序。周边其他建设项目可能影响教育设施正常使用的，应在核发用地预审与选址意见书或确定规划条件前征求两个单位的意见。 -/
def consultationCompliant (nearby mayAffect consultedUserBefore consultedAuthorityBefore : Bool) : Bool :=
  !(nearby && mayAffect) || (consultedUserBefore && consultedAuthorityBefore)

theorem consultation_requires_education_authority (consultedUserBefore : Bool) :
    consultationCompliant true true consultedUserBefore false = false := by
  cases consultedUserBefore <;> decide

example : consultationCompliant true true true true = true := by decide
example : consultationCompliant true true true false = false := by decide
example : consultationCompliant true false false false = true := by decide
```

</details>

> 第二十五条　除按照规定停止办学的外，教育设施确需依法拆除或者调整为其他用途的，应当先行采取整体搬迁、临时过渡、就近分流等方式妥善安置学生，并保障正常的教学秩序。

[第 25 条 · 依法拆除教育设施或者改变用途前的学生安置 · 查看 Lean 形式化](温州市教育设施规划建设管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法拆除教育设施或者改变用途前的学生安置。确需依法拆除或改变用途时，除按规定停止办学外，应先妥善安置学生并保障正常教学秩序。 -/
def relocationCompliant (dismantle repurpose lawfullyNecessary ceasedUnderRules
    priorPlacement teachingContinuity : Bool) : Bool :=
  !((dismantle || repurpose) && lawfullyNecessary && !ceasedUnderRules) ||
    (priorPlacement && teachingContinuity)

theorem relocation_requires_teaching_continuity (dismantle repurpose : Bool)
    (changeRequested : (dismantle || repurpose) = true) :
    relocationCompliant dismantle repurpose true false true false = false := by
  simp [relocationCompliant, changeRequested]

example : relocationCompliant true false true false true true = true := by decide
example : relocationCompliant false true true false true false = false := by decide
example : relocationCompliant true false true true false false = true := by decide
```

</details>

### [温州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b)

索引公布日 2018-12-13，施行日 2019-01-01。

> 第八条　鼓励和支持公民无偿献血和捐献造血干细胞、遗体、人体器官（组织）。

[第 8 条 · 公民捐献倡导 · 查看 Lean 形式化](温州市文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民捐献倡导。条文鼓励和支持公民无偿献血以及捐献造血干细胞、遗体、人体器官和组织。 -/
inductive DonationAct where
  | blood (unpaid : Bool)
  | hematopoieticStemCells | body | organ | humanTissue

def donationEncouragedAndSupported (citizen : Bool) (act : DonationAct) : Bool :=
  citizen && match act with
    | .blood unpaid => unpaid
    | .hematopoieticStemCells | .body | .organ | .humanTissue => true

theorem unpaidBloodDonationSupported :
    donationEncouragedAndSupported true (.blood true) = true := rfl

example : donationEncouragedAndSupported true .humanTissue = true := rfl
example : donationEncouragedAndSupported true (.blood false) = false := rfl
```

</details>

> 第十六条　市人民政府根据文明行为促进工作的实际，可以将其他违法行为列为重点治理的不文明行为，报市人民代表大会常务委员会备案后，适用本条例第二十六条的规定。

[第 16 条 · 第十六条适用第二十六条的程序条件 · 查看 Lean 形式化](温州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条适用第二十六条的程序条件。市人民政府将其他违法行为列为重点治理的不文明行为并向市人大常委会备案后，方按本条衔接第二十六条 -/
def article26Referral (otherUnlawful listedByCityGovernment filedWithCityStandingCommittee : Bool) : Bool :=
  otherUnlawful && listedByCityGovernment && filedWithCityStandingCommittee

theorem keyGovernanceReferral (unlawful listed filed : Bool) :
    article26Referral unlawful listed filed = true ↔
      unlawful = true ∧ listed = true ∧ filed = true := by
  cases unlawful <;> cases listed <;> cases filed <;> decide

example : article26Referral true true true = true := by decide
example : article26Referral true true false = false := by decide
example : article26Referral false true true = false := by decide
```

</details>

> 第二十六条　违反本条例第三章规定的不文明行为，法律、法规已经有法律责任规定的，可以按照法律、法规的规定从重处罚。

[第 26 条 · 第二十六条从重处罚的适用条件 · 查看 Lean 形式化](温州市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条从重处罚的适用条件。第三章规定的不文明行为须已有法律或法规规定法律责任，才可以依其规定从重处罚 -/
def article26Aggravation (chapterThreeViolation liabilityInLaw liabilityInRegulation : Bool) : Bool :=
  chapterThreeViolation && (liabilityInLaw || liabilityInRegulation)

theorem aggravationEligibility (violation law regulation : Bool) :
    article26Aggravation violation law regulation = true ↔
      violation = true ∧ (law = true ∨ regulation = true) := by
  cases violation <;> cases law <;> cases regulation <;> decide

example : article26Aggravation true false true = true := by decide
example : article26Aggravation true false false = false := by decide
example : article26Aggravation false true true = false := by decide
```

</details>

### [温州市楠溪江保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十三条　楠溪江保护范围内饮用水水源保护区内，依法禁止设置排污口。
> 除前款规定区域外，楠溪江保护范围内依据《浙江省水功能区、水环境功能区划分方案》规定目标水质为Ⅰ、Ⅱ类的水域，禁止新设排污口；法律、行政法规另有规定的除外。

[第 13 条 · 排污口设置 · 查看 Lean 形式化](温州市楠溪江保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污口设置。保护范围内饮用水水源保护区依法禁止设置排污口。其他区域中目标水质为Ⅰ、Ⅱ类的水域适用新设禁令，但法律、行政法规另有规定的除外。 -/
inductive TargetWaterClass where
  | classI | classII | other
  deriving DecidableEq

def art13OutletProhibited
    (inProtectedArea drinkingWaterZone newlySet statutoryException : Bool)
    (target : TargetWaterClass) : Prop :=
  inProtectedArea = true ∧
    (drinkingWaterZone = true ∨
      (newlySet = true ∧
        (target = .classI ∨ target = .classII) ∧ statutoryException = false))

theorem art13_new_outlet_other_zone (target : TargetWaterClass) (exception : Bool) :
    art13OutletProhibited true false true exception target ↔
      (target = .classI ∨ target = .classII) ∧ exception = false := by
  simp [art13OutletProhibited]

example : art13OutletProhibited true false true false .classII := by
  unfold art13OutletProhibited
  decide

example : ¬ art13OutletProhibited true false true true .classI := by
  unfold art13OutletProhibited
  decide
```

</details>

> 第二十一条　楠溪江保护范围内实施垃圾分类管理，推行生活垃圾减量化、资源化、无害化。
> 永嘉县人民政府应当建立和完善楠溪江清理保洁机制，及时清理河道、滩林的建筑垃圾、生活垃圾或者其他废弃物。

[第 21 条 · 河道和滩林的废弃物清理 · 查看 Lean 形式化](温州市楠溪江保护管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道和滩林的废弃物清理。永嘉县人民政府应通过楠溪江清理保洁机制及时清理河道、滩林内的建筑垃圾、生活垃圾及其他废弃物。 -/
inductive CleanupLocation where
  | riverChannel | floodplainWoodland | elsewhere
  deriving DecidableEq

inductive CleanupMaterial where
  | constructionWaste | householdWaste | otherWaste | nonWaste
  deriving DecidableEq

def art21RequiresTimelyCleanup (inProtectedArea : Bool)
    (location : CleanupLocation) (material : CleanupMaterial) : Prop :=
  inProtectedArea = true ∧
    (location = .riverChannel ∨ location = .floodplainWoodland) ∧
    (material = .constructionWaste ∨ material = .householdWaste ∨ material = .otherWaste)

theorem art21_other_waste_on_floodplain {inProtectedArea : Bool}
    (protectedArea : inProtectedArea = true) :
    art21RequiresTimelyCleanup inProtectedArea .floodplainWoodland .otherWaste := by
  exact ⟨protectedArea, Or.inr rfl, Or.inr (Or.inr rfl)⟩

example : art21RequiresTimelyCleanup true .riverChannel .constructionWaste := by
  unfold art21RequiresTimelyCleanup
  decide

example : ¬ art21RequiresTimelyCleanup true .elsewhere .householdWaste := by
  unfold art21RequiresTimelyCleanup
  decide
```

</details>

### [温州市民营企业科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb)

索引公布日 2024-04-07，施行日 2024-05-01。

> 第八条　市、县（市、区）人民政府支持民营企业参与瓯江实验室等国家、省、市实验室体系建设，聚焦重点产业领域开展应用基础研究和关键核心技术攻关，增强重点产业创新策源能力，推动科技成果的应用示范、成果转化和产业化。

[第 8 条 · 政府创新支持 · 查看 Lean 形式化](温州市民营企业科技创新促进条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府创新支持。市县两级政府支持民企参与国家、省、市实验室体系建设，聚焦重点产业研究攻关、增强创新策源，推动应用示范、成果转化和产业化。 -/
def privateBusinessInnovationSupport (municipalAndCountyGovernments laboratorySystemParticipation keyIndustryAppliedBasicResearch keyTechnologyResearch innovationCapacity applicationDemonstration technologyTransfer industrialization : Bool) : Bool :=
  municipalAndCountyGovernments && laboratorySystemParticipation && keyIndustryAppliedBasicResearch && keyTechnologyResearch && innovationCapacity && applicationDemonstration && technologyTransfer && industrialization

theorem privateBusinessInnovationSupportIff (municipalAndCountyGovernments laboratorySystemParticipation keyIndustryAppliedBasicResearch keyTechnologyResearch innovationCapacity applicationDemonstration technologyTransfer industrialization : Bool) :
    privateBusinessInnovationSupport municipalAndCountyGovernments laboratorySystemParticipation keyIndustryAppliedBasicResearch keyTechnologyResearch innovationCapacity applicationDemonstration technologyTransfer industrialization = true ↔ municipalAndCountyGovernments = true ∧ laboratorySystemParticipation = true ∧ keyIndustryAppliedBasicResearch = true ∧ keyTechnologyResearch = true ∧ innovationCapacity = true ∧ applicationDemonstration = true ∧ technologyTransfer = true ∧ industrialization = true := by
  simp [privateBusinessInnovationSupport, Bool.and_eq_true, and_assoc]

example : privateBusinessInnovationSupport true true true true true true true true = true := by decide
example : privateBusinessInnovationSupport false true true true true true true true = false := by decide
example : privateBusinessInnovationSupport true false true true true true true true = false := by decide
example : privateBusinessInnovationSupport true true false true true true true true = false := by decide
example : privateBusinessInnovationSupport true true true false true true true true = false := by decide
example : privateBusinessInnovationSupport true true true true false true true true = false := by decide
example : privateBusinessInnovationSupport true true true true true false true true = false := by decide
example : privateBusinessInnovationSupport true true true true true true false true = false := by decide
example : privateBusinessInnovationSupport true true true true true true true false = false := by decide
```

</details>

> 第十二条　市、县（市、区）人民政府应当根据经济社会发展和民营企业科技创新实际需要，定期发布科技创新人才需求，支持民营企业通过市场化机制优先招引下列科技创新人才：
> （一）对本市产业发展具有引领、驱动、支撑作用的领军人才、专家、工程师和高技能人才；
> （二）科技金融、科技中介、知识产权运营和保护等科技创新高端服务业领域的人才；
> （三）其他能够开创重大产业项目、延伸产业链或者掌握关键核心技术的科技创新人才。

[第 12 条 · 优先招引的第三类人才 · 查看 Lean 形式化](温州市民营企业科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优先招引的第三类人才。按重大产业项目、延伸产业链、关键核心技术三种能力择一建模 -/
def thirdTalentCategory (majorProject extendsChain coreTechnology : Bool) : Bool :=
  majorProject || extendsChain || coreTechnology

theorem coreTechnologyQualifies :
    thirdTalentCategory false false true = true := by decide

example : thirdTalentCategory true false false = true := by decide
example : thirdTalentCategory false false false = false := by decide
```

</details>

> 第十五条　鼓励科学技术研究开发机构（以下简称研究开发机构）、高等学校通过以下方式创新校地合作、校企合作模式，推进产教融合、科教融汇，提升服务经济社会发展质效：
> （一）结合本市产业发展需要，优化学科、专业以及课程设置，培养符合民营企业需要的科技创新人才；
> （二）以学科优势为基础，征集产业行业共性技术难题，联合民营企业等开展应用基础研究和关键核心技术攻关；
> （三）与民营企业围绕重点产业紧缺人才合作办学或者共建实习实训基地，联合培养具有实践经验的专业技术人才和高技能人才；
> （四）发挥学科优势建立产业创新机制，通过招引、孵化等方式，推动全产业链培育。

[第 15 条 · 第三项合作培养途径 · 查看 Lean 形式化](温州市民营企业科技创新促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项合作培养途径。以重点产业紧缺人才需求为前提，联合培养具备实践经验的人才，并采用合作办学或共建实训基地 -/
def practicalTrainingRoute
    (shortageTalent jointPracticalTraining jointSchool sharedTrainingBase : Bool) : Bool :=
  shortageTalent && jointPracticalTraining && (jointSchool || sharedTrainingBase)

theorem jointPracticalTrainingRequired (shortage jointSchool sharedBase : Bool) :
    practicalTrainingRoute shortage false jointSchool sharedBase = false := by
  cases shortage <;> rfl

example : practicalTrainingRoute true true false true = true := by decide
example : practicalTrainingRoute true true false false = false := by decide
```

</details>

### [温州市气候资源保护和利用条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba)

索引公布日 2021-04-07，施行日 2021-08-01。

> 第十六条　在开发区（园区）和其他有条件的区域推行区域气候可行性论证，由市人民政府组织对该区域内的气候可行性论证开展区域评估，区域内符合条件的建设项目可以不再单独组织气候可行性论证。

[第 16 条 · 区域内建设项目免于单独论证 · 查看 Lean 形式化](温州市气候资源保护和利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域内建设项目免于单独论证。在已开展气候可行性区域评估的范围内，符合条件的建设项目可免于单独组织论证 -/
def mayOmitSeparateAssessment (inAssessedArea qualifies : Bool) : Bool :=
  inAssessedArea && qualifies

theorem ineligibleProjectCannotUseRegionalAssessment (inAssessedArea : Bool) :
    mayOmitSeparateAssessment inAssessedArea false = false := by
  cases inAssessedArea <;> rfl

example : mayOmitSeparateAssessment true true = true := rfl
example : mayOmitSeparateAssessment false true = false := rfl
```

</details>

> 第十八条　市、县（市、区）气象主管机构会同文化旅游、自然资源和规划等部门发布气候旅游指引、气候康养指数等信息。
> 市、县（市、区）文化旅游主管部门应当综合利用气候资源调查成果，鼓励、引导有关经营主体合理利用天气景观、气候环境、人文气象等资源，发展特色旅游产业。

[第 18 条 · 第一款气候旅游信息的联合发布 · 查看 Lean 形式化](温州市气候资源保护和利用条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款气候旅游信息的联合发布。将市、县（市、区）两级及条文列明的协作部门纳入发布方式核对 -/
inductive PublicationLevel where
  | city
  | countyLevel
  | other

def usesStatedPublicationProcess (level : PublicationLevel)
    (ledByMeteorologicalAuthority withTourism withPlanning : Bool) : Bool :=
  match level with
  | .city | .countyLevel => ledByMeteorologicalAuthority && withTourism && withPlanning
  | .other => false

theorem publicationNeedsPlanningCollaboration (level : PublicationLevel)
    (ledByMeteorologicalAuthority withTourism : Bool) :
    usesStatedPublicationProcess level ledByMeteorologicalAuthority withTourism false = false := by
  cases level <;> cases ledByMeteorologicalAuthority <;> cases withTourism <;> rfl

example : usesStatedPublicationProcess .countyLevel true true true = true := rfl
example : usesStatedPublicationProcess .city true false true = false := rfl
example : usesStatedPublicationProcess .other true true true = false := rfl
```

</details>

### [温州市永嘉昆曲保护条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564)

索引公布日 2024-06-04，施行日 2024-07-01。

> 第三条　下列具有历史、文学、艺术价值的永嘉昆曲资源，应当依法予以保护：
> （一）永嘉昆曲传统表演艺术；
> （二）永嘉昆曲代表性剧目、剧本、音乐、声腔、曲谱；
> （三）永嘉昆曲脸谱、盔头、服饰、化妆、布景、道具、乐器等艺术样式和制作技艺；
> （四）永嘉昆曲相关历史档案、文献资料、音像资料以及文化空间；
> （五）其他需要保护的永嘉昆曲相关资源。

[第 3 条 · 应保护资源的识别 · 查看 Lean 形式化](温州市永嘉昆曲保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应保护资源的识别。永嘉昆曲资源具有历史、文学、艺术价值并属于列举类别或兜底类别时，纳入依法保护范围 -/
structure KunquResource where
  hasSpecifiedValue : Bool
  traditionalPerformance : Bool
  representativeWorksOrMusic : Bool
  artisticFormsOrCrafts : Bool
  recordsOrCulturalSpaces : Bool
  otherKunquResourceNeedingProtection : Bool

def protectedResource (r : KunquResource) : Bool :=
  r.hasSpecifiedValue &&
    (r.traditionalPerformance || r.representativeWorksOrMusic ||
     r.artisticFormsOrCrafts || r.recordsOrCulturalSpaces ||
     r.otherKunquResourceNeedingProtection)

theorem listedValuableResourceProtected (r : KunquResource)
    (value : r.hasSpecifiedValue = true) (archive : r.recordsOrCulturalSpaces = true) :
    protectedResource r = true := by
  simp [protectedResource, value, archive]

example : protectedResource ⟨true, false, false, false, false, true⟩ = true := by decide
example : protectedResource ⟨false, true, false, false, false, false⟩ = false := by decide
```

</details>

> 第十七条　市、县（市、区）人民政府应当将永嘉昆曲演出纳入基本公共文化服务，可以通过政府购买服务、政府补贴等方式支持永嘉昆曲演出团体面向村居（社区）群众开展惠民演出和相关公益性活动。

[第 17 条 · 村居惠民演出支持 · 查看 Lean 形式化](温州市永嘉昆曲保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居惠民演出支持。市、县（市、区）政府可以通过购买服务、补贴等方式支持永嘉昆曲演出团体为村居群众开展惠民演出或相关公益活动 -/
inductive SupportMethod where
  | procurement | subsidy | otherPermitted
  deriving DecidableEq

def withinSupportScope (isMunicipalOrCountyGovernment isKunquTroupe
    servesVillageOrCommunity publicBenefitPerformance relatedPublicActivity : Bool)
    (_method : SupportMethod) : Bool :=
  isMunicipalOrCountyGovernment && isKunquTroupe && servesVillageOrCommunity &&
    (publicBenefitPerformance || relatedPublicActivity)

theorem supportBySubsidyWithinScope (performance relatedActivity : Bool)
    (eligible : (performance || relatedActivity) = true) :
    withinSupportScope true true true performance relatedActivity .subsidy = true := by
  simpa only [withinSupportScope, Bool.true_and] using eligible

example : withinSupportScope true true true false true .procurement = true := by decide
example : withinSupportScope true true false true false .subsidy = false := by decide
```

</details>

### [温州市泰顺廊桥保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331)

索引公布日 2021-04-07，施行日 2021-08-01。

> 第七条　泰顺县人民政府应当将泰顺廊桥保护所需经费列入本级财政预算，用于下列事项：
> （一）编制泰顺廊桥相关保护规划；
> （二）保养、修缮泰顺廊桥；
> （三）整治泰顺廊桥周边环境；
> （四）申报世界文化遗产；
> （五）继承、弘扬泰顺廊桥传统民俗文化；
> （六）传承、传播木拱桥传统营造技艺；
> （七）其他保护项目。

[第 7 条 · 财政预算所列经费的用途 · 查看 Lean 形式化](温州市泰顺廊桥保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算所列经费的用途。第六项单列传统营造技艺传承传播，第七项仅涵盖其他保护项目 -/
inductive BridgeBudgetUse where
  | planning | maintenance | surroundings | heritageNomination
  | folkTraditions | traditionalCraft
  | other (protectsBridge : Bool)

def listedBudgetUse : BridgeBudgetUse → Bool
  | .other protectsBridge => protectsBridge
  | _ => true

theorem otherBudgetUseRequiresProtection (protectsBridge : Bool) :
    listedBudgetUse (.other protectsBridge) = true ↔ protectsBridge = true := Iff.rfl

example : listedBudgetUse .traditionalCraft = true := by decide
example : listedBudgetUse (.other false) = false := by decide
```

</details>

> 第十九条　泰顺县人民政府应当采取下列措施，推动传承、传播木拱桥传统营造技艺：
> （一）建设传承基地、体验基地；
> （二）支持木拱桥传统营造技艺代表性项目传承人开展木拱桥营造实践活动，开展授徒、传艺、交流等后继人才培养活动；
> （三）鼓励发掘、记录、整理、展示木拱桥传统营造技艺及其实物，出版相关书籍和音像资料；
> （四）传承、传播木拱桥传统营造技艺的其他措施。

[第 19 条 · 传统营造技艺传承传播措施第一项 · 查看 Lean 形式化](温州市泰顺廊桥保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统营造技艺传承传播措施第一项。县政府建设传承和体验两类基地 -/
def baseMeasuresTaken (heritageBase experienceBase : Bool) : Bool :=
  heritageBase && experienceBase

theorem heritageBaseAloneInsufficient (experienceBase : Bool) :
    baseMeasuresTaken true experienceBase = true ↔ experienceBase = true := by
  cases experienceBase <;> decide

example : baseMeasuresTaken true true = true := by decide
example : baseMeasuresTaken true false = false := by decide
```

</details>

### [温州市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f)

索引公布日 2026-04-08，施行日 2026-04-08。

> 第十二条　业主人数按照建筑物专有部分的数量计算，一个专有部分按一人计算。建设单位尚未出售和虽已出售但尚未交付的部分，按一人计算；同一业主拥有一个以上专有部分的，按一人计算。
> 专有部分面积，以不动产登记簿记载为准；尚未进行不动产登记的，按测绘机构的实测面积计算；尚未进行实测的，按商品房买卖合同或者房屋征收补偿协议记载的面积计算。

[第 12 条 · 第二款专有部分面积 · 查看 Lean 形式化](温州市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款专有部分面积。依次采用登记簿面积、实测面积、合同或补偿协议记载面积 -/
def exclusiveArea (registered measured contractual : Option Nat) : Option Nat :=
  registered.orElse (fun _ => measured.orElse (fun _ => contractual))

theorem registeredAreaTakesPrecedence (area : Nat) (measured contractual : Option Nat) :
    exclusiveArea (some area) measured contractual = some area := rfl

example : exclusiveArea none (some 85) (some 90) = some 85 := rfl
example : exclusiveArea none none (some 90) ≠ some 85 := by decide
```

</details>

> 第二十四条　业主大会可以决定设立业主委员会候补成员，候补成员人数不得超过业主委员会成员总人数的二分之一。候补成员职务终止规则与业主委员会成员相同。候补成员可以列席业主委员会会议，但是没有表决权。
> 业主委员会任期内成员空缺的，由候补成员按照得票多少依次递补，并由业主委员会予以公示。

[第 24 条 · 第一款候补成员名额 · 查看 Lean 形式化](温州市物业管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款候补成员名额。候补成员人数不得超过业主委员会成员总人数的一半 -/
def alternateCountWithinLimit (members alternates : Nat) : Prop :=
  2 * alternates ≤ members

theorem oddCommitteeRejectsRoundedUpAlternates (half : Nat) :
    ¬ alternateCountWithinLimit (2 * half + 1) (half + 1) := by
  unfold alternateCountWithinLimit
  omega

example : alternateCountWithinLimit 7 3 := by
  unfold alternateCountWithinLimit
  decide
example : ¬ alternateCountWithinLimit 7 4 := by
  unfold alternateCountWithinLimit
  decide
```

</details>

### [温州市瓯柑保护发展条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32)

索引公布日 2025-12-02，施行日 2026-06-01。

> 第十条　本市对核心保护区、重点保护区实行长期保护，保持瓯柑种植规模和种植条件稳定。瓯柑种植生产所需要的设施用地，必须控制在规定范围内。
> 核心保护区内，除国家重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目等需要外，不得改变瓯柑种植功能。
> 重点保护区内，除市级以上重点建设项目需要外，不得改变瓯柑种植功能。

[第 10 条 · 保护区种植功能变更 · 查看 Lean 形式化](温州市瓯柑保护发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区种植功能变更。按保护区类型核对项目例外；核心区的其他适格项目以已确认的事实输入 -/
def changeException : Bool → Bool → Bool → Bool
  | true, coreException, _ => coreException
  | false, _, municipalKeyProject => municipalKeyProject

theorem keyZoneAcceptsMunicipalProject (coreException : Bool) :
    changeException false coreException true = true := rfl

example : changeException true true false = true := rfl
example : changeException true false true = false := rfl
```

</details>

> 第十一条　因本条例第十条规定的项目情形改变核心保护区、重点保护区瓯柑种植功能的，自然资源和规划主管部门应当将经批准减少的瓯柑种植面积和具体位置书面告知同级农业农村主管部门。
> 因前款规定的情形导致核心保护区、重点保护区瓯柑种植面积减少的，市、相关县（市、区）人民政府应当按照面积不减、种植条件不降的要求及时补足。

[第 11 条 · 批准减少种植面积后的告知与补足 · 查看 Lean 形式化](温州市瓯柑保护发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准减少种植面积后的告知与补足。仅核对因面积减少而触发的及时补足要求；种植条件以是否降低的事实输入 -/
def replacementMeetsRequirements (lost replaced : Nat)
    (conditionsMaintained timely : Bool) : Prop :=
  lost ≤ replaced ∧ conditionsMaintained = true ∧ timely = true

theorem insufficientReplacementFails (lost replaced : Nat)
    (conditionsMaintained timely : Bool) (shortfall : replaced < lost) :
    ¬ replacementMeetsRequirements lost replaced conditionsMaintained timely :=
  fun meets => Nat.not_le_of_lt shortfall meets.1

example : replacementMeetsRequirements 5 5 true true := by
  unfold replacementMeetsRequirements
  decide

example : ¬ replacementMeetsRequirements 5 6 false true := by
  unfold replacementMeetsRequirements
  decide
```

</details>

### [温州市生态环境服务机构管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十条　生态环境服务机构提供污染防治设施和生态环境监测设施运营维护服务，应当保证设施正常运行，做好运行日志、维护检修台账和监测数据记录。

[第 10 条 · 运营维护服务 · 查看 Lean 形式化](温州市生态环境服务机构管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运营维护服务。运行正常并具备运行日志、维护检修台账及监测数据记录。 -/
def maintenanceComplete (normal operationLog repairRegister monitoringData : Bool) : Bool :=
  normal && operationLog && repairRegister && monitoringData

theorem maintenanceIncludesRegisterAndData
    (normal operationLog repairRegister monitoringData : Bool)
    (h : maintenanceComplete normal operationLog repairRegister monitoringData = true) :
    repairRegister = true ∧ monitoringData = true := by
  simp only [maintenanceComplete, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : maintenanceComplete true true true true = true := by decide
example : maintenanceComplete true true false true = false := by decide
```

</details>

> 第十四条　生态环境服务机构接受本市各级人民政府及其有关部门委托承担生态环境影响评价技术评估、监督性监测或者其他监管任务，与管理对象存在利害关系，可能影响客观公正、损害公共利益的，应当回避。

[第 14 条 · 受托监管任务的回避 · 查看 Lean 形式化](温州市生态环境服务机构管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受托监管任务的回避。本市政府或有关部门委托的监管任务中，存在利害关系并可能影响客观公正、损害公共利益时回避。 -/
inductive CommissionedTask where
  | impactAssessment | supervisoryMonitoring | otherRegulatoryTask | unrelated

def isRegulatoryTask : CommissionedTask → Bool
  | .impactAssessment | .supervisoryMonitoring | .otherRegulatoryTask => true
  | .unrelated => false

def recusalRequired (task : CommissionedTask)
    (localCommission interest impartialityRisk publicInterestRisk : Bool) : Bool :=
  isRegulatoryTask task && localCommission && interest && impartialityRisk && publicInterestRisk

theorem recusalFailsWithoutEitherRisk (task : CommissionedTask)
    (localCommission interest impartialityRisk publicInterestRisk : Bool)
    (h : impartialityRisk = false ∨ publicInterestRisk = false) :
    recusalRequired task localCommission interest impartialityRisk publicInterestRisk = false := by
  rcases h with h | h <;> simp [recusalRequired, h]

example : recusalRequired .supervisoryMonitoring true true true true = true := by decide
example : recusalRequired .impactAssessment true false true true = false := by decide
```

</details>

### [温州市电梯安全条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28)

索引公布日 2018-04-09，施行日 2018-05-01。

> 第九条　电梯使用管理单位是电梯使用安全管理的责任主体。
> 电梯所有权人为电梯使用管理单位；所有权人委托其他单位管理的，受委托的单位为电梯使用管理单位；所有权人出租、出借配有电梯的场所，对使用管理单位有约定的，按照约定确定。

[第 9 条 · 使用管理单位的确定 · 查看 Lean 形式化](温州市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用管理单位的确定。出租或出借场所有管理约定时依约定确定，否则依次考虑受托单位和所有权人 -/
def elevatorManagingUnit {Unit : Type} (owner : Unit) (delegate agreement : Option Unit)
    (leasedOrLent : Bool) : Unit :=
  let fallback := delegate.getD owner
  if leasedOrLent then agreement.getD fallback else fallback

theorem premisesAgreementControls {Unit : Type} (owner appointed : Unit)
    (delegate : Option Unit) :
    elevatorManagingUnit owner delegate (some appointed) true = appointed := rfl

example : elevatorManagingUnit 1 (some 2) (some 3) true = 3 := rfl
example : elevatorManagingUnit 1 (some 2) (some 3) false ≠ 3 := by decide
example : elevatorManagingUnit 1 (none : Option Nat) none true = 1 := rfl
```

</details>

> 第十五条　除法律、行政法规、省的地方性法规另有规定或者当事人另有约定外，电梯所有权人应当承担电梯修理、改造、更新、维护保养的相关费用。

[第 15 条 · 相关费用的默认负担 · 查看 Lean 形式化](温州市电梯安全条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关费用的默认负担。对修理、改造、更新、维护保养费用，任一法定或约定例外排除本条的默认负担 -/
inductive ElevatorExpense where
  | repair | alteration | renewal | maintenance

def ownerDefaultExpense (expense : ElevatorExpense)
    (law administrativeRegulation provincialRegulation agreement : Bool) : Bool :=
  match expense with
  | .repair | .alteration | .renewal | .maintenance =>
    !(law || administrativeRegulation || provincialRegulation || agreement)

theorem defaultCostsCoverListedWork (expense : ElevatorExpense) :
    ownerDefaultExpense expense false false false false = true := by
  cases expense <;> rfl

example : ownerDefaultExpense .maintenance false false false false = true := rfl
example : ownerDefaultExpense .renewal false false true false = false := rfl
example : ownerDefaultExpense .repair false false false true = false := rfl
```

</details>

### [温州市荣誉市民条例](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc)

索引公布日 2020-08-07，施行日 2020-10-01。

> 第十二条　荣誉市民称号为其获得者终身享有，但依照本条例规定被撤销或者终止的除外。
> 荣誉市民应当珍视并保持荣誉，模范遵守宪法和法律法规，自觉维护荣誉市民称号的声誉。

[第 12 条 · 第一款称号存续 · 查看 Lean 形式化](温州市荣誉市民条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款称号存续。获得称号后终身享有，但依法撤销或终止的除外 -/
def retainsHonor (awarded revoked terminated : Bool) : Bool :=
  awarded && !revoked && !terminated

theorem honorEndsOnRevocationOrTermination (revoked terminated : Bool) :
    retainsHonor true revoked terminated = !(revoked || terminated) := by
  cases revoked <;> cases terminated <;> decide

example : retainsHonor true false false = true := by decide
example : retainsHonor true false true = false := by decide
example : retainsHonor false false false = false := by decide
```

</details>

> 第十四条　对到访本市的外国友好城市行政首长、议会议长以及国际知名人士等需要授予荣誉市民称号的，可以不适用本条例第五条的规定。

[第 14 条 · 第五条程序的适用例外 · 查看 Lean 形式化](温州市荣誉市民条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条程序的适用例外。到访本市且属于条文所列范围、确有授予需要时，可不适用第五条 -/
def mayOmitArticleFive (visiting coveredGuest awardNeeded : Bool) : Bool :=
  visiting && coveredGuest && awardNeeded

theorem visitingCoveredGuestRequiresAwardNeed (awardNeeded : Bool) :
    mayOmitArticleFive true true awardNeeded = awardNeeded := by
  cases awardNeeded <;> decide

example : mayOmitArticleFive true true true = true := by decide
example : mayOmitArticleFive false true true = false := by decide
example : mayOmitArticleFive true true false = false := by decide
```

</details>

### [温州市轨道交通管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7)

索引公布日 2026-06-04，施行日 2026-07-01。

> 第九条　轨道交通建设规划由市人民政府确定的单位组织编制，并按照规定程序报批。
> 编制轨道交通建设规划应当根据轨道交通线网规划和其他相关规划、客流需求、城市发展需要等情况，合理选择轨道交通系统制式、敷设方式，科学确定建设规模、项目时序、资金筹措方案。

[第 9 条 · 第一款 · 查看 Lean 形式化](温州市轨道交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。由市人民政府确定的单位组织编制，并按规定程序报批 -/
def planningProcedureMet (organizerDesignated submittedAsRequired : Bool) : Bool :=
  organizerDesignated && submittedAsRequired

theorem planningProcedureIff (organizerDesignated submittedAsRequired : Bool) :
    planningProcedureMet organizerDesignated submittedAsRequired = true ↔
      organizerDesignated = true ∧ submittedAsRequired = true := by
  cases organizerDesignated <;> cases submittedAsRequired <;> decide

example : planningProcedureMet true true = true := by decide
example : planningProcedureMet true false = false := by decide
```

</details>

> 第四十一条　轨道交通特别保护区内禁止进行建设活动，但是下列建设活动除外：
> （一）交通、市政公用、水利、城市绿化、环卫、人防等公共工程的新建、改建、扩建及相关养护作业，其他已有建（构）筑物的原拆原建工程，以及应急抢修工程；
> （二）轨道交通相关物业建设工程和连通工程；
> （三）高架线路桥下空间保护性利用项目；
> （四）轨道交通线路建设规划批复前已经取得规划许可的建设工程。

[第 41 条 · 首句及第二至第四项 · 查看 Lean 形式化](温州市轨道交通管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句及第二至第四项。特别保护区内的轨道交通相关物业建设工程和连通工程、高架线路桥下空间保护性利用项目及规划批复前已获规划许可的建设工程属于该条列举的例外 -/
def selectedProtectionZoneException
    (inSpecialZone railProperty railConnection protectiveUse previouslyPermitted : Bool) : Bool :=
  inSpecialZone && (railProperty || railConnection || protectiveUse || previouslyPermitted)

theorem selectedProtectionZoneExceptionsIff
    (inSpecialZone railProperty railConnection protectiveUse previouslyPermitted : Bool) :
    selectedProtectionZoneException inSpecialZone railProperty railConnection
        protectiveUse previouslyPermitted = true ↔
      inSpecialZone = true ∧
        (railProperty = true ∨ railConnection = true ∨ protectiveUse = true ∨
          previouslyPermitted = true) := by
  cases inSpecialZone <;> cases railProperty <;> cases railConnection <;>
    cases protectiveUse <;> cases previouslyPermitted <;> decide

example : selectedProtectionZoneException true false false false true = true := by decide
example : selectedProtectionZoneException true false false false false = false := by decide
```

</details>

> 第五十二条　本条例自2026年7月1日起施行。

[第 52 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [温州市销售燃放烟花爆竹管理规定](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9)

索引公布日 2021-10-14，施行日 2021-12-01。

> 第四条　应急管理部门负责烟花爆竹的安全生产监督管理，依法查处非法销售和经营性储存烟花爆竹等行为。
> 公安机关负责烟花爆竹的公共安全管理，依法查处非法燃放和非经营性储存烟花爆竹等行为。

[第 4 条 · 部门职责分工 · 查看 Lean 形式化](温州市销售燃放烟花爆竹管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门职责分工。区分两类非法行为以及经营性与非经营性储存对应的查处机关 -/
inductive EnforcementMatter where
  | illegalSale | illegalSettingOff | storage (commercial : Bool)

inductive EnforcementAuthority where
  | emergencyManagement | publicSecurity
  deriving DecidableEq

def enforcementAuthority : EnforcementMatter → EnforcementAuthority
  | .illegalSale | .storage true => .emergencyManagement
  | .illegalSettingOff | .storage false => .publicSecurity

theorem storageAuthoritiesDiffer (commercial : Bool) :
    enforcementAuthority (.storage commercial) ≠
      enforcementAuthority (.storage (!commercial)) := by
  cases commercial <;> decide

example : enforcementAuthority .illegalSale = .emergencyManagement := by decide
example : enforcementAuthority .illegalSettingOff ≠ .emergencyManagement := by decide
```

</details>

> 第五条　本市下列区域（地点）禁止销售、燃放烟花爆竹：
> （一）鹿城区、龙湾区、瓯海区行政区域；
> （二）洞头区所辖洞头岛、霓屿岛、状元岙岛、大门岛、小门岛，灵昆街道、昆鹏街道；
> （三）乐清市、瑞安市、龙港市城市建成区，永嘉县、文成县、平阳县、泰顺县、苍南县人民政府所在地镇（街道）建成区，具体范围由相关县（市）人民政府确定并向社会公布；
> （四）市、县（市、区）人民政府确定并公布的其他区域（地点）。
> 因重大传统节日、重要民俗活动、重大公共活动需要在本条第一款所列区域（地点）内销售、燃放烟花爆竹的，市、县（市、区）人民政府可以确定销售、燃放的具体情形、时间、区域（地点）以及烟花爆竹的产品类别、产品级别、规格和数量，并向社会公布。

[第 5 条 · 第一款第三项的行政公布 · 查看 Lean 形式化](温州市销售燃放烟花爆竹管理规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第三项的行政公布。相关县或县级市人民政府应确定具体范围，并向社会公布 -/
def boundaryPublicationComplete (boundaryDetermined publiclyAnnounced : Bool) : Bool :=
  boundaryDetermined && publiclyAnnounced

theorem boundaryPublicationRequiresBoth (boundaryDetermined publiclyAnnounced : Bool) :
    boundaryPublicationComplete boundaryDetermined publiclyAnnounced = true ↔
      boundaryDetermined = true ∧ publiclyAnnounced = true := by
  cases boundaryDetermined <;> cases publiclyAnnounced <;> decide

example : boundaryPublicationComplete true true = true := by decide
example : boundaryPublicationComplete true false = false := by decide
```

</details>

> 第六条　任何单位和个人不得在禁止销售、燃放烟花爆竹区域（地点）储存烟花爆竹制品，但是根据本规定第五条第二款销售、燃放而临时储存的除外。
> 在允许燃放烟花爆竹区域（地点），除烟花爆竹经营者和大型焰火燃放活动的组织者外，任何单位和个人储存烟花爆竹制品不得超过三十千克。
> 在允许销售烟花爆竹地点从事烟花爆竹零售的经营者储存烟花爆竹制品不得超过许可证载明的限制量。

[第 6 条 · 零售经营者许可证限制 · 查看 Lean 形式化](温州市销售燃放烟花爆竹管理规定.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售经营者许可证限制。在允许销售地点开展零售的经营者仍受许可证载明的限制量约束。 -/
def licenseStorageLimitApplies (retailer permittedSalesPlace : Bool) : Bool :=
  retailer && permittedSalesPlace

theorem retailerBoundByLicense : licenseStorageLimitApplies true true = true := rfl

example : licenseStorageLimitApplies true false = false := rfl
example : licenseStorageLimitApplies false true = false := rfl
```

</details>

### [温州市青年发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971)

索引公布日 2025-04-07，施行日 2025-05-01。

> 第六条　市级共产主义青年团委员会应当会同市有关部门和单位依托一体化智能化公共数据平台，运用数字化手段创新青年发展工作方式方法和服务应用场景，推进青年发展相关数据归集、共享和利用，为青年及时精准推送政策信息，推动惠青政策兑现及时、政务服务便捷、诉求办理高效，实现多跨协同、综合集成，提高服务青年发展的质量和效率。

[第 6 条 · 数字化青年服务 · 查看 Lean 形式化](温州市青年发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字化青年服务。联合市有关部门和单位，依托指定公共数据平台，推进相关数据归集、共享、利用 -/
def youthDataWork (jointWork publicPlatform collection sharing use : Bool) : Bool :=
  jointWork && publicPlatform && collection && sharing && use

theorem youthDataWorkIncludesSharing (jointWork publicPlatform collection use : Bool) :
    youthDataWork jointWork publicPlatform collection false use = false := by
  cases jointWork <;> cases publicPlatform <;> cases collection <;> cases use <;> rfl

example : youthDataWork true true true true true = true := by decide
example : youthDataWork true false true true true = false := by decide
```

</details>

### [龙港市社区治理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1)

索引公布日 2023-08-18，施行日 2023-09-25。

> 第七条　龙港市人民政府及其有关部门依法履行职责过程中，与公民、法人和其他组织日常生产、生活密切相关或者方便公民、法人和其他组织办事的下列事项，可以通过向社区派驻工作人员、委托社区自治组织或者向社会力量购买服务等方式办理：
> （一）接收行政许可、行政裁决、行政给付等申请材料；
> （二）开展居家养老服务需求等评估，定期巡访有特殊困难的居家老年人，提供居家养老指导服务，做好其他居家养老服务日常事务；
> （三）依法兴办母婴室、婴幼儿照护服务机构、幼儿园，培养和培训保教人员，开展家庭教育指导服务，为未成年人提供专业服务；
> （四）协助落实对个体工商户、中小微企业的分类培育和扶持政策；
> （五）协助落实农民、返乡入乡人员创业创新的扶持政策；
> （六）协助做好安全生产的指导服务和生产安全事故的应急救援工作；
> （七）协助开展消防安全隐患排查；
> （八）协助、配合做好危险房屋治理与应急处置等工作；
> （九）协助做好畜禽养殖污染防治工作；
> （十）收集、运输生活垃圾；
> （十一）宣传普及环境保护、急救、食品药品安全、消防安全和房屋使用安全等知识；
> （十二）其他事项。

[第 7 条 · 第七条第四、五、十项及其办理方式 · 查看 Lean 形式化](龙港市社区治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第四、五、十项及其办理方式。政府部门依法履职时，三项列举事项如密切关联日常生产生活或方便办事，可采用本条列举的社区办理方式 -/
inductive SelectedCommunityMatter where
  | smallBusinessSupport | ruralEntrepreneurSupport | householdWaste | other

inductive CommunityHandlingMethod where
  | postedStaff | communityDelegation | purchasedServices | other

def article7SelectedPermission
    (lawfulDuty closeToDailyLife convenient : Bool)
    (matter : SelectedCommunityMatter) (method : CommunityHandlingMethod) : Bool :=
  let selectedMatter := match matter with
    | .smallBusinessSupport | .ruralEntrepreneurSupport | .householdWaste => true
    | .other => false
  let selectedMethod := match method with
    | .postedStaff | .communityDelegation | .purchasedServices => true
    | .other => false
  lawfulDuty && (closeToDailyLife || convenient) && selectedMatter && selectedMethod

theorem article7_entrepreneurSupportMayBeDelegated :
    article7SelectedPermission true false true .ruralEntrepreneurSupport .communityDelegation =
      true := by decide

example : article7SelectedPermission true true false .householdWaste .purchasedServices =
    true := by decide
example : article7SelectedPermission true false false .smallBusinessSupport .postedStaff =
    false := by decide
```

</details>

> 第八条　龙港市人民政府应当按照国家和省有关规定，拟定下列社区工作事项清单：
> （一）社区自治组织依法承担的工作事项清单；
> （二）社区自治组织依法协助政府工作事项清单；
> （三）龙港市人民政府及其有关部门委托社区自治组织办理的事项清单。
> 前款规定的社区工作事项清单，应当及时向社会公布并动态调整。龙港市人民政府及其部门不得在社区工作事项清单外，将其职责范围内的事项交由社区自治组织承担或者直接给社区自治组织安排工作任务。

[第 8 条 · 第八条第二款清单外安排禁令 · 查看 Lean 形式化](龙港市社区治理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第二款清单外安排禁令。市政府及其部门不得将职责范围内的清单外事项交由社区自治组织承担或直接安排给该组织 -/
inductive CommunityAssignment where
  | transferResponsibility | directTask | other

def article8AssignmentBarred (governmentActor ownResponsibility listed : Bool)
    (assignment : CommunityAssignment) : Bool :=
  let coveredAssignment := match assignment with
    | .transferResponsibility | .directTask => true
    | .other => false
  governmentActor && ownResponsibility && !listed && coveredAssignment

theorem article8_bothUnlistedAssignmentsBarred :
    article8AssignmentBarred true true false .transferResponsibility = true ∧
      article8AssignmentBarred true true false .directTask = true := by decide

example : article8AssignmentBarred true true false .directTask = true := by decide
example : article8AssignmentBarred true true true .directTask = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [温州市“两个健康”先行区建设促进条例](原文/温州市“两个健康”先行区建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 5 条 · 办理程度核对](条文补录2501.lean#L13) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 7 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 8 条 · 并列四项任务](条文补录1101.lean#L13) · [第 9 条 · 并列四项任务](条文补录1101.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 12 条 · 机构身份与可选事项记录](条文补录14801.lean#L28) · [第 13 条 · 并列三项任务](条文补录1101.lean#L39) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 16 条 · 支持事项](条文补录1501.lean#L12) · [第 17 条 · 并列四项任务](条文补录1101.lean#L52) · [第 18 条 · 并列四项任务](条文补录1101.lean#L65) · [第 19 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 20 条 · 开展活动](条文补录1701.lean#L12) · [21](温州市“两个健康”先行区建设促进条例.lean#L11) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 23 条 · 并列行为核对](条文补录2301.lean#L12) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 26 条 · 义务](行为规范001.lean#L16) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 29 条 · 并列两项任务](条文补录1101.lean#L78) · [第 30 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 31 条 · 周期办理](条文补录1201.lean#L13) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 34 条 · 制度建立和完善分项核对](条文补录7201.lean#L41) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 36 条 · 层级履行核对](条文补录4701.lean#L13) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 38 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 40 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 43 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 44 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 45 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [46](温州市“两个健康”先行区建设促进条例.lean#L27) · [第 47 条 · 何时开始施行](条文补录14202.lean#L14) |
| [温州市企业商业秘密保护规定](原文/温州市企业商业秘密保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L30) · [6](温州市企业商业秘密保护规定.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 9 条 · 并列两项任务](条文补录1101.lean#L91) · [10](温州市企业商业秘密保护规定.lean#L27) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [12](温州市企业商业秘密保护规定.lean#L54) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 14 条 · 何时开始施行](条文补录001.lean#L14) |
| [温州市儿童友好城市建设促进条例](原文/温州市儿童友好城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L48) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L37) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L12) · [9](温州市儿童友好城市建设促进条例.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L65) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 12 条 · 并列三项任务](条文补录1101.lean#L104) · [第 13 条 · 并列四项任务](条文补录1101.lean#L117) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 15 条 · 并列三项任务](条文补录1101.lean#L130) · [16](温州市儿童友好城市建设促进条例.lean#L33) · [第 17 条 · 并列两项任务](条文补录1101.lean#L143) · [第 18 条 · 主体许可行为](条文补录901.lean#L12) · [第 19 条 · 并列四项任务](条文补录1101.lean#L156) · [第 20 条 · 组织职责核对](条文补录2801.lean#L26) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 26 条 · 并列五项任务](条文补录1101.lean#L169) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 28 条 · 何时开始施行](条文补录001.lean#L27) |
| [温州市全民健身促进条例](原文/温州市全民健身促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L86) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [7](温州市全民健身促进条例.lean#L11) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 14 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 17 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 18 条 · 会同办理](条文补录1201.lean#L39) · [第 19 条 · 组织开展职责核对](条文补录2801.lean#L39) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 21 条 · 义务](行为规范001.lean#L44) · [第 22 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 23 条 · 义务](行为规范001.lean#L48) · [第 24 条 · 数量下限](条文补录101.lean#L13) · [第 25 条 · 鼓励事项](条文补录1501.lean#L54) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [27](温州市全民健身促进条例.lean#L32) · [第 28 条 · 可选办理方式](条文补录3101.lean#L12) · [第 29 条 · 鼓励事项](条文补录1501.lean#L82) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 31 条 · 主体许可行为](条文补录901.lean#L25) · [第 32 条 · 鼓励事项](条文补录1501.lean#L96) · [第 33 条 · 鼓励事项](条文补录1501.lean#L110) · [第 34 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 35 条 · 鼓励事项](条文补录1501.lean#L124) · [第 36 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 37 条 · 鼓励事项](条文补录1501.lean#L138) · [第 38 条 · 何时开始施行](条文补录001.lean#L40) |
| [温州市全民阅读促进条例](原文/温州市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L102) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [5](温州市全民阅读促进条例.lean#L55) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 10 条 · 制定编制主体](条文补录2201.lean#L12) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 13 条 · 鼓励事项](条文补录1501.lean#L152) · [第 14 条 · 鼓励事项](条文补录1501.lean#L166) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 16 条 · 鼓励事项](条文补录1501.lean#L180) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 18 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 19 条 · 加强工作](条文补录1701.lean#L51) · [第 20 条 · 周期办理](条文补录1201.lean#L52) · [第 21 条 · 主体许可行为](条文补录901.lean#L38) · [第 22 条 · 会同办理](条文补录1201.lean#L65) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 25 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L111) · [27](温州市全民阅读促进条例.lean#L11) · [28](温州市全民阅读促进条例.lean#L29) · [第 29 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 30 条 · 并列行为核对](条文补录2301.lean#L40) · [第 31 条 · 鼓励事项](条文补录1501.lean#L194) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 33 条 · 义务](行为规范001.lean#L55) · [第 34 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 36 条 · 何时开始施行](条文补录001.lean#L53) |
| [温州市养犬管理条例](原文/温州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 分项义务](条文补录301.lean#L118) · [第 7 条 · 分项义务](条文补录301.lean#L136) · [8](温州市养犬管理条例.lean#L58) · [第 9 条 · 职责分工事项](条文补录801.lean#L71) · [第 10 条 · 并列两项任务](条文补录1101.lean#L182) · [第 11 条 · 鼓励事项](条文补录1501.lean#L208) · [第 12 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 13 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 15 条 · 期限余量](数值规则.lean#L11) · [第 16 条 · 分项义务](条文补录301.lean#L156) · [第 17 条 · 分项义务](条文补录301.lean#L176) · [第 18 条 · 日数余量](条文补录001.lean#L66) · [第 19 条 · 分项义务](条文补录301.lean#L198) · [第 20 条 · 分项义务](条文补录301.lean#L220) · [第 21 条 · 可选行为记录](条文补录9901.lean#L12) · [22](温州市养犬管理条例.lean#L11) · [第 23 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [24](温州市养犬管理条例.lean#L82) · [第 25 条 · 及时办理](条文补录1201.lean#L78) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 28 条 · 分项义务](条文补录301.lean#L239) · [第 29 条 · 责任转致核对](条文补录3301.lean#L12) · [第 30 条 · 罚款上限](条文补录101.lean#L27) · [第 31 条 · 罚款区间](条文补录001.lean#L85) · [第 32 条 · 罚款区间](条文补录001.lean#L100) · [第 33 条 · 罚款区间](条文补录001.lean#L113) · [第 34 条 · 罚款区间](条文补录001.lean#L128) · [第 35 条 · 罚款区间](条文补录001.lean#L144) · [36](温州市养犬管理条例.lean#L28) · [第 37 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 38 条 · 何时开始施行](条文补录001.lean#L160) |
| [温州市制定地方性法规条例](原文/温州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 4 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 7 条 · 义务](行为规范001.lean#L62) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L28) · [第 13 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L78) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 20 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 22 条 · 过半数](条文补录101.lean#L38) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 25 条 · 条件义务](条文补录401.lean#L41) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [30](温州市制定地方性法规条例.lean#L11) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 32 条 · 派员职责核对](条文补录2801.lean#L91) · [第 33 条 · 邀请职责核对](条文补录2801.lean#L104) · [第 34 条 · 数量下限](条文补录101.lean#L51) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 37 条 · 条件义务](条文补录401.lean#L54) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 39 条 · 过半数](条文补录101.lean#L64) · [第 40 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 41 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 42 条 · 可选办理方式](条文补录3101.lean#L68) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 44 条 · 明示记载内容核对](条文补录3001.lean#L12) · [45](温州市制定地方性法规条例.lean#L32) · [第 46 条 · 期限余量](数值规则.lean#L26) · [第 47 条 · 清单义务适用](条文补录2001.lean#L13) · [第 48 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 49 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 51 条 · 义务](行为规范001.lean#L66) · [第 52 条 · 条件义务](条文补录401.lean#L67) · [第 53 条 · 主体许可行为](条文补录901.lean#L51) · [第 54 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 55 条 · 过半数](条文补录101.lean#L79) · [第 56 条 · 何时开始施行](条文补录14202.lean#L28) |
| [温州市危险住宅处置规定](原文/温州市危险住宅处置规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168b3cc33008d) | 10 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 4 条 · 日数余量](条文补录001.lean#L173) · [第 5 条 · 期限余量](数值规则.lean#L39) · [第 6 条 · 办理管理主体](条文补录2201.lean#L25) · [第 7 条 · 立即办理](条文补录1201.lean#L91) · [8](温州市危险住宅处置规定.lean#L11) · [第 9 条 · 罚款区间](条文补录001.lean#L191) · [第 10 条 · 何时开始施行](条文补录001.lean#L205) |
| [温州市城市绿化条例](原文/温州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L73) · [第 7 条 · 主体许可行为](条文补录901.lean#L64) · [第 8 条 · 并列义务](条文补录401.lean#L80) · [第 9 条 · 条件义务](条文补录401.lean#L93) · [10](温州市城市绿化条例.lean#L15) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L27) · [第 15 条 · 条件义务](条文补录401.lean#L106) · [第 16 条 · 可选办理方式](条文补录3101.lean#L96) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 18 条 · 条件义务](条文补录401.lean#L119) · [第 19 条 · 禁止](行为规范001.lean#L77) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 21 条 · 条件许可行为](条文补录901.lean#L77) · [第 22 条 · 禁止行为](条文补录001.lean#L218) · [第 23 条 · 责任转致核对](条文补录3301.lean#L26) · [第 24 条 · 罚款区间](条文补录001.lean#L237) · [第 25 条 · 罚款区间](条文补录001.lean#L251) · [第 26 条 · 倍数罚款](条文补录101.lean#L94) · [第 27 条 · 罚款区间](条文补录001.lean#L265) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 29 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 30 条 · 何时开始施行](条文补录001.lean#L278) |
| [温州市家政服务条例](原文/温州市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L278) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 鼓励事项](条文补录1501.lean#L222) · [第 6 条 · 条件义务](条文补录401.lean#L132) · [第 7 条 · 义务](行为规范001.lean#L84) · [第 8 条 · 义务](行为规范001.lean#L88) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [第 10 条 · 分项义务](条文补录301.lean#L295) · [第 11 条 · 列举前两项禁止核对](条文补录6101.lean#L11) · [第 12 条 · 及时办理](条文补录1201.lean#L104) · [第 13 条 · 列举前两项禁止核对](条文补录6101.lean#L28) · [第 14 条 · 列举前两项禁止核对](条文补录6101.lean#L45) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 并列义务](条文补录401.lean#L145) · [第 17 条 · 条件许可行为](条文补录901.lean#L90) · [18](温州市家政服务条例.lean#L11) · [第 19 条 · 逐项权限核对](条文补录4301.lean#L28) · [第 20 条 · 支持事项](条文补录1501.lean#L236) · [第 21 条 · 鼓励事项](条文补录1501.lean#L250) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 23 条 · 鼓励事项](条文补录1501.lean#L264) · [第 24 条 · 责任转致核对](条文补录3301.lean#L40) · [第 25 条 · 罚款上限](条文补录101.lean#L109) · [第 26 条 · 罚款区间](数值规则.lean#L54) · [第 27 条 · 罚款区间](条文补录001.lean#L291) · [第 28 条 · 罚款区间](条文补录001.lean#L304) · [29](温州市家政服务条例.lean#L38) · [第 30 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 31 条 · 何时开始施行](条文补录001.lean#L317) |
| [温州市居家养老服务促进条例](原文/温州市居家养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 5 条 · 分项义务](条文补录301.lean#L341) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 7 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 9 条 · 并列两项任务](条文补录1101.lean#L195) · [第 10 条 · 会同办理](条文补录1201.lean#L117) · [第 11 条 · 规划方案核对](条文补录1401.lean#L13) · [第 12 条 · 条件许可行为](条文补录901.lean#L103) · [第 13 条 · 规定要求核对](条文补录1401.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 义务](行为规范001.lean#L95) · [第 16 条 · 鼓励事项](条文补录1501.lean#L278) · [第 17 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [18](温州市居家养老服务促进条例.lean#L11) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 21 条 · 并列两项任务](条文补录1101.lean#L208) · [第 22 条 · 义务](行为规范001.lean#L99) · [第 23 条 · 鼓励事项](条文补录1501.lean#L292) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 25 条 · 鼓励事项](条文补录1501.lean#L306) · [第 26 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 27 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 28 条 · 并列义务](条文补录401.lean#L171) · [第 29 条 · 义务](行为规范001.lean#L103) · [第 30 条 · 会同分工核对](条文补录4401.lean#L12) · [第 31 条 · 开展活动](条文补录1701.lean#L77) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L103) · [33](温州市居家养老服务促进条例.lean#L27) · [34](温州市居家养老服务促进条例.lean#L53) · [第 35 条 · 鼓励事项](条文补录1501.lean#L320) · [第 36 条 · 义务](行为规范001.lean#L107) · [第 37 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 38 条 · 分句条件义务](条文补录601.lean#L40) · [第 39 条 · 条件义务](条文补录401.lean#L184) · [第 40 条 · 责任转致核对](条文补录3301.lean#L54) · [第 41 条 · 罚款区间](条文补录001.lean#L330) · [第 42 条 · 罚款区间](条文补录001.lean#L343) · [第 43 条 · 罚款区间](数值规则.lean#L67) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 45 条 · 何时开始施行](条文补录001.lean#L356) |
| [温州市市容和环境卫生管理条例](原文/温州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L361) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L114) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 14 条 · 条件义务](条文补录401.lean#L197) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 标准规范核对](条文补录1401.lean#L39) · [第 17 条 · 分句条件义务](条文补录601.lean#L53) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 19 条 · 分项义务](条文补录301.lean#L377) · [第 20 条 · 禁止](行为规范001.lean#L118) · [第 21 条 · 禁止](行为规范001.lean#L122) · [第 22 条 · 禁止行为](条文补录001.lean#L369) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L65) · [24](温州市市容和环境卫生管理条例.lean#L11) · [第 25 条 · 列举情形之一](条文补录301.lean#L399) · [26](温州市市容和环境卫生管理条例.lean#L46) · [第 27 条 · 条件义务](条文补录401.lean#L210) · [第 28 条 · 普遍禁止](条文补录701.lean#L79) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 31 条 · 日数余量](条文补录001.lean#L385) · [第 32 条 · 两项禁止](条文补录601.lean#L66) · [第 33 条 · 鼓励事项](条文补录1501.lean#L334) · [第 34 条 · 禁止行为](条文补录001.lean#L399) · [第 35 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 37 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 41 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 42 条 · 分项义务](条文补录301.lean#L423) · [第 43 条 · 法律法规转致](条文补录1001.lean#L13) · [第 44 条 · 罚款区间](条文补录001.lean#L417) · [第 45 条 · 罚款区间](条文补录001.lean#L431) · [第 46 条 · 罚款区间](条文补录001.lean#L444) · [第 47 条 · 罚款上限](条文补录101.lean#L120) · [第 48 条 · 罚款区间](条文补录001.lean#L457) · [第 49 条 · 罚款区间](条文补录001.lean#L470) · [第 50 条 · 罚款区间](条文补录001.lean#L483) · [第 51 条 · 罚款区间](数值规则.lean#L80) · [第 52 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 53 条 · 何时开始施行](条文补录14202.lean#L45) |
| [温州市市政设施管理条例](原文/温州市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 3 条 · 加强工作](条文补录1701.lean#L103) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 推进职责核对](条文补录2801.lean#L130) · [第 6 条 · 机构身份与应办事项记录](条文补录14801.lean#L46) · [第 7 条 · 并列义务](条文补录401.lean#L223) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 9 条 · 办理程度核对](条文补录2501.lean#L65) · [第 10 条 · 分句条件义务](条文补录601.lean#L79) · [11](温州市市政设施管理条例.lean#L11) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 13 条 · 义务](行为规范001.lean#L129) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 并列三项任务](条文补录1101.lean#L221) · [第 17 条 · 条件义务](条文补录401.lean#L249) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 20 条 · 数量上限](条文补录101.lean#L131) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 22 条 · 分项义务](条文补录301.lean#L442) · [第 23 条 · 义务](行为规范001.lean#L133) · [24](温州市市政设施管理条例.lean#L38) · [第 25 条 · 并列行为核对](条文补录2301.lean#L54) · [第 26 条 · 所据情况和办理记录](条文补录15001.lean#L12) · [第 27 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 29 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 31 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 33 条 · 规定要求核对](条文补录1401.lean#L52) · [第 34 条 · 制定文件](条文补录1601.lean#L116) · [第 35 条 · 条件义务](条文补录401.lean#L275) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 37 条 · 责任转致核对](条文补录3301.lean#L68) · [第 38 条 · 罚款上限](条文补录101.lean#L142) · [第 39 条 · 罚款区间](数值规则.lean#L93) · [第 40 条 · 罚款上限](条文补录101.lean#L156) · [第 41 条 · 罚款上限](条文补录101.lean#L167) · [第 42 条 · 罚款区间](条文补录001.lean#L496) · [第 43 条 · 罚款区间](条文补录001.lean#L509) · [第 44 条 · 可选行为及其限定核对](条文补录7601.lean#L188) · [第 45 条 · 何时开始施行](条文补录14202.lean#L59) |
| [温州市教育设施规划建设管理条例](原文/温州市教育设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L463) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 数量下限](条文补录101.lean#L178) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 7 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 10 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 13 条 · 任一情形](条文补录001.lean#L522) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 15 条 · 义务](行为规范001.lean#L140) · [第 16 条 · 各级职责](条文补录701.lean#L92) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [第 18 条 · 期限余量](数值规则.lean#L106) · [第 19 条 · 义务](行为规范001.lean#L144) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L148) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 23 条 · 并列三项任务](条文补录1101.lean#L234) · [24](温州市教育设施规划建设管理条例.lean#L11) · [25](温州市教育设施规划建设管理条例.lean#L28) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 27 条 · 组织活动](条文补录1701.lean#L116) · [第 28 条 · 任一情形](条文补录001.lean#L541) · [第 29 条 · 何时开始施行](条文补录001.lean#L557) |
| [温州市文明行为促进条例](原文/温州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L480) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 5 条 · 主体权利行使](条文补录901.lean#L116) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [8](温州市文明行为促进条例.lean#L55) · [第 9 条 · 鼓励事项](条文补录1501.lean#L362) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 11 条 · 鼓励事项](条文补录1501.lean#L390) · [第 12 条 · 禁止行为](条文补录001.lean#L570) · [第 13 条 · 禁止行为](条文补录001.lean#L593) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 15 条 · 义务与禁止](条文补录601.lean#L144) · [16](温州市文明行为促进条例.lean#L11) · [第 17 条 · 层级履行核对](条文补录4701.lean#L43) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 20 条 · 条件许可行为](条文补录901.lean#L129) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 24 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 25 条 · 办理程度核对](条文补录2501.lean#L78) · [26](温州市文明行为促进条例.lean#L28) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 28 条 · 罚款区间](条文补录001.lean#L612) · [第 29 条 · 罚款区间](条文补录001.lean#L631) · [第 30 条 · 罚款区间](数值规则.lean#L120) · [第 31 条 · 制定编制主体](条文补录2201.lean#L38) · [第 32 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 34 条 · 何时开始施行](条文补录14202.lean#L73) |
| [温州市楠溪江保护管理条例](原文/温州市楠溪江保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L155) · [第 5 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 6 条 · 义务](行为规范001.lean#L159) · [第 7 条 · 义务](行为规范001.lean#L163) · [第 8 条 · 义务](行为规范001.lean#L167) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 10 条 · 规定要求核对](条文补录1401.lean#L65) · [第 11 条 · 条件义务](条文补录401.lean#L288) · [第 12 条 · 义务](行为规范001.lean#L171) · [13](温州市楠溪江保护管理条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L175) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 18 条 · 禁止行为](条文补录001.lean#L650) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 20 条 · 规划方案核对](条文补录1401.lean#L78) · [21](温州市楠溪江保护管理条例.lean#L42) · [第 22 条 · 责任转致核对](条文补录3301.lean#L96) · [第 23 条 · 罚款区间](数值规则.lean#L133) · [第 24 条 · 何时开始施行](条文补录14202.lean#L87) |
| [温州市民营企业科技创新促进条例](原文/温州市民营企业科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 并列六项任务](条文补录1101.lean#L247) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L182) · [第 7 条 · 并列两项任务](条文补录1101.lean#L260) · [8](温州市民营企业科技创新促进条例.lean#L58) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L220) · [12](温州市民营企业科技创新促进条例.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 推动职责核对](条文补录2801.lean#L143) · [15](温州市民营企业科技创新促进条例.lean#L28) · [第 16 条 · 鼓励事项](条文补录1501.lean#L404) · [第 17 条 · 主体许可行为](条文补录901.lean#L142) · [第 18 条 · 听取职责核对](条文补录2801.lean#L156) · [第 19 条 · 并列五项任务](条文补录1101.lean#L273) · [第 20 条 · 并列三项任务](条文补录1101.lean#L286) · [第 21 条 · 并列三项任务](条文补录1101.lean#L299) · [第 22 条 · 推动职责核对](条文补录2801.lean#L169) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 24 条 · 并列三项任务](条文补录1101.lean#L312) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 27 条 · 比例下限](条文补录101.lean#L191) · [第 28 条 · 并列四项任务](条文补录1101.lean#L325) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 31 条 · 可选办理方式](条文补录3101.lean#L110) · [第 32 条 · 义务](行为规范001.lean#L186) · [第 33 条 · 何时开始施行](条文补录001.lean#L667) |
| [温州市气候资源保护和利用条例](原文/温州市气候资源保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L496) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 并列两项任务](条文补录1101.lean#L338) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 9 条 · 并列两项任务](条文补录1101.lean#L351) · [第 10 条 · 条件义务](条文补录401.lean#L301) · [第 11 条 · 组织活动](条文补录1701.lean#L129) · [第 12 条 · 会同办理](条文补录1201.lean#L143) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 14 条 · 会同职责核对](条文补录2801.lean#L182) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L64) · [16](温州市气候资源保护和利用条例.lean#L11) · [第 17 条 · 阶段义务](条文补录501.lean#L28) · [18](温州市气候资源保护和利用条例.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 鼓励事项](条文补录1501.lean#L418) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 22 条 · 并列三项任务](条文补录1101.lean#L364) · [第 23 条 · 协助职责核对](条文补录2801.lean#L195) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 25 条 · 何时开始施行](条文补录001.lean#L680) |
| [温州市永嘉昆曲保护条例](原文/温州市永嘉昆曲保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L513) · [3](温州市永嘉昆曲保护条例.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 加强工作](条文补录1701.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 编制文件](条文补录1601.lean#L246) · [第 8 条 · 义务](行为规范001.lean#L193) · [第 9 条 · 并列两项任务](条文补录1101.lean#L377) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 11 条 · 会同办理](条文补录1201.lean#L156) · [第 12 条 · 加强工作](条文补录1701.lean#L155) · [第 13 条 · 鼓励事项](条文补录1501.lean#L432) · [第 14 条 · 义务](行为规范001.lean#L197) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 16 条 · 加强工作](条文补录1701.lean#L168) · [17](温州市永嘉昆曲保护条例.lean#L43) · [第 18 条 · 支持事项](条文补录1501.lean#L446) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 20 条 · 可选办理方式](条文补录3101.lean#L124) · [第 21 条 · 鼓励事项](条文补录1501.lean#L460) · [第 22 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 23 条 · 何时开始施行](条文补录001.lean#L693) |
| [温州市泰顺廊桥保护条例](原文/温州市泰顺廊桥保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列公开核对](条文补录2301.lean#L82) · [第 4 条 · 义务](行为规范001.lean#L204) · [第 5 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 鼓励事项](条文补录1501.lean#L474) · [7](温州市泰顺廊桥保护条例.lean#L11) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 会同分工核对](条文补录4401.lean#L28) · [第 10 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 11 条 · 协调关系核对](条文补录2701.lean#L51) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 14 条 · 规定要求核对](条文补录1401.lean#L91) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 16 条 · 禁止行为](条文补录001.lean#L706) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [19](温州市泰顺廊桥保护条例.lean#L38) · [第 20 条 · 责任转致核对](条文补录3301.lean#L110) · [第 21 条 · 罚款区间](数值规则.lean#L151) · [第 22 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 23 条 · 何时开始施行](条文补录001.lean#L726) |
| [温州市物业管理条例](原文/温州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L529) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 鼓励事项](条文补录1501.lean#L488) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 7 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L107) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [12](温州市物业管理条例.lean#L11) · [第 13 条 · 可选办理方式](条文补录3101.lean#L138) · [第 14 条 · 条件义务](条文补录401.lean#L314) · [第 15 条 · 日数余量](条文补录001.lean#L739) · [第 16 条 · 日数余量](条文补录001.lean#L760) · [第 17 条 · 日数余量](条文补录001.lean#L775) · [第 18 条 · 任一情形](条文补录001.lean#L792) · [第 19 条 · 日数余量](条文补录001.lean#L810) · [第 20 条 · 主体许可行为](条文补录901.lean#L155) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 22 条 · 日数余量](条文补录001.lean#L826) · [第 23 条 · 期限余量](数值规则.lean#L170) · [24](温州市物业管理条例.lean#L26) · [第 25 条 · 日数余量](条文补录001.lean#L846) · [第 26 条 · 工作日数余量](条文补录001.lean#L865) · [第 27 条 · 义务](行为规范001.lean#L211) · [第 28 条 · 义务](行为规范001.lean#L215) · [第 29 条 · 清单义务适用](条文补录2001.lean#L41) · [第 30 条 · 日数余量](条文补录001.lean#L879) · [第 31 条 · 任一情形](条文补录001.lean#L895) · [第 32 条 · 分项禁止](条文补录301.lean#L545) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 34 条 · 日数余量](条文补录001.lean#L912) · [第 35 条 · 可选决策程序](条文补录3101.lean#L152) · [第 36 条 · 列举情形之一](条文补录301.lean#L571) · [第 37 条 · 日数余量](条文补录001.lean#L927) · [第 38 条 · 日数余量](条文补录001.lean#L942) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 40 条 · 义务](行为规范001.lean#L219) · [第 41 条 · 义务](行为规范001.lean#L223) · [第 42 条 · 数量下限](条文补录101.lean#L208) · [第 43 条 · 条件义务](条文补录401.lean#L327) · [第 44 条 · 鼓励事项](条文补录1501.lean#L502) · [第 45 条 · 条件义务](条文补录401.lean#L340) · [第 46 条 · 日数余量](条文补录001.lean#L958) · [第 47 条 · 条件义务](条文补录401.lean#L353) · [第 48 条 · 会同办理](条文补录1201.lean#L169) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 50 条 · 规定要求核对](条文补录1401.lean#L104) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 52 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 53 条 · 阶段义务](条文补录501.lean#L41) · [第 54 条 · 日数余量](条文补录001.lean#L974) · [第 55 条 · 阶段义务](条文补录501.lean#L54) · [第 56 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 57 条 · 义务](行为规范001.lean#L227) · [第 58 条 · 工作日数余量](条文补录001.lean#L987) · [第 59 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 60 条 · 条件义务](条文补录401.lean#L366) · [第 61 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 62 条 · 责任转致核对](条文补录3301.lean#L124) · [第 63 条 · 罚款区间](条文补录001.lean#L1009) · [第 64 条 · 罚款区间](条文补录001.lean#L1022) · [第 65 条 · 罚款区间](条文补录001.lean#L1035) · [第 66 条 · 罚款区间](条文补录001.lean#L1048) · [第 67 条 · 罚款区间](条文补录001.lean#L1061) · [第 68 条 · 罚款区间](条文补录001.lean#L1074) · [第 69 条 · 明示承办与办理环节](条文补录14201.lean#L10) · [第 70 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 71 条 · 义务](行为规范001.lean#L231) · [第 72 条 · 何时开始施行](条文补录14202.lean#L101) |
| [温州市瓯柑保护发展条例](原文/温州市瓯柑保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L589) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 7 条 · 制定编制主体](条文补录2201.lean#L51) · [第 8 条 · 条件义务](条文补录401.lean#L379) · [第 9 条 · 分句条件义务](条文补录601.lean#L183) · [10](温州市瓯柑保护发展条例.lean#L11) · [11](温州市瓯柑保护发展条例.lean#L28) · [第 12 条 · 禁止行为](条文补录001.lean#L1088) · [第 13 条 · 义务](行为规范001.lean#L238) · [第 14 条 · 义务](行为规范001.lean#L242) · [第 15 条 · 并列两项任务](条文补录1101.lean#L390) · [第 16 条 · 制定编制主体](条文补录2201.lean#L64) · [第 17 条 · 义务](行为规范001.lean#L246) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 19 条 · 并列两项任务](条文补录1101.lean#L403) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L250) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 23 条 · 并列两项任务](条文补录1101.lean#L416) · [第 24 条 · 会同办理](条文补录1201.lean#L182) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 27 条 · 会同办理](条文补录1201.lean#L195) · [第 28 条 · 并列三项任务](条文补录1101.lean#L429) · [第 29 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L516) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 32 条 · 鼓励事项](条文补录1501.lean#L530) · [第 33 条 · 层级履行核对](条文补录4701.lean#L58) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L544) · [第 35 条 · 责任转致核对](条文补录3301.lean#L138) · [第 36 条 · 罚款区间](数值规则.lean#L184) · [第 37 条 · 罚款区间](条文补录001.lean#L1106) · [第 38 条 · 罚款区间](条文补录001.lean#L1120) · [第 39 条 · 何时开始施行](条文补录001.lean#L1133) |
| [温州市生态环境服务机构管理条例](原文/温州市生态环境服务机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 义务](行为规范001.lean#L257) · [第 5 条 · 义务](行为规范001.lean#L261) · [第 6 条 · 并列原则核对](条文补录1401.lean#L130) · [第 7 条 · 普遍禁止](条文补录701.lean#L105) · [第 8 条 · 分句条件义务](条文补录601.lean#L196) · [第 9 条 · 如实提供](条文补录1201.lean#L208) · [10](温州市生态环境服务机构管理条例.lean#L11) · [第 11 条 · 办理程度核对](条文补录2501.lean#L117) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 13 条 · 数量下限](条文补录101.lean#L225) · [14](温州市生态环境服务机构管理条例.lean#L29) · [第 15 条 · 工作日数余量](条文补录001.lean#L1146) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 17 条 · 规定要求核对](条文补录1401.lean#L143) · [第 18 条 · 责任转致核对](条文补录3301.lean#L152) · [第 19 条 · 罚款区间](数值规则.lean#L197) · [第 20 条 · 何时开始施行](条文补录14202.lean#L115) |
| [温州市电梯安全条例](原文/温州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L607) · [第 3 条 · 并列四项任务](条文补录1101.lean#L442) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 义务](行为规范001.lean#L268) · [第 6 条 · 决定审批主体](条文补录2201.lean#L77) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L558) · [第 8 条 · 义务](行为规范001.lean#L272) · [9](温州市电梯安全条例.lean#L11) · [第 10 条 · 清单义务适用](条文补录2001.lean#L55) · [第 11 条 · 数量下限](条文补录101.lean#L241) · [第 12 条 · 已有规定转致核对](条文补录3301.lean#L166) · [第 13 条 · 列举情形之一](条文补录301.lean#L624) · [第 14 条 · 数量下限](条文补录101.lean#L257) · [15](温州市电梯安全条例.lean#L30) · [第 16 条 · 分项禁止](条文补录301.lean#L643) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 18 条 · 任一情形](条文补录001.lean#L1165) · [第 19 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 21 条 · 列举情形之一](条文补录301.lean#L666) · [第 22 条 · 义务](行为规范001.lean#L276) · [第 23 条 · 条件义务](条文补录401.lean#L392) · [第 24 条 · 责任转致核对](条文补录3301.lean#L180) · [第 25 条 · 罚款区间](数值规则.lean#L210) · [第 26 条 · 罚款区间](条文补录001.lean#L1182) · [第 27 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 28 条 · 任一情形](条文补录001.lean#L1197) · [第 29 条 · 何时开始施行](条文补录001.lean#L1216) |
| [温州市荣誉市民条例](原文/温州市荣誉市民条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc) | 16 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 列举条件择一核对](条文补录4201.lean#L25) · [第 4 条 · 可选行为记录](条文补录9901.lean#L31) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 分句条件义务](条文补录601.lean#L209) · [第 7 条 · 公示公开要求](条文补录2401.lean#L11) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 职责分工事项](条文补录801.lean#L281) · [12](温州市荣誉市民条例.lean#L11) · [第 13 条 · 列举情形之一](条文补录301.lean#L688) · [14](温州市荣誉市民条例.lean#L28) · [第 15 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 16 条 · 何时开始施行](条文补录14202.lean#L129) |
| [温州市轨道交通管理条例](原文/温州市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L708) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 义务](行为规范001.lean#L283) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 并列两项任务](条文补录1101.lean#L455) · [第 7 条 · 义务](行为规范001.lean#L287) · [第 8 条 · 分句条件义务](条文补录601.lean#L222) · [9](温州市轨道交通管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L291) · [第 11 条 · 条件义务](条文补录401.lean#L405) · [第 12 条 · 条件义务](条文补录401.lean#L418) · [第 13 条 · 条件义务](条文补录401.lean#L431) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 16 条 · 阶段义务](条文补录501.lean#L80) · [第 17 条 · 规定要求核对](条文补录1401.lean#L169) · [第 18 条 · 义务](行为规范001.lean#L295) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 20 条 · 并列义务](条文补录401.lean#L444) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 22 条 · 义务](行为规范001.lean#L299) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L457) · [第 25 条 · 指定主体共同办理的核对](条文补录13901.lean#L112) · [第 26 条 · 周期办理](条文补录1201.lean#L221) · [第 27 条 · 并列义务](条文补录401.lean#L470) · [第 28 条 · 禁止行为](条文补录001.lean#L1229) · [第 29 条 · 分项禁止](条文补录301.lean#L726) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 31 条 · 义务](行为规范001.lean#L303) · [第 32 条 · 义务](行为规范001.lean#L307) · [第 33 条 · 义务](行为规范001.lean#L311) · [第 34 条 · 编制文件](条文补录1601.lean#L285) · [第 35 条 · 条件禁止](条文补录401.lean#L483) · [第 36 条 · 义务](行为规范001.lean#L315) · [第 37 条 · 义务](行为规范001.lean#L319) · [第 38 条 · 立即办理](条文补录1201.lean#L234) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 40 条 · 分句条件义务](条文补录601.lean#L248) · [41](温州市轨道交通管理条例.lean#L28) · [第 42 条 · 工作日数余量](条文补录001.lean#L1246) · [第 43 条 · 事前履责分支核对](条文补录3701.lean#L82) · [第 44 条 · 分句条件义务](条文补录601.lean#L261) · [第 45 条 · 责任转致核对](条文补录3301.lean#L194) · [第 46 条 · 罚款区间](条文补录001.lean#L1270) · [第 47 条 · 罚款区间](条文补录001.lean#L1283) · [第 48 条 · 罚款区间](条文补录001.lean#L1299) · [第 49 条 · 罚款区间](条文补录001.lean#L1314) · [第 50 条 · 罚款区间](条文补录001.lean#L1327) · [第 51 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [52](施行日期.lean#L1) |
| [温州市销售燃放烟花爆竹管理规定](原文/温州市销售燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9) | 12 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L756) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L118) · [4](温州市销售燃放烟花爆竹管理规定.lean#L11) · [5](温州市销售燃放烟花爆竹管理规定.lean#L36) · [6](温州市销售燃放烟花爆竹管理规定.lean#L67) · [第 7 条 · 分项禁止](条文补录301.lean#L772) · [第 8 条 · 分句条件义务](条文补录601.lean#L274) · [第 9 条 · 禁止行为](条文补录001.lean#L1344) · [第 10 条 · 罚款区间](数值规则.lean#L224) · [第 11 条 · 罚款区间](条文补录001.lean#L1361) · [第 12 条 · 何时开始施行](条文补录001.lean#L1375) |
| [温州市青年发展促进条例](原文/温州市青年发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 层级履行核对](条文补录4701.lean#L73) · [第 5 条 · 职责分工事项](条文补录801.lean#L311) · [6](温州市青年发展促进条例.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L468) · [第 8 条 · 义务](行为规范001.lean#L326) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 10 条 · 鼓励事项](条文补录1501.lean#L572) · [第 11 条 · 义务](行为规范001.lean#L330) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L586) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L298) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 15 条 · 义务](行为规范001.lean#L334) · [第 16 条 · 并列三项任务](条文补录1101.lean#L481) · [第 17 条 · 并列两项任务](条文补录1101.lean#L494) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 19 条 · 并列两项任务](条文补录1101.lean#L507) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L208) · [第 21 条 · 鼓励事项](条文补录1501.lean#L600) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L311) · [第 23 条 · 并列两项任务](条文补录1101.lean#L520) · [第 24 条 · 并列两项任务](条文补录1101.lean#L533) · [第 25 条 · 鼓励事项](条文补录1501.lean#L614) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L628) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 28 条 · 义务](行为规范001.lean#L338) · [第 29 条 · 层级履行核对](条文补录4701.lean#L88) · [第 30 条 · 何时开始施行](条文补录001.lean#L1388) |
| [龙港市社区治理条例](原文/龙港市社区治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 义务](行为规范001.lean#L345) · [第 4 条 · 义务](行为规范001.lean#L349) · [第 5 条 · 义务](行为规范001.lean#L353) · [第 6 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [7](龙港市社区治理条例.lean#L11) · [8](龙港市社区治理条例.lean#L54) · [第 9 条 · 并列义务](条文补录401.lean#L496) · [第 10 条 · 义务](行为规范001.lean#L357) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 12 条 · 义务](行为规范001.lean#L361) · [第 13 条 · 义务](行为规范001.lean#L365) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 15 条 · 义务](行为规范001.lean#L369) · [第 16 条 · 逐项权限核对](条文补录4301.lean#L44) · [第 17 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 18 条 · 义务](行为规范001.lean#L373) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 20 条 · 何时开始施行](条文补录001.lean#L1401) |
