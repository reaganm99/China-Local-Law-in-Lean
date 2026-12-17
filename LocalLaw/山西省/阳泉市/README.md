# 阳泉市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 21 件**　共归档 21 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 769 / 769 个可计条号，其中 749 条涉及具体规则，另有 20 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [阳泉市住宅专项维修资金管理办法](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f)

索引公布日 2020-08-07，施行日 2021-01-01。

> 第三条　住宅专项维修资金管理实行专户存储、专款专用、所有权人决策、政府监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](阳泉市住宅专项维修资金管理办法.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。专户存储、专款专用、所有权人决策及政府监督四项并列。 -/
def managementPrinciples (separateAccount earmarked ownerDecision oversight : Bool) : Bool :=
  separateAccount && earmarked && ownerDecision && oversight
theorem managementRequiresOwnerDecision (a b d : Bool) :
    managementPrinciples a b false d = false := by
  cases a <;> cases b <;> cases d <;> rfl
example : managementPrinciples true true true true = true := rfl
example : managementPrinciples true true true false = false := rfl
```

</details>

> 第十七条　下列资金应当分摊计入住宅专项维修资金相关业主分户账使用:
> （一）住宅专项维修资金的存储利息；
> （二）住宅专项维修资金购买国债的增值收益；
> （三）利用住宅共用部位、共用设施设备进行经营的，扣除合理成本后的业主所得收益，但业主另有约定的除外；
> （四）住宅共用设施设备报废后回收的残值。

[第 17 条 · 业主分户账入账资金 · 查看 Lean 形式化](阳泉市住宅专项维修资金管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主分户账入账资金。存储利息、国债增值收益和报废残值应分摊入账。共用部分经营净收益仅在业主无另行约定时分摊入账。 -/
inductive FundProceeds where
  | depositInterest | treasuryGain | sharedOperatingNet | salvage
  deriving DecidableEq

def shareInOwnerAccount (proceeds : FundProceeds) (separateAgreement : Bool) : Bool :=
  match proceeds with
  | .sharedOperatingNet => !separateAgreement
  | _ => true

theorem agreementExcludesOperatingProceeds :
    shareInOwnerAccount .sharedOperatingNet true = false := rfl

example : shareInOwnerAccount .sharedOperatingNet false = true := rfl
example : shareInOwnerAccount .sharedOperatingNet true = false := rfl
example : shareInOwnerAccount .salvage true = true := rfl
```

</details>

> 第十八条　房屋所有权转让时，该房屋住宅专项维修资金分户账中结余资金随房屋所有权一并转让。
> 房屋灭失的，应当按照国家有关规定返还住宅专项维修资金。
> 使用管理

[第 18 条 · 分户账结余转让及房屋灭失 · 查看 Lean 形式化](阳泉市住宅专项维修资金管理办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分户账结余转让及房屋灭失。房屋所有权转让时结余随同转让。房屋灭失时按国家有关规定返还。 -/
inductive DwellingEvent where
  | ownershipTransfer | loss | other

inductive BalanceTreatment where
  | followsOwnership | returnUnderNationalRules | unspecified
  deriving DecidableEq

def balanceTreatment (event : DwellingEvent) : BalanceTreatment :=
  match event with
  | .ownershipTransfer => .followsOwnership
  | .loss => .returnUnderNationalRules
  | .other => .unspecified

theorem lossRequiresReturn :
    balanceTreatment .loss = .returnUnderNationalRules := rfl

example : balanceTreatment .ownershipTransfer = .followsOwnership := rfl
example : balanceTreatment .ownershipTransfer ≠ .returnUnderNationalRules := by decide
example : balanceTreatment .other = .unspecified := rfl
```

</details>

> 第二十条　住宅共用部位的维修和更新、改造的情形包括:
> （一）屋面防水层破损，顶层房间渗漏的；
> 楼房外墙出现雨水渗漏，引起外墙内表面浸湿的；
> 楼房外墙外装饰层出现裂缝、脱落或者空鼓率超过国家相应标准、规范的规定值的；
> 建筑保温层出现破损或者脱落，建筑保温不良引起外墙内表面出现潮湿、结露、结霜或者霉变的；
> 外墙及楼梯间、公共走廊涂饰层出现开裂、锈渍、起泡、翘皮、脱落、污染的；
> 公共区域窗台、门廊挑檐、楼梯踏步及扶手、维护墙、院门等出现破损的；
> 公共区域门窗或者窗纱破损的；
> 其他需要维修和更新、改造的情形。

[第 20 条 · 住宅共用部位 · 查看 Lean 形式化](阳泉市住宅专项维修资金管理办法.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅共用部位。列举损坏类型，另以其他确需维修、更新或改造承接。 -/
inductive Article20Case where
  | damagedRoofWaterproofingAndTopFloorLeak
  | rainLeakDampensInteriorWall
  | exteriorFinishCrackedDetachedOrHollowAboveStandard
  | damagedInsulationOrResultingWallDampness
  | coating
  | publicFixtures
  | publicDoorsWindows
  | other
def commonPartRepair (c : Article20Case) (otherQualifies : Bool) : Bool :=
  let listed := match c with
    | .damagedRoofWaterproofingAndTopFloorLeak => true
    | .rainLeakDampensInteriorWall => true
    | .exteriorFinishCrackedDetachedOrHollowAboveStandard => true
    | .damagedInsulationOrResultingWallDampness => true
    | .coating => true
    | .publicFixtures => true
    | .publicDoorsWindows => true
    | .other => otherQualifies
  listed
theorem commonPartRepairListed : commonPartRepair .damagedRoofWaterproofingAndTopFloorLeak false = true := rfl
example : commonPartRepair .publicDoorsWindows false = true := rfl
example : commonPartRepair .other false = false := rfl
```

</details>

> 第二十三条　住宅共用部位、共用设施设备的维修和更新、改造费用，应当按照下列规定分摊：
> 用于两户或者两户以上住宅、非住宅的共用部位、共用设施设备的维修和更新、改造费用，由相关业主按照各自拥有物业建筑面积的比例分摊；
> 可办理不动产登记的车库、地下室，其共用部位、共用设施设备的维修和更新、改造费用，由所有权人按照所拥有车库、地下室建筑面积的比例分摊；
> （三）尚未售出的商品住宅、非住宅，由开发建设单位按照尚未售出商品住宅、非住宅的建筑面积，分摊维修和更新、改造费用。

[第 23 条 · 维修费用分摊 · 查看 Lean 形式化](阳泉市住宅专项维修资金管理办法.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维修费用分摊。相关业主、可登记车库地下室的所有权人及未售物业开发建设单位分别按对应建筑面积分摊。 -/
inductive ShareBasis where
  | ownerProperty | registrableGarageOrBasement | developerUnsold
-- Divide this numerator by the total eligible floor area.
def chargeShareNumerator (basis : ShareBasis) (cost property garageOrBasement unsold : Nat) : Nat :=
  let area := match basis with
    | .ownerProperty => property
    | .registrableGarageOrBasement => garageOrBasement
    | .developerUnsold => unsold
  cost * area
theorem zeroAreaShare (cost ownerArea garageArea : Nat) :
    chargeShareNumerator .developerUnsold cost ownerArea garageArea 0 = 0 := by
  simp [chargeShareNumerator]
example : chargeShareNumerator .ownerProperty 120 15 45 0 = 30 * 60 := by decide
example : chargeShareNumerator .registrableGarageOrBasement 120 15 45 0 ≠ 30 * 60 := by decide
```

</details>

> 第二十八条　发生下列危及房屋安全和业主人身财产安全的紧急情况之一的，申请人可以直接申请使用住宅专项维修资金：
> 屋面、外墙渗漏的；
> 楼体外立面存在脱落危险的；
> 电梯故障的；
> 消防设施设备故障的；
> 产权属于业主的二次供水水泵运行中断的；
> 排水设施堵塞、爆裂的；
> 供配电系统中涉及的共用设施设备发生故障，造成停电或者漏电的；
> （八）其他危及房屋使用和人身财产安全的紧急情况。

[第 28 条 · 直接申请的紧急事由 · 查看 Lean 形式化](阳泉市住宅专项维修资金管理办法.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接申请的紧急事由。列举申请使用维修资金的行政事由，其他情况须满足原文紧急危险条件。 -/
inductive Article28Case where
  | roofOrWallLeak
  | facadeFall
  | elevatorFault
  | ownerOwnedSecondaryWaterPumpOutage
  | drainageFault
  | sharedPowerFaultCausesOutageOrLeakage
  | other
def directRepairApplication (c : Article28Case) (otherQualifies : Bool) : Bool :=
  let listed := match c with
    | .roofOrWallLeak => true
    | .facadeFall => true
    | .elevatorFault => true
    | .ownerOwnedSecondaryWaterPumpOutage => true
    | .drainageFault => true
    | .sharedPowerFaultCausesOutageOrLeakage => true
    | .other => otherQualifies
  listed
theorem directRepairApplicationListed : directRepairApplication .roofOrWallLeak false = true := rfl
example : directRepairApplication .sharedPowerFaultCausesOutageOrLeakage false = true := rfl
example : directRepairApplication .other false = false := rfl
```

</details>

### [阳泉市农村自建房屋质量管理办法](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43)

索引公布日 2022-01-25，施行日 2022-05-01。

> 第二十条　建房人有下列情形之一的，由乡（镇）人民政府责令限期改正：
> 1.  未按照规定申报登记，擅自开工建设农村自建房屋；
> 2.  未按照规定委托具有相应资质的设计单位进行设计，擅自用于经营活动；
> 3.  未按照规定申请竣工验收，擅自投入使用农村自建房屋；
> （四）未按照规定委托具有相应资质的技术鉴定机构进行技术鉴定，擅自改变使用用途。

[第 20 条 · 责令限期改正的四项情形 · 查看 Lean 形式化](阳泉市农村自建房屋质量管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令限期改正的四项情形。建房人的行为和对应手续缺失须在同一项中同时成立，任一项触发乡镇人民政府责令限期改正 -/
structure BuildingConduct where
  unauthorizedConstruction : Bool
  registeredAsRequired : Bool
  unauthorizedBusinessUse : Bool
  commissionedQualifiedDesignAsRequired : Bool
  unauthorizedUse : Bool
  appliedForAcceptanceAsRequired : Bool
  unauthorizedChangeOfUse : Bool
  commissionedQualifiedAssessmentAsRequired : Bool

def townshipCorrectionRequired (c : BuildingConduct) : Bool :=
  (c.unauthorizedConstruction && !c.registeredAsRequired) ||
  (c.unauthorizedBusinessUse && !c.commissionedQualifiedDesignAsRequired) ||
  (c.unauthorizedUse && !c.appliedForAcceptanceAsRequired) ||
  (c.unauthorizedChangeOfUse && !c.commissionedQualifiedAssessmentAsRequired)

theorem unauthorizedUseWithoutAcceptanceTriggersCorrection (c : BuildingConduct)
    (use : c.unauthorizedUse = true) (acceptance : c.appliedForAcceptanceAsRequired = false) :
    townshipCorrectionRequired c = true := by
  simp [townshipCorrectionRequired, use, acceptance]

example : townshipCorrectionRequired ⟨false, true, false, true, true, false, false, true⟩ = true := by decide
example : townshipCorrectionRequired ⟨false, false, false, true, true, true, false, true⟩ = false := by decide
```

</details>

### [阳泉市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3)

按索引 2024-06-11 公布版本，2024-06-11 施行。

> 第四十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案修改稿及其起草、修改的说明向社会公布，公开征求意见；但是，经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](阳泉市地方立法条例.lean#L13)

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

> 第六十一条　法规解释的生效时间由法规解释规定。
> 法规解释因相关法规的修改、废止而自动失效。

[第 61 条 · 法规解释的自行失效条件 · 查看 Lean 形式化](阳泉市地方立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释的自行失效条件。生效时间依解释规定，相关法规修改或废止后解释自动失效 -/
def legislativeInterpretationExpiry (legislativeInterpretation relatedRuleAmended relatedRuleRepealed : Bool) : Bool :=
  legislativeInterpretation && (relatedRuleAmended || relatedRuleRepealed)

theorem legislativeInterpretationExpiryBoundary :
    legislativeInterpretationExpiry true true true = true ∧ legislativeInterpretationExpiry false true true = false := by decide

example : legislativeInterpretationExpiry true true true = true := by decide
example : legislativeInterpretationExpiry false true true = false := by decide
```

</details>

### [阳泉市城市供水和节约用水管理条例](https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0)

索引公布日 2025-08-06，施行日 2025-08-06。

> 第十八条　城市公共供水水源输水管道及其附属设施两侧各十五米、城市配水管道及其附属设施两侧各五米、水源架空线路垂直地面两侧各五米为城市公共供水设施的安全保护范围。
> 在城市公共供水设施安全保护范围内，不得从事爆破、打井、采石、取土、挖掘、修建建（构）筑物等影响城市供水设施安全的活动。
> 因工程建设确需改装、拆除或者迁移城市公共供水设施的，建设单位应当依照程序报经规划行政主管部门和城市供水行政主管部门批准后实施。

[第 18 条 · 第三款的工程变更审批 · 查看 Lean 形式化](阳泉市城市供水和节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的工程变更审批。对工程建设确需进行的改装、拆除或者迁移，检查两部门是否均已批准。 -/
def supplyChangeApprovalsComplete (planningApproved waterApproved : Bool) : Bool :=
  planningApproved && waterApproved

theorem dualApprovalPasses : supplyChangeApprovalsComplete true true = true := by
  decide

example : supplyChangeApprovalsComplete true false = false := by decide
example : supplyChangeApprovalsComplete false true = false := by decide
```

</details>

> 第四十三条　本条例中有关专业用语的含义：
> （一）二次供水，是指当民用建筑生活用水对水压、水量的要求超过城市公共供水或者自建设施供水管网能力时，通过储存、加压等设施经管道供给用水单位和个人或者自用的供水方式。
> （二）二次供水设施，是指为二次供水设置的系统及附属设施，包括泵房、水池（箱）、水泵、阀门、电控设备、消毒设备、供水管道等。

[第 43 条 · 第一项的二次供水定义 · 查看 Lean 形式化](阳泉市城市供水和节约用水管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项的二次供水定义。检查民用建筑生活用水需求超出管网能力、经相应设施处理并通过管道供给三个条件。 -/
def secondarySupply
    (domesticBuildingUse exceedsNetworkCapacity usesSupplyFacilities pipesDelivery : Bool) : Bool :=
  domesticBuildingUse && exceedsNetworkCapacity && usesSupplyFacilities && pipesDelivery

theorem capacityNotExceededExcludesSecondarySupply (facilities delivery : Bool) :
    secondarySupply true false facilities delivery = false := by
  rfl

example : secondarySupply true true true true = true := by decide
example : secondarySupply true true true false = false := by decide
```

</details>

### [阳泉市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf)

索引公布日 2022-01-25，施行日 2022-01-25。

> 第二十条　在城市规划区范围内取得国有土地使用权并经市、县（区）行政审批服务管理部门批准暂缓建设的用地，应当自批准之日起六个月内实施临时绿化。

[第 20 条 · 暂缓建设用地的临时绿化 · 查看 Lean 形式化](阳泉市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂缓建设用地的临时绿化。在城市规划区内取得国有土地使用权且经规定机关批准暂缓建设时，以批准日起六个月为临时绿化期限 -/
def temporaryGreeningDue (inPlanningArea stateLandUseRight approvedDeferral : Bool) : Bool :=
  inPlanningArea && stateLandUseRight && approvedDeferral

def temporaryGreeningTimely (elapsedMonths : Nat) : Bool :=
  decide (elapsedMonths ≤ 6)

theorem temporaryGreeningDeadline :
    temporaryGreeningDue true true true = true ∧
    temporaryGreeningTimely 6 = true ∧ temporaryGreeningTimely 7 = false := by
  decide

example : temporaryGreeningDue true true true && temporaryGreeningTimely 5 = true := by
  decide

example : temporaryGreeningDue true false true = false := by decide
example : temporaryGreeningTimely 7 = false := by decide
```

</details>

> 第三十一条　申请砍伐或者移植树木应当经市、县（区）行政审批服务管理部门批准，办理砍伐或者移植树木审批手续。

[第 31 条 · 砍伐或移植树木申请的审批 · 查看 Lean 形式化](阳泉市城市绿化条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 砍伐或移植树木申请的审批。砍伐与移植申请均须经市、县（区）行政审批服务管理部门批准并办理相应审批手续 -/
inductive TreeWork where
  | fell
  | transplant

def treeApprovalSatisfied (work : TreeWork)
    (approvedByCompetentDepartment fellingProcedure transplantingProcedure : Bool) : Bool :=
  approvedByCompetentDepartment && (match work with
    | .fell => fellingProcedure
    | .transplant => transplantingProcedure)

theorem treeApprovalRequirements (work : TreeWork) (approved fell transplant : Bool) :
    treeApprovalSatisfied work approved fell transplant = true ↔
      approved = true ∧ (match work with
        | .fell => fell = true
        | .transplant => transplant = true) := by
  cases work <;> simp [treeApprovalSatisfied]

example : treeApprovalSatisfied .fell true true false = true := by decide
example : treeApprovalSatisfied .transplant true true false = false := by decide
example : treeApprovalSatisfied .transplant false false true = false := by decide
```

</details>

### [阳泉市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb)

索引公布日 2026-08-07，施行日 2026-08-07。

> 第十二条　市、县（区）人民政府应当实施煤炭消费总量控制，逐步削减煤炭消费总量，按照本行政区域煤炭消费总量控制年度目标，制定燃煤削减和清洁能源改造计划并组织实施。
> 市、县（区）人民政府应当按照国家、省的有关规定，依法划定并逐步扩大禁煤区的范围。
> 禁煤区范围内，除煤电、集中供热和原料用煤企业外，禁止储存、销售、燃用煤炭。

[第 12 条 · 禁煤区第三款 · 查看 Lean 形式化](阳泉市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁煤区第三款。禁煤区内储存、销售、燃用煤炭受禁令约束，但排除煤电、集中供热和原料用煤企业 -/
inductive CoalEnterprise where
  | power | districtHeating | feedstock | other
  deriving DecidableEq

inductive CoalActivity where
  | store | sell | burn | other
  deriving DecidableEq

def coalProhibited (inZone : Bool) (enterprise : CoalEnterprise) (activity : CoalActivity) : Prop :=
  inZone = true ∧ enterprise = .other ∧ (activity = .store ∨ activity = .sell ∨ activity = .burn)

theorem coalEnterpriseExceptions (e : CoalEnterprise) (a : CoalActivity)
    (exception : e = .power ∨ e = .districtHeating ∨ e = .feedstock) :
    ¬ coalProhibited true e a := by
  rintro ⟨_, ordinary, _⟩
  rw [ordinary] at exception
  simp at exception

example : coalProhibited true .other .burn := by unfold coalProhibited; decide
example : ¬ coalProhibited true .feedstock .store := by unfold coalProhibited; decide
example : ¬ coalProhibited false .other .sell := by unfold coalProhibited; decide
```

</details>

> 第二十七条　排放污染物超过标准的机动车和非道路移动机械，由市机动车排放检验机构和县（区）人民政府生态环境主管部门责令机动车所有者停止使用，限期维修。经检验合格的，方可上路行驶或者使用。

[第 27 条 · 超标后的恢复使用 · 查看 Lean 形式化](阳泉市大气污染防治条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超标后的恢复使用。超标车辆或非道路移动机械被责令停用，只有经检验合格才能恢复相应行驶或使用 -/
def emissionUseBlocked (previouslyOverLimit inspectionPassed : Bool) : Prop :=
  previouslyOverLimit = true ∧ inspectionPassed = false

theorem repairAloneInsufficient (passed : Bool) (h : passed = false) :
    emissionUseBlocked true passed :=
  ⟨rfl, h⟩

example : emissionUseBlocked true false := by unfold emissionUseBlocked; decide
example : ¬ emissionUseBlocked true true := by unfold emissionUseBlocked; decide
```

</details>

### [阳泉市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d)

索引公布日 2026-08-07，施行日 2026-08-07。

> 第十一条　支持、鼓励下列弘扬社会正气，倡导文明风尚的行为：
> （一）无偿献血，自愿捐献人体细胞、人体组织和人体器官；
> （二）参与见义勇为、抢险救灾救人，依法制止违法犯罪行为；
> （三）参与扶贫、济困、扶老、救孤、助学、赈灾、医疗救助等公益活动和志愿服务活动；
> （四）关爱帮助残疾人，爱护残疾人专用设施；
> （五）关怀、尊重军人军属；
> （六）其他弘扬社会正气，倡导文明风尚的文明行为。

[第 11 条 · 公益与志愿服务的鼓励范围 · 查看 Lean 形式化](阳泉市文明行为促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益与志愿服务的鼓励范围。支持鼓励救困扶老助学赈灾等公益活动及志愿服务 -/
def charitableActivityEncouraged (publicWelfareActivity volunteerActivity : Bool) : Bool :=
  publicWelfareActivity || volunteerActivity

theorem charitableActivityEncouragedBoundary :
    charitableActivityEncouraged true true = true ∧ charitableActivityEncouraged false false = false := by decide

example : charitableActivityEncouraged true true = true := by decide
example : charitableActivityEncouraged false false = false := by decide
```

</details>

> 第三十一条　在依法查处不文明行为时，行政执法人员有权要求行为人提供个人真实身份信息，行为人应当予以配合。

[第 31 条 · 依法查处不文明行为时的真实身份信息要求 · 查看 Lean 形式化](阳泉市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法查处不文明行为时的真实身份信息要求。执法人员在依法查处不文明行为时可以要求真实身份信息。提出该要求时，行为人应当配合。 -/
def canRequestTrueIdentity (lawfulInvestigation uncivilConduct : Bool) : Bool :=
  lawfulInvestigation && uncivilConduct

def mustCooperateWithIdentityRequest (lawfulInvestigation uncivilConduct requestMade : Bool) : Bool :=
  canRequestTrueIdentity lawfulInvestigation uncivilConduct && requestMade

theorem lawfulInvestigationRequestRequiresCooperation :
    canRequestTrueIdentity true true = true ∧ mustCooperateWithIdentityRequest true true true = true := by
  decide

example : mustCooperateWithIdentityRequest true true true = true := by decide
example : mustCooperateWithIdentityRequest true true false = false := by decide
example : mustCooperateWithIdentityRequest false true true = false := by decide
```

</details>

> 第三十六条　违反本条例规定的文明行为规范应当受到行政处罚，但行为人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚。

[第 36 条 · 行政处罚从轻或减轻的条件 · 查看 Lean 形式化](阳泉市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚从轻或减轻的条件。违反文明行为规范本应受行政处罚，且行为人主动消除或者减轻危害后果时，应依法从轻或者减轻。 -/
def mustMitigatePenalty (punishable activelyEliminated activelyReduced : Bool) : Bool :=
  punishable && (activelyEliminated || activelyReduced)

theorem activeReductionTriggersMitigation (activelyEliminated : Bool) :
    mustMitigatePenalty true activelyEliminated true = true := by
  cases activelyEliminated <;> decide

example : mustMitigatePenalty true true false = true := by decide
example : mustMitigatePenalty true false false = false := by decide
example : mustMitigatePenalty false true false = false := by decide
```

</details>

### [阳泉市智能网联汽车管理办法](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2)

索引公布日 2023-12-08，施行日 2024-01-01。

> 第十条　智能网联汽车道路测试、示范应用和示范运营在本市具备支撑自动驾驶及网联功能实现的行政区域内全域开放。

[第 10 条 · 道路测试和示范区域范围 · 查看 Lean 形式化](阳泉市智能网联汽车管理办法.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路测试和示范区域范围。在本市具备自动驾驶及网联功能支撑的行政区域，全域开放道路测试与示范应用运营 -/
def connectedVehicleOpeningArea (insideCity supportsAutomatedDriving supportsConnectivity roadTesting demonstrationApplication demonstrationOperation : Bool) : Bool :=
  insideCity && supportsAutomatedDriving && supportsConnectivity && (roadTesting || demonstrationApplication || demonstrationOperation)

theorem connectedVehicleOpeningAreaBoundary :
    connectedVehicleOpeningArea true true true true true true = true ∧ connectedVehicleOpeningArea true true false true true true = false := by decide

example : connectedVehicleOpeningArea true true true true true true = true := by decide
example : connectedVehicleOpeningArea true true false true true true = false := by decide
```

</details>

> 第二十一条　智能网联汽车已经在其他省、市进行道路测试，取得准入和测试牌照，经省、市人民政府相关主管部门确认，准予在本市具备支撑自动驾驶及网联功能实现的行政区域内进行道路测试。如有附加项目测试，应当取得国家或省、市认可的从事汽车相关业务的第三方检测机构出具的附加项目检验报告。

[第 21 条 · 异地道路测试 · 查看 Lean 形式化](阳泉市智能网联汽车管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 异地道路测试。已有异地道路测试并取得准入和测试牌照，经主管部门确认后，可在本市具备支撑能力的区域测试。附加项目须有获认可的第三方检验报告。 -/
def localRoadTestQualifies (testedElsewhere hasAdmission hasTestPlate confirmed supportedArea additional hasRecognisedReport : Bool) : Bool :=
  testedElsewhere && hasAdmission && hasTestPlate && confirmed && supportedArea &&
    (!additional || hasRecognisedReport)

theorem additionalTestWithoutReportFails :
    localRoadTestQualifies true true true true true true false = false := by decide

example : localRoadTestQualifies true true true true true true true = true := by decide
example : localRoadTestQualifies true true true true false false false = false := by decide
example : localRoadTestQualifies true true true true true false false = true := by decide
```

</details>

> 第三十条　隐瞒有关情况或者提供虚假材料办理本市智能网联汽车道路测试、示范应用和示范运营资质的，市人民政府相关主管部门不予办理，给予警告，申请人在一年内不得再次申请本市智能网联汽车产品测试、示范应用和示范运营。
> 以欺骗、贿赂等不正当手段取得本市智能网联汽车产品道路测试、示范应用和示范运营资质的，市人民政府相关主管部门确认后应当撤销已授予资质，给予警告，申请人在三年内不得再次申请本市智能网联汽车测试、示范应用和示范运营活动。

[第 30 条 · 不实申请及不正当取得资质 · 查看 Lean 形式化](阳泉市智能网联汽车管理办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不实申请及不正当取得资质。隐瞒或提交虚假材料办理资质的，不予办理并警告，一年内不得再申请。不正当手段取得资质经确认的，撤销并警告，三年内不得再申请。 -/
inductive QualificationCase where
  | concealmentOrFalseMaterial
  | confirmedImproperAcquisition

def renewalBarYears : QualificationCase → Nat
  | .concealmentOrFalseMaterial => 1
  | .confirmedImproperAcquisition => 3

def withinRenewalBar (qualificationCase : QualificationCase) (elapsedFullYears : Nat) : Bool :=
  decide (elapsedFullYears < renewalBarYears qualificationCase)

theorem renewalBarsDifferAfterOneYear :
    withinRenewalBar .concealmentOrFalseMaterial 1 = false ∧
    withinRenewalBar .confirmedImproperAcquisition 1 = true := by decide

example : withinRenewalBar .concealmentOrFalseMaterial 0 = true := by decide
example : withinRenewalBar .confirmedImproperAcquisition 3 = false := by decide
```

</details>

### [阳泉市机动车和非道路移动机械排放污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa)

索引公布日 2026-08-07，施行日 2026-08-07。

> 第十一条　机动车排放检验机构应当依法取得资质并遵守下列规定：
> （一）按照国家和省规定的联网规范，与生态环境主管部门联网，保证监控设备正常运行，实时传输排放检验数据等信息；
> （二）按照规定的排气污染检验方法、技术规范和排放标准进行检验，并且如实出具检验报告；
> （三）建立质量、技术管理制度和机动车排气污染检验档案；
> （四）法律、法规规定的其他情形。

[第 11 条 · 机动车排放检验机构 · 查看 Lean 形式化](阳泉市机动车和非道路移动机械排放污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车排放检验机构。以联网、监控设备正常运行和实时传输编码第一项已列义务。 -/
def meetsNetworkDuties (connected operating realTime : Bool) : Bool :=
  connected && operating && realTime

theorem realTimeTransmissionRequired (connected operating realTime : Bool)
    (h : meetsNetworkDuties connected operating realTime = true) : realTime = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : meetsNetworkDuties true true true = true := by decide
example : meetsNetworkDuties true true false = false := by decide
```

</details>

> 第二十五条　违反本条例规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由市、县（区）人民政府生态环境等主管部门依法予以处罚。

[第 25 条 · 高排放非道路移动机械禁用区域 · 查看 Lean 形式化](阳泉市机动车和非道路移动机械排放污染防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高排放非道路移动机械禁用区域。机械属高排放、实际使用且使用地点位于禁用区时触发本条。 -/
def triggersAreaPenalty (highEmission used inRestrictedArea : Bool) : Bool :=
  highEmission && used && inRestrictedArea

theorem outsideRestrictedArea (highEmission used : Bool) :
    triggersAreaPenalty highEmission used false = false := by
  simp [triggersAreaPenalty]

example : triggersAreaPenalty true true true = true := by decide
example : triggersAreaPenalty true false true = false := by decide
```

</details>

### [阳泉市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c)

索引公布日 2019-04-08，施行日 2019-05-01。

> 第八条　市、县（区）爱卫会由同级人民政府有关部门、社会团体和相关单位组成，实行成员单位分工负责制，卫生健康、发展和改革、教育、公安、财政、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化和旅游、市场监督管理、体育行政主管部门和其他成员单位应当按照各自职责，共同做好爱国卫生工作。

[第 8 条 · 爱卫会成员单位的行政分工 · 查看 Lean 形式化](阳泉市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱卫会成员单位的行政分工。成员单位依各自职责共同做好爱国卫生工作。 -/
def memberDuty (member withinRemit : Bool) : Bool :=
  member && withinRemit

theorem memberDutyRequiresBoth (member withinRemit : Bool)
    (h : memberDuty member withinRemit = true) :
    member = true ∧ withinRemit = true := by
  cases member <;> cases withinRemit <;> simp_all [memberDuty]

example : memberDuty true true = true := by decide
example : memberDuty true false = false := by decide
example : memberDuty false true = false := by decide
```

</details>

> 第十六条　城市环境卫生治理应当达到以下标准：
> 1.  城市主次干道和街巷路面平整干净，照明完善，环境整洁；
> 2.  垃圾收集容器配置齐全，运输体系完善，收集运输设备设施密闭化，垃圾日产日清；
> 3.  公共厕所设置规范、布局合理、数量足够，保持清洁、卫生和设备设施完好；
> 4.  城市水面、绿地定时进行养护清洁，保持整洁美观；
> 5.  集贸市场卫生管理规范，环卫设施齐全，配备卫生管理和保洁人员，活禽经营有相对独立的区域；
> 6.  建筑工地符合国家卫生和环保标准，待建工地管理到位，围挡规范；
> 7.  居民区庭院、楼道保持干净卫生。

[第 16 条 · 道路垃圾公厕及绿地的卫生治理标准 · 查看 Lean 形式化](阳泉市爱国卫生条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路垃圾公厕及绿地的卫生治理标准。城市道路整洁平整、设施布局合理并保持卫生，垃圾日产日清及水绿定时养护 -/
def citySanitationSelectedStandards (urbanSanitation levelCleanStreets dailyWasteRemoval hygienicPublicToilets maintainedWaterAndGreenSpace : Bool) : Bool :=
  urbanSanitation && levelCleanStreets && dailyWasteRemoval && hygienicPublicToilets && maintainedWaterAndGreenSpace

theorem citySanitationSelectedStandardsBoundary :
    citySanitationSelectedStandards true true true true true = true ∧ citySanitationSelectedStandards true true true true false = false := by decide

example : citySanitationSelectedStandards true true true true true = true := by decide
example : citySanitationSelectedStandards true true true true false = false := by decide
```

</details>

> 第二十四条　禁止吸烟场所应当设置醒目的禁止吸烟标志，不得放置与吸烟有关的器具。
> 禁止吸烟标志的制作标准以及张贴规范，由市爱卫办统一规定。

[第 24 条 · 禁烟场所管理与标志规范 · 查看 Lean 形式化](阳泉市爱国卫生条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟场所管理与标志规范。禁烟场所应设置醒目标志且不得放置与吸烟有关的器具，制作标准及张贴规范由市爱卫办统一规定。 -/
def smokingSiteMeetsDuties (prohibited visibleSign utensilsPlaced : Bool) : Bool :=
  !prohibited || (visibleSign && !utensilsPlaced)

theorem smokingSiteRequiresSignAndNoUtensils (visibleSign utensilsPlaced : Bool)
    (h : smokingSiteMeetsDuties true visibleSign utensilsPlaced = true) :
    visibleSign = true ∧ utensilsPlaced = false := by
  cases visibleSign <;> cases utensilsPlaced <;> simp_all [smokingSiteMeetsDuties]

example : smokingSiteMeetsDuties true true false = true := by decide
example : smokingSiteMeetsDuties true false false = false := by decide
example : smokingSiteMeetsDuties true true true = false := by decide
```

</details>

### [阳泉市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6)

索引公布日 2024-04-09，施行日 2024-04-09。

> 第八条　抢险救灾、疫情防控等公共突发事件应对期间，街道办事处、乡（镇）人民政府指导物业服务人依法实施应急处置措施和其他管理措施。

[第 8 条 · 突发事件应对期间的行政指导 · 查看 Lean 形式化](阳泉市物业管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发事件应对期间的行政指导。抢险救灾应对期间，街道办事处或乡镇政府指导物业服务人依法实施处置及管理措施。 -/
inductive GuidanceBody where
  | subdistrict | township | other
def shouldGuideDuringDisasterResponse (body : GuidanceBody) (responseUnderway : Bool) : Bool :=
  responseUnderway && (match body with | .other => false | _ => true)
theorem disasterResponseGuidance :
    shouldGuideDuringDisasterResponse .subdistrict true = true ∧
    shouldGuideDuringDisasterResponse .township true = true := ⟨rfl, rfl⟩
example : shouldGuideDuringDisasterResponse .township true = true := rfl
example : shouldGuideDuringDisasterResponse .subdistrict false = false := rfl
```

</details>

> 第十一条　房屋的所有权人为业主。
> 物业的承租人或者实际使用物业的其他人为物业使用人。

[第 11 条 · 业主和物业使用人 · 查看 Lean 形式化](阳泉市物业管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主和物业使用人。房屋所有权人属于业主，承租人或其他实际使用物业的人属于物业使用人。 -/
def propertyRoles (ownsHouse tenant otherActualUser : Bool) : Bool × Bool :=
  (ownsHouse, tenant || otherActualUser)
theorem tenantIsPropertyUser (ownsHouse otherActualUser : Bool) :
    (propertyRoles ownsHouse true otherActualUser).2 = true := rfl
example : propertyRoles false true false = (false, true) := rfl
example : propertyRoles false false false ≠ (true, true) := by decide
```

</details>

> 第十三条　业主大会由物业管理区域内的全体业主组成，代表和维护全体业主在物业管理中的合法权益。
> 一个物业管理区域成立一个业主大会。
> 只有一个业主的，由其履行业主大会、业主委员会职责。
> 业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。

[第 13 条 · 少数业主共同履职 · 查看 Lean 形式化](阳泉市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 少数业主共同履职。已有多名业主且人数较少时，只有全体一致同意不成立业主大会，方适用共同履职例外 -/
def jointOwnerDuties (owners : Nat) (few unanimous : Bool) : Bool :=
  decide (1 < owners) && few && unanimous

theorem dissentPrecludesJointDuties (owners : Nat) (few : Bool) :
    jointOwnerDuties owners few false = false := by
  simp [jointOwnerDuties]

example : jointOwnerDuties 3 true true = true := by decide
example : jointOwnerDuties 3 false true = false := by decide
example : jointOwnerDuties 1 true true = false := by decide
```

</details>

> 第五十一条　物业保修期届满后，共有部分、共用设施设备的日常维修在物业费中列支。
> 物业保修期届满后，共有部分、共用设施设备的大修、中修、更新和改造费用，已经设立专项维修资金的，按照有关规定申请使用在专项维修资金中列支；无专项维修资金的，由共有该物业的业主按照各自拥有的房屋建筑面积比例共同承担。
> 人为造成物业共有部分、共用设施设备的损坏的，维修费用由责任人承担。

[第 51 条 · 保修期届满后共有物业大修、中修、更新和改造 · 查看 Lean 形式化](阳泉市物业管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保修期届满后共有物业大修、中修、更新和改造。在条文第二款所列项目中，无专项维修资金时，共有业主按所拥有的房屋建筑面积比例分担 -/
def ownerCostShare (ownerArea totalArea cost payment : Nat) : Prop :=
  0 < totalArea ∧ payment * totalArea = ownerArea * cost

theorem doubleAreaDoubleShare (area total cost first second : Nat)
    (hfirst : ownerCostShare (2 * area) total cost first)
    (hsecond : ownerCostShare area total cost second) : first = 2 * second := by
  apply Nat.eq_of_mul_eq_mul_right hfirst.1
  calc
    first * total = (2 * area) * cost := hfirst.2
    _ = 2 * (area * cost) := Nat.mul_assoc 2 area cost
    _ = (2 * second) * total := by rw [← hsecond.2, Nat.mul_assoc]

example : ownerCostShare 80 200 500 200 := by unfold ownerCostShare; decide
example : ¬ ownerCostShare 80 200 500 250 := by unfold ownerCostShare; decide
```

</details>

### [阳泉市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176)

索引公布日 2024-04-09，施行日 2024-05-01。

> 第三十三条　电动自行车停放影响行人和车辆正常通行的，公安机关交通管理部门可以将其拖移、搬离至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放，并及时告知电动自行车所有权人在限期内领取。

[第 33 条 · 电动自行车停放影响正常通行 · 查看 Lean 形式化](阳泉市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车停放影响正常通行。拖移或搬离可选两类停放地点，并应及时告知所有权人限期领取。 -/
def compliantRelocation (obstructsPassage nonObstructingSite designatedSite timelyOwnerNotice : Bool) : Bool :=
  obstructsPassage && (nonObstructingSite || designatedSite) && timelyOwnerNotice

theorem relocation_requires_notice (obstructsPassage nonObstructingSite designatedSite : Bool) :
    compliantRelocation obstructsPassage nonObstructingSite designatedSite false = false := by
  simp [compliantRelocation]

example : compliantRelocation true false true true = true := by decide
example : compliantRelocation true false false true = false := by decide
example : compliantRelocation false true true true = false := by decide
```

</details>

> 第三十八条　对违反本条例规定，情节轻微未影响道路通行的，公安机关交通管理部门应当坚持教育为主，处罚与教育相结合，指出违法行为，给予口头警告后放行。

[第 38 条 · 电动自行车轻微违法处理 · 查看 Lean 形式化](阳泉市电动自行车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车轻微违法处理。违法情节轻微且不影响道路通行时，指出违法行为并给予口头警告后放行。 -/
def warningReleaseApplies (violation minor affectsPassage : Bool) : Bool :=
  violation && minor && !affectsPassage

theorem obstruction_excludes_warning_release (violation minor : Bool) :
    warningReleaseApplies violation minor true = false := by
  simp [warningReleaseApplies]

example : warningReleaseApplies true true false = true := by decide
example : warningReleaseApplies true false false = false := by decide
example : warningReleaseApplies false true false = false := by decide
```

</details>

### [阳泉市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860)

索引公布日 2024-10-08，施行日 2025-01-01。

> 第十五条　电梯使用单位是指实际行使电梯使用管理权的单位，符合下列情形之一的为电梯使用单位：
> （一）新安装未移交所有权人的，项目建设单位是使用单位；
> （二）单一产权且自行管理的，电梯所有权人是使用单位；
> （三）委托物业服务企业等市场主体管理的，受委托方是使用单位；
> （四）出租房屋内安装的电梯或者出租电梯的，出租单位是使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定；
> （五）属于共有产权的，共有人须委托物业服务企业、维护保养单位或者专业公司等市场主体管理电梯，受委托方是使用单位。
> 除上述情形之外无法确定使用单位的，由电梯所在地乡（镇）人民政府、街道办事处协调确定使用单位，或者由电梯所在地乡（镇）人民政府、街道办事处承担使用单位责任。
> 未明确电梯使用单位的，电梯不得投入使用。

[第 15 条 · 出租情形的使用单位认定 · 查看 Lean 形式化](阳泉市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租情形的使用单位认定。出租房屋内安装的电梯或出租电梯，适用出租单位的默认认定须无法律另定且无当事人另约 -/
def LessorDefaultApplies (inRentedPremises elevatorRented otherLaw otherAgreement : Bool) : Bool :=
  (inRentedPremises || elevatorRented) && !otherLaw && !otherAgreement

theorem lessorIsDefaultUser (inRentedPremises elevatorRented otherLaw otherAgreement : Bool) :
    LessorDefaultApplies inRentedPremises elevatorRented otherLaw otherAgreement = true ↔
      (inRentedPremises = true ∨ elevatorRented = true) ∧
        otherLaw = false ∧ otherAgreement = false := by
  cases inRentedPremises <;> cases elevatorRented <;> cases otherLaw <;>
    cases otherAgreement <;> decide

example : LessorDefaultApplies true false false false = true := by decide
example : LessorDefaultApplies false true false true = false := by decide
example : LessorDefaultApplies true false true false = false := by decide
```

</details>

### [阳泉市红色文化资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46)

索引公布日 2021-12-09，施行日 2022-01-01。

> 第六条　文化和旅游、退役军人事务、规划和自然资源、公安、城市管理等部门和单位，按照各自职责做好红色文化资源保护传承工作。

[第 6 条 · 各部门职责 · 查看 Lean 形式化](阳泉市红色文化资源保护传承条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各部门职责。列举主管部门及其他单位依职责承担保护传承工作。 -/
inductive PreservationBody where
  | cultureTourism | veteransAffairs | planningResources | publicSecurity | cityManagement | other
def preservationDuty (body : PreservationBody) (withinRemit otherRelevant : Bool) : Bool :=
  withinRemit && (match body with | .other => otherRelevant | _ => true)
theorem preservationFollowsRemit (body : PreservationBody) (otherRelevant : Bool) :
    preservationDuty body false otherRelevant = false := rfl
example : preservationDuty .cultureTourism true false = true := rfl
example : preservationDuty .other true false = false := rfl
```

</details>

> 第十条　市、县(区)人民政府文化和旅游行政主管部门会同同级退役军人事务行政主管部门、档案和史志研究机构根据红色文化资源调查认定的实际情况，确定备选名单，按照有关规定经批准后，由市、县（区）人民政府公布本级红色文化资源保护名录。
> 县（区）人民政府应当在列入保护名录的有关红色文化资源设置保护标志。

[第 10 条 · 保护名录公布 · 查看 Lean 形式化](阳泉市红色文化资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录公布。候选名单以调查认定情况为依据，经有关批准后由本级政府公布 -/
def publicationTriggered (surveyBased jointlyIdentified approved : Bool) : Bool :=
  surveyBased && jointlyIdentified && approved

theorem approvalRequiredForPublication (surveyBased jointlyIdentified : Bool) :
    publicationTriggered surveyBased jointlyIdentified false = false := by
  cases surveyBased <;> cases jointlyIdentified <;> rfl

example : publicationTriggered true true true = true := rfl
example : publicationTriggered true true false = false := rfl
```

</details>

> 第十二条　在列入保护名录的红色文化资源保护范围内，不得从事下列行为:
> 1.  在旧址、遗址、故居、旧居上刻划、涂抹；
> 2.  擅自设置、刻划、涂抹、损毁、移动、拆除红色文化资源保护标志；
> （三）倾倒、焚烧垃圾和其他废弃物；
> （四）采石、采矿、挖沙、开荒、砍伐、取土；
> （五）生产、储存或者使用易燃、易爆、腐蚀性等物品；
> （六）擅自进行建设工程或者爆破、钻探、挖掘等作业；
> （七）擅自改建、扩建、迁移、损毁、拆除旧址、遗址、故居、旧居；
> （八）以歪曲、贬损、丑化等方式利用红色文化资源；
> （九）其他影响、危害、破坏红色文化资源的行为。

[第 12 条 · 列名资源保护范围内的民事行政禁止 · 查看 Lean 形式化](阳泉市红色文化资源保护传承条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列名资源保护范围内的民事行政禁止。刻划涂抹、擅动保护标志、处置废弃物、采挖砍伐、擅建、擅改遗址及贬损性使用等列举行为受到禁止。 -/
inductive Article12Case where
  | defaceSite
  | tamperSigns
  | dumpOrBurnWaste
  | extractOrClear
  | unauthorizedConstruction
  | alterProtectedSite
  | derogatoryUse
  | other
def heritageConductProhibited (c : Article12Case) (withinScope otherQualifies : Bool) : Bool :=
  let listed := match c with
    | .defaceSite => true
    | .tamperSigns => true
    | .dumpOrBurnWaste => true
    | .extractOrClear => true
    | .unauthorizedConstruction => true
    | .alterProtectedSite => true
    | .derogatoryUse => true
    | .other => otherQualifies
  withinScope && listed
theorem heritageConductProhibitedListed : heritageConductProhibited .defaceSite true false = true := rfl
example : heritageConductProhibited .derogatoryUse true false = true := rfl
example : heritageConductProhibited .other true false = false := rfl
```

</details>

> 第十七条　国有红色文化资源应当向公众免费开放。
> 除法律规定不宜公开的外，红色文化资源档案和相关数据信息应当向社会公开，便于公众查询。

[第 17 条 · 档案与相关数据公开 · 查看 Lean 形式化](阳泉市红色文化资源保护传承条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案与相关数据公开。红色文化资源档案及相关数据应向社会公开，法律规定不宜公开的除外 -/
def disclosureRequired (resourceArchive relatedData legallyUnsuitable : Bool) : Bool :=
  (resourceArchive || relatedData) && !legallyUnsuitable

theorem statutoryExceptionBlocksDisclosure (resourceArchive relatedData : Bool) :
    disclosureRequired resourceArchive relatedData true = false := by
  cases resourceArchive <;> cases relatedData <;> rfl

example : disclosureRequired false true false = true := rfl
example : disclosureRequired true false true = false := rfl
```

</details>

> 第三十一条　本条例所称红色文化资源，是指五四运动以来，中国共产党领导团结各族人民在革命、建设、改革过程中形成的具有历史价值、教育意义、纪念意义的下列资源：
> （一）"中共创建第一城"、"百团大战"、"七亘大捷"等重大事件、会议、战役的旧址、遗址、纪念设施或者场所等；
> （二）重要人物的故居、旧居、活动地、墓地、殉难地和遗物、事迹等；
> （三）重要文献、手稿、文电、报刊、声像资料和代表性实物等档案；
> （四）其他具有代表性的红色文化资源。

[第 31 条 · 资源定义 · 查看 Lean 形式化](阳泉市红色文化资源保护传承条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资源定义。资源须具备历史时期、形成背景及原文所定价值或意义，并属于列举类别或有代表性的其他资源。 -/
inductive HeritageResource where
  | eventSite | personMaterial | archive | other
def qualifiesHeritage (category : HeritageResource)
    (sinceMayFourth historicalContext significance representative : Bool) : Bool :=
  sinceMayFourth && historicalContext && significance &&
    (match category with | .other => representative | _ => true)
theorem heritageNeedsContext (category : HeritageResource) (period significance representative : Bool) :
    qualifiesHeritage category period false significance representative = false := by
  cases period <;> rfl
example : qualifiesHeritage .archive true true true false = true := rfl
example : qualifiesHeritage .other true true true false = false := rfl
```

</details>

### [阳泉市道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5)

索引公布日 2018-04-23，施行日 2018-07-01。

> 第十一条　向本市公安机关交通管理部门申领机动车驾驶证，应当提交本人身份证明，非本市辖区居民还应当提供有效期内本市的居住证明。

[第 11 条 · 申领时的材料 · 查看 Lean 形式化](阳泉市道路交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申领时的材料。向本市公安机关交通管理部门申领机动车驾驶证时，居民须提供本人身份证明，非本市辖区居民另须提供有效期内本市的居住证明。 -/
def meetsLicenseDocumentRule (hasIdentity localResident hasValidCityResidenceProof : Bool) : Bool :=
  hasIdentity && (localResident || hasValidCityResidenceProof)

theorem nonlocalApplicantDocuments (hasValidCityResidenceProof : Bool) :
    meetsLicenseDocumentRule true false hasValidCityResidenceProof = hasValidCityResidenceProof := by
  rfl

example : meetsLicenseDocumentRule true true false = true := rfl
example : meetsLicenseDocumentRule true false false = false := rfl
example : meetsLicenseDocumentRule false false true = false := rfl
```

</details>

> 第三十五条　因发生道路交通事故依法扣留的涉案车辆，按照有关规定集中统一存放于公安机关交通管理部门指定或者备案的停车场，车辆停车费用由承办案件的公安机关交通管理部门承担。
> 事故处理完毕，公安机关交通管理部门应当开具车辆返还通知书，并及时通知当事人领取；当事人未能按时领取所扣留的事故车辆，所产生的停车费用由当事人承担。

[第 35 条 · 停车费用的承担 · 查看 Lean 形式化](阳泉市道路交通安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车费用的承担。依法扣留的事故涉案车辆，扣留停车费用由承办案件的公安机关交通管理部门承担。事故处理完毕，因当事人未按时领取所产生的费用由当事人承担。 -/
inductive ParkingCostKind where
  | duringDetention
  | causedByLateCollection

inductive ParkingCostPayer where
  | handlingTrafficAuthority
  | party

def parkingCostPayer : ParkingCostKind → ParkingCostPayer
  | .duringDetention => .handlingTrafficAuthority
  | .causedByLateCollection => .party

theorem detainedVehicleParkingCosts :
    parkingCostPayer .duringDetention = .handlingTrafficAuthority ∧
    parkingCostPayer .causedByLateCollection = .party := ⟨rfl, rfl⟩

example : parkingCostPayer .causedByLateCollection = .party := rfl
example : parkingCostPayer .duringDetention ≠ .party := by
  intro equal
  cases equal
```

</details>

### [阳泉市野外用火管理规定](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4)

索引公布日 2025-11-28，施行日 2025-12-01。

> 第七条　在森林、草原、林地及其边缘，禁止下列野外用火行为：
> （一）燃放烟花爆竹、烧纸、焚香、点蜡等祭祀殡葬用火；
> （二）吸烟、烤火、野炊、烧烤、火把照明、点放孔明灯、焚烧垃圾；
> （三）烧灰积肥、烧荒燎堰、焚烧秸秆；
> （四）法律、法规禁止的其他野外用火行为。
> 森林、草原、林地及其边缘的范围，市、县（区）人民政府根据本行政区域的实际情况划定，并向社会公布。

[第 7 条 · 第二款的区域划定和公开职责 · 查看 Lean 形式化](阳泉市野外用火管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的区域划定和公开职责。将市、县（区）人民政府作为区域划定职责主体，划定后向社会公布。 -/
inductive BoundaryAuthority where
  | municipalGovernment | countyOrDistrictGovernment | other

def isBoundaryAuthority : BoundaryAuthority → Bool
  | .municipalGovernment | .countyOrDistrictGovernment => true
  | .other => false

def mustPublishBoundary (authority : BoundaryAuthority) (designated : Bool) : Bool :=
  isBoundaryAuthority authority && designated

theorem designatedBoundaryRequiresPublication (authority : BoundaryAuthority)
    (eligible : isBoundaryAuthority authority = true) :
    mustPublishBoundary authority true = true := by
  simp [mustPublishBoundary, eligible]

example : mustPublishBoundary .countyOrDistrictGovernment true = true := by decide
example : mustPublishBoundary .other true = false := by decide
example : mustPublishBoundary .municipalGovernment false = false := by decide
```

</details>

> 第九条　工矿企业在森林、草原、林地及其边缘范围内进行生产作业，应当建立用火防火安全管理制度，做好责任范围内的防火工作。

[第 9 条 · 工矿企业在法定范围内生产作业时的制度义务 · 查看 Lean 形式化](阳泉市野外用火管理规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工矿企业在法定范围内生产作业时的制度义务。工矿企业在条文指定范围内进行生产作业时应建立用火防火安全管理制度。 -/
def mustEstablishFireSafetySystem (industrialOrMining withinArea producing : Bool) :
    Bool :=
  industrialOrMining && withinArea && producing

theorem noProductionNoArticleNineTrigger (enterprise area : Bool) :
    mustEstablishFireSafetySystem enterprise area false = false := by
  simp [mustEstablishFireSafetySystem]

example : mustEstablishFireSafetySystem true true true = true := by decide
example : mustEstablishFireSafetySystem true false true = false := by decide
example : mustEstablishFireSafetySystem false true true = false := by decide
```

</details>

> 第十二条　因防治病虫鼠害、冻害等特殊情形或者进行爆破、勘察、施工等活动，确需在森林、草原、林地及其边缘范围内用火的，应当依法办理批准手续，并按照要求采取防火措施。

[第 12 条 · 例外野外用火审批 · 查看 Lean 形式化](阳泉市野外用火管理规定.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 例外野外用火审批。特殊情形或条列活动确需在森林草原林地或边缘用火须依法批准 -/
def outdoorFireApprovalRequired (coveredLandOrEdge specialCircumstance listedActivity useOfFireNecessary : Bool) : Bool :=
  coveredLandOrEdge && (specialCircumstance || listedActivity) && useOfFireNecessary

theorem outdoorFireApprovalRequiredBoundary :
    outdoorFireApprovalRequired true true true true = true ∧ outdoorFireApprovalRequired true true true false = false := by decide

example : outdoorFireApprovalRequired true true true true = true := by decide
example : outdoorFireApprovalRequired true true true false = false := by decide
```

</details>

### [阳泉市集中供热条例](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e)

索引公布日 2020-04-13，施行日 2020-07-01。

> 第五条　[城乡集中供热专项规划由市、县供热行政主管部门会同发展和改革、]{.mark}工业和信息化、[规划和自然资源、生态环境、住房和城乡建设等有关部门共同编制，经批准后组织实施。]{.mark}

[第 5 条 · 专项规划的编制与实施 · 查看 Lean 形式化](阳泉市集中供热条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划的编制与实施。市县供热主管部门会同列举部门共同编制，批准后组织实施。 -/
def planMayBeImplemented (heatAuthority jointDepartments approved : Bool) : Bool :=
  heatAuthority && jointDepartments && approved
theorem noImplementationBeforeApproval (a b : Bool) :
    planMayBeImplemented a b false = false := by cases a <;> cases b <;> rfl
example : planMayBeImplemented true true true = true := rfl
example : planMayBeImplemented true false true = false := rfl
```

</details>

> 第八条　集中供热工程竣工验收时，建设单位应当通知供热行政主管部门参加；在验收合格之日起十五日内，建设单位应当将集中供热工程竣工验收资料等有关档案，报住房和城乡建设行政主管部门备案。
> 集中供热工程未经验收或者验收不合格的[，不得]{.mark}交付[使用。]{.mark}

[第 8 条 · 竣工验收档案备案 · 查看 Lean 形式化](阳泉市集中供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收档案备案。验收合格后十五日内报住房和城乡建设行政主管部门备案。 -/
def filingWithinTime (passed : Bool) (daysAfterAcceptance : Nat) : Bool :=
  passed && decide (daysAfterAcceptance ≤ 15)

theorem filingOnDayFifteen : filingWithinTime true 15 = true := by decide

example : filingWithinTime true 14 = true := by decide
example : filingWithinTime true 16 = false := by decide
example : filingWithinTime false 2 = false := by decide
```

</details>

> 第二十条　供热期内除不可抗力因素或者用户责任影响正常供热外，供热企业应当保证居民热用户的卧室、起居室内的温度全天不低于十八摄氏度。
> 非居民热用户的室内温度标准，由供用热双方合同约定。

[第 20 条 · 居民热用户温度要求 · 查看 Lean 形式化](阳泉市集中供热条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民热用户温度要求。供热期内且正常供热未受不可抗力或用户责任影响时，卧室、起居室全天均须至少十八摄氏度。 -/
def violatesRoomTemperatureFloor (heatingSeason forceMajeureImpact userFaultImpact : Bool)
    (bedroomMin livingRoomMin : Int) : Bool :=
  heatingSeason && !forceMajeureImpact && !userFaultImpact &&
    (decide (bedroomMin < 18) || decide (livingRoomMin < 18))

theorem bothRoomsAtThreshold :
    violatesRoomTemperatureFloor true false false 18 18 = false := by decide

example : violatesRoomTemperatureFloor true false false 18 17 = true := by decide
example : violatesRoomTemperatureFloor true true false 17 18 = false := by decide
example : violatesRoomTemperatureFloor true false true 17 18 = false := by decide
```

</details>

> 第二十四条　未经供热企业同意，热用户不得有下列影响供热设施正常运行的行为:
> 1.  室内装修或者其他设施严重遮挡散热器；
> 2.  私自锁闭楼道、管道井等公共区域，阻碍供热企业工作人员检查、维护、抢修供热设施；
> （三）私自增设散热器、供热管道热交换装置，私自扩大用热面积或者私接入网；
> （四）私自排放或者取用供热用水；
> （五）私自改变采暖方式和用热性质；
> （六）其他影响供热设施正常运行的行为。

[第 24 条 · 热用户的行为限制 · 查看 Lean 形式化](阳泉市集中供热条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热用户的行为限制。未经供热企业同意时，列举的妨碍、改变等行为及其他影响正常运行的行为受到禁止。 -/
inductive Article24Case where
  | obstructRadiator
  | lockSharedAccess
  | unauthorizedNetworkChanges
  | takeHeatingWater
  | alterUse
  | other
def heatingUserProhibited (c : Article24Case) (consent otherQualifies : Bool) : Bool :=
  let listed := match c with
    | .obstructRadiator => true
    | .lockSharedAccess => true
    | .unauthorizedNetworkChanges => true
    | .takeHeatingWater => true
    | .alterUse => true
    | .other => otherQualifies
  !consent && listed
theorem heatingUserProhibitedListed : heatingUserProhibited .obstructRadiator false false = true := rfl
example : heatingUserProhibited .alterUse false false = true := rfl
example : heatingUserProhibited .other false false = false := rfl
```

</details>

> 第三十条　有下列情形之一，供热企业不承担室内温度不达标准责任，不予退还热费：
> 1.  热用户违反本条例第十七条第二款规定，危害、损毁供热设施的；
> 2.  热用户违反本条例第二十四条规定，影响供热设施正常运行的；
> 3.  其他不可抗力因素。

[第 30 条 · 室温不达标责任与热费 · 查看 Lean 形式化](阳泉市集中供热条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室温不达标责任与热费。用户违反指定条款并危害或影响设施，或者遇不可抗力时，该条免除供热企业责任且不退费。 -/
inductive Article30Case where
  | damageUnder17
  | disruptionUnder24
  | forceMajeure
  | other
def heatLiabilityAndRefundException (c : Article30Case) : Bool :=
  let listed := match c with
    | .damageUnder17 => true
    | .disruptionUnder24 => true
    | .forceMajeure => true
    | .other => false
  listed
theorem heatLiabilityAndRefundExceptionListed : heatLiabilityAndRefundException .damageUnder17 = true := rfl
example : heatLiabilityAndRefundException .forceMajeure = true := rfl
example : heatLiabilityAndRefundException .other = false := rfl
```

</details>

> 第三十九条　本条例中下列用语的含义:
> 1.  两部制热价，指的是热价由基本热价和计量热价两部分构成。基本热价，也就是供暖基础费，基本热价=现行建筑面积热价×规定的基本热价比例；计量热价，根据热用量收取，计量热价=（现行建筑面积热价×规定的计量热价比例）÷单位面积耗热量。分户计量用户需要交纳的取暖费用=基本热费＋计量热费=基本热价×供热面积＋计量热价×热表读数；
> 2.  建筑围护结构，指的是围合建筑空间四周的墙体、门、窗等，构成建筑空间,抵御环境不利影响的构件(也包括某些配件)。

[第 39 条 · 两部制热价和建筑围护结构 · 查看 Lean 形式化](阳泉市集中供热条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两部制热价和建筑围护结构。按面积计基础费、按热表读数计计量费，围护结构包括围合且抵御环境影响的构件及相关配件。 -/
def meteredHeatingChargeDenominator (ratioScale unitHeat : Nat) : Nat :=
  ratioScale * unitHeat

-- The charge is the numerator divided by meteredHeatingChargeDenominator.
def meteredHeatingChargeNumerator (areaRate basicRatio meterRatio unitHeat area reading : Nat) : Nat :=
  areaRate * basicRatio * area * unitHeat + areaRate * meterRatio * reading
def buildingEnvelopeComponent (enclosesAndProtects associatedAccessory : Bool) : Bool :=
  enclosesAndProtects || associatedAccessory
theorem zeroMeterReadingCharge :
    meteredHeatingChargeNumerator 20 1 1 2 10 0 = 100 * meteredHeatingChargeDenominator 2 2 := by decide
example : meteredHeatingChargeNumerator 20 1 1 2 10 6 = 130 * meteredHeatingChargeDenominator 2 2 := by decide
example : buildingEnvelopeComponent false false = false := rfl
```

</details>

### [阳泉市非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60)

索引公布日 2026-08-07，施行日 2026-09-01。

> 第四条　非物质文化遗产保护工作应当坚持中国共产党的领导，坚持政府主导、部门负责、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针。

[第 4 条 · 非物质文化遗产保护的组织原则 · 查看 Lean 形式化](阳泉市非物质文化遗产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产保护的组织原则。保护工作由政府主导、部门负责并有社会参与。 -/
def organizationPrinciples (governmentLeads departmentsResponsible socialParticipation : Bool) : Bool :=
  governmentLeads && departmentsResponsible && socialParticipation

theorem organization_requires_department_responsibility (governmentLeads socialParticipation : Bool) :
    organizationPrinciples governmentLeads false socialParticipation = false := by
  cases governmentLeads <;> cases socialParticipation <;> decide

example : organizationPrinciples true true true = true := by decide
example : organizationPrinciples true true false = false := by decide
```

</details>

> 第二十五条　本条例自2026年9月1日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [阳泉市黑热病防治规定](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a)

索引公布日 2020-12-15，施行日 2020-12-15。

> 第六条　市、县（区）人民政府公安机关负责收容流浪犬，排查家养犬只带病情况，依法处理带病犬只，防止转移、买卖病犬或者疑似病犬。
> 市、县（区）人民政府农业农村部门负责犬只检测、疫情处置、犬尸无害化处理等监督管理工作，查验犬只养殖、交易、诊疗等动物防疫措施。
> 市、县（区）人民政府住房和城乡建设、城市管理部门负责白蛉消杀和依法查处养犬人妨害市容环境卫生的行为。
> 市、县（区）人民政府司法行政、交通运输、医疗保障等其他相关部门按照各自职责，共同做好黑热病防治工作。

[第 6 条 · 第三款 · 查看 Lean 形式化](阳泉市黑热病防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。市、县（区）政府住房和城乡建设、城市管理部门依法查处养犬人妨害市容环境卫生的行为。 -/
inductive LocalTier where
  | city | countyOrDistrict | township
  deriving DecidableEq

inductive LocalOffice where
  | housingAndUrbanRuralConstruction | urbanManagement | other
  deriving DecidableEq

def amenityRemit (tier : LocalTier) (office : LocalOffice) (ownerObstructs : Bool) : Prop :=
  (tier = .city ∨ tier = .countyOrDistrict) ∧
    (office = .housingAndUrbanRuralConstruction ∨ office = .urbanManagement) ∧
    ownerObstructs = true

theorem amenityRemit_iff (tier : LocalTier) (office : LocalOffice) (obstructs : Bool) :
    amenityRemit tier office obstructs ↔
      (tier = .city ∨ tier = .countyOrDistrict) ∧ obstructs = true ∧
        (office = .housingAndUrbanRuralConstruction ∨ office = .urbanManagement) := by
  unfold amenityRemit
  constructor
  · rintro ⟨level, department, conduct⟩
    exact ⟨level, conduct, department⟩
  · rintro ⟨level, conduct, department⟩
    exact ⟨level, department, conduct⟩

example : amenityRemit .countyOrDistrict .urbanManagement true := by
  unfold amenityRemit
  decide

example : ¬ amenityRemit .township .urbanManagement true := by
  unfold amenityRemit
  decide
```

</details>

> 第十条　犬只经营、诊疗机构发现犬只患有或者疑似患有内脏利什曼病时,应当立即向所在地市、县（区）人民政府农业农村部门报告，并依法采取隔离等控制措施，防止疫情扩散，不得随意丢弃病死犬只或者犬只病理组织。

[第 10 条 · 患病或疑似患病的报告义务 · 查看 Lean 形式化](阳泉市黑热病防治规定.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 患病或疑似患病的报告义务。犬只经营诊疗机构发现患病或疑似患病应立即报所在地市或县区农业农村部门 -/
def dogDiseaseNotification (canineBusinessOrClinic diagnosedDisease suspectedDisease immediateReport cityAgricultureAuthority countyDistrictAgricultureAuthority : Bool) : Bool :=
  canineBusinessOrClinic && (diagnosedDisease || suspectedDisease) && immediateReport && (cityAgricultureAuthority || countyDistrictAgricultureAuthority)

theorem dogDiseaseNotificationBoundary :
    dogDiseaseNotification true true true true true true = true ∧ dogDiseaseNotification true true true false true true = false := by decide

example : dogDiseaseNotification true true true true true true = true := by decide
example : dogDiseaseNotification true true true false true true = false := by decide
```

</details>

> 第十八条　违反本规定，卫生健康行政主管部门有下列行为之一，由同级人民政府或者上级人民政府卫生健康行政部门责令改正，通报批评；造成黑热病传播、流行或者其他严重后果的，对负有责任的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）未依法履行黑热病疫情报告职责，隐瞒、谎报、缓报黑热病疫情的；
> （二）发生或者可能发生黑热病传播时未及时采取预防、控制措施的。

[第 18 条 · 首段前分句 · 查看 Lean 形式化](阳泉市黑热病防治规定.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首段前分句。卫生健康行政主管部门有本条所列行为之一时，同级人民政府或上级政府卫生健康行政部门责令改正并通报批评。 -/
inductive CorrectingAuthority where
  | peerGovernment | superiorHealthDepartment | other
  deriving DecidableEq

def listedBreachCorrection (listedBreach : Bool) (authority : CorrectingAuthority) : Prop :=
  listedBreach = true ∧ (authority = .peerGovernment ∨ authority = .superiorHealthDepartment)

theorem listedBreachCorrection_routes (listedBreach : Bool) :
    listedBreachCorrection listedBreach .peerGovernment ↔
      listedBreachCorrection listedBreach .superiorHealthDepartment := by
  constructor
  · intro h
    exact ⟨h.1, Or.inr rfl⟩
  · intro h
    exact ⟨h.1, Or.inl rfl⟩

example : listedBreachCorrection true .superiorHealthDepartment := by
  unfold listedBreachCorrection
  decide

example : ¬ listedBreachCorrection false .peerGovernment := by
  unfold listedBreachCorrection
  decide

example : ¬ listedBreachCorrection true .other := by
  unfold listedBreachCorrection
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [阳泉市住宅专项维修资金管理办法](原文/阳泉市住宅专项维修资金管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](阳泉市住宅专项维修资金管理办法.lean#L73) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 8 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L27) · [第 11 条 · 期限余量](数值规则.lean#L11) · [第 12 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 13 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 16 条 · 业主参与及过半同意](条文补录201.lean#L30) · [17](阳泉市住宅专项维修资金管理办法.lean#L11) · [18](阳泉市住宅专项维修资金管理办法.lean#L36) · [第 19 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [20](阳泉市住宅专项维修资金管理办法.lean#L86) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 可选办理方式](条文补录3101.lean#L12) · [23](阳泉市住宅专项维修资金管理办法.lean#L123) · [第 24 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 25 条 · 制定编制主体](条文补录2201.lean#L12) · [第 26 条 · 业主参与及过半同意](条文补录201.lean#L47) · [第 27 条 · 业主参与及过半同意](条文补录201.lean#L69) · [28](阳泉市住宅专项维修资金管理办法.lean#L146) · [第 29 条 · 工作日数余量](条文补录001.lean#L14) · [第 30 条 · 数量下限](条文补录101.lean#L13) · [第 31 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L15) · [第 33 条 · 并列义务](条文补录401.lean#L28) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 35 条 · 加强工作](条文补录1701.lean#L12) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 37 条 · 责任转致核对](条文补录3301.lean#L12) · [第 38 条 · 刑事责任分支](条文补录14802.lean#L13) · [第 39 条 · 罚款上限](条文补录101.lean#L30) · [第 40 条 · 日数余量](条文补录001.lean#L35) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 43 条 · 何时开始施行](条文补录14201.lean#L14) |
| [阳泉市农村自建房屋质量管理办法](原文/阳泉市农村自建房屋质量管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L34) · [第 6 条 · 义务](行为规范001.lean#L38) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L42) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 13 条 · 条件禁止](条文补录401.lean#L41) · [第 14 条 · 义务](行为规范001.lean#L46) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 16 条 · 及时办理](条文补录1201.lean#L13) · [第 17 条 · 并列两项任务](条文补录1101.lean#L26) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 19 条 · 责任转致核对](条文补录3301.lean#L26) · [20](阳泉市农村自建房屋质量管理办法.lean#L11) · [第 21 条 · 罚款区间](数值规则.lean#L26) · [第 22 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [第 24 条 · 何时开始施行](条文补录001.lean#L48) |
| [阳泉市地方立法条例](原文/阳泉市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L53) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L57) · [第 15 条 · 公示公开要求](条文补录2401.lean#L11) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 17 条 · 分句条件义务](条文补录601.lean#L27) · [第 18 条 · 办理管理主体](条文补录2201.lean#L25) · [第 19 条 · 可选行为记录](条文补录9901.lean#L12) · [第 20 条 · 并列行为核对](条文补录2301.lean#L12) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 22 条 · 阶段义务](条文补录501.lean#L15) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 24 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L67) · [第 26 条 · 主体许可行为](条文补录901.lean#L12) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 28 条 · 过半数](条文补录101.lean#L41) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 30 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 32 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 33 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 35 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 37 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 38 条 · 派员职责核对](条文补录2801.lean#L26) · [第 39 条 · 条件义务](条文补录401.lean#L80) · [第 40 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 41 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 42 条 · 会议承办候选逐项核对](条文补录6601.lean#L10) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 45 条 · 报告报送要求](条文补录2401.lean#L24) · [46](阳泉市地方立法条例.lean#L13) · [第 47 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 48 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 49 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 50 条 · 过半数](条文补录101.lean#L55) · [第 51 条 · 可选办理方式](条文补录3101.lean#L54) · [第 52 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L28) · [第 53 条 · 可选决策程序](条文补录3101.lean#L68) · [第 54 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 55 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 56 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 57 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 58 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 59 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 60 条 · 过半数](条文补录101.lean#L69) · [61](阳泉市地方立法条例.lean#L43) · [第 62 条 · 条件义务](条文补录401.lean#L93) · [第 63 条 · 义务](行为规范001.lean#L61) · [第 64 条 · 分句条件义务](条文补录601.lean#L40) · [第 65 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 66 条 · 主体权利行使](条文补录901.lean#L25) · [第 67 条 · 日数余量](条文补录001.lean#L61) · [第 68 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 69 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 70 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 71 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 72 条 · 日数余量](条文补录001.lean#L75) · [第 73 条 · 条件义务](条文补录401.lean#L106) · [第 74 条 · 日数余量](条文补录001.lean#L89) · [第 75 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 76 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 77 条 · 义务](行为规范001.lean#L65) · [第 78 条 · 何时开始施行](条文补录14201.lean#L28) |
| [阳泉市城市供水和节约用水管理条例](原文/阳泉市城市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 机构身份与职责记录](条文补录14801.lean#L10) · [第 6 条 · 会同办理](条文补录1201.lean#L26) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 13 条 · 决定审批主体](条文补录2201.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L72) · [第 15 条 · 日数余量](条文补录001.lean#L103) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 分句条件义务](条文补录601.lean#L53) · [18](阳泉市城市供水和节约用水管理条例.lean#L11) · [第 19 条 · 提前量](条文补录101.lean#L83) · [第 20 条 · 阶段义务](条文补录501.lean#L28) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 分项禁止](条文补录301.lean#L46) · [第 23 条 · 义务](行为规范001.lean#L76) · [第 24 条 · 条件义务](条文补录401.lean#L119) · [第 25 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 26 条 · 阶段义务](条文补录501.lean#L41) · [第 27 条 · 鼓励事项](条文补录1501.lean#L12) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L80) · [第 30 条 · 并列两项任务](条文补录1101.lean#L39) · [第 31 条 · 义务](行为规范001.lean#L84) · [第 32 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 33 条 · 办理程度核对](条文补录2501.lean#L26) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 35 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 36 条 · 鼓励事项](条文补录1501.lean#L40) · [第 37 条 · 责任转致核对](条文补录3301.lean#L40) · [第 38 条 · 罚款区间](条文补录001.lean#L117) · [第 39 条 · 罚款区间](条文补录001.lean#L133) · [第 40 条 · 罚款区间](条文补录001.lean#L146) · [第 41 条 · 罚款区间](数值规则.lean#L43) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L39) · [43](阳泉市城市供水和节约用水管理条例.lean#L27) · [第 44 条 · 何时开始施行](条文补录14201.lean#L42) |
| [阳泉市城市绿化条例](原文/阳泉市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 层级履行核对](条文补录4701.lean#L43) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 各级职责](条文补录701.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L95) · [第 9 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 10 条 · 比例下限](条文补录101.lean#L95) · [第 11 条 · 分句条件义务](条文补录601.lean#L79) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 登记备案要求](条文补录2401.lean#L37) · [第 14 条 · 分项义务](条文补录301.lean#L86) · [第 15 条 · 义务](行为规范001.lean#L99) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [第 17 条 · 分句条件义务](条文补录601.lean#L92) · [第 18 条 · 期限余量](数值规则.lean#L56) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L25) · [20](阳泉市城市绿化条例.lean#L11) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 24 条 · 明示途径核对](条文补录2701.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L103) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L107) · [第 28 条 · 两项禁止](条文补录601.lean#L105) · [第 29 条 · 禁止](行为规范001.lean#L111) · [第 30 条 · 列举情形之一](条文补录301.lean#L108) · [31](阳泉市城市绿化条例.lean#L33) · [第 32 条 · 决定审批主体](条文补录2201.lean#L51) · [第 33 条 · 禁止](行为规范001.lean#L115) · [第 34 条 · 日数余量](条文补录001.lean#L159) · [第 35 条 · 条件义务](条文补录401.lean#L145) · [第 36 条 · 阶段义务](条文补录501.lean#L67) · [第 37 条 · 禁止行为](条文补录001.lean#L172) · [第 38 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L119) · [第 40 条 · 直接负责事项](条文补录801.lean#L26) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 42 条 · 工作日数余量](条文补录001.lean#L196) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 44 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L209) · [第 47 条 · 罚款区间](条文补录001.lean#L222) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 51 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 52 条 · 何时开始施行](条文补录001.lean#L235) |
| [阳泉市大气污染防治条例](原文/阳泉市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 3 条 · 义务](行为规范001.lean#L126) · [第 4 条 · 并列三项任务](条文补录1101.lean#L52) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 7 条 · 层级职责核对](条文补录4701.lean#L58) · [第 8 条 · 义务](行为规范001.lean#L130) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 10 条 · 并列义务](条文补录401.lean#L158) · [第 11 条 · 义务](行为规范001.lean#L134) · [12](阳泉市大气污染防治条例.lean#L11) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 14 条 · 层级权限核对](条文补录4701.lean#L73) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 16 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 18 条 · 分句条件义务](条文补录601.lean#L118) · [第 19 条 · 规定要求核对](条文补录1401.lean#L52) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 21 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 23 条 · 加强工作](条文补录1701.lean#L38) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L27) · [27](阳泉市大气污染防治条例.lean#L40) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 29 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 31 条 · 鼓励事项](条文补录1501.lean#L54) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 34 条 · 并列四项任务](条文补录1101.lean#L65) · [第 35 条 · 禁止行为](条文补录001.lean#L248) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 37 条 · 及时办理](条文补录1201.lean#L52) · [第 38 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L138) · [第 40 条 · 制定文件](条文补录1601.lean#L51) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 42 条 · 责任转致核对](条文补录3301.lean#L54) · [第 43 条 · 罚款区间](条文补录001.lean#L265) · [第 44 条 · 倍数罚款](条文补录101.lean#L112) · [第 45 条 · 罚款区间](条文补录001.lean#L278) · [第 46 条 · 罚款区间](条文补录001.lean#L291) · [第 47 条 · 罚款区间](数值规则.lean#L69) · [第 48 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 49 条 · 何时开始施行](条文补录14201.lean#L56) |
| [阳泉市文明行为促进条例](原文/阳泉市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L134) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 普遍义务](条文补录701.lean#L66) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 10 条 · 义务](行为规范001.lean#L16) · [11](阳泉市文明行为促进条例.lean#L56) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 21 条 · 分项义务](条文补录301.lean#L150) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 23 条 · 分项义务](条文补录301.lean#L169) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 25 条 · 制定文件](条文补录1601.lean#L90) · [第 26 条 · 义务](行为规范001.lean#L20) · [第 27 条 · 鼓励事项](条文补录1501.lean#L82) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 29 条 · 鼓励事项](条文补录1501.lean#L96) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L41) · [31](阳泉市文明行为促进条例.lean#L11) · [第 32 条 · 主体权利行使](条文补录901.lean#L38) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 35 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [36](阳泉市文明行为促进条例.lean#L30) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 38 条 · 何时开始施行](条文补录14201.lean#L70) |
| [阳泉市智能网联汽车管理办法](原文/阳泉市智能网联汽车管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L156) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 8 条 · 分句条件义务](条文补录601.lean#L131) · [第 9 条 · 条件许可行为](条文补录901.lean#L51) · [10](阳泉市智能网联汽车管理办法.lean#L61) · [第 11 条 · 义务](行为规范001.lean#L160) · [第 12 条 · 规定要求核对](条文补录1401.lean#L65) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 14 条 · 全部条件](条文补录001.lean#L317) · [第 15 条 · 义务](行为规范001.lean#L164) · [第 16 条 · 逐项禁令核对](条文补录4301.lean#L124) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L188) · [第 19 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 20 条 · 鼓励事项](条文补录1501.lean#L110) · [21](阳泉市智能网联汽车管理办法.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L168) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 24 条 · 义务](行为规范001.lean#L172) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 26 条 · 期限余量](数值规则.lean#L82) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 29 条 · 责任转致核对](条文补录3301.lean#L96) · [30](阳泉市智能网联汽车管理办法.lean#L27) · [第 31 条 · 条件义务](条文补录401.lean#L184) · [第 32 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 33 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 36 条 · 何时开始施行](条文补录001.lean#L338) |
| [阳泉市机动车和非道路移动机械排放污染防治条例](原文/阳泉市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 并列两项任务](条文补录1101.lean#L182) · [第 5 条 · 阶段义务](条文补录501.lean#L80) · [第 6 条 · 鼓励事项](条文补录1501.lean#L124) · [第 7 条 · 并列义务](条文补录401.lean#L197) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L26) · [11](阳泉市机动车和非道路移动机械排放污染防治条例.lean#L11) · [第 12 条 · 主体许可行为](条文补录901.lean#L64) · [第 13 条 · 分项义务](条文补录301.lean#L210) · [第 14 条 · 期限余量](数值规则.lean#L98) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 16 条 · 层级权限核对](条文补录4701.lean#L133) · [第 17 条 · 周期办理](条文补录1201.lean#L91) · [第 18 条 · 义务](行为规范001.lean#L179) · [第 19 条 · 社会公开](条文补录1201.lean#L104) · [第 20 条 · 责任转致核对](条文补录3301.lean#L110) · [第 21 条 · 倍数罚款](条文补录101.lean#L126) · [第 22 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 23 条 · 限期指令核对](条文补录2601.lean#L12) · [第 24 条 · 罚款区间](条文补录001.lean#L351) · [25](阳泉市机动车和非道路移动机械排放污染防治条例.lean#L30) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 27 条 · 何时开始施行](条文补录14201.lean#L84) |
| [阳泉市爱国卫生条例](原文/阳泉市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 4 条 · 阶段义务](条文补录501.lean#L93) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [8](阳泉市爱国卫生条例.lean#L11) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 10 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 11 条 · 并列三项任务](条文补录1101.lean#L195) · [第 12 条 · 结合特定情况办理](条文补录1801.lean#L77) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 14 条 · 并列四项任务](条文补录1101.lean#L208) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [16](阳泉市爱国卫生条例.lean#L56) · [第 17 条 · 标准规范核对](条文补录1401.lean#L78) · [第 18 条 · 加强工作](条文补录1701.lean#L64) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 22 条 · 职责分工事项](条文补录801.lean#L56) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [24](阳泉市爱国卫生条例.lean#L28) · [第 25 条 · 周期办理](条文补录1201.lean#L117) · [第 26 条 · 并列义务](条文补录401.lean#L223) · [第 27 条 · 社会公开](条文补录1201.lean#L130) · [第 28 条 · 阶段义务](条文补录501.lean#L106) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 30 条 · 及时办理](条文补录1201.lean#L143) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) · [第 32 条 · 罚款区间](条文补录001.lean#L364) · [第 33 条 · 罚款区间](数值规则.lean#L113) · [第 34 条 · 罚款区间](条文补录001.lean#L377) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 36 条 · 何时开始施行](条文补录001.lean#L391) |
| [阳泉市物业管理条例](原文/阳泉市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L229) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 村居委员会职责](条文补录701.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L186) · [8](阳泉市物业管理条例.lean#L62) · [第 9 条 · 主体权利行使](条文补录901.lean#L77) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L39) · [11](阳泉市物业管理条例.lean#L77) · [第 12 条 · 义务](行为规范001.lean#L190) · [13](阳泉市物业管理条例.lean#L11) · [第 14 条 · 条件许可行为](条文补录901.lean#L90) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L92) · [第 16 条 · 分项义务](条文补录301.lean#L247) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 18 条 · 日数余量](条文补录001.lean#L404) · [第 19 条 · 日数余量](条文补录001.lean#L418) · [第 20 条 · 分项禁止](条文补录301.lean#L268) · [第 21 条 · 期限余量](数值规则.lean#L126) · [第 22 条 · 日数余量](条文补录001.lean#L433) · [第 23 条 · 分项义务](条文补录301.lean#L291) · [第 24 条 · 日数余量](条文补录001.lean#L450) · [第 25 条 · 数量上限](条文补录101.lean#L140) · [第 26 条 · 条件义务](条文补录401.lean#L236) · [第 27 条 · 日数余量](条文补录001.lean#L464) · [第 28 条 · 周期办理](条文补录1201.lean#L156) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L194) · [第 31 条 · 日数余量](条文补录001.lean#L477) · [第 32 条 · 阶段义务](条文补录501.lean#L119) · [第 33 条 · 日数余量](条文补录001.lean#L497) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 35 条 · 鼓励事项](条文补录1501.lean#L152) · [第 36 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 38 条 · 义务](行为规范001.lean#L198) · [第 39 条 · 分句条件义务](条文补录601.lean#L144) · [第 40 条 · 分项禁止](条文补录301.lean#L319) · [第 41 条 · 提前量](条文补录101.lean#L152) · [第 42 条 · 分句条件义务](条文补录601.lean#L157) · [第 43 条 · 并列时效核对](条文补录2301.lean#L54) · [第 44 条 · 义务](行为规范001.lean#L202) · [第 45 条 · 义务](行为规范001.lean#L206) · [第 46 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 47 条 · 分项禁止](条文补录301.lean#L341) · [第 48 条 · 条件下的两项禁止](条文补录601.lean#L170) · [第 49 条 · 义务](行为规范001.lean#L210) · [第 50 条 · 主体许可行为](条文补录901.lean#L103) · [51](阳泉市物业管理条例.lean#L30) · [第 52 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 53 条 · 责任转致核对](条文补录3301.lean#L124) · [第 54 条 · 任一情形](条文补录001.lean#L511) · [第 55 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 56 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 58 条 · 同版术语与属类核对](条文补录14803.lean#L12) · [第 59 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 60 条 · 何时开始施行](条文补录14201.lean#L98) |
| [阳泉市电动自行车管理条例](原文/阳泉市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L369) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 8 条 · 义务](行为规范001.lean#L217) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 10 条 · 规定要求核对](条文补录1401.lean#L104) · [第 11 条 · 分项义务](条文补录301.lean#L385) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 13 条 · 分项禁止](条文补录301.lean#L403) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 15 条 · 鼓励事项](条文补录1501.lean#L166) · [第 16 条 · 期限余量](数值规则.lean#L139) · [第 17 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 18 条 · 义务](行为规范001.lean#L221) · [第 19 条 · 分句条件义务](条文补录601.lean#L183) · [第 20 条 · 日数余量](条文补录001.lean#L528) · [第 21 条 · 任一情形](条文补录001.lean#L542) · [第 22 条 · 任一情形](条文补录001.lean#L559) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 年满周岁](条文补录101.lean#L164) · [第 25 条 · 禁止行为](条文补录001.lean#L576) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 27 条 · 加强工作](条文补录1701.lean#L77) · [第 28 条 · 未满周岁](条文补录101.lean#L184) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 30 条 · 条件义务](条文补录401.lean#L249) · [第 31 条 · 规定要求核对](条文补录1401.lean#L117) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L143) · [33](阳泉市电动自行车管理条例.lean#L11) · [第 34 条 · 条件义务](条文补录401.lean#L262) · [第 35 条 · 禁止行为](条文补录001.lean#L598) · [第 36 条 · 首项明确行为的行使权利](条文补录18401.lean#L96) · [第 37 条 · 责任转致核对](条文补录3301.lean#L138) · [38](阳泉市电动自行车管理条例.lean#L27) · [第 39 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 40 条 · 任一情形](条文补录001.lean#L617) · [第 41 条 · 任一情形](条文补录001.lean#L636) · [第 42 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 43 条 · 罚款区间](条文补录001.lean#L652) · [第 44 条 · 当场办理](条文补录1201.lean#L169) · [第 45 条 · 罚款区间](条文补录001.lean#L665) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 47 条 · 何时开始施行](条文补录001.lean#L678) |
| [阳泉市电梯安全管理条例](原文/阳泉市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 4 条 · 分项义务](条文补录301.lean#L424) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 6 条 · 义务](行为规范001.lean#L228) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 9 条 · 鼓励事项](条文补录1501.lean#L180) · [第 10 条 · 数量下限](条文补录101.lean#L196) · [第 11 条 · 适应关系核对](条文补录2701.lean#L51) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 13 条 · 阶段义务](条文补录501.lean#L132) · [第 14 条 · 阶段义务](条文补录501.lean#L145) · [15](阳泉市电梯安全管理条例.lean#L11) · [第 16 条 · 数量下限](条文补录101.lean#L208) · [第 17 条 · 数量下限](条文补录101.lean#L228) · [第 18 条 · 义务](行为规范001.lean#L232) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 20 条 · 禁止行为](条文补录001.lean#L691) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 22 条 · 列举情形之一](条文补录301.lean#L446) · [第 23 条 · 另有约定援引核对](条文补录8001.lean#L11) · [第 24 条 · 已有规定转致核对](条文补录3301.lean#L152) · [第 25 条 · 罚款区间](条文补录001.lean#L712) · [第 26 条 · 罚款区间](数值规则.lean#L154) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 28 条 · 何时开始施行](条文补录001.lean#L725) |
| [阳泉市红色文化资源保护传承条例](原文/阳泉市红色文化资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [6](阳泉市红色文化资源保护传承条例.lean#L53) · [第 7 条 · 主体权利行使](条文补录901.lean#L116) · [第 8 条 · 层级履行核对](条文补录4701.lean#L148) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L207) · [10](阳泉市红色文化资源保护传承条例.lean#L11) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L90) · [12](阳泉市红色文化资源保护传承条例.lean#L67) · [第 13 条 · 决定审批主体](条文补录2201.lean#L64) · [第 14 条 · 分项义务](条文补录301.lean#L468) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 16 条 · 条件许可行为](条文补录901.lean#L129) · [17](阳泉市红色文化资源保护传承条例.lean#L27) · [第 18 条 · 鼓励事项](条文补录1501.lean#L194) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 20 条 · 并列两项任务](条文补录1101.lean#L221) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 25 条 · 鼓励事项](条文补录1501.lean#L222) · [第 26 条 · 已有规定转致核对](条文补录3301.lean#L166) · [第 27 条 · 罚款区间](数值规则.lean#L167) · [第 28 条 · 罚款区间](条文补录001.lean#L738) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L195) · [31](阳泉市红色文化资源保护传承条例.lean#L105) · [第 32 条 · 何时开始施行](条文补录001.lean#L753) |
| [阳泉市道路交通安全管理条例](原文/阳泉市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5) | 47 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 并列三项任务](条文补录1101.lean#L234) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 机构身份与应办事项记录](条文补录14801.lean#L28) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 10 条 · 阶段义务](条文补录501.lean#L158) · [11](阳泉市道路交通安全管理条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L239) · [第 13 条 · 普遍禁止](条文补录701.lean#L131) · [第 14 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 15 条 · 义务](行为规范001.lean#L243) · [第 16 条 · 条件义务](条文补录401.lean#L275) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L247) · [第 19 条 · 分句条件义务](条文补录601.lean#L222) · [第 20 条 · 及时办理](条文补录1201.lean#L182) · [第 21 条 · 义务](行为规范001.lean#L251) · [第 22 条 · 制定编制主体](条文补录2201.lean#L77) · [第 23 条 · 两项禁止](条文补录601.lean#L235) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 25 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 26 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L62) · [第 27 条 · 分项义务](条文补录301.lean#L489) · [第 28 条 · 分项义务](条文补录301.lean#L514) · [第 29 条 · 分项义务](条文补录301.lean#L533) · [第 30 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 31 条 · 分项义务](条文补录301.lean#L552) · [第 32 条 · 制定文件](条文补录1601.lean#L233) · [第 33 条 · 制定编制主体](条文补录2201.lean#L90) · [第 34 条 · 分句条件义务](条文补录601.lean#L248) · [35](阳泉市道路交通安全管理条例.lean#L27) · [第 36 条 · 义务与禁止](条文补录601.lean#L261) · [第 37 条 · 义务](行为规范001.lean#L255) · [第 38 条 · 并列义务](条文补录401.lean#L288) · [第 39 条 · 普遍禁止](条文补录701.lean#L144) · [第 40 条 · 责任转致核对](条文补录3301.lean#L180) · [第 41 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 42 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 43 条 · 当场办理](条文补录1201.lean#L195) · [第 44 条 · 分句条件义务](条文补录601.lean#L274) · [第 45 条 · 罚款区间](数值规则.lean#L180) · [第 46 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 47 条 · 何时开始施行](条文补录001.lean#L766) |
| [阳泉市野外用火管理规定](原文/阳泉市野外用火管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4) | 19 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L572) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 明示办理主体与职责范围](条文补录27201.lean#L30) · [第 5 条 · 层级履行核对](条文补录4701.lean#L163) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [7](阳泉市野外用火管理规定.lean#L11) · [第 8 条 · 及时办理](条文补录1201.lean#L208) · [9](阳泉市野外用火管理规定.lean#L40) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 11 条 · 制定文件](条文补录1601.lean#L246) · [12](阳泉市野外用火管理规定.lean#L67) · [第 13 条 · 并列三项任务](条文补录1101.lean#L247) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 15 条 · 责任转致核对](条文补录3301.lean#L194) · [第 16 条 · 罚款区间](数值规则.lean#L194) · [第 17 条 · 罚款区间](条文补录001.lean#L779) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 19 条 · 何时开始施行](条文补录001.lean#L794) |
| [阳泉市集中供热条例](原文/阳泉市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L589) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 4 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [5](阳泉市集中供热条例.lean#L54) · [第 6 条 · 规划方案核对](条文补录1401.lean#L143) · [第 7 条 · 擅自行为限制](条文补录1301.lean#L169) · [8](阳泉市集中供热条例.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L301) · [第 10 条 · 阶段义务](条文补录501.lean#L171) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 12 条 · 办理管理主体](条文补录2201.lean#L103) · [第 13 条 · 按项核对办理规定](条文补录14202.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L262) · [第 15 条 · 条件义务](条文补录401.lean#L314) · [第 16 条 · 条件义务](条文补录401.lean#L327) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 18 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L38) · [20](阳泉市集中供热条例.lean#L26) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 22 条 · 分项义务](条文补录301.lean#L605) · [第 23 条 · 义务](行为规范001.lean#L266) · [24](阳泉市集中供热条例.lean#L66) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 27 条 · 义务](行为规范001.lean#L270) · [第 28 条 · 条件许可行为](条文补录901.lean#L142) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [30](阳泉市集中供热条例.lean#L97) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 32 条 · 义务](行为规范001.lean#L274) · [第 33 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 34 条 · 罚款区间](条文补录001.lean#L807) · [第 35 条 · 罚款区间](数值规则.lean#L207) · [第 36 条 · 罚款区间](条文补录001.lean#L824) · [第 37 条 · 任一情形](条文补录001.lean#L842) · [第 38 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [39](阳泉市集中供热条例.lean#L121) · [第 40 条 · 何时开始施行](条文补录001.lean#L858) |
| [阳泉市非物质文化遗产条例](原文/阳泉市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L629) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [4](阳泉市非物质文化遗产条例.lean#L11) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 7 条 · 主体许可行为](条文补录901.lean#L155) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 9 条 · 并列公开核对](条文补录2301.lean#L82) · [第 10 条 · 并列原则核对](条文补录1401.lean#L156) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 14 条 · 加强工作](条文补录1701.lean#L90) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 16 条 · 层级履行核对](条文补录4701.lean#L178) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L139) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 20 条 · 周期办理](条文补录1201.lean#L221) · [第 21 条 · 鼓励事项](条文补录1501.lean#L264) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 24 条 · 责任转致核对](条文补录3301.lean#L208) · [25](施行日期.lean#L1) |
| [阳泉市黑热病防治规定](原文/阳泉市黑热病防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a) | 20 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 组织职责核对](条文补录2801.lean#L78) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [6](阳泉市黑热病防治规定.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L281) · [第 8 条 · 并列两项任务](条文补录1101.lean#L260) · [第 9 条 · 阶段义务](条文补录501.lean#L184) · [10](阳泉市黑热病防治规定.lean#L96) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 12 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 13 条 · 阶段禁止](条文补录501.lean#L197) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 罚款上限](条文补录101.lean#L244) · [第 16 条 · 罚款区间](数值规则.lean#L223) · [第 17 条 · 罚款上限](条文补录101.lean#L255) · [18](阳泉市黑热病防治规定.lean#L51) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 20 条 · 何时开始施行](条文补录14201.lean#L112) |
| [阳泉市富硒农业发展促进条例](原文/阳泉市富硒农业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L145) · [第 5 条 · 层级职责核对](条文补录4701.lean#L88) · [第 6 条 · 义务](行为规范001.lean#L149) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 8 条 · 并列三项任务](条文补录1101.lean#L78) · [第 9 条 · 条件义务](条文补录401.lean#L171) · [第 10 条 · 并列四项任务](条文补录1101.lean#L91) · [第 11 条 · 加强工作](条文补录1701.lean#L51) · [第 12 条 · 并列三项任务](条文补录1101.lean#L104) · [第 13 条 · 并列三项任务](条文补录1101.lean#L117) · [第 14 条 · 并列三项任务](条文补录1101.lean#L130) · [第 15 条 · 层级履行核对](条文补录4701.lean#L103) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [第 17 条 · 并列两项任务](条文补录1101.lean#L143) · [第 18 条 · 层级履行核对](条文补录4701.lean#L118) · [第 19 条 · 并列四项任务](条文补录1101.lean#L156) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 22 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 24 条 · 何时开始施行](条文补录001.lean#L304) |
| [阳泉市滹沱河流域生态修复与保护条例](原文/阳泉市滹沱河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185295e263b2962) | 待核 | [原文第 29 行](原文/阳泉市滹沱河流域生态修复与保护条例.md?plain=1#L29) · [节选 · 适用范围](条文节选.lean#L8) |
