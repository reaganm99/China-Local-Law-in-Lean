# 衡阳市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **471 条**，0 件条数待核。已开始 17 件，含 429 条规则和 14 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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

[第 13 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [衡阳市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36)

索引公布日 2017-12-20，施行日 2018-03-01。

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

### [衡阳市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3)

索引公布日 2020-10-25，施行日 2020-12-01。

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [衡阳市养犬管理若干规定](原文/衡阳市养犬管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60&fileId=&type=&title=%E8%A1%A1%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E8%8B%A5%E5%B9%B2%E8%A7%84%E5%AE%9A) | 13 | [第 1 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 日数余量](条文补录001.lean#L70) · [5](衡阳市养犬管理若干规定.lean#L11) · [第 6 条 · 数量上限](条文补录101.lean#L66) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 8 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 9 条 · 条件许可行为](条文补录901.lean#L38) · [第 10 条 · 罚款区间](条文补录001.lean#L86) · [第 11 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 12 条 · 义务](行为规范001.lean#L38) · [13](施行日期.lean#L1) |
| [衡阳市城市市容和环境卫生管理条例](原文/衡阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 12 条 · 义务](行为规范001.lean#L97) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [14](衡阳市城市市容和环境卫生管理条例.lean#L11) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 禁止](行为规范001.lean#L101) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L105) · [第 19 条 · 数量上限](条文补录101.lean#L100) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 任一情形](条文补录001.lean#L233) · [第 22 条 · 直接负责事项](条文补录801.lean#L71) · [第 23 条 · 条件义务](条文补录401.lean#L80) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 27 条 · 禁止行为](条文补录001.lean#L255) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 29 条 · 规定要求核对](条文补录1401.lean#L52) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 34 条 · 义务](行为规范001.lean#L109) · [第 35 条 · 层级履行核对](条文补录4701.lean#L88) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 37 条 · 义务](行为规范001.lean#L113) · [第 38 条 · 罚款区间](条文补录001.lean#L276) · [第 39 条 · 罚款区间](条文补录001.lean#L289) · [第 40 条 · 罚款区间](条文补录001.lean#L302) · [第 41 条 · 罚款区间](条文补录001.lean#L315) · [第 42 条 · 罚款区间](条文补录001.lean#L328) · [第 43 条 · 罚款区间](条文补录001.lean#L341) · [第 44 条 · 罚款区间](条文补录001.lean#L354) · [第 45 条 · 罚款区间](条文补录001.lean#L367) · [第 46 条 · 罚款区间](条文补录001.lean#L380) · [第 47 条 · 罚款区间](条文补录001.lean#L393) · [第 48 条 · 罚款区间](条文补录001.lean#L406) · [第 49 条 · 罚款区间](条文补录001.lean#L419) · [第 50 条 · 罚款区间](数值规则.lean#L91) · [第 51 条 · 罚款区间](条文补录001.lean#L432) · [第 52 条 · 罚款区间](条文补录001.lean#L445) · [第 53 条 · 罚款区间](条文补录001.lean#L458) · [第 54 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 55 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 56 条 · 指定事件之后的办理记录](条文补录14801.lean#L10) |
| [衡阳市扬尘污染防治条例](原文/衡阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L68) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 4 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L138) · [第 6 条 · 义务](行为规范001.lean#L142) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 15 条 · 义务](行为规范001.lean#L146) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 17 条 · 会同办理](条文补录1201.lean#L26) · [18](衡阳市扬尘污染防治条例.lean#L11) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 21 条 · 层级履行核对](条文补录4701.lean#L118) · [第 22 条 · 义务](行为规范001.lean#L150) · [第 23 条 · 主体权利行使](条文补录901.lean#L64) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 25 条 · 罚款区间](条文补录001.lean#L513) · [第 26 条 · 罚款区间](数值规则.lean#L132) · [27](衡阳市扬尘污染防治条例.lean#L27) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 30 条 · 施行日](条文补录001.lean#L531) |
| [衡阳市机动车停车管理条例](原文/衡阳市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 层级职责核对](条文补录4701.lean#L133) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 指定主体实际经办的核对](条文补录14402.lean#L27) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [9](衡阳市机动车停车管理条例.lean#L11) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 11 条 · 并列行为核对](条文补录2301.lean#L54) · [第 12 条 · 并列两项任务](条文补录1101.lean#L91) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L104) · [14](衡阳市机动车停车管理条例.lean#L32) · [15](衡阳市机动车停车管理条例.lean#L54) · [第 16 条 · 并列行为核对](条文补录2301.lean#L68) · [第 17 条 · 协调职责核对](条文补录2801.lean#L143) · [第 18 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 19 条 · 并列义务](条文补录401.lean#L119) · [第 20 条 · 义务](行为规范001.lean#L168) · [第 21 条 · 日数余量](条文补录001.lean#L693) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 24 条 · 条件禁止](条文补录401.lean#L132) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 指定主体实际经办的核对](条文补录14402.lean#L44) · [第 27 条 · 列举情形之一](条文补录301.lean#L124) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 30 条 · 分项义务](条文补录301.lean#L148) · [第 31 条 · 禁止行为](条文补录001.lean#L708) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 34 条 · 及时办理](条文补录1201.lean#L39) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 37 条 · 罚款区间](数值规则.lean#L160) · [第 38 条 · 罚款区间](条文补录001.lean#L725) · [第 39 条 · 罚款上限](条文补录101.lean#L111) · [第 40 条 · 罚款区间](条文补录001.lean#L738) · [第 41 条 · 罚款区间](条文补录001.lean#L753) · [第 42 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 43 条 · 施行日](条文补录001.lean#L766) |
| [衡阳市三江六岸滨水区域规划条例](原文/衡阳市三江六岸滨水区域规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 数量下限](条文补录101.lean#L13) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 16 条 · 罚款区间](数值规则.lean#L11) · [第 17 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 18 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 19 条 · 施行日](条文补录001.lean#L14) |
| [衡阳市人民代表大会及其常务委员会制定地方性法规条例](原文/衡阳市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 9 条 · 派员职责核对](条文补录2801.lean#L26) · [第 10 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L27) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 决定审批主体](条文补录2201.lean#L12) · [第 19 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 22 条 · 派员职责核对](条文补录2801.lean#L52) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 分句条件义务](条文补录601.lean#L14) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 报告报送要求](条文补录2401.lean#L11) · [第 27 条 · 主体许可行为](条文补录901.lean#L12) · [第 28 条 · 数量下限](条文补录101.lean#L40) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 32 条 · 过半数](条文补录101.lean#L51) · [第 33 条 · 可选决策程序](条文补录3101.lean#L40) · [第 34 条 · 期限余量](数值规则.lean#L24) · [第 35 条 · 日数余量](条文补录001.lean#L27) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L25) · [第 38 条 · 日数余量](条文补录001.lean#L42) · [第 39 条 · 编制文件](条文补录1601.lean#L12) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 42 条 · 义务](行为规范001.lean#L31) · [第 43 条 · 并列行为核对](条文补录2301.lean#L12) · [第 44 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 46 条 · 报告报送要求](条文补录2401.lean#L24) · [第 47 条 · 期间授权分支核对](条文补录3701.lean#L26) · [第 48 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 49 条 · 日数余量](条文补录001.lean#L55) · [第 50 条 · 条件义务](条文补录401.lean#L28) · [第 51 条 · 主体许可行为](条文补录901.lean#L25) · [第 52 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 53 条 · 施行日](条文补录14201.lean#L14) |
| [衡阳市农作物秸秆露天禁烧和综合利用管理条例](原文/衡阳市农作物秸秆露天禁烧和综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L45) · [第 11 条 · 并列公开核对](条文补录2301.lean#L26) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L49) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 19 条 · 并列四项任务](条文补录1101.lean#L13) · [第 20 条 · 制定编制主体](条文补录2201.lean#L38) · [第 21 条 · 并列三项任务](条文补录1101.lean#L26) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 24 条 · 罚款区间](数值规则.lean#L37) · [第 25 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 27 条 · 施行日](条文补录001.lean#L106) |
| [衡阳市农村村民住房建设管理条例](原文/衡阳市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 条件义务](条文补录401.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L56) · [第 9 条 · 规划方案核对](条文补录1401.lean#L13) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 15 条 · 任一情形](条文补录001.lean#L119) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 工作日数余量](条文补录001.lean#L139) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 23 条 · 条件许可行为](条文补录901.lean#L51) · [第 25 条 · 罚款区间](数值规则.lean#L50) · [第 26 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 27 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 28 条 · 施行日](条文补录001.lean#L154) |
| [衡阳市南岳区综合管理条例](原文/衡阳市南岳区综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L63) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 6 条 · 结合情形核对](条文补录2701.lean#L12) · [第 7 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 8 条 · 数量上限](条文补录101.lean#L87) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L67) · [第 11 条 · 规定要求核对](条文补录1401.lean#L26) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 13 条 · 规划方案核对](条文补录1401.lean#L39) · [第 14 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 15 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 并列义务](条文补录401.lean#L54) · [第 17 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L71) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 23 条 · 禁止](行为规范001.lean#L75) · [第 24 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L167) · [第 27 条 · 罚款区间](条文补录001.lean#L180) · [第 28 条 · 同版引款前件](条文补录10201.lean#L12) · [第 29 条 · 罚款区间](条文补录001.lean#L193) · [第 30 条 · 罚款区间](条文补录001.lean#L207) · [第 31 条 · 罚款区间](数值规则.lean#L63) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 34 条 · 指定事件之后的办理记录](条文补录14202.lean#L10) |
| [衡阳市历史文化名城保护条例](原文/衡阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 层级职责核对](条文补录4701.lean#L73) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 并列义务](条文补录401.lean#L67) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L82) · [第 8 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L12) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 13 条 · 期限余量](数值规则.lean#L76) · [第 14 条 · 义务](行为规范001.lean#L86) · [第 15 条 · 普遍禁止](条文补录701.lean#L27) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 17 条 · 组织实施事项](条文补录1701.lean#L25) · [第 18 条 · 办理依据核对](条文补录3801.lean#L12) · [第 19 条 · 会同分工核对](条文补录4401.lean#L12) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 21 条 · 立即办理](条文补录1201.lean#L13) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 24 条 · 义务](行为规范001.lean#L90) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 27 条 · 法律法规转致](条文补录1001.lean#L104) · [第 28 条 · 施行日](条文补录001.lean#L220) |
| [衡阳市城市道路挖掘施工管理若干规定](原文/衡阳市城市道路挖掘施工管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf) | 9 | [第 1 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 2 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 3 条 · 工作日数余量](条文补录001.lean#L471) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L120) · [第 6 条 · 分项义务](条文补录301.lean#L46) · [第 7 条 · 条件义务](条文补录401.lean#L93) · [第 8 条 · 罚款区间](数值规则.lean#L104) · [第 9 条 · 参照依据与可比性记录](条文补录14203.lean#L10) |
| [衡阳市平安村社区建设条例](原文/衡阳市平安村社区建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee) | 9 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 鼓励事项](条文补录1501.lean#L12) · [第 3 条 · 制定文件](条文补录1601.lean#L77) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 层级履行核对](条文补录4701.lean#L103) · [第 6 条 · 指导职责核对](条文补录2801.lean#L104) · [第 7 条 · 村居委员会职责](条文补录701.lean#L66) · [第 8 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 9 条 · 施行日](条文补录001.lean#L487) |
| [衡阳市慈善促进若干规定](原文/衡阳市慈善促进若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a96102b0350dc) | 9 | [第 1 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 2 条 · 鼓励事项](条文补录1501.lean#L26) · [第 3 条 · 鼓励事项](条文补录1501.lean#L40) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L127) · [第 6 条 · 条件义务](条文补录401.lean#L106) · [第 7 条 · 期限余量](数值规则.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L131) · [第 9 条 · 施行日](条文补录001.lean#L500) |
| [衡阳市文明行为促进条例](原文/衡阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L85) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 分项义务](条文补录301.lean#L102) · [第 5 条 · 村居委员会职责](条文补录701.lean#L105) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L157) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 禁止行为](条文补录001.lean#L544) · [第 11 条 · 禁止行为](条文补录001.lean#L567) · [第 12 条 · 禁止行为](条文补录001.lean#L587) · [第 13 条 · 禁止行为](条文补录001.lean#L612) · [第 14 条 · 禁止行为](条文补录001.lean#L631) · [第 15 条 · 禁止行为](条文补录001.lean#L649) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 17 条 · 并列四项任务](条文补录1101.lean#L65) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 20 条 · 并列两项任务](条文补录1101.lean#L78) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 24 条 · 开展活动](条文补录1701.lean#L64) · [第 25 条 · 义务](行为规范001.lean#L161) · [第 26 条 · 主体权利行使](条文补录901.lean#L77) · [第 27 条 · 责任转致核对](条文补录3301.lean#L40) · [第 28 条 · 罚款区间](条文补录001.lean#L667) · [第 29 条 · 罚款区间](条文补录001.lean#L680) · [第 30 条 · 罚款区间](数值规则.lean#L147) · [第 31 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 33 条 · 条件许可行为](条文补录901.lean#L90) · [第 34 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 35 条 · 施行日](条文补录14201.lean#L28) |
| [衡阳市森林防火条例](原文/衡阳市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc) | 27 | [第 3 条 · 并列义务](条文补录401.lean#L145) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 数量下限](条文补录101.lean#L122) · [第 8 条 · 数量下限](条文补录101.lean#L135) · [第 11 条 · 数量下限](条文补录101.lean#L148) · [第 12 条 · 各级职责](条文补录701.lean#L118) · [第 13 条 · 并列公开核对](条文补录2301.lean#L82) · [第 14 条 · 数量下限](条文补录101.lean#L161) · [第 15 条 · 分项禁止](条文补录301.lean#L169) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 19 条 · 立即办理](条文补录1201.lean#L52) · [第 20 条 · 分句条件禁止](条文补录601.lean#L40) · [第 21 条 · 决定审批主体](条文补录2201.lean#L51) · [第 22 条 · 组织职责核对](条文补录2801.lean#L156) · [第 23 条 · 及时办理](条文补录1201.lean#L65) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 26 条 · 罚款区间](数值规则.lean#L173) · [第 27 条 · 施行日](条文补录001.lean#L779) |
| [衡阳市爱国卫生条例](原文/衡阳市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L192) · [第 3 条 · 层级履行核对](条文补录4701.lean#L148) · [第 4 条 · 并列行为核对](条文补录2301.lean#L96) · [第 5 条 · 并列三项任务](条文补录1101.lean#L104) · [第 6 条 · 义务](行为规范001.lean#L175) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 8 条 · 并列行为核对](条文补录2301.lean#L110) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 10 条 · 数量下限](条文补录101.lean#L172) · [第 11 条 · 组织活动](条文补录1701.lean#L90) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 14 条 · 周期办理](条文补录1201.lean#L78) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 主体权利行使](条文补录901.lean#L103) · [第 18 条 · 罚款区间](条文补录001.lean#L792) · [第 19 条 · 罚款区间](条文补录001.lean#L805) · [第 20 条 · 罚款区间](数值规则.lean#L186) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 22 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 23 条 · 施行日](条文补录001.lean#L820) |
| [衡阳市违法建设防控与查处条例](原文/衡阳市违法建设防控与查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 4 条 · 配合职责核对](条文补录2801.lean#L169) · [第 6 条 · 分项义务](条文补录301.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L182) · [第 9 条 · 阶段禁止](条文补录501.lean#L54) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 11 条 · 并列两项任务](条文补录1101.lean#L117) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 14 条 · 分句条件义务](条文补录601.lean#L53) · [第 16 条 · 任一情形](条文补录001.lean#L833) · [第 17 条 · 任一情形](条文补录001.lean#L852) · [第 18 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L12) · [第 19 条 · 期限余量](数值规则.lean#L199) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 22 条 · 两项禁止](条文补录601.lean#L92) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 24 条 · 责令事项核对](条文补录2601.lean#L12) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 26 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 28 条 · 施行日](条文补录001.lean#L869) |
