# 蚌埠市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 21 件合计 **728 条**，0 件条数待核。已开始 21 件，含 634 条规则和 19 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [蚌埠市公共资源交易监督管理条例](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3)

索引公布日 2022-12-22，施行日 2023-03-01。

> 第十九条　公共资源交易综合监督管理部门、有关行业主管部门、监察机关、公安机关、审计机关应当加强协调配合，做好违法违规线索排查工作，依法查处专业陪标、操纵投标或者出借资质等违法违规行为。

[第 19 条 · 列明机关协同排查 · 查看 Lean 形式化](蚌埠市公共资源交易监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明机关协同排查。列明机关应协调配合排查违法违规线索。 -/
def meetsClueReviewRequirement (listedAgency coordinates screensClues : Bool) : Bool :=
  !listedAgency || (coordinates && screensClues)

theorem uncoordinatedReviewFails (screensClues : Bool) :
    meetsClueReviewRequirement true false screensClues = false := rfl

example : meetsClueReviewRequirement true true true = true := by decide
example : meetsClueReviewRequirement true true false = false := by decide
```

</details>

### [蚌埠市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573)

索引公布日 2022-10-08，施行日 2022-10-08。

> 第二十七条　个人养犬的，每户限养一只。
> 禁止个人饲养烈性犬。
> 禁止个人饲养大型犬，但盲人饲养的导盲犬和肢体重度残疾人饲养的扶助犬除外。
> 大型犬的标准和烈性犬的名录由市公安部门会同农业农村部门确定，并向社会公布。

[第 27 条 · 个人每户限养及犬只类别 · 查看 Lean 形式化](蚌埠市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人每户限养及犬只类别。每户至多养一只，个人禁止饲养烈性犬，大型犬仅有条文规定的导盲犬和扶助犬例外。 -/
def meetsPersonalDogKeepingLimits (dogCount : Nat)
    (keepsFierceDog keepsNonExemptLargeDog : Bool) : Prop :=
  dogCount ≤ 1 ∧ keepsFierceDog = false ∧ keepsNonExemptLargeDog = false

def isExemptLargeDog
    (guideDogKeptByBlindPerson assistanceDogKeptBySeverelyPhysicallyDisabledPerson : Bool) :
    Bool :=
  guideDogKeptByBlindPerson || assistanceDogKeptBySeverelyPhysicallyDisabledPerson

theorem oneEligibleLargeDogMeetsLimits (guideDog assistanceDog : Bool)
    (h : isExemptLargeDog guideDog assistanceDog = true) :
    meetsPersonalDogKeepingLimits 1 false (!isExemptLargeDog guideDog assistanceDog) := by
  rw [h]
  unfold meetsPersonalDogKeepingLimits
  decide

example : meetsPersonalDogKeepingLimits 1 false (!isExemptLargeDog false true) := by
  unfold meetsPersonalDogKeepingLimits
  decide
example : ¬ meetsPersonalDogKeepingLimits 2 false false := by
  unfold meetsPersonalDogKeepingLimits
  decide
example : ¬ meetsPersonalDogKeepingLimits 1 true false := by
  unfold meetsPersonalDogKeepingLimits
  decide
```

</details>

### [蚌埠市城市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2)

索引公布日 2020-10-20，施行日 2020-10-20。

> 第二十六条　生活垃圾收集、运输企业应当执行行业规范和操作规程，并遵守下列规定：
> （一）配备符合生活垃圾分类要求的运输车辆，实行密闭方式运输，保持运输车辆完好、外观整洁；
> （二）及时保洁、复位集中收集点生活垃圾分类收集容器，清理作业场地，保持周边环境卫生整洁；
> （三）将生活垃圾分类运输至协议约定的转运设施或者处置场所；
> （四）建立生活垃圾收集、运输台账，并报送属地城市管理行政执法部门。

[第 26 条 · 收集运输台账 · 查看 Lean 形式化](蚌埠市城市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收集运输台账。生活垃圾收集、运输企业应当建立台账并向属地城市管理行政执法部门报送。 -/
def meetsCollectionLedgerRequirement (keepsLedger submitsToLocalAuthority : Bool) : Bool :=
  keepsLedger && submitsToLocalAuthority

theorem ledgerWithoutLocalSubmissionFails (keepsLedger : Bool) :
    meetsCollectionLedgerRequirement keepsLedger false = false := by
  cases keepsLedger <;> rfl

example : meetsCollectionLedgerRequirement true true = true := by decide
example : meetsCollectionLedgerRequirement true false = false := by decide
```

</details>

> 第三十六条　任何单位和个人可以通过12345市长热线或者向有关部门投诉、举报违反生活垃圾管理规定的行为，接到投诉、举报的部门应当按照规定处理。

[第 36 条 · 投诉举报渠道 · 查看 Lean 形式化](蚌埠市城市生活垃圾管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报渠道。单位和个人可以通过12345市长热线或者向有关部门投诉、举报违反生活垃圾管理规定的行为。 -/
def usesListedWasteComplaintChannel (usesHotline submitsToRelevantDepartment : Bool) : Bool :=
  usesHotline || submitsToRelevantDepartment

theorem hotlineSatisfiesListedChannel (submitsToRelevantDepartment : Bool) :
    usesListedWasteComplaintChannel true submitsToRelevantDepartment = true := rfl

example : usesListedWasteComplaintChannel false true = true := by decide
example : usesListedWasteComplaintChannel false false = false := by decide
```

</details>

### [蚌埠市城市管理执法条例](https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016)

索引公布日 2017-12-25，施行日 2018-03-01。

> 第六条　市、县区城市管理行政执法部门集中行使住房城乡建设领域法律、法规规定的全部行政处罚权以及相应的行政强制权，有关行政管理部门划转的行政处罚权以及相应的行政强制权。
> 城市管理行政执法部门集中行使的行政处罚权以及相应的行政强制权，原有关行政管理部门不再行使；但相应事项的行政管理职责未一并划转的，原有关行政管理部门应当继续履行。

[第 6 条 · 集中执法与原部门管理职责 · 查看 Lean 形式化](蚌埠市城市管理执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中执法与原部门管理职责。采用第二款，集中行使处罚及相应强制权后，原部门停止行使这些权力，管理职责未划转的仍须继续履行。 -/
def originalDepartmentMustContinueManagement
    (enforcementCentralized managementTransferred : Bool) : Bool :=
  enforcementCentralized && !managementTransferred

theorem concentrationPreservesUntransferredManagement
    (enforcementCentralized : Bool) :
    originalDepartmentMustContinueManagement enforcementCentralized false =
      enforcementCentralized := by
  cases enforcementCentralized <;> rfl

example : originalDepartmentMustContinueManagement true false = true := by decide
example : originalDepartmentMustContinueManagement true true = false := by decide
```

</details>

> 第十四条　调查终结，应当根据不同情况，分别作出如下决定:
> （一）确有应受行政处罚的违法行为的，根据情节轻重以及具体情况，作出行政处罚决定；
> （二）违法行为轻微，依法可以不予行政处罚的，不予行政处罚；
> （三）违法事实不能成立的，不得给予行政处罚；
> （四）违法行为已构成犯罪的，移送司法机关。

[第 14 条 · 调查终结决定 · 查看 Lean 形式化](蚌埠市城市管理执法条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查终结决定。按条文四种调查结论选择相应的处理决定。 -/
inductive InvestigationFinding where
  | punishableViolation
  | minorViolationEligibleForNoPenalty
  | factsNotEstablished
  | crime
  deriving DecidableEq

inductive InvestigationDecision where
  | imposePenalty
  | withholdPenalty
  | noPenaltyPermitted
  | transferToJudiciary
  deriving DecidableEq

def decideAfterInvestigation : InvestigationFinding → InvestigationDecision
  | .punishableViolation => .imposePenalty
  | .minorViolationEligibleForNoPenalty => .withholdPenalty
  | .factsNotEstablished => .noPenaltyPermitted
  | .crime => .transferToJudiciary

theorem nonPenaltyOutcomes (finding : InvestigationFinding)
    (h : finding = .minorViolationEligibleForNoPenalty ∨ finding = .factsNotEstablished) :
    decideAfterInvestigation finding ≠ .imposePenalty := by
  rcases h with h | h <;> subst finding <;> decide

example : decideAfterInvestigation .crime = .transferToJudiciary := by decide
example : decideAfterInvestigation .factsNotEstablished ≠ .imposePenalty := by decide
```

</details>

### [蚌埠市电动自行车管理规定](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7)

2023年8月31日通过，2023年9月22日安徽省人大常委会批准，2023年10月9日公布。

> 第十四条　电动自行车集中充电设施经营者收取充电综合服务费应当明码标价。
> 住宅小区内电动自行车集中充电设施用电，执行居民生活合表电价并实行峰谷分时电价；住宅小区以外电动自行车集中充电设施用电，按其所在场所执行相应分类电价。物业服务企业或者其他管理人不得额外向电动自行车集中充电设施经营者加价收取电费。
> 鼓励电动自行车集中充电设施经营者降低充电服务费，或者在充电综合服务费不变的情况下延长充电时间，引导居民使用集中充电设施。鼓励物业服务企业或者其他管理人不向电动自行车集中充电设施经营者收取管理费用或者少收管理费用。

[第 14 条 · 全文 · 查看 Lean 形式化](蚌埠市电动自行车管理规定.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsMandatoryChargingRequirements (inResidentialCommunity chargesServiceFee priceDisclosed
    residentialTariff timeOfUseTariff siteTariff managerAddsElectricityMarkup : Bool) : Prop :=
  (chargesServiceFee = true → priceDisclosed = true) ∧
    (if inResidentialCommunity then residentialTariff = true ∧ timeOfUseTariff = true
     else siteTariff = true) ∧
    managerAddsElectricityMarkup = false

theorem manager_electricity_markup_precludes_compliance (inResidentialCommunity chargesServiceFee
    priceDisclosed residentialTariff timeOfUseTariff siteTariff : Bool) :
    ¬ meetsMandatoryChargingRequirements inResidentialCommunity chargesServiceFee priceDisclosed
      residentialTariff timeOfUseTariff siteTariff true := by
  intro meets
  cases meets.2.2

example : meetsMandatoryChargingRequirements true true true true true false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements true true true true false false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : meetsMandatoryChargingRequirements false false false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true true false false true true := by
  unfold meetsMandatoryChargingRequirements
  decide
```

</details>

### [蚌埠市龙子湖景区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十六条　景区内的水资源、水环境，除按照规划要求整治、利用外，应当保持自然状态。禁止任何单位和个人占用、围圈、填堵水体水面。
> 景区内建设项目在河湖管理区域内的，或者取用龙子湖水资源的，应当经论证后，征得市水行政主管部门同意。

[第 16 条 · 第二款 · 查看 Lean 形式化](蚌埠市龙子湖景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。景区内建设项目位于河湖管理区域内或者取用龙子湖水资源时，应先论证，再取得市水行政主管部门同意 -/
def article16ProjectComplies
    (inScenicArea inRiverLakeZone usesLongziLakeWater : Bool)
    (assessment consent : Option Nat) : Prop :=
  (inScenicArea = true ∧ (inRiverLakeZone = true ∨ usesLongziLakeWater = true)) →
    ∃ assessmentStep consentStep : Nat,
      assessment = some assessmentStep ∧ consent = some consentStep ∧
        assessmentStep < consentStep

theorem waterUseRequiresPriorAssessment
    (inRiverLakeZone : Bool) (assessment consent : Option Nat)
    (h : article16ProjectComplies true inRiverLakeZone true assessment consent) :
    ∃ assessmentStep consentStep : Nat,
      assessment = some assessmentStep ∧ consent = some consentStep ∧
        assessmentStep < consentStep :=
  h ⟨rfl, Or.inr rfl⟩

example : article16ProjectComplies true true false (some 3) (some 4) := by
  intro _
  exact ⟨3, 4, rfl, rfl, by decide⟩

example : ¬ article16ProjectComplies true false true (some 4) (some 3) := by
  intro h
  obtain ⟨a, c, ha, hc, hOrder⟩ := waterUseRequiresPriorAssessment false _ _ h
  have ha' : 4 = a := Option.some.inj ha
  have hc' : 3 = c := Option.some.inj hc
  exact (by decide : ¬ 4 < 3) (ha' ▸ hc' ▸ hOrder)
```

</details>

> 第四十一条　违反本条例规定的行为，依照有关法律、法规的规定，有关部门已经予以处罚的，风景名胜区管理机构不再处罚。

[第 41 条 · 全条 · 查看 Lean 形式化](蚌埠市龙子湖景区条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。有关部门已经依照有关法律、法规处罚同一违反本条例规定的行为时，风景名胜区管理机构不得再次处罚 -/
def article41Complies
    (violatesRegulation alreadyPenalizedByRelevantDepartment priorPenaltyHasLegalBasis
      scenicAuthorityPenalizes : Bool) : Prop :=
  (violatesRegulation = true ∧ alreadyPenalizedByRelevantDepartment = true ∧
    priorPenaltyHasLegalBasis = true) →
    scenicAuthorityPenalizes = false

theorem priorLawfulPenaltyPrecludesRepeat
    (violatesRegulation alreadyPenalizedByRelevantDepartment priorPenaltyHasLegalBasis
      scenicAuthorityPenalizes : Bool)
    (h : article41Complies violatesRegulation alreadyPenalizedByRelevantDepartment
      priorPenaltyHasLegalBasis scenicAuthorityPenalizes)
    (hViolation : violatesRegulation = true)
    (hPriorPenalty : alreadyPenalizedByRelevantDepartment = true)
    (hRepeat : scenicAuthorityPenalizes = true) :
    priorPenaltyHasLegalBasis = false := by
  cases priorPenaltyHasLegalBasis with
  | false => rfl
  | true =>
    exact Bool.noConfusion (hRepeat.symm.trans (h ⟨hViolation, hPriorPenalty, rfl⟩))

example : article41Complies true true true false := by
  unfold article41Complies
  decide

example : ¬ article41Complies true true true true := by
  unfold article41Complies
  decide
```

</details>

### [蚌埠市促进智能传感产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d)

索引公布日 2026-01-08。

> 第二十条　本条例自2026年3月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [蚌埠市公共资源交易监督管理条例](原文/蚌埠市公共资源交易监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L266) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 并列五项任务](条文补录1101.lean#L182) · [第 5 条 · 分项义务](条文补录301.lean#L283) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 8 条 · 禁止行为](条文补录001.lean#L117) · [第 9 条 · 禁止行为](条文补录001.lean#L139) · [第 10 条 · 条件义务](条文补录401.lean#L80) · [第 11 条 · 禁止行为](条文补录001.lean#L157) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 14 条 · 期限余量](数值规则.lean#L72) · [第 15 条 · 并列时效核对](条文补录2301.lean#L12) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 18 条 · 鼓励事项](条文补录1501.lean#L40) · [19](蚌埠市公共资源交易监督管理条例.lean#L11) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L57) · [第 24 条 · 施行日](条文补录001.lean#L178) |
| [蚌埠市养犬管理条例](原文/蚌埠市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 4 条 · 公告发布主体](条文补录2201.lean#L51) · [第 5 条 · 并列三项任务](条文补录1101.lean#L195) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 及时办理](条文补录1201.lean#L78) · [第 8 条 · 明示途径核对](条文补录2701.lean#L12) · [第 9 条 · 工作日数余量](条文补录001.lean#L191) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 12 条 · 全部条件](条文补录001.lean#L206) · [第 13 条 · 期限余量](数值规则.lean#L86) · [第 14 条 · 工作日数余量](条文补录001.lean#L223) · [第 15 条 · 任一情形](条文补录001.lean#L240) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 分项义务](条文补录301.lean#L305) · [第 18 条 · 分项义务](条文补录301.lean#L324) · [第 19 条 · 立即办理](条文补录1201.lean#L91) · [第 20 条 · 禁止行为](条文补录001.lean#L259) · [第 21 条 · 分句条件义务](条文补录601.lean#L92) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 数量下限](条文补录101.lean#L128) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [27](蚌埠市养犬管理条例.lean#L11) · [第 28 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L276) · [第 32 条 · 罚款区间](条文补录001.lean#L297) · [第 33 条 · 任一情形](条文补录001.lean#L315) · [第 34 条 · 法律法规转致](条文补录1001.lean#L39) · [第 35 条 · 日数余量](条文补录001.lean#L332) · [第 36 条 · 施行日](条文补录14202.lean#L28) |
| [蚌埠市城市生活垃圾管理条例](原文/蚌埠市城市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L361) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 直接负责事项](条文补录801.lean#L101) · [第 8 条 · 义务](行为规范001.lean#L114) · [第 9 条 · 鼓励事项](条文补录1501.lean#L68) · [第 10 条 · 会同办理](条文补录1201.lean#L117) · [第 11 条 · 条件义务](条文补录401.lean#L119) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 禁止](行为规范001.lean#L118) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 18 条 · 鼓励事项](条文补录1501.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L122) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 22 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L131) · [26](蚌埠市城市生活垃圾管理条例.lean#L11) · [第 27 条 · 数量上限](条文补录101.lean#L159) · [第 28 条 · 条件与行为同案核对](条文补录14801.lean#L11) · [第 30 条 · 提前量](条文补录101.lean#L173) · [第 31 条 · 并列四项任务](条文补录1101.lean#L221) · [第 32 条 · 并列义务](条文补录401.lean#L132) · [第 33 条 · 义务](行为规范001.lean#L126) · [第 34 条 · 义务](行为规范001.lean#L130) · [第 35 条 · 义务](行为规范001.lean#L134) · [36](蚌埠市城市生活垃圾管理条例.lean#L30) · [第 37 条 · 罚款区间](数值规则.lean#L131) · [第 38 条 · 罚款区间](条文补录001.lean#L359) · [第 39 条 · 责令事项核对](条文补录2601.lean#L12) · [第 40 条 · 任一情形](条文补录001.lean#L372) · [第 41 条 · 任一情形](条文补录001.lean#L389) · [第 42 条 · 罚款区间](条文补录001.lean#L406) · [第 43 条 · 任一情形](条文补录001.lean#L419) · [第 44 条 · 责任转致核对](条文补录3301.lean#L12) · [第 46 条 · 施行日](条文补录14202.lean#L42) |
| [蚌埠市城市管理执法条例](原文/蚌埠市城市管理执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 完整前件与适用依据分支](条文补录14201.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [6](蚌埠市城市管理执法条例.lean#L11) · [第 9 条 · 办理管理主体](条文补录2201.lean#L64) · [第 10 条 · 义务](行为规范001.lean#L141) · [第 11 条 · 分句条件义务](条文补录601.lean#L144) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 13 条 · 分句条件义务](条文补录601.lean#L157) · [14](蚌埠市城市管理执法条例.lean#L30) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 17 条 · 并列两项任务](条文补录1101.lean#L234) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 20 条 · 及时办理](条文补录1201.lean#L130) · [第 21 条 · 期限余量](数值规则.lean#L144) · [第 22 条 · 义务](行为规范001.lean#L145) · [第 23 条 · 及时办理](条文补录1201.lean#L143) · [第 24 条 · 加强工作](条文补录1701.lean#L51) · [第 25 条 · 分句条件义务](条文补录601.lean#L170) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 27 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 29 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 32 条 · 施行日](条文补录14202.lean#L56) |
| [蚌埠市电动自行车管理规定](原文/蚌埠市电动自行车管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L577) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 7 条 · 条件义务](条文补录401.lean#L275) · [第 8 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 12 条 · 分项禁止](条文补录301.lean#L593) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [14](蚌埠市电动自行车管理规定.lean#L16) · [第 15 条 · 法律法规转致](条文补录1001.lean#L130) · [第 17 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 18 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 19 条 · 施行日](条文补录001.lean#L891) |
| [蚌埠市龙子湖景区条例](原文/蚌埠市龙子湖景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L286) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 8 条 · 条件义务](条文补录401.lean#L314) · [第 9 条 · 分句条件义务](条文补录601.lean#L209) · [第 10 条 · 义务](行为规范001.lean#L290) · [第 11 条 · 协调关系核对](条文补录2701.lean#L77) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L294) · [第 14 条 · 义务](行为规范001.lean#L298) · [第 15 条 · 义务](行为规范001.lean#L302) · [16](蚌埠市龙子湖景区条例.lean#L11) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 18 条 · 普遍禁止](条文补录701.lean#L157) · [第 20 条 · 周期办理](条文补录1201.lean#L247) · [第 22 条 · 分项禁止](条文补录301.lean#L757) · [第 23 条 · 义务](行为规范001.lean#L306) · [第 24 条 · 义务](行为规范001.lean#L310) · [第 25 条 · 义务](行为规范001.lean#L314) · [第 26 条 · 条件义务](条文补录401.lean#L327) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 29 条 · 义务](行为规范001.lean#L318) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 32 条 · 罚款区间](数值规则.lean#L258) · [第 33 条 · 罚款区间](条文补录001.lean#L979) · [第 34 条 · 罚款区间](条文补录001.lean#L992) · [第 35 条 · 罚款区间](条文补录001.lean#L1008) · [第 36 条 · 罚款区间](条文补录001.lean#L1021) · [第 37 条 · 罚款区间](条文补录001.lean#L1039) · [第 38 条 · 罚款区间](条文补录001.lean#L1066) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L169) · [41](蚌埠市龙子湖景区条例.lean#L44) · [第 42 条 · 责任转致核对](条文补录3301.lean#L40) · [第 43 条 · 施行日](条文补录14202.lean#L98) |
| [蚌埠市人民代表大会及其常务委员会立法程序规定](原文/蚌埠市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413) | 35 | [第 3 条 · 主体许可行为](条文补录901.lean#L12) · [第 4 条 · 报告报送要求](条文补录2401.lean#L11) · [第 5 条 · 组织实施主体](条文补录2201.lean#L12) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L15) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 过半数](条文补录101.lean#L26) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 阶段义务](条文补录501.lean#L15) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 27 条 · 期限余量](数值规则.lean#L11) · [第 28 条 · 日数余量](条文补录001.lean#L14) · [第 29 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 30 条 · 决定审批主体](条文补录2201.lean#L25) · [第 31 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 32 条 · 过半数](条文补录101.lean#L42) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 34 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 35 条 · 施行日](条文补录001.lean#L28) |
| [蚌埠市优化营商环境条例](原文/蚌埠市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 义务](行为规范001.lean#L12) · [第 4 条 · 并列四项任务](条文补录1101.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 加强工作](条文补录1701.lean#L12) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 条件义务](条文补录401.lean#L41) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 13 条 · 办理程度核对](条文补录2501.lean#L13) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 15 条 · 并列三项任务](条文补录1101.lean#L26) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 21 条 · 依规办理核对](条文补录3801.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L20) · [第 23 条 · 及时办理](条文补录1201.lean#L13) · [第 24 条 · 并列三项任务](条文补录1101.lean#L52) · [第 25 条 · 及时办理](条文补录1201.lean#L26) · [第 26 条 · 并列两项任务](条文补录1101.lean#L65) · [第 27 条 · 义务](行为规范001.lean#L24) · [第 28 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 29 条 · 层级履行核对](条文补录4701.lean#L13) · [第 30 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 31 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 32 条 · 施行日](条文补录001.lean#L41) |
| [蚌埠市住宅物业管理条例](原文/蚌埠市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L46) · [第 6 条 · 分项义务](条文补录301.lean#L72) · [第 7 条 · 村居委员会职责](条文补录701.lean#L14) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L31) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 14 条 · 条件许可行为](条文补录901.lean#L25) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 数量下限](条文补录101.lean#L55) · [第 18 条 · 可选决策程序](条文补录3101.lean#L40) · [第 19 条 · 分项禁止](条文补录301.lean#L97) · [第 20 条 · 数量上限](条文补录101.lean#L76) · [第 21 条 · 并列义务](条文补录401.lean#L54) · [第 22 条 · 数量上限](条文补录101.lean#L88) · [第 23 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 24 条 · 义务](行为规范001.lean#L35) · [第 25 条 · 并列四项任务](条文补录1101.lean#L78) · [第 26 条 · 阶段义务](条文补录501.lean#L28) · [第 27 条 · 分句条件义务](条文补录601.lean#L27) · [第 28 条 · 办理管理主体](条文补录2201.lean#L38) · [第 29 条 · 条件许可行为](条文补录901.lean#L38) · [第 30 条 · 分项义务](条文补录301.lean#L124) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 32 条 · 条件许可行为](条文补录901.lean#L51) · [第 33 条 · 义务](行为规范001.lean#L39) · [第 34 条 · 分项禁止](条文补录301.lean#L147) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 36 条 · 分项禁止](条文补录301.lean#L175) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 38 条 · 阶段义务](条文补录501.lean#L41) · [第 39 条 · 可选办理方式](条文补录3101.lean#L54) · [第 40 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 42 条 · 分句条件义务](条文补录601.lean#L53) · [第 43 条 · 会同办理](条文补录1201.lean#L52) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 46 条 · 并列五项任务](条文补录1101.lean#L91) · [第 47 条 · 法律法规转致](条文补录1001.lean#L13) · [第 48 条 · 罚款上限](条文补录101.lean#L105) · [第 49 条 · 罚款区间](数值规则.lean#L38) · [第 50 条 · 罚款区间](条文补录001.lean#L54) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 52 条 · 施行日](条文补录001.lean#L67) |
| [蚌埠市促进智能传感产业发展条例](原文/蚌埠市促进智能传感产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4546f07e7c9d) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L207) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L46) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 并列三项任务](条文补录1101.lean#L104) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 并列四项任务](条文补录1101.lean#L117) · [第 12 条 · 并列四项任务](条文补录1101.lean#L130) · [第 13 条 · 促进职责核对](条文补录2801.lean#L39) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L50) · [第 16 条 · 并列三项任务](条文补录1101.lean#L143) · [第 17 条 · 层级履行核对](条文补录4701.lean#L58) · [第 18 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L11) · [20](施行日期.lean#L1) |
| [蚌埠市停车管理条例](原文/蚌埠市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L224) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 并列四项任务](条文补录1101.lean#L156) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 办理程度核对](条文补录2501.lean#L52) · [第 8 条 · 分句条件义务](条文补录601.lean#L66) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 可选办理方式](条文补录3101.lean#L68) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 14 条 · 鼓励事项](条文补录1501.lean#L26) · [第 15 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 16 条 · 条件义务](条文补录401.lean#L67) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 并列两项任务](条文补录1101.lean#L169) · [第 19 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 22 条 · 期限余量](数值规则.lean#L51) · [第 23 条 · 罚款区间](条文补录001.lean#L80) · [第 24 条 · 罚款区间](条文补录001.lean#L95) · [第 25 条 · 会同办理](条文补录1201.lean#L65) · [第 26 条 · 分项义务](条文补录301.lean#L240) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 28 条 · 数量上限](条文补录101.lean#L116) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 30 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 31 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L11) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 33 条 · 施行日](条文补录14202.lean#L14) |
| [蚌埠市农药包装废弃物回收处置条例](原文/蚌埠市农药包装废弃物回收处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L344) · [第 4 条 · 并列四项任务](条文补录1101.lean#L208) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 及时办理](条文补录1201.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L64) · [第 12 条 · 数量上限](条文补录101.lean#L146) · [第 13 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 17 条 · 义务](行为规范001.lean#L68) · [第 19 条 · 罚款区间](条文补录001.lean#L345) · [第 20 条 · 罚款区间](数值规则.lean#L100) · [第 22 条 · 法律行政法规转致](条文补录1001.lean#L52) |
| [蚌埠市医疗废物管理条例](原文/蚌埠市医疗废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d) | 27 | [第 4 条 · 义务](行为规范001.lean#L75) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L79) · [第 8 条 · 义务](行为规范001.lean#L83) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 10 条 · 义务](行为规范001.lean#L87) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 义务](行为规范001.lean#L91) · [第 14 条 · 义务](行为规范001.lean#L95) · [第 15 条 · 义务](行为规范001.lean#L99) · [第 17 条 · 义务](行为规范001.lean#L103) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 主体权利行使](条文补录901.lean#L64) · [第 23 条 · 罚款区间](数值规则.lean#L113) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L107) |
| [蚌埠市城市管理条例](原文/蚌埠市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 5 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 6 条 · 并列义务](条文补录401.lean#L158) · [第 8 条 · 条件义务](条文补录401.lean#L171) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 10 条 · 罚款区间](条文补录001.lean#L436) · [第 11 条 · 罚款区间](条文补录001.lean#L453) · [第 12 条 · 并列三项任务](条文补录1101.lean#L247) · [第 13 条 · 罚款区间](条文补录001.lean#L471) · [第 14 条 · 条件禁止](条文补录401.lean#L184) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 鼓励事项](条文补录1501.lean#L96) · [第 17 条 · 罚款区间](条文补录001.lean#L486) · [第 18 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 19 条 · 直接负责事项](条文补录801.lean#L131) · [第 20 条 · 罚款区间](条文补录001.lean#L505) · [第 21 条 · 分项义务](条文补录301.lean#L377) · [第 22 条 · 罚款区间](条文补录001.lean#L525) · [第 23 条 · 周期办理](条文补录1201.lean#L156) · [第 24 条 · 分项义务](条文补录301.lean#L396) · [第 25 条 · 分项义务](条文补录301.lean#L416) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 27 条 · 罚款区间](条文补录001.lean#L544) · [第 28 条 · 罚款区间](条文补录001.lean#L562) · [第 29 条 · 罚款区间](条文补录001.lean#L577) · [第 30 条 · 罚款区间](条文补录001.lean#L592) · [第 31 条 · 罚款区间](条文补录001.lean#L606) · [第 32 条 · 罚款区间](数值规则.lean#L162) · [第 34 条 · 条件义务](条文补录401.lean#L197) · [第 35 条 · 罚款区间](条文补录001.lean#L621) · [第 36 条 · 罚款区间](条文补录001.lean#L637) · [第 37 条 · 罚款区间](条文补录001.lean#L655) · [第 38 条 · 分项义务](条文补录301.lean#L435) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 40 条 · 层级履行核对](条文补录4701.lean#L73) · [第 41 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 44 条 · 表彰适用对象核对](条文补录4801.lean#L12) · [第 45 条 · 层级职责核对](条文补录4701.lean#L88) · [第 46 条 · 义务](行为规范001.lean#L152) · [第 47 条 · 任一情形](条文补录001.lean#L672) · [第 48 条 · 法律法规转致](条文补录1001.lean#L78) · [第 49 条 · 施行日](条文补录14401.lean#L14) |
| [蚌埠市城镇绿化条例](原文/蚌埠市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 7 条 · 主体许可行为](条文补录901.lean#L77) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 组织活动](条文补录1701.lean#L64) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 11 条 · 会同办理](条文补录1201.lean#L182) · [第 12 条 · 义务](行为规范001.lean#L159) · [第 13 条 · 数量下限](条文补录101.lean#L185) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 比例下限](条文补录101.lean#L203) · [第 16 条 · 数量上限](条文补录101.lean#L218) · [第 17 条 · 督促职责核对](条文补录2801.lean#L52) · [第 18 条 · 通知告知要求](条文补录2401.lean#L24) · [第 19 条 · 比例下限](条文补录101.lean#L234) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 21 条 · 条件义务](条文补录401.lean#L210) · [第 22 条 · 工作日数余量](条文补录001.lean#L691) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 24 条 · 办理程度核对](条文补录2501.lean#L78) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 26 条 · 禁止](行为规范001.lean#L163) · [第 27 条 · 普遍禁止](条文补录701.lean#L40) · [第 28 条 · 禁止](行为规范001.lean#L167) · [第 29 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L171) · [第 31 条 · 禁止行为](条文补录001.lean#L705) · [第 32 条 · 并列三项任务](条文补录1101.lean#L260) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 35 条 · 罚款区间](数值规则.lean#L176) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 38 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 40 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L175) · [第 42 条 · 施行日](条文补录14401.lean#L28) |
| [蚌埠市大遗址保护条例](原文/蚌埠市大遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L453) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 分项义务](条文补录301.lean#L470) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 条件义务](条文补录401.lean#L223) · [第 8 条 · 并列依据核对](条文补录2301.lean#L26) · [第 9 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 10 条 · 及时办理](条文补录1201.lean#L195) · [第 11 条 · 日数余量](条文补录001.lean#L726) · [第 12 条 · 义务](行为规范001.lean#L182) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 义务](行为规范001.lean#L186) · [第 16 条 · 并列三项任务](条文补录1101.lean#L273) · [第 17 条 · 办理程度核对](条文补录2501.lean#L91) · [第 18 条 · 层级权限核对](条文补录4701.lean#L103) · [第 19 条 · 义务](行为规范001.lean#L190) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 21 条 · 明示途径核对](条文补录2701.lean#L51) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 24 条 · 任一情形](条文补录001.lean#L740) · [第 25 条 · 罚款区间](数值规则.lean#L197) · [第 26 条 · 法律法规转致](条文补录1001.lean#L104) · [第 27 条 · 施行日](条文补录14202.lean#L70) |
| [蚌埠市居家养老服务条例](原文/蚌埠市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L493) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 分项义务](条文补录301.lean#L510) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 9 条 · 村居委员会职责](条文补录701.lean#L79) · [第 10 条 · 层级履行核对](条文补录4701.lean#L118) · [第 11 条 · 支持事项](条文补录1501.lean#L124) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 13 条 · 条件义务](条文补录401.lean#L236) · [第 14 条 · 鼓励职责核对](条文补录2801.lean#L65) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [第 16 条 · 鼓励事项](条文补录1501.lean#L138) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 18 条 · 可选行为及其限定核对](条文补录14802.lean#L12) · [第 19 条 · 村居委员会职责](条文补录701.lean#L92) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 22 条 · 并列两项任务](条文补录1101.lean#L286) · [第 23 条 · 义务](行为规范001.lean#L197) · [第 24 条 · 并列义务](条文补录401.lean#L262) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 28 条 · 义务](行为规范001.lean#L201) · [第 29 条 · 罚款区间](数值规则.lean#L210) · [第 30 条 · 倍数罚款](条文补录101.lean#L250) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L205) · [第 34 条 · 施行日](条文补录001.lean#L756) |
| [蚌埠市文明行为促进条例](原文/蚌埠市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L532) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 8 条 · 分项义务](条文补录301.lean#L549) · [第 10 条 · 禁止行为](条文补录001.lean#L769) · [第 11 条 · 禁止行为](条文补录001.lean#L787) · [第 12 条 · 禁止行为](条文补录001.lean#L809) · [第 13 条 · 禁止行为](条文补录001.lean#L833) · [第 14 条 · 禁止行为](条文补录001.lean#L854) · [第 15 条 · 禁止行为](条文补录001.lean#L872) · [第 16 条 · 义务](行为规范001.lean#L212) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 18 条 · 并列三项任务](条文补录1101.lean#L299) · [第 19 条 · 并列两项任务](条文补录1101.lean#L312) · [第 20 条 · 并列两项任务](条文补录1101.lean#L325) · [第 21 条 · 义务](行为规范001.lean#L216) · [第 22 条 · 义务](行为规范001.lean#L220) · [第 23 条 · 义务](行为规范001.lean#L224) · [第 24 条 · 义务](行为规范001.lean#L228) · [第 25 条 · 义务](行为规范001.lean#L232) · [第 26 条 · 义务](行为规范001.lean#L236) · [第 27 条 · 义务](行为规范001.lean#L240) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 29 条 · 分句条件义务](条文补录601.lean#L196) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 31 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 32 条 · 鼓励事项](条文补录1501.lean#L152) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 34 条 · 义务](行为规范001.lean#L244) · [第 35 条 · 鼓励事项](条文补录1501.lean#L166) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 38 条 · 责任转致核对](条文补录3301.lean#L26) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 40 条 · 施行日](条文补录14202.lean#L84) |
| [蚌埠市院前医疗急救条例](原文/蚌埠市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L615) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 分项义务](条文补录301.lean#L631) · [第 6 条 · 分项义务](条文补录301.lean#L653) · [第 7 条 · 义务](行为规范001.lean#L251) · [第 8 条 · 义务](行为规范001.lean#L255) · [第 9 条 · 分项义务](条文补录301.lean#L675) · [第 10 条 · 分项义务](条文补录301.lean#L696) · [第 11 条 · 并列时效核对](条文补录2301.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L259) · [第 15 条 · 条件义务](条文补录401.lean#L288) · [第 17 条 · 并列四项任务](条文补录1101.lean#L338) · [第 19 条 · 义务](行为规范001.lean#L263) · [第 21 条 · 阶段义务](条文补录501.lean#L93) · [第 22 条 · 条件许可行为](条文补录901.lean#L90) · [第 23 条 · 条件义务](条文补录401.lean#L301) · [第 24 条 · 任一情形](条文补录001.lean#L904) · [第 25 条 · 立即办理](条文补录1201.lean#L221) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 27 条 · 义务](行为规范001.lean#L267) · [第 28 条 · 义务](行为规范001.lean#L271) · [第 30 条 · 鼓励事项](条文补录1501.lean#L180) · [第 31 条 · 义务](行为规范001.lean#L275) · [第 34 条 · 制定编制主体](条文补录2201.lean#L77) · [第 36 条 · 条件许可行为](条文补录901.lean#L103) · [第 37 条 · 周期办理](条文补录1201.lean#L234) · [第 38 条 · 明示途径核对](条文补录2701.lean#L64) · [第 39 条 · 义务](行为规范001.lean#L279) · [第 40 条 · 法律法规转致](条文补录1001.lean#L143) · [第 41 条 · 罚款区间](条文补录001.lean#L922) · [第 42 条 · 罚款区间](数值规则.lean#L225) · [第 43 条 · 罚款区间](条文补录001.lean#L935) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 45 条 · 施行日](条文补录001.lean#L948) |
| [蚌埠市非物质文化遗产条例](原文/蚌埠市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L716) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 分项义务](条文补录301.lean#L732) · [第 7 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 8 条 · 期限余量](数值规则.lean#L238) · [第 9 条 · 主体许可行为](条文补录901.lean#L116) · [第 11 条 · 按项核对权利行使](条文补录9301.lean#L80) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 14 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 15 条 · 按项核对权利行使](条文补录9301.lean#L114) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 层级履行核对](条文补录4701.lean#L133) · [第 18 条 · 支持事项](条文补录1501.lean#L194) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 22 条 · 层级履行核对](条文补录4701.lean#L148) · [第 23 条 · 政策表述与资格](条文补录1901.lean#L167) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 27 条 · 任一情形](条文补录001.lean#L961) · [第 28 条 · 责令事项核对](条文补录2601.lean#L26) · [第 29 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 30 条 · 法律法规转致](条文补录1001.lean#L156) · [第 32 条 · 施行日](条文补录14401.lean#L42) |
| [（已记录）蚌埠市电梯安全管理条例](原文/（已记录）蚌埠市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 并列两项任务](条文补录1101.lean#L351) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L325) · [第 7 条 · 义务](行为规范001.lean#L329) · [第 8 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 9 条 · 阶段义务](条文补录501.lean#L106) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 12 条 · 分句条件禁止](条文补录601.lean#L222) · [第 13 条 · 另有约定援引核对](条文补录8001.lean#L26) · [第 14 条 · 日数余量](条文补录001.lean#L1079) · [第 15 条 · 日数余量](条文补录001.lean#L1103) · [第 16 条 · 分项禁止](条文补录301.lean#L786) · [第 17 条 · 期限余量](数值规则.lean#L272) · [第 18 条 · 数量下限](条文补录101.lean#L264) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 20 条 · 工作日数余量](条文补录001.lean#L1120) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 22 条 · 阶段义务](条文补录501.lean#L119) · [第 23 条 · 可选行为记录](条文补录9901.lean#L12) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 立即办理](条文补录1201.lean#L260) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 27 条 · 条件义务](条文补录401.lean#L340) · [第 28 条 · 并列四项任务](条文补录1101.lean#L364) · [第 29 条 · 罚款区间](条文补录001.lean#L1138) · [第 30 条 · 罚款区间](条文补录001.lean#L1154) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 32 条 · 罚款区间](条文补录001.lean#L1167) · [第 33 条 · 罚款区间](条文补录001.lean#L1183) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 35 条 · 法律法规转致](条文补录1001.lean#L208) · [第 36 条 · 施行日](条文补录14202.lean#L112) |
