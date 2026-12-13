# 楚雄彝族自治州地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 8 件**　共归档 8 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 308 / 308 个可计条号，其中 301 条涉及具体规则，另有 7 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [楚雄彝族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4)

索引公布日 2020-10-16，施行日 2021-01-01。

> 第十一条　村（居）民委员会、村（居）民小组通过村规民约（居民公约）、"一事一议"约定和收取保洁费、生活垃圾处理费，确定违反乡村清洁约定的处理措施，报乡（镇）人民政府备案。
> 保洁费、生活垃圾处理费应当专门用于乡村清洁工作，每年定期公布收支情况，接受群众监督。

[第 11 条 · 乡村清洁收费管理 · 查看 Lean 形式化](楚雄彝族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁收费管理。两类清洁收费须专用于乡村清洁，每年定期公开收支，并接受群众监督。 -/
def feeManagementMeetsRequirements (dedicatedToRuralCleaning annualRegularDisclosure
    publicOversight : Bool) : Bool :=
  dedicatedToRuralCleaning && annualRegularDisclosure && publicOversight

theorem missingDisclosureFailsFeeRequirements (dedicated oversight : Bool) :
    feeManagementMeetsRequirements dedicated false oversight = false := by
  simp [feeManagementMeetsRequirements]

example : feeManagementMeetsRequirements true true true = true := by decide
example : feeManagementMeetsRequirements false true true = false := by decide
```

</details>

> 第十三条　县（市）、乡（镇）人民政府应当积极推行生活垃圾源头减量、分类投放、分类收集、集中转运处置，实现无害化、减量化处理和资源化利用。
> 不具备集中收集、转运条件的，应当在当地环境容量范围内，合理选择经济、适用、环保、安全的工艺和技术进行处理。
> 收集、贮存、运输、利用、处置垃圾的单位和个人，应当采取防扬散、防流失和防渗漏措施。

[第 13 条 · 生活垃圾分散处理 · 查看 Lean 形式化](楚雄彝族自治州乡村清洁条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分散处理。不具备集中收集、转运条件时，当地环境容量和处理工艺的四项要求同时适用。 -/
def localDisposalMeetsRequirements (withinEnvironmentalCapacity economical suitable
    environmentallySound safeProcess : Bool) : Bool :=
  withinEnvironmentalCapacity && economical && suitable && environmentallySound && safeProcess

theorem nonEnvironmentalProcessFailsRequirements (capacity economical suitable safeProcess : Bool) :
    localDisposalMeetsRequirements capacity economical suitable false safeProcess = false := by
  simp [localDisposalMeetsRequirements]

example : localDisposalMeetsRequirements true true true true true = true := by decide
example : localDisposalMeetsRequirements false true true true true = false := by decide
```

</details>

> 第十六条　鼓励、支持水产养殖单位和个人使用绿色、生态、环保的养殖技术。
> 高密度、规模化水产养殖场应当配套建设污水收集、处理设施，污水经过处理达标后方可排放。

[第 16 条 · 水产养殖场污水排放的合规条件 · 查看 Lean 形式化](楚雄彝族自治州乡村清洁条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水产养殖场污水排放的合规条件。高密度规模化水产养殖场须配套污水收集处理设施，污水处理达标才可排放 -/
def aquacultureEffluentDischargeEligibility (coveredAquacultureFacility collectionAndTreatmentProvision treatedEffluent meetsDischargeStandard : Bool) : Bool :=
  coveredAquacultureFacility && collectionAndTreatmentProvision && treatedEffluent && meetsDischargeStandard

theorem aquacultureEffluentDischargeEligibilityBoundary :
    aquacultureEffluentDischargeEligibility true true true true = true ∧ aquacultureEffluentDischargeEligibility true true true false = false := by decide

example : aquacultureEffluentDischargeEligibility true true true true = true := by decide
example : aquacultureEffluentDischargeEligibility true true true false = false := by decide
```

</details>

> 第十八条　乡村集贸市场、公共活动场所、旅游景点、商店、餐馆、酒店等应当定期开展环境卫生保洁消杀工作，完善、落实卫生防疫和灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物的制度措施。

[第 18 条 · 乡村公共和经营场所的环境卫生义务 · 查看 Lean 形式化](楚雄彝族自治州乡村清洁条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村公共和经营场所的环境卫生义务。条列乡村场所定期开展清洁消杀，完善并落实卫生防疫等制度措施 -/
def villageVenueSanitationDuty (listedRuralVenue periodicSanitation implementsDiseasePreventionPolicies : Bool) : Bool :=
  listedRuralVenue && periodicSanitation && implementsDiseasePreventionPolicies

theorem villageVenueSanitationDutyBoundary :
    villageVenueSanitationDuty true true true = true ∧ villageVenueSanitationDuty true true false = false := by decide

example : villageVenueSanitationDuty true true true = true := by decide
example : villageVenueSanitationDuty true true false = false := by decide
```

</details>

### [楚雄彝族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d)

索引公布日 2025-04-10，施行日 2025-04-10。

> 第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。

[第 2 条 · 法规制定、修改和废止 · 查看 Lean 形式化](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规制定、修改和废止。三类自治州法规的制定、修改和废止适用本条例 -/
inductive Instrument where
  | localRegulation | autonomyOrdinance | separateOrdinance | other
inductive Action where
  | enact | amend | repeal | interpret
def ordinanceApplies : Instrument → Action → Bool
  | .other, _ => false
  | _, .interpret => false
  | _, _ => true
theorem scopeOfLegislativeOrdinance (kind : Instrument) :
    ordinanceApplies kind .interpret = false := by cases kind <;> rfl
example : ordinanceApplies .autonomyOrdinance .amend = true := rfl
example : ordinanceApplies .other .repeal = false := rfl
```

</details>

> 第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议和研究法规案的职权。
> 自治州自治条例、单行条例草案由自治州人民代表大会民族与外事侨务委员会（以下简称民族与外事侨务委员会）负责审议。地方性法规草案由自治州人民代表大会法制委员会（以下简称法制委员会）负责统一审议。

[第 8 条 · 有关委员会审议职责 · 查看 Lean 形式化](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关委员会审议职责。按法规草案类型确定负责审议的委员会 -/
inductive DraftKind where
  | localRegulation | autonomyOrdinance | separateOrdinance
inductive Committee where
  | legalAffairs | ethnicForeignOverseasAffairs
def draftReviewer : DraftKind → Committee
  | .localRegulation => .legalAffairs
  | _ => .ethnicForeignOverseasAffairs
theorem localDraftReviewedByLegalCommittee :
    draftReviewer .localRegulation = .legalAffairs := rfl
example : draftReviewer .separateOrdinance = .ethnicForeignOverseasAffairs := rfl
example : draftReviewer .autonomyOrdinance ≠ .legalAffairs := by intro h; cases h
```

</details>

> 第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排。未列入立法规划的法规项目一般不列入年度立法计划，未列入年度立法计划的法规项目一般不列入常务委员会会议议程。

[第 9 条 · 立法项目的一般安排 · 查看 Lean 形式化](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法项目的一般安排。规划和年度计划构成通常的安排层级 -/
def normalLegislativeArrangement (inProgram inAnnualPlan onAgenda : Bool) : Bool :=
  (!inAnnualPlan || inProgram) && (!onAgenda || inAnnualPlan)
theorem agendaNormallyRequiresAnnualPlan (inProgram : Bool) :
    normalLegislativeArrangement inProgram false true = false := by cases inProgram <;> rfl
example : normalLegislativeArrangement true true true = true := rfl
example : normalLegislativeArrangement false true false = false := rfl
```

</details>

> 第四十一条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 41 条 · 地方性法规案第三次及以后审议 · 查看 Lean 形式化](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规案第三次及以后审议。法制委员会作修改情况报告，分组会议审议修改稿 -/
def laterReadingMeetsProcedure (reading : Nat) (legalReport groupReview : Bool) : Bool :=
  if reading ≥ 3 then legalReport && groupReview else true
theorem thirdReadingRequiresReportAndGroupReview (report review : Bool) :
    laterReadingMeetsProcedure 3 report review = (report && review) := rfl
example : laterReadingMeetsProcedure 3 true true = true := rfl
example : laterReadingMeetsProcedure 4 true false = false := rfl
```

</details>

> 第四十六条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由民族与外事侨务委员会、法制委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 46 条 · 退回修改后重新报批 · 查看 Lean 形式化](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退回修改后重新报批。退回修改的法规须完成有关委员会审议修改并报告、主任会议决定及州人大或其常委会审议通过 -/
def returnedRegulationReady (committeesRevisedAndReported directorsDecided
    assemblyPassed standingCommitteePassed : Bool) : Bool :=
  committeesRevisedAndReported && directorsDecided && (assemblyPassed || standingCommitteePassed)
theorem resubmissionRequiresPrefecturePassage (revised decided : Bool) :
    returnedRegulationReady revised decided false false = false := by
  cases revised <;> cases decided <;> rfl
example : returnedRegulationReady true true false true = true := rfl
example : returnedRegulationReady true false true false = false := rfl
```

</details>

> 第五十五条　自治州人民代表大会及其常务委员会制定的法规解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。

[第 55 条 · 法规解释权及解释效力 · 查看 Lean 形式化](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释权及解释效力。州人大及其常委会制定的法规由常委会解释，解释效力等同于法规 -/
inductive Interpreter where
  | standingCommittee | other
def interpretationHasRegulationEffect (coveredRegulation : Bool) : Interpreter → Bool
  | .standingCommittee => coveredRegulation
  | .other => false
theorem standingInterpretationHasEqualEffect :
    interpretationHasRegulationEffect true .standingCommittee = true := rfl
example : interpretationHasRegulationEffect true .standingCommittee = true := rfl
example : interpretationHasRegulationEffect true .other = false := rfl
```

</details>

> 第五十七条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。

[第 57 条 · 区域协同立法的地域范围 · 查看 Lean 形式化](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法的地域范围。按区域协调发展需要开展协同立法，地方性法规可在本州行政区域或有关区域实施 -/
def coordinatedRegulationAllowed (regionalNeed relevantPartner inPrefecture inRelevantRegion : Bool) : Bool :=
  regionalNeed && relevantPartner && (inPrefecture || inRelevantRegion)
theorem coordinationRequiresRegionalNeed (partner localArea relatedArea : Bool) :
    coordinatedRegulationAllowed false partner localArea relatedArea = false := rfl
example : coordinatedRegulationAllowed true true false true = true := rfl
example : coordinatedRegulationAllowed true true false false = false := rfl
```

</details>

> 第六十二条　本条例自公布之日起施行。

[第 62 条 · 施行日期 · 查看 Lean 形式化](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。以档案所载公布日2025年4月10日为施行起点 -/
def reachesCommencement (yyyymmdd : Nat) : Bool :=
  decide (20250410 ≤ yyyymmdd)
theorem publicationDayBeginsOperation : reachesCommencement 20250410 = true := rfl
example : reachesCommencement 20250409 = false := rfl
example : reachesCommencement 20250411 = true := rfl
```

</details>

### [楚雄彝族自治州元谋人遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107)

索引公布日 2026-08-10，施行日 2026-09-01。

> 第十三条　在元谋人遗址保护范围和建设控制地带内进行建设工程，依照法律、法规和国家有关规定执行。
> 在元谋人遗址建设控制地带外，考古遗址公园规划范围内进行建设工程等活动的，应当符合考古遗址公园总体规划要求。

[第 13 条 · 建设控制地带外的公园规划范围内建设活动 · 查看 Lean 形式化](楚雄彝族自治州元谋人遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带外的公园规划范围内建设活动。在建设控制地带外、考古遗址公园规划范围内进行建设工程等活动，应当符合公园总体规划。 -/
def parkPlanningRequirement (insideControlZone insideParkPlan conformsToMasterPlan : Bool) :
    Bool :=
  insideControlZone || !insideParkPlan || conformsToMasterPlan

theorem park_requirements_outside_control_zone (conformsToMasterPlan : Bool) :
    parkPlanningRequirement false true conformsToMasterPlan = conformsToMasterPlan := by
  rfl

example : parkPlanningRequirement false true true = true := by decide
example : parkPlanningRequirement false true false = false := by decide
```

</details>

> 第二十条　因违反本条例规定造成元谋人遗址严重损害或者存在严重损害风险，致使社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。

[第 20 条 · 检察机关依法提起公益诉讼的本条条件 · 查看 Lean 形式化](楚雄彝族自治州元谋人遗址保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检察机关依法提起公益诉讼的本条条件。违反条例造成遗址严重损害或严重损害风险，并致使社会公共利益受侵害时，人民检察院可以依法提起公益诉讼。 -/
def publicInterestSuitGround (ordinanceViolation seriousDamage seriousDamageRisk
    publicInterestHarmed : Bool) : Bool :=
  ordinanceViolation && (seriousDamage || seriousDamageRisk) && publicInterestHarmed

theorem serious_risk_can_satisfy_site_harm_condition
    (ordinanceViolation publicInterestHarmed : Bool) :
    publicInterestSuitGround ordinanceViolation false true publicInterestHarmed =
      (ordinanceViolation && publicInterestHarmed) := by
  simp [publicInterestSuitGround]

example : publicInterestSuitGround true false true true = true := by decide
example : publicInterestSuitGround true true false false = false := by decide
```

</details>

> 第二十一条　本条例自2026年9月1日起施行。

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [楚雄彝族自治州元谋土林保护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26)

索引公布日 2017-12-04，施行日 2018-01-01。

> 第二十一条　元谋土林经营单位应当收集整理元谋土林的影像资料和相关数据，并向土林管理机构书面报告。
> 元谋土林经营单位、元谋土林所在地的村民委员会、村民小组，应当自发现元谋土林遭受破坏、毁损的24小时内向土林管理机构报告。土林管理机构接到报告后，应当及时到达现场进行处置。

[第 21 条 · 发现元谋土林遭受破坏、毁损后的报告 · 查看 Lean 形式化](楚雄彝族自治州元谋土林保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现元谋土林遭受破坏、毁损后的报告。经营单位和所在地村民委员会、村民小组应于发现后24小时内向土林管理机构报告。 -/
inductive DamageReporter where
  | operator
  | localVillageCommittee
  | localVillagerGroup
  | other

def damageReportDuty (reporter : DamageReporter) (discoveredDamage : Bool) : Bool :=
  match reporter with
  | .operator | .localVillageCommittee | .localVillagerGroup => discoveredDamage
  | .other => false

def followsDamageReportRule (reporter : DamageReporter) (discoveredDamage reportedToAgency :
    Bool) (elapsedHours : Nat) : Bool :=
  !damageReportDuty reporter discoveredDamage ||
    (reportedToAgency && decide (elapsedHours ≤ 24))

theorem report_at_twenty_four_hours (reporter : DamageReporter) :
    followsDamageReportRule reporter true true 24 = true := by
  cases reporter <;> decide

example : followsDamageReportRule .localVillageCommittee true true 23 = true := by decide
example : followsDamageReportRule .operator true true 25 = false := by decide
example : followsDamageReportRule .localVillagerGroup true false 10 = false := by decide
```

</details>

> 第二十五条　在元谋土林保护范围内新建、改建、扩建建筑物、构筑物、设施，建设道路、通信、电网、水网等基础设施应当符合元谋土林保护总体规划和开发利用规划。
> 元谋土林保护范围内建筑物、构筑物及其他设施的形式、布局、高度、体量、造型和色彩等，应当与周围景观和环境相协调。

[第 25 条 · 保护范围内建设的规划和景观要求 · 查看 Lean 形式化](楚雄彝族自治州元谋土林保护管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内建设的规划和景观要求。新建、改建、扩建及条文所列基础设施建设须符合两类规划；保护范围内设施还须与周围景观及环境协调。 -/
def followsTulinConstructionRule (inProtectedArea coveredConstruction facility
    followsProtectionPlan followsDevelopmentPlan fitsSurroundings : Bool) : Bool :=
  (!inProtectedArea || !coveredConstruction ||
    (followsProtectionPlan && followsDevelopmentPlan)) &&
  (!inProtectedArea || !facility || fitsSurroundings)

theorem covered_construction_requires_protection_plan (facility fitsSurroundings : Bool) :
    followsTulinConstructionRule true true facility false true fitsSurroundings = false := by
  rfl

example : followsTulinConstructionRule true true true true true true = true := by decide
example : followsTulinConstructionRule true true true true false true = false := by decide
example : followsTulinConstructionRule true false true true true false = false := by decide
```

</details>

### [楚雄彝族自治州城乡特色风貌建设条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9)

索引公布日 2019-06-04，施行日 2019-07-01。

> 第十条　编制城乡特色风貌专项规划或者设置特色风貌规划专篇应当按照法定程序进行。
> 报送审批前，编制单位应当将规划草案依法予以公告，公开征求专家和公众意见；报送审批时，应当报送意见采纳情况及理由。

[第 10 条 · 特色风貌规划草案报批的意见征集和说明 · 查看 Lean 形式化](楚雄彝族自治州城乡特色风貌建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特色风貌规划草案报批的意见征集和说明。报批前须依法公告草案并公开征求专家和公众意见，报批时须提交意见采纳情况及理由。 -/
def planSubmissionMeetsConsultationRule
    (draftAnnounced expertsConsulted publicConsulted treatmentReported reasonsReported : Bool) : Bool :=
  draftAnnounced && expertsConsulted && publicConsulted && treatmentReported && reasonsReported

theorem planSubmissionNeedsReasons (announced experts publicConsulted treatment : Bool) :
    planSubmissionMeetsConsultationRule announced experts publicConsulted treatment false = false := by
  simp [planSubmissionMeetsConsultationRule]

example : planSubmissionMeetsConsultationRule true true true true true = true := by decide
example : planSubmissionMeetsConsultationRule true true true true false = false := by decide
```

</details>

> 第十九条　用地面积5000平方米以上的广场和公园，机场、火车（高铁）站、汽车客运站等客运场站应当配置与城乡特色风貌协调的公共环境艺术品。

[第 19 条 · 公共环境艺术品配置范围 · 查看 Lean 形式化](楚雄彝族自治州城乡特色风貌建设条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共环境艺术品配置范围。用地达到五千平方米的广场和公园，以及客运场站，应配置与城乡特色风貌协调的公共环境艺术品。 -/
inductive ArtSite where
  | square
  | park
  | passengerTerminal

def needsCoordinatedArt (site : ArtSite) (areaSqM : Nat) : Bool :=
  match site with
  | .square | .park => decide (5000 ≤ areaSqM)
  | .passengerTerminal => true

theorem coordinatedArtRequiredAtBoundary (terminalArea : Nat) :
    needsCoordinatedArt .square 5000 = true ∧
    needsCoordinatedArt .park 5000 = true ∧
    needsCoordinatedArt .passengerTerminal terminalArea = true := by
  exact ⟨by decide, by decide, rfl⟩

example : needsCoordinatedArt .park 4999 = false := by decide
example : needsCoordinatedArt .passengerTerminal 4999 = true := by decide
```

</details>

### [楚雄彝族自治州城乡规划建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da)

国家库快照版本 4028abcc61277793016127d9f36318da。

> 第十六条　城乡规划区原则上不再建设封闭住宅小区，已建成的住宅小区根据需要依法逐步打开。

[第 16 条 · 既建住宅小区依法逐步打开 · 查看 Lean 形式化](楚雄彝族自治州城乡规划建设管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既建住宅小区依法逐步打开。城乡规划区原则不再建封闭小区，既建小区按需依法逐步开放 -/
def existingCommunityOpeningCondition (urbanRuralPlanningArea existingResidentialCommunity demonstratedNeed lawfulGradualOpening : Bool) : Bool :=
  urbanRuralPlanningArea && existingResidentialCommunity && demonstratedNeed && lawfulGradualOpening

theorem existingCommunityOpeningConditionBoundary :
    existingCommunityOpeningCondition true true true true = true ∧ existingCommunityOpeningCondition true true true false = false := by decide

example : existingCommunityOpeningCondition true true true true = true := by decide
example : existingCommunityOpeningCondition true true true false = false := by decide
```

</details>

> 第二十八条　城市、县城各类绿地面积占建设用地总面积比率应当符合国家城市绿化规划建设指标的规定，并在规划条件中予以明确。
> 园林绿化项目建设应当因地制宜，乔、灌、花、草相结合，采用地方特色树种的比例应当占70%以上。

[第 28 条 · 园林绿化项目建设 · 查看 Lean 形式化](楚雄彝族自治州城乡规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园林绿化项目建设。地方特色树种比例应当达到70%以上 -/
def localTreeShareMeetsMinimum (localCount totalCount : Nat) : Prop :=
  0 < totalCount ∧ localCount ≤ totalCount ∧ 70 * totalCount ≤ 100 * localCount

theorem localTreeShareAtThreshold (localCount totalCount : Nat)
    (positive : 0 < totalCount)
    (exactShare : 100 * localCount = 70 * totalCount) :
    localTreeShareMeetsMinimum localCount totalCount := by
  unfold localTreeShareMeetsMinimum
  omega

example : localTreeShareMeetsMinimum 7 10 := by
  unfold localTreeShareMeetsMinimum
  decide

example : ¬ localTreeShareMeetsMinimum 69 100 := by
  unfold localTreeShareMeetsMinimum
  decide
```

</details>

> 第三十七条　高考等国家考试和举办民族传统节日、重大活动期间，县（市）人民政府或者乡（镇）人民政府可以对特定区域内可能产生环境噪声污染的建筑施工、商业经营、交通运输等活动采取临时限制措施，并提前3日向社会公告。

[第 37 条 · 临时限制噪声活动 · 查看 Lean 形式化](楚雄彝族自治州城乡规划建设管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时限制噪声活动。特定区域内可能产生环境噪声污染的活动，在国家考试、民族传统节日或者重大活动期间，可由规定政府临时限制，并提前三日公告 -/
def temporaryNoiseRestrictionMeetsConditions
    (eligiblePeriod designatedArea potentiallyNoisy eligibleGovernment : Bool)
    (advanceDays : Nat) : Prop :=
  eligiblePeriod = true ∧ designatedArea = true ∧ potentiallyNoisy = true ∧
    eligibleGovernment = true ∧ 3 ≤ advanceDays

theorem shortNoticeFailsNoiseRestrictionCondition
    (eligiblePeriod designatedArea potentiallyNoisy eligibleGovernment : Bool)
    (advanceDays : Nat) (short : advanceDays < 3) :
    ¬ temporaryNoiseRestrictionMeetsConditions eligiblePeriod designatedArea
      potentiallyNoisy eligibleGovernment advanceDays := by
  intro conditions
  exact Nat.not_lt_of_ge conditions.2.2.2.2 short

example : temporaryNoiseRestrictionMeetsConditions true true true true 3 := by
  unfold temporaryNoiseRestrictionMeetsConditions
  decide

example : ¬ temporaryNoiseRestrictionMeetsConditions true true true true 2 := by
  unfold temporaryNoiseRestrictionMeetsConditions
  decide
```

</details>

### [楚雄彝族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e)

索引公布日 2024-06-26，施行日 2024-07-01。

> 第二十一条　禁止下列不文明行为：
> （一）大声喧哗，争吵谩骂，酗酒滋事；
> （二）在城市的建（构）筑物、公共设施、路面和树木上刻画、喷涂、张贴影响市容的图文，侵占、损毁公共设施；
> （三）驾驶机动车强行超车、随意变道、加塞抢行，机动车驾乘人员向车外抛撒物品；
> （四）出租车（含网约车）驾驶员拒载、乱收费、中途甩客、故意绕道行驶，未经乘客同意招徕其他乘客同乘；
> （五）驾驶非机动车在人行道、盲道、广场、步行街区等路段行驶；
> （六）携带除工作犬和导盲犬之外的宠物乘坐公共交通工具，进入国家机关、学校、医院、体育馆、博物馆、图书馆、展览馆、影剧院、会场以及设有宠物禁入标识的其他公共场所；
> （七）在建（构）筑物内的共用通道、电梯间、楼梯间、安全出口等公共区域停放车辆，在非指定区域对电动车进行充电；
> （八）从建（构）筑物内向外抛掷物品；
> （九）在法律、法规规定禁止吸烟的场所吸烟；
> （十）在法律、法规规定禁止燃放烟花爆竹的区域和时间内燃放烟花爆竹。

[第 21 条 · 第六项携带宠物 · 查看 Lean 形式化](楚雄彝族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项携带宠物。携带宠物乘坐公共交通工具或进入条文所列场所受禁止，工作犬和导盲犬除外 -/
def prohibitsPetAccess (coveredPlace carriesPet workingDog guideDog : Bool) : Bool :=
  coveredPlace && carriesPet && !workingDog && !guideDog

theorem petRestrictionApplies (coveredPlace carriesPet workingDog guideDog : Bool) :
    prohibitsPetAccess coveredPlace carriesPet workingDog guideDog = true ↔
      coveredPlace = true ∧ carriesPet = true ∧ workingDog = false ∧ guideDog = false := by
  cases coveredPlace <;> cases carriesPet <;> cases workingDog <;> cases guideDog <;> decide

example : prohibitsPetAccess true true false false = true := by decide
example : prohibitsPetAccess true true false true = false := by decide
```

</details>

> 第二十九条　鼓励用人单位在同等条件下优先录用道德模范、优秀志愿者、见义勇为等先进人物。

[第 29 条 · 同等条件优先录用 · 查看 Lean 形式化](楚雄彝族自治州文明行为促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件优先录用。鼓励用人单位在同等条件下优先录用道德模范、优秀志愿者、见义勇为等先进人物 -/
def encouragesHiringPreference (equalQualifications recognizedPerson : Bool) : Bool :=
  equalQualifications && recognizedPerson

theorem hiringPreferenceEncouraged (equalQualifications recognizedPerson : Bool) :
    encouragesHiringPreference equalQualifications recognizedPerson = true ↔
      equalQualifications = true ∧ recognizedPerson = true := by
  cases equalQualifications <;> cases recognizedPerson <;> decide

example : encouragesHiringPreference true true = true := by decide
example : encouragesHiringPreference false true = false := by decide
```

</details>

### [楚雄彝族自治州河湖岸线保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f)

索引公布日 2022-12-06，施行日 2023-01-01。

> 第二条　楚雄州行政区域内径流面积50平方千米以上的河流、总库容10万立方米以上的湖泊（水库）、水面面积2万平方米以上的城镇公共景观水体的河湖岸线保护管理，适用本条例。
> 金沙江楚雄段等长江流域的河流、湖泊（水库）岸线的保护管理，按照《中华人民共和国长江保护法》等法律、法规和国家、省的有关规定执行。
> 本条例所称河湖岸线是指河流两侧，湖泊（水库）、城镇公共景观水体周边一定范围内水陆相交的带状区域。
> 本条例所称城镇公共景观水体是指城镇规划区内天然形成或者人工建造的，具备改善生态、美化城市、游览观赏、休憩娱乐功能并向公众开放的水体，包括公园水体和其他景观水体。

[第 2 条 · 岸线保护管理范围 · 查看 Lean 形式化](楚雄彝族自治州河湖岸线保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸线保护管理范围。按州内水体类型判定第一款的数量门槛，分别使用径流面积、总库容和水面面积，单位依次为平方千米、立方米、平方米。 -/
inductive ShorelineWaterBody where
  | river (drainageSquareKilometers : Nat)
  | lakeOrReservoir (capacityCubicMeters : Nat)
  | urbanPublicLandscapeWater (areaSquareMeters : Nat)

def meetsShorelineScopeThreshold (inPrefecture : Bool) (waterBody : ShorelineWaterBody) : Bool :=
  inPrefecture && match waterBody with
    | .river drainage => decide (50 ≤ drainage)
    | .lakeOrReservoir capacity => decide (100000 ≤ capacity)
    | .urbanPublicLandscapeWater area => decide (20000 ≤ area)

theorem localRiverMeetsSizeThreshold (drainage : Nat) :
    meetsShorelineScopeThreshold true (.river drainage) = true ↔ 50 ≤ drainage := by
  simp [meetsShorelineScopeThreshold]

example : meetsShorelineScopeThreshold true (.lakeOrReservoir 100000) = true := by decide
example : meetsShorelineScopeThreshold true (.urbanPublicLandscapeWater 19999) = false := by decide
```

</details>

> 第十条　径流面积1千平方千米以上的河流和州管湖泊（水库）岸线保护规划由州水行政主管部门组织编制；城镇公共景观水体岸线保护规划由县（市）住房城乡建设行政主管部门组织编制。其余河湖岸线保护规划由县（市）水行政主管部门组织编制。

[第 10 条 · 岸线保护规划组织编制 · 查看 Lean 形式化](楚雄彝族自治州河湖岸线保护管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸线保护规划组织编制。按水体类别、河流径流面积以及湖库是否州管确定组织编制部门。 -/
inductive ShorelinePlanCategory where
  | river (drainageSquareKilometers : Nat)
  | lakeOrReservoir (managedByPrefecture : Bool)
  | urbanPublicLandscapeWater

inductive ShorelinePlanAuthority where
  | prefectureWater
  | countyWater
  | countyHousingAndUrbanRuralDevelopment
  deriving DecidableEq

def shorelinePlanAuthority (category : ShorelinePlanCategory) : ShorelinePlanAuthority :=
  match category with
  | .river drainage => if 1000 ≤ drainage then .prefectureWater else .countyWater
  | .lakeOrReservoir managedByPrefecture =>
    if managedByPrefecture then .prefectureWater else .countyWater
  | .urbanPublicLandscapeWater => .countyHousingAndUrbanRuralDevelopment

theorem largeRiverPlanningAuthority (drainage : Nat) (h : 1000 ≤ drainage) :
    shorelinePlanAuthority (.river drainage) = .prefectureWater := by
  simp [shorelinePlanAuthority, h]

example : shorelinePlanAuthority (.river 1000) = .prefectureWater := by decide
example : shorelinePlanAuthority (.river 999) ≠ .prefectureWater := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [楚雄彝族自治州乡村清洁条例](原文/楚雄彝族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14030.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 职责清单中适用项目的记录](条文补录14011.lean#L12) · [第 5 条 · 机构身份与职责记录](条文补录14020.lean#L10) · [第 6 条 · 职责清单中适用项目的记录](条文补录14011.lean#L29) · [第 7 条 · 职责清单中适用项目的记录](条文补录14011.lean#L46) · [第 8 条 · 机构身份与职责记录](条文补录14020.lean#L28) · [第 9 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 10 条 · 机构身份与应办事项记录](条文补录14020.lean#L46) · [11](楚雄彝族自治州乡村清洁条例.lean#L11) · [第 12 条 · 转引依据与办理记录](条文补录14017.lean#L10) · [13](楚雄彝族自治州乡村清洁条例.lean#L28) · [第 14 条 · 机构身份与应办事项记录](条文补录14020.lean#L64) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [16](楚雄彝族自治州乡村清洁条例.lean#L56) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [18](楚雄彝族自治州乡村清洁条例.lean#L71) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 20 条 · 限定方式与履行义务](条文补录14031.lean#L11) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 23 条 · 处分对象及认定核对](条文补录14007.lean#L11) · [第 24 条 · 另有规定援引核对](条文补录14013.lean#L11) · [第 25 条 · 何时开始施行](条文补录14201.lean#L14) |
| [楚雄彝族自治州人民代表大会及其常务委员会立法条例](原文/楚雄彝族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 6 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L12) · [8](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L29) · [9](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L47) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 主体许可行为](条文补录901.lean#L12) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 15 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 19 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L13) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 26 条 · 报告报送要求](条文补录2401.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 29 条 · 分句条件义务](条文补录601.lean#L14) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 31 条 · 可选决策程序](条文补录3101.lean#L40) · [第 32 条 · 可选办理方式](条文补录3101.lean#L54) · [第 33 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 34 条 · 派员职责核对](条文补录2801.lean#L26) · [第 35 条 · 阶段义务](条文补录501.lean#L28) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 数量下限](条文补录101.lean#L26) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 39 条 · 报告报送要求](条文补录2401.lean#L24) · [第 40 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [41](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L59) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 44 条 · 过半数](条文补录101.lean#L38) · [第 45 条 · 期限余量](数值规则.lean#L11) · [46](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L71) · [第 47 条 · 日数余量](条文补录001.lean#L14) · [第 48 条 · 日数余量](条文补录001.lean#L28) · [第 49 条 · 义务](行为规范001.lean#L20) · [第 50 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 51 条 · 登记备案要求](条文补录2401.lean#L37) · [第 52 条 · 分句条件义务](条文补录601.lean#L27) · [第 53 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 54 条 · 主体许可行为](条文补录901.lean#L25) · [55](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L85) · [第 56 条 · 阶段义务](条文补录501.lean#L41) · [57](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L100) · [第 58 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 59 条 · 义务](行为规范001.lean#L24) · [第 60 条 · 义务](行为规范001.lean#L28) · [第 61 条 · 义务](行为规范001.lean#L32) · [62](楚雄彝族自治州人民代表大会及其常务委员会立法条例.lean#L112) |
| [楚雄彝族自治州元谋人遗址保护条例](原文/楚雄彝族自治州元谋人遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107) | 21 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L12) · [第 3 条 · 并列工作原则逐项记录](条文补录14025.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L82) · [第 5 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L100) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 8 条 · 机构身份与应办事项记录](条文补录14020.lean#L118) · [第 9 条 · 工作措施与目标分列核对](条文补录14022.lean#L12) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 11 条 · 转引依据与办理记录](条文补录14017.lean#L26) · [第 12 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [13](楚雄彝族自治州元谋人遗址保护条例.lean#L11) · [第 14 条 · 主语或事项与履行记录](条文补录14009.lean#L12) · [第 15 条 · 同句分段核对义务与禁止](条文补录14021.lean#L12) · [第 16 条 · 机构身份与应办事项记录](条文补录14020.lean#L136) · [第 17 条 · 机构身份与应办事项记录](条文补录14020.lean#L154) · [第 18 条 · 处理依据转引核对](条文补录14007.lean#L29) · [第 19 条 · 刑事责任分支](条文补录14029.lean#L13) · [20](楚雄彝族自治州元谋人遗址保护条例.lean#L28) · [21](施行日期.lean#L1) |
| [楚雄彝族自治州元谋土林保护管理条例](原文/楚雄彝族自治州元谋土林保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26) | 35 | [第 1 条 · 制定目的与明列依据核对](条文补录14010.lean#L29) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L30) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L28) · [第 4 条 · 适用语境与履行义务](条文补录14031.lean#L45) · [第 5 条 · 机构身份与应办事项记录](条文补录14020.lean#L172) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L190) · [第 7 条 · 适用语境与履行义务](条文补录14031.lean#L62) · [第 8 条 · 列举前两项归类核对](条文补录14014.lean#L11) · [第 9 条 · 转引依据与办理记录](条文补录14801.lean#L10) · [第 10 条 · 列举事项的分项归属](条文补录14011.lean#L63) · [第 11 条 · 两项政策用词核对](条文补录14024.lean#L10) · [第 12 条 · 适用语境与履行义务](条文补录14031.lean#L79) · [第 13 条 · 适用语境与履行义务](条文补录14031.lean#L96) · [第 14 条 · 适用语境与履行义务](条文补录14031.lean#L113) · [第 15 条 · 机构身份与应办事项记录](条文补录14020.lean#L208) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 17 条 · 适用语境与选择办理](条文补录14031.lean#L130) · [第 18 条 · 同句分段核对义务与义务](条文补录14021.lean#L30) · [第 19 条 · 完整前件与应办分支](条文补录14006.lean#L11) · [第 20 条 · 按项核对办理要求](条文补录14015.lean#L12) · [21](楚雄彝族自治州元谋土林保护管理条例.lean#L11) · [第 22 条 · 机构身份与应办事项记录](条文补录14020.lean#L226) · [第 23 条 · 适用语境与选择办理](条文补录14031.lean#L147) · [第 24 条 · 机构身份与应办事项记录](条文补录14020.lean#L244) · [25](楚雄彝族自治州元谋土林保护管理条例.lean#L41) · [第 26 条 · 逐项要求的履行记录](条文补录14011.lean#L80) · [第 27 条 · 并列主体的行为义务](条文补录14027.lean#L11) · [第 28 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 29 条 · 处分对象及认定核对](条文补录14007.lean#L47) · [第 30 条 · 刑事责任分支](条文补录14029.lean#L26) · [第 31 条 · 责令事项及前提核对](条文补录14007.lean#L65) · [第 32 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 33 条 · 责令事项及前提核对](条文补录14007.lean#L83) · [第 34 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 35 条 · 何时开始施行](条文补录14201.lean#L28) |
| [楚雄彝族自治州城乡特色风貌建设条例](原文/楚雄彝族自治州城乡特色风貌建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14030.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L48) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 5 条 · 适用语境与履行义务](条文补录14031.lean#L164) · [第 6 条 · 指定主体实际经办的核对](条文补录14018.lean#L10) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 8 条 · 指定主体实际经办的核对](条文补录14018.lean#L27) · [第 9 条 · 指定主体实际经办的核对](条文补录14018.lean#L44) · [10](楚雄彝族自治州城乡特色风貌建设条例.lean#L11) · [第 11 条 · 完整前件与禁止分支](条文补录14006.lean#L28) · [第 12 条 · 完整前件与应办分支](条文补录14006.lean#L45) · [第 13 条 · 机构身份与应办事项记录](条文补录14020.lean#L262) · [第 14 条 · 机构身份与应办事项记录](条文补录14020.lean#L280) · [第 15 条 · 工作措施与目标分列核对](条文补录14022.lean#L31) · [第 16 条 · 规划方案核对](条文补录14032.lean#L13) · [第 17 条 · 逐项要求的履行记录](条文补录14011.lean#L97) · [第 18 条 · 按项核对办理要求](条文补录14015.lean#L29) · [19](楚雄彝族自治州城乡特色风貌建设条例.lean#L28) · [第 20 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 22 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 23 条 · 列举情形择一核对](条文补录14003.lean#L11) · [第 24 条 · 后续条件和初始情形分开核对](条文补录14005.lean#L12) · [第 25 条 · 责令事项及前提核对](条文补录14007.lean#L101) · [第 26 条 · 责令事项及前提核对](条文补录14007.lean#L119) · [第 27 条 · 责令事项及前提核对](条文补录14007.lean#L137) · [第 28 条 · 责令事项及前提核对](条文补录14007.lean#L155) · [第 29 条 · 责令事项及前提核对](条文补录14007.lean#L173) · [第 30 条 · 追责前提及认定核对](条文补录14007.lean#L191) · [第 31 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L66) · [第 32 条 · 何时开始施行](条文补录14201.lean#L42) |
| [楚雄彝族自治州城乡规划建设管理条例](原文/楚雄彝族自治州城乡规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da) | 61 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L65) · [第 2 条 · 适用语境与履行义务](条文补录14031.lean#L181) · [第 3 条 · 适用语境与履行义务](条文补录14031.lean#L198) · [第 4 条 · 指定主体实际经办的核对](条文补录14018.lean#L61) · [第 5 条 · 机构身份与应办事项记录](条文补录14020.lean#L298) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L316) · [第 7 条 · 逐项要求的履行记录](条文补录14011.lean#L114) · [第 8 条 · 适用语境与履行义务](条文补录14031.lean#L215) · [第 9 条 · 适用语境与履行义务](条文补录14031.lean#L232) · [第 10 条 · 指定事件之后的办理记录](条文补录14012.lean#L10) · [第 11 条 · 适用语境与履行义务](条文补录14031.lean#L249) · [第 12 条 · 机构身份与应办事项记录](条文补录14020.lean#L334) · [第 13 条 · 适用语境与履行义务](条文补录14031.lean#L266) · [第 14 条 · 指定主体实际经办的核对](条文补录14018.lean#L78) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [16](楚雄彝族自治州城乡规划建设管理条例.lean#L72) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 18 条 · 机构身份与应办事项记录](条文补录14020.lean#L352) · [第 19 条 · 机构身份与应办事项记录](条文补录14020.lean#L370) · [第 20 条 · 机构身份与职责记录](条文补录14020.lean#L388) · [第 21 条 · 适用语境与禁止行为](条文补录14031.lean#L283) · [第 22 条 · 正向行为及其限定核对](条文补录14802.lean#L12) · [第 23 条 · 机构身份与应办事项记录](条文补录14020.lean#L406) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 25 条 · 机构身份与禁止事项记录](条文补录14020.lean#L424) · [第 26 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L97) · [第 27 条 · 禁止行为与对象同案核对](条文补录14028.lean#L12) · [28](楚雄彝族自治州城乡规划建设管理条例.lean#L11) · [第 29 条 · 逐项要求的履行记录](条文补录14011.lean#L131) · [第 30 条 · 指定事件之后的办理记录](条文补录14012.lean#L26) · [第 31 条 · 列举禁令的行为命中](条文补录14011.lean#L148) · [第 32 条 · 同句分段核对义务与禁止](条文补录14021.lean#L48) · [第 33 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 34 条 · 机构身份与应办事项记录](条文补录14020.lean#L442) · [第 35 条 · 适用语境与履行义务](条文补录14031.lean#L300) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [37](楚雄彝族自治州城乡规划建设管理条例.lean#L35) · [第 38 条 · 机构身份与应办事项记录](条文补录14020.lean#L460) · [第 39 条 · 列举禁令的行为命中](条文补录14011.lean#L165) · [第 40 条 · 列举前两项禁止核对](条文补录14014.lean#L28) · [第 41 条 · 机构身份与应办事项记录](条文补录14020.lean#L478) · [第 42 条 · 机构身份与应办事项记录](条文补录14020.lean#L496) · [第 43 条 · 机构身份与应办事项记录](条文补录14020.lean#L514) · [第 44 条 · 机构身份与应办事项记录](条文补录14020.lean#L532) · [第 45 条 · 列举情形择一核对](条文补录14003.lean#L25) · [第 46 条 · 列举事项的分项归属](条文补录14011.lean#L182) · [第 47 条 · 同句分段核对义务与义务](条文补录14021.lean#L66) · [第 48 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 49 条 · 后续条件和初始情形分开核对](条文补录14005.lean#L30) · [第 50 条 · 备选经办方的同案记录](条文补录14001.lean#L12) · [第 51 条 · 处理依据转引核对](条文补录14007.lean#L209) · [第 52 条 · 并列分句核对禁止与禁止](条文补录16501.lean#L12) · [第 53 条 · 同句分段核对义务与义务](条文补录14021.lean#L84) · [第 54 条 · 责令事项及前提核对](条文补录14007.lean#L227) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 56 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L114) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 58 条 · 责令事项及前提核对](条文补录14007.lean#L245) · [第 59 条 · 责令事项及前提核对](条文补录14007.lean#L263) · [第 60 条 · 机构身份与可选事项记录](条文补录14020.lean#L550) · [第 61 条 · 何时开始施行](条文补录27401.lean#L14) |
| [楚雄彝族自治州文明行为促进条例](原文/楚雄彝族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14030.lean#L41) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L84) · [第 4 条 · 适用语境与履行义务](条文补录14031.lean#L317) · [第 5 条 · 机构身份与职责记录](条文补录14020.lean#L568) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L586) · [第 7 条 · 机构身份与应办事项记录](条文补录14020.lean#L604) · [第 8 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 9 条 · 逐年活动月份核对](条文补录14004.lean#L11) · [第 10 条 · 适用语境与履行义务](条文补录14031.lean#L334) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 12 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 13 条 · 首项核对政策支持](条文补录17501.lean#L33) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 15 条 · 列举事项的分项归属](条文补录14011.lean#L199) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 18 条 · 列举事项的分项归属](条文补录14011.lean#L216) · [第 19 条 · 列举事项的分项归属](条文补录14011.lean#L233) · [第 20 条 · 首项核对政策支持](条文补录17501.lean#L54) · [21](楚雄彝族自治州文明行为促进条例.lean#L11) · [第 22 条 · 指定主体实际经办的核对](条文补录14018.lean#L95) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 24 条 · 机构身份与应办事项记录](条文补录14020.lean#L622) · [第 25 条 · 机构身份与应办事项记录](条文补录14020.lean#L640) · [第 26 条 · 指定主体实际经办的核对](条文补录14018.lean#L112) · [第 27 条 · 机构身份与应办事项记录](条文补录14020.lean#L658) · [第 28 条 · 机构身份与可选事项记录](条文补录14020.lean#L676) · [29](楚雄彝族自治州文明行为促进条例.lean#L37) · [第 30 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 31 条 · 社会公开](条文补录14026.lean#L13) · [第 32 条 · 处理依据转引核对](条文补录14007.lean#L281) · [第 33 条 · 刑事责任分支](条文补录14029.lean#L39) · [第 34 条 · 处分对象及认定核对](条文补录14007.lean#L299) · [第 35 条 · 何时开始施行](条文补录14201.lean#L56) |
| [楚雄彝族自治州河湖岸线保护管理条例](原文/楚雄彝族自治州河湖岸线保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L101) · [2](楚雄彝族自治州河湖岸线保护管理条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L694) · [第 5 条 · 指定主体实际经办的核对](条文补录14018.lean#L129) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L712) · [第 7 条 · 机构身份与应办事项记录](条文补录14020.lean#L730) · [第 8 条 · 指定事件之前的办理记录](条文补录14012.lean#L42) · [第 9 条 · 逐项要求的履行记录](条文补录14011.lean#L250) · [10](楚雄彝族自治州河湖岸线保护管理条例.lean#L37) · [第 11 条 · 主语或事项与履行记录](条文补录14009.lean#L30) · [第 12 条 · 按项核对办理规定](条文补录14015.lean#L46) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 17 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L130) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 20 条 · 按项核对明列禁止](条文补录14015.lean#L63) · [第 21 条 · 按项核对明列禁止](条文补录14015.lean#L80) · [第 22 条 · 列举禁令的行为命中](条文补录14011.lean#L267) · [第 23 条 · 条件与行为同案核对](条文补录14019.lean#L11) · [第 24 条 · 政策表述与事项](条文补录14023.lean#L13) · [第 25 条 · 主语或事项与履行记录](条文补录14009.lean#L48) · [第 26 条 · 机构身份与职责记录](条文补录14020.lean#L748) · [第 27 条 · 机构身份与应办事项记录](条文补录14020.lean#L766) · [第 28 条 · 机构身份与应办事项记录](条文补录14020.lean#L784) · [第 29 条 · 机构身份与应办事项记录](条文补录14020.lean#L802) · [第 30 条 · 机构身份与应办事项记录](条文补录14020.lean#L820) · [第 31 条 · 处分对象与直接责任核对](条文补录14008.lean#L11) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 33 条 · 责令事项及前提核对](条文补录14007.lean#L317) · [第 34 条 · 责令事项及前提核对](条文补录14007.lean#L335) · [第 35 条 · 处理依据转引核对](条文补录14007.lean#L353) · [第 36 条 · 指定主体实际经办的核对](条文补录14018.lean#L146) · [第 37 条 · 何时开始施行](条文补录14201.lean#L70) |
