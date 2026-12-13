# 衡阳市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 471 / 471 个可计条号，其中 457 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [衡阳市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33)

索引公布日 2025-12-05，施行日 2025-12-05。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。

[第 2 条 · 活动适用范围 · 查看 Lean 形式化](衡阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动适用范围。市人大或其常委会制定、修改、废止、解释地方性法规及其相关活动适用。 -/
def appliesToMunicipalLegislation (cityLegislature making amending repealing interpreting related : Bool) : Bool :=
  cityLegislature && (making || amending || repealing || interpreting || related)

theorem appliesToMunicipalLegislation_positive : appliesToMunicipalLegislation true false false true false false = true := by decide

example : appliesToMunicipalLegislation true false false true false false = true := by decide

example : appliesToMunicipalLegislation false true true true true true = false := by decide
```

</details>

> 第二十一条　列入市人民代表大会常务委员会会议议程的地方性法规案，经两次常务委员会会议审议，各方面意见比较一致的，可以由法制委员会建议、主任会议决定，交付表决；调整事项较为单一或者部分修改的地方性法规案、地方性法规废止案经一次常务委员会会议审议，各方面意见比较一致的，或者遇有紧急情形的，可以由法制委员会建议、主任会议决定，交付表决。
> 前款规定的地方性法规案表决前，法制委员会应当提出审议结果的报告并印发常务委员会会议审议。

[第 21 条 · 通常两审交付表决 · 查看 Lean 形式化](衡阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常两审交付表决。列入常委会议程的法规案经两审且各方意见较一致时，仍需法制委员会建议和主任会议决定。 -/
def maySubmitAfterTwoReadings (onAgenda consensus recommended approved : Bool) (readings : Nat) : Bool :=
  onAgenda && consensus && recommended && approved && (readings == 2)

theorem maySubmitAfterTwoReadings_positive : maySubmitAfterTwoReadings true true true true 2 = true := by decide

example : maySubmitAfterTwoReadings true true true true 2 = true := by decide

example : maySubmitAfterTwoReadings true true true false 2 = false := by decide
```

</details>

> 第四十五条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。

[第 45 条 · 重新提出程序 · 查看 Lean 形式化](衡阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重新提出程序。交付表决未通过、提案人认为必须制定且按规定程序提出时，可以重新提出。 -/
def mayResubmitBill (failed necessary prescribedProcedure : Bool) : Bool :=
  failed && necessary && prescribedProcedure

theorem mayResubmitBill_positive : mayResubmitBill true true true = true := by decide

example : mayResubmitBill true true true = true := by decide

example : mayResubmitBill true false true = false := by decide
```

</details>

### [衡阳市养犬管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60&fileId=&type=&title=%E8%A1%A1%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E8%8B%A5%E5%B9%B2%E8%A7%84%E5%AE%9A)

2026-06-25公布，自2026-11-01施行。

> 第五条　重点管理区实行养犬登记制度。重点管理区内居民养犬，每户限养一只。本规定施行前已经依法办理登记，超过限养数量的犬只，可以继续饲养。

[第 5 条 · 第一款 · 查看 Lean 形式化](衡阳市养犬管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 在重点管理区内，仅判断拟继续饲养犬只的数量限制。
-- isExcess 表示该犬只属于超额犬只，priorRegistration 表示施行前依法登记。
def mayKeepUnderLimit (isExcess priorRegistration : Bool) : Prop :=
  isExcess = false ∨ priorRegistration = true

theorem excessDogRequiresPriorRegistration (priorRegistration : Bool) :
    mayKeepUnderLimit true priorRegistration ↔ priorRegistration = true := by
  simp [mayKeepUnderLimit]

example : mayKeepUnderLimit false false := Or.inl rfl
example : mayKeepUnderLimit true true := Or.inr rfl
example : ¬ mayKeepUnderLimit true false := by
  simp [mayKeepUnderLimit]
```

</details>

> 第十三条　本规定自2026年11月1日起施行。

[第 13 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [衡阳市农作物秸秆露天禁烧和综合利用管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771)

索引公布日 2021-12-21，施行日 2022-03-01。

> 第八条　禁止露天焚烧秸秆，但经检疫确需焚烧的病虫害秸秆除外。
> 市、县（市、区）人民政府农业农村主管部门应当及时对病虫害秸秆进行检疫，确需露天焚烧的，由乡镇人民政府、街道办事处组织就地焚烧，并报生态环境主管部门备案。

[第 8 条 · 秸秆露天焚烧禁令的检疫例外和处置程序 · 查看 Lean 形式化](衡阳市农作物秸秆露天禁烧和综合利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 秸秆露天焚烧禁令的检疫例外和处置程序。病虫害秸秆经检疫确需露天焚烧时，须由乡镇人民政府或街道办事处组织就地焚烧，并报生态环境主管部门备案。 -/
def openBurningDisposalComplies
    (pestAffected quarantineConfirmedNeed locallyOrganizedByTownshipOrSubdistrict
      filedWithEcologyAuthority : Bool) : Bool :=
  pestAffected && quarantineConfirmedNeed &&
    locallyOrganizedByTownshipOrSubdistrict && filedWithEcologyAuthority

theorem unfiled_disposal_is_noncompliant (pestAffected quarantineConfirmedNeed locallyOrganized : Bool) :
    openBurningDisposalComplies pestAffected quarantineConfirmedNeed locallyOrganized false =
      false := by
  simp [openBurningDisposalComplies]

example : openBurningDisposalComplies true true true true = true := by decide
example : openBurningDisposalComplies true false true true = false := by decide
example : openBurningDisposalComplies true true false true = false := by decide
example : openBurningDisposalComplies true true true false = false := by decide
```

</details>

### [衡阳市农村村民住房建设管理条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480)

索引公布日 2020-12-24，施行日 2021-03-01。

> 第六条　村民委员会在乡（镇）人民政府指导下拟定有农村住房建设自治管理内容的村规民约，经村民会议讨论通过后实施；指导村民办理或者为村民代办农村住房建设审批手续，指导村民依法依规开展农村住房建设活动。

[第 6 条 · 村规民约实施程序 · 查看 Lean 形式化](衡阳市农村村民住房建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村规民约实施程序。村委会在乡镇政府指导下拟定有关村规民约，须经村民会议讨论通过后实施。 -/
def mayImplementVillageRules (draftedUnderGuidance discussed adopted : Bool) : Bool :=
  draftedUnderGuidance && discussed && adopted

theorem mayImplementVillageRules_positive : mayImplementVillageRules true true true = true := by decide

example : mayImplementVillageRules true true true = true := by decide

example : mayImplementVillageRules true true false = false := by decide
```

</details>

> 第十八条　农村村民建设超过三层以上住房的，应当委托具有相应资质的建筑施工企业施工；建设三层以下（含三层）住房的，也可以委托具有相应建筑技能的农村建筑工匠施工。
> 建房村民应当与建筑施工企业或者农村建筑工匠订立施工合同，明确双方权利、义务，约定住房保修期限和保修责任。
> 建筑施工企业或者农村建筑工匠应当严格按照设计图纸、施工技术标准和操作规程施工，确保施工质量和安全。

[第 18 条 · 施工主体资质 · 查看 Lean 形式化](衡阳市农村村民住房建设管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工主体资质。超过三层须由有相应资质的施工企业施工，三层及以下可委托有相应技能的农村建筑工匠。 -/
def isEligibleBuilder (floors : Nat) (qualifiedEnterprise skilledCraftsperson : Bool) : Bool :=
  qualifiedEnterprise || (decide (floors ≤ 3) && skilledCraftsperson)

theorem isEligibleBuilder_positive : isEligibleBuilder 3 false true = true := by decide

example : isEligibleBuilder 3 false true = true := by decide

example : isEligibleBuilder 4 false true = false := by decide
```

</details>

> 第二十四条　违反本条例规定，农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建设住房的，由市、县（市、区）人民政府农业农村主管部门依照《中华人民共和国土地管理法》《湖南省实施\<中华人民共和国土地管理法\>办法》等法律法规处理。

[第 24 条 · 农业农村主管部门处理条件 · 查看 Lean 形式化](衡阳市农村村民住房建设管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村主管部门处理条件。未经批准或骗取批准，非法占地建设住房的，由农业农村主管部门依法处理。 -/
def handledByAgricultureDepartment (unapproved deceptiveApproval illegalOccupation buildingHousing : Bool) : Bool :=
  (unapproved || deceptiveApproval) && illegalOccupation && buildingHousing

theorem handledByAgricultureDepartment_positive : handledByAgricultureDepartment false true true true = true := by decide

example : handledByAgricultureDepartment false true true true = true := by decide

example : handledByAgricultureDepartment true false false true = false := by decide
```

</details>

### [衡阳市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36)

索引公布日 2017-12-20，施行日 2018-03-01。

> 第三条　市容环境卫生工作坚持统一领导、分级管理、分区负责、以人为本、公众参与的原则。

[第 3 条 · 市容环境卫生工作的五项原则 · 查看 Lean 形式化](衡阳市城市市容和环境卫生管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环境卫生工作的五项原则。以组织和工作安排是否体现条文列举的五项原则为输入，不进一步确定各原则的具体履行标准。 -/
def coversPrinciples (unifiedLeadership tieredManagement areaResponsibility
    peopleCentered publicParticipation : Bool) : Bool :=
  unifiedLeadership && tieredManagement && areaResponsibility &&
    peopleCentered && publicParticipation

theorem publicParticipationCompletesPrinciples (participation : Bool) :
    coversPrinciples true true true true participation = participation := rfl

example : coversPrinciples true true true true true = true := by decide
example : coversPrinciples true true true true false = false := by decide
```

</details>

> 第十四条　禁止违反规定在公共场地堆放物料、搭建建（构）筑物和其他设施，或者种植农作物。
> 因文化、公益、商贸会展等活动以及建设需要临时占用城市道路、公园、广场等公共场地，或者搭建临时构筑物和其他设施的，应当按规定报经城市管理部门及其他有管理权的部门批准，活动举办者、建设单位应当保持场地和周边环境卫生整洁，不得损毁路面、公共设施和公共绿地。

[第 14 条 · 公共场地临时占用和临时搭建设施 · 查看 Lean 形式化](衡阳市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场地临时占用和临时搭建设施。因规定活动或建设需要临时占用公共场地或搭建设施时，须按规定报批、保持场地及周边整洁，并保护路面、公共设施和公共绿地。 -/
def temporaryUseCompliant
    (coveredPurpose occupying building approved siteClean surroundingsClean
      roadUndamaged facilitiesUndamaged greenUndamaged : Bool) : Bool :=
  !(coveredPurpose && (occupying || building)) ||
    (approved && siteClean && surroundingsClean &&
      roadUndamaged && facilitiesUndamaged && greenUndamaged)

theorem temporaryUseMustProtectGreenSpace (building : Bool) :
    temporaryUseCompliant true true building true true true true true false = false := by
  simp [temporaryUseCompliant]

example : temporaryUseCompliant true false true true true true true true true = true := by decide
example : temporaryUseCompliant true true false false true true true true true = false := by decide
example : temporaryUseCompliant true true false true true false true true true = false := by decide
```

</details>

> 第三十二条　燃放烟花爆竹应当在市、县（市）、南岳区人民政府规定的时段和区域内安全进行，燃放人应当在燃放后即时清理残屑。

[第 32 条 · 燃放后的残屑清理义务（仅取末句） · 查看 Lean 形式化](衡阳市城市市容和环境卫生管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃放后的残屑清理义务（仅取末句）。以行为人是否已燃放以及是否已即时清理残屑为输入，判断清理义务是否尚待履行。 -/
def immediateCleanupOutstanding (hasSetOff cleanedImmediately : Bool) : Bool :=
  hasSetOff && !cleanedImmediately

theorem unclearedResidueAfterUse :
    immediateCleanupOutstanding true false = true := rfl

example : immediateCleanupOutstanding true true = false := by decide
example : immediateCleanupOutstanding false false = false := by decide
```

</details>

### [衡阳市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3)

索引公布日 2020-10-25，施行日 2020-12-01。

> 第十条　施工单位在国土空间规划确定的建设用地范围内拆除房屋或者其他建（构）筑物时，除符合本条例第八条第一款的规定外，还应当采取下列扬尘污染防治措施：
> （一）人口密集区及临街区域拆除作业，设置防护排架，并外挂符合标准的密目防尘网（布）；
> （二）全程实行持续洒水或者喷淋方式进行湿法作业，但采取洒水或者喷淋可能导致危及施工安全的除外；
> （三）采取爆破方式进行拆除的，爆破前采取内外洒水、喷淋等方式淋湿建（构）筑物，爆破后立即采取相应防尘措施。

[第 10 条 · 建设用地拆除作业的扬尘防治义务（限第一、二项） · 查看 Lean 形式化](衡阳市扬尘污染防治条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地拆除作业的扬尘防治义务（限第一、二项）。施工单位在规划确定的建设用地范围实施拆除时，人口密集区或临街区域适用第一项。第二项一般适用，条文所列措施可能危及施工安全时除外。第八条第一款独立适用。 -/
def demolitionDustDuties (inScopeRemoval denseArea streetFacing safetyRisk : Bool) :
    Bool × Bool :=
  (inScopeRemoval && (denseArea || streetFacing), inScopeRemoval && !safetyRisk)

theorem safetyExceptionPreservesDenseAreaDuty (streetFacing : Bool) :
    demolitionDustDuties true true streetFacing true = (true, false) := rfl

example : demolitionDustDuties true false true false = (true, true) := by decide
example : demolitionDustDuties false true true false = (false, false) := by decide
```

</details>

> 第十八条　运输渣土、垃圾、煤炭、砂石、水泥等散装、流体物料的车辆应当采取密闭或者其他措施，防止物料遗撒造成扬尘污染，并按照城市管理主管部门和公安交通管理部门共同确定的路线及通行时间行驶。

[第 18 条 · 散装、流体物料运输车辆扬尘防治 · 查看 Lean 形式化](衡阳市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散装、流体物料运输车辆扬尘防治。散装或流体物料运输车辆须采取密闭或其他防遗撒措施，并依共同确定的路线和时间行驶。 -/
def transportCompliant
    (coveredLoad sealed otherSpillPrevention followsRoute followsTime : Bool) : Bool :=
  !coveredLoad || ((sealed || otherSpillPrevention) && followsRoute && followsTime)

theorem coveredTransportNeedsRoute (otherSpillPrevention : Bool) :
    transportCompliant true true otherSpillPrevention false true = false := by
  simp [transportCompliant]

example : transportCompliant true false true true true = true := by decide
example : transportCompliant true true false true false = false := by decide
```

</details>

> 第二十七条　违反本条例规定，由生态环境主管部门按照下列规定处理：
> （一）违反本条例第十一条规定，预拌混凝土和预拌砂浆生产企业未采取扬尘污染防治措施的，责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治；
> （二）违反本条例第十五条规定，矿山企业或者石材加工经营者在矿产开采、石材加工中未采取扬尘污染防治措施的，责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治或者停工整治。

[第 27 条 · 未采取扬尘措施的罚款与拒不改正后的整治 · 查看 Lean 形式化](衡阳市扬尘污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未采取扬尘措施的罚款与拒不改正后的整治。两类违法均责令改正并处二万元至二十万元的罚款；拒不改正时按主体类别适用停产或停工整治。 -/
inductive DustOffender where
  | readyMixProducer
  | miningOrStoneOperator

inductive DustRectification where
  | suspendProduction
  | suspendWork

def statutoryDustFine (amountYuan : Nat) : Bool :=
  decide (20000 ≤ amountYuan ∧ amountYuan ≤ 200000)

def dustRectificationApplicable
    (offender : DustOffender) (omittedMeasures refusedCorrection : Bool)
    (order : DustRectification) : Bool :=
  omittedMeasures && refusedCorrection &&
    match offender, order with
    | .readyMixProducer, .suspendWork => false
    | _, _ => true

theorem miningOrStoneRefusalAllowsEither (order : DustRectification) :
    dustRectificationApplicable .miningOrStoneOperator true true order = true := by
  cases order <;> rfl

example : statutoryDustFine 20000 && statutoryDustFine 200000 = true := by decide
example : statutoryDustFine 200001 = false := by decide
example : dustRectificationApplicable .readyMixProducer true true .suspendWork = false := by decide
example : dustRectificationApplicable .miningOrStoneOperator true false .suspendWork = false := by decide
```

</details>

### [衡阳市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc)

索引公布日 2022-12-21，施行日 2023-05-01。

> 第九条　市、县（市）、南岳区人民政府自然资源主管部门应当会同城市管理、公安机关交通管理、住房和城乡建设等部门，根据城市交通发展情况和停车需求，制定建设项目停车设施配建标准，报本级人民政府批准后实施，并向社会公布。
> 市、县（市）、南岳区人民政府自然资源主管部门应当对停车设施配建标准每三年评估一次，根据评估情况进行调整，并按照前款规定报批和公布。

[第 9 条 · 停车设施配建标准的评估与调整 · 查看 Lean 形式化](衡阳市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施配建标准的评估与调整。以三年为评估周期，按评估情况调整的标准按规定报批，获批后实施并公布。 -/
def standardReviewDue (elapsedYears : Nat) : Bool :=
  decide (3 ≤ elapsedYears)

def revisedStandardReady (approvedBySameLevelGovernment published : Bool) : Bool :=
  approvedBySameLevelGovernment && published

theorem assessmentAndRevisionDue (years : Nat) (h : 3 ≤ years)
    (published : Bool) :
    standardReviewDue years = true ∧ revisedStandardReady false published = false := by
  simp [standardReviewDue, revisedStandardReady, h]

example : standardReviewDue 3 && revisedStandardReady true true = true := by decide
example : standardReviewDue 2 = false := by decide
example : revisedStandardReady true false = false := by decide
```

</details>

> 第十四条　下列公共场所停车设施未达到配建标准的，应当在改建、扩建时补建：
> （一）火车站、机场、客运站等交通枢纽；
> （二）学校、医院、体育（场）馆、影（剧）院、图书馆、展览馆和博物馆；
> （三）公园、旅游景点；
> （四）集贸市场、商业街区、大中型商场和商务办公场所;
> （五）应当补建停车设施的其他场所。

[第 14 条 · 公共场所停车设施补建条件 · 查看 Lean 形式化](衡阳市机动车停车管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所停车设施补建条件。所列公共场所停车设施低于配建标准的，在改建或扩建时须补建。 -/
def parkingSupplementRequired
    (coveredPublicPlace meetsStandard rebuilding expanding : Bool) : Bool :=
  coveredPublicPlace && !meetsStandard && (rebuilding || expanding)

theorem expansionTriggersSupplement (rebuilding : Bool) :
    parkingSupplementRequired true false rebuilding true = true := by
  simp [parkingSupplementRequired]

example : parkingSupplementRequired true false true false = true := by decide
example : parkingSupplementRequired true true false true = false := by decide
example : parkingSupplementRequired true false false false = false := by decide
```

</details>

> 第十五条　新建交通客运场站、医院、学校、大型商场及其他客流集中的公共场所，应当设置临时落客区，用于机动车临时停靠上下乘客，并明示临时停靠时长。
> 改建、扩建前款规定场所，具备条件的应当设置临时落客区。

[第 15 条 · 公共场所临时落客区 · 查看 Lean 形式化](衡阳市机动车停车管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所临时落客区。条文所列场所新建时须设置临时落客区并明示临时停靠时长；改建、扩建时具备条件的须设置。 -/
def dropOffZoneRequired
    (coveredVenue newBuild rebuilding expanding feasible : Bool) : Bool :=
  coveredVenue && (newBuild || ((rebuilding || expanding) && feasible))

def newVenueDropOffCompliant
    (coveredVenue newBuild zoneProvided durationDisplayed : Bool) : Bool :=
  !(coveredVenue && newBuild) || (zoneProvided && durationDisplayed)

theorem newVenueNeedsSignAndZone (zoneProvided durationDisplayed : Bool) :
    newVenueDropOffCompliant true true zoneProvided durationDisplayed = true ↔
      zoneProvided = true ∧ durationDisplayed = true := by
  simp [newVenueDropOffCompliant]

example : dropOffZoneRequired true false false true true = true := by decide
example : dropOffZoneRequired true false true false false = false := by decide
example : newVenueDropOffCompliant true true true false = false := by decide
```

</details>

> 第三十六条　违反本条例第十三条规定,建设单位未按照配建标准建设停车设施的,由自然资源主管部门依照《中华人民共和国城乡规划法》《湖南省实施\<中华人民共和国城乡规划法\>办法》等法律、法规处理。

[第 36 条 · 建设单位违反第十三条配建要求时的处理职责 · 查看 Lean 形式化](衡阳市机动车停车管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位违反第十三条配建要求时的处理职责。建设单位违反第十三条而未按配建标准建设停车设施，由自然资源主管部门依有关法律法规处理。具体处理方式以相关规范为依据。 -/
def naturalResourcesHandlingRequired (isDeveloper violatesArticle13Standard : Bool) :
    Bool :=
  isDeveloper && violatesArticle13Standard

theorem noncompliantDeveloperTriggersHandling :
    naturalResourcesHandlingRequired true true = true := rfl

example : naturalResourcesHandlingRequired true false = false := by decide
example : naturalResourcesHandlingRequired false true = false := by decide
```

</details>

### [衡阳市森林防火条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc)

索引公布日 2019-02-18，施行日 2019-05-01。

> 第一条　根据《中华人民共和国森林法》、国务院《森林防火条例》、《湖南省森林防火若干规定》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 制定依据 · 查看 Lean 形式化](衡阳市森林防火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。条例所列三项规范为明示制定依据。 -/
def isNamedBasis (norm : Nat) : Bool :=
  norm == 1 || norm == 2 || norm == 3

theorem isNamedBasis_positive : isNamedBasis 2 = true := by decide

example : isNamedBasis 2 = true := by decide

example : isNamedBasis 4 = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内的森林火灾预防、扑救和灾后处置。但是，城市市区的除外。

[第 2 条 · 地域适用 · 查看 Lean 形式化](衡阳市森林防火条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用。本市行政区域内且位于城市市区以外的有关森林火灾事务适用。 -/
def withinTerritorialScope (inCity urbanDistrict : Bool) : Bool :=
  inCity && !urbanDistrict

theorem withinTerritorialScope_positive : withinTerritorialScope true false = true := by decide

example : withinTerritorialScope true false = true := by decide

example : withinTerritorialScope true true = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府应当设立由行政首长担任指挥长的森林防火指挥机构，负责组织、协调、指导本行政区域内的森林防火工作。
> 市、县（市、区）森林防火主管部门负责本行政区域内森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作;其他有关部门按照职责分工，负责有关的森林防火工作。
> 有森林防火任务的乡（镇）人民政府、街道办事处应当组织人员巡山护林，开展森林火灾隐患排查、应急处置等森林防火工作。有森林防火任务的村（居）民委员会应当将森林防火纳入村规民约、居民公约，明确责任人员，协助做好森林防火工作。
> 国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的管理机构应当配备专职或者兼职人员，做好管理范围内的森林防火工作。森林、林木、林地经营者在其经营范围内承担森林防火责任，落实森林防火管理人员和防火措施。

[第 4 条 · 政府组织职责 · 查看 Lean 形式化](衡阳市森林防火条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府组织职责。市、县级政府有设立指挥机构的义务。 -/
def mustEstablishCommandBody (municipal countyLevel : Bool) : Bool :=
  municipal || countyLevel

theorem mustEstablishCommandBody_positive : mustEstablishCommandBody false true = true := by decide

example : mustEstablishCommandBody false true = true := by decide

example : mustEstablishCommandBody false false = false := by decide
```

</details>

> 第五条　森林防火工作涉及两个以上行政区域的，应当由有关地方人民政府协商建立森林防火联防机制，或者由共同的上一级人民政府确定森林防火联防区域，成立联防组织，明确联防责任，定期召开联防会议，互通防火信息，共同处置火情，并加强监督检查。

[第 5 条 · 跨区联防 · 查看 Lean 形式化](衡阳市森林防火条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区联防。涉及两个以上行政区域时应建立联防。 -/
def requiresJointPrevention (regions : Nat) : Bool :=
  decide (2 ≤ regions)

theorem requiresJointPrevention_positive : requiresJointPrevention 2 = true := by decide

example : requiresJointPrevention 2 = true := by decide

example : requiresJointPrevention 1 = false := by decide
```

</details>

> 第九条　市、县（市、区）人民政府应当根据森林防火实际需要，建设、配备下列基础设施和物资装备：
> （**一**）完善森林防火信息指挥与通讯网络、远程视频监控、护林员定位管理等系统；
> （二）配备森林防火交通运输工具、灭火器械和通信器材；
> （三）建设防火隔离带，营造生物防火林带；
> （四）修建森林防火应急道路，设置火情瞭望台、防火蓄水池、物资储备库、森林火灾扑救队伍营房等。有条件的地区建设航空灭火水源地、飞机临时停机坪等；
> （五）其他应当建设或者配备的森林防火设施、装备。

[第 9 条 · 政府配备职责 · 查看 Lean 形式化](衡阳市森林防火条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府配备职责。市、县级政府应当根据实际需要建设配备。 -/
def mustProvideFacilities (municipalOrCounty actualNeed : Bool) : Bool :=
  municipalOrCounty && actualNeed

theorem mustProvideFacilities_positive : mustProvideFacilities true true = true := by decide

example : mustProvideFacilities true true = true := by decide

example : mustProvideFacilities true false = false := by decide
```

</details>

> 第十条　穿越林区的电力、电信线路和石油、天然气管道，其建设单位或者经营单位应当在森林火灾危险地段开设防火隔离带，设置防火安全警示标志，并定期组织巡查。\
> 在林区经营宾馆、饭店、娱乐场所以及各种旅游观光项目的单位和个人，应当配备必要的森林防火设施、器材，设置森林防火警示标志。

[第 10 条 · 经营主体警示职责 · 查看 Lean 形式化](衡阳市森林防火条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营主体警示职责。在林区经营宾馆、饭店、娱乐场所或旅游观光项目的单位和个人应设置森林防火警示标志。 -/
def requiresOperatorWarningSign (inForest lodging dining entertainment sightseeing : Bool) : Bool :=
  inForest && (lodging || dining || entertainment || sightseeing)

theorem requiresOperatorWarningSign_positive : requiresOperatorWarningSign true false false false true = true := by decide

example : requiresOperatorWarningSign true false false false true = true := by decide

example : requiresOperatorWarningSign false true true true true = false := by decide
```

</details>

> 第十七条　森林高火险期内，经县（市、区）人民政府批准，森林防火主管部门可以在森林防火区的主要路口设置临时性检查点，对进入森林防火区的车辆和人员实施防火安全检查。执行检查任务的人员应当佩戴由森林防火主管部门统一制发的专用标志。

[第 17 条 · 行政批准条件 · 查看 Lean 形式化](衡阳市森林防火条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政批准条件。设立临时检查点须在森林高火险期且经县级人民政府批准，并限于防火区主要路口。 -/
def mayApproveTemporaryPoint (highRisk countyApproval mainJunction : Bool) : Bool :=
  highRisk && countyApproval && mainJunction

theorem mayApproveTemporaryPoint_positive : mayApproveTemporaryPoint true true true = true := by decide

example : mayApproveTemporaryPoint true true true = true := by decide

example : mayApproveTemporaryPoint true false true = false := by decide
```

</details>

> 第二十四条　建立森林火灾重点乡镇监管制度，有下列情形之一的乡（镇）人民政府、街道办事处，由市人民政府确定为重点监管对象：
> （一）因森林火灾造成一人以上死亡或者三人以上重伤的；
> （二）年度内辖区森林火灾受害面积超过有林地总面积千分之一的；
> （三）发生持续十二小时未扑灭明火的森林火灾的；
> （四）迟报、瞒报或者谎报森林火灾造成重大影响的。
> 被确定为重点监管对象的乡（镇）人民政府、街道办事处的监管期限一般为一年，对其主要负责人、分管负责人和直接责任人视情节轻重给予相应的处分。

[第 24 条 · 重点监管触发条件 · 查看 Lean 形式化](衡阳市森林防火条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点监管触发条件。死亡一人以上、重伤三人以上、年度受害面积超过千分之一、明火持续十二小时未扑灭或重大报告影响之一即触发。 -/
def requiresKeySupervision (deaths seriousInjuries damage forestArea hours : Nat) (majorReportingImpact : Bool) : Bool :=
  decide (1 ≤ deaths) || decide (3 ≤ seriousInjuries) || decide (forestArea < 1000 * damage) || decide (12 ≤ hours) || majorReportingImpact

theorem requiresKeySupervision_positive : requiresKeySupervision 0 0 0 1000 12 false = true := by decide

example : requiresKeySupervision 0 0 0 1000 12 false = true := by decide

example : requiresKeySupervision 0 2 1 1000 11 false = false := by decide
```

</details>

### [衡阳市违法建设防控与查处条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e)

索引公布日 2021-02-18，施行日 2021-05-01。

> 第三条　本条例所称违法建设，是指违反城乡规划法律法规进行建设的情形，包括：
> （一）未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的；
> （二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证规定进行建设的；
> （三）未经批准进行临时建设或者未按照批准内容进行临时建设的；
> （四）临时建（构）筑物超过批准期限未拆除的；
> （五）其他违反城乡规划法律法规进行建设的。

[第 3 条 · 违法建设认定 · 查看 Lean 形式化](衡阳市违法建设防控与查处条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建设认定。缺少或违反适用规划许可、未经批准或违反批准内容临时建设、临时建构筑物逾期未拆以及其他规划违法均属于违法建设。 -/
def isUnlawfulConstruction (planningPermitViolation temporaryApprovalViolation overdueUndemolished otherViolation : Bool) : Bool :=
  planningPermitViolation || temporaryApprovalViolation || overdueUndemolished || otherViolation

theorem isUnlawfulConstruction_positive : isUnlawfulConstruction false false true false = true := by decide

example : isUnlawfulConstruction false false true false = true := by decide

example : isUnlawfulConstruction false false false false = false := by decide
```

</details>

> 第五条　市、县（市）、南岳区人民政府自然资源部门是本行政区域内违法建设防控与查处工作的行政主管部门，负责国有土地上和城市、县城、镇区、集镇集体土地上违法建设的防控与查处，负责乡、村庄规划区域内集体土地上乡镇企业、乡村公共设施和公益事业违法建设的防控与查处。
> 根据《湖南省城市综合管理条例》的规定，经市、县（市、区）人民政府确定应当由综合行政执法部门执法的，从其规定。
> 本条前两款所列负责违法建设查处工作的行政部门，统称为查处部门。

[第 5 条 · 执法部门确定 · 查看 Lean 形式化](衡阳市违法建设防控与查处条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法部门确定。政府确定由综合行政执法部门执法时依该确定办理。 -/
def usesComprehensiveEnforcement (governmentAssigned legalBasis : Bool) : Bool :=
  governmentAssigned && legalBasis

theorem usesComprehensiveEnforcement_positive : usesComprehensiveEnforcement true true = true := by decide

example : usesComprehensiveEnforcement true true = true := by decide

example : usesComprehensiveEnforcement false true = false := by decide
```

</details>

> 第七条　市、县（市、区）人民政府相关行政主管部门应当依法履行违法建设防控与查处联动职责：
> （一）自然资源部门依法审查规划设计方案，依法核发建设工程规划许可证，严格建设工程放线核验和规划条件核实，对违法建（构）筑物和设施，不得办理不动产登记；
> （二）住房和城乡建设部门对未取得建设工程规划许可证的建设项目，不得核发施工许可证，不得办理预售许可证、竣工验收备案；
> （三）市场监管、公安、应急、民政、人民防空、教育、文化旅游、卫生健康、生态环境等部门，对使用违法建（构）筑物和设施作为生产经营场所的，不得核发有关证照；
> （四）公安机关依法协助违法建设防控与查处工作，必要时依法进行交通管制、现场管制，对以暴力、威胁或者其他方法阻碍执法的，依法予以处置；
> （五）其他相关部门应当按照各自职责和指导协调机构的要求，依法配合联合执法。

[第 7 条 · 住建部门许可限制 · 查看 Lean 形式化](衡阳市违法建设防控与查处条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住建部门许可限制。建设项目未取得建设工程规划许可证时，禁止核发施工许可证。 -/
def constructionPermitBarred (hasPlanningPermit : Bool) : Bool :=
  !hasPlanningPermit

theorem constructionPermitBarred_positive : constructionPermitBarred false = true := by decide

example : constructionPermitBarred false = true := by decide

example : constructionPermitBarred true = false := by decide
```

</details>

> 第十五条　违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施影响的情形：
> （一）已取得建设工程规划许可证或者乡村建设规划许可证，但未按照规划许可证的规定进行建设，在限期内采取改正措施能够符合规划许可证要求的；\
> （二）未取得建设工程规划许可证或者乡村建设规划许可证即开工建设，但已取得自然资源部门的建设工程设计方案审查文件，且建设内容符合或者采取改正措施后能够符合审查文件要求的；
> （三）其他尚可采取改正措施消除对规划实施影响的。

[第 15 条 · 许可偏差可改正情形 · 查看 Lean 形式化](衡阳市违法建设防控与查处条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可偏差可改正情形。已获规划许可但未按许可建设，且能在限期内改正至符合许可时，属于可以消除规划影响的情形。 -/
def canCorrectPermitDeviation (hasPermit deviates canConformInTime : Bool) : Bool :=
  hasPermit && deviates && canConformInTime

theorem canCorrectPermitDeviation_positive : canCorrectPermitDeviation true true true = true := by decide

example : canCorrectPermitDeviation true true true = true := by decide

example : canCorrectPermitDeviation true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [衡阳市人民代表大会及其常务委员会制定地方性法规条例](原文/衡阳市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](衡阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 9 条 · 派员职责核对](条文补录2801.lean#L26) · [第 10 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L27) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 决定审批主体](条文补录2201.lean#L12) · [第 19 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L54) · [21](衡阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L25) · [第 22 条 · 派员职责核对](条文补录2801.lean#L52) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 报告报送要求](条文补录2401.lean#L11) · [第 27 条 · 主体许可行为](条文补录901.lean#L12) · [第 28 条 · 数量下限](条文补录101.lean#L40) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 32 条 · 过半数](条文补录101.lean#L51) · [第 33 条 · 可选决策程序](条文补录3101.lean#L40) · [第 34 条 · 期限余量](数值规则.lean#L24) · [第 35 条 · 日数余量](条文补录001.lean#L27) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L25) · [第 38 条 · 日数余量](条文补录001.lean#L42) · [第 39 条 · 编制文件](条文补录1601.lean#L12) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 42 条 · 义务](行为规范001.lean#L31) · [第 43 条 · 并列行为核对](条文补录2301.lean#L12) · [第 44 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [45](衡阳市人民代表大会及其常务委员会制定地方性法规条例.lean#L40) · [第 46 条 · 报告报送要求](条文补录2401.lean#L24) · [第 47 条 · 期间授权分支核对](条文补录3701.lean#L26) · [第 48 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 49 条 · 日数余量](条文补录001.lean#L55) · [第 50 条 · 条件义务](条文补录401.lean#L28) · [第 51 条 · 主体许可行为](条文补录901.lean#L25) · [第 52 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 53 条 · 何时开始施行](条文补录14201.lean#L14) |
| [衡阳市养犬管理若干规定](原文/衡阳市养犬管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60&fileId=&type=&title=%E8%A1%A1%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E8%8B%A5%E5%B9%B2%E8%A7%84%E5%AE%9A) | 13 | [第 1 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 日数余量](条文补录001.lean#L70) · [5](衡阳市养犬管理若干规定.lean#L11) · [第 6 条 · 数量上限](条文补录101.lean#L66) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 8 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 9 条 · 条件许可行为](条文补录901.lean#L38) · [第 10 条 · 罚款区间](条文补录001.lean#L86) · [第 11 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 12 条 · 义务](行为规范001.lean#L38) · [13](施行日期.lean#L1) |
| [衡阳市农作物秸秆露天禁烧和综合利用管理条例](原文/衡阳市农作物秸秆露天禁烧和综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [8](衡阳市农作物秸秆露天禁烧和综合利用管理条例.lean#L11) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L45) · [第 11 条 · 并列公开核对](条文补录2301.lean#L26) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L49) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 17 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 19 条 · 并列四项任务](条文补录1101.lean#L13) · [第 20 条 · 制定编制主体](条文补录2201.lean#L38) · [第 21 条 · 并列三项任务](条文补录1101.lean#L26) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 24 条 · 罚款区间](数值规则.lean#L37) · [第 25 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 27 条 · 何时开始施行](条文补录001.lean#L106) |
| [衡阳市农村村民住房建设管理条例](原文/衡阳市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [6](衡阳市农村村民住房建设管理条例.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L56) · [第 9 条 · 规划方案核对](条文补录1401.lean#L13) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 15 条 · 任一情形](条文补录001.lean#L119) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 依法办理主体核对](条文补录5501.lean#L12) · [18](衡阳市农村村民住房建设管理条例.lean#L25) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 工作日数余量](条文补录001.lean#L139) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 23 条 · 条件许可行为](条文补录901.lean#L51) · [24](衡阳市农村村民住房建设管理条例.lean#L41) · [第 25 条 · 罚款区间](数值规则.lean#L50) · [第 26 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 27 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 28 条 · 何时开始施行](条文补录001.lean#L154) |
| [衡阳市城市市容和环境卫生管理条例](原文/衡阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [3](衡阳市城市市容和环境卫生管理条例.lean#L42) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 12 条 · 义务](行为规范001.lean#L97) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [14](衡阳市城市市容和环境卫生管理条例.lean#L11) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 禁止](行为规范001.lean#L101) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L105) · [第 19 条 · 数量上限](条文补录101.lean#L100) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 任一情形](条文补录001.lean#L233) · [第 22 条 · 直接负责事项](条文补录801.lean#L71) · [第 23 条 · 条件义务](条文补录401.lean#L80) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 27 条 · 禁止行为](条文补录001.lean#L255) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 29 条 · 规定要求核对](条文补录1401.lean#L52) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [32](衡阳市城市市容和环境卫生管理条例.lean#L58) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 34 条 · 义务](行为规范001.lean#L109) · [第 35 条 · 层级履行核对](条文补录4701.lean#L88) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 37 条 · 义务](行为规范001.lean#L113) · [第 38 条 · 罚款区间](条文补录001.lean#L276) · [第 39 条 · 罚款区间](条文补录001.lean#L289) · [第 40 条 · 罚款区间](条文补录001.lean#L302) · [第 41 条 · 罚款区间](条文补录001.lean#L315) · [第 42 条 · 罚款区间](条文补录001.lean#L328) · [第 43 条 · 罚款区间](条文补录001.lean#L341) · [第 44 条 · 罚款区间](条文补录001.lean#L354) · [第 45 条 · 罚款区间](条文补录001.lean#L367) · [第 46 条 · 罚款区间](条文补录001.lean#L380) · [第 47 条 · 罚款区间](条文补录001.lean#L393) · [第 48 条 · 罚款区间](条文补录001.lean#L406) · [第 49 条 · 罚款区间](条文补录001.lean#L419) · [第 50 条 · 罚款区间](数值规则.lean#L91) · [第 51 条 · 罚款区间](条文补录001.lean#L432) · [第 52 条 · 罚款区间](条文补录001.lean#L445) · [第 53 条 · 罚款区间](条文补录001.lean#L458) · [第 54 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 55 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 56 条 · 指定事件之后的办理记录](条文补录14801.lean#L10) |
| [衡阳市扬尘污染防治条例](原文/衡阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L68) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 4 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L138) · [第 6 条 · 义务](行为规范001.lean#L142) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [10](衡阳市扬尘污染防治条例.lean#L72) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 15 条 · 义务](行为规范001.lean#L146) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 17 条 · 会同办理](条文补录1201.lean#L26) · [18](衡阳市扬尘污染防治条例.lean#L11) · [第 19 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 21 条 · 层级履行核对](条文补录4701.lean#L118) · [第 22 条 · 义务](行为规范001.lean#L150) · [第 23 条 · 主体权利行使](条文补录901.lean#L64) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 25 条 · 罚款区间](条文补录001.lean#L513) · [第 26 条 · 罚款区间](数值规则.lean#L132) · [27](衡阳市扬尘污染防治条例.lean#L27) · [第 28 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 30 条 · 何时开始施行](条文补录001.lean#L531) |
| [衡阳市机动车停车管理条例](原文/衡阳市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 层级职责核对](条文补录4701.lean#L133) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 指定主体实际经办的核对](条文补录14402.lean#L27) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [9](衡阳市机动车停车管理条例.lean#L11) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 11 条 · 并列行为核对](条文补录2301.lean#L54) · [第 12 条 · 并列两项任务](条文补录1101.lean#L91) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L104) · [14](衡阳市机动车停车管理条例.lean#L32) · [15](衡阳市机动车停车管理条例.lean#L54) · [第 16 条 · 并列行为核对](条文补录2301.lean#L68) · [第 17 条 · 协调职责核对](条文补录2801.lean#L143) · [第 18 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 19 条 · 并列义务](条文补录401.lean#L119) · [第 20 条 · 义务](行为规范001.lean#L168) · [第 21 条 · 日数余量](条文补录001.lean#L693) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 24 条 · 条件禁止](条文补录401.lean#L132) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 指定主体实际经办的核对](条文补录14402.lean#L44) · [第 27 条 · 列举情形之一](条文补录301.lean#L124) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 30 条 · 分项义务](条文补录301.lean#L148) · [第 31 条 · 禁止行为](条文补录001.lean#L708) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 34 条 · 及时办理](条文补录1201.lean#L39) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L143) · [36](衡阳市机动车停车管理条例.lean#L87) · [第 37 条 · 罚款区间](数值规则.lean#L160) · [第 38 条 · 罚款区间](条文补录001.lean#L725) · [第 39 条 · 罚款上限](条文补录101.lean#L111) · [第 40 条 · 罚款区间](条文补录001.lean#L738) · [第 41 条 · 罚款区间](条文补录001.lean#L753) · [第 42 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 43 条 · 何时开始施行](条文补录001.lean#L766) |
| [衡阳市森林防火条例](原文/衡阳市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc) | 27 | [1](衡阳市森林防火条例.lean#L11) · [2](衡阳市森林防火条例.lean#L25) · [第 3 条 · 并列义务](条文补录401.lean#L145) · [4](衡阳市森林防火条例.lean#L39) · [5](衡阳市森林防火条例.lean#L56) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 数量下限](条文补录101.lean#L122) · [第 8 条 · 数量下限](条文补录101.lean#L135) · [9](衡阳市森林防火条例.lean#L70) · [10](衡阳市森林防火条例.lean#L89) · [第 11 条 · 数量下限](条文补录101.lean#L148) · [第 12 条 · 各级职责](条文补录701.lean#L118) · [第 13 条 · 并列公开核对](条文补录2301.lean#L82) · [第 14 条 · 数量下限](条文补录101.lean#L161) · [第 15 条 · 分项禁止](条文补录301.lean#L169) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L83) · [17](衡阳市森林防火条例.lean#L104) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 19 条 · 立即办理](条文补录1201.lean#L52) · [第 20 条 · 分句条件禁止](条文补录601.lean#L40) · [第 21 条 · 决定审批主体](条文补录2201.lean#L51) · [第 22 条 · 组织职责核对](条文补录2801.lean#L156) · [第 23 条 · 及时办理](条文补录1201.lean#L65) · [24](衡阳市森林防火条例.lean#L118) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 26 条 · 罚款区间](数值规则.lean#L173) · [第 27 条 · 何时开始施行](条文补录001.lean#L779) |
| [衡阳市违法建设防控与查处条例](原文/衡阳市违法建设防控与查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [3](衡阳市违法建设防控与查处条例.lean#L11) · [第 4 条 · 配合职责核对](条文补录2801.lean#L169) · [5](衡阳市违法建设防控与查处条例.lean#L30) · [第 6 条 · 分项义务](条文补录301.lean#L208) · [7](衡阳市违法建设防控与查处条例.lean#L46) · [第 8 条 · 义务](行为规范001.lean#L182) · [第 9 条 · 阶段禁止](条文补录501.lean#L54) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 11 条 · 并列两项任务](条文补录1101.lean#L117) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 14 条 · 分句条件义务](条文补录601.lean#L53) · [15](衡阳市违法建设防控与查处条例.lean#L65) · [第 16 条 · 任一情形](条文补录001.lean#L833) · [第 17 条 · 任一情形](条文补录001.lean#L852) · [第 18 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L12) · [第 19 条 · 期限余量](数值规则.lean#L199) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 22 条 · 两项禁止](条文补录601.lean#L92) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 24 条 · 责令事项核对](条文补录2601.lean#L12) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 26 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 28 条 · 何时开始施行](条文补录001.lean#L869) |
| [衡阳市三江六岸滨水区域规划条例](原文/衡阳市三江六岸滨水区域规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 数量下限](条文补录101.lean#L13) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 16 条 · 罚款区间](数值规则.lean#L11) · [第 17 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 18 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 19 条 · 何时开始施行](条文补录001.lean#L14) |
| [衡阳市南岳区综合管理条例](原文/衡阳市南岳区综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L63) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 6 条 · 结合情形核对](条文补录2701.lean#L12) · [第 7 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 8 条 · 数量上限](条文补录101.lean#L87) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L67) · [第 11 条 · 规定要求核对](条文补录1401.lean#L26) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 13 条 · 规划方案核对](条文补录1401.lean#L39) · [第 14 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 15 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 并列义务](条文补录401.lean#L54) · [第 17 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L71) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 20 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L12) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 23 条 · 禁止](行为规范001.lean#L75) · [第 24 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L167) · [第 27 条 · 罚款区间](条文补录001.lean#L180) · [第 28 条 · 同版引款前件](条文补录10201.lean#L12) · [第 29 条 · 罚款区间](条文补录001.lean#L193) · [第 30 条 · 罚款区间](条文补录001.lean#L207) · [第 31 条 · 罚款区间](数值规则.lean#L63) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 34 条 · 指定事件之后的办理记录](条文补录14202.lean#L10) |
| [衡阳市历史文化名城保护条例](原文/衡阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 层级职责核对](条文补录4701.lean#L73) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 并列义务](条文补录401.lean#L67) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L82) · [第 8 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L12) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 13 条 · 期限余量](数值规则.lean#L76) · [第 14 条 · 义务](行为规范001.lean#L86) · [第 15 条 · 普遍禁止](条文补录701.lean#L27) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 17 条 · 组织实施事项](条文补录1701.lean#L25) · [第 18 条 · 办理依据核对](条文补录3801.lean#L12) · [第 19 条 · 会同分工核对](条文补录4401.lean#L12) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 21 条 · 立即办理](条文补录1201.lean#L13) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 24 条 · 义务](行为规范001.lean#L90) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 27 条 · 法律法规转致](条文补录1001.lean#L104) · [第 28 条 · 何时开始施行](条文补录001.lean#L220) |
| [衡阳市城市道路挖掘施工管理若干规定](原文/衡阳市城市道路挖掘施工管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf) | 9 | [第 1 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 2 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 3 条 · 工作日数余量](条文补录001.lean#L471) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L120) · [第 6 条 · 分项义务](条文补录301.lean#L46) · [第 7 条 · 条件义务](条文补录401.lean#L93) · [第 8 条 · 罚款区间](数值规则.lean#L104) · [第 9 条 · 参照依据与可比性记录](条文补录14203.lean#L10) |
| [衡阳市平安村社区建设条例](原文/衡阳市平安村社区建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee) | 9 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 鼓励事项](条文补录1501.lean#L12) · [第 3 条 · 制定文件](条文补录1601.lean#L77) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 层级履行核对](条文补录4701.lean#L103) · [第 6 条 · 指导职责核对](条文补录2801.lean#L104) · [第 7 条 · 村居委员会职责](条文补录701.lean#L66) · [第 8 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 9 条 · 何时开始施行](条文补录001.lean#L487) |
| [衡阳市慈善促进若干规定](原文/衡阳市慈善促进若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc) | 9 | [第 1 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 2 条 · 鼓励事项](条文补录1501.lean#L26) · [第 3 条 · 鼓励事项](条文补录1501.lean#L40) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L127) · [第 6 条 · 条件义务](条文补录401.lean#L106) · [第 7 条 · 期限余量](数值规则.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L131) · [第 9 条 · 何时开始施行](条文补录001.lean#L500) |
| [衡阳市文明行为促进条例](原文/衡阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L85) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 分项义务](条文补录301.lean#L102) · [第 5 条 · 村居委员会职责](条文补录701.lean#L105) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L157) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 禁止行为](条文补录001.lean#L544) · [第 11 条 · 禁止行为](条文补录001.lean#L567) · [第 12 条 · 禁止行为](条文补录001.lean#L587) · [第 13 条 · 禁止行为](条文补录001.lean#L612) · [第 14 条 · 禁止行为](条文补录001.lean#L631) · [第 15 条 · 禁止行为](条文补录001.lean#L649) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 17 条 · 并列四项任务](条文补录1101.lean#L65) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 20 条 · 并列两项任务](条文补录1101.lean#L78) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 24 条 · 开展活动](条文补录1701.lean#L64) · [第 25 条 · 义务](行为规范001.lean#L161) · [第 26 条 · 主体权利行使](条文补录901.lean#L77) · [第 27 条 · 责任转致核对](条文补录3301.lean#L40) · [第 28 条 · 罚款区间](条文补录001.lean#L667) · [第 29 条 · 罚款区间](条文补录001.lean#L680) · [第 30 条 · 罚款区间](数值规则.lean#L147) · [第 31 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 33 条 · 条件许可行为](条文补录901.lean#L90) · [第 34 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 35 条 · 何时开始施行](条文补录14201.lean#L28) |
| [衡阳市爱国卫生条例](原文/衡阳市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L192) · [第 3 条 · 层级履行核对](条文补录4701.lean#L148) · [第 4 条 · 并列行为核对](条文补录2301.lean#L96) · [第 5 条 · 并列三项任务](条文补录1101.lean#L104) · [第 6 条 · 义务](行为规范001.lean#L175) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 8 条 · 并列行为核对](条文补录2301.lean#L110) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 10 条 · 数量下限](条文补录101.lean#L172) · [第 11 条 · 组织活动](条文补录1701.lean#L90) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 14 条 · 周期办理](条文补录1201.lean#L78) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 主体权利行使](条文补录901.lean#L103) · [第 18 条 · 罚款区间](条文补录001.lean#L792) · [第 19 条 · 罚款区间](条文补录001.lean#L805) · [第 20 条 · 罚款区间](数值规则.lean#L186) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 22 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 23 条 · 何时开始施行](条文补录001.lean#L820) |
