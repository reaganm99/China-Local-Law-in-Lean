# 淮北市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **592 条**，0 件条数待核。已开始 16 件，含 543 条规则和 13 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [淮北市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd)

索引公布日 2022-11-30，施行日 2023-01-01。

> 第十六条　市、县（区）人民政府应当为符合条件的老年人提供下列居家养老服务：
> （一）为八十周岁以上老年人发放高龄津贴；
> （二）为已参加基本医疗保险的六十五周岁以上老年人进行定期免费体检；
> （三）为八十周岁以上特殊困难老年人、低保老年人，根据失能程度给予居家养老服务补贴；
> （四）为享受国家抚恤补助待遇的在乡复员退伍军人、计划生育特殊家庭和烈士遗属、因公牺牲军人遗属、病故军人遗属中的六十周岁以上老年人提供居家养老服务补贴；
> （五）依申请开展老年人能力综合评估；
> （六）国家、省和市规定的其他服务。

[第 16 条 · 第十六条第一项 · 查看 Lean 形式化](淮北市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第一项。以周岁判断高龄津贴的年龄条件，包含八十周岁 -/
def SeniorAllowanceAge (age : Nat) : Prop := 80 ≤ age

theorem seniorAllowance_after_threshold (age years : Nat)
    (eligible : SeniorAllowanceAge age) : SeniorAllowanceAge (age + years) :=
  Nat.le_trans eligible (Nat.le_add_right age years)

example : SeniorAllowanceAge 80 := by
  unfold SeniorAllowanceAge
  decide
example : ¬ SeniorAllowanceAge 79 := by
  unfold SeniorAllowanceAge
  decide
```

</details>

> 第二十八条　市、县（区）人民政府应当按照规定对下列参与居家养老服务的机构和个人给予相应补贴：
> （一）为特殊困难老年人提供短期托养服务的居家养老服务机构；
> （二）为符合条件家庭设置养老床位的养老机构和医疗机构；
> （三）进行日常生活设施适老化改造的特殊困难老年人家庭。

[第 28 条 · 第二十八条第一项和第三项 · 查看 Lean 形式化](淮北市居家养老服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十八条第一项和第三项。本模型分别记录短期托养服务机构及进行适老化改造的家庭的补贴事由 -/
def ModeledSubsidyGround
    (homeCareProvider shortStayForElderInSpecialDifficulty
      elderHouseholdInSpecialDifficulty adaptsDailyFacilities : Prop) : Prop :=
  (homeCareProvider ∧ shortStayForElderInSpecialDifficulty) ∨
  (elderHouseholdInSpecialDifficulty ∧ adaptsDailyFacilities)

theorem subsidy_needs_adaptation_without_short_stay (provider shortStay household adaptation : Prop)
    (ground : ModeledSubsidyGround provider shortStay household adaptation)
    (noShortStay : ¬ shortStay) : household ∧ adaptation :=
  ground.elim (fun h => False.elim (noShortStay h.2)) id

example : ModeledSubsidyGround True True False False := by
  unfold ModeledSubsidyGround
  decide
example : ModeledSubsidyGround False False True True := by
  unfold ModeledSubsidyGround
  decide
example : ¬ ModeledSubsidyGround True False True False := by
  unfold ModeledSubsidyGround
  decide
```

</details>

### [淮北市建筑装饰装修管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c)

索引公布日 2021-11-30，施行日 2022-03-01。

> 第十二条　从事建筑装饰装修活动，应当遵守施工安全操作规程，按照规定采取必要的安全防护和消防措施。
> 建筑装饰装修施工单位对供水、供电设施以及其他隐蔽工程中相关管线进行安装、改造的，应当符合有关施工技术标准和规范。
> 施工时应当严格按照环境保护法律、法规的有关规定，在施工现场采取措施，防止或者减少废气、废水、粉尘、振动、噪声、固体废弃物和施工照明等造成的危害和污染。
> 禁止在城市市区范围内十二时至十四时、十八时至次日七时，法定节假日以及县级以上人民政府规定的时间段内，进行对周围居民造成环境噪声污染的住宅装饰装修活动。其他时间进行装饰装修活动的，应当采取有效措施，防止或者减少对周围居民造成环境噪声污染。

[第 12 条 · 第十二条第四款禁噪规定 · 查看 Lean 形式化](淮北市建筑装饰装修管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第四款禁噪规定。仅记录市区污染性住宅装修的固定禁噪时段内点、法定节假日及政府规定时段，固定时段端点不在本模型中判定 -/
def ModeledNoiseProhibition
    (minute : Nat) (urban residential disturbsNeighbors holiday localRestricted : Prop) : Prop :=
  minute < 1440 ∧ urban ∧ residential ∧ disturbsNeighbors ∧
    ((720 < minute ∧ minute < 840) ∨ 1080 < minute ∨ minute < 420 ∨ holiday ∨ localRestricted)

theorem noisy_urban_home_work_prohibited_before_seven (minute : Nat)
    (urban residential disturbs holiday locallyRestricted : Prop)
    (early : minute < 420) (hUrban : urban) (hResidential : residential)
    (hNoise : disturbs) :
    ModeledNoiseProhibition minute urban residential disturbs holiday locallyRestricted :=
  ⟨Nat.lt_trans early (by decide), hUrban, hResidential, hNoise,
    Or.inr (Or.inr (Or.inl early))⟩

example : ModeledNoiseProhibition 0 True True True False False := by
  unfold ModeledNoiseProhibition
  decide
example : ModeledNoiseProhibition 900 True True True True False := by
  unfold ModeledNoiseProhibition
  decide
example : ¬ ModeledNoiseProhibition 900 True True True False False := by
  unfold ModeledNoiseProhibition
  decide
example : ¬ ModeledNoiseProhibition 760 True False True False False := by
  unfold ModeledNoiseProhibition
  decide
```

</details>

> 第十三条　建筑装饰装修工程施工过程中产生的废弃物和建筑垃圾应当分类处置，并按照指定的位置、方式、时间进行堆放、清运和倾倒,不得与生活垃圾混放,不得随意抛洒,不得向下水道、通风孔、消防通道等处倾倒,并保持楼梯和电梯内等公共空间清洁。

[第 13 条 · 第十三条垃圾处置和公共空间清洁 · 查看 Lean 形式化](淮北市建筑装饰装修管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条垃圾处置和公共空间清洁。装修废弃物处置应同时满足分类、指定地点方式时间、混放及倾倒限制和公共空间清洁要求 -/
def RenovationWasteCompliance
    (sorted designatedPlace designatedMethod designatedTime mixedWithHousehold
      scattered dumpedInProhibitedPlace commonSpacesClean : Prop) : Prop :=
  sorted ∧ designatedPlace ∧ designatedMethod ∧ designatedTime ∧
    ¬ mixedWithHousehold ∧ ¬ scattered ∧ ¬ dumpedInProhibitedPlace ∧ commonSpacesClean

theorem mixing_with_household_waste_blocks_compliance
    (sorted place method time mixed scattered dumped clean : Prop) (hMixed : mixed) :
    ¬ RenovationWasteCompliance sorted place method time mixed scattered dumped clean :=
  fun compliant => compliant.2.2.2.2.1 hMixed

example : RenovationWasteCompliance True True True True False False False True := by
  unfold RenovationWasteCompliance
  decide
example : ¬ RenovationWasteCompliance True True True True True False False True := by
  unfold RenovationWasteCompliance
  decide
```

</details>

> 第十五条　建筑装饰装修工程依据《建筑工程施工许可管理办法》应当办理施工许可证的，装修人应当在开工前到县（区）住房和城乡建设行政主管部门申请领取施工许可证后方可进行施工。

[第 15 条 · 第十五条开工前的施工许可 · 查看 Lean 形式化](淮北市建筑装饰装修管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条开工前的施工许可。依法须办证的工程，开工前应向县区住建主管部门申请领取施工许可证 -/
def PreconstructionPermitCompliance
    (permitRequired receivedFromCountyAgency : Prop) (receipt start : Nat) : Prop :=
  permitRequired → receivedFromCountyAgency ∧ receipt < start

theorem late_permit_fails_preconstruction_requirement
    (required properAgency : Prop) (receipt start : Nat)
    (hRequired : required) (hLate : start ≤ receipt) :
    ¬ PreconstructionPermitCompliance required properAgency receipt start :=
  fun compliant => (Nat.not_lt_of_ge hLate) (compliant hRequired).2

example : PreconstructionPermitCompliance True True 5 6 := by
  unfold PreconstructionPermitCompliance
  decide
example : ¬ PreconstructionPermitCompliance True True 6 6 := by
  unfold PreconstructionPermitCompliance
  decide
example : PreconstructionPermitCompliance False False 6 6 := by
  unfold PreconstructionPermitCompliance
  decide
```

</details>

### [淮北市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十四条　获得市级以上道德模范、身边好人、优秀志愿者等荣誉称号，或者文明行为按照规定受到表彰的，记入个人档案或者个人信用记录，并纳入市公共信用信息共享服务平台，但受表彰人员自愿放弃的除外。
> 鼓励单位在招聘时，同等条件下优先录用、聘用市级以上道德模范、身边好人、优秀志愿者等先进人物。

[第 14 条 · 第一款的荣誉记载 · 查看 Lean 形式化](淮北市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的荣誉记载。符合荣誉或表彰条件且未自愿放弃的，应纳入共享平台，并记入个人档案或者个人信用记录。 -/
def honorRecordSatisfied
    (qualifyingTitle prescribedCommendation waived archived creditRecorded platform : Bool) : Bool :=
  (!(qualifyingTitle || prescribedCommendation) || waived) ||
    ((archived || creditRecorded) && platform)

theorem platform_alone_does_not_satisfy_honor_record
    (title commendation : Bool) (h : (title || commendation) = true) :
    honorRecordSatisfied title commendation false false false true = false := by
  simp [honorRecordSatisfied, h]

example : honorRecordSatisfied true false false false true true = true := by decide
example : honorRecordSatisfied false true false true false false = false := by decide
example : honorRecordSatisfied true false true false false false = true := by decide
```

</details>

### [淮北市淮海战役红色资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd)

索引公布日 2024-12-30，施行日 2025-07-01。

> 第三条　本条例所称淮海战役红色资源，是指与淮海战役相关的具有历史价值、纪念意义、教育意义的下列红色资源：
> （一）不可移动红色物质资源，包括重要旧址、遗址、代表性建筑、纪念设施或者场所，以及其他重要的不可移动红色物质资源；
> （二）可移动红色物质资源，包括重要档案、文献、手稿、实物、书信、报刊、图书、声像资料，以及其他具有代表性的可移动红色物质资源；
> （三）红色非物质资源，包括英雄模范人物、集体的形象、事迹，人民群众支前故事，以及具有重要影响的文艺作品、口述记忆、红色地名等；
> （四）其他具有历史价值、纪念意义、教育意义的红色物质资源和非物质资源。

[第 3 条 · 第三条 · 查看 Lean 形式化](淮北市淮海战役红色资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条。归类要求资源与淮海战役相关并具有历史价值、纪念意义、教育意义，资源类别包含第四项兜底类别 -/
inductive ResourceCategory where
  | immovableMaterial
  | movableMaterial
  | intangible
  | otherMaterialOrIntangible
  deriving DecidableEq

def CoveredResource (category : Option ResourceCategory)
    (campaignRelated historical commemorative educational : Prop) : Prop :=
  category.isSome = true ∧ campaignRelated ∧ historical ∧ commemorative ∧ educational

theorem recognized_in_any_listed_category (category : ResourceCategory)
    (related historical commemorative educational : Prop)
    (hRelated : related) (hHistorical : historical)
    (hCommemorative : commemorative) (hEducational : educational) :
    CoveredResource (some category) related historical commemorative educational :=
  ⟨rfl, hRelated, hHistorical, hCommemorative, hEducational⟩

example : CoveredResource (some .otherMaterialOrIntangible) True True True True := by
  unfold CoveredResource
  decide
example : ¬ CoveredResource (some .movableMaterial) False True True True := by
  unfold CoveredResource
  decide
example : ¬ CoveredResource none True True True True := by
  unfold CoveredResource
  decide
```

</details>

### [淮北市电梯安全条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c)

国家库镜像公布日 2018-12-07，施行日 2019-01-01。

> 第四十四条　维护保养单位接到电梯困人故障报告或者事故通知后，维护保养人员应当及时抵达现场实施救援，市区抵达时间不超过三十分钟，其他地区一般不超过一小时。
> 现场救援完成后，维护保养单位应当对电梯进行检修，排除故障。

[第 44 条 · 维护保养人员到场时限 · 查看 Lean 形式化](淮北市电梯安全条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的市区，返回秒数上限。 -/
def deadline (inner : Bool) (ordinary : Bool) : Option Nat :=
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true true = some 1800 := by decide
example : deadline false true = some 3600 := by decide
example : deadline false false = none := by decide
```

</details>

### [淮北市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9)

索引公布日 2026-01-05，施行日 2026-03-01。

> 第三十条　利用财政性资金资助的探索性强、风险性高的创新项目，原始记录证明承担项目的单位和科技人员已经履行勤勉尽责义务仍不能完成的，经项目主管部门组织专家论证后，可以允许该项目结题。承担该项目的单位和科技人员继续申请利用财政性资金的创新项目不受影响。
> 科学技术人员在承担探索性强、风险度高的科技创新活动中依法履职、勤勉尽责，但是由于客观原因未达到预期目标的，可以按照规定免除相关责任。

[第 30 条 · 第一款的结题许可 · 查看 Lean 形式化](淮北市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的结题许可。财政资助、探索性强、风险性高、原始记录证明勤勉尽责、仍不能完成且主管部门已组织专家论证时，可以允许结题。 -/
def meetsClosureConditions
    (publicFunding exploratory highRisk recordsShowDiligence unableToFinish reviewed : Bool) : Bool :=
  publicFunding && exploratory && highRisk && recordsShowDiligence && unableToFinish && reviewed

theorem closure_conditions_require_expert_review
    (publicFunding exploratory highRisk recordsShowDiligence unableToFinish : Bool) :
    meetsClosureConditions publicFunding exploratory highRisk recordsShowDiligence unableToFinish
      false = false := by
  simp [meetsClosureConditions]

example : meetsClosureConditions true true true true true true = true := by decide
example : meetsClosureConditions true true true false true true = false := by decide
```

</details>

> 第三十二条　本条例自2026年3月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [淮北市绿化条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe)

索引公布日 2017-11-20，施行日 2018-01-01。

> 第三十三条　禁止擅自砍伐、移植绿地内的树木。
> 符合下列条件之一需要进行砍伐、移植的，须经绿化行政主管部门批准：
> （一）城乡建设需要；
> （二）城乡基础设施维护需要；
> （三）发生检疫性或者新传入的危险性有害生物侵害；
> （四）严重影响居民采光、通风和居住安全；
> （五）对人身安全、交通安全或者其他设施构成威胁；
> （六）法律、法规规定的其他情形。
> 因不可抗力发生前款第五项情形的,可以先行进行砍伐、移植或者修剪，但应当在二十四小时内通知绿化行政主管部门，并经绿化行政主管部门核实。
> 移植、砍伐树木的，应当给予所有权人补偿，并依据相关法律、法规进行补植补造。

[第 33 条 · 第三款的先行处置后续程序 · 查看 Lean 形式化](淮北市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的先行处置后续程序。对不可抗力造成第五项所述威胁的先行处置，须在二十四小时内通知绿化行政主管部门，并经该部门核实。 -/
def meetsEmergencyFollowup (noticeHours : Nat) (verifiedByAuthority : Bool) : Prop :=
  noticeHours ≤ 24 ∧ verifiedByAuthority = true

theorem emergency_notice_within_twenty_four_hours
    (noticeHours : Nat) (verifiedByAuthority : Bool)
    (h : meetsEmergencyFollowup noticeHours verifiedByAuthority) : noticeHours ≤ 24 :=
  h.1

example : meetsEmergencyFollowup 24 true := by
  unfold meetsEmergencyFollowup
  decide

example : ¬ meetsEmergencyFollowup 25 true := by
  unfold meetsEmergencyFollowup
  decide

example : ¬ meetsEmergencyFollowup 1 false := by
  unfold meetsEmergencyFollowup
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [淮北市居家养老服务条例](原文/淮北市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L227) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 鼓励事项](条文补录1501.lean#L12) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 会同办理](条文补录1201.lean#L52) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 13 条 · 并列两项任务](条文补录1101.lean#L117) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [16](淮北市居家养老服务条例.lean#L11) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 19 条 · 并列两项任务](条文补录1101.lean#L130) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 义务](行为规范001.lean#L91) · [第 23 条 · 会同办理](条文补录1201.lean#L65) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 27 条 · 并列三项任务](条文补录1101.lean#L143) · [28](淮北市居家养老服务条例.lean#L35) · [第 29 条 · 并列三项任务](条文补录1101.lean#L156) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 31 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 34 条 · 法律法规转致](条文补录1001.lean#L65) · [第 35 条 · 施行日](条文补录001.lean#L292) |
| [淮北市建筑装饰装修管理条例](原文/淮北市建筑装饰装修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 指定主体实际经办的核对](条文补录14202.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L98) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 事前禁令分支核对](条文补录3701.lean#L96) · [第 10 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 11 条 · 加强工作](条文补录1701.lean#L90) · [12](淮北市建筑装饰装修管理条例.lean#L11) · [13](淮北市建筑装饰装修管理条例.lean#L45) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [15](淮北市建筑装饰装修管理条例.lean#L68) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 17 条 · 条件禁止](条文补录401.lean#L197) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 20 条 · 分句条件义务](条文补录601.lean#L157) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 23 条 · 并列三项任务](条文补录1101.lean#L169) · [第 24 条 · 及时办理](条文补录1201.lean#L78) · [第 25 条 · 责令事项核对](条文补录2601.lean#L40) · [第 26 条 · 罚款区间](数值规则.lean#L66) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 28 条 · 法律法规转致](条文补录1001.lean#L78) · [第 29 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 30 条 · 施行日](条文补录14201.lean#L14) |
| [淮北市文明行为促进条例](原文/淮北市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L267) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 11 条 · 健全或完善事项](条文补录1601.lean#L116) · [14](淮北市文明行为促进条例.lean#L11) · [第 15 条 · 并列四项任务](条文补录1101.lean#L182) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 23 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 26 条 · 并列两项任务](条文补录1101.lean#L195) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L168) · [第 28 条 · 及时办理](条文补录1201.lean#L91) · [第 29 条 · 主体权利行使](条文补录901.lean#L25) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L403) · [第 32 条 · 罚款区间](数值规则.lean#L94) · [第 33 条 · 责令事项核对](条文补录2601.lean#L96) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 36 条 · 施行日](条文补录14201.lean#L42) |
| [淮北市淮海战役红色资源保护条例](原文/淮北市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L284) · [3](淮北市淮海战役红色资源保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 11 条 · 普遍禁止](条文补录701.lean#L40) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 13 条 · 并列两项任务](条文补录1101.lean#L208) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 16 条 · 办理程度核对](条文补录2501.lean#L78) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 19 条 · 分项义务](条文补录301.lean#L300) · [第 20 条 · 并列原则核对](条文补录1401.lean#L26) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 鼓励事项](条文补录1501.lean#L82) · [第 28 条 · 鼓励事项](条文补录1501.lean#L96) · [第 29 条 · 鼓励事项](条文补录1501.lean#L110) · [第 30 条 · 义务](行为规范001.lean#L120) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 并列四项任务](条文补录1101.lean#L221) · [第 33 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 42 条 · 法律法规转致](条文补录1001.lean#L143) · [第 43 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 44 条 · 施行日](条文补录001.lean#L419) |
| [淮北市电梯安全条例](原文/淮北市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 3 条 · 加强工作](条文补录1701.lean#L129) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L165) · [第 7 条 · 数量下限](条文补录101.lean#L161) · [第 8 条 · 义务](行为规范001.lean#L169) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 10 条 · 数量下限](条文补录101.lean#L178) · [第 11 条 · 条件义务](条文补录401.lean#L275) · [第 12 条 · 义务限定核对·处置对象](条文补录10001.lean#L54) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 14 条 · 分句条件义务](条文补录601.lean#L196) · [第 15 条 · 日数余量](条文补录001.lean#L458) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 17 条 · 日数余量](条文补录001.lean#L472) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 19 条 · 日数余量](条文补录001.lean#L487) · [第 20 条 · 分项义务](条文补录301.lean#L373) · [第 21 条 · 列举情形之一](条文补录301.lean#L396) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 25 条 · 分项禁止](条文补录301.lean#L415) · [第 26 条 · 义务限定核对·实施方](条文补录10001.lean#L75) · [第 27 条 · 社会公开](条文补录1201.lean#L117) · [第 28 条 · 日数余量](条文补录001.lean#L511) · [第 29 条 · 义务](行为规范001.lean#L173) · [第 30 条 · 禁止](行为规范001.lean#L177) · [第 31 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 32 条 · 分项义务](条文补录301.lean#L438) · [第 33 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 34 条 · 日数余量](条文补录001.lean#L535) · [第 35 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 36 条 · 义务](行为规范001.lean#L181) · [第 37 条 · 义务](行为规范001.lean#L185) · [第 39 条 · 义务](行为规范001.lean#L189) · [第 40 条 · 主体权利行使](条文补录901.lean#L38) · [第 41 条 · 义务](行为规范001.lean#L193) · [第 42 条 · 义务](行为规范001.lean#L197) · [第 43 条 · 立即办理](条文补录1201.lean#L130) · [44](淮北市电梯安全条例.lean#L13) · [第 45 条 · 立即办理](条文补录1201.lean#L143) · [第 46 条 · 限期指令核对](条文补录2601.lean#L110) · [第 47 条 · 罚款区间](条文补录001.lean#L550) · [第 48 条 · 罚款区间](条文补录001.lean#L564) · [第 49 条 · 罚款区间](条文补录001.lean#L580) · [第 50 条 · 任一情形](条文补录001.lean#L596) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 52 条 · 罚款区间](条文补录001.lean#L611) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 54 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 56 条 · 施行日](条文补录14201.lean#L56) |
| [淮北市科技创新促进条例](原文/淮北市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L458) · [第 5 条 · 并列六项任务](条文补录1101.lean#L260) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L204) · [第 9 条 · 支持职责核对](条文补录2801.lean#L39) · [第 10 条 · 并列两项任务](条文补录1101.lean#L273) · [第 12 条 · 并列三项任务](条文补录1101.lean#L286) · [第 13 条 · 义务](行为规范001.lean#L208) · [第 14 条 · 义务](行为规范001.lean#L212) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 16 条 · 并列两项任务](条文补录1101.lean#L299) · [第 17 条 · 鼓励事项](条文补录1501.lean#L124) · [第 19 条 · 义务](行为规范001.lean#L216) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 支持事项](条文补录1501.lean#L138) · [第 22 条 · 义务](行为规范001.lean#L220) · [第 23 条 · 清单义务适用](条文补录2001.lean#L41) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 25 条 · 层级履行核对](条文补录4701.lean#L88) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 27 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 28 条 · 会同办理](条文补录1201.lean#L156) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [30](淮北市科技创新促进条例.lean#L11) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L208) · [32](施行日期.lean#L1) |
| [淮北市绿化条例](原文/淮北市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L474) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 并列两项任务](条文补录1101.lean#L312) · [第 7 条 · 主体许可行为](条文补录901.lean#L51) · [第 8 条 · 主体权利行使](条文补录901.lean#L64) · [第 9 条 · 会同办理](条文补录1201.lean#L169) · [第 10 条 · 比例下限](条文补录101.lean#L191) · [第 11 条 · 并列义务](条文补录401.lean#L288) · [第 12 条 · 会同办理](条文补录1201.lean#L182) · [第 13 条 · 义务](行为规范001.lean#L227) · [第 14 条 · 推进职责核对](条文补录2801.lean#L52) · [第 15 条 · 数量下限](条文补录101.lean#L204) · [第 16 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 17 条 · 并列两项任务](条文补录1101.lean#L325) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L209) · [第 19 条 · 明确事项核对](条文补录3001.lean#L51) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 21 条 · 并列三项任务](条文补录1101.lean#L338) · [第 22 条 · 法律法规转致](条文补录1001.lean#L221) · [第 23 条 · 鼓励事项](条文补录1501.lean#L152) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 阶段义务](条文补录501.lean#L67) · [第 26 条 · 阶段义务](条文补录501.lean#L80) · [第 27 条 · 开展活动](条文补录1701.lean#L142) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 29 条 · 条件义务](条文补录401.lean#L301) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 31 条 · 禁止](行为规范001.lean#L231) · [第 32 条 · 条件义务](条文补录401.lean#L314) · [33](淮北市绿化条例.lean#L11) · [第 34 条 · 禁止行为](条文补录001.lean#L624) · [第 35 条 · 禁止行为](条文补录001.lean#L645) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 38 条 · 办理程度核对](条文补录2501.lean#L91) · [第 39 条 · 层级履行核对](条文补录4701.lean#L103) · [第 40 条 · 任一情形](条文补录001.lean#L664) · [第 41 条 · 罚款区间](数值规则.lean#L120) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 43 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 44 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 45 条 · 施行日](条文补录14201.lean#L70) |
| [淮北市人民代表大会及其常务委员会立法程序规定](原文/淮北市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 义务](行为规范001.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 11 条 · 条件义务](条文补录401.lean#L28) · [第 12 条 · 明确事项核对](条文补录3001.lean#L12) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 16 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 过半数](条文补录101.lean#L13) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 过半数](条文补录101.lean#L26) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 27 条 · 数量下限](条文补录101.lean#L42) · [第 28 条 · 期限余量](数值规则.lean#L11) · [第 29 条 · 日数余量](条文补录001.lean#L14) · [第 30 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 31 条 · 决定审批主体](条文补录2201.lean#L12) · [第 32 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 33 条 · 过半数](条文补录101.lean#L53) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 36 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) |
| [淮北市优化营商环境条例](原文/淮北市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 义务](行为规范001.lean#L12) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 义务与禁止](条文补录601.lean#L27) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 9 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 并列三项任务](条文补录1101.lean#L26) · [第 12 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 15 条 · 并列义务](条文补录401.lean#L54) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 17 条 · 两项禁止](条文补录601.lean#L53) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 25 条 · 层级履行核对](条文补录4701.lean#L13) · [第 26 条 · 组织实施主体](条文补录2201.lean#L25) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 29 条 · 并列两项任务](条文补录1101.lean#L39) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 32 条 · 并列四项任务](条文补录1101.lean#L52) · [第 33 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 35 条 · 法律法规转致](条文补录1001.lean#L13) |
| [淮北市住宅小区物业管理条例](原文/淮北市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 分项义务](条文补录301.lean#L47) · [第 6 条 · 分项义务](条文补录301.lean#L70) · [第 7 条 · 分项义务](条文补录301.lean#L90) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L38) · [第 10 条 · 日数余量](条文补录001.lean#L28) · [第 11 条 · 期限余量](数值规则.lean#L24) · [第 12 条 · 数量上限](条文补录101.lean#L66) · [第 13 条 · 分项禁止](条文补录301.lean#L112) · [第 14 条 · 并列义务](条文补录401.lean#L67) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L66) · [第 17 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 18 条 · 日数余量](条文补录001.lean#L43) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 并列义务](条文补录401.lean#L80) · [第 21 条 · 禁止行为](条文补录001.lean#L62) · [第 23 条 · 条件义务](条文补录401.lean#L93) · [第 24 条 · 分项义务](条文补录301.lean#L137) · [第 25 条 · 主体许可行为](条文补录901.lean#L12) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L42) · [第 28 条 · 条件义务](条文补录401.lean#L106) · [第 29 条 · 制定文件](条文补录1601.lean#L38) · [第 30 条 · 分项禁止](条文补录301.lean#L159) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 36 条 · 分句条件义务](条文补录601.lean#L92) · [第 37 条 · 义务](行为规范001.lean#L46) · [第 38 条 · 义务](行为规范001.lean#L50) · [第 39 条 · 分句条件义务](条文补录601.lean#L105) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 罚款区间](条文补录001.lean#L85) · [第 42 条 · 限期指令核对](条文补录2601.lean#L26) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 44 条 · 法律法规转致](条文补录1001.lean#L26) · [第 45 条 · 施行日](条文补录001.lean#L99) |
| [淮北市城乡规划条例](原文/淮北市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L190) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 5 条 · 比例要求的包含式下限](条文补录11701.lean#L11) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 10 条 · 组织活动](条文补录1701.lean#L38) · [第 11 条 · 并列义务](条文补录401.lean#L119) · [第 12 条 · 法律法规转致](条文补录1001.lean#L39) · [第 13 条 · 编制文件](条文补录1601.lean#L51) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 15 条 · 组织活动](条文补录1701.lean#L51) · [第 16 条 · 制定编制主体](条文补录2201.lean#L38) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 18 条 · 义务](行为规范001.lean#L57) · [第 19 条 · 义务](行为规范001.lean#L61) · [第 20 条 · 组织活动](条文补录1701.lean#L64) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 22 条 · 并列行为核对](条文补录2301.lean#L12) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 并列义务](条文补录401.lean#L132) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 28 条 · 数量上限](条文补录101.lean#L80) · [第 29 条 · 期限余量](数值规则.lean#L39) · [第 30 条 · 日数余量](条文补录001.lean#L112) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 32 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 33 条 · 日数余量](条文补录001.lean#L126) · [第 34 条 · 数量下限](条文补录101.lean#L95) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 数量下限](条文补录101.lean#L108) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 38 条 · 数量上限](条文补录101.lean#L124) · [第 39 条 · 日数余量](条文补录001.lean#L142) · [第 40 条 · 日数余量](条文补录001.lean#L156) · [第 41 条 · 日数余量](条文补录001.lean#L171) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 43 条 · 阶段义务](条文补录501.lean#L28) · [第 44 条 · 义务](行为规范001.lean#L65) · [第 45 条 · 义务](行为规范001.lean#L69) · [第 46 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 47 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 48 条 · 日数余量](条文补录001.lean#L186) · [第 49 条 · 日数余量](条文补录001.lean#L204) · [第 50 条 · 分句条件义务](条文补录601.lean#L118) · [第 51 条 · 及时办理](条文补录1201.lean#L13) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 54 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 55 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 56 条 · 施行日](条文补录001.lean#L217) |
| [淮北市城镇排水管理条例](原文/淮北市城镇排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 6 条 · 并列行为核对](条文补录2301.lean#L26) · [第 7 条 · 条件义务](条文补录401.lean#L145) · [第 8 条 · 征求职责核对](条文补录2801.lean#L26) · [第 9 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 10 条 · 条件义务](条文补录401.lean#L158) · [第 11 条 · 分句条件义务](条文补录601.lean#L131) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 13 条 · 制定文件](条文补录1601.lean#L64) · [第 14 条 · 义务](行为规范001.lean#L76) · [第 15 条 · 期限余量](数值规则.lean#L52) · [第 16 条 · 条件义务](条文补录401.lean#L171) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 义务与禁止](条文补录601.lean#L144) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [第 21 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 23 条 · 分项义务](条文补录301.lean#L206) · [第 24 条 · 并列两项任务](条文补录1101.lean#L78) · [第 25 条 · 义务](行为规范001.lean#L84) · [第 26 条 · 并列三项任务](条文补录1101.lean#L91) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 29 条 · 并列三项任务](条文补录1101.lean#L104) · [第 30 条 · 及时办理](条文补录1201.lean#L26) · [第 31 条 · 立即办理](条文补录1201.lean#L39) · [第 32 条 · 禁止行为](条文补录001.lean#L230) · [第 34 条 · 罚款上限](条文补录101.lean#L137) · [第 35 条 · 罚款区间](条文补录001.lean#L252) · [第 36 条 · 罚款区间](条文补录001.lean#L265) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 38 条 · 法律法规转致](条文补录1001.lean#L52) · [第 39 条 · 施行日](条文补录001.lean#L279) |
| [淮北市户外广告和牌匾标识管理条例](原文/淮北市户外广告和牌匾标识管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L105) · [第 7 条 · 义务](行为规范001.lean#L109) · [第 8 条 · 明确事项核对](条文补录3001.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L113) · [第 10 条 · 规定要求核对](条文补录1401.lean#L13) · [第 11 条 · 列举情形之一](条文补录301.lean#L244) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 条件义务](条文补录401.lean#L210) · [第 14 条 · 直接负责事项](条文补录801.lean#L56) · [第 15 条 · 条件义务](条文补录401.lean#L223) · [第 16 条 · 工作日数余量](条文补录001.lean#L305) · [第 17 条 · 日数余量](条文补录001.lean#L319) · [第 18 条 · 期限余量](数值规则.lean#L81) · [第 19 条 · 日数余量](条文补录001.lean#L333) · [第 20 条 · 比例下限](条文补录101.lean#L148) · [第 21 条 · 日数余量](条文补录001.lean#L347) · [第 22 条 · 日数余量](条文补录001.lean#L361) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 25 条 · 条件义务](条文补录401.lean#L236) · [第 26 条 · 条件禁止](条文补录401.lean#L249) · [第 27 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 29 条 · 罚款区间](条文补录001.lean#L375) · [第 30 条 · 责令事项核对](条文补录2601.lean#L54) · [第 31 条 · 罚款区间](条文补录001.lean#L390) · [第 32 条 · 同版引条前件](条文补录10201.lean#L12) · [第 33 条 · 限期指令核对](条文补录2601.lean#L68) · [第 34 条 · 限期指令核对](条文补录2601.lean#L82) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 法律法规转致](条文补录1001.lean#L104) · [第 37 条 · 施行日](条文补录14201.lean#L28) |
| [淮北市燃放烟花爆竹管理条例](原文/淮北市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4) | 18 | [第 2 条 · 地域和事项](条文补录301.lean#L321) · [第 3 条 · 并列两项任务](条文补录1101.lean#L234) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L127) · [第 9 条 · 条件义务](条文补录401.lean#L262) · [第 12 条 · 分项义务](条文补录301.lean#L337) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 罚款区间](数值规则.lean#L107) · [第 15 条 · 罚款区间](条文补录001.lean#L432) · [第 17 条 · 法律法规转致](条文补录1001.lean#L156) |
| [淮北市爱国卫生条例](原文/淮北市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc) | 20 | [第 2 条 · 地域和事项](条文补录301.lean#L356) · [第 3 条 · 义务](行为规范001.lean#L134) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 6 条 · 义务](行为规范001.lean#L138) · [第 9 条 · 并列五项任务](条文补录1101.lean#L247) · [第 10 条 · 义务](行为规范001.lean#L142) · [第 11 条 · 义务](行为规范001.lean#L146) · [第 13 条 · 义务](行为规范001.lean#L150) · [第 14 条 · 义务](行为规范001.lean#L154) · [第 15 条 · 加强工作](条文补录1701.lean#L116) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 17 条 · 及时办理](条文补录1201.lean#L104) · [第 19 条 · 法律法规转致](条文补录1001.lean#L169) · [第 20 条 · 施行日](条文补录001.lean#L445) |
| [淮北市非机动车管理条例](原文/淮北市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 义务](行为规范001.lean#L238) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 6 条 · 标准规范核对](条文补录1401.lean#L39) · [第 7 条 · 分句条件义务](条文补录601.lean#L222) · [第 8 条 · 按项核对明列禁止](条文补录9301.lean#L80) · [第 9 条 · 并列义务](条文补录401.lean#L327) · [第 10 条 · 期限余量](数值规则.lean#L133) · [第 11 条 · 义务](行为规范001.lean#L242) · [第 12 条 · 鼓励事项](条文补录1501.lean#L166) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 14 条 · 年满周岁](条文补录101.lean#L221) · [第 15 条 · 义务](行为规范001.lean#L246) · [第 16 条 · 并列两项任务](条文补录1101.lean#L351) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L250) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 22 条 · 任一情形](条文补录001.lean#L682) · [第 23 条 · 罚款区间](条文补录001.lean#L699) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 25 条 · 法律法规转致](条文补录1001.lean#L234) · [第 26 条 · 施行日](条文补录14201.lean#L84) |
