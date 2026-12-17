# 武汉市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 98 件**　共归档 98 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 4,226 / 4,226 个可计条号，其中 4,129 条涉及具体规则，另有 97 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [武汉市专利管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd)

索引公布日 2021-02-25，施行日 2021-02-25。

> 第四条　  市、区人民政府管理专利工作的部门按照各自的职责负责本行政区域内的专利管理工作，其他有关部门按规定的职责做好专利管理工作。

[第 4 条 · 负责本行政区域专利管理的专利工作部门 · 查看 Lean 形式化](武汉市专利管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负责本行政区域专利管理的专利工作部门。市、区专利工作部门在本行政区域内按各自职责负责专利管理，其他有关部门按规定职责参与。 -/
inductive PatentManagementDepartment where
  | cityPatent | districtPatent | otherRelevant

inductive PatentManagementRole where
  | responsible | participating | outsideScope
  deriving DecidableEq

def patentManagementRole (department : PatentManagementDepartment)
    (inOwnJurisdiction prescribedDuty : Bool) : PatentManagementRole :=
  match department with
  | .cityPatent | .districtPatent =>
      if inOwnJurisdiction && prescribedDuty then .responsible else .outsideScope
  | .otherRelevant =>
      if prescribedDuty then .participating else .outsideScope

theorem districtPatentDepartmentManagesWithinJurisdiction :
    patentManagementRole .districtPatent true true = .responsible := rfl

example : patentManagementRole .cityPatent false true ≠ .responsible := by decide
example : patentManagementRole .otherRelevant true true = .participating := by decide
```

</details>

> 第六条　  市设立的专利保护鉴定委员会受市管理专利工作的部门、人民法院、仲裁委员会的委托或者当事人的请求，进行与专利保护范围有关的鉴定工作。

[第 6 条 · 委员会鉴定事项及其提出方式 · 查看 Lean 形式化](武汉市专利管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会鉴定事项及其提出方式。鉴定须涉及专利保护范围，分别识别三个委托主体及当事人请求。 -/
inductive PatentAssessmentReferral where
  | cityPatentDepartmentCommission | courtCommission | arbitrationCommission
  | partyRequest | other

def patentAssessmentApplies (referral : PatentAssessmentReferral)
    (concernsScopeOfProtection : Bool) : Bool :=
  match referral with
  | .cityPatentDepartmentCommission | .courtCommission | .arbitrationCommission | .partyRequest =>
      concernsScopeOfProtection
  | .other => false

theorem courtCommissionQualifiesForPatentAssessment :
    patentAssessmentApplies .courtCommission true = true := rfl

example : patentAssessmentApplies .partyRequest true = true := rfl
example : patentAssessmentApplies .courtCommission false = false := rfl
example : patentAssessmentApplies .other true = false := rfl
```

</details>

### [武汉市中小学校安全条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638)

索引公布日 2011-08-28。

> 第十二条　文化部门应当依法禁止在学校周边二百米范围内设立互联网上网服务营业场所、营业性歌舞娱乐场所。

[第 12 条 · 学校周边设立营业场所限制 · 查看 Lean 形式化](武汉市中小学校安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校周边设立营业场所限制。文化部门依法禁止学校周边二百米范围内设立上网服务营业场所或营业性歌舞娱乐场所 -/
def schoolVicinityBusinessBanned (listedCommercialVenue : Bool) (distanceMeters : Nat) : Bool :=
  listedCommercialVenue && decide (distanceMeters ≤ 200)

theorem schoolBusinessBoundary :
    schoolVicinityBusinessBanned true 200 = true ∧ schoolVicinityBusinessBanned true 201 = false := by decide

example : schoolVicinityBusinessBanned true 199 = true := by decide
example : schoolVicinityBusinessBanned false 199 = false := by decide
```

</details>

### [武汉市人民代表大会代表议案和建议工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8)

索引公布日 2004-04-11。

> 第十七条　代表对涉及本人及亲属的诉讼案件的问题或者本人作为一方当事人的法定代表人、代理人、辩护人的诉讼案件的问题，不宜以建议的方式提出。

[第 17 条 · 利益相关案件不宜用代表建议提出 · 查看 Lean 形式化](武汉市人民代表大会代表议案和建议工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利益相关案件不宜用代表建议提出。涉及本人亲属的诉讼或本人任一方的法定代表人代理人辩护人的案件不宜作为建议 -/
def personalCaseProposalInappropriate (deputyProposal litigationCase deputyOrRelativeInvolved deputyRepresentsParty deputyAgentOrDefender : Bool) : Bool :=
  deputyProposal && litigationCase && (deputyOrRelativeInvolved || deputyRepresentsParty || deputyAgentOrDefender)

theorem personalCaseProposalInappropriateBoundary :
    personalCaseProposalInappropriate true true true true true = true ∧ personalCaseProposalInappropriate true false true true true = false := by decide

example : personalCaseProposalInappropriate true true true true true = true := by decide
example : personalCaseProposalInappropriate true false true true true = false := by decide
```

</details>

### [武汉市人民调解条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2)

索引公布日 2008-12-27，施行日 2009-02-01。

> 第一条　为了规范和加强人民调解工作，及时化解民间纠纷，促进社会和谐稳定，根据宪法和有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](武汉市人民调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规范并加强工作、及时化解民间纠纷、促进社会和谐稳定。 -/
def isMediationPurpose (purpose : Nat) : Bool := purpose == 1 || purpose == 2 || purpose == 3
theorem isMediationPurposeRule : isMediationPurpose 2 = true := by rfl
example : isMediationPurpose 3 = true := by decide
example : isMediationPurpose 4 = false := by decide
```

</details>

> 第二十条　人民调解委员会受理调解公民之间、公民与法人和其他社会组织之间的下列民间纠纷：
> （一）婚姻、家庭、邻里纠纷；
> （二）人身侵权、损害赔偿、债权债务纠纷；
> （三）土地承包、生产经营纠纷；
> （四）劳动争议纠纷；
> （五）涉及民事权利义务的其他纠纷。

[第 20 条 · 纠纷受理的正面范围 · 查看 Lean 形式化](武汉市人民调解条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纠纷受理的正面范围。须符合条文列明的当事人范围和纠纷类型。 -/
def withinMediationScope (eligibleParties civilDispute : Bool) : Bool := eligibleParties && civilDispute
theorem withinMediationScopeRule : withinMediationScope true false = false := by rfl
example : withinMediationScope true true = true := by decide
example : withinMediationScope true false = false := by decide
```

</details>

> 第二十一条　人民调解委员会不得受理调解下列纠纷：
> （一）法律、法规规定只能由专门机关管辖处理的，或者是法律、法规禁止采用民间调解方式解决的；
> （二）人民法院、公安机关或者其他行政机关已经受理或者解决的。

[第 21 条 · 不予受理 · 查看 Lean 形式化](武汉市人民调解条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不予受理。专属管辖、法定禁用民间调解或指定机关已受理或解决，任一即不得受理。 -/
def barredFromMediation (exclusive prohibited alreadyHandled : Bool) : Bool := exclusive || prohibited || alreadyHandled
theorem barredFromMediationRule : barredFromMediation false false true = true := by rfl
example : barredFromMediation false true false = true := by decide
example : barredFromMediation false false false = false := by decide
```

</details>

### [武汉市人民防空条例](https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36)

索引公布日 2025-06-23，施行日 2025-06-23。

> 第一条　为了促进人民防空建设，有效组织人民防空，保护人民生命财产安全，根据《中华人民共和国人民防空法》、《湖北省实施〈中华人民共和国人民防空法〉办法》，结合本市实际，制定本条例。

[第 1 条 · 制定依据 · 查看 Lean 形式化](武汉市人民防空条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。列举人民防空法及湖北省实施办法两项制定依据。 -/
def isCitedAuthority (basis : Nat) : Bool := basis == 1 || basis == 2
theorem isCitedAuthorityRule : isCitedAuthority 2 = true := by rfl
example : isCitedAuthority 1 = true := by decide
example : isCitedAuthority 3 = false := by decide
```

</details>

> 第三条　市人民政府、武汉警备区领导本市人民防空工作。各区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）和同级军事机关领导本区的人民防空工作。
> 市、区人民防空主管部门管理本行政区域的人民防空工作。
> 乡镇人民政府、街道办事处按照国家、省、市的有关规定开展人民防空工作。
> 市、区发展改革、建设、规划、自然资源等部门在各自职责范围内做好人民防空工作。

[第 3 条 · 行政区域管理机关 · 查看 Lean 形式化](武汉市人民防空条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域管理机关。本行政区域人民防空工作由市、区主管部门管理。 -/
def isTerritorialAdministrator (level : Nat) : Bool := level == 1 || level == 2
theorem isTerritorialAdministratorRule : isTerritorialAdministrator 2 = true := by rfl
example : isTerritorialAdministrator 1 = true := by decide
example : isTerritorialAdministrator 3 = false := by decide
```

</details>

> 第四条　市、区人民政府应当将人民防空建设纳入同级国民经济和社会发展计划，按照适应现代战争需要、平战结合、方便群众的原则制定人民防空工程建设和通信警报建设规划，并纳入城市总体规划，同步组织实施。

[第 4 条 · 行政规划纳入 · 查看 Lean 形式化](武汉市人民防空条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政规划纳入。将建设纳入同级经济社会发展计划，将有关专项规划纳入城市总体规划。 -/
def planningInclusionComplete (includedInDevelopmentPlan includedInCityPlan : Bool) : Bool := includedInDevelopmentPlan && includedInCityPlan
theorem planningInclusionCompleteRule : planningInclusionComplete true false = false := by rfl
example : planningInclusionComplete true true = true := by decide
example : planningInclusionComplete true false = false := by decide
```

</details>

> 第五条　人民防空经费由市、区人民政府和社会共同负担。
> 市、区人民政府应当将人民防空经费列入同级财政预算。
> 有关单位应当按照国家、省有关规定负担人民防空经费。
> 人民防空经费应当专款专用，任何单位和个人不得截留或者挪用。

[第 5 条 · 财政预算与资金用途 · 查看 Lean 形式化](武汉市人民防空条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算与资金用途。政府经费列入同级财政预算，并专款专用。 -/
def budgetControlsMet (budgeted earmarked : Bool) : Bool := budgeted && earmarked
theorem budgetControlsMetRule : budgetControlsMet true false = false := by rfl
example : budgetControlsMet true true = true := by decide
example : budgetControlsMet true false = false := by decide
```

</details>

> 第六条　鼓励、支持企业事业单位、社会团体和个人，通过多种途径，投资建设人民防空工程。

[第 6 条 · 鼓励投资的主体类别 · 查看 Lean 形式化](武汉市人民防空条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励投资的主体类别。企业事业单位、社会团体、个人均属于鼓励支持的类别。 -/
def eligibleInvestorClass (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3
theorem eligibleInvestorClassRule : eligibleInvestorClass 2 = true := by rfl
example : eligibleInvestorClass 3 = true := by decide
example : eligibleInvestorClass 4 = false := by decide
```

</details>

> 第七条　城市的地下交通干线以及其他地下工程的规划与建设，应当兼顾人民防空的需要，其口部等关键部位和重要设施应当符合人民防空防护标准；有条件的，还应当与邻近的人民防空工程相连通，逐步形成城市地下防护空间体系。

[第 7 条 · 地下工程规划责任 · 查看 Lean 形式化](武汉市人民防空条例.lean#L236)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下工程规划责任。城市地下交通干线及其他地下工程须兼顾法定防护要求，符合标准并依法落实具备条件时的衔接。 -/
def undergroundProjectProtectivePlanning (coveredUndergroundProject planningAddressesProtection importantPartsMeetApplicableStandards requiredConnectionWhereFeasible : Bool) : Bool :=
  !(coveredUndergroundProject) || (planningAddressesProtection && importantPartsMeetApplicableStandards && requiredConnectionWhereFeasible)
theorem undergroundProjectProtectivePlanningRequired (planningAddressesProtection importantPartsMeetApplicableStandards requiredConnectionWhereFeasible : Bool) :
    undergroundProjectProtectivePlanning true planningAddressesProtection importantPartsMeetApplicableStandards requiredConnectionWhereFeasible = true ↔ planningAddressesProtection = true ∧ importantPartsMeetApplicableStandards = true ∧ requiredConnectionWhereFeasible = true := by
  simp [undergroundProjectProtectivePlanning, Bool.and_eq_true, and_assoc]
example : undergroundProjectProtectivePlanning true true true true = true := by decide
example : undergroundProjectProtectivePlanning true false true true = false := by decide
```

</details>

> 第十一条　城市新建民用建筑应当按照国家和省规定同步规划、同步设计、同步建设防空地下室。
> 新建防空地下室的抗力等级和战时用途由市人民防空主管部门确定。

[第 11 条 · 新建项目主管层级 · 查看 Lean 形式化](武汉市人民防空条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建项目主管层级。原文所述等级及用途确定权归市主管部门。 -/
def cityAuthorityMakesDetermination (authorityLevel : Nat) : Bool := authorityLevel == 1
theorem cityAuthorityMakesDeterminationRule : cityAuthorityMakesDetermination 2 = false := by rfl
example : cityAuthorityMakesDetermination 1 = true := by decide
example : cityAuthorityMakesDetermination 2 = false := by decide
```

</details>

> 第十三条　除国家规定的减免项目外，任何部门和个人不得批准减免应建防空地下室建筑面积和人民防空工程易地建设费。
> 人民防空工程易地建设费的收取标准应当公布。

[第 13 条 · 费用减免审批 · 查看 Lean 形式化](武汉市人民防空条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用减免审批。不属于国家规定减免项目的，不得批准减免。 -/
def eligibleForFeeReliefApproval (nationalExemption approved : Bool) : Bool := nationalExemption && approved
theorem eligibleForFeeReliefApprovalRule : eligibleForFeeReliefApproval false true = false := by rfl
example : eligibleForFeeReliefApproval true true = true := by decide
example : eligibleForFeeReliefApproval false true = false := by decide
```

</details>

> 第十四条　人民防空工程易地建设费，纳入财政管理，专项用于人民防空工程建设。

[第 14 条 · 收费财政管理 · 查看 Lean 形式化](武汉市人民防空条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费财政管理。易地建设费纳入财政管理且应用于指定建设项目。 -/
def feeManagementCompliant (fiscallyManaged usedForDesignatedConstruction : Bool) : Bool := fiscallyManaged && usedForDesignatedConstruction
theorem feeManagementCompliantRule : feeManagementCompliant true false = false := by rfl
example : feeManagementCompliant true true = true := by decide
example : feeManagementCompliant true false = false := by decide
```

</details>

> 第二十条　人民防空工程除防空指挥所等重要工程外，在保障其防空效能的条件下，鼓励平时予以开发利用。
> 平时开发利用人民防空工程的，应当符合消防安全的有关规定，不得擅自改变人民防空工程结构，不得拆除、损坏设备设施，不得影响其防空效能。
> 人民防空工程，战时应当服从防空需要，统一调配使用。

[第 20 条 · 平时开发利用的一般合规条件 · 查看 Lean 形式化](武汉市人民防空条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时开发利用的一般合规条件。在考察的两项条件中，需符合消防安全规定且无擅自结构变更。 -/
def hasLawfulPeacetimeUseConditions (fireCompliant noUnauthorizedStructuralChange : Bool) : Bool := fireCompliant && noUnauthorizedStructuralChange
theorem hasLawfulPeacetimeUseConditionsRule : hasLawfulPeacetimeUseConditions true false = false := by rfl
example : hasLawfulPeacetimeUseConditions true true = true := by decide
example : hasLawfulPeacetimeUseConditions true false = false := by decide
```

</details>

> 第二十三条　任何单位和个人不得擅自拆除人民防空指挥工程、人员掩蔽工程和疏散干道工程以及医疗救护、物资储备等专用工程；因城市经济建设、市政建设、旧城改建或者整理储备土地确需拆除的，必须报经人民防空主管部门批准，由拆除单位负责依法补建或者补偿。

[第 23 条 · 建设确需拆除时的程序 · 查看 Lean 形式化](武汉市人民防空条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设确需拆除时的程序。建设确需拆除时，主管部门批准是拆除程序要求。 -/
def hasAdministrativeApproval (constructionRequiresRemoval approved : Bool) : Bool := constructionRequiresRemoval && approved
theorem hasAdministrativeApprovalRule : hasAdministrativeApproval true false = false := by rfl
example : hasAdministrativeApproval true true = true := by decide
example : hasAdministrativeApproval true false = false := by decide
```

</details>

> 第二十四条　人民防空指挥通信、警报网络应当逐步与军队的侦察、预警系统形成一体化网络，并与地方电信网相连通，平时应当为城市防灾救灾和应急救援服务。

[第 24 条 · 平时公共应急服务节选 · 查看 Lean 形式化](武汉市人民防空条例.lean#L249)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时公共应急服务节选。平时警报网络服务于城市防灾救灾和应急救援，仅建模公共服务义务的内容。 -/
def peacetimeWarningNetworkPublicServices (civilDisasterPrevention disasterRelief emergencyRescue : Bool) : Bool :=
  civilDisasterPrevention && disasterRelief && emergencyRescue

theorem peacetimeWarningNetworkPublicServicesIff (civilDisasterPrevention disasterRelief emergencyRescue : Bool) :
    peacetimeWarningNetworkPublicServices civilDisasterPrevention disasterRelief emergencyRescue = true ↔ civilDisasterPrevention = true ∧ disasterRelief = true ∧ emergencyRescue = true := by
  simp [peacetimeWarningNetworkPublicServices, Bool.and_eq_true, and_assoc]

example : peacetimeWarningNetworkPublicServices true true true = true := by decide
example : peacetimeWarningNetworkPublicServices false true true = false := by decide
example : peacetimeWarningNetworkPublicServices true false true = false := by decide
example : peacetimeWarningNetworkPublicServices true true false = false := by decide
```

</details>

> 第二十五条　人民防空通信和警报所需的电路、专用线路和使用频率，相关部门必须予以保障，其他部门和个人不得占用。通信警报免缴频率占用费。

[第 25 条 · 频率占用费免缴 · 查看 Lean 形式化](武汉市人民防空条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 频率占用费免缴。对通信警报仅模型化免缴。本条范围外的应缴性由输入给出。 -/
def frequencyFeePayable (otherwisePayable communicationAlarm : Bool) : Bool := otherwisePayable && !communicationAlarm
theorem frequencyFeePayableRule : frequencyFeePayable true true = false := by rfl
example : frequencyFeePayable true false = true := by decide
example : frequencyFeePayable true true = false := by decide
```

</details>

> 第二十八条　每年10月25日进行全市人民防空警报试鸣。确需改变防空警报试鸣日期的，由市人民政府另行确定。试鸣五日前应当发布公告。
> 通信、广播、电视系统和其他有关部门的通信系统，应当在每年的人民防空警报试鸣时优先传递、发放人民防空警报信号。供电、公安、新闻等有关单位应当配合人民防空部门做好警报试鸣其他相关工作。

[第 28 条 · 公开公告时限 · 查看 Lean 形式化](武汉市人民防空条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开公告时限。以距试鸣日期的日数检查至少五日的公告时限。 -/
def timelyPublicNotice (daysBefore : Nat) : Bool := 5 ≤ daysBefore
theorem timelyPublicNoticeRule : timelyPublicNotice 5 = true := by rfl
example : timelyPublicNotice 5 = true := by decide
example : timelyPublicNotice 4 = false := by decide
```

</details>

> 第二十九条　市、区、乡镇人民政府及街道办事处根据人民防空需要，按照国家规定组建群众防空组织。
> 群众防空组织战时承担人民防空任务，平时协助有关部门担负抢险救灾任务。

[第 29 条 · 法定组建主体 · 查看 Lean 形式化](武汉市人民防空条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定组建主体。市、区、乡镇人民政府和街道办事处为组建主体。 -/
def hasOrganizingRole (body : Nat) : Bool := body == 1 || body == 2 || body == 3 || body == 4
theorem hasOrganizingRoleRule : hasOrganizingRole 4 = true := by rfl
example : hasOrganizingRole 3 = true := by decide
example : hasOrganizingRole 5 = false := by decide
```

</details>

> 第三十一条　人民防空疏散由市、区人民政府统一组织。
> 人民防空疏散应当根据国家发布的命令实施，任何单位和个人不得擅自行动。

[第 31 条 · 统一组织与命令依据 · 查看 Lean 形式化](武汉市人民防空条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一组织与命令依据。由市区政府统一组织，且须以国家发布的命令为依据。 -/
def hasRequiredEvacuationAuthority (organizedByCityOrDistrict nationalOrderIssued : Bool) : Bool := organizedByCityOrDistrict && nationalOrderIssued
theorem hasRequiredEvacuationAuthorityRule : hasRequiredEvacuationAuthority true false = false := by rfl
example : hasRequiredEvacuationAuthority true true = true := by decide
example : hasRequiredEvacuationAuthority true false = false := by decide
```

</details>

> 第三十二条　市、区人民政府应当组织有关部门制定疏散、掩蔽计划，必要时可以组织演练，指导单位和个人辨别防空袭警报音响信号，熟悉疏散路线、掩蔽场所。

[第 32 条 · 拟订计划的组织机关 · 查看 Lean 形式化](武汉市人民防空条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拟订计划的组织机关。市、区人民政府负责组织有关部门制定计划。 -/
def isPlanOrganizer (level : Nat) : Bool := level == 1 || level == 2
theorem isPlanOrganizerRule : isPlanOrganizer 2 = true := by rfl
example : isPlanOrganizer 1 = true := by decide
example : isPlanOrganizer 3 = false := by decide
```

</details>

> 第三十五条　市、区人民防空主管部门应当加强对人民防空教育的指导和检查。
> 新闻、出版、广播、电视、文化等部门应当协助开展人民防空教育。

[第 35 条 · 教育协助部门 · 查看 Lean 形式化](武汉市人民防空条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育协助部门。新闻、出版、广播、电视、文化部门负有协助义务。 -/
def isEducationSupportingDepartment (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3 || kind == 4 || kind == 5
theorem isEducationSupportingDepartmentRule : isEducationSupportingDepartment 5 = true := by rfl
example : isEducationSupportingDepartment 4 = true := by decide
example : isEducationSupportingDepartment 6 = false := by decide
```

</details>

> 第三十六条　新建城市民用建筑时应当修建而不修建防空地下室的，由人民防空主管部门对当事人给予警告，责令限期修建。限期内未修建的，按照应建面积和规定的收费标准全额补缴人民防空工程易地建设费，并可以按照应当修建防空地下室建筑面积每平方米三十元的标准处以罚款，罚款数额不得超过十万元。

[第 36 条 · 罚款金额限制 · 查看 Lean 形式化](武汉市人民防空条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款金额限制。每平方米三十元，并以十万元为金额上限。 -/
def fineWithinMonetaryLimit (area proposed : Nat) : Bool := proposed == min (area * 30) 100000
theorem fineWithinMonetaryLimitRule : fineWithinMonetaryLimit 4000 100000 = true := by rfl
example : fineWithinMonetaryLimit 30 900 = true := by decide
example : fineWithinMonetaryLimit 4000 120000 = false := by decide
```

</details>

> 第三十八条　人民防空主管部门的工作人员玩忽职守、滥用职权、徇私舞弊或者有其他违法、失职行为构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。

[第 38 条 · 处分及刑事责任的区分 · 查看 Lean 形式化](武汉市人民防空条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分及刑事责任的区分。工作人员存在条文所指违法失职，且尚不构成犯罪，适用处分分支。 -/
def disciplinaryBranch (misconduct crime : Bool) : Bool := misconduct && !crime
theorem disciplinaryBranchRule : disciplinaryBranch true true = false := by rfl
example : disciplinaryBranch true false = true := by decide
example : disciplinaryBranch true true = false := by decide
```

</details>

> 第三十九条　本条例所称重要目标，是指国民经济领域辐射范围广、战略意义大、经济价值高、作用影响深且进入重要目标目录的关键设施。
> 民用建筑包括除工业生产厂房及其配套设施以外的所有非生产性建筑。

[第 39 条 · 民用建筑定义 · 查看 Lean 形式化](武汉市人民防空条例.lean#L205)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用建筑定义。属于非生产性建筑且排除工业生产厂房及配套设施。 -/
def withinCivilBuildingDefinition (nonproductive industrialRelated : Bool) : Bool := nonproductive && !industrialRelated
theorem withinCivilBuildingDefinitionRule : withinCivilBuildingDefinition true true = false := by rfl
example : withinCivilBuildingDefinition true false = true := by decide
example : withinCivilBuildingDefinition true true = false := by decide
```

</details>

> 第四十条　本条例自2004年8月1日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](武汉市人民防空条例.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按原文与档案所示起算日，用年月日整数比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasReachedCommencement (date : Nat) : Bool := 20040801 ≤ date
theorem hasReachedCommencementRule (d : Nat) : hasReachedCommencement d = decide (20040801 ≤ d) := by rfl
example : hasReachedCommencement 20040801 = true := by decide
example : hasReachedCommencement 20040731 = false := by decide
```

</details>

### [武汉市促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9)

索引公布日 2022-06-23，施行日 2022-06-23。

> 第二十一条　从事科技成果转化活动，除按照本条例的规定享受优惠外，还可以享受国家和省、市规定的其他优惠。

[第 21 条 · 科技转化适用其他优惠 · 查看 Lean 形式化](武汉市促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技转化适用其他优惠。科技成果转化可以同时适用符合条件的国家、省、市其他优惠 -/
def technologyTransferSupplementaryBenefits (technologyTransfer qualifiesForSeparateBenefit national provincial municipal : Bool) : Bool :=
  technologyTransfer && qualifiesForSeparateBenefit && (national || provincial || municipal)

theorem technologyTransferSupplementaryBenefitsBoundary :
    technologyTransferSupplementaryBenefits true true true true true = true ∧ technologyTransferSupplementaryBenefits true false true true true = false := by decide

example : technologyTransferSupplementaryBenefits true true true true true = true := by decide
example : technologyTransferSupplementaryBenefits true false true true true = false := by decide
```

</details>

### [武汉市公共场所治安管理规定](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e)

索引公布日 2022-06-23，施行日 2022-06-23。

> 第一条　为了加强本市公共场所的治安管理，维护社会秩序和公共安全，促进社会主义物质文明和精神文明建设，保障文娱、体育、贸易等活动顺利进行，根据国家法律法规规定,结合本市实际，制定本规定。

[第 1 条 · 立法目的中的活动 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的活动。文娱、体育、贸易属于条文列举的活动。 -/
def isSupportedActivity (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3
theorem isSupportedActivityRule : isSupportedActivity 2 = true := by rfl
example : isSupportedActivity 3 = true := by decide
example : isSupportedActivity 4 = false := by decide
```

</details>

> 第二条　本规定适用于本市行政区域内的下列公共场所：
> （一）影剧院（含单位对外经营的礼堂等）、俱乐部、游乐场、舞厅（场）、音乐茶座、游艺室、录像放映室（点）、溜冰场、游泳池（场）、桌（台、保龄）球室、卡拉０Ｋ厅、经营性射击场；
> （二）公园、动物园、风景名胜游览区（点）、文化宫（馆、室）、青少年宫、体育场（馆）；
> （三）车站、码头、民用航空站；
> （四）茶馆（社）、咖啡馆、酒吧（馆）、夜总会、美容美发（发廊）、浴室、按摩室；
> （五）大型商场、农副产品市场、小商品市场，及其他经批准经营的集市场所；
> （六）展览馆和举办大型订货会、展览（销）会、物资交流会的场所；
> （七）其他供群众聚集，应进行治安管理的公共场所。

[第 2 条 · 适用范围 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。以在市行政区域内且属于列明场所类别为适用条件。 -/
def coversListedVenue (inCity listedVenue : Bool) : Bool := inCity && listedVenue
theorem coversListedVenueRule : coversListedVenue true false = false := by rfl
example : coversListedVenue true true = true := by decide
example : coversListedVenue true false = false := by decide
```

</details>

> 第四条　人民群众有权协助维护公共场所的治安秩序，制止和揭发公共场所中的违法犯罪行为，并受法律保护。

[第 4 条 · 群众协助活动 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群众协助活动。协助维护秩序、制止违法犯罪、揭发违法犯罪均属列明的受保护行为。 -/
def isProtectedPublicAssistance (activity : Nat) : Bool := activity == 1 || activity == 2 || activity == 3
theorem isProtectedPublicAssistanceRule : isProtectedPublicAssistance 3 = true := by rfl
example : isProtectedPublicAssistance 2 = true := by decide
example : isProtectedPublicAssistance 4 = false := by decide
```

</details>

> 第五条　公共场所应具备必要的安全条件：
> （一）场地符合《中华人民共和国道路交通安全法》的规定，不妨碍车辆、行人通行；新建、改建、扩建的大中型公共场所，应按城市建设规划的要求，设有相应规模的停放车辆的场地；
> （二）建筑物和各项设施牢固安全，出入道口畅通；
> （三）消防设备符合防火规定；
> （四）电器设备完好，符合安全用电规定，因故停电时有应急措施；
> （五）按规定设置相应的安全技术防范设施；
> （六）人员容量定额符合安全要求；
> （七）有维护治安秩序的相应的治安保卫力量。
> 单间、包厢的设施应符合有关管理规定。

[第 5 条 · 场地的交通条件 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场地的交通条件。场地符合道路交通规定，且不妨碍车辆与行人通行。 -/
def trafficConditionMet (trafficLawCompliant unobstructed : Bool) : Bool := trafficLawCompliant && unobstructed
theorem trafficConditionMetRule : trafficConditionMet true false = false := by rfl
example : trafficConditionMet true true = true := by decide
example : trafficConditionMet true false = false := by decide
```

</details>

> 第六条　开办本规定第二条第一、四项规定的公共场所批准新建、扩建、改建的，其设计和施工应符合治安安全条件，竣工后报请区以上公安机关查验。消防设计和工程竣工验收，按消防法律、法规的规定执行。

[第 6 条 · 竣工后提请查验 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工后提请查验。第二条第一、四项所列场所经批准改建等，竣工后提请区以上公安机关查验。 -/
def inspectionRequestDue (approvedCoveredProject finished : Bool) : Bool := approvedCoveredProject && finished
theorem inspectionRequestDueRule : inspectionRequestDue true false = false := by rfl
example : inspectionRequestDue true true = true := by decide
example : inspectionRequestDue true false = false := by decide
```

</details>

> 第八条　公共场所及其工作人员，必须严格遵守下列规定：
> （一）不得设赌或为赌博提供条件；
> （二）不得为卖淫嫖宿等行为提供条件；
> （三）不得贩卖、出租、传播反动淫秽物品和贩卖毒品；
> （四）使用音响器材，不得违反国家噪声管理规定，影响周围居民的工作和休息；
> （五）风景游览区的渡假设施，接待旅游人员住宿的，应按旅店业管理规定进行住宿登记；
> （六）不得允许进行恐怖、残忍、淫秽表演；
> （七）不得允许从事封建迷信活动，扰乱社会秩序。

[第 8 条 · 风景游览区住宿登记 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景游览区住宿登记。风景游览区的度假设施接待游客住宿时触发住宿登记要求。 -/
def lodgingRegistrationDue (scenicAreaResort lodgesTourists : Bool) : Bool := scenicAreaResort && lodgesTourists
theorem lodgingRegistrationDueRule : lodgingRegistrationDue true false = false := by rfl
example : lodgingRegistrationDue true true = true := by decide
example : lodgingRegistrationDue true false = false := by decide
```

</details>

> 第九条　进入公共场所活动的人员，必须遵守国家法律、法规和公共场所的管理规则，维护公共规则，维护公共秩序。严禁非法携带枪支、弹药、管制刀具或携带易燃、易爆、剧毒等危险、违禁物品；严禁寻衅滋事、侮辱妇女、打架斗殴、哄抢财物；严禁赌博、传播淫秽物品，卖淫嫖宿和从事其他违法犯罪活动。

[第 9 条 · 进入场所活动的一般义务 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进入场所活动的一般义务。遵守国家法律法规并遵守场所管理规则。 -/
def visitorRuleCompliance (nationalLawCompliant venueRulesCompliant : Bool) : Bool := nationalLawCompliant && venueRulesCompliant
theorem visitorRuleComplianceRule : visitorRuleCompliance true false = false := by rfl
example : visitorRuleCompliance true true = true := by decide
example : visitorRuleCompliance true false = false := by decide
```

</details>

> 第十条　公共场所的主要负责人，举办大型活动或危险性较大活动的主办人，是该公共场所、大型活动或危险性较大活动的治安责任人，应负责做好下列治安工作：
> （一）宣传贯彻国家有关治安管理的法律、法规和规章，组织完成各项治安安全工作，维护公共场所的治安秩序；
> （二）建立治安保卫组织，配备专（兼）职治安保卫人员；组织对治安保卫人员的业务培训和管理教育，督促治安保卫人员尽职尽责完成任务；
> （三）制定治安安全制度和岗位责任制，组织落实治安防范措施和奖惩措施，检查治安安全隐患并进行整改；
> （四）向公安机关报告治安情况，协助公安机关查处刑事和治安案件、处理治安灾害事故。

[第 10 条 · 活动主办者责任 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动主办者责任。大型活动或危险性较大活动的主办人成为责任人。 -/
def requiresOrganizerResponsibility (largeEvent highRiskEvent : Bool) : Bool := largeEvent || highRiskEvent
theorem requiresOrganizerResponsibilityRule : requiresOrganizerResponsibility false true = true := by rfl
example : requiresOrganizerResponsibility true false = true := by decide
example : requiresOrganizerResponsibility false false = false := by decide
```

</details>

> 第十一条　农副产品市场、小商品市场及其他集市场所的治安工作由主办单位负责，在公安机关指导下，维护市场治安秩序。

[第 11 条 · 主办单位责任适用场所 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主办单位责任适用场所。农副产品市场、小商品市场及其他集市场所由主办单位负责。 -/
def isOrganizingUnitMarket (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3
theorem isOrganizingUnitMarketRule : isOrganizingUnitMarket 3 = true := by rfl
example : isOrganizingUnitMarket 2 = true := by decide
example : isOrganizingUnitMarket 4 = false := by decide
```

</details>

> 第十二条　公共场所的治安责任人应切实履行治安保卫职责，依靠群众落实治安防范措施，防止治安灾害事故，维护治安秩序。发现打架斗殴、流氓滋事、盗窃、赌博、侮辱妇女等违法犯罪行为，应及时制止，并报告公安机关，或者将违法犯罪嫌疑人送交公安机关处理。
> 治安保卫人员必须经过培训，具有必要的业务知识和良好的作风，执行公务中，应严守纪律，依法办事。

[第 12 条 · 工作人员培训与知识 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员培训与知识。应经过培训并具有必要的业务知识。 -/
def personnelQualificationMet (trained hasProfessionalKnowledge : Bool) : Bool := trained && hasProfessionalKnowledge
theorem personnelQualificationMetRule : personnelQualificationMet true false = false := by rfl
example : personnelQualificationMet true true = true := by decide
example : personnelQualificationMet true false = false := by decide
```

</details>

> 第十三条　公安机关对公共场所应负责做好下列治安管理工作：
> （一）督促治安责任人落实治安保卫组织、人员，指导、帮助建立健全治安安全制度，落实治安防范措施；
> （二）宣传治安管理法律、法规和规章，组织或指导治安保卫人员的业务培训，支持和监督治安责任人和治安保卫人员依法履行职责；
> （三）检查治安安全情况，发现隐患和其他治安问题，及时提出整改建议，并督促整改；
> （四）维护由其承担治安保卫任务的大型订货会、展览（销）会、物资交流会和大型文娱、体育活动场所的治安秩序，保证安全；
> （五）查处刑事、治安案件，处理治安灾害事故，对公共场所及其周围突出的治安问题进行专项治理；
> （六）对突发的治安事件、治安灾害事故采取紧急处置措施。

[第 13 条 · 提出整改建议的情形 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提出整改建议的情形。在履行检查职责时发现隐患或其他问题，应及时提出整改建议。 -/
def requiresRectificationAdvice (inspection problemFound : Bool) : Bool := inspection && problemFound
theorem requiresRectificationAdviceRule : requiresRectificationAdvice true false = false := by rfl
example : requiresRectificationAdvice true true = true := by decide
example : requiresRectificationAdvice true false = false := by decide
```

</details>

> 第十四条　人民警察在管理活动中，应遵守法纪，廉洁奉公，严格执法，热情服务。
> 严禁人民警察参与公共场所营利性的经营活动，或为非法活动充当保护人。

[第 14 条 · 警察不得参与的经营 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警察不得参与的经营。模型化人民警察参与公共场所营利性经营活动的禁止要求。 -/
def prohibitedCommercialParticipation (police participates : Bool) : Bool := police && participates
theorem prohibitedCommercialParticipationRule : prohibitedCommercialParticipation true false = false := by rfl
example : prohibitedCommercialParticipation true true = true := by decide
example : prohibitedCommercialParticipation false true = false := by decide
```

</details>

> 第十五条　认真执行本规定，符合下列条件之一的单位和个人，分别由所在单位、上级主管部门、公安机关或人民政府给予表彰、奖励：
> （一）严格执行治安责任制，落实治安防范措施、治安工作成绩显著的；
> （二）及时发现、制止违法犯罪行为，预防重大治安案件、刑事案件、治安灾害事故的发生，保卫国家、集体财产和人民生命财产安全有功的；
> （三）检举揭发违法犯罪行为，勇于同犯罪分子作斗争，或协助公安机关查破案件，抓获犯罪分子有功的。

[第 15 条 · 表彰、奖励的条件结构 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰、奖励的条件结构。认真执行规定且符合三类条件至少一类。 -/
def supportsRecognition (compliant effective preventive assists : Bool) : Bool := compliant && (effective || preventive || assists)
theorem supportsRecognitionRule : supportsRecognition true false false true = true := by rfl
example : supportsRecognition true false true false = true := by decide
example : supportsRecognition true false false false = false := by decide
```

</details>

> 第十七条　公共场所违反安全规定或不采取相应的安全措施，经公安机关通知后不加改正的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定，对治安责任人给予处罚；对重大安全隐患不予改正的，由公安机关会同有关主管部门责令部分或全部停业改正。

[第 17 条 · 通知后不改正的处罚程序 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通知后不改正的处罚程序。违反安全规定或未采取相应措施，且经通知后未改正，进入处罚程序。 -/
def penaltyProcedureTriggered (violation noticed corrected : Bool) : Bool := violation && noticed && !corrected
theorem penaltyProcedureTriggeredRule : penaltyProcedureTriggered true true true = false := by rfl
example : penaltyProcedureTriggered true true false = true := by decide
example : penaltyProcedureTriggered true false false = false := by decide
```

</details>

> 第二十二条　本规定的具体应用问题由市公安局负责解释。

[第 22 条 · 解释具体应用问题的机关 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解释具体应用问题的机关。市公安局负责解释具体应用问题。 -/
def isApplicationInterpreter (body : Nat) : Bool := body == 1
theorem isApplicationInterpreterRule : isApplicationInterpreter 2 = false := by rfl
example : isApplicationInterpreter 1 = true := by decide
example : isApplicationInterpreter 2 = false := by decide
```

</details>

> 第二十三条　本规定自公布之日起施行。本市过去发布的有关规定与本规定不符的，按本规定执行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](武汉市公共场所治安管理规定.lean#L198)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按原文与档案所示起算日，用年月日整数比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasReachedCommencement (date : Nat) : Bool := 20220623 ≤ date
theorem hasReachedCommencementRule (d : Nat) : hasReachedCommencement d = decide (20220623 ≤ d) := by rfl
example : hasReachedCommencement 20220623 = true := by decide
example : hasReachedCommencement 20220622 = false := by decide
```

</details>

### [武汉市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d)

索引公布日 2025-10-31，施行日 2026-01-01。

> 第五条　机关办公区、医院、学校（含托育服务组织、幼儿园）教学区、学生宿舍区和单位集体宿舍区等区域，禁止养犬。

[第 5 条 · 明列的禁止养犬区域 · 查看 Lean 形式化](武汉市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明列的禁止养犬区域。机关办公区、医院、学校教学区、学生宿舍区或单位集体宿舍区任一成立即触发禁养。 -/
def dogKeepingProhibitedInListedArea
    (governmentOffice hospital schoolTeaching studentDormitory employerDormitory : Bool) : Bool :=
  governmentOffice || hospital || schoolTeaching || studentDormitory || employerDormitory

theorem schoolTeachingAreaProhibitsDogKeeping (office hospital studentDorm employerDorm : Bool) :
    dogKeepingProhibitedInListedArea office hospital true studentDorm employerDorm = true := by
  cases office <;> cases hospital <;> rfl

example : dogKeepingProhibitedInListedArea false false false false true = true := by decide
example : dogKeepingProhibitedInListedArea false false false false false = false := by decide
```

</details>

> 第三十三条　犬只收容、留检场所应当建立健全卫生防疫制度、安全管理制度、犬只领养制度和犬只收容、留检档案，并配备相应设备，做好场所环境消毒和病死犬只无害化处理。

[第 33 条 · 犬只收容留检行政卫生职责 · 查看 Lean 形式化](武汉市养犬管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只收容留检行政卫生职责。场所建卫生防疫、安全、领养和收容留检档案制度，配备相应设备，落实环境及病死犬只处理职责。 -/
def animalShelterGovernance (sanitaryPreventionSystem safetyManagementSystem adoptionSystem shelterAndObservationRecords suitableEquipment lawfulEnvironmentalDisinfection lawfulHarmlessDisposal : Bool) : Bool :=
  sanitaryPreventionSystem && safetyManagementSystem && adoptionSystem && shelterAndObservationRecords && suitableEquipment && lawfulEnvironmentalDisinfection && lawfulHarmlessDisposal

theorem animalShelterGovernanceIff (sanitaryPreventionSystem safetyManagementSystem adoptionSystem shelterAndObservationRecords suitableEquipment lawfulEnvironmentalDisinfection lawfulHarmlessDisposal : Bool) :
    animalShelterGovernance sanitaryPreventionSystem safetyManagementSystem adoptionSystem shelterAndObservationRecords suitableEquipment lawfulEnvironmentalDisinfection lawfulHarmlessDisposal = true ↔ sanitaryPreventionSystem = true ∧ safetyManagementSystem = true ∧ adoptionSystem = true ∧ shelterAndObservationRecords = true ∧ suitableEquipment = true ∧ lawfulEnvironmentalDisinfection = true ∧ lawfulHarmlessDisposal = true := by
  simp [animalShelterGovernance, Bool.and_eq_true, and_assoc]

example : animalShelterGovernance true true true true true true true = true := by decide
example : animalShelterGovernance false true true true true true true = false := by decide
example : animalShelterGovernance true false true true true true true = false := by decide
example : animalShelterGovernance true true false true true true true = false := by decide
example : animalShelterGovernance true true true false true true true = false := by decide
example : animalShelterGovernance true true true true false true true = false := by decide
example : animalShelterGovernance true true true true true false true = false := by decide
example : animalShelterGovernance true true true true true true false = false := by decide
```

</details>

> 第四十一条　违反本条例第七条第一款规定，超过规定数量养犬的，由公安机关责令限期改正；逾期不改正的，每超养一只处五百元罚款，并没收超养犬只。

[第 41 条 · 超量养犬的逾期不改正后果 · 查看 Lean 形式化](武汉市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超量养犬的逾期不改正后果。以超过法定数量的只数为输入，逾期不改正时每超养一只罚五百元并没收该只。 -/
def overdueExcessDogPenalty (excessDogs : Nat) (failedToCorrectByDeadline : Bool) :
    Nat × Nat :=
  if failedToCorrectByDeadline then (500 * excessDogs, excessDogs) else (0, 0)

theorem twoExcessDogsAfterDeadlinePenalty :
    overdueExcessDogPenalty 2 true = (1000, 2) := by decide

example : overdueExcessDogPenalty 3 true = (1500, 3) := by decide
example : overdueExcessDogPenalty 3 false = (0, 0) := by decide
```

</details>

> 第四十八条　养犬人因违法养犬行为在两年内累计受到行政处罚三次以上的，由公安机关没收犬只，三年内不得养犬。

[第 48 条 · 两年内违法养犬行政处罚的累计后果 · 查看 Lean 形式化](武汉市养犬管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两年内违法养犬行政处罚的累计后果。输入两年内因违法养犬受到的行政处罚次数，满三次即触发没收和三年禁养。 -/
def repeatDogKeepingPenalty (penaltiesWithinTwoYears : Nat) : Bool × Nat :=
  if 3 ≤ penaltiesWithinTwoYears then (true, 3) else (false, 0)

theorem additionalPenaltyPreservesRepeatConsequences (count : Nat) (h : 3 ≤ count) :
    repeatDogKeepingPenalty (count + 1) = (true, 3) := by
  unfold repeatDogKeepingPenalty
  rw [if_pos (Nat.le_trans h (Nat.le_succ count))]

example : repeatDogKeepingPenalty 3 = (true, 3) := by decide
example : repeatDogKeepingPenalty 2 = (false, 0) := by decide
```

</details>

> 第四十九条　养犬人、动物诊疗机构和其他从事犬只经营活动的单位和个人违反本条例规定受到行政处罚的，有关部门应当按照国家、省有关规定将其纳入社会信用系统，依法实施信用监管。

[第 49 条 · 受行政处罚后的社会信用监管 · 查看 Lean 形式化](武汉市养犬管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受行政处罚后的社会信用监管。养犬人、动物诊疗机构及其他犬只经营主体因违反本条例受到行政处罚时，纳入社会信用系统并依法实施信用监管。 -/
def dogKeepingCreditSupervision
    (keeper animalClinic otherDogBusiness penalizedUnderOrdinance : Bool) : Bool :=
  (keeper || animalClinic || otherDogBusiness) && penalizedUnderOrdinance

theorem noOrdinancePenaltyMeansNoCreditTrigger (keeper clinic business : Bool) :
    dogKeepingCreditSupervision keeper clinic business false = false := by
  simp [dogKeepingCreditSupervision]

example : dogKeepingCreditSupervision false false true true = true := by decide
example : dogKeepingCreditSupervision false false false true = false := by decide
```

</details>

### [武汉市养老服务条例](https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b)

索引公布日 2025-06-25，施行日 2025-08-01。

> 第八条　本市加强与周边城市养老服务交流合作，推进区域养老服务一体化发展。

[第 8 条 · 全文 · 查看 Lean 形式化](武汉市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市与周边城市交流合作，推进养老服务一体化。 -/
def elderCareRegionalCooperation8 (municipalProgram nearbyCity serviceExchange serviceCooperation promotesIntegration : Bool) : Bool := municipalProgram && nearbyCity && (serviceExchange || serviceCooperation) && promotesIntegration
theorem elderCareRegionalCooperation8Positive : elderCareRegionalCooperation8 true true false true true = true := rfl
example : elderCareRegionalCooperation8 true true false true true = true := rfl
example : elderCareRegionalCooperation8 true false true true true = false := rfl
```

</details>

> 第六十条　本市建立养老服务供应链平台，推进新一代信息技术以及移动终端、可穿戴设备等智能设备在居家、社区、机构等养老场景集成应用，制定智慧健康养老产品以及服务推广目录，扶持安全防护、照料护理、健康促进、情感关爱等领域的智能产品、服务及支持平台，推动社区嵌入式、中心辐射式、统分结合式智慧养老服务融合发展。

[第 60 条 · 行政支持措施 · 查看 Lean 形式化](武汉市养老服务条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政支持措施。本市设立养老供应链平台、发布推广目录并扶持相关智能产品、服务与平台。 -/
def elderCareSupport60 (municipality supplyPlatform catalog supportsProducts supportsServices supportsPlatforms : Bool) : Bool := municipality && supplyPlatform && catalog && supportsProducts && supportsServices && supportsPlatforms
theorem elderCareSupport60Positive : elderCareSupport60 true true true true true true = true := rfl
example : elderCareSupport60 true true true true true true = true := rfl
example : elderCareSupport60 true true false true true true = false := rfl
```

</details>

### [武汉市区人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106)

索引公布日 2019-03-19，施行日 2019-04-15。

> 第二条　人大街道工委是区人民代表大会常务委员会（以下简称区人大常委会）在街道的工作机构，在区人大常委会和街道党工委领导下开展工作，向区人大常委会和街道党工委报告工作。

[第 2 条 · 报告工作对象 · 查看 Lean 形式化](武汉市区人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告工作对象。街道工委向区人大常委会和街道党工委报告工作。 -/
def streetCommitteeReporting (reportedToDistrict reportedToStreetParty : Bool) : Bool :=
  reportedToDistrict && reportedToStreetParty
theorem streetCommitteeReporting_criterion (reportedToDistrict reportedToStreetParty : Bool) :
    streetCommitteeReporting reportedToDistrict reportedToStreetParty = (reportedToDistrict && reportedToStreetParty) := rfl
example : streetCommitteeReporting true true = true := by decide
example : streetCommitteeReporting true false = false := by decide
```

</details>

> 第十一条　人大街道工委的工作受本辖区人大代表和人民群众的监督。

[第 11 条 · 监督主体 · 查看 Lean 形式化](武汉市区人民代表大会常务委员会街道工作委员会工作条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督主体。街道工委工作受辖区人大代表和人民群众监督。 -/
def streetCommitteeSupervision (localDeputySupervision publicSupervision : Bool) : Bool :=
  localDeputySupervision && publicSupervision
theorem streetCommitteeSupervision_criterion (localDeputySupervision publicSupervision : Bool) :
    streetCommitteeSupervision localDeputySupervision publicSupervision = (localDeputySupervision && publicSupervision) := rfl
example : streetCommitteeSupervision true true = true := by decide
example : streetCommitteeSupervision true false = false := by decide
```

</details>

### [武汉市历史文化风貌街区和优秀历史建筑保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75)

索引公布日 2012-12-09。

> 第四十六条　鼓励具有重要历史意义的优秀历史建筑所有权人、使用人开办展馆展室，对社会开放。

[第 46 条 · 历史建筑公共展馆展室开放倡导 · 查看 Lean 形式化](武汉市历史文化风貌街区和优秀历史建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑公共展馆展室开放倡导。鼓励有重要历史意义的优秀历史建筑所有权人或使用人开设展馆展室向公众开放 -/
def historicalBuildingPublicExhibitionEncouraged (importantHistoricalBuilding owner user publicExhibitionSpace : Bool) : Bool :=
  importantHistoricalBuilding && (owner || user) && publicExhibitionSpace

theorem historicalBuildingPublicExhibitionEncouragedBoundary :
    historicalBuildingPublicExhibitionEncouraged true true true true = true ∧ historicalBuildingPublicExhibitionEncouraged true true true false = false := by decide

example : historicalBuildingPublicExhibitionEncouraged true true true true = true := by decide
example : historicalBuildingPublicExhibitionEncouraged true true true false = false := by decide
```

</details>

### [武汉市地质灾害防治和地质环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第五条　市、区自然资源主管部门（包括市自然资源主管部门的派出机构，下同）负责地质灾害防治的组织、协调、指导和监督工作，负责地质环境保护的监督管理工作。
> 发展改革、财政、建设、水行政、交通运输、生态环境、文化、旅游、农业农村、应急管理、气象、大数据、教育、卫生健康、民政等部门，按照各自职责做好地质灾害防治和地质环境保护的相关工作。

[第 5 条 · 自然资源主管部门的地质环境监督管理职责 · 查看 Lean 形式化](武汉市地质灾害防治和地质环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然资源主管部门的地质环境监督管理职责。市、区自然资源主管部门及市主管部门派出机构属于地质环境监督管理的责任主体。 -/
inductive GeologicalAuthority where
  | municipal | district | municipalBranch | other
def hasEnvironmentOversight : GeologicalAuthority → Bool
  | .municipal | .district | .municipalBranch => true
  | .other => false
theorem municipal_branch_has_environment_oversight :
    hasEnvironmentOversight .municipalBranch = true := rfl
example : hasEnvironmentOversight .district = true := rfl
example : hasEnvironmentOversight .other = false := rfl
```

</details>

### [武汉市宗教事务条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c)

索引公布日 2010-12-26。

> 第三十一条　宗教团体、宗教活动场所可以依法兴办社会公益事业，所获收益以及其他合法收入应当纳入财务、会计管理，用于与其宗旨相符的活动以及社会公益事业。

[第 31 条 · 宗教公益事业收入管理用途 · 查看 Lean 形式化](武汉市宗教事务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宗教公益事业收入管理用途。宗教团体和场所可依法兴办公益事业，合法收入纳入财会并用于宗旨活动或公益事业 -/
def religiousCharityRevenueRestrictions (religiousGroup religiousVenue lawfulRevenue includedInFinancialAccounting missionConsistentActivity charitableWork : Bool) : Bool :=
  (religiousGroup || religiousVenue) && lawfulRevenue && includedInFinancialAccounting && (missionConsistentActivity || charitableWork)

theorem religiousCharityRevenueRestrictionsBoundary :
    religiousCharityRevenueRestrictions true true true true true true = true ∧ religiousCharityRevenueRestrictions true true true false true true = false := by decide

example : religiousCharityRevenueRestrictions true true true true true true = true := by decide
example : religiousCharityRevenueRestrictions true true true false true true = false := by decide
```

</details>

### [武汉市实施《中华人民共和国中小企业促进法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84)

索引公布日 2005-01-31。

> 第五条　凡是国家法律、法规没有明令禁止的经营领域，中小企业都可以进入并依法经营，任何单位和个人不得加以限制，但污染环境、浪费资源和不符合安全生产条件的除外。

[第 5 条 · 中小企业经营领域准入 · 查看 Lean 形式化](武汉市实施《中华人民共和国中小企业促进法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小企业经营领域准入。以国家法律法规无明令禁止，且无环境污染、资源浪费或不符合安全生产条件为本条准入的条件。 -/
def qualifiesForMarketAccess (expresslyProhibited pollutes wastesResources meetsSafetyConditions : Bool) : Bool :=
  !expresslyProhibited && !pollutes && !wastesResources && meetsSafetyConditions
theorem pollution_blocks_article_five_access :
    qualifiesForMarketAccess false true false true = false := rfl
example : qualifiesForMarketAccess false false false true = true := rfl
example : qualifiesForMarketAccess false false false false = false := rfl
```

</details>

> 第十二条　对中小企业技术创新项目以及为大企业产品配套的技术改造项目，市、区人民政府及其有关部门在贷款、贷款贴息等方面予以扶持。

[第 12 条 · 中小企业项目的贷款及贷款贴息扶持范围 · 查看 Lean 形式化](武汉市实施《中华人民共和国中小企业促进法》办法.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小企业项目的贷款及贷款贴息扶持范围。技术创新项目及为大企业产品配套的技术改造项目属于市、区政府及有关部门的扶持项目范围。 -/
inductive EnterpriseProject where
  | innovation | technicalUpgrade (supportsLargeEnterpriseProduct : Bool) | other
def withinFinancingSupportScope : EnterpriseProject → Bool
  | .innovation => true
  | .technicalUpgrade supportsLargeEnterpriseProduct => supportsLargeEnterpriseProduct
  | .other => false
theorem qualifying_product_support_project :
    withinFinancingSupportScope (.technicalUpgrade true) = true := rfl
example : withinFinancingSupportScope .innovation = true := rfl
example : withinFinancingSupportScope (.technicalUpgrade false) = false := rfl
```

</details>

### [武汉市实施《中华人民共和国道路交通安全法》办法](https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379)

索引公布日 2022-06-23，施行日 2022-06-23。

> 第三十八条　道路同方向划有二条以上机动车道且没有限速标志、标线的，城市道路最高时速为七十公里，城市快速路和公路最高时速为八十公里。单位、居住区内的道路，没有限速标志、标线的，最高时速为三十公里。

[第 38 条 · 无标志标线时的分类最高时速 · 查看 Lean 形式化](武汉市实施《中华人民共和国道路交通安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无标志标线时的分类最高时速。同向两车道以上的城市道路时速不超过七十、快速路和公路八十；无标志标线的单位和居住区道路三十 -/
inductive RoadCategory where
  | urban | urbanExpresswayOrHighway | institutionOrResidential

def defaultRoadSpeedCheck (category : RoadCategory) (marked : Bool)
    (lanes speed : Nat) : Option Bool :=
  if marked then none else
    match category with
    | .institutionOrResidential => some (decide (speed ≤ 30))
    | .urban => if 2 ≤ lanes then some (decide (speed ≤ 70)) else none
    | .urbanExpresswayOrHighway => if 2 ≤ lanes then some (decide (speed ≤ 80)) else none

theorem defaultRoadSpeedBoundaries :
    defaultRoadSpeedCheck .urban false 2 70 = some true ∧
    defaultRoadSpeedCheck .urban false 2 71 = some false ∧
    defaultRoadSpeedCheck .urbanExpresswayOrHighway false 2 80 = some true ∧
    defaultRoadSpeedCheck .institutionOrResidential false 1 31 = some false := by decide

example : defaultRoadSpeedCheck .institutionOrResidential false 1 30 = some true := by decide
example : defaultRoadSpeedCheck .urban true 2 71 = none := by decide
```

</details>

> 第五十二条　发生交通事故的机动车驾驶人不按照公安交管部门的要求接受酒精、国家管制的精神药品、麻醉药品检测，或者阻碍、影响检测的，公安交管部门可以认定该驾驶人承担事故全部责任，但有证据证明对方当事人也有过错的，可以减轻责任。

[第 52 条 · 妨碍检测的责任认定 · 查看 Lean 形式化](武汉市实施《中华人民共和国道路交通安全法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妨碍检测的责任认定。事故驾驶人不按要求检测或阻碍影响检测，交管可以认定全责，对方过错有证据时可减轻 -/
def trafficTestingLiabilityPossible (driverInAccident refusedOrObstructed : Bool) : Bool :=
  driverInAccident && refusedOrObstructed

def trafficTestingLiabilityReduction (driverInAccident refusedOrObstructed otherFaultProved : Bool) : Bool :=
  trafficTestingLiabilityPossible driverInAccident refusedOrObstructed && otherFaultProved

theorem trafficLiabilityReductionEvidence :
    trafficTestingLiabilityReduction true true true = true ∧
    trafficTestingLiabilityReduction true true false = false := by decide

example : trafficTestingLiabilityPossible true true = true := by decide
example : trafficTestingLiabilityPossible false true = false := by decide
```

</details>

### [武汉市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090)

索引公布日 2025-06-23，施行日 2025-06-23。

> 第二十二条　网约车行驶里程达到六十万千米或者使用年限达到八年时，退出营运。

[第 22 条 · 网约车退出营运阈值 · 查看 Lean 形式化](武汉市客运出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网约车退出营运阈值。达到六十万千米或八年时退出营运 -/
def rideHailOperationMustEnd (rideHailingVehicle : Bool) (kilometers years : Nat) : Bool :=
  rideHailingVehicle && decide (600000 ≤ kilometers ∨ 8 ≤ years)

theorem rideHailExitBoundaries :
    rideHailOperationMustEnd true 600000 7 = true ∧
    rideHailOperationMustEnd true 599999 8 = true ∧
    rideHailOperationMustEnd true 599999 7 = false := by decide

example : rideHailOperationMustEnd true 0 8 = true := by decide
example : rideHailOperationMustEnd false 600000 8 = false := by decide
```

</details>

### [武汉市少数民族权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1)

索引公布日 1999-12-04。

> 第九条　市、区人民代表大会中应有少数公民代表。市人民代表大会常务委员会组成人员候选人中，应有少数民族公民。

[第 9 条 · 市人大常委会组成人员候选人构成 · 查看 Lean 形式化](武汉市少数民族权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会组成人员候选人构成。市人大常委会组成人员候选人中应有少数民族公民 -/
def minorityRepresentationInMunicipalCommitteeCandidacy (municipalStandingCommitteeCandidates includesMinorityCitizen : Bool) : Bool :=
  municipalStandingCommitteeCandidates && includesMinorityCitizen

theorem minorityRepresentationInMunicipalCommitteeCandidacyBoundary :
    minorityRepresentationInMunicipalCommitteeCandidacy true true = true ∧ minorityRepresentationInMunicipalCommitteeCandidacy true false = false := by decide

example : minorityRepresentationInMunicipalCommitteeCandidacy true true = true := by decide
example : minorityRepresentationInMunicipalCommitteeCandidacy true false = false := by decide
```

</details>

### [武汉市工会审计条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699)

索引公布日 2011-12-27。

> 第十六条　工会经审会对本级工会年度经费收支预算进行审查，对预算执行情况（决算）、资产管理和财务管理状况等进行审计监督。

[第 16 条 · 同级工会预算审查和审计 · 查看 Lean 形式化](武汉市工会审计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级工会预算审查和审计。经审会审查同级工会年度收支预算并监督预算执行、资产及财务管理 -/
def unionOwnBudgetReview (unionAuditCommittee sameLevelUnion annualBudget budgetExecutionOrAccounts assetManagement financialManagement : Bool) : Bool :=
  unionAuditCommittee && sameLevelUnion && (annualBudget || budgetExecutionOrAccounts || assetManagement || financialManagement)

theorem unionOwnBudgetReviewBoundary :
    unionOwnBudgetReview true true true true true true = true ∧ unionOwnBudgetReview true false true true true true = false := by decide

example : unionOwnBudgetReview true true true true true true = true := by decide
example : unionOwnBudgetReview true false true true true true = false := by decide
```

</details>

> 第十七条　工会经审会对本级工会所属单位的年度财务收支、资产管理和经营活动进行审计监督。

[第 17 条 · 所属单位常规审计监督 · 查看 Lean 形式化](武汉市工会审计条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所属单位常规审计监督。本级工会所属单位年度财务收支、资产管理、经营活动由经审会监督 -/
def unionSubsidiaryAudit (unionAuditCommittee ownUnionSubsidiary annualFinancialFlows assetManagement businessActivities : Bool) : Bool :=
  unionAuditCommittee && ownUnionSubsidiary && (annualFinancialFlows || assetManagement || businessActivities)

theorem unionSubsidiaryAuditBoundary :
    unionSubsidiaryAudit true true true true true = true ∧ unionSubsidiaryAudit true false true true true = false := by decide

example : unionSubsidiaryAudit true true true true true = true := by decide
example : unionSubsidiaryAudit true false true true true = false := by decide
```

</details>

> 第十八条　工会经审会对本级工会及所属单位的基本建设工程（含新建、改建、扩建）和维修改造工程项目进行审计监督。

[第 18 条 · 工程项目审计监督 · 查看 Lean 形式化](武汉市工会审计条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程项目审计监督。本级工会及所属单位的基本建设工程或维修改造项目接受经审会监督 -/
def unionConstructionAudit (unionAuditCommittee sameLevelUnion ownedUnit capitalConstruction repairRenovation : Bool) : Bool :=
  unionAuditCommittee && (sameLevelUnion || ownedUnit) && (capitalConstruction || repairRenovation)

theorem unionConstructionAuditBoundary :
    unionConstructionAudit true true true true true = true ∧ unionConstructionAudit false true true true true = false := by decide

example : unionConstructionAudit true true true true true = true := by decide
example : unionConstructionAudit false true true true true = false := by decide
```

</details>

> 第十九条　工会经审会对下一级工会的财务收支、资产管理和经营活动进行审计监督；必要时，对与下一级工会有投资、拨款补助关系的工会所属单位的财务收支、资产管理情况进行审计监督。
> 工会经审会对下一级工会一般每三年审计一次。市总工会经审会对区级工会一般每二年审计一次。

[第 19 条 · 下一级工会及区级通常审计周期 · 查看 Lean 形式化](武汉市工会审计条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 下一级工会及区级通常审计周期。下一级一般每三年审计一次，市总工会对区级一般每二年一次 -/
def lowerUnionAuditCycle (auditsNextLevelUnion municipalAuditorOfDistrict twoYears threeYears : Bool) : Bool :=
  auditsNextLevelUnion && ((municipalAuditorOfDistrict && twoYears) || (!municipalAuditorOfDistrict && threeYears))

theorem lowerUnionAuditCycleBoundary :
    lowerUnionAuditCycle true true true true = true ∧ lowerUnionAuditCycle true true false true = false := by decide

example : lowerUnionAuditCycle true true true true = true := by decide
example : lowerUnionAuditCycle true true false true = false := by decide
```

</details>

> 第二十三条　工会经审会对工会组织及其所属单位合并、分立、撤销、解散时的财务及资产清算进行审计监督。

[第 23 条 · 组织变动时财务及资产清算审计 · 查看 Lean 形式化](武汉市工会审计条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织变动时财务及资产清算审计。工会或所属单位合并分立撤销解散时，财务资产清算由经审会监督 -/
def unionLiquidationAudit (union affiliatedUnit merger division cancellation dissolution financialOrAssetLiquidation : Bool) : Bool :=
  (union || affiliatedUnit) && (merger || division || cancellation || dissolution) && financialOrAssetLiquidation

theorem unionLiquidationAuditBoundary :
    unionLiquidationAudit true true true true true true true = true ∧ unionLiquidationAudit true true true true true true false = false := by decide

example : unionLiquidationAudit true true true true true true true = true := by decide
example : unionLiquidationAudit true true true true true true false = false := by decide
```

</details>

### [武汉市建筑节能与新型墙体材料应用管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三十三条　建设单位不得要求设计单位和施工单位在设计、施工中使用实心粘土砖或者其他禁止使用的墙体材料。
> 设计单位不得设计采用实心粘土砖或者其他禁止使用的墙体材料。
> 施工单位不得违反设计图纸的要求使用实心粘土砖或者其他禁止使用的墙体材料。
> 监理单位不得同意建筑工程违反设计图纸的要求使用实心粘土砖或者其他禁止使用的墙体材料。

[第 33 条 · 建设设计施工监理的禁用职责 · 查看 Lean 形式化](武汉市建筑节能与新型墙体材料应用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设设计施工监理的禁用职责。建设不得要求使用，设计不得采用，施工或监理不得违反图纸使用或同意使用禁止材料 -/
def prohibitedWallMaterialsRoles (bannedWallMaterial developerRequires designerSpecifies departsFromDrawings builderUses supervisorApproves : Bool) : Bool :=
  bannedWallMaterial && (developerRequires || designerSpecifies || (departsFromDrawings && (builderUses || supervisorApproves)))

theorem prohibitedWallMaterialsRolesBoundary :
    prohibitedWallMaterialsRoles true true true true true true = true ∧ prohibitedWallMaterialsRoles false true true true true true = false := by decide

example : prohibitedWallMaterialsRoles true true true true true true = true := by decide
example : prohibitedWallMaterialsRoles false true true true true true = false := by decide
```

</details>

### [武汉市技术市场条例](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6)

索引公布日 2022-06-23，施行日 2022-06-23。

> 第三条　技术交易当事人的合法权益受法律保护。

[第 3 条 · 技术交易当事人的权益保护范围 · 查看 Lean 形式化](武汉市技术市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术交易当事人的权益保护范围。法律保护技术交易当事人的合法权益 -/
def protection3 (technicalTransactionParty lawfulInterest : Bool) : Bool :=
  technicalTransactionParty && lawfulInterest
theorem unlawfulClaimOutsideProtection : protection3 true false = false := rfl
example : protection3 true true = true := rfl
example : protection3 false true = false := rfl
```

</details>

### [武汉市控制吸烟条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1)

索引公布日 2019-11-23，施行日 2020-01-01。

> 第二十八条　“12345”市长热线统一受理有关控制吸烟的咨询和投诉举报。

[第 28 条 · 统一受理控烟咨询及举报投诉 · 查看 Lean 形式化](武汉市控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一受理控烟咨询及举报投诉。市长热线12345统一受理控烟咨询投诉举报 -/
def smokingControlHotlineJurisdiction (municipal12345Hotline smokingControl consultation complaint report : Bool) : Bool :=
  municipal12345Hotline && smokingControl && (consultation || complaint || report)

theorem smokingControlHotlineJurisdictionBoundary :
    smokingControlHotlineJurisdiction true true true true true = true ∧ smokingControlHotlineJurisdiction true false true true true = false := by decide

example : smokingControlHotlineJurisdiction true true true true true = true := by decide
example : smokingControlHotlineJurisdiction true false true true true = false := by decide
```

</details>

### [武汉市控制和查处违法建设条例](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf)

索引公布日 2021-09-18，施行日 2021-11-01。

> 第八条　城市管理执法部门、街道办事处、乡镇人民政府（以下统称为执法机关）按照各自职责查处违法建设。

[第 8 条 · 全文 · 查看 Lean 形式化](武汉市控制和查处违法建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城管执法部门、街道办、乡镇政府按各自职责查处违法建设。 -/
def constructionEnforcement8 (cityManagementEnforcer streetOffice townshipGovernment assignedDuty unlawfulConstruction : Bool) : Bool := (cityManagementEnforcer || streetOffice || townshipGovernment) && assignedDuty && unlawfulConstruction
theorem constructionEnforcement8Positive : constructionEnforcement8 false true false true true = true := rfl
example : constructionEnforcement8 false true false true true = true := rfl
example : constructionEnforcement8 true false false false true = false := rfl
```

</details>

> 第三十四条　法律、法规对铁路线路安全保护区、城市桥下空间及桥梁隧道安全保护区、民用机场、军事管理区等区域内的违法建设查处另有规定的，从其规定。

[第 34 条 · 全文 · 查看 Lean 形式化](武汉市控制和查处违法建设条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列举区域违法建设查处另有法律法规规定的，从其规定。 -/
def specialConstructionRule34 (specifiedProtectedArea unlawfulConstruction lawOrRegulation providesOtherProcedure : Bool) : Bool := specifiedProtectedArea && unlawfulConstruction && lawOrRegulation && providesOtherProcedure
theorem specialConstructionRule34Positive : specialConstructionRule34 true true true true = true := rfl
example : specialConstructionRule34 true true true true = true := rfl
example : specialConstructionRule34 true true true false = false := rfl
```

</details>

### [武汉市推进科技创新中心建设条例](https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5)

索引公布日 2025-06-25，施行日 2025-08-01。

> 第三条　本市按照国家和湖北省战略部署，致力于建设成为创新主体活跃、创新要素集聚、创新环境优良、开放包容、具有全国影响力的科技创新中心，成为支撑中部、辐射全国、融入世界的创新增长极，为科技强国建设提供重要支撑。

[第 3 条 · 中心建设的目标构成 · 查看 Lean 形式化](武汉市推进科技创新中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心建设的目标构成。将创新主体活跃、要素集聚、环境优良、开放包容及全国影响力分别列为建设目标。 -/
def centerGoals (actors resources environment openness nationalInfluence : Bool) : Bool :=
  actors && resources && environment && openness && nationalInfluence

theorem centerGoalsRequireOpenness (a r e n : Bool) :
    centerGoals a r e false n = false := by
  cases a <;> cases r <;> cases e <;> cases n <;> decide

example : centerGoals true true true true true = true := by decide
example : centerGoals true true true true false = false := by decide
```

</details>

> 第十一条　科技创新中心建设以东湖科学城、武汉新城、光谷科技创新大走廊、车谷产业创新大走廊等为重要平台，建设科技创新和产业创新主阵地。
> 东湖科学城聚焦重大科技基础设施集群、高水平实验室集聚区、科教融合园区建设，建设成为科技创新中心核心承载区。
> 武汉新城聚焦重大产业创新平台建设，建设成为国家战略性新兴产业高地。
> 光谷科技创新大走廊聚焦高能级创新平台和重大共性技术研发平台建设，重点发展光电子信息、大健康、人工智能等新兴产业和未来产业。
> 车谷产业创新大走廊结合产业基础优势，聚焦高水平创新平台和技术创新高地建设，重点发展新能源与智能网联汽车、先进材料等产业。

[第 11 条 · 明列平台及各自的定位 · 查看 Lean 形式化](武汉市推进科技创新中心建设条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明列平台及各自的定位。对应四个明列平台及其各一项定位或建设重点。 -/
inductive InnovationPlatform where
  | donghuScienceCity | wuhanNewCity | opticsValleyCorridor | autoValleyCorridor

inductive PlatformFocus where
  | coreZone | emergingIndustryHub | commonTechnologyPlatforms | technologyHub
  deriving DecidableEq

def platformFocus : InnovationPlatform → PlatformFocus
  | .donghuScienceCity => .coreZone
  | .wuhanNewCity => .emergingIndustryHub
  | .opticsValleyCorridor => .commonTechnologyPlatforms
  | .autoValleyCorridor => .technologyHub

theorem newCityTargetsEmergingIndustry :
    platformFocus .wuhanNewCity = .emergingIndustryHub := rfl

example : platformFocus .donghuScienceCity = .coreZone := by decide
example : platformFocus .autoValleyCorridor ≠ .coreZone := by decide
```

</details>

> 第十九条　鼓励在汉国家实验室、全国重点实验室、湖北实验室创新管理体制和运行机制，开展基础研究和关键技术攻关，提升重要领域原始创新能力，推动科技成果转化和产业化。
> 市、区人民政府应当建立健全服务保障在汉国家实验室工作机制，在基础设施建设、人才服务、研发攻关以及国际合作交流等方面予以支持。

[第 19 条 · 第二款服务保障机制的人才服务及国际交流 · 查看 Lean 形式化](武汉市推进科技创新中心建设条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款服务保障机制的人才服务及国际交流。在汉国家实验室的人才服务和国际合作交流列入市、区政府支持范围。 -/
inductive LabSupportGovernment where
  | city | district | other

inductive LabAdministrativeSupport where
  | talentServices | internationalExchange

def hasLabSupportDuty (government : LabSupportGovernment)
    (_support : LabAdministrativeSupport) (nationalLabInWuhan : Bool) : Bool :=
  match government with
  | .city | .district => nationalLabInWuhan
  | .other => false

theorem districtSupportsLabTalent :
    hasLabSupportDuty .district .talentServices true = true := rfl

example : hasLabSupportDuty .city .internationalExchange true = true := rfl
example : hasLabSupportDuty .district .talentServices false = false := rfl
```

</details>

### [武汉市既有住宅加装电梯条例](https://zgj.wuhan.gov.cn/xxgk/zcfgyjd_1/qtzdgkwj/202601/t20260126_2718333.shtml)

2025年8月27日武汉市人大常委会通过，9月25日湖北省人大常委会批准，2026年1月1日起施行。

> 第七条　加装电梯应当由所在单元房屋专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。
> 加装电梯需要占用业主专有部分的，还应当征得该专有部分的业主同意。

[第 7 条 · 全条 · 查看 Lean 形式化](武汉市既有住宅加装电梯条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
structure Vote where
  total : Nat
  voting : Nat
  yes : Nat

def passes (v : Vote) : Prop :=
  0 < v.total ∧ v.yes ≤ v.voting ∧ v.voting ≤ v.total ∧
    2 * v.total ≤ 3 * v.voting ∧ 3 * v.voting ≤ 4 * v.yes

def meets (people area : Vote) (usesPrivate consent : Bool) : Prop :=
  passes people ∧ passes area ∧ (usesPrivate = true → consent = true)

theorem at_least_half (people area : Vote) (usesPrivate consent : Bool)
    (h : meets people area usesPrivate consent) :
    people.total ≤ 2 * people.yes ∧ area.total ≤ 2 * area.yes := by
  unfold meets passes at h
  omega

-- 6 户各 100 平方米。4 户参加、3 户同意，两个门槛都恰好达到。
example : meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ false false := by
  simp [meets, passes]
-- 同意户数和面积未变，若全员参加，同意比例变为一半。
example : ¬ meets ⟨6, 6, 3⟩ ⟨600, 600, 300⟩ false false := by
  simp [meets, passes]
-- 表决达标也不能替代被占用专有部分业主的同意。
example : ¬ meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ true false := by
  simp [meets, passes]
```

</details>

### [武汉市机关、团体、企业、事业单位治安保卫工作条例](https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370)

索引公布日 2022-06-23，施行日 2022-06-23。

> 第一条　为了加强机关、团体、企业、事业单位治安保卫工作，保护国家、集体财产和个人人身、财产安全，维护社会稳定，保障改革开放和社会主义现代化建设的顺利进行，根据国家有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的所保护的利益 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的所保护的利益。列举国家财产、集体财产、个人人身安全和个人财产。 -/
def isProtectedInterest (kind : Nat) : Bool := kind == 1 || kind == 2 || kind == 3 || kind == 4
theorem isProtectedInterestRule : isProtectedInterest 3 = true := by rfl
example : isProtectedInterest 4 = true := by decide
example : isProtectedInterest 5 = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内的机关、团体、国有及集体企业、事业单位（以下简称单位）。
> 含有国有、集体资产的股份制企业、中外合资、中外合作经营企业的治安保卫工作，国家法律、法规有规定的，按规定执行，没有规定的，参照本条例的规定执行。

[第 2 条 · 参照执行的条件 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行的条件。具有列明资产和企业类型且国家法律法规无规定时参照执行。 -/
def usesReferenceApplication (coveredEnterprise nationalProvision : Bool) : Bool := coveredEnterprise && !nationalProvision
theorem usesReferenceApplicationRule : usesReferenceApplication true true = false := by rfl
example : usesReferenceApplication true false = true := by decide
example : usesReferenceApplication true true = false := by decide
```

</details>

> 第三条　单位治安保卫工作必须贯彻因地制宜、自主管理、积极预防、保障安全的方针，实行治安保卫责任制。

[第 3 条 · 工作方针与责任制 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作方针与责任制。贯彻条文所述工作方针并实行责任制。 -/
def governanceRequirementsMet (observesPrinciples hasResponsibilitySystem : Bool) : Bool := observesPrinciples && hasResponsibilitySystem
theorem governanceRequirementsMetRule : governanceRequirementsMet true false = false := by rfl
example : governanceRequirementsMet true true = true := by decide
example : governanceRequirementsMet true false = false := by decide
```

</details>

> 第五条　单位治安保卫工作职责是：
> （一）贯彻执行国家有关治安保卫工作的法律、法规；
> （二）开展社会主义法制和治安保卫工作的宣传教育，增强所属人员的法制观念和自觉维护本单位治安秩序的意识；
> （三）制定并组织落实应由单位承担的各项治安保卫工作制度；
> （四）预防和制止违法犯罪行为；
> （五）及时向公安机关或有关部门报告本单位发生的刑事案件、治安案件和治安灾害事故，保护现场，积极抢救受伤人员和物资，协助进行调查处置；
> （六）调解、处理单位内部治安纠纷，及时向公安机关报告本单位影响社会稳定的因素；
> （七）协助公安机关对本单位的暂住人口进行管理；
> （八）参与所在地区组织的社会治安综合治理工作。

[第 5 条 · 内部纠纷相关职责 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内部纠纷相关职责。单位负责调解、处理内部纠纷并及时报告影响稳定的因素。 -/
def hasInternalDisputeDuties (handlesInternalDisputes reportsStabilityFactors : Bool) : Bool := handlesInternalDisputes && reportsStabilityFactors
theorem hasInternalDisputeDutiesRule : hasInternalDisputeDuties true false = false := by rfl
example : hasInternalDisputeDuties true true = true := by decide
example : hasInternalDisputeDuties true false = false := by decide
```

</details>

> 第七条　单位生产、销售、储存、运输和使用易燃、易爆、剧毒、放射性物品、麻醉药品、精神药品、毒性药品、病毒、有害菌种等危险物品，必须严格执行国家有关安全管理、使用的规定，并在公安机关和有关部门指导下制定应急方案。
> 单位对依法配备的枪支，必须严格按照《中华人民共和国枪支管理法》的规定进行管理。

[第 7 条 · 制定应急方案的程序义务 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定应急方案的程序义务。只模型化属于条文列明活动时，由单位在有关部门指导下制定应急方案。 -/
def administrativePlanningDuty (coveredActivity plansUnderDepartmentGuidance : Bool) : Bool := coveredActivity && plansUnderDepartmentGuidance
theorem administrativePlanningDutyRule : administrativePlanningDuty true false = false := by rfl
example : administrativePlanningDuty true true = true := by decide
example : administrativePlanningDuty true false = false := by decide
```

</details>

> 第十一条　单位可根据需要，建立保卫工作组织或者选择其他适合本单位的保卫工作形式。
> 单位也可以雇请保安人员从事治安保卫工作，雇请和管理保安人员，应当按照国家和本市有关规定执行。

[第 11 条 · 组织形式选择 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织形式选择。可建立保卫工作组织，也可选择其他适合本单位的形式。 -/
def usesPermittedWorkForm (organization suitableAlternative : Bool) : Bool := organization || suitableAlternative
theorem usesPermittedWorkFormRule : usesPermittedWorkForm false true = true := by rfl
example : usesPermittedWorkForm true false = true := by decide
example : usesPermittedWorkForm false false = false := by decide
```

</details>

> 第十二条　单位治安保卫工作组织或治安保卫人员，在本单位的领导和公安机关的指导下，具体负责本单位的治安保卫工作。

[第 12 条 · 具体负责人员的领导与指导关系 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体负责人员的领导与指导关系。保卫组织或人员在单位领导和公安机关指导下具体负责。 -/
def administrativeRelationshipsMet (unitLeadership policeGuidance : Bool) : Bool := unitLeadership && policeGuidance
theorem administrativeRelationshipsMetRule : administrativeRelationshipsMet true false = false := by rfl
example : administrativeRelationshipsMet true true = true := by decide
example : administrativeRelationshipsMet true false = false := by decide
```

</details>

> 第十五条　单位治安保卫工作所需经费，应当列入本单位财务预算或管理费用计划，并予以保证。

[第 15 条 · 经费列支与保证 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费列支与保证。经费列入财务预算或管理费用计划，并予保证。 -/
def fundingRequirementMet (budget expensePlan guaranteed : Bool) : Bool := (budget || expensePlan) && guaranteed
theorem fundingRequirementMetRule : fundingRequirementMet false true true = true := by rfl
example : fundingRequirementMet true false true = true := by decide
example : fundingRequirementMet true false false = false := by decide
```

</details>

> 第十六条　公安机关依照国家有关法律、法规对单位的治安保卫工作实施监督和指导，主要职责是：
> （一）依法监督单位贯彻执行国家有关治安保卫工作的法律、法规；
> （二）检查单位治安保卫工作制度和措施的落实情况，对发现的治安安全隐患提出整改意见并指导单位消除治安安全隐患；
> （三）指导、协助单位培训保卫人员；
> （四）指导单位制定处置各种突发事件的预案，并组织必要的演练；
> （五）适时向单位通报社会治安情况，督促单位有针对性地实施防范措施；
> （六）总结和推广单位保卫工作先进经验；
> （七）应当由公安机关履行的其他监督、指导职责。

[第 16 条 · 人员培训相关指导职责 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员培训相关指导职责。公安机关对人员培训负有指导及协助职责。 -/
def trainingOversightFunctions (guidesTraining supportsTraining : Bool) : Bool := guidesTraining && supportsTraining
theorem trainingOversightFunctionsRule : trainingOversightFunctions true false = false := by rfl
example : trainingOversightFunctions true true = true := by decide
example : trainingOversightFunctions true false = false := by decide
```

</details>

> 第十七条　单位及其治安保卫工作责任人和治安保卫人员工作成绩显著的，由人民政府、公安机关、主管部门或本单位给予表彰奖励。

[第 17 条 · 表彰奖励主体 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励主体。人民政府、公安机关、主管部门或本单位均为列举主体。 -/
def isRewardingAuthority (body : Nat) : Bool := body == 1 || body == 2 || body == 3 || body == 4
theorem isRewardingAuthorityRule : isRewardingAuthority 4 = true := by rfl
example : isRewardingAuthority 2 = true := by decide
example : isRewardingAuthority 5 = false := by decide
```

</details>

> 第二十二条　本条例自公布之日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按原文与档案所示起算日，用年月日整数比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasReachedCommencement (date : Nat) : Bool := 20220623 ≤ date
theorem hasReachedCommencementRule (d : Nat) : hasReachedCommencement d = decide (20220623 ≤ d) := by rfl
example : hasReachedCommencement 20220623 = true := by decide
example : hasReachedCommencement 20220622 = false := by decide
```

</details>

### [武汉市档案管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f)

索引公布日 2019-08-14，施行日 2019-08-14。

> 第二条　本条例所称档案，是指过去和现在的国家机构、社会组织以及 个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会有保 存价值的各种文字、图表、声像等不同形式的历史记录。

[第 2 条 · 档案法定历史记录范围 · 查看 Lean 形式化](武汉市档案管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案法定历史记录范围。各类主体在活动中直接形成且对国家社会有保存价值的历史记录属档案 -/
def wuhanArchiveScope (organizationOrIndividual directlyFormedDuringActivity preservationValueForPublic historicalRecord : Bool) : Bool :=
  organizationOrIndividual && directlyFormedDuringActivity && preservationValueForPublic && historicalRecord

theorem wuhanArchiveScopeBoundary :
    wuhanArchiveScope true true true true = true ∧ wuhanArchiveScope true true true false = false := by decide

example : wuhanArchiveScope true true true true = true := by decide
example : wuhanArchiveScope true true true false = false := by decide
```

</details>

> 第七条　从事档案工作的人员，应经档案专业培训考核，取得岗位资格证书。
> 档案工作人员变动时，应按有关规定办理交接手续。
> 从事档案整理、评估、咨询等中介服务的机构，应当报档案行政管理部门备案。

[第 7 条 · 档案工作人员的岗位条件及变动交接 · 查看 Lean 形式化](武汉市档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案工作人员的岗位条件及变动交接。从事档案工作须经档案专业培训考核并取得岗位资格证书；工作人员变动时须按规定办理交接。 -/
def staffRequirementsMet (professionalAssessment certified staffChanged handoverCompleted : Bool) : Bool :=
  professionalAssessment && certified && (!staffChanged || handoverCompleted)

theorem certifiedStaffRequirements (professionalAssessment staffChanged handoverCompleted : Bool) :
    staffRequirementsMet professionalAssessment true staffChanged handoverCompleted =
      (professionalAssessment && (!staffChanged || handoverCompleted)) := by
  cases professionalAssessment <;> rfl

example : staffRequirementsMet true true true true = true := by decide
example : staffRequirementsMet true true true false = false := by decide
example : staffRequirementsMet true true false false = true := by decide
example : staffRequirementsMet false true false false = false := by decide
```

</details>

> 第十五条　集体企业、私营企业、股份合作制企业和外商投资企业等非 国有企业具有重要保存价值的档案，经综合档案馆与企业协商一致，可接收进馆。

[第 15 条 · 非国有企业档案接收条件 · 查看 Lean 形式化](武汉市档案管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有企业档案接收条件。非国有企业重要保存价值档案，经综合档案馆与企业协商一致可进馆 -/
def nonStateCompanyArchiveAcceptance (nonStateEnterprise significantPreservationValue mutualAgreementWithGeneralArchive : Bool) : Bool :=
  nonStateEnterprise && significantPreservationValue && mutualAgreementWithGeneralArchive

theorem nonStateCompanyArchiveAcceptanceBoundary :
    nonStateCompanyArchiveAcceptance true true true = true ∧ nonStateCompanyArchiveAcceptance true true false = false := by decide

example : nonStateCompanyArchiveAcceptance true true true = true := by decide
example : nonStateCompanyArchiveAcceptance true true false = false := by decide
```

</details>

> 第二十一条　中华人民共和国公民和组织，持有介绍信或工作证，身份 证等合法证明，可以利用已开放的档案。
> 外国人或者外国组织利用已开放的档案，须经市有关主管部门介绍以及保存该档案的档 案馆同意。
> 机关、团体、企业事业单位和其他组织及中国公民利用档案馆保存的未开放的档案，须 经保存该档案的档案馆同意，必要时还须经有关的档案行政管理部门同意。

[第 21 条 · 档案开放状态与不同利用主体的条件 · 查看 Lean 形式化](武汉市档案管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案开放状态与不同利用主体的条件。境内公民和组织利用已开放档案可凭合法证明；外国人或外国组织利用已开放档案须有市有关主管部门介绍及保管档案馆同意。条文所列境内主体利用未开放档案须经保管档案馆同意，必要时须再获有关档案行政管理部门同意。 -/
inductive AccessRoute where
  | domesticOpen
  | foreignOpen
  | domesticUnopened

def accessConditionsMet (route : AccessRoute)
    (lawfulProof municipalIntroduction archiveConsent additionalConsentRequired administrativeConsent : Bool) : Bool :=
  match route with
  | .domesticOpen => lawfulProof
  | .foreignOpen => municipalIntroduction && archiveConsent
  | .domesticUnopened => archiveConsent && (!additionalConsentRequired || administrativeConsent)

theorem unopenedAdditionalApproval (proof introduction administrativeConsent : Bool) :
    accessConditionsMet .domesticUnopened proof introduction true true administrativeConsent =
      administrativeConsent := by rfl

example : accessConditionsMet .domesticOpen true false false false false = true := by decide
example : accessConditionsMet .foreignOpen true true false false false = false := by decide
example : accessConditionsMet .domesticUnopened false false true false false = true := by decide
example : accessConditionsMet .domesticUnopened false false true true false = false := by decide
```

</details>

### [武汉市水上治安管理条例](https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5)

索引公布日 2022-06-23，施行日 2022-06-23。

> 第五条　水上的居民委员会、渔业村、水上作业单位和有关船民组织，应当建立健全治安保卫组织，落实治安防范措施。

[第 5 条 · 本条明列的组织与单位范围 · 查看 Lean 形式化](武汉市水上治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条明列的组织与单位范围。记录水上居民委员会、渔业村、水上作业单位和有关船民组织这四类主体。 -/
inductive WaterOrganization where
  | residentsCommittee | fishingVillage | waterWorkUnit | boatResidentsOrganization | other
def isListedWaterOrganization : WaterOrganization → Bool
  | .residentsCommittee | .fishingVillage | .waterWorkUnit | .boatResidentsOrganization => true
  | .other => false
theorem water_work_unit_is_listed :
    isListedWaterOrganization .waterWorkUnit = true := rfl
example : isListedWaterOrganization .fishingVillage = true := rfl
example : isListedWaterOrganization .other = false := rfl
```

</details>

> 第十一条　本市水上的公共场所、经营场所，按照有关规定实施治安管理。

[第 11 条 · 本条的地域与场所范围 · 查看 Lean 形式化](武汉市水上治安管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条的地域与场所范围。场所须在本市水上，且属于公共场所或经营场所。 -/
def isArticleElevenVenue (onMunicipalWaters publicVenue businessVenue : Bool) : Bool :=
  onMunicipalWaters && (publicVenue || businessVenue)
theorem local_water_business_venue_is_in_scope :
    isArticleElevenVenue true false true = true := rfl
example : isArticleElevenVenue true true false = true := rfl
example : isArticleElevenVenue false true true = false := rfl
example : isArticleElevenVenue true false false = false := rfl
```

</details>

> 第十九条　公安机关依法对船舶实施治安检查，在船人员应当予以配合。

[第 19 条 · 在船人员协助义务 · 查看 Lean 形式化](武汉市水上治安管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在船人员协助义务。公安机关依法检查船舶时，在船者须配合。 -/
def waterborneSecurityInspectionCooperation (lawfulPoliceInspection personIsAboard cooperatesWithInspection : Bool) : Bool :=
  !(lawfulPoliceInspection && personIsAboard) || (cooperatesWithInspection)
theorem waterborneSecurityInspectionCooperationRequired (cooperatesWithInspection : Bool) :
    waterborneSecurityInspectionCooperation true true cooperatesWithInspection = true ↔ cooperatesWithInspection = true := by
  simp [waterborneSecurityInspectionCooperation]
example : waterborneSecurityInspectionCooperation true true true = true := by decide
example : waterborneSecurityInspectionCooperation true true false = false := by decide
```

</details>

### [武汉市水土保持条例](https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8)

索引公布日 2022-06-23，施行日 2022-06-23。

> 第一条　根据《中华人民共和国水土保持法》、《中华人民共和国水土保持法实施条例》、《湖北省实施〈中华人民共和国水土保持法〉办法》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法依据 · 查看 Lean 形式化](武汉市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法依据。国法、实施条例和湖北省实施办法均为明列依据。 -/
def listedBases (law regulation measure : Bool) : Bool :=
  law && regulation && measure
theorem listedBases_criterion (law regulation measure : Bool) :
    listedBases law regulation measure = (law && regulation && measure) := rfl
example : listedBases true true true = true := by decide
example : listedBases true false true = false := by decide
```

</details>

> 第九条　江河、湖泊、水库、港渠、塘堰等滨水地带的水土保持，应当符合防洪安全要求，除必须的硬化措施外，应当采取生态方法，建设滨水绿化带。

[第 9 条 · 滨水水土保持 · 查看 Lean 形式化](武汉市水土保持条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 滨水水土保持。应符合防洪安全要求，非必须硬化处采取生态方法建绿化带。 -/
def waterfront (safe essentialHardening ecological greenBelt : Bool) : Bool :=
  safe && (essentialHardening || (ecological && greenBelt))
theorem waterfront_criterion (safe essentialHardening ecological greenBelt : Bool) :
    waterfront safe essentialHardening ecological greenBelt = (safe && (essentialHardening || (ecological && greenBelt))) := rfl
example : waterfront true false true true = true := by decide
example : waterfront false true true true = false := by decide
```

</details>

> 第十六条　建设公园、广场、人行道、露天停车场等市政设施，除必须的硬化措施外，应当种植林草，使用透水、蓄水新技术、新材料代替硬覆盖，通过雨水入渗增加土壤涵水量，预防裸露地面的水土流失，改善生态环境。

[第 16 条 · 市政设施覆盖 · 查看 Lean 形式化](武汉市水土保持条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施覆盖。非必须硬化处种植林草并采用透水蓄水技术和材料。 -/
def municipalSurface (essential planted permeable retainsWater : Bool) : Bool :=
  essential || (planted && permeable && retainsWater)
theorem municipalSurface_criterion (essential planted permeable retainsWater : Bool) :
    municipalSurface essential planted permeable retainsWater = (essential || (planted && permeable && retainsWater)) := rfl
example : municipalSurface false true true true = true := by decide
example : municipalSurface false true false true = false := by decide
```

</details>

> 第十七条　因开发建设活动造成水土流失的，应当按照谁造成水土流失谁负责治理的原则，由责任人按照国家规定的标准进行治理。

[第 17 条 · 流失治理责任 · 查看 Lean 形式化](武汉市水土保持条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流失治理责任。开发建设造成水土流失时由责任人按国家标准治理。 -/
def remediation (caused byResponsibleParty meetsStandard : Bool) : Bool :=
  !caused || (byResponsibleParty && meetsStandard)
theorem remediation_criterion (caused byResponsibleParty meetsStandard : Bool) :
    remediation caused byResponsibleParty meetsStandard = (!caused || (byResponsibleParty && meetsStandard)) := rfl
example : remediation true true true = true := by decide
example : remediation true false true = false := by decide
```

</details>

### [武汉市法律援助条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811)

索引公布日 2021-02-25，施行日 2021-02-25。

> 第九条　公民经济困难的标准，按照家庭人均月收入不超过市人民政府规定最低生活保障标准的1.5倍确定。
> 因遭受家庭暴力、虐待、遗弃主张民事权益，申请法律援助的，其经济困难的标准可以按照申请人个人月收入不超过市人民政府规定最低生活保障标准的1.5倍确定。

[第 9 条 · 法律援助经济困难阈值和例外口径 · 查看 Lean 形式化](武汉市法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助经济困难阈值和例外口径。普通按家庭人均月收入不超过低保标准一点五倍，条列家庭侵害民事权益申请可以按个人收入口径 -/
def legalAidIncomeEligible (coveredFamilyRightsClaim usePersonalBasis : Bool)
    (monthlyPerCapita personalMonthly subsistenceStandard : Nat) : Bool :=
  let applicableIncome := if coveredFamilyRightsClaim && usePersonalBasis then personalMonthly else monthlyPerCapita
  decide (2 * applicableIncome ≤ 3 * subsistenceStandard)

theorem legalAidIncomeCutoff :
    legalAidIncomeEligible false false 1500 0 1000 = true ∧
    legalAidIncomeEligible false false 1501 0 1000 = false := by decide

example : legalAidIncomeEligible true true 1800 1400 1000 = true := by decide
example : legalAidIncomeEligible false true 1800 1400 1000 = false := by decide
```

</details>

### [武汉市湖泊保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十七条　禁止在湖泊规划控制范围内从事采石、爆破等侵害湖泊的活动。

[第 17 条 · 湖泊规划控制范围内一般侵害禁令 · 查看 Lean 形式化](武汉市湖泊保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湖泊规划控制范围内一般侵害禁令。在湖泊规划控制范围内禁止侵害湖泊的活动 -/
def lakeHarmInPlanningZoneProhibited (insideLakePlanningControlZone activityHarmsLake : Bool) : Bool :=
  insideLakePlanningControlZone && activityHarmsLake

theorem lakeHarmInPlanningZoneProhibitedBoundary :
    lakeHarmInPlanningZoneProhibited true true = true ∧ lakeHarmInPlanningZoneProhibited true false = false := by decide

example : lakeHarmInPlanningZoneProhibited true true = true := by decide
example : lakeHarmInPlanningZoneProhibited true false = false := by decide
```

</details>

### [武汉市燃放烟花爆竹安全管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b)

索引公布日 2013-12-10。

> 第四条　本市江岸区、江汉区、硚口区、汉阳区、武昌区、青山区、洪山区内禁止燃放烟花爆竹。
> 武汉东湖新技术开发区、武汉经济技术开发区、武汉市东湖生态旅游风景区、武汉化学工业区、武汉临空港经济技术开发区（以下简称开发区、风景区、化工区）的城市建成区内禁止燃放烟花爆竹，其他地区经开发区、风景区、化工区管委会报市人民政府批准，可以列为禁止燃放烟花爆竹的区域。
> 本市其他区禁止燃放烟花爆竹的区域、时间，由所在区人民政府确定。

[第 4 条 · 禁止燃放区域和时段的确定 · 查看 Lean 形式化](武汉市燃放烟花爆竹安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止燃放区域和时段的确定。区分条文直接划定的区域、须经市政府批准划定的区域，以及其他区政府确定的区域和时段。 -/
inductive FireworksArea where
  | listedDistrict | listedBuiltUpArea | committeeArea | otherDistrict

def dischargeProhibited (area : FireworksArea)
    (municipalApproval designatedByCommittee districtRuleApplies : Bool) : Bool :=
  match area with
  | .listedDistrict | .listedBuiltUpArea => true
  | .committeeArea => municipalApproval && designatedByCommittee
  | .otherDistrict => districtRuleApplies

theorem committeeAreaRequiresMunicipalApproval (designated districtRule : Bool) :
    dischargeProhibited .committeeArea false designated districtRule = false := rfl

example : dischargeProhibited .listedBuiltUpArea false false false = true := rfl
example : dischargeProhibited .committeeArea true false false = false := rfl
example : dischargeProhibited .otherDistrict false false true = true := rfl
```

</details>

> 第七条　本市行政区域内禁止生产烟花爆竹，未经许可不得经营、运输烟花爆竹。
> 禁止燃放烟花爆竹区域内不得经营、储存烟花爆竹。

[第 7 条 · 市内禁止或须经许可的活动 · 查看 Lean 形式化](武汉市燃放烟花爆竹安全管理规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市内禁止或须经许可的活动。按活动类别、许可状态及是否属禁止燃放区域区分行政限制。 -/
inductive FireworksActivity where
  | production | trading | transport | storage

def activityProhibited (activity : FireworksActivity)
    (licensed inDischargeProhibitionArea : Bool) : Bool :=
  match activity with
  | .production => true
  | .trading => !licensed || inDischargeProhibitionArea
  | .transport => !licensed
  | .storage => inDischargeProhibitionArea

theorem licensedTradingProhibitedInRestrictedArea :
    activityProhibited .trading true true = true := rfl

example : activityProhibited .transport false false = true := rfl
example : activityProhibited .trading true false = false := rfl
example : activityProhibited .storage true true = true := rfl
```

</details>

> 第九条　违反本规定，非法经营、储存烟花爆竹或者超出许可范围经营烟花爆竹的，由安全生产监督管理部门、工商行政管理部门依法处理。

[第 9 条 · 列明违法事项的主管部门处理 · 查看 Lean 形式化](武汉市燃放烟花爆竹安全管理规定.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明违法事项的主管部门处理。编码违法经营、违法储存、超许可范围经营三类事项及原文列明的处理部门。 -/
inductive FireworksViolation where
  | illegalTrading | illegalStorage | outOfScopeTrading | other

inductive FireworksHandlingDepartment where
  | workSafetySupervision | industryAndCommerceAdministration | other

def article9HandlingApplies (violation : FireworksViolation)
    (department : FireworksHandlingDepartment) : Bool :=
  match violation, department with
  | .other, _ | _, .other => false
  | _, _ => true

theorem outOfScopeTradingTriggersHandling :
    article9HandlingApplies .outOfScopeTrading .workSafetySupervision = true ∧
    article9HandlingApplies .outOfScopeTrading .industryAndCommerceAdministration = true :=
  ⟨rfl, rfl⟩

example : article9HandlingApplies .illegalStorage .industryAndCommerceAdministration = true := rfl
example : article9HandlingApplies .other .workSafetySupervision = false := rfl
example : article9HandlingApplies .illegalTrading .other = false := rfl
```

</details>

> 第十二条　对违反本规定燃放烟花爆竹的行为，任何单位和个人有权制止、举报。对制止或者举报有功的给予奖励；对打击报复制止、举报人的，依法处罚。

[第 12 条 · 制止、举报及相应的奖励和责任 · 查看 Lean 形式化](武汉市燃放烟花爆竹安全管理规定.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制止、举报及相应的奖励和责任。单位和个人可制止、举报违规燃放，有功者获奖励，打击报复者依法受处罚。 -/
inductive FireworksReporter where
  | organization | individual

inductive FireworksResponse where
  | stop | report

def canIntervene (violation : Bool) (_reporter : FireworksReporter)
    (_response : FireworksResponse) : Bool :=
  if violation then true else false

def rewardApplies (violation meritorious : Bool) (reporter : FireworksReporter)
    (response : FireworksResponse) : Bool :=
  canIntervene violation reporter response && meritorious

def retaliationPunishable (violation retaliation : Bool) (reporter : FireworksReporter)
    (response : FireworksResponse) : Bool :=
  canIntervene violation reporter response && retaliation

theorem meritoriousIndividualReportQualifiesForReward :
    canIntervene true .individual .report = true ∧
    rewardApplies true true .individual .report = true := ⟨rfl, rfl⟩

example : rewardApplies true false .organization .stop = false := rfl
example : retaliationPunishable true true .organization .stop = true := rfl
example : retaliationPunishable true false .individual .report = false := rfl
```

</details>

### [武汉市献血条例](https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122)

索引公布日 2023-05-17，施行日 2023-06-14。

> 第二条　本条例适用于本市行政区域内的献血、采血、供血、用血以及相关管理活动。

[第 2 条 · 地域和活动范围 · 查看 Lean 形式化](武汉市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和活动范围。仅本市行政区域内的献血、采血、供血、用血及相关管理活动纳入 -/
inductive Activity2 where
  | donation | collection | supply | use | relatedManagement | unrelated
def covered2 (withinCity : Bool) : Activity2 → Bool
  | .unrelated => false
  | _ => withinCity
theorem outsideNotCovered : covered2 false .donation = false := rfl
example : covered2 true .relatedManagement = true := rfl
example : covered2 true .unrelated = false := rfl
```

</details>

> 第六条　武汉血液中心是不以营利为目的的公益性组织，负责本市行政区域内血液采集、检测、制备、供应等组织实施工作，开展血液相关科学研究，接受市卫生健康主管部门的监督管理。
> 禁止非法采血、供血。除法律、法规另有规定外，其他任何单位和个人不得从事采血、供血活动。

[第 6 条 · 血液中心的组织性质与监督 · 查看 Lean 形式化](武汉市献血条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血液中心的组织性质与监督。中心为非营利公益组织并接受市卫健部门监督 -/
def centerStatus6 (publicPurpose forProfit : Bool) : Bool :=
  publicPurpose && !forProfit
def centerSupervisor6 : String := "市卫生健康主管部门"
theorem centerPublicNonprofit : centerStatus6 true false = true ∧
    centerSupervisor6 = "市卫生健康主管部门" := by decide
example : centerStatus6 true false = true := rfl
example : centerStatus6 true true = false := rfl
```

</details>

> 第九条　本市将无偿献血工作列入精神文明建设内容，作为文明单位创建的必要考核指标。

[第 9 条 · 文明单位创建考核 · 查看 Lean 形式化](武汉市献血条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明单位创建考核。无偿献血工作属于精神文明建设并是文明单位创建的必要考核指标 -/
def assessment9 (civilizedUnitApplication indicatorIncluded : Bool) : Bool :=
  !civilizedUnitApplication || indicatorIncluded
theorem omittedIndicatorFails : assessment9 true false = false := rfl
example : assessment9 true true = true := rfl
example : assessment9 true false = false := rfl
```

</details>

> 第十条　本市加强与其他城市的献血工作合作，推动信息互联互通和血液互调互补，强化在献血宣传动员、血液质量管理、输血医学研究、血液应急保障等方面的协同。

[第 10 条 · 跨城市献血工作合作的行政方面 · 查看 Lean 形式化](武汉市献血条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨城市献血工作合作的行政方面。推动跨城市信息互联和献血宣传动员协同 -/
def coordination10 (informationLink jointPublicity : Bool) : Bool :=
  informationLink && jointPublicity
theorem publicityAloneIncomplete : coordination10 false true = false := rfl
example : coordination10 true true = true := rfl
example : coordination10 true false = false := rfl
```

</details>

> 第二十二条　医疗机构临床用血应当制定用血计划，加强血液管理，推行节约用血医疗措施，采用成分输血、自体输血等技术手段，提高血液利用效率，降低异体血液依赖，不得浪费和滥用血液。

[第 22 条 · 医疗机构用血治理节选 · 查看 Lean 形式化](武汉市献血条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗机构用血治理节选。医疗机构须制定计划，加强管理，采取节约措施、提高效率、减少对异体血液依赖并杜绝浪费滥用。 -/
def wuhanClinicalBloodGovernance (usePlan strengthensManagement implementsConservationPolicy improvesEfficiency reducesDependenceOnAllogeneicBlood noWaste noMisuse : Bool) : Bool :=
  usePlan && strengthensManagement && implementsConservationPolicy && improvesEfficiency && reducesDependenceOnAllogeneicBlood && noWaste && noMisuse

theorem wuhanClinicalBloodGovernanceIff (usePlan strengthensManagement implementsConservationPolicy improvesEfficiency reducesDependenceOnAllogeneicBlood noWaste noMisuse : Bool) :
    wuhanClinicalBloodGovernance usePlan strengthensManagement implementsConservationPolicy improvesEfficiency reducesDependenceOnAllogeneicBlood noWaste noMisuse = true ↔ usePlan = true ∧ strengthensManagement = true ∧ implementsConservationPolicy = true ∧ improvesEfficiency = true ∧ reducesDependenceOnAllogeneicBlood = true ∧ noWaste = true ∧ noMisuse = true := by
  simp [wuhanClinicalBloodGovernance, Bool.and_eq_true, and_assoc]

example : wuhanClinicalBloodGovernance true true true true true true true = true := by decide
example : wuhanClinicalBloodGovernance false true true true true true true = false := by decide
example : wuhanClinicalBloodGovernance true false true true true true true = false := by decide
example : wuhanClinicalBloodGovernance true true false true true true true = false := by decide
example : wuhanClinicalBloodGovernance true true true false true true true = false := by decide
example : wuhanClinicalBloodGovernance true true true true false true true = false := by decide
example : wuhanClinicalBloodGovernance true true true true true false true = false := by decide
example : wuhanClinicalBloodGovernance true true true true true true false = false := by decide
```

</details>

> 第三十一条　本市对献血者、造血干细胞捐献者、献血和造血干细胞捐献志愿者给予下列优待：
> （一）献全血累计达到一千毫升以上或者献血次数累计达到二十次以上的献血者、献血和造血干细胞捐献志愿服务累计时间达到六百小时以上的志愿者，免费游览市、区所属公园和政府投资主办的景区等场所；
> （二）献全血累计达到三千毫升以上或者献血次数累计达到三十次以上的献血者、献血和造血干细胞捐献志愿服务累计时间达到一千小时以上的志愿者，除享受前项优待外，免交公立医院普通门诊挂号费以及诊查费；
> （三）献全血累计达到四千毫升以上或者献血次数累计达到四十次以上的献血者、献血和造血干细胞捐献志愿服务累计时间达到三千小时以上的志愿者，除享受前二项优待外，免费乘坐市内线路的公共汽（电）车、过江渡轮和城市轨道交通等公共交通工具；
> （四）造血干细胞捐献者、荣获国家无偿献血奉献奖终身荣誉奖的献血者，除享受前三项优待外，给予指定项目免费体检的优待。
> 前款中的献血次数按照以下规定折算统计：全血每二百毫升按一次计算；单采血小板或者其他成分血，按照国家、省、市的规定折算为全血量，每二百毫升按一次计算。
> 在本市献血、捐献造血干细胞的个人、献血和造血干细胞捐献志愿者，同时享受国家和省规定的优待。

[第 31 条 · 城市公共服务优待 · 查看 Lean 形式化](武汉市献血条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公共服务优待。按全血累计量、已依法折算次数或志愿小时分三级，干细胞捐献者和终身荣誉奖获得者另享体检并兼有前三项 -/
def level31 (ml times hours : Nat) (special : Bool) : Nat :=
  if special then 4
  else if ml ≥ 4000 ∨ times ≥ 40 ∨ hours ≥ 3000 then 3
  else if ml ≥ 3000 ∨ times ≥ 30 ∨ hours ≥ 1000 then 2
  else if ml ≥ 1000 ∨ times ≥ 20 ∨ hours ≥ 600 then 1
  else 0
def benefits31 (level : Nat) : Bool × Bool × Bool × Bool :=
  (decide (level ≥ 1), decide (level ≥ 2), decide (level ≥ 3), decide (level ≥ 4))
def wholeBloodTimes31 (ml : Nat) : Nat := ml / 200
theorem transportIncludesPriorBenefits :
    ∀ ml times hours, ml ≥ 4000 ∨ times ≥ 40 ∨ hours ≥ 3000 →
      benefits31 (level31 ml times hours false) = (true, true, true, false) := by
  intro ml times hours h
  simp [level31, h, benefits31]
example : benefits31 (level31 0 0 0 true) = (true, true, true, true) := by decide
example : benefits31 (level31 999 4 599 false) = (false, false, false, false) := by decide
```

</details>

> 第三十二条　献血、造血干细胞捐献褒扬和优待的具体实施办法，由市卫生健康主管部门会同市财政、交通运输、文化和旅游、园林和林业等有关主管部门和市红十字会制定。

[第 32 条 · 制定机关及会同机关 · 查看 Lean 形式化](武汉市献血条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定机关及会同机关。市卫健主管部门会同相关主管部门和市红十字会制定具体实施办法 -/
def jointPlan32 (healthLead otherDepartments redCross : Bool) : Bool :=
  healthLead && otherDepartments && redCross
theorem redCrossParticipationRequired (others : Bool) : jointPlan32 true others false = false := by
  cases others <;> rfl
example : jointPlan32 true true true = true := rfl
example : jointPlan32 false true true = false := rfl
```

</details>

### [武汉市知识产权促进和保护条例](https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb)

索引公布日 2026-04-23，施行日 2026-06-01。

> 第七条　本市加强与国内其他城市在知识产权保护、运用、培训、服务等方面的协作，主动服务和融入长江经济带发展、中部地区崛起、长江中游城市群建设、武汉都市圈同城化发展等重大发展战略。

[第 7 条 · 与国内其他城市的知识产权协作 · 查看 Lean 形式化](武汉市知识产权促进和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与国内其他城市的知识产权协作。对条文明确列举的保护、运用、培训、服务，记录其属于本市与国内其他城市加强协作的范围。 -/
inductive IntellectualPropertyArea where
  | protection | utilization | training | services | other
def listedIntercityCooperation (otherDomesticCity : Bool) (area : IntellectualPropertyArea) : Bool :=
  otherDomesticCity && (match area with
    | .protection | .utilization | .training | .services => true
    | .other => false)
theorem training_is_listed_for_domestic_cooperation :
    listedIntercityCooperation true .training = true := rfl
example : listedIntercityCooperation true .services = true := rfl
example : listedIntercityCooperation false .training = false := rfl
```

</details>

> 第五十三条　本条例自2026年6月1日起施行。

[第 53 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [武汉市禁止生产销售使用含磷洗涤用品规定](https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217)

索引公布日 2017-12-29，施行日 2018-02-01。

> 第八条　在本市销售的无磷洗涤用品，应当在产品包装的显著位置标注"无磷"标识。

[第 8 条 · 全文 · 查看 Lean 形式化](武汉市禁止生产销售使用含磷洗涤用品规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市销售无磷洗涤用品须在包装显著位置标注无磷。 -/
def detergentLabelCompliance8 (soldInCity phosphateFree packaging prominent labelPhosphateFree : Bool) : Bool := soldInCity && phosphateFree && packaging && prominent && labelPhosphateFree
theorem detergentLabelCompliance8Positive : detergentLabelCompliance8 true true true true true = true := rfl
example : detergentLabelCompliance8 true true true true true = true := rfl
example : detergentLabelCompliance8 true true true false true = false := rfl
```

</details>

### [武汉市禁毒条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a)

索引公布日 2019-05-23，施行日 2019-06-26。

> 第一条　为了预防和惩治毒品违法犯罪行为，保护公民身心健康，维护社会秩序，根据《中华人民共和国禁毒法》、国务院《戒毒条例》和《易制毒化学品管理条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](武汉市禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。预防惩治毒品违法犯罪，保护公民身心健康，维护社会秩序。 -/
def listedPurposes (prevention punishment health publicOrder : Bool) : Bool :=
  prevention && punishment && health && publicOrder
theorem listedPurposes_criterion (prevention punishment health publicOrder : Bool) :
    listedPurposes prevention punishment health publicOrder = (prevention && punishment && health && publicOrder) := rfl
example : listedPurposes true true true true = true := by decide
example : listedPurposes true false true true = false := by decide
```

</details>

> 第二条　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因，以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
> 根据医疗、教学、科研的需要，依法可以生产、经营、使用、储存、运输麻醉药品和精神药品。

[第 2 条 · 其他受管制药品定义 · 查看 Lean 形式化](武汉市禁毒条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他受管制药品定义。其他麻醉药品和精神药品须为国家规定管制且能使人形成瘾癖。 -/
def otherControlledDrug (narcoticOrPsychotropic nationallyControlled dependenceForming : Bool) : Bool :=
  narcoticOrPsychotropic && nationallyControlled && dependenceForming
theorem otherControlledDrug_criterion (narcoticOrPsychotropic nationallyControlled dependenceForming : Bool) :
    otherControlledDrug narcoticOrPsychotropic nationallyControlled dependenceForming = (narcoticOrPsychotropic && nationallyControlled && dependenceForming) := rfl
example : otherControlledDrug true true true = true := by decide
example : otherControlledDrug true false true = false := by decide
```

</details>

> 第四条　禁毒工作坚持预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针，依法严厉打击毒品违法犯罪行为。

[第 4 条 · 工作方针 · 查看 Lean 形式化](武汉市禁毒条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作方针。预防为主、综合治理并坚持四项禁止并举。 -/
def policyCoverage (prevention integrated parallelProhibitions : Bool) : Bool :=
  prevention && integrated && parallelProhibitions
theorem policyCoverage_criterion (prevention integrated parallelProhibitions : Bool) :
    policyCoverage prevention integrated parallelProhibitions = (prevention && integrated && parallelProhibitions) := rfl
example : policyCoverage true true true = true := by decide
example : policyCoverage true true false = false := by decide
```

</details>

> 第七条　禁毒委员会成员单位应当按照禁毒工作责任分工，依法履行下列职责：
> （一）公安机关负责毒品查缉，毒品犯罪案件侦查，毒品行政违法案件查处，毒品原植物禁种，吸毒人员的查处、登记、动态管控，本系统强制隔离戒毒场所的管理，以及易制毒化学品的相关监督管理等工作；
> （二）司法行政部门负责本系统强制隔离戒毒场所的管理，组织推动禁毒法治宣传教育等工作；
> （三）卫生健康部门负责医疗机构麻醉药品、精神药品以及戒毒医疗机构的监督管理，指导戒毒医疗服务和吸毒所致精神障碍救治等工作；
> （四）市场监督管理部门负责药品类易制毒化学品、麻醉药品和精神药品的相关监督管理，药物滥用监测等工作；
> （五）应急管理部门负责非药品类易制毒化学品的安全监督管理等工作；
> （六）教育行政部门负责组织、督导学校开展毒品预防教育工作；
> （七）民政部门负责对符合条件的困难家庭戒毒康复人员提供救助服务；
> （八）人力资源和社会保障部门负责戒毒康复人员的就业指导、职业培训和就业岗位推荐等工作；
> （九）工会、共产主义青年团、妇女联合会应当结合各自工作，组织开展禁毒宣传、社会帮扶、志愿服务活动；
> （十）禁毒委员会其他成员单位应当按照各自职责协同做好禁毒相关工作。

[第 7 条 · 教育行政职责 · 查看 Lean 形式化](武汉市禁毒条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育行政职责。组织、督导学校开展预防教育。 -/
def schoolOversight (educationAuthority organizes supervises : Bool) : Bool :=
  educationAuthority && organizes && supervises
theorem schoolOversight_criterion (educationAuthority organizes supervises : Bool) :
    schoolOversight educationAuthority organizes supervises = (educationAuthority && organizes && supervises) := rfl
example : schoolOversight true true true = true := by decide
example : schoolOversight true true false = false := by decide
```

</details>

> 第十一条　市、区人民政府应当建立全社会共同参与的禁毒宣传教育工作体系，加强禁毒教育基地建设，普及毒品危害及预防知识，开展禁毒宣传教育。

[第 11 条 · 两级政府职责 · 查看 Lean 形式化](武汉市禁毒条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两级政府职责。市区人民政府均应建立全社会参与的宣传教育工作体系。 -/
def educationCoverage (cityEstablished districtEstablished : Bool) : Bool :=
  cityEstablished && districtEstablished
theorem educationCoverage_criterion (cityEstablished districtEstablished : Bool) :
    educationCoverage cityEstablished districtEstablished = (cityEstablished && districtEstablished) := rfl
example : educationCoverage true true = true := by decide
example : educationCoverage true false = false := by decide
```

</details>

> 第十九条　生产、经营、购买、运输、储存、使用麻醉药品、精神药品和易制毒化学品的单位、企业及有关人员，应当严格执行法律法规和有关规定，建立健全内部管理制度，保证麻醉药品、精神药品和易制毒化学品的安全使用，防止流入非法渠道。

[第 19 条 · 单位内部管理 · 查看 Lean 形式化](武汉市禁毒条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位内部管理。涉规定活动的单位等应执行法规及有关规定并建立内部管理制度。 -/
def internalGovernance (covered goodRules followsLaw : Bool) : Bool :=
  !covered || (goodRules && followsLaw)
theorem internalGovernance_criterion (covered goodRules followsLaw : Bool) :
    internalGovernance covered goodRules followsLaw = (!covered || (goodRules && followsLaw)) := rfl
example : internalGovernance true true true = true := by decide
example : internalGovernance true false true = false := by decide
```

</details>

> 第二十一条　禁止在生产经营的食品中添加罂粟壳、罂粟籽、罂粟苗、大麻籽、大麻苗等毒品原植物、种子、幼苗及其制品。

[第 21 条 · 食品添加禁令 · 查看 Lean 形式化](武汉市禁毒条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 食品添加禁令。生产经营食品不得添加列举物品。 -/
def prohibitedAddition (coveredFood addedCoveredMaterial : Bool) : Bool :=
  coveredFood && addedCoveredMaterial
theorem prohibitedAddition_criterion (coveredFood addedCoveredMaterial : Bool) :
    prohibitedAddition coveredFood addedCoveredMaterial = (coveredFood && addedCoveredMaterial) := rfl
example : prohibitedAddition true true = true := by decide
example : prohibitedAddition false true = false := by decide
```

</details>

> 第二十四条　公安、市场监督管理、邮政、应急管理、卫生健康、交通运输、商务、海关、网信等部门应当加强对麻醉药品、精神药品和易制毒化学品的监管，建立信息共享、流向追溯、责任倒查等制度。

[第 24 条 · 部门监管制度 · 查看 Lean 形式化](武汉市禁毒条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门监管制度。建立信息共享、流向追溯和责任倒查制度。 -/
def regulatoryMechanisms (sharing tracing accountability : Bool) : Bool :=
  sharing && tracing && accountability
theorem regulatoryMechanisms_criterion (sharing tracing accountability : Bool) :
    regulatoryMechanisms sharing tracing accountability = (sharing && tracing && accountability) := rfl
example : regulatoryMechanisms true true true = true := by decide
example : regulatoryMechanisms true true false = false := by decide
```

</details>

> 第二十六条　生产、经营、使用、储存国务院《易制毒化学品管理条例》规定的第一类易制毒化学品、醋酸酐和苯乙酸以及麻醉药品和精神药品的单位应当安装视频监控设施和报警装置，并与公安机关联网。

[第 26 条 · 受管制单位监控管理义务 · 查看 Lean 形式化](武汉市禁毒条例.lean#L215)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受管制单位监控管理义务。生产经营使用储存所列受管制物品的单位须有视频监控与报警设施并与公安机关联网。模型只核对义务。 -/
def regulatedMaterialMonitoringCompliance (unitHandlesCoveredMaterial hasVideoMonitoring hasAlarm connectedToPublicSecurity : Bool) : Bool :=
  !(unitHandlesCoveredMaterial) || (hasVideoMonitoring && hasAlarm && connectedToPublicSecurity)
theorem regulatedMaterialMonitoringComplianceRequired (hasVideoMonitoring hasAlarm connectedToPublicSecurity : Bool) :
    regulatedMaterialMonitoringCompliance true hasVideoMonitoring hasAlarm connectedToPublicSecurity = true ↔ hasVideoMonitoring = true ∧ hasAlarm = true ∧ connectedToPublicSecurity = true := by
  simp [regulatedMaterialMonitoringCompliance, Bool.and_eq_true, and_assoc]
example : regulatedMaterialMonitoringCompliance true true true true = true := by decide
example : regulatedMaterialMonitoringCompliance true false true true = false := by decide
```

</details>

> 第二十八条　对依法收缴、查获的易制毒化学品，可以回收利用的，交有资质的易制毒化学品生产、经营、使用单位回收；无法回收利用的，应当依照环境保护法律法规的规定，按照危险废物进行管理，在生态环境部门和公安机关的监督下，移交具备销毁易制毒化学品能力的危险废物无害化处理处置单位进行无害化处理。其中，对收缴、查获的第一类中的药品类易制毒化学品，一律销毁。

[第 28 条 · 回收交接 · 查看 Lean 形式化](武汉市禁毒条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 回收交接。依法收缴查获且允许回收的物品交有资质单位回收。 -/
def recoveryTransferApplies (seized recyclable mandatoryDestruction : Bool) : Bool :=
  seized && recyclable && !mandatoryDestruction
theorem recoveryTransferApplies_criterion (seized recyclable mandatoryDestruction : Bool) :
    recoveryTransferApplies seized recyclable mandatoryDestruction = (seized && recyclable && !mandatoryDestruction) := rfl
example : recoveryTransferApplies true true false = true := by decide
example : recoveryTransferApplies true true true = false := by decide
```

</details>

> 第二十九条　药品零售企业应当严格执行含麻黄素等特殊药品复方制剂实名登记、医用单张处方最大剂量、专柜专人管理等规定；发现一个月内三次以上购买含麻黄素等特殊药品复方制剂的，应当及时向市场监督管理部门报告。
> 药品生产、批发企业发现出售的含麻黄素等特殊药品复方制剂被用于非法目的的，应当立即停止销售，并向市场监督管理部门或者公安机关报告。
> 市场监督管理部门应当加强对含麻黄素等特殊药品复方制剂的监督检查，依法查处违法行为。

[第 29 条 · 生产批发企业报告 · 查看 Lean 形式化](武汉市禁毒条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产批发企业报告。发现所售制剂用于非法目的应立即停销，并报告市场监管部门或公安机关。 -/
def respondToIllicitUse (found stopped reportedToRegulator reportedToPolice : Bool) : Bool :=
  !found || (stopped && (reportedToRegulator || reportedToPolice))
theorem respondToIllicitUse_criterion (found stopped reportedToRegulator reportedToPolice : Bool) :
    respondToIllicitUse found stopped reportedToRegulator reportedToPolice = (!found || (stopped && (reportedToRegulator || reportedToPolice))) := rfl
example : respondToIllicitUse true true false true = true := by decide
example : respondToIllicitUse true false true true = false := by decide
```

</details>

> 第三十五条　符合参加戒毒药物维持治疗条件的戒毒人员，由本人申请，并经戒毒药物维持治疗机构登记，可以依法参加使用戒毒药物维持治疗。登记参加戒毒药物维持治疗的戒毒人员的信息应当及时报公安机关备案。

[第 35 条 · 登记后的备案 · 查看 Lean 形式化](武汉市禁毒条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记后的备案。已登记参加药物维持治疗的人员信息应及时报公安机关备案。 -/
def participantFiling (registered timelyPoliceFiling : Bool) : Bool :=
  !registered || timelyPoliceFiling
theorem participantFiling_criterion (registered timelyPoliceFiling : Bool) :
    participantFiling registered timelyPoliceFiling = (!registered || timelyPoliceFiling) := rfl
example : participantFiling true true = true := by decide
example : participantFiling true false = false := by decide
```

</details>

> 第三十七条　戒毒场所应当坚持科学戒毒，根据戒毒人员吸食、注射毒品的种类、成瘾程度和戒断症状，进行医学戒治、心理矫治、认知矫正、康复训练、社会适应、延伸跟踪指导和评估。

[第 37 条 · 戒毒场所管理与服务节选 · 查看 Lean 形式化](武汉市禁毒条例.lean#L228)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 戒毒场所管理与服务节选。戒毒场所遵循科学戒毒，依个人状况组织所列医疗、心理、康复、社会适应、跟踪和评估服务。 -/
def rehabilitationFacilityGovernance (coveredDrugTreatmentFacility scientificApproach assessesIndividualNeeds organizesMedicalAndPsychologicalServices organizesCognitiveRehabilitationAndSocialSupport followUpAndEvaluation : Bool) : Bool :=
  !(coveredDrugTreatmentFacility) || (scientificApproach && assessesIndividualNeeds && organizesMedicalAndPsychologicalServices && organizesCognitiveRehabilitationAndSocialSupport && followUpAndEvaluation)
theorem rehabilitationFacilityGovernanceRequired (scientificApproach assessesIndividualNeeds organizesMedicalAndPsychologicalServices organizesCognitiveRehabilitationAndSocialSupport followUpAndEvaluation : Bool) :
    rehabilitationFacilityGovernance true scientificApproach assessesIndividualNeeds organizesMedicalAndPsychologicalServices organizesCognitiveRehabilitationAndSocialSupport followUpAndEvaluation = true ↔ scientificApproach = true ∧ assessesIndividualNeeds = true ∧ organizesMedicalAndPsychologicalServices = true ∧ organizesCognitiveRehabilitationAndSocialSupport = true ∧ followUpAndEvaluation = true := by
  simp [rehabilitationFacilityGovernance, Bool.and_eq_true, and_assoc]
example : rehabilitationFacilityGovernance true true true true true true = true := by decide
example : rehabilitationFacilityGovernance true false true true true true = false := by decide
```

</details>

> 第四十七条　吸毒人员的个人信息依法予以保护，除法律法规另有规定外，相关部门不得公开或者向其他单位、个人提供。

[第 47 条 · 个人信息保护 · 查看 Lean 形式化](武汉市禁毒条例.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人信息保护。没有法律法规例外时，部门不得公开或提供受保护的个人信息。 -/
def disclosureProhibited (covered disclosed legalException : Bool) : Bool :=
  covered && disclosed && !legalException
theorem disclosureProhibited_criterion (covered disclosed legalException : Bool) :
    disclosureProhibited covered disclosed legalException = (covered && disclosed && !legalException) := rfl
example : disclosureProhibited true true false = true := by decide
example : disclosureProhibited true true true = false := by decide
```

</details>

> 第五十条　违反本条例第十八条和第二十二条第一款规定，酒店旅馆、歌舞娱乐、游艺娱乐、酒吧、桑拿、足浴、互联网上网服务等营业场所的经营者或者管理者未按照规定建立预防毒品违法犯罪日常巡查制度的，或者未按照规定对从业人员进行毒品预防教育培训、签订禁毒责任书的，或者未按照规定在场所显著位置张贴或者摆放禁毒警示标志、禁毒宣传品、公布举报方式，由公安机关责令限期改正，给予警告；拒不改正的，责令停业整顿一个月至三个月。

[第 50 条 · 停业整顿前提 · 查看 Lean 形式化](武汉市禁毒条例.lean#L168)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停业整顿前提。列举违法情形经责令改正后拒不改正的责令停业整顿。 -/
def suspensionTrigger (listedViolation correctionOrdered refused : Bool) : Bool :=
  listedViolation && correctionOrdered && refused
theorem suspensionTrigger_criterion (listedViolation correctionOrdered refused : Bool) :
    suspensionTrigger listedViolation correctionOrdered refused = (listedViolation && correctionOrdered && refused) := rfl
example : suspensionTrigger true true true = true := by decide
example : suspensionTrigger true true false = false := by decide
```

</details>

> 第五十一条　违反本条例第二十条第一款规定，邮政、快递、物流寄递企业发现寄递疑似毒品或者非法寄递易制毒化学品，未及时向相关部门报告的，由相关主管部门依法予以处罚。
> 违反本条例第二十条第二款规定，货物代理、报关单位发现疑似毒品和易制毒化学品，未及时向相关部门报告的，由相关主管部门依法予以处罚。

[第 51 条 · 未及时报告处罚 · 查看 Lean 形式化](武汉市禁毒条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未及时报告处罚。适用主体发现规定对象且未及时报告，由主管部门依法处罚。 -/
def lateReportPenalty (covered discovered timely : Bool) : Bool :=
  covered && discovered && !timely
theorem lateReportPenalty_criterion (covered discovered timely : Bool) :
    lateReportPenalty covered discovered timely = (covered && discovered && !timely) := rfl
example : lateReportPenalty true true false = true := by decide
example : lateReportPenalty true true true = false := by decide
```

</details>

> 第五十七条　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；风景区，是指武汉市东湖生态旅游风景区。

[第 57 条 · 开发区范围 · 查看 Lean 形式化](武汉市禁毒条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区范围。指武汉东湖新技术开发区和武汉经济技术开发区。 -/
def definedDevelopmentZone (eastLakeHighTech economicTechnological : Bool) : Bool :=
  eastLakeHighTech || economicTechnological
theorem definedDevelopmentZone_criterion (eastLakeHighTech economicTechnological : Bool) :
    definedDevelopmentZone eastLakeHighTech economicTechnological = (eastLakeHighTech || economicTechnological) := rfl
example : definedDevelopmentZone false true = true := by decide
example : definedDevelopmentZone false false = false := by decide
```

</details>

### [武汉市蔬菜农药残留监督管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6)

索引公布日 2021-02-25，施行日 2021-02-25。

> 第八条　禁止在本市销售和在蔬菜生产中使用甲胺磷、对硫磷(1605)、甲基对硫磷(甲基1605)、久效磷、磷胺、甲拌磷(3911)、克百威(呋喃丹)、涕灭威(铁灭克)、马拉硫磷、氧化乐果、毒死蜱、三唑磷等高毒、高残留农药及其混配剂。
> 禁止在本市销售和在蔬菜生产中使用的其他农药品种，由市农业行政主管部门根据国家公布的农药毒性标准确定并公布。

[第 8 条 · 禁令与公布职责 · 查看 Lean 形式化](武汉市蔬菜农药残留监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁令与公布职责。法定禁用农药禁止在本市销售或用于蔬菜生产，其他品种由市农业主管部门按国家毒性标准确定并公布。 -/
def pesticideBanScope8 (listedOrLawfullyDesignated pesticideSaleInCity useInVegetableProduction : Bool) : Bool := listedOrLawfullyDesignated && (pesticideSaleInCity || useInVegetableProduction)
theorem pesticideBanScope8Positive : pesticideBanScope8 true false true = true := rfl
example : pesticideBanScope8 true false true = true := rfl
example : pesticideBanScope8 false true true = false := rfl
def additionalDesignation8 (cityAgricultureAuthority nationalToxicityStandard publiclyAnnounced : Bool) : Bool :=
  cityAgricultureAuthority && nationalToxicityStandard && publiclyAnnounced
example : additionalDesignation8 true true true = true := rfl
example : additionalDesignation8 true true false = false := rfl
```

</details>

### [武汉市街道办事处条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272)

索引公布日 2018-05-11，施行日 2018-06-15。

> 第二条　街道办事处是区人民政府的派出机关，在中国共产党街道工作委员会的领导下实行主任负责制，依法在辖区内履行政府服务和管理职能。

[第 2 条 · 机关归属、领导与辖区职能 · 查看 Lean 形式化](武汉市街道办事处条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关归属、领导与辖区职能。区政府派出机关受街道党工委领导并实行主任负责制，依法提供辖区服务和管理 -/
def organization2 (districtDispatch committeeLeadership directorResponsibility : Bool) : Bool :=
  districtDispatch && committeeLeadership && directorResponsibility
def localFunction2 (withinArea lawful serviceOrManagement : Bool) : Bool :=
  withinArea && lawful && serviceOrManagement
theorem committeeLeadershipRequired (district director : Bool) :
    organization2 district false director = false := by
  cases district <;> cases director <;> rfl
example : organization2 true true true = true := rfl
example : localFunction2 false true true = false := rfl
```

</details>

### [武汉市遗体捐献条例](https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd)

索引公布日 2022-06-23，施行日 2022-06-23。

> 第二十二条　遗体捐献登记表、遗体捐献卡和遗体捐献纪念证书由市红十字会统一印制。

[第 22 条 · 遗体捐献行政凭证印制机关 · 查看 Lean 形式化](武汉市遗体捐献条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗体捐献行政凭证印制机关。遗体捐献登记表、捐献卡及纪念证书由市红十字会统一印制 -/
def bodyDonationDocumentPrintingAuthority (municipalRedCross registrationForm donationCard commemorativeCertificate : Bool) : Bool :=
  municipalRedCross && (registrationForm || donationCard || commemorativeCertificate)

theorem bodyDonationDocumentPrintingAuthorityBoundary :
    bodyDonationDocumentPrintingAuthority true true true true = true ∧ bodyDonationDocumentPrintingAuthority false true true true = false := by decide

example : bodyDonationDocumentPrintingAuthority true true true true = true := by decide
example : bodyDonationDocumentPrintingAuthority false true true true = false := by decide
```

</details>

### [武汉市防洪管理规定](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2)

索引公布日 2019-08-14，施行日 2019-08-14。

> 第一条　为了防御、减轻洪水灾害，加强防洪管理工作，根据《中华人民共和国防洪法》、《湖北省实施〈中华人民共和国防洪法〉办法》的有关规定，结合本市实际，制定本规定。

[第 1 条 · 明列目的 · 查看 Lean 形式化](武汉市防洪管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明列目的。防御、减轻洪水灾害并加强防洪管理。 -/
def listedFloodPurposes (defense mitigation strongerManagement : Bool) : Bool :=
  defense && mitigation && strongerManagement
theorem listedFloodPurposes_criterion (defense mitigation strongerManagement : Bool) :
    listedFloodPurposes defense mitigation strongerManagement = (defense && mitigation && strongerManagement) := rfl
example : listedFloodPurposes true true true = true := by decide
example : listedFloodPurposes true false true = false := by decide
```

</details>

> 第五条　全市防汛工作按以下水位级别进行部署：
> （一）武汉关水位超过设防水位，但尚未达到警戒水位期间，市、区防汛的具体工作由市、区水行政主管部门负责；
> （二）武汉关水位超过警戒水位时，全市防汛工作由市防汛指挥机构统一指挥；
> （三）武汉关水位临近保证水位时，全市防汛工作进入全面紧急状态，实行紧急总动员。

[第 5 条 · 市区水行政主管部门负责区间 · 查看 Lean 形式化](武汉市防洪管理规定.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区水行政主管部门负责区间。武汉关水位超过设防水位且未达到警戒水位时由市区水行政主管部门负责具体工作。 -/
def waterDepartmentStage (aboveDefense belowWarning : Bool) : Bool :=
  aboveDefense && belowWarning
theorem waterDepartmentStage_criterion (aboveDefense belowWarning : Bool) :
    waterDepartmentStage aboveDefense belowWarning = (aboveDefense && belowWarning) := rfl
example : waterDepartmentStage true true = true := by decide
example : waterDepartmentStage true false = false := by decide
```

</details>

> 第六条　防汛期期间，本市行政区域内任何组织或者个人均应服从市防汛指挥机构的统一指挥，承担防汛义务。

[第 6 条 · 防汛义务 · 查看 Lean 形式化](武汉市防洪管理规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防汛义务。防汛期内本市区域内组织或个人应服从统一指挥并承担防汛义务。 -/
def floodSeasonDuty (floodSeason withinCity organizationOrIndividual : Bool) : Bool :=
  floodSeason && withinCity && organizationOrIndividual
theorem floodSeasonDuty_criterion (floodSeason withinCity organizationOrIndividual : Bool) :
    floodSeasonDuty floodSeason withinCity organizationOrIndividual = (floodSeason && withinCity && organizationOrIndividual) := rfl
example : floodSeasonDuty true true true = true := by decide
example : floodSeasonDuty false true true = false := by decide
```

</details>

> 第七条　本市行政区域内河道、湖泊、水库，由市、区水行政主管部门按照各自职责和上级水行政主管部门划定的范围，负责做好排涝、调蓄、治理、防护等防洪工作。

[第 7 条 · 防洪职责范围 · 查看 Lean 形式化](武汉市防洪管理规定.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防洪职责范围。市区水行政主管部门按各自职责和上级划定范围管理本市河湖水库。 -/
def waterAgencyDutyScope (localCoveredWater withinMandate delineatedArea : Bool) : Bool :=
  localCoveredWater && withinMandate && delineatedArea
theorem waterAgencyDutyScope_criterion (localCoveredWater withinMandate delineatedArea : Bool) :
    waterAgencyDutyScope localCoveredWater withinMandate delineatedArea = (localCoveredWater && withinMandate && delineatedArea) := rfl
example : waterAgencyDutyScope true true true = true := by decide
example : waterAgencyDutyScope true false true = false := by decide
```

</details>

> 第九条　无堤防的河道、湖泊的管理范围为历史最高洪水位或者设计洪水位之间的水域、沙洲、滩地和行洪区。

[第 9 条 · 无堤防河湖管理范围 · 查看 Lean 形式化](武汉市防洪管理规定.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无堤防河湖管理范围。取历史最高洪水位或设计洪水位所界定的列举区域。 -/
def unembankedManagementArea (unembankedRiverOrLake withinFloodExtent listedAreaType : Bool) : Bool :=
  unembankedRiverOrLake && withinFloodExtent && listedAreaType
theorem unembankedManagementArea_criterion (unembankedRiverOrLake withinFloodExtent listedAreaType : Bool) :
    unembankedManagementArea unembankedRiverOrLake withinFloodExtent listedAreaType = (unembankedRiverOrLake && withinFloodExtent && listedAreaType) := rfl
example : unembankedManagementArea true true true = true := by decide
example : unembankedManagementArea false true true = false := by decide
```

</details>

### [武汉市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf)

索引公布日 2016-08-26。

> 第三条　非物质文化遗产保护工作坚持政府主导、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针。

[第 3 条 · 非物质文化遗产保护工作原则及方针 · 查看 Lean 形式化](武汉市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产保护工作原则及方针。同时核对政府主导、社会参与和四项保护方针。 -/
def heritagePolicy (government publicParticipation preservation rescue reasonableUse
    transmissionAndDevelopment : Bool) : Bool :=
  government && publicParticipation && preservation && rescue && reasonableUse &&
    transmissionAndDevelopment

theorem heritagePolicyRequiresPublicParticipation (government preservation rescue use transmission : Bool) :
    heritagePolicy government false preservation rescue use transmission = false := by
  simp [heritagePolicy]

example : heritagePolicy true true true true true true = true := by decide
example : heritagePolicy true true true false true true = false := by decide
```

</details>

### [武汉市鼓励和保护台湾同胞投资办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630)

索引公布日 2011-06-30。

> 第二十八条　为台湾同胞投资者和台湾同胞投资企业的台湾籍员工及其随行眷属提供商品和各项服务，与本市居民同等对待。

[第 28 条 · 投资人员及随行眷属商品服务平等待遇 · 查看 Lean 形式化](武汉市鼓励和保护台湾同胞投资办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投资人员及随行眷属商品服务平等待遇。台湾投资者、投资企业台湾籍员工及随行眷属获得与本市居民同等商品和服务待遇 -/
def equalServiceForTaiwanInvestmentParties (taiwanInvestor taiwanEmployeeOfInvestedCompany accompanyingDependent goods services sameTreatmentAsLocalResident : Bool) : Bool :=
  (taiwanInvestor || taiwanEmployeeOfInvestedCompany || accompanyingDependent) && (goods || services) && sameTreatmentAsLocalResident

theorem equalServiceForTaiwanInvestmentPartiesBoundary :
    equalServiceForTaiwanInvestmentParties true true true true true true = true ∧ equalServiceForTaiwanInvestmentParties true true true true true false = false := by decide

example : equalServiceForTaiwanInvestmentParties true true true true true true = true := by decide
example : equalServiceForTaiwanInvestmentParties true true true true true false = false := by decide
```

</details>

### [武汉经济技术开发区条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770)

索引公布日 2021-02-25，施行日 2021-02-25。

> 第二条　  武汉经济技术开发区（以下简称开发区）经中华人民共和国国务院批准设立，位于武汉市蔡甸区东南部的沌口、郭徐岭一带。

[第 2 条 · 设立批准与地理范围 · 查看 Lean 形式化](武汉经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立批准与地理范围。国务院批准设立，位于武汉蔡甸区东南部的沌口、郭徐岭一带 -/
inductive Approver2 where
  | stateCouncil | localGovernment
def matchesEstablishment2 : Approver2 → Bool → Bool
  | .stateCouncil, correctArea => correctArea
  | .localGovernment, _ => false
theorem districtApprovalDoesNotMatch (correctArea : Bool) :
    matchesEstablishment2 .localGovernment correctArea = false := rfl
example : matchesEstablishment2 .stateCouncil true = true := rfl
example : matchesEstablishment2 .stateCouncil false = false := rfl
```

</details>

> 第五条　  开发区为投资者提供良好的投资环境，不断完善供水、供电、供热、供煤气、排水、通信、道路、仓储、运输、生活服务等基础设施和服务设施。

[第 5 条 · 投资环境及设施范围 · 查看 Lean 形式化](武汉经济技术开发区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投资环境及设施范围。开发区持续完善面向投资者的基础和服务设施 -/
def infrastructure5 : List String :=
  ["供水", "供电", "供热", "供煤气", "排水", "通信", "道路", "仓储", "运输"]
def serviceFacilities5 : List String := ["生活服务"]
def enumeratedFacility5 (name : String) : Bool :=
  infrastructure5.contains name || serviceFacilities5.contains name
theorem infrastructureAndServicesCovered :
    enumeratedFacility5 "供水" = true ∧ enumeratedFacility5 "生活服务" = true := by decide
example : enumeratedFacility5 "仓储" = true := by decide
example : enumeratedFacility5 "企业股权" = false := by decide
```

</details>

> 第二十四条　  对开发区内生产性外商投资企业，减按15％的税率缴纳企业所得税。其中经营期在10年以上的，从开始获利年度起，第一年和第二年免缴企业所得税，第三年至第五年减半缴纳企业所得税。
> 生产性外商投资企业按前款规定减免企业所得税期满后，凡当年企业出口产品产值达到当年企业产品产值70％以上的，减按10％的税率缴纳企业所得税；属于先进技术企业，可延长3年减按10％的税率缴纳企业所得税。

[第 24 条 · 生产性外商投资企业的档案税率 · 查看 Lean 形式化](武汉经济技术开发区条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产性外商投资企业的档案税率。基准15%，经营期至少十年的从首个获利年度起前两年免税、第三至五年减半，减免期满后适用出口或先进技术条件 -/
def rateBps24 (productive : Bool) (termYears profitYear exportValue totalValue advancedExtensionYear : Nat)
    (reliefExpired advanced : Bool) : Option Nat :=
  if !productive then none
  else if termYears ≥ 10 ∧ profitYear ≥ 1 ∧ profitYear ≤ 2 then some 0
  else if termYears ≥ 10 ∧ profitYear ≥ 3 ∧ profitYear ≤ 5 then some 750
  else if reliefExpired &&
      (decide (totalValue > 0 ∧ 100 * exportValue ≥ 70 * totalValue) ||
       (advanced && decide (advancedExtensionYear ≥ 1 ∧ advancedExtensionYear ≤ 3)))
    then some 1000
  else some 1500
theorem firstProfitYearExempt (term exports total extension : Nat) (expired advanced : Bool)
    (h : term ≥ 10) :
    rateBps24 true term 1 exports total extension expired advanced = some 0 := by
  simp [rateBps24, h]
example : rateBps24 true 10 6 70 100 0 true false = some 1000 := by decide
example : rateBps24 true 9 1 0 100 0 false false = some 1500 := by decide
```

</details>

> 第二十七条　  外国投资者在中国境内未设立机构、场所，而有来源于开发区内的利润、租金、特许权使用费和其他所得，或者虽设立机构、场所，但上述所得与其机构、场所没有实际联系的，除依法免征所得税的以外，均减按10％的税率缴纳所得税，其中提供资金、设备的条件优惠，或者转让的技术先进，经武汉市人民政府批准，可以给予更多的减免所得税优惠。

[第 27 条 · 开发区来源的外国投资者所得 · 查看 Lean 形式化](武汉经济技术开发区条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区来源的外国投资者所得。无境内机构场所或所得与其无实际联系者，除依法免征外按10%，符合特定条件并获市政府批准可更多减免 -/
inductive TaxTreatment27 where
  | outsideArticle | statutoryExemption | rateTen | additionalReliefPossible
  deriving DecidableEq
def treatment27 (zoneSource domesticSite actualConnection statutoryExemption
    favorableCapital favorableEquipment advancedTransfer cityApproval : Bool) : TaxTreatment27 :=
  if !zoneSource || (domesticSite && actualConnection) then .outsideArticle
  else if statutoryExemption then .statutoryExemption
  else if cityApproval && (favorableCapital || favorableEquipment || advancedTransfer)
    then .additionalReliefPossible
  else .rateTen
theorem connectedDomesticSiteExcluded :
    treatment27 true true true false true true true true = .outsideArticle := rfl
example : treatment27 true false false false true false false true = .additionalReliefPossible := rfl
example : treatment27 true false false false true false false false = .rateTen := rfl
```

</details>

> 第二十八条　  开发区内的外商投资企业的外国投资者从企业分得的利润汇出境外，免征所得税。

[第 28 条 · 利润汇出境外的所得税待遇 · 查看 Lean 形式化](武汉经济技术开发区条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利润汇出境外的所得税待遇。开发区内外商投资企业的外国投资者，将从企业分得的利润汇出境外时免征所得税 -/
def exemption28 (zoneEnterprise foreignInvestor distributedProfit outbound : Bool) : Bool :=
  zoneEnterprise && foreignInvestor && distributedProfit && outbound
theorem outboundRemittanceRequired : exemption28 true true true false = false := rfl
example : exemption28 true true true true = true := rfl
example : exemption28 true false true true = false := rfl
```

</details>

> 第三十五条　  对外商出入境简化手续，给予方便。对企业经常出入境的中方商务人员出入境可按有关规定简化审批手续，实行一次审批一年内多次有效办法。

[第 35 条 · 出入境手续便利 · 查看 Lean 形式化](武汉经济技术开发区条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出入境手续便利。外商享受手续便利；企业经常出入境的中方商务人员可按有关规定实行一次审批一年内多次有效 -/
-- 分别核对外商身份、出入境事项和简化手续的办理记录。
def foreignConvenience35 (foreignBusinessperson borderFormalities simplified : Bool) : Bool :=
  foreignBusinessperson && borderFormalities && simplified

example : foreignConvenience35 true true true = true := rfl
example : foreignConvenience35 true false true = false := rfl
example : foreignConvenience35 true true false = false := rfl

-- 仅在一次审批已经作出并选用该办法时，核对资格与时间范围。
-- elapsedDays 从审批当日起算。periodDays 是按适用历法另核的一年实际天数，测试所用天数不作通用约定。
def repeatedApproval35 (enterpriseChineseBusinessStaff frequent allowedByRules : Bool)
    (elapsedDays periodDays : Nat) : Bool :=
  enterpriseChineseBusinessStaff && frequent && allowedByRules && decide (elapsedDays < periodDays)
theorem frequentTravelRequired (elapsed period : Nat) :
    repeatedApproval35 true false true elapsed period = false := rfl
example : repeatedApproval35 true true true 100 365 = true := by decide
example : repeatedApproval35 true true true 365 365 = false := by decide
```

</details>

> 第三十七条　  在开发区投资的企业，同时依法享受国家和湖北省、武汉市规定的其他优惠待遇。

[第 37 条 · 其他优惠待遇的适用 · 查看 Lean 形式化](武汉经济技术开发区条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他优惠待遇的适用。开发区投资企业同时依法享受国家、湖北省、武汉市规定的其他优惠 -/
inductive Government37 where
  | national | hubei | wuhan | other
def otherPreference37 (zoneInvestor eligible : Bool) : Government37 → Bool
  | .other => false
  | _ => zoneInvestor && eligible
theorem provincialPreferenceAvailable : otherPreference37 true true .hubei = true := rfl
example : otherPreference37 true true .national = true := rfl
example : otherPreference37 true false .wuhan = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [武汉市专利管理条例](原文/武汉市专利管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [4](武汉市专利管理条例.lean#L11) · [第 5 条 · 制定编制主体](条文补录2201.lean#L38) · [6](武汉市专利管理条例.lean#L37) · [第 7 条 · 义务](行为规范001.lean#L172) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 任一情形](条文补录001.lean#L131) · [第 10 条 · 义务](行为规范001.lean#L176) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L41) · [第 15 条 · 条件义务](条文补录401.lean#L54) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 17 条 · 义务](行为规范001.lean#L180) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 20 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 24 条 · 罚款区间](数值规则.lean#L45) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 27 条 · 何时开始施行](条文补录14201.lean#L42) |
| [武汉市中小学校安全条例](原文/武汉市中小学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 普遍义务](条文补录701.lean#L27) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 9 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 10 条 · 直接负责事项](条文补录801.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L187) · [12](武汉市中小学校安全条例.lean#L11) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 16 条 · 义务](行为规范001.lean#L191) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L195) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 21 条 · 义务](行为规范001.lean#L199) · [第 22 条 · 义务](行为规范001.lean#L203) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L207) · [第 26 条 · 义务](行为规范001.lean#L211) · [第 27 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 28 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 29 条 · 制定文件](条文补录1601.lean#L64) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 31 条 · 义务](行为规范001.lean#L215) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 33 条 · 义务](行为规范001.lean#L219) · [第 34 条 · 义务](行为规范001.lean#L223) · [第 35 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L227) · [第 37 条 · 立即办理](条文补录1201.lean#L26) · [第 38 条 · 分句条件义务](条文补录601.lean#L105) · [第 39 条 · 日数余量](条文补录001.lean#L149) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 41 条 · 逐项可选行为核对](条文补录7901.lean#L12) · [第 42 条 · 期限余量](数值规则.lean#L61) · [第 43 条 · 禁止行为](条文补录001.lean#L163) · [第 44 条 · 义务](行为规范001.lean#L231) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 46 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 50 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 51 条 · 何时开始施行](条文补录14401.lean#L14) |
| [武汉市人民代表大会代表议案和建议工作条例](原文/武汉市人民代表大会代表议案和建议工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 3 条 · 并列行为核对](条文补录2301.lean#L54) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L253) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 7 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 8 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 10 条 · 主体许可行为](条文补录901.lean#L25) · [第 11 条 · 条件许可行为](条文补录901.lean#L38) · [第 12 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 13 条 · 可选行为记录](条文补录9901.lean#L50) · [第 14 条 · 阶段义务](条文补录501.lean#L54) · [第 15 条 · 主体许可行为](条文补录901.lean#L51) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L54) · [17](武汉市人民代表大会代表议案和建议工作条例.lean#L11) · [第 18 条 · 主体许可行为](条文补录901.lean#L64) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 义务](行为规范001.lean#L257) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 22 条 · 日数余量](条文补录001.lean#L224) · [第 23 条 · 义务](行为规范001.lean#L261) · [第 24 条 · 分句条件义务](条文补录601.lean#L118) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 28 条 · 日数余量](条文补录001.lean#L237) · [第 29 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 30 条 · 数量上限](条文补录101.lean#L28) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 33 条 · 条件义务](条文补录401.lean#L119) · [第 34 条 · 期限余量](数值规则.lean#L87) · [第 35 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 36 条 · 直接负责事项](条文补录801.lean#L56) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 38 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 41 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 42 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 43 条 · 何时开始施行](条文补录14201.lean#L56) |
| [武汉市人民调解条例](原文/武汉市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2) | 38 | [1](武汉市人民调解条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 制定编制主体](条文补录2201.lean#L116) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [第 9 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 10 条 · 义务](行为规范001.lean#L268) · [第 11 条 · 登记备案要求](条文补录2401.lean#L37) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 14 条 · 选项和选项分句分别核对](条文补录10301.lean#L76) · [第 15 条 · 可选行为记录](条文补录9901.lean#L88) · [第 16 条 · 分项义务](条文补录301.lean#L88) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 18 条 · 禁止行为](条文补录001.lean#L251) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [20](武汉市人民调解条例.lean#L21) · [21](武汉市人民调解条例.lean#L36) · [第 22 条 · 主体许可行为](条文补录901.lean#L90) · [第 23 条 · 分句条件义务](条文补录601.lean#L157) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 25 条 · 分句条件义务](条文补录601.lean#L170) · [第 26 条 · 可选事项明示除外核对](条文补录8601.lean#L11) · [第 27 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 28 条 · 清单义务适用](条文补录2001.lean#L27) · [第 29 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 30 条 · 分项义务](条文补录301.lean#L109) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 33 条 · 义务](行为规范001.lean#L272) · [第 34 条 · 条件许可行为](条文补录901.lean#L103) · [第 35 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 36 条 · 司法机关追究分支](条文补录1001.lean#L91) · [第 37 条 · 司法机关追究分支](条文补录1001.lean#L104) · [第 38 条 · 何时开始施行](条文补录001.lean#L269) |
| [武汉市人民防空条例](原文/武汉市人民防空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36) | 40 | [1](武汉市人民防空条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [3](武汉市人民防空条例.lean#L21) · [4](武汉市人民防空条例.lean#L34) · [5](武汉市人民防空条例.lean#L44) · [6](武汉市人民防空条例.lean#L57) · [7](武汉市人民防空条例.lean#L236) · [第 8 条 · 本地事项的依据条件与匹配结果](条文补录32001.lean#L9) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L196) · [11](武汉市人民防空条例.lean#L67) · [第 12 条 · 任一情形](条文补录001.lean#L282) · [13](武汉市人民防空条例.lean#L78) · [14](武汉市人民防空条例.lean#L89) · [第 15 条 · 条件禁止](条文补录401.lean#L158) · [第 16 条 · 阶段义务](条文补录501.lean#L80) · [第 17 条 · 分句条件义务](条文补录601.lean#L209) · [第 18 条 · 义务](行为规范001.lean#L279) · [第 19 条 · 义务](行为规范001.lean#L283) · [20](武汉市人民防空条例.lean#L99) · [第 21 条 · 分句条件义务](条文补录601.lean#L222) · [第 22 条 · 公示公开要求](条文补录2401.lean#L50) · [23](武汉市人民防空条例.lean#L111) · [24](武汉市人民防空条例.lean#L249) · [25](武汉市人民防空条例.lean#L121) · [第 26 条 · 义务](行为规范001.lean#L287) · [第 27 条 · 义务](行为规范001.lean#L291) · [28](武汉市人民防空条例.lean#L131) · [29](武汉市人民防空条例.lean#L142) · [第 30 条 · 义务](行为规范001.lean#L295) · [31](武汉市人民防空条例.lean#L153) · [32](武汉市人民防空条例.lean#L164) · [第 33 条 · 并列两项任务](条文补录1101.lean#L78) · [第 34 条 · 义务](行为规范001.lean#L299) · [35](武汉市人民防空条例.lean#L174) · [36](武汉市人民防空条例.lean#L185) · [第 37 条 · 已有规定转致核对](条文补录3301.lean#L26) · [38](武汉市人民防空条例.lean#L195) · [39](武汉市人民防空条例.lean#L205) · [40](武汉市人民防空条例.lean#L216) |
| [武汉市促进科技成果转化条例](原文/武汉市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 10 条 · 选项和选项分句分别核对](条文补录10301.lean#L92) · [第 11 条 · 鼓励事项](条文补录1501.lean#L96) · [第 12 条 · 主体许可行为](条文补录901.lean#L116) · [第 13 条 · 主体许可行为](条文补录901.lean#L129) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 17 条 · 义务](行为规范001.lean#L404) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 19 条 · 鼓励事项](条文补录1501.lean#L110) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [21](武汉市促进科技成果转化条例.lean#L11) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 25 条 · 义务](行为规范001.lean#L408) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 27 条 · 并列行为核对](条文补录2301.lean#L124) · [第 28 条 · 可选事项正反记录核对](条文补录9701.lean#L112) · [第 29 条 · 比例下限](条文补录101.lean#L136) · [第 30 条 · 罚款区间](数值规则.lean#L127) · [第 31 条 · 罚款区间](条文补录001.lean#L607) · [第 32 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 34 条 · 何时开始施行](条文补录14201.lean#L112) |
| [武汉市公共场所治安管理规定](原文/武汉市公共场所治安管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e) | 23 | [1](武汉市公共场所治安管理规定.lean#L11) · [2](武汉市公共场所治安管理规定.lean#L21) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [4](武汉市公共场所治安管理规定.lean#L38) · [5](武汉市公共场所治安管理规定.lean#L48) · [6](武汉市公共场所治安管理规定.lean#L66) · [第 7 条 · 日数余量](条文补录001.lean#L633) · [8](武汉市公共场所治安管理规定.lean#L76) · [9](武汉市公共场所治安管理规定.lean#L93) · [10](武汉市公共场所治安管理规定.lean#L103) · [11](武汉市公共场所治安管理规定.lean#L117) · [12](武汉市公共场所治安管理规定.lean#L127) · [13](武汉市公共场所治安管理规定.lean#L138) · [14](武汉市公共场所治安管理规定.lean#L154) · [15](武汉市公共场所治安管理规定.lean#L165) · [第 16 条 · 罚款区间](数值规则.lean#L153) · [17](武汉市公共场所治安管理规定.lean#L178) · [第 18 条 · 司法机关追究分支](条文补录1001.lean#L156) · [第 19 条 · 司法机关追究分支](条文补录1001.lean#L169) · [第 20 条 · 条件许可行为](条文补录901.lean#L168) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L182) · [22](武汉市公共场所治安管理规定.lean#L188) · [23](武汉市公共场所治安管理规定.lean#L198) |
| [武汉市养犬管理条例](原文/武汉市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [5](武汉市养犬管理条例.lean#L11) · [第 6 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 7 条 · 日数余量](条文补录001.lean#L647) · [第 8 条 · 加强工作](条文补录1701.lean#L129) · [第 9 条 · 单项政策用词核对](条文补录14815.lean#L10) · [第 10 条 · 义务](行为规范001.lean#L434) · [第 11 条 · 主体权利行使](条文补录901.lean#L181) · [第 12 条 · 分项义务](条文补录301.lean#L263) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 14 条 · 村居委员会职责](条文补录701.lean#L66) · [第 15 条 · 义务](行为规范001.lean#L438) · [第 16 条 · 日数余量](条文补录001.lean#L662) · [第 17 条 · 日数余量](条文补录001.lean#L679) · [第 18 条 · 义务](行为规范001.lean#L442) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 20 条 · 分项义务](条文补录301.lean#L285) · [第 21 条 · 工作日数余量](条文补录001.lean#L695) · [第 22 条 · 日数余量](条文补录001.lean#L708) · [第 23 条 · 期限余量](数值规则.lean#L167) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 25 条 · 分项义务](条文补录301.lean#L308) · [第 26 条 · 同一记录可选事项核对](条文补录14802.lean#L11) · [第 27 条 · 主体许可行为](条文补录901.lean#L194) · [第 28 条 · 立即办理](条文补录1201.lean#L117) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 30 条 · 可选行为记录](条文补录9901.lean#L107) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 32 条 · 加强工作](条文补录1701.lean#L142) · [33](武汉市养犬管理条例.lean#L84) · [第 34 条 · 通知告知要求](条文补录2401.lean#L63) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 37 条 · 分项义务](条文补录301.lean#L328) · [第 38 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 39 条 · 罚款区间](条文补录001.lean#L724) · [第 40 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [41](武汉市养犬管理条例.lean#L27) · [第 42 条 · 罚款区间](条文补录001.lean#L737) · [第 43 条 · 罚款区间](条文补录001.lean#L750) · [第 44 条 · 罚款区间](条文补录001.lean#L765) · [第 45 条 · 罚款区间](条文补录001.lean#L781) · [第 46 条 · 罚款区间](条文补录001.lean#L794) · [第 47 条 · 罚款区间](条文补录001.lean#L807) · [48](武汉市养犬管理条例.lean#L42) · [49](武汉市养犬管理条例.lean#L58) · [第 50 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L28) · [第 51 条 · 何时开始施行](条文补录001.lean#L821) |
| [武汉市养老服务条例](原文/武汉市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L351) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 6 条 · 协同职责核对](条文补录2801.lean#L169) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [8](武汉市养老服务条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L449) · [第 10 条 · 可选行为记录](条文补录9901.lean#L126) · [第 11 条 · 分句条件义务](条文补录601.lean#L313) · [第 12 条 · 阶段义务](条文补录501.lean#L145) · [第 13 条 · 支持事项](条文补录1501.lean#L152) · [第 14 条 · 并列行为核对](条文补录2301.lean#L166) · [第 15 条 · 层级履行核对](条文补录4701.lean#L118) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 18 条 · 义务](行为规范001.lean#L453) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 20 条 · 许可条件与方式](条文补录2101.lean#L90) · [第 21 条 · 义务](行为规范001.lean#L457) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 23 条 · 支持事项](条文补录1501.lean#L166) · [第 24 条 · 鼓励事项](条文补录1501.lean#L180) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 27 条 · 条件义务](条文补录401.lean#L327) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 29 条 · 鼓励事项](条文补录1501.lean#L194) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 31 条 · 支持事项](条文补录1501.lean#L208) · [第 32 条 · 支持事项](条文补录1501.lean#L222) · [第 33 条 · 义务](行为规范001.lean#L461) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 36 条 · 义务与禁止](条文补录601.lean#L326) · [第 37 条 · 义务](行为规范001.lean#L465) · [第 38 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 39 条 · 义务](行为规范001.lean#L469) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 41 条 · 义务](行为规范001.lean#L473) · [第 42 条 · 阶段义务](条文补录501.lean#L158) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 44 条 · 义务](行为规范001.lean#L477) · [第 45 条 · 鼓励事项](条文补录1501.lean#L236) · [第 46 条 · 义务](行为规范001.lean#L481) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 48 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 50 条 · 工作日数余量](条文补录001.lean#L834) · [第 51 条 · 义务](行为规范001.lean#L485) · [第 52 条 · 义务](行为规范001.lean#L489) · [第 53 条 · 义务](行为规范001.lean#L493) · [第 54 条 · 义务](行为规范001.lean#L497) · [第 55 条 · 义务](行为规范001.lean#L501) · [第 56 条 · 健全或完善事项](条文补录1601.lean#L181) · [第 57 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 58 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 59 条 · 并列三项任务](条文补录1101.lean#L143) · [60](武汉市养老服务条例.lean#L21) · [第 61 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 62 条 · 义务](行为规范001.lean#L505) · [第 63 条 · 并列两项任务](条文补录1101.lean#L156) · [第 64 条 · 支持事项](条文补录1501.lean#L250) · [第 65 条 · 加强工作](条文补录1701.lean#L155) · [第 66 条 · 并列两项任务](条文补录1101.lean#L169) · [第 67 条 · 义务](行为规范001.lean#L509) · [第 68 条 · 期限余量](数值规则.lean#L180) · [第 69 条 · 义务](行为规范001.lean#L513) · [第 70 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 71 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 72 条 · 并列义务](条文补录401.lean#L340) · [第 73 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 74 条 · 罚款区间](条文补录001.lean#L847) · [第 75 条 · 罚款区间](条文补录001.lean#L860) · [第 76 条 · 罚款区间](条文补录001.lean#L873) · [第 77 条 · 罚款区间](条文补录001.lean#L886) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 79 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 80 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 81 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 82 条 · 何时开始施行](条文补录001.lean#L899) |
| [武汉市区人民代表大会常务委员会街道工作委员会工作条例](原文/武汉市区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106) | 14 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [2](武汉市区人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L443) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 5 条 · 分项义务](条文补录301.lean#L466) · [第 6 条 · 逐年办理](条文补录1201.lean#L143) · [第 7 条 · 书面方式](条文补录1201.lean#L156) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L116) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [11](武汉市区人民代表大会常务委员会街道工作委员会工作条例.lean#L23) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 13 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 14 条 · 何时开始施行](条文补录001.lean#L958) |
| [武汉市历史文化风貌街区和优秀历史建筑保护条例](原文/武汉市历史文化风貌街区和优秀历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 规定要求核对](条文补录1401.lean#L143) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 并列行为核对](条文补录2301.lean#L180) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 直接负责事项](条文补录801.lean#L206) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L195) · [第 10 条 · 并列义务](条文补录401.lean#L379) · [第 11 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 12 条 · 会同分工核对](条文补录4401.lean#L12) · [第 13 条 · 择一事由的触发](条文补录12801.lean#L29) · [第 14 条 · 会同分工核对](条文补录4401.lean#L28) · [第 15 条 · 普遍禁止](条文补录701.lean#L92) · [第 16 条 · 分句条件义务](条文补录601.lean#L365) · [第 17 条 · 义务](行为规范001.lean#L562) · [第 18 条 · 并列行为核对](条文补录2301.lean#L194) · [第 19 条 · 义务](行为规范001.lean#L566) · [第 20 条 · 分项义务](条文补录301.lean#L487) · [第 21 条 · 义务](行为规范001.lean#L570) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 24 条 · 阶段义务](条文补录501.lean#L171) · [第 25 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 27 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 28 条 · 条件义务](条文补录401.lean#L392) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 30 条 · 规定要求核对](条文补录1401.lean#L169) · [第 31 条 · 制定编制主体](条文补录2201.lean#L129) · [第 32 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 33 条 · 义务](行为规范001.lean#L574) · [第 34 条 · 周期办理](条文补录1201.lean#L169) · [第 35 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 38 条 · 分句条件义务](条文补录601.lean#L378) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 41 条 · 阶段义务](条文补录501.lean#L184) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 43 条 · 禁止行为](条文补录001.lean#L971) · [第 44 条 · 期限余量](数值规则.lean#L222) · [第 45 条 · 义务](行为规范001.lean#L578) · [46](武汉市历史文化风貌街区和优秀历史建筑保护条例.lean#L11) · [第 47 条 · 分句条件义务](条文补录601.lean#L404) · [第 48 条 · 数量下限](条文补录101.lean#L175) · [第 49 条 · 罚款区间](条文补录001.lean#L990) · [第 50 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L83) · [第 51 条 · 罚款区间](条文补录001.lean#L1004) · [第 52 条 · 罚款区间](条文补录001.lean#L1017) · [第 53 条 · 罚款区间](条文补录001.lean#L1030) · [第 54 条 · 罚款区间](条文补录001.lean#L1044) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 56 条 · 释义的正向归入](条文补录21201.lean#L34) · [第 57 条 · 何时开始施行](条文补录14201.lean#L171) |
| [武汉市地质灾害防治和地质环境保护条例](原文/武汉市地质灾害防治和地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L524) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [5](武汉市地质灾害防治和地质环境保护条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L604) · [第 7 条 · 义务](行为规范001.lean#L608) · [第 8 条 · 组织开展活动](条文补录1701.lean#L168) · [第 9 条 · 义务与禁止](条文补录601.lean#L430) · [第 10 条 · 义务](行为规范001.lean#L612) · [第 11 条 · 规定要求核对](条文补录1401.lean#L182) · [第 12 条 · 义务](行为规范001.lean#L616) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 16 条 · 义务](行为规范001.lean#L620) · [第 17 条 · 义务](行为规范001.lean#L624) · [第 18 条 · 两项禁止](条文补录601.lean#L443) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 20 条 · 分句条件义务](条文补录601.lean#L456) · [第 21 条 · 条件义务](条文补录401.lean#L418) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L113) · [第 23 条 · 条件义务](条文补录401.lean#L431) · [第 24 条 · 义务](行为规范001.lean#L628) · [第 25 条 · 直接负责事项](条文补录801.lean#L236) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 28 条 · 条件义务](条文补录401.lean#L444) · [第 29 条 · 分句条件义务](条文补录601.lean#L469) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 31 条 · 义务](行为规范001.lean#L632) · [第 32 条 · 组织实施主体](条文补录2201.lean#L181) · [第 33 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 34 条 · 组织实施主体](条文补录2201.lean#L194) · [第 35 条 · 前件合读与选择办理](条文补录15301.lean#L335) · [第 36 条 · 义务](行为规范001.lean#L636) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 39 条 · 义务](行为规范001.lean#L640) · [第 40 条 · 义务](行为规范001.lean#L644) · [第 41 条 · 义务](行为规范001.lean#L648) · [第 42 条 · 义务](行为规范001.lean#L652) · [第 43 条 · 规定要求核对](条文补录1401.lean#L195) · [第 44 条 · 并列四项任务](条文补录1101.lean#L208) · [第 45 条 · 罚款上限](条文补录101.lean#L188) · [第 46 条 · 罚款区间](条文补录001.lean#L1093) · [第 47 条 · 罚款区间](条文补录001.lean#L1108) · [第 48 条 · 罚款区间](条文补录001.lean#L1122) · [第 49 条 · 罚款区间](条文补录001.lean#L1135) · [第 50 条 · 罚款区间](数值规则.lean#L253) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 53 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 54 条 · 何时开始施行](条文补录14201.lean#L199) |
| [武汉市宗教事务条例](原文/武汉市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 3 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 4 条 · 义务](行为规范001.lean#L874) · [第 5 条 · 同句分段核对义务与禁止](条文补录13001.lean#L48) · [第 6 条 · 原则适用核对](条文补录3801.lean#L124) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 8 条 · 协助职责核对](条文补录2801.lean#L299) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 11 条 · 条件义务](条文补录401.lean#L704) · [第 12 条 · 分句条件义务](条文补录601.lean#L690) · [第 13 条 · 分句条件义务](条文补录601.lean#L703) · [第 14 条 · 日数余量](条文补录001.lean#L1693) · [第 15 条 · 条件义务](条文补录401.lean#L717) · [第 16 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 17 条 · 分项义务](条文补录301.lean#L745) · [第 18 条 · 可选行为记录](条文补录9901.lean#L145) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 20 条 · 条件义务](条文补录401.lean#L730) · [第 21 条 · 期限余量](数值规则.lean#L384) · [第 22 条 · 日数余量](条文补录001.lean#L1706) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 24 条 · 可选事项正反记录核对](条文补录9701.lean#L372) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 27 条 · 分项义务](条文补录301.lean#L765) · [第 28 条 · 禁止](行为规范001.lean#L878) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [31](武汉市宗教事务条例.lean#L11) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 34 条 · 倍数罚款](条文补录101.lean#L308) · [第 35 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L28) · [第 36 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L102) · [第 37 条 · 倍数罚款](条文补录101.lean#L322) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 40 条 · 条件许可行为](条文补录901.lean#L389) · [第 41 条 · 何时开始施行](条文补录14201.lean#L339) |
| [武汉市实施《中华人民共和国中小企业促进法》办法](原文/武汉市实施《中华人民共和国中小企业促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84) | 29 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L138) · [第 2 条 · 层级职责核对](条文补录4701.lean#L268) · [第 3 条 · 义务](行为规范001.lean#L42) · [第 4 条 · 可选行为记录](条文补录9901.lean#L164) · [5](武汉市实施《中华人民共和国中小企业促进法》办法.lean#L11) · [第 6 条 · 层级履行核对](条文补录4701.lean#L283) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 9 条 · 义务](行为规范001.lean#L46) · [第 10 条 · 鼓励事项](条文补录1501.lean#L348) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L273) · [12](武汉市实施《中华人民共和国中小企业促进法》办法.lean#L23) · [第 13 条 · 可选办理方式](条文补录3101.lean#L180) · [第 14 条 · 可选行为记录](条文补录9901.lean#L183) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 16 条 · 公示公开要求](条文补录2401.lean#L89) · [第 17 条 · 条件义务](条文补录401.lean#L743) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 19 条 · 义务](行为规范001.lean#L50) · [第 20 条 · 义务](行为规范001.lean#L54) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 22 条 · 两项禁止](条文补录601.lean#L716) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 24 条 · 阶段义务](条文补录501.lean#L288) · [第 25 条 · 适用语境与行使权利](条文补录13801.lean#L164) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 28 条 · 义务](行为规范001.lean#L58) · [第 29 条 · 何时开始施行](条文补录14201.lean#L353) |
| [武汉市实施《中华人民共和国道路交通安全法》办法](原文/武汉市实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 5 条 · 职责分工事项](条文补录801.lean#L401) · [第 6 条 · 明示途径核对](条文补录2701.lean#L220) · [第 7 条 · 义务](行为规范001.lean#L912) · [第 8 条 · 主体许可行为](条文补录901.lean#L415) · [第 9 条 · 并列义务](条文补录401.lean#L808) · [第 10 条 · 阶段义务](条文补录501.lean#L327) · [第 11 条 · 及时办理](条文补录1201.lean#L299) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 13 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 14 条 · 条件禁止](条文补录401.lean#L821) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 16 条 · 数量下限](条文补录101.lean#L336) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 20 条 · 义务](行为规范001.lean#L916) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 22 条 · 阶段义务](条文补录501.lean#L340) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 24 条 · 普遍禁止](条文补录701.lean#L144) · [第 25 条 · 条件义务](条文补录401.lean#L834) · [第 26 条 · 提前量](条文补录101.lean#L349) · [第 27 条 · 阶段义务](条文补录501.lean#L353) · [第 28 条 · 擅自行为限制](条文补录1301.lean#L351) · [第 29 条 · 分项义务](条文补录301.lean#L820) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 31 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 32 条 · 阶段义务](条文补录501.lean#L366) · [第 33 条 · 义务](行为规范001.lean#L920) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 35 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L84) · [第 36 条 · 分句条件禁止](条文补录601.lean#L781) · [第 37 条 · 分句条件义务](条文补录601.lean#L794) · [38](武汉市实施《中华人民共和国道路交通安全法》办法.lean#L11) · [第 39 条 · 适用语境与禁止行为](条文补录13801.lean#L198) · [第 40 条 · 及时办理](条文补录1201.lean#L312) · [第 41 条 · 分项义务](条文补录301.lean#L839) · [第 42 条 · 会同办理](条文补录1201.lean#L325) · [第 43 条 · 年满周岁](条文补录101.lean#L361) · [第 44 条 · 分项禁止](条文补录301.lean#L859) · [第 45 条 · 禁止行为](条文补录001.lean#L1763) · [第 46 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 47 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 49 条 · 分项义务](条文补录301.lean#L880) · [第 50 条 · 条件许可行为](条文补录901.lean#L428) · [第 51 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [52](武汉市实施《中华人民共和国道路交通安全法》办法.lean#L36) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 54 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L155) · [第 55 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 56 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 57 条 · 任一情形](条文补录001.lean#L1780) · [第 58 条 · 任一情形](条文补录001.lean#L1796) · [第 59 条 · 任一情形](条文补录001.lean#L1812) · [第 60 条 · 任一情形](条文补录001.lean#L1828) · [第 61 条 · 列举情形之一](条文补录301.lean#L899) · [第 62 条 · 数量下限](条文补录101.lean#L382) · [第 63 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L173) · [第 64 条 · 罚款区间](条文补录001.lean#L1845) · [第 65 条 · 罚款区间](条文补录001.lean#L1859) · [第 66 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 67 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 68 条 · 罚款区间](数值规则.lean#L411) · [第 69 条 · 责令事项核对](条文补录2601.lean#L54) · [第 70 条 · 罚款区间](条文补录001.lean#L1877) · [第 71 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 72 条 · 罚款区间](条文补录001.lean#L1892) · [第 73 条 · 罚款区间](条文补录001.lean#L1909) · [第 74 条 · 任一情形](条文补录001.lean#L1922) · [第 75 条 · 条件许可行为](条文补录901.lean#L441) · [第 76 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 77 条 · 释义的正向归入](条文补录21201.lean#L56) · [第 78 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 79 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 80 条 · 何时开始施行](条文补录14201.lean#L395) |
| [武汉市客运出租汽车管理条例](原文/武汉市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L923) · [第 3 条 · 适应关系核对](条文补录2701.lean#L233) · [第 4 条 · 并列原则核对](条文补录1401.lean#L325) · [第 5 条 · 鼓励事项](条文补录1501.lean#L502) · [第 6 条 · 义务](行为规范001.lean#L927) · [第 7 条 · 分工和事项分别核对](条文补录14806.lean#L10) · [第 8 条 · 阶段义务](条文补录501.lean#L379) · [第 9 条 · 义务](行为规范001.lean#L931) · [第 10 条 · 规划方案核对](条文补录1401.lean#L338) · [第 11 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 12 条 · 分项义务](条文补录301.lean#L940) · [第 13 条 · 全部条件](条文补录001.lean#L1943) · [第 14 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L120) · [第 15 条 · 日数余量](条文补录001.lean#L1963) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 17 条 · 数量上限](条文补录101.lean#L393) · [第 18 条 · 日数余量](条文补录001.lean#L1976) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 20 条 · 日数余量](条文补录001.lean#L1991) · [第 21 条 · 日数余量](条文补录001.lean#L2010) · [22](武汉市客运出租汽车管理条例.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L935) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 25 条 · 日数余量](条文补录001.lean#L2028) · [第 26 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 27 条 · 分项义务](条文补录301.lean#L962) · [第 28 条 · 分项义务](条文补录301.lean#L985) · [第 29 条 · 义务限定核对·接收方](条文补录10001.lean#L75) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 31 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 32 条 · 分项义务](条文补录301.lean#L1007) · [第 33 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 34 条 · 任一情形](条文补录001.lean#L2047) · [第 35 条 · 提前量](条文补录101.lean#L406) · [第 36 条 · 分项义务](条文补录301.lean#L1027) · [第 37 条 · 两项禁止](条文补录601.lean#L807) · [第 38 条 · 义务](行为规范001.lean#L939) · [第 39 条 · 义务](行为规范001.lean#L943) · [第 40 条 · 办理管理主体](条文补录2201.lean#L428) · [第 41 条 · 日数余量](条文补录001.lean#L2064) · [第 42 条 · 义务](行为规范001.lean#L947) · [第 43 条 · 义务](行为规范001.lean#L951) · [第 44 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 45 条 · 义务](行为规范001.lean#L955) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 47 条 · 期限余量](数值规则.lean#L424) · [第 48 条 · 法律法规转致](条文补录1001.lean#L481) · [第 49 条 · 罚款区间](条文补录001.lean#L2077) · [第 50 条 · 任一情形](条文补录001.lean#L2093) · [第 51 条 · 任一情形](条文补录001.lean#L2110) · [第 52 条 · 罚款区间](条文补录001.lean#L2127) · [第 53 条 · 任一情形](条文补录001.lean#L2140) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 55 条 · 罚款区间](条文补录001.lean#L2158) · [第 56 条 · 罚款区间](条文补录001.lean#L2171) · [第 57 条 · 任一情形](条文补录001.lean#L2188) · [第 58 条 · 任一情形](条文补录001.lean#L2207) · [第 59 条 · 任一情形](条文补录001.lean#L2223) · [第 60 条 · 罚款区间](条文补录001.lean#L2240) · [第 61 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 62 条 · 罚款区间](条文补录001.lean#L2261) · [第 63 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 64 条 · 分项释义同一对象核对](条文补录9201.lean#L86) · [第 65 条 · 何时开始施行](条文补录14201.lean#L409) |
| [武汉市少数民族权益保障条例](原文/武汉市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L1047) · [第 3 条 · 两项禁止](条文补录601.lean#L820) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 5 条 · 职责分工事项](条文补录801.lean#L416) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 8 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [9](武汉市少数民族权益保障条例.lean#L11) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 11 条 · 权利和义务分句分别核对](条文补录10301.lean#L124) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 14 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L12) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 16 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 21 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L48) · [第 22 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 24 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 27 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 28 条 · 事项及完整规范内容核对·禁止行为](条文补录15201.lean#L11) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 30 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L147) · [第 31 条 · 禁止行为与对象同案核对](条文补录7601.lean#L316) · [第 32 条 · 罚款区间](数值规则.lean#L437) · [第 33 条 · 司法机关追究分支](条文补录1001.lean#L494) · [第 34 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L164) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 36 条 · 何时开始施行](条文补录14201.lean#L423) |
| [武汉市工会审计条例](原文/武汉市工会审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 7 条 · 义务限定核对·所涉对象](条文补录10001.lean#L96) · [第 8 条 · 数量下限](条文补录101.lean#L424) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 10 条 · 数量下限](条文补录101.lean#L439) · [第 11 条 · 义务](行为规范001.lean#L962) · [第 12 条 · 完整引文语境下的选择办理](条文补录17801.lean#L65) · [第 13 条 · 义务](行为规范001.lean#L966) · [第 14 条 · 禁止](行为规范001.lean#L970) · [第 15 条 · 支持职责核对](条文补录2801.lean#L338) · [16](武汉市工会审计条例.lean#L11) · [17](武汉市工会审计条例.lean#L25) · [18](武汉市工会审计条例.lean#L39) · [19](武汉市工会审计条例.lean#L53) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 21 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 22 条 · 列明范围的单向归入](条文补录19401.lean#L30) · [23](武汉市工会审计条例.lean#L68) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 25 条 · 逐年办理](条文补录1201.lean#L338) · [第 26 条 · 可选行为记录](条文补录9901.lean#L202) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 28 条 · 并列义务](条文补录401.lean#L847) · [第 29 条 · 文书及材料核对](条文补录3001.lean#L64) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 32 条 · 报告报送要求](条文补录2401.lean#L102) · [第 33 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 34 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 35 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 37 条 · 日数余量](条文补录001.lean#L2274) · [第 38 条 · 日数余量](条文补录001.lean#L2288) · [第 39 条 · 期限余量](数值规则.lean#L452) · [第 40 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L48) · [第 41 条 · 日数余量](条文补录001.lean#L2302) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 43 条 · 并列行为核对](条文补录2301.lean#L334) · [第 44 条 · 阶段义务](条文补录501.lean#L392) · [第 45 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 46 条 · 任一情形](条文补录001.lean#L2315) · [第 47 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 48 条 · 何时开始施行](条文补录14201.lean#L440) |
| [武汉市建筑节能与新型墙体材料应用管理条例](原文/武汉市建筑节能与新型墙体材料应用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录301.lean#L1063) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 义务](行为规范001.lean#L76) · [第 6 条 · 标准规范核对](条文补录1401.lean#L416) · [第 7 条 · 办理管理主体](条文补录2201.lean#L467) · [第 8 条 · 义务](行为规范001.lean#L80) · [第 9 条 · 及时办理](条文补录1201.lean#L377) · [第 10 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 12 条 · 鼓励事项](条文补录1501.lean#L530) · [第 13 条 · 阶段义务](条文补录501.lean#L431) · [第 14 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 16 条 · 义务](行为规范001.lean#L84) · [第 17 条 · 阶段义务](条文补录501.lean#L444) · [第 18 条 · 义务与禁止](条文补录601.lean#L924) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L286) · [第 20 条 · 义务](行为规范001.lean#L88) · [第 21 条 · 义务](行为规范001.lean#L92) · [第 22 条 · 登记备案要求](条文补录2401.lean#L128) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 24 条 · 阶段义务](条文补录501.lean#L457) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 26 条 · 制定编制主体](条文补录2201.lean#L480) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 28 条 · 按参照援引核对办理](条文补录9401.lean#L221) · [第 29 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 30 条 · 条件义务](条文补录401.lean#L899) · [第 31 条 · 鼓励事项](条文补录1501.lean#L544) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L416) · [33](武汉市建筑节能与新型墙体材料应用管理条例.lean#L11) · [第 34 条 · 倍数罚款](条文补录101.lean#L467) · [第 35 条 · 倍数罚款](条文补录101.lean#L481) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 37 条 · 司法机关追究分支](条文补录1001.lean#L533) · [第 38 条 · 何时开始施行](条文补录14201.lean#L482) |
| [武汉市技术市场条例](原文/武汉市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L282) · [3](武汉市技术市场条例.lean#L11) · [第 4 条 · 层级履行核对](条文补录4701.lean#L373) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 6 条 · 首项明确行为的选择办理](条文补录18401.lean#L130) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 8 条 · 办理程度核对](条文补录2501.lean#L312) · [第 9 条 · 禁止行为](条文补录002.lean#L144) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 11 条 · 条件义务](条文补录401.lean#L977) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 13 条 · 义务限定核对·处置对象](条文补录10001.lean#L138) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 17 条 · 层级履行核对](条文补录4701.lean#L388) · [第 18 条 · 支持职责核对](条文补录2801.lean#L429) · [第 19 条 · 义务](行为规范001.lean#L1143) · [第 20 条 · 义务](行为规范001.lean#L1147) · [第 21 条 · 条件许可行为](条文补录901.lean#L493) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L297) · [第 23 条 · 比例下限](条文补录101.lean#L509) · [第 24 条 · 另有规定转致核对](条文补录3301.lean#L180) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L278) · [第 27 条 · 义务](行为规范001.lean#L1151) · [第 28 条 · 禁止行为](条文补录002.lean#L162) · [第 29 条 · 义务](行为规范001.lean#L1155) · [第 30 条 · 期限余量](数值规则.lean#L531) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L292) · [第 34 条 · 条件许可行为](条文补录901.lean#L506) · [第 35 条 · 何时开始施行](条文补录14201.lean#L524) |
| [武汉市控制吸烟条例](原文/武汉市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L1268) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L698) · [第 6 条 · 奖励适用对象核对](条文补录4801.lean#L72) · [第 7 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [第 8 条 · 层级权限核对](条文补录14808.lean#L13) · [第 9 条 · 分项义务](条文补录301.lean#L1284) · [第 10 条 · 将字限定与同案行为核对](条文补录8101.lean#L191) · [第 11 条 · 分项义务](条文补录301.lean#L1304) · [第 12 条 · 按条内指引核对完整前件与行权分支](条文补录18501.lean#L45) · [第 13 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 14 条 · 分句条件义务](条文补录601.lean#L1015) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 17 条 · 鼓励事项](条文补录1501.lean#L712) · [第 18 条 · 组织开展活动](条文补录1701.lean#L337) · [第 19 条 · 义务](行为规范001.lean#L1162) · [第 20 条 · 义务](行为规范001.lean#L1166) · [第 21 条 · 结合特定情况办理](条文补录1801.lean#L311) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 25 条 · 周期办理](条文补录1201.lean#L416) · [第 26 条 · 指定主体实际经办的核对](条文补录14811.lean#L10) · [第 27 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L66) · [28](武汉市控制吸烟条例.lean#L11) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L194) · [第 30 条 · 罚款区间](条文补录002.lean#L181) · [第 31 条 · 罚款区间](条文补录002.lean#L194) · [第 32 条 · 罚款区间](数值规则.lean#L545) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L198) · [第 34 条 · 追责前提及认定核对](条文补录13701.lean#L191) · [第 35 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 36 条 · 何时开始施行](条文补录002.lean#L207) |
| [武汉市控制和查处违法建设条例](原文/武汉市控制和查处违法建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L1324) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L558) · [第 7 条 · 职责分工事项](条文补录801.lean#L566) · [8](武汉市控制和查处违法建设条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L1173) · [第 10 条 · 义务](行为规范001.lean#L1177) · [第 11 条 · 并列行为核对](条文补录2301.lean#L404) · [第 12 条 · 并列义务](条文补录401.lean#L990) · [第 13 条 · 完整前件与排除分支](条文补录13201.lean#L79) · [第 14 条 · 分项义务](条文补录301.lean#L1340) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L1028) · [第 16 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 18 条 · 责令事项及前提核对](条文补录13701.lean#L209) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 20 条 · 数量下限](条文补录101.lean#L524) · [第 21 条 · 条件义务](条文补录401.lean#L1003) · [第 22 条 · 明示途径核对](条文补录2701.lean#L246) · [第 23 条 · 条件义务](条文补录401.lean#L1016) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 26 条 · 层级履行核对](条文补录4701.lean#L403) · [第 27 条 · 义务](行为规范001.lean#L1181) · [第 28 条 · 任一情形](条文补录002.lean#L220) · [第 29 条 · 罚款区间](数值规则.lean#L559) · [第 30 条 · 罚款区间](条文补录002.lean#L238) · [第 31 条 · 完整前件与应办分支](条文补录13201.lean#L96) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L338) · [34](武汉市控制和查处违法建设条例.lean#L21) · [第 35 条 · 何时开始施行](条文补录002.lean#L252) |
| [武汉市推进科技创新中心建设条例](原文/武汉市推进科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1360) · [3](武汉市推进科技创新中心建设条例.lean#L11) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 5 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 职责分工事项](条文补录801.lean#L581) · [第 7 条 · 层级履行核对](条文补录4701.lean#L418) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L86) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 10 条 · 义务](行为规范002.lean#L16) · [11](武汉市推进科技创新中心建设条例.lean#L26) · [第 12 条 · 义务](行为规范002.lean#L20) · [第 13 条 · 条件许可行为](条文补录901.lean#L519) · [第 14 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 16 条 · 主体许可行为](条文补录901.lean#L532) · [第 17 条 · 并列三项任务](条文补录1101.lean#L429) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L335) · [19](武汉市推进科技创新中心建设条例.lean#L54) · [第 20 条 · 逐项权利行使核对](条文补录7901.lean#L66) · [第 21 条 · 支持事项](条文补录1501.lean#L726) · [第 22 条 · 义务](行为规范002.lean#L24) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 24 条 · 会同办理](条文补录1201.lean#L429) · [第 25 条 · 并列两项任务](条文补录1101.lean#L442) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L623) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 30 条 · 鼓励事项](条文补录1501.lean#L740) · [第 31 条 · 并列五项任务](条文补录1101.lean#L455) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 33 条 · 数量下限](条文补录101.lean#L535) · [第 34 条 · 并列三项任务](条文补录1101.lean#L468) · [第 35 条 · 并列六项任务](条文补录1101.lean#L481) · [第 36 条 · 并列三项任务](条文补录1101.lean#L494) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 39 条 · 并列两项任务](条文补录1101.lean#L507) · [第 40 条 · 健全或完善事项](条文补录1601.lean#L571) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 42 条 · 支持事项](条文补录1501.lean#L754) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 45 条 · 并列两项任务](条文补录1101.lean#L520) · [第 46 条 · 并列两项任务](条文补录1101.lean#L533) · [第 47 条 · 并列三项任务](条文补录1101.lean#L546) · [第 48 条 · 鼓励事项](条文补录1501.lean#L768) · [第 49 条 · 加强工作](条文补录1701.lean#L350) · [第 50 条 · 依指定依据办理](条文补录1201.lean#L442) · [第 51 条 · 并列两项任务](条文补录1101.lean#L559) · [第 52 条 · 并列两项任务](条文补录1101.lean#L572) · [第 53 条 · 制度建立和完善分项核对](条文补录7201.lean#L116) · [第 54 条 · 义务](行为规范002.lean#L28) · [第 55 条 · 并列两项任务](条文补录1101.lean#L585) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 57 条 · 何时开始施行](条文补录002.lean#L265) |
| [武汉市既有住宅加装电梯条例](原文/武汉市既有住宅加装电梯条例.md) | [法源](https://zgj.wuhan.gov.cn/xxgk/zcfgyjd_1/qtzdgkwj/202601/t20260126_2718333.shtml) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L35) · [第 2 条 · 地域和管理活动扩展核对](条文补录48101.lean#L61) · [第 3 条 · 原则适用核对](条文补录48101.lean#L87) · [第 4 条 · 村居委员会职责](条文补录48101.lean#L114) · [第 5 条 · 直接负责事项](条文补录48101.lean#L150) · [第 6 条 · 村居委员会职责](条文补录48101.lean#L127) · [7](武汉市既有住宅加装电梯条例.lean#L15) · [第 8 条 · 可选行为及其限定核对](条文补录48101.lean#L176) · [第 9 条 · 工作日数余量](条文补录48101.lean#L204) · [第 10 条 · 按条内指引核对完整前件与应办分支](条文补录48101.lean#L258) · [第 11 条 · 两条可选路径核对](条文补录48101.lean#L285) · [第 12 条 · 规定要求核对](条文补录48101.lean#L311) · [第 13 条 · 工作日数余量](条文补录48101.lean#L218) · [第 14 条 · 引导职责核对](条文补录48101.lean#L336) · [第 15 条 · 工作日数余量](条文补录48101.lean#L233) · [第 16 条 · 并列行为核对](条文补录48101.lean#L360) · [第 17 条 · 并列义务](条文补录48101.lean#L416) · [第 18 条 · 加强工作](条文补录48101.lean#L440) · [第 19 条 · 同一记录办理事项核对](条文补录48101.lean#L463) · [第 20 条 · 并列行为核对](条文补录48101.lean#L374) · [第 21 条 · 同案两步履行核对](条文补录48101.lean#L488) · [第 22 条 · 条件下的两项义务](条文补录48101.lean#L516) · [第 23 条 · 依法办理主体核对](条文补录48101.lean#L540) · [第 24 条 · 行动与明示依据核对](条文补录48101.lean#L580) · [第 25 条 · 建立或设立事项](条文补录48101.lean#L604) · [第 26 条 · 并列行为核对](条文补录48101.lean#L388) · [第 27 条 · 并列公开核对](条文补录48101.lean#L628) · [第 28 条 · 并列三项任务](条文补录48101.lean#L654) · [第 29 条 · 鼓励事项](条文补录48101.lean#L678) · [第 30 条 · 鼓励事项](条文补录48101.lean#L692) · [第 31 条 · 依法办理主体核对](条文补录48101.lean#L554) · [第 32 条 · 刑事责任分支](条文补录48101.lean#L718) · [第 33 条 · 刑事责任分支](条文补录48101.lean#L731) · [第 34 条 · 已有规定转致核对](条文补录48101.lean#L755) · [第 35 条 · 何时开始施行](条文补录48101.lean#L781) |
| [武汉市机关、团体、企业、事业单位治安保卫工作条例](原文/武汉市机关、团体、企业、事业单位治安保卫工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370) | 22 | [1](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L11) · [2](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L21) · [3](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L32) · [第 4 条 · 义务](行为规范002.lean#L237) · [5](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L42) · [第 6 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L30) · [7](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L60) · [第 8 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 9 条 · 主体许可行为](条文补录901.lean#L636) · [第 10 条 · 义务](行为规范002.lean#L241) · [11](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L71) · [12](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L82) · [第 13 条 · 条件许可行为](条文补录901.lean#L649) · [第 14 条 · 义务](行为规范002.lean#L245) · [15](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L92) · [16](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L102) · [17](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L119) · [第 18 条 · 罚款区间](数值规则.lean#L645) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 20 条 · 条件许可行为](条文补录901.lean#L662) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L728) · [22](武汉市机关、团体、企业、事业单位治安保卫工作条例.lean#L129) |
| [武汉市档案管理条例](原文/武汉市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L282) · [2](武汉市档案管理条例.lean#L69) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L156) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L174) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 6 条 · 决定审批主体](条文补录2201.lean#L558) · [7](武汉市档案管理条例.lean#L11) · [第 8 条 · 单位和所属人员的关联身份](条文补录31801.lean#L23) · [第 9 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L192) · [第 10 条 · 并列禁止记录核对](条文补录10101.lean#L92) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L356) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L102) · [第 13 条 · 两处明示条件及对应事项核对](条文补录14804.lean#L12) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [15](武汉市档案管理条例.lean#L83) · [第 16 条 · 单独分句中的行使权利](条文补录16401.lean#L173) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 18 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L210) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [21](武汉市档案管理条例.lean#L31) · [第 22 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L284) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L114) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 25 条 · 处理依据转引核对](条文补录13701.lean#L263) · [第 26 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L266) · [第 27 条 · 何时开始施行](条文补录14201.lean#L639) |
| [武汉市水上治安管理条例](原文/武汉市水上治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 分项义务](条文补录301.lean#L1519) · [第 4 条 · 义务](行为规范002.lean#L317) · [5](武汉市水上治安管理条例.lean#L11) · [第 6 条 · 期限余量](数值规则.lean#L684) · [第 7 条 · 年满周岁](条文补录101.lean#L635) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 10 条 · 日数余量](条文补录002.lean#L569) · [11](武汉市水上治安管理条例.lean#L26) · [第 12 条 · 日数余量](条文补录002.lean#L583) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L220) · [第 15 条 · 分句前提与独立义务核查](条文补录19701.lean#L96) · [第 16 条 · 及时办理](条文补录1201.lean#L611) · [第 17 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L78) · [第 18 条 · 分项禁止](条文补录301.lean#L1541) · [19](武汉市水上治安管理条例.lean#L49) · [第 20 条 · 任一情形](条文补录002.lean#L596) · [第 21 条 · 加强工作](条文补录1701.lean#L428) · [第 22 条 · 任一情形](条文补录002.lean#L614) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 24 条 · 条件许可行为](条文补录901.lean#L714) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 26 条 · 何时开始施行](条文补录14401.lean#L28) |
| [武汉市水土保持条例](原文/武汉市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8) | 32 | [1](武汉市水土保持条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1562) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L753) · [第 4 条 · 职责分工事项](条文补录801.lean#L671) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 6 条 · 义务](行为规范002.lean#L324) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 8 条 · 明示途径核对](条文补录2701.lean#L298) · [9](武汉市水土保持条例.lean#L23) · [第 10 条 · 分句条件义务](条文补录601.lean#L1171) · [第 11 条 · 单独分句中的禁止行为](条文补录16401.lean#L191) · [第 12 条 · 并列行为核对](条文补录2301.lean#L474) · [第 13 条 · 阶段义务](条文补录501.lean#L548) · [第 14 条 · 义务](行为规范002.lean#L328) · [第 15 条 · 明示途径核对](条文补录2701.lean#L311) · [16](武汉市水土保持条例.lean#L35) · [17](武汉市水土保持条例.lean#L47) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 19 条 · 条件义务](条文补录401.lean#L1133) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 21 条 · 条件义务](条文补录401.lean#L1146) · [第 22 条 · 义务](行为规范002.lean#L332) · [第 23 条 · 并列三项任务](条文补录1101.lean#L741) · [第 24 条 · 并列时效核对](条文补录2301.lean#L488) · [第 25 条 · 义务](行为规范002.lean#L336) · [第 26 条 · 义务](行为规范002.lean#L340) · [第 27 条 · 罚款区间](数值规则.lean#L700) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 29 条 · 处罚条件及认定核对](条文补录13701.lean#L281) · [第 30 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 32 条 · 何时开始施行](条文补录14201.lean#L687) |
| [武汉市法律援助条例](原文/武汉市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 4 条 · 并列三项任务](条文补录1101.lean#L832) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 6 条 · 奖励适用对象核对](条文补录4801.lean#L132) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [9](武汉市法律援助条例.lean#L11) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 12 条 · 任一情形](条文补录002.lean#L723) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L637) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 15 条 · 登记备案要求](条文补录2401.lean#L167) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 17 条 · 任一情形](条文补录002.lean#L739) · [第 18 条 · 义务](行为规范002.lean#L417) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 20 条 · 任一情形](条文补录002.lean#L756) · [第 21 条 · 工作日数余量](条文补录002.lean#L771) · [第 22 条 · 日数余量](条文补录002.lean#L785) · [第 23 条 · 条件许可行为](条文补录901.lean#L727) · [第 24 条 · 期限余量](数值规则.lean#L742) · [第 25 条 · 条件义务](条文补录401.lean#L1198) · [第 26 条 · 分句条件义务](条文补录601.lean#L1236) · [第 27 条 · 分项禁止](条文补录301.lean#L1612) · [第 28 条 · 任一情形](条文补录002.lean#L798) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 30 条 · 条件义务](条文补录401.lean#L1211) · [第 31 条 · 义务](行为规范002.lean#L421) · [第 32 条 · 完整前件与指定办理分支](条文补录13201.lean#L113) · [第 33 条 · 明示前提的承办核对](条文补录10601.lean#L131) · [第 34 条 · 条件义务](条文补录401.lean#L1224) · [第 35 条 · 分句条件义务](条文补录601.lean#L1249) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L152) · [第 37 条 · 何时开始施行](条文补录14201.lean#L715) |
| [武汉市湖泊保护条例](原文/武汉市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L250) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L792) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L287) · [第 5 条 · 直接负责事项](条文补录801.lean#L746) · [第 6 条 · 义务](行为规范002.lean#L459) · [第 7 条 · 义务](行为规范002.lean#L463) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 9 条 · 义务](行为规范002.lean#L467) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 12 条 · 阶段义务](条文补录501.lean#L600) · [第 13 条 · 及时办理](条文补录1201.lean#L663) · [第 14 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 15 条 · 义务](行为规范002.lean#L471) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L663) · [17](武汉市湖泊保护条例.lean#L11) · [第 18 条 · 单独分句中的禁止行为](条文补录16401.lean#L209) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 20 条 · 层级履行核对](条文补录4701.lean#L583) · [第 21 条 · 义务](行为规范002.lean#L475) · [第 22 条 · 义务](行为规范002.lean#L479) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 25 条 · 义务](行为规范002.lean#L483) · [第 26 条 · 主体权利行使](条文补录901.lean#L740) · [第 27 条 · 依法许可事项核对](条文补录5501.lean#L96) · [第 28 条 · 罚款区间](条文补录002.lean#L850) · [第 29 条 · 罚款区间](条文补录002.lean#L866) · [第 30 条 · 罚款区间](条文补录002.lean#L879) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L299) · [第 32 条 · 罚款区间](数值规则.lean#L769) · [第 33 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L283) · [第 35 条 · 责令事项及前提核对](条文补录13701.lean#L317) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 37 条 · 列举行为处分核对](条文补录3401.lean#L166) · [第 38 条 · 何时开始施行](条文补录14201.lean#L743) |
| [武汉市燃放烟花爆竹安全管理规定](原文/武汉市燃放烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b) | 14 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 3 条 · 特定人义务与承担记录](条文补录21401.lean#L43) · [4](武汉市燃放烟花爆竹安全管理规定.lean#L11) · [第 5 条 · 明示条件下不受特定限制](条文补录23201.lean#L29) · [第 6 条 · 并列义务](条文补录401.lean#L1276) · [7](武汉市燃放烟花爆竹安全管理规定.lean#L35) · [第 8 条 · 罚款区间](数值规则.lean#L782) · [9](武汉市燃放烟花爆竹安全管理规定.lean#L59) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 11 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [12](武汉市燃放烟花爆竹安全管理规定.lean#L85) · [第 13 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 14 条 · 何时开始施行](条文补录14401.lean#L42) |
| [武汉市献血条例](原文/武汉市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [2](武汉市献血条例.lean#L11) · [第 3 条 · 可选决策程序](条文补录3101.lean#L320) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [6](武汉市献血条例.lean#L25) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L455) · [第 8 条 · 义务](行为规范002.lean#L548) · [9](武汉市献血条例.lean#L39) · [10](武汉市献血条例.lean#L50) · [第 11 条 · 义务](行为规范002.lean#L552) · [第 12 条 · 义务](行为规范002.lean#L556) · [第 13 条 · 如实提供](条文补录1201.lean#L702) · [第 14 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L9) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 17 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L60) · [第 18 条 · 社会公开](条文补录1201.lean#L715) · [第 19 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L317) · [第 20 条 · 规定要求核对](条文补录1401.lean#L624) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L728) · [22](武汉市献血条例.lean#L111) · [第 23 条 · 义务](行为规范002.lean#L560) · [第 24 条 · 义务](行为规范002.lean#L564) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 26 条 · 义务](行为规范002.lean#L568) · [第 27 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L84) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 29 条 · 同句分段核对义务与可选行为](条文补录14813.lean#L12) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [31](武汉市献血条例.lean#L61) · [32](武汉市献血条例.lean#L89) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 36 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 37 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 38 条 · 何时开始施行](条文补录002.lean#L1262) |
| [武汉市知识产权促进和保护条例](原文/武汉市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域和事项](条文补录301.lean#L1922) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L585) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 5 条 · 义务](行为规范002.lean#L575) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L1062) · [7](武汉市知识产权促进和保护条例.lean#L11) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1076) · [第 9 条 · 加强工作](条文补录1701.lean#L545) · [第 10 条 · 义务](行为规范002.lean#L579) · [第 11 条 · 义务](行为规范002.lean#L583) · [第 12 条 · 义务](行为规范002.lean#L587) · [第 13 条 · 义务](行为规范002.lean#L591) · [第 14 条 · 义务](行为规范002.lean#L595) · [第 15 条 · 义务](行为规范002.lean#L599) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 17 条 · 会同办理](条文补录1201.lean#L741) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1040) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L1090) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L417) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L1104) · [第 22 条 · 可选办理方式](条文补录3101.lean#L334) · [第 23 条 · 另有规定转致核对](条文补录3301.lean#L278) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 25 条 · 义务](行为规范002.lean#L603) · [第 26 条 · 制度建设动作核对](条文补录7201.lean#L191) · [第 27 条 · 义务](行为规范002.lean#L607) · [第 28 条 · 义务](行为规范002.lean#L611) · [第 29 条 · 义务](行为规范002.lean#L615) · [第 30 条 · 可选行为逐份记录核对](条文补录9101.lean#L444) · [第 31 条 · 义务](行为规范002.lean#L619) · [第 32 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 33 条 · 加强工作](条文补录1701.lean#L558) · [第 34 条 · 义务](行为规范002.lean#L623) · [第 35 条 · 义务](行为规范002.lean#L627) · [第 36 条 · 并列行动分别核对](条文补录6001.lean#L235) · [第 37 条 · 义务](行为规范002.lean#L631) · [第 38 条 · 义务](行为规范002.lean#L635) · [第 39 条 · 法律法规转致](条文补录1001.lean#L884) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 41 条 · 义务与禁止](条文补录601.lean#L1496) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L896) · [第 43 条 · 义务](行为规范002.lean#L639) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L909) · [第 45 条 · 逐项权限核对](条文补录4301.lean#L108) · [第 46 条 · 禁止行为](条文补录002.lean#L1275) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 48 条 · 层级履行核对](条文补录4701.lean#L643) · [第 49 条 · 可选手段及所属事项核对](条文补录9001.lean#L56) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 51 条 · 义务](行为规范002.lean#L643) · [第 52 条 · 分项释义同一对象核对](条文补录9201.lean#L146) · [53](施行日期.lean#L1) |
| [武汉市禁止生产销售使用含磷洗涤用品规定](原文/武汉市禁止生产销售使用含磷洗涤用品规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 4 条 · 义务和禁令分句分别核对](条文补录10301.lean#L204) · [第 5 条 · 直接负责事项](条文补录801.lean#L806) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [8](武汉市禁止生产销售使用含磷洗涤用品规定.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L650) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 11 条 · 主体权利行使](条文补录901.lean#L805) · [第 12 条 · 责令事项及前提核对](条文补录13701.lean#L335) · [第 13 条 · 罚款区间](条文补录002.lean#L1294) · [第 14 条 · 罚款区间](数值规则.lean#L823) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 16 条 · 条内完整释义与用语一致性](条文补录19401.lean#L114) · [第 17 条 · 何时开始施行](条文补录002.lean#L1307) |
| [武汉市禁毒条例](原文/武汉市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a) | 58 | [1](武汉市禁毒条例.lean#L11) · [2](武汉市禁毒条例.lean#L23) · [第 3 条 · 地域和事项](条文补录301.lean#L1938) · [4](武汉市禁毒条例.lean#L36) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 6 条 · 分项义务](条文补录301.lean#L1954) · [7](武汉市禁毒条例.lean#L48) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 10 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [11](武汉市禁毒条例.lean#L70) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 13 条 · 义务](行为规范002.lean#L657) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L922) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 17 条 · 在字限定与同案行为核对](条文补录8101.lean#L236) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L251) · [19](武汉市禁毒条例.lean#L82) · [第 20 条 · 数量下限](条文补录101.lean#L715) · [21](武汉市禁毒条例.lean#L94) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [24](武汉市禁毒条例.lean#L106) · [第 25 条 · 义务](行为规范002.lean#L661) · [26](武汉市禁毒条例.lean#L215) · [第 27 条 · 工作日数余量](条文补录002.lean#L1320) · [28](武汉市禁毒条例.lean#L118) · [29](武汉市禁毒条例.lean#L130) · [第 30 条 · 禁止](行为规范002.lean#L665) · [第 31 条 · 义务](行为规范002.lean#L669) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 33 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 34 条 · 主体许可行为](条文补录901.lean#L818) · [35](武汉市禁毒条例.lean#L144) · [第 36 条 · 条件许可行为](条文补录901.lean#L831) · [37](武汉市禁毒条例.lean#L228) · [第 38 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 39 条 · 义务](行为规范002.lean#L673) · [第 40 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 41 条 · 期限余量](数值规则.lean#L836) · [第 42 条 · 日数余量](条文补录002.lean#L1333) · [第 43 条 · 并列义务](条文补录401.lean#L1380) · [第 44 条 · 并列行为核对](条文补录2301.lean#L544) · [第 45 条 · 并列三项任务](条文补录1101.lean#L1053) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [47](武汉市禁毒条例.lean#L156) · [第 48 条 · 责任转致核对](条文补录3301.lean#L292) · [第 49 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [50](武汉市禁毒条例.lean#L168) · [51](武汉市禁毒条例.lean#L180) · [第 52 条 · 罚款区间](条文补录002.lean#L1349) · [第 53 条 · 罚款区间](条文补录002.lean#L1362) · [第 54 条 · 罚款区间](条文补录002.lean#L1375) · [第 55 条 · 罚款区间](条文补录002.lean#L1388) · [第 56 条 · 首项核对列明范围](条文补录17501.lean#L180) · [57](武汉市禁毒条例.lean#L193) · [第 58 条 · 何时开始施行](条文补录002.lean#L1402) |
| [武汉市蔬菜农药残留监督管理条例](原文/武汉市蔬菜农药残留监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6) | 21 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 标准规范核对](条文补录1401.lean#L637) · [第 3 条 · 直接负责事项](条文补录801.lean#L851) · [第 4 条 · 义务](行为规范002.lean#L765) · [第 5 条 · 义务](行为规范002.lean#L769) · [第 6 条 · 义务](行为规范002.lean#L773) · [第 7 条 · 义务](行为规范002.lean#L777) · [8](武汉市蔬菜农药残留监督管理条例.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L781) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 11 条 · 条件禁止](条文补录401.lean#L1432) · [第 12 条 · 如实提供](条文补录1201.lean#L793) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 14 条 · 期限余量](数值规则.lean#L869) · [第 15 条 · 周期办理](条文补录1201.lean#L806) · [第 16 条 · 分句条件义务](条文补录601.lean#L1548) · [第 17 条 · 罚款区间](条文补录002.lean#L1443) · [第 18 条 · 罚款区间](条文补录002.lean#L1464) · [第 19 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 21 条 · 何时开始施行](条文补录14401.lean#L59) |
| [武汉市街道办事处条例](原文/武汉市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [2](武汉市街道办事处条例.lean#L11) · [第 3 条 · 根据实际情况办理](条文补录1801.lean#L467) · [第 4 条 · 义务](行为规范002.lean#L788) · [第 5 条 · 分项义务](条文补录302.lean#L14) · [第 6 条 · 擅自行为限制](条文补录1301.lean#L741) · [第 7 条 · 义务](行为规范002.lean#L792) · [第 8 条 · 义务](行为规范002.lean#L796) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 11 条 · 直接负责事项](条文补录801.lean#L866) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 14 条 · 组织实施主体](条文补录2201.lean#L623) · [第 15 条 · 制定文件](条文补录1601.lean#L1000) · [第 16 条 · 征求职责核对](条文补录2801.lean#L598) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L1013) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L520) · [第 19 条 · 义务](行为规范002.lean#L800) · [第 20 条 · 义务](行为规范002.lean#L804) · [第 21 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 22 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 23 条 · 任一情形](条文补录002.lean#L1477) · [第 24 条 · 何时开始施行](条文补录002.lean#L1493) |
| [武汉市遗体捐献条例](原文/武汉市遗体捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd) | 23 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 地域和事项](条文补录302.lean#L71) · [第 3 条 · 条件许可行为](条文补录901.lean#L896) · [第 4 条 · 普遍禁止](条文补录701.lean#L365) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L444) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 7 条 · 直接负责事项](条文补录801.lean#L911) · [第 8 条 · 社会公开](条文补录1201.lean#L858) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 10 条 · 分项义务](条文补录302.lean#L87) · [第 11 条 · 条件义务](条文补录401.lean#L1471) · [第 12 条 · 任一情形](条文补录002.lean#L1621) · [第 13 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 14 条 · 主体许可行为](条文补录901.lean#L909) · [第 15 条 · 事项发生阶段核对](条文补录7001.lean#L161) · [第 16 条 · 阶段义务](条文补录501.lean#L691) · [第 17 条 · 阶段义务](条文补录501.lean#L704) · [第 18 条 · 义务](行为规范002.lean#L885) · [第 19 条 · 罚款区间](数值规则.lean#L912) · [第 20 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L138) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L988) · [22](武汉市遗体捐献条例.lean#L11) · [第 23 条 · 何时开始施行](条文补录14201.lean#L813) |
| [武汉市防洪管理规定](原文/武汉市防洪管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2) | 24 | [1](武汉市防洪管理规定.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L108) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [5](武汉市防洪管理规定.lean#L23) · [6](武汉市防洪管理规定.lean#L38) · [7](武汉市防洪管理规定.lean#L50) · [第 8 条 · 制定编制主体](条文补录2201.lean#L649) · [9](武汉市防洪管理规定.lean#L62) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L1652) · [第 11 条 · 分句条件义务](条文补录601.lean#L1665) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L559) · [第 15 条 · 条件禁止](条文补录401.lean#L1484) · [第 16 条 · 办理管理主体](条文补录2201.lean#L662) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L1678) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 19 条 · 办理程度核对](条文补录2501.lean#L572) · [第 20 条 · 义务](行为规范002.lean#L892) · [第 21 条 · 义务](行为规范002.lean#L896) · [第 22 条 · 罚款区间](数值规则.lean#L928) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 24 条 · 何时开始施行](条文补录14201.lean#L827) |
| [武汉市非物质文化遗产保护条例](原文/武汉市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 地域和事项](条文补录302.lean#L183) · [3](武汉市非物质文化遗产保护条例.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L637) · [第 5 条 · 直接负责事项](条文补录801.lean#L941) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 8 条 · 义务](行为规范002.lean#L926) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L177) · [第 10 条 · 义务](行为规范002.lean#L930) · [第 11 条 · 组织职责核对](条文补录2801.lean#L650) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L386) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 16 条 · 并列四项任务](条文补录1101.lean#L1157) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L353) · [第 19 条 · 会同办理](条文补录1201.lean#L897) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L348) · [第 21 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 22 条 · 制定文件](条文补录1601.lean#L1078) · [第 23 条 · 义务](行为规范002.lean#L934) · [第 24 条 · 列举条件择一核对](条文补录4201.lean#L235) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L1356) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L1384) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 31 条 · 义务](行为规范002.lean#L938) · [第 32 条 · 主体权利行使](条文补录901.lean#L922) · [第 33 条 · 条件许可行为](条文补录901.lean#L935) · [第 34 条 · 支持事项](条文补录1501.lean#L1398) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 36 条 · 分句条件义务](条文补录601.lean#L1691) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 38 条 · 罚款区间](数值规则.lean#L960) · [第 39 条 · 并列分句核对义务与可选行为](条文补录16501.lean#L30) · [第 40 条 · 履职行为行政处分核对](条文补录3401.lean#L208) · [第 41 条 · 释义的正向归入](条文补录21201.lean#L232) · [第 42 条 · 何时开始施行](条文补录14201.lean#L844) |
| [武汉市鼓励和保护台湾同胞投资办法](原文/武汉市鼓励和保护台湾同胞投资办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 4 条 · 直接负责事项](条文补录801.lean#L956) · [第 5 条 · 为字限定与同案行为核对](条文补录8101.lean#L311) · [第 6 条 · 按项核对政策支持](条文补录9301.lean#L454) · [第 7 条 · 逐项权限核对](条文补录4301.lean#L124) · [第 8 条 · 向特定机关报告或申请](条文补录29201.lean#L44) · [第 9 条 · 期限余量](数值规则.lean#L986) · [第 10 条 · 义务](行为规范002.lean#L1008) · [第 11 条 · 完整前件与指定办理分支](条文补录13201.lean#L130) · [第 12 条 · 条件许可行为](条文补录901.lean#L961) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L446) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L392) · [第 15 条 · 条件许可行为](条文补录901.lean#L974) · [第 16 条 · 明示途径核对](条文补录2701.lean#L441) · [第 17 条 · 办理管理主体](条文补录2201.lean#L675) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L362) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L376) · [第 20 条 · 同一记录可选事项核对](条文补录6701.lean#L443) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 22 条 · 可选事项正反记录核对](条文补录9701.lean#L732) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L598) · [第 24 条 · 组织职责核对](条文补录2801.lean#L663) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L101) · [第 26 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L1217) · [28](武汉市鼓励和保护台湾同胞投资办法.lean#L11) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L1235) · [第 30 条 · 层级履行核对](条文补录4701.lean#L718) · [第 31 条 · 义务](行为规范002.lean#L1012) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 33 条 · 逐项可选行为核对](条文补录7901.lean#L121) · [第 34 条 · 日数余量](条文补录002.lean#L1727) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L487) · [第 37 条 · 条件许可行为](条文补录901.lean#L987) · [第 38 条 · 何时开始施行](条文补录14201.lean#L872) |
| [武汉经济技术开发区条例](原文/武汉经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [2](武汉经济技术开发区条例.lean#L11) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L461) · [第 4 条 · 鼓励事项](条文补录1501.lean#L1412) · [5](武汉经济技术开发区条例.lean#L26) · [第 6 条 · 行使条件与完整事项](条文补录2101.lean#L337) · [第 7 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 9 条 · 清单职权适用](条文补录2001.lean#L377) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L390) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 14 条 · 逐项禁令核对](条文补录4301.lean#L140) · [第 15 条 · 清单许可适用](条文补录2001.lean#L391) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L206) · [第 17 条 · 经准许或通过后的事项时序](条文补录11201.lean#L120) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L534) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 20 条 · 前件合读与行使权利](条文补录15301.lean#L1253) · [第 21 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L228) · [第 22 条 · 办理程度核对](条文补录2501.lean#L611) · [第 23 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L102) · [24](武汉经济技术开发区条例.lean#L41) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L222) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [27](武汉经济技术开发区条例.lean#L64) · [28](武汉经济技术开发区条例.lean#L84) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 30 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 31 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L246) · [第 32 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L264) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L418) · [第 34 条 · 数量上限](条文补录101.lean#L799) · [35](武汉经济技术开发区条例.lean#L95) · [第 36 条 · 明示前提的承办核对](条文补录10601.lean#L148) · [37](武汉经济技术开发区条例.lean#L118) · [第 38 条 · 完整前件与适用依据分支](条文补录13201.lean#L147) · [第 39 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 41 条 · 何时开始施行](条文补录14201.lean#L886) |
| [武汉东湖风景名胜区条例](原文/武汉东湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 公告发布主体](条文补录2201.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L122) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 6 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 7 条 · 协助职责核对](条文补录2801.lean#L13) · [第 8 条 · 制定编制主体](条文补录2201.lean#L25) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 10 条 · 规划方案核对](条文补录1401.lean#L26) · [第 11 条 · 主语或事项与履行记录](条文补录15001.lean#L12) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 17 条 · 分项义务](条文补录301.lean#L14) · [第 18 条 · 阶段义务](条文补录501.lean#L15) · [第 19 条 · 普遍禁止](条文补录701.lean#L14) · [第 20 条 · 分句条件义务](条文补录601.lean#L27) · [第 21 条 · 禁止](行为规范001.lean#L126) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 23 条 · 义务](行为规范001.lean#L130) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L134) · [第 27 条 · 义务](行为规范001.lean#L138) · [第 28 条 · 分句条件禁止](条文补录601.lean#L40) · [第 29 条 · 条件义务](条文补录401.lean#L15) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 32 条 · 禁止](行为规范001.lean#L142) · [第 33 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 36 条 · 促进职责核对](条文补录2801.lean#L39) · [第 37 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 38 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 39 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 40 条 · 并列行为核对](条文补录2301.lean#L12) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 42 条 · 义务](行为规范001.lean#L146) · [第 43 条 · 可选办理方式](条文补录3101.lean#L12) · [第 44 条 · 义务](行为规范001.lean#L150) · [第 45 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 46 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 50 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 51 条 · 罚款区间](数值规则.lean#L11) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 53 条 · 任一情形](条文补录001.lean#L14) · [第 54 条 · 何时开始施行](条文补录14201.lean#L14) |
| [武汉住房公积金管理条例](原文/武汉住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L157) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 8 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 9 条 · 数量上限](条文补录101.lean#L13) · [第 10 条 · 条件义务](条文补录401.lean#L28) · [第 11 条 · 任一情形](条文补录001.lean#L31) · [第 12 条 · 任一情形](条文补录001.lean#L50) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L70) · [第 15 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 18 条 · 期限余量](数值规则.lean#L32) · [第 19 条 · 主体许可行为](条文补录901.lean#L12) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 可选行为记录](条文补录9901.lean#L31) · [第 22 条 · 签署事项核对](条文补录3001.lean#L12) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 24 条 · 并列行为核对](条文补录2301.lean#L26) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 27 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 28 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [第 29 条 · 办理程度核对](条文补录2501.lean#L13) · [第 30 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 31 条 · 义务](行为规范001.lean#L161) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L165) · [第 34 条 · 禁止行为](条文补录001.lean#L84) · [第 35 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 36 条 · 日数余量](条文补录001.lean#L103) · [第 37 条 · 分句条件禁止](条文补录601.lean#L53) · [第 38 条 · 转引依据与办理记录](条文补录14810.lean#L10) · [第 39 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 40 条 · 罚款区间](条文补录001.lean#L118) · [第 41 条 · 分句条件义务](条文补录601.lean#L66) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 44 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 45 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 46 条 · 限期指令核对](条文补录2601.lean#L12) · [第 47 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 49 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 50 条 · 何时开始施行](条文补录14201.lean#L28) |
| [武汉市人力资源市场促进条例](原文/武汉市人力资源市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L33) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L238) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 11 条 · 并列两项任务](条文补录1101.lean#L26) · [第 12 条 · 层级履行核对](条文补录4701.lean#L28) · [第 13 条 · 支持职责核对](条文补录2801.lean#L52) · [第 14 条 · 支持事项](条文补录1501.lean#L12) · [第 15 条 · 加强工作](条文补录1701.lean#L38) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 17 条 · 并列两项任务](条文补录1101.lean#L39) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 19 条 · 支持事项](条文补录1501.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L242) · [第 21 条 · 义务](行为规范001.lean#L246) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 23 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 24 条 · 期限余量](数值规则.lean#L74) · [第 25 条 · 日数余量](条文补录001.lean#L180) · [第 26 条 · 条件义务](条文补录401.lean#L93) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 28 条 · 如实提供](条文补录1201.lean#L39) · [第 29 条 · 禁止行为](条文补录001.lean#L194) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 32 条 · 并列四项任务](条文补录1101.lean#L52) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 34 条 · 加强工作](条文补录1701.lean#L51) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 36 条 · 并列行为核对](条文补录2301.lean#L40) · [第 37 条 · 条件义务](条文补录401.lean#L106) · [第 38 条 · 何时开始施行](条文补录001.lean#L211) |
| [武汉市人民代表大会及其常务委员会制定地方性法规办法](原文/武汉市人民代表大会及其常务委员会制定地方性法规办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L49) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 决定审批主体](条文补录2201.lean#L51) · [第 7 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 9 条 · 组织实施主体](条文补录2201.lean#L64) · [第 10 条 · 主体许可行为](条文补录901.lean#L77) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 12 条 · 联名路径人数下限](条文补录14809.lean#L13) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 14 条 · 并列行为核对](条文补录2301.lean#L68) · [第 15 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 17 条 · 决定审批主体](条文补录2201.lean#L77) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 19 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 20 条 · 派员职责核对](条文补录2801.lean#L65) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 24 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 26 条 · 过半数](条文补录101.lean#L39) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 30 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 32 条 · 阶段义务](条文补录501.lean#L67) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 35 条 · 条件义务](条文补录401.lean#L132) · [第 36 条 · 听取职责核对](条文补录2801.lean#L78) · [第 37 条 · 可选决策程序](条文补录3101.lean#L110) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 40 条 · 暂缓表决记录](条文补录9901.lean#L69) · [第 41 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 42 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 43 条 · 过半数](条文补录101.lean#L52) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 45 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 46 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 49 条 · 条件义务](条文补录401.lean#L145) · [第 50 条 · 登记备案要求](条文补录2401.lean#L24) · [第 51 条 · 择一事由和适用性核对](条文补录7901.lean#L29) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 53 条 · 决定审批主体](条文补录2201.lean#L90) · [第 54 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 55 条 · 过半数](条文补录101.lean#L65) · [第 56 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 57 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 58 条 · 办理管理主体](条文补录2201.lean#L103) · [第 59 条 · 何时开始施行](条文补录14201.lean#L70) |
| [武汉市企业和企业经营者权益保护条例](原文/武汉市企业和企业经营者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L131) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 5 条 · 分项义务](条文补录301.lean#L148) · [第 6 条 · 会同职责核对](条文补录2801.lean#L91) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 9 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 12 条 · 并列公开核对](条文补录2301.lean#L82) · [第 13 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 16 条 · 并列五项任务](条文补录1101.lean#L91) · [第 17 条 · 条件义务](条文补录401.lean#L171) · [第 18 条 · 并列行为核对](条文补录2301.lean#L96) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 20 条 · 机构身份与应办事项记录](条文补录14812.lean#L10) · [第 21 条 · 层级履行核对](条文补录4701.lean#L58) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 23 条 · 义务](行为规范001.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L16) · [第 25 条 · 适用语境与履行义务](条文补录14818.lean#L11) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 27 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 28 条 · 阶段义务](条文补录501.lean#L93) · [第 29 条 · 层级履行核对](条文补录4701.lean#L73) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 31 条 · 条件义务](条文补录401.lean#L184) · [第 32 条 · 及时办理](条文补录1201.lean#L65) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 35 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L9) · [第 36 条 · 何时开始施行](条文补录14201.lean#L84) |
| [武汉市住房租赁条例](原文/武汉市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L306) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 义务](行为规范001.lean#L310) · [第 8 条 · 义务](行为规范001.lean#L314) · [第 9 条 · 规定要求核对](条文补录1401.lean#L52) · [第 10 条 · 签署事项核对](条文补录3001.lean#L38) · [第 11 条 · 分项义务](条文补录301.lean#L168) · [第 12 条 · 分项义务](条文补录301.lean#L188) · [第 13 条 · 整句前提与禁止行为](条文补录27101.lean#L11) · [第 14 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 16 条 · 日数余量](条文补录001.lean#L300) · [第 17 条 · 义务](行为规范001.lean#L318) · [第 18 条 · 义务](行为规范001.lean#L322) · [第 19 条 · 工作日数余量](条文补录001.lean#L313) · [第 20 条 · 并列行为核对](条文补录2301.lean#L110) · [第 21 条 · 日数余量](条文补录001.lean#L326) · [第 22 条 · 条件义务](条文补录401.lean#L197) · [第 23 条 · 禁止行为](条文补录001.lean#L339) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 25 条 · 日数余量](条文补录001.lean#L360) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 27 条 · 工作日数余量](条文补录001.lean#L374) · [第 28 条 · 义务](行为规范001.lean#L326) · [第 29 条 · 期限余量](数值规则.lean#L100) · [第 30 条 · 禁止行为](条文补录001.lean#L389) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 32 条 · 分句条件义务](条文补录601.lean#L248) · [第 33 条 · 禁止](行为规范001.lean#L330) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 35 条 · 义务](行为规范001.lean#L334) · [第 36 条 · 工作措施与目标分列核对](条文补录14814.lean#L12) · [第 37 条 · 鼓励事项](条文补录1501.lean#L40) · [第 38 条 · 鼓励事项](条文补录1501.lean#L54) · [第 39 条 · 义务](行为规范001.lean#L338) · [第 40 条 · 义务](行为规范001.lean#L342) · [第 41 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 42 条 · 义务](行为规范001.lean#L346) · [第 43 条 · 义务](行为规范001.lean#L350) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 45 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 46 条 · 罚款区间](条文补录001.lean#L410) · [第 47 条 · 责令事项核对](条文补录2601.lean#L26) · [第 48 条 · 罚款区间](条文补录001.lean#L423) · [第 49 条 · 罚款区间](条文补录001.lean#L436) · [第 50 条 · 罚款上限](条文补录101.lean#L79) · [第 51 条 · 罚款区间](条文补录001.lean#L451) · [第 52 条 · 罚款区间](条文补录001.lean#L465) · [第 53 条 · 罚款上限](条文补录101.lean#L90) · [第 54 条 · 罚款上限](条文补录101.lean#L101) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 56 条 · 何时开始施行](条文补录001.lean#L478) |
| [武汉市供水条例](原文/武汉市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L208) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 并列义务](条文补录401.lean#L210) · [第 8 条 · 会同办理](条文补录1201.lean#L78) · [第 9 条 · 并列义务](条文补录401.lean#L223) · [第 10 条 · 层级履行核对](条文补录4701.lean#L88) · [第 11 条 · 义务](行为规范001.lean#L357) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 14 条 · 条件禁止](条文补录401.lean#L236) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L101) · [第 16 条 · 义务](行为规范001.lean#L361) · [第 17 条 · 义务](行为规范001.lean#L365) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L27) · [第 19 条 · 并列义务](条文补录401.lean#L249) · [第 20 条 · 条件义务](条文补录401.lean#L262) · [第 21 条 · 义务](行为规范001.lean#L369) · [第 22 条 · 标准规范核对](条文补录1401.lean#L78) · [第 23 条 · 义务](行为规范001.lean#L373) · [第 24 条 · 权利行使对象核对](条文补录2901.lean#L40) · [第 25 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 26 条 · 并列义务](条文补录401.lean#L275) · [第 27 条 · 普遍禁止](条文补录701.lean#L53) · [第 28 条 · 义务](行为规范001.lean#L377) · [第 29 条 · 阶段义务](条文补录501.lean#L106) · [第 30 条 · 禁止](行为规范001.lean#L381) · [第 31 条 · 提前量](条文补录101.lean#L112) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 33 条 · 提前量](条文补录101.lean#L125) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 35 条 · 阶段义务](条文补录501.lean#L119) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 37 条 · 可选办理方式](条文补录3101.lean#L124) · [第 38 条 · 全部条件](条文补录001.lean#L491) · [第 39 条 · 分项义务](条文补录301.lean#L224) · [第 40 条 · 义务](行为规范001.lean#L385) · [第 41 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L12) · [第 42 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 44 条 · 条件义务](条文补录401.lean#L288) · [第 45 条 · 签署事项核对](条文补录3001.lean#L51) · [第 46 条 · 义务](行为规范001.lean#L389) · [第 47 条 · 日数余量](条文补录001.lean#L510) · [第 48 条 · 阶段义务](条文补录501.lean#L132) · [第 49 条 · 义务](行为规范001.lean#L393) · [第 50 条 · 鼓励事项](条文补录1501.lean#L68) · [第 51 条 · 期限余量](数值规则.lean#L113) · [第 52 条 · 组织活动](条文补录1701.lean#L77) · [第 53 条 · 义务](行为规范001.lean#L397) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 55 条 · 罚款区间](条文补录001.lean#L525) · [第 56 条 · 罚款区间](条文补录001.lean#L538) · [第 57 条 · 罚款区间](条文补录001.lean#L554) · [第 58 条 · 罚款区间](条文补录001.lean#L568) · [第 59 条 · 罚款区间](条文补录001.lean#L581) · [第 60 条 · 罚款区间](条文补录001.lean#L594) · [第 61 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L65) · [第 62 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 63 条 · 何时开始施行](条文补录14201.lean#L98) |
| [武汉市促进革命老区发展办法](原文/武汉市促进革命老区发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 并列行为核对](条文补录2301.lean#L138) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 8 条 · 加强工作](条文补录1701.lean#L90) · [第 9 条 · 鼓励事项](条文补录1501.lean#L124) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 11 条 · 推进职责核对](条文补录2801.lean#L130) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 13 条 · 制定文件](条文补录1601.lean#L129) · [第 14 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 15 条 · 加强工作](条文补录1701.lean#L103) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 19 条 · 加强工作](条文补录1701.lean#L116) · [第 20 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 21 条 · 支持事项](条文补录1501.lean#L138) · [第 22 条 · 并列三项任务](条文补录1101.lean#L104) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 25 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 27 条 · 何时开始施行](条文补录001.lean#L620) |
| [武汉市全民健身条例](原文/武汉市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L247) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 并列两项任务](条文补录1101.lean#L117) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L156) · [第 8 条 · 结合特定情况办理](条文补录1801.lean#L77) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 义务](行为规范001.lean#L415) · [第 11 条 · 义务](行为规范001.lean#L419) · [第 12 条 · 并列义务](条文补录401.lean#L301) · [第 13 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 15 条 · 义务](行为规范001.lean#L423) · [第 16 条 · 层级履行核对](条文补录4701.lean#L103) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 18 条 · 两项禁止](条文补录601.lean#L274) · [第 19 条 · 条件义务](条文补录401.lean#L314) · [第 20 条 · 条件许可行为](条文补录901.lean#L142) · [第 21 条 · 分句条件义务](条文补录601.lean#L287) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 23 条 · 并列行为核对](条文补录2301.lean#L152) · [第 24 条 · 免费办理](条文补录1201.lean#L91) · [第 25 条 · 并列两项任务](条文补录1101.lean#L130) · [第 26 条 · 规定要求核对](条文补录1401.lean#L104) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L427) · [第 29 条 · 主体许可行为](条文补录901.lean#L155) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 31 条 · 可选办理方式](条文补录3101.lean#L138) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 34 条 · 数量下限](条文补录101.lean#L152) · [第 35 条 · 罚款区间](数值规则.lean#L140) · [第 36 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 38 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 39 条 · 何时开始施行](条文补录14201.lean#L129) |
| [武汉市再生资源回收管理条例](原文/武汉市再生资源回收管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 4 条 · 层级履行核对](条文补录4701.lean#L133) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L520) · [第 8 条 · 期限余量](数值规则.lean#L194) · [第 9 条 · 义务](行为规范001.lean#L524) · [第 10 条 · 规定要求核对](条文补录1401.lean#L117) · [第 11 条 · 规定要求核对](条文补录1401.lean#L130) · [第 12 条 · 义务](行为规范001.lean#L528) · [第 13 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 14 条 · 数量下限](条文补录101.lean#L163) · [第 15 条 · 正向行为及其限定核对](条文补录14817.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L367) · [第 17 条 · 主体许可行为](条文补录901.lean#L207) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 20 条 · 义务](行为规范001.lean#L532) · [第 21 条 · 条件许可行为](条文补录901.lean#L220) · [第 22 条 · 并列三项任务](条文补录1101.lean#L182) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 24 条 · 层级履行核对](条文补录4701.lean#L148) · [第 25 条 · 分句条件义务](条文补录601.lean#L339) · [第 26 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 27 条 · 任一情形](条文补录001.lean#L912) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 31 条 · 何时开始施行](条文补录14201.lean#L143) |
| [武汉市农业机械化促进办法](原文/武汉市农业机械化促进办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286afdcc2981) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L386) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 4 条 · 义务](行为规范001.lean#L539) · [第 5 条 · 条件义务](条文补录401.lean#L353) · [第 6 条 · 义务](行为规范001.lean#L543) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 10 条 · 义务](行为规范001.lean#L547) · [第 11 条 · 层级履行核对](条文补录4701.lean#L163) · [第 12 条 · 鼓励事项](条文补录1501.lean#L264) · [第 13 条 · 分项禁止](条文补录301.lean#L402) · [第 14 条 · 期限余量](数值规则.lean#L208) · [第 15 条 · 分项禁止](条文补录301.lean#L423) · [第 16 条 · 分句条件义务](条文补录601.lean#L352) · [第 17 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 18 条 · 工作日数余量](条文补录001.lean#L930) · [第 19 条 · 义务](行为规范001.lean#L551) · [第 20 条 · 条件禁止](条文补录401.lean#L366) · [第 21 条 · 义务](行为规范001.lean#L555) · [第 22 条 · 工作日数余量](条文补录001.lean#L945) · [第 23 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 25 条 · 何时开始施行](条文补录14201.lean#L157) |
| [武汉市古树名木和古树后续资源保护条例](原文/武汉市古树名木和古树后续资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L508) · [第 4 条 · 职责分工事项](条文补录801.lean#L221) · [第 5 条 · 义务](行为规范001.lean#L585) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 9 条 · 制定编制主体](条文补录2201.lean#L142) · [第 10 条 · 义务](行为规范001.lean#L589) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 12 条 · 办理管理主体](条文补录2201.lean#L155) · [第 13 条 · 义务](行为规范001.lean#L593) · [第 14 条 · 义务](行为规范001.lean#L597) · [第 15 条 · 主体许可行为](条文补录901.lean#L233) · [第 16 条 · 条件义务](条文补录401.lean#L405) · [第 17 条 · 及时办理](条文补录1201.lean#L182) · [第 18 条 · 分句条件禁止](条文补录601.lean#L417) · [第 19 条 · 禁止行为](条文补录001.lean#L1057) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 22 条 · 及时办理](条文补录1201.lean#L195) · [第 23 条 · 办理管理主体](条文补录2201.lean#L168) · [第 24 条 · 罚款区间](数值规则.lean#L237) · [第 25 条 · 罚款区间](条文补录001.lean#L1075) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 28 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 29 条 · 何时开始施行](条文补录14201.lean#L185) |
| [武汉市城乡规划条例](原文/武汉市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3) | 69 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 制定编制主体](条文补录2201.lean#L207) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 义务](行为规范001.lean#L659) · [第 7 条 · 并列原则核对](条文补录1401.lean#L208) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 14 条 · 层级职责核对](条文补录4701.lean#L178) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 19 条 · 组织实施主体](条文补录2201.lean#L220) · [第 20 条 · 会同分工核对](条文补录4401.lean#L44) · [第 21 条 · 组织实施主体](条文补录2201.lean#L233) · [第 22 条 · 组织实施主体](条文补录2201.lean#L246) · [第 23 条 · 组织实施主体](条文补录2201.lean#L259) · [第 24 条 · 组织活动](条文补录1701.lean#L181) · [第 25 条 · 组织实施主体](条文补录2201.lean#L272) · [第 26 条 · 阶段义务](条文补录501.lean#L197) · [第 27 条 · 数量下限](条文补录101.lean#L199) · [第 28 条 · 公示公开要求](条文补录2401.lean#L76) · [第 29 条 · 并列行为核对](条文补录2301.lean#L208) · [第 30 条 · 条件义务](条文补录401.lean#L457) · [第 31 条 · 义务](行为规范001.lean#L663) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 33 条 · 义务](行为规范001.lean#L667) · [第 34 条 · 行动优先性核对](条文补录2501.lean#L130) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 36 条 · 规定要求核对](条文补录1401.lean#L221) · [第 37 条 · 办理管理主体](条文补录2201.lean#L285) · [第 38 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 39 条 · 义务](行为规范001.lean#L671) · [第 40 条 · 条件义务](条文补录401.lean#L470) · [第 41 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 42 条 · 分句条件义务](条文补录601.lean#L495) · [第 43 条 · 事后履责分支核对](条文补录3701.lean#L110) · [第 44 条 · 任一情形](条文补录001.lean#L1148) · [第 45 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 46 条 · 数量下限](条文补录101.lean#L210) · [第 47 条 · 条件义务](条文补录401.lean#L483) · [第 48 条 · 义务](行为规范001.lean#L675) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 50 条 · 条件义务](条文补录401.lean#L496) · [第 51 条 · 期限余量](数值规则.lean#L266) · [第 52 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 53 条 · 日数余量](条文补录001.lean#L1166) · [第 54 条 · 各级职责](条文补录701.lean#L105) · [第 55 条 · 分项义务](条文补录301.lean#L540) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 57 条 · 日数余量](条文补录001.lean#L1182) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 60 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 61 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 62 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 63 条 · 罚款区间](条文补录001.lean#L1196) · [第 64 条 · 罚款区间](条文补录001.lean#L1209) · [第 65 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L66) · [第 66 条 · 法律法规转致](条文补录1001.lean#L312) · [第 67 条 · 另有规定分支的适用入口](条文补录30501.lean#L8) · [第 68 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 69 条 · 何时开始施行](条文补录14201.lean#L213) |
| [武汉市城市公共客运交通管理条例](原文/武汉市城市公共客运交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 4 条 · 适应关系核对](条文补录2701.lean#L77) · [第 5 条 · 义务](行为规范001.lean#L682) · [第 6 条 · 并列原则核对](条文补录1401.lean#L234) · [第 7 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 9 条 · 并列公开核对](条文补录2301.lean#L222) · [第 10 条 · 期限余量](数值规则.lean#L281) · [第 11 条 · 全部条件](条文补录001.lean#L1222) · [第 12 条 · 义务](行为规范001.lean#L686) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 14 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 15 条 · 日数余量](条文补录001.lean#L1240) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 17 条 · 分项义务](条文补录301.lean#L560) · [第 18 条 · 分项义务](条文补录301.lean#L580) · [第 19 条 · 分项义务](条文补录301.lean#L601) · [第 20 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 21 条 · 提前量](条文补录101.lean#L223) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 23 条 · 列举情形之一](条文补录301.lean#L625) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 25 条 · 日数余量](条文补录001.lean#L1254) · [第 26 条 · 义务](行为规范001.lean#L690) · [第 27 条 · 依规办理核对](条文补录3801.lean#L96) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 29 条 · 义务](行为规范001.lean#L694) · [第 30 条 · 批准或同意等前提](条文补录501.lean#L210) · [第 31 条 · 义务](行为规范001.lean#L698) · [第 32 条 · 按项核对明列禁止](条文补录9301.lean#L148) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 34 条 · 条件义务](条文补录401.lean#L509) · [第 35 条 · 罚款区间](条文补录001.lean#L1268) · [第 36 条 · 罚款区间](条文补录001.lean#L1282) · [第 37 条 · 罚款区间](条文补录001.lean#L1298) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 39 条 · 条件许可行为](条文补录901.lean#L246) · [第 40 条 · 列举情形之一](条文补录301.lean#L645) · [第 41 条 · 何时开始施行](条文补录14201.lean#L227) |
| [武汉市城市公园管理条例](原文/武汉市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 公告发布主体](条文补录2201.lean#L298) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 8 条 · 分句条件义务](条文补录601.lean#L508) · [第 9 条 · 办理程度核对](条文补录2501.lean#L143) · [第 10 条 · 分句条件义务](条文补录601.lean#L521) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 12 条 · 两项禁止](条文补录601.lean#L534) · [第 13 条 · 义务](行为规范001.lean#L705) · [第 14 条 · 为字限定与同案行为核对](条文补录8101.lean#L131) · [第 15 条 · 并列两项任务](条文补录1101.lean#L221) · [第 16 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 17 条 · 条件义务](条文补录401.lean#L522) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 21 条 · 义务](行为规范001.lean#L709) · [第 22 条 · 义务](行为规范001.lean#L713) · [第 23 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 24 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 25 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 26 条 · 义务](行为规范001.lean#L717) · [第 27 条 · 义务](行为规范001.lean#L721) · [第 28 条 · 决定审批主体](条文补录2201.lean#L311) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 31 条 · 禁止行为](条文补录001.lean#L1311) · [第 32 条 · 批准或同意等前提](条文补录501.lean#L223) · [第 33 条 · 并列行为核对](条文补录2301.lean#L236) · [第 34 条 · 及时办理](条文补录1201.lean#L208) · [第 35 条 · 提前量](条文补录101.lean#L236) · [第 36 条 · 义务](行为规范001.lean#L725) · [第 37 条 · 条件义务](条文补录401.lean#L535) · [第 38 条 · 罚款区间](数值规则.lean#L297) · [第 39 条 · 罚款区间](条文补录001.lean#L1334) · [第 40 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 41 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 43 条 · 何时开始施行](条文补录14201.lean#L241) |
| [武汉市城市更新条例](原文/武汉市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L666) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L732) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L736) · [第 8 条 · 义务](行为规范001.lean#L740) · [第 9 条 · 周期办理](条文补录1201.lean#L221) · [第 10 条 · 义务](行为规范001.lean#L744) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 12 条 · 制定编制主体](条文补录2201.lean#L324) · [第 13 条 · 义务](行为规范001.lean#L748) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 15 条 · 制定编制主体](条文补录2201.lean#L337) · [第 16 条 · 条件义务](条文补录401.lean#L548) · [第 17 条 · 条件义务](条文补录401.lean#L561) · [第 18 条 · 条件许可行为](条文补录901.lean#L259) · [第 19 条 · 条件义务](条文补录401.lean#L574) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 22 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 23 条 · 制定编制主体](条文补录2201.lean#L350) · [第 24 条 · 条件许可行为](条文补录901.lean#L272) · [第 25 条 · 鼓励事项](条文补录1501.lean#L278) · [第 26 条 · 办理程度核对](条文补录2501.lean#L169) · [第 27 条 · 明示途径核对](条文补录2701.lean#L90) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 30 条 · 并列三项任务](条文补录1101.lean#L234) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 35 条 · 依规办理核对](条文补录3801.lean#L110) · [第 36 条 · 规定要求核对](条文补录1401.lean#L247) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 38 条 · 规定要求核对](条文补录1401.lean#L260) · [第 39 条 · 条件义务](条文补录401.lean#L587) · [第 40 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 41 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 42 条 · 前件合读与选择办理](条文补录15301.lean#L371) · [第 43 条 · 可选办理依据核对](条文补录6301.lean#L26) · [第 44 条 · 条件许可行为](条文补录901.lean#L285) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 46 条 · 主体许可行为](条文补录901.lean#L298) · [第 47 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 48 条 · 支持事项](条文补录1501.lean#L292) · [第 49 条 · 义务](行为规范001.lean#L752) · [第 50 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 51 条 · 职责分工事项](条文补录801.lean#L311) · [第 52 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 53 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 55 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 56 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 57 条 · 何时开始施行](条文补录001.lean#L1352) |
| [武汉市城市桥梁隧道安全管理条例](原文/武汉市城市桥梁隧道安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 会同分工核对](条文补录4401.lean#L60) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 5 条 · 职责分工事项](条文补录801.lean#L326) · [第 6 条 · 可选办理方式](条文补录3101.lean#L152) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 9 条 · 规定要求核对](条文补录1401.lean#L273) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 12 条 · 条件禁止](条文补录401.lean#L600) · [第 13 条 · 期限余量](数值规则.lean#L312) · [第 14 条 · 日数余量](条文补录001.lean#L1365) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 16 条 · 阶段义务](条文补录501.lean#L236) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 21 条 · 工作日数余量](条文补录001.lean#L1378) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 23 条 · 在字限定与同案行为核对](条文补录8101.lean#L146) · [第 24 条 · 义务](行为规范001.lean#L759) · [第 25 条 · 及时办理](条文补录1201.lean#L234) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 27 条 · 分句条件义务](条文补录601.lean#L547) · [第 28 条 · 义务](行为规范001.lean#L763) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 30 条 · 督促职责核对](条文补录2801.lean#L208) · [第 31 条 · 条件义务](条文补录401.lean#L613) · [第 32 条 · 法律法规转致](条文补录1001.lean#L351) · [第 33 条 · 罚款区间](条文补录001.lean#L1397) · [第 34 条 · 罚款区间](条文补录001.lean#L1413) · [第 35 条 · 罚款区间](条文补录001.lean#L1426) · [第 36 条 · 罚款区间](条文补录001.lean#L1439) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 39 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 40 条 · 何时开始施行](条文补录14201.lean#L255) |
| [武汉市城市综合管理条例](原文/武汉市城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 5 条 · 层级履行核对](条文补录4701.lean#L193) · [第 6 条 · 分项义务](条文补录301.lean#L689) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 8 条 · 协助职责核对](条文补录2801.lean#L221) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 10 条 · 层级履行核对](条文补录4701.lean#L208) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 12 条 · 加强工作](条文补录1701.lean#L194) · [第 13 条 · 层级履行核对](条文补录4701.lean#L223) · [第 14 条 · 分句条件义务](条文补录601.lean#L560) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 16 条 · 清单义务适用](条文补录2001.lean#L41) · [第 17 条 · 清单义务适用](条文补录2001.lean#L55) · [第 18 条 · 清单义务适用](条文补录2001.lean#L69) · [第 19 条 · 清单义务适用](条文补录2001.lean#L83) · [第 20 条 · 逐项要求的履行记录](条文补录12801.lean#L46) · [第 21 条 · 清单义务适用](条文补录2001.lean#L97) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 23 条 · 清单义务适用](条文补录2001.lean#L111) · [第 24 条 · 逐项要求的履行记录](条文补录12801.lean#L63) · [第 25 条 · 清单义务适用](条文补录2001.lean#L125) · [第 26 条 · 清单义务适用](条文补录2001.lean#L139) · [第 27 条 · 清单义务适用](条文补录2001.lean#L153) · [第 28 条 · 清单义务适用](条文补录2001.lean#L167) · [第 29 条 · 清单义务适用](条文补录2001.lean#L181) · [第 30 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 31 条 · 逐项要求的履行记录](条文补录12801.lean#L80) · [第 32 条 · 逐项要求的履行记录](条文补录12801.lean#L97) · [第 33 条 · 清单义务适用](条文补录2001.lean#L195) · [第 34 条 · 清单义务适用](条文补录2001.lean#L209) · [第 35 条 · 清单义务适用](条文补录2001.lean#L223) · [第 36 条 · 清单义务适用](条文补录2001.lean#L237) · [第 37 条 · 清单义务适用](条文补录2001.lean#L251) · [第 38 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 39 条 · 清单义务适用](条文补录2001.lean#L265) · [第 40 条 · 清单义务适用](条文补录2001.lean#L279) · [第 41 条 · 逐项要求的履行记录](条文补录12801.lean#L114) · [第 42 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 43 条 · 层级履行核对](条文补录4701.lean#L238) · [第 44 条 · 并列行为核对](条文补录2301.lean#L250) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 46 条 · 条件许可行为](条文补录901.lean#L311) · [第 47 条 · 义务](行为规范001.lean#L770) · [第 48 条 · 义务](行为规范001.lean#L774) · [第 49 条 · 期限余量](数值规则.lean#L326) · [第 50 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 51 条 · 条件义务](条文补录401.lean#L626) · [第 52 条 · 义务](行为规范001.lean#L778) · [第 53 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 54 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 55 条 · 分句条件义务](条文补录601.lean#L573) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 57 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 58 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 59 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L62) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 61 条 · 罚款区间](条文补录001.lean#L1452) · [第 62 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 63 条 · 罚款区间](条文补录001.lean#L1468) · [第 64 条 · 列举情形之一](条文补录301.lean#L709) · [第 65 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 66 条 · 前件合读与选择办理](条文补录15301.lean#L407) · [第 67 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 68 条 · 转引依据与办理记录](条文补录14810.lean#L26) · [第 69 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 70 条 · 罚款区间](条文补录001.lean#L1482) · [第 71 条 · 罚款区间](条文补录001.lean#L1497) · [第 72 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 73 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 74 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L101) · [第 75 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [第 76 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 77 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 78 条 · 何时开始施行](条文补录14201.lean#L269) |
| [武汉市城市绿化条例](原文/武汉市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779) | 59 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 6 条 · 主体许可行为](条文补录901.lean#L324) · [第 7 条 · 义务](行为规范001.lean#L785) · [第 8 条 · 层级履行核对](条文补录4701.lean#L253) · [第 9 条 · 义务](行为规范001.lean#L789) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 12 条 · 阶段禁止](条文补录501.lean#L249) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L793) · [第 16 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 18 条 · 比例下限](条文补录101.lean#L247) · [第 19 条 · 制定编制主体](条文补录2201.lean#L363) · [第 20 条 · 阶段义务](条文补录501.lean#L262) · [第 21 条 · 阶段义务](条文补录501.lean#L275) · [第 22 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 24 条 · 义务与禁止](条文补录601.lean#L599) · [第 25 条 · 义务](行为规范001.lean#L797) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 27 条 · 义务](行为规范001.lean#L801) · [第 28 条 · 义务](行为规范001.lean#L805) · [第 29 条 · 办理管理主体](条文补录2201.lean#L376) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 32 条 · 明示途径核对](条文补录2701.lean#L103) · [第 33 条 · 分句条件义务](条文补录601.lean#L625) · [第 34 条 · 禁止](行为规范001.lean#L809) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 36 条 · 组织职责核对](条文补录2801.lean#L260) · [第 37 条 · 禁止](行为规范001.lean#L813) · [第 38 条 · 数量上限](条文补录101.lean#L271) · [第 39 条 · 禁止](行为规范001.lean#L817) · [第 40 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 42 条 · 条件义务](条文补录401.lean#L639) · [第 43 条 · 分句条件义务](条文补录601.lean#L638) · [第 44 条 · 日数余量](条文补录001.lean#L1515) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 46 条 · 前件与履行记录](条文补录10701.lean#L156) · [第 47 条 · 分句条件义务](条文补录601.lean#L651) · [第 48 条 · 禁止行为](条文补录001.lean#L1528) · [第 49 条 · 义务](行为规范001.lean#L821) · [第 50 条 · 并列义务](条文补录401.lean#L652) · [第 51 条 · 条件义务](条文补录401.lean#L665) · [第 52 条 · 日数余量](条文补录001.lean#L1549) · [第 53 条 · 义务](行为规范001.lean#L825) · [第 54 条 · 期限余量](数值规则.lean#L341) · [第 55 条 · 罚款区间](条文补录001.lean#L1568) · [第 56 条 · 罚款区间](条文补录001.lean#L1592) · [第 57 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 59 条 · 何时开始施行](条文补录14201.lean#L283) |
| [武汉市城市节约用水条例](原文/武汉市城市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L729) · [第 3 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 4 条 · 职责分工事项](条文补录801.lean#L356) · [第 5 条 · 义务](行为规范001.lean#L832) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 7 条 · 加强工作](条文补录1701.lean#L207) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 10 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 11 条 · 并列行为核对](条文补录2301.lean#L264) · [第 12 条 · 并列原则核对](条文补录1401.lean#L286) · [第 13 条 · 日数余量](条文补录001.lean#L1614) · [第 14 条 · 日数余量](条文补录001.lean#L1629) · [第 15 条 · 期限余量](数值规则.lean#L354) · [第 16 条 · 条件许可行为](条文补录901.lean#L337) · [第 17 条 · 条件义务](条文补录401.lean#L678) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 20 条 · 并列依据核对](条文补录2301.lean#L278) · [第 21 条 · 条件许可行为](条文补录901.lean#L350) · [第 22 条 · 义务](行为规范001.lean#L836) · [第 23 条 · 义务](行为规范001.lean#L840) · [第 24 条 · 并列三项任务](条文补录1101.lean#L247) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 26 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 27 条 · 条件禁止](条文补录401.lean#L691) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 30 条 · 分句条件义务](条文补录601.lean#L664) · [第 31 条 · 义务](行为规范001.lean#L844) · [第 32 条 · 任一情形](条文补录001.lean#L1642) · [第 33 条 · 罚款区间](条文补录001.lean#L1660) · [第 34 条 · 倍数罚款](条文补录101.lean#L283) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 36 条 · 何时开始施行](条文补录14201.lean#L297) |
| [武汉市基本生态控制线管理条例](原文/武汉市基本生态控制线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L851) · [第 6 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 8 条 · 并列三项任务](条文补录1101.lean#L260) · [第 9 条 · 并列行为核对](条文补录2301.lean#L292) · [第 10 条 · 加强工作](条文补录1701.lean#L220) · [第 11 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 13 条 · 期限余量](数值规则.lean#L367) · [第 14 条 · 义务](行为规范001.lean#L855) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 16 条 · 日数余量](条文补录001.lean#L1674) · [第 17 条 · 义务](行为规范001.lean#L859) · [第 18 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L131) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L148) · [第 20 条 · 编制文件](条文补录1601.lean#L285) · [第 21 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 22 条 · 行动优先性核对](条文补录2501.lean#L195) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 25 条 · 并列原则核对](条文补录1401.lean#L312) · [第 26 条 · 数量下限](条文补录101.lean#L297) · [第 27 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 29 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 31 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 32 条 · 组织活动](条文补录1701.lean#L233) · [第 33 条 · 并列行为核对](条文补录2301.lean#L306) · [第 34 条 · 并列依据核对](条文补录2301.lean#L320) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 36 条 · 组织实施主体](条文补录2201.lean#L389) · [第 37 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 38 条 · 组织活动](条文补录1701.lean#L246) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 40 条 · 逐年办理](条文补录1201.lean#L247) · [第 41 条 · 义务](行为规范001.lean#L863) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 43 条 · 义务](行为规范001.lean#L867) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 48 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 49 条 · 何时开始施行](条文补录14201.lean#L311) |
| [武汉市多元化解纠纷促进条例](原文/武汉市多元化解纠纷促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 11 条 · 义务](行为规范001.lean#L23) · [第 12 条 · 直接负责事项](条文补录801.lean#L371) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 15 条 · 村居委员会职责](条文补录701.lean#L118) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L286) · [第 19 条 · 逐项权限核对](条文补录4301.lean#L44) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 24 条 · 义务](行为规范001.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L31) · [第 26 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 28 条 · 依法许可事项核对](条文补录5501.lean#L26) · [第 29 条 · 首项明确行为的选择办理](条文补录18401.lean#L96) · [第 30 条 · 明示途径核对](条文补录2701.lean#L129) · [第 31 条 · 分句条件义务](条文补录601.lean#L677) · [第 32 条 · 条件许可行为](条文补录901.lean#L363) · [第 33 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 34 条 · 前件合读与选择办理](条文补录15301.lean#L461) · [第 35 条 · 可选事项正反记录核对](条文补录9701.lean#L352) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 37 条 · 制定编制主体](条文补录2201.lean#L402) · [第 38 条 · 可选行为逐份记录核对](条文补录9101.lean#L174) · [第 39 条 · 主体许可行为](条文补录901.lean#L376) · [第 40 条 · 鼓励事项](条文补录1501.lean#L320) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 42 条 · 加强工作](条文补录1701.lean#L259) · [第 43 条 · 鼓励事项](条文补录1501.lean#L334) · [第 44 条 · 并列三项任务](条文补录1101.lean#L273) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 47 条 · 义务](行为规范001.lean#L35) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 49 条 · 明示承办与办理环节](条文补录14803.lean#L10) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 51 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 52 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L119) · [第 53 条 · 何时开始施行](条文补录14201.lean#L325) |
| [武汉市实施《中华人民共和国循环经济促进法》办法](原文/武汉市实施《中华人民共和国循环经济促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L788) · [第 3 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 4 条 · 阶段义务](条文补录501.lean#L301) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 7 条 · 义务](行为规范001.lean#L885) · [第 8 条 · 义务](行为规范001.lean#L889) · [第 9 条 · 主体许可行为](条文补录901.lean#L402) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 11 条 · 并列义务](条文补录401.lean#L756) · [第 12 条 · 清单义务适用](条文补录2001.lean#L293) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 15 条 · 并列义务](条文补录401.lean#L769) · [第 16 条 · 鼓励事项](条文补录1501.lean#L376) · [第 17 条 · 加强工作](条文补录1701.lean#L272) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 19 条 · 义务](行为规范001.lean#L893) · [第 20 条 · 任一情形](条文补录001.lean#L1719) · [第 21 条 · 分句条件禁止](条文补录601.lean#L729) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 25 条 · 鼓励事项](条文补录1501.lean#L390) · [第 26 条 · 鼓励事项](条文补录1501.lean#L404) · [第 27 条 · 义务](行为规范001.lean#L897) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 29 条 · 期间履责分支核对](条文补录3701.lean#L166) · [第 30 条 · 义务](行为规范001.lean#L901) · [第 31 条 · 分句条件义务](条文补录601.lean#L742) · [第 32 条 · 支持事项](条文补录1501.lean#L418) · [第 33 条 · 分句条件义务](条文补录601.lean#L755) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 35 条 · 义务](行为规范001.lean#L905) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 38 条 · 符合要求核对](条文补录3801.lean#L138) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 40 条 · 义务和义务分句分别核对](条文补录10301.lean#L108) · [第 41 条 · 制定编制主体](条文补录2201.lean#L415) · [第 42 条 · 并列义务](条文补录401.lean#L782) · [第 43 条 · 阶段义务](条文补录501.lean#L314) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 45 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 46 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 47 条 · 鼓励与支持事项](条文补录1501.lean#L446) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 49 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 50 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 51 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 52 条 · 责令事项核对](条文补录2601.lean#L40) · [第 53 条 · 罚款区间](数值规则.lean#L398) · [第 54 条 · 罚款区间](条文补录001.lean#L1737) · [第 55 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L137) · [第 56 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 57 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 58 条 · 何时开始施行](条文补录14201.lean#L367) |
| [武汉市实施《中华人民共和国残疾人保障法》办法](原文/武汉市实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 7 条 · 听取职责核对](条文补录2801.lean#L325) · [第 8 条 · 鼓励事项](条文补录1501.lean#L460) · [第 9 条 · 并列五项任务](条文补录1101.lean#L286) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 15 条 · 明示途径核对](条文补录2701.lean#L194) · [第 16 条 · 义务](行为规范001.lean#L65) · [第 17 条 · 层级履行核对](条文补录4701.lean#L298) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 19 条 · 明示途径核对](条文补录2701.lean#L207) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 27 条 · 层级履行核对](条文补录4701.lean#L313) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 29 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 31 条 · 同句分段核对义务与义务](条文补录13001.lean#L66) · [第 32 条 · 鼓励事项](条文补录1501.lean#L474) · [第 33 条 · 并列两项任务](条文补录1101.lean#L299) · [第 34 条 · 义务](行为规范001.lean#L69) · [第 35 条 · 层级履行核对](条文补录4701.lean#L328) · [第 36 条 · 办理程度核对](条文补录2501.lean#L247) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 39 条 · 已有规定转致核对](条文补录3301.lean#L138) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 42 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L30) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 45 条 · 何时开始施行](条文补录14201.lean#L381) |
| [武汉市实施《中华人民共和国红十字会法》办法](原文/武汉市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a) | 26 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L804) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 4 条 · 可选事项正反记录核对](条文补录9701.lean#L532) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 6 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L488) · [第 8 条 · 职责分工事项](条文补录801.lean#L386) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 14 条 · 并列义务](条文补录401.lean#L795) · [第 15 条 · 可选办理方式](条文补录3101.lean#L194) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 18 条 · 及时办理](条文补录1201.lean#L286) · [第 19 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 21 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L96) · [第 22 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 26 条 · 何时开始施行](条文补录001.lean#L1750) |
| [武汉市工会条例](原文/武汉市工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e) | 45 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L65) · [第 2 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 5 条 · 义务](行为规范001.lean#L977) · [第 6 条 · 依规办理核对](条文补录3801.lean#L166) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 11 条 · 条件义务](条文补录401.lean#L860) · [第 12 条 · 数量上限](条文补录101.lean#L452) · [第 13 条 · 主体许可行为](条文补录901.lean#L454) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L237) · [第 15 条 · 普遍禁止](条文补录701.lean#L157) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 18 条 · 阶段义务](条文补录501.lean#L405) · [第 19 条 · 并列行为核对](条文补录2301.lean#L348) · [第 20 条 · 分句条件义务](条文补录601.lean#L833) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 25 条 · 期限余量](数值规则.lean#L465) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 27 条 · 组织职责核对](条文补录2801.lean#L351) · [第 28 条 · 及时办理](条文补录1201.lean#L351) · [第 29 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 31 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 32 条 · 阶段义务](条文补录501.lean#L418) · [第 33 条 · 各级职责](条文补录701.lean#L170) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 36 条 · 普遍禁止](条文补录701.lean#L183) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 40 条 · 办理管理主体](条文补录2201.lean#L441) · [第 41 条 · 任一情形](条文补录001.lean#L2332) · [第 42 条 · 条件义务](条文补录401.lean#L873) · [第 43 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 44 条 · 任一情形](条文补录001.lean#L2354) · [第 45 条 · 何时开始施行](条文补录14201.lean#L454) |
| [武汉市市容环境卫生管理条例](原文/武汉市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 8 条 · 各级职责](条文补录701.lean#L196) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 两项政策用词核对](条文补录6401.lean#L67) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 12 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L57) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 15 条 · 罚款区间](条文补录001.lean#L2375) · [第 16 条 · 标准规范核对](条文补录1401.lean#L351) · [第 17 条 · 制定编制主体](条文补录2201.lean#L454) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L161) · [第 19 条 · 罚款区间](条文补录001.lean#L2394) · [第 20 条 · 罚款区间](条文补录001.lean#L2409) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 22 条 · 罚款区间](条文补录001.lean#L2425) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 24 条 · 并列行为核对](条文补录2301.lean#L362) · [第 25 条 · 罚款区间](条文补录001.lean#L2441) · [第 26 条 · 罚款区间](条文补录001.lean#L2458) · [第 27 条 · 罚款区间](条文补录001.lean#L2473) · [第 28 条 · 罚款区间](条文补录001.lean#L2494) · [第 29 条 · 罚款区间](条文补录001.lean#L2508) · [第 30 条 · 罚款区间](条文补录001.lean#L2523) · [第 31 条 · 罚款区间](条文补录001.lean#L2539) · [第 32 条 · 罚款区间](条文补录001.lean#L2554) · [第 33 条 · 罚款区间](条文补录001.lean#L2569) · [第 34 条 · 正向行为及其限定核对](条文补录14817.lean#L28) · [第 35 条 · 罚款区间](条文补录001.lean#L2586) · [第 36 条 · 罚款区间](条文补录001.lean#L2601) · [第 37 条 · 及时办理](条文补录1201.lean#L364) · [第 38 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 40 条 · 罚款区间](条文补录001.lean#L2616) · [第 41 条 · 规定要求核对](条文补录1401.lean#L364) · [第 42 条 · 鼓励事项](条文补录1501.lean#L516) · [第 43 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 44 条 · 罚款区间](条文补录001.lean#L2632) · [第 45 条 · 规划方案核对](条文补录1401.lean#L377) · [第 46 条 · 罚款区间](数值规则.lean#L479) · [第 47 条 · 罚款区间](条文补录002.lean#L14) · [第 48 条 · 义务](行为规范001.lean#L984) · [第 49 条 · 义务](行为规范001.lean#L988) · [第 50 条 · 分句条件义务](条文补录601.lean#L846) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L859) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 53 条 · 条件授权分支核对](条文补录3701.lean#L222) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 55 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 56 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 57 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 58 条 · 何时开始施行](条文补录14201.lean#L468) |
| [武汉市府澴河流域保护条例](原文/武汉市府澴河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 并列原则核对](条文补录1401.lean#L390) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 8 条 · 公示公开要求](条文补录2401.lean#L115) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 10 条 · 义务](行为规范001.lean#L995) · [第 11 条 · 义务](行为规范001.lean#L999) · [第 12 条 · 条件义务](条文补录401.lean#L886) · [第 13 条 · 组织活动](条文补录1701.lean#L298) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 16 条 · 条件下的义务与禁止](条文补录601.lean#L885) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 18 条 · 义务和义务分句分别核对](条文补录10301.lean#L140) · [第 19 条 · 义务](行为规范001.lean#L1003) · [第 20 条 · 义务](行为规范001.lean#L1007) · [第 21 条 · 义务](行为规范001.lean#L1011) · [第 22 条 · 标准规范核对](条文补录1401.lean#L403) · [第 23 条 · 义务](行为规范001.lean#L1015) · [第 24 条 · 推动职责核对](条文补录2801.lean#L364) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 26 条 · 并列两项任务](条文补录1101.lean#L312) · [第 27 条 · 并列两项任务](条文补录1101.lean#L325) · [第 28 条 · 义务](行为规范001.lean#L1019) · [第 29 条 · 义务](行为规范001.lean#L1023) · [第 30 条 · 义务](行为规范001.lean#L1027) · [第 31 条 · 并列三项任务](条文补录1101.lean#L338) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 33 条 · 组织开展活动](条文补录1701.lean#L311) · [第 34 条 · 义务](行为规范001.lean#L1031) · [第 35 条 · 并列行为核对](条文补录2301.lean#L376) · [第 36 条 · 统筹职责核对](条文补录2801.lean#L377) · [第 37 条 · 义务](行为规范001.lean#L1035) · [第 38 条 · 义务](行为规范001.lean#L1039) · [第 39 条 · 办理程度核对](条文补录2501.lean#L273) · [第 40 条 · 与字限定与同案行为核对](条文补录8101.lean#L176) · [第 41 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 42 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 43 条 · 义务](行为规范001.lean#L1043) · [第 44 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 45 条 · 许可条件与依据](条文补录2101.lean#L181) · [第 46 条 · 已有规定转致核对](条文补录3301.lean#L152) · [第 47 条 · 罚款区间](条文补录002.lean#L27) · [第 48 条 · 罚款区间](数值规则.lean#L492) · [第 49 条 · 分句条件义务](条文补录601.lean#L898) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 51 条 · 何时开始施行](条文补录002.lean#L40) |
| [武汉市志愿服务条例](原文/武汉市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L1079) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L493) · [第 6 条 · 职责分工事项](条文补录801.lean#L476) · [第 7 条 · 并列两项任务](条文补录1101.lean#L351) · [第 8 条 · 鼓励事项](条文补录1501.lean#L558) · [第 9 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 10 条 · 可选议事与提交程序](条文补录3101.lean#L222) · [第 11 条 · 清单权利适用](条文补录2001.lean#L307) · [第 12 条 · 阶段义务](条文补录501.lean#L470) · [第 13 条 · 分项义务](条文补录301.lean#L1095) · [第 14 条 · 义务](行为规范001.lean#L1050) · [第 15 条 · 义务](行为规范001.lean#L1054) · [第 16 条 · 分项义务](条文补录301.lean#L1117) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 18 条 · 列明范围的单向归入](条文补录19401.lean#L52) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 21 条 · 分项义务](条文补录301.lean#L1141) · [第 22 条 · 任一情形](条文补录002.lean#L53) · [第 23 条 · 分项义务](条文补录301.lean#L1161) · [第 24 条 · 义务](行为规范001.lean#L1058) · [第 25 条 · 办理程度核对](条文补录2501.lean#L299) · [第 26 条 · 阶段义务](条文补录501.lean#L483) · [第 27 条 · 阶段义务](条文补录501.lean#L496) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 29 条 · 鼓励事项](条文补录1501.lean#L572) · [第 30 条 · 鼓励事项](条文补录1501.lean#L586) · [第 31 条 · 列明范围的单向归入](条文补录19401.lean#L74) · [第 32 条 · 并列依据核对](条文补录2301.lean#L390) · [第 33 条 · 并列两项任务](条文补录1101.lean#L364) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 36 条 · 条件许可行为](条文补录901.lean#L467) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 39 条 · 鼓励事项](条文补录1501.lean#L600) · [第 40 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 42 条 · 分句条件义务](条文补录601.lean#L937) · [第 43 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L209) · [第 44 条 · 责令事项核对](条文补录2601.lean#L68) · [第 45 条 · 追责前提及认定核对](条文补录13701.lean#L155) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 48 条 · 可选办理方式](条文补录3101.lean#L236) · [第 49 条 · 释义的正向归入](条文补录21201.lean#L78) · [第 50 条 · 何时开始施行](条文补录14201.lean#L496) |
| [武汉市房屋安全管理条例](原文/武汉市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 4 条 · 直接负责事项](条文补录801.lean#L491) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L1065) · [第 8 条 · 制定编制主体](条文补录2201.lean#L493) · [第 9 条 · 义务](行为规范001.lean#L1069) · [第 10 条 · 义务](行为规范001.lean#L1073) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 12 条 · 义务](行为规范001.lean#L1077) · [第 13 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 14 条 · 清单义务适用](条文补录2001.lean#L321) · [第 15 条 · 分项禁止](条文补录301.lean#L1185) · [第 16 条 · 条件义务](条文补录401.lean#L912) · [第 17 条 · 清单义务适用](条文补录2001.lean#L335) · [第 18 条 · 分项义务](条文补录301.lean#L1209) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L250) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L950) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 26 条 · 义务](行为规范001.lean#L1081) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 28 条 · 条件义务](条文补录401.lean#L925) · [第 29 条 · 周期办理](条文补录1201.lean#L390) · [第 30 条 · 可选办理方式](条文补录3101.lean#L250) · [第 31 条 · 义务](行为规范001.lean#L1085) · [第 32 条 · 立即办理](条文补录1201.lean#L403) · [第 33 条 · 条件义务](条文补录401.lean#L938) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L963) · [第 35 条 · 并列义务](条文补录401.lean#L951) · [第 36 条 · 义务](行为规范001.lean#L1089) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L976) · [第 38 条 · 并列两项任务](条文补录1101.lean#L377) · [第 39 条 · 阶段义务](条文补录501.lean#L509) · [第 40 条 · 义务](行为规范001.lean#L1093) · [第 41 条 · 分句条件义务](条文补录601.lean#L989) · [第 42 条 · 列举情形之一](条文补录301.lean#L1232) · [第 43 条 · 并列两项任务](条文补录1101.lean#L390) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L181) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 46 条 · 并列两项任务](条文补录1101.lean#L403) · [第 47 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 49 条 · 根据实际情况办理](条文补录1801.lean#L298) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 51 条 · 条件许可行为](条文补录901.lean#L480) · [第 52 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 53 条 · 罚款区间](条文补录002.lean#L73) · [第 54 条 · 罚款区间](数值规则.lean#L505) · [第 55 条 · 罚款区间](条文补录002.lean#L86) · [第 56 条 · 罚款区间](条文补录002.lean#L100) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 59 条 · 释义的正向归入](条文补录21201.lean#L100) · [第 60 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 61 条 · 何时开始施行](条文补录14201.lean#L510) |
| [武汉市托育服务促进条例](原文/武汉市托育服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域和事项](条文补录301.lean#L1251) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 6 条 · 义务](行为规范001.lean#L1100) · [第 7 条 · 直接负责事项](条文补录801.lean#L521) · [第 8 条 · 支持职责核对](条文补录2801.lean#L403) · [第 9 条 · 义务](行为规范001.lean#L1104) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 12 条 · 层级履行核对](条文补录4701.lean#L343) · [第 13 条 · 分句条件义务](条文补录601.lean#L1002) · [第 14 条 · 支持事项](条文补录1501.lean#L614) · [第 15 条 · 义务](行为规范001.lean#L1108) · [第 16 条 · 可选行为记录](条文补录9901.lean#L221) · [第 17 条 · 规定要求核对](条文补录1401.lean#L429) · [第 18 条 · 层级履行核对](条文补录4701.lean#L358) · [第 19 条 · 义务](行为规范001.lean#L1112) · [第 20 条 · 支持事项](条文补录1501.lean#L628) · [第 21 条 · 支持事项](条文补录1501.lean#L642) · [第 22 条 · 可选行为记录](条文补录9901.lean#L240) · [第 23 条 · 支持事项](条文补录1501.lean#L656) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L670) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L684) · [第 28 条 · 义务](行为规范001.lean#L1116) · [第 29 条 · 条件禁止](条文补录401.lean#L964) · [第 30 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L83) · [第 31 条 · 义务](行为规范001.lean#L1120) · [第 32 条 · 义务](行为规范001.lean#L1124) · [第 33 条 · 义务](行为规范001.lean#L1128) · [第 34 条 · 义务](行为规范001.lean#L1132) · [第 35 条 · 报告报送要求](条文补录2401.lean#L141) · [第 36 条 · 义务](行为规范001.lean#L1136) · [第 37 条 · 并列两项任务](条文补录1101.lean#L416) · [第 38 条 · 职责分工事项](条文补录801.lean#L536) · [第 39 条 · 加强工作](条文补录1701.lean#L324) · [第 40 条 · 已有规定转致核对](条文补录3301.lean#L166) · [第 41 条 · 倍数罚款](条文补录101.lean#L495) · [第 42 条 · 罚款区间](条文补录002.lean#L113) · [第 43 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 44 条 · 罚款区间](数值规则.lean#L518) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 46 条 · 何时开始施行](条文补录002.lean#L131) |
| [武汉市政府投资项目审计条例](原文/武汉市政府投资项目审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L342) · [第 4 条 · 职责分工事项](条文补录801.lean#L596) · [第 5 条 · 报告报送要求](条文补录2401.lean#L154) · [第 6 条 · 义务](行为规范002.lean#L35) · [第 7 条 · 并列方式核对](条文补录2301.lean#L418) · [第 8 条 · 办理管理主体](条文补录2201.lean#L506) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 10 条 · 日数余量](条文补录002.lean#L278) · [第 11 条 · 并列义务](条文补录401.lean#L1029) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 14 条 · 义务](行为规范002.lean#L39) · [第 15 条 · 并列行为核对](条文补录2301.lean#L432) · [第 16 条 · 逐项可选行为核对](条文补录7901.lean#L85) · [第 17 条 · 日数余量](条文补录002.lean#L291) · [第 18 条 · 条件许可行为](条文补录901.lean#L545) · [第 19 条 · 期限余量](数值规则.lean#L572) · [第 20 条 · 列举情形之一](条文补录301.lean#L1376) · [第 21 条 · 义务](行为规范002.lean#L43) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 23 条 · 罚款区间](条文补录002.lean#L314) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 25 条 · 列举行为行政处分核对](条文补录3401.lean#L82) · [第 26 条 · 参照依据与可比性记录](条文补录13501.lean#L58) · [第 27 条 · 何时开始施行](条文补录14201.lean#L538) |
| [武汉市文化市场管理办法](原文/武汉市文化市场管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3) | 34 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L357) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L297) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 8 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 9 条 · 按分工核对职责与配合记录](条文补录14805.lean#L11) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 11 条 · 全部条件](条文补录002.lean#L327) · [第 12 条 · 禁止](行为规范002.lean#L50) · [第 13 条 · 经准许或通过后的事项时序](条文补录11201.lean#L84) · [第 14 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L120) · [第 15 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 18 条 · 禁止行为](条文补录002.lean#L345) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L266) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 21 条 · 前件合读与禁止行为](条文补录15301.lean#L659) · [第 22 条 · 明示途径核对](条文补录2701.lean#L259) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 24 条 · 列举条件择一核对](条文补录4201.lean#L137) · [第 25 条 · 罚款区间](条文补录002.lean#L365) · [第 26 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 27 条 · 司法机关追究分支](条文补录1001.lean#L663) · [第 28 条 · 罚款区间](数值规则.lean#L586) · [第 29 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L215) · [第 30 条 · 责任承担和处理环节的核对](条文补录32301.lean#L8) · [第 31 条 · 处分对象及认定核对](条文补录13701.lean#L227) · [第 32 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [第 33 条 · 办理管理主体](条文补录2201.lean#L519) · [第 34 条 · 何时开始施行](条文补录14201.lean#L552) |
| [武汉市文明行为促进条例](原文/武汉市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 地域和事项](条文补录301.lean#L1399) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L584) · [第 4 条 · 分项义务](条文补录301.lean#L1415) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 6 条 · 规定要求核对](条文补录1401.lean#L442) · [第 7 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 10 条 · 义务](行为规范001.lean#L99) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 14 条 · 义务](行为规范001.lean#L103) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L264) · [第 20 条 · 并列两项任务](条文补录1101.lean#L598) · [第 21 条 · 鼓励事项](条文补录1501.lean#L782) · [第 22 条 · 并列三项任务](条文补录1101.lean#L611) · [第 23 条 · 明示途径核对](条文补录2701.lean#L272) · [第 24 条 · 可选办理方式](条文补录3101.lean#L278) · [第 25 条 · 支持事项](条文补录1501.lean#L796) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 29 条 · 义务](行为规范001.lean#L107) · [第 30 条 · 明示途径核对](条文补录2701.lean#L285) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 32 条 · 并列两项任务](条文补录1101.lean#L624) · [第 33 条 · 义务](行为规范001.lean#L111) · [第 34 条 · 及时办理](条文补录1201.lean#L455) · [第 35 条 · 条件与规范方向核对](条文补录14807.lean#L11) · [第 36 条 · 条件许可行为](条文补录901.lean#L558) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L636) · [第 40 条 · 义务](行为规范001.lean#L115) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 44 条 · 处罚条件及认定核对](条文补录13701.lean#L245) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 46 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 47 条 · 释义的正向归入](条文补录21201.lean#L122) · [第 48 条 · 何时开始施行](条文补录14201.lean#L569) |
| [武汉市文物保护若干规定](原文/武汉市文物保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L246) · [第 2 条 · 地域和事项](条文补录301.lean#L1437) · [第 3 条 · 直接负责事项](条文补录801.lean#L611) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L324) · [第 6 条 · 决定审批主体](条文补录2201.lean#L532) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 8 条 · 义务](行为规范002.lean#L57) · [第 9 条 · 禁止行为](条文补录002.lean#L382) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 11 条 · 阶段义务](条文补录501.lean#L522) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L1041) · [第 13 条 · 阶段义务](条文补录501.lean#L535) · [第 14 条 · 义务](行为规范002.lean#L61) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L1054) · [第 16 条 · 条件义务](条文补录401.lean#L1042) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L206) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 20 条 · 免费办理](条文补录1201.lean#L468) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 22 条 · 罚款区间](数值规则.lean#L599) · [第 23 条 · 履职行为行政处分核对](条文补录3401.lean#L110) · [第 24 条 · 何时开始施行](条文补录14201.lean#L583) |
| [武汉市旅游条例](原文/武汉市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L208) · [第 3 条 · 并列原则核对](条文补录1401.lean#L455) · [第 4 条 · 会同办理](条文补录1201.lean#L481) · [第 5 条 · 并列两项任务](条文补录1101.lean#L637) · [第 6 条 · 义务](行为规范002.lean#L68) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L662) · [第 8 条 · 层级履行核对](条文补录4701.lean#L433) · [第 9 条 · 并列三项任务](条文补录1101.lean#L650) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 11 条 · 义务](行为规范002.lean#L72) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 13 条 · 奖励适用对象核对](条文补录4801.lean#L87) · [第 14 条 · 义务](行为规范002.lean#L76) · [第 15 条 · 办理程度核对](条文补录2501.lean#L351) · [第 16 条 · 义务](行为规范002.lean#L80) · [第 17 条 · 义务](行为规范002.lean#L84) · [第 18 条 · 义务](行为规范002.lean#L88) · [第 19 条 · 义务](行为规范002.lean#L92) · [第 20 条 · 会同办理](条文补录1201.lean#L507) · [第 21 条 · 义务](行为规范002.lean#L96) · [第 22 条 · 义务](行为规范002.lean#L100) · [第 23 条 · 义务](行为规范002.lean#L104) · [第 24 条 · 义务](行为规范002.lean#L108) · [第 25 条 · 规划方案核对](条文补录1401.lean#L468) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 27 条 · 义务](行为规范002.lean#L112) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 29 条 · 义务](行为规范002.lean#L116) · [第 30 条 · 数量下限](条文补录101.lean#L548) · [第 31 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L79) · [第 32 条 · 条件义务](条文补录401.lean#L1055) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 34 条 · 标准规范核对](条文补录1401.lean#L481) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 37 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 38 条 · 条件权利行使](条文补录901.lean#L571) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 40 条 · 条件权利行使](条文补录901.lean#L584) · [第 41 条 · 普遍禁止](条文补录701.lean#L209) · [第 42 条 · 义务](行为规范002.lean#L120) · [第 43 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 45 条 · 义务](行为规范002.lean#L124) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 47 条 · 条件义务](条文补录401.lean#L1068) · [第 48 条 · 义务](行为规范002.lean#L128) · [第 49 条 · 鼓励事项](条文补录1501.lean#L810) · [第 50 条 · 义务](行为规范002.lean#L132) · [第 51 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 52 条 · 义务](行为规范002.lean#L136) · [第 53 条 · 期限余量](数值规则.lean#L616) · [第 54 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 55 条 · 罚款区间](条文补录002.lean#L401) · [第 56 条 · 罚款区间](条文补录002.lean#L416) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 58 条 · 条件许可行为](条文补录901.lean#L597) · [第 59 条 · 列举行为行政处分核对](条文补录3401.lean#L124) · [第 60 条 · 释义的正向归入](条文补录21201.lean#L144) · [第 61 条 · 何时开始施行](条文补录14201.lean#L597) |
| [武汉市智能网联汽车发展促进条例](原文/武汉市智能网联汽车发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L264) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范002.lean#L143) · [第 5 条 · 直接负责事项](条文补录801.lean#L626) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L824) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 9 条 · 并列四项任务](条文补录1101.lean#L663) · [第 10 条 · 义务](行为规范002.lean#L147) · [第 11 条 · 支持职责核对](条文补录2801.lean#L455) · [第 12 条 · 义务](行为规范002.lean#L151) · [第 13 条 · 并列三项任务](条文补录1101.lean#L676) · [第 14 条 · 并列三项任务](条文补录1101.lean#L689) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 16 条 · 支持事项](条文补录1501.lean#L838) · [第 17 条 · 义务](行为规范002.lean#L155) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 19 条 · 义务](行为规范002.lean#L159) · [第 20 条 · 支持事项](条文补录1501.lean#L852) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 24 条 · 义务](行为规范002.lean#L163) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L377) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 27 条 · 支持事项](条文补录1501.lean#L866) · [第 28 条 · 支持事项](条文补录1501.lean#L880) · [第 29 条 · 并列两项任务](条文补录1101.lean#L702) · [第 30 条 · 并列行为核对](条文补录2301.lean#L446) · [第 31 条 · 义务](行为规范002.lean#L167) · [第 32 条 · 义务](行为规范002.lean#L171) · [第 33 条 · 义务](行为规范002.lean#L175) · [第 34 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L45) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 36 条 · 立即办理](条文补录1201.lean#L520) · [第 37 条 · 条件许可行为](条文补录901.lean#L610) · [第 38 条 · 前件合读与选择办理](条文补录15301.lean#L695) · [第 39 条 · 层级履行核对](条文补录4701.lean#L448) · [第 40 条 · 支持事项](条文补录1501.lean#L894) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 43 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 44 条 · 鼓励事项](条文补录1501.lean#L908) · [第 45 条 · 加强工作](条文补录1701.lean#L363) · [第 46 条 · 层级履行核对](条文补录4701.lean#L463) · [第 47 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [第 48 条 · 何时开始施行](条文补录002.lean#L431) |
| [武汉市未成年人保护条例](原文/武汉市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 未满周岁](条文补录101.lean#L560) · [第 3 条 · 并列三项任务](条文补录1101.lean#L715) · [第 4 条 · 村居委员会职责](条文补录701.lean#L222) · [第 5 条 · 分项义务](条文补录301.lean#L1453) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 7 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 8 条 · 未满周岁](条文补录101.lean#L571) · [第 9 条 · 分句条件义务](条文补录601.lean#L1067) · [第 10 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 11 条 · 分句条件义务](条文补录601.lean#L1080) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L372) · [第 13 条 · 义务](行为规范002.lean#L182) · [第 14 条 · 实施事项](条文补录1701.lean#L376) · [第 15 条 · 义务](行为规范002.lean#L186) · [第 16 条 · 义务](行为规范002.lean#L190) · [第 17 条 · 义务](行为规范002.lean#L194) · [第 18 条 · 义务](行为规范002.lean#L198) · [第 19 条 · 条件义务](条文补录401.lean#L1081) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 22 条 · 义务](行为规范002.lean#L202) · [第 23 条 · 数量下限](条文补录101.lean#L583) · [第 24 条 · 禁止行为](条文补录002.lean#L444) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 27 条 · 并列两项任务](条文补录1101.lean#L728) · [第 28 条 · 义务与禁止](条文补录601.lean#L1093) · [第 29 条 · 义务](行为规范002.lean#L206) · [第 30 条 · 义务](行为规范002.lean#L210) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L701) · [第 32 条 · 义务](行为规范002.lean#L214) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 35 条 · 加强工作](条文补录1701.lean#L389) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 37 条 · 单独分句中的选择办理](条文补录16401.lean#L155) · [第 38 条 · 未满周岁](条文补录101.lean#L597) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 41 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 43 条 · 义务](行为规范002.lean#L218) · [第 44 条 · 义务](行为规范002.lean#L222) · [第 45 条 · 义务](行为规范002.lean#L226) · [第 46 条 · 义务和义务分句分别核对](条文补录10301.lean#L156) · [第 47 条 · 前件合读与禁止行为](条文补录15301.lean#L785) · [第 48 条 · 依指定依据办理](条文补录1201.lean#L533) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 50 条 · 两项禁止](条文补录601.lean#L1106) · [第 51 条 · 未满周岁](条文补录101.lean#L609) · [第 52 条 · 条件下的义务与禁止](条文补录601.lean#L1119) · [第 53 条 · 分句条件禁止](条文补录601.lean#L1132) · [第 54 条 · 事项发生阶段核对](条文补录7001.lean#L131) · [第 55 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 56 条 · 年满周岁](条文补录101.lean#L622) · [第 57 条 · 加强工作](条文补录1701.lean#L402) · [第 58 条 · 明示前提的承办核对](条文补录10601.lean#L97) · [第 59 条 · 义务](行为规范002.lean#L230) · [第 60 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 61 条 · 条件下的两项义务](条文补录601.lean#L1145) · [第 62 条 · 条件许可行为](条文补录901.lean#L623) · [第 63 条 · 及时办理](条文补录1201.lean#L546) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 65 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 66 条 · 罚款区间](数值规则.lean#L631) · [第 67 条 · 责令事项核对](条文补录2601.lean#L82) · [第 68 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 69 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 70 条 · 何时开始施行](条文补录14201.lean#L611) |
| [武汉市机动车和非道路移动机械排气污染防治条例](原文/武汉市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L190) · [第 5 条 · 职责分工事项](条文补录801.lean#L641) · [第 6 条 · 加强工作](条文补录1701.lean#L415) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L259) · [第 10 条 · 及时办理](条文补录1201.lean#L559) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 12 条 · 制定编制主体](条文补录2201.lean#L545) · [第 13 条 · 可选办理方式](条文补录3101.lean#L292) · [第 14 条 · 义务](行为规范002.lean#L252) · [第 15 条 · 标准规范核对](条文补录1401.lean#L494) · [第 16 条 · 义务](行为规范002.lean#L256) · [第 17 条 · 义务](行为规范002.lean#L260) · [第 18 条 · 分项义务](条文补录301.lean#L1478) · [第 19 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L232) · [第 20 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L249) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L320) · [第 22 条 · 期限余量](数值规则.lean#L658) · [第 23 条 · 主体权利行使](条文补录901.lean#L675) · [第 24 条 · 义务](行为规范002.lean#L264) · [第 25 条 · 义务](行为规范002.lean#L268) · [第 26 条 · 分句条件禁止](条文补录601.lean#L1158) · [第 27 条 · 许可条件与方式](条文补录2101.lean#L272) · [第 28 条 · 义务](行为规范002.lean#L272) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 30 条 · 义务](行为规范002.lean#L276) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 32 条 · 义务](行为规范002.lean#L280) · [第 33 条 · 鼓励事项](条文补录1501.lean#L922) · [第 34 条 · 工作日数余量](条文补录002.lean#L462) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L222) · [第 36 条 · 罚款区间](条文补录002.lean#L477) · [第 37 条 · 罚款区间](条文补录002.lean#L491) · [第 38 条 · 罚款区间](条文补录002.lean#L504) · [第 39 条 · 罚款区间](条文补录002.lean#L519) · [第 40 条 · 罚款区间](条文补录002.lean#L537) · [第 41 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 42 条 · 分项释义同一对象核对](条文补录9201.lean#L131) · [第 43 条 · 何时开始施行](条文补录14201.lean#L625) |
| [武汉市森林资源管理办法](原文/武汉市森林资源管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 3 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 4 条 · 可选行为记录](条文补录9901.lean#L259) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L387) · [第 6 条 · 按引导语核对前两项义务](条文补录16301.lean#L317) · [第 7 条 · 义务](行为规范002.lean#L287) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 9 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 10 条 · 条件许可行为](条文补录901.lean#L688) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 13 条 · 普遍禁止](条文补录701.lean#L235) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 16 条 · 首项明确行为的禁止行为](条文补录18401.lean#L181) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 18 条 · 制定编制主体](条文补录2201.lean#L571) · [第 19 条 · 鼓励事项](条文补录1501.lean#L936) · [第 20 条 · 各级职责](条文补录701.lean#L248) · [第 21 条 · 条件禁止](条文补录401.lean#L1094) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L468) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L389) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L401) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 26 条 · 义务](行为规范002.lean#L291) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 28 条 · 明示严禁分句的触发与排除](条文补录30201.lean#L55) · [第 29 条 · 义务](行为规范002.lean#L295) · [第 30 条 · 义务](行为规范002.lean#L299) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 35 条 · 条件义务](条文补录401.lean#L1107) · [第 36 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 37 条 · 任一情形](条文补录002.lean#L550) · [第 38 条 · 司法机关追究分支](条文补录1001.lean#L741) · [第 39 条 · 司法机关追究分支](条文补录1001.lean#L754) · [第 40 条 · 条件许可行为](条文补录901.lean#L701) · [第 41 条 · 司法机关追究分支](条文补录1001.lean#L767) · [第 42 条 · 何时开始施行](条文补录14201.lean#L656) |
| [武汉市气象灾害防御条例](原文/武汉市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1501) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L481) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 协助职责核对](条文补录2801.lean#L494) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 9 条 · 层级履行核对](条文补录4701.lean#L478) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 11 条 · 规划方案核对](条文补录1401.lean#L507) · [第 12 条 · 并列行为核对](条文补录2301.lean#L460) · [第 13 条 · 并列义务](条文补录401.lean#L1120) · [第 14 条 · 组织实施职责核对](条文补录2801.lean#L507) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L520) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 20 条 · 会同办理](条文补录1201.lean#L585) · [第 21 条 · 清单义务适用](条文补录2001.lean#L349) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L390) · [第 23 条 · 层级履行核对](条文补录4701.lean#L493) · [第 24 条 · 义务](行为规范002.lean#L306) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L740) · [第 28 条 · 层级履行核对](条文补录4701.lean#L508) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 30 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 31 条 · 普遍禁止](条文补录701.lean#L261) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 33 条 · 义务](行为规范002.lean#L310) · [第 34 条 · 鼓励事项](条文补录1501.lean#L950) · [第 35 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 36 条 · 罚款区间](数值规则.lean#L671) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 38 条 · 何时开始施行](条文补录14201.lean#L673) |
| [武汉市水资源保护条例](原文/武汉市水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L1579) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L117) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 7 条 · 并列原则核对](条文补录1401.lean#L520) · [第 8 条 · 分句条件义务](条文补录601.lean#L1184) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1197) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L324) · [第 11 条 · 阶段义务](条文补录501.lean#L561) · [第 12 条 · 层级履行核对](条文补录4701.lean#L523) · [第 13 条 · 义务](行为规范002.lean#L347) · [第 14 条 · 加强工作](条文补录1701.lean#L441) · [第 15 条 · 并列两项任务](条文补录1101.lean#L754) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 18 条 · 义务](行为规范002.lean#L351) · [第 19 条 · 条件义务](条文补录401.lean#L1159) · [第 20 条 · 义务](行为规范002.lean#L355) · [第 21 条 · 并列五项任务](条文补录1101.lean#L767) · [第 22 条 · 任一情形](条文补录002.lean#L634) · [第 23 条 · 分句条件义务](条文补录601.lean#L1210) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 25 条 · 义务](行为规范002.lean#L359) · [第 26 条 · 条件下的两项禁止](条文补录601.lean#L1223) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 28 条 · 义务](行为规范002.lean#L363) · [第 29 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 30 条 · 如实提供](条文补录1201.lean#L624) · [第 31 条 · 直接负责事项](条文补录801.lean#L686) · [第 32 条 · 义务](行为规范002.lean#L367) · [第 33 条 · 义务](行为规范002.lean#L371) · [第 34 条 · 并列三项任务](条文补录1101.lean#L780) · [第 35 条 · 条件义务](条文补录401.lean#L1172) · [第 36 条 · 阶段义务](条文补录501.lean#L574) · [第 37 条 · 加强工作](条文补录1701.lean#L454) · [第 38 条 · 层级履行核对](条文补录4701.lean#L538) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 40 条 · 并列三项任务](条文补录1101.lean#L793) · [第 41 条 · 加强工作](条文补录1701.lean#L467) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 44 条 · 层级履行核对](条文补录4701.lean#L553) · [第 45 条 · 组织实施主体](条文补录2201.lean#L584) · [第 46 条 · 并列义务](条文补录401.lean#L1185) · [第 47 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 48 条 · 列举行为处分核对](条文补录3401.lean#L138) · [第 49 条 · 罚款区间](条文补录002.lean#L654) · [第 50 条 · 罚款区间](条文补录002.lean#L668) · [第 51 条 · 罚款区间](条文补录002.lean#L682) · [第 52 条 · 罚款区间](数值规则.lean#L713) · [第 53 条 · 罚款区间](条文补录002.lean#L696) · [第 54 条 · 加强工作](条文补录1701.lean#L480) · [第 55 条 · 何时开始施行](条文补录14201.lean#L701) |
| [武汉市汉剧保护传承条例](原文/武汉市汉剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1596) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L284) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L533) · [第 6 条 · 直接负责事项](条文补录801.lean#L701) · [第 7 条 · 义务](行为规范002.lean#L378) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L964) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 10 条 · 层级履行核对](条文补录4701.lean#L568) · [第 11 条 · 办理程度核对](条文补录2501.lean#L403) · [第 12 条 · 义务](行为规范002.lean#L382) · [第 13 条 · 义务](行为规范002.lean#L386) · [第 14 条 · 鼓励事项](条文补录1501.lean#L978) · [第 15 条 · 义务](行为规范002.lean#L390) · [第 16 条 · 义务](行为规范002.lean#L394) · [第 17 条 · 义务](行为规范002.lean#L398) · [第 18 条 · 并列四项任务](条文补录1101.lean#L806) · [第 19 条 · 义务](行为规范002.lean#L402) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 21 条 · 支持事项](条文补录1501.lean#L992) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 23 条 · 并列两项任务](条文补录1101.lean#L819) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 29 条 · 义务](行为规范002.lean#L406) · [第 30 条 · 加强工作](条文补录1701.lean#L493) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 32 条 · 义务](行为规范002.lean#L410) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L236) · [第 34 条 · 罚款区间](数值规则.lean#L729) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 36 条 · 何时开始施行](条文补录002.lean#L710) |
| [武汉市测绘管理条例](原文/武汉市测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326) | 52 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1631) · [第 3 条 · 加强工作](条文补录1701.lean#L506) · [第 4 条 · 直接负责事项](条文补录801.lean#L716) · [第 5 条 · 职责分工事项](条文补录801.lean#L731) · [第 6 条 · 奖励适用对象核对](条文补录4801.lean#L147) · [第 7 条 · 规定要求核对](条文补录1401.lean#L533) · [第 8 条 · 义务和义务分句分别核对](条文补录10301.lean#L172) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L285) · [第 10 条 · 标准规范核对](条文补录1401.lean#L546) · [第 11 条 · 义务](行为规范002.lean#L428) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 13 条 · 义务和禁令分句分别核对](条文补录10301.lean#L188) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L431) · [第 17 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 18 条 · 义务](行为规范002.lean#L432) · [第 19 条 · 义务](行为规范002.lean#L436) · [第 20 条 · 分句条件义务](条文补录601.lean#L1262) · [第 21 条 · 条件义务](条文补录401.lean#L1237) · [第 22 条 · 义务](行为规范002.lean#L440) · [第 23 条 · 条件下的两项禁止](条文补录601.lean#L1275) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L650) · [第 25 条 · 义务](行为规范002.lean#L444) · [第 26 条 · 列举前两项分别核对](条文补录6101.lean#L130) · [第 27 条 · 阶段义务](条文补录501.lean#L587) · [第 28 条 · 义务与禁止](条文补录601.lean#L1288) · [第 29 条 · 条件义务](条文补录401.lean#L1250) · [第 30 条 · 分句条件义务](条文补录601.lean#L1301) · [第 31 条 · 分句条件义务](条文补录601.lean#L1314) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 33 条 · 并列三项任务](条文补录1101.lean#L845) · [第 34 条 · 义务](行为规范002.lean#L448) · [第 35 条 · 期限余量](数值规则.lean#L755) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 37 条 · 办理程度核对](条文补录2501.lean#L416) · [第 38 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 40 条 · 前件合读与禁止行为](条文补录15301.lean#L911) · [第 41 条 · 义务](行为规范002.lean#L452) · [第 42 条 · 分项义务](条文补录301.lean#L1647) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 44 条 · 条件义务](条文补录401.lean#L1263) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 46 条 · 任一情形](条文补录002.lean#L816) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 48 条 · 罚款区间](条文补录002.lean#L837) · [第 49 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 51 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [第 52 条 · 何时开始施行](条文补录14201.lean#L729) |
| [武汉市燃气管理条例](原文/武汉市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 义务](行为规范002.lean#L490) · [第 4 条 · 职责分工事项](条文补录801.lean#L761) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L818) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 7 条 · 义务](行为规范002.lean#L494) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 9 条 · 规划方案核对](条文补录1401.lean#L559) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L429) · [第 11 条 · 期限余量](数值规则.lean#L797) · [第 12 条 · 分句条件禁止](条文补录601.lean#L1327) · [第 13 条 · 分句条件义务](条文补录601.lean#L1340) · [第 14 条 · 日数余量](条文补录002.lean#L892) · [第 15 条 · 规定要求核对](条文补录1401.lean#L572) · [第 16 条 · 分项义务](条文补录301.lean#L1667) · [第 17 条 · 数量上限](条文补录101.lean#L647) · [第 18 条 · 分项义务](条文补录301.lean#L1690) · [第 19 条 · 义务与禁止](条文补录601.lean#L1353) · [第 20 条 · 分项义务](条文补录301.lean#L1715) · [第 21 条 · 义务](行为规范002.lean#L498) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L947) · [第 24 条 · 标准规范核对](条文补录1401.lean#L585) · [第 25 条 · 社会公开](条文补录1201.lean#L676) · [第 26 条 · 并列依据核对](条文补录2301.lean#L502) · [第 27 条 · 并列行为核对](条文补录2301.lean#L516) · [第 28 条 · 数量下限](条文补录101.lean#L663) · [第 29 条 · 并列义务](条文补录401.lean#L1289) · [第 30 条 · 禁止行为](条文补录002.lean#L907) · [第 31 条 · 两项禁止](条文补录601.lean#L1366) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 33 条 · 分句条件义务](条文补录601.lean#L1379) · [第 34 条 · 并列依据核对](条文补录2301.lean#L530) · [第 35 条 · 分句条件义务](条文补录601.lean#L1392) · [第 36 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 37 条 · 分项禁止](条文补录301.lean#L1736) · [第 38 条 · 义务](行为规范002.lean#L502) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L300) · [第 42 条 · 并列两项任务](条文补录1101.lean#L858) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L831) · [第 44 条 · 义务](行为规范002.lean#L506) · [第 45 条 · 义务](行为规范002.lean#L510) · [第 46 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 48 条 · 条件义务](条文补录401.lean#L1302) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 50 条 · 任一情形](条文补录002.lean#L926) · [第 51 条 · 任一情形](条文补录002.lean#L945) · [第 52 条 · 罚款区间](条文补录002.lean#L961) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 54 条 · 条件许可行为](条文补录901.lean#L753) · [第 55 条 · 列举行为处分核对](条文补录3401.lean#L180) · [第 56 条 · 释义的正向归入](条文补录21201.lean#L166) · [第 57 条 · 条内完整释义与用语一致性](条文补录19401.lean#L96) · [第 58 条 · 何时开始施行](条文补录18101.lean#L14) |
| [武汉市爱国卫生促进条例](原文/武汉市爱国卫生促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L300) · [第 2 条 · 地域和事项](条文补录301.lean#L1757) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 6 条 · 层级履行核对](条文补录4701.lean#L598) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 8 条 · 村居委员会职责](条文补录701.lean#L300) · [第 9 条 · 并列五项任务](条文补录1101.lean#L871) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L546) · [第 11 条 · 直接负责事项](条文补录801.lean#L776) · [第 12 条 · 并列三项任务](条文补录1101.lean#L884) · [第 13 条 · 并列两项任务](条文补录1101.lean#L897) · [第 14 条 · 并列三项任务](条文补录1101.lean#L910) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 16 条 · 并列两项任务](条文补录1101.lean#L923) · [第 17 条 · 支持职责核对](条文补录2801.lean#L559) · [第 18 条 · 并列三项任务](条文补录1101.lean#L936) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 20 条 · 层级履行核对](条文补录4701.lean#L613) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L844) · [第 22 条 · 并列六项任务](条文补录1101.lean#L949) · [第 23 条 · 组织开展活动](条文补录1701.lean#L519) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L857) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L1034) · [第 29 条 · 结合特定情况办理](条文补录1801.lean#L441) · [第 30 条 · 办理程度核对](条文补录2501.lean#L442) · [第 31 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 32 条 · 层级履行核对](条文补录4701.lean#L628) · [第 33 条 · 组织开展活动](条文补录1701.lean#L532) · [第 34 条 · 组织职责核对](条文补录2801.lean#L572) · [第 35 条 · 结合情形核对](条文补录2701.lean#L363) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L306) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L870) · [第 38 条 · 分句条件义务](条文补录601.lean#L1405) · [第 39 条 · 条件禁止](条文补录401.lean#L1315) · [第 40 条 · 单独分句中的履行义务](条文补录16401.lean#L227) · [第 41 条 · 释义的正向归入](条文补录21201.lean#L188) · [第 42 条 · 何时开始施行](条文补录002.lean#L974) |
| [武汉市物业管理条例](原文/武汉市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L1775) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 村居委员会职责](条文补录701.lean#L313) · [第 5 条 · 直接负责事项](条文补录801.lean#L791) · [第 6 条 · 制度建立和完善分项核对](条文补录7201.lean#L176) · [第 7 条 · 义务](行为规范002.lean#L517) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 9 条 · 义务](行为规范002.lean#L521) · [第 10 条 · 义务](行为规范002.lean#L525) · [第 11 条 · 期限余量](数值规则.lean#L810) · [第 12 条 · 日数余量](条文补录002.lean#L987) · [第 13 条 · 条件义务](条文补录401.lean#L1328) · [第 14 条 · 条件权利行使](条文补录901.lean#L766) · [第 15 条 · 分句条件义务](条文补录601.lean#L1418) · [第 16 条 · 日数余量](条文补录002.lean#L1004) · [第 17 条 · 明确事项核对](条文补录3001.lean#L77) · [第 18 条 · 阶段义务](条文补录501.lean#L613) · [第 19 条 · 分句条件禁止](条文补录601.lean#L1431) · [第 20 条 · 日数余量](条文补录002.lean#L1020) · [第 21 条 · 主体许可行为](条文补录901.lean#L779) · [第 22 条 · 条件许可行为](条文补录901.lean#L792) · [第 23 条 · 列举条件择一核对](条文补录4201.lean#L207) · [第 24 条 · 工作日数余量](条文补录002.lean#L1040) · [第 25 条 · 日数余量](条文补录002.lean#L1055) · [第 26 条 · 日数余量](条文补录002.lean#L1069) · [第 27 条 · 列举情形之一](条文补录301.lean#L1792) · [第 28 条 · 分句条件义务](条文补录601.lean#L1444) · [第 29 条 · 并列两项任务](条文补录1101.lean#L962) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 31 条 · 日数余量](条文补录002.lean#L1097) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L143) · [第 34 条 · 分项义务](条文补录301.lean#L1811) · [第 35 条 · 日数余量](条文补录002.lean#L1114) · [第 36 条 · 列举情形之一](条文补录301.lean#L1837) · [第 37 条 · 条件义务](条文补录401.lean#L1341) · [第 38 条 · 日数余量](条文补录002.lean#L1129) · [第 39 条 · 分句条件义务](条文补录601.lean#L1457) · [第 40 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L113) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 42 条 · 义务](行为规范002.lean#L529) · [第 43 条 · 日数余量](条文补录002.lean#L1144) · [第 44 条 · 首项核对办理要求](条文补录17501.lean#L159) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 46 条 · 任一情形](条文补录002.lean#L1159) · [第 47 条 · 并列两项任务](条文补录1101.lean#L975) · [第 48 条 · 分句条件义务](条文补录601.lean#L1470) · [第 49 条 · 义务](行为规范002.lean#L533) · [第 50 条 · 数量上限](条文补录101.lean#L675) · [第 51 条 · 单项禁止记录核对](条文补录10101.lean#L132) · [第 52 条 · 阶段义务](条文补录501.lean#L626) · [第 53 条 · 分项禁止](条文补录301.lean#L1863) · [第 54 条 · 并列两项任务](条文补录1101.lean#L988) · [第 55 条 · 阶段义务](条文补录501.lean#L639) · [第 56 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 57 条 · 条件义务](条文补录401.lean#L1354) · [第 58 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 59 条 · 并列原则核对](条文补录1401.lean#L598) · [第 60 条 · 义务](行为规范002.lean#L537) · [第 61 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 62 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 63 条 · 数量上限](条文补录101.lean#L690) · [第 64 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 65 条 · 阶段义务](条文补录501.lean#L652) · [第 66 条 · 两项禁止](条文补录601.lean#L1483) · [第 67 条 · 规定要求核对](条文补录1401.lean#L611) · [第 68 条 · 条件义务](条文补录401.lean#L1367) · [第 69 条 · 分项义务](条文补录301.lean#L1894) · [第 70 条 · 建立与健全事项](条文补录1601.lean#L883) · [第 71 条 · 阶段义务](条文补录501.lean#L665) · [第 72 条 · 义务](行为规范002.lean#L541) · [第 73 条 · 已有规定转致核对](条文补录3301.lean#L264) · [第 74 条 · 限期指令核对](条文补录2601.lean#L96) · [第 75 条 · 罚款区间](条文补录002.lean#L1178) · [第 76 条 · 罚款上限](条文补录101.lean#L704) · [第 77 条 · 罚款区间](条文补录002.lean#L1191) · [第 78 条 · 罚款区间](条文补录002.lean#L1205) · [第 79 条 · 罚款区间](条文补录002.lean#L1223) · [第 80 条 · 及时办理](条文补录1201.lean#L689) · [第 81 条 · 罚款区间](条文补录002.lean#L1236) · [第 82 条 · 列举行为处分核对](条文补录3401.lean#L194) · [第 83 条 · 何时开始施行](条文补录002.lean#L1249) |
| [武汉市科技创新促进条例](原文/武汉市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域和事项](条文补录301.lean#L1979) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 4 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 5 条 · 并列行为核对](条文补录2301.lean#L558) · [第 6 条 · 职责分工事项](条文补录801.lean#L821) · [第 7 条 · 办理程度核对](条文补录2501.lean#L481) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 10 条 · 义务](行为规范002.lean#L680) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 14 条 · 鼓励事项](条文补录1501.lean#L1174) · [第 15 条 · 义务](行为规范002.lean#L684) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L1188) · [第 18 条 · 并列四项任务](条文补录1101.lean#L1066) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1202) · [第 20 条 · 比例下限](条文补录101.lean#L727) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 22 条 · 义务](行为规范002.lean#L688) · [第 23 条 · 支持事项](条文补录1501.lean#L1216) · [第 24 条 · 义务](行为规范002.lean#L692) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 26 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [第 27 条 · 为字限定与同案行为核对](条文补录8101.lean#L266) · [第 28 条 · 义务](行为规范002.lean#L696) · [第 29 条 · 义务](行为规范002.lean#L700) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L281) · [第 32 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L9) · [第 33 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L468) · [第 35 条 · 健全或完善事项](条文补录1601.lean#L935) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 37 条 · 会同办理](条文补录1201.lean#L754) · [第 38 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 39 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 41 条 · 条件义务](条文补录401.lean#L1393) · [第 42 条 · 条件许可行为](条文补录901.lean#L844) · [第 43 条 · 条件许可行为](条文补录901.lean#L857) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 45 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 46 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 47 条 · 义务](行为规范002.lean#L704) · [第 48 条 · 任一情形](条文补录002.lean#L1415) · [第 49 条 · 单独分句中的禁止行为](条文补录16401.lean#L263) · [第 50 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L221) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 53 条 · 何时开始施行](条文补录14201.lean#L757) |
| [武汉市精神卫生条例](原文/武汉市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 职责分工事项](条文补录801.lean#L836) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 8 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 9 条 · 制定编制主体](条文补录2201.lean#L597) · [第 10 条 · 会同办理](条文补录1201.lean#L767) · [第 11 条 · 义务](行为规范002.lean#L711) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 13 条 · 普遍禁止](条文补录701.lean#L326) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 16 条 · 村居委员会职责](条文补录701.lean#L339) · [第 17 条 · 层级履行核对](条文补录4701.lean#L658) · [第 18 条 · 义务](行为规范002.lean#L715) · [第 19 条 · 义务](行为规范002.lean#L719) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 21 条 · 义务](行为规范002.lean#L723) · [第 22 条 · 条件许可行为](条文补录901.lean#L870) · [第 23 条 · 义务](行为规范002.lean#L727) · [第 24 条 · 义务](行为规范002.lean#L731) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L281) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 27 条 · 条件许可行为](条文补录901.lean#L883) · [第 28 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L334) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L351) · [第 30 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 31 条 · 分句条件义务](条文补录601.lean#L1509) · [第 32 条 · 分句条件义务](条文补录601.lean#L1522) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 34 条 · 义务](行为规范002.lean#L735) · [第 35 条 · 义务](行为规范002.lean#L739) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 37 条 · 义务](行为规范002.lean#L743) · [第 38 条 · 并列禁止记录核对](条文补录10101.lean#L152) · [第 39 条 · 条件义务](条文补录401.lean#L1406) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 41 条 · 分句条件义务](条文补录601.lean#L1535) · [第 42 条 · 完整引文语境下的行使权利](条文补录17801.lean#L101) · [第 43 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 44 条 · 权利和义务分句分别核对](条文补录10301.lean#L220) · [第 45 条 · 单独分句中的履行义务](条文补录16401.lean#L299) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 47 条 · 罚款区间](数值规则.lean#L853) · [第 48 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L46) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 50 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 51 条 · 何时开始施行](条文补录14201.lean#L771) |
| [武汉市终身学习促进条例](原文/武汉市终身学习促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域和事项](条文补录301.lean#L1995) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L354) · [第 4 条 · 原则适用核对](条文补录3801.lean#L208) · [第 5 条 · 村居委员会职责](条文补录701.lean#L352) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L494) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L507) · [第 8 条 · 逐年活动指定周核对](条文补录11301.lean#L26) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L162) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L948) · [第 12 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 13 条 · 加强工作](条文补录1701.lean#L571) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 16 条 · 义务](行为规范002.lean#L750) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L373) · [第 18 条 · 组织活动](条文补录1701.lean#L584) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 20 条 · 并列四项任务](条文补录1101.lean#L1105) · [第 21 条 · 义务](行为规范002.lean#L754) · [第 22 条 · 制定编制主体](条文补录2201.lean#L610) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 24 条 · 为字限定与同案行为核对](条文补录8101.lean#L296) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 26 条 · 义务](行为规范002.lean#L758) · [第 27 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L162) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 34 条 · 支持事项](条文补录1501.lean#L1286) · [第 35 条 · 并列义务](条文补录401.lean#L1419) · [第 36 条 · 何时开始施行](条文补录002.lean#L1430) |
| [武汉市见义勇为人员奖励和保护条例](原文/武汉市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L318) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L137) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 7 条 · 任一情形](条文补录002.lean#L1506) · [第 8 条 · 数量上限](条文补录101.lean#L743) · [第 9 条 · 分项义务](条文补录302.lean#L36) · [第 10 条 · 期限余量](数值规则.lean#L884) · [第 11 条 · 数量下限](条文补录101.lean#L759) · [第 12 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 14 条 · 制定编制主体](条文补录2201.lean#L636) · [第 15 条 · 单独分句中的选择办理](条文补录16401.lean#L317) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1314) · [第 17 条 · 会同办理](条文补录1201.lean#L819) · [第 18 条 · 分句条件义务](条文补录601.lean#L1561) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 20 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 21 条 · 对应履行行为与禁止行为](条文补录9501.lean#L117) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 23 条 · 分句条件义务](条文补录601.lean#L1574) · [第 24 条 · 分句条件义务](条文补录601.lean#L1587) · [第 25 条 · 分句条件义务](条文补录601.lean#L1600) · [第 26 条 · 行动优先性核对](条文补录2501.lean#L533) · [第 27 条 · 条件义务](条文补录401.lean#L1445) · [第 28 条 · 依法履行事项核对](条文补录5501.lean#L124) · [第 29 条 · 层级履行核对](条文补录4701.lean#L673) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 32 条 · 并列行为核对](条文补录2301.lean#L572) · [第 33 条 · 义务](行为规范002.lean#L811) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 35 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L263) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 37 条 · 任一情形](条文补录002.lean#L1523) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 39 条 · 何时开始施行](条文补录14201.lean#L785) |
| [武汉市轨道交通管理条例](原文/武汉市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域和事项](条文补录302.lean#L55) · [第 3 条 · 并列原则核对](条文补录1401.lean#L650) · [第 4 条 · 义务](行为规范002.lean#L818) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 6 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 7 条 · 直接负责事项](条文补录801.lean#L881) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L1039) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L492) · [第 12 条 · 义务](行为规范002.lean#L822) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L352) · [第 14 条 · 规划方案核对](条文补录1401.lean#L663) · [第 15 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L102) · [第 16 条 · 规定要求核对](条文补录1401.lean#L676) · [第 17 条 · 标准规范核对](条文补录1401.lean#L689) · [第 18 条 · 协调关系核对](条文补录2701.lean#L389) · [第 19 条 · 统筹职责核对](条文补录2801.lean#L611) · [第 20 条 · 分句条件义务](条文补录601.lean#L1613) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1626) · [第 22 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 23 条 · 阶段义务](条文补录501.lean#L678) · [第 24 条 · 义务](行为规范002.lean#L826) · [第 25 条 · 义务](行为规范002.lean#L830) · [第 26 条 · 数量下限](条文补录101.lean#L772) · [第 27 条 · 义务](行为规范002.lean#L834) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 29 条 · 义务](行为规范002.lean#L838) · [第 30 条 · 清单义务适用](条文补录2001.lean#L363) · [第 31 条 · 义务](行为规范002.lean#L842) · [第 32 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L120) · [第 33 条 · 义务](行为规范002.lean#L846) · [第 34 条 · 周期办理](条文补录1201.lean#L832) · [第 35 条 · 协调关系核对](条文补录2701.lean#L402) · [第 36 条 · 并列行为核对](条文补录2301.lean#L586) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 38 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L385) · [第 39 条 · 并列行为核对](条文补录2301.lean#L600) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L1639) · [第 41 条 · 配合职责核对](条文补录2801.lean#L624) · [第 42 条 · 期限余量](数值规则.lean#L898) · [第 43 条 · 义务](行为规范002.lean#L850) · [第 44 条 · 义务](行为规范002.lean#L854) · [第 45 条 · 义务](行为规范002.lean#L858) · [第 46 条 · 义务](行为规范002.lean#L862) · [第 47 条 · 义务和义务分句分别核对](条文补录10301.lean#L236) · [第 48 条 · 义务](行为规范002.lean#L866) · [第 49 条 · 直接负责事项](条文补录801.lean#L896) · [第 50 条 · 按项核对办理规定](条文补录9301.lean#L369) · [第 51 条 · 工作日数余量](条文补录002.lean#L1541) · [第 52 条 · 行动合法性核对](条文补录2501.lean#L546) · [第 53 条 · 单独分句中的选择办理](条文补录16401.lean#L335) · [第 54 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L368) · [第 55 条 · 条件义务](条文补录401.lean#L1458) · [第 56 条 · 义务](行为规范002.lean#L870) · [第 57 条 · 义务](行为规范002.lean#L874) · [第 58 条 · 义务](行为规范002.lean#L878) · [第 59 条 · 及时办理](条文补录1201.lean#L845) · [第 60 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 61 条 · 前件合读与选择办理](条文补录15301.lean#L1163) · [第 62 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 63 条 · 已有规定转致核对](条文补录3301.lean#L306) · [第 64 条 · 罚款区间](条文补录002.lean#L1559) · [第 65 条 · 罚款区间](条文补录002.lean#L1572) · [第 66 条 · 罚款区间](条文补录002.lean#L1589) · [第 67 条 · 罚款区间](条文补录002.lean#L1608) · [第 68 条 · 罚款上限](条文补录101.lean#L787) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 71 条 · 列明范围的单向归入](条文补录19401.lean#L132) · [第 72 条 · 何时开始施行](条文补录14201.lean#L799) |
| [武汉市院前医疗急救条例](原文/武汉市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed) | 41 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 地域和事项](条文补录302.lean#L124) · [第 3 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 4 条 · 直接负责事项](条文补录801.lean#L926) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 7 条 · 标准规范核对](条文补录1401.lean#L702) · [第 8 条 · 分项义务](条文补录302.lean#L141) · [第 9 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 10 条 · 分项义务](条文补录302.lean#L163) · [第 11 条 · 义务](行为规范002.lean#L903) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L1052) · [第 13 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 14 条 · 普遍禁止](条文补录701.lean#L378) · [第 15 条 · 义务](行为规范002.lean#L907) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L871) · [第 18 条 · 阶段义务](条文补录501.lean#L717) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 20 条 · 义务](行为规范002.lean#L911) · [第 21 条 · 义务](行为规范002.lean#L915) · [第 22 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 23 条 · 并列三项任务](条文补录1101.lean#L1131) · [第 24 条 · 社会公开](条文补录1201.lean#L884) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 26 条 · 加强工作](条文补录1701.lean#L597) · [第 27 条 · 阶段义务](条文补录501.lean#L730) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 29 条 · 阶段义务](条文补录501.lean#L743) · [第 30 条 · 义务](行为规范002.lean#L919) · [第 31 条 · 组织开展活动](条文补录1701.lean#L610) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 33 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L130) · [第 34 条 · 罚款区间](数值规则.lean#L947) · [第 35 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 36 条 · 处罚条件及认定核对](条文补录13701.lean#L353) · [第 37 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L147) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 39 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L385) · [第 40 条 · 释义的正向归入](条文补录21201.lean#L210) · [第 41 条 · 何时开始施行](条文补录14401.lean#L73) |
| [武汉市预算审查监督条例](原文/武汉市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 原则适用核对](条文补录3801.lean#L222) · [第 4 条 · 可选行为逐份记录核对](条文补录9101.lean#L516) · [第 5 条 · 阶段义务](条文补录501.lean#L756) · [第 6 条 · 逐年办理](条文补录1201.lean#L910) · [第 7 条 · 并列义务](条文补录401.lean#L1497) · [第 8 条 · 许可条件与方式](条文补录2101.lean#L311) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1704) · [第 10 条 · 层级履行核对](条文补录4701.lean#L688) · [第 11 条 · 层级履行核对](条文补录4701.lean#L703) · [第 12 条 · 义务](行为规范002.lean#L945) · [第 13 条 · 组织活动](条文补录1701.lean#L623) · [第 14 条 · 义务](行为规范002.lean#L949) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 16 条 · 日数余量](条文补录002.lean#L1637) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 18 条 · 义务](行为规范002.lean#L953) · [第 19 条 · 义务](行为规范002.lean#L957) · [第 20 条 · 及时办理](条文补录1201.lean#L923) · [第 21 条 · 义务](行为规范002.lean#L961) · [第 22 条 · 义务](行为规范002.lean#L965) · [第 23 条 · 按项核对审议与决定事项](条文补录9301.lean#L420) · [第 24 条 · 通知告知要求](条文补录2401.lean#L180) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L936) · [第 26 条 · 周期办理](条文补录1201.lean#L949) · [第 27 条 · 日数余量](条文补录002.lean#L1650) · [第 28 条 · 条件义务](条文补录401.lean#L1510) · [第 29 条 · 义务](行为规范002.lean#L969) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L480) · [第 31 条 · 办理程度核对](条文补录2501.lean#L585) · [第 32 条 · 逐项履行和适用性核对](条文补录7901.lean#L104) · [第 33 条 · 义务](行为规范002.lean#L973) · [第 34 条 · 义务](行为规范002.lean#L977) · [第 35 条 · 结合情形核对](条文补录2701.lean#L428) · [第 36 条 · 前件和对应事项之同时办理](条文补录19501.lean#L224) · [第 37 条 · 期限余量](数值规则.lean#L973) · [第 38 条 · 义务](行为规范002.lean#L981) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L1717) · [第 40 条 · 主体许可行为](条文补录901.lean#L948) · [第 41 条 · 义务](行为规范002.lean#L985) · [第 42 条 · 按项核对办理要求](条文补录9301.lean#L437) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L498) · [第 44 条 · 义务](行为规范002.lean#L989) · [第 45 条 · 义务](行为规范002.lean#L993) · [第 46 条 · 义务](行为规范002.lean#L997) · [第 47 条 · 义务](行为规范002.lean#L1001) · [第 48 条 · 依指定依据办理](条文补录1201.lean#L962) · [第 49 条 · 日数余量](条文补录002.lean#L1663) · [第 50 条 · 责任转致核对](条文补录3301.lean#L320) · [第 51 条 · 任一情形](条文补录002.lean#L1676) · [第 52 条 · 及时办理](条文补录1201.lean#L975) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 54 条 · 可选参照与事项核对](条文补录8501.lean#L165) · [第 55 条 · 何时开始施行](条文补录002.lean#L1696) |
| [武汉市预防职务犯罪工作条例](原文/武汉市预防职务犯罪工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 地域和事项](条文补录302.lean#L206) · [第 3 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 6 条 · 分项义务](条文补录302.lean#L223) · [第 7 条 · 并列行为核对](条文补录2301.lean#L614) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L480) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L402) · [第 10 条 · 限定方式与履行义务](条文补录13801.lean#L351) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 12 条 · 禁止行为](条文补录002.lean#L1709) · [第 13 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 14 条 · 分句条件义务](条文补录601.lean#L1730) · [第 15 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 16 条 · 机关与会议行为对应](条文补录29201.lean#L26) · [第 17 条 · 并列主体的权利行使](条文补录14816.lean#L11) · [第 18 条 · 开展活动](条文补录1701.lean#L636) · [第 19 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 20 条 · 处分对象及认定核对](条文补录13701.lean#L371) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 22 条 · 何时开始施行](条文补录14201.lean#L858) |
| [武汉市执法责任制工作条例](原文/武汉市执法责任制工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862e9bb0e0c19) | 待核 | [原文第 79 行](原文/武汉市执法责任制工作条例.md?plain=1#L79) · [节选 · 禁止](条文节选.lean#L8) |
