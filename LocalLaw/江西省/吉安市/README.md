# 吉安市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 9 件合计 **415 条**，1 件条数待核。已开始 9 件，含 351 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [吉安市“井冈山”农产品区域公用品牌促进条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834)

索引公布日 2026-06-08，施行日 2026-09-01。

> 第三条　“井冈山”农产品区域公用品牌实行统一标识，标识由以下元素组合构成：
> （一）黄色、毛体文字“井岡山”；
> （二）水波纹轮廓背景；
> （三）红色底色。
> “井冈山”农产品区域公用品牌的名称、标识、宣传用语等应当规范使用。

[第 3 条 · 统一标识的三项组成元素 · 查看 Lean 形式化](吉安市“井冈山”农产品区域公用品牌促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一标识的三项组成元素。标识须同时具备黄色毛体文字“井岡山”、水波纹轮廓背景及红色底色 -/
def hasRequiredMarkElements (yellowMaoText rippleOutline redBackground : Bool) : Bool :=
  yellowMaoText && rippleOutline && redBackground

theorem missingRedBackgroundFails (yellowMaoText rippleOutline : Bool) :
    hasRequiredMarkElements yellowMaoText rippleOutline false = false := by
  cases yellowMaoText <;> cases rippleOutline <;> decide

example : hasRequiredMarkElements true true true = true := by decide
example : hasRequiredMarkElements true true false = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府应当将“井冈山”农产品区域公用品牌建设、保护和发展工作纳入本级国民经济和社会发展规划，将品牌建设、保护和发展资金列入本级财政预算。
> 乡镇人民政府、街道办事处应当做好本辖区内的“井冈山”农产品区域公用品牌发展工作，协助有关部门做好品牌保护的相关工作。

[第 5 条 · 第一款的市县政府规划和财政预算义务 · 查看 Lean 形式化](吉安市“井冈山”农产品区域公用品牌促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的市县政府规划和财政预算义务。市、县（市、区）人民政府须将品牌工作纳入本级发展规划，并将相关资金列入本级财政预算 -/
def fulfillsPlanningAndBudget (workInPlan fundsInBudget : Bool) : Bool :=
  workInPlan && fundsInBudget

theorem planningStillRequiresBudget (fundsInBudget : Bool) :
    fulfillsPlanningAndBudget true fundsInBudget = fundsInBudget := by
  cases fundsInBudget <;> decide

example : fulfillsPlanningAndBudget true true = true := by decide
example : fulfillsPlanningAndBudget true false = false := by decide
```

</details>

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

### [吉安市水库水质保护条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa)

索引公布日 2020-12-22，施行日 2020-12-22。

> 第十三条　水库水质保护区的具体范围应当结合水库面积、功能、地形地貌、生态环境、汇水状况等情况，一般按照下列标准划定：
> （一）水域范围：库区内校核洪水位以下对应的水域；
> （二）陆域范围：大中型水库以库区内校核洪水位以上500米范围内的陆域（不超过库区流域分水岭）；小型水库以库区内校核洪水位以上200米范围内的陆域（不超过库区流域分水岭）。

[第 13 条 · 一般划定标准中的陆域范围 · 查看 Lean 形式化](吉安市水库水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般划定标准中的陆域范围。大中型水库的陆域距离上限为五百米，小型水库为二百米，两者均不得超过流域分水岭 -/
def inOrdinaryLandBoundary (largeOrMedium : Bool) (metresAboveFloodLevel : Nat)
    (withinWatershedDivide : Bool) : Bool :=
  decide (metresAboveFloodLevel ≤ (if largeOrMedium then 500 else 200)) &&
    withinWatershedDivide

theorem smallReservoirOverLimit (metresAboveFloodLevel : Nat)
    (h : 200 < metresAboveFloodLevel) (withinWatershedDivide : Bool) :
    inOrdinaryLandBoundary false metresAboveFloodLevel withinWatershedDivide = false := by
  have tooFar : ¬ metresAboveFloodLevel ≤ 200 := Nat.not_le_of_gt h
  simp [inOrdinaryLandBoundary, tooFar]

example : inOrdinaryLandBoundary false 200 true = true := by decide
example : inOrdinaryLandBoundary true 500 false = false := by decide
example : inOrdinaryLandBoundary true 501 true = false := by decide
```

</details>

> 第三十五条　乡镇人民政府、街道办事处、水库管理单位、所有权人或者使用权人应当加强对水库水域的日常巡查，对危害水库水质的行为进行劝阻和制止，劝阻和制止无效的，应当及时向有关主管部门报告，并协助有关主管部门依法处理。

[第 35 条 · 巡查主体对危害水质行为的报告义务 · 查看 Lean 形式化](吉安市水库水质保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 巡查主体对危害水质行为的报告义务。乡镇政府、街道办事处、水库管理单位、所有权人或使用权人劝阻和制止危害水质行为无效时，应及时向主管部门报告 -/
inductive PatrolRole where
  | townshipGovernment | subdistrictOffice | reservoirManager | owner | user | other
  deriving DecidableEq

def mustReportWaterHarm (role : PatrolRole) (harmsWater interventionEffective : Bool) : Bool :=
  decide (role ≠ .other) && harmsWater && !interventionEffective

theorem ineffectiveInterventionRequiresReport (role : PatrolRole)
    (h : role ≠ .other) :
    mustReportWaterHarm role true false = true := by
  simp [mustReportWaterHarm, h]

example : mustReportWaterHarm .owner true false = true := by decide
example : mustReportWaterHarm .owner true true = false := by decide
example : mustReportWaterHarm .other true false = false := by decide
```

</details>

### [吉安市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553)

按索引 2017-03-29 公布版本，2017-03-29 施行。

> 第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](吉安市立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [江西武功山风景名胜区——吉安武功山景区条例](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb)

索引公布日 2021-10-20，施行日 2022-01-01。

> 第二十二条　[禁止对]{.mark}吉安武功山景区内的湖泊、溪流、泉水、瀑布、池潭等水域，[进行截流、改向或者作其他改变。但是，法律、行政法规另有规定的除外。]{.mark}
> 吉安武功山景区内的地下水资源（含地热水、矿泉水等）依法实行取水许可制度和水资源有偿使用制度。

[第 22 条 · 第一款的地表水域改变及例外 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的地表水域改变及例外。景区内的湖泊等水域原则上禁止截流、改向或以其他方式改变，法律或行政法规另有规定的除外 -/
def waterAlterationProhibited (inScenicArea altersSurfaceWater
    lawException administrativeRegulationException : Bool) : Bool :=
  inScenicArea && altersSurfaceWater && !(lawException || administrativeRegulationException)

theorem statutoryExceptionRemovesProhibition (inScenicArea altersSurfaceWater
    administrativeRegulationException : Bool) :
    waterAlterationProhibited inScenicArea altersSurfaceWater true
      administrativeRegulationException = false := by
  simp [waterAlterationProhibited]

example : waterAlterationProhibited true true false false = true := by decide
example : waterAlterationProhibited true true false true = false := by decide
```

</details>

> 第三十八条　吉安武功山景区应当出售和认可江西武功山统一制式的通票、联票和单项票，通票、联票的价格不得高于各单项票的价格之和。旅游者有权选择购买其中的单项票，各景区不得向旅游者强行出售通票、联票。

[第 38 条 · 统一通票和联票的价格上限 · 查看 Lean 形式化](江西武功山风景名胜区——吉安武功山景区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一通票和联票的价格上限。通票、联票的价格不得超过各单项票的价格之和 -/
def bundlePriceWithinCap (bundlePrice : Nat) (singleTicketPrices : List Nat) : Bool :=
  decide (bundlePrice ≤ singleTicketPrices.sum)

theorem bundleAboveSumFails (bundlePrice : Nat) (singleTicketPrices : List Nat)
    (h : singleTicketPrices.sum < bundlePrice) :
    bundlePriceWithinCap bundlePrice singleTicketPrices = false := by
  simp [bundlePriceWithinCap, Nat.not_le_of_gt h]

example : bundlePriceWithinCap 50 [20, 30] = true := by decide
example : bundlePriceWithinCap 51 [20, 30] = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [吉安市“井冈山”农产品区域公用品牌促进条例](原文/吉安市“井冈山”农产品区域公用品牌促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](吉安市“井冈山”农产品区域公用品牌促进条例.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14206.lean#L11) · [5](吉安市“井冈山”农产品区域公用品牌促进条例.lean#L30) · [第 6 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [第 7 条 · 协同职责核对](条文补录2801.lean#L13) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 10 条 · 机构身份与应办事项记录](条文补录14205.lean#L10) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 机构身份与应办事项记录](条文补录14205.lean#L28) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 15 条 · 适用语境与履行义务](条文补录14206.lean#L28) · [第 16 条 · 推动职责核对](条文补录2801.lean#L26) · [第 17 条 · 并列义务](条文补录401.lean#L15) · [第 18 条 · 机构身份与应办事项记录](条文补录14205.lean#L46) · [第 19 条 · 处分对象及认定核对](条文补录14201.lean#L11) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L11) · [21](施行日期.lean#L1) |
| [吉安市水库水质保护条例](原文/吉安市水库水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 并列义务](条文补录401.lean#L67) · [第 8 条 · 层级履行核对](条文补录4701.lean#L43) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 11 条 · 层级履行核对](条文补录4701.lean#L58) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [13](吉安市水库水质保护条例.lean#L11) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 并列公开核对](条文补录2301.lean#L40) · [第 16 条 · 普遍禁止](条文补录701.lean#L40) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 24 条 · 规定要求核对](条文补录1401.lean#L39) · [第 25 条 · 编制文件](条文补录1601.lean#L90) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 标准规范核对](条文补录1401.lean#L52) · [第 28 条 · 并列行为核对](条文补录2301.lean#L54) · [第 29 条 · 层级履行核对](条文补录4701.lean#L73) · [第 31 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 32 条 · 推进职责核对](条文补录2801.lean#L65) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L116) · [35](吉安市水库水质保护条例.lean#L33) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 37 条 · 义务](行为规范001.lean#L107) · [第 38 条 · 法律法规转致](条文补录1001.lean#L117) · [第 39 条 · 任一情形](条文补录001.lean#L594) · [第 40 条 · 罚款区间](数值规则.lean#L54) · [第 41 条 · 罚款区间](条文补录001.lean#L612) · [第 42 条 · 罚款区间](条文补录001.lean#L625) · [第 43 条 · 罚款区间](条文补录001.lean#L645) · [第 45 条 · 罚款区间](条文补录001.lean#L659) · [第 46 条 · 罚款区间](条文补录001.lean#L672) · [第 47 条 · 罚款区间](条文补录001.lean#L687) · [第 48 条 · 罚款区间](条文补录001.lean#L701) · [第 50 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 51 条 · 适用语境与选择办理](条文补录14601.lean#L11) · [第 52 条 · 施行日](条文补录14202.lean#L14) |
| [吉安市立法条例](原文/吉安市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 13 条 · 征求职责核对](条文补录2801.lean#L78) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L114) · [第 16 条 · 征求职责核对](条文补录2801.lean#L91) · [第 17 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 18 条 · 分句条件义务](条文补录601.lean#L144) · [第 19 条 · 报告报送要求](条文补录2401.lean#L11) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L104) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 30 条 · 全体过半数核对](条文补录14802.lean#L12) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 32 条 · 条件义务](条文补录401.lean#L80) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 条件许可行为](条文补录901.lean#L25) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 37 条 · 邀请职责核对](条文补录2801.lean#L117) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 39 条 · 条件义务](条文补录401.lean#L93) · [第 40 条 · 阶段义务](条文补录501.lean#L67) · [第 41 条 · 报告报送要求](条文补录2401.lean#L24) · [42](吉安市立法条例.lean#L13) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 44 条 · 事前授权分支核对](条文补录3701.lean#L68) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 46 条 · 过半数](条文补录101.lean#L274) · [第 48 条 · 可选办理方式](条文补录3101.lean#L82) · [第 49 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 50 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 51 条 · 并列行为核对](条文补录2301.lean#L68) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 53 条 · 阶段义务](条文补录501.lean#L80) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 55 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 56 条 · 义务](行为规范001.lean#L118) · [第 57 条 · 过半数](条文补录101.lean#L289) · [第 58 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 59 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 61 条 · 义务](行为规范001.lean#L122) · [第 62 条 · 及时办理](条文补录1201.lean#L78) · [第 63 条 · 日数余量](条文补录001.lean#L714) · [第 64 条 · 主体许可行为](条文补录901.lean#L38) · [第 65 条 · 义务](行为规范001.lean#L126) · [第 66 条 · 施行日](条文补录14202.lean#L28) |
| [江西武功山风景名胜区——吉安武功山景区条例](原文/江西武功山风景名胜区——吉安武功山景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 义务](行为规范001.lean#L133) · [第 5 条 · 清单职责适用](条文补录2001.lean#L27) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 8 条 · 义务](行为规范001.lean#L137) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 公示公开要求](条文补录2401.lean#L37) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 12 条 · 会同办理](条文补录1201.lean#L91) · [第 13 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 16 条 · 主语或事项与履行记录](条文补录14801.lean#L30) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 20 条 · 主体权利行使](条文补录901.lean#L51) · [22](江西武功山风景名胜区——吉安武功山景区条例.lean#L11) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 25 条 · 主语或事项与履行记录](条文补录14801.lean#L48) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 32 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 34 条 · 书面方式](条文补录1201.lean#L104) · [第 35 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 36 条 · 主体许可行为](条文补录901.lean#L64) · [第 37 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [38](江西武功山风景名胜区——吉安武功山景区条例.lean#L30) · [第 39 条 · 义务](行为规范001.lean#L141) · [第 40 条 · 义务](行为规范001.lean#L145) · [第 41 条 · 罚款区间](数值规则.lean#L67) · [第 43 条 · 罚款区间](条文补录001.lean#L728) · [第 44 条 · 罚款区间](条文补录001.lean#L742) · [第 45 条 · 罚款区间](条文补录001.lean#L755) · [第 46 条 · 罚款区间](条文补录001.lean#L772) |
| [吉安市住宅物业管理条例](原文/吉安市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 4 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 并列三项任务](条文补录1101.lean#L13) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 9 条 · 全部条件](条文补录001.lean#L14) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 条件义务](条文补录401.lean#L28) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 15 条 · 日数余量](条文补录001.lean#L34) · [第 16 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 17 条 · 日数余量](条文补录001.lean#L50) · [第 18 条 · 日数余量](条文补录001.lean#L74) · [第 19 条 · 业主参与及过半同意](条文补录201.lean#L32) · [第 20 条 · 义务](行为规范001.lean#L19) · [第 21 条 · 列举情形之一](条文补录301.lean#L50) · [第 22 条 · 数量下限](条文补录101.lean#L13) · [第 23 条 · 并列义务](条文补录401.lean#L54) · [第 24 条 · 日数余量](条文补录001.lean#L89) · [第 25 条 · 日数余量](条文补录001.lean#L111) · [第 26 条 · 日数余量](条文补录001.lean#L127) · [第 27 条 · 工作日数余量](条文补录001.lean#L143) · [第 28 条 · 数量上限](条文补录101.lean#L35) · [第 29 条 · 义务](行为规范001.lean#L23) · [第 30 条 · 期限余量](数值规则.lean#L11) · [第 32 条 · 两项禁止分句核对](条文补录4901.lean#L12) · [第 33 条 · 数量上限](条文补录101.lean#L58) · [第 34 条 · 分句条件义务](条文补录601.lean#L14) · [第 35 条 · 日数余量](条文补录001.lean#L157) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 37 条 · 日数余量](条文补录001.lean#L178) · [第 39 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 40 条 · 条件许可行为](条文补录901.lean#L12) · [第 41 条 · 日数余量](条文补录001.lean#L205) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 43 条 · 分句条件禁止](条文补录601.lean#L40) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 45 条 · 禁止](行为规范001.lean#L27) · [第 46 条 · 数量下限](条文补录101.lean#L77) · [第 47 条 · 禁止行为](条文补录001.lean#L221) · [第 48 条 · 义务](行为规范001.lean#L31) · [第 49 条 · 日数余量](条文补录001.lean#L242) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 51 条 · 分项禁止](条文补录301.lean#L71) · [第 52 条 · 并列行为核对](条文补录2301.lean#L12) · [第 53 条 · 数量上限](条文补录101.lean#L96) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 55 条 · 数量上限](条文补录101.lean#L110) · [第 56 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 58 条 · 数量下限](条文补录101.lean#L124) · [第 59 条 · 义务](行为规范001.lean#L35) · [第 60 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 61 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 62 条 · 罚款区间](条文补录001.lean#L257) · [第 63 条 · 罚款区间](条文补录001.lean#L273) · [第 64 条 · 罚款区间](条文补录001.lean#L287) · [第 65 条 · 罚款区间](条文补录001.lean#L300) · [第 66 条 · 任一情形](条文补录001.lean#L314) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 68 条 · 可选参照与事项核对](条文补录8501.lean#L11) |
| [吉安市城市市容和环境卫生管理条例](原文/吉安市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L100) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L42) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 9 条 · 依规办理核对](条文补录3801.lean#L12) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 13 条 · 标准规范核对](条文补录1401.lean#L13) · [第 14 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 15 条 · 禁止](行为规范001.lean#L46) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 17 条 · 义务与禁止](条文补录601.lean#L66) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 19 条 · 及时办理](条文补录1201.lean#L13) · [第 20 条 · 禁止](行为规范001.lean#L50) · [第 21 条 · 分项义务](条文补录301.lean#L116) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 24 条 · 禁止行为](条文补录001.lean#L331) · [第 25 条 · 义务](行为规范001.lean#L54) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 27 条 · 两项禁止](条文补录601.lean#L79) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 29 条 · 及时办理](条文补录1201.lean#L26) · [第 31 条 · 禁止](行为规范001.lean#L58) · [第 32 条 · 义务](行为规范001.lean#L62) · [第 33 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 35 条 · 分项义务](条文补录301.lean#L138) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L352) · [第 39 条 · 罚款区间](条文补录001.lean#L365) · [第 40 条 · 罚款区间](条文补录001.lean#L378) · [第 41 条 · 罚款区间](条文补录001.lean#L392) · [第 42 条 · 罚款区间](条文补录001.lean#L405) · [第 43 条 · 限期指令核对](条文补录2601.lean#L12) · [第 44 条 · 罚款区间](条文补录001.lean#L420) · [第 45 条 · 罚款区间](条文补录001.lean#L435) · [第 46 条 · 罚款区间](条文补录001.lean#L448) · [第 47 条 · 罚款区间](条文补录001.lean#L462) · [第 48 条 · 罚款区间](数值规则.lean#L28) · [第 49 条 · 罚款区间](条文补录001.lean#L478) · [第 50 条 · 罚款区间](条文补录001.lean#L492) · [第 51 条 · 罚款区间](条文补录001.lean#L505) · [第 52 条 · 罚款区间](条文补录001.lean#L520) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 57 条 · 施行日](条文补录14401.lean#L14) |
| [吉安市工业固体废物污染环境防治条例](原文/吉安市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 并列三项任务](条文补录1101.lean#L26) · [第 7 条 · 及时办理](条文补录1201.lean#L39) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L69) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L73) · [第 16 条 · 义务](行为规范001.lean#L77) · [第 17 条 · 数量上限](条文补录101.lean#L138) · [第 18 条 · 鼓励事项](条文补录1501.lean#L12) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 20 条 · 并列依据核对](条文补录2301.lean#L26) · [第 21 条 · 数量下限](条文补录101.lean#L150) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 23 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 24 条 · 阶段义务](条文补录501.lean#L28) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 27 条 · 罚款区间](条文补录001.lean#L533) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 29 条 · 罚款区间](数值规则.lean#L41) · [第 30 条 · 倍数罚款](条文补录101.lean#L162) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L65) · [第 32 条 · 法律法规转致](条文补录1001.lean#L78) · [第 33 条 · 施行日](条文补录001.lean#L547) |
| [吉安市殡葬管理条例](原文/吉安市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 9 条 · 义务](行为规范001.lean#L84) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 规划方案核对](条文补录1401.lean#L26) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 14 条 · 制定编制主体](条文补录2201.lean#L12) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 禁止行为](条文补录001.lean#L560) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L88) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 23 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 27 条 · 义务](行为规范001.lean#L92) · [第 29 条 · 义务](行为规范001.lean#L96) · [第 31 条 · 数量上限](条文补录101.lean#L176) · [第 32 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 34 条 · 倍数罚款](条文补录101.lean#L190) · [第 35 条 · 倍数罚款](条文补录101.lean#L204) · [第 36 条 · 倍数罚款](条文补录101.lean#L218) · [第 37 条 · 限期指令核对](条文补录2601.lean#L26) · [第 38 条 · 倍数罚款](条文补录101.lean#L232) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 40 条 · 倍数罚款](条文补录101.lean#L248) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 42 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 44 条 · 施行日](条文补录001.lean#L581) |
| [吉安市烟花爆竹燃放管理条例](原文/吉安市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6) | 25 | [第 8 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [第 19 条 · 未满周岁](条文补录101.lean#L262) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 23 条 · 法律法规转致](条文补录1001.lean#L156) |
| [吉安市文明行为促进条例](原文/吉安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175e3b571c514e3) | 待核 | — |
