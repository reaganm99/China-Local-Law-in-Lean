# 宜春市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **434 条**，0 件条数待核。已开始 11 件，含 381 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宜春市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb)

索引公布日 2026-04-07，施行日 2026-04-07。

> 第十六条　住宅区内按照规划建设的地上停车库以及不属于人民防空工程的地下停车位，开发建设单位依法取得专有部分权属登记后，方能出售、出租，并应当优先满足本住宅区业主需求。

[第 16 条 · 开发建设单位出售或者出租住宅区内按规划建设的地上停车库 · 查看 Lean 形式化](宜春市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发建设单位出售或者出租住宅区内按规划建设的地上停车库。出售、出租前须依法取得专有部分权属登记，并须优先满足本住宅区业主需求。 -/
def compliesWithGroundGarageSaleOrLeaseRequirements
    (registered ownerDemandPrioritized : Bool) : Bool :=
  registered && ownerDemandPrioritized

theorem registrationDoesNotSatisfyOwnerPriority (registered : Bool) :
    compliesWithGroundGarageSaleOrLeaseRequirements registered false = false := by
  simp [compliesWithGroundGarageSaleOrLeaseRequirements]

example : compliesWithGroundGarageSaleOrLeaseRequirements true true = true := rfl
example : compliesWithGroundGarageSaleOrLeaseRequirements false true = false := rfl
```

</details>

> 第五十条　业主不得违反法律、法规以及管理规约，将住宅改变为经营性用房。业主将住宅改变为经营性用房的，除遵守法律、法规以及管理规约外，应当经有利害关系的业主一致同意。

[第 50 条 · 业主将住宅改变为经营性用房 · 查看 Lean 形式化](宜春市住宅物业管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主将住宅改变为经营性用房。除遵守法律、法规及管理规约外，还须经有利害关系的业主一致同意。 -/
def satisfiesResidentialConversionRequirements
    (compliesWithLaw compliesWithCovenant unanimousAffectedOwnerConsent : Bool) : Bool :=
  compliesWithLaw && compliesWithCovenant && unanimousAffectedOwnerConsent

theorem missingUnanimityPrecludesCompliance (compliesWithLaw compliesWithCovenant : Bool) :
    satisfiesResidentialConversionRequirements compliesWithLaw compliesWithCovenant false = false := by
  simp [satisfiesResidentialConversionRequirements]

example : satisfiesResidentialConversionRequirements true true true = true := rfl
example : satisfiesResidentialConversionRequirements true false true = false := rfl
```

</details>

### [宜春市城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a)

2022年10月28日通过，2022年11月25日江西省人大常委会批准，2022年12月7日公布，2023年1月1日施行。

> 第九条（节录）
> （三）按照步行十五分钟便民生活圈、服务半径一千至一千五百米的标准规划建设，新建农贸市场经营面积不少于一千平方米。

[第 9 条 · 第（三）项（节录） · 查看 Lean 形式化](宜春市城区农贸市场管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 只核对本项中的经营面积门槛。用有理数记录平方米，可表示不足整平方米的面积。
步行生活圈、服务半径及其他选址条件另行核对。 -/
def MeetsOperatingAreaRequirement (isNew : Bool) (squareMetres : Rat) : Prop :=
  isNew = true → 1000 ≤ squareMetres

theorem new_market_meets_area_requirement (squareMetres : Rat) :
    MeetsOperatingAreaRequirement true squareMetres ↔ 1000 ≤ squareMetres := by
  simp [MeetsOperatingAreaRequirement]

example : MeetsOperatingAreaRequirement true 1000 := by
  rw [new_market_meets_area_requirement]
  decide
example : ¬ MeetsOperatingAreaRequirement true (1999 / 2) := by
  rw [new_market_meets_area_requirement]
  decide +kernel
example : MeetsOperatingAreaRequirement false (1999 / 2) := by
  simp [MeetsOperatingAreaRequirement]
```

</details>

### [宜春市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c)

索引公布日 2020-12-08，施行日 2021-01-01。

> 第三十三条　单位和个人有权通过口头、信函、电子邮件、拨打12345政府服务热线等方式投诉、举报不文明行为，对不履行或者不适当履行文明行为促进工作职责的单位及其工作人员，提出意见和建议。
> 接到投诉、举报和意见建议的部门，应当依法及时调查处理，对举报人、投诉人的身份信息等应当予以保密。

[第 33 条 · 接到不文明行为投诉或者举报的部门 · 查看 Lean 形式化](宜春市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接到不文明行为投诉或者举报的部门。部门应当依法及时调查处理，并对投诉人、举报人的身份信息等予以保密。 -/
def complaintOrReportDuties (receivedComplaint receivedReport : Bool) : Bool × Bool :=
  let duty := receivedComplaint || receivedReport
  (duty, duty)

theorem reportTriggersInvestigationAndConfidentiality (receivedComplaint : Bool) :
    complaintOrReportDuties receivedComplaint true = (true, true) := by
  cases receivedComplaint <;> rfl

example : complaintOrReportDuties true false = (true, true) := rfl
example : complaintOrReportDuties false false = (false, false) := rfl
```

</details>

> 第三十六条　违反本条例规定实施不文明行为，当事人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚；违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。

[第 36 条 · 违反本条例实施的不文明行为，限不予行政处罚分支 · 查看 Lean 形式化](宜春市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反本条例实施的不文明行为，限不予行政处罚分支。违法行为轻微、及时纠正且未造成危害后果的，不予行政处罚。 -/
def qualifiesForNoPenalty (minor correctedPromptly causedHarm : Bool) : Bool :=
  minor && correctedPromptly && !causedHarm

theorem harmBlocksThisNoPenaltyGround (minor correctedPromptly : Bool) :
    qualifiesForNoPenalty minor correctedPromptly true = false := by
  simp [qualifiesForNoPenalty]

example : qualifiesForNoPenalty true true false = true := rfl
example : qualifiesForNoPenalty true false false = false := rfl
```

</details>

### [江西武功山风景名胜区——宜春明月山景区条例](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c)

索引公布日 2021-10-20，施行日 2022-01-01。

> 第二十二条　禁止对宜春明月山景区内的湖泊、溪流、泉水、瀑布、池潭等水域，进行截流、改向或者作其他改变。但是，法律、行政法规另有规定的除外。
> 宜春明月山景区内的地下水资源（含地热水、矿泉水等）依法实行取水许可制度和水资源有偿使用制度。

[第 22 条 · 对宜春明月山景区内水域实施截流、改向或者其他改变 · 查看 Lean 形式化](江西武功山风景名胜区——宜春明月山景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对宜春明月山景区内水域实施截流、改向或者其他改变。原则上禁止改变景区内水域，法律、行政法规另有规定的除外。 -/
def scenicWatersAlterationProhibited
    (withinScenicArea changesWater statutoryOrAdministrativeException : Bool) : Bool :=
  withinScenicArea && changesWater && !statutoryOrAdministrativeException

theorem alteringScenicWatersProhibitedWithoutException
    {withinScenicArea changesWater : Bool}
    (inArea : withinScenicArea = true) (alteration : changesWater = true) :
    scenicWatersAlterationProhibited withinScenicArea changesWater false = true := by
  simp [scenicWatersAlterationProhibited, inArea, alteration]

example : scenicWatersAlterationProhibited true true false = true := rfl
example : scenicWatersAlterationProhibited true true true = false := rfl
```

</details>

> 第三十五条　宜春明月山景区应当出售和认可江西武功山统一制式的通票、联票和单项票，通票、联票的价格不得高于各单项票的价格之和。旅游者有权选择购买其中的单项票，景区不得向旅游者强行出售通票、联票。

[第 35 条 · 宜春明月山景区统一制式通票和联票的定价 · 查看 Lean 形式化](江西武功山风景名胜区——宜春明月山景区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宜春明月山景区统一制式通票和联票的定价。通票、联票的价格不得高于各单项票价格之和。 -/
def satisfiesPackageTicketPriceCap (packagePrice : Nat) (individualPrices : List Nat) : Prop :=
  packagePrice ≤ individualPrices.sum

theorem priceAboveIndividualSumViolatesCap (packagePrice : Nat) (individualPrices : List Nat)
    (aboveCap : individualPrices.sum < packagePrice) :
    ¬ satisfiesPackageTicketPriceCap packagePrice individualPrices :=
  Nat.not_le_of_lt aboveCap

example : satisfiesPackageTicketPriceCap 10 [4, 6] := by
  unfold satisfiesPackageTicketPriceCap
  decide
example : ¬ satisfiesPackageTicketPriceCap 11 [4, 6] := by
  unfold satisfiesPackageTicketPriceCap
  decide
```

</details>

### [宜春市居民住宅区消防安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11)

索引公布日 2026-04-09。

> 第十三条　本规定自2026年5月1日起施行。

[第 13 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [宜春市住宅物业管理条例](原文/宜春市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 分项义务](条文补录301.lean#L14) · [第 6 条 · 分项义务](条文补录301.lean#L36) · [第 7 条 · 分项义务](条文补录301.lean#L62) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 9 条 · 支持事项](条文补录1501.lean#L26) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 13 条 · 公示公开要求](条文补录2401.lean#L11) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L14) · [16](宜春市住宅物业管理条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 日数余量](条文补录001.lean#L14) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 日数余量](条文补录001.lean#L31) · [第 23 条 · 按项核对权利行使](条文补录9301.lean#L29) · [第 24 条 · 分项义务](条文补录301.lean#L83) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 日数余量](条文补录001.lean#L50) · [第 27 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 28 条 · 公示公开要求](条文补录2401.lean#L24) · [第 29 条 · 日数余量](条文补录001.lean#L66) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 31 条 · 分项义务](条文补录301.lean#L108) · [第 32 条 · 任一情形](条文补录001.lean#L91) · [第 33 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 34 条 · 逐年办理](条文补录1201.lean#L13) · [第 35 条 · 列举情形之一](条文补录301.lean#L128) · [第 36 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 37 条 · 日数余量](条文补录001.lean#L109) · [第 39 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 40 条 · 分项义务](条文补录301.lean#L149) · [第 41 条 · 禁止行为](条文补录001.lean#L136) · [第 43 条 · 日数余量](条文补录001.lean#L158) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 46 条 · 日数余量](条文补录001.lean#L172) · [第 47 条 · 数量上限](条文补录101.lean#L13) · [第 48 条 · 禁止行为](条文补录001.lean#L192) · [第 49 条 · 条件义务](条文补录401.lean#L28) · [50](宜春市住宅物业管理条例.lean#L27) · [第 51 条 · 条件义务](条文补录401.lean#L41) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 54 条 · 义务](行为规范001.lean#L24) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 57 条 · 罚款区间](条文补录001.lean#L217) · [第 58 条 · 罚款区间](条文补录001.lean#L231) · [第 59 条 · 任一情形](条文补录001.lean#L244) · [第 60 条 · 法律法规转致](条文补录1001.lean#L26) · [第 61 条 · 参照执行与事项核对](条文补录8501.lean#L11) |
| [宜春市城区农贸市场管理条例](原文/宜春市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 条件义务](条文补录401.lean#L67) · [9](宜春市城区农贸市场管理条例.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L80) · [第 11 条 · 层级履行核对](条文补录4701.lean#L13) · [第 12 条 · 并列两项任务](条文补录1101.lean#L39) · [第 13 条 · 日数余量](条文补录001.lean#L319) · [第 14 条 · 并列原则核对](条文补录1401.lean#L39) · [第 15 条 · 全部条件](条文补录001.lean#L333) · [第 16 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 17 条 · 数量下限](条文补录101.lean#L25) · [第 18 条 · 分项义务](条文补录301.lean#L175) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 21 条 · 清单义务适用](条文补录2001.lean#L13) · [第 23 条 · 提前量](条文补录101.lean#L47) · [第 24 条 · 制定文件](条文补录1601.lean#L12) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 层级履行核对](条文补录4701.lean#L28) · [第 27 条 · 并列两项任务](条文补录1101.lean#L52) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 29 条 · 罚款区间](条文补录001.lean#L349) · [第 30 条 · 罚款区间](条文补录001.lean#L364) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 施行日](条文补录001.lean#L377) |
| [宜春市文明行为促进条例](原文/宜春市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L253) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L76) · [第 8 条 · 义务](行为规范001.lean#L80) · [第 10 条 · 禁止行为](条文补录001.lean#L573) · [第 11 条 · 禁止行为](条文补录001.lean#L591) · [第 12 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 13 条 · 禁止行为](条文补录001.lean#L610) · [第 14 条 · 禁止行为](条文补录001.lean#L630) · [第 16 条 · 禁止行为](条文补录001.lean#L649) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 18 条 · 鼓励事项](条文补录1501.lean#L54) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 21 条 · 并列两项任务](条文补录1101.lean#L78) · [第 23 条 · 鼓励事项](条文补录1501.lean#L82) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 27 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 30 条 · 并列两项任务](条文补录1101.lean#L104) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L40) · [33](宜春市文明行为促进条例.lean#L11) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 35 条 · 罚款区间](数值规则.lean#L52) · [36](宜春市文明行为促进条例.lean#L28) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) |
| [江西武功山风景名胜区——宜春明月山景区条例](原文/江西武功山风景名胜区——宜春明月山景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 义务](行为规范001.lean#L152) · [第 6 条 · 义务](行为规范001.lean#L156) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 8 条 · 条件义务](条文补录401.lean#L236) · [第 9 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 10 条 · 会同办理](条文补录1201.lean#L143) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 12 条 · 鼓励事项](条文补录1501.lean#L110) · [第 13 条 · 须事先取得批准](条文补录1301.lean#L117) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 16 条 · 两项禁止](条文补录601.lean#L79) · [第 17 条 · 制定文件](条文补录1601.lean#L142) · [第 18 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 主体权利行使](条文补录901.lean#L38) · [22](江西武功山风景名胜区——宜春明月山景区条例.lean#L11) · [第 23 条 · 及时办理](条文补录1201.lean#L156) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 27 条 · 义务](行为规范001.lean#L160) · [第 28 条 · 明示途径核对](条文补录2701.lean#L51) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 32 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 33 条 · 主体许可行为](条文补录901.lean#L51) · [第 34 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [35](江西武功山风景名胜区——宜春明月山景区条例.lean#L30) · [第 36 条 · 义务](行为规范001.lean#L164) · [第 37 条 · 义务](行为规范001.lean#L168) · [第 38 条 · 罚款区间](数值规则.lean#L104) · [第 39 条 · 罚款区间](条文补录001.lean#L831) · [第 40 条 · 罚款区间](条文补录001.lean#L848) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 42 条 · 施行日](条文补录001.lean#L861) |
| [宜春市四方井水库饮用水水源保护条例](原文/宜春市四方井水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 及时办理](条文补录1201.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L39) · [第 13 条 · 禁止行为](条文补录001.lean#L259) · [第 14 条 · 禁止行为](条文补录001.lean#L277) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L43) · [第 17 条 · 条件义务](条文补录401.lean#L54) · [第 18 条 · 义务](行为规范001.lean#L47) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 罚款区间](条文补录001.lean#L293) · [第 21 条 · 罚款区间](数值规则.lean#L26) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 24 条 · 施行日](条文补录001.lean#L306) |
| [宜春市城市市容和环境卫生管理条例](原文/宜春市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L198) · [第 4 条 · 并列两项任务](条文补录1101.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 办理管理主体](条文补录2201.lean#L12) · [第 10 条 · 分项义务](条文补录301.lean#L214) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 12 条 · 标准规范核对](条文补录1401.lean#L52) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 15 条 · 两项禁止](条文补录601.lean#L53) · [第 16 条 · 义务](行为规范001.lean#L54) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 18 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L30) · [第 19 条 · 义务](行为规范001.lean#L58) · [第 20 条 · 及时办理](条文补录1201.lean#L52) · [第 21 条 · 条件义务](条文补录401.lean#L93) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 24 条 · 条件义务](条文补录401.lean#L119) · [第 25 条 · 禁止](行为规范001.lean#L62) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 27 条 · 禁止行为](条文补录001.lean#L390) · [第 28 条 · 条件义务](条文补录401.lean#L132) · [第 29 条 · 分项义务](条文补录301.lean#L235) · [第 30 条 · 规定要求核对](条文补录1401.lean#L65) · [第 31 条 · 及时办理](条文补录1201.lean#L65) · [第 32 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L412) · [第 34 条 · 罚款区间](条文补录001.lean#L427) · [第 35 条 · 罚款区间](数值规则.lean#L39) · [第 36 条 · 罚款上限](条文补录101.lean#L58) · [第 37 条 · 罚款区间](条文补录001.lean#L440) · [第 38 条 · 罚款区间](条文补录001.lean#L458) · [第 39 条 · 罚款区间](条文补录001.lean#L471) · [第 40 条 · 罚款区间](条文补录001.lean#L485) · [第 41 条 · 罚款区间](条文补录001.lean#L498) · [第 42 条 · 罚款区间](条文补录001.lean#L515) · [第 43 条 · 罚款区间](条文补录001.lean#L529) · [第 44 条 · 罚款区间](条文补录001.lean#L546) · [第 45 条 · 罚款区间](条文补录001.lean#L559) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L91) |
| [宜春市居民住宅区消防安全管理若干规定](原文/宜春市居民住宅区消防安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11) | 13 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L69) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 刑事责任分支](条文补录1001.lean#L104) · [13](施行日期.lean#L1) |
| [宜春市温汤地热水资源保护条例](原文/宜春市温汤地热水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 7 条 · 职责分工事项](条文补录801.lean#L86) · [第 8 条 · 义务](行为规范001.lean#L87) · [第 9 条 · 条件义务](条文补录401.lean#L145) · [第 10 条 · 义务](行为规范001.lean#L91) · [第 11 条 · 禁止行为](条文补录001.lean#L668) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 13 条 · 禁止行为](条文补录001.lean#L684) · [第 14 条 · 加强工作](条文补录1701.lean#L38) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L95) · [第 17 条 · 分项义务](条文补录301.lean#L269) · [第 18 条 · 并列行为核对](条文补录2301.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L99) · [第 20 条 · 义务](行为规范001.lean#L103) · [第 21 条 · 义务](行为规范001.lean#L107) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L111) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 29 条 · 罚款区间](条文补录001.lean#L703) · [第 30 条 · 罚款区间](数值规则.lean#L65) · [第 31 条 · 罚款区间](条文补录001.lean#L718) · [第 32 条 · 罚款区间](条文补录001.lean#L732) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 34 条 · 可选参照与事项核对](条文补录8501.lean#L67) · [第 35 条 · 施行日](条文补录001.lean#L745) |
| [宜春市爱国卫生条例](原文/宜春市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L288) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 办理管理主体](条文补录2201.lean#L25) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 9 条 · 并列三项任务](条文补录1101.lean#L117) · [第 10 条 · 加强工作](条文补录1701.lean#L64) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 13 条 · 开展活动](条文补录1701.lean#L77) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 16 条 · 分句条件义务](条文补录601.lean#L66) · [第 17 条 · 并列三项任务](条文补录1101.lean#L130) · [第 18 条 · 层级履行核对](条文补录4701.lean#L43) · [第 19 条 · 并列原则核对](条文补录1401.lean#L91) · [第 22 条 · 并列义务](条文补录401.lean#L158) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 26 条 · 并列两项任务](条文补录1101.lean#L143) · [第 27 条 · 督促职责核对](条文补录2801.lean#L52) · [第 28 条 · 及时办理](条文补录1201.lean#L78) · [第 29 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 32 条 · 施行日](条文补录001.lean#L758) |
| [宜春市生活垃圾分类管理条例](原文/宜春市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 3 条 · 决定审批主体](条文补录2201.lean#L38) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L156) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 义务](行为规范001.lean#L122) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 11 条 · 结合情形核对](条文补录2701.lean#L12) · [第 12 条 · 并列两项任务](条文补录1101.lean#L169) · [第 13 条 · 并列两项任务](条文补录1101.lean#L182) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 15 条 · 办理程度核对](条文补录2501.lean#L52) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 20 条 · 义务](行为规范001.lean#L126) · [第 21 条 · 清单义务适用](条文补录2001.lean#L41) · [第 22 条 · 义务](行为规范001.lean#L130) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 24 条 · 决定审批主体](条文补录2201.lean#L51) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 26 条 · 会同办理](条文补录1201.lean#L104) · [第 27 条 · 数量上限](条文补录101.lean#L72) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 30 条 · 及时办理](条文补录1201.lean#L117) · [第 32 条 · 标准规范核对](条文补录1401.lean#L104) · [第 33 条 · 分项义务](条文补录301.lean#L304) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 36 条 · 主体许可行为](条文补录901.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L134) · [第 38 条 · 及时办理](条文补录1201.lean#L130) · [第 39 条 · 可选会同办理环节](条文补录7501.lean#L11) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 42 条 · 罚款区间](条文补录001.lean#L771) · [第 43 条 · 罚款区间](数值规则.lean#L78) · [第 44 条 · 罚款区间](条文补录001.lean#L784) · [第 45 条 · 罚款区间](条文补录001.lean#L802) · [第 46 条 · 法律法规转致](条文补录1001.lean#L156) |
| [宜春市立法条例](原文/宜春市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L141) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 8 条 · 阶段义务](条文补录501.lean#L28) · [第 9 条 · 并列义务](条文补录401.lean#L171) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L65) · [第 11 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 12 条 · 报告报送要求](条文补录2401.lean#L37) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L65) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 23 条 · 过半数](条文补录101.lean#L91) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 条件义务](条文补录401.lean#L184) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 31 条 · 工作日数余量](条文补录001.lean#L816) · [第 32 条 · 条件义务](条文补录401.lean#L197) · [第 33 条 · 阶段义务](条文补录501.lean#L41) · [第 34 条 · 报告报送要求](条文补录2401.lean#L50) · [第 35 条 · 数量下限](条文补录101.lean#L104) · [第 36 条 · 义务](行为规范001.lean#L145) · [第 37 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 38 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 39 条 · 过半数](条文补录101.lean#L115) · [第 41 条 · 期限余量](数值规则.lean#L91) · [第 42 条 · 条件义务](条文补录401.lean#L210) · [第 43 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 45 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 47 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 48 条 · 过半数](条文补录101.lean#L131) · [第 49 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 50 条 · 可选办理方式](条文补录3101.lean#L96) · [第 51 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 55 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 56 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 57 条 · 条件义务](条文补录401.lean#L223) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 59 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) |
