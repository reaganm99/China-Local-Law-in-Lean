# 赣州市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 768 / 768 个可计条号，其中 751 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [赣南客家围屋保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c)

索引公布日 2020-04-20，施行日 2020-04-20。

> 第二十三条　纳入保护名录的国有赣南客家围屋由使用人负责维护和修缮；非国有赣南客家围屋由所有人负责维护和修缮，所有人、使用人、管理人另有约定的，从其约定；所有权不明的，由县级人民政府负责。
> 纳入保护名录的赣南客家围屋有损毁危险，所有人不具备修缮能力的，县级人民政府应当给予帮助。所有人具备修缮能力而拒不依法履行修缮义务的，市、县级人民政府可以给予抢救修缮，所需费用由所有人负担。

[第 23 条 · 第一款国有围屋及非国有围屋权属明确的默认责任 · 查看 Lean 形式化](赣南客家围屋保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款国有围屋及非国有围屋权属明确的默认责任。保护名录内国有围屋由使用人负责，权属明确且无另约的非国有围屋由所有人负责 -/
inductive RepairParty where
  | user | owner
  deriving DecidableEq

def defaultRepairParty (listed stateOwned knownOwner agreement : Bool) : Option RepairParty :=
  if !listed then none
  else if stateOwned then some .user
  else if knownOwner && !agreement then some .owner else none

theorem knownPrivateHouseOwner (listed stateOwned knownOwner agreement : Bool)
    (hl : listed = true) (hs : stateOwned = false)
    (hk : knownOwner = true) (ha : agreement = false) :
    defaultRepairParty listed stateOwned knownOwner agreement = some .owner := by
  simp [defaultRepairParty, hl, hs, hk, ha]

example : defaultRepairParty true false true false = some .owner := by decide
example : defaultRepairParty true false true true = none := by decide
```

</details>

> 第二十五条　对第一类赣南客家围屋进行修缮，应当根据文物保护单位的级别报相应的文物主管部门批准；对第二类、第三类赣南客家围屋进行修缮，应当报所在地的县级人民政府文物主管部门批准，批准前应当征求赣南客家围屋所有人、使用人、管理人的意见。

[第 25 条 · 第二类、第三类围屋的修缮审批 · 查看 Lean 形式化](赣南客家围屋保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二类、第三类围屋的修缮审批。修缮须报所在地县级人民政府文物主管部门批准，批准前征求所有人、使用人及管理人意见 -/
def localRepairMeetsArticle25 (category : Nat) (countyApproval priorOwner priorUser priorManager : Bool) : Bool :=
  (category == 2 || category == 3) && countyApproval && priorOwner && priorUser && priorManager

theorem localRepairRequiresConsultation (category : Nat) (approval owner user manager : Bool)
    (h : localRepairMeetsArticle25 category approval owner user manager = true) :
    owner = true ∧ user = true ∧ manager = true := by
  simp [localRepairMeetsArticle25, Bool.and_eq_true] at h
  exact ⟨h.1.1.2, h.1.2, h.2⟩

example : localRepairMeetsArticle25 3 true true true true = true := by decide
example : localRepairMeetsArticle25 2 true true true false = false := by decide
```

</details>

### [赣南脐橙保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb)

索引公布日 2023-10-12，施行日 2024-01-01。

> 第四条　市、县（市、区）人民政府应当将赣南脐橙产业发展与保护纳入本级国民经济和社会发展规划，将赣南脐橙产业发展资金列入本级财政预算，建立健全协调机制，制定和完善政策措施，研究解决重大问题。
> 乡（镇）人民政府、街道办事处应当做好本辖区内的赣南脐橙产业发展与保护工作，协助县（市、区）有关部门做好新开发脐橙果园（含恢复重建）联审联办、柑橘黄龙病防控等工作，依法制止损害赣南脐橙产业发展与保护的违法行为并配合相关部门调查处理。
> 村（居）民委员会应当在乡（镇）人民政府、街道办事处的指导下做好相关工作，依法将赣南脐橙产业发展与保护工作的要求纳入村规民约、居民公约，发现相关违法行为，应当及时劝导并向乡（镇）人民政府、街道办事处报告。

[第 4 条 · 第一款市、县（市、区）政府的规划及预算义务 · 查看 Lean 形式化](赣南脐橙保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款市、县（市、区）政府的规划及预算义务。产业发展与保护纳入本级发展规划，产业发展资金纳入本级财政预算 -/
def orangePlanningAndBudgetComplete (plan budget : Bool) : Bool :=
  plan && budget

theorem planAloneInsufficient (plan budget : Bool) (missingBudget : budget = false) :
    orangePlanningAndBudgetComplete plan budget = false := by
  simp [orangePlanningAndBudgetComplete, missingBudget]

example : orangePlanningAndBudgetComplete true true = true := by decide
example : orangePlanningAndBudgetComplete true false = false := by decide
```

</details>

> 第四十条　本条例所称的赣南脐橙，是指在赣州市辖区内生产的，其产品质量符合赣南脐橙国家、地方标准的脐橙果品；赣南脐橙产业，包括苗木繁育、果树管理、果品加工销售等全链条生产经营活动。
> 本条例所称的赣南脐橙品牌，包括“赣南脐橙”特定产品名称、赣南脐橙地理标志证明商标和地理标志专用标志。

[第 40 条 · 第一款赣南脐橙果品定义 · 查看 Lean 形式化](赣南脐橙保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款赣南脐橙果品定义。在赣州市辖区内生产的脐橙果品，且产品质量符合有关国家和地方标准 -/
def isGannanOrange (navelOrange localProduction nationalQuality localQuality : Bool) : Bool :=
  navelOrange && localProduction && nationalQuality && localQuality

theorem outsideGanzhouExcluded (fruit localProduction nationalQuality localQuality : Bool)
    (h : localProduction = false) :
    isGannanOrange fruit localProduction nationalQuality localQuality = false := by
  simp [isGannanOrange, h]

example : isGannanOrange true true true true = true := by decide
example : isGannanOrange true false true true = false := by decide
```

</details>

### [赣州市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e)

索引公布日 2025-04-02，施行日 2025-04-02。

> 第二条　市人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，坚持和发展全过程人民民主，坚持严格依法办事，按照民主集中制的原则议事。

[第 2 条 · 依法议事与民主集中制 · 查看 Lean 形式化](赣州市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法议事与民主集中制。严格依法办事和按照民主集中制原则议事均为本条要求。 -/
def deliberationRequirements (lawfulProceedings democraticCentralism : Bool) : Bool :=
  lawfulProceedings && democraticCentralism

theorem deliberationRequirementsRequiresLawfulProceedings (democraticCentralism : Bool) : deliberationRequirements false democraticCentralism = false := rfl

example : deliberationRequirements true true = true := rfl
example : deliberationRequirements true false = false := rfl
```

</details>

> 第十六条　市人民代表大会会议设立秘书处。秘书处由秘书长和副秘书长若干人组成。
> 秘书处在秘书长领导下，办理主席团交付的事项和处理会议日常事务工作。副秘书长协助秘书长工作。
> 秘书处设立有关工作机构，负责大会的有关具体工作。

[第 16 条 · 大会秘书处办理事项 · 查看 Lean 形式化](赣州市人民代表大会议事规则.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会秘书处办理事项。秘书处在秘书长领导下办理主席团交付事项和处理会议日常事务。 -/
def secretariatWork (underSecretaryGeneral presidiumAssignments routineMeetingBusiness : Bool) : Bool :=
  underSecretaryGeneral && presidiumAssignments && routineMeetingBusiness

theorem secretariatWorkRequiresUnderSecretaryGeneral (presidiumAssignments routineMeetingBusiness : Bool) : secretariatWork false presidiumAssignments routineMeetingBusiness = false := rfl

example : secretariatWork true true true = true := rfl
example : secretariatWork false true true = false := rfl
```

</details>

> 第二十二条　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。

[第 22 条 · 会议电子化及远程履职便利 · 查看 Lean 形式化](赣州市人民代表大会议事规则.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议电子化及远程履职便利。会议运用现代信息技术推进文件资料电子化，并通过网络视频等方式为代表履职提供便利和服务。 -/
def digitalMeetingSupport (electronicMaterials remoteService : Bool) : Bool :=
  electronicMaterials && remoteService

theorem digitalMeetingSupportRequiresElectronicMaterials (remoteService : Bool) : digitalMeetingSupport false remoteService = false := rfl

example : digitalMeetingSupport true true = true := rfl
example : digitalMeetingSupport true false = false := rfl
```

</details>

### [赣州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791)

索引公布日 2026-08-04，施行日 2026-12-01。

> 第二条　本市行政区域内养犬行为以及相关监督管理活动，适用本条例。
> 军用、警用、搜救、导盲等特种犬只和动物园、专业表演团体、教学科研机构等单位饲养的特定用途犬只的管理，不适用本条例。

[第 2 条 · 适用范围和特定用途例外 · 查看 Lean 形式化](赣州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围和特定用途例外。本市养犬和相关监管适用条例，特种犬只及法定单位饲养的特定用途犬只的管理除外 -/
def dogRegulationApplies (inCity coveredActivity specialDog institutionalSpecialUse : Bool) : Bool :=
  inCity && coveredActivity && !specialDog && !institutionalSpecialUse

theorem specialPurposeDogManagementExcluded
    (inCity coveredActivity specialDog institutionalSpecialUse : Bool)
    (h : institutionalSpecialUse = true) :
    dogRegulationApplies inCity coveredActivity specialDog institutionalSpecialUse = false := by
  simp [dogRegulationApplies, h]

example : dogRegulationApplies true true false false = true := by decide
example : dogRegulationApplies true true false true = false := by decide
```

</details>

> 第十七条　携带不在本市登记的犬只进入本市行政区域内的，应当持有效的犬只狂犬病免疫证明或者登记证明，并遵守本条例规定的养犬行为规范。无法提供有效证明的，应当携带犬只到狂犬病免疫接种点接种狂犬病疫苗。

[第 17 条 · 携带未在本市登记的犬只进入本市行政区域时的证件及行为规范义务 · 查看 Lean 形式化](赣州市养犬管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携带未在本市登记的犬只进入本市行政区域时的证件及行为规范义务。应持有效免疫证明或登记证明，并遵守本条例养犬行为规范。此模型节选第一句 -/
def entryDutiesMet (entering locallyRegistered validImmunityProof
    validRegistrationProof followsConductRules : Bool) : Bool :=
  !(entering && !locallyRegistered) ||
    ((validImmunityProof || validRegistrationProof) && followsConductRules)

theorem entryDuties_with_registrationProof (immunity conduct : Bool) :
    entryDutiesMet true false immunity true conduct = conduct := by
  cases immunity <;> rfl

example : entryDutiesMet true false false true true = true := by decide

example : entryDutiesMet true false true false false = false := by decide

example : entryDutiesMet true false false false true = false := by decide
```

</details>

> 第二十条　县（市、区）人民政府可以委托第三方捕捉流浪犬，并送交犬只收容救助场所。单位和个人发现流浪犬的，可以送交犬只收容救助场所，或者报告所在地公安机关、乡镇人民政府、街道办事处处置。

[第 20 条 · 单位或个人发现流浪犬 · 查看 Lean 形式化](赣州市养犬管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位或个人发现流浪犬。发现流浪犬可送交犬只收容救助场所或向所在地列明机关报告 -/
inductive StrayDogDestination where
  | shelter | localPolice | localTownship | localSubdistrict | other
  deriving DecidableEq

def listedFinderOption (foundStray : Bool) (destination : StrayDogDestination) : Bool :=
  foundStray && (destination != .other)

theorem finderMayReportToSubdistrict (foundStray : Bool) (h : foundStray = true) :
    listedFinderOption foundStray .localSubdistrict = true := by
  simp [listedFinderOption, h]

example : listedFinderOption true .localSubdistrict = true := by decide
example : listedFinderOption true .other = false := by decide
```

</details>

> 第三十三条　本条例自2026年12月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [赣州市城市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271)

索引公布日 2024-10-12，施行日 2025-01-01。

> 第二条　本市实行城市化管理区域内的机动车停车场规划、建设、管理和停车行为管理等活动，适用本条例。
> 公共交通车辆、危险化学品运输车辆等专业运输机动车以及二轮机动车停车场规划、建设、管理和停车行为管理等活动，按照国家和省、市有关规定执行。

[第 2 条 · 通常停车管理的地域和车辆范围 · 查看 Lean 形式化](赣州市城市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常停车管理的地域和车辆范围。通常机动车停车管理活动在本市实行城市化管理区域内适用条例；第二款车辆依有关规定执行。 -/
def ordinaryParkingScope (localUrbanManagement coveredParkingActivity specialVehicle : Bool) : Bool :=
  localUrbanManagement && coveredParkingActivity && !specialVehicle

theorem ordinaryParkingScopeRequiresLocalUrbanManagement (coveredParkingActivity specialVehicle : Bool) : ordinaryParkingScope false coveredParkingActivity specialVehicle = false := rfl

example : ordinaryParkingScope true true false = true := rfl
example : ordinaryParkingScope true true true = false := rfl
```

</details>

> 第六条　市、县（市、区）人民政府城市管理部门应当会同公安机关交通管理、市场监督管理、自然资源、消防救援等部门和单位，建立和完善信息共享、联合执法、案件移送等执法联动机制。

[第 6 条 · 部门执法联动 · 查看 Lean 形式化](赣州市城市机动车停车管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门执法联动。城市管理部门会同相关部门建立和完善联动机制，其内容包括信息共享、联合执法和案件移送。 -/
def enforcementCoordination (informationSharing jointEnforcement caseReferral : Bool) : Bool :=
  informationSharing && jointEnforcement && caseReferral

theorem enforcementCoordinationRequiresInformationSharing (jointEnforcement caseReferral : Bool) : enforcementCoordination false jointEnforcement caseReferral = false := rfl

example : enforcementCoordination true true true = true := rfl
example : enforcementCoordination true false true = false := rfl
```

</details>

> 第九条　市、县（市、区）人民政府可以在待建土地、空闲厂区、边角空地等闲置场所，依法组织协调临时设置停车场，停车场的设置应当符合相关建设标准和设计规范要求。
> 居住区配建的停车泊位不能满足业主停车需求的，在符合相关法律、法规的规定且不影响道路通行、消防安全的前提下，经业主大会依法决定，在城市管理部门的指导下，可以利用建筑退让红线公共服务区域设置临时停车场。城市管理部门应当会同公安机关交通管理、自然资源、物业管理、消防救援等部门和单位，进行现场勘查指导。

[第 9 条 · 闲置场所临时停车场 · 查看 Lean 形式化](赣州市城市机动车停车管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闲置场所临时停车场。市、县级政府可依法协调在闲置场所设置临时停车场，设置须符合建设标准和设计规范。 -/
def idleSiteTemporaryParking (idleSite lawfulCoordination buildingStandards designSpecifications : Bool) : Bool :=
  idleSite && lawfulCoordination && buildingStandards && designSpecifications

theorem idleSiteTemporaryParkingRequiresIdleSite (lawfulCoordination buildingStandards designSpecifications : Bool) : idleSiteTemporaryParking false lawfulCoordination buildingStandards designSpecifications = false := rfl

example : idleSiteTemporaryParking true true true true = true := rfl
example : idleSiteTemporaryParking true true true false = false := rfl
```

</details>

> 第十条　道路临时停车泊位的设置应当与区域停车场供求状况、车辆通行条件和道路承载能力相适应，不得影响车辆、行人通行和其他市政设施正常使用。
> 居住区、医院、学校、服务窗口单位以及背街小巷等机动车停车供需矛盾突出的区域，由城市管理部门会同公安机关交通管理部门根据周边公共停车场的设置情况以及道路通行条件，合理设置道路临时停车泊位，或者设置夜间道路临时停车场所，明示停车时段、停车区域。

[第 10 条 · 设置道路临时泊位的通行约束 · 查看 Lean 形式化](赣州市城市机动车停车管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设置道路临时泊位的通行约束。道路临时泊位不得影响车辆、行人通行或其他市政设施正常使用。 -/
def roadParkingAccess (vehiclesUnaffected pedestriansUnaffected municipalUseUnaffected : Bool) : Bool :=
  vehiclesUnaffected && pedestriansUnaffected && municipalUseUnaffected

theorem roadParkingAccessRequiresVehiclesUnaffected (pedestriansUnaffected municipalUseUnaffected : Bool) : roadParkingAccess false pedestriansUnaffected municipalUseUnaffected = false := rfl

example : roadParkingAccess true true true = true := rfl
example : roadParkingAccess true false true = false := rfl
```

</details>

### [赣州市城市管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十九条　任何单位和个人不得有下列影响城市道路、桥梁安全或者通行的行为：
> 损坏或者擅自占用、挖掘城市道路、桥梁；
> 损坏或者擅自拆除、移动城市道路、桥梁附属设施；
> 在城市道路范围内擅自设置道闸、路桩、地锁、隔离墩等；
> 在桥梁施工控制范围内擅自实施河道疏浚、建筑打桩、地下管道铺设等危及城市桥梁安全的行为；
> 其他影响城市道路、桥梁安全或者通行的行为。

[第 19 条 · 道路和桥梁保护 · 查看 Lean 形式化](赣州市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路和桥梁保护。损坏、擅占、擅拆移、擅设障碍、控制范围内擅自进行危及桥梁安全的施工及其他妨碍行为均禁止。 -/
def article19BridgeWorkProhibited (insideControlZone authorized dangerous : Bool) : Bool :=
  insideControlZone && !authorized && dangerous

def article19Prohibited (damage unauthorizedOccupationOrDig unauthorizedFixtureChange unauthorizedObstacle dangerousBridgeWork otherInterference : Bool) : Bool :=
  damage || unauthorizedOccupationOrDig || unauthorizedFixtureChange ||
  unauthorizedObstacle || dangerousBridgeWork || otherInterference

theorem article19_bridge_rule_requires_danger (inside authorized : Bool) :
    article19BridgeWorkProhibited inside authorized false = false := by
  cases inside <;> cases authorized <;> rfl

example : article19BridgeWorkProhibited true false true = true := rfl
example : article19BridgeWorkProhibited true true true = false := rfl
example : article19Prohibited true false false false false false = true := rfl
example : article19Prohibited false false false false false false = false := rfl
```

</details>

> 第三十九条　在允许燃放的区域和时段燃放烟花爆竹，应当遵守有关法律、法规的规定，保障周边人员、建筑、物品的安全并及时清理燃放废弃物。
> 限制或者禁止燃放烟花爆竹的区域、时段和种类由县级以上人民政府根据当地实际确定，并向社会公布。

[第 39 条 · 烟花爆竹管理的行政公布义务 · 查看 Lean 形式化](赣州市城市管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟花爆竹管理的行政公布义务。县级以上政府依实际情况确定并公布限制。允许区域和时段内燃放须守法、保障安全并及时清理废弃物。 -/
def article39RestrictionCompliance (countyOrHigher considersLocalConditions announced : Bool) : Bool :=
  countyOrHigher && considersLocalConditions && announced

theorem article39_determination_needs_publication (qualified considered : Bool) :
    article39RestrictionCompliance qualified considered false = false := by
  cases qualified <;> cases considered <;> rfl

example : article39RestrictionCompliance true true true = true := rfl
example : article39RestrictionCompliance false true true = false := rfl

def article39PermittedAreaConductComplies (lawsObserved surroundingsSafe wasteClearedPromptly : Bool) : Bool :=
  lawsObserved && surroundingsSafe && wasteClearedPromptly
```

</details>

> 第四十八条　县级以上人民政府城市管理主管部门依法集中行使下列行政处罚权：
> （一）住房城乡建设领域法律、法规、规章规定的全部行政处罚权；
> （二）生态环境管理方面社会生活噪声污染、建筑施工噪声污染、建筑施工扬尘污染、餐饮服务业油烟污染、露天烧烤污染、城市焚烧沥青塑料垃圾等烟尘和恶臭污染、露天焚烧秸秆落叶等烟尘污染、燃放烟花爆竹污染等的行政处罚权；
> （三）市场监督管理方面户外公共场所无照经营、违规设置户外广告、户外公共场所食品销售和餐饮摊点无证经营，以及违法回收贩卖药品的行政处罚权；
> （四）交通管理方面侵占城市道路、违法停放车辆等的行政处罚权；
> （五）水务管理方面向城市河道倾倒废弃物和垃圾，以及违规取土、城市河道违法建筑物拆除等的行政处罚权；
> （六）其他依法确定由城市管理主管部门或者经省级人民政府批准集中行使的行政处罚权。
> 城市管理主管部门可以依法实施与前款规定的行政处罚权有关的行政强制措施。
> 由城市管理主管部门集中行使的行政处罚权，原执法单位不得再行使，但是应当按照职责分工依法履行相应的监管职责，并对城市管理主管部门的执法活动予以配合。

[第 48 条 · 集中行政处罚权及相关强制措施 · 查看 Lean 形式化](赣州市城市管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中行政处罚权及相关强制措施。按法定或批准类别集中行使处罚权。原单位仍依法履行监管及配合义务，城管可依法实施相关强制措施。 -/
def article48OriginalPenaltyPower (originallyAuthorized centralized : Bool) : Bool :=
  originallyAuthorized && !centralized

def article48MayApplyMeasure (centralized related lawAuthorizes : Bool) : Bool :=
  centralized && related && lawAuthorizes

theorem article48_transfer_ends_original_penalty_power (authorized : Bool) :
    article48OriginalPenaltyPower authorized true = false := by
  cases authorized <;> rfl

example : article48OriginalPenaltyPower true false = true := rfl
example : article48OriginalPenaltyPower true true = false := rfl
example : article48MayApplyMeasure true true true = true := rfl
example : article48MayApplyMeasure true false true = false := rfl

inductive Article48PenaltyMatter where
  | housingAndConstruction | listedEnvironmental | listedMarketOversight
  | listedTraffic | listedWaterManagement | otherwiseLawfullyDesignated
  | approvedByProvincialGovernment | outsideScope

def article48CentralizedMatter : Article48PenaltyMatter → Bool
  | .outsideScope => false
  | _ => true

def article48OriginalUnitComplies (centralized fulfillsAssignedOversight cooperates : Bool) : Bool :=
  !centralized || (fulfillsAssignedOversight && cooperates)
```

</details>

> 第四十九条　城市管理执法由管理事项或者违法行为发生地的城市管理主管部门管辖。跨区域或者重大、复杂的违法案件，由市城市管理主管部门查处。
> 对管辖权发生争议的，报请共同的上一级城市管理主管部门指定管辖。

[第 49 条 · 城市管理执法管辖 · 查看 Lean 形式化](赣州市城市管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理执法管辖。一般由发生地主管部门管辖，跨区域或重大复杂案件由市级查处，争议报共同上一级指定。 -/
inductive Article49Jurisdiction where
  | locality | city | designationByCommonSuperior

def article49Jurisdiction (crossRegion majorComplex dispute : Bool) : Article49Jurisdiction :=
  if dispute then .designationByCommonSuperior
  else if crossRegion || majorComplex then .city
  else .locality

theorem article49_dispute_goes_to_common_superior (crossRegion majorComplex : Bool) :
    article49Jurisdiction crossRegion majorComplex true = .designationByCommonSuperior := rfl

example : article49Jurisdiction false true false = .city := rfl
example : article49Jurisdiction false false false = .locality := rfl
```

</details>

### [赣州市城市道路车辆通行管理规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09)

索引公布日 2020-04-20，施行日 2020-04-20。

> 第十五条　公安机关交通管理部门发放非机动车牌证、临时通行标志，不收取任何费用。

[第 15 条 · 公安机关交通管理部门发放非机动车牌证、临时通行标志 · 查看 Lean 形式化](赣州市城市道路车辆通行管理规定.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关交通管理部门发放非机动车牌证、临时通行标志。两类证件的发放均不得收取任何费用 -/
inductive NonmotorIssuance
  | registrationCredential | temporaryPassMark

def issuanceFeeComplies (_document : NonmotorIssuance) (fee : Nat) : Prop :=
  fee = 0

theorem issuanceFeeComplies_iff_zero (document : NonmotorIssuance) (fee : Nat) :
    issuanceFeeComplies document fee ↔ fee = 0 := Iff.rfl

example : issuanceFeeComplies .registrationCredential 0 := by
  unfold issuanceFeeComplies
  decide

example : ¬ issuanceFeeComplies .temporaryPassMark 1 := by
  unfold issuanceFeeComplies
  decide
```

</details>

> 第三十三条　驾驶人违反道路通行规定，公安机关交通管理部门应当依据事实和相关法律法规予以处罚。违法行为轻微并及时纠正，没有造成危害后果的，可以免予处罚。

[第 33 条 · 第二句免予处罚裁量条件 · 查看 Lean 形式化](赣州市城市道路车辆通行管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句免予处罚裁量条件。违法行为轻微、及时纠正且未造成危害后果时，可免予处罚 -/
def mayExemptUnderArticle33 (violated minor correctedPromptly harmful : Bool) : Bool :=
  violated && minor && correctedPromptly && !harmful

theorem harmfulViolationFailsExemption (violated minor corrected harmful : Bool)
    (h : harmful = true) :
    mayExemptUnderArticle33 violated minor corrected harmful = false := by
  simp [mayExemptUnderArticle33, h]

example : mayExemptUnderArticle33 true true true false = true := by decide
example : mayExemptUnderArticle33 true true true true = false := by decide
```

</details>

> 第三十四条　违反本规定第十一条规定，驾驶应当登记而未登记的电动自行车、残疾人机动轮椅车上道路行驶的，由公安机关交通管理部门处三十元罚款，并责令当事人限期补办相关手续。

[第 34 条 · 应登记却未登记上道路行驶 · 查看 Lean 形式化](赣州市城市道路车辆通行管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应登记却未登记上道路行驶。应登记未登记的两类车辆上道路行驶时罚款三十元并责令限期补办 -/
def unregisteredVehicleMeasures (listedType required registered onRoad : Bool) : Option (Nat × Bool) :=
  if listedType && required && !registered && onRoad then some (30, true) else none

theorem unregisteredRoadUseGetsFineAndOrder (listedType required registered onRoad : Bool)
    (ht : listedType = true) (hq : required = true) (hr : registered = false) (ho : onRoad = true) :
    unregisteredVehicleMeasures listedType required registered onRoad = some (30, true) := by
  simp [unregisteredVehicleMeasures, ht, hq, hr, ho]

example : unregisteredVehicleMeasures true true false true = some (30, true) := by decide
example : unregisteredVehicleMeasures true true false false = none := by decide
```

</details>

> 第四十七条　违反本规定第三十条规定，驾驶人应当自行撤离现场而未撤离，造成交通堵塞的，由公安机关交通管理部门处二百元罚款。

[第 47 条 · 未自行撤离事故现场造成堵塞 · 查看 Lean 形式化](赣州市城市道路车辆通行管理规定.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未自行撤离事故现场造成堵塞。应自行撤离却未撤离并造成交通堵塞时，罚款二百元 -/
def failureToClearFine (mustClear didClear causedCongestion : Bool) : Option Nat :=
  if mustClear && !didClear && causedCongestion then some 200 else none

theorem blockedTrafficFine (mustClear didClear causedCongestion : Bool)
    (hm : mustClear = true) (hd : didClear = false) (hc : causedCongestion = true) :
    failureToClearFine mustClear didClear causedCongestion = some 200 := by
  simp [failureToClearFine, hm, hd, hc]

example : failureToClearFine true false true = some 200 := by decide
example : failureToClearFine true false false = none := by decide
```

</details>

### [赣州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第六条　村（居）民委员会在乡（镇）人民政府、街道办事处指导下协助开展扬尘污染防治工作，发现区域内扬尘污染违法行为的，及时劝阻，并向乡（镇）人民政府、街道办事处或者有关部门报告。

[第 6 条 · 区域内扬尘违法行为 · 查看 Lean 形式化](赣州市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域内扬尘违法行为。村居委员会发现后应及时劝阻并向规定对象报告。 -/
def article6Response (dissuaded reportedToTown reportedToStreet reportedToDepartment : Bool) : Bool :=
  dissuaded && (reportedToTown || reportedToStreet || reportedToDepartment)

theorem article6_requires_both (town street department : Bool) :
    article6Response false town street department = false := rfl

example : article6Response true false true false = true := rfl
example : article6Response true false false false = false := rfl
```

</details>

> 第十四条　城市道路、地下管线等市政基础设施工程施工除符合本条例第十三条规定外，还应当采取分段开挖、分段回填的方式施工，对已回填的沟槽，采取覆盖或者洒水等防尘措施。

[第 14 条 · 市政基础设施工程 · 查看 Lean 形式化](赣州市扬尘污染防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政基础设施工程。除满足第十三条外应分段挖填，已回填的沟槽须采取防尘措施。 -/
def article14Compliance (baseline sectionExcavation sectionBackfill alreadyBackfilled dustControl : Bool) : Bool :=
  baseline && sectionExcavation && sectionBackfill && (!alreadyBackfilled || dustControl)

theorem article14_backfill_requires_dust_control (b e f : Bool) :
    article14Compliance b e f true false = false := by
  cases b <;> cases e <;> cases f <;> rfl

example : article14Compliance true true true true true = true := rfl
example : article14Compliance true false true false false = false := rfl
```

</details>

> 第十六条　拆除房屋或者其他建筑物、构筑物时，除符合本条例第十三条规定外，施工单位应当配备防风抑尘设备，采取持续加压喷淋等措施。需爆破作业的，应当在爆破作业区外围洒水喷淋。

[第 16 条 · 拆除施工的一般防尘义务 · 查看 Lean 形式化](赣州市扬尘污染防治条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除施工的一般防尘义务。满足第十三条并配备防风抑尘设备、采取持续加压喷淋等措施。 -/
def article16GeneralCompliance (baseline equipment dustMeasures : Bool) : Bool :=
  baseline && equipment && dustMeasures

theorem article16_baseline_still_required (equipment measures : Bool) :
    article16GeneralCompliance false equipment measures = false := rfl

example : article16GeneralCompliance true true true = true := rfl
example : article16GeneralCompliance true true false = false := rfl
```

</details>

> 第二十八条　市、县（市、区）人民政府应当将扬尘污染应急措施纳入重污染天气应急预案，在大气受到严重污染，发生或者可能发生危害人体健康和安全的紧急情况时，应当及时启动应急预案，并采取相应的应急措施。

[第 28 条 · 市县政府扬尘污染应急 · 查看 Lean 形式化](赣州市扬尘污染防治条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府扬尘污染应急。应急措施应纳入预案，严重污染且发生或可能发生健康安全紧急情况时须及时启动并采取措施。 -/
def article28Compliance (included severe actual possible activated measures : Bool) : Bool :=
  included && (!(severe && (actual || possible)) || (activated && measures))

theorem article28_possible_emergency_triggers (included : Bool) :
    article28Compliance included true false true false true = false := by
  cases included <;> rfl

example : article28Compliance true true false true true true = true := rfl
example : article28Compliance false false false false true true = false := rfl
```

</details>

### [赣州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十条　鼓励下列文明行为：
> （一）见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；
> （二）无偿献血，无偿捐献人体细胞、人体组织、人体器官、遗体；
> （三）参加教育、医疗、文化、生态环保、社会治理、赛会服务、救援等志愿服务活动；
> （四）参加扶贫、济困、赈灾、救孤、助老、助残、助学、医疗救助等慈善公益活动；
> （五）关爱外来务工人员；
> （六）为环卫、园林等路面作业人员提供必要帮助；
> （七）为需要急救的人员拨打急救电话，并提供必要帮助，或者运用急救技能实施紧急现场救护；
> （八）拾金不昧；
> （九）其他体现社会主义核心价值观、弘扬社会正气的文明行为。

[第 10 条 · 文明行为鼓励事项 · 查看 Lean 形式化](赣州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为鼓励事项。将见义勇为、非医疗志愿服务、非医疗慈善公益、关爱务工人员、协助路面作业人员、拾金不昧等纳入鼓励范围。 -/
inductive Article10Conduct where
  | courageousAid | volunteering | charity | migrantWorkerCare | streetWorkerAid
  | returningLostProperty | otherValueUpholding | unlisted

def article10Encouraged : Article10Conduct → Bool
  | .unlisted => false
  | _ => true

theorem article10_lost_property_encouraged :
    article10Encouraged .returningLostProperty = true := rfl

example : article10Encouraged .streetWorkerAid = true := rfl
example : article10Encouraged .unlisted = false := rfl
```

</details>

> 第十五条　文明上网，遵守下列规范：
> （一）遵纪守法，保护他人隐私和其他合法权益；
> （二）传播先进文化，拒绝有害身心健康的网络作品和产品；
> （三）尊重自主创新，保护知识产权；
> （四）不传播虚假信息或者其他未经证实的信息；
> （五）不浏览包含低俗、迷信、淫秽、暴力等内容的信息；
> （六）抵制邪教和恐怖主义、极端主义、民族仇恨、民族歧视、封建迷信思想；
> （七）其他文明上网的行为规范。

[第 15 条 · 文明上网行为规范 · 查看 Lean 形式化](赣州市文明行为促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明上网行为规范。守法、保护隐私和权益、传播先进文化、拒绝有害作品、尊重创新和知识产权、遵守传播及浏览限制、抵制列举的思想并遵守其他规范。 -/
def article15SharingProhibited (falseInformation verified : Bool) : Bool :=
  falseInformation || !verified

theorem article15_unverified_sharing_prohibited (falseInformation : Bool) :
    article15SharingProhibited falseInformation false = true := by
  cases falseInformation <;> rfl

example : article15SharingProhibited true false = true := rfl
example : article15SharingProhibited false true = false := rfl

def article15Compliance (lawful protectsPrivacyAndRights spreadsAdvancedCulture rejectsHarmfulProducts
    respectsInnovationAndIP sharedProhibitedContent browsedProhibitedContent resistsListedIdeologies
    followsOtherRules : Bool) : Bool :=
  lawful && protectsPrivacyAndRights && spreadsAdvancedCulture && rejectsHarmfulProducts &&
  respectsInnovationAndIP && !sharedProhibitedContent && !browsedProhibitedContent &&
  resistsListedIdeologies && followsOtherRules
```

</details>

> 第二十一条　弘扬苏区精神、长征精神，传承红色基因，牢记革命历史，倡导下列行为：
> （一）参加红色教育、红色研学和红色旅游，讲好红色故事，传唱红色歌曲；
> （二）尊崇、铭记英雄烈士，宣传、弘扬其事迹和精神；
> （三）爱护红色文物，抵制、劝导、举报污损破坏红色文物的行为；
> （四）向相关部门提供、捐献红色文史资料或者红色文物；
> （五）其他传承、传播红色文化的行为。

[第 21 条 · 红色文化传承行为 · 查看 Lean 形式化](赣州市文明行为促进条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化传承行为。参加红色教育、尊崇英烈、保护红色文物、向相关部门提供或捐献资料文物，以及其他传承传播行为受倡导。 -/
inductive Article21Conduct where
  | educationStudyTourismOrStorytelling | honoringHeroes | relicProtection
  | providingMaterialsToDepartment | donatingMaterialsToDepartment | otherCulturalTransmission
  | unlisted

def article21Advocated : Article21Conduct → Bool
  | .unlisted => false
  | _ => true

theorem article21_provision_advocated :
    article21Advocated .providingMaterialsToDepartment = true := rfl

example : article21Advocated .relicProtection = true := rfl
example : article21Advocated .unlisted = false := rfl
```

</details>

> 第二十五条　禁止违法猎捕野生动物和违法出售、购买、利用野生动物及其制品，禁止破坏野生动物栖息地。
> 全面禁止食用国家重点保护的野生动物，有重要生态、科学、社会价值的陆生野生动物，省重点保护的陆生野生动物以及其他陆生野生动物，包括人工繁育、人工饲养的陆生野生动物。

[第 25 条 · 野生动物保护 · 查看 Lean 形式化](赣州市文明行为促进条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 野生动物保护。违法猎捕交易利用、破坏栖息地及食用国家重点保护野生动物或陆生野生动物均禁止。 -/
def article25EatingProhibited (nationallyProtected terrestrial captive : Bool) : Bool :=
  nationallyProtected || terrestrial || (terrestrial && captive)

def article25OtherConductProhibited (unlawfulHunt unlawfulTradeOrUse habitatDamage : Bool) : Bool :=
  unlawfulHunt || unlawfulTradeOrUse || habitatDamage

theorem article25_captive_terrestrial_prohibited (nationallyProtected captive : Bool) :
    article25EatingProhibited nationallyProtected true captive = true := by
  cases nationallyProtected <;> rfl

example : article25EatingProhibited false true true = true := rfl
example : article25EatingProhibited false false true = false := rfl
example : article25OtherConductProhibited false false true = true := rfl
example : article25OtherConductProhibited false false false = false := rfl
```

</details>

> 第三十九条　违反本条例第二十三条第七项规定，在有火灾、爆炸危险的场所吸烟的，依照《中华人民共和国消防法》《江西省消防条例》的相关规定处罚。

[第 39 条 · 危险场所吸烟处罚的法规转介 · 查看 Lean 形式化](赣州市文明行为促进条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险场所吸烟处罚的法规转介。有火灾或爆炸危险场所吸烟转介消防法及江西省消防条例。 -/
def article39FireLawReferral (smoking fireHazard explosionHazard : Bool) : Bool :=
  smoking && (fireHazard || explosionHazard)

theorem article39_smoking_in_explosion_hazard (fireHazard : Bool) :
    article39FireLawReferral true fireHazard true = true := by
  cases fireHazard <;> rfl

example : article39FireLawReferral true true false = true := rfl
example : article39FireLawReferral false true true = false := rfl
```

</details>

> 第四十一条　违反本条例第二十四条规定的，依照《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》《赣州市城市管理条例》等法律、法规的相关规定处罚。

[第 41 条 · 第二十四条违法的处罚转介 · 查看 Lean 形式化](赣州市文明行为促进条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条违法的处罚转介。相关处罚须同时具有本条例第二十四条违法事实和转介法规依据。 -/
def article41PenaltyReferral (violatedArticle24 applicablePenaltyProvision : Bool) : Bool :=
  violatedArticle24 && applicablePenaltyProvision

theorem article41_requires_applicable_law (violation : Bool) :
    article41PenaltyReferral violation false = false := by
  cases violation <;> rfl

example : article41PenaltyReferral true true = true := rfl
example : article41PenaltyReferral false true = false := rfl
```

</details>

### [赣州市水土保持条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa)

索引公布日 2020-05-26，施行日 2020-08-01。

> 第一条　为了预防和治理水土流失，保护和合理利用水土资源，改善生态环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》《江西省实施\<中华人民共和国水土保持法\>办法》等有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 水土保持立法目的 · 查看 Lean 形式化](赣州市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持立法目的。预防和治理属于条例并列的水土保持目的。 -/
def conservationPurposes (prevention remediation : Bool) : Bool :=
  prevention && remediation

theorem conservationPurposesRequiresPrevention (remediation : Bool) : conservationPurposes false remediation = false := rfl

example : conservationPurposes true true = true := rfl
example : conservationPurposes true false = false := rfl
```

</details>

> 第九条　任何单位和个人不得在下列区域取土、挖砂、采石以及新开垦种植脐橙、油茶等经济林：
> （一）县级以上人民政府划定的崩塌、滑坡危险区和泥石流易发区；
> （二）小（二）型以上水库周边、赣江及其二级以上支流和东江及其一级支流两岸山坡的水土流失严重、生态脆弱区域；
> （三）铁路、高速公路、国道、省道沿线两侧山坡的水土流失严重、生态脆弱区域；
> （四）其他水土流失严重、生态脆弱的区域。
> 在前款规定的区域抢修铁路、公路、水工程等，进行取土、挖砂、采石或者堆放废弃固体物的，生产建设单位事后应当及时采取水土保持措施。

[第 9 条 · 抢修后的水土保持义务 · 查看 Lean 形式化](赣州市水土保持条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抢修后的水土保持义务。在第一款区域抢修并进行列明作业的，事后应及时采取水土保持措施。 -/
def emergencyRepairMeasures (listedArea emergencyRepair listedWork : Bool) : Bool :=
  listedArea && emergencyRepair && listedWork

theorem emergencyRepairMeasuresRequiresListedArea (emergencyRepair listedWork : Bool) : emergencyRepairMeasures false emergencyRepair listedWork = false := rfl

example : emergencyRepairMeasures true true true = true := rfl
example : emergencyRepairMeasures false true true = false := rfl
```

</details>

> 第三十二条　违反本条例规定，有下列情形之一的，由市、县级人民政府水行政主管部门责令限期治理；逾期仍不治理的，可以指定有治理能力的单位代为治理，所需费用由违法行为人承担。
> （一）开发区内的生产建设单位未履行第十五条规定的水土流失防治责任和义务，造成水土流失，不进行治理的；
> （二）开办、从事矿产资源开发、交通工程建设等生产建设项目或者生产建设活动，造成水土流失，不进行治理的。

[第 32 条 · 代为治理费用 · 查看 Lean 形式化](赣州市水土保持条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代为治理费用。适用本条且逾期仍未治理并实际指定代为治理时，费用由违法行为人承担。 -/
def substituteTreatmentCosts (coveredCase overdueUntreated designatedTreatment : Bool) : Bool :=
  coveredCase && overdueUntreated && designatedTreatment

theorem substituteTreatmentCostsRequiresCoveredCase (overdueUntreated designatedTreatment : Bool) : substituteTreatmentCosts false overdueUntreated designatedTreatment = false := rfl

example : substituteTreatmentCosts true true true = true := rfl
example : substituteTreatmentCosts true false true = false := rfl
```

</details>

> 第三十八条　本条例涉及行政审批事项的许可权已经按照有关规定移交行政审批主管部门的，由行政审批主管部门行使。

[第 38 条 · 行政许可权移交 · 查看 Lean 形式化](赣州市水土保持条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政许可权移交。涉及本条例的许可权已按规定移交时，由行政审批主管部门行使。 -/
def approvalDepartmentExercises (coveredPermit transferredUnderRules : Bool) : Bool :=
  coveredPermit && transferredUnderRules

theorem approvalDepartmentExercisesRequiresCoveredPermit (transferredUnderRules : Bool) : approvalDepartmentExercises false transferredUnderRules = false := rfl

example : approvalDepartmentExercises true true = true := rfl
example : approvalDepartmentExercises true false = false := rfl
```

</details>

### [赣州市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8)

索引公布日 2021-06-11，施行日 2021-08-01。

> 第二十一条　车用燃气经营者除遵守本条例第十六条规定外，还应当遵守以下规定：
> （一）制定安全操作规程，指导用户遵守安全规定；
> （二）不得向无压力容器使用证或者与使用证登记信息不一致的汽车储气瓶加气；
> （三）不得向机动车储气瓶以外的其他气瓶或者装置加气。

[第 21 条 · 车用燃气经营者的附加义务及加气对象限制 · 查看 Lean 形式化](赣州市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车用燃气经营者的附加义务及加气对象限制。在第十六条规定之外，核对经营者是否制定安全操作规程并指导用户遵守安全规定；提供加气服务时，仅限持有压力容器使用证且与登记信息一致的机动车储气瓶。 -/
def article21Compliant (hasProcedure guidesUsers suppliesGas vehicleCylinder hasCertificate registrationMatches : Bool) : Bool :=
  hasProcedure && guidesUsers && (!suppliesGas || (vehicleCylinder && hasCertificate && registrationMatches))

theorem article21_refueling_requires_documented_vehicle_cylinder
    (hasProcedure guidesUsers vehicleCylinder hasCertificate registrationMatches : Bool)
    (h : article21Compliant hasProcedure guidesUsers true vehicleCylinder hasCertificate registrationMatches = true) :
    hasProcedure = true ∧ guidesUsers = true ∧ vehicleCylinder = true ∧
      hasCertificate = true ∧ registrationMatches = true := by
  cases hasProcedure <;> cases guidesUsers <;> cases vehicleCylinder <;>
    cases hasCertificate <;> cases registrationMatches <;> simp_all [article21Compliant]

example : article21Compliant true true true true true true = true := by decide
example : article21Compliant true true true true false true = false := by decide
example : article21Compliant true true true true true false = false := by decide
example : article21Compliant true true true false true true = false := by decide
example : article21Compliant true false false true true true = false := by decide
example : article21Compliant false true false true true true = false := by decide
example : article21Compliant true true false false false false = true := by decide
```

</details>

### [赣州市献血条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f)

索引公布日 2025-09-28，施行日 2026-01-01。

> 第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，推动和规范献血工作，弘扬社会主义核心价值观和人道主义精神，根据《中华人民共和国献血法》、《江西省献血条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 献血工作立法目的 · 查看 Lean 形式化](赣州市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血工作立法目的。推动和规范献血工作均属于明示立法目的。 -/
def donationWorkPurposes (promotion regulation : Bool) : Bool :=
  promotion && regulation

theorem donationWorkPurposesRequiresPromotion (regulation : Bool) : donationWorkPurposes false regulation = false := rfl

example : donationWorkPurposes true true = true := rfl
example : donationWorkPurposes true false = false := rfl
```

</details>

> 第二条　本市行政区域内的献血和与献血相关的采血、供血、临床用血及其监督管理活动，适用本条例。

[第 2 条 · 监督管理适用范围 · 查看 Lean 形式化](赣州市献血条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理适用范围。在本市行政区域内开展的相关监督管理活动适用本条例。 -/
def oversightScope (inCity donationRelatedOversight : Bool) : Bool :=
  inCity && donationRelatedOversight

theorem oversightScopeRequiresInCity (donationRelatedOversight : Bool) : oversightScope false donationRelatedOversight = false := rfl

example : oversightScope true true = true := rfl
example : oversightScope false true = false := rfl
```

</details>

> 第五条　市、县（市、区）人民政府卫生健康主管部门负责监督管理本行政区域内的献血工作，履行下列职责：
> （一）依法制定献血、采血、供血和医疗临床用血等有关管理制度；
> （二）将献血点的设置纳入医疗卫生设施专项规划，并与国土空间详细规划相衔接；
> （三）普及血液和献血科学知识，开展献血宣传工作；
> （四）组织协调相关部门、红十字会、采供血机构以及健康教育与促进机构等单位开展献血工作；
> （五）加强信息化建设和管理，实现血液管理信息互联互通；
> （六）法律、法规规定的其他职责。

[第 5 条 · 专项规划及衔接 · 查看 Lean 形式化](赣州市献血条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划及衔接。卫生健康主管部门将献血点设置纳入医疗卫生设施专项规划，并与国土空间详细规划衔接。 -/
def healthFacilityPlanning (includedInSpecialPlan alignedWithDetailedPlan : Bool) : Bool :=
  includedInSpecialPlan && alignedWithDetailedPlan

theorem healthFacilityPlanningRequiresIncludedInSpecialPlan (alignedWithDetailedPlan : Bool) : healthFacilityPlanning false alignedWithDetailedPlan = false := rfl

example : healthFacilityPlanning true true = true := rfl
example : healthFacilityPlanning true false = false := rfl
```

</details>

> 第六条　下列部门按照各自职责做好献血相关工作：
> （一）自然资源部门按照城乡统筹、方便献血的原则，综合交通、人流量等因素，将固定献血点建设纳入国土空间规划；
> （二）公安机关交通管理部门负责为流动献血车在道路上临时停放提供便利，协助做好急救送血车、采血车执行紧急任务的安全保障和优先通行；
> （三）城市管理部门负责协助、支持献血公益户外广告和固定献血点指示牌的设置，为户外献血活动以及献血场所提供必要的条件和便利；
> （四）市场监督管理部门负责献血公益广告的监督管理工作，支持献血公益性宣传活动；
> （五）教育部门负责指导学校开展献血科学知识教育，将血液和献血科学知识纳入中小学生健康（卫生）教育教学活动；
> （六）财政、文化广电旅游、交通运输、医疗保障及其他有关部门应当按照各自职责，做好献血相关工作，落实本条例规定的优待措施。
> 红十字会应当依法参与、推动献血工作，协助政府及其有关部门开展献血宣传、教育、组织、表彰等工作，开展造血干细胞捐献相关工作。
> 工会、共青团、妇联等群团组织根据章程，引导、组织有关群体积极参与献血工作。

[第 6 条 · 固定献血点的规划 · 查看 Lean 形式化](赣州市献血条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定献血点的规划。自然资源部门应将固定献血点建设纳入国土空间规划，并综合交通和人流量等因素。 -/
def fixedSitePlanning (includedInSpatialPlan trafficConsidered footfallConsidered : Bool) : Bool :=
  includedInSpatialPlan && trafficConsidered && footfallConsidered

theorem fixedSitePlanningRequiresIncludedInSpatialPlan (trafficConsidered footfallConsidered : Bool) : fixedSitePlanning false trafficConsidered footfallConsidered = false := rfl

example : fixedSitePlanning true true true = true := rfl
example : fixedSitePlanning true false true = false := rfl
```

</details>

> 第十五条　在本省获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖的个人，享受以下优待：
> （一）免费游览政府投资主办的公园、风景名胜区；免费参观政府投资建设的博物馆、美术馆、科技馆、纪念馆等公共文化设施。
> （二）免费乘坐城市公共交通工具。
> （三）免交公立医疗机构普通门诊诊察费。
> （四）享受医疗机构设立的绿色通道和提供的优先服务。
> 在本市获得前款规定奖项的个人，除享受前款规定的优待外，自获奖之日起一年内，还可以免费享受一次由本市居住地基层医疗卫生服务机构提供的基本公共卫生服务项目健康体检，并建立健康档案。
> 市、县（市、区）人民政府以及有关部门在推荐、评选道德模范、身边好人、优秀志愿者等活动中，对获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖的个人，应当予以优先考虑。

[第 15 条 · 公共交通优待 · 查看 Lean 形式化](赣州市献血条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通优待。在本省获得本条列明任一奖项的个人享受免费城市公共交通。 -/
def freePublicTransport (provincialAward listedAward : Bool) : Bool :=
  provincialAward && listedAward

theorem freePublicTransportRequiresProvincialAward (listedAward : Bool) : freePublicTransport false listedAward = false := rfl

example : freePublicTransport true true = true := rfl
example : freePublicTransport false true = false := rfl
```

</details>

> 第十六条　单位应当为献血者参加献血提供便利条件，并可以给予适当补贴、奖励。
> 城乡居民在本市当年度献血两次以上或者成功捐献造血干细胞的，其在本市参加下一年度城乡居民基本医疗保险时，个人实际缴费部分由参保地县（市、区）人民政府予以全额补助。
> 在本市当年度献血两次以上或者成功捐献造血干细胞的，享受下一年度本市行政区域内政府投资建设的公共停车场以及公立医院停车场停车当日首停四小时免费优待。

[第 16 条 · 停车优待 · 查看 Lean 形式化](赣州市献血条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车优待。符合当年度本市资格条件的个人，次年在本市列明停车场享受当日首停四小时免费。 -/
def initialParkingBenefit (localAnnualQualification nextYear eligibleLocalLot firstStayWithinFourHours : Bool) : Bool :=
  localAnnualQualification && nextYear && eligibleLocalLot && firstStayWithinFourHours

theorem initialParkingBenefitRequiresLocalAnnualQualification (nextYear eligibleLocalLot firstStayWithinFourHours : Bool) : initialParkingBenefit false nextYear eligibleLocalLot firstStayWithinFourHours = false := rfl

example : initialParkingBenefit true true true true = true := rfl
example : initialParkingBenefit true true true false = false := rfl
```

</details>

### [赣州市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20)

索引公布日 2024-04-07，施行日 2024-05-01。

> 第七条　市人民政府应当在有色金属、生物医药等领域，发挥中国科学院赣江创新研究院、中国稀土集团、赣南创新与转化医学研究院等国家级平台作用，依托科研机构、高等学校、科技领军企业等科技力量，培育和建设全国重点实验室、省实验室，推进国家实验室赣州基地建设，根据创新链、产业链布局需要建设重大科技基础设施，支持开展战略性、前瞻性基础研究和关键核心技术攻关。

[第 7 条 · 市级科技创新平台和基础设施的政策义务 · 查看 Lean 形式化](赣州市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级科技创新平台和基础设施的政策义务。发挥国家级平台作用，依托科技力量推进重点实验室、省实验室和国家实验室赣州基地，支持基础研究和核心技术攻关，并按布局需要建设重大科技基础设施。 -/
def article7InfrastructureDue (innovationLayoutNeeds industryLayoutNeeds : Bool) : Bool :=
  innovationLayoutNeeds || industryLayoutNeeds

theorem article7_infrastructure_depends_on_layout :
    article7InfrastructureDue false false = false := rfl

example : article7InfrastructureDue false true = true := rfl
example : article7InfrastructureDue false false = false := rfl

def article7ResearchSupport (platforms scientificPartners keyLabs provincialLabs nationalLabBase basicResearch coreTechnology : Bool) : Bool :=
  platforms && scientificPartners && keyLabs && provincialLabs && nationalLabBase &&
  basicResearch && coreTechnology
```

</details>

> 第三十四条　利用财政性资金设立的科研机构、高等学校、医疗卫生机构等有关负责人履行了勤勉尽责义务，严格执行决策、公示等管理制度，未牟取非法利益或者未恶意串通的，可以免予追究其在科研项目管理与实施、科技成果转化以及职务科技成果赋权中的决策失误责任。
> 科学技术人员承担探索性强、风险度高的财政性资金资助的科技研究开发项目，原始记录等能够证明已经履行了勤勉尽责义务仍不能完成该项目的，予以免责。

[第 34 条 · 财政性科研事项的决策容错和项目免责 · 查看 Lean 形式化](赣州市科技创新促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政性科研事项的决策容错和项目免责。按主体区分负责人决策失误的可免责条件与未完成高风险探索项目的科研人员免责条件。 -/
def article34DecisionMayExempt (coveredLeader diligent procedureCompliant noIllicitBenefit noCollusion : Bool) : Bool :=
  coveredLeader && diligent && procedureCompliant && (noIllicitBenefit || noCollusion)

def article34ResearchExempt (funded exploratory highRisk diligenceProven unfinished : Bool) : Bool :=
  funded && exploratory && highRisk && diligenceProven && unfinished

theorem article34_research_needs_evidence (f e r u : Bool) :
    article34ResearchExempt f e r false u = false := by
  cases f <;> cases e <;> cases r <;> rfl

example : article34DecisionMayExempt true true true false true = true := rfl
example : article34DecisionMayExempt true true false true true = false := rfl
example : article34ResearchExempt true true true true true = true := rfl
example : article34ResearchExempt true true false true true = false := rfl
```

</details>

### [赣州市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830)

按索引 2017-04-06 公布版本，2017-04-06 施行。

> 第四十三条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在《赣南日报》和赣州人大网站等媒体上向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](赣州市立法条例.lean#L13)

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

> 第五十七条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
> 交付市人民代表大会常务委员会会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。

[第 57 条 · 市人民代表大会及其常务委员会未通过或者通过后省人大常委会不批准的法规案 · 查看 Lean 形式化](赣州市立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会及其常务委员会未通过或者通过后省人大常委会不批准的法规案。提案人认为必须制定的，可按规定程序向原审议机关重新提出，由该机关对应的主席团或主任会议决定是否列入议程 -/
inductive MunicipalReviewBody
  | congress | standingCommittee
  deriving DecidableEq

inductive AgendaDecider
  | presidium | directorsMeeting
  deriving DecidableEq

def resubmissionDecider (body : MunicipalReviewBody) (municipallyPassed
    provinciallyApproved proposerConsidersNecessary followsProcedure : Bool) :
    Option AgendaDecider :=
  if (!municipallyPassed || !provinciallyApproved) &&
      proposerConsidersNecessary && followsProcedure then
    some (match body with
      | .congress => .presidium
      | .standingCommittee => .directorsMeeting)
  else none

theorem noResubmission_after_approval (body : MunicipalReviewBody)
    (necessary procedure : Bool) :
    resubmissionDecider body true true necessary procedure = none := rfl

example : resubmissionDecider .congress false false true true = some .presidium := by decide

example :
    resubmissionDecider .standingCommittee true false true true = some .directorsMeeting := by
  decide

example : resubmissionDecider .congress true false false true = none := by decide

example : resubmissionDecider .standingCommittee false false true false = none := by decide
```

</details>

> 第六十一条　修改或者废止地方性法规，按本条例规定的相关程序进行审议、报批、公布。

[第 61 条 · 修改或者废止地方性法规 · 查看 Lean 形式化](赣州市立法条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修改或者废止地方性法规。审议、报批和公布均适用本条例规定的相关程序 -/
inductive LocalRegulationChange
  | amendment | repeal

def changeProcedureMet (_change : LocalRegulationChange)
    (compliantReview compliantApprovalSubmission compliantPublication : Bool) : Bool :=
  compliantReview && compliantApprovalSubmission && compliantPublication

theorem repealRequiresCompliantPublication (review submission : Bool) :
    changeProcedureMet .repeal review submission false = false := by
  cases review <;> cases submission <;> rfl

example : changeProcedureMet .amendment true true true = true := by decide

example : changeProcedureMet .repeal true true false = false := by decide

example : changeProcedureMet .amendment true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [赣南客家围屋保护条例](原文/赣南客家围屋保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 7 条 · 指定承办关系与权限](条文补录21501.lean#L9) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 可选办理方式](条文补录3101.lean#L12) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 11 条 · 期限余量](数值规则.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L31) · [第 13 条 · 条件义务](条文补录401.lean#L15) · [第 14 条 · 公示公开要求](条文补录2401.lean#L11) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 16 条 · 并列公开核对](条文补录2301.lean#L12) · [第 17 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 20 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 义务](行为规范001.lean#L38) · [23](赣南客家围屋保护条例.lean#L11) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [25](赣南客家围屋保护条例.lean#L35) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 鼓励事项](条文补录1501.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L42) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 30 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 32 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 35 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 36 条 · 义务](行为规范001.lean#L46) · [第 37 条 · 鼓励事项](条文补录1501.lean#L26) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 39 条 · 普遍禁止](条文补录701.lean#L14) · [第 40 条 · 罚款区间](条文补录001.lean#L14) · [第 41 条 · 任一情形](条文补录001.lean#L32) · [第 42 条 · 处罚条件及认定核对](条文补录14202.lean#L11) · [第 43 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 44 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 45 条 · 何时开始施行](条文补录14203.lean#L14) |
| [赣南脐橙保护条例](原文/赣南脐橙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域边界与适用事项比对](条文补录14204.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [4](赣南脐橙保护条例.lean#L11) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L53) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 8 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 9 条 · 条件禁止](条文补录401.lean#L28) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [第 11 条 · 并列三项任务](条文补录1101.lean#L13) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L57) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 19 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 22 条 · 义务](行为规范001.lean#L61) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 24 条 · 并列两项任务](条文补录1101.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L65) · [第 26 条 · 禁止行为](条文补录001.lean#L49) · [第 27 条 · 义务](行为规范001.lean#L69) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 并列两项任务](条文补录1101.lean#L39) · [第 30 条 · 并列两项任务](条文补录1101.lean#L52) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 32 条 · 层级履行核对](条文补录4701.lean#L13) · [第 33 条 · 并列两项任务](条文补录1101.lean#L65) · [第 34 条 · 鼓励事项](条文补录1501.lean#L54) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 36 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L68) · [第 38 条 · 罚款区间](数值规则.lean#L27) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L26) · [40](赣南脐橙保护条例.lean#L28) · [第 41 条 · 何时开始施行](条文补录001.lean#L81) |
| [赣州市人民代表大会议事规则](原文/赣州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](赣州市人民代表大会议事规则.lean#L11) · [第 3 条 · 决定审批主体](条文补录2201.lean#L12) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 5 条 · 比例下限](条文补录101.lean#L13) · [第 6 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 分项义务](条文补录301.lean#L51) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 11 条 · 过半数](条文补录101.lean#L26) · [第 12 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 13 条 · 分项义务](条文补录301.lean#L75) · [第 14 条 · 过半数](条文补录101.lean#L48) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [16](赣州市人民代表大会议事规则.lean#L24) · [第 17 条 · 条件义务](条文补录401.lean#L54) · [第 18 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 21 条 · 办理程度核对](条文补录2501.lean#L13) · [22](赣州市人民代表大会议事规则.lean#L39) · [第 23 条 · 决定审批主体](条文补录2201.lean#L25) · [第 24 条 · 文件送达要求](条文补录2401.lean#L24) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 27 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 32 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 33 条 · 数量上限](条文补录101.lean#L62) · [第 34 条 · 可选决策程序](条文补录3101.lean#L40) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 36 条 · 并列义务](条文补录401.lean#L80) · [第 37 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 38 条 · 及时办理](条文补录1201.lean#L13) · [第 39 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 40 条 · 联名路径人数下限](条文补录11001.lean#L30) · [第 41 条 · 数量下限](条文补录101.lean#L75) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 43 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 44 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 45 条 · 数量下限](条文补录101.lean#L88) · [第 46 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 47 条 · 公示公开要求](条文补录2401.lean#L37) · [第 48 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 49 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 50 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 51 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 52 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 53 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 55 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 57 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 58 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 59 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 60 条 · 条件义务](条文补录401.lean#L93) · [第 61 条 · 主体许可行为](条文补录901.lean#L12) · [第 62 条 · 主体许可行为](条文补录901.lean#L25) · [第 63 条 · 条件义务](条文补录401.lean#L106) · [第 64 条 · 义务](行为规范001.lean#L12) · [第 65 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 66 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 67 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 68 条 · 过半数](条文补录101.lean#L101) · [第 69 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 70 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 71 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 72 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 73 条 · 及时办理](条文补录1201.lean#L26) · [第 74 条 · 何时开始施行](条文补录14203.lean#L28) |
| [赣州市养犬管理条例](原文/赣州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791) | 33 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [2](赣州市养犬管理条例.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 条件义务](条文补录401.lean#L119) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 8 条 · 并列三项任务](条文补录1101.lean#L78) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 10 条 · 义务](行为规范001.lean#L76) · [第 11 条 · 日数余量](条文补录001.lean#L94) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 13 条 · 工作日数余量](条文补录001.lean#L110) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 16 条 · 日数余量](条文补录001.lean#L126) · [17](赣州市养犬管理条例.lean#L58) · [第 18 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [20](赣州市养犬管理条例.lean#L29) · [第 21 条 · 日数余量](条文补录001.lean#L141) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 23 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 24 条 · 分项义务](条文补录301.lean#L96) · [第 25 条 · 转引依据与办理记录](条文补录14802.lean#L10) · [第 26 条 · 立即办理](条文补录1201.lean#L39) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 28 条 · 罚款区间](条文补录001.lean#L158) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 30 条 · 罚款区间](条文补录001.lean#L175) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 32 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [33](施行日期.lean#L1) |
| [赣州市城市机动车停车管理条例](原文/赣州市城市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [2](赣州市城市机动车停车管理条例.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [6](赣州市城市机动车停车管理条例.lean#L25) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 8 条 · 条件义务](条文补录401.lean#L132) · [9](赣州市城市机动车停车管理条例.lean#L38) · [10](赣州市城市机动车停车管理条例.lean#L52) · [第 11 条 · 制定编制主体](条文补录2201.lean#L38) · [第 12 条 · 直接负责事项](条文补录801.lean#L56) · [第 13 条 · 分项义务](条文补录301.lean#L116) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 15 条 · 计量要求的包含式下限](条文补录11701.lean#L11) · [第 16 条 · 分项义务](条文补录301.lean#L137) · [第 17 条 · 罚款区间](数值规则.lean#L54) · [第 18 条 · 禁止](行为规范001.lean#L106) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 20 条 · 何时开始施行](条文补录001.lean#L230) |
| [赣州市城市管理条例](原文/赣州市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 决定审批主体](条文补录2201.lean#L51) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L113) · [第 7 条 · 义务](行为规范001.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L121) · [第 9 条 · 村居委员会职责](条文补录701.lean#L66) · [第 10 条 · 层级职责核对](条文补录4701.lean#L43) · [第 11 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 12 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 13 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 14 条 · 县级以上职责](条文补录701.lean#L79) · [第 15 条 · 标准规范核对](条文补录1401.lean#L26) · [第 16 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 17 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 18 条 · 分项义务](条文补录301.lean#L160) · [19](赣州市城市管理条例.lean#L11) · [第 20 条 · 分项义务](条文补录301.lean#L177) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 条件许可行为](条文补录901.lean#L38) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 24 条 · 加强工作](条文补录1701.lean#L38) · [第 25 条 · 义务](行为规范001.lean#L125) · [第 26 条 · 禁止行为](条文补录001.lean#L243) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 28 条 · 数量下限](条文补录101.lean#L127) · [第 29 条 · 期限余量](数值规则.lean#L74) · [第 30 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 31 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 32 条 · 办理管理主体](条文补录2201.lean#L64) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 34 条 · 并列行为核对](条文补录2301.lean#L54) · [第 35 条 · 阶段义务](条文补录501.lean#L54) · [第 36 条 · 前件合读与选择办理](条文补录15301.lean#L173) · [第 37 条 · 义务](行为规范001.lean#L129) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L39) · [39](赣州市城市管理条例.lean#L37) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 41 条 · 规定要求核对](条文补录1401.lean#L39) · [第 42 条 · 禁止行为](条文补录001.lean#L262) · [第 43 条 · 禁止行为](条文补录001.lean#L281) · [第 44 条 · 分项禁止](条文补录301.lean#L195) · [第 45 条 · 义务](行为规范001.lean#L133) · [第 46 条 · 工作日数余量](条文补录001.lean#L301) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L65) · [48](赣州市城市管理条例.lean#L56) · [49](赣州市城市管理条例.lean#L96) · [第 50 条 · 义务](行为规范001.lean#L137) · [第 51 条 · 工作日数余量](条文补录001.lean#L316) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 53 条 · 义务](行为规范001.lean#L141) · [第 54 条 · 数量下限](条文补录101.lean#L139) · [第 55 条 · 义务](行为规范001.lean#L145) · [第 56 条 · 义务](行为规范001.lean#L149) · [第 57 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 58 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 59 条 · 条件许可行为](条文补录901.lean#L51) · [第 60 条 · 罚款上限](条文补录101.lean#L151) · [第 61 条 · 罚款区间](条文补录001.lean#L330) · [第 62 条 · 罚款区间](条文补录001.lean#L346) · [第 63 条 · 罚款区间](条文补录001.lean#L359) · [第 64 条 · 罚款区间](条文补录001.lean#L372) · [第 65 条 · 罚款区间](条文补录001.lean#L385) · [第 66 条 · 罚款区间](条文补录001.lean#L399) · [第 67 条 · 罚款区间](条文补录001.lean#L413) · [第 68 条 · 罚款区间](条文补录001.lean#L427) · [第 69 条 · 罚款区间](条文补录001.lean#L441) · [第 70 条 · 罚款区间](条文补录001.lean#L454) · [第 71 条 · 罚款区间](条文补录001.lean#L468) · [第 72 条 · 罚款区间](条文补录001.lean#L483) · [第 73 条 · 罚款区间](条文补录001.lean#L497) · [第 74 条 · 罚款区间](条文补录001.lean#L510) · [第 75 条 · 罚款区间](条文补录001.lean#L523) · [第 76 条 · 罚款上限](条文补录101.lean#L165) · [第 77 条 · 罚款上限](条文补录101.lean#L176) · [第 78 条 · 罚款区间](条文补录001.lean#L537) · [第 79 条 · 罚款区间](条文补录001.lean#L551) · [第 80 条 · 罚款区间](条文补录001.lean#L564) · [第 81 条 · 何时开始施行](条文补录14401.lean#L14) |
| [赣州市城市道路车辆通行管理规定](原文/赣州市城市道路车辆通行管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L156) · [第 4 条 · 义务](行为规范001.lean#L160) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 义务](行为规范001.lean#L164) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 8 条 · 提前量](条文补录101.lean#L187) · [第 9 条 · 日数余量](条文补录001.lean#L577) · [第 10 条 · 阶段义务](条文补录501.lean#L67) · [第 11 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 12 条 · 期限余量](数值规则.lean#L87) · [第 13 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 适用语境与履行义务](条文补录14205.lean#L11) · [15](赣州市城市道路车辆通行管理规定.lean#L69) · [第 16 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [第 19 条 · 分项义务](条文补录301.lean#L215) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 22 条 · 年满周岁](条文补录101.lean#L200) · [第 23 条 · 年满周岁](条文补录101.lean#L223) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 25 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 26 条 · 任一情形](条文补录001.lean#L596) · [第 27 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 29 条 · 标准规范核对](条文补录1401.lean#L52) · [第 30 条 · 任一情形](条文补录001.lean#L614) · [第 31 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L12) · [33](赣州市城市道路车辆通行管理规定.lean#L11) · [34](赣州市城市道路车辆通行管理规定.lean#L27) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 36 条 · 罚款区间](条文补录001.lean#L638) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 39 条 · 处罚条件及认定核对](条文补录14202.lean#L29) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 45 条 · 处罚条件及认定核对](条文补录14202.lean#L47) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [47](赣州市城市道路车辆通行管理规定.lean#L43) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 49 条 · 任一情形](条文补录001.lean#L654) · [第 50 条 · 完整前件与适用依据分支](条文补录14201.lean#L11) · [第 51 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 52 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 53 条 · 何时开始施行](条文补录14203.lean#L45) |
| [赣州市扬尘污染防治条例](原文/赣州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L234) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 层级职责核对](条文补录4701.lean#L73) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [6](赣州市扬尘污染防治条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L171) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 清单义务适用](条文补录2001.lean#L41) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [14](赣州市扬尘污染防治条例.lean#L25) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [16](赣州市扬尘污染防治条例.lean#L40) · [第 17 条 · 清单义务适用](条文补录2001.lean#L69) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 19 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 20 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 21 条 · 并列行为核对](条文补录2301.lean#L68) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 23 条 · 明示途径核对](条文补录2701.lean#L12) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 25 条 · 义务](行为规范001.lean#L175) · [第 26 条 · 义务](行为规范001.lean#L179) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L116) · [28](赣州市扬尘污染防治条例.lean#L54) · [第 29 条 · 义务](行为规范001.lean#L183) · [第 30 条 · 义务](行为规范001.lean#L187) · [第 31 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 32 条 · 罚款区间](条文补录001.lean#L671) · [第 33 条 · 罚款区间](条文补录001.lean#L687) · [第 34 条 · 罚款区间](条文补录001.lean#L700) · [第 35 条 · 罚款区间](条文补录001.lean#L716) · [第 36 条 · 罚款区间](条文补录001.lean#L729) · [第 37 条 · 罚款区间](条文补录001.lean#L743) · [第 38 条 · 罚款区间](数值规则.lean#L106) · [第 39 条 · 罚款区间](条文补录001.lean#L760) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 42 条 · 何时开始施行](条文补录14401.lean#L28) |
| [赣州市文明行为促进条例](原文/赣州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L251) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L104) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 义务](行为规范001.lean#L19) · [第 7 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [10](赣州市文明行为促进条例.lean#L11) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [15](赣州市文明行为促进条例.lean#L39) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [21](赣州市文明行为促进条例.lean#L68) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 24 条 · 分项禁止](条文补录301.lean#L268) · [25](赣州市文明行为促进条例.lean#L93) · [第 26 条 · 各级职责](条文补录701.lean#L105) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 29 条 · 义务](行为规范001.lean#L27) · [第 30 条 · 制定编制主体](条文补录2201.lean#L77) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 32 条 · 条件义务](条文补录401.lean#L171) · [第 33 条 · 鼓励事项](条文补录1501.lean#L96) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 36 条 · 义务](行为规范001.lean#L31) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 38 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L191) · [39](赣州市文明行为促进条例.lean#L114) · [第 40 条 · 处理依据转引核对](条文补录13701.lean#L11) · [41](赣州市文明行为促进条例.lean#L129) · [第 42 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L209) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 44 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 45 条 · 何时开始施行](条文补录14401.lean#L42) |
| [赣州市水土保持条例](原文/赣州市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa) | 39 | [1](赣州市水土保持条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L291) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 及时办理](条文补录1201.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L194) · [第 8 条 · 分句条件义务](条文补录601.lean#L105) · [9](赣州市水土保持条例.lean#L24) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 11 条 · 明示途径核对](条文补录2701.lean#L25) · [第 12 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 13 条 · 并列行为核对](条文补录2301.lean#L82) · [第 14 条 · 选项和义务分句分别核对](条文补录10301.lean#L28) · [第 15 条 · 编制文件](条文补录1601.lean#L142) · [第 16 条 · 工作日数余量](条文补录001.lean#L774) · [第 17 条 · 分句条件义务](条文补录601.lean#L118) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L184) · [第 20 条 · 并列行为核对](条文补录2301.lean#L96) · [第 21 条 · 条件义务](条文补录401.lean#L197) · [第 22 条 · 两项禁止](条文补录601.lean#L131) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 25 条 · 分句条件义务](条文补录601.lean#L144) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 27 条 · 规定要求核对](条文补录1401.lean#L65) · [第 28 条 · 主体许可行为](条文补录901.lean#L64) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 30 条 · 任一情形](条文补录001.lean#L788) · [第 31 条 · 罚款上限](条文补录101.lean#L238) · [32](赣州市水土保持条例.lean#L42) · [第 33 条 · 限期指令核对](条文补录2601.lean#L12) · [第 34 条 · 罚款区间](条文补录001.lean#L804) · [第 35 条 · 罚款区间](条文补录001.lean#L821) · [第 36 条 · 罚款区间](数值规则.lean#L119) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L116) · [38](赣州市水土保持条例.lean#L57) · [第 39 条 · 何时开始施行](条文补录001.lean#L834) |
| [赣州市燃气管理条例](原文/赣州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 周期办理](条文补录1201.lean#L91) · [第 7 条 · 分句条件义务](条文补录601.lean#L157) · [第 8 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 10 条 · 组织活动](条文补录1701.lean#L77) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 义务](行为规范001.lean#L201) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 并列两项任务](条文补录1101.lean#L117) · [第 15 条 · 期限余量](数值规则.lean#L132) · [第 16 条 · 分项义务](条文补录301.lean#L307) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 18 条 · 分项义务](条文补录301.lean#L331) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L205) · [21](赣州市燃气管理条例.lean#L11) · [第 22 条 · 分项义务](条文补录301.lean#L356) · [第 23 条 · 分项义务](条文补录301.lean#L384) · [第 24 条 · 禁止行为](条文补录001.lean#L847) · [第 25 条 · 义务](行为规范001.lean#L209) · [第 26 条 · 义务](行为规范001.lean#L213) · [第 27 条 · 数量下限](条文补录101.lean#L249) · [第 28 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 30 条 · 禁止行为](条文补录001.lean#L863) · [第 31 条 · 条件义务](条文补录401.lean#L223) · [第 32 条 · 并列义务](条文补录401.lean#L236) · [第 33 条 · 并列义务](条文补录401.lean#L249) · [第 34 条 · 立即办理](条文补录1201.lean#L104) · [第 35 条 · 罚款区间](条文补录001.lean#L884) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 37 条 · 罚款区间](条文补录001.lean#L897) · [第 38 条 · 罚款区间](条文补录001.lean#L910) · [第 39 条 · 罚款区间](条文补录001.lean#L923) · [第 40 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 43 条 · 何时开始施行](条文补录001.lean#L936) |
| [赣州市献血条例](原文/赣州市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f) | 21 | [1](赣州市献血条例.lean#L11) · [2](赣州市献血条例.lean#L24) · [第 3 条 · 可选决策程序](条文补录3101.lean#L54) · [第 4 条 · 分项义务](条文补录301.lean#L403) · [5](赣州市献血条例.lean#L37) · [6](赣州市献血条例.lean#L56) · [第 7 条 · 分项义务](条文补录301.lean#L427) · [第 8 条 · 义务](行为规范001.lean#L220) · [第 9 条 · 义务](行为规范001.lean#L224) · [第 10 条 · 组织职责核对](条文补录2801.lean#L13) · [第 11 条 · 鼓励事项](条文补录1501.lean#L110) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 13 条 · 条件许可行为](条文补录901.lean#L77) · [第 14 条 · 普遍禁止](条文补录701.lean#L131) · [15](赣州市献血条例.lean#L77) · [16](赣州市献血条例.lean#L96) · [第 17 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 18 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 19 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 21 条 · 何时开始施行](条文补录001.lean#L949) |
| [赣州市科技创新促进条例](原文/赣州市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L464) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 4 条 · 鼓励事项](条文补录1501.lean#L124) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [7](赣州市科技创新促进条例.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L138) · [第 9 条 · 支持事项](条文补录1501.lean#L152) · [第 10 条 · 并列两项任务](条文补录1101.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L262) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 13 条 · 并列两项任务](条文补录1101.lean#L143) · [第 14 条 · 支持事项](条文补录1501.lean#L166) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 16 条 · 条件义务](条文补录401.lean#L314) · [第 17 条 · 条件义务](条文补录401.lean#L327) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 20 条 · 支持事项](条文补录1501.lean#L180) · [第 21 条 · 并列三项任务](条文补录1101.lean#L156) · [第 22 条 · 义务](行为规范001.lean#L266) · [第 23 条 · 并列两项任务](条文补录1101.lean#L169) · [第 24 条 · 支持事项](条文补录1501.lean#L194) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 26 条 · 县级以上职责](条文补录701.lean#L170) · [第 27 条 · 并列三项任务](条文补录1101.lean#L182) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 30 条 · 义务](行为规范001.lean#L270) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 32 条 · 义务](行为规范001.lean#L274) · [第 33 条 · 直接负责事项](条文补录801.lean#L131) · [34](赣州市科技创新促进条例.lean#L29) · [第 35 条 · 何时开始施行](条文补录001.lean#L990) |
| [赣州市立法条例](原文/赣州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L148) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 7 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 8 条 · 会同职责核对](条文补录2801.lean#L52) · [第 9 条 · 主体许可行为](条文补录901.lean#L129) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [第 12 条 · 及时办理](条文补录1201.lean#L156) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L78) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 17 条 · 报告报送要求](条文补录2401.lean#L50) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 21 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L110) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 29 条 · 过半数](条文补录101.lean#L267) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 31 条 · 条件义务](条文补录401.lean#L353) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 议程前撤回权核对](条文补录3901.lean#L57) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 37 条 · 派员职责核对](条文补录2801.lean#L65) · [第 38 条 · 条件义务](条文补录401.lean#L366) · [第 39 条 · 阶段义务](条文补录501.lean#L106) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 41 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 42 条 · 报告报送要求](条文补录2401.lean#L63) · [43](赣州市立法条例.lean#L13) · [第 44 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L72) · [第 46 条 · 可选决策程序](条文补录3101.lean#L152) · [第 47 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 49 条 · 可选办理方式](条文补录3101.lean#L166) · [第 50 条 · 过半数](条文补录101.lean#L280) · [第 51 条 · 日数余量](条文补录001.lean#L1003) · [第 52 条 · 登记备案要求](条文补录2401.lean#L76) · [第 53 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 54 条 · 择一事由和适用性核对](条文补录7901.lean#L33) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 56 条 · 日数余量](条文补录001.lean#L1016) · [57](赣州市立法条例.lean#L43) · [第 58 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 59 条 · 及时办理](条文补录1201.lean#L169) · [第 60 条 · 主体许可行为](条文补录901.lean#L142) · [61](赣州市立法条例.lean#L81) · [第 62 条 · 条件义务](条文补录401.lean#L379) · [第 63 条 · 何时开始施行](条文补录14203.lean#L59) |
| [赣州市农村住房建设管理条例](原文/赣州市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 鼓励事项](条文补录1501.lean#L68) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L83) · [第 9 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 11 条 · 规划方案核对](条文补录1401.lean#L13) · [第 12 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 13 条 · 数量上限](条文补录101.lean#L115) · [第 14 条 · 义务](行为规范001.lean#L87) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 18 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 工作日数余量](条文补录001.lean#L188) · [第 20 条 · 义务](行为规范001.lean#L91) · [第 21 条 · 并列三项任务](条文补录1101.lean#L91) · [第 22 条 · 免费办理](条文补录1201.lean#L65) · [第 23 条 · 期限余量](数值规则.lean#L40) · [第 24 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 日数余量](条文补录001.lean#L203) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 28 条 · 分句条件义务](条文补录601.lean#L40) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 30 条 · 义务](行为规范001.lean#L95) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 33 条 · 并列依据核对](条文补录2301.lean#L40) · [第 34 条 · 义务](行为规范001.lean#L99) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 37 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 40 条 · 何时开始施行](条文补录001.lean#L217) |
| [赣州市矛盾纠纷多元化解条例](原文/赣州市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L448) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 5 条 · 义务](行为规范001.lean#L231) · [第 6 条 · 义务](行为规范001.lean#L235) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L181) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 各级职责](条文补录701.lean#L144) · [第 12 条 · 及时办理](条文补录1201.lean#L117) · [第 13 条 · 义务](行为规范001.lean#L239) · [第 14 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L243) · [第 16 条 · 会同办理](条文补录1201.lean#L130) · [第 17 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 20 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 21 条 · 主体许可行为](条文补录901.lean#L90) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 24 条 · 主体许可行为](条文补录901.lean#L103) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 27 条 · 并列公开核对](条文补录2301.lean#L110) · [第 28 条 · 条件义务](条文补录401.lean#L262) · [第 29 条 · 条件义务](条文补录401.lean#L275) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 31 条 · 条件义务](条文补录401.lean#L288) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 33 条 · 可选事项正反记录核对](条文补录9701.lean#L72) · [第 34 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 35 条 · 条件义务](条文补录401.lean#L301) · [第 36 条 · 工作日数余量](条文补录001.lean#L962) · [第 37 条 · 阶段义务](条文补录501.lean#L80) · [第 38 条 · 条件许可行为](条文补录901.lean#L116) · [第 39 条 · 期限余量](数值规则.lean#L146) · [第 40 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L113) · [第 41 条 · 各级职责](条文补录701.lean#L157) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 43 条 · 义务](行为规范001.lean#L247) · [第 44 条 · 义务](行为规范001.lean#L251) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 46 条 · 义务](行为规范001.lean#L255) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 48 条 · 何时开始施行](条文补录001.lean#L977) |
| [赣州市饮用水水源保护条例](原文/赣州市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L480) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 制定文件](条文补录1601.lean#L207) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 9 条 · 义务](行为规范001.lean#L281) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 期限余量](数值规则.lean#L160) · [第 13 条 · 并列义务](条文补录401.lean#L392) · [第 14 条 · 标准规范核对](条文补录1401.lean#L91) · [第 15 条 · 禁止行为](条文补录001.lean#L1031) · [第 16 条 · 禁止行为](条文补录001.lean#L1052) · [第 17 条 · 禁止行为](条文补录001.lean#L1070) · [第 18 条 · 禁止行为](条文补录001.lean#L1092) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 20 条 · 直接负责事项](条文补录801.lean#L146) · [第 21 条 · 义务](行为规范001.lean#L285) · [第 22 条 · 义务](行为规范001.lean#L289) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 24 条 · 层级履行核对](条文补录4701.lean#L88) · [第 25 条 · 阶段义务](条文补录501.lean#L119) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 27 条 · 并列行为核对](条文补录2301.lean#L124) · [第 28 条 · 编制文件](条文补录1601.lean#L246) · [第 29 条 · 阶段义务](条文补录501.lean#L132) · [第 30 条 · 任一情形](条文补录001.lean#L1112) · [第 31 条 · 罚款区间](条文补录001.lean#L1130) · [第 32 条 · 罚款区间](条文补录001.lean#L1144) · [第 33 条 · 罚款区间](条文补录001.lean#L1160) · [第 34 条 · 罚款区间](条文补录001.lean#L1176) · [第 35 条 · 罚款区间](条文补录001.lean#L1192) · [第 36 条 · 罚款区间](条文补录001.lean#L1210) · [第 37 条 · 罚款区间](条文补录001.lean#L1223) · [第 38 条 · 倍数罚款](条文补录101.lean#L293) · [第 39 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 40 条 · 罚款上限](条文补录101.lean#L307) · [第 41 条 · 罚款区间](条文补录001.lean#L1238) · [第 42 条 · 罚款区间](条文补录001.lean#L1251) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 45 条 · 何时开始施行](条文补录001.lean#L1264) |
