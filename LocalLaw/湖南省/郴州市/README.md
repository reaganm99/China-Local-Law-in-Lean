# 郴州市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **407 条**，0 件条数待核。已开始 12 件，含 372 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [郴州市历史文化名城名镇名村保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299)

索引公布日 2018-12-20，施行日 2019-03-01。

> 第十条　申报历史文化名城、名镇、名村，应当具备以下条件：
> （一）保存文物特别丰富；
> （二）历史建筑集中成片；
> （三）保留着传统格局和历史风貌；
> （四）历史上曾经作为政治、经济、文化、交通中心或者军事要地，或者发生过重要历史事件，或者其传统产业、历史上建设的重大工程对本地区的发展产生过重要影响，或者能够集中反映本地区建筑的文化特色、民族特色。
> 申报历史文化名城的，在所申报的历史文化名城保护范围内应当具有两个以上的历史文化街区。

[第 10 条 · 历史文化名城、名镇、名村申报条件 · 查看 Lean 形式化](郴州市历史文化名城名镇名村保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化名城、名镇、名村申报条件。共同条件包括文物丰富、历史建筑集中、保留传统格局与历史风貌以及符合第四项至少一种情形。名城保护范围内另须有两个以上历史文化街区。 -/
def commonHeritageConditions (richRelics clusteredBuildings traditionalLayout historicAppearance
    formerCenterOrStrategicSite majorEvent regionalDevelopmentImpact regionalBuildingCharacter :
    Bool) : Prop :=
  richRelics = true ∧ clusteredBuildings = true ∧ traditionalLayout = true ∧
    historicAppearance = true ∧
    (formerCenterOrStrategicSite = true ∨ majorEvent = true ∨
      regionalDevelopmentImpact = true ∨ regionalBuildingCharacter = true)

def heritageApplicationMeetsConditions (commonConditions : Prop) (isCity : Bool)
    (districtsWithinProtectionArea : Nat) : Prop :=
  commonConditions ∧ (isCity = true → 2 ≤ districtsWithinProtectionArea)

theorem twoDistrictsSatisfyCityThresholdWhenCoreConditionsHold {commonConditions : Prop}
    (h : commonConditions) : heritageApplicationMeetsConditions commonConditions true 2 :=
  ⟨h, fun _ => by decide⟩

example : heritageApplicationMeetsConditions
    (commonHeritageConditions true true true true false true false false) true 2 := by
  unfold heritageApplicationMeetsConditions commonHeritageConditions
  decide
example : ¬ heritageApplicationMeetsConditions
    (commonHeritageConditions true true true true false true false false) true 1 := by
  unfold heritageApplicationMeetsConditions commonHeritageConditions
  decide
```

</details>

> 第三十四条　市、县（市、区）人民政府可以组织有关部门依照相关法律、法规采取收购、产权置换等方式，取得非国有历史建筑所有权或者使用权，并通过公开招标等方式，选择符合要求的公民、法人或者其他组织对历史建筑进行利用。

[第 34 条 · 非国有历史建筑依法取得权利后的利用主体选择 · 查看 Lean 形式化](郴州市历史文化名城名镇名村保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有历史建筑依法取得权利后的利用主体选择。政府可依法取得非国有历史建筑的所有权或使用权，通过公开招标等方式选择符合要求的利用主体。 -/
def historicBuildingSelectionAuthorized (lawfulOwnership lawfulUseRight
    selectionMethodCompliant eligibleUser : Bool) : Prop :=
  (lawfulOwnership = true ∨ lawfulUseRight = true) ∧
    selectionMethodCompliant = true ∧ eligibleUser = true

theorem lawfullyAcquiredUseRightCanSupportSelection (lawfulOwnership : Bool) :
    historicBuildingSelectionAuthorized lawfulOwnership true true true :=
  ⟨Or.inr rfl, rfl, rfl⟩

example : historicBuildingSelectionAuthorized true false true true := by
  unfold historicBuildingSelectionAuthorized
  decide
example : ¬ historicBuildingSelectionAuthorized true false true false := by
  unfold historicBuildingSelectionAuthorized
  decide
```

</details>

### [郴州市城区养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea)

索引公布日 2021-12-16，施行日 2022-03-01。

> 第八条　饲养犬只，应当选择能够适应城市环境的温顺犬只品种，不得饲养禁养犬只。
> 禁养犬只名录由市公安机关会同市农业农村部门确定，并在本条例实施前向社会公布。

[第 8 条 · 饲养犬只的品种要求 · 查看 Lean 形式化](郴州市城区养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饲养犬只的品种要求。犬只品种应温顺且能适应城市环境，不得饲养禁养犬只。 -/
def breedCompliant (urbanAdapted gentle prohibited : Bool) : Prop :=
  urbanAdapted = true ∧ gentle = true ∧ prohibited = false

theorem compliantBreedIsUrbanAdaptedAndNotProhibited {adapted gentle prohibited : Bool}
    (h : breedCompliant adapted gentle prohibited) :
    adapted = true ∧ prohibited = false :=
  ⟨h.1, h.2.2⟩

example : breedCompliant true true false := by
  unfold breedCompliant
  decide
example : ¬ breedCompliant true true true := by
  unfold breedCompliant
  decide
```

</details>

> 第二十六条　养犬人在一年内因违法养犬行为累计受到行政处罚三次以上的，由公安机关注销其养犬登记，没收犬只，两年内不再予以养犬登记。

[第 26 条 · 养犬登记注销、犬只没收和限制再登记的共同适用门槛 · 查看 Lean 形式化](郴州市城区养犬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记注销、犬只没收和限制再登记的共同适用门槛。一年内因违法养犬行为累计受到三次以上行政处罚的，适用该条所列三项后果。 -/
def repeatPenaltyTrigger (dogKeepingPenaltiesWithinYear : Nat) : Prop :=
  3 ≤ dogKeepingPenaltiesWithinYear

theorem repeatPenaltyTriggerPersists {earlier later : Nat}
    (h : repeatPenaltyTrigger earlier) (increased : earlier ≤ later) :
    repeatPenaltyTrigger later :=
  Nat.le_trans h increased

example : repeatPenaltyTrigger 3 := by
  unfold repeatPenaltyTrigger
  decide
example : ¬ repeatPenaltyTrigger 2 := by
  unfold repeatPenaltyTrigger
  decide
```

</details>

### [郴州市城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0)

索引公布日 2019-12-04，施行日 2020-03-01。

> 第八条　市、县（市、区）人民政府商务管理部门应当会同自然资源和规划、住房和城乡建设、应急管理、市场监督管理、城市管理、公安机关交通管理等部门制定农贸市场建设要求和验收规范，报本级人民政府批准后向社会公布。

[第 8 条 · 农贸市场建设要求和验收规范的制定与公布程序 · 查看 Lean 形式化](郴州市城区农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场建设要求和验收规范的制定与公布程序。商务管理部门会同相关部门制定规范，报本级人民政府批准后向社会公布。 -/
def marketStandardsPublicationCompliant (jointlyFormulated approvedBeforePublication : Bool) :
    Prop :=
  jointlyFormulated = true ∧ approvedBeforePublication = true

theorem marketStandardsPublicationRequiresApproval (jointlyFormulated : Bool) :
    ¬ marketStandardsPublicationCompliant jointlyFormulated false := by
  intro h
  cases h.2

example : marketStandardsPublicationCompliant true true := by
  unfold marketStandardsPublicationCompliant
  decide
example : ¬ marketStandardsPublicationCompliant false true := by
  unfold marketStandardsPublicationCompliant
  decide
```

</details>

> 第十一条　本条例实施前已建成的不符合建设要求和验收规范的农贸市场，市、县（市、区）人民政府应当采取有效措施组织、督促市场开办者实施提质改造，提质改造后经验收合格的，由本级人民政府给予补助。

[第 11 条 · 既有不达标农贸市场提质改造补助 · 查看 Lean 形式化](郴州市城区农贸市场管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有不达标农贸市场提质改造补助。适用于条例实施前已建成且不符合建设要求和验收规范的市场，提质改造后经验收合格，由本级政府给予补助。 -/
def marketUpgradeSubsidyDue (preexisting failedStandards upgraded passedAcceptance : Bool) :
    Prop :=
  preexisting = true ∧ failedStandards = true ∧ upgraded = true ∧ passedAcceptance = true

theorem upgradedMarketSubsidyDependsOnAcceptance (passedAcceptance : Bool) :
    marketUpgradeSubsidyDue true true true passedAcceptance ↔ passedAcceptance = true := by
  simp [marketUpgradeSubsidyDue]

example : marketUpgradeSubsidyDue true true true true := by
  unfold marketUpgradeSubsidyDue
  decide
example : ¬ marketUpgradeSubsidyDue true true true false := by
  unfold marketUpgradeSubsidyDue
  decide
```

</details>

> 第十七条　农贸市场开办者应当履行农贸市场环境卫生责任，保持干净整洁。
> 农贸市场开办者应当设置垃圾分类收集容器，督促场内经营者分类投放垃圾。
> 农贸市场开办者应当做好防疫消毒和病媒生物防控工作，将场内病媒生物密度控制在国家规定的范围内。

[第 17 条 · 市场开办者的分类投放管理义务 · 查看 Lean 形式化](郴州市城区农贸市场管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场开办者的分类投放管理义务。市场开办者应当设置分类收集容器，并督促场内经营者分类投放。 -/
def wasteSortingDutiesMet (providesContainers supervisesSorting : Bool) : Prop :=
  providesContainers = true ∧ supervisesSorting = true

theorem sortingContainersAloneAreInsufficient :
    ¬ wasteSortingDutiesMet true false := by
  unfold wasteSortingDutiesMet
  decide

example : wasteSortingDutiesMet true true := by
  unfold wasteSortingDutiesMet
  decide
example : ¬ wasteSortingDutiesMet false true := by
  unfold wasteSortingDutiesMet
  decide
```

</details>

### [郴州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97)

索引公布日 2026-10-23，施行日 2026-10-23。

> 第十二条　应当遵守的乡村文明行为规范：
> （一）树立文明乡风，不倚强凌弱、不赌博、不搞低俗活动；
> （二）保护自然风貌和景观，不得破坏文物和历史遗址；
> （三）保持村容村貌整洁，按照相关规定处置病死畜禽尸体和农药、化肥等农业投入品的包装废弃物；
> （四）其他乡村文明行为。

[第 12 条 · 乡村文明行为规范第二项 · 查看 Lean 形式化](郴州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村文明行为规范第二项。保护自然风貌和景观，同时不得破坏文物和历史遗址。 -/
def ruralHeritageCompliant (protectsNaturalFeatures protectsLandscape damagesRelics
    damagesHistoricSites : Bool) : Prop :=
  protectsNaturalFeatures = true ∧ protectsLandscape = true ∧
    damagesRelics = false ∧ damagesHistoricSites = false

theorem ruralHeritageComplianceProtectsLandscapeAndSites {features landscape relics sites : Bool}
    (h : ruralHeritageCompliant features landscape relics sites) :
    landscape = true ∧ sites = false :=
  ⟨h.2.1, h.2.2.2⟩

example : ruralHeritageCompliant true true false false := by
  unfold ruralHeritageCompliant
  decide
example : ¬ ruralHeritageCompliant true true false true := by
  unfold ruralHeritageCompliant
  decide
```

</details>

### [郴州市翠江保护若干规定](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7)

索引公布日 2025-12-18。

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
| [郴州市历史文化名城名镇名村保护条例](原文/郴州市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 组织开展活动](条文补录1701.lean#L12) · [10](郴州市历史文化名城名镇名村保护条例.lean#L11) · [第 11 条 · 并列两项任务](条文补录1101.lean#L26) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 工作日数余量](条文补录001.lean#L116) · [第 14 条 · 义务](行为规范001.lean#L19) · [第 15 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 分项义务](条文补录301.lean#L94) · [第 18 条 · 数量下限](条文补录101.lean#L82) · [第 19 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 20 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 22 条 · 村居委员会职责](条文补录701.lean#L14) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 25 条 · 分项义务](条文补录301.lean#L114) · [第 26 条 · 条件许可行为](条文补录901.lean#L38) · [第 27 条 · 组织实施主体](条文补录2201.lean#L38) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 30 条 · 规定要求核对](条文补录1401.lean#L39) · [第 31 条 · 普遍禁止](条文补录701.lean#L27) · [第 32 条 · 规划方案核对](条文补录1401.lean#L52) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [34](郴州市历史文化名城名镇名村保护条例.lean#L46) · [第 35 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 36 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 37 条 · 罚款区间](数值规则.lean#L39) · [第 38 条 · 法律法规转致](条文补录1001.lean#L13) · [第 39 条 · 施行日](条文补录001.lean#L131) |
| [郴州市城区养犬管理条例](原文/郴州市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 4 条 · 并列五项任务](条文补录1101.lean#L39) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 并列义务](条文补录401.lean#L67) · [第 7 条 · 并列三项任务](条文补录1101.lean#L52) · [8](郴州市城区养犬管理条例.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L144) · [第 10 条 · 日数余量](条文补录001.lean#L161) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 13 条 · 日数余量](条文补录001.lean#L175) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 15 条 · 分项义务](条文补录301.lean#L134) · [第 16 条 · 同一记录可选事项核对](条文补录14801.lean#L11) · [第 17 条 · 日数余量](条文补录001.lean#L191) · [第 18 条 · 普遍禁止](条文补录701.lean#L40) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 20 条 · 罚款区间](条文补录001.lean#L206) · [第 21 条 · 罚款区间](条文补录001.lean#L219) · [第 22 条 · 罚款区间](条文补录001.lean#L232) · [第 23 条 · 罚款区间](条文补录001.lean#L245) · [第 24 条 · 罚款区间](条文补录001.lean#L258) · [第 25 条 · 罚款区间](条文补录001.lean#L272) · [26](郴州市城区养犬管理条例.lean#L32) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 29 条 · 期限余量](数值规则.lean#L55) · [第 30 条 · 施行日](条文补录001.lean#L285) |
| [郴州市城区农贸市场管理条例](原文/郴州市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L160) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 6 条 · 阶段义务](条文补录501.lean#L41) · [第 7 条 · 分句条件义务](条文补录601.lean#L27) · [8](郴州市城区农贸市场管理条例.lean#L11) · [第 10 条 · 并列两项任务](条文补录1101.lean#L65) · [11](郴州市城区农贸市场管理条例.lean#L32) · [第 12 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 13 条 · 提前量](条文补录101.lean#L97) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L93) · [第 16 条 · 周期办理](条文补录1201.lean#L26) · [17](郴州市城区农贸市场管理条例.lean#L52) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L26) · [第 20 条 · 数量下限](条文补录101.lean#L109) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 23 条 · 事后授权分支核对](条文补录3701.lean#L68) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 并列行为核对](条文补录2301.lean#L26) · [第 26 条 · 层级履行核对](条文补录4701.lean#L43) · [第 27 条 · 并列两项任务](条文补录1101.lean#L78) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 29 条 · 并列义务](条文补录401.lean#L106) · [第 30 条 · 罚款区间](条文补录001.lean#L298) · [第 31 条 · 罚款区间](条文补录001.lean#L311) · [第 32 条 · 罚款区间](条文补录001.lean#L324) · [第 33 条 · 罚款区间](条文补录001.lean#L339) · [第 34 条 · 罚款区间](数值规则.lean#L68) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 37 条 · 法律法规转致](条文补录1001.lean#L39) · [第 38 条 · 并列公开核对](条文补录2301.lean#L40) · [第 39 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 40 条 · 施行日](条文补录001.lean#L352) |
| [郴州市文明行为促进条例](原文/郴州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L202) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L86) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 11 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [12](郴州市文明行为促进条例.lean#L11) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 16 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 21 条 · 并列义务](条文补录401.lean#L197) · [第 22 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 23 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 25 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 27 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 30 条 · 制定文件](条文补录1601.lean#L103) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 32 条 · 罚款区间](条文补录001.lean#L719) · [第 33 条 · 罚款区间](数值规则.lean#L107) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 38 条 · 施行日](条文补录14401.lean#L14) |
| [郴州市人民代表大会及其常务委员会制定地方性法规条例](原文/郴州市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 数量下限](条文补录101.lean#L26) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 32 条 · 过半数](条文补录101.lean#L37) · [第 33 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 34 条 · 期限余量](数值规则.lean#L11) · [第 35 条 · 日数余量](条文补录001.lean#L14) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L25) · [第 38 条 · 日数余量](条文补录001.lean#L29) · [第 39 条 · 编制文件](条文补录1601.lean#L12) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 42 条 · 并列行为核对](条文补录2301.lean#L12) · [第 43 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 45 条 · 报告报送要求](条文补录2401.lean#L11) · [第 46 条 · 期间授权分支核对](条文补录3701.lean#L54) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 49 条 · 主体许可行为](条文补录901.lean#L12) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 51 条 · 施行日](条文补录001.lean#L42) |
| [郴州市农村村民住房建设管理条例](原文/郴州市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L33) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 分项义务](条文补录301.lean#L52) · [第 12 条 · 办理程度核对](条文补录2501.lean#L26) · [第 13 条 · 并列两项任务](条文补录1101.lean#L13) · [第 14 条 · 公示材料内容核对](条文补录3001.lean#L12) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 16 条 · 任一情形](条文补录001.lean#L55) · [第 17 条 · 分项义务](条文补录301.lean#L73) · [第 18 条 · 比例下限](条文补录101.lean#L52) · [第 19 条 · 工作日数余量](条文补录001.lean#L74) · [第 20 条 · 工作日数余量](条文补录001.lean#L90) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 可选行为及其限定核对](条文补录7601.lean#L28) · [第 23 条 · 条件许可行为](条文补录901.lean#L25) · [第 24 条 · 逐年办理](条文补录1201.lean#L13) · [第 25 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 26 条 · 倍数罚款](条文补录101.lean#L66) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 28 条 · 施行日](条文补录001.lean#L103) |
| [郴州市城市市容环境卫生管理条例](原文/郴州市城市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 8 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 指定主体共同办理的核对](条文补录13901.lean#L10) · [第 11 条 · 罚款区间](条文补录001.lean#L365) · [第 12 条 · 罚款区间](数值规则.lean#L81) · [第 13 条 · 义务](行为规范001.lean#L33) · [第 14 条 · 罚款区间](条文补录001.lean#L383) · [第 15 条 · 罚款区间](条文补录001.lean#L397) · [第 16 条 · 罚款上限](条文补录101.lean#L123) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 罚款区间](条文补录001.lean#L412) · [第 19 条 · 罚款区间](条文补录001.lean#L431) · [第 20 条 · 罚款区间](条文补录001.lean#L447) · [第 21 条 · 罚款区间](条文补录001.lean#L463) · [第 22 条 · 组织活动](条文补录1701.lean#L25) · [第 23 条 · 罚款区间](条文补录001.lean#L480) · [第 24 条 · 罚款上限](条文补录101.lean#L137) · [第 25 条 · 罚款区间](条文补录001.lean#L498) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 27 条 · 条件义务](条文补录401.lean#L132) · [第 28 条 · 制定编制主体](条文补录2201.lean#L51) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 30 条 · 层级职责核对](条文补录4701.lean#L58) · [第 31 条 · 免费办理](条文补录1201.lean#L39) · [第 32 条 · 并列主体的禁止行为](条文补录13101.lean#L11) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 35 条 · 施行日](条文补录14201.lean#L14) |
| [郴州市居家养老服务条例](原文/郴州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L179) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L40) · [第 6 条 · 比例下限](条文补录101.lean#L150) · [第 7 条 · 义务](行为规范001.lean#L44) · [第 8 条 · 条件义务](条文补录401.lean#L145) · [第 9 条 · 主体许可行为](条文补录901.lean#L51) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 并列行为核对](条文补录2301.lean#L54) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 会同办理](条文补录1201.lean#L52) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 义务](行为规范001.lean#L48) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 24 条 · 并列三项任务](条文补录1101.lean#L91) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 26 条 · 逐年办理](条文补录1201.lean#L65) · [第 27 条 · 义务](行为规范001.lean#L52) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 30 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 31 条 · 施行日](条文补录001.lean#L515) |
| [郴州市房屋安全管理条例](原文/郴州市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L59) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L63) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 8 条 · 义务](行为规范001.lean#L67) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 分句条件义务](条文补录601.lean#L53) · [第 14 条 · 禁止行为](条文补录001.lean#L528) · [第 15 条 · 及时办理](条文补录1201.lean#L78) · [第 16 条 · 分句条件义务](条文补录601.lean#L66) · [第 17 条 · 任一情形](条文补录001.lean#L549) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 20 条 · 任一情形](条文补录001.lean#L567) · [第 21 条 · 任一情形](条文补录001.lean#L584) · [第 22 条 · 周期办理](条文补录1201.lean#L91) · [第 24 条 · 义务](行为规范001.lean#L71) · [第 25 条 · 条件义务](条文补录401.lean#L158) · [第 26 条 · 义务](行为规范001.lean#L75) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 28 条 · 及时办理](条文补录1201.lean#L104) · [第 29 条 · 分句条件义务](条文补录601.lean#L79) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 31 条 · 标准规范核对](条文补录1401.lean#L65) · [第 32 条 · 条件禁止](条文补录401.lean#L171) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 34 条 · 并列两项任务](条文补录1101.lean#L104) · [第 35 条 · 清单许可适用](条文补录2001.lean#L41) · [第 36 条 · 并列义务](条文补录401.lean#L184) · [第 37 条 · 及时办理](条文补录1201.lean#L117) · [第 38 条 · 义务](行为规范001.lean#L79) · [第 39 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 40 条 · 工作日数余量](条文补录001.lean#L600) · [第 41 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 42 条 · 罚款区间](条文补录001.lean#L614) · [第 43 条 · 罚款区间](条文补录001.lean#L627) · [第 44 条 · 罚款区间](条文补录001.lean#L640) · [第 45 条 · 罚款区间](条文补录001.lean#L653) · [第 46 条 · 罚款区间](条文补录001.lean#L666) · [第 47 条 · 罚款区间](条文补录001.lean#L679) · [第 48 条 · 罚款区间](数值规则.lean#L94) · [第 49 条 · 罚款区间](条文补录001.lean#L692) · [第 50 条 · 罚款区间](条文补录001.lean#L705) · [第 53 条 · 参照执行与事项核对](条文补录8501.lean#L67) |
| [郴州市翠江保护若干规定](原文/郴州市翠江保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7) | 13 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 阶段义务](条文补录501.lean#L93) · [第 5 条 · 义务](行为规范001.lean#L93) · [第 6 条 · 禁止行为](条文补录001.lean#L733) · [第 7 条 · 禁止行为](条文补录001.lean#L752) · [第 8 条 · 会同办理](条文补录1201.lean#L130) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L97) · [第 11 条 · 义务](行为规范001.lean#L101) · [第 12 条 · 罚款区间](条文补录001.lean#L772) · [13](施行日期.lean#L1) |
| [郴州市苏仙岭—万华岩风景名胜区保护条例](原文/郴州市苏仙岭—万华岩风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 义务](行为规范001.lean#L108) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 10 条 · 协调关系核对](条文补录2701.lean#L12) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 17 条 · 义务](行为规范001.lean#L112) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 分项禁止](条文补录301.lean#L219) · [第 21 条 · 禁止行为](条文补录001.lean#L788) · [第 22 条 · 规划方案核对](条文补录1401.lean#L91) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 24 条 · 规划方案核对](条文补录1401.lean#L104) · [第 25 条 · 条件义务](条文补录401.lean#L210) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 30 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 33 条 · 规划方案核对](条文补录1401.lean#L117) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 35 条 · 罚款区间](数值规则.lean#L120) · [第 36 条 · 主体许可行为](条文补录901.lean#L64) · [第 37 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 38 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 41 条 · 施行日](条文补录14201.lean#L28) |
| [郴州野外用火管理若干规定](原文/郴州野外用火管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4b00a0620808) | 7 | [第 1 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 2 条 · 直接负责事项](条文补录801.lean#L116) · [第 3 条 · 主体许可行为](条文补录901.lean#L77) · [第 4 条 · 事后履责分支核对](条文补录3701.lean#L96) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 6 条 · 罚款区间](数值规则.lean#L142) · [第 7 条 · 施行日](条文补录001.lean#L806) |
