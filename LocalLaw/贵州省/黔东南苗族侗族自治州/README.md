# 黔东南苗族侗族自治州地方性法规

[返回贵州省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 5 件**　共归档 5 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 224 / 224 个可计条号，其中 219 条涉及具体规则，另有 5 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

### [黔东南苗族侗族自治州㵲阳河流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第九条　州、流域内县级人民政府应当将㵲阳河流域管理保护纳入国民经济和社会发展计划，将㵲阳河流域管理保护经费列入同级政府财政预算。

[第 9 条 · 州及流域内县级政府 · 查看 Lean 形式化](黔东南苗族侗族自治州㵲阳河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州及流域内县级政府。管理保护同时纳入发展计划和同级财政预算 -/
def planningAndBudget (inPlan inBudget : Bool) : Bool :=
  inPlan && inBudget

theorem missingBudget (inPlan : Bool) : planningAndBudget inPlan false = false := by
  cases inPlan <;> decide

example : planningAndBudget true true = true := by decide
example : planningAndBudget true false = false := by decide
```

</details>

> 第二十四条　出让地块涉及㵲阳河管理范围的，规划行政主管部门在出具规划指标时，应当符合国土空间规划和㵲阳河流域专项规划，并将㵲阳河流域保护综合规划和专项规划的相关要求纳入项目用地规划设计条件，自然资源主管部门应当在土地使用权出让合同中明确建设要求。不符合规划条件的，不能办理用地预审和规划许可。

[第 24 条 · 涉及㵲阳河管理范围的出让地块 · 查看 Lean 形式化](黔东南苗族侗族自治州㵲阳河流域保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及㵲阳河管理范围的出让地块。不符合规划条件时不得办理用地预审和规划许可 -/
def processingBlocked (inRiverManagementArea meetsPlanningConditions : Bool) : Bool :=
  inRiverManagementArea && !meetsPlanningConditions

theorem planningFailureBlocks : processingBlocked true false = true := by decide

example : processingBlocked true true = false := by decide
example : processingBlocked true false = true := by decide
```

</details>

### [黔东南苗族侗族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第七条　农贸市场、废旧物品收购站、旅游景区、餐馆、商店、酒店等场所的管理者、经营者，负责各自范围内的清洁卫生工作。

[第 7 条 · 场所经营者管理者的属地清洁责任 · 查看 Lean 形式化](黔东南苗族侗族自治州乡村清洁条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所经营者管理者的属地清洁责任。对所列场所的管理者、经营者负责其各自范围清洁卫生 -/
def venueCleanlinessResponsibility (listedBusinessOrVenue manager operator withinOwnArea : Bool) : Bool :=
  listedBusinessOrVenue && (manager || operator) && withinOwnArea

theorem venueCleanlinessResponsibilityBoundary :
    venueCleanlinessResponsibility true true true true = true ∧ venueCleanlinessResponsibility true true true false = false := by decide

example : venueCleanlinessResponsibility true true true true = true := by decide
example : venueCleanlinessResponsibility true true true false = false := by decide
```

</details>

> 第十六条　乡村生产生活垃圾由住（用）户及时清扫、定点放置，村（居）民委员会负责收集，乡（镇）、街道办事处负责转运，县（市）人民政府负责处理。暂不具备转运条件的偏远乡村，可以因地制宜就近就地利用或者妥善处理。

[第 16 条 · 偏远乡村生产生活垃圾的就近利用与处理 · 查看 Lean 形式化](黔东南苗族侗族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 偏远乡村生产生活垃圾的就近利用与处理。偏远乡村暂不具备转运条件时，可以因地制宜就近就地利用或者妥善处理。 -/
def localException (remote transferAvailable : Bool) : Prop :=
  remote = true ∧ transferAvailable = false

theorem localException_requires_no_transfer (remote transferAvailable : Bool)
    (h : localException remote transferAvailable) : transferAvailable = false :=
  h.2

example : localException true false := by
  unfold localException
  decide
example : ¬ localException true true := by
  unfold localException
  decide
example : ¬ localException false false := by
  unfold localException
  decide
```

</details>

> 第二十四条　根据产生者付费的原则，村（居）民委员会可以根据县级以上人民政府的有关规定，通过村规民约、卫生公约、“一事一议”确定适当收取保洁和垃圾、污水处理费。
> 保洁和垃圾、污水处理费应当专门用于乡村清洁工作，每年定期公布收支使用情况，接受群众监督。

[第 24 条 · 村（居）民委员会所收保洁及垃圾、污水处理费的使用和监督 · 查看 Lean 形式化](黔东南苗族侗族自治州乡村清洁条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民委员会所收保洁及垃圾、污水处理费的使用和监督。所收费款须专用于乡村清洁，每年定期公布收支使用情况，并接受群众监督。 -/
def feeCompliance (dedicated annualDisclosure publicOversight : Bool) : Prop :=
  dedicated = true ∧ annualDisclosure = true ∧ publicOversight = true

theorem feeCompliance_requires_annual_disclosure (dedicated annualDisclosure publicOversight : Bool)
    (h : feeCompliance dedicated annualDisclosure publicOversight) : annualDisclosure = true :=
  h.2.1

example : feeCompliance true true true := by
  unfold feeCompliance
  decide
example : ¬ feeCompliance true false true := by
  unfold feeCompliance
  decide
```

</details>

### [黔东南苗族侗族自治州月亮山梯田保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十五条　梯田保护区范围内重大项目的建设应当征求月亮山梯田利害关系人和有关方面的意见，必要时组织召开听证会。

[第 15 条 · 梯田保护区内重大项目建设 · 查看 Lean 形式化](黔东南苗族侗族自治州月亮山梯田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 梯田保护区内重大项目建设。征求利害关系人与有关方面意见，必要时组织听证会 -/
def majorProjectProcedureMet (stakeholdersConsulted othersConsulted hearingNeeded hearingHeld : Bool) : Bool :=
  stakeholdersConsulted && othersConsulted && (!hearingNeeded || hearingHeld)

theorem majorProjectRequiresHearingWhenNecessary (hearingHeld : Bool) :
    majorProjectProcedureMet true true true hearingHeld = hearingHeld := rfl

example : majorProjectProcedureMet true true false false = true := rfl
example : majorProjectProcedureMet true false false false = false := rfl
example : majorProjectProcedureMet true true true false = false := rfl
```

</details>

> 第二十九条　利用梯田文化景观资源、农作物季节性景观资源、民族特色村寨和传统村落景观资源等开展经营活动的单位、个人，应当与资源提供者建立收益分享机制或者补偿机制。
> 梯田保护区范围内的经营业态应当与月亮山梯田优秀传统文化相协调。

[第 29 条 · 使用梯田等景观资源开展经营活动且位于保护区内 · 查看 Lean 形式化](黔东南苗族侗族自治州月亮山梯田保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用梯田等景观资源开展经营活动且位于保护区内。与资源提供者建立收益分享或者补偿机制，业态须与优秀传统文化协调 -/
def landscapeBusinessConditionsMet (revenueSharing compensation culturallyCompatible : Bool) : Bool :=
  (revenueSharing || compensation) && culturallyCompatible

theorem compensationSatisfiesMechanismRequirement (revenueSharing : Bool) :
    landscapeBusinessConditionsMet revenueSharing true true = true := by
  cases revenueSharing <;> rfl

example : landscapeBusinessConditionsMet true false true = true := rfl
example : landscapeBusinessConditionsMet false false true = false := rfl
example : landscapeBusinessConditionsMet true true false = false := rfl
```

</details>

### [黔东南苗族侗族自治州立法条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c)

索引公布日 2026-04-08，施行日 2026-05-01。

> 第二条　本条例适用于自治州自治条例、单行条例、地方性法规的制定、修改、废止和解释，自治州人民政府制定的规章的备案审查等活动。

[第 2 条 · 适用范围 · 查看 Lean 形式化](黔东南苗族侗族自治州立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。四种立法活动覆盖自治州三类法规，备案审查覆盖州政府制定的规章。 -/
inductive Legislation where
  | autonomyRegulation | separateRegulation | localRegulation | governmentRule
inductive Activity where
  | enact | amend | repeal | interpret | filingReview

def inScope : Legislation → Activity → Bool
  | .governmentRule, .filingReview => true
  | .governmentRule, _ => false
  | _, .filingReview => false
  | _, _ => true

theorem scopeExamples :
    inScope .localRegulation .interpret = true ∧
    inScope .governmentRule .interpret = false := by decide

example : inScope .governmentRule .filingReview = true := by decide
example : inScope .separateRegulation .filingReview = false := by decide
```

</details>

> 第十四条　法制委员会根据各代表团和有关专门委员会的审议意见，对自治条例、单行条例、地方性法规案进行统一审议，向主席团提出审议结果报告及草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。

[第 14 条 · 统一审议与会议材料 · 查看 Lean 形式化](黔东南苗族侗族自治州立法条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一审议与会议材料。法制委员会根据各代表团和有关专门委员会的意见统一审议并提交报告与修改稿，报告说明重要分歧，主席团会议审议通过后印发。 -/
structure BillReview where
  consideredDelegations : Bool
  consideredSpecialCommittees : Bool
  unifiedReview : Bool
  submittedReport : Bool
  submittedRevision : Bool
  importantDisagreement : Bool
  explainedInReport : Bool
  presidiumApproved : Bool

def mayCirculate (r : BillReview) : Bool :=
  r.consideredDelegations && r.consideredSpecialCommittees && r.unifiedReview &&
  r.submittedReport && r.submittedRevision &&
  (!r.importantDisagreement || r.explainedInReport) && r.presidiumApproved

theorem circulationRequiresApproval (r : BillReview) (h : mayCirculate r = true) :
    r.presidiumApproved = true ∧
      (r.importantDisagreement = true → r.explainedInReport = true) := by
  simp only [mayCirculate, Bool.and_eq_true] at h
  refine ⟨h.2, ?_⟩
  intro disagreement
  simpa [disagreement] using h.1.2

example : mayCirculate ⟨true, true, true, true, true, true, true, true⟩ = true := by decide
example : mayCirculate ⟨true, true, true, true, true, true, false, true⟩ = false := by decide
```

</details>

> 第三十六条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以协同制定相关法规，在本行政区域或者有关区域内实施。

[第 36 条 · 区域协同立法 · 查看 Lean 形式化](黔东南苗族侗族自治州立法条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法。州人民代表大会及其常委会可按区域协调发展需要协同制定相关法规，在本行政区域或有关区域实施。 -/
inductive ParticipatingBody where
  | congress | standingCommittee | other
inductive ImplementationArea where
  | own | related | unrelated

def cooperativeAuthority (regionalNeed : Bool) (body : ParticipatingBody)
    (area : ImplementationArea) : Bool :=
  regionalNeed && (match body with
    | .congress | .standingCommittee => true
    | .other => false) && (match area with
    | .own | .related => true
    | .unrelated => false)

theorem authorityRequiresNeed (body : ParticipatingBody) (area : ImplementationArea) :
    cooperativeAuthority false body area = false := by rfl

example : cooperativeAuthority true .standingCommittee .related = true := by decide
example : cooperativeAuthority true .congress .unrelated = false := by decide
```

</details>

> 第四十三条　自治条例、单行条例、地方性法规明确授权有关国家机关对专门事项作出实施配套规定的，应当于自治条例、单行条例、地方性法规施行之日起一年内作出，自治条例、单行条例、地方性法规对实施配套规定制定期限另有规定的，从其规定。

[第 43 条 · 配套规定制定期限 · 查看 Lean 形式化](黔东南苗族侗族自治州立法条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套规定制定期限。明确授权有关国家机关制定专门事项配套规定时，优先适用法规另定的期限，否则自施行日起一年内制定。 -/
def implementingDeadline (expressAuthorization : Bool)
    (oneYearFromCommencement : Nat) (specificDeadline : Option Nat) : Option Nat :=
  if expressAuthorization then some (specificDeadline.getD oneYearFromCommencement)
  else none

def implementingTimely (deadline : Option Nat) (issuanceDate : Nat) : Bool :=
  deadline.any (fun boundary => issuanceDate ≤ boundary)

theorem specificDeadlineControls (ordinary special : Nat) :
    implementingDeadline true ordinary (some special) = some special := rfl

example : implementingTimely (implementingDeadline true 365 none) 365 = true := by decide
example : implementingTimely (implementingDeadline true 365 (some 180)) 181 = false := by decide
```

</details>

> 第五十五条　法制委员会、有关专门委员会、法制工作机构经审查认为自治州人民政府制定的规章与同宪法、法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规和自治州人民代表大会及其常务委员会制定的自治条例、单行条例、地方性法规相抵触，或者存在合法性问题需要修改或者废止，而制定机关不予修改或者废止的，应当向主任会议提出予以撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定。

[第 55 条 · 规章备案审查与撤销程序 · 查看 Lean 形式化](黔东南苗族侗族自治州立法条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规章备案审查与撤销程序。审查发现规章抵触上位规范或存在须修改、废止的合法性问题，且制定机关不作修改或废止时，向主任会议提出撤销议案或建议，由主任会议决定提请常委会审议决定。 -/
def revocationProposalRequired (conflict legalityNeedsCorrection
    makerModifiedOrRepealed : Bool) : Bool :=
  (conflict || legalityNeedsCorrection) && !makerModifiedOrRepealed

def submitRevocationToStandingCommittee (conflict legalityNeedsCorrection
    makerModifiedOrRepealed directorsDecidedToSubmit : Bool) : Bool :=
  revocationProposalRequired conflict legalityNeedsCorrection makerModifiedOrRepealed &&
  directorsDecidedToSubmit

theorem submissionRequiresDirectors (conflict legality corrected submit : Bool)
    (h : submitRevocationToStandingCommittee conflict legality corrected submit = true) :
    submit = true := by
  cases submit <;> simp_all [submitRevocationToStandingCommittee]

example : submitRevocationToStandingCommittee false true false true = true := by decide
example : revocationProposalRequired true false true = false := by decide
```

</details>

> 第五十八条　本条例自2026年5月1日起施行。

[第 58 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [黔东南苗族侗族自治州隆里古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十二条　建设控制地带内进行新建、改建、扩建活动，以及对建（构）筑物进行修缮和外部装饰装修的，应当符合保护规划，其色调、高度、体量和建筑风格应当与核心保护区风貌相协调。

[第 12 条 · 隆里古城建设控制地带内的建设及修缮装修 · 查看 Lean 形式化](黔东南苗族侗族自治州隆里古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隆里古城建设控制地带内的建设及修缮装修。符合保护规划，并在色调、高度、体量、建筑风格方面与核心保护区协调。 -/
def meetsConstructionRequirements (plan color height volume style : Bool) : Bool :=
  plan && color && height && volume && style

theorem incompatibleHeightFails (plan color volume style : Bool) :
    meetsConstructionRequirements plan color false volume style = false := by
  simp [meetsConstructionRequirements]

example : meetsConstructionRequirements true true true true true = true := by decide
example : meetsConstructionRequirements true true true false true = false := by decide
```

</details>

> 第二十五条　隆里古城内的历史建筑，在不改变主体结构和外观风貌、不危害建筑及其附属设施安全的前提下，可以进行活化利用。
> 鼓励利用历史建筑展示非物质文化遗产、开展民俗民间文艺表演等，传承民族民间文化。

[第 25 条 · 隆里古城内历史建筑的活化利用 · 查看 Lean 形式化](黔东南苗族侗族自治州隆里古城保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 隆里古城内历史建筑的活化利用。活化利用不得改变主体结构或者外观风貌，也不得危害建筑及其附属设施安全。 -/
def meetsAdaptiveReuseConditions
    (structureUnchanged appearanceUnchanged buildingSafe facilitiesSafe : Bool) : Bool :=
  structureUnchanged && appearanceUnchanged && buildingSafe && facilitiesSafe

theorem ancillarySafetyRequired (structureUnchanged appearanceUnchanged buildingSafe : Bool) :
    meetsAdaptiveReuseConditions structureUnchanged appearanceUnchanged buildingSafe false =
      false := by
  simp [meetsAdaptiveReuseConditions]

example : meetsAdaptiveReuseConditions true true true true = true := by decide
example : meetsAdaptiveReuseConditions true false true true = false := by decide
```

</details>

> 第二十八条　每年正月元宵节所在周为隆里古城保护活动周。

[第 28 条 · 保护活动周的农历锚点 · 查看 Lean 形式化](黔东南苗族侗族自治州隆里古城保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护活动周的农历锚点。每年正月元宵节所在的周为隆里古城保护活动周 -/
def longliProtectionWeek (year week lanternFestivalYear lanternFestivalWeek : Nat) : Bool :=
  decide (year = lanternFestivalYear ∧ week = lanternFestivalWeek)

theorem longliLanternFestivalWeek (year week : Nat) :
    longliProtectionWeek year week year week = true := by simp [longliProtectionWeek]

example : longliProtectionWeek 2027 8 2027 8 = true := by decide
example : longliProtectionWeek 2027 7 2027 8 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黔东南苗族侗族自治州㵲阳河流域保护条例](原文/黔东南苗族侗族自治州㵲阳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009) | 59 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录14015.lean#L10) · [第 3 条 · 指定主体实际经办的核对](条文补录14016.lean#L10) · [第 4 条 · 适用语境与履行义务](条文补录14030.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14020.lean#L10) · [第 6 条 · 指定主体实际经办的核对](条文补录14016.lean#L27) · [第 7 条 · 指定主体实际经办的核对](条文补录14016.lean#L44) · [第 8 条 · 正向行为及其限定核对](条文补录14026.lean#L12) · [9](黔东南苗族侗族自治州㵲阳河流域保护条例.lean#L11) · [第 10 条 · 机构身份与应办事项记录](条文补录14020.lean#L28) · [第 11 条 · 机构身份与应办事项记录](条文补录14020.lean#L46) · [第 12 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 13 条 · 指定主体实际经办的核对](条文补录14016.lean#L61) · [第 14 条 · 并列主体的权利行使](条文补录14025.lean#L11) · [第 15 条 · 经准许或通过后的事项时序](条文补录14027.lean#L12) · [第 16 条 · 适用语境与履行义务](条文补录14030.lean#L28) · [第 17 条 · 机构身份与职责记录](条文补录14020.lean#L64) · [第 18 条 · 机构身份与应办事项记录](条文补录14020.lean#L82) · [第 19 条 · 同句分段核对禁止与禁止](条文补录14021.lean#L12) · [第 20 条 · 适用语境与履行义务](条文补录14030.lean#L45) · [第 21 条 · 同句分段核对义务与禁止](条文补录14021.lean#L30) · [第 22 条 · 机构身份与应办事项记录](条文补录14020.lean#L100) · [第 23 条 · 列举事项的分项归属](条文补录14010.lean#L12) · [24](黔东南苗族侗族自治州㵲阳河流域保护条例.lean#L25) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 26 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 27 条 · 正向行为及其限定核对](条文补录14026.lean#L28) · [第 28 条 · 明示承办与办理环节](条文补录14004.lean#L10) · [第 29 条 · 适用语境与禁止行为](条文补录14030.lean#L62) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 32 条 · 机构身份与应办事项记录](条文补录14020.lean#L118) · [第 33 条 · 责令事项及前提核对](条文补录14006.lean#L11) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 35 条 · 机构身份与应办事项记录](条文补录14020.lean#L136) · [第 36 条 · 义务履行逐份记录核对](条文补录14028.lean#L12) · [第 37 条 · 指定主体实际经办的核对](条文补录14016.lean#L78) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 39 条 · 机构身份与应办事项记录](条文补录14020.lean#L154) · [第 40 条 · 列举禁令的行为命中](条文补录14010.lean#L29) · [第 41 条 · 机构身份与应办事项记录](条文补录14020.lean#L172) · [第 42 条 · 机构身份与应办事项记录](条文补录14020.lean#L190) · [第 43 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 44 条 · 适用语境与禁止行为](条文补录14030.lean#L79) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 46 条 · 条件与行为同案核对](条文补录14019.lean#L11) · [第 47 条 · 明示并列义务同案核对](条文补录14012.lean#L11) · [第 48 条 · 直接禁止行为](条文补录15001.lean#L13) · [第 49 条 · 机构身份与应办事项记录](条文补录14020.lean#L208) · [第 50 条 · 适用语境与履行义务](条文补录14030.lean#L96) · [第 51 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 52 条 · 责令事项及前提核对](条文补录14006.lean#L29) · [第 53 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 54 条 · 责令事项及前提核对](条文补录14006.lean#L47) · [第 55 条 · 责令限期改正事项核对](条文补录14007.lean#L11) · [第 56 条 · 处理依据转引核对](条文补录14006.lean#L65) · [第 57 条 · 参照依据与可比性记录](条文补录14015.lean#L26) · [第 58 条 · 指定主体实际经办的核对](条文补录14016.lean#L95) · [第 59 条 · 何时开始施行](条文补录14201.lean#L14) |
| [黔东南苗族侗族自治州乡村清洁条例](原文/黔东南苗族侗族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14029.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14030.lean#L113) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L226) · [第 5 条 · 机构身份与职责记录](条文补录14020.lean#L244) · [第 6 条 · 主语或事项与履行记录](条文补录14008.lean#L12) · [7](黔东南苗族侗族自治州乡村清洁条例.lean#L63) · [第 8 条 · 组织与个人的义务适用及履行](条文补录25401.lean#L9) · [第 9 条 · 机构身份与应办事项记录](条文补录14020.lean#L262) · [第 10 条 · 机构身份与应办事项记录](条文补录14020.lean#L280) · [第 11 条 · 完整前件与应办分支](条文补录14005.lean#L11) · [第 12 条 · 适用语境与履行义务](条文补录14030.lean#L130) · [第 13 条 · 主语或事项与履行记录](条文补录14008.lean#L30) · [第 14 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14020.lean#L298) · [16](黔东南苗族侗族自治州乡村清洁条例.lean#L11) · [第 17 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 18 条 · 同句分段核对义务与禁止](条文补录14021.lean#L48) · [第 19 条 · 义务和禁令分句分别核对](条文补录14031.lean#L12) · [第 20 条 · 政策表述与事项](条文补录14023.lean#L13) · [第 21 条 · 适用语境与选择办理](条文补录14030.lean#L147) · [第 22 条 · 机构身份与应办事项记录](条文补录14020.lean#L316) · [第 23 条 · 指定主体实际经办的核对](条文补录14016.lean#L112) · [24](黔东南苗族侗族自治州乡村清洁条例.lean#L33) · [第 25 条 · 适用语境与选择办理](条文补录14030.lean#L164) · [第 26 条 · 机构身份与可选事项记录](条文补录14020.lean#L334) · [第 27 条 · 工作措施与目标分列核对](条文补录14022.lean#L12) · [第 28 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 29 条 · 逐项禁止与行为发生核对](条文补录14018.lean#L12) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 31 条 · 正向行为及其限定核对](条文补录14026.lean#L44) · [第 32 条 · 主语或事项与履行记录](条文补录14008.lean#L48) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 34 条 · 责令事项及前提核对](条文补录14006.lean#L83) · [第 35 条 · 条件与行为同案核对](条文补录14019.lean#L26) · [第 36 条 · 处分对象及认定核对](条文补录14006.lean#L101) · [第 37 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 38 条 · 另有规定援引核对](条文补录14011.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L28) |
| [黔东南苗族侗族自治州月亮山梯田保护条例](原文/黔东南苗族侗族自治州月亮山梯田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L47) · [第 2 条 · 适用语境与履行义务](条文补录14030.lean#L181) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14014.lean#L12) · [第 4 条 · 并列工作原则逐项记录](条文补录14024.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录14016.lean#L129) · [第 6 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 7 条 · 机构身份与应办事项记录](条文补录14020.lean#L352) · [第 8 条 · 指定主体实际经办的核对](条文补录14016.lean#L146) · [第 9 条 · 并列主体的权利行使](条文补录14025.lean#L26) · [第 10 条 · 适用语境与选择办理](条文补录14030.lean#L198) · [第 11 条 · 工作措施与目标分列核对](条文补录14022.lean#L31) · [第 12 条 · 明示同意或批准门槛核对](条文补录14017.lean#L10) · [第 13 条 · 指定主体实际经办的核对](条文补录14016.lean#L163) · [第 14 条 · 转引依据与办理记录](条文补录14015.lean#L42) · [15](黔东南苗族侗族自治州月亮山梯田保护条例.lean#L11) · [第 16 条 · 适用语境与履行义务](条文补录14030.lean#L215) · [第 17 条 · 适用语境与履行义务](条文补录14030.lean#L232) · [第 18 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 19 条 · 加强工作](条文补录14003.lean#L12) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 21 条 · 工作措施与目标分列核对](条文补录14022.lean#L50) · [第 22 条 · 适用语境与履行义务](条文补录14030.lean#L249) · [第 23 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [第 24 条 · 适用语境与履行义务](条文补录14030.lean#L266) · [第 25 条 · 列举禁令的行为命中](条文补录14010.lean#L46) · [第 26 条 · 同一义务下的连续要求记录](条文补录14002.lean#L113) · [第 27 条 · 列明手段与对应事项核对](条文补录14013.lean#L11) · [第 28 条 · 工作措施与目标分列核对](条文补录14022.lean#L69) · [29](黔东南苗族侗族自治州月亮山梯田保护条例.lean#L26) · [第 30 条 · 处罚条件及认定核对](条文补录14006.lean#L119) · [第 31 条 · 处分对象及认定核对](条文补录14006.lean#L137) · [第 32 条 · 处理依据转引核对](条文补录14006.lean#L155) · [第 33 条 · 何时开始施行](条文补录14201.lean#L42) |
| [黔东南苗族侗族自治州立法条例](原文/黔东南苗族侗族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](黔东南苗族侗族自治州立法条例.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [第 4 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 5 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 10 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 11 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 12 条 · 派员职责核对](条文补录2801.lean#L13) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [14](黔东南苗族侗族自治州立法条例.lean#L34) · [第 15 条 · 登记备案要求](条文补录2401.lean#L11) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 过半数](条文补录101.lean#L13) · [第 18 条 · 条件义务](条文补录401.lean#L28) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 数量下限](条文补录101.lean#L27) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 条件义务](条文补录401.lean#L54) · [第 29 条 · 报告报送要求](条文补录2401.lean#L24) · [第 30 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 31 条 · 可选办理方式](条文补录3101.lean#L40) · [第 32 条 · 过半数](条文补录101.lean#L38) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 35 条 · 并列措施记录核对](条文补录11101.lean#L12) · [36](黔东南苗族侗族自治州立法条例.lean#L65) · [第 37 条 · 报告报送要求](条文补录2401.lean#L37) · [第 38 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 39 条 · 征求职责核对](条文补录2801.lean#L26) · [第 40 条 · 日数余量](条文补录001.lean#L14) · [第 41 条 · 日数余量](条文补录001.lean#L27) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [43](黔东南苗族侗族自治州立法条例.lean#L89) · [第 44 条 · 主体许可行为](条文补录901.lean#L25) · [第 45 条 · 过半数](条文补录101.lean#L54) · [第 46 条 · 主体许可行为](条文补录901.lean#L38) · [第 47 条 · 会同分工核对](条文补录4401.lean#L12) · [第 48 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 49 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 50 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 51 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 52 条 · 日数余量](条文补录001.lean#L43) · [第 53 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 54 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [55](黔东南苗族侗族自治州立法条例.lean#L108) · [第 56 条 · 通知告知要求](条文补录2401.lean#L50) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [58](施行日期.lean#L1) |
| [黔东南苗族侗族自治州隆里古城保护条例](原文/黔东南苗族侗族自治州隆里古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L65) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14014.lean#L30) · [第 3 条 · 同一义务下的连续要求记录](条文补录14002.lean#L130) · [第 4 条 · 机构身份与职责记录](条文补录14020.lean#L370) · [第 5 条 · 职责清单中适用项目的记录](条文补录14010.lean#L63) · [第 6 条 · 指定主体实际经办的核对](条文补录14016.lean#L180) · [第 7 条 · 转引依据与办理记录](条文补录14015.lean#L58) · [第 8 条 · 机构身份与应办事项记录](条文补录14020.lean#L388) · [第 9 条 · 列举事项的分项归属](条文补录14010.lean#L80) · [第 10 条 · 同版术语与属类核对](条文补录14032.lean#L12) · [第 11 条 · 逐项要求的履行记录](条文补录14010.lean#L97) · [12](黔东南苗族侗族自治州隆里古城保护条例.lean#L11) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 14 条 · 转引依据与办理记录](条文补录14015.lean#L74) · [第 15 条 · 明示承办与办理环节](条文补录14004.lean#L26) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 17 条 · 适用语境与履行义务](条文补录14030.lean#L283) · [第 18 条 · 机构身份与应办事项记录](条文补录14020.lean#L406) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 21 条 · 机构身份与应办事项记录](条文补录14020.lean#L424) · [第 22 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 23 条 · 机构身份与应办事项记录](条文补录14020.lean#L442) · [第 24 条 · 政策表述与事项](条文补录14023.lean#L27) · [25](黔东南苗族侗族自治州隆里古城保护条例.lean#L26) · [第 26 条 · 两项措施逐项核对](条文补录14022.lean#L88) · [第 27 条 · 列举事项的分项归属](条文补录14010.lean#L114) · [28](黔东南苗族侗族自治州隆里古城保护条例.lean#L54) · [第 29 条 · 两项措施逐项核对](条文补录14022.lean#L107) · [第 30 条 · 工作措施与目标分列核对](条文补录14022.lean#L126) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 32 条 · 处分对象及认定核对](条文补录14006.lean#L173) · [第 33 条 · 限定方式与选择办理](条文补录14030.lean#L300) · [第 34 条 · 处理依据转引核对](条文补录14006.lean#L191) · [第 35 条 · 何时开始施行](条文补录14201.lean#L56) |
