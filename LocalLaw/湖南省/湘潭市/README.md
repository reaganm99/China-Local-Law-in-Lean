# 湘潭市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **478 条**，0 件条数待核。已开始 17 件，含 446 条规则和 15 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [湘潭市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07)

按索引 2018-04-18 公布版本，2018-06-01 施行。

> 第二十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案、法规草案修改稿及其起草、修改的说明等通过《湘潭日报》、湘潭人大网等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 28 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](湘潭市人民代表大会及其常务委员会制定地方性法规条例.lean#L13)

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

### [湘潭市实施《湖南省韶山风景名胜区条例》办法](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f)

索引公布日 2021-11-01，施行日 2021-12-01。

> 第一条　根据《湖南省韶山风景名胜区条例》的相关规定，结合韶山风景名胜区的实际，制定本办法。

[第 1 条 · 制定依据 · 查看 Lean 形式化](湘潭市实施《湖南省韶山风景名胜区条例》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。制定办法以省条例相关规定为依据，并结合景区实际。 -/
def hasStatedBases (provincialRules localConditions : Bool) : Bool :=
  provincialRules && localConditions

theorem statedBasesSuffice : hasStatedBases true true = true := by decide

example : hasStatedBases true false = false := by decide
example : hasStatedBases false true = false := by decide
```

</details>

> 第十八条　韶山风景名胜区管理机构在韶山风景名胜区实行自然资源、市场监管、生态环境、文化旅游、交通运输、农业、林业、殡葬等领域的综合行政执法，行使相对集中行政处罚权。

[第 18 条 · 综合行政执法 · 查看 Lean 形式化](湘潭市实施《湖南省韶山风景名胜区条例》办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合行政执法。管理机构在景区内对自然资源等列举领域实行综合行政执法。 -/
inductive ListedField
  | naturalResources | market | ecology | tourism | transport | agriculture | forestry | funerals

def coveredEnforcement (insideScenicArea : Bool) (field : Option ListedField) : Bool :=
  insideScenicArea && field.isSome

theorem naturalResourcesInArea : coveredEnforcement true (some .naturalResources) = true := by decide

example : coveredEnforcement false (some .tourism) = false := by decide
example : coveredEnforcement true none = false := by decide
example : coveredEnforcement true (some .forestry) = true := by decide
```

</details>

### [湘潭市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c)

索引公布日 2026-11-06，施行日 2026-12-01。

> 第十五条　重点治理下列交通不文明行为：
> （一）在禁止鸣喇叭区域、路段、时段鸣喇叭；
> （二）在城市道路上未按规定停放非机动车；
> （三）行人通过路口或者横穿道路时浏览手持电子设备；
> （四）在城市道路上使用电动滑板车、独轮车、平衡车等器械、设备。

[第 15 条 · 第三项行人通行 · 查看 Lean 形式化](湘潭市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项行人通行。行人通过路口或者横穿道路时浏览手持电子设备，属于重点治理行为。 -/
def Article15PedestrianGovernanceTarget
    (pedestrian atIntersection crossingRoad browsingHandheld : Bool) : Bool :=
  pedestrian && (atIntersection || crossingRoad) && browsingHandheld

theorem roadCrossingBrowsingIsGovernanceTarget (atIntersection : Bool) :
    Article15PedestrianGovernanceTarget true atIntersection true true = true := by
  simp [Article15PedestrianGovernanceTarget]

example : Article15PedestrianGovernanceTarget true true false true = true := by decide
example : Article15PedestrianGovernanceTarget true false false true = false := by decide
example : Article15PedestrianGovernanceTarget true false true false = false := by decide
```

</details>

> 第十六条　重点治理下列城市公共秩序不文明行为：
> （一）在街道、广场、公园等公共场所娱乐、健身时使用音响设备产生噪声，干扰他人正常生产生活；
> （二）违反县级以上人民政府的禁令燃放烟花爆竹；
> （三）在公园垂钓、捕捞；
> （四）在公交车内饮食、乱扔垃圾，携带除导盲犬之外的犬只乘坐公交车、地铁、城际轨道以及未经驾驶员同意的出租车、网约车。

[第 16 条 · 第四项携犬乘车 · 查看 Lean 形式化](湘潭市文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项携犬乘车。导盲犬适用例外。其他犬只乘坐公交、地铁或城际轨道属于重点治理行为，乘出租车或网约车则以未经驾驶员同意为条件。 -/
inductive Article16PassengerMode where
  | bus | metro | intercityRail | taxi | rideHail | other

def Article16DogTravelGovernanceTarget (mode : Article16PassengerMode)
    (carryingDog isGuideDog driverConsents : Bool) : Bool :=
  carryingDog && !isGuideDog &&
    (match mode with
     | .bus | .metro | .intercityRail => true
     | .taxi | .rideHail => !driverConsents
     | .other => false)

theorem guideDogInTaxiIsExempt :
    Article16DogTravelGovernanceTarget .taxi true true false = false := by decide

example : Article16DogTravelGovernanceTarget .rideHail true false false = true := by decide
example : Article16DogTravelGovernanceTarget .rideHail true false true = false := by decide
example : Article16DogTravelGovernanceTarget .metro true false true = true := by decide
example : Article16DogTravelGovernanceTarget .bus false false false = false := by decide
```

</details>

### [湘潭市村庄规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651)

索引公布日 2020-12-12，施行日 2021-01-01。

> 第二条　本市行政区域内国土空间规划城镇开发边界以外的村庄规划和建设管理活动适用于本条例。

[第 2 条 · 地域和事项范围 · 查看 Lean 形式化](湘潭市村庄规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和事项范围。本市城镇开发边界以外的村庄规划和建设管理活动适用条例。 -/
inductive Activity
  | villagePlanning | villageConstructionManagement | other

def coveredVillageActivity (inCity outsideBoundary : Bool) (activity : Activity) : Bool :=
  inCity && outsideBoundary &&
    (match activity with
     | .villagePlanning | .villageConstructionManagement => true
     | .other => false)

theorem outsideBoundaryVillagePlanningCovered :
    coveredVillageActivity true true .villagePlanning = true := by decide

example : coveredVillageActivity true false .villagePlanning = false := by decide
example : coveredVillageActivity true true .other = false := by decide
```

</details>

> 第三十一条　违反本条例规定，有下列情形之一的，对主要责任人和直接责任人给予处分；构成犯罪的，依法追究刑事责任：
> (一)未依法组织编制村庄规划的，或者未按法定程序编制、审批、修改村庄规划，影响乡村建设审批的；
> (二)未依法办理农用地转用审批，及时调整土地承包经营权，导致村庄规划难以实施，影响乡村建设审批的；
> (三)对符合法定条件的申请人未在法定期限内核发乡村建设规划许可证的；
> (四)未履行村庄规划实施监督职责，造成违规建设的；
> (五)其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 31 条 · 逾期未核发规划许可证的处分事由 · 查看 Lean 形式化](湘潭市村庄规划建设管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未核发规划许可证的处分事由。对符合法定条件的申请人未在法定期限内核发乡村建设规划许可证，属于对主要和直接责任人给予处分的事由。 -/
def permitDelayGround (eligible issuedByDeadline : Bool) : Bool :=
  eligible && !issuedByDeadline

theorem eligibleApplicantMissedDeadline : permitDelayGround true false = true := by decide

example : permitDelayGround true true = false := by decide
example : permitDelayGround false false = false := by decide
```

</details>

### [湘潭市烟花爆竹管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75)

索引公布日 2026-08-28，施行日 2026-09-01。

> 第一条　市、县（市、区）人民政府统一领导本行政区域内的烟花爆竹管理工作，建立健全协调、考核、经费保障机制，及时解决烟花爆竹管理中的重大事项。
> 乡镇人民政府、街道办事处应当履行下列烟花爆竹管理职责：
> （一）将烟花爆竹管理纳入基层社会治理网格化工作；
> （二）组织开展烟花爆竹安全和生态环境保护宣传教育工作；
> （三）组织对辖区内烟花爆竹生产、经营、储存、运输、燃放等行为开展日常巡查；
> （四）建立线索报告和快速响应机制，对群众举报或巡查发现的烟花爆竹违法行为，应当及时向负有监督管理职责的部门报告，并在二十四小时内移交经初步核查的线索。

[第 1 条 · 基层线索移交时限 · 查看 Lean 形式化](湘潭市烟花爆竹管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层线索移交时限。乡镇政府、街道办事处对举报或巡查发现的违法行为，须在二十四小时内移交经初步核查的线索。 -/
def timelyVerifiedTransfer (verified : Bool) (hoursElapsed : Nat) : Bool :=
  verified && decide (hoursElapsed ≤ 24)

theorem transferAtDeadline : timelyVerifiedTransfer true 24 = true := by decide

example : timelyVerifiedTransfer true 25 = false := by decide
example : timelyVerifiedTransfer false 12 = false := by decide
example : timelyVerifiedTransfer true 12 = true := by decide
```

</details>

> 第二条　市、县（市、区）人民政府工作部门除履行法律法规规定的职责外，还按照下列规定，对烟花爆竹实行全链条管理：
> （一）应急管理部门负责烟花爆竹的生产、经营、储存等环节的安全生产监督管理；
> （二）公安部门负责烟花爆竹的公共安全管理工作，包括道路运输许可、大型焰火燃放的许可、组织销毁等工作；
> （三）交通运输主管部门负责烟花爆竹承运道路运输企业、载货汽车及驾驶员、装卸管理人员、押运人员的资质管理；
> （四）市场监督管理部门负责烟花爆竹产品质量的监督管理；
> （五）生态环境主管部门负责烟花爆竹燃放对环境影响的监测评估，并根据监测评估结果，提请本级人民政府划定和调整禁限燃区域；
> （六）城市管理部门负责依法查处烟花爆竹燃放后影响市容和环境卫生的行为，并对流动摊贩非法销售烟花爆竹的行为进行劝导、处置或者线索移交；
> （七）其他相关部门依照法律法规和本级人民政府确定的职责负责有关烟花爆竹管理工作。

[第 2 条 · 市场监督管理职责 · 查看 Lean 形式化](湘潭市烟花爆竹管理若干规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监督管理职责。市场监督管理部门负责烟花爆竹产品质量监督管理。 -/
inductive Department
  | market | ecology | transport
  deriving DecidableEq

inductive Function
  | quality | environmentalAssessment
  deriving DecidableEq

def assignedByQualityClause (department : Department) (duty : Function) : Bool :=
  decide (department = .market ∧ duty = .quality)

theorem marketOverseesQuality : assignedByQualityClause .market .quality = true := by decide

example : assignedByQualityClause .ecology .quality = false := by decide
example : assignedByQualityClause .market .environmentalAssessment = false := by decide
```

</details>

> 第三条　村（居）民委员会、物业服务企业应当协助乡镇人民政府、街道办事处及相关部门做好下列工作：
> （一）开展烟花爆竹的安全、生态环境知识宣传；
> （二）对所在区域生产、经营、储存烟花爆竹等行为进行日常巡查；
> （三）对巡查发现或者群众反映的烟花爆竹违法行为，应当及时劝阻；对劝阻无效或者无法劝阻的，立即向所在地乡镇人民政府、街道办事处或者负有监督管理职责的部门报告。
> 鼓励村（居）民委员会通过村规民约、居民公约等方式引导村（居）民做好烟花爆竹安全管理相关工作。

[第 3 条 · 劝阻无效或无法劝阻时的报告 · 查看 Lean 形式化](湘潭市烟花爆竹管理若干规定.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻无效或无法劝阻时的报告。对发现或群众反映的违法行为，劝阻无效或者无法劝阻时应立即报告。 -/
def requiresImmediateReport (knownViolation failedDissuasion impossibleDissuasion : Bool) : Bool :=
  knownViolation && (failedDissuasion || impossibleDissuasion)

theorem unableToDissuadeRequiresReport :
    requiresImmediateReport true false true = true := by decide

example : requiresImmediateReport true true false = true := by decide
example : requiresImmediateReport true false false = false := by decide
```

</details>

> 第四条　鼓励和支持高校、科研院所研发绿色环保型烟花爆竹新产品。
> 倡导市民在传统节日、婚丧嫁娶、开业庆典等活动使用电子鞭炮、礼花筒等环保绿色产品。

[第 4 条 · 市民使用绿色替代品的倡导 · 查看 Lean 形式化](湘潭市烟花爆竹管理若干规定.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市民使用绿色替代品的倡导。在传统节日等活动中倡导市民使用电子鞭炮等绿色产品。 -/
inductive Occasion
  | traditionalFestival | weddingOrFuneral | openingCeremony | other

def greenAlternativeEncouragedAtListedOccasion (occasion : Occasion) (greenProduct : Bool) : Bool :=
  match occasion with
  | .traditionalFestival | .weddingOrFuneral | .openingCeremony => greenProduct
  | .other => false

theorem holidayAlternativeEncouraged :
    greenAlternativeEncouragedAtListedOccasion .traditionalFestival true = true := by decide

example : greenAlternativeEncouragedAtListedOccasion .openingCeremony true = true := by decide
example : greenAlternativeEncouragedAtListedOccasion .traditionalFestival false = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府应当建立跨区域烟花爆竹联合监管机制，协同开展以下工作：
> （一）明确跨区域监管的牵头单位、协作义务与信息通报标准；
> （二）共享非法生产、经营、运输、储存烟花爆竹的线索与证据信息；
> （三）查处跨行政区域的烟花爆竹非法行为；
> （四）针对突出问题，必要时联合组织专项整治行动。
> 市、县（市、区）应急管理部门应当协同公安、交通运输、市场监管、城市管理、消防救援等部门和机构建立联合执法机制，开展常态化执法检查，依法查处非法生产、经营、运输、储存、燃放烟花爆竹行为。
> 乡镇人民政府、街道办事处依法接受应急管理等部门的委托，对烟花爆竹违法行为实施行政处罚。

[第 5 条 · 基层受托处罚 · 查看 Lean 形式化](湘潭市烟花爆竹管理若干规定.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层受托处罚。乡镇政府、街道办事处依法接受委托实施行政处罚。 -/
inductive LocalBody
  | townshipGovernment | subdistrictOffice | residentsCommittee

def eligibleUnderDelegationClause (body : LocalBody) (lawfulDelegation : Bool) : Bool :=
  match body with
  | .townshipGovernment | .subdistrictOffice => lawfulDelegation
  | .residentsCommittee => false

theorem entrustedOfficeEligible : eligibleUnderDelegationClause .subdistrictOffice true = true := by decide

example : eligibleUnderDelegationClause .townshipGovernment false = false := by decide
example : eligibleUnderDelegationClause .residentsCommittee true = false := by decide
```

</details>

> 第十二条　市、县（市）人民政府划定的禁燃区，全年禁止燃放烟花爆竹，但经市、县（市）人民政府批准的大型焰火燃放活动除外。
> 禁燃区外的区域，县（市、区）人民政府可以根据公共安全、环境保护需要和群众需求，划定限燃区，明确限燃时段和要求，并提前向社会公布。
> 市、县（市、区）人民政府可以根据重污染天气预警等级，在本行政区域内采取禁止燃放烟花爆竹的临时性管理措施，并及时向社会公布。

[第 12 条 · 限燃区提前公布 · 查看 Lean 形式化](湘潭市烟花爆竹管理若干规定.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限燃区提前公布。禁燃区外划定的限燃区须明确限燃时段和要求，并提前向社会公布。 -/
def satisfiesRestrictionNotice (periodSpecified requirementsSpecified announcedInAdvance : Bool) : Bool :=
  periodSpecified && requirementsSpecified && announcedInAdvance

theorem requirementsCannotBeOmitted :
    satisfiesRestrictionNotice true false true = false := by decide

example : satisfiesRestrictionNotice true true true = true := by decide
example : satisfiesRestrictionNotice true true false = false := by decide
```

</details>

> 第十三条　燃放烟花爆竹的单位和个人，应当从具有烟花爆竹经营（零售）许可证的经营者购买合格产品，并遵守安全燃放规定：
> （一）不得在建筑物内部、公共楼道、阳台、窗台等区域燃放或者向外抛掷；
> （二）不得向行人、动物、车辆、建筑物、构筑物、在建工地、树木、河道、公共绿地、窨井盖、地下管网、易燃易爆物品等投射、抛掷；
> （三）不得妨碍行人、车辆正常、安全通行；
> （四）不得在电力设施保护范围或者保护区内燃放；
> （五）不得采用其他危害公共安全以及人身、财产安全的方式。

[第 13 条 · 采购的许可和质量要求 · 查看 Lean 形式化](湘潭市烟花爆竹管理若干规定.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采购的许可和质量要求。购买者应从持零售许可证的经营者购买合格产品。 -/
def meetsPurchaseRequirements (licensedRetailer qualifiedProduct : Bool) : Bool :=
  licensedRetailer && qualifiedProduct

theorem unlicensedSellerFails : meetsPurchaseRequirements false true = false := by decide

example : meetsPurchaseRequirements true true = true := by decide
example : meetsPurchaseRequirements true false = false := by decide
```

</details>

> 第十七条　本规定自2026年9月1日起施行。

[第 17 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [湘潭市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72)

索引公布日 2024-02-04，施行日 2024-03-01。

> 第一条　本条例适用于本市行政区域内电梯安全管理活动。
> 本条例所称电梯，指国务院批准的《特种设备目录》内的乘客电梯、自动扶梯。非公共场所安装且仅供单一家庭自用的电梯除外。

[第 1 条 · 适用范围及家庭自用例外 · 查看 Lean 形式化](湘潭市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围及家庭自用例外。本市的目录内乘客电梯和自动扶梯纳入安全管理，非公共场所安装且仅供单一家庭自用的除外。 -/
def withinElevatorScope (inCity coveredEquipment nonPublic singleFamilyOnly : Bool) : Bool :=
  inCity && coveredEquipment && !(nonPublic && singleFamilyOnly)

theorem privateSingleFamilyExcluded : withinElevatorScope true true true true = false := by decide

example : withinElevatorScope true true true false = true := by decide
example : withinElevatorScope false true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [湘潭市人民代表大会及其常务委员会制定地方性法规条例](原文/湘潭市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 14 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 21 条 · 前一环节结束后的事项时序](条文补录14806.lean#L12) · [第 22 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L26) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L12) · [28](湘潭市人民代表大会及其常务委员会制定地方性法规条例.lean#L13) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 31 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 32 条 · 过半数](条文补录101.lean#L26) · [第 33 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 35 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 36 条 · 过半数](条文补录101.lean#L41) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 38 条 · 办理程度核对](条文补录2501.lean#L13) · [第 39 条 · 主体许可行为](条文补录901.lean#L12) · [第 40 条 · 完整前件与应办分支](条文补录14803.lean#L11) · [第 41 条 · 同句分段核对义务与可选行为](条文补录14805.lean#L12) · [第 42 条 · 并列行为核对](条文补录2301.lean#L12) · [第 43 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 44 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 45 条 · 日数余量](条文补录001.lean#L45) · [第 46 条 · 阶段义务](条文补录501.lean#L28) · [第 47 条 · 明示承办与办理环节](条文补录14802.lean#L10) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 49 条 · 阶段义务](条文补录501.lean#L41) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 51 条 · 指定事件之后的办理记录](条文补录14202.lean#L10) |
| [湘潭市实施《湖南省韶山风景名胜区条例》办法](原文/湘潭市实施《湖南省韶山风景名胜区条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f) | 23 | [1](湘潭市实施《湖南省韶山风景名胜区条例》办法.lean#L11) · [第 2 条 · 直接负责事项](条文补录801.lean#L56) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L117) · [第 5 条 · 普遍义务](条文补录701.lean#L40) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 8 条 · 清单义务适用](条文补录2001.lean#L13) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 13 条 · 义务](行为规范001.lean#L121) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 15 条 · 制度建立和完善分项核对](条文补录7201.lean#L41) · [第 16 条 · 并列四项任务](条文补录1101.lean#L39) · [第 17 条 · 禁止行为](条文补录001.lean#L255) · [18](湘潭市实施《湖南省韶山风景名胜区条例》办法.lean#L24) · [第 19 条 · 罚款区间](数值规则.lean#L56) · [第 20 条 · 罚款区间](条文补录001.lean#L278) · [第 21 条 · 任一情形](条文补录001.lean#L300) · [第 22 条 · 责令事项核对](条文补录2601.lean#L12) · [第 23 条 · 施行日](条文补录001.lean#L318) |
| [湘潭市文明行为促进条例](原文/湘潭市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L103) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 村居委员会职责](条文补录701.lean#L66) · [第 5 条 · 并列三项任务](条文补录1101.lean#L91) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 条件义务](条文补录401.lean#L132) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 11 条 · 鼓励事项](条文补录1501.lean#L110) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 鼓励事项](条文补录1501.lean#L124) · [15](湘潭市文明行为促进条例.lean#L11) · [16](湘潭市文明行为促进条例.lean#L32) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 19 条 · 选项中的两项关联记录](条文补录11901.lean#L12) · [第 20 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L31) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 24 条 · 并列四项任务](条文补录1101.lean#L104) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 27 条 · 义务](行为规范001.lean#L51) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 29 条 · 阶段义务](条文补录501.lean#L67) · [第 30 条 · 条件义务](条文补录401.lean#L145) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 32 条 · 完整前件与可选分支](条文补录14803.lean#L28) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 34 条 · 鼓励事项](条文补录1501.lean#L138) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 36 条 · 制定编制主体](条文补录2201.lean#L38) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 38 条 · 施行日](条文补录14401.lean#L28) |
| [湘潭市村庄规划建设管理条例](原文/湘潭市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](湘潭市村庄规划建设管理条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 清单职责适用](条文补录2001.lean#L27) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 10 条 · 义务](行为规范001.lean#L147) · [第 11 条 · 数量下限](条文补录101.lean#L201) · [第 12 条 · 期限余量](数值规则.lean#L87) · [第 13 条 · 条件义务](条文补录401.lean#L158) · [第 14 条 · 义务](行为规范001.lean#L151) · [第 15 条 · 规划方案核对](条文补录1401.lean#L52) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L155) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 19 条 · 工作日数余量](条文补录001.lean#L422) · [第 20 条 · 工作日数余量](条文补录001.lean#L436) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 23 条 · 禁止行为](条文补录001.lean#L452) · [第 24 条 · 义务](行为规范001.lean#L159) · [第 25 条 · 规划方案核对](条文补录1401.lean#L65) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 27 条 · 任一情形](条文补录001.lean#L468) · [第 28 条 · 任一情形](条文补录001.lean#L487) · [第 29 条 · 数量下限](条文补录101.lean#L214) · [第 30 条 · 数量上限](条文补录101.lean#L231) · [31](湘潭市村庄规划建设管理条例.lean#L31) · [第 32 条 · 责令事项核对](条文补录2601.lean#L26) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 34 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 35 条 · 施行日](条文补录001.lean#L507) |
| [湘潭市烟花爆竹管理若干规定](原文/湘潭市烟花爆竹管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75) | 17 | [1](湘潭市烟花爆竹管理若干规定.lean#L11) · [2](湘潭市烟花爆竹管理若干规定.lean#L30) · [3](湘潭市烟花爆竹管理若干规定.lean#L58) · [4](湘潭市烟花爆竹管理若干规定.lean#L76) · [5](湘潭市烟花爆竹管理若干规定.lean#L96) · [第 6 条 · 条件义务](条文补录401.lean#L171) · [第 7 条 · 义务](行为规范001.lean#L166) · [第 8 条 · 普遍禁止](条文补录701.lean#L92) · [第 9 条 · 罚款区间](条文补录001.lean#L520) · [第 10 条 · 如实提供](条文补录1201.lean#L91) · [第 11 条 · 义务](行为规范001.lean#L170) · [12](湘潭市烟花爆竹管理若干规定.lean#L120) · [13](湘潭市烟花爆竹管理若干规定.lean#L136) · [第 14 条 · 并列两项任务](条文补录1101.lean#L117) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 16 条 · 法律法规转致](条文补录1001.lean#L65) · [17](施行日期.lean#L1) |
| [湘潭市电梯安全管理条例](原文/湘潭市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72) | 19 | [1](湘潭市电梯安全管理条例.lean#L11) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 3 条 · 义务](行为规范001.lean#L177) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 5 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L181) · [第 7 条 · 罚款区间](条文补录001.lean#L577) · [第 8 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 9 条 · 罚款区间](条文补录001.lean#L595) · [第 10 条 · 分项禁止](条文补录301.lean#L140) · [第 11 条 · 期限余量](数值规则.lean#L115) · [第 12 条 · 罚款区间](条文补录001.lean#L620) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 14 条 · 罚款区间](条文补录001.lean#L639) · [第 15 条 · 逐年办理](条文补录1201.lean#L156) · [第 16 条 · 罚款区间](条文补录001.lean#L658) · [第 17 条 · 并列三项任务](条文补录1101.lean#L130) · [第 18 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 19 条 · 施行日](条文补录001.lean#L674) |
| [湘潭市中小学校园餐管理若干规定](原文/湘潭市中小学校园餐管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63) | 14 | [第 1 条 · 地域和事项](条文补录301.lean#L34) · [第 2 条 · 直接负责事项](条文补录801.lean#L11) · [第 3 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 4 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 公示公开要求](条文补录2401.lean#L11) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 分句条件义务](条文补录601.lean#L14) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L58) · [第 12 条 · 任一情形](条文补录001.lean#L14) · [第 13 条 · 法律法规转致](条文补录1001.lean#L13) · [第 14 条 · 施行日](条文补录001.lean#L32) |
| [湘潭市住宅小区电动车充电和停放安全管理若干规定](原文/湘潭市住宅小区电动车充电和停放安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019324d605ee3b8c) | 8 | [第 1 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 2 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 前件合读与行使权利](条文补录15301.lean#L11) · [第 7 条 · 法律法规转致](条文补录1001.lean#L26) |
| [湘潭市促进科技成果转化若干规定](原文/湘潭市促进科技成果转化若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc) | 9 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 鼓励事项](条文补录1501.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L65) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 比例下限](条文补录101.lean#L56) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 施行日](条文补录001.lean#L59) |
| [湘潭市历史建筑和历史文化街区保护条例](原文/湘潭市历史建筑和历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 会同办理](条文补录1201.lean#L13) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 公示公开要求](条文补录2401.lean#L24) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 并列三项任务](条文补录1101.lean#L26) · [第 12 条 · 按项核对择一事由](条文补录9301.lean#L29) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 14 条 · 条件义务](条文补录401.lean#L54) · [第 15 条 · 期限余量](数值规则.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L67) · [第 17 条 · 主体许可行为](条文补录901.lean#L25) · [第 18 条 · 数量上限](条文补录101.lean#L70) · [第 19 条 · 制定编制主体](条文补录2201.lean#L25) · [第 20 条 · 主体许可行为](条文补录901.lean#L38) · [第 21 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 22 条 · 分句条件义务](条文补录601.lean#L27) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 25 条 · 普遍禁止](条文补录701.lean#L27) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 28 条 · 条件义务](条文补录401.lean#L80) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 30 条 · 会同办理](条文补录1201.lean#L26) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 33 条 · 禁止](行为规范001.lean#L72) · [第 34 条 · 条件义务](条文补录401.lean#L93) · [第 35 条 · 按项核对列明范围](条文补录9301.lean#L63) · [第 36 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 37 条 · 社会公开](条文补录1201.lean#L39) · [第 38 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L72) · [第 41 条 · 罚款区间](条文补录001.lean#L88) · [第 42 条 · 法律法规转致](条文补录1001.lean#L39) · [第 43 条 · 施行日](条文补录14201.lean#L14) |
| [湘潭市城市绿化条例](原文/湘潭市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L79) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 办理程度核对](条文补录2501.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L83) · [第 11 条 · 按项核对择一事由](条文补录9301.lean#L80) · [第 12 条 · 义务](行为规范001.lean#L87) · [第 13 条 · 比例下限](条文补录101.lean#L83) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 15 条 · 明确事项核对](条文补录3001.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L91) · [第 17 条 · 数量下限](条文补录101.lean#L98) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 19 条 · 规定要求核对](条文补录1401.lean#L26) · [第 20 条 · 比例下限](条文补录101.lean#L112) · [第 21 条 · 符合要求核对](条文补录3801.lean#L12) · [第 22 条 · 比例下限](条文补录101.lean#L127) · [第 23 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 24 条 · 按项核对明列职责](条文补录9301.lean#L97) · [第 25 条 · 条件义务](条文补录401.lean#L106) · [第 26 条 · 数量上限](条文补录101.lean#L141) · [第 27 条 · 数量下限](条文补录101.lean#L154) · [第 28 条 · 数量下限](条文补录101.lean#L166) · [第 29 条 · 禁止](行为规范001.lean#L95) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 31 条 · 逐年办理](条文补录1201.lean#L65) · [第 32 条 · 按项核对明列禁止](条文补录9301.lean#L114) · [第 33 条 · 加强工作](条文补录1701.lean#L12) · [第 34 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 35 条 · 阶段义务](条文补录501.lean#L54) · [第 36 条 · 义务](行为规范001.lean#L99) · [第 37 条 · 会同分工核对](条文补录4401.lean#L12) · [第 38 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 42 条 · 罚款区间](数值规则.lean#L27) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 44 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 45 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 46 条 · 施行日](条文补录14201.lean#L28) |
| [湘潭市大气污染防治若干规定](原文/湘潭市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5) | 16 | [第 1 条 · 义务](行为规范001.lean#L106) · [第 2 条 · 日数余量](条文补录001.lean#L101) · [第 3 条 · 义务](行为规范001.lean#L110) · [第 4 条 · 期限余量](数值规则.lean#L42) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 6 条 · 会同办理](条文补录1201.lean#L78) · [第 7 条 · 罚款区间](条文补录001.lean#L115) · [第 8 条 · 罚款区间](条文补录001.lean#L131) · [第 9 条 · 罚款区间](条文补录001.lean#L146) · [第 10 条 · 罚款区间](条文补录001.lean#L161) · [第 11 条 · 罚款区间](条文补录001.lean#L181) · [第 12 条 · 罚款区间](条文补录001.lean#L195) · [第 13 条 · 罚款区间](条文补录001.lean#L209) · [第 14 条 · 工作日数余量](条文补录001.lean#L226) · [第 15 条 · 责任转致核对](条文补录3301.lean#L26) · [第 16 条 · 施行日](条文补录001.lean#L242) |
| [湘潭市居家养老服务若干规定](原文/湘潭市居家养老服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7) | 20 | [第 1 条 · 地域和事项](条文补录301.lean#L70) · [第 2 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 3 条 · 义务](行为规范001.lean#L128) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 12 条 · 义务](行为规范001.lean#L132) · [第 13 条 · 鼓励事项](条文补录1501.lean#L54) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 15 条 · 义务](行为规范001.lean#L136) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 19 条 · 义务](行为规范001.lean#L140) · [第 20 条 · 施行日](条文补录001.lean#L331) |
| [湘潭市平安建设条例](原文/湘潭市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L87) · [第 4 条 · 机构身份与应办事项记录](条文补录14804.lean#L10) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 并列两项任务](条文补录1101.lean#L52) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 11 条 · 分句条件义务](条文补录601.lean#L66) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 加强工作](条文补录1701.lean#L38) · [第 18 条 · 义务](行为规范001.lean#L20) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 20 条 · 加强工作](条文补录1701.lean#L51) · [第 21 条 · 条件禁止](条文补录401.lean#L119) · [第 23 条 · 并列两项任务](条文补录1101.lean#L65) · [第 24 条 · 并列两项任务](条文补录1101.lean#L78) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L24) · [第 27 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 28 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L28) · [第 31 条 · 加强工作](条文补录1701.lean#L64) · [第 32 条 · 义务](行为规范001.lean#L32) · [第 33 条 · 义务](行为规范001.lean#L36) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 36 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 41 条 · 义务](行为规范001.lean#L40) · [第 42 条 · 义务](行为规范001.lean#L44) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 47 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 50 条 · 施行日](条文补录14401.lean#L14) |
| [湘潭市机动车停车管理若干规定](原文/湘潭市机动车停车管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad) | 15 | [第 1 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 5 条 · 罚款区间](条文补录001.lean#L344) · [第 6 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 7 条 · 工作日数余量](条文补录001.lean#L360) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 罚款区间](条文补录001.lean#L373) · [第 10 条 · 数量上限](条文补录101.lean#L182) · [第 11 条 · 罚款区间](数值规则.lean#L69) · [第 12 条 · 列举情形之一](条文补录301.lean#L120) · [第 13 条 · 罚款区间](条文补录001.lean#L394) · [第 14 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 15 条 · 施行日](条文补录001.lean#L409) |
| [湘潭市爱国卫生条例](原文/湘潭市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录15001.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 4 条 · 清单义务适用](条文补录2001.lean#L41) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 清单义务适用](条文补录2001.lean#L55) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 13 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 14 条 · 鼓励事项](条文补录1501.lean#L166) · [第 15 条 · 周期办理](条文补录1201.lean#L117) · [第 16 条 · 明示途径核对](条文补录2701.lean#L25) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 18 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 19 条 · 清单义务适用](条文补录2001.lean#L69) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 21 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 22 条 · 直接负责事项](条文补录801.lean#L116) · [第 23 条 · 规定要求核对](条文补录1401.lean#L78) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 25 条 · 组织活动](条文补录1701.lean#L77) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 29 条 · 周期办理](条文补录1201.lean#L130) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 32 条 · 阶段义务](条文补录501.lean#L80) · [第 33 条 · 及时办理](条文补录1201.lean#L143) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 35 条 · 主体权利行使](条文补录901.lean#L51) · [第 36 条 · 罚款区间](条文补录001.lean#L536) · [第 37 条 · 罚款区间](数值规则.lean#L101) · [第 38 条 · 罚款区间](条文补录001.lean#L550) · [第 39 条 · 施行日](条文补录001.lean#L564) |
| [湘潭市韶山灌区工程管护条例](原文/湘潭市韶山灌区工程管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 清单职责适用](条文补录2001.lean#L83) · [第 6 条 · 清单职责适用](条文补录2001.lean#L97) · [第 7 条 · 公示公开要求](条文补录2401.lean#L37) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 9 条 · 并列两项任务](条文补录1101.lean#L143) · [第 10 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 及时办理](条文补录1201.lean#L169) · [第 13 条 · 征求职责核对](条文补录2801.lean#L65) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 15 条 · 组织职责核对](条文补录2801.lean#L78) · [第 16 条 · 办理管理主体](条文补录2201.lean#L51) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 21 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 22 条 · 并列行为核对](条文补录2301.lean#L26) · [第 23 条 · 禁止行为](条文补录001.lean#L687) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 27 条 · 编制文件](条文补录1601.lean#L246) · [第 28 条 · 并列行为核对](条文补录2301.lean#L40) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 30 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 31 条 · 罚款区间](数值规则.lean#L128) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 33 条 · 罚款区间](条文补录001.lean#L706) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 35 条 · 施行日](条文补录14201.lean#L42) |
