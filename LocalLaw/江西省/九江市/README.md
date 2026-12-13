# 九江市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **498 条**，0 件条数待核。已开始 13 件，含 430 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [九江市历史建筑保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3)

2019年5月28日通过，2019年7月26日江西省人大常委会批准，2019年8月15日公布。

> 第十三条  市、县（市）人民政府应当及时向社会公布历史建筑名录，并自公布之日起三十个工作日内，在历史建筑显著位置设置保护标志，建立档案。

[第 13 条 · 全文 · 查看 Lean 形式化](九江市历史建筑保护条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsPublicationAndProtectionRequirements (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) : Prop :=
  publishedPromptly = true ∧ markerVisible = true ∧ markerWorkdays ≤ 30 ∧ archiveWorkdays ≤ 30

theorem marker_after_thirty_workdays_precludes_compliance (publishedPromptly markerVisible : Bool)
    (markerWorkdays archiveWorkdays : Nat) (late : 30 < markerWorkdays) :
    ¬ meetsPublicationAndProtectionRequirements publishedPromptly markerVisible markerWorkdays
      archiveWorkdays := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2.1 late

example : meetsPublicationAndProtectionRequirements true true 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 31 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true true 30 31 := by
  unfold meetsPublicationAndProtectionRequirements
  decide

example : ¬ meetsPublicationAndProtectionRequirements true false 30 30 := by
  unfold meetsPublicationAndProtectionRequirements
  decide
```

</details>

### [九江市城市市容管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5)

索引公布日 2017-12-07，施行日 2018-05-01。

> 第十九条　大型户外广告应当按批准的时间、地点、形式、规格设置，到期后设置人应当拆除。
> 大型户外广告设施逾期不发布内容的，由广告的经营者登设公益广告，登设公益广告的费用由经营者承担。

[第 19 条 · 大型户外广告设施逾期未发布内容 · 查看 Lean 形式化](九江市城市市容管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型户外广告设施逾期未发布内容。逾期未发布内容时，广告经营者登设公益广告并承担费用。 -/
def publicAdRequired (overdue published : Bool) : Bool :=
  overdue && !published

theorem operatorPublishesAndFundsPublicAd (overdue published : Bool)
    (late : overdue = true) (empty : published = false) :
    publicAdRequired overdue published = true := by
  simp [publicAdRequired, late, empty]

example : publicAdRequired true false = true := by decide
example : publicAdRequired true true = false := by decide
```

</details>

> 第二十七条　城市主次干道两侧建筑物前需要设置分界设施的，应当选用通透、美观的栅栏、绿篱、花坛、草坪等，出现损毁、污染的，应当及时修复、清理。闲置用地、预留地或者其他待建用地，其临街一侧应当设置临时围挡。
> 城市主次干道两侧已设的实体围墙应当予以改造，因安全、保密等特定需要的除外。

[第 27 条 · 城市主次干道两侧已设实体围墙改造 · 查看 Lean 形式化](九江市城市市容管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市主次干道两侧已设实体围墙改造。已设实体围墙应改造，因安全、保密等特定需要的除外。 -/
def wallAlterationRequired (arterialFront existingSolidWall specialNeed : Bool) : Bool :=
  arterialFront && existingSolidWall && !specialNeed

theorem existingWallWithoutExceptionNeedsAlteration
    (arterialFront existingSolidWall specialNeed : Bool)
    (front : arterialFront = true) (wall : existingSolidWall = true)
    (ordinary : specialNeed = false) :
    wallAlterationRequired arterialFront existingSolidWall specialNeed = true := by
  simp [wallAlterationRequired, front, wall, ordinary]

example : wallAlterationRequired true true false = true := by decide
example : wallAlterationRequired true true true = false := by decide
```

</details>

### [九江市城市道路通行管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae)

索引公布日 2019-12-18，施行日 2020-05-01。

> 第八条　市、县（市、区）人民政府应当组织住房和城乡建设、自然资源、公安机关交通管理、应急管理等部门，对下列城市建设项目进行交通影响评价。对交通环境可能造成重大不利影响，且无法消除的，不得立项和批准建设。
> （一）实施旧城改造、新区建设；
> （二）新建、改建、扩建学校、医院和文化、体育场（馆）等大、中型公共建筑以及商业街区、居住区、旅游区；
> （三）可能影响交通环境的其他建设项目。

[第 8 条 · 应当进行交通影响评价的城市建设项目 · 查看 Lean 形式化](九江市城市道路通行管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应当进行交通影响评价的城市建设项目。交通环境可能遭受重大不利影响且无法消除时，不得立项和批准建设。 -/
def projectApprovalBarred (covered majorPossible removable : Bool) : Bool :=
  covered && majorPossible && !removable

theorem unavoidableMajorImpactBarsApproval (covered majorPossible removable : Bool)
    (scope : covered = true) (impact : majorPossible = true)
    (unavoidable : removable = false) :
    projectApprovalBarred covered majorPossible removable = true := by
  simp [projectApprovalBarred, scope, impact, unavoidable]

example : projectApprovalBarred true true false = true := by decide
example : projectApprovalBarred true true true = false := by decide
```

</details>

> 第十五条　因工程建设需要挖掘城市道路的，应当持自然资源部门批准签发的文件和有关设计文件，到城市管理部门和公安机关交通管理部门办理审批手续，方可按照规定挖掘。
> 新建、改建、扩建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；因特殊情况需要挖掘的，应当经市、县（市、区）人民政府批准。

[第 15 条 · 城市道路工程挖掘的一般手续及保护期 · 查看 Lean 形式化](九江市城市道路通行管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路工程挖掘的一般手续及保护期。挖掘须具备规定文件并经两部门审批。保护期内因特殊情况挖掘，还须经属地政府批准。 -/
def roadExcavationMeetsRequirements
    (resourceDocument designDocument cityApproval trafficApproval
      protectedPeriod specialNeed governmentApproval : Bool) : Bool :=
  resourceDocument && designDocument && cityApproval && trafficApproval &&
    (!protectedPeriod || (specialNeed && governmentApproval))

theorem protectedRoadRequiresGovernmentApproval
    (resourceDocument designDocument cityApproval trafficApproval
      protectedPeriod specialNeed governmentApproval : Bool)
    (inPeriod : protectedPeriod = true) (missing : governmentApproval = false) :
    roadExcavationMeetsRequirements resourceDocument designDocument cityApproval
      trafficApproval protectedPeriod specialNeed governmentApproval = false := by
  simp [roadExcavationMeetsRequirements, inPeriod, missing]

example : roadExcavationMeetsRequirements true true true true true true true = true := by decide
example : roadExcavationMeetsRequirements true true true true true true false = false := by decide
```

</details>

> 第四十一条　公安机关交通管理部门及其交通警察，对情节轻微、未影响道路通行的道路交通安全违法行为人，应当指出违法行为，给予口头警告后放行。

[第 41 条 · 轻微且未影响道路通行的道路交通安全违法 · 查看 Lean 形式化](九江市城市道路通行管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微且未影响道路通行的道路交通安全违法。对该类违法应指出违法行为并给予口头警告后放行。 -/
def warningAndReleaseRequired (minor affectsTraffic : Bool) : Bool :=
  minor && !affectsTraffic

theorem minorViolationWithoutObstructionRequiresWarning (minor affectsTraffic : Bool)
    (slight : minor = true) (clear : affectsTraffic = false) :
    warningAndReleaseRequired minor affectsTraffic = true := by
  simp [warningAndReleaseRequired, slight, clear]

example : warningAndReleaseRequired true false = true := by decide
example : warningAndReleaseRequired true true = false := by decide
```

</details>

### [九江市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694)

索引公布日 2020-08-06，施行日 2020-10-01。

> 第二十八条　窗口服务行业、单位应当制定并公示行业规范和服务标准，发挥文明服务示范作用，提供便捷高效、文明礼貌的服务，树立窗口文明形象；设立优待、禁烟、噪音控制等文明宣传告示牌；保障军人等特殊人群依法享有公共服务优先权。

[第 28 条 · 窗口服务行业及单位的规范、标准制定与公示 · 查看 Lean 形式化](九江市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 窗口服务行业及单位的规范、标准制定与公示。窗口服务行业、单位应制定并公示行业规范和服务标准。 -/
def windowPublicationDutiesMet
    (rulesMade rulesPublic standardsMade standardsPublic : Bool) : Bool :=
  rulesMade && rulesPublic && standardsMade && standardsPublic

theorem unpublishedRulesLeaveWindowDutiesUnmet
    (rulesMade rulesPublic standardsMade standardsPublic : Bool)
    (missing : rulesPublic = false) :
    windowPublicationDutiesMet rulesMade rulesPublic standardsMade standardsPublic = false := by
  simp [windowPublicationDutiesMet, missing]

example : windowPublicationDutiesMet true true true true = true := by decide
example : windowPublicationDutiesMet true false true true = false := by decide
```

</details>

> 第三十九条　违反本条例第十八条第六项规定，从建筑物中抛掷物品或者从建筑物上坠落的物品造成他人损害的，公安等机关应当依法及时调查，查清责任人，由侵权人依法承担侵权责任；经调查难以确定具体侵权人的，除能够证明自己不是侵权人的外，由可能加害的建筑物使用人给予补偿。可能加害的建筑物使用人补偿后，有权向侵权人追偿。

[第 39 条 · 建筑物抛掷物或坠落物致损后的补偿 · 查看 Lean 形式化](九江市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑物抛掷物或坠落物致损后的补偿。经调查难以确定侵权人时，由可能加害的建筑物使用人补偿，但证明自己不是侵权人的除外。 -/
def buildingUserCompensationRequired
    (damageFromObject unknownAfterInvestigation possibleUser provesNonInvolvement : Bool) : Bool :=
  damageFromObject && unknownAfterInvestigation && possibleUser && !provesNonInvolvement

theorem proofOfNonInvolvementExcludesCompensation
    (damageFromObject unknownAfterInvestigation possibleUser provesNonInvolvement : Bool)
    (proof : provesNonInvolvement = true) :
    buildingUserCompensationRequired damageFromObject unknownAfterInvestigation possibleUser
      provesNonInvolvement = false := by
  simp [buildingUserCompensationRequired, proof]

example : buildingUserCompensationRequired true true true false = true := by decide
example : buildingUserCompensationRequired true true true true = false := by decide
```

</details>

### [九江市固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309)

索引公布日 2025-12-10。

> 第二十五条　本条例自2026年5月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [九江市历史建筑保护条例](原文/九江市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L12) · [13](九江市历史建筑保护条例.lean#L16) · [第 14 条 · 并列义务](条文补录401.lean#L15) · [第 15 条 · 符合要求核对](条文补录3801.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 及时办理](条文补录1201.lean#L13) · [第 18 条 · 数量上限](条文补录101.lean#L13) · [第 19 条 · 分句条件义务](条文补录601.lean#L14) · [第 20 条 · 及时办理](条文补录1201.lean#L26) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 23 条 · 层级履行核对](条文补录4701.lean#L13) · [第 24 条 · 禁止行为](条文补录001.lean#L14) · [第 25 条 · 并列两项任务](条文补录1101.lean#L26) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 27 条 · 罚款区间](条文补录001.lean#L33) · [第 28 条 · 罚款区间](条文补录001.lean#L46) · [第 30 条 · 施行日](条文补录14202.lean#L14) |
| [九江市城市市容管理条例](原文/九江市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5) | 66 | [第 2 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 职责分工事项](条文补录801.lean#L26) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 标准规范核对](条文补录1401.lean#L52) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 14 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 协调关系核对](条文补录2701.lean#L51) · [第 18 条 · 义务](行为规范001.lean#L49) · [19](九江市城市市容管理条例.lean#L11) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 会同办理](条文补录1201.lean#L91) · [27](九江市城市市容管理条例.lean#L28) · [第 28 条 · 及时办理](条文补录1201.lean#L104) · [第 29 条 · 禁止行为](条文补录001.lean#L187) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 31 条 · 主语或事项与履行记录](条文补录15001.lean#L12) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 34 条 · 禁止行为](条文补录001.lean#L207) · [第 35 条 · 数量下限](条文补录101.lean#L25) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 37 条 · 并列行为核对](条文补录2301.lean#L54) · [第 38 条 · 及时办理](条文补录1201.lean#L117) · [第 39 条 · 协调关系核对](条文补录2701.lean#L64) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 42 条 · 禁止行为](条文补录001.lean#L224) · [第 43 条 · 普遍禁止](条文补录701.lean#L53) · [第 45 条 · 条件许可行为](条文补录901.lean#L51) · [第 46 条 · 罚款区间](条文补录001.lean#L243) · [第 47 条 · 限期指令核对](条文补录2601.lean#L12) · [第 48 条 · 处罚条件及认定核对](条文补录14201.lean#L11) · [第 49 条 · 罚款区间](数值规则.lean#L50) · [第 50 条 · 罚款区间](条文补录001.lean#L257) · [第 51 条 · 责令事项核对](条文补录2601.lean#L26) · [第 52 条 · 罚款区间](条文补录001.lean#L272) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 54 条 · 罚款区间](条文补录001.lean#L285) · [第 55 条 · 罚款区间](条文补录001.lean#L298) · [第 56 条 · 罚款区间](条文补录001.lean#L311) · [第 57 条 · 罚款区间](条文补录001.lean#L326) · [第 58 条 · 罚款区间](条文补录001.lean#L344) · [第 59 条 · 罚款区间](条文补录001.lean#L358) · [第 60 条 · 罚款区间](条文补录001.lean#L372) · [第 61 条 · 罚款区间](条文补录001.lean#L387) · [第 62 条 · 罚款区间](条文补录001.lean#L400) · [第 63 条 · 罚款区间](条文补录001.lean#L414) · [第 64 条 · 罚款区间](条文补录001.lean#L429) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 66 条 · 施行日](条文补录001.lean#L446) |
| [九江市城市道路通行管理条例](原文/九江市城市道路通行管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 及时办理](条文补录1201.lean#L182) · [第 6 条 · 单项政策用词核对](条文补录14803.lean#L10) · [第 7 条 · 正向行为及其限定核对](条文补录14804.lean#L28) · [8](九江市城市道路通行管理条例.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 任一情形](条文补录001.lean#L543) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 13 条 · 层级履行核对](条文补录4701.lean#L43) · [15](九江市城市道路通行管理条例.lean#L31) · [第 16 条 · 并列两项任务](条文补录1101.lean#L78) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 数量上限](条文补录101.lean#L49) · [第 19 条 · 义务](行为规范001.lean#L90) · [第 21 条 · 分项义务](条文补录301.lean#L75) · [第 23 条 · 本法规术语与完整定义的双向比对](条文补录14203.lean#L12) · [第 24 条 · 两处明示条件及对应事项核对](条文补录14801.lean#L12) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 27 条 · 并列义务](条文补录401.lean#L171) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 31 条 · 适用语境与禁止行为](条文补录14806.lean#L11) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L94) · [第 34 条 · 标准规范核对](条文补录1401.lean#L78) · [第 35 条 · 同一记录可选事项核对](条文补录6701.lean#L91) · [第 39 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L130) · [41](九江市城市道路通行管理条例.lean#L54) · [第 42 条 · 罚款上限](条文补录101.lean#L66) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 49 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 50 条 · 义务](行为规范001.lean#L98) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 52 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 53 条 · 施行日](条文补录14202.lean#L28) |
| [九江市文明行为促进条例](原文/九江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L96) · [第 3 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 13 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 14 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 15 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 19 条 · 期限余量](数值规则.lean#L89) · [第 20 条 · 义务](行为规范001.lean#L105) · [第 22 条 · 分项义务](条文补录301.lean#L112) · [第 23 条 · 分项义务](条文补录301.lean#L134) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 25 条 · 并列两项任务](条文补录1101.lean#L91) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L90) · [28](九江市文明行为促进条例.lean#L11) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 30 条 · 适用语境与履行义务](条文补录14205.lean#L11) · [第 32 条 · 层级履行核对](条文补录4701.lean#L58) · [第 33 条 · 加强工作](条文补录1701.lean#L12) · [第 34 条 · 罚款区间](条文补录001.lean#L561) · [第 35 条 · 罚款区间](条文补录001.lean#L574) · [第 37 条 · 罚款区间](条文补录001.lean#L587) · [第 38 条 · 罚款区间](条文补录001.lean#L600) · [39](九江市文明行为促进条例.lean#L29) · [第 40 条 · 倍数罚款](条文补录101.lean#L78) · [第 41 条 · 罚款区间](条文补录001.lean#L613) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 44 条 · 罚款区间](条文补录001.lean#L628) · [第 45 条 · 罚款上限](条文补录101.lean#L93) · [第 46 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L101) · [第 47 条 · 罚款区间](条文补录001.lean#L641) · [第 48 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L119) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 50 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 51 条 · 施行日](条文补录001.lean#L658) |
| [九江市固体废物污染环境防治条例](原文/九江市固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b588bf2e31309) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 5 条 · 分句条件义务](条文补录601.lean#L27) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 及时办理](条文补录1201.lean#L39) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 15 条 · 并列义务](条文补录401.lean#L54) · [第 16 条 · 分句条件义务](条文补录601.lean#L40) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L20) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 20 条 · 及时办理](条文补录1201.lean#L78) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L11) · [25](施行日期.lean#L1) |
| [九江市城区烟花爆竹燃放管理条例](原文/九江市城区烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906) | 18 | [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 11 条 · 主体权利行使](条文补录901.lean#L12) · [第 12 条 · 罚款区间](条文补录001.lean#L61) · [第 14 条 · 罚款区间](数值规则.lean#L11) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [九江市城市养犬管理条例](原文/九江市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae) | 21 | [第 4 条 · 主体许可行为](条文补录901.lean#L25) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 日数余量](条文补录001.lean#L74) · [第 9 条 · 任一情形](条文补录001.lean#L106) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 13 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 14 条 · 分项义务](条文补录301.lean#L51) · [第 15 条 · 主体许可行为](条文补录901.lean#L38) · [第 18 条 · 罚款区间](条文补录001.lean#L122) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 21 条 · 施行日](条文补录001.lean#L135) |
| [九江市城市居住区配套设施管理条例](原文/九江市城市居住区配套设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 规划方案核对](条文补录1401.lean#L13) · [第 4 条 · 并列三项任务](条文补录1101.lean#L65) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 标准规范核对](条文补录1401.lean#L26) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 结合情形核对](条文补录2701.lean#L25) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 并列义务](条文补录401.lean#L80) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 规定要求核对](条文补录1401.lean#L39) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 条件禁止](条文补录401.lean#L93) · [第 19 条 · 义务](行为规范001.lean#L38) · [第 20 条 · 阶段义务](条文补录501.lean#L28) · [第 21 条 · 阶段义务](条文补录501.lean#L41) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 可选办理方式](条文补录3101.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L42) · [第 25 条 · 条件义务](条文补录401.lean#L106) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 罚款区间](数值规则.lean#L37) · [第 29 条 · 罚款区间](条文补录001.lean#L148) · [第 30 条 · 罚款区间](条文补录001.lean#L161) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 33 条 · 施行日](条文补录001.lean#L174) |
| [九江市城市湖泊保护条例](原文/九江市城市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 制定编制主体](条文补录2201.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 7 条 · 并列义务](条文补录401.lean#L132) · [第 8 条 · 义务](行为规范001.lean#L56) · [第 9 条 · 条件义务](条文补录401.lean#L145) · [第 10 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 11 条 · 直接禁止行为](条文补录14805.lean#L13) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 13 条 · 规划方案核对](条文补录1401.lean#L65) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 及时办理](条文补录1201.lean#L130) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 23 条 · 及时办理](条文补录1201.lean#L143) · [第 24 条 · 正向行为及其限定核对](条文补录14804.lean#L12) · [第 25 条 · 罚款上限](条文补录101.lean#L37) · [第 26 条 · 罚款区间](条文补录001.lean#L459) · [第 27 条 · 罚款区间](数值规则.lean#L63) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 30 条 · 处理依据转引核对](条文补录14802.lean#L11) · [第 31 条 · 施行日](条文补录14401.lean#L14) |
| [九江市城市绿化管理条例](原文/九江市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L63) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 8 条 · 义务](行为规范001.lean#L67) · [第 9 条 · 义务](行为规范001.lean#L71) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 11 条 · 分句条件义务](条文补录601.lean#L79) · [第 12 条 · 义务](行为规范001.lean#L75) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 禁止](行为规范001.lean#L79) · [第 19 条 · 禁止](行为规范001.lean#L83) · [第 20 条 · 办理管理主体](条文补录2201.lean#L25) · [第 21 条 · 会同办理](条文补录1201.lean#L169) · [第 22 条 · 禁止行为](条文补录001.lean#L474) · [第 23 条 · 罚款区间](条文补录001.lean#L491) · [第 24 条 · 罚款区间](条文补录001.lean#L504) · [第 25 条 · 罚款区间](条文补录001.lean#L517) · [第 26 条 · 罚款区间](数值规则.lean#L76) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 28 条 · 施行日](条文补录001.lean#L530) |
| [九江市水利工程管理条例](原文/九江市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列义务](条文补录401.lean#L184) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 8 条 · 制定文件](条文补录1601.lean#L116) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 14 条 · 条件义务](条文补录401.lean#L197) · [第 15 条 · 组织活动](条文补录1701.lean#L25) · [第 16 条 · 阶段义务](条文补录501.lean#L93) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 18 条 · 阶段义务](条文补录501.lean#L106) · [第 19 条 · 条件义务](条文补录401.lean#L210) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 21 条 · 主体权利行使](条文补录901.lean#L64) · [第 22 条 · 清单许可适用](条文补录2001.lean#L13) · [第 24 条 · 罚款区间](数值规则.lean#L102) · [第 25 条 · 罚款区间](条文补录001.lean#L671) · [第 26 条 · 同版引款前件](条文补录10201.lean#L12) · [第 27 条 · 罚款区间](条文补录001.lean#L685) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 法律法规转致](条文补录1001.lean#L91) · [第 30 条 · 施行日](条文补录001.lean#L700) |
| [九江市物业管理条例](原文/九江市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 村居委员会职责](条文补录701.lean#L118) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L112) · [第 8 条 · 条件禁止](条文补录401.lean#L223) · [第 9 条 · 义务](行为规范001.lean#L116) · [第 10 条 · 日数余量](条文补录001.lean#L713) · [第 11 条 · 义务](行为规范001.lean#L120) · [第 12 条 · 报告报送要求](条文补录2401.lean#L11) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 分项义务](条文补录301.lean#L153) · [第 18 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 19 条 · 条件义务](条文补录401.lean#L236) · [第 20 条 · 分项禁止](条文补录301.lean#L180) · [第 21 条 · 日数余量](条文补录001.lean#L729) · [第 22 条 · 数量下限](条文补录101.lean#L105) · [第 23 条 · 日数余量](条文补录001.lean#L743) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 期限余量](数值规则.lean#L115) · [第 27 条 · 清单义务适用](条文补录2001.lean#L27) · [第 28 条 · 禁止行为](条文补录001.lean#L757) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 30 条 · 分句条件义务](条文补录601.lean#L118) · [第 31 条 · 提前量](条文补录101.lean#L117) · [第 32 条 · 日数余量](条文补录001.lean#L781) · [第 33 条 · 数量下限](条文补录101.lean#L130) · [第 34 条 · 分项禁止](条文补录301.lean#L204) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 36 条 · 数量上限](条文补录101.lean#L150) · [第 37 条 · 义务](行为规范001.lean#L124) · [第 38 条 · 并列行为核对](条文补录2301.lean#L68) · [第 39 条 · 分项义务](条文补录301.lean#L230) · [第 40 条 · 分项义务](条文补录301.lean#L253) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 42 条 · 数量上限](条文补录101.lean#L163) · [第 43 条 · 并列两项任务](条文补录1101.lean#L104) · [第 44 条 · 义务](行为规范001.lean#L128) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 46 条 · 罚款区间](条文补录001.lean#L801) · [第 47 条 · 罚款区间](条文补录001.lean#L817) · [第 48 条 · 罚款区间](条文补录001.lean#L833) · [第 49 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 50 条 · 罚款区间](条文补录001.lean#L846) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 53 条 · 施行日](条文补录14202.lean#L42) |
| [九江市立法条例](原文/九江市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc) | 59 | [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L97) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 主体许可行为](条文补录901.lean#L77) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L103) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 13 条 · 征求职责核对](条文补录2801.lean#L26) · [第 15 条 · 报告报送要求](条文补录2401.lean#L37) · [第 16 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L249) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L39) · [第 22 条 · 可选行为记录](条文补录9901.lean#L31) · [第 23 条 · 并列行为核对](条文补录2301.lean#L82) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 过半数](条文补录101.lean#L175) · [第 26 条 · 条件许可行为](条文补录901.lean#L90) · [第 27 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 31 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 34 条 · 可选办理方式](条文补录3101.lean#L40) · [第 35 条 · 阶段义务](条文补录501.lean#L119) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 37 条 · 条件义务](条文补录401.lean#L262) · [第 38 条 · 暂缓表决记录](条文补录9901.lean#L50) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 40 条 · 数量下限](条文补录101.lean#L188) · [第 41 条 · 任一情形](条文补录001.lean#L862) · [第 42 条 · 过半数](条文补录101.lean#L199) · [第 43 条 · 期限余量](数值规则.lean#L130) · [第 44 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 45 条 · 阶段义务](条文补录501.lean#L132) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 47 条 · 择一事由和适用性核对](条文补录7901.lean#L31) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 49 条 · 决定审批主体](条文补录2201.lean#L38) · [第 50 条 · 过半数](条文补录101.lean#L215) · [第 51 条 · 义务](行为规范001.lean#L135) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 55 条 · 条件义务](条文补录401.lean#L275) · [第 56 条 · 主体许可行为](条文补录901.lean#L103) · [第 57 条 · 义务](行为规范001.lean#L139) · [第 58 条 · 转引依据与办理记录](条文补录13501.lean#L10) |
