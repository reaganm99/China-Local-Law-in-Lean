# 抚顺市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **41 件**。其中 40 件合计 **1,441 条**，1 件条数待核。已开始 39 件，含 452 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [抚顺市噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e)

2024年12月13日公布，2025年3月1日施行。

> 第二十二条　禁止在噪声敏感建筑物集中区域从事采用机械方式切割、加工金属、石材、木材等产生噪声严重干扰他人正常生活、工作和学习的经营活动。

[第 22 条 · 全条 · 查看 Lean 形式化](抚顺市噪声污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入已经认定为条文所列机械切割、加工的经营活动。
是否位于集中区域、噪声是否严重干扰他人，由事实认定提供。 -/
def prohibited (inSensitiveArea seriouslyDisruptiveNoise : Bool) : Bool :=
  inSensitiveArea && seriouslyDisruptiveNoise

theorem prohibition_iff (inSensitiveArea seriouslyDisruptiveNoise : Bool) :
    prohibited inSensitiveArea seriouslyDisruptiveNoise = true ↔
      inSensitiveArea = true ∧ seriouslyDisruptiveNoise = true := by
  cases inSensitiveArea <;> simp [prohibited]

example : prohibited true true = true := by decide
example : prohibited false true = false := by decide
example : prohibited true false = false := by decide
```

</details>

### [抚顺市水土保持条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d)

索引公布日 2016-11-11，施行日 2017-01-01。

> 第七条　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、土地开发整理等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中设置水土保持篇章，提出水土流失预防和治理的专项对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门意见。
> 未提出水土流失预防和治理的专项对策和措施，或者提出的专项对策和措施不符合要求的，规划审批机关应当要求其补充或者修改；不补充或者修改的，规划审批机关不予批准。

[第 7 条 · 第七条第二款规划审批 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第二款规划审批。对第一款所指可能造成水土流失的规划，未提出专项对策和措施，或者提出的内容不符合要求时，应当要求补充或者修改。不补充或者修改的，审批机关不予批准。 -/
inductive PlanMeasures where
  | missing | inadequate | adequate
  deriving DecidableEq

def requiresPlanCorrection (measures : PlanMeasures) : Bool :=
  decide (measures ≠ .adequate)

def planApprovalBarred (measures : PlanMeasures) (supplementedOrRevised : Bool) : Bool :=
  requiresPlanCorrection measures && !supplementedOrRevised

theorem missingMeasuresWithoutCorrectionBarApproval :
    planApprovalBarred .missing false = true := by decide

example : planApprovalBarred .inadequate false = true := by decide
example : planApprovalBarred .adequate false = false := by decide
example : planApprovalBarred .missing true = false := by decide
```

</details>

> 第十三条　对应当编制水土保持方案的生产建设项目，未编制水土保持方案或者水土保持方案未经水行政主管部门批准的，发展改革、国土资源、住建、交通等相关立项审批部门不予立项审批，生产建设项目不得开工建设。

[第 13 条 · 第十三条项目立项及开工 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条项目立项及开工。应当编制水土保持方案的生产建设项目，缺少方案或者方案未经水行政主管部门批准时，不予立项审批并且不得开工。 -/
def projectRestrictions (planRequired hasPlan waterAuthorityApproved : Bool) : Bool × Bool :=
  let barred := planRequired && !(hasPlan && waterAuthorityApproved)
  (barred, barred)

theorem missingRequiredPlanBarsApprovalAndWork (waterAuthorityApproved : Bool) :
    projectRestrictions true false waterAuthorityApproved = (true, true) := by
  simp [projectRestrictions]

example : projectRestrictions true true false = (true, true) := by decide
example : projectRestrictions true true true = (false, false) := by decide
example : projectRestrictions false false false = (false, false) := by decide
```

</details>

> 第十四条　水土保持方案经批准后，生产建设项目有下列重大变化的，生产建设单位应当依法补充或者修改水土保持方案，并报原审批机关批准：
> （一）改变生产建设项目地点的；
> （二）生产建设项目占地面积或者挖填土石方总量超过原批准方案的百分之三十的；
> （三）公路、铁路以及供电、供气、供油、供排水等线型项目，线路横向变更二百米以上并且变更超过原批准方案的百分之三十的；
> （四）其他依法需要补充或者修改水土保持方案的。

[第 14 条 · 第十四条批准后重大变化 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条批准后重大变化。已批准的生产建设项目方案出现地点改变，或者占地或土石方增幅严格超过百分之三十，或者线型项目横向变更达到二百米且变更比例严格超过百分之三十，或者有其他法定事由时，应补充或者修改并报原机关批准。幅度按同单位整数表示，原批准基数须为正。 -/
def increaseOverThirtyPercent (increase original : Nat) : Bool :=
  decide (0 < original ∧ 30 * original < 100 * increase)

def mustReviseAndResubmit (approved siteChanged linearProject otherLegalGround : Bool)
    (landIncrease originalLand earthIncrease originalEarth lateralMeters
      changedExtent originalExtent : Nat) : Bool :=
  approved && (siteChanged || increaseOverThirtyPercent landIncrease originalLand ||
    increaseOverThirtyPercent earthIncrease originalEarth ||
    (linearProject && decide (200 ≤ lateralMeters) &&
      increaseOverThirtyPercent changedExtent originalExtent) || otherLegalGround)

theorem exactlyTwoHundredMetersCanTriggerRevision (changed original : Nat)
    (positive : 0 < original) (over : 30 * original < 100 * changed) :
    mustReviseAndResubmit true false true false 0 100 0 100 200 changed original = true := by
  simp [mustReviseAndResubmit, increaseOverThirtyPercent, positive, over]

example : mustReviseAndResubmit true false true false 30 100 0 100 200 30 100 = false := by decide
example : mustReviseAndResubmit true false true false 0 100 0 100 199 31 100 = false := by decide
example : mustReviseAndResubmit true false false false 31 100 0 100 0 0 100 = true := by decide
example : mustReviseAndResubmit false true true false 31 100 0 100 200 31 100 = false := by decide
```

</details>

> 第二十二条　开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的，应当按量、按价缴纳水土保持补偿费。
> 水土保持补偿费专项用于水土流失预防和治理，任何单位和个人不得截留、挤占和挪用。

[第 22 条 · 第二十二条第一款补偿费触发 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条第一款补偿费触发。开办生产建设项目或者从事其他生产建设活动，造成条文所列设施、地貌植被损坏且无法恢复原有水土保持功能的，应按量、按价缴纳补偿费。 -/
def compensationRequired (productionOrConstruction statutoryDamage canRestoreFunction : Bool) :
    Bool :=
  productionOrConstruction && statutoryDamage && !canRestoreFunction

theorem restorableFunctionDoesNotTriggerFee (activity damage : Bool) :
    compensationRequired activity damage true = false := by
  simp [compensationRequired]

example : compensationRequired true true false = true := by decide
example : compensationRequired true false false = false := by decide
example : compensationRequired true true true = false := by decide
```

</details>

> 第二十三条　违反本条例第八条第一款规定的，由县级以上水行政主管部门责令停止违法行为，限期采取补救措施，没收违法所得，并按照下列标准处罚：
> （一）对个人取土、挖砂、采石二十立方米以下的处一千元罚款；超过二十立方米的处每立方米五十元罚款，罚款最高额度不得超过一万元；
> （二）对单位取土、挖砂、采石二百立方米以下的处二万元罚款；超过二百立方米的处每立方米一百元罚款，罚款最高额度不得超过二十万元。

[第 23 条 · 第二十三条罚款数额 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条罚款数额。以违反第八条第一款为适用前提，在开采量以整立方米计时按个人、单位分别使用对应的定额及按量封顶档。 -/
inductive Excavator where
  | individual | organization

def excavationFine (actor : Excavator) (cubicMeters : Nat) : Nat :=
  match actor with
  | .individual => if cubicMeters ≤ 20 then 1000 else min 10000 (50 * cubicMeters)
  | .organization => if cubicMeters ≤ 200 then 20000 else min 200000 (100 * cubicMeters)

theorem individualFineCapsAboveTwoHundred (volume : Nat) (h : 200 < volume) :
    excavationFine .individual volume = 10000 := by
  have beyondFixed : ¬ volume ≤ 20 := by omega
  have reachesCap : 10000 ≤ 50 * volume := by omega
  simp [excavationFine, beyondFixed, Nat.min_eq_left reachesCap]

example : excavationFine .individual 20 = 1000 := by decide
example : excavationFine .individual 21 = 1050 := by decide
example : excavationFine .organization 200 = 20000 := by decide
example : excavationFine .organization 2001 = 200000 := by decide
```

</details>

### [抚顺市森林资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6)

索引公布日 2025-12-19。

> 第四十一条　本条例自2026年3月12日起施行。

[第 41 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260312 day

theorem boundary : ¬ started 20260311 ∧ started 20260312 := by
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
| [抚顺市噪声污染防治条例](原文/抚顺市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L78) · [第 6 条 · 义务](行为规范001.lean#L125) · [第 9 条 · 义务](行为规范001.lean#L129) · [第 13 条 · 义务](行为规范001.lean#L133) · [第 17 条 · 义务](行为规范001.lean#L137) · [22](抚顺市噪声污染防治条例.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L141) · [第 30 条 · 义务](行为规范001.lean#L145) · [第 31 条 · 数量下限](条文补录101.lean#L55) |
| [抚顺市水土保持条例](原文/抚顺市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d) | 29 | [7](抚顺市水土保持条例.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L587) · [13](抚顺市水土保持条例.lean#L34) · [14](抚顺市水土保持条例.lean#L51) · [第 20 条 · 条件义务](条文补录401.lean#L600) · [22](抚顺市水土保持条例.lean#L81) · [23](抚顺市水土保持条例.lean#L99) |
| [抚顺市体育市场管理条例](原文/抚顺市体育市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87) | 25 | [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 分项义务](条文补录301.lean#L14) |
| [抚顺市促进旅游产业发展条例](原文/抚顺市促进旅游产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c) | 30 | [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 义务](行为规范001.lean#L23) · [第 19 条 · 义务](行为规范001.lean#L27) · [第 23 条 · 义务](行为规范001.lean#L31) · [第 25 条 · 义务](行为规范001.lean#L35) · [第 26 条 · 义务](行为规范001.lean#L39) · [第 27 条 · 义务](行为规范001.lean#L43) |
| [抚顺市促进民营经济发展条例](原文/抚顺市促进民营经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9) | 39 | [第 20 条 · 义务](行为规范001.lean#L99) · [第 21 条 · 义务](行为规范001.lean#L103) · [第 22 条 · 义务](行为规范001.lean#L107) · [第 23 条 · 义务](行为规范001.lean#L111) · [第 25 条 · 任一情形](条文补录001.lean#L14) · [第 27 条 · 任一情形](条文补录001.lean#L33) · [第 28 条 · 任一情形](条文补录001.lean#L50) · [第 33 条 · 阶段义务](条文补录501.lean#L28) · [第 34 条 · 义务与禁止](条文补录601.lean#L14) · [第 35 条 · 分项禁止](条文补录301.lean#L33) |
| [抚顺市制定地方性法规条例](原文/抚顺市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a) | 53 | [第 3 条 · 分项义务](条文补录301.lean#L59) · [第 9 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 24 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 阶段义务](条文补录501.lean#L54) · [第 31 条 · 条件义务](条文补录401.lean#L41) · [第 32 条 · 阶段义务](条文补录501.lean#L67) · [第 38 条 · 过半数](条文补录101.lean#L26) · [第 40 条 · 期限余量](数值规则.lean#L11) · [第 47 条 · 过半数](条文补录101.lean#L42) · [第 51 条 · 义务](行为规范001.lean#L118) · [第 52 条 · 阶段义务](条文补录501.lean#L80) |
| [抚顺市地方铁路管理条例](原文/抚顺市地方铁路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097) | 28 | [第 4 条 · 义务](行为规范001.lean#L152) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 分句条件义务](条文补录601.lean#L27) · [第 12 条 · 全部条件](条文补录001.lean#L68) · [第 18 条 · 义务](行为规范001.lean#L156) · [第 21 条 · 分项禁止](条文补录301.lean#L94) · [第 23 条 · 罚款区间](条文补录001.lean#L86) · [第 25 条 · 罚款区间](数值规则.lean#L24) · [第 26 条 · 罚款区间](条文补录001.lean#L99) |
| [抚顺市城乡规划管理条例](原文/抚顺市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b) | 58 | [第 7 条 · 义务](行为规范001.lean#L163) · [第 10 条 · 任一情形](条文补录001.lean#L116) · [第 11 条 · 任一情形](条文补录001.lean#L134) · [第 13 条 · 工作日数余量](条文补录001.lean#L150) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 工作日数余量](条文补录001.lean#L169) · [第 18 条 · 数量下限](条文补录101.lean#L68) · [第 19 条 · 条件义务](条文补录401.lean#L80) · [第 20 条 · 工作日数余量](条文补录001.lean#L189) · [第 21 条 · 条件禁止](条文补录401.lean#L93) · [第 23 条 · 期限余量](数值规则.lean#L37) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 25 条 · 条件义务](条文补录401.lean#L119) · [第 28 条 · 阶段义务](条文补录501.lean#L93) · [第 31 条 · 任一情形](条文补录001.lean#L204) · [第 32 条 · 数量下限](条文补录101.lean#L84) · [第 34 条 · 阶段义务](条文补录501.lean#L106) · [第 35 条 · 日数余量](条文补录001.lean#L225) · [第 36 条 · 义务](行为规范001.lean#L167) · [第 39 条 · 日数余量](条文补录001.lean#L247) · [第 40 条 · 日数余量](条文补录001.lean#L263) · [第 41 条 · 日数余量](条文补录001.lean#L279) · [第 42 条 · 日数余量](条文补录001.lean#L296) · [第 43 条 · 义务](行为规范001.lean#L171) · [第 47 条 · 数量下限](条文补录101.lean#L98) · [第 50 条 · 分句条件义务](条文补录601.lean#L40) · [第 51 条 · 列举情形之一](条文补录301.lean#L115) · [第 52 条 · 日数余量](条文补录001.lean#L312) · [第 54 条 · 罚款区间](条文补录001.lean#L325) |
| [抚顺市城市供水用水管理条例](原文/抚顺市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1) | 51 | [第 5 条 · 义务](行为规范001.lean#L178) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 18 条 · 义务](行为规范001.lean#L182) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 24 条 · 分句条件义务](条文补录601.lean#L66) · [第 25 条 · 分项义务](条文补录301.lean#L139) · [第 26 条 · 提前量](条文补录101.lean#L110) · [第 27 条 · 分项义务](条文补录301.lean#L159) · [第 28 条 · 全部条件](条文补录001.lean#L338) · [第 29 条 · 工作日数余量](条文补录001.lean#L353) · [第 31 条 · 条件义务](条文补录401.lean#L145) · [第 33 条 · 期限余量](数值规则.lean#L51) · [第 35 条 · 工作日数余量](条文补录001.lean#L366) · [第 36 条 · 禁止行为](条文补录001.lean#L379) · [第 38 条 · 罚款区间](条文补录001.lean#L397) · [第 39 条 · 罚款区间](条文补录001.lean#L410) · [第 41 条 · 罚款区间](条文补录001.lean#L424) · [第 42 条 · 罚款区间](条文补录001.lean#L437) · [第 43 条 · 罚款区间](条文补录001.lean#L450) · [第 44 条 · 罚款区间](条文补录001.lean#L463) · [第 46 条 · 数量上限](条文补录101.lean#L122) |
| [抚顺市城市供热条例](原文/抚顺市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3) | 47 | [第 6 条 · 分句条件禁止](条文补录601.lean#L79) · [第 7 条 · 条件禁止](条文补录401.lean#L158) · [第 10 条 · 义务](行为规范001.lean#L189) · [第 14 条 · 条件义务](条文补录401.lean#L171) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 数量下限](条文补录101.lean#L134) · [第 17 条 · 义务](行为规范001.lean#L193) · [第 19 条 · 条件义务](条文补录401.lean#L197) · [第 20 条 · 全部条件](条文补录001.lean#L476) · [第 22 条 · 日数余量](条文补录001.lean#L499) · [第 23 条 · 任一情形](条文补录001.lean#L513) · [第 24 条 · 期限余量](数值规则.lean#L65) · [第 25 条 · 禁止行为](条文补录001.lean#L532) · [第 26 条 · 分项禁止](条文补录301.lean#L180) · [第 28 条 · 日数余量](条文补录001.lean#L551) · [第 30 条 · 义务](行为规范001.lean#L197) · [第 31 条 · 义务](行为规范001.lean#L201) · [第 32 条 · 条件义务](条文补录401.lean#L210) · [第 34 条 · 工作日数余量](条文补录001.lean#L564) · [第 35 条 · 分句条件义务](条文补录601.lean#L92) · [第 37 条 · 阶段义务](条文补录501.lean#L119) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L105) |
| [抚顺市城市公共汽车客运管理条例](原文/抚顺市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L203) · [第 6 条 · 义务](行为规范001.lean#L208) · [第 11 条 · 分句条件义务](条文补录601.lean#L118) · [第 14 条 · 全部条件](条文补录001.lean#L580) · [第 15 条 · 提前量](条文补录101.lean#L148) · [第 16 条 · 条件义务](条文补录401.lean#L223) · [第 17 条 · 义务](行为规范001.lean#L212) · [第 18 条 · 义务](行为规范001.lean#L216) · [第 19 条 · 分项义务](条文补录301.lean#L221) · [第 21 条 · 分项义务](条文补录301.lean#L242) · [第 22 条 · 义务](行为规范001.lean#L220) · [第 23 条 · 分项义务](条文补录301.lean#L263) · [第 24 条 · 提前量](条文补录101.lean#L161) · [第 28 条 · 禁止行为](条文补录001.lean#L599) · [第 31 条 · 义务](行为规范001.lean#L224) · [第 32 条 · 义务](行为规范001.lean#L228) · [第 33 条 · 义务](行为规范001.lean#L232) · [第 34 条 · 罚款上限](条文补录101.lean#L172) · [第 35 条 · 罚款区间](数值规则.lean#L78) · [第 36 条 · 罚款区间](条文补录001.lean#L616) · [第 37 条 · 罚款区间](条文补录001.lean#L629) · [第 38 条 · 罚款上限](条文补录101.lean#L183) · [第 40 条 · 施行日](条文补录001.lean#L643) |
| [抚顺市城市市容管理条例](原文/抚顺市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978) | 39 | [第 5 条 · 义务](行为规范001.lean#L239) · [第 9 条 · 义务](行为规范001.lean#L243) · [第 13 条 · 禁止行为](条文补录001.lean#L656) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 禁止](行为规范001.lean#L247) · [第 18 条 · 禁止](行为规范001.lean#L251) · [第 20 条 · 条件禁止](条文补录401.lean#L249) · [第 22 条 · 分项义务](条文补录301.lean#L285) · [第 23 条 · 条件义务](条文补录401.lean#L262) · [第 24 条 · 任一情形](条文补录001.lean#L674) · [第 26 条 · 条件义务](条文补录401.lean#L275) · [第 27 条 · 条件义务](条文补录401.lean#L288) · [第 30 条 · 分项义务](条文补录301.lean#L303) · [第 31 条 · 条件义务](条文补录401.lean#L301) · [第 32 条 · 罚款区间](数值规则.lean#L91) · [第 35 条 · 罚款区间](条文补录001.lean#L693) · [第 37 条 · 义务](行为规范001.lean#L255) |
| [抚顺市城市环境卫生管理条例](原文/抚顺市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673) | 36 | [第 9 条 · 分句条件义务](条文补录601.lean#L131) · [第 12 条 · 禁止](行为规范001.lean#L262) · [第 14 条 · 条件义务](条文补录401.lean#L314) · [第 18 条 · 禁止行为](条文补录001.lean#L706) · [第 24 条 · 禁止](行为规范001.lean#L266) · [第 28 条 · 日数余量](条文补录001.lean#L723) · [第 30 条 · 罚款区间](数值规则.lean#L104) · [第 31 条 · 罚款区间](条文补录001.lean#L736) |
| [抚顺市城市绿化管理条例](原文/抚顺市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f) | 32 | [第 5 条 · 并列义务](条文补录401.lean#L327) · [第 6 条 · 禁止](行为规范001.lean#L273) · [第 7 条 · 分项义务](条文补录301.lean#L321) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 义务](行为规范001.lean#L277) · [第 13 条 · 禁止](行为规范001.lean#L281) · [第 15 条 · 禁止](行为规范001.lean#L285) · [第 18 条 · 条件义务](条文补录401.lean#L340) · [第 19 条 · 任一情形](条文补录001.lean#L760) · [第 20 条 · 禁止行为](条文补录001.lean#L777) · [第 24 条 · 任一情形](条文补录001.lean#L794) · [第 25 条 · 罚款区间](条文补录001.lean#L812) · [第 27 条 · 罚款区间](数值规则.lean#L122) |
| [抚顺市城市道路管理条例](原文/抚顺市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L340) · [第 9 条 · 日数余量](条文补录001.lean#L829) · [第 11 条 · 条件禁止](条文补录401.lean#L353) · [第 14 条 · 分项义务](条文补录301.lean#L357) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 20 条 · 分句条件义务](条文补录601.lean#L170) · [第 21 条 · 禁止行为](条文补录001.lean#L843) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L132) · [第 23 条 · 分项义务](条文补录301.lean#L377) · [第 26 条 · 数量上限](条文补录101.lean#L194) · [第 28 条 · 条件义务](条文补录401.lean#L366) · [第 30 条 · 日数余量](条文补录001.lean#L860) · [第 32 条 · 列举情形之一](条文补录301.lean#L398) · [第 34 条 · 义务](行为规范001.lean#L292) · [第 35 条 · 批准或同意等前提](条文补录501.lean#L145) · [第 36 条 · 罚款上限](条文补录101.lean#L205) · [第 37 条 · 罚款上限](条文补录101.lean#L219) · [第 38 条 · 罚款区间](条文补录001.lean#L875) · [第 39 条 · 罚款区间](条文补录001.lean#L890) · [第 40 条 · 罚款上限](条文补录101.lean#L230) · [第 41 条 · 罚款区间](数值规则.lean#L135) · [第 42 条 · 罚款上限](条文补录101.lean#L245) · [第 43 条 · 罚款上限](条文补录101.lean#L259) |
| [抚顺市堆场扬尘污染防治条例](原文/抚顺市堆场扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20) | 17 | [第 2 条 · 地域和事项](条文补录301.lean#L419) · [第 6 条 · 数量下限](条文补录101.lean#L270) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 9 条 · 分句条件义务](条文补录601.lean#L196) · [第 10 条 · 义务](行为规范001.lean#L299) · [第 11 条 · 义务](行为规范001.lean#L303) · [第 12 条 · 罚款区间](条文补录001.lean#L905) · [第 13 条 · 罚款区间](条文补录001.lean#L922) · [第 14 条 · 罚款区间](条文补录001.lean#L937) · [第 15 条 · 罚款区间](数值规则.lean#L148) · [第 17 条 · 施行日](条文补录001.lean#L950) |
| [抚顺市客运出租汽车管理条例](原文/抚顺市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741) | 45 | [第 3 条 · 地域和事项](条文补录301.lean#L436) · [第 6 条 · 义务](行为规范001.lean#L310) · [第 7 条 · 阶段义务](条文补录501.lean#L158) · [第 9 条 · 全部条件](条文补录001.lean#L963) · [第 10 条 · 日数余量](条文补录001.lean#L982) · [第 11 条 · 分项义务](条文补录301.lean#L452) · [第 12 条 · 条件义务](条文补录401.lean#L379) · [第 15 条 · 分项义务](条文补录301.lean#L473) · [第 16 条 · 禁止](行为规范001.lean#L314) · [第 17 条 · 义务](行为规范001.lean#L318) · [第 21 条 · 分项义务](条文补录301.lean#L495) · [第 22 条 · 分项义务](条文补录301.lean#L519) · [第 25 条 · 义务](行为规范001.lean#L322) · [第 27 条 · 义务](行为规范001.lean#L326) · [第 28 条 · 义务](行为规范001.lean#L330) · [第 29 条 · 日数余量](条文补录001.lean#L998) · [第 32 条 · 罚款区间](数值规则.lean#L161) · [第 35 条 · 任一情形](条文补录001.lean#L1012) · [第 39 条 · 任一情形](条文补录001.lean#L1029) · [第 43 条 · 义务](行为规范001.lean#L334) |
| [抚顺市居家养老服务条例](原文/抚顺市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5) | 42 | [第 2 条 · 地域和事项](条文补录301.lean#L545) · [第 8 条 · 义务](行为规范001.lean#L341) · [第 10 条 · 阶段义务](条文补录501.lean#L171) · [第 12 条 · 条件义务](条文补录401.lean#L392) · [第 20 条 · 义务](行为规范001.lean#L345) · [第 27 条 · 义务](行为规范001.lean#L349) · [第 29 条 · 义务](行为规范001.lean#L353) · [第 30 条 · 义务](行为规范001.lean#L357) · [第 33 条 · 义务](行为规范001.lean#L361) · [第 35 条 · 义务](行为规范001.lean#L365) · [第 36 条 · 义务](行为规范001.lean#L369) · [第 37 条 · 义务](行为规范001.lean#L373) · [第 38 条 · 义务](行为规范001.lean#L377) · [第 42 条 · 施行日](条文补录001.lean#L1048) |
| [抚顺市志愿服务条例](原文/抚顺市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8) | 26 | [第 16 条 · 义务](行为规范001.lean#L50) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L209) |
| [抚顺市技术市场管理条例](原文/抚顺市技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698) | 22 | [第 11 条 · 期限余量](数值规则.lean#L174) · [第 12 条 · 禁止](行为规范001.lean#L384) · [第 14 条 · 禁止行为](条文补录001.lean#L1061) |
| [抚顺市排水管理条例](原文/抚顺市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57) | 39 | [第 6 条 · 义务](行为规范001.lean#L391) · [第 10 条 · 分句条件禁止](条文补录601.lean#L222) · [第 12 条 · 条件禁止](条文补录401.lean#L405) · [第 15 条 · 日数余量](条文补录001.lean#L1080) · [第 16 条 · 条件义务](条文补录401.lean#L418) · [第 17 条 · 分项义务](条文补录301.lean#L561) · [第 21 条 · 条件义务](条文补录401.lean#L431) · [第 26 条 · 条件义务](条文补录401.lean#L444) · [第 29 条 · 并列义务](条文补录401.lean#L457) · [第 30 条 · 义务](行为规范001.lean#L395) · [第 32 条 · 禁止](行为规范001.lean#L399) · [第 33 条 · 条件义务](条文补录401.lean#L470) · [第 35 条 · 罚款区间](数值规则.lean#L187) · [第 36 条 · 罚款区间](条文补录001.lean#L1093) · [第 37 条 · 罚款区间](条文补录001.lean#L1106) · [第 38 条 · 罚款区间](条文补录001.lean#L1119) |
| [抚顺市政务数据资源共享开放条例](原文/抚顺市政务数据资源共享开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db) | 31 | [第 21 条 · 期限余量](数值规则.lean#L200) · [第 24 条 · 工作日数余量](条文补录001.lean#L1132) · [第 25 条 · 义务](行为规范001.lean#L406) · [第 27 条 · 义务](行为规范001.lean#L410) · [第 28 条 · 义务](行为规范001.lean#L414) · [第 29 条 · 义务](行为规范001.lean#L418) |
| [抚顺市文明行为促进条例](原文/抚顺市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L581) · [第 4 条 · 分项义务](条文补录301.lean#L597) · [第 11 条 · 义务](行为规范001.lean#L425) · [第 12 条 · 义务](行为规范001.lean#L429) · [第 13 条 · 分项义务](条文补录301.lean#L620) · [第 19 条 · 并列义务](条文补录401.lean#L483) · [第 25 条 · 义务](行为规范001.lean#L433) · [第 28 条 · 义务](行为规范001.lean#L437) · [第 30 条 · 罚款区间](数值规则.lean#L216) |
| [抚顺市未成年人保护条例](原文/抚顺市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754) | 28 | [第 2 条 · 未满周岁](条文补录101.lean#L286) · [第 4 条 · 分项义务](条文补录301.lean#L641) · [第 9 条 · 义务](行为规范001.lean#L444) · [第 12 条 · 两项禁止](条文补录601.lean#L235) · [第 14 条 · 禁止行为](条文补录001.lean#L1147) · [第 20 条 · 条件义务](条文补录401.lean#L496) · [第 21 条 · 义务](行为规范001.lean#L448) · [第 23 条 · 义务](行为规范001.lean#L452) · [第 24 条 · 义务与禁止](条文补录601.lean#L248) |
| [抚顺市机动车停车条例](原文/抚顺市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca) | 34 | [第 10 条 · 分项义务](条文补录301.lean#L661) · [第 11 条 · 列举情形之一](条文补录301.lean#L683) · [第 13 条 · 禁止行为](条文补录001.lean#L1166) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 19 条 · 分句条件义务](条文补录601.lean#L261) · [第 27 条 · 分项义务](条文补录301.lean#L705) · [第 29 条 · 列举情形之一](条文补录301.lean#L726) · [第 33 条 · 罚款区间](数值规则.lean#L231) |
| [抚顺市森林资源保护条例](原文/抚顺市森林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6) | 41 | [第 13 条 · 日数余量](条文补录001.lean#L1184) · [第 15 条 · 条件义务](条文补录401.lean#L522) · [第 17 条 · 条件义务](条文补录401.lean#L535) · [第 18 条 · 分句条件义务](条文补录601.lean#L274) · [第 29 条 · 日数余量](条文补录001.lean#L1200) · [第 32 条 · 任一情形](条文补录001.lean#L1213) · [第 33 条 · 义务](行为规范001.lean#L459) · [第 34 条 · 罚款区间](条文补录001.lean#L1230) · [第 37 条 · 倍数罚款](条文补录101.lean#L297) · [第 38 条 · 罚款区间](条文补录001.lean#L1246) · [41](施行日期.lean#L1) |
| [抚顺市殡葬管理条例](原文/抚顺市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3) | 39 | [第 3 条 · 地域和事项](条文补录301.lean#L747) · [第 8 条 · 条件义务](条文补录401.lean#L548) · [第 9 条 · 数量上限](条文补录101.lean#L317) · [第 11 条 · 条件义务](条文补录401.lean#L561) · [第 13 条 · 数量上限](条文补录101.lean#L329) · [第 15 条 · 条件义务](条文补录401.lean#L574) · [第 28 条 · 倍数罚款](条文补录101.lean#L340) · [第 29 条 · 倍数罚款](条文补录101.lean#L354) · [第 30 条 · 倍数罚款](条文补录101.lean#L368) · [第 31 条 · 罚款上限](条文补录101.lean#L382) · [第 33 条 · 倍数罚款](条文补录101.lean#L396) |
| [抚顺市河道管理条例](原文/抚顺市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb) | 33 | [第 12 条 · 数量下限](条文补录101.lean#L410) · [第 14 条 · 禁止行为](条文补录001.lean#L1259) · [第 15 条 · 并列义务](条文补录401.lean#L613) · [第 16 条 · 日数余量](条文补录001.lean#L1280) · [第 23 条 · 条件义务](条文补录401.lean#L626) · [第 26 条 · 罚款区间](条文补录001.lean#L1294) · [第 27 条 · 任一情形](条文补录001.lean#L1311) · [第 28 条 · 罚款区间](数值规则.lean#L244) · [第 29 条 · 罚款区间](条文补录001.lean#L1329) · [第 30 条 · 罚款上限](条文补录101.lean#L422) |
| [抚顺市法治宣传教育条例](原文/抚顺市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370) | 21 | [第 6 条 · 义务](行为规范001.lean#L57) · [第 13 条 · 义务](行为规范001.lean#L61) · [第 16 条 · 义务](行为规范001.lean#L65) |
| [抚顺市烟花爆竹燃放管理条例](原文/抚顺市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870) | 21 | [第 6 条 · 全部条件](条文补录001.lean#L1342) · [第 13 条 · 期限余量](数值规则.lean#L257) · [第 14 条 · 分句条件义务](条文补录601.lean#L287) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L300) |
| [抚顺市物业管理条例](原文/抚顺市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514) | 72 | [第 2 条 · 地域和事项](条文补录301.lean#L763) · [第 8 条 · 义务](行为规范001.lean#L466) · [第 13 条 · 日数余量](条文补录001.lean#L1364) · [第 14 条 · 日数余量](条文补录001.lean#L1379) · [第 15 条 · 分句条件义务](条文补录601.lean#L313) · [第 17 条 · 任一情形](条文补录001.lean#L1392) · [第 18 条 · 数量上限](条文补录101.lean#L433) · [第 19 条 · 日数余量](条文补录001.lean#L1410) · [第 22 条 · 期限余量](数值规则.lean#L270) · [第 23 条 · 义务](行为规范001.lean#L470) · [第 26 条 · 阶段义务](条文补录501.lean#L184) · [第 27 条 · 阶段义务](条文补录501.lean#L197) · [第 31 条 · 日数余量](条文补录001.lean#L1430) · [第 32 条 · 义务](行为规范001.lean#L474) · [第 33 条 · 阶段义务](条文补录501.lean#L210) · [第 35 条 · 日数余量](条文补录001.lean#L1443) · [第 37 条 · 阶段禁止](条文补录501.lean#L223) · [第 43 条 · 分句条件义务](条文补录601.lean#L326) · [第 44 条 · 数量下限](条文补录101.lean#L446) · [第 49 条 · 条件义务](条文补录401.lean#L639) · [第 50 条 · 数量上限](条文补录101.lean#L459) · [第 53 条 · 条件义务](条文补录401.lean#L652) · [第 55 条 · 义务](行为规范001.lean#L478) · [第 57 条 · 义务](行为规范001.lean#L482) · [第 58 条 · 分项禁止](条文补录301.lean#L779) · [第 60 条 · 条件义务](条文补录401.lean#L665) · [第 61 条 · 数量上限](条文补录101.lean#L473) · [第 62 条 · 并列义务](条文补录401.lean#L678) · [第 63 条 · 义务](行为规范001.lean#L486) · [第 64 条 · 义务](行为规范001.lean#L490) · [第 67 条 · 罚款区间](条文补录001.lean#L1457) |
| [抚顺市生活垃圾分类管理条例](原文/抚顺市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L811) · [第 8 条 · 义务](行为规范001.lean#L497) · [第 11 条 · 义务](行为规范001.lean#L501) · [第 15 条 · 义务](行为规范001.lean#L505) · [第 17 条 · 分项义务](条文补录301.lean#L827) · [第 19 条 · 义务](行为规范001.lean#L509) · [第 22 条 · 分项义务](条文补录301.lean#L845) · [第 28 条 · 分项义务](条文补录301.lean#L867) · [第 33 条 · 义务](行为规范001.lean#L513) · [第 34 条 · 义务](行为规范001.lean#L517) · [第 38 条 · 义务](行为规范001.lean#L521) · [第 41 条 · 罚款区间](条文补录001.lean#L1470) · [第 42 条 · 罚款区间](数值规则.lean#L283) · [第 43 条 · 罚款区间](条文补录001.lean#L1483) |
| [抚顺市矿山地质环境保护条例](原文/抚顺市矿山地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73) | 27 | [第 8 条 · 分项义务](条文补录301.lean#L886) · [第 10 条 · 分项义务](条文补录301.lean#L906) · [第 11 条 · 条件下的义务与禁止](条文补录601.lean#L339) · [第 20 条 · 罚款区间](条文补录001.lean#L1496) · [第 21 条 · 罚款区间](条文补录001.lean#L1509) · [第 22 条 · 罚款区间](数值规则.lean#L296) · [第 23 条 · 罚款上限](条文补录101.lean#L484) |
| [抚顺市红色资源保护利用条例](原文/抚顺市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1) | 37 | [第 10 条 · 数量下限](条文补录101.lean#L495) · [第 11 条 · 义务](行为规范001.lean#L528) · [第 13 条 · 分项义务](条文补录301.lean#L927) · [第 15 条 · 阶段义务](条文补录501.lean#L236) · [第 16 条 · 义务](行为规范001.lean#L532) · [第 18 条 · 禁止行为](条文补录001.lean#L1522) · [第 37 条 · 施行日](条文补录001.lean#L1540) |
| [抚顺市老年人权益保障条例](原文/抚顺市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1) | 33 | [第 11 条 · 分句条件义务](条文补录601.lean#L352) · [第 18 条 · 并列义务](条文补录401.lean#L691) · [第 20 条 · 数量下限](条文补录101.lean#L508) · [第 24 条 · 分句条件义务](条文补录601.lean#L365) |
| [抚顺市职工劳动权益保障条例](原文/抚顺市职工劳动权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L946) · [第 7 条 · 义务](行为规范001.lean#L539) · [第 10 条 · 义务与禁止](条文补录601.lean#L378) · [第 11 条 · 义务](行为规范001.lean#L543) · [第 12 条 · 期限余量](数值规则.lean#L309) · [第 13 条 · 义务与禁止](条文补录601.lean#L391) · [第 15 条 · 义务与禁止](条文补录601.lean#L404) · [第 17 条 · 分句条件义务](条文补录601.lean#L417) · [第 19 条 · 罚款区间](条文补录001.lean#L1553) |
| [抚顺市自主创新促进条例](原文/抚顺市自主创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc) | 40 | [第 5 条 · 义务](行为规范001.lean#L72) · [第 10 条 · 义务](行为规范001.lean#L76) · [第 19 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 义务](行为规范001.lean#L84) · [第 25 条 · 义务](行为规范001.lean#L88) · [第 37 条 · 义务](行为规范001.lean#L92) |
| [抚顺市节约能源条例](原文/抚顺市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207) | 41 | [第 5 条 · 义务](行为规范001.lean#L550) · [第 8 条 · 义务](行为规范001.lean#L554) · [第 9 条 · 义务](行为规范001.lean#L558) · [第 10 条 · 义务](行为规范001.lean#L562) · [第 11 条 · 义务](行为规范001.lean#L566) · [第 17 条 · 义务](行为规范001.lean#L570) · [第 18 条 · 义务](行为规范001.lean#L574) · [第 24 条 · 义务](行为规范001.lean#L578) · [第 26 条 · 义务](行为规范001.lean#L582) · [第 28 条 · 义务](行为规范001.lean#L586) · [第 32 条 · 义务](行为规范001.lean#L590) · [第 34 条 · 条件义务](条文补录401.lean#L704) · [第 37 条 · 倍数罚款](条文补录101.lean#L519) · [第 38 条 · 罚款区间](数值规则.lean#L323) |
| [抚顺市非税收入管理条例](原文/抚顺市非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1) | 33 | [第 3 条 · 地域和事项](条文补录301.lean#L962) · [第 10 条 · 义务](行为规范001.lean#L597) · [第 11 条 · 义务](行为规范001.lean#L601) · [第 15 条 · 数量下限](条文补录101.lean#L533) · [第 16 条 · 任一情形](条文补录001.lean#L1566) · [第 17 条 · 期限余量](数值规则.lean#L336) · [第 20 条 · 义务](行为规范001.lean#L605) · [第 21 条 · 义务](行为规范001.lean#L609) · [第 23 条 · 分项禁止](条文补录301.lean#L978) · [第 25 条 · 义务](行为规范001.lean#L613) · [第 27 条 · 工作日数余量](条文补录001.lean#L1584) · [第 28 条 · 罚款区间](条文补录001.lean#L1599) · [第 29 条 · 罚款区间](条文补录001.lean#L1612) · [第 30 条 · 罚款区间](条文补录001.lean#L1625) |
| [抚顺市机动车排气污染防治条例](原文/抚顺市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ec9376d146f2) | 31 | — |
| [抚顺市气象灾害防御条例](原文/抚顺市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b33896a017b343abb50046e) | 待核 | — |
