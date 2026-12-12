# 楚雄彝族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **8 件**。其中 8 件合计 **308 条**，0 件条数待核。已开始 5 件，含 26 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

### [楚雄彝族自治州元谋人遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107)

索引公布日 2026-08-10。

> 第二十一条　本条例自2026年9月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [楚雄彝族自治州乡村清洁条例](原文/楚雄彝族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4) | 25 | [11](楚雄彝族自治州乡村清洁条例.lean#L11) · [13](楚雄彝族自治州乡村清洁条例.lean#L28) |
| [楚雄彝族自治州元谋土林保护管理条例](原文/楚雄彝族自治州元谋土林保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26) | 35 | [21](楚雄彝族自治州元谋土林保护管理条例.lean#L11) · [25](楚雄彝族自治州元谋土林保护管理条例.lean#L41) |
| [楚雄彝族自治州城乡特色风貌建设条例](原文/楚雄彝族自治州城乡特色风貌建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9) | 32 | [10](楚雄彝族自治州城乡特色风貌建设条例.lean#L11) · [19](楚雄彝族自治州城乡特色风貌建设条例.lean#L28) |
| [楚雄彝族自治州人民代表大会及其常务委员会立法条例](原文/楚雄彝族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d) | 62 | [第 7 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 分句条件义务](条文补录601.lean#L14) · [第 35 条 · 阶段义务](条文补录501.lean#L28) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 数量下限](条文补录101.lean#L26) · [第 44 条 · 过半数](条文补录101.lean#L38) · [第 45 条 · 期限余量](数值规则.lean#L11) · [第 47 条 · 日数余量](条文补录001.lean#L14) · [第 48 条 · 日数余量](条文补录001.lean#L28) · [第 49 条 · 义务](行为规范001.lean#L20) · [第 52 条 · 分句条件义务](条文补录601.lean#L27) · [第 56 条 · 阶段义务](条文补录501.lean#L41) · [第 59 条 · 义务](行为规范001.lean#L24) · [第 60 条 · 义务](行为规范001.lean#L28) · [第 61 条 · 义务](行为规范001.lean#L32) |
| [楚雄彝族自治州元谋人遗址保护条例](原文/楚雄彝族自治州元谋人遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01df22a3a5107) | 21 | [21](施行日期.lean#L1) |
| [楚雄彝族自治州城乡规划建设管理条例](原文/楚雄彝族自治州城乡规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9f36318da) | 61 | — |
| [楚雄彝族自治州文明行为促进条例](原文/楚雄彝族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301907649ca0b059e) | 35 | — |
| [楚雄彝族自治州河湖岸线保护管理条例](原文/楚雄彝族自治州河湖岸线保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f) | 37 | — |
