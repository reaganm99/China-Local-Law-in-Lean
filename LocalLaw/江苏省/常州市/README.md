# 常州市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **30 件**。其中 30 件合计 **1,534 条**，0 件条数待核。已开始 30 件，含 1083 条规则和 14 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [常州市三星村遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f)

索引公布日 2026-01-29，施行日 2026-05-01。

> 第十二条　任何单位和个人都有依法保护三星村遗址的义务，有权对损坏或者危及遗址及其保护、展示设施的行为进行劝阻、举报。有关部门和单位接到举报后应当依法及时处理，并对举报人信息予以保密。
> 对在三星村遗址保护中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。

[第 12 条 · 举报接收后的义务 · 查看 Lean 形式化](常州市三星村遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报接收后的义务。有关部门或单位接到损坏或危及遗址及其保护、展示设施行为的举报后，须及时依法处理并保密举报人信息 -/
inductive ReportedTarget where
  | site | protectionFacility | displayFacility | other
  deriving DecidableEq

def siteReportDuties (receivedByResponsibleBody damage threat : Bool)
    (target : ReportedTarget) : Bool × Bool :=
  let triggered := receivedByResponsibleBody && (damage || threat) &&
    decide (target ≠ .other)
  (triggered, triggered)

theorem displayThreatRequiresActionAndPrivacy (damage : Bool) :
    siteReportDuties true damage true .displayFacility = (true, true) := by
  cases damage <;> decide

example : siteReportDuties true true false .protectionFacility = (true, true) := by decide
example : siteReportDuties false true false .site = (false, false) := by decide
example : siteReportDuties true false true .other = (false, false) := by decide
```

</details>

> 第十七条　在三星村遗址保护区域内的建设工程、农业生产等活动中，任何单位或者个人发现文物或者疑似文物的，应当保护现场，立即报告文物行政部门，文物行政部门应当依法及时处理。
> 依照前款规定发现的文物属于国家所有，任何单位或者个人不得哄抢、私分、藏匿。

[第 17 条 · 保护区域内活动中的发现 · 查看 Lean 形式化](常州市三星村遗址保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域内活动中的发现。保护区域内活动中发现文物或疑似文物，发现者须保护现场并立即报告文物行政部门 -/
def finderDuties (inProtectedArea duringActivity foundArtifact suspectedArtifact : Bool) :
    Bool × Bool :=
  let discovered := inProtectedArea && duringActivity && (foundArtifact || suspectedArtifact)
  (discovered, discovered)

theorem suspectedFindTriggersBothDuties :
    finderDuties true true false true = (true, true) := by decide

example : finderDuties true true true false = (true, true) := by decide
example : finderDuties false true false true = (false, false) := by decide
example : finderDuties true false true false = (false, false) := by decide
```

</details>

### [常州市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01)

索引公布日 2025-10-15，施行日 2026-01-01。

> 第二十一条　市、县级市（区）人民政府应当建立健全经营主体纾困救助机制，对因自然灾害、事故灾难、公共卫生事件等突发事件或者国际经贸环境重大变化造成经营主体普遍性经营困难的，应当及时制定推动经济循环畅通和稳定持续发展的扶持政策，依法采取救助、补偿、减免等帮扶措施。

[第 21 条 · 经营主体普遍性经营困难的扶持政策和帮扶措施 · 查看 Lean 形式化](常州市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营主体普遍性经营困难的扶持政策和帮扶措施。突发事件或国际经贸环境重大变化造成经营主体普遍性经营困难时，市、县级市（区）人民政府应及时制定扶持政策并依法采取帮扶措施 -/
def supportDutyTriggered
    (causesWidespreadDifficulty emergency majorTradeEnvironmentChange : Bool) : Bool :=
  causesWidespreadDifficulty && (emergency || majorTradeEnvironmentChange)

theorem supportDutyRequiresQualifyingCause
    (causesWidespreadDifficulty emergency majorTradeEnvironmentChange : Bool) :
    supportDutyTriggered causesWidespreadDifficulty emergency majorTradeEnvironmentChange = true ↔
      causesWidespreadDifficulty = true ∧
        (emergency = true ∨ majorTradeEnvironmentChange = true) := by
  simp [supportDutyTriggered]

example : supportDutyTriggered true false true = true := by decide
example : supportDutyTriggered true true false = true := by decide
example : supportDutyTriggered false true false = false := by decide
```

</details>

> 第六十条　本市建立营商环境监测评估制度。市发展改革部门应当会同有关部门，以经营主体和社会公众满意度为导向，对营商环境开展监测评估。探索以数字化手段进行无感监测。
> 市发展改革部门应当至少每三年向社会发布一次营商环境发展报告。

[第 60 条 · 营商环境发展报告公开发布频率 · 查看 Lean 形式化](常州市优化营商环境条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营商环境发展报告公开发布频率。市发展改革部门至少每三年向社会发布一次营商环境发展报告 -/
def minimumReportFrequencyMet (publicReportsInThreeYearPeriod : Nat) : Bool :=
  decide (1 ≤ publicReportsInThreeYearPeriod)

theorem noPublicReportsFailsMinimumFrequency (publicReportsInThreeYearPeriod : Nat) :
    minimumReportFrequencyMet publicReportsInThreeYearPeriod = false ↔
      publicReportsInThreeYearPeriod = 0 := by
  cases publicReportsInThreeYearPeriod <;> simp [minimumReportFrequencyMet]

example : minimumReportFrequencyMet 1 = true := by decide
example : minimumReportFrequencyMet 2 = true := by decide
example : minimumReportFrequencyMet 0 = false := by decide
```

</details>

### [常州市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f)

索引公布日 2024-08-09，施行日 2024-09-01。

> 第十三条　筹备组成员人数应当为五至十一人的单数，其中业主成员不少于筹备组成员的百分之六十，并应当符合本条例规定的业主委员会成员任职条件。

[第 13 条 · 筹备组人数和业主成员比例 · 查看 Lean 形式化](常州市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 筹备组人数和业主成员比例。总人数为五至十一之间的奇数，业主成员至少占百分之六十，且符合所述任职条件 -/
def a13PreparationGroupCompliant (members owners : Nat) (ownersEligible : Bool) : Prop :=
  5 ≤ members ∧ members ≤ 11 ∧ members % 2 = 1 ∧
    owners ≤ members ∧ 5 * owners ≥ 3 * members ∧ ownersEligible = true

theorem nineMemberGroupRequiresSixOwners (owners : Nat) (ownersEligible : Bool)
    (compliant : a13PreparationGroupCompliant 9 owners ownersEligible) :
    6 ≤ owners := by
  obtain ⟨_, _, _, _, minimumShare, _⟩ := compliant
  omega

example : a13PreparationGroupCompliant 5 3 true := by unfold a13PreparationGroupCompliant; decide
example : ¬ a13PreparationGroupCompliant 9 5 true := by unfold a13PreparationGroupCompliant; decide
example : ¬ a13PreparationGroupCompliant 6 4 true := by unfold a13PreparationGroupCompliant; decide
example : ¬ a13PreparationGroupCompliant 5 3 false := by unfold a13PreparationGroupCompliant; decide
```

</details>

> 第十五条　临时管理规约、管理规约和业主大会议事规则不得违反法律、法规，不得违背公序良俗，不得损害国家利益和社会公共利益，不得规定对部分业主显失公平的内容。
> 制定临时管理规约、管理规约和业主大会议事规则应当参照市物业管理主管部门提供的示范文本；作出与示范文本不一致的规定，或者规定示范文本之外的内容，应当对相关内容是否符合前款规定进行研究论证。

[第 15 条 · 管理规约和议事规则的研究论证 · 查看 Lean 形式化](常州市住宅物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理规约和议事规则的研究论证。与示范文本不一致或者规定示范文本之外的内容时，应研究论证相关内容是否符合第一款 -/
def a15SubstantiveReviewRequired
    (deviatesFromModel addsContentOutsideModel : Bool) : Bool :=
  deviatesFromModel || addsContentOutsideModel

theorem deviationAloneRequiresReview (addsContentOutsideModel : Bool) :
    a15SubstantiveReviewRequired true addsContentOutsideModel = true := by
  rfl

example : a15SubstantiveReviewRequired true false = true := by decide
example : a15SubstantiveReviewRequired false true = true := by decide
example : a15SubstantiveReviewRequired false false = false := by decide
```

</details>

### [常州市促进智能制造发展条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95)

索引公布日 2025-08-06，施行日 2025-10-01。

> 第三十四条　支持企业等经营主体依法依规进行数据处理，形成数据产品和服务，促进数据高效使用。
> 鼓励相关主体开展大数据与人工智能技术的协同研发，研制数据相关的专业工具和系列标准，建设面向人工智能训练的大数据实验室，构建高质量数据集。
> 市工业和信息化、发展改革、数据等部门应当协同开展人工智能产业数据资源调查，加强对重点领域、重点企业可用数据资源的梳理，汇总行业重点数据资源。

[第 34 条 · 人工智能产业数据资源调查 · 查看 Lean 形式化](常州市促进智能制造发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人工智能产业数据资源调查。工业和信息化、发展改革、数据等部门协同调查，梳理重点领域和重点企业可用数据资源，并汇总行业重点数据资源 -/
def industryDataReviewCompleted
    (jointSurvey inventoriesKeyFields inventoriesKeyEnterprises
      aggregatesKeyIndustryResources : Bool) : Bool :=
  jointSurvey && inventoriesKeyFields && inventoriesKeyEnterprises &&
    aggregatesKeyIndustryResources

theorem industryDataReviewNeedsEnterpriseInventory (survey fields aggregates : Bool) :
    industryDataReviewCompleted survey fields false aggregates = false := by
  simp [industryDataReviewCompleted]

example : industryDataReviewCompleted true true true true = true := rfl
example : industryDataReviewCompleted true true false true = false := rfl
```

</details>

> 第四十五条　市、县级市（区）人民政府及其有关部门应当创新监管理念和方式，对智能制造领域的新技术、新产业、新业态、新模式，依法实行包容审慎监管。

[第 45 条 · 智能制造包容审慎监管 · 查看 Lean 形式化](常州市促进智能制造发展条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智能制造包容审慎监管。将智能制造领域的新技术、新产业、新业态、新模式纳入本条规定的包容审慎监管范围 -/
inductive RegulatorySubject where
  | newTechnology
  | newIndustry
  | newBusinessForm
  | newModel
  | other

def inclusivePrudentRegulationApplies
    (inSmartManufacturing : Bool) (subject : RegulatorySubject) : Bool :=
  inSmartManufacturing &&
    match subject with
    | .newTechnology | .newIndustry | .newBusinessForm | .newModel => true
    | .other => false

theorem outsideSmartManufacturingIsOutsideRegulatoryScope (subject : RegulatorySubject) :
    inclusivePrudentRegulationApplies false subject = false := rfl

example : inclusivePrudentRegulationApplies true .newBusinessForm = true := rfl
example : inclusivePrudentRegulationApplies false .newTechnology = false := rfl
example : inclusivePrudentRegulationApplies true .other = false := rfl
```

</details>

### [常州市儿童友好城市建设条例](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27)

索引公布日 2024-06-07，施行日 2024-09-01。

> 第十三条　编制儿童友好城市建设规划，制定儿童友好建设标准、导则，应当坚持城乡统筹，并广泛听取有关单位、专家、儿童以及其他公众的意见。

[第 13 条 · 规划、标准和导则制定中的意见征集 · 查看 Lean 形式化](常州市儿童友好城市建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划、标准和导则制定中的意见征集。制定时广泛听取有关单位、专家、儿童和其他公众意见，并坚持城乡统筹 -/
def satisfiesPlanningProcess (urbanRuralCoordination relevantUnits experts
    children otherPublic : Bool) : Bool :=
  urbanRuralCoordination && relevantUnits && experts && children && otherPublic

theorem children_must_be_consulted
    (urbanRuralCoordination relevantUnits experts otherPublic : Bool) :
    satisfiesPlanningProcess urbanRuralCoordination relevantUnits experts
      false otherPublic = false := by
  simp [satisfiesPlanningProcess]

example : satisfiesPlanningProcess true true true true true = true := by decide
example : satisfiesPlanningProcess true true true false true = false := by decide
```

</details>

> 第二十三条　任何单位和个人不得侵占儿童公共服务设施建设用地或者擅自改变其用途；不得损坏、擅自拆除儿童公共服务设施、标识标牌和安全防护设施，或者改变其功能、用途；不得将儿童公共服务设施用于与儿童公共服务无关的商业经营活动。

[第 23 条 · 儿童公共服务设施的商业用途限制 · 查看 Lean 形式化](常州市儿童友好城市建设条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 儿童公共服务设施的商业用途限制。禁止利用儿童公共服务设施进行与儿童公共服务无关的商业经营 -/
def violatesCommercialUseBan (childPublicServiceFacility commercialUse
    relatedToChildPublicService : Bool) : Bool :=
  childPublicServiceFacility && commercialUse && !relatedToChildPublicService

theorem unrelated_commerce_requires_facility :
    violatesCommercialUseBan false true false = false := by decide

example : violatesCommercialUseBan true true false = true := by decide
example : violatesCommercialUseBan true true true = false := by decide
```

</details>

### [常州市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad)

索引公布日 2024-08-09，施行日 2024-09-01。

> 第十四条　配套建设的公共汽车客运服务设施应当严格落实建设要求，与主体工程同步设计、同步建设、同步竣工、同步交付使用。涉及配套建设公共汽车客运服务设施的建设项目未按照用地预审与选址意见书、规划条件或者规划许可实施的，主体工程不得交付使用。
> 建设工程涉及公共汽车客运服务设施的，建设单位在组织竣工验收时，应当通知交通运输主管部门参加。
> 分期开发、分期交付使用的建设项目，在公共汽车客运服务设施建成前，应当根据需要设置过渡设施。

[第 14 条 · 主体工程交付的规划条件限制 · 查看 Lean 形式化](常州市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主体工程交付的规划条件限制。涉及配套客运服务设施的建设项目须依相关用地或规划文件实施，否则主体工程不得交付。 -/
def busFacilityPlanningBarsHandover (requiresSupportingBusFacilities : Bool)
    (compliesWithApplicableSiteSelection compliesWithApplicablePlanningConditions
      compliesWithApplicablePlanningPermit : Bool) : Bool :=
  requiresSupportingBusFacilities &&
    !(compliesWithApplicableSiteSelection && compliesWithApplicablePlanningConditions &&
      compliesWithApplicablePlanningPermit)

theorem unmetPlanningPermitBarsHandover (site conditions : Bool) :
    busFacilityPlanningBarsHandover true site conditions false = true := by
  simp [busFacilityPlanningBarsHandover]

example : busFacilityPlanningBarsHandover true false true true = true := by decide
example : busFacilityPlanningBarsHandover true true true true = false := by decide
example : busFacilityPlanningBarsHandover false false true true = false := by decide
```

</details>

> 第三十二条　公共汽车客运运营不得有下列行为：
> （一）不按照核准的线路、站点、班次和时间运营；
> （二）不按照规定放置服务监督卡、线路走向示意图、监督投诉电话号码；
> （三）违反法律、法规的其他行为。
> 公共汽车驾驶员不得有下列行为：
> （一）不按照规定进站、出站，争道、抢道；
> （二）无故拒载乘客、中途逐客、滞站揽客、到站不停；
> （三）与乘客发生冲突影响行驶安全。

[第 32 条 · 公共汽车运营中的线路与监督信息 · 查看 Lean 形式化](常州市公共汽车客运条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共汽车运营中的线路与监督信息。运营须符合核准的线路、站点、班次和时间，并按规定放置服务监督卡、线路走向示意图和监督投诉电话。 -/
def satisfiesListedBusOperatingRules (route stops trips timetable supervisorCard routeDiagram
    complaintNumber : Bool) : Bool :=
  route && stops && trips && timetable && supervisorCard && routeDiagram && complaintNumber

theorem missingComplaintNumberViolatesOperatingRules :
    satisfiesListedBusOperatingRules true true true true true true false = false := by
  decide

example : satisfiesListedBusOperatingRules true true true true true true true = true := by decide
example : satisfiesListedBusOperatingRules true false true true true true true = false := by decide
```

</details>

### [常州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8)

索引公布日 2024-08-09，施行日 2024-09-01。

> 第二十二条　犬只死亡的，应当按照动物防疫相关规定，进行无害化处理。重点管理区内，养犬人应当自行或者委托养犬登记办理机构将死亡犬只送交无害化处理场所处理。

[第 22 条 · 重点管理区内死亡犬只的送交义务 · 查看 Lean 形式化](常州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区内死亡犬只的送交义务。养犬人须将死亡犬只送交无害化处理场所，可自行送交或委托养犬登记办理机构 -/
def KeyAreaCarcassDeliveryComplies (inKeyArea selfDelivered registrationAgencyDelivered : Bool) :
    Prop :=
  inKeyArea = true → selfDelivered = true ∨ registrationAgencyDelivered = true

theorem eitherDeliveryRouteSuffices {inKeyArea selfDelivered agencyDelivered : Bool}
    (h : selfDelivered = true ∨ agencyDelivered = true) :
    KeyAreaCarcassDeliveryComplies inKeyArea selfDelivered agencyDelivered := fun _ => h

example : KeyAreaCarcassDeliveryComplies true false true := by
  unfold KeyAreaCarcassDeliveryComplies
  decide
example : ¬ KeyAreaCarcassDeliveryComplies true false false := by
  unfold KeyAreaCarcassDeliveryComplies
  decide
```

</details>

> 第三十二条　违反本条例第二十条第一款第一项、第二项规定，携犬进入禁止进入场所的，由公安机关责令改正，处五十元以上五百元以下罚款。
> 违反本条例第二十条第二款规定，在禁止区域或者禁止时间携犬进入的，由公安机关责令改正，处五十元以上五百元以下罚款。

[第 32 条 · 两款规定的责令改正与罚款 · 查看 Lean 形式化](常州市养犬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款规定的责令改正与罚款。携犬进入第二十条第一款第一或第二项禁止场所，或违反第二款在禁止区域或禁止时间携犬进入，由公安机关责令改正，罚款五十至五百元 -/
def ProhibitedDogEntryPenaltyComplies
    (prohibitedListedPlace prohibitedArea prohibitedTime policeOrderedCorrection : Bool)
    (fineYuan : Nat) : Prop :=
  (prohibitedListedPlace = true ∨ prohibitedArea = true ∨ prohibitedTime = true) ∧
    policeOrderedCorrection = true ∧ 50 ≤ fineYuan ∧ fineYuan ≤ 500

theorem entryPenaltyCombinesCorrectionAndFine {place area time correction : Bool} {fine : Nat}
    (h : ProhibitedDogEntryPenaltyComplies place area time correction fine) :
    correction = true ∧ 50 ≤ fine ∧ fine ≤ 500 := h.2

example : ProhibitedDogEntryPenaltyComplies false false true true 50 := by
  unfold ProhibitedDogEntryPenaltyComplies
  decide
example : ProhibitedDogEntryPenaltyComplies true false false true 500 := by
  unfold ProhibitedDogEntryPenaltyComplies
  decide
example : ¬ ProhibitedDogEntryPenaltyComplies false true false true 501 := by
  unfold ProhibitedDogEntryPenaltyComplies
  decide
example : ¬ ProhibitedDogEntryPenaltyComplies true false false false 200 := by
  unfold ProhibitedDogEntryPenaltyComplies
  decide
```

</details>

### [常州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08)

索引公布日 2024-04-10，施行日 2024-04-15。

> 第二十八条　常务委员会决定提请市人民代表大会会议审议的地方性法规案，常务委员会办公室应当在会议举行的十日前将法规草案发给代表，并可以适时组织代表研读讨论，征求代表的意见。

[第 28 条 · 提请大会审议的草案发送期限 · 查看 Lean 形式化](常州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提请大会审议的草案发送期限。以会前天数记录常务委员会办公室向代表发送草案的时间，适用于常务委员会决定提请大会审议的法规案。 -/
def draftDeadlineSatisfied (referredByStandingCommittee : Bool)
    (daysBeforeMeeting : Nat) : Prop :=
  referredByStandingCommittee = true → 10 ≤ daysBeforeMeeting

theorem nine_days_misses_draft_deadline : ¬ draftDeadlineSatisfied true 9 := by
  unfold draftDeadlineSatisfied
  decide

example : draftDeadlineSatisfied true 10 := by
  unfold draftDeadlineSatisfied
  decide

example : ¬ draftDeadlineSatisfied true 8 := by
  unfold draftDeadlineSatisfied
  decide
```

</details>

> 第五十七条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年，或者因暂不付表决满一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。

[第 57 条 · 主任会议决定终止审议的两类事由 · 查看 Lean 形式化](常州市制定地方性法规条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任会议决定终止审议的两类事由。以是否列入常务委员会会议审议、分歧搁置或暂不付表决的完整年数，以及暂不付表决后有无再次列入会议议程审议，刻画终止审议的授权条件。 -/
def mayTerminateDeliberation (onAgenda reconsidered : Bool)
    (yearsShelvedForMajorDisagreement yearsDeferredWithoutVote : Nat) : Prop :=
  onAgenda = true ∧
    (1 ≤ yearsShelvedForMajorDisagreement ∨
      (1 ≤ yearsDeferredWithoutVote ∧ reconsidered = false))

theorem relisting_blocks_vote_deferral_ground (yearsDeferred : Nat) :
    ¬ mayTerminateDeliberation true true 0 yearsDeferred := by
  simp [mayTerminateDeliberation]

example : mayTerminateDeliberation true false 0 1 := by
  unfold mayTerminateDeliberation
  decide

example : ¬ mayTerminateDeliberation true false 0 0 := by
  unfold mayTerminateDeliberation
  decide
```

</details>

### [常州市租赁住房安全管理条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191651.shtml)

2022年8月31日通过，2022年9月29日江苏省人大常委会批准。

> 第十四条　出租人应当为承租人提供必要的居住空间。
> 住房按间出租的，每间房间内人均使用面积不得低于六平方米，厨房、卫生间、阳台、储藏室以及其他非居住空间的使用面积不计入其中。
> 住房按间出租的，每间房间内居住人数不得超过两人，但具有法定赡养、扶养、抚养关系以及医疗护理等特殊情况的除外。

[第 14 条 · 第二、三款 · 查看 Lean 形式化](常州市租赁住房安全管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meets (areaCm2 occupants : Nat) (exceptional : Bool) : Prop :=
  0 < occupants ∧ 60000 * occupants ≤ areaCm2 ∧
    (occupants ≤ 2 ∨ exceptional = true)

theorem large_room_iff (areaCm2 occupants : Nat) (exceptional : Bool)
    (h : 2 < occupants) :
    meets areaCm2 occupants exceptional ↔
      exceptional = true ∧ 60000 * occupants ≤ areaCm2 := by
  unfold meets
  cases exceptional <;> simp <;> omega

example : meets 120000 2 false := by unfold meets; decide
example : ¬ meets 180000 3 false := by unfold meets; decide
example : meets 180000 3 true ∧ ¬ meets 179999 3 true := by unfold meets; decide
```

</details>

### [常州市居民住宅区消防安全条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41)

索引公布日 2026-06-08。

> 第四十八条　本条例自2026年11月1日起施行。

[第 48 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [常州市三星村遗址保护条例](原文/常州市三星村遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f) | 34 | [第 4 条 · 义务](行为规范001.lean#L58) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L62) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L13) · [12](常州市三星村遗址保护条例.lean#L11) · [第 14 条 · 分句条件义务](条文补录601.lean#L14) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [17](常州市三星村遗址保护条例.lean#L35) · [第 18 条 · 规划方案核对](条文补录1401.lean#L13) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 21 条 · 并列三项任务](条文补录1101.lean#L26) · [第 22 条 · 加强工作](条文补录1701.lean#L25) · [第 23 条 · 主体许可行为](条文补录901.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L66) · [第 25 条 · 规划方案核对](条文补录1401.lean#L26) · [第 26 条 · 鼓励事项](条文补录1501.lean#L12) · [第 27 条 · 并列两项任务](条文补录1101.lean#L39) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 29 条 · 并列三项任务](条文补录1101.lean#L52) · [第 30 条 · 并列义务](条文补录401.lean#L15) · [第 31 条 · 法律法规转致](条文补录1001.lean#L13) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 34 条 · 施行日](条文补录001.lean#L14) |
| [常州市优化营商环境条例](原文/常州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01) | 65 | [第 2 条 · 地域和事项](条文补录301.lean#L37) · [第 4 条 · 义务](行为规范001.lean#L73) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 逐年办理](条文补录1201.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L77) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 12 条 · 并列四项任务](条文补录1101.lean#L65) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 并列三项任务](条文补录1101.lean#L78) · [第 18 条 · 并列两项任务](条文补录1101.lean#L91) · [第 19 条 · 支持事项](条文补录1501.lean#L40) · [21](常州市优化营商环境条例.lean#L11) · [第 22 条 · 会同职责核对](条文补录2801.lean#L26) · [第 23 条 · 并列两项任务](条文补录1101.lean#L104) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 并列三项任务](条文补录1101.lean#L117) · [第 26 条 · 义务](行为规范001.lean#L81) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 28 条 · 并列两项任务](条文补录1101.lean#L130) · [第 29 条 · 义务](行为规范001.lean#L85) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 32 条 · 义务](行为规范001.lean#L89) · [第 33 条 · 并列两项任务](条文补录1101.lean#L143) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 37 条 · 并列义务](条文补录401.lean#L41) · [第 38 条 · 义务](行为规范001.lean#L93) · [第 40 条 · 统筹推进职责核对](条文补录2801.lean#L39) · [第 41 条 · 并列两项任务](条文补录1101.lean#L156) · [第 42 条 · 并列四项任务](条文补录1101.lean#L169) · [第 43 条 · 会同办理](条文补录1201.lean#L26) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 45 条 · 并列两项任务](条文补录1101.lean#L182) · [第 46 条 · 及时办理](条文补录1201.lean#L39) · [第 48 条 · 义务](行为规范001.lean#L97) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 50 条 · 并列两项任务](条文补录1101.lean#L195) · [第 52 条 · 义务](行为规范001.lean#L101) · [第 53 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 54 条 · 条件义务](条文补录401.lean#L54) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 56 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 57 条 · 普遍禁止](条文补录701.lean#L14) · [第 58 条 · 分句条件义务](条文补录601.lean#L40) · [第 59 条 · 并列五项任务](条文补录1101.lean#L208) · [60](常州市优化营商环境条例.lean#L31) · [第 61 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 62 条 · 并列义务](条文补录401.lean#L67) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 65 条 · 施行日](条文补录001.lean#L27) |
| [常州市住宅物业管理条例](原文/常州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f) | 87 | [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L108) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 8 条 · 并列原则核对](条文补录1401.lean#L39) · [第 9 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 11 条 · 日数余量](条文补录001.lean#L40) · [第 12 条 · 日数余量](条文补录001.lean#L54) · [13](常州市住宅物业管理条例.lean#L11) · [第 14 条 · 办理管理主体](条文补录2201.lean#L12) · [15](常州市住宅物业管理条例.lean#L31) · [第 16 条 · 条件义务](条文补录401.lean#L80) · [第 17 条 · 数量下限](条文补录101.lean#L13) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 督促职责核对](条文补录2801.lean#L52) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L112) · [第 22 条 · 任一情形](条文补录001.lean#L69) · [第 23 条 · 日数余量](条文补录001.lean#L87) · [第 24 条 · 分项义务](条文补录301.lean#L71) · [第 25 条 · 日数余量](条文补录001.lean#L104) · [第 26 条 · 数量下限](条文补录101.lean#L32) · [第 27 条 · 禁止行为](条文补录001.lean#L121) · [第 28 条 · 公示公开要求](条文补录2401.lean#L11) · [第 30 条 · 书面方式](条文补录1201.lean#L65) · [第 31 条 · 日数余量](条文补录001.lean#L142) · [第 32 条 · 列举情形之一](条文补录301.lean#L97) · [第 33 条 · 比例下限](条文补录101.lean#L52) · [第 34 条 · 日数余量](条文补录001.lean#L157) · [第 35 条 · 日数余量](条文补录001.lean#L178) · [第 36 条 · 并列两项任务](条文补录1101.lean#L221) · [第 37 条 · 提前量](条文补录101.lean#L67) · [第 38 条 · 期限余量](数值规则.lean#L27) · [第 39 条 · 阶段义务](条文补录501.lean#L28) · [第 40 条 · 义务](行为规范001.lean#L116) · [第 41 条 · 数量下限](条文补录101.lean#L79) · [第 42 条 · 数量下限](条文补录101.lean#L96) · [第 44 条 · 义务](行为规范001.lean#L120) · [第 45 条 · 阶段义务](条文补录501.lean#L41) · [第 46 条 · 数量下限](条文补录101.lean#L112) · [第 47 条 · 禁止行为](条文补录001.lean#L193) · [第 48 条 · 阶段义务](条文补录501.lean#L54) · [第 49 条 · 日数余量](条文补录001.lean#L214) · [第 50 条 · 条件义务](条文补录401.lean#L93) · [第 51 条 · 义务](行为规范001.lean#L124) · [第 52 条 · 业主参与及过半同意](条文补录201.lean#L44) · [第 54 条 · 加强工作](条文补录1701.lean#L51) · [第 55 条 · 数量上限](条文补录101.lean#L133) · [第 56 条 · 比例下限](条文补录101.lean#L145) · [第 57 条 · 数量下限](条文补录101.lean#L160) · [第 58 条 · 义务](行为规范001.lean#L128) · [第 59 条 · 义务](行为规范001.lean#L132) · [第 62 条 · 数量下限](条文补录101.lean#L175) · [第 64 条 · 并列三项任务](条文补录1101.lean#L234) · [第 65 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 67 条 · 任一情形](条文补录001.lean#L231) · [第 72 条 · 义务](行为规范001.lean#L136) · [第 73 条 · 分项义务](条文补录301.lean#L117) · [第 74 条 · 分项义务](条文补录301.lean#L140) · [第 75 条 · 分项义务](条文补录301.lean#L163) · [第 76 条 · 分项义务](条文补录301.lean#L185) · [第 78 条 · 制定文件](条文补录1601.lean#L129) · [第 79 条 · 工作日数余量](条文补录001.lean#L249) · [第 80 条 · 罚款区间](条文补录001.lean#L264) · [第 81 条 · 罚款区间](条文补录001.lean#L279) · [第 82 条 · 罚款区间](条文补录001.lean#L296) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L52) |
| [常州市促进智能制造发展条例](原文/常州市促进智能制造发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L205) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L143) · [第 8 条 · 义务](行为规范001.lean#L147) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 并列三项任务](条文补录1101.lean#L247) · [第 11 条 · 并列两项任务](条文补录1101.lean#L260) · [第 12 条 · 开展活动](条文补录1701.lean#L77) · [第 14 条 · 并列两项任务](条文补录1101.lean#L273) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 16 条 · 并列三项任务](条文补录1101.lean#L286) · [第 17 条 · 并列三项任务](条文补录1101.lean#L299) · [第 18 条 · 并列三项任务](条文补录1101.lean#L312) · [第 19 条 · 并列义务](条文补录401.lean#L106) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 21 条 · 并列两项任务](条文补录1101.lean#L325) · [第 22 条 · 并列两项任务](条文补录1101.lean#L338) · [第 23 条 · 支持事项](条文补录1501.lean#L54) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 并列两项任务](条文补录1101.lean#L351) · [第 27 条 · 并列两项任务](条文补录1101.lean#L364) · [第 28 条 · 并列两项任务](条文补录1101.lean#L377) · [第 29 条 · 加强工作](条文补录1701.lean#L90) · [第 31 条 · 并列三项任务](条文补录1101.lean#L390) · [第 32 条 · 义务](行为规范001.lean#L151) · [34](常州市促进智能制造发展条例.lean#L11) · [第 35 条 · 会同办理](条文补录1201.lean#L78) · [第 36 条 · 明示途径核对](条文补录2701.lean#L12) · [第 37 条 · 会同办理](条文补录1201.lean#L91) · [第 38 条 · 制定文件](条文补录1601.lean#L142) · [第 39 条 · 鼓励事项](条文补录1501.lean#L68) · [第 40 条 · 支持事项](条文补录1501.lean#L82) · [第 41 条 · 实施事项](条文补录1701.lean#L103) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 43 条 · 义务](行为规范001.lean#L155) · [第 44 条 · 义务](行为规范001.lean#L159) · [45](常州市促进智能制造发展条例.lean#L31) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 47 条 · 施行日](条文补录001.lean#L309) |
| [常州市儿童友好城市建设条例](原文/常州市儿童友好城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27) | 48 | [第 2 条 · 未满周岁](条文补录101.lean#L194) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 协助职责核对](条文补录2801.lean#L65) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 8 条 · 义务](行为规范001.lean#L166) · [第 10 条 · 组织活动](条文补录1701.lean#L129) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 12 条 · 鼓励事项](条文补录1501.lean#L110) · [13](常州市儿童友好城市建设条例.lean#L11) · [第 14 条 · 鼓励事项](条文补录1501.lean#L124) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 结合情形核对](条文补录2701.lean#L25) · [第 18 条 · 结合情形核对](条文补录2701.lean#L38) · [第 19 条 · 推进职责核对](条文补录2801.lean#L78) · [第 20 条 · 并列两项任务](条文补录1101.lean#L403) · [第 21 条 · 制定文件](条文补录1601.lean#L155) · [第 22 条 · 义务](行为规范001.lean#L170) · [23](常州市儿童友好城市建设条例.lean#L29) · [第 24 条 · 义务](行为规范001.lean#L174) · [第 26 条 · 并列两项任务](条文补录1101.lean#L416) · [第 27 条 · 并列四项任务](条文补录1101.lean#L429) · [第 28 条 · 会同办理](条文补录1201.lean#L104) · [第 29 条 · 并列四项任务](条文补录1101.lean#L442) · [第 30 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 各级职责](条文补录701.lean#L27) · [第 32 条 · 义务](行为规范001.lean#L178) · [第 33 条 · 推动职责核对](条文补录2801.lean#L91) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 35 条 · 义务](行为规范001.lean#L182) · [第 39 条 · 义务](行为规范001.lean#L186) · [第 41 条 · 并列两项任务](条文补录1101.lean#L455) · [第 42 条 · 并列四项任务](条文补录1101.lean#L468) · [第 43 条 · 加强工作](条文补录1701.lean#L142) · [第 44 条 · 周期办理](条文补录1201.lean#L117) · [第 45 条 · 并列义务](条文补录401.lean#L132) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 48 条 · 施行日](条文补录001.lean#L322) |
| [常州市公共汽车客运条例](原文/常州市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad) | 54 | [第 2 条 · 地域和事项](条文补录301.lean#L222) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 促进职责核对](条文补录2801.lean#L104) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 11 条 · 义务](行为规范001.lean#L193) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L64) · [14](常州市公共汽车客运条例.lean#L11) · [第 15 条 · 并列义务](条文补录401.lean#L145) · [第 16 条 · 分项义务](条文补录301.lean#L238) · [第 17 条 · 义务](行为规范001.lean#L197) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 全部条件](条文补录001.lean#L335) · [第 22 条 · 周期办理](条文补录1201.lean#L130) · [第 23 条 · 提前量](条文补录101.lean#L207) · [第 24 条 · 期限余量](数值规则.lean#L42) · [第 25 条 · 制定编制主体](条文补录2201.lean#L25) · [第 26 条 · 及时办理](条文补录1201.lean#L143) · [第 27 条 · 会同办理](条文补录1201.lean#L156) · [第 28 条 · 工作日数余量](条文补录001.lean#L355) · [第 29 条 · 义务](行为规范001.lean#L201) · [第 30 条 · 义务](行为规范001.lean#L205) · [32](常州市公共汽车客运条例.lean#L33) · [第 33 条 · 鼓励事项](条文补录1501.lean#L152) · [第 34 条 · 列举情形之一](条文补录301.lean#L258) · [第 35 条 · 义务](行为规范001.lean#L209) · [第 36 条 · 清单义务适用](条文补录2001.lean#L13) · [第 38 条 · 义务](行为规范001.lean#L213) · [第 39 条 · 义务](行为规范001.lean#L217) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 42 条 · 并列三项任务](条文补录1101.lean#L481) · [第 44 条 · 条件义务](条文补录401.lean#L158) · [第 47 条 · 禁止行为](条文补录001.lean#L369) · [第 49 条 · 罚款区间](条文补录001.lean#L387) · [第 50 条 · 罚款区间](条文补录001.lean#L400) · [第 51 条 · 罚款区间](条文补录001.lean#L413) · [第 52 条 · 罚款区间](条文补录001.lean#L430) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L104) |
| [常州市养犬管理条例](原文/常州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8) | 38 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 日数余量](条文补录001.lean#L445) · [第 6 条 · 并列义务](条文补录401.lean#L171) · [第 10 条 · 日数余量](条文补录001.lean#L462) · [第 11 条 · 期限余量](数值规则.lean#L56) · [第 12 条 · 分项义务](条文补录301.lean#L279) · [第 13 条 · 分项义务](条文补录301.lean#L298) · [第 14 条 · 工作日数余量](条文补录001.lean#L476) · [第 15 条 · 日数余量](条文补录001.lean#L491) · [第 16 条 · 义务](行为规范001.lean#L224) · [第 17 条 · 义务](行为规范001.lean#L228) · [第 18 条 · 禁止行为](条文补录001.lean#L506) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [第 21 条 · 立即办理](条文补录1201.lean#L169) · [22](常州市养犬管理条例.lean#L11) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 鼓励事项](条文补录1501.lean#L166) · [第 26 条 · 罚款区间](条文补录001.lean#L528) · [第 27 条 · 罚款区间](条文补录001.lean#L541) · [第 28 条 · 罚款区间](条文补录001.lean#L554) · [第 29 条 · 罚款区间](条文补录001.lean#L567) · [第 30 条 · 罚款区间](条文补录001.lean#L581) · [第 31 条 · 罚款区间](条文补录001.lean#L597) · [32](常州市养犬管理条例.lean#L31) · [第 33 条 · 罚款区间](条文补录001.lean#L614) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 36 条 · 法律法规转致](条文补录1001.lean#L130) |
| [常州市制定地方性法规条例](原文/常州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08) | 76 | [第 6 条 · 法律转致](条文补录1001.lean#L143) · [第 10 条 · 办理程度核对](条文补录2501.lean#L13) · [第 12 条 · 直接负责事项](条文补录801.lean#L56) · [第 14 条 · 制定文件](条文补录1601.lean#L194) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 分句条件义务](条文补录601.lean#L79) · [第 17 条 · 制定编制主体](条文补录2201.lean#L38) · [第 20 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 23 条 · 并列行为核对](条文补录2301.lean#L40) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [28](常州市制定地方性法规条例.lean#L11) · [第 29 条 · 派员职责核对](条文补录2801.lean#L117) · [第 34 条 · 过半数](条文补录101.lean#L218) · [第 38 条 · 条件义务](条文补录401.lean#L197) · [第 39 条 · 决定审批主体](条文补录2201.lean#L51) · [第 40 条 · 条件许可行为](条文补录901.lean#L25) · [第 44 条 · 制定编制主体](条文补录2201.lean#L64) · [第 47 条 · 派员职责核对](条文补录2801.lean#L130) · [第 48 条 · 邀请职责核对](条文补录2801.lean#L143) · [第 49 条 · 数量下限](条文补录101.lean#L231) · [第 50 条 · 报告报送要求](条文补录2401.lean#L24) · [第 52 条 · 条件义务](条文补录401.lean#L210) · [第 53 条 · 过半数](条文补录101.lean#L244) · [57](常州市制定地方性法规条例.lean#L32) · [第 58 条 · 日数余量](条文补录001.lean#L629) · [第 60 条 · 期限余量](数值规则.lean#L69) · [第 61 条 · 义务](行为规范001.lean#L235) · [第 64 条 · 及时办理](条文补录1201.lean#L182) · [第 68 条 · 日数余量](条文补录001.lean#L643) · [第 69 条 · 数量下限](条文补录101.lean#L258) · [第 70 条 · 条件义务](条文补录401.lean#L223) · [第 71 条 · 阶段义务](条文补录501.lean#L93) · [第 72 条 · 条件义务](条文补录401.lean#L236) · [第 73 条 · 主体许可行为](条文补录901.lean#L38) · [第 75 条 · 义务](行为规范001.lean#L239) |
| [常州市租赁住房安全管理条例](原文/常州市租赁住房安全管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191651.shtml) | 44 | [14](常州市租赁住房安全管理条例.lean#L16) |
| [常州市劳动教育促进条例](原文/常州市劳动教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef) | 50 | [第 6 条 · 加强工作](条文补录1701.lean#L168) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 8 条 · 并列两项任务](条文补录1101.lean#L494) · [第 9 条 · 办理程度核对](条文补录2501.lean#L52) · [第 11 条 · 数量下限](条文补录101.lean#L271) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 14 条 · 义务](行为规范001.lean#L246) · [第 15 条 · 义务](行为规范001.lean#L250) · [第 16 条 · 义务](行为规范001.lean#L254) · [第 17 条 · 义务](行为规范001.lean#L258) · [第 18 条 · 义务](行为规范001.lean#L262) · [第 19 条 · 义务](行为规范001.lean#L266) · [第 21 条 · 义务与禁止](条文补录601.lean#L92) · [第 22 条 · 义务](行为规范001.lean#L270) · [第 23 条 · 义务](行为规范001.lean#L274) · [第 24 条 · 义务](行为规范001.lean#L278) · [第 25 条 · 义务](行为规范001.lean#L282) · [第 27 条 · 会同办理](条文补录1201.lean#L195) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 31 条 · 周期办理](条文补录1201.lean#L208) · [第 32 条 · 并列义务](条文补录401.lean#L249) · [第 33 条 · 政策表述与资格](条文补录1901.lean#L181) · [第 34 条 · 条件义务](条文补录401.lean#L262) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 36 条 · 支持职责核对](条文补录2801.lean#L156) · [第 37 条 · 并列四项任务](条文补录1101.lean#L507) · [第 38 条 · 义务](行为规范001.lean#L286) · [第 39 条 · 并列两项任务](条文补录1101.lean#L520) · [第 40 条 · 义务](行为规范001.lean#L290) · [第 41 条 · 义务](行为规范001.lean#L294) · [第 42 条 · 义务](行为规范001.lean#L298) · [第 43 条 · 义务](行为规范001.lean#L302) · [第 44 条 · 并列三项任务](条文补录1101.lean#L533) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 46 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 49 条 · 义务](行为规范001.lean#L306) · [第 50 条 · 施行日](条文补录001.lean#L660) |
| [常州市历史文化名城保护条例](原文/常州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0) | 67 | [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 7 条 · 明示途径核对](条文补录2701.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L313) · [第 12 条 · 义务](行为规范001.lean#L317) · [第 13 条 · 义务](行为规范001.lean#L321) · [第 14 条 · 主体权利行使](条文补录901.lean#L51) · [第 17 条 · 期限余量](数值规则.lean#L84) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 清单义务适用](条文补录2001.lean#L41) · [第 22 条 · 分项义务](条文补录301.lean#L320) · [第 26 条 · 办理程度核对](条文补录2501.lean#L65) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 28 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 30 条 · 条件义务](条文补录401.lean#L275) · [第 31 条 · 义务](行为规范001.lean#L325) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 36 条 · 规定要求核对](条文补录1401.lean#L78) · [第 37 条 · 工作日数余量](条文补录001.lean#L673) · [第 38 条 · 条件义务](条文补录401.lean#L288) · [第 39 条 · 普遍禁止](条文补录701.lean#L40) · [第 41 条 · 条件义务](条文补录401.lean#L301) · [第 42 条 · 公示公开要求](条文补录2401.lean#L37) · [第 43 条 · 分项义务](条文补录301.lean#L338) · [第 44 条 · 义务](行为规范001.lean#L329) · [第 45 条 · 分句条件义务](条文补录601.lean#L105) · [第 46 条 · 制定编制主体](条文补录2201.lean#L77) · [第 47 条 · 义务](行为规范001.lean#L333) · [第 48 条 · 普遍禁止](条文补录701.lean#L53) · [第 49 条 · 义务](行为规范001.lean#L337) · [第 50 条 · 并列行为核对](条文补录2301.lean#L54) · [第 51 条 · 分句条件义务](条文补录601.lean#L118) · [第 52 条 · 适应关系核对](条文补录2701.lean#L64) · [第 53 条 · 义务](行为规范001.lean#L341) · [第 55 条 · 鼓励事项](条文补录1501.lean#L180) · [第 56 条 · 鼓励职责核对](条文补录2801.lean#L169) · [第 57 条 · 办理程度核对](条文补录2501.lean#L78) · [第 58 条 · 并列两项任务](条文补录1101.lean#L546) · [第 59 条 · 并列两项任务](条文补录1101.lean#L559) · [第 60 条 · 任一情形](条文补录001.lean#L686) · [第 62 条 · 罚款区间](条文补录001.lean#L705) · [第 63 条 · 罚款区间](条文补录001.lean#L719) · [第 64 条 · 罚款区间](条文补录001.lean#L735) · [第 65 条 · 罚款区间](条文补录001.lean#L749) |
| [常州市地下管线管理条例](原文/常州市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169) | 52 | [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 分项义务](条文补录301.lean#L358) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 8 条 · 并列义务](条文补录401.lean#L314) · [第 10 条 · 义务](行为规范001.lean#L348) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 12 条 · 阶段义务](条文补录501.lean#L106) · [第 13 条 · 条件义务](条文补录401.lean#L327) · [第 14 条 · 阶段义务](条文补录501.lean#L119) · [第 16 条 · 条件义务](条文补录401.lean#L340) · [第 17 条 · 阶段义务](条文补录501.lean#L132) · [第 19 条 · 条件义务](条文补录401.lean#L353) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 21 条 · 条件义务](条文补录401.lean#L366) · [第 22 条 · 分句条件义务](条文补录601.lean#L144) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 立即办理](条文补录1201.lean#L221) · [第 25 条 · 义务](行为规范001.lean#L352) · [第 26 条 · 并列义务](条文补录401.lean#L379) · [第 27 条 · 条件禁止](条文补录401.lean#L392) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 29 条 · 组织活动](条文补录1701.lean#L194) · [第 30 条 · 并列四项任务](条文补录1101.lean#L572) · [第 31 条 · 并列两项任务](条文补录1101.lean#L585) · [第 32 条 · 分项义务](条文补录301.lean#L381) · [第 33 条 · 阶段义务](条文补录501.lean#L145) · [第 34 条 · 禁止行为](条文补录001.lean#L762) · [第 37 条 · 分句条件义务](条文补录601.lean#L170) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 41 条 · 义务](行为规范001.lean#L356) · [第 42 条 · 义务](行为规范001.lean#L360) · [第 43 条 · 并列义务](条文补录401.lean#L405) · [第 44 条 · 会同办理](条文补录1201.lean#L234) · [第 45 条 · 义务](行为规范001.lean#L364) · [第 46 条 · 义务](行为规范001.lean#L368) · [第 47 条 · 法律法规转致](条文补录1001.lean#L169) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 49 条 · 罚款区间](数值规则.lean#L98) · [第 50 条 · 罚款区间](条文补录001.lean#L782) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 52 条 · 施行日](条文补录001.lean#L795) |
| [常州市城市绿化条例](原文/常州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b) | 40 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 主体许可行为](条文补录901.lean#L64) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 11 条 · 数量上限](条文补录101.lean#L285) · [第 13 条 · 并列原则核对](条文补录1401.lean#L91) · [第 14 条 · 阶段义务](条文补录501.lean#L158) · [第 15 条 · 规定要求核对](条文补录1401.lean#L104) · [第 17 条 · 分句条件义务](条文补录601.lean#L196) · [第 18 条 · 并列三项任务](条文补录1101.lean#L598) · [第 20 条 · 禁止](行为规范001.lean#L375) · [第 21 条 · 禁止](行为规范001.lean#L379) · [第 22 条 · 条件义务](条文补录401.lean#L418) · [第 24 条 · 分项义务](条文补录301.lean#L403) · [第 26 条 · 列举情形之一](条文补录301.lean#L425) · [第 27 条 · 数量下限](条文补录101.lean#L299) · [第 28 条 · 工作日数余量](条文补录001.lean#L808) · [第 30 条 · 规定要求核对](条文补录1401.lean#L117) · [第 31 条 · 会同办理](条文补录1201.lean#L247) · [第 32 条 · 义务](行为规范001.lean#L383) · [第 33 条 · 法律法规转致](条文补录1001.lean#L208) · [第 34 条 · 罚款区间](数值规则.lean#L111) · [第 36 条 · 罚款区间](条文补录001.lean#L822) · [第 37 条 · 限期指令核对](条文补录2601.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L836) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L221) |
| [常州市天目湖保护条例](原文/常州市天目湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b) | 49 | [第 2 条 · 地域和事项](条文补录301.lean#L447) · [第 4 条 · 义务](行为规范001.lean#L390) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 制定编制主体](条文补录2201.lean#L90) · [第 7 条 · 鼓励事项](条文补录1501.lean#L194) · [第 14 条 · 义务](行为规范001.lean#L394) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 16 条 · 禁止行为](条文补录001.lean#L849) · [第 17 条 · 禁止行为](条文补录001.lean#L871) · [第 18 条 · 分项禁止](条文补录301.lean#L464) · [第 19 条 · 分句条件义务](条文补录601.lean#L209) · [第 20 条 · 义务](行为规范001.lean#L398) · [第 21 条 · 义务](行为规范001.lean#L402) · [第 23 条 · 义务](行为规范001.lean#L406) · [第 24 条 · 分句条件义务](条文补录601.lean#L222) · [第 25 条 · 义务](行为规范001.lean#L410) · [第 26 条 · 明示途径核对](条文补录2701.lean#L90) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 28 条 · 条件义务](条文补录401.lean#L431) · [第 30 条 · 义务](行为规范001.lean#L414) · [第 31 条 · 义务](行为规范001.lean#L418) · [第 32 条 · 义务](行为规范001.lean#L422) · [第 33 条 · 义务](行为规范001.lean#L426) · [第 34 条 · 义务](行为规范001.lean#L430) · [第 35 条 · 义务](行为规范001.lean#L434) · [第 37 条 · 及时办理](条文补录1201.lean#L273) · [第 38 条 · 分句条件义务](条文补录601.lean#L235) · [第 39 条 · 义务](行为规范001.lean#L438) · [第 40 条 · 罚款区间](数值规则.lean#L124) · [第 42 条 · 罚款区间](条文补录001.lean#L888) · [第 43 条 · 罚款区间](条文补录001.lean#L904) · [第 44 条 · 罚款区间](条文补录001.lean#L918) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L234) |
| [常州市居家养老服务条例](原文/常州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a) | 60 | [第 2 条 · 地域和事项](条文补录301.lean#L486) · [第 5 条 · 加强工作](条文补录1701.lean#L207) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 村居委员会职责](条文补录701.lean#L66) · [第 8 条 · 义务](行为规范001.lean#L445) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 12 条 · 义务](行为规范001.lean#L449) · [第 13 条 · 条件义务](条文补录401.lean#L444) · [第 15 条 · 条件禁止](条文补录401.lean#L457) · [第 17 条 · 禁止](行为规范001.lean#L453) · [第 18 条 · 义务](行为规范001.lean#L457) · [第 19 条 · 义务](行为规范001.lean#L461) · [第 20 条 · 义务](行为规范001.lean#L465) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 22 条 · 并列四项任务](条文补录1101.lean#L611) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 24 条 · 义务](行为规范001.lean#L469) · [第 25 条 · 义务](行为规范001.lean#L473) · [第 26 条 · 鼓励事项](条文补录1501.lean#L208) · [第 27 条 · 鼓励事项](条文补录1501.lean#L222) · [第 28 条 · 各级职责](条文补录701.lean#L79) · [第 29 条 · 义务](行为规范001.lean#L477) · [第 30 条 · 义务](行为规范001.lean#L481) · [第 31 条 · 并列三项任务](条文补录1101.lean#L624) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 34 条 · 义务](行为规范001.lean#L485) · [第 35 条 · 会同办理](条文补录1201.lean#L286) · [第 36 条 · 组织开展活动](条文补录1701.lean#L220) · [第 37 条 · 制定文件](条文补录1601.lean#L272) · [第 38 条 · 会同办理](条文补录1201.lean#L299) · [第 39 条 · 义务](行为规范001.lean#L489) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 41 条 · 义务](行为规范001.lean#L493) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 43 条 · 标准规范核对](条文补录1401.lean#L130) · [第 44 条 · 各级职责](条文补录701.lean#L92) · [第 46 条 · 并列两项任务](条文补录1101.lean#L637) · [第 47 条 · 鼓励事项](条文补录1501.lean#L236) · [第 48 条 · 并列两项任务](条文补录1101.lean#L650) · [第 49 条 · 并列三项任务](条文补录1101.lean#L663) · [第 50 条 · 义务](行为规范001.lean#L497) · [第 51 条 · 义务](行为规范001.lean#L501) · [第 52 条 · 义务](行为规范001.lean#L505) · [第 53 条 · 义务](行为规范001.lean#L509) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 55 条 · 法律法规转致](条文补录1001.lean#L247) · [第 56 条 · 罚款区间](条文补录001.lean#L931) · [第 57 条 · 罚款区间](数值规则.lean#L137) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 60 条 · 施行日](条文补录001.lean#L944) |
| [常州市居民住宅区消防安全条例](原文/常州市居民住宅区消防安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L503) · [第 4 条 · 村居委员会职责](条文补录701.lean#L105) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 8 条 · 义务](行为规范001.lean#L516) · [第 9 条 · 分项义务](条文补录301.lean#L520) · [第 13 条 · 条件义务](条文补录401.lean#L470) · [第 14 条 · 加强工作](条文补录1701.lean#L233) · [第 15 条 · 分句条件义务](条文补录601.lean#L274) · [第 16 条 · 分句条件义务](条文补录601.lean#L287) · [第 17 条 · 条件许可行为](条文补录901.lean#L77) · [第 18 条 · 义务](行为规范001.lean#L520) · [第 19 条 · 义务](行为规范001.lean#L524) · [第 21 条 · 义务](行为规范001.lean#L528) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 23 条 · 义务](行为规范001.lean#L532) · [第 24 条 · 义务](行为规范001.lean#L536) · [第 26 条 · 数量下限](条文补录101.lean#L310) · [第 27 条 · 周期办理](条文补录1201.lean#L312) · [第 28 条 · 分句条件义务](条文补录601.lean#L300) · [第 29 条 · 并列两项任务](条文补录1101.lean#L676) · [第 30 条 · 村居委员会职责](条文补录701.lean#L118) · [第 31 条 · 加强工作](条文补录1701.lean#L246) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 34 条 · 义务](行为规范001.lean#L540) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 38 条 · 并列四项任务](条文补录1101.lean#L689) · [第 39 条 · 义务](行为规范001.lean#L544) · [第 40 条 · 义务](行为规范001.lean#L548) · [第 41 条 · 村居委员会职责](条文补录701.lean#L131) · [第 42 条 · 条件义务](条文补录401.lean#L483) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 44 条 · 罚款区间](条文补录001.lean#L957) · [第 46 条 · 法律法规转致](条文补录1001.lean#L273) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L286) · [48](施行日期.lean#L1) |
| [常州市文明行为促进条例](原文/常州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L544) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 5 条 · 清单职责适用](条文补录2001.lean#L55) · [第 6 条 · 村居委员会职责](条文补录701.lean#L144) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 并列义务](条文补录401.lean#L496) · [第 9 条 · 鼓励事项](条文补录1501.lean#L278) · [第 10 条 · 鼓励事项](条文补录1501.lean#L292) · [第 12 条 · 鼓励事项](条文补录1501.lean#L306) · [第 13 条 · 鼓励事项](条文补录1501.lean#L320) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 16 条 · 周期办理](条文补录1201.lean#L325) · [第 17 条 · 会同办理](条文补录1201.lean#L338) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 19 条 · 条件权利行使](条文补录901.lean#L90) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 22 条 · 鼓励事项](条文补录1501.lean#L334) · [第 23 条 · 义务](行为规范001.lean#L16) · [第 24 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 义务](行为规范001.lean#L24) · [第 26 条 · 并列三项任务](条文补录1101.lean#L702) · [第 27 条 · 明示途径核对](条文补录2701.lean#L103) · [第 28 条 · 鼓励事项](条文补录1501.lean#L348) · [第 31 条 · 并列义务](条文补录401.lean#L509) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L299) |
| [常州市新能源产业促进条例](原文/常州市新能源产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58) | 54 | [第 4 条 · 加强工作](条文补录1701.lean#L259) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L555) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 11 条 · 义务](行为规范001.lean#L559) · [第 12 条 · 义务](行为规范001.lean#L563) · [第 13 条 · 并列三项任务](条文补录1101.lean#L715) · [第 14 条 · 并列行为核对](条文补录2301.lean#L96) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 16 条 · 会同办理](条文补录1201.lean#L364) · [第 17 条 · 实施事项](条文补录1701.lean#L272) · [第 19 条 · 并列两项任务](条文补录1101.lean#L728) · [第 20 条 · 义务](行为规范001.lean#L567) · [第 21 条 · 并列两项任务](条文补录1101.lean#L741) · [第 22 条 · 义务](行为规范001.lean#L571) · [第 23 条 · 义务](行为规范001.lean#L575) · [第 24 条 · 结合特定情况办理](条文补录1801.lean#L142) · [第 25 条 · 并列三项任务](条文补录1101.lean#L754) · [第 26 条 · 义务](行为规范001.lean#L579) · [第 28 条 · 并列三项任务](条文补录1101.lean#L767) · [第 30 条 · 支持事项](条文补录1501.lean#L376) · [第 31 条 · 并列三项任务](条文补录1101.lean#L780) · [第 32 条 · 会同办理](条文补录1201.lean#L377) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 34 条 · 会同办理](条文补录1201.lean#L390) · [第 35 条 · 支持事项](条文补录1501.lean#L390) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 37 条 · 义务](行为规范001.lean#L583) · [第 38 条 · 鼓励事项](条文补录1501.lean#L404) · [第 39 条 · 分句条件义务](条文补录601.lean#L313) · [第 40 条 · 条件义务](条文补录401.lean#L522) · [第 42 条 · 会同办理](条文补录1201.lean#L403) · [第 44 条 · 并列三项任务](条文补录1101.lean#L793) · [第 46 条 · 并列三项任务](条文补录1101.lean#L806) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 48 条 · 义务](行为规范001.lean#L587) · [第 49 条 · 义务](行为规范001.lean#L591) · [第 50 条 · 加强工作](条文补录1701.lean#L285) · [第 51 条 · 并列五项任务](条文补录1101.lean#L819) · [第 52 条 · 加强工作](条文补录1701.lean#L298) · [第 54 条 · 施行日](条文补录001.lean#L970) |
| [常州市旅游促进条例](原文/常州市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e) | 55 | [第 2 条 · 地域和事项](条文补录301.lean#L561) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 加强工作](条文补录1701.lean#L311) · [第 10 条 · 规定要求核对](条文补录1401.lean#L143) · [第 11 条 · 制定文件](条文补录1601.lean#L363) · [第 12 条 · 并列五项任务](条文补录1101.lean#L832) · [第 13 条 · 制定文件](条文补录1601.lean#L376) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 15 条 · 并列两项任务](条文补录1101.lean#L845) · [第 16 条 · 并列两项任务](条文补录1101.lean#L858) · [第 17 条 · 并列两项任务](条文补录1101.lean#L871) · [第 18 条 · 并列两项任务](条文补录1101.lean#L884) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 20 条 · 并列两项任务](条文补录1101.lean#L897) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 24 条 · 并列两项任务](条文补录1101.lean#L910) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 26 条 · 规定要求核对](条文补录1401.lean#L156) · [第 29 条 · 组织活动](条文补录1701.lean#L324) · [第 30 条 · 义务](行为规范001.lean#L598) · [第 31 条 · 义务](行为规范001.lean#L602) · [第 32 条 · 义务](行为规范001.lean#L606) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 35 条 · 义务](行为规范001.lean#L610) · [第 36 条 · 义务](行为规范001.lean#L614) · [第 37 条 · 阶段义务](条文补录501.lean#L171) · [第 38 条 · 并列义务](条文补录401.lean#L535) · [第 41 条 · 并列义务](条文补录401.lean#L548) · [第 42 条 · 及时办理](条文补录1201.lean#L416) · [第 43 条 · 条件义务](条文补录401.lean#L561) · [第 44 条 · 禁止](行为规范001.lean#L618) · [第 45 条 · 义务](行为规范001.lean#L622) · [第 47 条 · 义务](行为规范001.lean#L626) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 49 条 · 义务](行为规范001.lean#L630) · [第 50 条 · 社会公开](条文补录1201.lean#L429) · [第 51 条 · 法律法规转致](条文补录1001.lean#L312) · [第 52 条 · 罚款区间](数值规则.lean#L150) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L325) |
| [常州市水生态环境保护条例](原文/常州市水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0) | 60 | [第 4 条 · 鼓励事项](条文补录1501.lean#L418) · [第 6 条 · 鼓励事项](条文补录1501.lean#L432) · [第 7 条 · 并列两项任务](条文补录1101.lean#L923) · [第 8 条 · 各级职责](条文补录701.lean#L157) · [第 9 条 · 规定要求核对](条文补录1401.lean#L169) · [第 10 条 · 义务](行为规范001.lean#L31) · [第 13 条 · 义务](行为规范001.lean#L35) · [第 14 条 · 组织活动](条文补录1701.lean#L337) · [第 15 条 · 会同办理](条文补录1201.lean#L442) · [第 16 条 · 义务](行为规范001.lean#L39) · [第 17 条 · 并列两项任务](条文补录1101.lean#L936) · [第 18 条 · 并列两项任务](条文补录1101.lean#L949) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 20 条 · 义务](行为规范001.lean#L43) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 25 条 · 义务](行为规范001.lean#L47) · [第 26 条 · 分句条件义务](条文补录601.lean#L326) · [第 27 条 · 组织活动](条文补录1701.lean#L350) · [第 30 条 · 制定文件](条文补录1601.lean#L428) · [第 32 条 · 并列两项任务](条文补录1101.lean#L962) · [第 33 条 · 条件义务](条文补录401.lean#L574) · [第 34 条 · 义务](行为规范001.lean#L51) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 36 条 · 并列两项任务](条文补录1101.lean#L975) · [第 37 条 · 分句条件义务](条文补录601.lean#L339) · [第 38 条 · 制定文件](条文补录1601.lean#L441) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 40 条 · 条件义务](条文补录401.lean#L587) · [第 41 条 · 书面方式](条文补录1201.lean#L455) · [第 42 条 · 条件义务](条文补录401.lean#L600) · [第 44 条 · 及时办理](条文补录1201.lean#L468) · [第 45 条 · 并列两项任务](条文补录1101.lean#L988) · [第 46 条 · 健全或完善事项](条文补录1601.lean#L454) · [第 47 条 · 并列五项任务](条文补录1101.lean#L1001) · [第 48 条 · 编制文件](条文补录1601.lean#L467) · [第 50 条 · 分句条件义务](条文补录601.lean#L352) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 52 条 · 并列行为核对](条文补录2301.lean#L110) · [第 53 条 · 加强工作](条文补录1701.lean#L363) · [第 54 条 · 主体许可行为](条文补录901.lean#L103) · [第 55 条 · 阶段义务](条文补录501.lean#L184) · [第 56 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 57 条 · 法律法规转致](条文补录1001.lean#L338) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L351) |
| [常州市河道保护管理条例](原文/常州市河道保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb) | 48 | [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 加强工作](条文补录1701.lean#L376) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 8 条 · 组织实施主体](条文补录2201.lean#L103) · [第 9 条 · 分句条件义务](条文补录601.lean#L391) · [第 10 条 · 会同办理](条文补录1201.lean#L481) · [第 12 条 · 条件义务](条文补录401.lean#L613) · [第 15 条 · 义务](行为规范001.lean#L637) · [第 16 条 · 规划方案核对](条文补录1401.lean#L195) · [第 17 条 · 加强工作](条文补录1701.lean#L389) · [第 18 条 · 义务](行为规范001.lean#L641) · [第 19 条 · 义务](行为规范001.lean#L645) · [第 20 条 · 义务](行为规范001.lean#L649) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 23 条 · 会同办理](条文补录1201.lean#L494) · [第 24 条 · 义务](行为规范001.lean#L653) · [第 25 条 · 义务](行为规范001.lean#L657) · [第 26 条 · 义务](行为规范001.lean#L661) · [第 27 条 · 分句条件义务](条文补录601.lean#L404) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 29 条 · 及时办理](条文补录1201.lean#L507) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 31 条 · 义务](行为规范001.lean#L665) · [第 32 条 · 加强工作](条文补录1701.lean#L402) · [第 34 条 · 分句条件义务](条文补录601.lean#L430) · [第 35 条 · 条件义务](条文补录401.lean#L626) · [第 37 条 · 条件义务](条文补录401.lean#L639) · [第 38 条 · 分项义务](条文补录301.lean#L577) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 41 条 · 鼓励事项](条文补录1501.lean#L446) · [第 42 条 · 并列三项任务](条文补录1101.lean#L1014) · [第 43 条 · 义务](行为规范001.lean#L669) · [第 44 条 · 条件义务](条文补录401.lean#L652) · [第 45 条 · 法律法规转致](条文补录1001.lean#L364) · [第 46 条 · 罚款区间](数值规则.lean#L163) · [第 48 条 · 施行日](条文补录001.lean#L983) |
| [常州市焦溪古镇保护条例](原文/常州市焦溪古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374) | 35 | [第 3 条 · 并列原则核对](条文补录1401.lean#L208) · [第 4 条 · 义务](行为规范001.lean#L676) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 义务](行为规范001.lean#L680) · [第 8 条 · 分句条件义务](条文补录601.lean#L443) · [第 14 条 · 义务](行为规范001.lean#L684) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 义务](行为规范001.lean#L688) · [第 19 条 · 条件义务](条文补录401.lean#L665) · [第 20 条 · 义务](行为规范001.lean#L692) · [第 21 条 · 义务](行为规范001.lean#L696) · [第 22 条 · 分句条件义务](条文补录601.lean#L456) · [第 24 条 · 分句条件义务](条文补录601.lean#L469) · [第 25 条 · 义务](行为规范001.lean#L700) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 27 条 · 鼓励事项](条文补录1501.lean#L460) · [第 29 条 · 义务](行为规范001.lean#L704) · [第 30 条 · 规划方案核对](条文补录1401.lean#L221) · [第 31 条 · 法律法规转致](条文补录1001.lean#L377) · [第 32 条 · 罚款区间](数值规则.lean#L176) · [第 33 条 · 罚款区间](条文补录001.lean#L996) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L390) |
| [常州市生活垃圾分类管理条例](原文/常州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef) | 58 | [第 2 条 · 地域和事项](条文补录301.lean#L598) · [第 5 条 · 村居委员会职责](条文补录701.lean#L170) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 义务](行为规范001.lean#L711) · [第 9 条 · 义务](行为规范001.lean#L715) · [第 10 条 · 会同办理](条文补录1201.lean#L520) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 12 条 · 会同办理](条文补录1201.lean#L533) · [第 13 条 · 并列公开核对](条文补录2301.lean#L124) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 15 条 · 条件许可行为](条文补录901.lean#L116) · [第 16 条 · 禁止](行为规范001.lean#L719) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 22 条 · 条件许可行为](条文补录901.lean#L129) · [第 23 条 · 组织实施主体](条文补录2201.lean#L116) · [第 24 条 · 并列行为核对](条文补录2301.lean#L138) · [第 27 条 · 义务](行为规范001.lean#L723) · [第 30 条 · 条件义务](条文补录401.lean#L678) · [第 31 条 · 提前量](条文补录101.lean#L322) · [第 32 条 · 义务](行为规范001.lean#L727) · [第 33 条 · 并列四项任务](条文补录1101.lean#L1027) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 36 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 37 条 · 义务](行为规范001.lean#L731) · [第 38 条 · 义务](行为规范001.lean#L735) · [第 39 条 · 推动职责核对](条文补录2801.lean#L247) · [第 40 条 · 加强工作](条文补录1701.lean#L415) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 42 条 · 义务](行为规范001.lean#L739) · [第 43 条 · 义务](行为规范001.lean#L743) · [第 45 条 · 制定文件](条文补录1601.lean#L519) · [第 46 条 · 明示途径核对](条文补录2701.lean#L116) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 49 条 · 义务](行为规范001.lean#L747) · [第 50 条 · 并列义务](条文补录401.lean#L691) · [第 53 条 · 法律法规转致](条文补录1001.lean#L403) · [第 54 条 · 罚款区间](数值规则.lean#L189) · [第 55 条 · 罚款区间](条文补录001.lean#L1009) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L416) |
| [常州市电梯安全管理条例](原文/常州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08) | 61 | [第 2 条 · 地域和事项](条文补录301.lean#L615) · [第 4 条 · 加强工作](条文补录1701.lean#L428) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范001.lean#L754) · [第 7 条 · 义务](行为规范001.lean#L758) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 义务](行为规范001.lean#L762) · [第 12 条 · 义务](行为规范001.lean#L766) · [第 15 条 · 并列原则核对](条文补录1401.lean#L234) · [第 16 条 · 制定编制主体](条文补录2201.lean#L129) · [第 19 条 · 日数余量](条文补录001.lean#L1023) · [第 20 条 · 义务](行为规范001.lean#L770) · [第 21 条 · 并列义务](条文补录401.lean#L704) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 23 条 · 条件义务](条文补录401.lean#L717) · [第 25 条 · 鼓励事项](条文补录1501.lean#L474) · [第 26 条 · 列举情形之一](条文补录301.lean#L633) · [第 29 条 · 分项禁止](条文补录301.lean#L654) · [第 30 条 · 数量下限](条文补录101.lean#L333) · [第 31 条 · 禁止](行为规范001.lean#L774) · [第 32 条 · 期限余量](数值规则.lean#L202) · [第 33 条 · 义务](行为规范001.lean#L778) · [第 34 条 · 任一情形](条文补录001.lean#L1047) · [第 35 条 · 日数余量](条文补录001.lean#L1063) · [第 36 条 · 义务](行为规范001.lean#L782) · [第 37 条 · 工作日数余量](条文补录001.lean#L1076) · [第 38 条 · 义务](行为规范001.lean#L786) · [第 39 条 · 义务](行为规范001.lean#L790) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 43 条 · 义务](行为规范001.lean#L794) · [第 44 条 · 义务](行为规范001.lean#L798) · [第 45 条 · 分项义务](条文补录301.lean#L676) · [第 46 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 48 条 · 义务](行为规范001.lean#L802) · [第 49 条 · 义务](行为规范001.lean#L806) · [第 50 条 · 立即办理](条文补录1201.lean#L546) · [第 52 条 · 立即办理](条文补录1201.lean#L559) · [第 53 条 · 义务](行为规范001.lean#L810) · [第 54 条 · 罚款区间](条文补录001.lean#L1091) · [第 55 条 · 罚款区间](条文补录001.lean#L1104) · [第 56 条 · 罚款区间](条文补录001.lean#L1117) · [第 57 条 · 罚款区间](条文补录001.lean#L1133) · [第 58 条 · 罚款区间](条文补录001.lean#L1146) · [第 59 条 · 罚款区间](条文补录001.lean#L1159) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L429) |
| [常州市科技创新促进条例](原文/常州市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9) | 76 | [第 4 条 · 加强工作](条文补录1701.lean#L441) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 阶段义务](条文补录501.lean#L197) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1105) · [第 12 条 · 支持事项](条文补录1501.lean#L488) · [第 13 条 · 义务](行为规范001.lean#L817) · [第 14 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 16 条 · 会同办理](条文补录1201.lean#L572) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L571) · [第 20 条 · 数量下限](条文补录101.lean#L355) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L584) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L597) · [第 25 条 · 支持事项](条文补录1501.lean#L502) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 38 条 · 义务](行为规范001.lean#L821) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L516) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 42 条 · 健全或完善事项](条文补录1601.lean#L623) · [第 44 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L636) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 49 条 · 加强工作](条文补录1701.lean#L454) · [第 50 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 51 条 · 办理程度核对](条文补录2501.lean#L117) · [第 52 条 · 鼓励事项](条文补录1501.lean#L530) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L649) · [第 54 条 · 支持事项](条文补录1501.lean#L544) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 59 条 · 并列两项任务](条文补录1101.lean#L1170) · [第 60 条 · 义务](行为规范001.lean#L825) · [第 61 条 · 义务](行为规范001.lean#L829) · [第 62 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 63 条 · 义务](行为规范001.lean#L833) · [第 64 条 · 鼓励事项](条文补录1501.lean#L558) · [第 65 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 66 条 · 并列三项任务](条文补录1101.lean#L1209) · [第 67 条 · 会同办理](条文补录1201.lean#L585) · [第 68 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 69 条 · 义务](行为规范001.lean#L837) · [第 70 条 · 义务](行为规范001.lean#L841) · [第 71 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 73 条 · 会同办理](条文补录1201.lean#L598) · [第 74 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 76 条 · 施行日](条文补录001.lean#L1172) |
| [常州市租赁厂房安全管理规定](原文/常州市租赁厂房安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L694) · [第 5 条 · 并列四项任务](条文补录1101.lean#L1235) · [第 6 条 · 直接负责事项](条文补录801.lean#L251) · [第 7 条 · 规定要求核对](条文补录1401.lean#L247) · [第 8 条 · 并列行为核对](条文补录2301.lean#L152) · [第 9 条 · 分句条件义务](条文补录601.lean#L482) · [第 10 条 · 日数余量](条文补录001.lean#L1185) · [第 11 条 · 义务](行为规范001.lean#L848) · [第 12 条 · 分句条件义务](条文补录601.lean#L495) · [第 14 条 · 义务](行为规范001.lean#L852) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 16 条 · 义务](行为规范001.lean#L856) · [第 17 条 · 义务](行为规范001.lean#L860) · [第 18 条 · 及时办理](条文补录1201.lean#L611) · [第 19 条 · 罚款区间](数值规则.lean#L216) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 21 条 · 义务](行为规范001.lean#L864) · [第 22 条 · 施行日](条文补录001.lean#L1198) |
| [常州市网络餐饮服务食品安全管理若干规定](原文/常州市网络餐饮服务食品安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a) | 16 | [第 3 条 · 日数余量](条文补录001.lean#L1211) · [第 4 条 · 条件义务](条文补录401.lean#L730) · [第 5 条 · 分句条件义务](条文补录601.lean#L508) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 9 条 · 主体许可行为](条文补录901.lean#L142) · [第 10 条 · 罚款区间](数值规则.lean#L231) · [第 11 条 · 数量下限](条文补录101.lean#L369) · [第 12 条 · 义务](行为规范001.lean#L871) · [第 13 条 · 义务](行为规范001.lean#L875) · [第 14 条 · 义务](行为规范001.lean#L879) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 16 条 · 施行日](条文补录001.lean#L1224) |
| [常州市轨道交通条例](原文/常州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272) | 59 | [第 2 条 · 地域和事项](条文补录301.lean#L711) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 义务](行为规范001.lean#L886) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L168) · [第 9 条 · 分句条件义务](条文补录601.lean#L534) · [第 10 条 · 工作日数余量](条文补录001.lean#L1237) · [第 14 条 · 条件禁止](条文补录401.lean#L743) · [第 15 条 · 分句条件义务](条文补录601.lean#L547) · [第 17 条 · 办理管理主体](条文补录2201.lean#L142) · [第 19 条 · 阶段义务](条文补录501.lean#L210) · [第 20 条 · 工作日数余量](条文补录001.lean#L1252) · [第 21 条 · 制定文件](条文补录1601.lean#L714) · [第 23 条 · 义务](行为规范001.lean#L890) · [第 24 条 · 条件义务](条文补录401.lean#L756) · [第 25 条 · 义务](行为规范001.lean#L894) · [第 26 条 · 义务](行为规范001.lean#L898) · [第 27 条 · 义务](行为规范001.lean#L902) · [第 28 条 · 义务](行为规范001.lean#L906) · [第 29 条 · 清单义务适用](条文补录2001.lean#L83) · [第 31 条 · 义务](行为规范001.lean#L910) · [第 32 条 · 制定编制主体](条文补录2201.lean#L155) · [第 33 条 · 条件义务](条文补录401.lean#L769) · [第 37 条 · 工作日数余量](条文补录001.lean#L1273) · [第 38 条 · 义务](行为规范001.lean#L914) · [第 39 条 · 义务](行为规范001.lean#L918) · [第 40 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 42 条 · 禁止行为](条文补录001.lean#L1286) · [第 44 条 · 并列义务](条文补录401.lean#L782) · [第 45 条 · 义务](行为规范001.lean#L922) · [第 46 条 · 及时办理](条文补录1201.lean#L624) · [第 47 条 · 义务](行为规范001.lean#L926) · [第 48 条 · 义务](行为规范001.lean#L930) · [第 49 条 · 罚款区间](条文补录001.lean#L1306) · [第 50 条 · 罚款区间](条文补录001.lean#L1323) · [第 52 条 · 罚款区间](数值规则.lean#L246) · [第 53 条 · 罚款上限](条文补录101.lean#L383) · [第 54 条 · 罚款上限](条文补录101.lean#L394) · [第 55 条 · 罚款上限](条文补录101.lean#L406) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L455) |
| [常州市道路交通安全条例](原文/常州市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4) | 66 | [第 4 条 · 并列六项任务](条文补录1101.lean#L1261) · [第 5 条 · 职责分工事项](条文补录801.lean#L281) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 8 条 · 并列行为核对](条文补录2301.lean#L166) · [第 10 条 · 编制文件](条文补录1601.lean#L740) · [第 12 条 · 条件义务](条文补录401.lean#L795) · [第 13 条 · 禁止](行为规范001.lean#L937) · [第 15 条 · 提前量](条文补录101.lean#L418) · [第 16 条 · 普遍禁止](条文补录701.lean#L183) · [第 17 条 · 分项义务](条文补录301.lean#L728) · [第 18 条 · 义务](行为规范001.lean#L941) · [第 19 条 · 日数余量](条文补录001.lean#L1342) · [第 21 条 · 分项义务](条文补录301.lean#L747) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 24 条 · 鼓励事项](条文补录1501.lean#L572) · [第 25 条 · 鼓励事项](条文补录1501.lean#L586) · [第 26 条 · 义务与禁止](条文补录601.lean#L560) · [第 27 条 · 分项义务](条文补录301.lean#L770) · [第 28 条 · 并列四项任务](条文补录1101.lean#L1274) · [第 29 条 · 条件义务](条文补录401.lean#L808) · [第 30 条 · 未满周岁](条文补录101.lean#L429) · [第 32 条 · 分项义务](条文补录301.lean#L792) · [第 33 条 · 分项义务](条文补录301.lean#L819) · [第 34 条 · 分项义务](条文补录301.lean#L841) · [第 40 条 · 两项禁止](条文补录601.lean#L573) · [第 42 条 · 条件义务](条文补录401.lean#L821) · [第 43 条 · 并列原则核对](条文补录1401.lean#L273) · [第 44 条 · 加强工作](条文补录1701.lean#L467) · [第 45 条 · 义务](行为规范001.lean#L945) · [第 46 条 · 加强工作](条文补录1701.lean#L480) · [第 47 条 · 义务](行为规范001.lean#L949) · [第 49 条 · 任一情形](条文补录001.lean#L1355) · [第 50 条 · 任一情形](条文补录001.lean#L1373) · [第 51 条 · 主体权利行使](条文补录901.lean#L155) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 61 条 · 罚款区间](数值规则.lean#L262) · [第 63 条 · 任一情形](条文补录001.lean#L1396) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L481) |
| [常州市锡剧保护传承条例](原文/常州市锡剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L863) · [第 5 条 · 鼓励事项](条文补录1501.lean#L600) · [第 6 条 · 直接负责事项](条文补录801.lean#L296) · [第 7 条 · 鼓励事项](条文补录1501.lean#L614) · [第 8 条 · 支持事项](条文补录1501.lean#L628) · [第 10 条 · 义务](行为规范001.lean#L956) · [第 12 条 · 并列四项任务](条文补录1101.lean#L1287) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 17 条 · 会同办理](条文补录1201.lean#L637) · [第 18 条 · 并列五项任务](条文补录1101.lean#L1313) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 20 条 · 鼓励事项](条文补录1501.lean#L642) · [第 21 条 · 并列义务](条文补录401.lean#L834) · [第 22 条 · 办理程度核对](条文补录2501.lean#L130) · [第 23 条 · 周期办理](条文补录1201.lean#L650) · [第 24 条 · 推进职责核对](条文补录2801.lean#L260) · [第 26 条 · 支持事项](条文补录1501.lean#L656) · [第 27 条 · 义务](行为规范001.lean#L960) · [第 28 条 · 施行日](条文补录001.lean#L1413) |
