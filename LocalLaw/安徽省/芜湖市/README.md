# 芜湖市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 490 / 490 个可计条号，其中 474 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [芜湖市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec)

施行日 2016-05-01。

> 第三十条　法规部分条文的修改和废止程序，适用本规定。
> 法规部分条文被修改的，应当公布修改的决定和新的法规文本；法规被废止的，除由其他法规规定废止该法规的以外，应当公布废止的决定。

[第 30 条 · 第二款 · 查看 Lean 形式化](芜湖市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。部分条文修改须公布修改决定和新文本，废止原则上须公布废止决定，但由其他法规规定废止的除外。 -/
def mustPublishAmendmentDecision (partialAmendment : Bool) : Bool :=
  partialAmendment

def mustPublishNewText (partialAmendment : Bool) : Bool :=
  partialAmendment

def mustPublishRepealDecision (repealed repealedByAnotherRegulation : Bool) : Bool :=
  repealed && !repealedByAnotherRegulation

theorem amendmentPublicationUnaffectedByRepealException (amended : Bool)
    (h : amended = true) :
    mustPublishAmendmentDecision amended = true ∧
    mustPublishNewText amended = true ∧ mustPublishRepealDecision true true = false := by
  exact ⟨h, h, rfl⟩

example : mustPublishRepealDecision true false = true := rfl
example : mustPublishRepealDecision true true = false := rfl
example : mustPublishNewText false = false := rfl
```

</details>

### [芜湖市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba)

索引公布日 2020-11-27，施行日 2021-05-01。

> 第二十一条　犬只收留所应当收留下列犬只：
> （一）弃养犬只；
> （二）无主犬只；
> （三）没收的犬只。

[第 21 条 · 犬只收留所的收留义务 · 查看 Lean 形式化](芜湖市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只收留所的收留义务。弃养、无主、没收三种情形任一成立即负有收留义务 -/
def dogShelterRequired (abandoned ownerless confiscated : Bool) : Bool :=
  abandoned || ownerless || confiscated

theorem mustShelterOwnerlessDog (confiscated : Bool) :
    dogShelterRequired false true confiscated = true := by
  rfl

example : dogShelterRequired false false true = true := by decide
example : dogShelterRequired false false false = false := by decide
```

</details>

> 第二十三条　收留的无主犬只，经农业农村部门检疫合格的，犬只收留所可以向社会公告领养，犬只领养人应当按照本条例的规定办理养犬登记。

[第 23 条 · 收留无主犬只的领养公告与登记 · 查看 Lean 形式化](芜湖市养犬管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收留无主犬只的领养公告与登记。收留的无主犬经农业农村部门检疫合格后，收留所可以向社会公告领养。领养人应依条例登记。 -/
def mayAnnounceAdoption(shelter shelteredOwnerless passedDepartmentQuarantine : Bool) : Bool :=
  shelter && shelteredOwnerless && passedDepartmentQuarantine

def adoptionRegistrationRequired (isAdopter : Bool) : Prop := isAdopter = true

theorem announcement_requires_clearance (shelter shelteredOwnerless : Bool) :
    mayAnnounceAdoption shelter shelteredOwnerless false = false := by
  simp [mayAnnounceAdoption]

example : mayAnnounceAdoption true true true = true := by decide
example : mayAnnounceAdoption true false true = false := by decide
example : adoptionRegistrationRequired true := by rfl
example : ¬ adoptionRegistrationRequired false := by simp [adoptionRegistrationRequired]
```

</details>

> 第二十七条　从事犬只诊疗和经营活动的单位和个人，发现犬只患有或者疑似患有狂犬病等疫病的，应当按照动物防疫法的相关规定报告并采取控制措施。

[第 27 条 · 发现患病或疑似患病犬只后的法定义务 · 查看 Lean 形式化](芜湖市养犬管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现患病或疑似患病犬只后的法定义务。从事犬只诊疗或经营活动的单位和个人发现犬只患有或疑似患有狂犬病等疫病时，应依动物防疫法报告并采取控制措施。 -/
def animalDiseaseDuties(isUnit isIndividual treatsDogs tradesDogs foundDisease foundSuspectedDisease : Bool) : Prop :=
  ((isUnit || isIndividual) && (treatsDogs || tradesDogs) &&
    (foundDisease || foundSuspectedDisease)) = true

def animalDiseaseCompliance (dutiesApply reportedUnderLaw tookControlMeasuresUnderLaw : Prop) : Prop :=
  dutiesApply → reportedUnderLaw ∧ tookControlMeasuresUnderLaw

theorem suspicion_triggers_both_duties (u i t b : Bool) (hActor : (u || i) = true)
    (hActivity : (t || b) = true) (reported controlled : Prop)
    (hCompliance : animalDiseaseCompliance (animalDiseaseDuties u i t b false true) reported controlled) :
    reported ∧ controlled := by
  apply hCompliance
  simp [animalDiseaseDuties, hActor, hActivity]

example : animalDiseaseDuties false true false true false true := by rfl
example : ¬ animalDiseaseDuties true false false false true false := by simp [animalDiseaseDuties]
example : ¬ animalDiseaseCompliance (animalDiseaseDuties true false true false true false) True False := by
  intro h
  exact (h (by rfl)).2
```

</details>

> 第三十六条　养犬管理相关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处理。

[第 36 条 · 养犬管理人员的责任处理 · 查看 Lean 形式化](芜湖市养犬管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬管理人员的责任处理。养犬管理部门或工作人员实施所列失职行为时，依法处理直接负责的主管人员或其他直接责任人员 -/
def dogAdministrationHandling (abuse neglect favoritism supervisor otherDirect : Bool) : Bool :=
  (abuse || neglect || favoritism) && (supervisor || otherDirect)

theorem directlyResponsiblePersonHandled (abuse neglect favoritism supervisor : Bool)
    (misconduct : (abuse || neglect || favoritism) = true) :
    dogAdministrationHandling abuse neglect favoritism supervisor true = true := by
  simp [dogAdministrationHandling, misconduct]

example : dogAdministrationHandling false true false false true = true := by decide
example : dogAdministrationHandling true false false false false = false := by decide
```

</details>

### [芜湖市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78)

索引公布日 2025-12-12，施行日 2026-05-01。

> 第十五条　游客应当文明游园，遵守公园管理规定，爱护园内动植物和设施，保护公园环境。
> 除下列车辆外，其他车辆未经公园管理单位允许，不得进入公园：
> （一）老、弱、病、残专用轮椅车，婴幼儿手推车；
> （二）公园内专用观光车辆；
> （三）公园内施工、养护等作业车辆；
> （四）执行任务的公安、消防、救护、抢险等特种车辆以及其他执行公务的车辆。
> 设有自行车道的公园，应当允许未安装动力装置的自行车进入。
> 允许进入公园的车辆，应当按照规定的速度和路线行驶，并在指定地点停放。执行紧急任务的特种车辆除外。

[第 15 条 · 第三款、第四款 · 查看 Lean 形式化](芜湖市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款、第四款。有自行车道的公园须允许未安装动力装置的自行车进入。获准进入的车辆须依规行驶停放，执行紧急任务的特种车辆除外。 -/
def mustAdmitBicycle (hasBikeLane hasPowerDevice : Bool) : Bool :=
  hasBikeLane && !hasPowerDevice

def mustFollowParkTrafficRules (admitted emergencySpecialVehicle : Bool) : Bool :=
  admitted && !emergencySpecialVehicle

theorem unpoweredBicycleEntryCarriesTrafficDuties (hasBikeLane hasPowerDevice : Bool)
    (lane : hasBikeLane = true) (unpowered : hasPowerDevice = false) :
    mustAdmitBicycle hasBikeLane hasPowerDevice = true ∧
    mustFollowParkTrafficRules (mustAdmitBicycle hasBikeLane hasPowerDevice) false = true := by
  simp [mustAdmitBicycle, mustFollowParkTrafficRules, lane, unpowered]

example : mustAdmitBicycle true false = true := rfl
example : mustAdmitBicycle false false = false := rfl
example : mustAdmitBicycle true true = false := rfl
example : mustFollowParkTrafficRules true true = false := rfl
```

</details>

> 第三十四条　违反本条例第二十三条第一款规定，未在规定地点停放机动车的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离；机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处一百元罚款，并可以依法将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。

[第 34 条 · 未在规定地点停放机动车的处理 · 查看 Lean 形式化](芜湖市城市管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未在规定地点停放机动车的处理。违反第二十三条第一款时可以口头警告并令其驶离。驾驶人不在场或在场但拒绝立即驶离，且妨碍通行时处一百元罚款，并可依法拖移。 -/
def mayWarnAndOrderDeparture (parkedOutsideDesignatedPlace : Bool) : Bool :=
  parkedOutsideDesignatedPlace

def parkingFineYuan
    (parkedOutsideDesignatedPlace obstructsPassage driverPresent refusesDeparture : Bool) :
    Option Nat :=
  if parkedOutsideDesignatedPlace && obstructsPassage &&
      (!driverPresent || (driverPresent && refusesDeparture)) then
    some 100
  else
    none

theorem presentDriverWithoutRefusalHasNoFine
    (parkedOutsideDesignatedPlace obstructsPassage : Bool) :
    parkingFineYuan parkedOutsideDesignatedPlace obstructsPassage true false = none := by
  simp [parkingFineYuan]

example : parkingFineYuan true true false false = some 100 := rfl
example : parkingFineYuan true true true true = some 100 := rfl
example : parkingFineYuan true false true true = none := rfl
example : parkingFineYuan true true true false = none := rfl
```

</details>

### [芜湖市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d)

索引公布日 2019-12-19，施行日 2020-03-01。

> 第二十三条　市、县（区）人民政府民政、应急管理等部门应当对居家养老服务机构的工作人员进行安全宣传教育，对居家养老服务场所依法进行安全检查，消除安全隐患。

[第 23 条 · 安全宣传教育的对象 · 查看 Lean 形式化](芜湖市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全宣传教育的对象。市、县（区）人民政府民政、应急管理等部门应当对居家养老服务机构的工作人员进行安全宣传教育。 -/
def mustProvideSafetyEducation
    (coveredGovernmentDepartment homeElderCareInstitutionStaff : Bool) : Bool :=
  coveredGovernmentDepartment && homeElderCareInstitutionStaff

theorem educationDutyForCoveredStaff (coveredGovernmentDepartment : Bool)
    (staff : Bool) (h : coveredGovernmentDepartment = true) :
    mustProvideSafetyEducation coveredGovernmentDepartment staff = staff := by
  simp [mustProvideSafetyEducation, h]

example : mustProvideSafetyEducation true true = true := rfl
example : mustProvideSafetyEducation true false = false := rfl
example : mustProvideSafetyEducation false true = false := rfl
```

</details>

### [芜湖市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第三十一条　建筑垃圾中危险废物的管理，有关法律、法规另有规定的，从其规定。

[第 31 条 · 建筑垃圾中危险废物管理的规范选择 · 查看 Lean 形式化](芜湖市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾中危险废物管理的规范选择。有关法律、法规另有规定时，适用该规定。 -/
def separateProvisionGoverns
    (hazardousWasteInConstructionWaste hasSeparateProvision : Bool) : Bool :=
  hazardousWasteInConstructionWaste && hasSeparateProvision

theorem separate_provision_governs_hazardous_waste :
    separateProvisionGoverns true true = true := rfl

example : separateProvisionGoverns true true = true := by decide
example : separateProvisionGoverns true false = false := by decide
example : separateProvisionGoverns false true = false := by decide
```

</details>

### [芜湖市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5)

索引公布日 2026-01-13，施行日 2026-07-01。

> 第十条　房屋使用安全责任人应当履行下列房屋安全使用义务：
> （一）按照规划用途、设计要求和性质合理使用、装修房屋，在装修区分所有权的房屋前告知物业服务人，没有物业服务人的，告知房屋所在地的村民委员会或者居民委员会；
> （二）定期对房屋进行安全检查，及时消除外墙脱落等房屋安全隐患；
> （三）配合政府及其有关部门实施的房屋安全隐患排查、应急处置等活动；
> （四）法律、法规规定的其他房屋安全使用义务。
> 房屋所有人履行前款规定的义务，房屋使用人、管理人应当予以配合。

[第 10 条 · 区分所有权房屋装修前的通知义务 · 查看 Lean 形式化](芜湖市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区分所有权房屋装修前的通知义务。有物业服务人时告知物业服务人，无物业服务人时告知所在地村民委员会或居民委员会。 -/
def renovationNoticeSatisfied
    (hasPropertyService notifiedService notifiedVillage notifiedResidents : Bool) : Bool :=
  if hasPropertyService then notifiedService else notifiedVillage || notifiedResidents

theorem residents_notice_satisfies_duty_without_property_service
    (notifiedService notifiedVillage : Bool) :
    renovationNoticeSatisfied false notifiedService notifiedVillage true = true := by
  cases notifiedVillage <;> rfl

example : renovationNoticeSatisfied false false true false = true := by decide
example : renovationNoticeSatisfied true false true true = false := by decide
```

</details>

> 第二十九条　本条例自2026年7月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [芜湖市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14)

索引公布日 2020-08-13，施行日 2020-12-01。

> 第二十四条　鼓励企业事业单位在同等条件下优先录用或者聘用道德模范、“身边好人”、优秀志愿者等先进人物。

[第 24 条 · 同等条件下的录用聘用鼓励 · 查看 Lean 形式化](芜湖市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件下的录用聘用鼓励。企业事业单位在同等条件下优先录用或聘用先进人物的行为受到鼓励 -/
def encouragedHiringPreference (enterpriseOrInstitution equalConditions advancedPerson : Bool) : Bool :=
  enterpriseOrInstitution && equalConditions && advancedPerson

theorem unequalConditionsDoNotTriggerPreference (enterpriseOrInstitution : Bool) :
    encouragedHiringPreference enterpriseOrInstitution false true = false := by
  simp [encouragedHiringPreference]

example : encouragedHiringPreference true true true = true := by decide
example : encouragedHiringPreference true false true = false := by decide
```

</details>

> 第二十七条　有关主管部门及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、玩忽职守、徇私舞弊的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员依法处理。

[第 27 条 · 主管部门及其工作人员的责任处理 · 查看 Lean 形式化](芜湖市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门及其工作人员的责任处理。在文明行为促进工作中违反本条例并实施所列失职行为时，由有管理权限的机关依法处理直接责任人员 -/
def civilPromotionHandling (inPromotionWork violatesRegulation abuse neglect favoritism directResponsibility : Bool) : Bool :=
  inPromotionWork && violatesRegulation && (abuse || neglect || favoritism) && directResponsibility

theorem civilPromotionAbuseTriggersHandling (neglect favoritism : Bool) :
    civilPromotionHandling true true true neglect favoritism true = true := by
  rfl

example : civilPromotionHandling true true false true false true = true := by decide
example : civilPromotionHandling true false true false false true = false := by decide
```

</details>

### [芜湖市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1)

索引公布日 2018-10-17，施行日 2019-01-01。

> 第一条　为了加强烟花爆竹的燃放管理，保障公共安全和人身、财产安全，改善环境质量，根据有关法律、行政
> HYPERLINK "http://www.110.com/fagui/"法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保障公共安全、人身财产安全并改善环境质量均属立法目的。 -/
def article1 (publicSafety personalAndPropertySafety environment : Bool) : Bool :=
  publicSafety && personalAndPropertySafety && environment
theorem environmentalPurposeRequired (p q : Bool) : article1 p q false = false := by simp [article1]
example : article1 true true true = true := by decide
example : article1 true true false = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内烟花爆竹的燃放及相关管理活动。
> 举办焰火晚会以及其他大型焰火燃放活动，适用有关法律、行政法规的规定。

[第 2 条 · 条例适用 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用。本市行政区域内的相关活动纳入通常适用范围，大型焰火活动另按有关法律和行政法规处理。 -/
def article2 (withinCity related largeEvent : Bool) : Bool :=
  withinCity && related && !largeEvent
theorem largeEventUsesSeparateRules (p q : Bool) : article2 p q true = false := by simp [article2]
example : article2 true true false = true := by decide
example : article2 true true true = false := by decide
```

</details>

> 第三条　烟花爆竹的燃放管理实行禁止和限制相结合、教育和处罚相结合的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。管理兼顾禁限与教育处罚，分别以是否采取结合原则表示。 -/
def article3 (prohibitionAndRestriction educationAndSanctions : Bool) : Bool :=
  prohibitionAndRestriction && educationAndSanctions
theorem educationAndSanctionsIncluded (left right : Bool) (valid : article3 left right = true) : right = true := by by_cases test : right <;> simp [article3, test] at *
example : article3 true true = true := by decide
example : article3 true false = false := by decide
```

</details>

> 第七条　下列场所禁止燃放烟花爆竹：
> （一）国家机关；
> （二）文物保护单位；
> （三）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
> （四）易燃易爆等危险物品生产、储存单位及其周边二百米范围内；
> （五）输变电设施安全保护区内；
> （六）医疗机构、养老机构、教育机构、公共文化服务场所、英雄烈士纪念场所；
> （七）山林、苗圃等重点防火区；
> （八）法律、法规以及市、县（区）人民政府规定的禁止燃放烟花爆竹的其他场所。
> 禁止燃放烟花爆竹的场所，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹警示标识，并负责管理和维护。

[第 7 条 · 禁放场所标识 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放场所标识。已确定为禁放场所时，责任主体须设置并管理维护警示标识。 -/
def article7 (designated installed maintained : Bool) : Bool :=
  !designated || (installed && maintained)
theorem maintenanceRequired (installed : Bool) : article7 true installed false = false := by simp [article7]
example : article7 true true true = true := by decide
example : article7 true true false = false := by decide
```

</details>

> 第八条　镜湖区、弋江区、三山区、芜湖经济技术开发区、安徽芜湖三山经济开发区（芜湖承接产业转移集中示范园区）为禁止燃放烟花爆竹的区域。
> 无为县、芜湖县、繁昌县、南陵县、鸠江区、安徽省江北产业集中区禁止或者限制燃放烟花爆竹的时间、区域由县（区）人民政府、江北产业集中区管委会确定并向社会公布。

[第 8 条 · 第二款公布程序 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公布程序。第二款适用区域的禁限时间和区域由相应机关确定并向社会公布。 -/
def article8 (determinedByCompetentAuthority published : Bool) : Bool :=
  determinedByCompetentAuthority && published
theorem localRestrictionsMustBePublished (left right : Bool) (valid : article8 left right = true) : right = true := by by_cases test : right <;> simp [article8, test] at *
example : article8 true true = true := by decide
example : article8 true false = false := by decide
```

</details>

> 第九条　重污染天气预警期间，市、县（区）人民政府可以采取禁止燃放烟花爆竹的应急措施。

[第 9 条 · 应急措施权限 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急措施权限。重污染天气预警期间，市或县区人民政府可采取条中应急措施。 -/
def article9 (competentGovernment warningActive : Bool) : Bool :=
  competentGovernment && warningActive
theorem warningRequired (left right : Bool) (valid : article9 left right = true) : right = true := by by_cases test : right <;> simp [article9, test] at *
example : article9 true true = true := by decide
example : article9 true false = false := by decide
```

</details>

> 第十条　禁止以下列危害公共安全或者人身、财产安全的方式燃放烟花爆竹：
> （一）在建筑物、构筑物内燃放；
> （二）向行人、车辆、建筑物、构筑物、在建工地、树木、河道、公共绿地、窨井等投掷燃放；
> （三）危害公共安全或者人身、财产安全的其他方式。

[第 10 条 · 禁止危险方式的总括规则 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止危险方式的总括规则。经认定会危害公共安全或人身财产安全的方式属于条中禁止范围。 -/
def article10 (publicDanger personalOrPropertyDanger : Bool) : Bool :=
  publicDanger || personalOrPropertyDanger
theorem publicDangerSuffices (risk : Bool) : article10 true risk = true := by simp [article10]
example : article10 false true = true := by decide
example : article10 false false = false := by decide
```

</details>

> 第十一条　市、县（区）人民政府及其有关部门、镇人民政府和街道办事处应当组织开展烟花爆竹燃放管理的宣传，并在春节、元宵节、清明节、冬至等重点时段加大宣传力度。
> 广播、电视、报刊、网络等媒体应当开展烟花爆竹燃放管理和移风易俗的公益宣传。
> 学校、未成年人的监护人应当对学生、未成年人进行禁放、限放和安全燃放烟花爆竹的教育并加强监管。

[第 11 条 · 政府等主体的宣传义务 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府等主体的宣传义务。相关政府、部门及街道等主体须组织宣传，重点时段须加大力度。 -/
def article11 (organized keyPeriod intensified : Bool) : Bool :=
  organized && (!keyPeriod || intensified)
theorem intensifiedOutreachRequired (organized : Bool) : article11 organized true false = false := by simp [article11]
example : article11 true true true = true := by decide
example : article11 true true false = false := by decide
```

</details>

> 第十四条　烟花爆竹燃放管理有关部门的工作人员违反本条例，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）对相关举报不及时登记、查处和反馈的；
> （二）对违法燃放烟花爆竹的行为不依法查处的；
> （三）其他滥用职权、玩忽职守、徇私舞弊等情形。

[第 14 条 · 相关举报的处理 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关举报的处理。工作人员应及时登记、查处并反馈相关举报。 -/
def article14 (registered investigated responded : Bool) : Bool :=
  registered && investigated && responded
theorem timelyFeedbackRequired (r i : Bool) : article14 r i false = false := by simp [article14]
example : article14 true true true = true := by decide
example : article14 true true false = false := by decide
```

</details>

> 第十六条　本条例自2019年1月1日起施行。
> PAGE
> — 2 —

[第 16 条 · 何时开始施行 · 查看 Lean 形式化](芜湖市烟花爆竹燃放管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以八位数字表示日期，2019年1月1日为施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article16 (day : Nat) : Bool :=
  20190101 ≤ day
theorem commencementDateIncluded  : article16 20190101 = true := by decide
example : article16 20190102 = true := by decide
example : article16 20181231 = false := by decide
```

</details>

### [芜湖市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2)

索引公布日 2024-08-14，施行日 2025-01-01。

> 第一条　为了加强爱国卫生工作，提高人民健康水平，推进健康芜湖建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](芜湖市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。该条例兼有加强爱国卫生工作、提高人民健康水平和推进健康芜湖建设的目的。 -/
def article1 (patrioticHealth publicHealth healthyWuhu : Bool) : Bool :=
  patrioticHealth && publicHealth && healthyWuhu
theorem healthyWuhuObjectiveRequired (p q : Bool) : article1 p q false = false := by simp [article1]
example : article1 true true true = true := by decide
example : article1 true true false = false := by decide
```

</details>

> 第十五条　市、县（市）区人民政府应当根据本地情况，决定在城市的特定区域禁止家畜家禽活体交易，并向社会公告。

[第 15 条 · 特定区域禁售决定及公告 · 查看 Lean 形式化](芜湖市爱国卫生条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定区域禁售决定及公告。市、县级市或区人民政府依本地情况作出特定城市区域禁售决定并公告。 -/
def article15 (decidedForLocalConditions publiclyAnnounced : Bool) : Bool :=
  decidedForLocalConditions && publiclyAnnounced
theorem noticeRequired (left right : Bool) (valid : article15 left right = true) : right = true := by by_cases test : right <;> simp [article15, test] at *
example : article15 true true = true := by decide
example : article15 true false = false := by decide
```

</details>

### [芜湖市瓶装燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d)

索引公布日 2021-12-08，施行日 2022-05-01。

> 第三条　本条例所称瓶装燃气，是指用钢质气瓶或者复合材料气瓶盛装的作为燃料使用的液化石油气，不包括车用和工业用液化石油气。

[第 3 条 · 瓶装燃气的适用定义 · 查看 Lean 形式化](芜湖市瓶装燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 瓶装燃气的适用定义。钢瓶或复合材料气瓶盛装的燃料用液化石油气属于定义范围，但排除车用及工业用。 -/
def article3 (eligibleCylinder lpgFuel vehicleUse industrialUse : Bool) : Bool :=
  eligibleCylinder && lpgFuel && !vehicleUse && !industrialUse
theorem industrialFuelExcluded (c f v : Bool) : article3 c f v true = false := by simp [article3]
example : article3 true true false false = true := by decide
example : article3 true true true false = false := by decide
```

</details>

> 第九条　经营瓶装燃气应当设立企业并取得燃气经营许可证，同时遵守下列规定：
> （一）使用经检验合格的气瓶；
> （二）实行实名制销售，与用户签订供用气合同；
> （三）建立瓶装燃气用户服务信息系统，完整记录用户持有的气瓶数量、检验周期、报废期限和配送情况等信息；
> （四）充装站、供应站等生产经营场所应当安装视频监控系统；
> （五）实行配送经营，直接向用户配送瓶装燃气；
> （六）为用户安装气瓶并进行安全检查；
> （七）发现燃气安全事故隐患的，应当及时采取措施消除隐患；
> （八）发现用户违反安全用气规定的，应当予以劝告，不听劝告的，应当向相关管理部门报告；
> （九）主动向用户提供发票；
> （十）向用户提供服务手册，指导用户安全使用瓶装燃气；
> （十一）法律、法规的其他规定。
> 鼓励瓶装燃气经营企业使用智能角阀系统。

[第 9 条 · 经营准入 · 查看 Lean 形式化](芜湖市瓶装燃气管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营准入。经营瓶装燃气须设立企业并取得燃气经营许可证。 -/
def article9 (enterpriseEstablished licensed : Bool) : Bool :=
  enterpriseEstablished && licensed
theorem operatingLicenseRequired (left right : Bool) (valid : article9 left right = true) : right = true := by by_cases test : right <;> simp [article9, test] at *
example : article9 true true = true := by decide
example : article9 true false = false := by decide
```

</details>

> 第十二条　瓶装燃气经营企业应当配备或者委托符合安全运输要求的车辆运输瓶装燃气，并遵守下列规定：
> （一）运输车辆应当设有明显的燃气警示标志，配备必要的消防设施、器材；
> （二）运输车辆应当装载具有行驶记录功能的卫星定位系统；
> （三）严格遵守有关部门关于危险货物运输的时间、路线、速度方面的有关规定；
> （四）运输过程中不得随意停车、分装、转运或者销售；
> （五）运输车辆应当随车携带危险货物运单；
> （六）法律、法规的其他规定。

[第 12 条 · 运输单证 · 查看 Lean 形式化](芜湖市瓶装燃气管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输单证。以是否从事瓶装燃气运输及随车携带危险货物运单表达第五项。 -/
def article12 (transporting waybillOnBoard : Bool) : Bool :=
  !transporting || waybillOnBoard
theorem waybillRequiredForTransport  : article12 true false = false := by decide
example : article12 true true = true := by decide
example : article12 true false = false := by decide
```

</details>

### [芜湖市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的废弃物。
> 生活垃圾分为以下四类：
> （一）可回收物，是指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等。
> （二）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括灯管、家用化学品和电池等。
> （三）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等。
> （四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾外的生活垃圾。
> 生活垃圾的具体分类，按照市城市管理部门公布的生活垃圾分类指南确定。

[第 3 条 · 生活垃圾定义 · 查看 Lean 形式化](芜湖市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾定义。日常生活或为日常生活提供服务产生的固体废物，以及依法视同的废弃物，均属于定义范围。 -/
def article3 (householdSolid serviceSolid legallyDeemed : Bool) : Bool :=
  householdSolid || serviceSolid || legallyDeemed
theorem statutoryDesignationSuffices (a b : Bool) : article3 a b true = true := by simp [article3]
example : article3 false true false = true := by decide
example : article3 false false false = false := by decide
```

</details>

> 第十一条　实行生活垃圾分类投放管理责任人制度，管理责任人按照下列规定确定：
> （一）住宅小区，实行物业管理的，物业服务人为管理责任人；实行自我管理的，业主委员会为管理责任人；未实行物业管理且未成立业主委员会的，居民委员会或者村民委员会为管理责任人。
> （二）机关、团体、部队、学校、医院以及其他企事业单位的管理区域，本单位为管理责任人。
> （三）商场、集贸市场、超市、住宿、餐饮、展览展销等经营场所，经营管理单位为管理责任人。
> （四）车站、码头、机场、景区景点、文化体育场馆、公园、广场、娱乐场所等公共场所，经营管理单位为管理责任人。
> （五）城市道路及其行人过街桥、人行地下过街通道等附属设施，管理单位为管理责任人。
> （六）建设工程的施工现场，施工单位为管理责任人；尚未开工的建设工程用地，建设单位为管理责任人。
> （七）公共水域、江河湖泊及其管理范围，管理单位为管理责任人。
> （八）高速公路、公路、高速铁路、铁路、轨道交通设施，管理单位为管理责任人。
> （九）村庄，村民委员会为管理责任人。
> 不能确定生活垃圾分类投放管理责任人的，由所在地镇人民政府、街道办事处作为管理责任人或者由其指定管理责任人。

[第 11 条 · 住宅小区责任人 · 查看 Lean 形式化](芜湖市生活垃圾分类管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区责任人。住宅小区按物业管理、业主委员会、居委会或村委会三个分支确定具体主体。 -/
def article11 (propertyManaged ownersCommittee : Bool) (candidate : Nat) : Bool :=
  candidate == (if propertyManaged then 0 else if ownersCommittee then 1 else 2)
theorem propertyServiceIsResponsible (committee : Bool) : article11 true committee 0 = true := by simp [article11]
example : article11 false true 1 = true := by decide
example : article11 false false 1 = false := by decide
```

</details>

> 第二十三条　本条例自2024年6月1日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](芜湖市生活垃圾分类管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按档案原文第二十三条载明的2024年6月1日建模，日期采用八位数字。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article23 (day : Nat) : Bool :=
  20240601 ≤ day
theorem commencementDateIncluded  : article23 20240601 = true := by decide
example : article23 20240602 = true := by decide
example : article23 20240531 = false := by decide
```

</details>

### [芜湖市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf)

2018年10月31日通过，2018年11月23日安徽省人大常委会批准。

> 第三条　本条例所称电梯，是指动力驱动，利用沿刚性导轨运行的箱体或者沿固定线路运行的梯级（踏步），进行升降或者平行运送人、货物的机电设备，包括载人（货）电梯、自动扶梯、自动人行道等，但不包括仅供单一住户使用的家用电梯。

[第 3 条 · 电梯定义及家用电梯排除 · 查看 Lean 形式化](芜湖市电梯安全管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯定义及家用电梯排除。在机电设备、动力驱动、运行方式、运输方向与运送对象均符合时纳入定义，但排除仅供单一住户使用的家用电梯。 -/
def elevator (electromechanical powered guidedCab fixedRouteSteps lifts movesHorizontally carriesPeople carriesGoods singleHouseholdHome : Bool) : Bool :=
  electromechanical && powered && (guidedCab || fixedRouteSteps) &&
    (lifts || movesHorizontally) && (carriesPeople || carriesGoods) && !singleHouseholdHome

theorem single_household_home_elevator_excluded (m p cab steps lift horiz people goods : Bool) :
    elevator m p cab steps lift horiz people goods true = false := by
  simp [elevator]

example : elevator true true false true false true true false false = true := by decide
example : elevator true true true false true false true false true = false := by decide
```

</details>

> 第二十二条  电梯维护保养单位应当建立二十四小时值班制度，接到乘客被困电梯报告后，应当在规定时间内到达现场实施救援。电梯位于市区的，应当在三十分钟内到达现场；电梯位于其他区域的，应当在一小时内到达现场。

[第 22 条 · 到场救援时限 · 查看 Lean 形式化](芜湖市电梯安全管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def arrivesOnTime (elapsedSeconds : Nat) (inUrbanArea : Bool) : Prop :=
  elapsedSeconds ≤ (if inUrbanArea then 1800 else 3600)

theorem between_deadlines_iff_outside_urban_area (elapsedSeconds : Nat) (inUrbanArea : Bool)
    (afterUrbanDeadline : 1800 < elapsedSeconds) (withinOutsideDeadline : elapsedSeconds ≤ 3600) :
    arrivesOnTime elapsedSeconds inUrbanArea ↔ inUrbanArea = false := by
  cases inUrbanArea <;> simp [arrivesOnTime, withinOutsideDeadline] <;> omega

example : arrivesOnTime 1800 true := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 1801 true := by unfold arrivesOnTime; decide
example : arrivesOnTime 3600 false := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 3601 false := by unfold arrivesOnTime; decide
```

</details>

### [芜湖铁画保护和发展条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead)

施行日 2017-01-01。

> 第十八条　市和有关县（区）人民政府应当保护、恢复或者修建反映芜湖铁画历史、体现芜湖铁画特色且与芜湖铁画锻制技艺直接关联的建筑物、场所、遗迹及其附属物，具备条件的应当免费向公众开放。

[第 18 条 · 相关建筑物、场所、遗迹及附属物的免费开放 · 查看 Lean 形式化](芜湖铁画保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关建筑物、场所、遗迹及附属物的免费开放。反映芜湖铁画历史、体现其特色并与锻制技艺直接关联的对象，具备条件时应免费向公众开放 -/
def ironPaintingFreeOpening (reflectsHistory showsFeatures directlyAssociated ready : Bool) : Bool :=
  reflectsHistory && showsFeatures && directlyAssociated && ready

theorem freeOpeningRequiresDirectAssociation (reflectsHistory showsFeatures ready : Bool) :
    ironPaintingFreeOpening reflectsHistory showsFeatures false ready = false := by
  simp [ironPaintingFreeOpening]

example : ironPaintingFreeOpening true true true true = true := by decide
example : ironPaintingFreeOpening true true true false = false := by decide
```

</details>

> 第二十五条　芜湖铁画锻制技艺代表性传承人、芜湖铁画大师和从事芜湖铁画制作的工艺美术大师创办企业或者建立个人工作室的，享受市和有关县（区）人民政府的创业扶持政策。

[第 25 条 · 市和有关县区的创业扶持 · 查看 Lean 形式化](芜湖铁画保护和发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和有关县区的创业扶持。代表性传承人、芜湖铁画大师或者从事芜湖铁画制作的工艺美术大师，在创办企业或建立个人工作室时享受创业扶持政策 -/
def ironPaintingBusinessSupport
    (representativeInheritor wuhuMaster artsCraftsMaster makesWuhuIronPainting startsEnterprise opensStudio : Bool) : Bool :=
  (representativeInheritor || wuhuMaster || (artsCraftsMaster && makesWuhuIronPainting)) &&
    (startsEnterprise || opensStudio)

theorem studioQualifiesForBusinessSupport
    (representativeInheritor wuhuMaster artsCraftsMaster makesWuhuIronPainting : Bool) :
    ironPaintingBusinessSupport representativeInheritor wuhuMaster artsCraftsMaster makesWuhuIronPainting false true =
      (representativeInheritor || wuhuMaster || (artsCraftsMaster && makesWuhuIronPainting)) := by
  simp [ironPaintingBusinessSupport]

example : ironPaintingBusinessSupport false false true true false true = true := by decide
example : ironPaintingBusinessSupport false false true false true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [芜湖市人民代表大会及其常务委员会立法程序规定](原文/芜湖市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec) | 32 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 过半数](条文补录101.lean#L26) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 23 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 24 条 · 期限余量](数值规则.lean#L11) · [第 25 条 · 日数余量](条文补录001.lean#L14) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L25) · [第 28 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L42) · [30](芜湖市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L28) |
| [芜湖市养犬管理条例](原文/芜湖市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L57) · [第 8 条 · 并列三项任务](条文补录1101.lean#L78) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 14 条 · 工作日数余量](条文补录001.lean#L54) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 免费办理](条文补录1201.lean#L13) · [第 17 条 · 分项义务](条文补录301.lean#L31) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 义务](行为规范001.lean#L61) · [21](芜湖市养犬管理条例.lean#L11) · [第 22 条 · 期限余量](数值规则.lean#L39) · [23](芜湖市养犬管理条例.lean#L55) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 条件义务](条文补录401.lean#L54) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [27](芜湖市养犬管理条例.lean#L74) · [第 28 条 · 罚款区间](条文补录001.lean#L69) · [第 29 条 · 任一情形](条文补录001.lean#L83) · [第 30 条 · 罚款区间](条文补录001.lean#L99) · [第 31 条 · 任一情形](条文补录001.lean#L112) · [第 32 条 · 责令事项核对](条文补录2601.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L128) · [第 34 条 · 及时办理](条文补录1201.lean#L26) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [36](芜湖市养犬管理条例.lean#L29) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L13) · [第 38 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L65) · [第 40 条 · 何时开始施行](条文补录14201.lean#L14) |
| [芜湖市城市管理条例](原文/芜湖市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 8 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [第 10 条 · 条件义务](条文补录401.lean#L67) · [第 11 条 · 义务](行为规范001.lean#L72) · [第 12 条 · 规定要求核对](条文补录1401.lean#L13) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 14 条 · 禁止](行为规范001.lean#L76) · [15](芜湖市城市管理条例.lean#L11) · [第 16 条 · 分项义务](条文补录301.lean#L54) · [第 17 条 · 开展活动](条文补录1701.lean#L51) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 19 条 · 直接负责事项](条文补录801.lean#L11) · [第 20 条 · 期限余量](数值规则.lean#L53) · [第 21 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 加强工作](条文补录1701.lean#L64) · [第 23 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 26 条 · 支持事项](条文补录1501.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L84) · [第 28 条 · 主体许可行为](条文补录901.lean#L12) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L88) · [第 31 条 · 罚款区间](条文补录001.lean#L141) · [第 32 条 · 罚款区间](条文补录001.lean#L154) · [第 33 条 · 罚款区间](条文补录001.lean#L169) · [34](芜湖市城市管理条例.lean#L40) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 36 条 · 罚款区间](条文补录001.lean#L183) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 法律法规转致](条文补录1001.lean#L26) · [第 39 条 · 主体许可行为](条文补录901.lean#L25) · [第 40 条 · 何时开始施行](条文补录001.lean#L196) |
| [芜湖市居家养老服务条例](原文/芜湖市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L77) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 鼓励事项](条文补录1501.lean#L54) · [第 9 条 · 条件义务](条文补录401.lean#L80) · [第 10 条 · 鼓励事项](条文补录1501.lean#L68) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L93) · [第 17 条 · 支持事项](条文补录1501.lean#L82) · [第 18 条 · 明示途径核对](条文补录2701.lean#L12) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 20 条 · 义务](行为规范001.lean#L12) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 22 条 · 并列两项任务](条文补录1101.lean#L91) · [23](芜湖市居家养老服务条例.lean#L11) · [第 24 条 · 层级履行核对](条文补录4701.lean#L13) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [芜湖市建筑垃圾管理条例](原文/芜湖市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 并列三项任务](条文补录1101.lean#L104) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 并列两项任务](条文补录1101.lean#L117) · [第 8 条 · 鼓励事项](条文补录1501.lean#L124) · [第 9 条 · 义务](行为规范001.lean#L95) · [第 10 条 · 义务](行为规范001.lean#L99) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 12 条 · 义务](行为规范001.lean#L103) · [第 13 条 · 义务](行为规范001.lean#L107) · [第 14 条 · 禁止行为](条文补录001.lean#L209) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 分项义务](条文补录301.lean#L130) · [第 18 条 · 禁止行为](条文补录001.lean#L225) · [第 19 条 · 条件义务](条文补录401.lean#L106) · [第 20 条 · 支持职责核对](条文补录2801.lean#L13) · [第 21 条 · 鼓励事项](条文补录1501.lean#L138) · [第 22 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 23 条 · 主体权利行使](条文补录901.lean#L38) · [第 24 条 · 义务](行为规范001.lean#L111) · [第 25 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L241) · [第 27 条 · 罚款区间](数值规则.lean#L68) · [第 28 条 · 罚款区间](条文补录001.lean#L256) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L91) · [31](芜湖市建筑垃圾管理条例.lean#L11) · [第 32 条 · 何时开始施行](条文补录14401.lean#L14) |
| [芜湖市房屋使用安全管理条例](原文/芜湖市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 并列四项任务](条文补录1101.lean#L130) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L26) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [10](芜湖市房屋使用安全管理条例.lean#L11) · [第 11 条 · 分项禁止](条文补录301.lean#L148) · [第 12 条 · 周期办理](条文补录1201.lean#L39) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L119) · [第 15 条 · 义务](行为规范001.lean#L118) · [第 16 条 · 禁止](行为规范001.lean#L122) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 20 条 · 禁止](行为规范001.lean#L126) · [第 21 条 · 立即办理](条文补录1201.lean#L52) · [第 22 条 · 罚款区间](条文补录001.lean#L270) · [第 23 条 · 罚款区间](条文补录001.lean#L284) · [第 24 条 · 罚款区间](条文补录001.lean#L297) · [第 25 条 · 罚款区间](条文补录001.lean#L310) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 27 条 · 法律法规转致](条文补录1001.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L130) · [29](施行日期.lean#L1) |
| [芜湖市文明行为促进条例](原文/芜湖市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L170) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 鼓励事项](条文补录1501.lean#L152) · [第 8 条 · 义务](行为规范001.lean#L19) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 11 条 · 鼓励事项](条文补录1501.lean#L166) · [第 12 条 · 鼓励事项](条文补录1501.lean#L180) · [第 13 条 · 鼓励事项](条文补录1501.lean#L194) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 15 条 · 并列两项任务](条文补录1101.lean#L143) · [第 16 条 · 义务](行为规范001.lean#L23) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 20 条 · 鼓励事项](条文补录1501.lean#L208) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 22 条 · 加强工作](条文补录1701.lean#L77) · [第 23 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [24](芜湖市文明行为促进条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L27) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [27](芜湖市文明行为促进条例.lean#L26) · [第 28 条 · 法律行政法规转致](条文补录1001.lean#L117) · [第 29 条 · 何时开始施行](条文补录14201.lean#L42) |
| [芜湖市烟花爆竹燃放管理条例](原文/芜湖市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1) | 16 | [1](芜湖市烟花爆竹燃放管理条例.lean#L11) · [2](芜湖市烟花爆竹燃放管理条例.lean#L23) · [3](芜湖市烟花爆竹燃放管理条例.lean#L35) · [第 4 条 · 义务](行为规范001.lean#L171) · [第 5 条 · 并列义务](条文补录401.lean#L158) · [第 6 条 · 分句条件义务](条文补录601.lean#L66) · [7](芜湖市烟花爆竹燃放管理条例.lean#L46) · [8](芜湖市烟花爆竹燃放管理条例.lean#L66) · [9](芜湖市烟花爆竹燃放管理条例.lean#L78) · [10](芜湖市烟花爆竹燃放管理条例.lean#L89) · [11](芜湖市烟花爆竹燃放管理条例.lean#L103) · [第 12 条 · 期限余量](数值规则.lean#L98) · [第 13 条 · 罚款上限](条文补录101.lean#L55) · [14](芜湖市烟花爆竹燃放管理条例.lean#L116) · [第 15 条 · 法律法规转致](条文补录1001.lean#L143) · [16](芜湖市烟花爆竹燃放管理条例.lean#L130) |
| [芜湖市爱国卫生条例](原文/芜湖市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2) | 23 | [1](芜湖市爱国卫生条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L265) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L178) · [第 5 条 · 义务](行为规范001.lean#L182) · [第 6 条 · 义务](行为规范001.lean#L186) · [第 7 条 · 义务](行为规范001.lean#L190) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L194) · [第 11 条 · 加强工作](条文补录1701.lean#L142) · [第 12 条 · 义务](行为规范001.lean#L198) · [第 13 条 · 义务](行为规范001.lean#L202) · [第 14 条 · 义务](行为规范001.lean#L206) · [15](芜湖市爱国卫生条例.lean#L22) · [第 16 条 · 推进职责核对](条文补录2801.lean#L78) · [第 17 条 · 并列三项任务](条文补录1101.lean#L182) · [第 18 条 · 各级职责](条文补录701.lean#L14) · [第 19 条 · 义务](行为规范001.lean#L210) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 22 条 · 法律法规转致](条文补录1001.lean#L156) · [第 23 条 · 何时开始施行](条文补录001.lean#L365) |
| [芜湖市瓶装燃气管理条例](原文/芜湖市瓶装燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L281) · [3](芜湖市瓶装燃气管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 并列义务](条文补录401.lean#L171) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [9](芜湖市瓶装燃气管理条例.lean#L22) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L217) · [12](芜湖市瓶装燃气管理条例.lean#L45) · [第 13 条 · 义务](行为规范001.lean#L221) · [第 14 条 · 分项义务](条文补录301.lean#L297) · [第 15 条 · 禁止行为](条文补录001.lean#L378) · [第 16 条 · 义务](行为规范001.lean#L225) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 18 条 · 禁止行为](条文补录001.lean#L402) · [第 19 条 · 分项义务](条文补录301.lean#L318) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 义务](行为规范001.lean#L229) · [第 23 条 · 组织职责核对](条文补录2801.lean#L91) · [第 24 条 · 立即办理](条文补录1201.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L237) · [第 27 条 · 义务](行为规范001.lean#L241) · [第 28 条 · 主体权利行使](条文补录901.lean#L64) · [第 29 条 · 罚款区间](数值规则.lean#L112) · [第 30 条 · 罚款上限](条文补录101.lean#L66) · [第 31 条 · 罚款区间](条文补录001.lean#L421) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L169) · [第 34 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L245) · [第 36 条 · 何时开始施行](条文补录14201.lean#L56) |
| [芜湖市生活垃圾分类管理条例](原文/芜湖市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L339) · [3](芜湖市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 并列两项任务](条文补录1101.lean#L195) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 普遍义务](条文补录701.lean#L53) · [11](芜湖市生活垃圾分类管理条例.lean#L28) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 13 条 · 条件许可行为](条文补录901.lean#L77) · [第 14 条 · 分项义务](条文补录301.lean#L355) · [第 15 条 · 分项义务](条文补录301.lean#L376) · [第 16 条 · 义务](行为规范001.lean#L252) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 18 条 · 罚款区间](条文补录001.lean#L435) · [第 19 条 · 罚款区间](条文补录001.lean#L448) · [第 20 条 · 罚款区间](数值规则.lean#L125) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L182) · [23](芜湖市生活垃圾分类管理条例.lean#L49) |
| [芜湖市电梯安全管理条例](原文/芜湖市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf) | 35 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L395) · [3](芜湖市电梯安全管理条例.lean#L42) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 并列两项任务](条文补录1101.lean#L208) · [第 7 条 · 并列两项任务](条文补录1101.lean#L221) · [第 8 条 · 条件禁止](条文补录401.lean#L210) · [第 9 条 · 条件禁止](条文补录401.lean#L223) · [第 10 条 · 义务](行为规范001.lean#L259) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 规定要求核对](条文补录1401.lean#L39) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 14 条 · 分项义务](条文补录301.lean#L411) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 16 条 · 禁止行为](条文补录001.lean#L464) · [第 17 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 18 条 · 数量上限](条文补录101.lean#L77) · [第 19 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 20 条 · 义务](行为规范001.lean#L263) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [22](芜湖市电梯安全管理条例.lean#L16) · [第 23 条 · 条件义务](条文补录401.lean#L236) · [第 24 条 · 并列义务](条文补录401.lean#L249) · [第 25 条 · 会同办理](条文补录1201.lean#L78) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 28 条 · 罚款区间](条文补录001.lean#L487) · [第 29 条 · 限期指令核对](条文补录2601.lean#L26) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 31 条 · 罚款区间](条文补录001.lean#L500) · [第 32 条 · 罚款区间](条文补录001.lean#L513) · [第 33 条 · 法律法规转致](条文补录1001.lean#L208) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 35 条 · 何时开始施行](条文补录14201.lean#L70) |
| [芜湖铁画保护和发展条例](原文/芜湖铁画保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L430) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 义务](行为规范001.lean#L270) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 主体许可行为](条文补录901.lean#L90) · [第 8 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L274) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 分项义务](条文补录301.lean#L446) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 15 条 · 义务](行为规范001.lean#L278) · [第 16 条 · 义务](行为规范001.lean#L282) · [第 17 条 · 义务](行为规范001.lean#L286) · [18](芜湖铁画保护和发展条例.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L290) · [第 20 条 · 义务](行为规范001.lean#L294) · [第 21 条 · 分项禁止](条文补录301.lean#L465) · [第 22 条 · 周期办理](条文补录1201.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L298) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [25](芜湖铁画保护和发展条例.lean#L26) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 27 条 · 义务](行为规范001.lean#L302) · [第 28 条 · 义务](行为规范001.lean#L306) · [第 29 条 · 义务](行为规范001.lean#L310) · [第 30 条 · 义务](行为规范001.lean#L314) · [第 31 条 · 推动职责核对](条文补录2801.lean#L104) · [第 32 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 33 条 · 禁止行为](条文补录001.lean#L526) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 35 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 39 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 40 条 · 何时开始施行](条文补录001.lean#L542) |
| [芜湖市优化营商环境条例](原文/芜湖市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L34) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 期限余量](数值规则.lean#L24) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L38) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 12 条 · 并列两项任务](条文补录1101.lean#L13) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 15 条 · 并列四项任务](条文补录1101.lean#L26) · [第 16 条 · 并列三项任务](条文补录1101.lean#L39) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 18 条 · 义务](行为规范001.lean#L42) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L46) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 并列四项任务](条文补录1101.lean#L65) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 28 条 · 并列行为核对](条文补录2301.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L50) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 31 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 32 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 33 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 34 条 · 何时开始施行](条文补录001.lean#L41) |
| [芜湖市河道管理条例](原文/芜湖市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L186) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 阶段义务](条文补录501.lean#L28) · [第 7 条 · 并列公开核对](条文补录2301.lean#L54) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 11 条 · 并列行为核对](条文补录2301.lean#L68) · [第 12 条 · 义务](行为规范001.lean#L137) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 15 条 · 组织开展职责核对](条文补录2801.lean#L39) · [第 16 条 · 分项禁止](条文补录301.lean#L204) · [第 17 条 · 条件义务](条文补录401.lean#L145) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 19 条 · 加强工作](条文补录1701.lean#L103) · [第 20 条 · 并列两项任务](条文补录1101.lean#L156) · [第 21 条 · 推动职责核对](条文补录2801.lean#L52) · [第 22 条 · 主体权利行使](条文补录901.lean#L51) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 25 条 · 何时开始施行](条文补录001.lean#L323) |
| [芜湖市海绵城市建设管理条例](原文/芜湖市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L229) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 并列三项任务](条文补录1101.lean#L169) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 8 条 · 组织活动](条文补录1701.lean#L129) · [第 9 条 · 办理程度核对](条文补录2501.lean#L26) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L144) · [第 12 条 · 义务](行为规范001.lean#L148) · [第 13 条 · 义务](行为规范001.lean#L152) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L156) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 组织职责核对](条文补录2801.lean#L65) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 19 条 · 分项义务](条文补录301.lean#L245) · [第 20 条 · 禁止](行为规范001.lean#L164) · [第 21 条 · 罚款区间](条文补录001.lean#L336) · [第 22 条 · 罚款区间](数值规则.lean#L82) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 26 条 · 何时开始施行](条文补录001.lean#L352) |
