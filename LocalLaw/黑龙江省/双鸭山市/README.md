# 双鸭山市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 308 / 308 个可计条号，其中 300 条涉及具体规则，另有 8 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [双鸭山城市综合管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a)

索引公布日 2019-08-20，施行日 2019-10-01。

> 第六条　市、县（区）城市管理部门是本级城市综合管理工作的主管部门，根据本条例规定履行下列职责：
> （一）组织编制本级城市综合管理工作计划、实施方案和考核标准，经本级人民政府批准后组织实施；
> （二）指挥、协调、监督本级城市综合管理相关部门开展
> 城市综合管理工作；
> （三）组织开展本级城市综合管理考核工作；
> （四）行使城市管理相对集中行政处罚权；

[第 6 条 · 第一项城市综合管理方案实施 · 查看 Lean 形式化](双鸭山城市综合管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项城市综合管理方案实施。组织实施须经本级人民政府批准 -/
def implementationComplies (implemented approvedBySameLevel : Bool) : Prop :=
  implemented = true → approvedBySameLevel = true

theorem unapprovedImplementationFails : ¬ implementationComplies true false := by
  intro h
  cases h rfl

example : implementationComplies true true := fun _ => rfl
example : ¬ implementationComplies true false := unapprovedImplementationFails
```

</details>

> 第二十九条　公共客运交通管理应当达到下列要求：
> 1.  运营线路设计符合公共客运交通发展规划，方便出行；
> 2.  站点设施齐全，标志规范，站区整洁；
> 3.  车辆性能良好，设施齐全，线路标识统一规范，尾气排放达标；
> （四）驾驶员、乘务员操作规范、安全，服务文明。

[第 29 条 · 第二项公共客运站点管理 · 查看 Lean 形式化](双鸭山城市综合管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项公共客运站点管理。站点设施应齐全、标志应规范、站区应整洁 -/
def stationComplies (complete signs clean : Bool) : Prop :=
  complete = true ∧ signs = true ∧ clean = true

theorem stationComplianceRequiresAllThree (complete signs clean : Bool)
    (h : stationComplies complete signs clean) : signs = true ∧ clean = true := h.2

example : stationComplies true true true := ⟨rfl, rfl, rfl⟩
example : ¬ stationComplies true true false := by
  intro h
  cases h.2.2
```

</details>

### [双鸭山市中心城区停车管理条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38)

索引公布日 2022-05-16，施行日 2022-07-01。

> 第四条　机动车停车设施、停车泊位设置以建筑配建为主，路外停车为辅，道路路内停车为补充的原则。

[第 4 条 · 设置原则 · 查看 Lean 形式化](双鸭山市中心城区停车管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设置原则。建筑配建为主，路外停车为辅，道路路内停车为补充。 -/
inductive ParkingProvision where
  | buildingAssociated
  | offStreet
  | onStreet

def provisionRank : ParkingProvision → Nat
  | .buildingAssociated => 0
  | .offStreet => 1
  | .onStreet => 2

def hasPriority (first second : ParkingProvision) : Bool :=
  provisionRank first < provisionRank second

theorem parking_setting_priority :
    hasPriority .buildingAssociated .offStreet = true ∧
    hasPriority .offStreet .onStreet = true := by decide

example : hasPriority .buildingAssociated .onStreet = true := by decide
example : hasPriority .onStreet .offStreet = false := by decide
```

</details>

> 第二十条　大型商场、购物中心、商品批发市场等商业区和大型医疗机构、旅游景区、客流物流集散地等周边主要路段设置的收费停车泊位，适用机动车停放服务收费管理有关规定。

[第 20 条 · 收费停车泊位的适用规则 · 查看 Lean 形式化](双鸭山市中心城区停车管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费停车泊位的适用规则。在条文所指地点周边的主要路段设置的收费停车泊位，适用机动车停放服务收费管理有关规定。周边地点是否落入列举及其同类范围由事实输入。 -/
def parkingFeeRulesApply (paid onMainRoad nearCoveredSite : Bool) : Bool :=
  paid && onMainRoad && nearCoveredSite

theorem paid_spaces_on_covered_main_roads (onMainRoad nearCoveredSite : Bool) :
    parkingFeeRulesApply true onMainRoad nearCoveredSite =
      (onMainRoad && nearCoveredSite) := rfl

example : parkingFeeRulesApply true true true = true := by decide
example : parkingFeeRulesApply true false true = false := by decide
example : parkingFeeRulesApply false true true = false := by decide
example : parkingFeeRulesApply true true false = false := by decide
```

</details>

> 第二十三条　接送学生高峰时段，公安机关交通管理部门应当在校园门口及周边道路合理设置临时停靠通道、临时停车泊位、即停即走泊位。

[第 23 条 · 接送学生高峰停车安排 · 查看 Lean 形式化](双鸭山市中心城区停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接送学生高峰停车安排。校园门口及周边道路的高峰安排应同时具备三类设施 -/
def schoolParkingComplies (stoppingLane temporaryBay dropOffBay : Bool) : Prop :=
  stoppingLane = true ∧ temporaryBay = true ∧ dropOffBay = true

theorem schoolParkingHasThreeFacilities (stoppingLane temporaryBay dropOffBay : Bool)
    (h : schoolParkingComplies stoppingLane temporaryBay dropOffBay) :
    dropOffBay = true := h.2.2

example : schoolParkingComplies true true true := ⟨rfl, rfl, rfl⟩
example : ¬ schoolParkingComplies true true false := by
  intro h
  cases h.2.2
```

</details>

> 第二十六条　公安机关交通管理部门拖移违法车辆，应当在拖离地点将车辆存放地点和接受处理通知，采取有效方式通知车辆所有人或驾驶人，同时报“110”指挥中心备案供当事人电话查询。

[第 26 条 · 违法车辆拖移后的程序 · 查看 Lean 形式化](双鸭山市中心城区停车管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法车辆拖移后的程序。有效通知应涵盖存放地点和接受处理通知，并完成备案 -/
def towingProcedure (location processing owner driver filed : Bool) : Prop :=
  location = true ∧ processing = true ∧ (owner = true ∨ driver = true) ∧ filed = true

theorem ownerNoticeSufficesWithFiling (driver : Bool) :
    towingProcedure true true true driver true :=
  ⟨rfl, rfl, Or.inl rfl, rfl⟩

example : towingProcedure true true false true true := ⟨rfl, rfl, Or.inr rfl, rfl⟩
example : ¬ towingProcedure true true true false false := by
  intro h
  cases h.2.2.2
```

</details>

### [双鸭山市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d)

索引公布日 2025-04-01，施行日 2025-04-01。

> 第十五条　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。市人民代表大会有权改变或者撤销常务委员会制定的不适当的地方性法规。市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。

[第 15 条 · 第三句的闭会期间部分补充和修改 · 查看 Lean 形式化](双鸭山市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三句的闭会期间部分补充和修改。市人民代表大会闭会期间，常委会可以部分补充和修改市人民代表大会制定的地方性法规，但不得抵触其基本原则 -/
def adjournmentAmendmentAuthorized
    (congressAdjourned adoptedByCongress partialAmendment conflictsWithPrinciples : Bool) :
    Prop :=
  congressAdjourned = true ∧ adoptedByCongress = true ∧
    partialAmendment = true ∧ conflictsWithPrinciples = false

theorem conflictDefeatsAdjournmentAuthority
    (adjourned adopted partialAmendment conflicts : Bool) (h : conflicts = true) :
    ¬ adjournmentAmendmentAuthorized adjourned adopted partialAmendment conflicts := by
  intro hAuthorized
  have incompatible : true = false := h.symm.trans hAuthorized.2.2.2
  cases incompatible

example : adjournmentAmendmentAuthorized true true true false :=
  ⟨rfl, rfl, rfl, rfl⟩

example : ¬ adjournmentAmendmentAuthorized true true true true :=
  conflictDefeatsAdjournmentAuthority true true true true rfl
```

</details>

> 第六十条　交付常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出。

[第 60 条 · 地方性法规案未通过后重新提出 · 查看 Lean 形式化](双鸭山市人民代表大会及其常务委员会立法条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规案未通过后重新提出。交付常委会全体会议表决未获通过且提案人认为必须制定时，可以按本条例程序重新提出 -/
def canResubmitAfterVote
    (votedAtPlenary passed sponsorDeemsNecessary followsProcedure : Bool) : Prop :=
  votedAtPlenary = true ∧ passed = false ∧ sponsorDeemsNecessary = true ∧
    followsProcedure = true

theorem renewalRequiresPrescribedProcedure (plenary passed necessary procedure : Bool)
    (h : canResubmitAfterVote plenary passed necessary procedure) : procedure = true :=
  h.2.2.2

example : canResubmitAfterVote true false true true := ⟨rfl, rfl, rfl, rfl⟩

example : ¬ canResubmitAfterVote true false true false := by
  intro h
  cases renewalRequiresPrescribedProcedure true false true false h
```

</details>

### [双鸭山市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831)

索引公布日 2021-06-25，施行日 2021-10-01。

> 第十二条　业主大会通过的管理规约和作出的决定，对全体业主、物业使用人具有约束力。

[第 12 条 · 管理规约和决定的约束力 · 查看 Lean 形式化](双鸭山市住宅物业管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理规约和决定的约束力。业主大会通过的管理规约和作出的决定，对全体业主及物业使用人有约束力。 -/
inductive AssociationInstrument where
  | rulesAdoptedByAssembly
  | decisionMadeByAssembly
  | other

def assemblyInstrumentBinds
    (instrument : AssociationInstrument) (owner propertyUser : Bool) : Bool :=
  match instrument with
  | .rulesAdoptedByAssembly | .decisionMadeByAssembly => owner || propertyUser
  | .other => false

theorem assembly_decision_binds_owners_and_users :
    assemblyInstrumentBinds .decisionMadeByAssembly true false = true ∧
    assemblyInstrumentBinds .decisionMadeByAssembly false true = true := by decide

example : assemblyInstrumentBinds .rulesAdoptedByAssembly false true = true := by decide
example : assemblyInstrumentBinds .decisionMadeByAssembly false false = false := by decide
example : assemblyInstrumentBinds .other true true = false := by decide
```

</details>

> 第十九条　有下列情形之一的，街道办事处或者乡镇人民政府负责组建物业管理委员会，业主自行管理的除外：
> （一）不具备成立业主大会条件的；
> （二）具备成立业主大会条件但因各种原因未成立的；
> （三）业主大会会议召开后，未能选举产生业主委员会的；
> （四）需要重新选举业主委员会，经物业所在地街道办事处或者乡镇人民政府指导、协助后仍不能选举产生业主委员会的。
> 物业管理委员会的业主代表应当符合法律、法规有关业主委员会委员条件的规定。
> 第3章  前期物业管理

[第 19 条 · 物业管理委员会组建 · 查看 Lean 形式化](双鸭山市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理委员会组建。四项组建事由任一成立且业主未自行管理时，应组建委员会 -/
def committeeRequired (selfManaged ineligible unformed failedElection failedReelection : Bool) :
    Prop :=
  selfManaged = false ∧
    (ineligible = true ∨ unformed = true ∨ failedElection = true ∨ failedReelection = true)

theorem selfManagementPrecludesCommitteeDuty (a b c d : Bool) :
    ¬ committeeRequired true a b c d := by
  intro h
  cases h.1

example : committeeRequired false false false false true := ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩
example : ¬ committeeRequired true true false false false :=
  selfManagementPrecludesCommitteeDuty true false false false
```

</details>

> 第二十条　新建住宅物业实行前期物业管理。
> 建设单位应当依法完成前期物业服务人招标工作：
> （一）预售商品房项目，应当在办理商品房预售许可之前完成；
> （二）现售商品房项目，应当在办理现售备案前完成；
> （三）非出售的新建物业项目，应当在交付使用前完成。

[第 20 条 · 新建住宅项目前期物业招标时点 · 查看 Lean 形式化](双鸭山市住宅物业管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建住宅项目前期物业招标时点。根据项目类别选择招标完成的截止事项 -/
inductive HousingProject where
  | presale | completedSale | notForSale

def tenderInTime (project : HousingProject) (completion permit filing delivery : Nat) : Prop :=
  match project with
  | .presale => completion < permit
  | .completedSale => completion < filing
  | .notForSale => completion < delivery

theorem presaleTenderPrecedesPermit (completion permit filing delivery : Nat)
    (h : tenderInTime .presale completion permit filing delivery) :
    completion < permit := h

example : tenderInTime .completedSale 3 2 4 1 := by unfold tenderInTime; decide
example : ¬ tenderInTime .notForSale 4 9 9 4 := by unfold tenderInTime; decide
```

</details>

### [双鸭山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08)

索引公布日 2023-09-04，施行日 2023-10-01。

> 第十七条　在保护生态环境方面，遵守下列规定：
> （一）优先使用节能和可循环利用产品，减少使用塑料制品和一次性用品，节约资源、减少垃圾的产生，分类投放生活垃圾；
> （二）爱护花草树木，不乱刻画，不得擅自移栽、攀折、采摘；
> （三）爱护野生动物，不得违法猎捕、买卖、食用野生动物及其制品；
> （四）应当遵守的其他生态环境文明规范。

[第 17 条 · 第（一）项生活垃圾分类 · 查看 Lean 形式化](双鸭山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）项生活垃圾分类。投放生活垃圾时应分类投放 -/
def householdDisposalComplies (disposes sorted : Bool) : Prop :=
  disposes = true → sorted = true

theorem unsortedHouseholdDisposalViolates : ¬ householdDisposalComplies true false := by
  intro h
  cases h rfl

example : householdDisposalComplies true true := fun _ => rfl
example : ¬ householdDisposalComplies true false := unsortedHouseholdDisposalViolates
```

</details>

> 第二十一条　鼓励和支持参与扶贫、扶老、助残、助学、赈灾、疫情防控、环境保护等慈善公益活动，保护慈善公益活动当事人的合法权益。

[第 21 条 · 慈善公益活动和权益保护 · 查看 Lean 形式化](双鸭山市文明行为促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 慈善公益活动和权益保护。鼓励和支持参与慈善公益活动，保护活动当事人的合法权益。活动是否属于条文所指慈善公益活动由事实输入。 -/
structure CharityArticleEffects where
  encouragesParticipation : Bool
  supportsParticipation : Bool
  protectsRights : Bool

def charityArticleEffects
    (coveredActivity activityParty lawfulRight : Bool) : CharityArticleEffects :=
  ⟨coveredActivity, coveredActivity, coveredActivity && activityParty && lawfulRight⟩

theorem charitable_activity_participation_and_rights :
    (charityArticleEffects true true true).encouragesParticipation = true ∧
    (charityArticleEffects true true true).supportsParticipation = true ∧
    (charityArticleEffects true true true).protectsRights = true := by decide

example : (charityArticleEffects true true true).protectsRights = true := by decide
example : (charityArticleEffects true false true).protectsRights = false := by decide
example : (charityArticleEffects true true false).protectsRights = false := by decide
example : (charityArticleEffects false true true).supportsParticipation = false := by decide
```

</details>

> 第三十一条　行人违反本条例第十条第（五）项规定，通过马路时浏览手机等电子设备的，由县级以上公安机关交通管理部门责令改正，予以警告；拒不改正的，处以五十元罚款。

[第 31 条 · 过马路浏览电子设备的罚款 · 查看 Lean 形式化](双鸭山市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 过马路浏览电子设备的罚款。罚款以过马路浏览电子设备且拒不改正为条件 -/
def crossingFine (browsedWhileCrossing refusedCorrection : Bool) : Nat :=
  if browsedWhileCrossing && refusedCorrection then 50 else 0

theorem fineForRefusingCrosswalkCorrection (browsedWhileCrossing refusedCorrection : Bool) :
    crossingFine browsedWhileCrossing refusedCorrection = 50 ↔
      browsedWhileCrossing = true ∧ refusedCorrection = true := by
  cases browsedWhileCrossing <;> cases refusedCorrection <;> decide

example : crossingFine true true = 50 := rfl
example : crossingFine true false = 0 := rfl
```

</details>

### [双鸭山市煤矸石污染环境防治和综合利用条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76)

索引公布日 2025-11-27，施行日 2025-12-01。

> 第七条　关停矿井煤矸石或者废弃煤矸石的防治管理，由产生煤矸石的单位负责；产生煤矸石的单位发生变更的，由变更后的单位负责；所有权转移的，由转移后的单位或者个人负责；无法确认所有权人的，由煤矸石所在地县（区）人民政府负责，但是不得免除所有权人的污染防治义务。

[第 7 条 · 所有权人无法确认时的防治管理 · 查看 Lean 形式化](双鸭山市煤矸石污染环境防治和综合利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所有权人无法确认时的防治管理。关停矿井煤矸石或废弃煤矸石无法确认所有权人时，由所在地县（区）人民政府负责防治管理，同时保留所有权人的污染防治义务 -/
inductive GangueStatus where
  | closedMine
  | abandoned
  | other
  deriving DecidableEq

structure UnknownOwnerEffect where
  localCountyOrDistrictGovernmentManages : Bool
  ownerPollutionPreventionDutyRetained : Bool
  deriving DecidableEq

def unknownOwnerEffect (status : GangueStatus) (ownerIdentifiable : Bool) :
    Option UnknownOwnerEffect :=
  if (status = .closedMine ∨ status = .abandoned) ∧ ownerIdentifiable = false
  then some ⟨true, true⟩
  else none

theorem unknownOwnerRuleCoversBothCategories (status : GangueStatus)
    (ownerIdentifiable : Bool) (hCategory : status = .closedMine ∨ status = .abandoned)
    (hUnconfirmed : ownerIdentifiable = false) :
    unknownOwnerEffect status ownerIdentifiable = some ⟨true, true⟩ := by
  unfold unknownOwnerEffect
  rw [if_pos ⟨hCategory, hUnconfirmed⟩]

example : unknownOwnerEffect .abandoned false = some ⟨true, true⟩ :=
  unknownOwnerRuleCoversBothCategories .abandoned false (Or.inr rfl) rfl

example : unknownOwnerEffect .closedMine true = none := by decide
```

</details>

> 第二十九条　本条例自2025年12月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [双鸭山市赫哲族鱼皮技艺保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2)

索引公布日 2025-09-26，施行日 2025-11-01。

> 第十三条　在传承原有技艺基础上，鼓励、支持利用赫哲族鱼皮技艺资源开发符合市场需求的新制品和产业运作新模式，创作以赫哲族鱼皮技艺文化为主题的书籍、图册、影视等文艺作品。

[第 13 条 · 传承基础上的产业开发和主题文艺创作 · 查看 Lean 形式化](双鸭山市赫哲族鱼皮技艺保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传承基础上的产业开发和主题文艺创作。以传承原有技艺为基础。产业开发须利用该技艺资源并面向市场需求，涉及新制品或产业运作新模式。文艺创作以该技艺文化为主题，作品形式不限于书籍、图册和影视。 -/
inductive Article13Activity where
  | newProduct (usesCraftResources meetsMarketDemand : Bool)
  | newBusinessModel (usesCraftResources meetsMarketDemand : Bool)
  | artisticCreation (craftCultureTheme : Bool)

def article13Encouraged (buildsOnTradition : Bool) (activity : Article13Activity) : Bool :=
  buildsOnTradition &&
    match activity with
    | .newProduct usesResources meetsDemand => usesResources && meetsDemand
    | .newBusinessModel usesResources meetsDemand => usesResources && meetsDemand
    | .artisticCreation craftCultureTheme => craftCultureTheme

theorem qualifying_development_is_encouraged :
    article13Encouraged true (.newProduct true true) = true ∧
    article13Encouraged true (.newBusinessModel true true) = true := by decide

example : article13Encouraged true (.artisticCreation true) = true := by decide
example : article13Encouraged true (.newProduct true false) = false := by decide
example : article13Encouraged false (.artisticCreation true) = false := by decide
```

</details>

### [双鸭山市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5)

索引公布日 2022-12-27，施行日 2023-05-01。

> 第二条　本条例所称餐厨垃圾是从事餐饮业服务、集体供餐、食品加工等单位和个人（以下简称餐厨垃圾产生单位）在生产和经营过程中产生的食物残余、食品加工废料和废弃食用油脂。
> 前款所称的废弃食用油脂，包括不可再食用的动植物油脂和各类油水混合物。

[第 2 条 · 餐厨垃圾定义中油水混合物的归类 · 查看 Lean 形式化](双鸭山市餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾定义中油水混合物的归类。适格产生者在生产经营过程中产生的油水混合物，属于废弃食用油脂所涵盖的餐厨垃圾 -/
inductive Material where
  | foodResidue
  | foodProcessingScrap
  | inedibleAnimalOrPlantOil
  | oilWaterMixture
  | other
  deriving DecidableEq

def isCoveredKitchenWaste (coveredProducer fromProductionOrOperation : Bool)
    (material : Material) : Prop :=
  coveredProducer = true ∧ fromProductionOrOperation = true ∧
    (material = .foodResidue ∨ material = .foodProcessingScrap ∨
      material = .inedibleAnimalOrPlantOil ∨ material = .oilWaterMixture)

theorem mixturesFromCoveredActivityAreKitchenWaste (producer origin : Bool)
    (material : Material) (hProducer : producer = true) (hOrigin : origin = true)
    (hMixture : material = .oilWaterMixture) :
    isCoveredKitchenWaste producer origin material :=
  ⟨hProducer, hOrigin, Or.inr (Or.inr (Or.inr hMixture))⟩

example : isCoveredKitchenWaste true true .oilWaterMixture :=
  mixturesFromCoveredActivityAreKitchenWaste true true .oilWaterMixture rfl rfl rfl

example : ¬ isCoveredKitchenWaste true false .oilWaterMixture := by
  intro h
  cases h.2.1
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [双鸭山城市综合管理条例](原文/双鸭山城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a) | 55 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 公示公开要求](条文补录2401.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [6](双鸭山城市综合管理条例.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 日数余量](条文补录001.lean#L14) · [第 16 条 · 分句条件义务](条文补录601.lean#L27) · [第 17 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 19 条 · 禁止行为](条文补录001.lean#L29) · [第 20 条 · 禁止](行为规范001.lean#L20) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [第 22 条 · 义务限定核对·时机与频次](条文补录10001.lean#L12) · [第 23 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 24 条 · 分项禁止](条文补录301.lean#L14) · [第 25 条 · 清单义务适用](条文补录2001.lean#L27) · [第 26 条 · 分项义务](条文补录301.lean#L32) · [第 27 条 · 义务](行为规范001.lean#L24) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [29](双鸭山城市综合管理条例.lean#L31) · [第 30 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 32 条 · 普遍禁止](条文补录701.lean#L14) · [第 33 条 · 分项义务](条文补录301.lean#L51) · [第 34 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L49) · [第 36 条 · 罚款区间](条文补录001.lean#L63) · [第 37 条 · 罚款区间](条文补录001.lean#L78) · [第 38 条 · 罚款区间](条文补录001.lean#L91) · [第 39 条 · 罚款区间](条文补录001.lean#L105) · [第 40 条 · 罚款区间](条文补录001.lean#L118) · [第 41 条 · 罚款区间](条文补录001.lean#L131) · [第 42 条 · 罚款区间](条文补录001.lean#L144) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 44 条 · 罚款区间](条文补录001.lean#L161) · [第 45 条 · 罚款上限](条文补录101.lean#L13) · [第 46 条 · 罚款区间](条文补录001.lean#L174) · [第 47 条 · 罚款区间](条文补录001.lean#L188) · [第 48 条 · 罚款区间](条文补录001.lean#L204) · [第 49 条 · 罚款区间](条文补录001.lean#L219) · [第 50 条 · 罚款区间](条文补录001.lean#L232) · [第 51 条 · 罚款区间](条文补录001.lean#L246) · [第 52 条 · 罚款区间](数值规则.lean#L11) · [第 53 条 · 罚款区间](条文补录001.lean#L259) · [第 54 条 · 罚款区间](条文补录001.lean#L273) · [第 55 条 · 何时开始施行](条文补录001.lean#L286) |
| [双鸭山市中心城区停车管理条例](原文/双鸭山市中心城区停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [4](双鸭山市中心城区停车管理条例.lean#L55) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 直接负责事项](条文补录801.lean#L11) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 制定编制主体](条文补录2201.lean#L25) · [第 12 条 · 可选办理方式](条文补录3101.lean#L12) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 14 条 · 分项义务](条文补录301.lean#L71) · [第 15 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 18 条 · 任一情形](条文补录001.lean#L299) · [第 19 条 · 义务](行为规范001.lean#L35) · [20](双鸭山市中心城区停车管理条例.lean#L80) · [第 21 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 22 条 · 清单义务适用](条文补录2001.lean#L55) · [23](双鸭山市中心城区停车管理条例.lean#L11) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 25 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [26](双鸭山市中心城区停车管理条例.lean#L28) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 28 条 · 何时开始施行](条文补录001.lean#L317) |
| [双鸭山市人民代表大会及其常务委员会立法条例](原文/双鸭山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 办理管理主体](条文补录2201.lean#L38) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L42) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [15](双鸭山市人民代表大会及其常务委员会立法条例.lean#L11) · [第 16 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L46) · [第 19 条 · 义务](行为规范001.lean#L50) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 21 条 · 及时办理](条文补录1201.lean#L13) · [第 22 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 24 条 · 主体许可行为](条文补录901.lean#L25) · [第 25 条 · 可选办理方式](条文补录3101.lean#L26) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L15) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 29 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 30 条 · 派员职责核对](条文补录2801.lean#L13) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 36 条 · 过半数](条文补录101.lean#L24) · [第 37 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 38 条 · 条件义务](条文补录401.lean#L28) · [第 39 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 40 条 · 制定编制主体](条文补录2201.lean#L51) · [第 41 条 · 制定编制主体](条文补录2201.lean#L64) · [第 42 条 · 派员职责核对](条文补录2801.lean#L26) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 44 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 条件义务](条文补录401.lean#L41) · [第 46 条 · 条件义务](条文补录401.lean#L54) · [第 47 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 48 条 · 数量下限](条文补录101.lean#L37) · [第 49 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 50 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 51 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 52 条 · 过半数](条文补录101.lean#L49) · [第 53 条 · 可选办理方式](条文补录3101.lean#L96) · [第 54 条 · 可选决策程序](条文补录3101.lean#L110) · [第 55 条 · 工作日数余量](条文补录001.lean#L330) · [第 56 条 · 及时办理](条文补录1201.lean#L26) · [第 57 条 · 直接负责事项](条文补录801.lean#L26) · [第 58 条 · 并列行为核对](条文补录2301.lean#L12) · [第 59 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [60](双鸭山市人民代表大会及其常务委员会立法条例.lean#L35) · [第 61 条 · 并列原则核对](条文补录1401.lean#L13) · [第 62 条 · 职责分工事项](条文补录801.lean#L41) · [第 63 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 64 条 · 条件义务](条文补录401.lean#L67) · [第 65 条 · 条件义务](条文补录401.lean#L80) · [第 66 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 67 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 68 条 · 决定审批主体](条文补录2201.lean#L77) · [第 69 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 70 条 · 过半数](条文补录101.lean#L64) · [第 71 条 · 期限余量](数值规则.lean#L24) · [第 72 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 73 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 74 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 75 条 · 何时开始施行](条文补录14201.lean#L14) |
| [双鸭山市住宅物业管理条例](原文/双鸭山市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L92) · [第 5 条 · 分项义务](条文补录301.lean#L115) · [第 6 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L57) · [第 9 条 · 组织构成及任职来源](条文补录23101.lean#L8) · [第 10 条 · 禁止事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [12](双鸭山市住宅物业管理条例.lean#L71) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 14 条 · 分项义务](条文补录301.lean#L160) · [第 15 条 · 条件义务](条文补录401.lean#L93) · [第 16 条 · 日数余量](条文补录001.lean#L343) · [第 17 条 · 日数余量](条文补录001.lean#L366) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L26) · [19](双鸭山市住宅物业管理条例.lean#L11) · [20](双鸭山市住宅物业管理条例.lean#L36) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 22 条 · 日数余量](条文补录001.lean#L380) · [第 23 条 · 阶段义务](条文补录501.lean#L41) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 25 条 · 办理场合下的义务记录](条文补录14801.lean#L13) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 27 条 · 期限余量](数值规则.lean#L38) · [第 28 条 · 条件权利行使](条文补录901.lean#L38) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 31 条 · 可选行为记录](条文补录9901.lean#L12) · [第 32 条 · 规定要求核对](条文补录1401.lean#L26) · [第 33 条 · 条件义务](条文补录401.lean#L106) · [第 34 条 · 禁止行为](条文补录001.lean#L395) · [第 35 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 36 条 · 条件义务](条文补录401.lean#L119) · [第 37 条 · 条件义务](条文补录401.lean#L132) · [第 38 条 · 制定文件](条文补录1601.lean#L12) · [第 39 条 · 责任转致核对](条文补录3301.lean#L12) · [第 40 条 · 罚款区间](条文补录001.lean#L413) · [第 41 条 · 任一情形](条文补录001.lean#L426) · [第 42 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 43 条 · 何时开始施行](条文补录14201.lean#L31) |
| [双鸭山市文明行为促进条例](原文/双鸭山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L182) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 办理程度核对](条文补录2501.lean#L26) · [第 7 条 · 规定要求核对](条文补录1401.lean#L39) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [17](双鸭山市文明行为促进条例.lean#L11) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 20 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [21](双鸭山市文明行为促进条例.lean#L56) · [第 22 条 · 两项措施逐项核对](条文补录14802.lean#L12) · [第 23 条 · 鼓励事项](条文补录1501.lean#L26) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 25 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 26 条 · 鼓励事项](条文补录1501.lean#L40) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 28 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 29 条 · 办理场合与履行记录](条文补录10701.lean#L12) · [第 30 条 · 并列义务](条文补录401.lean#L145) · [31](双鸭山市文明行为促进条例.lean#L30) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 33 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L443) |
| [双鸭山市煤矸石污染环境防治和综合利用条例](原文/双鸭山市煤矸石污染环境防治和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 分项义务](条文补录301.lean#L199) · [7](双鸭山市煤矸石污染环境防治和综合利用条例.lean#L11) · [第 8 条 · 分句条件义务](条文补录601.lean#L40) · [第 9 条 · 并列公开核对](条文补录2301.lean#L26) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 12 条 · 数量上限](条文补录101.lean#L77) · [第 13 条 · 分句条件义务](条文补录601.lean#L53) · [第 14 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 18 条 · 办理程度核对](条文补录2501.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L64) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 25 条 · 罚款区间](条文补录001.lean#L456) · [第 26 条 · 罚款区间](条文补录001.lean#L475) · [第 27 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 28 条 · 另有规定转致核对](条文补录3301.lean#L26) · [29](施行日期.lean#L1) |
| [双鸭山市赫哲族鱼皮技艺保护条例](原文/双鸭山市赫哲族鱼皮技艺保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L222) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 5 条 · 编制文件](条文补录1601.lean#L38) · [第 6 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 7 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 鼓励事项](条文补录1501.lean#L68) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 10 条 · 规定要求核对](条文补录1401.lean#L52) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L97) · [13](双鸭山市赫哲族鱼皮技艺保护条例.lean#L11) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 15 条 · 并列四项任务](条文补录1101.lean#L26) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 17 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 明示途径核对](条文补录2701.lean#L12) · [第 19 条 · 指导职责核对](条文补录2801.lean#L52) · [第 20 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 22 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 23 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 24 条 · 何时开始施行](条文补录001.lean#L488) |
| [双鸭山市餐厨垃圾管理条例](原文/双鸭山市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [2](双鸭山市餐厨垃圾管理条例.lean#L11) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 4 条 · 方针原则的适用记录](条文补录21101.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 工作日数余量](条文补录001.lean#L501) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 10 条 · 分项义务](条文补录301.lean#L238) · [第 11 条 · 数量上限](条文补录101.lean#L90) · [第 12 条 · 分项义务](条文补录301.lean#L258) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 14 条 · 并列义务](条文补录401.lean#L158) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 罚款区间](条文补录001.lean#L514) · [第 17 条 · 罚款区间](数值规则.lean#L53) · [第 18 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 19 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 20 条 · 何时开始施行](条文补录001.lean#L527) |
| [双鸭山市中心城区山体绿线保护管理条例](原文/双鸭山市中心城区山体绿线保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101637161a5172fa7) | 待核 | [原文第 75 行](原文/双鸭山市中心城区山体绿线保护管理条例.md?plain=1#L75) · [节选 · 原文所列起始日期](条文节选.lean#L8) |
