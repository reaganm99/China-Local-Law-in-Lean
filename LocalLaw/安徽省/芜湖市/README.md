# 芜湖市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **490 条**，0 件条数待核。已开始 16 件，含 445 条规则和 14 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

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

### [芜湖市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf)

2018年10月31日通过，2018年11月23日安徽省人大常委会批准。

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

### [芜湖市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5)

索引公布日 2026-01-13。

> 第二十九条　本条例自2026年7月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [芜湖市人民代表大会及其常务委员会立法程序规定](原文/芜湖市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec) | 32 | [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 过半数](条文补录101.lean#L26) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 23 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 24 条 · 期限余量](数值规则.lean#L11) · [第 25 条 · 日数余量](条文补录001.lean#L14) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L25) · [第 28 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L42) · [30](芜湖市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 32 条 · 施行日](条文补录001.lean#L28) |
| [芜湖市养犬管理条例](原文/芜湖市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L57) · [第 8 条 · 并列三项任务](条文补录1101.lean#L78) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 14 条 · 工作日数余量](条文补录001.lean#L54) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 免费办理](条文补录1201.lean#L13) · [第 17 条 · 分项义务](条文补录301.lean#L31) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 义务](行为规范001.lean#L61) · [21](芜湖市养犬管理条例.lean#L11) · [第 22 条 · 期限余量](数值规则.lean#L39) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 条件义务](条文补录401.lean#L54) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 罚款区间](条文补录001.lean#L69) · [第 29 条 · 任一情形](条文补录001.lean#L83) · [第 30 条 · 罚款区间](条文补录001.lean#L99) · [第 31 条 · 任一情形](条文补录001.lean#L112) · [第 32 条 · 责令事项核对](条文补录2601.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L128) · [第 34 条 · 及时办理](条文补录1201.lean#L26) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [36](芜湖市养犬管理条例.lean#L29) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L13) · [第 38 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L65) · [第 40 条 · 施行日](条文补录14201.lean#L14) |
| [芜湖市城市管理条例](原文/芜湖市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 8 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [第 10 条 · 条件义务](条文补录401.lean#L67) · [第 11 条 · 义务](行为规范001.lean#L72) · [第 12 条 · 规定要求核对](条文补录1401.lean#L13) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 14 条 · 禁止](行为规范001.lean#L76) · [15](芜湖市城市管理条例.lean#L11) · [第 16 条 · 分项义务](条文补录301.lean#L54) · [第 17 条 · 开展活动](条文补录1701.lean#L51) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 19 条 · 直接负责事项](条文补录801.lean#L11) · [第 20 条 · 期限余量](数值规则.lean#L53) · [第 21 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 加强工作](条文补录1701.lean#L64) · [第 23 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 26 条 · 支持事项](条文补录1501.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L84) · [第 28 条 · 主体许可行为](条文补录901.lean#L12) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L88) · [第 31 条 · 罚款区间](条文补录001.lean#L141) · [第 32 条 · 罚款区间](条文补录001.lean#L154) · [第 33 条 · 罚款区间](条文补录001.lean#L169) · [34](芜湖市城市管理条例.lean#L40) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 36 条 · 罚款区间](条文补录001.lean#L183) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 法律法规转致](条文补录1001.lean#L26) · [第 39 条 · 主体许可行为](条文补录901.lean#L25) · [第 40 条 · 施行日](条文补录001.lean#L196) |
| [芜湖市居家养老服务条例](原文/芜湖市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L77) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 鼓励事项](条文补录1501.lean#L54) · [第 9 条 · 条件义务](条文补录401.lean#L80) · [第 10 条 · 鼓励事项](条文补录1501.lean#L68) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L93) · [第 17 条 · 支持事项](条文补录1501.lean#L82) · [第 18 条 · 明示途径核对](条文补录2701.lean#L12) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 20 条 · 义务](行为规范001.lean#L12) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 22 条 · 并列两项任务](条文补录1101.lean#L91) · [23](芜湖市居家养老服务条例.lean#L11) · [第 24 条 · 层级履行核对](条文补录4701.lean#L13) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 法律法规转致](条文补录1001.lean#L65) · [第 30 条 · 施行日](条文补录14201.lean#L28) |
| [芜湖市文明行为促进条例](原文/芜湖市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L170) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 鼓励事项](条文补录1501.lean#L152) · [第 8 条 · 义务](行为规范001.lean#L19) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 11 条 · 鼓励事项](条文补录1501.lean#L166) · [第 12 条 · 鼓励事项](条文补录1501.lean#L180) · [第 13 条 · 鼓励事项](条文补录1501.lean#L194) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 15 条 · 并列两项任务](条文补录1101.lean#L143) · [第 16 条 · 义务](行为规范001.lean#L23) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 20 条 · 鼓励事项](条文补录1501.lean#L208) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 22 条 · 加强工作](条文补录1701.lean#L77) · [第 23 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [24](芜湖市文明行为促进条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L27) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [27](芜湖市文明行为促进条例.lean#L26) · [第 28 条 · 法律行政法规转致](条文补录1001.lean#L117) · [第 29 条 · 施行日](条文补录14201.lean#L42) |
| [芜湖市电梯安全管理条例](原文/芜湖市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf) | 35 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L395) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 并列两项任务](条文补录1101.lean#L208) · [第 7 条 · 并列两项任务](条文补录1101.lean#L221) · [第 8 条 · 条件禁止](条文补录401.lean#L210) · [第 9 条 · 条件禁止](条文补录401.lean#L223) · [第 10 条 · 义务](行为规范001.lean#L259) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 规定要求核对](条文补录1401.lean#L39) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 14 条 · 分项义务](条文补录301.lean#L411) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 16 条 · 禁止行为](条文补录001.lean#L464) · [第 17 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 18 条 · 数量上限](条文补录101.lean#L77) · [第 19 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 20 条 · 义务](行为规范001.lean#L263) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [22](芜湖市电梯安全管理条例.lean#L16) · [第 23 条 · 条件义务](条文补录401.lean#L236) · [第 24 条 · 并列义务](条文补录401.lean#L249) · [第 25 条 · 会同办理](条文补录1201.lean#L78) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 28 条 · 罚款区间](条文补录001.lean#L487) · [第 29 条 · 限期指令核对](条文补录2601.lean#L26) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 31 条 · 罚款区间](条文补录001.lean#L500) · [第 32 条 · 罚款区间](条文补录001.lean#L513) · [第 33 条 · 法律法规转致](条文补录1001.lean#L208) · [第 35 条 · 施行日](条文补录14201.lean#L70) |
| [芜湖铁画保护和发展条例](原文/芜湖铁画保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L430) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 义务](行为规范001.lean#L270) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 主体许可行为](条文补录901.lean#L90) · [第 8 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L274) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 13 条 · 分项义务](条文补录301.lean#L446) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 15 条 · 义务](行为规范001.lean#L278) · [第 16 条 · 义务](行为规范001.lean#L282) · [第 17 条 · 义务](行为规范001.lean#L286) · [18](芜湖铁画保护和发展条例.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L290) · [第 20 条 · 义务](行为规范001.lean#L294) · [第 21 条 · 分项禁止](条文补录301.lean#L465) · [第 22 条 · 周期办理](条文补录1201.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L298) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [25](芜湖铁画保护和发展条例.lean#L26) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 27 条 · 义务](行为规范001.lean#L302) · [第 28 条 · 义务](行为规范001.lean#L306) · [第 29 条 · 义务](行为规范001.lean#L310) · [第 30 条 · 义务](行为规范001.lean#L314) · [第 31 条 · 推动职责核对](条文补录2801.lean#L104) · [第 32 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 33 条 · 禁止行为](条文补录001.lean#L526) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 35 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 39 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 40 条 · 施行日](条文补录001.lean#L542) |
| [芜湖市优化营商环境条例](原文/芜湖市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L34) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 期限余量](数值规则.lean#L24) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L38) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 12 条 · 并列两项任务](条文补录1101.lean#L13) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 15 条 · 并列四项任务](条文补录1101.lean#L26) · [第 16 条 · 并列三项任务](条文补录1101.lean#L39) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 18 条 · 义务](行为规范001.lean#L42) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L46) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 并列四项任务](条文补录1101.lean#L65) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 28 条 · 并列行为核对](条文补录2301.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L50) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 31 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 32 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 33 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 34 条 · 施行日](条文补录001.lean#L41) |
| [芜湖市建筑垃圾管理条例](原文/芜湖市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 并列三项任务](条文补录1101.lean#L104) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 并列两项任务](条文补录1101.lean#L117) · [第 8 条 · 鼓励事项](条文补录1501.lean#L124) · [第 9 条 · 义务](行为规范001.lean#L95) · [第 10 条 · 义务](行为规范001.lean#L99) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 12 条 · 义务](行为规范001.lean#L103) · [第 13 条 · 义务](行为规范001.lean#L107) · [第 14 条 · 禁止行为](条文补录001.lean#L209) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 分项义务](条文补录301.lean#L130) · [第 18 条 · 禁止行为](条文补录001.lean#L225) · [第 19 条 · 条件义务](条文补录401.lean#L106) · [第 20 条 · 支持职责核对](条文补录2801.lean#L13) · [第 21 条 · 鼓励事项](条文补录1501.lean#L138) · [第 22 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 23 条 · 主体权利行使](条文补录901.lean#L38) · [第 24 条 · 义务](行为规范001.lean#L111) · [第 25 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L241) · [第 27 条 · 罚款区间](数值规则.lean#L68) · [第 28 条 · 罚款区间](条文补录001.lean#L256) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 施行日](条文补录14401.lean#L14) |
| [芜湖市房屋使用安全管理条例](原文/芜湖市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 并列四项任务](条文补录1101.lean#L130) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L26) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 11 条 · 分项禁止](条文补录301.lean#L148) · [第 12 条 · 周期办理](条文补录1201.lean#L39) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L119) · [第 15 条 · 义务](行为规范001.lean#L118) · [第 16 条 · 禁止](行为规范001.lean#L122) · [第 17 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 20 条 · 禁止](行为规范001.lean#L126) · [第 21 条 · 立即办理](条文补录1201.lean#L52) · [第 22 条 · 罚款区间](条文补录001.lean#L270) · [第 23 条 · 罚款区间](条文补录001.lean#L284) · [第 24 条 · 罚款区间](条文补录001.lean#L297) · [第 25 条 · 罚款区间](条文补录001.lean#L310) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 27 条 · 法律法规转致](条文补录1001.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L130) · [29](施行日期.lean#L1) |
| [芜湖市河道管理条例](原文/芜湖市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L186) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 阶段义务](条文补录501.lean#L28) · [第 7 条 · 并列公开核对](条文补录2301.lean#L54) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 11 条 · 并列行为核对](条文补录2301.lean#L68) · [第 12 条 · 义务](行为规范001.lean#L137) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 15 条 · 组织开展职责核对](条文补录2801.lean#L39) · [第 16 条 · 分项禁止](条文补录301.lean#L204) · [第 17 条 · 条件义务](条文补录401.lean#L145) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 19 条 · 加强工作](条文补录1701.lean#L103) · [第 20 条 · 并列两项任务](条文补录1101.lean#L156) · [第 21 条 · 推动职责核对](条文补录2801.lean#L52) · [第 22 条 · 主体权利行使](条文补录901.lean#L51) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 25 条 · 施行日](条文补录001.lean#L323) |
| [芜湖市海绵城市建设管理条例](原文/芜湖市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L229) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 并列三项任务](条文补录1101.lean#L169) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 8 条 · 组织活动](条文补录1701.lean#L129) · [第 9 条 · 办理程度核对](条文补录2501.lean#L26) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L144) · [第 12 条 · 义务](行为规范001.lean#L148) · [第 13 条 · 义务](行为规范001.lean#L152) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L156) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 组织职责核对](条文补录2801.lean#L65) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 19 条 · 分项义务](条文补录301.lean#L245) · [第 20 条 · 禁止](行为规范001.lean#L164) · [第 21 条 · 罚款区间](条文补录001.lean#L336) · [第 22 条 · 罚款区间](数值规则.lean#L82) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 26 条 · 施行日](条文补录001.lean#L352) |
| [芜湖市烟花爆竹燃放管理条例](原文/芜湖市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1) | 16 | [第 4 条 · 义务](行为规范001.lean#L171) · [第 5 条 · 并列义务](条文补录401.lean#L158) · [第 6 条 · 分句条件义务](条文补录601.lean#L66) · [第 12 条 · 期限余量](数值规则.lean#L98) · [第 13 条 · 罚款上限](条文补录101.lean#L55) · [第 15 条 · 法律法规转致](条文补录1001.lean#L143) |
| [芜湖市爱国卫生条例](原文/芜湖市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2) | 23 | [第 2 条 · 地域和事项](条文补录301.lean#L265) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L178) · [第 5 条 · 义务](行为规范001.lean#L182) · [第 6 条 · 义务](行为规范001.lean#L186) · [第 7 条 · 义务](行为规范001.lean#L190) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L194) · [第 11 条 · 加强工作](条文补录1701.lean#L142) · [第 12 条 · 义务](行为规范001.lean#L198) · [第 13 条 · 义务](行为规范001.lean#L202) · [第 14 条 · 义务](行为规范001.lean#L206) · [第 16 条 · 推进职责核对](条文补录2801.lean#L78) · [第 17 条 · 并列三项任务](条文补录1101.lean#L182) · [第 18 条 · 各级职责](条文补录701.lean#L14) · [第 19 条 · 义务](行为规范001.lean#L210) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 22 条 · 法律法规转致](条文补录1001.lean#L156) · [第 23 条 · 施行日](条文补录001.lean#L365) |
| [芜湖市瓶装燃气管理条例](原文/芜湖市瓶装燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L281) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 并列义务](条文补录401.lean#L171) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L217) · [第 13 条 · 义务](行为规范001.lean#L221) · [第 14 条 · 分项义务](条文补录301.lean#L297) · [第 15 条 · 禁止行为](条文补录001.lean#L378) · [第 16 条 · 义务](行为规范001.lean#L225) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 18 条 · 禁止行为](条文补录001.lean#L402) · [第 19 条 · 分项义务](条文补录301.lean#L318) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 义务](行为规范001.lean#L229) · [第 23 条 · 组织职责核对](条文补录2801.lean#L91) · [第 24 条 · 立即办理](条文补录1201.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L237) · [第 27 条 · 义务](行为规范001.lean#L241) · [第 28 条 · 主体权利行使](条文补录901.lean#L64) · [第 29 条 · 罚款区间](数值规则.lean#L112) · [第 30 条 · 罚款上限](条文补录101.lean#L66) · [第 31 条 · 罚款区间](条文补录001.lean#L421) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L169) · [第 34 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L245) · [第 36 条 · 施行日](条文补录14201.lean#L56) |
| [芜湖市生活垃圾分类管理条例](原文/芜湖市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L339) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 并列两项任务](条文补录1101.lean#L195) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 普遍义务](条文补录701.lean#L53) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 13 条 · 条件许可行为](条文补录901.lean#L77) · [第 14 条 · 分项义务](条文补录301.lean#L355) · [第 15 条 · 分项义务](条文补录301.lean#L376) · [第 16 条 · 义务](行为规范001.lean#L252) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 18 条 · 罚款区间](条文补录001.lean#L435) · [第 19 条 · 罚款区间](条文补录001.lean#L448) · [第 20 条 · 罚款区间](数值规则.lean#L125) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L182) |
