# 泰安市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 20 件**　共归档 20 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 794 / 794 个可计条号，其中 774 条涉及具体规则，另有 20 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [泰安市供热条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0)

索引公布日 2020-11-27，施行日 2021-01-01。

> 第四十五条　任何单位和个人不得实施下列危害供热设施安全的行为：
> （一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施。
> （二）破坏或者擅自安装、拆卸、改装、干扰用热计量设施。
> （三）擅自将自有用热设施与供热管道连接。
> （四）利用供热管道或者支架悬挂物体。
> （五）在规定的供热设施安全间距范围内，建设建筑物、构筑物、敷设管线或者种植深根植物。
> （六）在规定的供热设施安全间距范围内，爆破、挖坑、掘土或者打桩。
> （七）在规定的供热设施安全间距范围内，堆放垃圾、杂物、易燃易爆等危险物品，排放污水、腐蚀性液体或者气体。
> （八）其他危害供热设施安全的行为。

[第 45 条 · 第一至第五项、第六项中挖坑掘土打桩、第七项中垃圾杂物及污水、第八项 · 查看 Lean 形式化](泰安市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至第五项、第六项中挖坑掘土打桩、第七项中垃圾杂物及污水、第八项。以是否取得授权、是否处于规定的安全间距范围内等事实，表示列明行为是否落入所建模的禁止范围。第五项仅使用已归类为该项所列活动的输入，第八项以已认定为其他危害行为为输入 -/
inductive HeatingConduct where
  | damageFacility
  | alterOrRemoveFacility (authorized : Bool)
  | damageMeter
  | installRemoveAlterOrInterfereWithMeter (authorized : Bool)
  | connectOwnEquipment (authorized : Bool)
  | hangObjectFromPipeOrSupport
  | listedLandUse (withinClearance : Bool)
  | ordinaryExcavationOrPiling (withinClearance : Bool)
  | ordinaryWasteOrSewage (withinClearance : Bool)
  | otherConduct (foundToEndangerFacility : Bool)

def prohibitedHeatingConduct : HeatingConduct → Bool
  | .damageFacility => true
  | .alterOrRemoveFacility authorized => !authorized
  | .damageMeter => true
  | .installRemoveAlterOrInterfereWithMeter authorized => !authorized
  | .connectOwnEquipment authorized => !authorized
  | .hangObjectFromPipeOrSupport => true
  | .listedLandUse withinClearance => withinClearance
  | .ordinaryExcavationOrPiling withinClearance => withinClearance
  | .ordinaryWasteOrSewage withinClearance => withinClearance
  | .otherConduct foundToEndangerFacility => foundToEndangerFacility

theorem listedLandUseProhibitedIffWithinClearance (withinClearance : Bool) :
    prohibitedHeatingConduct (.listedLandUse withinClearance) = true ↔
      withinClearance = true := by
  rfl

example : prohibitedHeatingConduct (.listedLandUse true) = true := by decide
example : prohibitedHeatingConduct (.listedLandUse false) = false := by decide
example : prohibitedHeatingConduct (.connectOwnEquipment false) = true := by decide
example : prohibitedHeatingConduct (.connectOwnEquipment true) = false := by decide
example : prohibitedHeatingConduct (.ordinaryExcavationOrPiling true) = true := by decide
example : prohibitedHeatingConduct (.ordinaryWasteOrSewage false) = false := by decide
```

</details>

### [泰安市停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e)

索引公布日 2022-12-22，施行日 2023-01-01。

> 第二十四条　停车设施经营管理者应当遵守下列规定：
> 1.  在显著位置设置停车设施标志牌，标明停车设施位置、名称、停车类型、车（泊）位数量、收费依据、收费标准、监督电话、优惠及免费政策等；
> （二）制定完善的安全管理、车辆停放、设施养护、环境卫生等管理制度以及应对突发事件的应急预案；
> （三）做好停车设施日常管理和维护工作，保持停车设施设备完整齐全、正常使用；
> （四）维护停车设施内车辆停放和行驶秩序；
> （五）加强停车设施安全管理，确保消防车通道通畅，发现载有爆炸性、毒害性、放射性、腐蚀性等危险物质的可疑车辆进入，采取相应措施，及时向公安机关报告；
> （六）按照规定标准收费并出具合法票据；
> （七）无正当理由不得拒绝提供车辆停放服务；
> （八）不得以任何形式将道路停车泊位提供给单位或者个人固定使用；
> （九）道路停车泊位工作人员应当佩戴统一的服务标识；
> （十）法律、法规规定的其他事项。

[第 24 条 · 第六项收费与票据义务 · 查看 Lean 形式化](泰安市停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项收费与票据义务。核对停车设施经营管理者是否按照规定标准收费并出具合法票据。 -/
def fulfillsChargeDuties (standardRate lawfulReceipt : Bool) : Bool :=
  standardRate && lawfulReceipt

theorem lawfulReceiptRequired : fulfillsChargeDuties true false = false := rfl

example : fulfillsChargeDuties true true = true := rfl
example : fulfillsChargeDuties false true = false := rfl
```

</details>

> 第三十五条　违反本条例第三十条第一款、第二款第（一）（二）项规定，擅自设置、撤除、占用、挪用停车泊位的，或者擅自在城市道路以外的公共区域设置固定或者可移动障碍物阻碍机动车停放或者通行的，以及在未取得所有权或者专属使用权的停车位上设置地桩、地锁或者其他障碍物的，由公安机关责令限期改正，可以处五百元的罚款。

[第 35 条 · 责令限期改正和五百元罚款裁量 · 查看 Lean 形式化](泰安市停车管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令限期改正和五百元罚款裁量。对本条所列任一情形，由公安机关责令限期改正，可以并处五百元罚款。 -/
def measuresForParkingViolation (covered : Bool) : Bool × Option Nat :=
  if covered then (true, some 500) else (false, none)

theorem coveredViolationTriggersOrderAndPermitsFine :
    measuresForParkingViolation true = (true, some 500) := rfl

example : (measuresForParkingViolation true).2 = some 500 := rfl
example : measuresForParkingViolation false = (false, none) := rfl
```

</details>

> 第三十六条　违反本条例第三十条第二款第（三）（四）规定，擅自占用公共停车场从事经营活动的，或者擅自占用道路以外的公共区域从事停车收费活动的，由公安机关责令限期改正；逾期不改正的，自责令改正之日起，按照占用的停车位数，处每一停车位每日一百元的罚款。

[第 36 条 · 逾期未改的停车位按日罚款 · 查看 Lean 形式化](泰安市停车管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未改的停车位按日罚款。在适用本条且逾期未改正时，按自责令改正之日起的计罚日数及占用停车位数，以每位每日一百元计罚。 -/
def overdueParkingFine (overdue : Bool) (occupiedSpaces daysSinceOrder : Nat) : Nat :=
  if overdue then occupiedSpaces * daysSinceOrder * 100 else 0

theorem timelyCorrectionAvoidsDailyFine (occupiedSpaces daysSinceOrder : Nat) :
    overdueParkingFine false occupiedSpaces daysSinceOrder = 0 := rfl

example : overdueParkingFine true 3 5 = 1500 := rfl
example : overdueParkingFine false 3 5 = 0 := rfl
```

</details>

### [泰安市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3)

索引公布日 2022-07-29，施行日 2022-11-01。

> 第三条　养犬管理遵循政府部门监管、基层组织参与、养犬人自律、社会公众监督相结合的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](泰安市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。基层组织参与与社会公众监督均是相结合原则的组成部分。 -/
def communityParticipationAndOversight (grassrootsParticipation publicOversight : Bool) : Bool :=
  grassrootsParticipation && publicOversight

theorem communityParticipationAndOversight_rule (grassrootsParticipation publicOversight : Bool) (h₁ : grassrootsParticipation = true) (h₂ : publicOversight = true) :
    communityParticipationAndOversight grassrootsParticipation publicOversight = true := by
  simp [communityParticipationAndOversight, h₁, h₂]

example : communityParticipationAndOversight true true = true := by decide
example : communityParticipationAndOversight true false = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府应当把养犬管理纳入市（县）域社会治理，建立工作协调机制，组织协调解决养犬管理工作中的重大问题，对犬只防疫、收容救助工作实行统一领导，并将养犬管理所需经费纳入本级财政预算。
> 乡镇人民政府、街道办事处应当将养犬管理纳入基层社会治理，做好本辖区内的狂犬病等与犬只有关的疫病预防与控制工作，组织协调居民委员会、村民委员会做好本辖区流浪犬的控制和处置，组织、协助做好犬只免疫、登记等工作。
> 居民委员会、村民委员会、业主委员会或者物业服务企业应当依法调解在本辖区内因养犬引起的纠纷，劝阻、制止不文明养犬行为，及时向有关部门报告，并配合做好相关监督管理工作；可以组织制定并监督实施文明养犬规约，引导、督促养犬人依法、文明养犬。

[第 4 条 · 县级以上治理 · 查看 Lean 形式化](泰安市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上治理。市县政府应建立养犬工作协调机制并将经费纳入本级财政预算。 -/
def dogGovernanceDutiesMet (coordinationMechanism budgetIncludesCosts : Bool) : Bool :=
  coordinationMechanism && budgetIncludesCosts

theorem dogGovernanceDutiesMet_rule (coordinationMechanism budgetIncludesCosts : Bool) (h₁ : coordinationMechanism = true) (h₂ : budgetIncludesCosts = true) :
    dogGovernanceDutiesMet coordinationMechanism budgetIncludesCosts = true := by
  simp [dogGovernanceDutiesMet, h₁, h₂]

example : dogGovernanceDutiesMet true true = true := by decide
example : dogGovernanceDutiesMet true false = false := by decide
```

</details>

> 第五条　公安机关主管养犬管理工作，负责犬只登记管理、犬只扰民伤人事件处置等工作，并依法查处相关违法行为。
> 住房城乡建设部门负责指导业主委员会、物业服务企业等参与养犬管理工作。
> 城市管理（综合行政执法）部门负责对因养犬影响市容环境卫生等进行监督管理，并依法查处相关违法行为。
> 农业农村部门负责对犬只检疫、诊疗、免疫等进行监督管理，指导死亡犬只无害化处理，并依法查处相关违法行为。
> 卫生健康部门负责犬伤处置、狂犬病人救治、人用狂犬病疫苗供应及接种、人类狂犬病疫情监测等工作。
> 市场监督管理部门负责对犬只交易活动进行监督管理。
> 精神文明建设委员会办公室以及发展改革、教育、民政、财政、自然资源和规划、文化和旅游、行政审批服务等部门按照各自职责，做好养犬管理相关工作。

[第 5 条 · 登记管理 · 查看 Lean 形式化](泰安市养犬管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记管理。公安机关负责犬只登记管理。 -/
def dogRegistrationDuty (publicSecurity dogRegistration : Bool) : Bool :=
  publicSecurity && dogRegistration

theorem dogRegistrationDuty_rule (publicSecurity dogRegistration : Bool) (h₁ : publicSecurity = true) (h₂ : dogRegistration = true) :
    dogRegistrationDuty publicSecurity dogRegistration = true := by
  simp [dogRegistrationDuty, h₁, h₂]

example : dogRegistrationDuty true true = true := by decide
example : dogRegistrationDuty true false = false := by decide
```

</details>

> 第十二条　在重点管理区内，禁止饲养、销售大型犬或者烈性犬，但盲人饲养导盲犬、肢体重残的残疾人饲养扶助犬的除外。
> 在一般管理区内，饲养烈性犬应当实行拴养或者圈养；除免疫、诊疗外，不得携带外出；因免疫、诊疗携带外出的，应当装入犬笼。
> 本市大型犬的身高体长标准及烈性犬的禁养品种名录，由市农业农村部门会同市公安机关确定，并向社会公布。相关标准及名录需要调整的，应当及时公布。

[第 12 条 · 标准发布 · 查看 Lean 形式化](泰安市养犬管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准发布。大型犬标准及烈性犬名录由市农业农村部门会同市公安机关确定并向社会公布。 -/
def dogStandardsPublication (jointDetermination publiclyAnnounced : Bool) : Bool :=
  jointDetermination && publiclyAnnounced

theorem dogStandardsPublication_rule (jointDetermination publiclyAnnounced : Bool) (h₁ : jointDetermination = true) (h₂ : publiclyAnnounced = true) :
    dogStandardsPublication jointDetermination publiclyAnnounced = true := by
  simp [dogStandardsPublication, h₁, h₂]

example : dogStandardsPublication true true = true := by decide
example : dogStandardsPublication true false = false := by decide
```

</details>

> 第二十条　养犬人应当遵守有关法律、法规，遵守社会公德，自觉维护公共秩序，不得损害公共利益和他人合法权益，做到依法、文明养犬，并遵守下列规定：
> （一）在本户住（居）所或者单位内部饲养，不得侵占楼顶、楼道、绿地等公共区域；
> （二）不得损坏公共设施；
> （三）不得干扰他人正常生活，犬吠干扰他人正常生活的，应当采取有效措施即时制止；
> （四）不得放任、驱使犬只恐吓、伤害他人；
> （五）不得放任犬只自行出户；
> （六）不得组织、参与斗犬活动；
> （七）不得遗弃犬只，任何人不得虐待犬只；
> （八）法律、法规规定的其他事项。

[第 20 条 · 公共区域 · 查看 Lean 形式化](泰安市养犬管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共区域。不得在养犬时侵占楼顶、楼道、绿地等公共区域。 -/
def publicSpaceEncroachmentProhibited (keepingDog occupiesPublicSpace : Bool) : Bool :=
  keepingDog && occupiesPublicSpace

theorem publicSpaceEncroachmentProhibited_rule (keepingDog occupiesPublicSpace : Bool) (h₁ : keepingDog = true) (h₂ : occupiesPublicSpace = true) :
    publicSpaceEncroachmentProhibited keepingDog occupiesPublicSpace = true := by
  simp [publicSpaceEncroachmentProhibited, h₁, h₂]

example : publicSpaceEncroachmentProhibited true true = true := by decide
example : publicSpaceEncroachmentProhibited true false = false := by decide
```

</details>

> 第二十二条　下列单位和场所，除专门为犬只提供服务的区域外，禁止饲养犬只和携犬进入：
> （一）国家机关和企事业单位等办公场所、政务便民服务场所、医疗机构、教育教学机构、金融机构；
> （二）图书馆、博物馆、纪念馆、科技馆、美术馆、少年宫、文化宫、影剧院、会展中心、体育场馆等公共文化体育场所以及大型商场、超市、酒店、餐厅、集贸市场等人群密集的公共场所；
> （三）风景名胜区核心区域、烈士陵园；
> （四）公共交通工具以及候车（机、船）室。
> 盲人饲养导盲犬、肢体重残的残疾人饲养扶助犬的，不受前款限制。

[第 22 条 · 出入限制 · 查看 Lean 形式化](泰安市养犬管理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出入限制。列举场所限制携犬进入，但专门为犬只服务的区域及法定辅助犬例外。 -/
def dogEntryProhibited (listed dogServiceZone protectedAssistanceDog : Bool) : Bool :=
  listed && !dogServiceZone && !protectedAssistanceDog

theorem dogEntryProhibited_rule (listed dogServiceZone protectedAssistanceDog : Bool) (h₁ : listed = true) (h₂ : dogServiceZone = false) (h₃ : protectedAssistanceDog = false) :
    dogEntryProhibited listed dogServiceZone protectedAssistanceDog = true := by
  simp [dogEntryProhibited, h₁, h₂, h₃]

example : dogEntryProhibited true false false = true := by decide
example : dogEntryProhibited true true false = false := by decide
```

</details>

> 第三十七条　违反本条例规定，有下列行为之一的，由农业农村部门依照《中华人民共和国动物防疫法》《山东省动物防疫条例》等法律、法规的规定予以处罚：
> （一）违反本条例第九条、第十六条第一款规定，未为犬只进行免疫或者犬只免疫证损毁、遗失未及时补办的；
> （二）违反本条例第二十七条规定，未对患有或者疑似患有狂犬病的犬只采取隔离控制措施或者未及时向农业农村部门报告的；
> （三）违反本条例第二十八条规定，未按照规定处理或者随意弃置犬只尸体的。
> 违反本条例第十条第二款、第十六条第一款规定，在重点管理区内，未为犬只植入电子标识或者损毁、遗失电子标识未补植的，由农业农村部门责令限期改正；逾期不改正的，处二百元的罚款。

[第 37 条 · 电子标识限期改正 · 查看 Lean 形式化](泰安市养犬管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子标识限期改正。重点管理区电子标识未植入或损毁遗失后未补植，由农业农村部门责令限期改正。 -/
def electronicIdentifierCorrection (priorityManagementZone requiredIdentifierMissing : Bool) : Bool :=
  priorityManagementZone && requiredIdentifierMissing

theorem electronicIdentifierCorrection_rule (priorityManagementZone requiredIdentifierMissing : Bool) (h₁ : priorityManagementZone = true) (h₂ : requiredIdentifierMissing = true) :
    electronicIdentifierCorrection priorityManagementZone requiredIdentifierMissing = true := by
  simp [electronicIdentifierCorrection, h₁, h₂]

example : electronicIdentifierCorrection true true = true := by decide
example : electronicIdentifierCorrection true false = false := by decide
```

</details>

### [泰安市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538)

按索引 2024-06-05 公布版本，2024-06-05 施行。

> 第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](泰安市制定地方性法规条例.lean#L13)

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

### [泰安市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91)

索引公布日 2026-07-27，施行日 2026-10-01。

> 第十七条　市、大运河沿线县（区）人民政府应当组织相关主管部门采取以下措施，优化大运河生态环境：
> （一）按照国家和省相关规划要求，划定滨河生态空间与核心监控区，纳入国土空间规划，落实生态环境保护、国土空间等管控要求，并与大运河文化遗产及其历史风貌相适应，滨河生态空间内严格控制新增非公益性建设用地，并因地制宜制定发布核心监控区禁止和限制发展产业目录，对其开发利用实行负面清单准入管理；
> （二）加强大运河河道水系治理管护和岸线保护，建立健全大运河水体污染防治机制，严格管控污染排放；
> （三）加强大运河河道两岸文化景观保护和修复。

[第 17 条 · 第一项滨河生态空间与核心监控区划定和规划纳入 · 查看 Lean 形式化](泰安市大运河文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项滨河生态空间与核心监控区划定和规划纳入。核对是否按国家和省相关规划要求划定两类区域，并将两者纳入国土空间规划。 -/
def bothZonesPlanned (bothDesignated riverSpaceIncluded coreZoneIncluded : Bool) : Bool :=
  bothDesignated && riverSpaceIncluded && coreZoneIncluded

theorem coreZoneMustBeIncluded : bothZonesPlanned true true false = false := rfl

example : bothZonesPlanned true true true = true := rfl
example : bothZonesPlanned true false true = false := rfl
```

</details>

> 第三十五条　本条例自2026年10月1日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [泰安市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第十二条　文明出行，自觉遵守下列规定：
> （一）行人不闯红灯、乱穿马路、翻越和倚坐道路隔离设施；不在非人行道上行走；
> （二）行人遇机动车礼让、避让时，应当安全快速通过；
> （三）乘坐公共交通工具有序上下、文明礼让，不强迫他人让座，不占座、霸座；不得扰乱公共交通秩序、干扰驾驶人安全行车；
> （四）不得在机动车道内乞讨、兜售物品、散发物品等。

[第 12 条 · 第二项、第四项 · 查看 Lean 形式化](泰安市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项、第四项。把机动车礼让或避让时的通行要求与机动车道内的行为禁止分别判断。 -/
def unsafeCrossing (pedestrian yielded avoided safe quick : Bool) : Bool :=
  pedestrian && (yielded || avoided) && !(safe && quick)

def prohibitedLaneActivity (motorLane begging vending distributing : Bool) : Bool :=
  motorLane && (begging || vending || distributing)

theorem yieldAndLaneRules :
    unsafeCrossing true false true true false = true ∧
    prohibitedLaneActivity true false false true = true := by decide

example : unsafeCrossing true true false true true = false := by decide
example : prohibitedLaneActivity false false false true = false := by decide
```

</details>

> 第十四条　不得在林区和能够引起森林火灾的区域、场所内燃放烟花爆竹、吸烟、野炊、祭祀用火，以及从事其他易引发森林火灾的活动。

[第 14 条 · 林区及能够引起森林火灾的区域、场所内的行为禁令 · 查看 Lean 形式化](泰安市文明行为促进条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林区及能够引起森林火灾的区域、场所内的行为禁令。在上述任一地点，禁止所列行为及其他易引发森林火灾的活动。 -/
inductive FireRiskActivity where
  | fireworks | smoking | outdoorCooking | ritualFire | other (easilyCausesForestFire : Bool)

def coveredFireRiskActivity : FireRiskActivity → Bool
  | .other easilyCausesForestFire => easilyCausesForestFire
  | _ => true

def prohibitedForestActivity (inForestArea inFirePronePlace : Bool)
    (activity : FireRiskActivity) : Bool :=
  (inForestArea || inFirePronePlace) && coveredFireRiskActivity activity

theorem forest_prohibition_iff_covered_activity
    (inFirePronePlace : Bool) (activity : FireRiskActivity) :
    prohibitedForestActivity true inFirePronePlace activity = true ↔
      coveredFireRiskActivity activity = true := by
  simp [prohibitedForestActivity]

example : prohibitedForestActivity false true .ritualFire = true := by decide
example : prohibitedForestActivity false false .smoking = false := by decide
example : prohibitedForestActivity true false (.other false) = false := by decide
```

</details>

> 第十五条　自觉遵守下列文明居住行为规范：
> （一）邻里之间和睦相处、团结互助，爱护和合理使用公共空间、设施设备，积极参与楼院、社区的公益活动；
> （二）装修房屋不得干扰他人正常生活，不得影响建（构）筑物安全。

[第 15 条 · 第二项 · 查看 Lean 形式化](泰安市文明行为促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。装修干扰他人正常生活与影响建（构）筑物安全是两项独立禁止条件。 -/
def prohibitedRenovation (renovating disruptsLife affectsSafety : Bool) : Bool :=
  renovating && (disruptsLife || affectsSafety)

theorem structuralImpactDuringRenovation (disruptsLife : Bool) :
    prohibitedRenovation true disruptsLife true = true := by
  cases disruptsLife <;> decide

example : prohibitedRenovation true true false = true := by decide
example : prohibitedRenovation true false false = false := by decide
```

</details>

> 第十九条　倡导文明上网，不得在网上从事编造、传播、散布低俗淫秽信息、暴力信息、虚假信息，侮辱或者诽谤他人，播发、转发灾害现场血腥画面或者伤害公民情感的照片、视频，以及其他违背公序良俗、损害他人合法权益的活动。

[第 19 条 · 文明上网倡导及网上行为禁令 · 查看 Lean 形式化](泰安市文明行为促进条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明上网倡导及网上行为禁令。倡导文明上网。网上实施列举的行为，或者实施同时违背公序良俗并损害他人合法权益的其他行为，属于禁令范围。 -/
inductive OnlineContentKind where
  | vulgarOrObscene | violent | falseInformation | other
  deriving DecidableEq

inductive OnlineActivity where
  | fabricate (kind : OnlineContentKind)
  | transmit (kind : OnlineContentKind)
  | disseminate (kind : OnlineContentKind)
  | insult | defame
  | broadcastMedia (bloodyDisasterScene hurtsCitizensFeelingsPhotoOrVideo : Bool)
  | forwardMedia (bloodyDisasterScene hurtsCitizensFeelingsPhotoOrVideo : Bool)
  | other (violatesPublicOrderAndGoodMorals harmsLegitimateRights : Bool)

def coveredOnlineActivity : OnlineActivity → Bool
  | .fabricate kind | .transmit kind | .disseminate kind => kind != .other
  | .insult | .defame => true
  | .broadcastMedia bloody hurtful | .forwardMedia bloody hurtful => bloody || hurtful
  | .other violates harms => violates && harms

def prohibitedOnlineActivity (online : Bool) (activity : OnlineActivity) : Bool :=
  online && coveredOnlineActivity activity

theorem other_online_activity_prohibited_iff_both_conditions (violates harms : Bool) :
    prohibitedOnlineActivity true (.other violates harms) = true ↔
      violates = true ∧ harms = true := by
  simp [prohibitedOnlineActivity, coveredOnlineActivity]

example : prohibitedOnlineActivity true (.disseminate .falseInformation) = true := by decide
example : prohibitedOnlineActivity false .defame = false := by decide
example : prohibitedOnlineActivity true (.other true false) = false := by decide
example : prohibitedOnlineActivity true (.forwardMedia false true) = true := by decide
```

</details>

> 第四十条　国家机关、企业事业单位、人民团体、社会组织等单位、组织聘请的文明行为劝导员、监督员，应当在其工作场所、营业场所或者服务区域内设置文明行为规范宣传设施，加强文明行为宣传和引导，对不文明行为进行劝阻、制止；对不听劝阻、制止的，应当及时告知公安机关、城市管理等有权管理的部门进行处理。

[第 40 条 · 不听劝阻、制止的告知义务 · 查看 Lean 形式化](泰安市文明行为促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不听劝阻、制止的告知义务。在劝导员或监督员工作、营业或服务区域内，对不听劝阻或制止的不文明行为，应当及时告知有权管理的部门。 -/
def mustNotifyDepartment
    (hired inAssignedArea uncivil ignoresPersuasion ignoresIntervention : Bool) : Bool :=
  hired && inAssignedArea && uncivil && (ignoresPersuasion || ignoresIntervention)

theorem continuedMisconductRequiresNotice :
    mustNotifyDepartment true true true false true = true := by decide

example : mustNotifyDepartment true true true true false = true := by decide
example : mustNotifyDepartment true true true false false = false := by decide
```

</details>

> 第四十六条　违反本条例规定，采取下列行为的，由有权管理的部门进行劝导、告诫，并责令当场改正或者限期改正、采取补救措施；当场不改正、逾期不改正或者不采取补救措施的，按照相关法律、法规规定予以处罚：
> （一）随地吐痰、便溺，乱扔塑料袋、口香糖、果皮纸屑、烟蒂等废弃物的；
> （二）在建（构）筑物的阳台外、窗外、屋顶、平台、外走廊、楼道等空间停放、堆放、吊挂有碍市容市貌的物品的；
> （三）其他法律、法规规定应当处罚的行为。

[第 46 条 · 从劝导、告诫和责令改正到依法处罚 · 查看 Lean 形式化](泰安市文明行为促进条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从劝导、告诫和责令改正到依法处罚。对本条列举行为，根据当场改正、限期改正和补救要求的执行结果判断是否进入依法处罚阶段。 -/
def penaltyStage (covered failedImmediate failedDeadline failedRemedy : Bool) : Bool :=
  covered && (failedImmediate || failedDeadline || failedRemedy)

theorem missedDeadlineTriggersPenaltyStage :
    penaltyStage true false true false = true := by decide

example : penaltyStage true false false true = true := by decide
example : penaltyStage true false false false = false := by decide
```

</details>

### [泰安市暴雨灾害预警与响应条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120)

索引公布日 2023-12-06，施行日 2024-01-01。

> 第一条　为了防御暴雨灾害，规范暴雨灾害预警与响应活动，避免、减轻因暴雨灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国突发事件应对法》《中华人民共和国气象法》《气象灾害防御条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](泰安市暴雨灾害预警与响应条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。防御暴雨灾害和规范预警响应均为条例目的。 -/
def rainOrdinanceObjective (disasterPrevention responseRegulation : Bool) : Bool :=
  disasterPrevention || responseRegulation

theorem rainOrdinanceObjective_rule (disasterPrevention responseRegulation : Bool) (h : disasterPrevention = true) :
    rainOrdinanceObjective disasterPrevention responseRegulation = true := by
  simp [rainOrdinanceObjective, h]

example : rainOrdinanceObjective true false = true := by decide
example : rainOrdinanceObjective false false = false := by decide
```

</details>

> 第五条　气象主管机构负责暴雨天气的监测、预报、预警，参与暴雨灾害应急处置，协助有关部门做好因暴雨引发的次生灾害的监测、预报、预警。
> 应急管理部门负责组织、协调、监督暴雨灾害的响应与处置工作，组织指导暴雨灾害应急救援工作，组织核查灾情，发布灾情以及救灾工作情况，组织、协调灾区救灾和救助受灾群众。
> 发展和改革、教育、工业和信息化、公安、民政、财政、自然资源和规划、住房和城乡建设、城市管理、交通运输、水利、农业农村、商务、文化和旅游、卫生健康、消防救援、通信、电力等部门、单位应当按照各自职责，做好暴雨灾害预警与响应的相关工作。

[第 5 条 · 气象主管机构职责 · 查看 Lean 形式化](泰安市暴雨灾害预警与响应条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象主管机构职责。暴雨天气监测和预报属于气象主管机构职责。 -/
def weatherAuthorityDuty (monitoring forecasting : Bool) : Bool :=
  monitoring || forecasting

theorem weatherAuthorityDuty_rule (monitoring forecasting : Bool) (h : monitoring = true) :
    weatherAuthorityDuty monitoring forecasting = true := by
  simp [weatherAuthorityDuty, h]

example : weatherAuthorityDuty true false = true := by decide
example : weatherAuthorityDuty false false = false := by decide
```

</details>

> 第七条　公民、法人和其他组织应当密切关注暴雨预警信号、灾害预警、安全警示和防御指引等发布情况，服从应急抢险救援指挥，配合做好人员转移和应急处置，开展防灾避险和自救互救，并应当根据暴雨预警信号，避免或者减少在暴雨发生区域的户外活动。

[第 7 条 · 户外活动 · 查看 Lean 形式化](泰安市暴雨灾害预警与响应条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外活动。在暴雨发生区域开展户外活动应根据预警信号避免或者减少活动。 -/
def reduceOutdoorActivity (warningSignal outdoorsInRainArea : Bool) : Bool :=
  warningSignal && outdoorsInRainArea

theorem reduceOutdoorActivity_rule (warningSignal outdoorsInRainArea : Bool) (h₁ : warningSignal = true) (h₂ : outdoorsInRainArea = true) :
    reduceOutdoorActivity warningSignal outdoorsInRainArea = true := by
  simp [reduceOutdoorActivity, h₁, h₂]

example : reduceOutdoorActivity true true = true := by decide
example : reduceOutdoorActivity true false = false := by decide
```

</details>

> 第九条　编制区域、流域的建设开发利用规划以及农业、林业、渔业、交通、水利、旅游、自然资源开发等规划和危险化学品企业、化工园区的建设规划时，应当统筹考虑气候可行性和暴雨灾害的风险性，避免、减轻暴雨灾害的影响。

[第 9 条 · 规划考量 · 查看 Lean 形式化](泰安市暴雨灾害预警与响应条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划考量。编制所列规划应统筹考虑气候可行性和暴雨灾害风险。 -/
def planningFactorsAddressed (climateFeasibility rainDisasterRisk : Bool) : Bool :=
  climateFeasibility && rainDisasterRisk

theorem planningFactorsAddressed_rule (climateFeasibility rainDisasterRisk : Bool) (h₁ : climateFeasibility = true) (h₂ : rainDisasterRisk = true) :
    planningFactorsAddressed climateFeasibility rainDisasterRisk = true := by
  simp [planningFactorsAddressed, h₁, h₂]

example : planningFactorsAddressed true true = true := by decide
example : planningFactorsAddressed true false = false := by decide
```

</details>

> 第十七条　应急响应启动后，市、县（市、区）人民政府可以根据应急响应级别、即将发生的突发事件的特点和可能造成的危害，采取下列一项或者多项应急措施：
> （一）划定、标明暴雨灾害危险区域，采取相应封闭措施、启用应急避难场所，组织人员撤离、疏散，开展自救互救；
> （二）及时发布避险意见和风险提示；
> （三）关闭或者限制使用易受暴雨灾害危害的场所；
> （四）停止户外集体活动、停课、停工、停业、停运；
> （五）组织修建抢险救灾临时工程，保障道路、通信、供电、供水、供气、供热等设施的安全和正常运行；
> （六）调集应急救援所需物资、设备，保障基本生活必需品和药品的供应；
> （七）临时征用房屋、运输工具、设施设备和场地等；
> （八）责令有关部门、单位和消防救援队伍、专业应急救援队伍、地方应急救援队伍等进入应急待命状态；
> （九）法律、法规规定的其他措施。

[第 17 条 · 政府风险提示 · 查看 Lean 形式化](泰安市暴雨灾害预警与响应条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府风险提示。应急响应启动后，市县政府可以按应急响应级别等因素及时发布风险提示。 -/
def mayIssueRiskNotice (responseStarted riskNoticeSelected : Bool) : Bool :=
  responseStarted && riskNoticeSelected

theorem mayIssueRiskNotice_rule (responseStarted riskNoticeSelected : Bool) (h₁ : responseStarted = true) (h₂ : riskNoticeSelected = true) :
    mayIssueRiskNotice responseStarted riskNoticeSelected = true := by
  simp [mayIssueRiskNotice, h₁, h₂]

example : mayIssueRiskNotice true true = true := by decide
example : mayIssueRiskNotice true false = false := by decide
```

</details>

> 第十九条　暴雨灾害应急保障物资实行分级储备、分级管理和分级负担制度，市、县（市、区）人民政府以及乡镇人民政府、街道办事处应当采取自行储备，或者依法委托企业、其他组织代为储备等形式，保障抢险救援物资、生活类救灾物资、救援队伍保障物资、生活必需品和应急处置装备的生产、供给。

[第 19 条 · 应急物资储备形式 · 查看 Lean 形式化](泰安市暴雨灾害预警与响应条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急物资储备形式。政府可以自行储备，或者依法委托企业、其他组织代为储备。 -/
def authorizedStockpilingForm (selfManaged lawfullyDelegated : Bool) : Bool :=
  selfManaged || lawfullyDelegated

theorem authorizedStockpilingForm_rule (selfManaged lawfullyDelegated : Bool) (h : selfManaged = true) :
    authorizedStockpilingForm selfManaged lawfullyDelegated = true := by
  simp [authorizedStockpilingForm, h]

example : authorizedStockpilingForm true false = true := by decide
example : authorizedStockpilingForm false false = false := by decide
```

</details>

> 第三十四条　违反本条例规定，有下列行为之一的，由市、县（市、区）人民政府或者有关部门责令改正；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任：
> （一）未按照规定采取暴雨灾害预防措施的；
> （二）不服从所在地人民政府及其有关部门发布的暴雨灾害应急处置决定、命令，或者不配合实施其依法采取的暴雨灾害应急措施的。

[第 34 条 · 责令改正 · 查看 Lean 形式化](泰安市暴雨灾害预警与响应条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正。未采取规定的预防措施或不配合依法采取的应急措施可触发责令改正。 -/
def correctionGround (preventionOmitted lawfulMeasuresNotCooperatedWith : Bool) : Bool :=
  preventionOmitted || lawfulMeasuresNotCooperatedWith

theorem correctionGround_rule (preventionOmitted lawfulMeasuresNotCooperatedWith : Bool) (h : preventionOmitted = true) :
    correctionGround preventionOmitted lawfulMeasuresNotCooperatedWith = true := by
  simp [correctionGround, h]

example : correctionGround true false = true := by decide
example : correctionGround false false = false := by decide
```

</details>

### [泰安市汶阳田保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b)

索引公布日 2025-11-26，施行日 2026-05-01。

> 第十三条　市、县（市、区）人民政府应当结合高标准农田建设，组织开展汶阳田气象、水文、病虫害监测、水利、电力以及水土保持设施、田间道路等相关配套基础设施建设，统筹落实汶阳田基础设施管护工作。
> 市、县（市、区）人民政府应当组织水利、农业农村等相关部门优化水地资源配置，加强农业节水设施建设，协同推进大中型灌区和高标准农田建设，完善农田灌溉排水体系，鼓励使用节水灌溉设施，因地制宜采用水肥一体化等技术。

[第 13 条 · 汶阳田配套基础设施组织建设与管护 · 查看 Lean 形式化](泰安市汶阳田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汶阳田配套基础设施组织建设与管护。核对市、县（市、区）政府是否结合高标准农田建设组织配套基础设施建设并统筹管护。 -/
def fulfillsInfrastructureDuties (organizedWithFarmlandConstruction coordinatedMaintenance : Bool) : Bool :=
  organizedWithFarmlandConstruction && coordinatedMaintenance

theorem constructionWithoutMaintenanceCoordination :
    fulfillsInfrastructureDuties true false = false := rfl

example : fulfillsInfrastructureDuties true true = true := rfl
example : fulfillsInfrastructureDuties false true = false := rfl
```

</details>

### [泰安市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee)

索引公布日 2018-12-04，施行日 2019-01-01。

> 第一条　为了保障公共安全和人身、财产安全，改善环境质量，减少污染，推进泰安文明城市建设，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保障公共安全和改善环境质量均为条例目的。 -/
def fireworksOrdinanceObjective (publicSafety environmentalQuality : Bool) : Bool :=
  publicSafety || environmentalQuality

theorem fireworksOrdinanceObjective_rule (publicSafety environmentalQuality : Bool) (h : publicSafety = true) :
    fireworksOrdinanceObjective publicSafety environmentalQuality = true := by
  simp [fireworksOrdinanceObjective, h]

example : fireworksOrdinanceObjective true false = true := by decide
example : fireworksOrdinanceObjective false false = false := by decide
```

</details>

> 第七条　下列区域内禁止燃放烟花爆竹：
> （一）泰安城区：桃花源路暨G3高速公路以东，博阳路以西（含博阳路与碧霞大街交叉口向北延伸线至唐家庄村、刘家庄村、饲马峪村、沙家岭村、亓家滩村、王家庄行政村），环山路以南，高新区一天门大街以北；
> （二）徂徕山国家森林公园；
> （三）泰山景区管委会划定的泰山景区禁火区；

[第 7 条 · 禁燃区域 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁燃区域。徂徕山国家森林公园和划定的泰山景区禁火区属于禁燃区域。 -/
def protectedAreaDischargeBan (forestPark scenicFireExclusionZone : Bool) : Bool :=
  forestPark || scenicFireExclusionZone

theorem protectedAreaDischargeBan_rule (forestPark scenicFireExclusionZone : Bool) (h : forestPark = true) :
    protectedAreaDischargeBan forestPark scenicFireExclusionZone = true := by
  simp [protectedAreaDischargeBan, h]

example : protectedAreaDischargeBan true false = true := by decide
example : protectedAreaDischargeBan false false = false := by decide
```

</details>

> 第八条　本条例第七条规定的区域之外的下列场所，禁止燃放烟花爆竹：
> （一）机关、事业单位办公场所；
> （二）文物保护单位；
> （三）车站、码头、飞机场等交通枢纽，高速公路、隧道、立交桥、高架桥（路）、过街天桥、地下通道及铁路线路安全保护区内；
> （四）烟花爆竹生产、经营和存储场所；
> （五）加油（气）站、液化气供应站（点）、油库、重要物资仓库等易燃易爆物品生产、经营和储存单位（场所）及输油（气）管道安全保护区；
> （六）变电站、高压线等输变电设施安全保护区；
> （七）医疗机构、幼儿园、学校、养老机构、福利院等；
> （八）风景区、山林、绿地、公园、苗圃、湿地等；
> （九）银行、停车场（库）、商场、影（剧）院、集贸市场、公共娱乐场所、公共文化设施（场所）、宗教活动场所等人员密集的公共场所；
> （十）建筑物的公共走廊、楼梯、屋顶、阳(凉)台及在建建筑物施工现场；
> （十一）市、县（市）人民政府划定并公布的其他场所。
> 前款所列场所，经营管理单位或者产权单位应当设置禁止燃放烟花爆竹的警示标识，并做好安全提示和防范工作。

[第 8 条 · 办公场所禁燃 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办公场所禁燃。第七条区域外的机关、事业单位办公场所禁止燃放。 -/
def officeDischargeBan (outsideArticleSeven publicInstitutionOffice : Bool) : Bool :=
  outsideArticleSeven && publicInstitutionOffice

theorem officeDischargeBan_rule (outsideArticleSeven publicInstitutionOffice : Bool) (h₁ : outsideArticleSeven = true) (h₂ : publicInstitutionOffice = true) :
    officeDischargeBan outsideArticleSeven publicInstitutionOffice = true := by
  simp [officeDischargeBan, h₁, h₂]

example : officeDischargeBan true true = true := by decide
example : officeDischargeBan true false = false := by decide
```

</details>

> 第九条　下列时间内，本市行政区域内任何单位和个人不得燃放烟花爆竹、举办焰火晚会以及其他大型焰火燃放活动：
> （一）重污染天气黄色以上预警期间；
> （二）中考、高考期间；
> （三）市、县（市）人民政府依法发布的其他禁燃时间。

[第 9 条 · 全市禁燃时间 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全市禁燃时间。重污染天气黄色以上预警期间和中考、高考期间执行全市禁燃。 -/
def citywideDischargeBan (qualifyingPollutionAlert entranceExamPeriod : Bool) : Bool :=
  qualifyingPollutionAlert || entranceExamPeriod

theorem citywideDischargeBan_rule (qualifyingPollutionAlert entranceExamPeriod : Bool) (h : qualifyingPollutionAlert = true) :
    citywideDischargeBan qualifyingPollutionAlert entranceExamPeriod = true := by
  simp [citywideDischargeBan, h]

example : citywideDischargeBan true false = true := by decide
example : citywideDischargeBan false false = false := by decide
```

</details>

> 第十条　除本条例第七条、第八条、第九条规定外，其他禁止燃放烟花爆竹的区域、场所和时间由市、县（市）人民政府根据实际情况确定，并向社会公布。
> 禁止燃放烟花爆竹的范围应当合理调整。

[第 10 条 · 增列禁燃范围 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增列禁燃范围。其他禁燃范围由市、县（市）人民政府确定并向社会公布。 -/
def additionalBanPublished (governmentDetermined publiclyAnnounced : Bool) : Bool :=
  governmentDetermined && publiclyAnnounced

theorem additionalBanPublished_rule (governmentDetermined publiclyAnnounced : Bool) (h₁ : governmentDetermined = true) (h₂ : publiclyAnnounced = true) :
    additionalBanPublished governmentDetermined publiclyAnnounced = true := by
  simp [additionalBanPublished, h₁, h₂]

example : additionalBanPublished true true = true := by decide
example : additionalBanPublished true false = false := by decide
```

</details>

> 第十一条　在禁止燃放烟花爆竹的区域、场所内，禁止生产、经营（储存）烟花爆竹。

[第 11 条 · 禁燃场所经营管理 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁燃场所经营管理。在禁燃区域、场所内禁止经营烟花爆竹。 -/
def fireworksBusinessProhibited (noDischargeArea fireworksBusiness : Bool) : Bool :=
  noDischargeArea && fireworksBusiness

theorem fireworksBusinessProhibited_rule (noDischargeArea fireworksBusiness : Bool) (h₁ : noDischargeArea = true) (h₂ : fireworksBusiness = true) :
    fireworksBusinessProhibited noDischargeArea fireworksBusiness = true := by
  simp [fireworksBusinessProhibited, h₁, h₂]

example : fireworksBusinessProhibited true true = true := by decide
example : fireworksBusinessProhibited true false = false := by decide
```

</details>

> 第十二条　在禁止燃放烟花爆竹的区域、场所内，从事婚丧喜庆服务的单位和个人以及酒店、宾馆等承办婚庆、典礼的单位不得提供燃放烟花爆竹的相关服务。

[第 12 条 · 庆典服务 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 庆典服务。禁燃区域、场所内婚庆承办单位不得提供燃放相关服务。 -/
def celebrationServiceProhibited (noDischargeArea weddingHostOffersDischargeService : Bool) : Bool :=
  noDischargeArea && weddingHostOffersDischargeService

theorem celebrationServiceProhibited_rule (noDischargeArea weddingHostOffersDischargeService : Bool) (h₁ : noDischargeArea = true) (h₂ : weddingHostOffersDischargeService = true) :
    celebrationServiceProhibited noDischargeArea weddingHostOffersDischargeService = true := by
  simp [celebrationServiceProhibited, h₁, h₂]

example : celebrationServiceProhibited true true = true := by decide
example : celebrationServiceProhibited true false = false := by decide
```

</details>

> 第十三条　在本条例第七条、第八条、第九条规定的禁燃区域、场所、时间之外燃放烟花爆竹的，应当确保安全，不得有下列行为：
> 1.  向人群、车辆、建筑物等抛掷；
> 2.  从建筑物屋顶、阳（凉）台、窗户等向外抛掷；
> 3.  妨碍行人、车辆安全通行；
> （四）其他危害公共安全和人身、财产安全的燃放方式。

[第 13 条 · 安全通行 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全通行。在第七至九条规定之外燃放时不得妨碍行人、车辆安全通行。 -/
def passageInterferenceProhibited (outsideArticlesSevenToNine obstructsSafePassage : Bool) : Bool :=
  outsideArticlesSevenToNine && obstructsSafePassage

theorem passageInterferenceProhibited_rule (outsideArticlesSevenToNine obstructsSafePassage : Bool) (h₁ : outsideArticlesSevenToNine = true) (h₂ : obstructsSafePassage = true) :
    passageInterferenceProhibited outsideArticlesSevenToNine obstructsSafePassage = true := by
  simp [passageInterferenceProhibited, h₁, h₂]

example : passageInterferenceProhibited true true = true := by decide
example : passageInterferenceProhibited true false = false := by decide
```

</details>

> 第十五条　鼓励和倡导开发、研制、使用无污染、噪声小的烟花爆竹替代品。
> 鼓励在禁止燃放烟花爆竹的区域、场所之外，少放或者不放烟花爆竹，鼓励开展禁止燃放烟花爆竹志愿服务活动。

[第 15 条 · 替代品倡导 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 替代品倡导。鼓励开发、研制、使用无污染、噪声小的替代品。 -/
def encouragedAlternative (pollutionFree lowNoise : Bool) : Bool :=
  pollutionFree && lowNoise

theorem encouragedAlternative_rule (pollutionFree lowNoise : Bool) (h₁ : pollutionFree = true) (h₂ : lowNoise = true) :
    encouragedAlternative pollutionFree lowNoise = true := by
  simp [encouragedAlternative, h₁, h₂]

example : encouragedAlternative true true = true := by decide
example : encouragedAlternative true false = false := by decide
```

</details>

> 第二十一条　本条例所列行政机构名称及其职能，在本市行政机构改革完成后根据实际情况相应调整。

[第 21 条 · 机构改革后调整 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构改革后调整。本市机构改革完成后，机构名称及职能按实际情况相应调整。 -/
def institutionalAdjustment (reformCompleted actualCircumstancesRequireChange : Bool) : Bool :=
  reformCompleted && actualCircumstancesRequireChange

theorem institutionalAdjustment_rule (reformCompleted actualCircumstancesRequireChange : Bool) (h₁ : reformCompleted = true) (h₂ : actualCircumstancesRequireChange = true) :
    institutionalAdjustment reformCompleted actualCircumstancesRequireChange = true := by
  simp [institutionalAdjustment, h₁, h₂]

example : institutionalAdjustment true true = true := by decide
example : institutionalAdjustment true false = false := by decide
```

</details>

> 第二十二条　泰安高新区、泰山景区、泰安旅游经济开发区(高铁新区）等各类功能区的烟花爆竹燃放及监督管理活动，参照本条例执行。

[第 22 条 · 功能区参照执行 · 查看 Lean 形式化](泰安市烟花爆竹燃放管理条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 功能区参照执行。泰安高新区和泰山景区的燃放与监督管理活动参照本条例执行。 -/
def functionalZoneReference (highTechZone mountTaiScenicArea : Bool) : Bool :=
  highTechZone || mountTaiScenicArea

theorem functionalZoneReference_rule (highTechZone mountTaiScenicArea : Bool) (h : highTechZone = true) :
    functionalZoneReference highTechZone mountTaiScenicArea = true := by
  simp [functionalZoneReference, h]

example : functionalZoneReference true false = true := by decide
example : functionalZoneReference false false = false := by decide
```

</details>

### [泰安市献血条例](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38)

索引公布日 2021-07-31，施行日 2021-10-01。

> 第一条　为了规范献血、用血工作，发扬救死扶伤的人道主义精神，保证医疗临床用血需要和安全，保障献血者和用血者身体健康，促进献血事业健康发展，根据《中华人民共和国献血法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](泰安市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规范献血工作及促进献血事业发展均为条例目的。 -/
def donationOrdinanceObjective (regulateDonation developDonationServices : Bool) : Bool :=
  regulateDonation || developDonationServices

theorem donationOrdinanceObjective_rule (regulateDonation developDonationServices : Bool) (h : regulateDonation = true) :
    donationOrdinanceObjective regulateDonation developDonationServices = true := by
  simp [donationOrdinanceObjective, h]

example : donationOrdinanceObjective true false = true := by decide
example : donationOrdinanceObjective false false = false := by decide
```

</details>

> 第二条　本市[行政区域](https://baike.so.com/doc/5407734-5645671.html)内的[献血](https://baike.so.com/doc/5377902-5614065.html)、采血、供血、用血及相关监督管理活动，适用本条例。

[第 2 条 · 地域适用 · 查看 Lean 形式化](泰安市献血条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用。本市行政区域内的献血相关监督管理活动适用条例。 -/
def donationSupervisionCovered (withinCity donationSupervision : Bool) : Bool :=
  withinCity && donationSupervision

theorem donationSupervisionCovered_rule (withinCity donationSupervision : Bool) (h₁ : withinCity = true) (h₂ : donationSupervision = true) :
    donationSupervisionCovered withinCity donationSupervision = true := by
  simp [donationSupervisionCovered, h₁, h₂]

example : donationSupervisionCovered true true = true := by decide
example : donationSupervisionCovered true false = false := by decide
```

</details>

> 第十条　市、县（市、区）人民政府应当建立医疗临床用血应急保障机制，制定应急预案，组织应急献血预备队，建立流动血库，公民可以自愿报名参加。在库存血液不足或者临床急需用血时，经本级卫生健康部门批准，启动流动血库，组织预备队人员自愿献血。
> 鼓励符合条件的国家机关、国有企业事业单位工作人员、现役军人、大中专院校教职工及在校学生和社会团体成员、社会组织从业人员加入应急献血预备队。
> 发生自然灾害、重大事故等突发事件，出现需要大量用血的紧急情况，事发地人民政府可以指定有关部门、单位组织应急献血，但采血量以突发事件的用血需求为限。

[第 10 条 · 应急预案 · 查看 Lean 形式化](泰安市献血条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急预案。市、县（市、区）人民政府应当制定医疗临床用血应急预案。 -/
def emergencyPlanDuty (cityOrCountyGovernment clinicalSupplyPreparedness : Bool) : Bool :=
  cityOrCountyGovernment && clinicalSupplyPreparedness

theorem emergencyPlanDuty_rule (cityOrCountyGovernment clinicalSupplyPreparedness : Bool) (h₁ : cityOrCountyGovernment = true) (h₂ : clinicalSupplyPreparedness = true) :
    emergencyPlanDuty cityOrCountyGovernment clinicalSupplyPreparedness = true := by
  simp [emergencyPlanDuty, h₁, h₂]

example : emergencyPlanDuty true true = true := by decide
example : emergencyPlanDuty true false = false := by decide
```

</details>

> 第十一条　市、县（市、区）人民政府应当根据本行政区域人口资源和临床用血需求状况编制献血规划，卫生健康部门应当根据献血规划制定年度献血计划并组织实施。
> 市、县（市）人民政府应当按照城乡统筹、规范便利、科学合理的原则，综合考虑人口流量、献血人次、年采供血量等因素，按照实际需要在本行政区域内规划建设固定献血屋。
> 市、县（市）卫生健康部门应当做好献血屋设置的协调工作，公安、财政、自然资源和规划、住房城乡建设、城市管理、行政审批服务等部门应当予以配合。

[第 11 条 · 年度献血计划 · 查看 Lean 形式化](泰安市献血条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度献血计划。卫生健康部门根据献血规划制定年度献血计划并组织实施。 -/
def annualDonationPlanDuty (healthDepartment basedOnDonationPlan : Bool) : Bool :=
  healthDepartment && basedOnDonationPlan

theorem annualDonationPlanDuty_rule (healthDepartment basedOnDonationPlan : Bool) (h₁ : healthDepartment = true) (h₂ : basedOnDonationPlan = true) :
    annualDonationPlanDuty healthDepartment basedOnDonationPlan = true := by
  simp [annualDonationPlanDuty, h₁, h₂]

example : annualDonationPlanDuty true true = true := by decide
example : annualDonationPlanDuty true false = false := by decide
```

</details>

> 第十四条　血站是依法设立的采集、提供医疗临床用血，不以营利为目的的公益性组织，履行下列职责：
> 1.  按照省卫生健康部门的要求，在规定范围内开展献血者的招募、血液的采集与制备、临床用血供应以及医疗用血的业务指导等工作。
> 2.  承担供血区域范围内血液储存的质量控制。
> 3.  按照规定定期向社会公布采供血量、血液库存量、临床用血费用报销政策以及对所接受捐赠财物的使用情况等信息。
> 4.  对献血者的献血信息、血液检测结果以及使用情况等进行登记，建立献血者资料库，并依法予以保密。
> 5.  法律、法规规定的其他职责。

[第 14 条 · 信息公开 · 查看 Lean 形式化](泰安市献血条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息公开。按规定定期向社会公布费用报销政策和受赠财物使用情况。 -/
def periodicDisclosureDuty (reimbursementPolicy useOfDonatedAssets : Bool) : Bool :=
  reimbursementPolicy || useOfDonatedAssets

theorem periodicDisclosureDuty_rule (reimbursementPolicy useOfDonatedAssets : Bool) (h : reimbursementPolicy = true) :
    periodicDisclosureDuty reimbursementPolicy useOfDonatedAssets = true := by
  simp [periodicDisclosureDuty, h]

example : periodicDisclosureDuty true false = true := by decide
example : periodicDisclosureDuty false false = false := by decide
```

</details>

> 第十六条　血站采集血液应当严格遵守有关操作规程和制度，规范采血，对采集的血液应当进行检测，检测不合格的，应当及时告知献血者检测情况。
> 血站不得向医疗机构提供未经检测或者检测不合格的血液。

[第 16 条 · 告知义务 · 查看 Lean 形式化](泰安市献血条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 告知义务。血站检测发现结果不合格的，应当及时告知献血者检测情况。 -/
def donorNotificationDuty (bloodStation nonqualifyingResult : Bool) : Bool :=
  bloodStation && nonqualifyingResult

theorem donorNotificationDuty_rule (bloodStation nonqualifyingResult : Bool) (h₁ : bloodStation = true) (h₂ : nonqualifyingResult = true) :
    donorNotificationDuty bloodStation nonqualifyingResult = true := by
  simp [donorNotificationDuty, h₁, h₂]

example : donorNotificationDuty true true = true := by decide
example : donorNotificationDuty true false = false := by decide
```

</details>

> 第十八条　公民医疗临床用血时，只交付用于血液的采集、储存、分离、检验等费用。具体收费标准按照国家有关规定执行。实行献血者及其符合规定的亲属医疗临床用血费用直接减免制度，按照省有关规定减免相关用血费用。

[第 18 条 · 费用减免 · 查看 Lean 形式化](泰安市献血条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用减免。献血者及其符合规定的亲属实行直接减免，减免依省有关规定。 -/
def directFeeRelief (eligibleDonorOrRelative meetsProvincialRules : Bool) : Bool :=
  eligibleDonorOrRelative && meetsProvincialRules

theorem directFeeRelief_rule (eligibleDonorOrRelative meetsProvincialRules : Bool) (h₁ : eligibleDonorOrRelative = true) (h₂ : meetsProvincialRules = true) :
    directFeeRelief eligibleDonorOrRelative meetsProvincialRules = true := by
  simp [directFeeRelief, h₁, h₂]

example : directFeeRelief true true = true := by decide
example : directFeeRelief true false = false := by decide
```

</details>

> 第二十条　公民自愿无偿献血和捐献造血干细胞的，所在单位应当给予支持，可以给予适当补贴或者补休。

[第 20 条 · 所在单位支持 · 查看 Lean 形式化](泰安市献血条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所在单位支持。公民自愿无偿献血的，所在单位应当给予支持。 -/
def employerSupportDuty (employer voluntaryUnpaidDonation : Bool) : Bool :=
  employer && voluntaryUnpaidDonation

theorem employerSupportDuty_rule (employer voluntaryUnpaidDonation : Bool) (h₁ : employer = true) (h₂ : voluntaryUnpaidDonation = true) :
    employerSupportDuty employer voluntaryUnpaidDonation = true := by
  simp [employerSupportDuty, h₁, h₂]

example : employerSupportDuty true true = true := by decide
example : employerSupportDuty true false = false := by decide
```

</details>

> 第二十一条　对下列单位和个人，市、县（市、区）人民政府和红十字会应当按照有关规定给予表彰和奖励：
> 1.  献血累计二千毫升以上的个人。
> 2.  成功捐献造血干细胞的个人。
> 3.  献血宣传、教育、动员、组织工作成绩显著的单位和个人。
> 4.  医疗临床用血新技术研究和推广成绩显著的单位和个人。
> 5.  其他对献血事业作出突出贡献的单位和个人。

[第 21 条 · 表彰奖励 · 查看 Lean 形式化](泰安市献血条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。对献血宣传、教育、动员、组织工作成绩显著的人员或单位按规定表彰奖励。 -/
def donationOutreachRecognition (donationOutreach notableAchievement : Bool) : Bool :=
  donationOutreach && notableAchievement

theorem donationOutreachRecognition_rule (donationOutreach notableAchievement : Bool) (h₁ : donationOutreach = true) (h₂ : notableAchievement = true) :
    donationOutreachRecognition donationOutreach notableAchievement = true := by
  simp [donationOutreachRecognition, h₁, h₂]

example : donationOutreachRecognition true true = true := by decide
example : donationOutreachRecognition true false = false := by decide
```

</details>

> 第二十三条　任何单位、组织或者个人不得有下列行为：
> 1.  非法采集血液。
> 2.  出售无偿献血的血液。
> 3.  非法组织他人出卖血液。
> 4.  伪造、涂改、出租、买卖、转借无偿献血证，或者利用他人的无偿献血证牟利。
> 5.  雇佣他人献血、冒名献血。
> 6.  其他违法行为。

[第 23 条 · 无偿献血证管理 · 查看 Lean 形式化](泰安市献血条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血证管理。伪造或买卖无偿献血证属于禁止行为。 -/
def certificateMisuseProhibited (forgedCertificate tradedCertificate : Bool) : Bool :=
  forgedCertificate || tradedCertificate

theorem certificateMisuseProhibited_rule (forgedCertificate tradedCertificate : Bool) (h : forgedCertificate = true) :
    certificateMisuseProhibited forgedCertificate tradedCertificate = true := by
  simp [certificateMisuseProhibited, h]

example : certificateMisuseProhibited true false = true := by decide
example : certificateMisuseProhibited false false = false := by decide
```

</details>

### [泰安市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第三条　生活垃圾分类管理工作遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。

[第 3 条 · 生活垃圾分类管理原则 · 查看 Lean 形式化](泰安市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类管理原则。核对分类管理工作是否遵循五项原则。 -/
def followsClassificationPrinciples (government publicParticipation urbanRural localFit simple : Bool) : Bool :=
  government && publicParticipation && urbanRural && localFit && simple

theorem missingPublicParticipation (government urbanRural localFit simple : Bool) :
    followsClassificationPrinciples government false urbanRural localFit simple = false := by
  cases government <;> rfl

example : followsClassificationPrinciples true true true true true = true := rfl
example : followsClassificationPrinciples true true true false true = false := rfl
```

</details>

### [泰山风景名胜区生态保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad)

索引公布日 2018-01-23，施行日 2018-05-01。

> 第五条　市住房和城乡建设、发展改革、教育、公安、民政、财政、国土资源、规划、交通运输、水利和渔业、农业、文化广电新闻出版、环境保护、民族宗教、林业、旅游、食品药品监管、工商行政管理、城市管理等有关部门按照各自职责，配合做好泰山景区生态保护工作。

[第 5 条 · 市有关部门在各自职责范围内配合泰山景区生态保护 · 查看 Lean 形式化](泰山风景名胜区生态保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市有关部门在各自职责范围内配合泰山景区生态保护。列举的市部门及其他有关部门，按各自职责配合做好景区生态保护工作。 -/
inductive MunicipalDepartment where
  | housingConstruction | developmentReform | education | publicSecurity
  | civilAffairs | finance | landResources | planning | transport
  | waterFisheries | agriculture | cultureMediaPublishing | environmentalProtection
  | ethnicReligiousAffairs | forestry | tourism | foodDrugRegulation
  | industryCommerceAdministration | urbanManagement | other (relevant : Bool)

def isRelevantDepartment : MunicipalDepartment → Bool
  | .other relevant => relevant
  | _ => true

def mustAssistTaishanEcologicalProtection
    (department : MunicipalDepartment) (withinOwnDuties : Bool) : Bool :=
  isRelevantDepartment department && withinOwnDuties

theorem listed_department_cooperates_iff_within_duties
    (department : MunicipalDepartment) (withinOwnDuties : Bool)
    (listed : isRelevantDepartment department = true) :
    mustAssistTaishanEcologicalProtection department withinOwnDuties = true ↔
      withinOwnDuties = true := by
  simp [mustAssistTaishanEcologicalProtection, listed]

example : mustAssistTaishanEcologicalProtection .forestry true = true := by decide
example : mustAssistTaishanEcologicalProtection .forestry false = false := by decide
example : mustAssistTaishanEcologicalProtection (.other false) true = false := by decide
```

</details>

> 第十四条　禁止在泰山景区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动；但是，法律、行政法规另有规定的除外。

[第 14 条 · 景区内列举活动及法定例外 · 查看 Lean 形式化](泰山风景名胜区生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内列举活动及法定例外。在景区内开展本条列举活动时，须判断法律或行政法规是否另有规定。 -/
def listedActivityProhibited
    (inScenicArea listedActivity statuteException regulationException : Bool) : Bool :=
  inScenicArea && listedActivity && !(statuteException || regulationException)

theorem administrativeRegulationException
    (inScenicArea listedActivity statuteException : Bool) :
    listedActivityProhibited inScenicArea listedActivity statuteException true = false := by
  cases inScenicArea <;> cases listedActivity <;> cases statuteException <;> decide

example : listedActivityProhibited true true false false = true := by decide
example : listedActivityProhibited true true true false = false := by decide
```

</details>

> 第二十二条　未经许可，任何单位和个人不得在泰山景区内建设取水工程或者设施，不得经营泰山水资源。但是，法律、法规另有规定的除外。

[第 22 条 · 取水工程、设施和水资源经营 · 查看 Lean 形式化](泰山风景名胜区生态保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水工程、设施和水资源经营。景区内建设取水工程或设施以及经营泰山水资源，未经许可且无法律、法规另有规定时适用本条禁止规则。 -/
def scenicWaterActivityProhibited
    (inScenicArea buildsProject buildsFacility operates licensed legalException : Bool) : Bool :=
  inScenicArea && (buildsProject || buildsFacility || operates) && !licensed && !legalException

theorem unlicensedWaterBusinessProhibited :
    scenicWaterActivityProhibited true false false true false false = true := by decide

example : scenicWaterActivityProhibited true false true false false false = true := by decide
example : scenicWaterActivityProhibited true true false false true false = false := by decide
example : scenicWaterActivityProhibited true true false false false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [泰安市供热条例](原文/泰安市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 分句条件义务](条文补录601.lean#L14) · [第 8 条 · 支持事项](条文补录1501.lean#L12) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 13 条 · 标准规范核对](条文补录1401.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L58) · [第 15 条 · 条件义务](条文补录401.lean#L28) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L62) · [第 18 条 · 义务](行为规范001.lean#L66) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 义务](行为规范001.lean#L70) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 22 条 · 并列义务](条文补录401.lean#L54) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L67) · [第 25 条 · 制定编制主体](条文补录2201.lean#L12) · [第 26 条 · 层级履行核对](条文补录4701.lean#L13) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L74) · [第 29 条 · 义务](行为规范001.lean#L78) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 31 条 · 义务](行为规范001.lean#L82) · [第 32 条 · 期限余量](数值规则.lean#L11) · [第 33 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 34 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 35 条 · 条件义务](条文补录401.lean#L93) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 37 条 · 条件义务](条文补录401.lean#L106) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 39 条 · 提前量](条文补录101.lean#L13) · [第 40 条 · 义务](行为规范001.lean#L86) · [第 41 条 · 阶段义务](条文补录501.lean#L15) · [第 42 条 · 义务](行为规范001.lean#L90) · [第 43 条 · 立即办理](条文补录1201.lean#L26) · [第 44 条 · 条件义务](条文补录401.lean#L119) · [45](泰安市供热条例.lean#L11) · [第 46 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 47 条 · 罚款区间](条文补录001.lean#L14) · [第 48 条 · 罚款区间](条文补录001.lean#L27) · [第 49 条 · 罚款区间](条文补录001.lean#L40) · [第 50 条 · 罚款区间](条文补录001.lean#L53) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 53 条 · 何时开始施行](条文补录001.lean#L66) |
| [泰安市停车管理条例](原文/泰安市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 并列原则核对](条文补录1401.lean#L39) · [第 8 条 · 分句条件义务](条文补录601.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L97) · [第 10 条 · 支持事项](条文补录1501.lean#L40) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L53) · [第 13 条 · 办理程度核对](条文补录2501.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L101) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 18 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 20 条 · 支持事项](条文补录1501.lean#L54) · [第 21 条 · 可选行为记录](条文补录9901.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 义务](行为规范001.lean#L105) · [24](泰安市停车管理条例.lean#L11) · [第 25 条 · 分项义务](条文补录301.lean#L30) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 29 条 · 禁止](行为规范001.lean#L109) · [第 30 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 31 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 32 条 · 义务](行为规范001.lean#L113) · [第 33 条 · 义务](行为规范001.lean#L117) · [第 34 条 · 责任转致核对](条文补录3301.lean#L12) · [35](泰安市停车管理条例.lean#L34) · [36](泰安市停车管理条例.lean#L48) · [第 37 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 40 条 · 何时开始施行](条文补录001.lean#L79) |
| [泰安市养犬管理条例](原文/泰安市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [3](泰安市养犬管理条例.lean#L11) · [4](泰安市养犬管理条例.lean#L26) · [5](泰安市养犬管理条例.lean#L43) · [第 6 条 · 及时办理](条文补录1201.lean#L39) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 社会公开](条文补录1201.lean#L52) · [第 9 条 · 期限余量](数值规则.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L124) · [第 11 条 · 鼓励事项](条文补录1501.lean#L68) · [12](泰安市养犬管理条例.lean#L64) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L92) · [第 15 条 · 清单义务适用](条文补录2001.lean#L13) · [第 16 条 · 日数余量](条文补录001.lean#L107) · [第 17 条 · 日数余量](条文补录001.lean#L122) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L128) · [20](泰安市养犬管理条例.lean#L81) · [第 21 条 · 分项义务](条文补录301.lean#L52) · [22](泰安市养犬管理条例.lean#L104) · [第 23 条 · 条件许可行为](条文补录901.lean#L12) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 25 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 26 条 · 立即办理](条文补录1201.lean#L65) · [第 27 条 · 立即办理](条文补录1201.lean#L78) · [第 28 条 · 普遍禁止](条文补录701.lean#L14) · [第 29 条 · 并列行为核对](条文补录2301.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L145) · [第 31 条 · 分项义务](条文补录301.lean#L76) · [第 32 条 · 主体许可行为](条文补录901.lean#L25) · [第 33 条 · 日数余量](条文补录001.lean#L136) · [第 34 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L151) · [第 36 条 · 罚款区间](条文补录001.lean#L172) · [37](泰安市养犬管理条例.lean#L124) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 40 条 · 何时开始施行](条文补录001.lean#L188) |
| [泰安市制定地方性法规条例](原文/泰安市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 11 条 · 指定经费与列支范围之本级或同级预算列入核对](条文补录23401.lean#L11) · [第 12 条 · 办理程度核对](条文补录2501.lean#L39) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L135) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 22 条 · 派员职责核对](条文补录2801.lean#L26) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 29 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 30 条 · 过半数](条文补录101.lean#L26) · [第 31 条 · 条件许可行为](条文补录901.lean#L38) · [第 32 条 · 条件义务](条文补录401.lean#L158) · [第 33 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 35 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 38 条 · 派员职责核对](条文补录2801.lean#L39) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 40 条 · 条件义务](条文补录401.lean#L171) · [第 41 条 · 阶段义务](条文补录501.lean#L41) · [第 42 条 · 听取职责核对](条文补录2801.lean#L52) · [43](泰安市制定地方性法规条例.lean#L13) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 46 条 · 过半数](条文补录101.lean#L39) · [第 47 条 · 可选决策程序](条文补录3101.lean#L68) · [第 48 条 · 可选决策程序](条文补录3101.lean#L82) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 50 条 · 义务](行为规范001.lean#L139) · [第 51 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 53 条 · 鼓励事项](条文补录1501.lean#L82) · [第 54 条 · 并列行为核对](条文补录2301.lean#L40) · [第 55 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 56 条 · 条件义务](条文补录401.lean#L184) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 58 条 · 分句条件义务](条文补录601.lean#L92) · [第 59 条 · 日数余量](条文补录001.lean#L201) · [第 60 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 61 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 62 条 · 报告报送要求](条文补录2401.lean#L11) · [第 63 条 · 何时开始施行](条文补录14203.lean#L14) |
| [泰安市大运河文化遗产保护条例](原文/泰安市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L113) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 及时办理](条文补录1201.lean#L117) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 11 条 · 指导职责核对](条文补录2801.lean#L65) · [第 12 条 · 规定要求核对](条文补录1401.lean#L65) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 条件义务](条文补录401.lean#L262) · [第 16 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [17](泰安市大运河文化遗产保护条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L227) · [第 19 条 · 义务](行为规范001.lean#L231) · [第 20 条 · 禁止行为](条文补录001.lean#L312) · [第 21 条 · 并列原则核对](条文补录1401.lean#L78) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 24 条 · 义务](行为规范001.lean#L235) · [第 25 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 义务](行为规范001.lean#L239) · [第 28 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L243) · [第 30 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L247) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 33 条 · 罚款上限](条文补录101.lean#L98) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L104) · [35](施行日期.lean#L1) |
| [泰安市文明行为促进条例](原文/泰安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L197) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 分项义务](条文补录301.lean#L213) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [12](泰安市文明行为促进条例.lean#L11) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L80) · [14](泰安市文明行为促进条例.lean#L92) · [15](泰安市文明行为促进条例.lean#L33) · [第 16 条 · 规定要求核对](条文补录1401.lean#L117) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 18 条 · 义务](行为规范001.lean#L12) · [19](泰安市文明行为促进条例.lean#L118) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 22 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [第 24 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 25 条 · 规定要求核对](条文补录1401.lean#L130) · [第 26 条 · 鼓励事项](条文补录1501.lean#L236) · [第 27 条 · 鼓励事项](条文补录1501.lean#L250) · [第 28 条 · 鼓励事项](条文补录1501.lean#L264) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 32 条 · 鼓励事项](条文补录1501.lean#L292) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 35 条 · 并列六项任务](条文补录1101.lean#L52) · [第 36 条 · 普遍禁止](条文补录701.lean#L66) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [40](泰安市文明行为促进条例.lean#L50) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 42 条 · 鼓励事项](条文补录1501.lean#L306) · [第 43 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 44 条 · 主体权利行使](条文补录901.lean#L77) · [第 45 条 · 处理依据转引核对](条文补录14202.lean#L11) · [46](泰安市文明行为促进条例.lean#L65) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 48 条 · 何时开始施行](条文补录14203.lean#L59) |
| [泰安市暴雨灾害预警与响应条例](原文/泰安市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120) | 36 | [1](泰安市暴雨灾害预警与响应条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L250) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [5](泰安市暴雨灾害预警与响应条例.lean#L26) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L233) · [7](泰安市暴雨灾害预警与响应条例.lean#L43) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L246) · [9](泰安市暴雨灾害预警与响应条例.lean#L58) · [第 10 条 · 义务](行为规范001.lean#L314) · [第 11 条 · 并列两项任务](条文补录1101.lean#L156) · [第 12 条 · 普遍禁止](条文补录701.lean#L92) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 14 条 · 事后履责分支核对](条文补录3701.lean#L124) · [第 15 条 · 普遍禁止](条文补录701.lean#L105) · [第 16 条 · 组织职责核对](条文补录2801.lean#L130) · [17](泰安市暴雨灾害预警与响应条例.lean#L73) · [第 18 条 · 并列三项任务](条文补录1101.lean#L169) · [19](泰安市暴雨灾害预警与响应条例.lean#L97) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 21 条 · 结合情形核对](条文补录2701.lean#L51) · [第 22 条 · 分句条件义务](条文补录601.lean#L248) · [第 23 条 · 立即办理](条文补录1201.lean#L182) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 26 条 · 阶段义务](条文补录501.lean#L132) · [第 27 条 · 及时办理](条文补录1201.lean#L195) · [第 28 条 · 及时办理](条文补录1201.lean#L208) · [第 29 条 · 组织职责核对](条文补录2801.lean#L156) · [第 30 条 · 阶段禁止](条文补录501.lean#L145) · [第 31 条 · 可选办理方式](条文补录3101.lean#L110) · [第 32 条 · 义务](行为规范001.lean#L318) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [34](泰安市暴雨灾害预警与响应条例.lean#L112) · [第 35 条 · 罚款上限](条文补录101.lean#L121) · [第 36 条 · 何时开始施行](条文补录001.lean#L532) |
| [泰安市汶阳田保护条例](原文/泰安市汶阳田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 7 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 8 条 · 鼓励事项](条文补录1501.lean#L348) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L336) · [第 11 条 · 及时办理](条文补录1201.lean#L234) · [第 12 条 · 并列五项任务](条文补录1101.lean#L234) · [13](泰安市汶阳田保护条例.lean#L11) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 15 条 · 义务](行为规范001.lean#L340) · [第 16 条 · 层级履行核对](条文补录4701.lean#L133) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 20 条 · 加强工作](条文补录1701.lean#L103) · [第 21 条 · 并列三项任务](条文补录1101.lean#L247) · [第 22 条 · 立即办理](条文补录1201.lean#L247) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 24 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 27 条 · 何时开始施行](条文补录001.lean#L571) |
| [泰安市烟花爆竹燃放管理条例](原文/泰安市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee) | 23 | [1](泰安市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L283) · [第 3 条 · 直接负责事项](条文补录801.lean#L131) · [第 4 条 · 条件义务](条文补录401.lean#L405) · [第 5 条 · 并列义务](条文补录401.lean#L418) · [第 6 条 · 义务](行为规范001.lean#L347) · [7](泰安市烟花爆竹燃放管理条例.lean#L26) · [8](泰安市烟花爆竹燃放管理条例.lean#L44) · [9](泰安市烟花爆竹燃放管理条例.lean#L71) · [10](泰安市烟花爆竹燃放管理条例.lean#L89) · [11](泰安市烟花爆竹燃放管理条例.lean#L105) · [12](泰安市烟花爆竹燃放管理条例.lean#L120) · [13](泰安市烟花爆竹燃放管理条例.lean#L135) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [15](泰安市烟花爆竹燃放管理条例.lean#L154) · [第 16 条 · 主体权利行使](条文补录901.lean#L103) · [第 17 条 · 罚款区间](数值规则.lean#L122) · [第 18 条 · 罚款区间](条文补录001.lean#L584) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 20 条 · 责任转致核对](条文补录3301.lean#L54) · [21](泰安市烟花爆竹燃放管理条例.lean#L170) · [22](泰安市烟花爆竹燃放管理条例.lean#L185) · [第 23 条 · 何时开始施行](条文补录001.lean#L597) |
| [泰安市献血条例](原文/泰安市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38) | 28 | [1](泰安市献血条例.lean#L11) · [2](泰安市献血条例.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 可选决策程序](条文补录3101.lean#L138) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 8 条 · 组织职责核对](条文补录2801.lean#L169) · [第 9 条 · 义务](行为规范001.lean#L354) · [10](泰安市献血条例.lean#L41) · [11](泰安市献血条例.lean#L58) · [第 12 条 · 鼓励事项](条文补录1501.lean#L362) · [第 13 条 · 鼓励事项](条文补录1501.lean#L376) · [14](泰安市献血条例.lean#L75) · [第 15 条 · 同一义务下的连续要求记录](条文补录14201.lean#L11) · [16](泰安市献血条例.lean#L95) · [第 17 条 · 分句明示条件·完整前件与禁止分支](条文补录16701.lean#L11) · [18](泰安市献血条例.lean#L111) · [第 19 条 · 条件许可行为](条文补录901.lean#L116) · [20](泰安市献血条例.lean#L126) · [21](泰安市献血条例.lean#L141) · [第 22 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [23](泰安市献血条例.lean#L161) · [第 24 条 · 并列原则核对](条文补录1401.lean#L143) · [第 25 条 · 义务与禁止](条文补录601.lean#L261) · [第 26 条 · 义务](行为规范001.lean#L358) · [第 27 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 28 条 · 何时开始施行](条文补录001.lean#L610) |
| [泰安市生活垃圾分类管理条例](原文/泰安市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L300) · [3](泰安市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 层级履行核对](条文补录4701.lean#L148) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L90) · [第 8 条 · 鼓励事项](条文补录1501.lean#L390) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 义务](行为规范001.lean#L27) · [第 12 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 14 条 · 义务](行为规范001.lean#L31) · [第 15 条 · 阶段义务](条文补录501.lean#L158) · [第 16 条 · 并列义务](条文补录401.lean#L431) · [第 17 条 · 义务](行为规范001.lean#L35) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 19 条 · 可选行为记录](条文补录9901.lean#L31) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 22 条 · 并列行为核对](条文补录2301.lean#L124) · [第 23 条 · 职责分工事项](条文补录801.lean#L161) · [第 24 条 · 条件义务](条文补录401.lean#L444) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 27 条 · 义务](行为规范001.lean#L39) · [第 28 条 · 督促职责核对](条文补录2801.lean#L182) · [第 29 条 · 分项义务](条文补录301.lean#L316) · [第 30 条 · 直接禁止行为](条文补录14804.lean#L13) · [第 31 条 · 义务](行为规范001.lean#L43) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 33 条 · 数量上限](条文补录101.lean#L135) · [第 34 条 · 分句条件义务](条文补录601.lean#L287) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 36 条 · 鼓励事项](条文补录1501.lean#L404) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 38 条 · 义务](行为规范001.lean#L47) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 41 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 42 条 · 义务](行为规范001.lean#L51) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 44 条 · 有外部责任规定时转引](条文补录10501.lean#L145) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 48 条 · 何时开始施行](条文补录14203.lean#L73) |
| [泰山风景名胜区生态保护条例](原文/泰山风景名胜区生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L311) · [5](泰山风景名胜区生态保护条例.lean#L54) · [第 6 条 · 义务](行为规范001.lean#L365) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [第 9 条 · 层级履行核对](条文补录4701.lean#L163) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L182) · [14](泰山风景名胜区生态保护条例.lean#L11) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 16 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 18 条 · 适用语境与履行义务](条文补录14205.lean#L11) · [第 19 条 · 适用语境与履行义务](条文补录14205.lean#L28) · [第 20 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 21 条 · 义务限定核对·行为方式](条文补录10001.lean#L33) · [22](泰山风景名胜区生态保护条例.lean#L28) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 24 条 · 并列三项任务](条文补录1101.lean#L260) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 26 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 31 条 · 会同办理](条文补录1201.lean#L273) · [第 32 条 · 并列行为核对](条文补录2301.lean#L138) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 35 条 · 条件义务](条文补录401.lean#L457) · [第 36 条 · 罚款区间](条文补录001.lean#L623) · [第 37 条 · 罚款区间](条文补录001.lean#L636) · [第 38 条 · 罚款区间](条文补录001.lean#L649) · [第 39 条 · 罚款上限](条文补录101.lean#L154) · [第 40 条 · 罚款区间](数值规则.lean#L135) · [第 41 条 · 追责前提及认定核对](条文补录14202.lean#L29) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 43 条 · 转引和本地补充规定](条文补录10501.lean#L164) · [第 44 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 45 条 · 何时开始施行](条文补录001.lean#L662) |
| [泰安市城市绿化条例](原文/泰安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L146) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 8 条 · 条件义务](条文补录401.lean#L197) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 11 条 · 会同办理](条文补录1201.lean#L104) · [第 12 条 · 比例下限](条文补录101.lean#L55) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 条件义务](条文补录401.lean#L223) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 办理程度核对](条文补录2501.lean#L52) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 19 条 · 比例下限](条文补录101.lean#L69) · [第 20 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 21 条 · 条件义务](条文补录401.lean#L236) · [第 22 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L150) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 25 条 · 制定编制主体](条文补录2201.lean#L25) · [第 26 条 · 义务](行为规范001.lean#L154) · [第 27 条 · 禁止](行为规范001.lean#L158) · [第 28 条 · 禁止](行为规范001.lean#L162) · [第 29 条 · 分句条件义务](条文补录601.lean#L105) · [第 30 条 · 制定编制主体](条文补录2201.lean#L38) · [第 31 条 · 条件义务](条文补录401.lean#L249) · [第 32 条 · 禁止行为](条文补录001.lean#L215) · [第 33 条 · 义务](行为规范001.lean#L166) · [第 34 条 · 义务](行为规范001.lean#L170) · [第 35 条 · 义务](行为规范001.lean#L174) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 37 条 · 罚款区间](数值规则.lean#L42) · [第 38 条 · 罚款区间](条文补录001.lean#L236) · [第 39 条 · 罚款区间](条文补录001.lean#L249) · [第 40 条 · 罚款区间](条文补录001.lean#L262) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 43 条 · 处理依据转引核对](条文补录14801.lean#L11) · [第 44 条 · 何时开始施行](条文补录14203.lean#L31) |
| [泰安市大气污染防治条例](原文/泰安市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L97) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L181) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L185) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L189) · [第 10 条 · 层级履行核对](条文补录4701.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L193) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 13 条 · 并列四项任务](条文补录1101.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L197) · [第 15 条 · 义务](行为规范001.lean#L201) · [第 16 条 · 制定文件](条文补录1601.lean#L64) · [第 17 条 · 并列行为核对](条文补录2301.lean#L54) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 20 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 21 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 23 条 · 明确事项核对](条文补录3001.lean#L12) · [第 24 条 · 清单义务适用](条文补录2001.lean#L27) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 27 条 · 加强工作](条文补录1701.lean#L25) · [第 28 条 · 并列行为核对](条文补录2301.lean#L82) · [第 29 条 · 义务](行为规范001.lean#L205) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 35 条 · 可选行为记录](条文补录14802.lean#L12) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 37 条 · 罚款区间](数值规则.lean#L55) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 39 条 · 何时开始施行](条文补录14203.lean#L45) |
| [泰安市大汶口文化遗址保护条例](原文/泰安市大汶口文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L212) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 10 条 · 可选办理方式](条文补录3101.lean#L96) · [第 11 条 · 义务](行为规范001.lean#L216) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 15 条 · 禁止行为](条文补录001.lean#L279) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L96) · [第 20 条 · 期限余量](数值规则.lean#L68) · [第 21 条 · 分句条件义务](条文补录601.lean#L131) · [第 22 条 · 义务](行为规范001.lean#L220) · [第 23 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 24 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 26 条 · 鼓励事项](条文补录1501.lean#L96) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 30 条 · 罚款上限](条文补录101.lean#L87) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 何时开始施行](条文补录001.lean#L299) |
| [泰安市居家和社区养老服务条例](原文/泰安市居家和社区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L134) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 清单义务适用](条文补录2001.lean#L41) · [第 6 条 · 清单义务适用](条文补录2001.lean#L55) · [第 7 条 · 清单义务适用](条文补录2001.lean#L69) · [第 8 条 · 清单义务适用](条文补录2001.lean#L83) · [第 9 条 · 清单义务适用](条文补录2001.lean#L97) · [第 10 条 · 清单义务适用](条文补录2001.lean#L111) · [第 11 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L275) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 15 条 · 阶段义务](条文补录501.lean#L93) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 17 条 · 层级履行核对](条文补录4701.lean#L43) · [第 18 条 · 义务](行为规范001.lean#L254) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 22 条 · 分句条件义务](条文补录601.lean#L170) · [第 23 条 · 清单义务适用](条文补录2001.lean#L125) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 并列六项任务](条文补录1101.lean#L39) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 27 条 · 支持事项](条文补录1501.lean#L110) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 29 条 · 鼓励事项](条文补录1501.lean#L138) · [第 30 条 · 义务](行为规范001.lean#L258) · [第 31 条 · 条件许可行为](条文补录901.lean#L51) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 33 条 · 层级履行核对](条文补录4701.lean#L73) · [第 34 条 · 义务](行为规范001.lean#L262) · [第 35 条 · 并列义务](条文补录401.lean#L288) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 38 条 · 统筹推进职责核对](条文补录2801.lean#L78) · [第 39 条 · 义务](行为规范001.lean#L266) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 41 条 · 义务](行为规范001.lean#L270) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 44 条 · 罚款区间](条文补录001.lean#L330) · [第 45 条 · 罚款区间](数值规则.lean#L82) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 48 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 49 条 · 何时开始施行](条文补录001.lean#L343) |
| [泰安市志愿服务促进条例](原文/泰安市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 鼓励事项](条文补录1501.lean#L152) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 8 条 · 办理程度核对](条文补录2501.lean#L91) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 10 条 · 条件义务](条文补录401.lean#L301) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 13 条 · 鼓励事项](条文补录1501.lean#L166) · [第 14 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 15 条 · 分项义务](条文补录301.lean#L160) · [第 16 条 · 分句条件义务](条文补录601.lean#L183) · [第 17 条 · 禁止行为](条文补录001.lean#L356) · [第 18 条 · 鼓励事项](条文补录1501.lean#L180) · [第 19 条 · 义务](行为规范001.lean#L277) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 22 条 · 义务](行为规范001.lean#L281) · [第 23 条 · 并列行为核对](条文补录2301.lean#L110) · [第 24 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 25 条 · 鼓励事项](条文补录1501.lean#L194) · [第 26 条 · 鼓励事项](条文补录1501.lean#L208) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 28 条 · 规定要求核对](条文补录1401.lean#L91) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 30 条 · 鼓励事项](条文补录1501.lean#L222) · [第 31 条 · 主体许可行为](条文补录901.lean#L64) · [第 32 条 · 会同办理](条文补录1201.lean#L143) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 34 条 · 何时开始施行](条文补录001.lean#L375) |
| [泰安市户外广告设施和招牌设置管理条例](原文/泰安市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L181) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 原则适用核对](条文补录3801.lean#L12) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 标准规范核对](条文补录1401.lean#L104) · [第 8 条 · 义务](行为规范001.lean#L288) · [第 9 条 · 数量下限](条文补录101.lean#L109) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 11 条 · 任一情形](条文补录001.lean#L388) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 13 条 · 条件义务](条文补录401.lean#L314) · [第 14 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 16 条 · 工作日数余量](条文补录001.lean#L410) · [第 17 条 · 分句条件义务](条文补录601.lean#L209) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 19 条 · 条件下的两项禁止](条文补录601.lean#L222) · [第 20 条 · 条件义务](条文补录401.lean#L327) · [第 21 条 · 工作日数余量](条文补录001.lean#L424) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 23 条 · 禁止行为与对象同案核对](条文补录14803.lean#L12) · [第 24 条 · 及时办理](条文补录1201.lean#L156) · [第 25 条 · 前件与履行记录](条文补录10701.lean#L67) · [第 26 条 · 义务](行为规范001.lean#L292) · [第 27 条 · 清单许可适用](条文补录2001.lean#L139) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 29 条 · 期限余量](数值规则.lean#L95) · [第 30 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 32 条 · 罚款区间](条文补录001.lean#L440) · [第 33 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 34 条 · 罚款区间](条文补录001.lean#L453) · [第 35 条 · 罚款区间](条文补录001.lean#L466) · [第 36 条 · 罚款区间](条文补录001.lean#L479) · [第 37 条 · 罚款区间](条文补录001.lean#L493) · [第 38 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 41 条 · 何时开始施行](条文补录001.lean#L506) |
| [泰安市新型工业化促进条例](原文/泰安市新型工业化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L234) · [第 3 条 · 层级履行核对](条文补录4701.lean#L88) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 阶段义务](条文补录501.lean#L119) · [第 8 条 · 层级履行核对](条文补录4701.lean#L103) · [第 9 条 · 组织活动](条文补录1701.lean#L77) · [第 10 条 · 层级履行核对](条文补录4701.lean#L118) · [第 11 条 · 义务](行为规范001.lean#L299) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 13 条 · 鼓励事项](条文补录1501.lean#L320) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 15 条 · 并列三项任务](条文补录1101.lean#L65) · [第 16 条 · 并列两项任务](条文补录1101.lean#L78) · [第 17 条 · 并列两项任务](条文补录1101.lean#L91) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L207) · [第 19 条 · 并列五项任务](条文补录1101.lean#L104) · [第 20 条 · 并列五项任务](条文补录1101.lean#L117) · [第 21 条 · 并列三项任务](条文补录1101.lean#L130) · [第 22 条 · 义务](行为规范001.lean#L303) · [第 23 条 · 并列三项任务](条文补录1101.lean#L143) · [第 24 条 · 办理程度核对](条文补录2501.lean#L117) · [第 25 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 26 条 · 并列义务](条文补录401.lean#L340) · [第 27 条 · 支持事项](条文补录1501.lean#L334) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 31 条 · 义务](行为规范001.lean#L307) · [第 32 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 34 条 · 主体许可行为](条文补录901.lean#L90) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 38 条 · 何时开始施行](条文补录001.lean#L519) |
| [泰安市水资源保护管理条例](原文/泰安市水资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L266) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 4 条 · 各级职责](条文补录701.lean#L118) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 6 条 · 条件禁止](条文补录401.lean#L353) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 10 条 · 条件义务](条文补录401.lean#L366) · [第 11 条 · 并列两项任务](条文补录1101.lean#L182) · [第 12 条 · 条件义务](条文补录401.lean#L379) · [第 13 条 · 条件义务](条文补录401.lean#L392) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 15 条 · 义务](行为规范001.lean#L325) · [第 16 条 · 义务](行为规范001.lean#L329) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 18 条 · 可选决策程序](条文补录3101.lean#L124) · [第 19 条 · 并列两项任务](条文补录1101.lean#L195) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 23 条 · 并列四项任务](条文补录1101.lean#L208) · [第 24 条 · 并列三项任务](条文补录1101.lean#L221) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 26 条 · 加强工作](条文补录1701.lean#L90) · [第 27 条 · 责任转致核对](条文补录3301.lean#L26) · [第 28 条 · 罚款区间](数值规则.lean#L109) · [第 29 条 · 罚款区间](条文补录001.lean#L545) · [第 30 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 31 条 · 何时开始施行](条文补录001.lean#L558) |
