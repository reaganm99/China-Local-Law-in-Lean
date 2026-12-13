# 池州市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 619 / 619 个可计条号，其中 601 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [池州市九华黄精产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8)

索引公布日 2025-07-23，施行日 2026-01-01。

> 第七条　市和县区人民政府、九华山风景区管委会应当加强九华黄精种质资源的保护、开发和利用。
> 农业农村、林业等部门应当做好九华黄精优质种苗的培育、繁殖和推广等工作；定期组织开展九华黄精资源调查，根据实际情况建立天然生长的九华黄精保护点或者设立保护标志等进行保护。

[第 7 条 · 九华黄精资源行政保护 · 查看 Lean 形式化](池州市九华黄精产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 九华黄精资源行政保护。市、县区政府及九华山风景区管委会加强种质资源保护、开发和利用。农业农村、林业等部门定期组织资源调查，并结合实际采取保护点、保护标志等措施。 -/
def resourceProtectionDutiesMet (protect develop use periodicSurvey measuresNeeded
    protectionSite protectionSign otherProtection : Bool) : Bool :=
  protect && develop && use && periodicSurvey &&
    (!measuresNeeded || protectionSite || protectionSign || otherProtection)

theorem resourceProtection_requiresSurvey (sign other : Bool) :
    resourceProtectionDutiesMet true true true false true true sign other = false := by
  rfl

example : resourceProtectionDutiesMet true true true true true false true false = true := by decide
example : resourceProtectionDutiesMet true true true true true false false false = false := by decide
```

</details>

### [池州市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4)

施行日 2016-05-01。

> 第一条　根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。

[第 1 条 · 制定依据 · 查看 Lean 形式化](池州市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。以立法法及地方组织法为制定依据，并结合本市实际。 -/
def hasLegislativeBasis (legislationLaw organizationLaw localConditions : Bool) : Bool :=
  legislationLaw && organizationLaw && localConditions

theorem hasLegislativeBasisPositive : hasLegislativeBasis true true true = true := by decide

example : hasLegislativeBasis true true true = true := by decide
example : hasLegislativeBasis true false true = false := by decide
```

</details>

> 第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。

[第 2 条 · 适用范围 · 查看 Lean 形式化](池州市人民代表大会及其常务委员会立法程序规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。市人大或其常委会制定、修改、解释或废止法规时适用。 -/
def appliesToMunicipalLegislation (congress standingCommittee enact amend interpret repeal : Bool) : Bool :=
  (congress || standingCommittee) && (enact || amend || interpret || repeal)

theorem appliesToMunicipalLegislationPositive : appliesToMunicipalLegislation false true false false true false = true := by decide

example : appliesToMunicipalLegislation false true false false true false = true := by decide
example : appliesToMunicipalLegislation false false true false false false = false := by decide
```

</details>

> 第十八条　常务委员会分组审议法规案时，应全文宣读法规草案或法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应在全体会议上全文宣读。

[第 18 条 · 全文宣读 · 查看 Lean 形式化](池州市人民代表大会及其常务委员会立法程序规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文宣读。分组审议须全文宣读草案或修改文本，表决前另须在全体会议上全文宣读表决稿。 -/
def readingRequirementsMet (groupReview draftRead vote plenaryVoteDraftRead : Bool) : Bool :=
  (!groupReview || draftRead) && (!vote || plenaryVoteDraftRead)

theorem readingRequirementsMetPositive : readingRequirementsMet true true true true = true := by decide

example : readingRequirementsMet true true true true = true := by decide
example : readingRequirementsMet true true true false = false := by decide
```

</details>

### [池州市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff)

索引公布日 2023-04-12，施行日 2023-06-01。

> 第二十条　业主大会、业主委员会作出的决定违反法律、法规的，县区住房和城乡建设主管部门或者街道办事处、乡镇人民政府应当责令限期改正或者予以撤销，并通告全体业主。
> 业主大会、业主委员会不依法履行职责或者作出的决定侵害业主合法权益的，县区住房和城乡建设主管部门或者街道办事处、乡镇人民政府应当责令限期改正，受侵害的业主也可以依法请求人民法院撤销决定。

[第 20 条 · 违法决定的行政纠正 · 查看 Lean 形式化](池州市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法决定的行政纠正。业主大会或业主委员会决定违反法律法规时，主管机关应责令限期改正或者撤销，并通告全体业主。 -/
def unlawfulDecisionResponse
    (ownersBody violatesLaw correctionOrder revocation noticeAll : Bool) : Prop :=
  (ownersBody = true ∧ violatesLaw = true) →
    (correctionOrder = true ∨ revocation = true) ∧ noticeAll = true

theorem unlawfulDecisionRequiresActionAndNotice
    {correctionOrder revocation noticeAll : Bool}
    (response : unlawfulDecisionResponse true true correctionOrder revocation noticeAll) :
    (correctionOrder = true ∨ revocation = true) ∧ noticeAll = true :=
  response ⟨rfl, rfl⟩

example : unlawfulDecisionResponse true true false true true := by
  unfold unlawfulDecisionResponse
  decide
example : ¬ unlawfulDecisionResponse true true true false false := by
  unfold unlawfulDecisionResponse
  decide
```

</details>

> 第四十条　物业管理区域内共有部分的水、电费用需要分摊的，物业服务企业应当按照收费周期及时向业主公开用量、单价、金额等情况，由业主按照约定方式分摊；没有约定或者约定不明确的，按照业主专有部分面积所占比例分摊。

[第 40 条 · 共有水电费用分摊方式 · 查看 Lean 形式化](池州市住宅小区物业管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有水电费用分摊方式。共有水电费用需分摊时按明确约定分摊，未约定或约定不明则按专有部分面积占比。 -/
inductive UtilityAllocation where
  | agreedMethod
  | exclusiveAreaShare
  deriving DecidableEq

def sharedUtilityAllocation (needsAllocation hasAgreement clearAgreement : Bool) :
    Option UtilityAllocation :=
  if needsAllocation then
    some (if hasAgreement && clearAgreement then .agreedMethod else .exclusiveAreaShare)
  else none

theorem unclearOrMissingAgreementUsesAreaShare
    (hasAgreement clearAgreement : Bool)
    (fallback : hasAgreement = false ∨ clearAgreement = false) :
    sharedUtilityAllocation true hasAgreement clearAgreement = some .exclusiveAreaShare := by
  cases fallback with
  | inl missing => simp [sharedUtilityAllocation, missing]
  | inr unclear => simp [sharedUtilityAllocation, unclear]

example : sharedUtilityAllocation true false true = some .exclusiveAreaShare := by decide
example : sharedUtilityAllocation true true false = some .exclusiveAreaShare := by decide
example : sharedUtilityAllocation true true true ≠ some .exclusiveAreaShare := by decide
example : sharedUtilityAllocation false false false = none := by decide
```

</details>

### [池州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1)

索引公布日 2022-10-14，施行日 2022-10-14。

> 第九条　养犬依法实行狂犬病免疫制度。犬龄满三个月或者免疫间隔期满前，养犬人应当携带犬只到动物诊疗机构接种狂犬病疫苗，取得狂犬病免疫证。
> 犬只经营机构、养犬人发现犬只感染或者疑似感染狂犬病等疫病的，应当按照动物防疫有关规定立即报告农业农村等部门处理，并采取隔离等控制措施，不得瞒报、谎报、迟报、漏报，不得擅自转移、出售。
> 狂犬病疫苗和免疫接种费用由养犬人承担。

[第 9 条 · 仅第三款费用承担 · 查看 Lean 形式化](池州市养犬管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅第三款费用承担。狂犬病疫苗费用和免疫接种费用均由养犬人承担 -/
inductive Payer where
  | keeper
  | other
  deriving DecidableEq

def costAllocation (vaccinePayer administrationPayer : Payer) : Prop :=
  vaccinePayer = .keeper ∧ administrationPayer = .keeper

theorem costAllocation_iff_keeperPaysBoth (vaccinePayer administrationPayer : Payer) :
    costAllocation vaccinePayer administrationPayer ↔
      (vaccinePayer, administrationPayer) = (Payer.keeper, Payer.keeper) := by
  simp [costAllocation]

example : costAllocation .keeper .keeper := by
  unfold costAllocation
  decide

example : ¬ costAllocation .keeper .other := by
  unfold costAllocation
  decide

example : ¬ costAllocation .other .keeper := by
  unfold costAllocation
  decide
```

</details>

> 第十八条　农业农村和公安部门应当为犬只狂犬病免疫、养犬登记提供便民服务，犬只狂犬病免疫和养犬登记应当在同一场所办理。

[第 18 条 · 全条行政便民服务与同场办理 · 查看 Lean 形式化](池州市养犬管理条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条行政便民服务与同场办理。农业农村和公安部门应当为狂犬病免疫和养犬登记提供便民服务，两项业务应在同一场所办理 -/
def serviceArrangement {Venue : Type} (agricultureService policeService : Bool)
    (immunizationVenue registrationVenue : Venue) : Prop :=
  agricultureService = true ∧ policeService = true ∧
    immunizationVenue = registrationVenue

theorem serviceArrangement_iff_sameVenue {Venue : Type}
    (immunizationVenue registrationVenue : Venue) :
    serviceArrangement true true immunizationVenue registrationVenue ↔
      immunizationVenue = registrationVenue := by
  simp [serviceArrangement]

example : serviceArrangement true true 1 1 := by
  unfold serviceArrangement
  decide

example : ¬ serviceArrangement true true 1 2 := by
  unfold serviceArrangement
  decide

example : ¬ serviceArrangement true false 1 1 := by
  unfold serviceArrangement
  decide
```

</details>

> 第三十一条　从事犬只养殖、销售、美容等经营活动的，应当符合有关法律、法规规定的条件，依法办理市场主体登记以及犬只防疫、检疫等手续，如实记录犬只的品种、数量和流向。
> 从事犬只经营活动，应当远离学校、居民小区等人群密集区域，不得干扰他人正常生活，不得影响公共秩序、市容环境卫生。

[第 31 条 · 犬只经营的公共秩序与环境卫生义务 · 查看 Lean 形式化](池州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只经营的公共秩序与环境卫生义务。针对第二款，犬只经营须远离学校、居民小区等人群密集区域，且不得干扰正常生活或影响公共秩序、市容环境卫生。 -/
def dogBusinessPublicDuties
    (awayFromCrowds disruptsLife affectsOrder affectsSanitation : Bool) : Prop :=
  awayFromCrowds = true ∧ disruptsLife = false ∧
    affectsOrder = false ∧ affectsSanitation = false

theorem distanceDoesNotExcuseDisruption (affectsOrder affectsSanitation : Bool) :
    ¬ dogBusinessPublicDuties true true affectsOrder affectsSanitation := by
  intro duties
  have noDisruption : true = false := duties.2.1
  cases noDisruption

example : dogBusinessPublicDuties true false false false := by
  unfold dogBusinessPublicDuties
  decide
example : ¬ dogBusinessPublicDuties true false false true := by
  unfold dogBusinessPublicDuties
  decide
```

</details>

> 第三十六条　违反本条例第二十条第一项、第二项规定，在住宅共有、小区公共区域饲养犬只或者养犬干扰他人正常生活的,由公安部门处警告；警告后不改正的，处二百元以上五百元以下罚款。
> 违反本条例第二十条第三项规定，养犬人放任犬只恐吓他人的，由公安部门处二百元以上五百元以下罚款。

[第 36 条 · 违法养犬警告及罚款 · 查看 Lean 形式化](池州市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法养犬警告及罚款。在住宅共有、小区公共区域饲养犬只或者养犬干扰他人正常生活的，由公安部门处警告，警告后不改正才触发罚款。放任犬只恐吓他人独立触发罚款。两种罚款的额度均为二百元以上五百元以下。 -/
def dogKeepingWarningTrigger (keptInSharedArea disruptsLife : Bool) : Bool :=
  keptInSharedArea || disruptsLife

def dogKeepingFineTrigger
    (keptInSharedArea disruptsLife warned corrected allowedIntimidation : Bool) : Bool :=
  allowedIntimidation ||
    (dogKeepingWarningTrigger keptInSharedArea disruptsLife && warned && !corrected)

def dogKeepingFineWithinRange (fineTriggered : Bool) (yuan : Nat) : Prop :=
  fineTriggered = true ∧ 200 ≤ yuan ∧ yuan ≤ 500

theorem triggeredFineIncludesBothEndpoints
    (keptInSharedArea disruptsLife warned corrected allowedIntimidation : Bool)
    (triggered :
      dogKeepingFineTrigger keptInSharedArea disruptsLife warned corrected allowedIntimidation = true) :
    dogKeepingFineWithinRange
      (dogKeepingFineTrigger keptInSharedArea disruptsLife warned corrected allowedIntimidation) 200 ∧
    dogKeepingFineWithinRange
      (dogKeepingFineTrigger keptInSharedArea disruptsLife warned corrected allowedIntimidation) 500 :=
  ⟨⟨triggered, by decide, by decide⟩, ⟨triggered, by decide, by decide⟩⟩

example : dogKeepingFineWithinRange (dogKeepingFineTrigger true false true false false) 200 := by
  unfold dogKeepingFineWithinRange
  decide
example : ¬ dogKeepingFineWithinRange (dogKeepingFineTrigger true false true true false) 200 := by
  unfold dogKeepingFineWithinRange
  decide
example : dogKeepingFineWithinRange (dogKeepingFineTrigger false false false false true) 500 := by
  unfold dogKeepingFineWithinRange
  decide
example : ¬ dogKeepingFineWithinRange (dogKeepingFineTrigger false false false false true) 501 := by
  unfold dogKeepingFineWithinRange
  decide
```

</details>

### [池州市农村供水条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957)

索引公布日 2024-12-06，施行日 2025-01-01。

> 第九条　农村供水工程建设和运营符合规定条件的，享受有关优惠政策。
> 农村供水工程建设用地作为公益性项目，纳入市、县区年度建设用地计划，优先安排。
> 农村供水工程运行用电执行农业生产用电价格。

[第 9 条 · 优惠政策、建设用地及运行用电 · 查看 Lean 形式化](池州市农村供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优惠政策、建设用地及运行用电。符合规定条件的工程建设和运营享受有关优惠政策。工程建设用地作为公益性项目列入市、县区年度建设用地计划并优先安排，运行用电执行农业生产用电价格。 -/
inductive LandArrangement where
  | publicInterestAnnualPlanWithPriority
  deriving DecidableEq

inductive PowerTariff where
  | agriculturalProduction
  deriving DecidableEq

def waterSupplyBenefits (constructionEligible operationEligible : Bool) :
    Bool × Bool × LandArrangement × PowerTariff :=
  (constructionEligible, operationEligible,
    .publicInterestAnnualPlanWithPriority, .agriculturalProduction)

theorem waterSupplyBenefits_preservesLandAndPower (construction operation : Bool) :
    (waterSupplyBenefits construction operation).2.2 =
      (LandArrangement.publicInterestAnnualPlanWithPriority, PowerTariff.agriculturalProduction) := by
  rfl

example : (waterSupplyBenefits true false).1 = true := by decide
example : (waterSupplyBenefits false true).1 = false := by decide
```

</details>

### [池州市农村村民住房建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf)

索引公布日 2022-04-08，施行日 2022-05-01。

> 第三十七条　违反本条例规定，农村村民未经批准或者采取欺骗手段获取批准，非法占用土地建设住房的，或者未取得乡村建设规划许可证，或者未按照乡村建设规划许可证的规定进行建设的，依照《中华人民共和国土地管理法》和有关法律、法规的规定进行处罚。

[第 37 条 · 违法建设住房的处罚转致 · 查看 Lean 形式化](池州市农村村民住房建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建设住房的处罚转致。农村村民未经批准或骗取批准而非法占地建房，或者无乡村建设规划许可证或未按许可证建设的，依照土地管理法和有关法律法规处罚。 -/
inductive SanctionReferral where
  | landManagementLawAndRelatedLegislation
  deriving DecidableEq

def housingSanctionReferral (ruralVillager illegalLandOccupationForHousing approved
    approvalByFraud planningPermit compliesWithPermit : Bool) : Option SanctionReferral :=
  if ruralVillager && ((illegalLandOccupationForHousing && (!approved || approvalByFraud)) ||
    !planningPermit || !compliesWithPermit) then
    some .landManagementLawAndRelatedLegislation
  else
    none

theorem housingSanction_fraudulentApprovalTriggersReferral :
    housingSanctionReferral true true true true true true =
      some .landManagementLawAndRelatedLegislation := by
  rfl

example : housingSanctionReferral true false true false false false =
    some .landManagementLawAndRelatedLegislation := by decide
example : housingSanctionReferral true false true false true true = none := by decide
```

</details>

### [池州市古建筑保护条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459)

国家库镜像公布日 2021-10-20，施行日 2022-01-01。

> 第二十四条　古建筑应当原址保护。禁止任何单位或者个人擅自迁移、拆除古建筑。
> 古建筑确需迁移保护或者拆除的，由所有权人提出申请，文化旅游主管部门提出迁移或者拆除方案，经县、区人民政府审核后，报市人民政府批准。
> 经批准实施迁移保护的古建筑，实施单位应当做好测绘、文字、影像等建档工作。

[第 24 条 · 第三款 · 查看 Lean 形式化](池州市古建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 两个事实分别表示迁移保护经批准和迁移保护已实施。
def recordsRequired (approved relocatedForProtection : Bool) : Prop :=
  approved = true ∧ relocatedForProtection = true

def listedRecordsComplete (survey written images : Bool) : Prop :=
  survey = true ∧ written = true ∧ images = true

theorem approvedRelocationRequiresRecords {survey written images : Bool} :
    (recordsRequired true true → listedRecordsComplete survey written images) ↔
      (survey = true ∧ written = true ∧ images = true) := by
  simp [recordsRequired, listedRecordsComplete]

example : recordsRequired true true := by unfold recordsRequired; decide
example : ¬ recordsRequired true false := by unfold recordsRequired; decide
example : listedRecordsComplete true true true := by unfold listedRecordsComplete; decide
example : ¬ listedRecordsComplete true true false := by unfold listedRecordsComplete; decide
```

</details>

### [池州市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第八条　江南产业集中区、相关开发区和风景区管委会依法履行本辖区内城市管理职责，接受城市管理行政主管部门和相关行政管理部门委托依法行使相关职权。

[第 8 条 · 管委会受委托行使职权 · 查看 Lean 形式化](池州市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会受委托行使职权。适格管委会接受城市管理行政主管部门或相关行政管理部门的有效委托，依法在委托范围内行使相关职权 -/
def mayExerciseDelegatedPower
    (eligibleCommittee validDelegation withinScope : Bool) : Bool :=
  eligibleCommittee && validDelegation && withinScope

theorem delegatedPowerRequiresScope (eligibleCommittee validDelegation : Bool) :
    mayExerciseDelegatedPower eligibleCommittee validDelegation false = false := by
  simp [mayExerciseDelegatedPower]

example : mayExerciseDelegatedPower true true true = true := by decide
example : mayExerciseDelegatedPower true false true = false := by decide
```

</details>

> 第五十一条　城市管理行政主管部门和相关行政管理部门依法实施查封、扣押后，对于经调查核实没有违法行为或者不再需要查封、扣押的，应当解除查封、扣押并立即退还财物。

[第 51 条 · 解除查封扣押和立即退还 · 查看 Lean 形式化](池州市城市管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解除查封扣押和立即退还。主管部门依法实施措施后，核实无违法行为或措施不再必要，均应解除措施并立即退还财物 -/
def mustLiftAndReturnImmediately
    (lawfullyImposed verifiedNoViolation noLongerNeeded : Bool) : Bool :=
  lawfullyImposed && (verifiedNoViolation || noLongerNeeded)

theorem liftAndReturnWhenNoLongerNeeded (lawfullyImposed verifiedNoViolation : Bool)
    (imposed : lawfullyImposed = true) :
    mustLiftAndReturnImmediately lawfullyImposed verifiedNoViolation true = true := by
  simp [mustLiftAndReturnImmediately, imposed]

example : mustLiftAndReturnImmediately true true false = true := by decide
example : mustLiftAndReturnImmediately true false false = false := by decide
```

</details>

### [池州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024)

索引公布日 2026-04-10，施行日 2026-06-01。

> 第十一条　居家养老服务设施应当符合国家、省和市规定的建设标准、技术规范，满足无障碍环境、消防安全、生态环境、卫生防疫等要求。
> 居家养老服务设施应当设置在地上建筑物低层，二层以上的应当设置无障碍电梯或者无障碍坡道。

[第 11 条 · 设施建设标准和楼层无障碍要求 · 查看 Lean 形式化](池州市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施建设标准和楼层无障碍要求。居家养老服务设施须符合国家、省、市建设标准和技术规范并设在地上建筑物低层。设于二层及以上的须有无障碍电梯或无障碍坡道。 -/
def facilityPlacementCompliant (national provincial municipal aboveGroundLowFloor : Bool)
    (floor : Nat) (accessibleLift accessibleRamp : Bool) : Bool :=
  national && provincial && municipal && aboveGroundLowFloor &&
    (decide (floor < 2) || accessibleLift || accessibleRamp)

theorem facilityPlacement_requiresAccessibleAccess (floor : Nat) (h : 2 ≤ floor) :
    facilityPlacementCompliant true true true true floor false false = false := by
  have hn : ¬ floor < 2 := Nat.not_lt_of_ge h
  simp [facilityPlacementCompliant, hn]

example : facilityPlacementCompliant true true true true 2 false true = true := by decide
example : facilityPlacementCompliant true true true true 2 false false = false := by decide
```

</details>

> 第三十九条　本条例自2026年6月1日起施行。

[第 39 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [池州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a)

索引公布日 2020-08-11，施行日 2020-09-01。

> 第四条　市和县、区精神文明建设指导委员会统筹本行政区域内文明行为促进工作。
> 市和县、区精神文明建设指导委员会办事机构具体负责本区域内文明行为促进工作的指导协调、督促检查和测评评估。

[第 4 条 · 第二款办事机构职责 · 查看 Lean 形式化](池州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款办事机构职责。同一行政区域内，市、县、区精神文明建设指导委员会办事机构负责指导协调、督促检查及测评评估 -/
inductive CivilityDuty where
  | guidance | inspection | evaluation | directManagement
  deriving DecidableEq

def civilityOfficeResponsible (localOffice withinJurisdiction : Bool)
    (duty : CivilityDuty) : Prop :=
  localOffice = true ∧ withinJurisdiction = true ∧
    (duty = .guidance ∨ duty = .inspection ∨ duty = .evaluation)

theorem localCivilityOfficeDuties (localOffice withinJurisdiction : Bool)
    (office : localOffice = true) (within : withinJurisdiction = true) :
    civilityOfficeResponsible localOffice withinJurisdiction .guidance ∧
    civilityOfficeResponsible localOffice withinJurisdiction .inspection ∧
    civilityOfficeResponsible localOffice withinJurisdiction .evaluation := by
  simp [civilityOfficeResponsible, office, within]

example : civilityOfficeResponsible true true .evaluation := by
  simp [civilityOfficeResponsible]

example : ¬ civilityOfficeResponsible true false .evaluation := by
  simp [civilityOfficeResponsible]
```

</details>

> 第十四条　尊重和关爱见义勇为人员，保护见义勇为人员合法权益，并依法为其提供法律援助。
> 尊重造血干细胞、遗体、人体器官捐献者的捐献意愿，依法保护其人格权。
> 无偿献血者本人及其配偶、直系亲属可以在血液临床使用方面依法获得优惠待遇。
> 对慈善公益活动中表现突出的单位和人员按照规定给予表彰。捐赠财产用于慈善活动的，依法享受税收优惠。

[第 14 条 · 第四款慈善公益表彰 · 查看 Lean 形式化](池州市文明行为促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款慈善公益表彰。单位和个人在慈善公益活动中表现突出并符合适用规定的，应当获得表彰 -/
def charityRecognitionDue (outstandingCharitableActivity meetsCriteria : Bool) : Bool :=
  outstandingCharitableActivity && meetsCriteria

theorem charityRecognitionRequiresApplicableCriteria (outstanding meetsCriteria : Bool)
    (recognized : charityRecognitionDue outstanding meetsCriteria = true) :
    meetsCriteria = true := by
  cases outstanding <;> cases meetsCriteria <;> simp_all [charityRecognitionDue]

example : charityRecognitionDue true true = true := by decide
example : charityRecognitionDue true false = false := by decide
```

</details>

### [池州市松材线虫病防治条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710)

索引公布日 2022-10-14，施行日 2022-11-01。

> 第一条　为了保护池州市松林资源，维护自然生态安全，依据《中华人民共和国森林法》、国务院《植物检疫条例》《森林病虫害防治条例》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](池州市松材线虫病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在保护池州市松林资源并维护自然生态安全。 -/
def forestAndEcologyPurpose (protectsPineForests protectsEcologicalSafety : Bool) : Bool :=
  protectsPineForests && protectsEcologicalSafety

theorem forestAndEcologyPurposePositive : forestAndEcologyPurpose true true = true := by decide

example : forestAndEcologyPurpose true true = true := by decide
example : forestAndEcologyPurpose true false = false := by decide
```

</details>

> 第四条　市和县、区人民政府应当加强对松材线虫病防治工作的领导，建立健全松材线虫病防治工作协调机制，协调松材线虫病疫情处置、联防联治，并将松材线虫病防治经费纳入同级财政预算。
> 乡镇人民政府、街道办事处应当按照各自职责，组织开展松材线虫病防治工作。
> 各类开发区和自然保护地管理机构应当按照相关规定做好松材线虫病防治工作。

[第 4 条 · 财政预算 · 查看 Lean 形式化](池州市松材线虫病防治条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算。市和县、区人民政府应将防治经费纳入同级财政预算。 -/
def fundingBudgetRequired (cityGovernment countyOrDistrictGovernment preventionFunding : Bool) : Bool :=
  (cityGovernment || countyOrDistrictGovernment) && preventionFunding

theorem fundingBudgetRequiredPositive : fundingBudgetRequired false true true = true := by decide

example : fundingBudgetRequired false true true = true := by decide
example : fundingBudgetRequired false false true = false := by decide
```

</details>

> 第五条　林业行政主管部门负责本行政区域内松材线虫病防治工作，开展松材线虫病防治知识和法律、法规的宣传，编制专项普查方案、制定防控应急预案并报本级人民政府批准后组织实施。
> 林业行政主管部门所属的林业有害生物防治检疫机构（以下简称林检机构）具体负责松材线虫病疫情监测预警、检验检疫、检疫执法以及相关技术服务、业务培训等工作。

[第 5 条 · 行政方案批准 · 查看 Lean 形式化](池州市松材线虫病防治条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政方案批准。林业主管部门组织实施专项普查方案和防控应急预案前须取得本级政府批准。 -/
def mayOrganizePlanImplementation (surveyPlan emergencyPlan approvedBySameLevelGovernment : Bool) : Bool :=
  (surveyPlan || emergencyPlan) && approvedBySameLevelGovernment

theorem mayOrganizePlanImplementationPositive : mayOrganizePlanImplementation false true true = true := by decide

example : mayOrganizePlanImplementation false true true = true := by decide
example : mayOrganizePlanImplementation false true false = false := by decide
```

</details>

> 第七条　鼓励、支持单位和个人参与松材线虫病防治工作。
> 对在松材线虫病防治工作中及时报告疫情或者做出显著成绩的单位和个人，按照有关规定给予奖励。

[第 7 条 · 奖励条件 · 查看 Lean 形式化](池州市松材线虫病防治条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励条件。单位或个人及时报告疫情或作出显著成绩的，按照有关规定给予奖励。 -/
def eligibleForReward (unitOrIndividual timelyReport notableContribution : Bool) : Bool :=
  unitOrIndividual && (timelyReport || notableContribution)

theorem eligibleForRewardPositive : eligibleForReward true false true = true := by decide

example : eligibleForReward true false true = true := by decide
example : eligibleForReward true false false = false := by decide
```

</details>

> 第九条　有关单位应当按照规定，开展松材线虫病疫情调查，及时向所在地林业行政主管部门报告疫情调查情况：
> （一）国有林场负责其经营管理的松科植物及其制品的疫情调查；
> （二）乡镇人民政府、街道办事处负责辖区内集体和个人所有的松科植物及其制品的疫情调查；
> （三）各类开发区、自然保护地管理机构负责其管理范围内的松科植物及其制品的疫情调查；
> （四）城市园林绿化部门负责城市公共绿化范围内的松科植物及其制品的疫情调查；
> （五）交通运输、铁路部门配合公路、铁路用地范围内的松科植物及其制品的疫情调查。

[第 9 条 · 调查情况报告 · 查看 Lean 形式化](池州市松材线虫病防治条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查情况报告。有调查职责的单位应及时向所在地林业行政主管部门报告调查情况。 -/
def surveyReportComplies (hasSurveyDuty timely filedWithLocalForestryAuthority : Bool) : Bool :=
  !hasSurveyDuty || (timely && filedWithLocalForestryAuthority)

theorem surveyReportCompliesPositive : surveyReportComplies true true true = true := by decide

example : surveyReportComplies true true true = true := by decide
example : surveyReportComplies true true false = false := by decide
```

</details>

> 第十三条　公路、铁路、水运、邮政、民航和其他从事运输的单位或者个人承运或者邮寄松科植物及其制品，应当凭《植物检疫证书》办理运递手续，无《植物检疫证书》或者货证不符的，不得运递。

[第 13 条 · 运递证件 · 查看 Lean 形式化](池州市松材线虫病防治条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运递证件。对条文所列货物办理运递须有植物检疫证书且货证相符。 -/
def mayProcessConsignment (certificatePresent consignmentMatches : Bool) : Bool :=
  certificatePresent && consignmentMatches

theorem mayProcessConsignmentPositive : mayProcessConsignment true true = true := by decide

example : mayProcessConsignment true true = true := by decide
example : mayProcessConsignment true false = false := by decide
```

</details>

> 第十五条　单位或者个人在松林及周边实施工程作业，如有使用松科植物及其制品承载、包装、铺垫、支撑、加固设施设备等情形的，应当事先将施工方案以及材料使用情况报送当地林检机构，林检机构应当依法进行松材线虫病检疫检查、查看有关资料和采样检验。

[第 15 条 · 事先报送 · 查看 Lean 形式化](池州市松材线虫病防治条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事先报送。在松林及周边工程使用条文所列材料时，应事先向当地林检机构报送施工方案和材料使用情况。 -/
def advanceFilingComplies (nearPineForest coveredMaterials filedPlanInAdvance filedMaterialUseInAdvance : Bool) : Bool :=
  !(nearPineForest && coveredMaterials) || (filedPlanInAdvance && filedMaterialUseInAdvance)

theorem advanceFilingCompliesPositive : advanceFilingComplies true true true true = true := by decide

example : advanceFilingComplies true true true true = true := by decide
example : advanceFilingComplies true true true false = false := by decide
```

</details>

> 第二十三条　本条例所称松材线虫病，是指通过松褐天牛等媒介昆虫携带松材线虫侵入感染松科植物而造成的一种毁灭性病害。
> 松科植物及其制品，是指可能感染松材线虫病或者被媒介昆虫寄生的树木及其制品，但不含经高温、高压等工艺处理的刨花板、纤维板。
> 疫木，是指松材线虫病疫区内未经除害处理的松科植物及其制品或者疫区外染疫的松科植物及其制品。
> 疫区，是指依照有关法律法规划定和公布的，以县级行政区为单位的松材线虫病发生区。
> 重点区域，是指经省人民政府划定并公布，需要特别保护的重点生态功能区。

[第 23 条 · 重点区域定义 · 查看 Lean 形式化](池州市松材线虫病防治条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点区域定义。重点区域由省人民政府划定并公布，且为需要特别保护的重点生态功能区。 -/
def isKeyProtectionArea (designatedByProvince announcedByProvince keyEcologicalFunction needsSpecialProtection : Bool) : Bool :=
  designatedByProvince && announcedByProvince && keyEcologicalFunction && needsSpecialProtection

theorem isKeyProtectionAreaPositive : isKeyProtectionArea true true true true = true := by decide

example : isKeyProtectionArea true true true true = true := by decide
example : isKeyProtectionArea true false true true = false := by decide
```

</details>

### [池州市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b)

索引公布日 2024-08-12，施行日 2024-09-01。

> 第十三条　下列时段为禁采期：
> （一）汛期；
> （二）河道达到或者超过警戒水位、汛限水位时；
> （三）法律、法规规定的其他时段。

[第 13 条 · 禁采期 · 查看 Lean 形式化](池州市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁采期。汛期、河道达到或超过警戒水位或汛限水位的时段，以及法规另定时段，均属于禁采期 -/
def prohibitedMiningPeriod (floodSeason otherStatutoryPeriod : Prop)
    (level warningLevel floodLimit : Int) : Prop :=
  floodSeason ∨ warningLevel ≤ level ∨ floodLimit ≤ level ∨ otherStatutoryPeriod

theorem thresholdSufficesForProhibitedPeriod (level warningLevel floodLimit : Int)
    (reached : warningLevel ≤ level ∨ floodLimit ≤ level) :
    prohibitedMiningPeriod False False level warningLevel floodLimit := by
  rcases reached with warning | limit
  · exact Or.inr (Or.inl warning)
  · exact Or.inr (Or.inr (Or.inl limit))

example : prohibitedMiningPeriod False False 10 10 12 := by
  unfold prohibitedMiningPeriod
  decide

example : ¬ prohibitedMiningPeriod False False 9 10 12 := by
  unfold prohibitedMiningPeriod
  decide
```

</details>

> 第三十八条　从事违法采砂、运砂活动的单位或者个人拒不接受处理或者逃离现场的，有关部门有权将采砂船舶、设备、工具或者违法运砂工具拖至指定地点停放，并依法处理，因此发生的费用由责任者承担。

[第 38 条 · 拒不接受处理或逃离时的拖移权限 · 查看 Lean 形式化](池州市河道采砂管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不接受处理或逃离时的拖移权限。行为人从事违法采砂或运砂且拒不接受处理或逃离现场时，有关部门可依法拖移条文列举的物品 -/
def mayTowListedEquipment (illegalMining illegalTransport refusedHandling fled : Bool) :
    Bool :=
  (illegalMining || illegalTransport) && (refusedHandling || fled)

theorem illegalTransportAndDepartureAllowTow (illegalMining refusedHandling : Bool) :
    mayTowListedEquipment illegalMining true refusedHandling true = true := by
  simp [mayTowListedEquipment]

example : mayTowListedEquipment true false true false = true := by decide
example : mayTowListedEquipment false true false false = false := by decide
```

</details>

### [池州市燃放经营烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369)

索引公布日 2018-10-18，施行日 2019-01-01。

> 第一条　为了保障公共安全和人身、财产安全，减少环境污染，根据《烟花爆竹安全管理条例》和有关法律、行政法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在保障公共安全和人身、财产安全，并减少环境污染。 -/
def servesStatedPurposes (publicSafety personalSafety propertySafety reducesPollution : Bool) : Bool :=
  publicSafety && personalSafety && propertySafety && reducesPollution

theorem servesStatedPurposesPositive : servesStatedPurposes true true true true = true := by decide

example : servesStatedPurposes true true true true = true := by decide
example : servesStatedPurposes true true true false = false := by decide
```

</details>

> 第二条　本条例适用于本行政区域内燃放和经营烟花爆竹的活动。

[第 2 条 · 适用范围 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市行政区域内燃放或经营烟花爆竹的活动适用本条例。 -/
def appliesToFireworksActivity (withinMunicipality discharge business : Bool) : Bool :=
  withinMunicipality && (discharge || business)

theorem appliesToFireworksActivityPositive : appliesToFireworksActivity true false true = true := by decide

example : appliesToFireworksActivity true false true = true := by decide
example : appliesToFireworksActivity false true true = false := by decide
```

</details>

> 第五条　以下区域禁止燃放烟花爆竹：长江以南，九华河以西，沪渝高速公路和白洋河、宁安铁路以北，秋浦河以东的中心城区区域。包括老城区、经济技术开发区、高新区，以及江南产业集中区、教育园区、平天湖风景区管委会所辖区域、杏花村文化旅游区一期等建成区。具体范围是池阳街道、秋浦街道、清风街道、杏花村街道、江口街道所辖的全部区域，清溪街道、马衙街道、梅龙街道所辖的部分区域。

[第 5 条 · 法定禁放区域 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定禁放区域。列明的五个街道全域及另外三个街道纳入中心城区禁放范围的部分为禁放区域。 -/
def isStatutoryRestrictedArea (entireStreetListed withinListedPartOfOtherStreet : Bool) : Bool :=
  entireStreetListed || withinListedPartOfOtherStreet

theorem isStatutoryRestrictedAreaPositive : isStatutoryRestrictedArea false true = true := by decide

example : isStatutoryRestrictedArea false true = true := by decide
example : isStatutoryRestrictedArea false false = false := by decide
```

</details>

> 第六条　禁放区域外，下列场所禁止燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位；
> （三）车站、码头、机场等交通枢纽以及城市主干道、铁路线路安全保护区；
> （四）易燃易爆物品生产、储存单位；
> （五）输变电设施安全保护区；
> （六）军事设施安全保护区；
> （七）医疗机构、幼儿园、学校、养老机构；
> （八）风景名胜区、公园；
> （九）山林、绿地、苗圃等重点防火区；
> （十）商场、集贸市场、公共文化活动场所、宗教活动场所等人员密集场所；
> （十一）殡仪馆、公墓等公共祭扫场所非指定地点。

[第 6 条 · 禁放场所 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放场所。在第五条禁放区域之外，国家机关办公场所、文物保护单位等法定场所同样禁放。本模型取其中两类。 -/
def prohibitedAtSelectedSites (outsideRestrictedArea governmentOffice protectedHeritageSite : Bool) : Bool :=
  outsideRestrictedArea && (governmentOffice || protectedHeritageSite)

theorem prohibitedAtSelectedSitesPositive : prohibitedAtSelectedSites true false true = true := by decide

example : prohibitedAtSelectedSites true false true = true := by decide
example : prohibitedAtSelectedSites true false false = false := by decide
```

</details>

> 第七条　市和县、区人民政府可以根据本行政区域的实际情况，在第五条和第六条规定的禁放区域和场所外，确定限制或者禁止燃放烟花爆竹的区域、时间、场所，并向社会公告。
> 有关单位应当在禁放场所设置明显的禁止燃放烟花爆竹警示标志。

[第 7 条 · 增设限制公告 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增设限制公告。市和县、区人民政府在既有法定范围外确定新增禁限放措施的，应向社会公告。 -/
def additionalRestrictionNoticeRequired (competentGovernment outsideExistingAreas addedRestriction : Bool) : Bool :=
  competentGovernment && outsideExistingAreas && addedRestriction

theorem additionalRestrictionNoticeRequiredPositive : additionalRestrictionNoticeRequired true true true = true := by decide

example : additionalRestrictionNoticeRequired true true true = true := by decide
example : additionalRestrictionNoticeRequired true false true = false := by decide
```

</details>

> 第八条　重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹。
> 市人民政府应当通过多种形式及时发布重污染天气预警，提示在此期间禁止燃放烟花爆竹。

[第 8 条 · 重污染预警 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染预警。重污染天气预警期间本市全域禁放。 -/
def pollutionWarningBan (insideMunicipality warningInEffect : Bool) : Bool :=
  insideMunicipality && warningInEffect

theorem pollutionWarningBanPositive : pollutionWarningBan true true = true := by decide

example : pollutionWarningBan true true = true := by decide
example : pollutionWarningBan true false = false := by decide
```

</details>

> 第九条　燃放烟花爆竹应当遵守下列安全规定：
> （一）不得向行人、车辆、建筑物、构筑物等投掷烟花爆竹；
> （二）不得妨碍行人、车辆安全通行和影响交通秩序；
> （三）不得在建筑物、构筑物内燃放或者从阳台、窗户向外抛掷烟花爆竹；
> （四）未经许可不得燃放专业燃放类烟花爆竹；
> （五）不得采用其他危害公共安全和人身、财产安全的方式燃放。

[第 9 条 · 专业类燃放许可 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业类燃放许可。未经许可不得燃放专业燃放类烟花爆竹。 -/
def professionalPermitConditionMet (professionalCategory permitHeld : Bool) : Bool :=
  !professionalCategory || permitHeld

theorem professionalPermitConditionMetPositive : professionalPermitConditionMet true true = true := by decide

example : professionalPermitConditionMet true true = true := by decide
example : professionalPermitConditionMet true false = false := by decide
```

</details>

> 第十条　经营烟花爆竹应当依法取得许可，经营的烟花爆竹应当符合国家或者行业标准。
> 禁止在禁放区域和禁放场所经营烟花爆竹。

[第 10 条 · 经营条件 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营条件。经营烟花爆竹须有许可、产品符合国家或行业标准且地点不在禁放区域或场所。 -/
def fireworksBusinessComplies (licensed nationalStandard industryStandard prohibitedArea prohibitedSite : Bool) : Bool :=
  licensed && (nationalStandard || industryStandard) && !prohibitedArea && !prohibitedSite

theorem fireworksBusinessCompliesPositive : fireworksBusinessComplies true false true false false = true := by decide

example : fireworksBusinessComplies true false true false false = true := by decide
example : fireworksBusinessComplies true true false false true = false := by decide
```

</details>

> 第十一条　禁止经营者在烟花爆竹经营许可证载明的场所以外储存烟花爆竹。
> 烟花爆竹零售经营者存放的烟花爆竹数量不得超过零售许可证载明的数量。

[第 11 条 · 经营储存条件 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营储存条件。储存地点须载明于许可证，零售经营者存放量还不得超过零售许可证载明的数量。 -/
def fireworksStorageComplies (listedSite retail : Bool) (quantity licensedLimit : Nat) : Bool :=
  listedSite && (!retail || decide (quantity ≤ licensedLimit))

theorem fireworksStorageCompliesPositive : fireworksStorageComplies true true 10 10 = true := by decide

example : fireworksStorageComplies true true 10 10 = true := by decide
example : fireworksStorageComplies true true 11 10 = false := by decide
```

</details>

> 第十二条　烟花爆竹的批发企业、零售经营者应当如实记录烟花爆竹经营信息。

[第 12 条 · 如实记录 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 如实记录。批发企业和零售经营者应如实记录经营信息。 -/
def businessRecordingComplies (wholesaler retailer truthfulRecord : Bool) : Bool :=
  !(wholesaler || retailer) || truthfulRecord

theorem businessRecordingCompliesPositive : businessRecordingComplies false true true = true := by decide

example : businessRecordingComplies false true true = true := by decide
example : businessRecordingComplies false true false = false := by decide
```

</details>

> 第十三条　本市各级人民政府及有关部门、街道办事处、居民委员会、村民委员会，以及企事业单位、社会团体等单位，应当开展烟花爆竹管理的宣传教育活动，并在重大节日期间加大对烟花爆竹管理的宣传力度。
> 广播、电视、报刊、互联网等媒体，应当开展烟花爆竹安全管理公益性宣传工作。
> 监护人应当对无民事行为能力人、限制民事行为能力人进行燃放烟花爆竹的教育和监管。

[第 13 条 · 公益宣传 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益宣传。广播、电视、报刊和互联网等媒体承担烟花爆竹安全管理公益宣传工作。 -/
def publicityDutyComplies (mediaOutlet publicInterestEducation : Bool) : Bool :=
  !mediaOutlet || publicInterestEducation

theorem publicityDutyCompliesPositive : publicityDutyComplies true true = true := by decide

example : publicityDutyComplies true true = true := by decide
example : publicityDutyComplies true false = false := by decide
```

</details>

> 第二十二条　本条例自2019年1月1日起施行。
> PAGE
> — 2 —

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](池州市燃放经营烟花爆竹管理条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日编码核验2019年1月1日及其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasReachedFireworksCommencement (date : Nat) : Bool :=
  decide (20190101 ≤ date)

theorem hasReachedFireworksCommencementPositive : hasReachedFireworksCommencement 20190101 = true := by decide

example : hasReachedFireworksCommencement 20190101 = true := by decide
example : hasReachedFireworksCommencement 20181231 = false := by decide
```

</details>

### [池州市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167)

索引公布日 2023-10-07，施行日 2023-11-01。

> 第一条　为了加强爱国卫生工作，提升公众健康水平，推进健康池州建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](池州市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在加强爱国卫生工作，提升公众健康水平并推进健康池州建设。 -/
def patrioticHealthPurpose (strengthensWork improvesPublicHealth advancesHealthyChizhou : Bool) : Bool :=
  strengthensWork && improvesPublicHealth && advancesHealthyChizhou

theorem patrioticHealthPurposePositive : patrioticHealthPurpose true true true = true := by decide

example : patrioticHealthPurpose true true true = true := by decide
example : patrioticHealthPurpose true true false = false := by decide
```

</details>

> 第五条　市和县、区人民政府爱国卫生运动委员会（以下简称爱卫会）在本级人民政府领导下，负责组织协调本行政区域内的爱国卫生工作。
> 爱卫会下设办公室，负责日常工作。办公室设在同级卫生健康主管部门。

[第 5 条 · 爱卫会办公室 · 查看 Lean 形式化](池州市爱国卫生条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱卫会办公室。爱卫会办公室设在同级卫生健康主管部门并负责日常工作。 -/
def committeeOfficeArranged (locatedAtSameLevelHealthDepartment handlesDailyWork : Bool) : Bool :=
  locatedAtSameLevelHealthDepartment && handlesDailyWork

theorem committeeOfficeArrangedPositive : committeeOfficeArranged true true = true := by decide

example : committeeOfficeArranged true true = true := by decide
example : committeeOfficeArranged false true = false := by decide
```

</details>

> 第八条　每年四月为爱国卫生月，集中开展健康知识科普、病媒生物防治等群众性爱国卫生活动以及血吸虫病等地方病防治宣传工作。

[第 8 条 · 爱国卫生月 · 查看 Lean 形式化](池州市爱国卫生条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生月。每年四月为爱国卫生月。 -/
def isPatrioticHealthMonth (month : Nat) : Bool :=
  decide (month = 4)

theorem isPatrioticHealthMonthPositive : isPatrioticHealthMonth 4 = true := by decide

example : isPatrioticHealthMonth 4 = true := by decide
example : isPatrioticHealthMonth 3 = false := by decide
```

</details>

> 第十二条　市和县、区人民政府应当制定病媒生物预防控制工作计划，统一开展以环境治理为主、药物控制等为辅的病媒生物预防控制工作，实施病媒生物监测和预防控制效果评估。
> 卫生健康主管部门应当建立病媒生物监测网络，加强预防控制技术指导，定期报告监测结果。
> 机关、社会团体、企业事业单位和其他组织应当采取有效措施治理病媒生物孳生地，将病媒生物密度控制在国家规定的标准范围内。

[第 12 条 · 工作计划和定期报告 · 查看 Lean 形式化](池州市爱国卫生条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作计划和定期报告。市和县、区人民政府制定工作计划，卫生健康主管部门定期报告监测结果。 -/
def planningAndReportingDutiesMet (governmentPlan regularReportsByHealthAuthority : Bool) : Bool :=
  governmentPlan && regularReportsByHealthAuthority

theorem planningAndReportingDutiesMetPositive : planningAndReportingDutiesMet true true = true := by decide

example : planningAndReportingDutiesMet true true = true := by decide
example : planningAndReportingDutiesMet true false = false := by decide
```

</details>

> 第十七条　市和县、区人民政府应当持续推进无烟机关、无烟医院、无烟学校等无烟环境建设，开展吸烟危害和控制吸烟宣传教育，严格实施公共场所、区域内禁止吸烟。禁止吸烟的公共场所、区域，按照国家和省有关规定执行。

[第 17 条 · 公共场所禁烟 · 查看 Lean 形式化](池州市爱国卫生条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所禁烟。公共场所和区域的禁烟范围按照国家和省有关规定认定。 -/
def smokingIsProhibitedInPublicArea (publicPlaceOrArea designatedUnderApplicableRules : Bool) : Bool :=
  publicPlaceOrArea && designatedUnderApplicableRules

theorem smokingIsProhibitedInPublicAreaPositive : smokingIsProhibitedInPublicArea true true = true := by decide

example : smokingIsProhibitedInPublicArea true true = true := by decide
example : smokingIsProhibitedInPublicArea true false = false := by decide
```

</details>

> 第二十条　爱卫会对违反本条例规定的单位，应当督促其改正；拒不改正的，予以通报批评。

[第 20 条 · 拒不改正的处理 · 查看 Lean 形式化](池州市爱国卫生条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正的处理。爱卫会应督促违规单位改正，单位拒不改正时予以通报批评。 -/
def publicCriticismRequired (unitViolated ordinanceCorrectionUrged refusesCorrection : Bool) : Bool :=
  unitViolated && ordinanceCorrectionUrged && refusesCorrection

theorem publicCriticismRequiredPositive : publicCriticismRequired true true true = true := by decide

example : publicCriticismRequired true true true = true := by decide
example : publicCriticismRequired true true false = false := by decide
```

</details>

> 第二十三条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传染给人的蚊、蝇、蟑螂、鼠和省级以上爱卫会规定的其他病媒生物。

[第 23 条 · 病媒生物定义 · 查看 Lean 形式化](池州市爱国卫生条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病媒生物定义。可从人或其他动物将病原体传染给人的蚊蝇蟑螂鼠，以及符合条件且由省级以上爱卫会规定的其他病媒生物。 -/
inductive VectorType where
  | mosquito | fly | cockroach | rodent | other
def chizhouDiseaseVector (kind : VectorType) (transmitsToPeople fromHumanOrOtherAnimal
    designatedByProvincialOrHigherCommittee : Bool) : Bool :=
  transmitsToPeople && fromHumanOrOtherAnimal && match kind with
  | .other => designatedByProvincialOrHigherCommittee
  | _ => true
theorem otherVectorCommitteeDesignationIff (transmitsToPeople fromHumanOrOtherAnimal designation : Bool) :
    chizhouDiseaseVector .other transmitsToPeople fromHumanOrOtherAnimal designation = true ↔
    transmitsToPeople = true ∧ fromHumanOrOtherAnimal = true ∧ designation = true := by
  simp [chizhouDiseaseVector, Bool.and_eq_true, and_assoc]
example : chizhouDiseaseVector .mosquito true true false = true := by decide
example : chizhouDiseaseVector .other true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [池州市九华黄精产业发展条例](原文/池州市九华黄精产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [7](池州市九华黄精产业发展条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 如实提供](条文补录1201.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L24) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L32) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L36) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 22 条 · 法律法规转致](条文补录1001.lean#L13) · [第 23 条 · 何时开始施行](条文补录001.lean#L14) |
| [池州市人民代表大会及其常务委员会立法程序规定](原文/池州市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4) | 28 | [1](池州市人民代表大会及其常务委员会立法程序规定.lean#L11) · [2](池州市人民代表大会及其常务委员会立法程序规定.lean#L24) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 13 条 · 过半数](条文补录101.lean#L13) · [第 14 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L28) · [第 16 条 · 过半数](条文补录101.lean#L26) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [18](池州市人民代表大会及其常务委员会立法程序规定.lean#L37) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 20 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 21 条 · 期限余量](数值规则.lean#L11) · [第 22 条 · 日数余量](条文补录001.lean#L27) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 决定审批主体](条文补录2201.lean#L25) · [第 25 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 26 条 · 过半数](条文补录101.lean#L42) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 何时开始施行](条文补录001.lean#L41) |
| [池州市住宅小区物业管理条例](原文/池州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 5 条 · 分项义务](条文补录301.lean#L46) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 分项义务](条文补录301.lean#L72) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L43) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 12 条 · 期限余量](数值规则.lean#L38) · [第 13 条 · 日数余量](条文补录001.lean#L54) · [第 14 条 · 日数余量](条文补录001.lean#L69) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 16 条 · 分项义务](条文补录301.lean#L95) · [第 17 条 · 禁止行为](条文补录001.lean#L84) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 义务限定核对·接收方](条文补录10001.lean#L12) · [20](池州市住宅小区物业管理条例.lean#L11) · [第 21 条 · 数量上限](条文补录101.lean#L67) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 24 条 · 数量上限](条文补录101.lean#L80) · [第 25 条 · 日数余量](条文补录001.lean#L106) · [第 26 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 27 条 · 组织实施主体](条文补录2201.lean#L51) · [第 28 条 · 义务](行为规范001.lean#L47) · [第 29 条 · 并列义务](条文补录401.lean#L41) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 书面方式](条文补录1201.lean#L52) · [第 32 条 · 义务](行为规范001.lean#L51) · [第 33 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 34 条 · 清单义务适用](条文补录2001.lean#L13) · [第 35 条 · 分项禁止](条文补录301.lean#L120) · [第 36 条 · 主体许可行为](条文补录901.lean#L12) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 38 条 · 阶段义务](条文补录501.lean#L28) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L27) · [40](池州市住宅小区物业管理条例.lean#L35) · [第 41 条 · 义务](行为规范001.lean#L55) · [第 42 条 · 义务](行为规范001.lean#L59) · [第 43 条 · 数量上限](条文补录101.lean#L92) · [第 44 条 · 分句条件义务](条文补录601.lean#L40) · [第 45 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 46 条 · 分项禁止](条文补录301.lean#L145) · [第 47 条 · 分句条件义务](条文补录601.lean#L53) · [第 48 条 · 履行方式限定核对](条文补录15001.lean#L10) · [第 49 条 · 可选行为及其限定核对](条文补录14802.lean#L12) · [第 50 条 · 义务](行为规范001.lean#L63) · [第 51 条 · 限定方式与禁止行为](条文补录13801.lean#L11) · [第 52 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 53 条 · 罚款区间](条文补录001.lean#L120) · [第 54 条 · 罚款区间](条文补录001.lean#L137) · [第 55 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 56 条 · 法律法规转致](条文补录1001.lean#L26) · [第 57 条 · 何时开始施行](条文补录14202.lean#L14) |
| [池州市养犬管理条例](原文/池州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 主体权利行使](条文补录901.lean#L25) · [9](池州市养犬管理条例.lean#L85) · [第 10 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L30) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 日数余量](条文补录001.lean#L214) · [第 13 条 · 全部条件](条文补录001.lean#L230) · [第 14 条 · 全部条件](条文补录001.lean#L247) · [第 15 条 · 日数余量](条文补录001.lean#L265) · [第 16 条 · 任一情形](条文补录001.lean#L278) · [第 17 条 · 任一情形](条文补录001.lean#L295) · [18](池州市养犬管理条例.lean#L117) · [第 19 条 · 义务](行为规范001.lean#L85) · [第 20 条 · 禁止行为](条文补录001.lean#L311) · [第 21 条 · 条件义务](条文补录401.lean#L67) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 23 条 · 分项义务](条文补录301.lean#L224) · [第 24 条 · 条件义务](条文补录401.lean#L80) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 26 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 27 条 · 层级履行核对](条文补录4701.lean#L13) · [第 28 条 · 期限余量](数值规则.lean#L65) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [31](池州市养犬管理条例.lean#L11) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 33 条 · 罚款区间](条文补录001.lean#L332) · [第 34 条 · 罚款区间](条文补录001.lean#L345) · [第 35 条 · 罚款区间](条文补录001.lean#L358) · [36](池州市养犬管理条例.lean#L35) · [第 37 条 · 罚款区间](条文补录001.lean#L372) · [第 38 条 · 罚款区间](条文补录001.lean#L385) · [第 39 条 · 罚款区间](条文补录001.lean#L399) · [第 40 条 · 倍数罚款](条文补录101.lean#L130) · [第 41 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 42 条 · 任一情形](条文补录001.lean#L412) · [第 43 条 · 法律法规转致](条文补录1001.lean#L52) · [第 44 条 · 日数余量](条文补录001.lean#L429) · [第 45 条 · 何时开始施行](条文补录14202.lean#L28) |
| [池州市农村供水条例](原文/池州市农村供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L92) · [第 7 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [9](池州市农村供水条例.lean#L11) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 11 条 · 分句条件义务](条文补录601.lean#L105) · [第 12 条 · 义务](行为规范001.lean#L96) · [第 13 条 · 分句条件义务](条文补录601.lean#L118) · [第 14 条 · 明确事项核对](条文补录3001.lean#L25) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 16 条 · 义务](行为规范001.lean#L100) · [第 17 条 · 提前量](条文补录101.lean#L144) · [第 18 条 · 按时办理](条文补录1201.lean#L65) · [第 19 条 · 义务](行为规范001.lean#L104) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 22 条 · 罚款区间](数值规则.lean#L80) · [第 23 条 · 罚款区间](条文补录001.lean#L442) · [第 24 条 · 罚款区间](条文补录001.lean#L455) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 26 条 · 法律法规转致](条文补录1001.lean#L65) · [第 27 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 28 条 · 何时开始施行](条文补录001.lean#L469) |
| [池州市农村村民住房建设管理条例](原文/池州市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 并列义务](条文补录401.lean#L106) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L111) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 13 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 14 条 · 任一情形](条文补录001.lean#L482) · [第 15 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 任一情形](条文补录001.lean#L499) · [第 19 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 20 条 · 数量上限](条文补录101.lean#L157) · [第 21 条 · 任一情形](条文补录001.lean#L517) · [第 22 条 · 工作日数余量](条文补录001.lean#L534) · [第 23 条 · 数量上限](条文补录101.lean#L169) · [第 24 条 · 义务](行为规范001.lean#L115) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 26 条 · 条件义务](条文补录401.lean#L132) · [第 27 条 · 期限余量](数值规则.lean#L93) · [第 28 条 · 制定编制主体](条文补录2201.lean#L64) · [第 29 条 · 支持事项](条文补录1501.lean#L54) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 31 条 · 阶段义务](条文补录501.lean#L41) · [第 32 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 33 条 · 义务](行为规范001.lean#L119) · [第 34 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L123) · [第 36 条 · 义务](行为规范001.lean#L127) · [37](池州市农村村民住房建设管理条例.lean#L11) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 41 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 42 条 · 何时开始施行](条文补录14401.lean#L28) |
| [池州市古建筑保护条例](原文/池州市古建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 村居委员会职责](条文补录701.lean#L66) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 办理程度核对](条文补录2501.lean#L52) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 周期办理](条文补录1201.lean#L78) · [第 13 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 15 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 16 条 · 工作日数余量](条文补录001.lean#L548) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 18 条 · 编制文件](条文补录1601.lean#L51) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 20 条 · 分项义务](条文补录301.lean#L246) · [第 21 条 · 制定文件](条文补录1601.lean#L64) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 23 条 · 立即办理](条文补录1201.lean#L91) · [24](池州市古建筑保护条例.lean#L11) · [第 25 条 · 鼓励事项](条文补录1501.lean#L68) · [第 26 条 · 义务](行为规范001.lean#L134) · [第 27 条 · 义务](行为规范001.lean#L138) · [第 28 条 · 禁止行为](条文补录001.lean#L562) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 32 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 33 条 · 鼓励事项](条文补录1501.lean#L82) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 35 条 · 罚款区间](条文补录001.lean#L583) · [第 36 条 · 罚款区间](条文补录001.lean#L596) · [第 37 条 · 罚款区间](条文补录001.lean#L610) · [第 38 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 39 条 · 法律法规转致](条文补录1001.lean#L91) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 41 条 · 何时开始施行](条文补录14202.lean#L42) |
| [池州市城市管理条例](原文/池州市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 并列行为核对](条文补录2301.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 7 条 · 职责分工事项](条文补录801.lean#L101) · [8](池州市城市管理条例.lean#L11) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 10 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 11 条 · 完整引文语境下的行使权利](条文补录17801.lean#L29) · [第 12 条 · 义务](行为规范001.lean#L145) · [第 13 条 · 分句条件义务](条文补录601.lean#L144) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 15 条 · 标准规范核对](条文补录1401.lean#L39) · [第 16 条 · 分项义务](条文补录301.lean#L265) · [第 17 条 · 清单义务适用](条文补录2001.lean#L27) · [第 18 条 · 并列义务](条文补录401.lean#L145) · [第 19 条 · 清单义务适用](条文补录2001.lean#L41) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 21 条 · 禁止行为](条文补录001.lean#L623) · [第 22 条 · 清单义务适用](条文补录2001.lean#L55) · [第 23 条 · 清单义务适用](条文补录2001.lean#L69) · [第 24 条 · 清单义务适用](条文补录2001.lean#L83) · [第 25 条 · 清单义务适用](条文补录2001.lean#L97) · [第 26 条 · 禁止行为](条文补录001.lean#L640) · [第 27 条 · 禁止行为](条文补录001.lean#L660) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 30 条 · 并列义务](条文补录401.lean#L158) · [第 31 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L64) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 34 条 · 层级权限核对](条文补录4701.lean#L28) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 36 条 · 禁止行为](条文补录001.lean#L681) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 38 条 · 各级职责](条文补录701.lean#L79) · [第 39 条 · 阶段义务](条文补录501.lean#L54) · [第 40 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 43 条 · 加强工作](条文补录1701.lean#L51) · [第 44 条 · 会同办理](条文补录1201.lean#L104) · [第 45 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 46 条 · 及时办理](条文补录1201.lean#L117) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 48 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 49 条 · 清单许可适用](条文补录2001.lean#L111) · [第 50 条 · 条件义务](条文补录401.lean#L171) · [51](池州市城市管理条例.lean#L27) · [第 52 条 · 义务](行为规范001.lean#L149) · [第 53 条 · 条件义务](条文补录401.lean#L184) · [第 54 条 · 并列行为核对](条文补录2301.lean#L26) · [第 55 条 · 义务](行为规范001.lean#L153) · [第 56 条 · 义务](行为规范001.lean#L157) · [第 57 条 · 罚款区间](条文补录001.lean#L702) · [第 58 条 · 罚款区间](条文补录001.lean#L716) · [第 59 条 · 罚款区间](条文补录001.lean#L730) · [第 60 条 · 罚款区间](数值规则.lean#L106) · [第 61 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 62 条 · 法律法规转致](条文补录1001.lean#L104) · [第 63 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 64 条 · 何时开始施行](条文补录14202.lean#L56) |
| [池州市居家养老服务条例](原文/池州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L285) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 9 条 · 及时办理](条文补录1201.lean#L130) · [第 10 条 · 义务](行为规范001.lean#L164) · [11](池州市居家养老服务条例.lean#L11) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 禁止](行为规范001.lean#L168) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 18 条 · 并列三项任务](条文补录1101.lean#L78) · [第 19 条 · 并列两项任务](条文补录1101.lean#L91) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 21 条 · 义务](行为规范001.lean#L172) · [第 22 条 · 并列两项任务](条文补录1101.lean#L104) · [第 23 条 · 并列行为核对](条文补录2301.lean#L40) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 26 条 · 并列两项任务](条文补录1101.lean#L117) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 28 条 · 并列两项任务](条文补录1101.lean#L130) · [第 29 条 · 并列两项任务](条文补录1101.lean#L143) · [第 30 条 · 并列两项任务](条文补录1101.lean#L156) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 34 条 · 并列四项任务](条文补录1101.lean#L169) · [第 35 条 · 义务](行为规范001.lean#L176) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 38 条 · 法律法规转致](条文补录1001.lean#L130) · [39](施行日期.lean#L1) |
| [池州市文明行为促进条例](原文/池州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L301) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [4](池州市文明行为促进条例.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 7 条 · 办理程度核对](条文补录2501.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L183) · [第 9 条 · 分项义务](条文补录301.lean#L318) · [第 10 条 · 清单禁止适用](条文补录2001.lean#L125) · [第 11 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 12 条 · 首项核对政策支持](条文补录17501.lean#L75) · [第 13 条 · 并列两项任务](条文补录1101.lean#L182) · [14](池州市文明行为促进条例.lean#L39) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 支持事项](条文补录1501.lean#L96) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 19 条 · 鼓励事项](条文补录1501.lean#L110) · [第 20 条 · 鼓励事项](条文补录1501.lean#L124) · [第 21 条 · 办理程度核对](条文补录2501.lean#L104) · [第 22 条 · 加强工作](条文补录1701.lean#L64) · [第 23 条 · 组织开展职责核对](条文补录2801.lean#L39) · [第 24 条 · 义务](行为规范001.lean#L187) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 27 条 · 村居委员会职责](条文补录701.lean#L144) · [第 28 条 · 主体权利行使](条文补录901.lean#L51) · [第 29 条 · 罚款区间](数值规则.lean#L119) · [第 30 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 32 条 · 法律法规转致](条文补录1001.lean#L143) · [第 33 条 · 何时开始施行](条文补录14202.lean#L70) |
| [池州市松材线虫病防治条例](原文/池州市松材线虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710) | 24 | [1](池州市松材线虫病防治条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L363) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [4](池州市松材线虫病防治条例.lean#L24) · [5](池州市松材线虫病防治条例.lean#L39) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [7](池州市松材线虫病防治条例.lean#L53) · [第 8 条 · 条件义务](条文补录401.lean#L210) · [9](池州市松材线虫病防治条例.lean#L67) · [第 10 条 · 义务](行为规范001.lean#L194) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 条件义务](条文补录401.lean#L223) · [13](池州市松材线虫病防治条例.lean#L85) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L82) · [15](池州市松材线虫病防治条例.lean#L98) · [第 16 条 · 及时办理](条文补录1201.lean#L143) · [第 17 条 · 责令事项核对](条文补录2601.lean#L26) · [第 18 条 · 罚款区间](条文补录001.lean#L743) · [第 19 条 · 罚款区间](条文补录001.lean#L757) · [第 20 条 · 罚款区间](数值规则.lean#L146) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 22 条 · 法律行政法规转致](条文补录1001.lean#L169) · [23](池州市松材线虫病防治条例.lean#L111) · [第 24 条 · 何时开始施行](条文补录001.lean#L770) |
| [池州市河道采砂管理条例](原文/池州市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L379) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 6 条 · 职责分工事项](条文补录801.lean#L161) · [第 7 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 9 条 · 征求职责核对](条文补录2801.lean#L65) · [第 10 条 · 办理程度核对](条文补录2501.lean#L143) · [第 11 条 · 分项义务](条文补录301.lean#L398) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [13](池州市河道采砂管理条例.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 17 条 · 分项义务](条文补录301.lean#L423) · [第 18 条 · 组织实施主体](条文补录2201.lean#L90) · [第 19 条 · 条件义务](条文补录401.lean#L236) · [第 20 条 · 数量上限](条文补录101.lean#L180) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 23 条 · 分项义务](条文补录301.lean#L449) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 25 条 · 条件义务](条文补录401.lean#L249) · [第 26 条 · 并列行为核对](条文补录2301.lean#L54) · [第 27 条 · 义务与禁止](条文补录601.lean#L170) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 29 条 · 清单许可适用](条文补录2001.lean#L139) · [第 30 条 · 两项禁止](条文补录601.lean#L196) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 32 条 · 明示主体的整句选择办理](条文补录14901.lean#L45) · [第 33 条 · 罚款区间](条文补录001.lean#L783) · [第 34 条 · 罚款区间](条文补录001.lean#L796) · [第 35 条 · 罚款区间](条文补录001.lean#L809) · [第 36 条 · 罚款区间](条文补录001.lean#L824) · [第 37 条 · 罚款区间](数值规则.lean#L159) · [38](池州市河道采砂管理条例.lean#L38) · [第 39 条 · 任一情形](条文补录001.lean#L837) · [第 40 条 · 法律法规转致](条文补录1001.lean#L182) · [第 41 条 · 何时开始施行](条文补录14202.lean#L98) |
| [池州市燃放经营烟花爆竹管理条例](原文/池州市燃放经营烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369) | 22 | [1](池州市燃放经营烟花爆竹管理条例.lean#L11) · [2](池州市燃放经营烟花爆竹管理条例.lean#L24) · [第 3 条 · 义务](行为规范001.lean#L220) · [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [5](池州市燃放经营烟花爆竹管理条例.lean#L37) · [6](池州市燃放经营烟花爆竹管理条例.lean#L50) · [7](池州市燃放经营烟花爆竹管理条例.lean#L74) · [8](池州市燃放经营烟花爆竹管理条例.lean#L88) · [9](池州市燃放经营烟花爆竹管理条例.lean#L102) · [10](池州市燃放经营烟花爆竹管理条例.lean#L120) · [11](池州市燃放经营烟花爆竹管理条例.lean#L134) · [12](池州市燃放经营烟花爆竹管理条例.lean#L148) · [13](池州市燃放经营烟花爆竹管理条例.lean#L161) · [第 14 条 · 分句条件义务](条文补录601.lean#L222) · [第 15 条 · 阶段义务](条文补录501.lean#L93) · [第 16 条 · 罚款区间](条文补录001.lean#L886) · [第 17 条 · 罚款区间](条文补录001.lean#L899) · [第 18 条 · 罚款区间](条文补录001.lean#L912) · [第 19 条 · 罚款区间](数值规则.lean#L185) · [第 20 条 · 任一情形](条文补录001.lean#L926) · [第 21 条 · 法律法规转致](条文补录1001.lean#L208) · [22](池州市燃放经营烟花爆竹管理条例.lean#L176) |
| [池州市爱国卫生条例](原文/池州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167) | 24 | [1](池州市爱国卫生条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L470) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [5](池州市爱国卫生条例.lean#L24) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L194) · [8](池州市爱国卫生条例.lean#L38) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 10 条 · 适用语境与履行义务](条文补录14203.lean#L11) · [第 11 条 · 并列三项任务](条文补录1101.lean#L221) · [12](池州市爱国卫生条例.lean#L51) · [第 13 条 · 并列两项任务](条文补录1101.lean#L234) · [第 14 条 · 义务](行为规范001.lean#L227) · [第 15 条 · 并列义务](条文补录401.lean#L301) · [第 16 条 · 并列四项任务](条文补录1101.lean#L247) · [17](池州市爱国卫生条例.lean#L66) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L207) · [20](池州市爱国卫生条例.lean#L79) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 22 条 · 法律法规转致](条文补录1001.lean#L221) · [23](池州市爱国卫生条例.lean#L102) · [第 24 条 · 何时开始施行](条文补录001.lean#L943) |
| [池州市优化营商环境条例](原文/池州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 组织开展活动](条文补录1701.lean#L12) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 6 条 · 期限余量](数值规则.lean#L24) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 并列三项任务](条文补录1101.lean#L13) · [第 9 条 · 并列三项任务](条文补录1101.lean#L26) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 办理管理主体](条文补录2201.lean#L38) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 并列三项任务](条文补录1101.lean#L39) · [第 14 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 15 条 · 并列三项任务](条文补录1101.lean#L52) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 20 条 · 组织开展活动](条文补录1701.lean#L25) · [第 21 条 · 数量下限](条文补录101.lean#L55) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 26 条 · 协同原则与两端核对](条文补录14801.lean#L11) · [第 27 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 30 条 · 何时开始施行](条文补录14401.lean#L14) |
| [池州市住宅电梯安全管理条例](原文/池州市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L177) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L70) · [第 6 条 · 义务](行为规范001.lean#L74) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L78) · [第 9 条 · 数量下限](条文补录101.lean#L106) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 数量下限](条文补录101.lean#L119) · [第 12 条 · 日数余量](条文补录001.lean#L152) · [第 13 条 · 条件禁止](条文补录401.lean#L54) · [第 14 条 · 分项义务](条文补录301.lean#L194) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 两项禁止](条文补录601.lean#L66) · [第 17 条 · 禁止行为](条文补录001.lean#L166) · [第 18 条 · 工作日数余量](条文补录001.lean#L188) · [第 19 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 20 条 · 标准规范核对](条文补录1401.lean#L26) · [第 21 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 23 条 · 限期指令核对](条文补录2601.lean#L12) · [第 24 条 · 罚款区间](数值规则.lean#L52) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 26 条 · 法律法规转致](条文补录1001.lean#L39) · [第 27 条 · 何时开始施行](条文补录001.lean#L201) |
| [池州市旅游垃圾管理办法](原文/池州市旅游垃圾管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L346) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 7 条 · 决定审批主体](条文补录2201.lean#L77) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 12 条 · 明确事项核对](条文补录3001.lean#L38) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 15 条 · 罚款区间](数值规则.lean#L132) · [第 16 条 · 法律法规转致](条文补录1001.lean#L156) · [第 17 条 · 何时开始施行](条文补录14202.lean#L84) |
| [池州市海绵城市建设和管理条例](原文/池州市海绵城市建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 并列四项任务](条文补录1101.lean#L195) · [第 7 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 11 条 · 标准规范核对](条文补录1401.lean#L65) · [第 12 条 · 并列义务](条文补录401.lean#L262) · [第 13 条 · 加强工作](条文补录1701.lean#L77) · [第 14 条 · 清单义务适用](条文补录2001.lean#L153) · [第 15 条 · 义务](行为规范001.lean#L201) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 17 条 · 组织职责核对](条文补录2801.lean#L78) · [第 18 条 · 条件禁止](条文补录401.lean#L275) · [第 19 条 · 并列两项任务](条文补录1101.lean#L208) · [第 20 条 · 并列义务](条文补录401.lean#L288) · [第 21 条 · 义务](行为规范001.lean#L205) · [第 22 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 23 条 · 义务](行为规范001.lean#L209) · [第 24 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 25 条 · 禁止](行为规范001.lean#L213) · [第 26 条 · 并列行为核对](条文补录2301.lean#L68) · [第 27 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 28 条 · 罚款区间](条文补录001.lean#L855) · [第 29 条 · 任一情形](条文补录001.lean#L871) · [第 30 条 · 罚款区间](数值规则.lean#L172) · [第 31 条 · 限期指令核对](条文补录2601.lean#L40) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 33 条 · 法律法规转致](条文补录1001.lean#L195) · [第 34 条 · 何时开始施行](条文补录14202.lean#L112) |
