# 永州市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 413 / 413 个可计条号，其中 400 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [永州市乡村房屋建设管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8)

索引公布日 2019-10-21，施行日 2020-03-01。

> 第二十一条　严格执行一户一宅制度，旧房应当在新建房屋竣工后六个月内，由建房户自行拆除。

[第 21 条 · 新房竣工后的旧房拆除义务 · 查看 Lean 形式化](永州市乡村房屋建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新房竣工后的旧房拆除义务。用从竣工起按日历规则确定的相对期限与实际拆除时点比较，要求建房户自行拆除。 -/
def timelyHouseholdRemoval (byBuildingHousehold : Bool)
    (elapsed removalDeadline : Nat) : Bool :=
  byBuildingHousehold && decide (elapsed ≤ removalDeadline)

theorem householdRemovalAtDeadline (removalDeadline : Nat) :
    timelyHouseholdRemoval true removalDeadline removalDeadline = true := by
  simp [timelyHouseholdRemoval]

example : timelyHouseholdRemoval true 182 182 = true := by decide
example : timelyHouseholdRemoval true 183 182 = false := by decide
example : timelyHouseholdRemoval false 180 182 = false := by decide
```

</details>

### [永州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20)

按索引 2025-12-25 公布版本，2026-02-01 施行。

> 第三十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](永州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [永州市候鸟保护若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3)

索引公布日 2024-12-21，施行日 2025-01-01。

> 第五条　市、县（市、区）人民政府林业行政主管部门应当做好候鸟疫源疫病监测防控工作，发现候鸟染疫或者疑似染疫的，应当及时处置并按程序报告。
> 市、县（市、区）人民政府林业行政主管部门应当建立收容救护制度，明确收容救护责任，依法组织开展候鸟收容救护工作。

[第 5 条 · 建立收容救护制度及明确责任 · 查看 Lean 形式化](永州市候鸟保护若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建立收容救护制度及明确责任。市、县级政府林业行政主管部门应设立收容救护制度，并明确职责。 -/
def rescueGovernanceRequirements (systemEstablished responsibilitiesAssigned : Bool) :
    Bool :=
  systemEstablished && responsibilitiesAssigned

theorem rescueSystemRequiresAssignedResponsibilities :
    rescueGovernanceRequirements true false = false := rfl

example : rescueGovernanceRequirements true true = true := rfl
example : rescueGovernanceRequirements false true = false := rfl
```

</details>

### [永州市公园广场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第九条　发生重大灾害或其他突发事件需要进入公园和广场避灾避险的，公园和广场管理机构应当及时、有序地引导避险人员到指定的应急避护场所，避险人员应当服从公园和广场管理机构的指挥。

[第 9 条 · 节选建模：避险指挥条款的适用条件与管理主体 · 查看 Lean 形式化](永州市公园广场管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选建模：避险指挥条款的适用条件与管理主体。重大灾害或其他突发事件且需要进入公园或广场避险时，公园和广场管理机构承担引导职责 -/
inductive Event where
  | majorDisaster | otherEmergency | ordinary

def managementMustGuide (event : Event) (needsParkOrSquareShelter : Bool) : Bool :=
  match event with
  | .majorDisaster | .otherEmergency => needsParkOrSquareShelter
  | .ordinary => false

theorem guidance_required_for_needed_shelter :
    managementMustGuide .majorDisaster true = true ∧
    managementMustGuide .otherEmergency true = true := by decide

example : managementMustGuide .otherEmergency true = true := by decide
example : managementMustGuide .ordinary true = false := by decide
example : managementMustGuide .majorDisaster false = false := by decide
```

</details>

> 第十条　公园和广场的用地范围与性质应当严格保护，非经法定的规划修改程序批准，任何单位和个人不得擅自改变。

[第 10 条 · 公园广场用地变更 · 查看 Lean 形式化](永州市公园广场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园广场用地变更。未依法获批规划修改时，禁止擅自变更公园和广场用地范围或性质 -/
def unapprovedLandChange (changesExtent changesNature planningApproval : Bool) : Bool :=
  !planningApproval && (changesExtent || changesNature)

theorem planningApprovalExcludesProhibition (changesExtent changesNature : Bool) :
    unapprovedLandChange changesExtent changesNature true = false := rfl

example : unapprovedLandChange false true false = true := by decide
example : unapprovedLandChange true true true = false := by decide
```

</details>

> 第十四条　除老、幼、病、残者专用的非机动车，执行公务的公安、消防、救护、抢险等特种车辆外，其他车辆不得进入公园或者广场内停车场（位）以外的区域。

[第 14 条 · 车辆进入停车场位以外区域 · 查看 Lean 形式化](永州市公园广场管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆进入停车场位以外区域。老幼病残者专用的非机动车和执行公务的特种车辆不受本条车辆禁入规则限制 -/
def vehicleEntryForbidden (entersNonParkingArea dedicatedNonMotor officialSpecial : Bool) : Bool :=
  !(dedicatedNonMotor || officialSpecial) && entersNonParkingArea

theorem officialSpecialVehicleExcepted (entersNonParkingArea dedicatedNonMotor : Bool) :
    vehicleEntryForbidden entersNonParkingArea dedicatedNonMotor true = false := by
  cases dedicatedNonMotor <;> rfl

example : vehicleEntryForbidden true false false = true := by decide
example : vehicleEntryForbidden true true false = false := by decide
```

</details>

> 第二十三条　违反本条例第十四条规定的，由城市管理主管部门对车辆驾驶人给予警告，责令改正；拒不改正的，对非机动车驾驶人处五十元罚款，对机动车驾驶人处二百元罚款。

[第 23 条 · 违反第十四条的处理 · 查看 Lean 形式化](永州市公园广场管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十四条的处理。违反第十四条时予以警告并责令改正。拒不改正的，机动车驾驶人罚款二百元，非机动车驾驶人罚款五十元 -/
inductive VehicleEntryPenalty where
  | noAction
  | warningAndCorrection
  | fine (yuan : Nat)
  deriving DecidableEq

def vehicleEntryPenalty (violated refusedCorrection motorVehicle : Bool) : VehicleEntryPenalty :=
  if !violated then .noAction
  else if !refusedCorrection then .warningAndCorrection
  else if motorVehicle then .fine 200
  else .fine 50

theorem warningWithoutRefusal (motorVehicle : Bool) :
    vehicleEntryPenalty true false motorVehicle = .warningAndCorrection := rfl

example : vehicleEntryPenalty true true true = .fine 200 := by decide
example : vehicleEntryPenalty true true false = .fine 50 := by decide
example : vehicleEntryPenalty false true true = .noAction := by decide
```

</details>

### [永州市历史文化名城名镇名村保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d)

索引公布日 2018-12-12，施行日 2019-04-01。

> 第十条　保护本市行政区域内的文物。永州古城重点保护历史城区内柳子庙、零陵文武双庙、朝阳岩石刻、淡岩石刻、涧岩头周家大院古建筑群、廻龙塔、李达故居、《永州八记》和"永州八景"相关遗迹等各级文物保护单位。

[第 10 条 · 第一句文物保护地域范围与第二句明确列举的重点保护对象 · 查看 Lean 形式化](永州市历史文化名城名镇名村保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句文物保护地域范围与第二句明确列举的重点保护对象。永州市行政区域内的文物属保护范围，条文明列的历史城区内对象属永州古城重点保护范围 -/
inductive Site where
  | liuziTemple | linglingTemples | chaoyangCarvings | danyanCarvings
  | zhouCourtyard | huilongTower | liDaResidence | eightAccountsRelics | eightViewsRelics
  | other

def withinMunicipalProtection (inMunicipality culturalRelic : Bool) : Bool :=
  inMunicipality && culturalRelic

def receivesListedPriority (inHistoricDistrict : Bool) (site : Site) : Bool :=
  match site with
  | .other => false
  | _ => inHistoricDistrict

theorem liuzi_temple_receives_priority_protection :
    receivesListedPriority true .liuziTemple = true ∧
    withinMunicipalProtection true false = false := by decide

example : withinMunicipalProtection true true = true := by decide
example : withinMunicipalProtection false true = false := by decide
example : receivesListedPriority true .huilongTower = true := by decide
example : receivesListedPriority false .huilongTower = false := by decide
```

</details>

> 第十一条　保护本市行政区域内的历史建筑。未公布为文物保护单位，也未登记为不可移动文物，具有下列条件之一的建筑物、构筑物，市、县（区）人民政府可以列为保护对象并确定公布为历史建筑：
> （一）与重要历史事件、历史名人相关联，在城市发展与建设史或者某一行业发展史上有代表性等突出的历史文化价值；
> （二）反映一定时期典型的建筑设计风格，建筑样式与细部等具有一定的建筑艺术价值；
> （三）建筑材料、结构、施工技术反映当时的建筑工程技术和科技水平，建筑形体组合或者空间布局在一定时期具有先进性，体现一定的科学技术价值；
> （四）具有其他价值特色。

[第 11 条 · 历史建筑认定条件 · 查看 Lean 形式化](永州市历史文化名城名镇名村保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑认定条件。本市建筑物、构筑物均未列为文物保护单位、未登记为不可移动文物且具有至少一类列举价值的，市、县（区）人民政府可以认定为历史建筑 -/
def canDesignateHistoricBuilding
    (inCity protectedUnit immovableRelic historical artistic technical other : Bool) : Bool :=
  inCity && !protectedUnit && !immovableRelic && (historical || artistic || technical || other)

theorem registeredRelicExcluded (inCity protectedUnit historical artistic technical other : Bool) :
    canDesignateHistoricBuilding inCity protectedUnit true historical artistic technical other =
      false := by
  cases inCity <;> cases protectedUnit <;> rfl

example : canDesignateHistoricBuilding true false false false true false false = true := by decide
example : canDesignateHistoricBuilding true false false false false false false = false := by decide
```

</details>

> 第二十七条　在历史文化名城、名镇、名村保护范围内禁止进行下列活动：
> （一）开山、采石、开矿等破坏传统格局和历史风貌；
> （二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
> （三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
> （四）在历史建筑上刻划、涂污；
> （五）损坏或者擅自迁移、拆除历史建筑；
> （六）擅自设置、移动、涂改或者损毁保护标志；
> （七）对保护对象可能造成破坏性影响的其他活动。

[第 27 条 · 第二项 · 查看 Lean 形式化](永州市历史文化名城名镇名村保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。保护范围内不得占用保护规划确定保留的园林绿地、河湖水系、道路等 -/
def occupationForbidden (inProtectedArea occupying reservedByPlan : Bool) : Bool :=
  inProtectedArea && occupying && reservedByPlan

theorem outsideAreaExcludesOccupationBan (occupying reservedByPlan : Bool) :
    occupationForbidden false occupying reservedByPlan = false := rfl

example : occupationForbidden true true true = true := by decide
example : occupationForbidden true true false = false := by decide
```

</details>

### [永州市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644)

索引公布日 2020-08-21，施行日 2021-01-01。

> 第十七条　禁止下列损害古树名木的行为：
> 1.  采伐；
> 2.  非养护目的的攀树、折枝、剥皮、挖根、采摘（个人所有的经济林木除外）等；
> 3.  在树上刻划、钉钉、钻洞、缠绕、挂物、架设电线（缆）或者以古树名木为支撑物、固定物等；
> 4.  栽植缠绕树体的藤本植物；
> 5.  在保护范围内进行建筑施工、搭建建（构）筑物、埋设管道、挖坑取土、动用明火、排放烟气、堆放倾倒有毒有害物品等；
> （六）在保护范围内非通透性的硬化固化地面；
> （七）其他损害古树名木正常生长的行为。

[第 17 条 · 第六项所列地面硬化固化 · 查看 Lean 形式化](永州市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项所列地面硬化固化。在保护范围内实施非通透性地面硬化固化属于禁止行为。 -/
def surfaceTreatmentBanned (protectedArea surfaceTreatment nonPermeable : Bool) :
    Bool :=
  protectedArea && surfaceTreatment && nonPermeable

theorem surfaceBanInProtectedArea (nonPermeable : Bool) :
    surfaceTreatmentBanned true true nonPermeable = nonPermeable := by
  rfl

example : surfaceTreatmentBanned true true true = true := by decide
example : surfaceTreatmentBanned true true false = false := by decide
example : surfaceTreatmentBanned false true true = false := by decide
```

</details>

> 第二十三条　乡镇人民政府、街道办事处依照法律、法规的规定行使行政处罚权。

[第 23 条 · 乡镇人民政府和街道办事处的依法处罚 · 查看 Lean 形式化](永州市古树名木保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇人民政府和街道办事处的依法处罚。两类机关依照法律、法规的规定行使行政处罚权，将具体处罚事项是否具备依据作为输入。 -/
inductive PunishmentActor where
  | townshipGovernment
  | streetOffice
  | other
  deriving DecidableEq

def article23Applies (actor : PunishmentActor) (hasLegalBasis : Bool) : Bool :=
  (decide (actor = .townshipGovernment) || decide (actor = .streetOffice)) &&
    hasLegalBasis

theorem streetOfficeNeedsLegalBasis :
    article23Applies .streetOffice false = false := by decide

example : article23Applies .townshipGovernment true = true := by decide
example : article23Applies .other true = false := by decide
```

</details>

### [永州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第三条　市容和环境卫生管理工作坚持以人为本、统一领导、分区负责、公众参与、社会监督的原则。

[第 3 条 · 市容环卫管理原则 · 查看 Lean 形式化](永州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环卫管理原则。列示以人为本、统一领导、分区负责、公众参与、社会监督。 -/
inductive SanitationPrinciple where
  | peopleFirst | unifiedLeadership | districtResponsibility | publicParticipation
  | socialOversight | commercialOperation deriving DecidableEq

def listedSanitationPrinciples : List SanitationPrinciple :=
  [.peopleFirst, .unifiedLeadership, .districtResponsibility, .publicParticipation,
   .socialOversight]

theorem participationAndOversightListed :
    SanitationPrinciple.publicParticipation ∈ listedSanitationPrinciples ∧
    SanitationPrinciple.socialOversight ∈ listedSanitationPrinciples := by decide

example : SanitationPrinciple.districtResponsibility ∈ listedSanitationPrinciples := by decide
example : SanitationPrinciple.commercialOperation ∉ listedSanitationPrinciples := by decide
```

</details>

### [永州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6)

索引公布日 2022-08-26，施行日 2022-12-01。

> 第九条　倡导下列维护公共环境卫生行为：
> （一）爱护公共卫生设施，保持个人卫生，在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
> （二）在非禁止吸烟场所（区域）吸烟（含电子烟）时合理避开他人；
> （三）保持公共厕所卫生，文明如厕。

[第 9 条 · 节选建模：第二项吸烟时合理避开他人的倡导 · 查看 Lean 形式化](永州市文明行为促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选建模：第二项吸烟时合理避开他人的倡导。在非禁止吸烟区域吸烟或者使用电子烟时，本项倡导合理避开他人 -/
inductive Conduct where
  | smoking | electronicSmoking | other

def encouragesAvoidingOthers (smokingProhibited : Bool) (conduct : Conduct) : Bool :=
  match conduct with
  | .smoking | .electronicSmoking => !smokingProhibited
  | .other => false

theorem avoidance_applies_to_both_forms :
    encouragesAvoidingOthers false .smoking = true ∧
    encouragesAvoidingOthers false .electronicSmoking = true := by decide

example : encouragesAvoidingOthers false .electronicSmoking = true := by decide
example : encouragesAvoidingOthers true .smoking = false := by decide
example : encouragesAvoidingOthers false .other = false := by decide
```

</details>

> 第十四条　倡导下列文明餐饮行为：
> （一）节约粮食，适量点餐、取餐，践行"光盘行动"；
> （二）文明饮酒，不劝酒、拼酒、酗酒；
> （三）不在非用餐公共场所食用刺激性气味强、影响他人的食物；
> （四）形成科学的饮食习惯和方式，聚餐时使用公勺、公筷。

[第 14 条 · 第三项 · 查看 Lean 形式化](永州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。在非用餐公共场所，倡导不食用刺激性气味强且影响他人的食物 -/
def diningAdvisory (nonDiningPublicPlace strongOdor affectsOthers : Bool) : Bool :=
  nonDiningPublicPlace && strongOdor && affectsOthers

theorem diningPlaceExcludesAdvisory (strongOdor affectsOthers : Bool) :
    diningAdvisory false strongOdor affectsOthers = false := rfl

example : diningAdvisory true true true = true := by decide
example : diningAdvisory true true false = false := by decide
```

</details>

> 第十五条　倡导下列网络文明行为：
> （一）维护网络安全，遵守网络秩序；
> （二）文明互动，理性表达，尊重他人权利；
> （三）传播健康信息，拒绝网络暴力。

[第 15 条 · 节选建模：第二项文明互动、理性表达及尊重他人权利 · 查看 Lean 形式化](永州市文明行为促进条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选建模：第二项文明互动、理性表达及尊重他人权利。在网络互动中倡导文明互动、理性表达、尊重他人权利 -/
inductive Conduct15 where
  | civilInteraction | rationalExpression | respectsOthersRights | unrelated

def encouragesConduct15 (online : Bool) (conduct : Conduct15) : Bool :=
  match conduct with
  | .civilInteraction | .rationalExpression | .respectsOthersRights => online
  | .unrelated => false

theorem all_listed_online_conduct_encouraged :
    encouragesConduct15 true .civilInteraction = true ∧
    encouragesConduct15 true .rationalExpression = true ∧
    encouragesConduct15 true .respectsOthersRights = true := by decide

example : encouragesConduct15 true .rationalExpression = true := by decide
example : encouragesConduct15 false .civilInteraction = false := by decide
example : encouragesConduct15 true .unrelated = false := by decide
```

</details>

> 第二十五条　在社区文明方面，重点治理下列不文明行为：
> （一）在居民小区公共区域乱搭乱建，在楼道、消防通道、安全出口等区域乱堆乱放；
> （二）占用居民小区公共区域、公用设施，在建筑物的露台、阳台、屋顶等公共空间种植；
> （三）在禁止区域饲养家禽家畜；
> （四）擅自接拉电线为电动车辆充电，在高层民用建筑的公共门厅、疏散走道、楼梯间、安全出口处停放电动自行车或者为电动自行车充电；
> （五）进行室内装修活动，违反规定作业时间装修或者未采取有效措施造成噪声污染的。

[第 25 条 · 第五项 · 查看 Lean 形式化](永州市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项。室内装修违反规定作业时间或未采取有效措施并造成噪声污染的，列为重点治理情形 -/
def renovationPriority (indoor outsideHours effectiveMeasures noisePollution : Bool) : Bool :=
  indoor && (outsideHours || (!effectiveMeasures && noisePollution))

theorem inHoursRenovation (effectiveMeasures noisePollution : Bool) :
    renovationPriority true false effectiveMeasures noisePollution =
      (!effectiveMeasures && noisePollution) := rfl

example : renovationPriority true true true false = true := by decide
example : renovationPriority true false false false = false := by decide
```

</details>

### [永州市森林火源管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a)

索引公布日 2023-12-22，施行日 2024-01-01。

> 第二条　本规定适用于本市行政区域内森林防火区火源管理活动。
> 本规定所称森林防火区是指林地及距离林地边缘不少于30米范围内的区域。
> 本市森林防火区分为重点森林防火区、一般森林防火区。重点森林防火区是指自然保护地、国有林场、风景名胜区、重要军事设施、革命纪念地和具有重要生态价值的大面积天然林、公益林、集体经济林区；一般森林防火区是指重点森林防火区以外的森林防火区。
> 重点森林防火区和一般森林防火区的范围由县级人民政府划定，向社会公布，报市人民政府备案。

[第 2 条 · 防火区划定后的程序 · 查看 Lean 形式化](永州市森林火源管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火区划定后的程序。县级人民政府划定范围并向社会公布，报市人民政府备案。 -/
def zoneProcedureComplete (countyDelineated published filedWithCity : Bool) : Bool :=
  countyDelineated && published && filedWithCity

theorem publicationWithoutFilingInsufficient :
    zoneProcedureComplete true true false = false := rfl

example : zoneProcedureComplete true true true = true := rfl
example : zoneProcedureComplete true false true = false := rfl
```

</details>

> 第三条　市、县级人民政府负责组织、协调和指导本行政区域内森林防火区火源管理工作。
> 市、县级人民政府林业主管部门负责本行政区域内森林防火区火源的管控和监督工作。
> 应急管理、公安、农业农村、生态环境、气象、工信、文旅广体、交通运输等有关部门按照职责分工，负责有关的森林火源管理工作。
> 乡（镇）人民政府、街道办事处负责本辖区内的森林防火区火源管控具体工作。村（居）民委员会协助做好本辖区内有关森林火源管控工作。
> 自然保护地、国有林场、风景名胜区、重要军事设施、革命纪念地等管理机构以及森林、林木、林地的经营单位和个人，负责其管理经营范围内火源日常管理工作。
> 森林防火区内的公路、铁路、电力、通信线路及设备、石油天然气管道等的经营主体单位及工矿企业应当公布故障报警电话，开展日常检查，及时检测检修，加强输配线路森林防火通道维护管理，消除火灾隐患。

[第 3 条 · 组织协调指导职责 · 查看 Lean 形式化](永州市森林火源管理若干规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织协调指导职责。市、县级人民政府承担本行政区域内的组织、协调和指导职责。 -/
inductive GovernmentLevel where
  | city | county | township

def coordinatesFireSourceManagement : GovernmentLevel → Bool
  | .city | .county => true
  | .township => false

theorem cityAndCountyCoordinate :
    coordinatesFireSourceManagement .city = true ∧
    coordinatesFireSourceManagement .county = true := ⟨rfl, rfl⟩

example : coordinatesFireSourceManagement .county = true := rfl
example : coordinatesFireSourceManagement .township = false := rfl
```

</details>

> 第八条　在春节、元宵、清明、中元等传统民俗拜祭节日期间，县级人民政府可以决定在自然保护地、国有林场、风景名胜区、重要军事设施、革命纪念地等地设立临时森林火源检查劝导站，对进入森林防火区的人员和车辆进行火源检查，对携带的火种、易燃易爆物品及其他可能引起森林火灾的物品，实行集中保管。任何单位和个人应当积极配合，不得拒绝、阻碍检查劝导。

[第 8 条 · 自然保护地临时站点的决定主体 · 查看 Lean 形式化](永州市森林火源管理若干规定.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然保护地临时站点的决定主体。条文授予县级人民政府在所列传统民俗拜祭节日期间决定在自然保护地设立临时站点的权限。 -/
inductive StationDecisionBody where
  | countyGovernment | townshipGovernment

def authorizedReserveStationDecision (body : StationDecisionBody)
    (duringSpecifiedFestival : Bool) : Bool :=
  match body with
  | .countyGovernment => duringSpecifiedFestival
  | .townshipGovernment => false

theorem countyAuthorizesFestivalStation :
    authorizedReserveStationDecision .countyGovernment true = true := rfl

example : authorizedReserveStationDecision .countyGovernment false = false := rfl
example : authorizedReserveStationDecision .townshipGovernment true = false := rfl
example : authorizedReserveStationDecision .countyGovernment true = true := rfl
```

</details>

### [永州市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十三条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
> （一）国家机关、企事业单位等的办公和生产经营场所，委托物业服务企业管理的，物业服务企业为管理责任人；由单位自行管理的，单位为管理责任人；
> （二）城镇住宅区，实行物业管理的，物业服务企业为管理责任人；未实行物业管理的，居民委员会或者业主委员会为管理责任人；
> （三）农村集中居住区，村民委员会为管理责任人；
> （四）机场、车站、码头、广场、道路、公园、旅游景点、公共绿地等公共场所，经营单位或者管理单位为管理责任人；
> （五）建设工程的施工现场，施工单位为管理责任人；尚未施工或者工程停工的，建设单位为管理责任人；
> （六）大型群众性活动，场地管理单位为管理责任人。
> 按照前款规定无法确定管理责任人的，由所在地的乡镇人民政府（街道办事处）确定。

[第 13 条 · 第一款第五项 · 查看 Lean 形式化](永州市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第五项。建设工程施工现场由施工单位担任管理责任人，尚未施工或者停工的由建设单位担任 -/
inductive ConstructionResponsibleParty where
  | contractor
  | projectOwner
  deriving DecidableEq

def siteResponsibility (started suspended : Bool) : ConstructionResponsibleParty :=
  if suspended || !started then .projectOwner else .contractor

theorem suspendedSiteResponsibility (started : Bool) :
    siteResponsibility started true = .projectOwner := rfl

example : siteResponsibility false false = .projectOwner := by decide
example : siteResponsibility true false = .contractor := by decide
```

</details>

> 第三十三条　城市管理和综合执法部门未派驻执法机构或者执法人员的乡镇辖区内，由乡镇人民政府对本条例规定的违法行为实施行政处罚。

[第 33 条 · 乡镇辖区处罚职责 · 查看 Lean 形式化](永州市生活垃圾分类管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇辖区处罚职责。在本乡镇辖区内未派驻执法机构或执法人员时，由乡镇人民政府对条例规定的违法行为实施行政处罚 -/
def townshipPenaltyDuty (localViolation assignedAgency assignedPersonnel : Bool) : Bool :=
  !(assignedAgency || assignedPersonnel) && localViolation

theorem assignedEnforcementExcludesTownshipDuty
    (localViolation assignedAgency assignedPersonnel : Bool)
    (assigned : (assignedAgency || assignedPersonnel) = true) :
    townshipPenaltyDuty localViolation assignedAgency assignedPersonnel = false := by
  unfold townshipPenaltyDuty
  rw [assigned]
  rfl

example : townshipPenaltyDuty true false false = true := by decide
example : townshipPenaltyDuty true true false = false := by decide
```

</details>

### [永州市网格化服务管理规定](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626)

索引公布日 2023-12-22，施行日 2024-03-01。

> 第二条　本规定所称网格化服务管理，是指在社区、行政村按照一定的标准划分网格，整合各方面力量，配备服务管理人员，综合运用人力资源、信息化等手段，以村（居）民需求为导向，开展法律法规宣传、平安建设、应急管理、社会保障、疫情防控等服务管理的活动。
> 本规定所称网格，是指根据相应标准，在社区、行政村及其他特定空间区域范围内划分的基本服务管理单元。网格分为综合网格和专属网格。
> 本规定所称网格员，是指在网格中从事服务管理的工作人员。网格员分为专职网格员和兼职网格员。

[第 2 条 · 网格及网格员分类 · 查看 Lean 形式化](永州市网格化服务管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格及网格员分类。网格包括综合和专属两类，网格员包括专职和兼职两类。 -/
inductive ManagementCategory where
  | generalGrid | specializedGrid | fullTimeWorker | partTimeWorker

def isGridCategory : ManagementCategory → Bool
  | .generalGrid | .specializedGrid => true
  | .fullTimeWorker | .partTimeWorker => false

theorem gridAndWorkerCategories :
    isGridCategory .generalGrid = true ∧
    isGridCategory .specializedGrid = true ∧
    isGridCategory .fullTimeWorker = false ∧
    isGridCategory .partTimeWorker = false := ⟨rfl, rfl, rfl, rfl⟩

example : isGridCategory .specializedGrid = true := rfl
example : isGridCategory .partTimeWorker = false := rfl
```

</details>

> 第三条　网格化服务管理坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。

[第 3 条 · 网格化服务管理原则 · 查看 Lean 形式化](永州市网格化服务管理规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化服务管理原则。列示党委领导、政府负责、民主协商、社会协同、公众参与、法治保障和科技支撑。 -/
inductive GridPrinciple where
  | partyLeadership | governmentResponsibility | democraticConsultation
  | socialCoordination | publicParticipation | ruleOfLaw | technologySupport
  | commercialOperation deriving DecidableEq

def listedGridPrinciples : List GridPrinciple :=
  [.partyLeadership, .governmentResponsibility, .democraticConsultation,
   .socialCoordination, .publicParticipation, .ruleOfLaw, .technologySupport]

theorem governmentAndPartyPrinciplesListed :
    GridPrinciple.governmentResponsibility ∈ listedGridPrinciples ∧
    GridPrinciple.partyLeadership ∈ listedGridPrinciples := by decide

example : GridPrinciple.publicParticipation ∈ listedGridPrinciples := by decide
example : GridPrinciple.commercialOperation ∉ listedGridPrinciples := by decide
```

</details>

### [永州市舜帝陵保护规定](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93)

索引公布日 2026-06-17，施行日 2026-10-01。

> 第十条　禁止在舜帝陵保护范围内实施下列行为：
> （一）进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；
> （二）开山、采石、开矿、射击、毁林开荒、葬坟立碑等；
> （三）存放易燃、易爆、放射性、腐蚀性物品；
> （四）在文物本体及相关保护设施上刻划、涂写、张贴、踩踏、攀登等损害行为；
> （五）剥损树皮、挖根、刻划、钉钉、攀树折枝、缠绕悬挂物体以及擅自采伐、移植等损害古树名木及其生长环境的行为；
> （六）燃放孔明灯；
> （七）未经批准使用无人机或者其他航空器低空飞行；
> （八）乱扔垃圾等污染文物保护单位及其环境的行为；
> （九）法律法规禁止的影响文物保护单位安全及其环境的其他行为。
> 因特殊情况需要在文物保护单位的保护范围内进行其他工程建设或者爆破、钻探、挖掘等作业的，必须依法报批同意后方可实施，并采取相应措施确保文物安全。

[第 10 条 · 保护范围内的垃圾污染行为 · 查看 Lean 形式化](永州市舜帝陵保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的垃圾污染行为。禁止在保护范围内乱扔造成污染的垃圾。 -/
def litterBanApplies (inProtectedArea pollutingLitter : Bool) : Bool :=
  inProtectedArea && pollutingLitter

theorem litterBanRequiresProtectedArea (pollutingLitter : Bool) :
    litterBanApplies false pollutingLitter = false := by
  rfl

example : litterBanApplies true true = true := by decide
example : litterBanApplies true false = false := by decide
```

</details>

> 第十七条　本规定自2026年10月1日起施行。

[第 17 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [永州市乡村房屋建设管理条例](原文/永州市乡村房屋建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 7 条 · 规划方案核对](条文补录1401.lean#L26) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L12) · [第 13 条 · 任一情形](条文补录001.lean#L14) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L14) · [第 18 条 · 义务](行为规范001.lean#L20) · [第 19 条 · 会同办理](条文补录1201.lean#L13) · [第 20 条 · 完整前件与禁止分支](条文补录13201.lean#L11) · [21](永州市乡村房屋建设管理条例.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L24) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 任一情形](条文补录001.lean#L36) · [第 25 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 26 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 27 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 29 条 · 何时开始施行](条文补录001.lean#L54) |
| [永州市人民代表大会及其常务委员会立法条例](原文/永州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 8 条 · 决定审批主体](条文补录2201.lean#L12) · [第 9 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 10 条 · 条件义务](条文补录401.lean#L28) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 17 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 21 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 24 条 · 条件义务](条文补录401.lean#L54) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 阶段义务](条文补录501.lean#L28) · [第 31 条 · 报告报送要求](条文补录2401.lean#L11) · [32](永州市人民代表大会及其常务委员会立法条例.lean#L13) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 34 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 35 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 36 条 · 过半数](条文补录101.lean#L26) · [第 37 条 · 可选决策程序](条文补录3101.lean#L68) · [第 38 条 · 可选办理方式](条文补录3101.lean#L82) · [第 39 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 41 条 · 日数余量](条文补录001.lean#L67) · [第 42 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 44 条 · 过半数](条文补录101.lean#L41) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 46 条 · 条件义务](条文补录401.lean#L80) · [第 47 条 · 主体许可行为](条文补录901.lean#L12) · [第 48 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 49 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 50 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) |
| [永州市候鸟保护若干规定](原文/永州市候鸟保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3) | 11 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 并列三项任务](条文补录1101.lean#L13) · [5](永州市候鸟保护若干规定.lean#L11) · [第 6 条 · 统筹推进职责核对](条文补录2801.lean#L13) · [第 7 条 · 禁止行为](条文补录001.lean#L81) · [第 8 条 · 县级以上职责](条文补录701.lean#L14) · [第 9 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 10 条 · 罚款区间](数值规则.lean#L26) · [第 11 条 · 何时开始施行](条文补录001.lean#L102) |
| [永州市公园广场管理条例](原文/永州市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L38) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 分项义务](条文补录301.lean#L14) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L42) · [第 8 条 · 义务](行为规范001.lean#L46) · [9](永州市公园广场管理条例.lean#L74) · [10](永州市公园广场管理条例.lean#L11) · [第 11 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 12 条 · 及时办理](条文补录1201.lean#L26) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [14](永州市公园广场管理条例.lean#L25) · [第 15 条 · 规定要求核对](条文补录1401.lean#L39) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 禁止行为](条文补录001.lean#L115) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 20 条 · 罚款区间](条文补录001.lean#L134) · [第 21 条 · 罚款区间](条文补录001.lean#L147) · [第 22 条 · 罚款区间](条文补录001.lean#L160) · [23](永州市公园广场管理条例.lean#L40) · [第 24 条 · 罚款区间](数值规则.lean#L40) · [第 25 条 · 罚款区间](条文补录001.lean#L173) · [第 26 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 27 条 · 任一情形](条文补录001.lean#L186) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 29 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 30 条 · 何时开始施行](条文补录14402.lean#L14) |
| [永州市历史文化名城名镇名村保护条例](原文/永州市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 协助职责核对](条文补录2801.lean#L26) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 9 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [10](永州市历史文化名城名镇名村保护条例.lean#L63) · [11](永州市历史文化名城名镇名村保护条例.lean#L11) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 13 条 · 阶段义务](条文补录501.lean#L41) · [第 14 条 · 逐项要求的履行记录](条文补录12801.lean#L12) · [第 15 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 16 条 · 并列义务](条文补录401.lean#L93) · [第 17 条 · 义务](行为规范001.lean#L53) · [第 18 条 · 并列两项任务](条文补录1101.lean#L26) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L57) · [第 26 条 · 制定编制主体](条文补录2201.lean#L25) · [27](永州市历史文化名城名镇名村保护条例.lean#L32) · [第 28 条 · 组织活动](条文补录1701.lean#L12) · [第 29 条 · 适应关系核对](条文补录2701.lean#L25) · [第 30 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 32 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 35 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 36 条 · 何时开始施行](条文补录001.lean#L205) |
| [永州市古树名木保护条例](原文/永州市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L33) · [第 3 条 · 村居委员会职责](条文补录701.lean#L27) · [第 4 条 · 组织实施主体](条文补录2201.lean#L38) · [第 5 条 · 并列四项任务](条文补录1101.lean#L39) · [第 6 条 · 分句条件义务](条文补录601.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L64) · [第 8 条 · 工作日数余量](条文补录001.lean#L218) · [第 9 条 · 义务](行为规范001.lean#L68) · [第 10 条 · 工作日数余量](条文补录001.lean#L241) · [第 11 条 · 义务](行为规范001.lean#L72) · [第 12 条 · 普遍禁止](条文补录701.lean#L40) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L53) · [第 15 条 · 条件义务](条文补录401.lean#L106) · [第 16 条 · 禁止](行为规范001.lean#L76) · [17](永州市古树名木保护条例.lean#L11) · [第 18 条 · 罚款区间](条文补录001.lean#L256) · [第 19 条 · 倍数罚款](条文补录101.lean#L56) · [第 20 条 · 倍数罚款](条文补录101.lean#L70) · [第 21 条 · 罚款区间](条文补录001.lean#L269) · [第 22 条 · 处罚转致核对](条文补录3301.lean#L40) · [23](永州市古树名木保护条例.lean#L35) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 25 条 · 任一情形](条文补录001.lean#L282) · [第 26 条 · 可选行为记录](条文补录9901.lean#L12) · [第 27 条 · 制定编制主体](条文补录2201.lean#L51) · [第 28 条 · 何时开始施行](条文补录001.lean#L299) |
| [永州市城市市容和环境卫生管理条例](原文/永州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L91) · [3](永州市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L110) · [第 7 条 · 义务与禁止](条文补录601.lean#L40) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 9 条 · 依规办理核对](条文补录3801.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L67) · [第 11 条 · 分项义务](条文补录301.lean#L107) · [第 12 条 · 标准规范核对](条文补录1401.lean#L78) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 15 条 · 普遍禁止](条文补录701.lean#L53) · [第 16 条 · 分项禁止](条文补录301.lean#L126) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 分句条件义务](条文补录601.lean#L66) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 两项禁止](条文补录601.lean#L92) · [第 22 条 · 普遍禁止](条文补录701.lean#L66) · [第 23 条 · 条件下的两项禁止](条文补录601.lean#L105) · [第 24 条 · 禁止行为](条文补录001.lean#L364) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 27 条 · 禁止](行为规范001.lean#L114) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 29 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 30 条 · 鼓励事项](条文补录1501.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L158) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 33 条 · 条件义务](条文补录401.lean#L171) · [第 34 条 · 责任转致核对](条文补录3301.lean#L54) · [第 35 条 · 任一情形](条文补录001.lean#L385) · [第 36 条 · 罚款区间](条文补录001.lean#L402) · [第 37 条 · 罚款区间](数值规则.lean#L85) · [第 38 条 · 罚款区间](条文补录001.lean#L423) · [第 39 条 · 罚款区间](条文补录001.lean#L436) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 41 条 · 指定事件之后的办理记录](条文补录14202.lean#L10) |
| [永州市文明行为促进条例](原文/永州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L146) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 7 条 · 义务](行为规范001.lean#L121) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [9](永州市文明行为促进条例.lean#L59) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 12 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 13 条 · 首项核对政策支持](条文补录17501.lean#L12) · [14](永州市文明行为促进条例.lean#L11) · [15](永州市文明行为促进条例.lean#L83) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [25](永州市文明行为促进条例.lean#L29) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 27 条 · 并列公开核对](条文补录2301.lean#L54) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 29 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 32 条 · 条件许可行为](条文补录901.lean#L25) · [第 33 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 34 条 · 社会公开](条文补录1201.lean#L52) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 罚款区间](条文补录001.lean#L481) · [第 37 条 · 罚款区间](条文补录001.lean#L495) · [第 38 条 · 罚款区间](数值规则.lean#L115) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 40 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 42 条 · 何时开始施行](条文补录001.lean#L509) |
| [永州市森林火源管理若干规定](原文/永州市森林火源管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a) | 11 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](永州市森林火源管理若干规定.lean#L11) · [3](永州市森林火源管理若干规定.lean#L28) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 6 条 · 义务](行为规范001.lean#L128) · [第 7 条 · 义务](行为规范001.lean#L132) · [8](永州市森林火源管理若干规定.lean#L52) · [第 9 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 10 条 · 罚款区间](数值规则.lean#L128) · [第 11 条 · 何时开始施行](条文补录14201.lean#L14) |
| [永州市生活垃圾分类管理条例](原文/永州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L162) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 可选行为记录](条文补录15001.lean#L12) · [第 5 条 · 村居委员会职责](条文补录701.lean#L92) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L139) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 11 条 · 条件义务](条文补录401.lean#L184) · [第 12 条 · 会同办理](条文补录1201.lean#L65) · [13](永州市生活垃圾分类管理条例.lean#L11) · [第 14 条 · 分项义务](条文补录301.lean#L178) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 18 条 · 分项义务](条文补录301.lean#L199) · [第 19 条 · 义务](行为规范001.lean#L143) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L219) · [第 22 条 · 义务](行为规范001.lean#L147) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 25 条 · 及时办理](条文补录1201.lean#L78) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 27 条 · 罚款区间](数值规则.lean#L141) · [第 28 条 · 罚款区间](条文补录001.lean#L522) · [第 29 条 · 任一情形](条文补录001.lean#L535) · [第 30 条 · 罚款区间](条文补录001.lean#L550) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 32 条 · 制定编制主体](条文补录2201.lean#L77) · [33](永州市生活垃圾分类管理条例.lean#L37) · [第 34 条 · 何时开始施行](条文补录14402.lean#L28) |
| [永州市网格化服务管理规定](原文/永州市网格化服务管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626) | 14 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L12) · [2](永州市网格化服务管理规定.lean#L11) · [3](永州市网格化服务管理规定.lean#L34) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 6 条 · 及时办理](条文补录1201.lean#L91) · [第 7 条 · 条件义务](条文补录401.lean#L197) · [第 8 条 · 禁止行为](条文补录001.lean#L576) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 并列义务](条文补录401.lean#L210) · [第 11 条 · 组织实施主体](条文补录2201.lean#L90) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 13 条 · 条件许可行为](条文补录901.lean#L38) · [第 14 条 · 何时开始施行](条文补录001.lean#L594) |
| [永州市舜帝陵保护规定](原文/永州市舜帝陵保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 8 条 · 义务](行为规范001.lean#L154) · [第 9 条 · 义务](行为规范001.lean#L158) · [10](永州市舜帝陵保护规定.lean#L11) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L162) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 16 条 · 责任转致核对](条文补录3301.lean#L68) · [17](施行日期.lean#L1) |
| [永州市城乡农贸市场管理条例](原文/永州市城乡农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L50) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 义务](行为规范001.lean#L83) · [第 6 条 · 阶段义务](条文补录501.lean#L54) · [第 7 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 10 条 · 全部条件](条文补录001.lean#L312) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 12 条 · 提前量](条文补录101.lean#L84) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 14 条 · 分项义务](条文补录301.lean#L66) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 16 条 · 并列义务](条文补录401.lean#L132) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L87) · [第 20 条 · 义务](行为规范001.lean#L91) · [第 21 条 · 义务](行为规范001.lean#L95) · [第 22 条 · 义务](行为规范001.lean#L99) · [第 23 条 · 义务](行为规范001.lean#L103) · [第 24 条 · 并列义务](条文补录401.lean#L145) · [第 25 条 · 罚款区间](数值规则.lean#L68) · [第 26 条 · 罚款区间](条文补录001.lean#L329) · [第 27 条 · 罚款区间](条文补录001.lean#L347) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 参照依据与可比性记录](条文补录14203.lean#L10) |
| [永州市摩崖石刻保护规定](原文/永州市摩崖石刻保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d) | 11 | [第 1 条 · 办理管理主体](条文补录2201.lean#L64) · [第 2 条 · 职责分工事项](条文补录801.lean#L101) · [第 3 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 7 条 · 禁止行为](条文补录001.lean#L449) · [第 8 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 9 条 · 罚款区间](数值规则.lean#L98) · [第 10 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 11 条 · 何时开始施行](条文补录001.lean#L468) |
| [永州市电动自行车消防安全管理规定](原文/永州市电动自行车消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c) | 14 | [第 1 条 · 地域和事项](条文补录301.lean#L241) · [第 2 条 · 分项义务](条文补录301.lean#L257) · [第 3 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 7 条 · 办理程度核对](条文补录2501.lean#L65) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 罚款区间](数值规则.lean#L154) · [第 11 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 12 条 · 法律法规转致](条文补录1001.lean#L143) · [第 13 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 14 条 · 何时开始施行](条文补录001.lean#L563) |
| [永州市饮用水水源地保护规定](原文/永州市饮用水水源地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530) | 15 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 村居委员会职责](条文补录701.lean#L105) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 8 条 · 义务](行为规范001.lean#L169) · [第 9 条 · 禁止行为](条文补录001.lean#L607) · [第 10 条 · 义务](行为规范001.lean#L173) · [第 11 条 · 罚款区间](数值规则.lean#L169) · [第 12 条 · 罚款区间](条文补录001.lean#L626) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 15 条 · 何时开始施行](条文补录14201.lean#L28) |
