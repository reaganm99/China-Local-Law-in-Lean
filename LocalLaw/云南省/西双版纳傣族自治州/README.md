# 西双版纳傣族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **4 件**。其中 4 件合计 **128 条**，0 件条数待核。已开始 4 件，含 85 条规则和 2 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [西双版纳傣族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064)

索引公布日 2022-06-01，施行日 2022-07-01。

> 第十三条　村（居）民委员会、村（居）民小组可以通过村规民约、居民公约、"一事一议"等，约定乡村清洁费收取、保洁员聘用等事项，报乡（镇）人民政府、街道办事处、农场社区管委会备案。清洁费标准应当综合考虑经济社会发展水平、村（居）民承受能力、清洁成本等因素合理确定。
> 村（居）民委员会、村（居）民小组应当定期公布清洁费收支使用情况，接受群众监督。

[第 13 条 · 乡村清洁费约定与管理 · 查看 Lean 形式化](西双版纳傣族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁费约定与管理。核查清洁费事项是否经约定并向相应主管单位备案，费标准是否综合考虑三项明列因素并合理确定，以及是否定期公开收支使用情况、接受群众监督。 -/
def ruralFeeComplies
    (agreed filed development affordability cost reasonable published oversight : Bool) : Bool :=
  agreed && filed && development && affordability && cost && reasonable && published && oversight

theorem filingDoesNotReplaceFeeAssessment (development affordability cost reasonable : Bool) :
    ruralFeeComplies true true development affordability cost reasonable true true =
      (development && affordability && cost && reasonable) := by
  cases development <;> cases affordability <;> cases cost <;> cases reasonable <;> rfl

example : ruralFeeComplies true true true true true true true true = true := by decide
example : ruralFeeComplies true true true false true true true true = false := by decide
example : ruralFeeComplies true false true true true true true true = false := by decide
```

</details>

> 第十四条　鼓励村（居）民委员会、村（居）民小组委托市场主体承接垃圾的清扫、收集、转运和处置工作。
> 从事收集、贮存、运输、利用、处置垃圾、废弃物的单位和个人应当采取符合技术规范的措施，防止发生扬散、流失、渗漏等，造成二次污染。

[第 14 条 · 垃圾和废弃物作业的二次污染防控 · 查看 Lean 形式化](西双版纳傣族自治州乡村清洁条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾和废弃物作业的二次污染防控。收集、贮存、运输、利用、处置作业须采取符合技术规范的措施，防止扬散、流失、渗漏等导致二次污染。 -/
def wasteHandlingComplies (technical scatter loss leakage other : Bool) : Bool :=
  technical && scatter && loss && leakage && other

theorem lossPreventionStillNeeded (scatter leakage other : Bool) :
    wasteHandlingComplies true scatter false leakage other = false := by
  simp [wasteHandlingComplies]

example : wasteHandlingComplies true true true true true = true := by decide
example : wasteHandlingComplies true true true false true = false := by decide
example : wasteHandlingComplies false true true true true = false := by decide
```

</details>

### [西双版纳傣族自治州病媒生物预防控制管理办法](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d)

索引公布日 2025-03-31，施行日 2025-05-01。

> 第五条　自治州、县（市）人民政府应当加强病媒生物预防控制工作领导，组织制定病媒生物预防控制规划，加强环境卫生综合治理和基础设施建设，将病媒生物预防控制工作经费列入本级财政预算。

[第 5 条 · 自治州和县（市）财政预算 · 查看 Lean 形式化](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州和县（市）财政预算。自治州及县（市）人民政府应将本级相关工作经费列入本级财政预算。 -/
def bothBudgetsIncludeFunds (prefectureIncluded countyIncluded : Bool) : Bool :=
  prefectureIncluded && countyIncluded

theorem eachGovernmentIncludesFundsInOwnBudget (prefectureIncluded countyIncluded : Bool) :
    bothBudgetsIncludeFunds prefectureIncluded countyIncluded = true ↔
      prefectureIncluded = true ∧ countyIncluded = true := by
  cases prefectureIncluded <;> cases countyIncluded <;> decide

example : bothBudgetsIncludeFunds true true = true := by decide
example : bothBudgetsIncludeFunds true false = false := by decide
```

</details>

> 第二十条　任何单位和个人有权投诉、举报影响病媒生物预防控制的行为。
> 县（市）爱卫会应当建立病媒生物预防控制投诉举报制度，设立公布举报信箱、投诉电话，依法核实、处理举报投诉，并以适当形式及时答复处理情况。

[第 20 条 · 县（市）投诉举报的行政处理 · 查看 Lean 形式化](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）投诉举报的行政处理。县（市）爱卫会应建立制度，设立公布举报信箱和投诉电话，依法核实、处理并及时以适当形式答复。 -/
def complaintProcedureSatisfied
    (system mailbox phone verified handled replied : Bool) : Bool :=
  system && mailbox && phone && verified && handled && replied

theorem completedHandlingRequiresTimelyReply (replied : Bool) :
    complaintProcedureSatisfied true true true true true replied = true ↔
      replied = true := by
  cases replied <;> decide

example : complaintProcedureSatisfied true true true true true true = true := by decide
example : complaintProcedureSatisfied true true true true true false = false := by decide
```

</details>

> 第二十三条　本办法自2025年5月1日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250501 day

theorem boundary : ¬ started 20250430 ∧ started 20250501 := by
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
| [西双版纳傣族自治州乡村清洁条例](原文/西双版纳傣族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14005.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14003.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14009.lean#L10) · [第 6 条 · 同一记录办理事项核对](条文补录14002.lean#L11) · [第 7 条 · 指定主体实际经办的核对](条文补录14008.lean#L10) · [第 8 条 · 职责清单中适用项目的记录](条文补录14006.lean#L12) · [第 9 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 11 条 · 明列事项的承办核对](条文补录14007.lean#L12) · [第 12 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [13](西双版纳傣族自治州乡村清洁条例.lean#L11) · [14](西双版纳傣族自治州乡村清洁条例.lean#L30) · [第 15 条 · 适用语境与履行义务](条文补录14011.lean#L11) · [第 18 条 · 工作措施与目标分列核对](条文补录14010.lean#L12) · [第 19 条 · 机构身份与应办事项记录](条文补录14009.lean#L28) · [第 20 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 22 条 · 处理依据转引核对](条文补录14004.lean#L11) · [第 23 条 · 处理依据转引核对](条文补录14004.lean#L29) · [第 24 条 · 施行日](条文补录14201.lean#L14) |
| [西双版纳傣族自治州病媒生物预防控制管理办法](原文/西双版纳傣族自治州病媒生物预防控制管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d) | 23 | [5](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L11) · [20](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L27) · [23](施行日期.lean#L1) |
| [云南省西双版纳傣族自治州自然保护区管理条例](原文/云南省西双版纳傣族自治州自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 5 条 · 并列原则核对](条文补录1401.lean#L13) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 并列三项任务](条文补录1101.lean#L13) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 制定编制主体](条文补录2201.lean#L12) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 罚款区间](条文补录001.lean#L14) · [第 19 条 · 罚款区间](数值规则.lean#L11) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L10) |
| [西双版纳傣族自治州人民代表大会及其常务委员会立法条例](原文/西双版纳傣族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L13) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 可选行为记录](条文补录9901.lean#L12) · [第 29 条 · 可选办理方式](条文补录3101.lean#L26) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 过半数](条文补录101.lean#L26) · [第 37 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 38 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 41 条 · 期限余量](数值规则.lean#L27) · [第 43 条 · 日数余量](条文补录001.lean#L27) · [第 44 条 · 日数余量](条文补录001.lean#L41) · [第 46 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 47 条 · 条件义务](条文补录401.lean#L28) · [第 48 条 · 数量下限](条文补录101.lean#L39) · [第 49 条 · 义务](行为规范001.lean#L23) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 51 条 · 主体许可行为](条文补录901.lean#L25) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 54 条 · 义务](行为规范001.lean#L27) · [第 55 条 · 义务](行为规范001.lean#L31) |
