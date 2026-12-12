# 大同市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **69 件**。其中 66 件合计 **2,394 条**，3 件条数待核。已开始 66 件，含 466 条规则和 13 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39)

索引公布日 2019-08-09，施行日 2019-10-01。

> 第六条　代表大组和小组的活动，按照市、县、区人民代表大会常务委员会主任会议的安排或本组较多数代表的意见进行。代表大组每半年，代表小组每季度至少活动一次。

[第 6 条 · 代表大组和小组活动安排及频次 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表大组和小组活动安排及频次。活动可依据适用的主任会议安排或本组较多数代表的意见进行，同时大组每半年和小组每季度均至少活动一次 -/
def groupActivityRequirement (fromDirectorsMeeting fromGroupOpinion : Bool)
    (activitiesInApplicablePeriod : Nat) : Prop :=
  (fromDirectorsMeeting = true ∨ fromGroupOpinion = true) ∧ 1 ≤ activitiesInApplicablePeriod

theorem groupActivitiesRequireFrequency (count : Nat) :
    (groupActivityRequirement true false count ↔ 1 ≤ count) ∧
    (groupActivityRequirement false true count ↔ 1 ≤ count) := by
  simp [groupActivityRequirement]

example : groupActivityRequirement true false 1 := by
  unfold groupActivityRequirement
  decide
example : groupActivityRequirement false true 1 := by
  unfold groupActivityRequirement
  decide
example : ¬ groupActivityRequirement true false 0 := by
  unfold groupActivityRequirement
  decide
example : ¬ groupActivityRequirement false false 1 := by
  unfold groupActivityRequirement
  decide
```

</details>

> 第十四条　市人民代表大会代表参加由本级人民代表大会或者其常务委员会安排的代表活动，代表所在单位按正常出勤对待，享受所在单位的工资和其他待遇；无固定收入的代表，根据实际情况由本级财政给予适当补贴。代表的活动经费，应当列入本级财政预算。

[第 14 条 · 参加本级人大或其常委会安排活动的代表待遇 · 查看 Lean 形式化](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参加本级人大或其常委会安排活动的代表待遇。以参加活动和安排主体判断正常出勤待遇，对无固定收入者另外适用本级财政按实际情况给予适当补贴的规定 -/
def qualifyingRepresentativeActivity (participated legislature standingCommittee : Bool) : Bool :=
  participated && (legislature || standingCommittee)

def representativeSubsidyApplies
    (participated legislature standingCommittee hasFixedIncome : Bool) : Bool :=
  qualifyingRepresentativeActivity participated legislature standingCommittee && !hasFixedIncome

theorem eligibleRepresentativeSubsidy (legislature standingCommittee : Bool) :
    representativeSubsidyApplies true legislature standingCommittee false =
      (legislature || standingCommittee) := by
  simp [representativeSubsidyApplies, qualifyingRepresentativeActivity]

example : representativeSubsidyApplies true false true false = true := by decide
example : representativeSubsidyApplies true true false true = false := by decide
example : representativeSubsidyApplies false true true false = false := by decide
```

</details>

### [大同市档案条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8)

索引公布日 2025-04-02，施行日 2025-05-01。

> 第九条　机关、团体、企业事业单位和其他组织应当按照国家有关规定，编制本单位档案分类方案、文件材料归档范围和档案保管期限表，报送同级档案主管部门；内设机构或者工作职能发生重大变化的，应当及时修订档案分类方案、文件材料归档范围和档案保管期限表，重新报送同级档案主管部门。

[第 9 条 · 档案方案修订和报送 · 查看 Lean 形式化](大同市档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案方案修订和报送。内设机构或者工作职能发生重大变化时，应及时修订三项文件并重新报送同级档案主管部门。 -/
def reviseAndResubmit (majorInternalChange majorFunctionChange : Bool) : Bool :=
  majorInternalChange || majorFunctionChange

theorem majorFunctionChangeTriggersResubmission (majorInternalChange : Bool) :
    reviseAndResubmit majorInternalChange true = true := by
  simp [reviseAndResubmit]

example : reviseAndResubmit true false = true := by decide
example : reviseAndResubmit false false = false := by decide
```

</details>

> 第十条　机关、团体、企业事业单位和其他组织应当按照归档范围和档案保管期限，收集整理应当归档的文字、图表、声像、实物等材料，并按照国家有关规定定期向档案馆移交，不得拒绝归档或者据为己有，档案馆不得拒绝接收。
> 由于单位保管条件不符合要求或者存在其他原因可能导致不安全或者严重损毁的档案，经协商可以提前交档案馆保管。

[第 10 条 · 档案提前交馆保管 · 查看 Lean 形式化](大同市档案条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案提前交馆保管。单位保管条件不符合要求，或者其他原因可能导致档案不安全或严重损毁，经协商可以提前交馆保管。 -/
def earlyTransferAllowed (inadequateStorage otherSafetyRisk otherSevereDamageRisk
    consultationCompleted : Bool) : Bool :=
  (inadequateStorage || otherSafetyRisk || otherSevereDamageRisk) && consultationCompleted

theorem earlyTransferNeedsConsultation (inadequateStorage otherSafetyRisk
    otherSevereDamageRisk : Bool) :
    earlyTransferAllowed inadequateStorage otherSafetyRisk otherSevereDamageRisk false =
      false := by simp [earlyTransferAllowed]

example : earlyTransferAllowed false false true true = true := by decide
example : earlyTransferAllowed true false false false = false := by decide
```

</details>

> 第十九条　档案馆应当根据职责权限和馆藏档案实际，会同档案形成单位或者移交单位依法确定延期向社会开放的档案目录，并报同级档案主管部门审核。

[第 19 条 · 延期开放目录程序 · 查看 Lean 形式化](大同市档案条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 延期开放目录程序。档案馆应依职责权限及馆藏实际，会同形成单位或移交单位依法确定目录，并报同级档案主管部门审核。 -/
def deferredCatalogProcedure (withinAuthority basedOnHoldings lawful
    withOriginator withTransferor submittedForPeerReview : Bool) : Bool :=
  withinAuthority && basedOnHoldings && lawful &&
    (withOriginator || withTransferor) && submittedForPeerReview

theorem deferredCatalogNeedsSubmission (withinAuthority basedOnHoldings lawful
    withOriginator withTransferor : Bool) :
    deferredCatalogProcedure withinAuthority basedOnHoldings lawful withOriginator
      withTransferor false = false := by simp [deferredCatalogProcedure]

example : deferredCatalogProcedure true true true false true true = true := by decide
example : deferredCatalogProcedure true true true true false false = false := by decide
```

</details>

> 第二十八条　鼓励、支持档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，保证档案数字化成果的质量。
> 实现传统载体档案数字化的，向档案馆移交传统载体档案时，应当同步移交档案数字化成果。

[第 28 条 · 数字化成果同步移交 · 查看 Lean 形式化](大同市档案条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字化成果同步移交。已实现传统载体档案数字化且正在向档案馆移交原传统载体档案时，应同步移交数字化成果。 -/
def simultaneousDigitalTransferRequired (digitized transferringOriginalToArchive : Bool) :
    Bool := digitized && transferringOriginalToArchive

theorem digitizationWithoutTransferDoesNotTrigger :
    simultaneousDigitalTransferRequired true false = false := by decide

example : simultaneousDigitalTransferRequired true true = true := by decide
example : simultaneousDigitalTransferRequired false true = false := by decide
```

</details>

### [大同市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812)

2025年10月30日通过，2025年11月26日批准，2026年8月26日修正，2026年9月24日批准，国家库索引公布日2026年10月8日。

> 第二十七条　生活垃圾转运设施的运营单位应当遵守下列规定：
> （一）按照规定和技术标准分类接收、存放、转运生活垃圾，生活垃圾存放时间不得超过二十四小时；
> （二）按照规定配备相应的环保设施设备，规范处理生活垃圾转运过程中产生的废气、废渣、噪音、粉尘、污水、渗滤液等，各类污染物排放达到国家、省和本市有关标准；
> （三）法律、法规的其他规定。

[第 27 条 · 全文 · 查看 Lean 形式化](大同市生活垃圾分类管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsStorageLimit (seconds : Nat) : Prop :=
  seconds ≤ 86400

theorem storage_over_limit (seconds : Nat) (h : 86400 < seconds) :
    ¬ meetsStorageLimit seconds := by
  intro meets
  exact Nat.not_lt_of_ge meets h

example : meetsStorageLimit 86400 := by unfold meetsStorageLimit; decide
example : ¬ meetsStorageLimit 86401 := by unfold meetsStorageLimit; decide
```

</details>

### [大同市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412)

索引公布日 2026-04-21。

> 第三十六条　本条例自2026年5月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法](原文/大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39) | 16 | [6](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L11) · [14](大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法.lean#L38) |
| [大同市档案条例](原文/大同市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L439) · [9](大同市档案条例.lean#L11) · [10](大同市档案条例.lean#L26) · [19](大同市档案条例.lean#L44) · [28](大同市档案条例.lean#L62) |
| [大同市生活垃圾分类管理条例](原文/大同市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812) | 37 | [第 7 条 · 义务](行为规范001.lean#L777) · [第 15 条 · 义务](行为规范001.lean#L781) · [第 17 条 · 禁止](行为规范001.lean#L785) · [第 19 条 · 分项义务](条文补录301.lean#L699) · [27](大同市生活垃圾分类管理条例.lean#L15) · [第 29 条 · 分项义务](条文补录301.lean#L722) · [第 31 条 · 义务](行为规范001.lean#L789) · [第 33 条 · 罚款区间](条文补录001.lean#L1753) · [第 34 条 · 任一情形](条文补录001.lean#L1767) |
| [云冈石窟保护条例](原文/云冈石窟保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d) | 46 | [第 4 条 · 义务](行为规范001.lean#L146) · [第 7 条 · 义务](行为规范001.lean#L150) · [第 12 条 · 义务](行为规范001.lean#L154) · [第 17 条 · 义务](行为规范001.lean#L158) · [第 20 条 · 义务](行为规范001.lean#L162) · [第 21 条 · 义务](行为规范001.lean#L166) · [第 25 条 · 义务](行为规范001.lean#L170) · [第 26 条 · 义务](行为规范001.lean#L174) · [第 29 条 · 义务](行为规范001.lean#L178) · [第 30 条 · 义务](行为规范001.lean#L182) · [第 31 条 · 义务](行为规范001.lean#L186) · [第 35 条 · 义务](行为规范001.lean#L190) · [第 37 条 · 罚款区间](条文补录001.lean#L14) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L27) |
| [大同土林保护条例](原文/大同土林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e) | 28 | [第 5 条 · 义务](行为规范001.lean#L197) · [第 6 条 · 义务](行为规范001.lean#L201) · [第 8 条 · 义务](行为规范001.lean#L205) · [第 16 条 · 义务](行为规范001.lean#L209) · [第 17 条 · 义务](行为规范001.lean#L213) · [第 18 条 · 义务](行为规范001.lean#L217) · [第 22 条 · 义务](行为规范001.lean#L221) · [第 26 条 · 罚款区间](数值规则.lean#L24) · [第 28 条 · 施行日](条文补录001.lean#L40) |
| [大同市乡镇人民代表大会工作条例](原文/大同市乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d) | 52 | [第 9 条 · 比例下限](条文补录101.lean#L13) · [第 16 条 · 义务](行为规范001.lean#L12) · [第 17 条 · 过半数](条文补录101.lean#L28) · [第 27 条 · 过半数](条文补录101.lean#L41) · [第 45 条 · 过半数](条文补录101.lean#L54) · [第 48 条 · 列举情形之一](条文补录301.lean#L14) · [第 49 条 · 列举情形之一](条文补录301.lean#L32) |
| [大同市人民代表大会常务委员会人事任免办法](原文/大同市人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3) | 38 | [第 2 条 · 义务](行为规范001.lean#L19) · [第 18 条 · 过半数](条文补录101.lean#L72) |
| [大同市人民代表大会常务委员会监督工作条例](原文/大同市人民代表大会常务委员会监督工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa) | 82 | [第 17 条 · 日数余量](条文补录001.lean#L53) · [第 19 条 · 日数余量](条文补录001.lean#L66) · [第 20 条 · 义务](行为规范001.lean#L228) · [第 21 条 · 义务](行为规范001.lean#L232) · [第 23 条 · 义务](行为规范001.lean#L236) · [第 24 条 · 义务](行为规范001.lean#L240) · [第 25 条 · 义务](行为规范001.lean#L244) · [第 40 条 · 期限余量](数值规则.lean#L37) · [第 43 条 · 日数余量](条文补录001.lean#L79) · [第 44 条 · 日数余量](条文补录001.lean#L92) · [第 72 条 · 过半数](条文补录101.lean#L85) · [第 81 条 · 义务](行为规范001.lean#L248) |
| [大同市人民代表大会常务委员会讨论决定重大事项的规定](原文/大同市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711) | 18 | [第 12 条 · 过半数](条文补录101.lean#L100) · [第 15 条 · 期限余量](数值规则.lean#L50) · [第 16 条 · 任一情形](条文补录001.lean#L105) |
| [大同市人民代表大会常务委员会议事规则](原文/大同市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917) | 39 | [第 7 条 · 过半数](条文补录101.lean#L113) · [第 15 条 · 日数余量](条文补录001.lean#L121) · [第 37 条 · 义务](行为规范001.lean#L255) · [第 38 条 · 期限余量](数值规则.lean#L63) |
| [大同市人民代表大会议事规则](原文/大同市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663) | 72 | [第 8 条 · 比例下限](条文补录101.lean#L127) · [第 15 条 · 比例下限](条文补录101.lean#L142) · [第 43 条 · 数量下限](条文补录101.lean#L160) · [第 62 条 · 义务](行为规范001.lean#L26) |
| [大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法](原文/大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b) | 47 | [第 3 条 · 义务](行为规范001.lean#L262) · [第 20 条 · 数量上限](条文补录101.lean#L171) · [第 31 条 · 义务](行为规范001.lean#L266) · [第 32 条 · 义务](行为规范001.lean#L270) · [第 37 条 · 期限余量](数值规则.lean#L76) · [第 43 条 · 义务](行为规范001.lean#L274) |
| [大同市人民防空工程建设和管理条例](原文/大同市人民防空工程建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 16 条 · 期限余量](数值规则.lean#L90) · [第 25 条 · 罚款上限](条文补录101.lean#L183) · [第 29 条 · 罚款上限](条文补录101.lean#L194) |
| [大同市企业集体合同条例](原文/大同市企业集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9) | 26 | [第 9 条 · 比例下限](条文补录101.lean#L205) · [第 10 条 · 义务](行为规范001.lean#L281) · [第 11 条 · 义务](行为规范001.lean#L285) · [第 14 条 · 比例下限](条文补录101.lean#L221) · [第 15 条 · 日数余量](条文补录001.lean#L134) · [第 16 条 · 期限余量](数值规则.lean#L104) · [第 18 条 · 提前量](条文补录101.lean#L235) · [第 19 条 · 日数余量](条文补录001.lean#L150) · [第 24 条 · 任一情形](条文补录001.lean#L163) |
| [大同市企务公开条例](原文/大同市企务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55) | 16 | [第 10 条 · 期限余量](数值规则.lean#L117) |
| [大同市促进博物馆发展条例](原文/大同市促进博物馆发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 7 条 · 分项义务](条文补录301.lean#L87) · [第 14 条 · 期限余量](数值规则.lean#L131) · [第 21 条 · 禁止行为](条文补录001.lean#L182) · [第 28 条 · 义务](行为规范001.lean#L292) · [第 29 条 · 施行日](条文补录001.lean#L200) |
| [大同市再生资源回收利用管理条例](原文/大同市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a) | 35 | [第 3 条 · 地域和事项](条文补录301.lean#L109) · [第 8 条 · 日数余量](条文补录001.lean#L213) · [第 19 条 · 数量下限](条文补录101.lean#L247) · [第 20 条 · 义务](行为规范001.lean#L299) · [第 25 条 · 数量下限](条文补录101.lean#L259) · [第 32 条 · 罚款区间](数值规则.lean#L145) · [第 33 条 · 任一情形](条文补录001.lean#L227) |
| [大同市农村公路养护管理条例](原文/大同市农村公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06) | 42 | [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 11 条 · 义务](行为规范001.lean#L306) · [第 22 条 · 义务](行为规范001.lean#L310) · [第 38 条 · 任一情形](条文补录001.lean#L244) · [第 39 条 · 任一情形](条文补录001.lean#L261) |
| [大同市农村自建房屋质量管理条例](原文/大同市农村自建房屋质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 16 条 · 义务](行为规范001.lean#L317) · [第 18 条 · 义务](行为规范001.lean#L321) · [第 22 条 · 施行日](条文补录001.lean#L279) |
| [大同市地下空间规划管理条例](原文/大同市地下空间规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93) | 28 | [第 5 条 · 义务](行为规范001.lean#L328) · [第 28 条 · 施行日](条文补录001.lean#L292) |
| [大同市地方立法条例](原文/大同市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709) | 63 | [第 19 条 · 过半数](条文补录101.lean#L271) · [第 36 条 · 过半数](条文补录101.lean#L284) · [第 37 条 · 期限余量](数值规则.lean#L160) · [第 40 条 · 日数余量](条文补录001.lean#L305) · [第 45 条 · 过半数](条文补录101.lean#L297) · [第 48 条 · 义务](行为规范001.lean#L335) · [第 58 条 · 日数余量](条文补录001.lean#L319) |
| [大同市城乡规划条例](原文/大同市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c) | 91 | [第 21 条 · 数量下限](条文补录101.lean#L311) · [第 24 条 · 义务](行为规范001.lean#L342) · [第 41 条 · 义务](行为规范001.lean#L346) · [第 43 条 · 数量上限](条文补录101.lean#L322) · [第 47 条 · 数量上限](条文补录101.lean#L334) · [第 52 条 · 数量上限](条文补录101.lean#L345) · [第 70 条 · 义务](行为规范001.lean#L350) · [第 73 条 · 任一情形](条文补录001.lean#L333) · [第 75 条 · 倍数罚款](条文补录101.lean#L356) · [第 76 条 · 倍数罚款](条文补录101.lean#L375) · [第 77 条 · 任一情形](条文补录001.lean#L352) · [第 78 条 · 分项义务](条文补录301.lean#L157) · [第 84 条 · 任一情形](条文补录001.lean#L373) · [第 85 条 · 罚款区间](条文补录001.lean#L390) · [第 86 条 · 罚款区间](数值规则.lean#L173) · [第 87 条 · 罚款区间](条文补录001.lean#L403) |
| [大同市城市供水条例](原文/大同市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2) | 49 | [第 15 条 · 任一情形](条文补录001.lean#L416) · [第 19 条 · 义务](行为规范001.lean#L357) · [第 21 条 · 提前量](条文补录101.lean#L389) · [第 25 条 · 期限余量](数值规则.lean#L186) · [第 26 条 · 义务](行为规范001.lean#L361) · [第 27 条 · 义务](行为规范001.lean#L365) · [第 28 条 · 义务](行为规范001.lean#L369) · [第 32 条 · 日数余量](条文补录001.lean#L434) · [第 35 条 · 义务](行为规范001.lean#L373) · [第 37 条 · 分项禁止](条文补录301.lean#L179) · [第 41 条 · 日数余量](条文补录001.lean#L448) · [第 42 条 · 罚款区间](条文补录001.lean#L463) · [第 43 条 · 任一情形](条文补录001.lean#L480) · [第 44 条 · 罚款区间](条文补录001.lean#L497) · [第 46 条 · 罚款区间](条文补录001.lean#L513) · [第 47 条 · 罚款区间](条文补录001.lean#L530) |
| [大同市城市供热条例](原文/大同市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808) | 56 | [第 14 条 · 任一情形](条文补录001.lean#L550) · [第 18 条 · 义务](行为规范001.lean#L380) · [第 21 条 · 提前量](条文补录101.lean#L403) · [第 22 条 · 提前量](条文补录101.lean#L414) · [第 23 条 · 义务](行为规范001.lean#L384) · [第 24 条 · 禁止行为](条文补录001.lean#L567) · [第 25 条 · 任一情形](条文补录001.lean#L588) · [第 28 条 · 期限余量](数值规则.lean#L200) · [第 30 条 · 任一情形](条文补录001.lean#L610) · [第 31 条 · 义务](行为规范001.lean#L388) · [第 37 条 · 义务](行为规范001.lean#L392) · [第 47 条 · 禁止](行为规范001.lean#L396) · [第 49 条 · 禁止行为](条文补录001.lean#L626) · [第 50 条 · 任一情形](条文补录001.lean#L643) · [第 51 条 · 罚款区间](条文补录001.lean#L659) · [第 52 条 · 罚款区间](条文补录001.lean#L678) · [第 53 条 · 罚款区间](条文补录001.lean#L699) |
| [大同市城市养犬管理条例](原文/大同市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9) | 45 | [第 8 条 · 义务](行为规范001.lean#L403) · [第 9 条 · 日数余量](条文补录001.lean#L717) · [第 10 条 · 日数余量](条文补录001.lean#L730) · [第 13 条 · 全部条件](条文补录001.lean#L743) · [第 14 条 · 义务](行为规范001.lean#L407) · [第 17 条 · 期限余量](数值规则.lean#L213) · [第 18 条 · 任一情形](条文补录001.lean#L761) · [第 19 条 · 日数余量](条文补录001.lean#L777) · [第 32 条 · 义务](行为规范001.lean#L411) · [第 36 条 · 分项义务](条文补录301.lean#L200) · [第 39 条 · 义务](行为规范001.lean#L415) · [第 41 条 · 罚款区间](条文补录001.lean#L791) |
| [大同市城市市容和环境卫生管理办法](原文/大同市城市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350) | 42 | [第 11 条 · 义务](行为规范001.lean#L422) · [第 21 条 · 分项义务](条文补录301.lean#L221) · [第 23 条 · 义务](行为规范001.lean#L426) · [第 26 条 · 禁止](行为规范001.lean#L430) · [第 27 条 · 义务](行为规范001.lean#L434) · [第 36 条 · 罚款区间](条文补录001.lean#L809) · [第 38 条 · 罚款区间](条文补录001.lean#L822) · [第 39 条 · 罚款区间](数值规则.lean#L226) · [第 42 条 · 施行日](条文补录001.lean#L836) |
| [大同市城市绿化条例](原文/大同市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778) | 42 | [第 4 条 · 义务](行为规范001.lean#L441) · [第 9 条 · 义务](行为规范001.lean#L445) · [第 10 条 · 数量下限](条文补录101.lean#L426) · [第 16 条 · 数量下限](条文补录101.lean#L444) · [第 18 条 · 禁止](行为规范001.lean#L449) · [第 19 条 · 义务](行为规范001.lean#L453) · [第 23 条 · 义务](行为规范001.lean#L457) · [第 24 条 · 禁止](行为规范001.lean#L461) · [第 29 条 · 日数余量](条文补录001.lean#L849) · [第 30 条 · 数量上限](条文补录101.lean#L459) · [第 33 条 · 禁止行为](条文补录001.lean#L862) · [第 34 条 · 罚款区间](条文补录001.lean#L886) · [第 35 条 · 倍数罚款](条文补录101.lean#L472) · [第 36 条 · 罚款区间](条文补录001.lean#L899) · [第 37 条 · 罚款区间](数值规则.lean#L239) |
| [大同市城市节约用水管理条例](原文/大同市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444) | 41 | [第 4 条 · 义务](行为规范001.lean#L468) · [第 11 条 · 义务](行为规范001.lean#L472) · [第 13 条 · 义务](行为规范001.lean#L476) · [第 16 条 · 提前量](条文补录101.lean#L489) · [第 19 条 · 义务](行为规范001.lean#L480) · [第 20 条 · 义务](行为规范001.lean#L484) · [第 21 条 · 义务](行为规范001.lean#L488) · [第 22 条 · 义务](行为规范001.lean#L492) · [第 29 条 · 义务](行为规范001.lean#L496) · [第 34 条 · 任一情形](条文补录001.lean#L912) · [第 35 条 · 罚款区间](数值规则.lean#L252) · [第 36 条 · 罚款区间](条文补录001.lean#L927) |
| [大同市城镇排水与污水处理条例](原文/大同市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b) | 33 | [第 14 条 · 义务](行为规范001.lean#L33) · [第 20 条 · 义务](行为规范001.lean#L37) · [第 22 条 · 禁止](行为规范001.lean#L41) · [第 23 条 · 义务](行为规范001.lean#L45) · [第 24 条 · 义务](行为规范001.lean#L49) · [第 30 条 · 义务](行为规范001.lean#L53) |
| [大同市大气污染防治条例](原文/大同市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L239) · [第 7 条 · 义务](行为规范001.lean#L60) · [第 9 条 · 义务](行为规范001.lean#L64) · [第 14 条 · 数量下限](条文补录101.lean#L501) · [第 21 条 · 数量下限](条文补录101.lean#L514) · [第 22 条 · 义务](行为规范001.lean#L68) · [第 25 条 · 义务](行为规范001.lean#L72) · [第 29 条 · 义务](行为规范001.lean#L76) |
| [大同市大清河流域生态修复与保护条例](原文/大同市大清河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1) | 26 | [第 26 条 · 施行日](条文补录001.lean#L940) |
| [大同市学校校园和周边环境保护条例](原文/大同市学校校园和周边环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0) | 38 | [第 3 条 · 义务](行为规范001.lean#L503) · [第 10 条 · 义务](行为规范001.lean#L507) · [第 12 条 · 义务](行为规范001.lean#L511) · [第 13 条 · 禁止](行为规范001.lean#L515) · [第 18 条 · 义务](行为规范001.lean#L519) · [第 21 条 · 禁止行为](条文补录001.lean#L953) · [第 25 条 · 义务](行为规范001.lean#L523) · [第 26 条 · 义务](行为规范001.lean#L527) · [第 28 条 · 禁止](行为规范001.lean#L531) · [第 29 条 · 禁止行为](条文补录001.lean#L970) |
| [大同市市政设施管理条例](原文/大同市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913) | 49 | [第 20 条 · 禁止行为](条文补录001.lean#L986) · [第 21 条 · 禁止行为](条文补录001.lean#L1008) · [第 25 条 · 分项义务](条文补录301.lean#L255) · [第 37 条 · 义务](行为规范001.lean#L538) · [第 38 条 · 期限余量](数值规则.lean#L265) · [第 39 条 · 分项义务](条文补录301.lean#L275) · [第 40 条 · 分项义务](条文补录301.lean#L297) · [第 42 条 · 禁止行为](条文补录001.lean#L1026) · [第 43 条 · 义务](行为规范001.lean#L542) · [第 44 条 · 禁止](行为规范001.lean#L546) |
| [大同市建筑安全生产监督管理条例](原文/大同市建筑安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L317) · [第 10 条 · 期限余量](数值规则.lean#L278) · [第 12 条 · 义务](行为规范001.lean#L553) · [第 13 条 · 义务](行为规范001.lean#L557) · [第 14 条 · 义务](行为规范001.lean#L561) · [第 17 条 · 义务](行为规范001.lean#L565) · [第 21 条 · 禁止](行为规范001.lean#L569) · [第 31 条 · 义务](行为规范001.lean#L573) |
| [大同市建筑节能条例](原文/大同市建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L334) · [第 6 条 · 义务](行为规范001.lean#L580) · [第 17 条 · 义务](行为规范001.lean#L584) · [第 19 条 · 义务](行为规范001.lean#L588) · [第 22 条 · 义务](行为规范001.lean#L592) · [第 23 条 · 数量下限](条文补录101.lean#L526) · [第 25 条 · 分项义务](条文补录301.lean#L350) · [第 34 条 · 任一情形](条文补录001.lean#L1046) · [第 36 条 · 罚款区间](数值规则.lean#L292) |
| [大同市御河流域生态保护条例](原文/大同市御河流域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f) | 31 | [第 7 条 · 义务](行为规范001.lean#L599) · [第 15 条 · 禁止行为](条文补录001.lean#L1069) · [第 28 条 · 义务](行为规范001.lean#L603) · [第 29 条 · 罚款区间](数值规则.lean#L305) |
| [大同市户外广告管理规定](原文/大同市户外广告管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66) | 29 | [第 7 条 · 任一情形](条文补录001.lean#L1086) · [第 10 条 · 期限余量](数值规则.lean#L320) · [第 17 条 · 日数余量](条文补录001.lean#L1106) · [第 19 条 · 禁止](行为规范001.lean#L610) · [第 21 条 · 日数余量](条文补录001.lean#L1119) · [第 25 条 · 义务](行为规范001.lean#L614) · [第 26 条 · 罚款区间](条文补录001.lean#L1132) · [第 28 条 · 任一情形](条文补录001.lean#L1149) |
| [大同市散装水泥和预拌混凝土管理条例](原文/大同市散装水泥和预拌混凝土管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408) | 27 | [第 3 条 · 义务](行为规范001.lean#L621) · [第 7 条 · 义务](行为规范001.lean#L625) · [第 12 条 · 义务](行为规范001.lean#L629) · [第 15 条 · 义务](行为规范001.lean#L633) · [第 22 条 · 罚款区间](数值规则.lean#L333) · [第 23 条 · 罚款上限](条文补录101.lean#L537) |
| [大同市文明行为条例](原文/大同市文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L369) · [第 20 条 · 义务](行为规范001.lean#L83) · [第 22 条 · 义务](行为规范001.lean#L87) · [第 24 条 · 义务](行为规范001.lean#L91) · [第 25 条 · 义务](行为规范001.lean#L95) |
| [大同市文瀛湖保护条例](原文/大同市文瀛湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8) | 23 | [第 4 条 · 义务](行为规范001.lean#L640) · [第 6 条 · 义务](行为规范001.lean#L644) · [第 16 条 · 禁止行为](条文补录001.lean#L1165) · [第 18 条 · 义务](行为规范001.lean#L648) · [第 20 条 · 罚款区间](数值规则.lean#L346) · [第 23 条 · 施行日](条文补录001.lean#L1187) |
| [大同市旅游条例](原文/大同市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L385) · [第 6 条 · 义务](行为规范001.lean#L655) · [第 7 条 · 义务](行为规范001.lean#L659) · [第 16 条 · 分项义务](条文补录301.lean#L401) · [第 18 条 · 义务](行为规范001.lean#L663) · [第 43 条 · 工作日数余量](条文补录001.lean#L1200) · [第 44 条 · 义务](行为规范001.lean#L667) · [第 49 条 · 罚款区间](数值规则.lean#L363) |
| [大同市智慧城市促进条例](原文/大同市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L423) · [第 34 条 · 义务](行为规范001.lean#L102) |
| [大同市机动车排气污染防治条例](原文/大同市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d) | 24 | [第 5 条 · 义务](行为规范001.lean#L674) · [第 11 条 · 日数余量](条文补录001.lean#L1214) · [第 18 条 · 罚款区间](数值规则.lean#L377) · [第 19 条 · 罚款区间](条文补录001.lean#L1227) · [第 21 条 · 罚款区间](条文补录001.lean#L1240) · [第 22 条 · 罚款区间](条文补录001.lean#L1253) |
| [大同市村务公开条例](原文/大同市村务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453) | 21 | [第 7 条 · 数量下限](条文补录101.lean#L548) · [第 12 条 · 义务](行为规范001.lean#L681) · [第 13 条 · 日数余量](条文补录001.lean#L1266) · [第 18 条 · 期限余量](数值规则.lean#L390) |
| [大同市村民讨论决定重大事项条例](原文/大同市村民讨论决定重大事项条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280674f34827) | 16 | [第 9 条 · 比例下限](条文补录101.lean#L568) · [第 10 条 · 过半数](条文补录101.lean#L581) · [第 11 条 · 义务](行为规范001.lean#L109) |
| [大同市殡葬管理办法](原文/大同市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd) | 21 | [第 14 条 · 罚款上限](条文补录101.lean#L594) · [第 15 条 · 罚款区间](数值规则.lean#L404) |
| [大同市气象设施和探测环境保护条例](原文/大同市气象设施和探测环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L455) · [第 7 条 · 义务](行为规范001.lean#L688) · [第 13 条 · 分项禁止](条文补录301.lean#L471) · [第 14 条 · 分项禁止](条文补录301.lean#L491) · [第 18 条 · 义务](行为规范001.lean#L692) · [第 22 条 · 数量下限](条文补录101.lean#L615) · [第 25 条 · 罚款区间](条文补录001.lean#L1280) · [第 26 条 · 罚款区间](数值规则.lean#L422) |
| [大同市水土保持条例](原文/大同市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L511) · [第 22 条 · 倍数罚款](条文补录101.lean#L628) · [第 23 条 · 罚款区间](数值规则.lean#L436) · [第 24 条 · 罚款区间](条文补录001.lean#L1294) |
| [大同市水污染防治条例](原文/大同市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L527) · [第 11 条 · 义务](行为规范001.lean#L116) · [第 30 条 · 义务](行为规范001.lean#L120) |
| [大同市水资源管理条例](原文/大同市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L543) · [第 19 条 · 任一情形](条文补录001.lean#L1310) · [第 22 条 · 任一情形](条文补录001.lean#L1329) |
| [大同市河道管理条例](原文/大同市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L559) · [第 24 条 · 罚款区间](条文补录001.lean#L1345) · [第 25 条 · 罚款区间](数值规则.lean#L449) · [第 26 条 · 罚款区间](条文补录001.lean#L1358) · [第 27 条 · 罚款区间](条文补录001.lean#L1378) |
| [大同市泉域水资源保护条例](原文/大同市泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L575) · [第 6 条 · 义务](行为规范001.lean#L699) · [第 17 条 · 义务](行为规范001.lean#L703) · [第 22 条 · 施行日](条文补录001.lean#L1395) |
| [大同市海绵城市建设管理条例](原文/大同市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L591) · [第 11 条 · 义务](行为规范001.lean#L710) · [第 13 条 · 义务](行为规范001.lean#L714) · [第 14 条 · 义务](行为规范001.lean#L718) · [第 20 条 · 义务](行为规范001.lean#L722) · [第 21 条 · 义务](行为规范001.lean#L726) · [第 25 条 · 义务](行为规范001.lean#L730) · [第 26 条 · 义务](行为规范001.lean#L734) · [第 31 条 · 罚款区间](数值规则.lean#L462) · [第 34 条 · 施行日](条文补录001.lean#L1408) |
| [大同市消防条例](原文/大同市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412) | 36 | [第 28 条 · 义务](行为规范001.lean#L741) · [第 32 条 · 罚款区间](条文补录001.lean#L1421) · [第 33 条 · 罚款区间](条文补录001.lean#L1434) · [第 34 条 · 罚款区间](条文补录001.lean#L1447) · [36](施行日期.lean#L1) |
| [大同市湿地保护条例](原文/大同市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f) | 20 | [第 2 条 · 地域和事项](条文补录301.lean#L608) · [第 12 条 · 禁止行为](条文补录001.lean#L1463) · [第 16 条 · 数量上限](条文补录101.lean#L644) · [第 20 条 · 施行日](条文补录001.lean#L1482) |
| [大同市煤炭资源保护办法](原文/大同市煤炭资源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735) | 49 | [第 16 条 · 义务](行为规范001.lean#L748) · [第 24 条 · 义务](行为规范001.lean#L752) · [第 28 条 · 全部条件](条文补录001.lean#L1495) · [第 29 条 · 分项义务](条文补录301.lean#L624) · [第 39 条 · 任一情形](条文补录001.lean#L1512) · [第 45 条 · 罚款区间](数值规则.lean#L477) |
| [大同市燃煤污染防治条例](原文/大同市燃煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e) | 22 | [第 9 条 · 义务](行为规范001.lean#L759) · [第 20 条 · 罚款区间](数值规则.lean#L493) |
| [大同市物业管理条例](原文/大同市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1) | 61 | [第 2 条 · 地域和事项](条文补录301.lean#L643) · [第 9 条 · 日数余量](条文补录001.lean#L1527) · [第 11 条 · 期限余量](数值规则.lean#L506) · [第 13 条 · 列举情形之一](条文补录301.lean#L659) · [第 17 条 · 分项义务](条文补录301.lean#L678) · [第 21 条 · 任一情形](条文补录001.lean#L1542) · [第 26 条 · 日数余量](条文补录001.lean#L1563) · [第 27 条 · 日数余量](条文补录001.lean#L1577) · [第 31 条 · 日数余量](条文补录001.lean#L1591) · [第 35 条 · 义务](行为规范001.lean#L766) · [第 37 条 · 日数余量](条文补录001.lean#L1616) · [第 38 条 · 日数余量](条文补录001.lean#L1632) · [第 40 条 · 禁止行为](条文补录001.lean#L1652) · [第 43 条 · 禁止](行为规范001.lean#L770) · [第 46 条 · 日数余量](条文补录001.lean#L1673) · [第 51 条 · 日数余量](条文补录001.lean#L1686) · [第 55 条 · 罚款区间](条文补录001.lean#L1701) · [第 56 条 · 罚款区间](条文补录001.lean#L1719) · [第 59 条 · 罚款区间](条文补录001.lean#L1736) |
| [大同市电动车管理条例](原文/大同市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59) | 34 | [第 3 条 · 地域和事项](条文补录301.lean#L744) · [第 12 条 · 禁止行为](条文补录001.lean#L1782) · [第 13 条 · 期限余量](数值规则.lean#L521) · [第 14 条 · 义务](行为规范001.lean#L796) · [第 17 条 · 全部条件](条文补录001.lean#L1800) · [第 19 条 · 分项义务](条文补录301.lean#L760) · [第 20 条 · 分项禁止](条文补录301.lean#L781) · [第 21 条 · 年满周岁](条文补录101.lean#L656) · [第 29 条 · 任一情形](条文补录001.lean#L1816) · [第 31 条 · 任一情形](条文补录001.lean#L1834) · [第 34 条 · 施行日](条文补录001.lean#L1851) |
| [大同市电梯安全条例](原文/大同市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L808) · [第 7 条 · 义务](行为规范001.lean#L803) · [第 9 条 · 日数余量](条文补录001.lean#L1864) · [第 17 条 · 义务](行为规范001.lean#L807) · [第 19 条 · 分项禁止](条文补录301.lean#L825) · [第 21 条 · 数量下限](条文补录101.lean#L672) · [第 23 条 · 期限余量](数值规则.lean#L534) · [第 25 条 · 工作日数余量](条文补录001.lean#L1878) · [第 26 条 · 义务](行为规范001.lean#L811) · [第 27 条 · 日数余量](条文补录001.lean#L1891) · [第 28 条 · 义务](行为规范001.lean#L815) · [第 34 条 · 义务](行为规范001.lean#L819) · [第 36 条 · 义务](行为规范001.lean#L823) · [第 38 条 · 义务](行为规范001.lean#L827) · [第 40 条 · 罚款区间](条文补录001.lean#L1904) · [第 41 条 · 罚款区间](条文补录001.lean#L1922) |
| [大同市行政执法责任制条例](原文/大同市行政执法责任制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f) | 41 | [第 3 条 · 地域和事项](条文补录301.lean#L849) · [第 9 条 · 义务](行为规范001.lean#L834) · [第 10 条 · 义务](行为规范001.lean#L838) · [第 11 条 · 义务](行为规范001.lean#L842) · [第 14 条 · 义务](行为规范001.lean#L846) · [第 16 条 · 义务](行为规范001.lean#L850) · [第 18 条 · 义务](行为规范001.lean#L854) · [第 19 条 · 义务](行为规范001.lean#L858) · [第 20 条 · 义务](行为规范001.lean#L862) · [第 22 条 · 禁止行为](条文补录001.lean#L1938) · [第 23 条 · 禁止行为](条文补录001.lean#L1953) · [第 27 条 · 任一情形](条文补录001.lean#L1976) · [第 28 条 · 日数余量](条文补录001.lean#L1994) · [第 38 条 · 期限余量](数值规则.lean#L547) · [第 40 条 · 义务](行为规范001.lean#L866) |
| [大同市预防和制止家庭暴力条例](原文/大同市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928) | 29 | [第 3 条 · 地域和事项](条文补录301.lean#L865) · [第 7 条 · 义务](行为规范001.lean#L127) · [第 18 条 · 义务](行为规范001.lean#L131) · [第 19 条 · 义务](行为规范001.lean#L135) · [第 26 条 · 义务](行为规范001.lean#L139) |
| [大同市餐厨废弃物管理条例](原文/大同市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837) | 29 | [第 3 条 · 地域和事项](条文补录301.lean#L881) · [第 6 条 · 义务](行为规范001.lean#L873) · [第 7 条 · 义务](行为规范001.lean#L877) · [第 11 条 · 期限余量](数值规则.lean#L560) · [第 12 条 · 分项义务](条文补录301.lean#L897) · [第 13 条 · 禁止行为](条文补录001.lean#L2009) · [第 16 条 · 分项义务](条文补录301.lean#L917) · [第 18 条 · 义务](行为规范001.lean#L881) · [第 20 条 · 提前量](条文补录101.lean#L693) · [第 21 条 · 义务](行为规范001.lean#L885) · [第 22 条 · 义务](行为规范001.lean#L889) · [第 24 条 · 任一情形](条文补录001.lean#L2026) · [第 25 条 · 罚款区间](条文补录001.lean#L2042) · [第 26 条 · 罚款区间](条文补录001.lean#L2059) · [第 27 条 · 罚款区间](条文补录001.lean#L2072) |
| [大同市饮用水水源保护条例](原文/大同市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77) | 30 | [第 2 条 · 地域和事项](条文补录301.lean#L938) · [第 9 条 · 分项义务](条文补录301.lean#L954) · [第 10 条 · 分项义务](条文补录301.lean#L972) · [第 13 条 · 分项义务](条文补录301.lean#L990) · [第 14 条 · 分项义务](条文补录301.lean#L1011) · [第 15 条 · 分项义务](条文补录301.lean#L1035) · [第 16 条 · 任一情形](条文补录001.lean#L2090) · [第 21 条 · 义务](行为规范001.lean#L896) · [第 26 条 · 罚款区间](数值规则.lean#L573) · [第 27 条 · 罚款区间](条文补录001.lean#L2108) · [第 28 条 · 罚款区间](条文补录001.lean#L2121) · [第 29 条 · 罚款区间](条文补录001.lean#L2143) |
| [大同火山群保护条例](原文/大同火山群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c) | 18 | [第 18 条 · 施行日](条文补录001.lean#L2160) |
| [恒山风景名胜区保护条例](原文/恒山风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee) | 37 | [第 6 条 · 分项义务](条文补录301.lean#L1055) · [第 25 条 · 义务](行为规范001.lean#L903) · [第 26 条 · 义务](行为规范001.lean#L907) · [第 28 条 · 义务](行为规范001.lean#L911) · [第 34 条 · 罚款区间](数值规则.lean#L586) |
| [大同古城保护条例](原文/大同古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768e51dc020f35) | 待核 | — |
| [大同市桑干河流域生态修复与保护条例](原文/大同市桑干河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500188289a460d1ef4) | 待核 | — |
| [大同市长城保护条例](原文/大同市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852d3aea997199) | 待核 | — |
