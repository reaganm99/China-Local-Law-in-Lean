# 大连市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 67 件**　共归档 67 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,710 / 2,710 个可计条号，其中 2,644 条涉及具体规则，另有 66 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [大连东北亚国际物流中心建设促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869)

索引公布日 2023-11-21，施行日 2024-01-01。

> 第十二条　鼓励物流企业拓展海空航线数量，增加近洋和支线航运网络密度，开辟远洋干线，织密班列线路等陆运网络，增加运输频次，完善物流网络体系。

[第 12 条 · 物流企业及物流网络 · 查看 Lean 形式化](大连东北亚国际物流中心建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物流企业及物流网络。鼓励物流企业拓展海空航线、加密近洋与支线航运网络、开辟远洋干线、织密班列等陆运网络、增加运输频次及完善物流网络。 -/
inductive Article12Actor where
  | logisticsEnterprise
  | other
  deriving DecidableEq

inductive Article12Measure where
  | expandSeaOrAirRoutes
  | densifyShortSeaAndFeederNetwork
  | openOceanTrunkRoutes
  | densifyRailAndOtherLandNetwork
  | increaseTransportFrequency
  | improveLogisticsNetwork
  | other
  deriving DecidableEq

def article12Encouraged : Article12Actor → Article12Measure → Bool
  | .logisticsEnterprise, .expandSeaOrAirRoutes
  | .logisticsEnterprise, .densifyShortSeaAndFeederNetwork
  | .logisticsEnterprise, .openOceanTrunkRoutes
  | .logisticsEnterprise, .densifyRailAndOtherLandNetwork
  | .logisticsEnterprise, .increaseTransportFrequency
  | .logisticsEnterprise, .improveLogisticsNetwork => true
  | _, _ => false

theorem oceanTrunkRoutesEncouragedForLogisticsEnterprises :
    article12Encouraged .logisticsEnterprise .openOceanTrunkRoutes = true := rfl

example : article12Encouraged .logisticsEnterprise .increaseTransportFrequency = true := rfl
example : article12Encouraged .other .increaseTransportFrequency = false := rfl
```

</details>

> 第十五条　本市推进人工智能、物联网、大数据、云计算和区块链等技术在物流业的集成应用，鼓励物流企业加强物流核心技术和专业设备研发，依托现代信息技术发展标准化、专业化、自动化、智能化物流装备，推动智慧物流建设。

[第 15 条 · 本市物流业及物流企业 · 查看 Lean 形式化](大连东北亚国际物流中心建设促进条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市物流业及物流企业。市推进技术在物流业的集成应用并推动智慧物流建设，鼓励企业加强核心技术和专业设备研发及依托现代信息技术发展物流装备。 -/
inductive Article15Measure where
  | integrateTechnologyInLogistics
  | researchCoreTechnology
  | researchSpecializedEquipment
  | developModernInformationTechnologyBasedEquipment
  | buildSmartLogistics
  | other
  deriving DecidableEq

inductive Article15PolicyAction where
  | municipalPromotion
  | enterpriseEncouragement
  deriving DecidableEq

def article15PolicyAction : Article15Measure → Option Article15PolicyAction
  | .integrateTechnologyInLogistics | .buildSmartLogistics => some .municipalPromotion
  | .researchCoreTechnology
  | .researchSpecializedEquipment
  | .developModernInformationTechnologyBasedEquipment => some .enterpriseEncouragement
  | .other => none

theorem integrationAndResearchHaveDistinctPolicyActions :
    article15PolicyAction .integrateTechnologyInLogistics = some .municipalPromotion ∧
    article15PolicyAction .researchCoreTechnology = some .enterpriseEncouragement :=
  ⟨rfl, rfl⟩

example : article15PolicyAction .researchSpecializedEquipment = some .enterpriseEncouragement := rfl
example : article15PolicyAction .other = none := rfl
```

</details>

### [大连保税区条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e)

索引公布日 2024-04-12，施行日 2024-07-01。

> 第二条　经国务院批准设立的大连保税区（以下简称保税区）是海关监管下的综合性对外开放的特定经济区域，重点发展国际贸易、转口贸易、商品展示、信息咨询、国际中转、加工和仓储等业务。

[第 2 条 · 保税区性质及发展重点 · 查看 Lean 形式化](大连保税区条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保税区性质及发展重点。以国务院批准、海关监管及开放区域属性描述保税区，枚举明列发展重点。 -/
structure BondedZoneStatus where
  approvedByStateCouncil : Bool
  underCustomsOversight : Bool
  comprehensiveOpenSpecialEconomicArea : Bool
def hasArticle2Status (z : BondedZoneStatus) : Bool :=
  z.approvedByStateCouncil && z.underCustomsOversight && z.comprehensiveOpenSpecialEconomicArea
inductive Business where
  | internationalTrade | entrepotTrade | exhibition | informationConsulting
  | internationalTransit | processing | storage | unlisted
def namedPriority : Business → Bool
  | .unlisted => false
  | _ => true
theorem tradeAndStorageAreNamedPriorities :
    namedPriority .internationalTrade = true ∧ namedPriority .storage = true := by decide
example : hasArticle2Status ⟨true, true, true⟩ = true := by decide
example : hasArticle2Status ⟨true, false, true⟩ = false := by decide
example : namedPriority .unlisted = false := by decide
```

</details>

> 第三条　大连保税区管理委员会（以下简称管委会）依据授权或者委托履行保税区开发建设、产业发展、投资促进等相关经济管理和服务职责。管委会实行企业化管理、市场化运作，不以营利为目的。
> 除依法应当由市人民政府管理或者需要全市统筹的重大事项外，市人民政府及其有关部门应当依法依规将与保税区相关的市级管理权限授权或者委托管委会行使，具体事项由市人民政府规定，向社会公布并实行动态调整。
> 除法律、行政法规规定实行垂直领导的以外，市人民政府相关部门不在保税区设立派出机构。

[第 3 条 · 第二款 · 查看 Lean 形式化](大连保税区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。相关市级权限依法依规授权或委托，依法由市政府管理及需要全市统筹的重大事项除外 -/
def delegationRequired (zoneRelated cityLevel lawful cityGovernmentReserved
    majorCitywideCoordination : Bool) : Bool :=
  zoneRelated && cityLevel && lawful && !(cityGovernmentReserved || majorCitywideCoordination)

theorem reservedPowerExcluded (related level lawful reserved coordinated : Bool)
    (h : reserved = true ∨ coordinated = true) :
    delegationRequired related level lawful reserved coordinated = false := by
  rcases h with h | h <;> simp [delegationRequired, h]

example : delegationRequired true true true false false = true := by decide
example : delegationRequired true true true false true = false := by decide
```

</details>

> 第八条　保税区实施商事主体登记确认制。登记机关根据申请人的申请，依法通过登记确认商事主体资格和一般经营资格，签发营业执照，并予以公示。

[第 8 条 · 登记确认 · 查看 Lean 形式化](大连保税区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记确认。登记机关依申请依法登记，确认主体资格和一般经营资格，并发照和公示 -/
inductive RegistrationEffect where
  | confirmEntity | confirmGeneralOperations | issueLicense | publish
  deriving DecidableEq

def registrationEffects (applied lawful : Bool) : List RegistrationEffect :=
  if applied && lawful then [.confirmEntity, .confirmGeneralOperations, .issueLicense, .publish]
  else []

theorem eligibleApplicationHasAllEffects (effect : RegistrationEffect) :
    effect ∈ registrationEffects true true := by
  cases effect <;> decide

example : RegistrationEffect.publish ∈ registrationEffects true true := by decide
example : RegistrationEffect.issueLicense ∉ registrationEffects false true := by decide
example : RegistrationEffect.confirmGeneralOperations ∉ registrationEffects true false := by decide
```

</details>

> 第十二条　进出保税区的交通运输工具、货物及其外包装、集装箱、物品以及保税区内企业，应当依法接受海关监管。

[第 12 条 · 海关监管适用范围 · 查看 Lean 形式化](大连保税区条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海关监管适用范围。列举对象进出保税区，或企业位于区内时，应依法接受海关监管 -/
inductive CustomsSubject where
  | vehicle | goods | packaging | container | article | enterprise | other

def customsDuty (subject : CustomsSubject) (crossesBoundary inZone : Bool) : Bool :=
  match subject with
  | .vehicle | .goods | .packaging | .container | .article => crossesBoundary
  | .enterprise => inZone
  | .other => false

theorem vehicleCrossingTriggersSupervision (inside : Bool) :
    customsDuty .vehicle true inside = true := by rfl

example : customsDuty .enterprise false true = true := by decide
example : customsDuty .enterprise true false = false := by decide
example : customsDuty .container false true = false := by decide
```

</details>

> 第二十条　管委会应当推进中国（辽宁）自由贸易试验区大连片区建设发展任务在保税区有效落实。
> 经综合评估后，保税区可以率先复制推广中国（辽宁）自由贸易试验区其他片区以及国内其他自由贸易试验区的改革试点经验。

[第 20 条 · 第二款 · 查看 Lean 形式化](大连保税区条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。综合评估后，可以率先复制推广其他指定范围自贸试验区的改革试点经验 -/
inductive PilotSource where
  | otherLiaoningArea | otherDomesticPilotZone | outsideSpecifiedScope

def pilotReplicationPermitted (source : PilotSource)
    (reformPilotExperience assessmentCompleted : Bool) : Bool :=
  match source with
  | .otherLiaoningArea | .otherDomesticPilotZone => reformPilotExperience && assessmentCompleted
  | .outsideSpecifiedScope => false

theorem assessmentRequiredForPilotReplication (source : PilotSource) (experience : Bool) :
    pilotReplicationPermitted source experience false = false := by
  cases source <;> simp [pilotReplicationPermitted]

example : pilotReplicationPermitted .otherDomesticPilotZone true true = true := by decide
example : pilotReplicationPermitted .otherLiaoningArea true false = false := by decide
example : pilotReplicationPermitted .outsideSpecifiedScope true true = false := by decide
```

</details>

### [大连区域性金融中心建设促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11)

国家库快照版本 4028abcc612777930161281dc6255f11。

> 第十一条　规划、国土房屋主管部门及相关区（市）县人民政府应当根据城市总体规划，结合大连区域性金融中心建设规划，在组织编制控制性详细规划、年度建设用地供应计划时，保障金融功能区建设用地。

[第 11 条 · 规划和土地供应编制 · 查看 Lean 形式化](大连区域性金融中心建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划和土地供应编制。指定部门和相关政府编制两类规划时，应结合两项规划保障金融功能区建设用地 -/
inductive PlanningOffice where
  | planning | landAndHousing | relatedDistrictGovernment | other
  deriving DecidableEq

inductive PlanningDocument where
  | regulatoryDetailedPlan | annualLandSupplyPlan | other
  deriving DecidableEq

def financialLandPlanningApplies (office : PlanningOffice) (document : PlanningDocument) : Prop :=
  office ≠ .other ∧ document ≠ .other

def financialLandPlanningCompliant
    (overallPlanConsidered centerPlanIntegrated landReserved : Bool) : Prop :=
  overallPlanConsidered = true ∧ centerPlanIntegrated = true ∧ landReserved = true

theorem landPlanningRequiresBothPlans (overallPlanConsidered landReserved : Bool) :
    ¬ financialLandPlanningCompliant overallPlanConsidered false landReserved := by
  intro compliance
  cases compliance.2.1

example : financialLandPlanningApplies .landAndHousing .annualLandSupplyPlan ∧
    financialLandPlanningCompliant true true true := by
  unfold financialLandPlanningApplies financialLandPlanningCompliant
  decide

example : ¬ financialLandPlanningApplies .planning .other := by
  unfold financialLandPlanningApplies
  decide
```

</details>

> 第十三条　本市依托大连商品交易所，重点发展期货市场，建设亚洲重要的期货交易中心。
> 市人民政府对引进期货交易主体、新品种研发与创新、引进与培养期货人才、开展期货国际交流与合作、建设期货后援基地、发展期货教育培训和研究机构等给予奖励。

[第 13 条 · 第二款列举的两类奖励事项 · 查看 Lean 形式化](大连区域性金融中心建设促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款列举的两类奖励事项。引进期货交易主体与发展期货教育培训和研究机构分别属于列举的奖励事项 -/
def selectedFuturesRewardGround
    (introducesTradingEntity developsEducationTrainingAndResearchInstitutions : Bool) : Prop :=
  introducesTradingEntity = true ∨ developsEducationTrainingAndResearchInstitutions = true

theorem futuresInstitutionDevelopmentIndependentlyListed :
    selectedFuturesRewardGround false true := Or.inr rfl

example : selectedFuturesRewardGround true false := Or.inl rfl

example : ¬ selectedFuturesRewardGround false false := by
  unfold selectedFuturesRewardGround
  decide
```

</details>

### [大连太平湾合作创新区条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722)

索引公布日 2023-05-30，施行日 2023-07-01。

> 第四条　合作创新区采取政企合作、管委会+公司的综合开发建设和运营模式，开发期限、具体运营模式以及收益分配由合作创新区相关合作方协商议定。

[第 4 条 · 合作方协商事项 · 查看 Lean 形式化](大连太平湾合作创新区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合作方协商事项。合作方协商议定开发期限、具体运营模式及收益分配 -/
def cooperationTermsAgreed (developmentTerm operatingModel revenueAllocation : Bool) : Prop :=
  developmentTerm = true ∧ operatingModel = true ∧ revenueAllocation = true

theorem negotiationRequiresRevenueAllocation (developmentTerm operatingModel : Bool) :
    ¬ cooperationTermsAgreed developmentTerm operatingModel false := by
  intro agreed
  cases agreed.2.2

example : cooperationTermsAgreed true true true := by
  unfold cooperationTermsAgreed
  decide

example : ¬ cooperationTermsAgreed false true true := by
  unfold cooperationTermsAgreed
  decide
```

</details>

> 第九条　管委会依据市人民政府授权享有一级财政管理权限，并建立健全财政管理制度。

[第 9 条 · 管委会一级财政管理权限和制度 · 查看 Lean 形式化](大连太平湾合作创新区条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会一级财政管理权限和制度。管委会依据市政府授权行使一级财政管理权限，并健全财政管理制度 -/
def innovationZoneFiscalAuthority (managementCommittee municipalAuthorization fiscalManagementSystem : Bool) : Bool :=
  managementCommittee && municipalAuthorization && fiscalManagementSystem

theorem innovationZoneFiscalAuthorityBoundary :
    innovationZoneFiscalAuthority true true true = true ∧ innovationZoneFiscalAuthority true true false = false := by decide

example : innovationZoneFiscalAuthority true true true = true := by decide
example : innovationZoneFiscalAuthority true true false = false := by decide
```

</details>

> 第二十三条　市人民政府及其有关部门根据具体立项，负责投资建设跨合作创新区或者区外延伸至合作创新区的公共基础设施。

[第 23 条 · 跨区或者区外延伸的公共基础设施 · 查看 Lean 形式化](大连太平湾合作创新区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区或者区外延伸的公共基础设施。市政府及其有关部门根据具体立项负责投资建设两类公共基础设施 -/
def publicInfrastructureInvestmentApplies
    (specificProject publicInfrastructure crossesZone extendsFromOutside : Bool) : Prop :=
  specificProject = true ∧ publicInfrastructure = true ∧
    (crossesZone = true ∨ extendsFromOutside = true)

theorem outwardOriginPublicProjectCovered (crossesZone : Bool) :
    publicInfrastructureInvestmentApplies true true crossesZone true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : publicInfrastructureInvestmentApplies true true true false :=
  ⟨rfl, rfl, Or.inl rfl⟩

example : ¬ publicInfrastructureInvestmentApplies true true false false := by
  unfold publicInfrastructureInvestmentApplies
  decide
```

</details>

### [大连市不可移动文物保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951)

国家库快照版本 4028abcc61277793016127f8afb83951。

> 第十三条　文物主管部门确需划定申报单位保护范围的，应当商土地、规划、城建、房产等主管部门同意后报本级人民政府批准，划定申报单位的保护范围，设立保护标志，指定保护管理责任人，并向社会公布。
> 在申报单位的保护范围内，不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊需要在申报单位保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证申报单位的安全，其保护措施应当经公布申报单位的文物主管部门会同同级土地、规划、建设、房产、城建等主管部门进行方案论证后，报同级人民政府批准。

[第 13 条 · 第一款 · 查看 Lean 形式化](大连市不可移动文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。确需划定时先取得相关主管部门同意，再报本级人民政府批准 -/
def DesignationReady (needed agencyConsent governmentApproval : Prop) : Prop :=
  needed ∧ agencyConsent ∧ governmentApproval

theorem designationPrerequisites (needed agencyConsent governmentApproval : Prop) :
    DesignationReady needed agencyConsent governmentApproval ↔
      (needed ∧ agencyConsent) ∧ governmentApproval := by
  constructor
  · rintro ⟨hn, hc, ha⟩
    exact ⟨⟨hn, hc⟩, ha⟩
  · rintro ⟨⟨hn, hc⟩, ha⟩
    exact ⟨hn, hc, ha⟩

example : DesignationReady True True True := ⟨trivial, trivial, trivial⟩
example : ¬ DesignationReady True False True := fun h => h.2.1
```

</details>

> 第十六条　申报单位有效期到期或者文物保护单位核定机关就申报单位是否核定为文物保护单位作出结论的，申报单位的资格、保护范围、建设控制地带随即取消，并由文物主管部门向社会公布。

[第 16 条 · 申报单位资格及相关保护区取消的触发条件 · 查看 Lean 形式化](大连市不可移动文物保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申报单位资格及相关保护区取消的触发条件。有效期到期或核定机关作出是否核定的结论，均触发取消 -/
def CancellationTriggered (expired decisionIssued : Prop) : Prop :=
  expired ∨ decisionIssued

theorem cancellationOnDetermination (expired decisionIssued : Prop)
    (issued : decisionIssued) : CancellationTriggered expired decisionIssued :=
  Or.inr issued

example : CancellationTriggered True False := Or.inl trivial
example : ¬ CancellationTriggered False False := fun h => h.elim id id
```

</details>

### [大连市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012)

索引公布日 2025-04-09，施行日 2025-05-01。

> 第五十五条　列入常务委员会会议议程的地方性法规案，在下列重要立法事项上有较大争议的，可以进行第三方评估：
> （一）立法的调整范围；
> （二）主要制度和重要规范的必要性、可行性；
> （三）对公民、法人和其他组织权利义务关系做出重大调整；
> （四）重要概念的含义；
> （五）其他有较大争议的事项。

[第 55 条 · 第三方评估的适用条件 · 查看 Lean 形式化](大连市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三方评估的适用条件。已列入常委会会议议程的法规案，在重要立法事项上有较大争议时，可以评估 -/
def AssessmentPermitted (listed substantialDisputeOnImportantMatter : Prop) : Prop :=
  listed ∧ substantialDisputeOnImportantMatter

theorem assessmentOfListedBill (listed substantialDisputeOnImportantMatter : Prop)
    (onAgenda : listed) :
    AssessmentPermitted listed substantialDisputeOnImportantMatter ↔
      substantialDisputeOnImportantMatter :=
  ⟨fun h => h.2, fun dispute => ⟨onAgenda, dispute⟩⟩

example : AssessmentPermitted True True := ⟨trivial, trivial⟩
example : ¬ AssessmentPermitted False True := fun h => h.1
```

</details>

> 第七十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以依照本条例规定的立法程序重新提出。其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 76 条 · 未获通过的地方性法规案重新提出及市人民代表大会审议 · 查看 Lean 形式化](大连市人民代表大会及其常务委员会立法条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过的地方性法规案重新提出及市人民代表大会审议。未获通过且提案人认为必须制定时可以依程序重提，原由市人民代表大会表决未获通过的，应提请该大会审议决定 -/
def ResubmissionPermitted (failedPlenaryVote sponsorDeemsNecessary : Prop) : Prop :=
  failedPlenaryVote ∧ sponsorDeemsNecessary

def CongressReviewRequired (permitted failedAtCongress : Prop) : Prop :=
  permitted ∧ failedAtCongress

theorem congressReviewOnResubmission (failed necessary failedAtCongress : Prop)
    (permitted : ResubmissionPermitted failed necessary) :
    CongressReviewRequired (ResubmissionPermitted failed necessary) failedAtCongress ↔
      failedAtCongress :=
  ⟨fun h => h.2, fun atCongress => ⟨permitted, atCongress⟩⟩

example : CongressReviewRequired (ResubmissionPermitted True True) True :=
  ⟨⟨trivial, trivial⟩, trivial⟩
example : ¬ CongressReviewRequired (ResubmissionPermitted True True) False := fun h => h.2
```

</details>

### [大连市人民代表大会常务委员会讨论、决定重大事项的规定](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d)

索引公布日 2019-10-22，施行日 2020-01-01。

> 第十八条　市人大常委会主任会议提出重大事项议案或者报告的，由主任会议委托有关人员在市人大常委会会议上作出说明，回答市人大常委会组成人员的询问。
> 市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院提出重大事项议案或者报告的，由其负责人在市人大常委会会议上作出说明，回答市人大常委会组成人员的询问。
> 市人大常委会组成人员联名提出重大事项议案的，由议案联名人推举其中一人在市人大常委会会议上作出说明，回答市人大常委会组成人员的询问。

[第 18 条 · 三类提案主体的说明程序 · 查看 Lean 形式化](大连市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类提案主体的说明程序。主任会议委托有关人员，机构由负责人说明，联名人推举其中一人 -/
inductive ProposalOrigin where
  | chairMeeting | listedInstitution | jointSponsors

inductive Presenter where
  | commissioned | institutionalHead | electedCoSponsor
  deriving DecidableEq

def presenterFor : ProposalOrigin → Presenter
  | .chairMeeting => .commissioned
  | .listedInstitution => .institutionalHead
  | .jointSponsors => .electedCoSponsor

theorem jointSponsorsSelectPresenter :
    presenterFor .jointSponsors = .electedCoSponsor := rfl

example : presenterFor .chairMeeting = .commissioned := by decide
example : presenterFor .jointSponsors ≠ .institutionalHead := by decide
```

</details>

> 第二十一条　违反本规定，有下列情形之一的，市人大常委会组成人员可以依法提出询问、质询；必要时，市人大常委会可以依法组织关于特定问题的调查委员会进行调查。
> （一）有本规定第二十条第一项规定的情形，且未在市人大常委会责成改正的期限内予以改正的；
> （二）对市人大常委会提出的重大事项的审议意见未予研究处理的；
> （三）对市人大常委会作出的有关重大事项的决定、决议未予执行的；
> （四）对市人大常委会作出的有关重大事项的决定、决议执行不力造成严重后果的。
> 对违反本规定的相关责任人员，由有关机关依法追究责任。

[第 21 条 · 第一至四项询问质询触发条件 · 查看 Lean 形式化](大连市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至四项询问质询触发条件。第一项须逾责令改正期限仍未改正，第四项须有严重后果 -/
def inquiryGround (article20First overdueUncorrected opinionUnaddressed
    decisionUnexecuted poorExecution seriousConsequence : Bool) : Bool :=
  (article20First && overdueUncorrected) || opinionUnaddressed ||
    decisionUnexecuted || (poorExecution && seriousConsequence)

theorem firstGroundNeedsMissedDeadline (overdueUncorrected : Bool) :
    inquiryGround true overdueUncorrected false false false false = overdueUncorrected := by
  cases overdueUncorrected <;> rfl

example : inquiryGround true true false false false false = true := by decide
example : inquiryGround false false false false true false = false := by decide
```

</details>

### [大连市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57)

索引公布日 2024-04-12，施行日 2024-04-12。

> 第四十九条　市人民代表大会会议选举的具体办法，由主席团提出，交由各代表团讨论，大会全体会议通过。

[第 49 条 · 会议选举具体办法的制定程序 · 查看 Lean 形式化](大连市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议选举具体办法的制定程序。主席团提出后各代表团讨论，最后由大会全体会议通过 -/
inductive MethodStep where
  | submitByPresidium | discussByDelegations | adoptInPlenary
  deriving DecidableEq

def followsMethodProcedure (steps : List MethodStep) : Bool :=
  decide (steps = [.submitByPresidium, .discussByDelegations, .adoptInPlenary])

theorem discussionAloneInsufficient :
    followsMethodProcedure [.submitByPresidium, .discussByDelegations] = false := by decide

example : followsMethodProcedure [.submitByPresidium, .discussByDelegations, .adoptInPlenary] = true := by decide
example : followsMethodProcedure [.discussByDelegations, .submitByPresidium, .adoptInPlenary] = false := by decide
```

</details>

> 第五十一条　市人民代表大会会议期间，市人民代表大会常务委员会组成人员、专门委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长提出辞职的，由大会主席团将其辞职请求交由各代表团审议后，提请大会全体会议决定是否接受辞职；大会闭会期间提出辞职的，由市人民代表大会常务委员会决定是否接受辞职，市人民代表大会常务委员会决定接受辞职后，报市人民代表大会备案。市人民检察院检察长的辞职，须报经省人民检察院检察长提请省人民代表大会常务委员会批准。

[第 51 条 · 列举职务的辞职决定程序及市检察长批准条件 · 查看 Lean 形式化](大连市人民代表大会议事规则.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举职务的辞职决定程序及市检察长批准条件。开会时经各代表团审议后全体会议决定，闭会时由市人大常委会决定，接受后报大会备案，市检察长另须履行省级报批 -/
inductive ResignationStep where
  | presidiumRefersToDelegations | plenaryDecides | standingCommitteeDecides
  | fileWithAssembly | provincialChiefRequestsApproval
  deriving DecidableEq

def resignationSteps (inSession accepted chiefProcurator : Bool) : List ResignationStep :=
  (if inSession then [.presidiumRefersToDelegations, .plenaryDecides]
   else [.standingCommitteeDecides] ++ (if accepted then [.fileWithAssembly] else [])) ++
  (if accepted && chiefProcurator then [.provincialChiefRequestsApproval] else [])

theorem chiefProcuratorRequiresAdditionalApproval :
    resignationSteps false true true =
      [.standingCommitteeDecides, .fileWithAssembly, .provincialChiefRequestsApproval] := rfl

example : resignationSteps true true false = [.presidiumRefersToDelegations, .plenaryDecides] := by decide
example : resignationSteps false false false ≠ [.standingCommitteeDecides, .fileWithAssembly] := by decide
```

</details>

### [大连市住房公积金管理若干规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa)

国家库快照版本 4028abcc6127779301612802180543aa。

> 第七条　按照本市最低工资标准领取工资的职工，职工本人可以免予缴存住房公积金，其所在单位应当以当地最低工资标准为月工资基数，按照规定的比例为职工缴存住房公积金。

[第 7 条 · 最低工资职工的本人免缴与单位缴存 · 查看 Lean 形式化](大连市住房公积金管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 最低工资职工的本人免缴与单位缴存。员工按照本市最低工资标准领薪时本人可免缴，单位仍以当地最低工资为月工资基数按规定比例缴存 -/
def minimumWageTreatment (wage minimumWage : Nat) : Bool × Option Nat :=
  if wage = minimumWage then (true, some minimumWage) else (false, none)

theorem minimumWageExemptionPreservesEmployerBase (minimumWage : Nat) :
    minimumWageTreatment minimumWage minimumWage = (true, some minimumWage) := by
  simp [minimumWageTreatment]

example : minimumWageTreatment 2100 2100 = (true, some 2100) := by decide
example : minimumWageTreatment 2200 2100 = (false, none) := by decide
```

</details>

> 第二十六条　挪用住房公积金的，按照国家有关规定追回挪用的住房公积金，没收违法所得；对挪用或者批准挪用住房公积金的负责人和其他责任人员，构成犯罪的，依法追究刑事责任，尚不够刑事处罚的，依法给予降级或者撤职的行政处分。

[第 26 条 · 挪用或批准挪用责任人员的责任分支 · 查看 Lean 形式化](大连市住房公积金管理若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 挪用或批准挪用责任人员的责任分支。负责或其他责任人员构成犯罪时依法追究刑事责任，尚不够刑事处罚时依法给予降级或撤职 -/
inductive FundResponsibility where
  | criminal | demotionOrRemoval
  deriving DecidableEq

def fundResponsibility (personResponsible diversion approval criminalThreshold : Bool) :
    Option FundResponsibility :=
  if personResponsible && (diversion || approval) then
    if criminalThreshold then some .criminal else some .demotionOrRemoval
  else none

theorem responsibleApproverBelowCriminalThreshold :
    fundResponsibility true false true false = some .demotionOrRemoval := rfl

example : fundResponsibility true true false true = some .criminal := by decide
example : fundResponsibility false false true false = none := by decide
```

</details>

### [大连市体育经营活动管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197)

索引公布日 2021-06-10，施行日 2021-06-10。

> 第三条　本条例所称的体育经营活动是指以营利为目的的下列经营活动：
> 以体育项目为内容的体育竞赛、表演、健身、康复、娱乐和技术培训；
> 体育彩票、广告、商业赞助、信息咨询和经纪；
> 体育场馆和其他体育专营活动场所的经营活动；
> 使用体育组织名义、体育专用标志等进行的经营活动；
> 其他体育经营活动。
> 前款所指体育项目分为高危险性体育项目和一般性体育项目。
> 高危险性体育项目是指国家公布的高危险性体育项目目录中的项目。
> 一般性体育项目是指除高危险性体育项目以外的其他体育项目，具体范围由市体育主管部门公布。

[第 3 条 · 第二至第四款体育项目分类 · 查看 Lean 形式化](大连市体育经营活动管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二至第四款体育项目分类。以列入国家公布的高危险性体育项目目录为分类条件；输入已经确定为本条所指体育项目 -/
def isOrdinarySport (listedInNationalHighRiskCatalog : Bool) : Bool :=
  !listedInNationalHighRiskCatalog

theorem ordinarySportIffNotListed (listed : Bool) :
    isOrdinarySport listed = true ↔ listed = false := by
  cases listed <;> decide

example : isOrdinarySport false = true := by decide
example : isOrdinarySport true = false := by decide
```

</details>

> 第六条　经营高危险性体育项目，应当具备下列条件：
> 相关体育设施符合国家标准；
> 具有达到规定数量、取得国家职业资格证书的社会体育指导人员和救助人员；
> 具有安全生产岗位责任制、安全操作规程、突发事件应急预案、体育设施、设备、器材安全检查制度等安全保障制度和措施；
> 法律、法规规定的其他条件。

[第 6 条 · 高危险性体育项目经营的条件 · 查看 Lean 形式化](大连市体育经营活动管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高危险性体育项目经营的条件。设施、指导人员及救助人员、安全保障、其他法定条件均须满足 -/
def satisfiesHighRiskOperatingConditions
    (facilitiesMeetNationalStandards qualifiedInstructorsInRequiredNumber
      qualifiedRescuersInRequiredNumber adequateSafetySystemsAndMeasures
      otherLegalConditionsMet : Bool) : Bool :=
  facilitiesMeetNationalStandards && qualifiedInstructorsInRequiredNumber &&
    qualifiedRescuersInRequiredNumber && adequateSafetySystemsAndMeasures &&
    otherLegalConditionsMet

theorem noEligibilityWithoutQualifiedRescuers (facilities instructors safety other : Bool) :
    satisfiesHighRiskOperatingConditions facilities instructors false safety other = false := by
  simp [satisfiesHighRiskOperatingConditions]

example : satisfiesHighRiskOperatingConditions true true true true true = true := by decide
example : satisfiesHighRiskOperatingConditions true true true false true = false := by decide
```

</details>

### [大连市供水用水条例](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5)

索引公布日 2021-06-10，施行日 2021-06-10。

> 第十五条　禁止下列损害公共供水设施或者影响公共供水设施使用功能的行为：
> 擅自改装、拆除或者迁移供水设施；
> 擅自启闭供水阀门；
> 盗窃、占压供水井盖、阀门、管道；
> 损坏供水水井、净配水厂、输配水管道及附属设施、加压泵站及输、变、配电设施和机泵设备；
> 依附供水设施搭建棚厦、修建构筑物；
> 在供水管道两侧一点五米范围内堆放物料或者进行建设、挖坑取土、植树、倾倒垃圾、架杆、钻探；
> 违反工程管线综合规划规范铺设管线；
> 其他损害供水设施或者影响其使用功能的行为。

[第 15 条 · 公共供水设施的擅自处分禁令 · 查看 Lean 形式化](大连市供水用水条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共供水设施的擅自处分禁令。未经授权改装拆除迁移公共供水设施禁止 -/
def unauthorizedPublicWaterFacilityAlteration (publicWaterSupplyFacility authorized modification removal relocation : Bool) : Bool :=
  publicWaterSupplyFacility && !authorized && (modification || removal || relocation)

theorem unauthorizedPublicWaterFacilityAlterationBoundary :
    unauthorizedPublicWaterFacilityAlteration true false true true true = true ∧ unauthorizedPublicWaterFacilityAlteration true true true true true = false := by decide

example : unauthorizedPublicWaterFacilityAlteration true false true true true = true := by decide
example : unauthorizedPublicWaterFacilityAlteration true true true true true = false := by decide
```

</details>

> 第二十一条　供水企业应当每六个月通过新闻媒体向社会发布一次公共供水公告，公告内容应当包括公共供水水质综合合格率、管网压力合格率以及其他需要公告的事项等。

[第 21 条 · 公共供水公告的发布周期、方式和内容 · 查看 Lean 形式化](大连市供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共供水公告的发布周期、方式和内容。按外部核实的每个六个月周期，在供水企业的公告中查找一份发布方式和内容均完整的记录。
只核对是否达到一次的要求，额外发布不消除已满足的记录。不同公告的内容不能拼成一份。
-/
structure Announcement where
  viaNewsMedia : Bool
  toPublic : Bool
  hasWaterQualityRate : Bool
  hasNetworkPressureRate : Bool
  hasOtherRequiredMatters : Bool

def Announcement.complete (notice : Announcement) : Bool :=
  notice.viaNewsMedia && notice.toPublic && notice.hasWaterQualityRate &&
    notice.hasNetworkPressureRate && notice.hasOtherRequiredMatters

def satisfiesWaterAnnouncementRule (noticesInSixMonths : List Announcement) : Bool :=
  noticesInSixMonths.any Announcement.complete

theorem announcementRequiresPressureRate (entries : List Announcement)
    (h : satisfiesWaterAnnouncementRule entries = true) :
    ∃ a ∈ entries, a.complete = true ∧ a.hasNetworkPressureRate = true := by
  obtain ⟨a, ha, good⟩ := List.any_eq_true.mp h
  refine ⟨a, ha, good, ?_⟩
  simp only [Announcement.complete, Bool.and_eq_true] at good
  exact good.1.2

example : satisfiesWaterAnnouncementRule [] = false := by decide
example : satisfiesWaterAnnouncementRule [⟨true, true, true, true, true⟩] = true := by decide
example : satisfiesWaterAnnouncementRule [⟨true, true, true, false, true⟩,
    ⟨true, true, false, true, true⟩] = false := by decide
example : satisfiesWaterAnnouncementRule [⟨true, true, true, true, true⟩,
    ⟨true, true, true, true, true⟩] = true := by decide
example : satisfiesWaterAnnouncementRule [⟨false, true, true, true, true⟩] = false := by decide
```

</details>

> 第四十六条　供水企业或者二次供水设施管理人有下列情形之一的，由供水用水主管部门责令限期改正；对直接负责的主管人员和其他直接责任人依法给予处分：
> 违反第十七条规定，未按照规定对供水设施进行巡查和维护的；
> 违反第二十一条规定，未按照规定向社会发布公共供水公告的；
> 违反第二十三条规定，二次供水设施的管理人未建立相应清洗消毒制度，未按照规定对蓄水池等设施进行清洗消毒和维护，未按照规定对水质进行检测并向用户公布检测结果的；
> 违反第三十五条第二款规定，未按照规定抄录水表并向用户发送水费交纳通知书的；
> 违反第四十四条规定，未在规定时间内处理投诉、举报信息，并向供水用水主管部门报告处理情况，以及不执行供水用水主管部门处理意见的。

[第 46 条 · 第二项关于未按规定公告的处理 · 查看 Lean 形式化](大连市供水用水条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项关于未按规定公告的处理。供水企业或二次供水设施管理人违反第二十一条规定时，由供水用水主管部门责令限期改正；处分事项未编码 -/
def correctionForAnnouncement
    (isWaterSupplier isSecondaryWaterFacilityManager violatesArticle21 : Bool) : Bool :=
  (isWaterSupplier || isSecondaryWaterFacilityManager) && violatesArticle21

theorem correctionForAnnouncementIffCoveredViolation (supplier manager violation : Bool) :
    correctionForAnnouncement supplier manager violation = true ↔
      (supplier = true ∨ manager = true) ∧ violation = true := by
  cases supplier <;> cases manager <;> cases violation <;> decide

example : correctionForAnnouncement true false true = true := by decide
example : correctionForAnnouncement false false true = false := by decide
example : correctionForAnnouncement true false false = false := by decide
```

</details>

### [大连市供热用热条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8)

2024年8月23日大连市人大常委会通过修改决定，9月24日辽宁省人大常委会批准，第三次修正。

> 第二十三条　供热用热期自当年十一月五日至次年四月五日。遇到异常低温天气，市人民政府可以根据气象变化情况，决定提前供热或者延长供热时间，并给予供热单位相应补偿。
> 供热用热期全天室内温度，居民用户卧室、客厅不得低于十八摄氏度，其他有用热设施的房间不得低于十六摄氏度；非居民用户（不含工业建筑）不得低于十六摄氏度。
> 对供热用热期限、温度有特殊要求的，由供热用热双方在合同中约定。

[第 23 条 · 第二款（居民用户） · 查看 Lean 形式化](大连市供热用热条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Room where
  | bedroom | livingRoom | otherHeated

def minimum : Room → Int
  | .bedroom | .livingRoom => 180
  | .otherHeated => 160

def meets (room : Room) (tenths : Int) : Prop :=
  minimum room ≤ tenths

theorem other_only_iff (t : Int) :
    (meets .otherHeated t ∧ ¬ meets .bedroom t ∧ ¬ meets .livingRoom t) ↔
      160 ≤ t ∧ t < 180 := by
  simp [meets, minimum]

example : ¬ meets .otherHeated 159 ∧ meets .otherHeated 160 := by
  simp [meets, minimum]
example : ¬ meets .bedroom 179 ∧ meets .livingRoom 180 := by
  simp [meets, minimum]
```

</details>

### [大连市促进科技中介服务发展条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3)

索引公布日 2006-09-28，施行日 2007-01-01。

> 第十七条　科技中介服务费的支付，可以一次或者分期摊入成本，其中属于事业单位的可以在事业费支出中列支。

[第 17 条 · 科技中介服务费的允许列支方式 · 查看 Lean 形式化](大连市促进科技中介服务发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技中介服务费的允许列支方式。可以一次或分期摊入成本，事业单位还可在事业费支出中列支 -/
inductive IntermediaryFeeAccounting
  | costOneTime
  | costInInstallments
  | institutionalExpenditure

def feeAccountingAllowed (isPublicInstitution : Bool) :
    IntermediaryFeeAccounting → Bool
  | .costOneTime => true
  | .costInInstallments => true
  | .institutionalExpenditure => isPublicInstitution

theorem institutionalExpenditureIffPublicInstitution (institution : Bool) :
    feeAccountingAllowed institution .institutionalExpenditure = true ↔
      institution = true := by
  rfl

example : feeAccountingAllowed true .institutionalExpenditure = true := by decide
example : feeAccountingAllowed false .institutionalExpenditure = false := by decide
example : feeAccountingAllowed false .costInInstallments = true := by decide
```

</details>

> 第二十三条　在促进科技中介服务发展和科技中介服务中做出突出贡献的单位和个人，由政府或者科技行政部门给予奖励。\

[第 23 条 · 突出贡献的奖励 · 查看 Lean 形式化](大连市促进科技中介服务发展条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出贡献的奖励。单位或个人在发展或服务中作出突出贡献时，由政府或科技行政部门给予奖励 -/
def technologyServiceAward (outstandingContribution governmentAwards
    scienceAndTechnologyDepartmentAwards : Bool) : Bool :=
  outstandingContribution && (governmentAwards || scienceAndTechnologyDepartmentAwards)

theorem awardFromDesignatedAuthorityRequiresContribution (contribution gov department : Bool)
    (awarded : technologyServiceAward contribution gov department = true) :
    contribution = true := by
  cases contribution
  · simp [technologyServiceAward] at awarded
  · rfl

example : technologyServiceAward true false true = true := by decide
example : technologyServiceAward false true false = false := by decide
```

</details>

### [大连市劳动和社会保险监察条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0)

国家库快照版本 4028abcc61277793016127fa0f8b3ad0。

> 第十一条　劳动保障监察机构实施检查，应有两名以上监察人员共同进行。检查时应出示执法证件，告知检查的内容、要求和方法并填写检查登记表。涉及被检查单位商业秘密以及举报人要求保密的内容，应当给予保密。

[第 11 条 · 第一、二句的检查程序 · 查看 Lean 形式化](大连市劳动和社会保险监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二句的检查程序。共同检查人数不得少于二人，并须出示证件、告知检查内容要求方法、填写检查登记表 -/
def InspectionStepsComplete (inspectors: Nat) (credentialsShown contentExplained
    requirementsExplained methodsExplained formCompleted : Bool) : Prop :=
  2 ≤ inspectors ∧ credentialsShown = true ∧ contentExplained = true ∧
    requirementsExplained = true ∧ methodsExplained = true ∧ formCompleted = true

theorem inspection_requires_credentials {inspectors : Nat} {content requirements methods form : Bool} :
    ¬ InspectionStepsComplete inspectors false content requirements methods form := by
  simp [InspectionStepsComplete]

example : InspectionStepsComplete 2 true true true true true := by
  simp [InspectionStepsComplete]

example : ¬ InspectionStepsComplete 1 true true true true true := by
  simp [InspectionStepsComplete]
```

</details>

> 第十四条　劳动保障监察机构在检查中或接到投诉、举报，发现用人单位存在违反劳动和社会保险法律、法规行为，需依法追究的，除劳动仲裁机构已受理的案件外，应登记立案。

[第 14 条 · 劳动保障监察登记立案及仲裁例外 · 查看 Lean 形式化](大连市劳动和社会保险监察条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动保障监察登记立案及仲裁例外。检查、投诉或举报发现依法需追究的用人单位违法行为时，排除劳动仲裁机构已经受理的案件 -/
def MustRegister (duringInspection complaintOrReport employerViolation
    requiresProceedings arbitrationAccepted : Bool) : Prop :=
  (duringInspection = true ∨ complaintOrReport = true) ∧ employerViolation = true ∧
    requiresProceedings = true ∧ arbitrationAccepted = false

theorem accepted_arbitration_excludes_registration
    (inspection complaint violation proceedings : Bool) :
    ¬ MustRegister inspection complaint violation proceedings true := by
  simp [MustRegister]

example : MustRegister false true true true false := by
  simp [MustRegister]

example : ¬ MustRegister true false true false false := by
  simp [MustRegister]
```

</details>

### [大连市医疗卫生设施规划建设条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732)

索引公布日 2017-04-28，施行日 2017-07-01。

> 第五条　市人民政府统一领导本行政区域内医疗卫生设施的规划和建设工作。
> 区（市）县人民政府按照规定权限负责本行政区域内医疗卫生设施的规划和建设工作。
> 发展改革、财政、国土房屋、城乡规划、城乡建设和环境保护等相关主管部门应当依照本条例和各自职责，做好与医疗卫生设施规划和建设相关的工作。
> 具有行政管理职能的市人民政府派出机构根据授权做好本区域医疗卫生设施的建设工作。

[第 5 条 · 第二、四款的属地规划建设和派出机构职责 · 查看 Lean 形式化](大连市医疗卫生设施规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、四款的属地规划建设和派出机构职责。区（市）县政府依其规定权限负责辖区内规划建设，具有行政管理职能的市政府派出机构根据授权负责本区域建设 -/
def DistrictPlanningAndConstruction (withinDistrict withinPrescribedPowers : Bool) : Prop :=
  withinDistrict = true ∧ withinPrescribedPowers = true

def DispatchedOfficeConstruction (withinArea hasAdministrativeFunctions authorized : Bool) : Prop :=
  withinArea = true ∧ hasAdministrativeFunctions = true ∧ authorized = true

theorem dispatched_office_requires_authorization (area functions : Bool) :
    ¬ DispatchedOfficeConstruction area functions false := by
  simp [DispatchedOfficeConstruction]

example : DistrictPlanningAndConstruction true true ∧
    DispatchedOfficeConstruction true true true := by
  simp [DistrictPlanningAndConstruction, DispatchedOfficeConstruction]

example : ¬ DistrictPlanningAndConstruction true false ∧
    ¬ DispatchedOfficeConstruction true false true := by
  simp [DistrictPlanningAndConstruction, DispatchedOfficeConstruction]
```

</details>

> 第八条　编制医疗卫生设施规划，应当按照国家相关技术规范和标准，以本行政区域内服务人口数量和规模为基础，综合考虑经济发展状况、地理条件、医疗卫生服务水平以及中医医疗、新型医疗技术应用、医养结合等对医疗卫生设施的需求等因素，合理规划医疗卫生资源的分配和布局。

[第 8 条 · 设施规划的人口基础及综合考量 · 查看 Lean 形式化](大连市医疗卫生设施规划建设条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施规划的人口基础及综合考量。规划以辖区服务人口为基础并综合考虑经济地理与服务需求等因素，依国家标准合理分配布局 -/
def healthCareResourcePlanning (underNationalStandards basedOnServicePopulation considersEconomyGeography considersServiceDemand : Bool) : Bool :=
  underNationalStandards && basedOnServicePopulation && considersEconomyGeography && considersServiceDemand

theorem healthCareResourcePlanningBoundary :
    healthCareResourcePlanning true true true true = true ∧ healthCareResourcePlanning true true true false = false := by decide

example : healthCareResourcePlanning true true true true = true := by decide
example : healthCareResourcePlanning true true true false = false := by decide
```

</details>

> 第十六条　经批准的医疗卫生设施规划出现下列情形之一的，编制部门应当按照规划制定程序进行修改：
> （一）国家医疗卫生资源配置政策调整确需修改规划的；
> （二）国务院批准的重大建设工程确需修改规划的；
> （三）行政区域调整确需修改规划的；
> （四）城市总体规划调整确需修改规划的；
> （五）突发重大公共卫生事件确需修改规划的；
> （六）其他公共利益确需修改规划的。

[第 16 条 · 已批准规划的修改程序 · 查看 Lean 形式化](大连市医疗卫生设施规划建设条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准规划的修改程序。条文列举的事由确需修改规划时，编制部门应依规划制定程序修改 -/
inductive RevisionGround where
  | nationalResourcePolicy | stateCouncilProject | administrativeBoundary
  | urbanMasterPlan | majorPublicHealthEmergency | otherPublicInterest
  | unlisted
  deriving DecidableEq

def MustUsePlanningProcedure
    (approved necessary : Bool) (ground : RevisionGround) : Prop :=
  approved = true ∧ necessary = true ∧ ground ≠ .unlisted

theorem territory_change_can_require_plan_revision :
    MustUsePlanningProcedure true true .administrativeBoundary := by
  simp [MustUsePlanningProcedure]

example : MustUsePlanningProcedure true true .urbanMasterPlan := by
  simp [MustUsePlanningProcedure]

example : ¬ MustUsePlanningProcedure true false .urbanMasterPlan := by
  simp [MustUsePlanningProcedure]

example : ¬ MustUsePlanningProcedure false true .administrativeBoundary := by
  simp [MustUsePlanningProcedure]
```

</details>

### [大连市医疗纠纷预防和处理条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef)

索引公布日 2022-08-02，施行日 2022-10-01。

> 第二十四条　医疗纠纷人民调解委员会获悉医疗机构内发生重大医疗纠纷，可以指派人民调解员赶赴纠纷现场，主动引导医患双方申请人民调解。

[第 24 条 · 重大纠纷的人民调解指派程序 · 查看 Lean 形式化](大连市医疗纠纷预防和处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大纠纷的人民调解指派程序。委员会获悉医疗机构内发生重大纠纷，才符合本条指派人民调解员到场引导申请的条件 -/
def MayAssignOnSiteMediator (committeeInformed insideInstitution majorDispute : Bool) : Prop :=
  committeeInformed = true ∧ insideInstitution = true ∧ majorDispute = true

theorem on_site_assignment_requires_institution_location (informed major : Bool) :
    ¬ MayAssignOnSiteMediator informed false major := by
  simp [MayAssignOnSiteMediator]

example : MayAssignOnSiteMediator true true true := by
  simp [MayAssignOnSiteMediator]

example : ¬ MayAssignOnSiteMediator true true false := by
  simp [MayAssignOnSiteMediator]
```

</details>

> 第二十六条　申请医疗纠纷行政调解的，医患双方应当参照本条例第二十三条的规定向医疗纠纷发生地的区（市）县人民政府卫生健康主管部门提出申请。

[第 26 条 · 行政调解申请机关和地域 · 查看 Lean 形式化](大连市医疗纠纷预防和处理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政调解申请机关和地域。行政调解须向医疗纠纷发生地的区（市）县政府卫生健康主管部门申请，程序另参照第二十三条 -/
def AdministrativeMediationRecipient (districtCountyHealthDepartment atDisputeLocation : Bool) :
    Prop :=
  districtCountyHealthDepartment = true ∧ atDisputeLocation = true

theorem administrative_mediation_requires_dispute_location (healthDepartment : Bool) :
    ¬ AdministrativeMediationRecipient healthDepartment false := by
  simp [AdministrativeMediationRecipient]

example : AdministrativeMediationRecipient true true := by
  simp [AdministrativeMediationRecipient]

example : ¬ AdministrativeMediationRecipient false true := by
  simp [AdministrativeMediationRecipient]
```

</details>

### [大连市华侨权益保护条例](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119)

索引公布日 2019-06-10，施行日 2019-07-01。

> 第九条　华侨在本市办理金融、教育、医疗、交通、电信、邮政、社会保险、财产登记、住宿登记、房屋租赁和买卖、投资创业、税务、公证、机动车买卖及驾驶证申领等事项，需要提供身份证明的，可以凭本人的中华人民共和国护照证明身份。
> 有关部门和单位应当采取措施，完善相关信息系统，依法为华侨办理前款规定的事项。

[第 9 条 · 第一款护照身份证明 · 查看 Lean 形式化](大连市华侨权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款护照身份证明。华侨在本市办理所列事项且需身份证明时，可凭本人中国护照证明身份 -/
def passportIdentity (overseasChinese listedLocalMatter identityRequired ownChinesePassport : Bool) : Bool :=
  overseasChinese && listedLocalMatter && identityRequired && ownChinesePassport

theorem passportIdentity_requirements (overseasChinese listedLocalMatter identityRequired ownChinesePassport : Bool)
    (h : overseasChinese = true ∧ listedLocalMatter = true ∧ identityRequired = true ∧ ownChinesePassport = true) : passportIdentity overseasChinese listedLocalMatter identityRequired ownChinesePassport = true := by
  rcases h with ⟨rfl, rfl, rfl, rfl⟩
  rfl

example : passportIdentity true true true true = true := by decide
example : passportIdentity true true true false = false := by decide
```

</details>

> 第三十四条　除法律、法规规定不可享有的特定权利外，外籍华人在本市的有关权益保护，可以参照本条例执行。

[第 34 条 · 参照执行及例外 · 查看 Lean 形式化](大连市华侨权益保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行及例外。外籍华人在本市的相关权益可参照保护，法律法规规定不可享有的特定权利除外 -/
def referentialProtection (foreignCitizenOfChineseOrigin localRelatedRight excludedByLaw : Bool) : Bool :=
  foreignCitizenOfChineseOrigin && localRelatedRight && !excludedByLaw

theorem referentialProtection_requirements (foreignCitizenOfChineseOrigin localRelatedRight excludedByLaw : Bool)
    (h : excludedByLaw = true) : referentialProtection foreignCitizenOfChineseOrigin localRelatedRight excludedByLaw = false := by
  simp [referentialProtection, h]

example : referentialProtection true true false = true := by decide
example : referentialProtection true true true = false := by decide
```

</details>

### [大连市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19)

索引公布日 2020-12-01，施行日 2021-01-01。

> 第十二条　建成五十年以上，未被确定为不可移动文物，符合下列条件之一的建筑物、构筑物，可以申报历史建筑：
> （一）反映大连历史文化和民俗传统，具有特定时代特征和地域特色；
> （二）与重要政治、经济、文化、军事等历史事件或者著名历史人物相关；
> （三）建筑样式、结构、材料、施工工艺或者工程技术反映地域建筑、历史文化、艺术特色或者具有科学研究价值；
> （四）代表性、标志性、纪念性建筑物、构筑物或者著名建筑师的代表作品；
> （五）重要的名人故居；
> （六）其他具有历史文化意义的建筑物、构筑物。
> 建成未满五十年，但能突出反映历史风貌、地方特色、时代特征或者具有特殊纪念意义的建筑物、构筑物，也可以申报历史建筑。

[第 12 条 · 历史建筑申报的一般与特别条件 · 查看 Lean 形式化](大连市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑申报的一般与特别条件。满五十年的建筑物、构筑物须非已确定的不可移动文物且符合一般条件之一，未满五十年的适用特别条件 -/
def historicApplication (yearsSinceBuilt : Nat)
    (listedImmovableRelic ordinaryCriterion exceptionalCriterion : Bool) : Bool :=
  if yearsSinceBuilt < 50 then exceptionalCriterion
  else !listedImmovableRelic && ordinaryCriterion

theorem historicApplicationAtFifty (listedImmovableRelic ordinaryCriterion exceptionalCriterion : Bool) :
    historicApplication 50 listedImmovableRelic ordinaryCriterion exceptionalCriterion =
      (!listedImmovableRelic && ordinaryCriterion) := by
  rfl

example : historicApplication 49 false false true = true := by decide
example : historicApplication 50 false false true = false := by decide
example : historicApplication 50 false true false = true := by decide
example : historicApplication 50 true true false = false := by decide
```

</details>

> 第四十五条　因保护历史文化名城需要，相关主管部门可以依法变更或者撤回已生效的行政许可，造成被许可人合法权益损失的，应当依法给予补偿。

[第 45 条 · 变更或撤回行政许可后的补偿 · 查看 Lean 形式化](大连市历史文化名城保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更或撤回行政许可后的补偿。因保护需要依法变更或撤回生效行政许可，造成被许可人合法权益损失的，应依法补偿 -/
def heritagePermitCompensation (protectionNeed effectivePermit lawfullyChangedOrWithdrawn legitimateRightsLoss : Bool) : Bool :=
  protectionNeed && effectivePermit && lawfullyChangedOrWithdrawn && legitimateRightsLoss

theorem heritagePermitCompensation_requirements (protectionNeed effectivePermit lawfullyChangedOrWithdrawn legitimateRightsLoss : Bool)
    (h : legitimateRightsLoss = false) : heritagePermitCompensation protectionNeed effectivePermit lawfullyChangedOrWithdrawn legitimateRightsLoss = false := by
  simp [heritagePermitCompensation, h]

example : heritagePermitCompensation true true true true = true := by decide
example : heritagePermitCompensation true true true false = false := by decide
```

</details>

### [大连市商品交易市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade)

国家库快照版本 4028abcc61277793016127fa1a163ade。

> 第二条　本条例所称商品交易市场（以下统称市场），是指由市场开办者提供商位（包括摊位、店铺、柜台、营业房等）、相应设施、物业服务及实施经营管理，有若干经营者进场自主从事现货商品交易的固定场所。

[第 2 条 · 固定现货交易市场的定义 · 查看 Lean 形式化](大连市商品交易市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定现货交易市场的定义。开办者提供商位、相应设施和物业服务并进行经营管理，若干经营者进场自主交易现货且场所固定 -/
def spotGoodsMarket (stalls facilities propertyServices management multipleIndependentSpotTraders fixedSite : Bool) : Bool :=
  stalls && facilities && propertyServices && management && multipleIndependentSpotTraders && fixedSite

theorem spotGoodsMarket_requirements (stalls facilities propertyServices management multipleIndependentSpotTraders fixedSite : Bool)
    (h : fixedSite = false) : spotGoodsMarket stalls facilities propertyServices management multipleIndependentSpotTraders fixedSite = false := by
  simp [spotGoodsMarket, h]

example : spotGoodsMarket true true true true true true = true := by decide
example : spotGoodsMarket true true true true true false = false := by decide
```

</details>

> 第十三条　市场开办者应当制定市场内商品质量、安全管理、诚信经营、投诉调解、市场巡查、疫情和突发事件应急处理等制度，定期组织检查相关制度的实施情况，并根据检查结果及时采取必要措施。

[第 13 条 · 管理制度、检查及后续措施 · 查看 Lean 形式化](大连市商品交易市场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理制度、检查及后续措施。市场开办者须建立所列管理制度、定期检查制度实施情况，并按检查结果及时采取必要措施 -/
def marketManagementDuties (requiredSystems periodicChecks timelyNecessaryMeasures : Bool) : Bool :=
  requiredSystems && periodicChecks && timelyNecessaryMeasures

theorem marketManagementDuties_requirements (requiredSystems periodicChecks timelyNecessaryMeasures : Bool)
    (h : timelyNecessaryMeasures = false) : marketManagementDuties requiredSystems periodicChecks timelyNecessaryMeasures = false := by
  simp [marketManagementDuties, h]

example : marketManagementDuties true true true = true := by decide
example : marketManagementDuties true true false = false := by decide
```

</details>

> 第三十二条　有关行政管理部门查处市场商品交易违法行为时，可依法询问有关人员，查阅和复制有关经营凭证，检查物品。
> 对与违法行为有直接关系的物品，依法予以查封、扣押或者扣留。

[第 32 条 · 与违法直接相关物品的行政处置 · 查看 Lean 形式化](大连市商品交易市场管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与违法直接相关物品的行政处置。市场交易违法调查中有权部门依法律可查封扣押扣留直接相关物品 -/
def marketEvidenceSeizureCondition (competentAuthority dealingWithMarketTradingViolation itemDirectlyRelated lawfulAction : Bool) : Bool :=
  competentAuthority && dealingWithMarketTradingViolation && itemDirectlyRelated && lawfulAction

theorem marketEvidenceSeizureConditionBoundary :
    marketEvidenceSeizureCondition true true true true = true ∧ marketEvidenceSeizureCondition true true true false = false := by decide

example : marketEvidenceSeizureCondition true true true true = true := by decide
example : marketEvidenceSeizureCondition true true true false = false := by decide
```

</details>

### [大连市国土空间规划条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da)

索引公布日 2020-12-01，施行日 2021-01-01。

> 第六十一条　房屋所有权人申请对禁建区、历史文化保护区以及年度土地储备计划范围外国有建设用地房屋进行危房改造的，按照不超过证载建筑面积、不改变原建筑使用功能、不突破原建筑基底和高度的原则进行控制，不涉及风貌保护等相关要求的，由市、区（市）县人民政府住房和城乡建设主管部门依照程序核发施工许可证。

[第 61 条 · 危房改造施工许可证条款的适用 · 查看 Lean 形式化](大连市国土空间规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危房改造施工许可证条款的适用。所有权人申请、范围符合规定、四项改造控制全部合格，且无风貌保护等相关要求时，适用住建主管部门按程序核发的规定 -/
def renovationRoute (ownerApplied coveredSite areaWithinCertificate useUnchanged
    footprintWithinOriginal heightWithinOriginal heritageRequirements : Bool) : Bool :=
  ownerApplied && coveredSite && (areaWithinCertificate && useUnchanged &&
    footprintWithinOriginal && heightWithinOriginal) && !heritageRequirements

theorem renovationRouteRequiresFourControls (owner site area use footprint height heritage : Bool)
    (eligible : renovationRoute owner site area use footprint height heritage = true) :
    (area && use && footprint && height) = true := by
  simp only [renovationRoute, Bool.and_eq_true] at eligible ⊢
  exact eligible.1.2

example : renovationRoute true true true true true true false = true := by decide
example : renovationRoute true true true true true true true = false := by decide
```

</details>

> 第六十八条　执法部门应当依法将当事人因违反本条例的行为受到行政处罚或者行政强制的信息归集至市公共信用信息管理平台。

[第 68 条 · 市公共信用信息平台归集 · 查看 Lean 形式化](大连市国土空间规划条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市公共信用信息平台归集。因违反本条例受到行政处罚或行政强制时，执法部门应依法归集相应信息 -/
def creditCollection (violation penalty coercion : Bool) : Bool :=
  violation && (penalty || coercion)

theorem creditCollectionRequiresViolationAndMeasure (violation penalty coercion : Bool) :
    creditCollection violation penalty coercion = true ↔
      violation = true ∧ (penalty = true ∨ coercion = true) := by
  simp [creditCollection, Bool.and_eq_true, Bool.or_eq_true]

example : creditCollection true false true = true := by decide
example : creditCollection true false false = false := by decide
```

</details>

### [大连市城市市容管理条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8)

索引公布日 2020-04-08，施行日 2020-04-08。

> 第二十条　在建筑物、构筑物上设置建筑名称、单位名称以及其他文字、图案，应当贴附于建筑主体且不得超出其顶端，色彩、风格应当与建筑主体相协调。

[第 20 条 · 建筑物和构筑物上文字、图案设置条件 · 查看 Lean 形式化](大连市城市市容管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑物和构筑物上文字、图案设置条件。设置物须贴附主体、未超顶，且色彩和风格分别与主体协调 -/
def buildingSignConforms (attached withinTop matchingColor matchingStyle : Bool) : Bool :=
  attached && withinTop && matchingColor && matchingStyle

theorem signStyleOrColorMismatchFails (attached withinTop color style : Bool)
    (mismatch : color = false ∨ style = false) :
    buildingSignConforms attached withinTop color style = false := by
  rcases mismatch with h | h <;> simp [buildingSignConforms, h]

example : buildingSignConforms true true true true = true := by decide
example : buildingSignConforms true true false true = false := by decide
```

</details>

> 第三十四条　生产、经营单位在其生产、经营场所或者建筑物法定控制范围内，设置与其注册登记名称相符的标牌、匾额、指示牌等招牌广告的，每个门面只能设置一块。

[第 34 条 · 门面招牌广告数量上限 · 查看 Lean 形式化](大连市城市市容管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门面招牌广告数量上限。生产经营单位在法定范围设置与登记名称相符招牌时，每个门面至多一块 -/
def storefrontSignCountAllowed (coveredBusiness eligibleSite matchesRegisteredName : Bool) (signs : Nat) : Bool :=
  coveredBusiness && eligibleSite && matchesRegisteredName && decide (signs ≤ 1)

theorem storefrontSignLimit :
    storefrontSignCountAllowed true true true 1 = true ∧
    storefrontSignCountAllowed true true true 2 = false := by decide

example : storefrontSignCountAllowed true true true 0 = true := by decide
example : storefrontSignCountAllowed true true false 1 = false := by decide
```

</details>

> 第四十三条　机动车停车场应当保持整洁；停车泊位施划应当清晰并符合有关标准；城市区域内的机动车应当在停车场或者准许停放车辆的地点依次有序停放。

[第 43 条 · 城市区域机动车停放 · 查看 Lean 形式化](大连市城市市容管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市区域机动车停放。以停车场或准许停放地点为有效地点，并要求车辆依次有序停放 -/
def urbanParkingConforms (inParkingLot permittedLocation inOrder : Bool) : Bool :=
  (inParkingLot || permittedLocation) && inOrder

theorem permittedParkingStillRequiresOrder (order : Bool) :
    urbanParkingConforms false true order = order := by
  rfl

example : urbanParkingConforms false true true = true := by decide
example : urbanParkingConforms false true false = false := by decide
```

</details>

### [大连市城市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad)

索引公布日 2020-04-08，施行日 2020-04-08。

> 第十六条　因意外事故损坏城市市政设施的，责任单位或者个人在采取应急保护措施的同时，应当向城市市政设施管理机构报告。

[第 16 条 · 意外损坏市政设施时的即时义务 · 查看 Lean 形式化](大连市城市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 意外损坏市政设施时的即时义务。意外事故造成设施损坏时，应采取应急保护措施并同时向管理机构报告 -/
def accidentalDamageResponse (accidentalDamage emergencyProtection concurrentReport : Bool) : Bool :=
  !accidentalDamage || (emergencyProtection && concurrentReport)

theorem accidentalDamageRequiresConcurrentReport (protection report : Bool) :
    accidentalDamageResponse true protection report = true ↔
      protection = true ∧ report = true := by
  simp [accidentalDamageResponse, Bool.and_eq_true]

example : accidentalDamageResponse true true true = true := by decide
example : accidentalDamageResponse true true false = false := by decide
```

</details>

> 第三十一条　履带车和特殊超限运输车辆需要在城市道路行驶时，应当经城市市政设施行政主管部门和公安交通管理部门批准，悬挂警示标志并采取必要的保护措施，按指定的时间、路线行驶、停车。

[第 31 条 · 特定车辆在城市道路上行驶的审批条件 · 查看 Lean 形式化](大连市城市市政设施管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定车辆在城市道路上行驶的审批条件。履带车和特殊超限运输车辆进入条文规定的城市道路行驶情形时，须双部门批准并落实警示、防护以及指定时间、路线、停车要求 -/
def specialRoadTravelConforms (municipalApproval trafficApproval warning protection
    designatedTime designatedRoute designatedParking : Bool) : Bool :=
  (municipalApproval && trafficApproval) && (warning && protection &&
    designatedTime && designatedRoute && designatedParking)

theorem specialRoadTravelRequiresBothApprovals
    (municipal traffic warning protection time route parking : Bool)
    (conforms : specialRoadTravelConforms municipal traffic warning protection time route parking = true) :
    municipal = true ∧ traffic = true := by
  simp only [specialRoadTravelConforms, Bool.and_eq_true] at conforms
  exact conforms.1

example : specialRoadTravelConforms true true true true true true true = true := by decide
example : specialRoadTravelConforms true false true true true true true = false := by decide
```

</details>

> 第三十四条　排水设施，是指接纳、输送城市污水和雨（雪）水的管网、沟（河）渠、出水口、下水检查井、雨水井、防护堤、泵站、有调蓄功能的湖（池）及污水处理厂、污水、污泥最终处置站等及其附属设备和维护用地。
> 排水设施的沟（河）渠岸墙、堤脚外五米内，检查井、雨水井外沿三米内，为排水设施保护区。

[第 34 条 · 排水设施术语与保护区边界 · 查看 Lean 形式化](大连市城市市政设施管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排水设施术语与保护区边界。接纳输送城市污水雨雪水的列明设施及附属用地属排水设施；沟渠岸墙堤脚外五米内及井沿三米内属保护区 -/
def municipalDrainageFacility (listedInstallation acceptsOrConveysWasteOrRainWater : Bool) : Bool :=
  listedInstallation && acceptsOrConveysWasteOrRainWater

def drainageProtectionBoundary (riverWallOrDike : Bool) (meters : Nat) : Bool :=
  decide (meters ≤ if riverWallOrDike then 5 else 3)

theorem dalianDrainageZoneBoundaries :
    drainageProtectionBoundary true 5 = true ∧ drainageProtectionBoundary true 6 = false ∧
    drainageProtectionBoundary false 3 = true ∧ drainageProtectionBoundary false 4 = false := by decide

example : municipalDrainageFacility true true = true := by decide
example : municipalDrainageFacility true false = false := by decide
```

</details>

> 第四十五条　涉及防洪的排水设施管理，按《中华人民共和国防洪法》的规定执行。

[第 45 条 · 涉及防洪的排水设施准据 · 查看 Lean 形式化](大连市城市市政设施管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及防洪的排水设施准据。涉及防洪的排水设施管理依据国家防洪法 -/
def drainageFloodLawApplies (drainageFacility floodControlRelated : Bool) : Bool :=
  drainageFacility && floodControlRelated

theorem drainageFloodLawApplicability :
    drainageFloodLawApplies true true = true ∧ drainageFloodLawApplies true false = false := by decide

example : drainageFloodLawApplies true true = true := by decide
example : drainageFloodLawApplies false true = false := by decide
```

</details>

### [大连市城市环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6)

索引公布日 2020-04-08，施行日 2020-04-08。

> 第十条　环境卫生维护实行责任区和责任人制度，责任区和责任人的确定依照下列规定：
> （一）道路、桥梁、广场等公共区域，由环境卫生作业单位负责；
> （二）住宅区实行物业管理的，由业主委托物业服务企业负责，未实行物业管理的，由居民委员会负责；
> （三）文化、体育、娱乐、休闲、餐饮、住宿、游览、贸易等场所，以及机场、车站、码头和各类停车场，由经营管理者负责；
> （四）机关、团体、部队、学校、企事业等单位及周边区域，由各单位自行负责；
> （五）经批准临时占用的道路或者公共场所，由占用者负责；
> （六）施工工地由施工单位负责，待建建设用地由使用权人或者管理者负责；
> （七）山林、绿地、河道水域、港口水面、海水浴场水面和排污、泄洪沟渠，由管理者负责；
> （八）公路和铁路、轨道交通线路沿线，以及城市地下通道，由经营管理者负责。
> 环境卫生维护的具体责任区和责任人，由街道办事处、镇人民政府按照市人民政府环境卫生主管部门规定的方法确定；城乡结合部或者行政辖区接壤地区责任不清，以及对责任人的确定存在争议的，由市人民政府环境卫生主管部门确定。

[第 10 条 · 第一款第二项 · 查看 Lean 形式化](大连市城市环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二项。住宅区按是否实行物业管理分配环境卫生维护责任 -/
inductive SanitationResponsibleParty where
  | ownerCommissionedPropertyService | residentsCommittee
  deriving DecidableEq

def residentialSanitationParty (hasPropertyManagement : Bool) : SanitationResponsibleParty :=
  if hasPropertyManagement then .ownerCommissionedPropertyService else .residentsCommittee

theorem residentialSanitationWithPropertyManagement :
    residentialSanitationParty true = .ownerCommissionedPropertyService := rfl

example : residentialSanitationParty false = .residentsCommittee := rfl
example : residentialSanitationParty false ≠ .ownerCommissionedPropertyService := by decide
```

</details>

> 第十六条　在室外举办大型文化、体育、娱乐、贸易、庆典、集会等活动的，应当在活动场所内设置符合规定要求的垃圾收集设施和活动式厕所，活动结束后应当及时移走垃圾收集设施和活动式厕所，清除垃圾，保持环境卫生整洁。

[第 16 条 · 室外大型活动的设施设置和结束后清理 · 查看 Lean 形式化](大连市城市环境卫生管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室外大型活动的设施设置和结束后清理。现场须设置合规的收集设施和活动式厕所，活动结束后及时移走两类设施、清除垃圾并保持环境卫生整洁 -/
structure OutdoorEventSanitation where
  compliantCollectionFacilitiesOnSite : Bool
  compliantPortableToiletsOnSite : Bool
  promptlyRemovedCollectionFacilities : Bool
  promptlyRemovedPortableToilets : Bool
  removedWaste : Bool
  premisesKeptClean : Bool

def outdoorEventSanitationMet (s : OutdoorEventSanitation) : Bool :=
  s.compliantCollectionFacilitiesOnSite && s.compliantPortableToiletsOnSite &&
    s.promptlyRemovedCollectionFacilities && s.promptlyRemovedPortableToilets &&
    s.removedWaste && s.premisesKeptClean

theorem outdoorEventRequiresBothPhases (s : OutdoorEventSanitation)
    (h : outdoorEventSanitationMet s = true) :
    s.compliantPortableToiletsOnSite = true ∧ s.promptlyRemovedPortableToilets = true := by
  simp [outdoorEventSanitationMet, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.2, h.1.1.2⟩

example : outdoorEventSanitationMet ⟨true, true, true, true, true, true⟩ = true := rfl
example : outdoorEventSanitationMet ⟨true, true, true, false, true, true⟩ = false := rfl
```

</details>

### [大连市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc)

索引公布日 2022-06-09，施行日 2022-06-09。

> 第十三条　城市绿化工程建设资金，按照下列途径解决：
> （一）城市管理主管部门负责建设、改造的园林绿化工程项目，由市及区（市）、县政府统筹安排；
> （二）城市新建、扩建、改建区内的园林绿化，除应当由城市管理主管部门承担的部分外，应当由建设单位在基本建设工程投资中列支；
> （三）厂区、院区内的园林绿化，由单位在自有资金中解决；
> （四）居住区绿化，由开发建设或者产权单位负责投资。

[第 13 条 · 第二项 · 查看 Lean 形式化](大连市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。新建、扩建或改建区绿化资金中，按规定由主管部门承担的部分排除在建设单位基本建设工程投资列支义务之外 -/
def chargeGreeneryToConstructionBudget
    (inNewExpandedOrRenovatedArea authorityShare : Bool) : Bool :=
  inNewExpandedOrRenovatedArea && !authorityShare

theorem authorityShareExcludedFromDeveloperBudget (inArea : Bool) :
    chargeGreeneryToConstructionBudget inArea true = false := by
  cases inArea <;> rfl

example : chargeGreeneryToConstructionBudget true false = true := rfl
example : chargeGreeneryToConstructionBudget false false = false := rfl
```

</details>

> 第十五条　城市绿化的养护管理工作按照下列规定分工负责：
> （一）城市公共绿地、防护绿地、风景林地和风景名胜区绿地等，由城市管理主管部门的所属机构负责养护管理；
> （二）居住区绿地，已实行物业管理的，由物业管理单位负责养护管理。未实行物业管理的，由房屋管理单位负责养护管理。无房屋管理单位的，由区（市）、县政府根据实际情况确定的单位负责养护管理；
> （三）各单位厂区、院区内绿地，由各单位负责养护管理；
> （四）军事禁区、管理区内的绿地，城市管理主管部门同部队协商确定养护管理责任；
> （五）城镇居民自有庭院内的花草树木，由所有人或者受委托人负责养护管理。
> 城市管理主管部门对绿化养护管理负责监督检查，并给予技术指导。

[第 15 条 · 第一款第二项 · 查看 Lean 形式化](大连市城市绿化管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二项。居住区绿地有物业管理时由物业管理单位负责，未实行物业管理时先看有无房屋管理单位 -/
inductive GreeneryCaretaker where
  | propertyManager | housingManager | localGovernmentDesignee
  deriving DecidableEq

def residentialGreeneryCaretaker (propertyManagement housingManager : Bool) :
    GreeneryCaretaker :=
  if propertyManagement then .propertyManager
  else if housingManager then .housingManager
  else .localGovernmentDesignee

theorem residentialGreeneryFallback :
    residentialGreeneryCaretaker false false = .localGovernmentDesignee := rfl

example : residentialGreeneryCaretaker false true = .housingManager := rfl
example : residentialGreeneryCaretaker true true ≠ .housingManager := by decide
```

</details>

### [大连市城镇燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73)

索引公布日 2023-10-09，施行日 2023-12-01。

> 第二条　本市城镇范围内燃气的规划建设与设施保护、经营与服务、使用、安全事故预防与处置及其相关管理活动，适用本条例。
> 本条例所称燃气，是指作为燃料使用并符合国家标准的气体燃料，包括天然气和液化石油气等。
> 天然气、液化石油气的生产和进口，本市天然气门站以外的天然气管道输送，燃气作为工业生产原料的使用，以及沼气、秸秆气的生产和使用，不适用本条例。

[第 2 条 · 第一款及第三款中经营服务与工业原料用途的边界 · 查看 Lean 形式化](大连市城镇燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款及第三款中经营服务与工业原料用途的边界。城镇范围内的燃气经营服务属于条文列举活动，燃气作为工业生产原料的使用被排除 -/
def passesSelectedGasScope (inCityUrbanArea serviceActivity industrialFeedstockUse : Bool) :
    Bool :=
  inCityUrbanArea && serviceActivity && !industrialFeedstockUse

theorem urbanGasServiceScope (inCityUrbanArea serviceActivity : Bool) :
    passesSelectedGasScope inCityUrbanArea serviceActivity false =
      (inCityUrbanArea && serviceActivity) := by
  simp [passesSelectedGasScope]

example : passesSelectedGasScope true true false = true := rfl
example : passesSelectedGasScope true true true = false := rfl
```

</details>

> 第十九条　管道和瓶装燃气经营者应当按照法律法规和国家有关标准、规范，向燃气用户提供服务，并遵守下列规定：
> （一）在服务营业场所公示服务项目、业务流程、服务承诺时限、收费标准、二十四小时报修投诉电话等内容；
> （二）对燃气用户申请用气、增加用气量、暂停用气、终止用气、安装、改装燃气设施等服务事项，应当按公开承诺的时限完成；
> （三）畅通燃气用户咨询、投诉服务渠道，全天二十四小时受理燃气用户燃气故障报修，并按照其承诺的时限或者与燃气用户约定的时间派人到现场维修；对燃气泄漏的报修，应当先行告知燃气用户需采取的应急措施，并同时派人到现场抢修；
> （四）建立入户安全检查工作制度并组织实施；
> （五）上门服务人员应着工装，并出示有效工作证件。

[第 19 条 · 第一项明确列举的营业场所公示内容 · 查看 Lean 形式化](大连市城镇燃气管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项明确列举的营业场所公示内容。公示内容包括服务项目、业务流程、服务承诺时限、收费标准和二十四小时报修投诉电话 -/
def listedGasServiceDisclosures
    (services procedures deadlines charges roundTheClockPhone : Bool) : Bool :=
  services && procedures && deadlines && charges && roundTheClockPhone

theorem gasServiceDisclosureListedItems :
    listedGasServiceDisclosures true true true true true = true := rfl

example : listedGasServiceDisclosures true true true true false = false := rfl
example : listedGasServiceDisclosures true true true true true = true := rfl
```

</details>

### [大连市基层社会治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2)

索引公布日 2024-04-12，施行日 2024-07-01。

> 第十二条　本市建立市、区（市）县、乡镇（街道）、城乡社区四级社会治安综合治理中心，负责整合社会治理资源，加强社会基础信息收集，分析研判社会稳定形势，协调推动矛盾纠纷多元化解，组织开展社会安全隐患排查处置以及法治宣传教育等工作。
> 各级社会治安综合治理中心应当加强标准化、实体化建设，健全调度、分办、协同、督办和考评等工作机制。

[第 12 条 · 第二款列举的五项工作机制 · 查看 Lean 形式化](大连市基层社会治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款列举的五项工作机制。逐项核对调度、分办、协同、督办和考评机制 -/
def governanceMechanisms (dispatch assignment collaboration supervision review : Prop) : Prop :=
  dispatch ∧ assignment ∧ collaboration ∧ supervision ∧ review

theorem governanceMechanismsRequireReview {d a c s r : Prop}
    (h : governanceMechanisms d a c s r) : r :=
  h.2.2.2.2

example : governanceMechanisms True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

example : ¬ governanceMechanisms True True True True False :=
  governanceMechanismsRequireReview
```

</details>

> 第二十五条　市、区（市）县人民政府及其有关部门、人民法院、人民检察院应当坚持和发展新时代“枫桥经验”，将矛盾纠纷预防贯穿重大决策、行政执法、司法诉讼等全过程，减少矛盾纠纷的产生。

[第 25 条 · 矛盾纠纷预防的三个列举环节 · 查看 Lean 形式化](大连市基层社会治理促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矛盾纠纷预防的三个列举环节。分别记录重大决策、行政执法和司法诉讼各自是否全程贯穿纠纷预防 -/
def listedDisputePreventionCoverage (majorDecisions enforcement litigation : Prop) : Prop :=
  majorDecisions ∧ enforcement ∧ litigation

theorem disputePreventionIncludesEnforcementAndLitigation {d e l : Prop}
    (h : listedDisputePreventionCoverage d e l) : e ∧ l :=
  h.2

example : listedDisputePreventionCoverage True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ listedDisputePreventionCoverage True False True :=
  fun h => (disputePreventionIncludesEnforcementAndLitigation h).1
```

</details>

### [大连市外商投资促进条例](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32)

索引公布日 2023-10-09，施行日 2023-12-01。

> 第二十六条　本市依法保护外国投资者、外商投资企业的知识产权，推进行政、司法、仲裁、调解等跨部门知识产权快速协同保护机制建设，不断完善司法和行政执法知识产权保护体系，依法惩处侵犯外国投资者、外商投资企业知识产权的行为。

[第 26 条 · 列举的知识产权协同保护机制 · 查看 Lean 形式化](大连市外商投资促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的知识产权协同保护机制。逐项核对行政、司法、仲裁和调解是否纳入协同机制 -/
def listedIntellectualPropertyCoordination (administrative judicial arbitration mediation : Prop) :
    Prop :=
  administrative ∧ judicial ∧ arbitration ∧ mediation

theorem coordinationIncludesArbitrationAndMediation {a j r m : Prop}
    (h : listedIntellectualPropertyCoordination a j r m) : r ∧ m :=
  h.2.2

example : listedIntellectualPropertyCoordination True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩

example : ¬ listedIntellectualPropertyCoordination True True False True :=
  fun h => (coordinationIncludesArbitrationAndMediation h).1
```

</details>

### [大连市安全生产条例](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237)

索引公布日 2026-04-10，施行日 2026-06-01。

> 第五条　生产经营单位主要负责人和实际控制人同为本单位安全生产的第一责任人，对本单位的安全生产工作全面负责；分管安全生产的负责人对本单位的安全生产工作具体负责；其他负责人、相关人员在履行岗位职责的同时履行相应的安全生产工作职责。

[第 5 条 · 生产经营单位岗位责任 · 查看 Lean 形式化](大连市安全生产条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营单位岗位责任。区分两个第一责任人、分管负责人和其余岗位人员的职责层级。 -/
inductive Position where
  | principal | actualController | safetyLead | otherLeader | relevantPersonnel
inductive Responsibility where
  | comprehensive | specific | correspondingToPost
  deriving DecidableEq
def safetyResponsibility : Position → Responsibility
  | .principal | .actualController => .comprehensive
  | .safetyLead => .specific
  | .otherLeader | .relevantPersonnel => .correspondingToPost
theorem principalAndControllerBothAccountable :
    safetyResponsibility .principal = .comprehensive ∧
    safetyResponsibility .actualController = .comprehensive := by decide
example : safetyResponsibility .safetyLead = .specific := by decide
example : safetyResponsibility .relevantPersonnel ≠ .comprehensive := by decide
```

</details>

> 第十九条　生产经营单位班组长或者现场带班人员应当履行下列安全生产职责：
> （一）组织做好安全风险班组辨识，布置当班安全生产工作，检查确认作业场所、设施、设备、工具以及防护用品等符合要求；
> （二）巡查作业现场、安全设施及生产系统，及时排查事故隐患；
> （三）组织实施安全标准化管理，及时纠正和制止不符合安全操作规程的行为，总结当班安全作业情况；
> （四）掌握并执行本岗位生产安全事故应急处置内容；
> （五）法律、法规和国家标准或者行业标准规定的其他安全生产职责。

[第 19 条 · 班组长和现场带班人员的职责类别 · 查看 Lean 形式化](大连市安全生产条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 班组长和现场带班人员的职责类别。两类岗位均承担列明的五组职责，仅表示行政义务类别。 -/
inductive ShiftRole where
  | teamLead | onSiteLead | other
inductive ShiftDuty where
  | organizeShiftAndCheckReadiness | inspectAndIdentifyHazards
  | administerStandardsAndCorrectConduct | fulfillPostEmergencyDuty | otherPrescribed
  deriving DecidableEq
def shiftDuties : ShiftRole → List ShiftDuty
  | .teamLead | .onSiteLead =>
    [.organizeShiftAndCheckReadiness, .inspectAndIdentifyHazards,
      .administerStandardsAndCorrectConduct, .fulfillPostEmergencyDuty, .otherPrescribed]
  | .other => []
theorem bothCoveredRolesOweInspection :
    ShiftDuty.inspectAndIdentifyHazards ∈ shiftDuties .teamLead ∧
    ShiftDuty.inspectAndIdentifyHazards ∈ shiftDuties .onSiteLead := by decide
example : ShiftDuty.fulfillPostEmergencyDuty ∈ shiftDuties .onSiteLead := by decide
example : ShiftDuty.otherPrescribed ∉ shiftDuties .other := by decide
```

</details>

> 第三十一条　新建、扩建危险化学品生产建设项目应当进入化工园区，与其他行业生产装置配套建设的项目和符合国家规定的其他项目除外。
> 除为化工企业提供配套服务的企业外，非化工企业禁止进入化工园区。

[第 31 条 · 化工园区准入边界 · 查看 Lean 形式化](大连市安全生产条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 化工园区准入边界。记录危险化学品生产新建、扩建项目的园区要求与两类例外，以及非化工企业限制。 -/
def requiresChemicalPark (newOrExpandedHazardousProduction supportsOtherIndustry
    otherNationalException : Bool) : Bool :=
  newOrExpandedHazardousProduction && !supportsOtherIndustry && !otherNationalException
def barredNonChemicalEnterprise (isChemical supportsChemicalEnterprises : Bool) : Bool :=
  !isChemical && !supportsChemicalEnterprises
theorem nationalExceptionRemovesParkRequirement (covered supporting : Bool) :
    requiresChemicalPark covered supporting true = false := by
  cases covered <;> cases supporting <;> decide
example : requiresChemicalPark true false false = true := by decide
example : requiresChemicalPark true true false = false := by decide
example : barredNonChemicalEnterprise false false = true := by decide
example : barredNonChemicalEnterprise false true = false := by decide
```

</details>

> 第三十四条　生产、储存、使用危险化学品的单位，应当在其作业场所设置通信、报警装置，并保证处于适用状态。
> 生产、储存、使用危险化学品的单位，不得关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者以其他任何方式影响其正常使用，不得篡改、隐瞒、销毁其相关数据、信息。

[第 34 条 · 相关单位的设备和信息管理义务 · 查看 Lean 形式化](大连市安全生产条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关单位的设备和信息管理义务。以生产、储存或使用作为适用条件，记录设置适用装置、维持相关设备正常使用及保护信息的合规状态。 -/
def article34DutiesMet (produces stores uses devicesReady equipmentUnaffected
    recordsUntampered : Bool) : Bool :=
  !(produces || stores || uses) || (devicesReady && equipmentUnaffected && recordsUntampered)
theorem inadequateDevicesPreventCompliance (equipment records : Bool) :
    article34DutiesMet true false false false equipment records = false := by
  simp [article34DutiesMet]
example : article34DutiesMet false true false true true true = true := by decide
example : article34DutiesMet false false true true true false = false := by decide
```

</details>

> 第三十六条　生产经营单位、学校、科研机构、医疗卫生机构等设立实验室使用危险化学品的，应当进行全面安全风险辨识与评估，建立健全分级分类管理制度，根据实验室类别、风险等级配备具有相应专业能力和工作经验的人员负责安全管理，严格落实各类人员安全教育和实验室人员出入规定，对危险化学品的购买、储存、使用、处置等活动进行全流程监管，采取必要的安全防护措施，并建立档案记录监管情况。

[第 36 条 · 实验室危险化学品行政管理 · 查看 Lean 形式化](大连市安全生产条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实验室危险化学品行政管理。按设立实验室并使用危险化学品判定适用，以抽象状态记录各项行政管理义务。 -/
structure LabAdministration where
  riskAssessment : Bool
  gradedManagement : Bool
  qualifiedExperiencedStaff : Bool
  safetyEducation : Bool
  accessRulesImplemented : Bool
  lifecycleOversight : Bool
  protectiveMeasures : Bool
  oversightRecords : Bool
def article36DutiesMet (establishesLab usesHazardousChemicals : Bool)
    (a : LabAdministration) : Bool :=
  !(establishesLab && usesHazardousChemicals) ||
    (a.riskAssessment && a.gradedManagement && a.qualifiedExperiencedStaff &&
      a.safetyEducation && a.accessRulesImplemented && a.lifecycleOversight &&
      a.protectiveMeasures && a.oversightRecords)
theorem missingRecordsPreventCompliance (a : LabAdministration)
    (h : a.oversightRecords = false) : article36DutiesMet true true a = false := by
  simp [article36DutiesMet, h]
example : article36DutiesMet true true ⟨true, true, true, true, true, true, true, true⟩ =
    true := by decide
example : article36DutiesMet true true ⟨true, false, true, true, true, true, true, true⟩ =
    false := by decide
```

</details>

> 第四十七条　市及区（市）县人民政府负有安全生产监督管理职责的部门重点对以下生产经营单位进行监督检查：
> （一）危险物品生产、经营、储存、使用单位以及其他高危行业、领域的生产经营单位；
> （二）存在重大危险源、重大事故隐患以及事故风险较高的生产经营单位；
> （三）有安全生产不良记录以及被举报、投诉的生产经营单位；
> （四）近三年内曾发生较大以上生产安全事故的生产经营单位；
> （五）其他纳入国家和省、市重点监管调度范围的生产经营单位。

[第 47 条 · 第三项及第五项重点监督检查对象 · 查看 Lean 形式化](大连市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项及第五项重点监督检查对象。按不良记录、举报、投诉或列入其他重点监管调度范围判断这两项是否触发 -/
def listedPriorityInspection (adverseRecord reported complained scheduled : Bool) : Bool :=
  adverseRecord || reported || complained || scheduled

theorem complaintTriggersPriorityInspection (adverseRecord reported scheduled : Bool) :
    listedPriorityInspection adverseRecord reported true scheduled = true := by
  cases adverseRecord <;> cases reported <;> cases scheduled <;> decide

example : listedPriorityInspection false false false true = true := by decide
example : listedPriorityInspection false false false false = false := by decide
```

</details>

> 第五十九条　本条例所称高危行业、领域的生产经营单位包括：
> 从事矿山、危险化学品、烟花爆竹、交通运输、建筑施工、民用爆炸物品、金属冶炼、渔业生产等生产经营活动的单位，以及法律、法规、规章和国务院文件规定从事其他高危生产经营活动的单位。

[第 59 条 · 高危行业和领域的定义 · 查看 Lean 形式化](大连市安全生产条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高危行业和领域的定义。列举明列行业，并以外部规范认定为其他活动纳入条件。 -/
inductive Activity where
  | mining | hazardousChemicals | fireworks | transport | construction
  | civilianExplosives | metalSmelting | fishery | other
def isHighRisk (activity : Activity) (externallyDesignated : Bool) : Bool :=
  match activity with
  | .other => externallyDesignated
  | _ => true
theorem otherActivityDependsOnExternalDesignation (designated : Bool) :
    isHighRisk .other designated = designated := by rfl
example : isHighRisk .fishery false = true := by decide
example : isHighRisk .other false = false := by decide
```

</details>

> 第六十条　本条例自2026年6月1日起施行。

[第 60 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [大连市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247)

索引公布日 2023-05-31，施行日 2023-05-31。

> 第二十九条　客运出租汽车经营者及驾驶员对侵犯其合法权益的行为，可以向交通主管部门、客运出租汽车管理机构或者客运出租汽车行业协会反映和投诉，交通主管部门、客运出租汽车管理机构或者客运出租汽车行业协会对反映或者投诉应当及时处理。

[第 29 条 · 第二十九条的反映投诉 · 查看 Lean 形式化](大连市客运出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条的反映投诉。经营者或者驾驶员就权益受到侵害向列明机构反映或者投诉时，该机构负有及时处理的义务 -/
inductive ComplaintRecipient where
  | transportAuthority | taxiAdministration | tradeAssociation | other
  deriving DecidableEq

def MustHandleTaxiComplaint (operator driver infringed reported : Prop)
    (recipient : ComplaintRecipient) : Prop :=
  (operator ∨ driver) ∧ infringed ∧ reported ∧ recipient ≠ .other

theorem timelyComplaintHandling {operator driver infringed reported : Prop}
    (hRole : operator ∨ driver) (hInfringed : infringed) (hReported : reported)
    {recipient : ComplaintRecipient} (hRecipient : recipient ≠ .other) :
    MustHandleTaxiComplaint operator driver infringed reported recipient :=
  ⟨hRole, hInfringed, hReported, hRecipient⟩

example : MustHandleTaxiComplaint False True True True .tradeAssociation := by
  unfold MustHandleTaxiComplaint
  decide

example : ¬ MustHandleTaxiComplaint True False True True .other := by
  unfold MustHandleTaxiComplaint
  decide
```

</details>

> 第四十四条　客运出租汽车经营者在一个月内出现未按照出租汽车计价器显示金额收费、不按照规定使用出租汽车计价器、拒绝载客、不接受客运出租汽车管理机构日常检查的违法车辆台次达到其营运车辆总数百分之二十情形的，由客运出租汽车管理机构责令其停业整顿三日至七日。
> 客运出租汽车经营者年内出现单车未按出租汽车计价器显示金额收费、拒绝载客累计受到三次行政处罚情形的，由客运出租汽车管理机构吊销该车营运号牌。
> 客运出租汽车驾驶员年内出现未按照出租汽车计价器显示金额收费、拒绝载客累计受到三次行政处罚情形的，由客运出租汽车管理机构吊销其从业资格证。

[第 44 条 · 第四十四条第一款 · 查看 Lean 形式化](大连市客运出租汽车管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十四条第一款。一个月内列明违法行为的车辆台次达到营运车辆总数的百分之二十时，由管理机构责令停业整顿三至七日 -/
def TaxiSuspensionOrder (operatingVehicles monthlyViolationOccurrences days : Nat) : Prop :=
  0 < operatingVehicles ∧ operatingVehicles ≤ 5 * monthlyViolationOccurrences ∧
    3 ≤ days ∧ days ≤ 7

theorem thresholdPermitsThreeDays {vehicles occurrences : Nat}
    (hFleet : 0 < vehicles) (hThreshold : vehicles ≤ 5 * occurrences) :
    TaxiSuspensionOrder vehicles occurrences 3 :=
  ⟨hFleet, hThreshold, by decide, by decide⟩

example : TaxiSuspensionOrder 25 5 7 := by
  unfold TaxiSuspensionOrder
  decide

example : ¬ TaxiSuspensionOrder 25 4 7 := by
  unfold TaxiSuspensionOrder
  decide

example : ¬ TaxiSuspensionOrder 25 5 8 := by
  unfold TaxiSuspensionOrder
  decide
```

</details>

### [大连市引水供水工程设施保护条例](https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b)

索引公布日 2022-06-09，施行日 2022-06-09。

> 第八条　在引水供水工程设施保护范围内严禁爆破。保护范围外150米以内实施爆破的，须向引水供水工程设施主管部门申报，经批准后方可实施。

[第 8 条 · 保护范围内爆破禁令 · 查看 Lean 形式化](大连市引水供水工程设施保护条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内爆破禁令。引水供水工程设施保护范围内严禁爆破 -/
def workWithinProtectionZoneProhibited (insideStatutoryProtectionZone classifiedAsBlasting : Bool) : Bool :=
  insideStatutoryProtectionZone && classifiedAsBlasting

theorem workWithinProtectionZoneProhibitedBoundary :
    workWithinProtectionZoneProhibited true true = true ∧ workWithinProtectionZoneProhibited true false = false := by decide

example : workWithinProtectionZoneProhibited true true = true := by decide
example : workWithinProtectionZoneProhibited true false = false := by decide
```

</details>

> 第十五条　违反本条例规定，造成经济损失的，应当赔偿损失；构成治安管理处罚的，由公安机关依法给予处罚；触犯刑律的，依法追究刑事责任。

[第 15 条 · 第十五条经济损失赔偿分句 · 查看 Lean 形式化](大连市引水供水工程设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条经济损失赔偿分句。违反条例且造成经济损失时负有赔偿义务 -/
def MustCompensateEconomicLoss (violatedOrdinance causedEconomicLoss : Prop) : Prop :=
  violatedOrdinance ∧ causedEconomicLoss

theorem noCompensationWithoutEconomicLoss {violatedOrdinance causedEconomicLoss : Prop}
    (h : ¬ causedEconomicLoss) :
    ¬ MustCompensateEconomicLoss violatedOrdinance causedEconomicLoss :=
  fun duty => h duty.2

example : MustCompensateEconomicLoss True True := by
  unfold MustCompensateEconomicLoss
  decide

example : ¬ MustCompensateEconomicLoss True False := by
  unfold MustCompensateEconomicLoss
  decide
```

</details>

> 第十六条　当事人对行政处罚不服的，可依法申请行政复议或向人民法院提起行政诉讼。当事人逾期不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。

[第 16 条 · 第十六条逾期不履行的申请程序 · 查看 Lean 形式化](大连市引水供水工程设施保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条逾期不履行的申请程序。逾期不履行处罚决定时，由作出处罚决定的机关向人民法院申请强制执行 -/
def MustApplyForEnforcement (authorityIssuedDecision deadlinePassed unperformed : Prop) : Prop :=
  authorityIssuedDecision ∧ deadlinePassed ∧ unperformed

theorem enforcementRequiresIssuingAuthority {issued overdue unperformed : Prop}
    (h : MustApplyForEnforcement issued overdue unperformed) : issued ∧ overdue :=
  ⟨h.1, h.2.1⟩

example : MustApplyForEnforcement True True True := by
  unfold MustApplyForEnforcement
  decide

example : ¬ MustApplyForEnforcement True False True := by
  unfold MustApplyForEnforcement
  decide
```

</details>

### [大连市循环经济促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7)

国家库快照版本 4028abcc61277793016128016d2f42e7。

> 第三条　本条例所称循环经济，是指在生产、流通和消费等过程中进行的减量化、再利用、资源化活动的总称。
> 本条例所称减量化，是指在生产、流通和消费等过程中减少资源消耗和废物产生。
> 本条例所称再利用，是指将废物直接作为产品或者经修复、翻新、再制造后继续作为产品使用，或者将废物的全部或者部分作为其他产品的部件予以使用。
> 本条例所称资源化，是指将废物直接作为原料进行利用或者对废物进行再生利用。

[第 3 条 · 第三条的再利用定义 · 查看 Lean 形式化](大连市循环经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条的再利用定义。废物直接作产品，处理后继续作产品，或作为其他产品部件均属再利用 -/
def CircularReuse (waste directlyUsedAsProduct reworkedThenUsedAsProduct usedAsComponent : Prop) :
    Prop :=
  waste ∧ (directlyUsedAsProduct ∨ reworkedThenUsedAsProduct ∨ usedAsComponent)

theorem wasteComponentIsReuse {waste direct reworked component : Prop}
    (hWaste : waste) (hComponent : component) : CircularReuse waste direct reworked component :=
  ⟨hWaste, Or.inr (Or.inr hComponent)⟩

example : CircularReuse True False True False := by
  unfold CircularReuse
  decide

example : ¬ CircularReuse True False False False := by
  unfold CircularReuse
  decide
```

</details>

### [大连市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81)

国家库快照版本 4028abcc61277793016127fe5de03f81。

> 第三十七条　利用志愿服务组织或者志愿者的名义、标志或者以开展志愿服务为由进行非法活动的，由有关部门依法追究其法律责任。

[第 37 条 · 第三十七条法律责任触发条件 · 查看 Lean 形式化](大连市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十七条法律责任触发条件。实施非法活动且借用所列志愿服务名义、标志之一，或以开展志愿服务为由的，由有关部门依法追究法律责任 -/
structure VolunteerConduct where
  illegalActivity : Bool
  organizationName : Bool
  volunteerName : Bool
  organizationMark : Bool
  volunteerMark : Bool
  servicePretext : Bool

def triggersVolunteerLiability (conduct : VolunteerConduct) : Bool :=
  conduct.illegalActivity &&
    (conduct.organizationName || conduct.volunteerName || conduct.organizationMark ||
      conduct.volunteerMark || conduct.servicePretext)

theorem volunteerLiabilityIff (conduct : VolunteerConduct) :
    triggersVolunteerLiability conduct = true ↔
      conduct.illegalActivity = true ∧
        (conduct.organizationName = true ∨ conduct.volunteerName = true ∨
          conduct.organizationMark = true ∨ conduct.volunteerMark = true ∨
          conduct.servicePretext = true) := by
  simp [triggersVolunteerLiability, or_assoc]

example : triggersVolunteerLiability ⟨true, false, false, false, false, true⟩ = true := by decide
example : triggersVolunteerLiability ⟨false, false, false, true, false, false⟩ = false := by decide
example : triggersVolunteerLiability ⟨true, false, false, false, false, false⟩ = false := by decide
```

</details>

### [大连市技术市场条例](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e)

索引公布日 2022-06-09，施行日 2022-06-09。

> 第十七条　在企事业单位统一组织下，科技人员以集体形式在工作时间从事"四技"活动的，对经认定登记的技术合同，可按合同项目纯收入的25％---40％提取酬金；在业余时间从事"四技"活动的，可按合同项目纯收入的70％---80％提取酬金；为亏损企业、乡镇企业、城镇集体企业、贫困地区开展"四技"活动的，可按合同项目纯收入的35％---50％提取酬金。科技人员个人在完成本职工作和不侵犯本单位经济、技术权益的前提下，从事业余"四技"活动，收入全部归己，其中使用单位资料、设备、材料的，由所在单位核收相应费用。科技人员从事上述"四技"活动的收入应依法纳税。

[第 17 条 · 四技活动的酬金比率及个人业余收入 · 查看 Lean 形式化](大连市技术市场条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四技活动的酬金比率及个人业余收入。工作时间集体四技的已登记合同酬金为纯收入百分之二十五至四十，集体业余为七十至八十，为所列扶持对象为三十五至五十；符合条件的个人业余收入归个人并依法纳税 -/
inductive ActivityCompensationBand where
  | registeredGroupWorkTime | groupSpareTime | listedSupportedRecipient

def technicalActivityPercentageAllowed (band : ActivityCompensationBand) (percent : Nat) : Bool :=
  match band with
  | .registeredGroupWorkTime => decide (25 ≤ percent ∧ percent ≤ 40)
  | .groupSpareTime => decide (70 ≤ percent ∧ percent ≤ 80)
  | .listedSupportedRecipient => decide (35 ≤ percent ∧ percent ≤ 50)

def keepsPersonalAfterHoursIncome (completedJob protectsEmployerRights activityAfterHours : Bool) : Bool :=
  completedJob && protectsEmployerRights && activityAfterHours

theorem technicalActivityPayBands :
    technicalActivityPercentageAllowed .registeredGroupWorkTime 25 = true ∧
    technicalActivityPercentageAllowed .groupSpareTime 80 = true ∧
    technicalActivityPercentageAllowed .listedSupportedRecipient 51 = false := by decide

example : keepsPersonalAfterHoursIncome true true true = true := by decide
example : technicalActivityPercentageAllowed .registeredGroupWorkTime 41 = false := by decide
```

</details>

> 第二十六条　行政机关实施行政处罚，应依照法定程序下达行政处罚决定书。实施罚款处罚，应使用财政部门统一制发的专用票据。罚款及没收的违法所得全部上缴国库。

[第 26 条 · 第二十六条行政处罚决定书、专用票据和上缴要求 · 查看 Lean 形式化](大连市技术市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条行政处罚决定书、专用票据和上缴要求。行政机关依法定程序下达处罚决定书，罚款增加使用统一专用票据及罚款全额上缴的要求，没收违法所得时另须全额上缴违法所得 -/
structure PenaltyProcedure where
  decisionIssuedByLegalProcedure : Bool
  imposesFine : Bool
  usesFinanceReceipt : Bool
  allFineRemittedToTreasury : Bool
  confiscatesIllegalGains : Bool
  allGainsRemittedToTreasury : Bool

def satisfiesPenaltyProcedure (procedure : PenaltyProcedure) : Bool :=
  procedure.decisionIssuedByLegalProcedure &&
    (!procedure.imposesFine || (procedure.usesFinanceReceipt && procedure.allFineRemittedToTreasury)) &&
    (!procedure.confiscatesIllegalGains || procedure.allGainsRemittedToTreasury)

theorem fineWithConfiscationRequiresAllSteps (procedure : PenaltyProcedure)
    (fine : procedure.imposesFine = true)
    (confiscation : procedure.confiscatesIllegalGains = true) :
    satisfiesPenaltyProcedure procedure = true ↔
      (procedure.decisionIssuedByLegalProcedure = true ∧
        (procedure.usesFinanceReceipt = true ∧ procedure.allFineRemittedToTreasury = true)) ∧
      procedure.allGainsRemittedToTreasury = true := by
  simp [satisfiesPenaltyProcedure, fine, confiscation]

example : satisfiesPenaltyProcedure ⟨true, true, true, true, true, true⟩ = true := by decide
example : satisfiesPenaltyProcedure ⟨true, true, false, true, true, true⟩ = false := by decide
example : satisfiesPenaltyProcedure ⟨true, false, false, false, true, false⟩ = false := by decide
example : satisfiesPenaltyProcedure ⟨true, false, false, false, false, false⟩ = true := by decide
```

</details>

### [大连市控制吸烟条例](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350)

索引公布日 2021-04-09，施行日 2021-07-01。

> 第五条　市及区（市）县爱国卫生运动委员会，在本级人民政府的领导下，组织、指导本行政区域内控制吸烟工作，研究和协调解决控制吸烟工作的重大问题。

[第 5 条 · 爱国卫生运动委员会的控烟职责 · 查看 Lean 形式化](大连市控制吸烟条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生运动委员会的控烟职责。市及区市县委员会在本级人民政府领导下，负责辖区控烟工作的组织、指导及重大问题研究和协调。 -/
inductive CommitteeLevel where
  | municipality | district | countyLevelCity | county | other
inductive TobaccoControlDuty where
  | organize | guide | studyMajorIssues | coordinateMajorIssues
  deriving DecidableEq
def committeeDuties : CommitteeLevel → List TobaccoControlDuty
  | .municipality | .district | .countyLevelCity | .county =>
    [.organize, .guide, .studyMajorIssues, .coordinateMajorIssues]
  | .other => []
theorem countyCommitteeCoordinatesMajorIssues :
    TobaccoControlDuty.coordinateMajorIssues ∈ committeeDuties .county := by decide
example : TobaccoControlDuty.guide ∈ committeeDuties .municipality := by decide
example : TobaccoControlDuty.organize ∉ committeeDuties .other := by decide
```

</details>

> 第十条　除本条例第九条规定以外场所的室外区域，可以设置吸烟点。吸烟点应当科学、合理设置，并符合下列规定：
> （一）远离人员密集区域和行人必经的主要通道；
> （二）设置明显的引导标识、吸烟区标识以及吸烟有害健康的警示标识；
> （三）设置收集烟灰、烟蒂的环卫设施；
> （四）符合消防安全标准。
> 依据本条例第八条第二款规定设置的室内吸烟室，除应当符合前款规定条件外，还应当具备将烟雾与禁止吸烟区有效隔离和良好的通风换气条件。
> 控制吸烟措施

[第 10 条 · 吸烟点与室内吸烟室的设置条件 · 查看 Lean 形式化](大连市控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 吸烟点与室内吸烟室的设置条件。分别表示室外区域的设置范围、共同条件与室内吸烟室额外所需的隔离和通风。 -/
def sharedSmokingSiteConditions
    (awayFromCrowds awayFromMainPath signs ashCollection fireStandard : Bool) : Bool :=
  awayFromCrowds && awayFromMainPath && signs && ashCollection && fireStandard

def outdoorSmokingSiteConditions (excludedByArticleNine sharedConditions : Bool) : Bool :=
  !excludedByArticleNine && sharedConditions

def indoorSmokingRoomConditions
    (articleEightBasis sharedConditions effectiveIsolation goodVentilation : Bool) : Bool :=
  articleEightBasis && sharedConditions && effectiveIsolation && goodVentilation

theorem indoorRoomRequiresIsolationAndVentilation
    (effectiveIsolation goodVentilation : Bool) :
    indoorSmokingRoomConditions true true effectiveIsolation goodVentilation = true ↔
      effectiveIsolation = true ∧ goodVentilation = true := by
  cases effectiveIsolation <;> cases goodVentilation <;> decide

example : indoorSmokingRoomConditions true
    (sharedSmokingSiteConditions true true true true true) true true = true := by decide
example : indoorSmokingRoomConditions true
    (sharedSmokingSiteConditions true true true true true) true false = false := by decide
example : outdoorSmokingSiteConditions true true = false := by decide
```

</details>

> 第十一条　任何单位和个人有权对违反本条例的吸烟行为进行劝阻，有权要求禁止吸烟场所（区域）的经营者、管理者履行劝阻和制止义务，有权对违反本条例规定的行为进行举报和投诉。
> 市营商便民服务平台统一受理有关控制吸烟的咨询和投诉举报，并按照权限转交有关部门及时处理。

[第 11 条 · 控烟事项的受理与转交 · 查看 Lean 形式化](大连市控制吸烟条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 控烟事项的受理与转交。控烟咨询及投诉举报由市营商便民服务平台统一受理，并按照权限转交。 -/
inductive PlatformMatter where
  | smokingControlInquiry
  | smokingControlComplaintOrReport
  | other

def inSmokingControlIntake (matter : PlatformMatter) : Bool :=
  match matter with
  | .smokingControlInquiry | .smokingControlComplaintOrReport => true
  | .other => false

def smokingControlReferral (matter : PlatformMatter) (departmentHasAuthority : Bool) : Bool :=
  inSmokingControlIntake matter && departmentHasAuthority

theorem tobaccoRoutingDependsOnDepartmentAuthority (matter : PlatformMatter)
    (departmentHasAuthority : Bool) :
    smokingControlReferral matter departmentHasAuthority = true ↔
      inSmokingControlIntake matter = true ∧ departmentHasAuthority = true := by
  cases matter <;> cases departmentHasAuthority <;> decide

example : smokingControlReferral .smokingControlComplaintOrReport true = true := by decide
example : smokingControlReferral .smokingControlInquiry false = false := by decide
example : smokingControlReferral .other true = false := by decide
```

</details>

### [大连市推进东北亚国际航运中心建设条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54)

索引公布日 2019-12-16，施行日 2020-03-01。

> 第十九条　本市应当整合现有港航关联信息平台，构建大连综合交通公共信息平台，建立本市信息平台之间、东北亚地区之间、“一带一路”沿线国家和地区之间以及世界重要港口城市之间的航运公共信息交流共享机制。

[第 19 条 · 航运公共信息交流共享机制 · 查看 Lean 形式化](大连市推进东北亚国际航运中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 航运公共信息交流共享机制。检验共享机制是否具备条文分别列举的四类交流覆盖范围。 -/
def shippingInformationSharingCoverage
    (cityPlatforms northeastAsia beltAndRoad majorWorldPorts : Bool) : Bool :=
  cityPlatforms && northeastAsia && beltAndRoad && majorWorldPorts

theorem sharingCoverageRequiresMajorWorldPorts (majorWorldPorts : Bool) :
    shippingInformationSharingCoverage true true true majorWorldPorts = true ↔
      majorWorldPorts = true := by
  cases majorWorldPorts <;> decide

example : shippingInformationSharingCoverage true true true true = true := by decide
example : shippingInformationSharingCoverage true true true false = false := by decide
example : shippingInformationSharingCoverage true false true true = false := by decide
```

</details>

> 第二十四条　本市争取国家相关政策，探索和推进建设大连自由贸易港。

[第 24 条 · 争取国家政策与自贸港建设 · 查看 Lean 形式化](大连市推进东北亚国际航运中心建设条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 争取国家政策与自贸港建设。大连市争取国家有关政策并探索推进建设大连自由贸易港 -/
def dalianFreeTradePortPolicy (municipalAction seeksRelevantNationalPolicy exploresDalianFreeTradePort : Bool) : Bool :=
  municipalAction && seeksRelevantNationalPolicy && exploresDalianFreeTradePort

theorem dalianFreeTradePortPolicyBoundary :
    dalianFreeTradePortPolicy true true true = true ∧ dalianFreeTradePortPolicy true true false = false := by decide

example : dalianFreeTradePortPolicy true true true = true := by decide
example : dalianFreeTradePortPolicy true true false = false := by decide
```

</details>

### [大连市教育督导条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4)

国家库快照版本 4028abcc612777930161280301d544a4。

> 第十条　教育督导分为综合督导、专项督导和随访督导。
> 综合督导是有计划地对被督导单位进行的全面、系统的督导。
> 专项督导是有计划地对被督导单位进行的单项或者几项内容的督导。
> 随访督导是根据实际情况，对被督导单位进行的不定期督导。

[第 10 条 · 综合督导与专项督导的定义要件 · 查看 Lean 形式化](大连市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合督导与专项督导的定义要件。对综合督导和专项督导分别核对计划性及范围 -/
def comprehensiveSupervision (planned comprehensive systematic : Bool) : Bool :=
  planned && comprehensive && systematic

def specialSupervision (planned : Bool) (topics : Nat) : Bool :=
  planned && decide (0 < topics)

theorem noPlanBlocksPlannedSupervision (comprehensive systematic : Bool) (topics : Nat) :
    comprehensiveSupervision false comprehensive systematic = false ∧
    specialSupervision false topics = false := ⟨rfl, rfl⟩

example : comprehensiveSupervision true true true = true := rfl
example : comprehensiveSupervision true true false = false := rfl
example : specialSupervision true 2 = true := rfl
example : specialSupervision true 0 = false := rfl
```

</details>

> 第二十一条　督学执行教育督导公务时玩忽职守、徇私舞弊、滥用职权的，由其主管部门给予批评教育或者行政处分；情节严重的，由任免机关免去其督学职务。

[第 21 条 · 所列三类失职行为与免职条件 · 查看 Lean 形式化](大连市教育督导条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列三类失职行为与免职条件。任免机关免去督学职务的条件包括执行教育督导公务时存在列举行为且情节严重 -/
def dismissalCondition (onDuty neglect favoritism abuse serious : Bool) : Bool :=
  serious && onDuty && (neglect || favoritism || abuse)

theorem dismissalRequiresSeriousness (onDuty neglect favoritism abuse : Bool) :
    dismissalCondition onDuty neglect favoritism abuse false = false := rfl

example : dismissalCondition true false true false true = true := rfl
example : dismissalCondition false true false false true = false := rfl
```

</details>

### [大连市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350)

索引公布日 2024-10-09，施行日 2024-10-09。

> 第十三条　倡导公民文明生活，自觉遵守下列行为规范：
> （一）践行绿色、低碳的生活方式；
> （二）节约水、电、油、气等资源；
> （三）避免过度包装，减少塑料制品和一次性餐具使用；
> （四）减少生活垃圾产生量，主动将生活垃圾按照垃圾分类规范要求，分别投放到相应的分类收集容器内；
> （五）文明用餐，杜绝浪费；
> （六）移风易俗，文明举办节庆、婚丧事宜，不搞烧香烧纸等封建迷信活动；
> （七）保护并合理使用住宅小区内共用设施和场所，不得占用、堵塞、封闭疏散通道、安全出口等公共区域；
> （八）住宅小区内，车辆应当按位停放，不占用、堵塞消防车通道或者妨碍他人通行；
> （九）携犬出户应当挂犬牌、束犬链，由完全民事行为能力人牵领，主动避让他人。犬只在户外排泄的粪便即时清除。不在城市市区（含县人民政府所在地的建制镇）内养烈性犬、大型犬；
> （十）其他文明生活的行为。

[第 13 条 · 携犬出户牵领规范 · 查看 Lean 形式化](大连市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬出户牵领规范。携犬出户应同时挂犬牌、束犬链、由完全民事行为能力人牵领并主动避让他人 -/
def outdoorDogHandling (tag leash fullyCapableHandler yieldsToOthers : Bool) : Bool :=
  leash && tag && fullyCapableHandler && yieldsToOthers

theorem outdoorDogHandlingNeedsLeash (tag handler yields : Bool) :
    outdoorDogHandling tag false handler yields = false := rfl

example : outdoorDogHandling true true true true = true := rfl
example : outdoorDogHandling true true false true = false := rfl
```

</details>

> 第十四条　倡导公民文明出行，自觉遵守下列行为规范：
> （一）驾驶机动车应当按照道路交通管理法规使用灯光、喇叭，不随意变道、穿插、超车或者超速行驶；
> （二）驾驶机动车行经人行横道时，应当减速行驶；遇行人正在通过人行横道，应当停车让行；
> （三）驾驶机动车遇有交叉路口阻塞时，依次停在路口以外等候，不强行进入；
> （四）驾驶机动车应当向两侧主动避让执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆；
> （五）驾驶机动车时，避免使用电话或者其他电子设备，影响交通安全；
> （六）车辆应当在停车场或者准许停放的地点依次停放，不在车行道、人行道和其他妨碍交通的地点任意停放；
> （七）乘坐公共交通工具，主动礼让老、弱、病、残、孕及携带婴幼儿的乘客，不抢座、占座，不在封闭车厢内违规饮食；
> （八）车内人员不向车外抛掷物品；
> （九）行人通过人行横道时，遵守交通信号的规定，不闯红灯，安全快速通过；
> （十）其他文明出行的行为。

[第 14 条 · 机动车行经人行横道的减速和让行规范 · 查看 Lean 形式化](大连市文明行为促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车行经人行横道的减速和让行规范。行经人行横道应当减速，遇行人正在通过时还应停车让行 -/
def crossingConduct (pedestrianCrossing slowed stoppedAndYielded : Bool) : Bool :=
  slowed && (!pedestrianCrossing || stoppedAndYielded)

theorem slowingAloneFailsWhenPedestrianCrosses :
    crossingConduct true true false = false := rfl

example : crossingConduct true true true = true := rfl
example : crossingConduct false true false = true := rfl
example : crossingConduct false false false = false := rfl
```

</details>

> 第二十三条　鼓励公民无偿献血，捐献造血干细胞，依法自愿捐献遗体和人体器官（组织）。无偿献血者本人、配偶和直系亲属在血液使用方面依法享受优惠待遇。

[第 23 条 · 无偿献血本人配偶直系亲属用血优惠 · 查看 Lean 形式化](大连市文明行为促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血本人配偶直系亲属用血优惠。无偿献血本人配偶及直系亲属在血液使用方面依法享受优惠 -/
def dalianBloodUsePreference (unpaidDonorRelationship donor spouse directRelative bloodUse legallyEligible : Bool) : Bool :=
  unpaidDonorRelationship && (donor || spouse || directRelative) && bloodUse && legallyEligible

theorem dalianBloodUsePreferenceBoundary :
    dalianBloodUsePreference true true true true true true = true ∧ dalianBloodUsePreference true true true true true false = false := by decide

example : dalianBloodUsePreference true true true true true true = true := by decide
example : dalianBloodUsePreference true true true true true false = false := by decide
```

</details>

### [大连市旅游条例](https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98)

索引公布日 2022-06-09，施行日 2022-06-09。

> 第三十条　除依法设立的旅行社外，任何单位和个人不得从事"一日游"经营活动。
> 旅行社从事"一日游"经营活动应当与旅游者签订合同，并提供导游服务。
> 旅行社应当在"一日游"车辆的醒目位置公示旅行社名称、"一日游"线路、价格和旅游投诉电话。

[第 30 条 · 一日游经营主体、合同及导游 · 查看 Lean 形式化](大连市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一日游经营主体、合同及导游。依法设立的旅行社经营一日游仍须与旅游者签订合同并提供导游服务。 -/
def meetsOperatorContractGuideConditions (lawfullyEstablished signedContract guideService : Bool) : Bool :=
  lawfullyEstablished && signedContract && guideService

theorem guideRequiredWithContract (lawfullyEstablished : Bool) :
    meetsOperatorContractGuideConditions lawfullyEstablished true false = false := by
  cases lawfullyEstablished <;> decide

example : meetsOperatorContractGuideConditions true true true = true := by decide
example : meetsOperatorContractGuideConditions false true true = false := by decide
```

</details>

> 第三十七条　景区经营者销售门票，应当遵守下列规定：
> （一）在显著位置标明门票价格等信息，团队票价优惠幅度不得高于限定标准；
> （二）不得强行向旅游者销售联票、套票；
> （三）不得将门票与索道、观光车、游船等配套服务捆绑销售。

[第 37 条 · 景区门票销售的四项约束 · 查看 Lean 形式化](大连市旅游条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区门票销售的四项约束。票价等信息须显著标明，团队优惠不超过适用上限，不得强售联票套票或捆绑配套服务。 -/
def meetsTicketSaleConditions (prominent forcedPackage bundledService : Bool)
    (discount cap : Nat) : Bool :=
  prominent && decide (discount ≤ cap) && !forcedPackage && !bundledService

theorem discountAtCapMeetsConditions (cap : Nat) :
    meetsTicketSaleConditions true false false cap cap = true := by
  simp [meetsTicketSaleConditions]

example : meetsTicketSaleConditions true false false 10 20 = true := by decide
example : meetsTicketSaleConditions true false false 21 20 = false := by decide
example : meetsTicketSaleConditions true false true 10 20 = false := by decide
```

</details>

### [大连市残疾人保障若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec)

国家库快照版本 4028abcc612777930161280173e142ec。

> 第十条　符合规定的残疾人医疗康复项目，由市及区（市）县逐步纳入城镇职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗范围。

[第 10 条 · 残疾人医疗康复项目逐步纳入 · 查看 Lean 形式化](大连市残疾人保障若干规定.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 残疾人医疗康复项目逐步纳入。市和区市县逐步将符合规定的残疾人康复项目纳入条列医保范围 -/
def disabilityRehabilitationProjectCoverage (eligibleDisabilityRehabilitation municipalOrCountyAuthority employeeHealthInsurance residentHealthInsurance ruralCooperativeCoverage : Bool) : Bool :=
  eligibleDisabilityRehabilitation && municipalOrCountyAuthority && (employeeHealthInsurance || residentHealthInsurance || ruralCooperativeCoverage)

theorem disabilityRehabilitationProjectCoverageBoundary :
    disabilityRehabilitationProjectCoverage true true true true true = true ∧ disabilityRehabilitationProjectCoverage true false true true true = false := by decide

example : disabilityRehabilitationProjectCoverage true true true true true = true := by decide
example : disabilityRehabilitationProjectCoverage true false true true true = false := by decide
```

</details>

> 第二十四条　残疾人持残疾人证除享受国家、省规定的优惠或者照顾外，还可以享受优先就医、免费使用公共卫生间、免收人力资源和社会保障部门的档案委托保管费，以及市或者区（市）县人民政府及政府有关部门规定的其他优惠或者照顾。

[第 24 条 · 持证优惠中的公共卫生间与档案保管 · 查看 Lean 形式化](大连市残疾人保障若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持证优惠中的公共卫生间与档案保管。持证残疾人可免费使用公共卫生间，并免缴人社部门档案委托保管费。 -/
inductive BenefitService where
  | restroom (isPublic : Bool)
  | entrustedArchive (isHumanResourcesDepartment : Bool)

def article24WaivesFee (holdsCard : Bool) (service : BenefitService) : Bool :=
  holdsCard && (match service with
    | .restroom isPublic => isPublic
    | .entrustedArchive isHumanResourcesDepartment => isHumanResourcesDepartment)

theorem cardCoversBothModeledServices :
    article24WaivesFee true (.restroom true) = true ∧
    article24WaivesFee true (.entrustedArchive true) = true := by decide

example : article24WaivesFee true (.restroom true) = true := by decide
example : article24WaivesFee true (.entrustedArchive false) = false := by decide
example : article24WaivesFee false (.restroom true) = false := by decide
```

</details>

> 第二十五条　残疾人持残疾人证享有免费乘坐市内公共汽车、电车、地铁等公共交通工具的待遇，并可以免费携带随身必备的辅助器具。

[第 25 条 · 市内公共交通与随身必备辅助器具 · 查看 Lean 形式化](大连市残疾人保障若干规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市内公共交通与随身必备辅助器具。持证残疾人免费乘坐市内公共交通，并可免费携带随身必备的辅助器具。 -/
def article25FreeRide (holdsCard localPublicTransit : Bool) : Bool :=
  holdsCard && localPublicTransit

def article25FreeAid (holdsCard localPublicTransit essentialCarryAlongAid : Bool) : Bool :=
  article25FreeRide holdsCard localPublicTransit && essentialCarryAlongAid

theorem rideBenefitIndependentOfAidNecessity :
    article25FreeRide true true = true ∧ article25FreeAid true true false = false := by decide

example : article25FreeAid true true true = true := by decide
example : article25FreeAid true false true = false := by decide
example : article25FreeRide false true = false := by decide
```

</details>

### [大连市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049)

索引公布日 2020-04-08，施行日 2020-04-08。

> 第十五条　建设公墓应当选用荒山瘠地，禁止在下列区域新建公墓：
> （一）耕地、林地；
> （二）城市公园、风景名胜区和文物保护区；
> （三）水库管理和保护范围内、河道管理范围内和水源保护区；
> （四）铁路、公路主干线两侧五百米以内；
> （五）法律、法规禁止的其他区域。

[第 15 条 · 新建公墓涉及铁路和公路主干线的选址禁令 · 查看 Lean 形式化](大连市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建公墓涉及铁路和公路主干线的选址禁令。铁路或公路主干线任一侧距离五百米以内即触发该项禁令 -/
def cemeteryTransportBufferBar (railwayMeters mainRoadMeters : Nat) : Bool :=
  decide (railwayMeters ≤ 500 ∨ mainRoadMeters ≤ 500)

theorem railwayDistanceBarsCemetery (railwayMeters mainRoadMeters : Nat)
    (h : railwayMeters ≤ 500) : cemeteryTransportBufferBar railwayMeters mainRoadMeters = true := by
  simp [cemeteryTransportBufferBar, h]

example : cemeteryTransportBufferBar 500 501 = true := by decide
example : cemeteryTransportBufferBar 501 500 = true := by decide
example : cemeteryTransportBufferBar 501 501 = false := by decide
```

</details>

> 第十八条　因建设需要迁移坟墓的，建设单位应当依据相关法律、法规和公平、公正原则制定迁移补偿方案，并按照下列方式处理：
> （一）有联系人的，直接通知相关联系人；无联系人的，在本市主要媒体和坟墓所在地发布、张贴迁坟公告，通知相关联系人在六十日内认领，办理迁移手续；
> （二）公告期满无人认领的，由建设单位绘图、摄影摄像、建档立册后起葬，并与殡仪馆、骨灰堂、公墓等殡葬服务单位签订协议，将骨灰和档案交其保管；
> （三）超过两年仍无人认领的，由保管单位公告六十日后，按照节地生态方式安葬。
> 迁移补偿等相关费用由建设单位承担。本条例实施后违法新建坟墓以及扩建坟墓增加的部分，不纳入补偿范围。
> 殡葬活动管理

[第 18 条 · 建设迁坟的通知与公告路径 · 查看 Lean 形式化](大连市殡葬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设迁坟的通知与公告路径。有联系人直接通知，无联系人须在主要媒体和坟墓所在地公告，通知六十日内认领 -/
def relocationNotice (hasContact direct mainMedia atGrave : Bool) (claimDays : Nat) : Bool :=
  if hasContact then direct
  else mainMedia && atGrave && decide (claimDays = 60)

theorem noContactNoticeRequiresBothChannels (direct media site : Bool) (days : Nat)
    (h : relocationNotice false direct media site days = true) :
    media = true ∧ site = true ∧ days = 60 := by
  simp [relocationNotice, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

example : relocationNotice false false true true 60 = true := by decide
example : relocationNotice false true true false 60 = false := by decide
example : relocationNotice true true false false 0 = true := by decide
```

</details>

> 第二十二条　死者的亲属为其丧事承办人。没有亲属的，其遗赠抚养人、供养机构、生前所在单位或者临终居住地的村（居）民委员会是其丧事承办人。

[第 22 条 · 亲属优先及没有亲属时的承办主体 · 查看 Lean 形式化](大连市殡葬管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 亲属优先及没有亲属时的承办主体。亲属为承办人；没有亲属时遗赠抚养人供养机构生前单位或最后居住地村居委会承办 -/
def funeralResponsibleParty (relative hasRelative supportAgreementParty supportingInstitution formerUnit lastResidenceCommittee : Bool) : Bool :=
  relative || (!hasRelative && (supportAgreementParty || supportingInstitution || formerUnit || lastResidenceCommittee))

theorem funeralResponsiblePartyBoundary :
    funeralResponsibleParty true true true true true true = true ∧ funeralResponsibleParty false true true true true true = false := by decide

example : funeralResponsibleParty true true true true true true = true := by decide
example : funeralResponsibleParty false true true true true true = false := by decide
```

</details>

> 第四十七条　节地生态安葬是指以节约资源、保护环境为价值导向，以不占或者少占土地，少耗资源，少使用不可降解材料为基本原则，在殡葬服务单位指定区域内将骨灰安葬，安葬方式包括骨灰海葬、深埋、撒散、树葬、花坛葬、草坪葬、格位葬等。

[第 47 条 · 节地生态安葬法定定义 · 查看 Lean 形式化](大连市殡葬管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节地生态安葬法定定义。指定区域内以节约资源保护环境为导向、符合节地少耗材原则的条列骨灰安葬 -/
def ecologicalBurialDefinition (designatedFuneralArea ashesBurial listedEcologicalMethod resourceSavingPrinciples : Bool) : Bool :=
  designatedFuneralArea && ashesBurial && listedEcologicalMethod && resourceSavingPrinciples

theorem ecologicalBurialDefinitionBoundary :
    ecologicalBurialDefinition true true true true = true ∧ ecologicalBurialDefinition true true true false = false := by decide

example : ecologicalBurialDefinition true true true true = true := by decide
example : ecologicalBurialDefinition true true true false = false := by decide
```

</details>

### [大连市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46)

索引公布日 2024-10-09，施行日 2024-10-09。

> 第二十七条　灾害性天气警报和气象灾害预警信号，由气象主管机构所属的气象台站按照职责向社会统一发布，其他单位和个人不得向社会发布。

[第 27 条 · 向社会统一发布灾害性天气警报和气象灾害预警信号的主体 · 查看 Lean 形式化](大连市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向社会统一发布灾害性天气警报和气象灾害预警信号的主体。发布由气象主管机构所属气象台站按职责实施 -/
def publicWarningIssuer (affiliatedStation withinDuties : Bool) : Bool :=
  affiliatedStation && withinDuties

theorem warningIssuerMustBeAffiliated (withinDuties : Bool) :
    publicWarningIssuer false withinDuties = false := by
  rfl

example : publicWarningIssuer true true = true := by decide
example : publicWarningIssuer true false = false := by decide
```

</details>

> 第三十三条　气象灾害发生后，市及区（市）县人民政府可以根据应急处置的需要，依法采取下列措施：
> （一）组织人员撤离、疏散，转移重要财产；
> （二）关闭或者限制使用易受气象灾害危害的场所；
> （三）决定停工、停业、停课；
> （四）实行交通管制；
> （五）依法临时征用房屋、运输工具、设施设备和场地等应急救援所需的物品；
> （六）法律、法规规定的其他措施。

[第 33 条 · 灾害发生后依法采取的列举应急措施 · 查看 Lean 形式化](大连市气象灾害防御条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 灾害发生后依法采取的列举应急措施。市或区县层级政府在灾害发生后可根据应急处置需要依法采取列举措施 -/
def listedEmergencyMeasure
    (eligibleGovernment disasterOccurred responseNeeded lawful : Bool) : Bool :=
  eligibleGovernment && disasterOccurred && responseNeeded && lawful

theorem emergencyNeedRequired (eligibleGovernment disasterOccurred lawful : Bool) :
    listedEmergencyMeasure eligibleGovernment disasterOccurred false lawful = false := by
  simp [listedEmergencyMeasure]

example : listedEmergencyMeasure true true true true = true := by decide
example : listedEmergencyMeasure true false true true = false := by decide
```

</details>

### [大连市水土保持条例](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115)

索引公布日 2021-08-04，施行日 2021-10-01。

> 第十六条　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等土地开发整理方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中设置水土保持篇章，提出水土流失防治的对策和措施，并在规划论证时征求同级人民政府水行政主管部门意见。
> 未提出水土流失预防和治理的专项对策和措施，或者提出的专项对策和措施不符合要求的，规划审批机关应当要求其补充或者修改；不补充或者修改的，规划审批机关不予批准。
> 3.  预防

[第 16 条 · 水土流失防治专项对策和措施的审批补正 · 查看 Lean 形式化](大连市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土流失防治专项对策和措施的审批补正。缺少专项措施或措施不符合要求时应要求补正，未补正则不批准 -/
def requiresPlanCorrection (submitted meetsRequirements : Bool) : Bool :=
  !submitted || !meetsRequirements

def mustRefusePlan (submitted meetsRequirements corrected : Bool) : Bool :=
  requiresPlanCorrection submitted meetsRequirements && !corrected

theorem deficientUncorrectedPlanMustBeRefused (submitted : Bool) :
    mustRefusePlan submitted false false = true := by
  simp [mustRefusePlan, requiresPlanCorrection]

example : mustRefusePlan false false false = true := by decide
example : mustRefusePlan true false true = false := by decide
example : mustRefusePlan true true false = false := by decide
```

</details>

> 第二十九条　确需在批准的水土保持方案确定的专门存放地外新设弃渣场的，生产建设单位可以在征得有关区（市）县人民政府水行政主管部门同意后先行使用，同步做好防护措施，确保不产生水土流失危害，并及时向原审批部门办理变更审批手续。
> 4.  治理

[第 29 条 · 已批准方案存放地外的新弃渣场 · 查看 Lean 形式化](大连市水土保持条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准方案存放地外的新弃渣场。确需新设且得到有关区县主管部门同意后才可先行使用，先行使用还应同步防护并及时办理变更审批 -/
def mayUseNewSiteEarly (necessaryOutsideApprovedSite authorityConsent : Bool) : Bool :=
  necessaryOutsideApprovedSite && authorityConsent

def earlyUseMeetsConditions (necessaryOutsideApprovedSite authorityConsent
    concurrentProtection preventsErosionHarm timelyAmendmentProcedure : Bool) : Bool :=
  mayUseNewSiteEarly necessaryOutsideApprovedSite authorityConsent &&
    concurrentProtection && preventsErosionHarm && timelyAmendmentProcedure

theorem noEarlyUseWithoutConsent (necessaryOutsideApprovedSite : Bool) :
    mayUseNewSiteEarly necessaryOutsideApprovedSite false = false := by
  simp [mayUseNewSiteEarly]

example : earlyUseMeetsConditions true true true true true = true := by decide
example : earlyUseMeetsConditions true true true true false = false := by decide
example : mayUseNewSiteEarly true false = false := by decide
```

</details>

### [大连市水资源管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084)

索引公布日 2017-10-16，施行日 2018-01-01。

> 第二十四条　严格控制地下水开采。新建地下水取水工程应当经过科学论证，防止地面沉降、水体污染和海水入侵。
> 在省人民政府划定的地下水资源保护区及其以外的公共供水管网覆盖的区域，可以利用水库、江河等地表水的区域，以及无防止地下水资源污染措施和设施的区域，不得批准新建地下水取水工程。但应急取水、地温空调取水以及开采矿泉水、地热温泉等对水质有特殊要求的取水工程除外。
> 在公共供水管网、地表水供水能够满足用水需求的地区，还应当限期封闭原有地下水取水工程。

[第 24 条 · 新建地下水取水工程的区域禁批与例外 · 查看 Lean 形式化](大连市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建地下水取水工程的区域禁批与例外。有任一禁批区域条件且无列明例外时，适用该款禁批规则 -/
def areaBarsNewGroundwaterProject (protectedArea publicNetworkOutsideProtectedArea
    surfaceWaterAvailable lacksPollutionPrevention listedException : Bool) : Bool :=
  (protectedArea || publicNetworkOutsideProtectedArea || surfaceWaterAvailable ||
    lacksPollutionPrevention) && !listedException

theorem listedGroundwaterExceptionRemovesAreaBar (protectedArea
    publicNetworkOutsideProtectedArea surfaceWaterAvailable lacksPollutionPrevention : Bool) :
    areaBarsNewGroundwaterProject protectedArea publicNetworkOutsideProtectedArea
      surfaceWaterAvailable lacksPollutionPrevention true = false := by
  simp [areaBarsNewGroundwaterProject]

example : areaBarsNewGroundwaterProject false true false false false = true := by decide
example : areaBarsNewGroundwaterProject true false false false true = false := by decide
```

</details>

> 第二十九条　下列取水不需要办理取水许可：
> （一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；
> （二）农村家庭生活和零星散养、圈养畜禽饮用水等年取水量低于一千立方米；
> （三）法律、法规规定的其他情形。
> 前款各项取水，不得妨碍公共用水、环境安全或者损害他人用水合法权益。

[第 29 条 · 免办理取水许可的取水及限制 · 查看 Lean 形式化](大连市水资源管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免办理取水许可的取水及限制。按本集体水塘水库、低于一千立方米的列明农村用水和其他法定情形判定免证，另检查公共与他人用水限制 -/
def exemptFromWaterPermit (collectiveOwnPondOrReservoir ruralListedUse
    otherStatutoryExemption : Bool) (annualCubicMetres : Nat) : Bool :=
  collectiveOwnPondOrReservoir ||
    (ruralListedUse && decide (annualCubicMetres < 1000)) || otherStatutoryExemption

def exemptWaterUseMeetsRestrictions (collectiveOwnPondOrReservoir ruralListedUse
    otherStatutoryExemption : Bool) (annualCubicMetres : Nat)
    (obstructsPublicSupply harmsEnvironmentalSafety harmsOthersWaterRights : Bool) : Bool :=
  exemptFromWaterPermit collectiveOwnPondOrReservoir ruralListedUse
    otherStatutoryExemption annualCubicMetres &&
    !(obstructsPublicSupply || harmsEnvironmentalSafety || harmsOthersWaterRights)

theorem noRuralVolumeExemptionAtOrAboveThreshold (annualCubicMetres : Nat)
    (h : 1000 ≤ annualCubicMetres) :
    exemptFromWaterPermit false true false annualCubicMetres = false := by
  simp [exemptFromWaterPermit, Nat.not_lt.mpr h]

example : exemptWaterUseMeetsRestrictions false true false 999 false false false = true := by decide
example : exemptFromWaterPermit false true false 1000 = false := by decide
example : exemptWaterUseMeetsRestrictions true false false 1200 false false true = false := by decide
```

</details>

### [大连市法律援助条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1)

国家库快照版本 4028abcc612777930161280210c443a1。

> 第十二条　公民申请法律援助的经济困难标准，按照申请人家庭成员人均收入不足居住地居民最低生活保障标准的二倍确定。

[第 12 条 · 经济困难收入门槛 · 查看 Lean 形式化](大连市法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济困难收入门槛。以同一计量单位比较家庭成员人均收入与居住地低保标准的二倍 -/
def economicHardship (perCapitaIncome localMinimum : Nat) : Prop :=
  perCapitaIncome < 2 * localMinimum

theorem twiceTheMinimumIsExcluded (localMinimum : Nat) :
    ¬ economicHardship (2 * localMinimum) localMinimum :=
  Nat.lt_irrefl _

example : economicHardship 1999 1000 := by
  unfold economicHardship
  decide
example : ¬ economicHardship 2000 1000 := by
  unfold economicHardship
  decide
```

</details>

> 第十八条　申请法律援助的公民持有下列证件或者证明材料的，无须提交经济状况证明表：
> （一）城乡居民最低生活保障证或者农村"五保"供养证；
> （二）人民法院给予申请人司法救助的决定；
> （三）在社会福利机构中由政府出资供养或者由慈善机构出资供养的证明；
> （四）残疾人证和申请人住所地或者经常居住地的村民委员会、居民委员会出具的无固定生活来源的证明；
> （五）依靠政府或者单位给付抚恤金生活的证明；
> （六）因自然灾害等原因导致生活出现暂时困难，正在接受政府临时救济的证明；
> （七）法律、法规以及省人民政府规定的能够证明法律援助申请人经济困难的其他证件、证明材料。

[第 18 条 · 第四项的经济状况证明表免交凭证 · 查看 Lean 形式化](大连市法律援助条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项的经济状况证明表免交凭证。残疾人证须与住所地或者经常居住地的村委会或居委会出具的无固定生活来源证明共同具备 -/
def itemFourWaiver (disabilityCard domicileCertificate usualResidenceCertificate : Bool) :
    Bool :=
  disabilityCard && (domicileCertificate || usualResidenceCertificate)

theorem usualResidenceCertificateSufficesWithDisabilityCard (domicileCertificate : Bool) :
    itemFourWaiver true domicileCertificate true = true := by
  cases domicileCertificate <;> rfl

example : itemFourWaiver true false true = true := rfl
example : itemFourWaiver true false false = false := rfl
example : itemFourWaiver false true true = false := rfl
```

</details>

### [大连市海域使用管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede)

国家库快照版本 4028abcc61277793016127fdcc173ede。

> 第三条　在本市管理海域范围内持续使用特定海域3个月以上的排他性用海活动，适用本条例。

[第 3 条 · 条例适用范围 · 查看 Lean 形式化](大连市海域使用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。以本市管理范围、排他性和持续使用不少于三个月共同确定适用范围 -/
def seaUseWithinScope (withinCityWaters exclusive : Bool) (continuousMonths : Nat) : Prop :=
  withinCityWaters = true ∧ exclusive = true ∧ 3 ≤ continuousMonths

theorem threeMonthsMeetsDurationThreshold :
    seaUseWithinScope true true 3 := by
  unfold seaUseWithinScope
  decide

example : seaUseWithinScope true true 4 := by
  unfold seaUseWithinScope
  decide
example : ¬ seaUseWithinScope true true 2 := by
  unfold seaUseWithinScope
  decide
example : ¬ seaUseWithinScope true false 3 := by
  unfold seaUseWithinScope
  decide
```

</details>

> 第十五条　海域使用实行分级审批：
> （一）围海30公顷以下和不改变海域自然属性300公顷以下的项目用海，由区（市）县人民政府批准，报市人民政府备案；
> （二）围海30公顷以上60公顷以下和不改变海域自然属性300公顷以上500公顷以下的项目用海，由市人民政府批准，报省人民政府备案。
> 前款所称"以下"不包括本数在内。

[第 15 条 · 第一款围海和不改变海域自然属性项目的分级审批 · 查看 Lean 形式化](大连市海域使用管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款围海和不改变海域自然属性项目的分级审批。按两类项目分别比较面积下限及排除上限，并记录审批和备案机关；用百分之一公顷为面积单位 -/
inductive SeaUseKind where
  | enclosure | naturalAttributesUnchanged

inductive ApprovalAndFiling where
  | districtApprovalCityFiling | cityApprovalProvinceFiling
  deriving DecidableEq

def approvalAndFiling (use : SeaUseKind) (areaInHundredthsOfHectare : Nat) :
    Option ApprovalAndFiling :=
  let (cityMinimum, cityUpperBound) := match use with
    | .enclosure => (3000, 6000)
    | .naturalAttributesUnchanged => (30000, 50000)
  if areaInHundredthsOfHectare < cityMinimum then
    some .districtApprovalCityFiling
  else if areaInHundredthsOfHectare < cityUpperBound then
    some .cityApprovalProvinceFiling
  else
    none

theorem enclosureAtThirtyMovesToCity :
    approvalAndFiling .enclosure 3000 = some .cityApprovalProvinceFiling := by decide

example : approvalAndFiling .enclosure 2999 = some .districtApprovalCityFiling := by decide
example : approvalAndFiling .enclosure 6000 = none := by decide
example : approvalAndFiling .naturalAttributesUnchanged 30000 =
    some .cityApprovalProvinceFiling := by decide
example : approvalAndFiling .naturalAttributesUnchanged 50000 = none := by decide
```

</details>

### [大连市海洋环境保护条例](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b)

索引公布日 2020-08-12，施行日 2021-01-01。

> 第十六条　市生态环境、自然资源、农业农村等主管部门以及海事管理机构对污染损害海洋生态环境的违法行为或者海洋污染事故，可以进行联合调查。
> 因陆源污染物或者船舶污染事故给渔业造成损害的，生态环境主管部门或者海事管理机构调查处理时，应当吸收农业农村主管部门参加。
> 前款规定的海洋污染事故以外的渔业污染事故，农业农村主管部门调查处理时，涉及其他主管部门的，应当吸收其他主管部门参加。

[第 16 条 · 第二、三款的部门参加程序 · 查看 Lean 形式化](大连市海洋环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款的部门参加程序。陆源污染物或者船舶污染事故致渔业损害且由生态环境或者海事机构调查处理时，应吸收农业农村主管部门。其余渔业污染事故由农业农村主管部门调查处理且涉及其他主管部门时，应吸收所涉部门。 -/
inductive MarineInvestigator where
  | environment | maritime | agriculture | other

inductive RequiredParticipant where
  | agriculture | affectedAuthorities | none
deriving DecidableEq

def requiredMarineParticipant (landSourceOrShipAccident harmedFishery otherFisheryPollution
    otherAuthorityInvolved : Bool) (investigator : MarineInvestigator) : RequiredParticipant :=
  if landSourceOrShipAccident && harmedFishery then
    match investigator with
    | .environment | .maritime => .agriculture
    | _ => .none
  else
    match investigator with
    | .agriculture =>
      if otherFisheryPollution && otherAuthorityInvolved then .affectedAuthorities else .none
    | _ => .none

theorem maritimeInvestigationRequiresAgriculture (otherPollution involved : Bool) :
    requiredMarineParticipant true true otherPollution involved .maritime = .agriculture := rfl

example : requiredMarineParticipant false true true true .agriculture = .affectedAuthorities := by decide
example : requiredMarineParticipant false true true false .agriculture = .none := by decide
```

</details>

> 第三十二条　在滨海湿地内从事生态旅游、科普教育、生产经营等活动，应当符合法律法规规定以及湿地保护规划，不得超出滨海湿地承载能力、改变滨海湿地生态系统基本功能或者破坏海洋生物生存环境。

[第 32 条 · 滨海湿地内活动的条件 · 查看 Lean 形式化](大连市海洋环境保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 滨海湿地内活动的条件。活动须符合法律法规及保护规划，且不能超出承载能力、改变基本功能或破坏海洋生物生存环境。 -/
def wetlandActivityComplies
    (meetsLaw meetsPlan withinCapacity changesBasicFunction harmsHabitat : Bool) : Bool :=
  meetsLaw && meetsPlan && withinCapacity && !changesBasicFunction && !harmsHabitat

theorem habitatDamagePreventsCompliance (meetsLaw meetsPlan withinCapacity changesBasicFunction : Bool) :
    wetlandActivityComplies meetsLaw meetsPlan withinCapacity changesBasicFunction true = false := by
  simp [wetlandActivityComplies]

example : wetlandActivityComplies true true true false false = true := by decide
example : wetlandActivityComplies true false true false false = false := by decide
```

</details>

### [大连市消防条例](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d)

索引公布日 2021-06-10，施行日 2021-06-10。

> 第十四条　国务院住房和城乡建设主管部门规定的特殊建设工程，建设单位应当将消防设计文件报送住房和城乡建设主管部门审查，住房和城乡建设主管部门依法对审查的结果负责。
> 前款规定以外的其他建设工程，建设单位申请领取施工许可证或者申请批准开工报告时应当提供满足施工需要的消防设计图纸及技术资料。

[第 14 条 · 建设工程消防设计报审与申请材料程序 · 查看 Lean 形式化](大连市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程消防设计报审与申请材料程序。特殊建设工程须报送消防设计文件审查，其他工程在申请施工许可证或者申请批准开工报告时须提供图纸及技术资料。 -/
inductive DesignFilingRequirement where
  | submitForReview | providePlansAndTechnicalMaterials | none
deriving DecidableEq

def designFilingRequirement (specialProject appliesForPermit appliesForStartReport : Bool) :
    DesignFilingRequirement :=
  if specialProject then .submitForReview
  else if appliesForPermit || appliesForStartReport then .providePlansAndTechnicalMaterials
  else .none

theorem otherProjectStartReportRequiresDocuments (appliesForPermit : Bool) :
    designFilingRequirement false appliesForPermit true = .providePlansAndTechnicalMaterials := by
  cases appliesForPermit <;> rfl

example : designFilingRequirement true false false = .submitForReview := by decide
example : designFilingRequirement false false false = .none := by decide
```

</details>

> 第三十六条　禁止下列违反消防安全管理的行为：
> 公共娱乐场所、高层公共建筑使用瓶装液化气，地下建筑使用液化气作燃料；
> 公众聚集场所使用塑料容器贮存汽油、酒精或者使用可燃气体充填气球及其他漂浮物；
> 餐饮场所在餐厅内使用燃气钢瓶或者液体燃料。

[第 36 条 · 消防安全场所禁止行为 · 查看 Lean 形式化](大连市消防条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防安全场所禁止行为。条例在公共娱乐场所等及餐厅等场所禁止列明的危险燃料使用行为 -/
def dalianFireSafetyProhibitedConduct (publicEntertainment highRisePublicBuilding bottledLiquefiedGasUse undergroundBuilding liquefiedGasFuel diningRoom prohibitedFuelUse : Bool) : Bool :=
  ((publicEntertainment || highRisePublicBuilding) && bottledLiquefiedGasUse) || (undergroundBuilding && liquefiedGasFuel) || (diningRoom && prohibitedFuelUse)

theorem dalianFireSafetyProhibitedConductBoundary :
    dalianFireSafetyProhibitedConduct true true true true true true true = true ∧ dalianFireSafetyProhibitedConduct true true false true false true false = false := by decide

example : dalianFireSafetyProhibitedConduct true true true true true true true = true := by decide
example : dalianFireSafetyProhibitedConduct true true false true false true false = false := by decide
```

</details>

> 第三十七条　建筑物、场所符合建造或者改造当时的消防技术标准强制性要求，但不符合现行消防技术标准强制性要求，有下列情形之一的，消防救援机构可以责令限期改正：
> 属于人员密集场所且存在较高火灾风险的；
> 附设在其他建筑内，严重影响整个建筑消防安全的；
> 其他严重影响公共消防安全确需整改的。

[第 37 条 · 消防救援机构责令限期改正的酌处条件 · 查看 Lean 形式化](大连市消防条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防救援机构责令限期改正的酌处条件。原符合建造或者改造时强制性要求而现不符合时，还须具有本条所列任一情形。 -/
def mayOrderCorrection (metHistoricalRequirements meetsCurrentRequirements crowdedVenue higherRisk
    withinAnotherBuilding seriousEffectOnBuilding otherSeriousPublicRiskNeedingCorrection : Bool) : Bool :=
  metHistoricalRequirements && !meetsCurrentRequirements &&
    ((crowdedVenue && higherRisk) || (withinAnotherBuilding && seriousEffectOnBuilding) ||
      otherSeriousPublicRiskNeedingCorrection)

theorem currentComplianceExcludesThisCorrectionGround
    (historical crowded risk attached affects other : Bool) :
    mayOrderCorrection historical true crowded risk attached affects other = false := by
  simp [mayOrderCorrection]

example : mayOrderCorrection true false true true false false false = true := by decide
example : mayOrderCorrection true false true false true false false = false := by decide
```

</details>

### [大连市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e)

索引公布日 2025-04-09，施行日 2025-06-01。

> 第二十条　市及区（市）县人民政府自然资源、海洋主管部门应当会同其他有关部门，开展湿地范围内互花米草等外来物种、有害生物的调查监测、防治检疫等工作，制定并组织实施防控预警与应急处置方案，消除对湿地生态系统的危害。

[第 20 条 · 湿地主管部门会同有关部门履行的方案管理义务 · 查看 Lean 形式化](大连市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地主管部门会同有关部门履行的方案管理义务。分别记录会同有关部门、制定方案和组织实施方案 -/
structure WetlandPlanAdministration where
  coordinatedWithRelevantDepartments : Bool
  formulatedPlan : Bool
  organizedImplementation : Bool

def WetlandPlanAdministration.complete (work : WetlandPlanAdministration) : Bool :=
  work.coordinatedWithRelevantDepartments && work.formulatedPlan &&
    work.organizedImplementation

theorem formulationAloneDoesNotCompleteWetlandPlanDuty (work : WetlandPlanAdministration)
    (h : work.organizedImplementation = false) : work.complete = false := by
  simp [WetlandPlanAdministration.complete, h]

example : WetlandPlanAdministration.complete ⟨true, true, true⟩ = true := by decide
example : WetlandPlanAdministration.complete ⟨true, true, false⟩ = false := by decide
```

</details>

### [大连市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253)

索引公布日 2023-05-31，施行日 2023-05-31。

> 第十六条　依法办理不动产登记或者依据《中华人民共和国民法典》第二编第二章第三节规定取得建筑物专有部分所有权的人，应当认定为业主。
> 尚未登记取得所有权，但基于与建设单位之间的商品房买卖民事法律行为已经合法占有建筑物专有部分的人，可以认定为业主。

[第 16 条 · 业主认定的法定和可以认定情形 · 查看 Lean 形式化](大连市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主认定的法定和可以认定情形。将应当认定的两项法定依据与尚未登记且基于和建设单位的商品房买卖已经合法占有的情形分开 -/
structure OwnershipFacts where
  registeredOwnership : Bool
  acquiredUnderCitedCivilCodeProvision : Bool
  commercialHousingSaleWithDeveloper : Bool
  lawfulPossessionOfExclusivePart : Bool

def OwnershipFacts.mandatoryRecognition (f : OwnershipFacts) : Bool :=
  f.registeredOwnership || f.acquiredUnderCitedCivilCodeProvision

def OwnershipFacts.discretionaryRoute (f : OwnershipFacts) : Bool :=
  !f.registeredOwnership && f.commercialHousingSaleWithDeveloper &&
    f.lawfulPossessionOfExclusivePart

theorem discretionaryOwnerRecognitionRequiresSaleAndPossession (f : OwnershipFacts)
    (h : f.discretionaryRoute = true) :
    f.commercialHousingSaleWithDeveloper = true ∧ f.lawfulPossessionOfExclusivePart = true := by
  simp [OwnershipFacts.discretionaryRoute, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : OwnershipFacts.discretionaryRoute ⟨false, false, true, true⟩ = true := by decide
example : OwnershipFacts.discretionaryRoute ⟨false, false, true, false⟩ = false := by decide
```

</details>

> 第六十八条　业主委员会作出的决定，违反法律、法规规定或者业主大会决定，给业主、物业服务人造成损害的，由签字同意该决定的业主委员会委员承担民事责任；严重损害业主合法权益或者严重影响公共秩序的，依法追究相关责任。

[第 68 条 · 业主委员会决议导致签字委员承担民事责任的情形 · 查看 Lean 形式化](大连市物业管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主委员会决议导致签字委员承担民事责任的情形。违法违规或违反业主大会决定、造成法定对象损害，且委员签字同意三项均为民事责任触发条件 -/
structure CommitteeDecisionFacts where
  violatesLawOrRegulation : Bool
  violatesOwnersAssemblyDecision : Bool
  harmsOwnerOrServiceProvider : Bool
  memberSignedConsent : Bool

def CommitteeDecisionFacts.triggersCivilLiability (f : CommitteeDecisionFacts) : Bool :=
  (f.violatesLawOrRegulation || f.violatesOwnersAssemblyDecision) &&
    f.harmsOwnerOrServiceProvider && f.memberSignedConsent

theorem civilLiabilityUnderArticleRequiresSignedConsent (f : CommitteeDecisionFacts)
    (h : f.triggersCivilLiability = true) : f.memberSignedConsent = true := by
  simp [CommitteeDecisionFacts.triggersCivilLiability, Bool.and_eq_true] at h
  exact h.2

example : CommitteeDecisionFacts.triggersCivilLiability ⟨false, true, true, true⟩ = true := by decide
example : CommitteeDecisionFacts.triggersCivilLiability ⟨true, false, true, false⟩ = false := by decide
```

</details>

### [大连市特种海产品资源保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df)

索引公布日 2017-06-06，施行日 2017-06-06。

> 第五条　市及区(市)县海洋渔业行政管理部门是本级人民政府负责特种海产品资源保护管理的行政主管部门，其所属的渔政监督管理机构具体负责特种海产品资源的保护和监督检查等管理工作，并依法调查处理禁渔期内销售非法捕捞特种海产品的行为。
> 各级公安、工商行政管理等有关部门应当按照职责分工，密切配合渔政监督管理机构，依照国家法律、法规和本条例的规定，加强对特种海产品资源的保护和管理，查处破坏特种海产品资源的违法行为。

[第 5 条 · 第一款所涉渔政监督管理机构调查处理事项 · 查看 Lean 形式化](大连市特种海产品资源保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所涉渔政监督管理机构调查处理事项。调查处理禁渔期内销售非法捕捞特种海产品的行为 -/
def isFisherySalesInvestigationCase
    (sale duringClosedSeason specialProduct illegallyCaught : Bool) : Bool :=
  sale && duringClosedSeason && specialProduct && illegallyCaught

theorem lawfulCatchExcludedFromSalesCase
    (sale duringClosedSeason specialProduct : Bool) :
    isFisherySalesInvestigationCase sale duringClosedSeason specialProduct false = false := by
  simp [isFisherySalesInvestigationCase]

example : isFisherySalesInvestigationCase true true true true = true := by decide
example : isFisherySalesInvestigationCase true false true true = false := by decide
```

</details>

> 第八条　采捕特种海产品，不得小于下列规格：
> 刺参，鲜品全长十七厘米或重量为150克；
> 皱纹盘鲍，壳长七厘米；
> 栉孔扇贝，壳长六厘米；
> 光棘球海胆，壳径五厘米；
> 海刺猬，壳径五厘米；
> 香螺，壳高八厘米；
> 脉红螺，壳高八厘米；
> 魁蚶，壳长六厘米；
> 栉江珧，壳长十七厘米。

[第 8 条 · 特种海产品法定采捕规格 · 查看 Lean 形式化](大连市特种海产品资源保护管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特种海产品法定采捕规格。刺参鲜品全长至少十七厘米或重量至少一百五十克，其余物种按条示壳长或壳径壳高核验 -/
inductive SpecialtySeafood where
  | seaCucumber | abalone | scallop | urchin | heartUrchin | whelk | redWhelk | arkClam | penShell

def specialtySeafoodMeetsSize (species : SpecialtySeafood) (specifiedCentimeters grams : Nat) : Bool :=
  match species with
  | .seaCucumber => decide (17 ≤ specifiedCentimeters ∨ 150 ≤ grams)
  | .abalone => decide (7 ≤ specifiedCentimeters)
  | .scallop | .arkClam => decide (6 ≤ specifiedCentimeters)
  | .urchin | .heartUrchin => decide (5 ≤ specifiedCentimeters)
  | .whelk | .redWhelk => decide (8 ≤ specifiedCentimeters)
  | .penShell => decide (17 ≤ specifiedCentimeters)

theorem seaCucumberAlternativeThresholds :
    specialtySeafoodMeetsSize .seaCucumber 17 149 = true ∧
    specialtySeafoodMeetsSize .seaCucumber 16 150 = true ∧
    specialtySeafoodMeetsSize .seaCucumber 16 149 = false := by decide

example : specialtySeafoodMeetsSize .abalone 7 0 = true := by decide
example : specialtySeafoodMeetsSize .penShell 16 1000 = false := by decide
```

</details>

### [大连市环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4)

索引公布日 2024-10-09，施行日 2024-10-09。

> 第二十五条　企业事业单位和其他生产经营者超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物，生态环境主管部门可以责令其采取限制生产、停产整治等措施；情节严重的，报经有批准权的人民政府批准，对其作出责令停业、关闭的决定。

[第 25 条 · 超标或超总量排放案件中的限制生产、停产整治以及停业、关闭 · 查看 Lean 形式化](大连市环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超标或超总量排放案件中的限制生产、停产整治以及停业、关闭。把超排放标准与超重点污染物排放总量任一项作为基础条件；停业、关闭另需情节严重及有批准权的人民政府批准 -/
structure ExcessEmissionCase where
  exceedsStandard : Bool
  exceedsKeyPollutantCap : Bool
  serious : Bool
  competentGovernmentApproved : Bool

def eligibleForProductionRestrictions (f : ExcessEmissionCase) : Bool :=
  f.exceedsStandard || f.exceedsKeyPollutantCap

def eligibleForClosureDecision (f : ExcessEmissionCase) : Bool :=
  eligibleForProductionRestrictions f && f.serious && f.competentGovernmentApproved

theorem closureRequiresGovernmentApproval (f : ExcessEmissionCase)
    (approval : f.competentGovernmentApproved = false) :
    eligibleForClosureDecision f = false := by
  simp [eligibleForClosureDecision, approval]

example : eligibleForClosureDecision ⟨false, true, true, true⟩ = true := by decide
example : eligibleForClosureDecision ⟨true, false, true, false⟩ = false := by decide
example : eligibleForProductionRestrictions ⟨true, false, true, false⟩ = true := by decide
```

</details>

> 第四十条　建立和完善生态环境损害赔偿制度。排污单位或者个人违反环境保护法律、法规规定，除依法承担相应的刑事责任、行政责任外，造成环境损害或者生态破坏的，还应当承担相应的生态环境损害赔偿责任。

[第 40 条 · 排污单位或者个人的生态环境损害赔偿责任 · 查看 Lean 形式化](大连市环境保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污单位或者个人的生态环境损害赔偿责任。以违反环境保护法律法规并造成环境损害或生态破坏作为该项赔偿责任的事实条件 -/
def triggersEcologicalCompensation
    (violatesEnvironmentalLaw causedEnvironmentalDamage causedEcologicalDestruction : Bool) :
    Bool :=
  violatesEnvironmentalLaw && (causedEnvironmentalDamage || causedEcologicalDestruction)

theorem ecologicalDestructionTriggersCompensation (causedEnvironmentalDamage : Bool) :
    triggersEcologicalCompensation true causedEnvironmentalDamage true = true := by
  simp [triggersEcologicalCompensation]

example : triggersEcologicalCompensation true false true = true := by decide
example : triggersEcologicalCompensation true false false = false := by decide
example : triggersEcologicalCompensation false true true = false := by decide
```

</details>

### [大连市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784)

索引公布日 2020-10-19，施行日 2020-12-01。

> 第三条　本市生活垃圾按照可回收物、厨余垃圾、有害垃圾、其他垃圾标准分类。

[第 3 条 · 生活垃圾的法定分类 · 查看 Lean 形式化](大连市生活垃圾分类管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾的法定分类。按条文明列的四类建立分类标准枚举。 -/
inductive WasteStandard where
  | recyclable | kitchen | hazardous | other
  deriving DecidableEq
def classificationStandards : List WasteStandard :=
  [.recyclable, .kitchen, .hazardous, .other]
theorem allFourStandardsListed (s : WasteStandard) :
    s ∈ classificationStandards := by
  cases s <;> decide
example : WasteStandard.kitchen ∈ classificationStandards := by decide
example : WasteStandard.hazardous ∉ classificationStandards.take 2 := by decide
```

</details>

> 第三十四条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
> （一）机关、团体、企事业单位以及其他组织等的办公和生产经营等场所，单位为管理责任人；
> （二）住宅小区实行物业管理的，物业服务企业为管理责任人；未实行物业管理的，居民委员会为管理责任人；
> （三）行政村所辖区域，村民委员会为管理责任人；
> （四）道路、广场、公园、公共绿地等公共场所，管理部门或者管理部门委托的服务单位为管理责任人；机场、码头、车站以及旅游、文化、体育、娱乐、商业等公共场所，经营管理单位为管理责任人；
> （五）建设工程的施工现场，施工单位为管理责任人。
> 依照前款第二项、第三项规定，管理责任人无法落实管理责任的，由其所在地乡镇人民政府、街道办事处履行管理责任人责任。

[第 34 条 · 第一款第二项、第三项与第二款的责任承接 · 查看 Lean 形式化](大连市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二项、第三项与第二款的责任承接。小区有物业时由物业服务企业负责，无物业时由居民委员会负责，行政村由村民委员会负责。前述主体无法落实管理责任时，由所在地乡镇人民政府或街道办事处履行 -/
inductive CommunitySite where
  | residential (hasPropertyManagement : Bool)
  | administrativeVillage

inductive WasteManager where
  | propertyServiceCompany
  | residentsCommittee
  | villagersCommittee
  | localTownshipOrSubdistrict
  deriving DecidableEq

def communityWasteManager (site : CommunitySite) (originalCanAct : Bool) : WasteManager :=
  if originalCanAct then
    match site with
    | .residential true => .propertyServiceCompany
    | .residential false => .residentsCommittee
    | .administrativeVillage => .villagersCommittee
  else
    .localTownshipOrSubdistrict

theorem localGovernmentTakesOverOnlyWhenOriginalCannotAct
    (site : CommunitySite) (originalCanAct : Bool) :
    communityWasteManager site originalCanAct = .localTownshipOrSubdistrict ↔
      originalCanAct = false := by
  cases site with
  | residential hasPropertyManagement =>
    cases hasPropertyManagement <;> cases originalCanAct <;> decide
  | administrativeVillage =>
    cases originalCanAct <;> decide

example : communityWasteManager (.residential true) false = .localTownshipOrSubdistrict := by decide
example : communityWasteManager (.residential true) true ≠ .localTownshipOrSubdistrict := by decide
example : communityWasteManager (.residential false) true = .residentsCommittee := by decide
example : communityWasteManager .administrativeVillage true = .villagersCommittee := by decide
```

</details>

> 第四十一条　生活垃圾收集、运输服务单位发现所收集的生活垃圾不符合分类标准的，应当要求予以改正；拒不改正的，有权拒绝接收，同时向所在地区（市）县人民政府生活垃圾分类管理主管部门报告，由其及时协调处理。
> 分类处置和资源化利用

[第 41 条 · 发现分类不合标准及拒不改正时的处理程序 · 查看 Lean 形式化](大连市生活垃圾分类管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现分类不合标准及拒不改正时的处理程序。发现分类不合标准后应要求改正。对方拒不改正时有权拒收，同时向所在地区县级主管部门报告，由主管部门及时协调处理 -/
inductive SortingResponse where
  | noAction
  | requestCorrection
  | mayRejectAndMustReport
  deriving DecidableEq

def sortingResponse (foundNoncompliance requestedCorrection refusedCorrection : Bool) :
    SortingResponse :=
  match foundNoncompliance, requestedCorrection, refusedCorrection with
  | true, true, true => .mayRejectAndMustReport
  | true, false, _ => .requestCorrection
  | _, _, _ => .noAction

theorem refusalAndReportRequireUncorrectedViolation
    (foundNoncompliance requestedCorrection refusedCorrection : Bool) :
    sortingResponse foundNoncompliance requestedCorrection refusedCorrection =
      .mayRejectAndMustReport ↔
        foundNoncompliance = true ∧ requestedCorrection = true ∧ refusedCorrection = true := by
  cases foundNoncompliance <;> cases requestedCorrection <;> cases refusedCorrection <;> decide

example : sortingResponse true true true = .mayRejectAndMustReport := by decide
example : sortingResponse true false false = .requestCorrection := by decide
example : sortingResponse true true false ≠ .mayRejectAndMustReport := by decide
example : sortingResponse false true true ≠ .mayRejectAndMustReport := by decide
```

</details>

### [大连市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3)

索引公布日 2021-12-06，施行日 2022-01-01。

> 第十二条　市及有关区（市）县人民政府应当根据畜禽养殖污染防治规划，依法组织划定畜禽禁止养殖区域，并向社会公布。

[第 12 条 · 禁止养殖区域的划定与公布 · 查看 Lean 形式化](大连市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止养殖区域的划定与公布。市及有关区（市）县政府根据污染防治规划依法组织划定并公布 -/
def zoningDutyMet (isResponsibleGovernment followsPlan lawfullyDesignated published : Bool) : Bool :=
  !isResponsibleGovernment || (followsPlan && lawfullyDesignated && published)

theorem no_completion_without_publication (followsPlan lawfullyDesignated : Bool) :
    zoningDutyMet true followsPlan lawfullyDesignated false = false := by
  simp [zoningDutyMet]

example : zoningDutyMet true true true true = true := by decide
example : zoningDutyMet true true false true = false := by decide
```

</details>

> 第十六条　新建、改建、扩建畜禽养殖场、养殖小区，应当符合国土空间规划、畜牧业发展规划和畜禽养殖污染防治规划，满足动物防疫条件，并依法进行环境影响评价。
> 畜禽养殖场所的生产设施用地、附属设施用地应当符合法律法规和设施农用地管理有关规定。

[第 16 条 · 新建、改建、扩建项目和场所设施用地 · 查看 Lean 形式化](大连市畜禽养殖污染防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建项目和场所设施用地。项目须满足三项规划和两项法定条件，用地须符合法律法规和设施农用地管理规定 -/
def projectRequirementsMet
    (spatialPlan livestockPlan pollutionPlan animalHealthConditions impactAssessment : Bool) : Bool :=
  spatialPlan && livestockPlan && pollutionPlan && animalHealthConditions && impactAssessment

def facilityLandRequirementsMet
    (productionLandLawful productionLandManagement ancillaryLandLawful ancillaryLandManagement : Bool) : Bool :=
  productionLandLawful && productionLandManagement && ancillaryLandLawful && ancillaryLandManagement

theorem project_requires_impact_assessment
    (spatialPlan livestockPlan pollutionPlan animalHealthConditions : Bool) :
    projectRequirementsMet spatialPlan livestockPlan pollutionPlan animalHealthConditions false = false := by
  simp [projectRequirementsMet]

example : projectRequirementsMet true true true true true = true := by decide
example : projectRequirementsMet true false true true true = false := by decide
example : facilityLandRequirementsMet true true true true = true := by decide
example : facilityLandRequirementsMet true true true false = false := by decide
```

</details>

> 第四十条　本条例下列用语的含义：
> （一）畜禽，是指国务院畜牧兽医行政主管部门公布的畜禽遗传资源目录内规定的畜禽。
> （二）畜禽养殖废弃物，是指畜禽养殖过程中产生的废弃物，包括粪、尿、垫料、冲洗水、动物尸体、饲料残渣和臭气等。
> （三）畜禽养殖场、养殖小区，是指达到辽宁省人民政府确定的养殖规模标准的畜禽集中饲养场所。
> 畜禽养殖专业户，是指常年生猪存栏量一百头以上不满五百头的从事畜禽养殖活动的单位和个人。
> 畜禽养殖散户，是指常年生猪存栏量十头以上不满一百头的从事畜禽养殖活动的单位和个人。
> 其他畜禽养殖量以折算成猪的当量确定养殖规模。
> （四）畜禽散养密集区，是指以分散养殖单元为主，以畜禽养殖设施或者场所与居民生活区混杂为主要特点，畜禽养殖量与人口数量的比值超过县级人民政府确定的限制值或者畜禽养殖量超过县级人民政府确定的载畜量的区域。

[第 40 条 · 畜禽及养殖相关用语 · 查看 Lean 形式化](大连市畜禽养殖污染防治条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 畜禽及养殖相关用语。按公布目录和产生环节判定畜禽与养殖废弃物，分别按省定集中养殖规模、常年存栏猪当量区间和县定密度限制判定其余用语 -/
def isLivestock (inPublishedResourceCatalogue : Bool) : Bool := inPublishedResourceCatalogue

def isLivestockWaste (isWaste generatedDuringFarming : Bool) : Bool :=
  isWaste && generatedDuringFarming

def isFarmOrCommunity (centralizedSite meetsProvincialScale : Bool) : Bool :=
  centralizedSite && meetsProvincialScale

def isProfessionalHousehold (engagesInFarming : Bool) (yearRoundPigEquivalent : Nat) : Bool :=
  engagesInFarming && decide (100 ≤ yearRoundPigEquivalent ∧ yearRoundPigEquivalent < 500)

def isSmallHousehold (engagesInFarming : Bool) (yearRoundPigEquivalent : Nat) : Bool :=
  engagesInFarming && decide (10 ≤ yearRoundPigEquivalent ∧ yearRoundPigEquivalent < 100)

def isDenseDispersedArea
    (predominantlyDispersed mixedWithResidential ratioExceedsCountyLimit
      stockExceedsCountyCapacity : Bool) : Bool :=
  predominantlyDispersed && mixedWithResidential &&
    (ratioExceedsCountyLimit || stockExceedsCountyCapacity)

theorem one_hundred_is_professional_only :
    isProfessionalHousehold true 100 = true ∧ isSmallHousehold true 100 = false := by decide

example : isSmallHousehold true 10 = true := by decide
example : isSmallHousehold true 9 = false := by decide
example : isProfessionalHousehold true 499 = true := by decide
example : isProfessionalHousehold true 500 = false := by decide
example : isDenseDispersedArea true true false true = true := by decide
example : isDenseDispersedArea true true false false = false := by decide
```

</details>

### [大连市知识产权保护与促进条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93)

索引公布日 2025-10-12，施行日 2025-12-01。

> 第五条　市及区（市）县人民政府知识产权主管部门负责统筹协调本行政区域内知识产权保护与促进工作，依法承担专利、商标、地理标志、商业秘密等保护与促进的具体工作。
> 市及区（市）县著作权主管部门依法承担著作权的保护与促进的具体工作。
> 市及区（市）县人民政府农业农村、自然资源主管部门依法承担植物新品种的保护与促进的具体工作。
> 市及区（市）县人民政府发展改革、教育、科技、工业和信息化、公安、司法行政、财政、人力资源和社会保障、海洋发展、商务、文化和旅游等其他有关主管部门按照职责分工，负责知识产权保护与促进相关工作。
> 本条第二款、第三款规定的部门以下统称知识产权管理部门。

[第 5 条 · 第二款、第三款和第五款 · 查看 Lean 形式化](大连市知识产权保护与促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款、第三款和第五款。著作权、农业农村、自然资源主管部门属于本条例统称的知识产权管理部门，具体职责依主题区分 -/
inductive IPDepartment where
  | copyright | agriculture | naturalResources | other
  deriving DecidableEq

inductive IPSubject where
  | copyright | plantVarieties
  deriving DecidableEq

def ipManagementDepartment (department : IPDepartment) : Prop :=
  department = .copyright ∨ department = .agriculture ∨ department = .naturalResources

def managesListedSubject (department : IPDepartment) (subject : IPSubject) : Prop :=
  (department = .copyright ∧ subject = .copyright) ∨
    ((department = .agriculture ∨ department = .naturalResources) ∧ subject = .plantVarieties)

theorem agricultureManagementRole :
    ipManagementDepartment .agriculture ∧ managesListedSubject .agriculture .plantVarieties := by
  unfold ipManagementDepartment managesListedSubject
  decide

example : managesListedSubject .copyright .copyright := by
  unfold managesListedSubject
  decide

example : ¬ managesListedSubject .naturalResources .copyright := by
  unfold managesListedSubject
  decide
```

</details>

> 第十五条　市及区（市）县人民政府知识产权主管部门、知识产权管理部门应当会同公安机关及有管辖权的人民法院、人民检察院建立健全知识产权行政保护与司法保护衔接机制，加强行政机关和司法机关在案件移送、线索通报、信息共享等方面的协作联动。

[第 15 条 · 行政保护与司法保护衔接机制 · 查看 Lean 形式化](大连市知识产权保护与促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政保护与司法保护衔接机制。应会同公安机关和有管辖权的法院、检察院建立衔接机制，并加强三项列举的协作 -/
def ipCoordinationParticipants (police competentCourt competentProcuratorate : Bool) : Prop :=
  police = true ∧ competentCourt = true ∧ competentProcuratorate = true

def ipCoordinationPractices (caseTransfers leadNotices informationSharing : Bool) : Prop :=
  caseTransfers = true ∧ leadNotices = true ∧ informationSharing = true

theorem coordinationRequiresCompetentCourt (police competentProcuratorate : Bool) :
    ¬ ipCoordinationParticipants police false competentProcuratorate := by
  intro participants
  cases participants.2.1

example : ipCoordinationParticipants true true true ∧ ipCoordinationPractices true true true := by
  unfold ipCoordinationParticipants ipCoordinationPractices
  decide

example : ¬ ipCoordinationPractices true false true := by
  unfold ipCoordinationPractices
  decide
```

</details>

### [大连市社会信用条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8)

索引公布日 2024-10-09，施行日 2024-10-09。

> 第十二条　失信信息主要包括下列内容：
> （一）违反信用承诺制度受到责任追究的信息；
> （二）欠缴依法应当缴纳的税款、社会保险费、行政事业性收费、政府性基金等信息；
> （三）以欺骗、贿赂等不正当手段取得行政许可、行政确认、行政给付、行政奖励的信息；
> （四）适用一般程序作出的行政处罚信息，但违法行为轻微或者主动消除、减轻违法行为危害后果的除外；
> （五）不履行行政决定而被依法行政强制执行的，或者不履行生效的司法裁判文书和仲裁文书的信息；
> （六）经人民法院生效判决认定构成犯罪的信息；
> （七）法律、法规或者国家有关规定确定的其他失信信息。

[第 12 条 · 第四项 · 查看 Lean 形式化](大连市社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。一般程序行政处罚列入该项失信信息，轻微违法或主动消除、减轻危害后果的除外 -/
def generalProcedurePenaltyEntry
    (generalProcedure minor voluntaryElimination voluntaryMitigation : Bool) : Prop :=
  generalProcedure = true ∧ minor = false ∧
    voluntaryElimination = false ∧ voluntaryMitigation = false

theorem voluntaryMitigationExcludesPenaltyEntry (generalProcedure minor voluntaryElimination : Bool) :
    ¬ generalProcedurePenaltyEntry generalProcedure minor voluntaryElimination true := by
  intro entry
  cases entry.2.2.2

example : generalProcedurePenaltyEntry true false false false := by
  unfold generalProcedurePenaltyEntry
  decide

example : ¬ generalProcedurePenaltyEntry true true false false := by
  unfold generalProcedurePenaltyEntry
  decide

example : ¬ generalProcedurePenaltyEntry true false true false := by
  unfold generalProcedurePenaltyEntry
  decide
```

</details>

> 第十四条　公共信用信息提供主体负责记录本单位履行职责和提供服务过程中生成的公共信用信息，并按照公共信用信息目录要求，及时、准确、完整地向市公共信用信息管理平台进行归集。
> 公共信用信息提供主体应当保证所提供的信息真实有效，发现提供的信息不准确时，应当及时更正并通报市公共信用信息工作机构。

[第 14 条 · 第二款发现提供的信息不准确时 · 查看 Lean 形式化](大连市社会信用条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款发现提供的信息不准确时。提供主体发现信息不准确后须及时更正并通报市公共信用信息工作机构 -/
def inaccurateCreditInformationResponse
    (inaccuracyDiscovered timelyCorrection cityCreditAgencyNotified : Bool) : Prop :=
  inaccuracyDiscovered = true → timelyCorrection = true ∧ cityCreditAgencyNotified = true

theorem correctionAloneDoesNotSatisfyArticle14 :
    ¬ inaccurateCreditInformationResponse true true false := by
  intro response
  cases (response rfl).2

example : inaccurateCreditInformationResponse true true true := by
  unfold inaccurateCreditInformationResponse
  decide

example : ¬ inaccurateCreditInformationResponse true false true := by
  unfold inaccurateCreditInformationResponse
  decide
```

</details>

### [大连市种子管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c)

国家库快照版本 2c90e5ba6a291d8f016b22c59b551a5c。

> 第二十二条　种子经营者因种子质量问题给种子使用者造成损失的，应当予以赔偿。赔偿额包括售种价款和因种子质量原因造成的损失部分。
> 经营者赔偿后，有权向为其提供种子的单位和个人追偿

[第 22 条 · 第一款赔偿责任 · 查看 Lean 形式化](大连市种子管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款赔偿责任。因种子质量问题导致使用者损失时，经营者应予赔偿 -/
def CompensationRequired (qualityProblem resultingUserLoss : Prop) : Prop :=
  qualityProblem ∧ resultingUserLoss

theorem compensationOnQualityLoss (qualityProblem resultingUserLoss : Prop)
    (quality : qualityProblem) :
    CompensationRequired qualityProblem resultingUserLoss ↔ resultingUserLoss :=
  ⟨fun h => h.2, fun loss => ⟨quality, loss⟩⟩

example : CompensationRequired True True := ⟨trivial, trivial⟩
example : ¬ CompensationRequired True False := fun h => h.2
```

</details>

### [大连市经营主体服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0)

索引公布日 2024-12-05，施行日 2025-03-01。

> 第二十四条　市公共资源交易主管部门应当优化公共资源交易服务流程，并按照国家有关规定公开公共资源交易信息，但是涉及国家秘密、商业秘密、个人隐私以及其他依法应当保密的信息除外，推进公共资源交易全程电子化，提高公共资源交易的透明度，促进经营主体公平竞争。

[第 24 条 · 公共资源交易信息公开义务及保密例外 · 查看 Lean 形式化](大连市经营主体服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共资源交易信息公开义务及保密例外。按照国家有关规定公开公共资源交易信息，依法应当保密的信息除外 -/
def TransactionDisclosureRequired (transactionInformation confidential : Prop) : Prop :=
  transactionInformation ∧ ¬ confidential

theorem confidentialInformationExcluded (transactionInformation confidential : Prop)
    (mustKeepConfidential : confidential) :
    ¬ TransactionDisclosureRequired transactionInformation confidential :=
  fun h => h.2 mustKeepConfidential

example : TransactionDisclosureRequired True False := ⟨trivial, id⟩
example : ¬ TransactionDisclosureRequired True True :=
  confidentialInformationExcluded True True trivial
```

</details>

> 第二十八条　涉及经营主体的政策措施需要调整的，应当结合实际，确定是否为经营主体留出必要的适应调整期，但是涉及国家安全、重大公共利益的需要，或者公布后不立即施行将有碍法律、法规、规章和国家政策执行的除外。
> 市、区（市）县人民政府及其有关部门应当定期评估涉及经营主体的政策措施的执行情况和实施效果，并根据评估结果及时对违反市场规律、严重侵害经营主体合法权益的政策措施予以修改、废止。

[第 28 条 · 第一款确定是否留出调整期的义务及例外 · 查看 Lean 形式化](大连市经营主体服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款确定是否留出调整期的义务及例外。涉及经营主体的政策需调整时，除列举的例外外，应结合实际确定是否留出调整期 -/
def AdjustmentPeriodDecisionRequired
    (needsAdjustment nationalSecurity majorPublicInterest delayedImplementationObstructs : Prop) :
    Prop :=
  needsAdjustment ∧ ¬ (nationalSecurity ∨ majorPublicInterest ∨ delayedImplementationObstructs)

theorem implementationException (needsAdjustment security publicInterest obstruction : Prop)
    (blocked : obstruction) :
    ¬ AdjustmentPeriodDecisionRequired needsAdjustment security publicInterest obstruction :=
  fun h => h.2 (Or.inr (Or.inr blocked))

example : AdjustmentPeriodDecisionRequired True False False False :=
  ⟨trivial, fun h => h.elim id (fun tail => tail.elim id id)⟩
example : ¬ AdjustmentPeriodDecisionRequired True False False True :=
  implementationException True False False True trivial
```

</details>

### [大连市轨道交通条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0)

索引公布日 2015-05-29，施行日 2015-08-01。

> 第三十一条　轨道交通不能正常运行的，乘客有权持有效车票要求轨道交通运营单位退还票款，轨道交通运营单位应当按照原票价予以退款。

[第 31 条 · 不能正常运行时乘客凭票请求退款 · 查看 Lean 形式化](大连市轨道交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不能正常运行时乘客凭票请求退款。须轨道交通不能正常运行且持有效车票，按原票价退款 -/
def refundAmount (cannotOperate validTicket : Bool) (fare : Nat) : Option Nat :=
  if cannotOperate && validTicket then some fare else none

theorem refundAtOriginalFare (fare : Nat) :
    refundAmount true true fare = some fare := rfl

example : refundAmount true true 500 = some 500 := by decide
example : refundAmount true false 500 = none := by decide
```

</details>

> 第三十二条　成年人可以免费携带身高不超过一点三米的儿童乘车。

[第 32 条 · 成年人携带儿童免费乘车 · 查看 Lean 形式化](大连市轨道交通条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成年人携带儿童免费乘车。儿童身高以厘米计，130 厘米含边界 -/
def freeChildRide (adultAccompanies : Bool) (heightCm : Nat) : Bool :=
  adultAccompanies && decide (heightCm ≤ 130)

theorem freeChildRideAtLimit : freeChildRide true 130 = true := by decide

example : freeChildRide true 129 = true := by decide
example : freeChildRide true 131 = false := by decide
example : freeChildRide false 130 = false := by decide
```

</details>

### [大连市通信基础设施建设与保护条例](https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3)

索引公布日 2025-08-01，施行日 2025-10-01。

> 第二十七条　市电信管理机构以及人民政府相关部门工作人员在通信基础设施建设与保护工作中，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予处分。

[第 27 条 · 通信基础设施行政管理人员的处分条件 · 查看 Lean 形式化](大连市通信基础设施建设与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通信基础设施行政管理人员的处分条件。适用人员在相关工作中出现所列任一违法情形且尚不构成犯罪时依法处分 -/
def disciplinaryGround (coveredWorker relatedWork neglect abuse favoritism crime : Bool) : Bool :=
  coveredWorker && relatedWork && (neglect || abuse || favoritism) && !crime

theorem crimeExcludesThisDisciplinaryGround (coveredWorker relatedWork neglect abuse favoritism : Bool) :
    disciplinaryGround coveredWorker relatedWork neglect abuse favoritism true = false := by
  simp [disciplinaryGround]

example : disciplinaryGround true true false true false false = true := by decide
example : disciplinaryGround true false false true false false = false := by decide
```

</details>

### [大连市邮政条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b)

国家库快照版本 4028abcc61277793016127feda38400b。

> 第十三条　新建、改建、扩建机场、车站、港口，应当明确快递功能区的位置和规模，统筹规划快递基础设施建设。
> 鼓励机场、车站、港口对快递企业交运的快件提供快速安检、配载、交接等便利。

[第 13 条 · 机场车站港口建设的快递功能区规划 · 查看 Lean 形式化](大连市邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机场车站港口建设的快递功能区规划。新建、改建、扩建所列场所时明确功能区位置和规模，统筹规划快递基础设施 -/
inductive Facility where
  | airport | station | port | other
  deriving DecidableEq

inductive FacilityProject where
  | newConstruction | reconstruction | expansion | other
  deriving DecidableEq

def expressPlanningRequired (facility : Facility) (project : FacilityProject) : Bool :=
  decide (facility ≠ .other) && decide (project ≠ .other)

theorem airportExpansionNeedsExpressPlanning :
    expressPlanningRequired .airport .expansion = true := by decide

example : expressPlanningRequired .port .reconstruction = true := by decide
example : expressPlanningRequired .station .other = false := by decide
```

</details>

> 第三十四条　本条例第十八条第一款、第二十条、第二十二条
> 第二款关于邮政企业的规定适用于快递企业，第二十一条第一项的规定适用于快件投递。

[第 34 条 · 邮政条款对快递的适用 · 查看 Lean 形式化](大连市邮政条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邮政条款对快递的适用。第十八条第一款、第二十条及第二十二条第二款适用于快递企业，第二十一条第一项适用于快件投递 -/
def postalRuleExtensionScope (expressEnterprise article18Paragraph1 article20 article22Paragraph2 expressDelivery article21Item1 : Bool) : Bool :=
  (expressEnterprise && (article18Paragraph1 || article20 || article22Paragraph2)) || (expressDelivery && article21Item1)

theorem postalRuleExtensionScopeBoundary :
    postalRuleExtensionScope true true true true true true = true ∧ postalRuleExtensionScope false true true true true false = false := by decide

example : postalRuleExtensionScope true true true true true true = true := by decide
example : postalRuleExtensionScope false true true true true false = false := by decide
```

</details>

> 第四十五条　市邮政管理部门工作人员在监督管理过程中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。

[第 45 条 · 市邮政管理部门工作人员监督管理过程中的责任分支 · 查看 Lean 形式化](大连市邮政条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市邮政管理部门工作人员监督管理过程中的责任分支。列举行为构成犯罪时依法追究刑事责任，未构成犯罪时依法给予行政处分 -/
inductive PostalResponsibility where
  | criminal | administrativeDiscipline
  deriving DecidableEq

def postalResponsibility (postalStaff supervising abuse neglect favoritism crime : Bool) :
    Option PostalResponsibility :=
  if postalStaff && supervising && (abuse || neglect || favoritism) then
    if crime then some .criminal else some .administrativeDiscipline
  else none

theorem supervisoryNeglectBelowCriminalThreshold :
    postalResponsibility true true false true false false = some .administrativeDiscipline := rfl

example : postalResponsibility true true false false true true = some .criminal := by decide
example : postalResponsibility true false true false false true = none := by decide
```

</details>

### [大连市防震减灾条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd)

国家库快照版本 4028abcc612777930161281f6a1e60dd。

> 第二十四条　地震预报意见发布后，市及区（市）县人民政府应当正确引导社会舆情，并按照地震应急预案，采取以下紧急措施：
> （一）根据震情发展，向社会发布避震通知，必要时组织避震疏散；
> （二）责成交通、通信、供水、排水、供电、供气、输油等以及次生灾害源的生产、经营、储存单位立即采取紧急防护措施；
> （三）督促检查安全防范、医疗救护、卫生防疫等抢险救灾准备工作；
> （四）责令地震灾害应急救援队伍、各类专业救援队伍及相关人员进入待命状态；
> （五）加强地震应急知识和避险技能宣传；
> （六）加强社会治安管理，维护社会秩序；
> （七）其他地震应急措施。

[第 24 条 · 第一项中的避震疏散 · 查看 Lean 形式化](大连市防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项中的避震疏散。地震预报意见已发布且根据震情判断有必要时，市及区（市）县人民政府应组织避震疏散 -/
def evacuationDuty (forecastOpinionPublished evacuationNecessary : Bool) : Bool :=
  forecastOpinionPublished && evacuationNecessary

theorem evacuationDutyIffForecastAndNecessity (published necessary : Bool) :
    evacuationDuty published necessary = true ↔ published = true ∧ necessary = true := by
  cases published <;> cases necessary <;> decide

example : evacuationDuty true true = true := by decide
example : evacuationDuty true false = false := by decide
example : evacuationDuty false true = false := by decide
```

</details>

### [大连市风景名胜区条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd)

索引公布日 2011-08-11，施行日 2011-09-01。

> 第十四条　风景名胜区内军事设施的保护和管理，按《中华人民共和国军事设施保护法》和国家有关规定执行。
> 风景名胜区内部队的非军事设施的新建、改建和扩建，按本条例执行。

[第 14 条 · 军队非军事设施的条例适用 · 查看 Lean 形式化](大连市风景名胜区条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军队非军事设施的条例适用。风景名胜区内军队非军事设施的新改扩建按本条例 -/
def scenicAreaNonMilitaryProjects (insideScenicArea militaryUnitProject nonMilitaryFacility newConstruction alteration expansion : Bool) : Bool :=
  insideScenicArea && militaryUnitProject && nonMilitaryFacility && (newConstruction || alteration || expansion)

theorem scenicAreaNonMilitaryProjectsBoundary :
    scenicAreaNonMilitaryProjects true true true true true true = true ∧ scenicAreaNonMilitaryProjects true true false true true true = false := by decide

example : scenicAreaNonMilitaryProjects true true true true true true = true := by decide
example : scenicAreaNonMilitaryProjects true true false true true true = false := by decide
```

</details>

> 第十六条　风景名胜区主管部门或者管理机构应当做好护林防火工作，实行责任制，划定防火区，规定防火期。
> 任何单位和个人都不得在防火区和防火期内吸烟、燃放烟花爆竹及野外用火。

[第 16 条 · 第二款的防火行为禁令 · 查看 Lean 形式化](大连市风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的防火行为禁令。防火区与防火期同时成立时，禁止吸烟、燃放烟花爆竹及野外用火 -/
def prohibitedFireActivity (inFireZone duringFirePeriod smoking settingOffFireworks
    usingFireOutdoors : Bool) : Bool :=
  inFireZone && duringFirePeriod && (smoking || settingOffFireworks || usingFireOutdoors)

theorem fireBanDoesNotApplyOutsideFirePeriod (zone smoking fireworks outdoorFire : Bool) :
    prohibitedFireActivity zone false smoking fireworks outdoorFire = false := by
  simp [prohibitedFireActivity]

example : prohibitedFireActivity true true false false true = true := by decide
example : prohibitedFireActivity true false false false true = false := by decide
```

</details>

> 第二十七条　违反本条例，涉及其他行政管理部门职权的，由有关部门依照法律、法规的规定处理。

[第 27 条 · 涉及其他行政管理部门职权的处理 · 查看 Lean 形式化](大连市风景名胜区条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及其他行政管理部门职权的处理。行为违反本条例且涉及其他行政管理部门职权时，由有关部门依法处理 -/
def handledByOtherDepartment (violatesRegulation withinOtherDepartmentAuthority : Bool) : Bool :=
  violatesRegulation && withinOtherDepartmentAuthority

theorem otherDepartmentHandlesIffViolationWithinAuthority (violation authority : Bool) :
    handledByOtherDepartment violation authority = true ↔
      violation = true ∧ authority = true := by
  cases violation <;> cases authority <;> decide

example : handledByOtherDepartment true true = true := by decide
example : handledByOtherDepartment true false = false := by decide
```

</details>

### [大连港口条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942)

国家库快照版本 4028abcc61277793016127f8a2483942。

> 第十条　使用港口岸线的单位或者个人，应当采取措施防止和减少地质灾害、环境污染和生态破坏，依法履行港口岸线环境保护和恢复治理义务。

[第 10 条 · 港口岸线环境保护和恢复治理 · 查看 Lean 形式化](大连港口条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港口岸线环境保护和恢复治理。港口岸线使用单位或个人应采取三类防减措施，并依法履行环境保护和恢复治理义务 -/
def shorelineUserComplies (preventsAndMitigatesGeologicalHazards
    preventsAndMitigatesPollution preventsAndMitigatesEcologicalDamage
    fulfillsEnvironmentalProtection fulfillsRestoration : Bool) : Bool :=
  preventsAndMitigatesGeologicalHazards && preventsAndMitigatesPollution &&
    preventsAndMitigatesEcologicalDamage && fulfillsEnvironmentalProtection &&
    fulfillsRestoration

theorem shorelineUseRequiresRestoration (hazards pollution ecology protection : Bool) :
    shorelineUserComplies hazards pollution ecology protection false = false := by
  simp [shorelineUserComplies]

example : shorelineUserComplies true true true true true = true := by decide
example : shorelineUserComplies true true true true false = false := by decide
```

</details>

> 第二十一条　对在本市从事铁海联运、中转运输、航线开发等活动的单位或者个人给予政策扶持，鼓励并帮助企业建设内陆集疏运体系。

[第 21 条 · 首句对交通运输活动的政策扶持 · 查看 Lean 形式化](大连港口条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句对交通运输活动的政策扶持。在大连市从事铁海联运、中转运输、航线开发等活动的单位或个人属于政策扶持范围 -/
def receivesPortPolicySupport (operatesInDalian railSeaIntermodal transferTransport
    routeDevelopment otherCoveredActivity : Bool) : Bool :=
  operatesInDalian &&
    (railSeaIntermodal || transferTransport || routeDevelopment || otherCoveredActivity)

theorem portPolicySupportIffLocalCoveredActivity (localActivity intermodal transfer route other : Bool) :
    receivesPortPolicySupport localActivity intermodal transfer route other = true ↔
      localActivity = true ∧
        (intermodal = true ∨ transfer = true ∨ route = true ∨ other = true) := by
  cases localActivity <;> cases intermodal <;> cases transfer <;> cases route <;> cases other <;> decide

example : receivesPortPolicySupport true false true false false = true := by decide
example : receivesPortPolicySupport false true false false false = false := by decide
```

</details>

### [大连金石滩国家旅游度假区条例](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133)

索引公布日 2024-04-12，施行日 2024-07-01。

> 第五条　鼓励、支持度假区创新管理体制和运营模式，按照精简、高效的原则，设置管委会内部机构和岗位。
> 管委会应当建立工作人员市场化选聘机制和薪酬分配机制。

[第 5 条 · 管委会工作人员机制 · 查看 Lean 形式化](大连金石滩国家旅游度假区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会工作人员机制。管委会应同时建立市场化选聘机制和薪酬分配机制。 -/
def staffMechanismsComplete (marketSelection payAllocation : Bool) : Bool :=
  marketSelection && payAllocation

theorem staffSelectionAloneInsufficient :
    staffMechanismsComplete true false = false := by decide

example : staffMechanismsComplete true true = true := by decide
example : staffMechanismsComplete false true = false := by decide
```

</details>

> 第七条　管委会应当依据本市国民经济和社会发展规划、旅游业发展总体规划依法编制度假区发展规划，明确度假区功能定位、主导产业等内容。
> 度假区发展规划主要内容应当符合本市国土空间规划，并与生态环境保护规划、风景名胜区规划、自然保护地规划等相衔接。

[第 7 条 · 度假区发展规划主要内容 · 查看 Lean 形式化](大连金石滩国家旅游度假区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 度假区发展规划主要内容。主要内容应符合本市国土空间规划，并衔接生态环境保护、风景名胜区、自然保护地等规划。 -/
def mainPlanContentAligned (spatial environmental scenic protectedArea
    otherRequiredPlans : Bool) : Bool :=
  spatial && environmental && scenic && protectedArea && otherRequiredPlans

theorem missingProtectedAreaAlignment (otherRequiredPlans : Bool) :
    mainPlanContentAligned true true true false otherRequiredPlans = false := by
  cases otherRequiredPlans <;> decide

example : mainPlanContentAligned true true true true true = true := by decide
example : mainPlanContentAligned true false true true true = false := by decide
```

</details>

> 第八条　鼓励在度假区投资、经营符合“旅游+度假、文化、体育、康养、研学、婚庆、会展”等产业发展方向的旅游项目和产品。
> 管委会可以在规定的权限范围内制定政策，对符合前款规定的项目和产品给予扶持或者奖励。

[第 8 条 · 制定旅游项目和产品扶持奖励政策 · 查看 Lean 形式化](大连金石滩国家旅游度假区条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定旅游项目和产品扶持奖励政策。管委会可在规定权限内制定政策，对度假区内符合所列产业发展方向的旅游项目和产品给予扶持或奖励。 -/
def supportPolicyWithinArticle (inResort directionAligned withinAuthority : Bool) : Bool :=
  inResort && directionAligned && withinAuthority

theorem supportRequiresAuthority :
    supportPolicyWithinArticle true true false = false := by decide

example : supportPolicyWithinArticle true true true = true := by decide
example : supportPolicyWithinArticle true false true = false := by decide
```

</details>

> 第九条　管委会应当按照国家5A级旅游景区评定标准，不断提升景区服务质量、环境质量、景观质量。
> 管委会应当加强旅游信息化建设，完善旅游公共服务网络平台，向旅游者提供线上度假区全域导览、交通、气象、投诉、点评等公共信息服务，推进智慧旅游发展。

[第 9 条 · 线上旅游公共信息服务 · 查看 Lean 形式化](大连金石滩国家旅游度假区条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 线上旅游公共信息服务。管委会应完善公共服务网络平台并提供全域导览、交通、气象、投诉、点评等线上公共信息服务。本定义仅核对明列五项。 -/
def listedOnlineServicesComplete (guide transport weather complaints reviews : Bool) : Bool :=
  guide && transport && weather && complaints && reviews

theorem complaintServiceRequired :
    listedOnlineServicesComplete true true true false true = false := by decide

example : listedOnlineServicesComplete true true true true true = true := by decide
example : listedOnlineServicesComplete true true false true true = false := by decide
```

</details>

### [大连高新技术产业园区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d)

索引公布日 2010-10-25，施行日 2010-12-01。

> 第七条　高新区管委会可以根据实际工作需要，按照科学、精简、高效的原则，在核定的编制数额内设立职能机构。
> 市人民政府有关主管部门可以将其有关经济管理权限和其他相关行政管理职能依法委托高新区管委会行使。

[第 7 条 · 高新区管委会职能机构设置 · 查看 Lean 形式化](大连高新技术产业园区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区管委会职能机构设置。设立职能机构需符合实际工作需要及科学、精简、高效原则，且不得超出核定编制数额。 -/
def institutionSetup (needed scientific streamlined efficient : Bool)
    (proposed approved : Nat) : Bool :=
  needed && scientific && streamlined && efficient && decide (proposed ≤ approved)

theorem institution_denied_over_quota (needed scientific streamlined efficient : Bool)
    (proposed approved : Nat) (over : approved < proposed) :
    institutionSetup needed scientific streamlined efficient proposed approved = false := by
  simp [institutionSetup, Nat.not_le.mpr over]

example : institutionSetup true true true true 5 5 = true := by decide
example : institutionSetup true true true true 6 5 = false := by decide
example : institutionSetup true true false true 4 5 = false := by decide
```

</details>

> 第九条　高新区改革、建设和发展的重大决策事项，涉及区内市场主体和群众切身利益的，决策机关应当依法举行听证。

[第 9 条 · 高新区重大决策听证 · 查看 Lean 形式化](大连高新技术产业园区条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区重大决策听证。改革、建设和发展的重大决策事项涉及区内市场主体和群众切身利益时，决策机关应依法举行听证。 -/
def hearingRequired (coveredSubject major directlyAffectsLocalInterests : Bool) : Bool :=
  coveredSubject && major && directlyAffectsLocalInterests

theorem hearing_required_for_major_decision (coveredSubject major affected : Bool)
    (inScope : coveredSubject = true) (isMajor : major = true) (direct : affected = true) :
    hearingRequired coveredSubject major affected = true := by
  simp [hearingRequired, inScope, isMajor, direct]

example : hearingRequired true true true = true := by decide
example : hearingRequired true true false = false := by decide
example : hearingRequired true false true = false := by decide
```

</details>

> 第十三条　任何单位和个人可以依法在高新区投资、兴办企业或者设立机构。
> 单位和个人在高新区兴办属于国家重点支持高新技术领域的企业经依法认定，享受高新技术企业有关优惠政策。

[第 13 条 · 高新技术企业优惠政策适用 · 查看 Lean 形式化](大连高新技术产业园区条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新技术企业优惠政策适用。单位和个人在高新区兴办属于国家重点支持领域的高新技术企业，经依法认定后享受有关优惠。 -/
def taxOrOtherHighTechBenefit (inZone supportedField lawfullyRecognized : Bool) : Bool :=
  inZone && supportedField && lawfullyRecognized

theorem benefit_requires_recognition (inZone supportedField : Bool) :
    taxOrOtherHighTechBenefit inZone supportedField false = false := by
  simp [taxOrOtherHighTechBenefit]

example : taxOrOtherHighTechBenefit true true true = true := by decide
example : taxOrOtherHighTechBenefit true true false = false := by decide
example : taxOrOtherHighTechBenefit true false true = false := by decide
```

</details>

> 第十四条　鼓励科技人员以知识产权、科技成果等无形资产入股的方式创办企业。
> 以知识产权和其他可以用货币估价并可以依法转让的科技成果作价出资的，其占企业注册资本的比例，可以由出资各方依法协商约定，但是以国有资产出资的，应当符合有关国有资产的管理规定。
> 投资人可以用能够以货币估价并可依法转让的债权作价出资。

[第 14 条 · 科技成果和债权作价出资 · 查看 Lean 形式化](大连高新技术产业园区条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技成果和债权作价出资。符合货币估价和依法转让条件的科技成果出资，其注册资本比例可依法协商约定。涉及国有资产时另须符合国有资产管理规定。可货币估价且可依法转让的债权可作价出资。 -/
def technologyCapitalShareAgreement (valuable transferable lawfulAgreement
    stateOwned assetRulesComplied : Bool) : Bool :=
  valuable && transferable && lawfulAgreement && (!stateOwned || assetRulesComplied)

def claimCapitalContribution (valuable transferable : Bool) : Bool :=
  valuable && transferable

theorem state_asset_contribution_needs_compliance (valuable transferable lawfulAgreement : Bool) :
    technologyCapitalShareAgreement valuable transferable lawfulAgreement true false = false := by
  simp [technologyCapitalShareAgreement]

example : technologyCapitalShareAgreement true true true false false = true := by decide
example : technologyCapitalShareAgreement true true true true false = false := by decide
example : claimCapitalContribution true true = true := by decide
example : claimCapitalContribution true false = false := by decide
```

</details>

> 第二十条　高新区为在区内从事各种咨询、科研与技术合作、投资创业和其他专业服务的各类人才的工作、生活提供便利条件，并对软件高级人才给予重点扶持。

[第 20 条 · 高新区人才工作生活便利 · 查看 Lean 形式化](大连高新技术产业园区条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区人才工作生活便利。园区便利从事列举咨询科研技术合作投资创业等服务人才，并对高级软件人才重点扶持 -/
def highTechZoneTalentServices (withinHighTechZone professionalTalent consulting researchCooperation investmentStartup professionalServices : Bool) : Bool :=
  withinHighTechZone && professionalTalent && (consulting || researchCooperation || investmentStartup || professionalServices)

theorem highTechZoneTalentServicesBoundary :
    highTechZoneTalentServices true true true true true true = true ∧ highTechZoneTalentServices true false true true true true = false := by decide

example : highTechZoneTalentServices true true true true true true = true := by decide
example : highTechZoneTalentServices true false true true true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [大连东北亚国际物流中心建设促进条例](原文/大连东北亚国际物流中心建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L361) · [第 5 条 · 义务](行为规范001.lean#L365) · [第 6 条 · 义务](行为规范001.lean#L369) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 8 条 · 明示途径核对](条文补录2701.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L373) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 11 条 · 并列三项任务](条文补录1101.lean#L13) · [12](大连东北亚国际物流中心建设促进条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L377) · [第 14 条 · 会同办理](条文补录1201.lean#L13) · [15](大连东北亚国际物流中心建设促进条例.lean#L46) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L381) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 并列四项任务](条文补录1101.lean#L26) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [第 24 条 · 并列两项任务](条文补录1101.lean#L39) · [第 25 条 · 义务](行为规范001.lean#L385) · [第 26 条 · 支持事项](条文补录1501.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L389) · [第 28 条 · 义务](行为规范001.lean#L393) · [第 29 条 · 义务](行为规范001.lean#L397) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 31 条 · 义务](行为规范001.lean#L401) · [第 32 条 · 义务](行为规范001.lean#L405) · [第 33 条 · 何时开始施行](条文补录001.lean#L14) |
| [大连保税区条例](原文/大连保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](大连保税区条例.lean#L105) · [3](大连保税区条例.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [8](大连保税区条例.lean#L30) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 10 条 · 可选行为记录](条文补录9901.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L83) · [12](大连保税区条例.lean#L51) · [第 13 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 14 条 · 推进职责核对](条文补录2801.lean#L13) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 16 条 · 明示途径核对](条文补录2701.lean#L38) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L26) · [20](大连保税区条例.lean#L72) · [第 21 条 · 何时开始施行](条文补录14201.lean#L14) |
| [大连区域性金融中心建设促进条例](原文/大连区域性金融中心建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 4 条 · 规划方案核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L25) · [11](大连区域性金融中心建设促进条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L24) · [13](大连区域性金融中心建设促进条例.lean#L45) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 16 条 · 并列两项任务](条文补录1101.lean#L52) · [第 17 条 · 支持事项](条文补录1501.lean#L68) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 19 条 · 义务](行为规范001.lean#L28) · [第 20 条 · 支持事项](条文补录1501.lean#L82) · [第 21 条 · 义务](行为规范001.lean#L32) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 24 条 · 支持事项](条文补录1501.lean#L96) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 鼓励事项](条文补录1501.lean#L110) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L36) · [第 29 条 · 义务](行为规范001.lean#L40) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 31 条 · 支持事项](条文补录1501.lean#L124) · [第 32 条 · 义务](行为规范001.lean#L44) · [第 33 条 · 鼓励事项](条文补录1501.lean#L138) · [第 34 条 · 义务](行为规范001.lean#L48) · [第 35 条 · 义务](行为规范001.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L56) · [第 37 条 · 义务](行为规范001.lean#L60) · [第 38 条 · 义务](行为规范001.lean#L64) · [第 39 条 · 义务](行为规范001.lean#L68) · [第 40 条 · 义务](行为规范001.lean#L72) · [第 41 条 · 何时开始施行](条文补录14201.lean#L28) |
| [大连太平湾合作创新区条例](原文/大连太平湾合作创新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [4](大连太平湾合作创新区条例.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 7 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L51) · [9](大连太平湾合作创新区条例.lean#L63) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 11 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 12 条 · 制定文件](条文补录1601.lean#L64) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 15 条 · 推进职责核对](条文补录2801.lean#L52) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 18 条 · 义务](行为规范001.lean#L412) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 21 条 · 推进职责核对](条文补录2801.lean#L78) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [23](大连太平湾合作创新区条例.lean#L32) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 26 条 · 报告报送要求](条文补录2401.lean#L11) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 28 条 · 义务](行为规范001.lean#L416) · [第 29 条 · 何时开始施行](条文补录001.lean#L27) |
| [大连市不可移动文物保护条例](原文/大连市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L423) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 11 条 · 工作日数余量](条文补录001.lean#L40) · [第 12 条 · 条件授权分支核对](条文补录3701.lean#L12) · [13](大连市不可移动文物保护条例.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 期限余量](数值规则.lean#L11) · [16](大连市不可移动文物保护条例.lean#L32) · [第 17 条 · 义务](行为规范001.lean#L427) · [第 18 条 · 义务](行为规范001.lean#L431) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L435) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 23 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 24 条 · 何时开始施行](条文补录14201.lean#L42) |
| [大连市人民代表大会及其常务委员会立法条例](原文/大连市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012) | 92 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 9 条 · 义务](行为规范001.lean#L442) · [第 10 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 13 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 14 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L446) · [第 18 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 主体许可行为](条文补录901.lean#L12) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L450) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 25 条 · 条件许可行为](条文补录901.lean#L25) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 27 条 · 并列行为核对](条文补录2301.lean#L12) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 36 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 39 条 · 过半数](条文补录101.lean#L13) · [第 40 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 41 条 · 条件义务](条文补录401.lean#L41) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 43 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 44 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 45 条 · 明确事项核对](条文补录3001.lean#L12) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 47 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 49 条 · 条件义务](条文补录401.lean#L54) · [第 50 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 51 条 · 派员职责核对](条文补录2801.lean#L117) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 53 条 · 阶段义务](条文补录501.lean#L28) · [第 54 条 · 报告报送要求](条文补录2401.lean#L24) · [55](大连市人民代表大会及其常务委员会立法条例.lean#L11) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 57 条 · 数量下限](条文补录101.lean#L26) · [第 58 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 59 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 60 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 61 条 · 过半数](条文补录101.lean#L37) · [第 62 条 · 可选办理方式](条文补录3101.lean#L54) · [第 63 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 64 条 · 可选决策程序](条文补录3101.lean#L82) · [第 65 条 · 期限余量](数值规则.lean#L25) · [第 66 条 · 工作日数余量](条文补录001.lean#L55) · [第 67 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 68 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 69 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 70 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 71 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 72 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 73 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 74 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 75 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [76](大连市人民代表大会及其常务委员会立法条例.lean#L33) · [第 77 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 78 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 79 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 80 条 · 阶段义务](条文补录501.lean#L41) · [第 81 条 · 条件许可行为](条文补录901.lean#L38) · [第 82 条 · 义务](行为规范001.lean#L454) · [第 83 条 · 可选行为记录](条文补录9901.lean#L31) · [第 84 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 85 条 · 报告报送要求](条文补录2401.lean#L37) · [第 86 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 87 条 · 主体许可行为](条文补录901.lean#L51) · [第 88 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 89 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 90 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 91 条 · 义务](行为规范001.lean#L458) · [第 92 条 · 何时开始施行](条文补录14201.lean#L56) |
| [大连市人民代表大会常务委员会讨论、决定重大事项的规定](原文/大连市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 6 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 7 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 8 条 · 期限余量](数值规则.lean#L39) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 10 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 14 条 · 结合关系核对](条文补录2701.lean#L64) · [第 15 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L67) · [第 17 条 · 文件送达要求](条文补录2401.lean#L50) · [18](大连市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 任一情形](条文补录001.lean#L70) · [21](大连市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L36) · [第 22 条 · 并列依据核对](条文补录2301.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L465) · [第 24 条 · 何时开始施行](条文补录14201.lean#L73) |
| [大连市人民代表大会议事规则](原文/大连市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57) | 70 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 6 条 · 决定审批主体](条文补录2201.lean#L12) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 8 条 · 比例下限](条文补录101.lean#L52) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L63) · [第 10 条 · 可选行为记录](条文补录9901.lean#L50) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 16 条 · 过半数](条文补录101.lean#L65) · [第 17 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 20 条 · 协同办理与事项范围](条文补录21501.lean#L9) · [第 21 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 22 条 · 义务](行为规范001.lean#L79) · [第 23 条 · 分句条件义务](条文补录601.lean#L27) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 25 条 · 办理程度核对](条文补录2501.lean#L26) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L25) · [第 28 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 30 条 · 可选行为记录](条文补录9901.lean#L69) · [第 31 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 33 条 · 主体许可行为](条文补录901.lean#L64) · [第 34 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 36 条 · 联名路径人数下限](条文补录11001.lean#L30) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 38 条 · 可选决策程序](条文补录3101.lean#L138) · [第 39 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 40 条 · 阶段义务](条文补录501.lean#L54) · [第 41 条 · 及时办理](条文补录1201.lean#L39) · [第 42 条 · 交付表决与表决记录](条文补录11601.lean#L13) · [第 43 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 44 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 45 条 · 如实提供](条文补录1201.lean#L52) · [第 46 条 · 数量下限](条文补录101.lean#L89) · [第 47 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 48 条 · 阶段义务](条文补录501.lean#L67) · [49](大连市人民代表大会议事规则.lean#L11) · [第 50 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [51](大连市人民代表大会议事规则.lean#L29) · [第 52 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 54 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 56 条 · 条件义务](条文补录401.lean#L80) · [第 57 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 58 条 · 主体许可行为](条文补录901.lean#L77) · [第 59 条 · 条件义务](条文补录401.lean#L93) · [第 60 条 · 义务](行为规范001.lean#L83) · [第 61 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 62 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 63 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 64 条 · 过半数](条文补录101.lean#L101) · [第 65 条 · 可选行为及其限定核对](条文补录7601.lean#L92) · [第 66 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 67 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 68 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 69 条 · 及时办理](条文补录1201.lean#L65) · [第 70 条 · 何时开始施行](条文补录14201.lean#L87) |
| [大连市住房公积金管理若干规定](原文/大连市住房公积金管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 职责分工事项](条文补录801.lean#L41) · [第 4 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 5 条 · 日数余量](条文补录001.lean#L86) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [7](大连市住房公积金管理若干规定.lean#L11) · [第 8 条 · 比例下限](条文补录101.lean#L116) · [第 9 条 · 期限余量](数值规则.lean#L54) · [第 10 条 · 条件许可行为](条文补录901.lean#L90) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 条件义务](条文补录401.lean#L106) · [第 13 条 · 年满周岁](条文补录101.lean#L130) · [第 14 条 · 工作日数余量](条文补录001.lean#L101) · [第 15 条 · 条件许可行为](条文补录901.lean#L103) · [第 16 条 · 工作日数余量](条文补录001.lean#L115) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 23 条 · 如实提供](条文补录1201.lean#L78) · [第 24 条 · 罚款区间](条文补录001.lean#L129) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L53) · [26](大连市住房公积金管理若干规定.lean#L26) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 29 条 · 何时开始施行](条文补录14201.lean#L104) |
| [大连市体育经营活动管理条例](原文/大连市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](大连市体育经营活动管理条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 鼓励事项](条文补录1501.lean#L152) · [6](大连市体育经营活动管理条例.lean#L34) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 8 条 · 明确事项核对](条文补录3001.lean#L51) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 12 条 · 条件义务](条文补录401.lean#L119) · [第 13 条 · 并列行为核对](条文补录2301.lean#L54) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 20 条 · 并列行为核对](条文补录2301.lean#L82) · [第 21 条 · 义务](行为规范001.lean#L472) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 23 条 · 罚款区间](数值规则.lean#L67) · [第 24 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 26 条 · 何时开始施行](条文补录14201.lean#L118) |
| [大连市供水用水条例](原文/大连市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 6 条 · 义务](行为规范001.lean#L479) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L483) · [第 9 条 · 鼓励事项](条文补录1501.lean#L166) · [第 10 条 · 阶段义务](条文补录501.lean#L93) · [第 11 条 · 并列行为核对](条文补录2301.lean#L96) · [第 12 条 · 条件义务](条文补录401.lean#L132) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 14 条 · 阶段义务](条文补录501.lean#L106) · [15](大连市供水用水条例.lean#L81) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L487) · [第 18 条 · 义务](行为规范001.lean#L491) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 20 条 · 义务](行为规范001.lean#L495) · [21](大连市供水用水条例.lean#L11) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 23 条 · 义务](行为规范001.lean#L499) · [第 24 条 · 普遍禁止](条文补录701.lean#L14) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L503) · [第 27 条 · 并列行为核对](条文补录2301.lean#L110) · [第 28 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L507) · [第 30 条 · 条件义务](条文补录401.lean#L145) · [第 31 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 32 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 34 条 · 工作日数余量](条文补录001.lean#L148) · [第 35 条 · 登记备案要求](条文补录2401.lean#L63) · [第 36 条 · 数量下限](条文补录101.lean#L154) · [第 37 条 · 工作日数余量](条文补录001.lean#L162) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 39 条 · 期限余量](数值规则.lean#L85) · [第 40 条 · 工作日数余量](条文补录001.lean#L175) · [第 41 条 · 义务](行为规范001.lean#L511) · [第 42 条 · 义务](行为规范001.lean#L515) · [第 43 条 · 义务](行为规范001.lean#L519) · [第 44 条 · 工作日数余量](条文补录001.lean#L188) · [第 45 条 · 罚款区间](条文补录001.lean#L202) · [46](大连市供水用水条例.lean#L48) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 49 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 50 条 · 何时开始施行](条文补录14201.lean#L132) |
| [大连市供热用热条例](原文/大连市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 职责分工事项](条文补录801.lean#L86) · [第 4 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 5 条 · 并列行为核对](条文补录2301.lean#L124) · [第 6 条 · 义务](行为规范001.lean#L526) · [第 7 条 · 规划方案核对](条文补录1401.lean#L26) · [第 8 条 · 阶段义务](条文补录501.lean#L119) · [第 9 条 · 标准规范核对](条文补录1401.lean#L39) · [第 10 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [第 11 条 · 分句条件义务](条文补录601.lean#L66) · [第 12 条 · 禁止行为](条文补录001.lean#L227) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 16 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 17 条 · 及时办理](条文补录1201.lean#L130) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 19 条 · 组织实施主体](条文补录2201.lean#L38) · [第 20 条 · 分句条件义务](条文补录601.lean#L105) · [第 21 条 · 禁止行为](条文补录001.lean#L245) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L91) · [23](大连市供热用热条例.lean#L14) · [第 24 条 · 条件许可行为](条文补录901.lean#L116) · [第 25 条 · 禁止](行为规范001.lean#L530) · [第 26 条 · 及时办理](条文补录1201.lean#L143) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 28 条 · 办理管理主体](条文补录2201.lean#L51) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L180) · [第 31 条 · 条件义务](条文补录401.lean#L158) · [第 32 条 · 分句条件义务](条文补录601.lean#L118) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 34 条 · 制度建立和完善分项核对](条文补录7201.lean#L41) · [第 35 条 · 日数余量](条文补录001.lean#L264) · [第 36 条 · 罚款区间](条文补录001.lean#L278) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 39 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 40 条 · 授权范围和办理记录](条文补录10901.lean#L97) · [第 41 条 · 何时开始施行](条文补录14201.lean#L146) |
| [大连市促进科技中介服务发展条例](原文/大连市促进科技中介服务发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 6 条 · 鼓励职责核对](条文补录2801.lean#L130) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 8 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 10 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 12 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 14 条 · 并列行为核对](条文补录2301.lean#L138) · [第 15 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [17](大连市促进科技中介服务发展条例.lean#L11) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 20 条 · 按项核对明列职责](条文补录9301.lean#L80) · [第 21 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 22 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [23](大连市促进科技中介服务发展条例.lean#L36) · [第 24 条 · 授权范围和办理记录](条文补录10901.lean#L114) · [第 25 条 · 何时开始施行](条文补录001.lean#L303) |
| [大连市劳动和社会保险监察条例](原文/大连市劳动和社会保险监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L25) · [第 5 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L46) · [第 8 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 10 条 · 条件权利行使](条文补录901.lean#L129) · [11](大连市劳动和社会保险监察条例.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [14](大连市劳动和社会保险监察条例.lean#L31) · [第 15 条 · 数量上限](条文补录101.lean#L167) · [第 16 条 · 限期指令核对](条文补录2601.lean#L12) · [第 17 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [第 18 条 · 罚款区间](数值规则.lean#L98) · [第 19 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 21 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 22 条 · 日数余量](条文补录001.lean#L316) · [第 23 条 · 条件许可行为](条文补录901.lean#L142) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 25 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 26 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 27 条 · 何时开始施行](条文补录14201.lean#L160) |
| [大连市医疗卫生设施规划建设条例](原文/大连市医疗卫生设施规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732) | 27 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [5](大连市医疗卫生设施规划建设条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L537) · [第 7 条 · 清单义务适用](条文补录2001.lean#L41) · [8](大连市医疗卫生设施规划建设条例.lean#L81) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 11 条 · 分项义务](条文补录301.lean#L66) · [第 12 条 · 义务](行为规范001.lean#L541) · [第 13 条 · 义务](行为规范001.lean#L545) · [第 14 条 · 数量下限](条文补录101.lean#L178) · [第 15 条 · 义务](行为规范001.lean#L549) · [16](大连市医疗卫生设施规划建设条例.lean#L37) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 分句条件义务](条文补录601.lean#L131) · [第 19 条 · 义务](行为规范001.lean#L553) · [第 20 条 · 义务](行为规范001.lean#L557) · [第 21 条 · 标准规范核对](条文补录1401.lean#L65) · [第 22 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 23 条 · 义务](行为规范001.lean#L561) · [第 24 条 · 组织与个人的权利适用及行使](条文补录25401.lean#L9) · [第 25 条 · 责令事项核对](条文补录2601.lean#L26) · [第 26 条 · 责任转致核对](条文补录3301.lean#L26) · [第 27 条 · 何时开始施行](条文补录001.lean#L330) |
| [大连市医疗纠纷预防和处理条例](原文/大连市医疗纠纷预防和处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef) | 31 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L85) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 4 条 · 义务](行为规范001.lean#L568) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 并列三项任务](条文补录1101.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L572) · [第 8 条 · 规定要求核对](条文补录1401.lean#L78) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 10 条 · 及时办理](条文补录1201.lean#L156) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 13 条 · 分项禁止](条文补录301.lean#L103) · [第 14 条 · 分项义务](条文补录301.lean#L123) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 19 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L12) · [第 20 条 · 分项禁止](条文补录301.lean#L144) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 23 条 · 主体许可行为](条文补录901.lean#L155) · [24](大连市医疗纠纷预防和处理条例.lean#L11) · [第 25 条 · 分句条件义务](条文补录601.lean#L170) · [26](大连市医疗纠纷预防和处理条例.lean#L29) · [第 27 条 · 直接负责事项](条文补录801.lean#L116) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 29 条 · 义务](行为规范001.lean#L576) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 31 条 · 何时开始施行](条文补录001.lean#L343) |
| [大连市华侨权益保护条例](原文/大连市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L169) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 8 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [9](大连市华侨权益保护条例.lean#L11) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 16 条 · 条件许可行为](条文补录901.lean#L168) · [第 17 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L222) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 21 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 22 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 23 条 · 可选行为记录](条文补录9901.lean#L88) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L236) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 28 条 · 鼓励事项](条文补录1501.lean#L194) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 30 条 · 逐项可选行为核对](条文补录7901.lean#L12) · [第 31 条 · 期限余量](数值规则.lean#L116) · [第 32 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L81) · [34](大连市华侨权益保护条例.lean#L28) · [第 35 条 · 何时开始施行](条文补录14201.lean#L174) |
| [大连市历史文化名城保护条例](原文/大连市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L583) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 10 条 · 列举条件择一核对](条文补录4201.lean#L95) · [第 11 条 · 条件许可行为](条文补录901.lean#L181) · [12](大连市历史文化名城保护条例.lean#L11) · [第 13 条 · 报告报送要求](条文补录2401.lean#L76) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 15 条 · 公示公开要求](条文补录2401.lean#L89) · [第 16 条 · 主体许可行为](条文补录901.lean#L194) · [第 17 条 · 数量上限](条文补录101.lean#L190) · [第 18 条 · 编制文件](条文补录1601.lean#L129) · [第 19 条 · 衔接关系核对](条文补录2701.lean#L90) · [第 20 条 · 报告报送要求](条文补录2401.lean#L102) · [第 21 条 · 报告报送要求](条文补录2401.lean#L115) · [第 22 条 · 决定审批主体](条文补录2201.lean#L64) · [第 23 条 · 报告报送要求](条文补录2401.lean#L128) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 26 条 · 期限余量](数值规则.lean#L130) · [第 27 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 29 条 · 清单义务适用](条文补录2001.lean#L55) · [第 30 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 31 条 · 禁止](行为规范001.lean#L587) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L591) · [第 34 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 35 条 · 协调关系核对](条文补录2701.lean#L103) · [第 36 条 · 列举情形之一](条文补录301.lean#L186) · [第 37 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 38 条 · 数量下限](条文补录101.lean#L204) · [第 39 条 · 义务](行为规范001.lean#L595) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 41 条 · 分句条件义务](条文补录601.lean#L196) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 43 条 · 禁止](行为规范001.lean#L599) · [第 44 条 · 义务](行为规范001.lean#L603) · [45](大连市历史文化名城保护条例.lean#L38) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 47 条 · 义务](行为规范001.lean#L607) · [第 48 条 · 普遍禁止](条文补录701.lean#L40) · [第 49 条 · 义务](行为规范001.lean#L611) · [第 50 条 · 阶段义务](条文补录501.lean#L132) · [第 51 条 · 义务](行为规范001.lean#L615) · [第 52 条 · 及时办理](条文补录1201.lean#L169) · [第 53 条 · 任一情形](条文补录001.lean#L356) · [第 54 条 · 罚款区间](条文补录001.lean#L374) · [第 55 条 · 罚款区间](条文补录001.lean#L392) · [第 56 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 57 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 58 条 · 何时开始施行](条文补录14201.lean#L188) |
| [大连市商品交易市场管理条例](原文/大连市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [2](大连市商品交易市场管理条例.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L204) · [第 4 条 · 义务](行为规范001.lean#L622) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 并列原则核对](条文补录1401.lean#L91) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 8 条 · 规划方案核对](条文补录1401.lean#L104) · [第 9 条 · 标准规范核对](条文补录1401.lean#L117) · [第 10 条 · 登记备案要求](条文补录2401.lean#L141) · [第 11 条 · 提前量](条文补录101.lean#L215) · [第 12 条 · 可选办理方式](条文补录3101.lean#L250) · [13](大连市商品交易市场管理条例.lean#L26) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 15 条 · 清单义务适用](条文补录2001.lean#L69) · [第 16 条 · 及时办理](条文补录1201.lean#L182) · [第 17 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 19 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 20 条 · 禁止行为](条文补录001.lean#L405) · [第 21 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L626) · [第 23 条 · 条件义务](条文补录401.lean#L197) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 25 条 · 条件义务](条文补录401.lean#L210) · [第 26 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 28 条 · 禁止行为](条文补录001.lean#L422) · [第 29 条 · 义务](行为规范001.lean#L630) · [第 30 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 31 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [32](大连市商品交易市场管理条例.lean#L51) · [第 33 条 · 罚款区间](数值规则.lean#L144) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 35 条 · 何时开始施行](条文补录14201.lean#L202) |
| [大连市国土空间规划条例](原文/大连市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L220) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 5 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L148) · [第 8 条 · 层级职责核对](条文补录4701.lean#L13) · [第 9 条 · 直接负责事项](条文补录801.lean#L161) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 11 条 · 及时办理](条文补录1201.lean#L195) · [第 12 条 · 规定要求核对](条文补录1401.lean#L130) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 14 条 · 组织实施主体](条文补录2201.lean#L77) · [第 15 条 · 逐项要求的履行记录](条文补录12801.lean#L29) · [第 16 条 · 可选行为记录](条文补录9901.lean#L107) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 18 条 · 直接负责事项](条文补录801.lean#L176) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 20 条 · 禁止](行为规范001.lean#L637) · [第 21 条 · 任一情形](条文补录001.lean#L445) · [第 22 条 · 任一情形](条文补录001.lean#L464) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 24 条 · 义务](行为规范001.lean#L641) · [第 25 条 · 依规办理核对](条文补录3801.lean#L54) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 27 条 · 阶段禁止](条文补录501.lean#L145) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 30 条 · 义务](行为规范001.lean#L645) · [第 31 条 · 义务](行为规范001.lean#L649) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 33 条 · 义务](行为规范001.lean#L653) · [第 34 条 · 义务](行为规范001.lean#L657) · [第 35 条 · 义务](行为规范001.lean#L661) · [第 36 条 · 义务](行为规范001.lean#L665) · [第 37 条 · 标准规范核对](条文补录1401.lean#L143) · [第 38 条 · 义务](行为规范001.lean#L669) · [第 39 条 · 组织活动](条文补录1701.lean#L12) · [第 40 条 · 义务](行为规范001.lean#L673) · [第 41 条 · 义务](行为规范001.lean#L677) · [第 42 条 · 义务](行为规范001.lean#L681) · [第 43 条 · 分句条件义务](条文补录601.lean#L209) · [第 44 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 45 条 · 制定编制主体](条文补录2201.lean#L90) · [第 46 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 48 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 49 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 50 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 52 条 · 数量上限](条文补录101.lean#L228) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 54 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 55 条 · 条件义务](条文补录401.lean#L223) · [第 56 条 · 条件禁止](条文补录401.lean#L236) · [第 57 条 · 期限余量](数值规则.lean#L161) · [第 58 条 · 规划方案核对](条文补录1401.lean#L156) · [第 59 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 60 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [61](大连市国土空间规划条例.lean#L11) · [第 62 条 · 普遍禁止](条文补录701.lean#L53) · [第 63 条 · 条件义务](条文补录401.lean#L249) · [第 64 条 · 义务](行为规范001.lean#L685) · [第 65 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 66 条 · 义务](行为规范001.lean#L689) · [第 67 条 · 按项核对可选方式](条文补录9301.lean#L131) · [68](大连市国土空间规划条例.lean#L30) · [第 69 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 70 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 71 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 72 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 73 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 74 条 · 何时开始施行](条文补录18101.lean#L14) |
| [大连市城市市容管理条例](原文/大连市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 义务](行为规范001.lean#L696) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L700) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 13 条 · 条件义务](条文补录401.lean#L275) · [第 14 条 · 事项发生阶段核对](条文补录7001.lean#L86) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 16 条 · 义务](行为规范001.lean#L704) · [第 17 条 · 禁止行为](条文补录001.lean#L482) · [第 18 条 · 义务](行为规范001.lean#L708) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L235) · [20](大连市城市市容管理条例.lean#L11) · [第 21 条 · 条件义务](条文补录401.lean#L288) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 24 条 · 分句条件义务](条文补录601.lean#L248) · [第 25 条 · 数量下限](条文补录101.lean#L241) · [第 26 条 · 明示途径核对](条文补录2701.lean#L155) · [第 27 条 · 并列行为核对](条文补录2301.lean#L152) · [第 28 条 · 条件义务](条文补录401.lean#L301) · [第 29 条 · 及时办理](条文补录1201.lean#L221) · [第 30 条 · 阶段义务](条文补录501.lean#L158) · [第 31 条 · 义务](行为规范001.lean#L712) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 33 条 · 期限余量](数值规则.lean#L189) · [34](大连市城市市容管理条例.lean#L52) · [第 35 条 · 任一情形](条文补录001.lean#L500) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 38 条 · 及时办理](条文补录1201.lean#L234) · [第 39 条 · 义务](行为规范001.lean#L716) · [第 40 条 · 条件义务](条文补录401.lean#L314) · [第 41 条 · 义务](行为规范001.lean#L720) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [43](大连市城市市容管理条例.lean#L27) · [第 44 条 · 禁止行为](条文补录001.lean#L518) · [第 45 条 · 罚款区间](条文补录001.lean#L535) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 47 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 48 条 · 可选参照与事项核对](条文补录8501.lean#L151) · [第 49 条 · 何时开始施行](条文补录14201.lean#L230) |
| [大连市城市市政设施管理条例](原文/大连市城市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad) | 59 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L65) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L165) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 4 条 · 职责分工事项](条文补录801.lean#L206) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 7 条 · 阶段义务](条文补录501.lean#L171) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 9 条 · 并列行为核对](条文补录2301.lean#L166) · [第 10 条 · 分句条件禁止](条文补录601.lean#L261) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 12 条 · 标准规范核对](条文补录1401.lean#L169) · [第 13 条 · 义务](行为规范001.lean#L727) · [第 14 条 · 义务](行为规范001.lean#L731) · [第 15 条 · 及时办理](条文补录1201.lean#L247) · [16](大连市城市市政设施管理条例.lean#L11) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 18 条 · 并列行为核对](条文补录2301.lean#L180) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 20 条 · 会同分工核对](条文补录4401.lean#L12) · [第 21 条 · 禁止行为](条文补录001.lean#L558) · [第 22 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L44) · [第 23 条 · 条件义务](条文补录401.lean#L327) · [第 24 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 25 条 · 条件义务](条文补录401.lean#L340) · [第 26 条 · 条件义务](条文补录401.lean#L353) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 28 条 · 分句条件义务](条文补录601.lean#L274) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L287) · [31](大连市城市市政设施管理条例.lean#L27) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [34](大连市城市市政设施管理条例.lean#L57) · [第 35 条 · 义务](行为规范001.lean#L735) · [第 36 条 · 义务](行为规范001.lean#L739) · [第 37 条 · 禁止行为](条文补录001.lean#L583) · [第 38 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 39 条 · 条件义务](条文补录401.lean#L366) · [第 40 条 · 分句条件义务](条文补录601.lean#L313) · [第 41 条 · 禁止](行为规范001.lean#L743) · [第 42 条 · 事项发生阶段核对](条文补录7001.lean#L101) · [第 43 条 · 条件义务](条文补录401.lean#L379) · [第 44 条 · 义务](行为规范001.lean#L747) · [45](大连市城市市政设施管理条例.lean#L76) · [第 46 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 47 条 · 禁止行为](条文补录001.lean#L602) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 49 条 · 并列行为核对](条文补录2301.lean#L194) · [第 50 条 · 罚款区间](数值规则.lean#L203) · [第 51 条 · 组织实施主体](条文补录2201.lean#L103) · [第 52 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 53 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 54 条 · 条件义务](条文补录401.lean#L392) · [第 55 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 56 条 · 司法机关追究分支](条文补录1001.lean#L117) · [第 57 条 · 司法机关追究分支](条文补录1001.lean#L130) · [第 58 条 · 授权范围和办理记录](条文补录10901.lean#L182) · [第 59 条 · 何时开始施行](条文补录14201.lean#L244) |
| [大连市城市环境卫生管理条例](原文/大连市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 职责分工事项](条文补录801.lean#L221) · [第 4 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L754) · [第 6 条 · 义务](行为规范001.lean#L758) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L762) · [第 9 条 · 指定主体实际经办的核对](条文补录14805.lean#L10) · [10](大连市城市环境卫生管理条例.lean#L11) · [第 11 条 · 公示公开要求](条文补录2401.lean#L154) · [第 12 条 · 禁止行为](条文补录001.lean#L619) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 14 条 · 条件义务](条文补录401.lean#L405) · [第 15 条 · 条件义务](条文补录401.lean#L418) · [16](大连市城市环境卫生管理条例.lean#L38) · [第 17 条 · 明示途径核对](条文补录2701.lean#L168) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 19 条 · 及时办理](条文补录1201.lean#L260) · [第 20 条 · 分句条件义务](条文补录601.lean#L326) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 22 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 25 条 · 及时办理](条文补录1201.lean#L273) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 27 条 · 符合要求核对](条文补录3801.lean#L68) · [第 28 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 32 条 · 条件义务](条文补录401.lean#L431) · [第 33 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 34 条 · 义务](行为规范001.lean#L766) · [第 35 条 · 条件禁止](条文补录401.lean#L444) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 37 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 38 条 · 分句条件义务](条文补录601.lean#L352) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 42 条 · 分项义务](条文补录301.lean#L237) · [第 43 条 · 分项义务](条文补录301.lean#L255) · [第 44 条 · 义务](行为规范001.lean#L770) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 46 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 47 条 · 分句条件义务](条文补录601.lean#L365) · [第 48 条 · 期限余量](数值规则.lean#L227) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 50 条 · 罚款区间](条文补录001.lean#L642) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 54 条 · 授权范围和办理记录](条文补录10901.lean#L199) · [第 55 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 56 条 · 何时开始施行](条文补录14201.lean#L261) |
| [大连市城市绿化管理条例](原文/大连市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc) | 30 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L83) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 主体权利行使](条文补录901.lean#L220) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 8 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 10 条 · 分句条件义务](条文补录601.lean#L378) · [第 11 条 · 条件义务](条文补录401.lean#L457) · [第 12 条 · 登记备案要求](条文补录2401.lean#L167) · [13](大连市城市绿化管理条例.lean#L11) · [第 14 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [15](大连市城市绿化管理条例.lean#L31) · [第 16 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 17 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L777) · [第 19 条 · 条件义务](条文补录401.lean#L470) · [第 20 条 · 通知告知要求](条文补录2401.lean#L180) · [第 21 条 · 分句条件义务](条文补录601.lean#L391) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 24 条 · 罚款区间](数值规则.lean#L241) · [第 25 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 27 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L29) · [第 28 条 · 授权范围和办理记录](条文补录10901.lean#L216) · [第 29 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 30 条 · 何时开始施行](条文补录14201.lean#L275) |
| [大连市城镇燃气管理条例](原文/大连市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [2](大连市城镇燃气管理条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 义务](行为规范001.lean#L784) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 义务](行为规范001.lean#L788) · [第 7 条 · 周期办理](条文补录1201.lean#L299) · [第 8 条 · 义务](行为规范001.lean#L792) · [第 9 条 · 义务](行为规范001.lean#L796) · [第 10 条 · 义务](行为规范001.lean#L800) · [第 11 条 · 普遍禁止](条文补录701.lean#L66) · [第 12 条 · 任一情形](条文补录001.lean#L655) · [第 13 条 · 条件义务](条文补录401.lean#L483) · [第 14 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 15 条 · 立即办理](条文补录1201.lean#L312) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [19](大连市城镇燃气管理条例.lean#L30) · [第 20 条 · 分句条件义务](条文补录601.lean#L417) · [第 21 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 22 条 · 条件禁止](条文补录401.lean#L496) · [第 23 条 · 义务](行为规范001.lean#L804) · [第 24 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 26 条 · 并列行为核对](条文补录2301.lean#L208) · [第 27 条 · 义务](行为规范001.lean#L808) · [第 28 条 · 义务](行为规范001.lean#L812) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 30 条 · 义务](行为规范001.lean#L816) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 32 条 · 鼓励事项](条文补录1501.lean#L222) · [第 33 条 · 文书及材料核对](条文补录3001.lean#L64) · [第 34 条 · 期限余量](数值规则.lean#L259) · [第 35 条 · 分项禁止](条文补录301.lean#L273) · [第 36 条 · 义务](行为规范001.lean#L820) · [第 37 条 · 义务](行为规范001.lean#L824) · [第 38 条 · 及时办理](条文补录1201.lean#L338) · [第 39 条 · 立即办理](条文补录1201.lean#L351) · [第 40 条 · 法律法规转致](条文补录1001.lean#L156) · [第 41 条 · 罚款区间](条文补录001.lean#L670) · [第 42 条 · 罚款区间](条文补录001.lean#L683) · [第 43 条 · 罚款区间](条文补录001.lean#L696) · [第 44 条 · 罚款区间](条文补录001.lean#L709) · [第 45 条 · 罚款区间](条文补录001.lean#L722) · [第 46 条 · 组织实施主体](条文补录2201.lean#L116) · [第 47 条 · 何时开始施行](条文补录14201.lean#L289) |
| [大连市基层社会治理促进条例](原文/大连市基层社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L831) · [第 5 条 · 义务](行为规范001.lean#L835) · [第 6 条 · 清单职责适用](条文补录2001.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L839) · [第 8 条 · 按分工核对职责与协同记录](条文补录12601.lean#L27) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 11 条 · 义务](行为规范001.lean#L843) · [12](大连市基层社会治理促进条例.lean#L11) · [第 13 条 · 统筹职责核对](条文补录2801.lean#L156) · [第 14 条 · 义务](行为规范001.lean#L847) · [第 15 条 · 条件义务](条文补录401.lean#L509) · [第 16 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 19 条 · 并列四项任务](条文补录1101.lean#L78) · [第 20 条 · 义务](行为规范001.lean#L851) · [第 21 条 · 须事先取得批准](条文补录1301.lean#L234) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 23 条 · 义务](行为规范001.lean#L855) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L247) · [25](大连市基层社会治理促进条例.lean#L30) · [第 26 条 · 义务](行为规范001.lean#L859) · [第 27 条 · 加强工作](条文补录1701.lean#L25) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 29 条 · 义务](行为规范001.lean#L863) · [第 30 条 · 义务](行为规范001.lean#L867) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 35 条 · 义务](行为规范001.lean#L871) · [第 36 条 · 义务](行为规范001.lean#L875) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 38 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 39 条 · 义务](行为规范001.lean#L879) · [第 40 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 41 条 · 义务](行为规范001.lean#L883) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 43 条 · 义务](行为规范001.lean#L887) · [第 44 条 · 制度建立和完善分项核对](条文补录7201.lean#L131) · [第 45 条 · 何时开始施行](条文补录001.lean#L735) |
| [大连市外商投资促进条例](原文/大连市外商投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 5 条 · 义务](行为规范001.lean#L894) · [第 6 条 · 义务](行为规范001.lean#L898) · [第 7 条 · 义务](行为规范001.lean#L902) · [第 8 条 · 会同职责核对](条文补录2801.lean#L169) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 10 条 · 鼓励事项](条文补录1501.lean#L236) · [第 11 条 · 义务](行为规范001.lean#L906) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 13 条 · 义务](行为规范001.lean#L910) · [第 14 条 · 义务](行为规范001.lean#L914) · [第 15 条 · 支持事项](条文补录1501.lean#L250) · [第 16 条 · 在字限定与同案行为核对](条文补录8101.lean#L86) · [第 17 条 · 义务](行为规范001.lean#L918) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 21 条 · 并列行为核对](条文补录2301.lean#L222) · [第 22 条 · 义务](行为规范001.lean#L922) · [第 23 条 · 鼓励事项](条文补录1501.lean#L264) · [第 24 条 · 义务](行为规范001.lean#L926) · [第 25 条 · 义务](行为规范001.lean#L930) · [26](大连市外商投资促进条例.lean#L11) · [第 27 条 · 并列两项任务](条文补录1101.lean#L91) · [第 28 条 · 条件义务](条文补录401.lean#L522) · [第 29 条 · 并列义务](条文补录401.lean#L535) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 31 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 32 条 · 何时开始施行](条文补录001.lean#L748) |
| [大连市安全生产条例](原文/大连市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L29) · [5](大连市安全生产条例.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L937) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 8 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 9 条 · 职责分工事项](条文补录801.lean#L251) · [第 10 条 · 义务](行为规范001.lean#L941) · [第 11 条 · 义务](行为规范001.lean#L945) · [第 12 条 · 义务](行为规范001.lean#L949) · [第 13 条 · 分句条件禁止](条文补录601.lean#L443) · [第 14 条 · 义务](行为规范001.lean#L953) · [第 15 条 · 义务](行为规范001.lean#L957) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [19](大连市安全生产条例.lean#L61) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L961) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 23 条 · 义务](行为规范001.lean#L965) · [第 24 条 · 并列行为核对](条文补录2301.lean#L236) · [第 25 条 · 分句条件义务](条文补录601.lean#L456) · [第 26 条 · 分项义务](条文补录301.lean#L310) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 28 条 · 分项义务](条文补录301.lean#L334) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 30 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [31](大连市安全生产条例.lean#L88) · [第 32 条 · 及时办理](条文补录1201.lean#L364) · [第 33 条 · 义务](行为规范001.lean#L969) · [34](大连市安全生产条例.lean#L107) · [第 35 条 · 义务](行为规范001.lean#L973) · [36](大连市安全生产条例.lean#L122) · [第 37 条 · 义务](行为规范001.lean#L977) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 39 条 · 明示途径核对](条文补录2701.lean#L194) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 41 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 42 条 · 主体许可行为](条文补录901.lean#L233) · [第 43 条 · 并列两项任务](条文补录1101.lean#L104) · [第 44 条 · 义务](行为规范001.lean#L981) · [第 45 条 · 义务](行为规范001.lean#L985) · [第 46 条 · 义务](行为规范001.lean#L989) · [47](大连市安全生产条例.lean#L11) · [第 48 条 · 义务](行为规范001.lean#L993) · [第 49 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 51 条 · 并列行为核对](条文补录2301.lean#L250) · [第 52 条 · 义务](行为规范001.lean#L997) · [第 53 条 · 义务](行为规范001.lean#L1001) · [第 54 条 · 鼓励事项](条文补录1501.lean#L278) · [第 55 条 · 分句条件义务](条文补录601.lean#L469) · [第 56 条 · 条件义务](条文补录401.lean#L548) · [第 57 条 · 罚款区间](条文补录001.lean#L761) · [第 58 条 · 法律法规转致](条文补录1001.lean#L169) · [59](大连市安全生产条例.lean#L150) · [60](施行日期.lean#L1) |
| [大连市客运出租汽车管理条例](原文/大连市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L356) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 5 条 · 义务](行为规范001.lean#L1008) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 7 条 · 并列原则核对](条文补录1401.lean#L195) · [第 8 条 · 鼓励事项](条文补录1501.lean#L292) · [第 9 条 · 义务](行为规范001.lean#L1012) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 12 条 · 全部条件](条文补录001.lean#L774) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 14 条 · 条件义务](条文补录401.lean#L561) · [第 15 条 · 日数余量](条文补录001.lean#L792) · [第 16 条 · 条件义务](条文补录401.lean#L574) · [第 17 条 · 符合要求核对](条文补录3801.lean#L82) · [第 18 条 · 日数余量](条文补录001.lean#L807) · [第 19 条 · 日数余量](条文补录001.lean#L821) · [第 20 条 · 全部条件](条文补录001.lean#L836) · [第 21 条 · 分句条件义务](条文补录601.lean#L482) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 23 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 24 条 · 办理管理主体](条文补录2201.lean#L129) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 27 条 · 分项义务](条文补录301.lean#L372) · [第 28 条 · 分项义务](条文补录301.lean#L394) · [29](大连市客运出租汽车管理条例.lean#L11) · [第 30 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 31 条 · 任一情形](条文补录001.lean#L854) · [第 32 条 · 任一情形](条文补录001.lean#L870) · [第 33 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 34 条 · 义务](行为规范001.lean#L1016) · [第 35 条 · 义务](行为规范001.lean#L1020) · [第 36 条 · 日数余量](条文补录001.lean#L887) · [第 37 条 · 期限余量](数值规则.lean#L273) · [第 38 条 · 罚款区间](条文补录001.lean#L901) · [第 39 条 · 罚款区间](条文补录001.lean#L914) · [第 40 条 · 罚款区间](条文补录001.lean#L927) · [第 41 条 · 任一情形](条文补录001.lean#L955) · [第 42 条 · 任一情形](条文补录001.lean#L971) · [第 43 条 · 罚款区间](条文补录001.lean#L989) · [44](大连市客运出租汽车管理条例.lean#L38) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 46 条 · 日数余量](条文补录001.lean#L1002) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 49 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 50 条 · 授权范围和办理记录](条文补录10901.lean#L233) · [第 51 条 · 何时开始施行](条文补录14201.lean#L303) |
| [大连市引水供水工程设施保护条例](原文/大连市引水供水工程设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L250) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 6 条 · 清单禁止适用](条文补录2001.lean#L97) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L260) · [8](大连市引水供水工程设施保护条例.lean#L62) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L184) · [第 11 条 · 禁止](行为规范001.lean#L1027) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 13 条 · 罚款区间](数值规则.lean#L287) · [第 14 条 · 处理依据转引核对](条文补录13701.lean#L65) · [15](大连市引水供水工程设施保护条例.lean#L11) · [16](大连市引水供水工程设施保护条例.lean#L32) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 18 条 · 司法机关追究分支](条文补录1001.lean#L195) · [第 19 条 · 授权范围和办理记录](条文补录10901.lean#L267) · [第 20 条 · 何时开始施行](条文补录14201.lean#L317) |
| [大连市循环经济促进条例](原文/大连市循环经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [3](大连市循环经济促进条例.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 义务](行为规范001.lean#L90) · [第 7 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 8 条 · 义务](行为规范001.lean#L94) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 制定文件](条文补录1601.lean#L298) · [第 11 条 · 鼓励事项](条文补录1501.lean#L306) · [第 12 条 · 义务](行为规范001.lean#L102) · [第 13 条 · 条件义务](条文补录401.lean#L587) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 22 条 · 阶段义务](条文补录501.lean#L197) · [第 23 条 · 鼓励事项](条文补录1501.lean#L320) · [第 24 条 · 分句条件义务](条文补录601.lean#L508) · [第 25 条 · 义务](行为规范001.lean#L106) · [第 26 条 · 依规办理核对](条文补录3801.lean#L96) · [第 27 条 · 分句条件义务](条文补录601.lean#L521) · [第 28 条 · 条件义务](条文补录401.lean#L600) · [第 29 条 · 义务](行为规范001.lean#L110) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 31 条 · 鼓励事项](条文补录1501.lean#L334) · [第 32 条 · 义务](行为规范001.lean#L114) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 34 条 · 阶段义务](条文补录501.lean#L210) · [第 35 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 36 条 · 授权范围和办理记录](条文补录10901.lean#L284) · [第 37 条 · 何时开始施行](条文补录14201.lean#L331) |
| [大连市志愿服务条例](原文/大连市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L419) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L1034) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 6 条 · 鼓励事项](条文补录1501.lean#L348) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 9 条 · 清单权利适用](条文补录2001.lean#L111) · [第 10 条 · 分项义务](条文补录301.lean#L435) · [第 11 条 · 鼓励事项](条文补录1501.lean#L362) · [第 12 条 · 权利和权利分句分别核对](条文补录10301.lean#L76) · [第 13 条 · 并列行为核对](条文补录2301.lean#L264) · [第 14 条 · 义务](行为规范001.lean#L1038) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 16 条 · 主体许可行为](条文补录901.lean#L246) · [第 17 条 · 分项义务](条文补录301.lean#L456) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 20 条 · 义务](行为规范001.lean#L1042) · [第 21 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 22 条 · 任一情形](条文补录001.lean#L1017) · [第 23 条 · 清单义务适用](条文补录2001.lean#L125) · [第 24 条 · 主体许可行为](条文补录901.lean#L259) · [第 25 条 · 义务](行为规范001.lean#L1046) · [第 26 条 · 阶段义务](条文补录501.lean#L223) · [第 27 条 · 阶段义务](条文补录501.lean#L236) · [第 28 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 29 条 · 鼓励事项](条文补录1501.lean#L376) · [第 30 条 · 社会公开](条文补录1201.lean#L377) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 32 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 33 条 · 并列两项任务](条文补录1101.lean#L117) · [第 34 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 35 条 · 并列两项任务](条文补录1101.lean#L130) · [第 36 条 · 依法办理主体核对](条文补录5501.lean#L12) · [37](大连市志愿服务条例.lean#L11) · [第 38 条 · 何时开始施行](条文补录14201.lean#L345) |
| [大连市技术市场条例](原文/大连市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 3 条 · 明示条件下不受特定限制](条文补录23201.lean#L8) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 8 条 · 日数余量](条文补录001.lean#L1036) · [第 9 条 · 可选行为记录](条文补录9901.lean#L126) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 11 条 · 禁止行为](条文补录001.lean#L1050) · [第 12 条 · 并列原则核对](条文补录1401.lean#L208) · [第 13 条 · 全部条件](条文补录001.lean#L1070) · [第 14 条 · 日数余量](条文补录001.lean#L1087) · [第 15 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L377) · [17](大连市技术市场条例.lean#L53) · [第 18 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 21 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 22 条 · 罚款区间](数值规则.lean#L304) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 24 条 · 同版引条前件](条文补录10201.lean#L12) · [第 25 条 · 司法机关追究分支](条文补录1001.lean#L208) · [26](大连市技术市场条例.lean#L11) · [第 27 条 · 条件权利行使](条文补录901.lean#L272) · [第 28 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L47) · [第 29 条 · 何时开始施行](条文补录14201.lean#L359) |
| [大连市控制吸烟条例](原文/大连市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 义务](行为规范001.lean#L1053) · [5](大连市控制吸烟条例.lean#L84) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 7 条 · 义务](行为规范001.lean#L1057) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 9 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L148) · [10](大连市控制吸烟条例.lean#L11) · [11](大连市控制吸烟条例.lean#L45) · [第 12 条 · 分项义务](条文补录301.lean#L477) · [第 13 条 · 分句条件义务](条文补录601.lean#L547) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 15 条 · 义务](行为规范001.lean#L1061) · [第 16 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 17 条 · 义务](行为规范001.lean#L1065) · [第 18 条 · 工作措施与目标分列核对](条文补录14807.lean#L12) · [第 19 条 · 将字限定与同案行为核对](条文补录8101.lean#L101) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 21 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 22 条 · 罚款上限](条文补录101.lean#L253) · [第 23 条 · 罚款上限](条文补录101.lean#L265) · [第 24 条 · 罚款区间](数值规则.lean#L319) · [第 25 条 · 处分对象及认定核对](条文补录14803.lean#L11) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 27 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 28 条 · 何时开始施行](条文补录14201.lean#L373) |
| [大连市推进东北亚国际航运中心建设条例](原文/大连市推进东北亚国际航运中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 4 条 · 义务](行为规范001.lean#L121) · [第 5 条 · 鼓励事项](条文补录1501.lean#L390) · [第 6 条 · 义务](行为规范001.lean#L125) · [第 7 条 · 义务](行为规范001.lean#L129) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L220) · [第 9 条 · 义务](行为规范001.lean#L133) · [第 10 条 · 义务](行为规范001.lean#L137) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 12 条 · 义务](行为规范001.lean#L141) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 14 条 · 义务](行为规范001.lean#L145) · [第 15 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 16 条 · 义务](行为规范001.lean#L149) · [第 17 条 · 义务](行为规范001.lean#L153) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L391) · [19](大连市推进东北亚国际航运中心建设条例.lean#L11) · [第 20 条 · 鼓励事项](条文补录1501.lean#L404) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 22 条 · 鼓励事项](条文补录1501.lean#L418) · [第 23 条 · 义务](行为规范001.lean#L157) · [24](大连市推进东北亚国际航运中心建设条例.lean#L39) · [第 25 条 · 支持事项](条文补录1501.lean#L432) · [第 26 条 · 鼓励事项](条文补录1501.lean#L446) · [第 27 条 · 义务](行为规范001.lean#L161) · [第 28 条 · 会同办理](条文补录1201.lean#L390) · [第 29 条 · 义务](行为规范001.lean#L165) · [第 30 条 · 义务](行为规范001.lean#L169) · [第 31 条 · 义务](行为规范001.lean#L173) · [第 32 条 · 义务](行为规范001.lean#L177) · [第 33 条 · 义务](行为规范001.lean#L181) · [第 34 条 · 义务](行为规范001.lean#L185) · [第 35 条 · 义务](行为规范001.lean#L189) · [第 36 条 · 义务](行为规范001.lean#L193) · [第 37 条 · 义务](行为规范001.lean#L197) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 40 条 · 并列行为核对](条文补录2301.lean#L278) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 42 条 · 义务](行为规范001.lean#L201) · [第 43 条 · 义务](行为规范001.lean#L205) · [第 44 条 · 何时开始施行](条文补录14201.lean#L387) |
| [大连市教育督导条例](原文/大连市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 职责分配中的具体承办事项](条文补录21501.lean#L31) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [10](大连市教育督导条例.lean#L11) · [第 11 条 · 提前量](条文补录101.lean#L278) · [第 12 条 · 阶段义务](条文补录501.lean#L249) · [第 13 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 14 条 · 逐项职权核对](条文补录4301.lean#L60) · [第 15 条 · 条件义务](条文补录401.lean#L613) · [第 16 条 · 义务](行为规范001.lean#L1072) · [第 17 条 · 期限余量](数值规则.lean#L333) · [第 18 条 · 义务](行为规范001.lean#L1076) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 20 条 · 任一情形](条文补录001.lean#L1100) · [21](大连市教育督导条例.lean#L34) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 23 条 · 何时开始施行](条文补录14201.lean#L401) |
| [大连市文明行为促进条例](原文/大连市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L497) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 5 条 · 清单职责适用](条文补录2001.lean#L139) · [第 6 条 · 义务](行为规范001.lean#L212) · [第 7 条 · 义务](行为规范001.lean#L216) · [第 8 条 · 义务](行为规范001.lean#L220) · [第 9 条 · 义务](行为规范001.lean#L224) · [第 10 条 · 义务](行为规范001.lean#L228) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L165) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [13](大连市文明行为促进条例.lean#L11) · [14](大连市文明行为促进条例.lean#L35) · [第 15 条 · 义务](行为规范001.lean#L232) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 19 条 · 制定文件](条文补录1601.lean#L337) · [第 20 条 · 鼓励事项](条文补录1501.lean#L460) · [第 21 条 · 义务](行为规范001.lean#L236) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L447) · [23](大连市文明行为促进条例.lean#L70) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 25 条 · 义务](行为规范001.lean#L240) · [第 26 条 · 鼓励事项](条文补录1501.lean#L474) · [第 27 条 · 义务](行为规范001.lean#L244) · [第 28 条 · 义务](行为规范001.lean#L248) · [第 29 条 · 办理程度核对](条文补录2501.lean#L156) · [第 30 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 32 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 35 条 · 义务](行为规范001.lean#L252) · [第 36 条 · 义务](行为规范001.lean#L256) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 38 条 · 法律法规转致](条文补录1001.lean#L221) · [第 39 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 40 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 41 条 · 何时开始施行](条文补录14201.lean#L415) |
| [大连市旅游条例](原文/大连市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 办理程度核对](条文补录2501.lean#L169) · [第 4 条 · 义务](行为规范002.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 主体许可行为](条文补录901.lean#L285) · [第 7 条 · 义务](行为规范002.lean#L16) · [第 8 条 · 义务](行为规范002.lean#L20) · [第 9 条 · 义务](行为规范002.lean#L24) · [第 10 条 · 义务](行为规范002.lean#L28) · [第 11 条 · 办理程度核对](条文补录2501.lean#L182) · [第 12 条 · 义务](行为规范002.lean#L32) · [第 13 条 · 制定文件](条文补录1601.lean#L363) · [第 14 条 · 义务](行为规范002.lean#L36) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 16 条 · 义务](行为规范002.lean#L40) · [第 17 条 · 义务](行为规范002.lean#L44) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L259) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L272) · [第 20 条 · 义务](行为规范002.lean#L48) · [第 21 条 · 义务](行为规范002.lean#L52) · [第 22 条 · 义务](行为规范002.lean#L56) · [第 23 条 · 义务](行为规范002.lean#L60) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 25 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 26 条 · 并列行为核对](条文补录2301.lean#L292) · [第 27 条 · 条件义务](条文补录401.lean#L626) · [第 28 条 · 分句条件义务](条文补录601.lean#L560) · [第 29 条 · 逐项履行和适用性核对](条文补录7901.lean#L49) · [30](大连市旅游条例.lean#L11) · [第 31 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 33 条 · 明示主体的整句禁止行为](条文补录14901.lean#L62) · [第 34 条 · 并列行为核对](条文补录2301.lean#L306) · [第 35 条 · 鼓励事项](条文补录1501.lean#L488) · [第 36 条 · 并列行为核对](条文补录2301.lean#L320) · [37](大连市旅游条例.lean#L28) · [第 38 条 · 条件下的义务与禁止](条文补录601.lean#L586) · [第 39 条 · 并列行为核对](条文补录2301.lean#L334) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 41 条 · 义务](行为规范002.lean#L64) · [第 42 条 · 分工和明示地域核对](条文补录6801.lean#L100) · [第 43 条 · 义务](行为规范002.lean#L68) · [第 44 条 · 并列义务](条文补录401.lean#L639) · [第 45 条 · 义务](行为规范002.lean#L72) · [第 46 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 47 条 · 义务](行为规范002.lean#L76) · [第 48 条 · 义务](行为规范002.lean#L80) · [第 49 条 · 同版引款前件](条文补录10201.lean#L30) · [第 50 条 · 同版引款前件](条文补录10201.lean#L48) · [第 51 条 · 任一情形](条文补录001.lean#L1119) · [第 52 条 · 任一情形](条文补录001.lean#L1136) · [第 53 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 54 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 55 条 · 同版引条前件](条文补录10201.lean#L66) · [第 56 条 · 同版引条前件](条文补录10201.lean#L84) · [第 57 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 58 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 59 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 60 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 61 条 · 处分对象及认定核对](条文补录13701.lean#L155) · [第 62 条 · 何时开始施行](条文补录14201.lean#L429) |
| [大连市残疾人保障若干规定](原文/大连市残疾人保障若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L513) · [第 3 条 · 职责分工事项](条文补录801.lean#L296) · [第 4 条 · 义务](行为规范001.lean#L263) · [第 5 条 · 义务](行为规范001.lean#L267) · [第 6 条 · 义务](行为规范001.lean#L271) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 8 条 · 义务](行为规范001.lean#L275) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L376) · [10](大连市残疾人保障若干规定.lean#L61) · [第 11 条 · 义务](行为规范001.lean#L279) · [第 12 条 · 明示途径核对](条文补录2701.lean#L233) · [第 13 条 · 义务](行为规范001.lean#L283) · [第 14 条 · 条件义务](条文补录401.lean#L652) · [第 15 条 · 义务](行为规范001.lean#L287) · [第 16 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L195) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 20 条 · 办理程度核对](条文补录2501.lean#L208) · [第 21 条 · 同一记录可选事项核对](条文补录6701.lean#L299) · [第 22 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [24](大连市残疾人保障若干规定.lean#L11) · [25](大连市残疾人保障若干规定.lean#L33) · [第 26 条 · 义务](行为规范001.lean#L291) · [第 27 条 · 条件义务](条文补录401.lean#L665) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L221) · [第 29 条 · 义务](行为规范001.lean#L295) · [第 30 条 · 条件义务](条文补录401.lean#L678) · [第 31 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 32 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 34 条 · 何时开始施行](条文补录14201.lean#L443) |
| [大连市殡葬管理条例](原文/大连市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L529) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 4 条 · 义务](行为规范002.lean#L87) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 义务](行为规范002.lean#L91) · [第 7 条 · 适用语境与履行义务](条文补录14811.lean#L11) · [第 8 条 · 义务](行为规范002.lean#L95) · [第 9 条 · 并列依据核对](条文补录2301.lean#L348) · [第 10 条 · 标准规范核对](条文补录1401.lean#L234) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 13 条 · 义务](行为规范002.lean#L99) · [第 14 条 · 义务](行为规范002.lean#L103) · [15](大连市殡葬管理条例.lean#L11) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 17 条 · 义务](行为规范002.lean#L107) · [18](大连市殡葬管理条例.lean#L32) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 20 条 · 条件义务](条文补录401.lean#L691) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [22](大连市殡葬管理条例.lean#L66) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 24 条 · 期限余量](数值规则.lean#L346) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 27 条 · 义务](行为规范002.lean#L111) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 29 条 · 禁止行为](条文补录001.lean#L1151) · [第 30 条 · 义务](行为规范002.lean#L115) · [第 31 条 · 明示主体的整句选择办理](条文补录14901.lean#L79) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 33 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 34 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 35 条 · 倍数罚款](条文补录101.lean#L294) · [第 36 条 · 限期指令核对](条文补录2601.lean#L40) · [第 37 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 38 条 · 倍数罚款](条文补录101.lean#L308) · [第 39 条 · 责令事项核对](条文补录2601.lean#L54) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 41 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L12) · [第 42 条 · 倍数罚款](条文补录101.lean#L322) · [第 43 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 45 条 · 处理依据转引核对](条文补录14803.lean#L29) · [第 46 条 · 条内完整释义与用语一致性](条文补录19401.lean#L78) · [47](大连市殡葬管理条例.lean#L80) · [第 48 条 · 制定编制主体](条文补录2201.lean#L142) · [第 49 条 · 何时开始施行](条文补录27401.lean#L14) |
| [大连市气象灾害防御条例](原文/大连市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46) | 42 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 义务](行为规范002.lean#L122) · [第 5 条 · 职责分工事项](条文补录801.lean#L326) · [第 6 条 · 鼓励事项](条文补录1501.lean#L502) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 8 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 9 条 · 义务](行为规范002.lean#L126) · [第 10 条 · 义务](行为规范002.lean#L130) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L246) · [第 12 条 · 义务](行为规范002.lean#L134) · [第 13 条 · 将字限定与同案行为核对](条文补录8101.lean#L116) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 周期办理](条文补录1201.lean#L416) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 19 条 · 义务](行为规范002.lean#L138) · [第 20 条 · 义务](行为规范002.lean#L142) · [第 21 条 · 义务](行为规范002.lean#L146) · [第 22 条 · 义务](行为规范002.lean#L150) · [第 23 条 · 义务](行为规范002.lean#L154) · [第 24 条 · 义务](行为规范002.lean#L158) · [第 25 条 · 义务](行为规范002.lean#L162) · [第 26 条 · 义务](行为规范002.lean#L166) · [27](大连市气象灾害防御条例.lean#L11) · [第 28 条 · 及时办理](条文补录1201.lean#L429) · [第 29 条 · 阶段义务](条文补录501.lean#L262) · [第 30 条 · 及时办理](条文补录1201.lean#L442) · [第 31 条 · 并列行为核对](条文补录2301.lean#L362) · [第 32 条 · 首项核对办理要求](条文补录17501.lean#L33) · [33](大连市气象灾害防御条例.lean#L26) · [第 34 条 · 组织职责核对](条文补录2801.lean#L221) · [第 35 条 · 义务](行为规范002.lean#L170) · [第 36 条 · 义务](行为规范002.lean#L174) · [第 37 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 39 条 · 罚款区间](条文补录001.lean#L1168) · [第 40 条 · 罚款区间](数值规则.lean#L361) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 42 条 · 何时开始施行](条文补录14201.lean#L457) |
| [大连市水土保持条例](原文/大连市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L545) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 5 条 · 义务](行为规范002.lean#L181) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 7 条 · 及时办理](条文补录1201.lean#L455) · [第 8 条 · 义务](行为规范002.lean#L185) · [第 9 条 · 义务](行为规范002.lean#L189) · [第 10 条 · 并列主体义务核对](条文补录14808.lean#L11) · [第 11 条 · 义务](行为规范002.lean#L193) · [第 12 条 · 义务](行为规范002.lean#L197) · [第 13 条 · 义务](行为规范002.lean#L201) · [第 14 条 · 规划方案核对](条文补录1401.lean#L247) · [第 15 条 · 条件义务](条文补录401.lean#L704) · [16](大连市水土保持条例.lean#L11) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 18 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L182) · [第 19 条 · 条件义务](条文补录401.lean#L717) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 22 条 · 决定审批主体](条文补录2201.lean#L155) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 25 条 · 分句条件义务](条文补录601.lean#L612) · [第 26 条 · 普遍禁止](条文补录701.lean#L118) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 28 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L199) · [29](大连市水土保持条例.lean#L32) · [第 30 条 · 义务](行为规范002.lean#L205) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 32 条 · 明示途径核对](条文补录2701.lean#L272) · [第 33 条 · 及时办理](条文补录1201.lean#L468) · [第 34 条 · 办理管理主体](条文补录2201.lean#L168) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 36 条 · 义务](行为规范002.lean#L209) · [第 37 条 · 义务](行为规范002.lean#L213) · [第 38 条 · 开展活动](条文补录1701.lean#L64) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 41 条 · 义务](行为规范002.lean#L217) · [第 42 条 · 条件义务](条文补录401.lean#L730) · [第 43 条 · 机构身份与应办事项记录](条文补录14806.lean#L10) · [第 44 条 · 罚款区间](条文补录001.lean#L1184) · [第 45 条 · 罚款区间](数值规则.lean#L377) · [第 46 条 · 处理依据转引核对](条文补录14803.lean#L47) · [第 47 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 48 条 · 何时开始施行](条文补录14201.lean#L471) |
| [大连市水资源管理条例](原文/大连市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L561) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L96) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 5 条 · 义务](行为规范002.lean#L224) · [第 6 条 · 义务](行为规范002.lean#L228) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 8 条 · 义务](行为规范002.lean#L232) · [第 9 条 · 并列两项任务](条文补录1101.lean#L143) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 11 条 · 适应关系核对](条文补录2701.lean#L285) · [第 12 条 · 制定编制主体](条文补录2201.lean#L181) · [第 13 条 · 条件义务](条文补录401.lean#L743) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 15 条 · 义务](行为规范002.lean#L236) · [第 16 条 · 义务](行为规范002.lean#L240) · [第 17 条 · 义务](行为规范002.lean#L244) · [第 18 条 · 义务](行为规范002.lean#L248) · [第 19 条 · 义务](行为规范002.lean#L252) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 21 条 · 事前履责分支核对](条文补录3701.lean#L208) · [第 22 条 · 并列两项任务](条文补录1101.lean#L156) · [第 23 条 · 义务](行为规范002.lean#L256) · [24](大连市水资源管理条例.lean#L11) · [第 25 条 · 条件禁止](条文补录401.lean#L756) · [第 26 条 · 义务](行为规范002.lean#L260) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [29](大连市水资源管理条例.lean#L32) · [第 30 条 · 任一情形](条文补录001.lean#L1197) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 33 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 34 条 · 罚款区间](数值规则.lean#L390) · [第 35 条 · 法律法规转致](条文补录1001.lean#L247) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 37 条 · 何时开始施行](条文补录14201.lean#L485) |
| [大连市法律援助条例](原文/大连市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 义务](行为规范002.lean#L267) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 7 条 · 义务](行为规范002.lean#L271) · [第 8 条 · 职责分工事项](条文补录801.lean#L356) · [第 9 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 11 条 · 任一情形](条文补录001.lean#L1218) · [12](大连市法律援助条例.lean#L11) · [第 13 条 · 同一记录可选事项核对](条文补录6701.lean#L347) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L317) · [第 15 条 · 义务](行为规范002.lean#L275) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 17 条 · 分项义务](条文补录301.lean#L577) · [18](大连市法律援助条例.lean#L30) · [第 19 条 · 工作日数余量](条文补录001.lean#L1235) · [第 20 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 21 条 · 工作日数余量](条文补录001.lean#L1249) · [第 22 条 · 期限余量](数值规则.lean#L405) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 24 条 · 阶段义务](条文补录501.lean#L275) · [第 25 条 · 列举情形之一](条文补录301.lean#L595) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 27 条 · 并列行为核对](条文补录2301.lean#L376) · [第 28 条 · 义务](行为规范002.lean#L279) · [第 29 条 · 列举情形之一](条文补录301.lean#L620) · [第 30 条 · 罚款上限](条文补录101.lean#L337) · [第 31 条 · 倍数罚款](条文补录101.lean#L351) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 34 条 · 何时开始施行](条文补录14201.lean#L499) |
| [大连市海域使用管理条例](原文/大连市海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [3](大连市海域使用管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 阶段义务](条文补录501.lean#L288) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 9 条 · 登记备案要求](条文补录2401.lean#L193) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L353) · [第 11 条 · 期限余量](数值规则.lean#L418) · [第 12 条 · 工作日数余量](条文补录001.lean#L1264) · [第 13 条 · 数量上限](条文补录101.lean#L368) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [15](大连市海域使用管理条例.lean#L34) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 17 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L234) · [第 19 条 · 所列节点之后的承办核对](条文补录10601.lean#L63) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 24 条 · 分项义务](条文补录301.lean#L640) · [第 25 条 · 并列行为核对](条文补录2301.lean#L390) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 27 条 · 分项义务](条文补录301.lean#L663) · [第 28 条 · 可选事项正反记录核对](条文补录9701.lean#L172) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 30 条 · 义务](行为规范002.lean#L286) · [第 31 条 · 可选申请及提议](条文补录3101.lean#L278) · [第 32 条 · 倍数罚款](条文补录101.lean#L385) · [第 33 条 · 倍数罚款](条文补录101.lean#L399) · [第 34 条 · 罚款区间](条文补录001.lean#L1279) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 36 条 · 罚款区间](条文补录001.lean#L1292) · [第 37 条 · 条件许可行为](条文补录901.lean#L298) · [第 38 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 39 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 40 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 41 条 · 按参照援引核对办理](条文补录9401.lean#L240) · [第 42 条 · 授权范围和办理记录](条文补录10901.lean#L301) · [第 43 条 · 何时开始施行](条文补录14201.lean#L513) |
| [大连市海洋环境保护条例](原文/大连市海洋环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 3 条 · 原则适用核对](条文补录3801.lean#L110) · [第 4 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 5 条 · 义务](行为规范002.lean#L293) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L516) · [第 8 条 · 义务](行为规范002.lean#L297) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L96) · [第 12 条 · 并列行为核对](条文补录2301.lean#L404) · [第 13 条 · 阶段义务](条文补录501.lean#L301) · [第 14 条 · 分句条件义务](条文补录601.lean#L625) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [16](大连市海洋环境保护条例.lean#L11) · [第 17 条 · 首项明确行为的选择办理](条文补录18401.lean#L62) · [第 18 条 · 组织实施主体](条文补录2201.lean#L194) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L638) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 21 条 · 结合情形核对](条文补录2701.lean#L298) · [第 22 条 · 义务](行为规范002.lean#L301) · [第 23 条 · 义务](行为规范002.lean#L305) · [第 24 条 · 义务](行为规范002.lean#L309) · [第 25 条 · 义务](行为规范002.lean#L313) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 27 条 · 条件义务](条文补录401.lean#L769) · [第 28 条 · 义务](行为规范002.lean#L317) · [第 29 条 · 义务](行为规范002.lean#L321) · [第 30 条 · 禁止分支的明文例外](条文补录11501.lean#L30) · [第 31 条 · 义务](行为规范002.lean#L325) · [32](大连市海洋环境保护条例.lean#L43) · [第 33 条 · 义务](行为规范002.lean#L329) · [第 34 条 · 禁止](行为规范002.lean#L333) · [第 35 条 · 工作日数余量](条文补录001.lean#L1305) · [第 36 条 · 义务](行为规范002.lean#L337) · [第 37 条 · 并列义务](条文补录401.lean#L782) · [第 38 条 · 义务](行为规范002.lean#L341) · [第 39 条 · 义务](行为规范002.lean#L345) · [第 40 条 · 正向行为及其限定核对](条文补录14809.lean#L12) · [第 41 条 · 义务](行为规范002.lean#L349) · [第 42 条 · 义务](行为规范002.lean#L353) · [第 43 条 · 规定要求核对](条文补录1401.lean#L260) · [第 44 条 · 并列三项任务](条文补录1101.lean#L169) · [第 45 条 · 条件义务](条文补录401.lean#L795) · [第 46 条 · 条件义务](条文补录401.lean#L808) · [第 47 条 · 并列行为核对](条文补录2301.lean#L418) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 49 条 · 罚款区间](条文补录001.lean#L1321) · [第 50 条 · 任一情形](条文补录001.lean#L1334) · [第 51 条 · 罚款区间](条文补录001.lean#L1349) · [第 52 条 · 罚款区间](数值规则.lean#L431) · [第 53 条 · 罚款区间](条文补录001.lean#L1365) · [第 54 条 · 罚款区间](条文补录001.lean#L1378) · [第 55 条 · 任一情形](条文补录001.lean#L1391) · [第 56 条 · 处分对象及认定核对](条文补录13701.lean#L173) · [第 57 条 · 法律法规转致](条文补录1001.lean#L273) · [第 58 条 · 数量上限](条文补录101.lean#L416) · [第 59 条 · 何时开始施行](条文补录14201.lean#L527) |
| [大连市消防条例](原文/大连市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L686) · [第 3 条 · 直接负责事项](条文补录801.lean#L386) · [第 4 条 · 义务](行为规范002.lean#L360) · [第 5 条 · 职责分工事项](条文补录801.lean#L401) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 7 条 · 义务](行为规范002.lean#L364) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 9 条 · 义务](行为规范002.lean#L368) · [第 10 条 · 条件义务](条文补录401.lean#L821) · [第 11 条 · 普遍禁止](条文补录701.lean#L157) · [第 12 条 · 阶段义务](条文补录501.lean#L314) · [第 13 条 · 及时办理](条文补录1201.lean#L507) · [14](大连市消防条例.lean#L11) · [第 15 条 · 分句条件禁止](条文补录601.lean#L651) · [第 16 条 · 分句条件义务](条文补录601.lean#L664) · [第 17 条 · 条件义务](条文补录401.lean#L834) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 19 条 · 义务](行为规范002.lean#L372) · [第 20 条 · 阶段义务](条文补录501.lean#L327) · [第 21 条 · 逐年办理](条文补录1201.lean#L520) · [第 22 条 · 阶段义务](条文补录501.lean#L340) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 24 条 · 禁止](行为规范002.lean#L376) · [第 25 条 · 数量下限](条文补录101.lean#L433) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 27 条 · 普遍禁止](条文补录701.lean#L170) · [第 28 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 29 条 · 并列时效核对](条文补录2301.lean#L432) · [第 30 条 · 义务](行为规范002.lean#L380) · [第 31 条 · 义务](行为规范002.lean#L384) · [第 32 条 · 义务](行为规范002.lean#L388) · [第 33 条 · 条件许可行为](条文补录901.lean#L311) · [第 34 条 · 阶段义务](条文补录501.lean#L353) · [第 35 条 · 主体许可行为](条文补录901.lean#L324) · [36](大连市消防条例.lean#L66) · [37](大连市消防条例.lean#L34) · [第 38 条 · 罚款区间](条文补录001.lean#L1406) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L83) · [第 40 条 · 罚款区间](条文补录001.lean#L1423) · [第 41 条 · 罚款区间](条文补录001.lean#L1439) · [第 42 条 · 罚款区间](数值规则.lean#L444) · [第 43 条 · 罚款区间](条文补录001.lean#L1452) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L191) · [第 46 条 · 何时开始施行](条文补录14401.lean#L14) |
| [大连市湿地保护条例](原文/大连市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e) | 31 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 数量上限](条文补录101.lean#L444) · [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 并列三项任务](条文补录1101.lean#L182) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 义务](行为规范002.lean#L395) · [第 7 条 · 义务](行为规范002.lean#L399) · [第 8 条 · 义务](行为规范002.lean#L403) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L311) · [第 10 条 · 义务](行为规范002.lean#L407) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 13 条 · 普遍禁止](条文补录701.lean#L183) · [第 14 条 · 义务](行为规范002.lean#L411) · [第 15 条 · 义务](行为规范002.lean#L415) · [第 16 条 · 数量上限](条文补录101.lean#L457) · [第 17 条 · 加强工作](条文补录1701.lean#L77) · [第 18 条 · 义务](行为规范002.lean#L419) · [第 19 条 · 并列义务](条文补录401.lean#L847) · [20](大连市湿地保护条例.lean#L11) · [第 21 条 · 禁止行为](条文补录001.lean#L1465) · [第 22 条 · 阶段义务](条文补录501.lean#L366) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 24 条 · 义务](行为规范002.lean#L423) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 26 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 27 条 · 义务](行为规范002.lean#L427) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 29 条 · 罚款区间](数值规则.lean#L457) · [第 30 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 31 条 · 何时开始施行](条文补录001.lean#L1485) |
| [大连市物业管理条例](原文/大连市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 义务](行为规范002.lean#L434) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 村居委员会职责](条文补录701.lean#L196) · [第 7 条 · 义务](行为规范002.lean#L438) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 10 条 · 规定要求核对](条文补录1401.lean#L286) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 12 条 · 义务](行为规范002.lean#L442) · [第 13 条 · 日数余量](条文补录001.lean#L1498) · [第 14 条 · 全部条件](条文补录001.lean#L1523) · [第 15 条 · 日数余量](条文补录001.lean#L1544) · [16](大连市物业管理条例.lean#L11) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 19 条 · 条件义务](条文补录401.lean#L860) · [第 20 条 · 日数余量](条文补录001.lean#L1560) · [第 21 条 · 日数余量](条文补录001.lean#L1575) · [第 22 条 · 办理管理主体](条文补录2201.lean#L207) · [第 23 条 · 比例下限](条文补录101.lean#L470) · [第 24 条 · 及时办理](条文补录1201.lean#L533) · [第 25 条 · 按项核对审议与决定事项](条文补录9301.lean#L182) · [第 26 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 27 条 · 数量下限](条文补录101.lean#L489) · [第 28 条 · 数量上限](条文补录101.lean#L501) · [第 29 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 30 条 · 日数余量](条文补录001.lean#L1589) · [第 31 条 · 清单职责适用](条文补录2001.lean#L153) · [第 32 条 · 禁止行为](条文补录001.lean#L1603) · [第 33 条 · 日数余量](条文补录001.lean#L1619) · [第 34 条 · 义务](行为规范002.lean#L446) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 36 条 · 条件义务](条文补录401.lean#L873) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 38 条 · 日数余量](条文补录001.lean#L1633) · [第 39 条 · 书面方式](条文补录1201.lean#L546) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 41 条 · 阶段义务](条文补录501.lean#L379) · [第 42 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 43 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 44 条 · 依规办理核对](条文补录3801.lean#L138) · [第 45 条 · 会同办理](条文补录1201.lean#L559) · [第 46 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 47 条 · 业主参与及过半同意](条文补录201.lean#L32) · [第 48 条 · 条件许可行为](条文补录901.lean#L337) · [第 49 条 · 选项和义务分句分别核对](条文补录10301.lean#L92) · [第 50 条 · 日数余量](条文补录001.lean#L1647) · [第 51 条 · 条件义务](条文补录401.lean#L886) · [第 52 条 · 义务](行为规范002.lean#L450) · [第 53 条 · 特定区域内外与界线核定](条文补录31601.lean#L8) · [第 54 条 · 业主参与及四分之三同意](条文补录201.lean#L49) · [第 55 条 · 数量上限](条文补录101.lean#L514) · [第 56 条 · 条件义务](条文补录401.lean#L899) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 58 条 · 并列原则核对](条文补录1401.lean#L299) · [第 59 条 · 义务](行为规范002.lean#L454) · [第 60 条 · 义务](行为规范002.lean#L458) · [第 61 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 62 条 · 期限余量](数值规则.lean#L471) · [第 63 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 65 条 · 择一事由的触发](条文补录12801.lean#L63) · [第 66 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 67 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [68](大连市物业管理条例.lean#L39) · [第 69 条 · 罚款区间](条文补录001.lean#L1660) · [第 70 条 · 罚款区间](条文补录001.lean#L1673) · [第 71 条 · 罚款区间](条文补录001.lean#L1686) · [第 72 条 · 罚款区间](条文补录001.lean#L1699) · [第 73 条 · 履职行为行政处分核对](条文补录3401.lean#L82) · [第 74 条 · 法律法规转致](条文补录1001.lean#L286) · [第 75 条 · 何时开始施行](条文补录14201.lean#L541) |
| [大连市特种海产品资源保护管理条例](原文/大连市特种海产品资源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L249) · [第 4 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [5](大连市特种海产品资源保护管理条例.lean#L11) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L416) · [8](大连市特种海产品资源保护管理条例.lean#L39) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 10 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 12 条 · 决定审批主体](条文补录2201.lean#L220) · [第 13 条 · 阶段义务](条文补录501.lean#L392) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 15 条 · 明示条件下不受特定限制](条文补录23201.lean#L29) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 18 条 · 普遍禁止](条文补录701.lean#L209) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 20 条 · 罚款区间](数值规则.lean#L484) · [第 21 条 · 倍数罚款](条文补录101.lean#L540) · [第 22 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 23 条 · 条件许可行为](条文补录901.lean#L350) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 26 条 · 授权范围和办理记录](条文补录10901.lean#L318) · [第 27 条 · 明示条件下不受特定限制](条文补录23201.lean#L50) · [第 28 条 · 何时开始施行](条文补录14201.lean#L555) |
| [大连市环境保护条例](原文/大连市环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 4 条 · 义务](行为规范002.lean#L465) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 6 条 · 职责分工事项](条文补录801.lean#L446) · [第 7 条 · 义务](行为规范002.lean#L469) · [第 8 条 · 义务](行为规范002.lean#L473) · [第 9 条 · 义务](行为规范002.lean#L477) · [第 10 条 · 并列义务](条文补录401.lean#L912) · [第 11 条 · 义务](行为规范002.lean#L481) · [第 12 条 · 义务](行为规范002.lean#L485) · [第 13 条 · 条件义务](条文补录401.lean#L925) · [第 14 条 · 分句条件禁止](条文补录601.lean#L690) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L292) · [第 16 条 · 义务](行为规范002.lean#L489) · [第 17 条 · 普遍禁止](条文补录701.lean#L222) · [第 18 条 · 义务](行为规范002.lean#L493) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 20 条 · 义务](行为规范002.lean#L497) · [第 21 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 22 条 · 数量下限](条文补录101.lean#L554) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [25](大连市环境保护条例.lean#L11) · [第 26 条 · 列举情形之一](条文补录301.lean#L702) · [第 27 条 · 义务](行为规范002.lean#L501) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 29 条 · 义务](行为规范002.lean#L505) · [第 30 条 · 义务](行为规范002.lean#L509) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 32 条 · 义务](行为规范002.lean#L513) · [第 33 条 · 义务](行为规范002.lean#L517) · [第 34 条 · 并列义务](条文补录401.lean#L938) · [第 35 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 36 条 · 并列两项任务](条文补录1101.lean#L195) · [第 37 条 · 日数余量](条文补录001.lean#L1714) · [第 38 条 · 分句条件禁止](条文补录601.lean#L703) · [第 39 条 · 主体许可行为](条文补录901.lean#L363) · [40](大连市环境保护条例.lean#L37) · [第 41 条 · 鼓励事项](条文补录1501.lean#L530) · [第 42 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 43 条 · 义务](行为规范002.lean#L521) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L544) · [第 45 条 · 阶段义务](条文补录501.lean#L405) · [第 46 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 50 条 · 依指定依据办理](条文补录1201.lean#L585) · [第 51 条 · 义务](行为规范002.lean#L525) · [第 52 条 · 分句条件义务](条文补录601.lean#L716) · [第 53 条 · 义务与禁止](条文补录601.lean#L729) · [第 54 条 · 义务](行为规范002.lean#L529) · [第 55 条 · 义务](行为规范002.lean#L533) · [第 56 条 · 条件义务](条文补录401.lean#L951) · [第 57 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 58 条 · 阶段义务](条文补录501.lean#L418) · [第 59 条 · 公示公开要求](条文补录2401.lean#L206) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 61 条 · 工作日数余量](条文补录001.lean#L1731) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 63 条 · 并列行为核对](条文补录2301.lean#L446) · [第 64 条 · 义务](行为规范002.lean#L537) · [第 65 条 · 条件许可行为](条文补录901.lean#L376) · [第 66 条 · 罚款区间](条文补录001.lean#L1746) · [第 67 条 · 罚款区间](条文补录001.lean#L1759) · [第 68 条 · 罚款区间](数值规则.lean#L503) · [第 69 条 · 罚款区间](条文补录001.lean#L1772) · [第 70 条 · 罚款区间](条文补录001.lean#L1785) · [第 71 条 · 罚款区间](条文补录001.lean#L1798) · [第 72 条 · 罚款区间](条文补录001.lean#L1811) · [第 73 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 74 条 · 责令事项及前提核对](条文补录13701.lean#L227) · [第 75 条 · 何时开始施行](条文补录14201.lean#L569) |
| [大连市生活垃圾分类管理条例](原文/大连市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L721) · [3](大连市生活垃圾分类管理条例.lean#L99) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 5 条 · 义务](行为规范002.lean#L544) · [第 6 条 · 义务](行为规范002.lean#L548) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 8 条 · 村居委员会职责](条文补录701.lean#L235) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 11 条 · 机构身份与应办事项记录](条文补录14806.lean#L28) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L234) · [第 13 条 · 义务](行为规范002.lean#L552) · [第 14 条 · 义务](行为规范002.lean#L556) · [第 15 条 · 义务](行为规范002.lean#L560) · [第 16 条 · 条件义务](条文补录401.lean#L964) · [第 17 条 · 条件义务](条文补录401.lean#L977) · [第 18 条 · 义务](行为规范002.lean#L564) · [第 19 条 · 义务](行为规范002.lean#L568) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 21 条 · 义务](行为规范002.lean#L572) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 23 条 · 并列两项任务](条文补录1101.lean#L208) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 28 条 · 鼓励事项](条文补录1501.lean#L558) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 30 条 · 将字限定与同案行为核对](条文补录8101.lean#L161) · [第 31 条 · 义务](行为规范002.lean#L576) · [第 32 条 · 制定文件](条文补录1601.lean#L428) · [第 33 条 · 逐项履行和适用性核对](条文补录7901.lean#L65) · [34](大连市生活垃圾分类管理条例.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L990) · [第 36 条 · 适用语境与履行义务](条文补录14811.lean#L28) · [第 37 条 · 并列依据核对](条文补录2301.lean#L460) · [第 38 条 · 条件义务](条文补录401.lean#L1003) · [第 39 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 40 条 · 按引导语核对前两项义务](条文补录16301.lean#L249) · [41](大连市生活垃圾分类管理条例.lean#L57) · [第 42 条 · 并列依据核对](条文补录2301.lean#L474) · [第 43 条 · 两项禁止](条文补录601.lean#L742) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 46 条 · 分项义务](条文补录301.lean#L739) · [第 47 条 · 条件义务](条文补录401.lean#L1016) · [第 48 条 · 义务](行为规范002.lean#L580) · [第 49 条 · 两项措施逐项核对](条文补录10401.lean#L183) · [第 50 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 51 条 · 义务](行为规范002.lean#L584) · [第 52 条 · 义务](行为规范002.lean#L588) · [第 53 条 · 义务](行为规范002.lean#L592) · [第 54 条 · 义务](行为规范002.lean#L596) · [第 55 条 · 义务](行为规范002.lean#L600) · [第 56 条 · 工作日数余量](条文补录001.lean#L1824) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 58 条 · 罚款区间](数值规则.lean#L516) · [第 59 条 · 罚款区间](条文补录001.lean#L1838) · [第 60 条 · 任一情形](条文补录001.lean#L1851) · [第 61 条 · 任一情形](条文补录001.lean#L1866) · [第 62 条 · 任一情形](条文补录001.lean#L1881) · [第 63 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 64 条 · 完整前件与适用依据分支](条文补录14802.lean#L11) · [第 65 条 · 释义的正向归入](条文补录21201.lean#L56) · [第 66 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 67 条 · 何时开始施行](条文补录14201.lean#L583) |
| [大连市畜禽养殖污染防治条例](原文/大连市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L247) · [第 4 条 · 义务](行为规范002.lean#L607) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 及时办理](条文补录1201.lean#L611) · [第 7 条 · 义务](行为规范002.lean#L611) · [第 8 条 · 并列依据核对](条文补录2301.lean#L488) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 义务](行为规范002.lean#L615) · [第 11 条 · 义务](行为规范002.lean#L619) · [12](大连市畜禽养殖污染防治条例.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 14 条 · 按项核对明列禁止](条文补录9301.lean#L216) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [16](大连市畜禽养殖污染防治条例.lean#L26) · [第 17 条 · 并列行为核对](条文补录2301.lean#L502) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 20 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 21 条 · 义务](行为规范002.lean#L623) · [第 22 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 23 条 · 标准规范核对](条文补录1401.lean#L312) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 25 条 · 义务](行为规范002.lean#L627) · [第 26 条 · 鼓励事项](条文补录1501.lean#L586) · [第 27 条 · 及时办理](条文补录1201.lean#L624) · [第 28 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 29 条 · 及时办理](条文补录1201.lean#L637) · [第 30 条 · 义务](行为规范002.lean#L631) · [第 31 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 33 条 · 义务](行为规范002.lean#L635) · [第 34 条 · 条件权利行使](条文补录901.lean#L389) · [第 35 条 · 法律法规转致](条文补录1001.lean#L325) · [第 36 条 · 罚款区间](数值规则.lean#L529) · [第 37 条 · 罚款区间](条文补录001.lean#L1897) · [第 38 条 · 罚款区间](条文补录001.lean#L1910) · [第 39 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [40](大连市畜禽养殖污染防治条例.lean#L50) · [第 41 条 · 组织实施主体](条文补录2201.lean#L233) · [第 42 条 · 何时开始施行](条文补录14201.lean#L597) |
| [大连市知识产权保护与促进条例](原文/大连市知识产权保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L758) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 义务](行为规范002.lean#L642) · [5](大连市知识产权保护与促进条例.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L600) · [第 7 条 · 义务](行为规范002.lean#L646) · [第 8 条 · 并列两项任务](条文补录1101.lean#L221) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L461) · [第 11 条 · 义务](行为规范002.lean#L650) · [第 12 条 · 并列行为核对](条文补录2301.lean#L516) · [第 13 条 · 义务](行为规范002.lean#L654) · [第 14 条 · 并列行为核对](条文补录2301.lean#L530) · [15](大连市知识产权保护与促进条例.lean#L48) · [第 16 条 · 义务](行为规范002.lean#L658) · [第 17 条 · 义务](行为规范002.lean#L662) · [第 18 条 · 条件许可行为](条文补录901.lean#L402) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 20 条 · 义务](行为规范002.lean#L666) · [第 21 条 · 义务](行为规范002.lean#L670) · [第 22 条 · 义务](行为规范002.lean#L674) · [第 23 条 · 并列两项任务](条文补录1101.lean#L234) · [第 24 条 · 并列四项任务](条文补录1101.lean#L247) · [第 25 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 26 条 · 并列两项任务](条文补录1101.lean#L260) · [第 27 条 · 义务](行为规范002.lean#L678) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L614) · [第 29 条 · 义务](行为规范002.lean#L682) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 31 条 · 义务](行为规范002.lean#L686) · [第 32 条 · 何时开始施行](条文补录001.lean#L1923) |
| [大连市社会信用条例](原文/大连市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8) | 62 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L775) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 普遍禁止](条文补录701.lean#L248) · [第 5 条 · 义务](行为规范002.lean#L693) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 7 条 · 办理管理主体](条文补录2201.lean#L246) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 9 条 · 义务](行为规范002.lean#L697) · [第 10 条 · 义务](行为规范002.lean#L701) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [12](大连市社会信用条例.lean#L11) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L54) · [14](大连市社会信用条例.lean#L45) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L233) · [第 16 条 · 鼓励事项](条文补录1501.lean#L628) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L479) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 20 条 · 条件义务](条文补录401.lean#L1029) · [第 21 条 · 义务](行为规范002.lean#L705) · [第 22 条 · 鼓励事项](条文补录1501.lean#L642) · [第 23 条 · 义务](行为规范002.lean#L709) · [第 24 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L250) · [第 25 条 · 分项禁止](条文补录301.lean#L791) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 28 条 · 义务](行为规范002.lean#L713) · [第 29 条 · 清单许可适用](条文补录2001.lean#L167) · [第 30 条 · 适应关系核对](条文补录2701.lean#L324) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 32 条 · 任一情形](条文补录001.lean#L1936) · [第 33 条 · 条件义务](条文补录401.lean#L1042) · [第 34 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 35 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 36 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 37 条 · 鼓励事项](条文补录1501.lean#L656) · [第 38 条 · 义务](行为规范002.lean#L717) · [第 39 条 · 义务](行为规范002.lean#L721) · [第 40 条 · 义务限定核对·接收方](条文补录10001.lean#L12) · [第 41 条 · 任一情形](条文补录001.lean#L1954) · [第 42 条 · 期限余量](数值规则.lean#L542) · [第 43 条 · 工作日数余量](条文补录001.lean#L1970) · [第 44 条 · 分句条件义务](条文补录601.lean#L755) · [第 45 条 · 义务](行为规范002.lean#L725) · [第 46 条 · 义务](行为规范002.lean#L729) · [第 47 条 · 鼓励事项](条文补录1501.lean#L670) · [第 48 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 50 条 · 并列原则核对](条文补录1401.lean#L338) · [第 51 条 · 义务](行为规范002.lean#L733) · [第 52 条 · 义务](行为规范002.lean#L737) · [第 53 条 · 义务与禁止](条文补录601.lean#L768) · [第 54 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 55 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 56 条 · 义务](行为规范002.lean#L741) · [第 57 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 59 条 · 罚款区间](条文补录001.lean#L1983) · [第 60 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 61 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 62 条 · 何时开始施行](条文补录27401.lean#L28) |
| [大连市种子管理条例](原文/大连市种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14804.lean#L12) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 5 条 · 办理管理主体](条文补录2201.lean#L259) · [第 6 条 · 鼓励事项](条文补录1501.lean#L684) · [第 7 条 · 并列义务](条文补录401.lean#L1055) · [第 8 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 9 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 11 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 12 条 · 直接禁止行为](条文补录14810.lean#L13) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 14 条 · 并列禁止记录核对](条文补录10101.lean#L52) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 17 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L497) · [第 19 条 · 直接负责事项](条文补录801.lean#L476) · [第 20 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L138) · [第 21 条 · 禁止行为与对象同案核对](条文补录7601.lean#L460) · [22](大连市种子管理条例.lean#L11) · [第 23 条 · 罚款区间](数值规则.lean#L557) · [第 24 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 25 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L130) · [第 26 条 · 履职行为行政处分核对](条文补录3401.lean#L110) · [第 27 条 · 司法机关追究分支](条文补录1001.lean#L338) · [第 28 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 31 条 · 何时开始施行](条文补录18101.lean#L28) |
| [大连市经营主体服务条例](原文/大连市经营主体服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 义务](行为规范002.lean#L748) · [第 5 条 · 义务](行为规范002.lean#L752) · [第 6 条 · 义务和选项分句分别核对](条文补录10301.lean#L108) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 8 条 · 数量上限](条文补录101.lean#L565) · [第 9 条 · 义务](行为规范002.lean#L756) · [第 10 条 · 义务](行为规范002.lean#L760) · [第 11 条 · 义务](行为规范002.lean#L764) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 13 条 · 并列两项任务](条文补录1101.lean#L273) · [第 14 条 · 清单义务适用](条文补录2001.lean#L181) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 16 条 · 条件禁止](条文补录401.lean#L1068) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 19 条 · 义务](行为规范002.lean#L768) · [第 20 条 · 义务](行为规范002.lean#L772) · [第 21 条 · 并列两项任务](条文补录1101.lean#L286) · [第 22 条 · 义务](行为规范002.lean#L776) · [第 23 条 · 义务](行为规范002.lean#L780) · [24](大连市经营主体服务条例.lean#L11) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L299) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 27 条 · 适用语境与履行义务](条文补录14811.lean#L45) · [28](大连市经营主体服务条例.lean#L28) · [第 29 条 · 义务](行为规范002.lean#L784) · [第 30 条 · 先义务后禁止分句核对](条文补录4901.lean#L46) · [第 31 条 · 办理程度核对](条文补录2501.lean#L312) · [第 32 条 · 义务](行为规范002.lean#L788) · [第 33 条 · 义务](行为规范002.lean#L792) · [第 34 条 · 层级履行核对](条文补录4701.lean#L43) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 37 条 · 何时开始施行](条文补录001.lean#L2000) |
| [大连市轨道交通条例](原文/大连市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L811) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 并列原则核对](条文补录1401.lean#L364) · [第 5 条 · 职责分工事项](条文补录801.lean#L491) · [第 6 条 · 决定审批主体](条文补录2201.lean#L272) · [第 7 条 · 义务](行为规范002.lean#L799) · [第 8 条 · 规划方案核对](条文补录1401.lean#L377) · [第 9 条 · 听取职责核对](条文补录2801.lean#L273) · [第 10 条 · 条件义务](条文补录401.lean#L1081) · [第 11 条 · 未办手续禁止分支](条文补录3501.lean#L41) · [第 12 条 · 义务限定核对·用途限定](条文补录10001.lean#L33) · [第 13 条 · 组织实施主体](条文补录2201.lean#L285) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 18 条 · 提前量](条文补录101.lean#L577) · [第 19 条 · 数量下限](条文补录101.lean#L588) · [第 20 条 · 义务](行为规范002.lean#L803) · [第 21 条 · 义务](行为规范002.lean#L807) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 23 条 · 义务](行为规范002.lean#L811) · [第 24 条 · 义务](行为规范002.lean#L815) · [第 25 条 · 义务](行为规范002.lean#L819) · [第 26 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 27 条 · 义务](行为规范002.lean#L823) · [第 28 条 · 义务](行为规范002.lean#L827) · [第 29 条 · 义务与禁止](条文补录601.lean#L781) · [第 30 条 · 条件义务](条文补录401.lean#L1094) · [31](大连市轨道交通条例.lean#L11) · [32](大连市轨道交通条例.lean#L25) · [第 33 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 34 条 · 首项核对明列禁止](条文补录17501.lean#L75) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 36 条 · 义务](行为规范002.lean#L831) · [第 37 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 38 条 · 义务](行为规范002.lean#L835) · [第 39 条 · 周期办理](条文补录1201.lean#L650) · [第 40 条 · 义务](行为规范002.lean#L839) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 42 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 44 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 45 条 · 禁止行为](条文补录001.lean#L2013) · [第 46 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 47 条 · 会同办理](条文补录1201.lean#L663) · [第 48 条 · 并列行为核对](条文补录2301.lean#L544) · [第 49 条 · 阶段义务](条文补录501.lean#L431) · [第 50 条 · 组织职责核对](条文补录2801.lean#L286) · [第 51 条 · 配合职责核对](条文补录2801.lean#L299) · [第 52 条 · 任一情形](条文补录001.lean#L2031) · [第 53 条 · 条件许可行为](条文补录901.lean#L415) · [第 54 条 · 罚款区间](条文补录001.lean#L2048) · [第 55 条 · 罚款区间](数值规则.lean#L580) · [第 56 条 · 任一情形](条文补录001.lean#L2062) · [第 57 条 · 罚款区间](条文补录001.lean#L2078) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 59 条 · 任一情形](条文补录001.lean#L2093) · [第 60 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 63 条 · 何时开始施行](条文补录001.lean#L2108) |
| [大连市通信基础设施建设与保护条例](原文/大连市通信基础设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 义务](行为规范002.lean#L846) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 义务](行为规范002.lean#L850) · [第 6 条 · 两项禁止](条文补录601.lean#L794) · [第 7 条 · 并列原则核对](条文补录1401.lean#L390) · [第 8 条 · 义务](行为规范002.lean#L854) · [第 9 条 · 义务](行为规范002.lean#L858) · [第 10 条 · 分句条件义务](条文补录601.lean#L807) · [第 11 条 · 条件义务](条文补录401.lean#L1107) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 14 条 · 数量下限](条文补录101.lean#L600) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 16 条 · 条件义务](条文补录401.lean#L1120) · [第 17 条 · 标准规范核对](条文补录1401.lean#L403) · [第 18 条 · 条件义务](条文补录401.lean#L1133) · [第 19 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 20 条 · 条件义务](条文补录401.lean#L1146) · [第 21 条 · 义务限定核对·时机与频次](条文补录10001.lean#L75) · [第 22 条 · 及时办理](条文补录1201.lean#L676) · [第 23 条 · 禁止行为](条文补录001.lean#L2121) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 25 条 · 数量下限](条文补录101.lean#L615) · [第 26 条 · 处罚转致核对](条文补录3301.lean#L110) · [27](大连市通信基础设施建设与保护条例.lean#L11) · [第 28 条 · 何时开始施行](条文补录001.lean#L2143) |
| [大连市邮政条例](原文/大连市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L827) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 义务](行为规范002.lean#L865) · [第 5 条 · 原则适用核对](条文补录3801.lean#L152) · [第 6 条 · 加强工作](条文补录1701.lean#L90) · [第 7 条 · 义务](行为规范002.lean#L869) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 11 条 · 阶段义务](条文补录501.lean#L444) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L350) · [13](大连市邮政条例.lean#L11) · [第 14 条 · 义务](行为规范002.lean#L873) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 16 条 · 鼓励事项](条文补录1501.lean#L698) · [第 17 条 · 日数余量](条文补录001.lean#L2156) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 19 条 · 义务](行为规范002.lean#L877) · [第 20 条 · 义务](行为规范002.lean#L881) · [第 21 条 · 禁止行为](条文补录001.lean#L2170) · [第 22 条 · 另有规定例外核对](条文补录8001.lean#L131) · [第 23 条 · 日数余量](条文补录001.lean#L2188) · [第 24 条 · 日数余量](条文补录001.lean#L2201) · [第 25 条 · 日数余量](条文补录001.lean#L2215) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 27 条 · 义务](行为规范002.lean#L885) · [第 28 条 · 鼓励事项](条文补录1501.lean#L712) · [第 29 条 · 义务](行为规范002.lean#L889) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 31 条 · 条件许可行为](条文补录901.lean#L428) · [第 32 条 · 义务](行为规范002.lean#L893) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L176) · [34](大连市邮政条例.lean#L65) · [第 35 条 · 义务](行为规范002.lean#L897) · [第 36 条 · 并列义务](条文补录401.lean#L1159) · [第 37 条 · 特定人义务与承担记录](条文补录21401.lean#L26) · [第 38 条 · 期限余量](数值规则.lean#L593) · [第 39 条 · 义务](行为规范002.lean#L901) · [第 40 条 · 罚款区间](条文补录001.lean#L2228) · [第 41 条 · 罚款区间](条文补录001.lean#L2241) · [第 42 条 · 罚款区间](条文补录001.lean#L2254) · [第 43 条 · 罚款区间](条文补录001.lean#L2267) · [第 44 条 · 罚款区间](条文补录001.lean#L2280) · [45](大连市邮政条例.lean#L34) · [第 46 条 · 何时开始施行](条文补录27401.lean#L42) |
| [大连市防震减灾条例](原文/大连市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd) | 30 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L843) · [第 3 条 · 义务](行为规范001.lean#L302) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 5 条 · 义务](行为规范001.lean#L306) · [第 6 条 · 义务](行为规范001.lean#L310) · [第 7 条 · 义务](行为规范001.lean#L314) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 义务](行为规范001.lean#L318) · [第 10 条 · 义务](行为规范001.lean#L322) · [第 11 条 · 两项禁止](条文补录601.lean#L820) · [第 12 条 · 义务](行为规范001.lean#L326) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L324) · [第 14 条 · 分项义务](条文补录301.lean#L859) · [第 15 条 · 义务](行为规范001.lean#L330) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 18 条 · 义务](行为规范001.lean#L334) · [第 19 条 · 义务](行为规范001.lean#L338) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L325) · [第 21 条 · 义务](行为规范001.lean#L342) · [第 22 条 · 并列两项任务](条文补录1101.lean#L299) · [第 23 条 · 义务](行为规范001.lean#L346) · [24](大连市防震减灾条例.lean#L11) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 26 条 · 加强工作](条文补录1701.lean#L103) · [第 27 条 · 义务](行为规范001.lean#L350) · [第 28 条 · 义务](行为规范001.lean#L354) · [第 29 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 30 条 · 何时开始施行](条文补录14201.lean#L611) |
| [大连市风景名胜区条例](原文/大连市风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 3 条 · 义务](行为规范002.lean#L908) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 6 条 · 义务](行为规范002.lean#L912) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 8 条 · 首项核对明列禁止](条文补录17501.lean#L96) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L457) · [第 10 条 · 阶段义务](条文补录501.lean#L470) · [第 11 条 · 条件义务](条文补录401.lean#L1172) · [第 12 条 · 批准或同意等前提](条文补录501.lean#L483) · [第 13 条 · 并列行为核对](条文补录2301.lean#L558) · [14](大连市风景名胜区条例.lean#L54) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L520) · [16](大连市风景名胜区条例.lean#L11) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L338) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 23 条 · 制定编制主体](条文补录2201.lean#L298) · [第 24 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 25 条 · 罚款区间](数值规则.lean#L607) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L207) · [27](大连市风景名胜区条例.lean#L28) · [第 28 条 · 司法机关追究分支](条文补录1001.lean#L377) · [第 29 条 · 授权范围和办理记录](条文补录10901.lean#L335) · [第 30 条 · 何时开始施行](条文补录001.lean#L2294) |
| [大连港口条例](原文/大连港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 3 条 · 职责分工事项](条文补录801.lean#L536) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 义务](行为规范002.lean#L919) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 7 条 · 规划方案核对](条文补录1401.lean#L416) · [第 8 条 · 数量上限](条文补录101.lean#L627) · [第 9 条 · 数量上限](条文补录101.lean#L640) · [10](大连港口条例.lean#L11) · [第 11 条 · 规划方案核对](条文补录1401.lean#L429) · [第 12 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 13 条 · 义务](行为规范002.lean#L923) · [第 14 条 · 期限余量](数值规则.lean#L629) · [第 15 条 · 及时办理](条文补录1201.lean#L715) · [第 16 条 · 并列义务](条文补录401.lean#L1185) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 18 条 · 义务](行为规范002.lean#L927) · [第 19 条 · 并列行为核对](条文补录2301.lean#L572) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L643) · [21](大连港口条例.lean#L30) · [第 22 条 · 两项措施逐项核对](条文补录10401.lean#L259) · [第 23 条 · 义务](行为规范002.lean#L931) · [第 24 条 · 义务](行为规范002.lean#L935) · [第 25 条 · 立即办理](条文补录1201.lean#L728) · [第 26 条 · 立即办理](条文补录1201.lean#L741) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 31 条 · 并列行为核对](条文补录2301.lean#L586) · [第 32 条 · 列举情形之一](条文补录301.lean#L877) · [第 33 条 · 义务](行为规范002.lean#L939) · [第 34 条 · 罚款区间](条文补录001.lean#L2307) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 36 条 · 列举行为行政处分核对](条文补录3401.lean#L124) · [第 37 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 39 条 · 授权范围和办理记录](条文补录10901.lean#L352) · [第 40 条 · 何时开始施行](条文补录14201.lean#L625) |
| [大连金石滩国家旅游度假区条例](原文/大连金石滩国家旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa58327a07133) | 11 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L369) · [5](大连金石滩国家旅游度假区条例.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [7](大连金石滩国家旅游度假区条例.lean#L26) · [8](大连金石滩国家旅游度假区条例.lean#L43) · [9](大连金石滩国家旅游度假区条例.lean#L58) · [第 10 条 · 职责分配中的具体承办事项](条文补录21501.lean#L53) · [第 11 条 · 何时开始施行](条文补录14201.lean#L639) |
| [大连高新技术产业园区条例](原文/大连高新技术产业园区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 同版术语及简称与属类核对](条文补录10801.lean#L12) · [第 3 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L96) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L78) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [7](大连高新技术产业园区条例.lean#L11) · [第 8 条 · 并列原则核对](条文补录1401.lean#L442) · [9](大连高新技术产业园区条例.lean#L30) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 11 条 · 支持事项](条文补录1501.lean#L726) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [13](大连高新技术产业园区条例.lean#L47) · [14](大连高新技术产业园区条例.lean#L64) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 16 条 · 鼓励事项](条文补录1501.lean#L740) · [第 17 条 · 鼓励事项](条文补录1501.lean#L754) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 19 条 · 鼓励事项](条文补录1501.lean#L768) · [20](大连高新技术产业园区条例.lean#L97) · [第 21 条 · 并列行为核对](条文补录2301.lean#L600) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 28 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 30 条 · 何时开始施行](条文补录14201.lean#L653) |
| [大连市城市商业网点规划建设管理条例](原文/大连市城市商业网点规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 4 条 · 条件义务](条文补录401.lean#L262) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 7 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 9 条 · 须事先取得批准](条文补录1301.lean#L169) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 11 条 · 罚款区间](数值规则.lean#L176) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 14 条 · 条件许可行为](条文补录901.lean#L207) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 16 条 · 司法机关追究分支](条文补录1001.lean#L104) · [第 17 条 · 何时开始施行](条文补录14201.lean#L216) |
| [大连市节约用水条例](原文/大连市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e5d371c7fdd) | 待核 | [原文第 40 行](原文/大连市节约用水条例.md?plain=1#L40) · [节选 · 适用范围](条文节选.lean#L8) |
