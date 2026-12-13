# 大理白族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **5 件**。其中 5 件合计 **186 条**，0 件条数待核。已开始 5 件，含 52 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [大理白族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3)

索引公布日 2017-04-27，施行日 2017-06-01。

> 第十四条　自治州各级人民政府应当建立政府扶持、村集体经济组织投入、村民自筹、受益主体付费、社会资金支持的乡村清洁经费多元投入机制。
> 村（居）民委员会、自然村村民自治组织、村民小组通过村规民约、一事一议和有关规定收取保洁和生活垃圾处理费。
> 保洁和生活垃圾处理费应当专门用于乡村清洁工作，每年定期公布收支使用情况，接受群众监督。

[第 14 条 · 第三款 · 查看 Lean 形式化](大理白族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。保洁和生活垃圾处理费须专款用于乡村清洁，每年定期公开收支使用并接受群众监督。 -/
def feeUseCompliant (cleaningOnly annualDisclosure publicOversight : Bool) : Bool :=
  cleaningOnly && annualDisclosure && publicOversight

theorem disclosureRequired (cleaningOnly publicOversight : Bool) :
    feeUseCompliant cleaningOnly false publicOversight = false := by
  cases cleaningOnly <;> rfl

example : feeUseCompliant true true true = true := by decide
example : feeUseCompliant true false true = false := by decide
```

</details>

> 第十七条　县（市）、乡（镇）人民政府应当推行生活垃圾分类收集、集中转运处置，实现垃圾无害化、减量化、资源化处理。不具备集中收集、转运条件的，可以选择适当方式对生活垃圾就地进行无害化处理。

[第 17 条 · 第二句 · 查看 Lean 形式化](大理白族自治州乡村清洁条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。缺少集中收集或者转运条件时，可以用适当方式对生活垃圾就地作无害化处理。 -/
def localDisposalAllowed (centralCollection centralTransfer appropriate harmless : Bool) : Bool :=
  !(centralCollection && centralTransfer) && appropriate && harmless

theorem bothConditionsExcludeException (appropriate harmless : Bool) :
    localDisposalAllowed true true appropriate harmless = false := rfl

example : localDisposalAllowed true false true true = true := by decide
example : localDisposalAllowed false false true false = false := by decide
```

</details>

### [大理白族自治州剑川县历史文化名城保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e)

索引公布日 2024-12-03，施行日 2025-03-01。

> 第十一条　核心保护区内，除必要的基础设施和公共服务设施以外，不得进行新建、扩建活动。
> 不符合保护规划，影响历史格局、街巷肌理和历史风貌的建筑物、构筑物应当逐步改造或者拆除。符合法定补偿条件的，由县人民政府依法予以补偿。

[第 11 条 · 核心保护区新建及扩建 · 查看 Lean 形式化](大理白族自治州剑川县历史文化名城保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区新建及扩建。核心保护区内禁止新建、扩建，必要的基础设施和公共服务设施适用例外。 -/
inductive CoreConstructionKind where
  | newBuild | expansion | alteration
  deriving DecidableEq

def coreConstructionProhibited (kind : CoreConstructionKind)
    (inCore necessaryInfrastructure necessaryPublicService : Bool) : Prop :=
  inCore = true ∧ (kind = .newBuild ∨ kind = .expansion) ∧
    necessaryInfrastructure = false ∧ necessaryPublicService = false

theorem coreConstructionProhibited_iff (kind : CoreConstructionKind)
    (infrastructure publicService : Bool)
    (h : kind = .newBuild ∨ kind = .expansion) :
    coreConstructionProhibited kind true infrastructure publicService ↔
      infrastructure = false ∧ publicService = false := by
  simp [coreConstructionProhibited, h]

example : coreConstructionProhibited .expansion true false false := by
  unfold coreConstructionProhibited
  decide

example : ¬ coreConstructionProhibited .newBuild true false true := by
  unfold coreConstructionProhibited
  decide
```

</details>

> 第十二条　建设控制区内，新建、改建、扩建建筑物、构筑物的，应当符合保护规划确定的建设控制要求，设计方案按规定程序进行审批，批准后方可实施。

[第 12 条 · 建设控制区内建筑物、构筑物的新建、改建及扩建 · 查看 Lean 形式化](大理白族自治州剑川县历史文化名城保护管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制区内建筑物、构筑物的新建、改建及扩建。建设活动须同时符合建设控制要求并取得设计方案批准。 -/
def meetsControlZoneConstructionRequirements
    (matchesPlan designApproved : Bool) : Prop :=
  matchesPlan = true ∧ designApproved = true

theorem approvedDesignStillNeedsPlanCompliance (matchesPlan : Bool) :
    meetsControlZoneConstructionRequirements matchesPlan true ↔
      matchesPlan = true := by
  simp [meetsControlZoneConstructionRequirements]

example : meetsControlZoneConstructionRequirements true true := by
  unfold meetsControlZoneConstructionRequirements
  decide

example : ¬ meetsControlZoneConstructionRequirements true false := by
  unfold meetsControlZoneConstructionRequirements
  decide
```

</details>

### [大理白族自治州民宿管理和促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297)

索引公布日 2025-12-01，施行日 2026-01-01。

> 第二十三条　自治州、县（市）人民政府应当制定民宿发展扶持政策，落实国家有关旅游民宿基本要求和等级划分标准，对评定为国家等级旅游民宿的按照国家和省的有关规定给予奖励。

[第 23 条 · 国家等级旅游民宿奖励 · 查看 Lean 形式化](大理白族自治州民宿管理和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家等级旅游民宿奖励。对评定为国家等级旅游民宿的，按照国家和省的有关规定给予奖励。 -/
def rankedRewardEligible (hasNationalRating meetsNationalRules meetsProvincialRules : Bool) :
    Prop :=
  hasNationalRating = true ∧ meetsNationalRules = true ∧ meetsProvincialRules = true

theorem rankedRewardRequiresApplicableRules (meetsNationalRules meetsProvincialRules : Bool) :
    rankedRewardEligible true meetsNationalRules meetsProvincialRules ↔
      meetsNationalRules = true ∧ meetsProvincialRules = true := by
  simp [rankedRewardEligible]

example : rankedRewardEligible true true true := by
  unfold rankedRewardEligible
  decide

example : ¬ rankedRewardEligible true true false := by
  unfold rankedRewardEligible
  decide
```

</details>

> 第三十二条　未经设立登记从事民宿经营活动的，由登记机关责令改正，没收违法所得；拒不改正的，处1万元以上10万元以下的罚款；情节严重的，依法责令关闭停业，并处10万元以上50万元以下的罚款。

[第 32 条 · 未登记经营情节严重时的罚款金额 · 查看 Lean 形式化](大理白族自治州民宿管理和促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未登记经营情节严重时的罚款金额。未经设立登记从事民宿经营活动，情节严重的，并处十万元以上五十万元以下的罚款。此处只建模该罚款分项，金额以元计。 -/
def seriousUnregisteredFine (operatesWithoutRegistration serious : Bool) (yuan : Nat) :
    Prop :=
  operatesWithoutRegistration = true ∧ serious = true ∧ 100000 ≤ yuan ∧ yuan ≤ 500000

theorem seriousUnregisteredFineIncludesEndpoints :
    seriousUnregisteredFine true true 100000 ∧ seriousUnregisteredFine true true 500000 := by
  unfold seriousUnregisteredFine
  decide

example : seriousUnregisteredFine true true 250000 := by
  unfold seriousUnregisteredFine
  decide

example : ¬ seriousUnregisteredFine true true 500001 := by
  unfold seriousUnregisteredFine
  decide
```

</details>

> 第三十五条　本条例自2026年1月1日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [大理白族自治州非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0)

索引公布日 2020-12-25，施行日 2021-01-01。

> 第十四条　因代表性项目保护责任单位保护不力或者片面追求经济利益，导致代表性项目及其所依存的文化场所和环境遭到严重破坏的，依法追究相关责任。
> 代表性项目因环境改变等客观原因而导致变异或者消亡的，保护责任单位应当向文化行政主管部门报告并及时采取合理保存措施。

[第 14 条 · 第二款 · 查看 Lean 形式化](大理白族自治州非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。代表性项目因客观原因变异或消亡时，保护责任单位须报告并及时采取合理保存措施。 -/
def preservationResponseDue (objectiveCause altered extinct : Bool) : Bool :=
  objectiveCause && (altered || extinct)

def preservationResponseMet (objectiveCause altered extinct reported timelyPreservation : Bool) : Bool :=
  !preservationResponseDue objectiveCause altered extinct || (reported && timelyPreservation)

theorem reportAloneInsufficient (altered : Bool) :
    preservationResponseMet true altered true true false = false := by
  cases altered <;> decide

example : preservationResponseMet true true false true true = true := by decide
example : preservationResponseMet true true false false true = false := by decide
```

</details>

> 第十七条　自治州、县（市）人民政府文化行政主管部门应当组织专家评审委员会对拟列入本级的代表性传承人进行评审，评审结果在征求有关部门意见后进行公示，公示期为20日。公示结果报本级人民政府批准、公布，并颁发标牌、证书。

[第 17 条 · 评审结果公示 · 查看 Lean 形式化](大理白族自治州非物质文化遗产保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评审结果公示。拟列入本级的代表性传承人由专家评审委员会评审，征求有关部门意见后公示20日。 -/
def reviewNoticeMet (committeeReviewed consultedBeforeNotice : Bool) (days : Nat) : Bool :=
  committeeReviewed && consultedBeforeNotice && decide (days = 20)

theorem twentyOneDaysFails (reviewed consulted : Bool) :
    reviewNoticeMet reviewed consulted 21 = false := by
  cases reviewed <;> cases consulted <;> decide

example : reviewNoticeMet true true 20 = true := by decide
example : reviewNoticeMet true false 20 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [大理白族自治州乡村清洁条例](原文/大理白族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3) | 28 | [14](大理白族自治州乡村清洁条例.lean#L11) · [17](大理白族自治州乡村清洁条例.lean#L28) |
| [大理白族自治州剑川县历史文化名城保护管理条例](原文/大理白族自治州剑川县历史文化名城保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e) | 30 | [11](大理白族自治州剑川县历史文化名城保护管理条例.lean#L11) · [12](大理白族自治州剑川县历史文化名城保护管理条例.lean#L41) |
| [大理白族自治州民宿管理和促进条例](原文/大理白族自治州民宿管理和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297) | 35 | [23](大理白族自治州民宿管理和促进条例.lean#L11) · [32](大理白族自治州民宿管理和促进条例.lean#L33) · [35](施行日期.lean#L1) |
| [大理白族自治州非物质文化遗产保护条例](原文/大理白族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0) | 42 | [14](大理白族自治州非物质文化遗产保护条例.lean#L11) · [17](大理白族自治州非物质文化遗产保护条例.lean#L30) |
| [大理白族自治州人民代表大会及其常务委员会立法条例](原文/大理白族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 报告报送要求](条文补录2401.lean#L11) · [第 15 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L13) · [第 18 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 24 条 · 报告报送要求](条文补录2401.lean#L24) · [第 25 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 可选办理方式](条文补录3101.lean#L26) · [第 28 条 · 过半数](条文补录101.lean#L26) · [第 29 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 30 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 31 条 · 可选办理方式](条文补录3101.lean#L40) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 阶段义务](条文补录501.lean#L41) · [第 34 条 · 数量下限](条文补录101.lean#L44) · [第 35 条 · 并列行为核对](条文补录2301.lean#L12) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 37 条 · 期限余量](数值规则.lean#L11) · [第 39 条 · 日数余量](条文补录001.lean#L14) · [第 40 条 · 日数余量](条文补录001.lean#L28) · [第 42 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 43 条 · 条件义务](条文补录401.lean#L15) · [第 44 条 · 义务](行为规范001.lean#L16) · [第 45 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 46 条 · 主体许可行为](条文补录901.lean#L25) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 49 条 · 义务](行为规范001.lean#L20) · [第 50 条 · 义务](行为规范001.lean#L24) |
