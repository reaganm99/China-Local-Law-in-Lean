# 舟山市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 19 件**　共归档 19 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 740 / 740 个可计条号，其中 722 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [舟山市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58)

索引公布日 2024-06-15，施行日 2024-06-15。

> 第十一条　重点管理区内实行犬只狂犬病免疫和犬只准养登记制度。未经狂犬病免疫和准养登记，任何单位和个人不得饲养犬只。
> 一般管理区内实行犬只狂犬病免疫制度。

[第 11 条 · 分区免疫与登记制度 · 查看 Lean 形式化](舟山市养犬管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分区免疫与登记制度。重点管理区养犬须满足既有免疫和准养登记，一般管理区实行免疫制度 -/
inductive DogManagementZone where
  | priority | general
def dogRequirementsMet (zone : DogManagementZone) (immunized registered : Bool) : Bool :=
  match zone with
  | .priority => immunized && registered
  | .general => immunized
theorem dogZoneRequirements (i r : Bool) :
    (dogRequirementsMet .priority i r = true ↔ i = true ∧ r = true) ∧
    (dogRequirementsMet .general i r = true ↔ i = true) := by
  cases i <;> cases r <;> decide
example : dogRequirementsMet .general true false = true := rfl
example : dogRequirementsMet .priority true false = false := rfl
```

</details>

> 第三十七条　违反本条例第十三条规定，饲养犬只超过限养数量的，由公安机关责令限期改正，每超养一只处一千元罚款；逾期未改正的，没收超养犬只。

[第 37 条 · 首句 · 查看 Lean 形式化](舟山市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句。违反第十三条规定超养犬只的，每超养一只处一千元罚款 -/
def overLimitFine (excessDogs : Nat) : Nat :=
  excessDogs * 1000

theorem overLimitFineSucc (excessDogs : Nat) :
    overLimitFine (Nat.succ excessDogs) = overLimitFine excessDogs + 1000 := by
  simp [overLimitFine, Nat.succ_mul]

example : overLimitFine 2 = 2000 := by decide
example : overLimitFine 3 ≠ 2000 := by decide
```

</details>

> 第四十六条　违反本条例规定，养犬人一年内受到三次以上处罚，自最后一次行政处罚作出之日起三年内不予办理犬只准养登记。
> 违反本条例规定，养犬人未有效约束犬只，致使犬只伤害他人两次以上或者一次伤害两人以上的，由公安机关没收犬只，三年内不予办理犬只准养登记。

[第 46 条 · 第一款 · 查看 Lean 形式化](舟山市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。违反条例的养犬人一年内受到三次以上处罚，自最后一次处罚作出之日起三年内不予办理犬只准养登记 -/
def penaltyRegistrationBar (penaltiesWithinYear : Nat) (inThreeYearPeriod : Prop) : Prop :=
  3 ≤ penaltiesWithinYear ∧ inThreeYearPeriod

theorem penaltyRegistrationBarThreshold (inThreeYearPeriod : Prop) :
    (∀ penaltiesWithinYear, penaltiesWithinYear < 3 →
      ¬ penaltyRegistrationBar penaltiesWithinYear inThreeYearPeriod) ∧
      (penaltyRegistrationBar 3 inThreeYearPeriod ↔ inThreeYearPeriod) := by
  constructor
  · intro penaltiesWithinYear belowThreshold barred
    exact (Nat.not_le_of_lt belowThreshold) barred.1
  · simp [penaltyRegistrationBar]

example : penaltyRegistrationBar 3 True := by
  unfold penaltyRegistrationBar
  decide

example : ¬ penaltyRegistrationBar 2 True := by
  unfold penaltyRegistrationBar
  decide

example : ¬ penaltyRegistrationBar 4 False := by
  unfold penaltyRegistrationBar
  decide
```

</details>

### [舟山市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d)

索引公布日 2024-06-15，施行日 2024-06-15。

> 第二十九条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发送给常务委员会组成人员。

[第 29 条 · 常委会会议材料发送期限 · 查看 Lean 形式化](舟山市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议材料发送期限。法规案列入常委会会议议程且无特殊情况时适用五日前发送要求 -/
def agendaMaterialsDeadlineMissed (onAgenda exceptional : Bool) (daysBefore : Nat) : Bool :=
  onAgenda && !exceptional && decide (daysBefore < 5)

theorem fourDaysFallsShort : agendaMaterialsDeadlineMissed true false 4 = true := by
  decide

example : agendaMaterialsDeadlineMissed true false 5 = false := by decide
example : agendaMaterialsDeadlineMissed true true 4 = false := by decide
```

</details>

> 第四十八条　地方性法规被修改的，应当公布新的地方性法规文本。
> 地方性法规被废止的，除由其他地方性法规规定废止该地方性法规的以外，由市人民代表大会常务委员会发布公告予以公布。

[第 48 条 · 修改文本公布与废止公告 · 查看 Lean 形式化](舟山市制定地方性法规条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修改文本公布与废止公告。修改后须公布新文本，废止时常委会须发布公告，但由其他地方性法规规定废止的除外 -/
inductive RegulationChange where
  | amended | repealed (byAnotherLocalRegulation : Bool)

inductive PublicationRequirement where
  | newText | standingCommitteeAnnouncement | noSeparateAnnouncement
  deriving DecidableEq

def publicationRequirement : RegulationChange → PublicationRequirement
  | .amended => .newText
  | .repealed false => .standingCommitteeAnnouncement
  | .repealed true => .noSeparateAnnouncement

theorem publicationForAmendmentAndRepealByRegulation :
    publicationRequirement .amended = .newText ∧
      publicationRequirement (.repealed true) ≠ .standingCommitteeAnnouncement := by
  decide

example : publicationRequirement (.repealed false) = .standingCommitteeAnnouncement := by decide
example : publicationRequirement (.repealed true) = .noSeparateAnnouncement := by decide
```

</details>

### [舟山市国家级海洋特别保护区管理条例](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4)

索引公布日 2022-06-24，施行日 2022-07-01。

> 第十九条　严格控制保护区陆源污染物的排放总量,不得新建排污口,现有排污口应当逐步关停或者改造成离岸排放。
> 保护区内生活污水、工业废水以及餐饮服务等产生的污水,应当实现达标排放。
> 完善保护区生活垃圾接收、转运以及处理等基础设施,全面实行生活垃圾分类管理。

[第 19 条 · 保护区排污口管理 · 查看 Lean 形式化](舟山市国家级海洋特别保护区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区排污口管理。禁止新建排污口，现有排污口应逐步关停或改造成离岸排放 -/
def outfallRequirements (newOutfall existingOutfall phasedClosure offshoreConversion : Bool) : Bool :=
  !newOutfall && (!existingOutfall || phasedClosure || offshoreConversion)

theorem newOutfallAlwaysFails (existingOutfall phasedClosure offshoreConversion : Bool) :
    outfallRequirements true existingOutfall phasedClosure offshoreConversion = false := by
  rfl

example : outfallRequirements false true false true = true := by decide
example : outfallRequirements false true false false = false := by decide
```

</details>

> 第三十一条　按照保护优先的原则，对保护区内的海钓活动采取禁钓区、禁钓期、禁钓品种和渔获物限额等管理措施，对保护区内从事海钓活动的个人和船舶实行总量控制。
> 在保护区内从事海钓活动的个人应当向保护区所在地县(区)渔业主管部门申请海钓许可证。未取得海钓许可证的，不得从事海钓活动，休闲渔业船舶上的垂钓活动除外。
> 休闲渔业船舶可以在保护区内从事海钓活动。其他船舶从事海钓活动的，应当经保护区管理机构登记取得统一标识，无统一标识的船舶不得在保护区内从事海钓活动。
> 海钓活动管理的具体办法由市人民政府制定。

[第 31 条 · 个人海钓许可证与船舶标识 · 查看 Lean 形式化](舟山市国家级海洋特别保护区管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人海钓许可证与船舶标识。在保护区海钓，个人须取得海钓许可证，休闲渔业船舶上的垂钓除外，其他船舶须登记取得统一标识 -/
inductive AnglingLocation where
  | ashore
  | recreationalFisheryVessel
  | otherVessel

def anglingCredentialRequirements (location : AnglingLocation)
    (anglerLicensed vesselRegisteredAndMarked : Bool) : Bool :=
  match location with
  | .ashore => anglerLicensed
  | .recreationalFisheryVessel => true
  | .otherVessel => anglerLicensed && vesselRegisteredAndMarked

theorem otherVesselRequiresMark (anglerLicensed : Bool) :
    anglingCredentialRequirements .otherVessel anglerLicensed false = false := by
  cases anglerLicensed <;> rfl

example : anglingCredentialRequirements .recreationalFisheryVessel false false = true := by decide
example : anglingCredentialRequirements .otherVessel true false = false := by decide
```

</details>

> 第四十四条　龟足、藤壶、海葵等其他潮间带海洋生物的捕捞，参照本条例关于贝藻类捕捞的规定执行。

[第 44 条 · 捕捞规则参照范围 · 查看 Lean 形式化](舟山市国家级海洋特别保护区管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捕捞规则参照范围。龟足、藤壶、海葵等其他潮间带海洋生物的捕捞参照本条例贝藻类捕捞规定。 -/
inductive IntertidalFishingObject where
  | gooseneckBarnacle | barnacle | seaAnemone | otherIntertidalMarineLife | outsideScope
  deriving DecidableEq

def shellfishAndAlgaeRulesApplyByReference (fishing : Bool) (target : IntertidalFishingObject) : Bool :=
  fishing && (target != .outsideScope)

theorem referenceToShellfishAndAlgaeFishing (fishing : Bool) (target : IntertidalFishingObject) :
    shellfishAndAlgaeRulesApplyByReference fishing target = true ↔
    fishing = true ∧ target ≠ .outsideScope := by
  cases fishing <;> cases target <;> decide

example : shellfishAndAlgaeRulesApplyByReference true .seaAnemone = true := by decide
example : shellfishAndAlgaeRulesApplyByReference false .seaAnemone = false := by decide
example : shellfishAndAlgaeRulesApplyByReference true .outsideScope = false := by decide
```

</details>

### [舟山市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第八条　城市绿化的规划建设指标应当达到以下标准：城市建成区的绿地率不低于35%，绿化覆盖率不低于40%，人均公共绿地面积不低于15平方米。

[第 8 条 · 第八条城市建成区指标 · 查看 Lean 形式化](舟山市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条城市建成区指标。绿地率、绿化覆盖率和人均公共绿地面积分别达到百分之三十五、百分之四十和十五平方米 -/
def article8GreeningStandards (greenSpacePercent canopyPercent areaPerPerson : Rat) : Prop :=
  35 ≤ greenSpacePercent ∧ 40 ≤ canopyPercent ∧ 15 ≤ areaPerPerson

theorem article8_areaBelowMinimumFails (greenSpacePercent canopyPercent areaPerPerson : Rat)
    (belowMinimum : areaPerPerson < 15) :
    ¬ article8GreeningStandards greenSpacePercent canopyPercent areaPerPerson :=
  fun meets => (Rat.not_lt.mpr meets.2.2) belowMinimum

example : article8GreeningStandards 35 40 15 := by
  unfold article8GreeningStandards
  decide
example : ¬ article8GreeningStandards 36 39 16 := by
  unfold article8GreeningStandards
  decide
```

</details>

> 第十条　国土空间总体规划、城市绿地系统专项规划、国土空间详细规划应当确定各类城市绿地控制线，经依法批准后，向社会公布，接受公众监督。

[第 10 条 · 第十条绿地控制线规划和批准后公开 · 查看 Lean 形式化](舟山市城市绿化条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条绿地控制线规划和批准后公开。三类规划均须确定各类控制线，依法批准后须向社会公布并接受公众监督 -/
inductive GreenSpacePlan where
  | territorialMaster | specializedGreenSpace | territorialDetailed | other

def article10PlanRequirements (plan : GreenSpacePlan)
    (linesDefined lawfullyApproved published publicOversight : Bool) : Bool :=
  match plan with
  | .territorialMaster | .specializedGreenSpace | .territorialDetailed =>
      linesDefined && (!lawfullyApproved || (published && publicOversight))
  | .other => true

theorem article10_approvedPlanRequiresPublication :
    article10PlanRequirements .territorialDetailed true true false true = false := by decide

example : article10PlanRequirements .territorialMaster true true true true = true := by decide
example : article10PlanRequirements .specializedGreenSpace false false false false = false :=
  by decide
```

</details>

### [舟山市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094)

索引公布日 2026-04-09，施行日 2026-06-01。

> 第十六条　出租汽车经营者应当建立、落实经营管理、安全生产管理、服务质量保障等制度，履行经营者义务，承担承运人责任，并遵守下列规定：
> （一）依法与驾驶员签订劳动合同或者经营合同，明确双方权利义务，鼓励使用《浙江省网络预约出租汽车租赁合同示范文本》等示范文本；
> （二）组织实施继续教育，开展法律法规、地方政策、服务规范、安全运营等培训；
> （三）保证驾驶员具备安全驾驶条件，通过安排替班驾驶员、免收驾驶员必要休息时间班费和病假时间班费等办法，减轻驾驶员劳动强度，保障驾驶员身体、心理健康状况符合从业要求；
> （四）保证提供服务的车辆具备合法营运条件，车辆技术状况良好、安全性能可靠；利用车载卫星定位终端设备动态监控车辆安全行驶情况；
> （五）配合有关部门依法实施监督检查，如实提供相关信息资料；督促出租汽车驾驶员、车辆所有人协助相关主管部门依法调查、检查，及时履行处理决定；
> （六）不得为排挤竞争对手或者独占市场，以低于成本的价格扰乱市场秩序；实施乘车服务优惠不得损害或者变相损害驾驶员权益；
> （七）网约车平台经营者应当通过公司网站、移动互联网应用程序等载体向社会公开计价规则、收入分配规则，并在实施之日的七日前报市交通运输主管部门；
> （八）法律、法规和国家规定的其他要求。
> 鼓励个体巡游车经营者委托有条件的巡游车经营者开展继续教育、动态监控、投诉处理等活动。

[第 16 条 · 第一款第七项平台规则公开及报送 · 查看 Lean 形式化](舟山市客运出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第七项平台规则公开及报送。平台应向社会公开计价规则和收入分配规则并至少提前七日报市交通运输主管部门 -/
def Article16PlatformPublication (pricingPublic distributionPublic : Bool)
    (daysBeforeCityFiling : Nat) : Prop :=
  pricingPublic = true ∧ distributionPublic = true ∧ 7 ≤ daysBeforeCityFiling

theorem platformRuleDisclosureAndFiling (days : Nat) (notice : 7 ≤ days) :
    Article16PlatformPublication true true days :=
  ⟨rfl, rfl, notice⟩

example : Article16PlatformPublication true true 7 := by
  unfold Article16PlatformPublication
  decide

example : ¬ Article16PlatformPublication true true 6 := by
  unfold Article16PlatformPublication
  decide

example : ¬ Article16PlatformPublication true false 8 := by
  unfold Article16PlatformPublication
  decide
```

</details>

> 第三十一条　违反本条例规定被吊销车辆营运证、从业资格证的，自处罚决定作出之日起三个月内不得申请相应许可事项。

[第 31 条 · 吊销后对应许可申请限制 · 查看 Lean 形式化](舟山市客运出租汽车管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 吊销后对应许可申请限制。因违反本条例被吊销证件的，自处罚决定作出之日起三个月内不得申请对应许可 -/
inductive PermitKind where
  | vehicleOperation
  | driverQualification
  deriving DecidableEq

def Article31ApplicationBarred (revokedForViolation : Bool)
    (revoked requested : PermitKind) (elapsedFullMonths : Nat) : Prop :=
  revokedForViolation = true ∧ requested = revoked ∧ elapsedFullMonths < 3

theorem correspondingPermitBarredDuringRevocationPeriod (permit : PermitKind)
    (elapsedFullMonths : Nat) (h : elapsedFullMonths < 3) :
    Article31ApplicationBarred true permit permit elapsedFullMonths :=
  ⟨rfl, rfl, h⟩

example : Article31ApplicationBarred true .driverQualification .driverQualification 2 := by
  unfold Article31ApplicationBarred
  decide

example : ¬ Article31ApplicationBarred true .driverQualification .driverQualification 3 := by
  unfold Article31ApplicationBarred
  decide

example : ¬ Article31ApplicationBarred true .vehicleOperation .driverQualification 2 := by
  unfold Article31ApplicationBarred
  decide
```

</details>

### [舟山市居家养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c)

索引公布日 2021-08-25，施行日 2022-01-01。

> 第十二条　市、县(区)人民政府应当以乡(镇)、街道为单位,根据老年人口数量、居家养老服务需求、服务半径和海岛实际,至少集中配置一处区域性居家养老服务设施,其新建单处居家养老服务用房套内建筑面积不得少于五百平方米。
> 各行政村根据居家老年人实际需求配置居家养老服务设施。

[第 12 条 · 按乡镇街道配置区域性设施 · 查看 Lean 形式化](舟山市居家养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按乡镇街道配置区域性设施。检查区域性设施数量下限和新建单处服务用房套内建筑面积下限 -/
def article12FacilityMinimum (facilityCount : Nat) (newRoomAreas : List Nat) : Bool :=
  decide (1 ≤ facilityCount) && newRoomAreas.all (fun area => decide (500 ≤ area))

theorem existingFacilitySatisfiesCount : article12FacilityMinimum 1 [] = true := by decide

example : article12FacilityMinimum 2 [500, 600] = true := by decide
example : article12FacilityMinimum 2 [499, 600] = false := by decide
example : article12FacilityMinimum 0 [] = false := by decide
```

</details>

> 第十四条　居家养老服务用房应当符合居家养老服务设施相关规范,优先设置在地上底层,设有独立出入口。二层以上的居家养老服务用房应当设置电梯或者无障碍坡道。
> 多个住宅小区统筹配置的居家养老服务用房宜设置在临街(路)区域。

[第 14 条 · 用房出入口和楼层无障碍要求 · 查看 Lean 形式化](舟山市居家养老服务促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用房出入口和楼层无障碍要求。检查独立出入口，二层及以上进一步检查电梯或无障碍坡道 -/
def article14Access (floor : Nat) (separateEntrance elevator ramp : Bool) : Bool :=
  separateEntrance && (decide (floor < 2) || elevator || ramp)

theorem rampSatisfiesSecondFloor : article14Access 2 true false true = true := by decide

example : article14Access 1 true false false = true := by decide
example : article14Access 2 true false false = false := by decide
example : article14Access 3 false true true = false := by decide
```

</details>

### [舟山市户外广告和招牌设置管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943)

索引公布日 2018-12-20，施行日 2019-05-01。

> 第二条　本条例适用于本市城市建成区的户外广告和招牌的设置及其管理工作。
> 县人民政府所在地镇、中心镇建成区和经济开发区、工业园区等实行城市化管理的区域，县级以上人民政府划定并公布的其他区域的户外广告和招牌的设置及其管理工作，按照本条例执行，但法律、法规另有规定的除外。

[第 2 条 · 第二条，户外广告和招牌设置及管理的地域范围 · 查看 Lean 形式化](舟山市户外广告和招牌设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条，户外广告和招牌设置及管理的地域范围。本市城市建成区直接适用。第二款规定的城市化管理区域及县级以上人民政府划定并公布的其他区域，在法律、法规无另行规定时按本条例执行 -/
def advertisingOrSignRuleApplies
    (urbanBuiltUp urbanizedManagement designatedByCountyOrAbove published otherLawApplies : Bool) :
    Bool :=
  urbanBuiltUp ||
    ((urbanizedManagement || (designatedByCountyOrAbove && published)) && !otherLawApplies)

theorem otherLawBlocksExtendedApplication (managed designated published : Bool) :
    advertisingOrSignRuleApplies false managed designated published true = false := by
  cases managed <;> cases designated <;> cases published <;> decide

example : advertisingOrSignRuleApplies false false true true false = true := by decide
example : advertisingOrSignRuleApplies false false true false false = false := by decide
```

</details>

> 第十三条　户外广告设置，应当符合户外广告设置专项规划和户外广告设置技术规范，不得有下列情形：
> （一）利用交通安全设施、交通标志的；
> （二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的，或者妨碍车辆等交通工具及行人通行的；
> （三）在国家机关、文物保护单位、风景名胜区等建筑控制地带，或者市、县（区）人民政府禁止设置户外广告的区域设置的；
> （四）妨碍生产或者居民正常生活，损害市容市貌或者影响他人对建（构）筑物合法使用的；
> （五）超过建（构）筑物限高或者可能危及建（构）筑物安全的；
> （六）法律、法规禁止的其他情形。
> 不得在禁止设置户外广告的区域利用临街玻璃向外发布广告。

[第 13 条 · 户外广告设置条件与临街玻璃禁令 · 查看 Lean 形式化](舟山市户外广告和招牌设置管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告设置条件与临街玻璃禁令。须同时符合专项规划和技术规范，且避开六类禁设情形；禁设区域的临街玻璃对外发布另受禁止 -/
structure OutdoorAdAssessment where
  planningCompliant : Bool
  technicalCompliant : Bool
  usesTrafficFacilityOrSign : Bool
  interferesWithPublicFacilitiesOrPassage : Bool
  prohibitedArea : Bool
  publicOrPrivateInterference : Bool
  exceedsHeightOrThreatensStructure : Bool
  otherwiseProhibited : Bool
def outdoorAdComplies (a : OutdoorAdAssessment) : Bool :=
  a.planningCompliant && a.technicalCompliant &&
    !(a.usesTrafficFacilityOrSign || a.interferesWithPublicFacilitiesOrPassage ||
      a.prohibitedArea || a.publicOrPrivateInterference ||
      a.exceedsHeightOrThreatensStructure || a.otherwiseProhibited)
def outwardGlassAdBanned (prohibitedArea usesStreetFacingGlass publishesOutward : Bool) : Bool :=
  prohibitedArea && usesStreetFacingGlass && publishesOutward
theorem advertisingRestrictionsApply (a : OutdoorAdAssessment) (h : a.prohibitedArea = true) :
    outdoorAdComplies a = false ∧ outwardGlassAdBanned a.prohibitedArea true true = true := by
  simp [outdoorAdComplies, outwardGlassAdBanned, h]
example : outdoorAdComplies ⟨true, true, false, false, false, false, false, false⟩ = true := rfl
example : outdoorAdComplies ⟨true, true, false, false, false, true, false, false⟩ = false := rfl
example : outwardGlassAdBanned false true true = false := rfl
```

</details>

> 第十六条　大型户外广告设施设置许可由城市管理行政主管部门统一受理，城乡规划等相关部门并联审批。
> 申请设置大型户外广告设施的单位和个人，应当向城市管理行政主管部门提出申请，并提交下列材料：
> （一）设置申请表；
> （二）营业执照或者其他主体资格证明文件；
> （三）载体权属证明、载体的所有权人或者管理人书面同意证明；
> （四）设置现场的现状图、设计图以及能体现周边景观的彩色效果图；
> （五）设施建造、制作说明和安全措施方案；
> （六）法律、法规规定的其他材料。

[第 16 条 · 第十六条第二款第一至四项，限申请材料 · 查看 Lean 形式化](舟山市户外广告和招牌设置管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第二款第一至四项，限申请材料。主体资格可用营业执照或者其他主体资格文件证明。载体权属证明及所有权人或者管理人的书面同意均须提交，另须提交申请表及三种图件 -/
structure OutdoorAdApplicationDocuments where
  form : Bool
  businessLicense : Bool
  otherQualification : Bool
  carrierTitleProof : Bool
  ownerWrittenConsent : Bool
  managerWrittenConsent : Bool
  existingSiteDrawing : Bool
  designDrawing : Bool
  colorRenderingWithSurroundings : Bool

def firstFourApplicationItems (docs : OutdoorAdApplicationDocuments) : Bool :=
  docs.form && (docs.businessLicense || docs.otherQualification) &&
    docs.carrierTitleProof && (docs.ownerWrittenConsent || docs.managerWrittenConsent) &&
    docs.existingSiteDrawing && docs.designDrawing && docs.colorRenderingWithSurroundings

theorem credentialsCannotReplaceTitleProof (docs : OutdoorAdApplicationDocuments) :
    firstFourApplicationItems
      { docs with businessLicense := true, otherQualification := true, carrierTitleProof := false } = false := by
  simp [firstFourApplicationItems]

example : firstFourApplicationItems
    ⟨true, false, true, true, false, true, true, true, true⟩ = true := by decide
example : firstFourApplicationItems
    ⟨true, true, true, true, false, false, true, true, true⟩ = false := by decide
```

</details>

### [舟山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十八条　无偿献血者和造血干细胞、遗体、人体器官（组织）捐献者及其配偶和直系亲属在临床用血、造血干细胞移植、人体器官（组织）移植等方面依法获得优先或者优惠待遇。

[第 18 条 · 优先或优惠待遇范围 · 查看 Lean 形式化](舟山市文明行为促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优先或优惠待遇范围。无偿献血者、指定人体捐献者及其配偶、直系亲属，在条文所列领域依法享有优先或优惠待遇。 -/
inductive DonorCategory where
  | unpaidBlood | hematopoieticStemCells | body | organOrTissue | other
  deriving DecidableEq

inductive DonorConnection where
  | donor | spouse | linealRelative | other
  deriving DecidableEq

inductive TreatmentDomain where
  | clinicalBloodUse | stemCellTransplant | organOrTissueTransplant | otherSimilar | unrelated
  deriving DecidableEq

def preferentialTreatmentScope (donation : DonorCategory) (relation : DonorConnection)
    (domain : TreatmentDomain) (legallyProvided : Bool) : Bool :=
  (donation != .other) && (relation != .other) && (domain != .unrelated) && legallyProvided

theorem donorsSpouseCoveredIff (legallyProvided : Bool) :
    preferentialTreatmentScope .unpaidBlood .spouse .clinicalBloodUse legallyProvided = true ↔
    legallyProvided = true := by rfl

example : preferentialTreatmentScope .organOrTissue .linealRelative .organOrTissueTransplant true = true := by decide
example : preferentialTreatmentScope .unpaidBlood .other .clinicalBloodUse true = false := by decide
example : preferentialTreatmentScope .unpaidBlood .spouse .clinicalBloodUse false = false := by decide
```

</details>

> 第二十三条　获得县级以上道德模范、文明市民、优秀志愿者等荣誉称号，或者文明行为受到县级以上人民政府表彰的，记入个人社会信用档案。

[第 23 条 · 文明行为荣誉及表彰的信用档案记载 · 查看 Lean 形式化](舟山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为荣誉及表彰的信用档案记载。县级以上相关荣誉称号与县级以上人民政府对文明行为的表彰分别触发记载。 -/
def shouldRecordRecognition (qualifyingHonor countyOrAboveHonor
    civilCommendation countyOrAboveGovernment : Bool) : Bool :=
  (qualifyingHonor && countyOrAboveHonor) ||
  (civilCommendation && countyOrAboveGovernment)

theorem civilCommendationSufficesForRecord (qualifyingHonor countyOrAboveHonor : Bool) :
    shouldRecordRecognition qualifyingHonor countyOrAboveHonor true true = true := by
  cases qualifyingHonor <;> cases countyOrAboveHonor <;> decide

example : shouldRecordRecognition true true false false = true := by decide
example : shouldRecordRecognition true false true false = false := by decide
```

</details>

> 第二十八条　国家机关、企事业单位和社会组织应当将文明行为规范纳入本单位职业规范要求，列入本单位入职培训、岗位培训内容。

[第 28 条 · 单位职业规范及培训 · 查看 Lean 形式化](舟山市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位职业规范及培训。对适用单位分别检查职业规范、入职培训和岗位培训是否纳入文明行为规范。 -/
def meetsTrainingRequirements (coveredUnit professionalStandards induction jobTraining : Bool) : Bool :=
  !coveredUnit || (professionalStandards && induction && jobTraining)

theorem applicableUnitNeedsJobTraining (professionalStandards induction : Bool) :
    meetsTrainingRequirements true professionalStandards induction false = false := by
  cases professionalStandards <;> cases induction <;> decide

example : meetsTrainingRequirements true true true true = true := by decide
example : meetsTrainingRequirements true false true true = false := by decide
```

</details>

### [舟山市普陀山风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd)

索引公布日 2022-10-14，施行日 2023-01-01。

> 第九条　除禁止的建设项目外,风景区内各项建设项目应当经风景区管理机构审核后,依照有关法律、法规的规定办理风景区内建设活动审批手续。

[第 9 条 · 风景区建设项目审批 · 查看 Lean 形式化](舟山市普陀山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区建设项目审批。风景区内非禁止项目应先经管理机构审核，再依法办理建设活动审批手续。 -/
def constructionReviewBeforeApproval (insideScenicArea prohibited : Bool) : Bool :=
  insideScenicArea && !prohibited

theorem prohibitedProjectOutsideReviewProcedure (insideScenicArea : Bool) :
    constructionReviewBeforeApproval insideScenicArea true = false := by
  simp [constructionReviewBeforeApproval]

example : constructionReviewBeforeApproval true false = true := by decide
example : constructionReviewBeforeApproval true true = false := by decide
example : constructionReviewBeforeApproval false false = false := by decide
```

</details>

> 第十三条　风景区内任何单位和个人未经许可不得擅自进行临时建设。
> 临时建筑不得改变许可证确定的用途,在许可规定的有效期届满前应当自行拆除,恢复原状。

[第 13 条 · 风景区临时建设 · 查看 Lean 形式化](舟山市普陀山风景名胜区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区临时建设。风景区内临时建设须经许可。临时建筑须保持许可用途，并在有效期届满前自行拆除、恢复原状。 -/
def temporaryConstructionComplies (insideScenicArea licensed sameUse restored : Bool)
    (demolitionTime expirationTime : Nat) : Bool :=
  !insideScenicArea ||
    (licensed && sameUse && restored && decide (demolitionTime < expirationTime))

theorem temporaryDemolitionAtExpiryIsLate (licensed sameUse restored : Bool) (expiry : Nat) :
    temporaryConstructionComplies true licensed sameUse restored expiry expiry = false := by
  simp [temporaryConstructionComplies]

example : temporaryConstructionComplies true true true true 4 5 = true := by decide
example : temporaryConstructionComplies true false true true 4 5 = false := by decide
example : temporaryConstructionComplies true true true false 4 5 = false := by decide
example : temporaryConstructionComplies true true true true 5 5 = false := by decide
```

</details>

> 第三十七条　违反本条例规定的行为,法律、行政法规和省的地方性法规已有规定的,从其规定。

[第 37 条 · 参照适用既有上位规定 · 查看 Lean 形式化](舟山市普陀山风景名胜区条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照适用既有上位规定。违反本条例规定的行为已有法律、行政法规或者省地方性法规规定时，从其规定。 -/
def usesExistingHigherScenicAreaRules (localViolation nationalStatute administrativeRegulation provincialRegulation : Bool) : Bool :=
  localViolation && (nationalStatute || administrativeRegulation || provincialRegulation)

theorem usesExistingHigherScenicAreaRulesIff (localViolation nationalStatute administrativeRegulation provincialRegulation : Bool) :
    usesExistingHigherScenicAreaRules localViolation nationalStatute administrativeRegulation provincialRegulation = true ↔
    localViolation = true ∧
      (nationalStatute = true ∨ administrativeRegulation = true ∨ provincialRegulation = true) := by
  simp [usesExistingHigherScenicAreaRules, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : usesExistingHigherScenicAreaRules true false false true = true := by decide
example : usesExistingHigherScenicAreaRules true false false false = false := by decide
example : usesExistingHigherScenicAreaRules false true false false = false := by decide
```

</details>

> 第四十二条　风景区内军事设施的建设和保护,依照《中华人民共和国军事设施保护法》和有关法律、法规的规定执行。

[第 42 条 · 法律适用范围 · 查看 Lean 形式化](舟山市普陀山风景名胜区条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律适用范围。风景区内军事设施的建设和保护适用军事设施保护法和有关法律法规。 -/
inductive ScenicMilitaryFacilityMatter where
  | construction | protection | other
  deriving DecidableEq

def scenicMilitaryFacilityProtectionLawApplies (insideArea concernsMilitaryFacility : Bool)
    (matter : ScenicMilitaryFacilityMatter) : Bool :=
  insideArea && concernsMilitaryFacility && (matter != .other)

theorem scenicMilitaryFacilityCrossReference (insideArea concernsMilitaryFacility : Bool) :
    (scenicMilitaryFacilityProtectionLawApplies insideArea concernsMilitaryFacility .construction = true ∧
     scenicMilitaryFacilityProtectionLawApplies insideArea concernsMilitaryFacility .protection = true) ↔
    insideArea = true ∧ concernsMilitaryFacility = true := by
  simp [scenicMilitaryFacilityProtectionLawApplies, Bool.and_eq_true]

example : scenicMilitaryFacilityProtectionLawApplies true true .protection = true := by decide
example : scenicMilitaryFacilityProtectionLawApplies false true .construction = false := by decide
```

</details>

### [舟山市海岛民宿业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0)

索引公布日 2026-08-11，施行日 2026-10-01。

> 第二条　本条例所称海岛民宿，是指利用乡村民居、农村集体用房或者其他配套用房，为游客提供体验当地海岛自然景观、海洋文化、渔家风情和生产生活方式的小型住宿接待场所。
> 海岛民宿设立范围、条件和建设、运营标准，执行国家、省有关民宿的规定。

[第 2 条 · 第一款的场所定义 · 查看 Lean 形式化](舟山市海岛民宿业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的场所定义。小型住宿接待场所须利用乡村民居、农村集体用房或者其他配套用房，并向游客提供条文所述的当地海岛体验。 -/
def isIslandHomestay
    (ruralResidence ruralCollectivePremises otherSupportingPremises
      smallLodging offersLocalIslandExperienceToTourists : Bool) : Bool :=
  (ruralResidence || ruralCollectivePremises || otherSupportingPremises) &&
    smallLodging && offersLocalIslandExperienceToTourists

theorem isIslandHomestay_of_noQualifyingPremises
    (smallLodging offersExperience : Bool) :
    isIslandHomestay false false false smallLodging offersExperience = false := rfl

example : isIslandHomestay false true false true true = true := rfl
example : isIslandHomestay false false true true false = false := rfl
```

</details>

> 第七条　市、县（区）人民政府应当加强海岛风貌保护与海洋文化传承，明确海岛民宿的产业定位、空间布局、区域特色、基础设施配套等重点内容，并重点促进下列海岛民宿发展：
> （一）有利于解决海岛风景名胜区住宿接待能力不足问题的；
> （二）有利于村庄风貌整体改造提升、带动农村集体经济发展和村民收入提高、促进海岛共同富裕的；
> （三）有利于边远有居民海岛旅游项目开发建设，深入体验海岛自然景观、海洋文化、渔家风情和生产生活方式的；
> （四）有利于融合当地海洋产业、海洋文化发展、促进农民就业的。

[第 7 条 · 第四项所列的重点促进情形 · 查看 Lean 形式化](舟山市海岛民宿业促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项所列的重点促进情形。有利于融合当地海洋产业和海洋文化发展并有利于促进农民就业的海岛民宿，符合第四项所列情形。 -/
def fourthPriorityGround
    (isHomestay supportsLocalMarineIndustryAndCultureIntegration
      supportsFarmersEmployment : Bool) : Bool :=
  isHomestay && supportsLocalMarineIndustryAndCultureIntegration &&
    supportsFarmersEmployment

theorem fourthPriorityGround_of_integration (supportsEmployment : Bool) :
    fourthPriorityGround true true supportsEmployment = supportsEmployment := rfl

example : fourthPriorityGround true true true = true := rfl
example : fourthPriorityGround true false true = false := rfl
example : fourthPriorityGround true true false = false := rfl
```

</details>

> 第十九条　本条例自2026年10月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [舟山市港口船舶污染物管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十一条　船舶污染物按照船舶垃圾、生活污水、含油污水、残油（油泥）、含有毒有害液体物质污水、废气、噪声进行分类管理。

[第 11 条 · 船舶污染物分类 · 查看 Lean 形式化](舟山市港口船舶污染物管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶污染物分类。按条文七类分别管理 -/
inductive VesselWasteStream where
  | garbage | domesticSewage | oilyWater | residualOil | harmfulLiquidWastewater | exhaust | noise
inductive PollutionManagementCategory where
  | garbage | domesticSewage | oilyWater | residualOil | harmfulLiquidWastewater | exhaust | noise
  deriving DecidableEq
def vesselPollutionCategory : VesselWasteStream → PollutionManagementCategory
  | .garbage => .garbage
  | .domesticSewage => .domesticSewage
  | .oilyWater => .oilyWater
  | .residualOil => .residualOil
  | .harmfulLiquidWastewater => .harmfulLiquidWastewater
  | .exhaust => .exhaust
  | .noise => .noise
theorem vesselWasteStreamsDistinct : Function.Injective vesselPollutionCategory := by
  intro x y h
  cases x <;> cases y <;> simp_all [vesselPollutionCategory]
example : vesselPollutionCategory .noise = .noise := rfl
example : vesselPollutionCategory .domesticSewage ≠ vesselPollutionCategory .oilyWater := by decide
```

</details>

> 第二十七条　港口、码头、装卸站以及从事船舶修造的单位应当配备与其装卸货物种类和吞吐能力或者修造船舶能力相适应的船舶污染物接收设施，并使其处于良好状态。

[第 27 条 · 港口、码头、装卸站以及船舶修造单位的接收设施 · 查看 Lean 形式化](舟山市港口船舶污染物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港口、码头、装卸站以及船舶修造单位的接收设施。装卸一侧核对货物种类及吞吐能力，修造一侧核对船舶修造能力，两侧均须保持设施状态良好。 -/
def HandlingReception (cargoFit throughputFit goodCondition : Bool) : Bool :=
  cargoFit && throughputFit && goodCondition

def RepairReception (repairFit goodCondition : Bool) : Bool :=
  repairFit && goodCondition

theorem handling_requires_throughput_fit (cargoFit goodCondition : Bool) :
    HandlingReception cargoFit false goodCondition = false := by
  cases cargoFit <;> rfl

example : HandlingReception true true true = true := by decide
example : HandlingReception true false true = false := by decide
example : RepairReception true true = true := by decide
example : RepairReception true false = false := by decide
```

</details>

> 第二十九条　市、县（区）人民政府相关部门应当向社会公开船舶污染物接收设施、接收单位、处置单位和可以进行装卸作业的港口、码头、装卸站等信息。

[第 29 条 · 市、县（区）政府相关部门公开信息 · 查看 Lean 形式化](舟山市港口船舶污染物管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）政府相关部门公开信息。核对接收设施、接收单位、处置单位和可装卸作业地点四类明确列出的信息。 -/
def PortDisclosure (facilities receivers disposalOperators handlingSites : Bool) : Bool :=
  facilities && receivers && disposalOperators && handlingSites

theorem disposal_operator_disclosure_required
    (facilities receivers handlingSites : Bool) :
    PortDisclosure facilities receivers false handlingSites = false := by
  cases facilities <;> cases receivers <;> rfl

example : PortDisclosure true true true true = true := by decide
example : PortDisclosure true true false true = false := by decide
example : PortDisclosure true true true false = false := by decide
```

</details>

> 第三十九条　本条例所称的船舶，不含军事船舶。

[第 39 条 · 船舶定义排除项 · 查看 Lean 形式化](舟山市港口船舶污染物管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶定义排除项。军事船舶不计入本条例所称船舶 -/
def includedVessel (isVessel militaryVessel : Bool) : Bool :=
  isVessel && !militaryVessel
theorem militaryVesselExcluded (v : Bool) : includedVessel v true = false := by
  cases v <;> rfl
example : includedVessel true false = true := rfl
example : includedVessel false false = false := rfl
```

</details>

### [舟山市烟花爆竹经营燃放管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第四条　应急管理部门负责烟花爆竹的安全生产监督管理，依法查处烟花爆竹经营活动中的违法行为。
> 公安机关负责烟花爆竹的公共安全管理，依法查处烟花爆竹道路运输、燃放等活动中的违法行为，组织销毁、处置没收的烟花爆竹和生产经营单位弃置的废旧烟花爆竹。
> 民政、生态环境、交通运输、文化和广电旅游体育、市场监管、综合行政执法、供销社等部门和单位，按照各自职责，共同做好烟花爆竹管理的相关工作。

[第 4 条 · 主管部门与职责 · 查看 Lean 形式化](舟山市烟花爆竹经营燃放管理规定.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门与职责。区分应急管理、公安和其他各部门单位的法定分工，处置仅列作职责 -/
inductive FireworkDuty where
  | productionSupervision | businessEnforcement | publicSafety | roadEnforcement
  | dischargeEnforcement | disposalResponsibility | supportingWork
inductive FireworkAuthority where
  | emergencyManagement | publicSecurity | supportingEntities
  deriving DecidableEq
def fireworkDutyAuthority : FireworkDuty → FireworkAuthority
  | .productionSupervision | .businessEnforcement => .emergencyManagement
  | .publicSafety | .roadEnforcement | .dischargeEnforcement | .disposalResponsibility => .publicSecurity
  | .supportingWork => .supportingEntities
theorem fireworkEnforcementAssigned :
    fireworkDutyAuthority .businessEnforcement = .emergencyManagement ∧
    fireworkDutyAuthority .dischargeEnforcement = .publicSecurity := ⟨rfl, rfl⟩
example : fireworkDutyAuthority .supportingWork = .supportingEntities := rfl
example : fireworkDutyAuthority .productionSupervision ≠ .publicSecurity := by decide
```

</details>

> 第六条　从事烟花爆竹经营活动，应当取得烟花爆竹经营许可证，在核准的地点、时间经营。

[第 6 条 · 经营许可合规 · 查看 Lean 形式化](舟山市烟花爆竹经营燃放管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可合规。本条要求取得经营许可证，并符合核准地点和时间。 -/
def operationCompliance (licensed approvedPlace approvedTime : Bool) : Bool :=
  licensed && approvedPlace && approvedTime

theorem operationComplianceRequiresLicense (place time : Bool) :
    operationCompliance false place time = false := rfl

example : operationCompliance true true true = true := rfl
example : operationCompliance true false true = false := rfl
```

</details>

> 第七条　禁止在下列地点燃放烟花爆竹：
> （一）不可移动文物的保护范围和建设控制地带、历史建筑保护范围内；
> （二）医疗机构、幼儿园、中小学校、养老机构、儿童福利机构；
> （三）易燃易爆物品、危险化学品生产、经营、储存单位和其他消防安全重点单位；
> （四）军事设施保护区；
> （五）山林、草场等重点防火区；
> （六）输变电设施安全保护区内；
> （七）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
> （八）饮用水源保护区；
> （九）高层建筑、商品交易市场、宗教活动场所、公墓区、停车场；
> （十）法律法规以及市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。
> 禁止燃放烟花爆竹的地点，由公安机关组织有关单位设置明显的警示标志，有关单位应当落实并做好安全防范工作。

[第 7 条 · 地点禁令与警示职责 · 查看 Lean 形式化](舟山市烟花爆竹经营燃放管理规定.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地点禁令与警示职责。按所列地点类别识别禁令，禁放地点触发公安机关组织设置警示标志及有关单位落实防范的义务 -/
inductive FireworkSite where
  | heritage | publicCareOrSchool | fireSafetyUnit | militaryProtection
  | firePreventionArea | electricalProtection | transportProtection
  | waterSourceProtection | buildingMarketWorshipCemeteryParking | otherDesignated
  | unlisted
def siteProhibitsDischarge : FireworkSite → Bool
  | .unlisted => false
  | _ => true
def siteWarningDuties (site : FireworkSite) : Bool × Bool :=
  if siteProhibitsDischarge site then (true, true) else (false, false)
theorem listedSiteTriggersDuties (site : FireworkSite) (h : site ≠ .unlisted) :
    siteProhibitsDischarge site = true ∧ siteWarningDuties site = (true, true) := by
  cases site <;> simp_all [siteProhibitsDischarge, siteWarningDuties]
example : siteWarningDuties .heritage = (true, true) := rfl
example : siteWarningDuties .unlisted = (false, false) := rfl
```

</details>

> 第八条　在重污染天气预警期间，根据应急需要禁止燃放烟花爆竹。

[第 8 条 · 预警禁令 · 查看 Lean 形式化](舟山市烟花爆竹经营燃放管理规定.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警禁令。重污染天气预警期间按应急需要实施禁令 -/
def alertDischargeBan (heavyPollutionAlert emergencyNeed : Bool) : Bool :=
  heavyPollutionAlert && emergencyNeed
theorem alertBanConditions (a n : Bool) :
    alertDischargeBan a n = true ↔ a = true ∧ n = true := by
  cases a <;> cases n <;> decide
example : alertDischargeBan true true = true := rfl
example : alertDischargeBan true false = false := rfl
```

</details>

> 第九条　除本规定第七条、第八条禁止燃放烟花爆竹的地点、时间以外，市、县（区）人民政府可以划定限制燃放烟花爆竹的区域。
> 在限制燃放烟花爆竹的区域内，除下列情形外，任何单位和个人不得燃放烟花爆竹：
> （一）农历除夕至正月初五、正月十四至正月十五期间燃放烟花爆竹的；
> （二）因重大传统节日、重要民俗活动、重大公共活动，市、县（区）人民政府决定举办焰火晚会或者其他大型焰火燃放活动的。

[第 9 条 · 限放划定权限与例外 · 查看 Lean 形式化](舟山市烟花爆竹经营燃放管理规定.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限放划定权限与例外。市、县（区）人民政府可在第七、八条禁放地点和时间之外划定限放区，例外包括指定农历期间及政府决定举办的规定活动 -/
inductive DesignatingAuthority where
  | cityGovernment | countyOrDistrictGovernment | other
def mayDesignateRestrictedZone (authority : DesignatingAuthority) (siteBanned timeBanned : Bool) : Bool :=
  match authority with
  | .cityGovernment | .countyOrDistrictGovernment => !siteBanned && !timeBanned
  | .other => false
def lunarDischargeException (month day : Nat) (newYearsEve : Bool) : Bool :=
  newYearsEve || (month == 1 && ((1 ≤ day && day ≤ 5) || (14 ≤ day && day ≤ 15)))
def restrictedDischargeBan (siteBanned timeBanned restricted lunarPeriod qualifyingEvent governmentDecision : Bool) : Bool :=
  siteBanned || timeBanned || (restricted && !(lunarPeriod || (qualifyingEvent && governmentDecision)))
theorem restrictedZoneExceptionsPreserveBan (s t r l e g : Bool) :
    restrictedDischargeBan s t r l e g = false ↔
      s = false ∧ t = false ∧ (r = false ∨ l = true ∨ (e = true ∧ g = true)) := by
  cases s <;> cases t <;> cases r <;> cases l <;> cases e <;> cases g <;> decide
example : restrictedDischargeBan false false true (lunarDischargeException 1 15 false) false false = false := rfl
example : restrictedDischargeBan false false true (lunarDischargeException 1 16 false) true false = true := rfl
example : mayDesignateRestrictedZone .countyOrDistrictGovernment false false = true := rfl
example : mayDesignateRestrictedZone .cityGovernment false true = false := rfl
```

</details>

> 第十一条　鼓励村（居）民委员会和住宅小区业主大会，根据国家、省以及本规定，依法将本区域内燃放烟花爆竹的地点、时间和种类、规格纳入村规民约、居民公约等，并做好燃放安全提醒和风险防范工作。

[第 11 条 · 自治纳入与提醒 · 查看 Lean 形式化](舟山市烟花爆竹经营燃放管理规定.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治纳入与提醒。鼓励村（居）民委员会与业主大会依法在本区域规范中纳入燃放地点、时间、种类及规格，并做好提醒和防范 -/
inductive CommunityBody where
  | villageOrResidentsCommittee | ownersAssembly | other
def encouragedCommunityWork (body : CommunityBody) (withinArea lawful : Bool) : Bool :=
  match body with
  | .villageOrResidentsCommittee | .ownersAssembly => withinArea && lawful
  | .other => false
theorem communityScopeAndLawfulness (b : CommunityBody) (a l : Bool) :
    encouragedCommunityWork b a l = true ↔ b ≠ .other ∧ a = true ∧ l = true := by
  cases b <;> cases a <;> cases l <;> simp [encouragedCommunityWork]
example : encouragedCommunityWork .ownersAssembly true true = true := rfl
example : encouragedCommunityWork .villageOrResidentsCommittee false true = false := rfl
```

</details>

> 第十二条　婚庆、殡葬服务提供者应当告知服务对象燃放烟花爆竹的规定，并遵守下列规定：
> （一）不得在禁止燃放烟花爆竹的地点、时间提供燃放服务；
> （二）不得为非法燃放烟花爆竹提供协助或者便利。
> 倡导使用安全、环保的方式替代燃放烟花爆竹。

[第 12 条 · 服务对象告知 · 查看 Lean 形式化](舟山市烟花爆竹经营燃放管理规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务对象告知。婚庆、殡葬服务提供者应告知服务对象有关规定。本模型限于告知义务。 -/
inductive ServiceKind where
  | wedding | funeral | other

def noticeRequired (kind : ServiceKind) (isClient : Bool) : Bool :=
  match kind with
  | .wedding | .funeral => isClient
  | .other => false

theorem noticeRequiredForCoveredServices :
    noticeRequired .wedding true = true ∧ noticeRequired .funeral true = true :=
  ⟨rfl, rfl⟩

example : noticeRequired .funeral true = true := rfl
example : noticeRequired .wedding false = false := rfl
```

</details>

> 第十三条　任何单位和个人均有权劝阻或者举报非法经营、燃放烟花爆竹的行为。

[第 13 条 · 劝阻与举报权 · 查看 Lean 形式化](舟山市烟花爆竹经营燃放管理规定.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻与举报权。单位和个人均有权对违法经营或违法燃放予以劝阻或者举报 -/
inductive FireworkObserver where
  | organization | individual
def fireworkInterventionRights (_observer : FireworkObserver) (illegalBusiness illegalDischarge : Bool) : Bool × Bool :=
  if illegalBusiness || illegalDischarge then (true, true) else (false, false)
theorem fireworkReportingRights (o : FireworkObserver) (b d : Bool) :
    fireworkInterventionRights o b d = (true, true) ↔ b = true ∨ d = true := by
  cases o <;> cases b <;> cases d <;> decide
example : fireworkInterventionRights .individual false true = (true, true) := rfl
example : fireworkInterventionRights .organization false false = (false, false) := rfl
```

</details>

### [舟山市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d)

索引公布日 2024-06-15，施行日 2024-06-15。

> 第二十九条　分期开发建设且划定为一个物业管理区域的，已交付部分物业符合成立业主大会条件的，可以先行筹备成立业主大会，选举产生业主委员会，但应当为后期开发的物业预留业主委员会委员名额，并在业主大会议事规则中明确增补办法。

[第 29 条 · 第二十九条先行筹备及后期增补 · 查看 Lean 形式化](舟山市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条先行筹备及后期增补。分期开发、同一物业管理区域及已交付部分符合成立条件是先行筹备的前提；先行筹备并选举委员时须预留名额并在议事规则中明确增补办法 -/
def advanceAssemblyRequirements
    (phased singleArea deliveredPartQualifies reservedSeats additionRule : Bool) : Bool :=
  phased && singleArea && deliveredPartQualifies && reservedSeats && additionRule

theorem advanceAssemblyRequiresReplacementRules
    (phased singleArea deliveredPartQualifies reservedSeats : Bool) :
    advanceAssemblyRequirements phased singleArea deliveredPartQualifies reservedSeats false =
      false := by
  simp [advanceAssemblyRequirements]

example : advanceAssemblyRequirements true true true true true = true := by decide
example : advanceAssemblyRequirements true false true true true = false := by decide
```

</details>

> 第五十二条　物业管理区域内规划用于停放汽车的车位、车库应当首先满足业主的需要。建设单位在销售物业时应当将拟出售、附赠或者出租的车位和车库的数量、价格等相关信息在销售场所显著位置公示。

[第 52 条 · 第五十二条第二句列明的销售公示要素 · 查看 Lean 形式化](舟山市物业管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五十二条第二句列明的销售公示要素。建设单位销售物业时应在销售场所显著位置公示拟出售、附赠或出租的车位和车库的数量、价格等相关信息；这里只表示条文点名的要素 -/
def specifiedParkingDisclosure (prominentAtSalesSite quantity price : Bool) : Bool :=
  prominentAtSalesSite && quantity && price

theorem parkingDisclosureRequiresPrice (prominentAtSalesSite quantity : Bool) :
    specifiedParkingDisclosure prominentAtSalesSite quantity false = false := by
  simp [specifiedParkingDisclosure]

example : specifiedParkingDisclosure true true true = true := by decide
example : specifiedParkingDisclosure false true true = false := by decide
```

</details>

### [舟山市瓶装燃气运输与配送管理规定](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc)

索引公布日 2024-06-15，施行日 2024-11-01。

> 第十二条　瓶装燃气配送应当综合考虑不同配送区域的地理环境、道路交通条件等因素，使用符合安全技术条件的车辆。具体办法由市城市管理部门会同交通运输、公安、市场监督管理等部门制定。

[第 12 条 · 末句制定机关 · 查看 Lean 形式化](舟山市瓶装燃气运输与配送管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末句制定机关。市城市管理部门会同交通运输、公安、市场监督管理等部门制定具体办法。 -/
def deliveryRuleHasNamedParticipants
    (cityManagement transport publicSecurity marketRegulator : Bool) : Bool :=
  cityManagement && transport && publicSecurity && marketRegulator

theorem deliveryRuleNeedsMarketRegulator (cityManagement transport publicSecurity : Bool) :
    deliveryRuleHasNamedParticipants cityManagement transport publicSecurity false = false := by
  cases cityManagement <;> cases transport <;> cases publicSecurity <;> decide

example : deliveryRuleHasNamedParticipants true true true true = true := by decide
example : deliveryRuleHasNamedParticipants true false true true = false := by decide
```

</details>

> 第十四条　对不具备设置瓶装燃气供应站条件的偏远区域，瓶装燃气经营者可以在符合安全条件的场所设置瓶装燃气便民服务点，保障瓶装燃气供应。具体办法由市城市管理部门会同资源规划、市场监督管理、消防救援等部门和机构制定。

[第 14 条 · 末句制定机关 · 查看 Lean 形式化](舟山市瓶装燃气运输与配送管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末句制定机关。市城市管理部门会同资源规划、市场监督管理、消防救援等部门和机构制定具体办法。 -/
def servicePointRuleHasNamedParticipants
    (cityManagement resourcePlanning marketRegulator fireRescue : Bool) : Bool :=
  cityManagement && resourcePlanning && marketRegulator && fireRescue

theorem servicePointRuleNeedsResourcePlanning (cityManagement marketRegulator fireRescue : Bool) :
    servicePointRuleHasNamedParticipants cityManagement false marketRegulator fireRescue = false := by
  cases cityManagement <;> cases marketRegulator <;> cases fireRescue <;> decide

example : servicePointRuleHasNamedParticipants true true true true = true := by decide
example : servicePointRuleHasNamedParticipants true true true false = false := by decide
```

</details>

### [舟山市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a)

2023年12月28日市人大常委会通过，2024年3月29日省人大常委会批准，7月1日起施行。

> 第二十九条　电梯维护保养单位应当实行二十四小时值班制度，除不可抗力外，应当在接到电梯困人故障报告或调度指令后三十分钟内到达现场实施救援，并及时向电梯安全应急处置指挥平台报告应急救援情况。
> 电梯维护保养单位未设立维护保养点的，应当指定应急救援人员，或者与设立维护保养点的其他电梯维护保养单位以及电梯使用单位签订互助救援协议。协议应当明确三方的应急救援责任和义务。

[第 29 条 · 第一款中的到场时限 · 查看 Lean 形式化](舟山市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条第一款。不可抗力由外部认定。起点已确定，seconds 为到场实施救援
所用的整数秒数。只判断是否超出本款的到场时限，不判断其他救援、值班及报告义务。
原文对照 https://www.zstj.org.cn/page136?article_id=513 -/
def late (report dispatch forceMajeure : Prop) (seconds : Nat) : Prop :=
  (report ∨ dispatch) ∧ ¬ forceMajeure ∧ 30 * 60 < seconds

theorem dispatchAlone (forceMajeure : Prop) (seconds : Nat) :
    late False True forceMajeure seconds ↔ ¬ forceMajeure ∧ 1800 < seconds := by
  simp [late]

example : late False True False 1801 := by simp [late]
example : ¬ late False True False 1800 := by simp [late]
example : ¬ late False True True 1801 := by simp [late]
```

</details>

### [舟山市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619)

索引公布日 2019-12-13，施行日 2020-03-01。

> 第二十七条　企业、高等院校、科研机构可以采取知识产权入股、科技成果折股、收益分成或者股权奖励等方式，对完成职务科技成果的科技人员进行奖励。

[第 27 条 · 职务科技成果奖励的三类机构与四种列举方式 · 查看 Lean 形式化](舟山市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务科技成果奖励的三类机构与四种列举方式。企业、高等院校、科研机构可通过四种列举方式对完成职务科技成果的科技人员进行奖励。 -/
inductive RewardingBody where
  | enterprise | higherEducationInstitution | researchInstitution | other
  deriving DecidableEq

inductive ListedRewardMethod where
  | intellectualPropertyContribution | technologyResultShares | revenueSharing | equityAward

def listedRewardAllowed (body : RewardingBody) (_method : ListedRewardMethod)
    (technicalPersonnel completedServiceResult : Bool) : Bool :=
  decide (body ≠ .other) && technicalPersonnel && completedServiceResult

theorem listedRewardRequiresCompletedServiceResult (body : RewardingBody)
    (method : ListedRewardMethod) (technicalPersonnel : Bool) :
    listedRewardAllowed body method technicalPersonnel false = false := by
  simp [listedRewardAllowed]

example : listedRewardAllowed .researchInstitution .revenueSharing true true = true := by decide
example : listedRewardAllowed .other .equityAward true true = false := by decide
```

</details>

> 第四十四条　在科技成果检测、鉴定、评估中弄虚作假或者泄露商业秘密的，依法追究法律责任。
> 对受行政机关委托的组织或个人有前款规定行为的，行政机关在五年内不得委托其从事科技成果、科技项目评估、鉴定或者论证等工作。

[第 44 条 · 受委托组织或个人的五年禁委托期 · 查看 Lean 形式化](舟山市科技创新促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受委托组织或个人的五年禁委托期。在科技成果检测、鉴定、评估中弄虚作假或泄露商业秘密的受行政机关委托组织或个人，五年内不得再受行政机关委托从事条文列举等工作。模型以已过整年数表示禁委托期间。 -/
def commissionBarApplies (previouslyCommissioned coveredWork falsified disclosed : Bool)
    (completedYears : Nat) : Bool :=
  previouslyCommissioned && coveredWork && (falsified || disclosed) && decide (completedYears < 5)

theorem eitherMisconductTriggersCommissionBarWithinFiveYears (falsified disclosed : Bool)
    (completedYears : Nat) (withinPeriod : completedYears < 5)
    (misconduct : falsified = true ∨ disclosed = true) :
    commissionBarApplies true true falsified disclosed completedYears = true := by
  rcases misconduct with h | h <;> simp [commissionBarApplies, h, withinPeriod]

example : commissionBarApplies true true false true 4 = true := by decide
example : commissionBarApplies true true true false 5 = false := by decide
```

</details>

### [舟山市网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599)

索引公布日 2023-04-12，施行日 2023-07-01。

> 第十五条　兼职网格员协助网格长、专职网格员开展所在网格的服务管理工作。
> 兼职网格员一般由村、社区党员和村(居)民代表、小组长、楼道(栋)长、志愿者以及业主委员会、物业服务人的代表等人员担任。

[第 15 条 · 兼职网格员 · 查看 Lean 形式化](舟山市网格化服务管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兼职网格员。兼职网格员协助网格长和专职网格员开展本网格工作，通常由条文列举的人员担任。 -/
inductive TypicalPartTimeGridMember where
  | villageOrCommunityPartyMember | villageOrResidentRepresentative | groupLeader
  | corridorOrBuildingLeader | volunteer | ownersCommitteeRepresentative
  | propertyServiceRepresentative | other
  deriving DecidableEq

def isListedTypicalCandidate (category : TypicalPartTimeGridMember) : Bool :=
  category != .other

def partTimeGridSupport (inOwnGrid assistsChief assistsFullTimeStaff : Bool) : Bool :=
  inOwnGrid && assistsChief && assistsFullTimeStaff

theorem partTimeGridSupportIff (inOwnGrid assistsChief assistsFullTimeStaff : Bool) :
    partTimeGridSupport inOwnGrid assistsChief assistsFullTimeStaff = true ↔
    inOwnGrid = true ∧ assistsChief = true ∧ assistsFullTimeStaff = true := by
  simp [partTimeGridSupport, Bool.and_eq_true, and_assoc]

example : partTimeGridSupport true true true = true := by decide
example : partTimeGridSupport false true true = false := by decide
example : partTimeGridSupport true true false = false := by decide
example : isListedTypicalCandidate .volunteer = true := by decide
example : isListedTypicalCandidate .other = false := by decide
```

</details>

> 第十八条　网格化服务管理人员可以拒绝实施下列事项:
> (一)超出当地网格化服务管理事项清单的事项;
> (二)网格化服务管理事项清单中应当由行政机关工作人员或者其他人员实施的行政许可、行政处罚、行政强制等事项;
> (三)违反法律、法规、规章规定的事项。

[第 18 条 · 网格化服务管理人员拒绝实施的权限 · 查看 Lean 形式化](舟山市网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化服务管理人员拒绝实施的权限。超出当地清单、清单中应由行政机关工作人员或其他人员实施，或者违反法律法规规章的事项，可以拒绝实施 -/
def mayDecline (inLocalList reservedForOthers unlawful : Bool) : Bool :=
  !inLocalList || (inLocalList && reservedForOthers) || unlawful

theorem mayDeclineListedGrounds (inLocalList reservedForOthers unlawful : Bool) :
    mayDecline inLocalList reservedForOthers unlawful = true ↔
      inLocalList = false ∨ (inLocalList = true ∧ reservedForOthers = true) ∨ unlawful = true := by
  simp [mayDecline, Bool.or_eq_true, Bool.and_eq_true, or_assoc]

example : mayDecline true true false = true := by decide
example : mayDecline true false false = false := by decide
```

</details>

> 第二十四条　需纳入网格化服务管理事项清单的事项,应当由有关业务主管部门事先向同级网格化工作机构提出申请,经审核同意后方可纳入。未纳入网格化服务管理事项清单的,不得直接安排网格化服务管理人员协助或者办理。
> 确需临时纳入网格化服务管理事项清单的紧急事项,应当经同级网格化工作机构同意并明确纳入期限。

[第 24 条 · 第二款的紧急事项临时纳入 · 查看 Lean 形式化](舟山市网格化服务管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的紧急事项临时纳入。确需临时纳入清单的紧急事项，应经同级网格化工作机构同意，并明确纳入期限 -/
def qualifiesForTemporaryEntry
    (urgentlyNeedsTemporaryEntry peerInstitutionConsents termSpecified : Bool) : Bool :=
  urgentlyNeedsTemporaryEntry && peerInstitutionConsents && termSpecified

theorem temporaryEntryConditions
    (urgentlyNeedsTemporaryEntry peerInstitutionConsents termSpecified : Bool) :
    qualifiesForTemporaryEntry urgentlyNeedsTemporaryEntry peerInstitutionConsents termSpecified = true ↔
      urgentlyNeedsTemporaryEntry = true ∧ peerInstitutionConsents = true ∧ termSpecified = true := by
  simp [qualifiesForTemporaryEntry, Bool.and_eq_true, and_assoc]

example : qualifiesForTemporaryEntry true true true = true := by decide
example : qualifiesForTemporaryEntry true true false = false := by decide
```

</details>

> 第四十二条　违反本条例规定的行为,法律、行政法规和省的地方性法规已有规定的,从其规定。

[第 42 条 · 参照适用既有上位规定 · 查看 Lean 形式化](舟山市网格化服务管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照适用既有上位规定。违反本条例规定的行为已有法律、行政法规或者省地方性法规规定时，从其规定。 -/
def usesExistingHigherGridRules (localViolation nationalStatute administrativeRegulation provincialRegulation : Bool) : Bool :=
  localViolation && (nationalStatute || administrativeRegulation || provincialRegulation)

theorem usesExistingHigherGridRulesIff (localViolation nationalStatute administrativeRegulation provincialRegulation : Bool) :
    usesExistingHigherGridRules localViolation nationalStatute administrativeRegulation provincialRegulation = true ↔
    localViolation = true ∧
      (nationalStatute = true ∨ administrativeRegulation = true ∨ provincialRegulation = true) := by
  simp [usesExistingHigherGridRules, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : usesExistingHigherGridRules true false false true = true := by decide
example : usesExistingHigherGridRules true false false false = false := by decide
example : usesExistingHigherGridRules false true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [舟山市养犬管理条例](原文/舟山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 7 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 9 条 · 明示途径核对](条文补录2701.lean#L12) · [第 10 条 · 并列行为核对](条文补录2301.lean#L12) · [11](舟山市养犬管理条例.lean#L66) · [第 12 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 14 条 · 并列两项任务](条文补录1101.lean#L13) · [第 15 条 · 日数余量](条文补录001.lean#L14) · [第 16 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 社会公开](条文补录1201.lean#L13) · [第 18 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 19 条 · 日数余量](条文补录001.lean#L27) · [第 20 条 · 日数余量](条文补录001.lean#L41) · [第 21 条 · 鼓励事项](条文补录1501.lean#L12) · [第 22 条 · 及时办理](条文补录1201.lean#L26) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 24 条 · 分项义务](条文补录301.lean#L14) · [第 25 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 27 条 · 立即办理](条文补录1201.lean#L39) · [第 28 条 · 并列义务](条文补录401.lean#L15) · [第 29 条 · 条件义务](条文补录401.lean#L28) · [第 30 条 · 条件义务](条文补录401.lean#L41) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 32 条 · 分项义务](条文补录301.lean#L40) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 34 条 · 数量下限](条文补录101.lean#L13) · [第 35 条 · 法律法规转致](条文补录1001.lean#L13) · [第 36 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [37](舟山市养犬管理条例.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L59) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L72) · [第 41 条 · 限期指令核对](条文补录2601.lean#L12) · [第 42 条 · 罚款区间](条文补录001.lean#L86) · [第 43 条 · 罚款区间](条文补录001.lean#L108) · [第 44 条 · 罚款区间](条文补录001.lean#L121) · [第 45 条 · 罚款区间](条文补录001.lean#L134) · [46](舟山市养犬管理条例.lean#L26) · [第 47 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 49 条 · 期限余量](数值规则.lean#L11) · [第 50 条 · 何时开始施行](条文补录14202.lean#L14) |
| [舟山市制定地方性法规条例](原文/舟山市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L38) · [第 6 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 7 条 · 条件义务](条文补录401.lean#L54) · [第 8 条 · 条件义务](条文补录401.lean#L67) · [第 9 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L80) · [第 13 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L26) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 20 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L28) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L93) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [29](舟山市制定地方性法规条例.lean#L11) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 33 条 · 派员职责核对](条文补录2801.lean#L39) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 35 条 · 数量下限](条文补录101.lean#L41) · [第 36 条 · 报告报送要求](条文补录2401.lean#L11) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 38 条 · 条件义务](条文补录401.lean#L106) · [第 39 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 40 条 · 过半数](条文补录101.lean#L54) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 可选决策程序](条文补录3101.lean#L54) · [第 43 条 · 可选办理方式](条文补录3101.lean#L68) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 45 条 · 报告报送要求](条文补录2401.lean#L24) · [第 46 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 47 条 · 及时办理](条文补录1201.lean#L52) · [48](舟山市制定地方性法规条例.lean#L25) · [第 49 条 · 期限余量](数值规则.lean#L24) · [第 50 条 · 清单义务适用](条文补录2001.lean#L13) · [第 51 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 53 条 · 条件义务](条文补录401.lean#L119) · [第 54 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 55 条 · 主体许可行为](条文补录901.lean#L25) · [第 56 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 57 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 58 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 59 条 · 义务](行为规范001.lean#L42) · [第 60 条 · 可选决策程序](条文补录3101.lean#L82) · [第 61 条 · 过半数](条文补录101.lean#L69) · [第 62 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 63 条 · 何时开始施行](条文补录14202.lean#L28) |
| [舟山市国家级海洋特别保护区管理条例](原文/舟山市国家级海洋特别保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 6 条 · 并列义务](条文补录401.lean#L132) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 8 条 · 义务](行为规范001.lean#L49) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 11 条 · 主体许可行为](条文补录901.lean#L38) · [第 12 条 · 报批后两项程序核对](条文补录15001.lean#L12) · [第 13 条 · 禁止行为](条文补录001.lean#L148) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 15 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 16 条 · 规定要求核对](条文补录1401.lean#L13) · [第 17 条 · 规定要求核对](条文补录1401.lean#L26) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [19](舟山市国家级海洋特别保护区管理条例.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L53) · [第 21 条 · 义务](行为规范001.lean#L57) · [第 22 条 · 义务](行为规范001.lean#L61) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 25 条 · 符合要求核对](条文补录3801.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L65) · [第 27 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 28 条 · 义务](行为规范001.lean#L69) · [第 29 条 · 分项义务](条文补录301.lean#L60) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [31](舟山市国家级海洋特别保护区管理条例.lean#L28) · [第 32 条 · 期限余量](数值规则.lean#L37) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 34 条 · 明示途径核对](条文补录2701.lean#L25) · [第 35 条 · 征求职责核对](条文补录2801.lean#L65) · [第 36 条 · 并列三项任务](条文补录1101.lean#L26) · [第 37 条 · 责任转致核对](条文补录3301.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L167) · [第 39 条 · 倍数罚款](条文补录101.lean#L87) · [第 40 条 · 罚款区间](条文补录001.lean#L180) · [第 41 条 · 罚款区间](条文补录001.lean#L195) · [第 42 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 43 条 · 任一情形](条文补录001.lean#L210) · [44](舟山市国家级海洋特别保护区管理条例.lean#L65) · [第 45 条 · 可选行为记录](条文补录9901.lean#L12) · [第 46 条 · 何时开始施行](条文补录14202.lean#L45) |
| [舟山市城市绿化条例](原文/舟山市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L76) · [第 5 条 · 义务](行为规范001.lean#L80) · [第 6 条 · 义务](行为规范001.lean#L84) · [第 7 条 · 规定要求核对](条文补录1401.lean#L39) · [8](舟山市城市绿化条例.lean#L11) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [10](舟山市城市绿化条例.lean#L31) · [第 11 条 · 条件义务](条文补录401.lean#L145) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 13 条 · 义务](行为规范001.lean#L88) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 15 条 · 数量下限](条文补录101.lean#L101) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 17 条 · 并列义务](条文补录401.lean#L158) · [第 18 条 · 可选行为记录](条文补录9901.lean#L31) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 20 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 24 条 · 并列义务](条文补录401.lean#L171) · [第 25 条 · 周期办理](条文补录1201.lean#L65) · [第 26 条 · 禁止](行为规范001.lean#L92) · [第 27 条 · 禁止](行为规范001.lean#L96) · [第 28 条 · 条件义务](条文补录401.lean#L184) · [第 29 条 · 期限余量](数值规则.lean#L56) · [第 30 条 · 工作日数余量](条文补录001.lean#L227) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 32 条 · 禁止行为](条文补录001.lean#L240) · [第 33 条 · 义务](行为规范001.lean#L100) · [第 34 条 · 义务](行为规范001.lean#L104) · [第 35 条 · 法律法规转致](条文补录1001.lean#L26) · [第 36 条 · 罚款区间](条文补录001.lean#L261) · [第 37 条 · 罚款区间](条文补录001.lean#L274) · [第 38 条 · 倍数罚款](条文补录101.lean#L114) · [第 39 条 · 罚款区间](条文补录001.lean#L287) · [第 40 条 · 倍数罚款](条文补录101.lean#L128) · [第 41 条 · 罚款区间](条文补录001.lean#L300) · [第 42 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 43 条 · 何时开始施行](条文补录14202.lean#L59) |
| [舟山市客运出租汽车管理条例](原文/舟山市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 支持事项](条文补录1501.lean#L26) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 10 条 · 条件义务](条文补录401.lean#L197) · [第 11 条 · 标准规范核对](条文补录1401.lean#L52) · [第 12 条 · 列举情形之一](条文补录301.lean#L98) · [第 13 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 14 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [16](舟山市客运出租汽车管理条例.lean#L11) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L111) · [第 22 条 · 组织开展活动](条文补录1701.lean#L51) · [第 23 条 · 工作日数余量](条文补录001.lean#L313) · [第 24 条 · 义务](行为规范001.lean#L115) · [第 25 条 · 义务](行为规范001.lean#L119) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 27 条 · 责任转致核对](条文补录3301.lean#L40) · [第 28 条 · 罚款区间](条文补录001.lean#L326) · [第 29 条 · 罚款区间](数值规则.lean#L75) · [第 30 条 · 罚款区间](条文补录001.lean#L340) · [31](舟山市客运出租汽车管理条例.lean#L45) · [第 32 条 · 何时开始施行](条文补录001.lean#L357) |
| [舟山市居家养老服务促进条例](原文/舟山市居家养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L117) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 8 条 · 按项核对明列职责](条文补录9301.lean#L29) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L46) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 义务](行为规范001.lean#L126) · [12](舟山市居家养老服务促进条例.lean#L11) · [第 13 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [14](舟山市居家养老服务促进条例.lean#L26) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 鼓励事项](条文补录1501.lean#L54) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 21 条 · 义务](行为规范001.lean#L130) · [第 22 条 · 义务](行为规范001.lean#L134) · [第 23 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 鼓励事项](条文补录1501.lean#L82) · [第 26 条 · 义务](行为规范001.lean#L138) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 29 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 33 条 · 会同办理](条文补录1201.lean#L78) · [第 34 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 35 条 · 义务](行为规范001.lean#L142) · [第 36 条 · 支持事项](条文补录1501.lean#L124) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 39 条 · 支持事项](条文补录1501.lean#L138) · [第 40 条 · 支持事项](条文补录1501.lean#L152) · [第 41 条 · 职责分工事项](条文补录801.lean#L41) · [第 42 条 · 义务](行为规范001.lean#L146) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 44 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 45 条 · 义务](行为规范001.lean#L150) · [第 46 条 · 会同办理](条文补录1201.lean#L91) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 48 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 49 条 · 罚款区间](条文补录001.lean#L370) · [第 50 条 · 罚款区间](数值规则.lean#L91) · [第 51 条 · 按项核对择一事由](条文补录9301.lean#L80) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 53 条 · 何时开始施行](条文补录001.lean#L384) |
| [舟山市户外广告和招牌设置管理条例](原文/舟山市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](舟山市户外广告和招牌设置管理条例.lean#L11) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L157) · [第 6 条 · 义务](行为规范001.lean#L161) · [第 7 条 · 并列原则核对](条文补录1401.lean#L65) · [第 8 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 9 条 · 清单义务适用](条文补录2001.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L165) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L169) · [13](舟山市户外广告和招牌设置管理条例.lean#L78) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L41) · [16](舟山市户外广告和招牌设置管理条例.lean#L30) · [第 17 条 · 工作日数余量](条文补录001.lean#L397) · [第 18 条 · 工作日数余量](条文补录001.lean#L411) · [第 19 条 · 数量上限](条文补录101.lean#L142) · [第 20 条 · 条件义务](条文补录401.lean#L210) · [第 21 条 · 工作日数余量](条文补录001.lean#L429) · [第 22 条 · 工作日数余量](条文补录001.lean#L447) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 24 条 · 条件义务](条文补录401.lean#L223) · [第 25 条 · 及时办理](条文补录1201.lean#L104) · [第 26 条 · 工作日数余量](条文补录001.lean#L461) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 28 条 · 期限余量](数值规则.lean#L104) · [第 29 条 · 条件义务](条文补录401.lean#L236) · [第 30 条 · 义务](行为规范001.lean#L173) · [第 31 条 · 法律法规转致](条文补录1001.lean#L39) · [第 32 条 · 罚款区间](条文补录001.lean#L476) · [第 33 条 · 罚款区间](条文补录001.lean#L489) · [第 34 条 · 罚款区间](条文补录001.lean#L502) · [第 35 条 · 罚款区间](条文补录001.lean#L515) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 37 条 · 罚款区间](条文补录001.lean#L529) · [第 38 条 · 罚款区间](条文补录001.lean#L542) · [第 39 条 · 任一情形](条文补录001.lean#L555) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 41 条 · 何时开始施行](条文补录001.lean#L572) |
| [舟山市文明行为促进条例](原文/舟山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L133) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 9 条 · 分项禁止](条文补录301.lean#L149) · [第 10 条 · 分项禁止](条文补录301.lean#L171) · [第 11 条 · 分项禁止](条文补录301.lean#L193) · [第 12 条 · 分项禁止](条文补录301.lean#L215) · [第 13 条 · 分项禁止](条文补录301.lean#L236) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 17 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [18](舟山市文明行为促进条例.lean#L53) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 20 条 · 鼓励事项](条文补录1501.lean#L166) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L64) · [23](舟山市文明行为促进条例.lean#L11) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 并列三项任务](条文补录1101.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L180) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L97) · [28](舟山市文明行为促进条例.lean#L28) · [第 29 条 · 分句条件义务](条文补录601.lean#L40) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 31 条 · 会同分工核对](条文补录4401.lean#L12) · [第 32 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 33 条 · 罚款区间](条文补录001.lean#L585) · [第 34 条 · 罚款区间](数值规则.lean#L117) · [第 35 条 · 罚款区间](条文补录001.lean#L598) · [第 36 条 · 罚款区间](条文补录001.lean#L611) · [第 37 条 · 罚款区间](条文补录001.lean#L624) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 40 条 · 义务](行为规范001.lean#L184) · [第 41 条 · 何时开始施行](条文补录14202.lean#L73) |
| [舟山市普陀山风景名胜区条例](原文/舟山市普陀山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L191) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 6 条 · 义务](行为规范001.lean#L195) · [第 7 条 · 规定要求核对](条文补录1401.lean#L78) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [9](舟山市普陀山风景名胜区条例.lean#L11) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L52) · [13](舟山市普陀山风景名胜区条例.lean#L27) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 16 条 · 义务](行为规范001.lean#L199) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 18 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L63) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 24 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L203) · [第 26 条 · 义务](行为规范001.lean#L207) · [第 27 条 · 义务](行为规范001.lean#L211) · [第 28 条 · 义务](行为规范001.lean#L215) · [第 29 条 · 义务](行为规范001.lean#L219) · [第 30 条 · 义务](行为规范001.lean#L223) · [第 31 条 · 义务](行为规范001.lean#L227) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 34 条 · 制定编制主体](条文补录2201.lean#L12) · [第 35 条 · 按项核对明列禁止](条文补录9301.lean#L131) · [第 36 条 · 义务](行为规范001.lean#L231) · [37](舟山市普陀山风景名胜区条例.lean#L57) · [第 38 条 · 罚款区间](数值规则.lean#L130) · [第 39 条 · 罚款区间](条文补录001.lean#L637) · [第 40 条 · 罚款区间](条文补录001.lean#L650) · [第 41 条 · 履职行为处分核对](条文补录3401.lean#L26) · [42](舟山市普陀山风景名胜区条例.lean#L75) · [第 43 条 · 何时开始施行](条文补录14202.lean#L87) |
| [舟山市海岛民宿业促进条例](原文/舟山市海岛民宿业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](舟山市海岛民宿业促进条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 鼓励事项](条文补录1501.lean#L180) · [7](舟山市海岛民宿业促进条例.lean#L30) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 9 条 · 义务](行为规范001.lean#L238) · [第 10 条 · 支持事项](条文补录1501.lean#L194) · [第 11 条 · 并列两项任务](条文补录1101.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L242) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 义务](行为规范001.lean#L246) · [第 15 条 · 并列两项任务](条文补录1101.lean#L78) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 17 条 · 任一情形](条文补录001.lean#L664) · [第 18 条 · 依法办理主体核对](条文补录5501.lean#L12) · [19](施行日期.lean#L1) |
| [舟山市港口船舶污染物管理条例](原文/舟山市港口船舶污染物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 6 条 · 并列三项任务](条文补录1101.lean#L91) · [第 7 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 10 条 · 鼓励事项](条文补录1501.lean#L208) · [11](舟山市港口船舶污染物管理条例.lean#L58) · [第 12 条 · 规定要求核对](条文补录1401.lean#L104) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 14 条 · 条件义务](条文补录401.lean#L249) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 16 条 · 条件义务](条文补录401.lean#L262) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 规定要求核对](条文补录1401.lean#L117) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 24 条 · 条件义务](条文补录401.lean#L275) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 分句条件义务](条文补录601.lean#L92) · [27](舟山市港口船舶污染物管理条例.lean#L11) · [第 28 条 · 并列义务](条文补录401.lean#L288) · [29](舟山市港口船舶污染物管理条例.lean#L31) · [第 30 条 · 义务](行为规范001.lean#L253) · [第 31 条 · 并列三项任务](条文补录1101.lean#L104) · [第 32 条 · 立即办理](条文补录1201.lean#L143) · [第 33 条 · 法律法规转致](条文补录1001.lean#L65) · [第 34 条 · 罚款区间](数值规则.lean#L143) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L680) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 38 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [39](舟山市港口船舶污染物管理条例.lean#L82) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 41 条 · 何时开始施行](条文补录27401.lean#L14) |
| [舟山市烟花爆竹经营燃放管理规定](原文/舟山市烟花爆竹经营燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b) | 17 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L255) · [第 3 条 · 并列两项任务](条文补录1101.lean#L117) · [4](舟山市烟花爆竹经营燃放管理规定.lean#L58) · [第 5 条 · 义务](行为规范001.lean#L260) · [6](舟山市烟花爆竹经营燃放管理规定.lean#L11) · [7](舟山市烟花爆竹经营燃放管理规定.lean#L81) · [8](舟山市烟花爆竹经营燃放管理规定.lean#L113) · [9](舟山市烟花爆竹经营燃放管理规定.lean#L126) · [第 10 条 · 义务](行为规范001.lean#L264) · [11](舟山市烟花爆竹经营燃放管理规定.lean#L153) · [12](舟山市烟花爆竹经营燃放管理规定.lean#L25) · [13](舟山市烟花爆竹经营燃放管理规定.lean#L170) · [第 14 条 · 责任转致核对](条文补录3301.lean#L68) · [第 15 条 · 罚款区间](数值规则.lean#L156) · [第 16 条 · 罚款区间](条文补录001.lean#L693) · [第 17 条 · 何时开始施行](条文补录14401.lean#L14) |
| [舟山市物业管理条例](原文/舟山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 协助职责核对](条文补录2801.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L271) · [第 8 条 · 义务](行为规范001.lean#L275) · [第 9 条 · 并列原则分项复核](条文补录5901.lean#L86) · [第 10 条 · 及时办理](条文补录1201.lean#L156) · [第 11 条 · 义务](行为规范001.lean#L279) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 组织实施主体](条文补录2201.lean#L25) · [第 15 条 · 公示公开要求](条文补录2401.lean#L37) · [第 16 条 · 日数余量](条文补录001.lean#L706) · [第 17 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 18 条 · 数量下限](条文补录101.lean#L154) · [第 19 条 · 期限余量](数值规则.lean#L169) · [第 20 条 · 并列行为核对](条文补录2301.lean#L54) · [第 21 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 22 条 · 分项义务](条文补录301.lean#L271) · [第 23 条 · 清单义务适用](条文补录2001.lean#L55) · [第 24 条 · 日数余量](条文补录001.lean#L727) · [第 25 条 · 禁止行为](条文补录001.lean#L743) · [第 26 条 · 任一情形](条文补录001.lean#L763) · [第 27 条 · 日数余量](条文补录001.lean#L782) · [第 28 条 · 数量下限](条文补录101.lean#L167) · [29](舟山市物业管理条例.lean#L11) · [第 30 条 · 条件许可行为](条文补录901.lean#L51) · [第 31 条 · 指导职责核对](条文补录2801.lean#L91) · [第 32 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 33 条 · 可选决策程序](条文补录3101.lean#L110) · [第 34 条 · 条件许可行为](条文补录901.lean#L64) · [第 35 条 · 义务](行为规范001.lean#L283) · [第 36 条 · 层级履行核对](条文补录4701.lean#L13) · [第 37 条 · 清单义务适用](条文补录2001.lean#L69) · [第 38 条 · 义务](行为规范001.lean#L287) · [第 39 条 · 提前量](条文补录101.lean#L179) · [第 40 条 · 日数余量](条文补录001.lean#L796) · [第 41 条 · 数量下限](条文补录101.lean#L195) · [第 42 条 · 义务](行为规范001.lean#L291) · [第 43 条 · 禁止行为](条文补录001.lean#L811) · [第 44 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 45 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 46 条 · 条件义务](条文补录401.lean#L301) · [第 47 条 · 同一记录办理事项核对](条文补录14201.lean#L11) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 49 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 50 条 · 分项禁止](条文补录301.lean#L299) · [第 51 条 · 分句条件义务](条文补录601.lean#L118) · [52](舟山市物业管理条例.lean#L29) · [第 53 条 · 分句条件义务](条文补录601.lean#L131) · [第 54 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 55 条 · 条件义务](条文补录401.lean#L314) · [第 56 条 · 必经手续要求](条文补录3501.lean#L13) · [第 57 条 · 日数余量](条文补录001.lean#L828) · [第 58 条 · 义务](行为规范001.lean#L295) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 60 条 · 法律法规转致](条文补录1001.lean#L78) · [第 61 条 · 罚款区间](条文补录001.lean#L842) · [第 62 条 · 任一情形](条文补录001.lean#L857) · [第 63 条 · 罚款区间](条文补录001.lean#L873) · [第 64 条 · 罚款区间](条文补录001.lean#L886) · [第 65 条 · 罚款区间](条文补录001.lean#L899) · [第 66 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 67 条 · 义务](行为规范001.lean#L299) · [第 68 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 69 条 · 何时开始施行](条文补录14202.lean#L101) |
| [舟山市瓶装燃气运输与配送管理规定](原文/舟山市瓶装燃气运输与配送管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L329) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 普遍禁止](条文补录701.lean#L40) · [第 7 条 · 规定要求核对](条文补录1401.lean#L143) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 9 条 · 义务](行为规范001.lean#L306) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L310) · [12](舟山市瓶装燃气运输与配送管理规定.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L143) · [14](舟山市瓶装燃气运输与配送管理规定.lean#L27) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 义务](行为规范001.lean#L314) · [第 17 条 · 分项义务](条文补录301.lean#L345) · [第 18 条 · 并列原则核对](条文补录1401.lean#L156) · [第 19 条 · 条件义务](条文补录401.lean#L327) · [第 20 条 · 义务](行为规范001.lean#L318) · [第 21 条 · 责任转致核对](条文补录3301.lean#L82) · [第 22 条 · 罚款上限](条文补录101.lean#L207) · [第 23 条 · 罚款区间](条文补录001.lean#L913) · [第 24 条 · 罚款区间](数值规则.lean#L183) · [第 25 条 · 任一情形](条文补录001.lean#L928) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 27 条 · 何时开始施行](条文补录14202.lean#L115) |
| [舟山市电梯安全管理条例](原文/舟山市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L325) · [第 7 条 · 鼓励事项](条文补录1501.lean#L222) · [第 8 条 · 义务](行为规范001.lean#L329) · [第 9 条 · 义务](行为规范001.lean#L333) · [第 10 条 · 数量下限](条文补录101.lean#L218) · [第 11 条 · 义务](行为规范001.lean#L337) · [第 12 条 · 禁止行为逐份记录核对](条文补录9101.lean#L102) · [第 13 条 · 条件许可行为](条文补录901.lean#L77) · [第 14 条 · 鼓励事项](条文补录1501.lean#L236) · [第 15 条 · 并列行为核对](条文补录2301.lean#L68) · [第 16 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 19 条 · 日数余量](条文补录001.lean#L944) · [第 20 条 · 日数余量](条文补录001.lean#L958) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 22 条 · 日数余量](条文补录001.lean#L980) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 24 条 · 日数余量](条文补录001.lean#L994) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 26 条 · 条件义务](条文补录401.lean#L340) · [第 27 条 · 工作日数余量](条文补录001.lean#L1008) · [第 28 条 · 义务](行为规范001.lean#L341) · [29](舟山市电梯安全管理条例.lean#L11) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 31 条 · 义务](行为规范001.lean#L345) · [第 32 条 · 义务](行为规范001.lean#L349) · [第 33 条 · 条件义务](条文补录401.lean#L353) · [第 34 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 35 条 · 条件禁止](条文补录401.lean#L366) · [第 36 条 · 禁止行为与对象同案核对](条文补录7601.lean#L188) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 38 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 39 条 · 责任转致核对](条文补录3301.lean#L96) · [第 40 条 · 罚款区间](条文补录001.lean#L1021) · [第 41 条 · 罚款区间](条文补录001.lean#L1038) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 43 条 · 罚款区间](条文补录001.lean#L1053) · [第 44 条 · 罚款区间](条文补录001.lean#L1066) · [第 45 条 · 罚款上限](条文补录101.lean#L230) · [第 46 条 · 罚款区间](条文补录001.lean#L1080) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 48 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 49 条 · 何时开始施行](条文补录001.lean#L1093) |
| [舟山市科技创新促进条例](原文/舟山市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L368) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 鼓励事项](条文补录1501.lean#L250) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 并列两项任务](条文补录1101.lean#L130) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 阶段义务](条文补录501.lean#L93) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 12 条 · 层级履行核对](条文补录4701.lean#L43) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 17 条 · 支持事项](条文补录1501.lean#L264) · [第 18 条 · 鼓励事项](条文补录1501.lean#L278) · [第 19 条 · 加强工作](条文补录1701.lean#L77) · [第 20 条 · 并列三项任务](条文补录1101.lean#L143) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 25 条 · 分句条件义务](条文补录601.lean#L144) · [第 26 条 · 加强工作](条文补录1701.lean#L90) · [27](舟山市科技创新促进条例.lean#L11) · [第 28 条 · 比例下限](条文补录101.lean#L241) · [第 29 条 · 并列三项任务](条文补录1101.lean#L156) · [第 30 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 32 条 · 并列四项任务](条文补录1101.lean#L169) · [第 33 条 · 层级履行核对](条文补录4701.lean#L58) · [第 34 条 · 层级履行核对](条文补录4701.lean#L73) · [第 35 条 · 义务](行为规范001.lean#L356) · [第 36 条 · 并列两项任务](条文补录1101.lean#L182) · [第 37 条 · 并列三项任务](条文补录1101.lean#L195) · [第 38 条 · 逐年办理](条文补录1201.lean#L169) · [第 39 条 · 义务](行为规范001.lean#L360) · [第 40 条 · 并列两项任务](条文补录1101.lean#L208) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 42 条 · 鼓励事项](条文补录1501.lean#L306) · [第 43 条 · 责任转致核对](条文补录3301.lean#L110) · [44](舟山市科技创新促进条例.lean#L35) · [第 45 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 46 条 · 义务](行为规范001.lean#L364) · [第 47 条 · 何时开始施行](条文补录001.lean#L1106) |
| [舟山市网格化服务管理条例](原文/舟山市网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 4 条 · 并列原则核对](条文补录1401.lean#L169) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 支持事项](条文补录1501.lean#L320) · [第 8 条 · 前件合读与选择办理](条文补录15301.lean#L173) · [第 9 条 · 制定编制主体](条文补录2201.lean#L38) · [第 10 条 · 及时办理](条文补录1201.lean#L182) · [第 11 条 · 制定编制主体](条文补录2201.lean#L51) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 13 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [15](舟山市网格化服务管理条例.lean#L59) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L209) · [18](舟山市网格化服务管理条例.lean#L11) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L165) · [第 21 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 23 条 · 会同办理](条文补录1201.lean#L195) · [24](舟山市网格化服务管理条例.lean#L30) · [第 25 条 · 组织活动](条文补录1701.lean#L103) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 27 条 · 主体许可行为](条文补录901.lean#L90) · [第 28 条 · 期限余量](数值规则.lean#L196) · [第 29 条 · 义务](行为规范001.lean#L371) · [第 30 条 · 义务](行为规范001.lean#L375) · [第 31 条 · 义务](行为规范001.lean#L379) · [第 32 条 · 义务限定核对·行为方式](条文补录10001.lean#L54) · [第 33 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L26) · [第 34 条 · 会同办理](条文补录1201.lean#L208) · [第 35 条 · 主体许可行为](条文补录901.lean#L103) · [第 36 条 · 可选办理方式](条文补录3101.lean#L138) · [第 37 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 38 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 39 条 · 主体许可行为](条文补录901.lean#L116) · [第 40 条 · 义务](行为规范001.lean#L383) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [42](舟山市网格化服务管理条例.lean#L88) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 44 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 45 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 46 条 · 何时开始施行](条文补录14202.lean#L129) |
| [舟山市陆源污水间接排放海洋管理规定](原文/舟山市陆源污水间接排放海洋管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340) | 13 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L384) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 办理程度核对](条文补录2501.lean#L104) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 8 条 · 主体许可行为](条文补录901.lean#L129) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 义务](行为规范001.lean#L24) · [第 12 条 · 责任转致核对](条文补录3301.lean#L124) · [第 13 条 · 何时开始施行](条文补录14202.lean#L143) |
| [舟山市人民代表大会常务委员会关于暂时停止实施海钓经营许可的决定](原文/舟山市人民代表大会常务委员会关于暂时停止实施海钓经营许可的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171823938a65ae4) | 待核 | [原文第 26 行](原文/舟山市人民代表大会常务委员会关于暂时停止实施海钓经营许可的决定.md?plain=1#L26) · [节选 · 自公布之日起算](条文节选.lean#L8) |
