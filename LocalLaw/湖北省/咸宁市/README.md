# 咸宁市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 550 / 550 个可计条号，其中 537 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [咸宁市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081)

按索引 2024-12-17 公布版本，2024-12-17 施行。

> 第四十条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](咸宁市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [咸宁市农村生活垃圾治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三条　农村生活垃圾治理遵循政府主导、市场运作、公众参与、因地制宜、源头治理、科学管理的原则，实现农村生活垃圾的减量化、资源化、无害化。

[第 3 条 · 治理目标 · 查看 Lean 形式化](咸宁市农村生活垃圾治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理目标。农村生活垃圾治理以减量化、资源化和无害化为目标。 -/
def aimsAchieved (reduction recovery harmlessTreatment : Bool) : Bool := reduction && recovery && harmlessTreatment
theorem all_goals_require_harmless_treatment : aimsAchieved true true false = false := by decide
example : aimsAchieved true true true = true := by decide
example : aimsAchieved false true true = false := by decide
```

</details>

### [咸宁市古民居保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e)

索引公布日 2016-12-28。

> 第八条　古民居所在地村（居）民委员会负责以下工作：
> （一）做好古民居保护的宣传和巡查工作；
> （二）制定村规民约，指导、督促村（居）民按照古民居保护要求，合理使用古民居；
> （三）对损毁严重的古民居进行登记，收集、保护已经坍塌、散落的古民居构件，并及时向乡镇人民政府、街道办事处报告；
> （四）根据当地古民居消防工作的需要，建立志愿消防队，开展古民居的火灾预防、扑救等工作；
> （五）劝阻、制止违反古民居保护规定和要求的行为。

[第 8 条 · 严重损毁的登记报告 · 查看 Lean 形式化](咸宁市古民居保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重损毁的登记报告。古民居严重损毁时，所在地村居委会应登记并及时向乡镇政府或街道办事处报告。 -/
def registrationAndReportingMet (severelyDamaged registered promptlyReported : Bool) : Bool := !severelyDamaged || (registered && promptlyReported)
theorem registration_alone_is_insufficient : registrationAndReportingMet true true false = false := by decide
example : registrationAndReportingMet true true true = true := by decide
example : registrationAndReportingMet true false true = false := by decide
```

</details>

> 第二十条　古民居由所有权人或者使用权人负责维护和修缮；所有权不明的古民居由古民居所在地村（居）民委员会负责管理和维护。

[第 20 条 · 所有权不明时的责任主体 · 查看 Lean 形式化](咸宁市古民居保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所有权不明时的责任主体。所有权不明的古民居由所在地村居委会负责管理和维护。 -/
def committeeResponsible (localCommittee ownershipUnclear : Bool) : Bool := localCommittee && ownershipUnclear
theorem local_committee_handles_unknown_ownership : committeeResponsible true true = true := by decide
example : committeeResponsible true true = true := by decide
example : committeeResponsible false true = false := by decide
```

</details>

> 第三十四条　古民居的保护资金遵循所有权人或者使用权人承担、政府补助和社会资助的原则。

[第 34 条 · 保护资金筹措原则 · 查看 Lean 形式化](咸宁市古民居保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护资金筹措原则。保护资金遵循权利人承担、政府补助和社会资助的原则。 -/
inductive Funding34 where
  | rightsHolder | governmentSubsidy | socialSupport | other
def listedFunding : Funding34 → Bool
  | .rightsHolder | .governmentSubsidy | .socialSupport => true
  | .other => false
theorem government_subsidy_is_listed : listedFunding .governmentSubsidy = true := by decide
example : listedFunding .socialSupport = true := by decide
example : listedFunding .other = false := by decide
```

</details>

> 第三十九条　单位和个人通过公益性社会团体、国家机关对古民居的保护进行捐赠的，依法享受税收方面的优惠。

[第 39 条 · 捐赠适用条件 · 查看 Lean 形式化](咸宁市古民居保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐赠适用条件。单位和个人通过公益性社会团体或国家机关捐赠用于古民居保护的，依法享受税收优惠。 -/
def coveredDonation (forProtection viaPublicInterestGroup viaStateOrgan : Bool) : Bool := forProtection && (viaPublicInterestGroup || viaStateOrgan)
theorem state_organ_is_eligible_channel : coveredDonation true false true = true := by decide
example : coveredDonation true true false = true := by decide
example : coveredDonation true false false = false := by decide
```

</details>

> 第四十一条　违反本条例规定，未经批准在古民居核心保护范围和建设控制地带内进行建设活动的，由乡镇人民政府、县（市、区）城市管理或者城乡规划部门依据职权责令停止违法行为、限期恢复原状；情节严重的，依法予以处罚。

[第 41 条 · 责令停止和恢复原状 · 查看 Lean 形式化](咸宁市古民居保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令停止和恢复原状。在核心保护范围或建设控制地带未经批准开展建设活动的，有关机关按职权责令停止并限期恢复原状。 -/
def triggersRestorationOrder (core control constructing approved : Bool) : Bool := (core || control) && constructing && !approved
theorem control_zone_construction_triggers_order : triggersRestorationOrder false true true false = true := by decide
example : triggersRestorationOrder true false true false = true := by decide
example : triggersRestorationOrder true false true true = false := by decide
```

</details>

> 第五十三条　本条例自2017年6月1日起施行。

[第 53 条 · 何时开始施行 · 查看 Lean 形式化](咸宁市古民居保护条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按年月日编码比较，施行起点为2017年6月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencedOn (yyyymmdd : Nat) : Bool := decide (20170601 ≤ yyyymmdd)
theorem commencement_includes_first_day : commencedOn 20170601 = true := by decide
example : commencedOn 20170602 = true := by decide
example : commencedOn 20170531 = false := by decide
```

</details>

### [咸宁市地热资源保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819)

索引公布日 2016-12-28。

> 第四条　地热资源属于国家所有，不因其所依附的土地所有权或者使用权的不同而改变，任何单位和个人不得侵占和破坏。

[第 4 条 · 资源归属 · 查看 Lean 形式化](咸宁市地热资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资源归属。地热资源属于国家，资源所依附土地的所有权或使用权不改变其归属。 -/
inductive Holder4 where
  | state | other
  deriving DecidableEq
def geothermalOwner (_landOwner _landUser : Holder4) : Holder4 := .state
theorem land_rights_do_not_change_resource_ownership (owner user : Holder4) : geothermalOwner owner user = .state := rfl
example : geothermalOwner .other .state = .state := by decide
example : geothermalOwner .state .other ≠ .other := by decide
```

</details>

### [咸宁市城区山体保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed)

索引公布日 2018-12-28，施行日 2019-07-01。

> 第二十六条　对破损山体按照“谁管理谁负责、谁建设谁修复、谁破坏谁治理”的原则进行修复治理。

[第 26 条 · 破损山体修复治理的责任归属 · 查看 Lean 形式化](咸宁市城区山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破损山体修复治理的责任归属。按管理、建设、破坏行为分别确定负责、修复和治理职责。 -/
inductive MountainDuty where
  | manageDamage
  | restore
  | remediate
  deriving DecidableEq

def mountainDuties (damaged manager builder damager : Bool) : List MountainDuty :=
  (if damaged && manager then [.manageDamage] else []) ++
  (if damaged && builder then [.restore] else []) ++
  (if damaged && damager then [.remediate] else [])

theorem builder_and_damager_owes_restoration_and_remediation (manager : Bool) :
    MountainDuty.restore ∈ mountainDuties true manager true true ∧
    MountainDuty.remediate ∈ mountainDuties true manager true true := by
  cases manager <;> decide

example : mountainDuties true true false false = [.manageDamage] := rfl
example : mountainDuties true false false false = [] := rfl
example : mountainDuties false true true true = [] := rfl
```

</details>

### [咸宁市城市管理条例](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f)

索引公布日 2022-04-26，施行日 2022-10-01。

> 第十条　市、县（市、区）人民政府应当根据国土空间规划，组织编制公共交通、环境卫生、户外广告、景观亮化、地下管廊、城市停车等专项规划，经依法批准后公布实施，法律、法规规定不得公开的除外。
> 经批准的专项规划不得擅自变更，确需变更的，应当按照原审批程序进行。

[第 10 条 · 已批准专项规划的公布实施和变更 · 查看 Lean 形式化](咸宁市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准专项规划的公布实施和变更。经依法批准后公布实施，法定不公开情形例外。确需变更时须按原审批程序进行。 -/
def publicationRequired (approved confidentialityRequired : Bool) : Bool :=
  approved && !confidentialityRequired

def revisionAllowed (approved revisionNecessary originalProcedureFollowed : Bool) : Bool :=
  approved && revisionNecessary && originalProcedureFollowed

theorem approved_plan_revision_requires_original_procedure (necessary : Bool) :
    revisionAllowed true necessary false = false := by
  cases necessary <;> rfl

example : publicationRequired true false = true := rfl
example : publicationRequired true true = false := rfl
example : revisionAllowed true true true = true := rfl
example : revisionAllowed true true false = false := rfl
```

</details>

### [咸宁市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5)

索引公布日 2022-04-26，施行日 2022-10-01。

> 第十三条　公民应当遵守下列乡村行为规范：
> （一）维护村容村貌，保持房前屋后环境整洁；
> （二）圈养家畜家禽，保持卫生清洁，不影响周边生活环境；
> （三）不占用道路打场晒粮；
> （四）妥善处理农用薄膜、化肥和农药包装废弃物等农业固体废物，防止污染环境；
> （五）保护古民居、古桥、古树名木等人文和自然资源；
> （六）其他乡村行为规范。

[第 13 条 · 第三项 · 查看 Lean 形式化](咸宁市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。不得占用道路打场晒粮 -/
def ViolatesRoadUse (occupiesRoad handlesGrain : Bool) : Bool :=
  occupiesRoad && handlesGrain

theorem roadGrainUseViolation : ViolatesRoadUse true true = true := rfl

example : ViolatesRoadUse true true = true := by decide
example : ViolatesRoadUse false true = false := by decide
```

</details>

> 第二十一条　商品经营者和服务提供者应当依法经营、诚实守信、公平竞争、文明服务，不占道经营、出店经营和违反规定摆摊设点，不销售假冒伪劣、侵权商品，不擅自向他人拨打商业电话、发送商业信息。

[第 21 条 · 占道经营、出店经营和摆摊设点 · 查看 Lean 形式化](咸宁市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占道经营、出店经营和摆摊设点。存在任一禁止的经营情形即违反该部分规定 -/
def ViolatesTradingLocationRule
    (occupiesRoad tradesOutsideShop unauthorizedStall : Bool) : Bool :=
  occupiesRoad || tradesOutsideShop || unauthorizedStall

theorem unauthorizedStallViolates :
    ViolatesTradingLocationRule false false true = true := rfl

example : ViolatesTradingLocationRule false true false = true := by decide
example : ViolatesTradingLocationRule false false false = false := by decide
```

</details>

> 第二十六条　鼓励公民无偿献血和自愿捐献人体细胞、组织、器官、遗体，尊重捐献者的捐献意愿、捐献行为和人格尊严，捐献者及其配偶等近亲属依法享受优待或者礼遇。

[第 26 条 · 节选建模：捐献者的意愿、行为及人格尊严，以及捐献者和近亲属的法定待遇 · 查看 Lean 形式化](咸宁市文明行为促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选建模：捐献者的意愿、行为及人格尊严，以及捐献者和近亲属的法定待遇。对捐献者的尊重同时涵盖捐献意愿、捐献行为及人格尊严。捐献者及配偶等近亲属依适用法律享受优待或者礼遇，具体待遇及其条件由适用法律确定。 -/
def article26RespectsDonor (respectsWishes respectsAction respectsDignity : Bool) : Bool :=
  respectsWishes && respectsAction && respectsDignity

def article26EnjoysBenefit (isDonor isCloseRelative statutoryPreference statutoryCourtesy : Bool) : Bool :=
  (isDonor || isCloseRelative) && (statutoryPreference || statutoryCourtesy)

theorem article26RespectRequiresAllThree (wishes action dignity : Bool) :
    article26RespectsDonor wishes action dignity = true ↔
      wishes = true ∧ action = true ∧ dignity = true := by
  cases wishes <;> cases action <;> cases dignity <;> decide

theorem article26BenefitRequiresCoveredPerson
    (isDonor isCloseRelative statutoryPreference statutoryCourtesy : Bool) :
    article26EnjoysBenefit isDonor isCloseRelative statutoryPreference statutoryCourtesy = true ↔
      (isDonor = true ∨ isCloseRelative = true) ∧
      (statutoryPreference = true ∨ statutoryCourtesy = true) := by
  cases isDonor <;> cases isCloseRelative <;>
    cases statutoryPreference <;> cases statutoryCourtesy <;> decide

example : article26RespectsDonor true true true = true := by decide
example : article26RespectsDonor true true false = false := by decide
example : article26EnjoysBenefit true false true false = true := by decide
example : article26EnjoysBenefit false true false true = true := by decide
example : article26EnjoysBenefit false false true true = false := by decide
example : article26EnjoysBenefit true true false false = false := by decide
```

</details>

> 第四十三条　单位和个人有权劝阻、制止、投诉、举报不文明行为，对文明行为促进工作提出意见和建议。
> 市、县（市、区）人民政府应当建立健全文明行为促进工作投诉、举报制度。有关单位接到投诉、举报应当及时处理，反馈处理情况，并为投诉人、举报人保密。

[第 43 条 · 第二款有关单位收到投诉、举报后的义务 · 查看 Lean 形式化](咸宁市文明行为促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款有关单位收到投诉、举报后的义务。收到投诉或举报后须及时处理、反馈处理情况并保密 -/
def MeetsIntakeDuties
    (complaint report handledPromptly feedback confidential : Bool) : Bool :=
  !(complaint || report) || (handledPromptly && feedback && confidential)

theorem reportWithoutConfidentialityFails :
    MeetsIntakeDuties false true true true false = false := rfl

example : MeetsIntakeDuties true false true true true = true := by decide
example : MeetsIntakeDuties true false true false true = false := by decide
```

</details>

### [咸宁市既有住宅加装电梯条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab)

索引公布日 2025-12-10，施行日 2026-03-01。

> 第二十二条　实施主体对既有住宅加装的电梯享有共有和共同管理的权利，依法共同承担相应义务。
> 既有住宅房屋所有权发生变更的，受让人自不动产变更登记之日起，继受相关加装电梯的权利和义务。

[第 22 条 · 既有住宅受让人继受电梯权利义务的起点 · 查看 Lean 形式化](咸宁市既有住宅加装电梯条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有住宅受让人继受电梯权利义务的起点。房屋所有权发生变更时，受让人自不动产变更登记之日起同时继受相关电梯权利和义务。 -/
def elevatorSuccession (registrationDay : Option Nat) (currentDay : Nat) : Bool :=
  match registrationDay with
  | none => false
  | some day => decide (day ≤ currentDay)

theorem elevator_rights_and_duties_pass_at_registration (day : Nat) :
    elevatorSuccession (some day) day = true := by
  simp [elevatorSuccession]

example : elevatorSuccession (some 12) 12 = true := rfl
example : elevatorSuccession (some 12) 11 = false := rfl
example : elevatorSuccession none 12 = false := rfl
```

</details>

> 第三十一条　本条例自2026年3月1日起施行。

[第 31 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [咸宁市禁止燃放烟花爆竹条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f0d88727b)

索引公布日 2017-11-01，施行日 2018-01-01。

> 第一条　为了保障公共安全和人身、财产安全，保护生态环境，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例兼顾公共、人身、财产安全和生态环境。 -/
def listedPurpose (n : Nat) : Bool := n < 4
theorem purposes_include_environment : listedPurpose 3 = true := by decide
example : listedPurpose 0 = true := by decide
example : listedPurpose 4 = false := by decide
```

</details>

> 第二条　本条例所称烟花爆竹，是指能产生烟、光、声的各种烟花、鞭炮及礼花弹等具有易燃易爆危险的物品。

[第 2 条 · 法定定义 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定定义。以产生烟、光、声且具有易燃易爆危险作为所列物品的特征。 -/
def listedCharacteristics (smoke light sound hazard : Bool) : Bool := smoke && light && sound && hazard
theorem definition_requires_hazard : listedCharacteristics true true true false = false := by decide
example : listedCharacteristics true true true true = true := by decide
example : listedCharacteristics true false true true = false := by decide
```

</details>

> 第三条　本市下列区域禁止燃放烟花爆竹：
> （一）咸安区泉都大道、太乙大道、嫦娥大道、巨宁大道、107国道和常横线围合的区域，以及区人民政府确定并公告的其他区域；
> （二）嘉鱼县、赤壁市、通城县、崇阳县、通山县人民政府在各自行政区域内确定并公告的区域。
> 在禁止燃放烟花爆竹的区域，县（市、区）人民政府应当统一设置警示标识。

[第 3 条 · 禁放区域的认定与警示 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域的认定与警示。法定围合区及主管县级政府依法确定并公告的区域属于禁放区，应统一设警示标识。 -/
def requiresWarningSign (withinStatutoryBoundary determinedByCompetentGovernment announced : Bool) : Bool := withinStatutoryBoundary || (determinedByCompetentGovernment && announced)
theorem designation_requires_notice : requiresWarningSign false true false = false := by decide
example : requiresWarningSign false true true = true := by decide
example : requiresWarningSign false false true = false := by decide
```

</details>

> 第四条　任何单位或者个人不得在禁止燃放烟花爆竹的区域生产、经营、储存烟花爆竹。

[第 4 条 · 区域内的行为禁止 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域内的行为禁止。禁放区内禁止单位和个人从事生产、经营或储存。 -/
def prohibitedActivity (inZone production sale storage : Bool) : Bool := inZone && (production || sale || storage)
theorem storage_in_zone_prohibited : prohibitedActivity true false false true = true := by decide
example : prohibitedActivity true true false false = true := by decide
example : prohibitedActivity false true true true = false := by decide
```

</details>

> 第五条　本条例由市人民政府组织实施。
> 县（市、区）人民政府、咸宁高新技术产业开发区管理委员会负责管辖区域的禁止燃放烟花爆竹工作。
> 公安部门是禁止燃放烟花爆竹工作的主管部门。安全生产监督管理、工商行政管理、质量技术监督、环境保护、城市管理、民政等部门和供销合作社按照各自职责，做好禁止燃放烟花爆竹的相关工作。

[第 5 条 · 实施和主管职责 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施和主管职责。市人民政府组织实施，公安部门主管禁放工作。 -/
inductive Authority5 where
  | city | police | other
def organizes : Authority5 → Bool
  | .city => true
  | _ => false
def supervises : Authority5 → Bool
  | .police => true
  | _ => false
theorem city_organizes_police_supervises : organizes .city = true ∧ supervises .police = true := by decide
example : supervises .police = true := by decide
example : organizes .police = false := by decide
```

</details>

> 第六条　镇（乡）人民政府、街道办事处负责管理所辖区域的禁止燃放烟花爆竹工作。
> 居（村）民委员会、物业服务企业做好禁止燃放烟花爆竹的宣传、巡查、告知、劝阻等工作。

[第 6 条 · 基层属地管理 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层属地管理。镇乡政府和街道办事处负责管理所辖区域的禁放工作。 -/
inductive Authority6 where
  | township | street | committee
def managesLocally (within : Bool) : Authority6 → Bool
  | .township | .street => within
  | .committee => false
theorem street_management_is_territorial : managesLocally false .street = false := by decide
example : managesLocally true .township = true := by decide
example : managesLocally true .committee = false := by decide
```

</details>

> 第七条　国家机关、社会团体、企业事业单位及其他组织，负责本单位禁止燃放烟花爆竹的宣传教育和管理工作。
> 烟花爆竹相关行业协会应当加强行业自律，配合政府及相关部门做好禁止燃放烟花爆竹工作。
> 学校应当将禁止燃放烟花爆竹的规定纳入宣传教育的内容。
> 广播、电视、报刊、网络等媒体应当开展禁止燃放烟花爆竹的公益宣传。
> 未成年人的监护人对未成年人遵守本条例负有管理和教育责任。

[第 7 条 · 学校宣传教育 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校宣传教育。学校应当将禁放规定纳入宣传教育内容。 -/
def schoolEducationOmission (isSchool includesRules : Bool) : Bool := isSchool && !includesRules
theorem school_must_include_rules : schoolEducationOmission true false = true := by decide
example : schoolEducationOmission true false = true := by decide
example : schoolEducationOmission true true = false := by decide
```

</details>

> 第八条　禁止燃放烟花爆竹工作纳入社会治安综合治理目标管理。

[第 8 条 · 目标管理 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目标管理。禁放工作纳入社会治安综合治理目标管理。 -/
inductive Matter8 where
  | fireworksBan | unrelated
def includedByArt8 : Matter8 → Bool
  | .fireworksBan => true
  | .unrelated => false
theorem ban_in_management_targets : includedByArt8 .fireworksBan = true := by decide
example : includedByArt8 .fireworksBan = true := by decide
example : includedByArt8 .unrelated = false := by decide
```

</details>

> 第十条　在禁止燃放烟花爆竹的区域，从事婚庆、宴席、殡仪等服务的经营者应当告知服务对象禁止燃放烟花爆竹的规定，不得为其提供燃放烟花爆竹的服务，对其燃放烟花爆竹的行为应当予以劝阻，劝阻无效的，应当及时向公安部门报告。

[第 10 条 · 经营者报告程序 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者报告程序。禁放区域内的相关服务经营者劝阻燃放无效后，应及时向公安部门报告。 -/
def mustReportToPolice (inZone coveredOperator failedDissuasion : Bool) : Bool := inZone && coveredOperator && failedDissuasion
theorem report_requires_failed_dissuasion : mustReportToPolice true true false = false := by decide
example : mustReportToPolice true true true = true := by decide
example : mustReportToPolice false true true = false := by decide
```

</details>

> 第十三条　在禁止燃放烟花爆竹的区域，生产、经营、储存烟花爆竹的，由安全生产监督管理、公安等部门依法处理。

[第 13 条 · 行政处理触发条件 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处理触发条件。在禁放区域内有生产、经营或储存行为的，由有关部门依法处理。 -/
def triggersDepartmentHandling (inZone production business storage : Bool) : Bool := inZone && (production || business || storage)
theorem storage_triggers_handling : triggersDepartmentHandling true false false true = true := by decide
example : triggersDepartmentHandling true false true false = true := by decide
example : triggersDepartmentHandling true false false false = false := by decide
```

</details>

> 第十四条　负有禁止燃放烟花爆竹管理职责的单位及其工作人员，有下列行为之一的，由其主管单位或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任:
> （一）不履行禁止燃放烟花爆竹管理职责的；
> （二）对举报不受理、不及时调查处理的；
> （三）违法实施行政处罚的；
> （四）其他滥用职权、玩忽职守、徇私舞弊的。

[第 14 条 · 责令改正 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正。负有管理职责的主体存在条列违法失职行为时，由主管单位或监察机关责令改正。 -/
def correctionRequired (hasDuty nonperformance reportMismanagement unlawfulPenalty misconduct : Bool) : Bool := hasDuty && (nonperformance || reportMismanagement || unlawfulPenalty || misconduct)
theorem management_failure_triggers_correction : correctionRequired true true false false false = true := by decide
example : correctionRequired true false true false false = true := by decide
example : correctionRequired false true false false false = false := by decide
```

</details>

> 第十六条　在禁止燃放烟花爆竹的区域，使用电子鞭炮、电子礼炮的，参照本条例执行。

[第 16 条 · 区域内参照执行 · 查看 Lean 形式化](咸宁市禁止燃放烟花爆竹条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域内参照执行。禁放区内使用电子鞭炮或电子礼炮时参照执行。 -/
def appliesByReference (inZone electronicFirecracker electronicSalute : Bool) : Bool := inZone && (electronicFirecracker || electronicSalute)
theorem electronic_salute_covered_in_zone : appliesByReference true false true = true := by decide
example : appliesByReference true true false = true := by decide
example : appliesByReference false true true = false := by decide
```

</details>

### [咸宁市陆水流域保护条例](https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036)

索引公布日 2021-04-22，施行日 2021-10-01。

> 第二十二条　在陆水流域河道管理范围内禁止制（洗）砂；其他区域从事制（洗）砂活动的，应当依法办理审批手续、进行环境影响评价，不得对生态环境造成污染和破坏。
> 4.  水污染防治

[第 22 条 · 陆水流域内制（洗）砂活动 · 查看 Lean 形式化](咸宁市陆水流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 陆水流域内制（洗）砂活动。河道管理范围内禁止制（洗）砂；其他区域须依法办理审批、进行环境影响评价且不污染、不破坏生态环境 -/
def MeetsSandProcessingRule
    (inManagementArea approved assessed pollutes damages : Bool) : Bool :=
  !inManagementArea && approved && assessed && !pollutes && !damages

theorem riverManagementAreaBarsSandProcessing :
    MeetsSandProcessingRule true true true false false = false := rfl

example : MeetsSandProcessingRule false true true false false = true := by decide
example : MeetsSandProcessingRule false true false false false = false := by decide
```

</details>

> 第四十九条　市、流域县（市）人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告陆水流域生态环境保护和修复工作等情况，依法接受监督。
> 7.  法律责任

[第 49 条 · 政府年度环境报告中的流域内容 · 查看 Lean 形式化](咸宁市陆水流域保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府年度环境报告中的流域内容。市、流域县（市）政府向本级人大或其常委会作年度环境报告时，应报告陆水流域生态环境保护和修复工作等情况 -/
def RequiresBasinContent
    (coveredGovernment annualEnvironmentReport toSameLevelCongress
      toSameLevelStandingCommittee : Bool) : Bool :=
  coveredGovernment && annualEnvironmentReport &&
    (toSameLevelCongress || toSameLevelStandingCommittee)

theorem standingCommitteeReportRequiresBasinContent :
    RequiresBasinContent true true false true = true := rfl

example : RequiresBasinContent true true true false = true := by decide
example : RequiresBasinContent false true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [咸宁市人民代表大会及其常务委员会立法条例](原文/咸宁市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 8 条 · 报告报送要求](条文补录2401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 并列公开核对](条文补录2301.lean#L12) · [第 12 条 · 主体许可行为](条文补录901.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 20 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 日数余量](条文补录001.lean#L14) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 32 条 · 提前量](条文补录101.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 派员职责核对](条文补录2801.lean#L26) · [第 35 条 · 主体许可行为](条文补录901.lean#L25) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 条件义务](条文补录401.lean#L15) · [第 38 条 · 阶段义务](条文补录501.lean#L28) · [第 39 条 · 报告报送要求](条文补录2401.lean#L24) · [40](咸宁市人民代表大会及其常务委员会立法条例.lean#L13) · [第 41 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 43 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 44 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 45 条 · 组织职责核对](条文补录2801.lean#L52) · [第 46 条 · 过半数](条文补录101.lean#L38) · [第 47 条 · 可选决策程序](条文补录3101.lean#L40) · [第 48 条 · 可选办理方式](条文补录3101.lean#L54) · [第 49 条 · 日数余量](条文补录001.lean#L27) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 52 条 · 决定审批主体](条文补录2201.lean#L12) · [第 53 条 · 日数余量](条文补录001.lean#L40) · [第 54 条 · 并列行为核对](条文补录2301.lean#L40) · [第 55 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 56 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 57 条 · 数量下限](条文补录101.lean#L52) · [第 58 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 59 条 · 并列行为核对](条文补录2301.lean#L54) · [第 60 条 · 条件义务](条文补录401.lean#L28) · [第 61 条 · 报告报送要求](条文补录2401.lean#L37) · [第 62 条 · 条件义务](条文补录401.lean#L41) · [第 63 条 · 日数余量](条文补录001.lean#L54) · [第 64 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 65 条 · 义务](行为规范001.lean#L20) · [第 66 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 67 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 68 条 · 及时办理](条文补录1201.lean#L13) · [第 69 条 · 何时开始施行](条文补录14201.lean#L14) |
| [咸宁市农村生活垃圾治理条例](原文/咸宁市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](咸宁市农村生活垃圾治理条例.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 直接负责事项](条文补录801.lean#L26) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 13 条 · 标准规范核对](条文补录1401.lean#L13) · [第 14 条 · 两项禁止](条文补录601.lean#L40) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 16 条 · 决定审批主体](条文补录2201.lean#L25) · [第 17 条 · 并列义务](条文补录401.lean#L54) · [第 18 条 · 义务](行为规范001.lean#L27) · [第 19 条 · 分句条件义务](条文补录601.lean#L53) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 23 条 · 分项义务](条文补录301.lean#L32) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 26 条 · 义务](行为规范001.lean#L31) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L35) · [第 31 条 · 义务](行为规范001.lean#L39) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 33 条 · 义务](行为规范001.lean#L43) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 37 条 · 阶段义务](条文补录501.lean#L41) · [第 38 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L67) · [第 41 条 · 罚款区间](数值规则.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L81) · [第 43 条 · 罚款区间](条文补录001.lean#L95) · [第 44 条 · 罚款区间](条文补录001.lean#L109) · [第 45 条 · 何时开始施行](条文补录14201.lean#L31) |
| [咸宁市古民居保护条例](原文/咸宁市古民居保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [8](咸宁市古民居保护条例.lean#L11) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 主体许可行为](条文补录901.lean#L51) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 13 条 · 义务](行为规范001.lean#L57) · [第 14 条 · 普遍禁止](条文补录701.lean#L40) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 分项义务](条文补录301.lean#L69) · [第 17 条 · 义务](行为规范001.lean#L61) · [第 18 条 · 普遍禁止](条文补录701.lean#L53) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [20](咸宁市古民居保护条例.lean#L26) · [第 21 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 22 条 · 规划方案核对](条文补录1401.lean#L39) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 26 条 · 规定要求核对](条文补录1401.lean#L52) · [第 27 条 · 禁止行为](条文补录001.lean#L164) · [第 28 条 · 禁止行为](条文补录001.lean#L181) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 31 条 · 主体许可行为](条文补录901.lean#L64) · [第 32 条 · 并列两项任务](条文补录1101.lean#L65) · [第 33 条 · 条件义务](条文补录401.lean#L106) · [34](咸宁市古民居保护条例.lean#L36) · [第 35 条 · 层级履行核对](条文补录4701.lean#L43) · [第 36 条 · 职责分工事项](条文补录801.lean#L71) · [第 37 条 · 层级权限核对](条文补录4701.lean#L58) · [第 38 条 · 主体许可行为](条文补录901.lean#L77) · [39](咸宁市古民居保护条例.lean#L50) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L25) · [41](咸宁市古民居保护条例.lean#L60) · [第 42 条 · 任一情形](条文补录001.lean#L197) · [第 43 条 · 罚款区间](数值规则.lean#L37) · [第 44 条 · 罚款区间](条文补录001.lean#L214) · [第 45 条 · 罚款区间](条文补录001.lean#L227) · [第 46 条 · 罚款区间](条文补录001.lean#L240) · [第 47 条 · 罚款区间](条文补录001.lean#L253) · [第 48 条 · 罚款区间](条文补录001.lean#L266) · [第 49 条 · 罚款区间](条文补录001.lean#L279) · [第 50 条 · 法律法规转致](条文补录1001.lean#L39) · [第 51 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 52 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [53](咸宁市古民居保护条例.lean#L70) |
| [咸宁市地热资源保护条例](原文/咸宁市地热资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L90) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [4](咸宁市地热资源保护条例.lean#L11) · [第 5 条 · 并列原则核对](条文补录1401.lean#L65) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 9 条 · 组织活动](条文补录1701.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L68) · [第 11 条 · 禁止](行为规范001.lean#L72) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 13 条 · 并列行为核对](条文补录2301.lean#L68) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 并列依据核对](条文补录2301.lean#L82) · [第 19 条 · 规定要求核对](条文补录1401.lean#L78) · [第 20 条 · 层级履行核对](条文补录4701.lean#L73) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 22 条 · 并列行为核对](条文补录2301.lean#L96) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 24 条 · 职责分工事项](条文补录801.lean#L101) · [第 25 条 · 会同办理](条文补录1201.lean#L26) · [第 26 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 28 条 · 鼓励事项](条文补录1501.lean#L12) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 31 条 · 罚款区间](数值规则.lean#L50) · [第 32 条 · 罚款区间](条文补录001.lean#L292) · [第 33 条 · 罚款区间](条文补录001.lean#L308) · [第 34 条 · 任一情形](条文补录001.lean#L321) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 36 条 · 法律法规转致](条文补录1001.lean#L65) · [第 37 条 · 何时开始施行](条文补录14201.lean#L45) |
| [咸宁市城区山体保护条例](原文/咸宁市城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 直接负责事项](条文补录801.lean#L116) · [第 8 条 · 开展活动](条文补录1701.lean#L38) · [第 9 条 · 主体权利行使](条文补录901.lean#L90) · [第 10 条 · 表彰奖励适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 14 条 · 数量下限](条文补录101.lean#L66) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 层级履行核对](条文补录4701.lean#L88) · [第 20 条 · 义务](行为规范001.lean#L79) · [第 21 条 · 禁止行为](条文补录001.lean#L337) · [第 22 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 23 条 · 规划方案核对](条文补录1401.lean#L91) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 25 条 · 条件义务](条文补录401.lean#L145) · [26](咸宁市城区山体保护条例.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L83) · [第 28 条 · 阶段禁止](条文补录501.lean#L80) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 31 条 · 罚款区间](数值规则.lean#L63) · [第 32 条 · 罚款区间](条文补录001.lean#L358) · [第 33 条 · 罚款区间](条文补录001.lean#L371) · [第 34 条 · 何时开始施行](条文补录001.lean#L385) |
| [咸宁市城市管理条例](原文/咸宁市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L106) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 6 条 · 并列义务](条文补录401.lean#L158) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 8 条 · 并列两项任务](条文补录1101.lean#L78) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L39) · [10](咸宁市城市管理条例.lean#L11) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 13 条 · 标准规范核对](条文补录1401.lean#L104) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 15 条 · 禁止](行为规范001.lean#L90) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 18 条 · 分句条件义务](条文补录601.lean#L92) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 20 条 · 规划方案核对](条文补录1401.lean#L117) · [第 21 条 · 禁止](行为规范001.lean#L94) · [第 22 条 · 禁止](行为规范001.lean#L98) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 24 条 · 分句条件义务](条文补录601.lean#L105) · [第 25 条 · 加强工作](条文补录1701.lean#L64) · [第 26 条 · 周期办理](条文补录1201.lean#L52) · [第 27 条 · 条件义务](条文补录401.lean#L171) · [第 28 条 · 禁止](行为规范001.lean#L102) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 30 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 31 条 · 数量上限](条文补录101.lean#L77) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L106) · [第 34 条 · 义务](行为规范001.lean#L110) · [第 35 条 · 义务](行为规范001.lean#L114) · [第 36 条 · 禁止](行为规范001.lean#L118) · [第 37 条 · 禁止](行为规范001.lean#L122) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 39 条 · 并列四项任务](条文补录1101.lean#L91) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L126) · [第 42 条 · 工作日数余量](条文补录001.lean#L398) · [第 43 条 · 义务](行为规范001.lean#L130) · [第 44 条 · 期限余量](数值规则.lean#L76) · [第 45 条 · 义务](行为规范001.lean#L134) · [第 46 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 47 条 · 并列义务](条文补录401.lean#L184) · [第 48 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 49 条 · 任一情形](条文补录001.lean#L416) · [第 50 条 · 罚款区间](条文补录001.lean#L434) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 52 条 · 任一情形](条文补录001.lean#L447) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 54 条 · 何时开始施行](条文补录001.lean#L462) |
| [咸宁市文明行为促进条例](原文/咸宁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L66) · [第 6 条 · 办理程度核对](条文补录2501.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L141) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [13](咸宁市文明行为促进条例.lean#L11) · [第 14 条 · 清单义务适用](条文补录2001.lean#L41) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L145) · [第 17 条 · 义务](行为规范001.lean#L149) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [21](咸宁市文明行为促进条例.lean#L30) · [第 22 条 · 首项核对政策支持](条文补录17501.lean#L33) · [第 23 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [26](咸宁市文明行为促进条例.lean#L71) · [第 27 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 28 条 · 鼓励事项](条文补录1501.lean#L40) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 30 条 · 鼓励事项](条文补录1501.lean#L54) · [第 31 条 · 鼓励事项](条文补录1501.lean#L68) · [第 32 条 · 会同办理](条文补录1201.lean#L65) · [第 33 条 · 层级履行核对](条文补录4701.lean#L103) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 35 条 · 并列两项任务](条文补录1101.lean#L104) · [第 36 条 · 并列四项任务](条文补录1101.lean#L117) · [第 37 条 · 制定文件](条文补录1601.lean#L155) · [第 38 条 · 并列义务](条文补录401.lean#L197) · [第 39 条 · 义务](行为规范001.lean#L153) · [第 40 条 · 义务](行为规范001.lean#L157) · [第 41 条 · 义务](行为规范001.lean#L161) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L65) · [43](咸宁市文明行为促进条例.lean#L45) · [第 44 条 · 条件许可行为](条文补录901.lean#L103) · [第 45 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 46 条 · 并列依据核对](条文补录2301.lean#L110) · [第 47 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 48 条 · 条件许可行为](条文补录901.lean#L116) · [第 49 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 50 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 51 条 · 罚款区间](条文补录001.lean#L475) · [第 52 条 · 罚款区间](数值规则.lean#L91) · [第 53 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 56 条 · 何时开始施行](条文补录001.lean#L491) |
| [咸宁市既有住宅加装电梯条例](原文/咸宁市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L140) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 并列四项任务](条文补录1101.lean#L130) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 7 条 · 可选委托记录](条文补录9901.lean#L31) · [第 8 条 · 工作日数余量](条文补录001.lean#L504) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 可选行为记录](条文补录9901.lean#L50) · [第 11 条 · 并列原则核对](条文补录1401.lean#L130) · [第 12 条 · 数量下限](条文补录101.lean#L89) · [第 13 条 · 工作日数余量](条文补录001.lean#L518) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 15 条 · 规定要求核对](条文补录1401.lean#L143) · [第 16 条 · 鼓励事项](条文补录1501.lean#L96) · [第 17 条 · 鼓励事项](条文补录1501.lean#L110) · [第 18 条 · 并列行为核对](条文补录2301.lean#L124) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 20 条 · 日数余量](条文补录001.lean#L532) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L64) · [22](咸宁市既有住宅加装电梯条例.lean#L11) · [第 23 条 · 并列三项任务](条文补录1101.lean#L143) · [第 24 条 · 并列公开核对](条文补录2301.lean#L138) · [第 25 条 · 并列行为核对](条文补录2301.lean#L152) · [第 26 条 · 鼓励事项](条文补录1501.lean#L124) · [第 27 条 · 并列三项任务](条文补录1101.lean#L156) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L96) · [31](施行日期.lean#L1) |
| [咸宁市禁止燃放烟花爆竹条例](原文/咸宁市禁止燃放烟花爆竹条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f0d88727b) | 17 | [1](咸宁市禁止燃放烟花爆竹条例.lean#L11) · [2](咸宁市禁止燃放烟花爆竹条例.lean#L21) · [3](咸宁市禁止燃放烟花爆竹条例.lean#L31) · [4](咸宁市禁止燃放烟花爆竹条例.lean#L44) · [5](咸宁市禁止燃放烟花爆竹条例.lean#L54) · [6](咸宁市禁止燃放烟花爆竹条例.lean#L73) · [7](咸宁市禁止燃放烟花爆竹条例.lean#L88) · [8](咸宁市禁止燃放烟花爆竹条例.lean#L102) · [第 9 条 · 及时办理](条文补录1201.lean#L117) · [10](咸宁市禁止燃放烟花爆竹条例.lean#L116) · [第 11 条 · 罚款区间](条文补录001.lean#L575) · [第 12 条 · 罚款区间](数值规则.lean#L118) · [13](咸宁市禁止燃放烟花爆竹条例.lean#L126) · [14](咸宁市禁止燃放烟花爆竹条例.lean#L136) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L130) · [16](咸宁市禁止燃放烟花爆竹条例.lean#L150) · [第 17 条 · 何时开始施行](条文补录001.lean#L590) |
| [咸宁市陆水流域保护条例](原文/咸宁市陆水流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 8 条 · 适用语境与行使权利](条文补录14803.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L175) · [第 10 条 · 义务](行为规范001.lean#L179) · [第 11 条 · 分句条件义务](条文补录601.lean#L183) · [第 12 条 · 义务](行为规范001.lean#L183) · [第 13 条 · 义务](行为规范001.lean#L187) · [第 14 条 · 规划方案核对](条文补录1401.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L191) · [第 16 条 · 办理程度核对](条文补录2501.lean#L91) · [第 17 条 · 义务](行为规范001.lean#L195) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L119) · [第 19 条 · 义务](行为规范001.lean#L199) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 21 条 · 及时办理](条文补录1201.lean#L143) · [22](咸宁市陆水流域保护条例.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L203) · [第 24 条 · 义务](行为规范001.lean#L207) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 27 条 · 并列四项任务](条文补录1101.lean#L273) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 30 条 · 禁止事项正反记录核对](条文补录9701.lean#L92) · [第 31 条 · 并列两项任务](条文补录1101.lean#L286) · [第 32 条 · 及时办理](条文补录1201.lean#L156) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 34 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 35 条 · 并列三项任务](条文补录1101.lean#L299) · [第 36 条 · 加强工作](条文补录1701.lean#L116) · [第 37 条 · 普遍禁止](条文补录701.lean#L79) · [第 38 条 · 加强工作](条文补录1701.lean#L129) · [第 39 条 · 条件义务](条文补录401.lean#L262) · [第 40 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 42 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 43 条 · 办理管理主体](条文补录2201.lean#L64) · [第 44 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 47 条 · 义务](行为规范001.lean#L211) · [第 48 条 · 制定编制主体](条文补录2201.lean#L77) · [49](咸宁市陆水流域保护条例.lean#L27) · [第 50 条 · 已有规定转致核对](条文补录3301.lean#L138) · [第 51 条 · 罚款区间](条文补录001.lean#L654) · [第 52 条 · 罚款区间](条文补录001.lean#L667) · [第 53 条 · 同版引款前件](条文补录10201.lean#L12) · [第 54 条 · 罚款区间](条文补录001.lean#L680) · [第 55 条 · 罚款区间](数值规则.lean#L144) · [第 56 条 · 处分对象及认定核对](条文补录14801.lean#L11) · [第 57 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 58 条 · 何时开始施行](条文补录001.lean#L693) |
| [咸宁市古桂花树保护条例](原文/咸宁市古桂花树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 并列三项任务](条文补录1101.lean#L26) · [第 8 条 · 并列两项任务](条文补录1101.lean#L39) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L67) · [第 11 条 · 义务](行为规范001.lean#L50) · [第 12 条 · 工作日数余量](条文补录001.lean#L123) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 层级履行核对](条文补录4701.lean#L28) · [第 15 条 · 主体许可行为](条文补录901.lean#L38) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 18 条 · 并列三项任务](条文补录1101.lean#L52) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 20 条 · 普遍禁止](条文补录701.lean#L27) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 22 条 · 阶段义务](条文补录501.lean#L54) · [第 23 条 · 条件义务](条文补录401.lean#L80) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 25 条 · 条件义务](条文补录401.lean#L93) · [第 26 条 · 规划方案核对](条文补录1401.lean#L26) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 28 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 29 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 限期指令核对](条文补录2601.lean#L12) · [第 32 条 · 罚款区间](条文补录001.lean#L138) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 35 条 · 制定编制主体](条文补录2201.lean#L38) · [第 36 条 · 何时开始施行](条文补录001.lean#L151) |
| [咸宁市淦河保护条例](原文/咸宁市淦河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 及时办理](条文补录1201.lean#L91) · [第 7 条 · 分句条件义务](条文补录601.lean#L131) · [第 8 条 · 批准或同意等前提](条文补录501.lean#L93) · [第 9 条 · 并列义务](条文补录401.lean#L210) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 12 条 · 并列三项任务](条文补录1101.lean#L169) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 及时办理](条文补录1201.lean#L104) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 17 条 · 并列三项任务](条文补录1101.lean#L182) · [第 18 条 · 并列两项任务](条文补录1101.lean#L195) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 24 条 · 并列五项任务](条文补录1101.lean#L208) · [第 25 条 · 条件义务](条文补录401.lean#L236) · [第 26 条 · 并列三项任务](条文补录1101.lean#L221) · [第 27 条 · 义务](行为规范001.lean#L168) · [第 28 条 · 加强工作](条文补录1701.lean#L90) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 30 条 · 罚款区间](条文补录001.lean#L547) · [第 31 条 · 罚款区间](条文补录001.lean#L560) · [第 32 条 · 罚款区间](数值规则.lean#L105) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 34 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 35 条 · 何时开始施行](条文补录14201.lean#L59) |
| [咸宁市西凉湖保护条例](原文/咸宁市西凉湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 5 条 · 周期办理](条文补录1201.lean#L130) · [第 6 条 · 并列四项任务](条文补录1101.lean#L234) · [第 7 条 · 适用语境与行使权利](条文补录13801.lean#L62) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 9 条 · 组织实施主体](条文补录2201.lean#L51) · [第 10 条 · 办理程度核对](条文补录2501.lean#L78) · [第 11 条 · 阶段义务](条文补录501.lean#L106) · [第 12 条 · 分句条件义务](条文补录601.lean#L170) · [第 13 条 · 并列三项任务](条文补录1101.lean#L247) · [第 14 条 · 加强工作](条文补录1701.lean#L103) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 16 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 17 条 · 并列四项任务](条文补录1101.lean#L260) · [第 18 条 · 条件禁止](条文补录401.lean#L249) · [第 19 条 · 规划方案核对](条文补录1401.lean#L156) · [第 20 条 · 禁止行为](条文补录001.lean#L603) · [第 21 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 22 条 · 罚款区间](数值规则.lean#L131) · [第 23 条 · 罚款区间](条文补录001.lean#L626) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 25 条 · 何时开始施行](条文补录001.lean#L641) |
