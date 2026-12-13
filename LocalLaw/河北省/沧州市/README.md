# 沧州市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 520 / 520 个可计条号，其中 504 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [沧州市公共停车场管理规定](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5)

索引公布日 2022-10-08，施行日 2022-10-15。

> 第十四条　公安机关交通主管部门可以根据道路交通状况依法在幼儿园、学校、医院、公园、住宅小区、公共交通枢纽、公共服务机构等人员聚集区域的道路两侧，设置临停快走区域，用于机动车临时停靠上下乘客。
> 老旧住宅小区、商业街区，旅游景区等停车供需矛盾突出区域，其周边道路具备节假日、夜间等时段性停车条件的，公安机关交通主管部门可以会同城市管理主管部门设置时段性道路停车泊位，并在现场公示停放范围、停放时段等内容。

[第 14 条 · 时段性道路停车泊位的设置条件 · 查看 Lean 形式化](沧州市公共停车场管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 时段性道路停车泊位的设置条件。区域停车供需矛盾突出且周边道路具备时段性停车条件时，交通主管部门可会同城市管理主管部门设置，并在现场公示 -/
def timeSpecificParkingCompliant
    (parkingShortage roadSupportsTimeSpecificParking jointAction postedArea postedHours : Bool) :
    Bool :=
  parkingShortage && roadSupportsTimeSpecificParking && jointAction && postedArea && postedHours

theorem missingTimeSpecificRoadConditions (parkingShortage jointAction postedArea postedHours : Bool) :
    timeSpecificParkingCompliant parkingShortage false jointAction postedArea postedHours =
      false := by
  cases parkingShortage <;> rfl

example : timeSpecificParkingCompliant true true true true true = true := by decide
example : timeSpecificParkingCompliant true true true true false = false := by decide
```

</details>

> 第十七条　开办经营性公共停车场，应当依法办理营业执照、税务登记等相关手续。
> 未按照前款规定办理相关手续的单位和个人，不得开展公共停车场经营性活动。市场监督主管部门依法查处无照经营违法行为。

[第 17 条 · 经营性公共停车场开办手续 · 查看 Lean 形式化](沧州市公共停车场管理规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性公共停车场开办手续。按条文检查营业执照、税务登记和其他相关手续 -/
def commercialParkingFormalitiesComplete
    (businessLicense taxRegistration otherRequiredFormalities : Bool) : Bool :=
  businessLicense && taxRegistration && otherRequiredFormalities

theorem missingBusinessLicenseFails (taxRegistration otherRequiredFormalities : Bool) :
    commercialParkingFormalitiesComplete false taxRegistration otherRequiredFormalities =
      false := by
  rfl

example : commercialParkingFormalitiesComplete true true true = true := by decide
example : commercialParkingFormalitiesComplete true false true = false := by decide
```

</details>

### [沧州市南大港湿地保护规定](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e)

索引公布日 2025-12-02，施行日 2026-01-01。

> 第二条　本规定适用于南大港湿地的保护、利用、修复及相关管理活动。
> 本规定所称南大港湿地是指国务院林业草原主管部门依法列入国家重要湿地名录的南大港国家重要湿地。

[第 2 条 · 适用活动和湿地范围 · 查看 Lean 形式化](沧州市南大港湿地保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用活动和湿地范围。保护、利用、修复及相关管理活动以依法列入国家重要湿地名录的南大港国家重要湿地为范围 -/
inductive WetlandActivity where
  | protection
  | use
  | restoration
  | relatedManagement
  | other

def wetlandRegulationApplies (withinListedNandagang : Bool) :
    WetlandActivity → Bool
  | .protection | .use | .restoration | .relatedManagement => withinListedNandagang
  | .other => false

theorem enumeratedActivitiesWithinListedWetland (withinListedNandagang : Bool) :
    wetlandRegulationApplies withinListedNandagang .protection = withinListedNandagang ∧
    wetlandRegulationApplies withinListedNandagang .use = withinListedNandagang ∧
    wetlandRegulationApplies withinListedNandagang .restoration = withinListedNandagang ∧
    wetlandRegulationApplies withinListedNandagang .relatedManagement = withinListedNandagang := by
  simp [wetlandRegulationApplies]

example : wetlandRegulationApplies true .restoration = true := by decide
example : wetlandRegulationApplies false .relatedManagement = false := by decide
example : wetlandRegulationApplies true .other = false := by decide
```

</details>

> 第十六条　进入南大港湿地参观、旅游的单位和个人，应当自觉遵守湿地的管理规定，爱护公共设施，保护湿地资源。
> 组织无人驾驶航空器在南大港湿地上空实施飞行活动，应当严格遵守法律法规有关规定。公安机关依法查处违规飞行行为。

[第 16 条 · 第一款 · 查看 Lean 形式化](沧州市南大港湿地保护规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。进入湿地参观或旅游的单位和个人，应遵守管理规定、爱护公共设施并保护湿地资源 -/
def visitDutiesApply (entered visiting touring : Bool) : Bool :=
  entered && (visiting || touring)

def visitDutiesSatisfied (managementRules publicFacilities wetlandResources : Bool) : Bool :=
  managementRules && publicFacilities && wetlandResources

def compliesWithVisitParagraph (entered visiting touring managementRules
    publicFacilities wetlandResources : Bool) : Bool :=
  !visitDutiesApply entered visiting touring ||
    visitDutiesSatisfied managementRules publicFacilities wetlandResources

theorem applicableVisitRequiresAllDuties (entered visiting touring rules facilities resources : Bool)
    (h : visitDutiesApply entered visiting touring = true)
    (hComplies : compliesWithVisitParagraph entered visiting touring rules facilities resources = true) :
    rules = true ∧ facilities = true ∧ resources = true := by
  simpa [compliesWithVisitParagraph, visitDutiesSatisfied, h, Bool.and_eq_true, and_assoc] using hComplies

example : compliesWithVisitParagraph true false true true true true = true := by decide
example : compliesWithVisitParagraph true true false true false true = false := by decide
```

</details>

### [沧州市地下水管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78)

索引公布日 2023-12-05，施行日 2024-01-01。

> 第二十二条　禁止通过暗管、渗井、渗坑和机井等排放、倾倒、灌注或者利用无防渗措施的沟渠、坑塘等输送、存贮含有毒有害污染物的废水、污水以及其他废弃物，防止造成地下水污染。

[第 22 条 · 含有毒有害污染物的废弃物与条文禁止条件 · 查看 Lean 形式化](沧州市地下水管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 含有毒有害污染物的废弃物与条文禁止条件。对已确认属于本条所列方式的处置，禁止条件覆盖含有毒有害污染物的废水、污水和其他废弃物。 -/
inductive Art22Material where
  | wastewater | sewage | otherWaste | unrelated

def art22Prohibited (listedConduct harmfulPollutants : Bool) (material : Art22Material) : Bool :=
  match material with
  | .wastewater | .sewage | .otherWaste => listedConduct && harmfulPollutants
  | .unrelated => false

theorem listedConductUsesSameConditionForSewageAndOtherWaste (harmful : Bool) :
    art22Prohibited true harmful .sewage = art22Prohibited true harmful .otherWaste := rfl

example : art22Prohibited true true .wastewater = true := rfl
example : art22Prohibited true false .otherWaste = false := rfl
```

</details>

> 第二十三条　市、县级水行政主管部门应当会同自然资源主管部门在海岸带区域建立海水入侵监测站网，加强对海水入侵的调查和防治。

[第 23 条 · 海岸带海水入侵监测站网 · 查看 Lean 形式化](沧州市地下水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海岸带海水入侵监测站网。市级或县级水行政主管部门应在海岸带会同自然资源主管部门建立监测站网 -/
inductive WaterAuthorityLevel where
  | city | county | other

def coastalNetworkConditions (level : WaterAuthorityLevel)
    (coastalArea withNaturalResources : Bool) : Bool :=
  match level with
  | .city | .county => coastalArea && withNaturalResources
  | .other => false

theorem countyCoastalNetworkMeetsConditions :
    coastalNetworkConditions .county true true = true := rfl

example : coastalNetworkConditions .city true true = true := rfl
example : coastalNetworkConditions .city false true = false := rfl
example : coastalNetworkConditions .county true false = false := rfl
```

</details>

> 第三十一条　本条例下列用语含义是：
> 中深层地热水，是指由地质作用形成的，埋藏深度在200米以下、4000米以内的，温度高于25摄氏度的水资源。按照赋存的地层层位分为明化镇组热储层、馆陶组热储层、基岩热储层。
> 浅层地下水，是指与当地大气降水或地表水体有直接补排关系的地下水，包括潜水及与潜水具有较密切水力联系的承压水，一般埋藏较浅。
> 深层地下水，是指自然状态下，与其他水体水力联系微弱且不可更新或难以更新的地下水，一般埋藏较深。
> 地下水源热泵系统，是指利用地表以下200米以内、温度低于25摄氏度的地下水作为低位热源，利用热泵技术，实现冷热量转移，为使用对象供热（冷）的系统。
> 地下水取水工程，是指地下水取水井及其配套设施，包括水井、集水廊道、集水池、渗渠、注水井以及需要取水的地热能开发利用项目的取水井和回灌井等。
> 地下水超采区，是指地下水实际开采量超过可开采量，引起地下水水位持续下降、引发生态损害和地质灾害的区域。

[第 31 条 · 地下水超采区定义 · 查看 Lean 形式化](沧州市地下水管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水超采区定义。实际开采量超过可开采量并造成地下水位持续下降、生态损害和地质灾害时，构成地下水超采区 -/
def isOverexploitedArea (actual available : Nat)
    (causesPersistentDecline causesEcologicalDamage causesGeologicalDisaster : Bool) : Bool :=
  decide (available < actual) && causesPersistentDecline &&
    causesEcologicalDamage && causesGeologicalDisaster

theorem equalExtractionDoesNotQualify (quantity : Nat) :
    isOverexploitedArea quantity quantity true true true = false := by
  simp [isOverexploitedArea]

example : isOverexploitedArea 101 100 true true true = true := rfl
example : isOverexploitedArea 101 100 true true false = false := rfl
example : isOverexploitedArea 100 100 true true true = false := rfl
```

</details>

### [沧州市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156)

索引公布日 2024-12-03，施行日 2025-01-01。

> 第十七条　市人民政府提请市人民代表大会及其常务委员会会议审议的法规案，应当经市人民政府常务会议或者全体会议讨论通过，并由市长签署。

[第 17 条 · 市人民政府提请审议的法规案 · 查看 Lean 形式化](沧州市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府提请审议的法规案。法规案须经市政府常务会议或全体会议讨论通过，并由市长签署。 -/
def governmentBillSubmissionReady (executiveMeetingApproved plenaryApproved mayorSigned : Bool) : Bool :=
  (executiveMeetingApproved || plenaryApproved) && mayorSigned

theorem unsignedGovernmentBill_fails (executiveMeetingApproved plenaryApproved : Bool) :
    governmentBillSubmissionReady executiveMeetingApproved plenaryApproved false = false := by
  cases executiveMeetingApproved <;> cases plenaryApproved <;> rfl

example : governmentBillSubmissionReady false true true = true := by decide
example : governmentBillSubmissionReady true false false = false := by decide
```

</details>

> 第三十三条　列入常务委员会会议议程的法规案经两次常务委员会会议审议后，需要对有关重大问题进一步研究论证的，经主任会议决定，可以经三次常务委员会会议审议后再交付表决，其审议程序按照第二次审议程序办理。

[第 33 条 · 列入常务委员会会议议程的法规案增加一次审议 · 查看 Lean 形式化](沧州市地方立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入常务委员会会议议程的法规案增加一次审议。已审议两次、重大问题需进一步研究论证且经主任会议决定时，可完成三次审议后再交付表决。 -/
def thirdReadingPermitted (onAgenda : Bool) (completedReadings : Nat)
    (majorIssueNeedsStudy directorsMeetingDecision : Bool) : Bool :=
  onAgenda && (completedReadings == 2) && majorIssueNeedsStudy && directorsMeetingDecision

theorem thirdReadingAtTwoReviews (directorsMeetingDecision : Bool) :
    thirdReadingPermitted true 2 true directorsMeetingDecision = directorsMeetingDecision := rfl

example : thirdReadingPermitted true 2 true true = true := by decide
example : thirdReadingPermitted true 2 true false = false := by decide
example : thirdReadingPermitted true 1 true true = false := by decide
```

</details>

### [沧州市城市公共汽车客运管理规定](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9)

索引公布日 2025-12-01，施行日 2026-01-01。

> 第二条　本规定所称城市公共汽车客运，是指在市、县级人民政府确定的区域内，运用符合国家有关标准和规定的公共汽车和有关系统、设施，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务。

[第 2 条 · 城市公共汽车客运定义 · 查看 Lean 形式化](沧州市城市公共汽车客运管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公共汽车客运定义。同时考虑确定区域、车辆和设施合规、核准运营要求及公众基本出行服务 -/
def cityBusService (designatedArea compliantEquipment approvedOperations publicBasicService : Bool) : Bool :=
  designatedArea && compliantEquipment && approvedOperations && publicBasicService

theorem busServiceDefinitionIff (area equipment operations service : Bool) :
    cityBusService area equipment operations service = true ↔
      area = true ∧ equipment = true ∧ operations = true ∧ service = true := by
  cases area <;> cases equipment <;> cases operations <;> cases service <;> decide

example : cityBusService true true true true = true := by decide
example : cityBusService true true false true = false := by decide
```

</details>

> 第十九条　乘客应当遵守下列规定：
> （一）听从驾驶员的指引，排队等车、按序乘车，按规定支付乘车费；
> （二）不得携带易燃、易爆、剧毒、管制刀具等危险品乘车，应当配合做好安检工作；
> （三）不得有强行上下车、抢夺方向盘、殴打驾驶员等干扰正常工作，影响行车安全的行为；
> （四）不得在车内吸烟、随地吐痰或者向车内外丢弃纸屑、果皮等物品；
> （五）除导盲犬等残障人士的扶助犬外，不得携带其他宠物乘车；
> （六）不得擅自操作、破坏车辆以及相关设施、设备；
> （七）不得在车内从事营销、行乞以及散发宣传品等活动；
> （八）学龄前儿童以及不能辨认或者不能控制自己行为的人，应当在看护人的陪护下乘车；
> （九）法律、法规规定的其他事项。

[第 19 条 · 第五项扶助犬例外 · 查看 Lean 形式化](沧州市城市公共汽车客运管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项扶助犬例外。宠物乘车限制对残障人士的扶助犬设例外 -/
def petRestricted (hasPet assistanceDog : Bool) : Bool :=
  hasPet && !assistanceDog

theorem petRestrictionIff (hasPet assistanceDog : Bool) :
    petRestricted hasPet assistanceDog = true ↔
      hasPet = true ∧ assistanceDog = false := by
  cases hasPet <;> cases assistanceDog <;> decide

example : petRestricted true false = true := by decide
example : petRestricted true true = false := by decide
```

</details>

> 第二十四条　本规定自2026年1月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [沧州市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26)

索引公布日 2020-10-01，施行日 2021-01-01。

> 第八条　产生建筑垃圾的建设单位、施工单位或者建筑垃圾运输单位应当向行政审批主管部门提出城市建筑垃圾处置申请，获得核准后方可处置。

[第 8 条 · 城市建筑垃圾处置核准 · 查看 Lean 形式化](沧州市城市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建筑垃圾处置核准。产生建筑垃圾的建设单位、施工单位或者建筑垃圾运输单位向行政审批主管部门申请，获得核准后方可处置。 -/
inductive DisposalApplicant where
  | projectOwner
  | contractor
  | wasteCarrier

def disposalApprovalMet (applicant : DisposalApplicant) (approved : Bool) : Bool :=
  match applicant with
  | .projectOwner | .contractor | .wasteCarrier => approved

theorem CoveredDisposalRequiresApproval (applicant : DisposalApplicant) :
    disposalApprovalMet applicant false = false := by
  cases applicant <;> rfl

example : disposalApprovalMet .wasteCarrier true = true := by decide
example : disposalApprovalMet .contractor false = false := by decide
```

</details>

> 第十四条　任何单位和个人不得在下列区域设置建筑垃圾消纳处置场所：
> （一）自然保护区、风景名胜区；
> （二）基本农田和生态公益林地；
> （三）河流、湖泊、水库、渠道等保护范围；
> （四）地下水集中供水水源地及补给区；
> （五）泄洪道及其周边区域；
> （六）法律、法规规定的其他区域。

[第 14 条 · 建筑垃圾消纳处置场所的禁设区域 · 查看 Lean 形式化](沧州市城市建筑垃圾管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾消纳处置场所的禁设区域。单位和个人均不得在六类法定区域内设置建筑垃圾消纳处置场所。 -/
def disposalSiteBarred (reserve agricultural water groundwater flood otherLegal : Bool) : Bool :=
  reserve || agricultural || water || groundwater || flood || otherLegal

theorem AnyProtectedZoneBarsFacility
    (reserve agricultural water groundwater flood otherLegal : Bool) :
    disposalSiteBarred reserve agricultural water groundwater flood otherLegal = true ↔
      reserve = true ∨ agricultural = true ∨ water = true ∨ groundwater = true ∨
        flood = true ∨ otherLegal = true := by
  cases reserve <;> cases agricultural <;> cases water <;> cases groundwater <;>
    cases flood <;> cases otherLegal <;> decide

example : disposalSiteBarred false false false true false false = true := by decide
example : disposalSiteBarred false false false false false false = false := by decide
```

</details>

### [沧州市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00)

索引公布日 2018-03-29，施行日 2018-06-01。

> 第三十条　市、县（市、区）城市绿化行政主管部门进行监督检查时，可以要求有关单位和个人提供与监督事项有关的文件、资料，并就监督事项涉及的问题作出解释和说明，可以根据需要进入现场进行勘测，责令有关单位和人员停止实施违法行为。

[第 30 条 · 监督检查中的文件、资料要求 · 查看 Lean 形式化](沧州市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查中的文件、资料要求。市、县（市、区）城市绿化行政主管部门开展监督检查时，可以要求有关单位或个人提供与监督事项有关的文件、资料 -/
def mayRequestInspectionRecords (competentAuthority inspectionUnderway relevantParty
    recordsRelatedToSubject : Bool) : Bool :=
  competentAuthority && inspectionUnderway && relevantParty && recordsRelatedToSubject

theorem unrelatedRecordsOutsideInspectionAuthority
    (competentAuthority inspectionUnderway relevantParty : Bool) :
    mayRequestInspectionRecords competentAuthority inspectionUnderway relevantParty false =
      false := by
  simp [mayRequestInspectionRecords]

example : mayRequestInspectionRecords true true true true = true := rfl
example : mayRequestInspectionRecords true true true false = false := rfl
```

</details>

> 第三十三条　违反本条例第十六条规定的，责令限期完成；逾期未完成的，由城市绿化行政执法部门处未完成绿化建设面积投资额两倍的罚款。

[第 33 条 · 限期完成和逾期未完成的罚款 · 查看 Lean 形式化](沧州市城市绿化管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期完成和逾期未完成的罚款。违反第十六条的责令限期完成。逾期仍未完成的，城市绿化行政执法部门处未完成绿化建设面积投资额两倍的罚款 -/
def greeningCorrectionRequired (violatedArticle16 : Bool) : Bool :=
  violatedArticle16

def greeningFine (violatedArticle16 pastDeadline incomplete : Bool)
    (unfinishedInvestment : Nat) : Option Nat :=
  if greeningCorrectionRequired violatedArticle16 && pastDeadline && incomplete then
    some (2 * unfinishedInvestment)
  else none

theorem lateNoncompletionFineIsTwiceInvestment (unfinishedInvestment : Nat) :
    greeningFine true true true unfinishedInvestment = some (2 * unfinishedInvestment) := rfl

example : greeningFine true true true 500 = some 1000 := rfl
example : greeningFine true false true 500 = none := rfl
example : greeningFine true true false 500 = none := rfl
```

</details>

### [沧州市大气污染防治若干规定](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0)

索引公布日 2021-04-01，施行日 2021-05-01。

> 第六条　生物质锅炉应当符合国家和省的有关标准，应当使用符合有关标准的生物质燃料，禁止掺杂燃烧煤炭或者其他产生有毒有害烟尘、恶臭气体的物质。

[第 6 条 · 锅炉和燃料合规要求 · 查看 Lean 形式化](沧州市大气污染防治若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 锅炉和燃料合规要求。对生物质锅炉分别核对国家和省标准、燃料标准及禁止掺杂的要求 -/
def boilerCompliance
    (nationalStandard provincialStandard fuelStandard noProhibitedMixture : Bool) : Prop :=
  nationalStandard = true ∧ provincialStandard = true ∧
    fuelStandard = true ∧ noProhibitedMixture = true

theorem boilerCompliance_provincialAndFuelStandards
    {national provincial fuel noMixture : Bool}
    (h : boilerCompliance national provincial fuel noMixture) :
    provincial = true ∧ fuel = true :=
  ⟨h.2.1, h.2.2.1⟩

example : boilerCompliance true true true true := by
  unfold boilerCompliance
  decide

example : ¬ boilerCompliance true false true true := by
  unfold boilerCompliance
  decide
```

</details>

> 第十二条　大气污染物重点排放单位根据市、县级人民政府制定的重污染天气应急预案编制重污染天气应急响应操作方案，执行重污染天气应急减排措施。

[第 12 条 · 重点排放单位预案衔接和履行义务 · 查看 Lean 形式化](沧州市大气污染防治若干规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点排放单位预案衔接和履行义务。重点排放单位应当依据政府预案编制响应方案并执行应急减排措施 -/
def responseCompliance (keyEmitter planBasedOnGovernment measuresExecuted : Bool) : Prop :=
  keyEmitter = true → planBasedOnGovernment = true ∧ measuresExecuted = true

theorem responseCompliance_requiresExecution {plan : Bool} :
    ¬ responseCompliance true plan false := by
  intro h
  exact Bool.noConfusion (h rfl).2

example : responseCompliance true true true := by
  unfold responseCompliance
  decide

example : ¬ responseCompliance true true false := by
  unfold responseCompliance
  decide
```

</details>

### [沧州市大运河文化遗产保护若干规定](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e)

索引公布日 2022-06-02，施行日 2022-08-01。

> 第六条　市大运河文化带建设主管部门按照本规定和市人民政府的授权，具体负责统筹协调沧州大运河文化保护传承利用工作，组织推进大运河文化带建设。
> 大运河沿线县（市、区）人民政府应当确定本辖区内的大运河文化带建设主管部门，具体负责综合协调和组织推进大运河文化带建设相关工作。

[第 6 条 · 第二款沿线县级大运河文化带建设主管部门 · 查看 Lean 形式化](沧州市大运河文化遗产保护若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款沿线县级大运河文化带建设主管部门。沿线县级人民政府须确定辖区主管部门，主管部门具体负责综合协调和组织推进建设。 -/
def CountyAgencyArrangement (alongCanal designated coordinates advances : Bool) : Prop :=
  alongCanal = true → designated = true ∧ coordinates = true ∧ advances = true

theorem countyAgencyMustHandleBothFunctions
    (coordinates advances : Bool) :
    CountyAgencyArrangement true true coordinates advances ↔
      coordinates = true ∧ advances = true := by
  simp [CountyAgencyArrangement]

example : CountyAgencyArrangement true true true true := by
  simp [CountyAgencyArrangement]

example : ¬ CountyAgencyArrangement true true true false := by
  simp [CountyAgencyArrangement]
```

</details>

> 第十九条　在大运河文化遗产保护范围内，除依法开展下列工程建设外，不得进行其他建设：
> （一）大运河文化遗产保护和展示、历史文化街区整治、景观维护、环境整治工程；
> （二）防洪排涝、清淤疏浚、堤顶道路、水利工程设施的维护，水文水质监测设施、气象监测设施工程；
> （三）航道和码头设施、跨河桥梁和隧道、水上交通安全设施工程，管线设施工程；
> （四）居民住宅修缮。

[第 19 条 · 保护范围内的建设限制及第（四）项 · 查看 Lean 形式化](沧州市大运河文化遗产保护若干规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内的建设限制及第（四）项。保护范围内原则上禁止建设，依法进行的居民住宅修缮属于列明例外。 -/
def ProtectedAreaConstructionBar
    (inProtectedArea coveredByFirstThree residentialRepair lawful : Bool) : Prop :=
  inProtectedArea = true ∧
    ¬ ((coveredByFirstThree = true ∨ residentialRepair = true) ∧ lawful = true)

theorem homeRepairExceptionRequiresLawfulWork (residentialRepair lawful : Bool) :
    ProtectedAreaConstructionBar true false residentialRepair lawful ↔
      ¬ (residentialRepair = true ∧ lawful = true) := by
  simp [ProtectedAreaConstructionBar]

example : ProtectedAreaConstructionBar true false true false := by
  simp [ProtectedAreaConstructionBar]

example : ¬ ProtectedAreaConstructionBar true false true true := by
  simp [ProtectedAreaConstructionBar]
```

</details>

### [沧州市快递条例](https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026)

索引公布日 2019-09-28，施行日 2020-01-01。

> 第七条　快递机动车辆属于民生保障车辆。
> 经市邮政管理部门统一编号和标识的快递机动车辆，由公安机关交通管理部门颁发通行证，允许其在重污染天气应急响应时，不受车号限行限制。
> 市邮政管理部门应当会同市公安机关交通管理部门和市交通运输管理部门加强对专用电动三轮车等各类快递服务车辆的管理，并制定管理办法。

[第 7 条 · 快递机动车辆在重污染天气应急响应时的车号限行豁免 · 查看 Lean 形式化](沧州市快递条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 快递机动车辆在重污染天气应急响应时的车号限行豁免。经市邮政管理部门统一编号和标识，由公安机关交通管理部门颁发通行证后，适用应急响应期间的车号限行豁免 -/
def deliveryNumberRestrictionExemption (expressMotorVehicle numbered marked permitted responseActive : Bool) : Bool :=
  expressMotorVehicle && numbered && marked && permitted && responseActive

theorem permitRequiredDuringResponse :
    deliveryNumberRestrictionExemption true true true false true = false := by
  decide

example : deliveryNumberRestrictionExemption true true true true true = true := by decide
example : deliveryNumberRestrictionExemption true true false true true = false := by decide
```

</details>

> 第十五条　快递企业按照服务时限和投递范围实行两次免费投递。因企业内部误收投递范围以外的快件所产生的转投费用，不得由寄件人或者收件人承担。
> 因收件人或者代收人原因，经两次免费投递后尚未投交的快件，收件人仍需投递的，快递企业可以额外收取投递费用，但应当事先告知收件人收费标准。

[第 15 条 · 两次免费投递后向收件人额外收取投递费用 · 查看 Lean 形式化](沧州市快递条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两次免费投递后向收件人额外收取投递费用。因收件人或者代收人原因，两次免费投递后仍未投交，收件人仍需投递且事先告知收费标准时，企业可以额外收取投递费用 -/
def eligibleForExtraDeliveryFee (freeAttempts : Nat)
    (recipientCause agentCause undelivered stillRequested feeDisclosed : Bool) : Bool :=
  decide (2 ≤ freeAttempts) && (recipientCause || agentCause) &&
    undelivered && stillRequested && feeDisclosed

theorem completedDeliveryBarsExtraFee (freeAttempts : Nat) (recipientCause agentCause : Bool) :
    eligibleForExtraDeliveryFee freeAttempts recipientCause agentCause false true true = false := by
  simp [eligibleForExtraDeliveryFee]

example : eligibleForExtraDeliveryFee 2 false true true true true = true := by decide
example : eligibleForExtraDeliveryFee 2 true false true true false = false := by decide
example : eligibleForExtraDeliveryFee 1 true false true true true = false := by decide
```

</details>

### [沧州市排水与污水处理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59)

索引公布日 2022-12-08，施行日 2023-01-01。

> 第八条　新建、改建、扩建建设工程应当按照排水与污水处理、海绵城市等专项规划和相关设计规范，预留排水与污水处理设施建设空间，配套设计、建设排水与污水处理设施。
> 经规划确定的排水与污水处理设施建设用地，未经法定程序不得擅自改变用途。

[第 8 条 · 规划排水用地用途变更 · 查看 Lean 形式化](沧州市排水与污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划排水用地用途变更。规划确定的设施建设用地，未经法定程序不得擅自改变用途 -/
def unauthorizedLandUseChange (designated changed lawfulProcedure : Bool) : Bool :=
  designated && changed && !lawfulProcedure

theorem lawfulProcedureClearsSpecificProhibition (designated changed : Bool) :
    unauthorizedLandUseChange designated changed true = false := by
  simp [unauthorizedLandUseChange]

example : unauthorizedLandUseChange true true false = true := by decide
example : unauthorizedLandUseChange false true false = false := by decide
```

</details>

> 第十一条　城镇排水管网覆盖和具备条件的临近区域的农村，应当建设完善排水设施并将其接入城镇排水管网；远离城镇排水管网的区域，应相对集中建设污水收集设施或者污水处理设施，或者采取分散收集、统一管理等方式对污水进行集中处置，防止造成环境污染。

[第 11 条 · 农村排水设施完善与接网 · 查看 Lean 形式化](沧州市排水与污水处理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村排水设施完善与接网。城镇管网已覆盖的农村与具备条件的临近农村纳入完善设施及接网要求 -/
def ruralNetworkConnectionRequired (rural covered nearby suitable : Bool) : Bool :=
  rural && (covered || (nearby && suitable))

theorem nearbyUncoveredDependsOnConditions (suitable : Bool) :
    ruralNetworkConnectionRequired true false true suitable = suitable := by
  rfl

example : ruralNetworkConnectionRequired true true false false = true := by decide
example : ruralNetworkConnectionRequired true false true false = false := by decide
```

</details>

### [沧州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44)

索引公布日 2021-11-26，施行日 2021-12-01。

> 第十条　公民不得实施下列不文明行为：
> （一）酗酒滋事；
> （二）从建筑物、构筑物、车窗内向外抛掷物品；
> （三）饲养宠物不遵守相关法律法规，干扰他人生活；
> （四）开展娱乐、健身、宣传、经营、婚丧喜庆等活动时，违反规定使用场地、设施或电子视听产品、音响器材，噪声值超过社会生活环境噪声排放标准；
> （五）每日早七点之前、中午十二点至下午两点、晚七点之后，在已竣工交付使用的居民住宅楼、商住综合楼内进行产生环境噪声污染的装修活动；
> （六）在医院、学校等公共场所扰乱正常秩序，聚众闹事、侮辱、恐吓、谩骂、威胁、殴打医务人员、教职工或其他工作人员；
> （七）在禁止吸烟的场所（区域）吸烟；
> （八）擅自遮挡、毁损、移动、拆除、盗窃公共座椅、健身器材、地名标志等公共设施；
> （九）在公共场所、城市道路、市政公用设施、树木等非法张贴、涂写、刻画及挂置宣传物品，乱发小广告、传单；
> （十）违反规定燃放烟花爆竹，在禁止的区域内焚烧生产、生活垃圾或露天烧烤；
> （十一）在城市建成区河道、湖泊、水库以及其他景观水体内洗涤、游泳；
> （十二）不遵守乘车秩序，干扰驾驶人安全驾驶；
> （十三）在驾驶机动车时违反规定接打电话、浏览电子设备、使用远光灯、鸣笛、变更车道；
> （十四）违反规定占用无障碍停车位；
> （十五）出租车拒载、甩客，载客时故意绕道行驶，在火车站、长途客运站出口、景区景点等人流密集地区喊站揽客；
> （十六）其他法律法规规定的不文明行为。

[第 10 条 · 第五项所列装修活动的明确时段内部 · 查看 Lean 形式化](沧州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项所列装修活动的明确时段内部。在已竣工交付的居民住宅楼或商住综合楼内，明确时段内部产生环境噪声污染的装修满足本项禁止条件 -/
inductive RenovationBuilding where
  | residential
  | mixedCommercialResidential
  | other

def protectedRenovationBuilding : RenovationBuilding → Bool
  | .residential | .mixedCommercialResidential => true
  | .other => false

-- 从午夜起计分钟，限同一日；只涵盖明确处于所列时段内部的时间。
def withinArticle10RenovationHours (minute : Nat) : Bool :=
  decide (minute < 1440 ∧
    (minute < 420 ∨ (720 < minute ∧ minute < 840) ∨ 1140 < minute))

def renovationInProhibitedInterior
    (building : RenovationBuilding) (completedAndDelivered causesNoisePollution : Bool)
    (minute : Nat) : Bool :=
  protectedRenovationBuilding building && completedAndDelivered && causesNoisePollution &&
    withinArticle10RenovationHours minute

theorem pollutingRenovationBeforeSevenMeetsProhibitionConditions
    (building : RenovationBuilding) (minute : Nat)
    (protectedBuilding : protectedRenovationBuilding building = true)
    (beforeSeven : minute < 420) :
    renovationInProhibitedInterior building true true minute = true := by
  have sameDay : minute < 1440 := by omega
  simp [renovationInProhibitedInterior, withinArticle10RenovationHours,
    protectedBuilding, sameDay, beforeSeven]

example : renovationInProhibitedInterior .mixedCommercialResidential true true 780 = true := by
  decide
example : renovationInProhibitedInterior .residential false true 390 = false := by decide
example : renovationInProhibitedInterior .residential true true 960 = false := by decide
```

</details>

> 第二十三条　公民违反本条例的规定实施不文明行为，情节严重、社会影响恶劣的，有关行政执法部门可以向其所在单位、居住社区通报或者采取适当方式、在适当范围和时限内向社会公布其行为事实、证据等信息，但涉及国家秘密、商业秘密、个人隐私的信息及未成年人的个人信息除外。

[第 23 条 · 向社会公布的门槛和信息排除项 · 查看 Lean 形式化](沧州市文明行为促进条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向社会公布的门槛和信息排除项。有关执法部门向社会公布须有违反本条例的行为、严重情节、恶劣社会影响和适当的方式、范围及时限。四类受保护信息排除 -/
def publicDisclosureMeetsArticle23Conditions
    (relevantEnforcementAgency violatesOrdinance seriousFlag adverseSocialImpact
      suitableMethod suitableScope suitableDuration
      stateSecret tradeSecret personalPrivacy minorsPersonalInformation : Bool) : Bool :=
  relevantEnforcementAgency && violatesOrdinance && seriousFlag && adverseSocialImpact &&
    suitableMethod && suitableScope && suitableDuration &&
    !(stateSecret || tradeSecret || personalPrivacy || minorsPersonalInformation)

theorem minorsPersonalInformationExcludedFromPublicDisclosure
    (agency violation seriousFlag adverseImpact method scope duration state trade privacy : Bool) :
    publicDisclosureMeetsArticle23Conditions agency violation seriousFlag adverseImpact
      method scope duration state trade privacy true = false := by
  simp [publicDisclosureMeetsArticle23Conditions]

example : publicDisclosureMeetsArticle23Conditions true true true true
    true true true false false false false = true := by decide
example : publicDisclosureMeetsArticle23Conditions true true true true
    true true true false false false true = false := by decide
example : publicDisclosureMeetsArticle23Conditions true true false true
    true true true false false false false = false := by decide
```

</details>

### [沧州市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573)

索引公布日 2024-06-03，施行日 2024-07-01。

> 第五条　市、县级爱国卫生运动委员会（以下简称爱卫会），在同级人民政府领导下，负责组织协调本行政区域内的爱国卫生工作。爱卫会办公室设在同级卫生健康主管部门，承担爱卫会日常工作。
> 爱卫会由同级人民政府的卫生健康、城市管理综合执法、市场监督管理、农业农村、住房和城乡建设、生态环境、烟草专卖、教育、体育、广播电视等主管部门和相关单位组成，具体成员单位及职责分工由同级人民政府确定，实行动态管理。

[第 5 条 · 成员及职责分工 · 查看 Lean 形式化](沧州市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成员及职责分工。市、县级爱卫会成员单位及职责分工由同级人民政府确定 -/
inductive Article5Level where
  | city
  | county
  deriving DecidableEq

def article5AllocatingGovernment (committee government : Article5Level) : Bool :=
  decide (government = committee)

theorem article5_allocatingGovernment_iff (committee government : Article5Level) :
    article5AllocatingGovernment committee government = true ↔ government = committee := by
  simp [article5AllocatingGovernment]

example : article5AllocatingGovernment .county .county = true := by decide
example : article5AllocatingGovernment .county .city = false := by decide
```

</details>

> 第七条　每年四月为本市爱国卫生月，集中开展健康知识科普、病媒生物防制等群众性爱国卫生活动，宣传和普及爱国卫生知识。

[第 7 条 · 爱国卫生月及健康知识科普 · 查看 Lean 形式化](沧州市爱国卫生条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生月及健康知识科普。每年四月为本市爱国卫生月，集中开展健康知识科普。 -/
def art7HealthMonth (month : Nat) : Bool :=
  month == 4

def monthEducationRecorded (month : Nat) (publicEducation knowledgeOutreach : Bool) : Bool :=
  art7HealthMonth month && publicEducation && knowledgeOutreach
example : monthEducationRecorded 4 true true = true := rfl
example : monthEducationRecorded 4 false true = false := rfl
example : monthEducationRecorded 5 true true = false := rfl

theorem aprilIsHealthMonth : art7HealthMonth 4 = true := rfl

example : art7HealthMonth 4 = true := rfl
example : art7HealthMonth 5 = false := rfl
```

</details>

> 第八条　任何单位和个人有权对违反本条例规定的行为进行制止、举报和投诉。
> 爱卫会及其成员单位应当公开举报、投诉方式，对举报、投诉事项及时调查处理和反馈，并为举报人、投诉人保密。

[第 8 条 · 举报投诉的办理义务 · 查看 Lean 形式化](沧州市爱国卫生条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉的办理义务。爱卫会及成员单位须公开方式，及时调查处理和反馈，并为举报人和投诉人保密 -/
def article8HandlingCompliant (methodsPublished hasReportOrComplaint
    timelyInvestigationAndHandling timelyFeedback identityProtected : Bool) : Bool :=
  methodsPublished &&
    (!hasReportOrComplaint ||
      (timelyInvestigationAndHandling && timelyFeedback && identityProtected))

theorem article8_handling_requiresFeedbackAndConfidentiality
    (methodsPublished timelyInvestigationAndHandling timelyFeedback identityProtected : Bool)
    (h : article8HandlingCompliant methodsPublished true
      timelyInvestigationAndHandling timelyFeedback identityProtected = true) :
    timelyFeedback = true ∧ identityProtected = true := by
  simp [article8HandlingCompliant] at h
  exact ⟨h.2.1.2, h.2.2⟩

example : article8HandlingCompliant true true true true true = true := by decide
example : article8HandlingCompliant true true true true false = false := by decide
```

</details>

> 第三十二条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传播给人的蚊、蝇、蟑螂、鼠和省级以上爱卫会规定的其他病媒生物。

[第 32 条 · 省级以上爱卫会规定的其他类别 · 查看 Lean 形式化](沧州市爱国卫生条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级以上爱卫会规定的其他类别。对列举之外的候选类别，以是否有省级以上爱卫会的规定作为行政认定条件。 -/
inductive Art32Committee where
  | county | city | province | national

def art32OtherCategoryDesignated (committee : Art32Committee) (designated : Bool) : Bool :=
  match committee with
  | .province | .national => designated
  | .county | .city => false

theorem cityCommitteeBelowThreshold (designated : Bool) :
    art32OtherCategoryDesignated .city designated = false := rfl

example : art32OtherCategoryDesignated .province true = true := rfl
example : art32OtherCategoryDesignated .national false = false := rfl
```

</details>

### [沧州市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1)

国家库镜像公布日 2024-12-05，施行日 2025-01-01。

> 第十四条　人员密集公共场所和住宅小区的电梯应当配备视频监控设施，视频监控内容应当至少保存三个月。

[第 14 条 · 适用场所及录像留存期限 · 查看 Lean 形式化](沧州市电梯安全条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用场所及录像留存期限。人员密集公共场所和住宅小区的电梯适用至少三个月的留存下限。 -/
def art14RetentionShortfall
    (crowdedPublicPlace residentialCompound : Bool) (retainedMonths : Nat) : Bool :=
  (crowdedPublicPlace || residentialCompound) && decide (retainedMonths < 3)

theorem threeMonthsMeetsRetentionMinimum (crowded residential : Bool) :
    art14RetentionShortfall crowded residential 3 = false := by
  cases crowded <;> cases residential <;> rfl

example : art14RetentionShortfall false true 2 = true := rfl
example : art14RetentionShortfall true false 3 = false := rfl
example : art14RetentionShortfall false false 2 = false := rfl
```

</details>

> 第十五条　电梯使用单位是电梯使用安全的责任单位，其主要负责人是电梯使用安全的第一责任人，对电梯的安全工作全面负责。

[第 15 条 · 电梯使用安全的责任分配 · 查看 Lean 形式化](沧州市电梯安全条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯使用安全的责任分配。使用单位是责任单位，其主要负责人是第一责任人并对安全工作全面负责。 -/
inductive Art15Role where
  | useUnit | headOfUseUnit | other

def art15ResponsibleUnit : Art15Role → Bool
  | .useUnit => true
  | _ => false

def art15PrimaryResponsiblePerson : Art15Role → Bool
  | .headOfUseUnit => true
  | _ => false

theorem useUnitHeadHasPrimaryResponsibility :
    art15PrimaryResponsiblePerson .headOfUseUnit = true := rfl

example : art15ResponsibleUnit .useUnit = true := rfl
example : art15PrimaryResponsiblePerson .other = false := rfl
```

</details>

> 第三十六条　除不可抗力外，电梯维护保养单位接到电梯困人故障报告后，应当在三十分钟内赶到现场实施救援，救援结束后应当及时做好记录，并对电梯进行检修，排除故障后，方可继续使用。

[第 36 条 · 维护保养人员到场时限 · 查看 Lean 形式化](沧州市电梯安全条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide

def result (forceMajeure : Bool) (sec : Nat) : Option Bool :=
  if forceMajeure then none else some (decide (sec ≤ 1800))

example : result true 1801 = none ∧ result false 1801 = some false := by decide
```

</details>

### [沧州市禁止燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987)

索引公布日 2020-12-03，施行日 2021-01-01。

> 第四条　本市行政区域内，下列地点禁止燃放烟花爆竹：
> （一）机关、事业单位办公场所；
> （二）文物保护单位、公共文化设施；
> （三）车站、码头、飞机场等交通枢纽，高速公路、隧道、高架路、立交桥，轨道交通设施以及铁路线路安全保护区内；
> （四）易燃易爆危险物品生产、储存场所；
> （五）输变电设施安全保护区内；
> （六）医疗机构、养老机构、幼儿园、学校、福利院、殡仪馆；
> （七）森林、公共绿地等重点防火区，大中型水库管理区、饮用水水源保护区；
> （八）商场、集贸市场、风景名胜区、公园等人员密集场所；
> （九）市、县级人民政府规定的其他地点。
> 前款所列地点，市、县级人民政府应当组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。

[第 4 条 · 办公场所与公共文化设施的禁放规则及警示标识 · 查看 Lean 形式化](沧州市禁止燃放烟花爆竹规定.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办公场所与公共文化设施的禁放规则及警示标识。机关和事业单位办公场所、文物保护单位和公共文化设施属于禁放地点；市、县级人民政府组织设置统一警示标识。 -/
inductive Art4Site where
  | governmentOffice | publicInstitutionOffice | protectedCulturalSite
  | publicCultureFacility | other
  deriving DecidableEq

def art4ListedSite : Art4Site → Bool
  | .governmentOffice | .publicInstitutionOffice
  | .protectedCulturalSite | .publicCultureFacility => true
  | .other => false

def art4UniformSignDue (withinCity otherStatutorySite : Bool) (site : Art4Site) : Bool :=
  withinCity && (art4ListedSite site || otherStatutorySite)

theorem publicCultureSiteIsProhibited :
    art4ListedSite .publicCultureFacility = true := rfl

example : art4UniformSignDue true false .governmentOffice = true := rfl
example : art4UniformSignDue false false .governmentOffice = false := rfl
```

</details>

> 第六条　市、县级人民政府负责统筹协调禁止燃放烟花爆竹工作。
> 乡（镇）人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治安综合治理范围，加强组织协调和指导监督。
> 市、县、乡级人民政府应当将禁止燃放烟花爆竹的相关经费列入同级财政预算。

[第 6 条 · 第三款经费列入同级财政预算义务 · 查看 Lean 形式化](沧州市禁止燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款经费列入同级财政预算义务。按人民政府层级及经费用途判断第三款预算义务。 -/
inductive BudgetAuthority where
  | city | county | township | subdistrict

def relatedFundingBudgetRequired (authority : BudgetAuthority) (relatedFunding : Bool) : Bool :=
  match authority with
  | .city | .county | .township => relatedFunding
  | .subdistrict => false

theorem relatedFundingAtGovernmentLevels :
    relatedFundingBudgetRequired .city true = true ∧
    relatedFundingBudgetRequired .county true = true ∧
    relatedFundingBudgetRequired .township true = true := by decide

example : relatedFundingBudgetRequired .township true = true := by decide
example : relatedFundingBudgetRequired .subdistrict true = false := by decide
example : relatedFundingBudgetRequired .county false = false := by decide
```

</details>

> 第十一条　任何单位和个人对违法燃放烟花爆竹的行为，有权向公安机关举报。公安机关应设立专门的举报电话，收到举报后应当按职责权限及时调查处理或移交相关部门处理。
> 举报线索经调查属实的，应当给予奖励，具体办法由市、县级人民政府制定。

[第 11 条 · 第二款举报奖励 · 查看 Lean 形式化](沧州市禁止燃放烟花爆竹规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款举报奖励。举报线索经调查属实后触发奖励义务，奖励办法由市、县级人民政府制定。 -/
inductive LeadReview where
  | pending | unsubstantiated | confirmed

def rewardRequired (reported : Bool) (review : LeadReview) : Bool :=
  match review with
  | .confirmed => reported
  | .pending | .unsubstantiated => false

theorem confirmedLeadQualifies :
    rewardRequired true .confirmed = true ∧
    rewardRequired true .pending = false ∧
    rewardRequired true .unsubstantiated = false := by decide

example : rewardRequired true .confirmed = true := by decide
example : rewardRequired true .pending = false := by decide
example : rewardRequired false .confirmed = false := by decide
```

</details>

### [沧州市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8)

索引公布日 2023-10-09，施行日 2023-12-01。

> 第十二条　餐厨垃圾产生者应当按照要求将餐厨垃圾单独存放，不得混入餐具、废纸等其它垃圾，并严格执行相关技术规范，每日按时分类投放餐厨垃圾。

[第 12 条 · 餐厨垃圾产生者的存放与投放义务 · 查看 Lean 形式化](沧州市餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾产生者的存放与投放义务。分别检查单独存放、未混入其他垃圾、执行技术规范、每日按时分类投放 -/
def foodWasteDisposal (storedSeparately mixedOtherWaste meetsTechnicalRules
    dailyOnTime sorted : Bool) : Bool :=
  storedSeparately && !mixedOtherWaste && meetsTechnicalRules && dailyOnTime && sorted

theorem mixed_waste_defeats_compliance :
    foodWasteDisposal true true true true true = false := by decide

example : foodWasteDisposal true false true true true = true := by decide
example : foodWasteDisposal true false true false true = false := by decide
```

</details>

> 第十四条　餐厨垃圾产生者应当与符合条件的餐厨垃圾收集、运输企业签订餐厨垃圾收集、运输协议。

[第 14 条 · 餐厨垃圾产生者的收集运输协议 · 查看 Lean 形式化](沧州市餐厨垃圾管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾产生者的收集运输协议。须与符合条件的收集运输企业签订收集运输协议 -/
def foodWasteAgreement (companyQualified signed : Bool) : Bool :=
  companyQualified && signed

theorem signed_agreement_requires_qualified_company (companyQualified : Bool) :
    foodWasteAgreement companyQualified true = companyQualified := by
  simp [foodWasteAgreement]

example : foodWasteAgreement true true = true := by decide
example : foodWasteAgreement false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [沧州市公共停车场管理规定](原文/沧州市公共停车场管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 鼓励事项](条文补录1501.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 鼓励事项](条文补录1501.lean#L26) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 12 条 · 阶段禁止](条文补录501.lean#L15) · [第 13 条 · 义务](行为规范001.lean#L20) · [14](沧州市公共停车场管理规定.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [17](沧州市公共停车场管理规定.lean#L30) · [第 18 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 19 条 · 任一情形](条文补录001.lean#L14) · [第 20 条 · 分项义务](条文补录301.lean#L14) · [第 21 条 · 分项义务](条文补录301.lean#L38) · [第 22 条 · 任一情形](条文补录001.lean#L32) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 义务](行为规范001.lean#L28) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 27 条 · 罚款区间](数值规则.lean#L11) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 29 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 30 条 · 何时开始施行](条文补录001.lean#L48) |
| [沧州市南大港湿地保护规定](原文/沧州市南大港湿地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e) | 21 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [2](沧州市南大港湿地保护规定.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L35) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 期限余量](数值规则.lean#L24) · [第 7 条 · 义务](行为规范001.lean#L39) · [第 8 条 · 义务](行为规范001.lean#L43) · [第 9 条 · 义务](行为规范001.lean#L47) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 禁止行为](条文补录001.lean#L61) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L51) · [第 15 条 · 会同办理](条文补录1201.lean#L13) · [16](沧州市南大港湿地保护规定.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L55) · [第 18 条 · 罚款区间](条文补录001.lean#L79) · [第 19 条 · 法律法规转致](条文补录1001.lean#L26) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 21 条 · 何时开始施行](条文补录001.lean#L92) |
| [沧州市地下水管理条例](原文/沧州市地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L59) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L26) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 13 条 · 规定要求核对](条文补录1401.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L62) · [第 15 条 · 并列六项任务](条文补录1101.lean#L13) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 19 条 · 鼓励事项](条文补录1501.lean#L68) · [第 20 条 · 加强工作](条文补录1701.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L66) · [22](沧州市地下水管理条例.lean#L66) · [23](沧州市地下水管理条例.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L70) · [第 25 条 · 禁止](行为规范001.lean#L74) · [第 26 条 · 周期办理](条文补录1201.lean#L26) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 28 条 · 罚款区间](条文补录001.lean#L105) · [第 29 条 · 罚款区间](数值规则.lean#L40) · [第 30 条 · 责任转致核对](条文补录3301.lean#L12) · [31](沧州市地下水管理条例.lean#L32) · [第 32 条 · 何时开始施行](条文补录001.lean#L118) |
| [沧州市地方立法条例](原文/沧州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156) | 75 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 5 条 · 条件义务](条文补录401.lean#L28) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 9 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L81) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 明示途径核对](条文补录2701.lean#L25) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [17](沧州市地方立法条例.lean#L11) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [33](沧州市地方立法条例.lean#L26) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 35 条 · 分句条件义务](条文补录601.lean#L53) · [第 36 条 · 条件许可行为](条文补录901.lean#L25) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 38 条 · 条件义务](条文补录401.lean#L54) · [第 39 条 · 阶段义务](条文补录501.lean#L28) · [第 40 条 · 报告报送要求](条文补录2401.lean#L11) · [第 41 条 · 办理管理主体](条文补录2201.lean#L12) · [第 42 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 过半数](条文补录101.lean#L26) · [第 46 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 47 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 48 条 · 可选办理方式](条文补录3101.lean#L54) · [第 49 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 50 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 51 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 52 条 · 决定审批主体](条文补录2201.lean#L25) · [第 53 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 54 条 · 过半数](条文补录101.lean#L41) · [第 55 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 56 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 57 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 58 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 59 条 · 登记备案要求](条文补录2401.lean#L24) · [第 60 条 · 及时办理](条文补录1201.lean#L39) · [第 61 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 62 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 63 条 · 条件义务](条文补录401.lean#L67) · [第 64 条 · 主体许可行为](条文补录901.lean#L38) · [第 65 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 66 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 67 条 · 义务](行为规范001.lean#L85) · [第 68 条 · 会同办理](条文补录1201.lean#L52) · [第 69 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 70 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 71 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 72 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 73 条 · 期限余量](数值规则.lean#L53) · [第 74 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 75 条 · 何时开始施行](条文补录14202.lean#L14) |
| [沧州市城市公共汽车客运管理规定](原文/沧州市城市公共汽车客运管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](沧州市城市公共汽车客运管理规定.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 条件义务](条文补录401.lean#L80) · [第 5 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 9 条 · 并列公开核对](条文补录2301.lean#L54) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 11 条 · 鼓励事项](条文补录1501.lean#L96) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 分项义务](条文补录301.lean#L76) · [第 14 条 · 任一情形](条文补录001.lean#L131) · [第 15 条 · 分项义务](条文补录301.lean#L99) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 分项义务](条文补录301.lean#L119) · [第 18 条 · 分项义务](条文补录301.lean#L142) · [19](沧州市城市公共汽车客运管理规定.lean#L27) · [第 20 条 · 并列三项任务](条文补录1101.lean#L39) · [第 21 条 · 并列两项任务](条文补录1101.lean#L52) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L65) · [24](施行日期.lean#L1) |
| [沧州市城市建筑垃圾管理条例](原文/沧州市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 并列义务](条文补录401.lean#L93) · [第 7 条 · 禁止](行为规范001.lean#L92) · [8](沧州市城市建筑垃圾管理条例.lean#L11) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 10 条 · 分项义务](条文补录301.lean#L163) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 12 条 · 分项义务](条文补录301.lean#L183) · [第 13 条 · 义务](行为规范001.lean#L96) · [14](沧州市城市建筑垃圾管理条例.lean#L32) · [第 15 条 · 分项义务](条文补录301.lean#L206) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 18 条 · 罚款区间](条文补录001.lean#L148) · [第 19 条 · 罚款区间](条文补录001.lean#L161) · [第 20 条 · 罚款区间](数值规则.lean#L66) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 22 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 23 条 · 何时开始施行](条文补录001.lean#L174) |
| [沧州市城市绿化管理条例](原文/沧州市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 并列四项任务](条文补录1101.lean#L65) · [第 6 条 · 并列三项任务](条文补录1101.lean#L78) · [第 7 条 · 并列三项任务](条文补录1101.lean#L91) · [第 8 条 · 并列义务](条文补录401.lean#L106) · [第 9 条 · 条件义务](条文补录401.lean#L119) · [第 10 条 · 数量下限](条文补录101.lean#L55) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 阶段义务](条文补录501.lean#L41) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 14 条 · 加强工作](条文补录1701.lean#L38) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 条件义务](条文补录401.lean#L158) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 19 条 · 办理管理主体](条文补录2201.lean#L38) · [第 20 条 · 禁止](行为规范001.lean#L103) · [第 21 条 · 禁止行为](条文补录001.lean#L187) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 23 条 · 任一情形](条文补录001.lean#L209) · [第 24 条 · 任一情形](条文补录001.lean#L225) · [第 25 条 · 条件义务](条文补录401.lean#L171) · [第 26 条 · 制定编制主体](条文补录2201.lean#L51) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 28 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 29 条 · 加强工作](条文补录1701.lean#L51) · [30](沧州市城市绿化管理条例.lean#L11) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 32 条 · 列举行为处分核对](条文补录3401.lean#L26) · [33](沧州市城市绿化管理条例.lean#L29) · [第 34 条 · 罚款区间](数值规则.lean#L79) · [第 35 条 · 倍数罚款](条文补录101.lean#L73) · [第 36 条 · 罚款区间](条文补录001.lean#L241) · [第 37 条 · 倍数罚款](条文补录101.lean#L88) · [第 38 条 · 倍数罚款](条文补录101.lean#L102) · [第 39 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 40 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 41 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 42 条 · 何时开始施行](条文补录001.lean#L259) |
| [沧州市大气污染防治若干规定](原文/沧州市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L225) · [第 3 条 · 职责分工事项](条文补录801.lean#L86) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 办理程度核对](条文补录2501.lean#L26) · [6](沧州市大气污染防治若干规定.lean#L11) · [第 7 条 · 分句条件义务](条文补录601.lean#L79) · [第 8 条 · 数量下限](条文补录101.lean#L116) · [第 9 条 · 义务](行为规范001.lean#L110) · [第 10 条 · 义务](行为规范001.lean#L114) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L92) · [12](沧州市大气污染防治若干规定.lean#L35) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 14 条 · 罚款区间](条文补录001.lean#L272) · [第 15 条 · 罚款区间](条文补录001.lean#L285) · [第 16 条 · 罚款区间](条文补录001.lean#L298) · [第 17 条 · 罚款区间](数值规则.lean#L92) · [第 18 条 · 何时开始施行](条文补录001.lean#L311) |
| [沧州市大运河文化遗产保护若干规定](原文/沧州市大运河文化遗产保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L83) · [6](沧州市大运河文化遗产保护若干规定.lean#L11) · [第 7 条 · 职责分工事项](条文补录801.lean#L101) · [第 8 条 · 义务](行为规范001.lean#L121) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L125) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 12 条 · 规划方案核对](条文补录1401.lean#L65) · [第 13 条 · 会同职责核对](条文补录2801.lean#L26) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 15 条 · 及时办理](条文补录1201.lean#L65) · [第 16 条 · 并列行为核对](条文补录2301.lean#L68) · [第 17 条 · 规划方案核对](条文补录1401.lean#L78) · [第 18 条 · 条件义务](条文补录401.lean#L184) · [19](沧州市大运河文化遗产保护若干规定.lean#L32) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L129) · [第 22 条 · 义务](行为规范001.lean#L133) · [第 23 条 · 分句条件义务](条文补录601.lean#L118) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 26 条 · 加强工作](条文补录1701.lean#L64) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 29 条 · 鼓励事项](条文补录1501.lean#L110) · [第 30 条 · 并列四项任务](条文补录1101.lean#L104) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 32 条 · 义务](行为规范001.lean#L137) · [第 33 条 · 罚款区间](数值规则.lean#L105) · [第 34 条 · 责任转致核对](条文补录3301.lean#L40) · [第 35 条 · 何时开始施行](条文补录001.lean#L324) |
| [沧州市快递条例](原文/沧州市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L241) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 义务](行为规范001.lean#L144) · [第 6 条 · 义务](行为规范001.lean#L148) · [7](沧州市快递条例.lean#L11) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 义务](行为规范001.lean#L152) · [第 10 条 · 义务](行为规范001.lean#L156) · [第 11 条 · 条件义务](条文补录401.lean#L197) · [第 12 条 · 期限余量](数值规则.lean#L118) · [第 13 条 · 义务](行为规范001.lean#L160) · [第 14 条 · 义务](行为规范001.lean#L164) · [15](沧州市快递条例.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L168) · [第 17 条 · 明列依据与办理记录核对](条文补录14201.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L172) · [第 19 条 · 义务](行为规范001.lean#L176) · [第 20 条 · 并列义务](条文补录401.lean#L210) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L180) · [第 23 条 · 罚款区间](条文补录001.lean#L337) · [第 24 条 · 罚款区间](条文补录001.lean#L350) · [第 25 条 · 限期指令核对](条文补录2601.lean#L12) · [第 26 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 27 条 · 何时开始施行](条文补录001.lean#L363) |
| [沧州市排水与污水处理条例](原文/沧州市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59) | 42 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 4 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 5 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 6 条 · 义务](行为规范001.lean#L187) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L51) · [8](沧州市排水与污水处理条例.lean#L11) · [第 9 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L29) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [11](沧州市排水与污水处理条例.lean#L27) · [第 12 条 · 正向行为及其限定核对](条文补录14802.lean#L12) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 16 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L47) · [第 17 条 · 普遍禁止](条文补录701.lean#L27) · [第 18 条 · 并列时效核对](条文补录2301.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L191) · [第 20 条 · 义务](行为规范001.lean#L195) · [第 21 条 · 义务](行为规范001.lean#L199) · [第 22 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L65) · [第 23 条 · 义务](行为规范001.lean#L203) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 27 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 28 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 29 条 · 报请办理环节与受文机关](条文补录29201.lean#L8) · [第 30 条 · 条件义务](条文补录401.lean#L236) · [第 31 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 32 条 · 立即办理](条文补录1201.lean#L78) · [第 33 条 · 义务与禁止](条文补录601.lean#L131) · [第 34 条 · 罚款区间](条文补录001.lean#L376) · [第 35 条 · 罚款区间](条文补录001.lean#L389) · [第 36 条 · 罚款区间](条文补录001.lean#L402) · [第 37 条 · 罚款区间](数值规则.lean#L132) · [第 38 条 · 罚款区间](条文补录001.lean#L415) · [第 39 条 · 罚款区间](条文补录001.lean#L428) · [第 40 条 · 罚款区间](条文补录001.lean#L441) · [第 41 条 · 法律法规转致](条文补录1001.lean#L91) · [第 42 条 · 何时开始施行](条文补录001.lean#L454) |
| [沧州市文明行为促进条例](原文/沧州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L258) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 8 条 · 结合情形核对](条文补录2701.lean#L64) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [10](沧州市文明行为促进条例.lean#L11) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 13 条 · 鼓励事项](条文补录1501.lean#L124) · [第 14 条 · 鼓励事项](条文补录1501.lean#L138) · [第 15 条 · 周期办理](条文补录1201.lean#L91) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 17 条 · 义务](行为规范001.lean#L210) · [第 18 条 · 义务](行为规范001.lean#L214) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 20 条 · 义务](行为规范001.lean#L218) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L144) · [23](沧州市文明行为促进条例.lean#L66) · [第 24 条 · 罚款区间](数值规则.lean#L145) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 26 条 · 法律法规转致](条文补录1001.lean#L117) · [第 27 条 · 何时开始施行](条文补录001.lean#L467) |
| [沧州市爱国卫生条例](原文/沧州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域边界与适用事项比对](条文补录15001.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [5](沧州市爱国卫生条例.lean#L11) · [第 6 条 · 并列四项任务](条文补录1101.lean#L117) · [7](沧州市爱国卫生条例.lean#L65) · [8](沧州市爱国卫生条例.lean#L32) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 10 条 · 制定文件](条文补录1601.lean#L64) · [第 11 条 · 义务](行为规范001.lean#L225) · [第 12 条 · 义务](行为规范001.lean#L229) · [第 13 条 · 义务](行为规范001.lean#L233) · [第 14 条 · 并列四项任务](条文补录1101.lean#L130) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 17 条 · 组织开展职责核对](条文补录2801.lean#L39) · [第 18 条 · 分句条件义务](条文补录601.lean#L157) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 20 条 · 义务](行为规范001.lean#L237) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 分句条件义务](条文补录601.lean#L170) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 24 条 · 义务](行为规范001.lean#L241) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 26 条 · 层级履行核对](条文补录4701.lean#L43) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 28 条 · 阶段义务](条文补录501.lean#L54) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 30 条 · 罚款区间](数值规则.lean#L159) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L47) · [32](沧州市爱国卫生条例.lean#L84) · [第 33 条 · 何时开始施行](条文补录001.lean#L480) |
| [沧州市电梯安全条例](原文/沧州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L274) · [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L248) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L252) · [第 9 条 · 义务](行为规范001.lean#L256) · [第 10 条 · 义务](行为规范001.lean#L260) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 13 条 · 配合职责核对](条文补录2801.lean#L52) · [14](沧州市电梯安全条例.lean#L41) · [15](沧州市电梯安全条例.lean#L58) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 18 条 · 清单义务适用](条文补录2001.lean#L27) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 20 条 · 分项禁止](条文补录301.lean#L291) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 22 条 · 数量下限](条文补录101.lean#L127) · [第 23 条 · 任一情形](条文补录001.lean#L493) · [第 24 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 25 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 27 条 · 任一情形](条文补录001.lean#L510) · [第 28 条 · 日数余量](条文补录001.lean#L527) · [第 29 条 · 阶段义务](条文补录501.lean#L67) · [第 30 条 · 义务](行为规范001.lean#L264) · [第 31 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 32 条 · 条件许可行为](条文补录901.lean#L51) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 34 条 · 义务](行为规范001.lean#L268) · [第 35 条 · 立即办理](条文补录1201.lean#L117) · [36](沧州市电梯安全条例.lean#L13) · [第 37 条 · 阶段义务](条文补录501.lean#L80) · [第 38 条 · 罚款区间](条文补录001.lean#L542) · [第 39 条 · 罚款区间](条文补录001.lean#L555) · [第 40 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 41 条 · 法律法规转致](条文补录1001.lean#L143) · [第 42 条 · 何时开始施行](条文补录001.lean#L568) |
| [沧州市禁止燃放烟花爆竹规定](原文/沧州市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987) | 18 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L316) · [第 3 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L72) · [4](沧州市禁止燃放烟花爆竹规定.lean#L68) · [第 5 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [6](沧州市禁止燃放烟花爆竹规定.lean#L11) · [第 7 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 8 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 9 条 · 条件义务](条文补录401.lean#L249) · [第 10 条 · 分句条件义务](条文补录601.lean#L209) · [11](沧州市禁止燃放烟花爆竹规定.lean#L35) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 14 条 · 罚款区间](数值规则.lean#L172) · [第 15 条 · 罚款区间](条文补录001.lean#L581) · [第 16 条 · 罚款区间](条文补录001.lean#L594) · [第 17 条 · 法律法规转致](条文补录1001.lean#L169) · [第 18 条 · 何时开始施行](条文补录001.lean#L608) |
| [沧州市餐厨垃圾管理条例](原文/沧州市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 直接负责事项](条文补录801.lean#L146) · [第 8 条 · 分项禁止](条文补录301.lean#L332) · [第 9 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 义务](行为规范001.lean#L275) · [第 11 条 · 义务](行为规范001.lean#L279) · [12](沧州市餐厨垃圾管理条例.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L96) · [14](沧州市餐厨垃圾管理条例.lean#L26) · [第 15 条 · 并列义务](条文补录401.lean#L262) · [第 16 条 · 分项义务](条文补录301.lean#L351) · [第 17 条 · 分项义务](条文补录301.lean#L375) · [第 18 条 · 制定编制主体](条文补录2201.lean#L64) · [第 19 条 · 直接负责事项](条文补录801.lean#L161) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 21 条 · 义务](行为规范001.lean#L283) · [第 22 条 · 会同办理](条文补录1201.lean#L130) · [第 23 条 · 义务](行为规范001.lean#L287) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L621) · [第 27 条 · 罚款区间](条文补录001.lean#L634) · [第 28 条 · 罚款区间](条文补录001.lean#L647) · [第 29 条 · 罚款区间](数值规则.lean#L185) · [第 30 条 · 法律法规转致](条文补录1001.lean#L182) · [第 31 条 · 何时开始施行](条文补录001.lean#L661) |
