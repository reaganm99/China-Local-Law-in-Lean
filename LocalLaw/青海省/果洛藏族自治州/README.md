# 果洛藏族自治州地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **3 件**。其中 3 件合计 **155 条**，0 件条数待核。已开始 3 件，含 99 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [果洛藏族自治州促进藏医药发展条例](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f)

索引公布日 2024-08-15，施行日 2024-09-01。

> 第四条　州、县人民政府应当将藏医药事业纳入国民经济和社会发展规划、国土空间规划，统筹藏医药区域发展布局，建立健全藏医药管理体系、服务体系、产业体系和保障体系，推进藏医药与经济社会协调发展。

[第 4 条 · 州县政府的规划编制 · 查看 Lean 形式化](果洛藏族自治州促进藏医药发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府的规划编制。州、县人民政府应将藏医药事业同时纳入国民经济和社会发展规划、国土空间规划。 -/
def includedInBothDevelopmentPlans (inSocioeconomicPlan inSpatialPlan : Bool) : Prop :=
  inSocioeconomicPlan = true ∧ inSpatialPlan = true

theorem sectorIncludedInSpatialPlan {inSocioeconomicPlan inSpatialPlan : Bool}
    (h : includedInBothDevelopmentPlans inSocioeconomicPlan inSpatialPlan) :
    inSpatialPlan = true :=
  h.2

example : includedInBothDevelopmentPlans true true := by unfold includedInBothDevelopmentPlans; decide
example : ¬ includedInBothDevelopmentPlans true false := by unfold includedInBothDevelopmentPlans; decide
```

</details>

> 第四十三条　州、县人民政府应当为藏医药传承创新发展提供政策支持和条件保障，将藏医药发展经费纳入本级财政预算，设立藏医药传承创新发展专项资金，重点用于藏药材种植养殖、资源保护、良种繁育、藏医药服务、传承创新、机构发展、教育科研、成果转化、文化及产业发展。

[第 43 条 · 州县政府的预算与专项资金 · 查看 Lean 形式化](果洛藏族自治州促进藏医药发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府的预算与专项资金。州、县政府应将发展经费纳入本级财政预算，并设立传承创新发展专项资金。 -/
def meetsBudgetAndFundDuties (inOwnLevelBudget hasDedicatedFund : Bool) : Prop :=
  inOwnLevelBudget = true ∧ hasDedicatedFund = true

theorem dedicatedFundRequiresBudgetInclusion :
    ¬ meetsBudgetAndFundDuties false true := by unfold meetsBudgetAndFundDuties; decide

example : meetsBudgetAndFundDuties true true := by unfold meetsBudgetAndFundDuties; decide
example : ¬ meetsBudgetAndFundDuties true false := by unfold meetsBudgetAndFundDuties; decide
```

</details>

### [果洛藏族自治州全域无垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee)

索引公布日 2026-08-20，施行日 2026-09-01。

> 第七条　县住房和城乡建设主管部门应当会同有关部门，依据国民经济和社会发展规划、国土空间总体规划等，结合城镇社会经济发展现状和环保产业布局，制定城乡生活垃圾治理规划，统筹安排城乡生活垃圾收集、处置设施的布局、用地和规模，报县人民政府批准后实施，并向社会公布。县人民政府批准前应当征求相关单位、社会公众等的意见建议。
> 任何单位、组织和个人不得擅自变更规划或者占用、改变规划土地用途。

[第 7 条 · 县级城乡生活垃圾治理规划审批程序 · 查看 Lean 形式化](果洛藏族自治州全域无垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级城乡生活垃圾治理规划审批程序。县人民政府批准前应征求相关单位和社会公众等意见，规划经批准后实施并向社会公布。 -/
def planProcedureComplete (consultedBeforeApproval countyApproved published : Bool) : Bool :=
  consultedBeforeApproval && countyApproved && published

theorem county_approval_without_publication_is_incomplete (consultedBeforeApproval : Bool) :
    planProcedureComplete consultedBeforeApproval true false = false := by
  simp [planProcedureComplete]

example : planProcedureComplete true true true = true := rfl
example : planProcedureComplete false true true = false := rfl
```

</details>

> 第二十五条　州、县人民政府应当向社会公布举报和投诉电话、信箱和电子邮件地址，依法处理有关生活垃圾管理方面的举报和投诉。
> 举报违反生活垃圾管理行为，查证属实的，对举报人给予奖励。具体办法由各县人民政府制定并向社会公布。

[第 25 条 · 查实生活垃圾管理违法举报的奖励 · 查看 Lean 形式化](果洛藏族自治州全域无垃圾管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 查实生活垃圾管理违法举报的奖励。对举报违反生活垃圾管理行为且查证属实的举报人给予奖励，具体办法由各县人民政府制定并公布。 -/
def reportTriggersReward (reportsWasteManagementViolation verified : Bool) : Bool :=
  reportsWasteManagementViolation && verified

theorem unverified_report_does_not_trigger_reward (reportsWasteManagementViolation : Bool) :
    reportTriggersReward reportsWasteManagementViolation false = false := by
  simp [reportTriggersReward]

example : reportTriggersReward true true = true := rfl
example : reportTriggersReward false true = false := rfl
```

</details>

> 第三十七条　本条例自2026年9月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [果洛藏族自治州促进藏医药发展条例](原文/果洛藏族自治州促进藏医药发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f) | 50 | [4](果洛藏族自治州促进藏医药发展条例.lean#L11) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 40 条 · 加强工作](条文补录14401.lean#L12) · [43](果洛藏族自治州促进藏医药发展条例.lean#L27) · [第 47 条 · 处理依据转引核对](条文补录14402.lean#L11) · [第 49 条 · 转引依据与办理记录](条文补录14404.lean#L10) · [第 50 条 · 施行日](条文补录14403.lean#L14) |
| [果洛藏族自治州全域无垃圾管理条例](原文/果洛藏族自治州全域无垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14005.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14009.lean#L10) · [第 5 条 · 指定主体实际经办的核对](条文补录14008.lean#L10) · [第 6 条 · 机构身份与应办事项记录](条文补录14009.lean#L28) · [7](果洛藏族自治州全域无垃圾管理条例.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14011.lean#L11) · [第 9 条 · 工作措施与目标分列核对](条文补录14010.lean#L12) · [第 10 条 · 明列依据与办理记录核对](条文补录14001.lean#L11) · [第 11 条 · 机构身份与应办事项记录](条文补录14009.lean#L46) · [第 12 条 · 限定方式与履行义务](条文补录14011.lean#L28) · [第 13 条 · 明示承办与办理环节](条文补录14002.lean#L10) · [第 14 条 · 机构身份与应办事项记录](条文补录14009.lean#L64) · [第 16 条 · 机构身份与应办事项记录](条文补录14009.lean#L82) · [第 18 条 · 逐项要求的履行记录](条文补录14006.lean#L12) · [第 19 条 · 列举前两项分别核对](条文补录14007.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14009.lean#L100) · [第 22 条 · 机构身份与应办事项记录](条文补录14009.lean#L118) · [第 23 条 · 适用语境与履行义务](条文补录14011.lean#L45) · [第 24 条 · 机构身份与应办事项记录](条文补录14009.lean#L136) · [25](果洛藏族自治州全域无垃圾管理条例.lean#L27) · [第 26 条 · 两项措施逐项核对](条文补录14010.lean#L31) · [第 27 条 · 机构身份与应办事项记录](条文补录14009.lean#L154) · [第 28 条 · 责令事项及前提核对](条文补录14003.lean#L11) · [第 30 条 · 责令事项及前提核对](条文补录14003.lean#L29) · [第 31 条 · 责令事项及前提核对](条文补录14003.lean#L47) · [第 32 条 · 责令改正事项核对](条文补录14004.lean#L11) · [第 33 条 · 责令限期改正事项核对](条文补录14004.lean#L26) · [第 34 条 · 责令限期改正事项核对](条文补录14004.lean#L41) · [第 36 条 · 处理依据转引核对](条文补录14003.lean#L65) · [37](施行日期.lean#L1) |
| [果洛藏族自治州人民代表大会及其常务委员会立法条例](原文/果洛藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 12 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 15 条 · 明示途径核对](条文补录2701.lean#L12) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 18 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 条件义务](条文补录401.lean#L15) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 27 条 · 报告报送要求](条文补录2401.lean#L11) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L13) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 32 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 33 条 · 条件许可行为](条文补录901.lean#L12) · [第 34 条 · 条件义务](条文补录401.lean#L28) · [第 35 条 · 并列行为核对](条文补录2301.lean#L40) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 征求职责核对](条文补录2801.lean#L13) · [第 38 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 40 条 · 条件许可行为](条文补录901.lean#L25) · [第 41 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 42 条 · 条件义务](条文补录401.lean#L41) · [第 43 条 · 听取职责核对](条文补录2801.lean#L39) · [第 44 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 45 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 46 条 · 过半数](条文补录101.lean#L26) · [第 47 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 48 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 49 条 · 可选决策程序](条文补录3101.lean#L40) · [第 50 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 51 条 · 分句条件义务](条文补录601.lean#L14) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 53 条 · 过半数](条文补录101.lean#L41) · [第 54 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 55 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 57 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 58 条 · 期限余量](数值规则.lean#L11) · [第 59 条 · 日数余量](条文补录001.lean#L14) · [第 60 条 · 条件义务](条文补录401.lean#L54) · [第 62 条 · 报告报送要求](条文补录2401.lean#L24) · [第 63 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 64 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 65 条 · 义务](行为规范001.lean#L12) · [第 66 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 67 条 · 义务](行为规范001.lean#L16) · [第 68 条 · 施行日](条文补录14201.lean#L14) |
