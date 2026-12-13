# 鹤岗市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 426 / 426 个可计条号，其中 413 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [鹤岗市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第十六条　市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称常务委员会）可以依照本条例规定的程序对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。

[第 16 条 · 闭会期间的部分补充和修改 · 查看 Lean 形式化](鹤岗市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间的部分补充和修改。市人大常委会依条例程序补充或修改市人大制定的地方性法规时，须处于市人大闭会期间且与原法规基本原则相容。 -/
def partialRevisionAllowed (inRecess councilLaw limitedScope followsProcedure conflicts : Bool) : Bool :=
  inRecess && councilLaw && limitedScope && followsProcedure && !conflicts

theorem principleConflictBarsPartialRevision (r law limitedScope procedure : Bool) :
    partialRevisionAllowed r law limitedScope procedure true = false := by
  simp [partialRevisionAllowed]

example : partialRevisionAllowed true true true true false = true := by decide
example : partialRevisionAllowed false true true true false = false := by decide
```

</details>

> 第五十二条　列入市人民代表大会或者常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团或者主任会议同意，并向大会或者常务委员会报告，对该地方性法规案的审议即行终止。

[第 52 条 · 表决前撤回法规案 · 查看 Lean 形式化](鹤岗市人民代表大会及其常务委员会立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决前撤回法规案。列入议程的法规案拟在交付表决前撤回，须由提案人提出并说明理由，获得相应会议同意并向相应机关报告。 -/
def reviewTerminatesOnWithdrawal (onAgenda beforeVote proposerRequests reasonsGiven
    meetingAgrees reported : Bool) : Bool :=
  onAgenda && beforeVote && proposerRequests && reasonsGiven && meetingAgrees && reported

theorem missingReportPreventsTermination (agenda preVote requests reasons agrees : Bool) :
    reviewTerminatesOnWithdrawal agenda preVote requests reasons agrees false = false := by
  simp [reviewTerminatesOnWithdrawal]

example : reviewTerminatesOnWithdrawal true true true true true true = true := by decide
example : reviewTerminatesOnWithdrawal true true true true false true = false := by decide
```

</details>

### [鹤岗市公园广场管理条例](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd)

索引公布日 2018-10-25，施行日 2019-04-01。

> 第六条　市公园广场行政主管部门负责组织实施本条例。
> 县（区）公园广场行政主管部门负责本辖区公园广场的保护和管理工作，由市公园广场行政主管部门管理的公园广场除外。
> 市、县（区）人民政府有关行政管理部门应当按照各自职责，协同实施本条例。

[第 6 条 · 辖区公园广场的保护和管理职责 · 查看 Lean 形式化](鹤岗市公园广场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辖区公园广场的保护和管理职责。县（区）公园广场行政主管部门负责辖区的公园广场，市级主管部门管理的公园广场适用例外。 -/
def districtManagesPark (withinDistrict municipalManagement : Bool) : Bool :=
  withinDistrict && !municipalManagement

theorem municipalManagementExcludesDistrictResponsibility (withinDistrict : Bool) :
    districtManagesPark withinDistrict true = false := by
  simp [districtManagesPark]

example : districtManagesPark true false = true := by decide
example : districtManagesPark false false = false := by decide
```

</details>

> 第二十五条　犬类和其他具有攻击性或者恐吓性的宠物禁止携带进入综合公园、专类公园和公园广场管理机构规定禁止进入的其他公园广场，但盲人、肢体重残人士携带的导盲犬、扶助犬除外。
> 准许携带宠物进入公园广场的，应当以牵引等方式有效管护宠物，不得妨碍和危害他人，并即时清理排泄物。

[第 25 条 · 携带犬类和其他具有攻击性或者恐吓性的宠物入园的限制及例外 · 查看 Lean 形式化](鹤岗市公园广场管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携带犬类和其他具有攻击性或者恐吓性的宠物入园的限制及例外。限制适用于综合公园、专类公园以及管理机构规定禁止进入的其他公园广场。盲人、肢体重残人士携带导盲犬、扶助犬属于例外。 -/
def petEntryProhibited (restrictedPark coveredPet eligibleHandler assistanceDog : Bool) : Bool :=
  restrictedPark && coveredPet && !(eligibleHandler && assistanceDog)

theorem ordinaryDogRemainsProhibitedInRestrictedPark :
    petEntryProhibited true true true false = true := by decide

example : petEntryProhibited true true true true = false := by decide
example : petEntryProhibited true true false false = true := by decide
```

</details>

### [鹤岗市农村人居环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda)

索引公布日 2026-09-22，施行日 2026-09-22。

> 第二十三条　故意损毁、盗取农村人居环境卫生设施设备的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。

[第 23 条 · 第二十三条处罚依据及主管机关 · 查看 Lean 形式化](鹤岗市农村人居环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条处罚依据及主管机关。故意损毁或盗取农村人居环境卫生设施设备的，由公安机关依治安管理处罚法有关规定处罚 -/
def publicSecurityPenaltyUnderPublicOrderLaw
    (ruralEnvironmentalSanitationEquipment intentionalDamage theft : Bool) : Bool :=
  ruralEnvironmentalSanitationEquipment && (intentionalDamage || theft)

theorem intentional_damage_or_theft_triggers_public_security_penalty
    (intentionalDamage theft : Bool)
    (conduct : intentionalDamage = true ∨ theft = true) :
    publicSecurityPenaltyUnderPublicOrderLaw true intentionalDamage theft = true := by
  rcases conduct with damage | stolen
  · simp [publicSecurityPenaltyUnderPublicOrderLaw, damage]
  · simp [publicSecurityPenaltyUnderPublicOrderLaw, stolen]

example : publicSecurityPenaltyUnderPublicOrderLaw true false true = true := rfl

example : publicSecurityPenaltyUnderPublicOrderLaw true false false = false := rfl

example : publicSecurityPenaltyUnderPublicOrderLaw false true false = false := rfl
```

</details>

### [鹤岗市嘟噜河湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae)

索引公布日 2023-11-02，施行日 2024-01-01。

> 第六条　鹤岗市人民政府、湿地所在地县、镇人民政府及有关部门应当与佳木斯市人民政府、湿地所在地县人民政府及有关部门，建立湿地保护协同机制，协同开展湿地保护区域会商、规范性文件制定、规划编制、动态监测、生态补水、调查评价、联动执法、信息共享等活动。

[第 6 条 · 跨市建立协同机制 · 查看 Lean 形式化](鹤岗市嘟噜河湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市建立协同机制。条文所列鹤岗一侧机关应当与条文所列佳木斯一侧机关建立湿地保护协同机制 -/
def mustEstablishCoordination (listedOnHegangSide listedOnJiamusiSide : Prop) : Prop :=
  listedOnHegangSide ∧ listedOnJiamusiSide

theorem listedAuthoritiesMustEstablishCoordination
    (listedOnHegangSide listedOnJiamusiSide : Prop)
    (hegangListed : listedOnHegangSide) (jiamusiListed : listedOnJiamusiSide) :
    mustEstablishCoordination listedOnHegangSide listedOnJiamusiSide :=
  ⟨hegangListed, jiamusiListed⟩

example : mustEstablishCoordination True True := by unfold mustEstablishCoordination; decide
example : ¬ mustEstablishCoordination True False := by unfold mustEstablishCoordination; decide
```

</details>

> 第十四条　有关主管部门可以根据《中华人民共和国行政处罚法》委托嘟噜河湿地管理机构，实施相关的行政处罚。

[第 14 条 · 委托实施行政处罚 · 查看 Lean 形式化](鹤岗市嘟噜河湿地保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托实施行政处罚。有关主管部门可依行政处罚法委托嘟噜河湿地管理机构实施相关的行政处罚 -/
def mayDelegatePenalty (relevantAuthority wetlandManager relatedPenalty compliesWithLaw : Bool) : Bool :=
  relevantAuthority && wetlandManager && relatedPenalty && compliesWithLaw

theorem delegationRequiresStatutoryCompliance
    (authority manager penalty compliance : Bool)
    (permitted : mayDelegatePenalty authority manager penalty compliance = true) :
    compliance = true := by
  cases compliance <;> simp_all [mayDelegatePenalty]

example : mayDelegatePenalty true true true true = true := by decide
example : mayDelegatePenalty true false true true = false := by decide
```

</details>

### [鹤岗市城乡规划条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487)

索引公布日 2018-06-28，施行日 2018-06-28。

> 第四十一条　下列建设工程应当按照有关法律、法规、城市容貌标准以及城乡建设、市容环卫、交通运输、公安交警等有关部门的要求进行建设，免予申请核发建设工程规划许可证：
> （一）候车亭、电话亭、岗亭、公共自行车站点；
> （二）市、县人民政府确定的主要街道两侧和重要区块的建筑物以外的建筑外立面装修装饰，建筑外墙空调架、防盗窗、太阳能设备等设施以及建筑室内装修装饰；
> （三）经城乡规划主管部门依法批准的公园或者住宅小区内部的景观水池、园林小品等构筑物；
> （四）充电桩、环网柜以及用于安装灯光、旗杆、音像等设施的基座；
> （五）交通信号灯、护栏等道路交通管理设施以及各类标志、标线、界桩、监测和监控设施；
> （六）不改变道路线形、断面的道路维修；
> （七）雨水口连接管、入户管等零星管线，不改变管位轴线、管径的地下管线局部更新以及建设工程用地范围内的管线；
> （八）法律、法规、规章规定的其他免予申请核发建设工程规划许可证的建设工程。

[第 41 条 · 第六项道路维修 · 查看 Lean 形式化](鹤岗市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项道路维修。道路维修未改变道路线形和断面时，适用本项建设工程规划许可证申请豁免 -/
def roadRepairPermitExemption (roadRepair changesAlignment changesSection : Bool) : Bool :=
  roadRepair && !changesAlignment && !changesSection

theorem roadRepairExceptionFailsIfChanged (roadRepair changesAlignment changesSection : Bool)
    (changed : changesAlignment = true ∨ changesSection = true) :
    roadRepairPermitExemption roadRepair changesAlignment changesSection = false := by
  rcases changed with h | h <;> simp [roadRepairPermitExemption, h]

example : roadRepairPermitExemption true false false = true := by decide
example : roadRepairPermitExemption true false true = false := by decide
```

</details>

> 第五十七条　任何单位和个人有权就建设活动是否符合规划的要求向城乡规划主管部门查询，有权就涉嫌违法的建设活动向城乡规划主管部门或者其他有关部门举报。

[第 57 条 · 查询权与举报权 · 查看 Lean 形式化](鹤岗市城乡规划条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 查询权与举报权。单位和个人可向城乡规划主管部门查询建设活动是否符合规划，并可就涉嫌违法的建设活动向该部门或其他有关部门举报 -/
inductive PlanningRequest where
  | inquiry
  | report

def planningRequestCovered (request : PlanningRequest)
    (toPlanningAuthority toOtherRelevantAuthority suspectedViolation : Bool) : Bool :=
  match request with
  | .inquiry => toPlanningAuthority
  | .report => suspectedViolation && (toPlanningAuthority || toOtherRelevantAuthority)

theorem planningInquiryNeedsNoSuspectedViolation (otherRelevant suspectedViolation : Bool) :
    planningRequestCovered .inquiry true otherRelevant suspectedViolation = true := rfl

example : planningRequestCovered .report false true true = true := by decide
example : planningRequestCovered .report true false false = false := by decide
```

</details>

### [鹤岗市城市供热用热管理规定](https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65)

索引公布日 2021-12-23，施行日 2022-07-01。

> 第五条　工程建设开工前，建设单位或者施工单位应当向供热单位查询施工区域供热设施以及地下供热管网等相关情况，影响供热设施以及地下供热管网安全的，建设单位或者施工单位应当与供热单位商定并按照要求采取相应的保护措施。

[第 5 条 · 第五条开工前查询及保护义务 · 查看 Lean 形式化](鹤岗市城市供热用热管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条开工前查询及保护义务。建设单位或者施工单位在工程建设开工前向供热单位查询施工区域设施和地下管网情况，影响安全时还应与供热单位商定并按要求采取保护措施 -/
def heatingQueryRequired (beforeConstruction responsibleUnit : Bool) : Bool :=
  beforeConstruction && responsibleUnit

def heatingProtectionRequired
    (beforeConstruction responsibleUnit affectsFacilities affectsNetwork : Bool) : Bool :=
  heatingQueryRequired beforeConstruction responsibleUnit && (affectsFacilities || affectsNetwork)

theorem preconstruction_safety_impact_requires_consultation_and_protection
    (affectsFacilities affectsNetwork : Bool)
    (impact : affectsFacilities = true ∨ affectsNetwork = true) :
    heatingQueryRequired true true = true ∧
      heatingProtectionRequired true true affectsFacilities affectsNetwork = true := by
  rcases impact with facilities | network
  · simp [heatingProtectionRequired, heatingQueryRequired, facilities]
  · simp [heatingProtectionRequired, heatingQueryRequired, network]

example : heatingProtectionRequired true true false true = true := rfl

example : heatingQueryRequired true true = true ∧
    heatingProtectionRequired true true false false = false := by decide

example : heatingQueryRequired true false = false := rfl
```

</details>

### [鹤岗市城市公共厕所管理办法](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6)

索引公布日 2022-08-26，施行日 2022-10-01。

> 第二条　本办法适用于本市城市规划区及其他实行城市化管理的区域内公共厕所（以下简称"城市公厕"）的规划、建设、管理和服务。

[第 2 条 · 适用地域与事项 · 查看 Lean 形式化](鹤岗市城市公共厕所管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用地域与事项。本办法适用于本市城市规划区或者本市其他实行城市化管理区域内公共厕所的规划、建设、管理和服务 -/
inductive FacilityActivity where
  | planning
  | construction
  | management
  | service
  | other

def regulationApplies (inCity inPlanningArea inOtherUrbanManagedArea publicFacility : Bool)
    (activity : FacilityActivity) : Bool :=
  inCity && (inPlanningArea || inOtherUrbanManagedArea) && publicFacility &&
    (match activity with
     | .other => false
     | _ => true)

theorem otherUrbanManagedAreaCovered (inPlanningArea : Bool) :
    regulationApplies true inPlanningArea true true .planning = true ∧
    regulationApplies true inPlanningArea true true .construction = true ∧
    regulationApplies true inPlanningArea true true .management = true ∧
    regulationApplies true inPlanningArea true true .service = true := by
  cases inPlanningArea <;> decide

example : regulationApplies true true false true .service = true := by decide
example : regulationApplies true false false true .service = false := by decide
```

</details>

> 第二十五条　城市公厕使用者禁止下列行为：
> 1.  在墙壁和设施上涂抹、刻画、张贴；
> 2.  随地吐痰、乱涂乱画；
> 3.  向便器、便池内倾倒废弃物;
> 4.  在便池外便溺;
> 5.  损坏、盗窃设施设备及物资；
> 6.  将城市公厕设施、水电等资源移作他用；
> 7.  阻挠保洁人员作业，或者侮辱、殴打保洁人员；
> （八）其他不文明的使用行为。

[第 25 条 · 全条 · 查看 Lean 形式化](鹤岗市城市公共厕所管理办法.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。城市公厕使用者不得实施列举行为或其他不文明的使用行为。其他行为是否属于不文明使用作为独立事实输入。 -/
inductive ToiletConduct where
  | markCarveOrPostOnWallsOrFacilities
  | spitOrScribbleIndiscriminately
  | discardWasteIntoToilet
  | relieveOutsideToilet
  | damageOrStealFacilitiesEquipmentOrSupplies
  | divertFacilitiesWaterElectricityOrOtherResources
  | obstructInsultOrBeatCleaners
  | other (uncivilUse : Bool)

def listedConduct : ToiletConduct → Bool
  | .other _ => false
  | _ => true

def prohibitedForToiletUser (isUrbanPublicToiletUser : Bool) (conduct : ToiletConduct) : Bool :=
  isUrbanPublicToiletUser && (listedConduct conduct ||
    match conduct with
    | .other uncivilUse => uncivilUse
    | _ => false)

theorem listedConductProhibitedForUser (conduct : ToiletConduct)
    (listed : listedConduct conduct = true) :
    prohibitedForToiletUser true conduct = true := by
  simp [prohibitedForToiletUser, listed]

example : prohibitedForToiletUser true .discardWasteIntoToilet = true := by decide
example : prohibitedForToiletUser true (.other true) = true := by decide
example : prohibitedForToiletUser true (.other false) = false := by decide
example : prohibitedForToiletUser false .divertFacilitiesWaterElectricityOrOtherResources = false := by decide
```

</details>

> 第二十六条　车站、商场、宾馆、饭店、旅游景区等公共场所及社会窗口服务单位的厕所未免费对外开放的，由城市管理综合执法部门依照《黑龙江省城市市容和环境卫生管理条例》的有关规定予以处罚。
> 侮辱、殴打保洁人员的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。

[第 26 条 · 第一款收费或不对外开放 · 查看 Lean 形式化](鹤岗市城市公共厕所管理办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款收费或不对外开放。条文所涉公共场所及社会窗口服务单位的厕所未免费对外开放时，由城市管理综合执法部门依据所引条例有关规定处罚 -/
def urbanManagementPenaltyTriggered
    (coveredPlaceToilet openToPublic freeOfCharge : Bool) : Bool :=
  coveredPlaceToilet && !(openToPublic && freeOfCharge)

theorem chargingTriggersPublicToiletPenalty (openToPublic : Bool) :
    urbanManagementPenaltyTriggered true openToPublic false = true := by
  cases openToPublic <;> decide

example : urbanManagementPenaltyTriggered true false true = true := by decide
example : urbanManagementPenaltyTriggered true true true = false := by decide
```

</details>

### [鹤岗市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579)

索引公布日 2025-07-31，施行日 2025-10-01。

> 第八条　居民住宅区的业主、物业使用人应当依法履行下列消防安全主体责任：
> （一）遵守消防法律法规，遵守所在居民住宅区消防安全管理规约和消防安全管理规定的消防安全事项，执行业主大会和业主委员会依法作出的有关消防安全管理工作的决定；
> （二）按照自然资源部门批准或者不动产权证书载明的用途使用物业；
> （三）爱护消防设施及器材，配合居民委员会和物业服务人做好其管理区域内的消防安全管理工作；
> （四）做好儿童、老人、精神疾病患者、智力障碍者等人员的看护和消防安全教育；
> （五）依法安全用火、用电、用油、用气，做好自用房屋、自用设备和场地的消防安全工作，配合燃气、电力等相关单位开展消防安全检查工作，及时消除火灾隐患；
> （六）法律、法规规定的其他消防安全责任。

[第 8 条 · 第二项，业主和物业使用人的物业用途 · 查看 Lean 形式化](鹤岗市居民住宅区消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项，业主和物业使用人的物业用途。物业用途可依据自然资源部门批准或不动产权证书载明 -/
def permittedPropertyUse (matchesApproval matchesCertificate : Bool) : Bool :=
  matchesApproval || matchesCertificate

theorem useWithoutEitherBasis (matchesApproval matchesCertificate : Bool)
    (approval : matchesApproval = false) (certificate : matchesCertificate = false) :
    permittedPropertyUse matchesApproval matchesCertificate = false := by
  simp [permittedPropertyUse, approval, certificate]

example : permittedPropertyUse false true = true := by decide
example : permittedPropertyUse false false = false := by decide
```

</details>

> 第九条　居民住宅区的业主大会、业主委员会应当履行下列消防安全责任：
> （一）制定居民住宅区消防安全管理规约；
> （二）组织、督促业主、物业使用人遵守消防安全管理规定，监督管理规约和物业服务合同约定的消防安全事项；
> （三）配合居民委员会依法履行消防安全自治管理职责；
> （四）依法审核、列支、筹集专项维修资金用于公用消防设施的维修、更新和改造；
> （五）法律、法规规定的其他消防安全职责。

[第 9 条 · 第四项，专项维修资金的法定用途 · 查看 Lean 形式化](鹤岗市居民住宅区消防安全管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项，专项维修资金的法定用途。资金用于公用消防设施的维修、更新和改造 -/
inductive MaintenanceProject where
  | repair
  | renewal
  | renovation
  | other

def coveredFundingPurpose (sharedFacility : Bool) (project : MaintenanceProject) : Bool :=
  sharedFacility && match project with
    | .repair | .renewal | .renovation => true
    | .other => false

theorem privateFacilityOutsideFundingPurpose (project : MaintenanceProject) :
    coveredFundingPurpose false project = false := by
  cases project <;> rfl

example : coveredFundingPurpose true .renewal = true := by decide
example : coveredFundingPurpose true .other = false := by decide
```

</details>

> 第十一条　未成立业主委员会的居民住宅区，居民委员会应当在乡镇人民政府、街道办事处的指导下具体组织业主、物业使用人做好居民住宅区的消防安全管理工作。

[第 11 条 · 未成立业主委员会时的组织主体及指导关系 · 查看 Lean 形式化](鹤岗市居民住宅区消防安全管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成立业主委员会时的组织主体及指导关系。居民委员会在乡镇人民政府或街道办事处指导下具体组织 -/
def residentsCommitteeOrganization (hasOwnersCommittee townshipGuidance
    subdistrictGuidance : Bool) : Bool :=
  !hasOwnersCommittee && (townshipGuidance || subdistrictGuidance)

theorem subdistrictGuidanceWithoutOwnersCommittee (townshipGuidance : Bool) :
    residentsCommitteeOrganization false townshipGuidance true = true := by
  cases townshipGuidance <;> rfl

example : residentsCommitteeOrganization false true false = true := by decide
example : residentsCommitteeOrganization true false true = false := by decide
```

</details>

> 第十七条　依法需要应急使用住宅专项维修资金对公用消防设施进行维修和更新改造的，业主委员会或者物业服务人应当在收到消防救援机构或者公安派出所出具的整改通知书后依法提出使用申请，收到申请的部门应当及时予以审核处理。
> 未成立业主委员会且存在重大火灾隐患的居民住宅区，由县（区）人民政府组织进行整改。

[第 17 条 · 第一款，专项维修资金使用的申请程序 · 查看 Lean 形式化](鹤岗市居民住宅区消防安全管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，专项维修资金使用的申请程序。依法需要应急使用资金时，业主委员会或物业服务人在收到指定机关出具的整改通知书后依法申请 -/
def emergencyFundingApplicationTrigger (legallyNeeded eligibleApplicant
    receivedDesignatedNotice : Bool) : Bool :=
  legallyNeeded && eligibleApplicant && receivedDesignatedNotice

theorem applicationTriggerRequiresNotice (legallyNeeded eligibleApplicant : Bool)
    (trigger : emergencyFundingApplicationTrigger legallyNeeded eligibleApplicant false = true) :
    False := by
  simp [emergencyFundingApplicationTrigger] at trigger

example : emergencyFundingApplicationTrigger true true true = true := by decide
example : emergencyFundingApplicationTrigger true true false = false := by decide
```

</details>

### [鹤岗市文明祭祀条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484)

索引公布日 2026-09-22，施行日 2026-09-22。

> 第六条　国家公职人员应当带头抵制、劝阻使用违反法律法规或者违背公序良俗的丧葬用品进行祭祀的行为，带动家庭、亲友及周边群众文明祭祀。

[第 6 条 · 公职人员劝阻责任 · 查看 Lean 形式化](鹤岗市文明祭祀条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公职人员劝阻责任。国家公职人员对使用违法或违背公序良俗的丧葬用品进行祭祀的行为，应带头抵制、劝阻 -/
def mustResistAndDiscourage (publicOfficial usesSuppliesForRite illegal contraryToPublicDecency : Bool) : Bool :=
  publicOfficial && usesSuppliesForRite && (illegal || contraryToPublicDecency)

theorem publicDecencyAloneTriggersDuty (illegal : Bool) :
    mustResistAndDiscourage true true illegal true = true := by
  cases illegal <;> decide

example : mustResistAndDiscourage true true true false = true := by decide
example : mustResistAndDiscourage true false true true = false := by decide
```

</details>

> 第八条　在禁止区域内不得焚烧、抛撒各类祭祀用品。
> 禁止焚烧、抛撒的区域由市、县（区）人民政府根据实际情况依法合理划定，并向社会公布，禁止区域应当根据社会发展情况及时调整。

[第 8 条 · 第一款区域禁令 · 查看 Lean 形式化](鹤岗市文明祭祀条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款区域禁令。在禁止区域内焚烧或抛撒祭祀用品均受本款禁止 -/
def riteSuppliesProhibited (prohibitedArea riteSupplies burned scattered : Bool) : Bool :=
  prohibitedArea && riteSupplies && (burned || scattered)

theorem areaProhibitionNeedsProhibitedArea (area supplies burned scattered : Bool)
    (prohibited : riteSuppliesProhibited area supplies burned scattered = true) :
    area = true := by
  cases area <;> simp_all [riteSuppliesProhibited]

example : riteSuppliesProhibited true true false true = true := by decide
example : riteSuppliesProhibited false true true false = false := by decide
```

</details>

### [鹤岗市河道管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1)

索引公布日 2026-09-22，施行日 2026-09-22。

> 第十三条　河道管理范围内从事下列活动，应当经市、县水行政主管部门审查批准，涉及其他部门的，由水行政主管部门会同有关部门批准：
> （一）采砂、取土、淘金、弃置砂石或者淤泥；
> （二）爆破、钻探、挖筑鱼塘；
> （三）在河道滩地存放物料、开采地下资源及进行考古发掘；
> （四）法律、法规规定的其他情形。

[第 13 条 · 河道管理范围内考古发掘的审批 · 查看 Lean 形式化](鹤岗市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围内考古发掘的审批。在河道管理范围内进行考古发掘须经水行政主管部门审查批准，涉及其他部门时须会同有关部门批准。 -/
def archaeologyApprovalSatisfied (inRiverArea otherDepartmentsInvolved
    waterAuthorityApproved jointApproval : Bool) : Bool :=
  !inRiverArea || (waterAuthorityApproved && (!otherDepartmentsInvolved || jointApproval))

theorem soleApprovalInsufficientWhenOtherDepartmentsInvolved :
    archaeologyApprovalSatisfied true true true false = false := by decide

example : archaeologyApprovalSatisfied true true true true = true := by decide
example : archaeologyApprovalSatisfied true false false false = false := by decide
```

</details>

> 第二十一条　河道采砂管理实行政府行政首长负责制，严格执行规划制度、许可制度。
> 建立属地主管、行业监管的河道采砂监管机制，由水行政主管部门牵头，会同自然资源、交通运输、公安、海事等行政主管部门负责本行政区域内的河道采砂执法监管工作。

[第 21 条 · 河道采砂的规划和许可 · 查看 Lean 形式化](鹤岗市河道管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道采砂的规划和许可。河道采砂管理应同时严格执行规划制度和许可制度。 -/
def sandMiningSystemsImplemented (planning licensing : Bool) : Bool :=
  planning && licensing

theorem planningAloneInsufficientForSandMiningManagement :
    sandMiningSystemsImplemented true false = false := by decide

example : sandMiningSystemsImplemented true true = true := by decide
example : sandMiningSystemsImplemented false true = false := by decide
```

</details>

### [鹤岗市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467)

索引公布日 2026-09-22，施行日 2026-09-22。

> 第十条　在饮用水水源二级保护区内，禁止下列行为：
> （一）设置排污口；
> （二）新建、改建、扩建排放污染物的建设项目；
> （三）堆放化工原料、危险化学品、矿物油类以及有毒有害物品，设置易溶性、有毒有害废弃物暂存和转运站；
> （四）设置畜禽养殖场、养殖小区等经营性养殖，网箱养殖；
> （五）从事餐饮服务项目；
> （六）使用剧毒和高残留农药，滥用化肥；
> （七）使用电力、炸药、毒品捕杀鱼类；
> （八）航行、停泊汽柴油等燃料动力船舶；
> （九）丢弃、掩埋动物尸体，建造坟墓；
> （十）投放可能危害水生态环境的水生生物；
> （十一）在水体中洗刷车辆、农药器皿和其他污染水源水质的物品；
> （十二）破坏水源涵养林、水土保持林以及与水源保护相关的植被；
> （十三）采石、采砂、取土、弃置砂石；
> （十四）法律、法规规定的其他禁止行为。

[第 10 条 · 第十条第五项、第八项 · 查看 Lean 形式化](鹤岗市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条第五项、第八项。二级保护区禁止餐饮服务项目和燃料动力船舶航行、停泊 -/
def secondaryZoneActivityProhibited
    (insideSecondary catering fuelPowered sailing berthed : Bool) : Bool :=
  insideSecondary && (catering || (fuelPowered && (sailing || berthed)))

theorem fuel_vessel_berthing_prohibited (catering sailing : Bool) :
    secondaryZoneActivityProhibited true catering true sailing true = true := by
  cases catering <;> cases sailing <;> rfl

example : secondaryZoneActivityProhibited true false true false true = true := rfl

example : secondaryZoneActivityProhibited false false true false true = false := rfl

example : secondaryZoneActivityProhibited true false false true true = false := rfl
```

</details>

### [鹤岗市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29)

索引公布日 2025-11-27。

> 第二十四条　本条例自2026年3月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [鹤岗市人民代表大会及其常务委员会立法条例](原文/鹤岗市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 义务](行为规范001.lean#L23) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [16](鹤岗市人民代表大会及其常务委员会立法条例.lean#L11) · [第 17 条 · 主体权利行使](条文补录901.lean#L12) · [第 18 条 · 日数余量](条文补录001.lean#L14) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 20 条 · 义务](行为规范001.lean#L27) · [第 21 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L31) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 25 条 · 及时办理](条文补录1201.lean#L13) · [第 26 条 · 办理程度核对](条文补录2501.lean#L13) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 33 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 34 条 · 派员职责核对](条文补录2801.lean#L13) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 39 条 · 过半数](条文补录101.lean#L13) · [第 40 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 41 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 并列行为核对](条文补录2301.lean#L12) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 45 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 46 条 · 制定编制主体](条文补录2201.lean#L12) · [第 47 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 48 条 · 派员职责核对](条文补录2801.lean#L26) · [第 49 条 · 阶段义务](条文补录501.lean#L15) · [第 50 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 51 条 · 数量下限](条文补录101.lean#L26) · [52](鹤岗市人民代表大会及其常务委员会立法条例.lean#L26) · [第 53 条 · 可选决策程序](条文补录3101.lean#L68) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 56 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 57 条 · 过半数](条文补录101.lean#L37) · [第 58 条 · 可选办理方式](条文补录3101.lean#L96) · [第 59 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 61 条 · 期限余量](数值规则.lean#L11) · [第 62 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 63 条 · 义务](行为规范001.lean#L35) · [第 64 条 · 日数余量](条文补录001.lean#L29) · [第 65 条 · 工作日数余量](条文补录001.lean#L43) · [第 66 条 · 直接负责事项](条文补录801.lean#L11) · [第 67 条 · 分项义务](条文补录301.lean#L14) · [第 68 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 69 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 70 条 · 条件许可行为](条文补录901.lean#L25) · [第 71 条 · 决定审批主体](条文补录2201.lean#L25) · [第 72 条 · 过半数](条文补录101.lean#L52) · [第 73 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 74 条 · 日数余量](条文补录001.lean#L57) · [第 75 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 76 条 · 条件许可行为](条文补录901.lean#L38) · [第 77 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 78 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 79 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 80 条 · 主体许可行为](条文补录901.lean#L51) · [第 81 条 · 办理管理主体](条文补录2201.lean#L38) · [第 82 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 83 条 · 何时开始施行](条文补录14201.lean#L14) |
| [鹤岗市公园广场管理条例](原文/鹤岗市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14202.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [6](鹤岗市公园广场管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L42) · [第 8 条 · 明确事项核对](条文补录3001.lean#L25) · [第 9 条 · 分句条件义务](条文补录601.lean#L53) · [第 10 条 · 义务](行为规范001.lean#L46) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 13 条 · 并列四项任务](条文补录1101.lean#L13) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 15 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 16 条 · 分项义务](条文补录301.lean#L33) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 19 条 · 鼓励事项](条文补录1501.lean#L26) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L50) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 23 条 · 阶段义务](条文补录501.lean#L28) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [25](鹤岗市公园广场管理条例.lean#L28) · [第 26 条 · 并列义务](条文补录401.lean#L15) · [第 27 条 · 及时办理](条文补录1201.lean#L26) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 分项义务](条文补录301.lean#L56) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 31 条 · 罚款区间](数值规则.lean#L26) · [第 32 条 · 罚款区间](条文补录001.lean#L71) · [第 33 条 · 罚款区间](条文补录001.lean#L85) · [第 34 条 · 罚款区间](条文补录001.lean#L98) · [第 35 条 · 可选行为及其限定核对](条文补录7601.lean#L76) · [第 36 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 37 条 · 法律法规转致](条文补录1001.lean#L13) · [第 38 条 · 何时开始施行](条文补录14201.lean#L28) |
| [鹤岗市农村人居环境卫生管理条例](原文/鹤岗市农村人居环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L26) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L57) · [第 8 条 · 义务](行为规范001.lean#L61) · [第 9 条 · 义务](行为规范001.lean#L65) · [第 10 条 · 标准规范核对](条文补录1401.lean#L13) · [第 11 条 · 可选行为记录](条文补录9901.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L69) · [第 13 条 · 义务](行为规范001.lean#L73) · [第 14 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 15 条 · 可选行为记录](条文补录9901.lean#L31) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L77) · [第 18 条 · 及时办理](条文补录1201.lean#L39) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 20 条 · 禁止行为](条文补录001.lean#L112) · [第 21 条 · 义务](行为规范001.lean#L81) · [第 22 条 · 义务](行为规范001.lean#L85) · [23](鹤岗市农村人居环境卫生管理条例.lean#L11) · [第 24 条 · 罚款区间](数值规则.lean#L39) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 26 条 · 法律法规转致](条文补录1001.lean#L26) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 28 条 · 何时开始施行](条文补录14201.lean#L42) |
| [鹤岗市嘟噜河湿地保护条例](原文/鹤岗市嘟噜河湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae) | 18 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L92) · [第 5 条 · 义务](行为规范001.lean#L96) · [6](鹤岗市嘟噜河湿地保护条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L100) · [第 8 条 · 义务](行为规范001.lean#L104) · [第 9 条 · 义务](行为规范001.lean#L108) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 11 条 · 分项禁止](条文补录301.lean#L81) · [第 12 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [14](鹤岗市嘟噜河湿地保护条例.lean#L28) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 16 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 17 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 18 条 · 何时开始施行](条文补录001.lean#L134) |
| [鹤岗市城乡规划条例](原文/鹤岗市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 6 条 · 并列行为核对](条文补录2301.lean#L26) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L115) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 组织实施主体](条文补录2201.lean#L51) · [第 12 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L119) · [第 16 条 · 会同职责核对](条文补录2801.lean#L39) · [第 17 条 · 分句条件义务](条文补录601.lean#L79) · [第 18 条 · 条件许可行为](条文补录901.lean#L64) · [第 19 条 · 组织活动](条文补录1701.lean#L12) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 21 条 · 阶段义务](条文补录501.lean#L41) · [第 22 条 · 明确事项核对](条文补录3001.lean#L38) · [第 23 条 · 阶段义务](条文补录501.lean#L54) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 25 条 · 并列义务](条文补录401.lean#L41) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 27 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 28 条 · 报告报送要求](条文补录2401.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L123) · [第 30 条 · 分句条件义务](条文补录601.lean#L92) · [第 31 条 · 分句条件义务](条文补录601.lean#L105) · [第 32 条 · 义务](行为规范001.lean#L127) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 35 条 · 条件禁止](条文补录401.lean#L54) · [第 36 条 · 分项义务](条文补录301.lean#L104) · [第 37 条 · 分项义务](条文补录301.lean#L123) · [第 38 条 · 条件义务](条文补录401.lean#L67) · [第 39 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 40 条 · 分项义务](条文补录301.lean#L144) · [41](鹤岗市城乡规划条例.lean#L11) · [第 42 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 43 条 · 条件义务](条文补录401.lean#L80) · [第 44 条 · 日数余量](条文补录001.lean#L147) · [第 45 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 46 条 · 条件义务](条文补录401.lean#L93) · [第 47 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 48 条 · 日数余量](条文补录001.lean#L163) · [第 49 条 · 日数余量](条文补录001.lean#L177) · [第 50 条 · 日数余量](条文补录001.lean#L192) · [第 51 条 · 期限余量](数值规则.lean#L53) · [第 52 条 · 禁止](行为规范001.lean#L131) · [第 53 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 54 条 · 逐年办理](条文补录1201.lean#L52) · [第 55 条 · 义务](行为规范001.lean#L135) · [第 56 条 · 义务](行为规范001.lean#L139) · [57](鹤岗市城乡规划条例.lean#L35) · [第 58 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 59 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 60 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 61 条 · 任一情形](条文补录001.lean#L207) · [第 62 条 · 任一情形](条文补录001.lean#L224) · [第 63 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 64 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 65 条 · 罚款区间](条文补录001.lean#L240) · [第 66 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 67 条 · 何时开始施行](条文补录14201.lean#L56) |
| [鹤岗市城市供热用热管理规定](原文/鹤岗市城市供热用热管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65) | 13 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L165) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 鼓励职责核对](条文补录2801.lean#L52) · [5](鹤岗市城市供热用热管理规定.lean#L11) · [第 6 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 7 条 · 标准规范核对](条文补录1401.lean#L39) · [第 8 条 · 义务](行为规范001.lean#L146) · [第 9 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 10 条 · 数量下限](条文补录101.lean#L65) · [第 11 条 · 条件禁止](条文补录401.lean#L106) · [第 12 条 · 义务](行为规范001.lean#L150) · [第 13 条 · 何时开始施行](条文补录001.lean#L253) |
| [鹤岗市城市公共厕所管理办法](原文/鹤岗市城市公共厕所管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](鹤岗市城市公共厕所管理办法.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14203.lean#L12) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L157) · [第 7 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L161) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 11 条 · 鼓励事项](条文补录1501.lean#L40) · [第 12 条 · 条件义务](条文补录401.lean#L119) · [第 13 条 · 协调关系核对](条文补录2701.lean#L51) · [第 14 条 · 禁止](行为规范001.lean#L165) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 义务](行为规范001.lean#L169) · [第 17 条 · 分项义务](条文补录301.lean#L181) · [第 18 条 · 主体许可行为](条文补录901.lean#L77) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 20 条 · 义务](行为规范001.lean#L173) · [第 21 条 · 分句条件义务](条文补录601.lean#L118) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 24 条 · 免费办理](条文补录1201.lean#L65) · [25](鹤岗市城市公共厕所管理办法.lean#L67) · [26](鹤岗市城市公共厕所管理办法.lean#L40) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 28 条 · 法律法规转致](条文补录1001.lean#L39) · [第 29 条 · 何时开始施行](条文补录001.lean#L266) |
| [鹤岗市居民住宅区消防安全管理条例](原文/鹤岗市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L203) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 7 条 · 并列两项任务](条文补录1101.lean#L39) · [8](鹤岗市居民住宅区消防安全管理条例.lean#L11) · [9](鹤岗市居民住宅区消防安全管理条例.lean#L33) · [第 10 条 · 数量下限](条文补录101.lean#L78) · [11](鹤岗市居民住宅区消防安全管理条例.lean#L61) · [第 12 条 · 义务](行为规范001.lean#L180) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 条件义务](条文补录401.lean#L132) · [第 15 条 · 通知告知要求](条文补录2401.lean#L24) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [17](鹤岗市居民住宅区消防安全管理条例.lean#L77) · [第 18 条 · 义务](行为规范001.lean#L184) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 21 条 · 分项禁止](条文补录301.lean#L220) · [第 22 条 · 禁止行为](条文补录001.lean#L279) · [第 23 条 · 罚款区间](条文补录001.lean#L296) · [第 24 条 · 罚款区间](数值规则.lean#L66) · [第 25 条 · 法律法规转致](条文补录1001.lean#L52) · [第 26 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 28 条 · 何时开始施行](条文补录001.lean#L309) |
| [鹤岗市文明祭祀条例](原文/鹤岗市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484) | 16 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [6](鹤岗市文明祭祀条例.lean#L11) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L39) · [8](鹤岗市文明祭祀条例.lean#L26) · [第 9 条 · 及时办理](条文补录1201.lean#L78) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 12 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 14 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 15 条 · 本法规术语与完整定义的双向比对](条文补录14203.lean#L30) · [第 16 条 · 何时开始施行](条文补录14201.lean#L70) |
| [鹤岗市河道管理条例](原文/鹤岗市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1) | 35 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 12 条 · 普遍禁止](条文补录701.lean#L40) · [13](鹤岗市河道管理条例.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 组织开展活动](条文补录1701.lean#L51) · [第 16 条 · 办理管理主体](条文补录2201.lean#L77) · [第 17 条 · 并列义务](条文补录401.lean#L171) · [第 18 条 · 并列义务](条文补录401.lean#L184) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 条件义务](条文补录401.lean#L197) · [21](鹤岗市河道管理条例.lean#L30) · [第 22 条 · 并列两项任务](条文补录1101.lean#L78) · [第 23 条 · 并列四项任务](条文补录1101.lean#L91) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 25 条 · 会同办理](条文补录1201.lean#L91) · [第 26 条 · 制定编制主体](条文补录2201.lean#L90) · [第 27 条 · 分项禁止](条文补录301.lean#L293) · [第 28 条 · 分句条件义务](条文补录601.lean#L144) · [第 29 条 · 分句条件禁止](条文补录601.lean#L157) · [第 30 条 · 罚款区间](数值规则.lean#L79) · [第 31 条 · 罚款区间](条文补录001.lean#L322) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 33 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 34 条 · 法律法规转致](条文补录1001.lean#L65) · [第 35 条 · 何时开始施行](条文补录14201.lean#L84) |
| [鹤岗市饮用水水源保护条例](原文/鹤岗市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 义务](行为规范001.lean#L213) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L217) · [第 7 条 · 义务](行为规范001.lean#L221) · [第 8 条 · 公示公开要求](条文补录2401.lean#L37) · [第 9 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [10](鹤岗市饮用水水源保护条例.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L183) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 14 条 · 禁止行为](条文补录001.lean#L352) · [第 15 条 · 义务](行为规范001.lean#L225) · [第 16 条 · 加强工作](条文补录1701.lean#L64) · [第 17 条 · 义务](行为规范001.lean#L229) · [第 18 条 · 义务](行为规范001.lean#L233) · [第 19 条 · 义务](行为规范001.lean#L237) · [第 20 条 · 义务](行为规范001.lean#L241) · [第 21 条 · 禁止](行为规范001.lean#L245) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 23 条 · 罚款区间](条文补录001.lean#L370) · [第 24 条 · 限期指令核对](条文补录2601.lean#L12) · [第 25 条 · 罚款区间](数值规则.lean#L92) · [第 26 条 · 倍数罚款](条文补录101.lean#L106) · [第 27 条 · 罚款区间](条文补录001.lean#L385) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 29 条 · 法律法规转致](条文补录1001.lean#L78) · [第 30 条 · 何时开始施行](条文补录14201.lean#L112) |
| [鹤岗市建筑垃圾管理条例](原文/鹤岗市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 并列两项任务](条文补录1101.lean#L52) · [第 7 条 · 直接负责事项](条文补录801.lean#L116) · [第 8 条 · 义务](行为规范001.lean#L191) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 10 条 · 义务](行为规范001.lean#L195) · [第 11 条 · 普遍禁止](条文补录701.lean#L14) · [第 12 条 · 并列义务](条文补录401.lean#L158) · [第 13 条 · 办理管理主体](条文补录2201.lean#L64) · [第 14 条 · 分项义务](条文补录301.lean#L239) · [第 15 条 · 分项义务](条文补录301.lean#L257) · [第 16 条 · 义务](行为规范001.lean#L199) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 18 条 · 鼓励事项](条文补录1501.lean#L54) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 21 条 · 义务与禁止](条文补录601.lean#L131) · [第 22 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L40) · [24](施行日期.lean#L1) |
| [鹤岗市餐厨垃圾管理条例](原文/鹤岗市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 6 条 · 并列三项任务](条文补录1101.lean#L104) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 8 条 · 数量下限](条文补录101.lean#L95) · [第 9 条 · 分项义务](条文补录301.lean#L317) · [第 10 条 · 分项义务](条文补录301.lean#L337) · [第 11 条 · 分项义务](条文补录301.lean#L357) · [第 12 条 · 禁止行为](条文补录001.lean#L335) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 14 条 · 义务](行为规范001.lean#L206) · [第 15 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 16 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 17 条 · 何时开始施行](条文补录14201.lean#L98) |
