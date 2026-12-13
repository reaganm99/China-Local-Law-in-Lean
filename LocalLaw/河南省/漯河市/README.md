# 漯河市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **608 条**，0 件条数待核。已开始 17 件，含 535 条规则和 13 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [漯河市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a)

索引公布日 2021-04-28，施行日 2021-04-28。

> 第十五条　经依法批准的专项规划不得擅自修改。有下列情形之一的，组织编制机关可以依据法定程序进行修改：
> （一）城市总体规划、镇总体规划已经修改的；
> （二）因实施涉及公共利益需要、社会经济发展需要的国家、省、市重大建设项目确需修改规划的；
> （三）专项规划之间不衔接、交叉、重叠等影响落地实施的；
> （四）经评估确需修改规划的。

[第 15 条 · 依法批准的专项规划修改 · 查看 Lean 形式化](漯河市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法批准的专项规划修改。组织编制机关履行法定程序且具备所列任一事由时可以修改。 -/
def mayReviseSpecialPlan (statutoryProcedure masterPlanAmended majorProjectRequiresChange
    mismatchBlocksImplementation assessmentRequiresChange : Bool) : Bool :=
  statutoryProcedure &&
    (masterPlanAmended || majorProjectRequiresChange ||
      mismatchBlocksImplementation || assessmentRequiresChange)

theorem specialRevisionAfterAssessment (master project mismatch : Bool) :
    mayReviseSpecialPlan true master project mismatch true = true := by
  simp [mayReviseSpecialPlan]

example : mayReviseSpecialPlan true false true false false = true := by decide
example : mayReviseSpecialPlan false true false false true = false := by decide
```

</details>

> 第三十八条　分期建设的建设项目，城乡规划主管部门可以根据建设单位或者个人的申请，审查分期建设的内容、范围，在确保项目整体建设符合规划要求的前提下，分期核发建设工程规划许可证。

[第 38 条 · 分期建设项目的规划许可 · 查看 Lean 形式化](漯河市城乡规划条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分期建设项目的规划许可。城乡规划主管部门可依申请审查分期内容和范围，在项目整体符合规划要求时分期核发。 -/
def mayIssueStagedPermit (stagedProject applied contentReviewed scopeReviewed
    overallPlanConformity : Bool) : Bool :=
  stagedProject && applied && contentReviewed && scopeReviewed && overallPlanConformity

theorem stagedPermitAfterReview (conforming : Bool) :
    mayIssueStagedPermit true true true true conforming = conforming := by
  rfl

example : mayIssueStagedPermit true true true true true = true := by decide
example : mayIssueStagedPermit true true true true false = false := by decide
```

</details>

> 第四十三条　在城市、镇规划区内确需进行临时建设的，建设单位或者个人应当持下列材料向市、县人民政府城乡规划主管部门申请核发临时建设工程规划许可证：
> （一）临时建设工程规划许可申请书；
> （二）使用土地的有关证明文件，或者土地使用单位、管理单位出具的允许使用土地的证明文件；
> （三）建设工程设计方案 ；
> （四）法律、法规规定的其他材料。

[第 43 条 · 城市、镇规划区内确需建设的临时建设申请材料 · 查看 Lean 形式化](漯河市城乡规划条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市、镇规划区内确需建设的临时建设申请材料。申请书、土地证明、设计方案和法定其他材料均需具备，土地证明可用有权单位出具的允许使用证明。 -/
def temporaryConstructionMaterialsComplete (application landUseEvidence landUsePermission
    design otherStatutoryMaterials : Bool) : Bool :=
  application && (landUseEvidence || landUsePermission) && design && otherStatutoryMaterials

theorem landUsePermissionAlternative (permission : Bool) :
    temporaryConstructionMaterialsComplete true false permission true true = permission := by
  cases permission <;> rfl

example : temporaryConstructionMaterialsComplete true false true true true = true := by decide
example : temporaryConstructionMaterialsComplete true true false false true = false := by decide
```

</details>

### [漯河市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十六条　建（构）筑物拆除施工除执行本条例第十三条第一项至第四项、第七项的规定之外，还应当采取以下措施：
> （一）对拟拆除物体先喷淋、后拆除，拆除过程持续喷淋覆盖；整理破碎构件、翻渣和收储废料作业采取有效抑尘措施；
> （二）气象部门发布四级以上大风天气时，停止作业，并保持喷淋覆盖；
> （三）拆除工程已完工的，及时移交拆除工程委托人接管场地。

[第 16 条 · 建（构）筑物拆除施工的大风停工条件 · 查看 Lean 形式化](漯河市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建（构）筑物拆除施工的大风停工条件。气象部门发布四级以上大风天气时，应停止作业并保持喷淋覆盖。 -/
def demolitionWindMeasuresMet (weatherAuthorityIssued : Bool) (windScale : Nat)
    (workStopped sprayMaintained : Bool) : Prop :=
  (weatherAuthorityIssued = true ∧ 4 ≤ windScale) →
    workStopped = true ∧ sprayMaintained = true

theorem issuedLevelFourRequiresBothMeasures (stopped maintained : Bool) :
    demolitionWindMeasuresMet true 4 stopped maintained ↔
      stopped = true ∧ maintained = true := by
  simp [demolitionWindMeasuresMet]

example : demolitionWindMeasuresMet true 4 true true := by
  unfold demolitionWindMeasuresMet
  decide

example : ¬ demolitionWindMeasuresMet true 5 true false := by
  unfold demolitionWindMeasuresMet
  decide
```

</details>

> 第二十条　生态环境、住房城乡建设主管部门和其他负有扬尘污染防治监督管理职责的部门根据各自监管职责，分别依法制定建设工程、堆场、裸地、城市道路清扫、公路清扫、园林绿化等扬尘污染防治操作细则，并向社会公布，建设单位、施工单位、堆场企业事业单位、裸露土地管理责任人、清扫单位等应当遵照执行。

[第 20 条 · 各监管部门依职责制定并公布扬尘污染防治操作细则 · 查看 Lean 形式化](漯河市扬尘污染防治条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各监管部门依职责制定并公布扬尘污染防治操作细则。有监管职责的部门应在其职责内依法制定相应操作细则并向社会公布。 -/
def dustRulesDepartmentDutyMet (withinRemit lawfullyMade publiclyReleased : Bool) : Prop :=
  withinRemit = true → lawfullyMade = true ∧ publiclyReleased = true

theorem publicationRequiredWithinRemit (released : Bool) :
    dustRulesDepartmentDutyMet true true released ↔ released = true := by
  simp [dustRulesDepartmentDutyMet]

example : dustRulesDepartmentDutyMet true true true := by
  simp [dustRulesDepartmentDutyMet]

example : ¬ dustRulesDepartmentDutyMet true true false := by
  simp [dustRulesDepartmentDutyMet]
```

</details>

### [漯河市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第三十条　车站、商场、医院等公共场所应当设置独立的母婴室，配建方便安全的适应老年人、残障人士和儿童等需要的设施。

[第 30 条 · 车站、商场、医院等公共场所的配套设施 · 查看 Lean 形式化](漯河市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车站、商场、医院等公共场所的配套设施。公共场所应设置独立母婴室，配建方便安全并适应老年人、残障人士和儿童等需要的设施。 -/
def publicVenueFacilitiesMet (independentNursingRoom convenient safe
    forOlderPeople forDisabledPeople forChildren forOtherUsers : Bool) : Bool :=
  independentNursingRoom && convenient && safe && forOlderPeople &&
    forDisabledPeople && forChildren && forOtherUsers

theorem publicVenueFacilitiesComplete (independentRoom : Bool) :
    publicVenueFacilitiesMet independentRoom true true true true true true =
      independentRoom := by
  cases independentRoom <;> rfl

example : publicVenueFacilitiesMet true true true true true true true = true := by decide
example : publicVenueFacilitiesMet true true true true false true true = false := by decide
```

</details>

> 第三十七条　违反本条例规定应当受到罚款处罚，违法行为人可以向拟实施处罚的行政主管部门申请参加社会服务，经主管部门同意并完成相应社会服务的，可以依法从轻、减轻或者免予处罚。

[第 37 条 · 应受罚款处罚的行为人以社会服务申请裁量 · 查看 Lean 形式化](漯河市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应受罚款处罚的行为人以社会服务申请裁量。经拟实施处罚的行政主管部门同意且完成相应社会服务，可以依法从轻、减轻或者免予处罚。 -/
def eligibleForServiceBasedLeniency (fineApplicable appliedToPenalizingAuthority
    authorityConsented serviceCompleted : Bool) : Bool :=
  fineApplicable && appliedToPenalizingAuthority && authorityConsented && serviceCompleted

theorem serviceCompletionRequired (completed : Bool) :
    eligibleForServiceBasedLeniency true true true completed = completed := by
  rfl

example : eligibleForServiceBasedLeniency true true true true = true := by decide
example : eligibleForServiceBasedLeniency true true false true = false := by decide
```

</details>

### [漯河市沙澧河风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第二条　沙澧河风景名胜区（以下简称风景区）的规划、建设、保护、利用和管理，适用本条例。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 风景名胜区事项的条例适用与补充规则 · 查看 Lean 形式化](漯河市沙澧河风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区事项的条例适用与补充规则。风景区内规划、建设、保护、利用和管理事项适用本条例，未规定的事项适用有关法律、法规。 -/
inductive ScenicMatter where
  | planning | construction | protection | utilization | management | other

def inScenicRegulationScope : ScenicMatter → Bool
  | .other => false
  | _ => true

def scenicGapUsesRelevantLaw (inScenicArea : Bool) (matter : ScenicMatter)
    (providedByRegulation : Bool) : Bool :=
  inScenicArea && inScenicRegulationScope matter && !providedByRegulation

theorem unprovidedScenicMatterUsesOtherLaw (matter : ScenicMatter) :
    scenicGapUsesRelevantLaw true matter false = inScenicRegulationScope matter := by
  cases matter <;> rfl

example : scenicGapUsesRelevantLaw true .protection false = true := by decide
example : scenicGapUsesRelevantLaw true .planning true = false := by decide
```

</details>

> 第十二条　在风景区内从事禁止范围以外的建设活动，应当经风景区管理机构审核后，在工程项目可行性研究阶段，开展生态环境、通航、防汛、桥梁等影响评价，并依照有关法律、法规的规定办理审批手续。

[第 12 条 · 风景区内禁止范围以外的建设活动 · 查看 Lean 形式化](漯河市沙澧河风景名胜区条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区内禁止范围以外的建设活动。先经管理机构审核，再在可行性研究阶段开展相关影响评价，并依法办理审批手续。 -/
def scenicConstructionProcedureMet (reviewStep assessmentStep : Nat)
    (assessmentAtFeasibility relatedAssessmentsConducted statutoryApprovalsHandled : Bool) :
    Prop :=
  reviewStep < assessmentStep ∧ assessmentAtFeasibility = true ∧
    relatedAssessmentsConducted = true ∧ statutoryApprovalsHandled = true

theorem reviewPrecedesImpactAssessment (review assessment : Nat) :
    scenicConstructionProcedureMet review assessment true true true ↔
      review < assessment := by
  simp [scenicConstructionProcedureMet]

example : scenicConstructionProcedureMet 1 2 true true true := by
  unfold scenicConstructionProcedureMet
  decide

example : ¬ scenicConstructionProcedureMet 2 1 true true true := by
  unfold scenicConstructionProcedureMet
  decide
```

</details>

### [漯河市贾湖遗址保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd)

索引公布日 2025-10-17。

> 第二十五条　本条例自2026年1月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [漯河市城乡规划条例](原文/漯河市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 办理程度核对](条文补录2501.lean#L26) · [第 5 条 · 制定编制主体](条文补录2201.lean#L25) · [第 6 条 · 并列主体权利核对](条文补录5401.lean#L11) · [第 7 条 · 阶段义务](条文补录501.lean#L41) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 14 条 · 任一情形](条文补录001.lean#L54) · [15](漯河市城乡规划条例.lean#L11) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 18 条 · 制定文件](条文补录1601.lean#L25) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 21 条 · 数量下限](条文补录101.lean#L25) · [第 23 条 · 征求职责核对](条文补录2801.lean#L39) · [第 25 条 · 数量上限](条文补录101.lean#L37) · [第 27 条 · 数量上限](条文补录101.lean#L49) · [第 28 条 · 义务](行为规范001.lean#L23) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 30 条 · 数量上限](条文补录101.lean#L60) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 34 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 35 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 36 条 · 数量下限](条文补录101.lean#L71) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [38](漯河市城乡规划条例.lean#L33) · [第 39 条 · 条件禁止](条文补录401.lean#L28) · [第 41 条 · 条件许可行为](条文补录901.lean#L12) · [第 42 条 · 数量上限](条文补录101.lean#L82) · [43](漯河市城乡规划条例.lean#L49) · [第 44 条 · 数量上限](条文补录101.lean#L93) · [第 47 条 · 数量上限](条文补录101.lean#L107) · [第 48 条 · 阶段义务](条文补录501.lean#L54) · [第 49 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 52 条 · 阶段义务](条文补录501.lean#L67) · [第 53 条 · 主体权利行使](条文补录901.lean#L25) · [第 54 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 55 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 56 条 · 责任转致核对](条文补录3301.lean#L26) · [第 57 条 · 罚款区间](条文补录001.lean#L70) · [第 58 条 · 倍数罚款](条文补录101.lean#L118) · [第 59 条 · 条件许可行为](条文补录901.lean#L38) · [第 60 条 · 限期指令核对](条文补录2601.lean#L40) · [第 61 条 · 罚款区间](数值规则.lean#L24) · [第 62 条 · 罚款区间](条文补录001.lean#L84) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [漯河市扬尘污染防治条例](原文/漯河市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L134) · [第 7 条 · 明示途径核对](条文补录2701.lean#L51) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 14 条 · 清单义务适用](条文补录2001.lean#L55) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L63) · [16](漯河市扬尘污染防治条例.lean#L11) · [第 17 条 · 分项义务](条文补录301.lean#L155) · [第 18 条 · 分项义务](条文补录301.lean#L174) · [第 19 条 · 分句条件义务](条文补录601.lean#L105) · [20](漯河市扬尘污染防治条例.lean#L37) · [第 21 条 · 主体许可行为](条文补录901.lean#L51) · [第 22 条 · 义务](行为规范001.lean#L138) · [第 23 条 · 义务](行为规范001.lean#L142) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 25 条 · 阶段义务](条文补录501.lean#L132) · [第 26 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L572) · [第 28 条 · 罚款区间](条文补录001.lean#L586) · [第 29 条 · 罚款区间](数值规则.lean#L89) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) |
| [漯河市文明行为促进条例](原文/漯河市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L213) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 办理程度核对](条文补录2501.lean#L52) · [第 9 条 · 义务](行为规范001.lean#L149) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [第 11 条 · 禁止行为](条文补录001.lean#L599) · [第 12 条 · 禁止行为](条文补录001.lean#L616) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L48) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L68) · [第 15 条 · 禁止行为](条文补录001.lean#L633) · [第 16 条 · 分项义务](条文补录301.lean#L231) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L84) · [第 18 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L153) · [第 21 条 · 义务](行为规范001.lean#L157) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 24 条 · 阶段义务](条文补录501.lean#L145) · [第 25 条 · 层级履行核对](条文补录4701.lean#L28) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 27 条 · 制定文件](条文补录1601.lean#L129) · [第 28 条 · 义务](行为规范001.lean#L161) · [第 29 条 · 义务](行为规范001.lean#L165) · [30](漯河市文明行为促进条例.lean#L11) · [第 33 条 · 办理程度核对](条文补录2501.lean#L65) · [第 34 条 · 条件许可行为](条文补录901.lean#L64) · [第 35 条 · 罚款区间](数值规则.lean#L116) · [第 36 条 · 罚款区间](条文补录001.lean#L649) · [37](漯河市文明行为促进条例.lean#L29) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 39 条 · 法律法规转致](条文补录1001.lean#L182) |
| [漯河市沙澧河风景名胜区条例](原文/漯河市沙澧河风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](漯河市沙澧河风景名胜区条例.lean#L11) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 8 条 · 条件义务](条文补录401.lean#L132) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L157) · [第 11 条 · 条件义务](条文补录401.lean#L145) · [12](漯河市沙澧河风景名胜区条例.lean#L35) · [第 13 条 · 条件义务](条文补录401.lean#L158) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 15 条 · 标准规范核对](条文补录1401.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L183) · [第 17 条 · 条件义务](条文补录401.lean#L171) · [第 18 条 · 制定文件](条文补录1601.lean#L142) · [第 19 条 · 周期办理](条文补录1201.lean#L104) · [第 21 条 · 批准或同意等前提](条文补录501.lean#L158) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 23 条 · 条件禁止](条文补录401.lean#L184) · [第 24 条 · 义务](行为规范001.lean#L187) · [第 25 条 · 义务](行为规范001.lean#L191) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 27 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 28 条 · 罚款区间](条文补录001.lean#L662) · [第 29 条 · 罚款区间](条文补录001.lean#L675) · [第 30 条 · 罚款区间](数值规则.lean#L144) · [第 31 条 · 罚款区间](条文补录001.lean#L688) · [第 32 条 · 罚款区间](条文补录001.lean#L717) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 35 条 · 法律法规转致](条文补录1001.lean#L234) |
| [漯河市中小学校幼儿园规划建设条例](原文/漯河市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 协助职责核对](条文补录2801.lean#L13) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 及时办理](条文补录1201.lean#L13) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 9 条 · 数量下限](条文补录101.lean#L13) · [第 10 条 · 日数余量](条文补录001.lean#L14) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 并列公开核对](条文补录2301.lean#L12) · [第 13 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 14 条 · 征求职责核对](条文补录2801.lean#L26) · [第 15 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L14) · [第 17 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 义务](行为规范001.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 并列两项任务](条文补录1101.lean#L13) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 23 条 · 标准规范核对](条文补录1401.lean#L13) · [第 24 条 · 分项义务](条文补录301.lean#L31) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 26 条 · 依规办理核对](条文补录3801.lean#L12) · [第 27 条 · 分句条件义务](条文补录601.lean#L40) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L16) · [第 30 条 · 阶段义务](条文补录501.lean#L28) · [第 31 条 · 日数余量](条文补录001.lean#L28) · [第 32 条 · 办理管理主体](条文补录2201.lean#L12) · [第 33 条 · 责任转致核对](条文补录3301.lean#L12) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 36 条 · 责令事项核对](条文补录2601.lean#L12) · [第 37 条 · 限期指令核对](条文补录2601.lean#L26) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 41 条 · 施行日](条文补录001.lean#L41) |
| [漯河市城市公共汽电车客运条例](原文/漯河市城市公共汽电车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L68) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 义务](行为规范001.lean#L30) · [第 8 条 · 阶段义务](条文补录501.lean#L80) · [第 9 条 · 条件义务](条文补录401.lean#L41) · [第 10 条 · 禁止](行为规范001.lean#L34) · [第 11 条 · 组织活动](条文补录1701.lean#L12) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L38) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L42) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 提前量](条文补录101.lean#L132) · [第 18 条 · 工作日数余量](条文补录001.lean#L97) · [第 19 条 · 义务](行为规范001.lean#L46) · [第 20 条 · 制定文件](条文补录1601.lean#L64) · [第 21 条 · 义务](行为规范001.lean#L50) · [第 22 条 · 义务](行为规范001.lean#L54) · [第 23 条 · 义务](行为规范001.lean#L58) · [第 24 条 · 义务](行为规范001.lean#L62) · [第 25 条 · 分项禁止](条文补录301.lean#L85) · [第 26 条 · 罚款区间](数值规则.lean#L37) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 28 条 · 责任转致核对](条文补录3301.lean#L40) · [第 29 条 · 施行日](条文补录001.lean#L110) |
| [漯河市城市市容和环境卫生管理条例](原文/漯河市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee) | 62 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 办理管理主体](条文补录2201.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L69) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 15 条 · 禁止](行为规范001.lean#L73) · [第 16 条 · 任一情形](条文补录001.lean#L123) · [第 17 条 · 及时办理](条文补录1201.lean#L26) · [第 18 条 · 普遍禁止](条文补录701.lean#L14) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 23 条 · 协调关系核对](条文补录2701.lean#L25) · [第 24 条 · 条件禁止](条文补录401.lean#L54) · [第 25 条 · 批准或同意等前提](条文补录501.lean#L93) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 27 条 · 及时办理](条文补录1201.lean#L39) · [第 28 条 · 义务](行为规范001.lean#L77) · [第 29 条 · 阶段义务](条文补录501.lean#L106) · [第 30 条 · 义务](行为规范001.lean#L81) · [第 31 条 · 两项禁止](条文补录601.lean#L53) · [第 32 条 · 禁止行为](条文补录001.lean#L139) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 35 条 · 制定编制主体](条文补录2201.lean#L51) · [第 36 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 37 条 · 并列行为核对](条文补录2301.lean#L26) · [第 38 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 39 条 · 罚款区间](条文补录001.lean#L159) · [第 40 条 · 罚款区间](条文补录001.lean#L172) · [第 41 条 · 罚款区间](条文补录001.lean#L186) · [第 42 条 · 罚款区间](条文补录001.lean#L201) · [第 43 条 · 罚款区间](条文补录001.lean#L215) · [第 44 条 · 罚款区间](条文补录001.lean#L228) · [第 45 条 · 罚款区间](数值规则.lean#L50) · [第 46 条 · 罚款区间](条文补录001.lean#L241) · [第 47 条 · 罚款区间](条文补录001.lean#L255) · [第 48 条 · 罚款区间](条文补录001.lean#L268) · [第 49 条 · 罚款区间](条文补录001.lean#L282) · [第 50 条 · 罚款区间](条文补录001.lean#L296) · [第 51 条 · 罚款区间](条文补录001.lean#L310) · [第 52 条 · 罚款区间](条文补录001.lean#L324) · [第 53 条 · 罚款区间](条文补录001.lean#L338) · [第 54 条 · 罚款区间](条文补录001.lean#L351) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 56 条 · 罚款区间](条文补录001.lean#L364) · [第 57 条 · 罚款区间](条文补录001.lean#L377) · [第 58 条 · 罚款区间](条文补录001.lean#L390) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 61 条 · 法律法规转致](条文补录1001.lean#L65) · [第 62 条 · 施行日](条文补录14201.lean#L14) |
| [漯河市城市生活垃圾分类管理条例](原文/漯河市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 决定审批主体](条文补录2201.lean#L64) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 17 条 · 义务](行为规范001.lean#L88) · [第 18 条 · 普遍义务](条文补录701.lean#L40) · [第 20 条 · 分项义务](条文补录301.lean#L112) · [第 21 条 · 可选行为记录](条文补录9901.lean#L12) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 可选办理方式](条文补录3101.lean#L26) · [第 24 条 · 并列义务](条文补录401.lean#L67) · [第 25 条 · 分项义务](条文补录301.lean#L132) · [第 26 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 27 条 · 清单义务适用](条文补录2001.lean#L13) · [第 28 条 · 分句条件义务](条文补录601.lean#L79) · [第 29 条 · 义务](行为规范001.lean#L92) · [第 30 条 · 义务](行为规范001.lean#L96) · [第 31 条 · 义务](行为规范001.lean#L100) · [第 32 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 33 条 · 罚款区间](条文补录001.lean#L403) · [第 34 条 · 罚款区间](条文补录001.lean#L416) · [第 35 条 · 罚款区间](数值规则.lean#L63) · [第 36 条 · 责令事项核对](条文补录2601.lean#L54) · [第 37 条 · 任一情形](条文补录001.lean#L429) · [第 38 条 · 任一情形](条文补录001.lean#L446) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 法律法规转致](条文补录1001.lean#L91) · [第 42 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 43 条 · 施行日](条文补录14201.lean#L28) |
| [漯河市城市绿化条例](原文/漯河市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 9 条 · 阶段禁止](条文补录501.lean#L119) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 12 条 · 条件义务](条文补录401.lean#L80) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 通知告知要求](条文补录2401.lean#L11) · [第 16 条 · 前件与履行记录](条文补录10701.lean#L84) · [第 18 条 · 义务](行为规范001.lean#L107) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 20 条 · 禁止](行为规范001.lean#L111) · [第 21 条 · 禁止](行为规范001.lean#L115) · [第 22 条 · 工作日数余量](条文补录001.lean#L461) · [第 23 条 · 禁止](行为规范001.lean#L119) · [第 24 条 · 禁止行为](条文补录001.lean#L474) · [第 25 条 · 义务](行为规范001.lean#L123) · [第 26 条 · 义务](行为规范001.lean#L127) · [第 27 条 · 并列四项任务](条文补录1101.lean#L26) · [第 28 条 · 禁止行为](条文补录001.lean#L496) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 30 条 · 罚款区间](条文补录001.lean#L513) · [第 31 条 · 罚款区间](数值规则.lean#L76) · [第 32 条 · 罚款区间](条文补录001.lean#L527) · [第 33 条 · 罚款区间](条文补录001.lean#L543) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 36 条 · 责任转致核对](条文补录3301.lean#L54) · [第 39 条 · 施行日](条文补录001.lean#L559) |
| [漯河市散煤污染防治条例](原文/漯河市散煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L195) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 及时办理](条文补录1201.lean#L65) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 7 条 · 分句条件义务](条文补录601.lean#L118) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 9 条 · 办理程度核对](条文补录2501.lean#L39) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 罚款区间](数值规则.lean#L102) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 13 条 · 法律法规转致](条文补录1001.lean#L156) · [第 15 条 · 施行日](条文补录14201.lean#L42) |
| [漯河市机动车和非道路移动机械排气污染防治条例](原文/漯河市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L172) · [第 6 条 · 加强工作](条文补录1701.lean#L90) · [第 7 条 · 及时办理](条文补录1201.lean#L78) · [第 8 条 · 行动优先性核对](条文补录2501.lean#L78) · [第 9 条 · 条件义务](条文补录401.lean#L106) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L176) · [第 13 条 · 层级权限核对](条文补录4701.lean#L43) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 15 条 · 及时办理](条文补录1201.lean#L91) · [第 16 条 · 条件禁止](条文补录401.lean#L119) · [第 17 条 · 主体许可行为](条文补录901.lean#L77) · [第 18 条 · 分句条件义务](条文补录601.lean#L144) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 21 条 · 职责分工事项](条文补录801.lean#L86) · [第 22 条 · 责令事项核对](条文补录2601.lean#L68) · [第 24 条 · 罚款区间](数值规则.lean#L129) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 26 条 · 法律法规转致](条文补录1001.lean#L208) · [第 28 条 · 施行日](条文补录14201.lean#L56) |
| [漯河市河湖保护管理条例](原文/漯河市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L249) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 公示公开要求](条文补录2401.lean#L24) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 并列义务](条文补录401.lean#L197) · [第 9 条 · 义务](行为规范001.lean#L198) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 11 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L210) · [第 14 条 · 规划方案核对](条文补录1401.lean#L52) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L202) · [第 17 条 · 义务](行为规范001.lean#L206) · [第 18 条 · 分项禁止](条文补录301.lean#L267) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L171) · [第 21 条 · 义务](行为规范001.lean#L210) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 24 条 · 义务](行为规范001.lean#L214) · [第 25 条 · 义务](行为规范001.lean#L218) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 加强工作](条文补录1701.lean#L103) · [第 28 条 · 并列五项任务](条文补录1101.lean#L52) · [第 29 条 · 加强工作](条文补录1701.lean#L116) · [第 30 条 · 规划方案核对](条文补录1401.lean#L65) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 义务](行为规范001.lean#L222) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 34 条 · 罚款区间](条文补录001.lean#L730) · [第 35 条 · 罚款区间](数值规则.lean#L157) · [第 36 条 · 罚款区间](条文补录001.lean#L747) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 39 条 · 法律法规转致](条文补录1001.lean#L247) · [第 41 条 · 施行日](条文补录14201.lean#L70) |
| [漯河市澧河集中式饮用水水源地保护条例](原文/漯河市澧河集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L229) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 9 条 · 条件义务](条文补录401.lean#L223) · [第 10 条 · 义务](行为规范001.lean#L233) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 条件义务](条文补录401.lean#L249) · [第 13 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 14 条 · 加强工作](条文补录1701.lean#L142) · [第 15 条 · 禁止行为](条文补录001.lean#L760) · [第 16 条 · 分项禁止](条文补录301.lean#L287) · [第 17 条 · 分项禁止](条文补录301.lean#L311) · [第 18 条 · 罚款区间](数值规则.lean#L170) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 20 条 · 法律法规转致](条文补录1001.lean#L273) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 23 条 · 施行日](条文补录14201.lean#L84) |
| [漯河市物业管理条例](原文/漯河市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L331) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L240) · [第 8 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 9 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 10 条 · 日数余量](条文补录001.lean#L779) · [第 11 条 · 择一事由和适用性核对](条文补录7901.lean#L105) · [第 12 条 · 逐项分工核对](条文补录4301.lean#L44) · [第 13 条 · 数量上限](条文补录101.lean#L143) · [第 14 条 · 分项义务](条文补录301.lean#L349) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 18 条 · 日数余量](条文补录001.lean#L800) · [第 19 条 · 阶段义务](条文补录501.lean#L184) · [第 20 条 · 日数余量](条文补录001.lean#L815) · [第 21 条 · 义务](行为规范001.lean#L244) · [第 22 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 23 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 24 条 · 期限余量](数值规则.lean#L187) · [第 26 条 · 条件义务](条文补录401.lean#L262) · [第 27 条 · 义务](行为规范001.lean#L248) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 29 条 · 办理程度核对](条文补录2501.lean#L130) · [第 30 条 · 可选办理方式](条文补录3101.lean#L54) · [第 31 条 · 并列三项任务](条文补录1101.lean#L65) · [第 32 条 · 分项禁止](条文补录301.lean#L372) · [第 33 条 · 条件禁止](条文补录401.lean#L275) · [第 34 条 · 条件义务](条文补录401.lean#L288) · [第 35 条 · 义务](行为规范001.lean#L252) · [第 36 条 · 普遍禁止](条文补录701.lean#L66) · [第 37 条 · 立即办理](条文补录1201.lean#L117) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 39 条 · 及时办理](条文补录1201.lean#L130) · [第 40 条 · 法律法规转致](条文补录1001.lean#L286) · [第 41 条 · 罚款区间](条文补录001.lean#L835) · [第 42 条 · 罚款区间](条文补录001.lean#L848) · [第 43 条 · 罚款区间](条文补录001.lean#L861) · [第 44 条 · 限期指令核对](条文补录2601.lean#L82) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 47 条 · 施行日](条文补录001.lean#L874) |
| [漯河市电动自行车服务和管理条例](原文/漯河市电动自行车服务和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L399) · [第 3 条 · 加强工作](条文补录1701.lean#L155) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 7 条 · 期限余量](数值规则.lean#L200) · [第 9 条 · 义务](行为规范001.lean#L259) · [第 10 条 · 鼓励事项](条文补录1501.lean#L82) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 13 条 · 禁止行为](条文补录001.lean#L887) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 条件义务](条文补录401.lean#L301) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 20 条 · 责任转致核对](条文补录3301.lean#L68) · [第 21 条 · 施行日](条文补录001.lean#L905) |
| [漯河市贾湖遗址保护条例](原文/漯河市贾湖遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 结合关系核对](条文补录2701.lean#L77) · [第 4 条 · 义务](行为规范001.lean#L266) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 6 条 · 鼓励事项](条文补录1501.lean#L96) · [第 7 条 · 办理程度核对](条文补录2501.lean#L143) · [第 8 条 · 加强工作](条文补录1701.lean#L168) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 12 条 · 并列义务](条文补录401.lean#L314) · [第 13 条 · 义务](行为规范001.lean#L270) · [第 14 条 · 分项禁止](条文补录301.lean#L417) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 立即办理](条文补录1201.lean#L143) · [第 18 条 · 义务](行为规范001.lean#L274) · [第 19 条 · 义务](行为规范001.lean#L278) · [第 20 条 · 鼓励事项](条文补录1501.lean#L110) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 23 条 · 法律法规转致](条文补录1001.lean#L325) · [第 24 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [25](施行日期.lean#L1) |
| [漯河市黑臭水体防治条例](原文/漯河市黑臭水体防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L441) · [第 3 条 · 义务](行为规范001.lean#L285) · [第 4 条 · 办理管理主体](条文补录2201.lean#L77) · [第 5 条 · 周期办理](条文补录1201.lean#L156) · [第 6 条 · 鼓励事项](条文补录1501.lean#L138) · [第 7 条 · 加强工作](条文补录1701.lean#L181) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 12 条 · 罚款区间](条文补录001.lean#L918) · [第 13 条 · 罚款区间](数值规则.lean#L214) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 16 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 18 条 · 法律法规转致](条文补录1001.lean#L351) · [第 20 条 · 施行日](条文补录14201.lean#L98) |
