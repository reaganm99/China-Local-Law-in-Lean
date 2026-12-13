# 商丘市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 550 / 550 个可计条号，其中 534 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [商丘古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第五条　鼓励单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与商丘古城的保护工作，并支持开展与商丘古城保护相关的科学研究、技术创新和专业人才的培养。

[第 5 条 · 列明的参与方式和支持事项 · 查看 Lean 形式化](商丘古城保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明的参与方式和支持事项。单位和个人通过捐赠、资助、提供技术服务或提出建议参与保护，相关科研、技术创新和专业人才培养受到支持。 -/
inductive HeritageParticipation where
  | donation | funding | technicalService | advice | other

def listedParticipationEncouraged (organization individual protection : Bool)
    (method : HeritageParticipation) : Bool :=
  (organization || individual) && protection &&
    match method with
    | .donation | .funding | .technicalService | .advice => true
    | .other => false

inductive HeritageSupport where
  | research | innovation | professionalTraining | other

def listedHeritageSupport (related : Bool) (activity : HeritageSupport) : Bool :=
  related && match activity with
    | .research | .innovation | .professionalTraining => true
    | .other => false

theorem heritageAdviceEncouraged : listedParticipationEncouraged false true true .advice = true := rfl

example : listedParticipationEncouraged true false true .funding = true := rfl
example : listedParticipationEncouraged false true false .advice = false := rfl
example : listedHeritageSupport true .professionalTraining = true := rfl
example : listedHeritageSupport false .research = false := rfl
```

</details>

> 第二十四条　商丘古城保护范围内现有不符合商丘古城保护详细规划的建筑物、构筑物和其他设施，由睢阳区人民政府逐步改造、迁移或者拆除。

[第 24 条 · 现有不符合保护详细规划的设施 · 查看 Lean 形式化](商丘古城保护条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现有不符合保护详细规划的设施。保护范围内现有的建筑物、构筑物和其他设施不符合保护详细规划，由睢阳区人民政府逐步改造、迁移或者拆除。 -/
inductive HeritageAdjustment where
  | alteration | relocation | removal
  deriving DecidableEq

def suiyangGradualAdjustments (inArea existing facility compliant : Bool) :
    List HeritageAdjustment :=
  if inArea && existing && facility && !compliant then
    [.alteration, .relocation, .removal]
  else []

theorem compliantFacilityOutsideAdjustment (inArea existing facility : Bool) :
    suiyangGradualAdjustments inArea existing facility true = [] := by
  simp [suiyangGradualAdjustments]

example : HeritageAdjustment.relocation ∈ suiyangGradualAdjustments true true true false := by decide
example : HeritageAdjustment.removal ∉ suiyangGradualAdjustments false true true false := by decide
```

</details>

> 第二十八条　归德府古城内的消防设施、消防通道，应当按照消防技术标准和规范设置。确因古城保护需要，无法按照标准和规范设置的，由消防救援机构会同自然资源和规划主管部门制定相应的防火安全保护方案。
> 归德府古城内的单位和个人应当做好消防工作，按照有关法律法规和技术规范配备相应的消防器材。
> 禁止在归德府古城内经营或者储存易燃易爆、有毒有害物品。

[第 28 条 · 归德府古城内特定物品经营和储存禁令 · 查看 Lean 形式化](商丘古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 归德府古城内特定物品经营和储存禁令。在古城内经营或者储存易燃易爆、有毒有害物品，适用禁令。 -/
def prohibitedGoodsActivity (inOldCity listedGoods sellingOrOperating storing : Bool) : Bool :=
  inOldCity && listedGoods && (sellingOrOperating || storing)

theorem listedGoodsBusinessProhibited (storing : Bool) :
    prohibitedGoodsActivity true true true storing = true := by
  simp [prohibitedGoodsActivity]

example : prohibitedGoodsActivity true true false true = true := by decide
example : prohibitedGoodsActivity false true true true = false := by decide
example : prohibitedGoodsActivity true false true true = false := by decide
```

</details>

> 第三十一条　归德府古城内除执行工作任务的救护、消防、公安、环卫等特种车辆外，严格控制其他机动车辆通行。

[第 31 条 · 古城内机动车通行及特种车辆例外 · 查看 Lean 形式化](商丘古城保护条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城内机动车通行及特种车辆例外。归德府古城内严格控制机动车辆通行，执行工作任务的特种车辆除外。 -/
def strictlyControlVehiclePassage (inside motorVehicle specialVehicle onDuty : Bool) : Bool :=
  inside && motorVehicle && !(specialVehicle && onDuty)

theorem offDutySpecialVehicleControlled :
    strictlyControlVehiclePassage true true true false = true := rfl

example : strictlyControlVehiclePassage true true false true = true := rfl
example : strictlyControlVehiclePassage true true true true = false := rfl
example : strictlyControlVehiclePassage false true false false = false := rfl
```

</details>

> 第三十二条　归德府古城内禁止露天烧烤食品，禁止焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘或者恶臭气体的物质。

[第 32 条 · 归德府古城内露天烧烤与焚烧禁令 · 查看 Lean 形式化](商丘古城保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 归德府古城内露天烧烤与焚烧禁令。古城内露天烧烤食品即受禁止。焚烧则以物质明列或者产生有毒有害烟尘、恶臭气体为条件。 -/
def prohibitedOpenAirActivity
    (inOldCity outdoorFoodGrilling burning listedMaterial harmfulSmoke foulGas : Bool) : Bool :=
  inOldCity && (outdoorFoodGrilling || (burning && (listedMaterial || harmfulSmoke || foulGas)))

theorem unlistedOdorousBurningProhibited :
    prohibitedOpenAirActivity true false true false false true = true := by decide

example : prohibitedOpenAirActivity true true false false false false = true := by decide
example : prohibitedOpenAirActivity true false true true false false = true := by decide
example : prohibitedOpenAirActivity true false true false false false = false := by decide
```

</details>

### [商丘市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706)

索引公布日 2023-12-26，施行日 2024-03-01。

> 第四十一条　商丘市城乡一体化示范区管委会根据市人民政府的授权，依照本条例做好本辖区内中小学校、幼儿园规划建设的相关工作。

[第 41 条 · 商丘市城乡一体化示范区管委会在本辖区内的学校和幼儿园规划建设职责 · 查看 Lean 形式化](商丘市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商丘市城乡一体化示范区管委会在本辖区内的学校和幼儿园规划建设职责。市人民政府授权后，管委会依照本条例办理其辖区内中小学校、幼儿园的规划建设相关工作。 -/
inductive FacilityKind where
  | primaryOrSecondarySchool
  | kindergarten
  deriving DecidableEq

def facilitiesForPlanningAndConstruction
    (authorizedByCityGovernment inDemonstrationZone : Bool) : List FacilityKind :=
  if authorizedByCityGovernment && inDemonstrationZone then
    [.primaryOrSecondarySchool, .kindergarten]
  else []

theorem schoolPlanningDutyRequiresAuthorizationAndJurisdiction
    (authorizedByCityGovernment inDemonstrationZone : Bool) (facility : FacilityKind) :
    facility ∈ facilitiesForPlanningAndConstruction
      authorizedByCityGovernment inDemonstrationZone ↔
      authorizedByCityGovernment = true ∧ inDemonstrationZone = true := by
  cases authorizedByCityGovernment <;> cases inDemonstrationZone <;> cases facility <;>
    decide

example : FacilityKind.kindergarten ∈ facilitiesForPlanningAndConstruction true true := by
  decide
example : FacilityKind.primaryOrSecondarySchool ∈
    facilitiesForPlanningAndConstruction true true := by decide
example : FacilityKind.kindergarten ∉ facilitiesForPlanningAndConstruction false true := by
  decide
example : FacilityKind.primaryOrSecondarySchool ∉
    facilitiesForPlanningAndConstruction true false := by decide
```

</details>

### [商丘市中心城区河道保护管理条例](https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3)

索引公布日 2023-06-27，施行日 2023-09-01。

> 第五条　城区河道管理实行河（湖）长制，落实城区河道保护管理属地责任，分级分段负责城区内河道的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作。

[第 5 条 · 城区河道属地分工 · 查看 Lean 形式化](商丘市中心城区河道保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城区河道属地分工。城区河道在河湖长制下落实属地责任，分级分段承担所列保护治理工作。 -/
def urbanRiverWork (riverChief territorial byLevel bySegment waterResources shoreline pollution environment ecology : Bool) : Bool :=
  riverChief && territorial && byLevel && bySegment && waterResources &&
    shoreline && pollution && environment && ecology

theorem segmentResponsibilityRequired (water shore pollution environment ecology : Bool) :
    urbanRiverWork true true true false water shore pollution environment ecology = false := rfl

example : urbanRiverWork true true true true true true true true true = true := rfl
example : urbanRiverWork true false true true true true true true true = false := rfl
```

</details>

### [商丘市农田机井沟渠管护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049)

索引公布日 2025-10-20，施行日 2026-01-01。

> 第七条　乡镇人民政府、街道办事处履行以下农田机井管护责任：
> （一）明确管护主体，建立管护机制，开展管护人员培训，对机井管护主体的履约情况进行监督；
> （二）确定维修员，对维修员的工作进行监督指导；
> （三）指导管护主体建立机井设备储备库，储备电力设施、管件、水泵等易损配件；
> （四）对辖区内机井登记造册，建立台账，及时更新机井信息，动态管理；
> （五）设置机井管护公示牌和警示标志等标识。

[第 7 条 · 乡镇和街道的农田机井台账责任 · 查看 Lean 形式化](商丘市农田机井沟渠管护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇和街道的农田机井台账责任。对辖区内农田机井登记造册，并建立台账、及时更新信息和动态管理。 -/
def meetsWellRegisterDuties
    (registered ledgerEstablished timelyUpdates dynamicManagement : Bool) : Bool :=
  registered && ledgerEstablished && timelyUpdates && dynamicManagement

theorem registerWithoutTimelyUpdatesFails (dynamicManagement : Bool) :
    meetsWellRegisterDuties true true false dynamicManagement = false := by
  simp [meetsWellRegisterDuties]

example : meetsWellRegisterDuties true true true true = true := by decide
example : meetsWellRegisterDuties false true true true = false := by decide
```

</details>

> 第十条　报废农田机井应当由县（市）、区人民政府按照规定组织专家进行认定，由乡镇人民政府、街道办事处负责处置工作，消除安全隐患，恢复地貌。

[第 10 条 · 报废农田机井认定和处置 · 查看 Lean 形式化](商丘市农田机井沟渠管护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报废农田机井认定和处置。县级人民政府依规组织专家认定，乡镇或者街道负责处置，消除安全隐患并恢复地貌。 -/
def meetsWellRetirementDuties
    (countyOrganizedExpertDetermination townOrStreetDisposed hazardsResolved terrainRestored :
      Bool) : Bool :=
  countyOrganizedExpertDetermination && townOrStreetDisposed && hazardsResolved && terrainRestored

theorem restoringTerrainRequired (hazardsResolved : Bool) :
    meetsWellRetirementDuties true true hazardsResolved false = false := by
  simp [meetsWellRetirementDuties]

example : meetsWellRetirementDuties true true true true = true := by decide
example : meetsWellRetirementDuties false true true true = false := by decide
```

</details>

> 第十三条　乡镇人民政府、街道办事处履行以下沟渠管护责任：
> （一）建立健全沟渠管护机制和管护队伍，组织开展日常巡查，增加汛前巡查频次；
> （二）组织实施田沟、路沟、村沟和干渠、支渠、斗渠、农渠等沟渠的清淤、疏浚、边坡加固等管护工作；
> （三）组织实施沟渠配套的桥涵、水闸、提灌站等设施管护工作；
> （四）督促指导村民委员会落实管护责任，协调跨行政村沟渠及其配套设施管护工作。

[第 13 条 · 乡镇和街道的沟渠巡查责任 · 查看 Lean 形式化](商丘市农田机井沟渠管护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇和街道的沟渠巡查责任。建立健全管护机制和队伍并组织日常巡查，汛前须增加巡查频次。 -/
def meetsDitchPatrolDuties
    (mechanism team routinePatrol : Bool) (routineFrequency preFloodFrequency : Nat) : Bool :=
  mechanism && team && routinePatrol && decide (routineFrequency < preFloodFrequency)

theorem unchangedPatrolFrequencyFails (frequency : Nat) :
    meetsDitchPatrolDuties true true true frequency frequency = false := by
  simp [meetsDitchPatrolDuties]

example : meetsDitchPatrolDuties true true true 2 3 = true := by decide
example : meetsDitchPatrolDuties true true true 3 2 = false := by decide
example : meetsDitchPatrolDuties true false true 2 3 = false := by decide
```

</details>

### [商丘市城市供水条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十一条　用水单位自行建设的与城市公共供水管道连接的管道及其附属设施，其设计方案技术审查和竣工验收应当有城市公共供水企业参与；验收合格后，方可与城市公共供水管网连接使用。

[第 11 条 · 用水单位自建连接设施的审查与验收 · 查看 Lean 形式化](商丘市城市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用水单位自建连接设施的审查与验收。用水单位自建的连接管道及附属设施，公共供水企业须参与技术审查和竣工验收。连接使用以验收合格为前提。 -/
def meetsConnectionRequirements
    (supplierInDesignReview supplierInAcceptance acceptancePassed : Bool) : Bool :=
  supplierInDesignReview && supplierInAcceptance && acceptancePassed

theorem reviewAndParticipationDoNotReplaceAcceptance
    (designParticipation acceptanceParticipation : Bool) :
    meetsConnectionRequirements designParticipation acceptanceParticipation false = false := by
  simp [meetsConnectionRequirements]

example : meetsConnectionRequirements true true true = true := by decide
example : meetsConnectionRequirements true false true = false := by decide
```

</details>

> 第十二条　经验收合格的新建、改建、扩建的城市供水设施，建设单位应当进行清洗、消毒，并经具有相应资质的水质检测机构对水质进行检测，检测合格后，方可投入使用。

[第 12 条 · 经验收合格的新建、改建、扩建城市供水设施 · 查看 Lean 形式化](商丘市城市供水条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经验收合格的新建、改建、扩建城市供水设施。建设单位履行清洗和消毒义务，经相应资质机构检测水质且检测合格后方可投入使用。 -/
inductive WaterFacilityProject where
  | newBuild | reconstruction | expansion | other

def waterFacilityUseGate (project : WaterFacilityProject)
    (accepted cleaned disinfected qualifiedAgency waterPassed : Bool) : Bool :=
  match project with
  | .newBuild | .reconstruction | .expansion =>
      accepted && cleaned && disinfected && qualifiedAgency && waterPassed
  | .other => false

theorem qualifiedTestingAgencyRequired :
    waterFacilityUseGate .newBuild true true true false true = false := rfl

example : waterFacilityUseGate .expansion true true true true true = true := rfl
example : waterFacilityUseGate .reconstruction true true false true true = false := rfl
```

</details>

> 第二十五条　城市公共供水企业应当与用户依法签订供用水合同，主要内容包括：水质水压标准、收费标准、结算方式、服务范围、供水设施维护责任、违约责任以及约定的其他事项。

[第 25 条 · 公共供水企业与用户的供用水合同 · 查看 Lean 形式化](商丘市城市供水条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共供水企业与用户的供用水合同。合同须依法签订，列入水质水压标准、收费标准、结算方式、服务范围、设施维护责任、违约责任及双方约定的其他事项。 -/
def meetsWaterContractRequirements
    (lawfullySigned qualityAndPressure rates settlement serviceScope maintenance breach
      agreedOtherTermsIncluded : Bool) : Bool :=
  lawfullySigned && qualityAndPressure && rates && settlement && serviceScope &&
    maintenance && breach && agreedOtherTermsIncluded

theorem missingBreachTermsFailsContractRequirements (otherTerms : Bool) :
    meetsWaterContractRequirements true true true true true true false otherTerms = false := by
  simp [meetsWaterContractRequirements]

example : meetsWaterContractRequirements true true true true true true true true = true := by decide
example : meetsWaterContractRequirements true true true false true true true true = false := by decide
```

</details>

> 第二十六条　城市公共供水企业应当根据供用水合同约定，按照规范、安全、便民的原则，提供供水服务，履行下列义务：
> （一）使用符合国家、省有关饮用水卫生安全标准的净水剂、消毒剂等产品，并按照卫生规范要求定期对城市公共供水设施进行清洗、消毒及维护；
> （二）公开业务受理范围、办事程序、受理时限、服务承诺、投诉电话以及收费标准等服务内容，设立用户服务中心和二十四小时服务热线，向用户提供“一站式”服务，接受用户咨询、求助及投诉，并在规定时间内给予解决或者答复，不予受理的应当明确告知理由；
> （三）及时办理开户、更名、增加用水容量、改变用水性质、改变水表安装位置、非居民用户中止用水或者恢复用水等用户申请事项；
> （四）法律、法规规定以及合同约定的其他义务。

[第 26 条 · 公共供水企业服务及用户事项处理义务 · 查看 Lean 形式化](商丘市城市供水条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共供水企业服务及用户事项处理义务。按合同及规范、安全、便民原则服务；使用符合标准的产品并按卫生规范定期清洗、消毒及维护；公开列明信息，设中心和二十四小时热线，提供一站式服务，接受用户咨询、求助和投诉，在规定时间内解决或答复，不予受理时说明理由；及时办理列明申请并履行其他法定及合同义务。 -/
def waterUserHandling (accepted timelyResolved timelyAnswered rejectionReason : Bool) : Bool :=
  if accepted then timelyResolved || timelyAnswered else rejectionReason

structure WaterServiceChecks where
  contractService : Bool
  standardSafeConvenient : Bool
  compliantProducts : Bool
  periodicSanitaryCare : Bool
  disclosedServiceContents : Bool
  userServiceCenter : Bool
  hotlineHours : Nat
  oneStopService : Bool
  takesInquiriesHelpComplaints : Bool
  timelyApplications : Bool
  otherLegalContractDuties : Bool

def satisfiesWaterServiceDuties (checks : WaterServiceChecks)
    (allUserMattersHandled : Bool) : Bool :=
  checks.contractService && checks.standardSafeConvenient && checks.compliantProducts &&
  checks.periodicSanitaryCare && checks.disclosedServiceContents &&
  checks.userServiceCenter && decide (checks.hotlineHours = 24) &&
  checks.oneStopService && checks.takesInquiriesHelpComplaints && allUserMattersHandled &&
  checks.timelyApplications && checks.otherLegalContractDuties

theorem rejectionRequiresReason (resolved answered : Bool) :
    waterUserHandling false resolved answered false = false := rfl

example : waterUserHandling true false true false = true := rfl
example : waterUserHandling false true true false = false := rfl
example : satisfiesWaterServiceDuties
    ⟨true, true, true, true, true, true, 24, true, true, true, true⟩ true = true := rfl
example : satisfiesWaterServiceDuties
    ⟨true, true, true, true, true, true, 23, true, true, true, true⟩ true = false := rfl
```

</details>

> 第三十七条　二次供水设施管理单位对二次供水水质每半年至少检测一次；对二次供水设施每半年至少清洗、消毒一次，并建立清洗、消毒档案。
> 二次供水设施管理单位应当于清洗、消毒三日前在供水区域内发布公告，清洗、消毒后应当委托具有相应资质的水质检测机构对水质进行检测，检测合格后方可投入使用，将检测结果记入相关档案，并向用户公开。

[第 37 条 · 二次供水定期维护与复用的管理条件 · 查看 Lean 形式化](商丘市城市供水条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水定期维护与复用的管理条件。每半年至少各检测、清洗消毒一次，建立档案。清洗消毒三日前在供水区域公告，完成后由有资质机构检测合格才可复用，并记录和公开结果。 -/
def meetsHalfYearDuties (tests cleaningAndDisinfection : Nat) (maintenanceArchived : Bool) : Bool :=
  decide (1 ≤ tests ∧ 1 ≤ cleaningAndDisinfection) && maintenanceArchived

def meetsResumptionRequirements
    (noticeDays : Nat) (localNotice qualifiedTestingAfterCleaning passed archived published : Bool) :
    Bool :=
  decide (3 ≤ noticeDays) && localNotice && qualifiedTestingAfterCleaning && passed && archived &&
    published

theorem cleaningNoticeBoundary :
    meetsResumptionRequirements 3 true true true true true = true ∧
      meetsResumptionRequirements 2 true true true true true = false := by decide

example : meetsHalfYearDuties 1 1 true = true := by decide
example : meetsHalfYearDuties 2 0 true = false := by decide
example : meetsResumptionRequirements 3 true true false true true = false := by decide
```

</details>

### [商丘市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三条　城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、部门联动、公众参与、社会监督相结合的原则。

[第 3 条 · 公众参与和社会监督管理原则 · 查看 Lean 形式化](商丘市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众参与和社会监督管理原则。城市市容和环境卫生管理结合公众参与和社会监督 -/
def publicInvolvementPrinciples (publicParticipation socialOversight : Bool) : Bool :=
  publicParticipation && socialOversight
theorem publicInvolvementPrinciplesRequiresSecond (publicParticipation socialOversight : Bool)
    (h : publicInvolvementPrinciples publicParticipation socialOversight = true) : socialOversight = true :=
  (Bool.and_eq_true_iff.mp h).2
example : publicInvolvementPrinciples true true = true := by decide
example : publicInvolvementPrinciples true false = false := by decide
```

</details>

> 第九条　城市市容和环境卫生责任区的责任内容：
> （一）保持市容整洁，无出店经营、占道经营、私搭乱建、乱扯乱挂、乱贴乱画、乱堆乱放、违规散发宣传品、违规设置户外广告和门头牌匾等情形；
> （二）保持环境卫生清洁，无暴露垃圾、粪便、渣土、油渍、污水污迹、杂草、妨碍交通的积雪（冰）、积水和引发病媒生物孳生的其他污染源，水域无明显漂浮物和污染物；
> （三）按照规定设置市容和环境卫生设施，保持整洁、完好；
> （四）法律、法规规定的其他市容和环境卫生责任内容。

[第 9 条 · 第三项设施维护 · 查看 Lean 形式化](商丘市城市市容和环境卫生管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项设施维护。按规定设置市容和环境卫生设施并保持整洁完好 -/
def sanitationFacilityResponsibility (installedAsRequired cleanAndIntact : Bool) : Bool :=
  installedAsRequired && cleanAndIntact
theorem sanitationFacilityResponsibilityRequiresSecond (installedAsRequired cleanAndIntact : Bool)
    (h : sanitationFacilityResponsibility installedAsRequired cleanAndIntact = true) : cleanAndIntact = true :=
  (Bool.and_eq_true_iff.mp h).2
example : sanitationFacilityResponsibility true true = true := by decide
example : sanitationFacilityResponsibility true false = false := by decide
```

</details>

> 第三十三条　环境卫生专业单位或者产权、管理单位应当对垃圾收集点、转运站、处理场、公共厕所定期消毒灭害并建立台账，垃圾箱（桶）应当加盖（罩），防止污染环境和蚊蝇等虫害孳生。

[第 33 条 · 台账与垃圾箱桶加盖要求 · 查看 Lean 形式化](商丘市城市市容和环境卫生管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台账与垃圾箱桶加盖要求。有关责任单位应建立台账，垃圾箱桶应加盖或加罩 -/
def sanitationAdministrativeMeasures (ledgerKept binsCovered : Bool) : Bool :=
  ledgerKept && binsCovered
theorem sanitationAdministrativeMeasuresRequiresSecond (ledgerKept binsCovered : Bool)
    (h : sanitationAdministrativeMeasures ledgerKept binsCovered = true) : binsCovered = true :=
  (Bool.and_eq_true_iff.mp h).2
example : sanitationAdministrativeMeasures true true = true := by decide
example : sanitationAdministrativeMeasures true false = false := by decide
```

</details>

### [商丘市城市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十七条　城乡一体化示范区管委会根据市人民政府的委托，按照本条例做好本辖区内的扬尘污染防治及其监督管理工作。

[第 27 条 · 城乡一体化示范区管委会在本辖区内承担的职责 · 查看 Lean 形式化](商丘市城市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡一体化示范区管委会在本辖区内承担的职责。市人民政府委托与本辖区条件共同限定参照本条例开展的扬尘污染防治及监督管理工作。 -/
inductive DustWork where
  | preventionAndControl
  | supervisionAndManagement
  deriving DecidableEq

def assignedDustWork (delegatedByCityGovernment inDemonstrationZone : Bool) :
    List DustWork :=
  if delegatedByCityGovernment && inDemonstrationZone then
    [.preventionAndControl, .supervisionAndManagement]
  else []

theorem dutiesRequireDelegationAndJurisdiction
    (delegatedByCityGovernment inDemonstrationZone : Bool) (work : DustWork) :
    work ∈ assignedDustWork delegatedByCityGovernment inDemonstrationZone ↔
      delegatedByCityGovernment = true ∧ inDemonstrationZone = true := by
  cases delegatedByCityGovernment <;> cases inDemonstrationZone <;> cases work <;>
    decide

example : DustWork.supervisionAndManagement ∈ assignedDustWork true true := by decide
example : DustWork.preventionAndControl ∉ assignedDustWork false true := by decide
example : DustWork.supervisionAndManagement ∉ assignedDustWork true false := by decide
```

</details>

### [商丘市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943)

索引公布日 2022-08-22，施行日 2022-10-01。

> 第五条　市、县（市）、区人民政府应急管理部门对本行政区域内居民住宅区的消防工作实施监督管理，并由本级人民政府消防救援机构负责实施。
> 教育体育、公安、民政、自然资源和规划、住房城乡建设、城市管理、农业农村、市场监管、政务服务和大数据管理等有关部门，按照法律、法规的规定以及消防安全责任制的要求做好居民住宅区的消防安全管理工作。

[第 5 条 · 居民住宅区消防工作的部门分工 · 查看 Lean 形式化](商丘市居民住宅区消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民住宅区消防工作的部门分工。应急管理部门监督管理本辖区内居民住宅区消防工作，本级消防救援机构负责实施。有关部门依法律法规和消防安全责任制做好管理。 -/
inductive ResidentialFireAgency where
  | emergencyDepartment | rescueBody | otherDepartment

def designatedImplementation (agency : ResidentialFireAgency) (sameLevel : Bool) : Bool :=
  match agency with
  | .rescueBody => sameLevel
  | _ => false

theorem differentLevelNotDesignated (agency : ResidentialFireAgency) :
    designatedImplementation agency false = false := by cases agency <;> rfl

example : designatedImplementation .rescueBody true = true := rfl
example : designatedImplementation .emergencyDepartment true = false := rfl
```

</details>

> 第十一条　村（居）民委员会应当履行下列职责：
> （一）确定消防安全管理人，组织制定防火安全公约，开展防火宣传教育、防火安全检查巡查、消防演练和初起火灾扑救等工作；
> （二）根据需要，建立志愿消防队、微型消防站，配备必要的消防器材；
> （三）协助消防救援机构及有关部门进行火灾扑救、火灾现场保护和火灾事故处理；
> （四）对孤寡老人、残疾人、智障人、瘫痪病人等行动不便人员登记造册，帮助排查住所火灾隐患；
> （五）在农业收获季节、重大节假日、农村庙会，以及各种集会期间，对居民集中居住区域开展有针对性的消防宣传教育，增加消防安全检查频率，及时发现和消除火灾隐患。
> （六）法律、法规规定的其他职责。

[第 11 条 · 村居委员会消防管理的组织职责 · 查看 Lean 形式化](商丘市居民住宅区消防安全管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居委员会消防管理的组织职责。村居委员会应确定管理人并组织制定防火安全公约；消防组织与器材配置根据需要确定。本模型限组织职责。 -/
def committeeOrganization (manager agreement additionalResourcesNeeded resourcesArranged : Bool) : Bool :=
  manager && agreement && (!additionalResourcesNeeded || resourcesArranged)

theorem managerStillRequired (agreement needed arranged : Bool) :
    committeeOrganization false agreement needed arranged = false := rfl

example : committeeOrganization true true false false = true := rfl
example : committeeOrganization true true true false = false := rfl
```

</details>

> 第十四条　居民住宅区的业主大会、业主委员会应当履行下列消防安全责任:
> （一）督促业主、物业使用人遵守消防安全管理规定，落实管理规约和物业服务合同约定的消防安全事项；
> （二）监督和支持物业服务企业落实消防安全防范服务事项；
> （三）配合乡镇人民政府、街道办事处和负有消防安全监督管理职责的部门、村（居）民委员会、物业服务企业依法履行消防安全管理职责；
> （四）法律、法规规定的其他消防安全责任。

[第 14 条 · 住宅区业主大会和业主委员会消防责任 · 查看 Lean 形式化](商丘市居民住宅区消防安全管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区业主大会和业主委员会消防责任。列出对业主及使用人的督促、对物业服务企业的监督与支持，以及与相关主体依法配合的责任。 -/
def ownersBodyDuties (urgeCompliance superviseProvider supportProvider cooperate : Bool) : Bool :=
  urgeCompliance && superviseProvider && supportProvider && cooperate

theorem propertyServiceSupportRequired (cooperate : Bool) :
    ownersBodyDuties true true false cooperate = false := rfl

example : ownersBodyDuties true true true true = true := rfl
example : ownersBodyDuties false true true true = false := rfl
```

</details>

> 第二十六条　任何单位和个人不得在居民住宅区内实施下列行为：
> （一）占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高作业场地等；
> （二）损坏、挪用、埋压或者擅自拆除、停用消防设施、器材；
> （三）遮挡、覆盖消防警示、指示标志；
> （四）在居住建筑物的公共走道、楼梯间、门厅内存放电动非机动车或者为电动非机动车充电，或者在室内为电动非机动车充电；
> （五）损坏电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物；
> （六）在架空层、设备层、避难层、地下车库堆放杂物等影响消防安全；
> （七）违反有关消防技术标准和管理规定进行电焊、气焊、气割等作业或者对建筑物外立面进行装修、装饰；
> （八）违法设置经营性场所、库房或者住宿与生产、储存、经营合用场所；
> （九）生产、储存、经营易燃易爆危险品；
> （十）违反燃气、电器安全使用规定，安装、改装、使用、拆除燃气、电器设备和用具；
> （十一）其他影响消防安全的行为。

[第 26 条 · 住宅区电动非机动车存放和充电规则 · 查看 Lean 形式化](商丘市居民住宅区消防安全管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区电动非机动车存放和充电规则。本模型覆盖第四项。公共走道、楼梯间、门厅禁止存放电动非机动车，公共走道、楼梯间、门厅和其他室内区域禁止为其充电。 -/
inductive ResidentialBikeLocation where
  | commonCorridor | stairwell | lobby | otherIndoor | otherOutdoor

def prohibitedBikeUse (location : ResidentialBikeLocation) (charging : Bool) : Bool :=
  match location with
  | .commonCorridor | .stairwell | .lobby => true
  | .otherIndoor => charging
  | .otherOutdoor => false

theorem indoorChargingProhibited : prohibitedBikeUse .otherIndoor true = true := rfl

example : prohibitedBikeUse .lobby false = true := rfl
example : prohibitedBikeUse .otherIndoor false = false := rfl
```

</details>

### [商丘市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15)

索引公布日 2022-11-15，施行日 2022-11-15。

> 第四条　文明行为促进工作在党委统一领导下，坚持倡导、鼓励、教育相结合的原则，构建政府主导、部门推进、社会共建、全民参与的工作机制。

[第 4 条 · 文明行为促进工作机制 · 查看 Lean 形式化](商丘市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作机制。工作在党委统一领导下进行，原则结合倡导、鼓励、教育，机制包括政府主导、部门推进、社会共建和全民参与。 -/
def promotionFramework (partyLeadership advocacy encouragement education governmentLead departmentAction socialCollaboration publicParticipation : Bool) : Bool :=
  partyLeadership && advocacy && encouragement && education && governmentLead &&
    departmentAction && socialCollaboration && publicParticipation

theorem noUnifiedLeadership (a b c d e f g : Bool) :
    promotionFramework false a b c d e f g = false := rfl

example : promotionFramework true true true true true true true true = true := rfl
example : promotionFramework true true true true true true true false = false := rfl
```

</details>

> 第八条　公民应当弘扬社会正能量，争做助人为乐、诚实守信、见义勇为、敬业奉献、孝老爱亲的"商丘好人"。

[第 8 条 · 商丘好人倡导 · 查看 Lean 形式化](商丘市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商丘好人倡导。将助人为乐、诚实守信、见义勇为、敬业奉献和孝老爱亲列为公民应当弘扬的行为取向。 -/
inductive CivicTrait where
  | helpfulness | honesty | courage | dedication | careForFamily | personalFame

def encouragedTrait : CivicTrait → Bool
  | .helpfulness | .honesty | .courage | .dedication | .careForFamily => true
  | .personalFame => false

theorem honestyIsEncouraged : encouragedTrait .honesty = true := rfl

example : encouragedTrait .careForFamily = true := rfl
example : encouragedTrait .personalFame = false := rfl
```

</details>

> 第三十七条　违反本条例规定应当受到罚款处罚的行为人，自愿向行政执法部门申请参加与文明行为促进工作相关的社会服务的，可以从轻、减轻或者免予罚款。

[第 37 条 · 罚款裁量的申请条件 · 查看 Lean 形式化](商丘市文明行为促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款裁量的申请条件。应受罚款者自愿向行政执法部门申请参与相关社会服务的，行政执法部门可以从轻、减轻或者免予罚款。 -/
def mayAdjustFine (liable voluntary appliedToEnforcer relevantService : Bool) : Bool :=
  liable && voluntary && appliedToEnforcer && relevantService

theorem voluntaryApplicationRequired (applied related : Bool) :
    mayAdjustFine true false applied related = false := rfl

example : mayAdjustFine true true true true = true := rfl
example : mayAdjustFine true true true false = false := rfl
```

</details>

### [商丘市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102)

索引公布日 2024-07-09，施行日 2024-08-01。

> 第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》和《河南省气象灾害防御条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 气象灾害损失防控目的 · 查看 Lean 形式化](商丘市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象灾害损失防控目的。避免并减轻气象灾害造成的损失 -/
def lossPreventionPurpose (avoidLoss reduceLoss : Bool) : Bool :=
  avoidLoss && reduceLoss
theorem lossPreventionPurposeRequiresSecond (avoidLoss reduceLoss : Bool)
    (h : lossPreventionPurpose avoidLoss reduceLoss = true) : reduceLoss = true :=
  (Bool.and_eq_true_iff.mp h).2
example : lossPreventionPurpose true true = true := by decide
example : lossPreventionPurpose true false = false := by decide
```

</details>

> 第四条　市、县（市）、区气象主管机构负责本行政区域灾害性天气的监测、预报、预警，组织开展气象灾害风险评估、气候可行性论证和人工影响天气等工作，协同有关部门依法做好气象衍生、次生灾害的防御工作。
> 市、县（市）、区应急管理部门负责职责范围内的气象防灾减灾工作，指导、协调气象灾害救助，统筹气象灾害应急救援。
> 发展改革、教育体育、工业和信息化、公安、民政、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水利、农业农村、商务、文化广电和旅游、卫生健康、粮食和物资储备等部门和供电、通信等单位应当按照各自职责共同做好气象灾害防御工作。

[第 4 条 · 第一款气象主管机构职责 · 查看 Lean 形式化](商丘市气象灾害防御条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款气象主管机构职责。气象主管机构在本行政区域负责监测和预报并发布预警 -/
def weatherServices (monitoredAndForecast warningIssued : Bool) : Bool :=
  monitoredAndForecast && warningIssued
theorem weatherServicesRequiresSecond (monitoredAndForecast warningIssued : Bool)
    (h : weatherServices monitoredAndForecast warningIssued = true) : warningIssued = true :=
  (Bool.and_eq_true_iff.mp h).2
example : weatherServices true true = true := by decide
example : weatherServices true false = false := by decide
```

</details>

> 第十九条　市、县（市）、区人民政府及其有关部门根据气象灾害应急处置工作需要，可以依法采取下列一项或者多项应急处置措施：
> （一）标明危险区域，划定警戒区，实行交通管制；
> （二）决定停工、停产、停课、停业、停运；
> （三）转移、撤离或者疏散易受气象灾害危害的人员并予以妥善安置，转移重要财产，向受到危害的人员提供避难场所，实施医疗救护和卫生防疫等保障措施；
> （四）保障食品、饮用水、燃料等基本生活必需品的供应；
> （五）临时征用房屋、物料、运输工具和通信设备等；
> （六）采取措施防止发生衍生、次生灾害；
> （七）抢修被损坏的供水、排水、供电、供气、供热、交通、通信等公共设施；
> （八）组织单位和个人参加应急救援和处置工作，要求具有特定专长的人员提供救助服务；
> （九）从严惩处哄抢财物、散布谣言信息、干扰破坏应急处置工作等扰乱社会秩序的行为，维护社会治安；
> （十）法律、法规规定的其他应急处置措施。
> 临时征用的房屋、物料、运输工具和其他设施设备，使用后应当及时返还，并依法给予补偿。
> 遇有突发气象灾害情况紧急时，村（居）民委员会、企业、学校等单位应当及时动员并组织受到灾害威胁的人员转移、疏散；物业服务人应当积极采取应急处置措施，组织业主开展自救、互救。

[第 19 条 · 第二款临时征用后续义务 · 查看 Lean 形式化](商丘市气象灾害防御条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款临时征用后续义务。临时征用物使用后应及时返还并依法补偿 -/
def requisitionFollowup (returnedPromptly compensatedLawfully : Bool) : Bool :=
  returnedPromptly && compensatedLawfully
theorem requisitionFollowupRequiresSecond (returnedPromptly compensatedLawfully : Bool)
    (h : requisitionFollowup returnedPromptly compensatedLawfully = true) : compensatedLawfully = true :=
  (Bool.and_eq_true_iff.mp h).2
example : requisitionFollowup true true = true := by decide
example : requisitionFollowup true false = false := by decide
```

</details>

> 第二十条　根据防御暴雨气象灾害的需要，下列单位应当在各自职责范围内做好以下工作：
> （一）应急管理部门组织指导暴雨灾害应急救援，核查发布灾情，协调受灾区域救灾和救助受灾群众等。
> （二）教育体育部门组织对学校、体育场馆开展安全隐患排查，根据暴雨等级指导学校、幼儿园停课以及教职员工、学生安全转移等。
> （三）公安机关保障各级防灾救灾指挥车辆、抢险车辆的优先快速通行，路面巡查和交通引导，实施交通管制并及时向社会发布管制信息，参与抢险救灾，协助组织危险地区人员安全转移等。
> （四）民政部门指导民政服务机构做好灾害应对，适时开放民政服务机构作为应急避灾场所，灾害应急期救助和过渡期救助后，及时将符合条件的受灾群众纳入社会救助保障范围等。
> （五）住房城乡建设、城市管理（市政建设）部门按照各自职责组织城市排水防涝设施维护，对所管辖道路、桥梁、路灯、窨井等市政公共设施和户外广告牌开展安全隐患排查和抢修，落实城市排水防涝应急处置措施和易涝积水点的疏通；督促建设单位和施工单位对在建工地的临时建筑及构筑物、基坑、地下空间、挡土墙、塔吊等开展安全隐患排查、整改以及施工现场人员安全撤离、转移，指导建筑企业做好应急抢险等。
> （六）交通运输部门督促、指导所管辖公路、运输场站管养单位开展巡查排查、应急抢险，协助公安交警部门实施交通管制，管控存在通行安全隐患的公路、涵洞、桥梁，组织、协调运输力量做好救援人员、物资、设备的紧急运输等。
> （七）水利部门开展河道、水库、堤防、闸坝等重点设施的巡查和洪水监测、预测、预警，科学调度水工程，指导有关单位疏浚河道沟渠、应急泄洪，为加固病险水库、险工险段、水闸、堤坝等提供抢险技术指导等。
> （八）农业农村部门督促、指导农作物保护和抢收，调查核实农业灾害损失信息，提供农业救灾复产的技术指导等。
> （九）卫生健康部门组织受灾区域卫生防疫和医疗救护工作，提供受灾区域疫情与防治信息，防止、控制疾病发生和疫情蔓延等。
> （十）消防救援机构组织、指挥所属消防救援队伍参与抢险救援工作，疏散和营救危险地区的遇险群众等。
> （十一）供电企业加强电网运营监控，开展所属的电力设施检查，及时排查故障、排除隐患等。
> 其他有关部门应当在各自职责范围内做好暴雨灾害预警响应和应急处置相关工作。
> 地下商城、地下车库、地下通道等低洼易涝地点经营管理单位，应当做好排涝设施的完善和维护，配备沙袋、挡水板、排水泵等应急物资和设备，并根据暴雨等级采取相应措施疏散群众。

[第 20 条 · 第八项农业农村部门职责 · 查看 Lean 形式化](商丘市气象灾害防御条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项农业农村部门职责。调查核实农业灾害损失信息并提供农业救灾复产技术指导 -/
def agriculturalRecovery (lossVerified recoveryGuidance : Bool) : Bool :=
  lossVerified && recoveryGuidance
theorem agriculturalRecoveryRequiresSecond (lossVerified recoveryGuidance : Bool)
    (h : agriculturalRecovery lossVerified recoveryGuidance = true) : recoveryGuidance = true :=
  (Bool.and_eq_true_iff.mp h).2
example : agriculturalRecovery true true = true := by decide
example : agriculturalRecovery true false = false := by decide
```

</details>

> 第二十七条　商丘市城乡一体化示范区管委会，依照本条例做好本辖区气象灾害防御工作。

[第 27 条 · 示范区管委会职责的地域和事项 · 查看 Lean 形式化](商丘市气象灾害防御条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 示范区管委会职责的地域和事项。示范区管委会依条例负责本辖区的气象灾害防御 -/
def committeeDefenseScope (weatherDisasterDefense inDemonstrationArea : Bool) : Bool :=
  weatherDisasterDefense && inDemonstrationArea
theorem committeeDefenseScopeRequiresSecond (weatherDisasterDefense inDemonstrationArea : Bool)
    (h : committeeDefenseScope weatherDisasterDefense inDemonstrationArea = true) : inDemonstrationArea = true :=
  (Bool.and_eq_true_iff.mp h).2
example : committeeDefenseScope true true = true := by decide
example : committeeDefenseScope true false = false := by decide
```

</details>

### [商丘市淮海战役红色资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71)

索引公布日 2025-04-24，施行日 2025-07-01。

> 第九条　市、县（市、区）人民政府文化和旅游（文物）部门应当会同退役军人事务、党史地方志、档案等部门组织开展淮海战役红色资源专项调查和征集、抢救工作，以淮海战役总前委旧址（张菜园）、淮海战役陈官庄地区歼灭战烈士陵园、张公店战斗旧址、张公店烈士陵园等为重点，进行记录、整理、建档，拟定淮海战役红色资源名录的建议名单，组织开展论证评审，报同级人民政府核定公布，并报上一级文化和旅游（文物）部门备案。

[第 9 条 · 淮海战役红色资源名录的准备与核定 · 查看 Lean 形式化](商丘市淮海战役红色资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 淮海战役红色资源名录的准备与核定。文旅文物部门会同相关部门开展调查、征集、抢救及记录整理建档，拟定建议名单并组织评审，报同级政府核定公布，报上一级文旅文物部门备案。 -/
def redResourceListSteps (jointInvestigation collected rescued recorded organized archived proposed reviewed localApproval publicized higherFiling : Bool) : Bool :=
  jointInvestigation && collected && rescued && recorded && organized && archived &&
    proposed && reviewed && localApproval && publicized && higherFiling

theorem upperLevelFilingRequired :
    redResourceListSteps true true true true true true true true true true false = false := rfl

example : redResourceListSteps true true true true true true true true true true true = true := rfl
example : redResourceListSteps true true true true true true true false true true true = false := rfl
```

</details>

### [商丘市黄河故道湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第一条　为了加强黄河故道湿地保护，维护黄河故道湿地生态功能和生物多样性，促进黄河故道湿地资源可持续发展，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的生态功能与可持续发展 · 查看 Lean 形式化](商丘市黄河故道湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的生态功能与可持续发展。维护湿地生态功能并促进湿地资源可持续发展 -/
def wetlandPurpose (preserveEcologicalFunction promoteSustainability : Bool) : Bool :=
  preserveEcologicalFunction && promoteSustainability
theorem wetlandPurposeRequiresSecond (preserveEcologicalFunction promoteSustainability : Bool)
    (h : wetlandPurpose preserveEcologicalFunction promoteSustainability = true) : promoteSustainability = true :=
  (Bool.and_eq_true_iff.mp h).2
example : wetlandPurpose true true = true := by decide
example : wetlandPurpose true false = false := by decide
```

</details>

> 第三条　本条例所称黄河故道湿地是指位于商丘市民权县、梁园区、虞城县行政区域内黄河故道沿线常年或者季节性积水、适宜野生动植物生存、具有生态调控功能的潮湿地带和水域，包括河流、湖泊、滩涂等自然湿地，以及青头潜鸭、震旦鸦雀、东方白鹳、灰鹤等重点保护野生动物的栖息地和繁殖地、野生植物的原生地等人工湿地。
> 本条例所称黄河故道湿地资源，是指湿地及依附湿地栖息、繁衍、生存的野生动物资源和各种植物资源。

[第 3 条 · 定义中的地域条件 · 查看 Lean 形式化](商丘市黄河故道湿地保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中的地域条件。湿地位于民权县、梁园区、虞城县行政区域内的黄河故道沿线 -/
def wetlandGeography (inMinquanLiangyuanOrYucheng alongOldCourse : Bool) : Bool :=
  inMinquanLiangyuanOrYucheng && alongOldCourse
theorem wetlandGeographyRequiresSecond (inMinquanLiangyuanOrYucheng alongOldCourse : Bool)
    (h : wetlandGeography inMinquanLiangyuanOrYucheng alongOldCourse = true) : alongOldCourse = true :=
  (Bool.and_eq_true_iff.mp h).2
example : wetlandGeography true true = true := by decide
example : wetlandGeography true false = false := by decide
```

</details>

> 第二十七条　市、县（区）人民政府及其公安、自然资源、生态环境、水利、农业农村、文化广电和旅游、乡村振兴等主管部门应当定期与黄河故道湿地所在地相邻的其他市、县人民政府及其公安、自然资源、生态环境、水利、农业农村、文化广电和旅游、乡村振兴等主管部门互通情况，预防和处置跨行政区域的损害黄河故道湿地生态功能的行为，逐步建立跨行政区域黄河故道湿地保护执法协作机制。

[第 27 条 · 相邻市县协作程序 · 查看 Lean 形式化](商丘市黄河故道湿地保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相邻市县协作程序。定期互通情况并预防和处置跨区域损害湿地生态功能的行为 -/
def interjurisdictionalCooperation (regularUpdates crossBoundaryPreventionAndResponse : Bool) : Bool :=
  regularUpdates && crossBoundaryPreventionAndResponse
theorem interjurisdictionalCooperationRequiresSecond (regularUpdates crossBoundaryPreventionAndResponse : Bool)
    (h : interjurisdictionalCooperation regularUpdates crossBoundaryPreventionAndResponse = true) : crossBoundaryPreventionAndResponse = true :=
  (Bool.and_eq_true_iff.mp h).2
example : interjurisdictionalCooperation true true = true := by decide
example : interjurisdictionalCooperation true false = false := by decide
```

</details>

> 第三十二条　县（区）人民政府自然资源主管部门，可以在其法定权限内，依法委托具备《中华人民共和国行政处罚法》规定条件的湿地管理机构实施行政处罚。

[第 32 条 · 行政处罚委托的权限与对象 · 查看 Lean 形式化](商丘市黄河故道湿地保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚委托的权限与对象。县区自然资源主管部门在法定权限内委托，且湿地管理机构须具备法定条件 -/
def penaltyDelegationThreshold (withinAuthority eligibleInstitution : Bool) : Bool :=
  withinAuthority && eligibleInstitution
theorem penaltyDelegationThresholdRequiresSecond (withinAuthority eligibleInstitution : Bool)
    (h : penaltyDelegationThreshold withinAuthority eligibleInstitution = true) : eligibleInstitution = true :=
  (Bool.and_eq_true_iff.mp h).2
example : penaltyDelegationThreshold true true = true := by decide
example : penaltyDelegationThreshold true false = false := by decide
```

</details>

### [商丘市黄河故道生态林保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53)

索引公布日 2026-08-19，施行日 2026-10-01。

> 第二条　本市行政区域内黄河故道生态林的规划、建设、保护、管理和合理利用等活动，适用本条例。
> 本条例所称黄河故道生态林，是指位于本市行政区域内黄河故道沿线，以发挥生态防护、防风固沙、水源涵养、生物多样性保护等功能为主的森林、林木和林地，主要包括国有商丘市民权林场、国有商丘梁园林场和国有虞城林场等国有林场及其他生态林。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 第一款条例适用范围 · 查看 Lean 形式化](商丘市黄河故道生态林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款条例适用范围。本市行政区域内黄河故道生态林的规划、建设、保护、管理和合理利用等活动适用条例 -/
def forestRegulationScope (coveredForestActivity inCity : Bool) : Bool :=
  coveredForestActivity && inCity
theorem forestRegulationScopeRequiresSecond (coveredForestActivity inCity : Bool)
    (h : forestRegulationScope coveredForestActivity inCity = true) : inCity = true :=
  (Bool.and_eq_true_iff.mp h).2
example : forestRegulationScope true true = true := by decide
example : forestRegulationScope true false = false := by decide
```

</details>

> 第七条　黄河故道生态林建设坚持适地适树，以高大乔木、乡土树种为主，提高混交林占比，提升森林质量。

[第 7 条 · 生态林建设中的适地适树和混交林比例 · 查看 Lean 形式化](商丘市黄河故道生态林保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态林建设中的适地适树和混交林比例。生态林建设坚持适地适树并提高混交林占比 -/
def forestConstructionPrinciples (siteTreeMatch mixedForestShareImproved : Bool) : Bool :=
  siteTreeMatch && mixedForestShareImproved
theorem forestConstructionPrinciplesRequiresSecond (siteTreeMatch mixedForestShareImproved : Bool)
    (h : forestConstructionPrinciples siteTreeMatch mixedForestShareImproved = true) : mixedForestShareImproved = true :=
  (Bool.and_eq_true_iff.mp h).2
example : forestConstructionPrinciples true true = true := by decide
example : forestConstructionPrinciples true false = false := by decide
```

</details>

> 第八条　市、县、区人民政府应当加强黄河故道生态林动植物资源的保护，营造有利于植物正常生长和野生动物生息繁衍的生态环境。
> 引进外来物种以及研发利用生物技术，应当依法进行风险评估，并采取严格的隔离、监控等安全管控措施，防止外来生物入侵。

[第 8 条 · 第一款政府保护职责 · 查看 Lean 形式化](商丘市黄河故道生态林保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政府保护职责。市县区政府应加强动植物资源保护并营造有利于植物生长和野生动物生息繁衍的生态环境 -/
def governmentForestProtection (resourceProtection supportiveHabitat : Bool) : Bool :=
  resourceProtection && supportiveHabitat
theorem governmentForestProtectionRequiresSecond (resourceProtection supportiveHabitat : Bool)
    (h : governmentForestProtection resourceProtection supportiveHabitat = true) : supportiveHabitat = true :=
  (Bool.and_eq_true_iff.mp h).2
example : governmentForestProtection true true = true := by decide
example : governmentForestProtection true false = false := by decide
```

</details>

> 第十二条　市、县、区人民政府林业主管部门应当对因自然灾害、林业有害生物、土壤退化和工程建设等导致森林生态系统退化、生态功能受损的区域及宜林荒地荒滩，及时编制修复方案并组织实施。

[第 12 条 · 林业主管部门修复程序 · 查看 Lean 形式化](商丘市黄河故道生态林保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林业主管部门修复程序。及时编制修复方案并组织实施 -/
def forestRestorationProcedure (planPreparedPromptly implementationOrganized : Bool) : Bool :=
  planPreparedPromptly && implementationOrganized
theorem forestRestorationProcedureRequiresSecond (planPreparedPromptly implementationOrganized : Bool)
    (h : forestRestorationProcedure planPreparedPromptly implementationOrganized = true) : implementationOrganized = true :=
  (Bool.and_eq_true_iff.mp h).2
example : forestRestorationProcedure true true = true := by decide
example : forestRestorationProcedure true false = false := by decide
```

</details>

> 第十三条　国有林场应当在经营管理的黄河故道生态林保护范围内履行以下职责：
> （一）设置界桩或者其他界线标识；
> （二）负责巡查管护、防灭火和林业有害生物防治等工作；
> （三）编制并组织实施黄河故道生态林经营方案，优化林分结构，提升森林质量和生态功能；
> （四）制止破坏黄河故道生态林的违法行为，及时向有关部门报告；
> （五）应用先进适用技术，强化乡土树种种质资源普查、收集、保护及繁育；
> （六）配合相关部门做好资源调查、监测和档案管理等工作；
> （七）法律、法规规定的其他职责。

[第 13 条 · 第四项国有林场职责 · 查看 Lean 形式化](商丘市黄河故道生态林保护条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项国有林场职责。制止破坏生态林的违法行为并及时向有关部门报告 -/
def forestViolationResponse (violationStopped reportedPromptly : Bool) : Bool :=
  violationStopped && reportedPromptly
theorem forestViolationResponseRequiresSecond (violationStopped reportedPromptly : Bool)
    (h : forestViolationResponse violationStopped reportedPromptly = true) : reportedPromptly = true :=
  (Bool.and_eq_true_iff.mp h).2
example : forestViolationResponse true true = true := by decide
example : forestViolationResponse true false = false := by decide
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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [商丘古城保护条例](原文/商丘古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14403.lean#L11) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [5](商丘古城保护条例.lean#L55) · [第 6 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 11 条 · 数量上限](条文补录101.lean#L13) · [第 12 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L16) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L20) · [第 20 条 · 义务](行为规范001.lean#L24) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L28) · [第 23 条 · 分句条件禁止](条文补录601.lean#L27) · [24](商丘古城保护条例.lean#L85) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L12) · [28](商丘古城保护条例.lean#L11) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L32) · [31](商丘古城保护条例.lean#L107) · [32](商丘古城保护条例.lean#L29) · [第 33 条 · 禁止行为](条文补录001.lean#L14) · [第 34 条 · 禁止行为](条文补录001.lean#L32) · [第 35 条 · 禁止行为](条文补录001.lean#L50) · [第 36 条 · 两处明示条件及对应事项核对](条文补录14401.lean#L12) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 38 条 · 罚款区间](条文补录001.lean#L69) · [第 39 条 · 罚款区间](条文补录001.lean#L84) · [第 40 条 · 罚款区间](数值规则.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L101) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 43 条 · 罚款区间](条文补录001.lean#L115) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 45 条 · 何时开始施行](条文补录14402.lean#L14) |
| [商丘市中小学校幼儿园规划建设条例](原文/商丘市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 4 条 · 协助职责核对](条文补录2801.lean#L13) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 会同办理](条文补录1201.lean#L13) · [第 8 条 · 组织活动](条文补录1701.lean#L12) · [第 9 条 · 规定要求核对](条文补录1401.lean#L26) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 11 条 · 数量上限](条文补录101.lean#L24) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 13 条 · 分项义务](条文补录301.lean#L32) · [第 14 条 · 日数余量](条文补录001.lean#L131) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 18 条 · 会同分工核对](条文补录4401.lean#L12) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 20 条 · 并列义务](条文补录401.lean#L28) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 23 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 24 条 · 禁止](行为规范001.lean#L39) · [第 25 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 26 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L43) · [第 32 条 · 义务](行为规范001.lean#L47) · [第 33 条 · 义务](行为规范001.lean#L51) · [第 34 条 · 办理管理主体](条文补录2201.lean#L25) · [第 35 条 · 法律法规转致](条文补录1001.lean#L26) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 37 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 38 条 · 限期指令核对](条文补录2601.lean#L12) · [第 39 条 · 罚款区间](数值规则.lean#L24) · [第 40 条 · 条件许可行为](条文补录901.lean#L12) · [41](商丘市中小学校幼儿园规划建设条例.lean#L11) · [第 42 条 · 何时开始施行](条文补录001.lean#L146) |
| [商丘市中心城区河道保护管理条例](原文/商丘市中心城区河道保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [5](商丘市中心城区河道保护管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L58) · [第 7 条 · 规划方案核对](条文补录1401.lean#L39) · [第 8 条 · 规定要求核对](条文补录1401.lean#L52) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 数量上限](条文补录101.lean#L42) · [第 12 条 · 条件义务](条文补录401.lean#L67) · [第 13 条 · 加强工作](条文补录1701.lean#L25) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 并列四项任务](条文补录1101.lean#L13) · [第 16 条 · 会同办理](条文补录1201.lean#L26) · [第 17 条 · 禁止行为](条文补录001.lean#L159) · [第 18 条 · 罚款区间](数值规则.lean#L37) · [第 19 条 · 责令事项核对](条文补录2601.lean#L26) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 21 条 · 法律法规转致](条文补录1001.lean#L52) · [第 22 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 23 条 · 何时开始施行](条文补录001.lean#L180) |
| [商丘市农田机井沟渠管护条例](原文/商丘市农田机井沟渠管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L87) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 公示公开要求](条文补录2401.lean#L11) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [7](商丘市农田机井沟渠管护条例.lean#L11) · [第 8 条 · 直接负责事项](条文补录801.lean#L86) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L12) · [10](商丘市农田机井沟渠管护条例.lean#L32) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [第 12 条 · 指定主体实际经办的核对](条文补录14405.lean#L10) · [13](商丘市农田机井沟渠管护条例.lean#L49) · [第 14 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 17 条 · 任一情形](条文补录001.lean#L219) · [第 18 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 19 条 · 禁止](行为规范001.lean#L65) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 21 条 · 责任转致核对](条文补录3301.lean#L12) · [第 22 条 · 何时开始施行](条文补录001.lean#L236) |
| [商丘市城市供水条例](原文/商丘市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14404.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 并列时效核对](条文补录2301.lean#L26) · [第 7 条 · 会同办理](条文补录1201.lean#L65) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [11](商丘市城市供水条例.lean#L11) · [12](商丘市城市供水条例.lean#L79) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 办理管理主体](条文补录2201.lean#L51) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L72) · [第 19 条 · 禁止行为](条文补录001.lean#L249) · [第 20 条 · 义务](行为规范001.lean#L76) · [第 21 条 · 分句条件义务](条文补录601.lean#L131) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 23 条 · 并列义务](条文补录401.lean#L106) · [第 24 条 · 义务](行为规范001.lean#L80) · [25](商丘市城市供水条例.lean#L28) · [26](商丘市城市供水条例.lean#L100) · [第 27 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 28 条 · 并列行为核对](条文补录2301.lean#L40) · [第 29 条 · 条件许可行为](条文补录901.lean#L25) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14401.lean#L30) · [第 32 条 · 并列公开核对](条文补录2301.lean#L54) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 34 条 · 条件义务](条文补录401.lean#L119) · [第 35 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [37](商丘市城市供水条例.lean#L46) · [第 38 条 · 立即办理](条文补录1201.lean#L78) · [第 39 条 · 义务](行为规范001.lean#L84) · [第 40 条 · 分句条件义务](条文补录601.lean#L157) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 42 条 · 任一情形](条文补录001.lean#L273) · [第 43 条 · 罚款区间](条文补录001.lean#L290) · [第 44 条 · 罚款区间](数值规则.lean#L50) · [第 45 条 · 任一情形](条文补录001.lean#L306) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 47 条 · 何时开始施行](条文补录14402.lean#L28) |
| [商丘市城市市容和环境卫生管理条例](原文/商丘市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](商丘市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 办理管理主体](条文补录2201.lean#L64) · [9](商丘市城市市容和环境卫生管理条例.lean#L24) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L91) · [第 12 条 · 周期办理](条文补录1201.lean#L91) · [第 13 条 · 禁止](行为规范001.lean#L95) · [第 14 条 · 分项义务](条文补录301.lean#L104) · [第 15 条 · 禁止](行为规范001.lean#L99) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 17 条 · 分句条件义务](条文补录601.lean#L170) · [第 18 条 · 普遍禁止](条文补录701.lean#L40) · [第 19 条 · 加强工作](条文补录1701.lean#L77) · [第 20 条 · 规定要求核对](条文补录1401.lean#L104) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 23 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 24 条 · 周期办理](条文补录1201.lean#L104) · [第 25 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 26 条 · 必经手续要求](条文补录3501.lean#L13) · [第 27 条 · 任一情形](条文补录001.lean#L324) · [第 28 条 · 条件义务](条文补录401.lean#L132) · [第 29 条 · 阶段义务](条文补录501.lean#L54) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 31 条 · 两项禁止](条文补录601.lean#L183) · [第 32 条 · 免费办理](条文补录1201.lean#L117) · [33](商丘市城市市容和环境卫生管理条例.lean#L41) · [第 34 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 35 条 · 普遍义务](条文补录701.lean#L66) · [第 36 条 · 分项义务](条文补录301.lean#L124) · [第 37 条 · 分项义务](条文补录301.lean#L144) · [第 38 条 · 禁止行为](条文补录001.lean#L343) · [第 39 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 40 条 · 义务](行为规范001.lean#L103) · [第 41 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 42 条 · 罚款区间](条文补录001.lean#L366) · [第 43 条 · 罚款区间](条文补录001.lean#L386) · [第 44 条 · 罚款区间](条文补录001.lean#L405) · [第 45 条 · 罚款区间](条文补录001.lean#L418) · [第 46 条 · 罚款区间](条文补录001.lean#L431) · [第 47 条 · 罚款区间](条文补录001.lean#L444) · [第 48 条 · 罚款区间](数值规则.lean#L68) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 50 条 · 何时开始施行](条文补录14201.lean#L14) |
| [商丘市城市扬尘污染防治条例](原文/商丘市城市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L110) · [第 7 条 · 义务](行为规范001.lean#L114) · [第 8 条 · 义务](行为规范001.lean#L118) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 10 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 11 条 · 分项义务](条文补录301.lean#L165) · [第 12 条 · 分句条件义务](条文补录601.lean#L196) · [第 13 条 · 分项义务](条文补录301.lean#L183) · [第 14 条 · 分项义务](条文补录301.lean#L201) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 17 条 · 分句条件义务](条文补录601.lean#L209) · [第 18 条 · 罚款区间](条文补录001.lean#L457) · [第 19 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 20 条 · 罚款区间](条文补录001.lean#L470) · [第 21 条 · 罚款区间](条文补录001.lean#L483) · [第 22 条 · 罚款区间](数值规则.lean#L81) · [第 23 条 · 罚款区间](条文补录001.lean#L496) · [第 24 条 · 罚款区间](条文补录001.lean#L509) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 26 条 · 责任转致核对](条文补录3301.lean#L26) · [27](商丘市城市扬尘污染防治条例.lean#L11) · [第 28 条 · 何时开始施行](条文补录14201.lean#L28) |
| [商丘市居民住宅区消防安全管理条例](原文/商丘市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L220) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L90) · [5](商丘市居民住宅区消防安全管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L125) · [第 7 条 · 分项义务](条文补录301.lean#L238) · [第 8 条 · 分项义务](条文补录301.lean#L257) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 10 条 · 分项义务](条文补录301.lean#L278) · [11](商丘市居民住宅区消防安全管理条例.lean#L31) · [第 12 条 · 义务](行为规范001.lean#L129) · [第 13 条 · 分句条件义务](条文补录601.lean#L222) · [14](商丘市居民住宅区消防安全管理条例.lean#L51) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 制定文件](条文补录1601.lean#L103) · [第 17 条 · 并列两项任务](条文补录1101.lean#L26) · [第 18 条 · 分句条件义务](条文补录601.lean#L235) · [第 19 条 · 阶段义务](条文补录501.lean#L67) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 21 条 · 鼓励事项](条文补录1501.lean#L26) · [第 22 条 · 规定要求核对](条文补录1401.lean#L117) · [第 23 条 · 条件义务](条文补录401.lean#L145) · [第 24 条 · 数量下限](条文补录101.lean#L94) · [第 25 条 · 条件禁止](条文补录401.lean#L158) · [26](商丘市居民住宅区消防安全管理条例.lean#L69) · [第 27 条 · 法律法规转致](条文补录1001.lean#L130) · [第 28 条 · 罚款区间](数值规则.lean#L94) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 30 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 31 条 · 何时开始施行](条文补录001.lean#L522) |
| [商丘市文明行为促进条例](原文/商丘市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [4](商丘市文明行为促进条例.lean#L11) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 6 条 · 村居委员会职责](条文补录701.lean#L79) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [8](商丘市文明行为促进条例.lean#L26) · [第 9 条 · 分项义务](条文补录301.lean#L364) · [第 10 条 · 规定要求核对](条文补录1401.lean#L130) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 12 条 · 规定要求核对](条文补录1401.lean#L143) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 15 条 · 分项义务](条文补录301.lean#L394) · [第 16 条 · 分项义务](条文补录301.lean#L416) · [第 17 条 · 分项义务](条文补录301.lean#L440) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L151) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 23 条 · 义务](行为规范001.lean#L155) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 28 条 · 清单职责适用](条文补录2001.lean#L55) · [第 29 条 · 义务](行为规范001.lean#L159) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 32 条 · 并列义务](条文补录401.lean#L171) · [第 33 条 · 责任转致核对](条文补录3301.lean#L54) · [第 34 条 · 罚款区间](数值规则.lean#L124) · [第 35 条 · 罚款区间](条文补录001.lean#L599) · [第 36 条 · 任一情形](条文补录001.lean#L615) · [37](商丘市文明行为促进条例.lean#L43) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 39 条 · 何时开始施行](条文补录14201.lean#L56) |
| [商丘市气象灾害防御条例](原文/商丘市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102) | 28 | [1](商丘市气象灾害防御条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L462) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [4](商丘市气象灾害防御条例.lean#L24) · [第 5 条 · 并列五项任务](条文补录1101.lean#L52) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 并列两项任务](条文补录1101.lean#L65) · [第 10 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [第 13 条 · 加强工作](条文补录1701.lean#L103) · [第 14 条 · 条件义务](条文补录401.lean#L210) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 并列三项任务](条文补录1101.lean#L78) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 18 条 · 层级履行核对](条文补录4701.lean#L88) · [19](商丘市气象灾害防御条例.lean#L39) · [20](商丘市气象灾害防御条例.lean#L64) · [第 21 条 · 义务](行为规范001.lean#L166) · [第 22 条 · 层级履行核对](条文补录4701.lean#L103) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 24 条 · 法律法规转致](条文补录1001.lean#L156) · [第 25 条 · 罚款区间](数值规则.lean#L140) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L169) · [27](商丘市气象灾害防御条例.lean#L90) · [第 28 条 · 何时开始施行](条文补录001.lean#L633) |
| [商丘市淮海战役红色资源保护条例](原文/商丘市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L480) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [9](商丘市淮海战役红色资源保护条例.lean#L11) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 普遍禁止](条文补录701.lean#L118) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 13 条 · 并列两项任务](条文补录1101.lean#L91) · [第 14 条 · 阶段义务](条文补录501.lean#L80) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 16 条 · 并列行为核对](条文补录2301.lean#L68) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 20 条 · 分项义务](条文补录301.lean#L496) · [第 21 条 · 并列原则核对](条文补录1401.lean#L156) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 23 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 25 条 · 鼓励事项](条文补录1501.lean#L68) · [第 26 条 · 层级履行核对](条文补录4701.lean#L118) · [第 27 条 · 鼓励事项](条文补录1501.lean#L82) · [第 28 条 · 鼓励事项](条文补录1501.lean#L96) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 30 条 · 鼓励事项](条文补录1501.lean#L110) · [第 31 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 32 条 · 推动职责核对](条文补录2801.lean#L91) · [第 33 条 · 并列三项任务](条文补录1101.lean#L104) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 40 条 · 并列三项任务](条文补录1101.lean#L117) · [第 41 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 42 条 · 并列两项任务](条文补录1101.lean#L130) · [第 43 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 44 条 · 法律法规转致](条文补录1001.lean#L182) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 47 条 · 何时开始施行](条文补录001.lean#L646) |
| [商丘市黄河故道湿地保护条例](原文/商丘市黄河故道湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52) | 36 | [1](商丘市黄河故道湿地保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [3](商丘市黄河故道湿地保护条例.lean#L24) · [第 4 条 · 并列原则核对](条文补录1401.lean#L169) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 加强工作](条文补录1701.lean#L116) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 8 条 · 社会公开](条文补录1201.lean#L143) · [第 9 条 · 及时办理](条文补录1201.lean#L156) · [第 10 条 · 义务](行为规范001.lean#L173) · [第 11 条 · 义务与禁止](条文补录601.lean#L261) · [第 12 条 · 会同办理](条文补录1201.lean#L169) · [第 13 条 · 义务](行为规范001.lean#L177) · [第 14 条 · 制定编制主体](条文补录2201.lean#L77) · [第 15 条 · 义务](行为规范001.lean#L181) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 规划方案核对](条文补录1401.lean#L182) · [第 18 条 · 分句条件义务](条文补录601.lean#L274) · [第 19 条 · 禁止行为](条文补录001.lean#L659) · [第 20 条 · 可选行为及其限定核对](条文补录7601.lean#L108) · [第 21 条 · 规划方案核对](条文补录1401.lean#L195) · [第 22 条 · 并列两项任务](条文补录1101.lean#L143) · [第 23 条 · 条件义务](条文补录401.lean#L223) · [第 24 条 · 数量上限](条文补录101.lean#L106) · [第 25 条 · 并列三项任务](条文补录1101.lean#L156) · [第 26 条 · 义务](行为规范001.lean#L185) · [27](商丘市黄河故道湿地保护条例.lean#L38) · [第 28 条 · 责任转致核对](条文补录3301.lean#L68) · [第 29 条 · 罚款区间](数值规则.lean#L156) · [第 30 条 · 罚款区间](条文补录001.lean#L684) · [第 31 条 · 罚款区间](条文补录001.lean#L698) · [32](商丘市黄河故道湿地保护条例.lean#L51) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 35 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 36 条 · 何时开始施行](条文补录14201.lean#L70) |
| [商丘市黄河故道生态林保护条例](原文/商丘市黄河故道生态林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](商丘市黄河故道生态林保护条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 6 条 · 义务](行为规范001.lean#L192) · [7](商丘市黄河故道生态林保护条例.lean#L26) · [8](商丘市黄河故道生态林保护条例.lean#L39) · [第 9 条 · 分句条件义务](条文补录601.lean#L287) · [第 10 条 · 禁止行为](条文补录001.lean#L711) · [第 11 条 · 并列四项任务](条文补录1101.lean#L169) · [12](商丘市黄河故道生态林保护条例.lean#L53) · [13](商丘市黄河故道生态林保护条例.lean#L66) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 规划方案核对](条文补录1401.lean#L208) · [第 17 条 · 法律法规转致](条文补录1001.lean#L208) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L221) · [19](施行日期.lean#L1) |
| [商丘市人大代表联络站工作条例](原文/商丘市人大代表联络站工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L53) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 6 条 · 制定编制主体](条文补录2201.lean#L38) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 8 条 · 条件义务](条文补录401.lean#L80) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 按项核对明列职责](条文补录9301.lean#L12) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 12 条 · 推进职责核对](条文补录2801.lean#L52) · [第 13 条 · 数量下限](条文补录101.lean#L55) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 15 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 18 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 20 条 · 及时办理](条文补录1201.lean#L39) · [第 21 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 23 条 · 逐年办理](条文补录1201.lean#L52) · [第 24 条 · 加强工作](条文补录1701.lean#L38) · [第 25 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 26 条 · 何时开始施行](条文补录001.lean#L193) |
| [商丘市优化营商环境条例](原文/商丘市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 层级履行核对](条文补录4701.lean#L28) · [第 6 条 · 并列公开核对](条文补录2301.lean#L12) · [第 7 条 · 分句条件禁止](条文补录601.lean#L53) · [第 8 条 · 两项禁止](条文补录601.lean#L66) · [第 9 条 · 分句条件义务](条文补录601.lean#L79) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 12 条 · 阶段禁止](条文补录501.lean#L15) · [第 13 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 15 条 · 层级履行核对](条文补录4701.lean#L43) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 义务与禁止](条文补录601.lean#L92) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 引导职责核对](条文补录2801.lean#L65) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 规定要求核对](条文补录1401.lean#L78) · [第 22 条 · 分句条件义务](条文补录601.lean#L105) · [第 23 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 24 条 · 数量下限](条文补录101.lean#L67) · [第 25 条 · 分句条件义务](条文补录601.lean#L118) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 层级履行核对](条文补录4701.lean#L58) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 33 条 · 法律法规转致](条文补录1001.lean#L65) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 35 条 · 倍数罚款](条文补录101.lean#L79) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 37 条 · 何时开始施行](条文补录001.lean#L206) |
| [商丘市市区饮用水水源保护条例](原文/商丘市市区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L136) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 9 条 · 义务](行为规范001.lean#L140) · [第 10 条 · 义务](行为规范001.lean#L144) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 15 条 · 公示公开要求](条文补录2401.lean#L24) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 17 条 · 分项义务](条文补录301.lean#L298) · [第 18 条 · 分项义务](条文补录301.lean#L318) · [第 19 条 · 分项义务](条文补录301.lean#L340) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 21 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 22 条 · 罚款区间](条文补录001.lean#L535) · [第 23 条 · 罚款区间](数值规则.lean#L111) · [第 24 条 · 罚款区间](条文补录001.lean#L548) · [第 25 条 · 罚款区间](条文补录001.lean#L562) · [第 26 条 · 罚款区间](条文补录001.lean#L580) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 29 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 30 条 · 何时开始施行](条文补录14201.lean#L42) |
