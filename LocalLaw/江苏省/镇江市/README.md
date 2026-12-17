# 镇江市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 23 件**　共归档 23 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 865 / 865 个可计条号，其中 843 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [镇江市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f)

索引公布日 2025-06-09，施行日 2025-06-09。

> 第二条　本市行政区域内的住宅物业管理及其监督管理活动适用本条例。
> 本条例所称住宅物业管理（以下简称物业管理），是指住宅物业、住宅小区内的非住宅物业以及与住宅楼结构相连的非住宅物业的业主，通过选聘物业服务企业或者业主自行对物业服务区域内的建筑物、构筑物以及配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。

[第 2 条 · 条例中的物业管理活动定义 · 查看 Lean 形式化](镇江市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例中的物业管理活动定义。活动须由相应物业业主以选聘物业服务企业或自行管理的方式进行，并具备法定活动和目的。 -/
inductive PropertyType where
  | residential | nonResidentialInCommunity | structurallyConnected | other
  deriving DecidableEq

def propertyManagement (kind : PropertyType) (byOwners hiredProvider selfManaged
    managesPremises maintainsSanitationAndOrder : Bool) : Prop :=
  kind ≠ .other ∧ byOwners = true ∧ (hiredProvider = true ∨ selfManaged = true) ∧
    managesPremises = true ∧ maintainsSanitationAndOrder = true

theorem propertyManagementRequiresActivity (kind : PropertyType)
    (owners hired self order : Bool) :
    ¬ propertyManagement kind owners hired self false order := by
  intro h
  cases h.2.2.2.1

example : propertyManagement .structurallyConnected true false true true true := by
  unfold propertyManagement
  decide

example : ¬ propertyManagement .residential true true false false true :=
  propertyManagementRequiresActivity _ _ _ _ _
```

</details>

> 第七十八条　业主委员会成员未按照本条例的规定履行职责，所在地的街道办镇政府可以责令其限期履行；逾期不履行的，向业主或者业主大会通报。

[第 78 条 · 业主委员会成员逾期不履职的通报 · 查看 Lean 形式化](镇江市住宅物业管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主委员会成员逾期不履职的通报。通报以存在未履职、所在地机关责令限期履行且逾期仍未履行为前提。 -/
def noticeToOwners (failedDuty orderedByLocalAuthority deadlinePassed stillFailed : Bool) : Bool :=
  failedDuty && orderedByLocalAuthority && deadlinePassed && stillFailed

theorem noNoticeBeforeDeadline (failed ordered stillFailed : Bool) :
    noticeToOwners failed ordered false stillFailed = false := by
  cases failed <;> cases ordered <;> cases stillFailed <;> decide

example : noticeToOwners true true true true = true := by decide
example : noticeToOwners true false true true = false := by decide
```

</details>

### [镇江市农村公路条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443)

索引公布日 2018-11-29，施行日 2019-03-01。

> 第二十八条　在农村公路建筑控制区内，除农村公路保护和养护需要外，禁止修建建筑物和地面构筑物。农村公路建筑控制区划定前已经合法修建的建筑物和地面构筑物，不得扩建。
> 因农村公路建设或者保障公路运行安全等原因需要拆除建筑物和地面构筑物的，应当依法给予补偿。

[第 28 条 · 控制区新建禁令 · 查看 Lean 形式化](镇江市农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 控制区新建禁令。控制区内新建建筑物或地面构筑物，因公路保护或养护需要的除外。 -/
def newConstructionProhibited (inControlZone protectionNeed maintenanceNeed : Bool) : Bool :=
  inControlZone && !(protectionNeed || maintenanceNeed)

theorem roadProtectionExemptsNewConstruction (maintenanceNeed : Bool) :
    newConstructionProhibited true true maintenanceNeed = false := by
  cases maintenanceNeed <;> decide

example : newConstructionProhibited true false false = true := by decide
example : newConstructionProhibited true false true = false := by decide
```

</details>

> 第二十九条　因损坏农村公路支付的赔偿费、补偿费，应当用于受损公路的修复、养护。

[第 29 条 · 农村公路损害赔偿费与补偿费的用途 · 查看 Lean 形式化](镇江市农村公路条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路损害赔偿费与补偿费的用途。因损坏农村公路支付的赔偿费和补偿费，应当用于受损公路修复或养护。 -/
inductive PaymentUse where
  | repair
  | maintenance
  | other

def paymentUseComplies (onDamagedRoad : Bool) (use : PaymentUse) : Bool :=
  match use with
  | .repair | .maintenance => onDamagedRoad
  | .other => false

theorem repairUseRequiresDamagedRoad (onDamagedRoad : Bool)
    (h : paymentUseComplies onDamagedRoad .repair = true) : onDamagedRoad = true := by
  exact h

example : paymentUseComplies true .maintenance = true := by decide
example : paymentUseComplies false .repair = false := by decide
```

</details>

### [镇江市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854)

索引公布日 2023-08-08，施行日 2023-11-01。

> 第十七条　农贸市场开办者应当履行下列公共安全管理责任：
> （一）建立并落实消防安全管理制度，按照标准配置消防设施、器材，设置消防安全标志，定期组织消防安全检查，确保疏散通道、安全出口、消防车通道畅通以及消防设施正常运行；
> （二）建立并落实农贸市场建筑用房、电梯、水电气等设施设备的安全管理制度，定期检查，发现安全隐患及时处理；
> （三）定期进行生产安全事故隐患排查治理，如实记录事故隐患排查治理情况，并在农贸市场内公布；
> （四）按照规定安装符合标准的视频安防监控设备，定期检验维修，保持设备正常运行；
> （五）配备专（兼）职安保人员，维护市场治安秩序；
> （六）法律、法规规定的其他公共安全管理责任。

[第 17 条 · 开办者消防、一般设施管理、隐患公布及其他法定责任 · 查看 Lean 形式化](镇江市农贸市场管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开办者消防、一般设施管理、隐患公布及其他法定责任。开办者须建立并落实消防管理制度，按标准配置设备、设置标志，定期检查并保持疏散通道、安全出口、消防车通道畅通以及消防设施正常运行。开办者须建立并落实设施设备安全管理制度，定期检查并及时处理发现的隐患，同时定期排查治理生产安全事故隐患，如实记录并在市场内公布。有其他法定公共安全管理责任的，还须履行该责任。 -/
def marketFireSafetyDutiesMet
    (managementSystemEstablished systemImplemented standardFireEquipment fireSafetySigns
      periodicChecks egressClear exitsClear fireAccessClear facilitiesOperational : Bool) :
    Bool :=
  managementSystemEstablished && systemImplemented && standardFireEquipment &&
    fireSafetySigns && periodicChecks && egressClear && exitsClear && fireAccessClear &&
    facilitiesOperational

example : marketFireSafetyDutiesMet true true true true true true true true true = true := by decide
example : marketFireSafetyDutiesMet true true true true true true false true true = false := by decide

def marketMaintenanceDutiesMet
    (managementSystemEstablished systemImplemented periodicFacilityChecks
      identifiedHazards timelyHandling periodicHazardManagement truthfulRecords
      postedInMarket : Bool) : Bool :=
  managementSystemEstablished && systemImplemented && periodicFacilityChecks &&
    (!identifiedHazards || timelyHandling) && periodicHazardManagement &&
    truthfulRecords && postedInMarket

theorem marketDisclosureRequired :
    marketMaintenanceDutiesMet true true true true true true true false = false := by decide

example : marketMaintenanceDutiesMet true true true false false true true true = true := by decide
example : marketMaintenanceDutiesMet true true true true false true true true = false := by decide

def additionalPublicSafetyDutiesMet
    (hasOtherStatutoryDuties performsOtherStatutoryDuties : Bool) : Bool :=
  !hasOtherStatutoryDuties || performsOtherStatutoryDuties

example : additionalPublicSafetyDutiesMet true true = true := by decide
example : additionalPublicSafetyDutiesMet true false = false := by decide
```

</details>

> 第二十四条　农贸市场开办者应当按照农贸市场建设规范，在市场内设置农民自产自销交易区，用于农民销售自产的食用农产品并免收场地使用费。
> 入场销售自产食用农产品的农民，可以不与农贸市场开办者订立合同，但应当服从管理，保证农产品质量安全，遵守市场经营秩序。
> 农贸市场开办者应当对入场销售自产食用农产品的农民的身份信息、产品信息、产地信息进行登记，加强对自产自销交易区摊位使用的日常管理，防止摊位被非法占用。

[第 24 条 · 自产自销农民的入场要求 · 查看 Lean 形式化](镇江市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自产自销农民的入场要求。对入场销售自产食用农产品的农民不要求订立合同，但保留管理、质量安全和经营秩序要求 -/
def selfProducedSaleRequirementsMet (obeysManagement ensuresQualitySafety obeysOrder : Bool) : Bool :=
  obeysManagement && ensuresQualitySafety && obeysOrder

theorem selfProducedSaleRequiresMarketDuties (management safety order : Bool)
    (h : selfProducedSaleRequirementsMet management safety order = true) :
    management = true ∧ safety = true ∧ order = true := by
  simpa [selfProducedSaleRequirementsMet, Bool.and_eq_true, and_assoc] using h

example : selfProducedSaleRequirementsMet true true true = true := by decide
example : selfProducedSaleRequirementsMet true false true = false := by decide
```

</details>

> 第二十六条　发生重大传染病、动物疫病等突发公共卫生事件时，农贸市场开办者应当依照有关法律、法规和应急预案要求立即报告，并依法采取限制人员流动、关闭市场等控制措施，场内经营者应当及时封存被污染的食用农产品和相关设备设施。

[第 26 条 · 开办者的立即报告义务 · 查看 Lean 形式化](镇江市农贸市场管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开办者的立即报告义务。发生本条所指突发公共卫生事件时，开办者须按照有关法律、法规和应急预案要求立即报告。 -/
inductive MarketReportStatus where
  | absent | late | immediate
  deriving DecidableEq

def marketReportingDutyMet
    (qualifyingEmergency : Bool) (status : MarketReportStatus)
    (reportFollowsApplicableRequirements : Bool) : Bool :=
  !qualifyingEmergency ||
    (decide (status = .immediate) && reportFollowsApplicableRequirements)

theorem lateReportDoesNotDischargeDuty (followsRequirements : Bool) :
    marketReportingDutyMet true .late followsRequirements = false := by
  cases followsRequirements <;> decide

example : marketReportingDutyMet true .immediate true = true := by decide
example : marketReportingDutyMet true .immediate false = false := by decide
```

</details>

> 第二十七条　场内经营者、消费者以及其他人员进入农贸市场，应当遵守农贸市场管理规定，在指定的区域内停放车辆。
> 进入农贸市场装卸货物的车辆，应当按照农贸市场有关规定在指定的时间和区域进行装卸。除装卸货物外的其他车辆不得驶入农贸市场经营区域。

[第 27 条 · 进入农贸市场经营区域的装卸车辆 · 查看 Lean 形式化](镇江市农贸市场管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进入农贸市场经营区域的装卸车辆。装卸货物须在指定的时间和区域进行，其他车辆不得驶入经营区域 -/
def marketLoadingRequirementsMet (loading designatedTime designatedArea : Bool) : Bool :=
  loading && designatedTime && designatedArea

theorem loadingRequiresDesignatedTimeAndArea (loading time area : Bool)
    (h : marketLoadingRequirementsMet loading time area = true) :
    loading = true ∧ time = true ∧ area = true := by
  simpa [marketLoadingRequirementsMet, Bool.and_eq_true, and_assoc] using h

example : marketLoadingRequirementsMet true true true = true := by decide
example : marketLoadingRequirementsMet false true true = false := by decide
example : marketLoadingRequirementsMet true true false = false := by decide
```

</details>

### [镇江市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8)

索引公布日 2024-04-07，施行日 2024-04-15。

> 第四十五条　拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经常务委员会全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议或者常务委员会工作机构进一步审查。

[第 45 条 · 暂不付表决 · 查看 Lean 形式化](镇江市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂不付表决。拟审议通过的法规案经审议后仍有重大问题需进一步论证、协商，并经主任会议提出和全体会议同意，可以暂不付表决。 -/
def mayDeferVote (scheduledForPassage reviewed majorIssue chairProposal plenaryConsent : Bool) : Bool :=
  scheduledForPassage && reviewed && majorIssue && chairProposal && plenaryConsent

theorem cannotDeferWithoutPlenaryConsent (scheduled reviewed majorIssue chairProposal : Bool) :
    mayDeferVote scheduled reviewed majorIssue chairProposal false = false := by
  simp [mayDeferVote]

example : mayDeferVote true true true true true = true := by decide
example : mayDeferVote true true true false true = false := by decide
```

</details>

> 第五十五条　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，必要时应当同时提出修改或者废止其他地方性法规相关规定的议案。
> 法制委员会、有关专门委员会、常务委员会工作机构审议或者审查地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的，应当提出处理意见。

[第 55 条 · 提案人处理法规草案与其他地方性法规不一致 · 查看 Lean 形式化](镇江市制定地方性法规条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提案人处理法规草案与其他地方性法规不一致。出现不一致时，提案人应当说明并提出处理意见，必要时还应当同时提出修改或者废止议案。 -/
def inconsistencyResponseMet
    (inconsistent proposalNecessary explained opinionSubmitted proposalSubmitted : Bool) : Bool :=
  !inconsistent || (explained && opinionSubmitted && (!proposalNecessary || proposalSubmitted))

theorem necessaryAmendmentAddsProposal (explained opinionSubmitted proposalSubmitted : Bool) :
    inconsistencyResponseMet true true explained opinionSubmitted proposalSubmitted =
      (explained && opinionSubmitted && proposalSubmitted) := by
  simp [inconsistencyResponseMet]

example : inconsistencyResponseMet true false true true false = true := by decide
example : inconsistencyResponseMet true true true true false = false := by decide
```

</details>

### [镇江市南朝陵墓石刻保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f)

索引公布日 2025-12-09，施行日 2026-03-01。

> 第六条　市人民政府应当与南京市人民政府加强南朝陵墓石刻的协同保护，在考古发掘、学术研究、展示利用、资源整合以及跨区域执法协作等方面开展合作，强化保护规划、保护技术标准以及制度规范的衔接，推动南朝陵墓石刻历史文化内涵挖掘阐释、文旅融合创新发展、世界文化遗产联合申报等工作，提升南朝陵墓石刻的国际国内知名度和影响力。

[第 6 条 · 镇江与南京协同保护 · 查看 Lean 形式化](镇江市南朝陵墓石刻保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 镇江与南京协同保护。抽取两市开展协同保护时应衔接的三类标准和规范。 -/
def coordinatedStandards (plans technology norms : Bool) : Bool :=
  plans && technology && norms

theorem coordination_requires_plans (technology norms : Bool) :
    coordinatedStandards false technology norms = false := by
  rfl

example : coordinatedStandards true true true = true := by decide
example : coordinatedStandards true true false = false := by decide
```

</details>

> 第八条　本市南朝时期的陵墓石刻区域应当依法划定为地下文物埋藏区。经考古发现的南朝陵墓石刻相关不可移动文物，应当依法及时核定公布为文物保护单位或者登记公布为未定级不可移动文物。

[第 8 条 · 考古发现后公布 · 查看 Lean 形式化](镇江市南朝陵墓石刻保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 考古发现后公布。经考古发现的相关不可移动文物，抽取核定公布与登记公布两条途径。 -/
def publicationSatisfied
    (archaeologicalRelic announcedProtected announcedUnclassified : Bool) : Bool :=
  archaeologicalRelic && (announcedProtected || announcedUnclassified)

theorem publication_routes (protectedSite unclassifiedSite : Bool) :
    publicationSatisfied true protectedSite unclassifiedSite = true ↔
      protectedSite = true ∨ unclassifiedSite = true := by
  cases protectedSite <;> cases unclassifiedSite <;> decide

example : publicationSatisfied true false true = true := by decide
example : publicationSatisfied true false false = false := by decide
```

</details>

### [镇江市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f)

索引公布日 2019-12-11，施行日 2020-03-01。

> 第十八条　在保护范围内禁止以下行为：
> （一）开山、采石（矿）、取土、爆破等破坏传统格局和历史风貌的活动；
> （二）修建生产、经营、储存、使用爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
> （三）占用保护规划确定保留的道路、河湖水系、园林绿地；
> （四）损毁、破坏、刻划、涂污保护对象；
> （五）破坏保护对象的其他活动。

[第 18 条 · 全文 · 查看 Lean 形式化](镇江市历史文化名城保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。在保护范围内，破坏传统格局、修建所列危险物品设施、占用规划保留地物或者破坏保护对象受到禁止。 -/
def heritageConductProhibited18 (inProtectedArea harmsHistoricalLayout hazardousFacilityConstruction occupiesReservedSite damagesProtectedObject : Bool) : Bool := inProtectedArea && (harmsHistoricalLayout || hazardousFacilityConstruction || occupiesReservedSite || damagesProtectedObject)
theorem heritageConductProhibited18Positive : heritageConductProhibited18 true false false true false = true := rfl
example : heritageConductProhibited18 true false false true false = true := rfl
example : heritageConductProhibited18 false false false true false = false := rfl
```

</details>

> 第十九条　历史文化街区、历史文化名镇、历史文化名村核心保护范围内，除必要的基础设施和公共服务设施建设外，不得从事新建、改建、扩建活动。

[第 19 条 · 核心保护范围的新建、改建和扩建 · 查看 Lean 形式化](镇江市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护范围的新建、改建和扩建。核心保护范围内的三类建设原则上禁止，必要基础设施和公共服务设施建设除外 -/
def constructionProhibited (core construction necessaryInfrastructure publicService : Bool) : Bool :=
  core && construction && !(necessaryInfrastructure || publicService)

theorem prohibited_without_exception :
    constructionProhibited true true false false = true := rfl

example : constructionProhibited true true true false = false := rfl
example : constructionProhibited true true false true = false := rfl
example : constructionProhibited false true false false = false := rfl
```

</details>

> 第二十八条　在保护范围内，违法建（构）筑物及其他设施应当依法予以拆除，不符合保护规划要求的建（构）筑物及其他设施，应当逐步改造或者搬迁。
> 在保护范围内，拆除文物保护单位、不可移动文物、历史建筑以外的建（构）筑物及其他设施的，应当向城乡规划主管部门提出申请。城乡规划主管部门接到申请后，应当会同同级文物主管部门进行审查，作出是否同意拆除的决定。

[第 28 条 · 保护范围内拆除普通建构筑物及其他设施的申请 · 查看 Lean 形式化](镇江市历史文化名城保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内拆除普通建构筑物及其他设施的申请。拆除对象既非文物保护单位、亦非不可移动文物或历史建筑时，应向城乡规划主管部门提出申请 -/
def removalApplicationRequired (protectedArea removing culturalRelicUnit immovableRelic historicalBuilding : Bool) : Bool :=
  protectedArea && removing && !(culturalRelicUnit || immovableRelic || historicalBuilding)

theorem historical_building_outside_application_rule (unit relic : Bool) :
    removalApplicationRequired true true unit relic true = false := by
  simp [removalApplicationRequired]

example : removalApplicationRequired true true false false false = true := rfl
example : removalApplicationRequired true true false true false = false := rfl
example : removalApplicationRequired false true false false false = false := rfl
```

</details>

### [镇江市城乡网格化社会治理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182)

索引公布日 2025-10-14，施行日 2026-01-01。

> 第五条　市、县级市（区）、镇（街道）负责网格化社会治理工作的机构（以下简称网格化治理机构）承担本辖区内城乡网格化社会治理工作的指挥调度、联动处置、跟踪反馈、检查评价等工作。
> 公安、民政、司法行政、财政、教育、人力资源和社会保障、生态环境、住房和城乡建设、城市管理、农业农村、卫生健康、应急管理、数据、市场监管、信访、国家安全等部门按照各自职责做好城乡网格化社会治理工作。

[第 5 条 · 网格化治理机构的辖区和职责 · 查看 Lean 形式化](镇江市城乡网格化社会治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化治理机构的辖区和职责。三层级网格化治理机构承担本辖区内列举的指挥调度、联动处置、跟踪反馈和检查评价工作 -/
inductive GovernanceLevel where
  | city | countyCityOrDistrict | townOrSubdistrict

inductive GridDuty where
  | dispatch | coordinatedHandling | feedback | appraisal

def assignedGridDuty (_ : GovernanceLevel) (_ : GridDuty)
    (withinJurisdiction : Bool) : Bool :=
  withinJurisdiction

theorem article5_outsideJurisdiction (level : GovernanceLevel) (duty : GridDuty) :
    assignedGridDuty level duty false = false := rfl

example : assignedGridDuty .countyCityOrDistrict .feedback true = true := rfl
example : assignedGridDuty .townOrSubdistrict .dispatch false = false := rfl
```

</details>

> 第二十五条　本条例下列用语的含义：
> （一）城乡网格化社会治理，是指在党组织的领导下，以网格为基本单元，综合运用各类资源组织实施的国家安全维护、矛盾纠纷化解、社会治安防控、基层民主自治、民生服务保障等基层社会治理活动；
> （二）网格，是指在城乡社区以及其他特定空间区域内划分的基层社会治理单元；
> （三）网格员，是指在网格中从事服务管理工作的人员，包括网格长、专职网格员和兼职网格员。

[第 25 条 · 网格员定义 · 查看 Lean 形式化](镇江市城乡网格化社会治理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格员定义。网格长、专职网格员和兼职网格员均可纳入网格员角色，模型同时要求在网格中从事服务管理工作 -/
inductive GridPersonnelRole where
  | leader | fullTime | partTime

def isGridWorker (role : Option GridPersonnelRole) (servesAndManagesInGrid : Bool) : Bool :=
  role.isSome && servesAndManagesInGrid

theorem article25_roleAloneInsufficient (role : GridPersonnelRole) :
    isGridWorker (some role) false = false := rfl

example : isGridWorker (some .partTime) true = true := rfl
example : isGridWorker (some .leader) false = false := rfl
```

</details>

### [镇江市山体保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十二条　一级、二级山体保护名录以外的山体列入三级山体保护名录。

[第 12 条 · 三级山体保护名录的归类 · 查看 Lean 形式化](镇江市山体保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三级山体保护名录的归类。山体不在一级名录且不在二级名录时，应列入三级名录。 -/
def mustListInTierThree (isMountain inTierOne inTierTwo : Bool) : Bool :=
  isMountain && !inTierOne && !inTierTwo

theorem tierTwoExcludesResidualListing (inTierOne : Bool) :
    mustListInTierThree true inTierOne true = false := by
  cases inTierOne <;> decide

example : mustListInTierThree true false false = true := by decide
example : mustListInTierThree true true false = false := by decide
```

</details>

> 第二十一条　一、二级山体保护名录的山体保护控制线内已经存在的与山体保护规划不相符合的建（构）筑物、墓地，应当逐步搬迁；对违法的建（构）筑物、墓地，限期清理整治。

[第 21 条 · 既有设施逐步搬迁 · 查看 Lean 形式化](镇江市山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有设施逐步搬迁。一、二级控制线内既有且不符合山体保护规划的建（构）筑物、墓地适用逐步搬迁要求。 -/
def gradualRelocation (level : Nat) (inside existing coveredProperty planningConflict : Bool) : Bool :=
  (level == 1 || level == 2) && inside && existing && coveredProperty && planningConflict

theorem tierThreeDoesNotTriggerRelocation (inside existing coveredProperty planningConflict : Bool) :
    gradualRelocation 3 inside existing coveredProperty planningConflict = false := by
  simp [gradualRelocation]

example : gradualRelocation 2 true true true true = true := by decide
example : gradualRelocation 1 true false true true = false := by decide
```

</details>

> 第三十条　市、县级市（区）人民政府应当明确山体保护的计划、目标、任务和措施，定期对山体保护总体规划、山体保护规划实施情况及山体资源保护状况进行监督检查，并向同级人民代表大会或者其常务委员会报告山体保护情况，依法接受监督。

[第 30 条 · 同级报告义务 · 查看 Lean 形式化](镇江市山体保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级报告义务。市、县级市与区人民政府向同级人民代表大会或其常务委员会报告山体保护情况。 -/
def satisfiesMountainReporting (toPeerCongress toPeerStandingCommittee : Bool) : Bool :=
  toPeerCongress || toPeerStandingCommittee

theorem eitherPeerBodySatisfiesReporting (congress committee : Bool)
    (h : congress = true ∨ committee = true) :
    satisfiesMountainReporting congress committee = true := by
  rcases h with h | h
  · simp [satisfiesMountainReporting, h]
  · simp [satisfiesMountainReporting, h]

example : satisfiesMountainReporting false true = true := by decide
example : satisfiesMountainReporting false false = false := by decide
```

</details>

### [镇江市工业固体废物管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十三条　从事收集、贮存、利用、处置工业危险废物经营活动的单位，贮存工业危险废物不得超过一年；确需延长的，应当在期满前三十日内报请颁发许可证的生态环境部门批准，延长期限不得超过一年；法律、行政法规另有规定的除外。

[第 13 条 · 工业危险废物经营单位的贮存延期 · 查看 Lean 形式化](镇江市工业固体废物管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业危险废物经营单位的贮存延期。在没有法律或行政法规另行规定时，确需延期的，应在到期前一日至三十日内向发证部门报请批准，延长期限不超过一年。 -/
def storageExtensionAllowed (otherRule needed issuerApproval : Bool)
    (daysBeforeExpiry extensionYears : Nat) : Bool :=
  otherRule || (needed && issuerApproval && decide (0 < daysBeforeExpiry ∧
    daysBeforeExpiry ≤ 30 ∧ extensionYears ≤ 1))

theorem lateStorageExtensionRejected (needed issuerApproval : Bool) (days years : Nat)
    (late : 30 < days) :
    storageExtensionAllowed false needed issuerApproval days years = false := by
  have outside : ¬(days ≤ 30) := Nat.not_le_of_gt late
  simp [storageExtensionAllowed, outside]

example : storageExtensionAllowed false true true 30 1 = true := by decide
example : storageExtensionAllowed false true true 31 1 = false := by decide
example : storageExtensionAllowed false true true 12 2 = false := by decide
```

</details>

> 第十九条　市、县级市（区）人民政府应当根据国家绿色发展政策措施，加大对工业固体废物减量、利用、污染治理的财政、金融扶持和支持力度，逐步构建有利于清洁生产和循环经济发展的绿色金融体系。

[第 19 条 · 市、县级市（区）人民政府加大扶持和支持力度 · 查看 Lean 形式化](镇江市工业固体废物管理规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级市（区）人民政府加大扶持和支持力度。依国家绿色发展政策，对工业固体废物减量、利用、污染治理加大财政和金融支持。 -/
structure IndustrialWasteSupport where
  followsNationalPolicy : Bool
  reductionFiscal : Bool
  reductionFinance : Bool
  utilizationFiscal : Bool
  utilizationFinance : Bool
  pollutionFiscal : Bool
  pollutionFinance : Bool

def coversStatutorySupport (support : IndustrialWasteSupport) : Bool :=
  support.followsNationalPolicy && support.reductionFiscal && support.reductionFinance &&
    support.utilizationFiscal && support.utilizationFinance && support.pollutionFiscal &&
    support.pollutionFinance

theorem missingPollutionFinanceFailsCoverage (support : IndustrialWasteSupport)
    (missing : support.pollutionFinance = false) :
    coversStatutorySupport support = false := by
  simp [coversStatutorySupport, missing]

example : coversStatutorySupport ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : coversStatutorySupport ⟨true, true, true, true, true, true, false⟩ = false := by decide
```

</details>

### [镇江市房屋安全条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355)

索引公布日 2022-11-30，施行日 2023-03-01。

> 第五条　公安、财政、自然资源和规划、城市管理、农业农村、应急管理、市场监督管理、行政审批等部门，按照各自职责做好房屋安全管理工作。
> 教育、卫生健康、文化广电和旅游、体育、交通运输、商务、民政等部门按照各自职责，监督学校、医疗卫生机构、文体娱乐场所、景区、车站、商场、宾馆、饭店、集贸市场、养老机构、社会福利机构等公共建筑的房屋安全责任人定期进行房屋安全检查，及时消除安全隐患。

[第 5 条 · 部门房屋安全管理职责和公共建筑行业监督职责 · 查看 Lean 形式化](镇江市房屋安全条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门房屋安全管理职责和公共建筑行业监督职责。有关部门在其职责范围内开展房屋安全管理。行业主管部门按职责监督公共建筑房屋安全责任人定期检查和及时消除隐患。两个监督事项均须覆盖。 -/
def dischargesAssignedHouseSafetyManagement
    (withinDepartmentRemit performsHouseSafetyManagement : Bool) : Bool :=
  !withinDepartmentRemit || performsHouseSafetyManagement

example : dischargesAssignedHouseSafetyManagement true true = true := by decide
example : dischargesAssignedHouseSafetyManagement true false = false := by decide

def dischargesPublicBuildingOversight
    (withinDepartmentRemit publicBuilding overseesPeriodicChecks overseesTimelyRemoval : Bool) :
    Bool :=
  !(withinDepartmentRemit && publicBuilding) ||
    (overseesPeriodicChecks && overseesTimelyRemoval)

theorem inspectionAloneLeavesDutyUncovered :
    dischargesPublicBuildingOversight true true true false = false := by decide

example : dischargesPublicBuildingOversight true true true true = true := by decide
example : dischargesPublicBuildingOversight true true false true = false := by decide
```

</details>

> 第二十六条　从事房屋安全鉴定的单位应当具有独立的法人资格，配备专业技术人员和专业设备，具备相应的技术能力，符合国家、省和市相关管理规定。

[第 26 条 · 房屋安全鉴定单位资格 · 查看 Lean 形式化](镇江市房屋安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋安全鉴定单位资格。独立法人资格、专业技术人员、专业设备、相应技术能力及国家、省、市相关管理规定均为条文要求。 -/
def appraisalQualifications (independentLegalPerson technicalStaff specializedEquipment technicalCapacity national provincial municipal : Bool) : Bool :=
  independentLegalPerson && technicalStaff && specializedEquipment && technicalCapacity &&
    national && provincial && municipal

theorem missingEquipmentPrecludesCompliance :
    appraisalQualifications true true false true true true true = false := by
  decide

example : appraisalQualifications true true true true true true true = true := by decide
example : appraisalQualifications true true true true true false true = false := by decide
```

</details>

> 第三十八条　对鉴定为整幢危险的房屋，县级市（区）人民政府可以采取下列应急处置措施，任何单位和个人不得阻挠：
> （一）划定警示区域；
> （二）利用相邻的建筑物和有关设施；
> （三）组织人员撤离；
> （四）依法采取的其他措施。
> 因应急处置损坏相邻建筑物和有关设施的，由房屋所在地的县级市（区）人民政府负责组织修复或者补偿。

[第 38 条 · 第二款应急处置损害 · 查看 Lean 形式化](镇江市房屋安全条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款应急处置损害。应急处置造成相邻建筑物或者有关设施损坏时，房屋所在地县级市（区）人民政府负责组织修复或者补偿。 -/
def localGovernmentRemedy (causedByEmergencyResponse neighboringBuildingDamaged relatedFacilityDamaged : Bool) : Bool :=
  causedByEmergencyResponse && (neighboringBuildingDamaged || relatedFacilityDamaged)

theorem relatedFacilityDamageTriggersRemedy :
    localGovernmentRemedy true false true = true := by decide

example : localGovernmentRemedy true true false = true := by decide
example : localGovernmentRemedy false true true = false := by decide
```

</details>

### [镇江市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十二条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
> 前款规定的车辆应当符合规定条件，保持车牌号清晰，安装、使用符合国家标准的卫星定位、行车安全信息设备。

[第 12 条 · 运输所列物料的车辆和船舶 · 查看 Lean 形式化](镇江市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输所列物料的车辆和船舶。运输须兼具有效防遗撒措施与规定路线，车辆另有专门条件 -/
def transportComplies (roadVehicle sealed otherEffective prescribedRoute qualified plateClear compliantEquipment : Bool) : Bool :=
  (sealed || otherEffective) && prescribedRoute &&
    (!roadVehicle || (qualified && plateClear && compliantEquipment))

theorem offRouteFails (roadVehicle sealed otherEffective qualified plateClear equipment : Bool) :
    transportComplies roadVehicle sealed otherEffective false qualified plateClear equipment = false := by
  simp [transportComplies]

example : transportComplies false false true true false false false = true := by decide
example : transportComplies true true false true true false true = false := by decide
```

</details>

> 第十三条　建筑垃圾消纳场应当实施单元、分层作业，采取覆盖、固化、绿化、道路硬化或者其他有效防尘措施，配置冲洗设施并清洗车辆。

[第 13 条 · 建筑垃圾消纳场 · 查看 Lean 形式化](镇江市扬尘污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾消纳场。单元分层作业、防尘措施、冲洗设施和实际洗车须同时具备 -/
def disposalSiteComplies (unitLayerWork dustControl washFacility vehiclesWashed : Bool) : Bool :=
  unitLayerWork && dustControl && washFacility && vehiclesWashed

theorem noVehicleWashingFails (unitLayerWork dustControl washFacility : Bool) :
    disposalSiteComplies unitLayerWork dustControl washFacility false = false := by
  simp [disposalSiteComplies]

example : disposalSiteComplies true true true true = true := by decide
example : disposalSiteComplies true true true false = false := by decide
```

</details>

### [镇江市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046)

索引公布日 2025-06-09，施行日 2025-06-09。

> 第九条　单位和个人有权对不文明行为予以劝阻，对不听劝阻的可以向政府公共服务热线或者有关部门投诉、举报。
> 市、县级市（区）人民政府及其有关部门应当受理不文明行为的投诉、举报，依法及时处理，并为投诉、举报的单位和个人保密。

[第 9 条 · 不文明行为经劝阻未改后的投诉举报渠道 · 查看 Lean 形式化](镇江市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为经劝阻未改后的投诉举报渠道。以不听劝阻为本条明示的投诉举报情形，区分政府公共服务热线、有关部门与其他渠道。 -/
inductive ComplaintChannel where
  | publicHotline
  | competentDepartment
  | other
  deriving DecidableEq

def UsesArticle9ComplaintRoute (uncivil ignoredDiscouragement : Bool)
    (channel : ComplaintChannel) : Prop :=
  uncivil = true ∧ ignoredDiscouragement = true ∧
    (channel = .publicHotline ∨ channel = .competentDepartment)

theorem complaintThroughListedChannel (channel : ComplaintChannel)
    (listed : channel = .publicHotline ∨ channel = .competentDepartment) :
    UsesArticle9ComplaintRoute true true channel :=
  ⟨rfl, rfl, listed⟩

example : UsesArticle9ComplaintRoute true true .competentDepartment := by
  unfold UsesArticle9ComplaintRoute
  decide

example : ¬ UsesArticle9ComplaintRoute true false .publicHotline := by
  unfold UsesArticle9ComplaintRoute
  decide

example : ¬ UsesArticle9ComplaintRoute true true .other := by
  unfold UsesArticle9ComplaintRoute
  decide
```

</details>

> 第十八条　鼓励个人无偿献血，自愿捐献造血干细胞、器官、遗体。尊重和保护捐献人的捐献意愿、隐私和人格尊严。

[第 18 条 · 第二句 · 查看 Lean 形式化](镇江市文明行为促进条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。捐献人意愿、隐私和人格尊严须同时得到尊重和保护。 -/
def donorInterestsProtected18 (coveredDonation respectsIntent protectsPrivacy respectsDignity : Bool) : Bool := coveredDonation && respectsIntent && protectsPrivacy && respectsDignity
theorem donorInterestsProtected18Positive : donorInterestsProtected18 true true true true = true := rfl
example : donorInterestsProtected18 true true true true = true := rfl
example : donorInterestsProtected18 true true false true = false := rfl
```

</details>

> 第十九条　鼓励、支持和保护个人采取合法、适当的方式实施见义勇为。市、县级市（区）人民政府应当依照有关规定，对见义勇为人员给予表扬或者奖励。

[第 19 条 · 市、县级市（区）政府对见义勇为人员的表扬或者奖励 · 查看 Lean 形式化](镇江市文明行为促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级市（区）政府对见义勇为人员的表扬或者奖励。在见义勇为人员符合有关规定的情形下，以表扬和奖励为可选履责方式。 -/
def MeetsRecognitionDuty (eligible commended awarded : Bool) : Prop :=
  eligible = true → commended = true ∨ awarded = true

theorem awardRequiredIfNoCommendation (awarded : Bool)
    (compliance : MeetsRecognitionDuty true false awarded) : awarded = true := by
  rcases compliance rfl with impossible | award
  · cases impossible
  · exact award

example : MeetsRecognitionDuty true true false := by
  unfold MeetsRecognitionDuty
  decide

example : ¬ MeetsRecognitionDuty true false false := by
  unfold MeetsRecognitionDuty
  decide
```

</details>

### [镇江市未成年残疾人保障规定](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2)

索引公布日 2023-12-12，施行日 2024-02-01。

> 第六条　市、县级市（区）人民政府应当健全未成年残疾人康复救助制度，除基本医疗保险支付外，对六周岁以下的未成年残疾人的康复费用，按照规定给予全额补助，并逐步推广至七周岁以上十四周岁以下的未成年残疾人。

[第 6 条 · 康复救助全额补助 · 查看 Lean 形式化](镇江市未成年残疾人保障规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 康复救助全额补助。在符合规定且属于六周岁以下档时，计算基本医疗保险支付以外的全额补助。六周岁以下档的认定作为输入。 -/
def fullGrant (youngerBand meetsRules : Bool) (cost insurance : Nat) : Nat :=
  if youngerBand && meetsRules then cost - insurance else 0

theorem noGrantWhenInsuranceCovers (cost insurance : Nat) (h : cost ≤ insurance) :
    fullGrant true true cost insurance = 0 := by
  simpa [fullGrant] using Nat.sub_eq_zero_of_le h

example : fullGrant true true 100 30 = 70 := by decide
example : fullGrant true false 100 30 = 0 := by decide
```

</details>

> 第九条　鼓励、支持除实施未成年残疾人职业教育学校以外的其他各类职业教育机构开展未成年残疾人职业技能培训、职业规划和就业指导，做好未成年残疾人教育与就业的衔接工作。

[第 9 条 · 其他职业教育机构开展职业教育与就业衔接 · 查看 Lean 形式化](镇江市未成年残疾人保障规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他职业教育机构开展职业教育与就业衔接。以是否为职业教育机构及是否属于专门实施未成年残疾人职业教育的学校划定对象，活动包括职业技能培训、职业规划和就业指导。 -/
inductive CareerActivity where
  | skillsTraining | careerPlanning | employmentGuidance | other

def article9Support (vocationalInstitution specialistSchool : Bool)
    (activity : CareerActivity) : Bool :=
  vocationalInstitution && !specialistSchool && (match activity with
    | .skillsTraining | .careerPlanning | .employmentGuidance => true
    | .other => false)

theorem specialistSchoolOutsideThisProvision (institution : Bool) (activity : CareerActivity) :
    article9Support institution true activity = false := by
  simp [article9Support]

example : article9Support true false .skillsTraining = true := by decide
example : article9Support true false .other = false := by decide
```

</details>

### [镇江市档案条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7)

索引公布日 2026-08-12，施行日 2026-10-01。

> 第三条　本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等活动直接形成的，对国家和社会有保存价值的各种文字、图表、声像、实物、电子数据等不同形式的历史记录。

[第 3 条 · 档案定义中的形成方式、载体与保存价值 · 查看 Lean 形式化](镇江市档案条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案定义中的形成方式、载体与保存价值。档案须为条例所列主体从事相关活动直接形成且对国家和社会有保存价值的历史记录；载体可为电子数据或其他形式。 -/
inductive RecordMedium where
  | writing | chart | audiovisual | object | electronicData | other

def qualifiesAsArchive (_medium : RecordMedium)
    (directlyFormedByCoveredActivity historicalRecord preservationValue : Bool) : Bool :=
  directlyFormedByCoveredActivity && historicalRecord && preservationValue

theorem indirectRecordOutsideDefinition (medium : RecordMedium)
    (historicalRecord preservationValue : Bool) :
    qualifiesAsArchive medium false historicalRecord preservationValue = false := by
  rfl

example : qualifiesAsArchive .electronicData true true true = true := by decide
example : qualifiesAsArchive .writing true true false = false := by decide
```

</details>

> 第十一条　综合档案馆可以为获得功勋荣誉和国家级表彰奖励、对国家和社会做出突出贡献以及其他有重要影响的人士分类建立人物档案。

[第 11 条 · 综合档案馆分类建立人物档案所涉及的人士 · 查看 Lean 形式化](镇江市档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合档案馆分类建立人物档案所涉及的人士。将获得功勋荣誉和国家级表彰奖励、作出突出贡献、具有其他重要影响作为三类对象。 -/
def personalArchivePermitted
    (honorsAndNationalAwards outstandingContribution otherSignificantInfluence : Bool) : Bool :=
  honorsAndNationalAwards || outstandingContribution || otherSignificantInfluence

theorem influentialPersonMayBeArchived (honors contribution : Bool) :
    personalArchivePermitted honors contribution true = true := by
  cases honors <;> cases contribution <;> rfl

example : personalArchivePermitted false true false = true := rfl
example : personalArchivePermitted false false false = false := rfl
```

</details>

> 第十三条　新闻出版、广播电视等相关单位应当做好图片、音像等档案资料的收集、整理、保管和利用工作，定期移交同级综合档案馆。
> 机关、群团组织、国有企业事业单位编著的书籍、报刊、音像制品等，应当及时向同级综合档案馆送交样本。

[第 13 条 · 第二款规定的编著单位、制品样本及送交对象 · 查看 Lean 形式化](镇江市档案条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款规定的编著单位、制品样本及送交对象。机关、群团组织和国有企业事业单位编著书籍、报刊、音像制品等，应及时向同级综合档案馆送交样本。 -/
def sampleTransferSatisfied
    (coveredAuthor coveredPublication deliveredPromptly peerLevelGeneralArchive : Bool) : Bool :=
  !(coveredAuthor && coveredPublication) || (deliveredPromptly && peerLevelGeneralArchive)

theorem sampleTransferConditions (prompt peer : Bool) :
    sampleTransferSatisfied true true prompt peer = (prompt && peer) := rfl

example : sampleTransferSatisfied true true true true = true := rfl
example : sampleTransferSatisfied true true true false = false := rfl
example : sampleTransferSatisfied false true false false = true := rfl
```

</details>

> 第二十七条　本条例自2026年10月1日起施行。

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [镇江市河道管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第四条　除由流域管理机构和省水行政主管部门直接管理的流域性河道外，本市河道划分为市级河道、县级河道和镇级河道。
> 区域性骨干河道、跨县重要河道为市级河道，由市水行政主管部门实施管理，也可以根据统一规划和管理技术要求，由县级市（区）水行政主管部门实施管理。
> 县域重要河道为县级河道，其他河道为镇级河道。县级河道和镇级河道由县级市（区）人民政府明确河道管理单位。

[第 4 条 · 市级河道的识别 · 查看 Lean 形式化](镇江市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级河道的识别。以本市非流域管理机构和省水行政主管部门直接管理的流域性河道为范围，以区域性骨干或跨县重要河道识别市级河道。 -/
def municipalClassification (directBasinManagement backbone crossCountyImportant : Bool) : Bool :=
  !directBasinManagement && (backbone || crossCountyImportant)

theorem directManagementExcludesMunicipalClassification (backbone crossCountyImportant : Bool) :
    municipalClassification true backbone crossCountyImportant = false := by
  rfl

example : municipalClassification false false true = true := by decide
example : municipalClassification true true true = false := by decide
example : municipalClassification false false false = false := by decide
```

</details>

> 第六条　市、县级市（区）人民政府应当按照《江苏省水利工程管理条例》的规定划定河道管理范围。与河道具有水力联系，共同发挥水利功能的沟叉、贮水湖塘洼淀等，为河道不可分割部分，应当划定为河道管理范围。

[第 6 条 · 相连沟叉、湖塘和洼淀的纳入条件 · 查看 Lean 形式化](镇江市河道管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相连沟叉、湖塘和洼淀的纳入条件。对条文列举的沟叉、贮水湖塘洼淀等，检查水力联系和共同发挥水利功能两项条件。 -/
def includeConnectedFeature (hydraulicConnection sharedWaterFunction : Bool) : Bool :=
  hydraulicConnection && sharedWaterFunction

theorem connectedFeatureIncluded (connection shared : Bool)
    (hc : connection = true) (hs : shared = true) :
    includeConnectedFeature connection shared = true := by
  rw [hc, hs]
  rfl

example : includeConnectedFeature true true = true := by decide
example : includeConnectedFeature true false = false := by decide
example : includeConnectedFeature false true = false := by decide
```

</details>

> 第二十二条　禁止在河道管理范围内养殖、投放、丢弃外来物种或者其他非本地物种种质资源。
> 违反前款规定，由农业农村主管部门依照《中华人民共和国生物安全法》、《中华人民共和国长江保护法》等有关规定处理。

[第 22 条 · 范围与行政处理主体 · 查看 Lean 形式化](镇江市河道管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 范围与行政处理主体。在河道管理范围内的法定外来物种违法事项由农业农村主管部门依照相关规定处理。 -/
def riverAdministrationEnforcement22 (managedRiverArea nonlocalSpeciesOrResource coveredConduct agricultureAuthority : Bool) : Bool := managedRiverArea && nonlocalSpeciesOrResource && coveredConduct && agricultureAuthority
theorem riverAdministrationEnforcement22Positive : riverAdministrationEnforcement22 true true true true = true := rfl
example : riverAdministrationEnforcement22 true true true true = true := rfl
example : riverAdministrationEnforcement22 true false true true = false := rfl
```

</details>

### [镇江市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3)

索引公布日 2025-12-09，施行日 2025-12-09。

> 第十条　本条例第九条第一款规定之外的消防安全重点单位和城乡居民社区，应当按照规定配备必要的消防器材，建立微型消防站。
> 微型消防站负责开展防火检查巡查、消防宣传、初起火灾扑救等工作，每季度至少开展一次消防演练。

[第 10 条 · 第二款季度演练次数 · 查看 Lean 形式化](镇江市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款季度演练次数。微型消防站每季度至少开展一次消防演练。 -/
def quarterlyDrillsMeetMinimum (drillCount : Nat) : Prop :=
  1 ≤ drillCount

theorem quarterlyDrillMinimum (extraDrills : Nat) :
    quarterlyDrillsMeetMinimum (extraDrills + 1) := by
  unfold quarterlyDrillsMeetMinimum
  omega

example : quarterlyDrillsMeetMinimum 1 := by
  unfold quarterlyDrillsMeetMinimum
  decide

example : ¬ quarterlyDrillsMeetMinimum 0 := by
  unfold quarterlyDrillsMeetMinimum
  decide
```

</details>

> 第二十一条　生产、储存、使用、经营、运输危险化学品的单位，应当在其作业场所和安全设施、设备上设置明显的安全警示标志，载明危险化学品的品名、储量、危险特性、处置对策和安全防护措施等信息。
> 危险化学品集中区域应当统筹建设应对火灾事故的基础设施，建立危险化学品信息化系统，建设监测预警平台，健全火灾事故联动处置机制，完善应急处置预案，定期组织开展演练。

[第 21 条 · 第一款警示标志义务 · 查看 Lean 形式化](镇江市消防条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款警示标志义务。从事所列危险化学品业务的单位须在作业场所及安全设施设备设置明显警示标志。 -/
def chemicalWarningRequired21 (coveredBusiness workplace safetyFacility safetyEquipment : Bool) : Bool := coveredBusiness && (workplace || safetyFacility || safetyEquipment)
theorem chemicalWarningRequired21Positive : chemicalWarningRequired21 true false true false = true := rfl
example : chemicalWarningRequired21 true false true false = true := rfl
example : chemicalWarningRequired21 false true true true = false := rfl
```

</details>

> 第四十一条　学校、幼儿园应当至少确定一名专（兼）职消防辅导员，每学期至少开设两个课时的消防安全课程，至少组织开展一次消防演练。

[第 41 条 · 学校和幼儿园的人员与学期教学下限 · 查看 Lean 形式化](镇江市消防条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校和幼儿园的人员与学期教学下限。学校、幼儿园至少确定一名消防辅导员，每学期至少开设两课时消防安全课程并开展一次消防演练。 -/
def schoolTermMeetsMinimums (advisers classHours drills : Nat) : Prop :=
  1 ≤ advisers ∧ 2 ≤ classHours ∧ 1 ≤ drills

theorem schoolTermWithoutDrillFails (advisers classHours : Nat) :
    ¬ schoolTermMeetsMinimums advisers classHours 0 := by
  intro meets
  have drillMinimum : 1 ≤ (0 : Nat) := meets.2.2
  omega

example : schoolTermMeetsMinimums 1 2 1 := by
  unfold schoolTermMeetsMinimums
  decide

example : ¬ schoolTermMeetsMinimums 2 1 1 := by
  unfold schoolTermMeetsMinimums
  decide
```

</details>

> 第五十九条　开发区、工业园区、风景名胜区等区域的管理机构，依法履行本区域内的消防工作职责。

[第 59 条 · 全文 · 查看 Lean 形式化](镇江市消防条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列举区域管理机构在本区域依法履行消防职责。 -/
def zoneFireDuties59 (zoneAdministrator withinOwnArea fireResponsibility : Bool) : Bool := zoneAdministrator && withinOwnArea && fireResponsibility
theorem zoneFireDuties59Positive : zoneFireDuties59 true true true = true := rfl
example : zoneFireDuties59 true true true = true := rfl
example : zoneFireDuties59 true false true = false := rfl
```

</details>

### [镇江市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c)

索引公布日 2020-10-10，施行日 2021-01-01。

> 第二条　本市行政区域内电梯的生产、使用、维护保养、检验、检测、应急处置和监督管理等活动，适用本条例。
> 本条例所称电梯是指按照国家规定的特种设备目录确定的载人电梯、载货电梯、自动扶梯和自动人行道等。仅供单一家庭使用的电梯不适用本条例，改作公共使用的，适用本条例。

[第 2 条 · 地域和活动适用范围 · 查看 Lean 形式化](镇江市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和活动适用范围。在本市、属于目录且从事列举活动时，单一家庭专用电梯改作公共使用后纳入范围。 -/
def applies (inCity catalogued listedActivity singleFamily convertedToPublic : Bool) : Bool :=
  inCity && catalogued && listedActivity && (!singleFamily || convertedToPublic)

theorem publicConversionApplies (singleFamily : Bool) :
    applies true true true singleFamily true = true := by
  cases singleFamily <;> decide

example : applies true true true true false = false := by decide
example : applies true true true false false = true := by decide
```

</details>

> 第十一条　电梯安装、改造、重大修理经检验合格后，电梯施工单位将钥匙以及技术资料等移交给电梯使用单位，即为交付。

[第 11 条 · 交付认定 · 查看 Lean 形式化](镇江市电梯安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付认定。对安装、改造、重大修理，约定以检验合格且施工单位向使用单位移交钥匙、技术资料等为交付条件。 -/
def delivered (passedInspection keysHandedOver materialsHandedOver : Bool) : Bool :=
  passedInspection && keysHandedOver && materialsHandedOver

theorem deliveryRequiresHandover (passedInspection keysHandedOver materialsHandedOver : Bool)
    (h : delivered passedInspection keysHandedOver materialsHandedOver = true) :
    keysHandedOver = true ∧ materialsHandedOver = true := by
  cases passedInspection <;> cases keysHandedOver <;> cases materialsHandedOver <;>
    simp_all [delivered]

example : delivered true true true = true := by decide
example : delivered true true false = false := by decide
```

</details>

### [镇江市节约用水条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202208/t20220803_1191643.shtml)

2022年6月28日通过，2022年7月29日江苏省人大常委会批准。

> 第十四条　水行政主管部门应当对重点计划用水户定期进行用水审计。超计划用水百分之三十以上的计划用水户，应当接受水行政主管部门的用水审计，并对存在问题限期整改。

[第 14 条 · 第二句 · 查看 Lean 形式化](镇江市节约用水条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def auditThreshold (planned actual : Nat) : Prop :=
  0 < planned ∧ 30 * planned ≤ 100 * (actual - planned)

theorem audit_iff (planned actual : Nat) (h : 0 < planned) :
    auditThreshold planned actual ↔ 130 * planned ≤ 100 * actual := by
  unfold auditThreshold
  omega

example : ¬ auditThreshold 100 129 ∧ auditThreshold 100 130 := by
  unfold auditThreshold
  decide
example : ¬ auditThreshold 100 50 := by unfold auditThreshold; decide
```

</details>

### [镇江市金山焦山北固山南山风景名胜区保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十五条　在三山南山风景区内从事本条例第十条、第十四条禁止范围以外的建设活动，应当经三山南山风景区管理机构审核后，依照有关法律、法规的规定办理审批手续。

[第 15 条 · 三山南山风景区内的建设活动 · 查看 Lean 形式化](镇江市金山焦山北固山南山风景名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山南山风景区内的建设活动。两条禁止范围之外的区内建设须先经管理机构审核，再依法办理审批手续。 -/
def constructionReviewProcedure
    (insideScenicArea isConstruction prohibitedByArt10 prohibitedByArt14 : Bool) : Bool :=
  insideScenicArea && isConstruction && !prohibitedByArt10 && !prohibitedByArt14

theorem construction_requires_review_then_approval :
    constructionReviewProcedure true true false false = true := by decide

example : constructionReviewProcedure true true true false = false := by decide
example : constructionReviewProcedure true true false true = false := by decide
example : constructionReviewProcedure false true false false = false := by decide
```

</details>

> 第十六条　在三山南山风景区内进行下列活动，应当经三山南山风景区管理机构审核后，依照有关法律、法规的规定办理审批手续：
> （一）改变水资源、水环境自然状态的活动；
> （二）新增摩崖石刻、碑碣、雕塑等；
> （三）设置户外广告；
> （四）举办大型或者营业性的游乐、演出、会展等活动；
> （五）开展水上训练、竞赛等活动；
> （六）其他影响生态和景观的活动。

[第 16 条 · 三山南山风景区内的列举活动 · 查看 Lean 形式化](镇江市金山焦山北固山南山风景名胜区保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山南山风景区内的列举活动。区内列举活动须先经管理机构审核，再依法办理审批手续。 -/
inductive Activity16 where
  | changesNaturalWaterState
  | addsCarvingMonumentOrSculpture
  | outdoorAdvertisement
  | event (large commercial : Bool)
  | waterTrainingOrCompetition
  | other (affectsEcologyAndLandscape : Bool)

def listedActivityProcedure (insideScenicArea : Bool) (activity : Activity16) : Bool :=
  insideScenicArea && (match activity with
    | .changesNaturalWaterState | .addsCarvingMonumentOrSculpture
    | .outdoorAdvertisement | .waterTrainingOrCompetition => true
    | .event large commercial => large || commercial
    | .other affectsEcologyAndLandscape => affectsEcologyAndLandscape)

theorem large_or_commercial_event_requires_procedure (large commercial : Bool) :
    listedActivityProcedure true (.event large commercial) = (large || commercial) := by
  rfl

example : listedActivityProcedure true (.event false true) = true := by decide
example : listedActivityProcedure true (.event false false) = false := by decide
example : listedActivityProcedure false .outdoorAdvertisement = false := by decide
```

</details>

### [镇江市长江岸线资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第七条　任何单位和个人都有义务保护长江岸线资源，造成长江岸线生态环境损害的，应当承担修复和损害赔偿责任。
> 对在长江岸线资源保护工作中做出显著成绩的，按照国家和省有关规定给予表彰、奖励。

[第 7 条 · 第一款的生态损害责任 · 查看 Lean 形式化](镇江市长江岸线资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的生态损害责任。外部核定损害发生在长江岸线生态环境，并核定与该主体之间的因果关系。两项均成立时，本款同时要求修复和损害赔偿。不确定损失数额、履行方式或其他条款的责任。 -/
inductive ShoreObligation where
  | restoration | compensation
  deriving DecidableEq

def shoreDuties (shoreDamage causedByParty : Bool) : List ShoreObligation :=
  if shoreDamage && causedByParty then [.restoration, .compensation] else []

theorem bothDutiesOnDamage (shoreDamage causedByParty : Bool) :
    (.restoration ∈ shoreDuties shoreDamage causedByParty ∧
     .compensation ∈ shoreDuties shoreDamage causedByParty) ↔
     shoreDamage = true ∧ causedByParty = true := by
  cases shoreDamage <;> cases causedByParty <;> decide

example : shoreDuties true true = [.restoration, .compensation] := rfl
example : shoreDuties true false = [] := rfl
example : shoreDuties false true = [] := rfl
```

</details>

> 第十八条　长江岸线资源利用条件较好，对防洪安全、河势稳定、供水安全以及生态环境影响较小的区域，可以规划为开发利用区。

[第 18 条 · 开发利用区的规划条件 · 查看 Lean 形式化](镇江市长江岸线资源保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发利用区的规划条件。岸线资源利用条件较好，且对防洪安全、河势稳定、供水安全和生态环境的影响均较小，方满足本条所列规划条件。 -/
def satisfiesDevelopmentCriteria
    (favorableUse lowFloodImpact lowRiverImpact lowSupplyImpact lowEcologicalImpact : Bool) :
    Bool :=
  favorableUse && lowFloodImpact && lowRiverImpact && lowSupplyImpact && lowEcologicalImpact

theorem ecologicalImpactRequired (use flood river supply : Bool) :
    satisfiesDevelopmentCriteria use flood river supply false = false := by
  simp [satisfiesDevelopmentCriteria]

example : satisfiesDevelopmentCriteria true true true true true = true := rfl

example : satisfiesDevelopmentCriteria true true true true false = false :=
  ecologicalImpactRequired true true true true
```

</details>

### [镇江市非物质文化遗产项目代表性传承人条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a)

索引公布日 2017-08-02，施行日 2017-10-01。

> 第九条　从事非物质文化遗产项目工作，符合下列条件的，可以申报非遗代表性传承人：
> （一）熟练掌握其传承的非物质文化遗产；
> （二）在该项目领域内具有代表性，并且在本行政区域内具有较大影响；
> （三）积极开展传承、传播活动，培养后继人才。
> 不直接从事非物质文化遗产项目传承工作和活动的人员不得被认定为代表性传承人。

[第 9 条 · 代表性传承人申报条件及认定限制 · 查看 Lean 形式化](镇江市非物质文化遗产项目代表性传承人条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表性传承人申报条件及认定限制。从事项目工作并满足技能、代表性、影响和传承培养条件者可以申报，不直接从事传承工作和活动者不得认定。 -/
def mayApply (projectWork mastery representative regionalInfluence transmission
    outreach training : Bool) : Bool :=
  projectWork && mastery && representative && regionalInfluence &&
    transmission && outreach && training

def passesRecognitionRestriction (directTransmission : Bool) : Bool :=
  directTransmission

def passesArticle9 (applicationEligible directTransmission : Bool) : Bool :=
  applicationEligible && passesRecognitionRestriction directTransmission

theorem recognitionRequiresDirectTransmission (eligible direct : Bool)
    (h : passesArticle9 eligible direct = true) : direct = true := by
  cases direct <;> simp_all [passesArticle9, passesRecognitionRestriction]

example : passesArticle9 (mayApply true true true true true true true) true = true := by
  decide

example : passesArticle9 (mayApply true true true true true true true) false = false := by
  decide

example : mayApply true true true false true true true = false := by decide
```

</details>

> 第二十三条　市、辖市（区）文化主管部门应当负责或者组织有关单位采取文字、图片、录音、录像、数字化多媒体等方式，对非遗代表性传承人及其非物质文化遗产项目，进行真实、系统和全面的记录。

[第 23 条 · 文化主管部门记录职责 · 查看 Lean 形式化](镇江市非物质文化遗产项目代表性传承人条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化主管部门记录职责。市及辖市（区）文化主管部门自行负责或者组织有关单位，以条文所举方式等记录传承人和项目，记录应真实、系统、全面。 -/
inductive RecordingArrangement where
  | departmentResponsible
  | departmentOrganizesRelevantUnits

def meetsRecordRequirements (_arrangement : RecordingArrangement)
    (recordsInheritor recordsProject accurate systematic comprehensive : Bool) : Bool :=
  recordsInheritor && recordsProject && accurate && systematic && comprehensive

theorem unsystematicRecordFails (arrangement : RecordingArrangement)
    (inheritor project accurate comprehensive : Bool) :
    meetsRecordRequirements arrangement inheritor project accurate false comprehensive = false := by
  simp [meetsRecordRequirements]

example : meetsRecordRequirements .departmentResponsible true true true true true = true := by
  decide

example : meetsRecordRequirements .departmentOrganizesRelevantUnits true false true true true = false := by
  decide
```

</details>

### [镇江香醋保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad)

索引公布日 2016-08-09。

> 第十三条　符合镇江香醋国家标准的生产者，取得镇江香醋集体商标使用权后，应当在其产品上标注该集体商标，取得镇江香醋地理标志产品专用标志使用权后，应当在其产品上标注该专用标志。
> 前款生产者应当同时在其产品上标明生产厂厂名、厂址。

[第 13 条 · 符合镇江香醋国家标准的生产者的产品标注 · 查看 Lean 形式化](镇江香醋保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合镇江香醋国家标准的生产者的产品标注。集体商标和专用标志分别由各自使用权触发，并核查厂名与厂址。 -/
def vinegarLabelsCompliant (nationalStandard trademarkRight indicationRight
    trademark indication factoryName factoryAddress : Bool) : Bool :=
  !nationalStandard ||
    ((!trademarkRight || trademark) && (!indicationRight || indication) &&
      (!(trademarkRight || indicationRight) || (factoryName && factoryAddress)))

theorem dualMarkRightsRequireFourLabels (trademark indication factoryName factoryAddress : Bool) :
    vinegarLabelsCompliant true true true trademark indication factoryName factoryAddress =
      (trademark && indication && (factoryName && factoryAddress)) := by rfl

example : vinegarLabelsCompliant true true false true false true true = true := by decide
example : vinegarLabelsCompliant true true true true true true false = false := by decide
```

</details>

> 第二十七条　违反本条例第八条规定的，由食品药品监督管理部门责令停止生产，没收违法所得和违法生产的食品，并处违法生产的食品货值金额等值以上三倍以下的罚款；情节严重的，由有关部门依法吊销营业执照。

[第 27 条 · 违反第八条的罚款金额及附加处理 · 查看 Lean 形式化](镇江香醋保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第八条的罚款金额及附加处理。罚款按违法生产食品货值计算，情节严重时另由有关部门依法吊销营业执照。 -/
def vinegarPenaltyCompliant (articleEightViolation serious stopped proceedsConfiscated
    foodConfiscated licenseRevoked : Bool) (goodsValue fine : Nat) : Bool :=
  !articleEightViolation ||
    (stopped && proceedsConfiscated && foodConfiscated &&
      decide (goodsValue ≤ fine ∧ fine ≤ 3 * goodsValue) &&
      (!serious || licenseRevoked))

theorem seriousViolationRequiresRevocation (goodsValue fine : Nat) :
    vinegarPenaltyCompliant true true true true true false goodsValue fine = false := by
  simp [vinegarPenaltyCompliant]

example : vinegarPenaltyCompliant true true true true true true 100 300 = true := by decide
example : vinegarPenaltyCompliant true false true true true false 100 301 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [镇江市住宅物业管理条例](原文/镇江市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](镇江市住宅物业管理条例.lean#L11) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L50) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 9 条 · 日数余量](条文补录001.lean#L14) · [第 10 条 · 义务](行为规范001.lean#L54) · [第 11 条 · 阶段禁止](条文补录501.lean#L15) · [第 12 条 · 数量下限](条文补录101.lean#L13) · [第 13 条 · 数量下限](条文补录101.lean#L28) · [第 14 条 · 办理管理主体](条文补录2201.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L58) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 18 条 · 日数余量](条文补录001.lean#L30) · [第 19 条 · 日数余量](条文补录001.lean#L44) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 21 条 · 日数余量](条文补录001.lean#L60) · [第 22 条 · 数量上限](条文补录101.lean#L45) · [第 23 条 · 日数余量](条文补录001.lean#L76) · [第 24 条 · 数量下限](条文补录101.lean#L58) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L62) · [第 27 条 · 鼓励事项](条文补录1501.lean#L12) · [第 28 条 · 日数余量](条文补录001.lean#L91) · [第 29 条 · 过半数](条文补录101.lean#L77) · [第 30 条 · 分项义务](条文补录301.lean#L14) · [第 31 条 · 日数余量](条文补录001.lean#L105) · [第 32 条 · 数量下限](条文补录101.lean#L91) · [第 33 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 34 条 · 分项禁止](条文补录301.lean#L42) · [第 35 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 36 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 37 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 38 条 · 日数余量](条文补录001.lean#L120) · [第 39 条 · 列举情形之一](条文补录301.lean#L67) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 41 条 · 日数余量](条文补录001.lean#L135) · [第 42 条 · 日数余量](条文补录001.lean#L155) · [第 43 条 · 日数余量](条文补录001.lean#L171) · [第 44 条 · 数量下限](条文补录101.lean#L111) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 47 条 · 禁止行为](条文补录001.lean#L185) · [第 48 条 · 日数余量](条文补录001.lean#L209) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 50 条 · 期限余量](数值规则.lean#L11) · [第 51 条 · 条件义务](条文补录401.lean#L15) · [第 52 条 · 数量上限](条文补录101.lean#L132) · [第 53 条 · 日数余量](条文补录001.lean#L223) · [第 54 条 · 鼓励事项](条文补录1501.lean#L26) · [第 55 条 · 指导职责核对](条文补录2801.lean#L13) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 57 条 · 分句条件义务](条文补录601.lean#L14) · [第 58 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 59 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 60 条 · 条件下的义务与禁止](条文补录601.lean#L27) · [第 61 条 · 分句条件义务](条文补录601.lean#L40) · [第 62 条 · 阶段义务](条文补录501.lean#L28) · [第 63 条 · 工作日数余量](条文补录001.lean#L238) · [第 64 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 65 条 · 及时办理](条文补录1201.lean#L13) · [第 66 条 · 分项义务](条文补录301.lean#L86) · [第 67 条 · 分项义务](条文补录301.lean#L110) · [第 68 条 · 分项义务](条文补录301.lean#L134) · [第 69 条 · 清单职责适用](条文补录2001.lean#L13) · [第 70 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 71 条 · 工作日数余量](条文补录001.lean#L253) · [第 72 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 73 条 · 义务](行为规范001.lean#L66) · [第 74 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 75 条 · 分句条件义务](条文补录601.lean#L53) · [第 76 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 77 条 · 罚款区间](条文补录001.lean#L267) · [78](镇江市住宅物业管理条例.lean#L39) · [第 79 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 80 条 · 罚款区间](条文补录001.lean#L287) · [第 81 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 82 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 83 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 84 条 · 何时开始施行](条文补录14201.lean#L14) |
| [镇江市农村公路条例](原文/镇江市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L156) · [第 3 条 · 及时办理](条文补录1201.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 6 条 · 禁止](行为规范001.lean#L73) · [第 7 条 · 规划方案核对](条文补录1401.lean#L13) · [第 8 条 · 条件义务](条文补录401.lean#L28) · [第 9 条 · 听取职责核对](条文补录2801.lean#L26) · [第 10 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 11 条 · 分项义务](条文补录301.lean#L173) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 13 条 · 鼓励事项](条文补录1501.lean#L40) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 16 条 · 条件义务](条文补录401.lean#L41) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 条件禁止](条文补录401.lean#L54) · [第 19 条 · 义务](行为规范001.lean#L77) · [第 20 条 · 义务](行为规范001.lean#L81) · [第 21 条 · 决定审批主体](条文补录2201.lean#L25) · [第 22 条 · 日数余量](条文补录001.lean#L301) · [第 23 条 · 组织职责核对](条文补录2801.lean#L39) · [第 24 条 · 义务](行为规范001.lean#L85) · [第 25 条 · 条件义务](条文补录401.lean#L67) · [第 26 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 27 条 · 禁止行为](条文补录001.lean#L314) · [28](镇江市农村公路条例.lean#L11) · [29](镇江市农村公路条例.lean#L27) · [第 30 条 · 义务](行为规范001.lean#L89) · [第 31 条 · 直接负责事项](条文补录801.lean#L41) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 34 条 · 及时办理](条文补录1201.lean#L39) · [第 35 条 · 义务](行为规范001.lean#L93) · [第 36 条 · 义务](行为规范001.lean#L97) · [第 37 条 · 义务](行为规范001.lean#L101) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 40 条 · 义务](行为规范001.lean#L105) · [第 41 条 · 义务](行为规范001.lean#L109) · [第 42 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 43 条 · 结合情形核对](条文补录2701.lean#L38) · [第 44 条 · 并列义务](条文补录401.lean#L80) · [第 45 条 · 罚款区间](条文补录001.lean#L333) · [第 46 条 · 罚款区间](数值规则.lean#L28) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 50 条 · 何时开始施行](条文补录14201.lean#L28) |
| [镇江市农贸市场管理条例](原文/镇江市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L192) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 并列四项任务](条文补录1101.lean#L13) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 9 条 · 义务](行为规范001.lean#L116) · [第 10 条 · 条件义务](条文补录401.lean#L93) · [第 11 条 · 禁止](行为规范001.lean#L120) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 13 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 15 条 · 提前量](条文补录101.lean#L147) · [第 16 条 · 数量下限](条文补录101.lean#L161) · [17](镇江市农贸市场管理条例.lean#L57) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 21 条 · 分项义务](条文补录301.lean#L208) · [第 22 条 · 数量下限](条文补录101.lean#L181) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [24](镇江市农贸市场管理条例.lean#L11) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [26](镇江市农贸市场管理条例.lean#L100) · [27](镇江市农贸市场管理条例.lean#L29) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 29 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 30 条 · 义务](行为规范001.lean#L124) · [第 31 条 · 禁止](行为规范001.lean#L128) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 34 条 · 罚款区间](条文补录001.lean#L347) · [第 35 条 · 罚款区间](数值规则.lean#L41) · [第 36 条 · 罚款区间](条文补录001.lean#L361) · [第 37 条 · 罚款区间](条文补录001.lean#L375) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 39 条 · 法律法规转致](条文补录1001.lean#L65) · [第 40 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 41 条 · 何时开始施行](条文补录001.lean#L388) |
| [镇江市制定地方性法规条例](原文/镇江市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 逐项要求的履行记录](条文补录12801.lean#L29) · [第 4 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 6 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [第 9 条 · 决定审批主体](条文补录2201.lean#L38) · [第 10 条 · 分句条件义务](条文补录601.lean#L79) · [第 11 条 · 日数余量](条文补录001.lean#L401) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 提前量](条文补录101.lean#L198) · [第 16 条 · 日数提前量核对](条文补录14801.lean#L12) · [第 17 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 18 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 数量下限](条文补录101.lean#L210) · [第 21 条 · 听取职责核对](条文补录2801.lean#L52) · [第 22 条 · 派员职责核对](条文补录2801.lean#L65) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 过半数](条文补录101.lean#L223) · [第 28 条 · 条件许可行为](条文补录901.lean#L12) · [第 29 条 · 条件义务](条文补录401.lean#L106) · [第 30 条 · 决定审批主体](条文补录2201.lean#L51) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 阶段义务](条文补录501.lean#L41) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 34 条 · 制定编制主体](条文补录2201.lean#L64) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 36 条 · 派员职责核对](条文补录2801.lean#L78) · [第 37 条 · 条件许可行为](条文补录901.lean#L25) · [第 38 条 · 条件义务](条文补录401.lean#L119) · [第 39 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 40 条 · 报告报送要求](条文补录2401.lean#L11) · [第 41 条 · 条件义务](条文补录401.lean#L132) · [第 42 条 · 数量下限](条文补录101.lean#L236) · [第 43 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [45](镇江市制定地方性法规条例.lean#L11) · [第 46 条 · 过半数](条文补录101.lean#L249) · [第 47 条 · 可选决策程序](条文补录3101.lean#L68) · [第 48 条 · 可选办理方式](条文补录3101.lean#L82) · [第 49 条 · 可选决策程序](条文补录3101.lean#L96) · [第 50 条 · 期限余量](数值规则.lean#L54) · [第 51 条 · 工作日数余量](条文补录001.lean#L415) · [第 52 条 · 阶段义务](条文补录501.lean#L54) · [第 53 条 · 日数余量](条文补录001.lean#L430) · [第 54 条 · 数量下限](条文补录101.lean#L262) · [55](镇江市制定地方性法规条例.lean#L26) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 57 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 58 条 · 加强工作](条文补录1701.lean#L38) · [第 59 条 · 义务](行为规范001.lean#L135) · [第 60 条 · 条件义务](条文补录401.lean#L145) · [第 61 条 · 条件义务](条文补录401.lean#L158) · [第 62 条 · 可选决策程序](条文补录3101.lean#L124) · [第 63 条 · 阶段义务](条文补录501.lean#L67) · [第 64 条 · 主体许可行为](条文补录901.lean#L38) · [第 65 条 · 及时办理](条文补录1201.lean#L52) · [第 66 条 · 何时开始施行](条文补录14201.lean#L42) |
| [镇江市南朝陵墓石刻保护条例](原文/镇江市南朝陵墓石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L228) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [6](镇江市南朝陵墓石刻保护条例.lean#L11) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L12) · [8](镇江市南朝陵墓石刻保护条例.lean#L26) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 11 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 12 条 · 禁止行为](条文补录001.lean#L447) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 14 条 · 义务](行为规范001.lean#L146) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 支持职责核对](条文补录2801.lean#L91) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 20 条 · 罚款区间](数值规则.lean#L69) · [第 21 条 · 义务](行为规范001.lean#L150) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 23 条 · 何时开始施行](条文补录001.lean#L464) |
| [镇江市历史文化名城保护条例](原文/镇江市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 7 条 · 并列三项任务](条文补录1101.lean#L26) · [第 8 条 · 直接负责事项](条文补录801.lean#L86) · [第 9 条 · 并列行为核对](条文补录2301.lean#L54) · [第 10 条 · 数量下限](条文补录101.lean#L275) · [第 11 条 · 期限余量](数值规则.lean#L83) · [第 12 条 · 协调关系核对](条文补录2701.lean#L51) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 14 条 · 择一事由的触发](条文补录12801.lean#L46) · [第 15 条 · 义务](行为规范001.lean#L157) · [第 16 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [18](镇江市历史文化名城保护条例.lean#L53) · [19](镇江市历史文化名城保护条例.lean#L11) · [第 20 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 21 条 · 清单义务适用](条文补录2001.lean#L41) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 23 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 日数余量](条文补录001.lean#L477) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L161) · [28](镇江市历史文化名城保护条例.lean#L26) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 30 条 · 禁止](行为规范001.lean#L165) · [第 31 条 · 并列行为核对](条文补录2301.lean#L68) · [第 32 条 · 适应关系核对](条文补录2701.lean#L64) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 34 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 35 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 36 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 39 条 · 并列两项任务](条文补录1101.lean#L39) · [第 40 条 · 周期办理](条文补录1201.lean#L78) · [第 41 条 · 清单义务适用](条文补录2001.lean#L55) · [第 42 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 43 条 · 清单义务适用](条文补录2001.lean#L69) · [第 44 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 47 条 · 罚款区间](条文补录001.lean#L494) · [第 48 条 · 罚款区间](条文补录001.lean#L507) · [第 49 条 · 同版引条前件](条文补录10201.lean#L12) · [第 50 条 · 罚款区间](条文补录001.lean#L520) · [第 51 条 · 罚款区间](条文补录001.lean#L533) · [第 52 条 · 罚款区间](条文补录001.lean#L546) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 54 条 · 何时开始施行](条文补录14201.lean#L56) |
| [镇江市城乡网格化社会治理条例](原文/镇江市城乡网格化社会治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L248) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [5](镇江市城乡网格化社会治理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L172) · [第 7 条 · 条件义务](条文补录401.lean#L171) · [第 8 条 · 制定编制主体](条文补录2201.lean#L77) · [第 9 条 · 义务](行为规范001.lean#L176) · [第 10 条 · 两项禁止](条文补录601.lean#L105) · [第 11 条 · 义务](行为规范001.lean#L180) · [第 12 条 · 义务](行为规范001.lean#L184) · [第 13 条 · 义务](行为规范001.lean#L188) · [第 14 条 · 义务](行为规范001.lean#L192) · [第 15 条 · 并列两项任务](条文补录1101.lean#L52) · [第 16 条 · 义务](行为规范001.lean#L196) · [第 17 条 · 义务](行为规范001.lean#L200) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 20 条 · 鼓励事项](条文补录1501.lean#L82) · [第 21 条 · 组织实施主体](条文补录2201.lean#L90) · [第 22 条 · 制定编制主体](条文补录2201.lean#L103) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 24 条 · 义务](行为规范001.lean#L204) · [25](镇江市城乡网格化社会治理条例.lean#L33) · [第 26 条 · 何时开始施行](条文补录001.lean#L559) |
| [镇江市山体保护条例](原文/镇江市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 条件义务](条文补录401.lean#L184) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 8 条 · 规划方案核对](条文补录1401.lean#L52) · [第 9 条 · 指定主体共同办理的核对](条文补录13901.lean#L44) · [第 10 条 · 任一情形](条文补录001.lean#L572) · [第 11 条 · 任一情形](条文补录001.lean#L592) · [12](镇江市山体保护条例.lean#L54) · [第 13 条 · 明确事项核对](条文补录3001.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L611) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 17 条 · 会同办理](条文补录1201.lean#L91) · [第 18 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 19 条 · 禁止行为](条文补录001.lean#L625) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [21](镇江市山体保护条例.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L211) · [第 23 条 · 义务](行为规范001.lean#L215) · [第 24 条 · 并列原则核对](条文补录1401.lean#L65) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 26 条 · 阶段义务](条文补录501.lean#L93) · [第 27 条 · 阶段禁止](条文补录501.lean#L106) · [第 28 条 · 阶段义务](条文补录501.lean#L119) · [第 29 条 · 制定编制主体](条文补录2201.lean#L116) · [30](镇江市山体保护条例.lean#L26) · [第 31 条 · 组织活动](条文补录1701.lean#L51) · [第 32 条 · 加强工作](条文补录1701.lean#L64) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 34 条 · 罚款区间](条文补录001.lean#L648) · [第 35 条 · 任一情形](条文补录001.lean#L661) · [第 36 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 37 条 · 罚款区间](数值规则.lean#L98) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 40 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 41 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 42 条 · 何时开始施行](条文补录14201.lean#L70) |
| [镇江市工业固体废物管理规定](原文/镇江市工业固体废物管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 主体许可行为](条文补录901.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 并列公开核对](条文补录2301.lean#L82) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 10 条 · 并列两项任务](条文补录1101.lean#L65) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [13](镇江市工业固体废物管理规定.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 16 条 · 规定要求核对](条文补录1401.lean#L78) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L54) · [19](镇江市工业固体废物管理规定.lean#L31) · [第 20 条 · 条件义务](条文补录401.lean#L210) · [第 21 条 · 法律法规转致](条文补录1001.lean#L104) · [第 22 条 · 何时开始施行](条文补录14201.lean#L84) |
| [镇江市房屋安全条例](原文/镇江市房屋安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [5](镇江市房屋安全条例.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L222) · [第 7 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 并列两项任务](条文补录1101.lean#L91) · [第 9 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 10 条 · 权利行使对象核对](条文补录2901.lean#L26) · [第 11 条 · 清单义务适用](条文补录2001.lean#L83) · [第 12 条 · 义务与禁止](条文补录601.lean#L131) · [第 13 条 · 条件义务](条文补录401.lean#L223) · [第 14 条 · 分句条件义务](条文补录601.lean#L144) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 阶段义务](条文补录501.lean#L132) · [第 18 条 · 条件义务](条文补录401.lean#L236) · [第 19 条 · 鼓励事项](条文补录1501.lean#L96) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 21 条 · 标准规范核对](条文补录1401.lean#L91) · [第 22 条 · 分项禁止](条文补录301.lean#L264) · [第 23 条 · 分句条件禁止](条文补录601.lean#L170) · [第 24 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 25 条 · 阶段义务](条文补录501.lean#L145) · [26](镇江市房屋安全条例.lean#L11) · [第 27 条 · 列举情形之一](条文补录301.lean#L282) · [第 28 条 · 义务](行为规范001.lean#L226) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 30 条 · 期限余量](数值规则.lean#L111) · [第 31 条 · 任一情形](条文补录001.lean#L679) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 33 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 34 条 · 工作日数余量](条文补录001.lean#L697) · [第 35 条 · 配合职责核对](条文补录2801.lean#L104) · [第 36 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [38](镇江市房屋安全条例.lean#L27) · [第 39 条 · 并列行为核对](条文补录2301.lean#L96) · [第 40 条 · 条件禁止](条文补录401.lean#L249) · [第 41 条 · 职责分工事项](条文补录801.lean#L146) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 43 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 44 条 · 分句条件义务](条文补录601.lean#L196) · [第 45 条 · 并列两项任务](条文补录1101.lean#L104) · [第 46 条 · 罚款区间](条文补录001.lean#L711) · [第 47 条 · 罚款区间](条文补录001.lean#L724) · [第 48 条 · 罚款区间](条文补录001.lean#L738) · [第 49 条 · 罚款区间](条文补录001.lean#L751) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 51 条 · 何时开始施行](条文补录14201.lean#L98) |
| [镇江市扬尘污染防治条例](原文/镇江市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 社会公开](条文补录1201.lean#L104) · [第 7 条 · 义务](行为规范001.lean#L233) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 10 条 · 清单义务适用](条文补录2001.lean#L97) · [第 11 条 · 清单义务适用](条文补录2001.lean#L111) · [12](镇江市扬尘污染防治条例.lean#L11) · [13](镇江市扬尘污染防治条例.lean#L28) · [第 14 条 · 分句条件义务](条文补录601.lean#L209) · [第 15 条 · 制定文件](条文补录1601.lean#L129) · [第 16 条 · 罚款区间](数值规则.lean#L125) · [第 17 条 · 何时开始施行](条文补录14201.lean#L112) |
| [镇江市文明行为促进条例](原文/镇江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L323) · [第 3 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 办理程度核对](条文补录2501.lean#L26) · [第 8 条 · 并列三项任务](条文补录1101.lean#L117) · [9](镇江市文明行为促进条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L240) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 12 条 · 并列两项任务](条文补录1101.lean#L130) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 17 条 · 并列三项任务](条文补录1101.lean#L143) · [18](镇江市文明行为促进条例.lean#L77) · [19](镇江市文明行为促进条例.lean#L45) · [第 20 条 · 周期办理](条文补录1201.lean#L117) · [第 21 条 · 分项禁止](条文补录301.lean#L340) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 24 条 · 条件权利行使](条文补录901.lean#L64) · [第 25 条 · 公示公开要求](条文补录2401.lean#L24) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 27 条 · 义务](行为规范001.lean#L244) · [第 28 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 29 条 · 义务](行为规范001.lean#L248) · [第 30 条 · 义务](行为规范001.lean#L252) · [第 31 条 · 义务](行为规范001.lean#L256) · [第 32 条 · 并列两项任务](条文补录1101.lean#L156) · [第 33 条 · 义务](行为规范001.lean#L260) · [第 34 条 · 义务](行为规范001.lean#L264) · [第 35 条 · 义务](行为规范001.lean#L268) · [第 36 条 · 法律法规转致](条文补录1001.lean#L130) · [第 37 条 · 罚款区间](条文补录001.lean#L764) · [第 38 条 · 罚款区间](数值规则.lean#L138) · [第 39 条 · 罚款区间](条文补录001.lean#L777) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 42 条 · 何时开始施行](条文补录14201.lean#L126) |
| [镇江市未成年残疾人保障规定](原文/镇江市未成年残疾人保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4ca28204eb2) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 加强工作](条文补录1701.lean#L103) · [第 3 条 · 普遍义务](条文补录701.lean#L27) · [第 4 条 · 分项义务](条文补录301.lean#L361) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L125) · [6](镇江市未成年残疾人保障规定.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L169) · [第 8 条 · 义务](行为规范001.lean#L275) · [9](镇江市未成年残疾人保障规定.lean#L26) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 11 条 · 及时办理](条文补录1201.lean#L130) · [第 12 条 · 开展活动](条文补录1701.lean#L116) · [第 13 条 · 义务](行为规范001.lean#L279) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 15 条 · 鼓励事项](条文补录1501.lean#L152) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 何时开始施行](条文补录001.lean#L795) |
| [镇江市档案条例](原文/镇江市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084eab63428c7) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L381) · [3](镇江市档案条例.lean#L54) · [第 4 条 · 鼓励事项](条文补录1501.lean#L166) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 7 条 · 并列两项任务](条文补录1101.lean#L182) · [第 8 条 · 分句条件义务](条文补录601.lean#L222) · [第 9 条 · 加强工作](条文补录1701.lean#L129) · [第 10 条 · 义务](行为规范001.lean#L286) · [11](镇江市档案条例.lean#L11) · [第 12 条 · 并列三项任务](条文补录1101.lean#L195) · [13](镇江市档案条例.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L290) · [第 15 条 · 义务](行为规范001.lean#L294) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 17 条 · 并列两项任务](条文补录1101.lean#L208) · [第 18 条 · 义务](行为规范001.lean#L298) · [第 19 条 · 鼓励事项](条文补录1501.lean#L180) · [第 20 条 · 规定要求核对](条文补录1401.lean#L104) · [第 21 条 · 义务](行为规范001.lean#L302) · [第 22 条 · 义务](行为规范001.lean#L306) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 24 条 · 鼓励事项](条文补录1501.lean#L194) · [第 25 条 · 义务](行为规范001.lean#L310) · [第 26 条 · 法律法规转致](条文补录1001.lean#L169) · [27](施行日期.lean#L1) |
| [镇江市河道管理条例](原文/镇江市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 并列两项任务](条文补录1101.lean#L221) · [4](镇江市河道管理条例.lean#L11) · [第 5 条 · 明确事项核对](条文补录3001.lean#L25) · [6](镇江市河道管理条例.lean#L29) · [第 7 条 · 及时办理](条文补录1201.lean#L143) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L27) · [第 12 条 · 制定文件](条文补录1601.lean#L181) · [第 13 条 · 义务](行为规范001.lean#L31) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 15 条 · 义务](行为规范001.lean#L35) · [第 16 条 · 义务](行为规范001.lean#L39) · [第 17 条 · 义务](行为规范001.lean#L43) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 21 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [22](镇江市河道管理条例.lean#L57) · [第 23 条 · 条件义务](条文补录401.lean#L262) · [第 24 条 · 何时开始施行](条文补录14201.lean#L140) |
| [镇江市消防条例](原文/镇江市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L397) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 7 条 · 义务](行为规范001.lean#L317) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 9 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [10](镇江市消防条例.lean#L11) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 14 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 19 条 · 阶段义务](条文补录501.lean#L158) · [第 20 条 · 义务](行为规范001.lean#L321) · [21](镇江市消防条例.lean#L65) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 23 条 · 制定文件](条文补录1601.lean#L233) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 28 条 · 周期办理](条文补录1201.lean#L169) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 30 条 · 条件义务](条文补录401.lean#L288) · [第 31 条 · 义务](行为规范001.lean#L325) · [第 32 条 · 直接禁止行为](条文补录14802.lean#L13) · [第 33 条 · 并列两项任务](条文补录1101.lean#L234) · [第 34 条 · 立即办理](条文补录1201.lean#L182) · [第 35 条 · 立即办理](条文补录1201.lean#L195) · [第 36 条 · 完整引文语境下的行使权利](条文补录17801.lean#L47) · [第 37 条 · 提前量](条文补录101.lean#L286) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 40 条 · 加强工作](条文补录1701.lean#L142) · [41](镇江市消防条例.lean#L33) · [第 42 条 · 并列两项任务](条文补录1101.lean#L247) · [第 43 条 · 并列两项任务](条文补录1101.lean#L260) · [第 44 条 · 义务](行为规范001.lean#L329) · [第 45 条 · 分句条件义务](条文补录601.lean#L261) · [第 46 条 · 任一情形](条文补录001.lean#L808) · [第 47 条 · 罚款区间](条文补录001.lean#L826) · [第 48 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 49 条 · 罚款区间](条文补录001.lean#L839) · [第 50 条 · 罚款区间](条文补录001.lean#L852) · [第 51 条 · 罚款区间](条文补录001.lean#L865) · [第 52 条 · 责令事项核对](条文补录2601.lean#L12) · [第 53 条 · 罚款区间](条文补录001.lean#L878) · [第 54 条 · 罚款区间](数值规则.lean#L151) · [第 55 条 · 罚款区间](条文补录001.lean#L891) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 58 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [59](镇江市消防条例.lean#L76) · [第 60 条 · 何时开始施行](条文补录14401.lean#L14) |
| [镇江市电梯安全管理条例](原文/镇江市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [2](镇江市电梯安全管理条例.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L155) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 义务](行为规范001.lean#L336) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 7 条 · 义务](行为规范001.lean#L340) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 9 条 · 数量下限](条文补录101.lean#L297) · [第 10 条 · 义务](行为规范001.lean#L344) · [11](镇江市电梯安全管理条例.lean#L27) · [第 12 条 · 并列行为核对](条文补录2301.lean#L110) · [第 13 条 · 并列原则核对](条文补录1401.lean#L117) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 日数余量](条文补录001.lean#L906) · [第 16 条 · 分项禁止](条文补录301.lean#L413) · [第 17 条 · 可选申请及提议](条文补录3101.lean#L166) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 19 条 · 分句条件义务](条文补录601.lean#L274) · [第 20 条 · 列举情形之一](条文补录301.lean#L438) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 22 条 · 日数余量](条文补录001.lean#L929) · [第 23 条 · 日数余量](条文补录001.lean#L952) · [第 24 条 · 义务](行为规范001.lean#L348) · [第 25 条 · 办理依据核对](条文补录3801.lean#L26) · [第 26 条 · 日数余量](条文补录001.lean#L965) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 28 条 · 义务](行为规范001.lean#L352) · [第 29 条 · 立即办理](条文补录1201.lean#L208) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 31 条 · 义务](行为规范001.lean#L356) · [第 32 条 · 义务](行为规范001.lean#L360) · [第 33 条 · 义务](行为规范001.lean#L364) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L180) · [第 35 条 · 工作日数余量](条文补录001.lean#L978) · [第 36 条 · 义务](行为规范001.lean#L368) · [第 37 条 · 罚款区间](数值规则.lean#L164) · [第 38 条 · 罚款区间](条文补录001.lean#L993) · [第 39 条 · 罚款区间](条文补录001.lean#L1006) · [第 40 条 · 罚款区间](条文补录001.lean#L1019) · [第 41 条 · 罚款区间](条文补录001.lean#L1032) · [第 42 条 · 罚款区间](条文补录001.lean#L1045) · [第 43 条 · 罚款区间](条文补录001.lean#L1058) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 45 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 46 条 · 何时开始施行](条文补录14201.lean#L154) |
| [镇江市节约用水条例](原文/镇江市节约用水条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202208/t20220803_1191643.shtml) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L32) · [第 2 条 · 地域和事项](条文补录48101.lean#L60) · [第 3 条 · 纳入或列入事项](条文补录48101.lean#L87) · [第 4 条 · 分工和明示地域核对](条文补录48101.lean#L109) · [第 5 条 · 开展活动](条文补录48101.lean#L135) · [第 6 条 · 遵照依据核对](条文补录48101.lean#L159) · [第 7 条 · 并列行为核对](条文补录48101.lean#L196) · [第 8 条 · 应为事项正反记录核对](条文补录48101.lean#L235) · [第 9 条 · 制度运行与推行核对](条文补录48101.lean#L265) · [第 10 条 · 明示公共机构与工作事项核对](条文补录48101.lean#L289) · [第 11 条 · 分句条件义务](条文补录48101.lean#L320) · [第 12 条 · 工作日数余量](条文补录48101.lean#L358) · [第 13 条 · 并列行为核对](条文补录48101.lean#L210) · [14](镇江市节约用水条例.lean#L16) · [第 15 条 · 工作日数余量](条文补录48101.lean#L372) · [第 16 条 · 条件义务](条文补录48101.lean#L401) · [第 17 条 · 建立与健全事项](条文补录48101.lean#L425) · [第 18 条 · 条件禁止](条文补录48101.lean#L452) · [第 19 条 · 直接禁止行为](条文补录48101.lean#L477) · [第 20 条 · 分句条件义务](条文补录48101.lean#L333) · [第 21 条 · 依明示要求办理](条文补录48101.lean#L514) · [第 22 条 · 直接禁止行为](条文补录48101.lean#L490) · [第 23 条 · 政策表述与资格](条文补录48101.lean#L539) · [第 24 条 · 并列两项任务](条文补录48101.lean#L565) · [第 25 条 · 分句前提与独立禁止事项核查](条文补录48101.lean#L588) · [第 26 条 · 鼓励事项](条文补录48101.lean#L616) · [第 27 条 · 可选办理方式](条文补录48101.lean#L641) · [第 28 条 · 义务与禁止](条文补录48101.lean#L668) · [第 29 条 · 建立或设立事项](条文补录48101.lean#L692) · [第 30 条 · 遵照依据核对](条文补录48101.lean#L172) · [第 31 条 · 罚款区间](条文补录48101.lean#L717) · [第 32 条 · 罚款区间](条文补录48101.lean#L730) · [第 33 条 · 刑事责任分支](条文补录48101.lean#L755) · [第 34 条 · 何时开始施行](条文补录48101.lean#L780) |
| [镇江市金山焦山北固山南山风景名胜区保护条例](原文/镇江市金山焦山北固山南山风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L206) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L375) · [第 7 条 · 条件义务](条文补录401.lean#L301) · [第 8 条 · 义务](行为规范001.lean#L379) · [第 9 条 · 义务](行为规范001.lean#L383) · [第 10 条 · 分句条件义务](条文补录601.lean#L287) · [第 11 条 · 义务](行为规范001.lean#L387) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 13 条 · 两项禁止](条文补录601.lean#L300) · [第 14 条 · 禁止行为](条文补录001.lean#L1071) · [15](镇江市金山焦山北固山南山风景名胜区保护条例.lean#L11) · [16](镇江市金山焦山北固山南山风景名胜区保护条例.lean#L27) · [第 17 条 · 必经手续要求](条文补录3501.lean#L13) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L391) · [第 20 条 · 办理管理主体](条文补录2201.lean#L129) · [第 21 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 22 条 · 义务](行为规范001.lean#L395) · [第 23 条 · 条件义务](条文补录401.lean#L314) · [第 24 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 25 条 · 分项义务](条文补录301.lean#L457) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 27 条 · 任一情形](条文补录001.lean#L1096) · [第 28 条 · 任一情形](条文补录001.lean#L1112) · [第 29 条 · 罚款区间](条文补录001.lean#L1129) · [第 30 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 31 条 · 罚款区间](条文补录001.lean#L1149) · [第 32 条 · 罚款区间](条文补录001.lean#L1162) · [第 33 条 · 罚款区间](数值规则.lean#L177) · [第 34 条 · 责令事项核对](条文补录2601.lean#L26) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 36 条 · 何时开始施行](条文补录14201.lean#L168) |
| [镇江市长江岸线资源保护条例](原文/镇江市长江岸线资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L476) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 公示公开要求](条文补录2401.lean#L37) · [第 5 条 · 分项义务](条文补录301.lean#L492) · [第 6 条 · 义务](行为规范001.lean#L402) · [7](镇江市长江岸线资源保护条例.lean#L11) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 9 条 · 清单义务适用](条文补录2001.lean#L125) · [第 10 条 · 分句条件义务](条文补录601.lean#L313) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L139) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [18](镇江市长江岸线资源保护条例.lean#L34) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 22 条 · 条件禁止](条文补录401.lean#L327) · [第 23 条 · 条件义务](条文补录401.lean#L340) · [第 24 条 · 义务](行为规范001.lean#L406) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 27 条 · 任一情形](条文补录001.lean#L1181) · [第 28 条 · 列举情形之一](条文补录301.lean#L512) · [第 29 条 · 义务](行为规范001.lean#L410) · [第 30 条 · 义务](行为规范001.lean#L414) · [第 31 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 34 条 · 任一情形](条文补录001.lean#L1198) · [第 35 条 · 罚款区间](数值规则.lean#L190) · [第 36 条 · 罚款上限](条文补录101.lean#L309) · [第 37 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 39 条 · 何时开始施行](条文补录14201.lean#L182) |
| [镇江市非物质文化遗产项目代表性传承人条例](原文/镇江市非物质文化遗产项目代表性传承人条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L532) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 鼓励支持职责核对](条文补录2801.lean#L117) · [第 7 条 · 鼓励支持职责核对](条文补录2801.lean#L130) · [第 8 条 · 原则适用核对](条文补录3801.lean#L40) · [9](镇江市非物质文化遗产项目代表性传承人条例.lean#L11) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 14 条 · 期限余量](数值规则.lean#L203) · [第 15 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 17 条 · 数量下限](条文补录101.lean#L320) · [第 18 条 · 明示途径核对](条文补录2701.lean#L90) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 21 条 · 列举条件择一核对](条文补录4201.lean#L25) · [第 22 条 · 分项义务](条文补录301.lean#L548) · [23](镇江市非物质文化遗产项目代表性传承人条例.lean#L43) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 26 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 27 条 · 责令事项核对](条文补录2601.lean#L40) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 30 条 · 何时开始施行](条文补录14201.lean#L196) |
| [镇江香醋保护条例](原文/镇江香醋保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 职责分工事项](条文补录801.lean#L236) · [第 6 条 · 义务](行为规范001.lean#L421) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 8 条 · 分项义务](条文补录301.lean#L568) · [第 9 条 · 禁止行为](条文补录001.lean#L1214) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 11 条 · 条件义务](条文补录401.lean#L353) · [第 12 条 · 义务](行为规范001.lean#L425) · [13](镇江香醋保护条例.lean#L11) · [第 14 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 16 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 20 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 23 条 · 加强工作](条文补录1701.lean#L168) · [第 24 条 · 任一情形](条文补录001.lean#L1234) · [第 25 条 · 义务](行为规范001.lean#L429) · [第 26 条 · 工作日数余量](条文补录001.lean#L1252) · [27](镇江香醋保护条例.lean#L30) · [第 28 条 · 罚款区间](数值规则.lean#L216) · [第 29 条 · 罚款区间](条文补录001.lean#L1265) · [第 30 条 · 责令事项核对](条文补录2601.lean#L54) · [第 31 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 33 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 34 条 · 何时开始施行](条文补录14201.lean#L210) |
| [镇江市人民代表大会常务委员会关于加强跨市域轨道交通运营和执法管理若干问题的决定](原文/镇江市人民代表大会常务委员会关于加强跨市域轨道交通运营和执法管理若干问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee70afa103bb) | 待核 | [原文第 25 行](原文/镇江市人民代表大会常务委员会关于加强跨市域轨道交通运营和执法管理若干问题的决定.md?plain=1#L25) · [节选 · 车厢管理适用范围](条文节选.lean#L8) |
