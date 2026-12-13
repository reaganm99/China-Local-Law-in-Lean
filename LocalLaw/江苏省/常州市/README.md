# 常州市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 30 件**　共归档 30 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,534 / 1,534 个可计条号，其中 1,504 条涉及具体规则，另有 30 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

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

> 第七条　本市实行犬只狂犬病强制免疫制度。
> 犬只出生满九十日起三十日内以及免疫有效期届满前，养犬人应当为犬只免疫接种狂犬病疫苗，并取得动物诊疗机构出具的犬只狂犬病免疫证明。

[第 7 条 · 养犬人取得免疫证明的义务 · 查看 Lean 形式化](常州市养犬管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬人取得免疫证明的义务。在条文规定的初次及续期节点，养犬人应取得动物诊疗机构出具的犬只狂犬病免疫证明。 -/
def satisfiesCertificateDuty (dutyDue clinicCertificate : Bool) : Bool :=
  !dutyDue || clinicCertificate

theorem dueCertificateRequiresClinic (clinicCertificate : Bool) :
    satisfiesCertificateDuty true clinicCertificate = clinicCertificate := by
  cases clinicCertificate <;> rfl

example : satisfiesCertificateDuty true true = true := rfl
example : satisfiesCertificateDuty true false = false := rfl
```

</details>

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

### [常州市劳动教育促进条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef)

索引公布日 2023-08-08，施行日 2023-10-01。

> 第二十条　新建、改建、扩建学校，应当符合国家和省有关学校建设标准，并根据国家课程方案和课程标准配套建设、配备劳动教育设施设备。教育行政部门应当给予指导和监督。
> 学校应当利用劳技室、实验室、实训室等校内场地设施，依托相关公共服务场所和教育基地等社会资源，拓展劳动教育教学场所。

[第 20 条 · 学校新建、改建和扩建 · 查看 Lean 形式化](常州市劳动教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校新建、改建和扩建。三类建设均须符合国家和省学校建设标准，并按国家课程方案和课程标准配套建设、配备劳动教育设施设备 -/
def schoolProjectCompliance
    (newBuild renovation expansion nationalStandards provincialStandards laborFacilities : Bool) :
    Bool :=
  !(newBuild || renovation || expansion) ||
    (nationalStandards && provincialStandards && laborFacilities)

theorem schoolProjectCompliance_forExpansion
    (newBuild renovation nationalStandards provincialStandards laborFacilities : Bool) :
    schoolProjectCompliance newBuild renovation true nationalStandards provincialStandards
      laborFacilities = (nationalStandards && provincialStandards && laborFacilities) := by
  cases newBuild <;> cases renovation <;> rfl

example : schoolProjectCompliance false true false true true true = true := by decide
example : schoolProjectCompliance true false false true false true = false := by decide
example : schoolProjectCompliance false false true true true false = false := by decide
```

</details>

> 第二十九条　鼓励职业院校、普通高等学校利用工程训练中心、创新实验室、众创空间等平台，建立智慧性和创造性劳动实践场所，为中小学校开展劳动教育提供支持。
> 具备条件的高等职业院校、普通高等学校可以结合学科专业优势，开展劳动教育研究，开设劳动教育指导课程，为中小学校劳动教育师资提供培训服务。

[第 29 条 · 有条件高校对中小学劳动教育的支持 · 查看 Lean 形式化](常州市劳动教育促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有条件高校对中小学劳动教育的支持。第二款所列研究、指导课程及师资培训适用于具备条件的高等职业院校或普通高等学校，并结合其学科专业优势 -/
def higherEdSupport (vocationalCollege university qualified specialtyBased : Bool) : Bool :=
  (vocationalCollege || university) && qualified && specialtyBased

theorem higherEdSupport_givenUniversity (vocationalCollege qualified : Bool) :
    higherEdSupport vocationalCollege true qualified true = qualified := by
  cases vocationalCollege <;> cases qualified <;> decide

example : higherEdSupport true false true true = true := by decide
example : higherEdSupport false true false true = false := by decide
example : higherEdSupport true false true false = false := by decide
```

</details>

### [常州市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0)

索引公布日 2017-01-25，施行日 2017-06-01。

> 第九条　未公布为历史文化街区，具有下列条件之一的，市、辖市人民政府可以确定公布为历史地段：
> （一）具有比较完整的传统格局和历史风貌，并有一定规模的区域；
> （二）具有典型性和鲜明性，能够反映一定历史时期的民族、地方特色的区域；
> （三）具有丰富的历史文化遗存，并有一定规模的区域。

[第 9 条 · 历史地段确定公布的候选条件 · 查看 Lean 形式化](常州市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史地段确定公布的候选条件。未公布为历史文化街区并满足三类条件中至少一类的，市、辖市人民政府可以确定公布为历史地段。 -/
def mayDesignateHistoricArea
    (publishedDistrict traditionalPattern sufficientScale distinctiveCharacter richRemains : Bool) :
    Bool :=
  !publishedDistrict &&
    ((traditionalPattern && sufficientScale) || distinctiveCharacter ||
      (richRemains && sufficientScale))

theorem publishedDistrictExcludedFromHistoricAreaRoute
    (traditionalPattern sufficientScale distinctiveCharacter richRemains : Bool) :
    mayDesignateHistoricArea true traditionalPattern sufficientScale distinctiveCharacter
      richRemains = false := rfl

example : mayDesignateHistoricArea false false false true false = true := rfl
example : mayDesignateHistoricArea false false false false true = false := rfl
```

</details>

> 第十一条　经国家、省、市人民政府批准公布的保护对象，直接列入保护名录。
> 其他保护对象由市城乡规划、文物等行政主管部门在征求利害关系人和社会公众意见，并经专家论证、社会公示等程序，报市人民政府批准后列入保护名录。

[第 11 条 · 保护对象列入保护名录 · 查看 Lean 形式化](常州市历史文化名城保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护对象列入保护名录。国家、省、市政府批准公布的对象直接列入。其他对象经相关市级主管部门征求两类意见、专家论证、社会公示等程序并报市政府批准后列入。 -/
structure OtherListingProcedure where
  handledByCompetentMunicipalDepartments : Bool
  stakeholdersConsulted : Bool
  publicConsulted : Bool
  expertsReviewed : Bool
  publiclyNotified : Bool
  otherRequiredStepsCompleted : Bool
  municipalApproval : Bool

def entersProtectionList (approvedAndPublishedByEligibleGovernment : Bool)
    (procedure : OtherListingProcedure) : Bool :=
  approvedAndPublishedByEligibleGovernment ||
    (procedure.handledByCompetentMunicipalDepartments &&
     procedure.stakeholdersConsulted && procedure.publicConsulted &&
     procedure.expertsReviewed && procedure.publiclyNotified &&
     procedure.otherRequiredStepsCompleted && procedure.municipalApproval)

theorem publishedProtectionObjectListed (procedure : OtherListingProcedure) :
    entersProtectionList true procedure = true := rfl

example : entersProtectionList false ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : entersProtectionList false ⟨true, true, false, true, true, true, true⟩ = false := rfl
```

</details>

> 第十九条　经批准的保护规划，不得擅自修改；确需修改的，组织编制机关应当提出修改论证报告，经原审批机关同意后，按照原审批程序报送审批。

[第 19 条 · 经批准保护规划的修改报批 · 查看 Lean 形式化](常州市历史文化名城保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准保护规划的修改报批。确需修改时，由组织编制机关提出修改论证报告，经原审批机关同意，再按原审批程序报送。 -/
def maySubmitApprovedPlanAmendment
    (necessary reportFromOrganizingBody originalAuthorityConsent originalProcedure : Bool) : Bool :=
  necessary && reportFromOrganizingBody && originalAuthorityConsent && originalProcedure

theorem planAmendmentRequiresOriginalAuthorityConsent (originalProcedure : Bool) :
    maySubmitApprovedPlanAmendment true true false originalProcedure = false := rfl

example : maySubmitApprovedPlanAmendment true true true true = true := rfl
example : maySubmitApprovedPlanAmendment true false true true = false := rfl
```

</details>

### [常州市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169)

索引公布日 2025-02-05，施行日 2025-07-01。

> 第三十八条　已建有综合管廊的区域，规划入廊的各类管线应当按照相关技术标准全部入廊，不得另行建设已规划入廊的管线。

[第 38 条 · 已建综合管廊地区的规划入廊管线 · 查看 Lean 形式化](常州市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建综合管廊地区的规划入廊管线。已建有综合管廊且管线规划入廊时，应按相关技术标准入廊并禁止另建 -/
def corridorPlacementCompliant
    (corridorExists plannedForCorridor placedToStandard builtSeparately : Bool) : Bool :=
  !(corridorExists && plannedForCorridor) || (placedToStandard && !builtSeparately)

theorem planned_line_cannot_be_built_separately (placedToStandard : Bool) :
    corridorPlacementCompliant true true placedToStandard true = false := by
  simp [corridorPlacementCompliant]

example : corridorPlacementCompliant true true true false = true := by decide
example : corridorPlacementCompliant true true false false = false := by decide
```

</details>

> 第四十条　综合管廊的运营管理和维护由综合管廊运营管理单位负责，入廊管线的日常管理和维护由管线权属单位、运营维护单位负责；另有约定的除外。
> 综合管廊运营管理单位应当统筹安排入廊管线权属单位、运营维护单位的日常管理和维护工作，配合、协助入廊管线权属单位、运营维护单位开展巡查、检测、维修、养护等。

[第 40 条 · 综合管廊和入廊管线的默认管理维护分工 · 查看 Lean 形式化](常州市地下管线管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合管廊和入廊管线的默认管理维护分工。无另行约定时按维护对象确定责任主体，综合管廊由运营管理单位负责，入廊管线由管线权属单位、运营维护单位负责 -/
inductive CorridorMaintenanceTarget where
  | corridor
  | installedPipeline

inductive CorridorMaintenanceParties where
  | corridorOperator
  | pipelineOwnersAndOperators
  deriving DecidableEq

def corridorDefaultMaintenance (target : CorridorMaintenanceTarget)
    (separateAgreement : Bool) : Option CorridorMaintenanceParties :=
  if separateAgreement then none
  else some (match target with
    | .corridor => .corridorOperator
    | .installedPipeline => .pipelineOwnersAndOperators)

theorem agreement_displaces_default_responsibilities (target : CorridorMaintenanceTarget) :
    corridorDefaultMaintenance target true = none := rfl

example : corridorDefaultMaintenance .installedPipeline false =
    some .pipelineOwnersAndOperators := by decide
example : corridorDefaultMaintenance .installedPipeline true ≠
    some .pipelineOwnersAndOperators := by decide
```

</details>

### [常州市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b)

索引公布日 2020-12-09，施行日 2021-03-01。

> 第十条　城市居住区和单位的绿地指标，不低于国家和省的规定。
> 城市重要地区和主要景观道路、河道两侧新建建设项目，应当在建设项目沿道路、河道一侧设置一定面积的集中绿地。具体办法由市城市绿化主管部门会同市自然资源和规划主管部门另行制定。

[第 10 条 · 城市居住区和单位的绿地指标 · 查看 Lean 形式化](常州市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市居住区和单位的绿地指标。将国家和省的最低指标分别作为同一单位下的数值下限。 -/
def meetsGreenMinima (actual national provincial : Nat) : Prop :=
  national ≤ actual ∧ provincial ≤ actual

theorem green_indicator_meets_both_minima {actual national provincial : Nat}
    (h : meetsGreenMinima actual national provincial) :
    national ≤ actual ∧ provincial ≤ actual :=
  ⟨h.1, h.2⟩

example : meetsGreenMinima 35 30 35 := by unfold meetsGreenMinima; decide
example : ¬ meetsGreenMinima 34 30 35 := by unfold meetsGreenMinima; decide
```

</details>

> 第十六条　市、辖市（区）城市绿化主管部门应当会同相关部门，对十公顷以上公园绿地、主要景观道路、一公顷以上城市广场的绿化工程设计方案，组织专家论证，广泛听取公众意见，相关费用由城市绿化主管部门承担。

[第 16 条 · 特定绿化工程设计方案 · 查看 Lean 形式化](常州市城市绿化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定绿化工程设计方案。按公园绿地、主要景观道路、城市广场区分专家论证与征询公众意见的适用范围。面积以平方米计。 -/
inductive GreenEngineeringSite where
  | parkGreenSpace
  | mainScenicRoad
  | urbanPlaza
  | other

def requiresDesignReview (site : GreenEngineeringSite) (squareMetres : Nat) : Bool :=
  match site with
  | .parkGreenSpace => decide (100000 ≤ squareMetres)
  | .mainScenicRoad => true
  | .urbanPlaza => decide (10000 ≤ squareMetres)
  | .other => false

theorem plaza_at_one_hectare_requires_review {squareMetres : Nat}
    (h : 10000 ≤ squareMetres) :
    requiresDesignReview .urbanPlaza squareMetres = true := by
  simp [requiresDesignReview, h]

example : requiresDesignReview .parkGreenSpace 100000 = true := by decide
example : requiresDesignReview .parkGreenSpace 99999 = false := by decide
example : requiresDesignReview .mainScenicRoad 0 = true := rfl
```

</details>

### [常州市天目湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b)

索引公布日 2021-04-16，施行日 2021-04-16。

> 第十条　核心保护区由下列区域构成：
> （一）以沙河、大溪水库取水口为中心，半径五百米范围内的陆域和水域；
> （二）沙河、大溪水库水域、岛屿和校核洪水位以下的区域。

[第 10 条 · 核心保护区的范围 · 查看 Lean 形式化](常州市天目湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区的范围。取水口五百米范围内的陆域和水域以及两座水库的水域、岛屿和校核洪水位以下的区域均属核心保护区。模型以距两个指定取水口中较近者的距离表示第一项条件。 -/
def inCoreProtectionArea (nearestIntakeDistanceMetres : Rat)
    (isLandOrWater reservoirWater reservoirIsland belowCheckFloodLevel : Bool) : Bool :=
  (isLandOrWater && decide (0 ≤ nearestIntakeDistanceMetres ∧ nearestIntakeDistanceMetres ≤ 500)) ||
    reservoirWater || reservoirIsland || belowCheckFloodLevel

theorem landAtRadiusBoundaryIncluded :
    inCoreProtectionArea 500 true false false false = true := by decide

example : inCoreProtectionArea 501 true false false false = false := by decide
example : inCoreProtectionArea 501 true false true false = true := by decide
```

</details>

> 第十二条　一般保护区由核心保护区和重要保护区以外的沙河、大溪水库流域范围构成。

[第 12 条 · 一般保护区的范围 · 查看 Lean 形式化](常州市天目湖保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般保护区的范围。一般保护区由沙河、大溪水库流域内扣除核心保护区和重要保护区后的范围构成。 -/
def inGeneralProtectionZone (inShaheOrDaxiWatershed inCore inImportant : Bool) :
    Bool :=
  inShaheOrDaxiWatershed && !inCore && !inImportant

theorem importantZoneExcludedFromGeneral (inWatershed inCore : Bool) :
    inGeneralProtectionZone inWatershed inCore true = false := by
  simp [inGeneralProtectionZone]

example : inGeneralProtectionZone true false false = true := rfl
example : inGeneralProtectionZone false false false = false := rfl
```

</details>

> 第十三条　溧阳市自然资源和规划主管部门会同有关部门和单位组织编制天目湖保护规划，经溧阳市人民政府批准后，报溧阳市人民代表大会常务委员会备案。
> 天目湖保护规划应当明确保护区具体范围。
> 天目湖保护规划应当自本条例施行之日起一年内编制完成。

[第 13 条 · 天目湖保护规划的编制、报批与备案 · 查看 Lean 形式化](常州市天目湖保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 天目湖保护规划的编制、报批与备案。以事实输入表示会同编制、保护区具体范围、施行后一年内编制完成、市政府批准以及批准后向市人大常委会报备案。 -/
def protectionPlanSatisfiesArticle13
    (jointlyPrepared specifiesZoneBoundaries completedWithinOneYear
     approvedByMunicipalGovernment filedWithStandingCommitteeAfterApproval : Bool) : Bool :=
  jointlyPrepared && specifiesZoneBoundaries && completedWithinOneYear &&
    approvedByMunicipalGovernment && filedWithStandingCommitteeAfterApproval

theorem approvalAloneDoesNotCompleteFiling :
    protectionPlanSatisfiesArticle13 true true true true false = false := by decide

example : protectionPlanSatisfiesArticle13 true true true true true = true := by decide
example : protectionPlanSatisfiesArticle13 true true false true true = false := by decide
```

</details>

> 第二十九条　加强保护区内车辆管理，核心保护区和重要保护区禁止危险化学品运输车辆进入。

[第 29 条 · 保护区车辆管理和危险化学品运输车辆禁入 · 查看 Lean 形式化](常州市天目湖保护条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区车辆管理和危险化学品运输车辆禁入。加强保护区内车辆管理。危险化学品运输车辆进入核心保护区或重要保护区时触发本条禁入规则。 -/
def protectedZoneVehicleRules (inGeneral inCore inImportant transportsHazardousChemicals : Bool) :
    Bool × Bool :=
  (inGeneral || inCore || inImportant, transportsHazardousChemicals && (inCore || inImportant))

theorem importantZoneTriggersTransportBan (inGeneral inCore : Bool) :
    (protectedZoneVehicleRules inGeneral inCore true true).2 = true := by
  simp [protectedZoneVehicleRules]

example : protectedZoneVehicleRules true false false true = (true, false) := rfl
example : protectedZoneVehicleRules false true false true = (true, true) := rfl
```

</details>

### [常州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a)

索引公布日 2025-02-05，施行日 2025-07-01。

> 第十四条　镇人民政府、街道办事处应当至少配置一个建筑面积不少于一千平方米的综合性养老服务中心，每个村和城市社区应当分别至少配置一个建筑面积不少于二百平方米、三百平方米的居家养老服务站。

[第 14 条 · 各辖区养老服务设施的最低配置 · 查看 Lean 形式化](常州市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各辖区养老服务设施的最低配置。镇和街道至少有一处建筑面积达1000平方米的综合中心，村和城市社区分别至少有一处建筑面积达200平方米、300平方米的服务站。输入为对应类别设施的建筑面积。 -/
inductive Jurisdiction14 where
  | townOrSubdistrict | village | urbanCommunity

def minimumArea14 : Jurisdiction14 → Nat
  | .townOrSubdistrict => 1000
  | .village => 200
  | .urbanCommunity => 300

def minimumProvision14 (jurisdiction : Jurisdiction14) (areas : List Nat) : Bool :=
  areas.any (fun area => decide (minimumArea14 jurisdiction ≤ area))

theorem single_facility_at_threshold_qualifies (jurisdiction : Jurisdiction14) :
    minimumProvision14 jurisdiction [minimumArea14 jurisdiction] = true := by
  cases jurisdiction <;> decide

example : minimumProvision14 .village [200] = true := by decide
example : minimumProvision14 .urbanCommunity [200, 200] = false := by decide
example : minimumProvision14 .townOrSubdistrict [] = false := by decide
```

</details>

> 第四十五条　本市推进建立养老服务顾问制度。县级市（区）人民政府应当按照常住老年人口的一定比例配备养老服务顾问，为居家老年人提供政策宣传、养老供需对接和服务引导等服务。

[第 45 条 · 养老服务顾问的三项列明服务 · 查看 Lean 形式化](常州市居家养老服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务顾问的三项列明服务。面向居家老年人的服务应包括政策宣传、养老供需对接和服务引导。模型核对三项列明服务。 -/
def namedServicesCovered45 (policyOutreach supplyDemandMatching serviceGuidance : Bool) : Bool :=
  policyOutreach && supplyDemandMatching && serviceGuidance

theorem missing_matching_leaves_service_gap (outreach guidance : Bool) :
    namedServicesCovered45 outreach false guidance = false := by
  cases outreach <;> cases guidance <;> decide

example : namedServicesCovered45 true true true = true := by decide
example : namedServicesCovered45 true true false = false := by decide
```

</details>

### [常州市居民住宅区消防安全条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41)

索引公布日 2026-06-08，施行日 2026-11-01。

> 第十条　本市实行居民住宅区消防安全统一管理人制度。居民住宅区应当确定消防安全统一管理人，对居民住宅区共有部分的消防安全实行统一管理。消防安全统一管理人应当协调、指导、督促业主和房屋使用人共同做好居民住宅区消防安全工作。
> 实行物业管理的居民住宅区，委托物业服务企业管理的，物业服务企业为消防安全统一管理人。物业服务合同应当约定消防安全防范服务事项，并不得违反法律、法规、规章、相关技术标准和其他消防安全规定；由业主自行管理的，自行管理机构为消防安全统一管理人，履行消防安全管理责任。
> 未实行物业管理的居民住宅区，村民委员会、居民委员会按照法律、法规、规章的规定履行消防安全责任。

[第 10 条 · 实行物业管理小区的消防安全统一管理人 · 查看 Lean 形式化](常州市居民住宅区消防安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实行物业管理小区的消防安全统一管理人。按委托物业服务企业管理或业主自行管理两种模式，确定消防安全统一管理人。 -/
inductive PropertyManagement where
  | commissionedCompany
  | ownersManaged
  | none

inductive UnifiedManager where
  | propertyServiceCompany
  | selfManagementBody

def designatedManager : PropertyManagement → Option UnifiedManager
  | .commissionedCompany => some .propertyServiceCompany
  | .ownersManaged => some .selfManagementBody
  | .none => none

theorem owners_managed_has_self_management_body :
    designatedManager .ownersManaged = some .selfManagementBody := rfl

example : designatedManager .commissionedCompany = some .propertyServiceCompany := rfl
example : designatedManager .commissionedCompany ≠ some .selfManagementBody := by
  intro h
  cases h
```

</details>

> 第十一条　消防安全统一管理人应当履行下列管理责任：
> （一）制定并实施管理区域的消防安全制度、操作规程，对相关工作人员进行消防安全培训。
> （二）定期对管理区域内的共用消防设施、器材进行维护管理，确保完好有效。
> （三）定期对管理区域内的共用部位开展防火检查、巡查，保障疏散通道、安全出口、消防车通道、消防车登高操作场地畅通。
> （四）组织开展经常性的消防宣传教育，督促业主、房屋使用人履行消防安全责任。
> （五）制定灭火和应急疏散预案，并定期组织开展面向业主、房屋使用人的消防演练。
> （六）按照规定建立并及时更新消防档案。
> （七）配合政府以及有关部门和单位、村民委员会、居民委员会开展消防安全工作。
> （八）及时向全体业主、业主委员会、物业管理委员会和村民委员会、居民委员会通报消防安全情况，提示消防安全风险；必要时向镇人民政府、街道办事处和有关部门报告。
> （九）法律、法规、规章规定，合同约定的其他消防安全责任。

[第 11 条 · 消防安全统一管理人的管理责任 · 查看 Lean 形式化](常州市居民住宅区消防安全条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防安全统一管理人的管理责任。统一管理人履行各项法定和约定管理责任，包括教育督促、档案、协作、通报和必要时的报告。各项履行状态作为输入。 -/
structure FireManagementDuties where
  rulesAndStaffTraining : Bool
  sharedEquipmentMaintenance : Bool
  inspectionsAndAccess : Bool
  educationAndSupervision : Bool
  emergencyPlanningAndDrills : Bool
  currentRecords : Bool
  cooperation : Bool
  timelyNoticeAndRiskInformation : Bool
  timelyReportWhenNecessary : Bool
  otherStatutoryAndContractualDuties : Bool

def fulfillsFireManagementDuties (reportNecessary : Bool) (duties : FireManagementDuties) :
    Bool :=
  duties.rulesAndStaffTraining && duties.sharedEquipmentMaintenance &&
  duties.inspectionsAndAccess && duties.educationAndSupervision &&
  duties.emergencyPlanningAndDrills && duties.currentRecords &&
  duties.cooperation && duties.timelyNoticeAndRiskInformation &&
  (!reportNecessary || duties.timelyReportWhenNecessary) &&
  duties.otherStatutoryAndContractualDuties

theorem necessaryReportCannotBeOmitted (duties : FireManagementDuties)
    (h : duties.timelyReportWhenNecessary = false) :
    fulfillsFireManagementDuties true duties = false := by
  simp [fulfillsFireManagementDuties, h]

example : fulfillsFireManagementDuties false
    ⟨true, true, true, true, true, true, true, true, false, true⟩ = true := rfl
example : fulfillsFireManagementDuties true
    ⟨true, true, true, true, true, true, true, true, false, true⟩ = false := rfl
```

</details>

> 第四十五条　违反本条例第三十五条第一款、第三十九条第二款规定，消防技术服务机构、消防审验技术服务机构、消防安全统一管理人未按照规定向市居民住宅区消防管理服务平台上传有关信息的，由消防救援、住房城乡建设部门按照各自职权责令限期改正，可以通报批评。

[第 45 条 · 未按规定上传相关信息的行政处理 · 查看 Lean 形式化](常州市居民住宅区消防安全条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未按规定上传相关信息的行政处理。对列明主体违反所引条款上传义务的情形，有职权的部门责令限期改正，并可通报批评。 -/
inductive UploadActor where
  | fireTechnicalService
  | fireAcceptanceTechnicalService
  | unifiedManager
  | other

def listedUploadActor : UploadActor → Bool
  | .other => false
  | _ => true

def correctionRequired (actor : UploadActor) (applicableDuty uploadCompliant hasAuthority : Bool) : Bool :=
  listedUploadActor actor && applicableDuty && !uploadCompliant && hasAuthority

def criticismPermitted (actor : UploadActor) (applicableDuty uploadCompliant hasAuthority : Bool) : Bool :=
  correctionRequired actor applicableDuty uploadCompliant hasAuthority

theorem upload_compliance_excludes_correction (actor : UploadActor) (duty authority : Bool) :
    correctionRequired actor duty true authority = false := by
  simp [correctionRequired]

example : correctionRequired .fireTechnicalService true false true = true := rfl
example : criticismPermitted .unifiedManager true false true = true := rfl
example : criticismPermitted .unifiedManager true false false = false := rfl
example : correctionRequired .other true false true = false := rfl
```

</details>

> 第四十八条　本条例自2026年11月1日起施行。

[第 48 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [常州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f)

索引公布日 2024-08-09，施行日 2024-09-01。

> 第三十二条　因文明行为受到表彰的信息或者因不文明行为受到处罚的信息，有关部门应当依法录入市公共信用信息系统。

[第 32 条 · 市公共信用信息系统的法定录入职责 · 查看 Lean 形式化](常州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市公共信用信息系统的法定录入职责。有关部门应依法录入文明行为表彰信息或不文明行为处罚信息 -/
def article32RecordingRequired (civilConductCommended uncivilConductPenalized : Bool) : Bool :=
  civilConductCommended || uncivilConductPenalized

theorem article32_award_triggers_recording (uncivilConductPenalized : Bool) :
    article32RecordingRequired true uncivilConductPenalized = true := by
  simp [article32RecordingRequired]

example : article32RecordingRequired false true = true := rfl
example : article32RecordingRequired false false = false := rfl
```

</details>

> 第三十五条　违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为促进工作相关的社会服务的，有关部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，可以依法从轻、减轻或者免予处罚。

[第 35 条 · 罚款事项中的社会服务安排与处罚裁量 · 查看 Lean 形式化](常州市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款事项中的社会服务安排与处罚裁量。符合罚款条件且自愿参与相关社会服务时可按规定安排；参与并完成对应服务时可依法从轻、减轻或免予处罚 -/
def article35MayArrange (fineApplicable volunteersForRelevantService : Bool) : Bool :=
  fineApplicable && volunteersForRelevantService

def article35MayMitigateOrWaive
    (fineApplicable volunteersForRelevantService participated completed : Bool) : Bool :=
  article35MayArrange fineApplicable volunteersForRelevantService && participated && completed

theorem article35_attendance_without_completion_insufficient :
    article35MayArrange true true = true ∧
    article35MayMitigateOrWaive true true true false = false := by
  decide

example : article35MayArrange true false = false := rfl
example : article35MayMitigateOrWaive true true true true = true := rfl
example : article35MayMitigateOrWaive false true true true = false := rfl
```

</details>

### [常州市新能源产业促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58)

索引公布日 2024-04-10，施行日 2024-06-01。

> 第二十七条　本市建立有利于促进新能源领域科技成果转化的激励机制，支持新能源企业与高等学校、职业学校、科研机构相结合，联合实施科技成果转化。
> 市人民政府及其有关部门应当支持新能源企业与高等学校、职业学校、科研机构等，采取产学研合作方式，共同开展研究开发、成果应用与推广、标准研究与制定等活动。

[第 27 条 · 市级支持产学研合作 · 查看 Lean 形式化](常州市新能源产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级支持产学研合作。考查新能源企业与本款列举合作方共同开展产学研活动的情形，活动涵盖研发、成果应用推广、标准研究制定 -/
inductive ResearchPartner
  | higherEducation
  | vocationalSchool
  | researchInstitution
  | unspecified
  deriving DecidableEq

inductive JointResearchActivity
  | researchAndDevelopment
  | applicationAndPromotion
  | standardsResearchAndDevelopment
  | unspecified
  deriving DecidableEq

def listedCooperation (newEnergyEnterprise industryAcademicResearch : Bool)
    (partner : ResearchPartner) (activity : JointResearchActivity) : Bool :=
  newEnergyEnterprise && industryAcademicResearch &&
    decide (partner ≠ .unspecified) && decide (activity ≠ .unspecified)

theorem vocationalSchoolStandardsCooperation :
    listedCooperation true true .vocationalSchool .standardsResearchAndDevelopment = true := by decide

example : listedCooperation true true .researchInstitution .applicationAndPromotion = true := by decide
example : listedCooperation true false .higherEducation .researchAndDevelopment = false := by decide
```

</details>

> 第四十三条　鼓励消费者购买、使用新能源汽车，推动公共领域车辆电动化。除应急、抢险、救灾等特殊用途车辆外，党政机关、事业单位、国有企业新增或者更新的公务用车应当使用新能源汽车。

[第 43 条 · 公务用车使用新能源汽车 · 查看 Lean 形式化](常州市新能源产业促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公务用车使用新能源汽车。对列举主体新增或者更新的公务用车适用新能源要求，特殊用途车辆适用例外 -/
inductive OfficialFleetOwner
  | partyOrGovernmentBody
  | publicInstitution
  | stateOwnedEnterprise
  | other
  deriving DecidableEq

def requiresNewEnergyOfficialVehicle (owner : OfficialFleetOwner)
    (officialVehicle addition replacement specialPurpose : Bool) : Bool :=
  decide (owner ≠ .other) && officialVehicle && (addition || replacement) && !specialPurpose

theorem specialPurposeOfficialVehicleExempt (owner : OfficialFleetOwner) :
    requiresNewEnergyOfficialVehicle owner true true false true = false := by
  cases owner <;> decide

example : requiresNewEnergyOfficialVehicle .stateOwnedEnterprise true false true false = true := by decide
example : requiresNewEnergyOfficialVehicle .publicInstitution true false false false = false := by decide
```

</details>

### [常州市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e)

索引公布日 2021-12-10，施行日 2022-03-01。

> 第七条　市、辖市（区）人民政府应当根据国民经济和社会发展规划，按照全域旅游发展要求，组织编制旅游发展规划。
> 跨辖市（区）行政区域且适宜进行整体利用的旅游资源，由市人民政府组织编制或者由相关辖市（区）人民政府协商编制统一的旅游发展规划。
> 旅游主管部门会同有关部门，根据本区域旅游资源情况，组织编制乡村旅游、工业旅游、红色旅游、研学旅行等旅游专项规划，报本级人民政府批准。

[第 7 条 · 第二款跨行政区域旅游资源统一规划 · 查看 Lean 形式化](常州市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款跨行政区域旅游资源统一规划。跨辖市（区）且适宜整体利用的资源须统一规划，可由市政府组织编制或由相关辖市（区）政府协商编制。 -/
def unifiedPlanApplies (crossDistrict suitableForIntegratedUse : Bool) : Bool :=
  crossDistrict && suitableForIntegratedUse

def hasUnifiedPlanningRoute (cityOrganizes districtsPlanByConsultation : Bool) : Bool :=
  cityOrganizes || districtsPlanByConsultation

def unifiedPlanRequirementMet
    (crossDistrict suitableForIntegratedUse cityOrganizes districtsPlanByConsultation : Bool) : Bool :=
  !unifiedPlanApplies crossDistrict suitableForIntegratedUse ||
    hasUnifiedPlanningRoute cityOrganizes districtsPlanByConsultation

theorem consultedPlanSuffices :
    unifiedPlanRequirementMet true true false true = true := by decide

example : unifiedPlanRequirementMet true true true false = true := by decide
example : unifiedPlanRequirementMet true true false false = false := by decide
example : unifiedPlanRequirementMet true false false false = true := by decide
```

</details>

> 第九条　市、辖市（区）人民政府负责组织实施本行政区域的旅游发展规划，定期对执行情况进行评估。评估结果应当向社会公布。
> 对已有的不符合旅游发展规划、与旅游环境不相协调的建筑和设施，旅游主管部门可以提请本级人民政府依法处置。

[第 9 条 · 第二款提请处置已有建筑和设施 · 查看 Lean 形式化](常州市旅游促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款提请处置已有建筑和设施。对已有且不符合旅游发展规划、与旅游环境不相协调的建筑和设施，旅游主管部门可提请本级政府依法处置。 -/
def mayRequestTourismDisposition
    (existing conformsToTourismPlan compatibleWithTourismEnvironment : Bool) : Bool :=
  existing && !conformsToTourismPlan && !compatibleWithTourismEnvironment

theorem planComplianceBlocksReferral (existing compatibleWithTourismEnvironment : Bool) :
    mayRequestTourismDisposition existing true compatibleWithTourismEnvironment = false := by
  simp [mayRequestTourismDisposition]

example : mayRequestTourismDisposition true false false = true := by decide
example : mayRequestTourismDisposition true false true = false := by decide
example : mayRequestTourismDisposition true true false = false := by decide
```

</details>

### [常州市水生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第二十二条　市、相关县级市（区）人民政府应当根据本条例第十一条所列重点保护区域的水生态环境保护规划，在重点保护区域内的重点湖泊、骨干河道等沿岸建设岸线植被缓冲带、隔离带、湖口人工湿地等生态安全缓冲区；在城市近郊、工业集聚区周边等区域，可以整合湿地、水网等自然要素，结合公园、生态林等建设，因地制宜建设人工湿地、水源涵养林等生态安全缓冲区。

[第 22 条 · 市及相关县级市、区人民政府建设生态安全缓冲区 · 查看 Lean 形式化](常州市水生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市及相关县级市、区人民政府建设生态安全缓冲区。根据重点保护区域的水生态环境保护规划，在区域内重点湖泊、骨干河道等沿岸建设缓冲区；在城市近郊、工业集聚区周边等区域可以因地制宜建设。 -/
def bufferZoneConstruction (inProtectedArea specifiedShore discretionaryLocation : Bool) :
    Bool × Bool :=
  (inProtectedArea && specifiedShore, discretionaryLocation)

theorem discretionaryLocationDoesNotRemoveDuty :
    (bufferZoneConstruction true true true).1 = true := rfl

example : bufferZoneConstruction true true false = (true, false) := rfl
example : bufferZoneConstruction false true true = (false, true) := rfl
```

</details>

> 第五十八条　违反本条例规定，因破坏水生态环境造成他人损害的，应当依法承担侵权责任。
> 违反国家规定造成水生态环境损害的，国家规定的机关或者法律规定的组织有权依法请求侵权人承担生态环境损害赔偿责任。
> 对破坏水生态环境损害社会公共利益的行为，符合法律规定的机关和组织可以依法向人民法院提起公益诉讼。

[第 58 条 · 破坏水生态环境的侵权责任、赔偿请求与公益诉讼 · 查看 Lean 形式化](常州市水生态环境保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破坏水生态环境的侵权责任、赔偿请求与公益诉讼。违反条例且因破坏水生态环境造成他人损害的，依法承担侵权责任。违反国家规定并造成水生态环境损害时，规定的机关或组织可依法请求赔偿；破坏水生态环境且损害社会公共利益时，符合法律规定的机关和组织可依法提起公益诉讼。 -/
def privateWaterEcologyTort (violatesOrdinance damagesOthersThroughEcologicalHarm : Bool) : Bool :=
  violatesOrdinance && damagesOthersThroughEcologicalHarm

def waterEcologyCompensationClaim (violatesNationalRules harmsWaterEcology eligibleClaimant : Bool) : Bool :=
  violatesNationalRules && harmsWaterEcology && eligibleClaimant

def waterEcologyPublicInterestAction (damagesWaterEcology harmsPublicInterest eligibleClaimant : Bool) : Bool :=
  damagesWaterEcology && harmsPublicInterest && eligibleClaimant

theorem compensationRequiresEligibleClaimant (violatesNationalRules harmsWaterEcology : Bool) :
    waterEcologyCompensationClaim violatesNationalRules harmsWaterEcology false = false := by
  simp [waterEcologyCompensationClaim]

example : waterEcologyCompensationClaim true true true = true := rfl
example : waterEcologyCompensationClaim false true true = false := rfl
example : privateWaterEcologyTort true false = false := rfl
example : privateWaterEcologyTort true true = true := rfl
example : waterEcologyPublicInterestAction true true true = true := rfl
example : waterEcologyPublicInterestAction true false true = false := rfl
```

</details>

### [常州市河道保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb)

索引公布日 2023-12-11，施行日 2024-03-01。

> 第三十三条　除法律、法规禁止垂钓或者限制垂钓的水域外，市、县级市（区）人民政府可以根据保障行洪安全、保护河道生态、保持河道文化景观的实际需要，经科学论证和充分听取社会公众意见，制定禁止或者限制垂钓的河道名录，并向社会公布。对限制垂钓的河道，可以对垂钓区域、时间、饵料、钓具等作出限制性规定。
> 禁止在前款规定的禁止垂钓的河道垂钓，禁止在前款规定的限制垂钓的河道违反限制性规定垂钓。

[第 33 条 · 第二款名录内的垂钓禁止 · 查看 Lean 形式化](常州市河道保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款名录内的垂钓禁止。在名录中禁止垂钓的河道不得垂钓，在限制垂钓的河道不得违反限制性规定垂钓。 -/
def listedFishingProhibited
    (fishing listedBan listedRestriction violatesRestriction : Bool) : Bool :=
  fishing && (listedBan || (listedRestriction && violatesRestriction))

theorem restrictionBreachProhibitsFishing :
    listedFishingProhibited true false true true = true := rfl

example : listedFishingProhibited true true false false = true := rfl
example : listedFishingProhibited true false true false = false := rfl
example : listedFishingProhibited false true true true = false := rfl
```

</details>

> 第四十七条　违反本条例规定，水行政主管部门或者其他有关单位及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）将应当列入河道名录的河道故意遗漏的；
> （二）违法实施行政许可的；
> （三）发现违法行为不依法查处的；
> （四）对河长、河长制工作机构督办事项未依法履行职责的；
> （五）不依法履行监督管理职责，造成严重后果的；
> （六）其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 47 条 · 第四十七条第五项 · 查看 Lean 形式化](常州市河道保护管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十七条第五项。在第五项规定的情形下，不依法履行监督管理职责并造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。 -/
def itemFiveDisciplineApplies
    (failedSupervisoryDuty seriousConsequences directlyResponsible : Bool) : Bool :=
  failedSupervisoryDuty && seriousConsequences && directlyResponsible

theorem seriousConsequencesRequiredForItemFive
    (failedSupervisoryDuty directlyResponsible : Bool) :
    itemFiveDisciplineApplies failedSupervisoryDuty false directlyResponsible = false := by
  cases failedSupervisoryDuty <;> rfl

example : itemFiveDisciplineApplies true true true = true := rfl
example : itemFiveDisciplineApplies true true false = false := rfl
example : itemFiveDisciplineApplies false true true = false := rfl
```

</details>

### [常州市焦溪古镇保护条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374)

索引公布日 2021-02-02，施行日 2021-05-01。

> 第十二条　焦溪古镇遗产缓冲区应当按照下列要求进行保护：
> （一）延续古镇的传统空间布局和历史风貌特征；
> （二）新建、改建、扩建的建（构）筑物，其高度、体量、色彩、形制、空间尺度等应当与古镇历史风貌相协调；
> （三）古镇保护规划明确的其他要求。

[第 12 条 · 遗产缓冲区保护要求 · 查看 Lean 形式化](常州市焦溪古镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗产缓冲区保护要求。缓冲区须延续传统空间布局和历史风貌并符合保护规划的其他要求，新改扩建的建构筑物还须与古镇历史风貌相协调。 -/
def BufferProtection (construction preservesLayoutAndCharacter harmonizes compliesWithPlan : Bool) : Prop :=
  preservesLayoutAndCharacter = true ∧ compliesWithPlan = true ∧
    (construction = true → harmonizes = true)

theorem bufferConstructionRequiresAllThree (preservesLayoutAndCharacter harmonizes compliesWithPlan : Bool) :
    BufferProtection true preservesLayoutAndCharacter harmonizes compliesWithPlan ↔
      preservesLayoutAndCharacter = true ∧ compliesWithPlan = true ∧ harmonizes = true := by
  simp [BufferProtection]

example : BufferProtection false true false true := by
  simp [BufferProtection]

example : ¬ BufferProtection true true false true := by
  simp [BufferProtection]
```

</details>

> 第二十三条　非国有的不可移动文物、历史建筑和传统风貌建筑的保护责任人，按照规定进行维护修缮的，应当给予维护修缮补助。

[第 23 条 · 非国有保护对象的维护修缮补助 · 查看 Lean 形式化](常州市焦溪古镇保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有保护对象的维护修缮补助。非国有的不可移动文物、历史建筑或传统风貌建筑，由保护责任人依规维护修缮时，应给予维护修缮补助。 -/
inductive RepairAsset where
  | immovableRelic | historicBuilding | traditionalStyleBuilding | other
  deriving DecidableEq

def RepairSubsidyRequired (asset : RepairAsset) (stateOwned responsibleParty compliantRepair : Bool) : Prop :=
  (asset = .immovableRelic ∨ asset = .historicBuilding ∨ asset = .traditionalStyleBuilding) ∧
    stateOwned = false ∧ responsibleParty = true ∧ compliantRepair = true

theorem compliantHistoricBuildingRepairQualifies :
    RepairSubsidyRequired .historicBuilding false true true := by
  unfold RepairSubsidyRequired
  decide

example : RepairSubsidyRequired .traditionalStyleBuilding false true true := by
  unfold RepairSubsidyRequired
  decide

example : ¬ RepairSubsidyRequired .immovableRelic true true true := by
  unfold RepairSubsidyRequired
  decide
```

</details>

### [常州市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第二十八条　生活垃圾应当按照下列规定分类处理：
> （一）可回收物由再生资源回收利用单位处理；
> （二）有害垃圾由依法取得危险废物经营许可证的单位处理；
> （三）厨余垃圾采用产沼、堆肥等资源化利用或者其他无害化方式处理；
> （四）其他垃圾由符合规定的生活垃圾终端处理单位处理。

[第 28 条 · 生活垃圾分类处理 · 查看 Lean 形式化](常州市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类处理。四类生活垃圾分别适用其处理主体或处理方式要求 -/
inductive WasteCategory where
  | recyclable | hazardous | kitchen | residual

def categoryTreatment (category : WasteCategory)
    (recyclingUnit hazardousLicense resourceUse harmlessTreatment qualifiedTerminal : Bool) : Bool :=
  match category with
  | .recyclable => recyclingUnit
  | .hazardous => hazardousLicense
  | .kitchen => resourceUse || harmlessTreatment
  | .residual => qualifiedTerminal

theorem hazardous_waste_requires_license
    (recyclingUnit resourceUse harmlessTreatment qualifiedTerminal : Bool) :
    categoryTreatment .hazardous recyclingUnit false resourceUse harmlessTreatment
      qualifiedTerminal = false := by rfl

example : categoryTreatment .kitchen false false false true false = true := by decide
example : categoryTreatment .hazardous true false true true true = false := by decide
```

</details>

> 第二十九条　生活垃圾处理单位应当按照技术标准、行业规范和操作规程进行处理，并遵守下列规定：
> （一）按照规定配备处理设施以及管理、操作人员；
> （二）保持生活垃圾处理设施、设备正常运行；
> （三）建立管理台账，记录每日接收、处理生活垃圾的来源、数量、类别，以及再生产品的品种、数量、去向等信息，并按照规定上传至市生活垃圾分类信息管理系统；
> （四）法律、法规、规章规定的其他要求。

[第 29 条 · 生活垃圾处理单位的处理及记录义务 · 查看 Lean 形式化](常州市生活垃圾分类管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾处理单位的处理及记录义务。遵守标准规范规程，配备设施和人员，保证设施设备正常运行，记录并按规定上传台账信息，履行其他法定要求 -/
def facilityRequirements (followsStandards equipped operational wasteRecorded
    productsRecorded uploaded otherRequirementsMet : Bool) : Bool :=
  followsStandards && equipped && operational && wasteRecorded && productsRecorded &&
    uploaded && otherRequirementsMet

theorem ledger_without_upload_is_insufficient (followsStandards equipped operational
    otherRequirementsMet : Bool) :
    facilityRequirements followsStandards equipped operational true true false
      otherRequirementsMet = false := by
  simp [facilityRequirements]

example : facilityRequirements true true true true true true true = true := by decide
example : facilityRequirements true true true true true false true = false := by decide
```

</details>

### [常州市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08)

索引公布日 2021-04-16，施行日 2021-04-16。

> 第二十四条　在用住宅电梯安装刷卡系统，有约定的按照其约定；没有约定或者约定不明的，应当经本幢或者本单元房屋专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
> 电梯刷卡系统安装工作应当由电梯制造单位或者其委托的取得电梯安装修理许可的单位进行，按照国家规定属于重大修理的，应当经检验合格后方可投入使用。

[第 24 条 · 住宅在用电梯安装刷卡系统的法定表决 · 查看 Lean 形式化](常州市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅在用电梯安装刷卡系统的法定表决。没有约定或约定不明时，本幢或者本单元按人数和专有部分面积分别计算，参与比例均至少三分之二，同意比例均须超过参与者的半数。 -/
def meetsCardSystemVotingThreshold
    (totalArea totalOwners participatingArea participatingOwners supportingArea supportingOwners : Nat) : Prop :=
  totalArea > 0 ∧ totalOwners > 0 ∧
    participatingArea ≤ totalArea ∧ participatingOwners ≤ totalOwners ∧
    supportingArea ≤ participatingArea ∧ supportingOwners ≤ participatingOwners ∧
    3 * participatingArea ≥ 2 * totalArea ∧ 3 * participatingOwners ≥ 2 * totalOwners ∧
    2 * supportingArea > participatingArea ∧ 2 * supportingOwners > participatingOwners

theorem exactParticipationThresholdCanPass :
    meetsCardSystemVotingThreshold 300 6 200 4 101 3 := by
  unfold meetsCardSystemVotingThreshold
  decide

example : meetsCardSystemVotingThreshold 300 6 201 5 101 3 := by
  unfold meetsCardSystemVotingThreshold
  decide

example : ¬ meetsCardSystemVotingThreshold 300 6 200 4 100 3 := by
  unfold meetsCardSystemVotingThreshold
  decide

example : ¬ meetsCardSystemVotingThreshold 300 6 200 3 101 3 := by
  unfold meetsCardSystemVotingThreshold
  decide
```

</details>

> 第二十八条　业主使用电梯运载装修材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品，应当遵守电梯使用规范，不得损坏电梯或者影响电梯安全运行。电梯使用单位应当采取有效的安全防护措施或者派员进行现场管理。

[第 28 条 · 业主使用电梯运载可能造成损坏的物品时使用单位的措施 · 查看 Lean 形式化](常州市电梯安全管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主使用电梯运载可能造成损坏的物品时使用单位的措施。条文所列物品触发使用单位采取有效安全防护措施或派员现场管理的要求。 -/
def meetsTransportMeasuresRequirement
    (coveredTransport effectiveProtection onSiteManagement : Bool) : Bool :=
  !coveredTransport || effectiveProtection || onSiteManagement

theorem onSiteManagementMeetsMeasuresRequirement :
    meetsTransportMeasuresRequirement true false true = true := by decide

example : meetsTransportMeasuresRequirement true true false = true := by decide
example : meetsTransportMeasuresRequirement true false false = false := by decide
```

</details>

### [常州市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9)

索引公布日 2024-10-08，施行日 2025-01-01。

> 第十七条　本市建立健全支持采购新技术、新工艺、新材料、新产品、新服务的相关制度，促进科技成果转化。
> 市、县级市（区）人民政府应当加大科技成果转化应用场景建设和开放力度，通过政府首购、订购或者政府购买服务等方式，支持首台（套）重大技术装备、首批次新材料、首版次软件的推广应用，促进科技创新产品的规模化应用。

[第 17 条 · 科技成果转化中首台套装备、首批次材料、首版次软件的推广 · 查看 Lean 形式化](常州市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技成果转化中首台套装备、首批次材料、首版次软件的推广。市、县级市（区）人民政府可通过政府首购、订购、购买服务等方式支持条款列举的三类创新成果推广。模型限于列举项目及渠道。 -/
inductive ListedProcurementChannel where
  | firstPurchase | subscriptionOrder | purchaseOfServices

def listedProcurementSupport
    (firstMajorEquipment firstBatchMaterial firstVersionSoftware : Bool) :
    Option ListedProcurementChannel → Bool
  | some _ => firstMajorEquipment || firstBatchMaterial || firstVersionSoftware
  | none => false

theorem firstVersionSoftwareSupportedThroughListedChannels (channel : ListedProcurementChannel) :
    listedProcurementSupport false false true (some channel) = true := rfl

example : listedProcurementSupport false true false (some .firstPurchase) = true := rfl
example : listedProcurementSupport false false false (some .purchaseOfServices) = false := rfl
example : listedProcurementSupport true false false none = false := rfl
```

</details>

> 第七十二条　市、县级市（区）人民政府应当按照国家和省有关规定，对在科技创新活动中取得重大成果或者做出突出贡献的单位和个人给予表彰、奖励。
> 鼓励社会力量依法依规设立科技奖项，对科技创新活动予以奖励。

[第 72 条 · 政府对科技创新活动重大成果或突出贡献的表彰奖励 · 查看 Lean 形式化](常州市科技创新促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府对科技创新活动重大成果或突出贡献的表彰奖励。在科技创新活动中取得重大成果或者作出突出贡献的单位和个人，适用市、县级市（区）人民政府按国家和省有关规定给予表彰奖励的规定。 -/
def qualifiesForPublicInnovationRecognition
    (inInnovationActivity majorAchievement outstandingContribution : Bool) : Bool :=
  inInnovationActivity && (majorAchievement || outstandingContribution)

theorem outstandingContributionIndependentlyQualifies (majorAchievement : Bool) :
    qualifiesForPublicInnovationRecognition true majorAchievement true = true := by
  cases majorAchievement <;> rfl

example : qualifiesForPublicInnovationRecognition true false true = true := rfl
example : qualifiesForPublicInnovationRecognition true true false = true := rfl
example : qualifiesForPublicInnovationRecognition true false false = false := rfl
example : qualifiesForPublicInnovationRecognition false true true = false := rfl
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

### [常州市租赁厂房安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394)

索引公布日 2025-06-10，施行日 2026-02-01。

> 第四条　出租人、承租人应当依法和按照约定承担租赁厂房安全管理的主体责任。
> 本规定所称出租人，是指出租厂房的单位和个人；承租人，是指租赁厂房用于工业生产经营的生产经营单位。

[第 4 条 · 出租人与承租人的身份及责任依据 · 查看 Lean 形式化](常州市租赁厂房安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租人与承租人的身份及责任依据。出租人须为实际出租厂房的单位或个人；承租人须为租赁厂房用于工业生产经营的生产经营单位；两类主体依法并按约定承担责任 -/
def factoryLessor (letsFactory isOrganization isIndividual : Bool) : Bool :=
  letsFactory && (isOrganization || isIndividual)

def industrialTenant (leasesFactory isBusiness usesForIndustrialBusiness : Bool) : Bool :=
  leasesFactory && isBusiness && usesForIndustrialBusiness

def tenantFulfillsBasis (leasesFactory isBusiness industrial followsLaw followsAgreement : Bool) : Bool :=
  industrialTenant leasesFactory isBusiness industrial && followsLaw && followsAgreement

theorem industrialTenantMustFollowAgreement (followsAgreement : Bool) :
    tenantFulfillsBasis true true true true followsAgreement = followsAgreement := by
  rfl

example : tenantFulfillsBasis true true true true true = true := by decide
example : tenantFulfillsBasis true true false true true = false := by decide
example : tenantFulfillsBasis true true true true false = false := by decide
```

</details>

> 第十三条　承租人应当落实安全生产主体责任，安全规范使用租赁厂房和设施设备，接受出租人统一协调、管理。
> 承租人应当履行下列安全管理职责：
> （一）按照安全生产相关法律、法规的规定，建立全员安全生产责任制，设置安全生产管理机构、配备安全生产管理人员，制定安全生产规章制度、岗位操作规程，配合做好相关安全生产管理工作。
> （二）了解厂房的设计、施工、维修、改造等情况，确认厂房满足生产经营活动所需的安全生产条件，保证设施设备安装、生产工艺与厂房的火灾危险性类别相匹配，符合有关技术标准和建筑安全要求，并依法办理相关手续。
> （三）按照法律、法规的规定和厂房租赁合同、安全生产管理协议的约定，安全规范使用厂房，不得擅自改变厂房使用性质、使用功能和房屋结构。对厂房进行装修改造或者提高租赁厂房火灾危险性类别的，应当取得出租人书面同意，并依法办理相关手续。
> （四）按照规范标准使用消防、燃气、电气、给排水、特种设备和光伏、储能等设施设备，并根据厂房租赁合同、安全生产管理协议约定的职责范围进行日常安全管理，保障设施设备正常运行。
> （五）不得占用、锁闭、封堵疏散通道、安全出口、消防车通道，不得破坏防火防烟分区、占用防火间距。
> （六）加强危险作业管理。涉及爆破、吊装、动火、临时用电、有限（受限）空间作业、高处作业和建（构）筑物拆除等危险作业的，应当严格落实危险作业管理制度。
> （七）加强从业人员的安全生产教育培训，参加出租人组织的安全教育培训。
> （八）对厂房进行经常性安全检查。发现厂房存在安全隐患的，应当依法和按照约定及时排除或者告知出租人处理；不能及时排除或者出租人未处理的，应当及时报告有关主管部门。厂房存在较大安全风险不能继续使用的，应当立即停用，及时撤离人员。
> （九）接受出租人的安全检查，并做好安全隐患整改、消除工作。
> （十）制定应急预案，配备必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转；加强现场应急演练，并参加出租人组织的应急演练。
> （十一）法律、法规、规章规定的其他安全管理职责。

[第 13 条 · 第二款第三项的装修改造手续 · 查看 Lean 形式化](常州市租赁厂房安全管理规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第三项的装修改造手续。承租人装修改造厂房，应取得出租人书面同意并依法办理相关手续 -/
def renovationProcedureSatisfied (renovates writtenConsent completedProcedure : Bool) : Bool :=
  !renovates || (writtenConsent && completedProcedure)

theorem renovationNeedsBothAdministrativeConditions (writtenConsent completedProcedure : Bool) :
    renovationProcedureSatisfied true writtenConsent completedProcedure =
    (writtenConsent && completedProcedure) := by
  rfl

example : renovationProcedureSatisfied true true true = true := by decide
example : renovationProcedureSatisfied true false true = false := by decide
example : renovationProcedureSatisfied true true false = false := by decide
```

</details>

### [常州市网络餐饮服务食品安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a)

索引公布日 2023-12-11，施行日 2024-03-01。

> 第二条　本市行政区域内，网络餐饮服务第三方平台提供者（以下简称第三方平台提供者）和入网餐饮服务提供者，利用互联网提供餐饮服务及其监督管理，应当遵守法律、法规、规章和本规定。
> 本规定所称入网餐饮服务提供者，是指通过第三方平台、自建网站提供餐饮服务的餐饮服务经营者。

[第 2 条 · 常州市行政区域内网络餐饮服务及其监督管理 · 查看 Lean 形式化](常州市网络餐饮服务食品安全管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常州市行政区域内网络餐饮服务及其监督管理。本市范围内利用互联网提供餐饮服务的第三方平台提供者及入网餐饮服务提供者受本规定调整。餐饮服务经营者可通过第三方平台或自建网站入网。 -/
def onlineFoodOperator (foodOperator thirdPartyPlatform ownWebsite : Bool) : Prop :=
  foodOperator = true ∧ (thirdPartyPlatform = true ∨ ownWebsite = true)

def operatorInScope (inCity foodOperator thirdPartyPlatform ownWebsite : Bool) : Prop :=
  inCity = true ∧ onlineFoodOperator foodOperator thirdPartyPlatform ownWebsite

theorem selfHostedOperatorInScope (thirdPartyPlatform : Bool) :
    operatorInScope true true thirdPartyPlatform true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : operatorInScope true true true false := by
  unfold operatorInScope onlineFoodOperator
  decide

example : ¬ operatorInScope true true false false := by
  unfold operatorInScope onlineFoodOperator
  decide
```

</details>

> 第八条　入网餐饮服务提供者应当按照产品标识的注意事项或者警示信息等要求，使用符合食品安全标准的容器、餐具、饮具、包装材料；采取防尘遮盖等方式予以妥善贮存，防止污染，确保清洁。
> 使用一次性容器、餐具、饮具、包装材料的，推行使用可降解产品。

[第 8 条 · 入网餐饮服务提供者使用和贮存容器、餐具、饮具及包装材料 · 查看 Lean 形式化](常州市网络餐饮服务食品安全管理若干规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入网餐饮服务提供者使用和贮存容器、餐具、饮具及包装材料。使用时应符合产品标识的相关要求及食品安全标准，并应妥善贮存以防污染、确保清洁。一次性用品另有使用可降解产品的倡导。 -/
def packagingRequirements (followsLabel foodSafe properlyStored : Bool) : Prop :=
  followsLabel = true ∧ foodSafe = true ∧ properlyStored = true

def degradableProductEncouraged (singleUse : Bool) : Prop :=
  singleUse = true

theorem unsafeMaterialsFailRequirements (followsLabel properlyStored : Bool) :
    ¬ packagingRequirements followsLabel false properlyStored := by
  intro h
  cases h.2.1

example : packagingRequirements true true true := by
  unfold packagingRequirements
  decide

example : ¬ packagingRequirements true true false := by
  unfold packagingRequirements
  decide
```

</details>

### [常州市轨道交通条例](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272)

索引公布日 2024-08-09，施行日 2024-09-01。

> 第十二条　建（构）筑物需要与轨道交通站点连通的，其所有权人应当征得轨道交通经营单位同意，依法办理相关手续，并承担相关费用。

[第 12 条 · 与轨道交通站点连通 · 查看 Lean 形式化](常州市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与轨道交通站点连通。建（构）筑物需要连通时，所有权人须取得轨道交通经营单位同意、依法办理手续并承担费用。 -/
def art12Connection (connectionNeeded operatorConsent filedProcedures paysCosts : Bool) : Bool :=
  !connectionNeeded || (operatorConsent && filedProcedures && paysCosts)

theorem art12_connection_iff (consent procedures costs : Bool) :
    art12Connection true consent procedures costs = true ↔
      consent = true ∧ procedures = true ∧ costs = true := by
  simp [art12Connection, Bool.and_eq_true, and_assoc]

example : art12Connection true true true true = true := rfl
example : art12Connection true true true false = false := rfl
```

</details>

> 第二十二条　除必需的交通、市政公用、园林绿化、水利、人防等公共工程和对现有建（构）筑物进行改建、扩建或者拆除的建设工程外，特别保护区内不得进行与轨道交通工程无关的建设活动。

[第 22 条 · 全文 · 查看 Lean 形式化](常州市轨道交通条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。特别保护区内，非轨道工程相关建设受禁，必要公共工程及现有建构筑物改扩建或拆除除外。 -/
def constructionProhibited22 (specialZone construction relatedToRail requiredPublicProject altersExistingStructure : Bool) : Bool := specialZone && construction && !relatedToRail && !requiredPublicProject && !altersExistingStructure
theorem constructionProhibited22Positive : constructionProhibited22 true true false false false = true := rfl
example : constructionProhibited22 true true false false false = true := rfl
example : constructionProhibited22 true true false true false = false := rfl
```

</details>

> 第三十五条　学龄前儿童以及不能辨认或者不能控制自己行为的人，应当在看护人的陪护下进站、乘车。

[第 35 条 · 进站乘车陪护 · 查看 Lean 形式化](常州市轨道交通条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进站乘车陪护。学龄前儿童以及不能辨认或不能控制自己行为的人须由看护人陪护进站、乘车。 -/
def art35EscortCompliant (preschool canRecognize canControl escorted : Bool) : Bool :=
  escorted || (!preschool && canRecognize && canControl)

theorem art35_unaccompanied_iff (preschool recognize control : Bool) :
    art35EscortCompliant preschool recognize control false = true ↔
      preschool = false ∧ recognize = true ∧ control = true := by
  simp [art35EscortCompliant, Bool.and_eq_true, and_assoc]

example : art35EscortCompliant false true true false = true := rfl
example : art35EscortCompliant false true false false = false := rfl
example : art35EscortCompliant true true true true = true := rfl
```

</details>

> 第五十八条　本条例所称轨道交通设施设备，包括轨道、路基、桥梁、隧道、高架、车站、出入口、通道、通风亭、冷却塔、变电站、集中冷站、控制中心、车辆基地、护栏护网等土建工程，车辆、供电、机电、通风空调、通信、信号、给排水、消防、防灾报警、环境设备监控、自动售检票、电梯、站台门、标志、管线、电缆、乘客信息等系统设备，以及为保障轨道交通运营和为乘客提供便利服务而设置的其他相关设施。

[第 58 条 · 全文 · 查看 Lean 形式化](常州市轨道交通条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。轨道交通设施设备包括土建、系统设备及为运营保障和乘客服务设置的其他相关设施。 -/
def qualifiesRailFacility58 (railCivilWorks railSystemEquipment otherRelated operationsSupport passengerService : Bool) : Bool := railCivilWorks || railSystemEquipment || (otherRelated && operationsSupport && passengerService)
theorem qualifiesRailFacility58Positive : qualifiesRailFacility58 false true false false false = true := rfl
example : qualifiesRailFacility58 false true false false false = true := rfl
example : qualifiesRailFacility58 false false true false true = false := rfl
```

</details>

### [常州市道路交通安全条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4)

索引公布日 2019-12-09，施行日 2020-03-01。

> 第二十条　机动车应当按照规定办理注销登记。对逾期未办理注销登记的机动车，公安机关交通管理部门应当公告机动车登记证书、号牌、行驶证作废，调查核实后符合相关规定的予以注销。

[第 20 条 · 逾期未办理注销登记的处置 · 查看 Lean 形式化](常州市道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未办理注销登记的处置。逾期未办理注销登记时公安机关交通管理部门应公告登记证书、号牌和行驶证作废，调查核实后符合规定才予注销 -/
def invalidityAnnouncementComplete
    (overdueUnregistered certificate plates drivingPermit : Bool) : Bool :=
  !overdueUnregistered || (certificate && plates && drivingPermit)

def mustCancelAfterOverdue (overdueUnregistered verified meetsRules : Bool) : Bool :=
  overdueUnregistered && verified && meetsRules

theorem overdueBeforeVerification (meetsRules : Bool) :
    invalidityAnnouncementComplete true true true false = false ∧ mustCancelAfterOverdue true false meetsRules = false :=
  ⟨rfl, rfl⟩

example : invalidityAnnouncementComplete true true true true = true := rfl
example : invalidityAnnouncementComplete true false true true = false := rfl
example : invalidityAnnouncementComplete true true false true = false := rfl
example : mustCancelAfterOverdue true true true = true := rfl
example : mustCancelAfterOverdue true true false = false := rfl
```

</details>

> 第三十五条　有妨碍安全驾驶疾病的人员，三年内有吸食、注射毒品行为或者解除强制隔离戒毒措施未满三年的人员，或者长期服用依赖性精神药品成瘾尚未戒除的人员，不得申请机动车驾驶证。
> 有妨碍安全驾驶疾病的人员，被查获有吸食、注射毒品后驾驶机动车行为的人员，正在执行社区戒毒、强制隔离戒毒、社区康复措施的人员，或者长期服用依赖性精神药品成瘾尚未戒除的人员，已取得的机动车驾驶证应当依法注销。

[第 35 条 · 全文 · 查看 Lean 形式化](常州市道路交通安全条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。妨碍驾驶疾病、法定三年条件或未戒除药品成瘾禁止申请；持证注销有独立条件。 -/
def licenseApplicationBarred35 (impairingDisease drugUseWithinThreeYears releaseLessThanThreeYears unresolvedDependence : Bool) : Bool := impairingDisease || drugUseWithinThreeYears || releaseLessThanThreeYears || unresolvedDependence
theorem licenseApplicationBarred35Positive : licenseApplicationBarred35 false false true false = true := rfl
example : licenseApplicationBarred35 false false true false = true := rfl
example : licenseApplicationBarred35 false false false false = false := rfl
def licenseMustBeCancelled35
    (hasLicense impairingDisease caughtDrivingAfterUse currentMeasure unresolvedDependence : Bool) : Bool :=
  hasLicense && (impairingDisease || caughtDrivingAfterUse || currentMeasure || unresolvedDependence)
theorem cancellationDuringMeasure35 :
    licenseMustBeCancelled35 true false false true false = true := rfl
example : licenseMustBeCancelled35 true false false true false = true := rfl
example : licenseMustBeCancelled35 false false false true false = false := rfl
```

</details>

> 第三十六条　饮酒、服用国家管制的精神药品或者麻醉药品，患有妨碍安全驾驶机动车的疾病，或者过度疲劳影响安全驾驶的，不得驾驶机动车。

[第 36 条 · 全文 · 查看 Lean 形式化](常州市道路交通安全条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。饮酒、服用受管制药品、妨碍驾驶疾病或影响驾驶的过度疲劳时不得驾驶机动车。 -/
def drivingProhibited36 (alcohol controlledPsychoactive controlledNarcotic impairingDisease unsafeFatigue : Bool) : Bool := alcohol || controlledPsychoactive || controlledNarcotic || impairingDisease || unsafeFatigue
theorem drivingProhibited36Positive : drivingProhibited36 false false false false true = true := rfl
example : drivingProhibited36 false false false false true = true := rfl
example : drivingProhibited36 false false false false false = false := rfl
```

</details>

> 第三十七条　发生道路交通事故，仅造成轻微财产损失且基本事实清楚的，除法定情形外，当事人应当采取现场拍照等方式固定证据后，立即撤离现场，再自行协商处理损害赔偿事宜。
> 当事人不撤离现场的，交通警察应当按照规定记录交通事故相关事项，由当事人签名后，责令当事人撤离现场，恢复交通。对拒不撤离现场的，予以强制撤离。

[第 37 条 · 第一款轻微财损事故处置 · 查看 Lean 形式化](常州市道路交通安全条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款轻微财损事故处置。仅造成轻微财产损失且基本事实清楚的道路交通事故，无法定例外时应先固定证据，再立即撤离，随后自行协商损害赔偿 -/
inductive MinorCollisionStep where
  | preserveEvidence | withdrawImmediately | negotiateCompensation
  deriving DecidableEq

def minorCollisionSequence (roadCollision onlyMinorPropertyLoss factsClear
    statutoryException : Bool) : List MinorCollisionStep :=
  if roadCollision && onlyMinorPropertyLoss && factsClear && !statutoryException then
    [.preserveEvidence, .withdrawImmediately, .negotiateCompensation]
  else []

theorem statutoryExceptionDisablesSequence (roadCollision onlyMinorPropertyLoss
    factsClear : Bool) :
    minorCollisionSequence roadCollision onlyMinorPropertyLoss factsClear true = [] := by
  simp [minorCollisionSequence]

example : minorCollisionSequence true true true false =
    [.preserveEvidence, .withdrawImmediately, .negotiateCompensation] := rfl
example : minorCollisionSequence true true false false = [] := rfl
```

</details>

### [常州市锡剧保护传承条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb)

索引公布日 2025-10-15，施行日 2025-12-01。

> 第四条　锡剧保护传承对象包括下列具有历史、文学、美学、艺术等价值的锡剧传统文化表现形式以及相关的实物、场所：
> （一）锡剧的代表性剧目、剧本、唱腔、音乐、曲谱、传统表演艺术、舞台美术等；
> （二）与锡剧相关的化妆技艺和乐器、服装、道具、布景、头面等制作技艺；
> （三）与锡剧相关的历史档案、文献资料、影音资料、器具实物；
> （四）与锡剧相关的历史场所；
> （五）与锡剧相关的传统习俗；
> （六）与锡剧相关的其他需要保护传承的对象。

[第 4 条 · 锡剧保护传承对象 · 查看 Lean 形式化](常州市锡剧保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 锡剧保护传承对象。对象具有历史、文学、美学、艺术等价值，并须符合所列类别之一，第六项还须有其他保护传承需要 -/
inductive XijuObjectKind where
  | repertoryOrPerformance
  | associatedTechnique
  | associatedRecordsOrObjects
  | historicalSite
  | traditionalCustom
  | otherAssociated

def xijuObjectQualifies (kind : XijuObjectKind) (hasRelevantValue protectionNeeded : Bool) : Bool :=
  hasRelevantValue &&
    match kind with
    | .otherAssociated => protectionNeeded
    | _ => true

theorem otherXijuObjectsRequireProtectionNeed (hasRelevantValue : Bool) :
    xijuObjectQualifies .otherAssociated hasRelevantValue false = false := by
  cases hasRelevantValue <;> rfl

example : xijuObjectQualifies .historicalSite true false = true := rfl
example : xijuObjectQualifies .traditionalCustom false true = false := rfl
example : xijuObjectQualifies .otherAssociated true true = true := rfl
```

</details>

> 第十一条　市文化旅游主管部门应当建立锡剧保护传承对象清单管理制度，符合本条例第四条规定的锡剧保护传承对象，应当列入清单。
> 市文化旅游主管部门应当会同有关部门建立锡剧资源调查制度，并定期开展调查。发现具有保护价值的对象，应当及时列入清单。
> 市文化旅游主管部门应当建立锡剧保护传承对象档案管理制度，运用文字、录音、录像、数字多媒体技术等方式，对锡剧保护传承对象进行真实、系统和全面的记录，建立档案和数据库。除依法应当保密的外，档案和相关数据信息应当公开，便于公众查阅。

[第 11 条 · 资源调查后的清单登记与档案公开 · 查看 Lean 形式化](常州市锡剧保护传承条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资源调查后的清单登记与档案公开。调查发现有保护价值的对象须及时列入清单，档案和相关数据依法应当保密时免于公开义务 -/
def xijuSurveyRecordDuties (valuableSurveyFind legallyConfidential : Bool) : Bool × Bool :=
  (valuableSurveyFind, !legallyConfidential)

theorem confidentialityDoesNotRemoveListingDuty :
    xijuSurveyRecordDuties true true = (true, false) ∧
    xijuSurveyRecordDuties true false = (true, true) := by decide

example : xijuSurveyRecordDuties false true = (false, false) := rfl
example : xijuSurveyRecordDuties false false = (false, true) := rfl
```

</details>

> 第二十五条　本市加强与无锡等锡剧流行城市的交流协作，开展锡剧保护传承区域合作，协同举办锡剧艺术展演，协作开展锡剧剧目创作、编排和人才培养等。

[第 25 条 · 全文 · 查看 Lean 形式化](常州市锡剧保护传承条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。与锡剧流行城市开展区域协作，涵盖艺术展演、创作、编排及人才培养。 -/
def coveredOperaCollaboration25 (operaCity performance creation arrangement training : Bool) : Bool := operaCity && (performance || creation || arrangement || training)
theorem coveredOperaCollaboration25Positive : coveredOperaCollaboration25 true false false false true = true := rfl
example : coveredOperaCollaboration25 true false false false true = true := rfl
example : coveredOperaCollaboration25 false true false false false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [常州市三星村遗址保护条例](原文/常州市三星村遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L58) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L62) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L13) · [12](常州市三星村遗址保护条例.lean#L11) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 14 条 · 分句条件义务](条文补录601.lean#L14) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 16 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [17](常州市三星村遗址保护条例.lean#L35) · [第 18 条 · 规划方案核对](条文补录1401.lean#L13) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 21 条 · 并列三项任务](条文补录1101.lean#L26) · [第 22 条 · 加强工作](条文补录1701.lean#L25) · [第 23 条 · 主体许可行为](条文补录901.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L66) · [第 25 条 · 规划方案核对](条文补录1401.lean#L26) · [第 26 条 · 鼓励事项](条文补录1501.lean#L12) · [第 27 条 · 并列两项任务](条文补录1101.lean#L39) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 29 条 · 并列三项任务](条文补录1101.lean#L52) · [第 30 条 · 并列义务](条文补录401.lean#L15) · [第 31 条 · 法律法规转致](条文补录1001.lean#L13) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 34 条 · 何时开始施行](条文补录001.lean#L14) |
| [常州市优化营商环境条例](原文/常州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L37) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L73) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 逐年办理](条文补录1201.lean#L13) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L77) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 11 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 12 条 · 并列四项任务](条文补录1101.lean#L65) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 15 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 并列三项任务](条文补录1101.lean#L78) · [第 18 条 · 并列两项任务](条文补录1101.lean#L91) · [第 19 条 · 支持事项](条文补录1501.lean#L40) · [第 20 条 · 另有规定例外核对](条文补录8001.lean#L11) · [21](常州市优化营商环境条例.lean#L11) · [第 22 条 · 会同职责核对](条文补录2801.lean#L26) · [第 23 条 · 并列两项任务](条文补录1101.lean#L104) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 并列三项任务](条文补录1101.lean#L117) · [第 26 条 · 义务](行为规范001.lean#L81) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 28 条 · 并列两项任务](条文补录1101.lean#L130) · [第 29 条 · 义务](行为规范001.lean#L85) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 32 条 · 义务](行为规范001.lean#L89) · [第 33 条 · 并列两项任务](条文补录1101.lean#L143) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 37 条 · 并列义务](条文补录401.lean#L41) · [第 38 条 · 义务](行为规范001.lean#L93) · [第 39 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 40 条 · 统筹推进职责核对](条文补录2801.lean#L39) · [第 41 条 · 并列两项任务](条文补录1101.lean#L156) · [第 42 条 · 并列四项任务](条文补录1101.lean#L169) · [第 43 条 · 会同办理](条文补录1201.lean#L26) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 45 条 · 并列两项任务](条文补录1101.lean#L182) · [第 46 条 · 及时办理](条文补录1201.lean#L39) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 48 条 · 义务](行为规范001.lean#L97) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 50 条 · 并列两项任务](条文补录1101.lean#L195) · [第 51 条 · 工作措施与目标分列核对](条文补录14803.lean#L12) · [第 52 条 · 义务](行为规范001.lean#L101) · [第 53 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 54 条 · 条件义务](条文补录401.lean#L54) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 56 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 57 条 · 普遍禁止](条文补录701.lean#L14) · [第 58 条 · 分句条件义务](条文补录601.lean#L40) · [第 59 条 · 并列五项任务](条文补录1101.lean#L208) · [60](常州市优化营商环境条例.lean#L31) · [第 61 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 62 条 · 并列义务](条文补录401.lean#L67) · [第 63 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 65 条 · 何时开始施行](条文补录001.lean#L27) |
| [常州市住宅物业管理条例](原文/常州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L108) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 8 条 · 并列原则核对](条文补录1401.lean#L39) · [第 9 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 10 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L40) · [第 12 条 · 日数余量](条文补录001.lean#L54) · [13](常州市住宅物业管理条例.lean#L11) · [第 14 条 · 办理管理主体](条文补录2201.lean#L12) · [15](常州市住宅物业管理条例.lean#L31) · [第 16 条 · 条件义务](条文补录401.lean#L80) · [第 17 条 · 数量下限](条文补录101.lean#L13) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 督促职责核对](条文补录2801.lean#L52) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L112) · [第 22 条 · 任一情形](条文补录001.lean#L69) · [第 23 条 · 日数余量](条文补录001.lean#L87) · [第 24 条 · 分项义务](条文补录301.lean#L71) · [第 25 条 · 日数余量](条文补录001.lean#L104) · [第 26 条 · 数量下限](条文补录101.lean#L32) · [第 27 条 · 禁止行为](条文补录001.lean#L121) · [第 28 条 · 公示公开要求](条文补录2401.lean#L11) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 30 条 · 书面方式](条文补录1201.lean#L65) · [第 31 条 · 日数余量](条文补录001.lean#L142) · [第 32 条 · 列举情形之一](条文补录301.lean#L97) · [第 33 条 · 比例下限](条文补录101.lean#L52) · [第 34 条 · 日数余量](条文补录001.lean#L157) · [第 35 条 · 日数余量](条文补录001.lean#L178) · [第 36 条 · 并列两项任务](条文补录1101.lean#L221) · [第 37 条 · 提前量](条文补录101.lean#L67) · [第 38 条 · 期限余量](数值规则.lean#L27) · [第 39 条 · 阶段义务](条文补录501.lean#L28) · [第 40 条 · 义务](行为规范001.lean#L116) · [第 41 条 · 数量下限](条文补录101.lean#L79) · [第 42 条 · 数量下限](条文补录101.lean#L96) · [第 43 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 44 条 · 义务](行为规范001.lean#L120) · [第 45 条 · 阶段义务](条文补录501.lean#L41) · [第 46 条 · 数量下限](条文补录101.lean#L112) · [第 47 条 · 禁止行为](条文补录001.lean#L193) · [第 48 条 · 阶段义务](条文补录501.lean#L54) · [第 49 条 · 日数余量](条文补录001.lean#L214) · [第 50 条 · 条件义务](条文补录401.lean#L93) · [第 51 条 · 义务](行为规范001.lean#L124) · [第 52 条 · 业主参与及过半同意](条文补录201.lean#L44) · [第 53 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 54 条 · 加强工作](条文补录1701.lean#L51) · [第 55 条 · 数量上限](条文补录101.lean#L133) · [第 56 条 · 比例下限](条文补录101.lean#L145) · [第 57 条 · 数量下限](条文补录101.lean#L160) · [第 58 条 · 义务](行为规范001.lean#L128) · [第 59 条 · 义务](行为规范001.lean#L132) · [第 60 条 · 可选行为记录](条文补录9901.lean#L12) · [第 61 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 62 条 · 数量下限](条文补录101.lean#L175) · [第 63 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 64 条 · 并列三项任务](条文补录1101.lean#L234) · [第 65 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 66 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 67 条 · 任一情形](条文补录001.lean#L231) · [第 68 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 69 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 70 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 71 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 72 条 · 义务](行为规范001.lean#L136) · [第 73 条 · 分项义务](条文补录301.lean#L117) · [第 74 条 · 分项义务](条文补录301.lean#L140) · [第 75 条 · 分项义务](条文补录301.lean#L163) · [第 76 条 · 分项义务](条文补录301.lean#L185) · [第 77 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 78 条 · 制定文件](条文补录1601.lean#L129) · [第 79 条 · 工作日数余量](条文补录001.lean#L249) · [第 80 条 · 罚款区间](条文补录001.lean#L264) · [第 81 条 · 罚款区间](条文补录001.lean#L279) · [第 82 条 · 罚款区间](条文补录001.lean#L296) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 84 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 85 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 86 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 87 条 · 何时开始施行](条文补录14201.lean#L14) |
| [常州市促进智能制造发展条例](原文/常州市促进智能制造发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L205) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L143) · [第 8 条 · 义务](行为规范001.lean#L147) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 并列三项任务](条文补录1101.lean#L247) · [第 11 条 · 并列两项任务](条文补录1101.lean#L260) · [第 12 条 · 开展活动](条文补录1701.lean#L77) · [第 13 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 14 条 · 并列两项任务](条文补录1101.lean#L273) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 16 条 · 并列三项任务](条文补录1101.lean#L286) · [第 17 条 · 并列三项任务](条文补录1101.lean#L299) · [第 18 条 · 并列三项任务](条文补录1101.lean#L312) · [第 19 条 · 并列义务](条文补录401.lean#L106) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 21 条 · 并列两项任务](条文补录1101.lean#L325) · [第 22 条 · 并列两项任务](条文补录1101.lean#L338) · [第 23 条 · 支持事项](条文补录1501.lean#L54) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 并列两项任务](条文补录1101.lean#L351) · [第 26 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 27 条 · 并列两项任务](条文补录1101.lean#L364) · [第 28 条 · 并列两项任务](条文补录1101.lean#L377) · [第 29 条 · 加强工作](条文补录1701.lean#L90) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 31 条 · 并列三项任务](条文补录1101.lean#L390) · [第 32 条 · 义务](行为规范001.lean#L151) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [34](常州市促进智能制造发展条例.lean#L11) · [第 35 条 · 会同办理](条文补录1201.lean#L78) · [第 36 条 · 明示途径核对](条文补录2701.lean#L12) · [第 37 条 · 会同办理](条文补录1201.lean#L91) · [第 38 条 · 制定文件](条文补录1601.lean#L142) · [第 39 条 · 鼓励事项](条文补录1501.lean#L68) · [第 40 条 · 支持事项](条文补录1501.lean#L82) · [第 41 条 · 实施事项](条文补录1701.lean#L103) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 43 条 · 义务](行为规范001.lean#L155) · [第 44 条 · 义务](行为规范001.lean#L159) · [45](常州市促进智能制造发展条例.lean#L31) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 47 条 · 何时开始施行](条文补录001.lean#L309) |
| [常州市儿童友好城市建设条例](原文/常州市儿童友好城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 未满周岁](条文补录101.lean#L194) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 6 条 · 协助职责核对](条文补录2801.lean#L65) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 8 条 · 义务](行为规范001.lean#L166) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 10 条 · 组织活动](条文补录1701.lean#L129) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 12 条 · 鼓励事项](条文补录1501.lean#L110) · [13](常州市儿童友好城市建设条例.lean#L11) · [第 14 条 · 鼓励事项](条文补录1501.lean#L124) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 结合情形核对](条文补录2701.lean#L25) · [第 18 条 · 结合情形核对](条文补录2701.lean#L38) · [第 19 条 · 推进职责核对](条文补录2801.lean#L78) · [第 20 条 · 并列两项任务](条文补录1101.lean#L403) · [第 21 条 · 制定文件](条文补录1601.lean#L155) · [第 22 条 · 义务](行为规范001.lean#L170) · [23](常州市儿童友好城市建设条例.lean#L29) · [第 24 条 · 义务](行为规范001.lean#L174) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 26 条 · 并列两项任务](条文补录1101.lean#L416) · [第 27 条 · 并列四项任务](条文补录1101.lean#L429) · [第 28 条 · 会同办理](条文补录1201.lean#L104) · [第 29 条 · 并列四项任务](条文补录1101.lean#L442) · [第 30 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 各级职责](条文补录701.lean#L27) · [第 32 条 · 义务](行为规范001.lean#L178) · [第 33 条 · 推动职责核对](条文补录2801.lean#L91) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 35 条 · 义务](行为规范001.lean#L182) · [第 36 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 37 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 39 条 · 义务](行为规范001.lean#L186) · [第 40 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 41 条 · 并列两项任务](条文补录1101.lean#L455) · [第 42 条 · 并列四项任务](条文补录1101.lean#L468) · [第 43 条 · 加强工作](条文补录1701.lean#L142) · [第 44 条 · 周期办理](条文补录1201.lean#L117) · [第 45 条 · 并列义务](条文补录401.lean#L132) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 48 条 · 何时开始施行](条文补录001.lean#L322) |
| [常州市公共汽车客运条例](原文/常州市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L222) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 促进职责核对](条文补录2801.lean#L104) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 11 条 · 义务](行为规范001.lean#L193) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L64) · [14](常州市公共汽车客运条例.lean#L11) · [第 15 条 · 并列义务](条文补录401.lean#L145) · [第 16 条 · 分项义务](条文补录301.lean#L238) · [第 17 条 · 义务](行为规范001.lean#L197) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 全部条件](条文补录001.lean#L335) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 22 条 · 周期办理](条文补录1201.lean#L130) · [第 23 条 · 提前量](条文补录101.lean#L207) · [第 24 条 · 期限余量](数值规则.lean#L42) · [第 25 条 · 制定编制主体](条文补录2201.lean#L25) · [第 26 条 · 及时办理](条文补录1201.lean#L143) · [第 27 条 · 会同办理](条文补录1201.lean#L156) · [第 28 条 · 工作日数余量](条文补录001.lean#L355) · [第 29 条 · 义务](行为规范001.lean#L201) · [第 30 条 · 义务](行为规范001.lean#L205) · [第 31 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [32](常州市公共汽车客运条例.lean#L33) · [第 33 条 · 鼓励事项](条文补录1501.lean#L152) · [第 34 条 · 列举情形之一](条文补录301.lean#L258) · [第 35 条 · 义务](行为规范001.lean#L209) · [第 36 条 · 清单义务适用](条文补录2001.lean#L13) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 38 条 · 义务](行为规范001.lean#L213) · [第 39 条 · 义务](行为规范001.lean#L217) · [第 40 条 · 报请议决环节与受文机关](条文补录29201.lean#L8) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 42 条 · 并列三项任务](条文补录1101.lean#L481) · [第 43 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 44 条 · 条件义务](条文补录401.lean#L158) · [第 45 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 46 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 47 条 · 禁止行为](条文补录001.lean#L369) · [第 48 条 · 责任转致核对](条文补录3301.lean#L12) · [第 49 条 · 罚款区间](条文补录001.lean#L387) · [第 50 条 · 罚款区间](条文补录001.lean#L400) · [第 51 条 · 罚款区间](条文补录001.lean#L413) · [第 52 条 · 罚款区间](条文补录001.lean#L430) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 54 条 · 何时开始施行](条文补录14201.lean#L28) |
| [常州市养犬管理条例](原文/常州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 日数余量](条文补录001.lean#L445) · [第 6 条 · 并列义务](条文补录401.lean#L171) · [7](常州市养犬管理条例.lean#L70) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 9 条 · 禁止行为与对象同案核对](条文补录14804.lean#L12) · [第 10 条 · 日数余量](条文补录001.lean#L462) · [第 11 条 · 期限余量](数值规则.lean#L56) · [第 12 条 · 分项义务](条文补录301.lean#L279) · [第 13 条 · 分项义务](条文补录301.lean#L298) · [第 14 条 · 工作日数余量](条文补录001.lean#L476) · [第 15 条 · 日数余量](条文补录001.lean#L491) · [第 16 条 · 义务](行为规范001.lean#L224) · [第 17 条 · 义务](行为规范001.lean#L228) · [第 18 条 · 禁止行为](条文补录001.lean#L506) · [第 19 条 · 适用语境与履行义务](条文补录14806.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [第 21 条 · 立即办理](条文补录1201.lean#L169) · [22](常州市养犬管理条例.lean#L11) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 鼓励事项](条文补录1501.lean#L166) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 26 条 · 罚款区间](条文补录001.lean#L528) · [第 27 条 · 罚款区间](条文补录001.lean#L541) · [第 28 条 · 罚款区间](条文补录001.lean#L554) · [第 29 条 · 罚款区间](条文补录001.lean#L567) · [第 30 条 · 罚款区间](条文补录001.lean#L581) · [第 31 条 · 罚款区间](条文补录001.lean#L597) · [32](常州市养犬管理条例.lean#L31) · [第 33 条 · 罚款区间](条文补录001.lean#L614) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 36 条 · 法律法规转致](条文补录1001.lean#L130) · [第 37 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 38 条 · 何时开始施行](条文补录14201.lean#L42) |
| [常州市制定地方性法规条例](原文/常州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 6 条 · 法律转致](条文补录1001.lean#L143) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 8 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 10 条 · 办理程度核对](条文补录2501.lean#L13) · [第 11 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 12 条 · 直接负责事项](条文补录801.lean#L56) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 14 条 · 制定文件](条文补录1601.lean#L194) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 分句条件义务](条文补录601.lean#L79) · [第 17 条 · 制定编制主体](条文补录2201.lean#L38) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L104) · [第 23 条 · 并列行为核对](条文补录2301.lean#L40) · [第 24 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 25 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 27 条 · 联名路径人数下限](条文补录11001.lean#L13) · [28](常州市制定地方性法规条例.lean#L11) · [第 29 条 · 派员职责核对](条文补录2801.lean#L117) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 34 条 · 过半数](条文补录101.lean#L218) · [第 35 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 36 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 37 条 · 向字限定与同案行为核对](条文补录8101.lean#L71) · [第 38 条 · 条件义务](条文补录401.lean#L197) · [第 39 条 · 决定审批主体](条文补录2201.lean#L51) · [第 40 条 · 条件许可行为](条文补录901.lean#L25) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 42 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 44 条 · 制定编制主体](条文补录2201.lean#L64) · [第 45 条 · 机关与会议行为对应](条文补录29201.lean#L26) · [第 46 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 47 条 · 派员职责核对](条文补录2801.lean#L130) · [第 48 条 · 邀请职责核对](条文补录2801.lean#L143) · [第 49 条 · 数量下限](条文补录101.lean#L231) · [第 50 条 · 报告报送要求](条文补录2401.lean#L24) · [第 51 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 52 条 · 条件义务](条文补录401.lean#L210) · [第 53 条 · 过半数](条文补录101.lean#L244) · [第 54 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 55 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 56 条 · 暂缓表决记录](条文补录9901.lean#L31) · [57](常州市制定地方性法规条例.lean#L32) · [第 58 条 · 日数余量](条文补录001.lean#L629) · [第 59 条 · 机关与会议行为对应](条文补录29201.lean#L44) · [第 60 条 · 期限余量](数值规则.lean#L69) · [第 61 条 · 义务](行为规范001.lean#L235) · [第 62 条 · 可选行为记录](条文补录9901.lean#L50) · [第 63 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 64 条 · 及时办理](条文补录1201.lean#L182) · [第 65 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 66 条 · 可选程序对象核对](条文补录14202.lean#L12) · [第 67 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 68 条 · 日数余量](条文补录001.lean#L643) · [第 69 条 · 数量下限](条文补录101.lean#L258) · [第 70 条 · 条件义务](条文补录401.lean#L223) · [第 71 条 · 阶段义务](条文补录501.lean#L93) · [第 72 条 · 条件义务](条文补录401.lean#L236) · [第 73 条 · 主体许可行为](条文补录901.lean#L38) · [第 74 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 75 条 · 义务](行为规范001.lean#L239) · [第 76 条 · 何时开始施行](条文补录14201.lean#L56) |
| [常州市劳动教育促进条例](原文/常州市劳动教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L122) · [第 6 条 · 加强工作](条文补录1701.lean#L168) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 8 条 · 并列两项任务](条文补录1101.lean#L494) · [第 9 条 · 办理程度核对](条文补录2501.lean#L52) · [第 10 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 11 条 · 数量下限](条文补录101.lean#L271) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 14 条 · 义务](行为规范001.lean#L246) · [第 15 条 · 义务](行为规范001.lean#L250) · [第 16 条 · 义务](行为规范001.lean#L254) · [第 17 条 · 义务](行为规范001.lean#L258) · [第 18 条 · 义务](行为规范001.lean#L262) · [第 19 条 · 义务](行为规范001.lean#L266) · [20](常州市劳动教育促进条例.lean#L11) · [第 21 条 · 义务与禁止](条文补录601.lean#L92) · [第 22 条 · 义务](行为规范001.lean#L270) · [第 23 条 · 义务](行为规范001.lean#L274) · [第 24 条 · 义务](行为规范001.lean#L278) · [第 25 条 · 义务](行为规范001.lean#L282) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 27 条 · 会同办理](条文补录1201.lean#L195) · [第 28 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [29](常州市劳动教育促进条例.lean#L33) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 31 条 · 周期办理](条文补录1201.lean#L208) · [第 32 条 · 并列义务](条文补录401.lean#L249) · [第 33 条 · 政策表述与资格](条文补录1901.lean#L181) · [第 34 条 · 条件义务](条文补录401.lean#L262) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 36 条 · 支持职责核对](条文补录2801.lean#L156) · [第 37 条 · 并列四项任务](条文补录1101.lean#L507) · [第 38 条 · 义务](行为规范001.lean#L286) · [第 39 条 · 并列两项任务](条文补录1101.lean#L520) · [第 40 条 · 义务](行为规范001.lean#L290) · [第 41 条 · 义务](行为规范001.lean#L294) · [第 42 条 · 义务](行为规范001.lean#L298) · [第 43 条 · 义务](行为规范001.lean#L302) · [第 44 条 · 并列三项任务](条文补录1101.lean#L533) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 46 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 49 条 · 义务](行为规范001.lean#L306) · [第 50 条 · 何时开始施行](条文补录001.lean#L660) |
| [常州市历史文化名城保护条例](原文/常州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 7 条 · 明示途径核对](条文补录2701.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L313) · [9](常州市历史文化名城保护条例.lean#L11) · [第 10 条 · 列举条件择一核对](条文补录4201.lean#L53) · [11](常州市历史文化名城保护条例.lean#L59) · [第 12 条 · 义务](行为规范001.lean#L317) · [第 13 条 · 义务](行为规范001.lean#L321) · [第 14 条 · 主体权利行使](条文补录901.lean#L51) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 17 条 · 期限余量](数值规则.lean#L84) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L140) · [19](常州市历史文化名城保护条例.lean#L34) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 清单义务适用](条文补录2001.lean#L41) · [第 22 条 · 分项义务](条文补录301.lean#L320) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 24 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 26 条 · 办理程度核对](条文补录2501.lean#L65) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 28 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 29 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 30 条 · 条件义务](条文补录401.lean#L275) · [第 31 条 · 义务](行为规范001.lean#L325) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 34 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 35 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 36 条 · 规定要求核对](条文补录1401.lean#L78) · [第 37 条 · 工作日数余量](条文补录001.lean#L673) · [第 38 条 · 条件义务](条文补录401.lean#L288) · [第 39 条 · 普遍禁止](条文补录701.lean#L40) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 41 条 · 条件义务](条文补录401.lean#L301) · [第 42 条 · 公示公开要求](条文补录2401.lean#L37) · [第 43 条 · 分项义务](条文补录301.lean#L338) · [第 44 条 · 义务](行为规范001.lean#L329) · [第 45 条 · 分句条件义务](条文补录601.lean#L105) · [第 46 条 · 制定编制主体](条文补录2201.lean#L77) · [第 47 条 · 义务](行为规范001.lean#L333) · [第 48 条 · 普遍禁止](条文补录701.lean#L53) · [第 49 条 · 义务](行为规范001.lean#L337) · [第 50 条 · 并列行为核对](条文补录2301.lean#L54) · [第 51 条 · 分句条件义务](条文补录601.lean#L118) · [第 52 条 · 适应关系核对](条文补录2701.lean#L64) · [第 53 条 · 义务](行为规范001.lean#L341) · [第 54 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 55 条 · 鼓励事项](条文补录1501.lean#L180) · [第 56 条 · 鼓励职责核对](条文补录2801.lean#L169) · [第 57 条 · 办理程度核对](条文补录2501.lean#L78) · [第 58 条 · 并列两项任务](条文补录1101.lean#L546) · [第 59 条 · 并列两项任务](条文补录1101.lean#L559) · [第 60 条 · 任一情形](条文补录001.lean#L686) · [第 61 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 62 条 · 罚款区间](条文补录001.lean#L705) · [第 63 条 · 罚款区间](条文补录001.lean#L719) · [第 64 条 · 罚款区间](条文补录001.lean#L735) · [第 65 条 · 罚款区间](条文补录001.lean#L749) · [第 66 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 67 条 · 何时开始施行](条文补录14201.lean#L70) |
| [常州市地下管线管理条例](原文/常州市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 分项义务](条文补录301.lean#L358) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 8 条 · 并列义务](条文补录401.lean#L314) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L348) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 12 条 · 阶段义务](条文补录501.lean#L106) · [第 13 条 · 条件义务](条文补录401.lean#L327) · [第 14 条 · 阶段义务](条文补录501.lean#L119) · [第 15 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L340) · [第 17 条 · 阶段义务](条文补录501.lean#L132) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 19 条 · 条件义务](条文补录401.lean#L353) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 21 条 · 条件义务](条文补录401.lean#L366) · [第 22 条 · 分句条件义务](条文补录601.lean#L144) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 立即办理](条文补录1201.lean#L221) · [第 25 条 · 义务](行为规范001.lean#L352) · [第 26 条 · 并列义务](条文补录401.lean#L379) · [第 27 条 · 条件禁止](条文补录401.lean#L392) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 29 条 · 组织活动](条文补录1701.lean#L194) · [第 30 条 · 并列四项任务](条文补录1101.lean#L572) · [第 31 条 · 并列两项任务](条文补录1101.lean#L585) · [第 32 条 · 分项义务](条文补录301.lean#L381) · [第 33 条 · 阶段义务](条文补录501.lean#L145) · [第 34 条 · 禁止行为](条文补录001.lean#L762) · [第 35 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L158) · [第 37 条 · 分句条件义务](条文补录601.lean#L170) · [38](常州市地下管线管理条例.lean#L11) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [40](常州市地下管线管理条例.lean#L27) · [第 41 条 · 义务](行为规范001.lean#L356) · [第 42 条 · 义务](行为规范001.lean#L360) · [第 43 条 · 并列义务](条文补录401.lean#L405) · [第 44 条 · 会同办理](条文补录1201.lean#L234) · [第 45 条 · 义务](行为规范001.lean#L364) · [第 46 条 · 义务](行为规范001.lean#L368) · [第 47 条 · 法律法规转致](条文补录1001.lean#L169) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 49 条 · 罚款区间](数值规则.lean#L98) · [第 50 条 · 罚款区间](条文补录001.lean#L782) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 52 条 · 何时开始施行](条文补录001.lean#L795) |
| [常州市城市绿化条例](原文/常州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 7 条 · 主体许可行为](条文补录901.lean#L64) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 9 条 · 当时履责分支核对](条文补录3701.lean#L40) · [10](常州市城市绿化条例.lean#L11) · [第 11 条 · 数量上限](条文补录101.lean#L285) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 13 条 · 并列原则核对](条文补录1401.lean#L91) · [第 14 条 · 阶段义务](条文补录501.lean#L158) · [第 15 条 · 规定要求核对](条文补录1401.lean#L104) · [16](常州市城市绿化条例.lean#L28) · [第 17 条 · 分句条件义务](条文补录601.lean#L196) · [第 18 条 · 并列三项任务](条文补录1101.lean#L598) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 20 条 · 禁止](行为规范001.lean#L375) · [第 21 条 · 禁止](行为规范001.lean#L379) · [第 22 条 · 条件义务](条文补录401.lean#L418) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 24 条 · 分项义务](条文补录301.lean#L403) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 26 条 · 列举情形之一](条文补录301.lean#L425) · [第 27 条 · 数量下限](条文补录101.lean#L299) · [第 28 条 · 工作日数余量](条文补录001.lean#L808) · [第 29 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 30 条 · 规定要求核对](条文补录1401.lean#L117) · [第 31 条 · 会同办理](条文补录1201.lean#L247) · [第 32 条 · 义务](行为规范001.lean#L383) · [第 33 条 · 法律法规转致](条文补录1001.lean#L208) · [第 34 条 · 罚款区间](数值规则.lean#L111) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 36 条 · 罚款区间](条文补录001.lean#L822) · [第 37 条 · 限期指令核对](条文补录2601.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L836) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 40 条 · 何时开始施行](条文补录14201.lean#L84) |
| [常州市天目湖保护条例](原文/常州市天目湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L447) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L390) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 制定编制主体](条文补录2201.lean#L90) · [第 7 条 · 鼓励事项](条文补录1501.lean#L194) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [10](常州市天目湖保护条例.lean#L11) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [12](常州市天目湖保护条例.lean#L58) · [13](常州市天目湖保护条例.lean#L29) · [第 14 条 · 义务](行为规范001.lean#L394) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 16 条 · 禁止行为](条文补录001.lean#L849) · [第 17 条 · 禁止行为](条文补录001.lean#L871) · [第 18 条 · 分项禁止](条文补录301.lean#L464) · [第 19 条 · 分句条件义务](条文补录601.lean#L209) · [第 20 条 · 义务](行为规范001.lean#L398) · [第 21 条 · 义务](行为规范001.lean#L402) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 23 条 · 义务](行为规范001.lean#L406) · [第 24 条 · 分句条件义务](条文补录601.lean#L222) · [第 25 条 · 义务](行为规范001.lean#L410) · [第 26 条 · 明示途径核对](条文补录2701.lean#L90) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 28 条 · 条件义务](条文补录401.lean#L431) · [29](常州市天目湖保护条例.lean#L74) · [第 30 条 · 义务](行为规范001.lean#L414) · [第 31 条 · 义务](行为规范001.lean#L418) · [第 32 条 · 义务](行为规范001.lean#L422) · [第 33 条 · 义务](行为规范001.lean#L426) · [第 34 条 · 义务](行为规范001.lean#L430) · [第 35 条 · 义务](行为规范001.lean#L434) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 37 条 · 及时办理](条文补录1201.lean#L273) · [第 38 条 · 分句条件义务](条文补录601.lean#L235) · [第 39 条 · 义务](行为规范001.lean#L438) · [第 40 条 · 罚款区间](数值规则.lean#L124) · [第 41 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L888) · [第 43 条 · 罚款区间](条文补录001.lean#L904) · [第 44 条 · 罚款区间](条文补录001.lean#L918) · [第 45 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 46 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 48 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 49 条 · 何时开始施行](条文补录14201.lean#L98) |
| [常州市居家养老服务条例](原文/常州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L486) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 5 条 · 加强工作](条文补录1701.lean#L207) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 村居委员会职责](条文补录701.lean#L66) · [第 8 条 · 义务](行为规范001.lean#L445) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 12 条 · 义务](行为规范001.lean#L449) · [第 13 条 · 条件义务](条文补录401.lean#L444) · [14](常州市居家养老服务条例.lean#L11) · [第 15 条 · 条件禁止](条文补录401.lean#L457) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 17 条 · 禁止](行为规范001.lean#L453) · [第 18 条 · 义务](行为规范001.lean#L457) · [第 19 条 · 义务](行为规范001.lean#L461) · [第 20 条 · 义务](行为规范001.lean#L465) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 22 条 · 并列四项任务](条文补录1101.lean#L611) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 24 条 · 义务](行为规范001.lean#L469) · [第 25 条 · 义务](行为规范001.lean#L473) · [第 26 条 · 鼓励事项](条文补录1501.lean#L208) · [第 27 条 · 鼓励事项](条文补录1501.lean#L222) · [第 28 条 · 各级职责](条文补录701.lean#L79) · [第 29 条 · 义务](行为规范001.lean#L477) · [第 30 条 · 义务](行为规范001.lean#L481) · [第 31 条 · 并列三项任务](条文补录1101.lean#L624) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 34 条 · 义务](行为规范001.lean#L485) · [第 35 条 · 会同办理](条文补录1201.lean#L286) · [第 36 条 · 组织开展活动](条文补录1701.lean#L220) · [第 37 条 · 制定文件](条文补录1601.lean#L272) · [第 38 条 · 会同办理](条文补录1201.lean#L299) · [第 39 条 · 义务](行为规范001.lean#L489) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 41 条 · 义务](行为规范001.lean#L493) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 43 条 · 标准规范核对](条文补录1401.lean#L130) · [第 44 条 · 各级职责](条文补录701.lean#L92) · [45](常州市居家养老服务条例.lean#L35) · [第 46 条 · 并列两项任务](条文补录1101.lean#L637) · [第 47 条 · 鼓励事项](条文补录1501.lean#L236) · [第 48 条 · 并列两项任务](条文补录1101.lean#L650) · [第 49 条 · 并列三项任务](条文补录1101.lean#L663) · [第 50 条 · 义务](行为规范001.lean#L497) · [第 51 条 · 义务](行为规范001.lean#L501) · [第 52 条 · 义务](行为规范001.lean#L505) · [第 53 条 · 义务](行为规范001.lean#L509) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 55 条 · 法律法规转致](条文补录1001.lean#L247) · [第 56 条 · 罚款区间](条文补录001.lean#L931) · [第 57 条 · 罚款区间](数值规则.lean#L137) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 59 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 60 条 · 何时开始施行](条文补录001.lean#L944) |
| [常州市居民住宅区消防安全条例](原文/常州市居民住宅区消防安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L503) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 4 条 · 村居委员会职责](条文补录701.lean#L105) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 8 条 · 义务](行为规范001.lean#L516) · [第 9 条 · 分项义务](条文补录301.lean#L520) · [10](常州市居民住宅区消防安全条例.lean#L11) · [11](常州市居民住宅区消防安全条例.lean#L80) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L470) · [第 14 条 · 加强工作](条文补录1701.lean#L233) · [第 15 条 · 分句条件义务](条文补录601.lean#L274) · [第 16 条 · 分句条件义务](条文补录601.lean#L287) · [第 17 条 · 条件许可行为](条文补录901.lean#L77) · [第 18 条 · 义务](行为规范001.lean#L520) · [第 19 条 · 义务](行为规范001.lean#L524) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 21 条 · 义务](行为规范001.lean#L528) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 23 条 · 义务](行为规范001.lean#L532) · [第 24 条 · 义务](行为规范001.lean#L536) · [第 25 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 26 条 · 数量下限](条文补录101.lean#L310) · [第 27 条 · 周期办理](条文补录1201.lean#L312) · [第 28 条 · 分句条件义务](条文补录601.lean#L300) · [第 29 条 · 并列两项任务](条文补录1101.lean#L676) · [第 30 条 · 村居委员会职责](条文补录701.lean#L118) · [第 31 条 · 加强工作](条文补录1701.lean#L246) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 33 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 34 条 · 义务](行为规范001.lean#L540) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 38 条 · 并列四项任务](条文补录1101.lean#L689) · [第 39 条 · 义务](行为规范001.lean#L544) · [第 40 条 · 义务](行为规范001.lean#L548) · [第 41 条 · 村居委员会职责](条文补录701.lean#L131) · [第 42 条 · 条件义务](条文补录401.lean#L483) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 44 条 · 罚款区间](条文补录001.lean#L957) · [45](常州市居民住宅区消防安全条例.lean#L40) · [第 46 条 · 法律法规转致](条文补录1001.lean#L273) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L286) · [48](施行日期.lean#L1) |
| [常州市文明行为促进条例](原文/常州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L544) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 5 条 · 清单职责适用](条文补录2001.lean#L55) · [第 6 条 · 村居委员会职责](条文补录701.lean#L144) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 并列义务](条文补录401.lean#L496) · [第 9 条 · 鼓励事项](条文补录1501.lean#L278) · [第 10 条 · 鼓励事项](条文补录1501.lean#L292) · [第 11 条 · 按明文援引核对办理](条文补录14805.lean#L12) · [第 12 条 · 鼓励事项](条文补录1501.lean#L306) · [第 13 条 · 鼓励事项](条文补录1501.lean#L320) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 16 条 · 周期办理](条文补录1201.lean#L325) · [第 17 条 · 会同办理](条文补录1201.lean#L338) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 19 条 · 条件权利行使](条文补录901.lean#L90) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 22 条 · 鼓励事项](条文补录1501.lean#L334) · [第 23 条 · 义务](行为规范001.lean#L16) · [第 24 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 义务](行为规范001.lean#L24) · [第 26 条 · 并列三项任务](条文补录1101.lean#L702) · [第 27 条 · 明示途径核对](条文补录2701.lean#L103) · [第 28 条 · 鼓励事项](条文补录1501.lean#L348) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 31 条 · 并列义务](条文补录401.lean#L509) · [32](常州市文明行为促进条例.lean#L11) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L351) · [35](常州市文明行为促进条例.lean#L26) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 37 条 · 何时开始施行](条文补录14201.lean#L112) |
| [常州市新能源产业促进条例](原文/常州市新能源产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L176) · [第 4 条 · 加强工作](条文补录1701.lean#L259) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L555) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L101) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 11 条 · 义务](行为规范001.lean#L559) · [第 12 条 · 义务](行为规范001.lean#L563) · [第 13 条 · 并列三项任务](条文补录1101.lean#L715) · [第 14 条 · 并列行为核对](条文补录2301.lean#L96) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 16 条 · 会同办理](条文补录1201.lean#L364) · [第 17 条 · 实施事项](条文补录1701.lean#L272) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 19 条 · 并列两项任务](条文补录1101.lean#L728) · [第 20 条 · 义务](行为规范001.lean#L567) · [第 21 条 · 并列两项任务](条文补录1101.lean#L741) · [第 22 条 · 义务](行为规范001.lean#L571) · [第 23 条 · 义务](行为规范001.lean#L575) · [第 24 条 · 结合特定情况办理](条文补录1801.lean#L142) · [第 25 条 · 并列三项任务](条文补录1101.lean#L754) · [第 26 条 · 义务](行为规范001.lean#L579) · [27](常州市新能源产业促进条例.lean#L11) · [第 28 条 · 并列三项任务](条文补录1101.lean#L767) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 30 条 · 支持事项](条文补录1501.lean#L376) · [第 31 条 · 并列三项任务](条文补录1101.lean#L780) · [第 32 条 · 会同办理](条文补录1201.lean#L377) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 34 条 · 会同办理](条文补录1201.lean#L390) · [第 35 条 · 支持事项](条文补录1501.lean#L390) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 37 条 · 义务](行为规范001.lean#L583) · [第 38 条 · 鼓励事项](条文补录1501.lean#L404) · [第 39 条 · 分句条件义务](条文补录601.lean#L313) · [第 40 条 · 条件义务](条文补录401.lean#L522) · [第 41 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 42 条 · 会同办理](条文补录1201.lean#L403) · [43](常州市新能源产业促进条例.lean#L42) · [第 44 条 · 并列三项任务](条文补录1101.lean#L793) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L194) · [第 46 条 · 并列三项任务](条文补录1101.lean#L806) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 48 条 · 义务](行为规范001.lean#L587) · [第 49 条 · 义务](行为规范001.lean#L591) · [第 50 条 · 加强工作](条文补录1701.lean#L285) · [第 51 条 · 并列五项任务](条文补录1101.lean#L819) · [第 52 条 · 加强工作](条文补录1701.lean#L298) · [第 53 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 54 条 · 何时开始施行](条文补录001.lean#L970) |
| [常州市旅游促进条例](原文/常州市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L561) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 加强工作](条文补录1701.lean#L311) · [7](常州市旅游促进条例.lean#L11) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [9](常州市旅游促进条例.lean#L36) · [第 10 条 · 规定要求核对](条文补录1401.lean#L143) · [第 11 条 · 制定文件](条文补录1601.lean#L363) · [第 12 条 · 并列五项任务](条文补录1101.lean#L832) · [第 13 条 · 制定文件](条文补录1601.lean#L376) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 15 条 · 并列两项任务](条文补录1101.lean#L845) · [第 16 条 · 并列两项任务](条文补录1101.lean#L858) · [第 17 条 · 并列两项任务](条文补录1101.lean#L871) · [第 18 条 · 并列两项任务](条文补录1101.lean#L884) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 20 条 · 并列两项任务](条文补录1101.lean#L897) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 24 条 · 并列两项任务](条文补录1101.lean#L910) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 26 条 · 规定要求核对](条文补录1401.lean#L156) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 28 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 29 条 · 组织活动](条文补录1701.lean#L324) · [第 30 条 · 义务](行为规范001.lean#L598) · [第 31 条 · 义务](行为规范001.lean#L602) · [第 32 条 · 义务](行为规范001.lean#L606) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 34 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 35 条 · 义务](行为规范001.lean#L610) · [第 36 条 · 义务](行为规范001.lean#L614) · [第 37 条 · 阶段义务](条文补录501.lean#L171) · [第 38 条 · 并列义务](条文补录401.lean#L535) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 41 条 · 并列义务](条文补录401.lean#L548) · [第 42 条 · 及时办理](条文补录1201.lean#L416) · [第 43 条 · 条件义务](条文补录401.lean#L561) · [第 44 条 · 禁止](行为规范001.lean#L618) · [第 45 条 · 义务](行为规范001.lean#L622) · [第 46 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 47 条 · 义务](行为规范001.lean#L626) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 49 条 · 义务](行为规范001.lean#L630) · [第 50 条 · 社会公开](条文补录1201.lean#L429) · [第 51 条 · 法律法规转致](条文补录1001.lean#L312) · [第 52 条 · 罚款区间](数值规则.lean#L150) · [第 53 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 55 条 · 何时开始施行](条文补录14201.lean#L126) |
| [常州市水生态环境保护条例](原文/常州市水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 4 条 · 鼓励事项](条文补录1501.lean#L418) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 鼓励事项](条文补录1501.lean#L432) · [第 7 条 · 并列两项任务](条文补录1101.lean#L923) · [第 8 条 · 各级职责](条文补录701.lean#L157) · [第 9 条 · 规定要求核对](条文补录1401.lean#L169) · [第 10 条 · 义务](行为规范001.lean#L31) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L35) · [第 14 条 · 组织活动](条文补录1701.lean#L337) · [第 15 条 · 会同办理](条文补录1201.lean#L442) · [第 16 条 · 义务](行为规范001.lean#L39) · [第 17 条 · 并列两项任务](条文补录1101.lean#L936) · [第 18 条 · 并列两项任务](条文补录1101.lean#L949) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 20 条 · 义务](行为规范001.lean#L43) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L168) · [22](常州市水生态环境保护条例.lean#L11) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L47) · [第 26 条 · 分句条件义务](条文补录601.lean#L326) · [第 27 条 · 组织活动](条文补录1701.lean#L350) · [第 28 条 · 层级履行核对](条文补录4701.lean#L13) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 30 条 · 制定文件](条文补录1601.lean#L428) · [第 31 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 32 条 · 并列两项任务](条文补录1101.lean#L962) · [第 33 条 · 条件义务](条文补录401.lean#L574) · [第 34 条 · 义务](行为规范001.lean#L51) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 36 条 · 并列两项任务](条文补录1101.lean#L975) · [第 37 条 · 分句条件义务](条文补录601.lean#L339) · [第 38 条 · 制定文件](条文补录1601.lean#L441) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 40 条 · 条件义务](条文补录401.lean#L587) · [第 41 条 · 书面方式](条文补录1201.lean#L455) · [第 42 条 · 条件义务](条文补录401.lean#L600) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 44 条 · 及时办理](条文补录1201.lean#L468) · [第 45 条 · 并列两项任务](条文补录1101.lean#L988) · [第 46 条 · 健全或完善事项](条文补录1601.lean#L454) · [第 47 条 · 并列五项任务](条文补录1101.lean#L1001) · [第 48 条 · 编制文件](条文补录1601.lean#L467) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 50 条 · 分句条件义务](条文补录601.lean#L352) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 52 条 · 并列行为核对](条文补录2301.lean#L110) · [第 53 条 · 加强工作](条文补录1701.lean#L363) · [第 54 条 · 主体许可行为](条文补录901.lean#L103) · [第 55 条 · 阶段义务](条文补录501.lean#L184) · [第 56 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 57 条 · 法律法规转致](条文补录1001.lean#L338) · [58](常州市水生态环境保护条例.lean#L26) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 60 条 · 何时开始施行](条文补录14201.lean#L140) |
| [常州市河道保护管理条例](原文/常州市河道保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 加强工作](条文补录1701.lean#L376) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 8 条 · 组织实施主体](条文补录2201.lean#L103) · [第 9 条 · 分句条件义务](条文补录601.lean#L391) · [第 10 条 · 会同办理](条文补录1201.lean#L481) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L212) · [第 12 条 · 条件义务](条文补录401.lean#L613) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 14 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L637) · [第 16 条 · 规划方案核对](条文补录1401.lean#L195) · [第 17 条 · 加强工作](条文补录1701.lean#L389) · [第 18 条 · 义务](行为规范001.lean#L641) · [第 19 条 · 义务](行为规范001.lean#L645) · [第 20 条 · 义务](行为规范001.lean#L649) · [第 21 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 23 条 · 会同办理](条文补录1201.lean#L494) · [第 24 条 · 义务](行为规范001.lean#L653) · [第 25 条 · 义务](行为规范001.lean#L657) · [第 26 条 · 义务](行为规范001.lean#L661) · [第 27 条 · 分句条件义务](条文补录601.lean#L404) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 29 条 · 及时办理](条文补录1201.lean#L507) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L417) · [第 31 条 · 义务](行为规范001.lean#L665) · [第 32 条 · 加强工作](条文补录1701.lean#L402) · [33](常州市河道保护管理条例.lean#L11) · [第 34 条 · 分句条件义务](条文补录601.lean#L430) · [第 35 条 · 条件义务](条文补录401.lean#L626) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 37 条 · 条件义务](条文补录401.lean#L639) · [第 38 条 · 分项义务](条文补录301.lean#L577) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 41 条 · 鼓励事项](条文补录1501.lean#L446) · [第 42 条 · 并列三项任务](条文补录1101.lean#L1014) · [第 43 条 · 义务](行为规范001.lean#L669) · [第 44 条 · 条件义务](条文补录401.lean#L652) · [第 45 条 · 法律法规转致](条文补录1001.lean#L364) · [第 46 条 · 罚款区间](数值规则.lean#L163) · [47](常州市河道保护管理条例.lean#L28) · [第 48 条 · 何时开始施行](条文补录001.lean#L983) |
| [常州市焦溪古镇保护条例](原文/常州市焦溪古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L208) · [第 4 条 · 义务](行为规范001.lean#L676) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 7 条 · 义务](行为规范001.lean#L680) · [第 8 条 · 分句条件义务](条文补录601.lean#L443) · [第 9 条 · 可选行为记录](条文补录9901.lean#L69) · [第 10 条 · 符合要求核对](条文补录3801.lean#L26) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L12) · [12](常州市焦溪古镇保护条例.lean#L11) · [第 13 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L684) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 义务](行为规范001.lean#L688) · [第 19 条 · 条件义务](条文补录401.lean#L665) · [第 20 条 · 义务](行为规范001.lean#L692) · [第 21 条 · 义务](行为规范001.lean#L696) · [第 22 条 · 分句条件义务](条文补录601.lean#L456) · [23](常州市焦溪古镇保护条例.lean#L34) · [第 24 条 · 分句条件义务](条文补录601.lean#L469) · [第 25 条 · 义务](行为规范001.lean#L700) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 27 条 · 鼓励事项](条文补录1501.lean#L460) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 29 条 · 义务](行为规范001.lean#L704) · [第 30 条 · 规划方案核对](条文补录1401.lean#L221) · [第 31 条 · 法律法规转致](条文补录1001.lean#L377) · [第 32 条 · 罚款区间](数值规则.lean#L176) · [第 33 条 · 罚款区间](条文补录001.lean#L996) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 35 条 · 何时开始施行](条文补录14201.lean#L154) |
| [常州市生活垃圾分类管理条例](原文/常州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L598) · [第 3 条 · 指定主体实际经办的核对](条文补录15001.lean#L10) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 5 条 · 村居委员会职责](条文补录701.lean#L170) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 义务](行为规范001.lean#L711) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 9 条 · 义务](行为规范001.lean#L715) · [第 10 条 · 会同办理](条文补录1201.lean#L520) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 12 条 · 会同办理](条文补录1201.lean#L533) · [第 13 条 · 并列公开核对](条文补录2301.lean#L124) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 15 条 · 条件许可行为](条文补录901.lean#L116) · [第 16 条 · 禁止](行为规范001.lean#L719) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 义务和禁令分句分别核对](条文补录14807.lean#L12) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 20 条 · 职责清单中适用项目的记录](条文补录12801.lean#L46) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 22 条 · 条件许可行为](条文补录901.lean#L129) · [第 23 条 · 组织实施主体](条文补录2201.lean#L116) · [第 24 条 · 并列行为核对](条文补录2301.lean#L138) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 26 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L723) · [28](常州市生活垃圾分类管理条例.lean#L11) · [29](常州市生活垃圾分类管理条例.lean#L39) · [第 30 条 · 条件义务](条文补录401.lean#L678) · [第 31 条 · 提前量](条文补录101.lean#L322) · [第 32 条 · 义务](行为规范001.lean#L727) · [第 33 条 · 并列四项任务](条文补录1101.lean#L1027) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 36 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 37 条 · 义务](行为规范001.lean#L731) · [第 38 条 · 义务](行为规范001.lean#L735) · [第 39 条 · 推动职责核对](条文补录2801.lean#L247) · [第 40 条 · 加强工作](条文补录1701.lean#L415) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 42 条 · 义务](行为规范001.lean#L739) · [第 43 条 · 义务](行为规范001.lean#L743) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 45 条 · 制定文件](条文补录1601.lean#L519) · [第 46 条 · 明示途径核对](条文补录2701.lean#L116) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 49 条 · 义务](行为规范001.lean#L747) · [第 50 条 · 并列义务](条文补录401.lean#L691) · [第 51 条 · 将字限定与同案行为核对](条文补录8101.lean#L101) · [第 52 条 · 将字限定与同案行为核对](条文补录8101.lean#L116) · [第 53 条 · 法律法规转致](条文补录1001.lean#L403) · [第 54 条 · 罚款区间](数值规则.lean#L189) · [第 55 条 · 罚款区间](条文补录001.lean#L1009) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 57 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 58 条 · 何时开始施行](条文补录14201.lean#L168) |
| [常州市电梯安全管理条例](原文/常州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L615) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 加强工作](条文补录1701.lean#L428) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范001.lean#L754) · [第 7 条 · 义务](行为规范001.lean#L758) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 义务](行为规范001.lean#L762) · [第 12 条 · 义务](行为规范001.lean#L766) · [第 13 条 · 在字限定与同案行为核对](条文补录8101.lean#L131) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 并列原则核对](条文补录1401.lean#L234) · [第 16 条 · 制定编制主体](条文补录2201.lean#L129) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 19 条 · 日数余量](条文补录001.lean#L1023) · [第 20 条 · 义务](行为规范001.lean#L770) · [第 21 条 · 并列义务](条文补录401.lean#L704) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 23 条 · 条件义务](条文补录401.lean#L717) · [24](常州市电梯安全管理条例.lean#L11) · [第 25 条 · 鼓励事项](条文补录1501.lean#L474) · [第 26 条 · 列举情形之一](条文补录301.lean#L633) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [28](常州市电梯安全管理条例.lean#L42) · [第 29 条 · 分项禁止](条文补录301.lean#L654) · [第 30 条 · 数量下限](条文补录101.lean#L333) · [第 31 条 · 禁止](行为规范001.lean#L774) · [第 32 条 · 期限余量](数值规则.lean#L202) · [第 33 条 · 义务](行为规范001.lean#L778) · [第 34 条 · 任一情形](条文补录001.lean#L1047) · [第 35 条 · 日数余量](条文补录001.lean#L1063) · [第 36 条 · 义务](行为规范001.lean#L782) · [第 37 条 · 工作日数余量](条文补录001.lean#L1076) · [第 38 条 · 义务](行为规范001.lean#L786) · [第 39 条 · 义务](行为规范001.lean#L790) · [第 40 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L11) · [第 41 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 43 条 · 义务](行为规范001.lean#L794) · [第 44 条 · 义务](行为规范001.lean#L798) · [第 45 条 · 分项义务](条文补录301.lean#L676) · [第 46 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 48 条 · 义务](行为规范001.lean#L802) · [第 49 条 · 义务](行为规范001.lean#L806) · [第 50 条 · 立即办理](条文补录1201.lean#L546) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 52 条 · 立即办理](条文补录1201.lean#L559) · [第 53 条 · 义务](行为规范001.lean#L810) · [第 54 条 · 罚款区间](条文补录001.lean#L1091) · [第 55 条 · 罚款区间](条文补录001.lean#L1104) · [第 56 条 · 罚款区间](条文补录001.lean#L1117) · [第 57 条 · 罚款区间](条文补录001.lean#L1133) · [第 58 条 · 罚款区间](条文补录001.lean#L1146) · [第 59 条 · 罚款区间](条文补录001.lean#L1159) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 61 条 · 何时开始施行](条文补录14201.lean#L182) |
| [常州市科技创新促进条例](原文/常州市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9) | 76 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 加强工作](条文补录1701.lean#L441) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 7 条 · 阶段义务](条文补录501.lean#L197) · [第 8 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1105) · [第 12 条 · 支持事项](条文补录1501.lean#L488) · [第 13 条 · 义务](行为规范001.lean#L817) · [第 14 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 16 条 · 会同办理](条文补录1201.lean#L572) · [17](常州市科技创新促进条例.lean#L11) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L571) · [第 20 条 · 数量下限](条文补录101.lean#L355) · [第 21 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L230) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L584) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L597) · [第 25 条 · 支持事项](条文补录1501.lean#L502) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 29 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 32 条 · 两项措施逐项核对](条文补录10401.lean#L183) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 34 条 · 两项措施逐项核对](条文补录10401.lean#L202) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 38 条 · 义务](行为规范001.lean#L821) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L516) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 42 条 · 健全或完善事项](条文补录1601.lean#L623) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 44 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L636) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 49 条 · 加强工作](条文补录1701.lean#L454) · [第 50 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 51 条 · 办理程度核对](条文补录2501.lean#L117) · [第 52 条 · 鼓励事项](条文补录1501.lean#L530) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L649) · [第 54 条 · 支持事项](条文补录1501.lean#L544) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 59 条 · 并列两项任务](条文补录1101.lean#L1170) · [第 60 条 · 义务](行为规范001.lean#L825) · [第 61 条 · 义务](行为规范001.lean#L829) · [第 62 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 63 条 · 义务](行为规范001.lean#L833) · [第 64 条 · 鼓励事项](条文补录1501.lean#L558) · [第 65 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 66 条 · 并列三项任务](条文补录1101.lean#L1209) · [第 67 条 · 会同办理](条文补录1201.lean#L585) · [第 68 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 69 条 · 义务](行为规范001.lean#L837) · [第 70 条 · 义务](行为规范001.lean#L841) · [第 71 条 · 建立或设立事项](条文补录1601.lean#L675) · [72](常州市科技创新促进条例.lean#L33) · [第 73 条 · 会同办理](条文补录1201.lean#L598) · [第 74 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 75 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 76 条 · 何时开始施行](条文补录001.lean#L1172) |
| [常州市租赁住房安全管理条例](原文/常州市租赁住房安全管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202210/t20221010_1191651.shtml) | 44 | [第 1 条 · 首条整组目的和明示背景核对](条文补录48101.lean#L39) · [第 2 条 · 地域和事项](条文补录48101.lean#L70) · [第 3 条 · 多项原则分项复核](条文补录48101.lean#L96) · [第 4 条 · 同一事项的主体范围与履行义务](条文补录48101.lean#L121) · [第 5 条 · 直接负责事项](条文补录48101.lean#L148) · [第 6 条 · 条款中的公民权益与法定事项](条文补录48101.lean#L169) · [第 7 条 · 并列四项任务](条文补录48101.lean#L198) · [第 8 条 · 建立或设立事项](条文补录48101.lean#L222) · [第 9 条 · 条件下的两项义务](条文补录48101.lean#L261) · [第 10 条 · 并列分句核对义务与禁止](条文补录48101.lean#L298) · [第 11 条 · 择一事由和适用性核对](条文补录48101.lean#L327) · [第 12 条 · 擅自行为禁止核对](条文补录48101.lean#L354) · [第 13 条 · 条件禁止](条文补录48101.lean#L383) · [14](常州市租赁住房安全管理条例.lean#L16) · [第 15 条 · 条件下的两项义务](条文补录48101.lean#L274) · [第 16 条 · 条件义务](条文补录48101.lean#L410) · [第 17 条 · 日数余量](条文补录48101.lean#L435) · [第 18 条 · 并列两项任务](条文补录48101.lean#L463) · [第 19 条 · 加强工作](条文补录48101.lean#L500) · [第 20 条 · 并列两项任务](条文补录48101.lean#L476) · [第 21 条 · 分项核对（出租限制）](条文补录48101.lean#L519) · [第 22 条 · 分项核对（联络方式）](条文补录48101.lean#L548) · [第 23 条 · 分句条件义务](条文补录48101.lean#L580) · [第 24 条 · 分句条件义务](条文补录48101.lean#L593) · [第 25 条 · 政策表述与事项](条文补录48101.lean#L618) · [第 26 条 · 完整引文语境下的禁止行为](条文补录48101.lean#L642) · [第 27 条 · 直接禁止行为](条文补录48101.lean#L672) · [第 28 条 · 同案履行及禁止核对](条文补录48101.lean#L694) · [第 29 条 · 规定要求核对](条文补录48101.lean#L721) · [第 30 条 · 鼓励事项](条文补录48101.lean#L745) · [第 31 条 · 结合特定情况办理](条文补录48101.lean#L770) · [第 32 条 · 地方行动与政策成效分开记录](条文补录48101.lean#L794) · [第 33 条 · 建立或设立事项](条文补录48101.lean#L235) · [第 34 条 · 前件合读与履行义务](条文补录48101.lean#L823) · [第 35 条 · 分项核对（书面告知）](条文补录48101.lean#L847) · [第 36 条 · 罚款区间](条文补录48101.lean#L878) · [第 37 条 · 限期指令核对](条文补录48101.lean#L902) · [第 38 条 · 明示承办与办理环节](条文补录48101.lean#L925) · [第 39 条 · 分项核对（联系方式罚款的前提）](条文补录48101.lean#L947) · [第 40 条 · 明示条件分句·责令事项及前提核对](条文补录48101.lean#L976) · [第 41 条 · 处罚转致核对](条文补录48101.lean#L1005) · [第 42 条 · 刑事责任分支](条文补录48101.lean#L1031) · [第 43 条 · 分句明示条件·完整前件与适用依据分支](条文补录48101.lean#L1054) · [第 44 条 · 何时开始施行](条文补录48101.lean#L1083) |
| [常州市租赁厂房安全管理规定](原文/常州市租赁厂房安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L694) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [4](常州市租赁厂房安全管理规定.lean#L11) · [第 5 条 · 并列四项任务](条文补录1101.lean#L1235) · [第 6 条 · 直接负责事项](条文补录801.lean#L251) · [第 7 条 · 规定要求核对](条文补录1401.lean#L247) · [第 8 条 · 并列行为核对](条文补录2301.lean#L152) · [第 9 条 · 分句条件义务](条文补录601.lean#L482) · [第 10 条 · 日数余量](条文补录001.lean#L1185) · [第 11 条 · 义务](行为规范001.lean#L848) · [第 12 条 · 分句条件义务](条文补录601.lean#L495) · [13](常州市租赁厂房安全管理规定.lean#L34) · [第 14 条 · 义务](行为规范001.lean#L852) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 16 条 · 义务](行为规范001.lean#L856) · [第 17 条 · 义务](行为规范001.lean#L860) · [第 18 条 · 及时办理](条文补录1201.lean#L611) · [第 19 条 · 罚款区间](数值规则.lean#L216) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 21 条 · 义务](行为规范001.lean#L864) · [第 22 条 · 何时开始施行](条文补录001.lean#L1198) |
| [常州市网络餐饮服务食品安全管理若干规定](原文/常州市网络餐饮服务食品安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [2](常州市网络餐饮服务食品安全管理若干规定.lean#L11) · [第 3 条 · 日数余量](条文补录001.lean#L1211) · [第 4 条 · 条件义务](条文补录401.lean#L730) · [第 5 条 · 分句条件义务](条文补录601.lean#L508) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L155) · [8](常州市网络餐饮服务食品安全管理若干规定.lean#L35) · [第 9 条 · 主体许可行为](条文补录901.lean#L142) · [第 10 条 · 罚款区间](数值规则.lean#L231) · [第 11 条 · 数量下限](条文补录101.lean#L369) · [第 12 条 · 义务](行为规范001.lean#L871) · [第 13 条 · 义务](行为规范001.lean#L875) · [第 14 条 · 义务](行为规范001.lean#L879) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 16 条 · 何时开始施行](条文补录001.lean#L1224) |
| [常州市轨道交通条例](原文/常州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L711) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 义务](行为规范001.lean#L886) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 7 条 · 基金或专项资金的设立记录](条文补录12001.lean#L12) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L168) · [第 9 条 · 分句条件义务](条文补录601.lean#L534) · [第 10 条 · 工作日数余量](条文补录001.lean#L1237) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [12](常州市轨道交通条例.lean#L11) · [第 13 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 14 条 · 条件禁止](条文补录401.lean#L743) · [第 15 条 · 分句条件义务](条文补录601.lean#L547) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 17 条 · 办理管理主体](条文补录2201.lean#L142) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 19 条 · 阶段义务](条文补录501.lean#L210) · [第 20 条 · 工作日数余量](条文补录001.lean#L1252) · [第 21 条 · 制定文件](条文补录1601.lean#L714) · [22](常州市轨道交通条例.lean#L54) · [第 23 条 · 义务](行为规范001.lean#L890) · [第 24 条 · 条件义务](条文补录401.lean#L756) · [第 25 条 · 义务](行为规范001.lean#L894) · [第 26 条 · 义务](行为规范001.lean#L898) · [第 27 条 · 义务](行为规范001.lean#L902) · [第 28 条 · 义务](行为规范001.lean#L906) · [第 29 条 · 清单义务适用](条文补录2001.lean#L83) · [第 30 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 31 条 · 义务](行为规范001.lean#L910) · [第 32 条 · 制定编制主体](条文补录2201.lean#L155) · [第 33 条 · 条件义务](条文补录401.lean#L769) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [35](常州市轨道交通条例.lean#L27) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 37 条 · 工作日数余量](条文补录001.lean#L1273) · [第 38 条 · 义务](行为规范001.lean#L914) · [第 39 条 · 义务](行为规范001.lean#L918) · [第 40 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 41 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 42 条 · 禁止行为](条文补录001.lean#L1286) · [第 43 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 44 条 · 并列义务](条文补录401.lean#L782) · [第 45 条 · 义务](行为规范001.lean#L922) · [第 46 条 · 及时办理](条文补录1201.lean#L624) · [第 47 条 · 义务](行为规范001.lean#L926) · [第 48 条 · 义务](行为规范001.lean#L930) · [第 49 条 · 罚款区间](条文补录001.lean#L1306) · [第 50 条 · 罚款区间](条文补录001.lean#L1323) · [第 51 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 52 条 · 罚款区间](数值规则.lean#L246) · [第 53 条 · 罚款上限](条文补录101.lean#L383) · [第 54 条 · 罚款上限](条文补录101.lean#L394) · [第 55 条 · 罚款上限](条文补录101.lean#L406) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 57 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [58](常州市轨道交通条例.lean#L64) · [第 59 条 · 何时开始施行](条文补录14201.lean#L196) |
| [常州市道路交通安全条例](原文/常州市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 并列六项任务](条文补录1101.lean#L1261) · [第 5 条 · 职责分工事项](条文补录801.lean#L281) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 8 条 · 并列行为核对](条文补录2301.lean#L166) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 10 条 · 编制文件](条文补录1601.lean#L740) · [第 11 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [第 12 条 · 条件义务](条文补录401.lean#L795) · [第 13 条 · 禁止](行为规范001.lean#L937) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 15 条 · 提前量](条文补录101.lean#L418) · [第 16 条 · 普遍禁止](条文补录701.lean#L183) · [第 17 条 · 分项义务](条文补录301.lean#L728) · [第 18 条 · 义务](行为规范001.lean#L941) · [第 19 条 · 日数余量](条文补录001.lean#L1342) · [20](常州市道路交通安全条例.lean#L11) · [第 21 条 · 分项义务](条文补录301.lean#L747) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 24 条 · 鼓励事项](条文补录1501.lean#L572) · [第 25 条 · 鼓励事项](条文补录1501.lean#L586) · [第 26 条 · 义务与禁止](条文补录601.lean#L560) · [第 27 条 · 分项义务](条文补录301.lean#L770) · [第 28 条 · 并列四项任务](条文补录1101.lean#L1274) · [第 29 条 · 条件义务](条文补录401.lean#L808) · [第 30 条 · 未满周岁](条文补录101.lean#L429) · [第 31 条 · 制度运行与推行核对](条文补录14802.lean#L11) · [第 32 条 · 分项义务](条文补录301.lean#L792) · [第 33 条 · 分项义务](条文补录301.lean#L819) · [第 34 条 · 分项义务](条文补录301.lean#L841) · [35](常州市道路交通安全条例.lean#L68) · [36](常州市道路交通安全条例.lean#L86) · [37](常州市道路交通安全条例.lean#L33) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 39 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L29) · [第 40 条 · 两项禁止](条文补录601.lean#L573) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 42 条 · 条件义务](条文补录401.lean#L821) · [第 43 条 · 并列原则核对](条文补录1401.lean#L273) · [第 44 条 · 加强工作](条文补录1701.lean#L467) · [第 45 条 · 义务](行为规范001.lean#L945) · [第 46 条 · 加强工作](条文补录1701.lean#L480) · [第 47 条 · 义务](行为规范001.lean#L949) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 49 条 · 任一情形](条文补录001.lean#L1355) · [第 50 条 · 任一情形](条文补录001.lean#L1373) · [第 51 条 · 主体权利行使](条文补录901.lean#L155) · [第 52 条 · 前件合读与选择办理](条文补录15301.lean#L317) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 56 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 59 条 · 同版引条前件](条文补录14801.lean#L12) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 61 条 · 罚款区间](数值规则.lean#L262) · [第 62 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 63 条 · 任一情形](条文补录001.lean#L1396) · [第 64 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 66 条 · 何时开始施行](条文补录14201.lean#L210) |
| [常州市锡剧保护传承条例](原文/常州市锡剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L863) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [4](常州市锡剧保护传承条例.lean#L11) · [第 5 条 · 鼓励事项](条文补录1501.lean#L600) · [第 6 条 · 直接负责事项](条文补录801.lean#L296) · [第 7 条 · 鼓励事项](条文补录1501.lean#L614) · [第 8 条 · 支持事项](条文补录1501.lean#L628) · [第 9 条 · 并列原则分项复核](条文补录5901.lean#L101) · [第 10 条 · 义务](行为规范001.lean#L956) · [11](常州市锡剧保护传承条例.lean#L44) · [第 12 条 · 并列四项任务](条文补录1101.lean#L1287) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 17 条 · 会同办理](条文补录1201.lean#L637) · [第 18 条 · 并列五项任务](条文补录1101.lean#L1313) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 20 条 · 鼓励事项](条文补录1501.lean#L642) · [第 21 条 · 并列义务](条文补录401.lean#L834) · [第 22 条 · 办理程度核对](条文补录2501.lean#L130) · [第 23 条 · 周期办理](条文补录1201.lean#L650) · [第 24 条 · 推进职责核对](条文补录2801.lean#L260) · [25](常州市锡剧保护传承条例.lean#L71) · [第 26 条 · 支持事项](条文补录1501.lean#L656) · [第 27 条 · 义务](行为规范001.lean#L960) · [第 28 条 · 何时开始施行](条文补录001.lean#L1413) |
