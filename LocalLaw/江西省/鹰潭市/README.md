# 鹰潭市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **355 条**，0 件条数待核。已开始 11 件，含 304 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [鹰潭市信江饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806)

索引公布日 2018-12-27，施行日 2019-06-01。

> 第八条　市、区（市）人民政府（管委会）应当建设应急备用水源工程或者联网供水，建立健全应急水源保护措施，并制定城乡饮用水安全应急预案。

[第 8 条 · 应急供水与预案 · 查看 Lean 形式化](鹰潭市信江饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急供水与预案。相应政府应当建设应急备用水源工程或者联网供水，并建立健全应急水源保护措施及制定城乡饮用水安全应急预案。 -/
def emergencyWaterRequirements (backup connected protection plan : Bool) : Bool :=
  (backup || connected) && protection && plan

theorem interconnectedSupplySatisfiesSupplyRequirement (backup : Bool) :
    emergencyWaterRequirements backup true true true = true := by
  cases backup <;> rfl

example : emergencyWaterRequirements false true true true = true := rfl
example : emergencyWaterRequirements true false true false = false := rfl
```

</details>

> 第十七条　在信江饮用水水源二级保护区内除适用本条例第十五条、第十六条的规定外，还禁止下列行为:
> （一）设置排污口；
> （二）新建、改建、扩建排放污染物的建设项目；
> （三）使用农药；
> （四）从事水上餐饮、水上娱乐或者洲滩野炊、露营；
> （五）船舶排放含油污水、生活污水，或进行危害性货物过驳作业；
> （六）开垦种植蔬菜等农作物；
> （七）法律、法规禁止的其他行为。

[第 17 条 · 第二级保护区内第四项列举的活动 · 查看 Lean 形式化](鹰潭市信江饮用水水源保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二级保护区内第四项列举的活动。二级保护区内禁止从事水上餐饮、水上娱乐或者洲滩野炊、露营。 -/
def secondaryZoneActivityProhibition
    (inZone dining recreation sandbarPicnic sandbarCamping : Prop) : Prop :=
  inZone ∧ (dining ∨ recreation ∨ sandbarPicnic ∨ sandbarCamping)

theorem secondaryZoneListedActivityTriggersProhibition
    {inZone dining recreation sandbarPicnic sandbarCamping : Prop}
    (location : inZone) (activity : dining ∨ recreation ∨ sandbarPicnic ∨ sandbarCamping) :
    secondaryZoneActivityProhibition inZone dining recreation sandbarPicnic sandbarCamping :=
  ⟨location, activity⟩

example : secondaryZoneActivityProhibition True False False True False := by
  exact ⟨trivial, Or.inr (Or.inr (Or.inl trivial))⟩
example : ¬ secondaryZoneActivityProhibition False True False False False := by
  intro prohibited
  exact prohibited.1
```

</details>

### [鹰潭市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49)

索引公布日 2017-06-07，施行日 2017-06-07。

> 第五条　下列事项由市人民代表大会制定法规：
> （一）涉及市城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项；
> （二）涉及市人民代表大会及其常务委员会立法程序方面的事项；
> （三）法律规定应当由设区的市人民代表大会制定法规的其他事项。

[第 5 条 · 法规制定机关 · 查看 Lean 形式化](鹰潭市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规制定机关。特别重大事项、涉及市人大及其常委会立法程序的事项以及法律规定应由市人大制定法规的其他事项均由市人大制定法规。 -/
def cityCongressRequired (particularlyImportant legislativeProcedure legallyReserved : Prop) : Prop :=
  particularlyImportant ∨ legislativeProcedure ∨ legallyReserved

theorem legislativeProcedureRequiresCityCongress
    {particularlyImportant legislativeProcedure legallyReserved : Prop}
    (procedure : legislativeProcedure) :
    cityCongressRequired particularlyImportant legislativeProcedure legallyReserved :=
  Or.inr (Or.inl procedure)

example : cityCongressRequired False True False := Or.inr (Or.inl trivial)
example : ¬ cityCongressRequired False False False := by
  intro reserved
  rcases reserved with impossible | impossible | impossible <;> exact impossible
```

</details>

> 第六条　除应当由市人民代表大会制定法规以外的下列事项，市人民代表大会常务委员会可以制定法规：
> （一）市城乡建设与管理、环境保护、历史文化保护等方面需要具体规定的事项；
> （二）市人民代表大会依法授权常务委员会作出规定的事项；
> （三）法律规定可以由设区的市人民代表大会常务委员会制定法规的其他事项。
> 在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的法规进行部分修改和补充，但不得同该法规的基本原则相抵触。

[第 6 条 · 常委会制定法规及闭会期间部分修改补充 · 查看 Lean 形式化](鹰潭市立法条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会制定法规及闭会期间部分修改补充。常委会可就第一款所列且未保留给市人大的事项制定法规。闭会期间可部分修改和补充市人大制定的法规，但不得抵触其基本原则。 -/
def committeeMayEnact (reserved specificRule delegated legallyAllowed : Prop) : Prop :=
  ¬ reserved ∧ (specificRule ∨ delegated ∨ legallyAllowed)

def committeeMayPartlyRevise
    (congressInRecess congressEnacted isPartial conflictsWithPrinciples : Prop) : Prop :=
  congressInRecess ∧ congressEnacted ∧ isPartial ∧ ¬ conflictsWithPrinciples

theorem reservedMatterExcludesCommitteeEnactment
    {reserved specificRule delegated legallyAllowed : Prop} (reservation : reserved) :
    ¬ committeeMayEnact reserved specificRule delegated legallyAllowed := by
  intro authority
  exact authority.1 reservation

theorem principlesConflictExcludesPartialRevision
    {congressInRecess congressEnacted isPartial conflictsWithPrinciples : Prop}
    (conflict : conflictsWithPrinciples) :
    ¬ committeeMayPartlyRevise congressInRecess congressEnacted isPartial conflictsWithPrinciples := by
  intro authority
  exact authority.2.2.2 conflict

example : committeeMayEnact False False True False :=
  ⟨id, Or.inr (Or.inl trivial)⟩
example : ¬ committeeMayEnact True True True True :=
  reservedMatterExcludesCommitteeEnactment trivial
example : committeeMayPartlyRevise True True True False :=
  ⟨trivial, trivial, trivial, id⟩
example : ¬ committeeMayPartlyRevise True True True True :=
  principlesConflictExcludesPartialRevision trivial
```

</details>

### [江西阳际峰国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658)

索引公布日 2026-08-13。

> 第三十七条　本条例自2026年12月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [鹰潭市信江饮用水水源保护条例](原文/鹰潭市信江饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L25) · [8](鹰潭市信江饮用水水源保护条例.lean#L11) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 13 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 禁止行为](条文补录001.lean#L14) · [17](鹰潭市信江饮用水水源保护条例.lean#L26) · [第 18 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 22 条 · 义务](行为规范001.lean#L81) · [第 24 条 · 并列行为核对](条文补录2301.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L85) · [第 27 条 · 并列义务](条文补录401.lean#L28) · [第 28 条 · 义务](行为规范001.lean#L89) · [第 29 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 32 条 · 义务](行为规范001.lean#L93) · [第 33 条 · 分句条件义务](条文补录601.lean#L53) · [第 34 条 · 处理依据转引核对](条文补录14201.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L36) · [第 36 条 · 罚款区间](数值规则.lean#L24) · [第 37 条 · 罚款区间](条文补录001.lean#L49) · [第 38 条 · 罚款区间](条文补录001.lean#L62) · [第 39 条 · 罚款区间](条文补录001.lean#L75) · [第 40 条 · 罚款区间](条文补录001.lean#L88) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 42 条 · 本法规术语与完整定义的双向比对](条文补录14203.lean#L12) · [第 43 条 · 施行日](条文补录001.lean#L102) |
| [鹰潭市立法条例](原文/鹰潭市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49) | 68 | [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L12) · [5](鹰潭市立法条例.lean#L11) · [6](鹰潭市立法条例.lean#L33) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 主体许可行为](条文补录901.lean#L38) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 11 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 15 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 17 条 · 报告报送要求](条文补录2401.lean#L11) · [第 18 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 29 条 · 过半数](条文补录101.lean#L24) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L41) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 35 条 · 派员职责核对](条文补录2801.lean#L52) · [第 36 条 · 阶段义务](条文补录501.lean#L54) · [第 37 条 · 条件义务](条文补录401.lean#L54) · [第 38 条 · 阶段义务](条文补录501.lean#L67) · [第 39 条 · 报告报送要求](条文补录2401.lean#L24) · [第 40 条 · 数量下限](条文补录101.lean#L37) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 可选决策程序](条文补录3101.lean#L96) · [第 46 条 · 可选办理方式](条文补录3101.lean#L110) · [第 47 条 · 过半数](条文补录101.lean#L48) · [第 48 条 · 决定审批主体](条文补录2201.lean#L25) · [第 49 条 · 通知告知要求](条文补录2401.lean#L37) · [第 50 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 51 条 · 阶段义务](条文补录501.lean#L80) · [第 52 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 53 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 55 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 56 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 57 条 · 过半数](条文补录101.lean#L61) · [第 58 条 · 依规办理核对](条文补录3801.lean#L54) · [第 60 条 · 条件许可行为](条文补录901.lean#L51) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [第 63 条 · 主体许可行为](条文补录901.lean#L64) · [第 64 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 66 条 · 义务](行为规范001.lean#L16) · [第 67 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 68 条 · 施行日](条文补录14202.lean#L14) |
| [江西阳际峰国家级自然保护区条例](原文/江西阳际峰国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658) | 37 | [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L23) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L35) · [第 25 条 · 义务](行为规范001.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L43) · [第 28 条 · 条件义务](条文补录401.lean#L15) · [第 29 条 · 义务](行为规范001.lean#L47) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 31 条 · 并列三项任务](条文补录1101.lean#L13) · [第 32 条 · 义务](行为规范001.lean#L51) · [第 33 条 · 主体许可行为](条文补录901.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L55) · [第 35 条 · 义务](行为规范001.lean#L59) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L11) · [37](施行日期.lean#L1) |
| [鹰潭市优化营商环境若干规定](原文/鹰潭市优化营商环境若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L66) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L70) · [第 11 条 · 义务](行为规范001.lean#L74) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 14 条 · 并列两项任务](条文补录1101.lean#L39) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 期限余量](数值规则.lean#L11) · [第 18 条 · 依规办理核对](条文补录3801.lean#L12) · [第 19 条 · 施行日](条文补录14401.lean#L14) |
| [鹰潭市大上清宫遗址保护管理规定](原文/鹰潭市大上清宫遗址保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 阶段义务](条文补录501.lean#L28) · [第 7 条 · 按项核对明列禁止](条文补录9301.lean#L29) · [第 8 条 · 义务](行为规范001.lean#L100) · [第 9 条 · 义务](行为规范001.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L108) · [第 11 条 · 义务](行为规范001.lean#L112) · [第 12 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 14 条 · 罚款上限](条文补录101.lean#L13) · [第 15 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 16 条 · 施行日](条文补录001.lean#L115) |
| [鹰潭市建设工地扬尘污染防治管理办法](原文/鹰潭市建设工地扬尘污染防治管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 按项核对明列职责](条文补录9301.lean#L46) · [第 7 条 · 按项核对明列职责](条文补录9301.lean#L63) · [第 8 条 · 分句条件义务](条文补录601.lean#L66) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L79) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 16 条 · 罚款区间](条文补录001.lean#L128) · [第 17 条 · 罚款区间](条文补录001.lean#L144) · [第 18 条 · 罚款区间](条文补录001.lean#L159) · [第 19 条 · 罚款区间](条文补录001.lean#L172) · [第 20 条 · 罚款区间](数值规则.lean#L37) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 22 条 · 施行日](条文补录001.lean#L185) |
| [鹰潭市文明行为促进条例](原文/鹰潭市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 义务](行为规范001.lean#L119) · [第 9 条 · 分项义务](条文补录301.lean#L47) · [第 10 条 · 分项义务](条文补录301.lean#L68) · [第 11 条 · 分项义务](条文补录301.lean#L89) · [第 12 条 · 分项义务](条文补录301.lean#L110) · [第 13 条 · 分项义务](条文补录301.lean#L131) · [第 14 条 · 分项义务](条文补录301.lean#L152) · [第 15 条 · 并列三项任务](条文补录1101.lean#L52) · [第 16 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [第 20 条 · 并列两项任务](条文补录1101.lean#L78) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 加强工作](条文补录1701.lean#L51) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 24 条 · 鼓励事项](条文补录1501.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L123) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 29 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 31 条 · 施行日](条文补录001.lean#L198) |
| [鹰潭市智慧城市促进条例](原文/鹰潭市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列两项任务](条文补录1101.lean#L91) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 9 条 · 义务](行为规范001.lean#L130) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 11 条 · 并列公开核对](条文补录2301.lean#L26) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 16 条 · 并列两项任务](条文补录1101.lean#L104) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 21 条 · 并列两项任务](条文补录1101.lean#L117) · [第 22 条 · 义务](行为规范001.lean#L134) · [第 23 条 · 并列三项任务](条文补录1101.lean#L130) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 26 条 · 两项措施逐项核对](条文补录14801.lean#L12) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 28 条 · 办理程度核对](条文补录2501.lean#L13) · [第 29 条 · 义务](行为规范001.lean#L138) · [第 30 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 31 条 · 义务](行为规范001.lean#L142) · [第 32 条 · 并列三项任务](条文补录1101.lean#L143) · [第 33 条 · 并列三项任务](条文补录1101.lean#L156) · [第 34 条 · 义务](行为规范001.lean#L146) · [第 35 条 · 义务](行为规范001.lean#L150) · [第 36 条 · 义务](行为规范001.lean#L154) · [第 37 条 · 义务](行为规范001.lean#L158) · [第 38 条 · 义务](行为规范001.lean#L162) · [第 39 条 · 义务](行为规范001.lean#L166) · [第 40 条 · 义务](行为规范001.lean#L170) · [第 41 条 · 并列两项任务](条文补录1101.lean#L169) · [第 42 条 · 并列两项任务](条文补录1101.lean#L182) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 44 条 · 会同办理](条文补录1201.lean#L13) · [第 46 条 · 并列原则核对](条文补录1401.lean#L26) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 48 条 · 处分对象及实施权限核对](条文补录8701.lean#L11) · [第 49 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 50 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 51 条 · 施行日](条文补录001.lean#L211) |
| [鹰潭市海绵城市规划建设管理条例](原文/鹰潭市海绵城市规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L173) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 阶段义务](条文补录501.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L177) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 11 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 禁止](行为规范001.lean#L181) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 16 条 · 并列两项任务](条文补录1101.lean#L195) · [第 17 条 · 层级履行核对](条文补录4701.lean#L73) · [第 18 条 · 义务](行为规范001.lean#L185) · [第 19 条 · 义务](行为规范001.lean#L189) · [第 20 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 22 条 · 赔偿和致损归属核对](条文补录13701.lean#L29) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 24 条 · 施行日](条文补录001.lean#L224) |
| [鹰潭市烟花爆竹销售燃放管理条例](原文/鹰潭市烟花爆竹销售燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358) | 21 | [第 2 条 · 地域和事项](条文补录301.lean#L190) · [第 3 条 · 并列两项任务](条文补录1101.lean#L208) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 9 条 · 分项义务](条文补录301.lean#L206) · [第 10 条 · 日数余量](条文补录001.lean#L237) · [第 14 条 · 主体权利行使](条文补录901.lean#L25) · [第 15 条 · 罚款区间](条文补录001.lean#L252) · [第 16 条 · 罚款区间](数值规则.lean#L50) · [第 17 条 · 罚款区间](条文补录001.lean#L265) · [第 18 条 · 罚款区间](条文补录001.lean#L278) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 20 条 · 法律法规转致](条文补录1001.lean#L78) · [第 21 条 · 施行日](条文补录001.lean#L291) |
| [鹰潭市耕地污染防治办法](原文/鹰潭市耕地污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L226) · [第 3 条 · 义务](行为规范001.lean#L196) · [第 4 条 · 层级履行核对](条文补录4701.lean#L88) · [第 5 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 6 条 · 立即办理](条文补录1201.lean#L26) · [第 7 条 · 并列三项任务](条文补录1101.lean#L221) · [第 8 条 · 义务](行为规范001.lean#L200) · [第 9 条 · 条件义务](条文补录401.lean#L80) · [第 10 条 · 条件禁止](条文补录401.lean#L93) · [第 11 条 · 标准规范核对](条文补录1401.lean#L39) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 13 条 · 条件义务](条文补录401.lean#L106) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 15 条 · 规定要求核对](条文补录1401.lean#L52) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 17 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [第 18 条 · 罚款区间](数值规则.lean#L63) · [第 19 条 · 罚款上限](条文补录101.lean#L74) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 21 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 22 条 · 依规办理核对](条文补录3801.lean#L68) · [第 23 条 · 施行日](条文补录001.lean#L304) |
