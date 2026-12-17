# 杭州市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 107 件**　共归档 107 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 4,401 / 4,401 个可计条号，其中 4,296 条涉及具体规则，另有 105 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [杭州之江国家旅游度假区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1)

索引公布日 2004-12-03。

> 第十四条　度假区鼓励开发建设和经营下列项目：
> （一）度假村、宾馆、餐饮、购物设施；
> （二）休闲、娱乐、游乐和文化、体育、健身设施；
> （三）旅游、现代会展、商务办公、观光农业及其他第三产业项目；
> （四）与旅游业直接有关的无污染的生产性项目；
> （五）与度假区相配套的公用基础设施。

[第 14 条 · 第十四条第四项 · 查看 Lean 形式化](杭州之江国家旅游度假区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条第四项。生产性项目须同时与旅游业直接有关且无污染，方符合第四项鼓励范围 -/
def encouragedProduction (directlyTourismRelated pollutionFree : Bool) : Bool :=
  directlyTourismRelated && pollutionFree

theorem qualifyingProductionHasBothConditions (related clean : Bool)
    (h : encouragedProduction related clean = true) : related = true ∧ clean = true := by
  simpa [encouragedProduction] using h

example : encouragedProduction true true = true := by decide
example : encouragedProduction true false = false := by decide
```

</details>

> 第十五条　在度假区内兴办企业，由投资者向度假区管委会提出申请，按规定权限和程序批准（旅游项目按生产性项目限额审批）后，依法办理工商登记和税务登记等有关手续。

[第 15 条 · 第十五条旅游项目审批及登记前置条件 · 查看 Lean 形式化](杭州之江国家旅游度假区条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条旅游项目审批及登记前置条件。度假区内兴办旅游企业须向管委会申请，并按规定权限和程序及生产性项目限额获批，再办理登记 -/
def registrationPrerequisites
    (appliedToCommittee approvedByAuthorityAndProcedure tourism productionLimitApproval : Bool) :
    Bool :=
  appliedToCommittee && approvedByAuthorityAndProcedure && (!tourism || productionLimitApproval)

theorem missingTourismApprovalBlocksRegistration (applied approved : Bool) :
    registrationPrerequisites applied approved true false = false := by
  simp [registrationPrerequisites]

example : registrationPrerequisites true true true true = true := by decide
example : registrationPrerequisites false true false false = false := by decide
```

</details>

### [杭州城市大脑赋能城市治理促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7)

索引公布日 2020-12-09，施行日 2021-03-01。

> 第十一条　应用场景是依托中枢，通过线上业务连接和数据协同计算，实现流程简化优化的综合系统。
> 公共管理和服务机构应当坚持"最多跑一次"改革理念，加强应用场景建设，依法推动跨业务、跨系统、跨部门、跨地域、跨层级的改革，实现公共管理和服务便民直达、惠企直达、基层治理单位直达。

[第 11 条 · 应用场景定义 · 查看 Lean 形式化](杭州城市大脑赋能城市治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应用场景定义。应用场景依托中枢，结合线上业务连接和数据协同计算，实现流程简化优化。 -/
def isApplicationScenario (hub online collaborative simplifies optimizes : Bool) : Bool :=
  hub && online && collaborative && (simplifies && optimizes)

theorem scenarioRequiresCollaborativeComputation (hub online simplifies optimizes : Bool) :
    isApplicationScenario hub online false simplifies optimizes = false := by
  simp [isApplicationScenario]

example : isApplicationScenario true true true true true = true := by decide
example : isApplicationScenario true true false true true = false := by decide
```

</details>

> 第十二条　公共管理和服务机构在推进城市大脑赋能城市治理工作中，应当关注低收入人群、残疾人、老年人等群体利益，确保决策和公共服务资源配置透明可释、公平合理，并完善线下服务和救济渠道，保障公民选择服务方式包括传统服务方式的权利。

[第 12 条 · 线下服务和救济 · 查看 Lean 形式化](杭州城市大脑赋能城市治理促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 线下服务和救济。推进城市治理工作时，应完善线下服务和救济渠道，并保障服务方式选择权。 -/
def serviceAccessRequirements (offline remedy choice : Bool) : Bool :=
  offline && remedy && choice

theorem serviceChannelsDoNotReplaceChoice :
    serviceAccessRequirements true true false = false := by decide

example : serviceAccessRequirements true true true = true := by decide
example : serviceAccessRequirements true false true = false := by decide
```

</details>

### [杭州城西科创大走廊条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3)

索引公布日 2024-10-09，施行日 2024-12-01。

> 第十一条　鼓励大走廊内的高等院校、研究开发机构等单位深化科技成果使用权、处置权、收益权改革。高等院校、研究开发机构等单位可以依法赋予科学技术人员职务科技成果所有权或者长期使用权，完善职务科技成果转化激励机制。
> 鼓励大走廊内的企业建立健全科技成果转化激励机制，充分利用股权奖励、股票期权、项目收益分红、岗位分红等方式激励科学技术人员开展科技成果转化。

[第 11 条 · 职务科技成果授予 · 查看 Lean 形式化](杭州城西科创大走廊条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务科技成果授予。在大走廊内高等院校、研发机构等单位向科技人员授予职务科技成果权益的情形下，建模所有权及长期使用权两种明列权益，并以符合法律规定为前提 -/
inductive AchievementRight where
  | ownership
  | longTermUse
  | shortTermUse

def mayGrantEnumeratedRight (lawful : Bool) (right : AchievementRight) : Bool :=
  match right with
  | .ownership | .longTermUse => lawful
  | .shortTermUse => false

theorem shortTermUseNotEnumerated (lawful : Bool) :
    mayGrantEnumeratedRight lawful .shortTermUse = false := rfl

example : mayGrantEnumeratedRight true .ownership = true := by decide
example : mayGrantEnumeratedRight true .longTermUse = true := by decide
example : mayGrantEnumeratedRight false .ownership = false := by decide
example : mayGrantEnumeratedRight true .shortTermUse = false := by decide
```

</details>

> 第三十条　市人民政府和西湖区、余杭区、临安区人民政府应当按照规定对大走廊创新发展专项资金予以保障。大走廊管委会按照规定负责大走廊创新发展专项资金的管理工作，发挥专项资金的创新引导和产业带动作用。

[第 30 条 · 创新发展专项资金职责 · 查看 Lean 形式化](杭州城西科创大走廊条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新发展专项资金职责。市政府与西湖、余杭、临安区政府承担资金保障职责，大走廊管委会承担资金管理职责 -/
inductive FundAuthority where
  | municipalGovernment
  | xihuGovernment
  | yuhangGovernment
  | linanGovernment
  | corridorCommittee
  | other

def responsibleForFundSupport : FundAuthority → Bool
  | .municipalGovernment | .xihuGovernment | .yuhangGovernment | .linanGovernment => true
  | _ => false

def responsibleForFundManagement : FundAuthority → Bool
  | .corridorCommittee => true
  | _ => false

theorem fundSupportAndManagementDistinct (authority : FundAuthority)
    (h : responsibleForFundSupport authority = true) :
    responsibleForFundManagement authority = false := by
  cases authority <;> simp_all [responsibleForFundSupport, responsibleForFundManagement]

example : responsibleForFundSupport .xihuGovernment = true := by decide
example : responsibleForFundSupport .corridorCommittee = false := by decide
example : responsibleForFundManagement .corridorCommittee = true := by decide
example : responsibleForFundManagement .linanGovernment = false := by decide
```

</details>

### [杭州市专利管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a)

索引公布日 2005-11-25。

> 第十一条　职务发明创造被授予专利权后，发明专利满二年、实用新型专利和外观设计专利满一年未实施的，发明人或者设计人在不改变专利权属的前提下，可以与单位约定自行实施。
> 单位转让专利权的，发明人或者设计人在同等条件下有优先受让的权利。

[第 11 条 · 职务发明创造自行实施约定 · 查看 Lean 形式化](杭州市专利管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务发明创造自行实施约定。获得专利权后，未实施满法定期限且不改变权属时，发明人或者设计人可以与单位约定自行实施 -/
inductive PatentKind where
  | invention
  | utilityModel
  | design

def minimumPatentYears : PatentKind → Nat
  | .invention => 2
  | .utilityModel | .design => 1

def canAgreeToSelfImplement (kind : PatentKind) (wholeYearsSinceGrant : Nat)
    (grantedServicePatent applicantInventorOrDesigner notImplemented retainsOwnership : Bool) :
    Bool :=
  grantedServicePatent && applicantInventorOrDesigner && notImplemented &&
    retainsOwnership && decide (minimumPatentYears kind ≤ wholeYearsSinceGrant)

theorem inventionQualifiesAfterTwoYears (years : Nat) (h : 2 ≤ years) :
    canAgreeToSelfImplement .invention years true true true true = true := by
  simp [canAgreeToSelfImplement, minimumPatentYears, h]

example : canAgreeToSelfImplement .utilityModel 1 true true true true = true := rfl
example : canAgreeToSelfImplement .invention 1 true true true true = false := rfl
example : canAgreeToSelfImplement .design 1 true true true false = false := rfl
```

</details>

> 第十四条　有下列情形之一的，专利权人应当提供有权机关出具的专利权有效证明：
> （一）申请政府科技、经济计划项目及有关奖励中涉及专利权的：
> （二）以专利权质押的；
> （三）请求管理专利工作的部门或者海关保护专利权的；
> （四）以专利技术、专利设备作价出资的；
> （五）工程投标中的技术、设备和产品涉及专利权的；
> （六）申请制作、发布的广告涉及专利权的；
> （七）其他需要认定专利法律状态的情形。

[第 14 条 · 专利权人提供专利权有效证明的触发情形 · 查看 Lean 形式化](杭州市专利管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利权人提供专利权有效证明的触发情形。任一列举情形成立即触发提供有权机关出具的有效证明的义务 -/
structure PatentProofCircumstances where
  governmentProjectOrAwardInvolvesPatent : Bool
  patentPledged : Bool
  protectionRequested : Bool
  patentTechnologyOrEquipmentContributed : Bool
  engineeringBidInvolvesPatent : Bool
  advertisingApplicationInvolvesPatent : Bool
  otherNeedToDetermineStatus : Bool

def patentProofRequired (c : PatentProofCircumstances) : Bool :=
  c.governmentProjectOrAwardInvolvesPatent || c.patentPledged ||
    c.protectionRequested || c.patentTechnologyOrEquipmentContributed ||
    c.engineeringBidInvolvesPatent || c.advertisingApplicationInvolvesPatent ||
    c.otherNeedToDetermineStatus

theorem pledgeRequiresPatentProof (c : PatentProofCircumstances)
    (h : c.patentPledged = true) : patentProofRequired c = true := by
  simp [patentProofRequired, h]

example : patentProofRequired ⟨false, false, false, false, true, false, false⟩ = true := rfl
example : patentProofRequired ⟨false, false, false, false, false, false, false⟩ = false := rfl
```

</details>

### [杭州市乡村建设条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a)

索引公布日 2023-06-02，施行日 2023-08-01。

> 第二十条　乡镇人民政府应当采取措施推进农村公共厕所和户内厕所改造，在污水管网覆盖的地区应当建设下水道式水冲厕所，在污水管网尚未覆盖的地区应当设置生态厕所；推进农村厕所改造与生活污水处理的有效衔接，实现农村厕所污物无害化处理和资源化利用。

[第 20 条 · 农村厕所改造中的选型 · 查看 Lean 形式化](杭州市乡村建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村厕所改造中的选型。按污水管网覆盖情况区分下水道式水冲厕所和生态厕所 -/
inductive RuralToilet where
  | sewerFlush | ecological
  deriving DecidableEq

def requiredRuralToilet (sewerNetworkCoversArea : Bool) : RuralToilet :=
  if sewerNetworkCoversArea then .sewerFlush else .ecological

theorem coverageDeterminesRequiredToilet :
    requiredRuralToilet false = .ecological ∧ requiredRuralToilet true = .sewerFlush :=
  ⟨rfl, rfl⟩

example : requiredRuralToilet true = .sewerFlush := rfl
example : requiredRuralToilet false ≠ .sewerFlush := by decide
```

</details>

> 第二十八条　农村住房建设用地计划指标在年度土地利用计划中单列安排，专项保障农村住房建设用地。

[第 28 条 · 年度住房建设用地指标单列 · 查看 Lean 形式化](杭州市乡村建设条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度住房建设用地指标单列。农村住房建设用地指标在年度土地利用计划单列，并专项保障住房建设用地 -/
def ruralHousingLandQuotaEarmark (annualLandUsePlan separateRuralHousingQuota earmarkedForRuralHomes : Bool) : Bool :=
  annualLandUsePlan && separateRuralHousingQuota && earmarkedForRuralHomes

theorem ruralHousingLandQuotaEarmarkBoundary :
    ruralHousingLandQuotaEarmark true true true = true ∧ ruralHousingLandQuotaEarmark true true false = false := by decide

example : ruralHousingLandQuotaEarmark true true true = true := by decide
example : ruralHousingLandQuotaEarmark true true false = false := by decide
```

</details>

> 第三十一条　建房村民应当与建筑施工企业或者乡村建设工匠订立施工合同，明确双方的权利、义务，约定农村住房保修期限和保修责任；法律、法规对保修期限和保修责任另有规定的，从其规定。
> 鼓励建筑施工企业、乡村建设工匠投保农村住房质量保险，由保险公司按照约定承担农村住房质量保修责任。建筑施工企业、乡村建设工匠投保农村住房质量保险的，可以不约定农房质量保修金。

[第 31 条 · 第二款的质量保修金 · 查看 Lean 形式化](杭州市乡村建设条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的质量保修金。在投保农房质量保险时，本款允许不约定质量保修金 -/
def secondParagraphDepositOption (qualityInsurance depositAgreed : Bool) : Bool :=
  qualityInsurance || depositAgreed

theorem housingInsuranceAllowsOmittingDeposit (depositAgreed : Bool) :
    secondParagraphDepositOption true depositAgreed = true := rfl

example : secondParagraphDepositOption true false = true := rfl
example : secondParagraphDepositOption false false = false := rfl
example : secondParagraphDepositOption false true = true := rfl
```

</details>

> 第三十八条　农村集体经济组织根据危险房屋解危治理、文物保护、历史建筑保护等需要，可以与通过继承、受遗赠等取得农村住房所有权的非本集体经济组织成员订立协议，采用购买、置换等方式取得农村住房所有权。

[第 38 条 · 集体经济组织协议取得农村住房 · 查看 Lean 形式化](杭州市乡村建设条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体经济组织协议取得农村住房。因解危文物历史建筑保护等需要，集体可与继承或受遗赠取得住房的非成员订约购买置换 -/
def collectiveHouseAcquisitionAgreement (ruralCollectiveOrganization coveredProtectionNeed nonmemberInheritedOrReceivedByBequest agreement purchase exchange : Bool) : Bool :=
  ruralCollectiveOrganization && coveredProtectionNeed && nonmemberInheritedOrReceivedByBequest && agreement && (purchase || exchange)

theorem collectiveHouseAcquisitionAgreementBoundary :
    collectiveHouseAcquisitionAgreement true true true true true true = true ∧ collectiveHouseAcquisitionAgreement true true true false true true = false := by decide

example : collectiveHouseAcquisitionAgreement true true true true true true = true := by decide
example : collectiveHouseAcquisitionAgreement true true true false true true = false := by decide
```

</details>

### [杭州市交通建设工程监督管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886)

索引公布日 2024-12-25，施行日 2024-12-25。

> 第二条　本市行政区域内交通建设工程的建设活动及其监督管理适用本条例。
> 本条例所称交通建设工程，是指市、区、县（市）交通运输主管部门负责监督管理的新建、改建、扩建的公路工程和水运工程。
> 专用航道的工程建设和抢险救灾工程建设活动，不适用本条例。

[第 2 条 · 第二条适用范围 · 查看 Lean 形式化](杭州市交通建设工程监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条适用范围。在杭州市行政区域内、由市或区县（市）交通运输主管部门监督管理的新建、改建或扩建公路工程和水运工程的建设及其监督管理适用本条例，但专用航道和抢险救灾工程除外 -/
def applies (inHangzhou supervised newRebuiltOrExpanded roadOrWaterway
    dedicatedWaterway emergencyRelief : Bool) : Bool :=
  inHangzhou && supervised && newRebuiltOrExpanded && roadOrWaterway &&
    !dedicatedWaterway && !emergencyRelief

theorem scopeException (localArea supervised projectWork roadOrWaterway dedicated emergency : Bool)
    (excluded : dedicated = true ∨ emergency = true) :
    applies localArea supervised projectWork roadOrWaterway dedicated emergency = false := by
  rcases excluded with h | h <;> simp [applies, h]

example : applies true true true true false false = true := by decide
example : applies true true true true false true = false := by decide
```

</details>

> 第三十四条　被检查单位和有关人员应当接受交通运输主管部门、质量安全监督机构和造价管理机构依法实施的监督检查，如实提供有关情况和资料，不得拒绝检查或者隐匿、谎报有关情况和资料。

[第 34 条 · 第三十四条受检义务 · 查看 Lean 形式化](杭州市交通建设工程监督管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十四条受检义务。以被检查单位或有关人员受到所列机构依法实施的监督检查为前提，该方须接受检查、如实提供情况和资料，且不得隐匿 -/
def satisfiesInspectionDuty (subjectToLawfulInspection acceptsInspection truthful
    concealsInformation : Bool) : Bool :=
  !subjectToLawfulInspection || (acceptsInspection && truthful && !concealsInformation)

theorem concealmentViolatesInspectionDuty (acceptsInspection truthful : Bool) :
    satisfiesInspectionDuty true acceptsInspection truthful true = false := by
  simp [satisfiesInspectionDuty]

example : satisfiesInspectionDuty true true true false = true := by decide
example : satisfiesInspectionDuty true true false false = false := by decide
```

</details>

> 第四十七条　本条例所称的交通建设工程从业单位包括从事交通建设工程建设、勘察设计、施工、工程监理、设计咨询、造价咨询、试验检测、施工监控等工作的单位，以及相关设备、材料的供应单位。

[第 47 条 · 交通建设工程从业单位定义 · 查看 Lean 形式化](杭州市交通建设工程监督管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通建设工程从业单位定义。建设勘察设计施工监理咨询检测监控及相关设备材料供应单位均纳入 -/
def transportProjectParticipantScope (transportConstructionProject constructionOrSurveyDesign supervisionOrConsulting testingOrMonitoring equipmentMaterialSupplier : Bool) : Bool :=
  transportConstructionProject && (constructionOrSurveyDesign || supervisionOrConsulting || testingOrMonitoring || equipmentMaterialSupplier)

theorem transportProjectParticipantScopeBoundary :
    transportProjectParticipantScope true true true true true = true ∧ transportProjectParticipantScope false true true true true = false := by decide

example : transportProjectParticipantScope true true true true true = true := by decide
example : transportProjectParticipantScope false true true true true = false := by decide
```

</details>

### [杭州市人民调解条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e)

索引公布日 2005-11-25。

> 第六条　人民调解委员会调解民间纠纷不收费。

[第 6 条 · 人民调解免费规则 · 查看 Lean 形式化](杭州市人民调解条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解免费规则。人民调解委员会调解民间纠纷不得收费 -/
def mediationFeePermitted (feeProposed peopleMediationCommittee civilDisputeMediation : Bool) : Bool :=
  feeProposed && !(peopleMediationCommittee && civilDisputeMediation)

theorem mediationFeePermittedBoundary :
    mediationFeePermitted true true false = true ∧ mediationFeePermitted true true true = false := by decide

example : mediationFeePermitted true true false = true := by decide
example : mediationFeePermitted true true true = false := by decide
```

</details>

> 第二十一条　人民调解委员会调解的民间纠纷，包括发生在公民与公民之间、公民与法人之间、公民与其他社会组织之间涉及民事权利义务争议的各种纠纷。

[第 21 条 · 民间纠纷的主体及权利义务范围 · 查看 Lean 形式化](杭州市人民调解条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民间纠纷的主体及权利义务范围。公民与公民、法人或其他社会组织间的民事权利义务纠纷可调解 -/
def civilDisputeMediationScope (citizenParty otherCitizen legalPerson otherSocialOrganization civilRightsOrObligationsDispute : Bool) : Bool :=
  citizenParty && (otherCitizen || legalPerson || otherSocialOrganization) && civilRightsOrObligationsDispute

theorem civilDisputeMediationScopeBoundary :
    civilDisputeMediationScope true true true true true = true ∧ civilDisputeMediationScope true true true true false = false := by decide

example : civilDisputeMediationScope true true true true true = true := by decide
example : civilDisputeMediationScope true true true true false = false := by decide
```

</details>

> 第二十四条　对人民法院或者其他单位转告、群众告知、人民调解员自己得知属于人民调解委员会受理范围的纠纷，人民调解委员会可以主动调解，但纠纷当事人表示异议的除外。

[第 24 条 · 人民调解委员会主动调解 · 查看 Lean 形式化](杭州市人民调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解委员会主动调解。纠纷在受理范围内且由规定途径得知时，任何当事人提出异议即排除主动调解 -/
def mayInitiate (inScope referred notified learned objection : Bool) : Bool :=
  inScope && (referred || notified || learned) && !objection

theorem objectionBarsInitiative (inScope referred notified learned : Bool) :
    mayInitiate inScope referred notified learned true = false := by
  simp [mayInitiate]

example : mayInitiate true false true false false = true := by decide
example : mayInitiate true true false false true = false := by decide
```

</details>

> 第三十九条　人民调解委员会调解纠纷，一般在一个月内调结。如有特殊情况不能在一个月内调结的，经纠纷双方当事人同意可以继续调解。

[第 39 条 · 特殊情形下的继续调解 · 查看 Lean 形式化](杭州市人民调解条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情形下的继续调解。因特殊情况不能在一个月内调结的，经双方当事人同意可以继续调解 -/
def mayExtend (special unableInMonth firstAgrees secondAgrees : Bool) : Bool :=
  special && unableInMonth && firstAgrees && secondAgrees

theorem extensionRequiresBothParties (special unableInMonth : Bool) :
    mayExtend special unableInMonth false true = false ∧
    mayExtend special unableInMonth true false = false := by
  simp [mayExtend]

example : mayExtend true true true true = true := by decide
example : mayExtend false true true true = false := by decide
```

</details>

> 第四十七条　对纠纷当事人因不履行调解协议或者达成调解协议后又反悔，起诉到人民法院的民事案件，承办该纠纷调解的人民调解委员会应人民法院的要求应当配合对该案件的审判工作。

[第 47 条 · 原调解委员会配合审判的条件 · 查看 Lean 形式化](杭州市人民调解条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原调解委员会配合审判的条件。调解协议不履行或反悔诉至法院，原调解委员会应法院要求配合审判 -/
def mediationCommitteeCourtCooperation (nonperformance repudiation civilCaseFiled originalMediationCommittee requestedByCourt : Bool) : Bool :=
  (nonperformance || repudiation) && civilCaseFiled && originalMediationCommittee && requestedByCourt

theorem mediationCommitteeCourtCooperationBoundary :
    mediationCommitteeCourtCooperation true true true true true = true ∧ mediationCommitteeCourtCooperation true true true true false = false := by decide

example : mediationCommitteeCourtCooperation true true true true true = true := by decide
example : mediationCommitteeCourtCooperation true true true true false = false := by decide
```

</details>

### [杭州市企业工资集体协商条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05)

索引公布日 2014-04-11。

> 第三条　本条例所称工资集体协商,是指职工方和企业方依法就企业内部工资分配制度、工资分配形式、工资收入水平、工资支付办法等工资专项集体合同事项进行平等协商的行为。
> 工资专项集体合同，是指职工方与企业方在协商一致基础上签订的有关工资等事项的书面协议，包括企业工资专项集体合同、行业性工资专项集体合同和区域性工资专项集体合同。

[第 3 条 · 工资集体协商及专项集体合同 · 查看 Lean 形式化](杭州市企业工资集体协商条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工资集体协商及专项集体合同。将依法平等协商与协商一致后签订书面协议区分，列明合同的企业、行业、区域三类 -/
inductive WageContractScope where
  | enterprise | industry | region

def isWageNegotiation (workerAndEnterprise lawful equal wageContractMatter : Bool) : Bool :=
  workerAndEnterprise && lawful && equal && wageContractMatter

def isWageCollectiveContract (_scope : WageContractScope)
    (workerAndEnterprise consensus signedWrittenAgreement wageMatter : Bool) : Bool :=
  workerAndEnterprise && consensus && signedWrittenAgreement && wageMatter

theorem writtenAgreementRequired (scope : WageContractScope) :
    isWageCollectiveContract scope true true false true = false := by rfl

example : isWageNegotiation true true true true = true := by decide
example : isWageNegotiation true true false true = false := by decide
example : isWageCollectiveContract .industry true true true true = true := by decide
example : isWageCollectiveContract .region true false true true = false := by decide
```

</details>

> 第十条　实行计件工资制的企业,应当通过协商确定劳动定额和计件单价标准。
> 协商确定的劳动定额标准，应当是本企业同岗位百分之九十以上的职工在法定工作时间内、正常劳动条件下能够完成的工作量。

[第 10 条 · 第十条 计件工资制下的劳动定额和计件单价 · 查看 Lean 形式化](杭州市企业工资集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条 计件工资制下的劳动定额和计件单价。两项标准均须经协商确定，且在法定工作时间和正常劳动条件下能够完成定额的同岗位职工至少占九成 -/
def pieceRateCompliant (quotaNegotiated priceNegotiated : Bool)
    (eligible samePosition : Nat) : Prop :=
  quotaNegotiated = true ∧ priceNegotiated = true ∧
    0 < samePosition ∧ eligible ≤ samePosition ∧ 9 * samePosition ≤ 10 * eligible

theorem quota_at_ninety_percent (groups : Nat) (positive : 0 < groups) :
    pieceRateCompliant true true (9 * groups) (10 * groups) := by
  refine ⟨rfl, rfl, by omega, by omega, ?_⟩
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  exact Nat.le_refl _

example : pieceRateCompliant true true 90 100 := by
  unfold pieceRateCompliant
  decide

example : ¬ pieceRateCompliant true true 89 100 := by
  unfold pieceRateCompliant
  decide

example : ¬ pieceRateCompliant true false 90 100 := by
  unfold pieceRateCompliant
  decide
```

</details>

> 第十七条　工资集体协商双方首席代表可以书面委托本企业以外的工资集体协商指导员等其他具有专业知识的人员担任协商代表，但受委托的人数不得超过本方协商代表的三分之一。

[第 17 条 · 第十七条 外部专业人员担任协商代表 · 查看 Lean 形式化](杭州市企业工资集体协商条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条 外部专业人员担任协商代表。首席代表须以书面形式委托具专业知识的企业外人员，且受委托人数不得超过本方代表总数三分之一 -/
def externalDelegationAllowed (byChief written externalProfessional : Bool)
    (delegated total : Nat) : Prop :=
  byChief = true ∧ written = true ∧ externalProfessional = true ∧
    3 * delegated ≤ total

theorem external_delegate_requires_three {delegated total : Nat}
    (positive : 0 < delegated)
    (allowed : externalDelegationAllowed true true true delegated total) :
    3 ≤ total := by
  have limit := allowed.2.2.2
  omega

example : externalDelegationAllowed true true true 2 6 := by
  unfold externalDelegationAllowed
  decide

example : ¬ externalDelegationAllowed true true true 2 5 := by
  unfold externalDelegationAllowed
  decide

example : ¬ externalDelegationAllowed true false true 1 3 := by
  unfold externalDelegationAllowed
  decide
```

</details>

> 第三十二条　职工方协商代表由行业工会或者区域工会推荐，并经行业、区域职工代表大会审议通过，首席代表由行业工会或者区域工会负责人担任。
> 企业方协商代表由行业协会、商会或者工商联、企业联合会、企业家协会等企业代表组织选派或者协调区域内的企业，通过民主推选或者授权委托等方式产生，首席代表由企业方代表民主推选产生。

[第 32 条 · 行业或区域工资协商代表 · 查看 Lean 形式化](杭州市企业工资集体协商条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业或区域工资协商代表。职工方代表须经工会推荐和职代会审议通过，工会负责人担任首席代表。企业方代表可由企业代表组织选派，或由该组织协调区域企业产生，首席代表由企业方代表民主推选 -/
def workerRepresentation (unionRecommendation congressApproval unionHeadAsChief : Bool) :
    Bool :=
  unionRecommendation && congressApproval && unionHeadAsChief

def enterpriseRepresentation
    (selectedByRepresentativeOrganization organizationCoordinatedRegionalSelection
      chiefElectedByRepresentatives : Bool) : Bool :=
  (selectedByRepresentativeOrganization || organizationCoordinatedRegionalSelection) &&
    chiefElectedByRepresentatives

theorem chiefElectionRequired (direct coordinated : Bool) :
    enterpriseRepresentation direct coordinated false = false := by
  simp [enterpriseRepresentation]

example : workerRepresentation true true true = true := by decide
example : workerRepresentation true false true = false := by decide
example : enterpriseRepresentation false true true = true := by decide
example : enterpriseRepresentation true false false = false := by decide
```

</details>

### [杭州市会展业促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de)

索引公布日 2017-10-16，施行日 2017-12-01。

> 第八条　会展行业协会在会展业主管部门指导下发挥积极作用，提高行业自律水平，主要做好以下工作：
> （一）制定行业服务规范，引导会员规范经营；
> （二）建立会展业评估体系和诚信体系；
> （三）建立会展业统计监测分析体系，统计分析会展业数据，研究会展业发展动态；
> （四）建立会展业信息发布平台，及时发布有关信息；
> （五）开展会展业人才培训；
> （六）协助引进品牌会展企业和会展项目；
> （七）协助举办会展活动，协调处理会展活动投诉，维护会展企业合法权益；
> （八）其他促进会展业发展的工作。

[第 8 条 · 第三项 · 查看 Lean 形式化](杭州市会展业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。统计监测分析工作包括建体系、分析行业数据和研究发展动态 -/
def monitoringWorkComplete (system dataAnalysis trendStudy : Bool) : Bool :=
  system && dataAnalysis && trendStudy

theorem monitoringNeedsTrendStudy (system dataAnalysis : Bool) :
    monitoringWorkComplete system dataAnalysis false = false := by
  cases system <;> cases dataAnalysis <;> decide

example : monitoringWorkComplete true true true = true := by decide
example : monitoringWorkComplete true true false = false := by decide
```

</details>

> 第二十九条　会展活动期间，公安、市场监管、城市管理、卫生、质量监督等部门应当加强对会展活动的巡查，监督、指导举办单位加强现场及周边的管理和秩序维护，及时处置突发事件或者灾害事故，保护会展各方合法权益。
> 会展活动期间，市容环卫主管部门可以在会展场馆周边符合设置条件的公共场所划定一定数量宣传品的放置位，用于举办单位临时设置宣传品。
> 重大会展活动期间，市场监管、知识产权、会展业等部门派员进驻会展场馆，提供服务，加强监管，接受并处理投诉。

[第 29 条 · 第二款 · 查看 Lean 形式化](杭州市会展业促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。会展期间，市容环卫主管部门可在场馆周边符合条件的公共场所划定临时宣传品放置位 -/
def mayDesignateDisplaySites (eventActive nearVenue publicPlace meetsConditions : Bool) : Bool :=
  eventActive && nearVenue && publicPlace && meetsConditions

theorem displaySitesRequireActiveEvent (nearVenue publicPlace meetsConditions : Bool) :
    mayDesignateDisplaySites false nearVenue publicPlace meetsConditions = false := by
  rfl

example : mayDesignateDisplaySites true true true true = true := by decide
example : mayDesignateDisplaySites true true false true = false := by decide
```

</details>

### [杭州市促进具身智能机器人产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187)

索引公布日 2026-04-02，施行日 2026-05-01。

> 第三十一条　市、区县（市）人民政府应当发挥财政资金和政府投资基金引导作用，支持依法设立投早、投小、投长期、投硬科技的创业投资类政府投资基金，带动金融资本、社会资本投资具身智能机器人产业。
> 探索投补联动、投贷联动、高风险研发补偿机制等支持方式，完善具身智能机器人财政金融科创支持体系。

[第 31 条 · 创业投资类政府投资基金设立支持 · 查看 Lean 形式化](杭州市促进具身智能机器人产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创业投资类政府投资基金设立支持。刻画依法设立及四项投资取向 -/
def fundFitsSupport (lawful early small longTerm hardTech : Bool) : Bool :=
  lawful && early && small && longTerm && hardTech

theorem unlawfulFundFails (early small longTerm hardTech : Bool) :
    fundFitsSupport false early small longTerm hardTech = false := rfl

example : fundFitsSupport true true true true true = true := rfl
example : fundFitsSupport true true true false true = false := rfl
```

</details>

> 第三十六条　市应急管理、公安等部门应当推动具身智能机器人在应急救援、危险环境作业、安保巡逻、侦查安检、反恐防暴、巡检测绘等领域的应用，提升应急处置和安全防护能力。

[第 36 条 · 应急管理等部门的中性行政职责 · 查看 Lean 形式化](杭州市促进具身智能机器人产业发展条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急管理等部门的中性行政职责。市应急管理公安等部门推动具身智能机器人在应急救援等法定领域应用 -/
def publicServiceRoboticsPromotion (listedMunicipalDepartment embodiedRobot emergencyRescue hazardousEnvironmentWork inspectionSurveying : Bool) : Bool :=
  listedMunicipalDepartment && embodiedRobot && (emergencyRescue || hazardousEnvironmentWork || inspectionSurveying)

theorem publicServiceRoboticsPromotionBoundary :
    publicServiceRoboticsPromotion true true true true true = true ∧ publicServiceRoboticsPromotion true false true true true = false := by decide

example : publicServiceRoboticsPromotion true true true true true = true := by decide
example : publicServiceRoboticsPromotion true false true true true = false := by decide
```

</details>

> 第四十二条　从事具身智能机器人研发、生产、应用及服务活动的单位和个人，应当遵守相关法律、法规，执行相关强制性技术标准。

[第 42 条 · 从事列举的具身智能机器人活动时的义务 · 查看 Lean 形式化](杭州市促进具身智能机器人产业发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从事列举的具身智能机器人活动时的义务。以任一活动为触发条件，分别检查法律法规和强制性技术标准义务 -/
def activityRequirementsMet (research production application service
    obeysLaw obeysMandatoryStandards : Bool) : Bool :=
  !(research || production || application || service) ||
    (obeysLaw && obeysMandatoryStandards)

theorem productionNeedsMandatoryStandards (research application service obeysLaw : Bool) :
    activityRequirementsMet research true application service obeysLaw false = false := by
  cases research <;> cases obeysLaw <;> rfl

example : activityRequirementsMet false false true false true true = true := rfl
example : activityRequirementsMet false false false true false true = false := rfl
```

</details>

### [杭州市全民健康促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8)

索引公布日 2025-12-04，施行日 2026-01-01。

> 第四十二条　健康影响评估应当在相关规划编制过程中、重大公共政策起草阶段、政府投资的重大工程项目开工建设前进行。需要进行环境影响评价或者风险评估的，健康影响评估可以同步进行。

[第 42 条 · 相关规划、重大公共政策及政府投资重大工程项目的健康影响评估 · 查看 Lean 形式化](杭州市全民健康促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关规划、重大公共政策及政府投资重大工程项目的健康影响评估。分别在编制、起草和开工前进行；如有环境影响评价或风险评估要求，可以同步进行。 -/
inductive AssessmentSubject where
  | plan
  | majorPolicy
  | majorGovernmentProject

inductive AssessmentStage where
  | planPreparation
  | policyDrafting
  | beforeConstruction
  | afterConstruction

def healthAssessmentTimely : AssessmentSubject → AssessmentStage → Bool
  | .plan, .planPreparation => true
  | .majorPolicy, .policyDrafting => true
  | .majorGovernmentProject, .beforeConstruction => true
  | _, _ => false

def healthAssessmentCanRunInParallel (environmentalRequired riskRequired : Bool) : Bool :=
  environmentalRequired || riskRequired

theorem preconstruction_risk_assessment (environmentalRequired : Bool) :
    healthAssessmentTimely .majorGovernmentProject .beforeConstruction = true ∧
    healthAssessmentCanRunInParallel environmentalRequired true = true := by
  cases environmentalRequired <;> decide

example : healthAssessmentTimely .plan .planPreparation = true := by decide
example : healthAssessmentTimely .majorGovernmentProject .afterConstruction = false := by decide
example : healthAssessmentCanRunInParallel false false = false := by decide
```

</details>

> 第四十六条　支持医疗卫生机构、高等院校、科研院所、企业等协同开展健康科技攻关，营造有利于科技成果转化的良好环境。
> 医疗卫生机构应当建立本单位职务科技成果转化收益分配制度，按照有关规定积极参与知识产权归属和权益分配制度改革，可以将职务科技成果所有权或者长期使用权赋予完成人，并就权属份额、收益分配方式、转化决策机制等作出约定。法律、法规另有规定的，从其规定。

[第 46 条 · 医疗卫生机构赋予职务科技成果完成人权利 · 查看 Lean 形式化](杭州市全民健康促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗卫生机构赋予职务科技成果完成人权利。可以赋予成果所有权或长期使用权；法律、法规另有规定时适用其规定。 -/
inductive AchievementRight where
  | ownership
  | longTermUse
  | shortTermUse

def grantCoveredByDefaultRule (otherLegalProvision : Bool) : AchievementRight → Bool
  | .ownership | .longTermUse => !otherLegalProvision
  | .shortTermUse => false

theorem long_term_use_under_default_rule :
    grantCoveredByDefaultRule false .longTermUse = true := by decide

example : grantCoveredByDefaultRule false .ownership = true := by decide
example : grantCoveredByDefaultRule true .ownership = false := by decide
example : grantCoveredByDefaultRule false .shortTermUse = false := by decide
```

</details>

### [杭州市全民健身条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12)

索引公布日 2010-12-31。

> 第十八条　公共体育设施的建设要严格执行国家、省和市有关规定，确保工程质量。严禁使用未经检测合格的健身器材。

[第 18 条 · 公共体育设施中的健身器材使用 · 查看 Lean 形式化](杭州市全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共体育设施中的健身器材使用。用于公共体育设施的健身器材须经检测合格 -/
def equipmentUseBarred (publicFacility tested passed : Bool) : Bool :=
  publicFacility && !(tested && passed)

theorem failedTestBarsEquipment :
    equipmentUseBarred true true false = true := by decide

example : equipmentUseBarred true false false = true := by decide
example : equipmentUseBarred true true true = false := by decide
```

</details>

> 第二十八条　违反本条例第十七条规定，新建、改建、扩建住宅区未按照规划同步建设公共体育设施的，由规划行政部门责令建设单位限期补建；逾期不补建的，由体育行政部门组织实施补建，其建设费用由建设单位承担。

[第 28 条 · 住宅区配套公共体育设施的补建 · 查看 Lean 形式化](杭州市全民健身条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区配套公共体育设施的补建。适用的新建、改建、扩建项目未同步配建时责令限期补建，逾期仍未补建则由体育行政部门组织并由建设单位承担费用 -/
inductive RetrofitStage where
  | noAction | orderDeveloperToBuild | sportsDepartmentBuildsAtDeveloperExpense
  deriving DecidableEq

def retrofitStage (coveredProject builtAsPlanned deadlinePassed madeGood : Bool) :
    RetrofitStage :=
  if coveredProject && !builtAsPlanned then
    if madeGood then .noAction
    else if deadlinePassed then .sportsDepartmentBuildsAtDeveloperExpense
    else .orderDeveloperToBuild
  else .noAction

theorem expiredOrderTriggersPublicCompletion :
    retrofitStage true false true false = .sportsDepartmentBuildsAtDeveloperExpense := by decide

example : retrofitStage true false false false = .orderDeveloperToBuild := by decide
example : retrofitStage true false true true = .noAction := by decide
example : retrofitStage true true true false = .noAction := by decide
```

</details>

### [杭州市公共场所控制吸烟条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f)

索引公布日 2018-10-20，施行日 2019-01-01。

> 第三条　本市公共场所控制吸烟监督管理活动遵循限定场所、加强引导、严格管理，个人自律、单位负责、社会监督的原则。

[第 3 条 · 监督管理原则 · 查看 Lean 形式化](杭州市公共场所控制吸烟条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理原则。将限定场所、加强引导、严格管理与个人自律、单位负责、社会监督列为监督管理原则 -/
def coversManagementPrinciples
    (limitedPlaces guidance strictManagement selfDiscipline unitResponsibility socialOversight : Bool) :
    Bool :=
  limitedPlaces && guidance && strictManagement && selfDiscipline &&
    unitResponsibility && socialOversight

theorem socialOversightRequired (a b c d e : Bool) :
    coversManagementPrinciples a b c d e false = false := by
  simp [coversManagementPrinciples]

example : coversManagementPrinciples true true true true true true = true := by decide
example : coversManagementPrinciples true true false true true true = false := by decide
```

</details>

> 第九条　在本条例规定的禁止吸烟场所或者区域内，任何人不得吸烟。

[第 9 条 · 法定禁烟范围 · 查看 Lean 形式化](杭州市公共场所控制吸烟条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定禁烟范围。任何人在本条例规定的禁烟场所或区域内吸烟均触发本条禁止 -/
def violatesSmokingBan (inStatutoryNonsmokingPlace inStatutoryNonsmokingArea isSmoking : Bool) :
    Bool :=
  (inStatutoryNonsmokingPlace || inStatutoryNonsmokingArea) && isSmoking

theorem smokingInDesignatedAreaProhibited (inPlace : Bool) :
    violatesSmokingBan inPlace true true = true := by simp [violatesSmokingBan]

example : violatesSmokingBan true false true = true := by decide
example : violatesSmokingBan true true false = false := by decide
```

</details>

> 第十一条　禁止吸烟标识应当清晰，其内容包括禁止吸烟的图形警示标识、违法吸烟的法律责任、投诉举报电话号码等。
> 卫生行政部门负责制定禁止吸烟标识制作标准及其张贴要求。

[第 11 条 · 禁止吸烟标识的清晰度及明列内容 · 查看 Lean 形式化](杭州市公共场所控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止吸烟标识的清晰度及明列内容。标识应清晰并具备禁烟图形警示、违法吸烟法律责任及投诉举报电话号码 -/
def requiredSignDetails (clear graphic liability complaintNumber : Bool) : Bool :=
  clear && graphic && liability && complaintNumber

theorem signFailsWithoutComplaintNumber (clear graphic liability : Bool) :
    requiredSignDetails clear graphic liability false = false := by
  simp [requiredSignDetails]

example : requiredSignDetails true true true true = true := by decide
example : requiredSignDetails true false true true = false := by decide
```

</details>

> 第十六条　国家机关、社会团体、企事业单位等可以根据实际情况，确定本条例规定以外的本单位工作、休息等场所为禁止吸烟区域，设立控烟监督员，做好相关引导和管理工作。

[第 16 条 · 单位自定禁烟区域 · 查看 Lean 形式化](杭州市公共场所控制吸烟条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位自定禁烟区域。有关单位可按实际情况就法规规定范围以外的本单位场所增设禁烟区域，并设置监督员和落实引导管理 -/
def withinAdditionalDesignationPower (ownPlace alreadyStatutory basedOnActualConditions : Bool) :
    Bool :=
  ownPlace && !alreadyStatutory && basedOnActualConditions

def implementsAddedDesignation (supervisor guidance management : Bool) : Bool :=
  supervisor && guidance && management

theorem existingStatutoryAreaExcluded (ownPlace actualConditions : Bool) :
    withinAdditionalDesignationPower ownPlace true actualConditions = false := by
  simp [withinAdditionalDesignationPower]

example : withinAdditionalDesignationPower true false true = true := by decide
example : withinAdditionalDesignationPower false false true = false := by decide
example : implementsAddedDesignation true true true = true := by decide
example : implementsAddedDesignation false true true = false := by decide
```

</details>

> 第十八条　每年5月31日的"世界无烟日",鼓励烟草制品经营者停止销售烟草制品一天。
> 鼓励吸烟者在"世界无烟日"停止吸烟一天。

[第 18 条 · 世界无烟日倡导 · 查看 Lean 形式化](杭州市公共场所控制吸烟条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 世界无烟日倡导。每年五月三十一日倡导烟草制品经营者停售一天，并倡导吸烟者停吸一天 -/
inductive SmokeFreeDayRole where
  | tobaccoSeller | smoker

inductive SmokeFreeDayAction where
  | pauseSales | refrainFromSmoking

def encouragedAction (month day : Nat) (role : SmokeFreeDayRole) :
    Option SmokeFreeDayAction :=
  if month == 5 && day == 31 then
    match role with
    | .tobaccoSeller => some .pauseSales
    | .smoker => some .refrainFromSmoking
  else none

theorem encouragementOnMay31 :
    encouragedAction 5 31 .tobaccoSeller = some .pauseSales ∧
      encouragedAction 5 31 .smoker = some .refrainFromSmoking := by
  exact ⟨rfl, rfl⟩

example : encouragedAction 5 31 .smoker = some .refrainFromSmoking := by rfl
example : encouragedAction 5 30 .tobaccoSeller = none := by rfl
```

</details>

> 第二十四条　"12345"市长公开电话统一受理有关控制吸烟的咨询、投诉举报，有关控烟监管部门应当依据职责及时处理。
> 控烟监管部门应当运用信息化监控手段加强控制吸烟监督管理。

[第 24 条 · 咨询、投诉与举报的受理处理 · 查看 Lean 形式化](杭州市公共场所控制吸烟条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 咨询、投诉与举报的受理处理。12345统一受理控烟咨询、投诉举报，相关监管部门依职责及时处理，并运用信息化手段加强监管 -/
inductive SmokingControlContact where
  | consultation | complaint | report | unrelated

def receivedBy12345 : SmokingControlContact → Bool
  | .consultation | .complaint | .report => true
  | .unrelated => false

def timelyHandlingRequired (contact : SmokingControlContact) (withinDepartmentRemit : Bool) :
    Bool :=
  receivedBy12345 contact && withinDepartmentRemit

def oversightDutyCovered (usesInformationSystems strengthensOversight : Bool) : Bool :=
  usesInformationSystems && strengthensOversight

theorem consultationReceivedCentrally (withinRemit : Bool) :
    receivedBy12345 .consultation = true ∧
      timelyHandlingRequired .consultation withinRemit = withinRemit := by
  exact ⟨rfl, rfl⟩

example : timelyHandlingRequired .report true = true := by decide
example : timelyHandlingRequired .complaint false = false := by decide
example : oversightDutyCovered true true = true := by decide
example : oversightDutyCovered false true = false := by decide
```

</details>

> 第三十四条　本条例下列用语的含义是：
> 吸烟是指吸入、呼出烟草的烟雾或有害电子烟气雾，以及持有点燃的烟草制品的行为。
> 室内是指有顶部遮蔽且四周封闭总面积达百分之五十以上的建筑物、构筑物内的所有空间。

[第 34 条 · 室内的定义 · 查看 Lean 形式化](杭州市公共场所控制吸烟条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室内的定义。建筑物或构筑物内的空间须有顶部遮蔽，且四周封闭面积比例至少为百分之五十 -/
def indoorSpace (inBuildingOrStructure roofCover : Bool)
    (enclosedArea totalSurroundingArea : Nat) : Prop :=
  inBuildingOrStructure = true ∧ roofCover = true ∧
  0 < totalSurroundingArea ∧ enclosedArea ≤ totalSurroundingArea ∧
  totalSurroundingArea ≤ 2 * enclosedArea

theorem halfEnclosedWithRoofQualifies (enclosed total : Nat)
    (positive : 0 < total) (half : total = 2 * enclosed) :
    indoorSpace true true enclosed total := by
  unfold indoorSpace
  exact ⟨rfl, rfl, positive, by omega, by omega⟩

example : indoorSpace true true 50 100 := by unfold indoorSpace; decide
example : ¬ indoorSpace true true 49 100 := by unfold indoorSpace; decide
example : ¬ indoorSpace true false 80 100 := by unfold indoorSpace; decide
```

</details>

### [杭州市公共汽车客运管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79)

索引公布日 2013-04-09。

> 第二十六条　禁止下列损害公共汽车客运服务设施或者影响其正常运行的行为:
> （一）擅自拆除、迁移、占用客运服务设施；
> （二）在线路站点沿道路前后三十米内停放非公交车辆、堆放物品；
> （三）在电车触线净空高度内修建建（构）筑物或者其他设施；
> （四）其他损害公共汽车客运服务设施或者影响其正常运行的行为。
> 利用公共汽车客运服务设施、车辆发布广告的，不得覆盖站牌标识和车辆运行标识，不得妨碍车辆行车、进出站观察视线，不得影响安全驾驶。

[第 26 条 · 第二项 · 查看 Lean 形式化](杭州市公共汽车客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。沿道路距站点不超过三十米时，不得停放非公交车辆或堆放物品 -/
def stationRestriction (distance : Nat) (nonBusParked goodsStored : Bool) : Bool :=
  decide (distance ≤ 30) && (nonBusParked || goodsStored)

theorem stationRestrictionOutside (distance : Nat) (vehicle goods : Bool)
    (h : 30 < distance) : stationRestriction distance vehicle goods = false := by
  simp [stationRestriction, Nat.not_le_of_gt h]

example : stationRestriction 30 true false = true := by decide
example : stationRestriction 30 false true = true := by decide
example : stationRestriction 31 true true = false := by decide
example : stationRestriction 15 false false = false := by decide
```

</details>

> 第四十条　装有空调设施的公共汽车营运时，驾驶员、乘务员应当按照规定开启空调设施。具体规定由道路运输管理机构制定。
> 除前款规定应当开启空调设施的情形外，驾驶员、乘务员应当开启车辆通风换气设施。

[第 40 条 · 空调和通风设备开启义务 · 查看 Lean 形式化](杭州市公共汽车客运管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 空调和通风设备开启义务。营运时有空调且按规定应开启的，开启空调，其余情形开启通风换气设施 -/
inductive CabinEquipment where
  | airConditioning
  | ventilation
  deriving DecidableEq

def requiredCabinEquipment (operating hasAC policyRequiresAC : Bool) :
    Option CabinEquipment :=
  if operating then
    some (if hasAC && policyRequiresAC then .airConditioning else .ventilation)
  else
    none

theorem ventilationWithoutAirConditioning (policyRequiresAC : Bool) :
    requiredCabinEquipment true false policyRequiresAC = some .ventilation := by
  rfl

example : requiredCabinEquipment true true true = some .airConditioning := by decide
example : requiredCabinEquipment true true false = some .ventilation := by decide
example : requiredCabinEquipment false true true = none := by decide
```

</details>

### [杭州市公园管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9)

索引公布日 2014-12-31。

> 第八条　公园控制性详细规划确定的公园用地，任何单位和个人不得侵占或擅自改变其使用性质。
> 因特殊情况确需调整公园用地的，应报市人民政府批准，并就近补偿相应的公园用地。市人民政府批准的公园用地调整方案，应报市人大常委会备案。

[第 8 条 · 特殊情况确需调整规划公园用地 · 查看 Lean 形式化](杭州市公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情况确需调整规划公园用地。市政府批准，就近补偿相应用地，批准后向市人大常委会备案。 -/
def AdjustmentSteps (approved nearbyCompensation filed : Bool) : Prop :=
  approved = true ∧ nearbyCompensation = true ∧ filed = true

theorem adjustment_requires_all_steps {approved compensated filed : Bool}
    (h : AdjustmentSteps approved compensated filed) :
    approved = true ∧ compensated = true ∧ filed = true :=
  h

example : AdjustmentSteps true true true := by unfold AdjustmentSteps; decide
example : ¬ AdjustmentSteps true true false := by unfold AdjustmentSteps; decide
```

</details>

> 第二十条　公园业主单位应加强车辆管理。除老、幼、病、残者使用其专用车辆外，其他车辆未经允许不得进入公园。经允许进入的车辆，应使其行驶和停放不影响游览和安全。

[第 20 条 · 进入公园的车辆 · 查看 Lean 形式化](杭州市公园管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进入公园的车辆。老、幼、病、残者使用的专用车辆适用许可例外，经允许进入的车辆应确保行驶和停放均不影响游览及安全。 -/
def VehicleRule (specialUse permitted safeDriving safeParking : Bool) : Prop :=
  (specialUse = true ∨ permitted = true) ∧
    (permitted = true → safeDriving = true ∧ safeParking = true)

theorem ordinary_vehicle_requires_permission {permitted safeDriving safeParking : Bool}
    (h : VehicleRule false permitted safeDriving safeParking) : permitted = true := by
  rcases h.1 with special | permission
  · cases special
  · exact permission

example : VehicleRule true false true true := by unfold VehicleRule; decide
example : ¬ VehicleRule false true true false := by unfold VehicleRule; decide
example : ¬ VehicleRule false false true true := by unfold VehicleRule; decide
```

</details>

### [杭州市公安机关警务辅助人员管理规定](https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705)

索引公布日 2020-12-09，施行日 2021-01-01。

> 第十九条　警务辅助人员在履行职责过程中，存在可能影响其公正履职的情形的，应当回避。当事人及其法定代理人有权提出回避申请。
> 前款规定的回避，由警务辅助人员所在的公安机关决定。

[第 19 条 · 第一款及第二款 · 查看 Lean 形式化](杭州市公安机关警务辅助人员管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款及第二款。当事人或其法定代理人可申请回避；履职中可能影响公正时应当回避，由辅警所在公安机关决定 -/
inductive RecusalApplicant where
  | party | legalRepresentative | other

def mayRequestRecusal : RecusalApplicant → Bool
  | .party | .legalRepresentative => true
  | .other => false

def recusalRequired (performingDuties possibleBias : Bool) : Bool :=
  performingDuties && possibleBias

theorem recusal_preserves_application_rights (active bias : Bool)
    (_ : recusalRequired active bias = true) :
    mayRequestRecusal .party = true ∧ mayRequestRecusal .legalRepresentative = true :=
  ⟨rfl, rfl⟩

example : recusalRequired true true = true := rfl
example : recusalRequired true false = false := rfl
example : mayRequestRecusal .other = false := rfl
```

</details>

> 第二十四条　警务辅助人员协助人民警察依法履行职责的行为受法律保护，其履行职责行为的法律后果由所在公安机关承担。
> 警务辅助人员履行职责时，对公民、法人或者其他组织合法权益造成损害的，由公安机关依法承担赔偿责任。
> 妨碍警务辅助人员依法履行职责或者对警务辅助人员实施不法侵害的，依法追究行为人的法律责任。

[第 24 条 · 第二款 · 查看 Lean 形式化](杭州市公安机关警务辅助人员管理规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。辅警履职时损害公民、法人或其他组织合法权益的，由公安机关依法承担赔偿责任 -/
inductive AffectedParty where
  | citizen | legalPerson | otherOrganization

def policeCompensationRequired (_ : AffectedParty)
    (performingDuties harmToLawfulInterests : Bool) : Bool :=
  performingDuties && harmToLawfulInterests

theorem compensation_for_each_protected_party (party : AffectedParty) :
    policeCompensationRequired party true true = true := rfl

example : policeCompensationRequired .otherOrganization true true = true := rfl
example : policeCompensationRequired .legalPerson true false = false := rfl
example : policeCompensationRequired .citizen false true = false := rfl
```

</details>

### [杭州市公路条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95)

索引公布日 2015-08-24。

> 第二十条　同时具有城市道路功能的公路路段，经同级人民政府决定移交管理的，由公路管理机构移交相应的管理单位负责养护和管理。
> 因公路改建或者改线等原因，原有公路不再作为公路使用的，应当按照公路报废的有关规定处理，由原管理单位移交给所在地区、县（市）人民政府指定的行政管理部门接收。属于村道的，由原管理单位移交给村道所在地的村民委员会。

[第 20 条 · 第二款原公路报废后的接收单位 · 查看 Lean 形式化](杭州市公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款原公路报废后的接收单位。原公路不再作为公路使用时，由原管理单位向指定行政管理部门移交，村道移交所在地村民委员会 -/
inductive RetiredRoadRecipient where
  | designatedDepartment
  | villageCommittee
  deriving DecidableEq

def retiredRoadRecipient (noLongerUsedAsRoad isVillageRoad : Bool) :
    Option RetiredRoadRecipient :=
  if noLongerUsedAsRoad then
    if isVillageRoad then some .villageCommittee else some .designatedDepartment
  else none

theorem retiredVillageRoadGoesToVillageCommittee :
    retiredRoadRecipient true true = some .villageCommittee := rfl

example : retiredRoadRecipient true false = some .designatedDepartment := rfl
example : retiredRoadRecipient false true = none := rfl
```

</details>

> 第三十九条　收费公路经营企业应当对收费公路服务区的各种设施进行维护，使其保持良好的运行状态。
> 服务区内的停车场、公共厕所和供电、供水、加油等设施应当二十四小时提供服务。其中，停车场、公共厕所、供水设施应当免费。
> 服务区内新建公共厕所，应当充分考虑人流量和男女性别差异，并设置一定数量的无障碍设施和婴儿护理台，为女性、残疾人和携带婴儿者提供便利。
> 服务区内已有的公共厕所应当在本条例实施后一年内按照前款规定的要求进行改造。

[第 39 条 · 第二款明列设施的服务时间和收费 · 查看 Lean 形式化](杭州市公路条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款明列设施的服务时间和收费。收费公路服务区的明列设施全天提供服务，停车场、公共厕所和供水设施还应免费 -/
inductive ServiceAreaFacility where
  | parking
  | publicToilet
  | electricity
  | water
  | fuel

def facilityMeetsServiceRules (facility : ServiceAreaFacility)
    (openAllDay freeOfCharge : Bool) : Bool :=
  openAllDay && match facility with
  | .parking | .publicToilet | .water => freeOfCharge
  | .electricity | .fuel => true

theorem publicToiletMustBeOpenAndFree (openAllDay freeOfCharge : Bool)
    (compliant : facilityMeetsServiceRules .publicToilet openAllDay freeOfCharge = true) :
    openAllDay = true ∧ freeOfCharge = true := by
  exact Bool.and_eq_true_iff.mp compliant

example : facilityMeetsServiceRules .water true true = true := rfl
example : facilityMeetsServiceRules .parking true false = false := rfl
example : facilityMeetsServiceRules .fuel false true = false := rfl
```

</details>

### [杭州市农村公路条例](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c)

索引公布日 2024-01-02，施行日 2024-03-01。

> 第四十六条　对农村公路以外的，实际承担交通运输公共服务功能的农村道路（包含林道、机耕道等），区、县（市）人民政府可以参照本条例，制定相应的建设、养护及资金管理办法。

[第 46 条 · 参照制定办法的道路条件 · 查看 Lean 形式化](杭州市农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照制定办法的道路条件。区、县（市）人民政府可以对农村公路以外、实际承担交通运输公共服务功能的农村道路参照本条例制定相应办法 -/
def roadEligibleForReference (ruralRoad ruralHighway providesTransportPublicService : Bool) : Bool :=
  ruralRoad && !ruralHighway && providesTransportPublicService

theorem ruralHighwayExcludedFromReference (providesService : Bool) :
    roadEligibleForReference true true providesService = false := by
  rfl

example : roadEligibleForReference true false true = true := by decide
example : roadEligibleForReference true false false = false := by decide
```

</details>

> 第四十七条　本条例下列用语的含义：
> （一）县道，是指除国道、省道以外的县际间公路，以及连接县级人民政府所在地与乡镇人民政府和主要商品、农产品生产、集散地的公路；
> （二）乡道，是指除县道及县道以上等级公路以外的乡际间公路，以及连接乡镇人民政府所在地与建制村的公路；
> （三）村道，是指除乡道及乡道以上等级公路以外的连接建制村与建制村、建制村与自然村、自然村与自然村、建制村与外部的公路，不包括村内街巷和农田间的机耕道；
> （四）附属设施，是指为了保护农村公路和保障农村公路安全畅通所设置的农村公路安全防护、排水、养护、管理、运营服务、交通安全等设施、设备以及专用建筑物、构筑物等。

[第 47 条 · 第三项村道的定义 · 查看 Lean 形式化](杭州市农村公路条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项村道的定义。连接方式符合列举范围且不属于乡道及以上等级，方可归入村道，村内街巷和农田间机耕道除外 -/
def villageRoad (qualifyingConnection townshipOrHigher villageLane farmTrack : Bool) : Bool :=
  !townshipOrHigher && !villageLane && !farmTrack && qualifyingConnection

theorem farmTrackExcludedFromVillageRoad (qualifyingConnection townshipOrHigher villageLane : Bool) :
    villageRoad qualifyingConnection townshipOrHigher villageLane true = false := by
  cases townshipOrHigher <;> cases villageLane <;> rfl

example : villageRoad true false false false = true := by decide
example : villageRoad true false true false = false := by decide
```

</details>

### [杭州市农村集体经济组织财务管理规定](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe)

索引公布日 2023-10-12，施行日 2024-01-01。

> 第十一条　农村集体经济组织的资金往来实行在线支付、转账结算的方式，按照国家有关规定可以使用现金的除外。
> 推行农村集体经济组织大额存款竞争性存放制度。农村集体经济组织可以委托区、县（市）农业农村主管部门或者乡镇人民政府、街道办事处组织公开招投标，确定存储本集体经济组织大额存款的商业银行。
> 大额存款标准由区、县（市）人民政府确定。

[第 11 条 · 资金往来的结算方式 · 查看 Lean 形式化](杭州市农村集体经济组织财务管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资金往来的结算方式。在线支付和转账结算属于通常方式，现金结算须符合国家规定的例外。 -/
inductive SettlementMethod where
  | online
  | transfer
  | cash
  | other

def settlementAllowed (method : SettlementMethod) (cashAllowedByNationalRules : Bool) : Bool :=
  by
    cases method
    · exact true
    · exact true
    · exact cashAllowedByNationalRules
    · exact false

theorem settlementMethodsAndCashException (exception : Bool) :
    settlementAllowed .online exception = true ∧
      settlementAllowed .transfer exception = true ∧
      (settlementAllowed .cash exception = true ↔ exception = true) :=
  ⟨rfl, rfl, Iff.rfl⟩

example : settlementAllowed .cash true = true := rfl
example : settlementAllowed .cash false = false := rfl
```

</details>

> 第十八条　推行农村集体经济组织会计委托代理制度。农村集体经济组织可以依法委托经批准设立从事会计代理记帐业务的中介机构代理会计业务，但不得改变其资产所有权、使用权、审批权和监督权。
> 乡镇人民政府，街道办事处依法委托经批准设立从事会计代理记帐业务的中介机构或者聘用会计人员为农村集体经济组织提供会计服务的，相关经费纳入同级财政予以保障，具体标准由区、县（市）人民政府依法确定，并建立动态调整机制。

[第 18 条 · 农村集体经济组织委托代理会计业务 · 查看 Lean 形式化](杭州市农村集体经济组织财务管理规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体经济组织委托代理会计业务。委托须依法进行，受托中介须经批准设立并从事会计代理记账，且须保留集体资产的所有权、使用权、审批权和监督权。 -/
structure AssetRightsPreservation where
  ownership : Bool
  use : Bool
  approval : Bool
  oversight : Bool

def accountingAgencyAllowed
    (lawfulEntrustment approvedBookkeepingAgency : Bool)
    (rights : AssetRightsPreservation) : Prop :=
  lawfulEntrustment = true ∧ approvedBookkeepingAgency = true ∧
    rights.ownership = true ∧ rights.use = true ∧
    rights.approval = true ∧ rights.oversight = true

theorem accountingAgencyPreservesAssetRights
    (lawful approved : Bool) (rights : AssetRightsPreservation)
    (allowed : accountingAgencyAllowed lawful approved rights) :
    rights.ownership = true ∧ rights.use = true ∧
      rights.approval = true ∧ rights.oversight = true :=
  allowed.2.2

example : accountingAgencyAllowed true true ⟨true, true, true, true⟩ := by
  unfold accountingAgencyAllowed
  decide

example : ¬ accountingAgencyAllowed true true ⟨true, true, true, false⟩ := by
  unfold accountingAgencyAllowed
  decide
```

</details>

### [杭州市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b)

索引公布日 2023-04-06，施行日 2023-05-01。

> 第二十四条　编制或者修改国土空间详细规划，应当根据历史文化保护需要，与历史文化名城、街区、名镇、名村保护规划以及历史风貌区保护规划相衔接，并符合历史建筑、传统风貌建筑的保护要求。有条件的地区，历史文化名村保护规划可以和村庄规划合并编制，历史文化街区、历史风貌区保护规划可以和详细规划合并编制。

[第 24 条 · 第二十四条第二句的合并编制 · 查看 Lean 形式化](杭州市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条第二句的合并编制。在有条件的地区，仅对本句所列保护规划和对应规划组合建模 -/
inductive ProtectionPlan where
  | historicVillage | historicBlock | historicArea
inductive PartnerPlan where
  | village | detailed

def mayMergePlans (localConditions : Bool) (protection : ProtectionPlan)
    (partner : PartnerPlan) : Bool :=
  localConditions && (match protection, partner with
  | .historicVillage, .village => true
  | .historicBlock, .detailed => true
  | .historicArea, .detailed => true
  | _, _ => false)

theorem historicAreaMayMergeWithDetail :
    mayMergePlans true .historicArea .detailed = true := rfl

example : mayMergePlans true .historicVillage .village = true := rfl
example : mayMergePlans true .historicVillage .detailed = false := rfl
example : mayMergePlans false .historicBlock .detailed = false := rfl
```

</details>

> 第三十三条　因公共利益需要进行建设活动，对历史建筑无法实施原址保护、必须迁移异地保护或者拆除的，建设单位应当提供迁移或拆除的必要性与可行性论证报告、迁移方案等相关资料，经区、县（市）历史文化名城保护委员会组织论证，向社会公示方案后，依照国家和省有关规定报请批准。

[第 33 条 · 第三十三条的迁移或拆除报批程序 · 查看 Lean 形式化](杭州市历史文化名城保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十三条的迁移或拆除报批程序。以公共利益建设、无法原址保护和必须迁移或拆除为适用条件，单独检查提交材料、组织论证和向社会公示 -/
def relocationProcedureApplies (publicInterestBuild cannotPreserveInPlace
    mustRelocate mustDemolish : Bool) : Bool :=
  publicInterestBuild && cannotPreserveInPlace && (mustRelocate || mustDemolish)

def readyToSeekRelocationApproval (publicInterestBuild cannotPreserveInPlace
    mustRelocate mustDemolish documents committeeReview publicNotice : Bool) : Bool :=
  relocationProcedureApplies publicInterestBuild cannotPreserveInPlace mustRelocate
    mustDemolish && documents && committeeReview && publicNotice

theorem missingNoticeBlocksSubmission (publicInterestBuild cannotPreserveInPlace
    mustRelocate mustDemolish documents committeeReview : Bool) :
    readyToSeekRelocationApproval publicInterestBuild cannotPreserveInPlace mustRelocate
      mustDemolish documents committeeReview false = false := by
  simp [readyToSeekRelocationApproval]

example : readyToSeekRelocationApproval true true false true true true true = true := rfl
example : readyToSeekRelocationApproval true false true false true true true = false := rfl
```

</details>

### [杭州市国有土地上房屋征收与补偿条例](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803)

索引公布日 2022-06-06，施行日 2022-08-01。

> 第二十一条　市和区、县（市）人民政府作出房屋征收决定前，征收补偿费用应当足额到位、专户存储、专款专用。用于产权调换房屋的价值可以折算为补偿费用，具体办法由市人民政府规定。

[第 21 条 · 征收决定前的补偿费用 · 查看 Lean 形式化](杭州市国有土地上房屋征收与补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征收决定前的补偿费用。足额到位、专户存储、专款专用须同时符合 -/
def article21Funding (fullyAvailable separateAccount dedicatedUse : Bool) : Bool :=
  fullyAvailable && separateAccount && dedicatedUse

theorem article21_shortfall_fails (separateAccount dedicatedUse : Bool) :
    article21Funding false separateAccount dedicatedUse = false := rfl

example : article21Funding true true true = true := by decide
example : article21Funding true true false = false := by decide
```

</details>

> 第三十五条　房屋征收部门提供周转用房的，不支付临时安置费；超过过渡期限未交付用于产权调换房屋的，除继续提供周转用房外，还应当自逾期之月起按照市和县（市）人民政府公布的最新标准支付临时安置费，房屋征收部门在过渡期限内已经按照补偿协议提供用于产权调换房屋但是因被征收人原因未能完成交付的除外。
> 房屋征收部门交付用于产权调换房屋的，被征收人应当自交付后六个月内腾退周转用房。

[第 35 条 · 周转用房逾期交付的临时安置费 · 查看 Lean 形式化](杭州市国有土地上房屋征收与补偿条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 周转用房逾期交付的临时安置费。提供周转用房且超过过渡期限未完成交付时，自逾期之月按最新标准支付，期限内依约提供而因被征收人原因未能完成交付的除外 -/
def article35LateFee
    (turnoverHousing overdueUndelivered providedAsAgreedInTime recipientCause : Bool) : Bool :=
  turnoverHousing && overdueUndelivered && !(providedAsAgreedInTime && recipientCause)

theorem article35_recipient_exception (turnoverHousing overdueUndelivered : Bool) :
    article35LateFee turnoverHousing overdueUndelivered true true = false := by
  cases turnoverHousing <;> cases overdueUndelivered <;> rfl

example : article35LateFee true true false true = true := by decide
example : article35LateFee true false false false = false := by decide
```

</details>

### [杭州市土地管理规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d)

索引公布日 2003-05-15。

> 第二十二条　土地使用权转让申报价格低于标定地价百分之二十（含）以上的，在同等条件下，市、县（市）人民政府有优先购买权。

[第 22 条 · 同等条件下的土地使用权转让 · 查看 Lean 形式化](杭州市土地管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件下的土地使用权转让。申报价格至少低于标定地价百分之二十，市、县（市）人民政府有优先购买权 -/
def hasPurchasePriority (equalTerms : Prop) (declared benchmark : Nat) : Prop :=
  equalTerms ∧ 0 < benchmark ∧ 5 * declared ≤ 4 * benchmark

theorem priorityAtEightyPercent (declared benchmark : Nat)
    (equalTerms : Prop) (terms : equalTerms) (positive : 0 < benchmark)
    (atBoundary : 5 * declared = 4 * benchmark) :
    hasPurchasePriority equalTerms declared benchmark :=
  ⟨terms, positive, Nat.le_of_eq atBoundary⟩

example : hasPurchasePriority True 80 100 := by
  unfold hasPurchasePriority
  decide
example : ¬ hasPurchasePriority True 81 100 := by
  unfold hasPurchasePriority
  decide
example : ¬ hasPurchasePriority False 70 100 := by
  unfold hasPurchasePriority
  decide
```

</details>

> 第二十四条　农村村民出租、出卖或者以其他形式转让住房，再申请宅基地的，不予批准。村民宅基地经批准后连续两年未建成住房的，宅基地批准文件失效；仍需建房的，应当重新申请宅基地。
> 农村宅基地面积标准，由市、县（市）人民政府作出具体规定。

[第 24 条 · 批准宅基地后连续未建成住房 · 查看 Lean 形式化](杭州市土地管理规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准宅基地后连续未建成住房。经批准后连续两年未建成住房，批准文件失效，仍需建房时应当重新申请 -/
def homesteadApprovalExpires (approved : Prop) (unbuiltYears : Nat) : Prop :=
  approved ∧ 2 ≤ unbuiltYears

def mustReapplyForHomestead (approved stillNeedsHousing : Prop) (unbuiltYears : Nat) : Prop :=
  homesteadApprovalExpires approved unbuiltYears ∧ stillNeedsHousing

theorem reapplyAfterExpiry (approved stillNeedsHousing : Prop) (unbuiltYears : Nat)
    (expired : homesteadApprovalExpires approved unbuiltYears)
    (need : stillNeedsHousing) :
    mustReapplyForHomestead approved stillNeedsHousing unbuiltYears :=
  ⟨expired, need⟩

example : mustReapplyForHomestead True True 2 := by
  unfold mustReapplyForHomestead homesteadApprovalExpires
  decide
example : ¬ mustReapplyForHomestead True True 1 := by
  unfold mustReapplyForHomestead homesteadApprovalExpires
  decide
example : ¬ mustReapplyForHomestead True False 2 := by
  unfold mustReapplyForHomestead homesteadApprovalExpires
  decide
```

</details>

### [杭州市地名管理办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5)

索引公布日 2001-01-11。

> 第二十一条　居住区名称、本办法第三条第（五）、（七）、（九）项所列地名的申报人应当在领取建设工程规划许可证后，申领建设工程竣工规划验收合格证前办理地名申报手续。

[第 21 条 · 指定地名申报的办理时段 · 查看 Lean 形式化](杭州市地名管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定地名申报的办理时段。对本条所列地名，以可排序时点表示许可领取、地名申报和验收合格证申领 -/
def nameFilingInWindow (permitReceived nameFiled acceptanceRequested : Nat) : Prop :=
  permitReceived < nameFiled ∧ nameFiled < acceptanceRequested

theorem no_name_filing_window_when_order_reversed
    (permitReceived nameFiled acceptanceRequested : Nat)
    (reversed : acceptanceRequested ≤ permitReceived) :
    ¬ nameFilingInWindow permitReceived nameFiled acceptanceRequested := by
  intro valid
  exact (Nat.not_lt_of_ge reversed) (Nat.lt_trans valid.1 valid.2)

example : nameFilingInWindow 1 2 3 := by
  unfold nameFilingInWindow
  decide

example : ¬ nameFilingInWindow 1 3 3 := by
  unfold nameFilingInWindow
  decide
```

</details>

> 第二十五条　除门牌号、住宅楼幢号外，依法批准命名、更名和注销的地名，市或者区、县（市）地名主管部门应当自批准或者注销之日起三个月内向社会公布。

[第 25 条 · 批准命名、更名和注销后的公布 · 查看 Lean 形式化](杭州市地名管理办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准命名、更名和注销后的公布。门牌号和住宅楼幢号均为例外，其他依法批准命名、更名和注销地名须在三个月内公布 -/
inductive PublishedNameKind
  | streetNumber | residentialBuildingNumber | other

def timelyNamePublication
    (kind : PublishedNameKind) (approvedOrCancelled : Bool)
    (publicationWithinThreeMonths : Bool) : Bool :=
  match kind with
  | .streetNumber | .residentialBuildingNumber => true
  | .other => !approvedOrCancelled || publicationWithinThreeMonths

theorem unpublished_non_exempt_name_fails :
    timelyNamePublication .other true false = false := rfl

example : timelyNamePublication .streetNumber true false = true := rfl
example : timelyNamePublication .other true true = true := rfl
example : timelyNamePublication .other true false = false := rfl
```

</details>

### [杭州市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306)

索引公布日 2017-12-08，施行日 2017-12-08。

> 第三十六条　在建设用地规划许可证核定的用地界限（含项目建设用地和周边公共用地）内，按规定应当予以拆除的原有建筑物、构筑物和其他因施工需要临时搭建的设施，建设单位或者个人应当在申请建设工程竣工规划核实前自行拆除并清理完场地。

[第 36 条 · 竣工规划核实申请前的拆除和清场 · 查看 Lean 形式化](杭州市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工规划核实申请前的拆除和清场。在核定用地界限内属于应拆范围时，申请前须自行拆除并清场。 -/
abbrev article36PreApplication
    (withinApprovedBoundary demolitionRequired selfDemolished siteCleared : Bool) : Prop :=
  (withinApprovedBoundary = true ∧ demolitionRequired = true) →
    selfDemolished = true ∧ siteCleared = true

theorem article36_clearing_required :
    ¬ article36PreApplication true true true false := by
  decide

example : article36PreApplication true true true true := by decide
example : ¬ article36PreApplication true true false true := by decide
example : article36PreApplication true false false false := by decide
```

</details>

> 第三十七条　在建设工程施工期间以及竣工阶段，市、县（市）人民政府城乡规划主管部门应当对城乡规划区内建设工程是否符合规划要求进行检查，任何单位和个人不得阻挠。

[第 37 条 · 规划检查的阶段及不得阻挠 · 查看 Lean 形式化](杭州市城乡规划条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划检查的阶段及不得阻挠。对城乡规划区内工程，市、县（市）人民政府城乡规划主管部门在施工和竣工阶段应当检查规划符合性；单位和个人均不得阻挠此类检查。 -/
inductive Article37Phase where
  | construction
  | completion
  | other

inductive Article37Authority where
  | competentMunicipalPlanningDepartment
  | competentCountyLevelPlanningDepartment
  | other

inductive Article37InterferingParty where
  | organization
  | individual

def article37CoveredPhase : Article37Phase → Bool
  | .construction | .completion => true
  | .other => false

def article37CompetentAuthority : Article37Authority → Bool
  | .competentMunicipalPlanningDepartment | .competentCountyLevelPlanningDepartment => true
  | .other => false

def article37InspectionRequired (insidePlanningArea : Bool)
    (phase : Article37Phase) (authority : Article37Authority) : Bool :=
  insidePlanningArea && article37CoveredPhase phase && article37CompetentAuthority authority

def article37InspectionDutyMet (insidePlanningArea : Bool)
    (phase : Article37Phase) (authority : Article37Authority)
    (planningComplianceChecked : Bool) : Bool :=
  !article37InspectionRequired insidePlanningArea phase authority || planningComplianceChecked

def article37NonObstructionDutyMet (insidePlanningArea : Bool)
    (phase : Article37Phase) (authority : Article37Authority)
    (inspectionTakingPlace : Bool) (party : Article37InterferingParty)
    (obstructs : Bool) : Bool :=
  match party with
  | .organization | .individual =>
      !(article37InspectionRequired insidePlanningArea phase authority &&
        inspectionTakingPlace && obstructs)

theorem article37_inspection_both_stages (phase : Article37Phase)
    (authority : Article37Authority) (party : Article37InterferingParty)
    (hPhase : article37CoveredPhase phase = true)
    (hAuthority : article37CompetentAuthority authority = true) :
    article37InspectionDutyMet true phase authority false = false ∧
    article37NonObstructionDutyMet true phase authority true party true = false := by
  constructor
  · simp [article37InspectionDutyMet, article37InspectionRequired, hPhase, hAuthority]
  · cases party <;>
      simp [article37NonObstructionDutyMet, article37InspectionRequired, hPhase, hAuthority]

example : article37InspectionDutyMet true .construction .competentMunicipalPlanningDepartment
    true = true := rfl
example : article37InspectionDutyMet true .completion .competentCountyLevelPlanningDepartment
    false = false := rfl
example : article37InspectionDutyMet true .other .competentMunicipalPlanningDepartment
    false = true := rfl
example : article37InspectionDutyMet false .construction .competentMunicipalPlanningDepartment
    false = true := rfl
example : article37InspectionDutyMet true .completion .other false = true := rfl
example : article37NonObstructionDutyMet true .construction .competentMunicipalPlanningDepartment
    true .organization true = false := rfl
example : article37NonObstructionDutyMet true .completion .competentCountyLevelPlanningDepartment
    true .individual false = true := rfl
example : article37NonObstructionDutyMet true .other .competentMunicipalPlanningDepartment
    true .individual true = true := rfl
example : article37NonObstructionDutyMet false .construction .competentMunicipalPlanningDepartment
    true .organization true = true := rfl
```

</details>

### [杭州市城市供水管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89)

索引公布日 2014-12-31。

> 第十八条　新建、改建、扩建的工程项目，应按规定建设配套节约用水设施，节约用水设施的技术指标应符合国家规定。
> 城市供水行政主管部门应当参与节约用水设施的竣工验收，竣工验收不合格的，主体工程项目不得投入使用。

[第 18 条 · 工程项目的配套节约用水设施、验收参与及投入使用限制 · 查看 Lean 形式化](杭州市城市供水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程项目的配套节约用水设施、验收参与及投入使用限制。新建、改建、扩建项目应按规定建设配套节水设施，其技术指标应符合国家规定；供水行政主管部门应参与竣工验收；验收不合格时禁止主体项目投入使用 -/
structure WaterSavingProject where
  requiredFacilitiesBuilt : Prop
  technicalIndicatorsMeetNationalRules : Prop
  waterAuthorityParticipatesInAcceptance : Prop
  acceptanceFailed : Prop
  mainProjectInUse : Prop

def meetsWaterSavingProjectRequirements (project : WaterSavingProject) : Prop :=
  project.requiredFacilitiesBuilt ∧
    project.technicalIndicatorsMeetNationalRules ∧
    project.waterAuthorityParticipatesInAcceptance ∧
    (project.acceptanceFailed → ¬ project.mainProjectInUse)

theorem waterSavingRequirements (project : WaterSavingProject) :
    meetsWaterSavingProjectRequirements project ↔
      (project.requiredFacilitiesBuilt ∧ project.technicalIndicatorsMeetNationalRules) ∧
      project.waterAuthorityParticipatesInAcceptance ∧
      ¬ (project.acceptanceFailed ∧ project.mainProjectInUse) := by
  constructor
  · rintro ⟨built, standards, participated, restriction⟩
    exact ⟨⟨built, standards⟩, participated, fun facts => restriction facts.1 facts.2⟩
  · rintro ⟨⟨built, standards⟩, participated, restriction⟩
    exact ⟨built, standards, participated, fun failed used => restriction ⟨failed, used⟩⟩

example : meetsWaterSavingProjectRequirements ⟨True, True, True, True, False⟩ :=
  ⟨True.intro, True.intro, True.intro, fun _ used => used⟩

example : ¬ meetsWaterSavingProjectRequirements ⟨True, True, True, True, True⟩ :=
  fun requirements => requirements.2.2.2 True.intro True.intro

example : ¬ meetsWaterSavingProjectRequirements ⟨True, True, False, False, True⟩ :=
  fun requirements => requirements.2.2.1

example : ¬ meetsWaterSavingProjectRequirements ⟨False, True, True, False, False⟩ :=
  fun requirements => requirements.1
```

</details>

> 第三十三条　用户用水设施的清洗、消毒应由专业清洗单位进行。

[第 33 条 · 用户设施清洁的承办资格 · 查看 Lean 形式化](杭州市城市供水管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用户设施清洁的承办资格。用户用水设施清洗消毒由专业清洗单位实施 -/
def professionalWaterFacilityCleaning (userWaterFacility cleaningOrDisinfection professionalCleaningProvider : Bool) : Bool :=
  userWaterFacility && cleaningOrDisinfection && professionalCleaningProvider

theorem professionalWaterFacilityCleaningBoundary :
    professionalWaterFacilityCleaning true true true = true ∧ professionalWaterFacilityCleaning true true false = false := by decide

example : professionalWaterFacilityCleaning true true true = true := by decide
example : professionalWaterFacilityCleaning true true false = false := by decide
```

</details>

> 第四十一条　用户因拆迁等原因要求停止供水的，应及时到城市公共供水企业办理拆表销户手续，结清费用。单位因房产移交、兼并等原因需变更用户的，应在结清费用的基础上，与城市公共供水企业重签供用水合同并办理过户手续。

[第 41 条 · 用户因拆迁等原因要求停止供水的手续及费用 · 查看 Lean 形式化](杭州市城市供水管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用户因拆迁等原因要求停止供水的手续及费用。用户应及时到城市公共供水企业办理拆表销户手续并结清费用 -/
structure RequestedSupplyTermination where
  timelyMeterRemovalAndAccountClosureAtSupplier : Prop
  feesSettled : Prop

def fulfillsRequestedSupplyTermination (request : RequestedSupplyTermination) : Prop :=
  request.timelyMeterRemovalAndAccountClosureAtSupplier ∧ request.feesSettled

theorem terminationRequiresFormalitiesAndSettlement
    (request : RequestedSupplyTermination) (h : fulfillsRequestedSupplyTermination request) :
    request.timelyMeterRemovalAndAccountClosureAtSupplier ∧ request.feesSettled := h

example : fulfillsRequestedSupplyTermination ⟨True, True⟩ :=
  ⟨True.intro, True.intro⟩

example : ¬ fulfillsRequestedSupplyTermination ⟨True, False⟩ := by
  intro h
  exact h.2
```

</details>

### [杭州市城市国际化促进条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e)

索引公布日 2023-06-02，施行日 2023-06-02。

> 第十三条　市和区、县（市）人民政府应当就以下事项制定政策措施，营造国际创新创业生态环境：
> （一）完善政产学研合作机制；
> （二）加强国际产业交流合作，建设创新创业平台；
> （三）引进和培育国际化人才；
> （四）引导资本服务于创新创业企业、投入技术研发；
> （五）培育科技型初创企业，推动小微企业发展；
> （六）促进知识产权保护与成果转化应用；
> （七）其他事项。

[第 13 条 · 第十三条第（一）至（六）项 · 查看 Lean 形式化](杭州市城市国际化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条第（一）至（六）项。以各项是否纳入政策措施为输入，核验明确列举事项的覆盖情况。 -/
def coversListedInnovationMeasures
    (cooperation internationalExchange entrepreneurshipPlatforms internationalTalent
      capitalForEnterprises capitalForResearch startupCultivation smallEnterpriseDevelopment
      intellectualProperty resultsApplication : Bool) : Bool :=
  cooperation && internationalExchange && entrepreneurshipPlatforms && internationalTalent &&
    capitalForEnterprises && capitalForResearch && startupCultivation &&
    smallEnterpriseDevelopment && intellectualProperty && resultsApplication

theorem startupOmissionFailsCoverage :
    coversListedInnovationMeasures true true true true true true false true true true = false := by
  decide

example : coversListedInnovationMeasures true true true true true true true true true true = true := by
  decide
example : coversListedInnovationMeasures true true true true true false true true true true = false := by
  decide
```

</details>

> 第十四条　规划建设创新园区、产业园区、国际合作园区等，建设国家自主创新示范区。

[第 14 条 · 园区及创新示范区规划建设 · 查看 Lean 形式化](杭州市城市国际化促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区及创新示范区规划建设。规划建设条列园区并建设国家自主创新示范区 -/
def innovationParkPlanning (innovationPark industrialPark internationalCooperationPark nationalInnovationDemonstrationZone : Bool) : Bool :=
  (innovationPark || industrialPark || internationalCooperationPark) && nationalInnovationDemonstrationZone

theorem innovationParkPlanningBoundary :
    innovationParkPlanning true true true true = true ∧ innovationParkPlanning true true true false = false := by decide

example : innovationParkPlanning true true true true = true := by decide
example : innovationParkPlanning true true true false = false := by decide
```

</details>

> 第十七条　发展数字经济，建设具有全球影响力的“互联网+”创新创业中心，形成国际一流的云平台和大数据平台，构建国际前沿和高端产业集群，建设全球领先的信息经济科创中心，培育具有国际竞争力的创新型领军企业。

[第 17 条 · 数字经济发展的政策内容 · 查看 Lean 形式化](杭州市城市国际化促进条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字经济发展的政策内容。建设数字创新创业中心、国际云与数据平台，培育产业集群及创新领军企业 -/
def digitalEconomyInternationalization (digitalEconomy innovationCenter cloudAndDataPlatforms industryClusters innovativeLeadEnterprises : Bool) : Bool :=
  digitalEconomy && innovationCenter && cloudAndDataPlatforms && industryClusters && innovativeLeadEnterprises

theorem digitalEconomyInternationalizationBoundary :
    digitalEconomyInternationalization true true true true true = true ∧ digitalEconomyInternationalization true true true true false = false := by decide

example : digitalEconomyInternationalization true true true true true = true := by decide
example : digitalEconomyInternationalization true true true true false = false := by decide
```

</details>

> 第二十七条　市和区、县（市）人民政府应当通过编制和实施城市设计，加强对城市景观风貌的规划设计和控制引导。
> 城市设计应当保护自然山水格局和历史文化遗存，体现地域特色、时代特征、人文精神和艺术品位。
> 城市核心区、重要沿山滨水区、历史风貌区等区域，可以划定为城市景观风貌重点管控区域。

[第 27 条 · 第二十七条第二款 · 查看 Lean 形式化](杭州市城市国际化促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条第二款。逐项核验城市设计保护自然山水格局、历史文化遗存并体现四项特征的要求。 -/
def meetsLandscapeDesignRequirements
    (naturalLandscape historicalRemains regionalCharacter contemporaryFeatures
      humanisticSpirit artisticQuality : Bool) : Bool :=
  naturalLandscape && historicalRemains && regionalCharacter && contemporaryFeatures &&
    humanisticSpirit && artisticQuality

theorem missingArtisticQualityFailsDesignCheck :
    meetsLandscapeDesignRequirements true true true true true false = false := by
  decide

example : meetsLandscapeDesignRequirements true true true true true true = true := by decide
example : meetsLandscapeDesignRequirements true false true true true true = false := by decide
```

</details>

### [杭州市城市地下管线建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79)

索引公布日 2026-06-02，施行日 2026-07-01。

> 第十二条　同步实施的管线工程，可以由主体建设工程建设单位统筹安排管线综合设计等技术前期工作。

[第 12 条 · 同步管线工程前期工作 · 查看 Lean 形式化](杭州市城市地下管线建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同步管线工程前期工作。主体工程建设单位可统筹同步实施管线的技术前期工作 -/
inductive DesignTask
  | integratedPipelineDesign
  | construction
  deriving DecidableEq

def mayCoordinateDesign (synchronous mainProjectDeveloper : Bool) (task : DesignTask) : Prop :=
  synchronous = true ∧ mainProjectDeveloper = true ∧ task = .integratedPipelineDesign

theorem synchronousPipelineDesignMayBeCoordinated
    {synchronous mainProjectDeveloper : Bool}
    (hs : synchronous = true) (hm : mainProjectDeveloper = true) :
    mayCoordinateDesign synchronous mainProjectDeveloper .integratedPipelineDesign :=
  ⟨hs, hm, rfl⟩

example : mayCoordinateDesign true true .integratedPipelineDesign := by
  unfold mayCoordinateDesign
  decide
example : ¬ mayCoordinateDesign false true .integratedPipelineDesign := by
  unfold mayCoordinateDesign
  decide
```

</details>

> 第二十七条　除法律、法规另有规定外，管线产权单位废弃城市地下管线的，应当采取封填管道、检查井等措施，进行无害化处理，消除环境和结构安全隐患；具备拆除条件时，应当及时予以拆除。
> 建设工程施工过程中，管线产权单位需要处置废弃的城市地下管线的，可以委托建设单位组织处置。

[第 27 条 · 废弃城市地下管线拆除 · 查看 Lean 形式化](杭州市城市地下管线建设管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 废弃城市地下管线拆除。法律法规无另行规定且具备拆除条件时，产权单位应及时拆除废弃管线 -/
def timelyRemovalRequired (abandoned feasible supersedingRule : Bool) : Prop :=
  abandoned = true ∧ feasible = true ∧ supersedingRule = false

theorem abandonedPipelineMustBeRemovedWhenFeasible
    {abandoned feasible supersedingRule : Bool}
    (ha : abandoned = true) (hf : feasible = true) (hr : supersedingRule = false) :
    timelyRemovalRequired abandoned feasible supersedingRule :=
  ⟨ha, hf, hr⟩

example : timelyRemovalRequired true true false := by
  unfold timelyRemovalRequired
  decide
example : ¬ timelyRemovalRequired true true true := by
  unfold timelyRemovalRequired
  decide
example : ¬ timelyRemovalRequired true false false := by
  unfold timelyRemovalRequired
  decide
```

</details>

### [杭州市城市房地产开发经营管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10)

索引公布日 2025-12-08，施行日 2025-12-08。

> 第六条　建设、房产行政主管部门应当对本市行政区域内房地产开发经营活动进行日常监督检查。

[第 6 条 · 日常监督检查 · 查看 Lean 形式化](杭州市城市房地产开发经营管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常监督检查。建设或房产行政主管部门对杭州市域内的房地产开发经营活动负日常监督检查职责 -/
inductive InspectionAuthority where
  | construction | housing | other

def routineInspectionRequired (authority : InspectionAuthority)
    (inCity isDevelopmentBusiness : Bool) : Bool :=
  match authority with
  | .construction | .housing => inCity && isDevelopmentBusiness
  | .other => false

theorem noRoutineInspectionOutsideCity (authority : InspectionAuthority)
    (isDevelopmentBusiness : Bool) :
    routineInspectionRequired authority false isDevelopmentBusiness = false := by
  cases authority <;> rfl

example : routineInspectionRequired .housing true true = true := by decide
example : routineInspectionRequired .construction true false = false := by decide
```

</details>

> 第十八条　商品房广告中关于房屋状况以及配套设施的说明应当真实、合法、准确，不得含有虚假或者引人误解的内容。

[第 18 条 · 商品房广告的房屋状况和配套设施说明 · 查看 Lean 形式化](杭州市城市房地产开发经营管理若干规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品房广告的房屋状况和配套设施说明。相关说明须真实、合法、准确，且不得虚假或引人误解 -/
def adDescriptionCompliant (truthful lawful accurate containsFalsehood misleading : Bool) :
    Bool :=
  truthful && lawful && accurate && !containsFalsehood && !misleading

theorem misleadingDescriptionFails (truthful lawful accurate containsFalsehood : Bool) :
    adDescriptionCompliant truthful lawful accurate containsFalsehood true = false := by
  simp [adDescriptionCompliant]

example : adDescriptionCompliant true true true false false = true := by decide
example : adDescriptionCompliant true false true false false = false := by decide
```

</details>

### [杭州市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339)

索引公布日 2011-06-09。

> 第十六条　鼓励发展屋顶绿化、垂直绿化等多种形式的立体绿化和开放式绿化。屋顶绿化、垂直绿化面积可按照比例折算为建设工程项目的附属绿地面积，具体办法由市人民政府另行制定。
> 新建机关、事业单位和文化、体育、教育等公共服务设施以及商业、金融等建设工程项目，其建筑适宜采取屋顶绿化的，应当实施屋顶绿化。
> 城市高架道路、轨道交通等市政公用设施适宜采取垂直绿化的，应当实施垂直绿化。
> 城市主要道路两侧沿线单位，除有特殊安全需要外，应当实施开放式绿化。

[第 16 条 · 第四款沿线单位的开放式绿化义务 · 查看 Lean 形式化](杭州市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款沿线单位的开放式绿化义务。城市主要道路两侧沿线单位原则上负有开放式绿化义务，特殊安全需要构成该款例外 -/
def openGreeningRequired (alongMainUrbanRoad specialSafetyNeed : Bool) : Bool :=
  alongMainUrbanRoad && !specialSafetyNeed

theorem specialSafetyNeedExempts (alongMainUrbanRoad : Bool) :
    openGreeningRequired alongMainUrbanRoad true = false := by
  cases alongMainUrbanRoad <;> rfl

example : openGreeningRequired true false = true := rfl
example : openGreeningRequired true true = false := rfl
example : openGreeningRequired false false = false := rfl
```

</details>

> 第四十一条　本条例第三十三条至第三十九条规定的行政处罚，其违法行为发生在杭州西湖风景名胜区范围内的，由市城市绿化行政主管部门作出决定；其违法行为发生在杭州西湖风景名胜区范围外的，由城市管理行政执法机关作出决定。

[第 41 条 · 第三十三条至第三十九条行政处罚的决定机关 · 查看 Lean 形式化](杭州市城市绿化管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十三条至第三十九条行政处罚的决定机关。相关违法行为发生在杭州西湖风景名胜区内外，分别由市城市绿化行政主管部门和城市管理行政执法机关决定 -/
inductive GreeningPenaltyAuthority where
  | municipalGreeningDepartment
  | urbanManagementEnforcement
  deriving DecidableEq

def greeningPenaltyAuthority (article : Nat) (insideScenicArea : Bool) :
    Option GreeningPenaltyAuthority :=
  if 33 ≤ article ∧ article ≤ 39 then
    if insideScenicArea then some .municipalGreeningDepartment
    else some .urbanManagementEnforcement
  else none

theorem outsideScenicAreaAuthority (article : Nat)
    (lower : 33 ≤ article) (upper : article ≤ 39) :
    greeningPenaltyAuthority article false = some .urbanManagementEnforcement := by
  simp [greeningPenaltyAuthority, lower, upper]

example : greeningPenaltyAuthority 33 true = some .municipalGreeningDepartment := by decide
example : greeningPenaltyAuthority 39 false = some .urbanManagementEnforcement := by decide
example : greeningPenaltyAuthority 40 true = none := by decide
```

</details>

### [杭州市城市轨道交通管理条例](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=67161)

2018年10月30日市人大常委会通过，11月30日省人大常委会批准，2019年3月1日起施行。

> 第三十七条　乘客应当购票或者持有效证件乘车，并接受城市轨道交通运营单位查验。乘客超程乘车的，应当补交超过部分的票款。乘客无票、持无效车票、冒用他人乘车证件或者持伪造证件乘车的，运营单位可以按照线网单程最高票价补收票款。
> 以冒用他人证件、使用伪造证件或者其他方式逃票三次（含）以上的，逃票信息按照规定纳入市公共信用信息系统。

[第 37 条 · 第一款中段 · 查看 Lean 形式化](杭州市城市轨道交通管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十七条第一款，限于超程乘车。已由适用票价规则确定应付总额和已付金额，
单位为分。假设超出部分按两者之差计算。其他无票、无效票等情形另行判断。 -/
def extra (due paid : Nat) : Nat := due - paid

theorem paidPlusDifference (due paid : Nat) (h : paid ≤ due) :
    paid + extra due paid = due := by
  unfold extra
  omega

example : extra 600 400 = 200 := by decide
```

</details>

> 第三十八条　设施设备发生故障影响城市轨道交通正常运营的，城市轨道交通运营单位应当及时予以排除；暂时无法恢复运营的，应当及时组织乘客换乘或者疏散，并向市交通运输主管部门报告。

[第 38 条 · 后半段 · 查看 Lean 形式化](杭州市城市轨道交通管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十八条后半段。假设设施设备故障已经影响正常运营，且暂时无法恢复。
transfer、evacuate 表示及时组织换乘或疏散，report 表示向市交通运输主管部门报告。
不判断运营能否恢复，以及是否履行前半段排除故障的要求。 -/
def responded (transfer evacuate report : Prop) : Prop :=
  (transfer ∨ evacuate) ∧ report

theorem responseFailure (transfer evacuate report : Prop) :
    ¬ responded transfer evacuate report ↔ (¬ transfer ∧ ¬ evacuate) ∨ ¬ report := by
  unfold responded
  by_cases h : report <;> simp [h]

example : ¬ responded True False False := by simp [responded]
example : ¬ responded False False True := by simp [responded]
```

</details>

### [杭州市大型群众性活动安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371)

索引公布日 2022-04-06，施行日 2022-06-01。

> 第十三条　承办者提前或者延后举办大型群众性活动的，应当分别在实际举办时间或者原定举办时间的五日前向作出许可决定的公安机关申请变更；承办者取消举办大型群众性活动的，应当在原定举办时间的三日前书面告知作出许可决定的公安机关，并交回安全许可证件；但是因情况紧急，承办者临时申请提前、延后或者取消的除外。
> 承办者提前、延后或者取消举办已向社会公布的大型群众性活动的，应当分别在实际举办时间或者原定举办时间之前，及时通过媒体向社会公告，并做好善后工作。
> 承办者变更大型群众性活动地点、内容以及扩大举办规模的，应当依照本规定重新申请安全许可。
> 承办者不得将大型群众性活动安全许可转让或者变相转让他人。

[第 13 条 · 第一款普通变更或取消的手续期限 · 查看 Lean 形式化](杭州市大型群众性活动安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款普通变更或取消的手续期限。非紧急情形下，提前以实际举办日为基准，延后以原定举办日为基准，取消以原定举办日为基准；本模型只计算五日或三日的期限条件 -/
inductive ScheduleChange where
  | earlier | later | cancel

def ordinaryTimingMet (change : ScheduleChange) (filing actual original : Nat) : Prop :=
  match change with
  | .earlier => filing + 5 ≤ actual
  | .later => filing + 5 ≤ original
  | .cancel => filing + 3 ≤ original

theorem cancel_at_three_days (filing : Nat) :
    ordinaryTimingMet .cancel filing filing (filing + 3) :=
  Nat.le_refl _

example : ordinaryTimingMet .earlier 5 10 12 := by
  unfold ordinaryTimingMet
  decide

example : ¬ ordinaryTimingMet .later 6 15 10 := by
  unfold ordinaryTimingMet
  decide
```

</details>

> 第十五条　作出准予许可决定所依据的客观情况发生重大变化的，公安机关可以依法变更或者撤回大型群众性活动安全许可，并及时通知承办者以及与大型群众性活动安全管理有关的管理部门、消防救援机构。

[第 15 条 · 变更或撤回许可后的通知对象 · 查看 Lean 形式化](杭州市大型群众性活动安全管理规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更或撤回许可后的通知对象。在条文规定的情形中，公安机关变更或撤回许可后，应及时通知承办者、有关管理部门及消防救援机构 -/
def timelyNoticesComplete (organizer departments fireRescue : Bool) : Bool :=
  organizer && departments && fireRescue

theorem all_notice_recipients_required (organizer departments fireRescue : Bool)
    (h : timelyNoticesComplete organizer departments fireRescue = true) :
    organizer = true ∧ departments = true ∧ fireRescue = true := by
  cases organizer <;> cases departments <;> cases fireRescue <;>
    simp_all [timelyNoticesComplete]

example : timelyNoticesComplete true true true = true := rfl
example : timelyNoticesComplete true true false = false := rfl
```

</details>

> 第十九条　公安机关根据公共安全的需要，可以对活动场所等组织防爆安全检查。

[第 19 条 · 公共安全需要下的检查权限 · 查看 Lean 形式化](杭州市大型群众性活动安全管理规定.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共安全需要下的检查权限。公共安全有需要时公安机关可组织条示活动场所安全检查 -/
def eventSafetyInspectionAuthority (publicSecurityAgency publicSafetyNeed eventVenue : Bool) : Bool :=
  publicSecurityAgency && publicSafetyNeed && eventVenue

theorem eventSafetyInspectionAuthorityBoundary :
    eventSafetyInspectionAuthority true true true = true ∧ eventSafetyInspectionAuthority true true false = false := by decide

example : eventSafetyInspectionAuthority true true true = true := by decide
example : eventSafetyInspectionAuthority true true false = false := by decide
```

</details>

### [杭州市大运河世界文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae)

索引公布日 2026-10-13，施行日 2026-10-13。

> 第十五条　在大运河遗产区内，除下列工程外，不得进行其他建设：
> （一）大运河遗产保护和展示、历史文化街区整治、景观维护、环境整治工程；
> （二）防洪排涝、清淤疏浚、水工设施维护、水文水质监测设施、气象监测设施工程；
> （三）航道和港口设施、跨河桥梁和隧道、水上交通安全设施工程；
> （四）居民住宅修缮；
> （五）市大运河遗产保护规划确定的不影响遗产安全的鼓励发展类产业项目。
> 在大运河遗产区内进行工程建设的，建设单位应当在建设项目立项前报请大运河遗产综合保护部门进行遗产影响评价。有关部门依法作出准予许可决定的，应当同时告知大运河遗产综合保护部门。
> 水工、航道等建设工程项目的选址，应当避开大运河遗产水工、附属遗存以及沿线文物古迹、遗址；因特殊情况不能避开的，应当采用对大运河遗产影响最小的建设方案，并按照规定对大运河遗产采取保护措施，实施原址保护。

[第 15 条 · 第二款第一句，遗产影响评价的申报时序 · 查看 Lean 形式化](杭州市大运河世界文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第一句，遗产影响评价的申报时序。在大运河遗产区内进行工程建设的，建设单位应当在立项前报请大运河遗产综合保护部门进行遗产影响评价。 -/
def heritageAssessmentTimingMet (inHeritageArea requestedFromProtectionDepartment : Bool)
    (requestTime projectApprovalTime : Nat) : Prop :=
  inHeritageArea = true → requestedFromProtectionDepartment = true ∧
    requestTime < projectApprovalTime

theorem heritageAssessmentRequiresPriorRequest (requestTime projectApprovalTime : Nat) :
    heritageAssessmentTimingMet true true requestTime projectApprovalTime ↔
      requestTime < projectApprovalTime := by
  simp [heritageAssessmentTimingMet]

example : heritageAssessmentTimingMet true true 9 10 := by
  simp [heritageAssessmentTimingMet]

example : ¬ heritageAssessmentTimingMet true true 10 10 := by
  simp [heritageAssessmentTimingMet]

example : ¬ heritageAssessmentTimingMet true false 9 10 := by
  simp [heritageAssessmentTimingMet]
```

</details>

> 第二十三条　大运河遗产所在地的区人民政府根据大运河遗产保护规划规定和大运河水质保护需要，可以在大运河遗产沿线区域划定畜禽、水产网箱养殖的禁养或者限养区域，并向社会公布。法律、法规另有规定的除外。

[第 23 条 · 禁养、限养区域划定及公布 · 查看 Lean 形式化](杭州市大运河世界文化遗产保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁养、限养区域划定及公布。除法律、法规另有规定外，遗产所在地的区人民政府可以依遗产保护规划和水质保护需要，在沿线划定畜禽、水产网箱养殖禁养或限养区域，并向社会公布。 -/
structure CanalFarmingZoneFacts where
  byHostDistrictGovernment : Bool
  alongHeritageCanal : Bool
  basedOnProtectionPlan : Bool
  basedOnWaterProtectionNeed : Bool
  otherLawOrRegulationProvidesOtherwise : Bool

def canalFarmingZoneAuthority (facts : CanalFarmingZoneFacts) : Prop :=
  facts.byHostDistrictGovernment = true ∧ facts.alongHeritageCanal = true ∧
    facts.basedOnProtectionPlan = true ∧ facts.basedOnWaterProtectionNeed = true ∧
    facts.otherLawOrRegulationProvidesOtherwise = false

def canalFarmingZonePublicationMet (facts : CanalFarmingZoneFacts)
    (designated published : Bool) : Prop :=
  canalFarmingZoneAuthority facts → designated = true → published = true

theorem designatedCanalFarmingZoneRequiresPublication (facts : CanalFarmingZoneFacts)
    (authorized : canalFarmingZoneAuthority facts) (published : Bool) :
    canalFarmingZonePublicationMet facts true published ↔ published = true := by
  simp [canalFarmingZonePublicationMet, authorized]

example : canalFarmingZonePublicationMet ⟨true, true, true, true, false⟩ true true := by
  simp [canalFarmingZonePublicationMet]

example : ¬ canalFarmingZonePublicationMet ⟨true, true, true, true, false⟩ true false := by
  simp [canalFarmingZonePublicationMet, canalFarmingZoneAuthority]

example : ¬ canalFarmingZoneAuthority ⟨true, true, true, true, true⟩ := by
  simp [canalFarmingZoneAuthority]
```

</details>

### [杭州市学前教育促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d)

索引公布日 2011-12-27。

> 第十条　在学前教育机构布点不足的区域，各级人民政府可以在符合基本办园条件的前提下，将空置楼宇、厂房和校舍等置换、改造为学前教育设施。
> 中小学布局调整后闲置的校舍及其附属设施应当优先用于举办学前教育机构。

[第 10 条 · 第一款的闲置房产置换、改造条件 · 查看 Lean 形式化](杭州市学前教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的闲置房产置换、改造条件。学前教育机构布点不足且符合基本办园条件时，可按本款利用空置楼宇、厂房、校舍等 -/
def facilityConversionEligible
    (shortage meetsBasicStandards vacantPremises : Bool) : Bool :=
  shortage && meetsBasicStandards && vacantPremises

theorem facilityConversionBlockedWithoutStandards (shortage vacantPremises : Bool) :
    facilityConversionEligible shortage false vacantPremises = false := by
  cases shortage <;> rfl

example : facilityConversionEligible true true true = true := by decide
example : facilityConversionEligible false true true = false := by decide
example : facilityConversionEligible true true false = false := by decide
```

</details>

> 第二十八条　市和区、县（市）人民政府应当逐步提高学前教育事业费在教育事业费中所占比例。各区学前教育事业费应当达到同级教育事业费的8%以上，各县（市）应当达到5%以上。
> 市本级和各区、县（市）在地方教育附加中按不低于20%比例安排学前教育专项资金。
> 市和区、县（市）人民政府每年从土地出让收益中计提一定比例的学前教育专项资金。

[第 28 条 · 前两款的明确比例下限 · 查看 Lean 形式化](杭州市学前教育促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款的明确比例下限。区、县（市）事业费下限分别为同级教育事业费的8%和5%，市本级及区、县（市）的地方教育附加专项资金下限均为20% -/
inductive LocalFundingLevel where
  | city | district | county

def meetsFundingMinimums (level : LocalFundingLevel)
    (preschoolExpense totalEducationExpense earmarkedFunds educationSurcharge : Nat) : Prop :=
  (match level with
  | .city => True
  | .district => 8 * totalEducationExpense ≤ 100 * preschoolExpense
  | .county => 5 * totalEducationExpense ≤ 100 * preschoolExpense) ∧
    20 * educationSurcharge ≤ 100 * earmarkedFunds

theorem districtFundingRequiresBothMinimums
    {preschoolExpense totalEducationExpense earmarkedFunds educationSurcharge : Nat}
    (meets : meetsFundingMinimums .district preschoolExpense totalEducationExpense
      earmarkedFunds educationSurcharge) :
    8 * totalEducationExpense ≤ 100 * preschoolExpense ∧
      20 * educationSurcharge ≤ 100 * earmarkedFunds := meets

example : meetsFundingMinimums .district 8 100 20 100 := by
  unfold meetsFundingMinimums
  decide

example : ¬ meetsFundingMinimums .district 7 100 20 100 := by
  unfold meetsFundingMinimums
  decide

example : ¬ meetsFundingMinimums .county 5 100 19 100 := by
  unfold meetsFundingMinimums
  decide
```

</details>

### [杭州市安全生产监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e)

索引公布日 2010-10-11。

> 第十七条　鼓励矿山、建筑施工、危险化学品、烟花爆竹、民用爆破器材、交通运输等危险性较大的生产经营单位投保安全生产责任保险，投保安全生产责任保险的责任范围、保险限额不得少于风险抵押金的使用范围和缴纳金额。

[第 17 条 · 安全生产责任保险最低范围和限额 · 查看 Lean 形式化](杭州市安全生产监督管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全生产责任保险最低范围和限额。鼓励高风险单位投保，投保后的责任范围和限额均不得低于风险抵押金的使用范围和金额 -/
def hazardousBusinessInsuranceFloor (higherRiskBusiness carriesSafetyInsurance scopeAtLeastDepositUse limitAtLeastDepositAmount : Bool) : Bool :=
  higherRiskBusiness && carriesSafetyInsurance && scopeAtLeastDepositUse && limitAtLeastDepositAmount

theorem hazardousBusinessInsuranceFloorBoundary :
    hazardousBusinessInsuranceFloor true true true true = true ∧ hazardousBusinessInsuranceFloor true true true false = false := by decide

example : hazardousBusinessInsuranceFloor true true true true = true := by decide
example : hazardousBusinessInsuranceFloor true true true false = false := by decide
```

</details>

> 第二十四条　生产经营单位将生产经营项目、场所、设备发包或者出租给其他单位、个人从事生产经营活动的，应当与承包方或者承租方签订安全生产管理协议，明确各自的安全生产责任，并履行下列安全生产管理职责：
> （一）查验承包方或者承租方的生产经营范围和有关资质，书面告知发包项目、出租场所或者设备的基本情况及安全生产要求；
> （二）统一协调管理同一生产经营项目、场所的多个承包方、承租方的安全生产工作；
> （三）发现承包方、承租方有安全生产违法行为的，应当及时劝阻，并向负有安全生产监督管理职责的部门报告。
> 未签订安全生产管理协议的，由发包方、出租方承担安全生产责任。

[第 24 条 · 生产经营发包、出租时未签订管理协议的责任 · 查看 Lean 形式化](杭州市安全生产监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营发包、出租时未签订管理协议的责任。适用于将项目、场所或设备交由他人从事生产经营且未签协议的情形 -/
def responsibilityWithoutAgreementApplies
    (contractedOut leased forBusiness agreementSigned : Bool) : Bool :=
  (contractedOut || leased) && forBusiness && !agreementSigned

theorem responsibilityWithoutAgreement (forBusiness agreementSigned : Bool) :
    responsibilityWithoutAgreementApplies true true forBusiness agreementSigned =
      (forBusiness && !agreementSigned) := by
  rfl

example : responsibilityWithoutAgreementApplies false true true false = true := by decide
example : responsibilityWithoutAgreementApplies true false true true = false := by decide
example : responsibilityWithoutAgreementApplies true false false false = false := by decide
```

</details>

> 第二十六条　建设工程实行施工总承包的，由总承包单位对施工现场的安全生产负总责。
> 总承包单位依法将建设工程的专业工程或者劳务作业分包给其他单位的，分包合同中应当明确总承包单位和分包单位在安全生产方面的权利和义务，但不得约定劳务分包单位承担主要安全生产责任。

[第 26 条 · 分包合同的安全生产条款 · 查看 Lean 形式化](杭州市安全生产监督管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分包合同的安全生产条款。专业工程或劳务分包合同均须明确双方的权利义务，劳务分包合同还不得约定由劳务分包单位承担主要安全生产责任 -/
def subcontractSafetyTermsMeetRequirements
    (laborSubcontract rightsAndDutiesSpecified assignsPrimaryResponsibility : Bool) : Bool :=
  rightsAndDutiesSpecified && !(laborSubcontract && assignsPrimaryResponsibility)

theorem laborSubcontractCannotAssignPrimaryResponsibility :
    subcontractSafetyTermsMeetRequirements true true true = false := by
  decide

example : subcontractSafetyTermsMeetRequirements true true false = true := by decide
example : subcontractSafetyTermsMeetRequirements false false false = false := by decide
```

</details>

### [杭州市实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829)

索引公布日 1999-01-04。

> 第七条　居民委员会根据居民居住状况，按照便于居民自治管理的原则，一般在一百户至七百户的范围内设立；特殊情况，范围可以适当扩大。
> 居民委员会的设立、撤销、规模调整，由当地人民政府的派出机关提出，报不设区的市、市辖区人民政府审批，并报市民政机关备案。

[第 7 条 · 常规设立户数 · 查看 Lean 形式化](杭州市实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常规设立户数。通常一百至七百户，包含两端，特殊情况可适当扩大 -/
def normalHouseholdRange (households : Nat) : Bool :=
  decide (100 ≤ households ∧ households ≤ 700)

theorem aboveNormalHouseholdRange (households : Nat) (h : 700 < households) :
    normalHouseholdRange households = false := by
  unfold normalHouseholdRange
  exact decide_eq_false (fun accepted => (Nat.not_le_of_lt h) accepted.2)

example : normalHouseholdRange 100 = true ∧ normalHouseholdRange 700 = true := by decide
example : normalHouseholdRange 99 = false ∧ normalHouseholdRange 701 = false := by decide
```

</details>

> 第十九条　居民会议必须有全体十八周岁以上居民、户代表或者居民小组选举的代表过半数出席，才能举行。会议的决定，经出席人的过半数通过有效。

[第 19 条 · 居民会议出席及表决门槛 · 查看 Lean 形式化](杭州市实施《中华人民共和国城市居民委员会组织法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民会议出席及表决门槛。按适用人员类别计总人数，过半数出席方可举行，出席者过半数赞成方可通过 -/
def meetingThresholds (eligible attending votingInFavor : Nat) : Bool :=
  decide (eligible < 2 * attending ∧ attending < 2 * votingInFavor)

theorem exactlyHalfAttendanceFails (eligible attending votingInFavor : Nat)
    (h : eligible = 2 * attending) :
    meetingThresholds eligible attending votingInFavor = false := by
  unfold meetingThresholds
  exact decide_eq_false (fun accepted => (Nat.ne_of_lt accepted.1) h)

example : meetingThresholds 10 6 4 = true := by decide
example : meetingThresholds 10 6 3 = false ∧ meetingThresholds 10 5 5 = false := by decide
```

</details>

### [杭州市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b)

索引公布日 2018-04-16，施行日 2018-05-01。

> 第十二条　尚未取得巡游出租车经营许可证的车辆经营权持有人，在与持有巡游出租车经营许可证的出租汽车服务管理公司签订管理协议后，可以从事巡游出租车经营，并按照约定接受其教育、服务和管理。
> 鼓励前款规定的巡游出租车车辆经营权持有人在具备巡游出租车经营许可条件时及时申请经营许可。

[第 12 条 · 第一款巡游出租车经营 · 查看 Lean 形式化](杭州市客运出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款巡游出租车经营。无经营许可证的车辆经营权持有人，与持证出租汽车服务管理公司签订管理协议后，可依该款经营 -/
def mayOperateUnderAgreement
    (holdsVehicleRight holdsOwnPermit companyHoldsPermit signedAgreement : Bool) : Bool :=
  holdsVehicleRight && !holdsOwnPermit && companyHoldsPermit && signedAgreement

theorem licensedCompanyRequired (right permit signed : Bool) :
    mayOperateUnderAgreement right permit false signed = false := by
  cases right <;> cases permit <;> rfl

example : mayOperateUnderAgreement true false true true = true := rfl
example : mayOperateUnderAgreement true false true false = false := rfl
```

</details>

> 第十八条　在本市行政区域内从事客运出租汽车服务的驾驶员，应当依照本条例取得客运出租汽车驾驶员从业资格证。

[第 18 条 · 驾驶员从业资格证 · 查看 Lean 形式化](杭州市客运出租汽车管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驾驶员从业资格证。在杭州市行政区域内从事客运出租汽车服务的驾驶员须取得从业资格证 -/
def meetsDriverCertificateRequirement (inCity providesTaxiService certified : Bool) : Bool :=
  !(inCity && providesTaxiService) || certified

theorem localTaxiServiceRequiresCertificate (certified : Bool) :
    meetsDriverCertificateRequirement true true certified = certified := rfl

example : meetsDriverCertificateRequirement true true true = true := rfl
example : meetsDriverCertificateRequirement true true false = false := rfl
```

</details>

### [杭州市富阳新登古城墙保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5)

索引公布日 2025-09-30，施行日 2026-01-01。

> 第十三条　保护管理机构具体负责护城河环境整治工作，开展截污和生态补水工程，提升护城河水质，改善护城河景观。

[第 13 条 · 护城河环境整治的列明工程 · 查看 Lean 形式化](杭州市富阳新登古城墙保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 护城河环境整治的列明工程。将截污和生态补水作为保护管理机构开展的两项工程 -/
def moatWorks (sewageInterception ecologicalReplenishment : Bool) : Bool :=
  sewageInterception && ecologicalReplenishment

theorem moatWorks_require_both (s e : Bool) :
    moatWorks s e = true ↔ s = true ∧ e = true := by
  cases s <;> cases e <;> decide

example : moatWorks true true = true := by decide
example : moatWorks false true = false := by decide
```

</details>

> 第二十条　保护管理机构具体负责古城墙周边环境整治，提升文化展示、旅游观光、休闲体验等功能，保持周边环境与古城墙和谐统一。

[第 20 条 · 古城墙周边整治的列明目标 · 查看 Lean 形式化](杭州市富阳新登古城墙保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城墙周边整治的列明目标。同时记录文化展示、旅游观光、休闲体验三项功能提升及环境与古城墙的协调 -/
def surroundingsGoals (culture tourism recreation harmony : Bool) : Bool :=
  culture && tourism && recreation && harmony

theorem surroundingsGoals_require_all (c t r h : Bool) :
    surroundingsGoals c t r h = true ↔
      c = true ∧ t = true ∧ r = true ∧ h = true := by
  cases c <;> cases t <;> cases r <;> cases h <;> decide

example : surroundingsGoals true true true true = true := by decide
example : surroundingsGoals true true true false = false := by decide
```

</details>

### [杭州市居住区配套设施建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d)

索引公布日 2006-12-30。

> 第二十一条　在行政划拨土地上建设的配套农贸市场，所有权属于政府或者政府指定的部门，开发建设单位建成后按工程建安价结算后进行移交；在出让土地上建设的配套农贸市场，所有权属于开发建设单位，不得分割转让。农贸市场权属另有约定的，从其约定。

[第 21 条 · 配套农贸市场的权属与处置 · 查看 Lean 形式化](杭州市居住区配套设施建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套农贸市场的权属与处置。约定优先，无约定时根据土地取得方式确定权属及对应处置 -/
inductive MarketDisposition where
  | asAgreed | publicOwnerAndCostTransfer | developerOwnerAndNoSplit
  deriving DecidableEq

def marketDisposition (separatelyAgreed allocated : Bool) : MarketDisposition :=
  if separatelyAgreed then .asAgreed
  else if allocated then .publicOwnerAndCostTransfer
  else .developerOwnerAndNoSplit

theorem market_disposition (allocated : Bool) :
    marketDisposition true allocated = .asAgreed ∧
    marketDisposition false true = .publicOwnerAndCostTransfer := by
  simp [marketDisposition]

example : marketDisposition false false = .developerOwnerAndNoSplit := by decide
example : marketDisposition true true ≠ .publicOwnerAndCostTransfer := by decide
```

</details>

> 第二十二条　社区管理和服务用房的所有权属于街道办事处（乡镇人民政府），开发建设单位建成后应当无偿移交给街道办事处（乡镇人民政府），不得出租、转让或者抵押，由民政部门监督使用。
> 物业管理用房的所有权属于居住区全体业主。

[第 22 条 · 社区管理和服务用房的交接和处分 · 查看 Lean 形式化](杭州市居住区配套设施建设管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区管理和服务用房的交接和处分。建成后无偿移交街道办事处或乡镇政府，并禁止出租、转让、抵押 -/
def communityRoomCompliance
    (transferredToStreetOrTown freeOfCharge leased assigned mortgaged : Bool) : Bool :=
  transferredToStreetOrTown && freeOfCharge && !leased && !assigned && !mortgaged

theorem community_room_no_mortgage (recipient free lease assign : Bool) :
    communityRoomCompliance recipient free lease assign true = false := by
  simp [communityRoomCompliance]

example : communityRoomCompliance true true false false false = true := by decide
example : communityRoomCompliance true false false false false = false := by decide
```

</details>

### [杭州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf)

索引公布日 2020-04-08，施行日 2020-10-01。

> 第十二条　居家养老服务用房应当设置在建筑低层部分，不得设置在地下室、半地下室。二层以上的居家养老服务用房应当设置电梯或者无障碍坡道。

[第 12 条 · 服务用房的楼层与通行设施 · 查看 Lean 形式化](杭州市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务用房的楼层与通行设施。用房须位于低层且排除地下室和半地下室，二层及以上须设电梯或者无障碍坡道 -/
def roomCompliant (floor : Nat) (low basement semiBasement lift ramp : Bool) : Prop :=
  low = true ∧ basement = false ∧ semiBasement = false ∧
    (2 ≤ floor → lift = true ∨ ramp = true)

theorem rampRequiredWithoutElevator {floor : Nat} {low basement semiBasement ramp : Bool}
    (upper : 2 ≤ floor) (h : roomCompliant floor low basement semiBasement false ramp) :
    ramp = true := by
  rcases h.2.2.2 upper with lift | ramp
  · cases lift
  · exact ramp

example : roomCompliant 2 true false false false true :=
  ⟨rfl, rfl, rfl, fun _ => Or.inr rfl⟩
example : ¬ roomCompliant 2 true false false false false := by
  intro h
  have bad := rampRequiredWithoutElevator (by decide) h
  cases bad
```

</details>

> 第十五条　已经建成的住宅小区内的坡道、楼梯扶手、电梯、公厕等与老年人日常生活密切相关的公共设施，不符合国家无障碍设施强制性规范的，市和区、县（市）人民政府应当制定改造计划或者将其纳入老旧小区改造计划并组织实施。
> 鼓励老年人家庭进行日常生活设施适老化、无障碍改造。
> 鼓励捐赠和租赁方便老年人出行、上下楼梯、医疗护理及康复等的辅助器具，支持和推进老年人适用产品、技术的研发和应用。
> 3.  服务供给

[第 15 条 · 第一款所涉已建成住宅小区公共设施改造 · 查看 Lean 形式化](杭州市居家养老服务条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所涉已建成住宅小区公共设施改造。已建小区内与老年人日常生活密切相关的公共设施未达到强制规范时，应安排改造计划并组织实施 -/
def retrofitDutyMet
    (built relevant meetsStandard newPlan included implemented : Bool) : Prop :=
  built = true ∧ relevant = true ∧ meetsStandard = false →
    (newPlan = true ∨ included = true) ∧ implemented = true

theorem existingPlanAndImplementationSuffice {built relevant meetsStandard newPlan : Bool} :
    retrofitDutyMet built relevant meetsStandard newPlan true true :=
  fun _ => ⟨Or.inr rfl, rfl⟩

example : retrofitDutyMet true true false false true true :=
  existingPlanAndImplementationSuffice
example : ¬ retrofitDutyMet true true false false true false := by
  intro h
  have bad := (h ⟨rfl, rfl, rfl⟩).2
  cases bad
```

</details>

> 第三十五条　本市定期举办养老护理员技能竞赛，对成绩优秀者予以奖励。
> 支持优秀养老护理员参加"杭州工匠""五一劳动奖章"等评选。

[第 35 条 · 养老护理技能竞赛奖励条件 · 查看 Lean 形式化](杭州市居家养老服务条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老护理技能竞赛奖励条件。市定期举办竞赛，优秀成绩者获奖，优秀护理员获评选支持 -/
def elderCarerCompetitionRewards (elderCarer municipalSkillsCompetition excellentResult excellentCarer recommendedAwardSelection : Bool) : Bool :=
  elderCarer && ((municipalSkillsCompetition && excellentResult) || (excellentCarer && recommendedAwardSelection))

theorem elderCarerCompetitionRewardsBoundary :
    elderCarerCompetitionRewards true true true true true = true ∧ elderCarerCompetitionRewards false true true true true = false := by decide

example : elderCarerCompetitionRewards true true true true true = true := by decide
example : elderCarerCompetitionRewards false true true true true = false := by decide
```

</details>

### [杭州市工会劳动法律监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d)

索引公布日 2006-12-28。

> 第十七条　《工会劳动法律监督意见书》由各级工会主席或者副主席签发。
> 《工会劳动法律监督建议书》由县级以上工会主席或者副主席签发。
> 《工会劳动法律监督意见书》和《工会劳动法律监督建议书》由市总工会统一印制。

[第 17 条 · 两类文书的签发资格 · 查看 Lean 形式化](杭州市工会劳动法律监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类文书的签发资格。主席或副主席可签发意见书，签发建议书还须达到县级 -/
def canSignOpinion (chair viceChair : Bool) : Bool :=
  chair || viceChair

def canSignRecommendation (chair viceChair countyOrAbove : Bool) : Bool :=
  canSignOpinion chair viceChair && countyOrAbove

theorem belowCountySignsOpinionOnly (chair viceChair : Bool)
    (eligible : canSignOpinion chair viceChair = true) :
    canSignOpinion chair viceChair = true ∧
      canSignRecommendation chair viceChair false = false := by
  exact ⟨eligible, by simp [canSignRecommendation]⟩

example : canSignRecommendation false true true = true := by decide
example : canSignRecommendation true false false = false := by decide
```

</details>

> 第十八条　工会对有违反劳动法律、法规、规章，严重侵犯劳动者合法权益的行为拒不改正的单位和个人，可以向新闻媒体通报。

[第 18 条 · 向新闻媒体通报的条件 · 查看 Lean 形式化](杭州市工会劳动法律监督条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向新闻媒体通报的条件。违反劳动法律规范、严重侵权且拒不改正时，工会可以通报 -/
def mediaNoticeAllowed (violated seriouslyInfringed refusedCorrection : Bool) : Bool :=
  violated && seriouslyInfringed && refusedCorrection

theorem noNoticeWithoutRefusal (violated seriouslyInfringed : Bool) :
    mediaNoticeAllowed violated seriouslyInfringed false = false := by
  simp [mediaNoticeAllowed]

example : mediaNoticeAllowed true true true = true := by decide
example : mediaNoticeAllowed true false true = false := by decide
```

</details>

### [杭州市市政公用事业特许经营条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51)

索引公布日 2007-04-02。

> 第九条　社会公众享有对特许经营的知情权和监督权，对侵害公众合法权益的行为有权进行投诉、举报。

[第 9 条 · 知情监督和投诉举报权 · 查看 Lean 形式化](杭州市市政公用事业特许经营条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知情监督和投诉举报权。公众享有特许经营知情监督权，对侵害公众合法权益的行为有权投诉举报 -/
def publicFranchiseComplaintRight (memberOfPublic concessionActivity infringementOfPublicLegitimateInterest : Bool) : Bool :=
  memberOfPublic && concessionActivity && infringementOfPublicLegitimateInterest

theorem publicFranchiseComplaintRightBoundary :
    publicFranchiseComplaintRight true true true = true ∧ publicFranchiseComplaintRight true true false = false := by decide

example : publicFranchiseComplaintRight true true true = true := by decide
example : publicFranchiseComplaintRight true true false = false := by decide
```

</details>

> 第十二条　市政府可以根据市政公用项目的不同特点收取特许经营权使用费，法律法规另有规定的除外。
> 特许经营权使用费应当专项用于市政公用事业，不得挪作他用，并依法接受审计监督。

[第 12 条 · 特许经营权使用费的收取 · 查看 Lean 形式化](杭州市市政公用事业特许经营条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特许经营权使用费的收取。按项目特点判断收取，法律法规另有规定时不适用本条一般授权 -/
def generalFeeAuthorization (projectSupportsFee separatelyRegulated : Bool) : Bool :=
  projectSupportsFee && !separatelyRegulated

theorem feeExceptionControls (projectSupportsFee : Bool) :
    generalFeeAuthorization projectSupportsFee true = false := by
  cases projectSupportsFee <;> decide

example : generalFeeAuthorization true false = true := by decide
example : generalFeeAuthorization true true = false := by decide
```

</details>

> 第十八条　特许经营期限届满，应当按本条例规定重新选择项目的特许经营者。
> 特许经营者的重新确定应当于特许经营期限届满六个月前完成。

[第 18 条 · 期限届满前重新确定特许经营者 · 查看 Lean 形式化](杭州市市政公用事业特许经营条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 期限届满前重新确定特许经营者。重新确定须按条例规定选择，并至迟在期限届满前六个月完成 -/
def reselectionCompliant (followsOrdinance : Bool) (monthsBeforeExpiry : Nat) : Bool :=
  followsOrdinance && decide (6 ≤ monthsBeforeExpiry)

theorem sixMonthBoundaryRequiresProcedure (followsOrdinance : Bool) :
    reselectionCompliant followsOrdinance 6 = followsOrdinance := by
  cases followsOrdinance <;> decide

example : reselectionCompliant true 6 = true := by decide
example : reselectionCompliant true 5 = false := by decide
example : reselectionCompliant false 8 = false := by decide
```

</details>

### [杭州市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a)

索引公布日 2026-10-13，施行日 2026-11-01。

> 第二十二条　城市供水、排水、供气、供热、供电、通信等地下管线突然发生故障，急需挖掘道路抢修的，可先行施工，但应当同时向市政设施主管部门和有关单位报告情况，并在故障发生后的二十四小时内办理许可手续。逾期不办理手续的，按照违法挖掘道路处理。

[第 22 条 · 地下管线突发故障抢修 · 查看 Lean 形式化](杭州市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下管线突发故障抢修。在抢修例外已适用的前提下，分别检查同时向双方报告和二十四小时内办理许可手续 -/
structure EmergencyExcavation where
  reportedToFacilitiesAuthorityAtWorkStart : Bool
  reportedToRelevantUnitsAtWorkStart : Bool
  permitCompletedAfterHours : Option Nat

def timelyEmergencyPermit (x : EmergencyExcavation) : Bool :=
  match x.permitCompletedAfterHours with
  | some hours => decide (hours ≤ 24)
  | none => false

def emergencyProcedureSatisfied (x : EmergencyExcavation) : Bool :=
  x.reportedToFacilitiesAuthorityAtWorkStart &&
  x.reportedToRelevantUnitsAtWorkStart && timelyEmergencyPermit x

def treatedAsUnlawfulExcavation (x : EmergencyExcavation) : Bool :=
  !timelyEmergencyPermit x

theorem lateEmergencyPermitTreatedAsUnlawful (x : EmergencyExcavation)
    (hours : Nat) (hCompletion : x.permitCompletedAfterHours = some hours)
    (hLate : 24 < hours) : treatedAsUnlawfulExcavation x = true := by
  simp [treatedAsUnlawfulExcavation, timelyEmergencyPermit, hCompletion,
    Nat.not_le_of_lt hLate]

example : emergencyProcedureSatisfied ⟨true, true, some 24⟩ = true := by decide
example : emergencyProcedureSatisfied ⟨true, false, some 24⟩ = false := by decide
example : treatedAsUnlawfulExcavation ⟨true, true, some 25⟩ = true := by decide
```

</details>

> 第二十六条　城市桥涵应当保持牢固、整洁、完好，确保安全。
> 产权单位负责养护、维修附设于桥涵的各种设施，保证桥涵的结构稳定和安全使用。

[第 26 条 · 桥涵附设设施的产权单位义务 · 查看 Lean 形式化](杭州市市政设施管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 桥涵附设设施的产权单位义务。在设施附设于城市桥涵的前提下，同时检查养护、维修以及结构稳定和安全使用 -/
structure AttachedFacilityCare where
  maintained : Bool
  repaired : Bool
  structurallyStable : Bool
  safeToUse : Bool

def ownerDutySatisfied (x : AttachedFacilityCare) : Bool :=
  x.maintained && x.repaired && x.structurallyStable && x.safeToUse

theorem unsafeUseFailsOwnerDuty (x : AttachedFacilityCare)
    (h : x.safeToUse = false) : ownerDutySatisfied x = false := by
  simp [ownerDutySatisfied, h]

example : ownerDutySatisfied ⟨true, true, true, true⟩ = true := by decide
example : ownerDutySatisfied ⟨true, true, true, false⟩ = false := by decide
```

</details>

### [杭州市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388)

索引公布日 2025-04-07，施行日 2025-05-01。

> 第三条　建筑垃圾管理遵循减量化、资源化、无害化和“谁产生、谁负责、谁付费”的原则，实行统筹协调、属地负责、分类处理、全程监管的管理体系。

[第 3 条 · 建筑垃圾管理原则与体系 · 查看 Lean 形式化](杭州市建筑垃圾管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾管理原则与体系。列明减量化、资源化、无害化及产生者负责和付费原则，以及统筹协调、属地负责、分类处理、全程监管的管理体系 -/
def alignsWithWasteManagementPrinciples
    (reduction recovery harmlessTreatment generatorResponsible generatorPays : Bool) : Bool :=
  reduction && recovery && harmlessTreatment && generatorResponsible && generatorPays

def hasWasteManagementSystem
    (coordination localResponsibility classifiedProcessing oversightThroughout : Bool) : Bool :=
  coordination && localResponsibility && classifiedProcessing && oversightThroughout

theorem generatorResponsibilityRequired (reduction recovery harmlessTreatment : Bool) :
    alignsWithWasteManagementPrinciples reduction recovery harmlessTreatment false true = false := by
  simp [alignsWithWasteManagementPrinciples]

example : alignsWithWasteManagementPrinciples true true true true true = true := by decide
example : alignsWithWasteManagementPrinciples true true true true false = false := by decide
example : hasWasteManagementSystem true true true true = true := by decide
example : hasWasteManagementSystem true true false true = false := by decide
```

</details>

> 第十三条　建设单位应当按照下列规定规范工程建设管理：
> （一）将建筑垃圾减量目标、分类利用处置和管理措施纳入工程设计、施工、监理招标文件或者合同文本，并督促设计单位、施工单位、监理单位具体落实；
> （二）将建筑垃圾减量化措施所需费用、建筑垃圾运输和利用处置费用纳入工程投资概预算，并在工程量清单中分别单独列项；
> （三）法律、法规的其他规定。

[第 13 条 · 第十三条第一项 · 查看 Lean 形式化](杭州市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条第一项。招标文件或合同文本应纳入三类建筑垃圾措施，且建设单位应督促三个参与单位落实 -/
def constructionDocumentation (inTender inContract designFollowUp constructionFollowUp supervisionFollowUp : Bool) : Bool :=
  (inTender || inContract) && designFollowUp && constructionFollowUp && supervisionFollowUp

theorem contractAndAllFollowUp (inTender : Bool) :
    constructionDocumentation inTender true true true true = true := by
  cases inTender <;> rfl

example : constructionDocumentation true false true true true = true := by decide
example : constructionDocumentation false true true true false = false := by decide
example : constructionDocumentation false false true true true = false := by decide
```

</details>

> 第三十二条　建筑垃圾处置前应当按照下列规定先行利用：
> （一）工程渣土，分类用于土方平衡、林业用土、环境治理、路基填垫、山体修复、堆坡造景、绿地覆土等；
> （二）工程泥浆，按照技术规范固化处理后参照工程渣土进行利用或者综合利用；
> （三）工程垃圾、拆除垃圾和装修垃圾，按照技术规范进行综合利用。

[第 32 条 · 第三十二条第二项 · 查看 Lean 形式化](杭州市建筑垃圾管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条第二项。工程泥浆可依技术规范固化后参照工程渣土利用，或综合利用 -/
def slurryUtilization (standardSolidification soilUse comprehensiveUse : Bool) : Bool :=
  (standardSolidification && soilUse) || comprehensiveUse

theorem slurryWithoutEitherRoute (standardSolidification : Bool) :
    slurryUtilization standardSolidification false false = false := by
  cases standardSolidification <;> rfl

example : slurryUtilization true true false = true := by decide
example : slurryUtilization false false true = true := by decide
example : slurryUtilization false true false = false := by decide
```

</details>

### [杭州市建设工程施工安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62)

索引公布日 2010-10-11。

> 第二条　杭州市行政区域范围内从事建设工程新建、扩建、改建活动及实施对建设工程施工安全监督管理，应当遵守本条例。
> 本条例所称建设工程，是指房屋建筑工程、市政基础设施工程、线路管道和设备安装工程及装修工程，但抢险救灾工程和农民自建低层住宅工程除外。

[第 2 条 · 条例的适用范围 · 查看 Lean 形式化](杭州市建设工程施工安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例的适用范围。在杭州市从事列举工程的新建、扩建、改建或监督管理，排除抢险救灾工程和农民自建低层住宅工程 -/
def constructionInScope (inHangzhou listedProject coveredActivity emergencyWorks
    ruralSelfBuiltLowRise : Bool) : Bool :=
  inHangzhou && listedProject && coveredActivity && !emergencyWorks && !ruralSelfBuiltLowRise

theorem excludedWorksOutsideScope (h p a e r : Bool) (excluded : e = true ∨ r = true) :
    constructionInScope h p a e r = false := by
  rcases excluded with he | hr
  · simp [constructionInScope, he]
  · simp [constructionInScope, hr]

example : constructionInScope true true true false false = true := by decide
example : constructionInScope true true true false true = false := by decide
```

</details>

> 第九条　合同约定施工期限在一年以内的建设工程，建设单位应当在办理施工许可证前将不低于费用总额百分之五十的安全防护、文明施工措施所需费用先行拨付给施工单位。合同约定施工期限在一年以上（含）的，先行拨付的费用应当不低于费用总额的百分之三十。

[第 9 条 · 建设单位先行拨付的金额 · 查看 Lean 形式化](杭州市建设工程施工安全管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位先行拨付的金额。按合同期限是否达到一年区分费额下限，并用交叉相乘比较金额 -/
def advanceAmountSufficient (atLeastOneYear : Bool) (total advanced : Nat) : Prop :=
  (if atLeastOneYear then 30 else 50) * total ≤ 100 * advanced

theorem longContractUsesThirtyPercent (total advanced : Nat) :
    advanceAmountSufficient true total advanced ↔
      30 * total ≤ 100 * advanced := by
  rfl

example : advanceAmountSufficient true 100 30 := by
  unfold advanceAmountSufficient
  decide
example : ¬ advanceAmountSufficient false 100 49 := by
  unfold advanceAmountSufficient
  decide
```

</details>

### [杭州市建设工程消防管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632)

索引公布日 2024-12-25，施行日 2024-12-25。

> 第二条　本市行政区域内新建、扩建、改建（含室内外装修、建筑保温、用途变更）建设工程，在消防设计、施工和审核、验收、备案等过程中的消防管理，适用本规定。
> 住宅室内装修、村民自建住宅、救灾和其他非人员密集场所的临时性建筑的建设活动，不适用本规定。

[第 2 条 · 适用范围 · 查看 Lean 形式化](杭州市建设工程消防管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市新建、扩建、改建工程的消防管理适用本规定，列明的建设活动除外 -/
def article2Applies (inCity coveredProject indoorHomeDecoration selfBuiltVillageHome
    disasterReliefTemporary otherNonCrowdedTemporary : Bool) : Bool :=
  inCity && coveredProject && !(indoorHomeDecoration || selfBuiltVillageHome ||
    disasterReliefTemporary || otherNonCrowdedTemporary)

theorem scope_exceptions_exclude (inCity coveredProject indoorHomeDecoration
    selfBuiltVillageHome disasterReliefTemporary otherNonCrowdedTemporary : Bool)
    (excluded : (indoorHomeDecoration || selfBuiltVillageHome || disasterReliefTemporary ||
      otherNonCrowdedTemporary) = true) :
    article2Applies inCity coveredProject indoorHomeDecoration selfBuiltVillageHome
      disasterReliefTemporary otherNonCrowdedTemporary = false := by
  simp [article2Applies, excluded]

example : article2Applies true true false false false false = true := by decide
example : article2Applies true true false true false false = false := by decide
```

</details>

> 第十五条　下列人员应当参加消防安全培训：
> （一）电焊、气焊等具有火灾危险作业的操作人员；
> （二）单位消防安全责任人、消防安全管理人；
> （三）消防设施的安装、维护、检测、操作人员以及其他社会消防技术服务机构执业人员。

[第 15 条 · 单位人员培训义务 · 查看 Lean 形式化](杭州市建设工程消防管理规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位人员培训义务。单位消防安全责任人和消防安全管理人均应当参加培训 -/
def article15TrainingRequired (listedOperator unitResponsible unitManager
    listedTechnicalPractitioner : Bool) : Bool :=
  listedOperator || unitResponsible || unitManager || listedTechnicalPractitioner

theorem unit_role_requires_training (listedOperator unitResponsible unitManager
    listedTechnicalPractitioner : Bool) (unitRole : (unitResponsible || unitManager) = true) :
    article15TrainingRequired listedOperator unitResponsible unitManager
      listedTechnicalPractitioner = true := by
  cases listedOperator <;> cases unitResponsible <;> cases unitManager <;>
    simp_all [article15TrainingRequired]

example : article15TrainingRequired false false true false = true := by decide
example : article15TrainingRequired false false false false = false := by decide
```

</details>

### [杭州市征收集体所有土地房屋补偿条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20)

索引公布日 2014-04-11。

> 第十一条　被补偿房屋需要作价补偿的，由按照规定取得评估资格的单位在实施房屋补偿前进行房屋评估，但不得由补偿人、被补偿人进行房屋评估。

[第 11 条 · 作价补偿的房屋评估 · 查看 Lean 形式化](杭州市征收集体所有土地房屋补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 作价补偿的房屋评估。评估须由具备规定资格且非补偿当事人的单位在实施补偿前完成。 -/
def appraisalComplies (qualified beforeCompensation compensator compensated : Bool) : Bool :=
  qualified && beforeCompensation && !compensator && !compensated

theorem partyCannotAppraise (q b c d : Bool) (h : c = true ∨ d = true) :
    appraisalComplies q b c d = false := by
  rcases h with h | h <;> subst_vars <;> simp [appraisalComplies]

example : appraisalComplies true true false false = true := by decide
example : appraisalComplies true true false true = false := by decide
```

</details>

> 第十九条　私有住宅用房，实行产权调换的，新建房屋按照重置价格，原房按照重置价格结合成新进行结算；安置面积超原面积的部分，在安置标准范围内的，按照房屋成本价结算，高于安置标准的，按照商品房价格结算；原面积超过安置面积部分按照重置价格结合成新价的两倍结算。
> 安置用房因自然间不可分割而使总安置面积增加在五平方米以内的部分，按照房屋成本价结算。

[第 19 条 · 产权调换中自然间不可分割造成的新增面积 · 查看 Lean 形式化](杭州市征收集体所有土地房屋补偿条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产权调换中自然间不可分割造成的新增面积。自然间不可分割造成的总安置面积增加，在五平方米以内的部分按房屋成本价结算。 -/
def indivisibleCostArea (indivisible : Bool) (increase : Rat) : Rat :=
  if indivisible then (if max 0 increase ≤ 5 then max 0 increase else 5) else 0

theorem indivisibleCostAreaBound (increase : Rat) :
    indivisibleCostArea true increase ≤ 5 := by
  by_cases h : max 0 increase ≤ 5
  · simp [indivisibleCostArea, h]
  · simp only [indivisibleCostArea, if_neg h]
    decide

example : indivisibleCostArea true 5 = 5 := by decide
example : indivisibleCostArea true 6 ≠ 6 := by decide
```

</details>

> 第二十二条　拆除出租（借）的住宅用房，补偿人对租（借）用人不予安置和补偿。

[第 22 条 · 承租借用人的拆迁安置排除 · 查看 Lean 形式化](杭州市征收集体所有土地房屋补偿条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承租借用人的拆迁安置排除。拆除出租或出借住宅，补偿人不对承租人或借用人安置和补偿 -/
def leasedResidenceTenantCompensationExclusion (residenceDemolished leased lent tenant borrower : Bool) : Bool :=
  residenceDemolished && (leased || lent) && (tenant || borrower)

theorem leasedResidenceTenantCompensationExclusionBoundary :
    leasedResidenceTenantCompensationExclusion true true true true true = true ∧ leasedResidenceTenantCompensationExclusion false true true true true = false := by decide

example : leasedResidenceTenantCompensationExclusion true true true true true = true := by decide
example : leasedResidenceTenantCompensationExclusion false true true true true = false := by decide
```

</details>

> 第二十六条　私有住宅用房附属的禽畜棚舍、室外厕所、门斗等，均不作原住宅用房建筑面积计算，由补偿人给予相应的折价补偿。

[第 26 条 · 私房附属项目折价补偿 · 查看 Lean 形式化](杭州市征收集体所有土地房屋补偿条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私房附属项目折价补偿。禽畜棚舍、室外厕所门斗等附属物不计原房建筑面积，由补偿人折价补偿 -/
def ancillaryStructureCompensation (privateResidence listedAccessoryStructure countedInOriginalFloorArea discountedCompensation : Bool) : Bool :=
  privateResidence && listedAccessoryStructure && !countedInOriginalFloorArea && discountedCompensation

theorem ancillaryStructureCompensationBoundary :
    ancillaryStructureCompensation true true false true = true ∧ ancillaryStructureCompensation true true true true = false := by decide

example : ancillaryStructureCompensation true true false true = true := by decide
example : ancillaryStructureCompensation true true true true = false := by decide
```

</details>

> 第三十二条　军队进行非军事设施建设需征地房屋补偿的，按照本条例执行。

[第 32 条 · 军队非军事建设项目补偿适用 · 查看 Lean 形式化](杭州市征收集体所有土地房屋补偿条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军队非军事建设项目补偿适用。军队进行非军事设施建设而需要征地房屋补偿时适用本条例 -/
def militaryNonMilitaryProjectCompensation (militaryBuilder nonMilitaryFacility landAcquisitionCompensation : Bool) : Bool :=
  militaryBuilder && nonMilitaryFacility && landAcquisitionCompensation

theorem militaryNonMilitaryProjectCompensationBoundary :
    militaryNonMilitaryProjectCompensation true true true = true ∧ militaryNonMilitaryProjectCompensation true true false = false := by decide

example : militaryNonMilitaryProjectCompensation true true true = true := by decide
example : militaryNonMilitaryProjectCompensation true true false = false := by decide
```

</details>

### [杭州市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf)

索引公布日 2003-11-21。

> 第五条　志愿服务组织成立后，应当到所在地志愿服务工作委员会备案，由志愿服务工作委员会向社会公告。

[第 5 条 · 志愿服务组织备案与公告 · 查看 Lean 形式化](杭州市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务组织备案与公告。成立后须向所在地志愿服务工作委员会备案，由该委员会向社会公告 -/
def filingAndNoticeSatisfied (formed filedLocally committeeAnnounced : Bool) : Bool :=
  !formed || (filedLocally && committeeAnnounced)

theorem local_filing_of_formed_compliant_org (filedLocally committeeAnnounced : Bool)
    (h : filingAndNoticeSatisfied true filedLocally committeeAnnounced = true) :
    filedLocally = true := by
  cases filedLocally <;> simp [filingAndNoticeSatisfied] at *

example : filingAndNoticeSatisfied true true true = true := by decide
example : filingAndNoticeSatisfied true true false = false := by decide
```

</details>

> 第十三条　志愿服务的重点是社会公益活动和残疾人、老年人、优抚对象等有特殊困难需要帮助的社会成员。

[第 13 条 · 志愿服务的重点范围 · 查看 Lean 形式化](杭州市志愿服务条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务的重点范围。社会公益活动及条列有特殊困难需要帮助的成员为重点 -/
def volunteerServicePriority (socialPublicInterestActivity listedPriorityGroup needsHelpForSpecialDifficulty : Bool) : Bool :=
  socialPublicInterestActivity || (listedPriorityGroup && needsHelpForSpecialDifficulty)

theorem volunteerServicePriorityBoundary :
    volunteerServicePriority true true true = true ∧ volunteerServicePriority false true false = false := by decide

example : volunteerServicePriority true true true = true := by decide
example : volunteerServicePriority false true false = false := by decide
```

</details>

> 第十五条　志愿服务组织根据服务对象的申请或者实际需要，提供力所能及的志愿服务。需要志愿服务的单位和个人均可向志愿服务组织提出服务申请。
> 志愿服务组织有权对申请事项进行审查，对不符合条件的可以不予提供志愿服务。

[第 15 条 · 志愿服务申请的审查与拒绝 · 查看 Lean 形式化](杭州市志愿服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务申请的审查与拒绝。组织可审查申请，对不符合条件的可不予提供服务 -/
def mayDeclineUnderArticle15 (reviewed meetsConditions : Bool) : Bool :=
  reviewed && !meetsConditions

theorem reviewed_ineligible_application_may_be_declined (reviewed meetsConditions : Bool)
    (hr : reviewed = true) (hc : meetsConditions = false) :
    mayDeclineUnderArticle15 reviewed meetsConditions = true := by
  simp [mayDeclineUnderArticle15, hr, hc]

example : mayDeclineUnderArticle15 true false = true := by decide
example : mayDeclineUnderArticle15 true true = false := by decide
```

</details>

### [杭州市慈善促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f)

索引公布日 2025-06-09，施行日 2025-07-01。

> 第二十二条　民政部门和金融监管部门根据各自法定职责，联合或者委托第三方机构对慈善信托的规范管理、慈善目的实现和慈善信托财产的运用效益等进行评估，公开评估结果，加强评估结果运用。

[第 22 条 · 慈善信托评估方式及评估要求 · 查看 Lean 形式化](杭州市慈善促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 慈善信托评估方式及评估要求。民政部门和金融监管部门按各自法定职责联合或委托第三方评估，并公开结果、加强运用 -/
def meetsAssessmentRequirements (withinDuties joint delegated disclosed applied : Bool) : Bool :=
  withinDuties && (joint || delegated) && disclosed && applied

theorem assessmentSatisfiesBothFollowUpRequirements
    (withinDuties joint delegated disclosed applied : Bool)
    (h : meetsAssessmentRequirements withinDuties joint delegated disclosed applied = true) :
    disclosed = true ∧ applied = true := by
  simp [meetsAssessmentRequirements, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : meetsAssessmentRequirements true false true true true = true := by decide
example : meetsAssessmentRequirements true true false false true = false := by decide
example : meetsAssessmentRequirements true true false true false = false := by decide
```

</details>

> 第二十三条　民政部门和财政、税务、公安、市场监督管理、金融监管等部门应当依法加强对慈善组织、慈善活动的监督管理。
> 发展和改革部门应当会同民政部门依法将慈善组织及其负责人、慈善信托的受托人信用情况纳入公共信用信息服务平台。

[第 23 条 · 第二款信用信息纳入公共信用信息服务平台的对象及协作要求 · 查看 Lean 形式化](杭州市慈善促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款信用信息纳入公共信用信息服务平台的对象及协作要求。发展和改革部门应会同民政部门依法纳入慈善组织及其负责人、慈善信托受托人的信用情况 -/
inductive CreditSubject where
  | organization
  | organizationHead
  | charitableTrustTrustee
  | other

def meetsCreditInclusionRequirements (subject : CreditSubject)
    (coordinated includedLawfully : Bool) : Bool :=
  match subject with
  | .organization | .organizationHead | .charitableTrustTrustee =>
    coordinated && includedLawfully
  | .other => false

theorem coveredCreditSubjectsRequireCoordination (subject : CreditSubject)
    (coordinated includedLawfully : Bool)
    (h : meetsCreditInclusionRequirements subject coordinated includedLawfully = true) :
    coordinated = true ∧ includedLawfully = true := by
  cases subject <;> simp [meetsCreditInclusionRequirements, Bool.and_eq_true] at h
  all_goals exact h

example : meetsCreditInclusionRequirements .charitableTrustTrustee true true = true := by decide
example : meetsCreditInclusionRequirements .organizationHead false true = false := by decide
example : meetsCreditInclusionRequirements .other true true = false := by decide
```

</details>

### [杭州市户外广告设施和招牌指示牌管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c)

索引公布日 2014-04-11。

> 第五条　市容环卫主管部门和其他负有户外广告设施和招牌、指示牌管理职责的部门应当建立户外广告设施和招牌、指示牌管理举报投诉受理制度。
> 任何单位和个人都有权对违反户外广告设施和招牌、指示牌管理规定的行为进行举报和投诉，有关部门接到举报和投诉后，应当及时处理。

[第 5 条 · 举报投诉处理 · 查看 Lean 形式化](杭州市户外广告设施和招牌指示牌管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉处理。有关部门收到针对违反相关管理规定行为的举报或投诉后，应及时处理 -/
def timelyHandlingRequired (competentDepartment concernsViolation reportReceived complaintReceived : Bool) : Bool :=
  competentDepartment && concernsViolation && (reportReceived || complaintReceived)

theorem complaintTriggersTimelyHandling (reportReceived : Bool) :
    timelyHandlingRequired true true reportReceived true = true := by
  cases reportReceived <;> decide

example : timelyHandlingRequired true true true false = true := by decide
example : timelyHandlingRequired true false false true = false := by decide
example : timelyHandlingRequired false true true true = false := by decide
```

</details>

> 第十条　编制户外广告设施和招牌、指示牌相关规划以及设置技术规范，应当向社会公示，并采取听证会、论证会或者座谈会等形式听取相关行业协会、有关专家和其他相关社会公众的意见和建议。

[第 10 条 · 规划和规范编制程序 · 查看 Lean 形式化](杭州市户外广告设施和招牌指示牌管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划和规范编制程序。编制相关规划或设置技术规范时，应公示并听取相关行业协会、专家及社会公众的意见建议 -/
def draftingProcedureSatisfied
    (publicNotice consultationHeld industryHeard expertsHeard publicHeard : Bool) : Bool :=
  publicNotice && consultationHeld && industryHeard && expertsHeard && publicHeard

theorem publicNoticeRequired (consultationHeld industryHeard expertsHeard publicHeard : Bool) :
    draftingProcedureSatisfied false consultationHeld industryHeard expertsHeard publicHeard = false := by
  rfl

example : draftingProcedureSatisfied true true true true true = true := by decide
example : draftingProcedureSatisfied true true true true false = false := by decide
```

</details>

### [杭州市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f)

索引公布日 2025-04-07，施行日 2025-07-01。

> 第十五条　房屋使用安全责任人、房屋受让人可以向城市建设档案机构、建设单位、设计单位以及物业服务人等查询房屋结构形式、设计使用年限等基本事项，有关单位应当配合查询。城市建设档案机构应当采取措施方便公众查阅、利用已开放的城市建设档案。
> 用于生产经营、公益事业或者出租的自建房屋，房屋使用安全责任人应当按照规定在相应房屋显著位置如实公开其房屋安全相关信息。

[第 15 条 · 第二款自建房屋安全信息公开 · 查看 Lean 形式化](杭州市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款自建房屋安全信息公开。自建房屋用于生产经营、公益事业或出租之一时，责任人须按规定在该房屋显著位置如实公开安全信息 -/
def hasSelfBuiltSafetyDisclosureDuty (selfBuilt business publicWelfare rented : Bool) : Bool :=
  selfBuilt && (business || publicWelfare || rented)

theorem useTriggersSelfBuiltSafetyDisclosure (business publicWelfare rented : Bool)
    (useCase : business = true ∨ publicWelfare = true ∨ rented = true) :
    hasSelfBuiltSafetyDisclosureDuty true business publicWelfare rented = true := by
  rcases useCase with h | h | h
  · simp [hasSelfBuiltSafetyDisclosureDuty, h]
  · simp [hasSelfBuiltSafetyDisclosureDuty, h]
  · simp [hasSelfBuiltSafetyDisclosureDuty, h]

example : hasSelfBuiltSafetyDisclosureDuty true false true false = true := by decide
example : hasSelfBuiltSafetyDisclosureDuty true false false false = false := by decide
example : hasSelfBuiltSafetyDisclosureDuty false true true true = false := by decide
```

</details>

> 第三十条　对危险房屋实施维修加固或者拆除后重建的，房屋所有权人应当依法办理建设审批手续。

[第 30 条 · 危险房屋维修加固或拆除重建的审批义务 · 查看 Lean 形式化](杭州市房屋使用安全管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险房屋维修加固或拆除重建的审批义务。危险房屋维修加固或者拆除后重建时，所有权人依法办理建设审批 -/
def ownerMustObtainConstructionApproval (dangerous repairAndReinforce rebuildAfterDemolition : Bool) :
    Bool :=
  dangerous && (repairAndReinforce || rebuildAfterDemolition)

theorem dangerousHouseRebuildingRequiresApproval (repairAndReinforce : Bool) :
    ownerMustObtainConstructionApproval true repairAndReinforce true = true := by
  simp [ownerMustObtainConstructionApproval]

example : ownerMustObtainConstructionApproval true true false = true := by decide
example : ownerMustObtainConstructionApproval true false false = false := by decide
example : ownerMustObtainConstructionApproval false false true = false := by decide
```

</details>

### [杭州市政府投资项目管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff)

索引公布日 2024-12-23，施行日 2025-01-01。

> 第十一条　市发展和改革部门根据评估结果提出建议，将拟实施的项目报市人民政府研究决策。
> 经市人民政府决策确定的项目，由市发展和改革部门纳入政府投资前期计划；未纳入政府投资前期计划的项目，不得立项、不得列入政府投资年度计划、不得安排预算。

[第 11 条 · 第二款前期计划的限制 · 查看 Lean 形式化](杭州市政府投资项目管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款前期计划的限制。未纳入前期计划的项目不得立项、列入年度计划或安排预算 -/
def respectsPreliminaryPlan (included initiated annuallyListed budgeted : Bool) : Bool :=
  included || !(initiated || annuallyListed || budgeted)

theorem anyUnplannedActionViolates (initiated annuallyListed budgeted : Bool) :
    respectsPreliminaryPlan false initiated annuallyListed budgeted = false ↔
      initiated = true ∨ annuallyListed = true ∨ budgeted = true := by
  cases initiated <;> cases annuallyListed <;> cases budgeted <;> decide

example : respectsPreliminaryPlan false false false true = false := by decide
example : respectsPreliminaryPlan false false false false = true := by decide
```

</details>

> 第十九条　相关规划中已经明确的项目，部分扩建、改建项目，建设内容单一、投资规模较小、技术方案简单的项目，以及为应对突发事件需要紧急建设的项目，按照国家有关规定可以简化需要报批的文件和审批程序。

[第 19 条 · 简化文件和审批程序的项目条件 · 查看 Lean 形式化](杭州市政府投资项目管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 简化文件和审批程序的项目条件。依照国家有关规定，对规划已明确的项目、符合所指部分扩改建的项目、内容单一且规模较小且方案简单的项目，或应对突发事件需紧急建设的项目，可简化报批文件和审批程序 -/
def maySimplifyApproval (nationalRules specifiesInPlan qualifyingExpansionOrRebuild
    singleScope smallInvestment simpleDesign emergencyConstruction : Bool) : Bool :=
  nationalRules && (specifiesInPlan || qualifyingExpansionOrRebuild ||
    (singleScope && smallInvestment && simpleDesign) || emergencyConstruction)

theorem simpleProjectRequiresAllThree (singleScope smallInvestment simpleDesign : Bool) :
    maySimplifyApproval true false false singleScope smallInvestment simpleDesign false = true ↔
      singleScope = true ∧ smallInvestment = true ∧ simpleDesign = true := by
  cases singleScope <;> cases smallInvestment <;> cases simpleDesign <;> decide

example : maySimplifyApproval true false false true true true false = true := by decide
example : maySimplifyApproval true false false true true false false = false := by decide
example : maySimplifyApproval false true false true true true false = false := by decide
```

</details>

### [杭州市数字贸易促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b)

索引公布日 2024-04-07，施行日 2024-06-01。

> 第七条　鼓励和支持对标国际国内先进经验和规则，在法治框架内探索促进数字贸易发展的改革创新措施。改革创新措施涉及调整现行法律、法规、规章等有关规定的，依照法定程序经有权机关授权后，可以先行先试。
> 改革创新出现失误，但是符合国家和省确定的改革方向，决策程序符合法律、法规规定，且勤勉尽责、未牟取私利，主动挽回损失、消除不良影响或者有效阻止危害结果发生的，对有关单位和个人不作负面评价。

[第 7 条 · 改革创新失误的评价 · 查看 Lean 形式化](杭州市数字贸易促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革创新失误的评价。以改革方向、程序合规、勤勉、未谋私及三种补救情形之一为条件 -/
def protectedReformError (aligned lawful diligent noPrivateGain recovered removed prevented : Bool) : Bool :=
  aligned && lawful && diligent && noPrivateGain && (recovered || removed || prevented)

theorem preventionSufficesWithOtherConditions :
    protectedReformError true true true true false false true = true := by decide

example : protectedReformError true true true true false true false = true := by decide
example : protectedReformError true true true false false false true = false := by decide
```

</details>

> 第三十九条　数字贸易有关协会、商会应当遵守法律、法规，按照章程对其成员提供与数字贸易有关的生产、营销、信息、培训等方面的服务，发挥协调和自律作用。

[第 39 条 · 数字贸易协会和商会的成员服务 · 查看 Lean 形式化](杭州市数字贸易促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字贸易协会和商会的成员服务。对遵守法律法规、依章程提供服务及发挥协调和自律作用的要求做合取建模 -/
def fulfillsAssociationDuties (lawful charterService coordination selfRegulation : Bool) : Bool :=
  lawful && charterService && coordination && selfRegulation

theorem memberServiceRequiresCharter
    (lawful charterService coordination selfRegulation : Bool)
    (h : fulfillsAssociationDuties lawful charterService coordination selfRegulation = true) :
    charterService = true := by
  cases charterService <;> simp_all [fulfillsAssociationDuties]

example : fulfillsAssociationDuties true true true true = true := by decide
example : fulfillsAssociationDuties true true true false = false := by decide
```

</details>

### [杭州市数据流通交易促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0)

索引公布日 2024-12-23，施行日 2025-03-01。

> 第十一条　因合法处理行为对数据内容、数据价值产生实质性影响的，数据处理者对处理生成的数据和数据产品享有持有、使用、经营的权益。法律、法规另有规定或者当事人另有约定的除外。
> 在不损害公共利益和他人合法权益的前提下，数据处理者可以对依法收集的已合法公开的数据进行处理。

[第 11 条 · 处理生成的数据和数据产品 · 查看 Lean 形式化](杭州市数据流通交易促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理生成的数据和数据产品。合法处理对内容或价值有实质影响，且法律法规与当事人约定均无例外时，处理者享有持有、使用和经营权益 -/
def generatedRights (lawful contentImpact valueImpact legalException agreedException : Bool) : Bool :=
  lawful && (contentImpact || valueImpact) && !(legalException || agreedException)

theorem generatedRightsFromValue (contentImpact : Bool) :
    generatedRights true contentImpact true false false = true := by
  cases contentImpact <;> decide

example : generatedRights true true false false false = true := by decide
example : generatedRights true false false false false = false := by decide
example : generatedRights true true true false true = false := by decide
```

</details>

> 第十二条　受托处理数据的，数据处理者对受托处理的原始数据、处理过程中产生的中间数据和结果数据不享有使用、经营的权益。法律、法规另有规定或者与委托人另有约定的除外。
> 受托处理结束后，数据处理者应当按照约定或者根据委托人要求返还、删除数据。

[第 12 条 · 受托处理结束后的数据处置 · 查看 Lean 形式化](杭州市数据流通交易促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受托处理结束后的数据处置。受托处理结束后，按约定或委托人要求返还、删除数据 -/
def entrustedDisposalRequired (ended byAgreement byPrincipalRequest : Bool) : Bool :=
  ended && (byAgreement || byPrincipalRequest)

theorem entrustedDisposalOnRequest (byAgreement : Bool) :
    entrustedDisposalRequired true byAgreement true = true := by
  cases byAgreement <;> decide

example : entrustedDisposalRequired true true false = true := by decide
example : entrustedDisposalRequired false true true = false := by decide
example : entrustedDisposalRequired true false false = false := by decide
```

</details>

### [杭州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456)

索引公布日 2021-06-04，施行日 2021-07-01。

> 第十条　公民旅游观光时应当尊重当地风俗习惯，保护生态环境，保持环境卫生，不损坏花草树木，爱护文物古迹，爱护公共设施，不随意刻划，与他人友善相处。
> 旅游经营者应当在旅游合同中规定文明旅游的具体内容，鼓励、倡导、规范旅游者的文明行为。

[第 10 条 · 第二款旅游经营者合同义务 · 查看 Lean 形式化](杭州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款旅游经营者合同义务。旅游经营者向旅游者订立旅游合同时，应在合同中规定文明旅游的具体内容 -/
def civilizedTourismContractViolation
    (isTourOperator isTourContract specifiesCivilizedTourismContent : Bool) : Bool :=
  isTourOperator && isTourContract && !specifiesCivilizedTourismContent

theorem genericAppealDoesNotSatisfyContractDuty :
    civilizedTourismContractViolation true true false = true := rfl

example : civilizedTourismContractViolation true true true = false := rfl
example : civilizedTourismContractViolation false true false = false := rfl
example : civilizedTourismContractViolation true false false = false := rfl
```

</details>

> 第十九条　鼓励无偿献血和自愿捐献造血干细胞、遗体及遗体器官。
> 对无偿献血的个人，本人及其亲属可以在血液使用方面，依法获得优先、优惠待遇。

[第 19 条 · 无偿献血者本人和亲属的用血优待 · 查看 Lean 形式化](杭州市文明行为促进条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血者本人和亲属的用血优待。无偿献血者本人及亲属依法获得用血优先优惠 -/
def unpaidBloodDonorPriority (unpaidDonation donor donorRelative bloodUse statutoryConditions : Bool) : Bool :=
  unpaidDonation && (donor || donorRelative) && bloodUse && statutoryConditions

theorem unpaidBloodDonorPriorityBoundary :
    unpaidBloodDonorPriority true true true true true = true ∧ unpaidBloodDonorPriority true true true true false = false := by decide

example : unpaidBloodDonorPriority true true true true true = true := by decide
example : unpaidBloodDonorPriority true true true true false = false := by decide
```

</details>

> 第三十八条　本市建立文明行为记录档案，对受到县级以上人民政府表彰的个人文明行为予以记录，但是受表彰人员自愿放弃的除外。
> 本市建立公共信用信息平台，制定统一的信用信息采集和分类管理标准，实现信用信息的数据共享。
> 检查与监督

[第 38 条 · 第一款受表彰行为记录及例外 · 查看 Lean 形式化](杭州市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款受表彰行为记录及例外。对县级以上人民政府表彰的个人文明行为予以记录，受表彰人员自愿放弃的除外 -/
def commendationRecordRequired
    (isIndividualCivilizedConduct commendedByCountyLevelOrHigherGovernment
      voluntarilyWaived : Bool) : Bool :=
  isIndividualCivilizedConduct && commendedByCountyLevelOrHigherGovernment &&
    !voluntarilyWaived

theorem voluntaryWaiverOverridesCommendation
    (personal official : Bool) :
    commendationRecordRequired personal official true = false := by
  simp [commendationRecordRequired]

example : commendationRecordRequired true true false = true := rfl
example : commendationRecordRequired true false false = false := rfl
example : commendationRecordRequired true true true = false := rfl
```

</details>

### [杭州市文物保护管理若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5)

索引公布日 2004-06-16。

> 第五条　文物保护点公布后，文物行政管理部门应在三年内组织完成其保护价值的鉴定工作，根据鉴定结果报市、县（市）人民政府公布为文物保护单位，或由文物行政管理部门公布撤销。

[第 5 条 · 鉴定期限 · 查看 Lean 形式化](杭州市文物保护管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鉴定期限。文物保护点公布后，在三年内组织完成保护价值鉴定，以经过的整年数及额外天数表示历时 -/
def assessmentTimely (wholeYears extraDays : Nat) : Prop :=
  wholeYears < 3 ∨ (wholeYears = 3 ∧ extraDays = 0)

theorem assessmentAfterThreeYearsLate (extraDays : Nat) (h : 0 < extraDays) :
    ¬ assessmentTimely 3 extraDays := by
  simp [assessmentTimely, Nat.ne_of_gt h]

example : assessmentTimely 3 0 := by simp [assessmentTimely]
example : ¬ assessmentTimely 4 0 := by simp [assessmentTimely]
```

</details>

> 第十条　对批准迁移或拆除的文物保护单位，拆迁单位应在文物行政管理部门做好文字记录、测绘、照片、录像等资料工作后，方可拆迁作业。迁移、拆除及测绘等有关费用由建设单位承担。拆除的原建筑材料由所在地文物行政管理部门监督处理。
> 文物保护单位内使用单位和住户的搬迁安置，参照有关房屋拆迁的法规办理。

[第 10 条 · 已获批准的迁移或拆除作业 · 查看 Lean 形式化](杭州市文物保护管理若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已获批准的迁移或拆除作业。文物行政管理部门完成文字记录、测绘、照片及录像等资料工作是开工作业的先决条件 -/
def workPrerequisites (approved records survey photos video : Bool) : Bool :=
  approved && records && survey && photos && video

theorem missingVideoBlocksWork (records survey photos : Bool) :
    workPrerequisites true records survey photos false = false := by
  simp [workPrerequisites]

example : workPrerequisites true true true true true = true := by decide
example : workPrerequisites true false true true true = false := by decide
```

</details>

### [杭州市旅游条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65)

索引公布日 2016-12-27。

> 第三十八条　从事旅游经营活动应当依法取得营业执照。法律、行政法规规定需经有关主管部门许可的，还应当取得相应的经营许可证。

[第 38 条 · 旅游经营证照 · 查看 Lean 形式化](杭州市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游经营证照。营业执照为必需，法定许可另有要求时还须有经营许可证。 -/
def tourismCredentialSatisfied (businessLicense permitRequired operatingPermit : Bool) : Bool :=
  businessLicense && (!permitRequired || operatingPermit)

theorem requiredPermitCannotBeOmitted :
    tourismCredentialSatisfied true true false = false := by decide

example : tourismCredentialSatisfied true false false = true := by decide
example : tourismCredentialSatisfied false true true = false := by decide
```

</details>

> 第五十一条　旅游区（点）应当具备与接待容量相适应的基础设施、服务设施和安全防护设施，根据需要配备一定比例的母婴室、残疾人停车位等便利设施，并在明显位置公示旅游咨询、旅游投诉和旅游救助电话。

[第 51 条 · 旅游场所的设施服务和公开电话职责 · 查看 Lean 形式化](杭州市旅游条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游场所的设施服务和公开电话职责。基础服务设施与接待容量匹配，按需配置便利设施并公示咨询投诉救助电话 -/
def tourismSitePublicServiceObligations (tourismSite capacityAppropriateInfrastructureAndServices amenitiesNeeded amenitiesProvided visiblyPublishesContactLines : Bool) : Bool :=
  tourismSite && capacityAppropriateInfrastructureAndServices && (!amenitiesNeeded || amenitiesProvided) && visiblyPublishesContactLines

theorem tourismSitePublicServiceObligationsBoundary :
    tourismSitePublicServiceObligations true true true true true = true ∧ tourismSitePublicServiceObligations true true true true false = false := by decide

example : tourismSitePublicServiceObligations true true true true true = true := by decide
example : tourismSitePublicServiceObligations true true true true false = false := by decide
```

</details>

> 第五十五条　旅游者、旅游经营者的合法权益受法律保护。旅游者和旅游经营者之间发生争议的，可以通过以下途径解决：
> （一）双方协商；
> （二）向旅游投诉受理机构、旅游行业协会、消费者协会或者有关调解组织申请调解；
> （三）根据仲裁协议申请仲裁；
> （四）向人民法院提起诉讼。

[第 55 条 · 旅游争议解决途径 · 查看 Lean 形式化](杭州市旅游条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游争议解决途径。列举协商、调解、仲裁和诉讼四种途径，其中仲裁以仲裁协议为依据。 -/
inductive TourismDisputeRoute
  | negotiation | mediation | arbitration | litigation
  deriving DecidableEq

def tourismRouteListed (route : TourismDisputeRoute) (arbitrationAgreement : Bool) : Bool :=
  match route with
  | .arbitration => arbitrationAgreement
  | _ => true

theorem onlyArbitrationRequiresAgreement (route : TourismDisputeRoute) :
    tourismRouteListed route false = false ↔ route = .arbitration := by
  cases route <;> decide

example : tourismRouteListed .arbitration true = true := by decide
example : tourismRouteListed .arbitration false = false := by decide
example : tourismRouteListed .mediation false = true := by decide
```

</details>

### [杭州市智慧经济促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99)

索引公布日 2015-10-14，施行日 2015-12-01。

> 第十七条　新建建筑物内的通信网、广播电视网、互联网等信息管线、配线设施以及建设项目用地范围内的通信管道，应当纳入新建建筑物建设项目的设计文件，与建设项目同时施工与验收。
> 已有建筑物驻地网的新建、改建、扩建，应当对所有通信、广播电视、互联网等业务经营者和其他驻地网建设单位开放，实行平等接入、公平竞争。
> 通信、广播电视、互联网等业务经营者不得与建设单位、物业服务企业、业主委员会等订立排他性、垄断性协议，或者以其他方式实施排他性、垄断性行为。

[第 17 条 · 第十七条第一款 · 查看 Lean 形式化](杭州市智慧经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第一款。新建建筑物内的指定信息管线、配线设施和建设项目用地内的通信管道须纳入设计文件，并与项目同时施工和验收 -/
def satisfiesInformationFacilityDuty (coveredFacility includedInDesign
    constructedTogether acceptedTogether : Bool) : Bool :=
  !coveredFacility || (includedInDesign && constructedTogether && acceptedTogether)

theorem separateAcceptanceViolates (includedInDesign : Bool) :
    satisfiesInformationFacilityDuty true includedInDesign true false = false := by
  simp [satisfiesInformationFacilityDuty]

example : satisfiesInformationFacilityDuty true true true true = true := by decide
example : satisfiesInformationFacilityDuty true false true true = false := by decide
```

</details>

> 第四十六条　市和区、县（市）人民政府应当建设政务大数据平台，整合政务信息资源，构建适应政务大数据管理的资源目录和交换体系，实现资源共享。除法律、法规另有规定外，有关部门不得再单独建设纵向网络和跨部门网络项目，该类项目不得列入财政预算。
> 市和区、县（市）人民政府及其有关部门在同等条件下，应当优先试用国内首创的拥有自主知识产权或者自主品牌、技术指标达到国内领先水平的智慧应用产品和服务。

[第 46 条 · 第四十六条第二款 · 查看 Lean 形式化](杭州市智慧经济促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十六条第二款。市和区县（市）人民政府及其有关部门在同等条件下，应优先试用国内首创且技术指标达到国内领先水平，并拥有自主知识产权或自主品牌的智慧应用产品和服务 -/
def priorityTrialRequired (equalConditions firstDomestic leadingTechnicalIndicators
    ownIP ownBrand : Bool) : Bool :=
  equalConditions && firstDomestic && leadingTechnicalIndicators && (ownIP || ownBrand)

theorem ownBrandQualifiesWithoutOwnIP :
    priorityTrialRequired true true true false true = true := by decide

example : priorityTrialRequired true true true true false = true := by decide
example : priorityTrialRequired true true false true true = false := by decide
```

</details>

### [杭州市智能网联车辆测试与应用促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200)

索引公布日 2024-04-03，施行日 2024-05-01。

> 第七条　智能网联车辆道路测试、创新应用区域或者路段的具体范围，由市经济和信息化主管部门会同市交通运输、城市管理等部门和市公安机关交通管理部门初步划定，征求有关区、县（市）人民政府的意见后，报经市人民政府同意，并向社会公布。
> 智能网联车辆道路测试、创新应用区域或者路段的划定，应当综合考虑道路基础设施对自动驾驶功能的支持程度、现有道路通行秩序和智能网联车辆道路测试、创新应用需求。
> 智能网联车辆道路测试、创新应用区域或者路段应当设置必要的标识或者提示信息。

[第 7 条 · 道路测试、创新应用区域或者路段的公布程序 · 查看 Lean 形式化](杭州市智能网联车辆测试与应用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路测试、创新应用区域或者路段的公布程序。以会同有关部门初划、征求有关区县（市）政府意见和市政府同意为公布的程序条件 -/
def publicationConditions (jointDraft localConsultation cityConsent : Bool) : Bool :=
  jointDraft && localConsultation && cityConsent

theorem publicationRequiresCityConsent :
    publicationConditions true true false = false := by decide

example : publicationConditions true true true = true := by decide
example : publicationConditions true false true = false := by decide
```

</details>

> 第三十一条　有关主管部门在智能网联车辆道路测试、创新应用监督管理工作中出现失误，符合下列条件的，对有关部门和个人不作负面评价：
> （一）未违反法律、法规禁止性、义务性规定；
> （二）决策程序符合法律、法规规定；
> （三）勤勉尽责、未牟取私利；
> （四）主动挽回损失、消除不良影响或者有效阻止危害结果发生。

[第 31 条 · 主管部门监督管理失误的评价 · 查看 Lean 形式化](杭州市智能网联车辆测试与应用促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门监督管理失误的评价。监管失误符合合法、程序合规、勤勉无私及三种补救情形之一时，对有关部门和个人不作负面评价 -/
def noNegativeEvaluation
    (oversightError lawful properProcedure diligent noPrivateGain
      recoveredLoss removedEffects preventedHarm : Bool) : Bool :=
  oversightError && lawful && properProcedure && diligent && noPrivateGain &&
    (recoveredLoss || removedEffects || preventedHarm)

theorem removingAdverseEffectsSuffices (recoveredLoss preventedHarm : Bool) :
    noNegativeEvaluation true true true true true recoveredLoss true preventedHarm =
      true := by
  cases recoveredLoss <;> rfl

example : noNegativeEvaluation true true true true true false false true = true := by decide
example : noNegativeEvaluation true true true true false true true true = false := by decide
example : noNegativeEvaluation true true true true true false false false = false := by decide
```

</details>

### [杭州市机关运行资产管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85)

索引公布日 2026-08-12，施行日 2026-10-01。

> 第七条　机关用地实行集中统一管理，应当集约节约利用。
> 机关事务主管部门对本级机关办公用房的规划、权属、配置、维修、处置实行统一管理。
> 禁止以技术业务用房等名义建设办公用房，或者违反规定在技术业务用房中设置办公用房。

[第 7 条 · 第七条 第三款 办公用房建设与设置 · 查看 Lean 形式化](杭州市机关运行资产管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条 第三款 办公用房建设与设置。禁止以技术业务用房等名义建设办公用房，禁止违反规定在技术业务用房中设置办公用房 -/
def prohibitedOfficePremises (constructionUnderOtherDesignation
    noncompliantSetupInTechnicalPremises : Bool) : Bool :=
  constructionUnderOtherDesignation || noncompliantSetupInTechnicalPremises

theorem either_office_premises_prohibition (construction setup : Bool) :
    prohibitedOfficePremises construction setup = true ↔
      construction = true ∨ setup = true := by
  cases construction <;> cases setup <;> decide

example : prohibitedOfficePremises true false = true := by decide
example : prohibitedOfficePremises false true = true := by decide
example : prohibitedOfficePremises false false = false := by decide
```

</details>

> 第十七条　各机关应当严格执行办公设备、办公家具等设备设施配置标准，规范使用、安全运行、定期维护。除国家、省、市另有规定外，设备设施应当登记在本机关名下，不得擅自出借、出租、处置或者改变用途。

[第 17 条 · 第十七条 第二句 设备设施的登记与使用限制 · 查看 Lean 形式化](杭州市机关运行资产管理规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条 第二句 设备设施的登记与使用限制。国家、省、市均无另行规定时，设备设施应登记在本机关名下，且不得擅自出借、出租、处置或者改变用途 -/
def equipmentDefaultCompliant (nationalException provincialException municipalException
    registeredToAgency lentWithoutPermission leasedWithoutPermission
    disposedWithoutPermission repurposedWithoutPermission : Bool) : Prop :=
  (nationalException = false ∧ provincialException = false ∧ municipalException = false) →
    registeredToAgency = true ∧ lentWithoutPermission = false ∧
      leasedWithoutPermission = false ∧ disposedWithoutPermission = false ∧
      repurposedWithoutPermission = false

theorem equipment_default_requirements (registered lent leased disposed repurposed : Bool)
    (compliant : equipmentDefaultCompliant false false false registered lent leased
      disposed repurposed) :
    registered = true ∧ lent = false ∧ leased = false ∧ disposed = false ∧
      repurposed = false :=
  compliant ⟨rfl, rfl, rfl⟩

example : equipmentDefaultCompliant false false false true false false false false := by
  unfold equipmentDefaultCompliant
  decide

example : ¬ equipmentDefaultCompliant false false false true false true false false := by
  unfold equipmentDefaultCompliant
  decide
```

</details>

> 第二十九条　本规定自2026年10月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [杭州市机动车驾驶员培训管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1)

索引公布日 2026-08-13，施行日 2026-08-13。

> 第二条　本市行政区域内从事机动车（拖拉机除外）驾驶员培训业务的机构（以下简称培训机构）和机动车驾驶培训教练员（以下简称教练员）、接受机动车驾驶员培训的人员（以下简称学员）及其相关活动，应当遵守本条例。
> 本条例所称机动车驾驶员培训业务，是指以培训学员的机动车驾驶能力、相关的理论知识或者以培训道路运输驾驶人员的从业能力为教学任务，为社会公众有偿提供驾驶培训服务的活动，包括对初学机动车驾驶人员、增加准驾车型的驾驶人员和道路运输驾驶人员所进行的驾驶培训、继续教育以及机动车驾驶员培训教练场经营等业务。

[第 2 条 · 第一款的适用范围 · 查看 Lean 形式化](杭州市机动车驾驶员培训管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的适用范围。本市行政区域内的相关培训机构、教练员、学员及其相关活动纳入适用范围，排除拖拉机驾驶员培训 -/
def inTrainingScope (inCity coveredPersonOrActivity tractorTraining : Bool) : Bool :=
  inCity && coveredPersonOrActivity && !tractorTraining

theorem tractorTrainingExcluded (inCity coveredPersonOrActivity : Bool) :
    inTrainingScope inCity coveredPersonOrActivity true = false := by
  cases inCity <;> cases coveredPersonOrActivity <;> decide

example : inTrainingScope true true false = true := by decide
example : inTrainingScope true true true = false := by decide
```

</details>

> 第十七条　教练员应当遵守下列执教规范：
> （一）遵守法律、法规和职业道德；
> （二）按照统一的教学大纲规范施教，按照规定使用培训计时装置，并如实填写教学日志和培训记录；
> （三）不得为不属于受聘培训机构招收的人员提供机动车驾驶员培训教练；
> （四）进行培训时，教练员应当随车教练，不得让学员单独驾驶，在教练场地利用智能辅助教学系统开展基础和场地驾驶培训除外；
> （五）不得在未经备案的教练场地开展基础和场地驾驶培训；
> （六）不得酒后教学；
> （七）不得索取、收受或者变相索取、收受学员财物，或者向学员谋取其他利益；不得私自收取培训费用；
> （八）法律、法规规定的其他执教规范。

[第 17 条 · 第二项 · 查看 Lean 形式化](杭州市机动车驾驶员培训管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。规范施教、按规定使用计时装置、如实填写教学日志和培训记录均属本项要求 -/
def teachingRequirementsMet (followsSyllabus usesTimerAsRequired accurateLog accurateRecord : Bool) :
    Bool :=
  followsSyllabus && usesTimerAsRequired && accurateLog && accurateRecord

theorem instructionRequiresAccurateTrainingRecords :
    teachingRequirementsMet true true true false = false := by decide

example : teachingRequirementsMet true true true true = true := by decide
example : teachingRequirementsMet true false true true = false := by decide
```

</details>

### [杭州市档案管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59)

索引公布日 2008-01-16。

> 第三条　本条例所称档案,是指过去和现在的国家机构、社会组织以及个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会具有保存、利用价值的各种文字、图表、声像、实物、电子文件等不同形式的历史记录。

[第 3 条 · 全文 · 查看 Lean 形式化](杭州市档案管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。档案是所列主体活动直接形成且对国家和社会有保存和利用价值的历史记录。 -/
def archivalRecord3 (historicalRecord coveredCreator directFormation preservationValue useValue : Bool) : Bool := historicalRecord && coveredCreator && directFormation && preservationValue && useValue
theorem archivalRecord3Positive : archivalRecord3 true true true true true = true := rfl
example : archivalRecord3 true true true true true = true := rfl
example : archivalRecord3 true true false true true = false := rfl
```

</details>

> 第七条　市、区、县（市）人民政府可根据实际工作需要，在机关集中办公地点设立机关文档中心，接收各集中办公机关的档案，对档案进行保管、鉴定和利用，并向同级综合档案馆移交已到进馆期限的档案。

[第 7 条 · 全文 · 查看 Lean 形式化](杭州市档案管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市、区、县（市）政府可按需要在机关集中办公地点设文档中心，文档中心须向同级综合档案馆移交到期档案。 -/
inductive ArchiveGovernment7 where
  | city | district | countyOrCountyCity | other

def archiveCenterAllowed7 (government : ArchiveGovernment7) (need sharedOfficeSite : Bool) : Bool :=
  need && sharedOfficeSite && (match government with
    | .city | .district | .countyOrCountyCity => true
    | .other => false)

def archiveTransferRequired7 (centerRecord due sameLevelComprehensiveArchive : Bool) : Bool :=
  centerRecord && due && sameLevelComprehensiveArchive

theorem cityCenterAllowed7 : archiveCenterAllowed7 .city true true = true := rfl
example : archiveCenterAllowed7 .district true true = true := rfl
example : archiveCenterAllowed7 .city false true = false := rfl
example : archiveTransferRequired7 true true true = true := rfl
example : archiveTransferRequired7 true false true = false := rfl
```

</details>

> 第十七条　市级国家机关获得省级以上，区、县（市）国家机关获得市级以上荣誉称号的证书、奖牌、奖杯、锦旗，市或区、县（市）国家机关在对外交往中外方赠送的重要纪念品，实物所属部门应当拍照归档，并将目录及时报送同级综合档案馆。经档案行政管理部门认定具有长期保存价值的实物，应当在五年内移交同级综合档案馆。

[第 17 条 · 具有长期保存价值的实物移交 · 查看 Lean 形式化](杭州市档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具有长期保存价值的实物移交。对本条范围内实物检查认定后的五年期限及同级综合档案馆接收 -/
def physicalTransferMet (recognizedLongTerm : Bool) (elapsedYears : Nat)
    (toSameLevelArchive : Bool) : Bool :=
  !recognizedLongTerm || (decide (elapsedYears ≤ 5) && toSameLevelArchive)

theorem transferRequiresSameLevelArchive (elapsedYears : Nat) :
    physicalTransferMet true elapsedYears false = false := by
  simp [physicalTransferMet]

example : physicalTransferMet true 5 true = true := rfl
example : physicalTransferMet true 6 true = false := rfl
```

</details>

> 第十八条　国家机关、事业单位发生变更的，其档案管理按照下列规定处理：
> （一）国家机关、事业单位撤销、终止的，其全部档案向同级综合档案馆移交；
> （二）国家机关、事业单位合并的，其全部档案可以向同级综合档案馆移交，或者经征得同级档案行政管理部门同意，由合并后的单位单列全宗保管；
> （三）国家机关、事业单位分立的，其全部档案可以向同级综合档案馆移交，或者经征得同级档案行政管理部门同意，由分立后承担原单位主要职能的单位单列全宗保管。

[第 18 条 · 国家机关或事业单位变更后全部档案的处置 · 查看 Lean 形式化](杭州市档案管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家机关或事业单位变更后全部档案的处置。分别刻画撤销终止、合并、分立三种情形及保管条件 -/
inductive InstitutionalChange where
  | closure
  | merger
  | split

inductive ArchiveDisposition where
  | transferToSameLevelArchive
  | retainSeparateFondsAtMergedUnit
  | retainSeparateFondsAtMainFunctionsUnit

def dispositionAllowed (change : InstitutionalChange) (route : ArchiveDisposition)
    (sameLevelConsent : Bool) : Bool :=
  match change, route with
  | _, .transferToSameLevelArchive => true
  | .merger, .retainSeparateFondsAtMergedUnit => sameLevelConsent
  | .split, .retainSeparateFondsAtMainFunctionsUnit => sameLevelConsent
  | _, _ => false

theorem splitRetentionRequiresConsent (sameLevelConsent : Bool) :
    dispositionAllowed .split .retainSeparateFondsAtMainFunctionsUnit sameLevelConsent =
      sameLevelConsent := rfl

example : dispositionAllowed .merger .retainSeparateFondsAtMergedUnit true = true := rfl
example : dispositionAllowed .split .retainSeparateFondsAtMainFunctionsUnit false = false := rfl
example : dispositionAllowed .closure .retainSeparateFondsAtMergedUnit true = false := rfl
```

</details>

### [杭州市民用建筑节能条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637)

索引公布日 2024-12-25，施行日 2024-12-25。

> 第十九条　施工图设计文件审查机构应当对施工图设计文件中的建筑节能设计篇（章）进行专项审查；未经审查，或者经审查不符合建筑节能强制性标准和节能审查意见的，施工图设计文件审查机构不予出具施工图设计文件审查合格书，城乡规划行政主管部门不予颁发建设工程规划许可证，建设行政主管部门不予核发施工许可证。
> 施工过程中，施工图设计文件对民用建筑物围护结构和用能系统作重大变更且影响节能效果的，其建设项目应当重新进行节能评估和审查。

[第 19 条 · 施工中重大变更的项目节能复评和复审 · 查看 Lean 形式化](杭州市民用建筑节能条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工中重大变更的项目节能复评和复审。施工图设计文件对围护结构和用能系统作重大变更且影响节能效果的项目，应当重新进行节能评估和审查。 -/
def reassessmentAndReviewRequired
    (duringConstruction envelopeChanged energySystemChanged affectsEfficiency : Bool) : Bool :=
  duringConstruction && envelopeChanged && energySystemChanged && affectsEfficiency

theorem construction_changes_trigger_reassessment
    (duringConstruction envelopeChanged energySystemChanged affectsEfficiency : Bool)
    (construction : duringConstruction = true)
    (envelope : envelopeChanged = true)
    (system : energySystemChanged = true)
    (efficiency : affectsEfficiency = true) :
    reassessmentAndReviewRequired duringConstruction envelopeChanged energySystemChanged
      affectsEfficiency = true := by
  simp [reassessmentAndReviewRequired, construction, envelope, system, efficiency]

example : reassessmentAndReviewRequired true true true true = true := by decide
example : reassessmentAndReviewRequired true true false true = false := by decide
example : reassessmentAndReviewRequired true true true false = false := by decide
```

</details>

> 第二十七条　对不符合节能强制性标准的既有民用建筑应当逐步进行节能改造。
> 居住建筑以及国家机关办公建筑、政府投资和以政府投资为主的公共建筑以外的其他公共建筑不符合民用建筑节能强制性标准的，在尊重建筑所有权人意愿的基础上，可以结合扩建、改建，逐步实施节能改造。
> 利用财政性资金改造的不符合节能强制性标准的民用建筑应当同步实施节能改造。

[第 27 条 · 财政性资金改造项目同步实施节能改造 · 查看 Lean 形式化](杭州市民用建筑节能条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政性资金改造项目同步实施节能改造。利用财政性资金改造且不符合节能强制性标准的民用建筑，应同步实施节能改造。 -/
def concurrentRetrofitRequired (civilBuilding publicFunds complies : Bool) : Bool :=
  civilBuilding && publicFunds && !complies

theorem fiscal_funds_trigger_concurrent_retrofit (civilBuilding publicFunds complies : Bool)
    (building : civilBuilding = true) (funded : publicFunds = true)
    (noncompliant : complies = false) :
    concurrentRetrofitRequired civilBuilding publicFunds complies = true := by
  simp [concurrentRetrofitRequired, building, funded, noncompliant]

example : concurrentRetrofitRequired true true false = true := by decide
example : concurrentRetrofitRequired true false false = false := by decide
example : concurrentRetrofitRequired true true true = false := by decide
```

</details>

> 第三十四条　使用空调采暖、制冷的国家机关办公建筑和其他公共建筑，除有特殊用途外，室内空调的温度设置夏季制冷不得低于二十六摄氏度，冬季采暖不得高于二十摄氏度。

[第 34 条 · 公共建筑空调夏冬温度界限 · 查看 Lean 形式化](杭州市民用建筑节能条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共建筑空调夏冬温度界限。除特殊用途外，办公等公共建筑夏季制冷不低于二十六度，冬季采暖不高于二十度 -/
def publicBuildingTemperatureCompliant (coveredPublicBuilding specialPurpose summerCooling : Bool)
    (degreesCelsius : Int) : Bool :=
  coveredPublicBuilding && (specialPurpose || (if summerCooling then
    decide (26 ≤ degreesCelsius) else decide (degreesCelsius ≤ 20)))

theorem publicBuildingTemperatureBounds :
    publicBuildingTemperatureCompliant true false true 26 = true ∧
    publicBuildingTemperatureCompliant true false true 25 = false ∧
    publicBuildingTemperatureCompliant true false false 20 = true ∧
    publicBuildingTemperatureCompliant true false false 21 = false := by decide

example : publicBuildingTemperatureCompliant true true false 21 = true := by decide
example : publicBuildingTemperatureCompliant false false true 26 = false := by decide
```

</details>

### [杭州市水上交通发展与管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254)

索引公布日 2025-09-30，施行日 2026-01-01。

> 第十一条　航道两岸应当按照有关规定因地制宜组织开展绿化、美化，但是不得阻碍行洪。
> 航道工程中附属建设的两岸绿化项目在航道工程交工验收后，应当依法移交给所在地的区、县（市）人民政府管理和养护。

[第 11 条 · 航道工程配套绿化项目的移交 · 查看 Lean 形式化](杭州市水上交通发展与管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 航道工程配套绿化项目的移交。工程附属建设的两岸绿化项目须在航道工程交工验收后依法移交所在地的区、县（市）人民政府 -/
def transferToLocalGovernmentDue (ancillaryBanksideGreening workAccepted : Bool) : Bool :=
  ancillaryBanksideGreening && workAccepted

theorem noTransferBeforeAcceptance :
    transferToLocalGovernmentDue true false = false := by decide

example : transferToLocalGovernmentDue true true = true := by decide
example : transferToLocalGovernmentDue false true = false := by decide
```

</details>

> 第二十一条　船舶应当按照规定及时移交船舶垃圾、生活污水、含油污水等污染物和废弃物，具体办法由市交通运输主管部门另行制定。
> 港口、水上服务区、船闸、船舶修造厂和其他船舶污染物接收单位的经营者、管理者，应当按照规定接收船舶污染物和废弃物，并提供电子或者纸质接收凭证。

[第 21 条 · 船舶污染物和废弃物接收单位的履行条件 · 查看 Lean 形式化](杭州市水上交通发展与管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶污染物和废弃物接收单位的履行条件。接收单位须按规定接收，并提供电子或纸质接收凭证 -/
def receptionRequirementsMet (receivedAccordingToRules electronicReceipt paperReceipt : Bool) :
    Bool :=
  receivedAccordingToRules && (electronicReceipt || paperReceipt)

theorem receiptDoesNotReplaceReception (electronicReceipt paperReceipt : Bool) :
    receptionRequirementsMet false electronicReceipt paperReceipt = false := by rfl

example : receptionRequirementsMet true false true = true := by decide
example : receptionRequirementsMet true true false = true := by decide
example : receptionRequirementsMet true false false = false := by decide
```

</details>

### [杭州市河湖保护治理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c)

索引公布日 2026-09-28，施行日 2026-11-01。

> 第十五条　河湖管理范围由市和区、县（市）人民政府按照下列规定划定并公布：
> （一）河道、湖泊、水库的管理范围按照省有关规定划定；
> （二）山塘的库区管理范围为设计洪水位以下范围；
> （三）池塘、塘坝的管理范围为护岸及护岸内的水域。

[第 15 条 · 山塘、池塘和塘坝的管理范围 · 查看 Lean 形式化](杭州市河湖保护治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 山塘、池塘和塘坝的管理范围。山塘库区按设计洪水位划定，池塘和塘坝包括护岸及护岸内水域 -/
inductive WaterbodyLocation where
  | hillPondReservoir (atOrBelowDesignFloodLevel : Bool)
  | pondOrDamPond (onBankProtection insideBankWater : Bool)

def inManagedArea : WaterbodyLocation → Bool
  | .hillPondReservoir atOrBelowDesignFloodLevel => atOrBelowDesignFloodLevel
  | .pondOrDamPond onBankProtection insideBankWater => onBankProtection || insideBankWater

theorem aboveDesignFloodLevelOutside (site : WaterbodyLocation)
    (above : site = .hillPondReservoir false) : inManagedArea site = false := by
  rw [above]
  rfl

example : inManagedArea (.pondOrDamPond false true) = true := by decide
example : inManagedArea (.pondOrDamPond false false) = false := by decide
example : inManagedArea (.hillPondReservoir true) = true := by decide
```

</details>

> 第二十二条　建设单位应当按照经批准的工程建设方案、作业方案在河湖管理范围内开展建设、作业活动，工程出渣、物资堆放等应当符合防洪要求，落实安全度汛措施，承担防汛安全责任。

[第 22 条 · 河湖管理范围内建设和作业的执行要求 · 查看 Lean 形式化](杭州市河湖保护治理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖管理范围内建设和作业的执行要求。遵循经批准的方案，工程出渣及物资堆放等符合防洪要求，落实安全度汛措施并承担防汛安全责任 -/
def meetsConstructionRequirements
    (followsApprovedPlans floodConformity floodMeasures assumesResponsibility : Bool) : Bool :=
  followsApprovedPlans && floodConformity && floodMeasures && assumesResponsibility

theorem floodConformityDoesNotReplaceMeasures (followsApprovedPlans assumesResponsibility : Bool) :
    meetsConstructionRequirements followsApprovedPlans true false assumesResponsibility = false := by
  simp [meetsConstructionRequirements]

example : meetsConstructionRequirements true true true true = true := by decide
example : meetsConstructionRequirements false true true true = false := by decide
```

</details>

### [杭州市法律援助条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d)

索引公布日 2017-01-13。

> 第十二条　符合下列条件的公民，可以向法律援助机构申请法律援助：
> （一）符合规定的经济困难标准；
> （二）申请事项依法在本行政区域审理或者处理；
> （三）因维护自身合法权益需要法律帮助。
> 前款所称经济困难标准按照申请人住所地或者受理申请的法律援助机构所在地人民政府确定的低收入家庭人均收入标准执行。

[第 12 条 · 第一款一般申请条件 · 查看 Lean 形式化](杭州市法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款一般申请条件。经济困难、属本区域审理或处理和为维护自身合法权益需要法律帮助三项须同时满足 -/
def generalApplication (financialHardship localHandling needsRightsAssistance : Bool) : Bool :=
  financialHardship && localHandling && needsRightsAssistance

theorem generalApplicationRequiresLocalHandling (hardship needsHelp : Bool) :
    generalApplication hardship false needsHelp = false := by
  simp [generalApplication]

example : generalApplication true true true = true := by decide
example : generalApplication true true false = false := by decide
example : generalApplication false true true = false := by decide
```

</details>

> 第二十八条　申请事项已经审结或者处理完毕，申请人就同一事项依同一理由申请法律援助的，法律援助机构应当不予受理；已经受理的，应当作出不予提供法律援助的决定；但是因不服司法机关生效裁决而依法提出申诉的案件除外。

[第 28 条 · 同事项同理由再次申请及例外 · 查看 Lean 形式化](杭州市法律援助条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同事项同理由再次申请及例外。事项办结且同事项同理由时拒绝受理，已受理的决定不予援助，依法对生效裁决提出申诉的除外 -/
inductive RepeatDisposition where
  | noBarUnderThisArticle
  | refuseAcceptance
  | denyAid
  deriving DecidableEq

def repeatDisposition (concluded sameMatter sameReason lawfulChallenge accepted : Bool) :
    RepeatDisposition :=
  if concluded && sameMatter && sameReason && !lawfulChallenge then
    if accepted then .denyAid else .refuseAcceptance
  else
    .noBarUnderThisArticle

theorem lawfulChallengeOverridesRepeatBar (closed matter reason accepted : Bool) :
    repeatDisposition closed matter reason true accepted = .noBarUnderThisArticle := by
  simp [repeatDisposition]

example : repeatDisposition true true true false false = .refuseAcceptance := by decide
example : repeatDisposition true true true false true = .denyAid := by decide
example : repeatDisposition true true true true true = .noBarUnderThisArticle := by decide
example : repeatDisposition true true false false true = .noBarUnderThisArticle := by decide
```

</details>

### [杭州市流动人口服务管理规定](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b)

索引公布日 2018-04-16，施行日 2018-07-01。

> 第二十条　居住证持有人逾期未办理签注手续的，居住证使用功能中止。
> 补办签注手续的，居住证使用功能恢复；居住证功能中止期间不计入居住时间，居住时间自补办签注手续之日起连续计算。

[第 20 条 · 逾期中止与补办恢复 · 查看 Lean 形式化](杭州市流动人口服务管理规定.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期中止与补办恢复。持证人逾期未签注中止使用，补办后恢复，期间不计入居住时间 -/
def residencePermitFunctionResumption (permitHolder endorsementOverdue correctiveEndorsement : Bool) : Bool :=
  permitHolder && endorsementOverdue && correctiveEndorsement

theorem residencePermitFunctionResumptionBoundary :
    residencePermitFunctionResumption true true true = true ∧ residencePermitFunctionResumption true true false = false := by decide

example : residencePermitFunctionResumption true true true = true := by decide
example : residencePermitFunctionResumption true true false = false := by decide
```

</details>

> 第二十三条　居住证持有人除享受《浙江省流动人口居住登记条例》规定的权利、基本公共服务和便利外，还可以按照本市有关规定享受下列公共服务：
> （一）接受学前教育；
> （二）享受就业创业扶持政策；
> （三）接受特殊困难救助；
> （四）其他公共服务。

[第 23 条 · 持证人依本市规定享受的补充公共服务 · 查看 Lean 形式化](杭州市流动人口服务管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持证人依本市规定享受的补充公共服务。持有居住证并满足本市相应规定的，可享受条文所列补充公共服务。 -/
inductive AdditionalService where
  | preschool | employmentSupport | hardshipAid | otherPublicService

def MayReceiveAdditionalService (service : AdditionalService)
    (holdsPermit : Bool) (meetsCityRules : AdditionalService → Bool) : Prop :=
  holdsPermit = true ∧ meetsCityRules service = true

theorem additional_service_requires_permit {service : AdditionalService}
    {holdsPermit : Bool} {cityRules : AdditionalService → Bool}
    (h : MayReceiveAdditionalService service holdsPermit cityRules) :
    holdsPermit = true :=
  h.1

example : MayReceiveAdditionalService .preschool true (fun _ => true) := by
  unfold MayReceiveAdditionalService
  decide
example : ¬ MayReceiveAdditionalService .hardshipAid true (fun _ => false) := by
  unfold MayReceiveAdditionalService
  decide
```

</details>

> 第二十八条　本规定生效前申领的《浙江省居住证》《浙江省临时居住证》在有效期内继续有效。持有人可以按照本规定换领居住证，并按本规定享受相应的公共服务和便利。

[第 28 条 · 规定生效前申领的两类浙江省居住证 · 查看 Lean 形式化](杭州市流动人口服务管理规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规定生效前申领的两类浙江省居住证。规定生效前申领的浙江省居住证和浙江省临时居住证在各自有效期内继续有效。 -/
inductive PermitKind where
  | zhejiang | zhejiangTemporary | other
  deriving DecidableEq

def PreservedValidity (kind : PermitKind) (appliedBeforeEffect unexpired : Bool) : Prop :=
  (kind = .zhejiang ∨ kind = .zhejiangTemporary) ∧
    appliedBeforeEffect = true ∧ unexpired = true

theorem expired_permit_not_preserved (kind : PermitKind) (appliedBeforeEffect : Bool) :
    ¬ PreservedValidity kind appliedBeforeEffect false := by
  intro h
  cases h.2.2

example : PreservedValidity .zhejiangTemporary true true := by
  unfold PreservedValidity
  decide
example : ¬ PreservedValidity .other true true := by
  unfold PreservedValidity
  decide
```

</details>

### [杭州市淳安特别生态功能区条例](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5)

索引公布日 2021-08-09，施行日 2022-01-01。

> 第十二条　淳安县人民政府应当会同市生态环境、规划和自然资源、农业农村、林业水利等部门，根据法律、法规的规定，主要按照下列要求编制淳安特别生态功能区的水质、大气、土壤、生物多样性、水资源、水生态、森林资源、碳排放、资源环境承载能力等生态环境指标体系，保持生态系统生产总值持续增长：
> （一）生态环境状况指数稳定在优；
> （二）保持千岛湖总体水质稳定，并逐步提高；
> （三）当年度森林覆盖率稳定在前一年度水平之上。
> 淳安县人民政府应当会同市有关部门定期对生态环境各项指标的落实情况进行评估；除法律、法规另有规定外，评估结果应当向社会公布。

[第 12 条 · 第二款评估结果公开 · 查看 Lean 形式化](杭州市淳安特别生态功能区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款评估结果公开。原则上应向社会公布生态环境指标落实情况的评估结果，法律或法规另有规定时适用例外 -/
def publishAssessmentRequired (lawProvidesOtherwise regulationProvidesOtherwise : Bool) : Bool :=
  !(lawProvidesOtherwise || regulationProvidesOtherwise)

theorem publish_absent_statutory_exception (lawException regulationException : Bool)
    (lawDefault : lawException = false) (regulationDefault : regulationException = false) :
    publishAssessmentRequired lawException regulationException = true := by
  subst lawException
  subst regulationException
  rfl

example : publishAssessmentRequired false false = true := rfl
example : publishAssessmentRequired false true = false := rfl
example : publishAssessmentRequired true false = false := rfl
```

</details>

> 第四十一条　行政机关及其工作人员在淳安特别生态功能区保护与发展工作中有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关依法进行调查处理。

[第 41 条 · 行政机关及其工作人员的责任 · 查看 Lean 形式化](杭州市淳安特别生态功能区条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政机关及其工作人员的责任。在功能区保护与发展工作中有玩忽职守、滥用职权或徇私舞弊行为的，由有权机关依法调查处理 -/
def investigationRequired (inRelevantWork neglect abuse favoritism : Bool) : Bool :=
  inRelevantWork && (neglect || abuse || favoritism)

theorem any_listed_misconduct_triggers_investigation (neglect abuse favoritism : Bool)
    (misconduct : neglect = true ∨ abuse = true ∨ favoritism = true) :
    investigationRequired true neglect abuse favoritism = true := by
  rcases misconduct with h | h | h
  · simp [investigationRequired, h]
  · simp [investigationRequired, h]
  · simp [investigationRequired, h]

example : investigationRequired true false true false = true := rfl
example : investigationRequired true false false false = false := rfl
example : investigationRequired false true false false = false := rfl
```

</details>

### [杭州市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91)

索引公布日 2023-04-06，施行日 2023-05-01。

> 第十七条　本市严格控制占用湿地。
> 国家重要湿地和省级重要湿地的占用管控，按照国家和省的有关规定执行。
> 禁止占用市级湿地、县级湿地，市级以上重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目等除外。
> 建设项目选址、选线应当避让湿地，确实无法避让的，应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。
> 建设项目规划选址、选线审批或者核准时，涉及一般湿地的，应当征求所在地区、县（市）林业主管部门的意见，其中涉及市级湿地的，还应当征求市林业主管部门的意见。
> 涉及湿地的建设项目，建设单位编制的建设项目环境影响评价文件应当包括湿地生态功能影响评价，并制定相应的湿地保护方案，生态环境主管部门在批准占用湿地的建设项目环境影响评价文件前，应当征求林业主管部门的意见。

[第 17 条 · 第五款规划选址选线审批或核准的征求意见 · 查看 Lean 形式化](杭州市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五款规划选址选线审批或核准的征求意见。涉及一般湿地须征求所在地的区县级林业主管部门意见，涉及市级湿地还须征求市林业主管部门意见 -/
def sitingForestryOpinions (sitingApprovalOrVerification involvesGeneralWetland
    involvesMunicipalWetland : Bool) : Bool × Bool :=
  (sitingApprovalOrVerification && (involvesGeneralWetland || involvesMunicipalWetland),
   sitingApprovalOrVerification && involvesMunicipalWetland)

theorem municipalWetlandRequiresBothOpinions (involvesGeneralWetland : Bool) :
    sitingForestryOpinions true involvesGeneralWetland true = (true, true) := by
  cases involvesGeneralWetland <;> rfl

example : sitingForestryOpinions true true false = (true, false) := rfl
example : sitingForestryOpinions false true true = (false, false) := rfl
```

</details>

> 第二十六条　市和区、县（市）林业主管部门负责湿地范围内野生动物疫源疫病监测防控的组织、实施、监督和管理工作，因生物防疫需要在湿地范围内投放药物的，林业主管部门应当会同其他有关部门进行论证，采取安全预防措施，避免对湿地生物资源造成危害。

[第 26 条 · 湿地野生动物疫病管理职权 · 查看 Lean 形式化](杭州市湿地保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地野生动物疫病管理职权。市县区林业主管部门负责湿地野生动物疫病监测防控的组织、实施和监督管理 -/
def wetlandForestryOversightAuthority (municipalOrDistrictCountyForestryAuthority withinWetland wildlifeDiseaseOversight : Bool) : Bool :=
  municipalOrDistrictCountyForestryAuthority && withinWetland && wildlifeDiseaseOversight

theorem wetlandForestryOversightAuthorityBoundary :
    wetlandForestryOversightAuthority true true true = true ∧ wetlandForestryOversightAuthority true true false = false := by decide

example : wetlandForestryOversightAuthority true true true = true := by decide
example : wetlandForestryOversightAuthority true true false = false := by decide
```

</details>

> 第三十一条　违反本条例第十八条规定，建设单位未按照规定恢复或者建设湿地的，由林业主管部门责令限期恢复、建设湿地；逾期未改正的，由林业主管部门委托他人代为履行，所需费用由建设单位承担，并按照占用湿地面积每平方米二百元以上一千元以下处以罚款。

[第 31 条 · 违反第十八条恢复或建设义务且逾期未改正的罚款幅度 · 查看 Lean 形式化](杭州市湿地保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十八条恢复或建设义务且逾期未改正的罚款幅度。占用面积按整平方米计的示例中，罚款区间为占用面积分别乘以每平方米二百元和一千元，包含两端 -/
def restorationFineBounds (failedRequiredRestorationOrConstruction overdueUncorrected : Bool)
    (occupiedSquareMeters : Nat) : Option (Nat × Nat) :=
  if failedRequiredRestorationOrConstruction && overdueUncorrected then
    some (200 * occupiedSquareMeters, 1000 * occupiedSquareMeters)
  else none

theorem overdueFineLowerBound (occupiedSquareMeters lower upper : Nat)
    (bounds : restorationFineBounds true true occupiedSquareMeters = some (lower, upper)) :
    lower = 200 * occupiedSquareMeters := by
  have amounts := Option.some.inj bounds
  exact (congrArg Prod.fst amounts).symm

example : restorationFineBounds true true 15 = some (3000, 15000) := rfl
example : restorationFineBounds true false 15 = none := rfl
```

</details>

### [杭州市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e)

索引公布日 2021-12-03，施行日 2022-01-01。

> 第十三条　燃气经营者应当按照国家、省、市燃气服务标准和燃气规范向燃气用户提供服务，建立健全用户服务制度，规范服务行为，并遵守下列规定：
> （一）建立健全燃气质量检测制度，确保供应的管道燃气的质量、压力和瓶装燃气的充装重量符合规定的标准；
> （二）在经营场所公示业务流程、服务项目、服务时间和服务受理内容，向社会公开服务受理以及报修电话;
> （三）规范价格公示制度，方便燃气用户查询，不得强制燃气用户以预缴预存燃气费用的方式购买燃气；
> （四）对燃气用户申请用气、增加用气量、暂停用气、终止用气等事项，优化办理流程，简化材料，缩短承诺办理时限;
> （五）为用户安装的燃气计量表具及其附属配件依法需要检定的，应当经授权检定机构检定合格，并采用智慧、安全、便民的产品；
> （六）向燃气用户宣传安全用气基本知识，提供安全用气技术指导；
> （七）建立健全燃气用户服务档案；销售瓶装燃气的，还应当向燃气用户提供供气使用凭证；
> （八）对燃气用户提出的通过技术改造达到安全用气条件的需求提供指导服务；
> （九）在确保信息安全的基础上，推广运用互联网技术，为燃气用户提供便利。

[第 13 条 · 第七项用户服务档案和凭证 · 查看 Lean 形式化](杭州市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项用户服务档案和凭证。经营者应建立健全用户服务档案，销售瓶装燃气的还应提供供气使用凭证 -/
def gasServiceDocumentation (keepsRecords sellsBottledGas givesReceipt : Bool) : Bool :=
  keepsRecords && (!sellsBottledGas || givesReceipt)

theorem recordsAloneInsufficientForBottledGas :
    gasServiceDocumentation true true false = false := by decide

example : gasServiceDocumentation true true true = true := by decide
example : gasServiceDocumentation false false true = false := by decide
example : gasServiceDocumentation true false false = true := by decide
```

</details>

> 第十八条　管道燃气经营者对其供气范围内的市政燃气设施、建筑区划内业主专有部分以外的管道燃气设施，承担运行、维护、抢修和更新改造的责任。
> 燃气气瓶由所有权人负责维护、更新、检验和管理；除燃气气瓶以外的气瓶调压装置、连接管、燃气燃烧器具等部分由燃气用户负责维护、更新和管理。

[第 18 条 · 第一款管道燃气经营者的设施责任范围 · 查看 Lean 形式化](杭州市燃气管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款管道燃气经营者的设施责任范围。在其供气范围内，经营者承担市政燃气设施和建筑区划内业主专有部分以外的管道燃气设施的运行、维护、抢修和更新改造责任 -/
inductive GasFacilityClass where
  | municipal
  | buildingAreaOutsideExclusivePart
  | other

def pipelineOperatorResponsible (inSupplyArea : Bool) (facility : GasFacilityClass) : Bool :=
  inSupplyArea && (match facility with
    | .municipal | .buildingAreaOutsideExclusivePart => true
    | .other => false)

theorem operatorScopeRequiredForFacilityResponsibility (facility : GasFacilityClass) :
    pipelineOperatorResponsible false facility = false := by
  rfl

example : pipelineOperatorResponsible true .buildingAreaOutsideExclusivePart = true := by decide
example : pipelineOperatorResponsible true .other = false := by decide
```

</details>

### [杭州市爱国卫生条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf)

索引公布日 2004-06-16。

> 第十二条　国家机关、社会团体、企业事业单位、村（居）民委员会和其他组织，应当根据本单位的实际情况设立爱国卫生组织或者配备专（兼）职爱国卫生工作人员，在当地爱国卫生运动委员会的指导下，开展本单位的爱国卫生工作。

[第 12 条 · 单位的爱国卫生工作安排 · 查看 Lean 形式化](杭州市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位的爱国卫生工作安排。单位根据本单位实际情况设立组织或配备专职或兼职人员，并在当地爱国卫生运动委员会指导下开展本单位工作。 -/
def unitPatrioticHealthArrangement
    (appropriateToUnit hasOrganization hasFullTimeStaff hasPartTimeStaff
      worksUnderLocalCommitteeGuidance : Bool) : Bool :=
  appropriateToUnit && (hasOrganization || hasFullTimeStaff || hasPartTimeStaff) &&
    worksUnderLocalCommitteeGuidance

theorem unitWorkRequiresLocalGuidance (appropriate organization fullTime partTime : Bool) :
    unitPatrioticHealthArrangement appropriate organization fullTime partTime false = false := by
  simp [unitPatrioticHealthArrangement]

example : unitPatrioticHealthArrangement true false false true true = true := rfl
example : unitPatrioticHealthArrangement true false false false true = false := rfl
```

</details>

> 第二十四条　爱国卫生运动委员会可以根据工作需要，聘任爱国卫生义务监督员。爱国卫生义务监督员对本区域内的爱国卫生工作进行社会监督，其主要职责是：
> （一）宣传有关爱国卫生的法律、法规、规章和政策；
> （二）对违反有关爱国卫生的法律、法规、规章的行为进行劝导或举报；
> （三）负责同级爱国卫生运动委员会委托的其他爱国卫生管理工作。
> 爱国卫生义务监督员在进行监督检查时应当佩带标志或出示证件。

[第 24 条 · 义务监督员监督检查时的身份表明 · 查看 Lean 形式化](杭州市爱国卫生条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 义务监督员监督检查时的身份表明。爱国卫生义务监督员进行监督检查时应佩带标志或出示证件，两者择一即可。 -/
def inspectionIdentificationCompliant
    (conductingInspection wearingBadge showingCredentials : Bool) : Bool :=
  !conductingInspection || wearingBadge || showingCredentials

theorem inspectionRequiresBadgeOrCredentials (badge credentials : Bool) :
    inspectionIdentificationCompliant true badge credentials = true ↔
      badge = true ∨ credentials = true := by
  cases badge <;> cases credentials <;> decide

example : inspectionIdentificationCompliant true false true = true := rfl
example : inspectionIdentificationCompliant true false false = false := rfl
```

</details>

### [杭州市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09)

索引公布日 2026-04-01，施行日 2026-04-01。

> 第十七条　专有部分面积按照不动产登记簿记载的面积计算；尚未进行不动产登记的，按照房产测绘机构的实测面积计算；尚未进行实测的，按照房屋买卖合同记载的面积计算。
> 业主人数按照专有部分的数量计算，一个专有部分按照一人计算，但建设单位尚未出售和虽已出售但尚未交付使用的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算。

[第 17 条 · 第十七条第一款的专有部分面积 · 查看 Lean 形式化](杭州市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第一款的专有部分面积。依登记簿、实测、房屋买卖合同的顺序取面积。若三个依据均缺失，模型返回无面积 -/
def exclusiveArea (registered measured contract : Option Nat) : Option Nat :=
  match registered, measured with
  | some area, _ => some area
  | none, some area => some area
  | none, none => contract

theorem registeredAreaControls (area : Nat) (measured contract : Option Nat) :
    exclusiveArea (some area) measured contract = some area := rfl

example : exclusiveArea none (some 82) (some 80) = some 82 := rfl
example : exclusiveArea none none (some 80) = some 80 := rfl
example : exclusiveArea none none none = none := rfl
```

</details>

> 第二十三条　首次业主大会会议的筹备经费由建设单位按照物业总建筑面积每平方米一点二元且总额不低于六万元的标准承担。建设单位应当在竣工验收备案前向街道办事处、乡镇人民政府交存筹备经费。
> 筹备经费使用后有结余的，结余部分可以按照业主大会的决定用于物业管理的相关事项。

[第 23 条 · 第二十三条第一款的筹备经费金额 · 查看 Lean 形式化](杭州市物业管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条第一款的筹备经费金额。以分为金额单位，对整数平方米总建筑面积按每平方米120分计费，最低6000000分 -/
def preparationFunding (totalSquareMeters : Nat) : Nat :=
  max (totalSquareMeters * 120) 6000000

theorem preparationFundingFloor (area : Nat) (h : area ≤ 50000) :
    preparationFunding area = 6000000 := by
  unfold preparationFunding
  apply Nat.max_eq_right
  omega

example : preparationFunding 49999 = 6000000 := by decide
example : preparationFunding 50001 = 6000120 := by decide
```

</details>

> 第七十六条　发展和改革、经济和信息化、城乡建设、民政、财政、规划和自然资源、市场监督管理、应急管理、公安、城市管理、生态环境、人民防空和消防救援等部门应当按照各自职责，做好物业管理活动的监督管理工作。

[第 76 条 · 全文 · 查看 Lean 形式化](杭州市物业管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列举部门按职责监管物业管理活动。 -/
def propertyDepartmentOversight76 (listedDepartment withinAssignedDuties propertyManagementActivity : Bool) : Bool := listedDepartment && withinAssignedDuties && propertyManagementActivity
theorem propertyDepartmentOversight76Positive : propertyDepartmentOversight76 true true true = true := rfl
example : propertyDepartmentOversight76 true true true = true := rfl
example : propertyDepartmentOversight76 true false true = false := rfl
```

</details>

### [杭州市环境噪声管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014)

索引公布日 2026-10-13，施行日 2026-10-13。

> 第二条　本条例所称噪声，是指在工业生产、建筑施工、交通运输和社会生活中所产生的干扰周围生活环境的声音。
> 本条例所称噪声污染，是指超过噪声排放标准或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象。

[第 2 条 · 噪声污染的判定 · 查看 Lean 形式化](杭州市环境噪声管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 噪声污染的判定。超标排放或未依法防控产生噪声，还须干扰他人正常生活、工作和学习 -/
def article2NoisePollution (exceedsStandard noLawfulControl interference : Bool) : Bool :=
  (exceedsStandard || noLawfulControl) && interference

theorem article2_interference_required (exceedsStandard noLawfulControl : Bool) :
    article2NoisePollution exceedsStandard noLawfulControl false = false := by
  cases exceedsStandard <;> cases noLawfulControl <;> rfl

example : article2NoisePollution false true true = true := by decide
example : article2NoisePollution false false true = false := by decide
```

</details>

> 第二十四条　除抢修抢险作业外，禁止在噪声敏感建筑物集中区域内使用夯扩机、蒸汽桩机、锤击桩机等高噪声设备。因特殊地质条件限制确需使用的，不得在法定休息日、节假日的全天以及工作日的十二时至十四时、十八时至次日八时进行作业。

[第 24 条 · 噪声敏感建筑物集中区域内的高噪声设备作业 · 查看 Lean 形式化](杭州市环境噪声管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 噪声敏感建筑物集中区域内的高噪声设备作业。抢修抢险作业除外，其他作业只有因特殊地质条件限制确需使用且避开法定禁作时段时才符合本条限制 -/
def article24Prohibited
    (inSensitiveArea highNoiseEquipment emergency geologicalNeed restrictedPeriod : Bool) : Bool :=
  inSensitiveArea && highNoiseEquipment && !emergency &&
    (!geologicalNeed || restrictedPeriod)

theorem article24_restricted_period_applies (geologicalNeed : Bool) :
    article24Prohibited true true false geologicalNeed true = true := by
  cases geologicalNeed <;> rfl

example : article24Prohibited true true false false false = true := by decide
example : article24Prohibited true true false true false = false := by decide
example : article24Prohibited true true true false true = false := by decide
```

</details>

### [杭州市生态文明之都建设条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6)

索引公布日 2025-08-12，施行日 2025-10-01。

> 第一条　为了建设生态文明之都，打造美丽中国样本，推进人与自然和谐共生的现代化，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](杭州市生态文明之都建设条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以生态文明之都、美丽中国样本和人与自然和谐共生的现代化为立法目标，结合本市实际 -/
def coversPurposes (ecologicalCity nationalExample harmonyModernization : Bool) : Bool :=
  ecologicalCity && nationalExample && harmonyModernization

theorem cityGoalRequired (nationalExample harmonyModernization : Bool) :
    coversPurposes false nationalExample harmonyModernization = false := by rfl

example : coversPurposes true true true = true := by decide
example : coversPurposes true true false = false := by decide
```

</details>

> 第五十五条　市和区、县（市）人民政府应当合理规划城镇功能布局，保持城镇特色风貌；建设承载历史记忆、体现地域特征、富有地方特色的美丽城镇群，持续完善城镇环境基础设施，形成宜居宜业的镇村生活圈。

[第 55 条 · 市和区、县（市）人民政府的美丽城镇建设 · 查看 Lean 形式化](杭州市生态文明之都建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和区、县（市）人民政府的美丽城镇建设。建成的美丽城镇群兼有历史记忆、地域特征和地方特色，相关建设还包括合理布局、保持风貌、持续完善环境基础设施和形成宜居宜业生活圈 -/
def fulfillsTownDevelopment (plannedLayout retainedCharacter historicalMemory
    regionalFeatures localCharacter improvedInfrastructure livableAndWorkable : Prop) : Prop :=
  plannedLayout ∧ retainedCharacter ∧ (historicalMemory ∧ regionalFeatures ∧ localCharacter) ∧
    improvedInfrastructure ∧ livableAndWorkable

theorem townClusterHasRequiredCharacter
    (plannedLayout retainedCharacter historicalMemory regionalFeatures localCharacter
      improvedInfrastructure livableAndWorkable : Prop)
    (complies : fulfillsTownDevelopment plannedLayout retainedCharacter historicalMemory
      regionalFeatures localCharacter improvedInfrastructure livableAndWorkable) :
    historicalMemory ∧ regionalFeatures ∧ localCharacter :=
  complies.2.2.1

example : fulfillsTownDevelopment True True True True True True True := by
  unfold fulfillsTownDevelopment
  decide
example : ¬ fulfillsTownDevelopment True True True False True True True := by
  unfold fulfillsTownDevelopment
  decide
```

</details>

> 第七十四条　本市建立自然资源统一调查评价监测体系。规划和自然资源主管部门应当会同林业、水利、农业农村等部门，根据职责分工落实自然资源调查监测任务，对土地、矿产、森林、水、湿地等自然资源开展调查、评价、监测，建立自然资源数据库，并依法公开调查监测成果。

[第 74 条 · 规划和自然资源主管部门的自然资源调查监测 · 查看 Lean 形式化](杭州市生态文明之都建设条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划和自然资源主管部门的自然资源调查监测。依职责联合有关部门落实调查监测，开展调查、评价、监测，建立数据库并依法公开成果 -/
def fulfillsResourceSurveyDuties (jointWorkByRole survey evaluation monitoring
    database lawfulPublication : Prop) : Prop :=
  jointWorkByRole ∧ survey ∧ evaluation ∧ monitoring ∧ database ∧ lawfulPublication

theorem databaseAloneDoesNotCompleteDuties
    (jointWorkByRole survey evaluation monitoring database lawfulPublication : Prop)
    (_hasDatabase : database) (missingPublication : ¬ lawfulPublication) :
    ¬ fulfillsResourceSurveyDuties jointWorkByRole survey evaluation monitoring
      database lawfulPublication :=
  fun complies => missingPublication complies.2.2.2.2.2

example : fulfillsResourceSurveyDuties True True True True True True := by
  unfold fulfillsResourceSurveyDuties
  decide
example : ¬ fulfillsResourceSurveyDuties True True True True True False := by
  unfold fulfillsResourceSurveyDuties
  decide
```

</details>

### [杭州市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28)

索引公布日 2026-06-02，施行日 2026-08-15。

> 第十二条　按照国土空间规划确定的生活垃圾收集、处理设施用地，未经法定程序，不得改变用途。

[第 12 条 · 规划确定的生活垃圾设施用地变更 · 查看 Lean 形式化](杭州市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划确定的生活垃圾设施用地变更。只有用地属于规划确定的收集、处理设施用地且发生用途变更时，才检查法定程序 -/
def facilityLandUseComplies
    (designated changedUse followedLegalProcedure : Bool) : Bool :=
  !(designated && changedUse) || followedLegalProcedure

theorem facility_land_use_violation_iff (designated changedUse followedLegalProcedure : Bool) :
    facilityLandUseComplies designated changedUse followedLegalProcedure = false ↔
      designated = true ∧ changedUse = true ∧ followedLegalProcedure = false := by
  cases designated <;> cases changedUse <;> cases followedLegalProcedure <;> decide

example : facilityLandUseComplies true true true = true := rfl
example : facilityLandUseComplies true true false = false := rfl
example : facilityLandUseComplies true false false = true := rfl
```

</details>

> 第三十四条　居民、单位装饰装修房屋产生的建筑垃圾，应当在生活垃圾分类投放管理责任人指定的地点临时堆放，不得混入生活垃圾投放。

[第 34 条 · 装修建筑垃圾投放 · 查看 Lean 形式化](杭州市生活垃圾管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装修建筑垃圾投放。装修产生的建筑垃圾须在指定地点临时堆放，并与生活垃圾分开投放 -/
def renovationWasteComplies
    (temporarilyStoredAtDesignatedSite mixedWithDomesticWaste : Bool) : Bool :=
  temporarilyStoredAtDesignatedSite && !mixedWithDomesticWaste

theorem mixed_renovation_waste_fails (temporarilyStoredAtDesignatedSite : Bool) :
    renovationWasteComplies temporarilyStoredAtDesignatedSite true = false := by
  cases temporarilyStoredAtDesignatedSite <;> rfl

example : renovationWasteComplies true false = true := rfl
example : renovationWasteComplies true true = false := rfl
example : renovationWasteComplies false false = false := rfl
```

</details>

### [杭州市生活饮用水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53)

索引公布日 2026-10-13，施行日 2026-10-13。

> 第二条　本条例适用于杭州市行政区域内生活饮用水水源的保护工作。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](杭州市生活饮用水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。适用于杭州市行政区域内生活饮用水水源的保护工作。 -/
abbrev article2Applies (withinHangzhou drinkingWaterSourceProtection : Bool) : Prop :=
  withinHangzhou = true ∧ drinkingWaterSourceProtection = true

theorem article2_scope_conditions {withinHangzhou drinkingWaterSourceProtection : Bool}
    (h : article2Applies withinHangzhou drinkingWaterSourceProtection) :
    withinHangzhou = true ∧ drinkingWaterSourceProtection = true := h

example : article2Applies true true := by decide
example : ¬ article2Applies false true := by decide
example : ¬ article2Applies true false := by decide
```

</details>

> 第三条　本条例所称的生活饮用水水源（以下简称饮用水源），是指在本市行政区域内集中式供水的江河、湖泊、溪潭、水库、涵渠等生活饮用水地表水水源和地下水水源。
> 本条例所称集中式供水，是指自来水供水企业以公共供水系统向居（村）民提供生活饮用水和用水单位以其自行建设的供水系统向本单位提供生活饮用水的供水方式。

[第 3 条 · 生活饮用水水源和集中式供水的定义 · 查看 Lean 形式化](杭州市生活饮用水源保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活饮用水水源和集中式供水的定义。市内的生活饮用地表水、地下水水源须用于集中式供水。集中式供水可以是供水企业经公共系统向居（村）民供水，也可以是用水单位经自建系统向本单位供水。 -/
inductive Article3SupplyRoute where
  | enterpriseViaPublicSystemToResidents
  | organizationViaOwnSystemToItself
  | other

inductive Article3SourceKind where
  | domesticDrinkingSurfaceWater
  | domesticDrinkingGroundwater
  | other

def article3IsCentralSupply : Article3SupplyRoute → Bool
  | .enterpriseViaPublicSystemToResidents => true
  | .organizationViaOwnSystemToItself => true
  | .other => false

def article3IsDrinkingSource (withinHangzhou : Bool) (route : Article3SupplyRoute) :
    Article3SourceKind → Bool
  | .domesticDrinkingSurfaceWater | .domesticDrinkingGroundwater =>
      withinHangzhou && article3IsCentralSupply route
  | .other => false

theorem article3_central_supply_routes :
    article3IsCentralSupply .enterpriseViaPublicSystemToResidents = true ∧
    article3IsCentralSupply .organizationViaOwnSystemToItself = true ∧
    article3IsCentralSupply .other = false := by decide

example :
    article3IsDrinkingSource true .enterpriseViaPublicSystemToResidents
      .domesticDrinkingSurfaceWater = true := rfl
example :
    article3IsDrinkingSource true .organizationViaOwnSystemToItself
      .domesticDrinkingGroundwater = true := rfl
example :
    article3IsDrinkingSource true .other .domesticDrinkingGroundwater = false := rfl
```

</details>

### [杭州市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8)

索引公布日 2019-12-18，施行日 2020-05-01。

> 第十七条　电梯安装、改造、重大修理完成并经监督检验合格，电梯施工单位将钥匙、相关技术资料和文件等移交给电梯所有权人，即为交付使用。电梯施工单位应当在交付使用前采取措施防止电梯被他人使用。

[第 17 条 · 电梯安装、改造、重大修理后的交付使用认定 · 查看 Lean 形式化](杭州市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯安装、改造、重大修理后的交付使用认定。施工完成且监督检验合格，施工单位将钥匙、相关技术资料和文件等移交所有权人，即为交付使用 -/
structure ElevatorDelivery where
  workCompleted : Prop
  supervisionInspectionPassed : Prop
  handoverByContractorToOwnerCompleted : Prop

def deliveredForUse (delivery : ElevatorDelivery) : Prop :=
  delivery.workCompleted ∧ delivery.supervisionInspectionPassed ∧
    delivery.handoverByContractorToOwnerCompleted

theorem deliveryRequiresInspectionAndTransfer
    (delivery : ElevatorDelivery) (h : deliveredForUse delivery) :
    delivery.supervisionInspectionPassed ∧ delivery.handoverByContractorToOwnerCompleted :=
  h.2

example : deliveredForUse ⟨True, True, True⟩ :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ deliveredForUse ⟨True, False, True⟩ := by
  intro h
  exact h.2.1
```

</details>

> 第二十三条　经业主大会决定，利用住宅小区电梯投放商业广告的收入可以优先用于电梯维护保养和修理。

[第 23 条 · 住宅小区电梯商业广告收入的优先用途 · 查看 Lean 形式化](杭州市电梯安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区电梯商业广告收入的优先用途。住宅小区电梯商业广告收入经业主大会决定，可以优先用于电梯维护保养和修理 -/
structure ElevatorRevenueUse where
  revenueFromResidentialElevatorCommercialAds : Prop
  ownersAssemblyDecided : Prop
  proposedUseForElevatorMaintenanceAndRepair : Prop

def eligibleForElevatorRevenuePriority (use : ElevatorRevenueUse) : Prop :=
  use.revenueFromResidentialElevatorCommercialAds ∧ use.ownersAssemblyDecided ∧
    use.proposedUseForElevatorMaintenanceAndRepair

theorem priorityUseConditions (use : ElevatorRevenueUse) :
    eligibleForElevatorRevenuePriority use ↔
      use.revenueFromResidentialElevatorCommercialAds ∧
      (use.proposedUseForElevatorMaintenanceAndRepair ∧ use.ownersAssemblyDecided) := by
  constructor
  · rintro ⟨source, decision, purpose⟩
    exact ⟨source, purpose, decision⟩
  · rintro ⟨source, purpose, decision⟩
    exact ⟨source, decision, purpose⟩

example : eligibleForElevatorRevenuePriority ⟨True, True, True⟩ :=
  ⟨True.intro, True.intro, True.intro⟩

example : ¬ eligibleForElevatorRevenuePriority ⟨False, True, True⟩ :=
  fun eligible => eligible.1

example : ¬ eligibleForElevatorRevenuePriority ⟨True, False, True⟩ :=
  fun eligible => eligible.2.1

example : ¬ eligibleForElevatorRevenuePriority ⟨True, True, False⟩ :=
  fun eligible => eligible.2.2
```

</details>

### [杭州市矛盾纠纷预防和多元化解条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835)

索引公布日 2024-10-09，施行日 2024-12-01。

> 第三十二条　本市推动人民法院依法对适宜调解的矛盾纠纷，在立案前引导当事人通过人民调解、律师调解、商事调解等先行调解；当事人不同意调解或者经调解未达成协议的，人民法院对符合立案条件的应当及时立案。

[第 32 条 · 第三十二条法院及时立案要求 · 查看 Lean 形式化](杭州市矛盾纠纷预防和多元化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条法院及时立案要求。对符合立案条件的纠纷，当事人不同意调解或者经调解未达成协议时，触发及时立案要求。 -/
def timelyFilingRequired
    (filingConditionsMet mediationRefused mediatedWithoutAgreement : Bool) : Bool :=
  filingConditionsMet && (mediationRefused || mediatedWithoutAgreement)

theorem eitherMediationOutcomeTriggersFiling :
    timelyFilingRequired true true false = true ∧
      timelyFilingRequired true false true = true := by
  decide

example : timelyFilingRequired true false true = true := by decide
example : timelyFilingRequired false true false = false := by decide
example : timelyFilingRequired true false false = false := by decide
```

</details>

> 第三十七条　和解协议、调解协议不得违反法律、法规规定，不得违背公序良俗，不得损害国家利益、社会公共利益和他人合法权益。依法达成的和解协议、调解协议，当事人应当自觉履行。调解组织应当引导、督促当事人履行约定的义务。

[第 37 条 · 第三十七条第一句 · 查看 Lean 形式化](杭州市矛盾纠纷预防和多元化解条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十七条第一句。和解协议和调解协议须同时满足法律法规、公序良俗和三类受保护利益的消极要求。 -/
def satisfiesAgreementRestrictions
    (violatesLaw violatesPublicOrder harmsStateInterests harmsPublicInterests
      harmsThirdPartyRights : Bool) : Bool :=
  !violatesLaw && !violatesPublicOrder && !harmsStateInterests &&
    !harmsPublicInterests && !harmsThirdPartyRights

theorem harmToThirdPartyRightsFailsAgreementCheck :
    satisfiesAgreementRestrictions false false false false true = false := by
  decide

example : satisfiesAgreementRestrictions false false false false false = true := by decide
example : satisfiesAgreementRestrictions false false false true false = false := by decide
```

</details>

### [杭州市知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d)

索引公布日 2024-12-06，施行日 2025-01-01。

> 第七条　国家机关、社会团体、企事业单位应当加强知识产权法律法规、知识的宣传普及，增强全社会保护和促进知识产权的意识，营造尊重知识、崇尚创新、诚信守法、公平竞争的社会环境。

[第 7 条 · 知识产权宣传普及义务 · 查看 Lean 形式化](杭州市知识产权保护和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权宣传普及义务。国家机关、社会团体和企事业单位均应加强知识产权法律法规和知识的宣传普及 -/
inductive OutreachActor
  | stateAgency | socialGroup | enterprise | publicInstitution | individual
  deriving DecidableEq

inductive OutreachTopic
  | intellectualPropertyLaw | intellectualPropertyKnowledge | unrelated
  deriving DecidableEq

def outreachRequired (actor : OutreachActor) (topic : OutreachTopic) : Prop :=
  actor ≠ .individual ∧
    (topic = .intellectualPropertyLaw ∨ topic = .intellectualPropertyKnowledge)

theorem enterprisesAndInstitutionsCoverBothTopics :
    outreachRequired .enterprise .intellectualPropertyLaw ∧
    outreachRequired .enterprise .intellectualPropertyKnowledge ∧
    outreachRequired .publicInstitution .intellectualPropertyLaw ∧
    outreachRequired .publicInstitution .intellectualPropertyKnowledge := by
  unfold outreachRequired
  decide

example : outreachRequired .socialGroup .intellectualPropertyKnowledge := by
  unfold outreachRequired
  decide
example : ¬ outreachRequired .individual .intellectualPropertyLaw := by
  unfold outreachRequired
  decide
```

</details>

> 第二十六条　电子商务平台经营者应当建立知识产权内部管理机制和侵权快速反应机制。在知识产权侵权纠纷中，涉诉知识产权已经被原登记机关宣告无效，但是相关行政诉讼尚未终结的，平台内经营者可以向电子商务平台经营者申请恢复链接或者服务，电子商务平台经营者审核后认为可以恢复链接或者服务的，可以要求平台内经营者提供担保，提供担保的金额应当综合考虑恢复链接或者服务可能给权利人造成的损失或者平台内经营者可得利益等因素。

[第 26 条 · 电子商务平台恢复链接或服务的担保 · 查看 Lean 形式化](杭州市知识产权保护和促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子商务平台恢复链接或服务的担保。涉诉知识产权由原登记机关宣告无效且相关行政诉讼尚未终结，平台内经营者申请恢复并经平台审核认可后，平台可要求担保 -/
def mayRequireRestorationSecurity
    (invalidationByRegistry proceedingPending applicationMade platformApproved : Bool) : Prop :=
  invalidationByRegistry = true ∧ proceedingPending = true ∧
    applicationMade = true ∧ platformApproved = true

theorem finishedProceedingDefeatsSecurityPermission
    {invalidationByRegistry proceedingPending applicationMade platformApproved : Bool}
    (finished : proceedingPending = false) :
    ¬ mayRequireRestorationSecurity invalidationByRegistry proceedingPending applicationMade platformApproved := by
  intro permission
  have pending := permission.2.1
  rw [finished] at pending
  contradiction

example : mayRequireRestorationSecurity true true true true := by
  unfold mayRequireRestorationSecurity
  decide
example : ¬ mayRequireRestorationSecurity true true true false := by
  unfold mayRequireRestorationSecurity
  decide
```

</details>

### [杭州市社会信用条例](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f)

索引公布日 2022-06-06，施行日 2022-07-01。

> 第十四条　认定失信行为应当以下列具有法律效力的文书为依据：
> （一）生效的司法裁判文书、仲裁文书；
> （二）生效的行政处罚、行政裁决等行政行为决定文书；
> （三）法律、法规或者国家有关规定可以作为失信行为认定依据的其他文书。
> 对受自然灾害或者疫情等不可抗力影响导致的违法违约行为以及非主观故意、轻微违法违约行为是否属于失信行为，应当宽容、审慎进行认定、记录。

[第 14 条 · 失信行为认定的文书依据 · 查看 Lean 形式化](杭州市社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失信行为认定的文书依据。认定依据须为具有法律效力的司法裁判、仲裁、行政行为决定或者依规定可用的其他文书 -/
inductive CreditFindingDocument where
  | judicialDecision | arbitrationDecision | administrativeDecision
  | other (authorizedByRule : Bool)

def maySupportCreditFinding (document : CreditFindingDocument) (legallyEffective : Bool) :
    Bool :=
  legallyEffective && (match document with
    | .judicialDecision | .arbitrationDecision | .administrativeDecision => true
    | .other authorizedByRule => authorizedByRule)

theorem ineffectiveDocumentCannotSupportFinding (document : CreditFindingDocument) :
    maySupportCreditFinding document false = false := rfl

example : maySupportCreditFinding .arbitrationDecision true = true := by decide
example : maySupportCreditFinding (.other false) true = false := by decide
```

</details>

> 第十九条　社会信用主管部门会同行业领域信用管理部门每年度编制社会信用信息政务应用清单，并向社会公布。
> 社会信用主管部门、行业领域信用管理部门应当按照政务应用清单，在政府采购、招标投标、行政审批、市场准入、资质审核等事项中，依法查询使用社会信用信息或者信用报告。

[第 19 条 · 清单事项中的信用信息政务应用 · 查看 Lean 形式化](杭州市社会信用条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清单事项中的信用信息政务应用。社会信用主管部门及行业领域信用管理部门查询使用社会信用信息或信用报告时须符合清单且依法进行 -/
inductive CreditUseAuthority where
  | generalCredit | sectorCredit | other

def coveredCreditUse (authority : CreditUseAuthority) (onList lawful : Bool) : Bool :=
  match authority with
  | .generalCredit | .sectorCredit => onList && lawful
  | .other => false

theorem listedUseRequiresLawfulness (authority : CreditUseAuthority) :
    coveredCreditUse authority true false = false := by
  cases authority <;> rfl

example : coveredCreditUse .sectorCredit true true = true := by decide
example : coveredCreditUse .generalCredit false true = false := by decide
```

</details>

### [杭州市禁止销售燃放烟花爆竹管理规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d)

索引公布日 2016-08-04。

> 第三条　本市下列区域内禁止销售、燃放烟花爆竹：
> （一）上城区、下城区、江干区、拱墅区、西湖区、滨江区行政区域；
> （二）萧山区、余杭区、富阳区、桐庐县、淳安县、建德市、临安市人民政府在本行政区域内确定的禁止销售、燃放烟花爆竹的区域。

[第 3 条 · 第三条所列行政禁区的认定 · 查看 Lean 形式化](杭州市禁止销售燃放烟花爆竹管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条所列行政禁区的认定。第一项覆盖所列整个行政区域，第二项以所列政府在本行政区域内依法确定的范围为限 -/
inductive ArticleThreeArea where
  | fullyCoveredJurisdiction
  | designationJurisdiction
  | otherJurisdiction

def coveredByArticleThree (area : ArticleThreeArea) (locallyDesignated : Bool) : Bool :=
  match area with
  | .fullyCoveredJurisdiction => true
  | .designationJurisdiction => locallyDesignated
  | .otherJurisdiction => false

theorem designationRequiredInListedJurisdiction (locallyDesignated : Bool) :
    coveredByArticleThree .designationJurisdiction locallyDesignated = true ↔
      locallyDesignated = true := by
  rfl

example : coveredByArticleThree .fullyCoveredJurisdiction false = true := rfl
example : coveredByArticleThree .designationJurisdiction true = true := rfl
example : coveredByArticleThree .designationJurisdiction false = false := rfl
example : coveredByArticleThree .otherJurisdiction true = false := rfl
```

</details>

> 第四条　禁止在本规定第三条规定区域外的下列地点及其五十米距离范围内燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位、文物保护点、历史文化街区、历史建筑保护范围；
> （三）易燃易爆物品生产、经营、储存单位；
> （四）军事设施所在地；
> （五）山林等重点防火区；
> （六）医疗机构、幼儿园、学校、养老机构、宗教活动场所；
> （七）输变电设施安全保护区内；
> （八）车站、码头、机场等交通枢纽，轨道交通以及铁路线路安全保护区内；
> （九）商品交易市场、建筑工地；
> （十）住宅小区、高层建筑、地下建筑；
> （十一）其他消防安全重点单位。

[第 4 条 · 适用范围和距离阈值 · 查看 Lean 形式化](杭州市禁止销售燃放烟花爆竹管理规定.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围和距离阈值。第三条区域外法定地点及距离该地点不超过50米的范围属于本条禁放范围。 -/
def withinArticleFourArea4 (outsideArticleThree listedSite : Bool) (distanceMeters : Nat) : Bool :=
  outsideArticleThree && listedSite && decide (distanceMeters ≤ 50)

theorem fiftyMeterBoundary4 : withinArticleFourArea4 true true 50 = true := by decide
example : withinArticleFourArea4 true true 0 = true := by decide
example : withinArticleFourArea4 true true 51 = false := by decide
example : withinArticleFourArea4 false true 50 = false := by decide
```

</details>

> 第六条　本市各级人民政府及其派出机构，基层群众性自治组织、社会团体、学校、企业事业单位，应当在本地区、本单位开展烟花爆竹管理的宣传教育活动。
> 广播、电视、报刊、网络等新闻媒体，应当做好烟花爆竹管理的宣传工作。

[第 6 条 · 两款列举主体的宣传教育与媒体宣传义务 · 查看 Lean 形式化](杭州市禁止销售燃放烟花爆竹管理规定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款列举主体的宣传教育与媒体宣传义务。本市第一款所列主体承担本地区或本单位宣传教育义务，新闻媒体承担宣传义务 -/
def publicityDuties (inCity listedOrganization newsMedia : Bool) : Bool × Bool :=
  (inCity && listedOrganization, newsMedia)

theorem bothPublicityDutiesApply (inCity listedOrganization newsMedia : Bool) :
    publicityDuties inCity listedOrganization newsMedia = (true, true) ↔
      (inCity = true ∧ listedOrganization = true) ∧ newsMedia = true := by
  cases inCity <;> cases listedOrganization <;> cases newsMedia <;> decide

example : publicityDuties true true false = (true, false) := rfl
example : publicityDuties true false true = (false, true) := rfl
example : publicityDuties false true false = (false, false) := rfl
```

</details>

### [杭州市科学技术普及条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b)

索引公布日 2015-04-16。

> 第十六条　省级以上高新技术产业开发区应当开办集中展示高新技术产品、向社会公众开放的展馆。

[第 16 条 · 省级以上高新技术产业开发区展馆 · 查看 Lean 形式化](杭州市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级以上高新技术产业开发区展馆。省级以上高新技术产业开发区须开办展馆，集中展示高新技术产品并向公众开放 -/
def exhibitionDutyMet (provincialOrHigher hasHall showcases publicAccess : Bool) : Bool :=
  !provincialOrHigher || (hasHall && showcases && publicAccess)

theorem public_access_required (hasHall showcases : Bool) :
    exhibitionDutyMet true hasHall showcases false = false := by
  simp [exhibitionDutyMet]

example : exhibitionDutyMet true true true true = true := rfl
example : exhibitionDutyMet true false true true = false := rfl
```

</details>

> 第二十三条　高等院校、科学研究和技术开发机构、自然科学和社会科学类社会团体应当根据自身条件面向公众开展科普活动，鼓励本单位科技工作者和教师参与社会科普活动。有条件的，还应当向公众开放实验室、陈列室和其他科普场地、设施。
> 科技工作者和教师应当发挥自身优势和专长，参与和支持科普活动。

[第 23 条 · 第一款的公众科普及开放义务 · 查看 Lean 形式化](杭州市科学技术普及条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的公众科普及开放义务。所列单位应依自身条件面向公众开展科普活动，鼓励科技工作者和教师参与社会科普；具备开放条件时还应开放相应科普场地设施 -/
def institutionDutiesMet (activities encourages canOpen opens : Bool) : Bool :=
  activities && encourages && (!canOpen || opens)

theorem conditional_public_opening_required (activities encourages : Bool) :
    institutionDutiesMet activities encourages true false = false := by
  simp [institutionDutiesMet]

example : institutionDutiesMet true true false false = true := rfl
example : institutionDutiesMet true true true false = false := rfl
```

</details>

### [杭州市科学技术进步条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707)

索引公布日 2011-12-07。

> 第三条　本市实施科教兴市战略、知识产权战略和人才强市战略，坚持自主创新、重点跨越、支撑发展、引领未来的科学技术工作指导方针，深化科学技术体制改革，提高自主创新能力，优先发展科学技术，打造\"天堂硅谷\"，建设创新型城市。

[第 3 条 · 战略和工作方针节选 · 查看 Lean 形式化](杭州市科学技术进步条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 战略和工作方针节选。市级科技工作实施科教、知识产权和人才战略，坚持自主创新并优先发展科学技术。 -/
def scienceStrategy3 (educationScience intellectualProperty talent indigenousInnovation technologyPriority : Bool) : Bool := educationScience && intellectualProperty && talent && indigenousInnovation && technologyPriority
theorem scienceStrategy3Positive : scienceStrategy3 true true true true true = true := rfl
example : scienceStrategy3 true true true true true = true := rfl
example : scienceStrategy3 true false true true true = false := rfl
```

</details>

> 第四条　市和区、县（市）人民政府科学技术行政部门（以下简称科技行政部门）具体负责科学技术进步工作的统筹协调、指导和监督管理；其他有关部门按照职责分工负责有关的科学技术进步工作。
> 市和区、县（市）科学技术协会（以下简称科协）协助科技行政部门共同推进本市的科学技术进步工作。

[第 4 条 · 第一款和第二款，科技进步工作的机构职责 · 查看 Lean 形式化](杭州市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款和第二款，科技进步工作的机构职责。市和区、县（市）科技行政部门具体负责统筹协调、指导和监督管理；其他有关部门按职责分工负责有关工作；市和区、县（市）科协协助科技行政部门推进科技进步。 -/
inductive ScienceAuthorityLevel where
  | city
  | districtOrCounty

inductive ScienceProgressInstitution where
  | administrativeDepartment (level : ScienceAuthorityLevel)
  | otherRelevantDepartment
  | scienceAssociation (level : ScienceAuthorityLevel)

inductive ScienceProgressDuty where
  | coordination
  | guidance
  | supervisionAndManagement
  | assignedRelatedWork
  | assistAdministrativeDepartment

/-- Whether this article expressly assigns the role for the given institution and work. -/
def scienceProgressDutyAssigned :
    ScienceProgressInstitution → ScienceProgressDuty → Bool → Prop
  | .administrativeDepartment _, .coordination, _ => True
  | .administrativeDepartment _, .guidance, _ => True
  | .administrativeDepartment _, .supervisionAndManagement, _ => True
  | .otherRelevantDepartment, .assignedRelatedWork, withinDivision =>
      withinDivision = true
  | .scienceAssociation _, .assistAdministrativeDepartment, _ => True
  | _, _, _ => False

theorem article4ScienceProgressRoleAssignments (level : ScienceAuthorityLevel)
    (withinDivision : Bool) :
    scienceProgressDutyAssigned (.administrativeDepartment level) .coordination withinDivision ∧
    scienceProgressDutyAssigned (.administrativeDepartment level) .guidance withinDivision ∧
    scienceProgressDutyAssigned (.administrativeDepartment level) .supervisionAndManagement withinDivision ∧
    (scienceProgressDutyAssigned .otherRelevantDepartment .assignedRelatedWork withinDivision ↔
      withinDivision = true) ∧
    scienceProgressDutyAssigned (.scienceAssociation level) .assistAdministrativeDepartment withinDivision := by
  simp [scienceProgressDutyAssigned]

example : scienceProgressDutyAssigned (.administrativeDepartment .city) .coordination false := by
  simp [scienceProgressDutyAssigned]

example : scienceProgressDutyAssigned (.administrativeDepartment .districtOrCounty)
    .supervisionAndManagement false := by
  simp [scienceProgressDutyAssigned]

example : scienceProgressDutyAssigned .otherRelevantDepartment .assignedRelatedWork true := by
  simp [scienceProgressDutyAssigned]

example : ¬ scienceProgressDutyAssigned .otherRelevantDepartment .assignedRelatedWork false := by
  simp [scienceProgressDutyAssigned]

example : ¬ scienceProgressDutyAssigned .otherRelevantDepartment .guidance true := by
  simp [scienceProgressDutyAssigned]

example : scienceProgressDutyAssigned (.scienceAssociation .city) .assistAdministrativeDepartment false := by
  simp [scienceProgressDutyAssigned]

example : ¬ scienceProgressDutyAssigned (.scienceAssociation .districtOrCounty) .coordination true := by
  simp [scienceProgressDutyAssigned]

example : ¬ scienceProgressDutyAssigned (.administrativeDepartment .city)
    .assistAdministrativeDepartment true := by
  simp [scienceProgressDutyAssigned]
```

</details>

> 第三十五条　对在县以下基层从事农业科技工作的科学技术人员，按照有关规定享受浮动一级薪级工资的待遇，对其中从事农业技术工作累计三十年以上的，退休后其退休费按照基本工资的百分之百计发。对在农业技术开发与推广中作出显著成绩的科学技术人员，应当根据其工作实绩，在职称评聘等方面给予优先考虑。

[第 35 条 · 首句退休费按基本工资百分之百计发条件 · 查看 Lean 形式化](杭州市科学技术进步条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句退休费按基本工资百分之百计发条件。在县以下基层从事农业科技工作的科技人员，累计从事农业技术工作满三十年的，退休后退休费按基本工资百分之百计发。 -/
def qualifiesForFullAgriculturalRetirementPay (isGrassrootsScienceWorker isRetired : Bool)
    (agriculturalTechnologyYears : Nat) : Prop :=
  isGrassrootsScienceWorker = true ∧ isRetired = true ∧ 30 ≤ agriculturalTechnologyYears

theorem agriculturalRetirementFullPayThreshold (agriculturalTechnologyYears : Nat) :
    qualifiesForFullAgriculturalRetirementPay true true agriculturalTechnologyYears ↔
      30 ≤ agriculturalTechnologyYears := by
  simp [qualifiesForFullAgriculturalRetirementPay]

example : qualifiesForFullAgriculturalRetirementPay true true 30 := by
  simp [qualifiesForFullAgriculturalRetirementPay]

example : ¬ qualifiesForFullAgriculturalRetirementPay true true 29 := by
  simp [qualifiesForFullAgriculturalRetirementPay]

example : ¬ qualifiesForFullAgriculturalRetirementPay true false 30 := by
  simp [qualifiesForFullAgriculturalRetirementPay]
```

</details>

### [杭州市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d)

索引公布日 2016-04-12。

> 第三十一条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公厅应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发给常务委员会组成人员。

[第 31 条 · 常务委员会组成人员收件期限 · 查看 Lean 形式化](杭州市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会组成人员收件期限。法规案列入会议议程且无特殊情况时，应至少提前五日发给组成人员草案和有关材料 -/
def meetsDraftCirculationDeadline (onAgenda exceptionalCase : Bool)
    (circulationDay meetingDay : Nat) : Prop :=
  onAgenda = true → exceptionalCase = false → circulationDay + 5 ≤ meetingDay

theorem fourDaysNoticeFailsOrdinaryDeadline (circulationDay : Nat) :
    ¬ meetsDraftCirculationDeadline true false circulationDay (circulationDay + 4) := by
  intro complies
  have tooLate := complies rfl rfl
  omega

example : meetsDraftCirculationDeadline true false 10 15 := by
  intro _ _
  decide

example : ¬ meetsDraftCirculationDeadline true false 10 14 :=
  fourDaysNoticeFailsOrdinaryDeadline 10

example : meetsDraftCirculationDeadline true true 10 14 := by
  intro _ ordinary
  contradiction
```

</details>

> 第三十三条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 33 条 · 第一款的一次审议适用条件 · 查看 Lean 形式化](杭州市立法条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的一次审议适用条件。事项较单一或仅作部分修改，还须各方面意见较一致，并经主任会议决定 -/
def singleReadingEligible
    (simpleMatter partialAmendment broadAgreement directorsDecision : Bool) : Bool :=
  (simpleMatter || partialAmendment) && broadAgreement && directorsDecision

theorem singleReadingAlternativeSubjectConditions (simpleMatter partialAmendment : Bool) :
    singleReadingEligible simpleMatter partialAmendment true true =
      (simpleMatter || partialAmendment) := by
  cases simpleMatter <;> cases partialAmendment <;> rfl

example : singleReadingEligible true false true true = true := by decide
example : singleReadingEligible false true true true = true := by decide
example : singleReadingEligible true true false true = false := by decide
example : singleReadingEligible true true true false = false := by decide
example : singleReadingEligible false false true true = false := by decide
```

</details>

### [杭州市第二水源千岛湖配水供水工程管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba)

索引公布日 2019-06-14，施行日 2019-06-14。

> 第十八条　市水行政、建设、城市供水等部门应当按照职责分工对千岛湖配水供水工程施工质量和施工安全进行监督检查，发现存在工程质量问题或者安全隐患的，应当责令建设管理单位整改。

[第 18 条 · 主管部门责令建设管理单位整改 · 查看 Lean 形式化](杭州市第二水源千岛湖配水供水工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门责令建设管理单位整改。按分工监督检查时，发现质量问题或安全隐患任一情形即应责令整改 -/
def correctionOrderRequired (qualityIssueFound safetyHazardFound : Bool) : Bool :=
  qualityIssueFound || safetyHazardFound

theorem hazardAloneTriggersCorrection :
    correctionOrderRequired false true = true := by
  decide

example : correctionOrderRequired true false = true := by decide
example : correctionOrderRequired false false = false := by decide
```

</details>

> 第二十一条　千岛湖配水工程的保护范围为从工程管理范围边线向外延伸二百米以内的区域。其中，隧洞、管道、倒虹吸等地下输水工程的保护范围为工程上方地面以及从其边线向外延伸二百米以内的区域；检修交通隧洞进口、交通道路、检修排水管渠等其他工程设施的保护范围为从管理范围边线向外延伸五十米以内的区域。

[第 21 条 · 千岛湖配水工程法定管理区边界 · 查看 Lean 形式化](杭州市第二水源千岛湖配水供水工程管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 千岛湖配水工程法定管理区边界。常规配水工程及地下输水工程适用二百米边界，条列其他工程设施适用五十米边界 -/
def qiandaoWaterProtectionExtent (otherListedFacility : Bool) (metersOutsideBoundary : Nat) : Bool :=
  decide (metersOutsideBoundary ≤ if otherListedFacility then 50 else 200)

theorem qiandaoWaterProtectionBoundary :
    qiandaoWaterProtectionExtent true 50 = true ∧ qiandaoWaterProtectionExtent true 51 = false ∧
    qiandaoWaterProtectionExtent false 200 = true ∧ qiandaoWaterProtectionExtent false 201 = false := by decide

example : qiandaoWaterProtectionExtent false 199 = true := by decide
example : qiandaoWaterProtectionExtent true 199 = false := by decide
```

</details>

> 第二十三条　千岛湖配水工程建设管理单位应当在千岛湖配水工程管理和保护范围边界埋设界桩，设立保护标志；在千岛湖配水供水工程经过的路口、村庄、城镇等重要地段设立安全警示标志。

[第 23 条 · 管理和保护范围边界及沿线重要地段的标志要求 · 查看 Lean 形式化](杭州市第二水源千岛湖配水供水工程管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理和保护范围边界及沿线重要地段的标志要求。边界须同时具备界桩和保护标志，沿线重要地段须具备安全警示标志 -/
def markerRequirementsMet
    (atBoundary atImportantSite boundaryStake protectionSign warningSign : Bool) : Bool :=
  (!atBoundary || (boundaryStake && protectionSign)) &&
    (!atImportantSite || warningSign)

theorem bothLocationsRequireAllMarkers
    (boundaryStake protectionSign warningSign : Bool) :
    markerRequirementsMet true true boundaryStake protectionSign warningSign =
      ((boundaryStake && protectionSign) && warningSign) := by
  rfl

example : markerRequirementsMet true false true true false = true := by decide
example : markerRequirementsMet true true true true false = false := by decide
example : markerRequirementsMet false true false false true = true := by decide
```

</details>

### [杭州市精神卫生条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61)

索引公布日 2016-10-20。

> 第六条　精神障碍患者病愈后，在入学、考试、就业等方面依法享有与其他公民平等的权利。
> 精神障碍患者病愈后，在劳动关系存续期间或者聘用合同期内，其所在单位应当为其安排适当的工种和岗位，在待遇和福利等方面不得歧视。
> 有劳动能力的精神障碍患者病愈后有权参加各种形式的职业技能培训，提高就业能力。公共职业介绍机构、残疾人联合会应当为其提供就业培训和推荐就业服务。

[第 6 条 · 病愈人员的岗位安排和待遇保障 · 查看 Lean 形式化](杭州市精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病愈人员的岗位安排和待遇保障。病愈后仍处于劳动关系存续期间或者聘用合同期内的，所在单位须安排适当工种和岗位，待遇福利不得歧视 -/
def workplaceDutiesApply (recovered employmentContinues appointmentActive : Bool) : Bool :=
  recovered && (employmentContinues || appointmentActive)

theorem activeAppointmentAfterRecovery (employmentContinues : Bool) :
    workplaceDutiesApply true employmentContinues true = true := by
  cases employmentContinues <;> decide

example : workplaceDutiesApply true true false = true := by decide
example : workplaceDutiesApply false true true = false ∧
    workplaceDutiesApply true false false = false := by decide
```

</details>

> 第二十九条　住院治疗的精神障碍患者的通信、受探视权利受法律保护。因病情或者治疗需要有必要对其通信、受探视的权利加以限制时，精神科执业医师应当征得精神障碍患者或者其监护人的同意，并记入病历。

[第 29 条 · 住院人员通信和探视权利的限制程序 · 查看 Lean 形式化](杭州市精神卫生条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住院人员通信和探视权利的限制程序。在本条所述确有必要限制的前提下，应取得本人或监护人同意并记入病历 -/
def restrictionProcedureMet (patientConsents guardianConsents recorded : Bool) : Bool :=
  (patientConsents || guardianConsents) && recorded

theorem noConsentFailsRestrictionProcedure (recorded : Bool) :
    restrictionProcedureMet false false recorded = false := by
  cases recorded <;> decide

example : restrictionProcedureMet false true true = true := by decide
example : restrictionProcedureMet true false false = false ∧
    restrictionProcedureMet false false true = false := by decide
```

</details>

### [杭州市绩效管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff)

索引公布日 2015-10-14。

> 第十九条　绩效管理机构、绩效管理相关部门、绩效责任单位应当针对绩效管理中的突出问题，系统分析，研究对策，改进工作，提升绩效管理水平，必要时应当邀请有关专家、利害关系人参加。

[第 19 条 · 突出问题分析与受邀参与 · 查看 Lean 形式化](杭州市绩效管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出问题分析与受邀参与。三类绩效管理主体针对突出问题开展分析、研究和改进，必要时还应邀请专家、利害关系人 -/
def mustInviteForPerformanceReview
    (coveredBody prominentProblem invitationNecessary : Bool) : Bool :=
  coveredBody && prominentProblem && invitationNecessary

theorem neededInvitationFollowsFromProminentProblem (coveredBody : Bool) :
    mustInviteForPerformanceReview coveredBody true true = coveredBody := by
  cases coveredBody <;> rfl

example : mustInviteForPerformanceReview true true true = true := rfl
example : mustInviteForPerformanceReview true true false = false := rfl
```

</details>

> 第二十七条　绩效管理机构每年度组织市和区、县（市）领导人员对本级绩效责任单位的总体工作情况进行满意度评价。

[第 27 条 · 全文 · 查看 Lean 形式化](杭州市绩效管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。绩效机构每年组织相应领导对本级责任单位整体工作满意度评价。 -/
def annualSatisfactionReview27 (performanceAgency annualReview municipalOrCountyLeadership ownLevelAccountableUnit : Bool) : Bool := performanceAgency && annualReview && municipalOrCountyLeadership && ownLevelAccountableUnit
theorem annualSatisfactionReview27Positive : annualSatisfactionReview27 true true true true = true := rfl
example : annualSatisfactionReview27 true true true true = true := rfl
example : annualSatisfactionReview27 true true false true = false := rfl
```

</details>

> 第三十二条　绩效评估结果作为政策调整、预算管理、编制管理、奖励惩戒、领导人员职务升降任免等方面的重要依据。

[第 32 条 · 全文 · 查看 Lean 形式化](杭州市绩效管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。绩效评估用于政策预算编制、奖惩及任免。 -/
def performanceAssessmentUses32 (assessmentResult policyAdjustment budget staffing rewardDiscipline appointment : Bool) : Bool := assessmentResult && (policyAdjustment || budget || staffing || rewardDiscipline || appointment)
theorem performanceAssessmentUses32Positive : performanceAssessmentUses32 true false false false false true = true := rfl
example : performanceAssessmentUses32 true false false false false true = true := rfl
example : performanceAssessmentUses32 false false false false false true = false := rfl
```

</details>

> 第三十四条　对绩效评估结果不合格的单位给予通报批评，对直接负责的主管人员和其他直接责任人员，取消当年或者次年度评优评先资格。
> 对连续两年绩效评估结果不合格的单位，除按照第一款规定处理外，对直接负责的主管人员和其他直接责任人员一年内不得晋升职务。
> 对连续三年以上绩效评估结果不合格的单位，除按照第一款、第二款规定处理外，对直接负责的主管人员和其他直接责任人员予以调离岗位、降职、免职、解聘或者辞退。

[第 34 条 · 连续不合格的累加处理 · 查看 Lean 形式化](杭州市绩效管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 连续不合格的累加处理。当年不合格触发通报及责任人员评优资格处理，连续两年起加一年内不得晋升，连续三年以上加岗位或人事处理 -/
def performanceFailureMeasures (consecutiveFailedYears : Nat) : Bool × Bool × Bool :=
  (decide (1 ≤ consecutiveFailedYears), decide (2 ≤ consecutiveFailedYears),
    decide (3 ≤ consecutiveFailedYears))

theorem thirdFailureRetainsEarlierMeasures (years : Nat) (h : 3 ≤ years) :
    performanceFailureMeasures years = (true, true, true) := by
  have first : 1 ≤ years := by omega
  have second : 2 ≤ years := by omega
  simp [performanceFailureMeasures, first, second, h]

example : performanceFailureMeasures 3 = (true, true, true) := rfl
example : performanceFailureMeasures 2 = (true, true, false) := rfl
```

</details>

### [杭州市良渚古城遗址世界文化遗产保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15)

索引公布日 2026-04-02，施行日 2026-06-01。

> 第二条　本条例适用于列入《世界遗产名录》的良渚古城遗址世界文化遗产以及全国重点文物保护单位良渚遗址和鲤鱼山—老虎岭水坝遗址（以下统称良渚古城遗址）的保护、管理、利用和研究、阐释。

[第 2 条 · 条例适用对象与活动 · 查看 Lean 形式化](杭州市良渚古城遗址世界文化遗产保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用对象与活动。适用范围同时取决于对象是否为列明遗产或遗址，以及活动是否为列明用途 -/
inductive HeritageSite where
  | worldHeritage | liangzhuRuins | damRuins | other

inductive HeritageActivity where
  | protection | management | utilization | research | interpretation | other

def heritageScope (site : HeritageSite) (activity : HeritageActivity) : Bool :=
  match site, activity with
  | .other, _ | _, .other => false
  | _, _ => true

theorem heritageScope_iff (site : HeritageSite) (activity : HeritageActivity) :
    heritageScope site activity = true ↔
      site ≠ .other ∧ activity ≠ .other := by
  cases site <;> cases activity <;> simp [heritageScope]

example : heritageScope .damRuins .research = true := by decide
example : heritageScope .liangzhuRuins .other = false := by decide
```

</details>

> 第十七条　在遗产区、缓冲区以及保护范围、建设控制地带内进行建设工程或者爆破、钻探、挖掘等作业，依法需要审批的，建设单位应当同时提交工程设计方案、考古勘探报告和遗产（文物）影响评估等材料，在征求良渚古城遗址保护管理机构意见后，由良渚古城遗址保护管理机构报省文物行政部门，同时抄送市文物行政部门，按照国家有关规定履行报批程序。
> 遗产区内占地面积超过三千平方米的建设项目，由市人民政府提请市人民代表大会常务委员会审议决定。

[第 17 条 · 第二款建设项目审议门槛 · 查看 Lean 形式化](杭州市良渚古城遗址世界文化遗产保护管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款建设项目审议门槛。遗产区内占地超过三千平方米的建设项目由市政府提请市人大常委会审议决定，占地面积以有理数表示，可检验非整数面积 -/
def reviewRequired (inHeritageZone constructionProject : Bool) (area : Rat) : Bool :=
  inHeritageZone && constructionProject && decide (3000 < area)

theorem reviewRequired_iff (z p : Bool) (area : Rat) :
    reviewRequired z p area = true ↔ z = true ∧ p = true ∧ 3000 < area := by
  simp [reviewRequired, and_assoc]

example : reviewRequired true true (6001 / 2) = true := by decide +kernel
example : reviewRequired true true 3000 = false := by decide
example : reviewRequired false true 4000 = false := by decide
```

</details>

### [杭州市萧山湘湖旅游度假区条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472)

索引公布日 2018-10-20，施行日 2019-01-01。

> 第十条　湘湖度假区总体规划应当确定核心保护区、建设控制区和风貌协调区范围，限定土地利用强度和建设规模，协调湘湖度假区保护、建设与城乡发展、居民生活的关系。
> 度假区管委会应当根据经批准的湘湖度假区总体规划，在核心保护区、建设控制区边界设置界桩。

[第 10 条 · 界桩设置 · 查看 Lean 形式化](杭州市萧山湘湖旅游度假区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 界桩设置。应根据经批准的总体规划在核心保护区和建设控制区边界设置界桩 -/
inductive ZoneBoundary where
  | coreProtection | constructionControl | characterCoordination

def markerRequiredByPlan (planApproved : Bool) (boundary : ZoneBoundary) : Bool :=
  planApproved && match boundary with
    | .coreProtection | .constructionControl => true
    | .characterCoordination => false

theorem approved_plan_boundary_markers :
    markerRequiredByPlan true .coreProtection = true ∧
    markerRequiredByPlan true .constructionControl = true := by decide

example : markerRequiredByPlan true .constructionControl = true := by decide
example : markerRequiredByPlan true .characterCoordination = false := by decide
```

</details>

> 第二十五条　在湘湖度假区内从事下列活动，应当依法申请许可，法律、法规另有规定的除外：
> （一）设置城市雕塑；
> （二）进行临时建设；
> （三）设置大中型户外广告固定设施。

[第 25 条 · 度假区内活动的许可申请 · 查看 Lean 形式化](杭州市萧山湘湖旅游度假区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 度假区内活动的许可申请。区内的城市雕塑、临时建设及大中型户外广告固定设施原则上应依法申请许可，法律法规另有规定的除外 -/
inductive ResortActivity where
  | urbanSculpture | temporaryConstruction | largeOrMediumFixedOutdoorAd | other

def applicationRequired (inResort statutoryException : Bool) (activity : ResortActivity) :
    Bool :=
  inResort && !statutoryException && match activity with
    | .urbanSculpture | .temporaryConstruction | .largeOrMediumFixedOutdoorAd => true
    | .other => false

theorem listed_activity_requires_application :
    applicationRequired true false .urbanSculpture = true ∧
    applicationRequired true false .temporaryConstruction = true ∧
    applicationRequired true false .largeOrMediumFixedOutdoorAd = true := by decide

example : applicationRequired true false .urbanSculpture = true := by decide
example : applicationRequired true true .temporaryConstruction = false := by decide
```

</details>

### [杭州市街道居民议事工作规定](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第十二条　街道居民议事会可以就下列事项开展议事协商：
> （一）街道民生实事项目；
> （二）人大街道工委工作计划，街道办事处和区、县（市）人民政府有关部门、司法机关派驻街道工作机构工作计划，街道重大项目计划；
> （三）街道预算草案及预算执行情况、国有资产管理情况、街道重大项目建设情况；
> （四）辖区单位参与街道公共事务的情况；
> （五）依照第十一条的规定征集并列入街道居民议事会会议或者专项议事活动的议题；
> （六）人大街道工委认为需要讨论的其他事项。

[第 12 条 · 第五项的议事协商范围 · 查看 Lean 形式化](杭州市街道居民议事工作规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项的议事协商范围。按第十一条征集的议题须列入会议或者专项议事活动，才满足第五项 -/
def fifthItemTopic (collected meeting special : Bool) : Prop :=
  collected = true ∧ (meeting = true ∨ special = true)

theorem unlistedTopicFailsFifthItem (collected : Bool) :
    ¬ fifthItemTopic collected false false := by
  intro h
  rcases h.2 with meeting | special
  · cases meeting
  · cases special

example : fifthItemTopic true false true := ⟨rfl, Or.inr rfl⟩
example : ¬ fifthItemTopic false true false := by
  intro h
  cases h.1
```

</details>

> 第十八条　街道居民议事会的活动经费，纳入街道预算。
> 街道居民议事会成员出席街道居民议事会会议或者参加专项议事活动，应当安排好本人的生产和工作，所在单位应当予以支持。

[第 18 条 · 第二款的参会和专项活动安排 · 查看 Lean 形式化](杭州市街道居民议事工作规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的参会和专项活动安排。议事会成员参会或者参加专项活动时须安排好生产和工作，其所在单位须予以支持 -/
def participationDutiesMet (meeting special arranged employerSupport : Bool) : Prop :=
  (meeting = true ∨ special = true) → arranged = true ∧ employerSupport = true

theorem specialActivityRequiresEmployerSupport (meeting arranged : Bool) :
    ¬ participationDutiesMet meeting true arranged false := by
  intro h
  have bad := (h (Or.inr rfl)).2
  cases bad

example : participationDutiesMet false true true true := fun _ => ⟨rfl, rfl⟩
example : ¬ participationDutiesMet true false false true := by
  intro h
  have bad := (h (Or.inl rfl)).1
  cases bad
```

</details>

### [杭州市西湖水域保护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1)

索引公布日 2004-06-16。

> 第十二条　禁止在西湖上游溪流两岸10米内设置厕所、粪缸、垃圾箱等污染水体的设施，现有设施应当限期迁移。

[第 12 条 · 西湖上游溪流岸边污染设施 · 查看 Lean 形式化](杭州市西湖水域保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 西湖上游溪流岸边污染设施。距岸十米以内禁止设置污染设施，已存在的同范围设施应限期迁移；模型以厘米计距 -/
def installationProhibited (distanceCm : Nat) (pollutesWater : Bool) : Bool :=
  decide (distanceCm ≤ 1000) && pollutesWater

def relocationRequired (distanceCm : Nat) (pollutesWater alreadyExists : Bool) : Bool :=
  installationProhibited distanceCm pollutesWater && alreadyExists

theorem pollutingFacilityAtBoundary :
    installationProhibited 1000 true = true ∧
      relocationRequired 1000 true true = true := by
  decide

example : relocationRequired 900 true true = true := by decide
example : installationProhibited 1001 true = false := by decide
example : relocationRequired 900 false true = false := by decide
```

</details>

> 第二十一条　西湖内的各种船舶必须接受西湖水域管理机构的日常管理和安全检查。

[第 21 条 · 西湖船舶接受检查义务 · 查看 Lean 形式化](杭州市西湖水域保护管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 西湖船舶接受检查义务。西湖内各类船舶接受水域管理机构日常管理和安全检查 -/
def westLakeVesselManagementDuty (vessel insideWestLake subjectToWestLakeWaterAuthority : Bool) : Bool :=
  vessel && insideWestLake && subjectToWestLakeWaterAuthority

theorem westLakeVesselManagementDutyBoundary :
    westLakeVesselManagementDuty true true true = true ∧ westLakeVesselManagementDuty true true false = false := by decide

example : westLakeVesselManagementDuty true true true = true := by decide
example : westLakeVesselManagementDuty true true false = false := by decide
```

</details>

> 第二十二条　船舶所有权人废弃船舶的，应当向西湖水域管理机构办理船舶注销手续，并在规定的期限内将废弃的船舶运出西湖水面。逾期未运出的，由西湖水域管理机构进行搬运，搬运费由船舶所有权人承担。

[第 22 条 · 弃船逾期的代运及费用 · 查看 Lean 形式化](杭州市西湖水域保护管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 弃船逾期的代运及费用。船舶废弃且逾期未运出时，由管理机构搬运，所有权人承担搬运费 -/
def authorityMustRemove (abandoned deadlinePassed removed : Bool) : Bool :=
  abandoned && deadlinePassed && !removed

def ownerMustPayRemoval (abandoned deadlinePassed removed : Bool) : Bool :=
  abandoned && deadlinePassed && !removed

theorem overdueRemovalAndOwnerCost (abandoned deadlinePassed removed : Bool)
    (hAbandoned : abandoned = true) (hDue : deadlinePassed = true) :
    (authorityMustRemove abandoned deadlinePassed removed = true ∧
      ownerMustPayRemoval abandoned deadlinePassed removed = true) ↔
      removed = false := by
  subst abandoned
  subst deadlinePassed
  cases removed <;> decide

example : ownerMustPayRemoval true true false = true := by decide
example : authorityMustRemove true false false = false := by decide
example : ownerMustPayRemoval true true true = false := by decide
```

</details>

### [杭州市西湖龙井茶保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47)

索引公布日 2021-12-03，施行日 2022-03-01。

> 第十二条　农业农村主管部门负责西湖龙井茶手工炒制技艺的传承和保护，茶叶炒制中心的建设和推广。
> 对长期从事西湖龙井茶传统手工炒制，技艺精湛，在国内外享有较高声誉，并作出较大贡献的技艺人员，可以按照规定认定为“杭州工匠”。

[第 12 条 · 传统手工炒制技艺人员认定 · 查看 Lean 形式化](杭州市西湖龙井茶保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统手工炒制技艺人员认定。抽取长期从事、技艺精湛、享有较高声誉和作出较大贡献四项文本条件 -/
def meetsCraftCriteria (longPractice skilled reputed substantialContribution : Bool) : Bool :=
  longPractice && skilled && reputed && substantialContribution

theorem recognitionRequiresReputation (reputed : Bool) :
    meetsCraftCriteria true true reputed true = reputed := by
  cases reputed <;> decide

example : meetsCraftCriteria true true true true = true := by decide
example : meetsCraftCriteria true true false true = false := by decide
example : meetsCraftCriteria true true true false = false := by decide
```

</details>

> 第三十四条　任何单位或者个人不得伪造、擅自制造西湖龙井专用标识，或者销售伪造、擅自制造的西湖龙井专用标识，或者为伪造、擅自制造西湖龙井专用标识提供便利条件或者其他帮助。

[第 34 条 · 西湖龙井专用标识的禁止行为 · 查看 Lean 形式化](杭州市西湖龙井茶保护管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 西湖龙井专用标识的禁止行为。列举伪造、擅自制造、销售该等标识及为伪造或擅自制造提供帮助 -/
def prohibitedLabelAct (counterfeits makesWithoutAuthorization sellsIllicitLabels aidsIllicitMaking : Bool) :
    Bool :=
  counterfeits || makesWithoutAuthorization || sellsIllicitLabels || aidsIllicitMaking

theorem assistanceAloneIsProhibited : prohibitedLabelAct false false false true = true := by
  decide

example : prohibitedLabelAct false false true false = true := by decide
example : prohibitedLabelAct false false false false = false := by decide
```

</details>

### [杭州市西湖龙井茶基地保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3)

索引公布日 2010-12-31。

> 第九条　符合本条例第八条　规定征收西湖龙井茶基地的，必须在规划定点前征求市农业行政主管部门意见，一级保护区还应征求杭州西湖风景名胜区管理委员会意见，二级保护区征求西湖区人民政府意见，并报市人民政府审查同意后，依法办理有关报批手续。

[第 9 条 · 茶基地征收的前置程序 · 查看 Lean 形式化](杭州市西湖龙井茶基地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 茶基地征收的前置程序。在征收符合第八条的前提下，核查规划定点前征求市农业主管部门与对应保护区机关意见，以及报批前取得市人民政府审查同意 -/
inductive TeaZone where
  | first
  | second

structure RequisitionProcedure where
  zone : TeaZone
  agricultureConsultedBeforeSiting : Bool
  scenicCommitteeConsultedBeforeSiting : Bool
  districtConsultedBeforeSiting : Bool
  cityApprovedBeforeFiling : Bool

def requisitionProcedureSatisfied (x : RequisitionProcedure) : Bool :=
  let zoneConsulted := match x.zone with
    | .first => x.scenicCommitteeConsultedBeforeSiting
    | .second => x.districtConsultedBeforeSiting
  x.agricultureConsultedBeforeSiting && zoneConsulted && x.cityApprovedBeforeFiling

theorem districtOpinionCannotReplaceScenicCommittee
    (agriculture district city : Bool) :
    requisitionProcedureSatisfied ⟨.first, agriculture, false, district, city⟩ = false := by
  simp [requisitionProcedureSatisfied]

example : requisitionProcedureSatisfied ⟨.second, true, false, true, true⟩ = true := by decide
example : requisitionProcedureSatisfied ⟨.first, true, false, true, true⟩ = false := by decide
```

</details>

> 第十条　征收西湖龙井茶基地和西湖龙井茶后备基地，用于非农业建设的，用地单位必须缴纳每亩不少于三万元的西湖龙井茶基地保护费，具体标准由市人民政府确定。
> 西湖龙井茶基地保护费由市人民政府委托市土地行政主管部门统一收取，全额上交市财政，实行财政专户管理，专款用于西湖龙井茶基地的保护和建设。

[第 10 条 · 非农业建设征收茶基地的保护费下限 · 查看 Lean 形式化](杭州市西湖龙井茶基地保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非农业建设征收茶基地的保护费下限。征收茶基地或后备基地用于非农业建设时，按每亩三万元核查法定最低额 -/
inductive RequisitionLand where
  | teaBase
  | reserveBase
  | other

def protectionFeeApplies (land : RequisitionLand) (nonAgricultural : Bool) : Bool :=
  match land with
  | .teaBase | .reserveBase => nonAgricultural
  | .other => false

def meetsStatutoryFeeFloor (land : RequisitionLand)
    (nonAgricultural : Bool) (yuanPerMu : Nat) : Bool :=
  !protectionFeeApplies land nonAgricultural || decide (30000 ≤ yuanPerMu)

theorem belowStatutoryFloorFails (land : RequisitionLand)
    (yuanPerMu : Nat) (hApplies : protectionFeeApplies land true = true)
    (hBelow : yuanPerMu < 30000) :
    meetsStatutoryFeeFloor land true yuanPerMu = false := by
  simp [meetsStatutoryFeeFloor, hApplies, Nat.not_le_of_lt hBelow]

example : meetsStatutoryFeeFloor .reserveBase true 30000 = true := by decide
example : meetsStatutoryFeeFloor .teaBase true 29999 = false := by decide
example : meetsStatutoryFeeFloor .teaBase false 0 = true := by decide
```

</details>

### [杭州市跨境电子商务促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88)

索引公布日 2017-01-13。

> 第十五条　杭州跨境电商综试区应当按照一点接入的原则，建设线上单一窗口综合服务平台，与海关、检验检疫、外汇管理、税务、商务、市场监督管理、邮政等部门进行数据交换，推进监管部门之间信息共换、监管互认、执法协助。

[第 15 条 · 跨境电商综试区单一窗口 · 查看 Lean 形式化](杭州市跨境电子商务促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨境电商综试区单一窗口。综试区依一点接入建设单一窗口，与部门交换数据并推动信息共享监管互认执法协助 -/
def crossBorderSingleWindowCoordination (crossBorderPilotZone singleAccessPoint onlineSingleWindow agencyDataExchange mutualRecognitionAndAssistance : Bool) : Bool :=
  crossBorderPilotZone && singleAccessPoint && onlineSingleWindow && agencyDataExchange && mutualRecognitionAndAssistance

theorem crossBorderSingleWindowCoordinationBoundary :
    crossBorderSingleWindowCoordination true true true true true = true ∧ crossBorderSingleWindowCoordination true true true true false = false := by decide

example : crossBorderSingleWindowCoordination true true true true true = true := by decide
example : crossBorderSingleWindowCoordination true true true true false = false := by decide
```

</details>

> 第十八条　金融机构、非银行支付机构、第三方电子商务交易平台、外贸综合服务企业之间应当开展规范合作，为跨境电子商务交易提供在线支付结算、在线融资、在线保险等一站式金融服务。

[第 18 条 · 第十八条列举服务 · 查看 Lean 形式化](杭州市跨境电子商务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条列举服务。以规范合作及在线支付结算、在线融资、在线保险三类列举服务检验一站式服务 -/
def listedFinancialServices (regulatedCooperation onlineSettlement onlineFinancing onlineInsurance : Bool) : Bool :=
  regulatedCooperation && onlineSettlement && onlineFinancing && onlineInsurance

theorem financialServicesWithoutInsurance (cooperation settlement financing : Bool) :
    listedFinancialServices cooperation settlement financing false = false := by
  unfold listedFinancialServices
  simp

example : listedFinancialServices true true true true = true := by decide
example : listedFinancialServices true true false true = false := by decide
```

</details>

> 第十九条　杭州跨境电商综试区应当运用云计算、物联网、大数据等先进信息技术，构建互联互通的物流智能信息系统、衔接顺畅的物流仓储网络系统和优质高效的物流运营服务系统。

[第 19 条 · 第十九条三类系统 · 查看 Lean 形式化](杭州市跨境电子商务促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条三类系统。物流信息系统须互联互通，物流仓储网络须衔接顺畅，物流运营服务须优质高效 -/
def logisticsSystems (interconnectedInformation smoothWarehousing efficientOperations : Bool) : Bool :=
  interconnectedInformation && smoothWarehousing && efficientOperations

theorem logisticsSystemsRequireInterconnection (interconnectedInformation smoothWarehousing efficientOperations : Bool)
    (h : logisticsSystems interconnectedInformation smoothWarehousing efficientOperations = true) :
    interconnectedInformation = true := by
  cases interconnectedInformation with
  | false => simp [logisticsSystems] at h
  | true => rfl

example : logisticsSystems true true true = true := by decide
example : logisticsSystems true false true = false := by decide
```

</details>

### [杭州市道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a)

索引公布日 2026-04-01，施行日 2026-04-01。

> 第八条　市人民政府可以根据城市发展规模、大气环境质量状况和道路交通状况，对一定区域的机动车实行总量调控。实行总量调控前，应当以听证会等适当方式广泛征求公众意见。
> 除国家机关用于执行公务的以外，在本市上城区、拱墅区、西湖区、滨江区行政区域和钱塘区下沙街道、白杨街道辖区内，摩托车不予登记。

[第 8 条 · 指定区域内摩托车登记 · 查看 Lean 形式化](杭州市道路交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定区域内摩托车登记。对本条列明辖区中的摩托车不予登记，国家机关用于执行公务的车辆适用例外 -/
def motorcycleRegistrationRestricted (listedArea motorcycle stateAgency officialUse : Bool) : Bool :=
  listedArea && motorcycle && !(stateAgency && officialUse)

theorem officialUseExemptsRegistrationRestriction (area motorcycle : Bool) :
    motorcycleRegistrationRestricted area motorcycle true true = false := by
  simp [motorcycleRegistrationRestricted]

example : motorcycleRegistrationRestricted true true false true = true := by decide
example : motorcycleRegistrationRestricted true true true true = false := by decide
```

</details>

> 第十五条　在摩托车、电动自行车、残疾人机动轮椅车等机动车、非机动车的销售场所，销售者应当在显著位置张贴有关机动车、非机动车不予登记或者禁止通行的告示。

[第 15 条 · 车辆销售者显著告示义务 · 查看 Lean 形式化](杭州市道路交通安全管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆销售者显著告示义务。销售者在所列车辆销售场所显著张贴不予登记或禁止通行的告示 -/
def vehicleSalesRegistrationNotice (vehicleSeller coveredVehicleSalesSite prominentNotice registrationUnavailable travelProhibited : Bool) : Bool :=
  vehicleSeller && coveredVehicleSalesSite && prominentNotice && (registrationUnavailable || travelProhibited)

theorem vehicleSalesRegistrationNoticeBoundary :
    vehicleSalesRegistrationNotice true true true true true = true ∧ vehicleSalesRegistrationNotice true true false true true = false := by decide

example : vehicleSalesRegistrationNotice true true true true true = true := by decide
example : vehicleSalesRegistrationNotice true true false true true = false := by decide
```

</details>

> 第十八条　公安机关交通管理部门依法不予登记的车辆或者机具不得上道路行驶，法律、法规规定不需登记的除外。

[第 18 条 · 不予登记车辆或者机具的上路限制 · 查看 Lean 形式化](杭州市道路交通安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不予登记车辆或者机具的上路限制。依法不予登记的车辆或者机具不得上道路行驶，法定无需登记情形除外 -/
def roadUseProhibited (registrationLawfullyDenied exemptFromRegistration : Bool) : Bool :=
  registrationLawfullyDenied && !exemptFromRegistration

theorem registrationExemptionRemovesRoadProhibition (denied : Bool) :
    roadUseProhibited denied true = false := by
  simp [roadUseProhibited]

example : roadUseProhibited true false = true := by decide
example : roadUseProhibited true true = false := by decide
```

</details>

### [杭州市钱塘江综合保护与发展条例](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3)

索引公布日 2020-08-17，施行日 2020-10-01。

> 第七条　市规划和自然资源主管部门会同市有关部门编制钱塘江及两岸区域国土空间专项规划。
> 钱塘江及两岸区域国土空间专项规划及其他专项规划应当按照规定程序经批准后组织实施；未经规定程序，任何单位和个人不得擅自修改或者调整。

[第 7 条 · 专项规划程序 · 查看 Lean 形式化](杭州市钱塘江综合保护与发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划程序。组织实施须按规定程序取得批准，未经规定程序不得擅自修改或调整 -/
def article7ImplementationEligible (requiredProcedure approved : Bool) : Bool :=
  requiredProcedure && approved

def article7UnauthorizedChange (makesChange requiredProcedure : Bool) : Bool :=
  makesChange && !requiredProcedure

theorem approval_without_procedure_insufficient :
    article7ImplementationEligible false true = false := by decide

example : article7ImplementationEligible true true = true := by decide
example : article7UnauthorizedChange true false = true := by decide
example : article7UnauthorizedChange true true = false := by decide
```

</details>

> 第三十六条　钱塘江及两岸区域的具体范围，在本市国土空间总体规划经国务院批准前，由市人民政府根据国务院已批准的本市城市总体规划、土地利用总体规划确定。

[第 36 条 · 过渡阶段的范围确定 · 查看 Lean 形式化](杭州市钱塘江综合保护与发展条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 过渡阶段的范围确定。国务院批准本市国土空间总体规划前，市人民政府根据国务院已批准的两项既有总体规划确定范围 -/
def article36BasisSatisfied (newPlanApproved urbanPlanApproved landUsePlanApproved : Bool) :
    Bool :=
  !newPlanApproved && urbanPlanApproved && landUsePlanApproved

theorem transitional_basis_requires_both_approvals (newPlanApproved urbanPlanApproved
    landUsePlanApproved : Bool)
    (eligible : article36BasisSatisfied newPlanApproved urbanPlanApproved landUsePlanApproved =
      true) :
    newPlanApproved = false ∧ urbanPlanApproved = true ∧ landUsePlanApproved = true := by
  cases newPlanApproved <;> cases urbanPlanApproved <;> cases landUsePlanApproved <;>
    simp_all [article36BasisSatisfied]

example : article36BasisSatisfied false true true = true := by decide
example : article36BasisSatisfied false true false = false := by decide
example : article36BasisSatisfied true true true = false := by decide
```

</details>

### [杭州市限制养犬规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9)

索引公布日 2004-08-16。

> 第十二条　从事犬类养殖、销售的，应当符合国家规定的动物防疫条件，向工商行政管理部门申请办理营业执照并报犬类主管部门和农业部门备案。
> 开办犬类诊疗所的，应当依法取得动物诊疗许可证，办理工商登记注册，并报犬类主管部门备案。

[第 12 条 · 犬类养殖、销售经营手续 · 查看 Lean 形式化](杭州市限制养犬规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬类养殖、销售经营手续。犬类养殖、销售须符合国家规定的动物防疫条件，申请办理营业执照并报犬类主管部门及农业部门备案。 -/
def businessRequirementsMet (prevention licenceApplication dogFiling agriculturalFiling : Bool) : Bool :=
  prevention && licenceApplication && dogFiling && agriculturalFiling

theorem missingAgriculturalFiling (p l d : Bool) :
    businessRequirementsMet p l d false = false := by
  simp [businessRequirementsMet]

example : businessRequirementsMet true true true true = true := by decide
example : businessRequirementsMet true true true false = false := by decide
```

</details>

> 第十三条　销售的犬只，必须具有有效的狂犬病等疾病的检疫、免疫证明。
> 从外地引进的犬只，须有当地有效的检疫、免疫证明，方可销售。

[第 13 条 · 犬只销售所需证明 · 查看 Lean 形式化](杭州市限制养犬规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只销售所需证明。销售须有有效检疫及免疫证明，从外地引进的犬只还须具有当地有效证明。 -/
def saleDocumentsMet (imported validInspection validImmunization localInspection localImmunization : Bool) : Bool :=
  validInspection && validImmunization &&
    (!imported || (localInspection && localImmunization))

theorem importedDogRequiresLocalImmunizationCertificate (i m li : Bool) :
    saleDocumentsMet true i m li false = false := by
  simp [saleDocumentsMet]

example : saleDocumentsMet true true true true true = true := by decide
example : saleDocumentsMet true true true true false = false := by decide
```

</details>

### [杭州市院前医疗急救管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8)

索引公布日 2026-08-12，施行日 2026-08-12。

> 第二十七条　市和区、县（市）人民政府应当把院前医疗急救工作经费纳入年度财政预算，按照规定用于下列院前医疗急救事项：
> （一）急救中心和符合布局规划的急救点建设及运行；
> （二）急救车辆、急救设施设备和相关安全设施、通讯设备的配置、维护与更新；
> （三）应急药品和其他急救物资的储备；
> （四）突发事件紧急医疗救援和政府指令性医疗保障；
> （五）急救人员的配置、培训和演练；
> （六）群众性自救、互救知识的宣传教育和公益性培训；
> （七）其他院前医疗急救事项。

[第 27 条 · 院前医疗急救年度预算与经费用途 · 查看 Lean 形式化](杭州市院前医疗急救管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 院前医疗急救年度预算与经费用途。市和区、县（市）人民政府须将经费纳入年度财政预算并用于规定事项 -/
def compliantFunding (inAnnualBudget usedForPrescribedPurposes : Bool) : Bool :=
  inAnnualBudget && usedForPrescribedPurposes

theorem compliant_funding_is_in_annual_budget (budgeted prescribed : Bool)
    (h : compliantFunding budgeted prescribed = true) : budgeted = true := by
  cases budgeted <;> simp [compliantFunding] at *

example : compliantFunding true true = true := by decide
example : compliantFunding true false = false := by decide
```

</details>

> 第二十九条　在确保道路交通安全的前提下，执行急救任务的救护车享有道路优先通行权，不受行驶时间、行驶路线、行驶方向、行驶速度和信号灯的限制，在禁停路段可以临时停车。
> 行人和行驶中的车辆遇到执行急救任务及返回院前医疗急救服务机构的救护车和人员时，应当主动让行，并提供方便。
> 公安机关交通管理部门对因让行执行急救任务的救护车而导致的违反交通规则的行为，经查证属实后，免予行政处罚。对不按照规定为执行急救任务的救护车让行的车辆、行人依照相关法律、法规进行处理。

[第 29 条 · 因让行导致交通违规的免罚 · 查看 Lean 形式化](杭州市院前医疗急救管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因让行导致交通违规的免罚。因让行执行急救任务的救护车导致交通违规且经查证属实的，免予行政处罚 -/
def exemptForYielding (trafficViolation causedByYielding ambulanceOnDuty verified : Bool) :
    Bool :=
  trafficViolation && causedByYielding && ambulanceOnDuty && verified

theorem exemption_for_yielding_requires_verification
    (violation yielded onDuty verified : Bool)
    (h : exemptForYielding violation yielded onDuty verified = true) : verified = true := by
  cases verified <;> simp [exemptForYielding] at *

example : exemptForYielding true true true true = true := by decide
example : exemptForYielding true true true false = false := by decide
```

</details>

### [杭州市非道路移动机械排气污染防治规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004)

索引公布日 2026-10-13，施行日 2026-10-13。

> 第二十条　违反本规定第十二条第二款规定，承包单位未对进入作业现场的非道路移动机械编码登记信息和大气污染物排放信息进行核验并将核验情况上传至非道路移动机械排气管理信息系统的，由生态环境、城乡建设、交通运输、规划和自然资源、水行政、城市绿化等部门在各自职责范围内责令改正，按照作业现场未核验的非道路移动机械数量处以每台一千元罚款。

[第 20 条 · 承包单位现场核验违法情形的罚款计算 · 查看 Lean 形式化](杭州市非道路移动机械排气污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承包单位现场核验违法情形的罚款计算。对第十二条第二款所涉违法情形中的作业现场未核验机械按每台一千元计罚 -/
def contractorFineYuan (uncheckedOnSite : Nat) : Nat :=
  uncheckedOnSite * 1000

theorem eachAdditionalUncheckedMachineAddsOneThousand (uncheckedOnSite : Nat) :
    contractorFineYuan (uncheckedOnSite + 1) = contractorFineYuan uncheckedOnSite + 1000 := by
  simp [contractorFineYuan, Nat.add_mul]

example : contractorFineYuan 3 = 3000 := by decide
example : contractorFineYuan 2 ≠ 1000 := by decide
example : contractorFineYuan 0 = 0 := by decide
```

</details>

### [杭州市预防和制止家庭暴力条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3)

索引公布日 2010-05-04。

> 第十三条　家庭暴力受害人可以直接或者委托他人向以下组织投诉或求助：居民委员会（社区）、村民委员会、家庭暴力行为人所在单位、乡镇（街道）综治机构、司法所；各级妇女联合会、工会、共产主义青年团、老龄工作委员会、残疾人联合会等。
> 家庭暴力受害人也可以直接向公安机关报案。

[第 13 条 · 投诉求助以及报案的主体与渠道 · 查看 Lean 形式化](杭州市预防和制止家庭暴力条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉求助以及报案的主体与渠道。受害人可自己或委托他人向所列组织投诉求助，也可直接向公安机关报案 -/
def domesticViolenceComplaintChannels (victim direct throughProxy listedSupportOrganization complaint helpRequest reportsToPolice : Bool) : Bool :=
  victim && ((((direct || throughProxy) && listedSupportOrganization) && (complaint || helpRequest)) || (direct && reportsToPolice))

theorem domesticViolenceComplaintChannelsBoundary :
    domesticViolenceComplaintChannels true true true true true true true = true ∧ domesticViolenceComplaintChannels false true true true true true true = false := by decide

example : domesticViolenceComplaintChannels true true true true true true true = true := by decide
example : domesticViolenceComplaintChannels false true true true true true true = false := by decide
```

</details>

> 第二十三条　监护人对被监护人实施家庭暴力，侵犯被监护人合法权益，经教育不予改正的，其他有监护资格的人或者单位可以向人民法院起诉要求变更监护关系，并要求监护人承担相应的法律责任。

[第 23 条 · 家庭暴力后变更监护的诉讼条件 · 查看 Lean 形式化](杭州市预防和制止家庭暴力条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭暴力后变更监护的诉讼条件。监护人施暴侵害被监护人权益且经教育不改，其他有监护资格者可向法院请求变更监护及追责 -/
def guardianshipModificationClaim (guardianViolenceAgainstWard infringedWardRights noCorrectionAfterEducation otherQualifiedGuardian courtClaim : Bool) : Bool :=
  guardianViolenceAgainstWard && infringedWardRights && noCorrectionAfterEducation && otherQualifiedGuardian && courtClaim

theorem guardianshipModificationClaimBoundary :
    guardianshipModificationClaim true true true true true = true ∧ guardianshipModificationClaim true true true true false = false := by decide

example : guardianshipModificationClaim true true true true true = true := by decide
example : guardianshipModificationClaim true true true true false = false := by decide
```

</details>

> 第二十四条　家庭暴力受害人及其委托代理人在收集家庭暴力情况证明时,有关组织应当给予支持和帮助。

[第 24 条 · 证据收集协助 · 查看 Lean 形式化](杭州市预防和制止家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证据收集协助。受害人或其委托代理人收集家庭暴力情况证明时，有关组织应给予支持和帮助 -/
def evidenceAssistanceRequired
    (relevantOrganization collectingEvidence victim authorizedRepresentative : Bool) : Bool :=
  relevantOrganization && collectingEvidence && (victim || authorizedRepresentative)

theorem authorizedRepresentativeTriggersAssistance :
    evidenceAssistanceRequired true true false true = true := by decide

example : evidenceAssistanceRequired true true true false = true := by decide
example : evidenceAssistanceRequired true false false true = false := by decide
example : evidenceAssistanceRequired false true true false = false := by decide
```

</details>

> 第二十五条　有关组织及其工作人员在处理家庭暴力案件及其相关事务时，对涉及的个人隐私，应当依法予以保密和保护。

[第 25 条 · 案件及相关事务中的个人隐私 · 查看 Lean 形式化](杭州市预防和制止家庭暴力条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 案件及相关事务中的个人隐私。有关组织及其工作人员处理家庭暴力案件或相关事务时，应依法保密并保护所涉及的个人隐私 -/
def privacyDutyApplies
    (relevantOrganization relevantStaff handlingCase handlingRelatedMatter involvesPersonalPrivacy : Bool) : Bool :=
  (relevantOrganization || relevantStaff) &&
    (handlingCase || handlingRelatedMatter) && involvesPersonalPrivacy

theorem relatedMatterTriggersPrivacyDuty :
    privacyDutyApplies false true false true true = true := by decide

example : privacyDutyApplies true false true false true = true := by decide
example : privacyDutyApplies false true true true false = false := by decide
```

</details>

### [杭州老字号传承与发展条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf)

索引公布日 2024-06-04，施行日 2024-07-01。

> 第十条　杭州老字号认定工作每三年开展一次。市商务主管部门应当在申报开始之日的三十日前，在市人民政府门户网站和本市主要媒体上公告杭州老字号申报和认定工作的具体安排。
> 申报杭州老字号的市场主体应当按照规定向所在地的区、县（市）商务主管部门提交申报材料。
> 申报杭州老字号的市场主体的相关信息，商务主管部门和相关部门可以通过政务信息系统取得的，不得要求市场主体另行提交。

[第 10 条 · 第一款申报认定安排的公告时点和渠道 · 查看 Lean 形式化](杭州老字号传承与发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款申报认定安排的公告时点和渠道。市商务主管部门须至少提前三十日，在市人民政府门户网站及本市主要媒体公告具体安排 -/
def recognitionAnnouncementMeetsTimingAndChannels
    (daysBeforeApplications : Nat) (cityPortal mainLocalMedia : Bool) : Bool :=
  decide (30 ≤ daysBeforeApplications) && cityPortal && mainLocalMedia

theorem boundaryAnnouncementNeedsBothChannels (cityPortal mainLocalMedia : Bool) :
    recognitionAnnouncementMeetsTimingAndChannels 30 cityPortal mainLocalMedia = true ↔
      cityPortal = true ∧ mainLocalMedia = true := by
  simp [recognitionAnnouncementMeetsTimingAndChannels]

example : recognitionAnnouncementMeetsTimingAndChannels 30 true true = true := by decide
example : recognitionAnnouncementMeetsTimingAndChannels 29 true true = false := by decide
example : recognitionAnnouncementMeetsTimingAndChannels 35 true false = false := by decide
```

</details>

> 第二十九条　市商务主管部门会同相关部门定期对杭州老字号开展复核，发现杭州老字号市场主体破产清算、解散、注销、连续三年未开展经营，或者有其他不再符合本条例第九条规定的情形的，可以撤销杭州老字号认定，移出杭州老字号名录并向社会公布。

[第 29 条 · 定期复核发现连续未经营的撤销事由 · 查看 Lean 形式化](杭州老字号传承与发展条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期复核发现连续未经营的撤销事由。复核发现连续三年未经营或发现其他列明事由时，市商务主管部门可以撤销认定、移出名录并向社会公布 -/
def recognitionRevocationGroundFound (foundInReview : Bool)
    (continuousInactiveYears : Nat) (otherListedGroundFound : Bool) : Bool :=
  foundInReview && (decide (3 ≤ continuousInactiveYears) || otherListedGroundFound)

theorem reviewInactivityRequiresThreeYearsWithoutOtherGrounds (years : Nat) :
    recognitionRevocationGroundFound true years false = true ↔ 3 ≤ years := by
  simp [recognitionRevocationGroundFound]

example : recognitionRevocationGroundFound true 3 false = true := by decide
example : recognitionRevocationGroundFound true 2 false = false := by decide
example : recognitionRevocationGroundFound true 2 true = true := by decide
```

</details>

> 第三十五条　本条例施行前已经认定的杭州老字号，依照本条例进行管理，不需要重新申报，但是应当依照本条例规定进行定期复核。

[第 35 条 · 既有老字号免重新申报和复核义务 · 查看 Lean 形式化](杭州老字号传承与发展条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有老字号免重新申报和复核义务。施行前已认定的杭州老字号按条例管理，无需重新申报，须定期复核 -/
def recognizedHeritageBrandsPeriodicReview (priorHangzhouHeritageBrandRecognition exemptNewApplication periodicReview : Bool) : Bool :=
  priorHangzhouHeritageBrandRecognition && exemptNewApplication && periodicReview

theorem recognizedHeritageBrandsPeriodicReviewBoundary :
    recognizedHeritageBrandsPeriodicReview true true true = true ∧ recognizedHeritageBrandsPeriodicReview true true false = false := by decide

example : recognizedHeritageBrandsPeriodicReview true true true = true := by decide
example : recognizedHeritageBrandsPeriodicReview true true false = false := by decide
```

</details>

### [杭州西湖文化景观保护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703)

索引公布日 2011-12-07。

> 第十一条　禁止违反《杭州西湖文化景观保护管理规划》，在西湖文化景观遗产区内进行任何破坏景观、污染环境或者危害公共安全的建设活动。
> 已有的建设项目、设施不符合《杭州西湖文化景观保护管理规划》的，应当依法限期拆除、外迁或者整改。

[第 11 条 · 第一款遗产区建设禁令 · 查看 Lean 形式化](杭州西湖文化景观保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款遗产区建设禁令。遗产区内违反保护管理规划且破坏景观、污染环境或者危害公共安全的建设活动受禁 -/
def constructionProhibited (insideHeritageArea violatesPlan damagesLandscape
    pollutesEnvironment threatensPublicSafety : Bool) : Bool :=
  insideHeritageArea && violatesPlan &&
    (damagesLandscape || pollutesEnvironment || threatensPublicSafety)

theorem landscapeDamageSufficesWithPlanViolation (pollutesEnvironment threatensPublicSafety : Bool) :
    constructionProhibited true true true pollutesEnvironment threatensPublicSafety = true := by
  rfl

example : constructionProhibited true true false true false = true := by decide
example : constructionProhibited false true true true true = false := by decide
example : constructionProhibited true false true false false = false := by decide
```

</details>

> 第二十条　进入西湖文化景观遗产区内的单位和个人，应当自觉遵守有关规定，爱护西湖文化景观资源，维护公共秩序和环境卫生。

[第 20 条 · 进入遗产区的单位和个人的行为义务 · 查看 Lean 形式化](杭州西湖文化景观保护管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进入遗产区的单位和个人的行为义务。进入遗产区的单位和个人应自觉遵守有关规定、爱护景观资源并维护公共秩序和环境卫生 -/
def respectsHeritageVisitDuties (entered followsRules protectsResources
    maintainsOrder maintainsSanitation : Bool) : Bool :=
  !entered || (followsRules && protectsResources && maintainsOrder && maintainsSanitation)

theorem sanitationRequiredForEntrants (followsRules protectsResources maintainsOrder : Bool) :
    respectsHeritageVisitDuties true followsRules protectsResources maintainsOrder false = false := by
  simp [respectsHeritageVisitDuties]

example : respectsHeritageVisitDuties true true true true false = false := by decide
example : respectsHeritageVisitDuties true true true true true = true := by decide
```

</details>

### [杭州西湖风景名胜区管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3)

索引公布日 2004-06-16。

> 第十八条　任何单位和个人不得在风景区内擅自进行砌石、填土、硬化土地等改变地形地貌的行为，确因风景区道路建设、设施维护等需要实施的，应当经有关行政主管部门和风景区管委会批准。

[第 18 条 · 风景区内改变地形地貌 · 查看 Lean 形式化](杭州西湖风景名胜区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区内改变地形地貌。确因风景区相关建设维护等需要实施的地形地貌改变，须有行政主管部门和风景区管委会批准 -/
def terrainChangeAllowed (needed departmentApproved committeeApproved : Bool) : Bool :=
  needed && departmentApproved && committeeApproved

theorem terrainChangeNeedsCommitteeApproval (committeeApproved : Bool) :
    terrainChangeAllowed true true committeeApproved = committeeApproved := by
  simp [terrainChangeAllowed]

example : terrainChangeAllowed true true true = true := by decide
example : terrainChangeAllowed true true false = false := by decide
```

</details>

> 第二十条　风景区管委会应当做好风景区的植树绿化、护林防火和森林病虫害防治工作，切实保护好林木植被和动、植物物种的生长、栖息条件。

[第 20 条 · 风景区管委会林木及栖息条件保护 · 查看 Lean 形式化](杭州西湖风景名胜区管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区管委会林木及栖息条件保护。管委会开展绿化和护林，保护林木植被及动植物生长栖息条件 -/
def scenicCommitteeForestProtection (scenicManagementCommittee withinScenicArea forestProtection habitatProtection : Bool) : Bool :=
  scenicManagementCommittee && withinScenicArea && forestProtection && habitatProtection

theorem scenicCommitteeForestProtectionBoundary :
    scenicCommitteeForestProtection true true true true = true ∧ scenicCommitteeForestProtection true true true false = false := by decide

example : scenicCommitteeForestProtection true true true true = true := by decide
example : scenicCommitteeForestProtection true true true false = false := by decide
```

</details>

> 第三十二条　符合风景区规划要求，占地面积或建筑面积超过三千平方米的重大建设项目，其选址应当由风景区管委会会同规划行政主管部门共同提出意见，经市人民政府核准，向社会公示，并经市人大常委会审议通过，按规定程序报批后，方可办理立项等有关手续。
> 符合风景区规划要求的其他建设项目的选址，应当由风景区管委会会同规划行政主管部门共同提出意见，经市人民政府核准，向社会公示，按规定程序报批后，方可办理立项等有关手续。

[第 32 条 · 符合风景区规划要求的建设项目选址 · 查看 Lean 形式化](杭州西湖风景名胜区管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合风景区规划要求的建设项目选址。共同提出意见、市政府核准、社会公示及按程序报批均为办理立项等手续的条件，重大项目任一面积超过三千平方米时还须市人大常委会审议通过 -/
def needsStandingCommitteeReview (major : Bool) (landArea floorArea : Nat) : Bool :=
  major && (decide (3000 < landArea) || decide (3000 < floorArea))

def siteProceduresComplete (major : Bool) (landArea floorArea : Nat)
    (jointOpinion cityApproval publicNotice filedForApproval standingCommitteeApproval : Bool) : Bool :=
  jointOpinion && cityApproval && publicNotice && filedForApproval &&
    (!needsStandingCommitteeReview major landArea floorArea || standingCommitteeApproval)

theorem exactAreaThresholdNeedsNoExtraReview :
    siteProceduresComplete true 3000 3000 true true true true false = true := by decide

example : siteProceduresComplete true 3000 3001 true true true true true = true := by decide
example : siteProceduresComplete true 3000 3001 true true true true false = false := by decide
```

</details>

### [杭州西溪国家湿地公园保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6)

索引公布日 2023-10-12，施行日 2023-10-12。

> 第十九条　湿地公园应当按照国家有关规定实行分区保护。
> 保育区除开展保护、监测、科学研究等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动。
> 恢复重建区应当开展培育和恢复湿地的相关活动。
> 合理利用区应当开展以生态展示、科普教育为主的宣传教育活动，可以开展不损害湿地生态系统功能的生态体验和管理服务等活动。

[第 19 条 · 合理利用区的生态体验或管理服务 · 查看 Lean 形式化](杭州西溪国家湿地公园保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合理利用区的生态体验或管理服务。合理利用区可开展不损害湿地生态系统功能的生态体验和管理服务等活动 -/
inductive EcologicalUseZone
  | conservation | restoration | rationalUse

def ecologicalUsePermitted (zone : EcologicalUseZone) (damagesFunction : Bool) : Bool :=
  match zone with
  | .rationalUse => !damagesFunction
  | _ => false

theorem ecologicalUseWithDamageExcluded (zone : EcologicalUseZone) :
    ecologicalUsePermitted zone true = false := by
  cases zone <;> decide

example : ecologicalUsePermitted .rationalUse false = true := by decide
example : ecologicalUsePermitted .conservation false = false := by decide
```

</details>

> 第二十八条　除按照规定维护湿地公园设施和依法开展建设活动外，禁止在湿地公园内从事砌石、填土、挖掘、硬化土地等改变地形地貌的活动。

[第 28 条 · 湿地公园内改变地形地貌 · 查看 Lean 形式化](杭州西溪国家湿地公园保护管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地公园内改变地形地貌。禁止在湿地公园内改变地形地貌，按规定维护湿地公园设施或依法开展建设活动的除外 -/
def terrainChangeProhibited (insidePark changesTerrain compliantMaintenance lawfulConstruction : Bool) :
    Bool :=
  insidePark && changesTerrain && !(compliantMaintenance || lawfulConstruction)

theorem terrainChangeWithoutExceptionProhibited :
    terrainChangeProhibited true true false false = true := by decide

example : terrainChangeProhibited true true false false = true := by decide
example : terrainChangeProhibited true true true false = false := by decide
example : terrainChangeProhibited true true false true = false := by decide
example : terrainChangeProhibited false true false false = false := by decide
```

</details>

### [杭州钱塘新区条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de)

索引公布日 2023-06-02，施行日 2023-07-01。

> 第九条　建立鼓励改革创新的容错免责机制。在钱塘新区开展的改革创新出现失误或者未能实现预期目标，但是符合国家和省确定的改革方向，未违反法律、法规的禁止性、义务性规定，决策程序符合法律、法规规定，勤勉尽责，未谋取私利或者损害公共利益，主动挽回损失、消除不良影响或者有效阻止危害结果发生的，对有关单位和个人不作负面评价，免除其相关责任。

[第 9 条 · 新区改革创新容错免责 · 查看 Lean 形式化](杭州钱塘新区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新区改革创新容错免责。新区改革创新出现失误或未达预期时，须同时符合改革方向、法规和程序，勤勉尽责，无谋私或损害公共利益，并具有至少一项法定补救情形 -/
structure ReformReview where
  innovationInNewArea : Bool
  mistake : Bool
  missedExpectedGoal : Bool
  followsNationalAndProvincialDirection : Bool
  observesStatutoryProhibitionsAndDuties : Bool
  lawfulDecisionProcedure : Bool
  diligent : Bool
  soughtPrivateBenefit : Bool
  harmedPublicInterest : Bool
  activelyRecoveredLoss : Bool
  removedAdverseEffects : Bool
  effectivelyPreventedHarm : Bool

def exemptionApplies (review : ReformReview) : Bool :=
  review.innovationInNewArea && (review.mistake || review.missedExpectedGoal) &&
    review.followsNationalAndProvincialDirection &&
    review.observesStatutoryProhibitionsAndDuties && review.lawfulDecisionProcedure &&
    review.diligent && !review.soughtPrivateBenefit && !review.harmedPublicInterest &&
    (review.activelyRecoveredLoss || review.removedAdverseEffects ||
      review.effectivelyPreventedHarm)

theorem remedialActionRequired (review : ReformReview)
    (noRecovery : review.activelyRecoveredLoss = false)
    (noRemoval : review.removedAdverseEffects = false)
    (noPrevention : review.effectivelyPreventedHarm = false) :
    exemptionApplies review = false := by
  simp [exemptionApplies, noRecovery, noRemoval, noPrevention]

example : exemptionApplies
    ⟨true, true, false, true, true, true, true, false, false, false, true, false⟩ = true := rfl
example : exemptionApplies
    ⟨true, false, true, true, true, true, true, false, false, false, false, true⟩ = true := rfl
example : exemptionApplies
    ⟨true, true, false, true, true, true, true, false, true, true, false, false⟩ = false := rfl
```

</details>

> 第二十三条　钱塘新区管委会应当创新选人用人和绩效激励机制，可以依法实行年薪制、协议工资制等薪酬制度；按照省、市有关规定建立健全政府雇员管理制度；法律、行政法规和省的地方性法规另有规定的除外。

[第 23 条 · 政府雇员管理制度的例外 · 查看 Lean 形式化](杭州钱塘新区条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府雇员管理制度的例外。管委会按省、市有关规定建立健全政府雇员管理制度，法律、行政法规或者省的地方性法规另有规定时适用例外 -/
def ordinaryEmployeeManagementRoute
    (hasApplicableProvincialOrMunicipalRules lawProvidesOtherwise
      administrativeRegulationProvidesOtherwise
      provincialLocalLegislationProvidesOtherwise : Bool) : Bool :=
  hasApplicableProvincialOrMunicipalRules &&
    !(lawProvidesOtherwise || administrativeRegulationProvidesOtherwise ||
      provincialLocalLegislationProvidesOtherwise)

theorem provincialLegislationOverridesGeneralRoute
    (hasRules lawException administrativeException : Bool) :
    ordinaryEmployeeManagementRoute hasRules lawException administrativeException true = false := by
  simp [ordinaryEmployeeManagementRoute]

example : ordinaryEmployeeManagementRoute true false false false = true := rfl
example : ordinaryEmployeeManagementRoute true false true false = false := rfl
example : ordinaryEmployeeManagementRoute true true false false = false := rfl
```

</details>

### [杭州高新技术产业开发区条例](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0)

索引公布日 2026-06-02，施行日 2026-07-01。

> 第十二条　支持高新区按照包容审慎原则推动新技术、新产业、新业态发展，允许相关市场主体就法律、法规未禁止事项先行先试，开展产品、服务和商业模式创新。支持高新区按照风险可控等原则探索沙盒监管机制。
> 在高新区范围内改革创新出现失误，但是符合国家和省、市确定的改革方向，决策程序符合法律、法规规定，且勤勉尽责、未牟取私利，主动挽回损失、消除不良影响或者有效阻止危害结果发生的，对有关单位和个人不作负面评价，免除相关责任。

[第 12 条 · 区内改革创新失误的免责条件 · 查看 Lean 形式化](杭州高新技术产业开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区内改革创新失误的免责条件。将改革方向、法定程序、勤勉、无私利列为共同条件，补救措施满足法条三种情形之一即可 -/
def qualifiesForRelief (withinZone mistake direction procedure diligent noPrivateGain
    recovered removedImpact preventedHarm : Bool) : Bool :=
  withinZone && mistake && direction && procedure && diligent && noPrivateGain &&
    (recovered || removedImpact || preventedHarm)

theorem effectivePreventionSuffices :
    qualifiesForRelief true true true true true true false false true = true := by decide

example : qualifiesForRelief true true true true true true false true false = true := by decide
example : qualifiesForRelief true true true true true false true true true = false := by decide
```

</details>

> 第二十六条　市人民政府对高新区内列入省、市年度重点建设项目计划的项目，应当在市土地利用年度计划中保障建设用地指标。
> 市人民政府支持新增建设用地指标在高新区及市人民政府根据高新技术产业发展需要划定的特定区域范围内统筹调配，市有关部门应当与高新区管委会、高新区及特定区域所在地的区、县（市）人民政府建立土地统筹使用的协调机制。

[第 26 条 · 年度计划中的建设用地指标保障 · 查看 Lean 形式化](杭州高新技术产业开发区条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度计划中的建设用地指标保障。在高新区内且列入省或市年度重点建设项目计划的项目触发市级计划中的用地指标保障义务 -/
def requiresLandQuota (withinZone provincialPlan municipalPlan : Bool) : Bool :=
  withinZone && (provincialPlan || municipalPlan)

theorem provincialListingSufficesWithinZone (municipalPlan : Bool) :
    requiresLandQuota true true municipalPlan = true := by
  simp [requiresLandQuota]

example : requiresLandQuota true false true = true := by decide
example : requiresLandQuota false true true = false := by decide
```

</details>

### [浙江天目山国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136)

索引公布日 2024-08-02，施行日 2024-10-01。

> 第三条　天目山保护区是国家级森林和野生动物类型自然保护区、世界生物圈保护区，位于杭州市临安区境内。天目山保护区的具体范围和界线以国家批准的天目山保护区规划为准。

[第 3 条 · 具体范围和界线 · 查看 Lean 形式化](浙江天目山国家级自然保护区条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体范围和界线。保护区位于临安区，具体界线以国家批准的规划为准。 -/
def officialReserveBoundary3 (inLinan withinPlan approvedNationally : Bool) : Bool := inLinan && withinPlan && approvedNationally
theorem officialReserveBoundary3Positive : officialReserveBoundary3 true true true = true := rfl
example : officialReserveBoundary3 true true true = true := rfl
example : officialReserveBoundary3 true true false = false := rfl
```

</details>

> 第二十一条　禁止在天目山保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动，法律、行政法规另有规定的除外。
> 禁止或者限制在天目山保护区内引入外来物种、营造单一纯林、过量施洒农药等人为干扰、威胁野生动物生息繁衍的行为。

[第 21 条 · 第一款 · 查看 Lean 形式化](浙江天目山国家级自然保护区条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。保护区内第一款所列活动禁止实施，法律或行政法规另有规定的除外。 -/
def reserveActivityProhibited21 (insideReserve coveredFirstParagraphActivity legalException administrativeRegulationException : Bool) : Bool := insideReserve && coveredFirstParagraphActivity && !(legalException || administrativeRegulationException)
theorem reserveActivityProhibited21Positive : reserveActivityProhibited21 true true false false = true := rfl
example : reserveActivityProhibited21 true true false false = true := rfl
example : reserveActivityProhibited21 true true false true = false := rfl
```

</details>

> 第三十一条　任何单位和个人都有权劝阻、制止和举报破坏天目山保护区内生态环境、自然资源和人文资源的违法行为，保护区管理机构和有关部门应当及时处理举报事项，并对举报人信息予以严格保密。

[第 31 条 · 保护区违法行为举报处理 · 查看 Lean 形式化](浙江天目山国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区违法行为举报处理。对损害保护区列明资源的违法行为进行举报后，处理机关有及时处理和严格保密两项义务。 -/
def qualifyingReserveReport (reported unlawful inReserve harmsListedResource : Bool) : Bool :=
  reported && unlawful && inReserve && harmsListedResource

def reserveReportDutiesMet (qualifyingReport handledPromptly keptConfidential : Bool) : Bool :=
  !qualifyingReport || (handledPromptly && keptConfidential)

theorem timelyHandlingWithoutConfidentialityFails :
    reserveReportDutiesMet (qualifyingReserveReport true true true true) true false = false := by decide

example : reserveReportDutiesMet (qualifyingReserveReport true true true true) true true = true := by decide
example : reserveReportDutiesMet (qualifyingReserveReport true true true true) false true = false := by decide
```

</details>

> 第三十五条　保护区管理机构发现违反本条例的行为，无权处理的，应当及时移送有权处理单位。有关单位应当依法及时处理并将处理情况反馈至保护区管理机构。

[第 35 条 · 保护区管理机构移送及接收单位反馈 · 查看 Lean 形式化](浙江天目山国家级自然保护区条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区管理机构移送及接收单位反馈。管理机构发现违规且无处理权限时及时移送有权单位，接收单位须依法及时处理并反馈。 -/
def reserveReferralTriggered (violationFound managementHasAuthority : Bool) : Bool :=
  violationFound && !managementHasAuthority

def reserveReferralDutiesMet
    (triggered timelyReferralToCompetentUnit timelyLawfulDisposition feedback : Bool) : Bool :=
  !triggered || (timelyReferralToCompetentUnit && timelyLawfulDisposition && feedback)

theorem transferAndDispositionWithoutFeedbackFail :
    reserveReferralDutiesMet (reserveReferralTriggered true false) true true false = false := by decide

example : reserveReferralDutiesMet (reserveReferralTriggered true false) true true true = true := by decide
example : reserveReferralDutiesMet (reserveReferralTriggered true false) false true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [杭州之江国家旅游度假区条例](原文/杭州之江国家旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 鼓励事项](条文补录1501.lean#L12) · [第 5 条 · 规划方案核对](条文补录1401.lean#L13) · [第 6 条 · 可选办理方式](条文补录3101.lean#L12) · [第 7 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 12 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 13 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [14](杭州之江国家旅游度假区条例.lean#L11) · [15](杭州之江国家旅游度假区条例.lean#L31) · [第 16 条 · 义务](行为规范001.lean#L12) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 21 条 · 何时开始施行](条文补录14201.lean#L14) |
| [杭州城市大脑赋能城市治理促进条例](原文/杭州城市大脑赋能城市治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L358) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L362) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 10 条 · 并列三项任务](条文补录1101.lean#L26) · [11](杭州城市大脑赋能城市治理促进条例.lean#L11) · [12](杭州城市大脑赋能城市治理促进条例.lean#L27) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L366) · [第 15 条 · 会同办理](条文补录1201.lean#L13) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L370) · [第 19 条 · 并列三项任务](条文补录1101.lean#L39) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 21 条 · 并列两项任务](条文补录1101.lean#L52) · [第 22 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 24 条 · 法律法规转致](条文补录1001.lean#L13) · [第 25 条 · 法律法规转致](条文补录1001.lean#L26) · [第 26 条 · 何时开始施行](条文补录001.lean#L14) |
| [杭州城西科创大走廊条例](原文/杭州城西科创大走廊条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L377) · [第 4 条 · 统筹推进职责核对](条文补录2801.lean#L26) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 6 条 · 会同职责核对](条文补录2801.lean#L39) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 会同办理](条文补录1201.lean#L26) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [11](杭州城西科创大走廊条例.lean#L11) · [第 12 条 · 支持事项](条文补录1501.lean#L54) · [第 13 条 · 会同办理](条文补录1201.lean#L39) · [第 14 条 · 鼓励事项](条文补录1501.lean#L68) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L381) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 18 条 · 会同办理](条文补录1201.lean#L52) · [第 19 条 · 会同办理](条文补录1201.lean#L65) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L385) · [第 22 条 · 义务](行为规范001.lean#L389) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 24 条 · 鼓励事项](条文补录1501.lean#L82) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 26 条 · 分句条件义务](条文补录601.lean#L14) · [第 27 条 · 义务](行为规范001.lean#L393) · [第 28 条 · 义务](行为规范001.lean#L397) · [第 29 条 · 并列三项任务](条文补录1101.lean#L65) · [30](杭州城西科创大走廊条例.lean#L35) · [第 31 条 · 推动职责核对](条文补录2801.lean#L52) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 34 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 35 条 · 何时开始施行](条文补录001.lean#L27) |
| [杭州市专利管理条例](原文/杭州市专利管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L404) · [第 8 条 · 义务](行为规范001.lean#L408) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 10 条 · 办理程度核对](条文补录2501.lean#L13) · [11](杭州市专利管理条例.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [第 13 条 · 任一情形](条文补录001.lean#L40) · [14](杭州市专利管理条例.lean#L40) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 21 条 · 条件许可行为](条文补录901.lean#L12) · [第 22 条 · 同版引条前件](条文补录10201.lean#L12) · [第 23 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 25 条 · 何时开始施行](条文补录14201.lean#L31) |
| [杭州市乡村建设条例](原文/杭州市乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 并列行为核对](条文补录2301.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 分项义务](条文补录301.lean#L30) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 两项禁止](条文补录601.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L415) · [第 13 条 · 义务](行为规范001.lean#L419) · [第 14 条 · 周期办理](条文补录1201.lean#L78) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 并列两项任务](条文补录1101.lean#L78) · [第 17 条 · 并列两项任务](条文补录1101.lean#L91) · [第 18 条 · 并列两项任务](条文补录1101.lean#L104) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [20](杭州市乡村建设条例.lean#L11) · [第 21 条 · 并列两项任务](条文补录1101.lean#L117) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 24 条 · 并列两项任务](条文补录1101.lean#L130) · [第 25 条 · 义务](行为规范001.lean#L423) · [第 26 条 · 并列六项任务](条文补录1101.lean#L143) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L13) · [28](杭州市乡村建设条例.lean#L56) · [第 29 条 · 会同办理](条文补录1201.lean#L91) · [第 30 条 · 免费办理](条文补录1201.lean#L104) · [31](杭州市乡村建设条例.lean#L30) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 33 条 · 鼓励事项](条文补录1501.lean#L96) · [第 34 条 · 阶段义务](条文补录501.lean#L54) · [第 35 条 · 加强工作](条文补录1701.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L427) · [第 37 条 · 义务](行为规范001.lean#L431) · [38](杭州市乡村建设条例.lean#L70) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 40 条 · 制定编制主体](条文补录2201.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L435) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 43 条 · 鼓励事项](条文补录1501.lean#L110) · [第 44 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 45 条 · 主体许可行为](条文补录901.lean#L25) · [第 46 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 47 条 · 并列三项任务](条文补录1101.lean#L156) · [第 48 条 · 并列五项任务](条文补录1101.lean#L169) · [第 49 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 50 条 · 义务](行为规范001.lean#L439) · [第 51 条 · 责任转致核对](条文补录3301.lean#L26) · [第 52 条 · 罚款区间](条文补录001.lean#L59) · [第 53 条 · 罚款区间](条文补录001.lean#L72) · [第 54 条 · 罚款区间](数值规则.lean#L11) · [第 55 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 56 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 57 条 · 何时开始施行](条文补录001.lean#L85) |
| [杭州市交通建设工程监督管理条例](原文/杭州市交通建设工程监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](杭州市交通建设工程监督管理条例.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L446) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 6 条 · 义务](行为规范001.lean#L450) · [第 7 条 · 期限余量](数值规则.lean#L24) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L454) · [第 10 条 · 并列原则核对](条文补录1401.lean#L39) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L458) · [第 16 条 · 并列义务](条文补录401.lean#L15) · [第 17 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 18 条 · 日数余量](条文补录001.lean#L98) · [第 19 条 · 日数余量](条文补录001.lean#L113) · [第 20 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 22 条 · 义务](行为规范001.lean#L462) · [第 23 条 · 规定要求核对](条文补录1401.lean#L52) · [第 24 条 · 主体许可行为](条文补录901.lean#L38) · [第 25 条 · 明确事项核对](条文补录3001.lean#L12) · [第 26 条 · 日数余量](条文补录001.lean#L129) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 阶段义务](条文补录501.lean#L67) · [第 29 条 · 标准规范核对](条文补录1401.lean#L65) · [第 30 条 · 禁止行为](条文补录001.lean#L142) · [第 31 条 · 禁止行为](条文补录001.lean#L161) · [第 32 条 · 义务](行为规范001.lean#L466) · [第 33 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [34](杭州市交通建设工程监督管理条例.lean#L31) · [第 35 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 37 条 · 罚款区间](条文补录001.lean#L179) · [第 38 条 · 罚款区间](条文补录001.lean#L195) · [第 39 条 · 罚款区间](条文补录001.lean#L210) · [第 40 条 · 罚款区间](条文补录001.lean#L227) · [第 41 条 · 罚款区间](条文补录001.lean#L240) · [第 42 条 · 罚款区间](条文补录001.lean#L253) · [第 43 条 · 罚款区间](条文补录001.lean#L267) · [第 44 条 · 罚款区间](条文补录001.lean#L280) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 46 条 · 任一情形](条文补录001.lean#L293) · [47](杭州市交通建设工程监督管理条例.lean#L57) · [第 48 条 · 何时开始施行](条文补录14201.lean#L45) |
| [杭州市人民调解条例](原文/杭州市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L50) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [6](杭州市人民调解条例.lean#L52) · [第 7 条 · 支持职责核对](条文补录2801.lean#L91) · [第 8 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 10 条 · 逐项权限核对](条文补录4301.lean#L28) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 14 条 · 登记备案要求](条文补录2401.lean#L11) · [第 15 条 · 可选办理方式](条文补录3101.lean#L54) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 18 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [21](杭州市人民调解条例.lean#L66) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 23 条 · 分句条件义务](条文补录601.lean#L53) · [24](杭州市人民调解条例.lean#L11) · [第 25 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 26 条 · 清单许可适用](条文补录2001.lean#L27) · [第 27 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 28 条 · 任一情形](条文补录001.lean#L312) · [第 29 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 可选行为记录](条文补录9901.lean#L12) · [第 31 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 33 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 34 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 35 条 · 可选行为记录](条文补录9901.lean#L31) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 37 条 · 分句条件义务](条文补录601.lean#L66) · [第 38 条 · 分句条件义务](条文补录601.lean#L79) · [39](杭州市人民调解条例.lean#L26) · [第 40 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 41 条 · 清单义务适用](条文补录2001.lean#L41) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 43 条 · 义务](行为规范001.lean#L473) · [第 44 条 · 分项义务](条文补录301.lean#L68) · [第 45 条 · 义务](行为规范001.lean#L477) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [47](杭州市人民调解条例.lean#L80) · [第 48 条 · 清单义务适用](条文补录2001.lean#L55) · [第 49 条 · 清单义务适用](条文补录2001.lean#L69) · [第 50 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 51 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 52 条 · 何时开始施行](条文补录14201.lean#L59) |
| [杭州市企业工资集体协商条例](原文/杭州市企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [3](杭州市企业工资集体协商条例.lean#L79) · [第 4 条 · 义务](行为规范001.lean#L484) · [第 5 条 · 义务](行为规范001.lean#L488) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L492) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 9 条 · 首项核对办理要求](条文补录17501.lean#L12) · [10](杭州市企业工资集体协商条例.lean#L11) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 13 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 14 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 15 条 · 义务](行为规范001.lean#L496) · [第 16 条 · 数量下限](条文补录101.lean#L13) · [17](杭州市企业工资集体协商条例.lean#L40) · [第 18 条 · 阶段义务](条文补录501.lean#L93) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L500) · [第 21 条 · 义务](行为规范001.lean#L504) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 23 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 24 条 · 期限余量](数值规则.lean#L38) · [第 25 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 27 条 · 数量上限](条文补录101.lean#L24) · [第 28 条 · 工作日数余量](条文补录001.lean#L327) · [第 29 条 · 日数余量](条文补录001.lean#L342) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 31 条 · 逐项可选行为核对](条文补录7901.lean#L31) · [32](杭州市企业工资集体协商条例.lean#L103) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L110) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 35 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 37 条 · 可选行为记录](条文补录9901.lean#L50) · [第 38 条 · 列举情形之一](条文补录301.lean#L105) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 40 条 · 日数余量](条文补录001.lean#L355) · [第 41 条 · 工作日数余量](条文补录001.lean#L368) · [第 42 条 · 逐年办理](条文补录1201.lean#L117) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 46 条 · 任一情形](条文补录001.lean#L381) · [第 47 条 · 罚款区间](条文补录001.lean#L398) · [第 48 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 49 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 50 条 · 备选经办方的同案记录](条文补录12401.lean#L27) · [第 51 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 52 条 · 何时开始施行](条文补录14201.lean#L73) |
| [杭州市会展业促进条例](原文/杭州市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L126) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L511) · [8](杭州市会展业促进条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L515) · [第 10 条 · 义务](行为规范001.lean#L519) · [第 11 条 · 制定编制主体](条文补录2201.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L523) · [第 13 条 · 义务](行为规范001.lean#L527) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 15 条 · 义务](行为规范001.lean#L531) · [第 16 条 · 并列三项任务](条文补录1101.lean#L182) · [第 17 条 · 鼓励事项](条文补录1501.lean#L138) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 21 条 · 条件许可行为](条文补录901.lean#L51) · [第 22 条 · 分句条件义务](条文补录601.lean#L105) · [第 23 条 · 标准规范核对](条文补录1401.lean#L78) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L54) · [第 26 条 · 义务](行为规范001.lean#L535) · [第 27 条 · 禁止行为](条文补录001.lean#L413) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [29](杭州市会展业促进条例.lean#L34) · [第 30 条 · 何时开始施行](条文补录001.lean#L431) |
| [杭州市促进具身智能机器人产业发展条例](原文/杭州市促进具身智能机器人产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L142) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L542) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L546) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 11 条 · 义务](行为规范001.lean#L550) · [第 12 条 · 义务](行为规范001.lean#L554) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 16 条 · 义务](行为规范001.lean#L558) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 18 条 · 义务](行为规范001.lean#L562) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L566) · [第 21 条 · 义务](行为规范001.lean#L570) · [第 22 条 · 支持事项](条文补录1501.lean#L166) · [第 23 条 · 支持事项](条文补录1501.lean#L180) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 25 条 · 义务](行为规范001.lean#L574) · [第 26 条 · 义务](行为规范001.lean#L578) · [第 27 条 · 义务](行为规范001.lean#L582) · [第 28 条 · 义务](行为规范001.lean#L586) · [第 29 条 · 义务](行为规范001.lean#L590) · [第 30 条 · 义务](行为规范001.lean#L594) · [31](杭州市促进具身智能机器人产业发展条例.lean#L11) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 33 条 · 义务](行为规范001.lean#L598) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 35 条 · 义务](行为规范001.lean#L602) · [36](杭州市促进具身智能机器人产业发展条例.lean#L53) · [第 37 条 · 并列两项任务](条文补录1101.lean#L195) · [第 38 条 · 并列两项任务](条文补录1101.lean#L208) · [第 39 条 · 并列两项任务](条文补录1101.lean#L221) · [第 40 条 · 义务](行为规范001.lean#L606) · [第 41 条 · 并列两项任务](条文补录1101.lean#L234) · [42](杭州市促进具身智能机器人产业发展条例.lean#L26) · [第 43 条 · 分项禁止](条文补录301.lean#L158) · [第 44 条 · 鼓励事项](条文补录1501.lean#L194) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 47 条 · 条件许可行为](条文补录901.lean#L64) · [第 48 条 · 义务](行为规范001.lean#L610) · [第 49 条 · 义务](行为规范001.lean#L614) · [第 50 条 · 何时开始施行](条文补录001.lean#L444) |
| [杭州市全民健康促进条例](原文/杭州市全民健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8) | 54 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L178) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 明示途径核对](条文补录2701.lean#L38) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 8 条 · 并列三项任务](条文补录1101.lean#L247) · [第 9 条 · 义务](行为规范001.lean#L621) · [第 10 条 · 义务](行为规范001.lean#L625) · [第 11 条 · 分句条件义务](条文补录601.lean#L118) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 13 条 · 并列两项任务](条文补录1101.lean#L260) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 16 条 · 并列两项任务](条文补录1101.lean#L273) · [第 17 条 · 义务](行为规范001.lean#L629) · [第 18 条 · 并列三项任务](条文补录1101.lean#L286) · [第 19 条 · 并列两项任务](条文补录1101.lean#L299) · [第 20 条 · 义务](行为规范001.lean#L633) · [第 21 条 · 义务](行为规范001.lean#L637) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 23 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 24 条 · 并列两项任务](条文补录1101.lean#L312) · [第 25 条 · 鼓励事项](条文补录1501.lean#L208) · [第 26 条 · 义务](行为规范001.lean#L641) · [第 27 条 · 义务](行为规范001.lean#L645) · [第 28 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 29 条 · 并列五项任务](条文补录1101.lean#L325) · [第 30 条 · 并列两项任务](条文补录1101.lean#L338) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L649) · [第 34 条 · 鼓励事项](条文补录1501.lean#L222) · [第 35 条 · 会同办理](条文补录1201.lean#L130) · [第 36 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 37 条 · 并列义务](条文补录401.lean#L67) · [第 38 条 · 义务](行为规范001.lean#L653) · [第 39 条 · 义务](行为规范001.lean#L657) · [第 40 条 · 制定编制主体](条文补录2201.lean#L38) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [42](杭州市全民健康促进条例.lean#L11) · [第 43 条 · 条件义务](条文补录401.lean#L80) · [第 44 条 · 义务](行为规范001.lean#L661) · [第 45 条 · 并列三项任务](条文补录1101.lean#L351) · [46](杭州市全民健康促进条例.lean#L45) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 48 条 · 推动职责核对](条文补录2801.lean#L104) · [第 49 条 · 义务](行为规范001.lean#L665) · [第 50 条 · 义务](行为规范001.lean#L669) · [第 51 条 · 义务](行为规范001.lean#L673) · [第 52 条 · 责任转致核对](条文补录3301.lean#L54) · [第 53 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 54 条 · 何时开始施行](条文补录001.lean#L457) |
| [杭州市全民健身条例](原文/杭州市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L194) · [第 3 条 · 各级职责](条文补录701.lean#L14) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 5 条 · 义务](行为规范001.lean#L680) · [第 6 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L684) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 11 条 · 阶段义务](条文补录501.lean#L106) · [第 12 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 各级职责](条文补录701.lean#L40) · [第 15 条 · 义务](行为规范001.lean#L688) · [第 16 条 · 阶段义务](条文补录501.lean#L119) · [第 17 条 · 两项禁止](条文补录601.lean#L131) · [18](杭州市全民健身条例.lean#L11) · [第 19 条 · 条件许可行为](条文补录901.lean#L77) · [第 20 条 · 各级职责](条文补录701.lean#L53) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 22 条 · 加强工作](条文补录1701.lean#L38) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 鼓励事项](条文补录1501.lean#L236) · [第 25 条 · 两项禁止](条文补录601.lean#L144) · [第 26 条 · 义务](行为规范001.lean#L692) · [第 27 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L11) · [28](杭州市全民健身条例.lean#L25) · [第 29 条 · 罚款区间](数值规则.lean#L52) · [第 30 条 · 分句条件义务](条文补录601.lean#L157) · [第 31 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 32 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 33 条 · 何时开始施行](条文补录14201.lean#L87) |
| [杭州市公共场所控制吸烟条例](原文/杭州市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](杭州市公共场所控制吸烟条例.lean#L60) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 6 条 · 制定编制主体](条文补录2201.lean#L51) · [第 7 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 8 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [9](杭州市公共场所控制吸烟条例.lean#L78) · [第 10 条 · 分项义务](条文补录301.lean#L211) · [11](杭州市公共场所控制吸烟条例.lean#L11) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [16](杭州市公共场所控制吸烟条例.lean#L93) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L12) · [18](杭州市公共场所控制吸烟条例.lean#L114) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 20 条 · 分句条件禁止](条文补录601.lean#L170) · [第 21 条 · 义务](行为规范001.lean#L699) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [24](杭州市公共场所控制吸烟条例.lean#L142) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 26 条 · 罚款区间](条文补录001.lean#L470) · [第 27 条 · 罚款区间](数值规则.lean#L65) · [第 28 条 · 罚款区间](条文补录001.lean#L483) · [第 29 条 · 罚款区间](条文补录001.lean#L497) · [第 30 条 · 法律法规转致](条文补录1001.lean#L39) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L40) · [34](杭州市公共场所控制吸烟条例.lean#L27) · [第 35 条 · 何时开始施行](条文补录001.lean#L511) |
| [杭州市公共汽车客运管理条例](原文/杭州市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L233) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 分工和事项分别核对](条文补录14806.lean#L10) · [第 5 条 · 并列原则核对](条文补录1401.lean#L91) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 7 条 · 义务](行为规范001.lean#L706) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 11 条 · 明确事项核对](条文补录3001.lean#L25) · [第 12 条 · 数量下限](条文补录101.lean#L36) · [第 13 条 · 阶段义务](条文补录501.lean#L132) · [第 14 条 · 条件许可行为](条文补录901.lean#L90) · [第 15 条 · 可选办理方式](条文补录3101.lean#L124) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 17 条 · 并列义务](条文补录401.lean#L93) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L710) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 21 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L714) · [第 23 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 必经手续要求](条文补录3501.lean#L13) · [26](杭州市公共汽车客运管理条例.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L718) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 30 条 · 数量上限](条文补录101.lean#L47) · [第 31 条 · 阶段义务](条文补录501.lean#L145) · [第 32 条 · 全部条件](条文补录001.lean#L524) · [第 33 条 · 数量上限](条文补录101.lean#L61) · [第 34 条 · 日数余量](条文补录001.lean#L544) · [第 35 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 36 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 37 条 · 义务与禁止](条文补录601.lean#L196) · [第 38 条 · 义务](行为规范001.lean#L722) · [第 39 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [40](杭州市公共汽车客运管理条例.lean#L33) · [第 41 条 · 全部条件](条文补录001.lean#L558) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 43 条 · 分项义务](条文补录301.lean#L249) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 45 条 · 办理程度核对](条文补录2501.lean#L65) · [第 46 条 · 依规办理核对](条文补录3801.lean#L26) · [第 47 条 · 任一情形](条文补录001.lean#L577) · [第 48 条 · 义务](行为规范001.lean#L726) · [第 49 条 · 义务](行为规范001.lean#L730) · [第 50 条 · 立即办理](条文补录1201.lean#L143) · [第 51 条 · 义务](行为规范001.lean#L734) · [第 52 条 · 义务](行为规范001.lean#L738) · [第 53 条 · 期限余量](数值规则.lean#L78) · [第 54 条 · 义务](行为规范001.lean#L742) · [第 55 条 · 义务](行为规范001.lean#L746) · [第 56 条 · 责任转致核对](条文补录3301.lean#L68) · [第 57 条 · 罚款区间](条文补录001.lean#L594) · [第 58 条 · 罚款区间](条文补录001.lean#L609) · [第 59 条 · 罚款区间](条文补录001.lean#L626) · [第 60 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 61 条 · 罚款区间](条文补录001.lean#L639) · [第 62 条 · 任一情形](条文补录001.lean#L652) · [第 63 条 · 何时开始施行](条文补录14201.lean#L101) |
| [杭州市公园管理条例](原文/杭州市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 公告发布主体](条文补录2201.lean#L64) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 4 条 · 制度运行与推行核对](条文补录14808.lean#L11) · [第 5 条 · 鼓励事项](条文补录1501.lean#L278) · [第 6 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L753) · [8](杭州市公园管理条例.lean#L11) · [第 9 条 · 规定要求核对](条文补录1401.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L757) · [第 11 条 · 普遍禁止](条文补录701.lean#L66) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 13 条 · 标准规范核对](条文补录1401.lean#L117) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 15 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 16 条 · 义务](行为规范001.lean#L761) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 18 条 · 义务](行为规范001.lean#L765) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [20](杭州市公园管理条例.lean#L28) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 22 条 · 法律法规转致](条文补录1001.lean#L65) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 25 条 · 决定审批主体](条文补录2201.lean#L77) · [第 26 条 · 义务](行为规范001.lean#L769) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 28 条 · 分项义务](条文补录301.lean#L270) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 31 条 · 禁止行为](条文补录001.lean#L670) · [第 32 条 · 罚款区间](数值规则.lean#L92) · [第 33 条 · 任一情形](条文补录001.lean#L690) · [第 34 条 · 任一情形](条文补录001.lean#L708) · [第 35 条 · 罚款区间](条文补录001.lean#L723) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 38 条 · 条文主体的权限与职责类型](条文补录32402.lean#L8) · [第 39 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 40 条 · 何时开始施行](条文补录14201.lean#L115) |
| [杭州市公安机关警务辅助人员管理规定](原文/杭州市公安机关警务辅助人员管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705) | 27 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 义务与禁止](条文补录601.lean#L209) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 6 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 7 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 9 条 · 条件义务](条文补录401.lean#L106) · [第 10 条 · 年满周岁](条文补录101.lean#L73) · [第 11 条 · 条文主体的权限与职责类型](条文补录32402.lean#L28) · [第 12 条 · 任一情形](条文补录001.lean#L738) · [第 13 条 · 并列两项任务](条文补录1101.lean#L364) · [第 14 条 · 义务](行为规范001.lean#L776) · [第 15 条 · 义务](行为规范001.lean#L780) · [第 16 条 · 义务](行为规范001.lean#L784) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L222) · [19](杭州市公安机关警务辅助人员管理规定.lean#L11) · [第 20 条 · 任一情形](条文补录001.lean#L756) · [第 21 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 22 条 · 义务](行为规范001.lean#L788) · [第 23 条 · 条件义务](条文补录401.lean#L119) · [24](杭州市公安机关警务辅助人员管理规定.lean#L36) · [第 25 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 26 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 27 条 · 何时开始施行](条文补录23801.lean#L14) |
| [杭州市公路条例](原文/杭州市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 并列三项任务](条文补录1101.lean#L377) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L795) · [第 8 条 · 组织实施主体](条文补录2201.lean#L90) · [第 9 条 · 日数余量](条文补录001.lean#L775) · [第 10 条 · 主体许可行为](条文补录901.lean#L103) · [第 11 条 · 分句条件义务](条文补录601.lean#L235) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 13 条 · 阶段义务](条文补录501.lean#L158) · [第 14 条 · 阶段义务](条文补录501.lean#L171) · [第 15 条 · 阶段义务](条文补录501.lean#L184) · [第 16 条 · 组织实施主体](条文补录2201.lean#L103) · [第 17 条 · 义务](行为规范001.lean#L799) · [第 18 条 · 义务](行为规范001.lean#L803) · [第 19 条 · 条件义务](条文补录401.lean#L132) · [20](杭州市公路条例.lean#L11) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 22 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 25 条 · 期限余量](数值规则.lean#L105) · [第 26 条 · 条件许可行为](条文补录901.lean#L116) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 28 条 · 办理管理主体](条文补录2201.lean#L116) · [第 29 条 · 主体权利行使](条文补录901.lean#L129) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 32 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 33 条 · 行使选择权的主体范围](条文补录27201.lean#L9) · [第 34 条 · 前件和对应事项之同时办理](条文补录19501.lean#L62) · [第 35 条 · 义务](行为规范001.lean#L807) · [第 36 条 · 义务](行为规范001.lean#L811) · [第 37 条 · 义务](行为规范001.lean#L815) · [第 38 条 · 义务](行为规范001.lean#L819) · [39](杭州市公路条例.lean#L34) · [第 40 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 41 条 · 罚款区间](条文补录001.lean#L789) · [第 42 条 · 罚款区间](条文补录001.lean#L802) · [第 43 条 · 罚款区间](条文补录001.lean#L815) · [第 44 条 · 任一情形](条文补录001.lean#L828) · [第 45 条 · 何时开始施行](条文补录14201.lean#L132) |
| [杭州市农村公路条例](原文/杭州市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L290) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L826) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 并列两项任务](条文补录1101.lean#L390) · [第 7 条 · 办理程度核对](条文补录2501.lean#L78) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 11 条 · 规划方案核对](条文补录1401.lean#L130) · [第 12 条 · 制定编制主体](条文补录2201.lean#L129) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 14 条 · 组织实施主体](条文补录2201.lean#L142) · [第 15 条 · 标准规范核对](条文补录1401.lean#L143) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 17 条 · 公示公开要求](条文补录2401.lean#L24) · [第 18 条 · 鼓励事项](条文补录1501.lean#L292) · [第 19 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 20 条 · 条件禁止](条文补录401.lean#L145) · [第 21 条 · 义务](行为规范001.lean#L830) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 23 条 · 直接负责事项](条文补录801.lean#L131) · [第 24 条 · 禁止](行为规范001.lean#L834) · [第 25 条 · 禁止](行为规范001.lean#L838) · [第 26 条 · 条件义务](条文补录401.lean#L158) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 29 条 · 并列行为核对](条文补录2301.lean#L68) · [第 30 条 · 明列依据与办理记录核对](条文补录14802.lean#L11) · [第 31 条 · 并列义务](条文补录401.lean#L171) · [第 32 条 · 并列行为核对](条文补录2301.lean#L82) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 34 条 · 鼓励事项](条文补录1501.lean#L306) · [第 35 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 36 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 39 条 · 义务](行为规范001.lean#L842) · [第 40 条 · 主体许可行为](条文补录901.lean#L142) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 42 条 · 责任转致核对](条文补录3301.lean#L96) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 44 条 · 罚款区间](数值规则.lean#L118) · [第 45 条 · 罚款区间](条文补录001.lean#L845) · [46](杭州市农村公路条例.lean#L11) · [47](杭州市农村公路条例.lean#L26) · [第 48 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 49 条 · 何时开始施行](条文补录001.lean#L858) |
| [杭州市农村集体经济组织财务管理规定](原文/杭州市农村集体经济组织财务管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L307) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 并列原则核对](条文补录1401.lean#L156) · [第 6 条 · 日数余量](条文补录001.lean#L871) · [第 7 条 · 适应关系核对](条文补录2701.lean#L64) · [第 8 条 · 数量下限](条文补录101.lean#L92) · [第 9 条 · 并列行为核对](条文补录2301.lean#L96) · [第 10 条 · 条件许可行为](条文补录901.lean#L155) · [11](杭州市农村集体经济组织财务管理规定.lean#L11) · [第 12 条 · 备选经办方的同案记录](条文补录12401.lean#L42) · [第 13 条 · 期限余量](数值规则.lean#L131) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 并列两项任务](条文补录1101.lean#L403) · [第 16 条 · 数量下限](条文补录101.lean#L105) · [第 17 条 · 义务](行为规范001.lean#L849) · [18](杭州市农村集体经济组织财务管理规定.lean#L41) · [第 19 条 · 责任转致核对](条文补录3301.lean#L110) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 21 条 · 何时开始施行](条文补录001.lean#L893) |
| [杭州市历史文化名城保护条例](原文/杭州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L325) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 5 条 · 明确事项核对](条文补录3001.lean#L51) · [第 6 条 · 机构职责及分工核对](条文补录14810.lean#L11) · [第 7 条 · 办理程度核对](条文补录2501.lean#L104) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 按项核对列明范围](条文补录9301.lean#L46) · [第 11 条 · 条件义务](条文补录401.lean#L184) · [第 12 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 13 条 · 列举条件择一核对](条文补录4201.lean#L25) · [第 14 条 · 列举条件择一核对](条文补录4201.lean#L39) · [第 15 条 · 义务](行为规范001.lean#L856) · [第 16 条 · 义务](行为规范001.lean#L860) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 18 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 20 条 · 数量下限](条文补录101.lean#L118) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 23 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [24](杭州市历史文化名城保护条例.lean#L11) · [第 25 条 · 征求职责核对](条文补录2801.lean#L130) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 29 条 · 主体权利行使](条文补录901.lean#L168) · [第 30 条 · 普遍禁止](条文补录701.lean#L79) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 32 条 · 单项政策用词核对](条文补录6401.lean#L29) · [33](杭州市历史文化名城保护条例.lean#L36) · [第 34 条 · 普遍禁止](条文补录701.lean#L92) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 36 条 · 工作日数余量](条文补录001.lean#L906) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 39 条 · 周期办理](条文补录1201.lean#L169) · [第 40 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 41 条 · 规定要求核对](条文补录1401.lean#L182) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L261) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 44 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 45 条 · 责任转致核对](条文补录3301.lean#L124) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 47 条 · 罚款区间](条文补录001.lean#L920) · [第 48 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 49 条 · 罚款区间](条文补录001.lean#L933) · [第 50 条 · 罚款区间](条文补录001.lean#L946) · [第 51 条 · 罚款区间](条文补录001.lean#L959) · [第 52 条 · 罚款区间](条文补录001.lean#L972) · [第 53 条 · 罚款区间](数值规则.lean#L146) · [第 54 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 55 条 · 何时开始施行](条文补录14201.lean#L146) |
| [杭州市国有土地上房屋征收与补偿条例](原文/杭州市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L341) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 4 条 · 并列义务](条文补录401.lean#L197) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 6 条 · 义务](行为规范001.lean#L867) · [第 7 条 · 义务](行为规范001.lean#L871) · [第 8 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 10 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 12 条 · 事后履责分支核对](条文补录3701.lean#L96) · [第 13 条 · 数量上限](条文补录101.lean#L131) · [第 14 条 · 日数余量](条文补录001.lean#L985) · [第 15 条 · 分句条件义务](条文补录601.lean#L287) · [第 16 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 17 条 · 分项义务](条文补录301.lean#L358) · [第 18 条 · 数量下限](条文补录101.lean#L144) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 20 条 · 阶段义务](条文补录501.lean#L197) · [21](杭州市国有土地上房屋征收与补偿条例.lean#L11) · [第 22 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 23 条 · 期限余量](数值规则.lean#L159) · [第 24 条 · 制定文件](条文补录1601.lean#L129) · [第 25 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 26 条 · 分句条件义务](条文补录601.lean#L300) · [第 27 条 · 日数余量](条文补录001.lean#L1003) · [第 28 条 · 条件义务](条文补录401.lean#L210) · [第 29 条 · 分句条件义务](条文补录601.lean#L313) · [第 30 条 · 制定编制主体](条文补录2201.lean#L155) · [第 31 条 · 日数余量](条文补录001.lean#L1018) · [第 32 条 · 阶段义务](条文补录501.lean#L210) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 34 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [35](杭州市国有土地上房屋征收与补偿条例.lean#L25) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 38 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 40 条 · 日数余量](条文补录001.lean#L1031) · [第 41 条 · 阶段义务](条文补录501.lean#L223) · [第 42 条 · 阶段义务](条文补录501.lean#L236) · [第 43 条 · 前件合读与禁止行为](条文补录15301.lean#L191) · [第 44 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 45 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 46 条 · 何时开始施行](条文补录14201.lean#L160) |
| [杭州市土地管理规定](原文/杭州市土地管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 登记备案要求](条文补录2401.lean#L37) · [第 7 条 · 义务](行为规范001.lean#L878) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 9 条 · 组织实施主体](条文补录2201.lean#L168) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 12 条 · 分句条件义务](条文补录601.lean#L326) · [第 13 条 · 分句条件义务](条文补录601.lean#L339) · [第 14 条 · 义务](行为规范001.lean#L882) · [第 15 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 17 条 · 条件义务](条文补录401.lean#L223) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 19 条 · 义务中的两个备选分支](条文补录11801.lean#L12) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 21 条 · 并列两项任务](条文补录1101.lean#L416) · [22](杭州市土地管理规定.lean#L11) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [24](杭州市土地管理规定.lean#L35) · [第 25 条 · 制定编制主体](条文补录2201.lean#L181) · [第 26 条 · 阶段义务](条文补录501.lean#L249) · [第 27 条 · 条件义务](条文补录401.lean#L236) · [第 28 条 · 周期办理](条文补录1201.lean#L182) · [第 29 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 31 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 33 条 · 义务与禁止](条文补录601.lean#L352) · [第 34 条 · 登记备案要求](条文补录2401.lean#L50) · [第 35 条 · 及时办理](条文补录1201.lean#L195) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 37 条 · 义务](行为规范001.lean#L886) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 39 条 · 罚款区间](数值规则.lean#L173) · [第 40 条 · 适用语境与行使权利](条文补录13801.lean#L45) · [第 41 条 · 倍数罚款](条文补录101.lean#L158) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 44 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 45 条 · 何时开始施行](条文补录14201.lean#L174) |
| [杭州市地名管理办法](原文/杭州市地名管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 列举前两项归类核对](条文补录14202.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 分项义务](条文补录301.lean#L386) · [第 6 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 8 条 · 制定编制主体](条文补录2201.lean#L194) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 11 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 12 条 · 决定审批主体](条文补录2201.lean#L207) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 14 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 15 条 · 决定审批主体](条文补录2201.lean#L220) · [第 16 条 · 决定审批主体](条文补录2201.lean#L233) · [第 17 条 · 决定审批主体](条文补录2201.lean#L246) · [第 18 条 · 列举情形之一](条文补录301.lean#L408) · [第 19 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [第 20 条 · 如实提供](条文补录1201.lean#L208) · [21](杭州市地名管理办法.lean#L11) · [第 22 条 · 期限余量](数值规则.lean#L186) · [第 23 条 · 工作日数余量](条文补录001.lean#L1046) · [第 24 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [25](杭州市地名管理办法.lean#L34) · [第 26 条 · 符合要求核对](条文补录3801.lean#L54) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 29 条 · 阶段义务](条文补录501.lean#L262) · [第 30 条 · 义务](行为规范001.lean#L893) · [第 31 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 34 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 37 条 · 分项禁止](条文补录301.lean#L430) · [第 38 条 · 责令事项及前提核对](条文补录14805.lean#L11) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 42 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 43 条 · 何时开始施行](条文补录18101.lean#L14) |
| [杭州市城乡规划条例](原文/杭州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 规定要求核对](条文补录1401.lean#L195) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L900) · [第 6 条 · 义务](行为规范001.lean#L904) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 8 条 · 义务](行为规范001.lean#L908) · [第 9 条 · 义务](行为规范001.lean#L912) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 11 条 · 规定要求核对](条文补录1401.lean#L208) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 16 条 · 分句条件义务](条文补录601.lean#L365) · [第 17 条 · 主体许可行为](条文补录901.lean#L181) · [第 18 条 · 阶段义务](条文补录501.lean#L275) · [第 19 条 · 义务](行为规范001.lean#L916) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 21 条 · 条件义务](条文补录401.lean#L249) · [第 22 条 · 分句条件义务](条文补录601.lean#L378) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 24 条 · 条件权利行使](条文补录901.lean#L194) · [第 25 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 26 条 · 事后履责分支核对](条文补录3701.lean#L124) · [第 27 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 28 条 · 条件义务](条文补录401.lean#L262) · [第 29 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 30 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 32 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 33 条 · 义务](行为规范001.lean#L920) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 35 条 · 条件义务](条文补录401.lean#L275) · [36](杭州市城乡规划条例.lean#L11) · [37](杭州市城乡规划条例.lean#L29) · [第 38 条 · 条件禁止](条文补录401.lean#L288) · [第 39 条 · 义务](行为规范001.lean#L924) · [第 40 条 · 数量上限](条文补录101.lean#L172) · [第 41 条 · 数量上限](条文补录101.lean#L186) · [第 42 条 · 数量上限](条文补录101.lean#L197) · [第 43 条 · 阶段义务](条文补录501.lean#L288) · [第 44 条 · 义务](行为规范001.lean#L928) · [第 45 条 · 期限余量](数值规则.lean#L200) · [第 46 条 · 义务](行为规范001.lean#L932) · [第 47 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 48 条 · 列举情形之一](条文补录301.lean#L450) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 50 条 · 罚款区间](条文补录001.lean#L1060) · [第 51 条 · 罚款区间](条文补录001.lean#L1074) · [第 52 条 · 罚款区间](条文补录001.lean#L1087) · [第 53 条 · 日数余量](条文补录001.lean#L1100) · [第 54 条 · 何时开始施行](条文补录14201.lean#L188) |
| [杭州市城市供水管理条例](原文/杭州市城市供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 义务](行为规范001.lean#L939) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 8 条 · 办理管理主体](条文补录2201.lean#L259) · [第 9 条 · 义务](行为规范001.lean#L943) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 13 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L84) · [第 14 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 15 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 17 条 · 明确事项核对](条文补录3001.lean#L64) · [18](杭州市城市供水管理条例.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 20 条 · 会同分工核对](条文补录4401.lean#L12) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 22 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L947) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 25 条 · 禁止](行为规范001.lean#L951) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 29 条 · 指定事件之后的办理记录](条文补录14807.lean#L10) · [第 30 条 · 数量下限](条文补录101.lean#L210) · [第 31 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 32 条 · 制定编制主体](条文补录2201.lean#L272) · [33](杭州市城市供水管理条例.lean#L86) · [第 34 条 · 义务](行为规范001.lean#L955) · [第 35 条 · 义务](行为规范001.lean#L959) · [第 36 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 37 条 · 条件下的义务与禁止](条文补录601.lean#L417) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 40 条 · 条件义务](条文补录401.lean#L301) · [41](杭州市城市供水管理条例.lean#L53) · [第 42 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 43 条 · 禁止行为](条文补录001.lean#L1114) · [第 44 条 · 擅自行为限制](条文补录1301.lean#L234) · [第 45 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 46 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 47 条 · 条件许可行为](条文补录901.lean#L207) · [第 48 条 · 前件和对应事项之同时办理](条文补录19501.lean#L98) · [第 49 条 · 主体许可行为](条文补录901.lean#L220) · [第 50 条 · 罚款区间](条文补录001.lean#L1130) · [第 51 条 · 任一情形](条文补录001.lean#L1149) · [第 52 条 · 罚款区间](数值规则.lean#L214) · [第 53 条 · 后续时点下的可选路径记录](条文补录12301.lean#L13) · [第 54 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 55 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 56 条 · 履职行为行政处分核对](条文补录3401.lean#L68) · [第 57 条 · 司法机关追究分支](条文补录1001.lean#L104) · [第 58 条 · 何时开始施行](条文补录18101.lean#L28) |
| [杭州市城市国际化促进条例](原文/杭州市城市国际化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L473) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 4 条 · 规定要求核对](条文补录1401.lean#L221) · [第 5 条 · 明确事项核对](条文补录3001.lean#L77) · [第 6 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L23) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 9 条 · 义务](行为规范001.lean#L27) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [13](杭州市城市国际化促进条例.lean#L11) · [14](杭州市城市国际化促进条例.lean#L70) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [17](杭州市城市国际化促进条例.lean#L84) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 20 条 · 并列三项任务](条文补录1101.lean#L429) · [第 21 条 · 义务](行为规范001.lean#L31) · [第 22 条 · 并列四项任务](条文补录1101.lean#L442) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 24 条 · 并列两项任务](条文补录1101.lean#L455) · [第 25 条 · 明示途径核对](条文补录2701.lean#L77) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [27](杭州市城市国际化促进条例.lean#L40) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 义务](行为规范001.lean#L35) · [第 30 条 · 义务](行为规范001.lean#L39) · [第 31 条 · 条件义务](条文补录401.lean#L314) · [第 32 条 · 推进职责核对](条文补录2801.lean#L169) · [第 33 条 · 并列三项任务](条文补录1101.lean#L468) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L334) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [第 36 条 · 鼓励事项](条文补录1501.lean#L362) · [第 37 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 38 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 39 条 · 并列两项任务](条文补录1101.lean#L481) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 42 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 46 条 · 义务](行为规范001.lean#L43) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 48 条 · 逐年办理](条文补录1201.lean#L234) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 51 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 52 条 · 公示公开要求](条文补录2401.lean#L63) · [第 53 条 · 义务](行为规范001.lean#L47) · [第 54 条 · 义务](行为规范001.lean#L51) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 57 条 · 鼓励事项](条文补录1501.lean#L376) · [第 58 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 59 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 60 条 · 何时开始施行](条文补录14201.lean#L202) |
| [杭州市城市地下管线建设管理条例](原文/杭州市城市地下管线建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L489) · [第 3 条 · 并列原则核对](条文补录1401.lean#L234) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 鼓励事项](条文补录1501.lean#L390) · [第 7 条 · 义务](行为规范001.lean#L966) · [第 8 条 · 明示途径核对](条文补录2701.lean#L90) · [第 9 条 · 配套单阶段核对](条文补录5601.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L970) · [第 11 条 · 义务](行为规范001.lean#L974) · [12](杭州市城市地下管线建设管理条例.lean#L11) · [第 13 条 · 会同办理](条文补录1201.lean#L247) · [第 14 条 · 条件义务](条文补录401.lean#L327) · [第 15 条 · 分句条件义务](条文补录601.lean#L430) · [第 16 条 · 条件禁止](条文补录401.lean#L340) · [第 17 条 · 义务](行为规范001.lean#L978) · [第 18 条 · 阶段义务](条文补录501.lean#L301) · [第 19 条 · 条件许可行为](条文补录901.lean#L233) · [第 20 条 · 分项义务](条文补录301.lean#L507) · [第 21 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 22 条 · 义务](行为规范001.lean#L982) · [第 23 条 · 义务](行为规范001.lean#L986) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L245) · [第 26 条 · 条件义务](条文补录401.lean#L353) · [27](杭州市城市地下管线建设管理条例.lean#L37) · [第 28 条 · 义务](行为规范001.lean#L990) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 30 条 · 义务](行为规范001.lean#L994) · [第 31 条 · 组织职责核对](条文补录2801.lean#L208) · [第 32 条 · 条件义务](条文补录401.lean#L366) · [第 33 条 · 及时办理](条文补录1201.lean#L260) · [第 34 条 · 立即办理](条文补录1201.lean#L273) · [第 35 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 36 条 · 义务](行为规范001.lean#L998) · [第 37 条 · 义务](行为规范001.lean#L1002) · [第 38 条 · 规定要求核对](条文补录1401.lean#L247) · [第 39 条 · 义务](行为规范001.lean#L1006) · [第 40 条 · 责任转致核对](条文补录3301.lean#L166) · [第 41 条 · 罚款区间](数值规则.lean#L234) · [第 42 条 · 限期指令核对](条文补录2601.lean#L12) · [第 43 条 · 罚款区间](条文补录001.lean#L1170) · [第 44 条 · 罚款区间](条文补录001.lean#L1183) · [第 45 条 · 限期指令核对](条文补录2601.lean#L26) · [第 46 条 · 何时开始施行](条文补录001.lean#L1196) |
| [杭州市城市房地产开发经营管理若干规定](原文/杭州市城市房地产开发经营管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 直接负责事项](条文补录801.lean#L266) · [第 4 条 · 义务](行为规范001.lean#L1013) · [第 5 条 · 期限余量](数值规则.lean#L247) · [6](杭州市城市房地产开发经营管理若干规定.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 8 条 · 义务](行为规范001.lean#L1017) · [第 9 条 · 义务](行为规范001.lean#L1021) · [第 10 条 · 义务](行为规范001.lean#L1025) · [第 11 条 · 阶段义务](条文补录501.lean#L314) · [第 12 条 · 分项义务](条文补录301.lean#L527) · [第 13 条 · 全部条件](条文补录001.lean#L1209) · [第 14 条 · 分句条件义务](条文补录601.lean#L443) · [第 15 条 · 日数余量](条文补录001.lean#L1228) · [第 16 条 · 义务](行为规范001.lean#L1029) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L103) · [18](杭州市城市房地产开发经营管理若干规定.lean#L33) · [第 19 条 · 义务](行为规范001.lean#L1033) · [第 20 条 · 责任转致核对](条文补录3301.lean#L180) · [第 21 条 · 罚款区间](条文补录001.lean#L1243) · [第 22 条 · 转引依据与办理记录](条文补录14203.lean#L10) |
| [杭州市城市绿化管理条例](原文/杭州市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 直接负责事项](条文补录801.lean#L281) · [第 4 条 · 主体许可行为](条文补录901.lean#L246) · [第 5 条 · 并列五项任务](条文补录1101.lean#L494) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L1040) · [第 8 条 · 义务](行为规范001.lean#L1044) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 10 条 · 制定编制主体](条文补录2201.lean#L285) · [第 11 条 · 主体许可行为](条文补录901.lean#L259) · [第 12 条 · 并列行为核对](条文补录2301.lean#L110) · [第 13 条 · 条件义务](条文补录401.lean#L379) · [第 14 条 · 日数余量](条文补录001.lean#L1256) · [第 15 条 · 配套多阶段核对](条文补录5601.lean#L24) · [16](杭州市城市绿化管理条例.lean#L11) · [第 17 条 · 并列义务](条文补录401.lean#L392) · [第 18 条 · 明示途径核对](条文补录2701.lean#L116) · [第 19 条 · 分句条件义务](条文补录601.lean#L456) · [第 20 条 · 数量上限](条文补录101.lean#L221) · [第 21 条 · 禁止行为](条文补录001.lean#L1270) · [第 22 条 · 通知告知要求](条文补录2401.lean#L76) · [第 23 条 · 禁止分支的明文例外](条文补录15005.lean#L12) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 26 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 27 条 · 并列义务](条文补录401.lean#L405) · [第 28 条 · 分句条件义务](条文补录601.lean#L469) · [第 29 条 · 义务](行为规范001.lean#L1048) · [第 30 条 · 义务](行为规范001.lean#L1052) · [第 31 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 32 条 · 加强工作](条文补录1701.lean#L103) · [第 33 条 · 罚款区间](数值规则.lean#L260) · [第 34 条 · 倍数罚款](条文补录101.lean#L233) · [第 35 条 · 罚款区间](条文补录001.lean#L1288) · [第 36 条 · 倍数罚款](条文补录101.lean#L247) · [第 37 条 · 倍数罚款](条文补录101.lean#L261) · [第 38 条 · 倍数罚款](条文补录101.lean#L275) · [第 39 条 · 倍数罚款](条文补录101.lean#L289) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [41](杭州市城市绿化管理条例.lean#L30) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 45 条 · 何时开始施行](条文补录14201.lean#L216) |
| [杭州市城市轨道交通管理条例](原文/杭州市城市轨道交通管理条例.md) | [法源](https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=67161) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L44) · [第 2 条 · 地域和事项](条文补录48101.lean#L72) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录48101.lean#L98) · [第 4 条 · 并列原则核对](条文补录48101.lean#L125) · [第 5 条 · 加强工作](条文补录48101.lean#L149) · [第 6 条 · 直接负责事项](条文补录48101.lean#L172) · [第 7 条 · 明示办理依据核对](条文补录48101.lean#L196) · [第 8 条 · 应为事项正反记录核对](条文补录48101.lean#L223) · [第 9 条 · 鼓励与支持事项](条文补录48101.lean#L274) · [第 10 条 · 正向行为及其限定核对](条文补录48101.lean#L299) · [第 11 条 · 办理程度核对](条文补录48101.lean#L327) · [第 12 条 · 阶段义务](条文补录48101.lean#L354) · [第 13 条 · 同案两步履行核对](条文补录48101.lean#L402) · [第 14 条 · 层级权限核对](条文补录48101.lean#L429) · [第 15 条 · 分句条件义务](条文补录48101.lean#L457) · [第 16 条 · 条件义务](条文补录48101.lean#L510) · [第 17 条 · 并列义务](条文补录48101.lean#L550) · [第 18 条 · 阶段义务](条文补录48101.lean#L367) · [第 19 条 · 规定要求核对](条文补录48101.lean#L588) · [第 20 条 · 依明示要求办理](条文补录48101.lean#L612) · [第 21 条 · 直接禁止行为](条文补录48101.lean#L637) · [第 22 条 · 阶段义务](条文补录48101.lean#L380) · [第 23 条 · 应为事项正反记录核对](条文补录48101.lean#L243) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录48101.lean#L661) · [第 25 条 · 另有规定例外核对](条文补录48101.lean#L688) · [第 26 条 · 按引导语核对前两项的归属](条文补录48101.lean#L713) · [第 27 条 · 明示主体的整句履行义务](条文补录48101.lean#L740) · [第 28 条 · 组织职责核对](条文补录48101.lean#L803) · [第 29 条 · 分句条件义务](条文补录48101.lean#L470) · [第 30 条 · 依指定依据办理](条文补录48101.lean#L828) · [第 31 条 · 分句条件义务](条文补录48101.lean#L483) · [第 32 条 · 条件禁止](条文补录48101.lean#L855) · [第 33 条 · 并列义务](条文补录48101.lean#L563) · [第 34 条 · 条件义务](条文补录48101.lean#L523) · [第 35 条 · 首项核对办理要求](条文补录48101.lean#L879) · [第 36 条 · 对字限定与同案行为核对](条文补录48101.lean#L910) · [37](杭州市城市轨道交通管理条例.lean#L11) · [38](杭州市城市轨道交通管理条例.lean#L27) · [第 39 条 · 禁止行为](条文补录48101.lean#L937) · [第 40 条 · 禁止行为](条文补录48101.lean#L954) · [第 41 条 · 逐项禁令核对](条文补录48101.lean#L990) · [第 42 条 · 分项核对（市级目录职责）](条文补录48101.lean#L1012) · [第 43 条 · 分项核对（行政监督职责）](条文补录48101.lean#L1035) · [第 44 条 · 分项核对（通行秩序）](条文补录48101.lean#L1060) · [第 45 条 · 分项核对（设施设置）](条文补录48101.lean#L1089) · [第 46 条 · 工作日数余量](条文补录48101.lean#L1124) · [第 47 条 · 并列三项任务](条文补录48101.lean#L1150) · [第 48 条 · 明示主体的整句履行义务](条文补录48101.lean#L757) · [第 49 条 · 分项核对（记录管理）](条文补录48101.lean#L1169) · [第 50 条 · 周期办理](条文补录48101.lean#L1204) · [第 51 条 · 纳入或列入事项](条文补录48101.lean#L1228) · [第 52 条 · 明示主体的整句履行义务](条文补录48101.lean#L774) · [第 53 条 · 同一主体整组行为的履行义务](条文补录48101.lean#L1251) · [第 54 条 · 及时办理](条文补录48101.lean#L1280) · [第 55 条 · 及时办理](条文补录48101.lean#L1293) · [第 56 条 · 前件合读与履行义务](条文补录48101.lean#L1316) · [第 57 条 · 法律法规转致](条文补录48101.lean#L1346) · [第 58 条 · 任一情形](条文补录48101.lean#L1371) · [第 59 条 · 任一情形](条文补录48101.lean#L1387) · [第 60 条 · 分项核对（停运告知）](条文补录48101.lean#L1424) · [第 61 条 · 任一情形](条文补录48101.lean#L1403) · [第 62 条 · 罚款区间](条文补录48101.lean#L1459) · [第 63 条 · 罚款区间](条文补录48101.lean#L1475) · [第 64 条 · 罚款上限](条文补录48101.lean#L1513) · [第 65 条 · 罚款区间](条文补录48101.lean#L1488) · [第 66 条 · 履职行为处分核对](条文补录48101.lean#L1535) · [第 67 条 · 何时开始施行](条文补录48101.lean#L1561) |
| [杭州市大型群众性活动安全管理规定](原文/杭州市大型群众性活动安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371) | 25 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 条件义务](条文补录401.lean#L418) · [第 4 条 · 并列四项任务](条文补录1101.lean#L507) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 9 条 · 分句条件义务](条文补录601.lean#L482) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 11 条 · 分项义务](条文补录301.lean#L547) · [第 12 条 · 期限余量](数值规则.lean#L273) · [13](杭州市大型群众性活动安全管理规定.lean#L11) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [15](杭州市大型群众性活动安全管理规定.lean#L40) · [第 16 条 · 义务](行为规范001.lean#L1059) · [第 17 条 · 条件禁止](条文补录401.lean#L431) · [第 18 条 · 条件禁止](条文补录401.lean#L444) · [19](杭州市大型群众性活动安全管理规定.lean#L67) · [第 20 条 · 立即办理](条文补录1201.lean#L286) · [第 21 条 · 责任转致核对](条文补录3301.lean#L194) · [第 22 条 · 罚款区间](条文补录001.lean#L1301) · [第 23 条 · 罚款区间](条文补录001.lean#L1314) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 25 条 · 何时开始施行](条文补录14201.lean#L230) |
| [杭州市大运河世界文化遗产保护条例](原文/杭州市大运河世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 5 条 · 义务](行为规范001.lean#L1066) · [第 6 条 · 义务](行为规范001.lean#L1070) · [第 7 条 · 直接负责事项](条文补录801.lean#L296) · [第 8 条 · 鼓励事项](条文补录1501.lean#L404) · [第 9 条 · 并列两项任务](条文补录1101.lean#L520) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 11 条 · 分句条件禁止](条文补录601.lean#L495) · [第 12 条 · 规划方案核对](条文补录1401.lean#L273) · [第 13 条 · 义务](行为规范001.lean#L1074) · [第 14 条 · 条件义务](条文补录401.lean#L457) · [15](杭州市大运河世界文化遗产保护条例.lean#L11) · [第 16 条 · 协调关系核对](条文补录2701.lean#L129) · [第 17 条 · 期限余量](数值规则.lean#L289) · [第 18 条 · 可选行为记录](条文补录9901.lean#L69) · [第 19 条 · 协调关系核对](条文补录2701.lean#L142) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 21 条 · 并列四项任务](条文补录1101.lean#L533) · [第 22 条 · 并列两项任务](条文补录1101.lean#L546) · [23](杭州市大运河世界文化遗产保护条例.lean#L42) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 27 条 · 义务](行为规范001.lean#L1078) · [第 28 条 · 分句条件义务](条文补录601.lean#L508) · [第 29 条 · 义务](行为规范001.lean#L1082) · [第 30 条 · 义务](行为规范001.lean#L1086) · [第 31 条 · 并列原则核对](条文补录1401.lean#L286) · [第 32 条 · 规划方案核对](条文补录1401.lean#L299) · [第 33 条 · 并列四项任务](条文补录1101.lean#L559) · [第 34 条 · 法律法规转致](条文补录1001.lean#L130) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 36 条 · 何时开始施行](条文补录14201.lean#L244) |
| [杭州市学前教育促进条例](原文/杭州市学前教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L568) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 各级职责](条文补录701.lean#L118) · [第 6 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 7 条 · 会同办理](条文补录1201.lean#L299) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 9 条 · 阶段义务](条文补录501.lean#L327) · [10](杭州市学前教育促进条例.lean#L11) · [第 11 条 · 会同职责核对](条文补录2801.lean#L221) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 15 条 · 期限余量](数值规则.lean#L303) · [第 16 条 · 条件义务](条文补录401.lean#L470) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 18 条 · 义务](行为规范001.lean#L1093) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 20 条 · 义务](行为规范001.lean#L1097) · [第 21 条 · 义务](行为规范001.lean#L1101) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 23 条 · 义务](行为规范001.lean#L1105) · [第 24 条 · 义务](行为规范001.lean#L1109) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 26 条 · 义务](行为规范001.lean#L1113) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [28](杭州市学前教育促进条例.lean#L29) · [第 29 条 · 制定编制主体](条文补录2201.lean#L298) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 31 条 · 制定编制主体](条文补录2201.lean#L311) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 34 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 38 条 · 逐项权利行使核对](条文补录7901.lean#L49) · [第 39 条 · 逐年办理](条文补录1201.lean#L325) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 41 条 · 义务](行为规范001.lean#L1117) · [第 42 条 · 直接负责事项](条文补录801.lean#L326) · [第 43 条 · 并列义务](条文补录401.lean#L483) · [第 44 条 · 义务](行为规范001.lean#L1121) · [第 45 条 · 义务](行为规范001.lean#L1125) · [第 46 条 · 义务](行为规范001.lean#L1129) · [第 47 条 · 加强工作](条文补录1701.lean#L116) · [第 48 条 · 义务](行为规范001.lean#L1133) · [第 49 条 · 责任转致核对](条文补录3301.lean#L208) · [第 50 条 · 限期指令核对](条文补录2601.lean#L40) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 52 条 · 罚款区间](条文补录001.lean#L1327) · [第 53 条 · 任一情形](条文补录001.lean#L1344) · [第 54 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 55 条 · 罚款区间](条文补录001.lean#L1361) · [第 56 条 · 何时开始施行](条文补录14201.lean#L258) |
| [杭州市安全生产监督管理条例](原文/杭州市安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L79) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 7 条 · 职责分工事项](条文补录801.lean#L341) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L181) · [第 9 条 · 层级履行核对](条文补录4701.lean#L58) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 11 条 · 并列三项任务](条文补录1101.lean#L572) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L335) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 14 条 · 义务](行为规范001.lean#L1140) · [第 15 条 · 义务](行为规范001.lean#L1144) · [第 16 条 · 义务](行为规范001.lean#L1148) · [17](杭州市安全生产监督管理条例.lean#L60) · [第 18 条 · 义务](行为规范001.lean#L1152) · [第 19 条 · 加强工作力度核对](条文补录14814.lean#L13) · [第 20 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L1156) · [第 22 条 · 义务](行为规范001.lean#L1160) · [第 23 条 · 义务](行为规范001.lean#L1164) · [24](杭州市安全生产监督管理条例.lean#L11) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L521) · [26](杭州市安全生产监督管理条例.lean#L33) · [第 27 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 29 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 30 条 · 义务](行为规范001.lean#L1168) · [第 31 条 · 义务](行为规范001.lean#L1172) · [第 32 条 · 义务](行为规范001.lean#L1176) · [第 33 条 · 立即办理](条文补录1201.lean#L338) · [第 34 条 · 逐年办理](条文补录1201.lean#L351) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 36 条 · 规定要求核对](条文补录1401.lean#L312) · [第 37 条 · 分项义务](条文补录301.lean#L586) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 39 条 · 条件义务](条文补录401.lean#L496) · [第 40 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 41 条 · 义务](行为规范001.lean#L1180) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L222) · [第 43 条 · 罚款区间](条文补录001.lean#L1374) · [第 44 条 · 罚款区间](条文补录001.lean#L1387) · [第 45 条 · 罚款区间](条文补录001.lean#L1400) · [第 46 条 · 罚款区间](条文补录001.lean#L1413) · [第 47 条 · 罚款区间](条文补录001.lean#L1426) · [第 48 条 · 罚款区间](数值规则.lean#L318) · [第 49 条 · 罚款区间](条文补录001.lean#L1440) · [第 50 条 · 罚款区间](条文补录001.lean#L1453) · [第 51 条 · 列举情形之一](条文补录301.lean#L607) · [第 52 条 · 罚款区间](条文补录001.lean#L1466) · [第 53 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 55 条 · 何时开始施行](条文补录14201.lean#L272) |
| [杭州市实施《中华人民共和国城市居民委员会组织法》办法](原文/杭州市实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 3 条 · 协助职责核对](条文补录2801.lean#L260) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [7](杭州市实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [第 8 条 · 可选行为记录](条文补录9901.lean#L88) · [第 9 条 · 所据情况和办理记录](条文补录10901.lean#L80) · [第 10 条 · 义务](行为规范001.lean#L58) · [第 11 条 · 年满周岁](条文补录101.lean#L303) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 13 条 · 过半数](条文补录101.lean#L315) · [第 14 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L62) · [第 16 条 · 制定编制主体](条文补录2201.lean#L324) · [第 17 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [19](杭州市实施《中华人民共和国城市居民委员会组织法》办法.lean#L28) · [第 20 条 · 清单职权适用](条文补录2001.lean#L83) · [第 21 条 · 义务](行为规范001.lean#L66) · [第 22 条 · 过半数](条文补录101.lean#L331) · [第 23 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L62) · [第 24 条 · 决定审批主体](条文补录2201.lean#L337) · [第 25 条 · 可选行为记录](条文补录9901.lean#L107) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 27 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 28 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 30 条 · 可选办理方式](条文补录3101.lean#L166) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 33 条 · 支持职责核对](条文补录2801.lean#L286) · [第 34 条 · 义务](行为规范001.lean#L70) · [第 35 条 · 办理管理主体](条文补录2201.lean#L350) · [第 36 条 · 择一事由和适用性核对](条文补录7901.lean#L66) · [第 37 条 · 义务](行为规范001.lean#L74) · [第 38 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 39 条 · 何时开始施行](条文补录14201.lean#L286) |
| [杭州市客运出租汽车管理条例](原文/杭州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b) | 57 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L626) · [第 3 条 · 并列三项任务](条文补录1101.lean#L585) · [第 4 条 · 鼓励事项](条文补录1501.lean#L418) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 6 条 · 主体许可行为](条文补录901.lean#L272) · [第 7 条 · 义务](行为规范002.lean#L12) · [第 8 条 · 义务](行为规范002.lean#L16) · [第 9 条 · 日数余量](条文补录001.lean#L1479) · [第 10 条 · 任一情形](条文补录001.lean#L1495) · [第 11 条 · 工作日数余量](条文补录001.lean#L1512) · [12](杭州市客运出租汽车管理条例.lean#L11) · [第 13 条 · 工作日数余量](条文补录001.lean#L1533) · [第 14 条 · 列举情形之一](条文补录301.lean#L643) · [第 15 条 · 工作日数余量](条文补录001.lean#L1553) · [第 16 条 · 期限余量](数值规则.lean#L331) · [第 17 条 · 任一情形](条文补录001.lean#L1573) · [18](杭州市客运出租汽车管理条例.lean#L28) · [第 19 条 · 全部条件](条文补录001.lean#L1590) · [第 20 条 · 工作日数余量](条文补录001.lean#L1609) · [第 21 条 · 义务](行为规范002.lean#L20) · [第 22 条 · 为字限定与同案行为核对](条文补录8101.lean#L71) · [第 23 条 · 提前量](条文补录101.lean#L345) · [第 24 条 · 日数余量](条文补录001.lean#L1622) · [第 25 条 · 分项义务](条文补录301.lean#L664) · [第 26 条 · 分项义务](条文补录301.lean#L687) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 28 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 30 条 · 分项义务](条文补录301.lean#L711) · [第 31 条 · 分项义务](条文补录301.lean#L730) · [第 32 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 33 条 · 任一情形](条文补录001.lean#L1644) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 35 条 · 可选办理方式](条文补录3101.lean#L180) · [第 36 条 · 提前量](条文补录101.lean#L356) · [第 37 条 · 分项义务](条文补录301.lean#L752) · [第 38 条 · 并列两项任务](条文补录1101.lean#L598) · [第 39 条 · 工作日数余量](条文补录001.lean#L1660) · [第 40 条 · 义务](行为规范002.lean#L24) · [第 41 条 · 义务](行为规范002.lean#L28) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 43 条 · 义务](行为规范002.lean#L32) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 45 条 · 法律法规转致](条文补录1001.lean#L156) · [第 46 条 · 罚款区间](条文补录001.lean#L1679) · [第 47 条 · 任一情形](条文补录001.lean#L1695) · [第 48 条 · 罚款区间](条文补录001.lean#L1714) · [第 49 条 · 罚款区间](条文补录001.lean#L1731) · [第 50 条 · 任一情形](条文补录001.lean#L1744) · [第 51 条 · 罚款区间](条文补录001.lean#L1760) · [第 52 条 · 任一情形](条文补录001.lean#L1786) · [第 53 条 · 任一情形](条文补录001.lean#L1801) · [第 54 条 · 任一情形](条文补录001.lean#L1817) · [第 55 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 57 条 · 何时开始施行](条文补录001.lean#L1835) |
| [杭州市富阳新登古城墙保护条例](原文/杭州市富阳新登古城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范002.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 分项义务](条文补录301.lean#L771) · [第 7 条 · 义务](行为规范002.lean#L43) · [第 8 条 · 义务](行为规范002.lean#L47) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 10 条 · 义务](行为规范002.lean#L51) · [第 11 条 · 义务](行为规范002.lean#L55) · [第 12 条 · 及时办理](条文补录1201.lean#L364) · [13](杭州市富阳新登古城墙保护条例.lean#L11) · [第 14 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 15 条 · 条件下的两项禁止](条文补录601.lean#L547) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 17 条 · 协调关系核对](条文补录2701.lean#L168) · [第 18 条 · 协调关系核对](条文补录2701.lean#L181) · [第 19 条 · 义务](行为规范002.lean#L59) · [20](杭州市富阳新登古城墙保护条例.lean#L26) · [第 21 条 · 义务](行为规范002.lean#L63) · [第 22 条 · 义务](行为规范002.lean#L67) · [第 23 条 · 义务](行为规范002.lean#L71) · [第 24 条 · 义务](行为规范002.lean#L75) · [第 25 条 · 加强工作](条文补录1701.lean#L142) · [第 26 条 · 并列义务](条文补录401.lean#L522) · [第 27 条 · 义务](行为规范002.lean#L79) · [第 28 条 · 罚款区间](数值规则.lean#L349) · [第 29 条 · 何时开始施行](条文补录001.lean#L1848) |
| [杭州市居住区配套设施建设管理条例](原文/杭州市居住区配套设施建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 条件义务](条文补录401.lean#L535) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 7 条 · 义务](行为规范002.lean#L86) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 10 条 · 阶段义务](条文补录501.lean#L340) · [第 11 条 · 阶段义务](条文补录501.lean#L353) · [第 12 条 · 义务](行为规范002.lean#L90) · [第 13 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 14 条 · 日数余量](条文补录001.lean#L1861) · [第 15 条 · 条件义务](条文补录401.lean#L548) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 18 条 · 阶段义务](条文补录501.lean#L366) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 20 条 · 另有规定转致核对](条文补录3301.lean#L236) · [21](杭州市居住区配套设施建设管理条例.lean#L11) · [22](杭州市居住区配套设施建设管理条例.lean#L33) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 24 条 · 办理管理主体](条文补录2201.lean#L363) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 26 条 · 罚款区间](数值规则.lean#L363) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 29 条 · 何时开始施行](条文补录14201.lean#L303) |
| [杭州市居家养老服务条例](原文/杭州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L791) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 5 条 · 分项义务](条文补录301.lean#L808) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 7 条 · 分项义务](条文补录301.lean#L830) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 同一义务下的连续要求记录](条文补录14803.lean#L11) · [第 10 条 · 会同办理](条文补录1201.lean#L377) · [第 11 条 · 阶段义务](条文补录501.lean#L379) · [12](杭州市居家养老服务条例.lean#L11) · [第 13 条 · 阶段义务](条文补录501.lean#L392) · [第 14 条 · 阶段义务](条文补录501.lean#L405) · [15](杭州市居家养老服务条例.lean#L34) · [第 16 条 · 数量下限](条文补录101.lean#L374) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 18 条 · 鼓励事项](条文补录1501.lean#L432) · [第 19 条 · 支持事项](条文补录1501.lean#L446) · [第 20 条 · 义务](行为规范002.lean#L97) · [第 21 条 · 机构身份与应办事项记录](条文补录14811.lean#L10) · [第 22 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 23 条 · 义务](行为规范002.lean#L101) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 25 条 · 义务](行为规范002.lean#L105) · [第 26 条 · 条件义务](条文补录401.lean#L561) · [第 27 条 · 鼓励事项](条文补录1501.lean#L460) · [第 28 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 31 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L233) · [35](杭州市居家养老服务条例.lean#L68) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 37 条 · 支持事项](条文补录1501.lean#L474) · [第 38 条 · 义务](行为规范002.lean#L109) · [第 39 条 · 同句分段核对义务与可选行为](条文补录14813.lean#L12) · [第 40 条 · 义务](行为规范002.lean#L113) · [第 41 条 · 义务与禁止](条文补录601.lean#L560) · [第 42 条 · 并列两项任务](条文补录1101.lean#L611) · [第 43 条 · 义务](行为规范002.lean#L117) · [第 44 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 45 条 · 法律法规转致](条文补录1001.lean#L169) · [第 46 条 · 罚款区间](数值规则.lean#L377) · [第 47 条 · 罚款区间](条文补录001.lean#L1874) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 49 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 50 条 · 何时开始施行](条文补录001.lean#L1887) |
| [杭州市工会劳动法律监督条例](原文/杭州市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 3 条 · 地域和事项](条文补录301.lean#L850) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 5 条 · 原则适用核对](条文补录3801.lean#L96) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 8 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 9 条 · 按项核对明列职责](条文补录9301.lean#L182) · [第 10 条 · 及时办理](条文补录1201.lean#L390) · [第 11 条 · 制定编制主体](条文补录2201.lean#L376) · [第 12 条 · 清单义务适用](条文补录2001.lean#L97) · [第 13 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 14 条 · 阶段义务](条文补录501.lean#L418) · [第 15 条 · 日数余量](条文补录001.lean#L1900) · [第 16 条 · 期限余量](数值规则.lean#L390) · [17](杭州市工会劳动法律监督条例.lean#L11) · [18](杭州市工会劳动法律监督条例.lean#L33) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 20 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 23 条 · 何时开始施行](条文补录14201.lean#L317) |
| [杭州市市政公用事业特许经营条例](原文/杭州市市政公用事业特许经营条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 同版术语及简称与属类核对](条文补录10801.lean#L63) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 5 条 · 并列原则核对](条文补录1401.lean#L325) · [第 6 条 · 鼓励事项](条文补录1501.lean#L488) · [第 7 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [9](杭州市市政公用事业特许经营条例.lean#L54) · [第 10 条 · 清单许可适用](条文补录2001.lean#L111) · [第 11 条 · 可选办理方式](条文补录3101.lean#L208) · [12](杭州市市政公用事业特许经营条例.lean#L11) · [第 13 条 · 全部条件](条文补录001.lean#L1920) · [第 14 条 · 分项义务](条文补录301.lean#L866) · [第 15 条 · 分项义务](条文补录301.lean#L892) · [第 16 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L9) · [第 17 条 · 数量上限](条文补录101.lean#L394) · [18](杭州市市政公用事业特许经营条例.lean#L27) · [第 19 条 · 阶段义务](条文补录501.lean#L431) · [第 20 条 · 逐项权利核对](条文补录4301.lean#L76) · [第 21 条 · 分句条件义务](条文补录601.lean#L573) · [第 22 条 · 禁止行为](条文补录001.lean#L1939) · [第 23 条 · 可选办理方式](条文补录3101.lean#L222) · [第 24 条 · 义务](行为规范002.lean#L124) · [第 25 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 26 条 · 及时办理](条文补录1201.lean#L403) · [第 27 条 · 义务](行为规范002.lean#L128) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 29 条 · 会同办理](条文补录1201.lean#L416) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 31 条 · 分项义务](条文补录301.lean#L923) · [第 32 条 · 阶段义务](条文补录501.lean#L444) · [第 33 条 · 义务](行为规范002.lean#L132) · [第 34 条 · 条件义务](条文补录401.lean#L574) · [第 35 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 36 条 · 逐年办理](条文补录1201.lean#L429) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 39 条 · 条件义务](条文补录401.lean#L587) · [第 40 条 · 任一情形](条文补录001.lean#L1960) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 43 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 44 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 45 条 · 何时开始施行](条文补录14201.lean#L331) |
| [杭州市市政设施管理条例](原文/杭州市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 4 条 · 职责分工事项](条文补录801.lean#L401) · [第 5 条 · 义务](行为规范002.lean#L139) · [第 6 条 · 条件义务](条文补录401.lean#L600) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 8 条 · 义务](行为规范002.lean#L143) · [第 9 条 · 义务](行为规范002.lean#L147) · [第 10 条 · 规定要求核对](条文补录1401.lean#L338) · [第 11 条 · 阶段义务](条文补录501.lean#L457) · [第 12 条 · 阶段义务](条文补录501.lean#L470) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L220) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 16 条 · 条件义务](条文补录401.lean#L613) · [第 17 条 · 分项禁止](条文补录301.lean#L948) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 19 条 · 条件义务](条文补录401.lean#L626) · [第 20 条 · 列举情形之一](条文补录301.lean#L978) · [第 21 条 · 提前量](条文补录101.lean#L405) · [22](杭州市市政设施管理条例.lean#L11) · [第 23 条 · 条件义务](条文补录401.lean#L639) · [第 24 条 · 条件义务](条文补录401.lean#L652) · [第 25 条 · 列明范围的单向归入](条文补录19401.lean#L52) · [26](杭州市市政设施管理条例.lean#L43) · [第 27 条 · 并列行为核对](条文补录2301.lean#L124) · [第 28 条 · 禁止行为](条文补录001.lean#L1985) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L113) · [第 30 条 · 办理程度核对](条文补录2501.lean#L221) · [第 31 条 · 列举情形之一](条文补录301.lean#L996) · [第 32 条 · 条件义务](条文补录401.lean#L665) · [第 33 条 · 条件义务](条文补录401.lean#L678) · [第 34 条 · 分句条件禁止](条文补录601.lean#L586) · [第 35 条 · 列明范围的单向归入](条文补录19401.lean#L74) · [第 36 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 38 条 · 条件义务](条文补录401.lean#L691) · [第 39 条 · 禁止行为](条文补录001.lean#L2009) · [第 40 条 · 义务](行为规范002.lean#L151) · [第 41 条 · 制定文件](条文补录1601.lean#L259) · [第 42 条 · 列明范围的单向归入](条文补录19401.lean#L96) · [第 43 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 44 条 · 禁止行为](条文补录001.lean#L2029) · [第 45 条 · 责任转致核对](条文补录3301.lean#L250) · [第 46 条 · 罚款上限](条文补录101.lean#L426) · [第 47 条 · 罚款区间](数值规则.lean#L405) · [第 48 条 · 罚款区间](条文补录001.lean#L2051) · [第 49 条 · 何时开始施行](条文补录14201.lean#L345) |
| [杭州市建筑垃圾管理条例](原文/杭州市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L1014) · [3](杭州市建筑垃圾管理条例.lean#L59) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 条件义务](条文补录401.lean#L704) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L442) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 11 条 · 并列行为核对](条文补录2301.lean#L138) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [13](杭州市建筑垃圾管理条例.lean#L11) · [第 14 条 · 义务](行为规范002.lean#L158) · [第 15 条 · 工作日数余量](条文补录001.lean#L2069) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 17 条 · 义务](行为规范002.lean#L162) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L612) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 20 条 · 分项义务](条文补录301.lean#L1031) · [第 21 条 · 分项义务](条文补录301.lean#L1051) · [第 22 条 · 分句条件义务](条文补录601.lean#L625) · [第 23 条 · 条件义务](条文补录401.lean#L717) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 25 条 · 义务](行为规范002.lean#L166) · [第 26 条 · 分项义务](条文补录301.lean#L1068) · [第 27 条 · 分项义务](条文补录301.lean#L1088) · [第 28 条 · 分项义务](条文补录301.lean#L1107) · [第 29 条 · 并列义务](条文补录401.lean#L730) · [第 30 条 · 分项义务](条文补录301.lean#L1126) · [第 31 条 · 分项义务](条文补录301.lean#L1146) · [32](杭州市建筑垃圾管理条例.lean#L30) · [第 33 条 · 支持事项](条文补录1501.lean#L502) · [第 34 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 35 条 · 并列义务](条文补录401.lean#L743) · [第 36 条 · 义务](行为规范002.lean#L170) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 38 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 39 条 · 周期办理](条文补录1201.lean#L455) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 41 条 · 义务](行为规范002.lean#L174) · [第 42 条 · 义务](行为规范002.lean#L178) · [第 43 条 · 责任转致核对](条文补录3301.lean#L264) · [第 44 条 · 罚款区间](条文补录001.lean#L2082) · [第 45 条 · 罚款区间](条文补录001.lean#L2095) · [第 46 条 · 罚款区间](条文补录001.lean#L2108) · [第 47 条 · 罚款区间](数值规则.lean#L423) · [第 48 条 · 罚款区间](条文补录001.lean#L2121) · [第 49 条 · 罚款区间](条文补录001.lean#L2136) · [第 50 条 · 何时开始施行](条文补录001.lean#L2149) |
| [杭州市建设工程施工安全管理条例](原文/杭州市建设工程施工安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [2](杭州市建设工程施工安全管理条例.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录14809.lean#L10) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 规定要求核对](条文补录1401.lean#L351) · [第 6 条 · 并列义务](条文补录401.lean#L756) · [第 7 条 · 义务](行为规范002.lean#L185) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [9](杭州市建设工程施工安全管理条例.lean#L30) · [第 10 条 · 义务](行为规范002.lean#L189) · [第 11 条 · 并列行为核对](条文补录2301.lean#L152) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 13 条 · 阶段义务](条文补录501.lean#L483) · [第 14 条 · 并列两项任务](条文补录1101.lean#L624) · [第 15 条 · 义务](行为规范002.lean#L193) · [第 16 条 · 并列义务](条文补录401.lean#L769) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 18 条 · 义务](行为规范002.lean#L197) · [第 19 条 · 条件义务](条文补录401.lean#L782) · [第 20 条 · 义务](行为规范002.lean#L201) · [第 21 条 · 阶段义务](条文补录501.lean#L496) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L236) · [第 23 条 · 禁止](行为规范002.lean#L205) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 25 条 · 条件禁止](条文补录401.lean#L795) · [第 26 条 · 义务](行为规范002.lean#L209) · [第 27 条 · 职责分工事项](条文补录801.lean#L431) · [第 28 条 · 阶段义务](条文补录501.lean#L509) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 30 条 · 义务](行为规范002.lean#L213) · [第 31 条 · 阶段义务](条文补录501.lean#L522) · [第 32 条 · 义务](行为规范002.lean#L217) · [第 33 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 34 条 · 并列义务](条文补录401.lean#L808) · [第 35 条 · 义务](行为规范002.lean#L221) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 37 条 · 法律法规转致](条文补录1001.lean#L208) · [第 38 条 · 罚款区间](条文补录001.lean#L2162) · [第 39 条 · 罚款区间](条文补录001.lean#L2175) · [第 40 条 · 罚款区间](条文补录001.lean#L2188) · [第 41 条 · 罚款区间](条文补录001.lean#L2201) · [第 42 条 · 罚款区间](条文补录001.lean#L2214) · [第 43 条 · 罚款区间](条文补录001.lean#L2227) · [第 44 条 · 罚款区间](数值规则.lean#L436) · [第 45 条 · 罚款区间](条文补录001.lean#L2240) · [第 46 条 · 罚款区间](条文补录001.lean#L2253) · [第 47 条 · 罚款区间](条文补录001.lean#L2266) · [第 48 条 · 罚款区间](条文补录001.lean#L2279) · [第 49 条 · 罚款区间](条文补录001.lean#L2292) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 51 条 · 制定编制主体](条文补录2201.lean#L389) · [第 52 条 · 何时开始施行](条文补录14201.lean#L359) |
| [杭州市建设工程消防管理规定](原文/杭州市建设工程消防管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [2](杭州市建设工程消防管理规定.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L446) · [第 4 条 · 标准规范核对](条文补录1401.lean#L364) · [第 5 条 · 标准规范核对](条文补录1401.lean#L377) · [第 6 条 · 编制文件](条文补录1601.lean#L272) · [第 7 条 · 义务](行为规范002.lean#L228) · [第 8 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 9 条 · 义务](行为规范002.lean#L232) · [第 10 条 · 条件义务](条文补录401.lean#L821) · [第 11 条 · 鼓励事项](条文补录1501.lean#L516) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 13 条 · 数量下限](条文补录101.lean#L441) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L468) · [15](杭州市建设工程消防管理规定.lean#L33) · [第 16 条 · 处罚转致核对](条文补录3301.lean#L278) · [第 17 条 · 罚款区间](数值规则.lean#L449) · [第 18 条 · 罚款区间](条文补录001.lean#L2305) · [第 19 条 · 任一情形](条文补录001.lean#L2321) · [第 20 条 · 何时开始施行](条文补录14401.lean#L14) |
| [杭州市征收集体所有土地房屋补偿条例](原文/杭州市征收集体所有土地房屋补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L461) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 5 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 6 条 · 并列行为核对](条文补录2301.lean#L166) · [第 7 条 · 数量上限](条文补录101.lean#L457) · [第 8 条 · 阶段义务](条文补录501.lean#L535) · [第 9 条 · 如实提供](条文补录1201.lean#L481) · [第 10 条 · 标准规范核对](条文补录1401.lean#L390) · [11](杭州市征收集体所有土地房屋补偿条例.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L285) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L407) · [第 14 条 · 并列义务](条文补录401.lean#L834) · [第 15 条 · 完整前件与排除分支](条文补录13201.lean#L62) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 17 条 · 日数余量](条文补录001.lean#L2341) · [第 18 条 · 条件义务](条文补录401.lean#L847) · [19](杭州市征收集体所有土地房屋补偿条例.lean#L26) · [第 20 条 · 择一事由和适用性核对](条文补录7901.lean#L84) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [22](杭州市征收集体所有土地房屋补偿条例.lean#L55) · [第 23 条 · 制定编制主体](条文补录2201.lean#L402) · [第 24 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 25 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L130) · [26](杭州市征收集体所有土地房屋补偿条例.lean#L69) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 28 条 · 罚款区间](数值规则.lean#L462) · [第 29 条 · 司法机关追究分支](条文补录1001.lean#L234) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [32](杭州市征收集体所有土地房屋补偿条例.lean#L83) · [第 33 条 · 可选参照与事项核对](条文补录8501.lean#L179) · [第 34 条 · 何时开始施行](条文补录14201.lean#L373) |
| [杭州市志愿服务条例](原文/杭州市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L285) · [5](杭州市志愿服务条例.lean#L11) · [第 6 条 · 职责清单中适用项目的记录](条文补录12801.lean#L46) · [第 7 条 · 分句条件义务](条文补录601.lean#L664) · [第 8 条 · 并列行为核对](条文补录2301.lean#L180) · [第 9 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 10 条 · 义务](行为规范001.lean#L81) · [第 11 条 · 清单权利适用](条文补录2001.lean#L125) · [第 12 条 · 逐项要求的履行记录](条文补录12801.lean#L63) · [13](杭州市志愿服务条例.lean#L54) · [第 14 条 · 可选行为记录](条文补录9901.lean#L126) · [15](杭州市志愿服务条例.lean#L27) · [第 16 条 · 可选行为记录](条文补录9901.lean#L145) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 18 条 · 阶段义务](条文补录501.lean#L548) · [第 19 条 · 条件许可行为](条文补录901.lean#L298) · [第 20 条 · 义务](行为规范001.lean#L85) · [第 21 条 · 并列两项任务](条文补录1101.lean#L637) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 24 条 · 鼓励事项](条文补录1501.lean#L530) · [第 25 条 · 条件许可行为](条文补录901.lean#L311) · [第 26 条 · 普遍禁止](条文补录701.lean#L196) · [第 27 条 · 何时开始施行](条文补录14201.lean#L387) |
| [杭州市慈善促进条例](原文/杭州市慈善促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 4 条 · 条件义务](条文补录401.lean#L860) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 6 条 · 主体许可行为](条文补录901.lean#L324) · [第 7 条 · 义务](行为规范002.lean#L239) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L544) · [第 9 条 · 鼓励事项](条文补录1501.lean#L558) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 11 条 · 鼓励事项](条文补录1501.lean#L586) · [第 12 条 · 工作日数余量](条文补录001.lean#L2355) · [第 13 条 · 鼓励事项](条文补录1501.lean#L600) · [第 14 条 · 义务](行为规范002.lean#L243) · [第 15 条 · 加强工作](条文补录1701.lean#L155) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 18 条 · 加强工作](条文补录1701.lean#L168) · [第 19 条 · 鼓励事项](条文补录1501.lean#L614) · [第 20 条 · 义务](行为规范002.lean#L247) · [第 21 条 · 义务](行为规范002.lean#L251) · [22](杭州市慈善促进条例.lean#L11) · [23](杭州市慈善促进条例.lean#L30) · [第 24 条 · 罚款区间](数值规则.lean#L475) · [第 25 条 · 何时开始施行](条文补录001.lean#L2370) |
| [杭州市户外广告设施和招牌指示牌管理条例](原文/杭州市户外广告设施和招牌指示牌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 直接负责事项](条文补录801.lean#L476) · [5](杭州市户外广告设施和招牌指示牌管理条例.lean#L11) · [第 6 条 · 规划方案核对](条文补录1401.lean#L403) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 8 条 · 制定编制主体](条文补录2201.lean#L415) · [第 9 条 · 明确事项核对](条文补录3001.lean#L90) · [10](杭州市户外广告设施和招牌指示牌管理条例.lean#L28) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 12 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L873) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 15 条 · 清单义务适用](条文补录2001.lean#L139) · [第 16 条 · 工作日数余量](条文补录001.lean#L2383) · [第 17 条 · 数量上限](条文补录101.lean#L475) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L286) · [第 19 条 · 分项义务](条文补录301.lean#L1164) · [第 20 条 · 工作日数余量](条文补录001.lean#L2398) · [第 21 条 · 办理管理主体](条文补录2201.lean#L428) · [第 22 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 23 条 · 分项义务](条文补录301.lean#L1184) · [第 24 条 · 分项义务](条文补录301.lean#L1207) · [第 25 条 · 期限余量](数值规则.lean#L488) · [第 26 条 · 日数余量](条文补录001.lean#L2412) · [第 27 条 · 数量下限](条文补录101.lean#L486) · [第 28 条 · 日数余量](条文补录001.lean#L2426) · [第 29 条 · 日数余量](条文补录001.lean#L2440) · [第 30 条 · 责任转致核对](条文补录3301.lean#L292) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 32 条 · 罚款区间](条文补录001.lean#L2454) · [第 33 条 · 罚款区间](条文补录001.lean#L2468) · [第 34 条 · 罚款区间](条文补录001.lean#L2481) · [第 35 条 · 罚款区间](条文补录001.lean#L2495) · [第 36 条 · 罚款区间](条文补录001.lean#L2508) · [第 37 条 · 罚款区间](条文补录001.lean#L2521) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 39 条 · 罚款区间](条文补录001.lean#L2534) · [第 40 条 · 罚款区间](条文补录001.lean#L2547) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L425) · [第 42 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 43 条 · 可选参照与事项核对](条文补录8501.lean#L235) · [第 44 条 · 何时开始施行](条文补录27401.lean#L14) |
| [杭州市房屋使用安全管理条例](原文/杭州市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 3 条 · 并列原则核对](条文补录1401.lean#L416) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 村居委员会职责](条文补录701.lean#L209) · [第 7 条 · 义务](行为规范002.lean#L258) · [第 8 条 · 并列两项任务](条文补录1101.lean#L650) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 10 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 11 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 14 条 · 条件义务](条文补录401.lean#L886) · [15](杭州市房屋使用安全管理条例.lean#L11) · [第 16 条 · 直接负责事项](条文补录801.lean#L506) · [第 17 条 · 阶段义务](条文补录501.lean#L561) · [第 18 条 · 分句条件义务](条文补录601.lean#L690) · [第 19 条 · 条件义务](条文补录401.lean#L899) · [第 20 条 · 义务](行为规范002.lean#L262) · [第 21 条 · 义务](行为规范002.lean#L266) · [第 22 条 · 条件义务](条文补录401.lean#L912) · [第 23 条 · 期限余量](数值规则.lean#L501) · [第 24 条 · 任一情形](条文补录001.lean#L2560) · [第 25 条 · 条件义务](条文补录401.lean#L925) · [第 26 条 · 列举情形之一](条文补录301.lean#L1226) · [第 27 条 · 条件义务](条文补录401.lean#L938) · [第 28 条 · 条件义务](条文补录401.lean#L951) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L299) · [30](杭州市房屋使用安全管理条例.lean#L32) · [第 31 条 · 日数余量](条文补录001.lean#L2577) · [第 32 条 · 整句前提与禁止行为](条文补录27101.lean#L11) · [第 33 条 · 立即办理](条文补录1201.lean#L494) · [第 34 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 35 条 · 条件义务](条文补录401.lean#L964) · [第 36 条 · 日数余量](条文补录002.lean#L14) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 38 条 · 义务](行为规范002.lean#L270) · [第 39 条 · 及时办理](条文补录1201.lean#L507) · [第 40 条 · 责任转致核对](条文补录3301.lean#L306) · [第 41 条 · 罚款区间](条文补录002.lean#L28) · [第 42 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 43 条 · 罚款区间](条文补录002.lean#L41) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 45 条 · 何时开始施行](条文补录14201.lean#L401) |
| [杭州市政府投资项目管理条例](原文/杭州市政府投资项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 3 条 · 原则适用核对](条文补录3801.lean#L110) · [第 4 条 · 并列行为核对](条文补录2301.lean#L194) · [第 5 条 · 义务](行为规范002.lean#L277) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 7 条 · 义务](行为规范002.lean#L281) · [第 8 条 · 周期办理](条文补录1201.lean#L520) · [第 9 条 · 主体许可行为](条文补录901.lean#L337) · [第 10 条 · 义务](行为规范002.lean#L285) · [11](杭州市政府投资项目管理条例.lean#L11) · [第 12 条 · 义务](行为规范002.lean#L289) · [第 13 条 · 并列行为核对](条文补录2301.lean#L208) · [第 14 条 · 义务](行为规范002.lean#L293) · [第 15 条 · 义务](行为规范002.lean#L297) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 17 条 · 列举情形之一](条文补录301.lean#L1245) · [第 18 条 · 义务事项明示除外核对](条文补录8601.lean#L47) · [19](杭州市政府投资项目管理条例.lean#L28) · [第 20 条 · 明确事项核对](条文补录3001.lean#L103) · [第 21 条 · 行动优先性核对](条文补录2501.lean#L312) · [第 22 条 · 组织实施主体](条文补录2201.lean#L441) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 24 条 · 义务](行为规范002.lean#L301) · [第 25 条 · 分句条件义务](条文补录601.lean#L703) · [第 26 条 · 条件义务](条文补录401.lean#L977) · [第 27 条 · 并列行为核对](条文补录2301.lean#L222) · [第 28 条 · 完整前件与排除分支](条文补录13201.lean#L96) · [第 29 条 · 义务](行为规范002.lean#L305) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L533) · [第 31 条 · 并列行为核对](条文补录2301.lean#L236) · [第 32 条 · 并列行为核对](条文补录2301.lean#L250) · [第 33 条 · 制定编制主体](条文补录2201.lean#L454) · [第 34 条 · 义务](行为规范002.lean#L309) · [第 35 条 · 义务](行为规范002.lean#L313) · [第 36 条 · 周期办理](条文补录1201.lean#L546) · [第 37 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 39 条 · 义务](行为规范002.lean#L317) · [第 40 条 · 并列行为核对](条文补录2301.lean#L264) · [第 41 条 · 规定要求核对](条文补录1401.lean#L429) · [第 42 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 43 条 · 责任转致核对](条文补录3301.lean#L320) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L249) · [第 45 条 · 何时开始施行](条文补录002.lean#L54) |
| [杭州市数字贸易促进条例](原文/杭州市数字贸易促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1264) · [第 3 条 · 并列原则核对](条文补录1401.lean#L442) · [第 4 条 · 义务](行为规范001.lean#L92) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [7](杭州市数字贸易促进条例.lean#L11) · [第 8 条 · 并列五项任务](条文补录1101.lean#L663) · [第 9 条 · 支持事项](条文补录1501.lean#L628) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 11 条 · 义务](行为规范001.lean#L96) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 13 条 · 明示途径核对](条文补录2701.lean#L233) · [第 14 条 · 鼓励事项](条文补录1501.lean#L642) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 16 条 · 并列四项任务](条文补录1101.lean#L676) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 18 条 · 鼓励事项](条文补录1501.lean#L656) · [第 19 条 · 支持事项](条文补录1501.lean#L670) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 21 条 · 义务](行为规范001.lean#L100) · [第 22 条 · 义务](行为规范001.lean#L104) · [第 23 条 · 支持事项](条文补录1501.lean#L684) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 26 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 27 条 · 职责分工事项](条文补录801.lean#L536) · [第 28 条 · 层级履行核对](条文补录4701.lean#L73) · [第 29 条 · 义务](行为规范001.lean#L108) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 31 条 · 鼓励事项](条文补录1501.lean#L698) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 35 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 38 条 · 根据实际情况办理](条文补录1801.lean#L194) · [39](杭州市数字贸易促进条例.lean#L26) · [第 40 条 · 鼓励事项](条文补录1501.lean#L712) · [第 41 条 · 义务](行为规范001.lean#L112) · [第 42 条 · 义务](行为规范001.lean#L116) · [第 43 条 · 义务](行为规范001.lean#L120) · [第 44 条 · 义务](行为规范001.lean#L124) · [第 45 条 · 加强工作](条文补录1701.lean#L181) · [第 46 条 · 并列两项任务](条文补录1101.lean#L689) · [第 47 条 · 义务](行为规范001.lean#L128) · [第 48 条 · 何时开始施行](条文补录14201.lean#L415) |
| [杭州市数据流通交易促进条例](原文/杭州市数据流通交易促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L96) · [第 4 条 · 义务](行为规范002.lean#L324) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [11](杭州市数据流通交易促进条例.lean#L11) · [12](杭州市数据流通交易促进条例.lean#L28) · [第 13 条 · 并列两项任务](条文补录1101.lean#L702) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L284) · [第 16 条 · 义务](行为规范002.lean#L328) · [第 17 条 · 鼓励事项](条文补录1501.lean#L726) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L334) · [第 19 条 · 鼓励和支持措施的记录](条文补录21101.lean#L107) · [第 20 条 · 鼓励事项](条文补录1501.lean#L740) · [第 21 条 · 义务](行为规范002.lean#L332) · [第 22 条 · 支持事项](条文补录1501.lean#L754) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 26 条 · 义务](行为规范002.lean#L336) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 30 条 · 支持事项](条文补录1501.lean#L768) · [第 31 条 · 并列五项任务](条文补录1101.lean#L715) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 33 条 · 义务](行为规范002.lean#L340) · [第 34 条 · 鼓励事项](条文补录1501.lean#L782) · [第 35 条 · 义务](行为规范002.lean#L344) · [第 36 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 37 条 · 何时开始施行](条文补录002.lean#L67) |
| [杭州市文明行为促进条例](原文/杭州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录301.lean#L1281) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 4 条 · 分项义务](条文补录301.lean#L1297) · [第 5 条 · 办理程度核对](条文补录2501.lean#L338) · [第 6 条 · 工作措施与目标分列核对](条文补录14815.lean#L12) · [第 7 条 · 义务](行为规范002.lean#L351) · [第 8 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 9 条 · 规定要求核对](条文补录1401.lean#L455) · [10](杭州市文明行为促进条例.lean#L11) · [第 11 条 · 义务](行为规范002.lean#L355) · [第 12 条 · 义务](行为规范002.lean#L359) · [第 13 条 · 义务](行为规范002.lean#L363) · [第 14 条 · 义务](行为规范002.lean#L367) · [第 15 条 · 适用语境与履行义务](条文补录14818.lean#L11) · [第 16 条 · 鼓励事项](条文补录1501.lean#L796) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L601) · [19](杭州市文明行为促进条例.lean#L60) · [第 20 条 · 两项措施逐项核对](条文补录14815.lean#L31) · [第 21 条 · 义务](行为规范002.lean#L371) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 23 条 · 义务](行为规范002.lean#L375) · [第 24 条 · 义务](行为规范002.lean#L379) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 26 条 · 义务](行为规范002.lean#L383) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 28 条 · 义务](行为规范002.lean#L387) · [第 29 条 · 义务](行为规范002.lean#L391) · [第 30 条 · 义务](行为规范002.lean#L395) · [第 31 条 · 将字限定与同案行为核对](条文补录8101.lean#L116) · [第 32 条 · 办理程度核对](条文补录2501.lean#L351) · [第 33 条 · 分句条件义务](条文补录601.lean#L716) · [第 34 条 · 同句分段核对权利与义务](条文补录14813.lean#L30) · [第 35 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 36 条 · 条件义务](条文补录401.lean#L990) · [第 37 条 · 条件许可行为](条文补录901.lean#L350) · [38](杭州市文明行为促进条例.lean#L28) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 40 条 · 并列四项任务](条文补录1101.lean#L728) · [第 41 条 · 机构身份与权利行使记录](条文补录14811.lean#L28) · [第 42 条 · 任一情形](条文补录002.lean#L80) · [第 43 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 44 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 45 条 · 何时开始施行](条文补录14201.lean#L429) |
| [杭州市文物保护管理若干规定](原文/杭州市文物保护管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5) | 27 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L192) · [第 2 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [5](杭州市文物保护管理若干规定.lean#L11) · [第 6 条 · 义务](行为规范002.lean#L402) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L299) · [10](杭州市文物保护管理若干规定.lean#L26) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L300) · [第 12 条 · 批准或同意等前提](条文补录501.lean#L574) · [第 13 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L1003) · [第 15 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 16 条 · 并列行为核对](条文补录2301.lean#L278) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 19 条 · 分句条件禁止](条文补录601.lean#L742) · [第 20 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 21 条 · 罚款区间](条文补录002.lean#L104) · [第 22 条 · 罚款区间](条文补录002.lean#L117) · [第 23 条 · 罚款区间](条文补录002.lean#L130) · [第 24 条 · 罚款区间](数值规则.lean#L514) · [第 25 条 · 罚款区间](条文补录002.lean#L143) · [第 26 条 · 罚款上限](条文补录101.lean#L498) · [第 27 条 · 何时开始施行](条文补录14201.lean#L443) |
| [杭州市旅游条例](原文/杭州市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1319) · [第 3 条 · 义务](行为规范002.lean#L409) · [第 4 条 · 加强工作](条文补录1701.lean#L194) · [第 5 条 · 并列两项任务](条文补录1101.lean#L741) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 7 条 · 并列两项任务](条文补录1101.lean#L754) · [第 8 条 · 义务](行为规范002.lean#L413) · [第 9 条 · 义务](行为规范002.lean#L417) · [第 10 条 · 义务](行为规范002.lean#L421) · [第 11 条 · 义务](行为规范002.lean#L425) · [第 12 条 · 并列行为核对](条文补录2301.lean#L292) · [第 13 条 · 并列三项任务](条文补录1101.lean#L767) · [第 14 条 · 推进职责核对](条文补录2801.lean#L312) · [第 15 条 · 义务](行为规范002.lean#L429) · [第 16 条 · 并列三项任务](条文补录1101.lean#L780) · [第 17 条 · 鼓励事项](条文补录1501.lean#L810) · [第 18 条 · 鼓励事项](条文补录1501.lean#L824) · [第 19 条 · 及时办理](条文补录1201.lean#L559) · [第 20 条 · 鼓励事项](条文补录1501.lean#L838) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L461) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 23 条 · 并列两项任务](条文补录1101.lean#L793) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 25 条 · 义务](行为规范002.lean#L433) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 27 条 · 并列两项任务](条文补录1101.lean#L806) · [第 28 条 · 统筹职责核对](条文补录2801.lean#L325) · [第 29 条 · 制定编制主体](条文补录2201.lean#L467) · [第 30 条 · 义务](行为规范002.lean#L437) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L377) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 33 条 · 征求职责核对](条文补录2801.lean#L338) · [第 34 条 · 并列行为核对](条文补录2301.lean#L306) · [第 35 条 · 并列原则核对](条文补录1401.lean#L468) · [第 36 条 · 规定要求核对](条文补录1401.lean#L481) · [第 37 条 · 禁止](行为规范002.lean#L441) · [38](杭州市旅游条例.lean#L11) · [第 39 条 · 逐项禁令核对](条文补录4301.lean#L108) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 41 条 · 义务](行为规范002.lean#L445) · [第 42 条 · 条件义务](条文补录401.lean#L1016) · [第 43 条 · 数量下限](条文补录101.lean#L509) · [第 44 条 · 任一情形](条文补录002.lean#L156) · [第 45 条 · 并列行为核对](条文补录2301.lean#L320) · [第 46 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L325) · [51](杭州市旅游条例.lean#L61) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 54 条 · 禁止](行为规范002.lean#L449) · [55](杭州市旅游条例.lean#L25) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 57 条 · 义务](行为规范002.lean#L453) · [第 58 条 · 义务](行为规范002.lean#L457) · [第 59 条 · 法律法规转致](条文补录1001.lean#L247) · [第 60 条 · 罚款区间](条文补录002.lean#L173) · [第 61 条 · 罚款区间](数值规则.lean#L527) · [第 62 条 · 罚款上限](条文补录101.lean#L522) · [第 63 条 · 罚款区间](条文补录002.lean#L186) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 65 条 · 同版引条前件](条文补录10201.lean#L30) · [第 66 条 · 清单许可适用](条文补录2001.lean#L153) · [第 67 条 · 履职行为处分核对](条文补录3401.lean#L138) · [第 68 条 · 何时开始施行](条文补录14201.lean#L460) |
| [杭州市智慧经济促进条例](原文/杭州市智慧经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L117) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 并列原则核对](条文补录1401.lean#L494) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 8 条 · 列明范围的单向归入](条文补录19401.lean#L118) · [第 9 条 · 并列原则核对](条文补录1401.lean#L507) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 12 条 · 条件义务](条文补录401.lean#L1029) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 14 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [17](杭州市智慧经济促进条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L135) · [第 19 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 21 条 · 并列两项任务](条文补录1101.lean#L819) · [第 22 条 · 明示途径核对](条文补录2701.lean#L259) · [第 23 条 · 并列四项任务](条文补录1101.lean#L832) · [第 24 条 · 并列三项任务](条文补录1101.lean#L845) · [第 25 条 · 并列两项任务](条文补录1101.lean#L858) · [第 26 条 · 明示途径核对](条文补录2701.lean#L272) · [第 27 条 · 明示途径核对](条文补录2701.lean#L285) · [第 28 条 · 并列两项任务](条文补录1101.lean#L871) · [第 29 条 · 并列两项任务](条文补录1101.lean#L884) · [第 30 条 · 并列四项任务](条文补录1101.lean#L897) · [第 31 条 · 并列两项任务](条文补录1101.lean#L910) · [第 32 条 · 并列两项任务](条文补录1101.lean#L923) · [第 33 条 · 并列两项任务](条文补录1101.lean#L936) · [第 34 条 · 义务](行为规范001.lean#L139) · [第 35 条 · 并列两项任务](条文补录1101.lean#L949) · [第 36 条 · 并列两项任务](条文补录1101.lean#L962) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L297) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 42 条 · 并列三项任务](条文补录1101.lean#L975) · [第 43 条 · 明示途径核对](条文补录2701.lean#L298) · [第 44 条 · 加强工作](条文补录1701.lean#L207) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [46](杭州市智慧经济促进条例.lean#L29) · [第 47 条 · 并列行为核对](条文补录2301.lean#L334) · [第 48 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 49 条 · 义务](行为规范001.lean#L143) · [第 50 条 · 主体权利行使](条文补录901.lean#L363) · [第 51 条 · 何时开始施行](条文补录14201.lean#L474) |
| [杭州市智能网联车辆测试与应用促进条例](原文/杭州市智能网联车辆测试与应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L132) · [第 3 条 · 并列原则核对](条文补录1401.lean#L520) · [第 4 条 · 义务](行为规范002.lean#L464) · [第 5 条 · 职责分工事项](条文补录801.lean#L551) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [7](杭州市智能网联车辆测试与应用促进条例.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L1042) · [第 9 条 · 符合要求核对](条文补录3801.lean#L124) · [第 10 条 · 清单义务适用](条文补录2001.lean#L167) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L585) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 13 条 · 规定要求核对](条文补录1401.lean#L533) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 15 条 · 数量上限](条文补录101.lean#L534) · [第 16 条 · 期限余量](数值规则.lean#L540) · [第 17 条 · 可选行为记录](条文补录9901.lean#L164) · [第 18 条 · 法律行政法规转致](条文补录1001.lean#L260) · [第 19 条 · 及时办理](条文补录1201.lean#L611) · [第 20 条 · 条件义务](条文补录401.lean#L1055) · [第 21 条 · 提前量](条文补录101.lean#L545) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 23 条 · 立即办理](条文补录1201.lean#L624) · [第 24 条 · 数量下限](条文补录101.lean#L558) · [第 25 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 26 条 · 立即办理](条文补录1201.lean#L637) · [第 27 条 · 条件许可行为](条文补录901.lean#L376) · [第 28 条 · 分句条件义务](条文补录601.lean#L781) · [第 29 条 · 列举情形之一](条文补录301.lean#L1337) · [第 30 条 · 列举情形之一](条文补录301.lean#L1365) · [31](杭州市智能网联车辆测试与应用促进条例.lean#L27) · [第 32 条 · 分项释义同一对象核对](条文补录9201.lean#L86) · [第 33 条 · 何时开始施行](条文补录002.lean#L199) |
| [杭州市机关运行资产管理规定](原文/杭州市机关运行资产管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L348) · [第 3 条 · 并列原则核对](条文补录1401.lean#L546) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L351) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L363) · [第 6 条 · 义务](行为规范002.lean#L471) · [7](杭州市机关运行资产管理规定.lean#L11) · [第 8 条 · 协调职责核对](条文补录2801.lean#L364) · [第 9 条 · 数量上限](条文补录101.lean#L571) · [第 10 条 · 义务与禁止](条文补录601.lean#L794) · [第 11 条 · 义务](行为规范002.lean#L475) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L376) · [第 13 条 · 条件许可行为](条文补录901.lean#L389) · [第 14 条 · 义务](行为规范002.lean#L479) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 16 条 · 机构身份与应办事项记录](条文补录15003.lean#L10) · [17](杭州市机关运行资产管理规定.lean#L31) · [第 18 条 · 鼓励事项](条文补录1501.lean#L852) · [第 19 条 · 义务](行为规范002.lean#L483) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 21 条 · 义务](行为规范002.lean#L487) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 23 条 · 义务](行为规范002.lean#L491) · [第 24 条 · 义务](行为规范002.lean#L495) · [第 25 条 · 工作日数余量](条文补录002.lean#L212) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L263) · [29](施行日期.lean#L1) |
| [杭州市机动车驾驶员培训管理条例](原文/杭州市机动车驾驶员培训管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [2](杭州市机动车驾驶员培训管理条例.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L566) · [第 4 条 · 并列原则核对](条文补录1401.lean#L559) · [第 5 条 · 并列原则核对](条文补录1401.lean#L572) · [第 6 条 · 义务](行为规范002.lean#L502) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 8 条 · 社会公开](条文补录1201.lean#L650) · [第 9 条 · 义务](行为规范002.lean#L506) · [第 10 条 · 义务](行为规范002.lean#L510) · [第 11 条 · 鼓励事项](条文补录1501.lean#L866) · [第 12 条 · 并列义务](条文补录401.lean#L1068) · [第 13 条 · 义务](行为规范002.lean#L514) · [第 14 条 · 规定要求核对](条文补录1401.lean#L585) · [第 15 条 · 义务](行为规范002.lean#L518) · [第 16 条 · 规定要求核对](条文补录1401.lean#L598) · [17](杭州市机动车驾驶员培训管理条例.lean#L27) · [第 18 条 · 义务](行为规范002.lean#L522) · [第 19 条 · 期限余量](数值规则.lean#L554) · [第 20 条 · 义务](行为规范002.lean#L526) · [第 21 条 · 义务](行为规范002.lean#L530) · [第 22 条 · 并列两项任务](条文补录1101.lean#L988) · [第 23 条 · 制定文件](条文补录1601.lean#L415) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 25 条 · 义务](行为规范002.lean#L534) · [第 26 条 · 义务](行为规范002.lean#L538) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 28 条 · 并列义务](条文补录401.lean#L1081) · [第 29 条 · 配合职责核对](条文补录2801.lean#L377) · [第 30 条 · 责任转致核对](条文补录3301.lean#L362) · [第 31 条 · 罚款区间](条文补录002.lean#L226) · [第 32 条 · 罚款区间](条文补录002.lean#L240) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 35 条 · 任一情形](条文补录002.lean#L253) · [第 36 条 · 何时开始施行](条文补录14201.lean#L488) |
| [杭州市档案管理条例](原文/杭州市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [3](杭州市档案管理条例.lean#L71) · [第 4 条 · 义务](行为规范002.lean#L545) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 6 条 · 各级职责](条文补录701.lean#L235) · [7](杭州市档案管理条例.lean#L81) · [第 8 条 · 义务](行为规范002.lean#L549) · [第 9 条 · 任一情形](条文补录002.lean#L273) · [第 10 条 · 普遍禁止](条文补录701.lean#L248) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 12 条 · 条件义务](条文补录401.lean#L1094) · [第 13 条 · 义务](行为规范002.lean#L553) · [第 14 条 · 义务](行为规范002.lean#L557) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 16 条 · 鼓励事项](条文补录1501.lean#L880) · [17](杭州市档案管理条例.lean#L11) · [18](杭州市档案管理条例.lean#L27) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L663) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 22 条 · 分项义务](条文补录301.lean#L1387) · [第 23 条 · 义务限定核对·行为方式](条文补录10001.lean#L117) · [第 24 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 25 条 · 何时开始施行](条文补录14201.lean#L502) |
| [杭州市民用建筑节能条例](原文/杭州市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 5 条 · 鼓励事项](条文补录1501.lean#L894) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 7 条 · 义务](行为规范002.lean#L564) · [第 8 条 · 并列义务](条文补录401.lean#L1107) · [第 9 条 · 义务](行为规范002.lean#L568) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 11 条 · 鼓励事项](条文补录1501.lean#L908) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L390) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 14 条 · 义务](行为规范002.lean#L572) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 17 条 · 义务分支的明文例外](条文补录11501.lean#L48) · [第 18 条 · 工作日数余量](条文补录002.lean#L292) · [19](杭州市民用建筑节能条例.lean#L11) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 21 条 · 阶段义务](条文补录501.lean#L587) · [第 22 条 · 义务](行为规范002.lean#L576) · [第 23 条 · 加强工作](条文补录1701.lean#L220) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L807) · [第 25 条 · 分句条件禁止](条文补录601.lean#L820) · [第 26 条 · 并列义务](条文补录401.lean#L1120) · [27](杭州市民用建筑节能条例.lean#L35) · [第 28 条 · 鼓励事项](条文补录1501.lean#L922) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L676) · [第 32 条 · 条件义务](条文补录401.lean#L1133) · [第 33 条 · 明示途径核对](条文补录2701.lean#L311) · [34](杭州市民用建筑节能条例.lean#L65) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 36 条 · 义务](行为规范002.lean#L580) · [第 37 条 · 组织开展职责核对](条文补录2801.lean#L390) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L376) · [第 39 条 · 罚款区间](条文补录002.lean#L307) · [第 40 条 · 罚款区间](条文补录002.lean#L322) · [第 41 条 · 罚款区间](数值规则.lean#L569) · [第 42 条 · 罚款区间](条文补录002.lean#L335) · [第 43 条 · 何时开始施行](条文补录14201.lean#L516) |
| [杭州市水上交通发展与管理条例](原文/杭州市水上交通发展与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 3 条 · 并列原则核对](条文补录1401.lean#L611) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 6 条 · 义务](行为规范002.lean#L587) · [第 7 条 · 义务](行为规范002.lean#L591) · [第 8 条 · 办理程度核对](条文补录2501.lean#L403) · [第 9 条 · 规定要求核对](条文补录1401.lean#L624) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1014) · [11](杭州市水上交通发展与管理条例.lean#L11) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 13 条 · 直接负责事项](条文补录801.lean#L596) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 16 条 · 分句条件义务](条文补录601.lean#L833) · [第 17 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 18 条 · 并列五项任务](条文补录1101.lean#L1027) · [第 19 条 · 义务](行为规范002.lean#L595) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [21](杭州市水上交通发展与管理条例.lean#L26) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 23 条 · 支持事项](条文补录1501.lean#L936) · [第 24 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 25 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 26 条 · 禁止分支的明文例外](条文补录11501.lean#L66) · [第 27 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L138) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 29 条 · 支持事项](条文补录1501.lean#L950) · [第 30 条 · 提前量](条文补录101.lean#L584) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 33 条 · 并列六项任务](条文补录1101.lean#L1040) · [第 34 条 · 义务](行为规范002.lean#L599) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 36 条 · 立即办理](条文补录1201.lean#L702) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 38 条 · 责任转致核对](条文补录3301.lean#L390) · [第 39 条 · 罚款区间](条文补录002.lean#L349) · [第 40 条 · 罚款区间](数值规则.lean#L582) · [第 41 条 · 罚款上限](条文补录101.lean#L596) · [第 42 条 · 任一情形](条文补录002.lean#L363) · [第 43 条 · 分项释义同一对象核对](条文补录9201.lean#L101) · [第 44 条 · 何时开始施行](条文补录14201.lean#L530) |
| [杭州市河湖保护治理条例](原文/杭州市河湖保护治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c) | 41 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L404) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L140) · [第 4 条 · 并列原则核对](条文补录1401.lean#L637) · [第 5 条 · 加强工作](条文补录1701.lean#L233) · [第 6 条 · 直接负责事项](条文补录801.lean#L611) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 8 条 · 逐年办理](条文补录1201.lean#L715) · [第 9 条 · 明示途径核对](条文补录2701.lean#L324) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 11 条 · 义务](行为规范002.lean#L606) · [第 12 条 · 加强工作](条文补录1701.lean#L246) · [第 13 条 · 义务](行为规范002.lean#L610) · [第 14 条 · 义务](行为规范002.lean#L614) · [15](杭州市河湖保护治理条例.lean#L11) · [第 16 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 17 条 · 禁止行为](条文补录002.lean#L378) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L600) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 20 条 · 条件义务](条文补录401.lean#L1146) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [22](杭州市河湖保护治理条例.lean#L36) · [第 23 条 · 阶段义务](条文补录501.lean#L613) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 25 条 · 标准规范核对](条文补录1401.lean#L650) · [第 26 条 · 义务](行为规范002.lean#L618) · [第 27 条 · 分句条件义务](条文补录601.lean#L846) · [第 28 条 · 义务](行为规范002.lean#L622) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 30 条 · 加强工作](条文补录1701.lean#L259) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L728) · [第 32 条 · 推动职责核对](条文补录2801.lean#L403) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 35 条 · 鼓励事项](条文补录1501.lean#L964) · [第 36 条 · 并列四项任务](条文补录1101.lean#L1053) · [第 37 条 · 责任转致核对](条文补录3301.lean#L418) · [第 38 条 · 罚款区间](条文补录002.lean#L393) · [第 39 条 · 罚款区间](数值规则.lean#L595) · [第 40 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [第 41 条 · 何时开始施行](条文补录14201.lean#L544) |
| [杭州市法律援助条例](原文/杭州市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 4 条 · 明示途径核对](条文补录2701.lean#L337) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L741) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 7 条 · 义务](行为规范002.lean#L629) · [第 8 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 11 条 · 清单职责适用](条文补录2001.lean#L181) · [12](杭州市法律援助条例.lean#L11) · [第 13 条 · 任一情形](条文补录002.lean#L406) · [第 14 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 17 条 · 任一情形](条文补录002.lean#L425) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L236) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 21 条 · 法律法规转致](条文补录1001.lean#L273) · [第 22 条 · 决定审批主体](条文补录2201.lean#L480) · [第 23 条 · 义务](行为规范002.lean#L633) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 26 条 · 日数余量](条文补录002.lean#L442) · [第 27 条 · 工作日数余量](条文补录002.lean#L455) · [28](杭州市法律援助条例.lean#L31) · [第 29 条 · 列举情形之一](条文补录301.lean#L1409) · [第 30 条 · 日数余量](条文补录002.lean#L469) · [第 31 条 · 工作日数余量](条文补录002.lean#L482) · [第 32 条 · 条件义务](条文补录401.lean#L1159) · [第 33 条 · 条件义务](条文补录401.lean#L1172) · [第 34 条 · 期限余量](数值规则.lean#L608) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 36 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 37 条 · 列举情形之一](条文补录301.lean#L1428) · [第 38 条 · 日数余量](条文补录002.lean#L498) · [第 39 条 · 列举情形之一](条文补录301.lean#L1452) · [第 40 条 · 责任转致核对](条文补录3301.lean#L432) · [第 41 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 42 条 · 何时开始施行](条文补录14201.lean#L558) |
| [杭州市流动人口服务管理规定](原文/杭州市流动人口服务管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 3 条 · 规定要求核对](条文补录1401.lean#L663) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 5 条 · 直接负责事项](条文补录801.lean#L626) · [第 6 条 · 直接负责事项](条文补录801.lean#L641) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 8 条 · 鼓励事项](条文补录1501.lean#L978) · [第 9 条 · 工作日数余量](条文补录002.lean#L511) · [第 10 条 · 义务中的两个备选分支](条文补录14812.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L1185) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 13 条 · 登记备案要求](条文补录14804.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 15 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 17 条 · 期限余量](数值规则.lean#L622) · [第 18 条 · 阶段义务](条文补录501.lean#L626) · [第 19 条 · 分句条件义务](条文补录601.lean#L859) · [20](杭州市流动人口服务管理规定.lean#L75) · [第 21 条 · 任一情形](条文补录002.lean#L524) · [第 22 条 · 未满周岁](条文补录101.lean#L607) · [23](杭州市流动人口服务管理规定.lean#L11) · [第 24 条 · 制定编制主体](条文补录2201.lean#L493) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 26 条 · 法律法规转致](条文补录1001.lean#L286) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L147) · [28](杭州市流动人口服务管理规定.lean#L40) · [第 29 条 · 可选参照与事项核对](条文补录8501.lean#L291) · [第 30 条 · 何时开始施行](条文补录14201.lean#L572) |
| [杭州市淳安特别生态功能区条例](原文/杭州市淳安特别生态功能区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 4 条 · 义务](行为规范001.lean#L150) · [第 5 条 · 会同办理](条文补录1201.lean#L754) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 7 条 · 义务](行为规范001.lean#L154) · [第 8 条 · 义务](行为规范001.lean#L158) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 10 条 · 并列公开核对](条文补录2301.lean#L348) · [第 11 条 · 义务](行为规范001.lean#L162) · [12](杭州市淳安特别生态功能区条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L166) · [第 14 条 · 并列三项任务](条文补录1101.lean#L1066) · [第 15 条 · 义务](行为规范001.lean#L170) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 17 条 · 义务](行为规范001.lean#L174) · [第 18 条 · 工作措施与目标分列核对](条文补录15004.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L178) · [第 20 条 · 并列三项任务](条文补录1101.lean#L1092) · [第 21 条 · 义务](行为规范001.lean#L182) · [第 22 条 · 义务](行为规范001.lean#L186) · [第 23 条 · 义务](行为规范001.lean#L190) · [第 24 条 · 义务](行为规范001.lean#L194) · [第 25 条 · 义务](行为规范001.lean#L198) · [第 26 条 · 义务](行为规范001.lean#L202) · [第 27 条 · 义务](行为规范001.lean#L206) · [第 28 条 · 明示途径核对](条文补录2701.lean#L350) · [第 29 条 · 会同办理](条文补录1201.lean#L767) · [第 30 条 · 义务](行为规范001.lean#L210) · [第 31 条 · 义务](行为规范001.lean#L214) · [第 32 条 · 并列义务](条文补录401.lean#L1198) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 35 条 · 义务](行为规范001.lean#L218) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 37 条 · 义务](行为规范001.lean#L222) · [第 38 条 · 公示公开要求](条文补录2401.lean#L89) · [第 39 条 · 义务](行为规范001.lean#L226) · [第 40 条 · 义务](行为规范001.lean#L230) · [41](杭州市淳安特别生态功能区条例.lean#L34) · [第 42 条 · 何时开始施行](条文补录14201.lean#L586) |
| [杭州市湿地保护条例](原文/杭州市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91) | 33 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L162) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 8 条 · 并列六项任务](条文补录1101.lean#L1105) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 11 条 · 义务](行为规范002.lean#L640) · [第 12 条 · 义务](行为规范002.lean#L644) · [第 13 条 · 制定编制主体](条文补录2201.lean#L506) · [第 14 条 · 阶段义务](条文补录501.lean#L639) · [第 15 条 · 普遍禁止](条文补录701.lean#L287) · [第 16 条 · 分项义务](条文补录301.lean#L1471) · [17](杭州市湿地保护条例.lean#L11) · [第 18 条 · 并列原则分项复核](条文补录5901.lean#L131) · [第 19 条 · 条件义务](条文补录401.lean#L1211) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L298) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 23 条 · 分句条件义务](条文补录601.lean#L872) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 25 条 · 会同办理](条文补录1201.lean#L780) · [26](杭州市湿地保护条例.lean#L63) · [第 27 条 · 义务](行为规范002.lean#L648) · [第 28 条 · 依法履行事项核对](条文补录5501.lean#L54) · [第 29 条 · 责任转致核对](条文补录3301.lean#L446) · [第 30 条 · 罚款区间](数值规则.lean#L640) · [31](杭州市湿地保护条例.lean#L33) · [第 32 条 · 罚款区间](条文补录002.lean#L541) · [第 33 条 · 何时开始施行](条文补录002.lean#L554) |
| [杭州市燃气管理条例](原文/杭州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L1492) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 5 条 · 工作措施与目标分列核对](条文补录14815.lean#L50) · [第 6 条 · 数量上限](条文补录101.lean#L618) · [第 7 条 · 须事先取得批准](条文补录1301.lean#L390) · [第 8 条 · 层级履行核对](条文补录4701.lean#L88) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 10 条 · 义务](行为规范002.lean#L655) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L416) · [13](杭州市燃气管理条例.lean#L11) · [第 14 条 · 两项禁止](条文补录601.lean#L898) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 16 条 · 义务](行为规范002.lean#L659) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L806) · [18](杭州市燃气管理条例.lean#L35) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 20 条 · 义务](行为规范002.lean#L663) · [第 21 条 · 义务](行为规范002.lean#L667) · [第 22 条 · 日数余量](条文补录002.lean#L567) · [第 23 条 · 分句条件义务](条文补录601.lean#L911) · [第 24 条 · 义务](行为规范002.lean#L671) · [第 25 条 · 阶段义务](条文补录501.lean#L652) · [第 26 条 · 标准规范核对](条文补录1401.lean#L676) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L605) · [第 28 条 · 义务](行为规范002.lean#L675) · [第 29 条 · 直接负责事项](条文补录801.lean#L671) · [第 30 条 · 义务](行为规范002.lean#L679) · [第 31 条 · 义务](行为规范002.lean#L683) · [第 32 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 33 条 · 直接负责事项](条文补录801.lean#L686) · [第 34 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 35 条 · 清单职责适用](条文补录2001.lean#L195) · [第 36 条 · 明示办理主体与职责范围](条文补录27201.lean#L51) · [第 37 条 · 直接负责事项](条文补录801.lean#L701) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 39 条 · 责任转致核对](条文补录3301.lean#L460) · [第 40 条 · 罚款区间](数值规则.lean#L653) · [第 41 条 · 责令事项核对](条文补录2601.lean#L54) · [第 42 条 · 责令事项核对](条文补录2601.lean#L68) · [第 43 条 · 责令事项及前提核对](条文补录14805.lean#L29) · [第 44 条 · 何时开始施行](条文补录002.lean#L580) |
| [杭州市爱国卫生条例](原文/杭州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 5 条 · 各级职责](条文补录701.lean#L300) · [第 6 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 7 条 · 并列义务](条文补录401.lean#L1224) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 9 条 · 鼓励事项](条文补录1501.lean#L992) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L311) · [12](杭州市爱国卫生条例.lean#L11) · [第 13 条 · 阶段义务](条文补录501.lean#L665) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 15 条 · 义务](行为规范002.lean#L690) · [第 16 条 · 制定编制主体](条文补录2201.lean#L519) · [第 17 条 · 义务](行为规范002.lean#L694) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 19 条 · 条件许可行为](条文补录901.lean#L402) · [第 20 条 · 义务](行为规范002.lean#L698) · [第 21 条 · 规定要求核对](条文补录1401.lean#L689) · [第 22 条 · 义务](行为规范002.lean#L702) · [第 23 条 · 义务](行为规范002.lean#L706) · [24](杭州市爱国卫生条例.lean#L29) · [第 25 条 · 任一情形](条文补录002.lean#L593) · [第 26 条 · 罚款区间](数值规则.lean#L666) · [第 27 条 · 罚款区间](条文补录002.lean#L608) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 29 条 · 分句条件义务](条文补录601.lean#L924) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 32 条 · 何时开始施行](条文补录14201.lean#L600) |
| [杭州市物业管理条例](原文/杭州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09) | 91 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L177) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L429) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 7 条 · 义务](行为规范002.lean#L713) · [第 8 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 9 条 · 阶段义务](条文补录501.lean#L678) · [第 10 条 · 日数余量](条文补录002.lean#L621) · [第 11 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 12 条 · 工作日数余量](条文补录002.lean#L636) · [第 13 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 14 条 · 逐项权利核对](条文补录4301.lean#L140) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 16 条 · 业主参与及分类表决](条文补录201.lean#L13) · [17](杭州市物业管理条例.lean#L11) · [第 18 条 · 任一情形](条文补录002.lean#L652) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 20 条 · 数量下限](条文补录101.lean#L631) · [第 21 条 · 会同分工核对](条文补录4401.lean#L28) · [第 22 条 · 并列义务](条文补录401.lean#L1237) · [23](杭州市物业管理条例.lean#L30) · [第 24 条 · 分项义务](条文补录301.lean#L1508) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 26 条 · 数量下限](条文补录101.lean#L644) · [第 27 条 · 主体许可行为](条文补录901.lean#L415) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 29 条 · 日数余量](条文补录002.lean#L672) · [第 30 条 · 日数余量](条文补录002.lean#L687) · [第 31 条 · 分项禁止](条文补录301.lean#L1530) · [第 32 条 · 任一情形](条文补录002.lean#L708) · [第 33 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 34 条 · 日数余量](条文补录002.lean#L726) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 36 条 · 义务](行为规范002.lean#L717) · [第 37 条 · 列举情形之一](条文补录301.lean#L1554) · [第 38 条 · 列举情形之一](条文补录301.lean#L1574) · [第 39 条 · 日数余量](条文补录002.lean#L744) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 41 条 · 数量上限](条文补录101.lean#L658) · [第 42 条 · 制定编制主体](条文补录2201.lean#L532) · [第 43 条 · 明示途径核对](条文补录2701.lean#L376) · [第 44 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 45 条 · 日数余量](条文补录002.lean#L759) · [第 46 条 · 义务](行为规范002.lean#L721) · [第 47 条 · 日数余量](条文补录002.lean#L774) · [第 48 条 · 并列行为核对](条文补录2301.lean#L362) · [第 49 条 · 日数余量](条文补录002.lean#L788) · [第 50 条 · 日数余量](条文补录002.lean#L804) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 52 条 · 会同办理事项与权限核对](条文补录9801.lean#L30) · [第 53 条 · 分项义务](条文补录301.lean#L1594) · [第 54 条 · 条件义务](条文补录401.lean#L1250) · [第 55 条 · 数量上限](条文补录101.lean#L670) · [第 56 条 · 期限余量](数值规则.lean#L679) · [第 57 条 · 日数余量](条文补录002.lean#L824) · [第 58 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 59 条 · 条件禁止](条文补录401.lean#L1263) · [第 60 条 · 并列义务](条文补录401.lean#L1276) · [第 61 条 · 分项禁止](条文补录301.lean#L1614) · [第 62 条 · 阶段义务](条文补录501.lean#L691) · [第 63 条 · 分项义务](条文补录301.lean#L1643) · [第 64 条 · 阶段义务](条文补录501.lean#L704) · [第 65 条 · 条件义务](条文补录401.lean#L1289) · [第 66 条 · 义务](行为规范002.lean#L725) · [第 67 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 68 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 69 条 · 分句条件义务](条文补录601.lean#L937) · [第 70 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 71 条 · 条件下的两项义务](条文补录601.lean#L950) · [第 72 条 · 列举禁令的行为命中](条文补录12801.lean#L97) · [第 73 条 · 义务](行为规范002.lean#L729) · [第 74 条 · 分项义务](条文补录301.lean#L1663) · [第 75 条 · 分项义务](条文补录301.lean#L1686) · [76](杭州市物业管理条例.lean#L58) · [第 77 条 · 分项义务](条文补录301.lean#L1707) · [第 78 条 · 限期指令核对](条文补录2601.lean#L82) · [第 79 条 · 可选事项正反记录核对](条文补录9701.lean#L372) · [第 80 条 · 分句条件义务](条文补录601.lean#L963) · [第 81 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L48) · [第 82 条 · 责任转致核对](条文补录3301.lean#L474) · [第 83 条 · 罚款区间](条文补录002.lean#L839) · [第 84 条 · 任一情形](条文补录002.lean#L855) · [第 85 条 · 罚款上限](条文补录101.lean#L683) · [第 86 条 · 任一情形](条文补录002.lean#L872) · [第 87 条 · 任一情形](条文补录002.lean#L887) · [第 88 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 89 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 90 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 91 条 · 何时开始施行](条文补录14201.lean#L614) |
| [杭州市环境噪声管理条例](原文/杭州市环境噪声管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [2](杭州市环境噪声管理条例.lean#L11) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L192) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 6 条 · 义务](行为规范002.lean#L736) · [第 7 条 · 条件许可行为](条文补录901.lean#L428) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1034) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 10 条 · 并列义务](条文补录401.lean#L1302) · [第 11 条 · 提前量](条文补录101.lean#L694) · [第 12 条 · 事前履责分支核对](条文补录3701.lean#L236) · [第 13 条 · 并列依据核对](条文补录2301.lean#L376) · [第 14 条 · 条件义务](条文补录401.lean#L1315) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 20 条 · 条件义务](条文补录401.lean#L1328) · [第 21 条 · 义务](行为规范002.lean#L740) · [第 22 条 · 明示途径核对](条文补录2701.lean#L389) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [24](杭州市环境噪声管理条例.lean#L27) · [第 25 条 · 明示途径核对](条文补录2701.lean#L402) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 27 条 · 会同办理](条文补录1201.lean#L819) · [第 28 条 · 明示途径核对](条文补录2701.lean#L415) · [第 29 条 · 条件义务](条文补录401.lean#L1341) · [第 30 条 · 明示途径核对](条文补录2701.lean#L428) · [第 31 条 · 责任转致核对](条文补录3301.lean#L488) · [第 32 条 · 罚款区间](数值规则.lean#L692) · [第 33 条 · 何时开始施行](条文补录14201.lean#L628) |
| [杭州市生态文明之都建设条例](原文/杭州市生态文明之都建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6) | 92 | [1](杭州市生态文明之都建设条例.lean#L69) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 4 条 · 职责分工事项](条文补录801.lean#L716) · [第 5 条 · 直接负责事项](条文补录801.lean#L731) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 7 条 · 会同办理](条文补录1201.lean#L832) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 9 条 · 编制文件](条文补录1601.lean#L558) · [第 10 条 · 义务](行为规范002.lean#L747) · [第 11 条 · 义务](行为规范002.lean#L751) · [第 12 条 · 会同办理](条文补录1201.lean#L845) · [第 13 条 · 义务](行为规范002.lean#L755) · [第 14 条 · 及时办理](条文补录1201.lean#L858) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 17 条 · 义务](行为规范002.lean#L759) · [第 18 条 · 义务](行为规范002.lean#L763) · [第 19 条 · 义务](行为规范002.lean#L767) · [第 20 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 21 条 · 义务](行为规范002.lean#L771) · [第 22 条 · 并列五项任务](条文补录1101.lean#L1170) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 24 条 · 并列四项任务](条文补录1101.lean#L1196) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 26 条 · 支持事项](条文补录1501.lean#L1048) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 30 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 32 条 · 义务](行为规范002.lean#L775) · [第 33 条 · 会同办理](条文补录1201.lean#L871) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 35 条 · 加强工作](条文补录1701.lean#L272) · [第 36 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 37 条 · 义务](行为规范002.lean#L779) · [第 38 条 · 义务](行为规范002.lean#L783) · [第 39 条 · 会同办理](条文补录1201.lean#L884) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 41 条 · 健全或完善事项](条文补录1601.lean#L584) · [第 42 条 · 组织开展活动](条文补录1701.lean#L285) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 44 条 · 并列四项任务](条文补录1101.lean#L1235) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 46 条 · 义务](行为规范002.lean#L787) · [第 47 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 48 条 · 义务](行为规范002.lean#L791) · [第 49 条 · 阶段义务](条文补录501.lean#L717) · [第 50 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 51 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 52 条 · 推进职责核对](条文补录2801.lean#L429) · [第 53 条 · 并列三项任务](条文补录1101.lean#L1248) · [第 54 条 · 编制文件](条文补录1601.lean#L597) · [55](杭州市生态文明之都建设条例.lean#L11) · [第 56 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 57 条 · 行动与明示依据核对](条文补录2501.lean#L442) · [第 58 条 · 加强工作](条文补录1701.lean#L298) · [第 59 条 · 制度建设动作核对](条文补录7201.lean#L146) · [第 60 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 61 条 · 组织开展活动](条文补录1701.lean#L311) · [第 62 条 · 开展活动](条文补录1701.lean#L324) · [第 63 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 64 条 · 并列三项任务](条文补录1101.lean#L1261) · [第 65 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 66 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 67 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 68 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 69 条 · 办理管理主体](条文补录2201.lean#L545) · [第 70 条 · 并列两项任务](条文补录1101.lean#L1274) · [第 71 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 72 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 73 条 · 义务](行为规范002.lean#L795) · [74](杭州市生态文明之都建设条例.lean#L36) · [第 75 条 · 义务](行为规范002.lean#L799) · [第 76 条 · 分句条件义务](条文补录601.lean#L976) · [第 77 条 · 逐年办理](条文补录1201.lean#L897) · [第 78 条 · 健全或完善事项](条文补录1601.lean#L636) · [第 79 条 · 义务](行为规范002.lean#L803) · [第 80 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 81 条 · 并列四项任务](条文补录1101.lean#L1287) · [第 82 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 83 条 · 义务](行为规范002.lean#L807) · [第 84 条 · 义务](行为规范002.lean#L811) · [第 85 条 · 义务](行为规范002.lean#L815) · [第 86 条 · 办理程度核对](条文补录2501.lean#L455) · [第 87 条 · 义务](行为规范002.lean#L819) · [第 88 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 89 条 · 责任转致核对](条文补录3301.lean#L502) · [第 90 条 · 罚款区间](数值规则.lean#L705) · [第 91 条 · 罚款区间](条文补录002.lean#L904) · [第 92 条 · 何时开始施行](条文补录14201.lean#L642) |
| [杭州市生活垃圾管理条例](原文/杭州市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L207) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 5 条 · 义务](行为规范002.lean#L826) · [第 6 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 8 条 · 义务](行为规范002.lean#L830) · [第 9 条 · 相邻行为分别核对义务与权利](条文补录17701.lean#L66) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 11 条 · 义务](行为规范002.lean#L834) · [12](杭州市生活垃圾管理条例.lean#L11) · [第 13 条 · 义务](行为规范002.lean#L838) · [第 14 条 · 义务](行为规范002.lean#L842) · [第 15 条 · 义务](行为规范002.lean#L846) · [第 16 条 · 义务](行为规范002.lean#L850) · [第 17 条 · 清单义务适用](条文补录2001.lean#L209) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 19 条 · 禁止](行为规范002.lean#L854) · [第 20 条 · 义务](行为规范002.lean#L858) · [第 21 条 · 办理程度核对](条文补录2501.lean#L468) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 23 条 · 并列义务](条文补录401.lean#L1354) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 26 条 · 机构身份与应办事项记录](条文补录15003.lean#L28) · [第 27 条 · 清单义务适用](条文补录2001.lean#L223) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 29 条 · 义务](行为规范002.lean#L862) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L326) · [第 31 条 · 办理管理主体](条文补录2201.lean#L558) · [第 32 条 · 逐项履行和适用性核对](条文补录7901.lean#L100) · [第 33 条 · 条件许可行为](条文补录901.lean#L441) · [34](杭州市生活垃圾管理条例.lean#L29) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 36 条 · 周期办理](条文补录1201.lean#L910) · [第 37 条 · 义务和禁令分句分别核对](条文补录14819.lean#L12) · [第 38 条 · 义务](行为规范002.lean#L866) · [第 39 条 · 可选组织及规划](条文补录3101.lean#L250) · [第 40 条 · 分项义务](条文补录301.lean#L1728) · [第 41 条 · 并列义务](条文补录401.lean#L1367) · [第 42 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L164) · [第 43 条 · 并列义务](条文补录401.lean#L1380) · [第 44 条 · 义务](行为规范002.lean#L870) · [第 45 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 46 条 · 分项义务](条文补录301.lean#L1749) · [第 47 条 · 制定编制主体](条文补录2201.lean#L571) · [第 48 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 49 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 51 条 · 义务](行为规范002.lean#L874) · [第 52 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 54 条 · 并列三项任务](条文补录1101.lean#L1313) · [第 55 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 57 条 · 逐项分工核对](条文补录4301.lean#L156) · [第 58 条 · 义务](行为规范002.lean#L878) · [第 59 条 · 义务](行为规范002.lean#L882) · [第 60 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 61 条 · 分项义务](条文补录301.lean#L1771) · [第 62 条 · 责任转致核对](条文补录3301.lean#L516) · [第 63 条 · 罚款区间](条文补录002.lean#L917) · [第 64 条 · 罚款区间](数值规则.lean#L718) · [第 65 条 · 罚款区间](条文补录002.lean#L930) · [第 66 条 · 履职行为处分核对](条文补录3401.lean#L152) · [第 67 条 · 何时开始施行](条文补录14201.lean#L656) |
| [杭州市生活饮用水源保护条例](原文/杭州市生活饮用水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [2](杭州市生活饮用水源保护条例.lean#L11) · [3](杭州市生活饮用水源保护条例.lean#L27) · [第 4 条 · 县级以上职责](条文补录701.lean#L339) · [第 5 条 · 义务](行为规范001.lean#L237) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 7 条 · 清单职责适用](条文补录2001.lean#L237) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 9 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 11 条 · 公示公开要求](条文补录2401.lean#L102) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 13 条 · 分项义务](条文补录301.lean#L1798) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L481) · [第 16 条 · 明示途径核对](条文补录2701.lean#L441) · [第 17 条 · 义务](行为规范001.lean#L241) · [第 18 条 · 义务](行为规范001.lean#L245) · [第 19 条 · 责任转致核对](条文补录3301.lean#L530) · [第 20 条 · 何时开始施行](条文补录14201.lean#L670) |
| [杭州市电梯安全管理条例](原文/杭州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地域和事项](条文补录301.lean#L1821) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L352) · [第 4 条 · 直接负责事项](条文补录801.lean#L746) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 7 条 · 义务](行为规范002.lean#L889) · [第 8 条 · 义务](行为规范002.lean#L893) · [第 9 条 · 义务](行为规范002.lean#L897) · [第 10 条 · 阶段义务](条文补录501.lean#L730) · [第 11 条 · 条件义务](条文补录401.lean#L1393) · [第 12 条 · 条件义务](条文补录401.lean#L1406) · [第 13 条 · 规定要求核对](条文补录1401.lean#L702) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 16 条 · 阶段义务](条文补录501.lean#L743) · [17](杭州市电梯安全管理条例.lean#L11) · [第 18 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 19 条 · 条件义务](条文补录401.lean#L1419) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L989) · [第 21 条 · 分句条件义务](条文补录601.lean#L1002) · [第 22 条 · 分项禁止](条文补录301.lean#L1837) · [23](杭州市电梯安全管理条例.lean#L37) · [第 24 条 · 条件许可行为](条文补录901.lean#L454) · [第 25 条 · 期限余量](数值规则.lean#L731) · [第 26 条 · 批准或同意等前提](条文补录501.lean#L756) · [第 27 条 · 行动优先性核对](条文补录2501.lean#L494) · [第 28 条 · 分项义务](条文补录301.lean#L1862) · [第 29 条 · 分项义务](条文补录301.lean#L1882) · [第 30 条 · 分句条件义务](条文补录601.lean#L1015) · [第 31 条 · 另有约定例外核对](条文补录8001.lean#L71) · [第 32 条 · 列举情形之一](条文补录301.lean#L1903) · [第 33 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 35 条 · 义务](行为规范002.lean#L901) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L688) · [第 37 条 · 义务](行为规范002.lean#L905) · [第 38 条 · 法律法规转致](条文补录1001.lean#L325) · [第 39 条 · 任一情形](条文补录002.lean#L943) · [第 40 条 · 罚款区间](条文补录002.lean#L960) · [第 41 条 · 罚款区间](条文补录002.lean#L979) · [第 42 条 · 罚款区间](条文补录002.lean#L997) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 44 条 · 同版术语与属类核对](条文补录10801.lean#L80) · [第 45 条 · 何时开始施行](条文补录14201.lean#L684) |
| [杭州市矛盾纠纷预防和多元化解条例](原文/杭州市矛盾纠纷预防和多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835) | 52 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 地域和事项](条文补录301.lean#L1926) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L160) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1352) · [第 8 条 · 分句条件义务](条文补录601.lean#L1028) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L507) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 13 条 · 义务](行为规范002.lean#L912) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 15 条 · 义务](行为规范002.lean#L916) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L455) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 18 条 · 结合特定情况办理](条文补录1801.lean#L350) · [第 19 条 · 制度建立和完善分项核对](条文补录7201.lean#L176) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 21 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 22 条 · 条件义务](条文补录401.lean#L1432) · [第 23 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 26 条 · 条件许可行为](条文补录901.lean#L467) · [第 27 条 · 阶段义务](条文补录501.lean#L769) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 29 条 · 主体许可行为](条文补录901.lean#L480) · [第 30 条 · 主体许可行为](条文补录901.lean#L493) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1118) · [32](杭州市矛盾纠纷预防和多元化解条例.lean#L11) · [第 33 条 · 分句条件义务](条文补录601.lean#L1041) · [第 34 条 · 分句条件义务](条文补录601.lean#L1054) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [37](杭州市矛盾纠纷预防和多元化解条例.lean#L29) · [第 38 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 40 条 · 义务](行为规范002.lean#L920) · [第 41 条 · 数量下限](条文补录101.lean#L705) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L1132) · [第 43 条 · 会同办理](条文补录1201.lean#L923) · [第 44 条 · 加强工作](条文补录1701.lean#L337) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 46 条 · 义务](行为规范002.lean#L924) · [第 47 条 · 义务](行为规范002.lean#L928) · [第 48 条 · 并列原则核对](条文补录1401.lean#L715) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 50 条 · 责任转致核对](条文补录3301.lean#L544) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 52 条 · 何时开始施行](条文补录002.lean#L1010) |
| [杭州市知识产权保护和促进条例](原文/杭州市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域和事项](条文补录301.lean#L1943) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 加强工作](条文补录1701.lean#L350) · [第 5 条 · 职责分工事项](条文补录801.lean#L761) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L895) · [7](杭州市知识产权保护和促进条例.lean#L11) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L191) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1365) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1378) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 12 条 · 周期办理](条文补录1201.lean#L936) · [第 13 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 14 条 · 会同办理](条文补录1201.lean#L949) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 17 条 · 并列三项任务](条文补录1101.lean#L1391) · [第 18 条 · 制度建设动作核对](条文补录7201.lean#L206) · [第 19 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 20 条 · 另有规定转致核对](条文补录3301.lean#L558) · [第 21 条 · 义务](行为规范002.lean#L935) · [第 22 条 · 义务](行为规范002.lean#L939) · [第 23 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L373) · [第 24 条 · 分句条件义务](条文补录601.lean#L1067) · [第 25 条 · 义务](行为规范002.lean#L943) · [26](杭州市知识产权保护和促进条例.lean#L43) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 29 条 · 条件义务](条文补录401.lean#L1445) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L1146) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1417) · [第 33 条 · 义务](行为规范002.lean#L947) · [第 34 条 · 义务](行为规范002.lean#L951) · [第 35 条 · 并列两项任务](条文补录1101.lean#L1430) · [第 36 条 · 何时开始施行](条文补录002.lean#L1023) |
| [杭州市社会信用条例](原文/杭州市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L572) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 4 条 · 规定要求核对](条文补录1401.lean#L728) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L221) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1443) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L236) · [第 12 条 · 社会公开](条文补录1201.lean#L962) · [第 13 条 · 义务](行为规范002.lean#L958) · [14](杭州市社会信用条例.lean#L11) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 17 条 · 条件义务](条文补录401.lean#L1458) · [第 18 条 · 制度建设动作核对](条文补录7201.lean#L251) · [19](杭州市社会信用条例.lean#L36) · [第 20 条 · 条件义务](条文补录401.lean#L1471) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L975) · [第 22 条 · 主体许可行为](条文补录901.lean#L506) · [第 23 条 · 会同办理](条文补录1201.lean#L988) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 25 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 26 条 · 工作日数余量](条文补录002.lean#L1036) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 28 条 · 阶段禁止](条文补录501.lean#L782) · [第 29 条 · 分句前提与独立行权核查](条文补录19701.lean#L96) · [第 30 条 · 期限余量](数值规则.lean#L744) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 32 条 · 条件许可行为](条文补录901.lean#L519) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 34 条 · 条件许可行为](条文补录901.lean#L532) · [第 35 条 · 责任转致核对](条文补录3301.lean#L586) · [第 36 条 · 完整前件与指定办理分支](条文补录13201.lean#L130) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L278) · [第 38 条 · 何时开始施行](条文补录14201.lean#L698) |
| [杭州市禁止销售燃放烟花爆竹管理规定](原文/杭州市禁止销售燃放烟花爆竹管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d) | 16 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [3](杭州市禁止销售燃放烟花爆竹管理规定.lean#L11) · [4](杭州市禁止销售燃放烟花爆竹管理规定.lean#L67) · [第 5 条 · 义务](行为规范002.lean#L965) · [6](杭州市禁止销售燃放烟花爆竹管理规定.lean#L39) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L1080) · [第 8 条 · 义务](行为规范002.lean#L969) · [第 9 条 · 报请办理环节与受文机关](条文补录29201.lean#L26) · [第 10 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 11 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 12 条 · 罚款区间](条文补录002.lean#L1050) · [第 13 条 · 罚款区间](条文补录002.lean#L1064) · [第 14 条 · 罚款区间](数值规则.lean#L758) · [第 15 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L137) · [第 16 条 · 何时开始施行](条文补录14401.lean#L28) |
| [杭州市科学技术普及条例](原文/杭州市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 地域和事项](条文补录301.lean#L1959) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 5 条 · 普遍禁止](条文补录701.lean#L365) · [第 6 条 · 各级职责](条文补录701.lean#L378) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 8 条 · 直接负责事项](条文补录801.lean#L776) · [第 9 条 · 组织开展活动](条文补录1701.lean#L363) · [第 10 条 · 协助职责核对](条文补录2801.lean#L468) · [第 11 条 · 义务](行为规范001.lean#L252) · [第 12 条 · 义务](行为规范001.lean#L256) · [第 13 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 15 条 · 职责分工事项](条文补录801.lean#L791) · [16](杭州市科学技术普及条例.lean#L11) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 18 条 · 义务](行为规范001.lean#L260) · [第 19 条 · 义务](行为规范001.lean#L264) · [第 20 条 · 义务](行为规范001.lean#L268) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 22 条 · 义务](行为规范001.lean#L272) · [23](杭州市科学技术普及条例.lean#L26) · [第 24 条 · 义务限定核对·行为方式](条文补录10001.lean#L180) · [第 25 条 · 加强工作](条文补录1701.lean#L376) · [第 26 条 · 结合特定情况办理](条文补录1801.lean#L363) · [第 27 条 · 义务](行为规范001.lean#L276) · [第 28 条 · 按项核对权利行使](条文补录9301.lean#L267) · [第 29 条 · 按项核对权利行使](条文补录9301.lean#L284) · [第 30 条 · 标准规范核对](条文补录1401.lean#L741) · [第 31 条 · 擅自行为限制](条文补录1301.lean#L507) · [第 32 条 · 及时办理](条文补录1201.lean#L1001) · [第 33 条 · 并列行为核对](条文补录2301.lean#L390) · [第 34 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 35 条 · 两项措施逐项核对](条文补录10401.lean#L430) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L166) · [第 37 条 · 何时开始施行](条文补录14201.lean#L712) |
| [杭州市科学技术进步条例](原文/杭州市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L222) · [3](杭州市科学技术进步条例.lean#L113) · [4](杭州市科学技术进步条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L283) · [第 6 条 · 会同办理](条文补录1201.lean#L1014) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 8 条 · 会同办理](条文补录1201.lean#L1027) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 10 条 · 两项措施逐项核对](条文补录10401.lean#L449) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1469) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 14 条 · 并列三项任务](条文补录1101.lean#L1482) · [第 15 条 · 比例下限](条文补录101.lean#L717) · [第 16 条 · 义务](行为规范001.lean#L287) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 19 条 · 鼓励支持职责核对](条文补录2801.lean#L481) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1495) · [第 24 条 · 并列四项任务](条文补录1101.lean#L1508) · [第 25 条 · 办理程度核对](条文补录2501.lean#L520) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 27 条 · 支持事项](条文补录1501.lean#L1174) · [第 28 条 · 鼓励支持职责核对](条文补录2801.lean#L494) · [第 29 条 · 支持职责核对](条文补录2801.lean#L507) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1521) · [第 31 条 · 支持职责核对](条文补录2801.lean#L520) · [第 32 条 · 直接负责事项](条文补录801.lean#L806) · [第 33 条 · 如实提供](条文补录1201.lean#L1040) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1534) · [35](杭州市科学技术进步条例.lean#L80) · [第 36 条 · 条件义务](条文补录401.lean#L1484) · [第 37 条 · 责任转致核对](条文补录3301.lean#L600) · [第 38 条 · 完整前件与指定办理分支](条文补录13201.lean#L147) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 40 条 · 何时开始施行](条文补录14201.lean#L726) |
| [杭州市立法条例](原文/杭州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L131) · [第 4 条 · 条件义务](条文补录401.lean#L1497) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 6 条 · 义务](行为规范002.lean#L976) · [第 7 条 · 办理管理主体](条文补录2201.lean#L584) · [第 8 条 · 可选议事与提交程序](条文补录3101.lean#L292) · [第 9 条 · 条件义务](条文补录401.lean#L1510) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L533) · [第 11 条 · 并列行为核对](条文补录2301.lean#L404) · [第 12 条 · 分句条件义务](条文补录601.lean#L1093) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 14 条 · 条件义务](条文补录401.lean#L1523) · [第 15 条 · 邀请职责核对](条文补录2801.lean#L533) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L546) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 20 条 · 明示前提的承办核对](条文补录10601.lean#L97) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L306) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L320) · [第 24 条 · 过半数](条文补录101.lean#L732) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 向字限定与同案行为核对](条文补录8101.lean#L161) · [第 28 条 · 条件许可行为](条文补录901.lean#L545) · [第 29 条 · 条件义务](条文补录401.lean#L1536) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [31](杭州市立法条例.lean#L11) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [33](杭州市立法条例.lean#L37) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L334) · [第 35 条 · 派员职责核对](条文补录2801.lean#L559) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L572) · [第 37 条 · 可选行为记录](条文补录9901.lean#L183) · [第 38 条 · 报告报送要求](条文补录2401.lean#L115) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 40 条 · 条件义务](条文补录401.lean#L1549) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L278) · [第 42 条 · 过半数](条文补录101.lean#L745) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 45 条 · 可选办理方式](条文补录3101.lean#L348) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 47 条 · 报告报送要求](条文补录2401.lean#L128) · [第 48 条 · 明示记载内容核对](条文补录3001.lean#L116) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 51 条 · 日数余量](条文补录002.lean#L1077) · [第 52 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 53 条 · 条件义务](条文补录401.lean#L1562) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 56 条 · 主体许可行为](条文补录901.lean#L558) · [第 57 条 · 条件授权分支核对](条文补录3701.lean#L292) · [第 58 条 · 义务](行为规范002.lean#L980) · [第 59 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 60 条 · 过半数](条文补录101.lean#L760) · [第 61 条 · 对字限定与同案行为核对](条文补录8101.lean#L176) · [第 62 条 · 前件和对应事项之同时办理](条文补录19501.lean#L170) · [第 63 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 64 条 · 但书及除外情形与一般规则](条文补录23301.lean#L24) · [第 65 条 · 决定审批主体](条文补录2201.lean#L597) · [第 66 条 · 期限余量](数值规则.lean#L771) · [第 67 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 68 条 · 何时开始施行](条文补录14201.lean#L740) |
| [杭州市第二水源千岛湖配水供水工程管理条例](原文/杭州市第二水源千岛湖配水供水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 4 条 · 并列原则核对](条文补录1401.lean#L754) · [第 5 条 · 当时履责分支核对](条文补录3701.lean#L306) · [第 6 条 · 义务](行为规范002.lean#L987) · [第 7 条 · 直接负责事项](条文补录801.lean#L821) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L175) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1547) · [第 10 条 · 义务](行为规范002.lean#L991) · [第 11 条 · 义务](行为规范002.lean#L995) · [第 12 条 · 义务](行为规范002.lean#L999) · [第 13 条 · 义务](行为规范002.lean#L1003) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L546) · [第 15 条 · 义务](行为规范002.lean#L1007) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1560) · [第 17 条 · 义务](行为规范002.lean#L1011) · [18](杭州市第二水源千岛湖配水供水工程管理条例.lean#L11) · [第 19 条 · 征求职责核对](条文补录2801.lean#L585) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [21](杭州市第二水源千岛湖配水供水工程管理条例.lean#L56) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [23](杭州市第二水源千岛湖配水供水工程管理条例.lean#L26) · [第 24 条 · 义务](行为规范002.lean#L1015) · [第 25 条 · 周期办理](条文补录1201.lean#L1053) · [第 26 条 · 并列义务](条文补录401.lean#L1575) · [第 27 条 · 义务](行为规范002.lean#L1019) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L320) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1573) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 31 条 · 直接负责事项](条文补录801.lean#L836) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 33 条 · 义务](行为规范002.lean#L1023) · [第 34 条 · 义务](行为规范002.lean#L1027) · [第 35 条 · 义务](行为规范002.lean#L1031) · [第 36 条 · 义务](行为规范002.lean#L1035) · [第 37 条 · 责任转致核对](条文补录3301.lean#L614) · [第 38 条 · 罚款区间](数值规则.lean#L784) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L180) · [第 40 条 · 何时开始施行](条文补录14201.lean#L754) |
| [杭州市精神卫生条例](原文/杭州市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 地域边界与适用事项比对](条文补录14817.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [6](杭州市精神卫生条例.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 8 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 9 条 · 义务](行为规范002.lean#L1042) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 11 条 · 义务](行为规范002.lean#L1046) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L1066) · [第 13 条 · 义务](行为规范002.lean#L1050) · [第 14 条 · 分句条件义务](条文补录601.lean#L1106) · [第 15 条 · 清单许可适用](条文补录2001.lean#L251) · [第 16 条 · 义务](行为规范002.lean#L1054) · [第 17 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 18 条 · 义务](行为规范002.lean#L1058) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 20 条 · 义务](行为规范002.lean#L1062) · [第 21 条 · 义务](行为规范002.lean#L1066) · [第 22 条 · 义务](行为规范002.lean#L1070) · [第 23 条 · 配合职责核对](条文补录2801.lean#L598) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 25 条 · 义务](行为规范002.lean#L1074) · [第 26 条 · 并列原则核对](条文补录1401.lean#L767) · [第 27 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 28 条 · 明确要求的前件与履行记录](条文补录17201.lean#L84) · [29](杭州市精神卫生条例.lean#L29) · [第 30 条 · 完整引文语境下的行使权利](条文补录17801.lean#L29) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L1079) · [第 32 条 · 分句条件义务](条文补录601.lean#L1119) · [第 33 条 · 日数余量](条文补录002.lean#L1090) · [第 34 条 · 列举情形之一](条文补录301.lean#L1975) · [第 35 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L181) · [第 36 条 · 义务](行为规范002.lean#L1078) · [第 37 条 · 义务](行为规范002.lean#L1082) · [第 38 条 · 条件义务](条文补录401.lean#L1588) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 40 条 · 各级职责](条文补录701.lean#L391) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1586) · [第 42 条 · 并列四项任务](条文补录1101.lean#L1599) · [第 43 条 · 义务](行为规范002.lean#L1086) · [第 44 条 · 前件合读与选择办理](条文补录15301.lean#L785) · [第 45 条 · 法律法规转致](条文补录1001.lean#L338) · [第 46 条 · 罚款区间](数值规则.lean#L797) · [第 47 条 · 何时开始施行](条文补录14201.lean#L768) |
| [杭州市绩效管理条例](原文/杭州市绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 4 条 · 分项义务](条文补录301.lean#L1993) · [第 5 条 · 分项义务](条文补录301.lean#L2012) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 7 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 8 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L1093) · [第 10 条 · 义务](行为规范002.lean#L1097) · [第 11 条 · 清单义务适用](条文补录2001.lean#L265) · [第 12 条 · 义务](行为规范002.lean#L1101) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 14 条 · 义务](行为规范002.lean#L1105) · [第 15 条 · 条件义务](条文补录401.lean#L1601) · [第 16 条 · 阶段义务](条文补录501.lean#L795) · [第 17 条 · 义务](行为规范002.lean#L1109) · [第 18 条 · 义务](行为规范002.lean#L1113) · [19](杭州市绩效管理条例.lean#L11) · [第 20 条 · 期限余量](数值规则.lean#L810) · [第 21 条 · 义务](行为规范002.lean#L1117) · [第 22 条 · 可选事项正反记录核对](条文补录9701.lean#L532) · [第 23 条 · 义务](行为规范002.lean#L1121) · [第 24 条 · 主体许可行为](条文补录901.lean#L571) · [第 25 条 · 工作日数余量](条文补录002.lean#L1104) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L766) · [27](杭州市绩效管理条例.lean#L57) · [第 28 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 29 条 · 将字限定与同案行为核对](条文补录8101.lean#L191) · [第 30 条 · 义务](行为规范002.lean#L1125) · [第 31 条 · 义务](行为规范002.lean#L1129) · [32](杭州市绩效管理条例.lean#L67) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [34](杭州市绩效管理条例.lean#L27) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 38 条 · 另有规定转致核对](条文补录3301.lean#L628) · [第 39 条 · 本法规的直接适用与参照](条文补录32601.lean#L8) · [第 40 条 · 何时开始施行](条文补录14201.lean#L782) |
| [杭州市良渚古城遗址世界文化遗产保护管理条例](原文/杭州市良渚古城遗址世界文化遗产保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [2](杭州市良渚古城遗址世界文化遗产保护管理条例.lean#L11) · [第 3 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 5 条 · 依规办理核对](条文补录3801.lean#L152) · [第 6 条 · 直接负责事项](条文补录801.lean#L851) · [第 7 条 · 分项义务](条文补录302.lean#L14) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L779) · [第 9 条 · 义务](行为规范002.lean#L1136) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L116) · [第 11 条 · 规划方案核对](条文补录1401.lean#L780) · [第 12 条 · 义务](行为规范002.lean#L1140) · [第 13 条 · 普遍禁止](条文补录701.lean#L404) · [第 14 条 · 禁止行为](条文补录002.lean#L1118) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 16 条 · 阶段义务](条文补录501.lean#L808) · [17](杭州市良渚古城遗址世界文化遗产保护管理条例.lean#L35) · [第 18 条 · 义务](行为规范002.lean#L1144) · [第 19 条 · 协调关系核对](条文补录2701.lean#L467) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 21 条 · 普遍禁止](条文补录701.lean#L417) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1612) · [第 23 条 · 义务](行为规范002.lean#L1148) · [第 24 条 · 义务](行为规范002.lean#L1152) · [第 25 条 · 义务](行为规范002.lean#L1156) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 27 条 · 并列四项任务](条文补录1101.lean#L1625) · [第 28 条 · 推进职责核对](条文补录2801.lean#L611) · [第 29 条 · 义务](行为规范002.lean#L1160) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 31 条 · 组织开展活动](条文补录1701.lean#L389) · [第 32 条 · 办理程度核对](条文补录2501.lean#L559) · [第 33 条 · 责任转致核对](条文补录3301.lean#L642) · [第 34 条 · 罚款区间](数值规则.lean#L823) · [第 35 条 · 完整前件与指定办理分支](条文补录13201.lean#L164) · [第 36 条 · 分项释义同一对象核对](条文补录9201.lean#L146) · [第 37 条 · 何时开始施行](条文补录002.lean#L1137) |
| [杭州市萧山湘湖旅游度假区条例](原文/杭州市萧山湘湖旅游度假区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L333) · [第 3 条 · 原则适用核对](条文补录3801.lean#L166) · [第 4 条 · 分项义务](条文补录302.lean#L36) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 6 条 · 义务](行为规范003.lean#L12) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 8 条 · 并列行为核对](条文补录2301.lean#L418) · [第 9 条 · 清单义务适用](条文补录2001.lean#L279) · [10](杭州市萧山湘湖旅游度假区条例.lean#L11) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L444) · [第 12 条 · 规划方案核对](条文补录1401.lean#L793) · [第 13 条 · 规定要求核对](条文补录1401.lean#L806) · [第 14 条 · 条件禁止](条文补录401.lean#L1614) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L572) · [第 16 条 · 会同办理](条文补录1201.lean#L1092) · [第 17 条 · 数量上限](条文补录101.lean#L777) · [第 18 条 · 禁止](行为规范003.lean#L16) · [第 19 条 · 分句条件义务](条文补录601.lean#L1145) · [第 20 条 · 并列行为核对](条文补录2301.lean#L432) · [第 21 条 · 义务](行为规范003.lean#L20) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L818) · [第 23 条 · 普遍禁止](条文补录701.lean#L430) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1638) · [25](杭州市萧山湘湖旅游度假区条例.lean#L32) · [第 26 条 · 禁止行为](条文补录002.lean#L1150) · [第 27 条 · 罚款区间](数值规则.lean#L840) · [第 28 条 · 主体许可行为](条文补录901.lean#L584) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L194) · [第 30 条 · 何时开始施行](条文补录002.lean#L1175) |
| [杭州市街道居民议事工作规定](原文/杭州市街道居民议事工作规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 地域和事项](条文补录302.lean#L58) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 5 条 · 数量下限](条文补录101.lean#L791) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 7 条 · 数量下限](条文补录101.lean#L803) · [第 8 条 · 任一情形](条文补录002.lean#L1188) · [第 9 条 · 适用语境与选择办理](条文补录13801.lean#L215) · [第 10 条 · 条件义务](条文补录401.lean#L1627) · [第 11 条 · 可选事项正反记录核对](条文补录9701.lean#L572) · [12](杭州市街道居民议事工作规定.lean#L11) · [第 13 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L201) · [第 14 条 · 按时办理](条文补录1201.lean#L1105) · [第 15 条 · 办理程度核对](条文补录2501.lean#L585) · [第 16 条 · 期限余量](数值规则.lean#L854) · [第 17 条 · 加强工作](条文补录1701.lean#L402) · [18](杭州市街道居民议事工作规定.lean#L37) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L624) · [第 20 条 · 何时开始施行](条文补录002.lean#L1205) |
| [杭州市西湖水域保护管理条例](原文/杭州市西湖水域保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L137) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L347) · [第 3 条 · 直接负责事项](条文补录801.lean#L866) · [第 4 条 · 表彰或奖励适用对象核对](条文补录4801.lean#L72) · [第 5 条 · 义务](行为规范003.lean#L27) · [第 6 条 · 义务](行为规范003.lean#L31) · [第 7 条 · 义务](行为规范003.lean#L35) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 9 条 · 立即办理](条文补录1201.lean#L1118) · [第 10 条 · 条件义务](条文补录401.lean#L1640) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L533) · [12](杭州市西湖水域保护管理条例.lean#L11) · [第 13 条 · 义务](行为规范003.lean#L39) · [第 14 条 · 数量上限](条文补录101.lean#L817) · [第 15 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L198) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L118) · [第 17 条 · 前件合读与行使权利](条文补录15301.lean#L839) · [第 18 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 20 条 · 条件义务](条文补录401.lean#L1653) · [21](杭州市西湖水域保护管理条例.lean#L65) · [22](杭州市西湖水域保护管理条例.lean#L31) · [第 23 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 28 条 · 及时办理](条文补录1201.lean#L1131) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 30 条 · 罚款区间](条文补录002.lean#L1218) · [第 31 条 · 罚款区间](条文补录002.lean#L1235) · [第 32 条 · 罚款区间](数值规则.lean#L867) · [第 33 条 · 罚款区间](条文补录002.lean#L1253) · [第 34 条 · 罚款上限](条文补录101.lean#L828) · [第 35 条 · 罚款区间](条文补录002.lean#L1266) · [第 36 条 · 罚款区间](条文补录002.lean#L1279) · [第 37 条 · 条件许可行为](条文补录901.lean#L597) · [第 38 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 40 条 · 何时开始施行](条文补录14201.lean#L796) |
| [杭州市西湖龙井茶保护管理条例](原文/杭州市西湖龙井茶保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 地域和事项](条文补录302.lean#L74) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [第 4 条 · 原则适用核对](条文补录3801.lean#L180) · [第 5 条 · 义务](行为规范003.lean#L46) · [第 6 条 · 直接负责事项](条文补录801.lean#L881) · [第 7 条 · 义务](行为规范003.lean#L50) · [第 8 条 · 义务](行为规范003.lean#L54) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 10 条 · 加强工作](条文补录1701.lean#L415) · [第 11 条 · 直接负责事项](条文补录801.lean#L896) · [12](杭州市西湖龙井茶保护管理条例.lean#L11) · [第 13 条 · 义务](行为规范003.lean#L58) · [第 14 条 · 义务](行为规范003.lean#L62) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L468) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1202) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1216) · [第 18 条 · 义务](行为规范003.lean#L66) · [第 19 条 · 义务](行为规范003.lean#L70) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 23 条 · 数量下限](条文补录101.lean#L839) · [第 24 条 · 规定要求核对](条文补录1401.lean#L819) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L1244) · [第 27 条 · 批准或同意等前提](条文补录501.lean#L821) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 29 条 · 义务](行为规范003.lean#L74) · [第 30 条 · 义务](行为规范003.lean#L78) · [第 31 条 · 义务](行为规范003.lean#L82) · [第 32 条 · 数量下限](条文补录101.lean#L852) · [第 33 条 · 分项禁止](条文补录302.lean#L90) · [34](杭州市西湖龙井茶保护管理条例.lean#L28) · [第 35 条 · 义务](行为规范003.lean#L86) · [第 36 条 · 责任转致核对](条文补录3301.lean#L656) · [第 37 条 · 罚款区间](数值规则.lean#L880) · [第 38 条 · 罚款上限](条文补录101.lean#L865) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 40 条 · 完整前件与指定办理分支](条文补录13201.lean#L181) · [第 41 条 · 可选行为记录](条文补录9901.lean#L202) · [第 42 条 · 何时开始施行](条文补录002.lean#L1295) |
| [杭州市西湖龙井茶基地保护条例](原文/杭州市西湖龙井茶基地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 6 条 · 本地法规内部条款定位及引用条件](条文补录32201.lean#L8) · [第 7 条 · 登记备案要求](条文补录2401.lean#L141) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [9](杭州市西湖龙井茶基地保护条例.lean#L11) · [10](杭州市西湖龙井茶基地保护条例.lean#L41) · [第 11 条 · 条件义务](条文补录401.lean#L1666) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 13 条 · 分句条件义务](条文补录601.lean#L1158) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 15 条 · 条件义务](条文补录401.lean#L1679) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 17 条 · 任一情形](条文补录002.lean#L1308) · [第 18 条 · 罚款区间](条文补录002.lean#L1324) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 20 条 · 罚款区间](条文补录002.lean#L1337) · [第 21 条 · 罚款区间](条文补录002.lean#L1350) · [第 22 条 · 罚款区间](条文补录002.lean#L1363) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 24 条 · 罚款上限](条文补录101.lean#L879) · [第 25 条 · 罚款区间](数值规则.lean#L898) · [第 26 条 · 何时开始施行](条文补录14201.lean#L813) |
| [杭州市跨境电子商务促进条例](原文/杭州市跨境电子商务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L264) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 4 条 · 并列原则核对](条文补录1401.lean#L832) · [第 5 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 6 条 · 义务](行为规范001.lean#L294) · [第 7 条 · 分项义务](条文补录302.lean#L108) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L206) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 11 条 · 明确事项核对](条文补录3001.lean#L129) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 14 条 · 条件义务](条文补录401.lean#L1692) · [15](杭州市跨境电子商务促进条例.lean#L55) · [第 16 条 · 明示途径核对](条文补录2701.lean#L480) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [18](杭州市跨境电子商务促进条例.lean#L11) · [19](杭州市跨境电子商务促进条例.lean#L27) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L831) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L844) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L857) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 24 条 · 义务](行为规范001.lean#L298) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 26 条 · 推进职责核对](条文补录2801.lean#L637) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 28 条 · 支持事项](条文补录1501.lean#L1258) · [第 29 条 · 支持事项](条文补录1501.lean#L1272) · [第 30 条 · 政策表述与资格](条文补录1901.lean#L1035) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L870) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L883) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 38 条 · 义务](行为规范001.lean#L302) · [第 39 条 · 办理程度核对](条文补录2501.lean#L598) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L480) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 44 条 · 鼓励事项](条文补录1501.lean#L1286) · [第 45 条 · 何时开始施行](条文补录14201.lean#L830) |
| [杭州市道路交通安全管理条例](原文/杭州市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a) | 71 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L896) · [第 4 条 · 直接负责事项](条文补录801.lean#L911) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L650) · [8](杭州市道路交通安全管理条例.lean#L11) · [第 9 条 · 标准规范核对](条文补录1401.lean#L845) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 11 条 · 全部条件](条文补录002.lean#L1376) · [第 12 条 · 期限余量](数值规则.lean#L911) · [第 13 条 · 标准规范核对](条文补录1401.lean#L858) · [第 14 条 · 全部条件](条文补录002.lean#L1394) · [15](杭州市道路交通安全管理条例.lean#L52) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 17 条 · 禁止行为](条文补录002.lean#L1411) · [18](杭州市道路交通安全管理条例.lean#L27) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 20 条 · 并列行为核对](条文补录2301.lean#L446) · [第 21 条 · 条件义务](条文补录401.lean#L1705) · [第 22 条 · 及时办理](条文补录1201.lean#L1144) · [第 23 条 · 及时办理](条文补录1201.lean#L1157) · [第 24 条 · 条件义务](条文补录401.lean#L1718) · [第 25 条 · 义务](行为规范003.lean#L93) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1314) · [第 28 条 · 义务](行为规范003.lean#L97) · [第 29 条 · 任一情形](条文补录002.lean#L1429) · [第 30 条 · 另有规定例外核对](条文补录8001.lean#L131) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L348) · [第 33 条 · 分项义务](条文补录302.lean#L133) · [第 34 条 · 阶段义务](条文补录501.lean#L834) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 36 条 · 禁止分支的明文例外](条文补录11501.lean#L84) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 38 条 · 条件义务](条文补录401.lean#L1731) · [第 39 条 · 阶段义务](条文补录501.lean#L847) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 42 条 · 分项义务](条文补录302.lean#L155) · [第 43 条 · 立即办理](条文补录1201.lean#L1170) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 45 条 · 义务](行为规范003.lean#L101) · [第 46 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 47 条 · 制度建设动作核对](条文补录7201.lean#L266) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 49 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 50 条 · 义务](行为规范003.lean#L105) · [第 51 条 · 条件禁止](条文补录401.lean#L1744) · [第 52 条 · 义务](行为规范003.lean#L109) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 54 条 · 责任转致核对](条文补录3301.lean#L670) · [第 55 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L232) · [第 56 条 · 单独分句中的选择办理](条文补录16401.lean#L119) · [第 57 条 · 主体许可行为](条文补录901.lean#L610) · [第 58 条 · 罚款区间](条文补录002.lean#L1445) · [第 59 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L233) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 61 条 · 罚款区间](条文补录002.lean#L1463) · [第 62 条 · 同版引条前件](条文补录10201.lean#L48) · [第 63 条 · 罚款区间](条文补录002.lean#L1476) · [第 64 条 · 罚款区间](条文补录002.lean#L1489) · [第 65 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 66 条 · 罚款区间](条文补录002.lean#L1502) · [第 67 条 · 罚款区间](条文补录002.lean#L1515) · [第 68 条 · 罚款区间](条文补录002.lean#L1528) · [第 69 条 · 罚款区间](条文补录002.lean#L1541) · [第 70 条 · 条件义务](条文补录401.lean#L1757) · [第 71 条 · 何时开始施行](条文补录14201.lean#L844) |
| [杭州市钱塘江综合保护与发展条例](原文/杭州市钱塘江综合保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L237) · [第 3 条 · 原则适用核对](条文补录3801.lean#L208) · [第 4 条 · 直接负责事项](条文补录801.lean#L926) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 6 条 · 义务](行为规范003.lean#L116) · [7](杭州市钱塘江综合保护与发展条例.lean#L11) · [第 8 条 · 组织实施主体](条文补录2201.lean#L610) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 10 条 · 义务](行为规范003.lean#L120) · [第 11 条 · 义务](行为规范003.lean#L124) · [第 12 条 · 义务](行为规范003.lean#L128) · [第 13 条 · 加强工作](条文补录1701.lean#L428) · [第 14 条 · 层级履行核对](条文补录4701.lean#L103) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 17 条 · 义务](行为规范003.lean#L132) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 19 条 · 义务](行为规范003.lean#L136) · [第 20 条 · 义务](行为规范003.lean#L140) · [第 21 条 · 义务](行为规范003.lean#L144) · [第 22 条 · 义务](行为规范003.lean#L148) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1651) · [第 24 条 · 义务](行为规范003.lean#L152) · [第 25 条 · 义务](行为规范003.lean#L156) · [第 26 条 · 义务](行为规范003.lean#L160) · [第 27 条 · 义务](行为规范003.lean#L164) · [第 28 条 · 义务](行为规范003.lean#L168) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L909) · [第 30 条 · 阶段义务](条文补录501.lean#L860) · [第 31 条 · 直接负责事项](条文补录801.lean#L941) · [第 32 条 · 法律法规转致](条文补录1001.lean#L364) · [第 33 条 · 罚款区间](数值规则.lean#L925) · [第 34 条 · 任一情形](条文补录002.lean#L1554) · [第 35 条 · 完整前件与适用依据分支](条文补录13201.lean#L198) · [36](杭州市钱塘江综合保护与发展条例.lean#L30) · [第 37 条 · 何时开始施行](条文补录002.lean#L1570) |
| [杭州市限制养犬规定](原文/杭州市限制养犬规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 5 条 · 条件权利行使](条文补录901.lean#L623) · [第 6 条 · 决定审批主体](条文补录2201.lean#L623) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L873) · [第 8 条 · 条件义务](条文补录401.lean#L1770) · [第 9 条 · 日数余量](条文补录002.lean#L1583) · [第 10 条 · 期限余量](数值规则.lean#L938) · [第 11 条 · 立即办理](条文补录1201.lean#L1183) · [12](杭州市限制养犬规定.lean#L11) · [13](杭州市限制养犬规定.lean#L27) · [第 14 条 · 全部条件](条文补录002.lean#L1597) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L498) · [第 16 条 · 罚款区间](条文补录002.lean#L1616) · [第 17 条 · 罚款区间](条文补录002.lean#L1629) · [第 18 条 · 罚款区间](条文补录002.lean#L1642) · [第 19 条 · 完整前件与指定办理分支](条文补录13201.lean#L215) · [第 20 条 · 司法机关追究分支](条文补录1001.lean#L377) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L390) · [第 23 条 · 参照依据与可比性记录](条文补录15002.lean#L10) · [第 24 条 · 何时开始施行](条文补录14201.lean#L858) |
| [杭州市院前医疗急救管理条例](原文/杭州市院前医疗急救管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8) | 34 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域和事项](条文补录302.lean#L175) · [第 3 条 · 直接负责事项](条文补录801.lean#L956) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 6 条 · 义务](行为规范003.lean#L175) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 8 条 · 条件义务](条文补录401.lean#L1783) · [第 9 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 10 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 11 条 · 分项义务](条文补录302.lean#L194) · [第 12 条 · 分项义务](条文补录302.lean#L215) · [第 13 条 · 首项核对办理要求](条文补录17501.lean#L117) · [第 14 条 · 义务](行为规范003.lean#L179) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 17 条 · 义务](行为规范003.lean#L183) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L1171) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 21 条 · 分句条件义务](条文补录601.lean#L1184) · [第 22 条 · 分句条件义务](条文补录601.lean#L1197) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 25 条 · 义务](行为规范003.lean#L187) · [第 26 条 · 职责分工事项](条文补录801.lean#L986) · [27](杭州市院前医疗急救管理条例.lean#L11) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [29](杭州市院前医疗急救管理条例.lean#L33) · [第 30 条 · 义务](行为规范003.lean#L191) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 32 条 · 禁止行为](条文补录002.lean#L1662) · [第 33 条 · 责任转致核对](条文补录3301.lean#L684) · [第 34 条 · 何时开始施行](条文补录14401.lean#L42) |
| [杭州市非道路移动机械排气污染防治规定](原文/杭州市非道路移动机械排气污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L252) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 义务](行为规范003.lean#L198) · [第 5 条 · 直接负责事项](条文补录801.lean#L1001) · [第 6 条 · 行动优先性核对](条文补录2501.lean#L611) · [第 7 条 · 义务](行为规范003.lean#L202) · [第 8 条 · 组织实施主体](条文补录2201.lean#L636) · [第 9 条 · 期限余量](数值规则.lean#L953) · [第 10 条 · 工作日数余量](条文补录002.lean#L1682) · [第 11 条 · 标准规范核对](条文补录1401.lean#L871) · [第 12 条 · 并列义务](条文补录401.lean#L1796) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 15 条 · 义务](行为规范003.lean#L206) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 17 条 · 会同办理](条文补录1201.lean#L1196) · [第 18 条 · 义务](行为规范003.lean#L210) · [第 19 条 · 责任转致核对](条文补录3301.lean#L698) · [20](杭州市非道路移动机械排气污染防治规定.lean#L11) · [第 21 条 · 罚款区间](条文补录002.lean#L1696) · [第 22 条 · 何时开始施行](条文补录14201.lean#L872) |
| [杭州市预防和制止家庭暴力条例](原文/杭州市预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3) | 30 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 3 条 · 地域和事项](条文补录302.lean#L236) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L516) · [第 6 条 · 明示权利分句的行使与保留](条文补录30201.lean#L55) · [第 7 条 · 义务](行为规范001.lean#L309) · [第 8 条 · 并列两项任务](条文补录1101.lean#L1677) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L922) · [第 10 条 · 整句前提与履行义务](条文补录27101.lean#L45) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [13](杭州市预防和制止家庭暴力条例.lean#L53) · [第 14 条 · 分句条件义务](条文补录601.lean#L1210) · [第 15 条 · 及时办理](条文补录1201.lean#L1209) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L637) · [第 17 条 · 整句前提与履行义务](条文补录27101.lean#L62) · [第 18 条 · 义务](行为规范001.lean#L313) · [第 19 条 · 整句前提与履行义务](条文补录27101.lean#L79) · [第 20 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 21 条 · 阶段义务](条文补录501.lean#L886) · [第 22 条 · 义务](行为规范001.lean#L317) · [23](杭州市预防和制止家庭暴力条例.lean#L68) · [24](杭州市预防和制止家庭暴力条例.lean#L11) · [25](杭州市预防和制止家庭暴力条例.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L321) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L1342) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 30 条 · 何时开始施行](条文补录14401.lean#L56) |
| [杭州老字号传承与发展条例](原文/杭州老字号传承与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L361) · [第 3 条 · 原则适用核对](条文补录3801.lean#L222) · [第 4 条 · 直接负责事项](条文补录801.lean#L1016) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1690) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 7 条 · 并列原则核对](条文补录1401.lean#L884) · [第 8 条 · 全部条件](条文补录002.lean#L1709) · [第 9 条 · 全部条件](条文补录002.lean#L1726) · [10](杭州老字号传承与发展条例.lean#L11) · [第 11 条 · 数量下限](条文补录101.lean#L890) · [第 12 条 · 义务](行为规范003.lean#L217) · [第 13 条 · 期限余量](数值规则.lean#L968) · [第 14 条 · 会同分工核对](条文补录4401.lean#L60) · [第 15 条 · 制定编制主体](条文补录2201.lean#L649) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 17 条 · 义务](行为规范003.lean#L221) · [第 18 条 · 分句条件义务](条文补录601.lean#L1223) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1222) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 25 条 · 义务](行为规范003.lean#L225) · [第 26 条 · 义务](行为规范003.lean#L229) · [第 27 条 · 明示途径核对](条文补录2701.lean#L506) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L487) · [29](杭州老字号传承与发展条例.lean#L31) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 31 条 · 限期指令核对](条文补录2601.lean#L96) · [第 32 条 · 列举情形之一](条文补录302.lean#L252) · [第 33 条 · 条件义务](条文补录401.lean#L1809) · [第 34 条 · 依法办理主体核对](条文补录5501.lean#L68) · [35](杭州老字号传承与发展条例.lean#L58) · [第 36 条 · 可选参照与事项核对](条文补录8501.lean#L375) · [第 37 条 · 何时开始施行](条文补录002.lean#L1744) |
| [杭州西湖文化景观保护管理条例](原文/杭州西湖文化景观保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703) | 25 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L155) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L29) · [第 4 条 · 职责分工事项](条文补录801.lean#L1031) · [第 5 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 6 条 · 范围含有明示项目](条文补录21201.lean#L34) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 8 条 · 公告发布主体](条文补录2201.lean#L662) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 10 条 · 条件义务](条文补录401.lean#L1822) · [11](杭州西湖文化景观保护管理条例.lean#L11) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L1236) · [第 13 条 · 阶段义务](条文补录501.lean#L899) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L534) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L194) · [第 16 条 · 并列行为核对](条文补录2301.lean#L460) · [第 17 条 · 义务](行为规范001.lean#L328) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 19 条 · 办理程度核对](条文补录2501.lean#L650) · [20](杭州西湖文化景观保护管理条例.lean#L30) · [第 21 条 · 单位及个人监督权核对](条文补录4001.lean#L131) · [第 22 条 · 处罚转致核对](条文补录3301.lean#L712) · [第 23 条 · 同版引款前件](条文补录10201.lean#L66) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 25 条 · 何时开始施行](条文补录14201.lean#L886) |
| [杭州西湖风景名胜区管理条例](原文/杭州西湖风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L156) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 4 条 · 特定区域内外与界线核定](条文补录31601.lean#L8) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 6 条 · 职责分工事项](条文补录801.lean#L1046) · [第 7 条 · 并列行为核对](条文补录2301.lean#L474) · [第 8 条 · 并列义务](条文补录402.lean#L15) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L146) · [第 10 条 · 分类列举的正向归入](条文补录21201.lean#L56) · [第 11 条 · 清单义务适用](条文补录2001.lean#L293) · [第 12 条 · 组织实施主体](条文补录2201.lean#L675) · [第 13 条 · 条件义务](条文补录402.lean#L28) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L935) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 17 条 · 直接禁止行为](条文补录14816.lean#L13) · [18](杭州西湖风景名胜区管理条例.lean#L11) · [第 19 条 · 普遍禁止](条文补录701.lean#L443) · [20](杭州西湖风景名胜区管理条例.lean#L56) · [第 21 条 · 条件义务](条文补录402.lean#L41) · [第 22 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 24 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L113) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L552) · [第 26 条 · 前件合读与禁止行为](条文补录15301.lean#L1019) · [第 27 条 · 禁止行为](条文补录002.lean#L1757) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L663) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 30 条 · 协调关系核对](条文补录2701.lean#L519) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L741) · [32](杭州西湖风景名胜区管理条例.lean#L26) · [第 33 条 · 义务](行为规范003.lean#L236) · [第 34 条 · 指定事件之后的办理记录](条文补录13601.lean#L42) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L570) · [第 36 条 · 制定编制主体](条文补录2201.lean#L688) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 38 条 · 及时办理](条文补录1201.lean#L1235) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 40 条 · 办理程度核对](条文补录2501.lean#L676) · [第 41 条 · 办理程度核对](条文补录2501.lean#L689) · [第 42 条 · 制定文件](条文补录1601.lean#L948) · [第 43 条 · 许可条件与依据](条文补录2101.lean#L207) · [第 44 条 · 阶段义务](条文补录501.lean#L912) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L588) · [第 46 条 · 指定事件之后的办理记录](条文补录13601.lean#L58) · [第 47 条 · 义务](行为规范003.lean#L240) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L606) · [第 50 条 · 罚款区间](条文补录002.lean#L1782) · [第 51 条 · 同版引条前件](条文补录10201.lean#L84) · [第 52 条 · 罚款区间](条文补录002.lean#L1795) · [第 53 条 · 罚款区间](条文补录002.lean#L1808) · [第 54 条 · 罚款区间](条文补录002.lean#L1821) · [第 55 条 · 罚款区间](条文补录002.lean#L1838) · [第 56 条 · 罚款区间](条文补录002.lean#L1851) · [第 57 条 · 罚款区间](条文补录002.lean#L1866) · [第 58 条 · 罚款区间](条文补录002.lean#L1882) · [第 59 条 · 罚款区间](数值规则.lean#L982) · [第 60 条 · 罚款区间](条文补录002.lean#L1895) · [第 61 条 · 阶段义务](条文补录501.lean#L925) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 63 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 64 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 65 条 · 司法机关追究分支](条文补录1001.lean#L442) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 67 条 · 何时开始施行](条文补录14201.lean#L900) |
| [杭州西溪国家湿地公园保护管理条例](原文/杭州西溪国家湿地公园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6) | 63 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L897) · [第 4 条 · 义务](行为规范003.lean#L247) · [第 5 条 · 分项义务](条文补录302.lean#L273) · [第 6 条 · 义务](行为规范003.lean#L251) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L961) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L161) · [第 10 条 · 义务](行为规范003.lean#L255) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 12 条 · 分句条件禁止](条文补录601.lean#L1249) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L532) · [第 14 条 · 条件义务](条文补录402.lean#L54) · [第 15 条 · 分句条件义务](条文补录601.lean#L1262) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 17 条 · 及时办理](条文补录1201.lean#L1248) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [19](杭州西溪国家湿地公园保护管理条例.lean#L11) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 22 条 · 义务](行为规范003.lean#L259) · [第 23 条 · 规定要求核对](条文补录1401.lean#L910) · [第 24 条 · 禁止事项明示除外核对](条文补录8601.lean#L83) · [第 25 条 · 义务](行为规范003.lean#L263) · [第 26 条 · 条件义务](条文补录402.lean#L67) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L137) · [28](杭州西溪国家湿地公园保护管理条例.lean#L34) · [第 29 条 · 义务](行为规范003.lean#L267) · [第 30 条 · 义务](行为规范003.lean#L271) · [第 31 条 · 分句条件义务](条文补录601.lean#L1275) · [第 32 条 · 禁止行为](条文补录002.lean#L1909) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 34 条 · 义务](行为规范003.lean#L275) · [第 35 条 · 义务](行为规范003.lean#L279) · [第 36 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 37 条 · 条件义务](条文补录402.lean#L80) · [第 38 条 · 义务](行为规范003.lean#L283) · [第 39 条 · 义务](行为规范003.lean#L287) · [第 40 条 · 条件许可行为](条文补录901.lean#L636) · [第 41 条 · 擅自行为限制](条文补录1301.lean#L793) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 43 条 · 分项义务](条文补录302.lean#L293) · [第 44 条 · 义务](行为规范003.lean#L291) · [第 45 条 · 义务](行为规范003.lean#L295) · [第 46 条 · 义务](行为规范003.lean#L299) · [第 47 条 · 义务](行为规范003.lean#L303) · [第 48 条 · 责任转致核对](条文补录3301.lean#L726) · [第 49 条 · 罚款区间](条文补录002.lean#L1932) · [第 50 条 · 罚款区间](条文补录002.lean#L1945) · [第 51 条 · 罚款区间](条文补录002.lean#L1958) · [第 52 条 · 罚款区间](条文补录002.lean#L1971) · [第 53 条 · 倍数罚款](条文补录101.lean#L901) · [第 54 条 · 罚款区间](条文补录002.lean#L1984) · [第 55 条 · 罚款区间](条文补录002.lean#L1997) · [第 56 条 · 罚款区间](条文补录002.lean#L2010) · [第 57 条 · 罚款区间](条文补录002.lean#L2023) · [第 58 条 · 罚款区间](条文补录002.lean#L2036) · [第 59 条 · 罚款区间](数值规则.lean#L995) · [第 60 条 · 罚款区间](条文补录002.lean#L2050) · [第 61 条 · 完整前件与指定办理分支](条文补录13201.lean#L232) · [第 62 条 · 规划方案核对](条文补录1401.lean#L923) · [第 63 条 · 何时开始施行](条文补录14201.lean#L914) |
| [杭州钱塘新区条例](原文/杭州钱塘新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L389) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L222) · [第 4 条 · 义务](行为规范001.lean#L335) · [第 5 条 · 并列义务](条文补录402.lean#L93) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 7 条 · 及时办理](条文补录1201.lean#L1261) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L207) · [9](杭州钱塘新区条例.lean#L11) · [第 10 条 · 征求职责核对](条文补录2801.lean#L663) · [第 11 条 · 义务](行为规范001.lean#L339) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 13 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 14 条 · 规定要求核对](条文补录1401.lean#L936) · [第 15 条 · 义务](行为规范001.lean#L343) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L676) · [第 17 条 · 制定文件](条文补录1601.lean#L987) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L624) · [第 19 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 20 条 · 组织职责核对](条文补录2801.lean#L689) · [第 21 条 · 并列行为核对](条文补录2301.lean#L488) · [第 22 条 · 义务](行为规范001.lean#L347) · [23](杭州钱塘新区条例.lean#L52) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L506) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L1000) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L702) · [第 28 条 · 义务](行为规范001.lean#L351) · [第 29 条 · 何时开始施行](条文补录14201.lean#L928) |
| [杭州高新技术产业开发区条例](原文/杭州高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L403) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 义务](行为规范003.lean#L310) · [第 5 条 · 支持事项](条文补录1501.lean#L1384) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L715) · [第 7 条 · 清单职责适用](条文补录2001.lean#L307) · [第 8 条 · 并列义务](条文补录402.lean#L106) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L525) · [第 11 条 · 及时办理](条文补录1201.lean#L1274) · [12](杭州高新技术产业开发区条例.lean#L11) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L1013) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 17 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L43) · [第 18 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 19 条 · 推进职责核对](条文补录2801.lean#L728) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 21 条 · 义务](行为规范003.lean#L314) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 23 条 · 推动职责核对](条文补录2801.lean#L741) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 25 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [26](杭州高新技术产业开发区条例.lean#L28) · [第 27 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 30 条 · 会同办理](条文补录1201.lean#L1287) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L1039) · [第 32 条 · 支持事项](条文补录1501.lean#L1412) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 34 条 · 何时开始施行](条文补录002.lean#L2063) |
| [浙江天目山国家级自然保护区条例](原文/浙江天目山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136) | 37 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L267) · [3](浙江天目山国家级自然保护区条例.lean#L56) · [第 4 条 · 并列行为核对](条文补录2301.lean#L502) · [第 5 条 · 义务](行为规范003.lean#L321) · [第 6 条 · 义务](行为规范003.lean#L325) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 8 条 · 义务](行为规范003.lean#L329) · [第 9 条 · 普遍禁止](条文补录701.lean#L456) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 11 条 · 义务](行为规范003.lean#L333) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 13 条 · 义务](行为规范003.lean#L337) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [第 16 条 · 义务](行为规范003.lean#L341) · [第 17 条 · 义务](行为规范003.lean#L345) · [第 18 条 · 义务](行为规范003.lean#L349) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 20 条 · 义务](行为规范003.lean#L353) · [21](浙江天目山国家级自然保护区条例.lean#L66) · [第 22 条 · 义务](行为规范003.lean#L357) · [第 23 条 · 规定要求核对](条文补录1401.lean#L949) · [第 24 条 · 会同办理](条文补录1201.lean#L1300) · [第 25 条 · 义务](行为规范003.lean#L361) · [第 26 条 · 义务](行为规范003.lean#L365) · [第 27 条 · 清单义务适用](条文补录2001.lean#L321) · [第 28 条 · 义务](行为规范003.lean#L369) · [第 29 条 · 义务](行为规范003.lean#L373) · [第 30 条 · 义务](行为规范003.lean#L377) · [31](浙江天目山国家级自然保护区条例.lean#L11) · [第 32 条 · 协助职责核对](条文补录2801.lean#L754) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L740) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [35](浙江天目山国家级自然保护区条例.lean#L28) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L249) · [第 37 条 · 何时开始施行](条文补录002.lean#L2076) |
| [杭州市人民代表大会常务委员会关于授权市人民政府调整适用《杭州市销售燃放烟花爆竹管理条例》有关规定的决定](原文/杭州市人民代表大会常务委员会关于授权市人民政府调整适用《杭州市销售燃放烟花爆竹管理条例》有关规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd41b63e49) | 待核 | [原文第 27 行](原文/杭州市人民代表大会常务委员会关于授权市人民政府调整适用《杭州市销售燃放烟花爆竹管理条例》有关规定的决定.md?plain=1#L27) · [节选 · 自公布之日起算](条文节选.lean#L8) |
