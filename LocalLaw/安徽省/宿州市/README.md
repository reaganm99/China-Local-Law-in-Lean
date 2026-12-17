# 宿州市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 520 / 520 个可计条号，其中 503 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宿州市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38)

索引公布日 2017-04-20，施行日 2017-05-01。

> 第一条　根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。

[第 1 条 · 制定依据 · 查看 Lean 形式化](宿州市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。记录两部上位法依据及结合本市实际的制定条件。 -/
def basisIncludesLocalConditionsCheck (legislationLaw organizationLaw localConditions : Bool) : Bool :=
  legislationLaw && organizationLaw && localConditions

theorem basisIncludesLocalConditions (legislationLaw organizationLaw localConditions : Bool) :
    basisIncludesLocalConditionsCheck legislationLaw organizationLaw localConditions = true → localConditions = true := by
  intro h
  simp only [basisIncludesLocalConditionsCheck, Bool.and_eq_true] at h
  exact h.2

example : basisIncludesLocalConditionsCheck true true true = true := by decide

example : basisIncludesLocalConditionsCheck true true false = false := by decide
```

</details>

> 第二条　本规定适用于市人民代表大会及其常务委员会对城乡建设与管理、环境保护、历史文化保护等方面的事项制定、修改、解释和废止法规的活动。

[第 2 条 · 地方立法程序适用范围 · 查看 Lean 形式化](宿州市人民代表大会及其常务委员会立法程序规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方立法程序适用范围。以市人大及其常委会的机关身份、列举事项及法规活动类型识别明确列出的适用情形。 -/
def listedLegislativeScope
    (cityCongress standingCommittee urbanEnvironment heritage : Bool)
    (enact amend interpret repeal : Bool) : Bool :=
  (cityCongress || standingCommittee) &&
  (urbanEnvironment || heritage) && (enact || amend || interpret || repeal)

theorem scopeRequiresListedSubject
    (cityCongress standingCommittee urbanEnvironment heritage enact amend interpret repeal : Bool)
    (h : listedLegislativeScope cityCongress standingCommittee urbanEnvironment heritage enact amend interpret repeal = true) :
    (urbanEnvironment || heritage) = true := by
  simp only [listedLegislativeScope, Bool.and_eq_true] at h
  exact h.1.2

example : listedLegislativeScope false true false true false false true false = true := by decide

example : listedLegislativeScope true false false false true false false false = false := by decide
```

</details>

### [宿州市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c)

索引公布日 2022-11-29，施行日 2023-01-01。

> 第八条　各级人民政府、有关部门、开发区管理机构应当建立健全优惠政策兑现"免申即享""即申即享"工作机制，通过信息共享、大数据分析等方式，对符合条件的市场主体实行优惠政策"免申即享"；对确需市场主体提出申请的优惠政策，应当简化申报手续，做到所需材料一次性告知，实现一次申报、"即申即享"。

[第 8 条 · 确需申请的优惠政策办理 · 查看 Lean 形式化](宿州市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需申请的优惠政策办理。确需市场主体申请时，应简化手续、一次性告知材料，并实现一次申报、即申即享。 -/
def ApplicationProcessSatisfied
    (requiresApplication simplified oneNotice oneFiling immediate : Bool) : Prop :=
  requiresApplication = true →
    simplified = true ∧ oneNotice = true ∧ oneFiling = true ∧ immediate = true

theorem missing_material_notice_fails (simplified oneFiling immediate : Bool) :
    ¬ ApplicationProcessSatisfied true simplified false oneFiling immediate := by
  intro h
  cases (h rfl).2.1

example : ApplicationProcessSatisfied true true true true true := by
  intro _
  exact ⟨rfl, rfl, rfl, rfl⟩

example : ¬ ApplicationProcessSatisfied true true false true true :=
  missing_material_notice_fails true true true
```

</details>

> 第十七条　除法律、法规、规章禁止或者对公共安全和人民群众生命健康有危害的外，对新技术、新产业、新业态、新模式等应当实行包容审慎的监管机制，不得简单禁止或者不予监管。

[第 17 条 · 新技术等的包容审慎监管 · 查看 Lean 形式化](宿州市优化营商环境条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新技术等的包容审慎监管。对于新技术、新产业、新业态、新模式，规范禁止、存在公共安全危害或存在生命健康危害时，排除本条的包容审慎监管要求。 -/
def InclusiveOversightRequired
    (covered prohibited publicSafetyHarm lifeHealthHarm : Bool) : Prop :=
  covered = true ∧ prohibited = false ∧ publicSafetyHarm = false ∧ lifeHealthHarm = false

theorem inclusive_oversight_without_exceptions
    (covered prohibited publicSafetyHarm lifeHealthHarm : Bool)
    (hc : covered = true) (hp : prohibited = false)
    (hs : publicSafetyHarm = false) (hh : lifeHealthHarm = false) :
    InclusiveOversightRequired covered prohibited publicSafetyHarm lifeHealthHarm :=
  ⟨hc, hp, hs, hh⟩

example : InclusiveOversightRequired true false false false := by
  unfold InclusiveOversightRequired
  decide

example : ¬ InclusiveOversightRequired true false false true := by
  unfold InclusiveOversightRequired
  decide
```

</details>

### [宿州市公共场所控制吸烟条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e)

索引公布日 2024-06-11，施行日 2024-08-01。

> 第六条　具备下列条件的可以设置吸烟室或者划定吸烟区：
> （一）符合消防安全要求；
> （二）具备将烟雾与禁止吸烟场所有效隔离的条件以及良好的通风换气条件；
> （三）避开人员密集区域和行人必经的主要通道；
> （四）设置明显标识，放置盛放烟灰、烟蒂的环卫设施。

[第 6 条 · 设置吸烟室或划定吸烟区的场所条件 · 查看 Lean 形式化](宿州市公共场所控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设置吸烟室或划定吸烟区的场所条件。本条要求符合消防安全、有效隔离烟雾、良好通风换气、避开人员密集区域和必经主要通道，并设置标识和环卫设施。 -/
def SmokingAreaConditions
    (fireSafe isolated ventilated avoidsCrowds avoidsMainRoutes sign receptacles : Bool) : Prop :=
  fireSafe = true ∧ isolated = true ∧ ventilated = true ∧ avoidsCrowds = true ∧
    avoidsMainRoutes = true ∧ sign = true ∧ receptacles = true

theorem ventilation_is_required
    (fireSafe isolated ventilated avoidsCrowds avoidsMainRoutes sign receptacles : Bool)
    (h : SmokingAreaConditions fireSafe isolated ventilated avoidsCrowds avoidsMainRoutes
      sign receptacles) : ventilated = true :=
  h.2.2.1

example : SmokingAreaConditions true true true true true true true := by
  unfold SmokingAreaConditions
  decide

example : ¬ SmokingAreaConditions true true false true true true true := by
  unfold SmokingAreaConditions
  decide
```

</details>

### [宿州市公园条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二十九条　除下列车辆外，禁止车辆进入公园内停车场以外的区域：
> （一）老、幼、病、残者专用的非机动车；
> （二）公园内专用观光车辆；
> （三）水、电、通信等为公园施工、养护、抢修等作业车辆；
> （四）公安、消防、救护、抢险等执行公务的车辆。
> 设有自行车道的公园，应当允许未安装动力装置的自行车进入。
> 允许进入公园的车辆，应当按照公园管理单位规定的路线和速度行驶，在指定的地点熄火停放，执行紧急任务的公务车辆除外。

[第 29 条 · 设有自行车道的公园内，无动力自行车进入 · 查看 Lean 形式化](宿州市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设有自行车道的公园内，无动力自行车进入。设有自行车道的公园应当允许未安装动力装置的自行车进入。 -/
def BicycleAdmissionRequired (bikeLane powerDevice : Bool) : Prop :=
  bikeLane = true ∧ powerDevice = false

theorem unpowered_bicycle_admitted_with_bike_lane
    (bikeLane powerDevice : Bool) (hl : bikeLane = true) (hp : powerDevice = false) :
    BicycleAdmissionRequired bikeLane powerDevice :=
  ⟨hl, hp⟩

example : BicycleAdmissionRequired true false := by
  unfold BicycleAdmissionRequired
  decide

example : ¬ BicycleAdmissionRequired true true := by
  unfold BicycleAdmissionRequired
  decide
```

</details>

### [宿州市农村垃圾治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二十五条　农村垃圾从收集点至转运站、垃圾处置设施、场所的收集、运输由县（区）人民政府确定的农村垃圾治理主管部门负责组织实施。
> 农村垃圾从垃圾桶（箱）至收集点的收集、运输由所在地乡（镇）人民政府、街道办事处或者县（区）人民政府确定的农村垃圾治理主管部门负责组织实施。
> 实行市场化运行的地方，农村垃圾的收集、运输活动由确定的专业企业实施。

[第 25 条 · 第一款、第二款的组织责任 · 查看 Lean 形式化](宿州市农村垃圾治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款、第二款的组织责任。垃圾桶箱至收集点和从收集点外运的组织主体有别 -/
inductive CollectionLeg where
  | binToCollectionPoint
  | collectionPointToTransferOrDisposal
  deriving DecidableEq

inductive CollectionOrganizer where
  | townshipGovernment
  | subdistrictOffice
  | designatedCountyAuthority
  deriving DecidableEq

def canOrganizeCollection : CollectionLeg → CollectionOrganizer → Prop
  | .binToCollectionPoint, _ => True
  | .collectionPointToTransferOrDisposal, organizer =>
    organizer = .designatedCountyAuthority

theorem outboundOrganization (leg : CollectionLeg) (organizer : CollectionOrganizer)
    (outbound : leg = .collectionPointToTransferOrDisposal)
    (validOrganizer : canOrganizeCollection leg organizer) :
    organizer = .designatedCountyAuthority := by
  subst leg
  exact validOrganizer

example : canOrganizeCollection .binToCollectionPoint .subdistrictOffice := by
  unfold canOrganizeCollection
  trivial

example : ¬ canOrganizeCollection .collectionPointToTransferOrDisposal .subdistrictOffice := by
  unfold canOrganizeCollection
  decide
```

</details>

### [宿州市城镇绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49)

索引公布日 2018-06-20，施行日 2018-06-20。

> 第十三条　加强城镇公园、游园、街头绿地建设，三百米半径内应规划建设不少于一处一千平方米以上的公共绿地，五百米半径内应规划建设不少于一处五千平方米以上的游园。

[第 13 条 · 两项公共绿地规划建设指标 · 查看 Lean 形式化](宿州市城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两项公共绿地规划建设指标。公共绿地和游园分别满足半径、面积与至少一处的要求 -/
def greenSpaceTargets
    (publicDistance publicArea gardenDistance gardenArea : Nat) : Prop :=
  publicDistance ≤ 300 ∧ 1000 ≤ publicArea ∧
  gardenDistance ≤ 500 ∧ 5000 ≤ gardenArea

theorem bothGreenSpaceTargets
    (publicDistance publicArea gardenDistance gardenArea : Nat)
    (publicNearby : publicDistance ≤ 300) (publicLarge : 1000 ≤ publicArea)
    (gardenNearby : gardenDistance ≤ 500) (gardenLarge : 5000 ≤ gardenArea) :
    greenSpaceTargets publicDistance publicArea gardenDistance gardenArea :=
  ⟨publicNearby, publicLarge, gardenNearby, gardenLarge⟩

example : greenSpaceTargets 300 1000 500 5000 := by
  unfold greenSpaceTargets
  decide

example : ¬ greenSpaceTargets 300 1000 500 4999 := by
  unfold greenSpaceTargets
  decide
```

</details>

> 第三十条　符合下列条件之一的树木，应当由养护管理单位或者个人申请城镇绿化行政主管部门批准后，及时砍伐、更新：
> （一）发生严重病虫害已无法挽救或者自然枯死的；
> （二）严重影响交通、电力、通信、建筑物及其他设施或者人身安全，且无移植价值的。

[第 30 条 · 城镇树木砍伐、更新 · 查看 Lean 形式化](宿州市城镇绿化条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇树木砍伐、更新。符合任一条件的树木，由养护管理单位或者个人申请城镇绿化行政主管部门批准后及时砍伐、更新。 -/
def coveredTree (irrecoverablePestOrDisease naturallyDead seriousImpact hasTransplantValue : Bool) : Bool :=
  irrecoverablePestOrDisease || naturallyDead || (seriousImpact && !hasTransplantValue)

def mustTimelyFellAndRenew
    (irrecoverablePestOrDisease naturallyDead seriousImpact hasTransplantValue
      caretakerApplied greeningAuthorityApproved : Bool) : Bool :=
  coveredTree irrecoverablePestOrDisease naturallyDead seriousImpact hasTransplantValue &&
    caretakerApplied && greeningAuthorityApproved

theorem impactAloneWithTransplantValue :
    coveredTree false false true true = false := rfl

example : mustTimelyFellAndRenew false false true false true true = true := rfl
example : mustTimelyFellAndRenew false true false true true false = false := rfl
example : mustTimelyFellAndRenew true false false true true true = true := rfl
```

</details>

### [宿州市市容治理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857)

索引公布日 2021-11-29，施行日 2021-11-29。

> 第三条　市容治理坚持以人为本、源头治理、政府主导、公众参与、协调创新的原则。

[第 3 条 · 市容治理原则 · 查看 Lean 形式化](宿州市市容治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容治理原则。以条文列明的五项原则共同描述市容治理原则。 -/
def principlesRequireParticipationCheck (peopleCentered sourceGovernance governmentLed publicParticipation coordinatedInnovation : Bool) : Bool :=
  peopleCentered && sourceGovernance && governmentLed && publicParticipation && coordinatedInnovation

theorem principlesRequireParticipation (peopleCentered sourceGovernance governmentLed publicParticipation coordinatedInnovation : Bool) :
    principlesRequireParticipationCheck peopleCentered sourceGovernance governmentLed publicParticipation coordinatedInnovation = true → publicParticipation = true := by
  intro h
  simp only [principlesRequireParticipationCheck, Bool.and_eq_true] at h
  exact h.1.2

example : principlesRequireParticipationCheck true true true true true = true := by decide

example : principlesRequireParticipationCheck true true true false true = false := by decide
```

</details>

### [宿州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十二条　公民应当维护公共秩序，并自觉遵守下列规定：
> （一）注重礼节礼仪，庄严庄重参加升国旗、奏唱国歌等仪式；
> （二）衣着整洁得体，除抢险救灾等特殊情形外，不袒胸赤膊；
> （三）使用文明礼貌用语，不争吵谩骂，不大声喧哗，在医院、学校、图书馆、博物馆、展览馆、影剧院等公共场所保持安静，在英雄烈士纪念设施保护范围内保持庄严、肃穆；
> （四）购买商品、等候服务依次排队，乘用电梯先出后进；
> （五）乘坐公共交通工具遵守乘车规则，礼让老、幼、病、残、孕，不强占他人座位、踩踏座椅和嬉戏打闹；
> （六）在规定地点有序停放机动车、非机动车，不占用盲道，不阻碍或者设置障碍影响他人使用公共停车设施；
> （七）不违反规定从事施工、健身、娱乐等产生环境噪声的活动；
> （八）携犬出户用束犬绳（链）牵引，主动避让行人和车辆，即时清除犬只粪便；
> （九）遇有重大疫情、重大自然灾害等突发事件，服从所在地人民政府、村（居）民委员会等有关单位指挥和安排，配合人民政府采取的应急处置措施；
> （十）法律、法规的其他规定。

[第 12 条 · 第二项 · 查看 Lean 形式化](宿州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。公共秩序中的赤膊限制设有抢险救灾等特殊情形例外 -/
def bareChestViolation (baresChest specialSituation : Bool) : Bool :=
  baresChest && !specialSituation

theorem bareChestRestriction (baresChest specialSituation : Bool)
    (exceptionApplies : specialSituation = true) :
    bareChestViolation baresChest specialSituation = false := by
  simp [bareChestViolation, exceptionApplies]

example : bareChestViolation true false = true := by decide
example : bareChestViolation true true = false := by decide
```

</details>

> 第二十一条　物业服务企业或者其他管理人应当维护城市社区秩序，并自觉遵守下列规定：
> （一）保持道路、楼梯、电梯等业主共有区域清洁；
> （二）维持疏散通道、安全出口、消防车通道畅通；
> （三）对随意倾倒垃圾、在电梯和楼梯间内张贴广告、电动车违规停放、充电等不文明行为及时予以劝阻、制止，劝阻、制止无效的，及时向有关部门报告；
> （四）法律、法规及物业服务合同的其他规定、约定。

[第 21 条 · 第三项的随意倾倒垃圾报告义务 · 查看 Lean 形式化](宿州市文明行为促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项的随意倾倒垃圾报告义务。对随意倾倒垃圾劝阻、制止无效的应及时报告 -/
def dumpingReportRequired
    (managesProperty indiscriminateDumping interventionIneffective : Bool) : Bool :=
  managesProperty && indiscriminateDumping && interventionIneffective

theorem effectiveInterventionPrecludesReport (managesProperty indiscriminateDumping : Bool) :
    dumpingReportRequired managesProperty indiscriminateDumping false = false := by
  simp [dumpingReportRequired]

example : dumpingReportRequired true true true = true := by decide
example : dumpingReportRequired true true false = false := by decide
```

</details>

### [宿州市淮海战役红色资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7)

索引公布日 2024-12-30，施行日 2025-07-01。

> 第五条　建立党委宣传部门牵头，党史研究、档案、文化和旅游、退役军人事务、发展改革、财政、公安、教育、自然资源和规划、住房城乡建设等部门为主要成员单位的红色资源保护和传承联席会议机制。联席会议负责统筹、指导、协调、推动淮海战役红色资源保护和传承工作，研究决定重大事项。
> 联席会议办事机构设在同级文化和旅游部门，负责淮海战役红色资源保护和传承的组织工作，落实综合协调、评价评估、督促检查、公开公布以及联席会议交办的其他工作。

[第 5 条 · 第二款的联席会议办事机构设置 · 查看 Lean 形式化](宿州市淮海战役红色资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的联席会议办事机构设置。联席会议办事机构设在同级文化和旅游部门 -/
def liaisonOfficePlacement
    (meetingLevel departmentLevel : Nat) (cultureAndTourismDepartment : Bool) : Prop :=
  departmentLevel = meetingLevel ∧ cultureAndTourismDepartment = true

theorem liaisonOfficeRequiresSameLevel
    (meetingLevel departmentLevel : Nat) (cultureAndTourismDepartment : Bool)
    (differentLevel : departmentLevel ≠ meetingLevel) :
    ¬ liaisonOfficePlacement meetingLevel departmentLevel cultureAndTourismDepartment :=
  fun valid => differentLevel valid.1

example : liaisonOfficePlacement 1 1 true := by
  unfold liaisonOfficePlacement
  decide

example : ¬ liaisonOfficePlacement 1 2 true := by
  unfold liaisonOfficePlacement
  decide
```

</details>

### [宿州市砀山酥梨产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6)

索引公布日 2025-12-08，施行日 2026-03-01。

> 第十二条　砀山酥梨生产企业、农民专业合作社、农业社会化服务组织应当建立砀山酥梨生产记录，如实记载生产过程中使用农业投入品的名称、来源、用法、用量、使用和停用的日期，病虫害的发生和防治情况，采摘日期等。砀山酥梨生产记录应当至少保存二年。
> 鼓励和支持其他砀山酥梨生产者建立砀山酥梨生产记录。
> 鼓励和支持砀山酥梨生产者利用现代信息技术建立电子化生产记录。

[第 12 条 · 法定主体的生产记录保存年限 · 查看 Lean 形式化](宿州市砀山酥梨产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定主体的生产记录保存年限。砀山酥梨生产企业、农民专业合作社和农业社会化服务组织的生产记录至少保存二年。 -/
def RetentionSatisfied (coveredProducer : Bool) (years : Nat) : Prop :=
  coveredProducer = true → 2 ≤ years

theorem short_retention_fails (years : Nat) (h : years < 2) :
    ¬ RetentionSatisfied true years := by
  intro satisfied
  exact (Nat.not_le_of_lt h) (satisfied rfl)

example : RetentionSatisfied true 2 := by
  intro _
  decide

example : ¬ RetentionSatisfied true 1 :=
  short_retention_fails 1 (by decide)
```

</details>

### [宿州市符离集烧鸡保护与发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32)

索引公布日 2026-01-09，施行日 2026-03-01。

> 第七条　符离集烧鸡生产经营主体应当使用经检验检疫合格、来源可追溯的淮北麻鸡或者其他优质鸡种为原料鸡。
> 市、埇桥区人民政府及其有关部门应当科学布局、引导和支持原料鸡养殖基地建设，推动原料鸡养殖的本地化、标准化、规模化、品牌化。
> 鼓励和支持符离集烧鸡生产经营主体采取订单农业等方式，按照统一供种、统一供料、统一管理、统一品牌的模式组织养殖原料鸡。

[第 7 条 · 养殖基地建设的行政职责 · 查看 Lean 形式化](宿州市符离集烧鸡保护与发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖基地建设的行政职责。取第二款中市、埇桥区人民政府及有关部门对养殖基地建设的科学布局、引导和支持职责。 -/
def dutiesIncludeBaseSupportCheck (planned guided supported : Bool) : Bool :=
  planned && guided && supported

theorem dutiesIncludeBaseSupport (planned guided supported : Bool) :
    dutiesIncludeBaseSupportCheck planned guided supported = true → supported = true := by
  intro h
  simp only [dutiesIncludeBaseSupportCheck, Bool.and_eq_true] at h
  exact h.2

example : dutiesIncludeBaseSupportCheck true true true = true := by decide

example : dutiesIncludeBaseSupportCheck true true false = false := by decide
```

</details>

> 第十条　鼓励和支持符离集烧鸡生产经营主体将传统经营方式与现代服务手段相结合，巩固发展连锁经营、直营、加盟等营销模式，加快发展电子商务，促进“线上线下”融合发展。

[第 10 条 · 经营方式扶持 · 查看 Lean 形式化](宿州市符离集烧鸡保护与发展条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营方式扶持。建模条例明确鼓励和支持的传统经营方式与现代服务手段相结合这一做法。 -/
def encouragedServiceIntegration (traditional modern : Bool) : Bool :=
  traditional && modern

theorem combinedServicesEncouraged (traditional modern : Bool)
    (hTraditional : traditional = true) (hModern : modern = true) :
    encouragedServiceIntegration traditional modern = true := by
  simp [encouragedServiceIntegration, hTraditional, hModern]

example : encouragedServiceIntegration true true = true := by decide

example : encouragedServiceIntegration true false = false := by decide
```

</details>

> 第十九条　本条例自2026年3月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [宿州市非物质文化遗产保护规定](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b)

国家库镜像公布日 2021-10-20，施行日 2021-12-01。

> 第六条　代表性项目保护单位、代表性传承人依照法律、法规规定享有权利、履行保护职责或者义务；未按照规定履行保护职责或者义务的，由文化和旅游部门责令改正，对拒不改正的依法取消其资格，并重新认定该项目保护单位、代表性传承人。
> 市、县（区）人民政府文化和旅游部门应当定期对代表性项目保护单位和代表性传承人履行保护职责或者义务情况进行评估，并向社会公开评估结果。
> 市级代表性传承人传承情况经评估合格的，由市人民政府每年给予不低于三千元的传习补助；县级代表性传承人传承情况经评估合格的，由县（区）人民政府每年给予不低于二千元的传习补助。传习补助的具体标准由市、县（区）人民政府确定，并适时调整。

[第 6 条 · 传习补助下限 · 查看 Lean 形式化](宿州市非物质文化遗产保护规定.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 未评估合格时本项不返回法定下限。具体补助标准另定。 -/
def minimum (qualified municipal : Bool) : Option Nat :=
  if qualified then some (if municipal then 3000 else 2000) else none

def reaches (municipal : Bool) (yuan : Nat) : Prop :=
  ∃ n, minimum true municipal = some n ∧ n ≤ yuan

theorem level_difference (yuan : Nat) :
    (reaches false yuan ∧ ¬ reaches true yuan) ↔ 2000 ≤ yuan ∧ yuan ≤ 2999 := by
  simp [reaches, minimum]
  omega

example : minimum false true = none := by decide
example : minimum true false = some 2000 := by decide
example : minimum true true = some 3000 := by decide
```

</details>

### [宿州市高标准农田建设和保护促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c)

索引公布日 2023-11-27，施行日 2024-03-01。

> 第九条　县（区）人民政府农业农村、自然资源和规划、交通运输、水利、林业、电力等部门和单位，对高标准农田建设项目和项目区内的土地整理、农田水利、农田防护林、农田输配电、道路交通等涉农项目的规划、建设，应当相互协调。

[第 9 条 · 建设项目协调 · 查看 Lean 形式化](宿州市高标准农田建设和保护促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目协调。取县区部门和单位对建设项目及项目区涉农项目相互协调的程序职责，分别建模规划协调和建设协调。 -/
def dutiesRequireConstructionCoordinationCheck (planningCoordination constructionCoordination : Bool) : Bool :=
  planningCoordination && constructionCoordination

theorem dutiesRequireConstructionCoordination (planningCoordination constructionCoordination : Bool) :
    dutiesRequireConstructionCoordinationCheck planningCoordination constructionCoordination = true → constructionCoordination = true := by
  intro h
  simp only [dutiesRequireConstructionCoordinationCheck, Bool.and_eq_true] at h
  exact h.2

example : dutiesRequireConstructionCoordinationCheck true true = true := by decide

example : dutiesRequireConstructionCoordinationCheck true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [宿州市人民代表大会及其常务委员会立法程序规定](原文/宿州市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c25ed6f38) | 32 | [1](宿州市人民代表大会及其常务委员会立法程序规定.lean#L11) · [2](宿州市人民代表大会及其常务委员会立法程序规定.lean#L29) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 日数余量](条文补录001.lean#L14) · [第 17 条 · 报告报送要求](条文补录2401.lean#L24) · [第 18 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 过半数](条文补录101.lean#L26) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 23 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 24 条 · 期限余量](数值规则.lean#L11) · [第 25 条 · 日数余量](条文补录001.lean#L28) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L25) · [第 28 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L42) · [第 30 条 · 日数余量](条文补录001.lean#L42) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 32 条 · 何时开始施行](条文补录14201.lean#L14) |
| [宿州市优化营商环境条例](原文/宿州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 各级职责](条文补录701.lean#L14) · [第 7 条 · 各级职责](条文补录701.lean#L27) · [8](宿州市优化营商环境条例.lean#L11) · [第 9 条 · 分句条件义务](条文补录601.lean#L14) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 11 条 · 义务与禁止](条文补录601.lean#L27) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 办理程度核对](条文补录2501.lean#L13) · [第 15 条 · 适用语境与履行义务](条文补录14803.lean#L11) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L11) · [17](宿州市优化营商环境条例.lean#L33) · [第 18 条 · 并列义务](条文补录401.lean#L54) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [第 20 条 · 各级职责](条文补录701.lean#L40) · [第 21 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 22 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 23 条 · 何时开始施行](条文补录001.lean#L56) |
| [宿州市公共场所控制吸烟条例](原文/宿州市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e) | 12 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 4 条 · 周期办理](条文补录1201.lean#L13) · [第 5 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [6](宿州市公共场所控制吸烟条例.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L46) · [第 8 条 · 规定要求核对](条文补录1401.lean#L26) · [第 9 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 10 条 · 罚款区间](数值规则.lean#L24) · [第 11 条 · 罚款区间](条文补录001.lean#L69) · [第 12 条 · 何时开始施行](条文补录001.lean#L84) |
| [宿州市公园条例](原文/宿州市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L43) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 9 条 · 会同办理](条文补录1201.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L47) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 比例下限](条文补录101.lean#L55) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 16 条 · 及时办理](条文补录1201.lean#L39) · [第 17 条 · 禁止](行为规范001.lean#L51) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L55) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 26 条 · 禁止](行为规范001.lean#L59) · [第 27 条 · 义务](行为规范001.lean#L63) · [第 28 条 · 义务](行为规范001.lean#L67) · [29](宿州市公园条例.lean#L11) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L71) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 33 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 34 条 · 期限余量](数值规则.lean#L39) · [第 35 条 · 法律法规转致](条文补录1001.lean#L13) · [第 36 条 · 罚款上限](条文补录101.lean#L77) · [第 37 条 · 罚款区间](条文补录001.lean#L97) · [第 38 条 · 罚款区间](条文补录001.lean#L110) · [第 39 条 · 罚款区间](条文补录001.lean#L124) · [第 40 条 · 罚款区间](条文补录001.lean#L137) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 42 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 43 条 · 义务](行为规范001.lean#L75) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 45 条 · 何时开始施行](条文补录14201.lean#L28) |
| [宿州市农村垃圾治理条例](原文/宿州市农村垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域边界与适用事项比对](条文补录14802.lean#L11) · [第 3 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 4 条 · 并列义务](条文补录401.lean#L80) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 10 条 · 并列义务](条文补录401.lean#L93) · [第 11 条 · 日数余量](条文补录001.lean#L151) · [第 12 条 · 义务](行为规范001.lean#L82) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 14 条 · 数量下限](条文补录101.lean#L88) · [第 15 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 16 条 · 规划方案核对](条文补录1401.lean#L39) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 18 条 · 禁止](行为规范001.lean#L86) · [第 19 条 · 禁止](行为规范001.lean#L90) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 21 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 22 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [25](宿州市农村垃圾治理条例.lean#L11) · [第 26 条 · 可选办理方式](条文补录3101.lean#L40) · [第 27 条 · 分项义务](条文补录301.lean#L65) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 罚款区间](条文补录001.lean#L165) · [第 30 条 · 罚款区间](条文补录001.lean#L178) · [第 31 条 · 罚款上限](条文补录101.lean#L104) · [第 32 条 · 罚款区间](条文补录001.lean#L192) · [第 33 条 · 罚款区间](条文补录001.lean#L207) · [第 34 条 · 罚款区间](数值规则.lean#L52) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 38 条 · 何时开始施行](条文补录14201.lean#L42) |
| [宿州市城镇绿化条例](原文/宿州市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14202.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L97) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 6 条 · 主体权利行使](条文补录901.lean#L12) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L101) · [第 9 条 · 义务](行为规范001.lean#L105) · [第 10 条 · 禁止](行为规范001.lean#L109) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 比例下限](条文补录101.lean#L129) · [13](宿州市城镇绿化条例.lean#L11) · [第 14 条 · 比例下限](条文补录101.lean#L149) · [第 15 条 · 比例下限](条文补录101.lean#L165) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 19 条 · 工作日数余量](条文补录001.lean#L221) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 21 条 · 义务](行为规范001.lean#L113) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 24 条 · 禁止](行为规范001.lean#L117) · [第 25 条 · 期限余量](数值规则.lean#L65) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 28 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 29 条 · 条件义务](条文补录401.lean#L106) · [30](宿州市城镇绿化条例.lean#L46) · [第 31 条 · 禁止行为](条文补录001.lean#L237) · [第 32 条 · 义务](行为规范001.lean#L121) · [第 33 条 · 义务](行为规范001.lean#L125) · [第 34 条 · 日数余量](条文补录001.lean#L260) · [第 35 条 · 罚款区间](条文补录001.lean#L274) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 37 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 38 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L129) · [第 40 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 41 条 · 何时开始施行](条文补录14201.lean#L70) |
| [宿州市市容治理条例](原文/宿州市市容治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](宿州市市容治理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 开展活动](条文补录1701.lean#L38) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L151) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 11 条 · 办理程度核对](条文补录2501.lean#L39) · [第 12 条 · 两项禁止](条文补录601.lean#L79) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 两项禁止](条文补录601.lean#L92) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [第 19 条 · 办理程度核对](条文补录2501.lean#L52) · [第 20 条 · 及时办理](条文补录1201.lean#L52) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 22 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 23 条 · 依规办理核对](条文补录3801.lean#L12) · [第 24 条 · 普遍义务](条文补录701.lean#L79) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 27 条 · 政策表述与方式](条文补录1901.lean#L69) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 29 条 · 办理程度核对](条文补录2501.lean#L65) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 31 条 · 并列义务](条文补录401.lean#L171) · [第 32 条 · 并列行为核对](条文补录2301.lean#L26) · [第 33 条 · 日数余量](条文补录001.lean#L308) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 35 条 · 罚款区间](数值规则.lean#L83) · [第 36 条 · 罚款区间](条文补录001.lean#L322) · [第 37 条 · 责令事项核对](条文补录2601.lean#L26) · [第 38 条 · 罚款区间](条文补录001.lean#L335) · [第 39 条 · 义务](行为规范001.lean#L155) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 43 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 44 条 · 何时开始施行](条文补录14201.lean#L84) |
| [宿州市文明行为促进条例](原文/宿州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L115) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L162) · [第 8 条 · 办理程度核对](条文补录2501.lean#L78) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 10 条 · 义务](行为规范001.lean#L166) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L46) · [12](宿州市文明行为促进条例.lean#L11) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 15 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [21](宿州市文明行为促进条例.lean#L37) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 24 条 · 加强工作](条文补录1701.lean#L51) · [第 25 条 · 加强工作](条文补录1701.lean#L64) · [第 26 条 · 并列两项任务](条文补录1101.lean#L65) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 29 条 · 公示公开要求](条文补录2401.lean#L37) · [第 30 条 · 义务](行为规范001.lean#L170) · [第 31 条 · 并列两项任务](条文补录1101.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L174) · [第 33 条 · 义务](行为规范001.lean#L178) · [第 34 条 · 义务](行为规范001.lean#L182) · [第 35 条 · 义务](行为规范001.lean#L186) · [第 36 条 · 义务](行为规范001.lean#L190) · [第 37 条 · 并列两项任务](条文补录1101.lean#L91) · [第 38 条 · 并列行为核对](条文补录2301.lean#L40) · [第 39 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 41 条 · 责令事项核对](条文补录2601.lean#L40) · [第 42 条 · 任一情形](条文补录001.lean#L348) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 44 条 · 何时开始施行](条文补录14201.lean#L98) |
| [宿州市淮海战役红色资源保护条例](原文/宿州市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L132) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [5](宿州市淮海战役红色资源保护条例.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 组织开展活动](条文补录1701.lean#L77) · [第 11 条 · 普遍禁止](条文补录701.lean#L105) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 13 条 · 组织活动](条文补录1701.lean#L90) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 16 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 19 条 · 分项义务](条文补录301.lean#L148) · [第 20 条 · 并列原则核对](条文补录1401.lean#L52) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 22 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 24 条 · 鼓励事项](条文补录1501.lean#L40) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 26 条 · 层级履行核对](条文补录4701.lean#L43) · [第 27 条 · 鼓励事项](条文补录1501.lean#L54) · [第 28 条 · 鼓励事项](条文补录1501.lean#L68) · [第 29 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 30 条 · 鼓励事项](条文补录1501.lean#L82) · [第 31 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 32 条 · 推动职责核对](条文补录2801.lean#L26) · [第 33 条 · 并列三项任务](条文补录1101.lean#L104) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 40 条 · 并列三项任务](条文补录1101.lean#L117) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 42 条 · 并列两项任务](条文补录1101.lean#L130) · [第 43 条 · 法律法规转致](条文补录1001.lean#L78) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 45 条 · 何时开始施行](条文补录001.lean#L365) |
| [宿州市砀山酥梨产业发展条例](原文/宿州市砀山酥梨产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L169) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L197) · [第 6 条 · 义务](行为规范001.lean#L201) · [第 7 条 · 并列三项任务](条文补录1101.lean#L143) · [第 8 条 · 并列两项任务](条文补录1101.lean#L156) · [第 9 条 · 义务](行为规范001.lean#L205) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [12](宿州市砀山酥梨产业发展条例.lean#L11) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 义务](行为规范001.lean#L209) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 16 条 · 并列三项任务](条文补录1101.lean#L169) · [第 17 条 · 义务](行为规范001.lean#L213) · [第 18 条 · 义务](行为规范001.lean#L217) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 21 条 · 并列三项任务](条文补录1101.lean#L182) · [第 22 条 · 并列两项任务](条文补录1101.lean#L195) · [第 23 条 · 何时开始施行](条文补录001.lean#L378) |
| [宿州市符离集烧鸡保护与发展条例](原文/宿州市符离集烧鸡保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L185) · [第 3 条 · 加强工作](条文补录1701.lean#L103) · [第 4 条 · 义务](行为规范001.lean#L224) · [第 5 条 · 条件义务](条文补录401.lean#L184) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [7](宿州市符离集烧鸡保护与发展条例.lean#L11) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) · [10](宿州市符离集烧鸡保护与发展条例.lean#L31) · [第 11 条 · 加强工作](条文补录1701.lean#L116) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 13 条 · 清单义务适用](条文补录2001.lean#L13) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 16 条 · 并列三项任务](条文补录1101.lean#L208) · [第 17 条 · 义务](行为规范001.lean#L228) · [第 18 条 · 并列两项任务](条文补录1101.lean#L221) · [19](施行日期.lean#L1) |
| [宿州市非物质文化遗产保护规定](原文/宿州市非物质文化遗产保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L241) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 并列义务](条文补录401.lean#L223) · [第 5 条 · 依规办理核对](条文补录3801.lean#L26) · [6](宿州市非物质文化遗产保护规定.lean#L12) · [第 7 条 · 并列义务](条文补录401.lean#L236) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [第 12 条 · 清单义务适用](条文补录2001.lean#L41) · [第 13 条 · 清单义务适用](条文补录2001.lean#L55) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 分句条件义务](条文补录601.lean#L170) · [第 16 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 17 条 · 何时开始施行](条文补录14201.lean#L126) |
| [宿州市高标准农田建设和保护促进条例](原文/宿州市高标准农田建设和保护促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L275) · [第 3 条 · 并列三项任务](条文补录1101.lean#L247) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 6 条 · 按项核对可选方式](条文补录9301.lean#L114) · [第 7 条 · 阶段义务](条文补录501.lean#L67) · [第 8 条 · 并列行为核对](条文补录2301.lean#L68) · [9](宿州市高标准农田建设和保护促进条例.lean#L11) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 11 条 · 义务](行为规范001.lean#L250) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 13 条 · 办理管理主体](条文补录2201.lean#L51) · [第 14 条 · 可选行为记录](条文补录9901.lean#L31) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 16 条 · 禁止行为](条文补录001.lean#L532) · [第 17 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 19 条 · 罚款区间](数值规则.lean#L125) · [第 20 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 21 条 · 何时开始施行](条文补录001.lean#L552) |
| [宿州市制止餐饮浪费行为条例](原文/宿州市制止餐饮浪费行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L83) · [第 3 条 · 结合关系核对](条文补录2701.lean#L12) · [第 4 条 · 并列四项任务](条文补录1101.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 义务](行为规范001.lean#L24) · [第 14 条 · 义务](行为规范001.lean#L28) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 16 条 · 两项禁止](条文补录601.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L32) · [第 18 条 · 义务](行为规范001.lean#L36) · [第 19 条 · 鼓励事项](条文补录1501.lean#L12) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [第 23 条 · 并列两项任务](条文补录1101.lean#L26) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 26 条 · 责令事项核对](条文补录2601.lean#L12) · [第 27 条 · 倍数罚款](条文补录101.lean#L115) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L56) |
| [宿州市夹沟香稻米保护条例](原文/宿州市夹沟香稻米保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L99) · [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L136) · [第 5 条 · 并列义务](条文补录401.lean#L119) · [第 6 条 · 加强工作](条文补录1701.lean#L25) · [第 7 条 · 并列义务](条文补录401.lean#L132) · [第 8 条 · 普遍禁止](条文补录701.lean#L66) · [第 9 条 · 义务](行为规范001.lean#L140) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 11 条 · 义务](行为规范001.lean#L144) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 13 条 · 并列两项任务](条文补录1101.lean#L39) · [第 14 条 · 并列义务](条文补录401.lean#L145) · [第 15 条 · 并列三项任务](条文补录1101.lean#L52) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 18 条 · 何时开始施行](条文补录001.lean#L295) |
| [宿州市采石场修复条例](原文/宿州市采石场修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L202) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 条件义务](条文补录401.lean#L197) · [第 6 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 7 条 · 分句条件义务](条文补录601.lean#L131) · [第 8 条 · 分项义务](条文补录301.lean#L219) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 14 条 · 条件义务](条文补录401.lean#L210) · [第 15 条 · 主体许可行为](条文补录901.lean#L25) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 19 条 · 罚款区间](数值规则.lean#L96) · [第 20 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 21 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 24 条 · 何时开始施行](条文补录14201.lean#L112) |
| [宿州市饮用水水源地保护条例](原文/宿州市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L257) · [第 3 条 · 加强工作](条文补录1701.lean#L129) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [第 9 条 · 开展活动](条文补录1701.lean#L142) · [第 10 条 · 义务](行为规范001.lean#L235) · [第 11 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 13 条 · 义务](行为规范001.lean#L239) · [第 14 条 · 办理程度核对](条文补录2501.lean#L117) · [第 15 条 · 层级履行核对](条文补录4701.lean#L58) · [第 16 条 · 并列两项任务](条文补录1101.lean#L234) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 并列义务](条文补录401.lean#L249) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 20 条 · 并列公开核对](条文补录2301.lean#L54) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 22 条 · 义务](行为规范001.lean#L243) · [第 23 条 · 禁止行为](条文补录001.lean#L391) · [第 24 条 · 禁止行为](条文补录001.lean#L412) · [第 25 条 · 禁止行为](条文补录001.lean#L432) · [第 26 条 · 禁止行为](条文补录001.lean#L449) · [第 27 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 28 条 · 禁止行为](条文补录001.lean#L465) · [第 29 条 · 制定编制主体](条文补录2201.lean#L38) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 32 条 · 阶段义务](条文补录501.lean#L54) · [第 33 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 34 条 · 立即办理](条文补录1201.lean#L78) · [第 35 条 · 罚款区间](条文补录001.lean#L480) · [第 36 条 · 倍数罚款](条文补录101.lean#L178) · [第 37 条 · 罚款区间](条文补录001.lean#L493) · [第 38 条 · 罚款区间](条文补录001.lean#L506) · [第 39 条 · 罚款区间](数值规则.lean#L112) · [第 40 条 · 罚款区间](条文补录001.lean#L519) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 42 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 44 条 · 何时开始施行](条文补录14201.lean#L140) |
| [宿州市生活垃圾分类管理办法](原文/宿州市生活垃圾分类管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c78ed5b61066) | 待核 | [原文第 26 行](原文/宿州市生活垃圾分类管理办法.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L8) |
