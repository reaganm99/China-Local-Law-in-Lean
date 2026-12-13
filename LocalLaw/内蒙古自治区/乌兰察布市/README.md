# 乌兰察布市地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 427 / 427 个可计条号，其中 416 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [乌兰察布市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989)

按索引 2024-06-11 公布版本，2024-06-11 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](乌兰察布市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [乌兰察布市农用地膜污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5)

索引公布日 2026-06-09，施行日 2026-08-15。

> 第六条　禁止生产、销售、使用国家明令禁止或者不符合强制性国家标准的地膜。

[第 6 条 · 地膜生产、销售和使用 · 查看 Lean 形式化](乌兰察布市农用地膜污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地膜生产、销售和使用。国家明令禁止或违反强制性国家标准即触发禁令。 -/
def filmActivityProhibited (expresslyBanned meetsMandatoryStandard : Bool) : Bool :=
  expresslyBanned || !meetsMandatoryStandard

theorem explicitBanSuffices (meetsMandatoryStandard : Bool) :
    filmActivityProhibited true meetsMandatoryStandard = true := rfl

example : filmActivityProhibited false false = true := rfl
example : filmActivityProhibited false true = false := rfl
```

</details>

### [乌兰察布市城乡规划管理条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65)

索引公布日 2024-08-07，施行日 2024-08-07。

> 第十三条　城市总体规划、镇总体规划的内容应当包括：城市、镇的空间结构、发展布局，生态空间，功能分区，用地布局，综合交通体系，禁止、限制和适宜建设的地域范围，各类专项规划等。
> 规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、生态及环境保护、自然与历史文化遗产保护以及防灾减灾等内容，应当作为城市总体规划、镇总体规划的强制性内容。

[第 13 条 · 总体规划强制性内容 · 查看 Lean 形式化](乌兰察布市城乡规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总体规划强制性内容。城市和镇总体规划均应纳入列举的八组强制性内容 -/
inductive OverallPlan
  | city | town
  deriving DecidableEq

inductive MandatoryTopic
  | planningBoundary | constructionLandScale | publicFacilities
  | waterSources | farmlandAndGreenSpace | ecologicalProtection
  | culturalAndNaturalHeritage | disasterReduction
  deriving DecidableEq

def listedMandatoryTopics (_plan : OverallPlan) : List MandatoryTopic :=
  [.planningBoundary, .constructionLandScale, .publicFacilities,
   .waterSources, .farmlandAndGreenSpace, .ecologicalProtection,
   .culturalAndNaturalHeritage, .disasterReduction]

theorem mandatoryIncludesFacilitiesAndDisaster (plan : OverallPlan) :
    MandatoryTopic.publicFacilities ∈ listedMandatoryTopics plan ∧
    MandatoryTopic.disasterReduction ∈ listedMandatoryTopics plan := by
  cases plan <;> decide

def coversListedTopics (plan : OverallPlan) (topics : List MandatoryTopic) : Bool :=
  (listedMandatoryTopics plan).all topics.contains

example : coversListedTopics .city (listedMandatoryTopics .city) = true := by decide
example : coversListedTopics .town [.planningBoundary, .publicFacilities] = false := by decide
```

</details>

> 第二十五条　以出让方式取得国有土地使用权的建设项目，建设单位在取得建设项目的批准、核准、备案文件和签订国有土地使用权出让合同后，向市、旗县人民政府城乡规划行政主管部门申请领取建设用地规划许可证。
> 市、旗县人民政府城乡规划行政主管部门不得在建设用地规划许可证中，擅自改变作为国有土地使用权出让合同组成部分的规划条件。

[第 25 条 · 出让项目申请建设用地规划许可证 · 查看 Lean 形式化](乌兰察布市城乡规划管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出让项目申请建设用地规划许可证。对已通过出让取得国有土地使用权的建设项目，申请前须取得适用的批准、核准或备案文件并签订出让合同 -/
inductive ProjectRecord
  | approval | verification | filing

def hasApplicationPrerequisites (record : Option ProjectRecord) (contractSigned : Bool) :
    Bool :=
  record.isSome && contractSigned

theorem unsignedContractBlocksApplication (record : ProjectRecord) :
    hasApplicationPrerequisites (some record) false = false := by
  rfl

example : hasApplicationPrerequisites (some .filing) true = true := by decide
example : hasApplicationPrerequisites none true = false := by decide
```

</details>

### [乌兰察布市城市园林绿化条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0)

索引公布日 2021-08-18，施行日 2021-10-01。

> 第十九条　鼓励、推广和发展多种形式的立体绿化、利用城市地下空间顶板进行绿化，建设符合标准的林荫停车场和设施完善的城市生态廊道以及绿道。

[第 19 条 · 鼓励推广的绿化形式 · 查看 Lean 形式化](乌兰察布市城市园林绿化条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励推广的绿化形式。涵盖多种立体绿化、地下空间顶板绿化、符合标准的林荫停车场、设施完善的城市生态廊道和绿道 -/
inductive GreeningProject where
  | vertical | undergroundRoof | shadedParking (meetsStandards : Bool)
  | ecologicalCorridor (completeFacilities : Bool) | greenway

def promotedGreening : GreeningProject → Bool
  | .vertical | .undergroundRoof | .greenway => true
  | .shadedParking meetsStandards => meetsStandards
  | .ecologicalCorridor completeFacilities => completeFacilities

theorem shadedParkingNeedsStandards (meetsStandards : Bool) :
    promotedGreening (.shadedParking meetsStandards) = true ↔ meetsStandards = true :=
  Iff.rfl

example : promotedGreening .undergroundRoof = true := rfl
example : promotedGreening (.shadedParking false) = false := rfl
```

</details>

> 第二十四条　划入森林资源管理范围内的城市园林绿地占用和临时占用手续，按林业用地报批。

[第 24 条 · 森林资源管理范围内的城市园林绿地 · 查看 Lean 形式化](乌兰察布市城市园林绿化条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林资源管理范围内的城市园林绿地。永久或临时占用均按林业用地报批 -/
inductive GreenLandUse where
  | occupy | occupyTemporarily

def forestLandApproval (insideForestManagement : Bool) : GreenLandUse → Bool
  | .occupy | .occupyTemporarily => insideForestManagement

theorem temporaryForestApproval :
    forestLandApproval true .occupyTemporarily = true := rfl

example : forestLandApproval true .occupy = true := rfl
example : forestLandApproval false .occupyTemporarily = false := rfl
```

</details>

> 第四十条　违反本条例第十四条规定，建设单位未按照城市园林绿化工程设计方案施工，责令停止施工，限期改正或者采取其他补救措施。

[第 40 条 · 未按园林绿化设计方案施工 · 查看 Lean 形式化](乌兰察布市城市园林绿化条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未按园林绿化设计方案施工。建设单位违反第十四条时，责令停止施工并限期改正或者采取其他补救措施 -/
inductive DesignViolationFollowUp where
  | correctByDeadline | otherRemedy

def article40Order (constructionUnit : Bool) (followsDesign : Bool)
    (followUp : DesignViolationFollowUp) : Option (Bool × DesignViolationFollowUp) :=
  if constructionUnit && !followsDesign then some (true, followUp) else none

theorem stopAndFollowUp (followUp : DesignViolationFollowUp) :
    article40Order true false followUp = some (true, followUp) := rfl

example : article40Order true false .otherRemedy = some (true, .otherRemedy) := rfl
example : article40Order true true .correctByDeadline = none := rfl
```

</details>

> 第四十一条　违反本条例第十五条规定，建设单位在主体工程竣工后的第一个绿化季节内未完成附属园林绿化的，责令限期改正，处绿化工程造价百分之五以上百分之十以下罚款。

[第 41 条 · 逾期未完成附属绿化的罚款幅度 · 查看 Lean 形式化](乌兰察布市城市园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未完成附属绿化的罚款幅度。违反第十五条且在主体工程竣工后的第一个绿化季节内未完成时，罚款为绿化工程造价的百分之五至十 -/
def lateGreeningFine (violatesArticle15 finishedInFirstSeason : Bool)
    (cost fine : Nat) : Prop :=
  violatesArticle15 = true ∧ finishedInFirstSeason = false ∧
    5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost

theorem lateGreeningFineRange (cost fine : Nat) :
    lateGreeningFine true false cost fine ↔
      5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost := by
  simp [lateGreeningFine]

example : lateGreeningFine true false 10000 500 := by
  unfold lateGreeningFine
  decide

example : ¬ lateGreeningFine true false 10000 1001 := by
  unfold lateGreeningFine
  decide
```

</details>

> 第四十二条　违反本条例第二十二条、第二十三条第一款规定，擅自侵占城市园林绿地，转让、买卖、抵押、租赁、置换城市园林绿地，在城市绿地内进行与绿地保护管理无关的建设或者占用绿地的活动，责令停止违法行为，限期改正，处所占土地价值三倍罚款。

[第 42 条 · 擅自侵占、处分和违规利用城市园林绿地 · 查看 Lean 形式化](乌兰察布市城市园林绿化条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自侵占、处分和违规利用城市园林绿地。对符合条文条件的所列违规行为责令停止、限期改正并处所占土地价值三倍罚款 -/
inductive GreenLandViolation where
  | encroachment | transfer | sale | mortgage | lease | exchange
  | unrelatedConstruction | landOccupyingActivity

structure GreenLandOrder where
  stopViolation : Bool
  correctByDeadline : Bool
  fine : Nat
  deriving DecidableEq

def article42Order (violation : Option GreenLandViolation)
    (occupiedValue : Nat) : Option GreenLandOrder :=
  violation.map fun _ => ⟨true, true, 3 * occupiedValue⟩

theorem mortgageFine (occupiedValue : Nat) :
    article42Order (some .mortgage) occupiedValue =
      some ⟨true, true, 3 * occupiedValue⟩ := rfl

example : article42Order (some .lease) 100 = some ⟨true, true, 300⟩ := rfl
example : article42Order none 100 = none := rfl
```

</details>

> 第四十三条　违反本条例第二十三条第二款、第三款规定，临时占用城市园林绿地期满不退还或者临时占用未办理延长审批手续的，责令限期改正，退还绿地，恢复绿地原状，处每平方米2000元罚款。

[第 43 条 · 临时占用绿地违规的单位面积罚款 · 查看 Lean 形式化](乌兰察布市城市园林绿化条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时占用绿地违规的单位面积罚款。在违反所引两款规定的范围内，期满不退还或者临时占用未办理延长审批手续时，每平方米罚款二千元 -/
def temporaryOccupationFine (violatesReferencedParagraphs notReturnedOnExpiry
    missingExtensionApproval : Bool) (areaInSquareMeters : Nat) : Option Nat :=
  if violatesReferencedParagraphs && (notReturnedOnExpiry || missingExtensionApproval) then
    some (2000 * areaInSquareMeters)
  else
    none

theorem temporaryOccupationFineWhenNotReturned (missingApproval : Bool) (area : Nat) :
    temporaryOccupationFine true true missingApproval area = some (2000 * area) := by
  simp [temporaryOccupationFine]

example : temporaryOccupationFine true false true 3 = some 6000 := by decide
example : temporaryOccupationFine true false false 3 = none := by decide
```

</details>

### [乌兰察布市城镇生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十九条　旗县所在地镇人民政府、街道办事处根据需要可以通过招募志愿者或者向第三方购买服务等方式，设立生活垃圾分类督导员，宣传生活垃圾分类知识，指导、督促居民开展生活垃圾分类投放。

[第 19 条 · 生活垃圾分类督导员的设立 · 查看 Lean 形式化](乌兰察布市城镇生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类督导员的设立。在有需要时，旗县所在地镇人民政府或街道办事处可以通过招募志愿者或向第三方购买服务设立督导员 -/
def listedAppointmentRoute (countySeatTown street needs volunteers purchasedService : Bool) : Bool :=
  (countySeatTown || street) && needs && (volunteers || purchasedService)

theorem streetPurchaseMayAppoint :
    listedAppointmentRoute false true true false true = true := by decide

example : listedAppointmentRoute true false true true false = true := by decide
example : listedAppointmentRoute false true false true true = false := by decide
```

</details>

> 第三十条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区城乡生活垃圾管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 30 条 · 已有具体处罚规定时的适用 · 查看 Lean 形式化](乌兰察布市城镇生活垃圾分类管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有具体处罚规定时的适用。违反本条例且有关法律法规已作出具体处罚规定时，从该具体规定 -/
def deferToExistingPenalty (localViolation concretePenaltyInOtherLaw : Bool) : Bool :=
  localViolation && concretePenaltyInOtherLaw

theorem concretePenaltyRequiresViolation (concretePenalty : Bool) :
    deferToExistingPenalty false concretePenalty = false := rfl

example : deferToExistingPenalty true true = true := by decide
example : deferToExistingPenalty true false = false := by decide
```

</details>

### [乌兰察布市岱海黄旗海保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十六条　两湖保护主管机构应当会同市人民政府生态环境主管部门，加强湖泊水质状况监测，监测结果及时报告当地人民政府，对发现的问题应当及时治理。

[第 16 条 · 两湖湖泊水质监测 · 查看 Lean 形式化](乌兰察布市岱海黄旗海保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两湖湖泊水质监测。监测结果须及时报告，发现问题须及时治理 -/
def monitoringFollowup (resultAvailable problemFound timelyReport timelyRemediation : Bool) : Bool :=
  (!resultAvailable || timelyReport) && (!problemFound || timelyRemediation)

theorem reportAndRemediateWhenBothTriggered (reported remedied : Bool) :
    monitoringFollowup true true reported remedied = (reported && remedied) := rfl

example : monitoringFollowup true false true false = true := by decide
example : monitoringFollowup true true true false = false := by decide
```

</details>

> 第十九条　两湖保护主管机构应当在两湖流域划定禁采区，经市人民政府批准后实施，在禁采区禁止采砂石、取土。

[第 19 条 · 两湖流域禁采区 · 查看 Lean 形式化](乌兰察布市岱海黄旗海保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两湖流域禁采区。市政府批准后实施禁采区，区内禁止采砂石和取土 -/
def extractionProhibited (designated approved sandOrGravel soil : Bool) : Bool :=
  designated && approved && (sandOrGravel || soil)

theorem approvedZoneProhibitsSoilRemoval (sandOrGravel : Bool) :
    extractionProhibited true true sandOrGravel true = true := by
  cases sandOrGravel <;> decide

example : extractionProhibited true true true false = true := by decide
example : extractionProhibited true false false true = false := by decide
```

</details>

> 第二十三条　在两湖流域禁止使用高毒、高残留农药，推广使用有机肥和高效、低毒、低残留、易降解的农药，推行精确施肥、配方施肥等科学施肥技术，鼓励使用生物农药和采用病虫害综合防治技术，推行农业清洁生产和农村清洁工程，加强对流域耕地的化肥、农药使用总量监管，防止流域水体污染。

[第 23 条 · 禁用及行政监管 · 查看 Lean 形式化](乌兰察布市岱海黄旗海保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁用及行政监管。两湖流域禁止使用高毒、高残留农药，并加强耕地肥药使用总量监管。 -/
def basinPesticideBan23 (twoLakeBasin pesticideUse highlyToxic highResidue : Bool) : Bool := twoLakeBasin && pesticideUse && (highlyToxic || highResidue)
theorem basinPesticideBan23Positive : basinPesticideBan23 true true false true = true := rfl
example : basinPesticideBan23 true true false true = true := rfl
example : basinPesticideBan23 false true true true = false := rfl
def agriculturalTotalsOversight23 (inBasin cropland fertilizer pesticide : Bool) : Bool :=
  inBasin && cropland && (fertilizer || pesticide)
example : agriculturalTotalsOversight23 true true true false = true := rfl
example : agriculturalTotalsOversight23 true false false true = false := rfl
```

</details>

### [乌兰察布市治理货物运输车辆超限超载条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014)

索引公布日 2025-12-10，施行日 2026-01-01。

> 第七条　市、旗县级人民政府交通运输、公安、发展改革、工业和信息化、市场监督管理等有关部门应当依据有关规定将货物运输源头单位、货物运输经营者、货物运输车辆所有人、驾驶人等的违法超限超载行为纳入信用管理体系。

[第 7 条 · 信用管理范围 · 查看 Lean 形式化](乌兰察布市治理货物运输车辆超限超载条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用管理范围。对条文列举主体的违法超限或超载行为，有关部门依据有关规定纳入信用管理。 -/
def creditManagementCovered (listedParty unlawfulOverlimit unlawfulOverload : Bool) : Bool :=
  listedParty && (unlawfulOverlimit || unlawfulOverload)

theorem listedIllegalOverloadCovered (unlawfulOverlimit : Bool) :
    creditManagementCovered true unlawfulOverlimit true = true := by
  cases unlawfulOverlimit <;> decide

example : creditManagementCovered true true false = true := by decide
example : creditManagementCovered true false false = false := by decide
example : creditManagementCovered false true true = false := by decide
```

</details>

> 第十三条　货物运输经营者应当落实安全生产主体责任，遵守下列规定：
> （一）对所属货物运输车辆驾驶人进行安全知识培训考核，提供检验合格的车辆开展运输经营活动；
> （二）按照国家标准或者行业标准规定的车辆允许限值装载、配载货物；
> （三）不得聘用未取得从业资格证的货物运输车辆驾驶人，不得指使、强令货物运输车辆驾驶人超限超载运输货物；
> （四）发现货物运输源头单位不履行安全生产义务或者存在安全问题的，及时告知有关部门；
> （五）对所属货物运输车辆装载及运行情况全过程监控；
> （六）法律、法规规定的其他义务。

[第 13 条 · 第（二）、（三）项 · 查看 Lean 形式化](乌兰察布市治理货物运输车辆超限超载条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）、（三）项。按适用标准的车辆允许限值装载、配载，且不得聘用未取得从业资格证的驾驶人或指使、强令其超限超载运输。 -/
def loadingAndDriverRequirements
    (load limit : Nat) (hiredUnqualified directedOrCompelled : Bool) : Bool :=
  decide (load ≤ limit) && !hiredUnqualified && !directedOrCompelled

theorem directingOrCompellingFails (load limit : Nat) (hiredUnqualified : Bool) :
    loadingAndDriverRequirements load limit hiredUnqualified true = false := by
  simp [loadingAndDriverRequirements]

example : loadingAndDriverRequirements 18 18 false false = true := by decide
example : loadingAndDriverRequirements 19 18 false false = false := by decide
example : loadingAndDriverRequirements 18 18 true false = false := by decide
```

</details>

> 第二十八条　本条例自2026年1月1日起施行。

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [乌兰察布市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b)

索引公布日 2025-10-11，施行日 2025-10-11。

> 第八条　同一个物业管理区域内的业主大会会议筹备组，由业主、建设单位、苏木乡镇人民政府、街道办事处和嘎查村民委员会、社区居民委员会的代表组成，筹备组成员人数应为单数，其中业主代表人数不低于总人数的一半，筹备组组长由苏木乡镇人民政府、街道办事处代表担任。

[第 8 条 · 业主大会会议筹备组组成 · 查看 Lean 形式化](乌兰察布市物业管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会会议筹备组组成。组员涵盖所列来源，人数为奇数，业主不少于一半，组长来自苏木乡镇政府或街道办事处 -/
inductive PreparatoryRepresentative where
  | owner | developer | township | subdistrict | village | community
  deriving DecidableEq

def compliantPreparatoryGroup (members : List PreparatoryRepresentative)
    (leader : PreparatoryRepresentative) : Prop :=
  let owners := (members.filter (· == .owner)).length
  2 * owners ≥ members.length ∧ members.length % 2 = 1 ∧
  .owner ∈ members ∧ .developer ∈ members ∧
  (.township ∈ members ∨ .subdistrict ∈ members) ∧
  (.village ∈ members ∨ .community ∈ members) ∧
  leader ∈ members ∧ (leader = .township ∨ leader = .subdistrict)

theorem ownersStrictMajority {members : List PreparatoryRepresentative}
    {leader : PreparatoryRepresentative} (h : compliantPreparatoryGroup members leader) :
    members.length < 2 * (members.filter (· == .owner)).length := by
  have half := h.1
  have odd := h.2.1
  omega

example : compliantPreparatoryGroup
    [.owner,.owner,.owner,.developer,.township,.village,.owner] .township := by
  unfold compliantPreparatoryGroup
  decide
example : ¬ compliantPreparatoryGroup
    [.owner,.owner,.owner,.developer,.township,.village,.owner] .developer := by
  unfold compliantPreparatoryGroup
  decide
```

</details>

> 第十二条　不具备成立业主大会条件，或者具备成立业主大会条件但未成立业主大会、业主大会成立后未能选举产生业主委员会的住宅小区，经物业项目所在地苏木乡镇人民政府、街道办事处指导后仍不能成立业主大会和选举产生业主委员会的，苏木乡镇人民政府、街道办事处应当组织嘎查村民委员会、社区居民委员会、业主组建物业管理委员会，临时履行业主委员会职责，推动符合条件的住宅小区成立业主大会，选举产生业主委员会。

[第 12 条 · 住宅小区临时物业治理 · 查看 Lean 形式化](乌兰察布市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区临时物业治理。业主大会和业主委员会组建障碍经属地指导仍未解决时，属地政府或街道办应组织组建物业管理委员会。 -/
def temporaryOrganizingDuty (lacksConditions assemblyMissing committeeElectionFailed
    guided remainsUnresolved : Bool) : Bool :=
  (lacksConditions || assemblyMissing || committeeElectionFailed) && guided && remainsUnresolved

theorem temporaryOrganizingDuty_iff (a b c d e : Bool) :
    temporaryOrganizingDuty a b c d e = true ↔
      (a = true ∨ b = true ∨ c = true) ∧ d = true ∧ e = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

example : temporaryOrganizingDuty false false true true true = true := by decide
example : temporaryOrganizingDuty true false false true false = false := by decide
```

</details>

> 第三十六条　单体楼或者未列入改造计划以及未推行物业管理的老旧住宅小区，由嘎查村民委员会、社区居民委员会组织实施物业管理，也可以由物业服务人在承接非住宅物业项目或者新建住宅物业项目时同时接管。

[第 36 条 · 单体楼和特定老旧住宅小区的物业管理 · 查看 Lean 形式化](乌兰察布市物业管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单体楼和特定老旧住宅小区的物业管理。单体楼或未纳入改造计划且未推行物业管理的老旧住宅小区适用所在村居组织实施物业管理的规定。 -/
def communityOrganizationScope (standalone oldCompound onRenovationPlan hasManagement : Bool) :
    Bool :=
  standalone || (oldCompound && !onRenovationPlan && !hasManagement)

theorem communityOrganizationScope_iff (a b c d : Bool) :
    communityOrganizationScope a b c d = true ↔
      a = true ∨ (b = true ∧ c = false ∧ d = false) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

example : communityOrganizationScope false true false false = true := by decide
example : communityOrganizationScope false true true false = false := by decide
```

</details>

### [乌兰察布市粉尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第二十二条　市人民政府会同呼和浩特市、包头市、鄂尔多斯市人民政府，建立重污染天气应急联动机制，及时通报预警和应急响应有关信息，加强区域预警联动，在重污染天气时段同步实施联合应对措施。

[第 22 条 · 重污染天气时段的联合应对 · 查看 Lean 形式化](乌兰察布市粉尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气时段的联合应对。本市政府与所列政府在重污染天气时段同步实施联合应对措施。 -/
inductive PartnerCity where
  | hohhot | baotou | ordos | other

def regionalPartner : PartnerCity → Bool
  | .hohhot | .baotou | .ordos => true
  | .other => false

def synchronizedResponseApplies (partner : PartnerCity) (heavyPollutionPeriod : Bool) : Bool :=
  regionalPartner partner && heavyPollutionPeriod

theorem jointResponseDuringHeavyPollution (partner : PartnerCity) (heavyPollutionPeriod : Bool) :
    synchronizedResponseApplies partner heavyPollutionPeriod = true ↔
      (partner = .hohhot ∨ partner = .baotou ∨ partner = .ordos) ∧ heavyPollutionPeriod = true := by
  cases partner <;> cases heavyPollutionPeriod <;>
    simp [synchronizedResponseApplies, regionalPartner]

example : synchronizedResponseApplies .ordos true = true := rfl
example : synchronizedResponseApplies .baotou false = false := rfl
example : synchronizedResponseApplies .other true = false := rfl
```

</details>

> 第二十三条　本市与呼和浩特市、包头市、鄂尔多斯市共同推动区域污染防治科研合作，组织开展区域污染成因、溯源和防治政策、标准、措施等重大问题的联合研究，推动污染防治技术成果共享，加强技术交流和联合培训，提高区域污染防治水平。

[第 23 条 · 全文 · 查看 Lean 形式化](乌兰察布市粉尘污染防治条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市与所列三市开展污染防治联合研究、成果共享、技术交流及联合培训。 -/
def regionalDustCooperation23 (hohhot baotou ordos jointResearch resultSharing exchange jointTraining : Bool) : Bool := (hohhot || baotou || ordos) && (jointResearch || resultSharing || exchange || jointTraining)
theorem regionalDustCooperation23Positive : regionalDustCooperation23 false true false false true false false = true := rfl
example : regionalDustCooperation23 false true false false true false false = true := rfl
example : regionalDustCooperation23 false false false true true true true = false := rfl
```

</details>

> 第二十四条　本市与呼和浩特市、包头市、鄂尔多斯市共同建立大气环境质量信息共享平台，实现污染源、环境空气质量监测与预报、气象观测、企业环境征信等信息的区域共享。

[第 24 条 · 平台列举的信息共享范围 · 查看 Lean 形式化](乌兰察布市粉尘污染防治条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平台列举的信息共享范围。本市与三市共同建立平台，并实现本条所列信息的区域共享。 -/
inductive SharedInformation where
  | pollutionSources | airQualityMonitoringAndForecasts | meteorologicalObservations
  | corporateEnvironmentalCredit | other

def listedSharedInformation : SharedInformation → Bool
  | .pollutionSources | .airQualityMonitoringAndForecasts | .meteorologicalObservations
  | .corporateEnvironmentalCredit => true
  | .other => false

def listedPlatformSharing (partner : PartnerCity) (information : SharedInformation) : Bool :=
  regionalPartner partner && listedSharedInformation information

theorem listedRegionalInformationSharing (partner : PartnerCity) (information : SharedInformation) :
    listedPlatformSharing partner information = true ↔
      (partner = .hohhot ∨ partner = .baotou ∨ partner = .ordos) ∧
      (information = .pollutionSources ∨ information = .airQualityMonitoringAndForecasts ∨
       information = .meteorologicalObservations ∨ information = .corporateEnvironmentalCredit) := by
  cases partner <;> cases information <;>
    simp [listedPlatformSharing, regionalPartner, listedSharedInformation]

example : listedPlatformSharing .hohhot .pollutionSources = true := rfl
example : listedPlatformSharing .hohhot .other = false := rfl
example : listedPlatformSharing .other .corporateEnvironmentalCredit = false := rfl
```

</details>

### [乌兰察布市见义勇为人员奖励和权益保障条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb)

索引公布日 2025-08-08，施行日 2025-10-01。

> 第三条　见义勇为行为的确认、见义勇为人员的奖励和权益保障工作坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持公开、公正、及时，遵循精神鼓励、物质奖励、抚恤优待和社会保障相结合的原则。

[第 3 条 · 工作原则 · 查看 Lean 形式化](乌兰察布市见义勇为人员奖励和权益保障条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。三类工作均须遵循所列领导、主线、程序和激励保障原则 -/
structure RecognitionPrinciples where
  partyLeadership : Bool
  communityAwareness : Bool
  openProcess : Bool
  fairProcess : Bool
  timely : Bool
  moralEncouragement : Bool
  materialReward : Bool
  preferentialCare : Bool
  socialSecurity : Bool

def followsRecognitionPrinciples (p : RecognitionPrinciples) : Prop :=
  p.partyLeadership = true ∧ p.communityAwareness = true ∧
  p.openProcess = true ∧ p.fairProcess = true ∧ p.timely = true ∧
  p.moralEncouragement = true ∧ p.materialReward = true ∧
  p.preferentialCare = true ∧ p.socialSecurity = true

theorem timelinessRequired {p : RecognitionPrinciples}
    (h : followsRecognitionPrinciples p) : p.timely = true :=
  h.2.2.2.2.1

example : followsRecognitionPrinciples ⟨true,true,true,true,true,true,true,true,true⟩ :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
example : ¬ followsRecognitionPrinciples ⟨true,true,true,true,false,true,true,true,true⟩ :=
  fun h => Bool.noConfusion (timelinessRequired h)
```

</details>

> 第十八条　因见义勇为产生的医疗费、丧葬费和应当支付的其他费用按照下列顺序解决：
> （一）由加害行为人承担；
> （二）由受益单位、个人支付；
> （三）由见义勇为人员所在单位支付或者暂付；
> （四）由行为发生地的见义勇为基金会从见义勇为基金中支付。
> 暂付或者支付费用的单位或者个人有民事追偿权。

[第 18 条 · 见义勇为相关费用的顺位 · 查看 Lean 形式化](乌兰察布市见义勇为人员奖励和权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 见义勇为相关费用的顺位。以各顺位能否解决费用为输入，按法定次序选择承担方。 -/
inductive ExpensePayer where
  | wrongdoer | beneficiary | workplace | fund
  deriving DecidableEq

def expensePayer (wrongdoer beneficiary workplace : Bool) : ExpensePayer :=
  if wrongdoer then .wrongdoer
  else if beneficiary then .beneficiary
  else if workplace then .workplace
  else .fund

theorem workplaceBeforeFund : expensePayer false false true = .workplace := rfl

example : expensePayer true true true = .wrongdoer := rfl
example : expensePayer false false false ≠ .workplace := by decide
```

</details>

> 第二十条　见义勇为人员负伤治疗期间的工资、福利待遇不得降低。
> 因见义勇为致残的，无其他法定事由、非经法定程序，用人单位不得解除劳动关系。
> 因见义勇为部分或者完全丧失劳动能力，符合社会救助条件的，按程序纳入社会救助范围。

[第 20 条 · 因见义勇为致残后的劳动关系 · 查看 Lean 形式化](乌兰察布市见义勇为人员奖励和权益保障条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因见义勇为致残后的劳动关系。仅形式化本条所列的解除限制，分别检查其他法定事由和法定程序。 -/
def passesDismissalRestriction (disabledByRescue lawfulGround lawfulProcedure : Bool) : Bool :=
  !disabledByRescue || (lawfulGround && lawfulProcedure)

theorem procedureRequiredForDisabledRescuer (ground : Bool) :
    passesDismissalRestriction true ground false = false := by
  cases ground <;> rfl

example : passesDismissalRestriction true true true = true := rfl
example : passesDismissalRestriction true false true = false := rfl
```

</details>

### [乌兰察布市辉腾锡勒草原保护条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88)

索引公布日 2025-08-08，施行日 2025-08-08。

> 第二条　本条例所指的辉腾锡勒草原，位于乌兰察布市察右中旗南部、察右后旗西南、卓资县北端，地理坐标东经112°26′29″至东经112°43′08″，北纬41°03′37″至北纬41°12′25″，面积235.01平方公里。

[第 2 条 · 坐标范围与档案面积 · 查看 Lean 形式化](乌兰察布市辉腾锡勒草原保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 坐标范围与档案面积。以东经和北纬的秒数表达坐标区间，面积以百分之一平方公里计 -/
def prairieCoordinateWindow (east north : Nat) : Bool :=
  decide (404789 ≤ east ∧ east ≤ 405788 ∧ 147817 ≤ north ∧ north ≤ 148345)

def prairieAreaHundredthsSqKm : Nat := 23501

theorem prairieCoordinateCorners :
    prairieCoordinateWindow 404789 147817 = true ∧
    prairieCoordinateWindow 405788 148345 = true := by decide

example : prairieCoordinateWindow 405000 148000 = true := by decide
example : prairieCoordinateWindow 404788 148000 = false := by decide
```

</details>

> 第十三条　辉腾锡勒草原内景区，应当按照景区主管部门核定的最大承载量，制定和实施游客流量控制预案。根据流量控制预案，建立和完善适时监测、疏导分流、预警上报和特殊预案等游客流量控制系统。

[第 13 条 · 游客流量控制预案及系统 · 查看 Lean 形式化](乌兰察布市辉腾锡勒草原保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 游客流量控制预案及系统。预案以核定最大承载量制定并实施，系统具备四项列明功能 -/
def visitorControlRequirements (basedOnApprovedCapacity planMade planImplemented
    timelyMonitoring diversion warningReport specialPlan : Bool) : Bool :=
  basedOnApprovedCapacity && planMade && planImplemented &&
    timelyMonitoring && diversion && warningReport && specialPlan

theorem visitorControlRequiresWarning (b m i t d s : Bool) :
    visitorControlRequirements b m i t d false s = false := by
  simp [visitorControlRequirements]

example : visitorControlRequirements true true true true true true true = true := by decide
example : visitorControlRequirements true true false true true true true = false := by decide
```

</details>

> 第十七条　在辉腾锡勒草原禁止从事下列活动：
> （一）自然保护区范围内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动；
> （二）铲草皮、挖草炭；
> （三）建造坟墓；
> （四）排放污水，倾倒、堆放固体废弃物；
> （五）破坏草原保护和管理设施设备；
> （六）使用破坏草原植被的娱乐设施设备；
> （七）超出临时占用草原审批面积和期限开展草原旅游等活动；
> （八）违反草原防火、生态环境保护等规定，在草原上搭建帐篷、停放机动车辆、野炊、明火取暖等野外活动；
> （九）机动车辆擅自离开道路在草原上行驶（抢险救灾和农牧民搬迁的机动车辆除外）；
> （十）其他破坏草原生态环境的活动。

[第 17 条 · 第九项 · 查看 Lean 形式化](乌兰察布市辉腾锡勒草原保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九项。擅自驶离道路在草原上行驶受禁止，抢险救灾和农牧民搬迁车辆除外 -/
def unauthorizedOffRoadProhibited (unauthorizedOffRoadOnGrassland rescue relocation : Bool) : Bool :=
  unauthorizedOffRoadOnGrassland && !rescue && !relocation

theorem offRoadExceptions (travel rescue relocation : Bool)
    (exception : rescue = true ∨ relocation = true) :
    unauthorizedOffRoadProhibited travel rescue relocation = false := by
  rcases exception with h | h <;> simp [unauthorizedOffRoadProhibited, h]

example : unauthorizedOffRoadProhibited true false false = true := by decide
example : unauthorizedOffRoadProhibited true true false = false := by decide
example : unauthorizedOffRoadProhibited true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [乌兰察布市人民代表大会及其常务委员会立法条例](原文/乌兰察布市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 可选行为记录](条文补录9901.lean#L12) · [第 4 条 · 清单义务适用](条文补录2001.lean#L13) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 指定经费与列支范围之本级或同级预算列入核对](条文补录23401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 8 条 · 决定审批主体](条文补录2201.lean#L12) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 13 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 16 条 · 分句条件义务](条文补录601.lean#L14) · [第 17 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L13) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 26 条 · 过半数](条文补录101.lean#L13) · [第 27 条 · 分句条件义务](条文补录601.lean#L27) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 29 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 30 条 · 阶段义务](条文补录501.lean#L28) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 可选行为记录](条文补录9901.lean#L31) · [第 33 条 · 派员职责核对](条文补录2801.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 阶段义务](条文补录501.lean#L41) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [39](乌兰察布市人民代表大会及其常务委员会立法条例.lean#L13) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 42 条 · 暂缓表决记录](条文补录9901.lean#L50) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 条件义务](条文补录401.lean#L28) · [第 46 条 · 可选办理方式](条文补录3101.lean#L68) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 48 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 51 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 54 条 · 过半数](条文补录101.lean#L42) · [第 55 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 56 条 · 并列行为核对](条文补录2301.lean#L12) · [第 57 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 58 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 59 条 · 义务](行为规范001.lean#L38) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 61 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 62 条 · 条件义务](条文补录401.lean#L41) · [第 63 条 · 主体许可行为](条文补录901.lean#L12) · [第 64 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 65 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 66 条 · 加强工作](条文补录1701.lean#L12) · [第 67 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 68 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 69 条 · 何时开始施行](条文补录14202.lean#L14) |
| [乌兰察布市农用地膜污染防治条例](原文/乌兰察布市农用地膜污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [6](乌兰察布市农用地膜污染防治条例.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 16 条 · 并列四项任务](条文补录1101.lean#L13) · [第 17 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 20 条 · 何时开始施行](条文补录14202.lean#L28) |
| [乌兰察布市城乡规划管理条例](原文/乌兰察布市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65) | 54 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 6 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 7 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 8 条 · 单项禁止记录核对](条文补录14201.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L45) · [第 10 条 · 并列三项任务](条文补录1101.lean#L26) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [13](乌兰察布市城乡规划管理条例.lean#L11) · [第 14 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 15 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 主体许可行为](条文补录901.lean#L25) · [第 18 条 · 义务](行为规范001.lean#L49) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 22 条 · 条件禁止](条文补录401.lean#L54) · [第 23 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L13) · [25](乌兰察布市城乡规划管理条例.lean#L43) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L53) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 30 条 · 阶段义务](条文补录501.lean#L80) · [第 31 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 32 条 · 条件禁止](条文补录401.lean#L67) · [第 33 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 34 条 · 并列行为核对](条文补录2301.lean#L26) · [第 35 条 · 列举情形之一](条文补录301.lean#L14) · [第 36 条 · 任一情形](条文补录001.lean#L14) · [第 37 条 · 条件义务](条文补录401.lean#L80) · [第 38 条 · 加强工作](条文补录1701.lean#L25) · [第 39 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 40 条 · 公示公开要求](条文补录2401.lean#L24) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 42 条 · 义务与禁止](条文补录601.lean#L40) · [第 43 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 44 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 45 条 · 条件义务](条文补录401.lean#L93) · [第 46 条 · 普遍义务](条文补录701.lean#L14) · [第 47 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 48 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 51 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 52 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 53 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 54 条 · 何时开始施行](条文补录14202.lean#L42) |
| [乌兰察布市城市园林绿化条例](原文/乌兰察布市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 会同办理](条文补录1201.lean#L26) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 9 条 · 禁止](行为规范001.lean#L60) · [第 10 条 · 数量下限](条文补录101.lean#L55) · [第 11 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 12 条 · 条件禁止](条文补录401.lean#L106) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 16 条 · 阶段义务](条文补录501.lean#L106) · [第 17 条 · 征求职责核对](条文补录2801.lean#L52) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [19](乌兰察布市城市园林绿化条例.lean#L63) · [第 20 条 · 办理管理主体](条文补录2201.lean#L25) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L53) · [24](乌兰察布市城市园林绿化条例.lean#L84) · [第 25 条 · 条件义务](条文补录401.lean#L119) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 28 条 · 工作日数余量](条文补录001.lean#L31) · [第 29 条 · 禁止行为](条文补录001.lean#L44) · [第 30 条 · 并列三项任务](条文补录1101.lean#L52) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 34 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 36 条 · 主体权利行使](条文补录901.lean#L38) · [第 37 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 38 条 · 同版引条前件](条文补录10201.lean#L12) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [40](乌兰察布市城市园林绿化条例.lean#L101) · [41](乌兰察布市城市园林绿化条例.lean#L11) · [42](乌兰察布市城市园林绿化条例.lean#L119) · [43](乌兰察布市城市园林绿化条例.lean#L34) · [第 44 条 · 倍数罚款](条文补录101.lean#L73) · [第 45 条 · 倍数罚款](条文补录101.lean#L87) · [第 46 条 · 本项后果与明列前提下的赔偿和致损归属核对](条文补录19301.lean#L10) · [第 47 条 · 罚款区间](条文补录001.lean#L66) · [第 48 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 49 条 · 罚款区间](条文补录001.lean#L84) · [第 50 条 · 任一情形](条文补录001.lean#L97) · [第 51 条 · 何时开始施行](条文补录14202.lean#L56) |
| [乌兰察布市城镇生活垃圾分类管理条例](原文/乌兰察布市城镇生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 9 条 · 鼓励事项](条文补录1501.lean#L26) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 并列三项任务](条文补录1101.lean#L65) · [第 12 条 · 条件义务](条文补录401.lean#L132) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 15 条 · 并列三项任务](条文补录1101.lean#L78) · [第 16 条 · 鼓励事项](条文补录1501.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L23) · [第 18 条 · 分项义务](条文补录301.lean#L36) · [19](乌兰察布市城镇生活垃圾分类管理条例.lean#L11) · [第 20 条 · 办理管理主体](条文补录2201.lean#L38) · [第 21 条 · 分项义务](条文补录301.lean#L54) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 23 条 · 分项义务](条文补录301.lean#L75) · [第 24 条 · 清单义务适用](条文补录2001.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L27) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 28 条 · 并列义务](条文补录401.lean#L145) · [第 29 条 · 社会公开](条文补录1201.lean#L39) · [30](乌兰察布市城镇生活垃圾分类管理条例.lean#L25) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 33 条 · 何时开始施行](条文补录14202.lean#L70) |
| [乌兰察布市岱海黄旗海保护条例](原文/乌兰察布市岱海黄旗海保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 分项义务](条文补录301.lean#L95) · [第 6 条 · 义务](行为规范001.lean#L67) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L75) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 11 条 · 条件义务](条文补录401.lean#L158) · [第 12 条 · 分句条件义务](条文补录601.lean#L79) · [第 13 条 · 分句条件义务](条文补录601.lean#L92) · [第 14 条 · 义务](行为规范001.lean#L79) · [第 15 条 · 义务](行为规范001.lean#L83) · [16](乌兰察布市岱海黄旗海保护条例.lean#L11) · [第 17 条 · 分句条件禁止](条文补录601.lean#L105) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L40) · [19](乌兰察布市岱海黄旗海保护条例.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L87) · [第 21 条 · 义务](行为规范001.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L95) · [23](乌兰察布市岱海黄旗海保护条例.lean#L50) · [第 24 条 · 分项禁止](条文补录301.lean#L119) · [第 25 条 · 义务](行为规范001.lean#L99) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 义务](行为规范001.lean#L103) · [第 28 条 · 义务](行为规范001.lean#L107) · [第 29 条 · 分句条件义务](条文补录601.lean#L118) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 32 条 · 罚款区间](数值规则.lean#L24) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 34 条 · 罚款区间](条文补录001.lean#L117) · [第 35 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 36 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 何时开始施行](条文补录14202.lean#L84) |
| [乌兰察布市治理货物运输车辆超限超载条例](原文/乌兰察布市治理货物运输车辆超限超载条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014) | 28 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 加强工作](条文补录1701.lean#L77) · [7](乌兰察布市治理货物运输车辆超限超载条例.lean#L11) · [第 8 条 · 并列三项任务](条文补录1101.lean#L91) · [第 9 条 · 社会公开](条文补录1201.lean#L52) · [第 10 条 · 直接负责事项](条文补录801.lean#L86) · [第 11 条 · 分项义务](条文补录301.lean#L142) · [第 12 条 · 禁止行为](条文补录001.lean#L130) · [13](乌兰察布市治理货物运输车辆超限超载条例.lean#L27) · [第 14 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 15 条 · 主体许可行为](条文补录901.lean#L51) · [第 16 条 · 日数余量](条文补录001.lean#L149) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 提前量](条文补录101.lean#L101) · [第 19 条 · 层级职责核对](条文补录4701.lean#L13) · [第 20 条 · 日数余量](条文补录001.lean#L167) · [第 21 条 · 禁止行为](条文补录001.lean#L181) · [第 22 条 · 及时办理](条文补录1201.lean#L65) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 25 条 · 罚款区间](条文补录001.lean#L198) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L78) · [28](施行日期.lean#L1) |
| [乌兰察布市物业管理条例](原文/乌兰察布市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L114) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L25) · [8](乌兰察布市物业管理条例.lean#L55) · [第 9 条 · 清单义务适用](条文补录2001.lean#L41) · [第 10 条 · 数量下限](条文补录101.lean#L113) · [第 11 条 · 分句条件义务](条文补录601.lean#L131) · [12](乌兰察布市物业管理条例.lean#L11) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 14 条 · 过半数](条文补录101.lean#L124) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 任一情形](条文补录001.lean#L211) · [第 17 条 · 全部条件](条文补录001.lean#L227) · [第 18 条 · 期限余量](数值规则.lean#L37) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 20 条 · 书面方式](条文补录1201.lean#L78) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 22 条 · 义务](行为规范001.lean#L118) · [第 23 条 · 阶段义务](条文补录501.lean#L119) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 25 条 · 义务](行为规范001.lean#L122) · [第 26 条 · 条件义务](条文补录401.lean#L171) · [第 27 条 · 日数余量](条文补录001.lean#L244) · [第 28 条 · 阶段义务](条文补录501.lean#L132) · [第 29 条 · 提前量](条文补录101.lean#L138) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 31 条 · 办理依据核对](条文补录3801.lean#L26) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 34 条 · 义务](行为规范001.lean#L126) · [第 35 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [36](乌兰察布市物业管理条例.lean#L28) · [第 37 条 · 指定主体共同办理的核对](条文补录13901.lean#L44) · [第 38 条 · 日数余量](条文补录001.lean#L258) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 40 条 · 罚款上限](条文补录101.lean#L149) · [第 41 条 · 罚款区间](条文补录001.lean#L272) · [第 42 条 · 罚款区间](条文补录001.lean#L285) · [第 43 条 · 罚款区间](条文补录001.lean#L298) · [第 44 条 · 罚款区间](条文补录001.lean#L311) · [第 45 条 · 任一情形](条文补录001.lean#L324) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 48 条 · 何时开始施行](条文补录14202.lean#L98) |
| [乌兰察布市粉尘污染防治条例](原文/乌兰察布市粉尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L163) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 5 条 · 配合职责核对](条文补录2801.lean#L65) · [第 6 条 · 分项义务](条文补录301.lean#L180) · [第 7 条 · 分项义务](条文补录301.lean#L198) · [第 8 条 · 义务](行为规范001.lean#L133) · [第 9 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 义务](行为规范001.lean#L137) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 18 条 · 义务](行为规范001.lean#L141) · [第 19 条 · 义务](行为规范001.lean#L145) · [第 20 条 · 义务](行为规范001.lean#L149) · [第 21 条 · 多项原则分项复核](条文补录5901.lean#L86) · [22](乌兰察布市粉尘污染防治条例.lean#L11) · [23](乌兰察布市粉尘污染防治条例.lean#L75) · [24](乌兰察布市粉尘污染防治条例.lean#L36) · [第 25 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 26 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 27 条 · 罚款区间](条文补录001.lean#L344) · [第 28 条 · 罚款区间](数值规则.lean#L51) · [第 29 条 · 罚款区间](条文补录001.lean#L357) · [第 30 条 · 罚款区间](条文补录001.lean#L370) · [第 31 条 · 罚款区间](条文补录001.lean#L384) · [第 32 条 · 罚款区间](条文补录001.lean#L397) · [第 33 条 · 罚款区间](条文补录001.lean#L410) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 35 条 · 何时开始施行](条文补录14202.lean#L112) |
| [乌兰察布市见义勇为人员奖励和权益保障条例](原文/乌兰察布市见义勇为人员奖励和权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L221) · [3](乌兰察布市见义勇为人员奖励和权益保障条例.lean#L63) · [第 4 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 8 条 · 鼓励事项](条文补录1501.lean#L68) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 任一情形](条文补录001.lean#L423) · [第 11 条 · 如实提供](条文补录1201.lean#L91) · [第 12 条 · 分句条件义务](条文补录601.lean#L144) · [第 13 条 · 分句条件义务](条文补录601.lean#L157) · [第 14 条 · 数量下限](条文补录101.lean#L160) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 并列两项任务](条文补录1101.lean#L104) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [18](乌兰察布市见义勇为人员奖励和权益保障条例.lean#L11) · [第 19 条 · 分句条件义务](条文补录601.lean#L170) · [20](乌兰察布市见义勇为人员奖励和权益保障条例.lean#L36) · [第 21 条 · 条件义务](条文补录401.lean#L210) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 23 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 27 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 28 条 · 何时开始施行](条文补录001.lean#L441) |
| [乌兰察布市辉腾锡勒草原保护条例](原文/乌兰察布市辉腾锡勒草原保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](乌兰察布市辉腾锡勒草原保护条例.lean#L65) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L156) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 直接负责事项](条文补录801.lean#L131) · [第 8 条 · 阶段义务](条文补录501.lean#L145) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 11 条 · 数量上限](条文补录101.lean#L172) · [第 12 条 · 规定要求核对](条文补录1401.lean#L13) · [13](乌兰察布市辉腾锡勒草原保护条例.lean#L11) · [第 14 条 · 并列两项任务](条文补录1101.lean#L117) · [第 15 条 · 规定要求核对](条文补录1401.lean#L26) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [17](乌兰察布市辉腾锡勒草原保护条例.lean#L28) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 19 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 21 条 · 罚款区间](数值规则.lean#L64) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 23 条 · 何时开始施行](条文补录14202.lean#L126) |
