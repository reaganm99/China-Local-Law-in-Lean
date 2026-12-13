# 文山壮族苗族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **6 件**。其中 6 件合计 **221 条**，0 件条数待核。已开始 6 件，含 163 条规则和 4 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [文山壮族苗族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8)

索引公布日 2023-12-04，施行日 2024-01-01。

> 第九条　村（居）民委员会、村（居）民小组可以通过村规民约（居民公约）约定乡村清洁内容，制定乡村清洁管理制度，鼓励通过“一事一议”等方式，确定保洁方式、保洁人员聘用、清洁费用收支等事项。
> 村（居）民委员会、村（居）民小组收取的清洁费应专款专用，定期公布清洁费收支使用情况，接受群众监督。

[第 9 条 · 村（居）民委员会和村（居）民小组已收取的清洁费 · 查看 Lean 形式化](文山壮族苗族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民委员会和村（居）民小组已收取的清洁费。已收取的清洁费需专款专用，定期公布收支使用情况，并接受群众监督。 -/
def cleaningFeeCompliant (dedicatedUse periodicDisclosure publicOversight : Bool) : Bool :=
  dedicatedUse && periodicDisclosure && publicOversight

theorem dedicatedSpendingCannotReplaceDisclosure (publicOversight : Bool) :
    cleaningFeeCompliant true false publicOversight = false := by
  cases publicOversight <;> decide

example : cleaningFeeCompliant true true true = true := by decide
example : cleaningFeeCompliant true true false = false := by decide
```

</details>

> 第十三条　鼓励村（居）民委员会、村（居）民小组委托市场主体承接垃圾的清扫、收集、转运和处理工作。
> 从事收集、贮存、运输、利用、处理垃圾和废弃物的单位、个人应当采取符合技术规范的措施，防止发生扬散、流失、渗漏等造成二次污染。

[第 13 条 · 垃圾和废弃物作业中的二次污染防止 · 查看 Lean 形式化](文山壮族苗族自治州乡村清洁条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾和废弃物作业中的二次污染防止。从事收集、贮存、运输、利用或处理的单位、个人，应当采取符合技术规范的措施。本模型检查条文列举的扬散、流失及渗漏三项。 -/
inductive WasteOperation where
  | collect | store | transport | utilize | treat | other
  deriving DecidableEq

def wasteControlsCompliant (operation : WasteOperation)
    (technicalConformity preventsDispersion preventsLoss preventsLeakage : Bool) : Bool :=
  match operation with
  | .other => true
  | _ => technicalConformity && preventsDispersion && preventsLoss && preventsLeakage

theorem transportControlsRequireTechnicalConformity
    (dispersion loss leakage : Bool) :
    wasteControlsCompliant .transport false dispersion loss leakage = false := by
  cases dispersion <;> cases loss <;> cases leakage <;> decide

example : wasteControlsCompliant .store true true true true = true := by decide
example : wasteControlsCompliant .treat true true true false = false := by decide
```

</details>

### [文山壮族苗族自治州养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b)

索引公布日 2025-03-27，施行日 2025-06-01。

> 第二十四条　设立养老服务机构，应当依法办理相关登记手续，方可开展服务活动。
> （一）设立非营利性养老服务机构，经批准设置为事业单位的，应当依法向事业单位登记管理机关办理登记手续；符合社会服务机构登记条件的，应当依法向民政部门办理登记手续。
> （二）设立营利性养老服务机构，应当依法向市场监管部门办理登记手续。
> 养老服务机构应当在收住老年人后10个工作日以内按照规定向民政部门办理备案；备案信息发生变化的，应当及时办理变更手续。

[第 24 条 · 登记与收住后的备案期限 · 查看 Lean 形式化](文山壮族苗族自治州养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记与收住后的备案期限。设立养老服务机构须先依法办理相关登记才可开展服务，收住老年人后十个工作日内须按规定向民政部门备案。 -/
def admissionAdministration (registeredBeforeService : Bool) (filingDelay : Option Nat) : Prop :=
  registeredBeforeService = true ∧
    match filingDelay with
    | some workdays => workdays ≤ 10
    | none => False

theorem late_filing_violates_admission_rule {registered : Bool} {workdays : Nat}
    (h : 10 < workdays) : ¬ admissionAdministration registered (some workdays) := by
  intro valid
  exact (Nat.not_lt_of_ge valid.2) h

example : admissionAdministration true (some 10) := by
  unfold admissionAdministration
  decide

example : ¬ admissionAdministration true (some 11) := by
  unfold admissionAdministration
  decide

example : ¬ admissionAdministration false (some 1) := by
  unfold admissionAdministration
  decide
```

</details>

> 第二十五条　政府投资兴办的养老服务机构和公建民营养老服务机构在满足特困老年人集中供养需求的前提下，剩余床位可以向社会开放，优先为经济困难失能、计划生育特殊家庭老年人提供无偿或者低收费托养服务，收益用于支持机构内兜底保障对象养老服务及自身发展需要。
> 支持民办养老服务机构接收城乡特困老年人以及政府承担照料责任的其他老年人。

[第 25 条 · 公办及公建民营机构剩余床位开放 · 查看 Lean 形式化](文山壮族苗族自治州养老服务促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公办及公建民营机构剩余床位开放。政府投资兴办和公建民营机构在满足特困老年人集中供养需求后，才可以向社会开放剩余床位。 -/
inductive FacilityKind where
  | governmentFunded | publiclyBuiltPrivatelyRun | other
  deriving DecidableEq

def remainingBedsMayOpen (kind : FacilityKind) (supportNeedsMet : Bool) (remainingBeds : Nat) : Prop :=
  (kind = .governmentFunded ∨ kind = .publiclyBuiltPrivatelyRun) ∧
    supportNeedsMet = true ∧ 0 < remainingBeds

theorem publicOpening_requires_supply_and_capacity {kind : FacilityKind}
    {supportNeedsMet : Bool} {remainingBeds : Nat}
    (h : remainingBedsMayOpen kind supportNeedsMet remainingBeds) :
    supportNeedsMet = true ∧ 0 < remainingBeds := h.2

example : remainingBedsMayOpen .publiclyBuiltPrivatelyRun true 1 := by
  unfold remainingBedsMayOpen
  decide

example : ¬ remainingBedsMayOpen .governmentFunded false 5 := by
  unfold remainingBedsMayOpen
  decide

example : ¬ remainingBedsMayOpen .governmentFunded true 0 := by
  unfold remainingBedsMayOpen
  decide
```

</details>

### [文山壮族苗族自治州城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97)

索引公布日 2025-11-28，施行日 2026-01-01。

> 第十一条　养犬人的姓名或者名称、联系方式、犬只饲养地等信息变更的，养犬人应当自信息变更之日起15日内向所在地的养犬登记部门或者养犬电子信息管理系统申请办理变更登记手续。

[第 11 条 · 第十一条 · 查看 Lean 形式化](文山壮族苗族自治州城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条。姓名或名称、联系方式、犬只饲养地等登记信息变更，自变更之日起十五日内通过条文指定渠道申请变更登记。 -/
def dogRegistrationUpdateSatisfied
    (informationChanged localRegistrationOffice electronicSystem : Bool) (elapsedDays : Nat) : Prop :=
  informationChanged = true →
    elapsedDays ≤ 15 ∧ (localRegistrationOffice = true ∨ electronicSystem = true)

theorem changed_information_requires_timely_application
    (localRegistrationOffice electronicSystem : Bool) (elapsedDays : Nat)
    (h : dogRegistrationUpdateSatisfied true localRegistrationOffice electronicSystem elapsedDays) :
    elapsedDays ≤ 15 ∧ (localRegistrationOffice = true ∨ electronicSystem = true) :=
  h rfl

example : dogRegistrationUpdateSatisfied true false true 15 := by
  unfold dogRegistrationUpdateSatisfied
  decide
example : ¬ dogRegistrationUpdateSatisfied true true false 16 := by
  unfold dogRegistrationUpdateSatisfied
  decide
example : ¬ dogRegistrationUpdateSatisfied true false false 15 := by
  unfold dogRegistrationUpdateSatisfied
  decide
```

</details>

> 第十二条　有下列情形之一的，养犬人应当在15日内向原登记机关申请办理变更或者注销登记，登记部门发现超过时限未办理变更或者注销登记的，注销其养犬登记证：
> （一）转让、迁出犬只的；
> （二）将犬只送交犬只收容留检场所不再饲养的；
> （三）犬只死亡、失踪或者被依法没收的；
> （四）法律、法规规定的其他情形。

[第 12 条 · 第十二条 · 查看 Lean 形式化](文山壮族苗族自治州城市养犬管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条。发生列明情形后十五日内向原登记机关申请变更或者注销登记。登记部门发现逾期未办理的，注销登记证。 -/
def dogRegistrationDispositionApplicationSatisfied
    (specifiedEvent originalAuthority changeRequested cancellationRequested : Bool) (elapsedDays : Nat) : Prop :=
  specifiedEvent = true →
    elapsedDays ≤ 15 ∧ originalAuthority = true ∧
      (changeRequested = true ∨ cancellationRequested = true)

def dogRegistrationCertificateCancellationRequired
    (specifiedEvent departmentDiscovered dispositionCompleted : Bool) (elapsedDays : Nat) : Prop :=
  specifiedEvent = true ∧ departmentDiscovered = true ∧ 15 < elapsedDays ∧
    dispositionCompleted = false

theorem registration_certificate_cancellation_after_overdue_discovery (elapsedDays : Nat) :
    dogRegistrationCertificateCancellationRequired true true false elapsedDays ↔
      15 < elapsedDays := by
  simp [dogRegistrationCertificateCancellationRequired]

example : dogRegistrationDispositionApplicationSatisfied true true false true 15 := by
  unfold dogRegistrationDispositionApplicationSatisfied
  decide
example : dogRegistrationCertificateCancellationRequired true true false 16 := by
  unfold dogRegistrationCertificateCancellationRequired
  decide
example : ¬ dogRegistrationCertificateCancellationRequired true false false 16 := by
  unfold dogRegistrationCertificateCancellationRequired
  decide
```

</details>

> 第三十条　本条例自2026年1月1日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [文山壮族苗族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647)

索引公布日 2022-11-30，施行日 2023-01-01。

> 第二十一条　国家机关、企事业单位以及其他社会组织应当将文明行为规范纳入本单位入职培训、岗位培训内容。
> 各窗口服务行业、单位应当将文明行为规范纳入职业规范要求和岗位培训内容，教育和督促工作人员做到言行文明、服务规范，发挥窗口的文明示范作用。
> 学校和其他教育机构应当将文明行为规范纳入教育内容，开展形式多样的文明教育实践活动，促进文明行为习惯的养成，提高教职工和学生文明素养。

[第 21 条 · 第一、二款所列培训和职业规范要求可同时适用 · 查看 Lean 形式化](文山壮族苗族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款所列培训和职业规范要求可同时适用。适用第一款的单位须在入职与岗位培训纳入文明行为规范，窗口服务单位还须符合第二款的职业规范和岗位培训要求。 -/
def civilTrainingCompliant (generalUnit windowService induction post professional : Bool) : Prop :=
  (generalUnit = true → induction = true ∧ post = true) ∧
    (windowService = true → professional = true ∧ post = true)

theorem dualScopeTrainingRequiresInduction (induction : Bool)
    (h : civilTrainingCompliant true true induction true true) : induction = true :=
  (h.1 rfl).1

example : civilTrainingCompliant true true true true true := by
  unfold civilTrainingCompliant
  decide

example : ¬ civilTrainingCompliant true true true true false := by
  unfold civilTrainingCompliant
  decide
```

</details>

> 第二十八条　交通运输、环境卫生、物业等服务行业对服务区域内的不文明行为，可以予以劝阻、制止；劝阻或者制止无效的，可以及时报告有关行政执法部门。

[第 28 条 · 服务行业依本条报告的条件 · 查看 Lean 形式化](文山壮族苗族自治州文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务行业依本条报告的条件。服务区域内的不文明行为，经劝阻或制止无效，可以及时报告有关行政执法部门。 -/
def serviceIndustryMayReport (withinServiceArea uncivilBehavior persuasionFailed
    interventionFailed : Bool) : Prop :=
  withinServiceArea = true ∧ uncivilBehavior = true ∧
    (persuasionFailed = true ∨ interventionFailed = true)

theorem failedPersuasionAllowsReport (interventionFailed : Bool) :
    serviceIndustryMayReport true true true interventionFailed :=
  ⟨rfl, rfl, Or.inl rfl⟩

example : serviceIndustryMayReport true true false true := by
  unfold serviceIndustryMayReport
  decide

example : ¬ serviceIndustryMayReport false true true true := by
  unfold serviceIndustryMayReport
  decide
```

</details>

### [文山壮族苗族自治州河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第十五条　修建拦河闸坝等工程取用水的，应当同步设计建设生态流量下泄设施，安装监测设备，按照有关规定要求保证下泄生态流量。
> 已建成的取用水工程，未建生态下泄流量设施或者生态下泄流量设施不符合要求的，应当限期修建或者改造。

[第 15 条 · 已建成取用水工程的生态下泄流量设施 · 查看 Lean 形式化](文山壮族苗族自治州河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建成取用水工程的生态下泄流量设施。缺少设施或者设施不符合要求的，须限期修建或改造。 -/
def ecologicalReleaseRetrofitRequired (facilityExists meetsRequirements : Bool) : Bool :=
  !facilityExists || !meetsRequirements

theorem compliant_facility_needs_no_retrofit (existsFlag meetsRequirements : Bool)
    (h : existsFlag = true ∧ meetsRequirements = true) :
    ecologicalReleaseRetrofitRequired existsFlag meetsRequirements = false := by
  simp [ecologicalReleaseRetrofitRequired, h.1, h.2]

example : ecologicalReleaseRetrofitRequired true false = true := by decide
example : ecologicalReleaseRetrofitRequired true true = false := by decide
```

</details>

> 第二十八条　在自治州内各级行政分区的边界河和跨界河上开展河道整治和修建引水、排水、阻水、蓄水工程，需经双方或多方协商同意后，报共同的上一级水行政主管部门批准实施。
> 未经协商同意和未报经共同的上一级水行政主管部门批准的，不得单方修建。

[第 28 条 · 自治州内各级行政分区的边界河、跨界河整治及指定工程 · 查看 Lean 形式化](文山壮族苗族自治州河道管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州内各级行政分区的边界河、跨界河整治及指定工程。有关各方协商同意后，须报共同上一级水行政主管部门批准。 -/
def boundaryRiverProcedureSatisfied (partiesAgreed commonSuperiorApproved : Bool) : Bool :=
  partiesAgreed && commonSuperiorApproved

theorem boundary_river_needs_agreement_and_approval (agreed approved : Bool)
    (h : boundaryRiverProcedureSatisfied agreed approved = true) :
    agreed = true ∧ approved = true := by
  simpa [boundaryRiverProcedureSatisfied] using h

example : boundaryRiverProcedureSatisfied true true = true := by decide
example : boundaryRiverProcedureSatisfied true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [文山壮族苗族自治州乡村清洁条例](原文/文山壮族苗族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14003.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L10) · [第 5 条 · 机构身份与应办事项记录](条文补录14020.lean#L28) · [第 6 条 · 适用语境与履行义务](条文补录14028.lean#L11) · [第 7 条 · 机构身份与职责记录](条文补录14020.lean#L46) · [第 8 条 · 列举前两项归类核对](条文补录14014.lean#L11) · [9](文山壮族苗族自治州乡村清洁条例.lean#L11) · [第 10 条 · 明示办理依据和办理记录](条文补录14005.lean#L12) · [第 11 条 · 明示办理依据和办理记录](条文补录14005.lean#L29) · [第 12 条 · 指定主体实际经办的核对](条文补录14019.lean#L10) · [13](文山壮族苗族自治州乡村清洁条例.lean#L27) · [第 18 条 · 机构身份与应办事项记录](条文补录14020.lean#L64) · [第 19 条 · 处理依据转引核对](条文补录14009.lean#L11) · [第 21 条 · 施行日](条文补录14201.lean#L14) |
| [文山壮族苗族自治州养老服务促进条例](原文/文山壮族苗族自治州养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14028.lean#L28) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L82) · [第 5 条 · 指定主体实际经办的核对](条文补录14019.lean#L27) · [第 6 条 · 工作措施与目标分列核对](条文补录14022.lean#L12) · [第 7 条 · 机构身份与应办事项记录](条文补录14020.lean#L100) · [第 8 条 · 适用语境与履行义务](条文补录14028.lean#L45) · [第 9 条 · 机构身份与应办事项记录](条文补录14020.lean#L118) · [第 10 条 · 机构身份与应办事项记录](条文补录14020.lean#L136) · [第 11 条 · 适用语境与履行义务](条文补录14028.lean#L62) · [第 12 条 · 指定事件之后的办理记录](条文补录14013.lean#L10) · [第 13 条 · 转引依据与办理记录](条文补录14017.lean#L10) · [第 14 条 · 机构身份与应办事项记录](条文补录14020.lean#L154) · [第 15 条 · 机构身份与应办事项记录](条文补录14020.lean#L172) · [第 16 条 · 同句分段核对禁止与禁止](条文补录14021.lean#L12) · [第 17 条 · 机构身份与应办事项记录](条文补录14020.lean#L190) · [第 18 条 · 机构身份与应办事项记录](条文补录14020.lean#L208) · [第 19 条 · 同句分段核对义务与义务](条文补录14021.lean#L30) · [第 20 条 · 机构身份与应办事项记录](条文补录14020.lean#L226) · [第 22 条 · 工作措施与目标分列核对](条文补录14022.lean#L31) · [第 23 条 · 按项核对政策支持](条文补录14015.lean#L12) · [24](文山壮族苗族自治州养老服务促进条例.lean#L11) · [25](文山壮族苗族自治州养老服务促进条例.lean#L42) · [第 26 条 · 机构身份与应办事项记录](条文补录14020.lean#L244) · [第 28 条 · 列举禁令的行为命中](条文补录14012.lean#L12) · [第 29 条 · 机构身份与应办事项记录](条文补录14020.lean#L262) · [第 30 条 · 适用语境与履行义务](条文补录14028.lean#L79) · [第 35 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 36 条 · 机构身份与应办事项记录](条文补录14020.lean#L280) · [第 37 条 · 机构身份与应办事项记录](条文补录14020.lean#L298) · [第 38 条 · 机构身份与应办事项记录](条文补录14020.lean#L316) · [第 40 条 · 工作措施与目标分列核对](条文补录14022.lean#L50) · [第 41 条 · 机构身份与应办事项记录](条文补录14020.lean#L334) · [第 42 条 · 机构身份与应办事项记录](条文补录14020.lean#L352) · [第 43 条 · 机构身份与应办事项记录](条文补录14020.lean#L370) · [第 44 条 · 处分对象及认定核对](条文补录14009.lean#L29) · [第 45 条 · 刑事责任分支](条文补录14026.lean#L13) · [第 46 条 · 处理依据转引核对](条文补录14009.lean#L47) · [第 47 条 · 施行日](条文补录14201.lean#L28) |
| [文山壮族苗族自治州城市养犬管理条例](原文/文山壮族苗族自治州城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97) | 30 | [第 3 条 · 适用语境与履行义务](条文补录14028.lean#L96) · [第 5 条 · 机构身份与应办事项记录](条文补录14020.lean#L388) · [第 6 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 7 条 · 同句分段核对义务与义务](条文补录14021.lean#L48) · [第 8 条 · 机构身份与应办事项记录](条文补录14020.lean#L406) · [第 10 条 · 两处明示条件及对应事项核对](条文补录14007.lean#L12) · [11](文山壮族苗族自治州城市养犬管理条例.lean#L11) · [12](文山壮族苗族自治州城市养犬管理条例.lean#L37) · [第 13 条 · 完整前件与应办分支](条文补录14008.lean#L11) · [第 15 条 · 逐项要求的履行记录](条文补录14012.lean#L29) · [第 21 条 · 指定主体实际经办的核对](条文补录14019.lean#L44) · [第 23 条 · 明示承办与办理环节](条文补录14004.lean#L10) · [第 25 条 · 应为事项正反记录核对](条文补录14006.lean#L12) · [第 28 条 · 处分对象及认定核对](条文补录14009.lean#L65) · [第 29 条 · 处理依据转引核对](条文补录14009.lean#L83) · [30](施行日期.lean#L1) |
| [文山壮族苗族自治州文明行为促进条例](原文/文山壮族苗族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L12) · [第 5 条 · 机构身份与职责记录](条文补录14020.lean#L424) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L442) · [第 7 条 · 机构身份与应办事项记录](条文补录14020.lean#L460) · [第 8 条 · 机构身份与应办事项记录](条文补录14020.lean#L478) · [第 9 条 · 适用语境与履行义务](条文补录14028.lean#L113) · [第 14 条 · 列举事项的分项归属](条文补录14012.lean#L46) · [第 18 条 · 机构身份与应办事项记录](条文补录14020.lean#L496) · [第 19 条 · 机构身份与应办事项记录](条文补录14020.lean#L514) · [第 20 条 · 正向行为及其限定核对](条文补录14024.lean#L12) · [21](文山壮族苗族自治州文明行为促进条例.lean#L11) · [第 22 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 23 条 · 机构身份与应办事项记录](条文补录14020.lean#L532) · [第 24 条 · 正向行为及其限定核对](条文补录14024.lean#L28) · [第 25 条 · 适用语境与履行义务](条文补录14028.lean#L130) · [第 26 条 · 机构身份与应办事项记录](条文补录14020.lean#L550) · [第 27 条 · 机构身份与可选事项记录](条文补录14020.lean#L568) · [28](文山壮族苗族自治州文明行为促进条例.lean#L34) · [第 29 条 · 社会公开](条文补录14023.lean#L13) · [第 30 条 · 处理依据转引核对](条文补录14009.lean#L101) · [第 31 条 · 刑事责任分支](条文补录14026.lean#L26) · [第 32 条 · 处分对象及认定核对](条文补录14009.lean#L119) · [第 33 条 · 施行日](条文补录14201.lean#L42) |
| [文山壮族苗族自治州河道管理条例](原文/文山壮族苗族自治州河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L65) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L30) · [第 3 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 4 条 · 指定主体实际经办的核对](条文补录14019.lean#L61) · [第 5 条 · 主语或事项与履行记录](条文补录14010.lean#L12) · [第 6 条 · 列举前两项归类核对](条文补录14014.lean#L28) · [第 8 条 · 适用语境与履行义务](条文补录14028.lean#L147) · [第 9 条 · 适用语境与履行义务](条文补录14028.lean#L164) · [第 10 条 · 指定主体实际经办的核对](条文补录14019.lean#L78) · [第 11 条 · 同句分段核对义务与义务](条文补录14021.lean#L66) · [第 12 条 · 适用语境与禁止行为](条文补录14028.lean#L181) · [第 14 条 · 制度运行与推行核对](条文补录14018.lean#L11) · [15](文山壮族苗族自治州河道管理条例.lean#L11) · [第 18 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 19 条 · 完整前件与应办分支](条文补录14008.lean#L28) · [第 20 条 · 指定主体实际经办的核对](条文补录14019.lean#L95) · [第 22 条 · 适用语境与履行义务](条文补录14028.lean#L198) · [第 23 条 · 适用语境与履行义务](条文补录14028.lean#L215) · [第 24 条 · 完整前件与应办分支](条文补录14008.lean#L45) · [第 25 条 · 两处明示条件及对应事项核对](条文补录14007.lean#L30) · [第 27 条 · 适用语境与履行义务](条文补录14028.lean#L232) · [28](文山壮族苗族自治州河道管理条例.lean#L28) · [第 29 条 · 刑事责任分支](条文补录14026.lean#L39) · [第 33 条 · 责令事项核对](条文补录14025.lean#L12) |
| [文山壮族苗族自治州人民代表大会及其常务委员会立法条例](原文/文山壮族苗族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L13) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 可选行为记录](条文补录9901.lean#L12) · [第 29 条 · 可选办理方式](条文补录3101.lean#L54) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 33 条 · 阶段义务](条文补录501.lean#L28) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 过半数](条文补录101.lean#L26) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 38 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 41 条 · 期限余量](数值规则.lean#L11) · [第 43 条 · 日数余量](条文补录001.lean#L14) · [第 44 条 · 日数余量](条文补录001.lean#L28) · [第 46 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 47 条 · 条件义务](条文补录401.lean#L28) · [第 48 条 · 数量下限](条文补录101.lean#L39) · [第 49 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 51 条 · 主体许可行为](条文补录901.lean#L25) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 54 条 · 义务](行为规范001.lean#L16) · [第 55 条 · 义务](行为规范001.lean#L20) |
