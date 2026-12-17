# 重庆市地方性法规

[返回重庆市](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 232 件**　共归档 232 件，其中 8 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 10,616 / 10,616 个可计条号，其中 10,393 条涉及具体规则，另有 223 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中国（重庆）自由贸易试验区条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887)

索引公布日 2019-09-26，施行日 2019-11-01。

> 第十八条　自贸试验区内登记设立的企业到重庆辖区内其他地区再投资或者开展业务的，适用自贸试验区投资政策，但是投资项目备案遵循属地备案原则的除外。

[第 18 条 · 区内企业对市内其他地区投资 · 查看 Lean 形式化](中国（重庆）自由贸易试验区条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区内企业对市内其他地区投资。区内企业向重庆其他地区投资或营业适用试验区政策，属地项目备案除外。 -/
def freeTradeReinvestmentPolicyApplies (registeredInZone activityElsewhereInChongqing localFilingException : Bool) : Bool :=
  registeredInZone && activityElsewhereInChongqing && !localFilingException
theorem freeTradeReinvestmentRuleIff (registeredInZone activityElsewhereInChongqing localFilingException : Bool) :
    freeTradeReinvestmentPolicyApplies registeredInZone activityElsewhereInChongqing localFilingException = true ↔
    registeredInZone = true ∧ activityElsewhereInChongqing = true ∧ localFilingException = false := by
  cases registeredInZone <;> cases activityElsewhereInChongqing <;> cases localFilingException <;> decide
example : freeTradeReinvestmentPolicyApplies true true false = true := by decide
example : freeTradeReinvestmentPolicyApplies true true true = false := by decide
```

</details>

> 第二十一条　自贸试验区实行国际贸易"单一窗口"服务模式，实施海关、边检、海事、税务、外汇等口岸管理部门信息共享、监管互认、执法互助。
> 自贸试验区应当推进国际贸易"单一窗口"服务模式改革创新，公示口岸进出口收费目录清单，定期对收费标准的合理性进行评估，完善在线收付汇、出口退税申报等功能，共享国际贸易链条信息，支持扩大跨部门联网核查监管证件范围。
> 自贸试验区应当依托中新（重庆）战略性互联互通示范项目（以下简称中新互联互通项目），加强与新加坡"单一窗口"数据与信息的对接。

[第 21 条 · 贸易单一窗口治理 · 查看 Lean 形式化](中国（重庆）自由贸易试验区条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 贸易单一窗口治理。多部门共享互认和互助，公示及评估收费，完善收付汇退税、共享核验并衔接新加坡窗口。 -/
def freeTradeSingleWindowGovernance (agencyInformationSharing mutualRecognitionAndAssistance publishesChargeList reviewsChargeReasonableness onlineForeignExchangeAndRefunds tradeChainSharing broaderCertificateVerification singaporeSingleWindowConnection : Bool) : Bool :=
  agencyInformationSharing && mutualRecognitionAndAssistance && publishesChargeList && reviewsChargeReasonableness && onlineForeignExchangeAndRefunds && tradeChainSharing && broaderCertificateVerification && singaporeSingleWindowConnection

theorem freeTradeSingleWindowGovernanceIff (agencyInformationSharing mutualRecognitionAndAssistance publishesChargeList reviewsChargeReasonableness onlineForeignExchangeAndRefunds tradeChainSharing broaderCertificateVerification singaporeSingleWindowConnection : Bool) :
    freeTradeSingleWindowGovernance agencyInformationSharing mutualRecognitionAndAssistance publishesChargeList reviewsChargeReasonableness onlineForeignExchangeAndRefunds tradeChainSharing broaderCertificateVerification singaporeSingleWindowConnection = true ↔ agencyInformationSharing = true ∧ mutualRecognitionAndAssistance = true ∧ publishesChargeList = true ∧ reviewsChargeReasonableness = true ∧ onlineForeignExchangeAndRefunds = true ∧ tradeChainSharing = true ∧ broaderCertificateVerification = true ∧ singaporeSingleWindowConnection = true := by
  simp [freeTradeSingleWindowGovernance, Bool.and_eq_true, and_assoc]

example : freeTradeSingleWindowGovernance true true true true true true true true = true := by decide
example : freeTradeSingleWindowGovernance false true true true true true true true = false := by decide
example : freeTradeSingleWindowGovernance true false true true true true true true = false := by decide
example : freeTradeSingleWindowGovernance true true false true true true true true = false := by decide
example : freeTradeSingleWindowGovernance true true true false true true true true = false := by decide
example : freeTradeSingleWindowGovernance true true true true false true true true = false := by decide
example : freeTradeSingleWindowGovernance true true true true true false true true = false := by decide
example : freeTradeSingleWindowGovernance true true true true true true false true = false := by decide
example : freeTradeSingleWindowGovernance true true true true true true true false = false := by decide
```

</details>

> 第二十八条　自贸试验区实行下列跨境金融结算服务改革创新：
> （一）实施适应内陆加工贸易、转口贸易等多种贸易业态的结算便利化措施；
> （二）探索与要素市场跨境交易相适应的外汇收支便利化措施，支持区域要素市场开展国际贸易业务；
> （三）支持发展总部经济，放宽跨国公司跨境资金集中运营管理准入条件；
> （四）允许重庆市内银行业金融机构与自贸试验区内符合条件的支付机构合作，按照有关规定为跨境电子商务提供跨境本外币支付结算服务；
> （五）推进支付机构外汇业务发展，在保证交易真实性、合法性的情况下，支持支付机构逐步扩大业务范围；
> （六）探索建立与自贸试验区内各项跨境收支业务相适应的本外币账户管理体系；
> （七）简化经常项目外汇收支手续，对区内货物贸易外汇管理分类等级为A类企业的外汇收入无需开立待核查账户。

[第 28 条 · 第七项 · 查看 Lean 形式化](中国（重庆）自由贸易试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项。区内货物贸易外汇管理分类等级为A类企业的外汇收入免开待核查账户。 -/
def accountExemption (inZone classA foreignExchangeIncome : Bool) : Bool :=
  inZone && classA && foreignExchangeIncome

theorem accountExemptionRequiresAll (inZone classA foreignExchangeIncome : Bool)
    (h : accountExemption inZone classA foreignExchangeIncome = true) :
    inZone = true ∧ classA = true ∧ foreignExchangeIncome = true := by
  cases inZone <;> cases classA <;> cases foreignExchangeIncome <;>
    simp_all [accountExemption]

example : accountExemption true true true = true := by decide
example : accountExemption true false true = false := by decide
example : accountExemption false true true = false := by decide
```

</details>

> 第四十五条　自贸试验区应当建立行政权责清单制度，深化简政放权、放管结合、优化服务改革，提高行政管理效能，营造公平公正的市场环境，加大制度创新和政府职能转变力度，对新技术、新产业、新模式、新产品、新业态推行包容审慎的监管制度，降低制度性交易成本。
> 除法律、行政法规或者国务院另有规定外，不得对自贸试验区企业设置检查和评比项目。

[第 45 条 · 第二款 · 查看 Lean 形式化](中国（重庆）自由贸易试验区条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。对区内企业设置检查或评比项目，法律、行政法规或国务院另有规定时适用该款例外。 -/
def projectProhibited (zoneEnterprise inspectionOrAssessment lawException
    regulationException stateCouncilException : Bool) : Bool :=
  zoneEnterprise && inspectionOrAssessment &&
    !(lawException || regulationException || stateCouncilException)

theorem coveredProjectProhibitedWithoutException :
    projectProhibited true true false false false = true := by decide

example : projectProhibited true true false true false = false := by decide
example : projectProhibited true true false false true = false := by decide
example : projectProhibited false true false false false = false := by decide
```

</details>

### [重庆市专业技术人员继续教育条例](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea)

索引公布日 2025-07-31，施行日 2025-07-31。

> 第六条　专业技术人员接受继续教育，享受下列权利：
> （一）每年接受继续教育的累计时间应当符合国家有关规定；
> （二）接受继续教育期间享受与本单位在岗工作人员同等的工资、福利待遇，但是与本单位另有约定的除外；
> （三）有权就侵害其接受继续教育权利的行为向人力资源和社会保障部门或者行业主管部门提出申诉或者申请仲裁。

[第 6 条 · 第二项工资和福利待遇 · 查看 Lean 形式化](重庆市专业技术人员继续教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项工资和福利待遇。单位另有约定时适用例外。 -/
def payBenefitsRule (otherAgreement equalPay equalBenefits : Bool) : Bool :=
  otherAgreement || (equalPay && equalBenefits)
theorem equalTreatmentWithoutAgreement (pay benefits : Bool) :
    payBenefitsRule false pay benefits = (pay && benefits) := rfl
example : payBenefitsRule true false false = true := by decide
example : payBenefitsRule false true false = false := by decide
```

</details>

> 第十条　普通高等院校、经教育行政主管部门批准登记的各类职业教育机构，可以在其专业范围内从事继续教育活动。其他单位设立从事专业技术人员继续教育专门机构的，应当经教育行政主管部门会同人力资源和社会保障部门审批。

[第 10 条 · 两类机构的从事条件 · 查看 Lean 形式化](重庆市专业技术人员继续教育条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类机构的从事条件。高校或获教育部门批准登记的职教机构限在专业范围内从事，其他单位设立专门机构须联合审批。 -/
def regularProvider (university registeredVocational inScope : Bool) : Bool :=
  (university || registeredVocational) && inScope

def specializedInstitutionApproved (educationApproval humanResourcesApproval : Bool) : Bool :=
  educationApproval && humanResourcesApproval
theorem registeredVocationalWithinScope (university : Bool) :
    regularProvider university true true = true := by cases university <;> decide
example : regularProvider true false false = false := by decide
example : specializedInstitutionApproved true true = true := by decide
example : specializedInstitutionApproved true false = false := by decide
```

</details>

> 第十二条　专业技术人员应当在接受完继续教育后，凭有关证书或者证明文件，向所在单位或者代理其人事档案的人才交流机构申请记载。

[第 12 条 · 申请记载所需材料和受理主体 · 查看 Lean 形式化](重庆市专业技术人员继续教育条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请记载所需材料和受理主体。教育完成后，凭证书或证明文件向单位或代理档案的人才交流机构申请。 -/
def recordApplication (completed certificate proof unit archiveAgent : Bool) : Bool :=
  completed && (certificate || proof) && (unit || archiveAgent)
theorem completionRequired (certificate proof unit agent : Bool) :
    recordApplication false certificate proof unit agent = false := rfl
example : recordApplication true false true false true = true := by decide
example : recordApplication true true false false false = false := by decide
```

</details>

> 第十六条　企、事业单位的继续教育经费按照国家会计制度和财务管理的规定在职工教育经费中支付。职工继续教育经费的比例不得低于职工工资总额的1.5％。
> 继续教育经费实行专款专用，不得截留、侵占、挪用。

[第 16 条 · 经费最低比例和专款专用 · 查看 Lean 形式化](重庆市专业技术人员继续教育条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费最低比例和专款专用。最低比例为工资总额的1.5%，并禁止截留、侵占和挪用。金额以同一最小单位表示。 -/
def fundingMinimum (fund wages : Nat) : Bool :=
  decide (3 * wages ≤ 200 * fund)

def earmarkedFunding (withheld seized diverted : Bool) : Bool :=
  !(withheld || seized || diverted)
theorem exactFundingThreshold (fund wages : Nat) (h : 3 * wages = 200 * fund) :
    fundingMinimum fund wages = true := by
  simp [fundingMinimum, h]
example : fundingMinimum 15 1000 = true := by decide
example : fundingMinimum 14 1000 = false := by decide
example : earmarkedFunding false true false = false := by decide
```

</details>

### [重庆市中医药条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29)

索引公布日 2021-11-25，施行日 2022-03-01。

> 第四十二条　中医药高等院校（系）应当加强对临床教学基地的管理，强化临床教学职能，其附属医院应当设立覆盖主要临床科室的教学门诊和教学病床。
> 中医医院根据院校双方协议挂牌成为高等院校附属中医医院，应当征求市中医药主管部门和市教育行政部门意见。

[第 42 条 · 第二款 · 查看 Lean 形式化](重庆市中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。中医医院根据院校双方协议挂牌成为高等院校附属中医医院时，须征求市中医药主管部门和市教育行政部门意见。 -/
def affiliationConsultationSatisfied (affiliationByAgreement consultedMedicine
    consultedEducation : Bool) : Bool :=
  !affiliationByAgreement || (consultedMedicine && consultedEducation)

theorem affiliationConsultationRequiresBoth (consultedMedicine consultedEducation : Bool)
    (h : affiliationConsultationSatisfied true consultedMedicine consultedEducation = true) :
    consultedMedicine = true ∧ consultedEducation = true := by
  simpa [affiliationConsultationSatisfied, Bool.and_eq_true] using h

example : affiliationConsultationSatisfied true true true = true := by decide
example : affiliationConsultationSatisfied true true false = false := by decide
example : affiliationConsultationSatisfied true false true = false := by decide
```

</details>

> 第五十一条　市、区县（自治县）人民政府应当将中医药事业发展经费纳入本级财政预算，建立完善社会多元投入机制，承担公立中医医院的办医主体责任，落实对公立中医医院基本建设、设备购置、重点学科专科发展、人才培养等的政府投入，为中医药事业发展提供政策支持和条件保障。
> 市、区县（自治县）人民政府及其有关部门制定基本医疗保险支付政策、药物政策等医药卫生政策，应当有中医药主管部门参加，并征求中医药专家和中医医疗机构的意见。

[第 51 条 · 第一款中预算和投入机制义务 · 查看 Lean 形式化](重庆市中医药条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中预算和投入机制义务。市及区县（自治县）人民政府均应将中医药事业发展经费纳入本级预算，并建立完善社会多元投入机制。 -/
inductive GovernmentLevel where
  | municipality | districtOrCounty | other

def developmentFundingDutiesSatisfied (level : GovernmentLevel)
    (inOwnBudget diversifiedInvestmentMechanism : Bool) : Bool :=
  match level with
  | .municipality | .districtOrCounty => inOwnBudget && diversifiedInvestmentMechanism
  | .other => true

theorem localBudgetAloneInsufficient :
    developmentFundingDutiesSatisfied .municipality true false = false ∧
    developmentFundingDutiesSatisfied .districtOrCounty true false = false := by decide

example : developmentFundingDutiesSatisfied .districtOrCounty true true = true := by decide
example : developmentFundingDutiesSatisfied .municipality false true = false := by decide
```

</details>

### [重庆市乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b)

索引公布日 2022-07-22，施行日 2022-09-01。

> 第六条　村民委员会、农村集体经济组织、新型农业经营主体和服务主体等在乡镇人民政府的指导下，组织、动员农民积极参与乡村振兴，发挥农民的积极性、主动性、创造性。

[第 6 条 · 农民参与的组织职责 · 查看 Lean 形式化](重庆市乡村振兴促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农民参与的组织职责。村委会、集体和各类经营服务主体受乡镇政府指导，组织动员农民并发挥其主体性。 -/
def ruralRevitalizationParticipation (coveredVillageOrEconomicOrganization townshipGuidance organizesFarmers mobilizesActiveParticipation promotesFarmerInitiativeAndCreativity : Bool) : Bool :=
  coveredVillageOrEconomicOrganization && townshipGuidance && organizesFarmers && mobilizesActiveParticipation && promotesFarmerInitiativeAndCreativity

theorem ruralRevitalizationParticipationIff (coveredVillageOrEconomicOrganization townshipGuidance organizesFarmers mobilizesActiveParticipation promotesFarmerInitiativeAndCreativity : Bool) :
    ruralRevitalizationParticipation coveredVillageOrEconomicOrganization townshipGuidance organizesFarmers mobilizesActiveParticipation promotesFarmerInitiativeAndCreativity = true ↔ coveredVillageOrEconomicOrganization = true ∧ townshipGuidance = true ∧ organizesFarmers = true ∧ mobilizesActiveParticipation = true ∧ promotesFarmerInitiativeAndCreativity = true := by
  simp [ruralRevitalizationParticipation, Bool.and_eq_true, and_assoc]

example : ruralRevitalizationParticipation true true true true true = true := by decide
example : ruralRevitalizationParticipation false true true true true = false := by decide
example : ruralRevitalizationParticipation true false true true true = false := by decide
example : ruralRevitalizationParticipation true true false true true = false := by decide
example : ruralRevitalizationParticipation true true true false true = false := by decide
example : ruralRevitalizationParticipation true true true true false = false := by decide
```

</details>

> 第十七条　各级人民政府应当推进农村土地整理和农用地科学安全利用，推进高标准农田建设和农田宜机化改造，优先支持适应丘陵山区的农业机械科研开发、应用推广，推进主要农作物生产机械化，加强农田水利等基础设施建设，提高防汛抗旱能力，改善农业生产条件。
> 在高标准农田建设中新增的耕地作为占补平衡补充耕地指标在市域内调剂，所得收益用于高标准农田建设。

[第 17 条 · 高标准农田新增耕地指标调剂和收益用途 · 查看 Lean 形式化](重庆市乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高标准农田新增耕地指标调剂和收益用途。在高标准农田建设中新增的耕地作为占补平衡补充耕地指标在市域内调剂，所得收益用于高标准农田建设。 -/
def farmlandAdjustment (highStandard newFromProject withinCity proceedsForConstruction : Bool) : Bool :=
  highStandard && newFromProject && withinCity && proceedsForConstruction

theorem farmlandAdjustmentChecks (h n c p : Bool) :
    farmlandAdjustment h n c p = true ↔ h = true ∧ n = true ∧ c = true ∧ p = true := by
  cases h <;> cases n <;> cases c <;> cases p <;> decide

example : farmlandAdjustment true true true true = true := rfl
example : farmlandAdjustment true true false true = false := rfl
example : farmlandAdjustment true true true false = false := rfl
```

</details>

> 第六十二条　市、区县（自治县）人民政府应当优化城乡土地资源配置，保障乡村产业、公共服务设施和农民住宅等方面的合理用地需求，建设用地指标应当向乡村发展倾斜，探索灵活多样的供地新方式，提高土地使用效率。
> 支持集体经济组织及其成员通过自营、出租、入股、合作等方式盘活闲置宅基地和房屋，因地制宜发展乡村产业。

[第 62 条 · 闲置宅基地和房屋盘活支持 · 查看 Lean 形式化](重庆市乡村振兴促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闲置宅基地和房屋盘活支持。支持集体经济组织及其成员通过自营、出租、入股、合作等方式盘活闲置宅基地和房屋。模型覆盖其中明列方式。 -/
inductive ReuseMethod where
  | selfOperate | lease | contributeShares | cooperate | other
  deriving DecidableEq

def listedIdleReuse (collective member idle : Bool) (method : ReuseMethod) : Bool :=
  (collective || member) && idle && decide (method ≠ .other)

theorem memberIdleReuse (method : ReuseMethod) :
    listedIdleReuse false true true method = true ↔ method ≠ .other := by
  cases method <;> decide

example : listedIdleReuse true false true .contributeShares = true := rfl
example : listedIdleReuse false true false .lease = false := rfl
example : listedIdleReuse false false true .cooperate = false := rfl
```

</details>

> 第六十三条　经国土空间规划确定为工业、商业等经营性用途并依法登记的集体经营性建设用地，土地所有权人可以依法通过出让、出租等方式交由单位或者个人使用，优先用于发展集体所有制经济和乡村产业。

[第 63 条 · 集体经营性建设用地交由他人使用 · 查看 Lean 形式化](重庆市乡村振兴促进条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体经营性建设用地交由他人使用。规划确定为经营性用途并依法登记的集体经营性建设用地，可由土地所有权人依法出让或出租等。 -/
def qualifiesForTransfer (collectiveCommercial planned registered owner lawfulMethod : Bool) : Bool :=
  collectiveCommercial && planned && registered && owner && lawfulMethod

theorem registrationRequiredForTransfer (land plan reg owner method : Bool)
    (h : qualifiesForTransfer land plan reg owner method = true) : reg = true := by
  cases land <;> cases plan <;> cases reg <;> cases owner <;> cases method <;> simp_all [qualifiesForTransfer]

example : qualifiesForTransfer true true true true true = true := rfl
example : qualifiesForTransfer true false true true true = false := rfl
example : qualifiesForTransfer true true false true true = false := rfl
```

</details>

### [重庆市乡镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379)

索引公布日 2016-03-31。

> 第八条　乡、民族乡、镇人民代表大会会议一般每年举行两次，其中的一次会议应当安排听取和审议专项工作报告等议题。每次会议不少于一天，有选举事项时，会期适当增加。会议文件应当提前送达与会代表。
> 经过五分之一以上代表提议，可以临时召集乡、民族乡、镇人民代表大会会议。

[第 8 条 · 临时会议代表提议门槛 · 查看 Lean 形式化](重庆市乡镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时会议代表提议门槛。提议代表达到全体代表五分之一即可满足提议门槛。 -/
def temporaryMeetingProposal (total proposers : Nat) : Prop :=
  total ≤ 5 * proposers

theorem temporaryProposalOfFifteen (proposers : Nat) :
    temporaryMeetingProposal 15 proposers ↔ 3 ≤ proposers := by
  unfold temporaryMeetingProposal
  omega

example : temporaryMeetingProposal 15 3 := by
  unfold temporaryMeetingProposal
  decide
example : ¬ temporaryMeetingProposal 15 2 := by
  unfold temporaryMeetingProposal
  decide
```

</details>

> 第二十二条　乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人，由本级人民代表大会主席团或者代表十人以上书面联名提出。
> 主席团提名的候选人人数，每一代表与其他代表联合提名的候选人人数，均不得超过应选名额。
> 提名人应当如实介绍所提名的候选人的情况。

[第 22 条 · 候选人书面联名提名和名额上限 · 查看 Lean 形式化](重庆市乡镇人民代表大会工作条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 候选人书面联名提名和名额上限。主席团可以提名，代表提名须十人以上书面联名，两种方式均受应选名额限制。 -/
def nominationMeetsRequirements (byPresidium writtenJointly : Bool)
    (signers candidates seats : Nat) : Prop :=
  (byPresidium = true ∨ (writtenJointly = true ∧ 10 ≤ signers)) ∧ candidates ≤ seats

theorem jointNominationAtSeatLimit (signers seats : Nat) (enough : 10 ≤ signers) :
    nominationMeetsRequirements false true signers seats seats :=
  ⟨Or.inr ⟨rfl, enough⟩, Nat.le_refl seats⟩

example : nominationMeetsRequirements true false 0 2 2 := by
  unfold nominationMeetsRequirements
  decide
example : ¬ nominationMeetsRequirements false true 9 2 2 := by
  unfold nominationMeetsRequirements
  decide
example : ¬ nominationMeetsRequirements true false 0 3 2 := by
  unfold nominationMeetsRequirements
  decide
```

</details>

> 第二十四条　选举采用无记名投票方式。代表对确定的候选人，可以投赞成票，可以投反对票，可以依照选举办法的规定另选他人，也可以弃权。
> 每次选举所收回的选票数，等于或者少于发出的选票数的选举有效，多于发出的选票数的选举无效。
> 每一选票所选的人数，等于或者少于规定应选名额的有效，多于应选名额的作废。

[第 24 条 · 收回票数与单票选择人数 · 查看 Lean 形式化](重庆市乡镇人民代表大会工作条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收回票数与单票选择人数。分别检查收回票数是否超过发出票数，以及单票所选人数是否超过应选名额。 -/
def electionCountValid (issued returned : Nat) : Prop := returned ≤ issued

def individualBallotValid (seats selected : Nat) : Prop := selected ≤ seats

theorem ballotCountsAtLimits (issued seats : Nat) :
    electionCountValid issued issued ∧ individualBallotValid seats seats :=
  ⟨Nat.le_refl issued, Nat.le_refl seats⟩

example : electionCountValid 20 19 ∧ individualBallotValid 3 2 := by
  unfold electionCountValid individualBallotValid
  decide
example : ¬ electionCountValid 20 21 := by
  unfold electionCountValid
  decide
example : ¬ individualBallotValid 3 4 := by
  unfold individualBallotValid
  decide
```

</details>

> 第三十四条　乡、民族乡、镇人民代表大会主席团每个季度至少召开一次会议。主席团会议必须有全体成员的过半数出席，始得举行。主席团的决议和决定，以全体成员的过半数通过。
> 主席团召开会议时，根据需要，可以邀请本行政区域内的各级人民代表大会部分代表和有关单位负责人列席。

[第 34 条 · 主席团会议和决议决定的票数 · 查看 Lean 形式化](重庆市乡镇人民代表大会工作条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团会议和决议决定的票数。出席人数和赞成人数均须分别超过全体成员半数。 -/
def presidiumDecisionThresholds (members present affirmative : Nat) : Prop :=
  members < 2 * present ∧ members < 2 * affirmative

theorem halfAttendanceInsufficient (half : Nat) :
    ¬ presidiumDecisionThresholds (2 * half) half half := by
  unfold presidiumDecisionThresholds
  omega

example : presidiumDecisionThresholds 8 6 5 := by
  unfold presidiumDecisionThresholds
  decide
example : ¬ presidiumDecisionThresholds 8 6 4 := by
  unfold presidiumDecisionThresholds
  decide
```

</details>

> 第四十四条　乡、民族乡、镇人民代表大会代表根据主席团的安排，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，听取本级人民政府情况通报，对本级人民政府和有关单位的工作开展视察、执法检查、专题调研和评议等活动。
> 代表在前款各项活动中不直接处理问题。

[第 44 条 · 代表活动范围 · 查看 Lean 形式化](重庆市乡镇人民代表大会工作条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表活动范围。主席团安排乡镇人大代表听取汇报、监督调研、评议等；不得在活动中直接处理问题。 -/
def townshipConstituencyActivities (underPresidiumArrangement representativeCoveredActivity focusesOnPublicIssues doesNotHandleIssuesDirectly : Bool) : Bool :=
  !(underPresidiumArrangement && representativeCoveredActivity) || (focusesOnPublicIssues && doesNotHandleIssuesDirectly)
theorem townshipConstituencyActivitiesRequired (focusesOnPublicIssues doesNotHandleIssuesDirectly : Bool) :
    townshipConstituencyActivities true true focusesOnPublicIssues doesNotHandleIssuesDirectly = true ↔ focusesOnPublicIssues = true ∧ doesNotHandleIssuesDirectly = true := by
  simp [townshipConstituencyActivities, Bool.and_eq_true]
example : townshipConstituencyActivities true true true true = true := by decide
example : townshipConstituencyActivities true true false true = false := by decide
```

</details>

### [重庆市人口与计划生育条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a)

索引公布日 2021-11-25，施行日 2021-11-25。

> 第十七条　计划生育科学研究、宣传教育、药具管理和技术服务等机构负责人口与计划生育科学技术研究、宣传教育、免费避孕药具供应、技术服务和生殖保健工作。

[第 17 条 · 计划生育机构职责 · 查看 Lean 形式化](重庆市人口与计划生育条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划生育机构职责。所列机构承担科研宣传、免费药具供应、技术服务及保健工作的组织管理。 -/
def familyPlanningInstitutionMandate (research publicEducation freeSupplyAdministration technicalServiceAdministration reproductiveHealthAdministration : Bool) : Bool :=
  research && publicEducation && freeSupplyAdministration && technicalServiceAdministration && reproductiveHealthAdministration

theorem familyPlanningInstitutionMandateIff (research publicEducation freeSupplyAdministration technicalServiceAdministration reproductiveHealthAdministration : Bool) :
    familyPlanningInstitutionMandate research publicEducation freeSupplyAdministration technicalServiceAdministration reproductiveHealthAdministration = true ↔ research = true ∧ publicEducation = true ∧ freeSupplyAdministration = true ∧ technicalServiceAdministration = true ∧ reproductiveHealthAdministration = true := by
  simp [familyPlanningInstitutionMandate, Bool.and_eq_true, and_assoc]

example : familyPlanningInstitutionMandate true true true true true = true := by decide
example : familyPlanningInstitutionMandate false true true true true = false := by decide
example : familyPlanningInstitutionMandate true false true true true = false := by decide
example : familyPlanningInstitutionMandate true true false true true = false := by decide
example : familyPlanningInstitutionMandate true true true false true = false := by decide
example : familyPlanningInstitutionMandate true true true true false = false := by decide
```

</details>

> 第二十七条　职工接受计划生育手术的，享受国家规定的假期，计划生育手术假期视为工作时间。计划生育手术住院期间确需护理的，根据手术单位建议，给予其配偶护理假，护理假视为工作时间。

[第 27 条 · 职工假期与配偶护理假 · 查看 Lean 形式化](重庆市人口与计划生育条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工假期与配偶护理假。职工接受条文所指手术，享受国家规定的假期并视为工作时间。住院期间确需护理且手术单位提出建议时，配偶享受计入工作时间的护理假。 -/
def familyPlanningLeaveAsWork (employee coveredProcedure nationalLeaveDay : Bool) : Bool :=
  employee && coveredProcedure && nationalLeaveDay
example : familyPlanningLeaveAsWork true true true = true := by decide
example : familyPlanningLeaveAsWork true true false = false := by decide
def spouseCareLeaveAsWork (inpatient necessaryCare recommendedByProvider : Bool) : Bool :=
  inpatient && necessaryCare && recommendedByProvider
theorem spouseCareLeaveRequirements (inpatient necessaryCare recommendedByProvider : Bool) :
    spouseCareLeaveAsWork inpatient necessaryCare recommendedByProvider = true ↔
    inpatient = true ∧ necessaryCare = true ∧ recommendedByProvider = true := by
  simp [spouseCareLeaveAsWork, Bool.and_eq_true, and_assoc]
example : spouseCareLeaveAsWork true true true = true := by decide
example : spouseCareLeaveAsWork true true false = false := by decide
```

</details>

> 第二十八条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育一个子女的夫妻，由当地乡镇人民政府或者街道办事处分别发给《独生子女父母光荣证》。
> 获得《独生子女父母光荣证》的夫妻，享受以下独生子女父母奖励：
> （一）独生子女父母从取得《独生子女父母光荣证》之月起至子女十四周岁止，每月分别发给二点五元至五元的奖励金，或者给予总额不低于三百元的一次性奖励；
> （二）在招工、录（聘）用、解决住房、扶贫、救济以及子女入托、入学、养老、医疗等方面，在同等条件下优先照顾;
> （三）居民年老后，所在区县（自治县）人民政府或者集体经济组织通过提供必需的生产生活资料、办理养老保险、发给奖励扶助金等方式，对其生产、生活、就医等给予照顾；
> （四）职工未参加城镇职工基本养老保险的，退休后增发百分之五的退休金；职工参加城镇职工基本养老保险的，退休后按照基本养老保险有关规定增发基本养老金；
> 获得《独生子女父母光荣证》的夫妻，独生子女发生意外伤残、死亡的，按照规定获得扶助。市、区县（自治县）人民政府建立、健全对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度。
> 独生子女父母奖励金，财政拨款的国家机关、事业单位由财政开支，企业单位列入成本税前开支。职工以外的其他人员由当地人民政府统筹解决。

[第 28 条 · 第二款第一项的金额标准 · 查看 Lean 形式化](重庆市人口与计划生育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第一项的金额标准。适用奖励的持证夫妻，每位父母的月奖励金在二点五元至五元之间，或者适用总额不低于三百元的一次性奖励。金额以分计。 -/
inductive RewardPayment where
  | monthly (firstParentFen secondParentFen : Nat)
  | lumpSum (totalFen : Nat)

def rewardAmountValid : RewardPayment → Prop
  | .monthly first second => (250 ≤ first ∧ first ≤ 500) ∧ (250 ≤ second ∧ second ≤ 500)
  | .lumpSum total => 30000 ≤ total

instance (payment : RewardPayment) : Decidable (rewardAmountValid payment) := by
  cases payment <;> unfold rewardAmountValid <;> infer_instance

theorem monthlyRewardWithinBounds (first second : Nat)
    (h : rewardAmountValid (.monthly first second)) :
    250 ≤ first ∧ first ≤ 500 ∧ 250 ≤ second ∧ second ≤ 500 :=
  ⟨h.1.1, h.1.2, h.2.1, h.2.2⟩

example : rewardAmountValid (.monthly 250 500) := by decide
example : ¬ rewardAmountValid (.monthly 500 501) := by decide
example : rewardAmountValid (.lumpSum 30000) := by decide
example : ¬ rewardAmountValid (.lumpSum 29999) := by decide
```

</details>

> 第二十九条　各级人民政府对农村实行计划生育的家庭发展经济，给予资金、技术、培训等方面的支持、优惠；对实行计划生育的贫困家庭，在扶贫贷款、以工代赈、扶贫项目和社会救济等方面给予优先照顾。

[第 29 条 · 农村家庭发展经济支持与贫困家庭优先照顾 · 查看 Lean 形式化](重庆市人口与计划生育条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村家庭发展经济支持与贫困家庭优先照顾。农村实行计划生育的家庭发展经济适用支持、优惠。实行计划生育的贫困家庭适用扶贫等方面的优先照顾。 -/
def economicSupportApplies (practicesFamilyPlanning rural developingEconomy : Bool) : Bool :=
  practicesFamilyPlanning && rural && developingEconomy

def assistancePriorityApplies (practicesFamilyPlanning poor : Bool) : Bool :=
  practicesFamilyPlanning && poor

theorem ruralPoorFamilyTriggersBoth (planning rural developing poor : Bool)
    (hSupport : economicSupportApplies planning rural developing = true) (hPoor : poor = true) :
    assistancePriorityApplies planning poor = true := by
  cases planning <;> simp_all [economicSupportApplies, assistancePriorityApplies]

example : economicSupportApplies true true true = true := by decide
example : economicSupportApplies true false true = false := by decide
example : assistancePriorityApplies true true = true := by decide
example : assistancePriorityApplies false true = false := by decide
```

</details>

### [重庆市人民代表大会代表议案工作条例](https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720)

索引公布日 2022-06-10，施行日 2022-08-01。

> 第三条　代表提出议案是执行代表职务，参加行使国家权力的重要工作。
> 处理代表议案是本市有关机关、组织的法定职责。

[第 3 条 · 代表议案职责 · 查看 Lean 形式化](重庆市人民代表大会代表议案工作条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案职责。代表提出议案属执行代表职务、参加行使国家权力，有关机关组织依法办理。 -/
def congressMotionProcessing (representativeMotionInOfficialCapacity concernedAgencyOrOrganization processedAsStatutoryDuty : Bool) : Bool :=
  representativeMotionInOfficialCapacity && concernedAgencyOrOrganization && processedAsStatutoryDuty

theorem congressMotionProcessingIff (representativeMotionInOfficialCapacity concernedAgencyOrOrganization processedAsStatutoryDuty : Bool) :
    congressMotionProcessing representativeMotionInOfficialCapacity concernedAgencyOrOrganization processedAsStatutoryDuty = true ↔ representativeMotionInOfficialCapacity = true ∧ concernedAgencyOrOrganization = true ∧ processedAsStatutoryDuty = true := by
  simp [congressMotionProcessing, Bool.and_eq_true, and_assoc]

example : congressMotionProcessing true true true = true := by decide
example : congressMotionProcessing false true true = false := by decide
example : congressMotionProcessing true false true = false := by decide
example : congressMotionProcessing true true false = false := by decide
```

</details>

> 第十二条　在会议期间提出的代表议案，由代表团记录、核对后，在市人民代表大会主席团（以下简称大会主席团）决定的代表议案截止时间前提交；在闭会期间提出的代表议案，经代表联系组记录、核对后提交。

[第 12 条 · 会议期间与闭会期间的提交程序 · 查看 Lean 形式化](重庆市人民代表大会代表议案工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议期间与闭会期间的提交程序。会议期间由代表团记录、核对并在截止时间前提交，闭会期间由代表联系组记录、核对后提交。 -/
inductive SubmissionPeriod where
  | inSession | betweenSessions

inductive CheckingBody where
  | delegation | liaisonGroup
  deriving DecidableEq

def submissionProcedureSatisfied (period : SubmissionPeriod) (body : CheckingBody)
    (recorded verified beforeDeadline : Bool) : Bool :=
  recorded && verified &&
    match period with
    | .inSession => decide (body = .delegation) && beforeDeadline
    | .betweenSessions => decide (body = .liaisonGroup)

theorem meetingSubmissionRequiresTimeliness (body : CheckingBody) (recorded verified : Bool) :
    submissionProcedureSatisfied .inSession body recorded verified false = false := by
  simp [submissionProcedureSatisfied]

example : submissionProcedureSatisfied .inSession .delegation true true true = true := by decide
example : submissionProcedureSatisfied .inSession .liaisonGroup true true true = false := by decide
example : submissionProcedureSatisfied .betweenSessions .liaisonGroup true true false = true := by decide
example : submissionProcedureSatisfied .betweenSessions .liaisonGroup true false false = false := by decide
```

</details>

> 第十九条　列入本次会议议程的代表议案在交付大会全体会议表决前，提出议案的代表团要求撤回，或者部分联名代表要求撤回，坚持提出该议案的代表不足十人的，经大会主席团同意，该议案的审议即行终止。
> 没有列入本次会议议程的代表议案，提出议案的代表团要求撤回，或者部分联名代表要求撤回，坚持提出该议案的代表不足十人的，该议案的处理即行终止。

[第 19 条 · 议案撤回后的终止条件 · 查看 Lean 形式化](重庆市人民代表大会代表议案工作条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案撤回后的终止条件。原提案代表团要求撤回，或部分联名代表要求撤回且坚持提出者不足十人，构成撤回依据。列入议程的还须在交付全体会议表决前提出并经主席团同意。 -/
def withdrawalGround (proposingDelegationRequests someJointSponsorsRequest : Bool)
    (remainingSponsors : Nat) : Bool :=
  proposingDelegationRequests || (someJointSponsorsRequest && decide (remainingSponsors < 10))

def motionEnds (onAgenda beforeReferralForVote presidiumAgrees proposingDelegationRequests
    someJointSponsorsRequest : Bool) (remainingSponsors : Nat) : Bool :=
  withdrawalGround proposingDelegationRequests someJointSponsorsRequest remainingSponsors &&
    (!onAgenda || (beforeReferralForVote && presidiumAgrees))

theorem agendaWithdrawalRequiresApproval (delegationRequest jointRequest : Bool)
    (remainingSponsors : Nat) :
    motionEnds true true false delegationRequest jointRequest remainingSponsors = false := by
  simp [motionEnds]

example : motionEnds true true true false true 9 = true := by decide
example : motionEnds true true true false true 10 = false := by decide
example : motionEnds false false false true false 20 = true := by decide
example : motionEnds true false true true false 20 = false := by decide
```

</details>

### [重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb4fd3ec0)

索引公布日 1997-07-17，施行日 1997-08-01。

> 第一条　根据《中华人民共和国行政处罚法》第十三条规定，结合本市实际，制定本规定。

[第 1 条 · 制定依据 · 查看 Lean 形式化](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。依据行政处罚法第十三条并结合本市实际。 -/
def prescribedBasis (statutoryBasis localCircumstances : Bool) : Bool :=
  statutoryBasis && localCircumstances

theorem prescribedBasisRequiresBoth (statutoryBasis localCircumstances : Bool)
    (h : prescribedBasis statutoryBasis localCircumstances = true) : statutoryBasis = true ∧ localCircumstances = true := by
  simpa [prescribedBasis, Bool.and_eq_true] using h

example : prescribedBasis true true = true := by decide
example : prescribedBasis true false = false := by decide
```

</details>

> 第二条　重庆市人民政府制定的规章（以下简称规章），对违反行政管理秩序的行为设定罚款的限额，适用本规定。

[第 2 条 · 适用范围 · 查看 Lean 形式化](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。适用于市政府规章就违反行政管理秩序行为设定罚款限额。 -/
def limitApplies (cityGovernmentRule administrativeOrderFine : Bool) : Bool :=
  cityGovernmentRule && administrativeOrderFine

theorem limitAppliesRequiresBoth (cityGovernmentRule administrativeOrderFine : Bool)
    (h : limitApplies cityGovernmentRule administrativeOrderFine = true) : cityGovernmentRule = true ∧ administrativeOrderFine = true := by
  simpa [limitApplies, Bool.and_eq_true] using h

example : limitApplies true true = true := by decide
example : limitApplies true false = false := by decide
```

</details>

> 第三条　规章可以在法律、行政法规或本市地方性法规规定的给予罚款处罚的行为及其幅度范围内作出具体规定。

[第 3 条 · 已有上位规定的具体化 · 查看 Lean 形式化](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有上位规定的具体化。罚款行为和幅度均不得超出已有规定。 -/
def specificationInBounds (conductCovered amountInRange : Bool) : Bool :=
  conductCovered && amountInRange

theorem specificationInBoundsRequiresBoth (conductCovered amountInRange : Bool)
    (h : specificationInBounds conductCovered amountInRange = true) : conductCovered = true ∧ amountInRange = true := by
  simpa [specificationInBounds, Bool.and_eq_true] using h

example : specificationInBounds true true = true := by decide
example : specificationInBounds true false = false := by decide
```

</details>

> 第四条　在某些领域尚未制定法律、行政法规或地方性法规的，对违反行政秩序的行为设定罚款的幅度，按下列规定执行：
> （一）对非经营活动中的违反行政管理秩序的行为设定行政罚款最高金额不得超过一千元；
> （二）对经营活动中违反行政管理秩序的行为设定行政罚款最高金额不得超过三万元；
> （三）市人民政府制定规章时，可以在规定的罚款限额范围内，根据过罚相当的原则，对公民、法人或者其他组织设定不同幅度的处罚。

[第 4 条 · 尚无所列法律规范时的罚款上限 · 查看 Lean 形式化](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 尚无所列法律规范时的罚款上限。非经营活动上限一千元，经营活动上限三万元。 -/
def fineWithinCap (business : Bool) (amount : Nat) : Bool :=
  amount ≤ (if business then 30000 else 1000)

theorem businessFineBound (amount : Nat)
    (h : fineWithinCap true amount = true) : amount ≤ 30000 := by
  simpa [fineWithinCap] using h

example : fineWithinCap false 1000 = true := by decide
example : fineWithinCap false 1001 = false := by decide
example : fineWithinCap true 30000 = true := by decide
example : fineWithinCap true 30001 = false := by decide
```

</details>

> 第五条　确因行政管理需要，个别规章设定的罚款数额需突破第四条第一项、第二项规定的，必须报市人民代表大会常务委员会批准。

[第 5 条 · 突破第四条上限的审批 · 查看 Lean 形式化](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突破第四条上限的审批。因行政管理需要突破限额须报市人大常委会批准。 -/
def exceptionCompliance (necessaryOverCap committeeApproval : Bool) : Bool :=
  !necessaryOverCap || committeeApproval

theorem exceptionComplianceRequiresCommitteeApproval (committeeApproval : Bool)
    (h : exceptionCompliance true committeeApproval = true) : committeeApproval = true := by
  simpa [exceptionCompliance] using h

example : exceptionCompliance true true = true := by decide
example : exceptionCompliance true false = false := by decide
```

</details>

### [重庆市人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670)

索引公布日 2018-09-29，施行日 2018-10-01。

> 第八条　提请市人大常委会讨论决定的重大事项的议案、报告，应当包括以下内容：
> （一）重大事项的基本情况；
> （二）讨论决定重大事项的必要性、可行性的说明；
> （三）与重大事项有关的法律、法规、政策依据及决策参考资料；
> （四）需要解决的主要问题；
> （五）解决方案及社会稳定风险评估报告。
> 法律、法规对议案、报告的内容有规定的，适用其规定。

[第 8 条 · 议案和报告内容 · 查看 Lean 形式化](重庆市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案和报告内容。法律、法规另有内容规定时适用其规定，否则适用本条列举的内容要求。 -/
def majorMatterContentOk (special specialOk basic necessityFeasibility basis problems solution risk : Bool) : Bool :=
  if special then specialOk else basic && necessityFeasibility && basis && problems && solution && risk

theorem specialContentRuleControls (specialOk basic necessityFeasibility basis problems solution risk : Bool) :
    majorMatterContentOk true specialOk basic necessityFeasibility basis problems solution risk = specialOk := rfl

example : majorMatterContentOk true true false false false false false false = true := by decide
example : majorMatterContentOk false true true true true true true false = false := by decide
```

</details>

> 第九条　市人大常委会讨论决定重大事项前，主任会议可以组织市人大常委会组成人员、人大代表视察或者调查研究，也可以要求市人民代表大会有关专门委员会或者市人大常委会工作机构开展调查研究。
> 调查研究结束后应当提出报告，印发市人大常委会组成人员和提议案人。
> 对专业性、技术性较强的重大事项，应当组织专家、智库、专业机构进行深入论证和评估，或者要求有关国家机关进行补充论证。

[第 9 条 · 专业技术论证 · 查看 Lean 形式化](重庆市人民代表大会常务委员会讨论决定重大事项的规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业技术论证。对专业性或技术性较强的事项，组织专业力量深入论证和评估，或者要求有关国家机关补充论证。 -/
def specialistReviewOk (strongSpecialization strongTechnicality expertReviewAndAssessment supplementaryRequest : Bool) : Bool :=
  !(strongSpecialization || strongTechnicality) || expertReviewAndAssessment || supplementaryRequest

theorem supplementaryReviewSuffices (strongSpecialization strongTechnicality expertReviewAndAssessment : Bool) :
    specialistReviewOk strongSpecialization strongTechnicality expertReviewAndAssessment true = true := by
  simp [specialistReviewOk]

example : specialistReviewOk true false true false = true := by decide
example : specialistReviewOk false true false false = false := by decide
```

</details>

> 第十一条　市人大常委会讨论决定重大事项，应当广泛听取社会公众意见。
> 对存在重大意见分歧或者涉及利益关系重大调整的重大事项，应当召开听证会听取各方面意见。
> 对社会关注度高的重大事项、重大决策，应当公开相关信息、进行解释说明，根据需要可以通过网络、报刊等媒体向社会公开征求意见。

[第 11 条 · 公众听证与信息公开 · 查看 Lean 形式化](重庆市人民代表大会常务委员会讨论决定重大事项的规定.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众听证与信息公开。重大意见分歧或重大利益关系调整均触发听证，社会关注度高则另须公开信息并解释说明。 -/
def publicParticipationOk (majorDisagreement majorInterestChange highPublicInterest hearing disclosure explanation : Bool) : Bool :=
  (!(majorDisagreement || majorInterestChange) || hearing) &&
  (!highPublicInterest || (disclosure && explanation))

theorem controversialHighInterestRequiresBoth (change hearing disclosure explanation : Bool) :
    publicParticipationOk true change true hearing disclosure explanation =
      (hearing && (disclosure && explanation)) := by
  simp [publicParticipationOk]

example : publicParticipationOk false true false true false false = true := by decide
example : publicParticipationOk true false true true true false = false := by decide
```

</details>

### [重庆市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f)

索引公布日 2023-03-30，施行日 2023-03-30。

> 第四条　常委会主任、副主任、秘书长和委员为常委会组成人员。

[第 4 条 · 常委会组成 · 查看 Lean 形式化](重庆市人民代表大会常务委员会议事规则.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会组成。主任、副主任、秘书长和委员为组成人员。 -/
inductive StandingCommitteeRole where
  | chair | deputyChair | secretaryGeneral | member | other
  deriving DecidableEq
def standingCommitteeMember (role : StandingCommitteeRole) : Bool := role != .other
theorem standingCommitteeCompositionIff (role : StandingCommitteeRole) :
    standingCommitteeMember role = true ↔ role = .chair ∨ role = .deputyChair ∨
      role = .secretaryGeneral ∨ role = .member := by
  cases role <;> decide
example : standingCommitteeMember .secretaryGeneral = true := by decide
example : standingCommitteeMember .other = false := by decide
```

</details>

> 第十二条　常委会会议须有常委会全体组成人员的过半数出席，始得举行。
> 遇有特殊情况，经主任会议决定，常委会组成人员可以通过网络视频等方式出席会议。

[第 12 条 · 会议出席 · 查看 Lean 形式化](重庆市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议出席。举行会议要求出席人数超过全体成员半数。特殊情况下，主任会议决定后可通过视频等方式出席。 -/
def hasMeetingQuorum (total present : Nat) : Bool :=
  decide (total < 2 * present)

def remoteAttendanceAllowed (specialCase chairDecision : Bool) : Bool :=
  specialCase && chairDecision

theorem halfInsufficientDespiteRemotePermission (n : Nat) :
    remoteAttendanceAllowed true true = true ∧ hasMeetingQuorum (2 * n) n = false := by
  simp [remoteAttendanceAllowed, hasMeetingQuorum]

example : hasMeetingQuorum 10 6 = true := by decide
example : hasMeetingQuorum 10 5 = false := by decide
example : remoteAttendanceAllowed true false = false := by decide
```

</details>

> 第十五条　常委会举行会议的时候，先通过会议议程，然后按议程逐项进行。

[第 15 条 · 会议议程顺序 · 查看 Lean 形式化](重庆市人民代表大会常务委员会议事规则.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议议程顺序。会议议程须先通过，再按议程逐项进行。 -/
def mayProceedWithAgendaItem (approvedAgenda pendingItems : List Nat) (agendaAlreadyApproved : Bool) (item : Nat) : Bool :=
  agendaAlreadyApproved && (pendingItems.head? == some item) && approvedAgenda.contains item
theorem agendaSequenceBeforeAnyItem (agenda pendingItems : List Nat) (item : Nat) :
    mayProceedWithAgendaItem agenda pendingItems false item = false := by rfl
example : mayProceedWithAgendaItem [1, 2] [2] true 2 = true := by decide
example : mayProceedWithAgendaItem [1, 2] [1, 2] true 2 = false := by decide
```

</details>

> 第二十二条　常委会组成人员五人以上联名，可以向常委会提出属于常委会职权范围内的议案，由主任会议决定是否提请常委会会议审议，或者先交市人大有关专门委员会审议，提出报告，再决定是否提请常委会会议审议。
> 不提请常委会会议审议的议案，主任会议应当向常委会会议报告，或者向提议案人说明。

[第 22 条 · 联名提案与未提请时的处理 · 查看 Lean 形式化](重庆市人民代表大会常务委员会议事规则.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联名提案与未提请时的处理。五名以上组成人员可联名提出职权范围内的议案。未提请审议的，主任会议应报告常委会会议或向提案人说明。 -/
def jointMotionAllowed (members : Nat) (withinPowers : Bool) : Bool :=
  decide (5 ≤ members) && withinPowers

def motionDispositionCompliant (referred reported explained : Bool) : Bool :=
  referred || reported || explained

theorem unreferredMotionRequiresExplanationWithoutReport (explained : Bool)
    (h : motionDispositionCompliant false false explained = true) : explained = true := by
  simpa [motionDispositionCompliant] using h

example : jointMotionAllowed 5 true = true := by decide
example : jointMotionAllowed 4 true = false := by decide
example : jointMotionAllowed 5 false = false := by decide
example : motionDispositionCompliant false true false = true := by decide
example : motionDispositionCompliant false false false = false := by decide
```

</details>

> 第三十一条　常委会根据年度工作计划和需要听取专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告、备案审查工作情况报告等各类报告。
> 市人民政府、市监察委员会、市高级人民法院、市人民检察院应当在常委会举行会议二十日前，由其办事机构将报告先送交有关专门委员会或者常委会有关工作机构征求意见，有关专门委员会或者常委会有关工作机构可以提出意见；修改后的报告，在常委会举行会议十日前送交常委会。

[第 31 条 · 指定机关工作报告的两阶段提交 · 查看 Lean 形式化](重庆市人民代表大会常务委员会议事规则.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定机关工作报告的两阶段提交。有关办事机构至少提前二十日向相应机构送征求意见稿，修改稿至少提前十日送常委会。 -/
def reportDeadlinesMet (consultationLead finalLead : Nat) : Bool :=
  decide (20 ≤ consultationLead) && decide (10 ≤ finalLead)

theorem finalDeadlineDoesNotCureLateConsultation (days : Nat) (h : days < 20) :
    reportDeadlinesMet days 10 = false := by
  simp [reportDeadlinesMet, Nat.not_le_of_lt h]

example : reportDeadlinesMet 20 10 = true := by decide
example : reportDeadlinesMet 19 10 = false := by decide
example : reportDeadlinesMet 20 9 = false := by decide
```

</details>

> 第三十九条　质询案经主任会议决定交受质询机关答复，或者先交市人大有关专门委员会审议，提出意见，再决定交受质询机关答复。

[第 39 条 · 质询答复程序 · 查看 Lean 形式化](重庆市人民代表大会常务委员会议事规则.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询答复程序。主任会议直接交答复，或者先交专委会审议提意见再交答复。 -/
def questionReferralComplies (usesPriorCommitteeReview reviewCompleted opinionGiven chairsDecided referredForReply : Bool) : Bool :=
  (!usesPriorCommitteeReview || (reviewCompleted && opinionGiven)) && chairsDecided && referredForReply
theorem questionCommitteeReviewIff (reviewCompleted opinionGiven : Bool) :
    questionReferralComplies true reviewCompleted opinionGiven true true = true ↔
    reviewCompleted = true ∧ opinionGiven = true := by
  simp [questionReferralComplies, Bool.and_eq_true]
example : questionReferralComplies false false false true true = true := by decide
example : questionReferralComplies true false true true true = false := by decide
```

</details>

> 第四十三条　常委会组成人员和列席会议人员，在常委会全体会议、分组会议和联组会议上的发言应当围绕议题进行。
> 在全体会议和联组会议上的发言，不超过十分钟；在分组会议上，第一次发言不超过十五分钟，第二次对同一问题的发言不超过十分钟。经会议主持人同意的，可以延长发言时间。
> 在常委会会议上的发言，由工作人员记录，经发言人核对签字后，编印会议简报并存档。会议简报可以为纸质版，也可以为电子版。

[第 43 条 · 发言议题及明定的发言时长 · 查看 Lean 形式化](重庆市人民代表大会常务委员会议事规则.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发言议题及明定的发言时长。全体会议和联组会议发言至多十分钟，分组会议首次发言至多十五分钟、第二次对同一问题发言至多十分钟。主持人同意可延长适用的时限，发言仍应围绕议题。 -/
inductive TimedSpeechKind where
  | plenary | jointGroup | firstInGroup | secondOnSameIssueInGroup

def speechLimit : TimedSpeechKind → Nat
  | .firstInGroup => 15
  | .plenary | .jointGroup | .secondOnSameIssueInGroup => 10

def timedSpeechCompliant (kind : TimedSpeechKind) (minutes : Nat)
    (onTopic chairApprovedExtension : Bool) : Bool :=
  onTopic && (decide (minutes ≤ speechLimit kind) || chairApprovedExtension)

theorem extensionDoesNotWaiveRelevance (kind : TimedSpeechKind) (minutes : Nat) :
    timedSpeechCompliant kind minutes false true = false := by
  simp [timedSpeechCompliant]

example : timedSpeechCompliant .firstInGroup 15 true false = true := by decide
example : timedSpeechCompliant .secondOnSameIssueInGroup 11 true false = false := by decide
example : timedSpeechCompliant .jointGroup 11 true true = true := by decide
```

</details>

### [重庆市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5)

索引公布日 2022-01-21，施行日 2022-03-01。

> 第二十八条　市人民代表大会会议期间提出的议案，应当在主席团规定的议案截止时间之前提出，由各代表团送交大会秘书处，议案内容不属于市人民代表大会职权范围的，经主席团决定不作为议案处理，符合建议、批评和意见要求的，可以转为建议、批评和意见处理。

[第 28 条 · 会议期间提出的议案 · 查看 Lean 形式化](重庆市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议期间提出的议案。提出时间应早于主席团规定的截止时间，并由各代表团送交大会秘书处。 -/
def motionSubmission (submitted deadline : Nat) (sentByDelegation : Bool) : Prop :=
  submitted < deadline ∧ sentByDelegation = true

theorem timelyMotionFiledBeforeDeadline (submitted deadline : Nat) (sentByDelegation : Bool)
    (h : motionSubmission submitted deadline sentByDelegation) : submitted < deadline :=
  h.1

example : motionSubmission 4 5 true := by unfold motionSubmission; decide
example : ¬ motionSubmission 5 5 true := by unfold motionSubmission; decide
```

</details>

> 第四十五条　国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人大常委会审查和批准。

[第 45 条 · 已获批准的计划或预算在执行中部分调整 · 查看 Lean 形式化](重庆市人民代表大会议事规则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已获批准的计划或预算在执行中部分调整。市人大已经批准且执行过程中必须部分调整时，由市政府将方案提请市人大常委会审查和批准。 -/
def adjustmentSubmissionRequired (approved needsPartialAdjustmentDuringExecution : Bool) : Bool :=
  approved && needsPartialAdjustmentDuringExecution

theorem approvedPlanAdjustmentRequiresSubmission (approved needsPartialAdjustmentDuringExecution : Bool)
    (ha : approved = true) (hn : needsPartialAdjustmentDuringExecution = true) :
    adjustmentSubmissionRequired approved needsPartialAdjustmentDuringExecution = true := by
  simp [adjustmentSubmissionRequired, ha, hn]

example : adjustmentSubmissionRequired true true = true := by decide
example : adjustmentSubmissionRequired true false = false := by decide
```

</details>

> 第六十一条　质询案以书面形式答复的，应当由受质询机关的负责人签署，由主席团决定印发提质询案的代表和有关部门。

[第 61 条 · 质询案书面答复 · 查看 Lean 形式化](重庆市人民代表大会议事规则.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案书面答复。书面答复由受质询机关负责人签署，并由主席团决定向提案代表和有关部门印发。 -/
def writtenReplyProcedure (signedByHead distributionDecidedByPresidium : Bool) : Bool :=
  signedByHead && distributionDecidedByPresidium

theorem writtenReplyNeedsDistributionDecision (signedByHead distributionDecidedByPresidium : Bool)
    (h : distributionDecidedByPresidium = false) :
    writtenReplyProcedure signedByHead distributionDecidedByPresidium = false := by
  simp [writtenReplyProcedure, h]

example : writtenReplyProcedure true true = true := by decide
example : writtenReplyProcedure true false = false := by decide
```

</details>

### [重庆市人民调解条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284)

索引公布日 2007-11-23，施行日 2008-01-01。

> 第五条　人民调解委员会调解民间纠纷不收费。

[第 5 条 · 免费调解 · 查看 Lean 形式化](重庆市人民调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费调解。人民调解委员会调解民间纠纷不得收费。 -/
def mediationFeeCompliance (peoplesCommittee privateDispute : Bool) (fee : Nat) : Bool :=
  !(peoplesCommittee && privateDispute) || (fee == 0)
theorem mediationFeeMustBeZero (fee : Nat) :
    mediationFeeCompliance true true fee = true ↔ fee = 0 := by simp [mediationFeeCompliance]
example : mediationFeeCompliance true true 0 = true := by decide
example : mediationFeeCompliance true true 1 = false := by decide
```

</details>

> 第十八条　人民调解委员会调解公民之间、公民与法人和其他社会组织之间涉及民事权利义务关系的各种纠纷。

[第 18 条 · 调解范围 · 查看 Lean 形式化](重庆市人民调解条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调解范围。涉及民事权利义务的公民间纠纷，以及公民和法人或其他社会组织间纠纷，属于调解事项。 -/
inductive MediationParties where
  | citizens | citizenAndLegalPerson | citizenAndOtherSocialOrganization | other
  deriving DecidableEq
def coveredMediation (parties : MediationParties) (civilRightsAndDuties : Bool) : Bool :=
  (parties != .other) && civilRightsAndDuties
theorem citizenLegalPersonMediationIff (civilRightsAndDuties : Bool) :
    coveredMediation .citizenAndLegalPerson civilRightsAndDuties = true ↔ civilRightsAndDuties = true := by
  cases civilRightsAndDuties <;> decide
example : coveredMediation .citizens true = true := by decide
example : coveredMediation .citizenAndOtherSocialOrganization false = false := by decide
```

</details>

### [重庆市人民防空条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800)

索引公布日 2010-07-30。

> 第一条　为加强人民防空建设，保护人民的生命和财产安全，根据《中华人民共和国人民防空法》，结合本市实际，制定本条例。

[第 1 条 · 制定依据 · 查看 Lean 形式化](重庆市人民防空条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。依据人民防空法并结合本市实际。 -/
def ordinanceBasis (statutoryBasis localCircumstances : Bool) : Bool :=
  statutoryBasis && localCircumstances

theorem ordinanceBasisRequiresBoth (statutoryBasis localCircumstances : Bool)
    (h : ordinanceBasis statutoryBasis localCircumstances = true) : statutoryBasis = true ∧ localCircumstances = true := by
  simpa [ordinanceBasis, Bool.and_eq_true] using h

example : ordinanceBasis true true = true := by decide
example : ordinanceBasis true false = false := by decide
```

</details>

> 第二条　人民防空是国家根据国防需要，动员、组织群众防范和减轻空袭危害采取的防护措施。主要包括修建人民防空工程和通信、警报设施，对重要经济目标的防护，组建群众防空组织，开展群众防空教育，做好疏散准备等。

[第 2 条 · 公共防护措施定义 · 查看 Lean 形式化](重庆市人民防空条例.lean#L342)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共防护措施定义。国家按国防需要动员组织群众开展减轻空袭危害的公共防护。模型只核对目的及行政组织。 -/
def civilAirDefenseAdministrativeScope (nationallyOrganized publicParticipation preventsOrReducesHarmToCivilians : Bool) : Bool :=
  nationallyOrganized && publicParticipation && preventsOrReducesHarmToCivilians

theorem civilAirDefenseAdministrativeScopeIff (nationallyOrganized publicParticipation preventsOrReducesHarmToCivilians : Bool) :
    civilAirDefenseAdministrativeScope nationallyOrganized publicParticipation preventsOrReducesHarmToCivilians = true ↔ nationallyOrganized = true ∧ publicParticipation = true ∧ preventsOrReducesHarmToCivilians = true := by
  simp [civilAirDefenseAdministrativeScope, Bool.and_eq_true, and_assoc]

example : civilAirDefenseAdministrativeScope true true true = true := by decide
example : civilAirDefenseAdministrativeScope false true true = false := by decide
example : civilAirDefenseAdministrativeScope true false true = false := by decide
example : civilAirDefenseAdministrativeScope true true false = false := by decide
```

</details>

> 第四条　人民防空实行长期准备、重点建设、平战结合的方针，贯彻与经济建设协调发展、与城市建设相结合和战时防空与平时防灾、减灾、救灾相结合的原则。
> 本市渝中区、江北区、南岸区、九龙坡区、沙坪坝区、大渡口区、北碚区、渝北区、巴南区（以下简称市区）、县级以上人民政府所在城镇和重要经济目标是人民防空的重点。
> 设防城镇由市人民政府和同级军事机关确定。

[第 4 条 · 与城市建设协调的原则 · 查看 Lean 形式化](重庆市人民防空条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与城市建设协调的原则。人民防空安排应贯彻与城市建设相结合原则。 -/
def coordinationCompliance (civilDefensePlan integratedWithCityPlanning : Bool) : Bool :=
  !civilDefensePlan || integratedWithCityPlanning

theorem coordinationComplianceRequiresIntegratedWithCityPlanning (integratedWithCityPlanning : Bool)
    (h : coordinationCompliance true integratedWithCityPlanning = true) : integratedWithCityPlanning = true := by
  simpa [coordinationCompliance] using h

example : coordinationCompliance true true = true := by decide
example : coordinationCompliance true false = false := by decide
```

</details>

> 第五条　县级以上人民政府和同级军事机关领导本行政区域的人民防空工作。
> 市人民防空主管部门统一管理全市人民防空工作，区县（自治县）人民防空主管部门负责管理本行政区域的人民防空工作。
> 市和区县（自治县）有关行政管理部门负责管理本职责范围内的人民防空工作。

[第 5 条 · 区县主管部门管理职责 · 查看 Lean 形式化](重庆市人民防空条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区县主管部门管理职责。区县主管部门管理本行政区域内的人民防空工作。 -/
def countyManagementCompliance (localCivilDefenseWork managedByCountyDepartment : Bool) : Bool :=
  !localCivilDefenseWork || managedByCountyDepartment

theorem countyManagementComplianceRequiresManagedByCountyDepartment (managedByCountyDepartment : Bool)
    (h : countyManagementCompliance true managedByCountyDepartment = true) : managedByCountyDepartment = true := by
  simpa [countyManagementCompliance] using h

example : countyManagementCompliance true true = true := by decide
example : countyManagementCompliance true false = false := by decide
```

</details>

> 第六条　人民防空经费由中央、地方和社会共同负担。
> 县级以上人民政府负担的人民防空经费，列入地方财政预算。
> 社会负担的人民防空经费由有关单位按照国家和市人民政府的有关规定承担。

[第 6 条 · 地方财政预算 · 查看 Lean 形式化](重庆市人民防空条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方财政预算。县级以上政府负担的经费列入地方财政预算。 -/
def budgetCompliance (governmentFunded listedInLocalBudget : Bool) : Bool :=
  !governmentFunded || listedInLocalBudget

theorem budgetComplianceRequiresListedInLocalBudget (listedInLocalBudget : Bool)
    (h : budgetCompliance true listedInLocalBudget = true) : listedInLocalBudget = true := by
  simpa [budgetCompliance] using h

example : budgetCompliance true true = true := by decide
example : budgetCompliance true false = false := by decide
```

</details>

> 第七条　人民防空设施建设及开发利用，享受国家、市人民政府规定的优惠政策。
> 鼓励企业事业单位、社会团体和个人，以多种方式投资建设和利用人民防空设施，其所有权和收益归投资者。

[第 7 条 · 民间投资收益 · 查看 Lean 形式化](重庆市人民防空条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民间投资收益。鼓励的设施投资所产生的收益归投资者。 -/
def revenueCompliance (investmentRevenue belongsToInvestor : Bool) : Bool :=
  !investmentRevenue || belongsToInvestor

theorem revenueComplianceRequiresBelongsToInvestor (belongsToInvestor : Bool)
    (h : revenueCompliance true belongsToInvestor = true) : belongsToInvestor = true := by
  simpa [revenueCompliance] using h

example : revenueCompliance true true = true := by decide
example : revenueCompliance true false = false := by decide
```

</details>

> 第八条　本市一切组织和个人，有得到人民防空保护、接受人民防空教育与训练、检举控告违反人民防空行为的权利和参加人民防空建设、保护人民防空设施、执行人民防空勤务的义务。

[第 8 条 · 检举控告权 · 查看 Lean 形式化](重庆市人民防空条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检举控告权。组织和个人有权检举控告违反人民防空规定的行为。 -/
def reportRightCompliance (coveredReporter mayReportViolation : Bool) : Bool :=
  !coveredReporter || mayReportViolation

theorem reportRightComplianceRequiresMayReportViolation (mayReportViolation : Bool)
    (h : reportRightCompliance true mayReportViolation = true) : mayReportViolation = true := by
  simpa [reportRightCompliance] using h

example : reportRightCompliance true true = true := by decide
example : reportRightCompliance true false = false := by decide
```

</details>

> 第九条　县级以上人民政府编制城市总体规划和确定国民经济布局，必须同时编制人民防空建设规划、确定人民防空布局。

[第 9 条 · 规划编制程序 · 查看 Lean 形式化](重庆市人民防空条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划编制程序。县级以上政府编制城市总体规划时同时编制人民防空建设规划。 -/
def planningCompliance (cityMasterPlanPrepared civilDefensePlanPrepared : Bool) : Bool :=
  !cityMasterPlanPrepared || civilDefensePlanPrepared

theorem planningComplianceRequiresCivilDefensePlanPrepared (civilDefensePlanPrepared : Bool)
    (h : planningCompliance true civilDefensePlanPrepared = true) : civilDefensePlanPrepared = true := by
  simpa [planningCompliance] using h

example : planningCompliance true true = true := by decide
example : planningCompliance true false = false := by decide
```

</details>

> 第十条　人民防空建设规划由全市人民防空建设总体规划、分区规划和控制性详细规划组成。按专业分为工程、通信、警报、人口疏散基地建设规划、重要经济目标防护规划。

[第 10 条 · 规划层级 · 查看 Lean 形式化](重庆市人民防空条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划层级。总体规划属于人民防空建设规划的组成部分。 -/
def masterPlanClassification (citywideMasterPlan partOfConstructionPlanning : Bool) : Bool :=
  !citywideMasterPlan || partOfConstructionPlanning

theorem masterPlanClassificationRequiresPartOfConstructionPlanning (partOfConstructionPlanning : Bool)
    (h : masterPlanClassification true partOfConstructionPlanning = true) : partOfConstructionPlanning = true := by
  simpa [masterPlanClassification] using h

example : masterPlanClassification true true = true := by decide
example : masterPlanClassification true false = false := by decide
```

</details>

> 第十二条　人民防空建设规划方案实行分级审批，纳入城市规划管理。
> 全市人民防空建设总体规划和重点区域控制性详细规划由市人民防空主管部门组织编制，经市人民政府和大军区审查后，报国家人民防空主管部门审批。人民防空建设分区规划和控制性详细规划由所在区县（自治县）人民防空主管部门组织编制，经同级人民政府审查后，报市人民防空主管部门和市规划行政管理部门审批。

[第 12 条 · 规划管理 · 查看 Lean 形式化](重庆市人民防空条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划管理。人民防空建设规划方案纳入城市规划管理。 -/
def planningManagementCompliance (civilDefensePlanningProposal includedInUrbanPlanning : Bool) : Bool :=
  !civilDefensePlanningProposal || includedInUrbanPlanning

theorem planningManagementComplianceRequiresIncludedInUrbanPlanning (includedInUrbanPlanning : Bool)
    (h : planningManagementCompliance true includedInUrbanPlanning = true) : includedInUrbanPlanning = true := by
  simpa [planningManagementCompliance] using h

example : planningManagementCompliance true true = true := by decide
example : planningManagementCompliance true false = false := by decide
```

</details>

> 第十三条　经批准的各项人民防空建设规划，任何单位和个人不得擅自改变。确需改变的应按规定程序报批。

[第 13 条 · 已批规划变更 · 查看 Lean 形式化](重庆市人民防空条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批规划变更。确需改变已批准规划时依程序报批。 -/
def amendmentCompliance (approvedPlanNeedsChange submittedForApproval : Bool) : Bool :=
  !approvedPlanNeedsChange || submittedForApproval

theorem amendmentComplianceRequiresSubmittedForApproval (submittedForApproval : Bool)
    (h : amendmentCompliance true submittedForApproval = true) : submittedForApproval = true := by
  simpa [amendmentCompliance] using h

example : amendmentCompliance true true = true := by decide
example : amendmentCompliance true false = false := by decide
```

</details>

> 第十五条　城市地下空间开发和供水、供电、供气、交通、通信等基础设施的建设，重要物资储备工程和重要经济目标的选址、建设，应当兼顾人民防空建设的要求，修建保障战时供应、生产的防护设施。
> 纳入城市建设规划和有关专业规划的人民防空配套建设项目，由同级人民政府分别列入基本建设、城市建设计划并予以实施。

[第 15 条 · 配套项目计划 · 查看 Lean 形式化](重庆市人民防空条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套项目计划。同级政府把纳入相关规划的配套项目列入建设计划。 -/
def projectPlanningCompliance (ancillaryProjectInPlan listedInGovernmentConstructionPlan : Bool) : Bool :=
  !ancillaryProjectInPlan || listedInGovernmentConstructionPlan

theorem projectPlanningComplianceRequiresListedInGovernmentConstructionPlan (listedInGovernmentConstructionPlan : Bool)
    (h : projectPlanningCompliance true listedInGovernmentConstructionPlan = true) : listedInGovernmentConstructionPlan = true := by
  simpa [projectPlanningCompliance] using h

example : projectPlanningCompliance true true = true := by decide
example : projectPlanningCompliance true false = false := by decide
```

</details>

> 第十六条　人民防空建设项目计划按下列规定审批，并报上一级人民防空主管部门备案：
> （一）建筑面积八百平方米以上的单建式人民防空工程，重要经济目标的投资在二百万元以上的防护工程，新建人民防空通信站、警报台，市级机关的疏散基地建设，由市人民防空主管部门审批。其中按规定由国家人民防空主管部门审批的应报国家人民防空主管部门批准；
> （二）建筑面积在八百平方米以下的单建式人民防空工程，重要经济目标的投资在二百万元以下的防护工程，区县（自治县）级机关、辖区街道及行政区域内有关单位的疏散基地建设，由所在区县（自治县）人民防空主管部门审批；
> （三）市区结合民用建筑修建防空地下室，由市人民防空主管部门审批；其他区县（自治县）结合民用建筑修建防空地下室由所在区县（自治县）人民防空主管部门审批。

[第 16 条 · 项目审批后的备案 · 查看 Lean 形式化](重庆市人民防空条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目审批后的备案。建设项目计划审批后报上一级人民防空主管部门备案。 -/
def projectFilingCompliance (projectPlanApproved filedWithSuperiorDepartment : Bool) : Bool :=
  !projectPlanApproved || filedWithSuperiorDepartment

theorem projectFilingComplianceRequiresFiledWithSuperiorDepartment (filedWithSuperiorDepartment : Bool)
    (h : projectFilingCompliance true filedWithSuperiorDepartment = true) : filedWithSuperiorDepartment = true := by
  simpa [projectFilingCompliance] using h

example : projectFilingCompliance true true = true := by decide
example : projectFilingCompliance true false = false := by decide
```

</details>

> 第二十二条　人民防空工程的竣工验收，由人民防空主管部门按国家和市有关规定组织或参加验收。
> 人民防空工程验收不合格的必须限期整改合格，未经验收或验收不合格的不得投入使用。

[第 22 条 · 工程投入使用 · 查看 Lean 形式化](重庆市人民防空条例.lean#L203)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程投入使用。投入使用前须验收合格。 -/
def useCompliance (putIntoUse passedAcceptance : Bool) : Bool :=
  !putIntoUse || passedAcceptance

theorem useComplianceRequiresPassedAcceptance (passedAcceptance : Bool)
    (h : useCompliance true passedAcceptance = true) : passedAcceptance = true := by
  simpa [useCompliance] using h

example : useCompliance true true = true := by decide
example : useCompliance true false = false := by decide
```

</details>

> 第二十四条　人民防空警报台由市人民防空主管部门根据规划设立，区县（自治县）人民防空主管部门负责组织实施，有设台任务的单位按规定进行安装。
> 安装人民防空通信、警报设施，有关单位或个人应当提供方便，不得阻挠。

[第 24 条 · 地方机关和相关单位的行政分工 · 查看 Lean 形式化](重庆市人民防空条例.lean#L359)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方机关和相关单位的行政分工。仅核对市主管部门依规划履职、区县组织实施和相关单位按规定配合，不涉及操作细节。 -/
def civilWarningAuthorityResponsibilities (coveredWarningInstallationProject cityAuthorityFollowsPlan countyAuthorityOrganizes assignedUnitPerformsDuty relatedPersonsFacilitate : Bool) : Bool :=
  !(coveredWarningInstallationProject) || (cityAuthorityFollowsPlan && countyAuthorityOrganizes && assignedUnitPerformsDuty && relatedPersonsFacilitate)
theorem civilWarningAuthorityResponsibilitiesRequired (cityAuthorityFollowsPlan countyAuthorityOrganizes assignedUnitPerformsDuty relatedPersonsFacilitate : Bool) :
    civilWarningAuthorityResponsibilities true cityAuthorityFollowsPlan countyAuthorityOrganizes assignedUnitPerformsDuty relatedPersonsFacilitate = true ↔ cityAuthorityFollowsPlan = true ∧ countyAuthorityOrganizes = true ∧ assignedUnitPerformsDuty = true ∧ relatedPersonsFacilitate = true := by
  simp [civilWarningAuthorityResponsibilities, Bool.and_eq_true, and_assoc]
example : civilWarningAuthorityResponsibilities true true true true true = true := by decide
example : civilWarningAuthorityResponsibilities true false true true true = false := by decide
```

</details>

> 第三十条　人民防空通信、警报设施的维护按国家有关人民防空通信、警报设施维护管理规定执行。
> 人民防空通信、警报设施平时可以为党政机关和抢险救灾服务，也可为社会组织、人民群众提供服务。

[第 30 条 · 平时公共服务 · 查看 Lean 形式化](重庆市人民防空条例.lean#L219)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时公共服务。相关设施平时可为抢险救灾服务。 -/
def reliefServiceCompliance (peacetimeDisasterReliefService servicePermitted : Bool) : Bool :=
  !peacetimeDisasterReliefService || servicePermitted

theorem reliefServiceComplianceRequiresServicePermitted (servicePermitted : Bool)
    (h : reliefServiceCompliance true servicePermitted = true) : servicePermitted = true := by
  simpa [reliefServiceCompliance] using h

example : reliefServiceCompliance true true = true := by decide
example : reliefServiceCompliance true false = false := by decide
```

</details>

> 第三十二条　人民防空资产的报损、报废、拆除按下列规定报批：
> （一）建筑面积在一千五百平方米以上的人民防空工程、市人民防空指挥工程，以及价值在五百万元以上的其他人民防空资产，由市人民防空主管部门提出初审意见，报国家人民防空主管部门审批，并报国家国有资产管理部门备案；
> （二）建筑面积在一千五百平方米以下的人民防空工程、本级人民防空指挥工程，以及价值在五百万元以下的其他人民防空资产，由所在县以上人民防空主管部门提出初审意见，报市人民防空主管部门审批，并报国家人民防空主管部门和市国有资产管理部门备案；
> （三）建筑面积在四百平方米以下的人民防空工程或价值在一百万元以下的其他人民防空资产，由所在县以上人民防空主管部门审批，报市人民防空主管部门和同级国有资产管理部门备案。

[第 32 条 · 国家级审批后的国资备案 · 查看 Lean 形式化](重庆市人民防空条例.lean#L235)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家级审批后的国资备案。第一项由国家人民防空主管部门审批的处置报国家国资管理部门备案。 -/
def nationalAssetFilingCompliance (disposalUnderFirstItem filedWithNationalAssetsDepartment : Bool) : Bool :=
  !disposalUnderFirstItem || filedWithNationalAssetsDepartment

theorem nationalAssetFilingComplianceRequiresFiledWithNationalAssetsDepartment (filedWithNationalAssetsDepartment : Bool)
    (h : nationalAssetFilingCompliance true filedWithNationalAssetsDepartment = true) : filedWithNationalAssetsDepartment = true := by
  simpa [nationalAssetFilingCompliance] using h

example : nationalAssetFilingCompliance true true = true := by decide
example : nationalAssetFilingCompliance true false = false := by decide
```

</details>

> 第三十三条　人民防空经费按照国家人民防空财务管理规定纳入人民防空建设计划管理，并接受同级财政、审计机关的监督、检查。

[第 33 条 · 财政与审计监督 · 查看 Lean 形式化](重庆市人民防空条例.lean#L253)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政与审计监督。有关经费同时接受同级财政与审计机关的监督检查。 -/
def financialOversight (financeOversight auditOversight : Bool) : Bool :=
  financeOversight && auditOversight

theorem financialOversightRequiresBoth (financeOversight auditOversight : Bool)
    (h : financialOversight financeOversight auditOversight = true) : financeOversight = true ∧ auditOversight = true := by
  simpa [financialOversight, Bool.and_eq_true] using h

example : financialOversight true true = true := by decide
example : financialOversight true false = false := by decide
```

</details>

> 第三十四条　各级人民防空主管部门按照各级人民政府规定的职责组织、管理本行政区域的人民防空工作。
> 电信、电力、城建、卫生、交通运输等专业管理部门和大中型企业、重要科研机构、大专院校以及设防城镇的街道办事处和镇人民政府，应当设立人民防空工作机构或配备专（兼）职工作人员，负责本系统、本单位、本职责范围内的人民防空工作。

[第 34 条 · 行政区域工作管理 · 查看 Lean 形式化](重庆市人民防空条例.lean#L268)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域工作管理。各级主管部门按本级政府规定的职责组织管理本辖区工作。 -/
def departmentCompliance (organizesLocalWork withinAssignedResponsibilities : Bool) : Bool :=
  !organizesLocalWork || withinAssignedResponsibilities

theorem departmentComplianceRequiresWithinAssignedResponsibilities (withinAssignedResponsibilities : Bool)
    (h : departmentCompliance true withinAssignedResponsibilities = true) : withinAssignedResponsibilities = true := by
  simpa [departmentCompliance] using h

example : departmentCompliance true true = true := by decide
example : departmentCompliance true false = false := by decide
```

</details>

> 第四十条　违反本条例的行政处罚，由县级以上人民政府人民防空主管部门统一实施，有关执法部门应当支持、配合。

[第 40 条 · 行政处罚实施机关 · 查看 Lean 形式化](重庆市人民防空条例.lean#L284)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚实施机关。行政处罚由县级以上政府人民防空主管部门统一实施。 -/
def penaltyIssuerCompliance (penaltyUnderOrdinance issuedByCompetentDepartment : Bool) : Bool :=
  !penaltyUnderOrdinance || issuedByCompetentDepartment

theorem penaltyIssuerComplianceRequiresIssuedByCompetentDepartment (issuedByCompetentDepartment : Bool)
    (h : penaltyIssuerCompliance true issuedByCompetentDepartment = true) : issuedByCompetentDepartment = true := by
  simpa [penaltyIssuerCompliance] using h

example : penaltyIssuerCompliance true true = true := by decide
example : penaltyIssuerCompliance true false = false := by decide
```

</details>

> 第四十一条　设防城镇新建民用建筑，违反规定不修建防空地下室、又不缴纳易地人民防空工程建设费的，除对当事人给予警告、责令其限期补建或补缴易地人民防空工程建设费外，可并处应建防空地下室造价百分之五最高不超过十万元的罚款。

[第 41 条 · 违规时补正 · 查看 Lean 形式化](重庆市人民防空条例.lean#L299)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规时补正。未依规建设且未缴费的，责令限期补建或者补缴。 -/
def correctionCompliance (bothConstructionAndPaymentMissing orderedToBuildOrPay : Bool) : Bool :=
  !bothConstructionAndPaymentMissing || orderedToBuildOrPay

theorem correctionComplianceRequiresOrderedToBuildOrPay (orderedToBuildOrPay : Bool)
    (h : correctionCompliance true orderedToBuildOrPay = true) : orderedToBuildOrPay = true := by
  simpa [correctionCompliance] using h

example : correctionCompliance true true = true := by decide
example : correctionCompliance true false = false := by decide
```

</details>

> 第四十四条　有下列违法行为之一的，依照《中华人民共和国治安管理处罚法》的规定处理；构成犯罪的，依法追究刑事责任：
> （一）故意破坏人民防空设备、设施或者利用人民防空设备设施进行违法活动的；
> （二）在人民防空工程内生产、储存、销售危险品的；
> （三）拒绝、阻碍行政执法人员执行公务的。

[第 44 条 · 阻碍行政执法 · 查看 Lean 形式化](重庆市人民防空条例.lean#L314)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阻碍行政执法。拒绝或阻碍行政执法人员执行公务依法作治安处理。 -/
def enforcementObstructionCompliance (obstructionOfOfficials publicOrderProcedure : Bool) : Bool :=
  !obstructionOfOfficials || publicOrderProcedure

theorem enforcementObstructionComplianceRequiresPublicOrderProcedure (publicOrderProcedure : Bool)
    (h : enforcementObstructionCompliance true publicOrderProcedure = true) : publicOrderProcedure = true := by
  simpa [enforcementObstructionCompliance] using h

example : enforcementObstructionCompliance true true = true := by decide
example : enforcementObstructionCompliance true false = false := by decide
```

</details>

### [重庆市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d)

索引公布日 2021-03-31，施行日 2021-07-01。

> 第二十一条　国家市场准入负面清单以外的领域，各类市场主体均可以依法平等进入，市、区县（自治县）人民政府及其有关部门不得另行制定市场准入性质的负面清单；国家外商投资准入负面清单以外的领域，按照内外资一致的原则实施管理。
> 市、区县（自治县）人民政府根据城市发展定位、产业规划以及环保安全等相关规定，按照规定程序制定产业引导政策，并向社会公开。

[第 21 条 · 产业引导政策制定及公开 · 查看 Lean 形式化](重庆市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业引导政策制定及公开。市、区县政府制定产业引导政策，应以相关发展定位、产业规划和环保安全规定为依据，履行规定程序，并向社会公开。 -/
def industryPolicyProcedure (basedOnRelevantRules prescribedProcedure publicDisclosure : Bool) : Bool :=
  basedOnRelevantRules && prescribedProcedure && publicDisclosure

theorem industryPolicyRequiresPublication (basedOnRelevantRules prescribedProcedure publicDisclosure : Bool)
    (h : publicDisclosure = false) :
    industryPolicyProcedure basedOnRelevantRules prescribedProcedure publicDisclosure = false := by
  simp [industryPolicyProcedure, h]

example : industryPolicyProcedure true true true = true := by decide
example : industryPolicyProcedure true true false = false := by decide
```

</details>

> 第五十二条　本市通过国际贸易"单一窗口"，为申报人提供进出口货物申报、运输工具申报、税费支付、贸易许可和原产地证书申领等全流程电子化服务，完善在线收付汇、出口退税申报等功能，支持扩大跨部门联网核查监管证件范围。
> 本市依托国际贸易"单一窗口"，推动跨境跨区域合作，推进全链条信息共享和业务协同，促进信息互联互通，便利企业开展跨境业务。

[第 52 条 · 贸易单一窗口服务 · 查看 Lean 形式化](重庆市优化营商环境条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 贸易单一窗口服务。提供电子申报、税费支付及证书申请，完善外汇和出口退税，扩大联网核验并推进跨境跨区协作共享。 -/
def externalTradeSingleWindowServices (electronicGoodsAndVehicleDeclarations electronicDutyPayments electronicPermitAndOriginApplications onlineForeignExchangeAndRefunds broaderInteragencyVerification crossBorderRegionalCooperation fullChainInformationSharing : Bool) : Bool :=
  electronicGoodsAndVehicleDeclarations && electronicDutyPayments && electronicPermitAndOriginApplications && onlineForeignExchangeAndRefunds && broaderInteragencyVerification && crossBorderRegionalCooperation && fullChainInformationSharing

theorem externalTradeSingleWindowServicesIff (electronicGoodsAndVehicleDeclarations electronicDutyPayments electronicPermitAndOriginApplications onlineForeignExchangeAndRefunds broaderInteragencyVerification crossBorderRegionalCooperation fullChainInformationSharing : Bool) :
    externalTradeSingleWindowServices electronicGoodsAndVehicleDeclarations electronicDutyPayments electronicPermitAndOriginApplications onlineForeignExchangeAndRefunds broaderInteragencyVerification crossBorderRegionalCooperation fullChainInformationSharing = true ↔ electronicGoodsAndVehicleDeclarations = true ∧ electronicDutyPayments = true ∧ electronicPermitAndOriginApplications = true ∧ onlineForeignExchangeAndRefunds = true ∧ broaderInteragencyVerification = true ∧ crossBorderRegionalCooperation = true ∧ fullChainInformationSharing = true := by
  simp [externalTradeSingleWindowServices, Bool.and_eq_true, and_assoc]

example : externalTradeSingleWindowServices true true true true true true true = true := by decide
example : externalTradeSingleWindowServices false true true true true true true = false := by decide
example : externalTradeSingleWindowServices true false true true true true true = false := by decide
example : externalTradeSingleWindowServices true true false true true true true = false := by decide
example : externalTradeSingleWindowServices true true true false true true true = false := by decide
example : externalTradeSingleWindowServices true true true true false true true = false := by decide
example : externalTradeSingleWindowServices true true true true true false true = false := by decide
example : externalTradeSingleWindowServices true true true true true true false = false := by decide
```

</details>

> 第七十九条　公用企事业单位、中介服务机构和行业协会商会损害营商环境的，除依照有关法律、法规规定承担相应责任外，有关部门应当将其违法情况纳入信用信息公示系统和信用信息共享平台。

[第 79 条 · 违法情况纳入两套信用信息系统 · 查看 Lean 形式化](重庆市优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法情况纳入两套信用信息系统。所列单位损害营商环境后，有关部门应将违法情况纳入信用信息公示系统和信用信息共享平台。 -/
def creditRecordingComplete (inDisclosureSystem inSharingPlatform : Bool) : Bool :=
  inDisclosureSystem && inSharingPlatform

theorem creditRecordingRequiresSharingPlatform (inDisclosureSystem inSharingPlatform : Bool)
    (h : inSharingPlatform = false) :
    creditRecordingComplete inDisclosureSystem inSharingPlatform = false := by
  simp [creditRecordingComplete, h]

example : creditRecordingComplete true true = true := by decide
example : creditRecordingComplete true false = false := by decide
```

</details>

### [重庆市促进开放条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee)

索引公布日 2008-11-27，施行日 2009-01-01。

> 第十八条　建设全国性和区域性的商品市场和要素市场，构建功能齐备、布局合理、统一开放、竞争有序的现代市场体系。

[第 18 条 · 市场体系建设 · 查看 Lean 形式化](重庆市促进开放条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场体系建设。建设全国性与区域性商品及要素市场，实现功能、布局、统一开放和有序竞争要求。 -/
def openMarketSystemDevelopment (nationalMarkets regionalMarkets commodityMarkets factorMarkets functional reasonableLayout unifiedOpenMarket orderlyCompetition : Bool) : Bool :=
  nationalMarkets && regionalMarkets && commodityMarkets && factorMarkets && functional && reasonableLayout && unifiedOpenMarket && orderlyCompetition

theorem openMarketSystemDevelopmentIff (nationalMarkets regionalMarkets commodityMarkets factorMarkets functional reasonableLayout unifiedOpenMarket orderlyCompetition : Bool) :
    openMarketSystemDevelopment nationalMarkets regionalMarkets commodityMarkets factorMarkets functional reasonableLayout unifiedOpenMarket orderlyCompetition = true ↔ nationalMarkets = true ∧ regionalMarkets = true ∧ commodityMarkets = true ∧ factorMarkets = true ∧ functional = true ∧ reasonableLayout = true ∧ unifiedOpenMarket = true ∧ orderlyCompetition = true := by
  simp [openMarketSystemDevelopment, Bool.and_eq_true, and_assoc]

example : openMarketSystemDevelopment true true true true true true true true = true := by decide
example : openMarketSystemDevelopment false true true true true true true true = false := by decide
example : openMarketSystemDevelopment true false true true true true true true = false := by decide
example : openMarketSystemDevelopment true true false true true true true true = false := by decide
example : openMarketSystemDevelopment true true true false true true true true = false := by decide
example : openMarketSystemDevelopment true true true true false true true true = false := by decide
example : openMarketSystemDevelopment true true true true true false true true = false := by decide
example : openMarketSystemDevelopment true true true true true true false true = false := by decide
example : openMarketSystemDevelopment true true true true true true true false = false := by decide
```

</details>

### [重庆市促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d)

索引公布日 1999-07-29。

> 第十一条　按照国家有关规定，金融机构应当在信贷方面支持科技成果转化，增加用于科技成果转化的贷款。
> 金融机构对符合贷款条件的重大科技成果转化项目，应优先予以安排，并可在贷款利率上给予优惠。

[第 11 条 · 重大科技成果转化项目的信贷安排 · 查看 Lean 形式化](重庆市促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大科技成果转化项目的信贷安排。对符合贷款条件的重大科技成果转化项目优先安排，并可给予贷款利率优惠。 -/
def priorityCredit (major eligible : Bool) : Bool := major && eligible

theorem priorityCredit_requires_both (major eligible : Bool) :
    priorityCredit major eligible = true ↔ major = true ∧ eligible = true := by
  simp [priorityCredit]

example : priorityCredit true true = true := by decide
example : priorityCredit true false = false := by decide
example : priorityCredit false true = false := by decide
```

</details>

> 第十二条　科研机构、高等学校及其科技人员可以采取多种方式转化高新技术成果，创办高新技术企业。以高新技术成果出资、入股的，高新技术成果的作价金额可达到公司或企业注册资本的百分之三十五，合作各方另有约定的，从其约定。

[第 12 条 · 以高新技术成果出资或入股的作价 · 查看 Lean 形式化](重庆市促进科技成果转化条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以高新技术成果出资或入股的作价。未另行约定时以注册资本的百分之三十五为上限，另有约定时按约定判断。 -/
def contributionWithinLimit (valuation capital : Nat) (agreementCompliance : Option Bool) : Bool :=
  match agreementCompliance with
  | some complies => complies
  | none => decide (100 * valuation ≤ 35 * capital)

theorem defaultContribution_accepts_exact_limit (valuation capital : Nat)
    (exactLimit : 100 * valuation = 35 * capital) :
    contributionWithinLimit valuation capital none = true := by
  simp [contributionWithinLimit, exactLimit]

example : contributionWithinLimit 35 100 none = true := by decide
example : contributionWithinLimit 36 100 none = false := by decide
example : contributionWithinLimit 36 100 (some true) = true := by decide
example : contributionWithinLimit 30 100 (some false) = false := by decide
```

</details>

> 第十三条　科技成果完成单位将其职务科技成果转让给他人实施的，单位应当从转让该项职务科技成果所取得的净收入中，按照不低于百分之二十的比例提取资金，对完成该项科技成果及其转让做出重要贡献的人员给予一次性奖励。

[第 13 条 · 职务科技成果转让的一次性奖励 · 查看 Lean 形式化](重庆市促进科技成果转化条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务科技成果转让的一次性奖励。完成单位转让职务科技成果供他人实施时，应从转让净收入按不低于百分之二十提取资金，向完成及转让作出重要贡献的人员给付一次性奖励。 -/
def transferAwardComplies (netIncome extracted : Nat)
    (importantContribution oneTime : Bool) : Bool :=
  decide (20 * netIncome ≤ 100 * extracted) && importantContribution && oneTime

theorem transferAward_accepts_exact_minimum (netIncome extracted : Nat)
    (exactMinimum : 20 * netIncome = 100 * extracted) :
    transferAwardComplies netIncome extracted true true = true := by
  simp [transferAwardComplies, exactMinimum]

example : transferAwardComplies 100 20 true true = true := by decide
example : transferAwardComplies 100 19 true true = false := by decide
example : transferAwardComplies 100 20 true false = false := by decide
```

</details>

> 第十五条　科技成果实施转化成功投产后，成果实施单位应当连续三至五年，每年从实施该项科技成果的净收入中按照不低于百分之五的比例提取资金，对在实施过程中做出重要贡献的管理决策人给予奖励。其奖励总额超过该实施转化项目年净收入百分之二十的，由该单位职工代表大会或相应组织讨论决定。年净收入由税务部门核定。

[第 15 条 · 科技成果成功转化投产后的管理决策人奖励 · 查看 Lean 形式化](重庆市促进科技成果转化条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技成果成功转化投产后的管理决策人奖励。连续三至五年按年提取至少净收入的百分之五奖励作出重要贡献的管理决策人；超过年净收入百分之二十时须由职工代表大会或相应组织讨论决定。 -/
def validAwardDuration (years : Nat) : Bool := decide (3 ≤ years ∧ years ≤ 5)

def annualAwardComplies (assessedIncome reward : Nat) (assemblyDecided : Bool) : Bool :=
  decide (5 * assessedIncome ≤ 100 * reward) &&
    (decide (100 * reward ≤ 20 * assessedIncome) || assemblyDecided)

theorem annualAward_exact_twenty_percent (assessedIncome reward : Nat)
    (exactThreshold : 100 * reward = 20 * assessedIncome) :
    annualAwardComplies assessedIncome reward false = true := by
  have minimum : 5 * assessedIncome ≤ 20 * assessedIncome :=
    Nat.mul_le_mul_right assessedIncome (by decide)
  simp [annualAwardComplies, exactThreshold, minimum]

example : (validAwardDuration 3 && annualAwardComplies 100 5 false) = true := by decide
example : (validAwardDuration 6 && annualAwardComplies 100 5 false) = false := by decide
example : annualAwardComplies 100 21 false = false := by decide
example : annualAwardComplies 100 21 true = true := by decide
```

</details>

> 第十八条　科研机构、高等学校的技术转让收入免征营业税。服务于各行业的技术成果转让、技术培训、技术咨询、技术服务、技术承包所取得的技术性服务收入免征企业所得税。

[第 18 条 · 历史文本税收豁免 · 查看 Lean 形式化](重庆市促进科技成果转化条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文本税收豁免。科研机构高校技术转让收入免营业税；条文列明技术性服务收入免企业所得税。不判断现行效力。 -/
def archivedTechnologyTaxExemptions (researchOrHigherEdTransferIncome coveredTechnicalServiceIncome : Bool) : Bool × Bool :=
  (researchOrHigherEdTransferIncome, coveredTechnicalServiceIncome)
theorem legacyScienceIncomeTaxTreatment :
    archivedTechnologyTaxExemptions true false = (true, false) := by rfl
example : archivedTechnologyTaxExemptions false true = (false, true) := by decide
example : archivedTechnologyTaxExemptions false true ≠ (true, true) := by decide
```

</details>

### [重庆市信访条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57)

索引公布日 2020-06-05，施行日 2020-08-01。

> 第二十五条　无民事行为能力人或者限制民事行为能力人的信访事项，由其监护人或者监护人委托的代理人代为提出。
> 处于传染期的传染病患者的信访事项应当采用走访以外的形式提出或者委托代理人代为提出。

[第 25 条 · 第一款的代为提出程序 · 查看 Lean 形式化](重庆市信访条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的代为提出程序。无民事行为能力或限制民事行为能力的信访人，由监护人或监护人委托的代理人代为提出。 -/
def representativePetition (noCapacity limitedCapacity guardian guardianDelegate : Bool) : Bool :=
  (noCapacity || limitedCapacity) && (guardian || guardianDelegate)

theorem guardianDelegateMaySubmitPetition (noCapacity limitedCapacity guardian guardianDelegate : Bool)
    (capacity : (noCapacity || limitedCapacity) = true) (delegate : guardianDelegate = true) :
    representativePetition noCapacity limitedCapacity guardian guardianDelegate = true := by
  simp [representativePetition, capacity, delegate]

example : representativePetition false true false true = true := by decide
example : representativePetition true false false false = false := by decide
```

</details>

> 第三十七条　人民法院受理下列信访事项：
> （一）对人民法院工作的批评、建议、意见；
> （二）对人民法院工作人员的违法失职行为的控告检举；
> （三）对法定司法程序完结后仍不服人民法院作出的生效判决、裁定、调解书等提出的投诉请求；
> （四）对执行实施类、执行审查类案件请求督促执行或者纠正执行错误而提出的投诉请求；
> （五）依法应当由人民法院受理的其他信访事项。

[第 37 条 · 第三项规定的法院受理情形 · 查看 Lean 形式化](重庆市信访条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项规定的法院受理情形。法定司法程序完结后，仍不服法院生效判决、裁定、调解书等而提出投诉请求的，由人民法院受理。 -/
def finalJudicialDispositionPetition
    (procedureEnded effectiveCourtDisposition complaintAgainstDisposition : Bool) : Bool :=
  procedureEnded && effectiveCourtDisposition && complaintAgainstDisposition

theorem judicialComplaintRequiresCompletedProcedure
    (procedureEnded effectiveCourtDisposition complaintAgainstDisposition : Bool)
    (h : procedureEnded = false) :
    finalJudicialDispositionPetition procedureEnded effectiveCourtDisposition complaintAgainstDisposition = false := by
  simp [finalJudicialDispositionPetition, h]

example : finalJudicialDispositionPetition true true true = true := by decide
example : finalJudicialDispositionPetition false true true = false := by decide
```

</details>

### [重庆市停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540)

索引公布日 2025-03-26，施行日 2025-07-01。

> 第二十三条　新建、改建、扩建学校、医院、商圈、交通客运换乘场站以及其他客流集中的公共场所，应当在项目用地范围内设置落客区，用于机动车临时停靠上下乘客。

[第 23 条 · 集中客流公共场所建设项目 · 查看 Lean 形式化](重庆市停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中客流公共场所建设项目。新建、改建或扩建此类场所时须在项目用地内设置落客区 -/
def requiresOnsiteDropoff (coveredVenue newBuild rebuild extension : Bool) : Bool :=
  coveredVenue && (newBuild || rebuild || extension)

theorem extensionRequiresOnsiteDropoff (newBuild rebuild : Bool) :
    requiresOnsiteDropoff true newBuild rebuild true = true := by
  simp [requiresOnsiteDropoff]

example : requiresOnsiteDropoff true false true false = true := by decide
example : requiresOnsiteDropoff false false true false = false := by decide
```

</details>

> 第三十六条　既有住宅小区内配建的停车场不能满足业主和物业使用人停车需求的，在不影响道路安全和畅通、不占用消防通道及绿地的情况下，按照物业管理等相关法律法规，可以统筹利用业主共有道路及其他场地设置业主共有的停车泊位。
> 住宅小区内的停车泊位应当首先满足业主停车需求，拟向社会开放停车场并实施对外经营的，应当遵守物业管理的法律法规。

[第 36 条 · 既有住宅小区利用共有场地增设停车泊位 · 查看 Lean 形式化](重庆市停车管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有住宅小区利用共有场地增设停车泊位。配建停车场不足且不影响道路安全和畅通、不占用消防通道与绿地，并遵守相关法规，方可利用业主共有场地设置共有停车泊位 -/
def mayAddSharedParking (shortage roadSafe roadClear usesFireAccess usesGreenSpace
    compliesWithLaw : Bool) : Bool :=
  shortage && roadSafe && roadClear && !usesFireAccess && !usesGreenSpace &&
    compliesWithLaw

theorem fireAccessOccupancyBarsSharedParking
    (shortage roadSafe roadClear usesGreenSpace compliesWithLaw : Bool) :
    mayAddSharedParking shortage roadSafe roadClear true usesGreenSpace compliesWithLaw
      = false := by
  simp [mayAddSharedParking]

example : mayAddSharedParking true true true false false true = true := by decide
example : mayAddSharedParking true true true false true true = false := by decide
```

</details>

### [重庆市公共场所控制吸烟条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4)

索引公布日 2020-09-29，施行日 2021-01-01。

> 第三条　本市公共场所控制吸烟工作坚持政府与社会共同治理，实行政府主导、分类管理、场所负责、公众参与、个人自律、社会监督的原则。

[第 3 条 · 工作原则 · 查看 Lean 形式化](重庆市公共场所控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。坚持政府与社会共同治理，并实行条文明列的六项原则。 -/
def smokingControlGovernance
    (jointGovernance government classified venue publicParticipation selfDiscipline oversight : Bool) : Bool :=
  jointGovernance && government && classified && venue && publicParticipation && selfDiscipline && oversight

theorem smokingControlGovernance_requiresVenueResponsibility
    (joint government classified participation selfDiscipline oversight : Bool) :
    smokingControlGovernance joint government classified false participation selfDiscipline oversight = false := by
  simp [smokingControlGovernance]

example : smokingControlGovernance true true true true true true true = true := by decide
example : smokingControlGovernance true true true true true false true = false := by decide
```

</details>

> 第十六条　每年5月31日"世界无烟日"为本市公共场所控制吸烟宣传日，全市集中开展公共场所控制吸烟宣传，倡导吸烟者停止吸烟一天，倡导烟草制品、电子烟销售者停止售烟一天。

[第 16 条 · 宣传日及倡导 · 查看 Lean 形式化](重庆市公共场所控制吸烟条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传日及倡导。每年五月三十一日集中宣传，倡导吸烟者停吸一天、烟草制品和电子烟销售者停售一天。 -/
inductive PublicityAudience where
  | smoker
  | tobaccoSeller
  | electronicCigaretteSeller
  | other

def smokingControlPublicityDay (month day : Nat) : Bool :=
  month == 5 && day == 31

def smokingControlEncouragedDays (month day : Nat) (audience : PublicityAudience) : Nat :=
  if smokingControlPublicityDay month day then
    match audience with
    | .smoker | .tobaccoSeller | .electronicCigaretteSeller => 1
    | .other => 0
  else 0

theorem smokingControlPublicity_may31 :
    smokingControlEncouragedDays 5 31 .smoker = 1 ∧
    smokingControlEncouragedDays 5 31 .tobaccoSeller = 1 ∧
    smokingControlEncouragedDays 5 31 .electronicCigaretteSeller = 1 := by
  decide

example : smokingControlPublicityDay 5 31 = true := by decide
example : smokingControlEncouragedDays 5 30 .tobaccoSeller = 0 := by decide
```

</details>

> 第十八条　任何单位或者个人可以通过"12345"政务服务热线或者行业监管热线，对违反本条例规定的行为进行投诉举报。

[第 18 条 · 投诉举报 · 查看 Lean 形式化](重庆市公共场所控制吸烟条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报。单位或个人可通过12345或行业监管热线投诉举报违反条例的行为。 -/
def smokingComplaint (unit individual ordinanceViolation governmentHotline regulatorHotline : Bool) : Bool :=
  (unit || individual) && ordinanceViolation && (governmentHotline || regulatorHotline)

theorem smokingComplaint_eitherHotline (unit individual violation : Bool) :
    smokingComplaint unit individual violation true false =
    smokingComplaint unit individual violation false true := by
  simp [smokingComplaint]

example : smokingComplaint false true true false true = true := by decide
example : smokingComplaint true false true false false = false := by decide
```

</details>

### [重庆市公园管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第六条　发展改革、住房城乡建设、规划自然资源、生态环境、公安等职能部门，按照各自职责，协同城市园林绿化主管部门做好公园的规划、建设和管理工作。

[第 6 条 · 公园部门协作 · 查看 Lean 形式化](重庆市公园管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园部门协作。各部门依法依职与绿化主管部门协同规划建设管理。 -/
def parkAdministrationCoordination (competentDepartmentsActWithinRemits coordinatesWithGreeningAuthority plansParks buildsParks managesParks : Bool) : Bool :=
  competentDepartmentsActWithinRemits && coordinatesWithGreeningAuthority && plansParks && buildsParks && managesParks

theorem parkAdministrationCoordinationIff (competentDepartmentsActWithinRemits coordinatesWithGreeningAuthority plansParks buildsParks managesParks : Bool) :
    parkAdministrationCoordination competentDepartmentsActWithinRemits coordinatesWithGreeningAuthority plansParks buildsParks managesParks = true ↔ competentDepartmentsActWithinRemits = true ∧ coordinatesWithGreeningAuthority = true ∧ plansParks = true ∧ buildsParks = true ∧ managesParks = true := by
  simp [parkAdministrationCoordination, Bool.and_eq_true, and_assoc]

example : parkAdministrationCoordination true true true true true = true := by decide
example : parkAdministrationCoordination false true true true true = false := by decide
example : parkAdministrationCoordination true false true true true = false := by decide
example : parkAdministrationCoordination true true false true true = false := by decide
example : parkAdministrationCoordination true true true false true = false := by decide
example : parkAdministrationCoordination true true true true false = false := by decide
```

</details>

> 第二十四条　公园管理机构对植物、动物养护管理应当做到：
> （一）遵守园林植物栽植和养护的技术规程，提高园林艺术水平；
> （二）加强对观赏动物的饲养、保护、繁育和研究，扩大珍稀、濒危动物种群，依法做好动物的引进、交换、调配工作；
> （三）依法对古树名木、文物古迹、寺观教堂和优秀近代建筑实行保护。

[第 24 条 · 公园管理责任 · 查看 Lean 形式化](重庆市公园管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园管理责任。公园机构承担植物养护、观赏动物保护管理、法定古树与文化建筑保护，模型不展开繁育技术。 -/
def parkConservationManagement (followsPlantMaintenanceRules improvesLandscapeQuality managesAndProtectsOrnamentalAnimals lawfulAnimalExchangeAndAllocation protectsListedTreesAndCulturalSites : Bool) : Bool :=
  followsPlantMaintenanceRules && improvesLandscapeQuality && managesAndProtectsOrnamentalAnimals && lawfulAnimalExchangeAndAllocation && protectsListedTreesAndCulturalSites

theorem parkConservationManagementIff (followsPlantMaintenanceRules improvesLandscapeQuality managesAndProtectsOrnamentalAnimals lawfulAnimalExchangeAndAllocation protectsListedTreesAndCulturalSites : Bool) :
    parkConservationManagement followsPlantMaintenanceRules improvesLandscapeQuality managesAndProtectsOrnamentalAnimals lawfulAnimalExchangeAndAllocation protectsListedTreesAndCulturalSites = true ↔ followsPlantMaintenanceRules = true ∧ improvesLandscapeQuality = true ∧ managesAndProtectsOrnamentalAnimals = true ∧ lawfulAnimalExchangeAndAllocation = true ∧ protectsListedTreesAndCulturalSites = true := by
  simp [parkConservationManagement, Bool.and_eq_true, and_assoc]

example : parkConservationManagement true true true true true = true := by decide
example : parkConservationManagement false true true true true = false := by decide
example : parkConservationManagement true false true true true = false := by decide
example : parkConservationManagement true true false true true = false := by decide
example : parkConservationManagement true true true false true = false := by decide
example : parkConservationManagement true true true true false = false := by decide
```

</details>

> 第二十六条　单位和个人在公园内举办大型游乐、展览等活动，应征得公园管理机构和城市园林绿化主管部门及公安等部门的同意，并依法办理有关手续。

[第 26 条 · 公园内举办大型游乐、展览等活动 · 查看 Lean 形式化](重庆市公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园内举办大型游乐、展览等活动。须经公园管理机构、城市园林绿化主管部门和公安等部门同意，并依法办理有关手续 -/
def meetsParkEventRequirements (parkApproval greeningApproval otherRequiredApprovals
    formalitiesCompleted : Bool) : Bool :=
  parkApproval && greeningApproval && otherRequiredApprovals && formalitiesCompleted

theorem approvalsDoNotReplaceParkEventFormalities (formalitiesCompleted : Bool) :
    meetsParkEventRequirements true true true formalitiesCompleted = formalitiesCompleted := by
  simp [meetsParkEventRequirements]

example : meetsParkEventRequirements true true true true = true := by decide
example : meetsParkEventRequirements true false true true = false := by decide
```

</details>

> 第二十八条　除老、幼、病、残者专用的代步车辆外，其他车辆未经公园管理机构许可不得进入公园。

[第 28 条 · 车辆进入公园 · 查看 Lean 形式化](重庆市公园管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆进入公园。老、幼、病、残者专用的代步车辆豁免本条许可要求，其余车辆未经公园管理机构许可不得进入 -/
def barredFromPark (dedicatedMobilityVehicle hasParkPermission : Bool) : Bool :=
  !dedicatedMobilityVehicle && !hasParkPermission

theorem dedicatedMobilityVehicleIsExempt (hasParkPermission : Bool) :
    barredFromPark true hasParkPermission = false := by
  simp [barredFromPark]

example : barredFromPark false false = true := by decide
example : barredFromPark false true = false := by decide
```

</details>

### [重庆市公安机关警务辅助人员条例](https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16)

索引公布日 2021-07-29，施行日 2021-09-01。

> 第一条　为了规范公安机关警务辅助人员管理，保障警务辅助人员依法履职，维护警务辅助人员合法权益，根据有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规范辅警管理并维护辅警合法权益属于规定的立法目的。 -/
def ordinanceObjectives (personnelManagement rightsProtection : Bool) : Bool :=
  personnelManagement && rightsProtection

theorem ordinanceObjectivesRequiresBoth (personnelManagement rightsProtection : Bool)
    (h : ordinanceObjectives personnelManagement rightsProtection = true) : personnelManagement = true ∧ rightsProtection = true := by
  simpa [ordinanceObjectives, Bool.and_eq_true] using h

example : ordinanceObjectives true true = true := by decide
example : ordinanceObjectives true false = false := by decide
```

</details>

> 第二条　本市行政区域内公安机关警务辅助人员的招聘、使用、保障和监督等工作适用本条例。

[第 2 条 · 招聘适用范围 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招聘适用范围。市域内公安机关辅警招聘工作适用本条例。 -/
def recruitmentScope (inMunicipality auxiliaryRecruitment : Bool) : Bool :=
  inMunicipality && auxiliaryRecruitment

theorem recruitmentScopeRequiresBoth (inMunicipality auxiliaryRecruitment : Bool)
    (h : recruitmentScope inMunicipality auxiliaryRecruitment = true) : inMunicipality = true ∧ auxiliaryRecruitment = true := by
  simpa [recruitmentScope, Bool.and_eq_true] using h

example : recruitmentScope true true = true := by decide
example : recruitmentScope true false = false := by decide
```

</details>

> 第三条　本条例所称公安机关警务辅助人员（以下简称辅警），是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
> 辅警分为文职辅警和勤务辅警。
> 治安联防、治安志愿者、护村队、护校队等社会群防群治力量以及在公安机关从事膳食、保卫、保洁等后勤服务工作的人员，不属于辅警。

[第 3 条 · 人员定义的身份要件 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员定义的身份要件。人员经面向社会招聘且不具人民警察身份是该定义的部分要件。 -/
def identityConditions (publicRecruitment notPeoplePolice : Bool) : Bool :=
  publicRecruitment && notPeoplePolice

theorem identityConditionsRequiresBoth (publicRecruitment notPeoplePolice : Bool)
    (h : identityConditions publicRecruitment notPeoplePolice = true) : publicRecruitment = true ∧ notPeoplePolice = true := by
  simpa [identityConditions, Bool.and_eq_true] using h

example : identityConditions true true = true := by decide
example : identityConditions true false = false := by decide
```

</details>

> 第六条　辅警依法履行职责的行为受法律保护，有关单位和个人应当支持和配合。
> 辅警履行职责行为的后果由其所在的公安机关承担。

[第 6 条 · 履职后果归属 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职后果归属。辅警履职行为的后果由所属公安机关承担。 -/
def attributionCompliance (actInOfficialDuties agencyBearsConsequences : Bool) : Bool :=
  !actInOfficialDuties || agencyBearsConsequences

theorem attributionComplianceRequiresAgencyBearsConsequences (agencyBearsConsequences : Bool)
    (h : attributionCompliance true agencyBearsConsequences = true) : agencyBearsConsequences = true := by
  simpa [attributionCompliance] using h

example : attributionCompliance true true = true := by decide
example : attributionCompliance true false = false := by decide
```

</details>

> 第七条　市、区县（自治县）公安机关会同本级机构编制、财政等部门，按照控制总量、提高质量、倾斜基层的原则，结合本地经济社会发展、社会治安情况、实有人口管理等因素，科学测算警力需求，按规定合理核定辅警用人额度，报本级人民政府批准后实施，并报上一级公安机关备案。

[第 7 条 · 额度实施程序 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 额度实施程序。本级政府批准后实施并报上一级公安机关备案。 -/
def quotaProcedure (approvedByLocalGovernment filedWithSuperiorPolice : Bool) : Bool :=
  approvedByLocalGovernment && filedWithSuperiorPolice

theorem quotaProcedureRequiresBoth (approvedByLocalGovernment filedWithSuperiorPolice : Bool)
    (h : quotaProcedure approvedByLocalGovernment filedWithSuperiorPolice = true) : approvedByLocalGovernment = true ∧ filedWithSuperiorPolice = true := by
  simpa [quotaProcedure, Bool.and_eq_true] using h

example : quotaProcedure true true = true := by decide
example : quotaProcedure true false = false := by decide
```

</details>

> 第十一条　招聘辅警应当统一程序，通过公开发布招聘公告、报名、资格审查、笔试、体能测试、面试、体检、考察、公示等环节，择优录取。

[第 11 条 · 公开招聘程序 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开招聘程序。招聘须公开发布公告并进行公示。 -/
def publicationSteps (announcementPublished resultsPublicized : Bool) : Bool :=
  announcementPublished && resultsPublicized

theorem publicationStepsRequiresBoth (announcementPublished resultsPublicized : Bool)
    (h : publicationSteps announcementPublished resultsPublicized = true) : announcementPublished = true ∧ resultsPublicized = true := by
  simpa [publicationSteps, Bool.and_eq_true] using h

example : publicationSteps true true = true := by decide
example : publicationSteps true false = false := by decide
```

</details>

> 第十三条　对录用的辅警，应当按照招聘岗位依法建立劳动关系。

[第 13 条 · 劳动关系 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动关系。录用后依招聘岗位依法建立劳动关系。 -/
def hiringCompliance (auxiliaryHired employmentEstablishedForPost : Bool) : Bool :=
  !auxiliaryHired || employmentEstablishedForPost

theorem hiringComplianceRequiresEmploymentEstablishedForPost (employmentEstablishedForPost : Bool)
    (h : hiringCompliance true employmentEstablishedForPost = true) : employmentEstablishedForPost = true := by
  simpa [hiringCompliance] using h

example : hiringCompliance true true = true := by decide
example : hiringCompliance true false = false := by decide
```

</details>

> 第十四条　根据公安机关的安排，文职辅警可以从事下列警务辅助工作：
> （一）文书助理，档案管理，接线查询，窗口服务，接受申请，信息采集、核对、录入等行政事务性工作；
> （二）心理咨询、医疗、翻译、计算机网络维护、数据分析、软件研发、安全监测、通讯保障、资金分析、非涉密财务管理、实验室分析、现场勘查、检验鉴定、警犬训养、营房建设、新媒体运营维护等技术支持工作；
> （三）除武器、警械外的警用装备的保管维护、仓储管理等警务保障工作；
> （四）按照国家规定可以由文职辅警协助开展的其他工作。

[第 14 条 · 文职档案管理 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文职档案管理。安排文职辅警从事档案管理属于行政辅助事项。 -/
def archiveSupportPermission (civilianAuxiliary assignedByPoliceAgency : Bool) : Bool :=
  civilianAuxiliary && assignedByPoliceAgency

theorem archiveSupportPermissionRequiresBoth (civilianAuxiliary assignedByPoliceAgency : Bool)
    (h : archiveSupportPermission civilianAuxiliary assignedByPoliceAgency = true) : civilianAuxiliary = true ∧ assignedByPoliceAgency = true := by
  simpa [archiveSupportPermission, Bool.and_eq_true] using h

example : archiveSupportPermission true true = true := by decide
example : archiveSupportPermission true false = false := by decide
```

</details>

> 第十五条　根据公安机关及人民警察的安排，勤务辅警可以从事下列警务辅助工作：
> （一）巡逻、值守，预防、制止违法犯罪活动；
> （二）维护案（事）件现场秩序，保护案（事）件现场，救助受伤受困人员；
> （三）疏导交通，告知交通违法信息，指导当事人自行协商处置轻微交通事故；
> （四）开展社会治安防范、交通安全、禁毒、出入境管理、防火等宣传教育；
> （五）按照国家规定可以由勤务辅警协助开展的其他工作。

[第 15 条 · 交通安全宣传教育 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通安全宣传教育。勤务辅警按安排可以开展交通安全宣传教育。 -/
def trafficEducationPermission (dutyAuxiliary assignedByPolice : Bool) : Bool :=
  dutyAuxiliary && assignedByPolice

theorem trafficEducationPermissionRequiresBoth (dutyAuxiliary assignedByPolice : Bool)
    (h : trafficEducationPermission dutyAuxiliary assignedByPolice = true) : dutyAuxiliary = true ∧ assignedByPolice = true := by
  simpa [trafficEducationPermission, Bool.and_eq_true] using h

example : trafficEducationPermission true true = true := by decide
example : trafficEducationPermission true false = false := by decide
```

</details>

> 第十六条　根据公安机关的安排，勤务辅警可以在人民警察带领下协助从事下列工作：
> （一）接报警现场处置、受案登记、接受行政案件证据、治安调解、行政案件有关文书的送达；
> （二）盘查、堵控、监控、看管违法犯罪嫌疑人；
> （三）对行为举止失控的醉酒人员、实施暴力行为的精神障碍患者采取临时保护性措施；
> （四）治安检查、安全监督管理以及公安机关承担的社区治理工作；
> （五）执行交通管制和交通安全检查，纠正交通安全违法行为；
> （六）看守所、拘留所、强制隔离戒毒所、执法办案区等场所的管理勤务；
> （七）维护大型公共活动秩序；
> （八）突发性、群体性事件处置；
> （九）涉案财物管理；
> （十）按照国家规定可以由勤务辅警协助开展的其他工作。

[第 16 条 · 行政案件文书送达 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政案件文书送达。勤务辅警依安排并在人民警察带领下协助送达文书。 -/
def documentServicePermission (agencyAssignment policeOfficerLeadership : Bool) : Bool :=
  agencyAssignment && policeOfficerLeadership

theorem documentServicePermissionRequiresBoth (agencyAssignment policeOfficerLeadership : Bool)
    (h : documentServicePermission agencyAssignment policeOfficerLeadership = true) : agencyAssignment = true ∧ policeOfficerLeadership = true := by
  simpa [documentServicePermission, Bool.and_eq_true] using h

example : documentServicePermission true true = true := by decide
example : documentServicePermission true false = false := by decide
```

</details>

> 第十七条　辅警开展警务辅助工作，应当遵守以下规定：
> （一）着统一制式服装，携带工作证件，因特殊情况应当着便服的除外；
> （二）按照规定进行全程录音录像；
> （三）工作期间记录的视听资料需要作为公安机关办理案件根据的，应当经公安机关审查符合法定要求；
> （四）勤务辅警工作期间遇有危害公共安全、社会秩序和公民人身、财产安全的紧急情况，需要使用必要的约束性勤务装备的，应当在人民警察指挥或者带领下进行；
> （五）国家和本市开展警务辅助工作的其他规定。

[第 17 条 · 视听资料审查 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L183)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 视听资料审查。工作记录作为办案根据前应当经公安机关审查符合法定要求。 -/
def recordUseCompliance (usedAsCaseBasis reviewedForLegalCompliance : Bool) : Bool :=
  !usedAsCaseBasis || reviewedForLegalCompliance

theorem recordUseComplianceRequiresReviewedForLegalCompliance (reviewedForLegalCompliance : Bool)
    (h : recordUseCompliance true reviewedForLegalCompliance = true) : reviewedForLegalCompliance = true := by
  simpa [recordUseCompliance] using h

example : recordUseCompliance true true = true := by decide
example : recordUseCompliance true false = false := by decide
```

</details>

> 第十九条　辅警不得从事下列工作：
> （一）国内安全保卫、技术侦察、反邪教、反恐怖等工作；
> （二）办理涉及国家秘密的事项；
> （三）案件调查取证、出具鉴定报告、交通事故责任认定，执行刑事强制措施，作出行政处理决定，审核案件；
> （四）保管武器、警械；
> （五）法律、法规规定必须由公安机关人民警察从事的工作。
> 辅警不得单独执法或者以个人名义执法。

[第 19 条 · 独立执法限制 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L203)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 独立执法限制。辅警执法活动不得由个人单独实施。 -/
def enforcementCompliance (auxiliaryParticipatesInEnforcement notEnforcingAlone : Bool) : Bool :=
  !auxiliaryParticipatesInEnforcement || notEnforcingAlone

theorem enforcementComplianceRequiresNotEnforcingAlone (notEnforcingAlone : Bool)
    (h : enforcementCompliance true notEnforcingAlone = true) : notEnforcingAlone = true := by
  simpa [enforcementCompliance] using h

example : enforcementCompliance true true = true := by decide
example : enforcementCompliance true false = false := by decide
```

</details>

> 第二十条　辅警依法享有下列权利：
> （一）获得履行职责应当具备的工作条件和劳动安全、卫生保护等职业保障；
> （二）获取劳动报酬，参加社会保险，享受休息休假福利待遇等；
> （三）参加业务技能和理论知识培训；
> （四）对所在公安机关提出意见和建议；
> （五）提出申诉和控告；
> （六）对劳动争议依法申请调解、仲裁或者提起诉讼；
> （七）提出解除劳动关系；
> （八）法律、法规规定和劳动合同约定的其他权利。

[第 20 条 · 劳动争议处理权 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L224)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动争议处理权。辅警有权就劳动争议依法申请仲裁。 -/
def arbitrationRightCompliance (employmentDispute mayRequestArbitration : Bool) : Bool :=
  !employmentDispute || mayRequestArbitration

theorem arbitrationRightComplianceRequiresMayRequestArbitration (mayRequestArbitration : Bool)
    (h : arbitrationRightCompliance true mayRequestArbitration = true) : mayRequestArbitration = true := by
  simpa [arbitrationRightCompliance] using h

example : arbitrationRightCompliance true true = true := by decide
example : arbitrationRightCompliance true false = false := by decide
```

</details>

> 第二十二条　辅警在履行职责过程中，遇有下列情形之一的，应当主动申请回避，当事人或者其法定代理人有权提出回避申请：
> （一）本人是案（事）件的当事人或者当事人的近亲属的；
> （二）本人或者其近亲属与案（事）件有利害关系的；
> （三）本人与案（事）件当事人有其他关系，可能影响公正处理的。
> 前款规定的回避，由辅警所在的公安机关部门负责人或者公安派出所负责人决定。

[第 22 条 · 回避申请 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L247)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 回避申请。辅警本人是当事人时应主动申请回避。 -/
def recusalCompliance (auxiliaryIsParty requestsRecusal : Bool) : Bool :=
  !auxiliaryIsParty || requestsRecusal

theorem recusalComplianceRequiresRequestsRecusal (requestsRecusal : Bool)
    (h : recusalCompliance true requestsRecusal = true) : requestsRecusal = true := by
  simpa [recusalCompliance] using h

example : recusalCompliance true true = true := by decide
example : recusalCompliance true false = false := by decide
```

</details>

> 第二十三条　市、区县（自治县）人民政府应当根据本地区上年度城镇单位就业人员平均工资，结合当地经济社会发展状况及财力水平等因素，科学合理核定辅警的薪酬保障标准，并结合辅警的职业特点和工作实际，核定相应的公用经费保障标准。

[第 23 条 · 薪酬标准核定依据 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L266)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 薪酬标准核定依据。核定保障标准以本地区上年度城镇单位就业人员平均工资为依据之一。 -/
def payStandardCompliance (localPayStandardSet considersPriorYearUrbanWages : Bool) : Bool :=
  !localPayStandardSet || considersPriorYearUrbanWages

theorem payStandardComplianceRequiresConsidersPriorYearUrbanWages (considersPriorYearUrbanWages : Bool)
    (h : payStandardCompliance true considersPriorYearUrbanWages = true) : considersPriorYearUrbanWages = true := by
  simpa [payStandardCompliance] using h

example : payStandardCompliance true true = true := by decide
example : payStandardCompliance true false = false := by decide
```

</details>

> 第二十五条　辅警工资根据其岗位性质、层级管理、从事警务辅助工作年限、考核结果等情况确定，并实行动态调整。
> 辅警从事高危险、有毒有害等特殊岗位工作的，其工资标准应当与所从事的工作相适应。

[第 25 条 · 工资调整 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L281)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工资调整。辅警工资实行动态调整。 -/
def payAdjustmentCompliance (auxiliaryPay dynamicallyAdjusted : Bool) : Bool :=
  !auxiliaryPay || dynamicallyAdjusted

theorem payAdjustmentComplianceRequiresDynamicallyAdjusted (dynamicallyAdjusted : Bool)
    (h : payAdjustmentCompliance true dynamicallyAdjusted = true) : dynamicallyAdjusted = true := by
  simpa [payAdjustmentCompliance] using h

example : payAdjustmentCompliance true true = true := by decide
example : payAdjustmentCompliance true false = false := by decide
```

</details>

> 第二十八条　因公（工）死亡辅警符合烈士评定条件的，依法评定为烈士，其家属依法享受相关待遇。

[第 28 条 · 烈士评定 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L297)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烈士评定。因公死亡且符合评定条件的依法评定。 -/
def martyrAssessmentConditions (diedInOfficialDuty meetsAssessmentRequirements : Bool) : Bool :=
  diedInOfficialDuty && meetsAssessmentRequirements

theorem martyrAssessmentConditionsRequiresBoth (diedInOfficialDuty meetsAssessmentRequirements : Bool)
    (h : martyrAssessmentConditions diedInOfficialDuty meetsAssessmentRequirements = true) : diedInOfficialDuty = true ∧ meetsAssessmentRequirements = true := by
  simpa [martyrAssessmentConditions, Bool.and_eq_true] using h

example : martyrAssessmentConditions true true = true := by decide
example : martyrAssessmentConditions true false = false := by decide
```

</details>

> 第二十九条　公安机关面向特别优秀的辅警招录人民警察的，按照国家有关规定执行。

[第 29 条 · 优秀辅警招录 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L312)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优秀辅警招录。面向特别优秀辅警招录人民警察按国家规定执行。 -/
def recruitmentCompliance (recruitmentFromOutstandingAuxiliaries followsNationalRules : Bool) : Bool :=
  !recruitmentFromOutstandingAuxiliaries || followsNationalRules

theorem recruitmentComplianceRequiresFollowsNationalRules (followsNationalRules : Bool)
    (h : recruitmentCompliance true followsNationalRules = true) : followsNationalRules = true := by
  simpa [recruitmentCompliance] using h

example : recruitmentCompliance true true = true := by decide
example : recruitmentCompliance true false = false := by decide
```

</details>

> 第三十六条　对工作表现突出、有显著成绩和贡献，或者有其他突出事迹的辅警，公安机关按照国家有关规定给予表扬和奖励。

[第 36 条 · 表扬和奖励 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L327)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表扬和奖励。具突出事迹的辅警由公安机关按国家规定给予表扬和奖励。 -/
def recognitionCompliance (outstandingAuxiliary recognizedUnderNationalRules : Bool) : Bool :=
  !outstandingAuxiliary || recognizedUnderNationalRules

theorem recognitionComplianceRequiresRecognizedUnderNationalRules (recognizedUnderNationalRules : Bool)
    (h : recognitionCompliance true recognizedUnderNationalRules = true) : recognizedUnderNationalRules = true := by
  simpa [recognitionCompliance] using h

example : recognitionCompliance true true = true := by decide
example : recognitionCompliance true false = false := by decide
```

</details>

> 第三十七条　辅警具有以下情形之一的，可以依法解除劳动关系：
> （一）在试用期间被证明不符合录用条件的；
> （二）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
> （三）严重违反公安机关管理规定和纪律要求的，或者因为工作失职、不履行职责造成严重后果或者不良影响的；
> （四）具有本条例第十条规定情形的；
> （五）法律、法规规定和合同约定可以解除劳动关系的其他情形。

[第 37 条 · 不胜任工作的解除事由 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L342)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不胜任工作的解除事由。在经过培训或者调整岗位后仍不胜任工作时，可依法解除劳动关系。 -/
def dismissalGround (trainingOrReassignmentCompleted stillUnableToPerform : Bool) : Bool :=
  trainingOrReassignmentCompleted && stillUnableToPerform

theorem dismissalGroundRequiresBoth (trainingOrReassignmentCompleted stillUnableToPerform : Bool)
    (h : dismissalGround trainingOrReassignmentCompleted stillUnableToPerform = true) : trainingOrReassignmentCompleted = true ∧ stillUnableToPerform = true := by
  simpa [dismissalGround, Bool.and_eq_true] using h

example : dismissalGround true true = true := by decide
example : dismissalGround true false = false := by decide
```

</details>

> 第四十二条　公安机关及其工作人员违反有关辅警管理规定的，对直接负责的主管人员和其他直接责任人员，视情节给予组织处理、处分；构成违法犯罪的，依法追究法律责任。

[第 42 条 · 直接责任人员问责 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L362)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员问责。违反辅警管理规定的直接责任人员视情节组织处理或处分。 -/
def accountabilityCompliance (directlyResponsibleForBreach dispositionAccordingToCircumstances : Bool) : Bool :=
  !directlyResponsibleForBreach || dispositionAccordingToCircumstances

theorem accountabilityComplianceRequiresDispositionAccordingToCircumstances (dispositionAccordingToCircumstances : Bool)
    (h : accountabilityCompliance true dispositionAccordingToCircumstances = true) : dispositionAccordingToCircumstances = true := by
  simpa [accountabilityCompliance] using h

example : accountabilityCompliance true true = true := by decide
example : accountabilityCompliance true false = false := by decide
```

</details>

> 第四十三条　本市审判机关、检察机关从事司法警察辅助工作的人员，以及监狱、司法行政戒毒机关警务辅助人员的招聘、管理和保障，可以参照本条例执行。

[第 43 条 · 司法警察辅助人员管理参照 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L377)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法警察辅助人员管理参照。审判机关司法警察辅助人员的管理可参照条例执行。 -/
def analogousManagementCompliance (courtJudicialPoliceAuxiliaryManagement referencePermitted : Bool) : Bool :=
  !courtJudicialPoliceAuxiliaryManagement || referencePermitted

theorem analogousManagementComplianceRequiresReferencePermitted (referencePermitted : Bool)
    (h : analogousManagementCompliance true referencePermitted = true) : referencePermitted = true := by
  simpa [analogousManagementCompliance] using h

example : analogousManagementCompliance true true = true := by decide
example : analogousManagementCompliance true false = false := by decide
```

</details>

> 第四十四条　本条例自2021年9月1日起施行。
> — 2 —
> — 13 —

[第 44 条 · 何时开始施行 · 查看 Lean 形式化](重庆市公安机关警务辅助人员条例.lean#L392)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日整数比较表述原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveOn (date : Nat) : Bool := 20210901 ≤ date

theorem effectiveAtStart : effectiveOn 20210901 = true := by decide

example : effectiveOn 20210901 = true := by decide
example : effectiveOn 20210831 = false := by decide
```

</details>

### [重庆市公路管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十五条　从事公路养护作业的单位应当符合国家规定的资质条件，按照国家和本市规定的技术规范和操作规程实施作业。
> 对乡道、村道实施日常养护，乡（镇）人民政府、街道办事处可以承包给前款规定以外的养护组织和个人。公路管理机构应当对养护组织和个人进行指导、培训。
> 公路养护作业人员应当统一穿着符合相关标准的反光安全标志服，公路养护作业车辆应当喷涂明显反光标志图案。

[第 15 条 · 乡道、村道日常养护的承包例外 · 查看 Lean 形式化](重庆市公路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡道、村道日常养护的承包例外。乡（镇）人民政府、街道办事处可将乡道、村道的日常养护承包给第一款规定以外的养护组织或个人 -/
def mayUseMaintenanceContractingException (authorizedAuthority townshipRoad villageRoad
    routineMaintenance : Bool) : Bool :=
  authorizedAuthority && (townshipRoad || villageRoad) && routineMaintenance

theorem nonRoutineMaintenanceIsOutsideContractingException
    (authorizedAuthority townshipRoad villageRoad : Bool) :
    mayUseMaintenanceContractingException authorizedAuthority townshipRoad villageRoad false
      = false := by
  simp [mayUseMaintenanceContractingException]

example : mayUseMaintenanceContractingException true false true true = true := by decide
example : mayUseMaintenanceContractingException true false false true = false := by decide
```

</details>

> 第三十五条　乡（镇）人民政府、街道办事处可以根据保护公路的需要，在乡道、村道的入口处设置必要的限高、限宽设施，但是，不得影响消防、卫生急救、抢险救灾等应急通行需要。

[第 35 条 · 乡道、村道入口限高或限宽设施 · 查看 Lean 形式化](重庆市公路管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡道、村道入口限高或限宽设施。乡（镇）人民政府、街道办事处可为保护公路在乡道、村道入口设置必要设施，但不得影响应急通行 -/
def mayInstallRoadRestriction (authorizedAuthority townshipEntrance villageEntrance
    necessaryForProtection affectsEmergencyAccess : Bool) : Bool :=
  authorizedAuthority && (townshipEntrance || villageEntrance) && necessaryForProtection &&
    !affectsEmergencyAccess

theorem emergencyAccessBarsRoadRestriction
    (authorizedAuthority townshipEntrance villageEntrance necessaryForProtection : Bool) :
    mayInstallRoadRestriction authorizedAuthority townshipEntrance villageEntrance
      necessaryForProtection true = false := by
  simp [mayInstallRoadRestriction]

example : mayInstallRoadRestriction true false true true false = true := by decide
example : mayInstallRoadRestriction true true false false false = false := by decide
```

</details>

### [重庆市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57)

2022年12月14日通过，2026年7月30日修正，修正决定自2026年8月15日起施行。

> 第十六条　重点管理区内养犬人、一般管理区内单位养犬人，在申请养犬登记前应当按照规定通过电子标识植入或者生物技术识别等方式进行犬只个体识别。
> 犬只个体识别的具体办法由市公安机关另行制定。

[第 16 条 · 第一款 · 查看 Lean 形式化](重庆市养犬管理条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第一款。管理区已由外部确定，养犬人拟申请养犬登记。
只判断本条列出的主体范围，不据此推断其他人的登记或免疫义务。 -/
inductive Zone where
  | key
  | general
  deriving DecidableEq

def needsIdentification (zone : Zone) (isUnit : Bool) : Prop :=
  zone = .key ∨ (zone = .general ∧ isUnit = true)

theorem identityScope (zone : Zone) (isUnit : Bool) :
    ¬ needsIdentification zone isUnit ↔ zone = .general ∧ isUnit = false := by
  cases zone <;> cases isUnit <;> simp [needsIdentification]

example : needsIdentification .key false := Or.inl rfl
```

</details>

> 第二十六条　养犬人和管理人不得有下列行为：
> （一）携犬进入机关、医院、学校、幼儿园、托育机构、疗养院、少年儿童活动场所、候车（机、船）室、娱乐场所、体育场馆、博物馆、文物保护单位、宗教场所、图书馆、影剧院以及设有禁止携犬进入标识的宾馆、餐饮场所、商场、公园、风景名胜区等公共场所；
> （二）携犬乘坐除小型出租汽车以外的公共交通工具，或者未征得驾驶员、同车其他乘客同意携犬乘坐小型出租汽车；
> （三）放任、驱使犬只恐吓、攻击他人或者损毁他人财物；
> （四）将一般管理区饲养的烈性犬、攻击性犬带入重点管理区；
> （五）饲养有严重伤人记录的犬只；
> （六）重点管理区携犬出户不系犬绳或者不佩戴犬牌，所系犬绳长度超过1.5米；
> （七）饲养烈性犬、攻击性犬、大型犬，未进行栓养、圈养，或者未在显著位置张贴警示标牌；
> （八）携烈性犬、攻击性犬、大型犬出户未采取装入犬笼或者加戴嘴套的防护措施；
> （九）遗弃饲养犬只；
> （十）占用公共区域饲养犬只；
> （十一）在住宅区内违法从事犬只养殖、出售、诊疗、寄养、培训、理容、收留等活动，扰乱公共秩序；
> （十二）放任犬吠干扰他人正常生活；
> （十三）犬只在公共场所产生的粪便不立即清除，影响市容环境卫生。
> 养犬人、管理人有前款第一项至第十二项行为的，任何单位和个人可以向公安机关投诉、举报；有前款第十三项行为的，可以向城市管理部门投诉、举报。公安机关、城市管理部门应当依法及时处理。

[第 26 条 · 第一款第六项 · 查看 Lean 形式化](重庆市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条第一款第六项。假定是本条例调整的养犬人或管理人携犬出户。
none 为未系绳，some cm 为精确整厘米绳长，不对非整厘米实测值向下取整。
本项三个禁止情形分别为未系绳、未佩牌、所系犬绳过长。 -/
def violation (zone : Zone) (tag : Bool) (leash : Option Nat) : Prop :=
  zone = .key ∧ (leash = none ∨ tag = false ∨ ∃ cm, leash = some cm ∧ 150 < cm)

theorem leashAndTag (tag : Bool) (leash : Option Nat) :
    ¬ violation .key tag leash ↔ tag = true ∧ ∃ cm, leash = some cm ∧ cm ≤ 150 := by
  cases tag <;> cases leash <;> simp [violation]

example : ¬ violation .key true (some 150) := by simp [violation]
example : violation .key false (some 150) := by simp [violation]
example : violation .key true (some 151) := by simp [violation]
```

</details>

> 第三十六条　犬只收容留检场所的无主犬只，经检疫合格的，可以由符合养犬条件的养犬人领养，但不得领养其曾经放弃饲养或者被没收的犬只。

[第 36 条 · 收容犬领养限制 · 查看 Lean 形式化](重庆市养犬管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收容犬领养限制。检疫合格无主犬可由合格养犬人领养，曾放弃饲养或被没收的原犬不得领养。 -/
def shelterDogAdoptable (ownerless quarantinedEligible eligibleAdopter previouslyAbandoned previouslyConfiscated : Bool) : Bool :=
  ownerless && quarantinedEligible && eligibleAdopter && !previouslyAbandoned && !previouslyConfiscated
theorem shelterDogAdoptionIff (previouslyAbandoned previouslyConfiscated : Bool) :
    shelterDogAdoptable true true true previouslyAbandoned previouslyConfiscated = true ↔
    previouslyAbandoned = false ∧ previouslyConfiscated = false := by
  cases previouslyAbandoned <;> cases previouslyConfiscated <;> decide
example : shelterDogAdoptable true true true false false = true := by decide
example : shelterDogAdoptable true true true false true = false := by decide
```

</details>

### [重庆市军事设施保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43)

索引公布日 2026-05-27，施行日 2026-08-01。

> 第一条　为了保护军事设施安全，保障军事设施使用效能和军事活动的正常进行，加强国防现代化建设，根据《中华人民共和国军事设施保护法》等法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 制定依据 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。依据军事设施保护法等法律行政法规并结合本市实际。 -/
def ordinanceBasis (statutoryBasis localCircumstances : Bool) : Bool :=
  statutoryBasis && localCircumstances

theorem ordinanceBasisRequiresBoth (statutoryBasis localCircumstances : Bool)
    (h : ordinanceBasis statutoryBasis localCircumstances = true) : statutoryBasis = true ∧ localCircumstances = true := by
  simpa [ordinanceBasis, Bool.and_eq_true] using h

example : ordinanceBasis true true = true := by decide
example : ordinanceBasis true false = false := by decide
```

</details>

> 第三条　军事设施保护工作坚持中国共产党的领导，贯彻总体国家安全观，实行分类保护、确保重点的方针，遵循全民保护、军地共管的原则，统筹兼顾经济建设、社会发展和军事设施保护，促进经济社会发展和军事设施保护协调发展。

[第 3 条 · 发展协调原则 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展协调原则。有关工作统筹经济建设、社会发展与设施保护。 -/
def developmentCoordination (protectionWork coordinatesEconomicAndSocialDevelopment : Bool) : Bool :=
  !protectionWork || coordinatesEconomicAndSocialDevelopment

theorem developmentCoordinationRequiresCoordinatesEconomicAndSocialDevelopment (coordinatesEconomicAndSocialDevelopment : Bool)
    (h : developmentCoordination true coordinatesEconomicAndSocialDevelopment = true) : coordinatesEconomicAndSocialDevelopment = true := by
  simpa [developmentCoordination] using h

example : developmentCoordination true true = true := by decide
example : developmentCoordination true false = false := by decide
```

</details>

> 第四条　市、区县（自治县）人民政府应当加强本行政区域内的军事设施保护工作，会同有关军事机关建立军地军事设施保护协调机制，监督、检查军事设施保护工作，协调解决军事设施保护工作中的问题。
> 军事设施所在地的乡镇人民政府、街道办事处应当配合有关军事机关做好军事设施保护工作。
> 村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好军事设施保护工作。

[第 4 条 · 居民委员会协助职责 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会协助职责。居民委员会应协助乡镇政府、街道办事处。 -/
def residentCommitteeCompliance (coveredNeighborhoodWork assistsLocalAuthorities : Bool) : Bool :=
  !coveredNeighborhoodWork || assistsLocalAuthorities

theorem residentCommitteeComplianceRequiresAssistsLocalAuthorities (assistsLocalAuthorities : Bool)
    (h : residentCommitteeCompliance true assistsLocalAuthorities = true) : assistsLocalAuthorities = true := by
  simpa [residentCommitteeCompliance] using h

example : residentCommitteeCompliance true true = true := by decide
example : residentCommitteeCompliance true false = false := by decide
```

</details>

> 第五条　市、区县（自治县）国防动员委员会负责组织、指导和协调本行政区域内的军事设施保护工作。国防动员主管部门和同级军事机关动员部门组成的国防动员委员会办事机构负责日常工作。
> 国防动员主管部门牵头负责地方军事设施保护工作。
> 发展改革、经济信息、公安、财政、规划自然资源、生态环境、城市管理、应急管理、住房城乡建设、交通运输、水利、农业农村、商务、保密、国家安全、海事、通信管理、民航监管等部门和单位依法在各自职责范围内做好军事设施保护工作。

[第 5 条 · 办事机构日常工作 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办事机构日常工作。国防动员委员会办事机构负责日常工作。 -/
def officeCompliance (routineCommitteeWork handledByCommitteeOffice : Bool) : Bool :=
  !routineCommitteeWork || handledByCommitteeOffice

theorem officeComplianceRequiresHandledByCommitteeOffice (handledByCommitteeOffice : Bool)
    (h : officeCompliance true handledByCommitteeOffice = true) : handledByCommitteeOffice = true := by
  simpa [officeCompliance] using h

example : officeCompliance true true = true := by decide
example : officeCompliance true false = false := by decide
```

</details>

> 第六条　有关军事机关应当按照规定的权限和程序，通过军事设施所在地国防动员委员会办事机构，提出军事设施保护需求，市、区县（自治县）人民政府应当会同有关军事机关制定具体保护措施并予以落实。

[第 6 条 · 提出需求的渠道 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提出需求的渠道。有关军事机关通过所在地国防动员委员会办事机构提出需求。 -/
def requestProcedureCompliance (protectionRequestRaised routedThroughLocalCommitteeOffice : Bool) : Bool :=
  !protectionRequestRaised || routedThroughLocalCommitteeOffice

theorem requestProcedureComplianceRequiresRoutedThroughLocalCommitteeOffice (routedThroughLocalCommitteeOffice : Bool)
    (h : requestProcedureCompliance true routedThroughLocalCommitteeOffice = true) : routedThroughLocalCommitteeOffice = true := by
  simpa [requestProcedureCompliance] using h

example : requestProcedureCompliance true true = true := by decide
example : requestProcedureCompliance true false = false := by decide
```

</details>

> 第七条　任何组织和个人都有保护军事设施的义务。
> 禁止任何组织或者个人破坏、危害军事设施。
> 任何组织或者个人对破坏、危害军事设施的行为都有权向当地人民政府，公安、国家安全、国防动员等部门，或者军事设施管理单位检举、控告。

[第 7 条 · 检举控告权 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检举控告权。组织或个人有权向当地政府检举危害军事设施行为。 -/
def reportingCompliance (coveredViolation mayReportToLocalGovernment : Bool) : Bool :=
  !coveredViolation || mayReportToLocalGovernment

theorem reportingComplianceRequiresMayReportToLocalGovernment (mayReportToLocalGovernment : Bool)
    (h : reportingCompliance true mayReportToLocalGovernment = true) : mayReportToLocalGovernment = true := by
  simpa [reportingCompliance] using h

example : reportingCompliance true true = true := by decide
example : reportingCompliance true false = false := by decide
```

</details>

> 第九条　本市对在军事设施保护工作中作出突出贡献的组织和个人，按照有关规定给予表彰和奖励。

[第 9 条 · 表彰奖励 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。作出突出贡献的组织和个人按有关规定给予表彰奖励。 -/
def awardCompliance (outstandingContribution recognizedUnderRules : Bool) : Bool :=
  !outstandingContribution || recognizedUnderRules

theorem awardComplianceRequiresRecognizedUnderRules (recognizedUnderRules : Bool)
    (h : awardCompliance true recognizedUnderRules = true) : recognizedUnderRules = true := by
  simpa [awardCompliance] using h

example : awardCompliance true true = true := by decide
example : awardCompliance true false = false := by decide
```

</details>

> 第十条　本市应当依法划定或者调整陆地和水域军事禁区、军事管理区、军事禁区外围安全控制范围、作战工程安全保护范围，以及临时军事禁区、临时军事管理区等军事设施保护区域。
> 陆地和水域的军事禁区、军事管理区、军事禁区外围安全控制范围、作战工程安全保护范围，以及临时军事禁区、临时军事管理区等军事设施保护区域的划定或者调整方案，由国防动员委员会办事机构会同发展改革、经济信息、规划自然资源、生态环境、住房城乡建设、城市管理、交通运输、水利、农业农村、海事等部门以及有关军事机关共同拟定，并按照国家有关规定报批。
> 军事设施保护区域划定成果或者调整结果应当按照程序纳入国土空间规划。

[第 10 条 · 纳入国土空间规划 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纳入国土空间规划。区域划定成果或调整结果按程序纳入国土空间规划。 -/
def spatialPlanningCompliance (boundaryDecisionCompleted incorporatedInSpatialPlan : Bool) : Bool :=
  !boundaryDecisionCompleted || incorporatedInSpatialPlan

theorem spatialPlanningComplianceRequiresIncorporatedInSpatialPlan (incorporatedInSpatialPlan : Bool)
    (h : spatialPlanningCompliance true incorporatedInSpatialPlan = true) : incorporatedInSpatialPlan = true := by
  simpa [spatialPlanningCompliance] using h

example : spatialPlanningCompliance true true = true := by decide
example : spatialPlanningCompliance true false = false := by decide
```

</details>

> 第十二条　军事设施因军事任务调整、周边环境变化和自然损毁等原因，失去使用效能，且无需恢复重建的，军事设施管理单位应当按照国家规定报经批准后，及时予以拆除或者改作民用。

[第 12 条 · 拆除或改作民用报批 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除或改作民用报批。失去使用效能且无需恢复重建的设施拆除或改作民用以前报经批准。 -/
def conversionCompliance (coveredRemovalOrConversion approvedUnderNationalRules : Bool) : Bool :=
  !coveredRemovalOrConversion || approvedUnderNationalRules

theorem conversionComplianceRequiresApprovedUnderNationalRules (approvedUnderNationalRules : Bool)
    (h : conversionCompliance true approvedUnderNationalRules = true) : approvedUnderNationalRules = true := by
  simpa [conversionCompliance] using h

example : conversionCompliance true true = true := by decide
example : conversionCompliance true false = false := by decide
```

</details>

> 第十三条　有下列情形之一的，市、区县（自治县）人民政府有关部门应当按照规定通过同级国防动员委员会办事机构书面征求有关军事机关的意见：
> （一）编制国民经济和社会发展规划、国土空间规划等规划；
> （二）毗邻军事设施安排改变地形或者水文环境、影响电磁环境、驻留境外人员、安装探测监控设施、开发地下空间、开辟旅游景点、实施爆破作业等可能影响军事设施安全保密和使用效能的建设项目；
> （三）在军用机场净空保护区域内建设高大建筑物、构筑物等可能影响军事设施安全保密和使用效能的建设项目；
> （四）承办口岸开放申报、涉外科考、涉外勘探、外国人到非开放区活动，对外提供频管、测绘、导航、气象、水文等管制信息和涉及军事设施影像资料；
> （五）其他可能影响军事设施保护的情形。
> 有前款第二项、第三项情形的，必要时，可以由市、区县（自治县）人民政府会同有关部门、有关军事机关对建设项目进行评估。

[第 13 条 · 编制规划征求意见 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 编制规划征求意见。编制所列规划时通过同级办事机构书面征求有关军事机关意见。 -/
def planningConsultationCompliance (coveredPlanPrepared writtenConsultationThroughCommitteeOffice : Bool) : Bool :=
  !coveredPlanPrepared || writtenConsultationThroughCommitteeOffice

theorem planningConsultationComplianceRequiresWrittenConsultationThroughCommitteeOffice (writtenConsultationThroughCommitteeOffice : Bool)
    (h : planningConsultationCompliance true writtenConsultationThroughCommitteeOffice = true) : writtenConsultationThroughCommitteeOffice = true := by
  simpa [planningConsultationCompliance] using h

example : planningConsultationCompliance true true = true := by decide
example : planningConsultationCompliance true false = false := by decide
```

</details>

> 第十四条　市、区县（自治县）人民政府有关部门审批本条例第十三条第一款第二项、第三项规定的建设项目时，应当审查征求军事机关意见情况；对未按照规定征求军事机关意见的，应当要求补充征求意见。军事机关提出意见的，应当采取有效措施进行调整。建设项目内容在审批过程中发生的改变可能影响军事设施保护的，应当再次征求军事机关意见。

[第 14 条 · 补充征求意见 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补充征求意见。审批该条所指项目时发现未按规定征求意见的，要求补充征求。 -/
def supplementCompliance (requiredConsultationMissing supplementaryConsultationRequested : Bool) : Bool :=
  !requiredConsultationMissing || supplementaryConsultationRequested

theorem supplementComplianceRequiresSupplementaryConsultationRequested (supplementaryConsultationRequested : Bool)
    (h : supplementCompliance true supplementaryConsultationRequested = true) : supplementaryConsultationRequested = true := by
  simpa [supplementCompliance] using h

example : supplementCompliance true true = true := by decide
example : supplementCompliance true false = false := by decide
```

</details>

> 第十五条　禁止在军事禁区外围安全控制范围内从事爆破、射击、烧窑、烧荒等危害军事设施安全保密和使用效能的活动。
> 在军事禁区外围安全控制范围内从事探矿、采矿、采石、挖砂、采伐林木、设立通信设施等活动和项目建设时，不得危害军事设施安全保密和使用效能。

[第 15 条 · 外围安全区域禁限范围节选 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L247)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外围安全区域禁限范围节选。进入法定外围安全控制范围的项目不得危及安全、保密和使用效能。仅核对行政约束。 -/
def militaryPeripheralActivityRestriction (withinLegallyDesignatedPeripheralArea coveredActivityOrProject wouldEndangerProtectedInterest : Bool) : Bool :=
  withinLegallyDesignatedPeripheralArea && coveredActivityOrProject && wouldEndangerProtectedInterest

theorem militaryPeripheralActivityRestrictionIff (withinLegallyDesignatedPeripheralArea coveredActivityOrProject wouldEndangerProtectedInterest : Bool) :
    militaryPeripheralActivityRestriction withinLegallyDesignatedPeripheralArea coveredActivityOrProject wouldEndangerProtectedInterest = true ↔ withinLegallyDesignatedPeripheralArea = true ∧ coveredActivityOrProject = true ∧ wouldEndangerProtectedInterest = true := by
  simp [militaryPeripheralActivityRestriction, Bool.and_eq_true, and_assoc]

example : militaryPeripheralActivityRestriction true true true = true := by decide
example : militaryPeripheralActivityRestriction false true true = false := by decide
example : militaryPeripheralActivityRestriction true false true = false := by decide
example : militaryPeripheralActivityRestriction true true false = false := by decide
```

</details>

> 第十八条　在军用机场净空保护区域内，禁止从事下列活动：
> （一）修建超出机场净空标准的建筑物、构筑物或者其他设施；
> （二）修建影响飞行安全的靶场、爆炸物仓库以及影响机场通信、导航的建筑物或者设施；
> （三）设置影响飞行安全和机场助航设施使用效能的灯光、标识或者物体；
> （四）放飞影响飞行安全的鸟类动物；
> （五）升放影响飞行安全和机场助航设施使用效能的风筝、孔明灯、气球、三角翼、滑翔伞、动力伞、热气球、无人驾驶航空器等；
> （六）排放影响飞行安全和机场助航设施使用效能的烟雾、粉尘、火焰、废气等；
> （七）种植影响飞行安全和机场助航设施使用效能的植物；
> （八）进行影响飞行安全和机场助航设施使用效能的爆破作业；
> （九）其他影响飞行安全和机场助航设施使用效能的活动。

[第 18 条 · 净空保护行政范围节选 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L265)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 净空保护行政范围节选。在法定净空保护范围内，影响飞行安全的建设活动及违反净空标准的建筑纳入禁止。仅核对管辖和法律条件。 -/
def protectedAirspaceDevelopmentBan (withinLawfulProtectedAirspace coveredConstruction violatesClearanceOrAffectsFlightSafety : Bool) : Bool :=
  withinLawfulProtectedAirspace && coveredConstruction && violatesClearanceOrAffectsFlightSafety

theorem protectedAirspaceDevelopmentBanIff (withinLawfulProtectedAirspace coveredConstruction violatesClearanceOrAffectsFlightSafety : Bool) :
    protectedAirspaceDevelopmentBan withinLawfulProtectedAirspace coveredConstruction violatesClearanceOrAffectsFlightSafety = true ↔ withinLawfulProtectedAirspace = true ∧ coveredConstruction = true ∧ violatesClearanceOrAffectsFlightSafety = true := by
  simp [protectedAirspaceDevelopmentBan, Bool.and_eq_true, and_assoc]

example : protectedAirspaceDevelopmentBan true true true = true := by decide
example : protectedAirspaceDevelopmentBan false true true = false := by decide
example : protectedAirspaceDevelopmentBan true false true = false := by decide
example : protectedAirspaceDevelopmentBan true true false = false := by decide
```

</details>

> 第二十四条　违反本条例规定，在军用机场净空保护区域内从事影响飞行安全和机场助航设施使用效能活动的，由当地乡镇人民政府、街道办事处采取有效措施予以制止；不听制止的，由公安机关依法给予治安管理处罚。

[第 24 条 · 不听制止的处罚程序 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不听制止的处罚程序。违反该条规定且不听制止的由公安机关依法给予治安管理处罚。 -/
def penaltyProcedureCompliance (coveredViolationContinuesAfterIntervention publicOrderPenaltyByPolice : Bool) : Bool :=
  !coveredViolationContinuesAfterIntervention || publicOrderPenaltyByPolice

theorem penaltyProcedureComplianceRequiresPublicOrderPenaltyByPolice (publicOrderPenaltyByPolice : Bool)
    (h : penaltyProcedureCompliance true publicOrderPenaltyByPolice = true) : publicOrderPenaltyByPolice = true := by
  simpa [penaltyProcedureCompliance] using h

example : penaltyProcedureCompliance true true = true := by decide
example : penaltyProcedureCompliance true false = false := by decide
```

</details>

> 第二十五条　违反本条例规定，有下列行为之一的，军事设施管理单位应当予以制止；不听制止的，由公安机关依法给予治安管理处罚：
> （一）擅自设置、移动军事禁区、军事管理区、军事禁区外围安全控制范围等军事设施保护区域的标志牌、安全警戒标志、界线标志、路由标石等警示标志或者障碍物的；
> （二）擅自利用军事设施或者利用军事禁区、军事管理区的围墙、铁丝网、障碍物等围界设施搭建民用设施的。

[第 25 条 · 不听制止的处罚程序 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L205)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不听制止的处罚程序。实施本条所列违规行为且不听制止的由公安机关依法给予治安管理处罚。 -/
def penaltyAfterInterventionCompliance (listedViolationContinuesAfterIntervention publicOrderPenaltyByPolice : Bool) : Bool :=
  !listedViolationContinuesAfterIntervention || publicOrderPenaltyByPolice

theorem penaltyAfterInterventionComplianceRequiresPublicOrderPenaltyByPolice (publicOrderPenaltyByPolice : Bool)
    (h : penaltyAfterInterventionCompliance true publicOrderPenaltyByPolice = true) : publicOrderPenaltyByPolice = true := by
  simpa [penaltyAfterInterventionCompliance] using h

example : penaltyAfterInterventionCompliance true true = true := by decide
example : penaltyAfterInterventionCompliance true false = false := by decide
```

</details>

> 第二十六条　国家工作人员在军事设施保护工作中有玩忽职守、滥用职权、徇私舞弊等行为的，依法给予处分；构成犯罪的，依法追究刑事责任。

[第 26 条 · 构成犯罪的责任 · 查看 Lean 形式化](重庆市军事设施保护条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 构成犯罪的责任。国家工作人员所列失职等行为构成犯罪时依法追究刑事责任。 -/
def criminalLiabilityCompliance (staffMisconductConstitutesCrime criminalLiabilityPursued : Bool) : Bool :=
  !staffMisconductConstitutesCrime || criminalLiabilityPursued

theorem criminalLiabilityComplianceRequiresCriminalLiabilityPursued (criminalLiabilityPursued : Bool)
    (h : criminalLiabilityCompliance true criminalLiabilityPursued = true) : criminalLiabilityPursued = true := by
  simpa [criminalLiabilityCompliance] using h

example : criminalLiabilityCompliance true true = true := by decide
example : criminalLiabilityCompliance true false = false := by decide
```

</details>

### [重庆市农村初级卫生保健条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9)

索引公布日 1998-08-01。

> 第四条　各级人民政府应当将农村初级卫生保健工作纳入国民经济和社会发展计划，组织有关单位共同完成农村初级卫生保健任务。
> 县级以上人民政府卫生行政部门负责本行政区域农村初级卫生保健的组织实施和监督检查工作，其他有关部门负责本部门职责范围内的农村初级卫生保健工作。

[第 4 条 · 政府计划与组织职责 · 查看 Lean 形式化](重庆市农村初级卫生保健条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府计划与组织职责。将初级卫生保健工作纳入发展计划并组织有关单位共同完成任务 -/
def governmentPlanning (inPlan organized : Bool) : Bool :=
  inPlan && organized

theorem governmentPlanningRequiresBoth (inPlan organized : Bool)
    (h : governmentPlanning inPlan organized = true) :
    inPlan = true ∧ organized = true := by
  simpa [governmentPlanning] using h

example : governmentPlanning true true = true := by decide
example : governmentPlanning true false = false := by decide
```

</details>

> 第九条　健全完善县、乡、村三级医疗预防保健网。按国家有关规定设立的农村医疗卫生保健机构应承担农村初级卫生保健的服务任务。
> 区县（自治县）人民政府应当将农村医疗卫生机构的基本建设纳入当地城乡建设总体规划。全市防疫站、妇幼保健所、乡（镇）卫生院应达到国家和市卫生行政部门规定的有关标准。
> 乡级医疗卫生机构的基本建设所需经费由乡级财政列入预算。市和区县（自治县）人民政府应当安排专项资金，用于补助农村医疗卫生机构的基本建设。

[第 9 条 · 乡级基本建设预算及两级专项资金 · 查看 Lean 形式化](重庆市农村初级卫生保健条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡级基本建设预算及两级专项资金。乡级财政列预算，市和区县政府分别安排专项资金补助农村医疗卫生机构基本建设 -/
def constructionFunding (townBudget cityFund countyFund : Bool) : Bool :=
  townBudget && cityFund && countyFund

theorem constructionFundingRequiresAllLevels (townBudget cityFund countyFund : Bool) :
    constructionFunding townBudget cityFund countyFund = true ↔
      townBudget = true ∧ cityFund = true ∧ countyFund = true := by
  cases townBudget <;> cases cityFund <;> cases countyFund <;> decide

example : constructionFunding true true true = true := by decide
example : constructionFunding true true false = false := by decide
```

</details>

> 第二十四条　有关部门不履行本条例规定的职责，由上级主管机关或所在地人民政府责令其改正，拒不改正的，对其主管人员和直接责任人员分别追究行政责任；构成犯罪的，依法追究刑事责任。

[第 24 条 · 不履职的责令改正与拒不改正的行政追责 · 查看 Lean 形式化](重庆市农村初级卫生保健条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不履职的责令改正与拒不改正的行政追责。有关部门不履行法定职责时责令改正，拒不改正时追究主管人员和直接责任人员的行政责任 -/
def orderCorrection (failedDuty : Bool) : Bool := failedDuty

def administrativeAccountability (failedDuty refusedCorrection : Bool) : Bool :=
  failedDuty && refusedCorrection

theorem correctionWithoutRefusal :
    orderCorrection true = true ∧ administrativeAccountability true false = false := by
  decide

example : administrativeAccountability true true = true := by decide
example : administrativeAccountability true false = false := by decide
```

</details>

### [重庆市动物防疫条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669)

索引公布日 2023-09-27，施行日 2024-01-01。

> 第一条　为了加强对动物防疫活动的管理，预防、控制、净化、消灭动物疫病，促进养殖业高质量发展，防控人畜共患传染病，保障公共卫生安全和人体健康，根据《中华人民共和国动物防疫法》《重大动物疫情应急条例》等法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法依据与目的 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法依据与目的。选取制定条例时结合本市实际及维护公共卫生和人体健康的目的 -/
def animalHealthLegislativeBasis (lawBasis localContext healthPurpose : Bool) : Bool :=
  lawBasis && localContext && healthPurpose

theorem animalHealthLegislativeBasisRequiresHealthpurpose (healthPurpose : Bool) :
    animalHealthLegislativeBasis true true healthPurpose = healthPurpose := by
  cases healthPurpose <;> rfl

example : animalHealthLegislativeBasis true true true = true := by decide
example : animalHealthLegislativeBasis true true false = false := by decide
```

</details>

> 第二条　本市行政区域的动物防疫及其监督管理活动，适用本条例。
> 进出境动物、动物产品的检疫，依照有关进出境动物检疫法律、行政法规的规定执行。

[第 2 条 · 地域与事项范围 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与事项范围。本市区域内防疫及其监督管理适用本条例，进出境检疫依照专门规范执行 -/
def localAnimalHealthScope (inMunicipality regulatedActivity domesticMatter : Bool) : Bool :=
  inMunicipality && regulatedActivity && domesticMatter

theorem localAnimalHealthScopeRequiresDomesticmatter (domesticMatter : Bool) :
    localAnimalHealthScope true true domesticMatter = domesticMatter := by
  cases domesticMatter <;> rfl

example : localAnimalHealthScope true true true = true := by decide
example : localAnimalHealthScope true true false = false := by decide
```

</details>

> 第三条　市、区县（自治县）人民政府统一领导本行政区域的动物防疫工作，将动物防疫工作纳入本级国民经济和社会发展规划，制定并组织实施动物疫病防治规划，加强动物防疫队伍和基础设施建设，建立健全动物防疫体系。
> 乡镇人民政府和街道办事处组织群众做好本辖区的动物疫病预防与控制工作，村民委员会、居民委员会予以协助。

[第 3 条 · 政府工作规划 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府工作规划。市、区县政府统一领导，并纳入本级发展规划、制定组织实施防治规划 -/
def localAnimalHealthPlan (governmentLead developmentPlan implementationPlan : Bool) : Bool :=
  governmentLead && developmentPlan && implementationPlan

theorem localAnimalHealthPlanRequiresImplementationplan (implementationPlan : Bool) :
    localAnimalHealthPlan true true implementationPlan = implementationPlan := by
  cases implementationPlan <;> rfl

example : localAnimalHealthPlan true true true = true := by decide
example : localAnimalHealthPlan true true false = false := by decide
```

</details>

> 第四条　市、区县（自治县）人民政府农业农村主管部门主管本行政区域的动物防疫工作。
> 发展改革、公安、财政、规划自然资源、生态环境、城市管理、交通、商务、文化旅游、卫生健康、应急管理、市场监管、数据、林业、海关、邮政管理等部门和单位在各自职责范围内做好动物防疫工作。

[第 4 条 · 主管部门职责 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门职责。市、区县农业农村主管部门主管本辖区动物防疫工作 -/
def animalHealthAuthority (agricultureDepartment localJurisdiction : Bool) : Bool :=
  agricultureDepartment && localJurisdiction

theorem animalHealthAuthorityRequiresLocaljurisdiction (localJurisdiction : Bool) :
    animalHealthAuthority true localJurisdiction = localJurisdiction := by
  cases localJurisdiction <;> rfl

example : animalHealthAuthority true true = true := by decide
example : animalHealthAuthority true false = false := by decide
```

</details>

> 第五条　市、区县（自治县）人民政府动物卫生监督机构负责动物、动物产品的检疫工作。
> 市、区县（自治县）人民政府动物疫病预防控制机构承担动物疫病的监测、检测、诊断、流行病学调查、疫情报告以及其他预防、控制等技术工作；承担动物疫病净化、消灭的技术工作。
> 乡镇、街道承担动物疫病防控职责的机构，负责辖区内动物产地检疫、动物疫病监测报告以及动物免疫、病死动物无害化处理的指导、监督等相关工作。

[第 5 条 · 检疫职责分配 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫职责分配。市、区县动物卫生监督机构负责动物和动物产品的检疫工作 -/
def animalQuarantineAssignment (healthSupervisionOffice animalOrProductQuarantine : Bool) : Bool :=
  healthSupervisionOffice && animalOrProductQuarantine

theorem animalQuarantineAssignmentRequiresAnimalorproductquarantine (animalOrProductQuarantine : Bool) :
    animalQuarantineAssignment true animalOrProductQuarantine = animalOrProductQuarantine := by
  cases animalOrProductQuarantine <;> rfl

example : animalQuarantineAssignment true true = true := by decide
example : animalQuarantineAssignment true false = false := by decide
```

</details>

> 第六条　从事动物饲养、屠宰、经营、隔离、运输、诊疗以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当依法做好免疫、消毒、检测、隔离、净化、消灭、无害化处理等动物防疫工作，承担动物防疫相关责任。

[第 6 条 · 主体合规责任 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主体合规责任。从事所列活动的单位和个人依法履行动物防疫责任 -/
def animalOperatorDuty (listedActivity organizationOrIndividual : Bool) : Bool :=
  listedActivity && organizationOrIndividual

theorem animalOperatorDutyRequiresOrganizationorindividual (organizationOrIndividual : Bool) :
    animalOperatorDuty true organizationOrIndividual = organizationOrIndividual := by
  cases organizationOrIndividual <;> rfl

example : animalOperatorDuty true true = true := by decide
example : animalOperatorDuty true false = false := by decide
```

</details>

> 第七条　本市加强成渝地区双城经济圈以及与其他省、自治区、直辖市的动物防疫工作协作，建立健全动物疫病预防与控制、动物检验与检疫、动物防疫执法与监督管理等方面的合作机制，推进信息交流、资源共享、联防联控。
> 各区县（自治县）应当加强动物防疫工作协同，实现信息交流、资源共享、联防联控、执法协作，保障区域公共卫生安全。

[第 7 条 · 区县协作 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区县协作。区县间动物防疫协作包括信息交流、资源共享、联防联控及执法协作 -/
def districtAnimalHealthCooperation (informationSharing resourceSharing jointPrevention enforcementCoordination : Bool) : Bool :=
  informationSharing && resourceSharing && jointPrevention && enforcementCoordination

theorem districtAnimalHealthCooperationRequiresEnforcementcoordination (enforcementCoordination : Bool) :
    districtAnimalHealthCooperation true true true enforcementCoordination = enforcementCoordination := by
  cases enforcementCoordination <;> rfl

example : districtAnimalHealthCooperation true true true true = true := by decide
example : districtAnimalHealthCooperation true true true false = false := by decide
```

</details>

> 第八条　本市加强动物防疫数字化建设，提升动物免疫、检疫、监测、执法监督、无害化处理等动物防疫工作数字化管理水平，实现饲养、屠宰、经营、运输、无害化处理等全链条可追溯，以及动物疫病监测、重大动物疫情和人畜共患传染病疫情处置、违法行为查处等信息互通与共享，推进动物防疫整体智治。
> 市人民政府农业农村主管部门应当会同市数据主管部门等单位建立健全统一、高效、兼容、便捷的动物防疫数字化系统。

[第 8 条 · 市级系统建设 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级系统建设。市农业农村主管部门会同市数据主管部门等单位建设数字化系统 -/
def animalHealthSystemCoordination (agricultureDepartmentLead cityDataDepartmentJoint : Bool) : Bool :=
  agricultureDepartmentLead && cityDataDepartmentJoint

theorem animalHealthSystemCoordinationRequiresCitydatadepartmentjoint (cityDataDepartmentJoint : Bool) :
    animalHealthSystemCoordination true cityDataDepartmentJoint = cityDataDepartmentJoint := by
  cases cityDataDepartmentJoint <;> rfl

example : animalHealthSystemCoordination true true = true := by decide
example : animalHealthSystemCoordination true false = false := by decide
```

</details>

> 第九条　各级人民政府和有关部门、新闻媒体，应当加强动物防疫法律法规和动物防疫知识的宣传，增强社会公众的动物防疫意识。
> 从事动物饲养、屠宰、经营、隔离、运输、诊疗以及动物产品生产、经营、加工、贮藏、运输等活动的单位，应当加强对本单位职工动物防疫法律法规和动物防疫知识的教育培训。

[第 9 条 · 单位教育培训 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位教育培训。从事所列活动的单位应开展本单位职工的动物防疫法规和知识教育培训 -/
def animalHealthStaffTraining (legalEducation knowledgeEducation : Bool) : Bool :=
  legalEducation && knowledgeEducation

theorem animalHealthStaffTrainingRequiresKnowledgeeducation (knowledgeEducation : Bool) :
    animalHealthStaffTraining true knowledgeEducation = knowledgeEducation := by
  cases knowledgeEducation <;> rfl

example : animalHealthStaffTraining true true = true := by decide
example : animalHealthStaffTraining true false = false := by decide
```

</details>

> 第十条　市人民政府农业农村主管部门应当根据国务院农业农村主管部门确定的强制免疫动物疫病病种和区域，制定本市强制免疫计划；根据本市动物疫病流行情况，增加实施强制免疫的动物疫病病种和区域，报市人民政府批准后执行，并报国务院农业农村主管部门备案。
> 区县（自治县）人民政府农业农村主管部门应当根据本市动物疫病强制免疫计划，结合本行政区域动物疫病流行情况，制定动物疫病强制免疫实施方案并组织实施和监督检查，定期对本行政区域的强制免疫计划实施情况和效果进行评估，并向社会公布评估结果。
> 乡镇人民政府、街道办事处应当按照动物疫病强制免疫计划和实施方案，组织本辖区饲养动物的单位和个人做好动物疫病强制免疫、消毒等工作，协助做好监督检查；村民委员会、居民委员会协助做好相关工作。

[第 10 条 · 新增事项审批备案 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增事项审批备案。市级增加强制免疫病种和区域需经市政府批准后执行，并报国务院农业农村主管部门备案 -/
def additionalPlanAdministration (approvedBeforeExecution filedNationally : Bool) : Bool :=
  approvedBeforeExecution && filedNationally

theorem additionalPlanAdministrationRequiresFilednationally (filedNationally : Bool) :
    additionalPlanAdministration true filedNationally = filedNationally := by
  cases filedNationally <;> rfl

example : additionalPlanAdministration true true = true := by decide
example : additionalPlanAdministration true false = false := by decide
```

</details>

> 第十四条　市人民政府制定并组织实施本行政区域的无规定动物疫病区建设方案。区县（自治县）人民政府应当按照方案加强无规定动物疫病区建设。
> 鼓励和支持动物饲养场开展动物疫病净化，建设无规定动物疫病生物安全隔离区。

[第 14 条 · 建设方案行政职责 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设方案行政职责。由市政府制定并实施建设方案，区县政府按方案加强建设 -/
def animalDiseaseZonePlanning (cityAdoptsAndImplements districtFollowsPlan : Bool) : Bool :=
  cityAdoptsAndImplements && districtFollowsPlan

theorem animalDiseaseZonePlanningRequiresDistrictfollowsplan (districtFollowsPlan : Bool) :
    animalDiseaseZonePlanning true districtFollowsPlan = districtFollowsPlan := by
  cases districtFollowsPlan <;> rfl

example : animalDiseaseZonePlanning true true = true := by decide
example : animalDiseaseZonePlanning true false = false := by decide
```

</details>

> 第十六条　动物饲养场和隔离场所、动物屠宰加工场所、动物诊疗机构、动物和动物产品集中无害化处理场所以及其他饲养动物的单位和个人，应当按照规定将动物防疫相关信息录入动物防疫数字化系统。

[第 16 条 · 信息录入职责 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息录入职责。列明场所、机构或其他饲养动物的单位和个人应按规定录入有关信息 -/
def animalHealthDataEntry (listedResponsibleActor enteredInSystem : Bool) : Bool :=
  listedResponsibleActor && enteredInSystem

theorem animalHealthDataEntryRequiresEnteredinsystem (enteredInSystem : Bool) :
    animalHealthDataEntry true enteredInSystem = enteredInSystem := by
  cases enteredInSystem <;> rfl

example : animalHealthDataEntry true true = true := by decide
example : animalHealthDataEntry true false = false := by decide
```

</details>

> 第十七条　市、区县（自治县）人民政府农业农村、卫生健康、林业等有关部门应当建立重大动物疫病、人畜共患传染病、野生动物疫病等联防联控机制，及时相互通报信息。

[第 17 条 · 部门间通报 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L202)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门间通报。农业农村、卫生健康、林业等部门建立联防联控机制并及时相互通报信息 -/
def interdepartmentalNotice (jointMechanism timelyMutualNotice : Bool) : Bool :=
  jointMechanism && timelyMutualNotice

theorem interdepartmentalNoticeRequiresTimelymutualnotice (timelyMutualNotice : Bool) :
    interdepartmentalNotice true timelyMutualNotice = timelyMutualNotice := by
  cases timelyMutualNotice <;> rfl

example : interdepartmentalNotice true true = true := by decide
example : interdepartmentalNotice true false = false := by decide
```

</details>

> 第二十条　市、区县（自治县）人民政府根据上级重大动物疫情应急预案和本地区的实际情况，制定重大动物疫情应急预案，报上一级人民政府农业农村主管部门备案，并抄送上一级人民政府应急管理部门。
> 市、区县（自治县）人民政府应当加强动物疫情应急基础设施、队伍建设以及物资储备，开展应急演练。

[第 20 条 · 预案备案和抄送 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L217)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预案备案和抄送。市、区县政府将应急预案向上一级农业农村主管部门备案并抄送应急管理部门 -/
def emergencyPlanRouting (filedWithSuperiorAgriculture copiedToSuperiorEmergency : Bool) : Bool :=
  filedWithSuperiorAgriculture && copiedToSuperiorEmergency

theorem emergencyPlanRoutingRequiresCopiedtosuperioremergency (copiedToSuperiorEmergency : Bool) :
    emergencyPlanRouting true copiedToSuperiorEmergency = copiedToSuperiorEmergency := by
  cases copiedToSuperiorEmergency <;> rfl

example : emergencyPlanRouting true true = true := by decide
example : emergencyPlanRouting true false = false := by decide
```

</details>

> 第二十五条　集中无害化处理场所应当建立设施设备运行管理、清洗消毒、人员防护、生物安全、安全生产和应急处理等制度，安装视频监控设备，并建立台账，详细记录病死动物和病害动物产品的种类、数量（重量）、来源、运输车辆、交接情况、处理产物销售情况等信息。

[第 25 条 · 处理场所台账 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L233)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理场所台账。选取场所台账中的来源、交接情况与处理产物销售记录 -/
def treatmentLedger (sourceRecorded handoverRecorded salesRecorded : Bool) : Bool :=
  sourceRecorded && handoverRecorded && salesRecorded

theorem treatmentLedgerRequiresSalesrecorded (salesRecorded : Bool) :
    treatmentLedger true true salesRecorded = salesRecorded := by
  cases salesRecorded <;> rfl

example : treatmentLedger true true true = true := by decide
example : treatmentLedger true true false = false := by decide
```

</details>

> 第二十六条　执业兽医、乡村兽医应当按照所在地人民政府和农业农村主管部门的要求，参加动物疫病预防、控制和动物疫情扑灭等活动。

[第 26 条 · 兽医参与责任主体 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L248)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兽医参与责任主体。按所在地政府和农业农村部门的要求参加有关工作，责任主体为执业兽医或乡村兽医 -/
def veterinarianParticipation (locallyRequired coveredVeterinarian : Bool) : Bool :=
  locallyRequired && coveredVeterinarian

theorem veterinarianParticipationRequiresCoveredveterinarian (coveredVeterinarian : Bool) :
    veterinarianParticipation true coveredVeterinarian = coveredVeterinarian := by
  cases coveredVeterinarian <;> rfl

example : veterinarianParticipation true true = true := by decide
example : veterinarianParticipation true false = false := by decide
```

</details>

> 第二十八条　区县（自治县）人民政府和乡镇人民政府、街道办事处根据动物检疫工作需要，可以聘请符合条件的执业兽医、乡村兽医或者其他动物防疫技术人员，协助官方兽医实施动物、动物产品检疫。
> 动物饲养场、动物屠宰加工场所的执业兽医或者动物防疫技术人员，应当协助官方兽医实施动物、动物产品检疫。

[第 28 条 · 聘请检疫辅助人员 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L263)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 聘请检疫辅助人员。区县、乡镇政府和街道可按检疫需要聘请符合条件的人员协助官方兽医 -/
def quarantineAssistantAppointment (eligibleAuthority quarantineNeed qualifiedAssistant : Bool) : Bool :=
  eligibleAuthority && quarantineNeed && qualifiedAssistant

theorem quarantineAssistantAppointmentRequiresQualifiedassistant (qualifiedAssistant : Bool) :
    quarantineAssistantAppointment true true qualifiedAssistant = qualifiedAssistant := by
  cases qualifiedAssistant <;> rfl

example : quarantineAssistantAppointment true true true = true := by decide
example : quarantineAssistantAppointment true true false = false := by decide
```

</details>

> 第二十九条　屠宰、出售、运输动物以及出售、运输动物产品前，货主应当按照规定申报检疫；申报检疫的，应当提交申报单以及国务院农业农村主管部门规定的其他材料，并对申报材料的真实性负责。
> 动物卫生监督机构或者乡镇、街道承担动物疫病防控职责的机构接到检疫申报后，应当及时指派官方兽医对动物、动物产品实施检疫；检疫合格的，出具检疫证明、加施检疫标志。实施检疫的官方兽医应当在检疫证明、检疫标志上签字或者盖章，并对检疫结论负责。

[第 29 条 · 检疫申报材料 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L279)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫申报材料。货主申报检疫时提交申报单及国家部门规定的其他材料，并对材料真实性负责 -/
def quarantineDeclarationDocuments (declarationForm otherRequiredMaterials ownerAcceptsResponsibility : Bool) : Bool :=
  declarationForm && otherRequiredMaterials && ownerAcceptsResponsibility

theorem quarantineDeclarationDocumentsRequiresOwneracceptsresponsibility (ownerAcceptsResponsibility : Bool) :
    quarantineDeclarationDocuments true true ownerAcceptsResponsibility = ownerAcceptsResponsibility := by
  cases ownerAcceptsResponsibility <;> rfl

example : quarantineDeclarationDocuments true true true = true := by decide
example : quarantineDeclarationDocuments true true false = false := by decide
```

</details>

> 第三十一条　从市外输入动物的，货主应当在运输前，将输入动物的种类、数量、产地、用途、运输路线、接收单位等信息录入动物防疫数字化系统。

[第 31 条 · 跨市输入的信息录入时点 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L295)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市输入的信息录入时点。从市外输入动物时由货主在运输前向指定系统录入信息 -/
def incomingAnimalRecord (fromOutsideCity enteredByOwner enteredBeforeTransport : Bool) : Bool :=
  fromOutsideCity && enteredByOwner && enteredBeforeTransport

theorem incomingAnimalRecordRequiresEnteredbeforetransport (enteredBeforeTransport : Bool) :
    incomingAnimalRecord true true enteredBeforeTransport = enteredBeforeTransport := by
  cases enteredBeforeTransport <;> rfl

example : incomingAnimalRecord true true true = true := by decide
example : incomingAnimalRecord true true false = false := by decide
```

</details>

> 第三十四条　销售动物及动物产品实行检疫证明公示制，经营者应当采取张贴公告、电子数据信息查询等方式，将销售动物及动物产品的检疫证明信息进行公示。

[第 34 条 · 销售时公示证明 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L310)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售时公示证明。销售动物及产品的经营者公示检疫证明信息，可用公告或电子查询等方式 -/
def quarantineCertificateDisclosure (coveredSale operatorMakesPublic : Bool) : Bool :=
  coveredSale && operatorMakesPublic

theorem quarantineCertificateDisclosureRequiresOperatormakespublic (operatorMakesPublic : Bool) :
    quarantineCertificateDisclosure true operatorMakesPublic = operatorMakesPublic := by
  cases operatorMakesPublic <;> rfl

example : quarantineCertificateDisclosure true true = true := by decide
example : quarantineCertificateDisclosure true false = false := by decide
```

</details>

> 第三十五条　市、区县（自治县）人民政府应当按照本级政府职责，将动物疫病的监测、预防、控制、净化、消灭，动物、动物产品的检疫和病死动物的无害化处理，以及监督管理所需经费纳入本级预算。
> 市、区县（自治县）人民政府应当按照本级政府职责，建立动物疫病防控物资储备制度，储备动物疫情应急处置所需物资。

[第 35 条 · 政府预算责任 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L325)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府预算责任。市、区县政府依本级职责将检疫及监督管理经费纳入本级预算 -/
def animalHealthBudget (sameLevelResponsibility quarantineFunded supervisionFunded : Bool) : Bool :=
  sameLevelResponsibility && quarantineFunded && supervisionFunded

theorem animalHealthBudgetRequiresSupervisionfunded (supervisionFunded : Bool) :
    animalHealthBudget true true supervisionFunded = supervisionFunded := by
  cases supervisionFunded <;> rfl

example : animalHealthBudget true true true = true := by decide
example : animalHealthBudget true true false = false := by decide
```

</details>

> 第三十七条　支持单位和个人参与动物防疫的宣传教育、疫情报告、志愿服务和捐赠等活动。支持培育动物防疫社会化服务主体，探索建立政府购买动物防疫社会化服务机制。
> 鼓励保险机构开展动物疫病保险业务，支持饲养动物的单位和个人参加动物疫病保险。

[第 37 条 · 保险支持事项 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L341)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保险支持事项。鼓励保险机构开展动物疫病保险业务并支持饲养者参保 -/
def animalDiseaseInsuranceSupport (insurerEncouragement keeperParticipationSupport : Bool) : Bool :=
  insurerEncouragement && keeperParticipationSupport

theorem animalDiseaseInsuranceSupportRequiresKeeperparticipationsupport (keeperParticipationSupport : Bool) :
    animalDiseaseInsuranceSupport true keeperParticipationSupport = keeperParticipationSupport := by
  cases keeperParticipationSupport <;> rfl

example : animalDiseaseInsuranceSupport true true = true := by decide
example : animalDiseaseInsuranceSupport true false = false := by decide
```

</details>

> 第三十九条　市、区县（自治县）人民政府农业农村主管部门应当会同人力社保、财政、卫生健康等部门，对从事动物疫病预防、检疫、监督检查、现场处理疫情的人员，在工作中接触动物疫病病原体的人员，以及专职从事和直接接触有毒有害物质工作的人员，按照国家有关规定，采取有效的安全卫生防护、医疗保健措施，落实畜牧兽医医疗卫生津贴、农业有毒有害保健津贴等相关待遇。
> 有关单位应当依法为动物防疫人员缴纳工伤保险费。对因参与动物防疫工作致病、致残、死亡的人员，按照国家有关规定给予补助或者抚恤。

[第 39 条 · 工伤保险缴费 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L357)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工伤保险缴费。有关单位应依法为动物防疫人员缴纳工伤保险费 -/
def animalHealthWorkerInsurance (responsibleEmployer animalHealthWorker insuranceContribution : Bool) : Bool :=
  responsibleEmployer && animalHealthWorker && insuranceContribution

theorem animalHealthWorkerInsuranceRequiresInsurancecontribution (insuranceContribution : Bool) :
    animalHealthWorkerInsurance true true insuranceContribution = insuranceContribution := by
  cases insuranceContribution <;> rfl

example : animalHealthWorkerInsurance true true true = true := by decide
example : animalHealthWorkerInsurance true true false = false := by decide
```

</details>

> 第四十一条　在动物饲养、屠宰、经营、隔离、运输、诊疗以及动物产品生产、经营、加工、贮藏、运输等活动中，存在重大动物疫情的发生、传播、蔓延隐患，未及时采取措施消除的，市、区县（自治县）人民政府农业农村主管部门可以对相关单位法定代表人或者主要负责人进行责任约谈。

[第 41 条 · 责任约谈行政条件 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L373)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任约谈行政条件。存在重大疫情隐患且未及时采取措施消除时，主管部门可约谈法定代表人或主要负责人 -/
def animalHealthAccountabilityMeeting (coveredActivity majorRisk remediationOverdue : Bool) : Bool :=
  coveredActivity && majorRisk && remediationOverdue

theorem animalHealthAccountabilityMeetingRequiresRemediationoverdue (remediationOverdue : Bool) :
    animalHealthAccountabilityMeeting true true remediationOverdue = remediationOverdue := by
  cases remediationOverdue <;> rfl

example : animalHealthAccountabilityMeeting true true true = true := by decide
example : animalHealthAccountabilityMeeting true true false = false := by decide
```

</details>

> 第四十二条　本市各级人民政府、有关部门和单位的工作人员在动物防疫工作中滥用职权、玩忽职守或者徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。

[第 42 条 · 处分适用范围 · 查看 Lean 形式化](重庆市动物防疫条例.lean#L388)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分适用范围。本市政府、有关部门和单位工作人员在工作中滥用职权、玩忽职守或徇私舞弊，依法给予处分 -/
def animalHealthStaffDiscipline (coveredStaff misconductInAnimalHealthWork : Bool) : Bool :=
  coveredStaff && misconductInAnimalHealthWork

theorem animalHealthStaffDisciplineRequiresMisconductinanimalhealthwork (misconductInAnimalHealthWork : Bool) :
    animalHealthStaffDiscipline true misconductInAnimalHealthWork = misconductInAnimalHealthWork := by
  cases misconductInAnimalHealthWork <;> rfl

example : animalHealthStaffDiscipline true true = true := by decide
example : animalHealthStaffDiscipline true false = false := by decide
```

</details>

### [重庆市劳动保障监察条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d)

索引公布日 2022-09-28，施行日 2022-11-01。

> 第四十条　  中止、公告、委托审计或者鉴定、补正材料、指定管辖等期间不计入案件办理时限。

[第 40 条 · 办理时限扣除 · 查看 Lean 形式化](重庆市劳动保障监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办理时限扣除。中止、公告、委托审计鉴定、补正、指定管辖等期间不计入。排除期间先去重并汇总。 -/
def countedLaborInspectionDays (elapsed excludedWithoutDoubleCounting : Nat) : Nat :=
  elapsed - excludedWithoutDoubleCounting
theorem laborInspectionCountedTime (elapsed : Nat) :
    countedLaborInspectionDays elapsed 0 = elapsed := by simp [countedLaborInspectionDays]
example : countedLaborInspectionDays 30 7 = 23 := by decide
example : countedLaborInspectionDays 30 7 ≠ 30 := by decide
```

</details>

### [重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82)

索引公布日 2016-07-29。

> 第四条　人大街道工委设主任一人，副主任一人，委员三人至五人。主任、副主任、委员由区县（自治县）人民代表大会常务委员会任免。主任一般从区县（自治县）人民代表大会代表中提名。
> 人大街道工委主任、副主任和委员不得担任国家行政机关、审判机关和检察机关的职务；如果担任上述职务，应当辞去人大街道工委的职务。

[第 4 条 · 街道人大工委组成人员席位 · 查看 Lean 形式化](重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道人大工委组成人员席位。主任和副主任各一人，委员三至五人。 -/
def membershipCounts (chair deputy members : Nat) : Prop :=
  chair = 1 ∧ deputy = 1 ∧ 3 ≤ members ∧ members ≤ 5

theorem membershipBounds (chair deputy members : Nat)
    (h : membershipCounts chair deputy members) : 3 ≤ members ∧ members ≤ 5 :=
  h.2.2

example : membershipCounts 1 1 3 := by unfold membershipCounts; decide
example : ¬ membershipCounts 1 1 6 := by unfold membershipCounts; decide
```

</details>

> 第六条　人大街道工委每个季度至少举行一次会议。人大街道工委举行会议时，可以邀请本辖区的代表、区县（自治县）人民代表大会专门委员会、常务委员会办事机构或者工作机构、街道办事处和区县（自治县）有关国家机关派驻街道工作机构的负责人参加。
> 街道办事处和区县（自治县）国家机关派驻街道工作机构召开重要会议时，应当邀请人大街道工委主任或者副主任参加，听取其意见和对有关工作的建议。

[第 6 条 · 季度开会频次和重要会议的邀请 · 查看 Lean 形式化](重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 季度开会频次和重要会议的邀请。人大街道工委每季至少开会一次。街道办或区县国家机关派驻街道工作机构召开重要会议时，应邀请主任或副主任并听取意见和建议。 -/
def meetingDuties (meetings : Nat)
    (coveredImportantMeeting invitedChair invitedDeputy heardAdvice : Prop) : Prop :=
  1 ≤ meetings ∧
    (coveredImportantMeeting → (invitedChair ∨ invitedDeputy) ∧ heardAdvice)

theorem quarterlyMeetingMinimum (meetings : Nat)
    (covered chair deputy advice : Prop)
    (h : meetingDuties meetings covered chair deputy advice) : 1 ≤ meetings :=
  h.1

example : meetingDuties 1 True False True True := by unfold meetingDuties; decide
example : ¬ meetingDuties 1 True False False True := by unfold meetingDuties; decide
```

</details>

> 第七条　人大街道工委组织本辖区的区县（自治县）人民代表大会代表听取专项工作报告和开展执法检查、专项工作评议提出的建议、意见，交由街道办事处或者区县（自治县）国家机关派驻街道工作机构研究处理。建议、意见的研究处理情况，街道办事处、区县（自治县）国家机关派驻街道工作机构应当书面报送人大街道工委，由人大街道工委向本辖区的区县（自治县）人民代表大会代表通报。

[第 7 条 · 代表意见处理与反馈 · 查看 Lean 形式化](重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表意见处理与反馈。指定活动中提出的意见交由街道办或区县国家机关派驻街道工作机构研究处理，处理情况书面报工委，再由工委通报辖区代表。 -/
def feedbackProcess (studiedByStreetOffice studiedByPostedOffice
    reportedInWriting notifiedLocalDeputies : Prop) : Prop :=
  (studiedByStreetOffice ∨ studiedByPostedOffice) ∧
    reportedInWriting ∧ notifiedLocalDeputies

theorem writtenReportAndNotice (street posted written notified : Prop)
    (h : feedbackProcess street posted written notified) : written ∧ notified :=
  h.2

example : feedbackProcess False True True True := by unfold feedbackProcess; decide
example : ¬ feedbackProcess True False False True := by unfold feedbackProcess; decide
```

</details>

### [重庆市医疗机构管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f)

索引公布日 2022-09-28，施行日 2022-11-01。

> 第三条　 医疗机构以救死扶伤，防病治病，为公民的健康服务为宗旨。
> 医疗机构应当使用适宜的诊疗技术和药物，因病施治，防止过度医疗。

[第 3 条 · 医疗机构宗旨 · 查看 Lean 形式化](重庆市医疗机构管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗机构宗旨。以救死扶伤、防病治病和为公民健康服务为宗旨。 -/
def medicalInstitutionMission (saveAndAid preventAndTreat serveCitizensHealth : Bool) : Bool :=
  saveAndAid && preventAndTreat && serveCitizensHealth

theorem medicalInstitutionMission_requiresHealthService (saveAndAid preventAndTreat : Bool) :
    medicalInstitutionMission saveAndAid preventAndTreat false = false := by
  simp [medicalInstitutionMission]

example : medicalInstitutionMission true true true = true := by decide
example : medicalInstitutionMission true false true = false := by decide
```

</details>

> 第三十四条　医疗机构开展医疗技术临床应用应当遵循科学、安全、规范、有效、经济、符合伦理的原则，严格执行医疗技术准入制度和医疗技术操作规程，预防医疗差错和医疗事故的发生。

[第 34 条 · 准入制度和应用原则 · 查看 Lean 形式化](重庆市医疗机构管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准入制度和应用原则。适用时应执行技术准入制度，并符合科学、安全、规范、有效、经济与伦理原则。 -/
def clinicalGovernance
    (applies admission scientific safe standard effective economical ethical : Bool) : Bool :=
  !applies || (admission && scientific && safe && standard && effective && economical && ethical)

theorem clinicalGovernance_requiresAdmission
    (scientific safe standard effective economical ethical : Bool) :
    clinicalGovernance true false scientific safe standard effective economical ethical = false := by
  rfl

example : clinicalGovernance true true true true true true true true = true := by decide
example : clinicalGovernance true true true true true true true false = false := by decide
```

</details>

### [重庆市单位内部治安保卫工作条例](https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43)

索引公布日 2025-07-31，施行日 2025-07-31。

> 第二条　本市行政区域内单位的内部治安保卫工作，均应当遵守本条例。

[第 2 条 · 地域适用范围 · 查看 Lean 形式化](重庆市单位内部治安保卫工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域适用范围。以单位内部事务及重庆市行政区域为适用条件。 -/
def applies (inCity internalUnitWork : Bool) : Bool :=
  inCity && internalUnitWork

theorem scope_excludes_outside (internalUnitWork : Bool) :
    applies false internalUnitWork = false := rfl

example : applies true true = true := rfl
example : applies true false = false := rfl
```

</details>

> 第三条　市和区县（自治县）人民政府统一领导本辖区单位内部治安保卫工作。
> 市和区县（自治县）公安机关依法对单位内部治安保卫工作进行指导和监督。

[第 3 条 · 市和区县（自治县）行政机关的职责分工 · 查看 Lean 形式化](重庆市单位内部治安保卫工作条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和区县（自治县）行政机关的职责分工。人民政府统一领导，公安机关依法指导、监督。 -/
inductive Level where
  | municipality | county
inductive Authority where
  | government | publicSecurity
inductive Function where
  | leadership | guidance | oversight

def assigned (_level : Level) : Authority → Function → Bool
  | .government, .leadership => true
  | .publicSecurity, .guidance | .publicSecurity, .oversight => true
  | _, _ => false

theorem same_municipal_and_county_roles (a : Authority) (f : Function) :
    assigned .municipality a f = assigned .county a f := rfl

example : assigned .county .publicSecurity .oversight = true := rfl
example : assigned .municipality .government .guidance = false := rfl
```

</details>

> 第四条　单位内部治安保卫工作实行治安保卫责任制。单位法定代表人或者主要负责人是单位内部治安保卫责任人，负责本单位内部治安保卫工作。

[第 4 条 · 单位内部责任归属 · 查看 Lean 形式化](重庆市单位内部治安保卫工作条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位内部责任归属。法定代表人或者主要负责人承担本单位责任。 -/
def responsible (legalRepresentative principalOfficer : Bool) : Bool :=
  legalRepresentative || principalOfficer

theorem principal_is_responsible (legalRepresentative : Bool) :
    responsible legalRepresentative true = true := by
  cases legalRepresentative <;> rfl

example : responsible true false = true := rfl
example : responsible false false = false := rfl
```

</details>

> 第五条　单位内部治安保卫工作的主要任务是：
> （一）制定和完善本单位的各项治安保卫工作制度，落实各项治安防范措施；
> （二）预防和制止单位发生各种违法犯罪行为，调解单位内部治安纠纷，维护单位正常秩序；
> （三）加强治安信息工作，及时向公安机关报告发生在本单位的刑事案件、治安案件、治安灾害事故和不安定事端；
> （四）保护刑事案件、治安案件和治安灾害事故现场，抢救受伤人员和物资，协助公安机关做好案件侦查、事故处理等工作；
> （五）帮助教育本单位有违法行为或者轻微犯罪行为的人员，协助公安机关监督、考察、教育本单位被判处管制、剥夺政治权利、宣告缓刑、假释、监外执行和依法保外就医的犯罪分子，以及被监视居住、取保候审的犯罪嫌疑人；
> （六）协助公安机关管理本单位的暂住人口和其他外来人口；
> （七）法律、法规规定的其他治安保卫任务。

[第 5 条 · 第七项的法定补充职责 · 查看 Lean 形式化](重庆市单位内部治安保卫工作条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项的法定补充职责。法律或法规另行规定的此类任务属于职责。 -/
def residualDuty (setByLaw setByRegulation : Bool) : Bool :=
  setByLaw || setByRegulation

theorem residual_requires_legal_basis : residualDuty false false = false := rfl

example : residualDuty false true = true := rfl
example : residualDuty false false = false := rfl
```

</details>

> 第九条　单位应当根据实际需要，建立健全以下内部治安保卫工作制度，并明确单位内相关部门和人员的责任：
> （一）门卫、值班、巡逻、守护制度；
> （二）易燃、易爆、剧毒、放射性等危险物品和枪支弹药管理制度；
> （三）涉密的产品、文件、图纸、档案、资料等保密管理制度；
> （四）印鉴、财务资料和票据、现金、有价证券、文物、贵重物品、重要设备和物资等保卫管理制度；
> （五）要害部位保卫管理制度；
> （六）集体宿舍、招待所、食堂、浴室、俱乐部等公共场所安全管理制度；
> （七）治安保卫工作监督检查及奖惩制度；
> （八）刑事案件、治安案件、治安灾害事故的报告制度；
> （九）法律、法规规定的其他治安保卫工作制度。

[第 9 条 · 总句的内部责任明确义务 · 查看 Lean 形式化](重庆市单位内部治安保卫工作条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总句的内部责任明确义务。按照实际需要建立健全制度时，须明确相关部门及人员责任。 -/
def assignmentsComplete (departments personnel : Bool) : Bool :=
  departments && personnel

theorem department_assignment_alone_insufficient :
    assignmentsComplete true false = false := rfl

example : assignmentsComplete true true = true := rfl
example : assignmentsComplete false true = false := rfl
```

</details>

> 第十条　单位要害部门或者部位必须安装防火、防盗、防破坏、防泄密、防治安灾害事故的安全设施或者技术防范装置，并根据需要组织值班护卫。

[第 10 条 · 重点部门行政安全责任 · 查看 Lean 形式化](重庆市单位内部治安保卫工作条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点部门行政安全责任。要害部门配置法定防护并按需组织值班护卫。只核对义务，不建模安防配置技术。 -/
def keyDepartmentSafetyAdministration (criticalDepartmentOrLocation requiredSafetyFacilityOrDevice guardDutyWhereNecessary : Bool) : Bool :=
  !(criticalDepartmentOrLocation) || (requiredSafetyFacilityOrDevice && guardDutyWhereNecessary)
theorem keyDepartmentSafetyAdministrationRequired (requiredSafetyFacilityOrDevice guardDutyWhereNecessary : Bool) :
    keyDepartmentSafetyAdministration true requiredSafetyFacilityOrDevice guardDutyWhereNecessary = true ↔ requiredSafetyFacilityOrDevice = true ∧ guardDutyWhereNecessary = true := by
  simp [keyDepartmentSafetyAdministration, Bool.and_eq_true]
example : keyDepartmentSafetyAdministration true true true = true := by decide
example : keyDepartmentSafetyAdministration true false true = false := by decide
```

</details>

### [重庆市历史文化名城名镇名村保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294)

索引公布日 2018-07-26，施行日 2018-09-01。

> 第十四条　未被确定为历史文化街区，符合下列条件的区域，可以申报传统风貌区：
> （一）彰显传统风貌特征的建筑集中成片，或者传统街巷保存较为完整；
> （二）空间格局、景观形态、建筑样式等较完整地体现地方某一历史时期地域文化特点。

[第 14 条 · 传统风貌区申报 · 查看 Lean 形式化](重庆市历史文化名城名镇名村保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌区申报。未被确定为历史文化街区且体现地方某一历史时期地域文化特点的区域，仍须满足传统建筑集中成片或传统街巷保存较为完整至少一项。 -/
def mayApplyForTraditionalArea
    (historicDistrict clusteredBuildings intactLanes regionalCharacter : Bool) : Bool :=
  !historicDistrict && (clusteredBuildings || intactLanes) && regionalCharacter

theorem mayApplyForTraditionalAreaOfEitherFeature
    {clusteredBuildings intactLanes : Bool}
    (feature : clusteredBuildings = true ∨ intactLanes = true) :
    mayApplyForTraditionalArea false clusteredBuildings intactLanes true = true := by
  rcases feature with h | h <;> simp [mayApplyForTraditionalArea, h]

example : mayApplyForTraditionalArea false false true true = true := by decide
example : mayApplyForTraditionalArea true true true true = false := by decide
example : mayApplyForTraditionalArea false true false false = false := by decide
```

</details>

> 第十六条　在历史文化名镇、名村、街区，传统风貌区保护范围内，不属于不可移动文物，也未公布为历史建筑的建（构）筑物，符合下列条件之一的，可以认定为传统风貌建筑：
> （一）对传统格局和历史风貌的形成具有价值和意义；
> （二）具有一定建成历史，能够反映历史风貌和地方特色。
> 传统风貌建筑通过经批准的保护规划进行认定。

[第 16 条 · 传统风貌建筑认定 · 查看 Lean 形式化](重庆市历史文化名城名镇名村保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌建筑认定。保护范围内且不属于不可移动文物、未公布为历史建筑的建（构）筑物，满足所列任一风貌条件时可通过经批准的保护规划认定。 -/
def mayRecognizeTraditionalBuilding
    (inProtectedArea immovableRelic publishedHistoricBuilding
      contributesToCharacter hasHistoricCharacter approvedPlan : Bool) : Bool :=
  inProtectedArea && !immovableRelic && !publishedHistoricBuilding &&
    (contributesToCharacter || hasHistoricCharacter) && approvedPlan

theorem mayRecognizeTraditionalBuildingWithApprovedPlan
    {contributesToCharacter hasHistoricCharacter : Bool}
    (feature : contributesToCharacter = true ∨ hasHistoricCharacter = true) :
    mayRecognizeTraditionalBuilding true false false
      contributesToCharacter hasHistoricCharacter true = true := by
  rcases feature with h | h <;> simp [mayRecognizeTraditionalBuilding, h]

example : mayRecognizeTraditionalBuilding true false false false true true = true := by decide
example : mayRecognizeTraditionalBuilding true true false true true true = false := by decide
example : mayRecognizeTraditionalBuilding true false false true false false = false := by decide
```

</details>

> 第四十四条　因保护需要，行政机关可以依法变更或者撤回已经生效的行政许可，由此给被许可人造成财产损失的，应当依法予以补偿。

[第 44 条 · 行政许可变更或撤回后的补偿 · 查看 Lean 形式化](重庆市历史文化名城名镇名村保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政许可变更或撤回后的补偿。行政机关因保护需要依法变更或撤回已经生效的行政许可，并因此给被许可人造成财产损失的，应当依法补偿。 -/
def compensationRequired
    (protectionNeed effectivePermit lawfulChange lawfulWithdrawal causedPropertyLoss : Bool) :
    Bool :=
  protectionNeed && effectivePermit && (lawfulChange || lawfulWithdrawal) && causedPropertyLoss

theorem compensationRequiredOfChangeOrWithdrawal
    {lawfulChange lawfulWithdrawal : Bool}
    (action : lawfulChange = true ∨ lawfulWithdrawal = true) :
    compensationRequired true true lawfulChange lawfulWithdrawal true = true := by
  rcases action with h | h <;> simp [compensationRequired, h]

example : compensationRequired true true false true true = true := by decide
example : compensationRequired true true true false false = false := by decide
example : compensationRequired true false true false true = false := by decide
```

</details>

### [重庆市反间谍工作条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8)

索引公布日 2023-07-27，施行日 2023-09-01。

> 第一条　为了加强和规范反间谍工作，防范、制止和惩治间谍行为，维护国家安全，保护人民利益，根据《中华人民共和国国家安全法》《中华人民共和国反间谍法》等法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法依据和目的 · 查看 Lean 形式化](重庆市反间谍工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法依据和目的。制定依据包括国家安全法、反间谍法等，立法目的包括维护国家安全和保护人民利益 -/
def legislativeBasisAndPublicInterest (hasLegalBasis localContext publicInterestPurpose : Bool) : Bool :=
  hasLegalBasis && localContext && publicInterestPurpose

theorem legislativeBasisAndPublicInterestRequiresPublicinterestpurpose (publicInterestPurpose : Bool) :
    legislativeBasisAndPublicInterest true true publicInterestPurpose = publicInterestPurpose := by
  cases publicInterestPurpose <;> rfl

example : legislativeBasisAndPublicInterest true true true = true := by decide
example : legislativeBasisAndPublicInterest true true false = false := by decide
```

</details>

> 第四条　市、区县（自治县）人民政府管理本行政区域内的反间谍安全防范工作，研究解决反间谍安全防范工作中的重大问题，支持国家安全机关依法履行反间谍工作职责，在财政经费、基础建设等方面落实相关保障责任，将反间谍安全防范工作纳入考核。
> 市国家安全机关主管本市行政区域内的反间谍工作。市国家安全机关派出机构在其管辖区域内依法承担反间谍工作职责。
> 网信、台办、保密、国防科工、发展改革、教育、科技、民族宗教、公安、民政、规划自然资源、住房城乡建设、商务、退役军人事务、外事、邮政管理、文化旅游等单位按照职责分工，密切配合，依法开展有关工作。

[第 4 条 · 政府保障与考核 · 查看 Lean 形式化](重庆市反间谍工作条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府保障与考核。本级政府负责经费基础建设方面保障，并将工作纳入考核 -/
def governmentSupportAssessment (fundingSupport infrastructureSupport includedInAssessment : Bool) : Bool :=
  fundingSupport && infrastructureSupport && includedInAssessment

theorem governmentSupportAssessmentRequiresIncludedinassessment (includedInAssessment : Bool) :
    governmentSupportAssessment true true includedInAssessment = includedInAssessment := by
  cases includedInAssessment <;> rfl

example : governmentSupportAssessment true true true = true := by decide
example : governmentSupportAssessment true true false = false := by decide
```

</details>

> 第五条　国家机关、人民团体、企业事业组织和其他社会组织承担本单位反间谍安全防范工作的主体责任，落实反间谍安全防范措施。
> 国家安全机关依法协调指导、监督检查反间谍安全防范工作，会同有关部门和单位建立健全反间谍安全防范协作机制。

[第 5 条 · 单位责任归属 · 查看 Lean 形式化](重庆市反间谍工作条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位责任归属。国家机关等组织承担本单位工作的主体责任 -/
def organizationOwnResponsibility (coveredOrganization ownOrganizationWork : Bool) : Bool :=
  coveredOrganization && ownOrganizationWork

theorem organizationOwnResponsibilityRequiresOwnorganizationwork (ownOrganizationWork : Bool) :
    organizationOwnResponsibility true ownOrganizationWork = ownOrganizationWork := by
  cases ownOrganizationWork <;> rfl

example : organizationOwnResponsibility true true = true := by decide
example : organizationOwnResponsibility true false = false := by decide
```

</details>

> 第十条　反间谍安全防范重点单位应当采取下列防范措施：
> （一）建立健全反间谍安全防范工作制度，明确承担反间谍安全防范职责的机构和人员；
> （二）按照反间谍技术安全防范标准，配备必要的设备、设施，落实有关技术安全防范措施；
> （三）加强对涉密事项、场所、载体、数据、岗位和人员的日常安全防范管理，对涉密人员实行上岗前反间谍安全防范审查，与涉密人员签订安全防范承诺书，对离岗离职人员脱密期内履行反间谍安全防范义务的情况进行监督检查；
> （四）加强涉外交流合作中的反间谍安全防范工作，开展反间谍安全防范行前教育、境外管理和境外返回访谈工作；
> （五）定期对本单位反间谍安全防范工作进行自查，及时发现和消除安全隐患；
> （六）国家规定的其他应当采取的反间谍安全防范措施。

[第 10 条 · 重点单位的职责设置 · 查看 Lean 形式化](重庆市反间谍工作条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点单位的职责设置。重点单位建立健全工作制度并明确职责承担的机构和人员 -/
def designatedOrganizationRoles (hasInternalRules designatesOffice designatesPersonnel : Bool) : Bool :=
  hasInternalRules && designatesOffice && designatesPersonnel

theorem designatedOrganizationRolesRequiresDesignatespersonnel (designatesPersonnel : Bool) :
    designatedOrganizationRoles true true designatesPersonnel = designatesPersonnel := by
  cases designatesPersonnel <;> rfl

example : designatedOrganizationRoles true true true = true := by decide
example : designatedOrganizationRoles true true false = false := by decide
```

</details>

> 第十六条　安全控制区域的划定应当统筹发展和安全，坚持科学合理、确有必要的原则，由国家安全机关会同发展改革、规划自然资源、住房城乡建设、保密、国防科工等部门以及军队有关部门，在重要国家机关、军事设施、国防军工单位和其他重要涉密单位周边一定范围内共同划定，报市人民政府批准后实施。安全控制区实行动态管理。
> 国家安全机关应当根据国家有关规定对安全控制区域内的新建、改建、扩建建设项目实施涉及国家安全事项的建设项目许可。
> 规划自然资源部门编制或者修改涉及安全控制区域的国土空间规划，应当书面征求国家安全机关的意见；编制或者修改涉及机场、邮政快递枢纽、电信枢纽、出入境口岸、铁路枢纽、重要港口等建设项目的国土空间规划，应当充分考虑国家安全因素，书面征求国家安全机关的意见。
> 拟出让、划拨涉及安全控制区域内国有土地使用权的，规划自然资源部门应当在编制用地规划条件时书面征求国家安全机关的意见。

[第 16 条 · 区域划定报批 · 查看 Lean 形式化](重庆市反间谍工作条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域划定报批。区域划定报市政府批准后实施 -/
def areaDesignationApproval (municipalApproval approvalPrecedesImplementation : Bool) : Bool :=
  municipalApproval && approvalPrecedesImplementation

theorem areaDesignationApprovalRequiresApprovalprecedesimplementation (approvalPrecedesImplementation : Bool) :
    areaDesignationApproval true approvalPrecedesImplementation = approvalPrecedesImplementation := by
  cases approvalPrecedesImplementation <;> rfl

example : areaDesignationApproval true true = true := by decide
example : areaDesignationApproval true false = false := by decide
```

</details>

> 第十九条　国家安全机关根据反间谍工作需要，按照反间谍技术防范标准，指导有关单位落实反间谍技术防范措施。国家安全机关经过严格的批准手续，可以对有关单位的信息安全产品、重要信息网络和系统、数据处理活动等开展反间谍技术防范检查和检测，发现存在安全隐患或者漏洞的，应当及时提出处置意见，督促整改落实。

[第 19 条 · 检查审批手续 · 查看 Lean 形式化](重庆市反间谍工作条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查审批手续。有关机关开展条文所列检查检测须履行严格批准手续 -/
def inspectionApprovalProcedure (competentAuthority priorApproval : Bool) : Bool :=
  competentAuthority && priorApproval

theorem inspectionApprovalProcedureRequiresPriorapproval (priorApproval : Bool) :
    inspectionApprovalProcedure true priorApproval = priorApproval := by
  cases priorApproval <;> rfl

example : inspectionApprovalProcedure true true = true := by decide
example : inspectionApprovalProcedure true false = false := by decide
```

</details>

> 第二十二条　国家安全机关工作人员因执行紧急任务需要，经出示工作证件，享有优先乘坐公共交通工具、优先通行等通行便利。
> 国家安全机关用于执行侦查等特殊任务的车辆，按照警车管理规定享有道路通行权。

[第 22 条 · 公共交通优先适用条件 · 查看 Lean 形式化](重庆市反间谍工作条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通优先适用条件。工作人员执行紧急任务需要并出示工作证件时享有优先乘坐公共交通工具的便利 -/
def priorityTransitConditions (agencyEmployee urgentAssignment credentialsShown : Bool) : Bool :=
  agencyEmployee && urgentAssignment && credentialsShown

theorem priorityTransitConditionsRequiresCredentialsshown (credentialsShown : Bool) :
    priorityTransitConditions true true credentialsShown = credentialsShown := by
  cases credentialsShown <;> rfl

example : priorityTransitConditions true true true = true := by decide
example : priorityTransitConditions true true false = false := by decide
```

</details>

> 第二十四条　违反本条例规定新建、改建、扩建建设项目，有下列情形之一的，由国家安全机关予以警告，责令限期改正；拒不改正或者情节严重的，责令停止建设或者使用，暂扣或者吊销许可证件，或者建议有关主管部门依法予以处理：
> （一）未通过涉及国家安全事项建设项目许可而擅自开建；
> （二）未按照涉及国家安全事项建设项目许可的要求落实国家安全防范措施；
> （三）国家安全防范设施未通过国家安全机关检查，擅自投入使用；
> （四）擅自变更、损毁、拆除或者停止使用国家安全防范设施。

[第 24 条 · 责令改正后的处分条件 · 查看 Lean 形式化](重庆市反间谍工作条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正后的处分条件。条文所列建设项目违法情形被责令改正后，拒不改正或情节严重时才进入进一步处置的条件判断 -/
def furtherProjectDisposition (coveredViolation refusalOrSeriousness : Bool) : Bool :=
  coveredViolation && refusalOrSeriousness

theorem furtherProjectDispositionRequiresRefusalorseriousness (refusalOrSeriousness : Bool) :
    furtherProjectDisposition true refusalOrSeriousness = refusalOrSeriousness := by
  cases refusalOrSeriousness <;> rfl

example : furtherProjectDisposition true true = true := by decide
example : furtherProjectDisposition true false = false := by decide
```

</details>

### [重庆市台湾同胞投资促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第十八条　经有关金融监管部门批准，台湾地区金融机构可以在本市设立银行或者非银行金融机构。
> 台湾地区金融机构和企业可以按照国家有关规定在本市设立或者参与设立小额贷款公司、融资担保公司和融资租赁公司等地方金融组织。

[第 18 条 · 第一款银行或非银行金融机构 · 查看 Lean 形式化](重庆市台湾同胞投资促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款银行或非银行金融机构。台湾地区金融机构在本市设立所列机构须经有关金融监管部门批准。 -/
inductive FinancialKind where
  | bank
  | nonBank

def meetsEstablishmentConditions (taiwanInstitution inCity approved : Bool)
    (_kind : FinancialKind) : Bool :=
  taiwanInstitution && inCity && approved

theorem noApprovalBlocksBothKinds (taiwanInstitution inCity : Bool) (kind : FinancialKind) :
    meetsEstablishmentConditions taiwanInstitution inCity false kind = false := by
  cases taiwanInstitution <;> cases inCity <;> rfl

example : meetsEstablishmentConditions true true true .bank = true := rfl
example : meetsEstablishmentConditions true true false .nonBank = false := rfl
```

</details>

> 第二十二条　对台湾同胞投资者的投资不实行国有化和征收；在特殊情况下，根据社会公共利益的需要，对台湾同胞投资者的投资可以依照法律程序实行征收，并给予相应的补偿。
> 补偿标准以该投资在政府作出征收决定时的市场价值计算，台湾同胞投资者可以依法选择产权调换或者货币补偿，货币补偿款以及按照合理利率计算的利息可以依法兑换外汇、汇回台湾或者汇往境外。

[第 22 条 · 第一款特殊情形征收 · 查看 Lean 形式化](重庆市台湾同胞投资促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款特殊情形征收。特殊情况、社会公共利益需要、法定程序和相应补偿均须具备。 -/
def meetsExpropriationException (special publicNeed legalProcedure compensated : Bool) : Bool :=
  special && publicNeed && legalProcedure && compensated

theorem noPublicNeedBlocksExpropriation (special legalProcedure compensated : Bool) :
    meetsExpropriationException special false legalProcedure compensated = false := by
  cases special <;> rfl

example : meetsExpropriationException true true true true = true := rfl
example : meetsExpropriationException true true true false = false := rfl
```

</details>

> 第二十三条　市、区县（自治县）人民政府及其有关部门向台湾同胞投资者依法作出的政策承诺，以及在招商引资、政府与社会资本合作等活动中与台湾同胞投资者依法签订的协议，不得违约毁约；因违约毁约侵犯台湾同胞投资者合法权益的，依法承担法律责任。
> 因国家利益、社会公共利益或者其他法定事由确需改变政府承诺或者协议约定的，应当依照法定权限和程序进行，并对台湾同胞投资者因此受到的损失依法予以补偿。

[第 23 条 · 第二款改变政府承诺或协议约定 · 查看 Lean 形式化](重庆市台湾同胞投资促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款改变政府承诺或协议约定。法定事由可来自国家利益、社会公共利益或其他法定事由，且须确需改变并遵守法定权限和程序。 -/
def meetsChangeConditions (national publicInterest otherLegal necessary authority procedure : Bool) : Bool :=
  (national || publicInterest || otherLegal) && necessary && authority && procedure

theorem missingProcedureBlocksChange (necessary authority : Bool) :
    meetsChangeConditions true true true necessary authority false = false := by
  cases necessary <;> cases authority <;> rfl

example : meetsChangeConditions false false true true true true = true := rfl
example : meetsChangeConditions true false false false true true = false := rfl
```

</details>

> 第三十条　市人民政府台商投诉协调中心负责受理台湾同胞投资者的投诉并且根据有关规定履行职责。台湾同胞投资者的重大投诉事项，或者需要多个部门共同处理的投诉事项，可以由市人民政府台商投诉协调中心提请市人民政府协调处理。
> 司法机关、行政复议机构与台湾事务办事机构建立台湾同胞投资者案件诉调、复调对接机制。
> 推动本市与其他地区加强区域协作，建立健全台湾同胞投资者投诉信息互通机制和重大投诉纠纷事项通报协调机制。

[第 30 条 · 第一款提请市政府协调 · 查看 Lean 形式化](重庆市台湾同胞投资促进条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款提请市政府协调。重大投诉或需要多部门共同处理的投诉均可提请市政府协调。 -/
def meetsReferralThreshold (major multipleDepartments : Bool) : Bool :=
  major || multipleDepartments

theorem majorComplaintQualifies (multipleDepartments : Bool) :
    meetsReferralThreshold true multipleDepartments = true := rfl

example : meetsReferralThreshold false true = true := rfl
example : meetsReferralThreshold false false = false := rfl
```

</details>

### [重庆市各级人民代表大会常务委员会人事任免工作条例](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962)

索引公布日 2022-06-10，施行日 2022-06-10。

> 第三条　本市各级人大常委会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、"三个代表"重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使任免权。

[第 3 条 · 任免权行使原则 · 查看 Lean 形式化](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任免权行使原则。本市各级常委会坚持党的领导及规定的思想指导，依法依宪行使任免权。 -/
def appointmentGovernancePrinciples (standingCommittee partyLeadership prescribedIdeologicalGuidance constitutionalAuthority statutoryProcedure : Bool) : Bool :=
  standingCommittee && partyLeadership && prescribedIdeologicalGuidance && constitutionalAuthority && statutoryProcedure

theorem appointmentGovernancePrinciplesIff (standingCommittee partyLeadership prescribedIdeologicalGuidance constitutionalAuthority statutoryProcedure : Bool) :
    appointmentGovernancePrinciples standingCommittee partyLeadership prescribedIdeologicalGuidance constitutionalAuthority statutoryProcedure = true ↔ standingCommittee = true ∧ partyLeadership = true ∧ prescribedIdeologicalGuidance = true ∧ constitutionalAuthority = true ∧ statutoryProcedure = true := by
  simp [appointmentGovernancePrinciples, Bool.and_eq_true, and_assoc]

example : appointmentGovernancePrinciples true true true true true = true := by decide
example : appointmentGovernancePrinciples false true true true true = false := by decide
example : appointmentGovernancePrinciples true false true true true = false := by decide
example : appointmentGovernancePrinciples true true false true true = false := by decide
example : appointmentGovernancePrinciples true true true false true = false := by decide
example : appointmentGovernancePrinciples true true true true false = false := by decide
```

</details>

> 第五条　本市各级人大常委会人事任免工作机构在人大常委会的领导下，负责有关决定任免、任免、批准任免等事项的具体工作。

[第 5 条 · 任免工作机构分工 · 查看 Lean 形式化](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任免工作机构分工。常委会领导下由工作机构具体负责决定任免、任免及批准任免。 -/
def appointmentAdministrativeWork (underStandingCommitteeLeadership handlesDecidedAppointmentsAndRemovals handlesAppointmentsAndRemovals handlesApprovalOfAppointmentsAndRemovals : Bool) : Bool :=
  underStandingCommitteeLeadership && handlesDecidedAppointmentsAndRemovals && handlesAppointmentsAndRemovals && handlesApprovalOfAppointmentsAndRemovals

theorem appointmentAdministrativeWorkIff (underStandingCommitteeLeadership handlesDecidedAppointmentsAndRemovals handlesAppointmentsAndRemovals handlesApprovalOfAppointmentsAndRemovals : Bool) :
    appointmentAdministrativeWork underStandingCommitteeLeadership handlesDecidedAppointmentsAndRemovals handlesAppointmentsAndRemovals handlesApprovalOfAppointmentsAndRemovals = true ↔ underStandingCommitteeLeadership = true ∧ handlesDecidedAppointmentsAndRemovals = true ∧ handlesAppointmentsAndRemovals = true ∧ handlesApprovalOfAppointmentsAndRemovals = true := by
  simp [appointmentAdministrativeWork, Bool.and_eq_true, and_assoc]

example : appointmentAdministrativeWork true true true true = true := by decide
example : appointmentAdministrativeWork false true true true = false := by decide
example : appointmentAdministrativeWork true false true true = false := by decide
example : appointmentAdministrativeWork true true false true = false := by decide
example : appointmentAdministrativeWork true true true false = false := by decide
```

</details>

> 第十四条　由人大常委会决定任命、任命、批准任命的国家机关工作人员，工作机构撤销或任职期间去世的，其职务自然终止，不办理免职手续。上述情况应当报人大常委会备案，并由人大常委会予以公告。

[第 14 条 · 人大常委会任命人员自然终止职务 · 查看 Lean 形式化](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人大常委会任命人员自然终止职务。机构撤销或任职期间去世，职务自然终止并须备案和公告。 -/
def article14NaturalTermination (institutionAbolished diedInOffice : Bool) : Bool :=
  institutionAbolished || diedInOffice

def article14FilingAndAnnouncementRequired (institutionAbolished diedInOffice : Bool) : Bool :=
  article14NaturalTermination institutionAbolished diedInOffice

theorem deathTriggersTerminationAndReporting (institutionAbolished : Bool) :
    article14NaturalTermination institutionAbolished true = true ∧
    article14FilingAndAnnouncementRequired institutionAbolished true = true := by
  cases institutionAbolished <;> decide

example : article14NaturalTermination true false = true := by decide
example : article14FilingAndAnnouncementRequired false false = false := by decide
```

</details>

> 第十六条　凡提请人大常委会决定任命、任命的国家机关工作人员，必须具备法律规定和国家有关规定的任职资格，必须通过由本级人大常委会人事任免工作机构组织的法律知识考试，考试成绩在本届内有效。
> 不具有任职资格、考试不及格并经补考仍不及格者，不得提请人大常委会会议审议。

[第 16 条 · 决定任命和任命的任职资格与考试 · 查看 Lean 形式化](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 决定任命和任命的任职资格与考试。任职资格和本届有效的法律知识考试成绩均为提请审议的条件，考试可经补考及格。 -/
def article16MeetsRequirements
    (qualified currentTerm initialPass retakePass : Bool) : Bool :=
  qualified && currentTerm && (initialPass || retakePass)

theorem passingExamCannotReplaceQualification :
    article16MeetsRequirements false true true false = false := by decide

example : article16MeetsRequirements true true false true = true := by decide
example : article16MeetsRequirements true false true false = false := by decide
```

</details>

> 第十七条　凡提请本级人大常委会审议的任免案，提名人应当在人大常委会举行会议的七日前向人大常委会提出。特殊情况不能按期提出的，应当向人大常委会主任会议说明。
> 任免案应当附说明、被提名人的考核材料或者简介等。
> 提请决定任命、任命、批准任命新设机构的国家机关工作人员，应当附有权机关批准设立该机构的文件。

[第 17 条 · 任免案提交期限与随附材料 · 查看 Lean 形式化](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任免案提交期限与随附材料。提名人须提前七日提交，特殊情况不能按期提出时向主任会议说明；任免案附说明和考核材料或简介，新设机构的任命还须附批准设立文件。 -/
def article17MeetsSubmissionRequirements (daysBeforeMeeting : Nat)
    (exceptionExplained statement assessment biography newInstitution approval : Bool) : Bool :=
  (decide (7 ≤ daysBeforeMeeting) || exceptionExplained) && statement &&
    (assessment || biography) && (!newInstitution || approval)

theorem newInstitutionNeedsEstablishmentApproval (daysBeforeMeeting : Nat) :
    article17MeetsSubmissionRequirements daysBeforeMeeting false true true false true false =
      false := by
  simp [article17MeetsSubmissionRequirements]

example : article17MeetsSubmissionRequirements 6 true true false true true true = true := by decide
example : article17MeetsSubmissionRequirements 6 false true true false false false = false := by decide
```

</details>

> 第二十二条　人大常委会会议表决任免案、撤销职务案、接受辞职等，一般采用无记名逐人表决方式；经主任会议决定，也可以采用合并表决方式。
> 人大常委会组成人员对被提名人和辞职人员可以赞成，可以反对，也可以弃权。被提名人和辞职人员必须获得人大常委会组成人员过半数赞成，始得通过。表决结果由会议主持人当场宣布。

[第 22 条 · 被提名人和辞职人员的表决门槛 · 查看 Lean 形式化](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被提名人和辞职人员的表决门槛。被提名人和辞职人员须获得人大常委会组成人员过半数赞成。 -/
def article22VotePasses (memberCount yesVotes : Nat) : Bool :=
  decide (memberCount < 2 * yesVotes)

theorem exactlyHalfDoesNotPass (yesVotes : Nat) :
    article22VotePasses (2 * yesVotes) yesVotes = false := by
  simp [article22VotePasses]

example : article22VotePasses 11 6 = true := by decide
example : article22VotePasses 11 5 = false := by decide
```

</details>

> 第三十条　撤销职务案，分别由本级人大常委会主任会议、人民政府、监察委员会、人民法院、人民检察院提出或者本级人大常委会五分之一以上的组成人员书面联名提出。

[第 30 条 · 撤销职务案的提出主体和联名门槛 · 查看 Lean 形式化](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤销职务案的提出主体和联名门槛。主任会议及列明的四类国家机关可以提出，常委会组成人员须以书面方式五分之一以上联名提出。 -/
def article30ProperProposer
    (listedBody writtenJointProposal : Bool) (memberCount signers : Nat) : Bool :=
  listedBody || (writtenJointProposal && decide (memberCount ≤ 5 * signers))

theorem writtenJointProposalAtOneFifthQualifies (signers : Nat) :
    article30ProperProposer false true (5 * signers) signers = true := by
  simp [article30ProperProposer]

example : article30ProperProposer true false 26 0 = true := by decide
example : article30ProperProposer false true 26 5 = false := by decide
example : article30ProperProposer false false 25 5 = false := by decide
```

</details>

### [重庆市哲学社会科学发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f)

索引公布日 2025-05-29，施行日 2025-09-01。

> 第七条　党校（行政学院）、高等院校、社会科学院、机关政策研究机构、社科类社会组织以及其他从事哲学社会科学研究工作的机构（以下简称哲学社会科学机构），是繁荣发展哲学社会科学事业的主体力量。

[第 7 条 · 哲学社科机构类型 · 查看 Lean 形式化](重庆市哲学社会科学发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 哲学社科机构类型。条文列举党校行政学院、高校、社科院、机关政策研究机构和社科组织，并涵盖其他实际从事研究机构。 -/
inductive SocialScienceInstitution where
  | partySchool | university | academy | policyResearchBody | socialOrganization | other
def coveredSocialScienceInstitution (institution : SocialScienceInstitution) (conductsResearch : Bool) : Bool :=
  match institution with
  | .other => conductsResearch
  | _ => true
theorem otherSocialScienceInstitutionIff (conductsResearch : Bool) :
    coveredSocialScienceInstitution .other conductsResearch = true ↔ conductsResearch = true := by rfl
example : coveredSocialScienceInstitution .academy true = true := by decide
example : coveredSocialScienceInstitution .other false = false := by decide
```

</details>

### [重庆市国家教育考试条例](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022)

索引公布日 2025-07-31，施行日 2025-07-31。

> 第六条　符合国家教育考试报考条件的人员，均可报名参加本市范围内的国家教育考试。

[第 6 条 · 报考资格 · 查看 Lean 形式化](重庆市国家教育考试条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报考资格。符合国家报考条件者可报名参加本市国家教育考试。 -/
def municipalNationalExamEligibility (meetsNationalApplicationConditions nationalExamInCity : Bool) : Bool :=
  meetsNationalApplicationConditions && nationalExamInCity
theorem municipalNationalExamEligibilityIff (meetsNationalApplicationConditions nationalExamInCity : Bool) :
    municipalNationalExamEligibility meetsNationalApplicationConditions nationalExamInCity = true ↔
      meetsNationalApplicationConditions = true ∧ nationalExamInCity = true := by
  simp [municipalNationalExamEligibility, Bool.and_eq_true]
example : municipalNationalExamEligibility true true = true := by decide
example : municipalNationalExamEligibility true false = false := by decide
```

</details>

> 第七条　报考人员应当按照教育考试机构公布的时间、地点和方式报名，并提交报考条件所要求的有效证件和其他书面证明材料。
> 任何单位和个人不得为考生提供虚假证明材料。

[第 7 条 · 报考人员的报名要求 · 查看 Lean 形式化](重庆市国家教育考试条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报考人员的报名要求。依公布的时间、地点和方式报名，并提交所要求的有效证件及其他书面证明材料。 -/
def registrationMeetsRequirements
    (onTime atPublishedPlace byPublishedMethod validCredentials writtenProof : Bool) : Bool :=
  onTime && atPublishedPlace && byPublishedMethod && validCredentials && writtenProof

theorem registration_missing_credentials (t p m w : Bool) :
    registrationMeetsRequirements t p m false w = false := by
  cases t <;> cases p <;> cases m <;> rfl

example : registrationMeetsRequirements true true true true true = true := by decide
example : registrationMeetsRequirements true true false true true = false := by decide
```

</details>

> 第十二条　普通高等学校入学考试实行入闱命题，试题应当同时命制正题和副题。
> 其他国家教育考试可以实行题库命题。

[第 12 条 · 普通高等学校入学考试的命题 · 查看 Lean 形式化](重庆市国家教育考试条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通高等学校入学考试的命题。同时实行入闱命题并命制正题与副题。 -/
def entranceExamQuestionSettingMeetsRequirements
    (closedSetting mainQuestions backupQuestions : Bool) : Bool :=
  closedSetting && mainQuestions && backupQuestions

theorem entrance_exam_requires_backup (closedSetting mainQuestions : Bool) :
    entranceExamQuestionSettingMeetsRequirements closedSetting mainQuestions false = false := by
  cases closedSetting <;> cases mainQuestions <;> rfl

example : entranceExamQuestionSettingMeetsRequirements true true true = true := by decide
example : entranceExamQuestionSettingMeetsRequirements false true true = false := by decide
```

</details>

> 第二十二条　国家教育考试应当在规定的时间内统一进行。
> 因不可抗力致使国家教育考试不能按时进行，需要延迟考试时间的，由市教育考试机构报国家教育考试管理部门批准后实施。
> 考生应当按照规定时间进入和离开考场。

[第 22 条 · 因不可抗力不能按时进行的国家教育考试 · 查看 Lean 形式化](重庆市国家教育考试条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因不可抗力不能按时进行的国家教育考试。确需延迟时，由市教育考试机构报国家教育考试管理部门批准后实施。 -/
def forceMajeurePostponementMayProceed
    (forceMajeurePreventsTimelyExam postponementNeeded
      reportedByMunicipalExamAgency approvedByNationalExamAuthority : Bool) : Bool :=
  forceMajeurePreventsTimelyExam && postponementNeeded &&
    reportedByMunicipalExamAgency && approvedByNationalExamAuthority

theorem postponement_requires_national_approval (f n r : Bool) :
    forceMajeurePostponementMayProceed f n r false = false := by
  cases f <;> cases n <;> cases r <;> rfl

example : forceMajeurePostponementMayProceed true true true true = true := by decide
example : forceMajeurePostponementMayProceed true true true false = false := by decide
```

</details>

> 第二十九条　评卷工作结束后，教育考试机构应当在规定时间内向考生公布考试成绩，并告知申请成绩复核的时间、方式和程序。
> 复核考试成绩的内容和方式按照国家规定执行，并不得收取任何费用。

[第 29 条 · 国家教育考试成绩复核 · 查看 Lean 形式化](重庆市国家教育考试条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家教育考试成绩复核。复核内容和方式按国家规定执行，且不收取任何费用。 -/
def scoreReviewMeetsRequirements
    (contentFollowsNationalRules methodFollowsNationalRules : Bool) (fee : Nat) : Bool :=
  contentFollowsNationalRules && methodFollowsNationalRules && (fee == 0)

theorem positive_fee_violates_score_review_requirements (c m : Bool) (fee : Nat) :
    scoreReviewMeetsRequirements c m (fee + 1) = false := by
  cases c <;> cases m <;> rfl

example : scoreReviewMeetsRequirements true true 0 = true := by decide
example : scoreReviewMeetsRequirements true true 1 = false := by decide
```

</details>

> 第三十条　加分应当根据国家和市的有关规定，加分的依据和范围应当在填报志愿前六十日公告。对符合加分条件的考生应当公示，未经公示的不得加分。

[第 30 条 · 国家教育考试考生个人加分 · 查看 Lean 形式化](重庆市国家教育考试条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家教育考试考生个人加分。个人加分须符合国家和市规定，且符合条件的考生须经公示。 -/
def candidateMayReceiveBonus
    (meetsNationalRules meetsMunicipalRules candidatePublicized : Bool) : Bool :=
  meetsNationalRules && meetsMunicipalRules && candidatePublicized

theorem no_bonus_without_candidate_publicity (n m : Bool) :
    candidateMayReceiveBonus n m false = false := by
  cases n <;> cases m <;> rfl

example : candidateMayReceiveBonus true true true = true := by decide
example : candidateMayReceiveBonus true true false = false := by decide
```

</details>

### [重庆市国防动员条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7)

索引公布日 2015-07-30。

> 第一条　 为了加强国防动员建设，提高国防动员能力，保障国防动员工作顺利进行，根据《中华人民共和国国防动员法》等法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法依据和目的 · 查看 Lean 形式化](重庆市国防动员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法依据和目的。依据国防动员法等并结合本市实际，立法目的包括保障工作顺利进行 -/
def mobilizationLegislativeBasis (higherLawBasis localContext workContinuity : Bool) : Bool :=
  higherLawBasis && localContext && workContinuity

theorem mobilizationLegislativeBasisRequiresWorkcontinuity (workContinuity : Bool) :
    mobilizationLegislativeBasis true true workContinuity = workContinuity := by
  cases workContinuity <;> rfl

example : mobilizationLegislativeBasis true true true = true := by decide
example : mobilizationLegislativeBasis true true false = false := by decide
```

</details>

> 第四条　 国防动员经费由市、区县（自治县）人民政府按照事权划分的原则列入本级财政预算。

[第 4 条 · 本级预算 · 查看 Lean 形式化](重庆市国防动员条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级预算。市、区县政府按照事权划分将有关经费列入本级财政预算 -/
def mobilizationBudget (responsibilityAssigned listedInOwnBudget : Bool) : Bool :=
  responsibilityAssigned && listedInOwnBudget

theorem mobilizationBudgetRequiresListedinownbudget (listedInOwnBudget : Bool) :
    mobilizationBudget true listedInOwnBudget = listedInOwnBudget := by
  cases listedInOwnBudget <;> rfl

example : mobilizationBudget true true = true := by decide
example : mobilizationBudget true false = false := by decide
```

</details>

> 第六条　市、区县（自治县）人民政府依照法律规定的权限管理本行政区域内的国防动员工作。军事机关依照职责开展有关的国防动员工作。
> 市、区县（自治县）人民政府有关部门在各自的职责范围内负责国防动员的有关工作。
> 乡（镇）人民政府、街道办事处在上级国防动员委员会的指导下完成相应的国防动员任务。

[第 6 条 · 政府管理权限 · 查看 Lean 形式化](重庆市国防动员条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府管理权限。市、区县政府依照法定权限管理其行政区域内的有关工作 -/
def governmentMobilizationJurisdiction (insideAdministrativeArea withinLegalAuthority : Bool) : Bool :=
  insideAdministrativeArea && withinLegalAuthority

theorem governmentMobilizationJurisdictionRequiresWithinlegalauthority (withinLegalAuthority : Bool) :
    governmentMobilizationJurisdiction true withinLegalAuthority = withinLegalAuthority := by
  cases withinLegalAuthority <;> rfl

example : governmentMobilizationJurisdiction true true = true := by decide
example : governmentMobilizationJurisdiction true false = false := by decide
```

</details>

> 第八条　 市、区县（自治县）国防动员委员会的办事机构由综合办公室和人民武装动员、国民经济动员、人民防空等专业办公室组成，承担本级国防动员委员会的日常工作，依法履行有关的国防动员职责，配备必要的专（兼）职工作人员。
> 综合办公室在本级国防动员委员会的领导下，负责国防动员的综合计划、组织协调等日常工作。
> 专业办公室在本级国防动员委员会的领导下，负责相应的国防动员工作。

[第 8 条 · 综合办公室日常机构职责 · 查看 Lean 形式化](重庆市国防动员条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合办公室日常机构职责。综合办公室在本级委员会领导下负责综合计划、组织协调等日常工作 -/
def generalOfficeDailyWork (ledBySameLevelCommittee responsibleForGeneralPlan responsibleForCoordination : Bool) : Bool :=
  ledBySameLevelCommittee && responsibleForGeneralPlan && responsibleForCoordination

theorem generalOfficeDailyWorkRequiresResponsibleforcoordination (responsibleForCoordination : Bool) :
    generalOfficeDailyWork true true responsibleForCoordination = responsibleForCoordination := by
  cases responsibleForCoordination <;> rfl

example : generalOfficeDailyWork true true true = true := by decide
example : generalOfficeDailyWork true true false = false := by decide
```

</details>

> 第十条　 国防动员计划和实施预案，应当根据国防动员的方针、原则、军事需求和国防动员潜力状况，以及上级国防动员计划和实施预案进行编制。
> 国防动员计划包括总体建设发展计划和专项建设发展计划。国防动员计划应当明确国防动员建设的目标、任务和措施，并与国民经济和社会发展计划相协调。
> 国防动员实施预案包括综合性实施预案和专项实施预案。国防动员实施预案应当明确国防动员实施的条件、程序和措施，并与未来战争和多样化军事行动需要相适应。

[第 10 条 · 发展计划的协调性 · 查看 Lean 形式化](重庆市国防动员条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展计划的协调性。建设发展计划明确目标、任务和措施并与国民经济及社会发展计划协调 -/
def mobilizationDevelopmentPlan (goalsSpecified tasksSpecified measuresSpecified coordinatedWithDevelopmentPlan : Bool) : Bool :=
  goalsSpecified && tasksSpecified && measuresSpecified && coordinatedWithDevelopmentPlan

theorem mobilizationDevelopmentPlanRequiresCoordinatedwithdevelopmentplan (coordinatedWithDevelopmentPlan : Bool) :
    mobilizationDevelopmentPlan true true true coordinatedWithDevelopmentPlan = coordinatedWithDevelopmentPlan := by
  cases coordinatedWithDevelopmentPlan <;> rfl

example : mobilizationDevelopmentPlan true true true true = true := by decide
example : mobilizationDevelopmentPlan true true true false = false := by decide
```

</details>

> 第十一条　 国防动员总体建设发展计划和综合性实施预案，由市、区县（自治县）国防动员委员会组织有关部门每五年编制一次，报本级人民政府和军事机关批准，并报上一级国防动员委员会备案。
> 专项建设发展计划和专项实施预案，由市、区县（自治县）国防动员委员会专业办公室会同有关部门每五年编制一次，报本级国防动员委员会批准，并报上一级国防动员委员会相应的专业办公室备案。
> 国防动员计划和实施预案确需调整的，应当按照前两款规定程序报批。

[第 11 条 · 总体计划批准备案 · 查看 Lean 形式化](重庆市国防动员条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总体计划批准备案。总体计划和综合预案报同级政府和军事机关批准，另报上级委员会备案 -/
def generalPlanApproval (ownGovernmentApproval ownMilitaryApproval superiorCommitteeFiling : Bool) : Bool :=
  ownGovernmentApproval && ownMilitaryApproval && superiorCommitteeFiling

theorem generalPlanApprovalRequiresSuperiorcommitteefiling (superiorCommitteeFiling : Bool) :
    generalPlanApproval true true superiorCommitteeFiling = superiorCommitteeFiling := by
  cases superiorCommitteeFiling <;> rfl

example : generalPlanApproval true true true = true := by decide
example : generalPlanApproval true true false = false := by decide
```

</details>

> 第十二条　 市、区县（自治县）国防动员委员会应当根据国防动员实施预案，组织开展国防动员演练，提高组织指挥和快速反应能力。
> 国防动员委员会至少每五年组织一次国防动员综合性演练；结合军队演习和抢险救灾、维护社会稳定等重大突发事件，每年组织一次专项演练。

[第 12 条 · 综合性演练组织频次 · 查看 Lean 形式化](重庆市国防动员条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合性演练组织频次。市、区县国防动员委员会至少每五年组织一次综合性演练。 -/
def generalExerciseInterval (years : Nat) : Prop :=
  years ≤ 5

theorem generalExerciseIntervalBoundary :
    generalExerciseInterval 5 ∧ ¬ generalExerciseInterval 6 := by
  unfold generalExerciseInterval
  decide

example : generalExerciseInterval 4 := by unfold generalExerciseInterval; decide
example : ¬ generalExerciseInterval 7 := by unfold generalExerciseInterval; decide
```

</details>

> 第十四条　 市、区县（自治县）国防动员委员会负责组织本行政区域国防动员潜力统计调查工作。
> 市国防动员委员会专业办公室根据各自职责负责特大型企业和军事保密单位的国防动员潜力统计调查工作。特大型企业和军事保密单位的范围由市国防动员委员会确定。
> 区县（自治县）国防动员委员会专业办公室按照属地原则负责本行政区域相应行业的国防动员潜力统计调查工作。

[第 14 条 · 统计调查的组织机关 · 查看 Lean 形式化](重庆市国防动员条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统计调查的组织机关。市、区县委员会负责组织本行政区域的统计调查工作 -/
def surveyOrganizationResponsibility (municipalOrDistrictCommittee withinItsArea : Bool) : Bool :=
  municipalOrDistrictCommittee && withinItsArea

theorem surveyOrganizationResponsibilityRequiresWithinitsarea (withinItsArea : Bool) :
    surveyOrganizationResponsibility true withinItsArea = withinItsArea := by
  cases withinItsArea <;> rfl

example : surveyOrganizationResponsibility true true = true := by decide
example : surveyOrganizationResponsibility true false = false := by decide
```

</details>

> 第十九条　 对列入与国防密切相关的建设项目和重要产品目录的建设项目和产品，市、区县（自治县）人民政府及其有关部门、相关企业事业单位应当保障其符合国防要求。

[第 19 条 · 目录内事项责任归属 · 查看 Lean 形式化](重庆市国防动员条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录内事项责任归属。市区县政府及有关部门、相关企事业单位对列入目录的项目与产品承担保障责任 -/
def listedItemResponsibility (coveredPublicOrPrivateBody listedProjectOrProduct : Bool) : Bool :=
  coveredPublicOrPrivateBody && listedProjectOrProduct

theorem listedItemResponsibilityRequiresListedprojectorproduct (listedProjectOrProduct : Bool) :
    listedItemResponsibility true listedProjectOrProduct = listedProjectOrProduct := by
  cases listedProjectOrProduct <;> rfl

example : listedItemResponsibility true true = true := by decide
example : listedItemResponsibility true false = false := by decide
```

</details>

> 第二十一条　 承担列入目录的建设项目和重要产品研究、开发、生产和管理任务的企业事业单位，应当按照贯彻国防要求的技术规范以及标准进行设计、生产、施工、监理、验收和维护保养，保证建设项目和重要产品的质量。
> 市、区县（自治县）人民政府有关部门应当按照职责对承担列入目录的建设项目和重要产品研究、开发、生产和管理任务的企业事业单位加强监督检查，督促列入目录的建设项目和重要产品贯彻落实国防要求。

[第 21 条 · 监督检查责任 · 查看 Lean 形式化](重庆市国防动员条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查责任。市、区县政府有关部门对承担目录事项任务的企业事业单位按职责进行监督检查 -/
def listedItemSupervision (competentLocalDepartment coveredEnterpriseTask : Bool) : Bool :=
  competentLocalDepartment && coveredEnterpriseTask

theorem listedItemSupervisionRequiresCoveredenterprisetask (coveredEnterpriseTask : Bool) :
    listedItemSupervision true coveredEnterpriseTask = coveredEnterpriseTask := by
  cases coveredEnterpriseTask <;> rfl

example : listedItemSupervision true true = true := by decide
example : listedItemSupervision true false = false := by decide
```

</details>

> 第二十四条　 国家决定实施国防动员后，承担转产、扩大生产军品和维修保障任务的单位，应当由动员准备状态转入动员实施状态，根据国家军事订货合同和转产、扩大生产军品的要求，组织军品科研、生产，按时交付订货，并协助军队完成维修保障任务。

[第 24 条 · 动员决定后的行政合同责任节选 · 查看 Lean 形式化](重庆市国防动员条例.lean#L310)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 动员决定后的行政合同责任节选。国家决定动员后，承担任务单位按规定转入实施阶段并履行合同、交付与协作责任。仅建模行政义务。 -/
def mobilizationContractAdministration (nationalMobilizationDecision assignedOrganization transitionsToImplementation followsApplicableContracts timelyDelivery requiredInteragencyCooperation : Bool) : Bool :=
  !(nationalMobilizationDecision && assignedOrganization) || (transitionsToImplementation && followsApplicableContracts && timelyDelivery && requiredInteragencyCooperation)
theorem mobilizationContractAdministrationRequired (transitionsToImplementation followsApplicableContracts timelyDelivery requiredInteragencyCooperation : Bool) :
    mobilizationContractAdministration true true transitionsToImplementation followsApplicableContracts timelyDelivery requiredInteragencyCooperation = true ↔ transitionsToImplementation = true ∧ followsApplicableContracts = true ∧ timelyDelivery = true ∧ requiredInteragencyCooperation = true := by
  simp [mobilizationContractAdministration, Bool.and_eq_true, and_assoc]
example : mobilizationContractAdministration true true true true true true = true := by decide
example : mobilizationContractAdministration true true false true true true = false := by decide
```

</details>

> 第二十七条　 被征用的民用资源需要进行改造的，市、区县（自治县）人民政府应当告知被征用人，并由市、区县（自治县）人民政府会同军事机关共同组织实施。
> 被征用人应当向承担改造任务的单位提供被征用民用资源的相关原始数据和情况。承担改造任务的单位应当与使用单位共同研究改造实施方案，并按照方案进行改造，按期保质保量交付使用。
> 任何组织和个人不得阻碍对被征用的民用资源的改造。

[第 27 条 · 征用后改造的告知程序 · 查看 Lean 形式化](重庆市国防动员条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征用后改造的告知程序。征用民用资源需要改造时，市、区县政府应当告知被征用人 -/
def noticeOfResourceModification (civilResourceRequisitioned modificationNeeded noticeToAffectedParty : Bool) : Bool :=
  civilResourceRequisitioned && modificationNeeded && noticeToAffectedParty

theorem noticeOfResourceModificationRequiresNoticetoaffectedparty (noticeToAffectedParty : Bool) :
    noticeOfResourceModification true true noticeToAffectedParty = noticeToAffectedParty := by
  cases noticeToAffectedParty <;> rfl

example : noticeOfResourceModification true true true = true := by decide
example : noticeOfResourceModification true true false = false := by decide
```

</details>

> 第二十九条
> 市、区县（自治县）人民政府兵役机关负责组织实施本行政区域预备役人员的储备工作，做好预备役人员的登记、编组工作，建立教育、训练和管理等制度，为军队战时扩编储备后备兵员和专业技术人员。

[第 29 条 · 预备役登记职责主体 · 查看 Lean 形式化](重庆市国防动员条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预备役登记职责主体。选取登记职责归属，由市、区县政府兵役机关负责本行政区域 -/
def reserveRegistrationResponsibility (competentLocalServiceOffice withinLocalArea : Bool) : Bool :=
  competentLocalServiceOffice && withinLocalArea

theorem reserveRegistrationResponsibilityRequiresWithinlocalarea (withinLocalArea : Bool) :
    reserveRegistrationResponsibility true withinLocalArea = withinLocalArea := by
  cases withinLocalArea <;> rfl

example : reserveRegistrationResponsibility true true = true := by decide
example : reserveRegistrationResponsibility true false = false := by decide
```

</details>

> 第三十四条　 国家决定实施国防动员后，市、区县（自治县）人民政府应当根据国防动员实施的需要，动员符合法定条件的公民和组织担负支援保障军队作战、参加预防与救助战争灾害，以及协助维护社会秩序等国防勤务。

[第 34 条 · 战争灾害救助勤务的法定条件 · 查看 Lean 形式化](重庆市国防动员条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 战争灾害救助勤务的法定条件。选取战争灾害救助勤务，国家决定实施国防动员后，市、区县政府按动员需要动员符合法定条件的公民和组织。 -/
def disasterReliefService
    (nationalDecision reliefNeed legallyEligible : Bool) : Bool :=
  nationalDecision && reliefNeed && legallyEligible

theorem disasterReliefServiceNeedsDecision (reliefNeed legallyEligible : Bool) :
    disasterReliefService false reliefNeed legallyEligible = false := rfl

example : disasterReliefService true true true = true := by decide
example : disasterReliefService true true false = false := by decide
```

</details>

> 第三十五条　 交通运输、邮政、电信、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、新闻媒体、国防科研生产和市政设施保障等单位，应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，并进行必要的训练和物资、技术准备，提高专业保障队伍快速动员和完成国防勤务的能力。
> 专业保障队伍应当与预备役部队、民兵组织分开组建，避免人员重复交叉。

[第 35 条 · 专业保障队伍的组织关系 · 查看 Lean 形式化](重庆市国防动员条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专业保障队伍的组织关系。专业保障队伍与预备役部队、民兵组织分开组建，避免人员交叉 -/
def responseTeamOrganization (separatelyFormed noDuplicateMembership : Bool) : Bool :=
  separatelyFormed && noDuplicateMembership

theorem responseTeamOrganizationRequiresNoduplicatemembership (noDuplicateMembership : Bool) :
    responseTeamOrganization true noDuplicateMembership = noDuplicateMembership := by
  cases noDuplicateMembership <;> rfl

example : responseTeamOrganization true true = true := by decide
example : responseTeamOrganization true false = false := by decide
```

</details>

> 第三十七条　 市、区县（自治县）人民政府应当组织开展国防动员的宣传教育，普及国防动员知识，增强公民的国防观念和国防动员责任意识。
> 市、区县（自治县）军事机关应当配合、支持国防动员的宣传教育工作。

[第 37 条 · 政府宣传教育责任 · 查看 Lean 形式化](重庆市国防动员条例.lean#L238)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府宣传教育责任。市、区县政府组织宣传教育并普及有关知识 -/
def mobilizationPublicEducation (localGovernmentOrganizer promotesPublicKnowledge : Bool) : Bool :=
  localGovernmentOrganizer && promotesPublicKnowledge

theorem mobilizationPublicEducationRequiresPromotespublicknowledge (promotesPublicKnowledge : Bool) :
    mobilizationPublicEducation true promotesPublicKnowledge = promotesPublicKnowledge := by
  cases promotesPublicKnowledge <;> rfl

example : mobilizationPublicEducation true true = true := by decide
example : mobilizationPublicEducation true false = false := by decide
```

</details>

> 第三十八条　 国家机关、社会团体、企业事业单位和基层群众性自治组织，应当通过知识讲座、形势报告会、军事训练等方式，加强对所属人员国防动员的宣传教育，使其掌握必要的国防动员知识与技能。

[第 38 条 · 所属人员教育责任 · 查看 Lean 形式化](重庆市国防动员条例.lean#L254)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所属人员教育责任。所列机关组织应加强对所属人员的宣传教育 -/
def organizationEducationDuty (coveredBody ownPersonnel : Bool) : Bool :=
  coveredBody && ownPersonnel

theorem organizationEducationDutyRequiresOwnpersonnel (ownPersonnel : Bool) :
    organizationEducationDuty true ownPersonnel = ownPersonnel := by
  cases ownPersonnel <;> rfl

example : organizationEducationDuty true true = true := by decide
example : organizationEducationDuty true false = false := by decide
```

</details>

> 第四十三条　 市、区县（自治县）人民政府应当按照优势互补的原则，整合国防动员和应急管理系统各类应急队伍，避免交叉编组、重复建设和多头指挥。
> 市、区县（自治县）人民政府和军事机关应当定期组织国防动员和应急管理系统应急队伍开展联训联演，采取联考联评的方式，定期对应急队伍联合指挥、联合行动、联合保障的能力进行轮考。

[第 43 条 · 应急队伍整合的行政要求 · 查看 Lean 形式化](重庆市国防动员条例.lean#L269)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急队伍整合的行政要求。市、区县政府整合应急队伍，避免交叉编组、重复建设与多头指挥 -/
def responseTeamIntegration (noOverlappingFormation noDuplicatedConstruction noMultipleCommand : Bool) : Bool :=
  noOverlappingFormation && noDuplicatedConstruction && noMultipleCommand

theorem responseTeamIntegrationRequiresNomultiplecommand (noMultipleCommand : Bool) :
    responseTeamIntegration true true noMultipleCommand = noMultipleCommand := by
  cases noMultipleCommand <;> rfl

example : responseTeamIntegration true true true = true := by decide
example : responseTeamIntegration true true false = false := by decide
```

</details>

> 第四十九条　 本条例自2015年10月1日起施行。

[第 49 条 · 何时开始施行 · 查看 Lean 形式化](重庆市国防动员条例.lean#L285)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条例规定自2015年10月1日起施行，日期以年月日数字编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def mobilizationAppliesFrom (day : Nat) : Prop :=
  20151001 ≤ day

theorem mobilizationAppliesFromBoundary : mobilizationAppliesFrom 20151001 ∧ ¬ mobilizationAppliesFrom 20150930 := by
  unfold mobilizationAppliesFrom
  decide

example : mobilizationAppliesFrom 20151001 := by unfold mobilizationAppliesFrom; decide
example : ¬ mobilizationAppliesFrom 20150930 := by unfold mobilizationAppliesFrom; decide
```

</details>

### [重庆市国防教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06)

索引公布日 2010-11-25。

> 第一条　为了普及和加强国防教育，弘扬爱国主义精神，增强公民国防观念，促进国防建设，根据《中华人民共和国国防教育法》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法宗旨 · 查看 Lean 形式化](重庆市国防教育条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法宗旨。普及国防教育、弘扬爱国精神、增强国防观念并促进国防建设，依据法律且结合实际。 -/
def defenseEducationPolicyPurpose (broadEducation patriotism publicDefenseAwareness contributesToDefenseDevelopment legalBasis localContext : Bool) : Bool :=
  broadEducation && patriotism && publicDefenseAwareness && contributesToDefenseDevelopment && legalBasis && localContext

theorem defenseEducationPolicyPurposeIff (broadEducation patriotism publicDefenseAwareness contributesToDefenseDevelopment legalBasis localContext : Bool) :
    defenseEducationPolicyPurpose broadEducation patriotism publicDefenseAwareness contributesToDefenseDevelopment legalBasis localContext = true ↔ broadEducation = true ∧ patriotism = true ∧ publicDefenseAwareness = true ∧ contributesToDefenseDevelopment = true ∧ legalBasis = true ∧ localContext = true := by
  simp [defenseEducationPolicyPurpose, Bool.and_eq_true, and_assoc]

example : defenseEducationPolicyPurpose true true true true true true = true := by decide
example : defenseEducationPolicyPurpose false true true true true true = false := by decide
example : defenseEducationPolicyPurpose true false true true true true = false := by decide
example : defenseEducationPolicyPurpose true true false true true true = false := by decide
example : defenseEducationPolicyPurpose true true true false true true = false := by decide
example : defenseEducationPolicyPurpose true true true true false true = false := by decide
example : defenseEducationPolicyPurpose true true true true true false = false := by decide
```

</details>

> 第二条　本条例所称国防教育，是指使公民增强国防观念，掌握国防基本知识，学习必要军事技能，激发爱国热情，自觉履行国防义务的全民性终身教育活动。
> 国防教育是国防建设和社会主义精神文明建设的重要组成部分，是全民教育体系的重要内容。

[第 2 条 · 全民终身教育定义的行政层面 · 查看 Lean 形式化](重庆市国防教育条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全民终身教育定义的行政层面。国防教育面向全民并贯穿终身，增强观念、普及基础知识、激发爱国热情及履行义务。 -/
def lifelongDefenseEducation (universal lifelong buildsAwareness impartsBasicKnowledge encouragesPatriotism encouragesDutyAwareness : Bool) : Bool :=
  universal && lifelong && buildsAwareness && impartsBasicKnowledge && encouragesPatriotism && encouragesDutyAwareness

theorem lifelongDefenseEducationIff (universal lifelong buildsAwareness impartsBasicKnowledge encouragesPatriotism encouragesDutyAwareness : Bool) :
    lifelongDefenseEducation universal lifelong buildsAwareness impartsBasicKnowledge encouragesPatriotism encouragesDutyAwareness = true ↔ universal = true ∧ lifelong = true ∧ buildsAwareness = true ∧ impartsBasicKnowledge = true ∧ encouragesPatriotism = true ∧ encouragesDutyAwareness = true := by
  simp [lifelongDefenseEducation, Bool.and_eq_true, and_assoc]

example : lifelongDefenseEducation true true true true true true = true := by decide
example : lifelongDefenseEducation false true true true true true = false := by decide
example : lifelongDefenseEducation true false true true true true = false := by decide
example : lifelongDefenseEducation true true false true true true = false := by decide
example : lifelongDefenseEducation true true true false true true = false := by decide
example : lifelongDefenseEducation true true true true false true = false := by decide
example : lifelongDefenseEducation true true true true true false = false := by decide
```

</details>

> 第六条　市、区县（自治县）国防教育办公室组织、指导、协调和检查本行政区域内的国防教育工作。其职责如下:
> （一）宣传和落实国防教育法律、法规和政策；
> （二）贯彻实施国防教育规划、计划；
> （三）组织开展国防教育活动；
> （四）组织国防教育师资队伍建设；
> （五）总结推广国防教育经验，评选表彰国防教育先进典型；
> （六）指导督查本行政区域内的国防教育工作；
> （七）国防教育领导机构确定的其他国防教育工作事项。

[第 6 条 · 教育办公室职责 · 查看 Lean 形式化](重庆市国防教育条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育办公室职责。市区县办公室组织协调监督，落实法政策规划，组织活动师资与推广表彰。 -/
def defenseEducationOfficeMandate (cityAndCountyCoverage implementsPolicyAndLaw implementsPlans organizesEducation organizesTeachingStaff promotesAndRecognizesExamples coordinatesAndSupervises handlesAssignedItems : Bool) : Bool :=
  cityAndCountyCoverage && implementsPolicyAndLaw && implementsPlans && organizesEducation && organizesTeachingStaff && promotesAndRecognizesExamples && coordinatesAndSupervises && handlesAssignedItems

theorem defenseEducationOfficeMandateIff (cityAndCountyCoverage implementsPolicyAndLaw implementsPlans organizesEducation organizesTeachingStaff promotesAndRecognizesExamples coordinatesAndSupervises handlesAssignedItems : Bool) :
    defenseEducationOfficeMandate cityAndCountyCoverage implementsPolicyAndLaw implementsPlans organizesEducation organizesTeachingStaff promotesAndRecognizesExamples coordinatesAndSupervises handlesAssignedItems = true ↔ cityAndCountyCoverage = true ∧ implementsPolicyAndLaw = true ∧ implementsPlans = true ∧ organizesEducation = true ∧ organizesTeachingStaff = true ∧ promotesAndRecognizesExamples = true ∧ coordinatesAndSupervises = true ∧ handlesAssignedItems = true := by
  simp [defenseEducationOfficeMandate, Bool.and_eq_true, and_assoc]

example : defenseEducationOfficeMandate true true true true true true true true = true := by decide
example : defenseEducationOfficeMandate false true true true true true true true = false := by decide
example : defenseEducationOfficeMandate true false true true true true true true = false := by decide
example : defenseEducationOfficeMandate true true false true true true true true = false := by decide
example : defenseEducationOfficeMandate true true true false true true true true = false := by decide
example : defenseEducationOfficeMandate true true true true false true true true = false := by decide
example : defenseEducationOfficeMandate true true true true true false true true = false := by decide
example : defenseEducationOfficeMandate true true true true true true false true = false := by decide
example : defenseEducationOfficeMandate true true true true true true true false = false := by decide
```

</details>

> 第十条　教育部门应当把国防教育列入教育工作规划和计划，加强对学校国防教育的指导、监督和检查考核。

[第 10 条 · 教育部门对学校国防教育的规划和管理职责 · 查看 Lean 形式化](重庆市国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育部门对学校国防教育的规划和管理职责。教育部门应将国防教育纳入教育工作规划和计划，并加强指导、监督、检查考核。 -/
def educationDepartmentMeetsDuties
    (inStrategy inPlan guidance supervision inspectionAssessment : Bool) : Bool :=
  inStrategy && inPlan && guidance && supervision && inspectionAssessment

theorem educationDepartmentRequiresAllItems
    (inStrategy inPlan guidance supervision inspectionAssessment : Bool) :
    educationDepartmentMeetsDuties inStrategy inPlan guidance supervision inspectionAssessment = true ↔
      inStrategy = true ∧ inPlan = true ∧ guidance = true ∧ supervision = true ∧
      inspectionAssessment = true := by
  simp [educationDepartmentMeetsDuties, and_assoc]

example : educationDepartmentMeetsDuties true true true true true = true := by decide
example : educationDepartmentMeetsDuties true true true true false = false := by decide
```

</details>

> 第十一条　人力社保、民政部门应当结合干部选拔任用和考核、安置转业退伍军人、拥军优属等工作，开展国防教育活动。
> 公安、司法行政、国家安全、信访部门应当结合加强社会治安、法制宣传和维护社会稳定等工作，开展国防教育活动。
> 科技、财政、建设、交通、体育等部门应当按照各自职责，结合工作特点，做好国防教育工作。

[第 11 条 · 部门联动教育 · 查看 Lean 形式化](重庆市国防教育条例.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门联动教育。人社民政、公安司法国安信访及科技等部门，依本职工作特点开展教育。 -/
def defenseEducationDepartmentResponsibilities (humanResourcesAndCivilAffairsParticipate publicSafetyJusticeSecurityAndPetitionParticipate scienceFinanceConstructionTransportAndSportsParticipate actsWithinEachRemit : Bool) : Bool :=
  humanResourcesAndCivilAffairsParticipate && publicSafetyJusticeSecurityAndPetitionParticipate && scienceFinanceConstructionTransportAndSportsParticipate && actsWithinEachRemit

theorem defenseEducationDepartmentResponsibilitiesIff (humanResourcesAndCivilAffairsParticipate publicSafetyJusticeSecurityAndPetitionParticipate scienceFinanceConstructionTransportAndSportsParticipate actsWithinEachRemit : Bool) :
    defenseEducationDepartmentResponsibilities humanResourcesAndCivilAffairsParticipate publicSafetyJusticeSecurityAndPetitionParticipate scienceFinanceConstructionTransportAndSportsParticipate actsWithinEachRemit = true ↔ humanResourcesAndCivilAffairsParticipate = true ∧ publicSafetyJusticeSecurityAndPetitionParticipate = true ∧ scienceFinanceConstructionTransportAndSportsParticipate = true ∧ actsWithinEachRemit = true := by
  simp [defenseEducationDepartmentResponsibilities, Bool.and_eq_true, and_assoc]

example : defenseEducationDepartmentResponsibilities true true true true = true := by decide
example : defenseEducationDepartmentResponsibilities false true true true = false := by decide
example : defenseEducationDepartmentResponsibilities true false true true = false := by decide
example : defenseEducationDepartmentResponsibilities true true false true = false := by decide
example : defenseEducationDepartmentResponsibilities true true true false = false := by decide
```

</details>

> 第十二条　工会、共产主义青年团、妇女联合会以及其他社会团体，应当发挥各自优势，协助人民政府开展各种形式的国防教育活动。

[第 12 条 · 团体协助 · 查看 Lean 形式化](重庆市国防教育条例.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 团体协助。工会、共青团、妇联及其他团体发挥自身优势，协助政府开展多样活动。 -/
def socialOrganizationsEducationSupport (coveredSocialOrganization usesOrganizationalStrengths assistsGovernment variedEducationActivities : Bool) : Bool :=
  coveredSocialOrganization && usesOrganizationalStrengths && assistsGovernment && variedEducationActivities

theorem socialOrganizationsEducationSupportIff (coveredSocialOrganization usesOrganizationalStrengths assistsGovernment variedEducationActivities : Bool) :
    socialOrganizationsEducationSupport coveredSocialOrganization usesOrganizationalStrengths assistsGovernment variedEducationActivities = true ↔ coveredSocialOrganization = true ∧ usesOrganizationalStrengths = true ∧ assistsGovernment = true ∧ variedEducationActivities = true := by
  simp [socialOrganizationsEducationSupport, Bool.and_eq_true, and_assoc]

example : socialOrganizationsEducationSupport true true true true = true := by decide
example : socialOrganizationsEducationSupport false true true true = false := by decide
example : socialOrganizationsEducationSupport true false true true = false := by decide
example : socialOrganizationsEducationSupport true true false true = false := by decide
example : socialOrganizationsEducationSupport true true true false = false := by decide
```

</details>

> 第十五条　广播电台、电视台、报刊等媒体和政府网站应当开设国防教育节目或者栏目，进行普及国防知识的公益宣传。

[第 15 条 · 媒体及政府网站的公益宣传 · 查看 Lean 形式化](重庆市国防教育条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体及政府网站的公益宣传。适用主体应开设节目或栏目，并据此开展普及国防知识的公益宣传。 -/
def publicEducationMeetsDuty (program column publicInterestEducation : Bool) : Bool :=
  (program || column) && publicInterestEducation

theorem publicEducationRequiresAnOutlet (program column publicInterestEducation : Bool) :
    publicEducationMeetsDuty program column publicInterestEducation = true ↔
      (program = true ∨ column = true) ∧ publicInterestEducation = true := by
  simp [publicEducationMeetsDuty]

example : publicEducationMeetsDuty false true true = true := by decide
example : publicEducationMeetsDuty true true false = false := by decide
```

</details>

> 第十九条　国家机关、社会团体工作人员的国防教育，应当纳入各级各类干部培训机构的教学和培训计划，采取知识讲座、理论授课、形势报告会、军事演练等方式进行。

[第 19 条 · 干部教育纳入教学计划 · 查看 Lean 形式化](重庆市国防教育条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 干部教育纳入教学计划。国家机关、团体工作人员的国防教育须纳入各类干部培训机构计划，采用条文所列教育形式。 -/
def publicOfficialEducationCompliance (governmentOrSocialOrganizationEmployee includedInCadreTrainingPlan usesPermittedEducationalFormat : Bool) : Bool :=
  !(governmentOrSocialOrganizationEmployee) || (includedInCadreTrainingPlan && usesPermittedEducationalFormat)
theorem publicOfficialEducationComplianceRequired (includedInCadreTrainingPlan usesPermittedEducationalFormat : Bool) :
    publicOfficialEducationCompliance true includedInCadreTrainingPlan usesPermittedEducationalFormat = true ↔ includedInCadreTrainingPlan = true ∧ usesPermittedEducationalFormat = true := by
  simp [publicOfficialEducationCompliance, Bool.and_eq_true]
example : publicOfficialEducationCompliance true true true = true := by decide
example : publicOfficialEducationCompliance true false true = false := by decide
```

</details>

> 第二十条　学校的国防教育是全民国防教育的基础，是素质教育的重要内容。
> 学校应当把国防教育纳入工作和教学计划，保证国防教育的质量和效果。

[第 20 条 · 学校工作和教学计划及教育质量、效果 · 查看 Lean 形式化](重庆市国防教育条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校工作和教学计划及教育质量、效果。学校应将国防教育纳入工作计划和教学计划，并保证质量和效果。 -/
def schoolEducationMeetsDuties
    (inWorkPlan inTeachingPlan quality effectiveness : Bool) : Bool :=
  inWorkPlan && inTeachingPlan && quality && effectiveness

theorem schoolPlanningStillRequiresEffectiveness (effectiveness : Bool) :
    schoolEducationMeetsDuties true true true effectiveness = effectiveness := by
  rfl

example : schoolEducationMeetsDuties true true true true = true := by decide
example : schoolEducationMeetsDuties true false true true = false := by decide
```

</details>

> 第二十三条　企业事业单位职工的国防教育应当结合政治教育、职业道德教育、业务培训、文化体育等活动进行。

[第 23 条 · 企事业职工教育 · 查看 Lean 形式化](重庆市国防教育条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企事业职工教育。结合政治职业道德教育、业务培训和文化体育活动开展。 -/
def employeeDefenseEducationIntegration (enterpriseOrInstitutionEmployees integratesPoliticalAndEthicalEducation integratesProfessionalTraining integratesCulturalAndSportsActivities : Bool) : Bool :=
  enterpriseOrInstitutionEmployees && integratesPoliticalAndEthicalEducation && integratesProfessionalTraining && integratesCulturalAndSportsActivities

theorem employeeDefenseEducationIntegrationIff (enterpriseOrInstitutionEmployees integratesPoliticalAndEthicalEducation integratesProfessionalTraining integratesCulturalAndSportsActivities : Bool) :
    employeeDefenseEducationIntegration enterpriseOrInstitutionEmployees integratesPoliticalAndEthicalEducation integratesProfessionalTraining integratesCulturalAndSportsActivities = true ↔ enterpriseOrInstitutionEmployees = true ∧ integratesPoliticalAndEthicalEducation = true ∧ integratesProfessionalTraining = true ∧ integratesCulturalAndSportsActivities = true := by
  simp [employeeDefenseEducationIntegration, Bool.and_eq_true, and_assoc]

example : employeeDefenseEducationIntegration true true true true = true := by decide
example : employeeDefenseEducationIntegration false true true true = false := by decide
example : employeeDefenseEducationIntegration true false true true = false := by decide
example : employeeDefenseEducationIntegration true true false true = false := by decide
example : employeeDefenseEducationIntegration true true true false = false := by decide
```

</details>

> 第二十四条　其他城乡居民的国防教育应当结合征兵教育、拥军优属以及重大节日、纪念日活动，通过文艺演出、散发资料、演讲竞赛等形式进行。

[第 24 条 · 城乡居民公共教育 · 查看 Lean 形式化](重庆市国防教育条例.lean#L228)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡居民公共教育。结合征兵宣传、拥军优属、节日纪念活动，以演出资料竞赛等形式开展。 -/
def residentialDefenseEducationIntegration (otherUrbanOrRuralResidents combinedWithCivicEvents usesPublicEducationFormats : Bool) : Bool :=
  otherUrbanOrRuralResidents && combinedWithCivicEvents && usesPublicEducationFormats

theorem residentialDefenseEducationIntegrationIff (otherUrbanOrRuralResidents combinedWithCivicEvents usesPublicEducationFormats : Bool) :
    residentialDefenseEducationIntegration otherUrbanOrRuralResidents combinedWithCivicEvents usesPublicEducationFormats = true ↔ otherUrbanOrRuralResidents = true ∧ combinedWithCivicEvents = true ∧ usesPublicEducationFormats = true := by
  simp [residentialDefenseEducationIntegration, Bool.and_eq_true, and_assoc]

example : residentialDefenseEducationIntegration true true true = true := by decide
example : residentialDefenseEducationIntegration false true true = false := by decide
example : residentialDefenseEducationIntegration true false true = false := by decide
example : residentialDefenseEducationIntegration true true false = false := by decide
```

</details>

> 第二十六条　市、区县（自治县）人民政府应当将国防教育工作纳入国民经济和社会发展规划和计划，将国防教育经费列入同级年度财政预算安排，并随着国民经济和社会的发展逐步增加。

[第 26 条 · 市、区县（自治县）政府的发展规划和年度财政预算安排 · 查看 Lean 形式化](重庆市国防教育条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区县（自治县）政府的发展规划和年度财政预算安排。政府应纳入发展规划及计划，经费纳入同级年度财政预算，并随经济社会发展逐步增加。 -/
def educationFundingMeetsDuties
    (inDevelopmentStrategy inDevelopmentPlan inAnnualBudget increasesWithDevelopment : Bool) : Bool :=
  inDevelopmentStrategy && inDevelopmentPlan && inAnnualBudget && increasesWithDevelopment

theorem developmentPlanningStillRequiresAnnualBudget (inAnnualBudget : Bool) :
    educationFundingMeetsDuties true true inAnnualBudget true = inAnnualBudget := by
  cases inAnnualBudget <;> rfl

example : educationFundingMeetsDuties true true true true = true := by decide
example : educationFundingMeetsDuties true true false true = false := by decide
```

</details>

> 第二十七条　国家机关、社会团体、事业单位开展国防教育所需的经费，在本单位预算经费内列支；企业开展国防教育所需经费，在本单位职工教育经费中列支。

[第 27 条 · 教育经费来源 · 查看 Lean 形式化](重庆市国防教育条例.lean#L245)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育经费来源。机关团体事业单位列本单位预算，企业列职工教育经费。科目1为单位预算、2为职工教育经费。 -/
inductive EducationOrganizer where
  | publicUnit | enterprise
  deriving DecidableEq
def educationFundingAccount : EducationOrganizer → Nat
  | .publicUnit => 1
  | .enterprise => 2
theorem educationFundingAccountClassification : educationFundingAccount .publicUnit = 1 := by rfl
example : educationFundingAccount .publicUnit = 1 := by decide
example : educationFundingAccount .enterprise ≠ 1 := by decide
```

</details>

> 第三十条　以下场所应当为公民接受国防教育提供便利，对有组织的国防教育活动实行优惠或者免费:
> （一）用于缅怀纪念的场所，包括纪念馆、纪念地、重要历史人物故居、烈士陵园、革命历史遗址等；
> （二）用于观摩学习的场所，包括博物馆、科技馆、文化馆、青少年宫、国防园、兵器馆、军史馆、部队荣誉室等；
> （三）用于开展军事训练的场所，包括民兵训练基地、学生军训基地、少年军校等；
> （四）其他具有国防教育功能的场所。

[第 30 条 · 教育场所开放待遇 · 查看 Lean 形式化](重庆市国防教育条例.lean#L260)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育场所开放待遇。纪念、观摩及其他具有相应功能场所提供便利，有组织活动应优惠或免费。 -/
def educationVenueAccess (eligibleVenue facilitatesCitizenAccess organizedActivitiesDiscountedOrFree : Bool) : Bool :=
  !(eligibleVenue) || (facilitatesCitizenAccess && organizedActivitiesDiscountedOrFree)
theorem educationVenueAccessRequired (facilitatesCitizenAccess organizedActivitiesDiscountedOrFree : Bool) :
    educationVenueAccess true facilitatesCitizenAccess organizedActivitiesDiscountedOrFree = true ↔ facilitatesCitizenAccess = true ∧ organizedActivitiesDiscountedOrFree = true := by
  simp [educationVenueAccess, Bool.and_eq_true]
example : educationVenueAccess true true true = true := by decide
example : educationVenueAccess true false true = false := by decide
```

</details>

> 第三十一条　前条所列场所具备以下条件的，由区县（自治县）人民政府或者市级有关部门推荐，经市国防教育办公室审核，报市人民政府批准，可以命名为国防教育基地:
> （一）有明确的国防教育主题内容，教育功能突出；
> （二）有相应的国防教育设施，并具备一定规模；
> （三）有健全的管理机构和规章制度；
> （四）有必要的经费保障；
> （五）有显著的社会教育效果。
> 国防教育基地不再具备规定条件的，由市国防教育办公室报市人民政府撤销命名。
> 国防教育基地应当对军人以及学校组织开展国防教育活动的中小学生免费开放，并在国防教育宣传周期间向社会免费开放。

[第 31 条 · 教育基地命名及开放 · 查看 Lean 形式化](重庆市国防教育条例.lean#L277)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育基地命名及开放。推荐后经市国防教育办公室审核和市政府批准方可命名，失格报撤销，法定人员和宣传周时段免费开放。 -/
def educationBaseEligible (conditionsMet recommended reviewed approved : Bool) : Bool :=
  conditionsMet && recommended && reviewed && approved
def educationBaseFreeEntry (militaryPersonnel organizedSchoolchildren publicityWeek : Bool) : Bool :=
  militaryPersonnel || organizedSchoolchildren || publicityWeek
theorem educationBaseDesignationIff (conditionsMet recommended reviewed approved : Bool) :
    educationBaseEligible conditionsMet recommended reviewed approved = true ↔
    conditionsMet = true ∧ recommended = true ∧ reviewed = true ∧ approved = true := by
  simp [educationBaseEligible, Bool.and_eq_true, and_assoc]
example : educationBaseEligible true true true true = true := by decide
example : educationBaseEligible true true false true = false := by decide
example : educationBaseFreeEntry false false true = true := by decide
```

</details>

> 第三十五条　有下列行为的，分别依照《中华人民共和国国防教育法》第三十三条、第三十四条、第三十五条、第三十六条规定处理:
> （一）拒不开展国防教育活动的；
> （二）挪用、克扣国防教育经费的；
> （三）侵占、破坏国防教育基地设施或者故意损毁展品的；
> （四）寻衅滋事，扰乱国防教育工作和活动秩序的。

[第 35 条 · 违法处理所引条款 · 查看 Lean 形式化](重庆市国防教育条例.lean#L301)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法处理所引条款。拒不开展教育依国防教育法第三十三条，挪扣经费第三十四条，侵占损毁第三十五条，扰乱秩序第三十六条。 -/
inductive DefenseEducationViolation where
  | refusesInstruction | misusesBudget | damagesFacility | disruptsOrder
  deriving DecidableEq
def defenseEducationPenaltyReference : DefenseEducationViolation → Nat
  | .refusesInstruction => 33
  | .misusesBudget => 34
  | .damagesFacility => 35
  | .disruptsOrder => 36
theorem defenseEducationPenaltyReferenceClassification : defenseEducationPenaltyReference .refusesInstruction = 33 := by rfl
example : defenseEducationPenaltyReference .refusesInstruction = 33 := by decide
example : defenseEducationPenaltyReference .disruptsOrder ≠ 33 := by decide
```

</details>

### [重庆市土地房屋权属登记条例](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786)

索引公布日 2021-05-27，施行日 2021-05-27。

> 第三十条　司法机关、仲裁委员会、行政机关发生法律效力的文书证明当事人以隐瞒真实情况、提交虚假材料等非法手段获取土地房屋登记的，登记机构应当撤销原土地房屋登记并通知不动产登记簿记载的权利人，收回不动产权属证书、不动产登记证明或者公告作废，但是，土地房屋权利被他人善意取得的除外。

[第 30 条 · 非法登记撤销与善意取得例外 · 查看 Lean 形式化](重庆市土地房屋权属登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非法登记撤销与善意取得例外。有效机关文书证明以非法手段取得登记时，登记机构撤销、通知、收回证书证明或公告作废，善意第三人取得除外。 -/
def unlawfulRegistrationCancellation (effectiveAuthorityDocument provesUnlawfulRegistration goodFaithAcquisition : Bool) : Bool :=
  effectiveAuthorityDocument && provesUnlawfulRegistration && !goodFaithAcquisition
def cancellationProcedureCompliance (cancellationRequired notifiesRecordedHolder recoversDocuments announcesInvalidity : Bool) : Bool :=
  !cancellationRequired || (notifiesRecordedHolder && (recoversDocuments || announcesInvalidity))
theorem goodFaithAcquisitionBlocksCancellation (effectiveAuthorityDocument provesUnlawfulRegistration : Bool) :
    unlawfulRegistrationCancellation effectiveAuthorityDocument provesUnlawfulRegistration true = false := by
  simp [unlawfulRegistrationCancellation]
example : unlawfulRegistrationCancellation true true false = true := by decide
example : unlawfulRegistrationCancellation true true true = false := by decide
example : cancellationProcedureCompliance true true false true = true := by decide
```

</details>

> 第七十二条　对被执行人因继承、判决或者强制执行取得，但尚未登记在被执行人名下的土地房屋权利的查封，登记机构依照执行查封的司法机关提交的被执行人取得财产所依据的继承证明，生效的判决书、调解书或者执行裁定书及协助执行通知书等办理预查封登记。

[第 72 条 · 预查封登记 · 查看 Lean 形式化](重庆市土地房屋权属登记条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预查封登记。被执行人因继承、判决或执行取得权利但未登记于其名下，登记机构依执行司法机关提交依据文书及协助通知等办理预查封。 -/
def preSeizureRegistrationRequired (acquiredThroughCoveredRoute registeredInDebtorName
    executingCourtSubmitsBasisAndAssistance : Bool) : Bool :=
  acquiredThroughCoveredRoute && !registeredInDebtorName && executingCourtSubmitsBasisAndAssistance
theorem preSeizureRegistrationEligibilityIff (acquiredThroughCoveredRoute registeredInDebtorName
    executingCourtSubmitsBasisAndAssistance : Bool) :
    preSeizureRegistrationRequired acquiredThroughCoveredRoute registeredInDebtorName
      executingCourtSubmitsBasisAndAssistance = true ↔
    acquiredThroughCoveredRoute = true ∧ registeredInDebtorName = false ∧
    executingCourtSubmitsBasisAndAssistance = true := by
  cases acquiredThroughCoveredRoute <;> cases registeredInDebtorName <;>
    cases executingCourtSubmitsBasisAndAssistance <;> decide
example : preSeizureRegistrationRequired true false true = true := by decide
example : preSeizureRegistrationRequired true true true = false := by decide
```

</details>

### [重庆市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30)

索引公布日 2024-01-24，施行日 2024-03-01。

> 第十三条　年度立法计划审议项目一般在上一年度立法计划的预备项目中选取，预备项目一般在上一年度立法计划的调研项目中选取。

[第 13 条 · 年度项目一般来源 · 查看 Lean 形式化](重庆市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度项目一般来源。审议项目通常从上一年预备项目中选择，预备项目通常从上一年调研项目中选择。 -/
inductive LegislativeProjectStage where
  | research | preparatory | deliberation
  deriving DecidableEq
def ordinaryProjectSource : LegislativeProjectStage → Option LegislativeProjectStage
  | .research => none
  | .preparatory => some .research
  | .deliberation => some .preparatory
theorem preparatoryProjectOrdinarySource (previousStage : LegislativeProjectStage) :
    ordinaryProjectSource .preparatory = some previousStage ↔ previousStage = .research := by
  cases previousStage <;> decide
example : ordinaryProjectSource .deliberation = some .preparatory := by decide
example : ordinaryProjectSource .deliberation ≠ some .research := by decide
```

</details>

### [重庆市地方金融条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f)

索引公布日 2025-11-28，施行日 2026-03-01。

> 第三十九条　本市在国家有关部门的指导下深化与境外金融市场的互联互通，推动落实西部陆海新通道、中新（重庆）战略性互联互通示范项目、自由贸易试验区以及要素市场化配置综合改革试点、服务业扩大开放综合试点等的金融先行先试政策，推广和拓展跨境金融应用场景，推动境内外资本要素有序流动，形成高水平的内陆金融开放体系。

[第 39 条 · 金融开放行政安排 · 查看 Lean 形式化](重庆市地方金融条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 金融开放行政安排。在国家指导下促进境内外联通，落实所列通道、示范、试验试点金融政策，扩展应用场景与资本有序流动。 -/
def inlandFinancialOpeningGovernance (nationalDepartmentGuidance connectsOverseasMarkets implementsFinancialPilotPolicies expandsCrossBorderUseCases orderlyCapitalFlows developsInlandFinancialOpening : Bool) : Bool :=
  nationalDepartmentGuidance && connectsOverseasMarkets && implementsFinancialPilotPolicies && expandsCrossBorderUseCases && orderlyCapitalFlows && developsInlandFinancialOpening

theorem inlandFinancialOpeningGovernanceIff (nationalDepartmentGuidance connectsOverseasMarkets implementsFinancialPilotPolicies expandsCrossBorderUseCases orderlyCapitalFlows developsInlandFinancialOpening : Bool) :
    inlandFinancialOpeningGovernance nationalDepartmentGuidance connectsOverseasMarkets implementsFinancialPilotPolicies expandsCrossBorderUseCases orderlyCapitalFlows developsInlandFinancialOpening = true ↔ nationalDepartmentGuidance = true ∧ connectsOverseasMarkets = true ∧ implementsFinancialPilotPolicies = true ∧ expandsCrossBorderUseCases = true ∧ orderlyCapitalFlows = true ∧ developsInlandFinancialOpening = true := by
  simp [inlandFinancialOpeningGovernance, Bool.and_eq_true, and_assoc]

example : inlandFinancialOpeningGovernance true true true true true true = true := by decide
example : inlandFinancialOpeningGovernance false true true true true true = false := by decide
example : inlandFinancialOpeningGovernance true false true true true true = false := by decide
example : inlandFinancialOpeningGovernance true true false true true true = false := by decide
example : inlandFinancialOpeningGovernance true true true false true true = false := by decide
example : inlandFinancialOpeningGovernance true true true true false true = false := by decide
example : inlandFinancialOpeningGovernance true true true true true false = false := by decide
```

</details>

### [重庆市地质灾害防治条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee)

索引公布日 2020-06-05，施行日 2020-08-01。

> 第三条　本条例所称地质灾害，包括因自然因素或者人为活动引发的，危害人民生命和财产安全的山体崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等与地质作用有关的灾害。

[第 3 条 · 地质灾害定义 · 查看 Lean 形式化](重庆市地质灾害防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地质灾害定义。自然因素或人为活动引发、危害生命财产安全、且与地质作用有关的灾害落入定义。 -/
def geologicalDisaster (natural human harmsLifeAndProperty geological : Bool) : Bool :=
  (natural || human) && harmsLifeAndProperty && geological

theorem geologicalDisaster_eitherCause :
    geologicalDisaster true false true true = true ∧
    geologicalDisaster false true true true = true := by
  decide

example : geologicalDisaster false true true true = true := by decide
example : geologicalDisaster true false true false = false := by decide
```

</details>

> 第二十七条　在地质灾害危险区内，禁止从事与地质灾害防治工作无关的爆破、削坡、工程建设以及其他可能引发或者加剧地质灾害的活动。

[第 27 条 · 危险区活动禁令 · 查看 Lean 形式化](重庆市地质灾害防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险区活动禁令。危险区内，与地质灾害防治无关的列明活动或者其他可能引发、加剧地质灾害的活动受禁止。 -/
def geologicalDangerZoneProhibition
    (inZone preventionRelated listedActivity mayTrigger mayAggravate : Bool) : Bool :=
  inZone && !preventionRelated && (listedActivity || mayTrigger || mayAggravate)

theorem geologicalDangerZoneProhibition_requiresZone
    (preventionRelated listedActivity mayTrigger mayAggravate : Bool) :
    geologicalDangerZoneProhibition false preventionRelated listedActivity mayTrigger mayAggravate = false := by
  rfl

example : geologicalDangerZoneProhibition true false false false true = true := by decide
example : geologicalDangerZoneProhibition true true true false false = false := by decide
```

</details>

### [重庆市城乡居民最低生活保障条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84)

索引公布日 2016-03-31，施行日 2016-05-01。

> 第十二条　家庭成员人均收入，按照其提出申请前一个月核定的家庭收入除以核定的家庭人口数确定；从事农业生产的家庭成员人均收入，按照其提出申请前十二个月内家庭货币和实物的总收入（扣除直接生产经营成本）除以十二个月，再除以核定的家庭人口数确定。

[第 12 条 · 人均收入核定 · 查看 Lean 形式化](重庆市城乡居民最低生活保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人均收入核定。普通家庭用申请前月收入除核定人数；农业家庭按申请前十二个月净收入先除十二再除人数。模型使用货币最小单位，并在除数为零时返回缺省。 -/
def monthlyIncomePerMember (previousMonthIncome certifiedMembers : Nat) : Option Nat :=
  if certifiedMembers = 0 then none else some (previousMonthIncome / certifiedMembers)
def agriculturalIncomePerMember (yearlyGross directCost certifiedMembers : Nat) : Option Nat :=
  monthlyIncomePerMember ((yearlyGross - directCost) / 12) certifiedMembers
theorem singleMemberMonthlyIncome (previousMonthIncome : Nat) :
    monthlyIncomePerMember previousMonthIncome 1 = some previousMonthIncome := by simp [monthlyIncomePerMember]
example : agriculturalIncomePerMember 1440 240 2 = some 50 := by decide
example : agriculturalIncomePerMember 1440 240 2 ≠ some 100 := by decide
example : monthlyIncomePerMember 400 0 = none := by decide
```

</details>

> 第二十条　最低生活保障金额，按照共同生活的家庭成员人均收入低于当地最低生活保障标准的差额发放。

[第 20 条 · 差额发放 · 查看 Lean 形式化](重庆市城乡居民最低生活保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 差额发放。家庭共同生活成员人均收入低于当地标准的差额发放。以非负金额单位表达。 -/
def livingAllowanceDifference (localStandard perMemberIncome : Nat) : Nat := localStandard - perMemberIncome
theorem livingAllowanceAtThreshold (localStandard : Nat) :
    livingAllowanceDifference localStandard localStandard = 0 := by simp [livingAllowanceDifference]
example : livingAllowanceDifference 700 500 = 200 := by decide
example : livingAllowanceDifference 700 800 = 0 := by decide
```

</details>

### [重庆市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238)

索引公布日 2019-09-26，施行日 2019-09-26。

> 第四十九条　建筑工程规划许可一般应当包括以下内容:建筑位置、建筑功能、建筑平面外轮廓线、建筑高度、建筑层数、层高、建筑四周场地标高、正负零标高、总建筑面积及各类计容建筑面积、配套设施位置及面积、停车位数量、车道开口位置、污水处理设施位置、外墙饰材的色彩及材质、屋顶形式等。
> 市政工程规划许可一般应当包含以下内容:道路走向及长度、宽度及路幅分配、最大纵坡等；管线位置及长度、管径等；机场、港口、铁路、桥梁、公交站场、水厂、污水厂、泵站、变电站、储配气站、垃圾站、加油加气站、电动汽车充电站等设施的功能、位置、用地范围、建筑面积等。
> 其他建设项目的许可内容根据实际情况在作出工程规划许可时确定。

[第 49 条 · 规划许可内容分类 · 查看 Lean 形式化](重庆市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划许可内容分类。建筑、市政一般各核对所列许可内容，其他工程根据情况在许可作出时确定。 -/
inductive PlanningProject where
  | building | municipal | other
def planningPermissionContent (project : PlanningProject) (buildingLocationFormHeightAreasAndMaterials
    buildingAccessUtilityAndParking municipalRoads municipalPipelines municipalFacilities
    determinedAtIssuance : Bool) : Bool :=
  match project with
  | .building => buildingLocationFormHeightAreasAndMaterials && buildingAccessUtilityAndParking
  | .municipal => municipalRoads && municipalPipelines && municipalFacilities
  | .other => determinedAtIssuance
theorem municipalPlanningPermissionIff (roads pipes facilities : Bool) :
    planningPermissionContent .municipal false false roads pipes facilities false = true ↔
    roads = true ∧ pipes = true ∧ facilities = true := by
  simp [planningPermissionContent, Bool.and_eq_true, and_assoc]
example : planningPermissionContent .building true true false false false false = true := by decide
example : planningPermissionContent .municipal true true false true true false = false := by decide
```

</details>

### [重庆市城市房地产开发经营管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第三十一条　房地产开发企业信用档案应当记载企业资质信息、项目建设信息、项目经营信息、企业资产信息、企业人员信息、企业信用等级信息、企业获奖信息和企业不良行为记录等可以综合反映企业信用状况的信息。

[第 31 条 · 房地产开发企业信用档案 · 查看 Lean 形式化](重庆市城市房地产开发经营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房地产开发企业信用档案。信用档案应载明资质、项目建设经营、资产、人员、信用等级、获奖、不良行为等综合反映信用的信息。 -/
def developerCreditRecordCoverage (qualifications projectConstruction projectBusiness assets personnel creditRating awards misconductRecords otherRelevantCreditInformation : Bool) : Bool :=
  qualifications && projectConstruction && projectBusiness && assets && personnel && creditRating && awards && misconductRecords && otherRelevantCreditInformation

theorem developerCreditRecordCoverageIff (qualifications projectConstruction projectBusiness assets personnel creditRating awards misconductRecords otherRelevantCreditInformation : Bool) :
    developerCreditRecordCoverage qualifications projectConstruction projectBusiness assets personnel creditRating awards misconductRecords otherRelevantCreditInformation = true ↔ qualifications = true ∧ projectConstruction = true ∧ projectBusiness = true ∧ assets = true ∧ personnel = true ∧ creditRating = true ∧ awards = true ∧ misconductRecords = true ∧ otherRelevantCreditInformation = true := by
  simp [developerCreditRecordCoverage, Bool.and_eq_true, and_assoc]

example : developerCreditRecordCoverage true true true true true true true true true = true := by decide
example : developerCreditRecordCoverage false true true true true true true true true = false := by decide
example : developerCreditRecordCoverage true false true true true true true true true = false := by decide
example : developerCreditRecordCoverage true true false true true true true true true = false := by decide
example : developerCreditRecordCoverage true true true false true true true true true = false := by decide
example : developerCreditRecordCoverage true true true true false true true true true = false := by decide
example : developerCreditRecordCoverage true true true true true false true true true = false := by decide
example : developerCreditRecordCoverage true true true true true true false true true = false := by decide
example : developerCreditRecordCoverage true true true true true true true false true = false := by decide
example : developerCreditRecordCoverage true true true true true true true true false = false := by decide
```

</details>

### [重庆市基层法律服务条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334)

索引公布日 2019-09-26，施行日 2019-09-26。

> 第二十条　基层法律服务工作者在执业活动中的人身权利不受侵犯。
> 基层法律服务工作者在法庭上发表代理意见不受法律追究。但是，发表危害国家安全、恶意诽谤他人、严重扰乱法庭秩序的言论除外。

[第 20 条 · 基层法律服务人员执业保护 · 查看 Lean 形式化](重庆市基层法律服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层法律服务人员执业保护。执业时保护人身权利；法庭代理意见免遭追究，危害国安、恶意诽谤及严重扰乱法庭秩序除外。 -/
def professionalPersonalRightsProtected (legalServiceProvider practicing : Bool) : Bool :=
  legalServiceProvider && practicing
def courtAdvocacyProtected (coveredCourtOpinion harmsNationalSecurity maliciousDefamation seriousDisruption : Bool) : Bool :=
  coveredCourtOpinion && !(harmsNationalSecurity || maliciousDefamation || seriousDisruption)
theorem courtAdvocacyProtectionIff (harmsNationalSecurity maliciousDefamation seriousDisruption : Bool) :
    courtAdvocacyProtected true harmsNationalSecurity maliciousDefamation seriousDisruption = true ↔
    harmsNationalSecurity = false ∧ maliciousDefamation = false ∧ seriousDisruption = false := by
  cases harmsNationalSecurity <;> cases maliciousDefamation <;> cases seriousDisruption <;> decide
example : courtAdvocacyProtected true false false false = true := by decide
example : courtAdvocacyProtected true false true false = false := by decide
```

</details>

### [重庆市失业保险条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26)

索引公布日 2011-11-29。

> 第十条　难以确认工资总额的单位，按当地上年度职工月平均工资乘以职工人数计算工资总额。

[第 10 条 · 难确认工资总额的核算 · 查看 Lean 形式化](重庆市失业保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 难确认工资总额的核算。按当地上年度职工月平均工资与职工人数相乘。 -/
def estimatedPayroll (previousLocalMonthlyMean employeeCount : Nat) : Nat :=
  previousLocalMonthlyMean * employeeCount
theorem estimatedPayrollZeroEmployees (previousLocalMonthlyMean : Nat) :
    estimatedPayroll previousLocalMonthlyMean 0 = 0 := by simp [estimatedPayroll]
example : estimatedPayroll 4000 3 = 12000 := by decide
example : estimatedPayroll 4000 3 ≠ 4000 := by decide
```

</details>

> 第二十二条　失业人员领取失业保险金的起始时间自失业人员办理申领失业保险金手续之日起计算。

[第 22 条 · 失业保险金起算 · 查看 Lean 形式化](重庆市失业保险条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失业保险金起算。从失业人员办理申领手续的当日起计算。 -/
def unemploymentBenefitPeriod (claimDay currentDay : Nat) : Bool := decide (claimDay ≤ currentDay)
theorem unemploymentClaimsDayBoundary (eve : Nat) :
    unemploymentBenefitPeriod (eve + 1) (eve + 1) = true ∧
    unemploymentBenefitPeriod (eve + 1) eve = false := by simp [unemploymentBenefitPeriod]
example : unemploymentBenefitPeriod 4 4 = true := by decide
example : unemploymentBenefitPeriod 4 3 = false := by decide
```

</details>

> 第二十六条　失业人员在领取失业保险金期间生育或患病需住院治疗的，报户口所在区县（自治县）失业保险经办机构备案并到人力资源和社会保障等行政部门确定的定点医疗机构就医，可给予一次补助。

[第 26 条 · 就医补助 · 查看 Lean 形式化](重庆市失业保险条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就医补助。领取失业金期间生育或患病需住院，备案且到指定医疗机构就医后可给一次补助。 -/
def canConsiderMedicalGrant (benefitPeriod childbirthOrIllnessRequiringAdmission registration
    designatedProvider : Bool) (priorGrants : Nat) : Bool :=
  benefitPeriod && childbirthOrIllnessRequiringAdmission && registration && designatedProvider &&
  (priorGrants == 0)
theorem unemploymentMedicalGrantOnce (priorGrants : Nat) :
    canConsiderMedicalGrant true true true true priorGrants = true ↔ priorGrants = 0 := by
  simp [canConsiderMedicalGrant]
example : canConsiderMedicalGrant true true true true 0 = true := by decide
example : canConsiderMedicalGrant true true true true 1 = false := by decide
example : canConsiderMedicalGrant true true false true 0 = false := by decide
```

</details>

### [重庆市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412)

索引公布日 2008-10-06，施行日 2008-12-01。

> 第十三条　村民委员会、居民委员会的成员选举中应选举适量妇女。

[第 13 条 · 基层委员会选举 · 查看 Lean 形式化](重庆市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层委员会选举。村委会和居委会的成员选举须选出适量妇女。 -/
def womenInNeighborhoodElections (villageOrResidentsCommitteeElection appropriateWomenRepresentation : Bool) : Bool :=
  !(villageOrResidentsCommitteeElection) || (appropriateWomenRepresentation)
theorem womenInNeighborhoodElectionsRequired (appropriateWomenRepresentation : Bool) :
    womenInNeighborhoodElections true appropriateWomenRepresentation = true ↔ appropriateWomenRepresentation = true := by
  simp [womenInNeighborhoodElections]
example : womenInNeighborhoodElections true true = true := by decide
example : womenInNeighborhoodElections true false = false := by decide
```

</details>

> 第二十条　获得劳动模范、先进生产（工作）者、"三八"红旗手等荣誉称号的妇女，在同等条件下优先参加进修、接受继续教育和职业技能培训。

[第 20 条 · 培训优先 · 查看 Lean 形式化](重庆市妇女权益保障条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 培训优先。取得所列荣誉称号的妇女，同等条件下在进修继续教育及职业技能培训中优先。 -/
def womenHonoreeTrainingPreference (womanRecipient coveredHonors equalConditions coveredEducationOrTraining : Bool) : Bool :=
  womanRecipient && coveredHonors && equalConditions && coveredEducationOrTraining

theorem womenHonoreeTrainingPreferenceIff (womanRecipient coveredHonors equalConditions coveredEducationOrTraining : Bool) :
    womenHonoreeTrainingPreference womanRecipient coveredHonors equalConditions coveredEducationOrTraining = true ↔ womanRecipient = true ∧ coveredHonors = true ∧ equalConditions = true ∧ coveredEducationOrTraining = true := by
  simp [womenHonoreeTrainingPreference, Bool.and_eq_true, and_assoc]

example : womenHonoreeTrainingPreference true true true true = true := by decide
example : womenHonoreeTrainingPreference false true true true = false := by decide
example : womenHonoreeTrainingPreference true false true true = false := by decide
example : womenHonoreeTrainingPreference true true false true = false := by decide
example : womenHonoreeTrainingPreference true true true false = false := by decide
```

</details>

> 第三十六条　禁止强迫、引诱、教唆、欺骗妇女吸食、注射毒品和贩毒。

[第 36 条 · 禁止行为 · 查看 Lean 形式化](重庆市妇女权益保障条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止行为。禁止以强迫、引诱、教唆或欺骗方式使妇女吸食、注射毒品或贩毒。 -/
def coercedDrugInvolvementBanned (woman coveredDrugOffense coercionInducementIncitementOrDeceit : Bool) : Bool :=
  woman && coveredDrugOffense && coercionInducementIncitementOrDeceit
theorem coercedDrugInvolvementBanIff (woman coveredDrugOffense coercionInducementIncitementOrDeceit : Bool) :
    coercedDrugInvolvementBanned woman coveredDrugOffense coercionInducementIncitementOrDeceit = true ↔
    woman = true ∧ coveredDrugOffense = true ∧ coercionInducementIncitementOrDeceit = true := by
  simp [coercedDrugInvolvementBanned, Bool.and_eq_true, and_assoc]
example : coercedDrugInvolvementBanned true true true = true := by decide
example : coercedDrugInvolvementBanned true true false = false := by decide
```

</details>

### [重庆市安全生产条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe)

索引公布日 2024-03-28，施行日 2024-07-01。

> 第十一条　本市加强与其他省、自治区、直辖市的安全生产工作协作，强化重大安全风险联合管控、应急救援预案衔接与应急演练、协同处置与执法联动，服务国家重大发展战略，推动区域高质量发展。

[第 11 条 · 跨省安全生产协作 · 查看 Lean 形式化](重庆市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨省安全生产协作。加强重大风险联合管控、预案衔接和演练、应急处置和联合执法。 -/
def crossRegionalWorkSafety (interprovincialCooperation jointMajorRiskControls alignedResponsePlans jointExercises coordinatedResponse linkedEnforcement advancesDevelopmentStrategy : Bool) : Bool :=
  interprovincialCooperation && jointMajorRiskControls && alignedResponsePlans && jointExercises && coordinatedResponse && linkedEnforcement && advancesDevelopmentStrategy

theorem crossRegionalWorkSafetyIff (interprovincialCooperation jointMajorRiskControls alignedResponsePlans jointExercises coordinatedResponse linkedEnforcement advancesDevelopmentStrategy : Bool) :
    crossRegionalWorkSafety interprovincialCooperation jointMajorRiskControls alignedResponsePlans jointExercises coordinatedResponse linkedEnforcement advancesDevelopmentStrategy = true ↔ interprovincialCooperation = true ∧ jointMajorRiskControls = true ∧ alignedResponsePlans = true ∧ jointExercises = true ∧ coordinatedResponse = true ∧ linkedEnforcement = true ∧ advancesDevelopmentStrategy = true := by
  simp [crossRegionalWorkSafety, Bool.and_eq_true, and_assoc]

example : crossRegionalWorkSafety true true true true true true true = true := by decide
example : crossRegionalWorkSafety false true true true true true true = false := by decide
example : crossRegionalWorkSafety true false true true true true true = false := by decide
example : crossRegionalWorkSafety true true false true true true true = false := by decide
example : crossRegionalWorkSafety true true true false true true true = false := by decide
example : crossRegionalWorkSafety true true true true false true true = false := by decide
example : crossRegionalWorkSafety true true true true true false true = false := by decide
example : crossRegionalWorkSafety true true true true true true false = false := by decide
```

</details>

> 第四十条　生产经营单位的从业人员上岗前，应当对本岗位负责的设备、设施、作业场地、安全防护装置、物品堆放等进行岗位安全检查，确认安全后方可进行操作。
> 当次生产活动结束后，从业人员应当再次进行岗位安全检查，防止非生产时间发生事故。

[第 40 条 · 岗位两次检查 · 查看 Lean 形式化](重庆市安全生产条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岗位两次检查。操作前须检查并确认安全，生产活动结束后再次检查。 -/
def workstationSafetyChecks (preOperationInspection safetyConfirmedBeforeOperating postActivityInspection : Bool) : Bool :=
  preOperationInspection && safetyConfirmedBeforeOperating && postActivityInspection

theorem workstationSafetyChecksIff (preOperationInspection safetyConfirmedBeforeOperating postActivityInspection : Bool) :
    workstationSafetyChecks preOperationInspection safetyConfirmedBeforeOperating postActivityInspection = true ↔ preOperationInspection = true ∧ safetyConfirmedBeforeOperating = true ∧ postActivityInspection = true := by
  simp [workstationSafetyChecks, Bool.and_eq_true, and_assoc]

example : workstationSafetyChecks true true true = true := by decide
example : workstationSafetyChecks false true true = false := by decide
example : workstationSafetyChecks true false true = false := by decide
example : workstationSafetyChecks true true false = false := by decide
```

</details>

### [重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7)

索引公布日 2021-03-31，施行日 2021-04-01。

> 第一条　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法），结合本市实际，制定本细则。

[第 1 条 · 制定依据 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。细则以全国及地方人大选举法为依据并结合本市实际制定 -/
def electionRulesBasis (electionLawBasis localContext : Bool) : Bool :=
  electionLawBasis && localContext

theorem electionRulesBasisRequiresLocalcontext (localContext : Bool) :
    electionRulesBasis true localContext = localContext := by
  cases localContext <;> rfl

example : electionRulesBasis true true = true := by decide
example : electionRulesBasis true false = false := by decide
```

</details>

> 第二条　本市各级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。

[第 2 条 · 选举工作原则 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举工作原则。本市各级人大代表选举工作遵循条文所列三项原则 -/
def electionWorkingPrinciples (partyLeadership democraticParticipation lawfulProcess : Bool) : Bool :=
  partyLeadership && democraticParticipation && lawfulProcess

theorem electionWorkingPrinciplesRequiresLawfulprocess (lawfulProcess : Bool) :
    electionWorkingPrinciples true true lawfulProcess = lawfulProcess := by
  cases lawfulProcess <;> rfl

example : electionWorkingPrinciples true true true = true := by decide
example : electionWorkingPrinciples true true false = false := by decide
```

</details>

> 第三条　市人民代表大会代表，由区县（自治县）人民代表大会和中国人民解放军驻渝部队军人代表大会选举产生，每届任期五年。
> 区县（自治县）和乡、民族乡、镇的人民代表大会的代表，由选民直接选举产生，每届任期五年。

[第 3 条 · 代表选举方式及任期 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表选举方式及任期。市代表由区县人民代表大会及驻渝部队军人代表大会选举，区县和乡级代表由选民直选，两类任期均为五年 -/
inductive RepresentativeLevel where
  | municipality
  | districtOrTownship

inductive RepresentativeElection where
  | congressElection
  | directVoterElection

def representativeElection : RepresentativeLevel → RepresentativeElection
  | .municipality => .congressElection
  | .districtOrTownship => .directVoterElection

def representativeYears : Nat := 5

theorem electionMethodTerms :
    representativeElection .municipality = .congressElection ∧
    representativeElection .districtOrTownship = .directVoterElection ∧
    representativeYears = 5 := by
  exact ⟨rfl, rfl, rfl⟩

example : representativeElection .municipality = .congressElection := rfl
example : representativeElection .districtOrTownship ≠ .congressElection := by
  intro h
  cases h
```

</details>

> 第五条　每一选民或者代表在一次选举中只有一个投票权。

[第 5 条 · 单次投票权 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单次投票权。每一选民或代表在一次选举中只有一个投票权 -/
def oneVoteEntitlement (count : Nat) : Prop :=
  count = 1

theorem oneVoteEntitlementBoundary : oneVoteEntitlement 1 ∧ ¬ oneVoteEntitlement 0 ∧ ¬ oneVoteEntitlement 2 := by
  unfold oneVoteEntitlement
  decide

example : oneVoteEntitlement 1 := by unfold oneVoteEntitlement; decide
example : ¬ oneVoteEntitlement 0 := by unfold oneVoteEntitlement; decide
```

</details>

> 第十八条　区县（自治县）和乡、民族乡、镇的人民代表大会的代表名额分配到选区，按选区进行选举。

[第 18 条 · 代表名额分配和选举单位 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表名额分配和选举单位。区县及乡、民族乡、镇的代表名额分配到选区，按选区选举 -/
def constituencyElection (allocatedToConstituencies heldByConstituency : Bool) : Bool :=
  allocatedToConstituencies && heldByConstituency

theorem constituencyElectionRequiresHeldbyconstituency (heldByConstituency : Bool) :
    constituencyElection true heldByConstituency = heldByConstituency := by
  cases heldByConstituency <;> rfl

example : constituencyElection true true = true := by decide
example : constituencyElection true false = false := by decide
```

</details>

> 第十九条　选区的大小，按照每一选区选一至三名代表划分。

[第 19 条 · 选区应选代表人数 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选区应选代表人数。每个选区选举一至三名代表 -/
def constituencySeats (count : Nat) : Prop :=
  1 ≤ count ∧ count ≤ 3

theorem constituencySeatsBoundaries :
    constituencySeats 1 ∧ constituencySeats 3 ∧ ¬ constituencySeats 4 := by
  unfold constituencySeats
  decide

example : constituencySeats 2 := by unfold constituencySeats; decide
example : ¬ constituencySeats 0 := by unfold constituencySeats; decide
```

</details>

> 第二十一条　本行政区域内各选区每一代表所代表的人口数应当大体相等。

[第 21 条 · 同一区域代表人口原则 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一区域代表人口原则。同一行政区域内各选区每名代表所代表人口数应大体相等，输入为按原文标准作出的人口相近判断 -/
def representationBalance (sameAdministrativeArea approximatelyEqualPopulation : Bool) : Bool :=
  sameAdministrativeArea && approximatelyEqualPopulation

theorem representationBalanceRequiresApproximatelyequalpopulation (approximatelyEqualPopulation : Bool) :
    representationBalance true approximatelyEqualPopulation = approximatelyEqualPopulation := by
  cases approximatelyEqualPopulation <;> rfl

example : representationBalance true true = true := by decide
example : representationBalance true false = false := by decide
```

</details>

> 第二十六条　经医院鉴定或者精神病患者监护人书面证明不能行使选举权和被选举权的精神病患者，由选举委员会确认后，不列入选民名单；间歇性的精神病患者，应当进行登记，病发时应当暂时中止行使选举权利。

[第 26 条 · 名单处理决定程序 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名单处理决定程序。选取不能行使权利结论的名单程序，由医院鉴定或监护人书面证明并经选举委员会确认 -/
def electoralListExclusionProcedure (hospitalOpinionOrWrittenGuardianProof electionCommitteeConfirmation : Bool) : Bool :=
  hospitalOpinionOrWrittenGuardianProof && electionCommitteeConfirmation

theorem electoralListExclusionProcedureRequiresElectioncommitteeconfirmation (electionCommitteeConfirmation : Bool) :
    electoralListExclusionProcedure true electionCommitteeConfirmation = electionCommitteeConfirmation := by
  cases electionCommitteeConfirmation <;> rfl

example : electoralListExclusionProcedure true true = true := by decide
example : electoralListExclusionProcedure true false = false := by decide
```

</details>

> 第二十七条　下列人员准予行使选举权利，并进行选民登记：
> （一）被判处有期徒刑、拘役、管制而没有被剥夺政治权利的；
> （二）被羁押、正在受侦查、起诉、审判，人民检察院或者人民法院没有决定停止行使选举权利的；
> （三）正在取保候审或者被监视居住的；
> （四）正在受拘留处罚的；
> （五）其他未被剥夺政治权利的。
> 前款所列人员参加选举的方式，由选举委员会和执行机关共同决定，可以在投票站、流动票箱投票，或者委托有选举权的亲属、其他选民代为投票。被判处拘役、受拘留处罚的人，也可以在选举日回原选区参加选举。

[第 27 条 · 部分列明人员的登记 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部分列明人员的登记。被判处有期徒刑、拘役或管制而未被剥夺政治权利的，准予行使选举权利并登记 -/
def registrationAfterListedSentence (fixedTermDetentionOrPublicSurveillance politicalRightsRetained : Bool) : Bool :=
  fixedTermDetentionOrPublicSurveillance && politicalRightsRetained

theorem registrationAfterListedSentenceRequiresPoliticalrightsretained (politicalRightsRetained : Bool) :
    registrationAfterListedSentence true politicalRightsRetained = politicalRightsRetained := by
  cases politicalRightsRetained <;> rfl

example : registrationAfterListedSentence true true = true := by decide
example : registrationAfterListedSentence true false = false := by decide
```

</details>

> 第二十八条　因危害国家安全或者其他严重刑事犯罪被羁押，正在受侦查、起诉、审判的人，经人民检察院或者人民法院决定，在被羁押期间停止行使选举权利的，不进行选民登记。

[第 28 条 · 被羁押期间停止行使选举权利 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被羁押期间停止行使选举权利。羁押中的严重刑事案件人员经检察院或法院决定暂停行使选举权利时不登记 -/
def detentionRegistrationExclusion (detainedInCoveredSeriousCase investigationProsecutionOrTrial decisionToSuspend : Bool) : Bool :=
  detainedInCoveredSeriousCase && investigationProsecutionOrTrial && decisionToSuspend

theorem detentionRegistrationExclusionRequiresDecisiontosuspend (decisionToSuspend : Bool) :
    detentionRegistrationExclusion true true decisionToSuspend = decisionToSuspend := by
  cases decisionToSuspend <;> rfl

example : detentionRegistrationExclusion true true true = true := by decide
example : detentionRegistrationExclusion true true false = false := by decide
```

</details>

> 第四十五条　选举人对于代表候选人可以投赞成票，可以投反对票，可以另选其他任何选民，也可以弃权。

[第 45 条 · 选举人表决方式 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举人表决方式。赞成、反对、弃权及另选符合选民身份者是条文列明的方式 -/
inductive VoterChoice where
  | approve
  | oppose
  | abstain
  | other (isVoter : Bool)

def allowedChoice : VoterChoice → Bool
  | .approve | .oppose | .abstain => true
  | .other isVoter => isVoter

theorem alternativeChoiceRequiresVoter (isVoter : Bool) :
    allowedChoice (.other isVoter) = true ↔ isVoter = true := Iff.rfl

example : allowedChoice (.other true) = true := by decide
example : allowedChoice (.other false) = false := by decide
```

</details>

> 第四十八条　每次选举所投的票数，多于投票人数的无效，等于或者少于投票人数的有效。
> 每一选票所选的人数，多于规定应选代表人数的作废，等于或者少于规定应选代表人数的有效。

[第 48 条 · 票数及单票选举人数 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L205)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 票数及单票选举人数。总票数不得多于投票人数，每票所选人数不得多于应选人数 -/
def validTotalBallots (ballots voters : Nat) : Prop :=
  ballots ≤ voters

def validBallotSelections (chosen seats : Nat) : Prop :=
  chosen ≤ seats

theorem ballotCountEqualityBoundary (voters seats : Nat) :
    validTotalBallots voters voters ∧ validBallotSelections seats seats :=
  ⟨Nat.le_refl _, Nat.le_refl _⟩

example : validTotalBallots 100 100 ∧ validBallotSelections 3 3 := by
  unfold validTotalBallots validBallotSelections
  decide
example : ¬ validTotalBallots 101 100 ∧ ¬ validBallotSelections 4 3 := by
  unfold validTotalBallots validBallotSelections
  decide
```

</details>

> 第四十九条　选民直接选举人民代表大会代表时，选区全体选民的过半数参加投票，选举有效。代表候选人或者其他选民获得参加投票的选民过半数的选票，始得当选。
> 市和区县（自治县）人民代表大会选举上一级人民代表大会代表时，代表候选人或者其他选民获得全体代表过半数的选票，始得当选。

[第 49 条 · 直接和间接选举的过半数 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L228)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接和间接选举的过半数。直选需过半数参加投票，候选人需获参加投票的选民过半数票。间接选举以全体代表为分母。 -/
def strictMajority (support denominator : Nat) : Prop :=
  denominator < 2 * support

def directElectionWin (eligible participating support : Nat) : Prop :=
  strictMajority participating eligible ∧ strictMajority support participating

def congressElectionWin (allDelegates support : Nat) : Prop :=
  strictMajority support allDelegates

theorem exactHalfInsufficient (half : Nat) :
    ¬ congressElectionWin (2 * half) half := Nat.lt_irrefl _

example : directElectionWin 100 60 31 ∧ congressElectionWin 100 51 := by
  unfold directElectionWin congressElectionWin strictMajority
  decide
example : ¬ directElectionWin 100 50 30 ∧ ¬ congressElectionWin 100 50 := by
  unfold directElectionWin congressElectionWin strictMajority
  decide
```

</details>

> 第五十七条　罢免代表采用无记名投票的方式表决。

[第 57 条 · 罢免表决形式 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L253)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罢免表决形式。罢免代表采用无记名投票方式表决 -/
def recallVotingMethod (recallConcernsRepresentative secretBallot : Bool) : Bool :=
  recallConcernsRepresentative && secretBallot

theorem recallVotingMethodRequiresSecretballot (secretBallot : Bool) :
    recallVotingMethod true secretBallot = secretBallot := by
  cases secretBallot <;> rfl

example : recallVotingMethod true true = true := by decide
example : recallVotingMethod true false = false := by decide
```

</details>

> 第六十三条　有下列行为之一，破坏选举，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》实施处罚；构成犯罪的，依法追究刑事责任：
> （一）以金钱或者其他财物贿赂选民或者代表，妨害选民和代表自由行使选举权和被选举权的；
> （二）以暴力、威胁、欺骗或者其他非法手段妨害选民和代表自由行使选举权和被选举权的；
> （三）伪造选举文件、虚报选举票数或者有其他违法行为的；
> （四）对于控告、检举选举中违法行为的人，或者对于提出要求罢免代表的人进行压制、报复的。
> 国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
> 以本条第一款所列违法行为当选的，其当选无效。

[第 63 条 · 违法当选效力 · 查看 Lean 形式化](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L268)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法当选效力。通过第一款所列破坏选举违法行为当选的，其当选无效 -/
def unlawfulElectionInvalidity (coveredElectoralViolation electedThroughViolation : Bool) : Bool :=
  coveredElectoralViolation && electedThroughViolation

theorem unlawfulElectionInvalidityRequiresElectedthroughviolation (electedThroughViolation : Bool) :
    unlawfulElectionInvalidity true electedThroughViolation = electedThroughViolation := by
  cases electedThroughViolation <;> rfl

example : unlawfulElectionInvalidity true true = true := by decide
example : unlawfulElectionInvalidity true false = false := by decide
```

</details>

### [重庆市实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab)

索引公布日 2016-09-29，施行日 2016-09-29。

> 第九条　农业技术推广实行以国家农业技术推广机构为主，农业科研单位、有关院校及群众性科技组织、农民技术员相结合的推广体系。

[第 9 条 · 农业技术推广体制 · 查看 Lean 形式化](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业技术推广体制。国家推广机构为主，并结合科研院校、群众科技组织和农民技术员。 -/
def agriculturalExtensionGovernance (nationalExtensionAgenciesLead researchAndEducationalBodiesParticipate communityScienceOrganizationsParticipate farmerTechniciansParticipate : Bool) : Bool :=
  nationalExtensionAgenciesLead && researchAndEducationalBodiesParticipate && communityScienceOrganizationsParticipate && farmerTechniciansParticipate

theorem agriculturalExtensionGovernanceIff (nationalExtensionAgenciesLead researchAndEducationalBodiesParticipate communityScienceOrganizationsParticipate farmerTechniciansParticipate : Bool) :
    agriculturalExtensionGovernance nationalExtensionAgenciesLead researchAndEducationalBodiesParticipate communityScienceOrganizationsParticipate farmerTechniciansParticipate = true ↔ nationalExtensionAgenciesLead = true ∧ researchAndEducationalBodiesParticipate = true ∧ communityScienceOrganizationsParticipate = true ∧ farmerTechniciansParticipate = true := by
  simp [agriculturalExtensionGovernance, Bool.and_eq_true, and_assoc]

example : agriculturalExtensionGovernance true true true true = true := by decide
example : agriculturalExtensionGovernance false true true true = false := by decide
example : agriculturalExtensionGovernance true false true true = false := by decide
example : agriculturalExtensionGovernance true true false true = false := by decide
example : agriculturalExtensionGovernance true true true false = false := by decide
```

</details>

> 第十五条　国家农业技术推广机构中专业技术人员的比重应不低于百分之八十。其专业技术人员，应当具有中等以上有关专业学历，或者经县级以上农业技术推广行政部门培训考核，达到相应的专业技术水平。
> 乡、镇农业技术推广机构招聘人员，应选聘具有农民助理技师以上职称的人员。
> 村农业技术推广人员，应具有农民技术员以上的职称。

[第 15 条 · 国家农业技术推广机构的人员结构和专业资格 · 查看 Lean 形式化](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家农业技术推广机构的人员结构和专业资格。专业技术人员比例至少百分之八十，个人须有中等以上有关专业学历，或经县级以上主管部门培训考核达到相应技术水平。 -/
def StaffQualifications (relevantDiploma countyTraining passedAssessment : Bool) : Prop :=
  relevantDiploma = true ∨ (countyTraining = true ∧ passedAssessment = true)

def StaffingRequirements (technical total : Nat) (allTechnicalStaffQualified : Bool) : Prop :=
  0 < total ∧ technical ≤ total ∧ 4 * total ≤ 5 * technical ∧
    allTechnicalStaffQualified = true

theorem staffing_meets_eighty_percent {technical total : Nat} {qualified : Bool}
    (h : StaffingRequirements technical total qualified) :
    4 * total ≤ 5 * technical := h.2.2.1

example : StaffingRequirements 8 10 true := by
  unfold StaffingRequirements
  decide

example : ¬ StaffingRequirements 7 10 true := by
  unfold StaffingRequirements
  decide
```

</details>

> 第十七条　国家农业技术推广机构应当建立试验、示范基地，具备必备的仪器设备、服务设施和培训场所等。企业、事业单位和社会团体、个人从事农业技术推广工作的，必须具备相应的设施、设备和资金。

[第 17 条 · 企业、事业单位、社会团体及个人从事农业技术推广 · 查看 Lean 形式化](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业、事业单位、社会团体及个人从事农业技术推广。须同时具备相应设施、设备和资金。 -/
def HasPromotionResources (facilities equipment funding : Bool) : Prop :=
  facilities = true ∧ equipment = true ∧ funding = true

theorem resources_include_equipment_and_funding {facilities equipment funding : Bool}
    (h : HasPromotionResources facilities equipment funding) :
    equipment = true ∧ funding = true := h.2

example : HasPromotionResources true true true := by
  unfold HasPromotionResources
  decide

example : ¬ HasPromotionResources true true false := by
  unfold HasPromotionResources
  decide
```

</details>

> 第二十条　市、区县（自治县）农业技术推广行政部门组织设立农业新技术审定委员会，负责本行政区域内的农业新技术和引进技术的审定。农业新技术审定的具体办法，由市农业技术推广行政部门制定。
> 审定通过的农业新技术，由市、区县（自治县）农业技术推广行政部门公布。未经审定通过和公布的农业技术，不得推广。

[第 20 条 · 农业新技术推广的审定与公布 · 查看 Lean 形式化](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业新技术推广的审定与公布。农业新技术须经审定通过并由有权主管部门公布才满足本条推广门槛。 -/
def MeetsPublicationRequirement (approved publishedByAuthority : Bool) : Prop :=
  approved = true ∧ publishedByAuthority = true

theorem unpublished_technology_fails_requirement {approved : Bool} :
    ¬ MeetsPublicationRequirement approved false :=
  fun h => Bool.noConfusion h.2

example : MeetsPublicationRequirement true true := by
  unfold MeetsPublicationRequirement
  decide

example : ¬ MeetsPublicationRequirement false true := by
  unfold MeetsPublicationRequirement
  decide
```

</details>

> 第二十一条　国家农业技术推广机构向农业劳动者推广农业技术，除本条第二款规定外，实行无偿服务。
> 农业技术推广机构、农业科研单位、有关院校以及科技人员，以技术转让、技术服务、技术承包、技术入股等形式提供农业技术的，可以实行有偿服务，其合法收入受法律保护。实行有偿服务的农业技术推广，当事人各方应当订立合同，约定各自的权利和义务。

[第 21 条 · 国家农业技术推广机构向农业劳动者提供有偿技术推广 · 查看 Lean 形式化](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家农业技术推广机构向农业劳动者提供有偿技术推广。有偿服务须属于第二款列举等形式并订立合同约定各方权利义务。 -/
def MeetsPaidPromotionConditions (coveredService contractAllocatesRightsAndDuties : Bool) : Prop :=
  coveredService = true ∧ contractAllocatesRightsAndDuties = true

theorem paid_promotion_requires_contract {covered : Bool} :
    ¬ MeetsPaidPromotionConditions covered false :=
  fun h => Bool.noConfusion h.2

example : MeetsPaidPromotionConditions true true := by
  unfold MeetsPaidPromotionConditions
  decide

example : ¬ MeetsPaidPromotionConditions true false := by
  unfold MeetsPaidPromotionConditions
  decide
```

</details>

> 第三十一条　乡、镇农业技术推广机构的试验基地、推广服务设施、生产资料及其他资产，由国家投资购置的属国家所有；由乡、镇农业技术推广机构购置的，属乡、镇农业技术推广机构所有。

[第 31 条 · 乡镇推广资产权属 · 查看 Lean 形式化](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇推广资产权属。国家投资购置归国家，机构自行购置归乡镇机构。科目1表示国家、2表示乡镇单位。 -/
inductive ExtensionAssetPurchase where
  | stateFunded | townshipAgencyPurchased
  deriving DecidableEq
def extensionAssetOwner : ExtensionAssetPurchase → Nat
  | .stateFunded => 1
  | .townshipAgencyPurchased => 2
theorem extensionAssetOwnerClassification : extensionAssetOwner .stateFunded = 1 := by rfl
example : extensionAssetOwner .stateFunded = 1 := by decide
example : extensionAssetOwner .townshipAgencyPurchased ≠ 1 := by decide
```

</details>

> 第三十四条　违反本办法第二十条规定，推广未经审定通过的农业新技术和引进技术的，由市、区县（自治县）农业技术推广行政部门责令立即停止，没收违法所得，可以并处违法所得二至五倍的罚款，造成损失的，依法承担赔偿责任。

[第 34 条 · 推广未经审定通过的农业新技术和引进技术 · 查看 Lean 形式化](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推广未经审定通过的农业新技术和引进技术。责令立即停止并没收违法所得，可并处违法所得二至五倍罚款，造成损失的依法赔偿。 -/
def FineWithinRange (unlawfulProceeds fine : Nat) : Prop :=
  2 * unlawfulProceeds ≤ fine ∧ fine ≤ 5 * unlawfulProceeds

theorem optional_fine_has_minimum {proceeds fine : Nat}
    (h : FineWithinRange proceeds fine) : 2 * proceeds ≤ fine := h.1

example : FineWithinRange 100 500 := by
  unfold FineWithinRange
  decide

example : ¬ FineWithinRange 100 501 := by
  unfold FineWithinRange
  decide
```

</details>

### [重庆市实施《中华人民共和国国家通用语言文字法》办法](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a)

国家库快照版本 4028855b61cc679a0161cc7b23b2005a。

> 第五条　国家机关工作人员在会议、接受媒体采访等面向公众的发言及公务活动中，应当使用普通话。
> 国家机关、社会团体和企事业单位的名称牌、标牌、指示牌、电子屏幕、标语、公文、印章等应当使用规范汉字。

[第 5 条 · 第五条第一款 · 查看 Lean 形式化](重庆市实施《中华人民共和国国家通用语言文字法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条第一款。国家机关工作人员面向公众发言或在公务活动中应当使用普通话 -/
def mandarinForOfficialSpeech (official publicSpeech onOfficialDuty : Bool) : Bool :=
  official && (publicSpeech || onOfficialDuty)

theorem officialSpeechRequirement (publicSpeech onOfficialDuty : Bool) :
    mandarinForOfficialSpeech true publicSpeech onOfficialDuty =
      (publicSpeech || onOfficialDuty) := by
  rfl

example : mandarinForOfficialSpeech true false true = true := by decide
example : mandarinForOfficialSpeech false true true = false := by decide
example : mandarinForOfficialSpeech true false false = false := by decide
```

</details>

> 第八条　以汉语文出版的各类图书、报纸、期刊、电子和网络出版物、音像制品等出版物的报头（名）、刊名、封皮、内文、广告等应当使用规范汉字，音像制品、有声的电子和网络出版物等应当使用普通话。
> 新闻出版部门应当将国家通用语言文字的使用情况作为出版物编校质量考评和检查的内容，作为评选优秀出版物的重要条件,但符合本办法第二条第二款、第三款规定的出版物除外。

[第 8 条 · 第八条第二款 · 查看 Lean 形式化](重庆市实施《中华人民共和国国家通用语言文字法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第二款。出版物语言文字使用通常纳入编校质量考评检查和优秀出版物评选，符合第二条第二款或第三款的出版物除外 -/
def assessPublicationLanguage (minorityLanguageException otherArticleTwoException : Bool) :
    Bool :=
  !(minorityLanguageException || otherArticleTwoException)

theorem publicationException (minority other : Bool) :
    assessPublicationLanguage minority other = false ↔ minority = true ∨ other = true := by
  cases minority <;> cases other <;> decide

example : assessPublicationLanguage false false = true := by decide
example : assessPublicationLanguage true false = false := by decide
example : assessPublicationLanguage false true = false := by decide
```

</details>

> 第十条　鼓励公民使用普通话，努力提高普通话水平。1954年1月1日以后出生的下列人员，其普通话水平应当逐步达到相应的等级标准：
> （一）国家机关工作人员的普通话达到三级甲等水平；
> （二）学校、幼儿园及其他教育机构的教师的普通话达到二级以上水平，其中语文教师和对外汉语教学教师的普通话达到二级甲等水平，担任普通话教学的教师普通话达到一级水平；
> （三）广播电视播出机构的播音员、节目主持人和影视话剧演员的普通话达到一级水平，其中市级电台、电视台播音员和节目主持人的普通话达到一级甲等水平；
> （四）公共服务行业中的播音员、解说员、导游员、话务员等岗位人员的普通话达到二级水平；
> （五）大学、中等职业学校学生毕业时的普通话达到三级甲等以上水平，其中教师教育类汉语言文学专业学生毕业时的普通话达到二级甲等水平，教师教育类其他专业学生以及非教师教育类与口语表达密切相关的专业的学生，毕业时的普通话达到二级水平。

[第 10 条 · 第十条第二、三项 · 查看 Lean 形式化](重庆市实施《中华人民共和国国家通用语言文字法》办法.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条第二、三项。1954年1月1日以后出生的教育机构教师及相关广电影视人员逐步达到对应等级 -/
inductive LanguageRole where
  | generalTeacher | chineseTeacher | chineseAsForeignLanguageTeacher | mandarinTeacher
  | broadcasterHostOrActor | municipalBroadcasterOrHost
  deriving DecidableEq

inductive GradeTarget where
  | levelTwoOrAbove | levelTwoA | levelOne | levelOneA
  deriving DecidableEq

def mandarinGradeTarget (birthDateYYYYMMDD : Nat) (role : LanguageRole) :
    Option GradeTarget :=
  if birthDateYYYYMMDD > 19540101 then
    some (match role with
      | .generalTeacher => .levelTwoOrAbove
      | .chineseTeacher | .chineseAsForeignLanguageTeacher => .levelTwoA
      | .mandarinTeacher | .broadcasterHostOrActor => .levelOne
      | .municipalBroadcasterOrHost => .levelOneA)
  else none

theorem mandarinGradeAfterCutoff (date : Nat) (later : date > 19540101) :
    mandarinGradeTarget date .municipalBroadcasterOrHost = some .levelOneA ∧
    mandarinGradeTarget date .broadcasterHostOrActor = some .levelOne := by
  simp [mandarinGradeTarget, later]

example : mandarinGradeTarget 19540102 .chineseTeacher = some .levelTwoA := by decide
example : mandarinGradeTarget 19540101 .chineseTeacher = none := by decide
example : mandarinGradeTarget 19750521 .mandarinTeacher = some .levelOne := by decide
```

</details>

> 第十四条　违反本办法第五条、第六条第一款和第二款、第七条、第八条第一款和第九条第二款规定的，属于单位责任的，由语言文字工作部门责令改正；拒不改正的，予以通报批评。属于个人责任的，由其所在单位予以批评教育；拒不改正的，由其所在单位作出处理。
> 违反本办法第十一条第一款规定的，由民政部门责令改正；拒不改正的，依据有关法律、法规进行处理。
> 违反本办法第十二条规定的，由工商部门责令改正；拒不改正的，依据有关法律、法规进行处理。
> 违反本办法第十三条规定的，由质量技术监督部门责令改正。

[第 14 条 · 第十四条第一款 · 查看 Lean 形式化](重庆市实施《中华人民共和国国家通用语言文字法》办法.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条第一款。所列违规按单位责任或个人责任分别确定纠正或教育措施，拒不改正时分别适用后续措施 -/
inductive LanguageProvision where
  | articleFive | articleSixFirstOrSecond | articleSeven | articleEightFirst
  | articleNineSecond | other
  deriving DecidableEq

inductive LanguageEnforcement where
  | orderCorrection | publicCriticism | educationByEmployer | actionByEmployer
  deriving DecidableEq

def listedViolationMeasure (provision : LanguageProvision) (unitResponsible refuses : Bool) :
    Option LanguageEnforcement :=
  match provision with
  | .other => none
  | _ =>
    match unitResponsible, refuses with
    | true, false => some .orderCorrection
    | true, true => some .publicCriticism
    | false, false => some .educationByEmployer
    | false, true => some .actionByEmployer

theorem listedViolationRefusal (provision : LanguageProvision) (listed : provision ≠ .other) :
    listedViolationMeasure provision true true = some .publicCriticism ∧
    listedViolationMeasure provision false true = some .actionByEmployer := by
  cases provision <;> simp_all [listedViolationMeasure]

example : listedViolationMeasure .articleNineSecond true false = some .orderCorrection := by decide
example : listedViolationMeasure .other true true = none := by decide
example : listedViolationMeasure .articleSixFirstOrSecond false true = some .actionByEmployer := by decide
```

</details>

### [重庆市实施《中华人民共和国国旗法》办法](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798)

索引公布日 2020-12-03，施行日 2021-01-01。

> 第二十四条　在公共场合故意以焚烧、毁损、涂划、玷污、践踏等方式侮辱国旗的，根据情节轻重，依法追究行政责任或者刑事责任。

[第 24 条 · 侮辱国旗责任触发 · 查看 Lean 形式化](重庆市实施《中华人民共和国国旗法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 侮辱国旗责任触发。公共场合故意以法定方式侮辱国旗触发责任，行政或刑事后果依法按情节确定。 -/
def flagDesecrationLiability (publicPlace deliberate coveredInsult : Bool) : Bool :=
  publicPlace && deliberate && coveredInsult
theorem flagDesecrationLiabilityIff (publicPlace deliberate coveredInsult : Bool) :
    flagDesecrationLiability publicPlace deliberate coveredInsult = true ↔
    publicPlace = true ∧ deliberate = true ∧ coveredInsult = true := by
  simp [flagDesecrationLiability, Bool.and_eq_true, and_assoc]
example : flagDesecrationLiability true true true = true := by decide
example : flagDesecrationLiability false true true = false := by decide
```

</details>

### [重庆市实施《中华人民共和国教师法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9)

索引公布日 2000-07-29。

> 第七条　按照国家规定，实行教师资格制度。
> 教师资格的取得和认定、丧失和撤销按照教师法、《教师资格条例》的有关规定办理。
> 逐步开展面向社会认定教师资格的工作，拓宽教师来源渠道。
> 取得教师资格的人员首次任教时，应当有试用期，其时间不超过一年，但国家另有规定的除外。

[第 7 条 · 首次任教的试用期 · 查看 Lean 形式化](重庆市实施《中华人民共和国教师法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首次任教的试用期。取得教师资格且首次任教时，在国家无另行规定的情形下，应设置不超过一年的试用期。 -/
def passesOrdinaryProbationCheck
    (qualified firstAppointment nationalException : Bool) (months : Option Nat) : Bool :=
  if qualified && firstAppointment && !nationalException then
    match months with
    | some duration => decide (duration ≤ 12)
    | none => false
  else true

theorem oneYearProbationFitsOrdinaryRule :
    passesOrdinaryProbationCheck true true false (some 12) = true := by decide

example : passesOrdinaryProbationCheck true true false (some 13) = false := by decide
example : passesOrdinaryProbationCheck true true false none = false := by decide
example : passesOrdinaryProbationCheck true true true (some 13) = true := by decide
```

</details>

> 第八条　学校逐步实行教师聘任制。聘任教师遵循公开、公正、公平、竞争、择优的原则，由学校和教师签订聘任合同，明确规定双方的权利、义务和教师应享受的待遇。
> 中小学校和中等专业学校经县以上教育行政部门或者其主管部门审批，可面向社会公开招聘教师；高等学校依法自主聘任教师。

[第 8 条 · 中小学校和中等专业学校的公开招聘 · 查看 Lean 形式化](重庆市实施《中华人民共和国教师法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学校和中等专业学校的公开招聘。相关学校经县级以上教育行政部门或其主管部门审批，可以面向社会公开招聘教师。 -/
inductive PublicRecruitmentSchool where
  | primaryOrSecondary
  | secondarySpecialized
  | other

def mayRecruitPubliclyUnderParagraph (school : PublicRecruitmentSchool)
    (countyOrHigherEducationApproval competentDepartmentApproval : Bool) : Bool :=
  match school with
  | .primaryOrSecondary | .secondarySpecialized =>
      countyOrHigherEducationApproval || competentDepartmentApproval
  | .other => false

theorem competentDepartmentApprovalSuffices :
    mayRecruitPubliclyUnderParagraph .secondarySpecialized false true = true := by decide

example : mayRecruitPubliclyUnderParagraph .primaryOrSecondary true false = true := by decide
example : mayRecruitPubliclyUnderParagraph .primaryOrSecondary false false = false := by decide
example : mayRecruitPubliclyUnderParagraph .other true true = false := by decide
```

</details>

> 第十二条　各级人民政府和有关行政部门应当定期对优秀教师给予表彰和奖励。
> 对从事学校教育、教学工作满三十年的教职工，由市人民政府授予荣誉证书。
> 各级人民政府应当支持和鼓励社会组织或者个人向依法成立的奖励教师的基金组织捐助资金，对教师进行奖励。

[第 12 条 · 市人民政府授予荣誉证书 · 查看 Lean 形式化](重庆市实施《中华人民共和国教师法》办法.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府授予荣誉证书。从事学校教育、教学工作满三十年的教职工，由市人民政府授予荣誉证书。 -/
def qualifiesForMunicipalHonorCertificate
    (schoolStaff : Bool) (schoolEducationTeachingYears : Nat) : Bool :=
  schoolStaff && decide (30 ≤ schoolEducationTeachingYears)

theorem thirtyYearsQualifyForHonorCertificate :
    qualifiesForMunicipalHonorCertificate true 30 = true := by decide

example : qualifiesForMunicipalHonorCertificate true 31 = true := by decide
example : qualifiesForMunicipalHonorCertificate true 29 = false := by decide
example : qualifiesForMunicipalHonorCertificate false 30 = false := by decide
```

</details>

> 第十七条　各级人民政府应当按时足额发放教师退休金。
> 教龄男满三十年，女满二十五年的中小学教师享受百分之百的退休金待遇；有条件的其他学校也可以对退休教师有原有退休金的基础上给予补贴。

[第 17 条 · 中小学教师百分之百退休金待遇 · 查看 Lean 形式化](重庆市实施《中华人民共和国教师法》办法.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学教师百分之百退休金待遇。中小学教师教龄男满三十年、女满二十五年时，享受百分之百的退休金待遇。 -/
inductive PensionTeachingThreshold where
  | male
  | female

def qualifiesForFullTeacherPension (primaryOrSecondaryTeacher : Bool)
    (threshold : PensionTeachingThreshold) (teachingYears : Nat) : Bool :=
  let minimumYears := match threshold with
    | .male => 30
    | .female => 25
  primaryOrSecondaryTeacher && decide (minimumYears ≤ teachingYears)

theorem twentyFiveYearsDistinguishesPensionThresholds :
    qualifiesForFullTeacherPension true .female 25 = true ∧
    qualifiesForFullTeacherPension true .male 25 = false := by decide

example : qualifiesForFullTeacherPension true .male 30 = true := by decide
example : qualifiesForFullTeacherPension true .female 24 = false := by decide
example : qualifiesForFullTeacherPension false .female 30 = false := by decide
```

</details>

> 第二十条　教师对学校侵犯其合法权益的行为，或者对学校作出的处理不服，可以向市或区县（自治县）教育行政部门提出申诉。教育行政部门应当在接到申诉的三十日内作出处理。
> 教师对人民政府有关行政部门侵犯其合法权益的行为，可以向同级人民政府或者上一级人民政府有关行政部门提出申诉，同级人民政府或者上一级人民政府有关行政部门应当在三十日内作出处理。属于行政复议、行政诉讼受案范围的，可以依法申请行政复议或提起行政诉讼。

[第 20 条 · 针对学校行为或处理的教师申诉及教育行政部门处理期限 · 查看 Lean 形式化](重庆市实施《中华人民共和国教师法》办法.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 针对学校行为或处理的教师申诉及教育行政部门处理期限。教师因学校侵犯其合法权益或不服学校作出的处理，可以向市或区县（自治县）教育行政部门申诉。教育行政部门应当在接到申诉后三十日内作出处理。 -/
def schoolAppealMeetsGrounds
    (teacher schoolInfringesRights disputesSchoolDecision : Bool) : Bool :=
  teacher && (schoolInfringesRights || disputesSchoolDecision)

def schoolAppealProcessedWithinDeadline (daysSinceReceipt : Nat) : Bool :=
  decide (daysSinceReceipt ≤ 30)

theorem schoolAppealProcessedOnDayThirty :
    schoolAppealMeetsGrounds true false true = true ∧
    schoolAppealProcessedWithinDeadline 30 = true := by decide

example : schoolAppealMeetsGrounds true true false = true := by decide
example : schoolAppealMeetsGrounds true false false = false := by decide
example : schoolAppealProcessedWithinDeadline 31 = false := by decide
```

</details>

### [重庆市实施《中华人民共和国母婴保健法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5)

索引公布日 2018-07-26，施行日 2018-07-26。

> 第二条　母婴保健工作以保健为中心，以保障生殖健康为目的，实行保健和临床相结合，面向基层和预防为主的方针。
> 母婴保健事业的投入以国家为主，集体、个人共同参与。

[第 2 条 · 母婴保健事业的投入主体 · 查看 Lean 形式化](重庆市实施《中华人民共和国母婴保健法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 母婴保健事业的投入主体。投入以国家为主，集体和个人共同参与。 -/
def fundingPattern (statePrimary collectiveParticipates individualParticipates : Bool) : Bool :=
  statePrimary && collectiveParticipates && individualParticipates

theorem individual_participation_required (state collective : Bool) :
    fundingPattern state collective false = false := by
  cases state <;> cases collective <;> rfl

example : fundingPattern true true true = true := rfl
example : fundingPattern true false true = false := rfl
```

</details>

> 第十五条　医疗保健机构应当在卫生行政部门划定的服务区域内，为孕妇、产妇、围产儿提供孕产期系统保健服务，其主要服务内容包括：
> （一）为育龄妇女和孕产期提供孕育健康后代和防治遗传性疾病、地方病的医学指导与咨询；
> （二）为孕产妇建立孕产妇系统保健手册（卡），定期为孕产妇进行产前检查，记录检查结果；
> （三）为孕产妇提供卫生、营养、心理等方面的咨询和指导；
> （四）筛查高危孕妇并对其进行重点监护；
> （五）做好科学接生和新生儿复苏，以及产时、产后保健，降低孕产妇、围产儿的发病率和死亡率；
> （六）为产妇进行定期产后访视；
> （七）提供避孕、科学育儿等方面的咨询和指导；
> （八）市以上卫生行政部门规定的其他服务内容。

[第 15 条 · 服务地域和服务对象 · 查看 Lean 形式化](重庆市实施《中华人民共和国母婴保健法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务地域和服务对象。卫生行政部门划定区域内的孕妇、产妇和围产儿属于机构服务对象。 -/
inductive Recipient where
  | pregnant | postpartum | perinatalInfant | other

def coveredRecipient (inAssignedArea : Bool) : Recipient → Bool
  | .pregnant | .postpartum | .perinatalInfant => inAssignedArea
  | .other => false

theorem outside_area_excluded (recipient : Recipient) :
    coveredRecipient false recipient = false := by
  cases recipient <;> rfl

example : coveredRecipient true .perinatalInfant = true := rfl
example : coveredRecipient true .other = false := rfl
```

</details>

> 第十七条　生育过严重缺陷患儿的妇女，或者夫妻一方属遗传性疾病可疑者，妊娠前应当到市卫生行政部门审批的医疗保健机构进行医学检查和咨询。

[第 17 条 · 机构审批与时间条件 · 查看 Lean 形式化](重庆市实施《中华人民共和国母婴保健法》办法.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构审批与时间条件。条文指定由市卫生行政部门审批的医疗保健机构，并规定妊娠前的时间要求。 -/
def timingAndInstitution (beforePregnancy cityHealthApproved : Bool) : Bool :=
  beforePregnancy && cityHealthApproved

theorem prior_timing_without_approval_insufficient :
    timingAndInstitution true false = false := rfl

example : timingAndInstitution true true = true := rfl
example : timingAndInstitution false true = false := rfl
```

</details>

> 第二十六条　卫生行政部门应逐步建立新生儿疾病筛查制度，医疗保健机构应逐步开展新生儿疾病筛查服务工作。

[第 26 条 · 筛查制度建设与服务开展的行政分工 · 查看 Lean 形式化](重庆市实施《中华人民共和国母婴保健法》办法.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 筛查制度建设与服务开展的行政分工。卫生行政部门逐步建立制度，医疗保健机构逐步开展服务。 -/
inductive Actor where
  | healthAdministration | careInstitution
inductive Duty where
  | establishSystem | provideServices

def gradualDuty : Actor → Duty
  | .healthAdministration => .establishSystem
  | .careInstitution => .provideServices

theorem different_rollout_roles :
    gradualDuty .healthAdministration ≠ gradualDuty .careInstitution := by
  intro h
  cases h

example : gradualDuty .healthAdministration = .establishSystem := rfl
example : gradualDuty .careInstitution ≠ .establishSystem := by
  intro h
  cases h
```

</details>

### [重庆市实施《中华人民共和国民族区域自治法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428)

索引公布日 2007-07-29，施行日 2007-10-01。

> 第四十二条　黔江区比照民族自治地方适用本办法有关优惠政策的规定。

[第 42 条 · 优惠政策的参照适用 · 查看 Lean 形式化](重庆市实施《中华人民共和国民族区域自治法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优惠政策的参照适用。黔江区比照民族自治地方适用本办法优惠政策。 -/
def qianjiangPreferentialPolicyScope (inQianjiang concernsApplicablePreferentialPolicy : Bool) : Bool :=
  inQianjiang && concernsApplicablePreferentialPolicy

theorem qianjiangPreferentialPolicyScopeIff (inQianjiang concernsApplicablePreferentialPolicy : Bool) :
    qianjiangPreferentialPolicyScope inQianjiang concernsApplicablePreferentialPolicy = true ↔ inQianjiang = true ∧ concernsApplicablePreferentialPolicy = true := by
  simp [qianjiangPreferentialPolicyScope, Bool.and_eq_true]

example : qianjiangPreferentialPolicyScope true true = true := by decide
example : qianjiangPreferentialPolicyScope false true = false := by decide
example : qianjiangPreferentialPolicyScope true false = false := by decide
```

</details>

### [重庆市实施《中华人民共和国水土保持法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384)

索引公布日 2018-07-26，施行日 2018-07-26。

> 第三十四条　生产建设项目在建设过程中发生的水土保持费用，从基本建设投资中列支；在生产过程中发生的水土保持费用，从企业成本费用中列支。

[第 34 条 · 水土保持费用列支 · 查看 Lean 形式化](重庆市实施《中华人民共和国水土保持法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持费用列支。生产建设项目建设阶段发生的费用列基建投资，生产阶段发生的费用列企业成本。 -/
inductive ProjectPhase where
  | construction | production
inductive ConservationExpenseAccount where
  | capitalConstructionInvestment | enterpriseOperatingCost
  deriving DecidableEq
def conservationExpenseAccount : ProjectPhase → ConservationExpenseAccount
  | .construction => .capitalConstructionInvestment
  | .production => .enterpriseOperatingCost
theorem constructionConservationExpenseAllocation :
    conservationExpenseAccount .construction = .capitalConstructionInvestment := by rfl
example : conservationExpenseAccount .production = .enterpriseOperatingCost := by decide
example : conservationExpenseAccount .production ≠ .capitalConstructionInvestment := by decide
```

</details>

### [重庆市实施《中华人民共和国渔业法》办法](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73)

索引公布日 2024-05-30，施行日 2024-05-30。

> 第二十九条　在渔业水域或与其相邻的区域，进行爆破、勘探、施工作业、销毁爆炸物等，对渔业资源有影响的，作业单位应当采取相应措施，防止或者减少对渔业资源的损害，造成渔业资源损失的，应当赔偿。
> 因卫生防疫和驱除病虫害等需向渔业水域投放药物的，实施单位应当采取措施，防止或者减少对渔业资源的损害。

[第 29 条 · 保护渔业资源与赔偿 · 查看 Lean 形式化](重庆市实施《中华人民共和国渔业法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护渔业资源与赔偿。水域或邻近区域相关作业如影响渔业资源，须防止减损，造成损失须赔偿；卫生防疫或除害等投放活动同样须采取保护措施。仅建模义务触发。 -/
def fisheryWorkObligations (inOrNearFishery qualifyingWork affectsResources causesLoss : Bool) :
    Bool × Bool :=
  (inOrNearFishery && qualifyingWork && affectsResources,
   inOrNearFishery && qualifyingWork && affectsResources && causesLoss)
def fisheryTreatmentMitigationRequired (fisheryWaters qualifyingHealthOrPestTreatment : Bool) : Bool :=
  fisheryWaters && qualifyingHealthOrPestTreatment
theorem fisheryResourceProtectionAndCompensation :
    fisheryWorkObligations true true true true = (true, true) := by rfl
example : fisheryWorkObligations true true true false = (true, false) := by decide
example : fisheryWorkObligations false true true true = (false, false) := by decide
example : fisheryTreatmentMitigationRequired true false = false := by decide
```

</details>

### [重庆市实施《中华人民共和国职业教育法》办法](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140)

索引公布日 2025-11-28，施行日 2026-05-01。

> 第七条　支持职业学校建立健全专业动态调整机制，将产业需求、市场供求、就业情况作为学校设置调整学科专业、确定培养规模的重要依据。
> 市教育部门应当优化专业设置程序，支持职业学校依法自主设置、调整专业。中等职业学校可以开设职业教育专业目录以外的专业，并按照规定备案；高等职业学校依照相关规定自主设置和调整高职专业，自主论证设置专业方向。

[第 7 条 · 第二款中等职业学校开设目录外专业的备案要求 · 查看 Lean 形式化](重庆市实施《中华人民共和国职业教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款中等职业学校开设目录外专业的备案要求。以是否为中等职业学校及拟开设专业是否在目录外识别该款备案场景。 -/
def catalogExternalProgramFiling (secondarySchool outsideCatalog : Bool) : Bool :=
  secondarySchool && outsideCatalog

theorem catalogExternalProgramRequiresFiling :
    catalogExternalProgramFiling true true = true := rfl

example : catalogExternalProgramFiling true true = true := rfl
example : catalogExternalProgramFiling true false = false := rfl
example : catalogExternalProgramFiling false true = false := rfl
```

</details>

> 第十一条　市教育部门应当会同有关部门推动不同层次职业教育有效贯通，建立不同层次职业教育专业设置、课程体系和培养方案衔接机制。推动中等职业学校与高等职业学校、应用型普通本科学校在培养周期长、技能要求高的专业领域开展五年制、七年制等人才贯通培养。

[第 11 条 · 长周期高技能领域开展五年制或七年制贯通培养的列举情形 · 查看 Lean 形式化](重庆市实施《中华人民共和国职业教育法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长周期高技能领域开展五年制或七年制贯通培养的列举情形。仅对条文明列的五年制、七年制方案建模，核对合作学校和专业条件。 -/
def listedIntegratedTraining
    (secondarySchool higherVocational appliedUndergraduate longCycle highSkill : Bool)
    (years : Nat) : Bool :=
  secondarySchool && (higherVocational || appliedUndergraduate) && longCycle &&
    highSkill && (years == 5 || years == 7)

theorem integratedTrainingSupportsListedYears (years : Nat)
    (h : years = 5 ∨ years = 7) :
    listedIntegratedTraining true false true true true years = true := by
  rcases h with rfl | rfl <;> rfl

example : listedIntegratedTraining true true false true true 5 = true := rfl
example : listedIntegratedTraining true false true true true 7 = true := rfl
example : listedIntegratedTraining true true false true false 5 = false := rfl
```

</details>

> 第二十三条　教育、人力资源社会保障等有关部门应当畅通供需信息渠道、整合各类资源，鼓励和支持职业学校开展社会服务。
> 支持有条件的职业学校独立举办或者联合企业、农村集体经济组织、行业协会等共同举办社区学院、田间学校、夜校、培训机构等，鼓励优质职业学校利用办学资源服务终身教育。

[第 23 条 · 第二款支持有条件的职业学校举办所列社会服务机构 · 查看 Lean 形式化](重庆市实施《中华人民共和国职业教育法》办法.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款支持有条件的职业学校举办所列社会服务机构。以符合举办条件、属于列举机构类型为前提，涵盖独立举办和与所列主体联合举办。 -/
def listedCommunityEducationSupport
    (eligibleSchool listedInstitution independent listedPartner : Bool) : Bool :=
  eligibleSchool && listedInstitution && (independent || listedPartner)

theorem listedCommunityEducationModesSupported (independent listedPartner : Bool)
    (h : independent = true ∨ listedPartner = true) :
    listedCommunityEducationSupport true true independent listedPartner = true := by
  rcases h with h | h
  · simp [listedCommunityEducationSupport, h]
  · simp [listedCommunityEducationSupport, h]

example : listedCommunityEducationSupport true true true false = true := rfl
example : listedCommunityEducationSupport true true false true = true := rfl
example : listedCommunityEducationSupport false true true false = false := rfl
```

</details>

> 第二十九条　职业学校、职业培训机构开展校企合作、提供社会服务或者以实习实训为目的举办企业、开展经营活动取得的收入，依法可以用于改善办学条件、支付劳动报酬、作为绩效工资来源或者奖励、资助、救助学生等。

[第 29 条 · 条文明列的收入来源及用途 · 查看 Lean 形式化](重庆市实施《中华人民共和国职业教育法》办法.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文明列的收入来源及用途。核对主体类型、依法使用、收入的列举来源和列举用途，将为实习实训举办企业、经营活动单列。 -/
def listedIncomeUse
    (eligibleInstitution lawfulUse cooperation socialService trainingBusiness listedPurpose : Bool) :
    Bool :=
  eligibleInstitution && lawfulUse && (cooperation || socialService || trainingBusiness) &&
    listedPurpose

theorem cooperationOrServiceIncomeMayFundListedUse (cooperation socialService : Bool)
    (h : cooperation = true ∨ socialService = true) :
    listedIncomeUse true true cooperation socialService false true = true := by
  rcases h with h | h
  · simp [listedIncomeUse, h]
  · simp [listedIncomeUse, h]

example : listedIncomeUse true true false false true true = true := rfl
example : listedIncomeUse true true false false false true = false := rfl
example : listedIncomeUse true false true false false true = false := rfl
```

</details>

### [重庆市实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db)

索引公布日 2010-07-30。

> 第十一条　经人民政府复议许可的集会、游行、示威，其负责人应持复议决定书到原作出决定的主管机关办理有关手续。

[第 11 条 · 复议许可后的手续 · 查看 Lean 形式化](重庆市实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 复议许可后的手续。复议许可后由负责人持复议决定书回原主管机关办理手续。 -/
def reconsiderationPermitProcedure (approvedUponReconsideration leaderUsesWrittenDecision filesWithOriginalAuthority : Bool) : Bool :=
  !(approvedUponReconsideration) || (leaderUsesWrittenDecision && filesWithOriginalAuthority)
theorem reconsiderationPermitProcedureRequired (leaderUsesWrittenDecision filesWithOriginalAuthority : Bool) :
    reconsiderationPermitProcedure true leaderUsesWrittenDecision filesWithOriginalAuthority = true ↔ leaderUsesWrittenDecision = true ∧ filesWithOriginalAuthority = true := by
  simp [reconsiderationPermitProcedure, Bool.and_eq_true]
example : reconsiderationPermitProcedure true true true = true := by decide
example : reconsiderationPermitProcedure true false true = false := by decide
```

</details>

> 第十六条　机场、火车站、重要码头、军事设施等场所及其周边距离十米内为不许可集会、游行、示威区域。
> 集会、游行、示威在国家机关、军事机关、广播电台、电视台等单位所在地举行或者经过的，主管机关为了维护秩序，可以在上述单位所在地周边五米至三百米内设置金黄色绳带和标牌的临时警戒线，未经人民警察许可，任何人不得逾越。

[第 16 条 · 区域限制与警戒行政程序节选 · 查看 Lean 形式化](重庆市实施《中华人民共和国集会游行示威法》办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域限制与警戒行政程序节选。明列场所以及法定周边范围不许可；其他所列所在地临时警戒线由主管机关为维护秩序设置，未经许可不得越过。 -/
def gatheringPermitExcluded (listedPlaceOrStatutoryBuffer : Bool) (outsidePermitExclusion : Bool) : Bool :=
  listedPlaceOrStatutoryBuffer && !outsidePermitExclusion
def temporaryCordonCrossingAllowed (legallySetCordon crossing policePermission : Bool) : Bool :=
  !(legallySetCordon && crossing) || policePermission
theorem temporaryCordonPermissionIff (policePermission : Bool) :
    temporaryCordonCrossingAllowed true true policePermission = true ↔ policePermission = true := by rfl
example : temporaryCordonCrossingAllowed true true true = true := by decide
example : temporaryCordonCrossingAllowed true true false = false := by decide
example : gatheringPermitExcluded true false = true := by decide
```

</details>

### [重庆市实施《长江三峡工程建设移民条例》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be)

索引公布日 2011-11-29。

> 第十二条　具备从事个体经营条件的农村移民，经本人申请，村、组同意，乡（镇）人民政府或街道办事处审查，区县（自治县）移民行政部门批准后，可以自谋职业，生产安置费发给移民本人。

[第 12 条 · 农村移民自谋职业 · 查看 Lean 形式化](重庆市实施《长江三峡工程建设移民条例》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村移民自谋职业。具备个体经营条件的农村移民须本人申请，取得村和组同意，经乡镇政府或街道办事处审查，并由区县移民行政部门批准。 -/
def selfEmployment (rural qualified applied villageConsent groupConsent localReviewed countyApproved : Bool) : Bool :=
  rural && qualified && applied && villageConsent && groupConsent && localReviewed && countyApproved

theorem selfEmploymentRequiresGroupConsent (rural qualified applied villageConsent localReviewed countyApproved : Bool) :
    selfEmployment rural qualified applied villageConsent false localReviewed countyApproved = false := by
  simp [selfEmployment]

example : selfEmployment true true true true true true true = true := by decide
example : selfEmployment true true true true true true false = false := by decide
```

</details>

> 第十三条　因三峡工程建设移民迁建，土地被征用并在二、三产业安置或自谋职业的农村移民，经本人书面申请，由有关区县（自治县）人民政府批准，可以转为非农业户口。当地公安机关应依法办理相关手续。

[第 13 条 · 农村移民转为非农业户口的条文条件 · 查看 Lean 形式化](重庆市实施《长江三峡工程建设移民条例》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村移民转为非农业户口的条文条件。因工程移民迁建而被征地的农村移民，在二、三产业安置或者自谋职业，并经本人书面申请及区县政府批准，可以转为非农业户口。 -/
def householdConversion (rural engineeringTaking industryPlacement selfEmployed writtenApplication countyApproved : Bool) : Bool :=
  rural && engineeringTaking && (industryPlacement || selfEmployed) && writtenApplication && countyApproved

theorem selfEmploymentSatisfiesPlacementAlternative (industryPlacement : Bool) :
    householdConversion true true industryPlacement true true true = true := by
  cases industryPlacement <;> decide

example : householdConversion true true true false true true = true := by decide
example : householdConversion true true false true false true = false := by decide
```

</details>

> 第二十一条　三峡工程建设移民迁建用地按照规划批准的规模审批、划拨并依法办理土地权属变更登记手续。在完成移民迁建任务前，移民迁建用地不得转让，不得用于非移民项目。
> 移民迁建征地补偿费标准按照国家移民行政部门的规定执行。

[第 21 条 · 移民迁建用地完成任务前的用途限制 · 查看 Lean 形式化](重庆市实施《长江三峡工程建设移民条例》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移民迁建用地完成任务前的用途限制。完成移民迁建任务前，移民迁建用地不得转让或用于非移民项目。 -/
def prohibitedLandAction (completed transfer nonResettlementUse : Bool) : Bool :=
  !completed && (transfer || nonResettlementUse)

theorem transferOrNonResettlementUseProhibitedBeforeCompletion (transfer nonResettlementUse : Bool) :
    prohibitedLandAction false transfer nonResettlementUse = (transfer || nonResettlementUse) := by
  rfl

example : prohibitedLandAction false false true = true := by decide
example : prohibitedLandAction true true true = false := by decide
```

</details>

> 第二十四条　城镇迁建项目和专业设施复建项目应当在验收合格后的六个月内办理固定资产移交并完备移交手续。
> 迁建城镇的各种市政设施和公用设施，由区县（自治县）人民政府负责组织新城建设管理委员会（指挥部）或移民行政部门移交给相关行业主管部门或单位管理。
> 由业主或行业主管部门负责复建的各类专业设施工程，按国家规定程序直接转为固定资产管理。
> 移民行政部门应对移交的各类移民工程项目与迁建业主单位或主管部门签订淹没迁建（复建）补偿销号合同。

[第 24 条 · 城镇迁建和专业设施复建项目的固定资产移交 · 查看 Lean 形式化](重庆市实施《长江三峡工程建设移民条例》办法.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇迁建和专业设施复建项目的固定资产移交。适用项目应在验收合格后六个月内办理固定资产移交并完备手续。模型按自验收起已经过的月数判断。 -/
def handoverCompliant (elapsedMonths : Nat) (handoverDone proceduresComplete : Bool) : Bool :=
  decide (elapsedMonths ≤ 6) && handoverDone && proceduresComplete

theorem sixMonthHandoverBoundary : handoverCompliant 6 true true = true := by decide

example : handoverCompliant 4 true true = true := by decide
example : handoverCompliant 7 true true = false := by decide
example : handoverCompliant 6 true false = false := by decide
```

</details>

> 第六十四条　已经搬迁并得到补偿和安置后，不及时办理销号手续的，移民行政部门或有关部门在送达办理销号通知七日后，移民仍不办理销号手续的，可以作出销号决定。
> 拖延或拒绝领取移民补偿金的，移民行政部门或有关部门可以将补偿金以应领移民迁建单位或移民的名义存入法定的金融机构，并可办理销号手续。

[第 64 条 · 主管部门依通知作出补偿销号决定的条件 · 查看 Lean 形式化](重庆市实施《长江三峡工程建设移民条例》办法.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门依通知作出补偿销号决定的条件。已经搬迁、获补偿且获安置的移民，送达办理销号通知七日后仍未办理时，有关部门可以作出销号决定。日数取通知送达后已届满的完整日数。 -/
def cancellationDecision (moved compensated resettled noticeServed stillUnprocessed : Bool)
    (elapsedDays : Nat) : Bool :=
  moved && compensated && resettled && noticeServed && stillUnprocessed && decide (7 ≤ elapsedDays)

theorem sixDaysInsufficientForCancellation : cancellationDecision true true true true true 6 = false := by decide

example : cancellationDecision true true true true true 8 = true := by decide
example : cancellationDecision true true true false true 10 = false := by decide
```

</details>

### [重庆市宪法宣誓实施办法](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e)

索引公布日 2018-09-29，施行日 2018-10-01。

> 第三条　宣誓誓词如下：
> 我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗！

[第 3 条 · 宣誓誓词 · 查看 Lean 形式化](重庆市宪法宣誓实施办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣誓誓词。宣誓按第三条所列全文作出。 -/
def statutoryOath : String :=
  "我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗！"

def oathTextMatches (text : String) : Bool := text == statutoryOath

theorem oathTextMatchesIff (text : String) :
    oathTextMatches text = true ↔ text = statutoryOath := by
  simp [oathTextMatches]

example : oathTextMatches "我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗！" = true := by decide
example : oathTextMatches "我宣誓：忠于中华人民共和国宪法。" = false := by decide
```

</details>

### [重庆市家庭教育促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2)

索引公布日 2016-05-27。

> 第九条　每年5月第三周的星期一为本市家庭教育日。

[第 9 条 · 家庭教育日 · 查看 Lean 形式化](重庆市家庭教育促进条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭教育日。每年五月第三周的星期一。周次由适用历法算出后输入。 -/
def familyEducationDay (month week weekdayMondayOne : Nat) : Bool :=
  (month == 5) && (week == 3) && (weekdayMondayOne == 1)
theorem familyEducationDayIff (month week weekdayMondayOne : Nat) :
    familyEducationDay month week weekdayMondayOne = true ↔ month = 5 ∧ week = 3 ∧ weekdayMondayOne = 1 := by
  simp [familyEducationDay, Bool.and_eq_true, and_assoc]
example : familyEducationDay 5 3 1 = true := by decide
example : familyEducationDay 5 3 2 = false := by decide
```

</details>

> 第十三条　父母应当与未成年子女共同生活，依法履行监护职责。
> 父母未与未成年子女共同生活的，应当履行以下义务：
> （一）委托有监护能力的其他成年人或者机构教育未成年子女；
> （二）通过各种方式与未成年子女及其他监护人和学校联系交流，了解掌握未成年子女的生活、学习和心理状况，定期与未成年子女团聚；
> （三）法律、法规规定的其他义务。

[第 13 条 · 父母与未成年子女分居时的具体义务 · 查看 Lean 形式化](重庆市家庭教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 父母与未成年子女分居时的具体义务。分居时须落实合格委托，保持与子女、其他监护人和学校的联系，了解生活学习心理状况，并定期团聚。 -/
def separatedParentDuties (qualifiedDelegate childContact guardianContact schoolContact
    knowsSituation regularReunion : Bool) : Bool :=
  qualifiedDelegate && childContact && guardianContact && schoolContact &&
    knowsSituation && regularReunion

theorem separatedParentsNeedReunion (delegate child guardian school situation : Bool) :
    separatedParentDuties delegate child guardian school situation false = false := by
  simp [separatedParentDuties]

example : separatedParentDuties true true true true true true = true := by decide
example : separatedParentDuties true true true true true false = false := by decide
```

</details>

> 第二十二条　中小学、幼儿园应当定期开展家庭教育指导与交流活动。
> 中小学、幼儿园应当成立家长委员会、家长学校，向家长提供家庭教育咨询和辅导。
> 中小学的家长学校每学期应当开展两次以上家庭教育活动。幼儿园的家长学校每学期应当开展三次以上家庭教育活动。

[第 22 条 · 中小学和幼儿园家长学校的每学期家庭教育活动次数 · 查看 Lean 形式化](重庆市家庭教育促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学和幼儿园家长学校的每学期家庭教育活动次数。中小学家长学校每学期至少两次，幼儿园家长学校每学期至少三次。 -/
def parentSchoolActivityMinimum (kindergarten : Bool) : Nat :=
  if kindergarten then 3 else 2

def parentSchoolActivityCountMet (kindergarten : Bool) (activities : Nat) : Prop :=
  parentSchoolActivityMinimum kindergarten ≤ activities

theorem threeActivitiesSatisfyBothMinimums (kindergarten : Bool) :
    parentSchoolActivityCountMet kindergarten 3 := by
  cases kindergarten <;> unfold parentSchoolActivityCountMet <;> decide

example : parentSchoolActivityCountMet false 2 := by unfold parentSchoolActivityCountMet; decide
example : ¬ parentSchoolActivityCountMet true 2 := by unfold parentSchoolActivityCountMet; decide
```

</details>

> 第二十三条　父母或者其他监护人未按照要求参加学校家庭教育活动的，学校应当及时与其联系和沟通。
> 未成年人在学校有违纪、违法或者其他不良、不当行为的，学校应当及时告知其父母或者其他监护人。无法告知父母或者其他监护人或者告知后仍不履行家庭教育责任的，学校应当向其所在的单位或者村（居）民委员会通报情况。
> 父母或者其他监护人履行家庭教育职责有困难的，学校应当及时提供家庭教育指导和帮助。

[第 23 条 · 校内出现所列行为后的通报条件 · 查看 Lean 形式化](重庆市家庭教育促进条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校内出现所列行为后的通报条件。未成年人在学校有违纪、违法或其他不良不当行为，无法告知父母或者其他监护人，或告知后仍不履责的，学校须向相关单位或者村（居）民委员会通报。 -/
def schoolFurtherReportRequired (schoolMisconduct canNotify dutiesAfterNotice : Bool) : Bool :=
  schoolMisconduct && (!canNotify || !dutiesAfterNotice)

theorem guardianPerformancePreventsFurtherReport (schoolMisconduct : Bool) :
    schoolFurtherReportRequired schoolMisconduct true true = false := by
  simp [schoolFurtherReportRequired]

example : schoolFurtherReportRequired true false false = true := by decide
example : schoolFurtherReportRequired true true false = true := by decide
example : schoolFurtherReportRequired true true true = false := by decide
example : schoolFurtherReportRequired false false false = false := by decide
```

</details>

> 第三十六条　市、区县（自治县）人民政府及有关行政部门可以向社会组织购买家庭教育公共服务。购买家庭教育公共服务可以在同等条件下优先选择社会工作服务机构和志愿服务组织作为承接主体。

[第 36 条 · 购买家庭教育公共服务时的优先选择 · 查看 Lean 形式化](重庆市家庭教育促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 购买家庭教育公共服务时的优先选择。在同等条件下，可以优先选择社会工作服务机构或志愿服务组织。 -/
def familyServicePurchasePreference (equalConditions socialWorkAgency volunteerOrganization : Bool) : Bool :=
  equalConditions && (socialWorkAgency || volunteerOrganization)

theorem unequalConditionsExcludePreference (socialWorkAgency volunteerOrganization : Bool) :
    familyServicePurchasePreference false socialWorkAgency volunteerOrganization = false := by
  rfl

example : familyServicePurchasePreference true false true = true := by decide
example : familyServicePurchasePreference true true false = true := by decide
example : familyServicePurchasePreference true false false = false := by decide
```

</details>

### [重庆市就业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十二条　对符合税收优惠政策或者免除行政事业性收费政策条件的单位和人员，市、区县（自治县）人民政府相关部门依法予以税收优惠或者免除行政事业性收费。

[第 12 条 · 税费优惠资格 · 查看 Lean 形式化](重庆市就业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 税费优惠资格。市县级相关部门对符合条件单位人员依法予以税收优惠或免行政事业性收费。 -/
def employmentSupportMeasures (eligibleTax eligibleFeeWaiver : Bool) : Bool × Bool :=
  (eligibleTax, eligibleFeeWaiver)
theorem employmentTaxPreferenceEligibility (eligibleTax eligibleFeeWaiver : Bool) :
    (employmentSupportMeasures eligibleTax eligibleFeeWaiver).1 = true ↔ eligibleTax = true := by rfl
example : employmentSupportMeasures true false = (true, false) := by decide
example : employmentSupportMeasures false true ≠ (true, true) := by decide
```

</details>

### [重庆市工会条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be)

索引公布日 2011-11-29。

> 第七条　本市的单位应当依法建立工会。单位建立的工会为基层工会。
> 上级工会应当对下级工会的建立予以帮助、指导。新建单位应当在成立一年内依法建立工会。逾期未建立工会的，上一级工会应当发出建立工会意见书。
> 单位应当为建立工会提供必要的条件。

[第 7 条 · 新建单位逾期未建立工会 · 查看 Lean 形式化](重庆市工会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建单位逾期未建立工会。新建单位成立一年内应依法建立工会，逾期仍未建立时，上一级工会应发出建立工会意见书。 -/
def establishmentOpinionRequired (pastOneYear unionEstablished : Bool) : Bool :=
  pastOneYear && !unionEstablished

theorem opinion_required_after_deadline :
    establishmentOpinionRequired true false = true := by decide

example : establishmentOpinionRequired false false = false := by decide
example : establishmentOpinionRequired true true = false := by decide
```

</details>

> 第十三条　市和区县（自治县）总工会及其产业工会或工作委员会的专职工作人员，参照公务员制度管理，其编制由地方总工会与编制主管部门协商确定。
> 单位有职工二百人以上的，应当配备专职工会工作人员；不足二百人的，可以配备专职或兼职工会工作人员。

[第 13 条 · 单位职工人数与专职工会工作人员配备 · 查看 Lean 形式化](重庆市工会条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位职工人数与专职工会工作人员配备。职工达到二百人的单位应配备专职工会工作人员。 -/
def fullTimeUnionStaffRequired (employeeCount : Nat) : Prop :=
  200 ≤ employeeCount

theorem full_time_threshold (originalCount newCount : Nat)
    (originalRequirement : fullTimeUnionStaffRequired originalCount)
    (increased : originalCount ≤ newCount) : fullTimeUnionStaffRequired newCount := by
  exact Nat.le_trans originalRequirement increased

example : fullTimeUnionStaffRequired 200 := by unfold fullTimeUnionStaffRequired; decide
example : ¬ fullTimeUnionStaffRequired 199 := by unfold fullTimeUnionStaffRequired; decide
```

</details>

> 第十四条　工会主席、副主席和经费审查委员会主任以及女职工委员会主任任期未满时，非因工作需要不得调动其工作。确需调动的，应当征得本级工会委员会和上一级工会的同意。罢免工会主席、副主席必须召开会员大会或者会员代表大会讨论，非经会员大会全体会员或者会员代表大会全体代表过半数通过，不得罢免。

[第 14 条 · 工会主席、副主席罢免的会议程序与表决 · 查看 Lean 形式化](重庆市工会条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会主席、副主席罢免的会议程序与表决。罢免须在会员大会或会员代表大会讨论并取得全体会员或全体代表过半数同意。 -/
def removalVoteSatisfiesRequirements (discussedAtAssembly : Bool)
    (totalMembers affirmativeVotes : Nat) : Prop :=
  discussedAtAssembly = true ∧ totalMembers < 2 * affirmativeVotes

theorem half_votes_not_enough (votes : Nat) :
    ¬ removalVoteSatisfiesRequirements true (2 * votes) votes := by
  intro requirements
  exact (Nat.lt_irrefl _) requirements.2

example : removalVoteSatisfiesRequirements true 50 26 := by
  unfold removalVoteSatisfiesRequirements
  decide
example : ¬ removalVoteSatisfiesRequirements false 50 26 := by
  unfold removalVoteSatisfiesRequirements
  decide
```

</details>

> 第十六条　基层工会专职主席、副主席或者委员自任职之日起，其劳动（聘用）合同期限自动延长，延长期限相当于其任职期限。其任期届满，不再担任工会职务时，其劳动（聘用）合同剩余期限继续履行，单位应当安排其从事原工作，或安排与原工作相当的工作。但达到法定退休年龄，或本人提出不延长合同期限除外。
> 非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动（聘用）合同期限短于任期的，劳动（聘用）合同期限自动延长至任期期满。

[第 16 条 · 基层工会非专职主席、副主席及委员的劳动（聘用）合同 · 查看 Lean 形式化](重庆市工会条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层工会非专职主席、副主席及委员的劳动（聘用）合同。自任职起，尚未履行的合同期限短于任期时，合同自动延长至任期期满。 -/
def partTimeOfficerContractDuration (remainingContractDuration termDuration : Nat) : Nat :=
  max remainingContractDuration termDuration

theorem short_contract_extended_to_term (remainingContractDuration termDuration : Nat)
    (shorter : remainingContractDuration < termDuration) :
    partTimeOfficerContractDuration remainingContractDuration termDuration = termDuration := by
  unfold partTimeOfficerContractDuration
  exact Nat.max_eq_right (Nat.le_of_lt shorter)

example : partTimeOfficerContractDuration 6 36 = 36 := by decide
example : partTimeOfficerContractDuration 40 36 = 40 := by decide
```

</details>

> 第四十二条　工会合并，其经费、财产归合并后的工会所有；工会分立，其经费、财产按建会职工人数比例分割；工会撤销，其经费、财产由上一级工会处置。

[第 42 条 · 工会财产处分 · 查看 Lean 形式化](重庆市工会条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会财产处分。合并归新工会，分立按建会职工人数比例分割，撤销由上级处置。用乘积相等检验整数单位份额，不擅自规定舍入。 -/
inductive UnionReorganization where
  | merger | division | dissolution
inductive UnionPropertyDisposition where
  | vestsInMergedUnion | byFoundingWorkforceProportion | handledBySuperiorUnion
  deriving DecidableEq
def unionPropertyDisposition : UnionReorganization → UnionPropertyDisposition
  | .merger => .vestsInMergedUnion
  | .division => .byFoundingWorkforceProportion
  | .dissolution => .handledBySuperiorUnion
def exactUnionDivisionShare (totalProperty allWorkers thisUnionWorkers proposedShare : Nat) : Bool :=
  decide (0 < allWorkers ∧ thisUnionWorkers ≤ allWorkers ∧
    proposedShare * allWorkers = totalProperty * thisUnionWorkers)
theorem unionDivisionShareIff (totalProperty allWorkers thisUnionWorkers proposedShare : Nat) :
    exactUnionDivisionShare totalProperty allWorkers thisUnionWorkers proposedShare = true ↔
    0 < allWorkers ∧ thisUnionWorkers ≤ allWorkers ∧
      proposedShare * allWorkers = totalProperty * thisUnionWorkers := by
  simp [exactUnionDivisionShare]
example : exactUnionDivisionShare 300 12 4 100 = true := by decide
example : exactUnionDivisionShare 300 12 4 150 = false := by decide
example : unionPropertyDisposition .merger = .vestsInMergedUnion := by decide
example : unionPropertyDisposition .dissolution = .handledBySuperiorUnion := by decide
```

</details>

> 第四十五条　单位逾期未交、少交工会经费或工会筹备金的，所在单位工会或者上一级工会应当向其发出催交通知书，限期拨缴。逾期未缴纳的，按欠缴金额每日千分之五加收滞纳金，但滞纳金不得超过欠款本金。单位仍不缴纳的，基层工会或者上一级工会可以依法向人民法院申请支付令；单位在法定期限内不提出书面异议又拒不执行支付令的，工会可以依法申请人民法院强制执行。

[第 45 条 · 欠缴工会经费或筹备金的滞纳金上限 · 查看 Lean 形式化](重庆市工会条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 欠缴工会经费或筹备金的滞纳金上限。催交通知书指定的期限届满仍未缴纳的，按欠缴金额每日千分之五加收滞纳金，最高为欠款本金。 -/
def lateFeeInThousandths (principal overdueDays : Nat) : Nat :=
  min (principal * overdueDays * 5) (principal * 1000)

theorem late_fee_capped_at_principal (principal overdueDays : Nat) :
    lateFeeInThousandths principal overdueDays ≤ principal * 1000 := by
  unfold lateFeeInThousandths
  exact Nat.min_le_right _ _

example : lateFeeInThousandths 100 3 = 1500 := by decide
example : lateFeeInThousandths 100 250 = 100000 := by decide
```

</details>

### [重庆市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc)

索引公布日 2025-07-31，施行日 2025-07-31。

> 第三十四条　特大型跨江大桥每五年至少进行一次安全检测，其他大桥每三年至少进行一次安全检测。

[第 34 条 · 大桥检测周期 · 查看 Lean 形式化](重庆市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大桥检测周期。特大型跨江大桥最长五年，其他大桥最长三年。 -/
def bridgeInspectionIntervalComplies (veryLargeCrossRiverBridge : Bool) (years : Nat) : Bool :=
  decide (years ≤ if veryLargeCrossRiverBridge then 5 else 3)
theorem otherBridgeInspectionIntervalIff (years : Nat) :
    bridgeInspectionIntervalComplies false years = true ↔ years ≤ 3 := by
  simp [bridgeInspectionIntervalComplies]
example : bridgeInspectionIntervalComplies true 5 = true := by decide
example : bridgeInspectionIntervalComplies true 6 = false := by decide
example : bridgeInspectionIntervalComplies false 4 = false := by decide
```

</details>

> 第四十三条　重要城市排水设施的安全区为沟（河）渠岸墙、堤脚两侧外五米、检查井外沿三米内的范围。

[第 43 条 · 重要城市排水设施安全区 · 查看 Lean 形式化](重庆市市政设施管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要城市排水设施安全区。沟河渠岸墙和堤脚两侧外五米、检查井外沿三米内为安全区。以下按设施地类和以米为单位的距离核对。 -/
inductive DrainageReference where
  | channelWallOrEmbankmentFoot | manholeOuterEdge
def importantDrainageSafetyZone (reference : DrainageReference) (distance : Nat) : Bool :=
  match reference with
  | .channelWallOrEmbankmentFoot => decide (distance ≤ 5)
  | .manholeOuterEdge => decide (distance ≤ 3)
theorem drainageProtectionZoneBoundaries :
    importantDrainageSafetyZone .channelWallOrEmbankmentFoot 5 = true ∧
    importantDrainageSafetyZone .manholeOuterEdge 3 = true := by decide
example : importantDrainageSafetyZone .manholeOuterEdge 3 = true := by decide
example : importantDrainageSafetyZone .manholeOuterEdge 4 = false := by decide
example : importantDrainageSafetyZone .channelWallOrEmbankmentFoot 6 = false := by decide
```

</details>

### [重庆市平安建设条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69)

索引公布日 2025-11-28，施行日 2026-01-01。

> 第五条　本市建立健全与周边地区以及其他流入本市人口较多地区的平安建设合作机制，在信息共享、重大风险防范化解、突发事件应急处置等方面加强合作，促进平安建设协同发展。

[第 5 条 · 跨区平安建设 · 查看 Lean 形式化](重庆市平安建设条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区平安建设。与周边和人口较多流入地建立机制，协作信息、风险防化、应急处置。 -/
def crossRegionPeacebuilding (neighboringAndHighMigrationOriginAreas cooperationMechanism informationSharing jointRiskPrevention emergencyCooperation : Bool) : Bool :=
  neighboringAndHighMigrationOriginAreas && cooperationMechanism && informationSharing && jointRiskPrevention && emergencyCooperation

theorem crossRegionPeacebuildingIff (neighboringAndHighMigrationOriginAreas cooperationMechanism informationSharing jointRiskPrevention emergencyCooperation : Bool) :
    crossRegionPeacebuilding neighboringAndHighMigrationOriginAreas cooperationMechanism informationSharing jointRiskPrevention emergencyCooperation = true ↔ neighboringAndHighMigrationOriginAreas = true ∧ cooperationMechanism = true ∧ informationSharing = true ∧ jointRiskPrevention = true ∧ emergencyCooperation = true := by
  simp [crossRegionPeacebuilding, Bool.and_eq_true, and_assoc]

example : crossRegionPeacebuilding true true true true true = true := by decide
example : crossRegionPeacebuilding false true true true true = false := by decide
example : crossRegionPeacebuilding true false true true true = false := by decide
example : crossRegionPeacebuilding true true false true true = false := by decide
example : crossRegionPeacebuilding true true true false true = false := by decide
example : crossRegionPeacebuilding true true true true false = false := by decide
```

</details>

> 第七条　市、区县（自治县）人民政府应当履行本行政区域内的平安建设管理职责，将平安建设工作纳入国民经济和社会发展规划，将所需经费纳入本级财政预算，加强基础设施、人员和装备保障。
> 市、区县（自治县）人民政府有关部门应当履行行业领域平安建设管理职责。
> 乡镇人民政府、街道办事处应当明确专门机构和人员负责辖区平安建设工作，加强风险隐患排查化解、社会治安防控、突发事件应急处置等工作。

[第 7 条 · 第一款，市、区县（自治县）人民政府 · 查看 Lean 形式化](重庆市平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，市、区县（自治县）人民政府。将工作纳入发展规划、将经费纳入本级预算，并加强基础设施、人员和装备保障。 -/
def localPlanningComplete (inPlan inBudget infrastructure personnel equipment : Bool) : Bool :=
  inPlan && inBudget && infrastructure && personnel && equipment

theorem localPlanningRequiresPlanAndBudget
    (inPlan inBudget infrastructure personnel equipment : Bool)
    (h : localPlanningComplete inPlan inBudget infrastructure personnel equipment = true) :
    inPlan = true ∧ inBudget = true := by
  cases inPlan <;> cases inBudget <;> simp_all [localPlanningComplete]

example : localPlanningComplete true true true true true = true := by decide
example : localPlanningComplete true false true true true = false := by decide
```

</details>

> 第九条　村民委员会、居民委员会应当在乡镇人民政府、街道办事处指导下，建立健全村、社区平安建设联防联控等工作制度，推动将平安建设相关内容纳入村规民约、居民公约，组织引导村民、居民参与平安建设活动，促进自治、法治、德治相结合。

[第 9 条 · 村民委员会、居民委员会的社区工作 · 查看 Lean 形式化](重庆市平安建设条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会、居民委员会的社区工作。在乡镇人民政府、街道办事处指导下建立健全相关制度，推动相关内容入规约，组织引导居民参与。 -/
def communityWorkComplete (guided systems incorporation participation : Bool) : Bool :=
  guided && systems && incorporation && participation

theorem communityWorkIncludesBothParticipationSteps
    (guided systems incorporation participation : Bool)
    (h : communityWorkComplete guided systems incorporation participation = true) :
    incorporation = true ∧ participation = true := by
  cases incorporation <;> cases participation <;> simp_all [communityWorkComplete]

example : communityWorkComplete true true true true = true := by decide
example : communityWorkComplete true true true false = false := by decide
```

</details>

> 第四十七条　平安建设统筹协调机构应当建立健全平安建设目标体系和评价体系，可以委托第三方机构开展安全感调查，平安建设相关评价结果纳入对领导班子和领导干部的综合考核评价。对平安建设成绩突出的单位按照规定给予表扬。

[第 47 条 · 平安建设统筹协调机构的体系建设及综合考核评价 · 查看 Lean 形式化](重庆市平安建设条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平安建设统筹协调机构的体系建设及综合考核评价。应建立健全目标体系和评价体系，相关评价结果纳入对领导班子和领导干部的综合考核评价，可以委托第三方机构开展安全感调查。 -/
def evaluationDutiesComplete
    (goalSystem evaluationSystem leadershipAssessment cadreAssessment _thirdPartySurvey : Bool) : Bool :=
  goalSystem && evaluationSystem && leadershipAssessment && cadreAssessment

theorem thirdPartySurveyIsOptional
    (goalSystem evaluationSystem leadershipAssessment cadreAssessment : Bool) :
    evaluationDutiesComplete goalSystem evaluationSystem leadershipAssessment cadreAssessment false =
      evaluationDutiesComplete goalSystem evaluationSystem leadershipAssessment cadreAssessment true := by
  rfl

example : evaluationDutiesComplete true true true true false = true := by decide
example : evaluationDutiesComplete true true true false true = false := by decide
```

</details>

> 第四十九条　各级人民代表大会常务委员会依法加强对平安建设工作的监督。
> 任何单位、组织和个人发现平安建设工作中存在突出问题或者重大风险隐患的，有权向平安建设统筹协调机构及其成员单位反映，相关部门和单位应当及时研究处理并反馈处理情况。
> 有关部门和单位开展平安建设工作应当主动接受新闻媒体的舆论监督和公众的社会监督。

[第 49 条 · 第二款，反映事项及相关部门和单位的处理反馈 · 查看 Lean 形式化](重庆市平安建设条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，反映事项及相关部门和单位的处理反馈。发现突出问题或者重大风险隐患，可向平安建设统筹协调机构及其成员单位反映，相关部门和单位应当及时研究处理并反馈处理情况。 -/
def reportDutiesSatisfied
    (prominentProblem majorRisk sentToListedRecipient timelyHandled feedback : Bool) : Bool :=
  !(sentToListedRecipient && (prominentProblem || majorRisk)) || (timelyHandled && feedback)

theorem qualifiedReportsRequireHandlingAndFeedback
    (prominentProblem majorRisk timelyHandled feedback : Bool)
    (qualifies : (prominentProblem || majorRisk) = true)
    (h : reportDutiesSatisfied prominentProblem majorRisk true timelyHandled feedback = true) :
    timelyHandled = true ∧ feedback = true := by
  cases timelyHandled <;> cases feedback <;> simp_all [reportDutiesSatisfied]

example : reportDutiesSatisfied false true true true true = true := by decide
example : reportDutiesSatisfied true false true true false = false := by decide
example : reportDutiesSatisfied false false true false false = true := by decide
```

</details>

### [重庆市惩治拐卖妇女儿童条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313)

索引公布日 2011-11-29。

> 第十二条　拐卖妇女、儿童的违法所得和为拐卖妇女、儿童违法犯罪活动提供的财物一律没收。

[第 12 条 · 没收范围 · 查看 Lean 形式化](重庆市惩治拐卖妇女儿童条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 没收范围。拐卖妇女儿童违法所得、为相关违法犯罪活动提供财物均没收。 -/
def traffickingAssetForfeiture (illegalTraffickingProceeds propertyProvidedForTrafficking : Bool) : Bool :=
  illegalTraffickingProceeds || propertyProvidedForTrafficking
theorem traffickingAssetForfeitureIff (illegalTraffickingProceeds propertyProvidedForTrafficking : Bool) :
    traffickingAssetForfeiture illegalTraffickingProceeds propertyProvidedForTrafficking = true ↔
    illegalTraffickingProceeds = true ∨ propertyProvidedForTrafficking = true := by
  simp [traffickingAssetForfeiture, Bool.or_eq_true]
example : traffickingAssetForfeiture false true = true := by decide
example : traffickingAssetForfeiture false false = false := by decide
```

</details>

> 第二十二条　公安机关依照本条例实施行政处罚和依法采取的行政强制措施按照《中华人民共和国行政处罚法》规定的程序进行。

[第 22 条 · 行政处罚与强制程序 · 查看 Lean 形式化](重庆市惩治拐卖妇女儿童条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚与强制程序。公安机关依条例作行政处罚或依法作行政强制，须依行政处罚法程序。 -/
def antiTraffickingAdministrativeProcedure (publicSecurityAuthority coveredPenaltyOrEnforcementMeasure followsAdministrativePenaltyLawProcedure : Bool) : Bool :=
  !(publicSecurityAuthority && coveredPenaltyOrEnforcementMeasure) || (followsAdministrativePenaltyLawProcedure)
theorem antiTraffickingAdministrativeProcedureRequired (followsAdministrativePenaltyLawProcedure : Bool) :
    antiTraffickingAdministrativeProcedure true true followsAdministrativePenaltyLawProcedure = true ↔ followsAdministrativePenaltyLawProcedure = true := by
  simp [antiTraffickingAdministrativeProcedure]
example : antiTraffickingAdministrativeProcedure true true true = true := by decide
example : antiTraffickingAdministrativeProcedure true true false = false := by decide
```

</details>

### [重庆市慈善条例](https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84)

索引公布日 2022-07-22，施行日 2022-09-01。

> 第十条　慈善组织通过互联网开展公开募捐的，应当在国务院民政部门指定的信息平台发布公开募捐信息，并可以同时在其网站、移动客户端等网络平台发布公开募捐信息。
> 鼓励慈善组织运用大数据、云计算、区块链等技术，创新慈善活动载体，开发网络慈善项目，增强慈善募捐能力。
> 市、区县（自治县）民政部门应当依法加强对慈善组织利用互联网平台发布公开募捐信息的监督管理。

[第 10 条 · 互联网公开募捐信息发布 · 查看 Lean 形式化](重庆市慈善条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互联网公开募捐信息发布。必须在指定平台发布，同时可在组织自己的网站或客户端等发布。 -/
def onlinePublication (designatedPlatform _ownPlatform : Bool) : Bool :=
  designatedPlatform
theorem ownPlatformInsufficient : onlinePublication false true = false := rfl
example : onlinePublication true false = true := by decide
example : onlinePublication false false = false := by decide
```

</details>

> 第十四条　慈善组织应当按照募捐方案或者捐赠协议依法使用捐赠财产。
> 慈善组织确需变更募捐方案规定的捐赠财产用途的，应当报民政部门备案。
> 慈善组织确需变更捐赠协议约定的捐赠财产用途的，应当事先征得捐赠人的同意；无法联系到捐赠人的，应当将变更捐赠财产用途等信息在全国慈善信息公开平台上公告，公告时间不得少于六十日。捐赠财产有保质期限要求的，视情况缩短公告时间。

[第 14 条 · 确需变更捐赠财产用途 · 查看 Lean 形式化](重庆市慈善条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需变更捐赠财产用途。募捐方案变更须备案。协议变更须事先取得同意，无法联系时须在全国平台公告至少六十日，有保质期限要求时可视情况缩短。 -/
def planChange (filed : Bool) : Bool := filed

def agreementChange (priorConsent unreachable nationalNotice shortenedForShelfLife : Bool)
    (days : Nat) : Bool :=
  priorConsent || (unreachable && nationalNotice &&
    (decide (60 ≤ days) || shortenedForShelfLife))
theorem ordinaryNoticeThreshold (days : Nat) :
    agreementChange false true true false days = decide (60 ≤ days) := by
  simp [agreementChange]
example : agreementChange false true true false 60 = true := by decide
example : agreementChange false true true false 59 = false := by decide
example : agreementChange false true true true 45 = true := by decide
```

</details>

> 第十六条　慈善组织应当合理设计慈善项目，科学控制运行成本，优化管理和监督流程。对已完成的慈善项目可以委托第三方专业机构或者自行组织开展项目评估，评估结果应当在慈善组织年度工作报告中载明，并向社会公开。
> 民政部门可以对前款规定的慈善项目开展评估。

[第 16 条 · 已完成慈善项目的评估结果 · 查看 Lean 形式化](重庆市慈善条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已完成慈善项目的评估结果。可以委托第三方或自行评估。评估结果应载入年度工作报告并向社会公开。 -/
def assessmentDisclosure (assessed annualReport publicDisclosure : Bool) : Bool :=
  !assessed || (annualReport && publicDisclosure)
theorem reportAloneInsufficient :
    assessmentDisclosure true true false = false := rfl
example : assessmentDisclosure true true true = true := by decide
example : assessmentDisclosure true false true = false := by decide
example : assessmentDisclosure false false false = true := by decide
```

</details>

> 第十九条　慈善组织应当在全国慈善信息公开平台依法公布基本信息、年度工作报告和财务会计报告、公开募捐情况、慈善项目有关情况、慈善信托有关情况、重大资产变动及投资、重大交换交易及资金往来、关联交易行为以及法律法规要求公开的其他信息。信息公开不得侵犯国家秘密、商业秘密和个人隐私。具有公开募捐资格的慈善组织的财务会计报告须经审计。
> 具有公开募捐资格的慈善组织应当通过全国慈善信息公开平台定期向社会公开募捐情况和慈善项目实施情况。

[第 19 条 · 公开募捐资格组织的附加披露事项 · 查看 Lean 形式化](重庆市慈善条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开募捐资格组织的附加披露事项。具有公开募捐资格的慈善组织须审计财务会计报告，并通过全国平台定期公开募捐和项目实施情况。 -/
def additionalDisclosure (qualified audited fundraisingUpdates projectUpdates : Bool) : Bool :=
  !qualified || (audited && fundraisingUpdates && projectUpdates)
theorem qualifiedDisclosureRequirements (fundraising projects : Bool) :
    additionalDisclosure true true fundraising projects = (fundraising && projects) := rfl
example : additionalDisclosure true true true true = true := by decide
example : additionalDisclosure true false true true = false := by decide
```

</details>

> 第二十五条　经受益人同意，捐赠人对其捐赠的慈善项目可以冠名纪念，法律法规规定需要批准的，适用其规定。
> 捐赠人可以与受益人、接受捐赠的慈善组织等依法签订书面协议，对冠名捐赠的设立和取消条件、方式、期限等作出约定。

[第 25 条 · 冠名纪念的同意和审批 · 查看 Lean 形式化](重庆市慈善条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 冠名纪念的同意和审批。受益人同意是冠名纪念的条件，法律法规规定须批准时还应获批准。 -/
def commemorativeNaming (consent approvalRequired approved : Bool) : Bool :=
  consent && (!approvalRequired || approved)
theorem approvalWhenRequired (approved : Bool) :
    commemorativeNaming true true approved = approved := rfl
example : commemorativeNaming true false false = true := by decide
example : commemorativeNaming false true true = false := by decide
```

</details>

### [重庆市户外广告管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f)

索引公布日 2022-09-28，施行日 2022-11-01。

> 第十六条　按照户外广告设置规划，可以在非市政设施上设置户外广告的，设置人应当与业主签订合同，并在签订合同前到有关行政主管部门查阅户外广告设置规划和技术规范，依法接受有关行政主管部门的监督检查。

[第 16 条 · 非市政设施广告办理 · 查看 Lean 形式化](重庆市户外广告管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非市政设施广告办理。规划允许设置时与业主签合同，签订前查阅规划和技术规范，并接受主管部门监督。 -/
def nonMunicipalAdvertisingCompliance (nonMunicipalFacility planPermitsAdvertising signsOwnerContract reviewsPlanBeforeContract reviewsTechnicalRulesBeforeContract acceptsOversight : Bool) : Bool :=
  !(nonMunicipalFacility && planPermitsAdvertising) || (signsOwnerContract && reviewsPlanBeforeContract && reviewsTechnicalRulesBeforeContract && acceptsOversight)
theorem nonMunicipalAdvertisingComplianceRequired (signsOwnerContract reviewsPlanBeforeContract reviewsTechnicalRulesBeforeContract acceptsOversight : Bool) :
    nonMunicipalAdvertisingCompliance true true signsOwnerContract reviewsPlanBeforeContract reviewsTechnicalRulesBeforeContract acceptsOversight = true ↔ signsOwnerContract = true ∧ reviewsPlanBeforeContract = true ∧ reviewsTechnicalRulesBeforeContract = true ∧ acceptsOversight = true := by
  simp [nonMunicipalAdvertisingCompliance, Bool.and_eq_true, and_assoc]
example : nonMunicipalAdvertisingCompliance true true true true true true = true := by decide
example : nonMunicipalAdvertisingCompliance true true false true true true = false := by decide
```

</details>

> 第二十二条　除公共交通工具外，企业、个体工商户利用自有车辆发布的广告内容仅限于其名称、字号、标志。

[第 22 条 · 自有车辆广告内容 · 查看 Lean 形式化](重庆市户外广告管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自有车辆广告内容。公共交通工具除外，企业和个体经营者在自有车辆上发布的内容仅限名称字号标志。 -/
inductive VehicleAdvertContent where
  | registeredName | businessName | mark | other
  deriving DecidableEq
def vehicleContentRestrictionComplies (companyOrTrader ownVehicle publicTransport : Bool)
    (content : VehicleAdvertContent) : Bool :=
  !(companyOrTrader && ownVehicle && !publicTransport) || (content != .other)
theorem companyVehicleAdvertisingIff (content : VehicleAdvertContent) :
    vehicleContentRestrictionComplies true true false content = true ↔ content ≠ .other := by
  cases content <;> decide
example : vehicleContentRestrictionComplies true true false .mark = true := by decide
example : vehicleContentRestrictionComplies true true false .other = false := by decide
```

</details>

### [重庆市技术市场条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42)

索引公布日 2012-11-29。

> 第五条　凡有益于经济建设、社会发展和科技进步的技术、技术信息，除国家另有规定的以外，均可进入技术市场。

[第 5 条 · 技术市场准入 · 查看 Lean 形式化](重庆市技术市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术市场准入。有益于条文所列事项的技术及技术信息可入市，国家另有规定除外。 -/
def technologyMarketEntry (technologyOrInformation usefulToCoveredGoals nationalException : Bool) : Bool :=
  technologyOrInformation && usefulToCoveredGoals && !nationalException
theorem technologyMarketEntryIff (technologyOrInformation usefulToCoveredGoals nationalException : Bool) :
    technologyMarketEntry technologyOrInformation usefulToCoveredGoals nationalException = true ↔
    technologyOrInformation = true ∧ usefulToCoveredGoals = true ∧ nationalException = false := by
  cases technologyOrInformation <;> cases usefulToCoveredGoals <;> cases nationalException <;> decide
example : technologyMarketEntry true true false = true := by decide
example : technologyMarketEntry true true true = false := by decide
```

</details>

> 第十二条　技术贸易的价款、使用费或报酬，由当事人议定，也可参照资产评估机构的评估结论议定。

[第 12 条 · 技术贸易价款协商 · 查看 Lean 形式化](重庆市技术市场条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术贸易价款协商。价款、使用费或报酬由当事人议定，也可参照评估结论议定。 -/
inductive TechTradeItem where
  | price | usageFee | remuneration
inductive TechNegotiation where
  | direct
  | withAssessment (agencyConclusion : Option Nat)

def techTradePriceComplies (item : TechTradeItem) (agreed : TechTradeItem → Option Nat)
    (target : Nat) (route : TechNegotiation) : Bool :=
  decide (agreed item = some target) &&
    match route with
    | .direct => true
    | .withAssessment conclusion => conclusion.isSome

theorem techTradeRequiresPartyAgreement (item : TechTradeItem) (agreed : TechTradeItem → Option Nat)
    (target : Nat) (route : TechNegotiation) (h : techTradePriceComplies item agreed target route = true) :
    agreed item = some target := by
  simp only [techTradePriceComplies, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

example : techTradePriceComplies .price (fun _ => some 80) 80 .direct = true := by decide
example : techTradePriceComplies .usageFee (fun _ => some 80) 80 (.withAssessment (some 90)) = true := by decide
example : techTradePriceComplies .remuneration (fun _ => none) 90 (.withAssessment (some 90)) = false := by decide
example : techTradePriceComplies .price (fun _ => some 80) 80 (.withAssessment none) = false := by decide
```

</details>

> 第二十四条　经备案登记的技术合同，接受技术的当事人所支付的价款和实施技术合同发生的费用，在成本费中列支。其实施成功后，可从新增利润中连续三至五年提取百分之五至百分之十的奖励费，奖励为完成该项技术转化做出重要贡献的人员。奖励费在成本费用中列支，不计入单位工资总额。

[第 24 条 · 技术转化奖励和费用 · 查看 Lean 形式化](重庆市技术市场条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术转化奖励和费用。经备案合同受让方价款和费用列成本。成功后可按新增利润的5%到10%连续提取3到5年，奖励重要贡献者，计成本不进工资总额。 -/
def techRewardAuthorized (registered successful importantContributor fromNewProfit chargedAsCost
    excludedFromPayroll : Bool) (years percent : Nat) : Bool :=
  registered && successful && importantContributor && fromNewProfit && chargedAsCost &&
  excludedFromPayroll && decide (3 ≤ years ∧ years ≤ 5 ∧ 5 ≤ percent ∧ percent ≤ 10)
def chargesTechContractToCost (registered priceAsCost expensesAsCost : Bool) : Bool :=
  !registered || (priceAsCost && expensesAsCost)
theorem techRewardsLowerLimits : techRewardAuthorized true true true true true true 3 5 = true := by decide
example : techRewardAuthorized true true true true true true 5 10 = true := by decide
example : techRewardAuthorized true true true true true true 6 5 = false := by decide
example : techRewardAuthorized true true true true true true 3 4 = false := by decide
example : chargesTechContractToCost true true false = false := by decide
```

</details>

### [重庆市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725)

索引公布日 2021-01-25，施行日 2021-03-01。

> 第二十条　文明使用网络方面，遵守下列行为规范：
> （一）传播先进文化，抵制虚假、恐怖、暴力、色情、低俗等不良信息；
> （二）尊重知识产权，不剽窃他人作品；
> （三）尊重他人隐私，不窥探、传播他人私密信息；
> （四）文明互动、理性表达，抵制谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为；
> （五）其他文明使用网络的行为规范。

[第 20 条 · 文明用网规范 · 查看 Lean 形式化](重庆市文明行为促进条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明用网规范。遵守宣传、知识产权、隐私、理性表达、反网络暴力和其他文明规范。 -/
def civilOnlineConduct (promotesConstructiveContent rejectsHarmfulInformation respectsCopyright respectsPrivacy engagesCivilly rejectsOnlineHarassment followsOtherCivilConductRules : Bool) : Bool :=
  promotesConstructiveContent && rejectsHarmfulInformation && respectsCopyright && respectsPrivacy && engagesCivilly && rejectsOnlineHarassment && followsOtherCivilConductRules

theorem civilOnlineConductIff (promotesConstructiveContent rejectsHarmfulInformation respectsCopyright respectsPrivacy engagesCivilly rejectsOnlineHarassment followsOtherCivilConductRules : Bool) :
    civilOnlineConduct promotesConstructiveContent rejectsHarmfulInformation respectsCopyright respectsPrivacy engagesCivilly rejectsOnlineHarassment followsOtherCivilConductRules = true ↔ promotesConstructiveContent = true ∧ rejectsHarmfulInformation = true ∧ respectsCopyright = true ∧ respectsPrivacy = true ∧ engagesCivilly = true ∧ rejectsOnlineHarassment = true ∧ followsOtherCivilConductRules = true := by
  simp [civilOnlineConduct, Bool.and_eq_true, and_assoc]

example : civilOnlineConduct true true true true true true true = true := by decide
example : civilOnlineConduct false true true true true true true = false := by decide
example : civilOnlineConduct true false true true true true true = false := by decide
example : civilOnlineConduct true true false true true true true = false := by decide
example : civilOnlineConduct true true true false true true true = false := by decide
example : civilOnlineConduct true true true true false true true = false := by decide
example : civilOnlineConduct true true true true true false true = false := by decide
example : civilOnlineConduct true true true true true true false = false := by decide
```

</details>

> 第二十六条　村、社区、单位、行业等可以在民主协商的基础上制定村规民约、居民公约、管理规约等文明行为自律自治规范。市、区县（自治县）精神文明建设委员会办事机构应当给予指导。
> 自律自治规范对文明行为有规定的，单位和个人应当遵守，但违反法律、法规和公序良俗的除外。

[第 26 条 · 文明行为自律自治规范的遵守义务 · 查看 Lean 形式化](重庆市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为自律自治规范的遵守义务。自律自治规范对文明行为有规定时，单位和个人应遵守，违反法律、法规和公序良俗的除外。 -/
def mustObserveLocalRule (governs conflictsLaw conflictsRegulation conflictsPublicOrder : Bool) : Bool :=
  governs && !(conflictsLaw || conflictsRegulation || conflictsPublicOrder)

theorem complianceDependsOnValidRule (g l r p : Bool) :
    mustObserveLocalRule g l r p = true ↔ g = true ∧ l = false ∧ r = false ∧ p = false := by
  cases g <;> cases l <;> cases r <;> cases p <;> decide

example : mustObserveLocalRule true false false false = true := rfl
example : mustObserveLocalRule true false true false = false := rfl
example : mustObserveLocalRule true false false true = false := rfl
```

</details>

> 第三十六条　在公共服务场所实施不文明行为，扰乱公共服务秩序的，公共服务单位应当予以制止。行为人无正当理由继续实施的，公共服务单位可以暂时停止为其提供服务。

[第 36 条 · 公共服务单位暂时停止服务 · 查看 Lean 形式化](重庆市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务单位暂时停止服务。在公共服务场所实施不文明行为并扰乱公共服务秩序，公共服务单位应制止。行为人无正当理由继续实施时，可暂时停止服务。 -/
def mustIntervene (publicServicePlace uncivil disruptsService : Bool) : Bool :=
  publicServicePlace && uncivil && disruptsService

def mayPauseService (publicServicePlace uncivil disruptsService continues justified : Bool) : Bool :=
  mustIntervene publicServicePlace uncivil disruptsService && continues && !justified

theorem justifiedContinuationBarsSuspension (venue behavior disorder continues : Bool) :
    mayPauseService venue behavior disorder continues true = false := by
  simp [mayPauseService]

example : mayPauseService true true true true false = true := rfl
example : mayPauseService true true false true false = false := rfl
example : mayPauseService true true true false false = false := rfl
```

</details>

> 第五十六条　不文明行为应当受到行政处罚但情节轻微，行为人自愿申请参加并完成公益服务的，依法从轻、减轻或者不予行政处罚。
> 参加公益服务的具体办法，由市人民政府制定。

[第 56 条 · 完成公益服务后的行政处罚处理 · 查看 Lean 形式化](重庆市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 完成公益服务后的行政处罚处理。不文明行为原应受行政处罚且情节轻微，行为人自愿申请并完成公益服务时，依法从轻、减轻或者不予行政处罚。 -/
def qualifiesForCommunityServiceDisposition (punishable minor voluntary applied completed : Bool) : Bool :=
  punishable && minor && voluntary && applied && completed

theorem voluntaryCompletionRequired (p m v a c : Bool)
    (h : qualifiesForCommunityServiceDisposition p m v a c = true) :
    v = true ∧ a = true ∧ c = true := by
  cases p <;> cases m <;> cases v <;> cases a <;> cases c <;>
    simp_all [qualifiesForCommunityServiceDisposition]

example : qualifiesForCommunityServiceDisposition true true true true true = true := rfl
example : qualifiesForCommunityServiceDisposition true true true true false = false := rfl
example : qualifiesForCommunityServiceDisposition true false true true true = false := rfl
```

</details>

> 第五十七条　行为人多次故意实施不文明行为，或者故意实施不文明行为并造成恶劣社会影响，或者教唆、诱骗未成年人实施不文明行为的，可以将其违法实施行为的情况纳入不文明行为记录。
> 不文明行为记录可以送达行为人工作单位或者其住所地、经常居住地村（居）民委员会。受送达的单位、组织应当对行为人进行批评教育，并向记录机关及时反馈。
> 不文明行为记录的认定标准、程序、异议申诉和退出机制等具体办法，由市人民政府制定。

[第 57 条 · 不文明行为记录的纳入条件 · 查看 Lean 形式化](重庆市文明行为促进条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为记录的纳入条件。多次故意实施、故意实施并造成恶劣社会影响、教唆或诱骗未成年人实施，均为可能纳入违法行为记录的事由。 -/
def mayRecord (unlawful repeated intentional severeImpact inducedMinor : Bool) : Bool :=
  unlawful && ((intentional && (repeated || severeImpact)) || inducedMinor)

theorem recordingWithoutIntent (u r s m : Bool) :
    mayRecord u r false s m = true ↔ u = true ∧ m = true := by
  cases u <;> cases m <;> simp [mayRecord]

example : mayRecord true true true false false = true := rfl
example : mayRecord true false true true false = true := rfl
example : mayRecord true true false true false = false := rfl
```

</details>

### [重庆市村镇供水条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第二十一条　患有痢疾、伤寒、甲型病毒性肝炎、戊型病毒性肝炎、活动性肺结核等传染病，化脓性或者渗出性皮肤病或者其他有碍饮用水卫生的疾病的病人和病原携带者，在治愈前不得直接从事供水、管水工作。

[第 21 条 · 供水管水人员限制 · 查看 Lean 形式化](重庆市村镇供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水管水人员限制。所列疾病患者或病原携带者，治愈前不得直接供水或管水。模型只核对岗位资格。 -/
def directWaterWorkBanned (coveredPatientOrCarrier recovered directWaterWork : Bool) : Bool :=
  coveredPatientOrCarrier && !recovered && directWaterWork
theorem directWaterWorkRestrictionIff (coveredPatientOrCarrier recovered directWaterWork : Bool) :
    directWaterWorkBanned coveredPatientOrCarrier recovered directWaterWork = true ↔
    coveredPatientOrCarrier = true ∧ recovered = false ∧ directWaterWork = true := by
  cases coveredPatientOrCarrier <;> cases recovered <;> cases directWaterWork <;> decide
example : directWaterWorkBanned true false true = true := by decide
example : directWaterWorkBanned true true true = false := by decide
```

</details>

> 第二十二条　市、区县（自治县）水利、疾病预防控制部门应当开展制水消毒、水质检测及安全生产等关键岗位的技术培训。

[第 22 条 · 部门培训职责 · 查看 Lean 形式化](重庆市村镇供水条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门培训职责。市区县水利及疾控部门负责关键岗位技术培训。模型记录培训覆盖范围。 -/
def waterAuthorityTrainingMandate (municipalAndCountyLevels waterAndDiseaseControlAuthorities coversDisinfectionRoles coversWaterTestingRoles coversWorkSafetyRoles : Bool) : Bool :=
  municipalAndCountyLevels && waterAndDiseaseControlAuthorities && coversDisinfectionRoles && coversWaterTestingRoles && coversWorkSafetyRoles

theorem waterAuthorityTrainingMandateIff (municipalAndCountyLevels waterAndDiseaseControlAuthorities coversDisinfectionRoles coversWaterTestingRoles coversWorkSafetyRoles : Bool) :
    waterAuthorityTrainingMandate municipalAndCountyLevels waterAndDiseaseControlAuthorities coversDisinfectionRoles coversWaterTestingRoles coversWorkSafetyRoles = true ↔ municipalAndCountyLevels = true ∧ waterAndDiseaseControlAuthorities = true ∧ coversDisinfectionRoles = true ∧ coversWaterTestingRoles = true ∧ coversWorkSafetyRoles = true := by
  simp [waterAuthorityTrainingMandate, Bool.and_eq_true, and_assoc]

example : waterAuthorityTrainingMandate true true true true true = true := by decide
example : waterAuthorityTrainingMandate false true true true true = false := by decide
example : waterAuthorityTrainingMandate true false true true true = false := by decide
example : waterAuthorityTrainingMandate true true false true true = false := by decide
example : waterAuthorityTrainingMandate true true true false true = false := by decide
example : waterAuthorityTrainingMandate true true true true false = false := by decide
```

</details>

### [重庆市林地保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十二条　林地经营单位经林地所有权单位同意，可以将边远交错的林地与相邻单位的林地或其他土地相互调换。调换国有林地的，应取得当地区县（自治县、市）林业主管部门同意。林地调换单位凭调换协议书向有关部门办理权属变更手续。

[第 12 条 · 边远交错林地相互调换的同意条件 · 查看 Lean 形式化](重庆市林地保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 边远交错林地相互调换的同意条件。林地经营单位与相邻单位调换边远交错林地须经所有权单位同意，国有林地还须经当地林业主管部门同意。 -/
def exchangeConsentsMet (stateOwned ownerConsent forestryConsent : Bool) : Bool :=
  ownerConsent && (!stateOwned || forestryConsent)

theorem stateForestExchangeNeedsForestryConsent (forestryConsent : Bool) :
    exchangeConsentsMet true true forestryConsent = forestryConsent := by
  cases forestryConsent <;> rfl

example : exchangeConsentsMet false true false = true := by decide
example : exchangeConsentsMet true true false = false := by decide
example : exchangeConsentsMet false false true = false := by decide
```

</details>

> 第十三条　林地所有权或使用权争议，由当事人依法协商解决，协商不成的，按以下规定处理：
> （一）国有林地之间、国有林地与集体林地之间的权属争议，由所在区县（自治县、市）人民政府处理；跨区县（自治县、市）的，报市人民政府处理；
> （二）集体林地的权属争议，由乡（民族乡、镇）人民政府调处；协调不成的，报区县（自治县、市）人民政府处理；跨区县（自治县、市）的，报市人民政府处理。

[第 13 条 · 林地权属争议处理机关 · 查看 Lean 形式化](重庆市林地保护管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林地权属争议处理机关。先由当事人协商，协商不成时跨区县的报市政府，区县内涉及国有林地的由区县政府处理，纯集体林地先由乡镇政府调处，调处不成再报区县政府。 -/
inductive ForestDisputeRoute where
  | negotiated | township | district | municipality
  deriving DecidableEq

def forestDisputeRoute (negotiated crossDistrict involvesStateLand
    townshipMediationFailed : Bool) : ForestDisputeRoute :=
  if negotiated then .negotiated
  else if crossDistrict then .municipality
  else if involvesStateLand || townshipMediationFailed then .district
  else .township

theorem failedTownshipMediationGoesToDistrict :
    forestDisputeRoute false false false true = .district := rfl

example : forestDisputeRoute false false false false = .township := by decide
example : forestDisputeRoute false true false true ≠ .district := by decide
example : forestDisputeRoute false false true false = .district := by decide
```

</details>

> 第十六条　林业主管部门负责编制林地的保护和利用规划，经上一级林业主管部门审查，报同级人民政府批准。
> 林地的保护和利用规划，应当与土地利用总体规划相协调；在城市规划区的林地规划，应当符合城市总体规划的要求。
> 林地的保护和利用规划的变更，须经原批准机关同意。

[第 16 条 · 林地保护利用规划的程序和规划衔接 · 查看 Lean 形式化](重庆市林地保护管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林地保护利用规划的程序和规划衔接。须经上一级林业主管部门审查并报同级政府批准，且与土地利用总体规划协调。位于城市规划区的还须符合城市总体规划，变更须经原批准机关同意。 -/
def forestPlanRequirements (reviewed approved coordinated inUrbanArea
    conformsToUrbanPlan amended originalAuthorityConsents : Bool) : Bool :=
  reviewed && approved && coordinated && (!inUrbanArea || conformsToUrbanPlan) &&
    (!amended || originalAuthorityConsents)

theorem urbanPlanningAmendmentNeedsBoth (conforms consents : Bool) :
    forestPlanRequirements true true true true conforms true consents =
      (conforms && consents) := by
  cases conforms <;> cases consents <;> rfl

example : forestPlanRequirements true true true false false false false = true := by decide
example : forestPlanRequirements true true true true true true false = false := by decide
```

</details>

> 第二十四条　经批准征收、征用的林地，从正式交付之日起，六个月未破土动工的，视为荒芜土地，凡造成荒芜林地的单位和个人，应当交纳土地荒芜费。

[第 24 条 · 已获批准征收征用林地的荒芜认定 · 查看 Lean 形式化](重庆市林地保护管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已获批准征收征用林地的荒芜认定。获批林地从正式交付起满六个月而未破土动工的，视为荒芜土地。 -/
def deemedFallow (approved startedWork : Bool) (monthsSinceHandover : Nat) : Bool :=
  approved && !startedWork && decide (6 ≤ monthsSinceHandover)

theorem fallowAtSixMonths (startedWork : Bool) :
    deemedFallow true startedWork 6 = !startedWork := by
  cases startedWork <;> rfl

example : deemedFallow true false 7 = true := by decide
example : deemedFallow true false 5 = false := by decide
example : deemedFallow false false 9 = false := by decide
```

</details>

### [重庆市查禁赌博条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09)

索引公布日 2011-11-29。

> 第二条　本条例查禁的赌博，是指以财物作注比输赢，依照本条例规定应受处罚的行为。

[第 2 条 · 条例所查禁赌博的定义 · 查看 Lean 形式化](重庆市查禁赌博条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例所查禁赌博的定义。以财物作注比输赢并依条例应予处罚。 -/
def prohibitedBet (propertyStaked comparesWinLoss punishableUnderRegulation : Bool) : Bool :=
  propertyStaked && comparesWinLoss && punishableUnderRegulation

theorem sanction_condition_required :
    prohibitedBet true true false = false := rfl

example : prohibitedBet true true true = true := rfl
example : prohibitedBet false true true = false := rfl
```

</details>

> 第五条　以营利为目的，聚众赌博、以赌博为业的，或者开设赌场的，依法追究刑事责任。

[第 5 条 · 依法追究刑事责任的行为类型 · 查看 Lean 形式化](重庆市查禁赌博条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法追究刑事责任的行为类型。以营利为目的聚众赌博或者以赌博为业，以及开设赌场，属于条文列明类型。 -/
def criminalReferralGround (forProfit gathersGamblers gamblingOccupation opensCasino : Bool) : Bool :=
  (forProfit && (gathersGamblers || gamblingOccupation)) || opensCasino

theorem casino_is_separate_ground (profit gathering occupation : Bool) :
    criminalReferralGround profit gathering occupation true = true := by
  cases profit <;> cases gathering <;> cases occupation <;> rfl

example : criminalReferralGround true false true false = true := rfl
example : criminalReferralGround true false false false = false := rfl
```

</details>

> 第十四条　赌具、赌资应予以收缴，赌博获得的财物应予以追缴。赌博者之间因赌博形成的债权、债务，一律无效。
> 明知是赌博而提供资金所形成的债权、债务不受法律保护。

[第 14 条 · 赌具赌资、所得财物和债权债务的处理 · 查看 Lean 形式化](重庆市查禁赌博条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赌具赌资、所得财物和债权债务的处理。赌具赌资收缴，所得财物追缴。赌博者之间因赌博形成的债权债务无效，明知赌博而提供资金形成的债权债务不受法律保护。 -/
inductive Subject where
  | implements | stakes | proceeds | gamblingDebts | knowingFinancingDebts
inductive Consequence where
  | confiscated | recovered | invalid | unprotected

def consequence : Subject → Consequence
  | .implements | .stakes => .confiscated
  | .proceeds => .recovered
  | .gamblingDebts => .invalid
  | .knowingFinancingDebts => .unprotected

theorem stakes_and_proceeds_differ :
    consequence .stakes ≠ consequence .proceeds := by
  intro h
  cases h

example : consequence .gamblingDebts = .invalid := rfl
example : consequence .knowingFinancingDebts ≠ .invalid := by
  intro h
  cases h
```

</details>

### [重庆市标准化条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21)

索引公布日 2021-11-25，施行日 2022-03-01。

> 第十一条　为满足地方自然条件、风俗习惯等特殊技术要求，市标准化行政主管部门可以在农业、工业、服务业以及社会事业等领域制定地方标准。
> 对暂不具备制定地方标准条件，又需要统一技术要求的，市标准化行政主管部门可以组织制定地方标准化指导性技术文件。地方标准化指导性技术文件有效期最长不超过五年，制定程序适用本条例规定的地方标准制定程序。

[第 11 条 · 地方标准化指导性技术文件 · 查看 Lean 形式化](重庆市标准化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方标准化指导性技术文件。暂不具备制定地方标准条件且需要统一技术要求时，可以制定指导性技术文件，期限最长五年，并适用地方标准制定程序。 -/
def technicalGuidanceOk (readyForStandard mustUnify followsStandardProcedure : Bool) (years : Nat) : Bool :=
  !readyForStandard && mustUnify && followsStandardProcedure && decide (years ≤ 5)

theorem guidanceOverFiveYearsFails (years : Nat) (h : 5 < years) :
    technicalGuidanceOk false true true years = false := by
  simp [technicalGuidanceOk, Nat.not_le_of_lt h]

example : technicalGuidanceOk false true true 5 = true := by decide
example : technicalGuidanceOk false true true 6 = false := by decide
example : technicalGuidanceOk true true true 5 = false := by decide
```

</details>

> 第十三条　市标准化行政主管部门应当每年公开征集地方标准立项建议。市有关行政主管部门应当按照市标准化行政主管部门征集地方标准立项建议的要求，汇总研究本部门、本行业的立项建议并向市标准化行政主管部门提出地方标准立项申请。市标准化行政主管部门应当组织开展立项论证，编制地方标准制定计划，并向社会公布。
> 为保障重大公共利益或者应对突发事件，需要及时出台地方标准的，可以快速立项，优先制定。

[第 13 条 · 地方标准快速立项 · 查看 Lean 形式化](重庆市标准化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方标准快速立项。为保障重大公共利益或应对突发事件而需要及时出台地方标准时，可以快速立项、优先制定。 -/
def fastTrackEligible (majorPublicInterest emergency urgent : Bool) : Bool :=
  urgent && (majorPublicInterest || emergency)

theorem fastTrackRequiresUrgency (majorPublicInterest emergency : Bool) :
    fastTrackEligible majorPublicInterest emergency false = false := by
  simp [fastTrackEligible]

example : fastTrackEligible true false true = true := by decide
example : fastTrackEligible false true false = false := by decide
example : fastTrackEligible false false true = false := by decide
```

</details>

> 第二十四条　市标准化行政主管部门应当根据地方标准信息反馈和评估情况组织对地方标准进行复审，复审周期不超过五年。市有关行政主管部门应当在本部门、本行业地方标准复审周期届满前六个月内将复审报告送市标准化行政主管部门。
> 市标准化行政主管部门应当根据复审报告作出地方标准继续有效、修订或者废止的复审结论，对继续有效和需要废止的，应当及时公告；对需要修订的，应当及时组织修订。

[第 24 条 · 地方标准复审结论 · 查看 Lean 形式化](重庆市标准化条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方标准复审结论。继续有效或废止的结论应及时公告，需要修订的结论应及时组织修订。 -/
inductive ReviewOutcome where
  | retained
  | revised
  | repealed

def reviewFollowUpOk (outcome : ReviewOutcome) (promptAnnouncement promptRevision : Bool) : Bool :=
  match outcome with
  | .retained => promptAnnouncement
  | .revised => promptRevision
  | .repealed => promptAnnouncement

theorem revisionRequiresTimelyOrganization (announcement revision : Bool) :
    reviewFollowUpOk .revised announcement revision = revision := rfl

example : reviewFollowUpOk .repealed true false = true := by decide
example : reviewFollowUpOk .revised true false = false := by decide
example : reviewFollowUpOk .revised false true = true := by decide
```

</details>

> 第二十六条　企业应当公开其执行的产品或者服务标准的编号和名称；企业执行自行制定的企业标准的，应当通过标准信息公共服务平台公开产品、服务的功能指标，产品的性能指标，产品抽样方法、检验方法及判定规则。
> 企业应当按照其自我声明公开的执行标准组织生产经营活动，其生产的产品、提供的服务应当符合执行标准的技术要求。

[第 26 条 · 企业执行标准公开 · 查看 Lean 形式化](重庆市标准化条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业执行标准公开。企业均应公开执行标准的编号和名称，执行自行制定的企业标准时还应在规定平台公开适用的指标和方法。 -/
def productStandardDisclosureOk (ownStandard number name viaPlatform functions performance sampling inspection decisionRules : Bool) : Bool :=
  number && name &&
    (!ownStandard || (viaPlatform && functions && performance && sampling && inspection && decisionRules))

theorem ownProductStandardNeedsSampling :
    productStandardDisclosureOk true true true true true true false true true = false := by decide

example : productStandardDisclosureOk true true true true true true true true true = true := by decide
example : productStandardDisclosureOk false true true false false false false false false = true := by decide
example : productStandardDisclosureOk true true true false true true true true true = false := by decide
```

</details>

### [重庆市档案条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9)

索引公布日 2025-05-29，施行日 2025-07-01。

> 第十六条　机关、团体、企业事业单位和其他组织应当加强建设项目档案、科学技术研究档案的收集、整理和归档，按照规定进行档案验收、鉴定，并向有关档案馆或者单位移交档案。
> 市、区县（自治县）重点建设项目、重大科学技术研究项目，有关主管部门或者单位应当自通过验收、鉴定之日起六个月内，将档案管理情况向同级档案主管部门报告。

[第 16 条 · 重点建设及重大科研项目的档案报告 · 查看 Lean 形式化](重庆市档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点建设及重大科研项目的档案报告。市、区县重点建设项目或重大科技研究项目通过验收、鉴定后，有关主管部门或者单位须在六个月内向同级档案主管部门报告档案管理情况。 -/
def specialProjectReportDue (keyConstruction majorResearch passedReview : Bool) : Bool :=
  (keyConstruction || majorResearch) && passedReview

def specialProjectReportCompliant (sameLevel : Bool) (monthsElapsed : Nat) : Bool :=
  sameLevel && decide (monthsElapsed ≤ 6)

theorem keyProjectReportFailsAfterSixMonths (months : Nat) (h : 6 < months) :
    specialProjectReportDue true false true = true ∧
      specialProjectReportCompliant true months = false := by
  simp [specialProjectReportDue, specialProjectReportCompliant, Nat.not_le_of_lt h]

example : specialProjectReportCompliant true 6 = true := by decide
example : specialProjectReportCompliant true 7 = false := by decide
example : specialProjectReportDue false true false = false := by decide
example : specialProjectReportCompliant false 6 = false := by decide
```

</details>

> 第二十条　机关、团体、企业事业单位和其他组织应当定期对本单位保管的保管期限届满的档案进行鉴定，形成鉴定工作报告。
> 经鉴定仍需继续保存的档案，应当重新划定保管期限并作出标注。经鉴定需要销毁的档案，应当按照国家有关规定予以销毁。
> 禁止篡改、损毁、伪造档案。禁止擅自销毁档案。

[第 20 条 · 鉴定后继续保存 · 查看 Lean 形式化](重庆市档案条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鉴定后继续保存。经鉴定仍需保存的档案，应同时重新划定保管期限并作出标注。 -/
def continuedRetentionCompliant (newPeriodSet marked : Bool) : Bool :=
  newPeriodSet && marked

theorem redeterminedRetentionStillRequiresMarking (marked : Bool)
    (h : continuedRetentionCompliant true marked = true) : marked = true := by
  simpa [continuedRetentionCompliant] using h

example : continuedRetentionCompliant true true = true := by decide
example : continuedRetentionCompliant true false = false := by decide
example : continuedRetentionCompliant false true = false := by decide
```

</details>

> 第二十三条　地方国家档案馆应当创新档案利用服务形式，提高档案利用服务质量，为馆藏档案利用提供快捷便利的服务。机关、团体、企业事业单位和其他组织应当发挥主体作用，对保存的档案依法有序进行开发利用。
> 向档案馆移交、捐献、寄存档案的单位和个人，可以优先利用该档案，并可以对该档案中不宜向社会开放的部分提出限制利用的意见，档案馆应当予以支持，提供便利。

[第 23 条 · 档案提供者的优先利用及限制意见 · 查看 Lean 形式化](重庆市档案条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案提供者的优先利用及限制意见。移交、捐献或寄存档案的人可以优先利用同一档案，并可对其中不宜开放的部分提出限制利用意见。 -/
def archiveUsePriority (transferred donated deposited : Bool) : Bool :=
  transferred || donated || deposited

def maySuggestRestrictedUse (transferred donated deposited unsuitableForOpening : Bool) : Bool :=
  archiveUsePriority transferred donated deposited && unsuitableForOpening

theorem priorityDoesNotAloneQualifyForRestriction (transferred donated deposited : Bool) :
    maySuggestRestrictedUse transferred donated deposited false = false := by
  simp [maySuggestRestrictedUse]

example : maySuggestRestrictedUse false true false true = true := by decide
example : maySuggestRestrictedUse false false true false = false := by decide
example : maySuggestRestrictedUse false false false true = false := by decide
```

</details>

> 第二十五条　公布属于国家所有的档案应当符合法律法规的规定，未经档案馆或者有关机关同意，任何单位和个人无权公布。

[第 25 条 · 国家所有档案的公布条件 · 查看 Lean 形式化](重庆市档案条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家所有档案的公布条件。公布国家所有档案须符合法律法规规定，并取得档案馆或者有关机关同意。 -/
def stateArchivePublicationConditions (lawful archiveConsent authorityConsent : Bool) : Bool :=
  lawful && (archiveConsent || authorityConsent)

theorem archiveConsentDoesNotReplaceLegalCompliance (authorityConsent : Bool) :
    stateArchivePublicationConditions false true authorityConsent = false := by
  simp [stateArchivePublicationConditions]

example : stateArchivePublicationConditions true false true = true := by decide
example : stateArchivePublicationConditions true false false = false := by decide
example : stateArchivePublicationConditions false true false = false := by decide
```

</details>

### [重庆市森林防火条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00)

索引公布日 2018-07-26，施行日 2018-07-26。

> 第三条　森林防火工作实行预防为主、科学扑救、积极消灭的方针。

[第 3 条 · 工作方针 · 查看 Lean 形式化](重庆市森林防火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作方针。本条方针包括预防为主、科学扑救和积极消灭。 -/
def forestFirePolicy (preventionFirst scienceBasedResponse activeSuppression : Bool) : Bool :=
  preventionFirst && scienceBasedResponse && activeSuppression

theorem forestFirePolicyIff (preventionFirst scienceBasedResponse activeSuppression : Bool) :
    forestFirePolicy preventionFirst scienceBasedResponse activeSuppression = true ↔ preventionFirst = true ∧ scienceBasedResponse = true ∧ activeSuppression = true := by
  simp [forestFirePolicy, Bool.and_eq_true, and_assoc]

example : forestFirePolicy true true true = true := by decide
example : forestFirePolicy false true true = false := by decide
example : forestFirePolicy true false true = false := by decide
example : forestFirePolicy true true false = false := by decide
```

</details>

> 第四条　森林防火工作实行各级人民政府行政首长负责制。

[第 4 条 · 行政首长负责制 · 查看 Lean 形式化](重庆市森林防火条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政首长负责制。森林防火工作要求各级人民政府实行行政首长负责制。 -/
def forestFireResponsibilityAllocation (governmentAtEachLevelCovered administrativeHeadResponsible : Bool) : Bool :=
  governmentAtEachLevelCovered && administrativeHeadResponsible

theorem forestFireResponsibilityAllocationIff (governmentAtEachLevelCovered administrativeHeadResponsible : Bool) :
    forestFireResponsibilityAllocation governmentAtEachLevelCovered administrativeHeadResponsible = true ↔ governmentAtEachLevelCovered = true ∧ administrativeHeadResponsible = true := by
  simp [forestFireResponsibilityAllocation, Bool.and_eq_true]

example : forestFireResponsibilityAllocation true true = true := by decide
example : forestFireResponsibilityAllocation false true = false := by decide
example : forestFireResponsibilityAllocation true false = false := by decide
```

</details>

> 第十四条　森林防火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林防火联防机制，划定联防区域，明确联防职责，制定联防制度和措施，共同做好联防区域内的森林防火工作。
> 市、区县（自治县）人民政府或其森林防火指挥机构，应当与驻军、武装警察部队建立森林防火军民联防制度。

[第 14 条 · 两段联防规则 · 查看 Lean 形式化](重庆市森林防火条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两段联防规则。森林防火涉及两个以上行政区域时须成立联防机制、划定区域、明确职责、制定制度及措施并共同做好防火。另列市、区县人民政府或其指挥机构与驻军和武警部队建立军民联防制度的行政安排。 -/
def crossRegionFirePrevention (regions : Nat) (mechanism area duties rules measures jointWork : Bool) : Prop :=
  2 ≤ regions → mechanism = true ∧ area = true ∧ duties = true ∧ rules = true ∧
    measures = true ∧ jointWork = true

theorem crossRegionRequirements (regions : Nat) (h : 2 ≤ regions)
    (mechanism area duties rules measures jointWork : Bool)
    (compliant : crossRegionFirePrevention regions mechanism area duties rules measures jointWork) :
    mechanism = true ∧ area = true ∧ duties = true ∧ rules = true ∧
      measures = true ∧ jointWork = true := compliant h

def civilMilitaryCoordinationEstablished (withGarrison withArmedPolice : Bool) : Bool :=
  withGarrison && withArmedPolice

theorem civilMilitaryCoordinationRequiresBoth (g p : Bool) :
    civilMilitaryCoordinationEstablished g p = true ↔ g = true ∧ p = true := by
  simp [civilMilitaryCoordinationEstablished, Bool.and_eq_true]

example : crossRegionFirePrevention 1 false false false false false false := by
  unfold crossRegionFirePrevention
  decide
example : ¬ crossRegionFirePrevention 2 true true true true false true := by
  unfold crossRegionFirePrevention
  decide
example : civilMilitaryCoordinationEstablished true true = true := by decide
example : civilMilitaryCoordinationEstablished true false = false := by decide
```

</details>

> 第十五条　村民委员会（村民小组）、居民委员会以及其他有关单位配备的专职或者兼职护林员，应当承担以下森林防火职责：
> （一）宣传森林防火工作的法律、法规；
> （二）巡山护林，制止违反规定的野外用火行为，消除火灾隐患；
> （三）及时报告火情，参加森林火灾扑救，协助调查森林火灾案件。

[第 15 条 · 护林员职责 · 查看 Lean 形式化](重庆市森林防火条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 护林员职责。有关单位配备的专兼职护林员负责宣传法规、巡山护林、制止违规野外用火、消除隐患、及时报告火情、参加扑救和协助调查。 -/
def forestRangerDuties (promotesRules patrolsAndProtects stopsUnlawfulOutdoorFires removesHazards reportsPromptly participatesInResponse assistsInvestigations : Bool) : Bool :=
  promotesRules && patrolsAndProtects && stopsUnlawfulOutdoorFires && removesHazards && reportsPromptly && participatesInResponse && assistsInvestigations

theorem forestRangerDutiesIff (promotesRules patrolsAndProtects stopsUnlawfulOutdoorFires removesHazards reportsPromptly participatesInResponse assistsInvestigations : Bool) :
    forestRangerDuties promotesRules patrolsAndProtects stopsUnlawfulOutdoorFires removesHazards reportsPromptly participatesInResponse assistsInvestigations = true ↔ promotesRules = true ∧ patrolsAndProtects = true ∧ stopsUnlawfulOutdoorFires = true ∧ removesHazards = true ∧ reportsPromptly = true ∧ participatesInResponse = true ∧ assistsInvestigations = true := by
  simp [forestRangerDuties, Bool.and_eq_true, and_assoc]

example : forestRangerDuties true true true true true true true = true := by decide
example : forestRangerDuties false true true true true true true = false := by decide
example : forestRangerDuties true false true true true true true = false := by decide
example : forestRangerDuties true true false true true true true = false := by decide
example : forestRangerDuties true true true false true true true = false := by decide
example : forestRangerDuties true true true true false true true = false := by decide
example : forestRangerDuties true true true true true false true = false := by decide
example : forestRangerDuties true true true true true true false = false := by decide
```

</details>

> 第二十条　森林防火专用车辆、电台、电子监控等器材设备，应当保持良好状态，定期进行检查，保证防火灭火需要。

[第 20 条 · 专用设备 · 查看 Lean 形式化](重庆市森林防火条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专用设备。防火专用设备须保持良好状态、定期检查并满足防火灭火需要。 -/
def forestFireEquipment (goodCondition regularChecks meetsFirePreventionAndSuppressionNeeds : Bool) : Bool :=
  goodCondition && regularChecks && meetsFirePreventionAndSuppressionNeeds

theorem forestFireEquipmentIff (goodCondition regularChecks meetsFirePreventionAndSuppressionNeeds : Bool) :
    forestFireEquipment goodCondition regularChecks meetsFirePreventionAndSuppressionNeeds = true ↔ goodCondition = true ∧ regularChecks = true ∧ meetsFirePreventionAndSuppressionNeeds = true := by
  simp [forestFireEquipment, Bool.and_eq_true, and_assoc]

example : forestFireEquipment true true true = true := by decide
example : forestFireEquipment false true true = false := by decide
example : forestFireEquipment true false true = false := by decide
example : forestFireEquipment true true false = false := by decide
```

</details>

> 第三十五条　全市设置统一的"12119"森林火灾报警电话，并与"110"、"119"报警电话实行联动。

[第 35 条 · 报警电话 · 查看 Lean 形式化](重庆市森林防火条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报警电话。全市统一使用12119作为森林火灾报警电话，并与110和119联动。 -/
def hotlineArrangement (number : Nat) (linked110 linked119 : Bool) : Bool :=
  (number == 12119) && linked110 && linked119
theorem hotlineArrangementIff (number : Nat) (linked110 linked119 : Bool) :
    hotlineArrangement number linked110 linked119 = true ↔
    number = 12119 ∧ linked110 = true ∧ linked119 = true := by
  simp [hotlineArrangement, Bool.and_eq_true, and_assoc]
example : hotlineArrangement 12119 true true = true := by decide
example : hotlineArrangement 12119 true false = false := by decide
example : hotlineArrangement 119 true true = false := by decide
```

</details>

### [重庆市植物检疫条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第一条　为了规范和加强植物检疫工作，防止植物有害生物传播蔓延，保障植物生态安全，促进农业、林业生产健康发展，根据《植物检疫条例》等法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。农业和林业生产健康发展均属立法目的。 -/
def plantProductionAims (agriculture forestry : Bool) : Bool :=
  agriculture && forestry

theorem plantProductionAims_criterion (agriculture forestry : Bool) :
    plantProductionAims agriculture forestry = (agriculture && forestry) := rfl

example : plantProductionAims true true = true := rfl
example : plantProductionAims false true = false := rfl
```

</details>

> 第二条　本市行政区域内植物、植物产品的检疫，适用本条例。
> 进出境的植物、植物产品的检疫，适用相关法律、行政法规。

[第 2 条 · 地方适用范围 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方适用范围。本市行政区域内的植物或植物产品检疫适用本条例，进出境检疫另循有关法律法规。 -/
def municipalScope (withinMunicipality plantOrProduct domesticQuarantine : Bool) : Bool :=
  withinMunicipality && plantOrProduct && domesticQuarantine

theorem municipalScope_criterion (withinMunicipality plantOrProduct domesticQuarantine : Bool) :
    municipalScope withinMunicipality plantOrProduct domesticQuarantine = (withinMunicipality && plantOrProduct && domesticQuarantine) := rfl

example : municipalScope true true true = true := rfl
example : municipalScope false true true = false := rfl
```

</details>

> 第三条　市、区县（自治县）人民政府应当加强对植物检疫工作的领导，将植物检疫纳入国民经济与社会发展规划和防灾减灾计划，落实防治目标责任制，将植物有害生物监测、普查、检疫和疫情防控所需经费纳入本级财政预算。
> 乡（镇）人民政府、街道办事处应当根据植物检疫需要，做好本辖区内植物有害生物日常巡查、发现报告和协助除治等工作。
> 村（居）民委员会应当协助乡（镇）人民政府、街道办事处开展植物检疫相关工作。

[第 3 条 · 政府规划 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府规划。植物检疫应纳入国民经济与社会发展规划和防灾减灾计划。 -/
def planningInclusion (developmentPlan disasterPlan : Bool) : Bool :=
  developmentPlan && disasterPlan

theorem planningInclusion_criterion (developmentPlan disasterPlan : Bool) :
    planningInclusion developmentPlan disasterPlan = (developmentPlan && disasterPlan) := rfl

example : planningInclusion true true = true := rfl
example : planningInclusion false true = false := rfl
```

</details>

> 第四条　市、区县（自治县）农业、林业主管部门依据各自职责，负责本行政区域内植物检疫工作。市、区县（自治县）农业、林业主管部门应当制定植物疫情应急预案，建立完善植物检疫信息系统，加强植物检疫队伍和设施建设。
> 市、区县（自治县）人民政府其他有关部门依据各自职责，做好植物检疫相关工作。

[第 4 条 · 主管部门职责 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门职责。主管部门应制定应急预案并健全信息系统。 -/
def departmentPlanning (emergencyPlan informationSystem : Bool) : Bool :=
  emergencyPlan && informationSystem

theorem departmentPlanning_criterion (emergencyPlan informationSystem : Bool) :
    departmentPlanning emergencyPlan informationSystem = (emergencyPlan && informationSystem) := rfl

example : departmentPlanning true true = true := rfl
example : departmentPlanning false true = false := rfl
```

</details>

> 第五条　市、区县（自治县）农业、林业主管部门所属的植物检疫机构负责执行植物检疫任务：
> （一）进入应施检疫的植物、植物产品的生产、加工、经营和存放等场所，实施疫情监测、调查和检疫；
> （二）依法查验植物产地检疫证书和植物检疫证书，查阅、摘录和复制与植物检疫有关的货运单、合同、发票及其他单证，并询问有关人员；
> （三）监督有关单位和个人进行隔离试种、消毒、除害处理，采取封锁、消灭等措施；
> （四）组织植物检疫人员、涉检单位或者个人进行植物检疫知识培训。

[第 5 条 · 文书查验 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文书查验。检疫机构依法查验产地检疫证书和植物检疫证书。 -/
def certificateInspection (originCertificate quarantineCertificate : Bool) : Bool :=
  originCertificate || quarantineCertificate

theorem certificateInspection_criterion (originCertificate quarantineCertificate : Bool) :
    certificateInspection originCertificate quarantineCertificate = (originCertificate || quarantineCertificate) := rfl

example : certificateInspection true false = true := rfl
example : certificateInspection false false = false := rfl
```

</details>

> 第六条　农业植物检疫和林业植物检疫分工范围如下：
> （一）农业植物检疫范围：粮、棉、油（不含木本油料）、麻、桑、茶、糖、菜、烟、水果、食用菌、绿肥等植物、植物的各部分，包括种子、苗木和其他繁殖材料，以及来源于上述植物，未经加工或者虽经加工仍有可能传播疫情的植物产品。
> （二）林业植物检疫范围：乔木、灌木、竹类、干果、花卉、中药材、木本油料、香料、牧草和用于绿化的地被植物等林业植物、植物的各部分，包括种子、苗木和其他繁殖材料，以及来源于上述植物，未经加工或者虽经加工仍有可能传播疫情的植物产品。

[第 6 条 · 农业和林业检疫分工 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L331)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业和林业检疫分工。按条文所列农业或林业植物类别确定行政管辖，采用1表示农业、2表示林业、0表示不适用。 -/
inductive PlantOriginCategory where
  | agricultural | forestry | other
  deriving DecidableEq
def plantQuarantineJurisdiction : PlantOriginCategory → Nat
  | .agricultural => 1
  | .forestry => 2
  | .other => 0
theorem plantQuarantineJurisdictionClassification : plantQuarantineJurisdiction .agricultural = 1 := by rfl
example : plantQuarantineJurisdiction .agricultural = 1 := by decide
example : plantQuarantineJurisdiction .other ≠ 1 := by decide
```

</details>

> 第七条　植物检疫机构应当根据工作需要配备专职检疫员，可以在科研、教学、生产、经营、技术推广、交通运输等单位聘请兼职植物检疫员，协助检疫工作。
> 农业、林业主管部门应当加强对检疫员的培训。

[第 7 条 · 专职人员与培训 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专职人员与培训。检疫机构按需配置专职检疫员，主管部门加强培训。 -/
def staffingAndTraining (staffedAsNeeded training : Bool) : Bool :=
  staffedAsNeeded && training

theorem staffingAndTraining_criterion (staffedAsNeeded training : Bool) :
    staffingAndTraining staffedAsNeeded training = (staffedAsNeeded && training) := rfl

example : staffingAndTraining true true = true := rfl
example : staffingAndTraining false true = false := rfl
```

</details>

> 第八条　植物检疫机构可以在植物、植物产品流通量大的车站、港口、机场、市场、仓库等设立植物检疫派出机构，开展植物检疫工作。

[第 8 条 · 派出机构设置 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 派出机构设置。流通量大的列举场所可设检疫派出机构。 -/
def branchSiteEligible (listedSite highFlow : Bool) : Bool :=
  listedSite && highFlow

theorem branchSiteEligible_criterion (listedSite highFlow : Bool) :
    branchSiteEligible listedSite highFlow = (listedSite && highFlow) := rfl

example : branchSiteEligible true true = true := rfl
example : branchSiteEligible false true = false := rfl
```

</details>

> 第十条　鼓励和支持公民、法人和其他组织依法参与植物检疫工作。
> 市、区县（自治县）人民政府及有关部门应当宣传普及植物检疫知识，增强公众防范植物疫情的意识和能力。

[第 10 条 · 参与主体 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与主体。公民、法人和其他组织属于依法参与的鼓励对象。 -/
def encouragedParticipant (citizen legalPerson otherOrganization : Bool) : Bool :=
  citizen || legalPerson || otherOrganization

theorem encouragedParticipant_criterion (citizen legalPerson otherOrganization : Bool) :
    encouragedParticipant citizen legalPerson otherOrganization = (citizen || legalPerson || otherOrganization) := rfl

example : encouragedParticipant true false false = true := rfl
example : encouragedParticipant false false false = false := rfl
```

</details>

> 第十一条　市、区县（自治县）农业、林业主管部门应当建立完善监测预警体系，对植物有害生物实施动态监测，每五年组织开展一次农业、林业植物有害生物普查。
> 发现植物有害生物发生情况的单位和个人，应当及时向所在地乡（镇）人民政府、街道办事处或者区县（自治县）农业、林业主管部门报告。
> 发生疫情的，市、区县（自治县）农业、林业主管部门应当及时组织专题调查，确定植物有害生物发生范围和程度，并按照国家有关规定报国务院农业、林业主管部门备案。

[第 11 条 · 定期普查 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期普查。以五年为一轮安排农业和林业植物有害生物普查。 -/
def surveyDue (elapsedYears : Nat) : Bool :=
  decide (5 ≤ elapsedYears)

theorem surveyDue_criterion (elapsedYears : Nat) :
    surveyDue elapsedYears = (decide (5 ≤ elapsedYears)) := rfl

example : surveyDue 5 = true := rfl
example : surveyDue 4 = false := rfl
```

</details>

> 第十二条　除国家公布的植物检疫性有害生物名单和应施检疫的植物、植物产品名单外，市农业、林业主管部门应当根据有害生物随植物、植物产品传播的危险性，确定和调整本市检疫性有害生物和应施检疫植物、植物产品的补充名单，报国务院农业、林业主管部门备案。

[第 12 条 · 补充名单备案 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补充名单备案。确定或调整补充名单均应报国务院主管部门备案。 -/
def supplementFilingRequired (initialList revisedList : Bool) : Bool :=
  initialList || revisedList

theorem supplementFilingRequired_criterion (initialList revisedList : Bool) :
    supplementFilingRequired initialList revisedList = (initialList || revisedList) := rfl

example : supplementFilingRequired false true = true := rfl
example : supplementFilingRequired false false = false := rfl
```

</details>

> 第十三条　局部地区发生植物检疫性有害生物的，应当根据国家有关规定，划定疫区和疫点。
> 疫区划定方案由市农业、林业主管部门根据疫情发生与蔓延情况提出，报市人民政府批准发布，并报国务院农业、林业主管部门备案。
> 疫点划定方案由区县（自治县）农业、林业主管部门根据疫情发生与蔓延情况提出，报区县（自治县）人民政府批准发布，并报市农业、林业主管部门备案。

[第 13 条 · 疫区方案报批与备案 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫区方案报批与备案。仅涵盖疫区方案经市政府批准发布并向国务院主管部门备案的行政步骤。 -/
def zoneApprovalFiling (municipalApproval municipalPublication nationalFiling : Bool) : Bool :=
  municipalApproval && municipalPublication && nationalFiling

theorem zoneApprovalFiling_criterion (municipalApproval municipalPublication nationalFiling : Bool) :
    zoneApprovalFiling municipalApproval municipalPublication nationalFiling = (municipalApproval && municipalPublication && nationalFiling) := rfl

example : zoneApprovalFiling true true true = true := rfl
example : zoneApprovalFiling false true true = false := rfl
```

</details>

> 第十五条　疫区、疫点内，可能被检疫性有害生物污染的生产机械、运输工具、场地和仓库等，其所有者、经营者应当在植物检疫机构的监督和指导下及时清洗、消毒。

[第 15 条 · 疫区疫点管理义务 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L349)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫区疫点管理义务。在划定区域且认定有污染风险时，所有者经营者在检疫机构监督指导下及时履行法定处置。 -/
def plantInspectionAdministrativeCompliance (designatedAffectedArea potentiallyContaminatedCoveredAsset inspectionAgencySupervision inspectionAgencyGuidance timelyLawfulTreatment : Bool) : Bool :=
  !(designatedAffectedArea && potentiallyContaminatedCoveredAsset) || (inspectionAgencySupervision && inspectionAgencyGuidance && timelyLawfulTreatment)
theorem plantInspectionAdministrativeComplianceRequired (inspectionAgencySupervision inspectionAgencyGuidance timelyLawfulTreatment : Bool) :
    plantInspectionAdministrativeCompliance true true inspectionAgencySupervision inspectionAgencyGuidance timelyLawfulTreatment = true ↔ inspectionAgencySupervision = true ∧ inspectionAgencyGuidance = true ∧ timelyLawfulTreatment = true := by
  simp [plantInspectionAdministrativeCompliance, Bool.and_eq_true, and_assoc]
example : plantInspectionAdministrativeCompliance true true true true true = true := by decide
example : plantInspectionAdministrativeCompliance true true false true true = false := by decide
```

</details>

> 第十六条　在疫区、疫点及其相邻地区，植物检疫机构可以派人到道路联合检查站或者木材检查站，开展植物检疫工作；发生特大疫情时，经市人民政府批准，可以设立植物检疫检查站，开展植物检疫工作。

[第 16 条 · 检查站审批 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查站审批。仅涵盖设立检查站须经市政府批准的行政条件。 -/
def inspectionStationApproval (majorEmergency municipalApproval : Bool) : Bool :=
  majorEmergency && municipalApproval

theorem inspectionStationApproval_criterion (majorEmergency municipalApproval : Bool) :
    inspectionStationApproval majorEmergency municipalApproval = (majorEmergency && municipalApproval) := rfl

example : inspectionStationApproval true true = true := rfl
example : inspectionStationApproval false true = false := rfl
```

</details>

> 第十七条　疫情跨省市、区县（自治县）的，市、区县（自治县）人民政府及其农业、林业主管部门应当建立联防联检联控机制，加强协作配合。

[第 17 条 · 跨域协作 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨域协作。跨省市或跨区县触发联防联检联控义务。 -/
def jointCoordination (crossProvince crossCounty : Bool) : Bool :=
  crossProvince || crossCounty

theorem jointCoordination_criterion (crossProvince crossCounty : Bool) :
    jointCoordination crossProvince crossCounty = (crossProvince || crossCounty) := rfl

example : jointCoordination true false = true := rfl
example : jointCoordination false false = false := rfl
```

</details>

> 第十八条　从事选育、生产和经营应施检疫的植物、植物产品的单位或者个人，应当建立健全植物检疫内部管理制度，配备必要的人员，做好植物检疫相关工作。

[第 18 条 · 内部管理 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内部管理。相关单位或个人须建立内部管理制度并配备必要人员。 -/
def internalManagement (internalRules necessaryStaff : Bool) : Bool :=
  internalRules && necessaryStaff

theorem internalManagement_criterion (internalRules necessaryStaff : Bool) :
    internalManagement internalRules necessaryStaff = (internalRules && necessaryStaff) := rfl

example : internalManagement true true = true := rfl
example : internalManagement false true = false := rfl
```

</details>

> 第十九条　植物检疫机构对选育、生产和经营应施检疫的植物、植物产品的单位或者个人，实行植物检疫登记制度。
> 植物检疫登记的具体办法，由市人民政府制定。

[第 19 条 · 登记制度适用 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L221)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记制度适用。涉及应施检疫的植物或植物产品并从事选育、生产或经营，属于登记制度范围。 -/
def registrationScope (regulatedItem regulatedActivity : Bool) : Bool :=
  regulatedItem && regulatedActivity

theorem registrationScope_criterion (regulatedItem regulatedActivity : Bool) :
    registrationScope regulatedItem regulatedActivity = (regulatedItem && regulatedActivity) := rfl

example : registrationScope true true = true := rfl
example : registrationScope false true = false := rfl
```

</details>

> 第二十三条　市植物检疫机构或者其授权的植物检疫机构应当查验调入本行政区域内应施检疫的植物、植物产品的植物检疫证书，对无有效植物检疫证书，或者证物不符的应当进行补检。补检合格的，由植物检疫机构补发植物检疫证书。

[第 23 条 · 补检触发 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L236)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补检触发。无有效检疫证书或证物不符，应当补检。 -/
def supplementalInspection (invalidCertificate certificateMismatch : Bool) : Bool :=
  invalidCertificate || certificateMismatch

theorem supplementalInspection_criterion (invalidCertificate certificateMismatch : Bool) :
    supplementalInspection invalidCertificate certificateMismatch = (invalidCertificate || certificateMismatch) := rfl

example : supplementalInspection true false = true := rfl
example : supplementalInspection false false = false := rfl
```

</details>

> 第二十五条　依照本条例第二十一条的规定应当实施检疫的植物和植物产品，承运人应当凭植物检疫证书承运或收寄。无植物检疫证书或者证物不符的，承运人不得承运或者收寄。植物检疫证书应随货运寄。收货人应当将植物检疫证书保存六个月以上备查。

[第 25 条 · 凭证承运 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L250)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 凭证承运。承运或收寄须持有检疫证书且证物相符。 -/
def shipmentDocument (certificatePresent matchesGoods : Bool) : Bool :=
  certificatePresent && matchesGoods

theorem shipmentDocument_criterion (certificatePresent matchesGoods : Bool) :
    shipmentDocument certificatePresent matchesGoods = (certificatePresent && matchesGoods) := rfl

example : shipmentDocument true true = true := rfl
example : shipmentDocument false true = false := rfl
```

</details>

> 第二十七条　植物检疫机构发现检疫性有害生物的，应当责令其所有者或者经营者在植物检疫机构的监督和指导下限期除害处理，逾期不除害处理或者除害处理不合格的，由市、区县（自治县）植物检疫机构代为除害处理，费用由其所有者或者经营者承担。
> 发生疫情后，所有者或者经营者承担除害处理费用确有困难的，市、区县（自治县）人民政府应当给予补助。

[第 27 条 · 费用补助 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L264)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用补助。疫情发生后确有费用负担困难的所有者或经营者应获补助。 -/
def expenseAssistance (afterOutbreak paymentHardship : Bool) : Bool :=
  afterOutbreak && paymentHardship

theorem expenseAssistance_criterion (afterOutbreak paymentHardship : Bool) :
    expenseAssistance afterOutbreak paymentHardship = (afterOutbreak && paymentHardship) := rfl

example : expenseAssistance true true = true := rfl
example : expenseAssistance false true = false := rfl
```

</details>

> 第二十八条　发生疫情后，市、区县（自治县）人民政府应当启动应急预案，制定消除计划。新发生疫情应当在一年内基本消除；原有疫情应当明确基本消除时限，采取有力措施逐年减轻。

[第 28 条 · 计划启动程序 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L279)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划启动程序。发生疫情后市、区县政府应启动应急预案和制定消除计划。 -/
def outbreakPlanning (activation eliminationPlan : Bool) : Bool :=
  activation && eliminationPlan

theorem outbreakPlanning_criterion (activation eliminationPlan : Bool) :
    outbreakPlanning activation eliminationPlan = (activation && eliminationPlan) := rfl

example : outbreakPlanning true true = true := rfl
example : outbreakPlanning false true = false := rfl
```

</details>

> 第二十九条　市、区县（自治县）人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告重大疫情消除情况，并向社会公布。

[第 29 条 · 年度报告和公开 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L293)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度报告和公开。重大疫情消除情况应每年向本级人大或常委会报告并向社会公布。 -/
def annualDisclosure (annual legislativeReport publicRelease : Bool) : Bool :=
  annual && legislativeReport && publicRelease

theorem annualDisclosure_criterion (annual legislativeReport publicRelease : Bool) :
    annualDisclosure annual legislativeReport publicRelease = (annual && legislativeReport && publicRelease) := rfl

example : annualDisclosure true true true = true := rfl
example : annualDisclosure false true true = false := rfl
```

</details>

> 第三十三条　国家工作人员在植物检疫工作中滥用职权、玩忽职守或者徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。

[第 33 条 · 处分事由 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L307)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分事由。滥用职权、玩忽职守或徇私舞弊属于依法处分事由。 -/
def disciplineGround (abuseOfAuthority dereliction favoritism : Bool) : Bool :=
  abuseOfAuthority || dereliction || favoritism

theorem disciplineGround_criterion (abuseOfAuthority dereliction favoritism : Bool) :
    disciplineGround abuseOfAuthority dereliction favoritism = (abuseOfAuthority || dereliction || favoritism) := rfl

example : disciplineGround true false false = true := rfl
example : disciplineGround false false false = false := rfl
```

</details>

> 第三十四条　本条例所称的植物产品，是指来源于植物未经加工或者虽经加工但仍有可能传播病虫害的产品，包括粮食、豆、棉花、油、麻、烟草、籽仁、干果、鲜果、蔬菜、花卉、生药材、木材、木质包装材料、饲料等。

[第 34 条 · 植物产品定义 · 查看 Lean 形式化](重庆市植物检疫条例.lean#L362)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 植物产品定义。来源于植物且未经加工，或者虽经加工仍可能传播病虫害，属植物产品。 -/
def regulatedPlantProduct (plantOrigin unprocessed processedCanSpreadPestOrDisease : Bool) : Bool :=
  plantOrigin && (unprocessed || processedCanSpreadPestOrDisease)
theorem regulatedPlantProductIff (plantOrigin unprocessed processedCanSpreadPestOrDisease : Bool) :
    regulatedPlantProduct plantOrigin unprocessed processedCanSpreadPestOrDisease = true ↔
    plantOrigin = true ∧ (unprocessed = true ∨ processedCanSpreadPestOrDisease = true) := by
  simp [regulatedPlantProduct, Bool.and_eq_true, Bool.or_eq_true]
example : regulatedPlantProduct true false true = true := by decide
example : regulatedPlantProduct true false false = false := by decide
```

</details>

### [重庆市民兵预备役工作条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第一条　为加强全市民兵组织建设和预备役人员工作，根据《中华人民共和国预备役人员法》、《民兵工作条例》等法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 目的条款 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目的条款。加强民兵组织建设与预备役人员工作是立法目的。 -/
def ordinancePurpose (organization personnelWork : Bool) : Bool :=
  organization && personnelWork

theorem ordinancePurpose_criterion (organization personnelWork : Bool) :
    ordinancePurpose organization personnelWork = (organization && personnelWork) := rfl

example : ordinancePurpose true true = true := rfl
example : ordinancePurpose true false = false := rfl
```

</details>

> 第五条　重庆警备区和各区县（自治县）人民武装部是本地区的军事领导指挥机关兼同级人民政府的兵役机关，在上级军事机关和同级人民政府的领导下，负责本行政区域的民兵、预备役工作。
> 乡（镇）、街道办事处和企业事业单位人民武装部负责本区域、本单位的民兵、预备役工作。
> 未设立人民武装部的企业事业单位，应当确定相关机构或指定专人负责本单位的民兵、预备役工作。

[第 5 条 · 单位指定职责承担者 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位指定职责承担者。未设人民武装部的企事业单位可确定相关机构或指定专人负责本单位相关工作。 -/
def internalAssignment (designatedOffice designatedPerson : Bool) : Bool :=
  designatedOffice || designatedPerson

theorem internalAssignment_criterion (designatedOffice designatedPerson : Bool) :
    internalAssignment designatedOffice designatedPerson = (designatedOffice || designatedPerson) := rfl

example : internalAssignment true false = true := rfl
example : internalAssignment false false = false := rfl
```

</details>

> 第六条　基层人民武装部和企事业单位及其有关人员，在民兵、预备役工作中做出显著成绩的，由区县（自治县）人民政府或者军事领导指挥机关给予表彰或奖励；对做出特殊贡献的人员，按国家和本市的有关规定，给予记功、晋级或者授予荣誉称号以及其他奖励。
> 对在战备值勤和军事训练中受伤、致残、牺牲的民兵、预备役人员，按照国家和本市有关规定给予优待和抚恤。

[第 6 条 · 表彰主体 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰主体。显著成绩由区县政府或者军事领导指挥机关给予表彰或奖励。 -/
def commendationAuthority (countyGovernment militaryAuthority : Bool) : Bool :=
  countyGovernment || militaryAuthority

theorem commendationAuthority_criterion (countyGovernment militaryAuthority : Bool) :
    commendationAuthority countyGovernment militaryAuthority = (countyGovernment || militaryAuthority) := rfl

example : commendationAuthority true false = true := rfl
example : commendationAuthority false false = false := rfl
```

</details>

> 第七条　符合预备役条件的公民，经选拔补充成为预备役人员，预编到现役部队或者编入预备役部队服预备役。
> 凡十八周岁至三十五周岁符合服兵役条件的男性公民（以下称适龄人员），除应征服现役和预备役的以外，编入民兵组织。
> 民兵分为基干民兵和普通民兵。二十八周岁以下的退出现役的士兵和经过军事训练的人员，以及选定参加军事训练的人员，编为基干民兵；其余十八周岁至三十五周岁符合服兵役条件的男性公民，编为普通民兵。
> 根据需要，吸收女性公民参加基干民兵。
> 少数民族自治地区的基干民兵的年龄可以适当放宽。

[第 7 条 · 普通编入年龄范围和身份 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通编入年龄范围和身份。十八至三十五岁的适龄男性，符合服役条件且未应征现役或预备役时列入民兵。基干吸纳及自治地区放宽属另列分支。 -/
def militiaGeneralEnrollment (male eligibleForService activeOrReserveService : Bool) (age : Nat) : Bool :=
  male && eligibleForService && !activeOrReserveService && decide (18 ≤ age ∧ age ≤ 35)
theorem ageRangeForOrdinaryEnrolment (age : Nat) :
    militiaGeneralEnrollment true true false age = true ↔ 18 ≤ age ∧ age ≤ 35 := by
  simp [militiaGeneralEnrollment]
example : militiaGeneralEnrollment true true false 35 = true := by decide
example : militiaGeneralEnrollment true true false 36 = false := by decide
example : militiaGeneralEnrollment true true true 18 = false := by decide
```

</details>

> 第十三条　基干民兵的政治教育，采取集中教育与其它方式相结合的办法进行，集中教育纳入军事训练计划，与军事训练统一实施。

[第 13 条 · 政治教育组织 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政治教育组织。集中教育与其他方式结合，纳入统一计划与实施。仅核对组织安排。 -/
def militiaPoliticalEducationGovernance (combinesGroupAndOtherTeaching includedInTrainingPlan implementedTogether : Bool) : Bool :=
  combinesGroupAndOtherTeaching && includedInTrainingPlan && implementedTogether

theorem militiaPoliticalEducationGovernanceIff (combinesGroupAndOtherTeaching includedInTrainingPlan implementedTogether : Bool) :
    militiaPoliticalEducationGovernance combinesGroupAndOtherTeaching includedInTrainingPlan implementedTogether = true ↔ combinesGroupAndOtherTeaching = true ∧ includedInTrainingPlan = true ∧ implementedTogether = true := by
  simp [militiaPoliticalEducationGovernance, Bool.and_eq_true, and_assoc]

example : militiaPoliticalEducationGovernance true true true = true := by decide
example : militiaPoliticalEducationGovernance false true true = false := by decide
example : militiaPoliticalEducationGovernance true false true = false := by decide
example : militiaPoliticalEducationGovernance true true false = false := by decide
```

</details>

> 第十五条　民兵组织的年度军事训练任务，由市人民政府和重庆警备区下达，区县（自治县）人民政府和军事领导指挥机关应当按要求完成任务。因特殊情况需要减少、免除当年训练任务的，须经市人民政府和重庆警备区批准。

[第 15 条 · 年度任务下达及减免 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度任务下达及减免。市政府与警备区下达任务，区县履行；特殊情况需两者批准方可减免。 -/
def militiaTaskRelief (exceptionalCircumstances cityApproved garrisonApproved : Bool) : Bool :=
  exceptionalCircumstances && cityApproved && garrisonApproved
theorem militiaTaskReliefApprovalIff (exceptionalCircumstances cityApproved garrisonApproved : Bool) :
    militiaTaskRelief exceptionalCircumstances cityApproved garrisonApproved = true ↔
    exceptionalCircumstances = true ∧ cityApproved = true ∧ garrisonApproved = true := by
  simp [militiaTaskRelief, Bool.and_eq_true, and_assoc]
example : militiaTaskRelief true true true = true := by decide
example : militiaTaskRelief true true false = false := by decide
```

</details>

> 第十七条　各区县（自治县）应当建立民兵训练基地。训练基地由区县（自治县）人民武装部管理和使用。
> 民兵的军事训练必须在训练基地集中进行。

[第 17 条 · 训练基地行政职责 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 训练基地行政职责。区县建立基地，县级人武部管理使用，培训在基地集中实施。仅核对机构职责和范围。 -/
def countyTrainingSiteAdministration (countyEstablishesBase countyArmedForcesDepartmentManages designatedBaseUsed : Bool) : Bool :=
  countyEstablishesBase && countyArmedForcesDepartmentManages && designatedBaseUsed

theorem countyTrainingSiteAdministrationIff (countyEstablishesBase countyArmedForcesDepartmentManages designatedBaseUsed : Bool) :
    countyTrainingSiteAdministration countyEstablishesBase countyArmedForcesDepartmentManages designatedBaseUsed = true ↔ countyEstablishesBase = true ∧ countyArmedForcesDepartmentManages = true ∧ designatedBaseUsed = true := by
  simp [countyTrainingSiteAdministration, Bool.and_eq_true, and_assoc]

example : countyTrainingSiteAdministration true true true = true := by decide
example : countyTrainingSiteAdministration false true true = false := by decide
example : countyTrainingSiteAdministration true false true = false := by decide
example : countyTrainingSiteAdministration true true false = false := by decide
```

</details>

> 第十八条　民兵军事训练的教材、器材及其他必需物资，由军事领导指挥机关分级负责保障。

[第 18 条 · 保障职责分配 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L213)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保障职责分配。培训物资由军事领导指挥机关按层级承担保障责任。 -/
def trainingLogisticsAdministrativeAssignment (responsibleCommandAuthority tieredAssignment coversNecessaryTrainingResources : Bool) : Bool :=
  responsibleCommandAuthority && tieredAssignment && coversNecessaryTrainingResources

theorem trainingLogisticsAdministrativeAssignmentIff (responsibleCommandAuthority tieredAssignment coversNecessaryTrainingResources : Bool) :
    trainingLogisticsAdministrativeAssignment responsibleCommandAuthority tieredAssignment coversNecessaryTrainingResources = true ↔ responsibleCommandAuthority = true ∧ tieredAssignment = true ∧ coversNecessaryTrainingResources = true := by
  simp [trainingLogisticsAdministrativeAssignment, Bool.and_eq_true, and_assoc]

example : trainingLogisticsAdministrativeAssignment true true true = true := by decide
example : trainingLogisticsAdministrativeAssignment false true true = false := by decide
example : trainingLogisticsAdministrativeAssignment true false true = false := by decide
example : trainingLogisticsAdministrativeAssignment true true false = false := by decide
```

</details>

> 第二十五条　民兵工作经费由下列费用组成：
> （一）市人民政府安排的民兵事业费；
> （二）国家安排的民兵军事训练经费以及区县（自治县）人民政府对民兵的补助经费；
> （三）区县（自治县）军事领导指挥机关及民兵的基础设施、训练基地建设、维修、管理费用；
> （四）县级以上民兵武器装备仓库建设、维修、管理费用；
> （五）财政专项补贴。
> 预备役人员工作所需经费，按照有关规定列入财政预算。

[第 25 条 · 财政预算范围 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算范围。预备役人员工作所需经费按有关规定列入财政预算。 -/
def reserveBudgetScope (reserveWork necessaryExpense : Bool) : Bool :=
  reserveWork && necessaryExpense

theorem reserveBudgetScope_criterion (reserveWork necessaryExpense : Bool) :
    reserveBudgetScope reserveWork necessaryExpense = (reserveWork && necessaryExpense) := rfl

example : reserveBudgetScope true true = true := rfl
example : reserveBudgetScope false true = false := rfl
```

</details>

> 第二十六条　各级人民政府保障民兵、预备役工作的必要经费，民兵、预备役工作经费的增长应当与民兵、预备役建设发展需求和本市经济发展水平相适应。
> 县级以上人民政府应当将同级军事领导指挥机关民兵的基础设施、训练基地和武器装备仓库建设、维修、管理费用以及国家和市规定的其他费用列入年度财政预算。

[第 26 条 · 经费增长协调要求 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费增长协调要求。经费增长应同时适应工作建设发展需求及本市经济发展水平。 -/
def budgetGrowthCriteria (matchesNeeds matchesEconomy : Bool) : Bool :=
  matchesNeeds && matchesEconomy

theorem budgetGrowthCriteria_criterion (matchesNeeds matchesEconomy : Bool) :
    budgetGrowthCriteria matchesNeeds matchesEconomy = (matchesNeeds && matchesEconomy) := rfl

example : budgetGrowthCriteria true true = true := rfl
example : budgetGrowthCriteria true false = false := rfl
```

</details>

> 第二十七条　民兵军事训练补助经费按当年下达的民兵军事训练任务所需经费执行。
> 各乡（镇）、街道办事处用于开展基层民兵工作的经费，纳入财政预算。
> 国家机关、人民团体、企业事业单位人民武装工作经费由所在单位解决。

[第 27 条 · 单位经费承担 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位经费承担。国家机关、人民团体及企事业单位的相关工作经费由所在单位解决。 -/
def unitFunding (listedEmployer fundedByEmployer : Bool) : Bool :=
  listedEmployer && fundedByEmployer

theorem unitFunding_criterion (listedEmployer fundedByEmployer : Bool) :
    unitFunding listedEmployer fundedByEmployer = (listedEmployer && fundedByEmployer) := rfl

example : unitFunding true true = true := rfl
example : unitFunding false true = false := rfl
```

</details>

> 第二十八条　区县（自治县）的民兵、预备役工作财政预算经费，由区县（自治县）人民武装部统一使用，专项用于专职人民武装干部和民兵的军事训练，组织预备役登记及预备役人员选拔补充，以及上级军事领导指挥机关组织的重大活动等。
> 各乡（镇）、街道办事处民兵、预备役工作经费，专项用于开展基层民兵、预备役工作。

[第 28 条 · 专款预算管理 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L230)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专款预算管理。区县预算由县级人武部统一使用并专款专用，乡镇街道预算专用于基层工作。 -/
def militiaBudgetAdministration (countyArmedForcesDepartmentManagesCountyFunds countyFundsEarmarkedForListedPurposes townshipFundsEarmarkedForGrassrootsWork : Bool) : Bool :=
  countyArmedForcesDepartmentManagesCountyFunds && countyFundsEarmarkedForListedPurposes && townshipFundsEarmarkedForGrassrootsWork

theorem militiaBudgetAdministrationIff (countyArmedForcesDepartmentManagesCountyFunds countyFundsEarmarkedForListedPurposes townshipFundsEarmarkedForGrassrootsWork : Bool) :
    militiaBudgetAdministration countyArmedForcesDepartmentManagesCountyFunds countyFundsEarmarkedForListedPurposes townshipFundsEarmarkedForGrassrootsWork = true ↔ countyArmedForcesDepartmentManagesCountyFunds = true ∧ countyFundsEarmarkedForListedPurposes = true ∧ townshipFundsEarmarkedForGrassrootsWork = true := by
  simp [militiaBudgetAdministration, Bool.and_eq_true, and_assoc]

example : militiaBudgetAdministration true true true = true := by decide
example : militiaBudgetAdministration false true true = false := by decide
example : militiaBudgetAdministration true false true = false := by decide
example : militiaBudgetAdministration true true false = false := by decide
```

</details>

> 第二十九条　民兵参加军事训练，是国家机关、团体、企业事业单位职工的，参加军事训练期间原享受的工资、奖金和福利待遇不变，由原单位照常发给，其伙食补助和往返差旅费由原单位按规定报销；其他人员，由区县（自治县）人民政府给予误工补贴。
> 本市依法保障预备役人员参战、参加军事训练、担负战备勤务、执行非战争军事行动任务期间的待遇。

[第 29 条 · 职工工资福利 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工工资福利。职工参训期间由原单位按原待遇发放工资、奖金和福利。 -/
def employeeBenefits (salaryContinued bonusContinued benefitsContinued : Bool) : Bool :=
  salaryContinued && bonusContinued && benefitsContinued

theorem employeeBenefits_criterion (salaryContinued bonusContinued benefitsContinued : Bool) :
    employeeBenefits salaryContinued bonusContinued benefitsContinued = (salaryContinued && bonusContinued && benefitsContinued) := rfl

example : employeeBenefits true true true = true := rfl
example : employeeBenefits false true true = false := rfl
```

</details>

> 第三十七条　对处罚决定不服的单位和个人，可依法申请行政复议或者向人民法院提起诉讼，逾期既不申请复议也不提起诉讼又不履行处罚决定的，作出处罚决定的机关可申请有管辖权的人民法院强制执行。

[第 37 条 · 申请强制执行 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请强制执行。逾期未复议、未起诉且未履行，处罚机关可向有管辖权法院申请强制执行。 -/
def enforcementApplication (periodExpired noReview noSuit noCompliance : Bool) : Bool :=
  periodExpired && noReview && noSuit && noCompliance

theorem enforcementApplication_criterion (periodExpired noReview noSuit noCompliance : Bool) :
    enforcementApplication periodExpired noReview noSuit noCompliance = (periodExpired && noReview && noSuit && noCompliance) := rfl

example : enforcementApplication true true true true = true := rfl
example : enforcementApplication false true true true = false := rfl
```

</details>

> 第三十八条　民兵的权利义务、工作职责、纪律及违纪责任，由重庆警备区制定。

[第 38 条 · 制定权限 · 查看 Lean 形式化](重庆市民兵预备役工作条例.lean#L248)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定权限。重庆警备区制定权利义务、职责、纪律与责任规则。 -/
def militiaAdministrativeRulemaking (rulesIssuedByChongqingGarrison coversRightsAndDuties coversWorkResponsibilities coversDisciplineAndLiability : Bool) : Bool :=
  rulesIssuedByChongqingGarrison && coversRightsAndDuties && coversWorkResponsibilities && coversDisciplineAndLiability

theorem militiaAdministrativeRulemakingIff (rulesIssuedByChongqingGarrison coversRightsAndDuties coversWorkResponsibilities coversDisciplineAndLiability : Bool) :
    militiaAdministrativeRulemaking rulesIssuedByChongqingGarrison coversRightsAndDuties coversWorkResponsibilities coversDisciplineAndLiability = true ↔ rulesIssuedByChongqingGarrison = true ∧ coversRightsAndDuties = true ∧ coversWorkResponsibilities = true ∧ coversDisciplineAndLiability = true := by
  simp [militiaAdministrativeRulemaking, Bool.and_eq_true, and_assoc]

example : militiaAdministrativeRulemaking true true true true = true := by decide
example : militiaAdministrativeRulemaking false true true true = false := by decide
example : militiaAdministrativeRulemaking true false true true = false := by decide
example : militiaAdministrativeRulemaking true true false true = false := by decide
example : militiaAdministrativeRulemaking true true true false = false := by decide
```

</details>

### [重庆市民用航空条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第三十九条　禁止在距离航路两侧边界各三十公里以内的区域内从事下列活动：
> （一）修建对空射击的靶场；
> （二）修建影响飞行安全的建（构）筑物或者设施；
> （三）其他可能影响飞行安全的活动。

[第 39 条 · 航路两侧安全行政范围 · 查看 Lean 形式化](重庆市民用航空条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 航路两侧安全行政范围。距离航路任一侧边界三十公里以内，禁设影响飞行安全的建构筑物及其他可能影响飞行安全的活动。以米为单位核对区域条件。 -/
def civilFlightSafetyRestriction (distanceFromRouteBoundary : Nat) (coveredHazard : Bool) : Bool :=
  decide (distanceFromRouteBoundary ≤ 30000) && coveredHazard
theorem civilFlightProtectionBoundary :
    civilFlightSafetyRestriction 30000 true = true ∧ civilFlightSafetyRestriction 30001 true = false := by decide
example : civilFlightSafetyRestriction 29999 true = true := by decide
example : civilFlightSafetyRestriction 29999 false = false := by decide
```

</details>

### [重庆市河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681)

索引公布日 2022-09-28，施行日 2022-11-01。

> 第二条　本市行政区域内的河道（包括湖泊、人工水道、行洪区）规划、保护、治理和利用等活动适用本条例，但是属于国家权限的事项除外。

[第 2 条 · 河道管理条例的地域、事项及权限范围 · 查看 Lean 形式化](重庆市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理条例的地域、事项及权限范围。重庆市行政区域内的河道及明确列举的水域，相关规划、保护、治理和利用等事项适用，国家权限事项除外。 -/
inductive WaterArea where
  | river | lake | artificialWaterway | floodConveyanceArea | other

def withinScope (inCity relevantActivity nationalJurisdiction : Bool) : WaterArea → Bool
  | .river | .lake | .artificialWaterway | .floodConveyanceArea =>
    inCity && relevantActivity && !nationalJurisdiction
  | .other => false

theorem national_jurisdiction_excluded (inCity activity : Bool) (area : WaterArea) :
    withinScope inCity activity true area = false := by
  cases area <;> cases inCity <;> cases activity <;> rfl

example : withinScope true true false .lake = true := rfl
example : withinScope true true false .other = false := rfl
```

</details>

### [重庆市消费者权益保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0)

索引公布日 1998-03-28，施行日 1998-07-01。

> 第三十二条　消费者协会和其他消费者组织，是依法成立的对商品和服务进行社会监督的保护消费者合法权益的社会团体。

[第 32 条 · 消费者组织性质 · 查看 Lean 形式化](重庆市消费者权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消费者组织性质。消费者协会等为依法成立、对商品及服务实施社会监督并保护消费者权益的社会团体。 -/
def consumerOrganizationMandate (legallyEstablished socialAssociation oversightOfGoods oversightOfServices protectsConsumerRights : Bool) : Bool :=
  legallyEstablished && socialAssociation && oversightOfGoods && oversightOfServices && protectsConsumerRights

theorem consumerOrganizationMandateIff (legallyEstablished socialAssociation oversightOfGoods oversightOfServices protectsConsumerRights : Bool) :
    consumerOrganizationMandate legallyEstablished socialAssociation oversightOfGoods oversightOfServices protectsConsumerRights = true ↔ legallyEstablished = true ∧ socialAssociation = true ∧ oversightOfGoods = true ∧ oversightOfServices = true ∧ protectsConsumerRights = true := by
  simp [consumerOrganizationMandate, Bool.and_eq_true, and_assoc]

example : consumerOrganizationMandate true true true true true = true := by decide
example : consumerOrganizationMandate false true true true true = false := by decide
example : consumerOrganizationMandate true false true true true = false := by decide
example : consumerOrganizationMandate true true false true true = false := by decide
example : consumerOrganizationMandate true true true false true = false := by decide
example : consumerOrganizationMandate true true true true false = false := by decide
```

</details>

### [重庆市消防条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52)

索引公布日 2024-03-28，施行日 2024-07-01。

> 第七条　本市加强与其他省、自治区、直辖市的消防工作协作，建立健全消防规划、监测预警、应急处置、物资调配、人才培养、科研攻关等方面的合作机制，实现信息互通、资源共享、联勤联动，服务国家重大发展战略，推动区域高质量发展。

[第 7 条 · 省际消防合作 · 查看 Lean 形式化](重庆市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省际消防合作。建立联省消防计划、监测预警、处置物资、人才科研合作，实现信息资源及联动共享且服务战略。 -/
def interregionalFireServicesCooperation (cooperatesAcrossProvincialRegions jointPlanning monitoringAndWarning responseCoordination resourceAllocation training research sharesInformationAndResources jointOperations supportsDevelopmentStrategy : Bool) : Bool :=
  cooperatesAcrossProvincialRegions && jointPlanning && monitoringAndWarning && responseCoordination && resourceAllocation && training && research && sharesInformationAndResources && jointOperations && supportsDevelopmentStrategy

theorem interregionalFireServicesCooperationIff (cooperatesAcrossProvincialRegions jointPlanning monitoringAndWarning responseCoordination resourceAllocation training research sharesInformationAndResources jointOperations supportsDevelopmentStrategy : Bool) :
    interregionalFireServicesCooperation cooperatesAcrossProvincialRegions jointPlanning monitoringAndWarning responseCoordination resourceAllocation training research sharesInformationAndResources jointOperations supportsDevelopmentStrategy = true ↔ cooperatesAcrossProvincialRegions = true ∧ jointPlanning = true ∧ monitoringAndWarning = true ∧ responseCoordination = true ∧ resourceAllocation = true ∧ training = true ∧ research = true ∧ sharesInformationAndResources = true ∧ jointOperations = true ∧ supportsDevelopmentStrategy = true := by
  simp [interregionalFireServicesCooperation, Bool.and_eq_true, and_assoc]

example : interregionalFireServicesCooperation true true true true true true true true true true = true := by decide
example : interregionalFireServicesCooperation false true true true true true true true true true = false := by decide
example : interregionalFireServicesCooperation true false true true true true true true true true = false := by decide
example : interregionalFireServicesCooperation true true false true true true true true true true = false := by decide
example : interregionalFireServicesCooperation true true true false true true true true true true = false := by decide
example : interregionalFireServicesCooperation true true true true false true true true true true = false := by decide
example : interregionalFireServicesCooperation true true true true true false true true true true = false := by decide
example : interregionalFireServicesCooperation true true true true true true false true true true = false := by decide
example : interregionalFireServicesCooperation true true true true true true true false true true = false := by decide
example : interregionalFireServicesCooperation true true true true true true true true false true = false := by decide
example : interregionalFireServicesCooperation true true true true true true true true true false = false := by decide
```

</details>

### [重庆市液化石油气经营管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528)

索引公布日 2022-09-28，施行日 2022-11-01。

> 第四十一条　本条例自2007年2月1日起施行。

[第 41 条 · 何时开始施行 · 查看 Lean 形式化](重庆市液化石油气经营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条文本身载明2007年2月1日起施行，归档版题录另列修正日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def lpgOrdinanceOriginalCommencement (day : Nat) : Bool := decide (20070201 ≤ day)
theorem lpgOrdinanceOriginalCommencementBoundary : lpgOrdinanceOriginalCommencement 20070201 = true ∧ lpgOrdinanceOriginalCommencement 20070131 = false := by decide
example : lpgOrdinanceOriginalCommencement 20070201 = true := by decide
example : lpgOrdinanceOriginalCommencement 20070131 = false := by decide
```

</details>

### [重庆市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第八条　重大节庆活动确需在禁止燃放烟花爆竹区域内组织焰火燃放的，按照国家有关规定执行。

[第 8 条 · 重大活动行政适用 · 查看 Lean 形式化](重庆市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大活动行政适用。重大节庆活动确需在禁放区组织焰火燃放时从国家有关规定。 -/
def specialFireworksEventCompliance (majorFestival necessityEstablished bannedArea followsNationalRules : Bool) : Bool :=
  !(majorFestival && necessityEstablished && bannedArea) || (followsNationalRules)
theorem specialFireworksEventComplianceRequired (followsNationalRules : Bool) :
    specialFireworksEventCompliance true true true followsNationalRules = true ↔ followsNationalRules = true := by
  simp [specialFireworksEventCompliance]
example : specialFireworksEventCompliance true true true true = true := by decide
example : specialFireworksEventCompliance true true true false = false := by decide
```

</details>

> 第十四条　零售经营点应当向合法的批发企业采购烟花爆竹产品，并遵守安全管理规定，在经营场所明显位置悬挂零售经营许可证，按照零售经营许可证规定的范围、时间和地点经营烟花爆竹。

[第 14 条 · 零售合规 · 查看 Lean 形式化](重庆市燃放烟花爆竹管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售合规。零售点须由合法批发商进货、遵守安全规定、显著悬挂许可证并依许可范围、时间、地点经营。 -/
def fireworksRetailCompliance (lawfulWholesaler followsSafetyRules conspicuousLicenseDisplay withinLicensedScope withinLicensedTime withinLicensedLocation : Bool) : Bool :=
  lawfulWholesaler && followsSafetyRules && conspicuousLicenseDisplay && withinLicensedScope && withinLicensedTime && withinLicensedLocation

theorem fireworksRetailComplianceIff (lawfulWholesaler followsSafetyRules conspicuousLicenseDisplay withinLicensedScope withinLicensedTime withinLicensedLocation : Bool) :
    fireworksRetailCompliance lawfulWholesaler followsSafetyRules conspicuousLicenseDisplay withinLicensedScope withinLicensedTime withinLicensedLocation = true ↔ lawfulWholesaler = true ∧ followsSafetyRules = true ∧ conspicuousLicenseDisplay = true ∧ withinLicensedScope = true ∧ withinLicensedTime = true ∧ withinLicensedLocation = true := by
  simp [fireworksRetailCompliance, Bool.and_eq_true, and_assoc]

example : fireworksRetailCompliance true true true true true true = true := by decide
example : fireworksRetailCompliance false true true true true true = false := by decide
example : fireworksRetailCompliance true false true true true true = false := by decide
example : fireworksRetailCompliance true true false true true true = false := by decide
example : fireworksRetailCompliance true true true false true true = false := by decide
example : fireworksRetailCompliance true true true true false true = false := by decide
example : fireworksRetailCompliance true true true true true false = false := by decide
```

</details>

### [重庆市爱国卫生条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8)

索引公布日 2003-05-31。

> 第二条　爱国卫生工作是指以强化公共卫生意识，预防和控制疾病，减少危害健康因素，改善环境卫生，倡导文明卫生习惯，提高人民健康水平为目的，由政府组织、全社会参与的社会卫生活动。

[第 2 条 · 组织参与和目的 · 查看 Lean 形式化](重庆市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织参与和目的。政府组织、全社会参与，且具有条文明列的公共卫生目的。 -/
def patrioticHealth (governmentOrganized societyParticipates publicHealthPurposes : Bool) : Bool :=
  governmentOrganized && societyParticipates && publicHealthPurposes

theorem patrioticHealth_requiresGovernment (participates purposes : Bool) :
    patrioticHealth false participates purposes = false := by
  rfl

example : patrioticHealth true true true = true := by decide
example : patrioticHealth true false true = false := by decide
```

</details>

> 第四条　爱国卫生工作实行政府组织，属地管理，单位负责，全民参与，科学治理，社会监督的原则。

[第 4 条 · 工作原则 · 查看 Lean 形式化](重庆市爱国卫生条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。工作同时实行政府组织、属地管理、单位负责、全民参与、科学治理和社会监督。 -/
def healthGovernance (government territorial unit publicParticipation scientific oversight : Bool) : Bool :=
  government && territorial && unit && publicParticipation && scientific && oversight

theorem healthGovernance_requiresOversight
    (government territorial unit publicParticipation scientific : Bool) :
    healthGovernance government territorial unit publicParticipation scientific false = false := by
  simp [healthGovernance]

example : healthGovernance true true true true true true = true := by decide
example : healthGovernance true false true true true true = false := by decide
```

</details>

> 第十五条　医疗卫生机构、生物制品厂、屠宰场等产生有毒、有害废弃物的单位，必须进行无害化处理。

[第 15 条 · 单位义务 · 查看 Lean 形式化](重庆市爱国卫生条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位义务。产生有毒有害废弃物的单位负有无害化处理义务，处理要求的满足情况作为输入。 -/
def hazardousWasteCompliance (generatesCoveredWaste fulfilledTreatmentDuty : Bool) : Bool :=
  !generatesCoveredWaste || fulfilledTreatmentDuty

theorem hazardousWasteCompliance_unfulfilled :
    hazardousWasteCompliance true false = false := by
  decide

example : hazardousWasteCompliance true true = true := by decide
example : hazardousWasteCompliance true false = false := by decide
```

</details>

> 第二十五条　各级爱卫会通过监督检查和评比活动，督促各地区、各单位开展爱国卫生工作。

[第 25 条 · 监督督促 · 查看 Lean 形式化](重庆市爱国卫生条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督督促。各级爱卫会通过监督检查和评比督促地区和单位开展工作。 -/
def committeeSupervision (inspection evaluation urgesRegions urgesUnits : Bool) : Bool :=
  inspection && evaluation && urgesRegions && urgesUnits

theorem committeeSupervision_requiresInspection (evaluation regions units : Bool) :
    committeeSupervision false evaluation regions units = false := by
  rfl

example : committeeSupervision true true true true = true := by decide
example : committeeSupervision true true true false = false := by decide
```

</details>

### [重庆市献血条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd)

索引公布日 2017-11-30，施行日 2018-06-01。

> 第一条　为保证医疗临床用血需要和安全，保障献血者和用血者的身体健康，发扬人道主义精神，推动和规范献血工作，根据《中华人民共和国献血法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](重庆市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。献血工作的发展和规范均为条例所列立法目的。 -/
def donationPolicyAims (promoteDonation regulateDonation : Bool) : Bool :=
  promoteDonation && regulateDonation

theorem donationPolicyAims_criterion (promoteDonation regulateDonation : Bool) :
    donationPolicyAims promoteDonation regulateDonation = (promoteDonation && regulateDonation) := rfl

example : donationPolicyAims true true = true := rfl
example : donationPolicyAims true false = false := rfl
```

</details>

> 第二条　本市行政区域内的献血、采血、供血、用血及其相关管理活动，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](重庆市献血条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。献血采供用血及相关管理活动在本市行政区域内适用条例。 -/
def municipalScope (inMunicipality coveredActivity : Bool) : Bool :=
  inMunicipality && coveredActivity

theorem municipalScope_criterion (inMunicipality coveredActivity : Bool) :
    municipalScope inMunicipality coveredActivity = (inMunicipality && coveredActivity) := rfl

example : municipalScope true true = true := rfl
example : municipalScope false true = false := rfl
```

</details>

> 第五条　市、区县（自治县）卫生计生行政部门是本行政区域内献血工作的主管部门，负责制定献血工作计划，推动、指导和监督管理本行政区域内的献血工作。
> 发展改革、财政、教育、科技、交通、公安、城乡规划、城市管理、文化等部门，工会、共青团、妇联、科协等群团组织按照各自职责共同做好献血工作。
> 红十字会依法参与、推动献血工作。

[第 5 条 · 献血工作主管机关 · 查看 Lean 形式化](重庆市献血条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血工作主管机关。市或区县卫生计生行政部门主管本行政区域内献血工作。 -/
def competentAuthority (healthAdministration municipalOrCounty : Bool) : Bool :=
  healthAdministration && municipalOrCounty

theorem competentAuthority_criterion (healthAdministration municipalOrCounty : Bool) :
    competentAuthority healthAdministration municipalOrCounty = (healthAdministration && municipalOrCounty) := rfl

example : competentAuthority true true = true := rfl
example : competentAuthority false true = false := rfl
```

</details>

> 第二十二条　血站可以根据需要配置流动采血车和应急送血车，并报市卫生计生行政部门备案。
> 公安交通、城市管理、街道办事处、商圈管委会等部门和单位应当根据血站采血的需要，在人流集中、方便献血的区域划定流动采血车临时停放点。流动采血车采血时，应当停放在划定的临时停放点。

[第 22 条 · 车辆备案 · 查看 Lean 形式化](重庆市献血条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆备案。血站按需要配置流动采血车或应急送血车并报市卫生计生部门备案。 -/
def vehicleFiling (vehicleConfigured municipalFiling : Bool) : Bool :=
  vehicleConfigured && municipalFiling

theorem vehicleFiling_criterion (vehicleConfigured municipalFiling : Bool) :
    vehicleFiling vehicleConfigured municipalFiling = (vehicleConfigured && municipalFiling) := rfl

example : vehicleFiling true true = true := rfl
example : vehicleFiling false true = false := rfl
```

</details>

> 第二十五条　血站采集的血液必须用于临床，不得买卖。血站向医疗机构提供的血液，应当进行检测并符合国家规定的标准和要求。
> 临床用血的包装、储存、运输，应当严格执行国家规定的卫生标准和要求。
> 因科研或者特殊需要而进行血液调剂的，报市卫生计生行政部门确定。

[第 25 条 · 科研或特殊调剂审批 · 查看 Lean 形式化](重庆市献血条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研或特殊调剂审批。因科研或特殊需要进行血液调剂，应报市卫生计生行政部门确定。 -/
def municipalDeterminationRequired (researchNeed specialNeed : Bool) : Bool :=
  researchNeed || specialNeed

theorem municipalDeterminationRequired_criterion (researchNeed specialNeed : Bool) :
    municipalDeterminationRequired researchNeed specialNeed = (researchNeed || specialNeed) := rfl

example : municipalDeterminationRequired false true = true := rfl
example : municipalDeterminationRequired false false = false := rfl
```

</details>

> 第二十八条　公民临床用血时，只交付用于血液的采集、储存、分离、检验等费用（以下称采供血成本费用）；具体收费执行国务院卫生计生行政部门会同国务院价格主管部门制定的标准。
> 献血者临床用血，免交前款规定的费用。献血者的配偶、父母、子女临床用血，按照献血者献血量等量免交前款规定的费用。

[第 28 条 · 亲属费用减免范围 · 查看 Lean 形式化](重庆市献血条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 亲属费用减免范围。献血者配偶、父母及子女属于等量费用减免关系范围。 -/
def relativeEligible (spouse parent child : Bool) : Bool :=
  spouse || parent || child

theorem relativeEligible_criterion (spouse parent child : Bool) :
    relativeEligible spouse parent child = (spouse || parent || child) := rfl

example : relativeEligible true false false = true := rfl
example : relativeEligible false false false = false := rfl
```

</details>

> 第三十四条　血站应当建立信息公开制度，依法公开以下内容：
> （一）血站及其工作人员依法执业相关信息；
> （二）采血点设置、服务热线等服务信息；
> （三）献血流程、费用核销流程；
> （四）采供血成本费用收支等财务信息；
> （五）其他依法应当公开的信息。

[第 34 条 · 服务事项公开 · 查看 Lean 形式化](重庆市献血条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务事项公开。应公开采血点设置与服务热线。 -/
def serviceDisclosure (collectionSiteInfo hotlineInfo : Bool) : Bool :=
  collectionSiteInfo && hotlineInfo

theorem serviceDisclosure_criterion (collectionSiteInfo hotlineInfo : Bool) :
    serviceDisclosure collectionSiteInfo hotlineInfo = (collectionSiteInfo && hotlineInfo) := rfl

example : serviceDisclosure true true = true := rfl
example : serviceDisclosure false true = false := rfl
```

</details>

> 第三十六条　医疗机构应当加强临床用血管理，遵守以下规定：
> （一）建立并完善管理制度和工作规范；
> （二）科学制定临床用血计划，将临床用血管理作为医疗质量管理的重要内容；
> （三）建立临床合理用血的评价制度；
> （四）法律法规的其他规定。

[第 36 条 · 制度建设 · 查看 Lean 形式化](重庆市献血条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制度建设。医疗机构应建立完善管理制度和工作规范。 -/
def managementRequirements (managementSystem workStandards : Bool) : Bool :=
  managementSystem && workStandards

theorem managementRequirements_criterion (managementSystem workStandards : Bool) :
    managementRequirements managementSystem workStandards = (managementSystem && workStandards) := rfl

example : managementRequirements true true = true := rfl
example : managementRequirements false true = false := rfl
```

</details>

> 第四十三条　军队对献血工作另有规定的，从其规定。

[第 43 条 · 军队特别规定 · 查看 Lean 形式化](重庆市献血条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军队特别规定。存在军队另行规定且事项属于该规定范围时适用军队规定。 -/
def militaryRuleApplies (separateMilitaryRule coveredMatter : Bool) : Bool :=
  separateMilitaryRule && coveredMatter

theorem militaryRuleApplies_criterion (separateMilitaryRule coveredMatter : Bool) :
    militaryRuleApplies separateMilitaryRule coveredMatter = (separateMilitaryRule && coveredMatter) := rfl

example : militaryRuleApplies true true = true := rfl
example : militaryRuleApplies false true = false := rfl
```

</details>

> 第四十四条　本条例自2018年6月1日施行。
> — 14 —
> — 13 —

[第 44 条 · 何时开始施行 · 查看 Lean 形式化](重庆市献血条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。2018年6月1日为施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveDateReached (calendarDate : Nat) : Bool :=
  decide (20180601 ≤ calendarDate)

theorem effectiveDate_inclusive : effectiveDateReached 20180601 = true := by decide

example : effectiveDateReached 20180601 = true := by decide
example : effectiveDateReached 20180531 = false := by decide
```

</details>

### [重庆市环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第四十一条　对责任人不明的放射性同位素、放射性废物、危险废物，由当地区县（自治县）人民政府核实后负责处置。

[第 41 条 · 责任人不明的处置职责 · 查看 Lean 形式化](重庆市环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任人不明的处置职责。责任人不明的法定放射性物质和危险废物，由当地县级政府核实后负责处置。 -/
def unassignedHazardousWasteAdministration (coveredRadioactiveOrHazardousWaste responsiblePersonUnknown localCountyGovernmentVerifies localCountyGovernmentResponsibleForDisposal : Bool) : Bool :=
  !(coveredRadioactiveOrHazardousWaste && responsiblePersonUnknown) || (localCountyGovernmentVerifies && localCountyGovernmentResponsibleForDisposal)
theorem unassignedHazardousWasteAdministrationRequired (localCountyGovernmentVerifies localCountyGovernmentResponsibleForDisposal : Bool) :
    unassignedHazardousWasteAdministration true true localCountyGovernmentVerifies localCountyGovernmentResponsibleForDisposal = true ↔ localCountyGovernmentVerifies = true ∧ localCountyGovernmentResponsibleForDisposal = true := by
  simp [unassignedHazardousWasteAdministration, Bool.and_eq_true]
example : unassignedHazardousWasteAdministration true true true true = true := by decide
example : unassignedHazardousWasteAdministration true true false true = false := by decide
```

</details>

### [重庆市禁毒条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3)

索引公布日 2012-11-29。

> 第一条　为了预防和惩治毒品违法犯罪行为，教育和挽救吸毒人员，保护公民身心健康，维护社会秩序，根据《中华人民共和国禁毒法》、《戒毒条例》等法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](重庆市禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。预防和惩治毒品违法犯罪、保护公众健康、维护社会秩序均为立法目的。 -/
def legalAims (preventionAndSanction health socialOrder : Bool) : Bool :=
  preventionAndSanction && health && socialOrder

theorem legalAims_criterion (preventionAndSanction health socialOrder : Bool) :
    legalAims preventionAndSanction health socialOrder = (preventionAndSanction && health && socialOrder) := rfl

example : legalAims true true true = true := rfl
example : legalAims false true true = false := rfl
```

</details>

> 第二条　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因，以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
> 根据医疗、教学、科研的需要，依法可以生产、经营、使用、储存、运输麻醉药品和精神药品。

[第 2 条 · 其他管制品定义 · 查看 Lean 形式化](重庆市禁毒条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他管制品定义。其他麻醉药品或精神药品须受国家管制且能使人形成瘾癖才符合定义。 -/
def otherControlledDrug (narcoticOrPsychotropic nationallyControlled addictive : Bool) : Bool :=
  narcoticOrPsychotropic && nationallyControlled && addictive

theorem otherControlledDrug_criterion (narcoticOrPsychotropic nationallyControlled addictive : Bool) :
    otherControlledDrug narcoticOrPsychotropic nationallyControlled addictive = (narcoticOrPsychotropic && nationallyControlled && addictive) := rfl

example : otherControlledDrug true true true = true := rfl
example : otherControlledDrug false true true = false := rfl
```

</details>

> 第十一条　任何单位和个人发现毒品违法犯罪行为的，应当向当地人民政府或者公安机关举报。各级公安机关应当建立毒品违法犯罪举报制度，依法保护举报人。
> 各级人民政府或者有关部门应当对举报毒品违法犯罪、经查证属实的人员以及在禁毒工作中有突出贡献的单位和个人，给予表彰和奖励。

[第 11 条 · 举报受理机关 · 查看 Lean 形式化](重庆市禁毒条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报受理机关。发现毒品违法犯罪可向当地政府或公安机关履行举报义务。 -/
def reportRecipient (localGovernment publicSecurity : Bool) : Bool :=
  localGovernment || publicSecurity

theorem reportRecipient_criterion (localGovernment publicSecurity : Bool) :
    reportRecipient localGovernment publicSecurity = (localGovernment || publicSecurity) := rfl

example : reportRecipient true false = true := rfl
example : reportRecipient false false = false := rfl
```

</details>

> 第十六条　娱乐场所、旅馆、会所、洗浴等经营服务场所应当在本场所的显要位置张贴禁毒警示标牌，公布举报电话，对本场所从业人员进行毒品预防教育培训，落实禁毒防范措施，预防毒品违法犯罪行为在本场所内发生。

[第 16 条 · 服务场所告示 · 查看 Lean 形式化](重庆市禁毒条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务场所告示。有关经营服务场所应于显要位置张贴警示标牌并公布举报电话。 -/
def venueNotice (prominentSigns reportNumberPublic : Bool) : Bool :=
  prominentSigns && reportNumberPublic

theorem venueNotice_criterion (prominentSigns reportNumberPublic : Bool) :
    venueNotice prominentSigns reportNumberPublic = (prominentSigns && reportNumberPublic) := rfl

example : venueNotice true true = true := rfl
example : venueNotice false true = false := rfl
```

</details>

> 第十七条　未成年人的父母或者其他监护人应当对未成年人进行毒品危害教育，防止其吸食、注射毒品或者进行其他毒品违法犯罪活动。家庭成员有吸食、注射毒品行为的，家庭其他成员应当予以制止，并帮助其戒毒。

[第 17 条 · 监护人教育 · 查看 Lean 形式化](重庆市禁毒条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护人教育。未成年人的父母或其他监护人负有毒品危害教育义务。 -/
def educationDuty (parent otherGuardian : Bool) : Bool :=
  parent || otherGuardian

theorem educationDuty_criterion (parent otherGuardian : Bool) :
    educationDuty parent otherGuardian = (parent || otherGuardian) := rfl

example : educationDuty true false = true := rfl
example : educationDuty false false = false := rfl
```

</details>

> 第十八条　公安机关根据查缉毒品的需要，可以在交通要道、口岸以及飞机场、火车站、汽车站、码头、港口和物流集散地等场所设立检查站，对来往人员、物品、货物以及交通工具进行检查，交通运输、铁路、民用航空管理等部门及相关人员应当予以配合。

[第 18 条 · 行政检查权限和部门配合 · 查看 Lean 形式化](重庆市禁毒条例.lean#L221)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政检查权限和部门配合。公安机关因法定需要可在规定场所实施检查，相关部门人员配合。仅核对权限与协助。 -/
def antiDrugInspectionCooperation (competentPublicSecurityAuthority statutoryNeed coveredLocation relatedDepartmentsAndPeopleCooperate : Bool) : Bool :=
  !(competentPublicSecurityAuthority && statutoryNeed && coveredLocation) || (relatedDepartmentsAndPeopleCooperate)
theorem antiDrugInspectionCooperationRequired (relatedDepartmentsAndPeopleCooperate : Bool) :
    antiDrugInspectionCooperation true true true relatedDepartmentsAndPeopleCooperate = true ↔ relatedDepartmentsAndPeopleCooperate = true := by
  simp [antiDrugInspectionCooperation]
example : antiDrugInspectionCooperation true true true true = true := by decide
example : antiDrugInspectionCooperation true true true false = false := by decide
```

</details>

> 第二十条　禁止在销售的食品中添加罂粟壳、罂粟籽、罂粟苗等毒品、毒品原植物（含种子、幼苗）及其制品。

[第 20 条 · 销售食品添加禁令 · 查看 Lean 形式化](重庆市禁毒条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售食品添加禁令。销售食品不得添加属于条文所列范围的物质。 -/
def foodAdditionProhibited (foodSold coveredSubstanceAdded : Bool) : Bool :=
  foodSold && coveredSubstanceAdded

theorem foodAdditionProhibited_criterion (foodSold coveredSubstanceAdded : Bool) :
    foodAdditionProhibited foodSold coveredSubstanceAdded = (foodSold && coveredSubstanceAdded) := rfl

example : foodAdditionProhibited true true = true := rfl
example : foodAdditionProhibited false true = false := rfl
```

</details>

> 第二十一条　从事易制毒化学品、麻醉药品和精神药品的生产、经营、运输、储存、使用的单位，应当严格执行国家有关规定，依法规范和落实内部管理制度，防止易制毒化学品、麻醉药品和精神药品流入非法渠道。

[第 21 条 · 内部管理义务 · 查看 Lean 形式化](重庆市禁毒条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内部管理义务。从事相关活动的单位应依法规范和落实内部管理制度。 -/
def internalControl (standardizedRules implementedRules : Bool) : Bool :=
  standardizedRules && implementedRules

theorem internalControl_criterion (standardizedRules implementedRules : Bool) :
    internalControl standardizedRules implementedRules = (standardizedRules && implementedRules) := rfl

example : internalControl true true = true := rfl
example : internalControl false true = false := rfl
```

</details>

> 第二十三条　药品生产、批发企业销售含麻黄碱类复方制剂，应当对购买方资质证明材料、采购人员身份证明等进行核对，经核对无误后方可销售。
> 药品生产、批发企业发现出售的含麻黄碱类复方制剂被用于非法目的的，应当立即停止销售，并向公安机关或者食品药品监督管理部门报告。
> 药品生产、批发企业应当依法销毁有效期届满的含麻黄碱类复方制剂，食品药品监督管理部门依法对销毁情况进行监督。

[第 23 条 · 销售核对条件 · 查看 Lean 形式化](重庆市禁毒条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售核对条件。药品生产、批发企业销售所述制剂前须核对购买方资质和采购人员身份证明。 -/
def preSaleChecks (purchaserQualifications purchaserAgentIdentity : Bool) : Bool :=
  purchaserQualifications && purchaserAgentIdentity

theorem preSaleChecks_criterion (purchaserQualifications purchaserAgentIdentity : Bool) :
    preSaleChecks purchaserQualifications purchaserAgentIdentity = (purchaserQualifications && purchaserAgentIdentity) := rfl

example : preSaleChecks true true = true := rfl
example : preSaleChecks false true = false := rfl
```

</details>

> 第二十六条　网络信息服务提供者发现利用网络进行毒品违法犯罪活动的，应当及时向公安机关报告。

[第 26 条 · 网络服务提供者举报 · 查看 Lean 形式化](重庆市禁毒条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络服务提供者举报。网络信息服务提供者发现网上毒品违法犯罪，应及时向公安机关报告。 -/
def onlineReportingDuty (networkServiceProvider discoversOnlineDrugOffense : Bool) : Bool :=
  networkServiceProvider && discoversOnlineDrugOffense

theorem onlineReportingDuty_criterion (networkServiceProvider discoversOnlineDrugOffense : Bool) :
    onlineReportingDuty networkServiceProvider discoversOnlineDrugOffense = (networkServiceProvider && discoversOnlineDrugOffense) := rfl

example : onlineReportingDuty true true = true := rfl
example : onlineReportingDuty false true = false := rfl
```

</details>

> 第四十六条　符合参加戒毒药物维持治疗条件的戒毒人员，由本人申请，并经登记，可以参加戒毒药物维持治疗。登记参加戒毒药物维持治疗的戒毒人员的信息应当及时报公安机关备案。

[第 46 条 · 登记手续 · 查看 Lean 形式化](重庆市禁毒条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记手续。仅涵盖本人申请并经登记的程序条件。 -/
def registrationProcedure (personalApplication registered : Bool) : Bool :=
  personalApplication && registered

theorem registrationProcedure_criterion (personalApplication registered : Bool) :
    registrationProcedure personalApplication registered = (personalApplication && registered) := rfl

example : registrationProcedure true true = true := rfl
example : registrationProcedure false true = false := rfl
```

</details>

> 第四十七条　卫生、公安、食品药品监督管理等主管部门应当按照各自职责对戒毒药物维持治疗机构开展戒毒药物维持治疗情况进行监督管理。
> 戒毒药物维持治疗机构发现接受药物维持治疗人员在治疗期间又吸食、注射毒品的，应当及时向公安机关报告。
> 参加戒毒药物维持治疗的戒毒人员因涉嫌违法犯罪被公安机关限制人身自由的，公安机关应当及时通知戒毒药物维持治疗机构。

[第 47 条 · 主管部门监督 · 查看 Lean 形式化](重庆市禁毒条例.lean#L155)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门监督。仅涵盖卫生、公安、食品药品监督管理主管部门的职责分类。 -/
def oversightAuthority (health publicSecurity foodDrugRegulator : Bool) : Bool :=
  health || publicSecurity || foodDrugRegulator

theorem oversightAuthority_criterion (health publicSecurity foodDrugRegulator : Bool) :
    oversightAuthority health publicSecurity foodDrugRegulator = (health || publicSecurity || foodDrugRegulator) := rfl

example : oversightAuthority true false false = true := rfl
example : oversightAuthority false false false = false := rfl
```

</details>

> 第五十一条　药品生产、批发企业未履行核实手续而销售含麻黄碱类复方制剂的，由食品药品监督管理部门给予警告，责令改正；拒不改正的，处五千元以上一万元以下罚款。
> 药品生产、批发企业发现出售的麻黄碱类复方制剂用于非法目的而未立即停止销售的，或者未向公安机关或者食品药品监督管理部门报告的，由食品药品监督管理部门给予警告；造成严重后果的，处五千元以上一万元以下罚款。
> 药品生产、批发企业未按规定销毁有效期届满的含麻黄碱类复方制剂的，由食品药品监督管理部门给予警告，并责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。

[第 51 条 · 拒不改正后的罚款 · 查看 Lean 形式化](重庆市禁毒条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正后的罚款。企业未经核实销售且拒不改正时触发首款罚款。 -/
def fineAfterRefusal (saleWithoutChecks refusalToCorrect : Bool) : Bool :=
  saleWithoutChecks && refusalToCorrect

theorem fineAfterRefusal_criterion (saleWithoutChecks refusalToCorrect : Bool) :
    fineAfterRefusal saleWithoutChecks refusalToCorrect = (saleWithoutChecks && refusalToCorrect) := rfl

example : fineAfterRefusal true true = true := rfl
example : fineAfterRefusal false true = false := rfl
```

</details>

> 第五十九条　公安、司法行政及有关主管部门的工作人员在禁毒工作中有下列行为之一，依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）包庇、纵容毒品违法犯罪人员的；
> （二）对戒毒人员有体罚、虐待、侮辱等行为的；
> （三）挪用、截留、克扣禁毒经费的；
> （四）擅自处分查获的毒品或者扣押、查封、冻结的涉及毒品违法犯罪活动财物的；
> （五）弄虚作假、隐瞒毒情的；
> （六）发现非法种植毒品原植物，没有及时报告、制止、铲除的；
> （七）违反规定办理解除强制隔离戒毒手续的；
> （八）违法泄露戒毒人员个人隐私的；
> （九）利用职务之便、索取、收受他人财物或者谋取不正当利益的；
> （十）有其他滥用职权、玩忽职守或者徇私舞弊行为的。

[第 59 条 · 保密与经费处分事由 · 查看 Lean 形式化](重庆市禁毒条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保密与经费处分事由。违法泄露戒毒人员隐私或挪用、截留、克扣经费属于依法处分事由。 -/
def administrativeDiscipline (privacyBreach fundsMisconduct : Bool) : Bool :=
  privacyBreach || fundsMisconduct

theorem administrativeDiscipline_criterion (privacyBreach fundsMisconduct : Bool) :
    administrativeDiscipline privacyBreach fundsMisconduct = (privacyBreach || fundsMisconduct) := rfl

example : administrativeDiscipline true false = true := rfl
example : administrativeDiscipline false false = false := rfl
```

</details>

### [重庆市科学技术协会条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5)

索引公布日 2010-07-30。

> 第五条　市和区县（自治县）科协由同级自然科学、技术科学、工程技术及相关学科的学会、协会、研究会（以下简称学会）和下一级科协组成。科协是上述同级学会的业务主管单位，上级科协对下级科协进行业务指导。

[第 5 条 · 市和区县科协对学会及下一级科协的业务关系 · 查看 Lean 形式化](重庆市科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和区县科协对学会及下一级科协的业务关系。业务主管关系对应同级学会，业务指导关系对应下级科协。 -/
def associationRelations (sameLevelSociety nextLevelAssociation : Bool) : Bool × Bool :=
  (sameLevelSociety, nextLevelAssociation)

def associationMember (sameLevelSociety nextLevelAssociation : Bool) : Bool :=
  sameLevelSociety || nextLevelAssociation

theorem associationRelations_of_membership (sameLevelSociety nextLevelAssociation : Bool) :
    associationMember sameLevelSociety nextLevelAssociation = true ↔
      (associationRelations sameLevelSociety nextLevelAssociation).1 = true ∨
      (associationRelations sameLevelSociety nextLevelAssociation).2 = true := by
  simp [associationMember, associationRelations]

example : associationRelations true false = (true, false) := by decide
example : associationMember false true = true := by decide
example : associationMember false false = false := by decide
```

</details>

> 第九条　农村专业技术协会是农村基层科协的组成部分，由区县（自治县）和乡、镇科协进行管理。

[第 9 条 · 农村专业技术协会管理 · 查看 Lean 形式化](重庆市科学技术协会条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村专业技术协会管理。作为基层科协组成，由县级和乡镇科协管理。 -/
def ruralScienceAssociationGovernance (constituentPartOfRuralScienceAssociation countyAssociationManages townshipAssociationManages : Bool) : Bool :=
  constituentPartOfRuralScienceAssociation && countyAssociationManages && townshipAssociationManages

theorem ruralScienceAssociationGovernanceIff (constituentPartOfRuralScienceAssociation countyAssociationManages townshipAssociationManages : Bool) :
    ruralScienceAssociationGovernance constituentPartOfRuralScienceAssociation countyAssociationManages townshipAssociationManages = true ↔ constituentPartOfRuralScienceAssociation = true ∧ countyAssociationManages = true ∧ townshipAssociationManages = true := by
  simp [ruralScienceAssociationGovernance, Bool.and_eq_true, and_assoc]

example : ruralScienceAssociationGovernance true true true = true := by decide
example : ruralScienceAssociationGovernance false true true = false := by decide
example : ruralScienceAssociationGovernance true false true = false := by decide
example : ruralScienceAssociationGovernance true true false = false := by decide
```

</details>

> 第十四条　市和区县（自治县）科协的行政、事业、基建和学术交流、科普经费列入同级财政预算。科协科普经费的财政预算，应按辖区内总人口年0.1元以上安排，并随财政经常性收入的增长幅度逐年增加。
> 科协的经费必须专款专用，管好用好，依法接受审计、财政监督。

[第 14 条 · 科普经费最低预算和经费用途 · 查看 Lean 形式化](重庆市科学技术协会条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普经费最低预算和经费用途。同级财政科普经费预算按辖区人口每人每年至少十分钱安排，并随财政经常性收入增长幅度逐年增加；经费专款专用并依法接受审计和财政监督。 -/
def scienceBudgetComplies (population fundingInFen : Nat)
    (growthMet earmarked audited fiscallySupervised : Bool) : Bool :=
  decide (10 * population ≤ fundingInFen) && growthMet && earmarked && audited &&
    fiscallySupervised

theorem budgetGrowth_is_required (population fundingInFen : Nat)
    (earmarked audited fiscallySupervised : Bool) :
    scienceBudgetComplies population fundingInFen false earmarked audited fiscallySupervised =
      false := by
  simp [scienceBudgetComplies]

example : scienceBudgetComplies 100 1000 true true true true = true := by decide
example : scienceBudgetComplies 100 999 true true true true = false := by decide
example : scienceBudgetComplies 100 1000 true true false true = false := by decide
```

</details>

> 第二十一条　科协、学会及其事业单位的资产、经费和其它合法收入，任何组织和个人不得侵占、挪用和任意调拨，不得随意改变其隶属关系。

[第 21 条 · 科协、学会及其事业单位财产与隶属关系的保护 · 查看 Lean 形式化](重庆市科学技术协会条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科协、学会及其事业单位财产与隶属关系的保护。分别禁止侵占、挪用、任意调拨财产或收入及随意改变隶属关系。 -/
def protectedPropertyViolation (seized misused arbitrarilyTransferred arbitraryAffiliationChange : Bool) :
    Bool :=
  seized || misused || arbitrarilyTransferred || arbitraryAffiliationChange

theorem protectedProperty_any_prohibited_act
    (seized misused arbitrarilyTransferred arbitraryAffiliationChange : Bool) :
    protectedPropertyViolation seized misused arbitrarilyTransferred arbitraryAffiliationChange =
      true ↔
      ((seized = true ∨ misused = true) ∨ arbitrarilyTransferred = true) ∨
        arbitraryAffiliationChange = true := by
  simp [protectedPropertyViolation]

example : protectedPropertyViolation false false false true = true := by decide
example : protectedPropertyViolation false false false false = false := by decide
```

</details>

### [重庆市科学技术普及条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0)

索引公布日 2008-12-03。

> 第九条　市、区县（自治县）人民政府应当建立健全由科学技术行政部门和其他有关部门以及社会团体参加的科普工作联席会议制度。科普工作联席会议负责审议科普工作规划和年度计划，统筹协调、研究解决科普工作中的重大问题。

[第 9 条 · 联席会议的参加主体 · 查看 Lean 形式化](重庆市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联席会议的参加主体。科学技术行政部门、其他有关部门和社会团体参加科普工作联席会议 -/
def jointMeetingParticipants (scienceAgency otherAgencies socialGroups : Bool) : Bool :=
  scienceAgency && otherAgencies && socialGroups

theorem jointMeetingRequiresAllParticipants (scienceAgency otherAgencies socialGroups : Bool) :
    jointMeetingParticipants scienceAgency otherAgencies socialGroups = true ↔
      scienceAgency = true ∧ otherAgencies = true ∧ socialGroups = true := by
  cases scienceAgency <;> cases otherAgencies <;> cases socialGroups <;> decide

example : jointMeetingParticipants true true true = true := by decide
example : jointMeetingParticipants true true false = false := by decide
```

</details>

> 第二十四条　市、区县（自治县）人民政府应当将科普经费列入同级财政预算，其年增长幅度应当高于当年同级财政经常性收入的增长幅度。
> 市人民政府应当对贫困地区和少数民族地区的科普经费予以扶持。
> 市、区县（自治县）人民政府有关部门应当安排一定的经费用于开展科普活动。

[第 24 条 · 同级科普财政预算及年增长幅度 · 查看 Lean 形式化](重庆市科学技术普及条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级科普财政预算及年增长幅度。科普经费列入同级财政预算，年增长幅度严格高于当年同级财政经常性收入的增长幅度 -/
def budgetRequirement (included : Bool) (scienceGrowth revenueGrowth : Int) : Bool :=
  included && decide (revenueGrowth < scienceGrowth)

theorem equalGrowthFailsBudgetRequirement (included : Bool) (growth : Int) :
    budgetRequirement included growth growth = false := by
  simp [budgetRequirement]

example : budgetRequirement true 4 3 = true := by decide
example : budgetRequirement true 3 3 = false := by decide
```

</details>

> 第二十五条　科普设施建设应当纳入城乡总体规划、土地利用总体规划和投资计划。

[第 25 条 · 科普设施建设规划与投资计划 · 查看 Lean 形式化](重庆市科学技术普及条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普设施建设规划与投资计划。设施建设应同时纳入城乡总体规划、土地利用总体规划和投资计划 -/
def facilityPlanning (urbanRural landUse investment : Bool) : Bool :=
  urbanRural && landUse && investment

theorem facilityPlanningNeedsInvestmentPlan (urbanRural landUse investment : Bool)
    (h : facilityPlanning urbanRural landUse investment = true) : investment = true := by
  cases investment <;> simp_all [facilityPlanning]

example : facilityPlanning true true true = true := by decide
example : facilityPlanning true true false = false := by decide
```

</details>

> 第三十二条　擅自拆除、挤占或者挪用财政投资建设的科普设施的，由有关主管部门责令恢复原状或者限期改正，有违法所得的，没收其违法所得；对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。

[第 32 条 · 科普设施违规处置时的违法所得没收 · 查看 Lean 形式化](重庆市科学技术普及条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普设施违规处置时的违法所得没收。擅自拆除、挤占或者挪用财政投资建设的科普设施，且有违法所得的，没收违法所得 -/
def facilityProceedsConfiscation
    (publicFunding unauthorized removed occupied diverted proceeds : Bool) : Bool :=
  publicFunding && unauthorized && (removed || occupied || diverted) && proceeds

theorem confiscationRequiresProceedsAndConduct
    (publicFunding unauthorized removed occupied diverted proceeds : Bool)
    (h : facilityProceedsConfiscation publicFunding unauthorized removed occupied diverted proceeds = true) :
    proceeds = true ∧ (removed = true ∨ occupied = true ∨ diverted = true) := by
  simp only [facilityProceedsConfiscation, Bool.and_eq_true, Bool.or_eq_true] at h
  exact ⟨h.2, h.1.2.elim (fun h' => h'.elim Or.inl (fun hm => Or.inr (Or.inl hm)))
    (fun hd => Or.inr (Or.inr hd))⟩

example : facilityProceedsConfiscation true true false true false true = true := by decide
example : facilityProceedsConfiscation true true false true false false = false := by decide
```

</details>

### [重庆市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299)

索引公布日 2021-11-25，施行日 2022-03-01。

> 第十七条　本市建立以企业为主体，高等学校、科学技术研究开发机构、科技服务机构和科学技术人员共同参与的科技成果转化体系，促进科技成果转化。
> 对高等学校、科学技术研究开发机构、国有企业开展创新能力评价，应当把科技成果转化绩效作为核心要求。

[第 17 条 · 创新能力评价中成果转化绩效的地位 · 查看 Lean 形式化](重庆市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新能力评价中成果转化绩效的地位。对高等学校、科研开发机构、国有企业开展创新能力评价时，应将成果转化绩效作为核心要求。 -/
def evaluationRule (innovationEvaluation university researchInstitution
    stateEnterprise conversionIsCore : Prop) : Prop :=
  innovationEvaluation → (university ∨ researchInstitution ∨ stateEnterprise) →
    conversionIsCore

theorem stateEnterpriseEvaluation (uni inst state core : Prop)
    (h : evaluationRule True uni inst state core) (hs : state) : core :=
  h trivial (Or.inr (Or.inr hs))

example : evaluationRule True True False False True := by unfold evaluationRule; decide
example : ¬ evaluationRule True False False True False := by unfold evaluationRule; decide
```

</details>

> 第二十二条　市科学技术行政部门应当会同有关部门统筹大型科学仪器、设备的购置工作，对利用财政性资金购置的大型科学仪器、设备开展查重和联合评议；建立科技资源网络平台，完善科技资源的开放共享及其管理考核机制。
> 利用财政性资金购置、建设科技资源的管理单位应当建立其所管理的科技资源的共享使用制度，并向社会公开共享使用制度和使用情况。

[第 22 条 · 财政出资购置大型科学仪器设备的审查 · 查看 Lean 形式化](重庆市科技创新促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政出资购置大型科学仪器设备的审查。利用财政性资金购置大型科学仪器设备时，应查重并开展联合评议。 -/
def purchaseReview (publicFunding largeScientificEquipment
    checkedDuplication jointReview : Prop) : Prop :=
  publicFunding → largeScientificEquipment → checkedDuplication ∧ jointReview

theorem reviewsForPublicPurchase (duplication joint : Prop)
    (h : purchaseReview True True duplication joint) : duplication ∧ joint :=
  h trivial trivial

example : purchaseReview True True True True := by unfold purchaseReview; decide
example : ¬ purchaseReview True True True False := by unfold purchaseReview; decide
```

</details>

> 第二十七条　企业研发活动享受下列优惠：
> （一）企业研发费用按照国家有关规定在税前列支并加计扣除；
> （二）用于研究开发的仪器、设备可以按照国家有关规定加速折旧；
> （三）建有研发准备金制度且有实际研发投入的企业，可以根据其上一年度实际研发投入金额按照规定获得一定比例的财政性资金补助；
> （四）法律法规规定的其他优惠。

[第 27 条 · 研发投入财政补助 · 查看 Lean 形式化](重庆市科技创新促进条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研发投入财政补助。就第三项财政补助而言，企业须建有研发准备金制度且实际投入研发，并依有关规定按上年度研发投入计算补助。 -/
def researchSubsidyConditions (reserveSystem actualResearchInvestment
    applicableRequirementsMet : Prop) : Prop :=
  reserveSystem ∧ actualResearchInvestment ∧ applicableRequirementsMet

theorem missingResearchReserve (reserve investment prescribed : Prop)
    (h : ¬ reserve) : ¬ researchSubsidyConditions reserve investment prescribed :=
  fun qualifies => h qualifies.1

example : researchSubsidyConditions True True True := by unfold researchSubsidyConditions; decide
example : ¬ researchSubsidyConditions True False True := by unfold researchSubsidyConditions; decide
```

</details>

> 第三十三条　市科学技术行政部门以及其他有关部门应当建立科学技术研究开发机构年度评价与周期评价相结合的综合评价机制，根据科学技术研究开发机构性质、从事科研活动类型，分类建立评价指标和评价方式。
> 综合评价结果应当作为财政性资金支持、科技计划项目承担、科技人才推荐、科技创新基地建设、绩效工资总量核定的重要依据。

[第 33 条 · 科研开发机构综合评价 · 查看 Lean 形式化](重庆市科技创新促进条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研开发机构综合评价。综合评价结合年度评价和周期评价，按机构性质和科研活动类型分类建立指标及方式。 -/
def comprehensiveEvaluation (annual periodic classifiedIndicators classifiedMethods : Prop) : Prop :=
  annual ∧ periodic ∧ classifiedIndicators ∧ classifiedMethods

theorem annualEvaluationAlone (indicators methods : Prop) :
    ¬ comprehensiveEvaluation True False indicators methods :=
  fun h => h.2.1

example : comprehensiveEvaluation True True True True := by unfold comprehensiveEvaluation; decide
example : ¬ comprehensiveEvaluation True True False True := by unfold comprehensiveEvaluation; decide
```

</details>

> 第五十条　本市建立军地科技协同创新机制，协调军地共用重大科研基地和基础设施布局建设，支持各类创新资源参与国防科技创新，推动军地科技资源双向开放共享、技术交流和成果双向转化应用。

[第 50 条 · 军地科技协作行政职责 · 查看 Lean 形式化](重庆市科技创新促进条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 军地科技协作行政职责。建立协作机制，协调科研基础设施与资源开放，推动交流和成果转化。仅核对行政机制。 -/
def civilMilitaryResearchGovernance (collaborationMechanism coordinatesResearchFacilities supportsResourceParticipation twoWayResourceSharing researchExchangeAndTransfer : Bool) : Bool :=
  collaborationMechanism && coordinatesResearchFacilities && supportsResourceParticipation && twoWayResourceSharing && researchExchangeAndTransfer

theorem civilMilitaryResearchGovernanceIff (collaborationMechanism coordinatesResearchFacilities supportsResourceParticipation twoWayResourceSharing researchExchangeAndTransfer : Bool) :
    civilMilitaryResearchGovernance collaborationMechanism coordinatesResearchFacilities supportsResourceParticipation twoWayResourceSharing researchExchangeAndTransfer = true ↔ collaborationMechanism = true ∧ coordinatesResearchFacilities = true ∧ supportsResourceParticipation = true ∧ twoWayResourceSharing = true ∧ researchExchangeAndTransfer = true := by
  simp [civilMilitaryResearchGovernance, Bool.and_eq_true, and_assoc]

example : civilMilitaryResearchGovernance true true true true true = true := by decide
example : civilMilitaryResearchGovernance false true true true true = false := by decide
example : civilMilitaryResearchGovernance true false true true true = false := by decide
example : civilMilitaryResearchGovernance true true false true true = false := by decide
example : civilMilitaryResearchGovernance true true true false true = false := by decide
example : civilMilitaryResearchGovernance true true true true false = false := by decide
```

</details>

### [重庆市突发事件应对条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627)

索引公布日 2026-09-23，施行日 2026-11-01。

> 第九条　市、区县（自治县）人民政府建立健全与驻渝中国人民解放军、中国人民武装警察部队联合应对突发事件的机制，加强共训共练、联勤联演、灾区情况勘测、应急资源投送、现场救援协同等方面的联动。

[第 9 条 · 应急联动行政机制 · 查看 Lean 形式化](重庆市突发事件应对条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急联动行政机制。市区县人民政府与驻渝人民解放军及武警建立应急联动机制，按条文推进训练、勘测、资源和救援协同。 -/
def emergencyJointResponseGovernance (cityAndCountyGovernments coordinationWithStationedLiberationArmy coordinationWithStationedArmedPolice jointTrainingAndExercises disasterAssessmentCoordination resourceCoordination onsiteRescueCoordination : Bool) : Bool :=
  cityAndCountyGovernments && coordinationWithStationedLiberationArmy && coordinationWithStationedArmedPolice && jointTrainingAndExercises && disasterAssessmentCoordination && resourceCoordination && onsiteRescueCoordination

theorem emergencyJointResponseGovernanceIff (cityAndCountyGovernments coordinationWithStationedLiberationArmy coordinationWithStationedArmedPolice jointTrainingAndExercises disasterAssessmentCoordination resourceCoordination onsiteRescueCoordination : Bool) :
    emergencyJointResponseGovernance cityAndCountyGovernments coordinationWithStationedLiberationArmy coordinationWithStationedArmedPolice jointTrainingAndExercises disasterAssessmentCoordination resourceCoordination onsiteRescueCoordination = true ↔ cityAndCountyGovernments = true ∧ coordinationWithStationedLiberationArmy = true ∧ coordinationWithStationedArmedPolice = true ∧ jointTrainingAndExercises = true ∧ disasterAssessmentCoordination = true ∧ resourceCoordination = true ∧ onsiteRescueCoordination = true := by
  simp [emergencyJointResponseGovernance, Bool.and_eq_true, and_assoc]

example : emergencyJointResponseGovernance true true true true true true true = true := by decide
example : emergencyJointResponseGovernance false true true true true true true = false := by decide
example : emergencyJointResponseGovernance true false true true true true true = false := by decide
example : emergencyJointResponseGovernance true true false true true true true = false := by decide
example : emergencyJointResponseGovernance true true true false true true true = false := by decide
example : emergencyJointResponseGovernance true true true true false true true = false := by decide
example : emergencyJointResponseGovernance true true true true true false true = false := by decide
example : emergencyJointResponseGovernance true true true true true true false = false := by decide
```

</details>

> 第三十六条　本市加强区域应急救援中心和区县（自治县）综合应急救援基地建设，提升救援中心和救援基地应急指挥、综合救援、培训演练、物资储运等功能，推动跨区域技术交流、队伍融合与战法协同。

[第 36 条 · 应急救援中心建设 · 查看 Lean 形式化](重庆市突发事件应对条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急救援中心建设。推进区域中心和区县基地建设，提高指挥、救援、培训、储运能力并推动跨区域合作。 -/
def emergencyHubDevelopment (regionalHubs countyComprehensiveBases responseCommand integratedRescue trainingAndExercises storageAndDelivery interregionalExchangeAndCoordination : Bool) : Bool :=
  regionalHubs && countyComprehensiveBases && responseCommand && integratedRescue && trainingAndExercises && storageAndDelivery && interregionalExchangeAndCoordination

theorem emergencyHubDevelopmentIff (regionalHubs countyComprehensiveBases responseCommand integratedRescue trainingAndExercises storageAndDelivery interregionalExchangeAndCoordination : Bool) :
    emergencyHubDevelopment regionalHubs countyComprehensiveBases responseCommand integratedRescue trainingAndExercises storageAndDelivery interregionalExchangeAndCoordination = true ↔ regionalHubs = true ∧ countyComprehensiveBases = true ∧ responseCommand = true ∧ integratedRescue = true ∧ trainingAndExercises = true ∧ storageAndDelivery = true ∧ interregionalExchangeAndCoordination = true := by
  simp [emergencyHubDevelopment, Bool.and_eq_true, and_assoc]

example : emergencyHubDevelopment true true true true true true true = true := by decide
example : emergencyHubDevelopment false true true true true true true = false := by decide
example : emergencyHubDevelopment true false true true true true true = false := by decide
example : emergencyHubDevelopment true true false true true true true = false := by decide
example : emergencyHubDevelopment true true true false true true true = false := by decide
example : emergencyHubDevelopment true true true true false true true = false := by decide
example : emergencyHubDevelopment true true true true true false true = false := by decide
example : emergencyHubDevelopment true true true true true true false = false := by decide
```

</details>

### [重庆市精神卫生条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38)

索引公布日 2024-11-28，施行日 2025-03-01。

> 第四十二条　本市根据严重精神障碍患者危险性评估、社会功能状况、精神症状评估、自知力判断，以及患者是否存在药物不良反应或者躯体疾病情况开展分级管理。

[第 42 条 · 分级管理考量的行政范围 · 查看 Lean 形式化](重庆市精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分级管理考量的行政范围。分级管理综合考虑条文所列评估及健康因素。仅核对事项是否纳入，不复现临床评估。 -/
def mentalHealthTierGovernance (coveredSevereMentalDisorder riskAssessmentConsidered socialFunctionConsidered psychiatricSymptomsConsidered insightConsidered adverseReactionsAndPhysicalHealthConsidered : Bool) : Bool :=
  coveredSevereMentalDisorder && riskAssessmentConsidered && socialFunctionConsidered && psychiatricSymptomsConsidered && insightConsidered && adverseReactionsAndPhysicalHealthConsidered

theorem mentalHealthTierGovernanceIff (coveredSevereMentalDisorder riskAssessmentConsidered socialFunctionConsidered psychiatricSymptomsConsidered insightConsidered adverseReactionsAndPhysicalHealthConsidered : Bool) :
    mentalHealthTierGovernance coveredSevereMentalDisorder riskAssessmentConsidered socialFunctionConsidered psychiatricSymptomsConsidered insightConsidered adverseReactionsAndPhysicalHealthConsidered = true ↔ coveredSevereMentalDisorder = true ∧ riskAssessmentConsidered = true ∧ socialFunctionConsidered = true ∧ psychiatricSymptomsConsidered = true ∧ insightConsidered = true ∧ adverseReactionsAndPhysicalHealthConsidered = true := by
  simp [mentalHealthTierGovernance, Bool.and_eq_true, and_assoc]

example : mentalHealthTierGovernance true true true true true true = true := by decide
example : mentalHealthTierGovernance false true true true true true = false := by decide
example : mentalHealthTierGovernance true false true true true true = false := by decide
example : mentalHealthTierGovernance true true false true true true = false := by decide
example : mentalHealthTierGovernance true true true false true true = false := by decide
example : mentalHealthTierGovernance true true true true false true = false := by decide
example : mentalHealthTierGovernance true true true true true false = false := by decide
```

</details>

### [重庆市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a)

索引公布日 2024-05-30，施行日 2024-05-30。

> 第十二条　城市绿化应保持历史特征和自然风貌，提倡立体绿化和家庭绿化，讲究绿化艺术。城市园林绿化用地面积占城市建设用地面积的规划指标，新开发区不得低于百分之三十，旧城改造区不得低于百分之二十五。

[第 12 条 · 新开发区和旧城改造区规划指标 · 查看 Lean 形式化](重庆市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新开发区和旧城改造区规划指标。新开发区园林绿化占比至少百分之三十，旧城改造区至少百分之二十五。 -/
def meetsGreenSpaceMinimum (newArea : Bool) (percent : Nat) : Prop :=
  (if newArea then 30 else 25) ≤ percent

theorem intermediateShareMeetsOldAreaMinimum (percent : Nat)
    (oldMinimum : 25 ≤ percent) (belowNewMinimum : percent < 30) :
    meetsGreenSpaceMinimum false percent ∧ ¬ meetsGreenSpaceMinimum true percent :=
  ⟨oldMinimum, Nat.not_le_of_gt belowNewMinimum⟩

example : meetsGreenSpaceMinimum true 30 := by unfold meetsGreenSpaceMinimum; decide
example : ¬ meetsGreenSpaceMinimum false 24 := by unfold meetsGreenSpaceMinimum; decide
```

</details>

> 第二十四条　任何单位和个人不得擅自占用林地、园林绿地和苗圃。确需占用的，须经有关主管机关同意，依法办理占地手续，并按规定给予补偿。因用地造成树木损毁的，应向树木所有者赔偿损失。
> 经批准在林地内取土、采石、开挖、堆积物品等需要临时使用林地的，临时使用林地期满后一年内，用地单位或者个人应当依法恢复植被和林业生产条件。

[第 24 条 · 第一款确需占用绿化用地 · 查看 Lean 形式化](重庆市绿化条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款确需占用绿化用地。确需占用时须经主管机关同意、依法办理占地手续，并按规定给予补偿。 -/
def meetsOccupationConditions (necessary consent procedure compensation : Bool) : Bool :=
  necessary && consent && procedure && compensation

theorem missingCompensationBlocksOccupation :
    meetsOccupationConditions true true true false = false := rfl

example : meetsOccupationConditions true true true true = true := rfl
example : meetsOccupationConditions true false true true = false := rfl
```

</details>

> 第二十七条　违反本条例第二十五条的规定，擅自批准砍伐古树名木和天然原生珍贵树木的，追缴树木或其变卖所得，对擅自批准砍伐的人员处以一千元以下罚款，对擅自批准砍伐的单位处以五万元以下罚款。

[第 27 条 · 擅自批准砍伐的罚款上限 · 查看 Lean 形式化](重庆市绿化条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自批准砍伐的罚款上限。对适用本条的擅自批准行为，人员罚款上限为一千元，单位为五万元。 -/
def withinFineCap (organization : Bool) (amount : Nat) : Prop :=
  amount ≤ (if organization then 50000 else 1000)

theorem unitMaximumExceedsIndividualMaximum :
    withinFineCap true 50000 ∧ ¬ withinFineCap false 50000 := by
  unfold withinFineCap
  decide

example : withinFineCap false 1000 := by unfold withinFineCap; decide
example : ¬ withinFineCap true 50001 := by unfold withinFineCap; decide
```

</details>

> 第三十二条　本条例所界定数量有以下、以上的，均含本数。

[第 32 条 · 含本数规则 · 查看 Lean 形式化](重庆市绿化条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 含本数规则。本条例的以下、以上均含本数。 -/
def greeningCountBound (isMinimum : Bool) (value boundary : Nat) : Bool :=
  if isMinimum then decide (boundary ≤ value) else decide (value ≤ boundary)
theorem greeningCountIncludesBoundary (boundary : Nat) :
    greeningCountBound true boundary boundary = true ∧ greeningCountBound false boundary boundary = true := by
  simp [greeningCountBound]
example : greeningCountBound true 3 3 = true := by decide
example : greeningCountBound true 2 3 = false := by decide
```

</details>

### [重庆市自然灾害避险人员转移条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2)

索引公布日 2026-07-30，施行日 2026-08-01。

> 第三条　自然灾害避险人员转移工作坚持中国共产党的领导，坚持人民至上、生命至上，遵循统一指挥、分级负责、属地管理、社会参与的原则，实行主动避让、预防避让、紧急避让，做到应转必转、应转尽转、应转早转，最大限度保护人民群众生命安全。

[第 3 条 · 避险人员转移 · 查看 Lean 形式化](重庆市自然灾害避险人员转移条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 避险人员转移。转移工作坚持党的领导、人民至上和生命至上，遵循统一指挥、分级负责、属地管理和社会参与，实行主动、预防和紧急三类避让，落实应转必转、尽转、早转，最大限度保护生命安全。 -/
def disasterTransferPrinciples (partyLeadership peopleFirst lifeFirst unifiedCommand tieredResponsibility territorialManagement socialParticipation proactiveAvoidance preventiveAvoidance emergencyAvoidance allRequiredTransfers fullTransfers earlyTransfers maximalProtectionOfLife : Bool) : Bool :=
  partyLeadership && peopleFirst && lifeFirst && unifiedCommand && tieredResponsibility && territorialManagement && socialParticipation && proactiveAvoidance && preventiveAvoidance && emergencyAvoidance && allRequiredTransfers && fullTransfers && earlyTransfers && maximalProtectionOfLife

theorem disasterTransferPrinciplesIff (partyLeadership peopleFirst lifeFirst unifiedCommand tieredResponsibility territorialManagement socialParticipation proactiveAvoidance preventiveAvoidance emergencyAvoidance allRequiredTransfers fullTransfers earlyTransfers maximalProtectionOfLife : Bool) :
    disasterTransferPrinciples partyLeadership peopleFirst lifeFirst unifiedCommand tieredResponsibility territorialManagement socialParticipation proactiveAvoidance preventiveAvoidance emergencyAvoidance allRequiredTransfers fullTransfers earlyTransfers maximalProtectionOfLife = true ↔ partyLeadership = true ∧ peopleFirst = true ∧ lifeFirst = true ∧ unifiedCommand = true ∧ tieredResponsibility = true ∧ territorialManagement = true ∧ socialParticipation = true ∧ proactiveAvoidance = true ∧ preventiveAvoidance = true ∧ emergencyAvoidance = true ∧ allRequiredTransfers = true ∧ fullTransfers = true ∧ earlyTransfers = true ∧ maximalProtectionOfLife = true := by
  simp [disasterTransferPrinciples, Bool.and_eq_true, and_assoc]

example : disasterTransferPrinciples true true true true true true true true true true true true true true = true := by decide
example : disasterTransferPrinciples false true true true true true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true false true true true true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true false true true true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true false true true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true false true true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true false true true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true false true true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true false true true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true false true true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true false true true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true true false true true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true true true false true true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true true true true false true = false := by decide
example : disasterTransferPrinciples true true true true true true true true true true true true true false = false := by decide
```

</details>

### [重庆市船舶污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d)

索引公布日 2024-09-26，施行日 2025-01-01。

> 第十九条　载运散装液体危险货物的船舶卸货完毕后，除国家规定可以免于清洗的情形外，应当在符合国家标准的码头、专用锚地、洗舱站点等对货物处所进行清洗，洗舱水应当交付具备法定条件的单位接收处理。

[第 19 条 · 卸货后行政合规 · 查看 Lean 形式化](重庆市船舶污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卸货后行政合规。散装液态危险货船卸货后，无法定豁免时须在符合标准的地点清洗，并依法交付洗舱水。 -/
def hazardousCargoUnloadingCompliance (coveredShip unloaded nationallyExempt
    compliantFacility lawfulWashWaterRecipient : Bool) : Bool :=
  !(coveredShip && unloaded && !nationallyExempt) || (compliantFacility && lawfulWashWaterRecipient)
theorem shipWashWaterHandoverRequirements (compliantFacility lawfulWashWaterRecipient : Bool) :
    hazardousCargoUnloadingCompliance true true false compliantFacility lawfulWashWaterRecipient = true ↔
    compliantFacility = true ∧ lawfulWashWaterRecipient = true := by
  simp [hazardousCargoUnloadingCompliance, Bool.and_eq_true]
example : hazardousCargoUnloadingCompliance true true false true true = true := by decide
example : hazardousCargoUnloadingCompliance true true false true false = false := by decide
example : hazardousCargoUnloadingCompliance true true true false false = true := by decide
```

</details>

### [重庆市艾滋病防治条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54)

索引公布日 2026-09-23，施行日 2026-12-01。

> 第五条　卫生健康部门牵头组织协调艾滋病疫情应对工作，负责艾滋病医疗救治的组织指导工作。
> 疾病预防控制部门负责艾滋病预防、控制的组织指导工作，开展艾滋病疫情应对相关工作，并承担艾滋病防治工作协调机制的具体工作。
> 教育、公安、民政、司法行政、人力资源社会保障、住房城乡建设、农业农村、商务、文化旅游、市场监管、药品监管、医疗保障、海关等部门和单位，在各自职责范围内负责艾滋病防治及其监督管理工作。

[第 5 条 · 部门行政职责 · 查看 Lean 形式化](重庆市艾滋病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门行政职责。卫生健康部门牵头疫情应对并组织指导医疗救治，疾控部门组织指导预防控制并承担协调机制工作，其他部门依职防治监管。 -/
def hivAdministrativeResponsibilities (healthCoordinatesResponse healthOrganizesMedicalServices diseaseControlOrganizesPrevention diseaseControlParticipatesInResponse diseaseControlRunsCoordinationMechanism otherDepartmentsOperateWithinRemits : Bool) : Bool :=
  healthCoordinatesResponse && healthOrganizesMedicalServices && diseaseControlOrganizesPrevention && diseaseControlParticipatesInResponse && diseaseControlRunsCoordinationMechanism && otherDepartmentsOperateWithinRemits

theorem hivAdministrativeResponsibilitiesIff (healthCoordinatesResponse healthOrganizesMedicalServices diseaseControlOrganizesPrevention diseaseControlParticipatesInResponse diseaseControlRunsCoordinationMechanism otherDepartmentsOperateWithinRemits : Bool) :
    hivAdministrativeResponsibilities healthCoordinatesResponse healthOrganizesMedicalServices diseaseControlOrganizesPrevention diseaseControlParticipatesInResponse diseaseControlRunsCoordinationMechanism otherDepartmentsOperateWithinRemits = true ↔ healthCoordinatesResponse = true ∧ healthOrganizesMedicalServices = true ∧ diseaseControlOrganizesPrevention = true ∧ diseaseControlParticipatesInResponse = true ∧ diseaseControlRunsCoordinationMechanism = true ∧ otherDepartmentsOperateWithinRemits = true := by
  simp [hivAdministrativeResponsibilities, Bool.and_eq_true, and_assoc]

example : hivAdministrativeResponsibilities true true true true true true = true := by decide
example : hivAdministrativeResponsibilities false true true true true true = false := by decide
example : hivAdministrativeResponsibilities true false true true true true = false := by decide
example : hivAdministrativeResponsibilities true true false true true true = false := by decide
example : hivAdministrativeResponsibilities true true true false true true = false := by decide
example : hivAdministrativeResponsibilities true true true true false true = false := by decide
example : hivAdministrativeResponsibilities true true true true true false = false := by decide
```

</details>

> 第二十七条　采供血机构、医疗机构、血液制品生产单位不得采集、使用未经艾滋病核酸检测、核查或者检测结果为阳性的血液、血浆及其制品和体液，卫生健康部门应当加强管理和监督。

[第 27 条 · 禁止采集使用及监管 · 查看 Lean 形式化](重庆市艾滋病防治条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止采集使用及监管。所列机构不得采集使用检测核查不符合要求或检测阳性的血液等，卫生健康部门加强监管。模型核对行政合规状态。 -/
def hivCollectionOrUseBanned (coveredActorAndMaterial verifiedAsRequired positiveResult : Bool) : Bool :=
  coveredActorAndMaterial && (!verifiedAsRequired || positiveResult)
def hivHealthOversightComplies (management oversight : Bool) : Bool := management && oversight
theorem hivScreeningAdministrativeProhibition (verifiedAsRequired positiveResult : Bool) :
    hivCollectionOrUseBanned true verifiedAsRequired positiveResult = true ↔
    verifiedAsRequired = false ∨ positiveResult = true := by
  cases verifiedAsRequired <;> cases positiveResult <;> decide
example : hivCollectionOrUseBanned true false false = true := by decide
example : hivCollectionOrUseBanned true true false = false := by decide
```

</details>

> 第三十四条　开展艾滋病检测的医疗卫生机构和海关对检测发现的感染者和病人，应当及时向属地区县（自治县）疾病预防控制机构报告疫情，提供结果告知、咨询和抗病毒治疗转介等服务，必要时提供医学指导和心理支持，并协助完成流行病学调查和随访建档。

[第 34 条 · 属地报告与服务 · 查看 Lean 形式化](重庆市艾滋病防治条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地报告与服务。检测机构及海关发现感染者和病人后须及时向属地县级疾控报告并开展通知、咨询、转介和协作，需要时提供医学指导和心理支持。 -/
def hivDetectedCaseAdministration (coveredHealthFacilityOrCustoms identifiedCase promptLocalCountyReport resultNotification counselling treatmentReferral assistsInvestigation assistsFollowUpFile guidanceAndSupportWhereNecessary : Bool) : Bool :=
  !(coveredHealthFacilityOrCustoms && identifiedCase) || (promptLocalCountyReport && resultNotification && counselling && treatmentReferral && assistsInvestigation && assistsFollowUpFile && guidanceAndSupportWhereNecessary)
theorem hivDetectedCaseAdministrationRequired (promptLocalCountyReport resultNotification counselling treatmentReferral assistsInvestigation assistsFollowUpFile guidanceAndSupportWhereNecessary : Bool) :
    hivDetectedCaseAdministration true true promptLocalCountyReport resultNotification counselling treatmentReferral assistsInvestigation assistsFollowUpFile guidanceAndSupportWhereNecessary = true ↔ promptLocalCountyReport = true ∧ resultNotification = true ∧ counselling = true ∧ treatmentReferral = true ∧ assistsInvestigation = true ∧ assistsFollowUpFile = true ∧ guidanceAndSupportWhereNecessary = true := by
  simp [hivDetectedCaseAdministration, Bool.and_eq_true, and_assoc]
example : hivDetectedCaseAdministration true true true true true true true true true = true := by decide
example : hivDetectedCaseAdministration true true false true true true true true true = false := by decide
```

</details>

> 第四十三条　医疗保障部门按照职责，做好下列工作：
> （一）将抗艾滋病病毒药品及相关诊疗服务项目按规定纳入基本医疗保险有关目录；
> （二）将艾滋病机会性感染按规定纳入基本医疗保险门诊特殊疾病；
> （三）将符合条件的感染者和病人按规定纳入基本医疗保险、大病保险和医疗救助范围；
> （四）做好艾滋病医疗保障与市级艾滋病公共卫生相关项目的衔接。

[第 43 条 · 医保部门职责 · 查看 Lean 形式化](重庆市艾滋病防治条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医保部门职责。按规定落实药品和服务目录、门诊特殊疾病、符合条件者参保及救助，并衔接公共卫生项目。 -/
def hivHealthCoverageAdministration (requiredDrugsAndServicesListed opportunisticInfectionsClassifiedWhereRequired eligibleCasesInBasicMajorIllnessAndAssistance coordinatesMunicipalPublicHealthProjects : Bool) : Bool :=
  requiredDrugsAndServicesListed && opportunisticInfectionsClassifiedWhereRequired && eligibleCasesInBasicMajorIllnessAndAssistance && coordinatesMunicipalPublicHealthProjects

theorem hivHealthCoverageAdministrationIff (requiredDrugsAndServicesListed opportunisticInfectionsClassifiedWhereRequired eligibleCasesInBasicMajorIllnessAndAssistance coordinatesMunicipalPublicHealthProjects : Bool) :
    hivHealthCoverageAdministration requiredDrugsAndServicesListed opportunisticInfectionsClassifiedWhereRequired eligibleCasesInBasicMajorIllnessAndAssistance coordinatesMunicipalPublicHealthProjects = true ↔ requiredDrugsAndServicesListed = true ∧ opportunisticInfectionsClassifiedWhereRequired = true ∧ eligibleCasesInBasicMajorIllnessAndAssistance = true ∧ coordinatesMunicipalPublicHealthProjects = true := by
  simp [hivHealthCoverageAdministration, Bool.and_eq_true, and_assoc]

example : hivHealthCoverageAdministration true true true true = true := by decide
example : hivHealthCoverageAdministration false true true true = false := by decide
example : hivHealthCoverageAdministration true false true true = false := by decide
example : hivHealthCoverageAdministration true true false true = false := by decide
example : hivHealthCoverageAdministration true true true false = false := by decide
```

</details>

### [重庆市蚕种管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809)

索引公布日 2010-07-30，施行日 2010-07-30。

> 第十条　加强原蚕种繁育体系的建设，确保推广品种的优良特性。育种单位应负责自育品种原原母种的保纯繁殖，以满足原种生产单位定期更换的需要。

[第 10 条 · 蚕种繁育责任的行政层面 · 查看 Lean 形式化](重庆市蚕种管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蚕种繁育责任的行政层面。完善繁育体系，育种单位负责自育品种的原种保纯并保障生产单位定期更换。 -/
def silkwormBreederResponsibilities (maintainsBreedingSystem preservesPromotedTraits breederResponsibleForOwnVarieties providesRegularReplacement : Bool) : Bool :=
  maintainsBreedingSystem && preservesPromotedTraits && breederResponsibleForOwnVarieties && providesRegularReplacement

theorem silkwormBreederResponsibilitiesIff (maintainsBreedingSystem preservesPromotedTraits breederResponsibleForOwnVarieties providesRegularReplacement : Bool) :
    silkwormBreederResponsibilities maintainsBreedingSystem preservesPromotedTraits breederResponsibleForOwnVarieties providesRegularReplacement = true ↔ maintainsBreedingSystem = true ∧ preservesPromotedTraits = true ∧ breederResponsibleForOwnVarieties = true ∧ providesRegularReplacement = true := by
  simp [silkwormBreederResponsibilities, Bool.and_eq_true, and_assoc]

example : silkwormBreederResponsibilities true true true true = true := by decide
example : silkwormBreederResponsibilities false true true true = false := by decide
example : silkwormBreederResponsibilities true false true true = false := by decide
example : silkwormBreederResponsibilities true true false true = false := by decide
example : silkwormBreederResponsibilities true true true false = false := by decide
```

</details>

> 第十一条　育种单位选育的新品种，需要在市内布点试繁、试养的，应当在市蚕种管理机构指定的区域进行。

[第 11 条 · 品种市内试繁试养区域 · 查看 Lean 形式化](重庆市蚕种管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 品种市内试繁试养区域。新品种需要市内布点试繁试养时须依蚕种管理机构指定区域。 -/
def silkwormTrialAreaCompliance (newVariety inCityTrialNeeded inAuthorityDesignatedArea : Bool) : Bool :=
  !(newVariety && inCityTrialNeeded) || (inAuthorityDesignatedArea)
theorem silkwormTrialAreaComplianceRequired (inAuthorityDesignatedArea : Bool) :
    silkwormTrialAreaCompliance true true inAuthorityDesignatedArea = true ↔ inAuthorityDesignatedArea = true := by
  simp [silkwormTrialAreaCompliance]
example : silkwormTrialAreaCompliance true true true = true := by decide
example : silkwormTrialAreaCompliance true true false = false := by decide
```

</details>

> 第二十条　原蚕种由市蚕种管理机构选择具备条件的蚕种生产、科研、教学单位，严格按市统一计划繁殖生产。

[第 20 条 · 原蚕种生产行政安排 · 查看 Lean 形式化](重庆市蚕种管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原蚕种生产行政安排。由市蚕种机构选择具备条件的生产、科研、教学单位，统一计划生产。 -/
def silkwormParentStockGovernance (selectedByMunicipalAgency qualifiedOrganization productionResearchOrTeachingOrganization followsUnifiedMunicipalPlan : Bool) : Bool :=
  selectedByMunicipalAgency && qualifiedOrganization && productionResearchOrTeachingOrganization && followsUnifiedMunicipalPlan

theorem silkwormParentStockGovernanceIff (selectedByMunicipalAgency qualifiedOrganization productionResearchOrTeachingOrganization followsUnifiedMunicipalPlan : Bool) :
    silkwormParentStockGovernance selectedByMunicipalAgency qualifiedOrganization productionResearchOrTeachingOrganization followsUnifiedMunicipalPlan = true ↔ selectedByMunicipalAgency = true ∧ qualifiedOrganization = true ∧ productionResearchOrTeachingOrganization = true ∧ followsUnifiedMunicipalPlan = true := by
  simp [silkwormParentStockGovernance, Bool.and_eq_true, and_assoc]

example : silkwormParentStockGovernance true true true true = true := by decide
example : silkwormParentStockGovernance false true true true = false := by decide
example : silkwormParentStockGovernance true false true true = false := by decide
example : silkwormParentStockGovernance true true false true = false := by decide
example : silkwormParentStockGovernance true true true false = false := by decide
```

</details>

> 第二十四条　蚕种生产单位和蚕种冷库应严格执行《重庆市蚕种质量标准》和《重庆市蚕种生产技术操作规程》，确保蚕种质量。

[第 24 条 · 蚕种质量的管理要求 · 查看 Lean 形式化](重庆市蚕种管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蚕种质量的管理要求。生产单位及冷库遵循质量标准和技术规程，保证质量。 -/
def silkwormQualityGovernance (appliesToCoveredProductionOrStorageUnit followsMunicipalQualityStandard followsMunicipalProceduralRules ensuresQuality : Bool) : Bool :=
  appliesToCoveredProductionOrStorageUnit && followsMunicipalQualityStandard && followsMunicipalProceduralRules && ensuresQuality

theorem silkwormQualityGovernanceIff (appliesToCoveredProductionOrStorageUnit followsMunicipalQualityStandard followsMunicipalProceduralRules ensuresQuality : Bool) :
    silkwormQualityGovernance appliesToCoveredProductionOrStorageUnit followsMunicipalQualityStandard followsMunicipalProceduralRules ensuresQuality = true ↔ appliesToCoveredProductionOrStorageUnit = true ∧ followsMunicipalQualityStandard = true ∧ followsMunicipalProceduralRules = true ∧ ensuresQuality = true := by
  simp [silkwormQualityGovernance, Bool.and_eq_true, and_assoc]

example : silkwormQualityGovernance true true true true = true := by decide
example : silkwormQualityGovernance false true true true = false := by decide
example : silkwormQualityGovernance true false true true = false := by decide
example : silkwormQualityGovernance true true false true = false := by decide
example : silkwormQualityGovernance true true true false = false := by decide
```

</details>

> 第三十二条　市蚕种检验机构负责组织全市原种、普通蚕种及运输进出本市蚕种的质量检验、检疫和蚕种质量纠纷的仲裁检验。

[第 32 条 · 市检验机构质量职责 · 查看 Lean 形式化](重庆市蚕种管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市检验机构质量职责。负责原种普通种、市际运输种检验检疫以及质量纠纷仲裁检验。 -/
def silkwormInspectionMandate (parentStockInspection ordinaryStockInspection shipmentsInspected performsQuarantine qualityDisputeArbitrationTesting : Bool) : Bool :=
  parentStockInspection && ordinaryStockInspection && shipmentsInspected && performsQuarantine && qualityDisputeArbitrationTesting

theorem silkwormInspectionMandateIff (parentStockInspection ordinaryStockInspection shipmentsInspected performsQuarantine qualityDisputeArbitrationTesting : Bool) :
    silkwormInspectionMandate parentStockInspection ordinaryStockInspection shipmentsInspected performsQuarantine qualityDisputeArbitrationTesting = true ↔ parentStockInspection = true ∧ ordinaryStockInspection = true ∧ shipmentsInspected = true ∧ performsQuarantine = true ∧ qualityDisputeArbitrationTesting = true := by
  simp [silkwormInspectionMandate, Bool.and_eq_true, and_assoc]

example : silkwormInspectionMandate true true true true true = true := by decide
example : silkwormInspectionMandate false true true true true = false := by decide
example : silkwormInspectionMandate true false true true true = false := by decide
example : silkwormInspectionMandate true true false true true = false := by decide
example : silkwormInspectionMandate true true true false true = false := by decide
example : silkwormInspectionMandate true true true true false = false := by decide
```

</details>

> 第三十三条　凡生产供应的蚕种，必须经市蚕种检验机构按照《重庆市蚕种质量标准》进行检验、检疫。检验、检疫合格的，发给《蚕种质量合格证》。
> 检验、检疫不合格的蚕种不得调运、入库、出库、供应。市蚕种质量检验机构或市蚕种管理机构应监督蚕种生产、冷藏、供应单位就地销毁不合格蚕种。
> 进出口蚕种的检疫，按《中华人民共和国进出境动植物检疫法》的规定执行。

[第 33 条 · 检验及调运管理 · 查看 Lean 形式化](重庆市蚕种管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检验及调运管理。本地生产供应须经市检验机构依法检验检疫，合格发证；不合格不得调运、入库、出库或供应并由主管机构监督依法处置，进出口依国家检疫法。 -/
def eligibleSilkwormCertificate (municipalInspection qualityPass quarantinePass : Bool) : Bool :=
  municipalInspection && qualityPass && quarantinePass
def blockedSilkwormMovement (qualityPass quarantinePass : Bool) : Bool := !(qualityPass && quarantinePass)
theorem silkwormCertificateRequirements (municipalInspection qualityPass quarantinePass : Bool) :
    eligibleSilkwormCertificate municipalInspection qualityPass quarantinePass = true ↔
    municipalInspection = true ∧ qualityPass = true ∧ quarantinePass = true := by
  simp [eligibleSilkwormCertificate, Bool.and_eq_true, and_assoc]
example : eligibleSilkwormCertificate true true true = true := by decide
example : eligibleSilkwormCertificate true true false = false := by decide
example : blockedSilkwormMovement true false = true := by decide
```

</details>

> 第三十四条　蚕种质量检验员应当具备以下条件：
> （一）具有中专以上的文化水平；
> （二）从事蚕种专职检验、检疫工作三年以上；
> （三）经市蚕种质量检验机构专业技术培训、考试合格。
> 市蚕种质量检验员，由市蚕种行政主管部门发给蚕种质量检验员证，依法从事蚕种质量检验。
> 蚕种生产、供应、冷藏单位的检验人员，由市蚕种质量检验机构发给蚕种质量检验员上岗证，对本单位蚕种进行质量控制。

[第 34 条 · 检验员资格与发证 · 查看 Lean 形式化](重庆市蚕种管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检验员资格与发证。资格要求达到中专、至少三年专职检验检疫经历及培训考试合格；市级证和单位上岗证分别由相应机关发放。 -/
def silkwormInspectorQualified (secondaryVocationalEducation trainingAndExamPassed : Bool)
    (years : Nat) : Bool := secondaryVocationalEducation && trainingAndExamPassed && decide (3 ≤ years)
inductive InspectorCredentialIssuer where
  | municipalAdministrativeAuthority | municipalInspectionInstitution
  deriving DecidableEq
def silkwormCredentialIssuer (municipalInspector : Bool) : InspectorCredentialIssuer :=
  if municipalInspector then .municipalAdministrativeAuthority else .municipalInspectionInstitution
theorem minimumSilkwormInspectionExperience (years : Nat) :
    silkwormInspectorQualified true true years = true ↔ 3 ≤ years := by simp [silkwormInspectorQualified]
example : silkwormInspectorQualified true true 3 = true := by decide
example : silkwormInspectorQualified true true 2 = false := by decide
example : silkwormCredentialIssuer false = .municipalInspectionInstitution := by decide
```

</details>

### [重庆市行政执法责任制条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8)

索引公布日 2010-07-30。

> 第四条　市和区县（自治县）人民政府法制工作机构在本级人民政府的领导下，负责本条例的具体实施工作，督促、检查本级人民政府所属部门及下一级人民政府建立、落实行政执法责任制工作，对不依法建立、落实行政执法责任制的有关责任人提出处分建议。

[第 4 条 · 政府法制机构职责 · 查看 Lean 形式化](重庆市行政执法责任制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府法制机构职责。市区县政府法制机构在本级领导下实施条例，督查所属部门和下一级政府，未依法建立落实时提出处分建议。 -/
def enforcementAccountabilityAgency (sameLevelGovernmentLeadership implementsRegulation supervisesOwnDepartments supervisesLowerGovernments recommendsDisciplineForNoncompliance : Bool) : Bool :=
  sameLevelGovernmentLeadership && implementsRegulation && supervisesOwnDepartments && supervisesLowerGovernments && recommendsDisciplineForNoncompliance

theorem enforcementAccountabilityAgencyIff (sameLevelGovernmentLeadership implementsRegulation supervisesOwnDepartments supervisesLowerGovernments recommendsDisciplineForNoncompliance : Bool) :
    enforcementAccountabilityAgency sameLevelGovernmentLeadership implementsRegulation supervisesOwnDepartments supervisesLowerGovernments recommendsDisciplineForNoncompliance = true ↔ sameLevelGovernmentLeadership = true ∧ implementsRegulation = true ∧ supervisesOwnDepartments = true ∧ supervisesLowerGovernments = true ∧ recommendsDisciplineForNoncompliance = true := by
  simp [enforcementAccountabilityAgency, Bool.and_eq_true, and_assoc]

example : enforcementAccountabilityAgency true true true true true = true := by decide
example : enforcementAccountabilityAgency false true true true true = false := by decide
example : enforcementAccountabilityAgency true false true true true = false := by decide
example : enforcementAccountabilityAgency true true false true true = false := by decide
example : enforcementAccountabilityAgency true true true false true = false := by decide
example : enforcementAccountabilityAgency true true true true false = false := by decide
```

</details>

### [重庆市见义勇为人员奖励和保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61)

索引公布日 2021-03-31，施行日 2021-07-01。

> 第二十二条　符合住房保障条件的城市见义勇为人员家庭，优先纳入住房保障，优先配租、配售保障性住房或者发放住房租赁补贴。符合农村危房改造条件的见义勇为人员家庭给予优先安排。

[第 22 条 · 城乡住房保障优先 · 查看 Lean 形式化](重庆市见义勇为人员奖励和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡住房保障优先。符合条件的见义勇为家庭在城市住房保障或农村危房改造中优先办理。 -/
def rescueHouseholdHousingPriority (recognizedGoodSamaritanHousehold qualifiesForApplicableHousingProgram priorityInApplicableHousingProgram : Bool) : Bool :=
  !(recognizedGoodSamaritanHousehold && qualifiesForApplicableHousingProgram) || (priorityInApplicableHousingProgram)
theorem rescueHouseholdHousingPriorityRequired (priorityInApplicableHousingProgram : Bool) :
    rescueHouseholdHousingPriority true true priorityInApplicableHousingProgram = true ↔ priorityInApplicableHousingProgram = true := by
  simp [rescueHouseholdHousingPriority]
example : rescueHouseholdHousingPriority true true true = true := by decide
example : rescueHouseholdHousingPriority true true false = false := by decide
```

</details>

> 第三十三条　见义勇为人员实施紧急救助造成受助人损害的，依法不承担民事责任。

[第 33 条 · 民事责任豁免的条件 · 查看 Lean 形式化](重庆市见义勇为人员奖励和保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民事责任豁免的条件。见义勇为实施紧急救助而造成受助人损害的，依法不承担该民事责任。 -/
def emergencyRescuerCivilImmunity (coveredGoodSamaritan performedEmergencyRescue harmWasToRescueRecipient causedByRescue : Bool) : Bool :=
  coveredGoodSamaritan && performedEmergencyRescue && harmWasToRescueRecipient && causedByRescue

theorem emergencyRescuerCivilImmunityIff (coveredGoodSamaritan performedEmergencyRescue harmWasToRescueRecipient causedByRescue : Bool) :
    emergencyRescuerCivilImmunity coveredGoodSamaritan performedEmergencyRescue harmWasToRescueRecipient causedByRescue = true ↔ coveredGoodSamaritan = true ∧ performedEmergencyRescue = true ∧ harmWasToRescueRecipient = true ∧ causedByRescue = true := by
  simp [emergencyRescuerCivilImmunity, Bool.and_eq_true, and_assoc]

example : emergencyRescuerCivilImmunity true true true true = true := by decide
example : emergencyRescuerCivilImmunity false true true true = false := by decide
example : emergencyRescuerCivilImmunity true false true true = false := by decide
example : emergencyRescuerCivilImmunity true true false true = false := by decide
example : emergencyRescuerCivilImmunity true true true false = false := by decide
```

</details>

> 第四十一条　见义勇为人员因故意犯罪被依法判处有期徒刑以上刑罚的，取消其相关待遇。

[第 41 条 · 取消相关待遇的条件 · 查看 Lean 形式化](重庆市见义勇为人员奖励和保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取消相关待遇的条件。见义勇为人员因故意犯罪被依法判处有期徒刑以上刑罚，取消相关待遇。 -/
def goodSamaritanBenefitRevocation (receivesRelevantBenefits intentionalCrime lawfullySentenced atLeastFixedTermImprisonment : Bool) : Bool :=
  receivesRelevantBenefits && intentionalCrime && lawfullySentenced && atLeastFixedTermImprisonment

theorem goodSamaritanBenefitRevocationIff (receivesRelevantBenefits intentionalCrime lawfullySentenced atLeastFixedTermImprisonment : Bool) :
    goodSamaritanBenefitRevocation receivesRelevantBenefits intentionalCrime lawfullySentenced atLeastFixedTermImprisonment = true ↔ receivesRelevantBenefits = true ∧ intentionalCrime = true ∧ lawfullySentenced = true ∧ atLeastFixedTermImprisonment = true := by
  simp [goodSamaritanBenefitRevocation, Bool.and_eq_true, and_assoc]

example : goodSamaritanBenefitRevocation true true true true = true := by decide
example : goodSamaritanBenefitRevocation false true true true = false := by decide
example : goodSamaritanBenefitRevocation true false true true = false := by decide
example : goodSamaritanBenefitRevocation true true false true = false := by decide
example : goodSamaritanBenefitRevocation true true true false = false := by decide
```

</details>

### [重庆市道路交通安全条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0)

索引公布日 2009-03-26。

> 第二十一条　滑轮车、手推车等机具不实行登记，只能在允许其通行的道路上行驶。

[第 21 条 · 通行与登记 · 查看 Lean 形式化](重庆市道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通行与登记。滑轮车、手推车等不实行登记，并限于允许通行的道路。 -/
def unregisteredDeviceRoadUse (coveredDevice noRegistrationApplied roadAllowsThisDevice : Bool) : Bool :=
  !(coveredDevice) || (noRegistrationApplied && roadAllowsThisDevice)
theorem unregisteredDeviceRoadUseRequired (noRegistrationApplied roadAllowsThisDevice : Bool) :
    unregisteredDeviceRoadUse true noRegistrationApplied roadAllowsThisDevice = true ↔ noRegistrationApplied = true ∧ roadAllowsThisDevice = true := by
  simp [unregisteredDeviceRoadUse, Bool.and_eq_true]
example : unregisteredDeviceRoadUse true true true = true := by decide
example : unregisteredDeviceRoadUse true false true = false := by decide
```

</details>

### [重庆市道路运输管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第六十八条　交通运输综合行政执法机构可以通过监控设施设备、汽车行驶记录仪、卫星定位系统等，收集证据，固定有关违法事实，依法对违法行为予以处理、处罚。

[第 68 条 · 交通执法的证据与处理程序 · 查看 Lean 形式化](重庆市道路运输管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通执法的证据与处理程序。综合执法机构可以依法利用所列资料收集固定证据并依法处理处罚。 -/
def roadTransportEnforcementProcedure (competentTransportAuthority evidenceLawfullyCollected factsDocumented lawfulHandlingOrPenalty : Bool) : Bool :=
  competentTransportAuthority && evidenceLawfullyCollected && factsDocumented && lawfulHandlingOrPenalty

theorem roadTransportEnforcementProcedureIff (competentTransportAuthority evidenceLawfullyCollected factsDocumented lawfulHandlingOrPenalty : Bool) :
    roadTransportEnforcementProcedure competentTransportAuthority evidenceLawfullyCollected factsDocumented lawfulHandlingOrPenalty = true ↔ competentTransportAuthority = true ∧ evidenceLawfullyCollected = true ∧ factsDocumented = true ∧ lawfulHandlingOrPenalty = true := by
  simp [roadTransportEnforcementProcedure, Bool.and_eq_true, and_assoc]

example : roadTransportEnforcementProcedure true true true true = true := by decide
example : roadTransportEnforcementProcedure false true true true = false := by decide
example : roadTransportEnforcementProcedure true false true true = false := by decide
example : roadTransportEnforcementProcedure true true false true = false := by decide
example : roadTransportEnforcementProcedure true true true false = false := by decide
```

</details>

### [重庆市遗体和人体器官捐献条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第二十七条　人体器官获取组织应当对获取的人体器官进行相应的检查，经检查不符合移植条件的人体器官，可以用于医学教学与科学研究，或者按照规定进行无害化处理。

[第 27 条 · 检查与后续使用或处理 · 查看 Lean 形式化](重庆市遗体和人体器官捐献条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查与后续使用或处理。获取组织须对获取器官进行适当检查；判定不符合移植条件的，可用于教学科研或依法无害化处理。只建模用途合规。 -/
inductive OrganDisposition where
  | teaching | research | lawfulHarmlessDisposal | transplantation | other
  deriving DecidableEq
def article27AlternativeOrganDisposition (checked failsTransplantCriteria : Bool)
    (disposition : OrganDisposition) : Bool :=
  checked && failsTransplantCriteria && (disposition == .teaching || disposition == .research ||
    disposition == .lawfulHarmlessDisposal)
theorem ineligibleOrganTeachingUseIff (checked failsTransplantCriteria : Bool) :
    article27AlternativeOrganDisposition checked failsTransplantCriteria .teaching = true ↔
    checked = true ∧ failsTransplantCriteria = true := by
  simp [article27AlternativeOrganDisposition, Bool.and_eq_true]
example : article27AlternativeOrganDisposition true true .research = true := by decide
example : article27AlternativeOrganDisposition true true .transplantation = false := by decide
```

</details>

> 第三十四条　患者申请人体器官移植手术，其配偶、直系血亲或者三代以内旁系血亲曾经捐献遗体器官的，在同等条件下优先排序。

[第 34 条 · 移植申请排序 · 查看 Lean 形式化](重庆市遗体和人体器官捐献条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移植申请排序。申请移植患者的配偶、直系血亲或三代以内旁系血亲有遗体器官捐献，且条件同等时优先排序。 -/
inductive TransplantRelative where
  | spouse | lineal | collateral (generations : Nat) | other
def transplantPriority (relative : TransplantRelative) (applied previousDeceasedDonation equalConditions : Bool) : Bool :=
  applied && previousDeceasedDonation && equalConditions && match relative with
  | .spouse | .lineal => true
  | .collateral generations => decide (generations ≤ 3)
  | .other => false
theorem thirdDegreeCollateralPriorityIff (generations : Nat) :
    transplantPriority (.collateral generations) true true true = true ↔ generations ≤ 3 := by
  simp [transplantPriority]
example : transplantPriority (.collateral 3) true true true = true := by decide
example : transplantPriority (.collateral 4) true true true = false := by decide
example : transplantPriority .spouse true true false = false := by decide
```

</details>

### [重庆市野生动物保护规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d)

索引公布日 2026-07-30，施行日 2026-11-01。

> 第十五条　禁止使用毒药、爆炸物、电击、激光或者电子诱捕装置以及猎套、猎夹、捕鸟网、地枪、排铳、枪支、弹弓、弓弩、电鱼器等工具进行猎捕，禁止使用夜间照明行猎、歼灭性围猎、捣毁巢穴、设置陷阱、火攻、烟熏、网捕或者利用无人驾驶航空器、无人船艇、水上漂浮物搭载热成像仪、夜视仪等设备空投、抛投物品等方法进行猎捕，但因物种保护、科学研究、安全生产或者种群调控等确需网捕、电子诱捕，或者使用无人驾驶航空器辅助猎捕以及植保作业等除外。
> 前款规定以外禁止使用的猎捕工具和方法，由区县（自治县）人民政府根据需要规定并公布。

[第 15 条 · 猎捕禁令及公告的行政范围节选 · 查看 Lean 形式化](重庆市野生动物保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 猎捕禁令及公告的行政范围节选。不展开捕猎技术，模型使用预先确认的明文禁止、法定例外及县级政府依法公布的补充禁令。 -/
def countyHuntingBanEstablished (countyGovernmentSpecified publiclyAnnounced : Bool) : Bool :=
  countyGovernmentSpecified && publiclyAnnounced
def huntingRuleBanned (listedProhibition statutoryException additionalProhibition : Bool) : Bool :=
  (listedProhibition && !statutoryException) || additionalProhibition
theorem additionalHuntingNoticeRequirements (countyGovernmentSpecified publiclyAnnounced : Bool) :
    countyHuntingBanEstablished countyGovernmentSpecified publiclyAnnounced = true ↔
    countyGovernmentSpecified = true ∧ publiclyAnnounced = true := by
  simp [countyHuntingBanEstablished, Bool.and_eq_true]
example : countyHuntingBanEstablished true false = false := by decide
example : huntingRuleBanned true false false = true := by decide
example : huntingRuleBanned true true false = false := by decide
```

</details>

### [重庆市长江防护林体系管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02)

索引公布日 2019-05-31，施行日 2019-05-31。

> 第三条　长江防护林体系建设，是指以长江为主线，以其流域水系为单元，通过恢复和增加森林植被，多林种、多树种合理配置，乔灌草并重，网带片点有机结合，建成以防护效益为主的生态公益型林业工程。

[第 3 条 · 建设定义 · 查看 Lean 形式化](重庆市长江防护林体系管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设定义。建设以长江为主线、流域水系为单元，恢复和增加森林植被，多林种多树种合理配置，乔灌草并重，网带片点有机结合，形成以防护效益为主的生态公益型林业工程。 -/
def yangtzeShelterbeltConstruction (yangtzeMainAxis watershedUnits restoresAndIncreasesVegetation diverseForestAndTreeTypes treesShrubsAndGrass combinedSpatialPatterns publicEcologicalForestry primaryProtectionBenefit : Bool) : Bool :=
  yangtzeMainAxis && watershedUnits && restoresAndIncreasesVegetation && diverseForestAndTreeTypes && treesShrubsAndGrass && combinedSpatialPatterns && publicEcologicalForestry && primaryProtectionBenefit

theorem yangtzeShelterbeltConstructionIff (yangtzeMainAxis watershedUnits restoresAndIncreasesVegetation diverseForestAndTreeTypes treesShrubsAndGrass combinedSpatialPatterns publicEcologicalForestry primaryProtectionBenefit : Bool) :
    yangtzeShelterbeltConstruction yangtzeMainAxis watershedUnits restoresAndIncreasesVegetation diverseForestAndTreeTypes treesShrubsAndGrass combinedSpatialPatterns publicEcologicalForestry primaryProtectionBenefit = true ↔ yangtzeMainAxis = true ∧ watershedUnits = true ∧ restoresAndIncreasesVegetation = true ∧ diverseForestAndTreeTypes = true ∧ treesShrubsAndGrass = true ∧ combinedSpatialPatterns = true ∧ publicEcologicalForestry = true ∧ primaryProtectionBenefit = true := by
  simp [yangtzeShelterbeltConstruction, Bool.and_eq_true, and_assoc]

example : yangtzeShelterbeltConstruction true true true true true true true true = true := by decide
example : yangtzeShelterbeltConstruction false true true true true true true true = false := by decide
example : yangtzeShelterbeltConstruction true false true true true true true true = false := by decide
example : yangtzeShelterbeltConstruction true true false true true true true true = false := by decide
example : yangtzeShelterbeltConstruction true true true false true true true true = false := by decide
example : yangtzeShelterbeltConstruction true true true true false true true true = false := by decide
example : yangtzeShelterbeltConstruction true true true true true false true true = false := by decide
example : yangtzeShelterbeltConstruction true true true true true true false true = false := by decide
example : yangtzeShelterbeltConstruction true true true true true true true false = false := by decide
```

</details>

> 第四条　长江防护林体系建设应当贯彻"共抓大保护、不搞大开发"方针，坚持生态优先、绿色发展，统一规划，因地制宜，因害设防，分类指导，实行山水林田湖草系统治理。

[第 4 条 · 建设方针 · 查看 Lean 形式化](重庆市长江防护林体系管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设方针。建设贯彻共抓大保护、不搞大开发，坚持生态优先和绿色发展，统一规划、因地制宜、因害设防、分类指导，实行山水林田湖草系统治理。 -/
def yangtzeShelterbeltPolicy (jointProtection avoidsLargeScaleDevelopment ecologicalPriority greenDevelopment unifiedPlanning adaptsToLocalConditions addressesLocalHazards classifiedGuidance integratedEcosystemGovernance : Bool) : Bool :=
  jointProtection && avoidsLargeScaleDevelopment && ecologicalPriority && greenDevelopment && unifiedPlanning && adaptsToLocalConditions && addressesLocalHazards && classifiedGuidance && integratedEcosystemGovernance

theorem yangtzeShelterbeltPolicyIff (jointProtection avoidsLargeScaleDevelopment ecologicalPriority greenDevelopment unifiedPlanning adaptsToLocalConditions addressesLocalHazards classifiedGuidance integratedEcosystemGovernance : Bool) :
    yangtzeShelterbeltPolicy jointProtection avoidsLargeScaleDevelopment ecologicalPriority greenDevelopment unifiedPlanning adaptsToLocalConditions addressesLocalHazards classifiedGuidance integratedEcosystemGovernance = true ↔ jointProtection = true ∧ avoidsLargeScaleDevelopment = true ∧ ecologicalPriority = true ∧ greenDevelopment = true ∧ unifiedPlanning = true ∧ adaptsToLocalConditions = true ∧ addressesLocalHazards = true ∧ classifiedGuidance = true ∧ integratedEcosystemGovernance = true := by
  simp [yangtzeShelterbeltPolicy, Bool.and_eq_true, and_assoc]

example : yangtzeShelterbeltPolicy true true true true true true true true true = true := by decide
example : yangtzeShelterbeltPolicy false true true true true true true true true = false := by decide
example : yangtzeShelterbeltPolicy true false true true true true true true true = false := by decide
example : yangtzeShelterbeltPolicy true true false true true true true true true = false := by decide
example : yangtzeShelterbeltPolicy true true true false true true true true true = false := by decide
example : yangtzeShelterbeltPolicy true true true true false true true true true = false := by decide
example : yangtzeShelterbeltPolicy true true true true true false true true true = false := by decide
example : yangtzeShelterbeltPolicy true true true true true true false true true = false := by decide
example : yangtzeShelterbeltPolicy true true true true true true true false true = false := by decide
example : yangtzeShelterbeltPolicy true true true true true true true true false = false := by decide
```

</details>

> 第十二条　长江防护林体系建设包括人工造林、飞机播种造林、封山育林和低产低效林改造。

[第 12 条 · 建设类型 · 查看 Lean 形式化](重庆市长江防护林体系管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设类型。建设包括人工造林、飞机播种造林、封山育林和低产低效林改造。 -/
inductive ShelterbeltActivity where
  | planting | aerialSeeding | closedHillsideRegeneration | improveLowYieldLowEfficiencyForest | other
  deriving DecidableEq

def listedConstructionType : ShelterbeltActivity → Bool
  | .planting | .aerialSeeding | .closedHillsideRegeneration | .improveLowYieldLowEfficiencyForest => true
  | .other => false

theorem listedConstructionTypeIff (activity : ShelterbeltActivity) :
    listedConstructionType activity = true ↔ activity ≠ .other := by
  cases activity <;> decide

example : listedConstructionType .closedHillsideRegeneration = true := by decide
example : listedConstructionType .other = false := by decide
```

</details>

> 第十四条　长江防护林体系建设以区县（自治县）为单位负责实施，以乡镇为单位实行项目负责人、技术负责人和施工负责人责任制，保证建设进度和质量。

[第 14 条 · 建设责任 · 查看 Lean 形式化](重庆市长江防护林体系管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设责任。区县或自治县为单位负责实施，乡镇为单位落实项目、技术和施工负责人责任制，保证进度和质量。 -/
def constructionResponsibilities (countyLevelImplementation townshipProjectResponsibility townshipTechnicalResponsibility townshipWorksResponsibility scheduleEnsured qualityEnsured : Bool) : Bool :=
  countyLevelImplementation && townshipProjectResponsibility && townshipTechnicalResponsibility && townshipWorksResponsibility && scheduleEnsured && qualityEnsured

theorem constructionResponsibilitiesIff (countyLevelImplementation townshipProjectResponsibility townshipTechnicalResponsibility townshipWorksResponsibility scheduleEnsured qualityEnsured : Bool) :
    constructionResponsibilities countyLevelImplementation townshipProjectResponsibility townshipTechnicalResponsibility townshipWorksResponsibility scheduleEnsured qualityEnsured = true ↔ countyLevelImplementation = true ∧ townshipProjectResponsibility = true ∧ townshipTechnicalResponsibility = true ∧ townshipWorksResponsibility = true ∧ scheduleEnsured = true ∧ qualityEnsured = true := by
  simp [constructionResponsibilities, Bool.and_eq_true, and_assoc]

example : constructionResponsibilities true true true true true true = true := by decide
example : constructionResponsibilities false true true true true true = false := by decide
example : constructionResponsibilities true false true true true true = false := by decide
example : constructionResponsibilities true true false true true true = false := by decide
example : constructionResponsibilities true true true false true true = false := by decide
example : constructionResponsibilities true true true true false true = false := by decide
example : constructionResponsibilities true true true true true false = false := by decide
```

</details>

> 第二十一条　长江防护林体系建设实行国家投资和群众投资、投劳相结合，鼓励社会团体、经济组织和民间筹资营造长江防护林。

[第 21 条 · 投入安排 · 查看 Lean 形式化](重庆市长江防护林体系管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投入安排。国家投资与群众投资、投劳相结合，并鼓励社会团体、经济组织和民间筹资造林。 -/
def constructionSupport (combinedStateAndPublicInvestmentAndLabor encouragesSocialGroupFunding encouragesEnterpriseFunding encouragesPrivateFunding : Bool) : Bool :=
  combinedStateAndPublicInvestmentAndLabor && encouragesSocialGroupFunding && encouragesEnterpriseFunding && encouragesPrivateFunding

theorem constructionSupportIff (combinedStateAndPublicInvestmentAndLabor encouragesSocialGroupFunding encouragesEnterpriseFunding encouragesPrivateFunding : Bool) :
    constructionSupport combinedStateAndPublicInvestmentAndLabor encouragesSocialGroupFunding encouragesEnterpriseFunding encouragesPrivateFunding = true ↔ combinedStateAndPublicInvestmentAndLabor = true ∧ encouragesSocialGroupFunding = true ∧ encouragesEnterpriseFunding = true ∧ encouragesPrivateFunding = true := by
  simp [constructionSupport, Bool.and_eq_true, and_assoc]

example : constructionSupport true true true true = true := by decide
example : constructionSupport false true true true = false := by decide
example : constructionSupport true false true true = false := by decide
example : constructionSupport true true false true = false := by decide
example : constructionSupport true true true false = false := by decide
```

</details>

> 第二十二条　地方各级人民政府根据长江防护林体系建设的需要，每年通过预算安排相应资金，用于长江防护林的营造、抚育、保护和管理。
> 地方各级人民政府应用好国家和上级人民政府的扶持资金。

[第 22 条 · 资金安排 · 查看 Lean 形式化](重庆市长江防护林体系管理条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资金安排。地方各级政府依建设需要每年安排预算用于营造、抚育、保护和管理，并用好国家和上级政府扶持资金。 -/
def shelterbeltBudget (localLevelsCovered annualNeedsBasedBudget supportsEstablishment supportsTending supportsProtection supportsManagement properUseOfSupportFunding : Bool) : Bool :=
  localLevelsCovered && annualNeedsBasedBudget && supportsEstablishment && supportsTending && supportsProtection && supportsManagement && properUseOfSupportFunding

theorem shelterbeltBudgetIff (localLevelsCovered annualNeedsBasedBudget supportsEstablishment supportsTending supportsProtection supportsManagement properUseOfSupportFunding : Bool) :
    shelterbeltBudget localLevelsCovered annualNeedsBasedBudget supportsEstablishment supportsTending supportsProtection supportsManagement properUseOfSupportFunding = true ↔ localLevelsCovered = true ∧ annualNeedsBasedBudget = true ∧ supportsEstablishment = true ∧ supportsTending = true ∧ supportsProtection = true ∧ supportsManagement = true ∧ properUseOfSupportFunding = true := by
  simp [shelterbeltBudget, Bool.and_eq_true, and_assoc]

example : shelterbeltBudget true true true true true true true = true := by decide
example : shelterbeltBudget false true true true true true true = false := by decide
example : shelterbeltBudget true false true true true true true = false := by decide
example : shelterbeltBudget true true false true true true true = false := by decide
example : shelterbeltBudget true true true false true true true = false := by decide
example : shelterbeltBudget true true true true false true true = false := by decide
example : shelterbeltBudget true true true true true false true = false := by decide
example : shelterbeltBudget true true true true true true false = false := by decide
```

</details>

> 第三十六条　在不影响长江防护林功能的前提下，鼓励开展林下种植业，养殖业和森林旅游业等多种经营活动。

[第 36 条 · 经营鼓励 · 查看 Lean 形式化](重庆市长江防护林体系管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营鼓励。林下种植业、养殖业和森林旅游业等多种经营活动在不影响防护林功能的前提下受到鼓励。 -/
inductive ListedForestOperation where
  | underForestPlanting | animalRaising | forestTourism | unspecified
  deriving DecidableEq

def listedOperationEncouraged (activity : ListedForestOperation) (impairsProtection : Bool) : Bool :=
  (activity != .unspecified) && !impairsProtection

theorem listedOperationEncouragedIff (activity : ListedForestOperation) (impairsProtection : Bool) :
    listedOperationEncouraged activity impairsProtection = true ↔
    activity ≠ .unspecified ∧ impairsProtection = false := by
  cases activity <;> cases impairsProtection <;> decide

example : listedOperationEncouraged .forestTourism false = true := by decide
example : listedOperationEncouraged .forestTourism true = false := by decide
```

</details>

> 第四十三条　本条例所界定数量有以上、以下的，均含本数。

[第 43 条 · 数量边界 · 查看 Lean 形式化](重庆市长江防护林体系管理条例.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数量边界。以上、以下均含本数。 -/
def meetsCountBound (isLower : Bool) (value bound : Nat) : Bool :=
  if isLower then decide (bound ≤ value) else decide (value ≤ bound)

theorem inclusiveCountBoundary (bound : Nat) :
    meetsCountBound true bound bound = true ∧ meetsCountBound false bound bound = true := by
  simp [meetsCountBound]

example : meetsCountBound true 5 5 = true := by decide
example : meetsCountBound true 4 5 = false := by decide
example : meetsCountBound false 6 5 = false := by decide
```

</details>

### [重庆市防震减灾条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6)

索引公布日 2010-10-12，施行日 2011-01-01。

> 第五条　市、区县（自治县）人民政府地震工作主管部门和发展改革、财政、城乡建设、交通、公安、民政、国土、规划、水利、教育、卫生等部门，按照职责分工，各负其责，密切配合，共同做好防震减灾工作。

[第 5 条 · 防震减灾部门协作 · 查看 Lean 形式化](重庆市防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防震减灾部门协作。市区县地震主管部门及相关部门依分工担责、密切配合。 -/
def earthquakeInteragencyResponsibilities (cityAndCountyCovered earthquakeAuthorityParticipates relatedDepartmentsParticipate actsWithinAssignedDuties coordinatesClosely : Bool) : Bool :=
  cityAndCountyCovered && earthquakeAuthorityParticipates && relatedDepartmentsParticipate && actsWithinAssignedDuties && coordinatesClosely

theorem earthquakeInteragencyResponsibilitiesIff (cityAndCountyCovered earthquakeAuthorityParticipates relatedDepartmentsParticipate actsWithinAssignedDuties coordinatesClosely : Bool) :
    earthquakeInteragencyResponsibilities cityAndCountyCovered earthquakeAuthorityParticipates relatedDepartmentsParticipate actsWithinAssignedDuties coordinatesClosely = true ↔ cityAndCountyCovered = true ∧ earthquakeAuthorityParticipates = true ∧ relatedDepartmentsParticipate = true ∧ actsWithinAssignedDuties = true ∧ coordinatesClosely = true := by
  simp [earthquakeInteragencyResponsibilities, Bool.and_eq_true, and_assoc]

example : earthquakeInteragencyResponsibilities true true true true true = true := by decide
example : earthquakeInteragencyResponsibilities false true true true true = false := by decide
example : earthquakeInteragencyResponsibilities true false true true true = false := by decide
example : earthquakeInteragencyResponsibilities true true false true true = false := by decide
example : earthquakeInteragencyResponsibilities true true true false true = false := by decide
example : earthquakeInteragencyResponsibilities true true true true false = false := by decide
```

</details>

### [重庆市集体合同条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498)

索引公布日 2016-11-24。

> 第三十二条　变更或者协商解除集体合同，适用本条例订立集体合同的程序。

[第 32 条 · 集体合同程序适用 · 查看 Lean 形式化](重庆市集体合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体合同程序适用。变更或协商解除集体合同时适用订立程序。 -/
inductive CollectiveContractAction where
  | amendment | consensualTermination | other
  deriving DecidableEq
def requiresCollectiveContractFormationProcedure (action : CollectiveContractAction) : Bool := action != .other
theorem collectiveContractProcedureExtension (action : CollectiveContractAction) :
    requiresCollectiveContractFormationProcedure action = true ↔
    action = .amendment ∨ action = .consensualTermination := by
  cases action <;> decide
example : requiresCollectiveContractFormationProcedure .amendment = true := by decide
example : requiresCollectiveContractFormationProcedure .other = false := by decide
```

</details>

### [重庆市预防未成年人犯罪条例](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423)

索引公布日 2026-07-30，施行日 2026-09-01。

> 第十条　本市加强与周边地区预防未成年人犯罪工作的信息资源共享、交流合作，促进区域周边未成年人犯罪预防工作协同发展。

[第 10 条 · 周边协作 · 查看 Lean 形式化](重庆市预防未成年人犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 周边协作。与周边地区共享预防未成年人犯罪资源、交流合作以实现协同。 -/
def juvenilePreventionRegionalCooperation (nearbyRegions sharesInformation sharesResources exchangesAndCooperates promotesCoordinatedPrevention : Bool) : Bool :=
  nearbyRegions && sharesInformation && sharesResources && exchangesAndCooperates && promotesCoordinatedPrevention

theorem juvenilePreventionRegionalCooperationIff (nearbyRegions sharesInformation sharesResources exchangesAndCooperates promotesCoordinatedPrevention : Bool) :
    juvenilePreventionRegionalCooperation nearbyRegions sharesInformation sharesResources exchangesAndCooperates promotesCoordinatedPrevention = true ↔ nearbyRegions = true ∧ sharesInformation = true ∧ sharesResources = true ∧ exchangesAndCooperates = true ∧ promotesCoordinatedPrevention = true := by
  simp [juvenilePreventionRegionalCooperation, Bool.and_eq_true, and_assoc]

example : juvenilePreventionRegionalCooperation true true true true true = true := by decide
example : juvenilePreventionRegionalCooperation false true true true true = false := by decide
example : juvenilePreventionRegionalCooperation true false true true true = false := by decide
example : juvenilePreventionRegionalCooperation true true false true true = false := by decide
example : juvenilePreventionRegionalCooperation true true true false true = false := by decide
example : juvenilePreventionRegionalCooperation true true true true false = false := by decide
```

</details>

### [重庆市风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a)

索引公布日 2022-09-28，施行日 2022-11-01。

> 第四十五条　本条例所称的以下术语具体含义如下：
> （一）风景名胜区：指具有观赏、文化或者科学价值，自然景观、人文景观比较集中，环境优美，可供人们游览或者进行科学、文化活动的区域。
> （二）风景名胜资源：指在大自然演绎或人为活动中产生的，具有审美或欣赏价值的，可作为风景游览利用、科学研究或科普教育的自然资源与人文资源的总称。其中自然资源包括水资源、地质资源、气象资源、动物资源、植物资源等，人文资源包括文学艺术、民风民俗、宗教文化、文物、遗址遗迹、景观建筑等资源。
> （三）景区：指根据景源类型、景观特征或游赏需求而划分的一定用地范围，包含有较多景物、景点或若干景群，形成相对独立的分区特征的区域。
> （四）核心景区：指风景名胜区范围内自然景物、人文景物最集中的、最具观赏价值、最需要严格保护的区域。

[第 45 条 · 景区术语 · 查看 Lean 形式化](重庆市风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区术语。对法定风景名胜区、风景名胜资源、景区及核心景区分别核对条件。 -/
def scenicArea (scenicCulturalOrScientificValue concentratedLandscapes attractive tourOrStudyAvailable : Bool) : Bool :=
  scenicCulturalOrScientificValue && concentratedLandscapes && attractive && tourOrStudyAvailable
def scenicResource (naturalOrCultural aestheticallyValuable usefulForToursResearchOrEducation : Bool) : Bool :=
  naturalOrCultural && aestheticallyValuable && usefulForToursResearchOrEducation
def scenicDistrict (designatedBySourceFeaturesOrVisitorNeed clusteredSites distinctDistrict : Bool) : Bool :=
  designatedBySourceFeaturesOrVisitorNeed && clusteredSites && distinctDistrict
def scenicCore (insideScenicArea highestConcentration highestScenicValue strictestProtectionNeeded : Bool) : Bool :=
  insideScenicArea && highestConcentration && highestScenicValue && strictestProtectionNeeded
theorem scenicCoreDefinitionIff (insideScenicArea highestConcentration highestScenicValue strictestProtectionNeeded : Bool) :
    scenicCore insideScenicArea highestConcentration highestScenicValue strictestProtectionNeeded = true ↔
    insideScenicArea = true ∧ highestConcentration = true ∧ highestScenicValue = true ∧ strictestProtectionNeeded = true := by
  simp [scenicCore, Bool.and_eq_true, and_assoc]
example : scenicCore true true true true = true := by decide
example : scenicCore false true true true = false := by decide
```

</details>

### [重庆市食品生产加工小作坊和食品摊贩管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37)

索引公布日 2016-11-24，施行日 2017-05-01。

> 第二十二条　食品小作坊在其生产经营场所销售其生产加工的食品，不需要取得食品经营许可。

[第 22 条 · 经营许可豁免的适用条件 · 查看 Lean 形式化](重庆市食品生产加工小作坊和食品摊贩管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可豁免的适用条件。食品小作坊在其生产经营场所出售自产加工食品时无需食品经营许可。 -/
def smallWorkshopFoodLicenseExemption (smallFoodWorkshop ownProductionAndBusinessLocation foodProcessedByWorkshop : Bool) : Bool :=
  smallFoodWorkshop && ownProductionAndBusinessLocation && foodProcessedByWorkshop

theorem smallWorkshopFoodLicenseExemptionIff (smallFoodWorkshop ownProductionAndBusinessLocation foodProcessedByWorkshop : Bool) :
    smallWorkshopFoodLicenseExemption smallFoodWorkshop ownProductionAndBusinessLocation foodProcessedByWorkshop = true ↔ smallFoodWorkshop = true ∧ ownProductionAndBusinessLocation = true ∧ foodProcessedByWorkshop = true := by
  simp [smallWorkshopFoodLicenseExemption, Bool.and_eq_true, and_assoc]

example : smallWorkshopFoodLicenseExemption true true true = true := by decide
example : smallWorkshopFoodLicenseExemption false true true = false := by decide
example : smallWorkshopFoodLicenseExemption true false true = false := by decide
example : smallWorkshopFoodLicenseExemption true true false = false := by decide
```

</details>

> 第五十八条　食品小作坊、食品摊贩已经履行本条例规定的进货查验等义务，有充分证据证明其不知道所采购的食品不符合食品安全标准，并能如实说明其进货来源的，可以免予处罚，但应当依法没收其不符合食品安全标准的食品。

[第 58 条 · 处罚裁量及食品没收 · 查看 Lean 形式化](重庆市食品生产加工小作坊和食品摊贩管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚裁量及食品没收。小作坊、摊贩已依法查验，并充分证明不知不合格且如实说明来源时可免处罚；不合格食品仍须没收。 -/
def foodPenaltyMitigation (coveredOperator noncompliantFood fulfilledPurchaseChecks sufficientProofOfIgnorance
    truthfullyIdentifiesSource : Bool) : Bool × Bool :=
  (coveredOperator && noncompliantFood && fulfilledPurchaseChecks && sufficientProofOfIgnorance &&
    truthfullyIdentifiesSource, coveredOperator && noncompliantFood)
theorem foodForfeiturePersistsDespiteMitigation (fulfilledPurchaseChecks sufficientProofOfIgnorance
    truthfullyIdentifiesSource : Bool) :
    (foodPenaltyMitigation true true fulfilledPurchaseChecks sufficientProofOfIgnorance truthfullyIdentifiesSource).2 = true := by rfl
example : foodPenaltyMitigation true true true true true = (true, true) := by decide
example : foodPenaltyMitigation true true true false true = (false, true) := by decide
```

</details>

### [重庆市高等级公路管线工程建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff)

索引公布日 2010-07-30。

> 第五条　市和区县（自治县）人民政府制定国民经济和社会发展计划，应当根据城市规划，合理安排有关管线工程和高等级公路的同步建设。
> 因使用单位的原因不能与高等级公路同步建设的管线工程，可由高等级公路建设单位与有关使用单位签订委托建设协议后筹资预建，予以有偿出租或者转让。
> 在已经预建有管线通道的同一走向上，规划管理部门不得审批同步管线工程项目。

[第 5 条 · 管线预建和同走向审批限制 · 查看 Lean 形式化](重庆市高等级公路管线工程建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管线预建和同走向审批限制。因使用单位原因不能同步建设的，可以在签订委托建设协议后筹资预建；同一走向已有预建通道的，不得审批同步项目。 -/
def article5CanPrebuild (userCausedDelay agreementSigned : Bool) : Bool :=
  userCausedDelay && agreementSigned

def article5ApprovalBarred (synchronous existingPrebuiltChannel sameAlignment : Bool) : Bool :=
  synchronous && existingPrebuiltChannel && sameAlignment

theorem prebuiltSameAlignmentBarsSynchronousApproval :
    article5ApprovalBarred true true true = true := by decide

example : article5ApprovalBarred true true false = false := by decide
example : article5CanPrebuild true true = true := by decide
example : article5CanPrebuild true false = false := by decide
```

</details>

> 第八条　与高等级公路同步建设的管线工程，其土建工程项目，由管线建设单位委托高等级公路建设单位统一设计；也可由管线建设单位自行设计，但应当与高等级公路工程设计协调一致，有关的技术设计资料，由高速公路建设单位审核确认。
> 各种管线土建工程作为高等级公路工程的组成部分，应当纳入高等级公路工程统一组织招标、施工监理。

[第 8 条 · 同步建设管线土建工程 · 查看 Lean 形式化](重庆市高等级公路管线工程建设管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同步建设管线土建工程。管线土建工程可以委托统一设计或者在满足协调和审核要求时自行设计，两种方式均须纳入统一招标及施工监理。 -/
def article8MeetsRequirements
    (delegatedDesign coordinated reviewed unifiedTender unifiedSupervision : Bool) : Bool :=
  (delegatedDesign || (coordinated && reviewed)) && unifiedTender && unifiedSupervision

theorem selfDesignWithoutReviewFails (coordinated : Bool) :
    article8MeetsRequirements false coordinated false true true = false := by
  simp [article8MeetsRequirements]

example : article8MeetsRequirements false true true true true = true := by decide
example : article8MeetsRequirements true false false true false = false := by decide
```

</details>

> 第十条　对未报管线建设计划不能安排与高等级公路同步建设的管线工程，不得在高等级公路用地范围内建设。

[第 10 条 · 未报建设计划的非同步管线 · 查看 Lean 形式化](重庆市高等级公路管线工程建设管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未报建设计划的非同步管线。因未报管线建设计划而无法安排同步建设的工程，不得在高等级公路用地范围内建设。 -/
def article10ConstructionBarred
    (unscheduledDueToUnreportedPlan withinHighwayLand : Bool) : Bool :=
  unscheduledDueToUnreportedPlan && withinHighwayLand

theorem barDependsOnHighwayLand (withinHighwayLand : Bool) :
    article10ConstructionBarred true withinHighwayLand = withinHighwayLand := rfl

example : article10ConstructionBarred true true = true := by decide
example : article10ConstructionBarred true false = false := by decide
example : article10ConstructionBarred false true = false := by decide
```

</details>

> 第十二条　在已竣工的高等级公路两侧规划控制红线范围内建设地下管线工程的，按以下规定办理：
> （一）涉及公路用地范围内的，向市公路主管部门申报，并报经市人民政府批准；
> （二）不涉及公路用地范围内的，由市规划管理部门征得市公路主管部门同意后批准；
> 只需横跨高速公路用地范围的，经市公路主管部门同意后，由市规划管理部门批准。

[第 12 条 · 竣工公路规划红线内地下管线审批 · 查看 Lean 形式化](重庆市高等级公路管线工程建设管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工公路规划红线内地下管线审批。涉及公路用地的通常走市公路主管部门申报及市政府批准路径，不涉及用地或仅横跨高速公路用地的走市公路主管部门同意及市规划管理部门批准路径。 -/
def article12ApprovalComplete
    (highwayLand mereExpresswayCrossing highwayFiling governmentApproval
      highwayConsent planningApproval : Bool) : Bool :=
  if mereExpresswayCrossing || !highwayLand then highwayConsent && planningApproval
  else highwayFiling && governmentApproval

theorem mereCrossingUsesPlanningApproval (highwayFiling governmentApproval : Bool) :
    article12ApprovalComplete true true highwayFiling governmentApproval true true = true := rfl

example : article12ApprovalComplete true false true true false false = true := by decide
example : article12ApprovalComplete true false false false true true = false := by decide
example : article12ApprovalComplete false false false false true true = true := by decide
```

</details>

> 第十四条　对涉及已竣工高等级公路用地范围内的管线工程，管线建设单位必须于工程施工前向市公路主管部门办理以下手续：
> （一）就开挖工程与复原工程所需的时间及其他有关事项与公路路政管理机构达成书面协议，并缴纳路产损失赔偿费；
> （二）持路政管理机构出具的路产损失赔偿费证明。向市公路主管部门申请核发公路开挖许可证；
> （三）在管线工程放线后，由市公路主管部门会同市规划管理部门共同验线后才能施工。

[第 14 条 · 竣工高等级公路用地内管线开工手续 · 查看 Lean 形式化](重庆市高等级公路管线工程建设管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工高等级公路用地内管线开工手续。涉及已竣工高等级公路用地的工程须有书面协议，缴纳路产损失赔偿费，持缴费证明申请开挖许可证，并在放线后经两个市级部门共同验线后方可施工。 -/
def article14PreconstructionRequirements
    (writtenAgreement compensationPaid permitAppliedWithProof jointCheckAfterSettingOut : Bool) :
    Bool :=
  writtenAgreement && compensationPaid && permitAppliedWithProof && jointCheckAfterSettingOut

theorem jointLineCheckRequiredBeforeConstruction :
    article14PreconstructionRequirements true true true false = false := by decide

example : article14PreconstructionRequirements true true true true = true := by decide
example : article14PreconstructionRequirements true false true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [中国（重庆）自由贸易试验区条例](原文/中国（重庆）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887) | 56 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 分项义务](条文补录301.lean#L14) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 分句条件义务](条文补录601.lean#L14) · [第 11 条 · 分句条件义务](条文补录601.lean#L27) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 13 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 15 条 · 推进职责核对](条文补录2801.lean#L13) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [18](中国（重庆）自由贸易试验区条例.lean#L64) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [21](中国（重庆）自由贸易试验区条例.lean#L78) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 24 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 27 条 · 并列原则分项复核](条文补录5901.lean#L11) · [28](中国（重庆）自由贸易试验区条例.lean#L11) · [第 29 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 30 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 31 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 32 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 34 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 36 条 · 支持事项](条文补录1501.lean#L26) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 39 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 40 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L38) · [45](中国（重庆）自由贸易试验区条例.lean#L36) · [第 46 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 47 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L49) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 50 条 · 清单义务适用](条文补录2001.lean#L13) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 52 条 · 清单义务适用](条文补录2001.lean#L27) · [第 53 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 54 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 55 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 56 条 · 何时开始施行](条文补录001.lean#L14) |
| [重庆市专业技术人员继续教育条例](原文/重庆市专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 并列原则核对](条文补录1401.lean#L26) · [6](重庆市专业技术人员继续教育条例.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [10](重庆市专业技术人员继续教育条例.lean#L26) · [第 11 条 · 直接负责事项](条文补录801.lean#L26) · [12](重庆市专业技术人员继续教育条例.lean#L42) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 15 条 · 各级职责](条文补录701.lean#L14) · [16](重庆市专业技术人员继续教育条例.lean#L54) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 责令事项核对](条文补录2601.lean#L12) · [第 19 条 · 责任承担和处理环节的核对](条文补录32301.lean#L8) · [第 20 条 · 何时开始施行](条文补录14202.lean#L14) |
| [重庆市中医药条例](原文/重庆市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29) | 62 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L54) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 8 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 9 条 · 条件义务](条文补录401.lean#L41) · [第 10 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 12 条 · 并列四项任务](条文补录1101.lean#L78) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 14 条 · 并列两项任务](条文补录1101.lean#L91) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 17 条 · 义务](行为规范001.lean#L58) · [第 18 条 · 义务](行为规范001.lean#L62) · [第 19 条 · 期限余量](数值规则.lean#L24) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 普遍禁止](条文补录701.lean#L40) · [第 22 条 · 鼓励事项](条文补录1501.lean#L68) · [第 23 条 · 数量下限](条文补录101.lean#L27) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L66) · [第 27 条 · 并列五项任务](条文补录1101.lean#L104) · [第 28 条 · 条件义务](条文补录401.lean#L54) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 31 条 · 义务](行为规范001.lean#L70) · [第 32 条 · 分句条件义务](条文补录601.lean#L40) · [第 33 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 34 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 35 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 37 条 · 办理程度核对](条文补录2501.lean#L26) · [第 38 条 · 会同办理](条文补录1201.lean#L26) · [第 39 条 · 加强工作](条文补录1701.lean#L38) · [第 40 条 · 义务](行为规范001.lean#L74) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [42](重庆市中医药条例.lean#L11) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 44 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 45 条 · 义务](行为规范001.lean#L78) · [第 46 条 · 并列义务](条文补录401.lean#L67) · [第 47 条 · 并列两项任务](条文补录1101.lean#L117) · [第 48 条 · 条件许可行为](条文补录901.lean#L38) · [第 49 条 · 鼓励事项](条文补录1501.lean#L82) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L25) · [51](重庆市中医药条例.lean#L30) · [第 52 条 · 义务](行为规范001.lean#L82) · [第 53 条 · 义务](行为规范001.lean#L86) · [第 54 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 55 条 · 会同办理](条文补录1201.lean#L39) · [第 56 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 57 条 · 罚款区间](条文补录001.lean#L55) · [第 58 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 59 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 61 条 · 法律法规转致](条文补录1001.lean#L52) · [第 62 条 · 何时开始施行](条文补录14401.lean#L14) |
| [重庆市乡村振兴促进条例](原文/重庆市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 4 条 · 各级职责](条文补录701.lean#L66) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L38) · [6](重庆市乡村振兴促进条例.lean#L75) · [第 7 条 · 各级职责](条文补录701.lean#L79) · [第 8 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 9 条 · 并列四项任务](条文补录1101.lean#L286) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 11 条 · 各级职责](条文补录701.lean#L92) · [第 12 条 · 各级职责](条文补录701.lean#L105) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 14 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 15 条 · 加强工作](条文补录1701.lean#L77) · [第 16 条 · 加强工作](条文补录1701.lean#L90) · [17](重庆市乡村振兴促进条例.lean#L11) · [第 18 条 · 各级职责](条文补录701.lean#L118) · [第 19 条 · 各级职责](条文补录701.lean#L131) · [第 20 条 · 并列五项任务](条文补录1101.lean#L299) · [第 21 条 · 并列三项任务](条文补录1101.lean#L312) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 23 条 · 各级职责](条文补录701.lean#L144) · [第 24 条 · 并列三项任务](条文补录1101.lean#L325) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 26 条 · 主体许可行为](条文补录901.lean#L64) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 28 条 · 并列两项任务](条文补录1101.lean#L338) · [第 29 条 · 推进职责核对](条文补录2801.lean#L91) · [第 30 条 · 各级职责](条文补录701.lean#L157) · [第 31 条 · 各级职责](条文补录701.lean#L170) · [第 32 条 · 加强工作](条文补录1701.lean#L103) · [第 33 条 · 各级职责](条文补录701.lean#L183) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 35 条 · 各级职责](条文补录701.lean#L196) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 37 条 · 各级职责](条文补录701.lean#L209) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L139) · [第 40 条 · 各级职责](条文补录701.lean#L222) · [第 41 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 42 条 · 各级职责](条文补录701.lean#L235) · [第 43 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 44 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 46 条 · 各级职责](条文补录701.lean#L248) · [第 47 条 · 并列两项任务](条文补录1101.lean#L351) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 50 条 · 并列四项任务](条文补录1101.lean#L364) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 52 条 · 各级职责](条文补录701.lean#L261) · [第 53 条 · 支持事项](条文补录1501.lean#L152) · [第 54 条 · 各级职责](条文补录701.lean#L274) · [第 55 条 · 各级职责](条文补录701.lean#L287) · [第 56 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 57 条 · 各级职责](条文补录701.lean#L300) · [第 58 条 · 并列三项任务](条文补录1101.lean#L377) · [第 59 条 · 并列五项任务](条文补录1101.lean#L390) · [第 60 条 · 并列三项任务](条文补录1101.lean#L403) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [62](重庆市乡村振兴促进条例.lean#L28) · [63](重庆市乡村振兴促进条例.lean#L49) · [第 64 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 65 条 · 逐年办理](条文补录1201.lean#L65) · [第 66 条 · 健全或完善事项](条文补录1601.lean#L298) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 68 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 69 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 70 条 · 何时开始施行](条文补录14202.lean#L42) |
| [重庆市乡镇人民代表大会工作条例](原文/重庆市乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379) | 52 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L12) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 4 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 5 条 · 地方会议名义任期](条文补录18601.lean#L9) · [第 6 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 7 条 · 清单职权适用](条文补录2001.lean#L41) · [8](重庆市乡镇人民代表大会工作条例.lean#L11) · [第 9 条 · 乡镇首会两个月期限](条文补录29401.lean#L8) · [第 10 条 · 比例下限](条文补录101.lean#L51) · [第 11 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 13 条 · 条件许可行为](条文补录901.lean#L77) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 16 条 · 数量上限](条文补录101.lean#L64) · [第 17 条 · 过半数](条文补录101.lean#L76) · [第 18 条 · 分句条件义务](条文补录601.lean#L183) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 21 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [22](重庆市乡镇人民代表大会工作条例.lean#L32) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [24](重庆市乡镇人民代表大会工作条例.lean#L57) · [第 25 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 26 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 27 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 28 条 · 决定审批主体](条文补录2201.lean#L25) · [第 29 条 · 活动期间的办理记录](条文补录13601.lean#L10) · [第 30 条 · 数量上限](条文补录101.lean#L89) · [第 31 条 · 清单职责适用](条文补录2001.lean#L55) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L39) · [34](重庆市乡镇人民代表大会工作条例.lean#L82) · [第 35 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 36 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 37 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 38 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 39 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 40 条 · 并列两项任务](条文补录1101.lean#L416) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 42 条 · 特定发言或表决不受追究](条文补录23201.lean#L29) · [第 43 条 · 主体许可行为](条文补录901.lean#L90) · [44](重庆市乡镇人民代表大会工作条例.lean#L113) · [第 45 条 · 条件权利行使](条文补录901.lean#L103) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 47 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 49 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 50 条 · 过半数](条文补录101.lean#L102) · [第 51 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 52 条 · 何时开始施行](条文补录14202.lean#L56) |
| [重庆市人口与计划生育条例](原文/重庆市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L127) · [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [第 4 条 · 协助职责核对](条文补录2801.lean#L104) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L241) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 9 条 · 并列义务](条文补录401.lean#L171) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 直接负责事项](条文补录801.lean#L116) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 14 条 · 并列义务](条文补录401.lean#L184) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 16 条 · 并列两项任务](条文补录1101.lean#L468) · [17](重庆市人口与计划生育条例.lean#L75) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 20 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 22 条 · 义务](行为规范001.lean#L245) · [第 23 条 · 阶段义务](条文补录501.lean#L41) · [第 24 条 · 条件义务](条文补录401.lean#L197) · [第 25 条 · 日数余量](条文补录001.lean#L351) · [第 26 条 · 推进职责核对](条文补录2801.lean#L117) · [27](重庆市人口与计划生育条例.lean#L94) · [28](重庆市人口与计划生育条例.lean#L11) · [29](重庆市人口与计划生育条例.lean#L44) · [第 30 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 33 条 · 义务](行为规范001.lean#L249) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 36 条 · 明示办理机关与程序步骤](条文补录29201.lean#L8) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 38 条 · 罚款区间](条文补录001.lean#L367) · [第 39 条 · 罚款区间](数值规则.lean#L95) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 43 条 · 条件许可行为](条文补录901.lean#L142) · [第 44 条 · 何时开始施行](条文补录14202.lean#L98) |
| [重庆市人民代表大会代表议案工作条例](原文/重庆市人民代表大会代表议案工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [3](重庆市人民代表大会代表议案工作条例.lean#L74) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 7 条 · 分句条件义务](条文补录601.lean#L326) · [第 8 条 · 并列行为核对](条文补录2301.lean#L54) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 10 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 11 条 · 过半数](条文补录101.lean#L174) · [12](重庆市人民代表大会代表议案工作条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L275) · [第 14 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 16 条 · 经指定机关办理的程序前提](条文补录29201.lean#L26) · [第 17 条 · 并列行为核对](条文补录2301.lean#L68) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [19](重庆市人民代表大会代表议案工作条例.lean#L39) · [第 20 条 · 期限余量](数值规则.lean#L123) · [第 21 条 · 工作日数余量](条文补录001.lean#L472) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 24 条 · 条件许可行为](条文补录901.lean#L194) · [第 25 条 · 期间履责分支核对](条文补录3701.lean#L40) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 27 条 · 加强工作](条文补录1701.lean#L155) · [第 28 条 · 并列行为核对](条文补录2301.lean#L82) · [第 29 条 · 公示公开要求](条文补录2401.lean#L37) · [第 30 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 31 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 32 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 33 条 · 何时开始施行](条文补录27401.lean#L28) |
| [重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定](原文/重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb4fd3ec0) | 7 | [1](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L11) · [2](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L26) · [3](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L41) · [4](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L56) · [5](重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定.lean#L76) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 7 条 · 何时开始施行](条文补录001.lean#L486) |
| [重庆市人民代表大会常务委员会讨论决定重大事项的规定](原文/重庆市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 3 条 · 报告报送要求](条文补录2401.lean#L50) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 7 条 · 许可条件与方式](条文补录2101.lean#L64) · [8](重庆市人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [9](重庆市人民代表大会常务委员会讨论决定重大事项的规定.lean#L31) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [11](重庆市人民代表大会常务委员会讨论决定重大事项的规定.lean#L48) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 13 条 · 及时办理](条文补录1201.lean#L130) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 17 条 · 何时开始施行](条文补录14202.lean#L112) |
| [重庆市人民代表大会常务委员会议事规则](原文/重庆市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [4](重庆市人民代表大会常务委员会议事规则.lean#L106) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 6 条 · 并列两项任务](条文补录1101.lean#L481) · [第 7 条 · 特定发言或表决不受追究](条文补录23201.lean#L50) · [第 8 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 9 条 · 制定编制主体](条文补录2201.lean#L64) · [第 10 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [12](重庆市人民代表大会常务委员会议事规则.lean#L11) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 主体许可行为](条文补录901.lean#L207) · [15](重庆市人民代表大会常务委员会议事规则.lean#L122) · [第 16 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 17 条 · 及时办理](条文补录1201.lean#L143) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L54) · [22](重庆市人民代表大会常务委员会议事规则.lean#L31) · [第 23 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 25 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 26 条 · 可选办理方式](条文补录3101.lean#L82) · [第 27 条 · 可选事项正反记录核对](条文补录9701.lean#L152) · [第 28 条 · 经指定机关办理的程序前提](条文补录29201.lean#L44) · [第 29 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [31](重庆市人民代表大会常务委员会议事规则.lean#L53) · [第 32 条 · 主体许可行为](条文补录901.lean#L220) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 34 条 · 条件许可行为](条文补录901.lean#L233) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 37 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 38 条 · 明示记载内容核对](条文补录3001.lean#L64) · [39](重庆市人民代表大会常务委员会议事规则.lean#L134) · [第 40 条 · 分句条件义务](条文补录601.lean#L339) · [第 41 条 · 撤回后终止审议或质询](条文补录18601.lean#L24) · [第 42 条 · 及时办理](条文补录1201.lean#L156) · [43](重庆市人民代表大会常务委员会议事规则.lean#L70) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 45 条 · 修正案优先表决](条文补录18601.lean#L42) · [第 46 条 · 过半数](条文补录101.lean#L188) · [第 47 条 · 及时办理](条文补录1201.lean#L169) · [第 48 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 49 条 · 何时开始施行](条文补录14202.lean#L126) |
| [重庆市人民代表大会议事规则](原文/重庆市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 5 条 · 比例下限](条文补录101.lean#L201) · [第 6 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 7 条 · 义务](行为规范001.lean#L282) · [第 8 条 · 按项核对列明工作](条文补录9301.lean#L114) · [第 9 条 · 可选行为记录](条文补录9901.lean#L69) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 11 条 · 决定审批主体](条文补录2201.lean#L77) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 13 条 · 可选行为记录](条文补录9901.lean#L88) · [第 14 条 · 过半数](条文补录101.lean#L217) · [第 15 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 16 条 · 分句条件义务](条文补录601.lean#L352) · [第 17 条 · 过半数](条文补录101.lean#L232) · [第 18 条 · 本地机关的归属和特定职务](条文补录31401.lean#L41) · [第 19 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 20 条 · 职责清单中适用项目的记录](条文补录14204.lean#L12) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 22 条 · 可选事项正反记录核对](条文补录9701.lean#L192) · [第 23 条 · 决定审批主体](条文补录2201.lean#L90) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 25 条 · 办理程度核对](条文补录2501.lean#L65) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 27 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [28](重庆市人民代表大会议事规则.lean#L11) · [第 29 条 · 条件义务](条文补录401.lean#L249) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 37 条 · 期限余量](数值规则.lean#L136) · [第 38 条 · 并列行为核对](条文补录2301.lean#L96) · [第 39 条 · 阶段义务](条文补录501.lean#L80) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 41 条 · 及时办理](条文补录1201.lean#L182) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 43 条 · 条件许可行为](条文补录901.lean#L246) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [45](重庆市人民代表大会议事规则.lean#L26) · [第 46 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 47 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 48 条 · 过半数](条文补录101.lean#L245) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 50 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 51 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 52 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [第 53 条 · 条件义务](条文补录401.lean#L262) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 55 条 · 登记备案要求](条文补录2401.lean#L63) · [第 56 条 · 明示承办与办理环节](条文补录14802.lean#L10) · [第 57 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 58 条 · 通知告知要求](条文补录2401.lean#L76) · [第 59 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 60 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [61](重庆市人民代表大会议事规则.lean#L42) · [第 62 条 · 可选决策程序](条文补录3101.lean#L152) · [第 63 条 · 可选事项正反记录核对](条文补录9701.lean#L212) · [第 64 条 · 主体许可行为](条文补录901.lean#L259) · [第 65 条 · 条件义务](条文补录401.lean#L275) · [第 66 条 · 义务](行为规范001.lean#L286) · [第 67 条 · 可选事项正反记录核对](条文补录9701.lean#L232) · [第 68 条 · 代表发言表决范围](条文补录18601.lean#L59) · [第 69 条 · 主语或事项与履行记录](条文补录10701.lean#L175) · [第 70 条 · 分句条件义务](条文补录601.lean#L365) · [第 71 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 72 条 · 过半数](条文补录101.lean#L261) · [第 73 条 · 过半数](条文补录101.lean#L275) · [第 74 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 75 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 76 条 · 公告发布主体](条文补录2201.lean#L103) · [第 77 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 78 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 79 条 · 何时开始施行](条文补录14202.lean#L140) |
| [重庆市人民调解条例](原文/重庆市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [5](重庆市人民调解条例.lean#L11) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 鼓励事项](条文补录1501.lean#L222) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 12 条 · 可选行为记录](条文补录9901.lean#L107) · [第 13 条 · 义务](行为规范001.lean#L293) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 15 条 · 鼓励事项](条文补录1501.lean#L236) · [第 16 条 · 分项禁止](条文补录301.lean#L143) · [第 17 条 · 适用语境与禁止行为](条文补录13801.lean#L79) · [18](重庆市人民调解条例.lean#L23) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L80) · [第 20 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 21 条 · 可选事项明示除外核对](条文补录8601.lean#L29) · [第 22 条 · 分句条件义务](条文补录601.lean#L378) · [第 23 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 24 条 · 清单义务适用](条文补录2001.lean#L69) · [第 25 条 · 条件义务](条文补录401.lean#L288) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L193) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 28 条 · 阶段义务](条文补录501.lean#L93) · [第 29 条 · 期限余量](数值规则.lean#L150) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 31 条 · 完整前件与应办分支](条文补录13201.lean#L28) · [第 32 条 · 条件许可行为](条文补录901.lean#L272) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 34 条 · 何时开始施行](条文补录001.lean#L499) |
| [重庆市人民防空条例](原文/重庆市人民防空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800) | 47 | [1](重庆市人民防空条例.lean#L11) · [2](重庆市人民防空条例.lean#L342) · [第 3 条 · 义务](行为规范001.lean#L300) · [4](重庆市人民防空条例.lean#L26) · [5](重庆市人民防空条例.lean#L43) · [6](重庆市人民防空条例.lean#L60) · [7](重庆市人民防空条例.lean#L77) · [8](重庆市人民防空条例.lean#L93) · [9](重庆市人民防空条例.lean#L108) · [10](重庆市人民防空条例.lean#L123) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [12](重庆市人民防空条例.lean#L138) · [13](重庆市人民防空条例.lean#L154) · [第 14 条 · 本地事项的依据条件与匹配结果](条文补录32003.lean#L9) · [15](重庆市人民防空条例.lean#L169) · [16](重庆市人民防空条例.lean#L185) · [第 17 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 18 条 · 本地事项的依据条件与匹配结果](条文补录32003.lean#L26) · [第 19 条 · 制定编制主体](条文补录2201.lean#L116) · [第 20 条 · 条件禁止](条文补录401.lean#L301) · [第 21 条 · 批准或同意等前提](条文补录501.lean#L106) · [22](重庆市人民防空条例.lean#L203) · [第 23 条 · 地方分句所列主体与事项类别](条文补录32005.lean#L8) · [24](重庆市人民防空条例.lean#L359) · [第 25 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 26 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 27 条 · 禁止行为](条文补录001.lean#L512) · [第 28 条 · 普遍禁止](条文补录701.lean#L326) · [第 29 条 · 公告发布主体](条文补录2201.lean#L129) · [30](重庆市人民防空条例.lean#L219) · [第 31 条 · 分句条件义务](条文补录601.lean#L391) · [32](重庆市人民防空条例.lean#L235) · [33](重庆市人民防空条例.lean#L253) · [34](重庆市人民防空条例.lean#L268) · [第 35 条 · 义务](行为规范001.lean#L304) · [第 36 条 · 义务](行为规范001.lean#L308) · [第 37 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L9) · [第 38 条 · 办理管理主体](条文补录2201.lean#L142) · [第 39 条 · 并列两项任务](条文补录1101.lean#L494) · [40](重庆市人民防空条例.lean#L284) · [41](重庆市人民防空条例.lean#L299) · [第 42 条 · 罚款区间](条文补录001.lean#L531) · [第 43 条 · 罚款区间](数值规则.lean#L163) · [44](重庆市人民防空条例.lean#L314) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 46 条 · 条件许可行为](条文补录901.lean#L285) · [第 47 条 · 何时开始施行](条文补录14202.lean#L154) |
| [重庆市优化营商环境条例](原文/重庆市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d) | 80 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 5 条 · 加强工作](条文补录1701.lean#L168) · [第 6 条 · 普遍禁止](条文补录701.lean#L339) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 9 条 · 列举事项的分项归属](条文补录14204.lean#L29) · [第 10 条 · 完整引文语境下的行使权利](条文补录17801.lean#L47) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 12 条 · 会同办理](条文补录1201.lean#L195) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 16 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 18 条 · 期限余量](数值规则.lean#L182) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 20 条 · 另有规定例外核对](条文补录8001.lean#L71) · [21](重庆市优化营商环境条例.lean#L11) · [第 22 条 · 两项措施逐项核对](条文补录10401.lean#L183) · [第 23 条 · 义务](行为规范001.lean#L315) · [第 24 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 25 条 · 并列四项任务](条文补录1101.lean#L507) · [第 26 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L319) · [第 28 条 · 分项禁止](条文补录301.lean#L164) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 30 条 · 主体许可行为](条文补录901.lean#L298) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 32 条 · 数量上限](条文补录101.lean#L290) · [第 33 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 34 条 · 义务与禁止](条文补录601.lean#L404) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 37 条 · 条件义务](条文补录401.lean#L314) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L211) · [第 39 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 40 条 · 义务](行为规范001.lean#L323) · [第 41 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 42 条 · 分句条件禁止](条文补录601.lean#L417) · [第 43 条 · 机关与会议行为对应](条文补录29201.lean#L62) · [第 44 条 · 选项和禁令分句分别核对](条文补录10301.lean#L28) · [第 45 条 · 及时办理](条文补录1201.lean#L208) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L229) · [第 47 条 · 加强工作](条文补录1701.lean#L181) · [第 48 条 · 禁止事项正反记录核对](条文补录9701.lean#L312) · [第 49 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 50 条 · 义务](行为规范001.lean#L327) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L130) · [52](重庆市优化营商环境条例.lean#L54) · [第 53 条 · 公示公开要求](条文补录2401.lean#L89) · [第 54 条 · 义务](行为规范001.lean#L331) · [第 55 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 56 条 · 主语或事项与履行记录](条文补录10701.lean#L247) · [第 57 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 58 条 · 并列义务](条文补录401.lean#L327) · [第 59 条 · 主语或事项与履行记录](条文补录10701.lean#L265) · [第 60 条 · 制度建立和完善分项核对](条文补录7201.lean#L86) · [第 61 条 · 义务](行为规范001.lean#L335) · [第 62 条 · 分句条件禁止](条文补录601.lean#L430) · [第 63 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 64 条 · 义务](行为规范001.lean#L339) · [第 65 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 66 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 67 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 68 条 · 并列两项任务](条文补录1101.lean#L520) · [第 69 条 · 健全或完善事项](条文补录1601.lean#L454) · [第 70 条 · 阶段义务](条文补录501.lean#L119) · [第 71 条 · 义务](行为规范001.lean#L343) · [第 72 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 73 条 · 各级职责](条文补录701.lean#L352) · [第 74 条 · 并列三项任务](条文补录1101.lean#L533) · [第 75 条 · 日数余量](条文补录001.lean#L554) · [第 76 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 77 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 78 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [79](重庆市优化营商环境条例.lean#L28) · [第 80 条 · 何时开始施行](条文补录001.lean#L569) |
| [重庆市促进开放条例](原文/重庆市促进开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L222) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 6 条 · 主体权利行使](条文补录901.lean#L311) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 8 条 · 逐项分工核对](条文补录4301.lean#L60) · [第 9 条 · 义务](行为规范001.lean#L400) · [第 10 条 · 义务](行为规范001.lean#L404) · [第 11 条 · 并列三项任务](条文补录1101.lean#L546) · [第 12 条 · 义务](行为规范001.lean#L408) · [第 13 条 · 义务](行为规范001.lean#L412) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 15 条 · 并列两项任务](条文补录1101.lean#L559) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [18](重庆市促进开放条例.lean#L11) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 21 条 · 并列三项任务](条文补录1101.lean#L572) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 26 条 · 明示途径核对](条文补录2701.lean#L64) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 28 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 29 条 · 条件义务](条文补录401.lean#L392) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 31 条 · 条件义务](条文补录401.lean#L405) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 33 条 · 义务](行为规范001.lean#L416) · [第 34 条 · 义务](行为规范001.lean#L420) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 36 条 · 层级履行核对](条文补录4701.lean#L13) · [第 37 条 · 开展活动](条文补录1701.lean#L220) · [第 38 条 · 普遍禁止](条文补录701.lean#L378) · [第 39 条 · 并列义务](条文补录401.lean#L418) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 41 条 · 可选事项正反记录核对](条文补录9701.lean#L352) · [第 42 条 · 公示公开要求](条文补录2401.lean#L102) · [第 43 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 44 条 · 明确事项核对](条文补录3001.lean#L103) · [第 45 条 · 义务](行为规范001.lean#L424) · [第 46 条 · 事后履责分支核对](条文补录3701.lean#L96) · [第 47 条 · 追责前提及认定核对](条文补录14809.lean#L11) · [第 48 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 49 条 · 何时开始施行](条文补录001.lean#L695) |
| [重庆市促进科技成果转化条例](原文/重庆市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L238) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 6 条 · 促进职责核对](条文补录2801.lean#L156) · [第 7 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 10 条 · 鼓励事项](条文补录1501.lean#L264) · [11](重庆市促进科技成果转化条例.lean#L11) · [12](重庆市促进科技成果转化条例.lean#L27) · [13](重庆市促进科技成果转化条例.lean#L47) · [第 14 条 · 比例下限](条文补录101.lean#L361) · [15](重庆市促进科技成果转化条例.lean#L65) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [18](重庆市促进科技成果转化条例.lean#L98) · [第 19 条 · 办理管理主体](条文补录2201.lean#L168) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 22 条 · 责令事项核对](条文补录2601.lean#L68) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 25 条 · 何时开始施行](条文补录14202.lean#L168) |
| [重庆市信访条例](原文/重庆市信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57) | 63 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 5 条 · 义务](行为规范001.lean#L431) · [第 6 条 · 义务](行为规范001.lean#L435) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 10 条 · 义务](行为规范001.lean#L439) · [第 11 条 · 义务](行为规范001.lean#L443) · [第 12 条 · 并列两项任务](条文补录1101.lean#L585) · [第 13 条 · 本级或同级预算列入核对](条文补录12101.lean#L27) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 16 条 · 分项义务](条文补录301.lean#L254) · [第 17 条 · 并列两项任务](条文补录1101.lean#L598) · [第 18 条 · 分项义务](条文补录301.lean#L275) · [第 19 条 · 并列行为核对](条文补录14815.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L447) · [第 21 条 · 清单义务适用](条文补录2001.lean#L97) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 23 条 · 数量上限](条文补录101.lean#L376) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L495) · [25](重庆市信访条例.lean#L11) · [第 26 条 · 列举事项的分项归属](条文补录14204.lean#L46) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 29 条 · 列举事项的分项归属](条文补录14204.lean#L63) · [第 30 条 · 及时办理](条文补录1201.lean#L260) · [第 31 条 · 日数余量](条文补录001.lean#L708) · [第 32 条 · 期限余量](数值规则.lean#L211) · [第 33 条 · 分项义务](条文补录301.lean#L301) · [第 34 条 · 日数余量](条文补录001.lean#L726) · [第 35 条 · 日数余量](条文补录001.lean#L741) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [37](重庆市信访条例.lean#L28) · [第 38 条 · 列举事项的分项归属](条文补录14204.lean#L80) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 40 条 · 任一情形](条文补录001.lean#L759) · [第 41 条 · 任一情形](条文补录001.lean#L776) · [第 42 条 · 组织实施主体](条文补录2201.lean#L181) · [第 43 条 · 条件许可行为](条文补录901.lean#L324) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 45 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 46 条 · 条件义务](条文补录401.lean#L431) · [第 47 条 · 听取职责核对](条文补录2801.lean#L169) · [第 48 条 · 可选办理方式](条文补录3101.lean#L166) · [第 49 条 · 义务事项明示除外核对](条文补录8601.lean#L47) · [第 50 条 · 日数余量](条文补录001.lean#L793) · [第 51 条 · 并列行为核对](条文补录2301.lean#L138) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 53 条 · 限定方式与履行义务](条文补录13801.lean#L130) · [第 54 条 · 禁止行为](条文补录001.lean#L815) · [第 55 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 56 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 61 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 62 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 63 条 · 何时开始施行](条文补录14202.lean#L182) |
| [重庆市停车管理条例](原文/重庆市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L454) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 8 条 · 鼓励事项](条文补录1501.lean#L292) · [第 9 条 · 义务](行为规范001.lean#L458) · [第 10 条 · 条件义务](条文补录401.lean#L444) · [第 11 条 · 义务](行为规范001.lean#L462) · [第 12 条 · 分项义务](条文补录301.lean#L322) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 14 条 · 义务](行为规范001.lean#L466) · [第 15 条 · 标准规范核对](条文补录1401.lean#L91) · [第 16 条 · 可选办理方式](条文补录3101.lean#L180) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 18 条 · 分项义务](条文补录301.lean#L347) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 21 条 · 日数余量](条文补录001.lean#L836) · [第 22 条 · 义务](行为规范001.lean#L470) · [23](重庆市停车管理条例.lean#L11) · [第 24 条 · 分句条件义务](条文补录601.lean#L508) · [第 25 条 · 职责分工事项](条文补录801.lean#L176) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 28 条 · 分项义务](条文补录301.lean#L368) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 30 条 · 完整前件与指定办理分支](条文补录14808.lean#L11) · [第 31 条 · 日数余量](条文补录001.lean#L853) · [第 32 条 · 工作日数余量](条文补录001.lean#L872) · [第 33 条 · 分项义务](条文补录301.lean#L390) · [第 34 条 · 义务](行为规范001.lean#L474) · [第 35 条 · 条件义务](条文补录401.lean#L457) · [36](重庆市停车管理条例.lean#L26) · [第 37 条 · 立即办理](条文补录1201.lean#L286) · [第 38 条 · 并列行为核对](条文补录2301.lean#L152) · [第 39 条 · 立即办理](条文补录1201.lean#L299) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 41 条 · 分项义务](条文补录301.lean#L413) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 43 条 · 条件义务](条文补录401.lean#L470) · [第 44 条 · 前件合读与选择办理](条文补录15301.lean#L281) · [第 45 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 46 条 · 罚款区间](条文补录001.lean#L885) · [第 47 条 · 罚款区间](条文补录001.lean#L904) · [第 48 条 · 罚款区间](条文补录001.lean#L922) · [第 49 条 · 罚款区间](数值规则.lean#L224) · [第 50 条 · 罚款区间](条文补录001.lean#L935) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 52 条 · 罚款区间](条文补录001.lean#L951) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 55 条 · 完整前件与适用依据分支](条文补录14201.lean#L11) · [第 56 条 · 何时开始施行](条文补录001.lean#L964) |
| [重庆市公共场所控制吸烟条例](原文/重庆市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [3](重庆市公共场所控制吸烟条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 清单义务适用](条文补录2001.lean#L111) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 9 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L165) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 12 条 · 分项义务](条文补录301.lean#L490) · [第 13 条 · 禁止行为](条文补录001.lean#L977) · [第 14 条 · 分项禁止](条文补录301.lean#L509) · [第 15 条 · 制定文件](条文补录1601.lean#L493) · [16](重庆市公共场所控制吸烟条例.lean#L28) · [第 17 条 · 直接负责事项](条文补录801.lean#L206) · [18](重庆市公共场所控制吸烟条例.lean#L58) · [第 19 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 20 条 · 罚款区间](条文补录001.lean#L994) · [第 21 条 · 罚款区间](数值规则.lean#L253) · [第 22 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 23 条 · 罚款区间](条文补录001.lean#L1008) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 25 条 · 何时开始施行](条文补录001.lean#L1022) |
| [重庆市公园管理条例](原文/重庆市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 4 条 · 义务](行为规范001.lean#L535) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [6](重庆市公园管理条例.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L539) · [第 8 条 · 组织实施主体](条文补录2201.lean#L194) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 10 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 12 条 · 义务](行为规范001.lean#L543) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 14 条 · 指定事件之前的办理记录](条文补录13601.lean#L26) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 16 条 · 条件义务](条文补录401.lean#L522) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 19 条 · 两项禁止](条文补录601.lean#L586) · [第 20 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 22 条 · 条件义务](条文补录401.lean#L535) · [第 23 条 · 清单义务适用](条文补录2001.lean#L139) · [24](重庆市公园管理条例.lean#L71) · [第 25 条 · 条件义务](条文补录401.lean#L548) · [26](重庆市公园管理条例.lean#L11) · [第 27 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [28](重庆市公园管理条例.lean#L27) · [第 29 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 30 条 · 禁止行为](条文补录001.lean#L1237) · [第 31 条 · 罚款区间](条文补录001.lean#L1259) · [第 32 条 · 罚款区间](数值规则.lean#L280) · [第 33 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 34 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 35 条 · 何时开始施行](条文补录14202.lean#L224) |
| [重庆市公安机关警务辅助人员条例](原文/重庆市公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16) | 44 | [1](重庆市公安机关警务辅助人员条例.lean#L11) · [2](重庆市公安机关警务辅助人员条例.lean#L26) · [3](重庆市公安机关警务辅助人员条例.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [6](重庆市公安机关警务辅助人员条例.lean#L58) · [7](重庆市公安机关警务辅助人员条例.lean#L74) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 9 条 · 清单义务适用](条文补录2001.lean#L153) · [第 10 条 · 任一情形](条文补录001.lean#L1272) · [11](重庆市公安机关警务辅助人员条例.lean#L89) · [第 12 条 · 适用语境与选择办理](条文补录13801.lean#L147) · [13](重庆市公安机关警务辅助人员条例.lean#L104) · [14](重庆市公安机关警务辅助人员条例.lean#L119) · [15](重庆市公安机关警务辅助人员条例.lean#L138) · [16](重庆市公安机关警务辅助人员条例.lean#L158) · [17](重庆市公安机关警务辅助人员条例.lean#L183) · [第 18 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [19](重庆市公安机关警务辅助人员条例.lean#L203) · [20](重庆市公安机关警务辅助人员条例.lean#L224) · [第 21 条 · 禁止行为](条文补录001.lean#L1291) · [22](重庆市公安机关警务辅助人员条例.lean#L247) · [23](重庆市公安机关警务辅助人员条例.lean#L266) · [第 24 条 · 结合特定情况办理](条文补录1801.lean#L90) · [25](重庆市公安机关警务辅助人员条例.lean#L281) · [第 26 条 · 义务](行为规范001.lean#L550) · [第 27 条 · 权利和义务分句分别核对](条文补录10301.lean#L60) · [28](重庆市公安机关警务辅助人员条例.lean#L297) · [29](重庆市公安机关警务辅助人员条例.lean#L312) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 31 条 · 义务](行为规范001.lean#L554) · [第 32 条 · 义务](行为规范001.lean#L558) · [第 33 条 · 义务](行为规范001.lean#L562) · [第 34 条 · 义务](行为规范001.lean#L566) · [第 35 条 · 义务](行为规范001.lean#L570) · [36](重庆市公安机关警务辅助人员条例.lean#L327) · [37](重庆市公安机关警务辅助人员条例.lean#L342) · [第 38 条 · 并列义务](条文补录401.lean#L561) · [第 39 条 · 分句条件义务](条文补录601.lean#L599) · [第 40 条 · 阶段义务](条文补录501.lean#L132) · [第 41 条 · 罚款区间](数值规则.lean#L293) · [42](重庆市公安机关警务辅助人员条例.lean#L362) · [43](重庆市公安机关警务辅助人员条例.lean#L377) · [44](重庆市公安机关警务辅助人员条例.lean#L392) |
| [重庆市公路管理条例](原文/重庆市公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 4 条 · 加强工作](条文补录1701.lean#L298) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L70) · [第 6 条 · 义务](行为规范001.lean#L577) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 8 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L41) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L581) · [第 11 条 · 数量下限](条文补录101.lean#L419) · [第 12 条 · 及时办理](条文补录1201.lean#L351) · [第 13 条 · 办理管理主体](条文补录2201.lean#L207) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L57) · [15](重庆市公路管理条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L585) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 18 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 20 条 · 加强工作](条文补录1701.lean#L311) · [第 21 条 · 义务](行为规范001.lean#L589) · [第 22 条 · 数量下限](条文补录101.lean#L430) · [第 23 条 · 列举情形之一](条文补录301.lean#L568) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 25 条 · 规划方案核对](条文补录1401.lean#L117) · [第 26 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 27 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 29 条 · 禁止](行为规范001.lean#L593) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 31 条 · 禁止行为](条文补录001.lean#L1315) · [第 32 条 · 及时办理](条文补录1201.lean#L364) · [第 33 条 · 标准规范核对](条文补录1401.lean#L130) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L234) · [35](重庆市公路管理条例.lean#L31) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 37 条 · 分项义务](条文补录301.lean#L595) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L337) · [第 40 条 · 义务](行为规范001.lean#L597) · [第 41 条 · 条件义务](条文补录401.lean#L574) · [第 42 条 · 及时办理](条文补录1201.lean#L377) · [第 43 条 · 主体许可行为](条文补录901.lean#L350) · [第 44 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L9) · [第 45 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 46 条 · 周期办理](条文补录1201.lean#L390) · [第 47 条 · 阶段义务](条文补录501.lean#L145) · [第 48 条 · 条件义务](条文补录401.lean#L587) · [第 49 条 · 前件合读与选择办理](条文补录15301.lean#L353) · [第 50 条 · 义务](行为规范001.lean#L601) · [第 51 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 52 条 · 阶段义务](条文补录501.lean#L158) · [第 53 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 54 条 · 并列义务](条文补录401.lean#L600) · [第 55 条 · 义务](行为规范001.lean#L605) · [第 56 条 · 阶段义务](条文补录501.lean#L171) · [第 57 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 58 条 · 义务](行为规范001.lean#L609) · [第 59 条 · 罚款区间](条文补录001.lean#L1333) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 61 条 · 任一情形](条文补录001.lean#L1346) · [第 62 条 · 罚款上限](条文补录101.lean#L449) · [第 63 条 · 罚款上限](条文补录101.lean#L460) · [第 64 条 · 罚款区间](条文补录001.lean#L1367) · [第 65 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 66 条 · 罚款区间](条文补录001.lean#L1381) · [第 67 条 · 罚款区间](条文补录001.lean#L1403) · [第 68 条 · 日数余量](条文补录001.lean#L1416) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 70 条 · 条件许可行为](条文补录901.lean#L363) · [第 71 条 · 期限余量](数值规则.lean#L306) · [第 72 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 73 条 · 参照依据与可比性记录](条文补录14206.lean#L10) · [第 74 条 · 何时开始施行](条文补录14202.lean#L238) |
| [重庆市养犬管理条例](原文/重庆市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 4 条 · 决定审批主体](条文补录2201.lean#L220) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 7 条 · 村居委员会职责](条文补录701.lean#L456) · [第 8 条 · 条件许可行为](条文补录901.lean#L376) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 10 条 · 清单义务适用](条文补录2001.lean#L167) · [第 11 条 · 日数余量](条文补录001.lean#L1432) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 15 条 · 日数余量](条文补录001.lean#L1447) · [16](重庆市养犬管理条例.lean#L14) · [第 17 条 · 日数余量](条文补录001.lean#L1462) · [第 18 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 19 条 · 工作日数余量](条文补录001.lean#L1477) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 21 条 · 日数余量](条文补录001.lean#L1492) · [第 22 条 · 日数余量](条文补录001.lean#L1505) · [第 23 条 · 日数余量](条文补录001.lean#L1522) · [第 24 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 25 条 · 分项义务](条文补录301.lean#L615) · [26](重庆市养犬管理条例.lean#L35) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 28 条 · 鼓励事项](条文补录1501.lean#L306) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 30 条 · 条件义务](条文补录401.lean#L613) · [第 31 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L55) · [第 32 条 · 明示途径核对](条文补录2701.lean#L116) · [第 33 条 · 义务](行为规范001.lean#L616) · [第 34 条 · 日数余量](条文补录001.lean#L1536) · [第 35 条 · 履行方式限定核对](条文补录6201.lean#L58) · [36](重庆市养犬管理条例.lean#L77) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 38 条 · 罚款区间](条文补录001.lean#L1551) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 40 条 · 罚款区间](条文补录001.lean#L1564) · [第 41 条 · 罚款区间](条文补录001.lean#L1578) · [第 42 条 · 罚款区间](条文补录001.lean#L1591) · [第 43 条 · 罚款区间](条文补录001.lean#L1608) · [第 44 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L62) · [第 45 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [第 46 条 · 任一情形](条文补录001.lean#L1624) · [第 47 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 48 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 49 条 · 何时开始施行](条文补录14202.lean#L252) |
| [重庆市军事设施保护条例](原文/重庆市军事设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43) | 28 | [1](重庆市军事设施保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L651) · [3](重庆市军事设施保护条例.lean#L26) · [4](重庆市军事设施保护条例.lean#L41) · [5](重庆市军事设施保护条例.lean#L58) · [6](重庆市军事设施保护条例.lean#L75) · [7](重庆市军事设施保护条例.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L682) · [9](重庆市军事设施保护条例.lean#L107) · [10](重庆市军事设施保护条例.lean#L122) · [第 11 条 · 所引规范类别与依据范围](条文补录32004.lean#L9) · [12](重庆市军事设施保护条例.lean#L139) · [13](重庆市军事设施保护条例.lean#L154) · [14](重庆市军事设施保护条例.lean#L175) · [15](重庆市军事设施保护条例.lean#L247) · [第 16 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L84) · [第 17 条 · 职责分工事项](条文补录801.lean#L296) · [18](重庆市军事设施保护条例.lean#L265) · [第 19 条 · 义务](行为规范001.lean#L686) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L181) · [第 21 条 · 义务](行为规范001.lean#L690) · [第 22 条 · 禁止](行为规范001.lean#L694) · [第 23 条 · 地方分句所列主体与事项类别](条文补录32005.lean#L29) · [24](重庆市军事设施保护条例.lean#L190) · [25](重庆市军事设施保护条例.lean#L205) · [26](重庆市军事设施保护条例.lean#L222) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 28 条 · 何时开始施行](条文补录001.lean#L1668) |
| [重庆市农村初级卫生保健条例](原文/重庆市农村初级卫生保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [4](重庆市农村初级卫生保健条例.lean#L11) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [9](重庆市农村初级卫生保健条例.lean#L28) · [第 10 条 · 办理管理主体](条文补录2201.lean#L272) · [第 11 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 13 条 · 各级职责](条文补录701.lean#L521) · [第 14 条 · 各级职责](条文补录701.lean#L534) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 16 条 · 义务和禁令分句分别核对](条文补录10301.lean#L76) · [第 17 条 · 县级以上职责](条文补录701.lean#L547) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 19 条 · 本地机关的归属和特定职务](条文补录31401.lean#L57) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [24](重庆市农村初级卫生保健条例.lean#L46) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 27 条 · 何时开始施行](条文补录14202.lean#L280) |
| [重庆市动物防疫条例](原文/重庆市动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669) | 46 | [1](重庆市动物防疫条例.lean#L11) · [2](重庆市动物防疫条例.lean#L26) · [3](重庆市动物防疫条例.lean#L42) · [4](重庆市动物防疫条例.lean#L58) · [5](重庆市动物防疫条例.lean#L74) · [6](重庆市动物防疫条例.lean#L91) · [7](重庆市动物防疫条例.lean#L106) · [8](重庆市动物防疫条例.lean#L122) · [9](重庆市动物防疫条例.lean#L138) · [10](重庆市动物防疫条例.lean#L154) · [第 11 条 · 义务](行为规范001.lean#L786) · [第 12 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L691) · [14](重庆市动物防疫条例.lean#L171) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [16](重庆市动物防疫条例.lean#L187) · [17](重庆市动物防疫条例.lean#L202) · [第 18 条 · 条件义务](条文补录401.lean#L704) · [第 19 条 · 条件义务](条文补录401.lean#L717) · [20](重庆市动物防疫条例.lean#L217) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 22 条 · 普遍禁止](条文补录701.lean#L560) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 24 条 · 义务](行为规范001.lean#L790) · [25](重庆市动物防疫条例.lean#L233) · [26](重庆市动物防疫条例.lean#L248) · [第 27 条 · 义务](行为规范001.lean#L794) · [28](重庆市动物防疫条例.lean#L263) · [29](重庆市动物防疫条例.lean#L279) · [第 30 条 · 数量下限](条文补录101.lean#L497) · [31](重庆市动物防疫条例.lean#L295) · [第 32 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 33 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [34](重庆市动物防疫条例.lean#L310) · [35](重庆市动物防疫条例.lean#L325) · [第 36 条 · 义务](行为规范001.lean#L798) · [37](重庆市动物防疫条例.lean#L341) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L87) · [39](重庆市动物防疫条例.lean#L357) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [41](重庆市动物防疫条例.lean#L373) · [42](重庆市动物防疫条例.lean#L388) · [第 43 条 · 罚款区间](数值规则.lean#L359) · [第 44 条 · 罚款区间](条文补录001.lean#L1723) · [第 45 条 · 罚款区间](条文补录001.lean#L1736) · [第 46 条 · 何时开始施行](条文补录001.lean#L1749) |
| [重庆市劳动保障监察条例](原文/重庆市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 加强工作](条文补录1701.lean#L350) · [第 6 条 · 听取职责核对](条文补录2801.lean#L234) · [第 7 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 10 条 · 义务](行为规范001.lean#L805) · [第 11 条 · 义务](行为规范001.lean#L809) · [第 12 条 · 阶段义务](条文补录501.lean#L197) · [第 13 条 · 组织实施主体](条文补录2201.lean#L285) · [第 14 条 · 组织及个人监督权核对](条文补录4001.lean#L26) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 17 条 · 分句条件义务](条文补录601.lean#L664) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L222) · [第 19 条 · 条件义务](条文补录401.lean#L730) · [第 20 条 · 义务](行为规范001.lean#L813) · [第 21 条 · 条件义务](条文补录401.lean#L743) · [第 22 条 · 工作日数余量](条文补录001.lean#L1762) · [第 23 条 · 分项义务](条文补录301.lean#L699) · [第 24 条 · 条件义务](条文补录401.lean#L756) · [第 25 条 · 期限余量](数值规则.lean#L372) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 27 条 · 清单许可适用](条文补录2001.lean#L195) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 29 条 · 清单义务适用](条文补录2001.lean#L209) · [第 30 条 · 工作日数余量](条文补录001.lean#L1777) · [第 31 条 · 工作日数余量](条文补录001.lean#L1790) · [第 32 条 · 工作日数余量](条文补录001.lean#L1813) · [第 33 条 · 工作日数余量](条文补录001.lean#L1834) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 35 条 · 可选组织及规划](条文补录3101.lean#L236) · [第 36 条 · 任一情形](条文补录001.lean#L1850) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 38 条 · 任一情形](条文补录001.lean#L1867) · [第 39 条 · 日数余量](条文补录001.lean#L1886) · [40](重庆市劳动保障监察条例.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L1900) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 43 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 44 条 · 罚款区间](条文补录001.lean#L1913) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 46 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 47 条 · 何时开始施行](条文补录14202.lean#L294) |
| [重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例](原文/重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82) | 12 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L78) · [第 3 条 · 分项义务](条文补录301.lean#L718) · [4](重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L741) · [6](重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例.lean#L27) · [7](重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例.lean#L46) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 10 条 · 监督主体与受监督对象](条文补录23201.lean#L92) · [第 11 条 · 明示预算列入核对](条文补录12101.lean#L43) · [第 12 条 · 何时开始施行](条文补录14202.lean#L308) |
| [重庆市医疗机构管理条例](原文/重庆市医疗机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f) | 71 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [3](重庆市医疗机构管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 6 条 · 直接负责事项](条文补录801.lean#L341) · [第 7 条 · 阶段义务](条文补录501.lean#L210) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 10 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 12 条 · 期限余量](数值规则.lean#L386) · [第 13 条 · 工作日数余量](条文补录001.lean#L1926) · [第 14 条 · 义务](行为规范001.lean#L820) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 17 条 · 阶段义务](条文补录501.lean#L223) · [第 18 条 · 义务](行为规范001.lean#L824) · [第 19 条 · 工作日数余量](条文补录001.lean#L1940) · [第 20 条 · 条件义务](条文补录401.lean#L769) · [第 21 条 · 列举情形之一](条文补录301.lean#L762) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L442) · [第 23 条 · 分项义务](条文补录301.lean#L783) · [第 24 条 · 工作日数余量](条文补录001.lean#L1954) · [第 25 条 · 条件义务](条文补录401.lean#L782) · [第 26 条 · 工作日数余量](条文补录001.lean#L1967) · [第 27 条 · 义务](行为规范001.lean#L828) · [第 28 条 · 前件合读与禁止行为](条文补录15301.lean#L551) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 31 条 · 义务](行为规范001.lean#L832) · [第 32 条 · 义务](行为规范001.lean#L836) · [第 33 条 · 义务](行为规范001.lean#L840) · [34](重庆市医疗机构管理条例.lean#L27) · [第 35 条 · 义务](行为规范001.lean#L844) · [第 36 条 · 义务](行为规范001.lean#L848) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 38 条 · 两项禁止](条文补录601.lean#L703) · [第 39 条 · 义务](行为规范001.lean#L852) · [第 40 条 · 义务](行为规范001.lean#L856) · [第 41 条 · 义务](行为规范001.lean#L860) · [第 42 条 · 规定要求核对](条文补录1401.lean#L182) · [第 43 条 · 规定要求核对](条文补录1401.lean#L195) · [第 44 条 · 义务](行为规范001.lean#L864) · [第 45 条 · 禁止行为](条文补录001.lean#L1981) · [第 46 条 · 数量上限](条文补录101.lean#L509) · [第 47 条 · 并列三项任务](条文补录1101.lean#L845) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L584) · [第 49 条 · 加强工作](条文补录1701.lean#L363) · [第 50 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 51 条 · 并列两项任务](条文补录1101.lean#L858) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 53 条 · 任一情形](条文补录001.lean#L2002) · [第 54 条 · 并列三项任务](条文补录1101.lean#L871) · [第 55 条 · 义务](行为规范001.lean#L868) · [第 56 条 · 工作日数余量](条文补录001.lean#L2019) · [第 57 条 · 义务](行为规范001.lean#L872) · [第 58 条 · 义务](行为规范001.lean#L876) · [第 59 条 · 义务](行为规范001.lean#L880) · [第 60 条 · 责任转致核对](条文补录3301.lean#L40) · [第 61 条 · 罚款区间](条文补录001.lean#L2035) · [第 62 条 · 罚款上限](条文补录101.lean#L521) · [第 63 条 · 罚款区间](条文补录001.lean#L2048) · [第 64 条 · 罚款上限](条文补录101.lean#L532) · [第 65 条 · 罚款区间](条文补录001.lean#L2061) · [第 66 条 · 责令事项核对](条文补录2601.lean#L82) · [第 67 条 · 罚款区间](条文补录001.lean#L2074) · [第 68 条 · 罚款上限](条文补录101.lean#L543) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 70 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 71 条 · 何时开始施行](条文补录14401.lean#L28) |
| [重庆市单位内部治安保卫工作条例](原文/重庆市单位内部治安保卫工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43) | 18 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](重庆市单位内部治安保卫工作条例.lean#L11) · [3](重庆市单位内部治安保卫工作条例.lean#L25) · [4](重庆市单位内部治安保卫工作条例.lean#L49) · [5](重庆市单位内部治安保卫工作条例.lean#L64) · [第 6 条 · 义务](行为规范001.lean#L887) · [第 7 条 · 全部条件](条文补录001.lean#L2088) · [第 8 条 · 义务](行为规范001.lean#L891) · [9](重庆市单位内部治安保卫工作条例.lean#L84) · [10](重庆市单位内部治安保卫工作条例.lean#L117) · [第 11 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 12 条 · 义务](行为规范001.lean#L895) · [第 13 条 · 义务](行为规范001.lean#L899) · [第 14 条 · 分句条件义务](条文补录601.lean#L716) · [第 15 条 · 罚款区间](数值规则.lean#L399) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 18 条 · 何时开始施行](条文补录14401.lean#L42) |
| [重庆市历史文化名城名镇名村保护条例](原文/重庆市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L843) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 办理管理主体](条文补录2201.lean#L298) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 6 条 · 直接负责事项](条文补录801.lean#L356) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L373) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 9 条 · 义务](行为规范001.lean#L906) · [第 10 条 · 主体权利行使](条文补录901.lean#L441) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 12 条 · 制定编制主体](条文补录2201.lean#L311) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [14](重庆市历史文化名城名镇名村保护条例.lean#L11) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L96) · [16](重庆市历史文化名城名镇名村保护条例.lean#L32) · [第 17 条 · 周期办理](条文补录1201.lean#L455) · [第 18 条 · 义务](行为规范001.lean#L910) · [第 19 条 · 义务](行为规范001.lean#L914) · [第 20 条 · 条件授权分支核对](条文补录3701.lean#L194) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 23 条 · 明确事项核对](条文补录3001.lean#L129) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 25 条 · 条件义务](条文补录401.lean#L795) · [第 26 条 · 数量下限](条文补录101.lean#L567) · [第 27 条 · 义务](行为规范001.lean#L918) · [第 28 条 · 列举情形之一](条文补录301.lean#L859) · [第 29 条 · 工作日数余量](条文补录001.lean#L2119) · [第 30 条 · 清单义务适用](条文补录2001.lean#L237) · [第 31 条 · 清单义务适用](条文补录2001.lean#L251) · [第 32 条 · 义务](行为规范001.lean#L922) · [第 33 条 · 制定编制主体](条文补录2201.lean#L324) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 36 条 · 明示途径核对](条文补录2701.lean#L129) · [第 37 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 38 条 · 条件禁止](条文补录401.lean#L808) · [第 39 条 · 完整前件与可选分支](条文补录13201.lean#L62) · [第 40 条 · 普遍禁止](条文补录701.lean#L573) · [第 41 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 42 条 · 义务](行为规范001.lean#L926) · [第 43 条 · 义务](行为规范001.lean#L930) · [44](重庆市历史文化名城名镇名村保护条例.lean#L57) · [第 45 条 · 义务](行为规范001.lean#L934) · [第 46 条 · 主体许可行为](条文补录901.lean#L454) · [第 47 条 · 加强工作](条文补录1701.lean#L376) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 49 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L83) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 51 条 · 义务](行为规范001.lean#L938) · [第 52 条 · 编制文件](条文补录1601.lean#L610) · [第 53 条 · 鼓励事项](条文补录1501.lean#L502) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 55 条 · 期限余量](数值规则.lean#L425) · [第 56 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 57 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 58 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 60 条 · 罚款区间](条文补录001.lean#L2137) · [第 61 条 · 罚款区间](条文补录001.lean#L2150) · [第 62 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 63 条 · 罚款区间](条文补录001.lean#L2163) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 65 条 · 何时开始施行](条文补录001.lean#L2176) |
| [重庆市反间谍工作条例](原文/重庆市反间谍工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8) | 29 | [1](重庆市反间谍工作条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L882) · [第 3 条 · 办理程度核对](条文补录2501.lean#L247) · [4](重庆市反间谍工作条例.lean#L26) · [5](重庆市反间谍工作条例.lean#L43) · [第 6 条 · 义务](行为规范001.lean#L980) · [第 7 条 · 分句条件义务](条文补录601.lean#L742) · [第 8 条 · 义务](行为规范001.lean#L984) · [第 9 条 · 义务](行为规范001.lean#L988) · [10](重庆市反间谍工作条例.lean#L59) · [第 11 条 · 限定方式与履行义务](条文补录13801.lean#L215) · [第 12 条 · 任一情形](条文补录001.lean#L2241) · [第 13 条 · 立即办理](条文补录1201.lean#L481) · [第 14 条 · 条件义务](条文补录401.lean#L834) · [第 15 条 · 立即办理](条文补录1201.lean#L494) · [16](重庆市反间谍工作条例.lean#L80) · [第 17 条 · 条件义务](条文补录401.lean#L847) · [第 18 条 · 期限余量](数值规则.lean#L452) · [19](重庆市反间谍工作条例.lean#L98) · [第 20 条 · 条件义务](条文补录401.lean#L860) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L351) · [22](重庆市反间谍工作条例.lean#L113) · [第 23 条 · 义务](行为规范001.lean#L992) · [24](重庆市反间谍工作条例.lean#L129) · [第 25 条 · 条件许可行为](条文补录901.lean#L467) · [第 26 条 · 任一情形](条文补录001.lean#L2259) · [第 27 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 28 条 · 法律行政法规转致](条文补录1001.lean#L403) · [第 29 条 · 何时开始施行](条文补录001.lean#L2277) |
| [重庆市台湾同胞投资促进条例](原文/重庆市台湾同胞投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L898) · [第 3 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 4 条 · 直接负责事项](条文补录801.lean#L386) · [第 5 条 · 会同职责核对](条文补录2801.lean#L247) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 7 条 · 两条可选路径核对](条文补录5301.lean#L81) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 11 条 · 选项和选项分句分别核对](条文补录10301.lean#L92) · [第 12 条 · 主体许可行为](条文补录901.lean#L480) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 16 条 · 鼓励事项](条文补录1501.lean#L516) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L102) · [18](重庆市台湾同胞投资促进条例.lean#L11) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 20 条 · 支持事项](条文补录1501.lean#L530) · [第 21 条 · 并列三项任务](条文补录1101.lean#L884) · [22](重庆市台湾同胞投资促进条例.lean#L32) · [23](重庆市台湾同胞投资促进条例.lean#L48) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L250) · [第 25 条 · 可选行为记录](条文补录14823.lean#L12) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L264) · [第 27 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 28 条 · 并列两项任务](条文补录1101.lean#L897) · [第 29 条 · 逐项可选行为核对](条文补录7901.lean#L69) · [30](重庆市台湾同胞投资促进条例.lean#L64) · [第 31 条 · 何时开始施行](条文补录14202.lean#L336) |
| [重庆市各级人民代表大会常务委员会人事任免工作条例](原文/重庆市各级人民代表大会常务委员会人事任免工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [3](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L109) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [5](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L128) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L284) · [第 7 条 · 办理管理主体](条文补录2201.lean#L337) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L301) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L318) · [第 11 条 · 所列场合的承办核对](条文补录10601.lean#L12) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 13 条 · 决定审批主体](条文补录2201.lean#L350) · [14](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L11) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L409) · [16](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L30) · [17](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L46) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [22](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L66) · [第 23 条 · 办理管理主体](条文补录2201.lean#L363) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 29 条 · 主体许可行为](条文补录901.lean#L493) · [30](重庆市各级人民代表大会常务委员会人事任免工作条例.lean#L82) · [第 31 条 · 书面方式](条文补录1201.lean#L533) · [第 32 条 · 联名路径比例下限](条文补录11001.lean#L30) · [第 33 条 · 办理程度核对](条文补录2501.lean#L260) · [第 34 条 · 列明手段与对应事项核对](条文补录9001.lean#L101) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 36 条 · 决定审批主体](条文补录2201.lean#L376) · [第 37 条 · 何时开始施行](条文补录14202.lean#L350) |
| [重庆市哲学社会科学发展促进条例](原文/重庆市哲学社会科学发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L1109) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L623) · [第 6 条 · 分项义务](条文补录301.lean#L1125) · [7](重庆市哲学社会科学发展促进条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L1041) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 11 条 · 义务](行为规范001.lean#L1045) · [第 12 条 · 并列行为核对](条文补录2301.lean#L222) · [第 13 条 · 义务](行为规范001.lean#L1049) · [第 14 条 · 义务](行为规范001.lean#L1053) · [第 15 条 · 义务](行为规范001.lean#L1057) · [第 16 条 · 义务](行为规范001.lean#L1061) · [第 17 条 · 义务](行为规范001.lean#L1065) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 19 条 · 并列两项任务](条文补录1101.lean#L949) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 21 条 · 加强工作](条文补录1701.lean#L415) · [第 22 条 · 义务](行为规范001.lean#L1069) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 24 条 · 并列两项任务](条文补录1101.lean#L962) · [第 25 条 · 义务](行为规范001.lean#L1073) · [第 26 条 · 会同职责核对](条文补录2801.lean#L273) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 30 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 32 条 · 何时开始施行](条文补录002.lean#L43) |
| [重庆市国家教育考试条例](原文/重庆市国家教育考试条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 职责分工事项](条文补录801.lean#L431) · [第 5 条 · 并列两项任务](条文补录1101.lean#L975) · [6](重庆市国家教育考试条例.lean#L108) · [7](重庆市国家教育考试条例.lean#L11) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 9 条 · 逐项权利核对](条文补录4301.lean#L108) · [第 10 条 · 分项义务](条文补录301.lean#L1146) · [第 11 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [12](重庆市国家教育考试条例.lean#L28) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 17 条 · 期间履责分支核对](条文补录3701.lean#L264) · [第 18 条 · 分项义务](条文补录301.lean#L1166) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L286) · [第 20 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 21 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [22](重庆市国家教育考试条例.lean#L45) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 27 条 · 加强工作](条文补录1701.lean#L428) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [29](重庆市国家教育考试条例.lean#L65) · [30](重庆市国家教育考试条例.lean#L82) · [第 31 条 · 制定文件](条文补录1601.lean#L675) · [第 32 条 · 并列义务](条文补录401.lean#L899) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L546) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 38 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 39 条 · 擅自行为限制](条文补录1301.lean#L416) · [第 40 条 · 及时办理](条文补录1201.lean#L559) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 42 条 · 条内完整释义与用语一致性](条文补录19401.lean#L34) · [第 43 条 · 何时开始施行](条文补录14202.lean#L364) |
| [重庆市国防动员条例](原文/重庆市国防动员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7) | 49 | [1](重庆市国防动员条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1187) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L168) · [4](重庆市国防动员条例.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L1095) · [6](重庆市国防动员条例.lean#L41) · [第 7 条 · 分项义务](条文补录301.lean#L1203) · [8](重庆市国防动员条例.lean#L58) · [第 9 条 · 加强工作](条文补录1701.lean#L454) · [10](重庆市国防动员条例.lean#L75) · [11](重庆市国防动员条例.lean#L92) · [12](重庆市国防动员条例.lean#L109) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L688) · [14](重庆市国防动员条例.lean#L126) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 16 条 · 直接负责事项](条文补录801.lean#L446) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 18 条 · 如实提供](条文补录1201.lean#L585) · [19](重庆市国防动员条例.lean#L143) · [第 20 条 · 阶段义务](条文补录501.lean#L301) · [21](重庆市国防动员条例.lean#L158) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 23 条 · 并列四项任务](条文补录1101.lean#L988) · [24](重庆市国防动员条例.lean#L310) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 26 条 · 阶段义务](条文补录501.lean#L314) · [27](重庆市国防动员条例.lean#L174) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L320) · [29](重庆市国防动员条例.lean#L191) · [第 30 条 · 义务](行为规范001.lean#L1099) · [第 31 条 · 条件义务](条文补录401.lean#L964) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 33 条 · 义务](行为规范001.lean#L1103) · [34](重庆市国防动员条例.lean#L207) · [35](重庆市国防动员条例.lean#L222) · [第 36 条 · 两项禁止](条文补录601.lean#L820) · [37](重庆市国防动员条例.lean#L238) · [38](重庆市国防动员条例.lean#L254) · [第 39 条 · 数量下限](条文补录101.lean#L710) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L701) · [43](重庆市国防动员条例.lean#L269) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L714) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 46 条 · 罚款区间](条文补录002.lean#L104) · [第 47 条 · 罚款区间](数值规则.lean#L505) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L442) · [49](重庆市国防动员条例.lean#L285) |
| [重庆市国防教育条例](原文/重庆市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06) | 37 | [1](重庆市国防教育条例.lean#L89) · [2](重庆市国防教育条例.lean#L109) · [第 3 条 · 公民教育的权利及义务并存](条文补录32501.lean#L8) · [第 4 条 · 地方机关的辖区与机构类别](条文补录32007.lean#L9) · [第 5 条 · 教育方式结合与方针要素](条文补录32502.lean#L8) · [6](重庆市国防教育条例.lean#L130) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L625) · [第 8 条 · 所引规范类别与依据范围](条文补录32004.lean#L24) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L740) · [10](重庆市国防教育条例.lean#L11) · [11](重庆市国防教育条例.lean#L159) · [12](重庆市国防教育条例.lean#L179) · [第 13 条 · 行政区域与归属范围](条文补录32001.lean#L8) · [第 14 条 · 村居委员会职责](条文补录701.lean#L638) · [15](重庆市国防教育条例.lean#L30) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 17 条 · 所引规范类别与依据范围](条文补录32004.lean#L39) · [第 18 条 · 按并列称谓核对人员和机关范围](条文补录32008.lean#L8) · [19](重庆市国防教育条例.lean#L197) · [20](重庆市国防教育条例.lean#L46) · [第 21 条 · 数量下限](条文补录101.lean#L722) · [第 22 条 · 教育方式结合与方针要素](条文补录32502.lean#L21) · [23](重庆市国防教育条例.lean#L210) · [24](重庆市国防教育条例.lean#L228) · [第 25 条 · 地方机关的辖区与机构类别](条文补录32007.lean#L25) · [26](重庆市国防教育条例.lean#L63) · [27](重庆市国防教育条例.lean#L245) · [第 28 条 · 有关部门协作的角色与方向](条文补录32902.lean#L9) · [第 29 条 · 有关部门协作的角色与方向](条文补录32902.lean#L22) · [30](重庆市国防教育条例.lean#L260) · [31](重庆市国防教育条例.lean#L277) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 33 条 · 鼓励事项](条文补录1501.lean#L558) · [第 34 条 · 按并列称谓核对人员和机关范围](条文补录32008.lean#L29) · [35](重庆市国防教育条例.lean#L301) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 37 条 · 何时开始施行](条文补录32002.lean#L14) |
| [重庆市土地房屋权属登记条例](原文/重庆市土地房屋权属登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786) | 99 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域和事项](条文补录301.lean#L1224) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14816.lean#L12) · [第 4 条 · 另有规定例外核对](条文补录8001.lean#L176) · [第 5 条 · 并列原则核对](条文补录1401.lean#L247) · [第 6 条 · 直接负责事项](条文补录801.lean#L461) · [第 7 条 · 义务](行为规范001.lean#L1110) · [第 8 条 · 义务](行为规范001.lean#L1114) · [第 9 条 · 条件义务](条文补录401.lean#L977) · [第 10 条 · 条件许可行为](条文补录901.lean#L519) · [第 11 条 · 条件义务](条文补录401.lean#L990) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 15 条 · 条件义务](条文补录401.lean#L1003) · [第 16 条 · 报告报送要求](条文补录2401.lean#L154) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 19 条 · 条件义务](条文补录401.lean#L1016) · [第 20 条 · 条件义务](条文补录401.lean#L1029) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 22 条 · 条件许可行为](条文补录901.lean#L532) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 25 条 · 数量上限](条文补录101.lean#L736) · [第 26 条 · 义务](行为规范001.lean#L1118) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 28 条 · 阶段义务](条文补录501.lean#L327) · [第 29 条 · 完整前件与应办分支](条文补录13201.lean#L113) · [30](重庆市土地房屋权属登记条例.lean#L11) · [第 31 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 33 条 · 报告报送要求](条文补录2401.lean#L167) · [第 34 条 · 报告报送要求](条文补录2401.lean#L180) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L427) · [第 36 条 · 报告报送要求](条文补录2401.lean#L193) · [第 37 条 · 报告报送要求](条文补录2401.lean#L206) · [第 38 条 · 报告报送要求](条文补录2401.lean#L219) · [第 39 条 · 条件义务](条文补录401.lean#L1042) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 41 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L78) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 43 条 · 阶段义务](条文补录501.lean#L340) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 45 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 46 条 · 报告报送要求](条文补录2401.lean#L232) · [第 47 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 49 条 · 报告报送要求](条文补录2401.lean#L245) · [第 50 条 · 报告报送要求](条文补录2401.lean#L258) · [第 51 条 · 报告报送要求](条文补录2401.lean#L271) · [第 52 条 · 文书及材料核对](条文补录3001.lean#L142) · [第 53 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 54 条 · 报告报送要求](条文补录2401.lean#L284) · [第 55 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L207) · [第 57 条 · 报告报送要求](条文补录2401.lean#L297) · [第 58 条 · 条件义务](条文补录401.lean#L1055) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 60 条 · 日数余量](条文补录002.lean#L122) · [第 61 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 62 条 · 报告报送要求](条文补录2401.lean#L310) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 64 条 · 条件义务](条文补录401.lean#L1068) · [第 65 条 · 条件义务](条文补录401.lean#L1081) · [第 66 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 67 条 · 登记备案要求](条文补录2401.lean#L323) · [第 68 条 · 并列行为核对](条文补录2301.lean#L236) · [第 69 条 · 日数余量](条文补录002.lean#L135) · [第 70 条 · 条件许可行为](条文补录901.lean#L545) · [第 71 条 · 义务](行为规范001.lean#L1122) · [72](重庆市土地房屋权属登记条例.lean#L27) · [第 73 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 74 条 · 条件与规范方向核对](条文补录14813.lean#L11) · [第 75 条 · 书面方式](条文补录1201.lean#L598) · [第 76 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 77 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 78 条 · 任一情形](条文补录002.lean#L150) · [第 79 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 80 条 · 条件义务](条文补录401.lean#L1094) · [第 81 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 82 条 · 工作日数余量](条文补录002.lean#L166) · [第 83 条 · 完整前件与排除分支](条文补录13201.lean#L130) · [第 84 条 · 期限余量](数值规则.lean#L519) · [第 85 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 86 条 · 条件义务](条文补录401.lean#L1107) · [第 87 条 · 条件义务](条文补录401.lean#L1120) · [第 88 条 · 条件义务](条文补录401.lean#L1133) · [第 89 条 · 条件义务](条文补录401.lean#L1146) · [第 90 条 · 分句条件义务](条文补录601.lean#L846) · [第 91 条 · 公示材料内容核对](条文补录3001.lean#L155) · [第 92 条 · 条件下的两项义务](条文补录601.lean#L859) · [第 93 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 94 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 95 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 96 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 97 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 98 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 99 条 · 何时开始施行](条文补录14401.lean#L56) |
| [重庆市地方立法条例](原文/重庆市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L116) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 12 条 · 制定编制主体](条文补录2201.lean#L441) · [13](重庆市地方立法条例.lean#L11) · [第 14 条 · 条件许可行为](条文补录901.lean#L571) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 18 条 · 阶段义务](条文补录501.lean#L379) · [第 19 条 · 两条可选路径核对](条文补录5301.lean#L109) · [第 20 条 · 办理程度核对](条文补录2501.lean#L312) · [第 21 条 · 邀请职责核对](条文补录2801.lean#L325) · [第 22 条 · 分句条件义务](条文补录601.lean#L937) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 24 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 25 条 · 并列行为核对](条文补录2301.lean#L264) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L320) · [第 29 条 · 可选办理方式](条文补录3101.lean#L334) · [第 30 条 · 派员职责核对](条文补录2801.lean#L338) · [第 31 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L348) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L362) · [第 35 条 · 条件许可行为](条文补录901.lean#L584) · [第 36 条 · 条件义务](条文补录401.lean#L1263) · [第 37 条 · 并列行为核对](条文补录2301.lean#L278) · [第 38 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 39 条 · 条件许可行为](条文补录901.lean#L597) · [第 40 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 41 条 · 条件义务](条文补录401.lean#L1276) · [第 42 条 · 所据情况和办理记录](条文补录10901.lean#L114) · [第 43 条 · 经指定机关办理的程序前提](条文补录29201.lean#L80) · [第 44 条 · 派员职责核对](条文补录2801.lean#L351) · [第 45 条 · 邀请职责核对](条文补录2801.lean#L364) · [第 46 条 · 分句条件义务](条文补录601.lean#L950) · [第 47 条 · 及时办理](条文补录1201.lean#L624) · [第 48 条 · 数量下限](条文补录101.lean#L808) · [第 49 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 50 条 · 可选决策程序](条文补录3101.lean#L376) · [第 51 条 · 事前履责分支核对](条文补录3701.lean#L404) · [第 52 条 · 过半数](条文补录101.lean#L819) · [第 53 条 · 可选办理方式](条文补录3101.lean#L390) · [第 54 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 55 条 · 文书及材料核对](条文补录3001.lean#L168) · [第 56 条 · 过半数](条文补录101.lean#L834) · [第 57 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 58 条 · 及时办理](条文补录1201.lean#L637) · [第 59 条 · 及时办理](条文补录1201.lean#L650) · [第 60 条 · 明示记载内容核对](条文补录3001.lean#L181) · [第 61 条 · 期限余量](数值规则.lean#L563) · [第 62 条 · 择一事由和适用性核对](条文补录7901.lean#L108) · [第 63 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 64 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 65 条 · 所据情况和办理记录](条文补录10901.lean#L131) · [第 66 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 67 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 68 条 · 过半数](条文补录101.lean#L849) · [第 69 条 · 地方解释的效力层级](条文补录18601.lean#L76) · [第 70 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 71 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L45) · [第 72 条 · 主体许可行为](条文补录901.lean#L610) · [第 73 条 · 条件义务](条文补录401.lean#L1289) · [第 74 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 75 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 76 条 · 条件义务](条文补录401.lean#L1302) · [第 77 条 · 日数余量](条文补录002.lean#L271) · [第 78 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 79 条 · 义务](行为规范002.lean#L31) · [第 80 条 · 所据情况和办理记录](条文补录10901.lean#L148) · [第 81 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 82 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 83 条 · 列明范围的单向归入](条文补录19401.lean#L52) · [第 84 条 · 制定编制主体](条文补录2201.lean#L454) · [第 85 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 86 条 · 何时开始施行](条文补录002.lean#L285) |
| [重庆市地方金融条例](原文/重庆市地方金融条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L164) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 义务](行为规范002.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 义务](行为规范002.lean#L42) · [第 7 条 · 义务](行为规范002.lean#L46) · [第 8 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L663) · [第 11 条 · 期限余量](数值规则.lean#L576) · [第 12 条 · 义务](行为规范002.lean#L50) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L124) · [第 14 条 · 清单禁止适用](条文补录2001.lean#L265) · [第 15 条 · 义务](行为规范002.lean#L54) · [第 16 条 · 义务](行为规范002.lean#L58) · [第 17 条 · 条件义务](条文补录401.lean#L1315) · [第 18 条 · 义务](行为规范002.lean#L62) · [第 19 条 · 义务](行为规范002.lean#L66) · [第 20 条 · 义务](行为规范002.lean#L70) · [第 21 条 · 数量下限](条文补录101.lean#L862) · [第 22 条 · 义务](行为规范002.lean#L74) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 24 条 · 义务](行为规范002.lean#L78) · [第 25 条 · 并列三项任务](条文补录1101.lean#L1092) · [第 26 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L963) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 32 条 · 条件义务](条文补录401.lean#L1328) · [第 33 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 34 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L27) · [第 35 条 · 指定主体共同办理的核对](条文补录13901.lean#L146) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 37 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [39](重庆市地方金融条例.lean#L11) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 41 条 · 义务](行为规范002.lean#L82) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 43 条 · 罚款区间](条文补录002.lean#L298) · [第 44 条 · 罚款区间](条文补录002.lean#L312) · [第 45 条 · 罚款区间](条文补录002.lean#L326) · [第 46 条 · 罚款区间](条文补录002.lean#L339) · [第 47 条 · 罚款区间](条文补录002.lean#L353) · [第 48 条 · 罚款区间](条文补录002.lean#L366) · [第 49 条 · 罚款上限](条文补录101.lean#L880) · [第 50 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 51 条 · 何时开始施行](条文补录002.lean#L379) |
| [重庆市地质灾害防治条例](原文/重庆市地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee) | 55 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L206) · [3](重庆市地质灾害防治条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 6 条 · 加强工作](条文补录1701.lean#L480) · [第 7 条 · 职责分工事项](条文补录801.lean#L521) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L779) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 10 条 · 义务](行为规范002.lean#L89) · [第 11 条 · 普遍禁止](条文补录701.lean#L716) · [第 12 条 · 加强工作](条文补录1701.lean#L493) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 14 条 · 指定主体共同办理的核对](条文补录13901.lean#L163) · [第 15 条 · 义务](行为规范002.lean#L93) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 19 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 20 条 · 义务](行为规范002.lean#L97) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L300) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L839) · [第 24 条 · 及时办理](条文补录1201.lean#L676) · [第 25 条 · 义务](行为规范002.lean#L101) · [第 26 条 · 及时办理](条文补录1201.lean#L689) · [27](重庆市地质灾害防治条例.lean#L27) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 29 条 · 当时履责分支核对](条文补录3701.lean#L432) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 31 条 · 义务](行为规范002.lean#L105) · [第 32 条 · 组织活动](条文补录1701.lean#L506) · [第 33 条 · 组织职责核对](条文补录2801.lean#L377) · [第 34 条 · 条件义务](条文补录401.lean#L1341) · [第 35 条 · 阶段义务](条文补录501.lean#L392) · [第 36 条 · 及时办理](条文补录1201.lean#L715) · [第 37 条 · 阶段义务](条文补录501.lean#L405) · [第 38 条 · 分句条件义务](条文补录601.lean#L976) · [第 39 条 · 阶段义务](条文补录501.lean#L418) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 41 条 · 组织实施主体](条文补录2201.lean#L467) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L728) · [第 43 条 · 标准规范核对](条文补录1401.lean#L286) · [第 44 条 · 条件义务](条文补录401.lean#L1354) · [第 45 条 · 阶段义务](条文补录501.lean#L431) · [第 46 条 · 禁止](行为规范002.lean#L109) · [第 47 条 · 可选办理方式](条文补录3101.lean#L404) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 49 条 · 罚款区间](条文补录002.lean#L392) · [第 50 条 · 罚款区间](数值规则.lean#L602) · [第 51 条 · 罚款区间](条文补录002.lean#L407) · [第 52 条 · 罚款上限](条文补录101.lean#L891) · [第 53 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L119) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 55 条 · 何时开始施行](条文补录002.lean#L420) |
| [重庆市城乡居民最低生活保障条例](原文/重庆市城乡居民最低生活保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 各级职责](条文补录701.lean#L729) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 7 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 8 条 · 鼓励事项](条文补录1501.lean#L572) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 11 条 · 可选行为记录](条文补录15004.lean#L12) · [12](重庆市城乡居民最低生活保障条例.lean#L11) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 14 条 · 条件义务](条文补录401.lean#L1367) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 16 条 · 如实提供](条文补录1201.lean#L741) · [第 17 条 · 分句条件义务](条文补录601.lean#L989) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 19 条 · 期限余量](数值规则.lean#L615) · [20](重庆市城乡居民最低生活保障条例.lean#L26) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 22 条 · 条件下的两项禁止](条文补录601.lean#L1002) · [第 23 条 · 可选办理方式](条文补录3101.lean#L418) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 25 条 · 分项义务](条文补录301.lean#L1272) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 28 条 · 条件义务](条文补录401.lean#L1380) · [第 29 条 · 列举情形之一](条文补录301.lean#L1292) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L742) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L446) · [第 34 条 · 及时办理](条文补录1201.lean#L754) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 36 条 · 倍数罚款](条文补录101.lean#L902) · [第 37 条 · 罚款区间](条文补录002.lean#L433) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 39 条 · 何时开始施行](条文补录002.lean#L447) |
| [重庆市城乡规划条例](原文/重庆市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238) | 98 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L1311) · [第 3 条 · 普遍义务](条文补录701.lean#L755) · [第 4 条 · 实际情况和需要核对](条文补录7401.lean#L296) · [第 5 条 · 并列原则核对](条文补录1401.lean#L312) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 7 条 · 办理管理主体](条文补录2201.lean#L480) · [第 8 条 · 直接负责事项](条文补录801.lean#L551) · [第 9 条 · 义务](行为规范002.lean#L116) · [第 10 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 11 条 · 及时办理](条文补录1201.lean#L767) · [第 12 条 · 义务](行为规范002.lean#L120) · [第 13 条 · 组织实施主体](条文补录2201.lean#L493) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 16 条 · 制定编制主体](条文补录2201.lean#L506) · [第 17 条 · 主体许可行为](条文补录901.lean#L623) · [第 18 条 · 阶段义务](条文补录501.lean#L444) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 20 条 · 依法履行事项核对](条文补录5501.lean#L68) · [第 21 条 · 义务](行为规范002.lean#L124) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 23 条 · 制定文件](条文补录1601.lean#L818) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 25 条 · 分句条件义务](条文补录601.lean#L1015) · [第 26 条 · 禁令和义务分句分别核对](条文补录10301.lean#L124) · [第 27 条 · 条件义务](条文补录401.lean#L1393) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 29 条 · 数量下限](条文补录101.lean#L916) · [第 30 条 · 阶段义务](条文补录501.lean#L457) · [第 31 条 · 规定要求核对](条文补录1401.lean#L325) · [第 32 条 · 义务](行为规范002.lean#L128) · [第 33 条 · 统筹职责核对](条文补录2801.lean#L390) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 35 条 · 办理程度核对](条文补录2501.lean#L338) · [第 36 条 · 并列行为核对](条文补录2301.lean#L292) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 38 条 · 义务](行为规范002.lean#L132) · [第 39 条 · 组织实施主体](条文补录2201.lean#L519) · [第 40 条 · 组织实施主体](条文补录2201.lean#L532) · [第 41 条 · 制定文件](条文补录1601.lean#L831) · [第 42 条 · 规定要求核对](条文补录1401.lean#L338) · [第 43 条 · 主体许可行为](条文补录901.lean#L636) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 45 条 · 条内完整释义与用语一致性](条文补录19401.lean#L74) · [第 46 条 · 工作日数余量](条文补录002.lean#L460) · [第 47 条 · 工作日数余量](条文补录002.lean#L481) · [第 48 条 · 工作日数余量](条文补录002.lean#L499) · [49](重庆市城乡规划条例.lean#L11) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 51 条 · 义务限定核对·行为方式](条文补录10001.lean#L54) · [第 52 条 · 义务与禁止](条文补录601.lean#L1028) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 55 条 · 期限余量](数值规则.lean#L629) · [第 56 条 · 数量上限](条文补录101.lean#L928) · [第 57 条 · 加强工作](条文补录1701.lean#L519) · [第 58 条 · 工作日数余量](条文补录002.lean#L520) · [第 59 条 · 工作日数余量](条文补录002.lean#L540) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 61 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 62 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 63 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 64 条 · 数量上限](条文补录101.lean#L943) · [第 65 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 66 条 · 工作日数余量](条文补录002.lean#L558) · [第 67 条 · 规定要求核对](条文补录1401.lean#L351) · [第 68 条 · 义务](行为规范002.lean#L136) · [第 69 条 · 工作日数余量](条文补录002.lean#L575) · [第 70 条 · 义务](行为规范002.lean#L140) · [第 71 条 · 义务](行为规范002.lean#L144) · [第 72 条 · 义务](行为规范002.lean#L148) · [第 73 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 74 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 75 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 76 条 · 数量下限](条文补录101.lean#L959) · [第 77 条 · 条件义务](条文补录401.lean#L1406) · [第 78 条 · 义务](行为规范002.lean#L152) · [第 79 条 · 义务](行为规范002.lean#L156) · [第 80 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 81 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 82 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 83 条 · 条件许可行为](条文补录901.lean#L649) · [第 84 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 85 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 86 条 · 倍数罚款](条文补录101.lean#L974) · [第 87 条 · 罚款区间](条文补录002.lean#L592) · [第 88 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 89 条 · 罚款区间](条文补录002.lean#L610) · [第 90 条 · 倍数罚款](条文补录101.lean#L988) · [第 91 条 · 条件许可行为](条文补录901.lean#L662) · [第 92 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 93 条 · 条件义务](条文补录401.lean#L1419) · [第 94 条 · 数量下限](条文补录101.lean#L1007) · [第 95 条 · 工作日数余量](条文补录002.lean#L624) · [第 96 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 97 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 98 条 · 何时开始施行](条文补录14202.lean#L406) |
| [重庆市城市房地产开发经营管理条例](原文/重庆市城市房地产开发经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L144) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L283) · [第 12 条 · 分句条件义务](条文补录601.lean#L1054) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 15 条 · 义务](行为规范002.lean#L289) · [第 16 条 · 日数余量](条文补录002.lean#L796) · [第 17 条 · 义务](行为规范002.lean#L293) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L896) · [第 19 条 · 并列行为核对](条文补录2301.lean#L320) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 21 条 · 条件禁止](条文补录401.lean#L1562) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L819) · [第 23 条 · 分项义务](条文补录301.lean#L1365) · [第 24 条 · 数量下限](条文补录101.lean#L1097) · [第 25 条 · 全部条件](条文补录002.lean#L811) · [第 26 条 · 期限余量](数值规则.lean#L674) · [第 27 条 · 全部条件](条文补录002.lean#L828) · [第 28 条 · 日数余量](条文补录002.lean#L846) · [第 29 条 · 阶段义务](条文补录501.lean#L496) · [第 30 条 · 义务](行为规范002.lean#L297) · [31](重庆市城市房地产开发经营管理条例.lean#L11) · [第 32 条 · 义务](行为规范002.lean#L301) · [第 33 条 · 义务](行为规范002.lean#L305) · [第 34 条 · 义务](行为规范002.lean#L309) · [第 35 条 · 责令改正主体](条文补录2201.lean#L571) · [第 36 条 · 罚款区间](条文补录002.lean#L860) · [第 37 条 · 罚款区间](条文补录002.lean#L873) · [第 38 条 · 罚款区间](条文补录002.lean#L886) · [第 39 条 · 罚款区间](条文补录002.lean#L900) · [第 40 条 · 任一情形](条文补录002.lean#L914) · [第 41 条 · 罚款区间](条文补录002.lean#L930) · [第 42 条 · 罚款区间](条文补录002.lean#L943) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 45 条 · 何时开始施行](条文补录14202.lean#L448) |
| [重庆市基层法律服务条例](原文/重庆市基层法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1478) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L772) · [第 5 条 · 普遍禁止](条文补录701.lean#L768) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L165) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 8 条 · 逐项履行和适用性核对](条文补录7901.lean#L162) · [第 9 条 · 日数余量](条文补录002.lean#L1273) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L263) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L102) · [第 12 条 · 条件义务](条文补录401.lean#L1666) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 15 条 · 逐项权限核对](条文补录4301.lean#L172) · [第 16 条 · 分句条件义务](条文补录601.lean#L1132) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 18 条 · 行使条件与完整事项](条文补录2101.lean#L389) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L432) · [20](重庆市基层法律服务条例.lean#L11) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 22 条 · 并列禁止记录核对](条文补录10101.lean#L112) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L188) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L884) · [第 26 条 · 数量下限](条文补录101.lean#L1139) · [第 27 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 28 条 · 逐项履行核对](条文补录4301.lean#L204) · [第 29 条 · 日数余量](条文补录002.lean#L1286) · [第 30 条 · 期限余量](数值规则.lean#L715) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 33 条 · 禁止行为与对象同案核对](条文补录7601.lean#L412) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L935) · [第 36 条 · 义务](行为规范002.lean#L370) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 38 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L463) · [第 40 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L291) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L305) · [第 43 条 · 罚款上限](条文补录101.lean#L1153) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 45 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L147) · [第 46 条 · 条件许可行为](条文补录901.lean#L675) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 48 条 · 倍数罚款](条文补录101.lean#L1172) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 50 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 51 条 · 何时开始施行](条文补录14202.lean#L476) |
| [重庆市失业保险条例](原文/重庆市失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 3 条 · 明文义务的履行记录](条文补录19201.lean#L45) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L1013) · [第 5 条 · 直接负责事项](条文补录801.lean#L671) · [第 6 条 · 义务](行为规范002.lean#L541) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 8 条 · 义务](行为规范002.lean#L545) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [10](重庆市失业保险条例.lean#L11) · [第 11 条 · 义务](行为规范002.lean#L549) · [第 12 条 · 期限余量](数值规则.lean#L769) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L476) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L471) · [第 15 条 · 制定编制主体](条文补录2201.lean#L597) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L252) · [第 17 条 · 权利行使正反记录核对](条文补录9701.lean#L812) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 19 条 · 列举情形择一核对](条文补录4201.lean#L333) · [第 20 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L505) · [第 21 条 · 工作日数余量](条文补录002.lean#L1753) · [22](重庆市失业保险条例.lean#L23) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 24 条 · 计量要求的包含式上限](条文补录11701.lean#L11) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [26](重庆市失业保险条例.lean#L35) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 28 条 · 前件和对应事项之同时办理](条文补录19501.lean#L170) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 30 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L164) · [第 31 条 · 罚款区间](条文补录002.lean#L1767) · [第 32 条 · 罚款区间](条文补录002.lean#L1780) · [第 33 条 · 罚款区间](条文补录002.lean#L1796) · [第 34 条 · 倍数罚款](条文补录101.lean#L1246) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L347) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L361) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 41 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 42 条 · 条件义务](条文补录401.lean#L1783) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L266) · [第 44 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 46 条 · 何时开始施行](条文补录14202.lean#L532) |
| [重庆市妇女权益保障条例](原文/重庆市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L499) · [第 3 条 · 依规办理核对](条文补录3801.lean#L96) · [第 4 条 · 并列义务](条文补录401.lean#L1796) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 7 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 10 条 · 阶段义务](条文补录501.lean#L548) · [第 11 条 · 加强工作](条文补录1701.lean#L571) · [第 12 条 · 比例下限](条文补录101.lean#L1260) · [13](重庆市妇女权益保障条例.lean#L11) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 15 条 · 阶段义务](条文补录501.lean#L561) · [第 16 条 · 义务](行为规范002.lean#L556) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 18 条 · 义务](行为规范002.lean#L560) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L715) · [20](重庆市妇女权益保障条例.lean#L24) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 22 条 · 义务](行为规范002.lean#L564) · [第 23 条 · 义务](行为规范002.lean#L568) · [第 24 条 · 义务](行为规范002.lean#L572) · [第 25 条 · 义务](行为规范002.lean#L576) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 27 条 · 条件义务](条文补录401.lean#L1809) · [第 28 条 · 阶段禁止](条文补录501.lean#L574) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 30 条 · 义务](行为规范002.lean#L580) · [第 31 条 · 各级职责](条文补录701.lean#L794) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L806) · [36](重庆市妇女权益保障条例.lean#L42) · [第 37 条 · 并列禁止记录核对](条文补录10101.lean#L132) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 39 条 · 单独分句中的禁止行为](条文补录16401.lean#L173) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 41 条 · 正向行为及其限定核对](条文补录14828.lean#L28) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 43 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 44 条 · 明列依据与可选行为核对](条文补录7401.lean#L326) · [第 45 条 · 首项明确行为的行使权利](条文补录18401.lean#L96) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 48 条 · 禁止行为与对象同案核对](条文补录7601.lean#L492) · [第 49 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L181) · [第 50 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 51 条 · 普遍禁止](条文补录701.lean#L807) · [第 52 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 53 条 · 处理依据转引核对](条文补录13701.lean#L155) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 55 条 · 追责前提及认定核对](条文补录13701.lean#L173) · [第 56 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 58 条 · 何时开始施行](条文补录002.lean#L1809) |
| [重庆市安全生产条例](原文/重庆市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L198) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L429) · [第 5 条 · 加强工作](条文补录1701.lean#L584) · [第 6 条 · 直接负责事项](条文补录801.lean#L686) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 8 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L73) · [第 9 条 · 义务](行为规范002.lean#L587) · [第 10 条 · 义务](行为规范002.lean#L591) · [11](重庆市安全生产条例.lean#L11) · [第 12 条 · 义务](行为规范002.lean#L595) · [第 13 条 · 义务](行为规范002.lean#L599) · [第 14 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 15 条 · 分句条件禁止](条文补录601.lean#L1288) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 18 条 · 分句条件义务](条文补录601.lean#L1301) · [第 19 条 · 分项义务](条文补录301.lean#L1593) · [第 20 条 · 分项义务](条文补录301.lean#L1616) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L962) · [第 22 条 · 义务](行为规范002.lean#L603) · [第 23 条 · 义务](行为规范002.lean#L607) · [第 24 条 · 义务](行为规范002.lean#L611) · [第 25 条 · 义务](行为规范002.lean#L615) · [第 26 条 · 分项义务](条文补录301.lean#L1635) · [第 27 条 · 分句条件义务](条文补录601.lean#L1314) · [第 28 条 · 两项禁止](条文补录601.lean#L1327) · [第 29 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 32 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 33 条 · 义务](行为规范002.lean#L619) · [第 34 条 · 阶段义务](条文补录501.lean#L587) · [第 35 条 · 条件义务](条文补录401.lean#L1822) · [第 36 条 · 禁止](行为规范002.lean#L623) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 38 条 · 完整引文语境下的履行义务](条文补录17801.lean#L119) · [第 39 条 · 分项义务](条文补录301.lean#L1655) · [40](重庆市安全生产条例.lean#L32) · [第 41 条 · 义务](行为规范002.lean#L627) · [第 42 条 · 条件义务](条文补录402.lean#L15) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 44 条 · 加强工作](条文补录1701.lean#L597) · [第 45 条 · 义务](行为规范002.lean#L631) · [第 46 条 · 报请办理环节与受文机关](条文补录29201.lean#L98) · [第 47 条 · 另有规定援引核对](条文补录8001.lean#L281) · [第 48 条 · 义务](行为规范002.lean#L635) · [第 49 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 50 条 · 义务](行为规范002.lean#L639) · [第 51 条 · 并列义务](条文补录402.lean#L28) · [第 52 条 · 及时办理](条文补录1201.lean#L975) · [第 53 条 · 鼓励事项](条文补录1501.lean#L684) · [第 54 条 · 义务](行为规范002.lean#L643) · [第 55 条 · 阶段义务](条文补录501.lean#L600) · [第 56 条 · 期限余量](数值规则.lean#L784) · [第 57 条 · 配合职责核对](条文补录2801.lean#L429) · [第 58 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 59 条 · 罚款区间](条文补录002.lean#L1822) · [第 60 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 61 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L191) · [第 62 条 · 罚款区间](条文补录002.lean#L1835) · [第 63 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 64 条 · 义务](行为规范002.lean#L647) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 66 条 · 明示主体的整句选择办理](条文补录14901.lean#L130) · [第 67 条 · 何时开始施行](条文补录002.lean#L1860) |
| [重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则](原文/重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7) | 65 | [1](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L11) · [2](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L26) · [3](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L41) · [第 4 条 · 年满周岁](条文补录101.lean#L1290) · [5](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L72) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 7 条 · 明示预算列入核对](条文补录12101.lean#L59) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 9 条 · 条件义务](条文补录402.lean#L41) · [第 10 条 · 及时办理](条文补录1201.lean#L1027) · [第 11 条 · 实际情况和需要核对](条文补录7401.lean#L341) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 13 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 14 条 · 数量上限](条文补录101.lean#L1302) · [第 15 条 · 决定审批主体](条文补录2201.lean#L610) · [第 16 条 · 期限余量](数值规则.lean#L802) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [18](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L87) · [19](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L102) · [第 20 条 · 两条可选路径核对](条文补录5301.lean#L123) · [21](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L118) · [第 22 条 · 同一记录可选事项核对](条文补录6701.lean#L475) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L571) · [第 24 条 · 分句条件义务](条文补录601.lean#L1340) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L586) · [26](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L133) · [27](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L148) · [28](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L169) · [第 29 条 · 公示公开要求](条文补录2401.lean#L388) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 31 条 · 日数余量](条文补录002.lean#L1886) · [第 32 条 · 主体许可行为](条文补录901.lean#L792) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L589) · [第 35 条 · 公示公开要求](条文补录2401.lean#L401) · [第 36 条 · 数量下限](条文补录101.lean#L1318) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L852) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 39 条 · 决定审批主体](条文补录2201.lean#L623) · [第 40 条 · 当时履责分支核对](条文补录3701.lean#L600) · [第 41 条 · 义务](行为规范002.lean#L681) · [第 42 条 · 条件许可行为](条文补录901.lean#L805) · [第 43 条 · 条件义务](条文补录402.lean#L54) · [第 44 条 · 数量上限](条文补录101.lean#L1330) · [45](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L184) · [第 46 条 · 指定事件之后的办理记录](条文补录13601.lean#L42) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L897) · [48](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L205) · [49](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L228) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L872) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 52 条 · 禁止](行为规范002.lean#L685) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 54 条 · 主体权利行使](条文补录901.lean#L818) · [第 55 条 · 比例下限](条文补录101.lean#L1341) · [第 56 条 · 过半数](条文补录101.lean#L1358) · [57](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L253) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 59 条 · 主体许可行为](条文补录901.lean#L831) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 62 条 · 普遍禁止](条文补录701.lean#L833) · [63](重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则.lean#L268) · [第 64 条 · 及时办理](条文补录1201.lean#L1040) · [第 65 条 · 何时开始施行](条文补录14202.lean#L546) |
| [重庆市实施《中华人民共和国农业技术推广法》办法](原文/重庆市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab) | 40 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 分项义务](条文补录301.lean#L1781) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L726) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L216) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [9](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L128) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L555) · [第 11 条 · 层级职责核对](条文补录4701.lean#L28) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L317) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L356) · [15](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 16 条 · 阶段义务](条文补录501.lean#L678) · [17](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L37) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 19 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L159) · [20](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L57) · [21](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L78) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 23 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L556) · [第 25 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 28 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 29 条 · 完整引文语境下的行使权利](条文补录17801.lean#L155) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L67) · [31](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L146) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 33 条 · 数量下限](条文补录101.lean#L1389) · [34](重庆市实施《中华人民共和国农业技术推广法》办法.lean#L99) · [第 35 条 · 同版引条前件](条文补录10201.lean#L66) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 37 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L209) · [第 38 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L215) · [第 39 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 40 条 · 何时开始施行](条文补录14202.lean#L560) |
| [重庆市实施《中华人民共和国国家通用语言文字法》办法](原文/重庆市实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 规定要求核对](条文补录1401.lean#L429) · [第 3 条 · 将字限定与同案行为核对](条文补录8101.lean#L131) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [5](重庆市实施《中华人民共和国国家通用语言文字法》办法.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1117) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L662) · [8](重庆市实施《中华人民共和国国家通用语言文字法》办法.lean#L29) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L680) · [10](重庆市实施《中华人民共和国国家通用语言文字法》办法.lean#L47) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L698) · [第 13 条 · 标准规范核对](条文补录1401.lean#L442) · [14](重庆市实施《中华人民共和国国家通用语言文字法》办法.lean#L85) · [第 15 条 · 依法履行事项核对](条文补录5501.lean#L138) · [第 16 条 · 何时开始施行](条文补录14202.lean#L588) |
| [重庆市实施《中华人民共和国国旗法》办法](原文/重庆市实施《中华人民共和国国旗法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798) | 26 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L1921) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L716) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L221) · [第 5 条 · 义务](行为规范002.lean#L796) · [第 6 条 · 标准规范核对](条文补录1401.lean#L455) · [第 7 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 8 条 · 分句条件义务](条文补录601.lean#L1509) · [第 9 条 · 条件许可行为](条文补录901.lean#L961) · [第 10 条 · 条件许可行为](条文补录901.lean#L974) · [第 11 条 · 条件义务](条文补录402.lean#L366) · [第 12 条 · 主体许可行为](条文补录901.lean#L987) · [第 13 条 · 同句分段核对义务与义务](条文补录13001.lean#L66) · [第 14 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L79) · [第 15 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L48) · [第 16 条 · 在字限定与同案行为核对](条文补录8101.lean#L146) · [第 17 条 · 禁止行为](条文补录002.lean#L2237) · [第 18 条 · 分句条件义务](条文补录601.lean#L1522) · [第 19 条 · 义务](行为规范002.lean#L800) · [第 20 条 · 罚款区间](数值规则.lean#L884) · [第 21 条 · 责令事项核对](条文补录2601.lean#L138) · [第 22 条 · 罚款区间](条文补录002.lean#L2255) · [第 23 条 · 罚款区间](条文补录002.lean#L2268) · [24](重庆市实施《中华人民共和国国旗法》办法.lean#L11) · [第 25 条 · 追责前提及认定核对](条文补录13701.lean#L209) · [第 26 条 · 何时开始施行](条文补录14202.lean#L602) |
| [重庆市实施《中华人民共和国教师法》办法](原文/重庆市实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9) | 24 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 可选事项正反记录核对](条文补录9701.lean#L912) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 4 条 · 各级职责](条文补录701.lean#L898) · [第 5 条 · 明示途径核对](条文补录2701.lean#L350) · [第 6 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [7](重庆市实施《中华人民共和国教师法》办法.lean#L11) · [8](重庆市实施《中华人民共和国教师法》办法.lean#L34) · [第 9 条 · 各级职责](条文补录701.lean#L911) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L236) · [第 11 条 · 县级以上职责](条文补录701.lean#L924) · [12](重庆市实施《中华人民共和国教师法》办法.lean#L59) · [第 13 条 · 普遍禁止](条文补录701.lean#L937) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 15 条 · 普遍禁止](条文补录701.lean#L950) · [第 16 条 · 周期办理](条文补录1201.lean#L1196) · [17](重庆市实施《中华人民共和国教师法》办法.lean#L77) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L752) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L312) · [20](重庆市实施《中华人民共和国教师法》办法.lean#L102) · [第 21 条 · 列举情形之一](条文补录301.lean#L1937) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 24 条 · 何时开始施行](条文补录14202.lean#L616) |
| [重庆市实施《中华人民共和国母婴保健法》办法](原文/重庆市实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [2](重庆市实施《中华人民共和国母婴保健法》办法.lean#L11) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 4 条 · 机构身份与职责记录](条文补录14822.lean#L10) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L811) · [第 6 条 · 指定主体实际经办的核对](条文补录14820.lean#L10) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 8 条 · 义务](行为规范002.lean#L860) · [第 9 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L481) · [第 11 条 · 义务](行为规范002.lean#L864) · [第 12 条 · 条件许可行为](条文补录901.lean#L1013) · [第 13 条 · 期限余量](数值规则.lean#L939) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1289) · [15](重庆市实施《中华人民共和国母婴保健法》办法.lean#L27) · [第 16 条 · 任一情形](条文补录002.lean#L2451) · [17](重庆市实施《中华人民共和国母婴保健法》办法.lean#L54) · [第 18 条 · 文书及材料核对](条文补录3001.lean#L311) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L350) · [第 20 条 · 条件义务](条文补录402.lean#L431) · [第 21 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L317) · [第 22 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 23 条 · 单独分句中的禁止行为](条文补录16401.lean#L227) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 25 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L828) · [26](重庆市实施《中华人民共和国母婴保健法》办法.lean#L68) · [第 27 条 · 指定主体实际经办的核对](条文补录14820.lean#L27) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 29 条 · 义务](行为规范002.lean#L868) · [第 30 条 · 直接负责事项](条文补录801.lean#L806) · [第 31 条 · 条件义务](条文补录402.lean#L444) · [第 32 条 · 分类列举的正向归入](条文补录21201.lean#L144) · [第 33 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 34 条 · 标准规范核对](条文补录1401.lean#L468) · [第 35 条 · 并列行为核对](条文补录2301.lean#L432) · [第 36 条 · 并列公开核对](条文补录2301.lean#L446) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 38 条 · 分工和明示地域核对](条文补录6801.lean#L205) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L770) · [第 40 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 42 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L281) · [第 43 条 · 限期指令核对](条文补录2601.lean#L166) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 45 条 · 条件许可行为](条文补录14826.lean#L12) · [第 46 条 · 制定编制主体](条文补录2201.lean#L688) · [第 47 条 · 何时开始施行](条文补录14202.lean#L644) |
| [重庆市实施《中华人民共和国民族区域自治法》办法](原文/重庆市实施《中华人民共和国民族区域自治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428) | 43 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L318) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L284) · [第 4 条 · 义务](行为规范002.lean#L875) · [第 5 条 · 义务](行为规范002.lean#L879) · [第 6 条 · 指定主体实际经办的核对](条文补录14820.lean#L44) · [第 7 条 · 单独分句中的选择办理](条文补录16401.lean#L245) · [第 8 条 · 义务](行为规范002.lean#L883) · [第 9 条 · 义务](行为规范002.lean#L887) · [第 10 条 · 支持职责核对](条文补录2801.lean#L468) · [第 11 条 · 义务](行为规范002.lean#L891) · [第 12 条 · 分句条件义务](条文补录601.lean#L1561) · [第 13 条 · 义务](行为规范002.lean#L895) · [第 14 条 · 义务](行为规范002.lean#L899) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L263) · [第 16 条 · 义务](行为规范002.lean#L903) · [第 17 条 · 义务限定核对·原则要求](条文补录10001.lean#L222) · [第 18 条 · 义务](行为规范002.lean#L907) · [第 19 条 · 义务](行为规范002.lean#L911) · [第 20 条 · 义务](行为规范002.lean#L915) · [第 21 条 · 义务](行为规范002.lean#L919) · [第 22 条 · 机构身份与应办事项记录](条文补录14822.lean#L28) · [第 23 条 · 明列依据与可选行为核对](条文补录7401.lean#L431) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 25 条 · 义务](行为规范002.lean#L923) · [第 26 条 · 义务](行为规范002.lean#L927) · [第 27 条 · 义务](行为规范002.lean#L931) · [第 28 条 · 义务](行为规范002.lean#L935) · [第 29 条 · 义务](行为规范002.lean#L939) · [第 30 条 · 义务](行为规范002.lean#L943) · [第 31 条 · 义务](行为规范002.lean#L947) · [第 32 条 · 指导帮助职责核对](条文补录2801.lean#L481) · [第 33 条 · 义务](行为规范002.lean#L951) · [第 34 条 · 义务](行为规范002.lean#L955) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L494) · [第 36 条 · 义务](行为规范002.lean#L959) · [第 37 条 · 义务](行为规范002.lean#L963) · [第 38 条 · 阶段义务](条文补录501.lean#L717) · [第 39 条 · 义务](行为规范002.lean#L967) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 41 条 · 责令事项及前提核对](条文补录14809.lean#L29) · [42](重庆市实施《中华人民共和国民族区域自治法》办法.lean#L11) · [第 43 条 · 何时开始施行](条文补录002.lean#L2471) |
| [重庆市实施《中华人民共和国水土保持法》办法](原文/重庆市实施《中华人民共和国水土保持法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384) | 43 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L1957) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 直接负责事项](条文补录801.lean#L821) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1156) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L1169) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L976) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 9 条 · 义务](行为规范002.lean#L974) · [第 10 条 · 义务](行为规范002.lean#L978) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L845) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L363) · [第 13 条 · 登记备案要求](条文补录2401.lean#L453) · [第 14 条 · 并列行为核对](条文补录2301.lean#L460) · [第 15 条 · 加强工作](条文补录1701.lean#L636) · [第 16 条 · 鼓励支持职责核对](条文补录2801.lean#L507) · [第 17 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L862) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 19 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 21 条 · 条件义务](条文补录402.lean#L457) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L740) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L754) · [第 25 条 · 义务和义务分句分别核对](条文补录10301.lean#L172) · [第 26 条 · 并列行为核对](条文补录2301.lean#L474) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L446) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L572) · [第 29 条 · 义务](行为规范002.lean#L982) · [第 30 条 · 义务](行为规范002.lean#L986) · [第 31 条 · 主体许可行为](条文补录901.lean#L1026) · [第 32 条 · 会同分工核对](条文补录4401.lean#L28) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L768) · [34](重庆市实施《中华人民共和国水土保持法》办法.lean#L11) · [第 35 条 · 加强工作](条文补录1701.lean#L649) · [第 36 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L1182) · [第 38 条 · 周期办理](条文补录1201.lean#L1209) · [第 39 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 40 条 · 罚款区间](数值规则.lean#L953) · [第 41 条 · 罚款上限](条文补录101.lean#L1562) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 43 条 · 何时开始施行](条文补录14202.lean#L658) |
| [重庆市实施《中华人民共和国渔业法》办法](原文/重庆市实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73) | 43 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L114) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1195) · [第 4 条 · 适用语境与选择办理](条文补录13801.lean#L589) · [第 5 条 · 禁止](行为规范002.lean#L993) · [第 6 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 7 条 · 条件义务](条文补录402.lean#L470) · [第 8 条 · 期限余量](数值规则.lean#L966) · [第 9 条 · 并列原则核对](条文补录1401.lean#L481) · [第 10 条 · 可选行为及其限定核对](条文补录7601.lean#L604) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 12 条 · 条件义务](条文补录402.lean#L483) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L68) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L251) · [第 16 条 · 立即办理](条文补录1201.lean#L1222) · [第 17 条 · 分句条件义务](条文补录601.lean#L1574) · [第 18 条 · 必经手续要求](条文补录14807.lean#L13) · [第 19 条 · 义务](行为规范002.lean#L997) · [第 20 条 · 办理管理主体](条文补录2201.lean#L701) · [第 21 条 · 义务](行为规范002.lean#L1001) · [第 22 条 · 逐项可选行为核对](条文补录7901.lean#L212) · [第 23 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 24 条 · 义务](行为规范002.lean#L1005) · [第 25 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 26 条 · 批准或同意等前提](条文补录501.lean#L730) · [第 27 条 · 并列行为核对](条文补录2301.lean#L488) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [29](重庆市实施《中华人民共和国渔业法》办法.lean#L11) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L281) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 32 条 · 条件义务](条文补录402.lean#L496) · [第 33 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 34 条 · 单独分句中的禁止行为](条文补录16401.lean#L299) · [第 35 条 · 任一情形](条文补录002.lean#L2484) · [第 36 条 · 罚款区间](条文补录002.lean#L2505) · [第 37 条 · 罚款区间](条文补录002.lean#L2526) · [第 38 条 · 罚款区间](条文补录002.lean#L2546) · [第 39 条 · 本项后果与明列前提下的处理依据转引核对](条文补录19301.lean#L10) · [第 40 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L130) · [第 41 条 · 决定审批主体](条文补录2201.lean#L714) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 43 条 · 何时开始施行](条文补录14202.lean#L672) |
| [重庆市实施《中华人民共和国职业教育法》办法](原文/重庆市实施《中华人民共和国职业教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140) | 33 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L821) · [第 2 条 · 地域和事项](条文补录301.lean#L1974) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 4 条 · 直接负责事项](条文补录801.lean#L836) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L337) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L741) · [7](重庆市实施《中华人民共和国职业教育法》办法.lean#L11) · [第 8 条 · 规定要求核对](条文补录1401.lean#L494) · [第 9 条 · 鼓励事项](条文补录1501.lean#L810) · [第 10 条 · 会同办理](条文补录1201.lean#L1248) · [11](重庆市实施《中华人民共和国职业教育法》办法.lean#L27) · [第 12 条 · 并列四项任务](条文补录1101.lean#L1339) · [第 13 条 · 并列四项任务](条文补录1101.lean#L1352) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 15 条 · 会同职责核对](条文补录2801.lean#L533) · [第 16 条 · 数量下限](条文补录101.lean#L1573) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 18 条 · 鼓励事项](条文补录1501.lean#L824) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1378) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 21 条 · 周期办理](条文补录1201.lean#L1261) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L357) · [23](重庆市实施《中华人民共和国职业教育法》办法.lean#L47) · [第 24 条 · 制度建立和完善分项核对](条文补录7201.lean#L266) · [第 25 条 · 并列三项任务](条文补录1101.lean#L1391) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L1260) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [29](重庆市实施《中华人民共和国职业教育法》办法.lean#L68) · [第 30 条 · 鼓励事项](条文补录1501.lean#L838) · [第 31 条 · 加强工作](条文补录1701.lean#L662) · [第 32 条 · 完整前件与适用依据分支](条文补录13201.lean#L215) · [第 33 条 · 何时开始施行](条文补录14202.lean#L689) |
| [重庆市实施《中华人民共和国集会游行示威法》办法](原文/重庆市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db) | 24 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 义务](行为规范002.lean#L1012) · [第 4 条 · 上一级机关与直接上级的匹配](条文补录30401.lean#L9) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L952) · [第 7 条 · 必经手续要求](条文补录3501.lean#L41) · [第 8 条 · 条件义务](条文补录402.lean#L509) · [第 9 条 · 选项和选项分句分别核对](条文补录10301.lean#L188) · [第 10 条 · 期限余量](数值规则.lean#L998) · [11](重庆市实施《中华人民共和国集会游行示威法》办法.lean#L11) · [第 12 条 · 条件义务](条文补录402.lean#L522) · [第 13 条 · 任一情形](条文补录002.lean#L2572) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1014) · [16](重庆市实施《中华人民共和国集会游行示威法》办法.lean#L24) · [第 17 条 · 条件或办理时点对应的完整前件与行权分支](条文补录17401.lean#L147) · [第 18 条 · 阶段义务](条文补录501.lean#L743) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 20 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L879) · [第 21 条 · 并列分句核对禁止与权利](条文补录16501.lean#L30) · [第 22 条 · 须事先取得批准](条文补录1301.lean#L1027) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 24 条 · 何时开始施行](条文补录14202.lean#L703) |
| [重庆市实施《长江三峡工程建设移民条例》办法](原文/重庆市实施《长江三峡工程建设移民条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域和事项](条文补录302.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L851) · [第 4 条 · 明文权利的行使记录](条文补录19201.lean#L62) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 6 条 · 签署事项核对](条文补录3001.lean#L324) · [第 7 条 · 加强工作](条文补录1701.lean#L675) · [第 8 条 · 组织实施主体](条文补录2201.lean#L727) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L131) · [第 10 条 · 明示前提的承办核对](条文补录10601.lean#L148) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [12](重庆市实施《长江三峡工程建设移民条例》办法.lean#L11) · [13](重庆市实施《长江三峡工程建设移民条例》办法.lean#L26) · [第 14 条 · 单独分句中的履行义务](条文补录16401.lean#L335) · [第 15 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L165) · [第 17 条 · 组织实施主体](条文补录2201.lean#L740) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L461) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 20 条 · 规划方案核对](条文补录1401.lean#L507) · [21](重庆市实施《长江三峡工程建设移民条例》办法.lean#L41) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [24](重庆市实施《长江三峡工程建设移民条例》办法.lean#L57) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L476) · [第 26 条 · 主体许可行为](条文补录901.lean#L1052) · [第 27 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 29 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L156) · [第 30 条 · 阶段禁止](条文补录501.lean#L756) · [第 31 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 32 条 · 分句条件义务](条文补录601.lean#L1600) · [第 33 条 · 普遍禁止](条文补录701.lean#L989) · [第 34 条 · 加强工作](条文补录1701.lean#L688) · [第 35 条 · 及时办理](条文补录1201.lean#L1274) · [第 36 条 · 依法办理主体核对](条文补录5501.lean#L166) · [第 37 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L174) · [第 38 条 · 明示办理依据和办理记录](条文补录10901.lean#L301) · [第 39 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L606) · [第 41 条 · 普遍禁止](条文补录701.lean#L1002) · [第 42 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 43 条 · 义务和禁令分句分别核对](条文补录10301.lean#L204) · [第 44 条 · 并列措施记录核对](条文补录11101.lean#L46) · [第 45 条 · 分句条件义务](条文补录601.lean#L1613) · [第 46 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L192) · [第 47 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 48 条 · 办理管理主体](条文补录2201.lean#L753) · [第 49 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L72) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 51 条 · 并列时效核对](条文补录2301.lean#L502) · [第 52 条 · 制度运行与推行核对](条文补录7201.lean#L281) · [第 53 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [第 54 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L210) · [第 55 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 56 条 · 前件和对应事项之同时办理](条文补录19501.lean#L368) · [第 57 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 58 条 · 履行方式限定核对](条文补录6201.lean#L106) · [第 59 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L228) · [第 60 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L246) · [第 61 条 · 主语或事项与履行记录](条文补录10701.lean#L788) · [第 62 条 · 前件和对应事项之事实前提](条文补录19501.lean#L386) · [第 63 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L299) · [64](重庆市实施《长江三峡工程建设移民条例》办法.lean#L74) · [第 65 条 · 列举情形择一核对](条文补录4201.lean#L473) · [第 66 条 · 条件下的两项义务](条文补录601.lean#L1626) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 68 条 · 罚款上限](条文补录101.lean#L1586) · [第 69 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L334) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 71 条 · 何时开始施行](条文补录14202.lean#L717) |
| [重庆市宪法宣誓实施办法](原文/重庆市宪法宣誓实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e) | 13 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L354) · [第 2 条 · 履行方式限定核对](条文补录6201.lean#L122) · [3](重庆市宪法宣誓实施办法.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L766) · [第 5 条 · 组织实施主体](条文补录2201.lean#L779) · [第 6 条 · 组织实施主体](条文补录2201.lean#L792) · [第 7 条 · 组织实施主体](条文补录2201.lean#L805) · [第 8 条 · 组织实施主体](条文补录2201.lean#L818) · [第 9 条 · 期限余量](数值规则.lean#L1027) · [第 10 条 · 条件许可行为](条文补录901.lean#L1117) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1012) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L1313) · [第 13 条 · 何时开始施行](条文补录003.lean#L14) |
| [重庆市家庭教育促进条例](原文/重庆市家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L372) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 5 条 · 列举的两种以上主体身份](条文补录31801.lean#L37) · [第 6 条 · 为字限定与同案行为核对](条文补录8101.lean#L176) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L1273) · [第 8 条 · 直接负责事项](条文补录801.lean#L866) · [9](重庆市家庭教育促进条例.lean#L97) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L552) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1032) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L570) · [13](重庆市家庭教育促进条例.lean#L11) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 15 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L353) · [第 18 条 · 列举情形之一](条文补录302.lean#L30) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L1286) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L1299) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L1312) · [22](重庆市家庭教育促进条例.lean#L32) · [23](重庆市家庭教育促进条例.lean#L52) · [第 24 条 · 协助职责核对](条文补录2801.lean#L559) · [第 25 条 · 阶段义务](条文补录501.lean#L795) · [第 26 条 · 组织开展活动](条文补录1701.lean#L701) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 28 条 · 鼓励事项](条文补录1501.lean#L852) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 30 条 · 条件义务](条文补录402.lean#L561) · [第 31 条 · 鼓励事项](条文补录1501.lean#L866) · [第 32 条 · 鼓励事项](条文补录1501.lean#L880) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L1325) · [第 34 条 · 为字限定与同案行为核对](条文补录8101.lean#L191) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L1338) · [36](重庆市家庭教育促进条例.lean#L71) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L588) · [第 38 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 39 条 · 制定文件](条文补录1601.lean#L1351) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L1015) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 42 条 · 完整前件与指定办理分支](条文补录13201.lean#L232) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L351) · [第 44 条 · 何时开始施行](条文补录14202.lean#L745) |
| [重庆市就业促进条例](原文/重庆市就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和事项](条文补录302.lean#L49) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L63) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1430) · [第 6 条 · 并列五项任务](条文补录1101.lean#L1443) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1028) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L494) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L572) · [12](重庆市就业促进条例.lean#L11) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L1364) · [第 14 条 · 将字限定与同案行为核对](条文补录8101.lean#L206) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 16 条 · 并列五项任务](条文补录1101.lean#L1469) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1482) · [第 19 条 · 办理程度核对](条文补录2501.lean#L507) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L606) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L1433) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L624) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1495) · [第 25 条 · 并列两项任务](条文补录1101.lean#L1508) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 27 条 · 义务](行为规范002.lean#L1070) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L296) · [第 29 条 · 义务](行为规范002.lean#L1074) · [第 30 条 · 日数余量](条文补录003.lean#L27) · [第 31 条 · 主体权利行使](条文补录901.lean#L1130) · [第 32 条 · 条件许可行为](条文补录901.lean#L1143) · [第 33 条 · 前件合读与禁止行为](条文补录15301.lean#L1451) · [第 34 条 · 鼓励事项](条文补录1501.lean#L894) · [第 35 条 · 义务](行为规范002.lean#L1078) · [第 36 条 · 可选程序对象核对](条文补录2901.lean#L194) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1377) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L585) · [第 39 条 · 可选程序对象核对](条文补录2901.lean#L208) · [第 40 条 · 义务](行为规范002.lean#L1082) · [第 41 条 · 正向行为及其限定核对](条文补录15007.lean#L12) · [第 42 条 · 义务](行为规范002.lean#L1086) · [第 43 条 · 义务](行为规范002.lean#L1090) · [第 44 条 · 前件合读与选择办理](条文补录15301.lean#L1469) · [第 45 条 · 义务](行为规范002.lean#L1094) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L487) · [第 47 条 · 倍数罚款](条文补录101.lean#L1597) · [第 48 条 · 罚款区间](数值规则.lean#L1042) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 50 条 · 倍数罚款](条文补录101.lean#L1611) · [第 51 条 · 义务](行为规范002.lean#L1098) · [第 52 条 · 何时开始施行](条文补录14202.lean#L759) |
| [重庆市工会条例](原文/重庆市工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 义务履行逐份记录核对](条文补录9101.lean#L642) · [第 3 条 · 普遍禁止](条文补录701.lean#L1080) · [第 4 条 · 职责清单中适用项目的记录](条文补录12801.lean#L165) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L166) · [第 6 条 · 支持职责核对](条文补录2801.lean#L611) · [7](重庆市工会条例.lean#L11) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L563) · [第 9 条 · 分句条件义务](条文补录601.lean#L1691) · [第 10 条 · 数量上限](条文补录101.lean#L1662) · [第 11 条 · 明示前提的承办核对](条文补录10601.lean#L182) · [第 12 条 · 普遍禁止](条文补录701.lean#L1093) · [13](重庆市工会条例.lean#L27) · [14](重庆市工会条例.lean#L44) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [16](重庆市工会条例.lean#L65) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L824) · [第 19 条 · 各级职责](条文补录701.lean#L1106) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L597) · [第 21 条 · 条件义务](条文补录402.lean#L587) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L1339) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L387) · [第 24 条 · 阶段义务](条文补录501.lean#L808) · [第 25 条 · 督促职责核对](条文补录2801.lean#L624) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L810) · [第 27 条 · 行使条件与完整事项](条文补录2101.lean#L610) · [第 28 条 · 条件权利行使](条文补录901.lean#L1169) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L1455) · [第 30 条 · 禁止行为与对象同案核对](条文补录7601.lean#L684) · [第 31 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 33 条 · 有关部门协作的角色与方向](条文补录32902.lean#L35) · [第 34 条 · 参加职责核对](条文补录2801.lean#L637) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L1072) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L824) · [第 37 条 · 并列依据核对](条文补录2301.lean#L530) · [第 38 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L1092) · [第 40 条 · 并列时效核对](条文补录2301.lean#L544) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [42](重庆市工会条例.lean#L109) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 44 条 · 同案两步履行核对](条文补录6001.lean#L220) · [45](重庆市工会条例.lean#L83) · [第 46 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 47 条 · 追责前提及认定核对](条文补录13701.lean#L227) · [第 48 条 · 处分对象及认定核对](条文补录13701.lean#L245) · [第 49 条 · 何时开始施行](条文补录14202.lean#L773) |
| [重庆市市政设施管理条例](原文/重庆市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 直接适用与事项核对](条文补录15001.lean#L11) · [第 3 条 · 机构身份与职责记录](条文补录14822.lean#L46) · [第 4 条 · 并列原则核对](条文补录1401.lean#L533) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 6 条 · 义务](行为规范003.lean#L55) · [第 7 条 · 阶段义务](条文补录501.lean#L821) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L1378) · [第 9 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L44) · [第 10 条 · 书面方式](条文补录1201.lean#L1391) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L1404) · [第 12 条 · 标准规范核对](条文补录1401.lean#L546) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 14 条 · 办理管理主体](条文补录2201.lean#L870) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 16 条 · 提前量](条文补录101.lean#L1675) · [第 17 条 · 义务](行为规范003.lean#L59) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 19 条 · 义务](行为规范003.lean#L63) · [第 20 条 · 分项禁止](条文补录302.lean#L208) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L252) · [第 22 条 · 条件义务](条文补录402.lean#L626) · [第 23 条 · 分句条件义务](条文补录601.lean#L1704) · [第 24 条 · 转引依据与办理记录](条文补录14817.lean#L26) · [第 25 条 · 报告报送要求](条文补录2401.lean#L466) · [第 26 条 · 分项义务](条文补录302.lean#L232) · [第 27 条 · 立即办理](条文补录1201.lean#L1417) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L1717) · [第 29 条 · 列举情形之一](条文补录302.lean#L253) · [第 30 条 · 制定编制主体](条文补录2201.lean#L883) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L663) · [第 32 条 · 义务](行为规范003.lean#L67) · [第 33 条 · 义务](行为规范003.lean#L71) · [34](重庆市市政设施管理条例.lean#L11) · [第 35 条 · 公示公开要求](条文补录2401.lean#L479) · [第 36 条 · 报请批准或通过与结果记录](条文补录11601.lean#L30) · [第 37 条 · 并列行为核对](条文补录2301.lean#L558) · [第 38 条 · 分项禁止](条文补录302.lean#L271) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L1559) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L623) · [第 41 条 · 并列原则核对](条文补录1401.lean#L559) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L350) · [43](重庆市市政设施管理条例.lean#L25) · [第 44 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L674) · [第 45 条 · 条件义务](条文补录402.lean#L639) · [第 46 条 · 期限余量](数值规则.lean#L1088) · [第 47 条 · 义务限定核对·依据或标准](条文补录10001.lean#L285) · [第 48 条 · 制定编制主体](条文补录2201.lean#L896) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L1132) · [第 50 条 · 禁止行为](条文补录003.lean#L654) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L1730) · [第 52 条 · 阶段义务](条文补录501.lean#L834) · [第 53 条 · 公告发布主体](条文补录2201.lean#L909) · [第 54 条 · 义务](行为规范003.lean#L75) · [第 55 条 · 罚款区间](条文补录003.lean#L674) · [第 56 条 · 限期指令核对](条文补录2601.lean#L180) · [第 57 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 58 条 · 条件义务](条文补录402.lean#L652) · [第 59 条 · 条件履责分支核对](条文补录3701.lean#L838) · [第 60 条 · 义务](行为规范003.lean#L79) · [第 61 条 · 明列依据与办理记录核对](条文补录7401.lean#L521) · [第 62 条 · 何时开始施行](条文补录14202.lean#L801) |
| [重庆市平安建设条例](原文/重庆市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 2 条 · 地域和事项](条文补录302.lean#L292) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [5](重庆市平安建设条例.lean#L97) · [第 6 条 · 分项义务](条文补录302.lean#L308) · [7](重庆市平安建设条例.lean#L11) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L520) · [9](重庆市平安建设条例.lean#L30) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L660) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1651) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L1468) · [第 15 条 · 督促职责核对](条文补录2801.lean#L676) · [第 16 条 · 条件义务](条文补录402.lean#L665) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L1481) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L1494) · [第 20 条 · 立即办理](条文补录1201.lean#L1430) · [第 21 条 · 并列三项任务](条文补录1101.lean#L1677) · [第 22 条 · 及时办理](条文补录1201.lean#L1443) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1690) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 25 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1703) · [第 27 条 · 适用语境与履行义务](条文补录14601.lean#L28) · [第 28 条 · 及时办理](条文补录1201.lean#L1456) · [第 29 条 · 并列三项任务](条文补录1101.lean#L1716) · [第 30 条 · 各级职责](条文补录701.lean#L1119) · [第 31 条 · 会同办理](条文补录1201.lean#L1469) · [第 32 条 · 两项明确义务](条文补录601.lean#L1743) · [第 33 条 · 加强工作](条文补录1701.lean#L753) · [第 34 条 · 单独分句中的履行义务](条文补录16401.lean#L371) · [第 35 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 36 条 · 并列四项任务](条文补录1101.lean#L1729) · [第 37 条 · 加强工作](条文补录1701.lean#L766) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L1507) · [第 39 条 · 并列三项任务](条文补录1101.lean#L1742) · [第 40 条 · 各级职责](条文补录701.lean#L1132) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 42 条 · 各级职责](条文补录701.lean#L1145) · [第 43 条 · 各级职责](条文补录701.lean#L1158) · [第 44 条 · 各级职责](条文补录701.lean#L1171) · [第 45 条 · 各级职责](条文补录701.lean#L1184) · [第 46 条 · 并列六项任务](条文补录1101.lean#L1755) · [47](重庆市平安建设条例.lean#L47) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L1520) · [49](重庆市平安建设条例.lean#L65) · [第 50 条 · 另有规定援引核对](条文补录8001.lean#L341) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 52 条 · 适用语境与禁止行为](条文补录13801.lean#L640) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 54 条 · 何时开始施行](条文补录14202.lean#L815) |
| [重庆市惩治拐卖妇女儿童条例](原文/重庆市惩治拐卖妇女儿童条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313) | 24 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L264) · [第 4 条 · 义务](行为规范003.lean#L177) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 6 条 · 同句分段核对义务与禁止](条文补录14825.lean#L12) · [第 7 条 · 规定要求核对](条文补录1401.lean#L663) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 9 条 · 罚款区间](数值规则.lean#L1149) · [第 10 条 · 罚款区间](条文补录003.lean#L971) · [第 11 条 · 罚款区间](条文补录003.lean#L985) · [12](重庆市惩治拐卖妇女儿童条例.lean#L11) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 15 条 · 适用语境与禁止行为](条文补录13801.lean#L691) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 17 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 18 条 · 追责前提及认定核对](条文补录13701.lean#L281) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1649) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L572) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L1172) · [22](重庆市惩治拐卖妇女儿童条例.lean#L25) · [第 23 条 · 日数余量](条文补录003.lean#L998) · [第 24 条 · 何时开始施行](条文补录14202.lean#L885) |
| [重庆市慈善条例](原文/重庆市慈善条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L408) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L249) · [第 3 条 · 并列原则核对](条文补录1401.lean#L676) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1689) · [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 6 条 · 逐年活动所在周核对](条文补录11301.lean#L26) · [第 7 条 · 清单义务适用](条文补录2001.lean#L405) · [第 8 条 · 加强工作](条文补录1701.lean#L831) · [第 9 条 · 清单许可适用](条文补录2001.lean#L419) · [10](重庆市慈善条例.lean#L11) · [第 11 条 · 阶段义务](条文补录501.lean#L925) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L1090) · [第 13 条 · 分项义务](条文补录302.lean#L449) · [14](重庆市慈善条例.lean#L24) · [第 15 条 · 主体许可行为](条文补录901.lean#L1260) · [16](重庆市慈善条例.lean#L44) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L1104) · [第 18 条 · 条件下的两项禁止](条文补录601.lean#L1795) · [19](重庆市慈善条例.lean#L58) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L1702) · [第 21 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L715) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1132) · [25](重庆市慈善条例.lean#L71) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L662) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 29 条 · 加强工作](条文补录1701.lean#L844) · [第 30 条 · 加强工作](条文补录1701.lean#L857) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 33 条 · 何时开始施行](条文补录14202.lean#L899) |
| [重庆市户外广告管理条例](原文/重庆市户外广告管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 地域和事项](条文补录302.lean#L468) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L402) · [第 4 条 · 直接负责事项](条文补录801.lean#L986) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L950) · [第 6 条 · 受保护事项及适用前提](条文补录23201.lean#L134) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L441) · [第 8 条 · 明示承办与办理环节](条文补录14802.lean#L26) · [第 9 条 · 工作日数余量](条文补录003.lean#L1011) · [第 10 条 · 规定要求核对](条文补录1401.lean#L689) · [第 11 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L30) · [第 12 条 · 禁止事项明示除外核对](条文补录8601.lean#L119) · [第 13 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L191) · [第 14 条 · 工作日数余量](条文补录003.lean#L1025) · [第 15 条 · 条件许可行为](条文补录901.lean#L1273) · [16](重庆市户外广告管理条例.lean#L11) · [第 17 条 · 日数余量](条文补录003.lean#L1040) · [第 18 条 · 数量上限](条文补录101.lean#L1723) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L1192) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L232) · [第 21 条 · 按项核对明列禁止](条文补录9301.lean#L607) · [22](重庆市户外广告管理条例.lean#L24) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 24 条 · 制定编制主体](条文补录2201.lean#L948) · [第 25 条 · 期限余量](数值规则.lean#L1168) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 27 条 · 禁止行为与对象同案核对](条文补录7601.lean#L780) · [第 28 条 · 条件义务](条文补录402.lean#L834) · [第 29 条 · 罚款区间](条文补录003.lean#L1055) · [第 30 条 · 罚款区间](条文补录003.lean#L1074) · [第 31 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 32 条 · 触发事实下的可选路径记录](条文补录12301.lean#L47) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L199) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 35 条 · 分项释义同一对象核对](条文补录9201.lean#L206) · [第 36 条 · 制定编制主体](条文补录2201.lean#L961) · [第 37 条 · 制定编制主体](条文补录2201.lean#L974) · [第 38 条 · 何时开始施行](条文补录14202.lean#L913) |
| [重庆市技术市场条例](原文/重庆市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L361) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [5](重庆市技术市场条例.lean#L11) · [第 6 条 · 义务](行为规范003.lean#L184) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L419) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L968) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L986) · [12](重庆市技术市场条例.lean#L25) · [第 13 条 · 禁止行为](条文补录003.lean#L1089) · [第 14 条 · 鼓励事项](条文补录1501.lean#L1174) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L371) · [第 16 条 · 向特定机关报告或申请](条文补录29201.lean#L134) · [第 17 条 · 明示承办与办理环节](条文补录14802.lean#L42) · [第 18 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 19 条 · 清单义务适用](条文补录2001.lean#L433) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L796) · [第 21 条 · 前件和对应事项之事后办理](条文补录19501.lean#L422) · [第 22 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 23 条 · 比例上限](条文补录101.lean#L1736) · [24](重庆市技术市场条例.lean#L54) · [第 25 条 · 义务](行为规范003.lean#L188) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 29 条 · 完整前件与适用依据分支](条文补录13201.lean#L266) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 31 条 · 罚款上限](条文补录101.lean#L1749) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 33 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 34 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L385) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L462) · [第 36 条 · 何时开始施行](条文补录14202.lean#L927) |
| [重庆市文明行为促进条例](原文/重庆市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725) | 61 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L444) · [第 2 条 · 地域和事项](条文补录302.lean#L678) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 5 条 · 村居委员会职责](条文补录701.lean#L1223) · [第 6 条 · 直接负责事项](条文补录801.lean#L1076) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L714) · [第 8 条 · 逐年活动月份核对](条文补录11301.lean#L41) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L1272) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L1112) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L759) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L793) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L624) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L130) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L964) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L981) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L641) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L810) · [20](重庆市文明行为促进条例.lean#L94) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L658) · [第 22 条 · 首项核对办理规定](条文补录17501.lean#L222) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L827) · [第 24 条 · 按项核对办理规定](条文补录9301.lean#L675) · [第 25 条 · 首项核对政策支持](条文补录17501.lean#L243) · [26](重庆市文明行为促进条例.lean#L11) · [第 27 条 · 组织实施主体](条文补录2201.lean#L1013) · [第 28 条 · 主体许可行为](条文补录901.lean#L1325) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L1715) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L1728) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L1292) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 33 条 · 加强工作](条文补录1701.lean#L935) · [第 34 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 35 条 · 社会公开](条文补录1201.lean#L1677) · [36](重庆市文明行为促进条例.lean#L28) · [第 37 条 · 适用语境与选择办理](条文补录13801.lean#L742) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L1741) · [第 39 条 · 分项义务](条文补录302.lean#L695) · [第 40 条 · 分项义务](条文补录302.lean#L714) · [第 41 条 · 推进职责核对](条文补录2801.lean#L780) · [第 42 条 · 协调关系核对](条文补录2701.lean#L506) · [第 43 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 44 条 · 并列两项任务](条文补录1102.lean#L312) · [第 45 条 · 并列三项任务](条文补录1102.lean#L325) · [第 46 条 · 并列三项任务](条文补录1102.lean#L338) · [第 47 条 · 并列三项任务](条文补录1102.lean#L351) · [第 48 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 49 条 · 周期办理](条文补录1201.lean#L1690) · [第 50 条 · 明示途径核对](条文补录2701.lean#L519) · [第 51 条 · 并列两项任务](条文补录1102.lean#L364) · [第 52 条 · 责令改正事项核对](条文补录8901.lean#L71) · [第 53 条 · 限期指令核对](条文补录2601.lean#L194) · [第 54 条 · 限期指令核对](条文补录2601.lean#L208) · [第 55 条 · 条件义务](条文补录402.lean#L938) · [56](重庆市文明行为促进条例.lean#L47) · [57](重庆市文明行为促进条例.lean#L66) · [第 58 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L66) · [第 59 条 · 完整前件与排除分支](条文补录13201.lean#L300) · [第 60 条 · 责任转致核对](条文补录3301.lean#L96) · [第 61 条 · 何时开始施行](条文补录14202.lean#L955) |
| [重庆市村镇供水条例](原文/重庆市村镇供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1181) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L207) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L80) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 6 条 · 义务](行为规范003.lean#L453) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L532) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 10 条 · 规划方案核对](条文补录1401.lean#L793) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 12 条 · 规定要求核对](条文补录1401.lean#L806) · [第 13 条 · 会同分工核对](条文补录4401.lean#L92) · [第 14 条 · 事前手续条件分支](条文补录3501.lean#L83) · [第 15 条 · 可选办理方式](条文补录3101.lean#L628) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L908) · [第 17 条 · 义务](行为规范003.lean#L457) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 19 条 · 义务](行为规范003.lean#L461) · [第 20 条 · 义务](行为规范003.lean#L465) · [21](重庆市村镇供水条例.lean#L11) · [22](重庆市村镇供水条例.lean#L25) · [第 23 条 · 并列义务](条文补录402.lean#L1107) · [第 24 条 · 前件合读与禁止行为](条文补录15302.lean#L29) · [第 25 条 · 条件义务](条文补录402.lean#L1120) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 27 条 · 直接负责事项](条文补录801.lean#L1151) · [第 28 条 · 义务](行为规范003.lean#L469) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 31 条 · 及时办理](条文补录1201.lean#L1768) · [第 32 条 · 义务](行为规范003.lean#L473) · [第 33 条 · 及时办理](条文补录1201.lean#L1781) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 35 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L113) · [第 36 条 · 签署事项核对](条文补录3001.lean#L376) · [第 37 条 · 分项义务](条文补录302.lean#L905) · [第 38 条 · 分项义务](条文补录302.lean#L925) · [第 39 条 · 条件义务](条文补录402.lean#L1133) · [第 40 条 · 阶段义务](条文补录501.lean#L964) · [第 41 条 · 标准规范核对](条文补录1401.lean#L819) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L611) · [第 43 条 · 提前量](条文补录101.lean#L1889) · [第 44 条 · 提前量](条文补录101.lean#L1901) · [第 45 条 · 制定文件](条文补录1601.lean#L1819) · [第 46 条 · 立即办理](条文补录1201.lean#L1794) · [第 47 条 · 办理管理主体](条文补录2201.lean#L1026) · [第 48 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 49 条 · 任一情形](条文补录003.lean#L1964) · [第 50 条 · 罚款区间](条文补录003.lean#L1981) · [第 51 条 · 任一情形](条文补录003.lean#L1999) · [第 52 条 · 罚款区间](数值规则.lean#L1283) · [第 53 条 · 履职行为处分核对](条文补录3401.lean#L194) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L844) · [第 55 条 · 义务](行为规范003.lean#L477) · [第 56 条 · 另有规定援引核对](条文补录8001.lean#L446) · [第 57 条 · 何时开始施行](条文补录14202.lean#L997) |
| [重庆市林地保护管理条例](原文/重庆市林地保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L462) · [第 2 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 3 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L56) · [第 4 条 · 各级职责](条文补录701.lean#L1275) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L487) · [第 7 条 · 机关承办候选逐项核对](条文补录6601.lean#L138) · [第 8 条 · 分句前提与独立行权核查](条文补录19701.lean#L79) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L626) · [第 11 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L62) · [12](重庆市林地保护管理条例.lean#L11) · [13](重庆市林地保护管理条例.lean#L27) · [第 14 条 · 禁止行为与对象同案核对](条文补录7601.lean#L972) · [第 15 条 · 明文义务的履行记录](条文补录19201.lean#L79) · [16](重庆市林地保护管理条例.lean#L52) · [第 17 条 · 规划方案核对](条文补录1401.lean#L871) · [第 18 条 · 必经手续要求](条文补录3501.lean#L97) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 20 条 · 义务接收对象核对](条文补录2901.lean#L236) · [第 21 条 · 适用语境与行使权利](条文补录13801.lean#L793) · [第 22 条 · 决定审批主体](条文补录2201.lean#L1052) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L246) · [24](重庆市林地保护管理条例.lean#L72) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L810) · [第 26 条 · 文件送达要求](条文补录2401.lean#L531) · [第 27 条 · 明列事项的承办核对](条文补录10601.lean#L233) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L641) · [第 29 条 · 何时开始施行](条文补录14202.lean#L1025) |
| [重庆市查禁赌博条例](原文/重庆市查禁赌博条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09) | 21 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [2](重庆市查禁赌博条例.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L47) · [第 4 条 · 机构身份与职责记录](条文补录14822.lean#L64) · [5](重庆市查禁赌博条例.lean#L25) · [第 6 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L198) · [第 7 条 · 罚款区间](条文补录003.lean#L2052) · [第 8 条 · 罚款区间](数值规则.lean#L1316) · [第 9 条 · 任一情形](条文补录003.lean#L2065) · [第 10 条 · 罚款区间](条文补录003.lean#L2080) · [第 11 条 · 任一情形](条文补录003.lean#L2094) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L861) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L1209) · [14](重庆市查禁赌博条例.lean#L40) · [第 15 条 · 普遍禁止](条文补录701.lean#L1288) · [第 16 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L419) · [第 17 条 · 数量下限](条文补录101.lean#L1939) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L147) · [第 20 条 · 单独分句中的行使权利](条文补录16401.lean#L461) · [第 21 条 · 何时开始施行](条文补录14202.lean#L1039) |
| [重庆市标准化条例](原文/重庆市标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1211) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 3 条 · 原则适用核对](条文补录3801.lean#L166) · [第 4 条 · 许可条件与依据](条文补录2101.lean#L688) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L435) · [第 6 条 · 支持事项](条文补录1501.lean#L1272) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 8 条 · 建立或设立事项](条文补录1602.lean#L12) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1286) · [第 10 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L369) · [11](重庆市标准化条例.lean#L11) · [第 12 条 · 阶段义务](条文补录501.lean#L1029) · [13](重庆市标准化条例.lean#L28) · [第 14 条 · 分句条件义务](条文补录602.lean#L248) · [第 15 条 · 分句条件义务](条文补录602.lean#L261) · [第 16 条 · 条件许可行为](条文补录901.lean#L1364) · [第 17 条 · 明确事项核对](条文补录3001.lean#L389) · [第 18 条 · 并列行为核对](条文补录2301.lean#L586) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1314) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 22 条 · 公示公开要求](条文补录2401.lean#L544) · [第 23 条 · 条件权利行使](条文补录901.lean#L1377) · [24](重庆市标准化条例.lean#L45) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L1392) · [26](重庆市标准化条例.lean#L69) · [第 27 条 · 并列三项任务](条文补录1102.lean#L468) · [第 28 条 · 开展活动](条文补录1701.lean#L974) · [第 29 条 · 授权范围和办理记录](条文补录10901.lean#L352) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L138) · [第 31 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L215) · [第 32 条 · 主体权利行使](条文补录901.lean#L1390) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L663) · [第 35 条 · 制度运行与推行核对](条文补录7201.lean#L461) · [第 36 条 · 并列三项任务](条文补录1102.lean#L481) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 38 条 · 法律行政法规转致](条文补录1001.lean#L1235) · [第 39 条 · 责令限期改正事项核对](条文补录8901.lean#L86) · [第 40 条 · 限期指令核对](条文补录2601.lean#L222) · [第 41 条 · 责令限期改正事项核对](条文补录8901.lean#L101) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 43 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 44 条 · 何时开始施行](条文补录14202.lean#L1053) |
| [重庆市档案条例](原文/重庆市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1226) · [第 2 条 · 地域和事项](条文补录302.lean#L944) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L1301) · [第 4 条 · 实际情况和需要核对](条文补录7401.lean#L656) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 6 条 · 分项义务](条文补录302.lean#L961) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L768) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L676) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L772) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L692) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 14 条 · 并列三项任务](条文补录1102.lean#L494) · [第 15 条 · 同句分段核对义务与禁止](条文补录13001.lean#L84) · [16](重庆市档案条例.lean#L11) · [第 17 条 · 条件禁止](条文补录402.lean#L1159) · [第 18 条 · 制定文件](条文补录1602.lean#L25) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L845) · [20](重庆市档案条例.lean#L33) · [第 21 条 · 条件义务](条文补录402.lean#L1172) · [第 22 条 · 条件义务](条文补录402.lean#L1185) · [23](重庆市档案条例.lean#L51) · [第 24 条 · 办理程度核对](条文补录2501.lean#L689) · [25](重庆市档案条例.lean#L71) · [第 26 条 · 分句条件义务](条文补录602.lean#L274) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 28 条 · 并列三项任务](条文补录1102.lean#L507) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1820) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 31 条 · 条件义务](条文补录402.lean#L1198) · [第 32 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L537) · [第 34 条 · 加强工作](条文补录1701.lean#L987) · [第 35 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 36 条 · 加强工作](条文补录1701.lean#L1000) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L65) · [第 38 条 · 规定要求核对](条文补录1401.lean#L884) · [第 39 条 · 并列两项任务](条文补录1102.lean#L520) · [第 40 条 · 并列两项任务](条文补录1102.lean#L533) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 42 条 · 健全或完善事项](条文补录1602.lean#L38) · [第 43 条 · 报告报送要求](条文补录2401.lean#L557) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L998) · [第 45 条 · 建立或设立事项](条文补录1602.lean#L51) · [第 46 条 · 及时办理](条文补录1202.lean#L13) · [第 47 条 · 义务履行逐份记录核对](条文补录9101.lean#L786) · [第 48 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L317) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1261) · [第 50 条 · 何时开始施行](条文补录14202.lean#L1067) |
| [重庆市森林防火条例](原文/重庆市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1241) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L222) · [3](重庆市森林防火条例.lean#L11) · [4](重庆市森林防火条例.lean#L28) · [第 5 条 · 义务](行为规范003.lean#L539) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 7 条 · 任一情形](条文补录003.lean#L2111) · [第 8 条 · 义务](行为规范003.lean#L543) · [第 9 条 · 明示办理主体与职责范围](条文补录27201.lean#L93) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L1149) · [第 12 条 · 并列义务](条文补录402.lean#L1211) · [第 13 条 · 义务](行为规范003.lean#L547) · [14](重庆市森林防火条例.lean#L44) · [15](重庆市森林防火条例.lean#L76) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1384) · [第 17 条 · 纳入或列入事项](条文补录1602.lean#L64) · [第 18 条 · 依指定依据办理](条文补录1202.lean#L26) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L104) · [20](重庆市森林防火条例.lean#L100) · [第 21 条 · 数量下限](条文补录101.lean#L1950) · [第 22 条 · 义务](行为规范003.lean#L551) · [第 23 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 24 条 · 条件义务](条文补录402.lean#L1224) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 26 条 · 数量下限](条文补录101.lean#L1963) · [第 27 条 · 并列公开核对](条文补录2301.lean#L600) · [第 28 条 · 可选组织及规划](条文补录3101.lean#L642) · [第 29 条 · 单项禁止记录核对](条文补录14803.lean#L32) · [第 30 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L164) · [第 31 条 · 规定要求核对](条文补录1401.lean#L897) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L701) · [第 33 条 · 周期办理](条文补录1202.lean#L39) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [35](重庆市森林防火条例.lean#L117) · [第 36 条 · 择一事由和适用性核对](条文补录7901.lean#L265) · [第 37 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L122) · [第 38 条 · 条件下的两项义务](条文补录602.lean#L287) · [第 39 条 · 分句条件禁止](条文补录602.lean#L300) · [第 40 条 · 条件下的两项义务](条文补录602.lean#L313) · [第 41 条 · 依指定依据办理](条文补录1202.lean#L52) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L585) · [第 44 条 · 任一情形](条文补录003.lean#L2129) · [第 45 条 · 罚款区间](条文补录003.lean#L2146) · [第 46 条 · 罚款区间](数值规则.lean#L1332) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 48 条 · 罚款上限](条文补录101.lean#L1975) · [第 49 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L48) · [第 50 条 · 何时开始施行](条文补录14202.lean#L1081) |
| [重庆市植物检疫条例](原文/重庆市植物检疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35) | 35 | [1](重庆市植物检疫条例.lean#L11) · [2](重庆市植物检疫条例.lean#L25) · [3](重庆市植物检疫条例.lean#L40) · [4](重庆市植物检疫条例.lean#L56) · [5](重庆市植物检疫条例.lean#L71) · [6](重庆市植物检疫条例.lean#L331) · [7](重庆市植物检疫条例.lean#L89) · [8](重庆市植物检疫条例.lean#L104) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L83) · [10](重庆市植物检疫条例.lean#L118) · [11](重庆市植物检疫条例.lean#L133) · [12](重庆市植物检疫条例.lean#L149) · [13](重庆市植物检疫条例.lean#L163) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [15](重庆市植物检疫条例.lean#L349) · [16](重庆市植物检疫条例.lean#L179) · [17](重庆市植物检疫条例.lean#L193) · [18](重庆市植物检疫条例.lean#L207) · [19](重庆市植物检疫条例.lean#L221) · [第 20 条 · 义务](行为规范003.lean#L558) · [第 21 条 · 任一情形](条文补录003.lean#L2159) · [第 22 条 · 期限余量](数值规则.lean#L1345) · [23](重庆市植物检疫条例.lean#L236) · [第 24 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [25](重庆市植物检疫条例.lean#L250) · [第 26 条 · 数量上限](条文补录101.lean#L1986) · [27](重庆市植物检疫条例.lean#L264) · [28](重庆市植物检疫条例.lean#L279) · [29](重庆市植物检疫条例.lean#L293) · [第 30 条 · 罚款区间](条文补录003.lean#L2175) · [第 31 条 · 罚款区间](条文补录003.lean#L2188) · [第 32 条 · 罚款区间](条文补录003.lean#L2201) · [33](重庆市植物检疫条例.lean#L307) · [34](重庆市植物检疫条例.lean#L362) · [第 35 条 · 何时开始施行](条文补录18101.lean#L14) |
| [重庆市民兵预备役工作条例](原文/重庆市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc) | 39 | [1](重庆市民兵预备役工作条例.lean#L11) · [第 2 条 · 地域和事项](条文补录302.lean#L982) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L715) · [第 4 条 · 义务](行为规范003.lean#L595) · [5](重庆市民兵预备役工作条例.lean#L25) · [6](重庆市民兵预备役工作条例.lean#L41) · [7](重庆市民兵预备役工作条例.lean#L146) · [第 8 条 · 地方分句所列主体与事项类别](条文补录32005.lean#L50) · [第 9 条 · 事后履责分支核对](条文补录3701.lean#L922) · [第 10 条 · 同级机关与参照层级的匹配](条文补录32009.lean#L9) · [第 11 条 · 地方机关的辖区与机构类别](条文补录32007.lean#L41) · [第 12 条 · 有关部门协作的角色与方向](条文补录32902.lean#L48) · [13](重庆市民兵预备役工作条例.lean#L164) · [第 14 条 · 地方机关的辖区与机构类别](条文补录32007.lean#L57) · [15](重庆市民兵预备役工作条例.lean#L181) · [第 16 条 · 本地与国家依据的并列检查](条文补录32601.lean#L8) · [17](重庆市民兵预备役工作条例.lean#L195) · [18](重庆市民兵预备役工作条例.lean#L213) · [第 19 条 · 条款指定单位与人员的关系](条文补录32901.lean#L22) · [第 20 条 · 本地与国家依据的并列检查](条文补录32601.lean#L23) · [第 21 条 · 县级以上地方机关的种类和层级](条文补录32006.lean#L27) · [第 22 条 · 两类主体的分别适用](条文补录48103.lean#L8) · [第 23 条 · 本地事项的依据条件与匹配结果](条文补录32003.lean#L43) · [第 24 条 · 地方分句所列主体与事项类别](条文补录32005.lean#L71) · [25](重庆市民兵预备役工作条例.lean#L56) · [26](重庆市民兵预备役工作条例.lean#L76) · [27](重庆市民兵预备役工作条例.lean#L91) · [28](重庆市民兵预备役工作条例.lean#L230) · [29](重庆市民兵预备役工作条例.lean#L107) · [第 30 条 · 行政区域与归属范围](条文补录32001.lean#L26) · [第 31 条 · 普遍禁止](条文补录701.lean#L1327) · [第 32 条 · 罚款区间](条文补录003.lean#L2270) · [第 33 条 · 罚款区间](数值规则.lean#L1386) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 35 条 · 罚款区间](条文补录003.lean#L2283) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1326) · [37](重庆市民兵预备役工作条例.lean#L122) · [38](重庆市民兵预备役工作条例.lean#L248) · [第 39 条 · 何时开始施行](条文补录14202.lean#L1109) |
| [重庆市民用航空条例](原文/重庆市民用航空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1271) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L252) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 4 条 · 义务](行为规范003.lean#L602) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L369) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L411) · [第 7 条 · 规定要求核对](条文补录1401.lean#L923) · [第 8 条 · 义务](行为规范003.lean#L606) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L582) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1412) · [第 11 条 · 标准规范核对](条文补录1401.lean#L936) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1020) · [第 13 条 · 义务](行为规范003.lean#L610) · [第 14 条 · 义务](行为规范003.lean#L614) · [第 15 条 · 义务](行为规范003.lean#L618) · [第 16 条 · 义务](行为规范003.lean#L622) · [第 17 条 · 义务](行为规范003.lean#L626) · [第 18 条 · 日数余量](条文补录003.lean#L2297) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 21 条 · 禁止行为](条文补录003.lean#L2311) · [第 22 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L181) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L728) · [第 24 条 · 期限余量](数值规则.lean#L1399) · [第 25 条 · 规定要求核对](条文补录1401.lean#L949) · [第 26 条 · 阶段义务](条文补录501.lean#L1042) · [第 27 条 · 所列节点之后的承办核对](条文补录10601.lean#L250) · [第 28 条 · 阶段义务](条文补录501.lean#L1055) · [第 29 条 · 可选组织及规划](条文补录3101.lean#L656) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 31 条 · 义务](行为规范003.lean#L630) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 33 条 · 按参照援引核对办理](条文补录9401.lean#L430) · [第 34 条 · 制定文件](条文补录1602.lean#L168) · [第 35 条 · 阶段义务](条文补录501.lean#L1068) · [第 36 条 · 分句条件义务](条文补录602.lean#L339) · [第 37 条 · 首项核对明列禁止](条文补录17501.lean#L264) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L155) · [39](重庆市民用航空条例.lean#L11) · [第 40 条 · 义务](行为规范003.lean#L634) · [第 41 条 · 义务](行为规范003.lean#L638) · [第 42 条 · 并列公开核对](条文补录2301.lean#L656) · [第 43 条 · 前一环节结束后的事项时序](条文补录11201.lean#L84) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1032) · [第 45 条 · 履行方式限定核对](条文补录6201.lean#L218) · [第 46 条 · 义务](行为规范003.lean#L642) · [第 47 条 · 并列三项任务](条文补录1102.lean#L559) · [第 48 条 · 纳入或列入事项](条文补录1602.lean#L181) · [第 49 条 · 义务](行为规范003.lean#L646) · [第 50 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 53 条 · 建立或设立事项](条文补录1602.lean#L194) · [第 54 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L353) · [第 55 条 · 责令事项核对](条文补录2601.lean#L250) · [第 56 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L453) · [第 57 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L470) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1339) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L912) · [第 60 条 · 何时开始施行](条文补录14202.lean#L1123) |
| [重庆市河道管理条例](原文/重庆市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681) | 42 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [2](重庆市河道管理条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1040) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L337) · [第 5 条 · 直接负责事项](条文补录801.lean#L1376) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1457) · [第 7 条 · 并列四项任务](条文补录1102.lean#L767) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L469) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L116) · [第 10 条 · 阶段义务](条文补录501.lean#L1133) · [第 11 条 · 主语或事项与履行记录](条文补录14812.lean#L12) · [第 12 条 · 义务](行为规范003.lean#L892) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L767) · [第 14 条 · 分项禁止](条文补录302.lean#L1195) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1599) · [第 16 条 · 义务](行为规范003.lean#L896) · [第 17 条 · 结合关系核对](条文补录2701.lean#L623) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L468) · [第 19 条 · 分句条件义务](条文补录602.lean#L495) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L1185) · [第 21 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L371) · [第 22 条 · 及时办理](条文补录1202.lean#L299) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L400) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 25 条 · 分句条件义务](条文补录602.lean#L508) · [第 26 条 · 加强工作](条文补录1701.lean#L1143) · [第 27 条 · 义务限定核对·依据或标准](条文补录10001.lean#L411) · [第 28 条 · 条件义务](条文补录402.lean#L1445) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L978) · [第 30 条 · 制定编制主体](条文补录2201.lean#L1143) · [第 31 条 · 首项核对办理要求](条文补录17501.lean#L348) · [第 32 条 · 分句条件义务](条文补录602.lean#L521) · [第 33 条 · 同句分段核对义务与义务](条文补录13001.lean#L120) · [第 34 条 · 制定编制主体](条文补录2201.lean#L1156) · [第 35 条 · 罚款区间](条文补录004.lean#L254) · [第 36 条 · 罚款区间](条文补录004.lean#L267) · [第 37 条 · 罚款区间](数值规则.lean#L1527) · [第 38 条 · 罚款区间](条文补录004.lean#L280) · [第 39 条 · 罚款区间](条文补录004.lean#L293) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1469) · [第 41 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 42 条 · 何时开始施行](条文补录14202.lean#L1207) |
| [重庆市消费者权益保护条例](原文/重庆市消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1361) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L1115) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 5 条 · 明示途径核对](条文补录2701.lean#L636) · [第 6 条 · 义务](行为规范003.lean#L972) · [第 7 条 · 义务](行为规范003.lean#L976) · [第 8 条 · 清单权利适用](条文补录2001.lean#L545) · [第 9 条 · 行使条件与完整事项](条文补录2101.lean#L753) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L716) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1452) · [第 12 条 · 分项义务](条文补录302.lean#L1290) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1148) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1638) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L1203) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L332) · [第 17 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1014) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L263) · [第 19 条 · 条件义务](条文补录402.lean#L1562) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L221) · [第 21 条 · 另有规定例外核对](条文补录8001.lean#L506) · [第 22 条 · 文书及材料核对](条文补录3001.lean#L402) · [第 23 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1651) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L649) · [第 26 条 · 完整引文语境下的履行义务](条文补录17801.lean#L281) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L1472) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L415) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L407) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L430) · [第 31 条 · 禁止行为](条文补录004.lean#L374) · [32](重庆市消费者权益保护条例.lean#L11) · [第 33 条 · 同一记录可选事项核对](条文补录6701.lean#L1131) · [第 34 条 · 两项禁止](条文补录602.lean#L586) · [第 35 条 · 逐项可选行为核对](条文补录7901.lean#L285) · [第 36 条 · 期限余量](数值规则.lean#L1566) · [第 37 条 · 日数余量](条文补录004.lean#L391) · [第 38 条 · 条件义务](条文补录402.lean#L1575) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L992) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L1006) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L236) · [第 42 条 · 条件权利行使](条文补录901.lean#L1507) · [第 43 条 · 分句条件义务](条文补录602.lean#L599) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L1020) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L1034) · [第 46 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 47 条 · 条件与规范方向核对](条文补录7001.lean#L266) · [第 48 条 · 罚款上限](条文补录101.lean#L2168) · [第 49 条 · 罚款上限](条文补录101.lean#L2179) · [第 50 条 · 倍数罚款](条文补录101.lean#L2190) · [第 51 条 · 罚款区间](条文补录004.lean#L407) · [第 52 条 · 罚款上限](条文补录102.lean#L13) · [第 53 条 · 罚款上限](条文补录102.lean#L24) · [第 54 条 · 罚款上限](条文补录102.lean#L35) · [第 55 条 · 罚款上限](条文补录102.lean#L46) · [第 56 条 · 倍数罚款](条文补录102.lean#L57) · [第 57 条 · 条件许可行为](条文补录901.lean#L1520) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1482) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1495) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1508) · [第 61 条 · 参照执行与事项核对](条文补录8501.lean#L417) · [第 62 条 · 何时开始施行](条文补录004.lean#L420) |
| [重庆市消防条例](原文/重庆市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1376) · [第 2 条 · 地域和事项](条文补录302.lean#L1310) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L295) · [第 5 条 · 职责分工事项](条文补录801.lean#L1436) · [第 6 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L96) · [7](重庆市消防条例.lean#L11) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1538) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 10 条 · 义务](行为规范003.lean#L983) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 12 条 · 义务](行为规范003.lean#L987) · [第 13 条 · 分项义务](条文补录302.lean#L1326) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 15 条 · 分项义务](条文补录302.lean#L1348) · [第 16 条 · 分项义务](条文补录302.lean#L1369) · [第 17 条 · 分项义务](条文补录302.lean#L1390) · [第 18 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 19 条 · 分项义务](条文补录302.lean#L1410) · [第 20 条 · 逐年办理](条文补录1202.lean#L312) · [第 21 条 · 义务](行为规范003.lean#L991) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L425) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L910) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L443) · [第 25 条 · 条件义务](条文补录402.lean#L1588) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 27 条 · 阶段义务](条文补录501.lean#L1159) · [第 28 条 · 期限余量](数值规则.lean#L1580) · [第 29 条 · 规定要求核对](条文补录1401.lean#L1066) · [第 30 条 · 制定文件](条文补录1602.lean#L415) · [第 31 条 · 工作日数余量](条文补录004.lean#L433) · [第 32 条 · 条件义务](条文补录402.lean#L1601) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L1048) · [第 34 条 · 分句条件义务](条文补录602.lean#L612) · [第 35 条 · 数量下限](条文补录102.lean#L71) · [第 36 条 · 工作日数余量](条文补录004.lean#L448) · [第 37 条 · 周期办理](条文补录1202.lean#L325) · [第 38 条 · 义务](行为规范003.lean#L995) · [第 39 条 · 加强工作](条文补录1701.lean#L1169) · [第 40 条 · 依指定依据办理](条文补录1202.lean#L338) · [第 41 条 · 义务](行为规范003.lean#L999) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L1664) · [第 43 条 · 规划方案核对](条文补录1401.lean#L1079) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L1677) · [第 45 条 · 义务](行为规范003.lean#L1003) · [第 46 条 · 前件合读与履行义务](条文补录15302.lean#L461) · [第 47 条 · 义务](行为规范003.lean#L1007) · [第 48 条 · 义务](行为规范003.lean#L1011) · [第 49 条 · 义务](行为规范003.lean#L1015) · [第 50 条 · 前件合读与选择办理](条文补录15302.lean#L479) · [第 51 条 · 许可条件与依据](条文补录2101.lean#L766) · [第 52 条 · 明示主体的整句选择办理](条文补录14901.lean#L266) · [第 53 条 · 规定要求核对](条文补录1401.lean#L1092) · [第 54 条 · 鼓励事项](条文补录1501.lean#L1552) · [第 55 条 · 立即办理](条文补录1202.lean#L351) · [第 56 条 · 前件合读与履行义务](条文补录15302.lean#L497) · [第 57 条 · 条件义务](条文补录402.lean#L1614) · [第 58 条 · 条件义务](条文补录402.lean#L1627) · [第 59 条 · 行使条件与完整事项](条文补录2101.lean#L779) · [第 60 条 · 制定编制主体](条文补录2201.lean#L1182) · [第 61 条 · 加强工作](条文补录1701.lean#L1182) · [第 62 条 · 分句条件义务](条文补录602.lean#L625) · [第 63 条 · 条件许可行为](条文补录901.lean#L1533) · [第 64 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L61) · [第 65 条 · 建立或设立事项](条文补录1602.lean#L428) · [第 66 条 · 触发事实下的义务记录](条文补录14814.lean#L13) · [第 67 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 68 条 · 罚款区间](条文补录004.lean#L463) · [第 69 条 · 罚款区间](条文补录004.lean#L478) · [第 70 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L147) · [第 71 条 · 罚款区间](条文补录004.lean#L492) · [第 72 条 · 罚款区间](条文补录004.lean#L505) · [第 73 条 · 罚款区间](条文补录004.lean#L518) · [第 74 条 · 责令改正事项核对](条文补录8901.lean#L116) · [第 75 条 · 罚款区间](条文补录004.lean#L531) · [第 76 条 · 单独分句中的选择办理](条文补录16401.lean#L497) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L1521) · [第 78 条 · 何时开始施行](条文补录004.lean#L544) |
| [重庆市液化石油气经营管理条例](原文/重庆市液化石油气经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528) | 42 | [第 1 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L310) · [第 5 条 · 职责分工事项](条文补录801.lean#L1481) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 7 条 · 义务](行为规范003.lean#L1022) · [第 8 条 · 规划方案核对](条文补录1401.lean#L1118) · [第 9 条 · 期限余量](数值规则.lean#L1608) · [第 10 条 · 阶段义务](条文补录501.lean#L1172) · [第 11 条 · 条件禁止](条文补录402.lean#L1653) · [第 12 条 · 分项义务](条文补录302.lean#L1504) · [第 13 条 · 工作日数余量](条文补录004.lean#L671) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L536) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1690) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 17 条 · 会同办理](条文补录1202.lean#L364) · [第 18 条 · 分项义务](条文补录302.lean#L1526) · [第 19 条 · 义务](行为规范003.lean#L1026) · [第 20 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 21 条 · 义务](行为规范003.lean#L1030) · [第 22 条 · 义务](行为规范003.lean#L1034) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L515) · [第 24 条 · 分项义务](条文补录302.lean#L1546) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1703) · [第 26 条 · 义务](行为规范003.lean#L1038) · [第 27 条 · 义务](行为规范003.lean#L1042) · [第 28 条 · 阶段义务](条文补录501.lean#L1185) · [第 29 条 · 及时办理](条文补录1202.lean#L377) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 31 条 · 罚款区间](条文补录004.lean#L686) · [第 32 条 · 罚款区间](条文补录004.lean#L701) · [第 33 条 · 罚款区间](条文补录004.lean#L714) · [第 34 条 · 罚款区间](条文补录004.lean#L727) · [第 35 条 · 罚款区间](条文补录004.lean#L740) · [第 36 条 · 罚款区间](条文补录004.lean#L755) · [第 37 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 38 条 · 任一情形](条文补录004.lean#L768) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1048) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L420) · [41](重庆市液化石油气经营管理条例.lean#L11) · [第 42 条 · 指定事件之后的办理记录](条文补录14205.lean#L10) |
| [重庆市燃放烟花爆竹管理条例](原文/重庆市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01) | 21 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 地域和事项](条文补录302.lean#L1583) · [第 3 条 · 直接负责事项](条文补录801.lean#L1511) · [第 4 条 · 义务](行为规范003.lean#L1094) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L503) · [第 6 条 · 特定区域内外与界线核定](条文补录31601.lean#L26) · [第 7 条 · 组织与个人的权利适用及行使](条文补录25401.lean#L9) · [8](重庆市燃放烟花爆竹管理条例.lean#L11) · [第 9 条 · 报请办理环节与受文机关](条文补录29201.lean#L152) · [第 10 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L113) · [第 11 条 · 条件义务](条文补录402.lean#L1692) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L946) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L1224) · [14](重庆市燃放烟花爆竹管理条例.lean#L24) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L1237) · [第 16 条 · 罚款区间](数值规则.lean#L1664) · [第 17 条 · 罚款区间](条文补录004.lean#L1028) · [第 18 条 · 罚款区间](条文补录004.lean#L1043) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L1586) · [第 20 条 · 单位和所属人员的关联身份](条文补录31801.lean#L67) · [第 21 条 · 何时开始施行](条文补录14401.lean#L98) |
| [重庆市爱国卫生条例](原文/重庆市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1421) · [2](重庆市爱国卫生条例.lean#L11) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L372) · [4](重庆市爱国卫生条例.lean#L26) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L551) · [第 6 条 · 各级职责](条文补录701.lean#L1522) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L1147) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L822) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L589) · [第 10 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L1134) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L566) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L840) · [第 14 条 · 禁止行为](条文补录004.lean#L1056) · [15](重庆市爱国卫生条例.lean#L42) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L858) · [第 17 条 · 阶段义务](条文补录501.lean#L1250) · [第 18 条 · 工作日数余量](条文补录004.lean#L1073) · [第 19 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L299) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1151) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L1163) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L581) · [第 23 条 · 阶段义务](条文补录501.lean#L1263) · [第 24 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [25](重庆市爱国卫生条例.lean#L57) · [第 26 条 · 明列经办方与办理记录](条文补录12401.lean#L132) · [第 27 条 · 禁止](行为规范003.lean#L1101) · [第 28 条 · 责令事项及前提核对](条文补录13701.lean#L407) · [第 29 条 · 罚款区间](条文补录004.lean#L1086) · [第 30 条 · 罚款上限](条文补录102.lean#L107) · [第 31 条 · 罚款区间](数值规则.lean#L1677) · [第 32 条 · 责令改正主体](条文补录2201.lean#L1247) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L281) · [第 34 条 · 追责前提及认定核对](条文补录13701.lean#L425) · [第 35 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L181) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L236) · [第 37 条 · 何时开始施行](条文补录14202.lean#L1291) |
| [重庆市献血条例](原文/重庆市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd) | 44 | [1](重庆市献血条例.lean#L11) · [2](重庆市献血条例.lean#L25) · [第 3 条 · 鼓励事项](条文补录1501.lean#L1594) · [第 4 条 · 建立或设立事项](条文补录1602.lean#L493) · [5](重庆市献血条例.lean#L39) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1768) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1608) · [第 8 条 · 制定编制主体](条文补录2201.lean#L1286) · [第 9 条 · 并列五项任务](条文补录1102.lean#L832) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L806) · [第 11 条 · 义务](行为规范003.lean#L1182) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L997) · [第 13 条 · 逐年活动指定周核对](条文补录11301.lean#L56) · [第 14 条 · 逐年办理](条文补录1202.lean#L494) · [第 15 条 · 并列两项任务](条文补录1102.lean#L845) · [第 16 条 · 完整引文语境下的选择办理](条文补录17801.lean#L317) · [第 17 条 · 期限余量](数值规则.lean#L1716) · [第 18 条 · 为字限定与同案行为核对](条文补录8101.lean#L311) · [第 19 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L72) · [第 20 条 · 义务](行为规范003.lean#L1186) · [第 21 条 · 义务](行为规范003.lean#L1190) · [22](重庆市献血条例.lean#L55) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L826) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1781) · [25](重庆市献血条例.lean#L70) · [第 26 条 · 义务](行为规范003.lean#L1194) · [第 27 条 · 所引规范类别与依据范围](条文补录31701.lean#L99) · [28](重庆市献血条例.lean#L86) · [第 29 条 · 指定主体共同办理的核对](条文补录13901.lean#L520) · [第 30 条 · 并列三项任务](条文补录1102.lean#L858) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L1212) · [第 32 条 · 义务](行为规范003.lean#L1198) · [第 33 条 · 建立与健全事项](条文补录1602.lean#L506) · [34](重庆市献血条例.lean#L101) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L949) · [36](重庆市献血条例.lean#L120) · [第 37 条 · 阶段义务](条文补录501.lean#L1341) · [第 38 条 · 罚款区间](条文补录004.lean#L1644) · [第 39 条 · 罚款区间](条文补录004.lean#L1657) · [第 40 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L198) · [第 41 条 · 罚款区间](条文补录004.lean#L1670) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1651) · [43](重庆市献血条例.lean#L138) · [44](重庆市献血条例.lean#L152) |
| [重庆市环境保护条例](原文/重庆市环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d) | 102 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1466) · [第 2 条 · 地域和事项](条文补录302.lean#L1869) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [第 4 条 · 义务](行为规范004.lean#L12) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 6 条 · 并列两项任务](条文补录1102.lean#L871) · [第 7 条 · 并列两项任务](条文补录1102.lean#L884) · [第 8 条 · 义务](行为规范004.lean#L16) · [第 9 条 · 义务](行为规范004.lean#L20) · [第 10 条 · 各级职责](条文补录701.lean#L1535) · [第 11 条 · 义务](行为规范004.lean#L24) · [第 12 条 · 纳入或列入事项](条文补录1602.lean#L519) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L1257) · [第 14 条 · 义务和禁令分句分别核对](条文补录10301.lean#L348) · [第 15 条 · 义务](行为规范004.lean#L28) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L1118) · [第 17 条 · 日数余量](条文补录004.lean#L1683) · [第 18 条 · 分句条件义务](条文补录602.lean#L794) · [第 19 条 · 日数余量](条文补录004.lean#L1699) · [第 20 条 · 列举情形之一](条文补录302.lean#L1885) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L1132) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L587) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L761) · [第 24 条 · 条件义务](条文补录403.lean#L41) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L390) · [第 26 条 · 会同办理义务核对](条文补录4401.lean#L124) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 28 条 · 义务](行为规范004.lean#L32) · [第 29 条 · 制定编制主体](条文补录2201.lean#L1299) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L747) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L762) · [第 32 条 · 并列两项任务](条文补录1102.lean#L897) · [第 33 条 · 义务](行为规范004.lean#L36) · [第 34 条 · 义务](行为规范004.lean#L40) · [第 35 条 · 义务](行为规范004.lean#L44) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L476) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 38 条 · 依指定依据办理](条文补录1202.lean#L507) · [第 39 条 · 期限余量](数值规则.lean#L1732) · [第 40 条 · 数量下限](条文补录102.lean#L173) · [41](重庆市环境保护条例.lean#L11) · [第 42 条 · 任一情形](条文补录004.lean#L1716) · [第 43 条 · 义务](行为规范004.lean#L48) · [第 44 条 · 社会公开](条文补录1202.lean#L520) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L1794) · [第 46 条 · 分句条件义务](条文补录602.lean#L807) · [第 47 条 · 擅自行为限制](条文补录1301.lean#L1807) · [第 48 条 · 义务](行为规范004.lean#L52) · [第 49 条 · 义务](行为规范004.lean#L56) · [第 50 条 · 普遍禁止](条文补录701.lean#L1548) · [第 51 条 · 条件禁止](条文补录403.lean#L54) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L1820) · [第 53 条 · 明示依据与义务适用事项](条文补录25501.lean#L57) · [第 54 条 · 标准规范核对](条文补录1401.lean#L1157) · [第 55 条 · 制度运行与推行核对](条文补录7201.lean#L596) · [第 56 条 · 前件合读与禁止行为](条文补录15302.lean#L623) · [第 57 条 · 阶段义务](条文补录501.lean#L1354) · [第 58 条 · 直接禁止行为](条文补录1302.lean#L13) · [第 59 条 · 单独分句中的禁止行为](条文补录16401.lean#L533) · [第 60 条 · 规定要求核对](条文补录1401.lean#L1170) · [第 61 条 · 单独分句中的禁止行为](条文补录16401.lean#L551) · [第 62 条 · 督促职责核对](条文补录2801.lean#L962) · [第 63 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L215) · [第 64 条 · 条件义务](条文补录403.lean#L67) · [第 65 条 · 义务](行为规范004.lean#L60) · [第 66 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 67 条 · 日数余量](条文补录004.lean#L1732) · [第 68 条 · 日数余量](条文补录004.lean#L1746) · [第 69 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L93) · [第 70 条 · 义务](行为规范004.lean#L64) · [第 71 条 · 义务](行为规范004.lean#L68) · [第 72 条 · 日数余量](条文补录004.lean#L1760) · [第 73 条 · 前件和对应事项之事实前提](条文补录19501.lean#L494) · [第 74 条 · 条件义务](条文补录403.lean#L80) · [第 75 条 · 工作措施与目标分列核对](条文补录15005.lean#L12) · [第 76 条 · 并列义务](条文补录403.lean#L93) · [第 77 条 · 擅自行为限制](条文补录1302.lean#L26) · [第 78 条 · 依指定依据办理](条文补录1202.lean#L533) · [第 79 条 · 分句条件义务](条文补录602.lean#L820) · [第 80 条 · 并列两项任务](条文补录1102.lean#L910) · [第 81 条 · 前件合读与履行义务](条文补录15302.lean#L641) · [第 82 条 · 建立或设立事项](条文补录1602.lean#L532) · [第 83 条 · 明示公职主体的承办范围](条文补录23601.lean#L32) · [第 84 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L232) · [第 85 条 · 立即办理](条文补录1202.lean#L546) · [第 86 条 · 阶段义务](条文补录501.lean#L1367) · [第 87 条 · 阶段义务](条文补录501.lean#L1380) · [第 88 条 · 立即办理](条文补录1202.lean#L559) · [第 89 条 · 义务](行为规范004.lean#L72) · [第 90 条 · 罚款区间](条文补录004.lean#L1774) · [第 91 条 · 罚款区间](条文补录004.lean#L1790) · [第 92 条 · 罚款区间](条文补录004.lean#L1806) · [第 93 条 · 罚款区间](条文补录004.lean#L1819) · [第 94 条 · 罚款区间](条文补录004.lean#L1836) · [第 95 条 · 任一情形](条文补录004.lean#L1850) · [第 96 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1150) · [第 97 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L198) · [第 98 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L84) · [第 99 条 · 完整前件与适用依据分支](条文补录13201.lean#L385) · [第 100 条 · 主体许可行为](条文补录901.lean#L1598) · [第 101 条 · 完整前件与适用依据分支](条文补录13201.lean#L402) · [第 102 条 · 何时开始施行](条文补录14202.lean#L1333) |
| [重庆市禁毒条例](原文/重庆市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3) | 60 | [1](重庆市禁毒条例.lean#L11) · [2](重庆市禁毒条例.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L715) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L734) · [第 5 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 6 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L249) · [第 7 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 8 条 · 建立或设立事项](条文补录1602.lean#L766) · [第 9 条 · 义务](行为规范004.lean#L342) · [第 10 条 · 并列义务](条文补录403.lean#L288) · [11](重庆市禁毒条例.lean#L40) · [第 12 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 14 条 · 纳入或列入事项](条文补录1602.lean#L779) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L688) · [16](重庆市禁毒条例.lean#L55) · [17](重庆市禁毒条例.lean#L69) · [18](重庆市禁毒条例.lean#L221) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [20](重庆市禁毒条例.lean#L83) · [21](重庆市禁毒条例.lean#L97) · [第 22 条 · 日数余量](条文补录004.lean#L2378) · [23](重庆市禁毒条例.lean#L111) · [第 24 条 · 并列分句核对义务与义务](条文补录16501.lean#L66) · [第 25 条 · 数量下限](条文补录102.lean#L283) · [26](重庆市禁毒条例.lean#L127) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L753) · [第 29 条 · 工作日数余量](条文补录004.lean#L2392) · [第 30 条 · 日数余量](条文补录004.lean#L2407) · [第 31 条 · 工作日数余量](条文补录004.lean#L2422) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L1626) · [第 33 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L266) · [第 34 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L283) · [第 35 条 · 乡镇和街道职责](条文补录701.lean#L1639) · [第 36 条 · 期限余量](数值规则.lean#L1818) · [第 37 条 · 及时办理](条文补录1202.lean#L676) · [第 38 条 · 列举情形之一](条文补录303.lean#L203) · [第 39 条 · 未满周岁](条文补录102.lean#L296) · [第 40 条 · 未满周岁](条文补录102.lean#L313) · [第 41 条 · 标准规范核对](条文补录1401.lean#L1261) · [第 42 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L232) · [第 43 条 · 数量上限](条文补录102.lean#L324) · [第 44 条 · 条件义务](条文补录403.lean#L301) · [第 45 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [46](重庆市禁毒条例.lean#L141) · [47](重庆市禁毒条例.lean#L155) · [第 48 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L164) · [第 49 条 · 罚款区间](条文补录004.lean#L2437) · [第 50 条 · 罚款区间](条文补录004.lean#L2450) · [51](重庆市禁毒条例.lean#L171) · [第 52 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L606) · [第 53 条 · 罚款区间](条文补录004.lean#L2464) · [第 54 条 · 罚款区间](条文补录004.lean#L2477) · [第 55 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L249) · [第 56 条 · 罚款区间](条文补录004.lean#L2490) · [第 57 条 · 罚款区间](条文补录004.lean#L2503) · [第 58 条 · 罚款区间](条文补录004.lean#L2517) · [59](重庆市禁毒条例.lean#L187) · [第 60 条 · 何时开始施行](条文补录14401.lean#L112) |
| [重庆市科学技术协会条例](原文/重庆市科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1601) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L772) · [第 4 条 · 直接禁止行为](条文补录1302.lean#L130) · [5](重庆市科学技术协会条例.lean#L11) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L102) · [第 8 条 · 机构定位的正向归入](条文补录21201.lean#L210) · [9](重庆市科学技术协会条例.lean#L83) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 11 条 · 参照依据与可比性记录](条文补录13501.lean#L170) · [第 12 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L1219) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1269) · [14](重庆市科学技术协会条例.lean#L32) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L912) · [第 16 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L390) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L930) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L948) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L837) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L966) · [21](重庆市科学技术协会条例.lean#L53) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L1781) · [第 23 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L408) · [第 24 条 · 何时开始施行](条文补录14202.lean#L1389) |
| [重庆市科学技术普及条例](原文/重庆市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1616) · [第 2 条 · 地域和事项](条文补录303.lean#L240) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L206) · [第 4 条 · 原则适用核对](条文补录3801.lean#L278) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L1818) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L1019) · [第 8 条 · 各级职责](条文补录701.lean#L1665) · [9](重庆市科学技术普及条例.lean#L11) · [第 10 条 · 职责分工事项](条文补录801.lean#L1661) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L695) · [第 12 条 · 会同办理](条文补录1202.lean#L702) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L1678) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L1632) · [第 15 条 · 组织活动](条文补录1701.lean#L1312) · [第 16 条 · 加强工作](条文补录1701.lean#L1325) · [第 17 条 · 结合特定情况办理](条文补录1801.lean#L740) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L713) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L984) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L1324) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L731) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L317) · [24](重庆市科学技术普及条例.lean#L27) · [25](重庆市科学技术普及条例.lean#L44) · [第 26 条 · 公示公开要求](条文补录2401.lean#L661) · [第 27 条 · 依指定依据办理](条文补录1202.lean#L715) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L1340) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L525) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L1794) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L1807) · [32](重庆市科学技术普及条例.lean#L59) · [第 33 条 · 何时开始施行](条文补录14202.lean#L1403) |
| [重庆市科技创新促进条例](原文/重庆市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299) | 71 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L534) · [第 2 条 · 地域和事项](条文补录303.lean#L256) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L791) · [第 4 条 · 直接负责事项](条文补录801.lean#L1676) · [第 5 条 · 职责分工事项](条文补录801.lean#L1691) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1832) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1038) · [第 8 条 · 会同办理](条文补录1202.lean#L728) · [第 9 条 · 并列三项任务](条文补录1102.lean#L1209) · [第 10 条 · 依指定依据办理](条文补录1202.lean#L741) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L749) · [第 12 条 · 支持事项](条文补录1501.lean#L1846) · [第 13 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L544) · [第 14 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [第 15 条 · 并列两项任务](条文补录1102.lean#L1222) · [第 16 条 · 并列两项任务](条文补录1102.lean#L1235) · [17](重庆市科技创新促进条例.lean#L11) · [第 18 条 · 并列三项任务](条文补录1102.lean#L1248) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1860) · [第 20 条 · 并列三项任务](条文补录1102.lean#L1261) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1889) · [22](重庆市科技创新促进条例.lean#L29) · [第 23 条 · 制度建设动作核对](条文补录7201.lean#L656) · [第 24 条 · 会同办理](条文补录1202.lean#L754) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 26 条 · 建立与健全事项](条文补录1602.lean#L805) · [27](重庆市科技创新促进条例.lean#L46) · [第 28 条 · 并列两项任务](条文补录1102.lean#L1274) · [第 29 条 · 条件许可行为](条文补录901.lean#L1728) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1917) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L1931) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L525) · [33](重庆市科技创新促进条例.lean#L66) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [第 35 条 · 鼓励事项](条文补录1501.lean#L1874) · [第 36 条 · 制度建设动作核对](条文补录7201.lean#L671) · [第 37 条 · 可选办理依据核对](条文补录6301.lean#L170) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1945) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1888) · [第 40 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 41 条 · 建立与健全事项](条文补录1602.lean#L818) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 43 条 · 并列两项任务](条文补录1102.lean#L1287) · [第 44 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1959) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 47 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 48 条 · 制度建设动作核对](条文补录7201.lean#L686) · [第 49 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L639) · [50](重庆市科技创新促进条例.lean#L92) · [第 51 条 · 并列两项任务](条文补录1102.lean#L1300) · [第 52 条 · 遵照依据核对](条文补录2701.lean#L701) · [第 53 条 · 建立或设立事项](条文补录1602.lean#L831) · [第 54 条 · 明列依据与办理记录核对](条文补录7401.lean#L806) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1286) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L1195) · [第 57 条 · 建立或设立事项](条文补录1602.lean#L844) · [第 58 条 · 政策表述与事项](条文补录1902.lean#L13) · [第 59 条 · 会同办理](条文补录1202.lean#L767) · [第 60 条 · 并列四项任务](条文补录1102.lean#L1313) · [第 61 条 · 政策表述与资格](条文补录1902.lean#L27) · [第 62 条 · 条件许可行为](条文补录901.lean#L1741) · [第 63 条 · 应为事项正反记录核对](条文补录9701.lean#L1652) · [第 64 条 · 可选办理依据核对](条文补录6301.lean#L186) · [第 65 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L232) · [第 66 条 · 处分对象与直接责任核对](条文补录8701.lean#L155) · [第 67 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L389) · [第 68 条 · 按明文援引核对办理](条文补录9401.lean#L544) · [第 69 条 · 完整前件与适用依据分支](条文补录13201.lean#L436) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L1820) · [第 71 条 · 何时开始施行](条文补录14203.lean#L14) |
| [重庆市突发事件应对条例](原文/重庆市突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627) | 68 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L173) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L566) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L453) · [第 4 条 · 前件合读与履行义务](条文补录15302.lean#L767) · [第 5 条 · 并列三项任务](条文补录1102.lean#L1326) · [第 6 条 · 纳入或列入事项](条文补录1602.lean#L857) · [第 7 条 · 义务](行为规范004.lean#L360) · [第 8 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [9](重庆市突发事件应对条例.lean#L11) · [第 10 条 · 条件义务](条文补录403.lean#L340) · [第 11 条 · 结合特定情况办理](条文补录1801.lean#L753) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L852) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L677) · [第 15 条 · 条件义务](条文补录403.lean#L353) · [第 16 条 · 前件合读与选择办理](条文补录15302.lean#L785) · [第 17 条 · 明示公职主体的承办范围](条文补录23601.lean#L54) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L1691) · [第 19 条 · 依指定依据办理](条文补录1202.lean#L780) · [第 20 条 · 周期办理](条文补录1202.lean#L793) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L803) · [第 22 条 · 纳入或列入事项](条文补录1602.lean#L870) · [第 23 条 · 并列行为核对](条文补录2301.lean#L768) · [第 24 条 · 普遍禁止](条文补录701.lean#L1704) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L766) · [第 27 条 · 及时办理](条文补录1202.lean#L806) · [第 28 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L93) · [第 29 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L181) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L230) · [第 31 条 · 清单义务适用](条文补录2001.lean#L587) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L1717) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L334) · [第 34 条 · 健全或完善事项](条文补录1602.lean#L883) · [第 35 条 · 并列两项任务](条文补录1102.lean#L1339) · [36](重庆市突发事件应对条例.lean#L32) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1902) · [第 39 条 · 建立与健全事项](条文补录1602.lean#L896) · [第 40 条 · 首项明确行为的履行义务](条文补录18401.lean#L402) · [第 41 条 · 并列两项任务](条文补录1102.lean#L1352) · [第 42 条 · 立即办理](条文补录1202.lean#L819) · [第 43 条 · 乡镇和街道职责](条文补录701.lean#L1730) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [第 45 条 · 单类引用要求核对](条文补录5201.lean#L867) · [第 46 条 · 单独分句中的履行义务](条文补录16401.lean#L605) · [第 47 条 · 分句条件义务](条文补录602.lean#L1015) · [第 48 条 · 建立与健全事项](条文补录1602.lean#L909) · [第 49 条 · 义务](行为规范004.lean#L364) · [第 50 条 · 立即办理](条文补录1202.lean#L832) · [第 51 条 · 乡镇和街道职责](条文补录701.lean#L1743) · [第 52 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L176) · [第 53 条 · 所引规范类别与依据范围](条文补录31701.lean#L114) · [第 54 条 · 立即办理](条文补录1202.lean#L845) · [第 55 条 · 批准或同意等前提](条文补录501.lean#L1445) · [第 56 条 · 并列行为核对](条文补录2301.lean#L782) · [第 57 条 · 前件合读与履行义务](条文补录15302.lean#L839) · [第 58 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L198) · [第 59 条 · 条件义务](条文补录403.lean#L366) · [第 60 条 · 立即办理](条文补录1202.lean#L858) · [第 61 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1303) · [第 62 条 · 办理程度核对](条文补录2501.lean#L884) · [第 63 条 · 条件义务](条文补录403.lean#L379) · [第 64 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L715) · [第 65 条 · 另有规定援引核对](条文补录8001.lean#L581) · [第 66 条 · 罚款上限](条文补录102.lean#L335) · [第 67 条 · 刑事责任分支](条文补录1002.lean#L13) · [第 68 条 · 何时开始施行](条文补录005.lean#L27) |
| [重庆市精神卫生条例](原文/重庆市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1631) · [第 2 条 · 地域和事项](条文补录303.lean#L272) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L810) · [第 4 条 · 适用语境与履行义务](条文补录14832.lean#L79) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L1756) · [第 6 条 · 职责分工事项](条文补录801.lean#L1706) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L41) · [第 8 条 · 分项义务](条文补录303.lean#L288) · [第 9 条 · 义务](行为规范004.lean#L371) · [第 10 条 · 两项义务分句核对](条文补录4901.lean#L233) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L882) · [第 12 条 · 并列两项任务](条文补录1102.lean#L1365) · [第 13 条 · 建立或设立事项](条文补录1602.lean#L922) · [第 14 条 · 组织开展活动](条文补录1701.lean#L1338) · [第 15 条 · 义务](行为规范004.lean#L375) · [第 16 条 · 分句条件义务](条文补录602.lean#L1028) · [第 17 条 · 义务](行为规范004.lean#L379) · [第 18 条 · 义务](行为规范004.lean#L383) · [第 19 条 · 义务](行为规范004.lean#L387) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L623) · [第 21 条 · 义务](行为规范004.lean#L391) · [第 22 条 · 义务](行为规范004.lean#L395) · [第 23 条 · 两项禁止](条文补录602.lean#L1041) · [第 24 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 25 条 · 条件许可行为](条文补录901.lean#L1754) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1916) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L1054) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L641) · [第 30 条 · 条件义务](条文补录403.lean#L392) · [第 31 条 · 义务](行为规范004.lean#L399) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L351) · [第 33 条 · 建立或设立事项](条文补录1602.lean#L935) · [第 34 条 · 义务](行为规范004.lean#L403) · [第 35 条 · 义务](行为规范004.lean#L407) · [第 36 条 · 并列行为核对](条文补录2301.lean#L796) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1930) · [第 38 条 · 分项义务](条文补录303.lean#L309) · [第 39 条 · 乡镇和街道职责](条文补录701.lean#L1769) · [第 40 条 · 及时办理](条文补录1202.lean#L871) · [第 41 条 · 义务](行为规范004.lean#L411) · [42](重庆市精神卫生条例.lean#L11) · [第 43 条 · 前件合读与选择办理](条文补录15302.lean#L875) · [第 44 条 · 根据实际情况办理](条文补录1801.lean#L779) · [第 45 条 · 前件合读与履行义务](条文补录15302.lean#L893) · [第 46 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L734) · [第 47 条 · 义务](行为规范004.lean#L415) · [第 48 条 · 鼓励与支持事项](条文补录1501.lean#L1944) · [第 49 条 · 并列两项任务](条文补录1102.lean#L1378) · [第 50 条 · 并列行为核对](条文补录2301.lean#L810) · [第 51 条 · 刑事责任分支](条文补录1002.lean#L26) · [第 52 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L407) · [第 53 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L425) · [第 54 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 55 条 · 何时开始施行](条文补录005.lean#L40) |
| [重庆市绿化条例](原文/重庆市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L588) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L326) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L426) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L355) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1958) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L116) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 9 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L444) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L371) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L1002) · [12](重庆市绿化条例.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L824) · [第 14 条 · 机关承办候选逐项核对](条文补录6601.lean#L170) · [第 15 条 · 办理管理主体](条文补录2201.lean#L1377) · [第 16 条 · 办理管理主体](条文补录2201.lean#L1390) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L146) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L1020) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 20 条 · 义务履行逐份记录核对](条文补录14829.lean#L12) · [第 21 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L947) · [第 23 条 · 条件义务](条文补录403.lean#L418) · [24](重庆市绿化条例.lean#L27) · [第 25 条 · 条件义务](条文补录403.lean#L431) · [第 26 条 · 责令事项及前提核对](条文补录13701.lean#L479) · [27](重庆市绿化条例.lean#L42) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L198) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1320) · [第 30 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L341) · [第 31 条 · 公告发布主体](条文补录2201.lean#L1403) · [32](重庆市绿化条例.lean#L68) · [第 33 条 · 何时开始施行](条文补录14203.lean#L56) |
| [重庆市自然灾害避险人员转移条例](原文/重庆市自然灾害避险人员转移条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1676) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L459) · [3](重庆市自然灾害避险人员转移条例.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 6 条 · 直接禁止行为](条文补录1302.lean#L182) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L132) · [第 8 条 · 组织活动](条文补录1701.lean#L1403) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L368) · [第 10 条 · 鼓励事项](条文补录1502.lean#L68) · [第 11 条 · 并列行为核对](条文补录2301.lean#L838) · [第 12 条 · 逐年办理](条文补录1202.lean#L975) · [第 13 条 · 并列三项任务](条文补录1102.lean#L1443) · [第 14 条 · 并列行为核对](条文补录2301.lean#L852) · [第 15 条 · 及时办理](条文补录1202.lean#L988) · [第 16 条 · 建立或设立事项](条文补录1602.lean#L1026) · [第 17 条 · 分句条件义务](条文补录602.lean#L1080) · [第 18 条 · 两项禁止](条文补录602.lean#L1093) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L983) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L371) · [第 21 条 · 立即办理](条文补录1202.lean#L1001) · [第 22 条 · 可选办理方式](条文补录3101.lean#L768) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L1388) · [第 24 条 · 条件许可行为](条文补录902.lean#L25) · [第 25 条 · 政策表述与事项](条文补录1902.lean#L97) · [第 26 条 · 阶段义务](条文补录501.lean#L1458) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L611) · [第 28 条 · 责令改正事项核对](条文补录8901.lean#L161) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1371) · [第 30 条 · 何时开始施行](条文补录005.lean#L224) |
| [重庆市船舶污染防治条例](原文/重庆市船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1706) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L151) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L1039) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L821) · [第 6 条 · 建立与健全事项](条文补录1602.lean#L1052) · [第 7 条 · 并列义务](条文补录403.lean#L535) · [第 8 条 · 同一记录可选事项核对](条文补录6701.lean#L1291) · [第 9 条 · 义务和禁令分句分别核对](条文补录10301.lean#L364) · [第 10 条 · 并列义务](条文补录403.lean#L548) · [第 11 条 · 免费办理](条文补录1202.lean#L1040) · [第 12 条 · 机构身份与应办事项记录](条文补录14822.lean#L100) · [第 13 条 · 并列方式核对](条文补录2301.lean#L866) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L626) · [第 15 条 · 规定要求核对](条文补录1401.lean#L1313) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L474) · [第 17 条 · 并列行为核对](条文补录2301.lean#L880) · [第 18 条 · 义务](行为规范004.lean#L553) · [19](重庆市船舶污染防治条例.lean#L11) · [第 20 条 · 直接禁止行为](条文补录1302.lean#L195) · [第 21 条 · 并列行为核对](条文补录2301.lean#L894) · [第 22 条 · 义务](行为规范004.lean#L557) · [第 23 条 · 并列三项任务](条文补录1102.lean#L1456) · [第 24 条 · 立即办理](条文补录1202.lean#L1053) · [第 25 条 · 条件义务](条文补录403.lean#L561) · [第 26 条 · 条件许可行为](条文补录902.lean#L38) · [第 27 条 · 地方治理明确措施的记录](条文补录21101.lean#L278) · [第 28 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 29 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L262) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1253) · [第 31 条 · 义务](行为规范004.lean#L561) · [第 32 条 · 罚款区间](条文补录005.lean#L290) · [第 33 条 · 罚款区间](数值规则.lean#L1907) · [第 34 条 · 罚款区间](条文补录005.lean#L303) · [第 35 条 · 罚款区间](条文补录005.lean#L316) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1388) · [第 37 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L114) · [第 38 条 · 何时开始施行](条文补录005.lean#L329) |
| [重庆市艾滋病防治条例](原文/重庆市艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54) | 51 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录303.lean#L408) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 4 条 · 加强工作](条文补录1701.lean#L1416) · [5](重庆市艾滋病防治条例.lean#L11) · [第 6 条 · 协助职责核对](条文补录2801.lean#L1053) · [第 7 条 · 义务与禁止](条文补录602.lean#L1106) · [第 8 条 · 整句前提与禁止行为](条文补录27101.lean#L45) · [第 9 条 · 前件合读与选择办理](条文补录15302.lean#L1001) · [第 10 条 · 制度建设动作核对](条文补录7201.lean#L731) · [第 11 条 · 村居委员会职责](条文补录702.lean#L53) · [第 12 条 · 并列两项任务](条文补录1102.lean#L1469) · [第 13 条 · 并列两项任务](条文补录1102.lean#L1482) · [第 14 条 · 分项义务](条文补录303.lean#L424) · [第 15 条 · 分项义务](条文补录303.lean#L446) · [第 16 条 · 并列两项任务](条文补录1102.lean#L1495) · [第 17 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L215) · [第 18 条 · 机构身份与应办事项记录](条文补录14822.lean#L118) · [第 19 条 · 义务](行为规范004.lean#L568) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L1019) · [第 21 条 · 义务](行为规范004.lean#L572) · [第 22 条 · 纳入或列入事项](条文补录1602.lean#L1065) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L791) · [第 24 条 · 义务](行为规范004.lean#L576) · [第 25 条 · 乡镇和街道职责](条文补录702.lean#L66) · [第 26 条 · 义务](行为规范004.lean#L580) · [27](重庆市艾滋病防治条例.lean#L33) · [第 28 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L135) · [第 29 条 · 义务](行为规范004.lean#L584) · [第 30 条 · 主体许可行为](条文补录902.lean#L51) · [第 31 条 · 鼓励事项](条文补录1502.lean#L96) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L818) · [第 33 条 · 普遍禁止](条文补录702.lean#L79) · [34](重庆市艾滋病防治条例.lean#L48) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L810) · [第 36 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L114) · [第 37 条 · 分句条件义务](条文补录602.lean#L1119) · [第 38 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L248) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L1037) · [第 40 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L165) · [第 41 条 · 前件合读与履行义务](条文补录15302.lean#L1055) · [第 42 条 · 并列三项任务](条文补录1102.lean#L1508) · [43](重庆市艾滋病防治条例.lean#L61) · [第 44 条 · 鼓励与支持事项](条文补录1502.lean#L110) · [第 45 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L641) · [第 47 条 · 任一情形](条文补录005.lean#L342) · [第 48 条 · 罚款区间](数值规则.lean#L1920) · [第 49 条 · 刑事责任分支](条文补录1002.lean#L91) · [第 50 条 · 刑事责任分支](条文补录1002.lean#L104) · [第 51 条 · 何时开始施行](条文补录14203.lean#L98) |
| [重庆市蚕种管理条例](原文/重庆市蚕种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1736) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L1732) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L462) · [第 4 条 · 按明文援引核对办理](条文补录9401.lean#L582) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L753) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L1420) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L1056) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L766) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [10](重庆市蚕种管理条例.lean#L11) · [11](重庆市蚕种管理条例.lean#L29) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L370) · [第 13 条 · 文书及材料核对](条文补录3001.lean#L428) · [第 14 条 · 适用语境与选择办理](条文补录13801.lean#L1099) · [第 15 条 · 经准许或通过后的事项时序](条文补录11201.lean#L120) · [第 16 条 · 直接禁止行为](条文补录1302.lean#L208) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L836) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L300) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L321) · [20](重庆市蚕种管理条例.lean#L42) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L1074) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L746) · [第 23 条 · 并列禁止记录核对](条文补录10101.lean#L432) · [24](重庆市蚕种管理条例.lean#L60) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L1436) · [第 26 条 · 逐项履行和适用性核对](条文补录7901.lean#L337) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L588) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L1401) · [第 29 条 · 明示必要前提与行为顺序](条文补录23301.lean#L72) · [第 30 条 · 会同机构与办理环节](条文补录7501.lean#L131) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L942) · [32](重庆市蚕种管理条例.lean#L78) · [33](重庆市蚕种管理条例.lean#L97) · [34](重庆市蚕种管理条例.lean#L115) · [第 35 条 · 阶段义务](条文补录501.lean#L1484) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L130) · [第 37 条 · 任一情形](条文补录005.lean#L358) · [第 38 条 · 同版引条前件](条文补录10201.lean#L102) · [第 39 条 · 赔偿和致损归属核对](条文补录13701.lean#L497) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L461) · [第 41 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 42 条 · 罚款区间](数值规则.lean#L1946) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1405) · [第 44 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L657) · [第 45 条 · 何时开始施行](条文补录14203.lean#L126) |
| [重庆市行政执法责任制条例](原文/重庆市行政执法责任制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L606) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L236) · [第 3 条 · 直接负责事项](条文补录801.lean#L1856) · [4](重庆市行政执法责任制条例.lean#L11) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L280) · [第 7 条 · 机构定位的正向归入](条文补录21201.lean#L232) · [第 8 条 · 条件义务](条文补录403.lean#L613) · [第 9 条 · 建立或设立事项](条文补录1602.lean#L1078) · [第 10 条 · 直接禁止行为](条文补录1302.lean#L221) · [第 11 条 · 义务](行为规范004.lean#L636) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L1307) · [第 13 条 · 期限余量](数值规则.lean#L1987) · [第 14 条 · 建立或设立事项](条文补录1602.lean#L1091) · [第 15 条 · 建立或设立事项](条文补录1602.lean#L1104) · [第 16 条 · 建立与健全事项](条文补录1602.lean#L1117) · [第 17 条 · 刑事责任分支](条文补录1002.lean#L156) · [第 18 条 · 条件义务](条文补录403.lean#L626) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L1468) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L659) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L890) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L419) · [第 23 条 · 何时开始施行](条文补录14203.lean#L168) |
| [重庆市见义勇为人员奖励和保护条例](原文/重庆市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L624) · [第 2 条 · 地域和事项](条文补录303.lean#L533) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 4 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L130) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L1116) · [第 6 条 · 纳入或列入事项](条文补录1602.lean#L1130) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L1079) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L601) · [第 9 条 · 主体许可行为](条文补录902.lean#L77) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L677) · [第 11 条 · 工作日数余量](条文补录005.lean#L435) · [第 12 条 · 义务](行为规范004.lean#L643) · [第 13 条 · 期限余量](数值规则.lean#L2001) · [第 14 条 · 义务](行为规范004.lean#L647) · [第 15 条 · 转引依据与办理记录](条文补录14817.lean#L42) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L461) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L1188) · [第 18 条 · 政策表述与事项](条文补录1902.lean#L139) · [第 19 条 · 条件许可行为](条文补录902.lean#L90) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L913) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L957) · [22](重庆市见义勇为人员奖励和保护条例.lean#L11) · [第 23 条 · 条件义务](条文补录403.lean#L639) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L657) · [第 25 条 · 制定编制主体](条文补录2201.lean#L1481) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L1419) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1456) · [第 28 条 · 条件义务](条文补录403.lean#L652) · [第 29 条 · 直接禁止行为](条文补录1302.lean#L234) · [第 30 条 · 分句条件义务](条文补录602.lean#L1171) · [第 31 条 · 条件义务](条文补录403.lean#L665) · [第 32 条 · 条件义务](条文补录403.lean#L678) · [33](重庆市见义勇为人员奖励和保护条例.lean#L24) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L674) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1473) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L169) · [第 37 条 · 责任承担和处理环节的核对](条文补录32301.lean#L24) · [第 38 条 · 刑事责任分支](条文补录1002.lean#L182) · [第 39 条 · 追责前提及认定核对](条文补录13701.lean#L515) · [第 40 条 · 刑事责任分支](条文补录1002.lean#L195) · [41](重庆市见义勇为人员奖励和保护条例.lean#L42) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L1133) · [第 43 条 · 参照依据与可比性记录](条文补录13501.lean#L202) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L487) · [第 45 条 · 何时开始施行](条文补录14203.lean#L182) |
| [重庆市道路交通安全条例](原文/重庆市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0) | 94 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1811) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L334) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1391) · [第 4 条 · 义务](行为规范004.lean#L783) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录14811.lean#L11) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L1118) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L167) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L147) · [第 9 条 · 数量上限](条文补录102.lean#L565) · [第 10 条 · 期限余量](数值规则.lean#L2077) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L792) · [第 12 条 · 依指定依据办理](条文补录1202.lean#L1131) · [第 13 条 · 分项义务](条文补录303.lean#L660) · [第 14 条 · 事项与原文指定办理方](条文补录18801.lean#L232) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L1167) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L605) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L1455) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L1184) · [第 19 条 · 任一情形](条文补录005.lean#L713) · [第 20 条 · 条件义务](条文补录403.lean#L782) · [21](重庆市道路交通安全条例.lean#L11) · [第 22 条 · 普遍禁止](条文补录702.lean#L118) · [第 23 条 · 分句条件义务](条文补录602.lean#L1262) · [第 24 条 · 日数余量](条文补录005.lean#L729) · [第 25 条 · 禁止](行为规范004.lean#L787) · [第 26 条 · 义务](行为规范004.lean#L791) · [第 27 条 · 义务](行为规范004.lean#L795) · [第 28 条 · 阶段义务](条文补录501.lean#L1536) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L266) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L936) · [第 31 条 · 擅自行为限制](条文补录1302.lean#L299) · [第 32 条 · 条件义务](条文补录403.lean#L795) · [第 33 条 · 日数余量](条文补录005.lean#L743) · [第 34 条 · 分句条件义务](条文补录602.lean#L1275) · [第 35 条 · 禁止](行为规范004.lean#L799) · [第 36 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L1109) · [第 38 条 · 事后禁令分支核对](条文补录3701.lean#L1272) · [第 39 条 · 按项核对明列禁止](条文补录9301.lean#L964) · [第 40 条 · 阶段义务](条文补录501.lean#L1549) · [第 41 条 · 分项义务](条文补录303.lean#L682) · [第 42 条 · 数量上限](条文补录102.lean#L578) · [第 43 条 · 行动与明示依据核对](条文补录2501.lean#L949) · [第 44 条 · 分项义务](条文补录303.lean#L700) · [第 45 条 · 并列禁止记录核对](条文补录10101.lean#L492) · [第 46 条 · 直接禁止行为](条文补录1302.lean#L312) · [第 47 条 · 前件和对应事项之事后办理](条文补录19501.lean#L530) · [第 48 条 · 分句条件义务](条文补录602.lean#L1288) · [第 49 条 · 逐项履行和适用性核对](条文补录7901.lean#L387) · [第 50 条 · 分项义务](条文补录303.lean#L719) · [第 51 条 · 直接禁止行为](条文补录1302.lean#L325) · [第 52 条 · 直接禁止行为](条文补录1302.lean#L338) · [第 53 条 · 直接禁止行为](条文补录1302.lean#L351) · [第 54 条 · 触发事实下的禁令记录](条文补录12301.lean#L81) · [第 55 条 · 分句条件义务](条文补录602.lean#L1301) · [第 56 条 · 直接禁止行为](条文补录1302.lean#L364) · [第 57 条 · 义务](行为规范004.lean#L803) · [第 58 条 · 主体许可行为](条文补录902.lean#L129) · [第 59 条 · 分句明示机构与承办事项](条文补录16201.lean#L226) · [第 60 条 · 前件合读与履行义务](条文补录15302.lean#L1127) · [第 61 条 · 义务](行为规范004.lean#L807) · [第 62 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L725) · [第 63 条 · 义务](行为规范004.lean#L811) · [第 64 条 · 前件合读与履行义务](条文补录15302.lean#L1145) · [第 65 条 · 日数余量](条文补录005.lean#L757) · [第 66 条 · 前件合读与履行义务](条文补录15302.lean#L1163) · [第 67 条 · 比例上限](条文补录102.lean#L590) · [第 68 条 · 分句条件义务](条文补录602.lean#L1314) · [第 69 条 · 义务](行为规范004.lean#L815) · [第 70 条 · 义务](行为规范004.lean#L819) · [第 71 条 · 义务与禁止](条文补录602.lean#L1327) · [第 72 条 · 条件义务](条文补录403.lean#L808) · [第 73 条 · 义务](行为规范004.lean#L823) · [第 74 条 · 前件合读与履行义务](条文补录15302.lean#L1181) · [第 75 条 · 及时办理](条文补录1202.lean#L1144) · [第 76 条 · 罚款上限](条文补录102.lean#L608) · [第 77 条 · 罚款区间](条文补录005.lean#L771) · [第 78 条 · 罚款区间](条文补录005.lean#L785) · [第 79 条 · 任一情形](条文补录005.lean#L798) · [第 80 条 · 罚款区间](条文补录005.lean#L815) · [第 81 条 · 罚款区间](条文补录005.lean#L828) · [第 82 条 · 罚款区间](条文补录005.lean#L853) · [第 83 条 · 罚款区间](条文补录005.lean#L866) · [第 84 条 · 任一情形](条文补录005.lean#L884) · [第 85 条 · 罚款区间](条文补录005.lean#L904) · [第 86 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1541) · [第 87 条 · 罚款区间](条文补录005.lean#L922) · [第 88 条 · 日数余量](条文补录005.lean#L936) · [第 89 条 · 日数余量](条文补录005.lean#L949) · [第 90 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L129) · [第 91 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1558) · [第 92 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L64) · [第 93 条 · 单类引用要求核对](条文补录5201.lean#L972) · [第 94 条 · 何时开始施行](条文补录14203.lean#L238) |
| [重庆市道路运输管理条例](原文/重庆市道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b) | 96 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1826) · [第 2 条 · 地域和事项](条文补录303.lean#L739) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1404) · [第 4 条 · 并列四项任务](条文补录1102.lean#L1547) · [第 5 条 · 直接负责事项](条文补录801.lean#L1916) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L1201) · [第 7 条 · 义务](行为规范004.lean#L830) · [第 8 条 · 条件义务](条文补录403.lean#L821) · [第 9 条 · 规定要求核对](条文补录1401.lean#L1417) · [第 10 条 · 政策表述与事项](条文补录1902.lean#L181) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L250) · [第 12 条 · 两类旅游客运的分别管理](条文补录29301.lean#L25) · [第 13 条 · 全部条件](条文补录005.lean#L963) · [第 14 条 · 禁止事项正反记录核对](条文补录9701.lean#L1792) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L195) · [第 16 条 · 分项义务](条文补录303.lean#L757) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L695) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L1548) · [第 19 条 · 日数余量](条文补录005.lean#L982) · [第 20 条 · 许可条件与依据](条文补录2101.lean#L896) · [第 21 条 · 明示途径核对](条文补录2701.lean#L805) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L1218) · [第 23 条 · 分项义务](条文补录303.lean#L777) · [第 24 条 · 分句条件禁止](条文补录602.lean#L1340) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L909) · [第 26 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1564) · [第 27 条 · 条件义务](条文补录403.lean#L834) · [第 28 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L170) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L1286) · [第 30 条 · 前件合读与禁止行为](条文补录15302.lean#L1199) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L1473) · [第 32 条 · 规定要求核对](条文补录1401.lean#L1430) · [第 33 条 · 条件许可行为](条文补录902.lean#L142) · [第 34 条 · 公示公开要求](条文补录2401.lean#L687) · [第 35 条 · 完整引文语境下的履行义务](条文补录17801.lean#L389) · [第 36 条 · 义务](行为规范004.lean#L834) · [第 37 条 · 义务与禁止](条文补录602.lean#L1353) · [第 38 条 · 义务](行为规范004.lean#L838) · [第 39 条 · 义务](行为规范004.lean#L842) · [第 40 条 · 禁止行为](条文补录005.lean#L995) · [第 41 条 · 义务](行为规范004.lean#L846) · [第 42 条 · 义务](行为规范004.lean#L850) · [第 43 条 · 禁止行为](条文补录005.lean#L1014) · [第 44 条 · 禁止行为](条文补录005.lean#L1031) · [第 45 条 · 义务](行为规范004.lean#L854) · [第 46 条 · 分项义务](条文补录303.lean#L799) · [第 47 条 · 条件义务](条文补录403.lean#L847) · [第 48 条 · 条件义务](条文补录403.lean#L860) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L1491) · [第 50 条 · 条件义务](条文补录403.lean#L873) · [第 51 条 · 工作日数余量](条文补录005.lean#L1048) · [第 52 条 · 直接禁止行为](条文补录1302.lean#L377) · [第 53 条 · 主语或事项与履行记录](条文补录10701.lean#L1509) · [第 54 条 · 义务](行为规范004.lean#L858) · [第 55 条 · 义务](行为规范004.lean#L862) · [第 56 条 · 禁令中的两个并列分支](条文补录11801.lean#L30) · [第 57 条 · 可选办理方式](条文补录3101.lean#L796) · [第 58 条 · 直接禁止行为](条文补录1302.lean#L390) · [第 59 条 · 按明文援引核对办理](条文补录9401.lean#L639) · [第 60 条 · 义务](行为规范004.lean#L866) · [第 61 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 62 条 · 并列三项任务](条文补录1102.lean#L1560) · [第 63 条 · 加强工作力度核对](条文补录2801.lean#L1131) · [第 64 条 · 义务](行为规范004.lean#L870) · [第 65 条 · 义务和义务分句分别核对](条文补录10301.lean#L396) · [第 66 条 · 同一记录办理事项核对](条文补录6701.lean#L1339) · [第 67 条 · 条件下的两项义务](条文补录602.lean#L1366) · [68](重庆市道路运输管理条例.lean#L11) · [第 69 条 · 条件许可行为](条文补录902.lean#L155) · [第 70 条 · 日数余量](条文补录005.lean#L1062) · [第 71 条 · 罚款区间](条文补录005.lean#L1076) · [第 72 条 · 任一情形](条文补录005.lean#L1092) · [第 73 条 · 罚款区间](条文补录005.lean#L1107) · [第 74 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L300) · [第 75 条 · 任一情形](条文补录005.lean#L1122) · [第 76 条 · 罚款区间](条文补录005.lean#L1139) · [第 77 条 · 任一情形](条文补录005.lean#L1158) · [第 78 条 · 任一情形](条文补录005.lean#L1180) · [第 79 条 · 罚款区间](条文补录005.lean#L1195) · [第 80 条 · 任一情形](条文补录005.lean#L1208) · [第 81 条 · 罚款区间](条文补录005.lean#L1223) · [第 82 条 · 罚款区间](条文补录005.lean#L1236) · [第 83 条 · 罚款区间](条文补录005.lean#L1254) · [第 84 条 · 罚款区间](条文补录005.lean#L1267) · [第 85 条 · 罚款区间](条文补录005.lean#L1284) · [第 86 条 · 任一情形](条文补录005.lean#L1297) · [第 87 条 · 罚款区间](数值规则.lean#L2090) · [第 88 条 · 列举情形之一](条文补录303.lean#L824) · [第 89 条 · 直接禁止行为](条文补录1302.lean#L403) · [第 90 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L479) · [第 91 条 · 分句条件义务](条文补录602.lean#L1379) · [第 92 条 · 列举行为择一核对](条文补录4201.lean#L753) · [第 93 条 · 并列三项任务](条文补录1102.lean#L1573) · [第 94 条 · 分项释义同一对象核对](条文补录9201.lean#L431) · [第 95 条 · 明列依据与办理记录核对](条文补录7401.lean#L911) · [第 96 条 · 何时开始施行](条文补录14203.lean#L252) |
| [重庆市遗体和人体器官捐献条例](原文/重庆市遗体和人体器官捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a) | 50 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L179) · [第 3 条 · 直接禁止行为](条文补录1302.lean#L416) · [第 4 条 · 两项政策用词核对](条文补录6401.lean#L219) · [第 5 条 · 直接负责事项](条文补录801.lean#L1931) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L138) · [第 8 条 · 表彰适用对象核对](条文补录4801.lean#L162) · [第 9 条 · 社会公开](条文补录1202.lean#L1157) · [第 10 条 · 清单许可适用](条文补录2001.lean#L629) · [第 11 条 · 两条可选路径核对](条文补录5301.lean#L249) · [第 12 条 · 阶段义务](条文补录501.lean#L1562) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L1580) · [第 14 条 · 阶段禁止](条文补录501.lean#L1575) · [第 15 条 · 任一情形](条文补录005.lean#L1312) · [第 16 条 · 履行时间限定核对](条文补录6201.lean#L298) · [第 17 条 · 及时办理](条文补录1202.lean#L1170) · [第 18 条 · 社会公开](条文补录1202.lean#L1183) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L981) · [第 20 条 · 工作日数余量](条文补录005.lean#L1328) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L1812) · [第 22 条 · 及时办理](条文补录1202.lean#L1196) · [第 23 条 · 社会公开](条文补录1202.lean#L1209) · [第 24 条 · 义务](行为规范004.lean#L877) · [第 25 条 · 义务](行为规范004.lean#L881) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L1217) · [27](重庆市遗体和人体器官捐献条例.lean#L11) · [第 28 条 · 工作日数余量](条文补录005.lean#L1341) · [第 29 条 · 定义的属类与限定语核对](条文补录7301.lean#L251) · [第 30 条 · 阶段义务](条文补录501.lean#L1588) · [第 31 条 · 义务](行为规范004.lean#L885) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L1235) · [第 33 条 · 义务](行为规范004.lean#L889) · [34](重庆市遗体和人体器官捐献条例.lean#L30) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L1253) · [第 36 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L79) · [第 37 条 · 地方治理明确措施的记录](条文补录21101.lean#L335) · [第 38 条 · 义务](行为规范004.lean#L893) · [第 39 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L1355) · [第 41 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L284) · [第 42 条 · 主体权利行使](条文补录902.lean#L168) · [第 43 条 · 刑事责任分支](条文补录1002.lean#L260) · [第 44 条 · 责令事项核对](条文补录2601.lean#L362) · [第 45 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L497) · [第 46 条 · 罚款区间](数值规则.lean#L2103) · [第 47 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L515) · [第 48 条 · 刑事责任分支](条文补录1002.lean#L273) · [第 49 条 · 刑事责任分支](条文补录1002.lean#L286) · [第 50 条 · 何时开始施行](条文补录14203.lean#L266) |
| [重庆市野生动物保护规定](原文/重庆市野生动物保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d) | 30 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 地域和事项](条文补录303.lean#L859) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L156) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L244) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L262) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L1289) · [第 7 条 · 义务](行为规范004.lean#L939) · [第 8 条 · 组织实施主体](条文补录2201.lean#L1507) · [第 9 条 · 分项义务](条文补录303.lean#L875) · [第 10 条 · 会同办理](条文补录1202.lean#L1274) · [第 11 条 · 条件许可行为](条文补录902.lean#L181) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L1307) · [第 13 条 · 鼓励事项](条文补录1502.lean#L166) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L713) · [15](重庆市野生动物保护规定.lean#L11) · [第 16 条 · 阶段义务](条文补录501.lean#L1614) · [第 17 条 · 提前量](条文补录102.lean#L644) · [第 18 条 · 禁止行为](条文补录005.lean#L1479) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L731) · [第 20 条 · 分项义务](条文补录303.lean#L895) · [第 21 条 · 及时办理](条文补录1202.lean#L1287) · [第 22 条 · 义务](行为规范004.lean#L943) · [第 23 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L742) · [第 24 条 · 倍数罚款](条文补录102.lean#L659) · [第 25 条 · 罚款区间](条文补录005.lean#L1496) · [第 26 条 · 罚款区间](数值规则.lean#L2130) · [第 27 条 · 罚款区间](条文补录005.lean#L1512) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L656) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L250) · [第 30 条 · 何时开始施行](条文补录005.lean#L1528) |
| [重庆市长江防护林体系管理条例](原文/重庆市长江防护林体系管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1871) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L348) · [3](重庆市长江防护林体系管理条例.lean#L11) · [4](重庆市长江防护林体系管理条例.lean#L33) · [第 5 条 · 职责分工事项](条文补录801.lean#L1961) · [第 6 条 · 指定单位办理及其前提](条文补录23601.lean#L98) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L1387) · [第 8 条 · 经指定机关办理的程序前提](条文补录29201.lean#L188) · [第 9 条 · 经准许或通过后的事项时序](条文补录11201.lean#L138) · [第 10 条 · 义务](行为规范004.lean#L993) · [第 11 条 · 完整前件与应办分支](条文补录14808.lean#L28) · [12](重庆市长江防护林体系管理条例.lean#L56) · [第 13 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L69) · [14](重庆市长江防护林体系管理条例.lean#L76) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L1152) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L234) · [第 17 条 · 两条可选路径核对](条文补录5301.lean#L263) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1325) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L761) · [第 20 条 · 义务](行为规范004.lean#L997) · [21](重庆市长江防护林体系管理条例.lean#L96) · [22](重庆市长江防护林体系管理条例.lean#L114) · [第 23 条 · 办理管理主体](条文补录2201.lean#L1520) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L1171) · [第 25 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 26 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L548) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L954) · [第 29 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L102) · [第 30 条 · 数量下限](条文补录102.lean#L695) · [第 31 条 · 直接禁止行为](条文补录1302.lean#L455) · [第 32 条 · 可选办理方式](条文补录3101.lean#L810) · [第 33 条 · 直接禁止行为](条文补录1302.lean#L468) · [第 34 条 · 同一记录可选事项核对](条文补录6701.lean#L1403) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L848) · [36](重庆市长江防护林体系管理条例.lean#L136) · [第 37 条 · 责令事项及前提核对](条文补录13701.lean#L551) · [第 38 条 · 罚款区间](数值规则.lean#L2156) · [第 39 条 · 倍数罚款](条文补录102.lean#L708) · [第 40 条 · 刑事责任分支](条文补录1002.lean#L351) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L970) · [第 42 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L266) · [43](重庆市长江防护林体系管理条例.lean#L156) · [第 44 条 · 何时开始施行](条文补录14401.lean#L126) |
| [重庆市防震减灾条例](原文/重庆市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6) | 37 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L165) · [第 2 条 · 地域和事项](条文补录303.lean#L975) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L82) · [5](重庆市防震减灾条例.lean#L11) · [第 6 条 · 办理管理主体](条文补录2201.lean#L1533) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L131) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L223) · [第 9 条 · 义务](行为规范004.lean#L1015) · [第 10 条 · 建立或设立事项](条文补录1602.lean#L1208) · [第 11 条 · 义务](行为规范004.lean#L1019) · [第 12 条 · 依规办理核对](条文补录3801.lean#L362) · [第 13 条 · 登记备案要求](条文补录2401.lean#L713) · [第 14 条 · 阶段禁止](条文补录501.lean#L1653) · [第 15 条 · 义务](行为规范004.lean#L1023) · [第 16 条 · 义务](行为规范004.lean#L1027) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L1644) · [第 18 条 · 制定编制主体](条文补录2201.lean#L1546) · [第 19 条 · 直接负责事项](条文补录801.lean#L1976) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L1378) · [第 21 条 · 并列三项任务](条文补录1102.lean#L1638) · [第 22 条 · 义务](行为规范004.lean#L1031) · [第 23 条 · 并列两项任务](条文补录1102.lean#L1651) · [第 24 条 · 义务](行为规范004.lean#L1035) · [第 25 条 · 并列公开核对](条文补录2301.lean#L992) · [第 26 条 · 义务](行为规范004.lean#L1039) · [第 27 条 · 并列三项任务](条文补录1102.lean#L1664) · [第 28 条 · 建立或设立事项](条文补录1602.lean#L1221) · [第 29 条 · 义务](行为规范004.lean#L1043) · [第 30 条 · 及时办理](条文补录1202.lean#L1391) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L941) · [第 32 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1372) · [第 33 条 · 罚款区间](条文补录005.lean#L1597) · [第 34 条 · 罚款区间](条文补录005.lean#L1610) · [第 35 条 · 罚款区间](数值规则.lean#L2182) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L566) · [第 37 条 · 何时开始施行](条文补录005.lean#L1623) |
| [重庆市集体合同条例](原文/重庆市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498) | 58 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L642) · [第 2 条 · 地域和事项](条文补录303.lean#L991) · [第 3 条 · 义务](行为规范004.lean#L1050) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1456) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L471) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L100) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L656) · [第 8 条 · 禁止行为逐份记录核对](条文补录9101.lean#L1164) · [第 9 条 · 直接禁止行为](条文补录1302.lean#L481) · [第 10 条 · 条件义务](条文补录403.lean#L990) · [第 11 条 · 可选行为记录](条文补录9901.lean#L354) · [第 12 条 · 分项义务](条文补录303.lean#L1009) · [第 13 条 · 清单义务适用](条文补录2001.lean#L657) · [第 14 条 · 义务](行为规范004.lean#L1054) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L1314) · [第 16 条 · 义务](行为规范004.lean#L1058) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1660) · [第 18 条 · 逐年办理](条文补录1202.lean#L1404) · [第 19 条 · 日数余量](条文补录005.lean#L1636) · [第 20 条 · 义务](行为规范004.lean#L1062) · [第 21 条 · 事项与原文指定办理方](条文补录18801.lean#L249) · [第 22 条 · 数量上限](条文补录102.lean#L724) · [第 23 条 · 条件下的义务与禁止](条文补录602.lean#L1483) · [第 24 条 · 登记备案要求](条文补录2401.lean#L726) · [第 25 条 · 义务](行为规范004.lean#L1066) · [第 26 条 · 比例下限](条文补录102.lean#L737) · [第 27 条 · 义务](行为规范004.lean#L1070) · [第 28 条 · 日数余量](条文补录005.lean#L1650) · [第 29 条 · 期限余量](数值规则.lean#L2195) · [第 30 条 · 并列义务](条文补录403.lean#L1003) · [第 31 条 · 列举情形之一](条文补录303.lean#L1027) · [32](重庆市集体合同条例.lean#L11) · [第 33 条 · 任一情形](条文补录005.lean#L1666) · [第 34 条 · 明示办理依据和办理记录](条文补录10901.lean#L488) · [第 35 条 · 首项核对列明范围](条文补录17501.lean#L495) · [第 36 条 · 列举前两项归类核对](条文补录6101.lean#L674) · [第 37 条 · 可选申请及提议](条文补录3101.lean#L824) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L1676) · [第 39 条 · 首项核对列明范围](条文补录17501.lean#L516) · [第 40 条 · 定义的属类与限定语核对](条文补录7301.lean#L266) · [第 41 条 · 前件合读与禁止行为](条文补录15302.lean#L1415) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L948) · [第 43 条 · 组织实施主体](条文补录2201.lean#L1559) · [第 44 条 · 比例下限](条文补录102.lean#L751) · [第 45 条 · 义务](行为规范004.lean#L1074) · [第 46 条 · 按参照援引核对办理](条文补录9401.lean#L658) · [第 47 条 · 列举前两项归类核对](条文补录6101.lean#L691) · [第 48 条 · 日数余量](条文补录005.lean#L1684) · [第 49 条 · 日数余量](条文补录005.lean#L1699) · [第 50 条 · 罚款区间](条文补录005.lean#L1712) · [第 51 条 · 阶段义务](条文补录501.lean#L1666) · [第 52 条 · 罚款区间](条文补录005.lean#L1730) · [第 53 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L120) · [第 54 条 · 刑事责任分支](条文补录1002.lean#L364) · [第 55 条 · 同案两步履行核对](条文补录6001.lean#L535) · [第 56 条 · 刑事责任分支](条文补录1002.lean#L377) · [第 57 条 · 转引依据与办理记录](条文补录13501.lean#L250) · [第 58 条 · 何时开始施行](条文补录14203.lean#L308) |
| [重庆市预防未成年人犯罪条例](原文/重庆市预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423) | 58 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L209) · [第 2 条 · 地域和事项](条文补录303.lean#L1108) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L491) · [第 4 条 · 组织实施主体](条文补录2201.lean#L1572) · [第 5 条 · 分项义务](条文补录303.lean#L1124) · [第 6 条 · 直接负责事项](条文补录801.lean#L2006) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L673) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L870) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1389) · [10](重庆市预防未成年人犯罪条例.lean#L11) · [第 11 条 · 制度建立和完善分项核对](条文补录7201.lean#L776) · [第 12 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L31) · [第 13 条 · 明确转引的办理依据及事项](条文补录21601.lean#L58) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L883) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1575) · [第 16 条 · 义务](行为规范004.lean#L1103) · [第 17 条 · 义务](行为规范004.lean#L1107) · [第 18 条 · 义务](行为规范004.lean#L1111) · [第 19 条 · 义务](行为规范004.lean#L1115) · [第 20 条 · 条件义务](条文补录403.lean#L1094) · [第 21 条 · 禁止](行为规范004.lean#L1119) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L1433) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1592) · [第 24 条 · 条件义务](条文补录403.lean#L1107) · [第 25 条 · 分句条件义务](条文补录602.lean#L1561) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L1451) · [第 27 条 · 分句条件义务](条文补录602.lean#L1574) · [第 28 条 · 分句条件义务](条文补录602.lean#L1587) · [第 29 条 · 义务](行为规范004.lean#L1123) · [第 30 条 · 分句条件义务](条文补录602.lean#L1600) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L537) · [第 32 条 · 条件下的两项义务](条文补录602.lean#L1613) · [第 33 条 · 条件许可行为](条文补录902.lean#L285) · [第 34 条 · 向字限定与同案行为核对](条文补录8101.lean#L521) · [第 35 条 · 任一情形](条文补录005.lean#L1804) · [第 36 条 · 并列两项任务](条文补录1102.lean#L1716) · [第 37 条 · 义务](行为规范004.lean#L1127) · [第 38 条 · 义务](行为规范004.lean#L1131) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L436) · [第 40 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L759) · [第 41 条 · 事项与原文指定办理方](条文补录18801.lean#L266) · [第 42 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L776) · [第 43 条 · 遵照依据核对](条文补录14805.lean#L12) · [第 44 条 · 年满周岁](条文补录102.lean#L793) · [第 45 条 · 义务](行为规范004.lean#L1135) · [第 46 条 · 并列两项任务](条文补录1102.lean#L1729) · [第 47 条 · 许可条件与依据](条文补录2101.lean#L974) · [第 48 条 · 完整引文语境下的选择办理](条文补录17801.lean#L407) · [第 49 条 · 许可条件与方式](条文补录2101.lean#L987) · [第 50 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L317) · [第 51 条 · 根据实际情况办理](条文补录1801.lean#L909) · [第 52 条 · 乡镇和街道职责](条文补录702.lean#L157) · [第 53 条 · 另有规定援引核对](条文补录8001.lean#L686) · [第 54 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L317) · [第 55 条 · 处分对象与直接责任核对](条文补录8701.lean#L203) · [第 56 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L47) · [第 57 条 · 履职行为处分核对](条文补录3401.lean#L292) · [第 58 条 · 何时开始施行](条文补录005.lean#L1821) |
| [重庆市风景名胜区条例](原文/重庆市风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1901) · [第 2 条 · 地域和事项](条文补录303.lean#L1144) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L506) · [第 4 条 · 义务](行为规范004.lean#L1142) · [第 5 条 · 分项义务](条文补录303.lean#L1160) · [第 6 条 · 分项义务](条文补录303.lean#L1183) · [第 7 条 · 分项义务](条文补录303.lean#L1204) · [第 8 条 · 机构职责及分工核对](条文补录8401.lean#L41) · [第 9 条 · 条件许可行为](条文补录902.lean#L298) · [第 10 条 · 直接禁止行为](条文补录1302.lean#L494) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L492) · [第 12 条 · 制定编制主体](条文补录2201.lean#L1585) · [第 13 条 · 决定审批主体](条文补录2201.lean#L1598) · [第 14 条 · 条件义务](条文补录403.lean#L1120) · [第 15 条 · 须事先取得批准](条文补录1302.lean#L507) · [第 16 条 · 规定要求核对](条文补录1401.lean#L1469) · [第 17 条 · 组织实施主体](条文补录2201.lean#L1611) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L1724) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L436) · [第 20 条 · 决定审批主体](条文补录2201.lean#L1624) · [第 21 条 · 条件义务](条文补录403.lean#L1133) · [第 22 条 · 参照事件与行动次序核对](条文补录8201.lean#L56) · [第 23 条 · 义务](行为规范004.lean#L1146) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L1014) · [第 25 条 · 征求职责核对](条文补录2801.lean#L1209) · [第 26 条 · 禁止行为](条文补录005.lean#L1834) · [第 27 条 · 分句条件义务](条文补录602.lean#L1626) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L1027) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L1032) · [第 30 条 · 协调关系核对](条文补录2701.lean#L896) · [第 31 条 · 直接禁止行为](条文补录1302.lean#L520) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L1563) · [第 33 条 · 义务](行为规范004.lean#L1150) · [第 34 条 · 决定审批主体](条文补录2201.lean#L1637) · [第 35 条 · 条件许可行为](条文补录902.lean#L311) · [第 36 条 · 义务](行为规范004.lean#L1154) · [第 37 条 · 办理管理主体](条文补录2201.lean#L1650) · [第 38 条 · 行动合法性核对](条文补录2501.lean#L1040) · [第 39 条 · 规定要求核对](条文补录1401.lean#L1482) · [第 40 条 · 两项禁止](条文补录602.lean#L1639) · [第 41 条 · 处理依据转引核对](条文补录13701.lean#L569) · [第 42 条 · 罚款区间](数值规则.lean#L2236) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L1002) · [第 44 条 · 处理依据转引核对](条文补录13701.lean#L587) · [45](重庆市风景名胜区条例.lean#L11) · [第 46 条 · 何时开始施行](条文补录14203.lean#L350) |
| [重庆市食品生产加工小作坊和食品摊贩管理条例](原文/重庆市食品生产加工小作坊和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37) | 62 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L696) · [第 2 条 · 地域和事项](条文补录303.lean#L1227) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L867) · [第 4 条 · 规定要求核对](条文补录1401.lean#L1495) · [第 5 条 · 依规办理核对](条文补录3801.lean#L404) · [第 6 条 · 直接负责事项](条文补录801.lean#L2021) · [第 7 条 · 并列五项任务](条文补录1102.lean#L1742) · [第 8 条 · 全部条件](条文补录005.lean#L1854) · [第 9 条 · 期限余量](数值规则.lean#L2253) · [第 10 条 · 日数余量](条文补录005.lean#L1872) · [第 11 条 · 普遍禁止](条文补录702.lean#L170) · [第 12 条 · 分项义务](条文补录303.lean#L1243) · [第 13 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1406) · [第 14 条 · 分项禁止](条文补录303.lean#L1267) · [第 15 条 · 数量下限](条文补录102.lean#L811) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L1740) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L1469) · [第 18 条 · 如实提供](条文补录1202.lean#L1417) · [第 19 条 · 分句条件义务](条文补录602.lean#L1652) · [第 20 条 · 阶段义务](条文补录501.lean#L1718) · [第 21 条 · 立即办理](条文补录1202.lean#L1430) · [22](重庆市食品生产加工小作坊和食品摊贩管理条例.lean#L11) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L1000) · [第 24 条 · 义务](行为规范004.lean#L1161) · [第 25 条 · 乡镇和街道职责](条文补录702.lean#L183) · [第 26 条 · 日数余量](条文补录005.lean#L1888) · [第 27 条 · 并列行为核对](条文补录2301.lean#L1034) · [第 28 条 · 分项义务](条文补录303.lean#L1287) · [第 29 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L144) · [第 30 条 · 数量下限](条文补录102.lean#L823) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L1328) · [第 32 条 · 条件下的两项义务](条文补录602.lean#L1665) · [第 33 条 · 条件义务](条文补录403.lean#L1146) · [第 34 条 · 并列两项任务](条文补录1102.lean#L1755) · [第 35 条 · 义务](行为规范004.lean#L1165) · [第 36 条 · 义务](行为规范004.lean#L1169) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L1487) · [第 38 条 · 条件许可行为](条文补录902.lean#L324) · [第 39 条 · 义务](行为规范004.lean#L1173) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1423) · [第 41 条 · 建立或设立事项](条文补录1602.lean#L1286) · [第 42 条 · 义务](行为规范004.lean#L1177) · [第 43 条 · 适用语境与行使权利](条文补录13801.lean#L1269) · [第 44 条 · 立即办理](条文补录1202.lean#L1443) · [第 45 条 · 倍数罚款](条文补录102.lean#L835) · [第 46 条 · 罚款区间](条文补录005.lean#L1905) · [第 47 条 · 罚款区间](条文补录005.lean#L1918) · [第 48 条 · 罚款区间](条文补录005.lean#L1932) · [第 49 条 · 罚款区间](条文补录005.lean#L1945) · [第 50 条 · 罚款区间](条文补录005.lean#L1958) · [第 51 条 · 罚款区间](条文补录005.lean#L1972) · [第 52 条 · 罚款区间](条文补录005.lean#L1985) · [第 53 条 · 罚款区间](条文补录005.lean#L1998) · [第 54 条 · 罚款区间](条文补录005.lean#L2018) · [第 55 条 · 罚款区间](条文补录005.lean#L2041) · [第 56 条 · 罚款区间](条文补录005.lean#L2060) · [第 57 条 · 罚款区间](条文补录005.lean#L2081) · [58](重庆市食品生产加工小作坊和食品摊贩管理条例.lean#L28) · [第 59 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L551) · [第 60 条 · 刑事责任分支](条文补录1002.lean#L416) · [第 61 条 · 定义的属类与限定语核对](条文补录7301.lean#L281) · [第 62 条 · 何时开始施行](条文补录14203.lean#L364) |
| [重庆市高等级公路管线工程建设管理条例](原文/重庆市高等级公路管线工程建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1916) · [第 2 条 · 地域和事项](条文补录303.lean#L1308) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L521) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L922) · [5](重庆市高等级公路管线工程建设管理条例.lean#L11) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L1254) · [第 7 条 · 送交审议或审核与办理记录](条文补录11601.lean#L47) · [8](重庆市高等级公路管线工程建设管理条例.lean#L31) · [第 9 条 · 阶段禁止](条文补录501.lean#L1731) · [10](重庆市高等级公路管线工程建设管理条例.lean#L48) · [第 11 条 · 前件合读与禁止行为](条文补录15302.lean#L1505) · [12](重庆市高等级公路管线工程建设管理条例.lean#L64) · [第 13 条 · 直接禁止行为](条文补录1302.lean#L533) · [14](重庆市高等级公路管线工程建设管理条例.lean#L85) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L785) · [第 16 条 · 为字限定与同案行为核对](条文补录8101.lean#L536) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L1047) · [第 18 条 · 依法办理主体核对](条文补录5501.lean#L264) · [第 19 条 · 单独分句中的选择办理](条文补录16401.lean#L803) · [第 20 条 · 可选行为逐份记录核对](条文补录9101.lean#L1272) · [第 21 条 · 何时开始施行](条文补录14203.lean#L378) |
| [重庆市专利促进与保护条例](原文/重庆市专利促进与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L35) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 10 条 · 并列两项任务](条文补录1101.lean#L26) · [第 11 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L23) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 支持职责核对](条文补录2801.lean#L52) · [第 18 条 · 支持事项](条文补录1501.lean#L54) · [第 19 条 · 禁止](行为规范001.lean#L27) · [第 20 条 · 义务](行为规范001.lean#L31) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 23 条 · 工作日数余量](条文补录001.lean#L27) · [第 24 条 · 可选行为记录](条文补录9901.lean#L12) · [第 25 条 · 主体许可行为](条文补录901.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L15) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 29 条 · 并列三项任务](条文补录1101.lean#L52) · [第 30 条 · 条件义务](条文补录401.lean#L28) · [第 31 条 · 义务](行为规范001.lean#L35) · [第 32 条 · 会同办理](条文补录1201.lean#L13) · [第 33 条 · 义务](行为规范001.lean#L39) · [第 34 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L43) · [第 36 条 · 并列四项任务](条文补录1101.lean#L65) · [第 37 条 · 义务](行为规范001.lean#L47) · [第 38 条 · 法律行政法规转致](条文补录1001.lean#L13) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 倍数罚款](条文补录101.lean#L13) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 42 条 · 主体许可行为](条文补录901.lean#L25) · [第 43 条 · 何时开始施行](条文补录001.lean#L42) |
| [重庆市中小企业促进条例](原文/重庆市中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 4 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 7 条 · 并列三项任务](条文补录1101.lean#L130) · [第 8 条 · 并列两项任务](条文补录1101.lean#L143) · [第 9 条 · 义务](行为规范001.lean#L93) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 11 条 · 并列行为核对](条文补录2301.lean#L12) · [第 12 条 · 支持职责核对](条文补录2801.lean#L78) · [第 13 条 · 并列两项任务](条文补录1101.lean#L156) · [第 14 条 · 义务](行为规范001.lean#L97) · [第 15 条 · 并列两项任务](条文补录1101.lean#L169) · [第 16 条 · 义务](行为规范001.lean#L101) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 19 条 · 并列两项任务](条文补录1101.lean#L182) · [第 20 条 · 期限余量](数值规则.lean#L38) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 23 条 · 并列三项任务](条文补录1101.lean#L195) · [第 24 条 · 加强工作](条文补录1701.lean#L64) · [第 25 条 · 主体许可行为](条文补录901.lean#L51) · [第 26 条 · 可选行为记录](条文补录9901.lean#L31) · [第 27 条 · 并列两项任务](条文补录1101.lean#L208) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 29 条 · 并列两项任务](条文补录1101.lean#L221) · [第 30 条 · 并列两项任务](条文补录1101.lean#L234) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 32 条 · 义务](行为规范001.lean#L105) · [第 33 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 35 条 · 义务](行为规范001.lean#L109) · [第 36 条 · 义务](行为规范001.lean#L113) · [第 37 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 38 条 · 鼓励事项](条文补录1501.lean#L96) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 40 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 42 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 43 条 · 鼓励事项](条文补录1501.lean#L110) · [第 44 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 45 条 · 健全或完善事项](条文补录1601.lean#L181) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 47 条 · 义务](行为规范001.lean#L117) · [第 48 条 · 义务](行为规范001.lean#L121) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 50 条 · 义务与禁止](条文补录601.lean#L66) · [第 51 条 · 并列两项任务](条文补录1101.lean#L247) · [第 52 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 54 条 · 工作日数余量](条文补录001.lean#L68) · [第 55 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 56 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 57 条 · 义务](行为规范001.lean#L125) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 59 条 · 何时开始施行](条文补录001.lean#L82) |
| [重庆市义务教育条例](原文/重庆市义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 4 条 · 制定文件](条文补录1601.lean#L207) · [第 5 条 · 义务](行为规范001.lean#L132) · [第 6 条 · 并列两项任务](条文补录1101.lean#L260) · [第 7 条 · 年满周岁](条文补录101.lean#L39) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 10 条 · 条件义务](条文补录401.lean#L80) · [第 11 条 · 报告报送要求](条文补录2401.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L79) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 分句条件义务](条文补录601.lean#L92) · [第 15 条 · 禁止](行为规范001.lean#L136) · [第 16 条 · 条件义务](条文补录401.lean#L106) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 分句条件义务](条文补录601.lean#L105) · [第 19 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 20 条 · 会同办理](条文补录1201.lean#L52) · [第 21 条 · 标准规范核对](条文补录1401.lean#L39) · [第 22 条 · 义务](行为规范001.lean#L140) · [第 23 条 · 义务与禁止](条文补录601.lean#L118) · [第 24 条 · 并列义务](条文补录401.lean#L119) · [第 25 条 · 义务](行为规范001.lean#L144) · [第 26 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 27 条 · 义务](行为规范001.lean#L148) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 29 条 · 分句条件义务](条文补录601.lean#L131) · [第 30 条 · 分句条件义务](条文补录601.lean#L144) · [第 31 条 · 制定编制主体](条文补录2201.lean#L12) · [第 32 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 35 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L152) · [第 37 条 · 制定文件](条文补录1601.lean#L220) · [第 38 条 · 分句条件义务](条文补录601.lean#L157) · [第 39 条 · 义务](行为规范001.lean#L156) · [第 40 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L160) · [第 42 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 43 条 · 义务](行为规范001.lean#L164) · [第 44 条 · 义务](行为规范001.lean#L168) · [第 45 条 · 义务](行为规范001.lean#L172) · [第 46 条 · 义务](行为规范001.lean#L176) · [第 47 条 · 义务](行为规范001.lean#L180) · [第 48 条 · 义务](行为规范001.lean#L184) · [第 49 条 · 义务与禁止](条文补录601.lean#L170) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 52 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 53 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 54 条 · 义务](行为规范001.lean#L188) · [第 55 条 · 鼓励事项](条文补录1501.lean#L124) · [第 56 条 · 并列两项任务](条文补录1101.lean#L273) · [第 57 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 58 条 · 义务](行为规范001.lean#L192) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 60 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 61 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 63 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 64 条 · 罚款区间](数值规则.lean#L53) · [第 65 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 66 条 · 何时开始施行](条文补录14202.lean#L28) |
| [重庆市产品质量条例](原文/重庆市产品质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L157) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L199) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 10 条 · 分项义务](条文补录301.lean#L67) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 15 条 · 正向行为及其限定核对](条文补录14828.lean#L12) · [第 16 条 · 禁止行为](条文补录001.lean#L95) · [第 17 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 20 条 · 义务](行为规范001.lean#L203) · [第 21 条 · 义务](行为规范001.lean#L207) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 制定编制主体](条文补录2201.lean#L38) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 26 条 · 前件合读与选择办理](条文补录15301.lean#L191) · [第 27 条 · 分句条件义务](条文补录601.lean#L209) · [第 28 条 · 分句条件义务](条文补录601.lean#L222) · [第 29 条 · 义务](行为规范001.lean#L211) · [第 30 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 31 条 · 期限余量](数值规则.lean#L66) · [第 32 条 · 分项义务](条文补录301.lean#L87) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 34 条 · 义务](行为规范001.lean#L215) · [第 35 条 · 并列依据核对](条文补录2301.lean#L26) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 37 条 · 列举情形之一](条文补录301.lean#L108) · [第 38 条 · 并列义务](条文补录401.lean#L132) · [第 39 条 · 条件义务](条文补录401.lean#L145) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 42 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 43 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 44 条 · 责令事项核对](条文补录2601.lean#L26) · [第 45 条 · 罚款区间](条文补录001.lean#L115) · [第 46 条 · 罚款区间](条文补录001.lean#L128) · [第 47 条 · 罚款区间](条文补录001.lean#L141) · [第 48 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 49 条 · 罚款区间](条文补录001.lean#L154) · [第 50 条 · 罚款区间](条文补录001.lean#L167) · [第 51 条 · 罚款区间](条文补录001.lean#L180) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 53 条 · 何时开始施行](条文补录14202.lean#L70) |
| [重庆市人力资源市场条例](原文/重庆市人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 义务](行为规范001.lean#L222) · [第 8 条 · 义务](行为规范001.lean#L226) · [第 9 条 · 并列两项任务](条文补录1101.lean#L429) · [第 10 条 · 鼓励事项](条文补录1501.lean#L180) · [第 11 条 · 条件许可行为](条文补录901.lean#L116) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 14 条 · 并列四项任务](条文补录1101.lean#L442) · [第 15 条 · 政策表述与资格](条文补录1901.lean#L181) · [第 16 条 · 并列三项任务](条文补录1101.lean#L455) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 18 条 · 鼓励事项](条文补录1501.lean#L194) · [第 19 条 · 加强工作](条文补录1701.lean#L116) · [第 20 条 · 义务](行为规范001.lean#L230) · [第 21 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 22 条 · 分句条件义务](条文补录601.lean#L235) · [第 23 条 · 全部条件](条文补录001.lean#L194) · [第 24 条 · 日数余量](条文补录001.lean#L212) · [第 25 条 · 日数余量](条文补录001.lean#L225) · [第 26 条 · 义务](行为规范001.lean#L234) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 28 条 · 条件义务](条文补录401.lean#L158) · [第 29 条 · 禁止行为](条文补录001.lean#L246) · [第 30 条 · 未满周岁](条文补录101.lean#L115) · [第 31 条 · 签署事项核对](条文补录3001.lean#L25) · [第 32 条 · 条件下的两项禁止](条文补录601.lean#L261) · [第 33 条 · 条款指定单位与人员的关系](条文补录32901.lean#L9) · [第 34 条 · 鼓励事项](条文补录1501.lean#L208) · [第 35 条 · 并列行为核对](条文补录2301.lean#L40) · [第 36 条 · 义务与禁止](条文补录601.lean#L274) · [第 37 条 · 数量下限](条文补录101.lean#L140) · [第 38 条 · 主体许可行为](条文补录901.lean#L129) · [第 39 条 · 期限余量](数值规则.lean#L82) · [第 40 条 · 工作日数余量](条文补录001.lean#L266) · [第 41 条 · 加强工作](条文补录1701.lean#L129) · [第 42 条 · 罚款区间](条文补录001.lean#L279) · [第 43 条 · 罚款区间](条文补录001.lean#L292) · [第 44 条 · 未满周岁](条文补录101.lean#L158) · [第 45 条 · 罚款区间](条文补录001.lean#L305) · [第 46 条 · 罚款区间](条文补录001.lean#L319) · [第 47 条 · 责令事项核对](条文补录2601.lean#L40) · [第 48 条 · 任一情形](条文补录001.lean#L332) · [第 49 条 · 释义的正向归入](条文补录21201.lean#L34) · [第 50 条 · 何时开始施行](条文补录14202.lean#L84) |
| [重庆市人民代表大会代表建议批评和意见工作条例](原文/重庆市人民代表大会代表建议批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 条件权利行使](条文补录901.lean#L155) · [第 3 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 义务](行为规范001.lean#L256) · [第 6 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 7 条 · 条件义务](条文补录401.lean#L210) · [第 8 条 · 分句条件义务](条文补录601.lean#L300) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 11 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 12 条 · 义务中的两个备选分支](条文补录11801.lean#L12) · [第 13 条 · 工作日数余量](条文补录001.lean#L383) · [第 14 条 · 办理管理主体](条文补录2201.lean#L51) · [第 15 条 · 分句条件义务](条文补录601.lean#L313) · [第 16 条 · 工作日数余量](条文补录001.lean#L398) · [第 17 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 18 条 · 期限余量](数值规则.lean#L110) · [第 19 条 · 义务](行为规范001.lean#L260) · [第 20 条 · 工作日数余量](条文补录001.lean#L411) · [第 21 条 · 及时办理](条文补录1201.lean#L91) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 23 条 · 阶段义务](条文补录501.lean#L54) · [第 24 条 · 并列义务](条文补录401.lean#L223) · [第 25 条 · 报告报送要求](条文补录2401.lean#L24) · [第 26 条 · 义务](行为规范001.lean#L264) · [第 27 条 · 工作日数余量](条文补录001.lean#L425) · [第 28 条 · 工作日数余量](条文补录001.lean#L439) · [第 29 条 · 及时办理](条文补录1201.lean#L104) · [第 30 条 · 义务](行为规范001.lean#L268) · [第 31 条 · 主体许可行为](条文补录901.lean#L168) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 33 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 35 条 · 可选行为记录](条文补录9901.lean#L50) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 37 条 · 主体许可行为](条文补录901.lean#L181) · [第 38 条 · 任一情形](条文补录001.lean#L453) · [第 39 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 40 条 · 何时开始施行](条文补录27401.lean#L14) |
| [重庆市供用电条例](原文/重庆市供用电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 加强工作](条文补录1701.lean#L194) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 受保护事项及适用前提](条文补录23201.lean#L71) · [第 6 条 · 加强工作](条文补录1701.lean#L207) · [第 7 条 · 直接负责事项](条文补录801.lean#L146) · [第 8 条 · 义务](行为规范001.lean#L350) · [第 9 条 · 禁止](行为规范001.lean#L354) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 11 条 · 义务](行为规范001.lean#L358) · [第 12 条 · 分项禁止](条文补录301.lean#L185) · [第 13 条 · 分句条件义务](条文补录601.lean#L443) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 18 条 · 完整前件与应办分支](条文补录13201.lean#L45) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 20 条 · 并列时效核对](条文补录2301.lean#L110) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 22 条 · 禁止](行为规范001.lean#L362) · [第 23 条 · 分句条件义务](条文补录601.lean#L469) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 27 条 · 清单义务适用](条文补录2001.lean#L83) · [第 28 条 · 义务](行为规范001.lean#L366) · [第 29 条 · 期限余量](数值规则.lean#L197) · [第 30 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 31 条 · 提前量](条文补录101.lean#L303) · [第 32 条 · 工作日数余量](条文补录001.lean#L582) · [第 33 条 · 义务](行为规范001.lean#L370) · [第 34 条 · 条件禁止](条文补录401.lean#L353) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 36 条 · 义务](行为规范001.lean#L374) · [第 37 条 · 规定要求核对](条文补录1401.lean#L65) · [第 38 条 · 禁止](行为规范001.lean#L378) · [第 39 条 · 工作日数余量](条文补录001.lean#L596) · [第 40 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 42 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 43 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 44 条 · 义务](行为规范001.lean#L382) · [第 45 条 · 条件义务](条文补录401.lean#L366) · [第 46 条 · 义务](行为规范001.lean#L386) · [第 47 条 · 任一情形](条文补录001.lean#L610) · [第 48 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 49 条 · 限期指令核对](条文补录2601.lean#L54) · [第 50 条 · 罚款上限](条文补录101.lean#L317) · [第 51 条 · 罚款区间](条文补录001.lean#L629) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 53 条 · 罚款区间](条文补录001.lean#L643) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 55 条 · 分句条件义务](条文补录601.lean#L482) · [第 56 条 · 倍数罚款](条文补录101.lean#L329) · [第 57 条 · 罚款区间](条文补录001.lean#L656) · [第 58 条 · 倍数罚款](条文补录101.lean#L345) · [第 59 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [第 60 条 · 决定审批主体](条文补录2201.lean#L155) · [第 61 条 · 何时开始施行](条文补录001.lean#L669) |
| [重庆市供销合作社条例](原文/重庆市供销合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736) | 18 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L205) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L365) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 7 条 · 依法许可事项核对](条文补录5501.lean#L40) · [第 8 条 · 并列行为核对](条文补录2301.lean#L124) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L283) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 12 条 · 条件义务](条文补录401.lean#L379) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L263) · [第 14 条 · 支持事项](条文补录1501.lean#L250) · [第 15 条 · 义务](行为规范001.lean#L393) · [第 16 条 · 追责前提及认定核对](条文补录13701.lean#L65) · [第 17 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 18 条 · 何时开始施行](条文补录001.lean#L682) |
| [重庆市全民健身条例](原文/重庆市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L432) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L301) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L391) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [第 7 条 · 组织活动](条文补录1701.lean#L233) · [第 8 条 · 并列三项任务](条文补录1101.lean#L611) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 11 条 · 逐年办理](条文补录1201.lean#L312) · [第 12 条 · 并列义务](条文补录401.lean#L483) · [第 13 条 · 义务](行为规范001.lean#L481) · [第 14 条 · 组织活动](条文补录1701.lean#L246) · [第 15 条 · 分项禁止](条文补录301.lean#L448) · [第 16 条 · 义务](行为规范001.lean#L485) · [第 17 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L489) · [第 19 条 · 普遍禁止](条文补录701.lean#L404) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 22 条 · 办理程度核对](条文补录2501.lean#L104) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 24 条 · 提前量](条文补录101.lean#L389) · [第 25 条 · 义务](行为规范001.lean#L493) · [第 26 条 · 规定要求核对](条文补录1401.lean#L104) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 28 条 · 分项义务](条文补录301.lean#L468) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 30 条 · 加强工作](条文补录1701.lean#L259) · [第 31 条 · 为字限定与同案行为核对](条文补录8101.lean#L56) · [第 32 条 · 周期办理](条文补录1201.lean#L325) · [第 33 条 · 并列三项任务](条文补录1101.lean#L624) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 35 条 · 推进职责核对](条文补录2801.lean#L182) · [第 36 条 · 组织活动](条文补录1701.lean#L272) · [第 37 条 · 乡镇和街道职责](条文补录701.lean#L417) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 41 条 · 罚款区间](数值规则.lean#L237) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 43 条 · 何时开始施行](条文补录14202.lean#L196) |
| [重庆市公共汽车客运条例](原文/重庆市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L530) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 并列两项任务](条文补录1101.lean#L637) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 8 条 · 直接负责事项](条文补录801.lean#L236) · [第 9 条 · 协调关系核对](条文补录2701.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L500) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 12 条 · 普遍禁止](条文补录701.lean#L430) · [第 13 条 · 普遍禁止](条文补录701.lean#L443) · [第 14 条 · 明确事项核对](条文补录3001.lean#L116) · [第 15 条 · 义务](行为规范001.lean#L504) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L319) · [第 17 条 · 分句条件义务](条文补录601.lean#L547) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 21 条 · 全部条件](条文补录001.lean#L1035) · [第 22 条 · 期限余量](数值规则.lean#L266) · [第 23 条 · 逐项要求的履行记录](条文补录12801.lean#L80) · [第 24 条 · 义务](行为规范001.lean#L508) · [第 25 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 26 条 · 义务](行为规范001.lean#L512) · [第 27 条 · 条件禁止](条文补录401.lean#L496) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 29 条 · 报告报送要求](条文补录2401.lean#L115) · [第 30 条 · 分句条件义务](条文补录601.lean#L560) · [第 31 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 32 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 33 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 34 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 35 条 · 清单义务适用](条文补录2001.lean#L125) · [第 36 条 · 分项义务](条文补录301.lean#L546) · [第 37 条 · 条件权利行使](条文补录901.lean#L337) · [第 38 条 · 及时办理](条文补录1201.lean#L338) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 40 条 · 年满周岁](条文补录101.lean#L402) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 43 条 · 义务](行为规范001.lean#L516) · [第 44 条 · 义务](行为规范001.lean#L520) · [第 45 条 · 分句条件义务](条文补录601.lean#L573) · [第 46 条 · 禁止行为](条文补录001.lean#L1054) · [第 47 条 · 义务](行为规范001.lean#L524) · [第 48 条 · 条件义务](条文补录401.lean#L509) · [第 49 条 · 义务](行为规范001.lean#L528) · [第 50 条 · 日数余量](条文补录001.lean#L1072) · [第 51 条 · 罚款区间](条文补录001.lean#L1086) · [第 52 条 · 罚款区间](条文补录001.lean#L1099) · [第 53 条 · 罚款区间](条文补录001.lean#L1114) · [第 54 条 · 罚款区间](条文补录001.lean#L1127) · [第 55 条 · 罚款区间](条文补录001.lean#L1140) · [第 56 条 · 罚款区间](条文补录001.lean#L1153) · [第 57 条 · 罚款区间](条文补录001.lean#L1166) · [第 58 条 · 罚款区间](条文补录001.lean#L1179) · [第 59 条 · 罚款区间](条文补录001.lean#L1193) · [第 60 条 · 罚款区间](条文补录001.lean#L1206) · [第 61 条 · 罚款区间](条文补录001.lean#L1220) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 64 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 65 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 66 条 · 何时开始施行](条文补录14202.lean#L210) |
| [重庆市养老服务条例](原文/重庆市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L634) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 村居委员会职责](条文补录701.lean#L469) · [第 7 条 · 办理依据核对](条文补录3801.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 11 条 · 并列三项任务](条文补录1101.lean#L650) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L355) · [第 13 条 · 并列三项任务](条文补录1101.lean#L663) · [第 14 条 · 并列三项任务](条文补录1101.lean#L676) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 16 条 · 义务](行为规范001.lean#L623) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 18 条 · 义务](行为规范001.lean#L627) · [第 19 条 · 并列两项任务](条文补录1101.lean#L689) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 21 条 · 并列义务](条文补录401.lean#L626) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 28 条 · 鼓励事项](条文补录1501.lean#L320) · [第 29 条 · 并列两项任务](条文补录1101.lean#L702) · [第 30 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 31 条 · 鼓励事项](条文补录1501.lean#L334) · [第 32 条 · 主体许可行为](条文补录901.lean#L389) · [第 33 条 · 鼓励事项](条文补录1501.lean#L348) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L482) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 36 条 · 义务](行为规范001.lean#L631) · [第 37 条 · 并列义务](条文补录401.lean#L639) · [第 38 条 · 义务](行为规范001.lean#L635) · [第 39 条 · 支持事项](条文补录1501.lean#L376) · [第 40 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 41 条 · 义务](行为规范001.lean#L639) · [第 42 条 · 支持事项](条文补录1501.lean#L390) · [第 43 条 · 制定编制主体](条文补录2201.lean#L233) · [第 44 条 · 两项措施逐项核对](条文补录10401.lean#L297) · [第 45 条 · 并列三项任务](条文补录1101.lean#L715) · [第 46 条 · 义务](行为规范001.lean#L643) · [第 47 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 48 条 · 义务](行为规范001.lean#L647) · [第 49 条 · 禁止](行为规范001.lean#L651) · [第 50 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 51 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 52 条 · 支持事项](条文补录1501.lean#L404) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 54 条 · 并列两项任务](条文补录1101.lean#L728) · [第 55 条 · 指定主体共同办理的核对](条文补录13901.lean#L78) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 57 条 · 条件许可行为](条文补录901.lean#L402) · [第 58 条 · 义务](行为规范001.lean#L655) · [第 59 条 · 并列两项任务](条文补录1101.lean#L741) · [第 60 条 · 禁止](行为规范001.lean#L659) · [第 61 条 · 分句条件义务](条文补录601.lean#L612) · [第 62 条 · 义务](行为规范001.lean#L663) · [第 63 条 · 义务](行为规范001.lean#L667) · [第 64 条 · 义务](行为规范001.lean#L671) · [第 65 条 · 义务](行为规范001.lean#L675) · [第 66 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 67 条 · 罚款区间](条文补录001.lean#L1641) · [第 68 条 · 倍数罚款](条文补录101.lean#L472) · [第 69 条 · 罚款区间](数值规则.lean#L320) · [第 70 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 71 条 · 何时开始施行](条文补录001.lean#L1655) |
| [重庆市农业机械化促进条例](原文/重庆市农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L667) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L495) · [第 4 条 · 阶段义务](条文补录501.lean#L184) · [第 5 条 · 并列两项任务](条文补录1101.lean#L754) · [第 6 条 · 鼓励事项](条文补录1501.lean#L418) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 8 条 · 并列五项任务](条文补录1101.lean#L767) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 10 条 · 符合要求核对](条文补录3801.lean#L26) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 13 条 · 义务](行为规范001.lean#L701) · [第 14 条 · 义务](行为规范001.lean#L705) · [第 15 条 · 公示公开要求](条文补录2401.lean#L128) · [第 16 条 · 并列两项任务](条文补录1101.lean#L780) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L233) · [第 18 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 20 条 · 标准规范核对](条文补录1401.lean#L143) · [第 21 条 · 分句条件义务](条文补录601.lean#L625) · [第 22 条 · 免费办理](条文补录1201.lean#L403) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 26 条 · 条件许可行为](条文补录901.lean#L415) · [第 27 条 · 两项措施逐项核对](条文补录10401.lean#L316) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 31 条 · 鼓励事项](条文补录1501.lean#L446) · [第 32 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 33 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 34 条 · 鼓励事项](条文补录1501.lean#L460) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 36 条 · 规划方案核对](条文补录1401.lean#L156) · [第 37 条 · 并列两项任务](条文补录1101.lean#L793) · [第 38 条 · 罚款区间](数值规则.lean#L333) · [第 39 条 · 明示责任条件和处理类别](条文补录32302.lean#L8) · [第 40 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 41 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 42 条 · 何时开始施行](条文补录14202.lean#L266) |
| [重庆市农村公路条例](原文/重庆市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 加强工作](条文补录1701.lean#L324) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L508) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 7 条 · 办理程度核对](条文补录2501.lean#L182) · [第 8 条 · 并列三项任务](条文补录1101.lean#L806) · [第 9 条 · 禁止](行为规范001.lean#L712) · [第 10 条 · 制定编制主体](条文补录2201.lean#L246) · [第 11 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L716) · [第 13 条 · 并列两项任务](条文补录1101.lean#L819) · [第 14 条 · 并列三项任务](条文补录1101.lean#L832) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 16 条 · 鼓励事项](条文补录1501.lean#L474) · [第 17 条 · 加强工作](条文补录1701.lean#L337) · [第 18 条 · 条件禁止](条文补录401.lean#L652) · [第 19 条 · 义务](行为规范001.lean#L720) · [第 20 条 · 数量下限](条文补录101.lean#L486) · [第 21 条 · 义务](行为规范001.lean#L724) · [第 22 条 · 分句条件义务](条文补录601.lean#L638) · [第 23 条 · 组织实施主体](条文补录2201.lean#L259) · [第 24 条 · 义务](行为规范001.lean#L728) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 26 条 · 义务](行为规范001.lean#L732) · [第 27 条 · 分句条件义务](条文补录601.lean#L651) · [第 28 条 · 义务](行为规范001.lean#L736) · [第 29 条 · 义务](行为规范001.lean#L740) · [第 30 条 · 义务](行为规范001.lean#L744) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 32 条 · 何时开始施行](条文补录001.lean#L1681) |
| [重庆市农村集体资产管理条例](原文/重庆市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L683) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 4 条 · 义务](行为规范001.lean#L751) · [第 5 条 · 并列原则核对](条文补录1401.lean#L169) · [第 6 条 · 义务](行为规范001.lean#L755) · [第 7 条 · 直接负责事项](条文补录801.lean#L311) · [第 8 条 · 禁止行为与对象同案核对](条文补录7601.lean#L204) · [第 9 条 · 义务](行为规范001.lean#L759) · [第 10 条 · 及时办理](条文补录1201.lean#L416) · [第 11 条 · 支持事项](条文补录1501.lean#L488) · [第 12 条 · 条件义务](条文补录401.lean#L665) · [第 13 条 · 条件义务](条文补录401.lean#L678) · [第 14 条 · 日数余量](条文补录001.lean#L1694) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 17 条 · 义务](行为规范001.lean#L763) · [第 18 条 · 义务](行为规范001.lean#L767) · [第 19 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 20 条 · 明列依据与可选行为核对](条文补录7401.lean#L206) · [第 21 条 · 主体许可行为](条文补录901.lean#L428) · [第 22 条 · 义务](行为规范001.lean#L771) · [第 23 条 · 义务](行为规范001.lean#L775) · [第 24 条 · 义务](行为规范001.lean#L779) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 27 条 · 并列行为核对](条文补录2301.lean#L166) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 29 条 · 罚款区间](数值规则.lean#L346) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 31 条 · 何时开始施行](条文补录001.lean#L1710) |
| [重庆市厂务公开条例](原文/重庆市厂务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875f33133d4) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L809) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 规定要求核对](条文补录1401.lean#L208) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 7 条 · 清单义务适用](条文补录2001.lean#L223) · [第 8 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L301) · [第 9 条 · 数量下限](条文补录101.lean#L554) · [第 10 条 · 分项义务](条文补录301.lean#L825) · [第 11 条 · 日数余量](条文补录001.lean#L2105) · [第 12 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 13 条 · 期限余量](数值规则.lean#L412) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 15 条 · 何时开始施行](条文补录14202.lean#L322) |
| [重庆市反不正当竞争条例](原文/重庆市反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 3 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 6 条 · 按项核对明列禁止](条文补录9301.lean#L216) · [第 7 条 · 禁止](行为规范001.lean#L945) · [第 8 条 · 普遍禁止](条文补录701.lean#L586) · [第 9 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L318) · [第 10 条 · 按项核对明列禁止](条文补录9301.lean#L233) · [第 11 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 13 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L51) · [第 14 条 · 按项核对明列禁止](条文补录9301.lean#L250) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 17 条 · 分句条件义务](条文补录601.lean#L729) · [第 18 条 · 如实提供](条文补录1201.lean#L468) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 21 条 · 条件义务](条文补录401.lean#L821) · [第 22 条 · 义务](行为规范001.lean#L949) · [第 23 条 · 义务](行为规范001.lean#L953) · [第 24 条 · 义务](行为规范001.lean#L957) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 26 条 · 阶段义务](条文补录501.lean#L236) · [第 27 条 · 义务](行为规范001.lean#L961) · [第 28 条 · 义务](行为规范001.lean#L965) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 30 条 · 办理程度核对](条文补录2501.lean#L234) · [第 31 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 32 条 · 义务](行为规范001.lean#L969) · [第 33 条 · 义务](行为规范001.lean#L973) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 35 条 · 罚款上限](条文补录101.lean#L581) · [第 36 条 · 罚款上限](条文补录101.lean#L593) · [第 37 条 · 罚款区间](数值规则.lean#L439) · [第 38 条 · 罚款区间](条文补录001.lean#L2189) · [第 39 条 · 罚款区间](条文补录001.lean#L2202) · [第 40 条 · 倍数罚款](条文补录101.lean#L605) · [第 41 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 42 条 · 罚款区间](条文补录001.lean#L2215) · [第 43 条 · 何时开始施行](条文补录001.lean#L2228) |
| [重庆市司法鉴定条例](原文/重庆市司法鉴定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L914) · [第 3 条 · 适用语境与禁止行为](条文补录13801.lean#L232) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 7 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 8 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L96) · [第 9 条 · 规定要求核对](条文补录1401.lean#L234) · [第 10 条 · 任一情形](条文补录001.lean#L2290) · [第 11 条 · 工作日数余量](条文补录001.lean#L2308) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 13 条 · 义务](行为规范001.lean#L999) · [第 14 条 · 日数余量](条文补录001.lean#L2322) · [第 15 条 · 任一情形](条文补录001.lean#L2337) · [第 16 条 · 任一情形](条文补录001.lean#L2356) · [第 17 条 · 分项义务](条文补录301.lean#L932) · [第 18 条 · 首项核对权利行使](条文补录17501.lean#L117) · [第 19 条 · 分项义务](条文补录301.lean#L956) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 23 条 · 并列行为核对](条文补录2301.lean#L180) · [第 24 条 · 义务](行为规范001.lean#L1003) · [第 25 条 · 期限余量](数值规则.lean#L465) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 27 条 · 可选行为记录](条文补录9901.lean#L126) · [第 28 条 · 分项义务](条文补录301.lean#L981) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L391) · [第 30 条 · 列举情形之一](条文补录301.lean#L1003) · [第 31 条 · 列举情形之一](条文补录301.lean#L1023) · [第 32 条 · 列举情形之一](条文补录301.lean#L1045) · [第 33 条 · 列举情形之一](条文补录301.lean#L1064) · [第 34 条 · 工作日数余量](条文补录001.lean#L2377) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L278) · [第 37 条 · 列举前两项禁止核对](条文补录6101.lean#L147) · [第 38 条 · 列举前两项禁止核对](条文补录6101.lean#L164) · [第 39 条 · 义务](行为规范001.lean#L1007) · [第 40 条 · 鼓励事项](条文补录1501.lean#L544) · [第 41 条 · 及时办理](条文补录1201.lean#L507) · [第 42 条 · 及时办理](条文补录1201.lean#L520) · [第 43 条 · 义务](行为规范001.lean#L1011) · [第 44 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 45 条 · 条件义务](条文补录401.lean#L873) · [第 46 条 · 列举情形之一](条文补录301.lean#L1086) · [第 47 条 · 义务](行为规范001.lean#L1015) · [第 48 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L113) · [第 49 条 · 罚款区间](条文补录001.lean#L2392) · [第 50 条 · 罚款区间](条文补录001.lean#L2418) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 52 条 · 任一情形](条文补录001.lean#L2440) · [第 53 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 56 条 · 何时开始施行](条文补录001.lean#L2457) |
| [重庆市各级人民代表大会常务委员会规范性文件备案审查条例](原文/重庆市各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 3 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 6 条 · 并列三项任务](条文补录1101.lean#L910) · [第 7 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L1022) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L181) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 11 条 · 期限余量](数值规则.lean#L478) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 13 条 · 分句条件义务](条文补录601.lean#L755) · [第 14 条 · 日数余量](条文补录001.lean#L2470) · [第 15 条 · 日数余量](条文补录001.lean#L2485) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 17 条 · 转引依据与办理记录](条文补录13501.lean#L106) · [第 18 条 · 加强工作](条文补录1701.lean#L389) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 20 条 · 日数余量](条文补录001.lean#L2499) · [第 21 条 · 任一情形](条文补录001.lean#L2514) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 23 条 · 义务](行为规范001.lean#L1026) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L352) · [第 25 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 26 条 · 并列三项任务](条文补录1101.lean#L923) · [第 27 条 · 工作日数余量](条文补录001.lean#L2533) · [第 28 条 · 日数余量](条文补录001.lean#L2547) · [第 29 条 · 工作日数余量](条文补录001.lean#L2561) · [第 30 条 · 日数余量](条文补录001.lean#L2576) · [第 31 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 34 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L130) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 36 条 · 数量上限](条文补录101.lean#L619) · [第 37 条 · 可选申请及提议](条文补录3101.lean#L292) · [第 38 条 · 日数余量](条文补录001.lean#L2595) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 40 条 · 日数余量](条文补录001.lean#L2609) · [第 41 条 · 择一事由和适用性核对](条文补录7901.lean#L90) · [第 42 条 · 单独分句中的选择办理](条文补录16401.lean#L119) · [第 43 条 · 条件许可行为](条文补录901.lean#L506) · [第 44 条 · 阶段义务](条文补录501.lean#L249) · [第 45 条 · 条件义务](条文补录401.lean#L886) · [第 46 条 · 并列行为核对](条文补录2301.lean#L194) · [第 47 条 · 并列行为核对](条文补录2301.lean#L208) · [第 48 条 · 加强工作](条文补录1701.lean#L402) · [第 49 条 · 许可条件与方式](条文补录2101.lean#L285) · [第 50 条 · 日数余量](条文补录002.lean#L14) · [第 51 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 52 条 · 义务](行为规范001.lean#L1030) · [第 53 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 54 条 · 义务](行为规范001.lean#L1034) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 58 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 60 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 61 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L79) · [第 62 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 63 条 · 并列三项任务](条文补录1101.lean#L936) · [第 64 条 · 完整前件与适用依据分支](条文补录13201.lean#L96) · [第 65 条 · 何时开始施行](条文补录002.lean#L30) |
| [重庆市国有土地上房屋征收与补偿条例](原文/重庆市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L599) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 6 条 · 先义务后禁止分句核对](条文补录4901.lean#L97) · [第 7 条 · 加强工作](条文补录1701.lean#L441) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 9 条 · 及时办理](条文补录1201.lean#L572) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 11 条 · 义务](行为规范001.lean#L1080) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 13 条 · 数量上限](条文补录101.lean#L632) · [第 14 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 15 条 · 工作日数余量](条文补录002.lean#L56) · [第 16 条 · 条件义务](条文补录401.lean#L912) · [第 17 条 · 数量下限](条文补录101.lean#L648) · [第 18 条 · 数量下限](条文补录101.lean#L660) · [第 19 条 · 数量下限](条文补录101.lean#L682) · [第 20 条 · 阶段义务](条文补录501.lean#L262) · [第 21 条 · 阶段义务](条文补录501.lean#L275) · [第 22 条 · 比例下限](条文补录101.lean#L696) · [第 23 条 · 事前履责分支核对](条文补录3701.lean#L278) · [第 24 条 · 义务](行为规范001.lean#L1084) · [第 25 条 · 日数余量](条文补录002.lean#L74) · [第 26 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 28 条 · 普遍禁止](条文补录701.lean#L612) · [第 29 条 · 义务](行为规范001.lean#L1088) · [第 30 条 · 条件义务](条文补录401.lean#L925) · [第 31 条 · 阶段义务](条文补录501.lean#L288) · [第 32 条 · 并列义务](条文补录401.lean#L938) · [第 33 条 · 期限余量](数值规则.lean#L491) · [第 34 条 · 日数余量](条文补录002.lean#L89) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L292) · [第 40 条 · 条件义务](条文补录401.lean#L951) · [第 41 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 43 条 · 分句条件义务](条文补录601.lean#L807) · [第 44 条 · 通知告知要求](条文补录2401.lean#L141) · [第 45 条 · 两条可选路径核对](条文补录5301.lean#L95) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 47 条 · 可选行为记录](条文补录14823.lean#L31) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 49 条 · 损害赔偿的分支记录](条文补录19101.lean#L10) · [第 50 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 52 条 · 分项释义同一对象核对](条文补录9201.lean#L86) · [第 53 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 54 条 · 何时开始施行](条文补录14202.lean#L378) |
| [重庆市土地管理条例](原文/重庆市土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L1240) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L651) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 义务](行为规范001.lean#L1129) · [第 7 条 · 义务](行为规范001.lean#L1133) · [第 8 条 · 并列义务](条文补录401.lean#L1159) · [第 9 条 · 条件义务](条文补录401.lean#L1172) · [第 10 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L1137) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 13 条 · 义务](行为规范001.lean#L1141) · [第 14 条 · 义务](行为规范001.lean#L1145) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 16 条 · 义务](行为规范001.lean#L1149) · [第 17 条 · 各级职责](条文补录701.lean#L664) · [第 18 条 · 条件义务](条文补录401.lean#L1185) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 20 条 · 阶段禁止](条文补录501.lean#L353) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 22 条 · 义务](行为规范001.lean#L1153) · [第 23 条 · 分句条件义务](条文补录601.lean#L872) · [第 24 条 · 义务](行为规范001.lean#L1157) · [第 25 条 · 工作日数余量](条文补录002.lean#L180) · [第 26 条 · 义务](行为规范001.lean#L1161) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L677) · [第 29 条 · 分句条件义务](条文补录601.lean#L885) · [第 30 条 · 规定要求核对](条文补录1401.lean#L260) · [第 31 条 · 任一情形](条文补录002.lean#L196) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 33 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 35 条 · 数量下限](条文补录101.lean#L753) · [第 36 条 · 数量下限](条文补录101.lean#L767) · [第 37 条 · 义务](行为规范001.lean#L1165) · [第 38 条 · 条件义务](条文补录401.lean#L1198) · [第 39 条 · 期限余量](数值规则.lean#L536) · [第 40 条 · 组织实施主体](条文补录2201.lean#L389) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 42 条 · 条件义务](条文补录401.lean#L1211) · [第 43 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 46 条 · 制定编制主体](条文补录2201.lean#L402) · [第 47 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 48 条 · 数量上限](条文补录101.lean#L780) · [第 49 条 · 义务](行为规范001.lean#L1169) · [第 50 条 · 行动与明示依据核对](条文补录2501.lean#L299) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 52 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 53 条 · 条件义务](条文补录401.lean#L1224) · [第 54 条 · 可选办理方式](条文补录3101.lean#L306) · [第 55 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 56 条 · 可选行为记录](条文补录9901.lean#L145) · [第 57 条 · 义务](行为规范001.lean#L1173) · [第 58 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 59 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 60 条 · 制定编制主体](条文补录2201.lean#L415) · [第 61 条 · 条件许可行为](条文补录901.lean#L558) · [第 62 条 · 分句条件义务](条文补录601.lean#L898) · [第 63 条 · 乡镇和街道职责](条文补录701.lean#L690) · [第 64 条 · 分句条件义务](条文补录601.lean#L911) · [第 65 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 66 条 · 制度建设动作核对](条文补录7201.lean#L176) · [第 67 条 · 条件义务](条文补录401.lean#L1237) · [第 68 条 · 义务](行为规范001.lean#L1177) · [第 69 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 70 条 · 倍数罚款](条文补录101.lean#L794) · [第 71 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 72 条 · 何时开始施行](条文补录002.lean#L213) |
| [重庆市地名管理条例](原文/重庆市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1256) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 5 条 · 规定要求核对](条文补录1401.lean#L273) · [第 6 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 7 条 · 直接负责事项](条文补录801.lean#L491) · [第 8 条 · 并列行为核对](条文补录2301.lean#L250) · [第 9 条 · 另有规定援引核对](条文补录8001.lean#L191) · [第 10 条 · 条件义务](条文补录401.lean#L1250) · [第 11 条 · 义务](行为规范002.lean#L12) · [第 12 条 · 阶段义务](条文补录501.lean#L366) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L376) · [第 14 条 · 义务和义务分句分别核对](条文补录10301.lean#L108) · [第 15 条 · 义务](行为规范002.lean#L16) · [第 16 条 · 完整前件与指定办理分支](条文补录13201.lean#L147) · [第 17 条 · 日数余量](条文补录002.lean#L226) · [第 18 条 · 日数余量](条文补录002.lean#L243) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L386) · [第 21 条 · 办理管理主体](条文补录2201.lean#L428) · [第 22 条 · 普遍禁止](条文补录701.lean#L703) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 25 条 · 期限余量](数值规则.lean#L550) · [第 26 条 · 日数余量](条文补录002.lean#L257) · [第 27 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 28 条 · 加强工作](条文补录1701.lean#L467) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L766) · [第 30 条 · 义务](行为规范002.lean#L20) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 32 条 · 义务](行为规范002.lean#L24) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 34 条 · 何时开始施行](条文补录14202.lean#L392) |
| [重庆市城市供水节水条例](原文/重庆市城市供水节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1327) · [第 3 条 · 并列原则核对](条文补录1401.lean#L364) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L844) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 6 条 · 并列四项任务](条文补录1101.lean#L1131) · [第 7 条 · 义务](行为规范002.lean#L163) · [第 8 条 · 义务](行为规范002.lean#L167) · [第 9 条 · 义务](行为规范002.lean#L171) · [第 10 条 · 鼓励事项](条文补录1501.lean#L586) · [第 11 条 · 条件义务](条文补录401.lean#L1432) · [第 12 条 · 直接负责事项](条文补录801.lean#L581) · [第 13 条 · 分项义务](条文补录301.lean#L1343) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 15 条 · 义务](行为规范002.lean#L175) · [第 16 条 · 义务](行为规范002.lean#L179) · [第 17 条 · 义务](行为规范002.lean#L183) · [第 18 条 · 义务](行为规范002.lean#L187) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 20 条 · 提前量](条文补录101.lean#L1020) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 22 条 · 条件义务](条文补录401.lean#L1445) · [第 23 条 · 义务](行为规范002.lean#L191) · [第 24 条 · 义务](行为规范002.lean#L195) · [第 25 条 · 义务](行为规范002.lean#L199) · [第 26 条 · 义务](行为规范002.lean#L203) · [第 27 条 · 义务](行为规范002.lean#L207) · [第 28 条 · 逐项权利核对](条文补录4301.lean#L124) · [第 29 条 · 清单禁止适用](条文补录2001.lean#L279) · [第 30 条 · 工作日数余量](条文补录002.lean#L639) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 32 条 · 条件义务](条文补录401.lean#L1458) · [第 33 条 · 义务](行为规范002.lean#L211) · [第 34 条 · 义务](行为规范002.lean#L215) · [第 35 条 · 义务](行为规范002.lean#L219) · [第 36 条 · 阶段义务](条文补录501.lean#L470) · [第 37 条 · 义务](行为规范002.lean#L223) · [第 38 条 · 义务](行为规范002.lean#L227) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L857) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 41 条 · 义务](行为规范002.lean#L231) · [第 42 条 · 义务](行为规范002.lean#L235) · [第 43 条 · 符合要求核对](条文补录3801.lean#L82) · [第 44 条 · 义务](行为规范002.lean#L239) · [第 45 条 · 条件义务](条文补录401.lean#L1471) · [第 46 条 · 义务中的两个备选分支](条文补录14824.lean#L12) · [第 47 条 · 擅自行为限制](条文补录1301.lean#L494) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 49 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 50 条 · 任一情形](条文补录002.lean#L652) · [第 51 条 · 罚款区间](条文补录002.lean#L670) · [第 52 条 · 罚款区间](数值规则.lean#L646) · [第 53 条 · 罚款区间](条文补录002.lean#L687) · [第 54 条 · 任一情形](条文补录002.lean#L702) · [第 55 条 · 倍数罚款](条文补录101.lean#L1031) · [第 56 条 · 条件履责分支核对](条文补录3701.lean#L474) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 58 条 · 何时开始施行](条文补录14202.lean#L420) |
| [重庆市城市园林绿化条例](原文/重庆市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a) | 58 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L75) · [第 4 条 · 加强工作](条文补录1701.lean#L532) · [第 5 条 · 直接负责事项](条文补录801.lean#L596) · [第 6 条 · 义务](行为规范002.lean#L246) · [第 7 条 · 义务](行为规范002.lean#L250) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 规定要求核对](条文补录1401.lean#L377) · [第 10 条 · 义务](行为规范002.lean#L254) · [第 11 条 · 编制文件](条文补录1601.lean#L870) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 13 条 · 义务](行为规范002.lean#L258) · [第 14 条 · 并列行为核对](条文补录2301.lean#L306) · [第 15 条 · 比例下限](条文补录101.lean#L1048) · [第 16 条 · 数量下限](条文补录101.lean#L1067) · [第 17 条 · 义务](行为规范002.lean#L262) · [第 18 条 · 条件义务](条文补录401.lean#L1484) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 20 条 · 条件义务](条文补录401.lean#L1497) · [第 21 条 · 办理管理主体](条文补录2201.lean#L545) · [第 22 条 · 条件义务](条文补录401.lean#L1510) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L368) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 25 条 · 阶段义务](条文补录501.lean#L483) · [第 26 条 · 编制文件](条文补录1601.lean#L883) · [第 27 条 · 义务](行为规范002.lean#L266) · [第 28 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 29 条 · 义务](行为规范002.lean#L270) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 31 条 · 工作日数余量](条文补录002.lean#L718) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 33 条 · 条件义务](条文补录401.lean#L1523) · [第 34 条 · 数量上限](条文补录101.lean#L1083) · [第 35 条 · 决定审批主体](条文补录2201.lean#L558) · [第 36 条 · 义务限定核对·用途限定](条文补录10001.lean#L96) · [第 37 条 · 义务](行为规范002.lean#L274) · [第 38 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 39 条 · 义务](行为规范002.lean#L278) · [第 40 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 41 条 · 条件义务](条文补录401.lean#L1536) · [第 42 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 43 条 · 义务](行为规范002.lean#L282) · [第 44 条 · 周期办理](条文补录1201.lean#L793) · [第 45 条 · 禁止行为](条文补录002.lean#L735) · [第 46 条 · 条件义务](条文补录401.lean#L1549) · [第 47 条 · 并列四项任务](条文补录1101.lean#L1157) · [第 48 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 49 条 · 列举行为处分核对](条文补录3401.lean#L124) · [第 50 条 · 罚款区间](条文补录002.lean#L754) · [第 51 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 52 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 53 条 · 同版引条前件](条文补录10201.lean#L12) · [第 54 条 · 罚款区间](条文补录002.lean#L770) · [第 55 条 · 罚款区间](数值规则.lean#L661) · [第 56 条 · 罚款区间](条文补录002.lean#L783) · [第 57 条 · 同版术语与属类核对](条文补录14833.lean#L12) · [第 58 条 · 何时开始施行](条文补录14202.lean#L434) |
| [重庆市城市管线条例](原文/重庆市城市管线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 统筹职责核对](条文补录2801.lean#L403) · [第 5 条 · 直接负责事项](条文补录801.lean#L626) · [第 6 条 · 鼓励事项](条文补录1501.lean#L600) · [第 7 条 · 义务](行为规范002.lean#L316) · [第 8 条 · 明确事项核对](条文补录3001.lean#L194) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L445) · [第 10 条 · 义务](行为规范002.lean#L320) · [第 11 条 · 另有规定援引核对](条文补录8001.lean#L221) · [第 12 条 · 义务](行为规范002.lean#L324) · [第 13 条 · 条件义务](条文补录401.lean#L1575) · [第 14 条 · 义务](行为规范002.lean#L328) · [第 15 条 · 会同办理](条文补录1201.lean#L832) · [第 16 条 · 分项义务](条文补录301.lean#L1392) · [第 17 条 · 依法履行事项核对](条文补录5501.lean#L96) · [第 18 条 · 事前履责分支核对](条文补录3701.lean#L488) · [第 19 条 · 义务](行为规范002.lean#L332) · [第 20 条 · 分句条件义务](条文补录601.lean#L1067) · [第 21 条 · 条件义务](条文补录401.lean#L1588) · [第 22 条 · 条件义务](条文补录401.lean#L1601) · [第 23 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 24 条 · 分项义务](条文补录301.lean#L1411) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L909) · [第 26 条 · 组织活动](条文补录1701.lean#L545) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1080) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 29 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L45) · [第 30 条 · 数量下限](条文补录101.lean#L1109) · [第 31 条 · 义务](行为规范002.lean#L336) · [第 32 条 · 义务](行为规范002.lean#L340) · [第 33 条 · 须事先取得批准](条文补录1301.lean#L520) · [第 34 条 · 义务](行为规范002.lean#L344) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 36 条 · 指定承办关系与权限](条文补录21501.lean#L9) · [第 37 条 · 鼓励事项](条文补录1501.lean#L614) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 40 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L1093) · [第 45 条 · 另有规定援引核对](条文补录8001.lean#L236) · [第 46 条 · 罚款区间](条文补录002.lean#L956) · [第 47 条 · 罚款区间](条文补录002.lean#L969) · [第 48 条 · 罚款区间](数值规则.lean#L688) · [第 49 条 · 罚款区间](条文补录002.lean#L982) · [第 50 条 · 罚款区间](条文补录002.lean#L997) · [第 51 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L95) · [第 52 条 · 何时开始施行](条文补录002.lean#L1010) |
| [重庆市城镇房地产交易管理条例](原文/重庆市城镇房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287) | 73 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L246) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 直接负责事项](条文补录801.lean#L641) · [第 4 条 · 签署事项核对](条文补录3001.lean#L207) · [第 5 条 · 义务](行为规范002.lean#L351) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L300) · [第 7 条 · 规定要求核对](条文补录1401.lean#L390) · [第 8 条 · 义务](行为规范002.lean#L355) · [第 9 条 · 义务限定核对·接收方](条文补录10001.lean#L117) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L138) · [第 11 条 · 工作日数余量](条文补录002.lean#L1023) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 13 条 · 阶段义务](条文补录501.lean#L509) · [第 14 条 · 分项义务](条文补录301.lean#L1432) · [第 15 条 · 期限余量](数值规则.lean#L701) · [第 16 条 · 条件义务](条文补录401.lean#L1614) · [第 17 条 · 日数余量](条文补录002.lean#L1037) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 19 条 · 日数余量](条文补录002.lean#L1050) · [第 20 条 · 日数余量](条文补录002.lean#L1067) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 22 条 · 日数余量](条文补录002.lean#L1081) · [第 23 条 · 条件义务](条文补录401.lean#L1627) · [第 24 条 · 书面方式](条文补录1201.lean#L845) · [第 25 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 26 条 · 日数余量](条文补录002.lean#L1096) · [第 27 条 · 禁止行为](条文补录002.lean#L1111) · [第 28 条 · 并列行为核对](条文补录2301.lean#L334) · [第 29 条 · 及时办理](条文补录1201.lean#L858) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L502) · [第 31 条 · 适用语境与禁止行为](条文补录13801.lean#L385) · [第 32 条 · 范围含有明示项目](条文补录21201.lean#L100) · [第 33 条 · 任一情形](条文补录002.lean#L1127) · [第 34 条 · 分项义务](条文补录301.lean#L1457) · [第 35 条 · 分句条件义务](条文补录601.lean#L1106) · [第 36 条 · 并列行为核对](条文补录2301.lean#L348) · [第 37 条 · 日数余量](条文补录002.lean#L1147) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 39 条 · 条件义务](条文补录401.lean#L1640) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L922) · [第 41 条 · 义务](行为规范002.lean#L359) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 43 条 · 日数余量](条文补录002.lean#L1161) · [第 44 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L871) · [第 46 条 · 并列义务](条文补录401.lean#L1653) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 49 条 · 禁止行为](条文补录002.lean#L1181) · [第 50 条 · 适用语境与履行义务](条文补录13801.lean#L402) · [第 51 条 · 数量下限](条文补录101.lean#L1122) · [第 52 条 · 义务](行为规范002.lean#L363) · [第 53 条 · 分句条件义务](条文补录601.lean#L1119) · [第 54 条 · 并列公开核对](条文补录2301.lean#L362) · [第 55 条 · 同版引条前件](条文补录10201.lean#L30) · [第 56 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 58 条 · 罚款区间](条文补录002.lean#L1202) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 60 条 · 限期指令核对](条文补录2601.lean#L96) · [第 61 条 · 罚款区间](条文补录002.lean#L1218) · [第 62 条 · 任一情形](条文补录002.lean#L1231) · [第 63 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 65 条 · 罚款区间](条文补录002.lean#L1247) · [第 66 条 · 罚款区间](条文补录002.lean#L1260) · [第 67 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 68 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 69 条 · 履职行为行政处分核对](条文补录3401.lean#L138) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 71 条 · 排除适用与事项核对](条文补录8501.lean#L221) · [第 72 条 · 分项释义同一对象核对](条文补录9201.lean#L161) · [第 73 条 · 何时开始施行](条文补录14202.lean#L462) |
| [重庆市大气污染防治条例](原文/重庆市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L1494) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L948) · [第 5 条 · 公示公开要求](条文补录2401.lean#L336) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 7 条 · 并列四项任务](条文补录1101.lean#L1196) · [第 8 条 · 义务](行为规范002.lean#L377) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [第 10 条 · 及时办理](条文补录1201.lean#L897) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 12 条 · 办理程度核对](条文补录2501.lean#L351) · [第 13 条 · 并列行为核对](条文补录2301.lean#L376) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L910) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L923) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 18 条 · 阶段义务](条文补录501.lean#L522) · [第 19 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L54) · [第 20 条 · 义务](行为规范002.lean#L381) · [第 21 条 · 义务](行为规范002.lean#L385) · [第 22 条 · 加强工作](条文补录1701.lean#L558) · [第 23 条 · 条件义务](条文补录401.lean#L1679) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L419) · [第 25 条 · 义务](行为规范002.lean#L389) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 27 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L364) · [第 30 条 · 两项措施逐项核对](条文补录10401.lean#L468) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 32 条 · 会同办理](条文补录1201.lean#L936) · [第 33 条 · 数量下限](条文补录101.lean#L1186) · [第 34 条 · 职责分工事项](条文补录801.lean#L656) · [第 35 条 · 转引依据与办理记录](条文补录14817.lean#L10) · [第 36 条 · 禁止](行为规范002.lean#L393) · [第 37 条 · 两项禁止](条文补录601.lean#L1145) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 40 条 · 分句条件义务](条文补录601.lean#L1158) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 42 条 · 会同办理事项与权限核对](条文补录9801.lean#L138) · [第 43 条 · 鼓励事项](条文补录1501.lean#L628) · [第 44 条 · 义务](行为规范002.lean#L397) · [第 45 条 · 义务事项明示除外核对](条文补录8601.lean#L83) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L1171) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 48 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 49 条 · 并列义务](条文补录401.lean#L1692) · [第 50 条 · 登记备案要求](条文补录2401.lean#L349) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 52 条 · 义务](行为规范002.lean#L401) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 54 条 · 分句条件义务](条文补录601.lean#L1184) · [第 55 条 · 清单义务适用](条文补录2001.lean#L293) · [第 56 条 · 义务限定核对·行为方式](条文补录14827.lean#L12) · [第 57 条 · 行动与明示依据核对](条文补录2501.lean#L377) · [第 58 条 · 分句条件义务](条文补录601.lean#L1197) · [第 59 条 · 期间履责分支核对](条文补录3701.lean#L530) · [第 60 条 · 分句条件义务](条文补录601.lean#L1210) · [第 61 条 · 按项核对明列禁止](条文补录9301.lean#L420) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 63 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 64 条 · 义务](行为规范002.lean#L405) · [第 65 条 · 行为限制对象与共同例外](条文补录27201.lean#L51) · [第 66 条 · 列举行为择一核对](条文补录4201.lean#L319) · [第 67 条 · 罚款区间](条文补录002.lean#L1299) · [第 68 条 · 罚款区间](条文补录002.lean#L1312) · [第 69 条 · 罚款区间](条文补录002.lean#L1325) · [第 70 条 · 罚款区间](条文补录002.lean#L1338) · [第 71 条 · 罚款区间](条文补录002.lean#L1356) · [第 72 条 · 罚款区间](条文补录002.lean#L1372) · [第 73 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 74 条 · 罚款区间](条文补录002.lean#L1386) · [第 75 条 · 责令事项核对](条文补录2601.lean#L110) · [第 76 条 · 罚款区间](条文补录002.lean#L1399) · [第 77 条 · 罚款区间](数值规则.lean#L729) · [第 78 条 · 罚款区间](条文补录002.lean#L1413) · [第 79 条 · 罚款区间](条文补录002.lean#L1426) · [第 80 条 · 责令事项核对](条文补录2601.lean#L124) · [第 81 条 · 罚款区间](条文补录002.lean#L1439) · [第 82 条 · 罚款区间](条文补录002.lean#L1453) · [第 83 条 · 罚款区间](条文补录002.lean#L1469) · [第 84 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 85 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 86 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L176) · [第 87 条 · 完整前件与适用依据分支](条文补录13201.lean#L181) · [第 88 条 · 何时开始施行](条文补录14202.lean#L490) |
| [重庆市大综合一体化行政执法条例](原文/重庆市大综合一体化行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域和事项](条文补录301.lean#L1510) · [第 3 条 · 行动与明示依据核对](条文补录2501.lean#L390) · [第 4 条 · 组织实施主体](条文补录2201.lean#L584) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L487) · [第 6 条 · 义务](行为规范002.lean#L412) · [第 7 条 · 义务](行为规范002.lean#L416) · [第 8 条 · 义务](行为规范002.lean#L420) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 10 条 · 义务](行为规范002.lean#L424) · [第 11 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L12) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 13 条 · 分句条件义务](条文补录601.lean#L1223) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 15 条 · 义务](行为规范002.lean#L428) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L506) · [第 18 条 · 分工和事项分别核对](条文补录6801.lean#L160) · [第 19 条 · 分句条件义务](条文补录601.lean#L1236) · [第 20 条 · 义务](行为规范002.lean#L432) · [第 21 条 · 条件义务](条文补录401.lean#L1705) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 23 条 · 义务](行为规范002.lean#L436) · [第 24 条 · 义务](行为规范002.lean#L440) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L974) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 27 条 · 何时开始施行](条文补录002.lean#L1484) |
| [重庆市大足石刻保护条例](原文/重庆市大足石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 义务](行为规范002.lean#L447) · [第 5 条 · 鼓励事项](条文补录1501.lean#L642) · [第 6 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L175) · [第 8 条 · 义务](行为规范002.lean#L451) · [第 9 条 · 义务](行为规范002.lean#L455) · [第 10 条 · 前件合读与禁止行为](条文补录15301.lean#L1037) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 12 条 · 义务](行为规范002.lean#L459) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L444) · [第 14 条 · 制定文件](条文补录1601.lean#L987) · [第 15 条 · 义务](行为规范002.lean#L463) · [第 16 条 · 义务](行为规范002.lean#L467) · [第 17 条 · 义务](行为规范002.lean#L471) · [第 18 条 · 禁止行为](条文补录002.lean#L1497) · [第 19 条 · 分项禁止](条文补录301.lean#L1527) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1222) · [第 21 条 · 义务](行为规范002.lean#L475) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 23 条 · 条件义务](条文补录401.lean#L1718) · [第 24 条 · 单项禁止记录核对](条文补录14803.lean#L12) · [第 25 条 · 办理程度核对](条文补录2501.lean#L403) · [第 26 条 · 义务](行为规范002.lean#L479) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L251) · [第 29 条 · 罚款上限](条文补录101.lean#L1204) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L137) · [第 31 条 · 罚款区间](条文补录002.lean#L1516) · [第 32 条 · 罚款区间](条文补录002.lean#L1535) · [第 33 条 · 罚款区间](条文补录002.lean#L1552) · [第 34 条 · 罚款区间](数值规则.lean#L742) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L152) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 37 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 38 条 · 何时开始施行](条文补录14202.lean#L504) |
| [重庆市天然气管理条例](原文/重庆市天然气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L198) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 并列义务](条文补录401.lean#L1731) · [第 5 条 · 义务](行为规范002.lean#L486) · [第 6 条 · 义务](行为规范002.lean#L490) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 8 条 · 义务](行为规范002.lean#L494) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L460) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L416) · [第 13 条 · 条件义务](条文补录401.lean#L1744) · [第 14 条 · 并列三项任务](条文补录1101.lean#L1235) · [第 15 条 · 阶段义务](条文补录501.lean#L535) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L206) · [第 17 条 · 条件义务](条文补录401.lean#L1757) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L481) · [第 19 条 · 数量上限](条文补录101.lean#L1215) · [第 20 条 · 期限余量](数值规则.lean#L755) · [第 21 条 · 全部条件](条文补录002.lean#L1565) · [第 22 条 · 登记备案要求](条文补录2401.lean#L362) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 24 条 · 分句条件义务](条文补录601.lean#L1249) · [第 25 条 · 可选行为记录](条文补录9901.lean#L164) · [第 26 条 · 义务](行为规范002.lean#L498) · [第 27 条 · 义务与禁止](条文补录601.lean#L1262) · [第 28 条 · 明示途径核对](条文补录2701.lean#L246) · [第 29 条 · 义务](行为规范002.lean#L502) · [第 30 条 · 义务](行为规范002.lean#L506) · [第 31 条 · 义务](行为规范002.lean#L510) · [第 32 条 · 提前量](条文补录101.lean#L1235) · [第 33 条 · 义务](行为规范002.lean#L514) · [第 34 条 · 禁止行为](条文补录002.lean#L1584) · [第 35 条 · 义务](行为规范002.lean#L518) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 37 条 · 会同办理](条文补录1201.lean#L949) · [第 38 条 · 分项义务](条文补录301.lean#L1549) · [第 39 条 · 禁止行为](条文补录002.lean#L1606) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 41 条 · 鼓励事项](条文补录1501.lean#L656) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 43 条 · 条件义务](条文补录401.lean#L1770) · [第 44 条 · 工作日数余量](条文补录002.lean#L1627) · [第 45 条 · 义务](行为规范002.lean#L522) · [第 46 条 · 义务](行为规范002.lean#L526) · [第 47 条 · 分句条件义务](条文补录601.lean#L1275) · [第 48 条 · 制定文件](条文补录1601.lean#L1000) · [第 49 条 · 分项禁止](条文补录301.lean#L1571) · [第 50 条 · 义务](行为规范002.lean#L530) · [第 51 条 · 相邻行为分别核对权利与权利](条文补录17701.lean#L30) · [第 52 条 · 义务](行为规范002.lean#L534) · [第 53 条 · 乡镇和街道职责](条文补录701.lean#L781) · [第 54 条 · 日数余量](条文补录002.lean#L1642) · [第 55 条 · 鼓励事项](条文补录1501.lean#L670) · [第 56 条 · 罚款区间](条文补录002.lean#L1656) · [第 57 条 · 罚款区间](条文补录002.lean#L1670) · [第 58 条 · 罚款区间](条文补录002.lean#L1689) · [第 59 条 · 罚款区间](条文补录002.lean#L1702) · [第 60 条 · 罚款区间](条文补录002.lean#L1718) · [第 61 条 · 罚款区间](条文补录002.lean#L1736) · [第 62 条 · 履职行为处分核对](条文补录3401.lean#L166) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 64 条 · 分项释义同一对象核对](条文补录9201.lean#L191) · [第 65 条 · 何时开始施行](条文补录14202.lean#L518) |
| [重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22) | 76 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L470) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 5 条 · 义务](行为规范002.lean#L654) · [第 6 条 · 义务](行为规范002.lean#L658) · [第 7 条 · 逐项权利核对](条文补录4301.lean#L236) · [第 8 条 · 分项义务](条文补录301.lean#L1676) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 11 条 · 监督主体与受监督对象](条文补录23201.lean#L113) · [第 12 条 · 各级职责](条文补录701.lean#L820) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 14 条 · 义务](行为规范002.lean#L662) · [第 15 条 · 事前履责分支核对](条文补录3701.lean#L544) · [第 16 条 · 可选行为逐份记录核对](条文补录9101.lean#L336) · [第 17 条 · 权利行使对象核对](条文补录2901.lean#L138) · [第 18 条 · 条件许可行为](条文补录901.lean#L688) · [第 19 条 · 本地机关的归属和特定职务](条文补录31401.lean#L89) · [第 20 条 · 向字限定与同案行为核对](条文补录8101.lean#L101) · [第 21 条 · 明示记载内容核对](条文补录3001.lean#L220) · [第 22 条 · 条件许可行为](条文补录901.lean#L701) · [第 23 条 · 过半数](条文补录101.lean#L1274) · [第 24 条 · 明示记载内容核对](条文补录3001.lean#L233) · [第 25 条 · 完整引文语境下的选择办理](条文补录17801.lean#L137) · [第 26 条 · 主体权利行使](条文补录901.lean#L714) · [第 27 条 · 明示办理依据和办理记录](条文补录10901.lean#L182) · [第 28 条 · 主体许可行为](条文补录901.lean#L727) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 30 条 · 阶段义务](条文补录501.lean#L613) · [第 31 条 · 公示公开要求](条文补录2401.lean#L375) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L832) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L517) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 35 条 · 可选行为记录](条文补录9901.lean#L183) · [第 36 条 · 当时授权分支核对](条文补录3701.lean#L558) · [第 37 条 · 事后履责分支核对](条文补录3701.lean#L572) · [第 38 条 · 主体许可行为](条文补录901.lean#L740) · [第 39 条 · 主体许可行为](条文补录901.lean#L753) · [第 40 条 · 明示办理依据和办理记录](条文补录10901.lean#L199) · [第 41 条 · 条件权利行使](条文补录901.lean#L766) · [第 42 条 · 及时办理](条文补录1201.lean#L988) · [第 43 条 · 代表发言表决范围](条文补录18601.lean#L93) · [第 44 条 · 立即办理](条文补录1201.lean#L1001) · [第 45 条 · 立即办理](条文补录1201.lean#L1014) · [第 46 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 47 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 49 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 50 条 · 义务接收对象核对](条文补录2901.lean#L152) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 52 条 · 加强工作](条文补录1701.lean#L610) · [第 53 条 · 义务接收对象核对](条文补录2901.lean#L166) · [第 54 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 55 条 · 参加职责核对](条文补录2801.lean#L442) · [第 56 条 · 机构定位的正向归入](条文补录21201.lean#L122) · [第 57 条 · 主语或事项与履行记录](条文补录10701.lean#L535) · [第 58 条 · 依规办理核对](条文补录3801.lean#L110) · [第 59 条 · 主语或事项与履行记录](条文补录10701.lean#L553) · [第 60 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 61 条 · 阶段义务](条文补录501.lean#L626) · [第 62 条 · 阶段义务](条文补录501.lean#L639) · [第 63 条 · 工作措施与目标分列核对](条文补录10401.lean#L525) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 65 条 · 阶段义务](条文补录501.lean#L652) · [第 66 条 · 阶段义务](条文补录501.lean#L665) · [第 67 条 · 义务](行为规范002.lean#L666) · [第 68 条 · 明示途径核对](条文补录2701.lean#L298) · [第 69 条 · 义务](行为规范002.lean#L670) · [第 70 条 · 义务](行为规范002.lean#L674) · [第 71 条 · 义务和禁令分句分别核对](条文补录10301.lean#L140) · [第 72 条 · 主体权利行使](条文补录901.lean#L779) · [第 73 条 · 列举情形之一](条文补录301.lean#L1699) · [第 74 条 · 可选程序对象核对](条文补录2901.lean#L180) · [第 75 条 · 列举情形之一](条文补录301.lean#L1720) · [第 76 条 · 何时开始施行](条文补录002.lean#L1873) |
| [重庆市实施《中华人民共和国公共文化服务保障法》办法](原文/重庆市实施《中华人民共和国公共文化服务保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域和事项](条文补录301.lean#L1745) · [第 3 条 · 加强工作](条文补录1701.lean#L623) · [第 4 条 · 直接负责事项](条文补录801.lean#L701) · [第 5 条 · 义务](行为规范002.lean#L692) · [第 6 条 · 组织开展职责核对](条文补录2801.lean#L455) · [第 7 条 · 义务](行为规范002.lean#L696) · [第 8 条 · 义务](行为规范002.lean#L700) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 10 条 · 明示途径核对](条文补录2701.lean#L311) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L607) · [第 12 条 · 条件义务](条文补录402.lean#L67) · [第 13 条 · 并列原则核对](条文补录1401.lean#L403) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 15 条 · 条件义务](条文补录402.lean#L80) · [第 16 条 · 义务](行为规范002.lean#L704) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L614) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 19 条 · 义务](行为规范002.lean#L708) · [第 20 条 · 义务](行为规范002.lean#L712) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L698) · [第 22 条 · 分项禁止](条文补录301.lean#L1761) · [第 23 条 · 义务](行为规范002.lean#L716) · [第 24 条 · 周期办理](条文补录1201.lean#L1053) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L712) · [第 26 条 · 结合情形核对](条文补录2701.lean#L324) · [第 27 条 · 提前量](条文补录101.lean#L1376) · [第 28 条 · 义务](行为规范002.lean#L720) · [第 29 条 · 条件义务](条文补录402.lean#L93) · [第 30 条 · 两项措施逐项核对](条文补录10401.lean#L544) · [第 31 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 34 条 · 义务](行为规范002.lean#L724) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 36 条 · 义务](行为规范002.lean#L728) · [第 37 条 · 义务](行为规范002.lean#L732) · [第 38 条 · 各级职责](条文补录701.lean#L846) · [第 39 条 · 会同办理](条文补录1201.lean#L1066) · [第 40 条 · 会同办理](条文补录1201.lean#L1079) · [第 41 条 · 明示途径核对](条文补录2701.lean#L337) · [第 42 条 · 义务](行为规范002.lean#L736) · [第 43 条 · 会同办理](条文补录1201.lean#L1092) · [第 44 条 · 普遍禁止](条文补录701.lean#L859) · [第 45 条 · 义务](行为规范002.lean#L740) · [第 46 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 47 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 48 条 · 同版引条前件](条文补录10201.lean#L48) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 51 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L296) · [第 53 条 · 何时开始施行](条文补录002.lean#L1899) |
| [重庆市实施《中华人民共和国农村土地承包法》办法](原文/重庆市实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5) | 36 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 4 条 · 职责分工事项](条文补录801.lean#L716) · [第 5 条 · 须事先办理手续](条文补录1301.lean#L923) · [第 6 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L232) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 8 条 · 条件许可行为](条文补录901.lean#L844) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 11 条 · 两条可选路径核对](条文补录5301.lean#L137) · [第 12 条 · 任一情形](条文补录002.lean#L1912) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 14 条 · 数量下限](条文补录101.lean#L1402) · [第 15 条 · 可选委托记录](条文补录9901.lean#L202) · [第 16 条 · 条件义务](条文补录402.lean#L106) · [第 17 条 · 期限余量](数值规则.lean#L816) · [第 18 条 · 日数余量](条文补录002.lean#L1931) · [第 19 条 · 条件义务](条文补录402.lean#L119) · [第 20 条 · 按参照援引核对办理](条文补录9401.lean#L240) · [第 21 条 · 数量下限](条文补录101.lean#L1419) · [第 22 条 · 主体许可行为](条文补录901.lean#L857) · [第 23 条 · 条件义务](条文补录402.lean#L132) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L642) · [第 25 条 · 依法办理主体核对](条文补录5501.lean#L124) · [第 26 条 · 分项禁止](条文补录301.lean#L1802) · [第 27 条 · 适用语境与选择办理](条文补录13801.lean#L487) · [第 28 条 · 鼓励事项](条文补录1501.lean#L740) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L656) · [第 30 条 · 可选办理方式](条文补录3101.lean#L446) · [第 31 条 · 任一情形](条文补录002.lean#L1944) · [第 32 条 · 日数余量](条文补录002.lean#L1963) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L403) · [第 34 条 · 前件合读与选择办理](条文补录15301.lean#L1163) · [第 35 条 · 明示办理依据和办理记录](条文补录10901.lean#L233) · [第 36 条 · 何时开始施行](条文补录14202.lean#L574) |
| [重庆市实施《中华人民共和国农民专业合作社法》办法](原文/重庆市实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d) | 34 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L1822) · [第 3 条 · 并列两项任务](条文补录1101.lean#L1274) · [第 4 条 · 直接负责事项](条文补录801.lean#L731) · [第 5 条 · 义务](行为规范002.lean#L747) · [第 6 条 · 义务](行为规范002.lean#L751) · [第 7 条 · 择一事由和适用性核对](条文补录7901.lean#L180) · [第 8 条 · 规定要求核对](条文补录1401.lean#L416) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L754) · [第 10 条 · 可选行为记录](条文补录9901.lean#L221) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [第 12 条 · 并列行为核对](条文补录2301.lean#L390) · [第 13 条 · 义务限定核对·用途限定](条文补录10001.lean#L180) · [第 14 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L96) · [第 15 条 · 期限余量](数值规则.lean#L829) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 19 条 · 分句条件义务](条文补录601.lean#L1353) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 21 条 · 义务](行为规范002.lean#L755) · [第 22 条 · 可选行为及其限定核对](条文补录7601.lean#L556) · [第 23 条 · 义务](行为规范002.lean#L759) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 25 条 · 鼓励事项](条文补录1501.lean#L768) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L460) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1287) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L282) · [第 32 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L227) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 34 条 · 何时开始施行](条文补录002.lean#L1978) |
| [重庆市实施《中华人民共和国反家庭暴力法》办法](原文/重庆市实施《中华人民共和国反家庭暴力法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0) | 45 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 地域和事项](条文补录301.lean#L1838) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L626) · [第 4 条 · 分句条件义务](条文补录601.lean#L1366) · [第 5 条 · 条件义务](条文补录402.lean#L145) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1039) · [第 7 条 · 分项义务](条文补录301.lean#L1862) · [第 8 条 · 职责分工事项](条文补录801.lean#L746) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 10 条 · 鼓励事项](条文补录1501.lean#L782) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L1052) · [第 13 条 · 义务](行为规范002.lean#L766) · [第 14 条 · 义务](行为规范002.lean#L770) · [第 15 条 · 义务](行为规范002.lean#L774) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L872) · [第 18 条 · 义务](行为规范002.lean#L778) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L1379) · [第 20 条 · 会同办理事项与权限核对](条文补录9801.lean#L174) · [第 21 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L101) · [第 22 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 23 条 · 条件义务](条文补录402.lean#L158) · [第 24 条 · 阶段义务](条文补录501.lean#L691) · [第 25 条 · 数量上限](条文补录101.lean#L1431) · [第 26 条 · 任一情形](条文补录002.lean#L1991) · [第 27 条 · 义务](行为规范002.lean#L782) · [第 28 条 · 期限余量](数值规则.lean#L842) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 30 条 · 条件许可行为](条文补录901.lean#L870) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 32 条 · 正向行为及其限定核对](条文补录14828.lean#L44) · [第 33 条 · 分句条件义务](条文补录601.lean#L1392) · [第 34 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 35 条 · 分句条件义务](条文补录601.lean#L1405) · [第 36 条 · 条件许可行为](条文补录901.lean#L883) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L573) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L590) · [第 39 条 · 数量上限](条文补录101.lean#L1445) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 41 条 · 单位和所属人员的关联身份](条文补录31801.lean#L23) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 43 条 · 罚款上限](条文补录101.lean#L1456) · [第 44 条 · 非家庭成员共同生活关系的参照条件](条文补录29301.lean#L8) · [第 45 条 · 何时开始施行](条文补录14401.lean#L70) |
| [重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63) | 90 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L644) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 5 条 · 各级职责](条文补录701.lean#L885) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 7 条 · 报告报送要求](条文补录2401.lean#L414) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 9 条 · 并列五项任务](条文补录1101.lean#L1313) · [第 10 条 · 制定文件](条文补录1601.lean#L1078) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L607) · [第 12 条 · 并列行为核对](条文补录2301.lean#L404) · [第 13 条 · 分句条件义务](条文补录601.lean#L1418) · [第 14 条 · 可选决策程序](条文补录3101.lean#L474) · [第 15 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 16 条 · 将字限定与同案行为核对](条文补录8101.lean#L116) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L488) · [第 19 条 · 事前履责分支核对](条文补录3701.lean#L670) · [第 20 条 · 分句条件义务](条文补录601.lean#L1431) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 23 条 · 条件许可行为](条文补录901.lean#L896) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L502) · [第 26 条 · 义务](行为规范002.lean#L789) · [第 27 条 · 条件义务](条文补录402.lean#L171) · [第 28 条 · 逐年办理](条文补录1201.lean#L1105) · [第 29 条 · 文书及材料核对](条文补录3001.lean#L246) · [第 30 条 · 明示办理依据和办理记录](条文补录10901.lean#L250) · [第 31 条 · 条件许可行为](条文补录901.lean#L909) · [第 32 条 · 并列原则分项复核](条文补录5901.lean#L176) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L506) · [第 34 条 · 可选行为记录](条文补录9901.lean#L240) · [第 35 条 · 分项义务](条文补录301.lean#L1884) · [第 36 条 · 报告报送要求](条文补录2401.lean#L427) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 38 条 · 期限余量](数值规则.lean#L856) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L1091) · [第 40 条 · 条件义务](条文补录402.lean#L184) · [第 41 条 · 结合特定情况办理](条文补录1801.lean#L311) · [第 42 条 · 明示办理依据和办理记录](条文补录10901.lean#L267) · [第 43 条 · 两条可选路径核对](条文补录5301.lean#L151) · [第 44 条 · 说明与告知内容核对](条文补录3001.lean#L259) · [第 45 条 · 说明与告知内容核对](条文补录3001.lean#L272) · [第 46 条 · 可选行为记录](条文补录9901.lean#L259) · [第 47 条 · 及时办理](条文补录1201.lean#L1118) · [第 48 条 · 及时办理](条文补录1201.lean#L1131) · [第 49 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 50 条 · 及时办理](条文补录1201.lean#L1144) · [第 51 条 · 分句条件义务](条文补录601.lean#L1444) · [第 52 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 53 条 · 条件义务](条文补录402.lean#L197) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L684) · [第 55 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L249) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 57 条 · 数量下限](条文补录101.lean#L1467) · [第 58 条 · 分句条件禁止](条文补录601.lean#L1457) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 60 条 · 条件或办理时点对应的完整前件与行权分支](条文补录17401.lean#L113) · [第 61 条 · 条件义务](条文补录402.lean#L210) · [第 62 条 · 日数余量](条文补录002.lean#L2010) · [第 63 条 · 条件义务](条文补录402.lean#L223) · [第 64 条 · 主体许可行为](条文补录901.lean#L922) · [第 65 条 · 义务限定核对·行为方式](条文补录10001.lean#L201) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L545) · [第 67 条 · 可选委托、授权及邀请](条文补录3101.lean#L516) · [第 68 条 · 过半数](条文补录101.lean#L1479) · [第 69 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 70 条 · 社会公开](条文补录1201.lean#L1157) · [第 71 条 · 条件义务](条文补录402.lean#L236) · [第 72 条 · 义务和义务分句分别核对](条文补录10301.lean#L156) · [第 73 条 · 日数余量](条文补录002.lean#L2023) · [第 74 条 · 可选决策程序](条文补录3101.lean#L530) · [第 75 条 · 两条可选路径核对](条文补录5301.lean#L165) · [第 76 条 · 按参照援引核对办理](条文补录9401.lean#L259) · [第 77 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 78 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 79 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 80 条 · 条件许可行为](条文补录901.lean#L935) · [第 81 条 · 周期办理](条文补录1201.lean#L1170) · [第 82 条 · 完整引文语境下的选择办理](条文补录17801.lean#L173) · [第 83 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 84 条 · 分句条件义务](条文补录601.lean#L1470) · [第 85 条 · 条件许可行为](条文补录901.lean#L948) · [第 86 条 · 任一情形](条文补录002.lean#L2038) · [第 87 条 · 清单许可适用](条文补录2001.lean#L307) · [第 88 条 · 清单许可适用](条文补录2001.lean#L321) · [第 89 条 · 日数余量](条文补录002.lean#L2060) · [第 90 条 · 何时开始施行](条文补录002.lean#L2073) |
| [重庆市实施《中华人民共和国国家赔偿法》办法](原文/重庆市实施《中华人民共和国国家赔偿法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 3 条 · 条件履责分支核对](条文补录3701.lean#L698) · [第 4 条 · 限定方式与选择办理](条文补录14832.lean#L11) · [第 5 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [第 6 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L641) · [第 7 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L75) · [第 8 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 10 条 · 通知告知要求](条文补录2401.lean#L440) · [第 11 条 · 条件义务](条文补录402.lean#L249) · [第 12 条 · 条件义务](条文补录402.lean#L262) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L1217) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L712) · [第 15 条 · 适用语境与履行义务](条文补录14832.lean#L28) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L179) · [第 17 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L266) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L675) · [第 19 条 · 任一情形](条文补录002.lean#L2086) · [第 20 条 · 条件授权分支核对](条文补录14806.lean#L12) · [第 21 条 · 条件义务](条文补录402.lean#L275) · [第 22 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L99) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 24 条 · 日数余量](条文补录002.lean#L2103) · [第 25 条 · 期限余量](数值规则.lean#L870) · [第 26 条 · 日数余量](条文补录002.lean#L2118) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 28 条 · 前件和对应事项之事后办理](条文补录19501.lean#L314) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L692) · [第 30 条 · 条件与规范方向核对](条文补录14813.lean#L26) · [第 31 条 · 条件义务](条文补录402.lean#L288) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L558) · [第 33 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L283) · [第 34 条 · 文书及材料核对](条文补录3001.lean#L285) · [第 35 条 · 条件义务](条文补录402.lean#L301) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L709) · [第 37 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L726) · [第 38 条 · 分句条件义务](条文补录601.lean#L1496) · [第 39 条 · 日数余量](条文补录002.lean#L2131) · [第 40 条 · 条件义务](条文补录402.lean#L314) · [第 41 条 · 适用语境与选择办理](条文补录13801.lean#L504) · [第 42 条 · 条件义务](条文补录402.lean#L327) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [第 44 条 · 条件与行为同案核对](条文补录14821.lean#L11) · [第 45 条 · 条件义务](条文补录402.lean#L340) · [第 46 条 · 前件和对应事项之事实前提](条文补录19501.lean#L332) · [第 47 条 · 列举情形之一](条文补录301.lean#L1902) · [第 48 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L760) · [第 49 条 · 纳入或列入事项](条文补录1601.lean#L1104) · [第 50 条 · 日数余量](条文补录002.lean#L2145) · [第 51 条 · 工作日数余量](条文补录002.lean#L2161) · [第 52 条 · 办理管理主体](条文补录2201.lean#L636) · [第 53 条 · 日数余量](条文补录002.lean#L2182) · [第 54 条 · 条件授权分支核对](条文补录14806.lean#L26) · [第 55 条 · 文书及材料核对](条文补录3001.lean#L298) · [第 56 条 · 条件义务](条文补录402.lean#L353) · [第 57 条 · 择一事由和适用性核对](条文补录7901.lean#L196) · [第 58 条 · 日数余量](条文补录002.lean#L2195) · [第 59 条 · 前件合读与选择办理](条文补录15301.lean#L1235) · [第 60 条 · 日数余量](条文补录002.lean#L2210) · [第 61 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L245) · [第 62 条 · 事项发生阶段核对](条文补录7001.lean#L86) · [第 63 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L263) · [第 64 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L300) · [第 65 条 · 何时开始施行](条文补录002.lean#L2224) |
| [重庆市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/重庆市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e) | 30 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L282) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 3 条 · 决定审批主体](条文补录2201.lean#L649) · [第 4 条 · 义务](行为规范002.lean#L807) · [第 5 条 · 分句条件义务](条文补录601.lean#L1535) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L734) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 8 条 · 义务](行为规范002.lean#L811) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L297) · [第 10 条 · 并列依据核对](条文补录2301.lean#L418) · [第 11 条 · 局部禁止事项与适用对象](条文补录21701.lean#L26) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L401) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L442) · [第 14 条 · 条件义务](条文补录402.lean#L379) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L437) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L455) · [第 18 条 · 义务](行为规范002.lean#L815) · [第 19 条 · 条件义务](条文补录402.lean#L392) · [第 20 条 · 数量下限](条文补录101.lean#L1494) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1183) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 23 条 · 可选办理依据核对](条文补录6301.lean#L58) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 25 条 · 期限余量](数值规则.lean#L897) · [第 26 条 · 依法履行事项核对](条文补录5501.lean#L152) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L521) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L249) · [第 29 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 30 条 · 何时开始施行](条文补录002.lean#L2283) |
| [重庆市实施《中华人民共和国文物保护法》办法](原文/重庆市实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea) | 31 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L300) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 直接负责事项](条文补录801.lean#L776) · [第 4 条 · 义务](行为规范002.lean#L822) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 6 条 · 义务](行为规范002.lean#L826) · [第 7 条 · 报请办理环节与受文机关](条文补录29201.lean#L116) · [第 8 条 · 义务](行为规范002.lean#L830) · [第 9 条 · 决定审批主体](条文补录2201.lean#L662) · [第 10 条 · 组织实施主体](条文补录2201.lean#L675) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 12 条 · 并列义务](条文补录402.lean#L405) · [第 13 条 · 义务](行为规范002.lean#L834) · [第 14 条 · 期限余量](数值规则.lean#L911) · [第 15 条 · 阶段义务](条文补录501.lean#L704) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L138) · [第 17 条 · 义务](行为规范002.lean#L838) · [第 18 条 · 会同办理许可核对](条文补录4401.lean#L12) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L327) · [第 21 条 · 普遍禁止](条文补录701.lean#L963) · [第 22 条 · 义务](行为规范002.lean#L842) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 24 条 · 条件许可行为](条文补录901.lean#L1000) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L342) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 27 条 · 限期指令核对](条文补录2601.lean#L152) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L417) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 30 条 · 单独分句中的选择办理](条文补录16401.lean#L191) · [第 31 条 · 何时开始施行](条文补录14202.lean#L630) |
| [重庆市实施《中华人民共和国村民委员会组织法》办法](原文/重庆市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57) | 44 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [第 2 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 3 条 · 前件合读与选择办理](条文补录15301.lean#L1253) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 6 条 · 提前量](条文补录101.lean#L1506) · [第 7 条 · 比例下限](条文补录101.lean#L1519) · [第 8 条 · 另有规定援引核对](条文补录8001.lean#L311) · [第 9 条 · 单独分句中的禁止行为](条文补录16401.lean#L209) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L544) · [第 11 条 · 过半数](条文补录101.lean#L1534) · [第 12 条 · 日数余量](条文补录002.lean#L2296) · [第 13 条 · 义务](行为规范002.lean#L849) · [第 14 条 · 日数余量](条文补录002.lean#L2310) · [第 15 条 · 条件义务](条文补录402.lean#L418) · [第 16 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L777) · [第 17 条 · 适用语境与选择办理](条文补录13801.lean#L538) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 19 条 · 直接负责事项](条文补录801.lean#L791) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L555) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L1143) · [第 22 条 · 指定事件之后的办理记录](条文补录13601.lean#L58) · [第 23 条 · 并列行动分别核对](条文补录6001.lean#L175) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L794) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 26 条 · 过半数](条文补录101.lean#L1549) · [第 27 条 · 办理程度核对](条文补录2501.lean#L468) · [第 28 条 · 在字限定与同案行为核对](条文补录8101.lean#L161) · [第 29 条 · 按项核对办理规定](条文补录9301.lean#L471) · [第 30 条 · 日数余量](条文补录002.lean#L2327) · [第 31 条 · 日数余量](条文补录002.lean#L2340) · [第 32 条 · 期限余量](数值规则.lean#L924) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L558) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L334) · [第 35 条 · 日数余量](条文补录002.lean#L2354) · [第 36 条 · 日数余量](条文补录002.lean#L2368) · [第 37 条 · 日数余量](条文补录002.lean#L2385) · [第 38 条 · 义务](行为规范002.lean#L853) · [第 39 条 · 分句条件义务](条文补录601.lean#L1548) · [第 40 条 · 日数余量](条文补录002.lean#L2402) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L431) · [第 42 条 · 任一情形](条文补录002.lean#L2422) · [第 43 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 44 条 · 何时开始施行](条文补录002.lean#L2438) |
| [重庆市实施《中华人民共和国红十字会法》办法](原文/重庆市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 支持事项](条文补录1501.lean#L796) · [第 3 条 · 可选事项正反记录核对](条文补录9701.lean#L932) · [第 4 条 · 可选委托、授权及邀请](条文补录3101.lean#L572) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1208) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L1221) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 10 条 · 主体许可行为](条文补录901.lean#L1039) · [第 11 条 · 推动职责核对](条文补录2801.lean#L520) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L220) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L636) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L1234) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L1247) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L586) · [第 18 条 · 分句条件义务](条文补录601.lean#L1587) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 21 条 · 期限余量](数值规则.lean#L981) · [第 22 条 · 及时办理](条文补录1201.lean#L1235) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 25 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 26 条 · 单独分句中的选择办理](条文补录16401.lean#L317) · [第 27 条 · 列举情形择一核对](条文补录4201.lean#L445) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L459) · [第 30 条 · 何时开始施行](条文补录002.lean#L2559) |
| [重庆市审计条例](原文/重庆市审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7) | 51 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L972) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L491) · [第 4 条 · 逐年办理](条文补录1201.lean#L1287) · [第 5 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 7 条 · 义务](行为规范002.lean#L1019) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L372) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 11 条 · 义务](行为规范002.lean#L1023) · [第 12 条 · 禁止行为](条文补录002.lean#L2589) · [第 13 条 · 义务](行为规范002.lean#L1027) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 15 条 · 两项禁止](条文补录601.lean#L1639) · [第 16 条 · 义务](行为规范002.lean#L1031) · [第 17 条 · 主体许可行为](条文补录901.lean#L1065) · [第 18 条 · 可选行为逐份记录核对](条文补录9101.lean#L534) · [第 19 条 · 及时办理](条文补录1201.lean#L1300) · [第 20 条 · 义务](行为规范002.lean#L1035) · [第 21 条 · 义务](行为规范002.lean#L1039) · [第 22 条 · 条件权利行使](条文补录901.lean#L1078) · [第 23 条 · 阶段义务](条文补录501.lean#L769) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 25 条 · 条件禁止](条文补录402.lean#L535) · [第 26 条 · 分句条件义务](条文补录601.lean#L1652) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 28 条 · 条件义务](条文补录402.lean#L548) · [第 29 条 · 规定要求核对](条文补录1401.lean#L520) · [第 30 条 · 阶段义务](条文补录501.lean#L782) · [第 31 条 · 并列两项任务](条文补录1101.lean#L1404) · [第 32 条 · 期限余量](数值规则.lean#L1011) · [第 33 条 · 分句条件义务](条文补录601.lean#L1665) · [第 34 条 · 条件许可行为](条文补录901.lean#L1091) · [第 35 条 · 义务](行为规范002.lean#L1043) · [第 36 条 · 义务](行为规范002.lean#L1047) · [第 37 条 · 义务](行为规范002.lean#L1051) · [第 38 条 · 主体许可行为](条文补录901.lean#L1104) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L992) · [第 40 条 · 督促职责核对](条文补录2801.lean#L546) · [第 41 条 · 义务](行为规范002.lean#L1055) · [第 42 条 · 义务](行为规范002.lean#L1059) · [第 43 条 · 并列行为核对](条文补录2301.lean#L516) · [第 44 条 · 义务限定核对·用途限定](条文补录10001.lean#L243) · [第 45 条 · 义务](行为规范002.lean#L1063) · [第 46 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 47 条 · 任一情形](条文补录002.lean#L2608) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 49 条 · 责令改正事项核对](条文补录8901.lean#L56) · [第 50 条 · 明列依据与办理记录核对](条文补录7401.lean#L506) · [第 51 条 · 何时开始施行](条文补录14202.lean#L731) |
| [重庆市居民委员会选举办法](原文/重庆市居民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 普遍禁止](条文补录701.lean#L1041) · [第 5 条 · 会议承办候选逐项核对](条文补录6601.lean#L90) · [第 6 条 · 数量上限](条文补录101.lean#L1625) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 8 条 · 各级职责](条文补录701.lean#L1054) · [第 9 条 · 指定事件之前的办理记录](条文补录13601.lean#L74) · [第 10 条 · 本级或同级预算列入核对](条文补录12101.lean#L75) · [第 11 条 · 分项义务](条文补录302.lean#L65) · [第 12 条 · 普遍禁止](条文补录701.lean#L1067) · [第 13 条 · 条件义务](条文补录402.lean#L574) · [第 14 条 · 分项义务](条文补录302.lean#L85) · [第 15 条 · 年满周岁](条文补录101.lean#L1637) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 17 条 · 列举情形之一](条文补录302.lean#L114) · [第 18 条 · 日数余量](条文补录003.lean#L41) · [第 19 条 · 义务限定核对·行为方式](条文补录10001.lean#L264) · [第 20 条 · 分项义务](条文补录302.lean#L133) · [第 21 条 · 日数余量](条文补录003.lean#L55) · [第 22 条 · 义务](行为规范002.lean#L1105) · [第 23 条 · 清单禁止适用](条文补录2001.lean#L335) · [第 24 条 · 清单义务适用](条文补录2001.lean#L349) · [第 25 条 · 选项和选项分句分别核对](条文补录10301.lean#L220) · [第 26 条 · 条件许可行为](条文补录901.lean#L1156) · [第 27 条 · 数量上限](条文补录101.lean#L1649) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 29 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L782) · [第 31 条 · 日数余量](条文补录003.lean#L71) · [第 32 条 · 当场办理](条文补录1201.lean#L1326) · [第 33 条 · 日数余量](条文补录003.lean#L85) · [第 34 条 · 任一情形](条文补录003.lean#L99) · [第 35 条 · 日数余量](条文补录003.lean#L120) · [第 36 条 · 日数余量](条文补录003.lean#L134) · [第 37 条 · 日数余量](条文补录003.lean#L148) · [第 38 条 · 事前履责分支核对](条文补录3701.lean#L796) · [第 39 条 · 分句条件义务](条文补录601.lean#L1678) · [第 40 条 · 日数余量](条文补录003.lean#L162) · [第 41 条 · 义务](行为规范002.lean#L1109) · [第 42 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 43 条 · 任一情形](条文补录003.lean#L179) · [第 44 条 · 日数余量](条文补录003.lean#L195) · [第 45 条 · 任一情形](条文补录003.lean#L211) · [第 46 条 · 期限余量](数值规则.lean#L1057) · [第 47 条 · 日数余量](条文补录003.lean#L228) · [第 48 条 · 日数余量](条文补录003.lean#L244) · [第 49 条 · 按参照援引核对办理](条文补录9401.lean#L335) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L501) · [第 51 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L164) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 53 条 · 列明范围的单向归入](条文补录19401.lean#L92) · [第 54 条 · 按参照援引核对办理](条文补录9401.lean#L354) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L806) · [第 56 条 · 何时开始施行](条文补录003.lean#L257) |
| [重庆市川剧保护传承条例](原文/重庆市川剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 地域和事项](条文补录302.lean#L155) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 4 条 · 另有规定援引核对](条文补录8001.lean#L326) · [第 5 条 · 义务](行为规范002.lean#L1116) · [第 6 条 · 直接负责事项](条文补录801.lean#L881) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 8 条 · 鼓励事项](条文补录1501.lean#L908) · [第 9 条 · 义务](行为规范002.lean#L1120) · [第 10 条 · 健全或完善事项](条文补录1601.lean#L1390) · [第 11 条 · 加强工作](条文补录1701.lean#L714) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L1403) · [第 15 条 · 义务](行为规范002.lean#L1124) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L598) · [第 17 条 · 并列三项任务](条文补录1101.lean#L1521) · [第 18 条 · 义务](行为规范002.lean#L1128) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1534) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L488) · [第 22 条 · 并列三项任务](条文补录1101.lean#L1547) · [第 23 条 · 并列三项任务](条文补录1101.lean#L1560) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L505) · [第 25 条 · 按项核对政策支持](条文补录9301.lean#L522) · [第 26 条 · 义务](行为规范002.lean#L1132) · [第 27 条 · 鼓励事项](条文补录1501.lean#L922) · [第 28 条 · 义务](行为规范002.lean#L1136) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 30 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L87) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L291) · [第 32 条 · 何时开始施行](条文补录003.lean#L270) |
| [重庆市工业设计促进条例](原文/重庆市工业设计促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域和事项](条文补录302.lean#L171) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 5 条 · 加强工作](条文补录1701.lean#L727) · [第 6 条 · 直接负责事项](条文补录801.lean#L896) · [第 7 条 · 义务](行为规范002.lean#L1143) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L1416) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 10 条 · 政策表述与资格](条文补录1901.lean#L867) · [第 11 条 · 支持事项](条文补录1501.lean#L936) · [第 12 条 · 并列两项任务](条文补录1101.lean#L1573) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1586) · [第 14 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 15 条 · 并列三项任务](条文补录1101.lean#L1599) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L896) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1612) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1625) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L1429) · [第 20 条 · 鼓励事项](条文补录1501.lean#L950) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1638) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L1442) · [第 23 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 24 条 · 参照执行与事项核对](条文补录8501.lean#L305) · [第 25 条 · 何时开始施行](条文补录003.lean#L283) |
| [重庆市市容环境卫生管理条例](原文/重庆市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L650) · [第 5 条 · 直接负责事项](条文补录801.lean#L911) · [第 6 条 · 义务](行为规范003.lean#L12) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 制定编制主体](条文补录2201.lean#L831) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L311) · [第 11 条 · 办理管理主体](条文补录2201.lean#L844) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L539) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 15 条 · 条件权利行使](条文补录901.lean#L1182) · [第 16 条 · 条件义务](条文补录402.lean#L600) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L842) · [第 18 条 · 罚款区间](条文补录003.lean#L296) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 20 条 · 罚款区间](条文补录003.lean#L313) · [第 21 条 · 罚款区间](条文补录003.lean#L327) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 23 条 · 罚款区间](条文补录003.lean#L341) · [第 24 条 · 罚款区间](条文补录003.lean#L355) · [第 25 条 · 罚款区间](条文补录003.lean#L369) · [第 26 条 · 罚款区间](条文补录003.lean#L383) · [第 27 条 · 义务](行为规范003.lean#L16) · [第 28 条 · 条件义务](条文补录402.lean#L613) · [第 29 条 · 义务和义务分句分别核对](条文补录10301.lean#L236) · [第 30 条 · 罚款区间](条文补录003.lean#L397) · [第 31 条 · 罚款区间](条文补录003.lean#L411) · [第 32 条 · 罚款区间](条文补录003.lean#L426) · [第 33 条 · 鼓励事项](条文补录1501.lean#L964) · [第 34 条 · 义务](行为规范003.lean#L20) · [第 35 条 · 履行方式限定核对](条文补录6201.lean#L138) · [第 36 条 · 罚款区间](条文补录003.lean#L441) · [第 37 条 · 罚款区间](条文补录003.lean#L455) · [第 38 条 · 罚款区间](条文补录003.lean#L469) · [第 39 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 40 条 · 义务](行为规范003.lean#L24) · [第 41 条 · 清单义务适用](条文补录2001.lean#L363) · [第 42 条 · 分项禁止](条文补录302.lean#L188) · [第 43 条 · 罚款区间](条文补录003.lean#L488) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L1112) · [第 45 条 · 罚款区间](条文补录003.lean#L508) · [第 46 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 47 条 · 义务](行为规范003.lean#L28) · [第 48 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 49 条 · 罚款区间](条文补录003.lean#L522) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 51 条 · 罚款区间](条文补录003.lean#L537) · [第 52 条 · 罚款区间](条文补录003.lean#L552) · [第 53 条 · 罚款区间](条文补录003.lean#L567) · [第 54 条 · 义务和禁令分句分别核对](条文补录10301.lean#L252) · [第 55 条 · 依指定依据办理](条文补录1201.lean#L1352) · [第 56 条 · 及时办理](条文补录1201.lean#L1365) · [第 57 条 · 配合办理义务核对](条文补录4401.lean#L44) · [第 58 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 59 条 · 期限余量](数值规则.lean#L1070) · [第 60 条 · 罚款区间](条文补录003.lean#L582) · [第 61 条 · 罚款区间](条文补录003.lean#L596) · [第 62 条 · 罚款区间](条文补录003.lean#L609) · [第 63 条 · 罚款区间](条文补录003.lean#L623) · [第 64 条 · 办理管理主体](条文补录2201.lean#L857) · [第 65 条 · 罚款区间](条文补录003.lean#L637) · [第 66 条 · 义务](行为规范003.lean#L32) · [第 67 条 · 义务](行为规范003.lean#L36) · [第 68 条 · 义务](行为规范003.lean#L40) · [第 69 条 · 前件合读与选择办理](条文补录15301.lean#L1523) · [第 70 条 · 加强工作](条文补录1701.lean#L740) · [第 71 条 · 义务](行为规范003.lean#L44) · [第 72 条 · 义务](行为规范003.lean#L48) · [第 73 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L368) · [第 74 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L34) · [第 75 条 · 明列经办方与办理记录](条文补录12401.lean#L117) · [第 76 条 · 何时开始施行](条文补录14202.lean#L787) |
| [重庆市建筑管理条例](原文/重庆市建筑管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L326) · [第 4 条 · 适用语境与禁止行为](条文补录13801.lean#L657) · [第 5 条 · 并列原则核对](条文补录1401.lean#L572) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1533) · [第 7 条 · 阶段义务](条文补录501.lean#L847) · [第 8 条 · 期限余量](数值规则.lean#L1102) · [第 9 条 · 义务](行为规范003.lean#L86) · [第 10 条 · 分句条件义务](条文补录601.lean#L1756) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L556) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 13 条 · 日数余量](条文补录003.lean#L694) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L1482) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 16 条 · 条件义务](条文补录402.lean#L678) · [第 17 条 · 并列禁止记录核对](条文补录10101.lean#L172) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L192) · [第 19 条 · 义务](行为规范003.lean#L90) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1577) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L250) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L417) · [第 24 条 · 义务](行为规范003.lean#L94) · [第 25 条 · 禁止](行为规范003.lean#L98) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L432) · [第 28 条 · 义务](行为规范003.lean#L102) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L265) · [第 30 条 · 数量上限](条文补录101.lean#L1689) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L546) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 33 条 · 规定要求核对](条文补录1401.lean#L585) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L1546) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L536) · [第 36 条 · 并列义务](条文补录402.lean#L691) · [第 37 条 · 义务](行为规范003.lean#L106) · [第 38 条 · 并列义务](条文补录402.lean#L704) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 41 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 43 条 · 制度运行与推行核对](条文补录7201.lean#L341) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L674) · [第 45 条 · 加强工作](条文补录1701.lean#L779) · [第 46 条 · 标准规范核对](条文补录1401.lean#L598) · [第 47 条 · 条件禁止](条文补录402.lean#L717) · [第 48 条 · 条件义务](条文补录402.lean#L730) · [第 49 条 · 义务](行为规范003.lean#L110) · [第 50 条 · 加强工作](条文补录1701.lean#L792) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L708) · [第 52 条 · 单独分句中的履行义务](条文补录16401.lean#L389) · [第 53 条 · 及时办理](条文补录1201.lean#L1495) · [第 54 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 55 条 · 全部条件](条文补录003.lean#L708) · [第 56 条 · 条件禁止](条文补录402.lean#L743) · [第 57 条 · 制度运行与推行核对](条文补录7201.lean#L356) · [第 58 条 · 办理管理主体](条文补录2201.lean#L922) · [第 59 条 · 法律法规转致](条文补录1001.lean#L897) · [第 60 条 · 罚款区间](条文补录003.lean#L727) · [第 61 条 · 罚款区间](条文补录003.lean#L751) · [第 62 条 · 规定要求核对](条文补录1401.lean#L611) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 64 条 · 何时开始施行](条文补录14202.lean#L829) |
| [重庆市建筑节能条例](原文/重庆市建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L390) · [第 2 条 · 地域和事项](条文补录302.lean#L331) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1559) · [第 5 条 · 直接负责事项](条文补录801.lean#L926) · [第 6 条 · 并列四项任务](条文补录1101.lean#L1768) · [第 7 条 · 义务](行为规范003.lean#L117) · [第 8 条 · 会同分工核对](条文补录4401.lean#L60) · [第 9 条 · 会同办理](条文补录1201.lean#L1508) · [第 10 条 · 履行方式限定核对](条文补录6201.lean#L154) · [第 11 条 · 条件义务](条文补录402.lean#L756) · [第 12 条 · 阶段义务](条文补录501.lean#L860) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L1521) · [第 14 条 · 条件义务](条文补录402.lean#L769) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 17 条 · 义务](行为规范003.lean#L121) · [第 18 条 · 日数余量](条文补录003.lean#L771) · [第 19 条 · 并列禁止记录核对](条文补录10101.lean#L212) · [第 20 条 · 义务](行为规范003.lean#L125) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L860) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 23 条 · 数量下限](条文补录101.lean#L1700) · [第 24 条 · 分项义务](条文补录302.lean#L347) · [第 25 条 · 会同办理](条文补录1201.lean#L1534) · [第 26 条 · 将字限定与同案行为核对](条文补录8101.lean#L236) · [第 27 条 · 指定事件之后的办理记录](条文补录13601.lean#L90) · [第 28 条 · 履行时间限定核对](条文补录6201.lean#L170) · [第 29 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L913) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 32 条 · 引导职责核对](条文补录2801.lean#L689) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L447) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 35 条 · 任一情形](条文补录003.lean#L786) · [第 36 条 · 任一情形](条文补录003.lean#L809) · [第 37 条 · 罚款上限](条文补录101.lean#L1712) · [第 38 条 · 罚款区间](数值规则.lean#L1122) · [第 39 条 · 单独分句中的履行义务](条文补录16401.lean#L407) · [第 40 条 · 法律法规转致](条文补录1001.lean#L936) · [第 41 条 · 鼓励事项](条文补录1501.lean#L978) · [第 42 条 · 何时开始施行](条文补录14202.lean#L843) |
| [重庆市建设工程勘察设计管理条例](原文/重庆市建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L147) · [第 3 条 · 并列原则核对](条文补录1401.lean#L624) · [第 4 条 · 职责分工事项](条文补录801.lean#L941) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 6 条 · 清单义务适用](条文补录2001.lean#L377) · [第 7 条 · 工作日数余量](条文补录003.lean#L825) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 9 条 · 义务](行为规范003.lean#L132) · [第 10 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L114) · [第 11 条 · 清单义务适用](条文补录2001.lean#L391) · [第 12 条 · 工作日数余量](条文补录003.lean#L840) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L573) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L351) · [第 16 条 · 条件义务](条文补录402.lean#L782) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L725) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L590) · [第 19 条 · 期限余量](数值规则.lean#L1135) · [第 20 条 · 日数余量](条文补录003.lean#L855) · [第 21 条 · 义务限定核对·实施方](条文补录10001.lean#L306) · [第 22 条 · 义务限定核对·处置对象](条文补录10001.lean#L327) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 24 条 · 规定要求核对](条文补录1401.lean#L637) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L878) · [第 26 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 27 条 · 禁止事项明示除外核对](条文补录8601.lean#L101) · [第 28 条 · 鼓励事项](条文补录1501.lean#L992) · [第 29 条 · 事前手续条件分支](条文补录3501.lean#L69) · [第 30 条 · 阶段义务](条文补录501.lean#L873) · [第 31 条 · 逐项要求的履行记录](条文补录12801.lean#L182) · [第 32 条 · 工作日数余量](条文补录003.lean#L868) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L896) · [第 34 条 · 列举前两项分别核对](条文补录6101.lean#L368) · [第 35 条 · 工作日数余量](条文补录003.lean#L882) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L551) · [第 37 条 · 禁止](行为规范003.lean#L136) · [第 38 条 · 并列义务](条文补录402.lean#L795) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L914) · [第 40 条 · 主体许可行为](条文补录901.lean#L1195) · [第 41 条 · 法律法规转致](条文补录1001.lean#L949) · [第 42 条 · 罚款区间](条文补录003.lean#L896) · [第 43 条 · 罚款区间](条文补录003.lean#L909) · [第 44 条 · 罚款区间](条文补录003.lean#L925) · [第 45 条 · 决定审批主体](条文补录2201.lean#L935) · [第 46 条 · 阶段义务](条文补录501.lean#L886) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L515) · [第 48 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 49 条 · 何时开始施行](条文补录14202.lean#L857) |
| [重庆市开发区条例](原文/重庆市开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L356) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 加强工作](条文补录1701.lean#L805) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L318) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L1572) · [第 7 条 · 并列原则核对](条文补录1401.lean#L650) · [第 8 条 · 条件义务](条文补录402.lean#L808) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 10 条 · 条件许可行为](条文补录901.lean#L1208) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L222) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 13 条 · 义务](行为规范003.lean#L143) · [第 14 条 · 分项义务](条文补录302.lean#L366) · [第 15 条 · 明确事项核对](条文补录3001.lean#L337) · [第 16 条 · 依法许可事项核对](条文补录5501.lean#L180) · [第 17 条 · 支持事项](条文补录1501.lean#L1006) · [第 18 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 19 条 · 并列四项任务](条文补录1101.lean#L1781) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1794) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 22 条 · 义务](行为规范003.lean#L147) · [第 23 条 · 义务](行为规范003.lean#L151) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L1585) · [第 25 条 · 可选办理依据核对](条文补录6301.lean#L106) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L1598) · [第 27 条 · 并列四项任务](条文补录1101.lean#L1807) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 29 条 · 办理程度核对](条文补录2501.lean#L559) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L1611) · [第 31 条 · 加强工作](条文补录1701.lean#L818) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L1595) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 34 条 · 推动职责核对](条文补录2801.lean#L702) · [第 35 条 · 并列两项任务](条文补录1101.lean#L1820) · [第 36 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 38 条 · 并列四项任务](条文补录1102.lean#L13) · [第 39 条 · 并列四项任务](条文补录1102.lean#L26) · [第 40 条 · 许可条件与依据](条文补录2101.lean#L623) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 42 条 · 支持事项](条文补录1501.lean#L1020) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 44 条 · 并列四项任务](条文补录1102.lean#L39) · [第 45 条 · 并列两项任务](条文补录1102.lean#L52) · [第 46 条 · 支持事项](条文补录1501.lean#L1034) · [第 47 条 · 并列四项任务](条文补录1102.lean#L65) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 49 条 · 并列两项任务](条文补录1102.lean#L78) · [第 50 条 · 建立与健全事项](条文补录1601.lean#L1624) · [第 51 条 · 主语或事项与履行记录](条文补录10701.lean#L932) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L1637) · [第 53 条 · 处分对象与直接责任核对](条文补录8701.lean#L107) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 55 条 · 参照执行与事项核对](条文补录8501.lean#L333) · [第 56 条 · 何时开始施行](条文补录003.lean#L938) |
| [重庆市志愿服务条例](原文/重庆市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 地域和事项](条文补录302.lean#L389) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1650) · [第 6 条 · 直接负责事项](条文补录801.lean#L956) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 9 条 · 可选议事与提交程序](条文补录3101.lean#L600) · [第 10 条 · 阶段义务](条文补录501.lean#L899) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L268) · [第 12 条 · 分项义务](条文补录302.lean#L405) · [第 13 条 · 主体许可行为](条文补录901.lean#L1221) · [第 14 条 · 义务](行为规范003.lean#L158) · [第 15 条 · 分项义务](条文补录302.lean#L425) · [第 16 条 · 阶段义务](条文补录501.lean#L912) · [第 17 条 · 义务](行为规范003.lean#L162) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L636) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L582) · [第 20 条 · 两项禁止](条文补录601.lean#L1782) · [第 21 条 · 任一情形](条文补录003.lean#L951) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L385) · [第 23 条 · 当时履责分支核对](条文补录3701.lean#L852) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L1663) · [第 25 条 · 可选事项正反记录核对](条文补录9701.lean#L1152) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 27 条 · 许可条件与方式](条文补录2101.lean#L649) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L601) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 30 条 · 条件义务](条文补录402.lean#L821) · [第 31 条 · 明示并列义务同案核对](条文补录8801.lean#L43) · [第 32 条 · 义务](行为规范003.lean#L166) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L1676) · [第 34 条 · 义务](行为规范003.lean#L170) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L566) · [第 36 条 · 主体许可行为](条文补录901.lean#L1234) · [第 37 条 · 条件许可行为](条文补录901.lean#L1247) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L529) · [第 39 条 · 两条可选路径核对](条文补录5301.lean#L193) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L347) · [第 41 条 · 何时开始施行](条文补录14202.lean#L871) |
| [重庆市招标投标条例](原文/重庆市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 地域和事项](条文补录302.lean#L484) · [第 3 条 · 普遍禁止](条文补录701.lean#L1197) · [第 4 条 · 直接负责事项](条文补录801.lean#L1001) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L620) · [第 6 条 · 制度建立和完善分项核对](条文补录7201.lean#L386) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L401) · [第 8 条 · 义务](行为规范003.lean#L195) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L930) · [第 10 条 · 义务和义务分句分别核对](条文补录10301.lean#L268) · [第 11 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L947) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L230) · [第 13 条 · 条件义务](条文补录402.lean#L847) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L866) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L639) · [第 16 条 · 义务](行为规范003.lean#L199) · [第 17 条 · 禁止行为](条文补录003.lean#L1108) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L371) · [第 20 条 · 明确事项核对](条文补录3001.lean#L350) · [第 21 条 · 主体许可行为](条文补录901.lean#L1286) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L708) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L1808) · [第 25 条 · 签署事项核对](条文补录3001.lean#L363) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L543) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L1212) · [第 28 条 · 任一情形](条文补录003.lean#L1132) · [第 29 条 · 任一情形](条文补录003.lean#L1150) · [第 30 条 · 任一情形](条文补录003.lean#L1170) · [第 31 条 · 义务事项明示除外核对](条文补录8601.lean#L137) · [第 32 条 · 并列两项任务](条文补录1102.lean#L91) · [第 33 条 · 清单义务适用](条文补录2001.lean#L447) · [第 34 条 · 任一情形](条文补录003.lean#L1189) · [第 35 条 · 任一情形](条文补录003.lean#L1208) · [第 36 条 · 逐项权利核对](条文补录4301.lean#L284) · [第 37 条 · 分项义务](条文补录302.lean#L500) · [第 38 条 · 禁止行为](条文补录003.lean#L1225) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 40 条 · 两项义务分句核对](条文补录4901.lean#L131) · [第 41 条 · 适用语境与选择办理](条文补录13801.lean#L725) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L1232) · [第 43 条 · 条件义务](条文补录402.lean#L860) · [第 44 条 · 条件授权分支核对](条文补录3701.lean#L880) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L1004) · [第 46 条 · 列举前两项分别核对](条文补录6101.lean#L436) · [第 47 条 · 制度建立和完善分项核对](条文补录7201.lean#L416) · [第 48 条 · 日数余量](条文补录003.lean#L1248) · [第 49 条 · 日数余量](条文补录003.lean#L1263) · [第 50 条 · 依指定依据办理](条文补录1201.lean#L1547) · [第 51 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 52 条 · 数量下限](条文补录101.lean#L1760) · [第 53 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 54 条 · 前件合读与履行义务](条文补录15301.lean#L1667) · [第 55 条 · 履行方式限定核对](条文补录6201.lean#L186) · [第 56 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L113) · [第 57 条 · 义务和义务分句分别核对](条文补录10301.lean#L284) · [第 58 条 · 期限余量](数值规则.lean#L1182) · [第 59 条 · 指定事件之后的办理记录](条文补录13601.lean#L106) · [第 60 条 · 行动合法性核对](条文补录2501.lean#L585) · [第 61 条 · 主语或事项与履行记录](条文补录10701.lean#L1022) · [第 62 条 · 组织实施主体](条文补录2201.lean#L987) · [第 63 条 · 条件义务](条文补录402.lean#L873) · [第 64 条 · 清单禁止适用](条文补录2001.lean#L461) · [第 65 条 · 禁止行为](条文补录003.lean#L1277) · [第 66 条 · 条件权利行使](条文补录901.lean#L1299) · [第 67 条 · 任一情形](条文补录003.lean#L1298) · [第 68 条 · 任一情形](条文补录003.lean#L1317) · [第 69 条 · 配合办理义务核对](条文补录4401.lean#L76) · [第 70 条 · 义务](行为规范003.lean#L203) · [第 71 条 · 并列四项任务](条文补录1102.lean#L104) · [第 72 条 · 另有规定援引核对](条文补录8001.lean#L386) · [第 73 条 · 罚款区间](条文补录003.lean#L1335) · [第 74 条 · 罚款区间](条文补录003.lean#L1352) · [第 75 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 76 条 · 罚款区间](条文补录003.lean#L1365) · [第 77 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L28) · [第 78 条 · 罚款区间](条文补录003.lean#L1379) · [第 79 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 80 条 · 另有规定援引核对](条文补录8001.lean#L401) · [第 81 条 · 何时开始施行](条文补录003.lean#L1393) |
| [重庆市推进科技创新中心建设条例](原文/重庆市推进科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L426) · [第 2 条 · 地域和事项](条文补录302.lean#L522) · [第 3 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L29) · [第 4 条 · 义务](行为规范003.lean#L210) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L678) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L1685) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 9 条 · 义务](行为规范003.lean#L214) · [第 10 条 · 义务](行为规范003.lean#L218) · [第 11 条 · 义务](行为规范003.lean#L222) · [第 12 条 · 并列两项任务](条文补录1102.lean#L117) · [第 13 条 · 义务](行为规范003.lean#L226) · [第 14 条 · 义务](行为规范003.lean#L230) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L658) · [第 17 条 · 并列三项任务](条文补录1102.lean#L130) · [第 18 条 · 支持事项](条文补录1501.lean#L1202) · [第 19 条 · 支持事项](条文补录1501.lean#L1216) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L300) · [第 21 条 · 并列两项任务](条文补录1102.lean#L143) · [第 22 条 · 并列三项任务](条文补录1102.lean#L156) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L1703) · [第 25 条 · 何时开始施行](条文补录003.lean#L1406) |
| [重庆市教育督导条例](原文/重庆市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L162) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L418) · [第 4 条 · 职责分工事项](条文补录801.lean#L1016) · [第 5 条 · 主体许可行为](条文补录901.lean#L1312) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L335) · [第 8 条 · 分项义务](条文补录302.lean#L538) · [第 9 条 · 登记备案要求](条文补录2401.lean#L492) · [第 10 条 · 分项义务](条文补录302.lean#L561) · [第 11 条 · 条件义务](条文补录402.lean#L886) · [第 12 条 · 列举情形之一](条文补录302.lean#L580) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L1040) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L453) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L470) · [第 16 条 · 制定编制主体](条文补录2201.lean#L1000) · [第 17 条 · 逐项职权核对](条文补录4301.lean#L316) · [第 18 条 · 分项义务](条文补录302.lean#L602) · [第 19 条 · 数量下限](条文补录101.lean#L1771) · [第 20 条 · 两条可选路径核对](条文补录5301.lean#L207) · [第 21 条 · 义务](行为规范003.lean#L237) · [第 22 条 · 两条可选路径核对](条文补录5301.lean#L221) · [第 23 条 · 登记备案要求](条文补录2401.lean#L505) · [第 24 条 · 义务](行为规范003.lean#L241) · [第 25 条 · 分句条件义务](条文补录601.lean#L1821) · [第 26 条 · 日数余量](条文补录003.lean#L1419) · [第 27 条 · 日数余量](条文补录003.lean#L1435) · [第 28 条 · 期限余量](数值规则.lean#L1196) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 30 条 · 义务](行为规范003.lean#L245) · [第 31 条 · 可选行为记录](条文补录9901.lean#L278) · [第 32 条 · 义务](行为规范003.lean#L249) · [第 33 条 · 征求职责核对](条文补录2801.lean#L728) · [第 34 条 · 义务](行为规范003.lean#L253) · [第 35 条 · 报告报送要求](条文补录2401.lean#L518) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1066) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L557) · [第 38 条 · 及时办理](条文补录1201.lean#L1560) · [第 39 条 · 何时开始施行](条文补录003.lean#L1450) |
| [重庆市散居少数民族权益保障条例](原文/重庆市散居少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 3 条 · 禁止行为与对象同案核对](条文补录7601.lean#L812) · [第 4 条 · 义务](行为规范003.lean#L260) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L741) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L235) · [第 7 条 · 指定主体实际经办的核对](条文补录14820.lean#L61) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L581) · [第 9 条 · 义务](行为规范003.lean#L264) · [第 10 条 · 义务](行为规范003.lean#L268) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L202) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 15 条 · 转引依据与办理记录](条文补录13501.lean#L154) · [第 16 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L282) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L1058) · [第 18 条 · 各级职责](条文补录701.lean#L1210) · [第 19 条 · 办理场合与履行记录](条文补录10701.lean#L1076) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 21 条 · 义务](行为规范003.lean#L272) · [第 22 条 · 义务](行为规范003.lean#L276) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L477) · [第 24 条 · 单项禁止记录核对](条文补录10101.lean#L252) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L425) · [第 27 条 · 义务](行为规范003.lean#L280) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 30 条 · 分句条件义务](条文补录602.lean#L14) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L1573) · [第 32 条 · 单项禁止记录核对](条文补录10101.lean#L272) · [第 33 条 · 义务](行为规范003.lean#L284) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L696) · [第 35 条 · 罚款区间](数值规则.lean#L1211) · [第 36 条 · 罚款区间](条文补录003.lean#L1463) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 38 条 · 规定要求核对](条文补录1401.lean#L702) · [第 39 条 · 何时开始施行](条文补录14202.lean#L941) |
| [重庆市数字经济促进条例](原文/重庆市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1106) · [第 2 条 · 地域和事项](条文补录302.lean#L621) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 4 条 · 加强工作](条文补录1701.lean#L870) · [第 5 条 · 职责分工事项](条文补录801.lean#L1031) · [第 6 条 · 加强工作](条文补录1701.lean#L883) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L754) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L416) · [第 10 条 · 并列四项任务](条文补录1102.lean#L169) · [第 11 条 · 义务](行为规范003.lean#L291) · [第 12 条 · 并列三项任务](条文补录1102.lean#L182) · [第 13 条 · 并列两项任务](条文补录1102.lean#L195) · [第 14 条 · 义务](行为规范003.lean#L295) · [第 15 条 · 结合特定情况办理](条文补录1801.lean#L428) · [第 16 条 · 并列五项任务](条文补录1102.lean#L208) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 18 条 · 会同办理](条文补录1201.lean#L1586) · [第 19 条 · 会同办理](条文补录1201.lean#L1599) · [第 20 条 · 两项措施逐项核对](条文补录10401.lean#L677) · [第 21 条 · 并列两项任务](条文补录1102.lean#L221) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 23 条 · 义务](行为规范003.lean#L299) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 25 条 · 义务](行为规范003.lean#L303) · [第 26 条 · 并列五项任务](条文补录1102.lean#L234) · [第 27 条 · 推动职责核对](条文补录2801.lean#L767) · [第 28 条 · 并列三项任务](条文补录1102.lean#L247) · [第 29 条 · 义务](行为规范003.lean#L307) · [第 30 条 · 义务](行为规范003.lean#L311) · [第 31 条 · 义务](行为规范003.lean#L315) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 34 条 · 义务](行为规范003.lean#L319) · [第 35 条 · 义务](行为规范003.lean#L323) · [第 36 条 · 加强工作](条文补录1701.lean#L896) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L1252) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 40 条 · 并列五项任务](条文补录1102.lean#L260) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [第 42 条 · 并列两项任务](条文补录1102.lean#L273) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L1721) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 45 条 · 加强工作](条文补录1701.lean#L909) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L1094) · [第 47 条 · 并列三项任务](条文补录1102.lean#L286) · [第 48 条 · 会同办理](条文补录1201.lean#L1612) · [第 49 条 · 单类引用要求核对](条文补录5201.lean#L492) · [第 50 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 53 条 · 何时开始施行](条文补录003.lean#L1476) |
| [重庆市数据安全管理条例](原文/重庆市数据安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 地域和事项](条文补录302.lean#L638) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L221) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 5 条 · 直接负责事项](条文补录801.lean#L1046) · [第 6 条 · 加强工作](条文补录1701.lean#L922) · [第 7 条 · 直接负责事项](条文补录801.lean#L1061) · [第 8 条 · 明示办理主体与职责范围](条文补录27201.lean#L72) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L696) · [第 10 条 · 及时办理](条文补录1201.lean#L1625) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 12 条 · 分句条件义务](条文补录602.lean#L27) · [第 13 条 · 分句条件义务](条文补录602.lean#L40) · [第 14 条 · 制度运行与推行核对](条文补录15003.lean#L11) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 16 条 · 数量下限](条文补录101.lean#L1783) · [第 17 条 · 及时办理](条文补录1201.lean#L1638) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 19 条 · 禁止行为](条文补录003.lean#L1489) · [第 20 条 · 分项义务](条文补录302.lean#L654) · [第 21 条 · 期限余量](数值规则.lean#L1224) · [第 22 条 · 分句条件义务](条文补录602.lean#L53) · [第 23 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 25 条 · 条件义务](条文补录402.lean#L899) · [第 26 条 · 义务](行为规范003.lean#L330) · [第 27 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 29 条 · 条件义务](条文补录402.lean#L912) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 31 条 · 办理程度核对](条文补录2501.lean#L598) · [第 32 条 · 条件义务](条文补录402.lean#L925) · [第 33 条 · 分句条件义务](条文补录602.lean#L66) · [第 34 条 · 义务和禁令分句分别核对](条文补录15009.lean#L12) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L507) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L742) · [第 37 条 · 并列两项任务](条文补录1102.lean#L299) · [第 38 条 · 及时办理](条文补录1201.lean#L1651) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L1664) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L431) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L894) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 44 条 · 完整前件与适用依据分支](条文补录13201.lean#L283) · [第 45 条 · 何时开始施行](条文补录003.lean#L1506) |
| [重庆市旅游条例](原文/重庆市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 地域和事项](条文补录302.lean#L734) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L310) · [第 4 条 · 加强工作](条文补录1701.lean#L948) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L596) · [第 6 条 · 义务](行为规范003.lean#L337) · [第 7 条 · 两项义务分句核对](条文补录4901.lean#L148) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L165) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L715) · [第 10 条 · 并列两项任务](条文补录1102.lean#L377) · [第 11 条 · 及时办理](条文补录1201.lean#L1703) · [第 12 条 · 规定要求核对](条文补录1401.lean#L715) · [第 13 条 · 义务](行为规范003.lean#L341) · [第 14 条 · 并列三项任务](条文补录1102.lean#L390) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 16 条 · 主体许可行为](条文补录901.lean#L1338) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 20 条 · 编制文件](条文补录1601.lean#L1754) · [第 21 条 · 阶段义务](条文补录501.lean#L938) · [第 22 条 · 分句条件义务](条文补录602.lean#L79) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L732) · [第 24 条 · 征求职责核对](条文补录2801.lean#L793) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L325) · [第 27 条 · 义务](行为规范003.lean#L345) · [第 28 条 · 并列原则核对](条文补录1401.lean#L728) · [第 29 条 · 并列行动分别核对](条文补录6001.lean#L340) · [第 30 条 · 分句前提与独立行权核查](条文补录19701.lean#L62) · [第 31 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L30) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 33 条 · 分句条件义务](条文补录602.lean#L92) · [第 34 条 · 义务](行为规范003.lean#L349) · [第 35 条 · 禁止行为](条文补录003.lean#L1519) · [第 36 条 · 条件义务](条文补录402.lean#L951) · [第 37 条 · 分项义务](条文补录302.lean#L750) · [第 38 条 · 分句条件义务](条文补录602.lean#L105) · [第 39 条 · 条件义务](条文补录402.lean#L964) · [第 40 条 · 分项义务](条文补录302.lean#L771) · [第 41 条 · 条件义务](条文补录402.lean#L977) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L118) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 44 条 · 行动与明示依据核对](条文补录2501.lean#L611) · [第 45 条 · 义务](行为规范003.lean#L353) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 48 条 · 提前量](条文补录101.lean#L1798) · [第 49 条 · 分句条件禁止](条文补录602.lean#L131) · [第 50 条 · 条件禁止](条文补录402.lean#L990) · [第 51 条 · 禁止行为](条文补录003.lean#L1541) · [第 52 条 · 义务](行为规范003.lean#L357) · [第 53 条 · 直接负责事项](条文补录801.lean#L1091) · [第 54 条 · 职责分工事项](条文补录801.lean#L1106) · [第 55 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L86) · [第 56 条 · 分句条件义务](条文补录602.lean#L144) · [第 57 条 · 前件和对应事项之事前办理](条文补录19501.lean#L440) · [第 58 条 · 并列行为核对](条文补录2301.lean#L572) · [第 59 条 · 加强工作](条文补录1701.lean#L961) · [第 60 条 · 分句条件义务](条文补录602.lean#L157) · [第 61 条 · 立即办理](条文补录1201.lean#L1716) · [第 62 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 63 条 · 应为事项正反记录核对](条文补录9701.lean#L1312) · [第 64 条 · 职责分工事项](条文补录801.lean#L1121) · [第 65 条 · 工作日数余量](条文补录003.lean#L1561) · [第 66 条 · 两项义务分句核对](条文补录4901.lean#L182) · [第 67 条 · 制度运行与推行核对](条文补录7201.lean#L431) · [第 68 条 · 罚款区间](条文补录003.lean#L1575) · [第 69 条 · 罚款区间](条文补录003.lean#L1591) · [第 70 条 · 罚款区间](数值规则.lean#L1244) · [第 71 条 · 罚款区间](条文补录003.lean#L1604) · [第 72 条 · 罚款区间](条文补录003.lean#L1617) · [第 73 条 · 任一情形](条文补录003.lean#L1630) · [第 74 条 · 列举行为处分核对](条文补录3401.lean#L180) · [第 75 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L236) · [第 76 条 · 何时开始施行](条文补录14202.lean#L969) |
| [重庆市智能网联汽车发展促进条例](原文/重庆市智能网联汽车发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1151) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L317) · [第 3 条 · 并列原则核对](条文补录1401.lean#L741) · [第 4 条 · 义务](行为规范003.lean#L364) · [第 5 条 · 直接负责事项](条文补录801.lean#L1136) · [第 6 条 · 义务](行为规范003.lean#L368) · [第 7 条 · 义务](行为规范003.lean#L372) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L446) · [第 9 条 · 义务](行为规范003.lean#L376) · [第 10 条 · 并列五项任务](条文补录1102.lean#L403) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 12 条 · 并列三项任务](条文补录1102.lean#L416) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L734) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 15 条 · 推动职责核对](条文补录2801.lean#L806) · [第 16 条 · 条件义务](条文补录402.lean#L1003) · [第 17 条 · 义务](行为规范003.lean#L380) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 21 条 · 规定要求核对](条文补录1401.lean#L754) · [第 22 条 · 政策表述与资格](条文补录1901.lean#L1203) · [第 23 条 · 分句条件义务](条文补录602.lean#L170) · [第 24 条 · 义务](行为规范003.lean#L384) · [第 25 条 · 全部条件](条文补录003.lean#L1647) · [第 26 条 · 全部条件](条文补录003.lean#L1665) · [第 27 条 · 会同办理](条文补录1201.lean#L1729) · [第 28 条 · 单项禁止记录核对](条文补录10101.lean#L292) · [第 29 条 · 主体许可行为](条文补录901.lean#L1351) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L1767) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L759) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 33 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 34 条 · 义务](行为规范003.lean#L388) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 36 条 · 条件义务](条文补录402.lean#L1016) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L1742) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L1780) · [第 40 条 · 统筹职责核对](条文补录2801.lean#L819) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L1793) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 43 条 · 并列三项任务](条文补录1102.lean#L429) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 45 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 46 条 · 分项释义同一对象核对](条文补录9201.lean#L251) · [第 47 条 · 何时开始施行](条文补录003.lean#L1682) |
| [重庆市未成年人保护条例](原文/重庆市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405) | 66 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L131) · [第 2 条 · 单独分句中的履行义务](条文补录16401.lean#L443) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1793) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1806) · [第 6 条 · 分项义务](条文补录302.lean#L790) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L1332) · [第 10 条 · 先义务后禁止分句核对](条文补录4901.lean#L199) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 12 条 · 完整引文语境下的履行义务](条文补录17801.lean#L209) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L750) · [第 14 条 · 列举的两种以上主体身份](条文补录31801.lean#L52) · [第 15 条 · 办理程度核对](条文补录2501.lean#L637) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L876) · [第 18 条 · 义务](行为规范003.lean#L395) · [第 19 条 · 义务](行为规范003.lean#L399) · [第 20 条 · 义务](行为规范003.lean#L403) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L753) · [第 22 条 · 义务](行为规范003.lean#L407) · [第 23 条 · 义务与禁止](条文补录602.lean#L183) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 25 条 · 标准规范核对](条文补录1401.lean#L767) · [第 26 条 · 义务](行为规范003.lean#L411) · [第 27 条 · 义务](行为规范003.lean#L415) · [第 28 条 · 义务和义务分句分别核对](条文补录10301.lean#L300) · [第 29 条 · 条件义务](条文补录402.lean#L1029) · [第 30 条 · 义务](行为规范003.lean#L419) · [第 31 条 · 义务](行为规范003.lean#L423) · [第 32 条 · 标准规范核对](条文补录1401.lean#L780) · [第 33 条 · 义务限定核对·接收方](条文补录10001.lean#L348) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 35 条 · 普遍禁止](条文补录701.lean#L1236) · [第 36 条 · 条件义务](条文补录402.lean#L1042) · [第 37 条 · 分句条件义务](条文补录602.lean#L196) · [第 38 条 · 义务](行为规范003.lean#L427) · [第 39 条 · 并列禁止记录核对](条文补录10101.lean#L312) · [第 40 条 · 禁止](行为规范003.lean#L431) · [第 41 条 · 适用语境与禁止行为](条文补录13801.lean#L776) · [第 42 条 · 前件合读与履行义务](条文补录15302.lean#L11) · [第 43 条 · 条件义务](条文补录402.lean#L1055) · [第 44 条 · 条件义务](条文补录402.lean#L1068) · [第 45 条 · 条件义务](条文补录402.lean#L1081) · [第 46 条 · 年满周岁](条文补录101.lean#L1811) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 48 条 · 行动合法性核对](条文补录2501.lean#L650) · [第 49 条 · 义务](行为规范003.lean#L435) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 51 条 · 配合职责核对](条文补录2801.lean#L832) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 54 条 · 罚款区间](数值规则.lean#L1257) · [第 55 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L402) · [第 56 条 · 触发事实下的义务记录](条文补录12301.lean#L64) · [第 57 条 · 罚款区间](条文补录003.lean#L1695) · [第 58 条 · 罚款区间](条文补录003.lean#L1708) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1157) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 61 条 · 罚款区间](条文补录003.lean#L1724) · [第 62 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 64 条 · 处分对象与直接责任核对](条文补录8701.lean#L123) · [第 65 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L266) · [第 66 条 · 何时开始施行](条文补录14202.lean#L983) |
| [重庆市村民委员会选举办法](原文/重庆市村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1166) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 4 条 · 批准或同意等前提](条文补录501.lean#L951) · [第 5 条 · 会议承办候选逐项核对](条文补录6601.lean#L122) · [第 6 条 · 数量上限](条文补录101.lean#L1823) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 8 条 · 各级职责](条文补录701.lean#L1249) · [第 9 条 · 对字限定与同案行为核对](条文补录8101.lean#L251) · [第 10 条 · 本级或同级预算列入核对](条文补录12101.lean#L91) · [第 11 条 · 分项义务](条文补录302.lean#L815) · [第 12 条 · 普遍禁止](条文补录701.lean#L1262) · [第 13 条 · 可选办理方式](条文补录3101.lean#L614) · [第 14 条 · 条件义务](条文补录402.lean#L1094) · [第 15 条 · 分项义务](条文补录302.lean#L835) · [第 16 条 · 年满周岁](条文补录101.lean#L1835) · [第 17 条 · 直接禁止行为](条文补录14831.lean#L13) · [第 18 条 · 列举情形之一](条文补录302.lean#L864) · [第 19 条 · 日数余量](条文补录003.lean#L1738) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L216) · [第 21 条 · 分项义务](条文补录302.lean#L883) · [第 22 条 · 可选事项正反记录核对](条文补录9701.lean#L1352) · [第 23 条 · 日数余量](条文补录003.lean#L1752) · [第 24 条 · 义务](行为规范003.lean#L442) · [第 25 条 · 清单禁止适用](条文补录2001.lean#L475) · [第 26 条 · 清单义务适用](条文补录2001.lean#L489) · [第 27 条 · 同一记录可选事项核对](条文补录6701.lean#L891) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L1372) · [第 29 条 · 数量上限](条文补录101.lean#L1847) · [第 30 条 · 适用语境与履行义务](条文补录14832.lean#L45) · [第 31 条 · 过半数](条文补录101.lean#L1859) · [第 32 条 · 事项发生阶段核对](条文补录7001.lean#L161) · [第 33 条 · 日数余量](条文补录003.lean#L1767) · [第 34 条 · 当场办理](条文补录1201.lean#L1755) · [第 35 条 · 日数余量](条文补录003.lean#L1781) · [第 36 条 · 任一情形](条文补录003.lean#L1795) · [第 37 条 · 日数余量](条文补录003.lean#L1816) · [第 38 条 · 日数余量](条文补录003.lean#L1830) · [第 39 条 · 日数余量](条文补录003.lean#L1843) · [第 40 条 · 分句条件义务](条文补录602.lean#L209) · [第 41 条 · 比例下限](条文补录101.lean#L1875) · [第 42 条 · 日数余量](条文补录003.lean#L1856) · [第 43 条 · 义务](行为规范003.lean#L446) · [第 44 条 · 同案两步履行核对](条文补录6001.lean#L355) · [第 45 条 · 任一情形](条文补录003.lean#L1872) · [第 46 条 · 日数余量](条文补录003.lean#L1888) · [第 47 条 · 任一情形](条文补录003.lean#L1904) · [第 48 条 · 期限余量](数值规则.lean#L1270) · [第 49 条 · 日数余量](条文补录003.lean#L1921) · [第 50 条 · 日数余量](条文补录003.lean#L1938) · [第 51 条 · 按参照援引核对办理](条文补录9401.lean#L373) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L571) · [第 53 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L181) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 55 条 · 列明范围的单向归入](条文补录19401.lean#L114) · [第 56 条 · 按参照援引核对办理](条文补录9401.lean#L392) · [第 57 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 58 条 · 何时开始施行](条文补录003.lean#L1951) |
| [重庆市村镇规划建设管理条例](原文/重庆市村镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1196) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L334) · [第 3 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L47) · [第 4 条 · 会同办理](条文补录1201.lean#L1807) · [第 5 条 · 直接负责事项](条文补录801.lean#L1166) · [第 6 条 · 直接负责事项](条文补录801.lean#L1181) · [第 7 条 · 并列两项任务](条文补录1102.lean#L442) · [第 8 条 · 义务](行为规范003.lean#L484) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 10 条 · 规划方案核对](条文补录1401.lean#L832) · [第 11 条 · 阶段义务](条文补录501.lean#L977) · [第 12 条 · 组织实施主体](条文补录2201.lean#L1039) · [第 13 条 · 分句条件义务](条文补录602.lean#L222) · [第 14 条 · 阶段义务](条文补录501.lean#L990) · [第 15 条 · 规定要求核对](条文补录1401.lean#L845) · [第 16 条 · 义务](行为规范003.lean#L488) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 18 条 · 期限余量](数值规则.lean#L1300) · [第 19 条 · 工作日数余量](条文补录003.lean#L2016) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 21 条 · 并列原则核对](条文补录1401.lean#L858) · [第 22 条 · 对字限定与同案行为核对](条文补录8101.lean#L266) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 24 条 · 直接负责事项](条文补录801.lean#L1196) · [第 25 条 · 阶段义务](条文补录501.lean#L1003) · [第 26 条 · 条件义务](条文补录402.lean#L1146) · [第 27 条 · 完整引文语境下的选择办理](条文补录17801.lean#L227) · [第 28 条 · 义务](行为规范003.lean#L492) · [第 29 条 · 义务和禁令分句分别核对](条文补录10301.lean#L316) · [第 30 条 · 阶段义务](条文补录501.lean#L1016) · [第 31 条 · 义务](行为规范003.lean#L496) · [第 32 条 · 并列两项任务](条文补录1102.lean#L455) · [第 33 条 · 义务](行为规范003.lean#L500) · [第 34 条 · 义务](行为规范003.lean#L504) · [第 35 条 · 义务](行为规范003.lean#L508) · [第 36 条 · 义务](行为规范003.lean#L512) · [第 37 条 · 义务](行为规范003.lean#L516) · [第 38 条 · 直接负责事项](条文补录801.lean#L1211) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 40 条 · 义务](行为规范003.lean#L520) · [第 41 条 · 义务](行为规范003.lean#L524) · [第 42 条 · 条件下的两项禁止](条文补录602.lean#L235) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 44 条 · 禁止行为与对象同案核对](条文补录7601.lean#L956) · [第 45 条 · 义务](行为规范003.lean#L528) · [第 46 条 · 义务](行为规范003.lean#L532) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 48 条 · 任一情形](条文补录003.lean#L2036) · [第 49 条 · 罚款上限](条文补录101.lean#L1913) · [第 50 条 · 罚款上限](条文补录101.lean#L1927) · [第 51 条 · 处分对象及认定核对](条文补录13701.lean#L299) · [第 52 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 53 条 · 主语或事项与履行记录](条文补录10701.lean#L1131) · [第 54 条 · 何时开始施行](条文补录14202.lean#L1011) |
| [重庆市残疾人保障条例](原文/重庆市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a) | 52 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L148) · [第 2 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 3 条 · 直接负责事项](条文补录801.lean#L1226) · [第 4 条 · 并列义务](条文补录402.lean#L1237) · [第 5 条 · 比例下限](条文补录101.lean#L1998) · [第 6 条 · 并列义务](条文补录402.lean#L1250) · [第 7 条 · 邀请职责核对](条文补录2801.lean#L858) · [第 8 条 · 建立与健全事项](条文补录1602.lean#L77) · [第 9 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 10 条 · 义务](行为规范003.lean#L565) · [第 11 条 · 建立与健全事项](条文补录1602.lean#L90) · [第 12 条 · 加强工作](条文补录1701.lean#L1013) · [第 13 条 · 义务](行为规范003.lean#L569) · [第 14 条 · 纳入或列入事项](条文补录1602.lean#L103) · [第 15 条 · 纳入或列入事项](条文补录1602.lean#L116) · [第 16 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L988) · [第 18 条 · 纳入或列入事项](条文补录1602.lean#L129) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L532) · [第 20 条 · 义务](行为规范003.lean#L573) · [第 21 条 · 并列行为核对](条文补录2301.lean#L614) · [第 22 条 · 纳入或列入事项](条文补录1602.lean#L142) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L101) · [第 24 条 · 并列行为核对](条文补录2301.lean#L628) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L1167) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1015) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L1004) · [第 29 条 · 并列两项任务](条文补录1102.lean#L546) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 31 条 · 加强工作](条文补录1701.lean#L1026) · [第 32 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L326) · [第 34 条 · 纳入或列入事项](条文补录1602.lean#L155) · [第 35 条 · 两项措施逐项核对](条文补录10401.lean#L791) · [第 36 条 · 两类引用要求核对](条文补录5201.lean#L552) · [第 37 条 · 职责分工事项](条文补录801.lean#L1241) · [第 38 条 · 并列行为核对](条文补录2301.lean#L642) · [第 39 条 · 同句分段核对义务与义务](条文补录13001.lean#L102) · [第 40 条 · 及时办理](条文补录1202.lean#L65) · [第 41 条 · 义务](行为规范003.lean#L577) · [第 42 条 · 义务](行为规范003.lean#L581) · [第 43 条 · 规定要求核对](条文补录1401.lean#L910) · [第 44 条 · 日数余量](条文补录003.lean#L2214) · [第 45 条 · 列举行为处分核对](条文补录3401.lean#L208) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L878) · [第 47 条 · 罚款区间](条文补录003.lean#L2228) · [第 48 条 · 罚款区间](数值规则.lean#L1360) · [第 49 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L335) · [第 50 条 · 单类引用要求核对](条文补录5201.lean#L567) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L895) · [第 52 条 · 何时开始施行](条文补录14202.lean#L1095) |
| [重庆市殡葬管理条例](原文/重庆市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1256) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L237) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 4 条 · 直接负责事项](条文补录801.lean#L1256) · [第 5 条 · 办理程度核对](条文补录2501.lean#L702) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 7 条 · 事后授权分支核对](条文补录3701.lean#L908) · [第 8 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 9 条 · 条件义务](条文补录402.lean#L1263) · [第 10 条 · 数量上限](条文补录101.lean#L2014) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 15 条 · 普遍禁止](条文补录701.lean#L1314) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 17 条 · 加强工作](条文补录1701.lean#L1039) · [第 18 条 · 制定编制主体](条文补录2201.lean#L1065) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L709) · [第 21 条 · 数量上限](条文补录101.lean#L2026) · [第 22 条 · 义务](行为规范003.lean#L588) · [第 23 条 · 限期指令核对](条文补录2601.lean#L236) · [第 24 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L436) · [第 25 条 · 罚款区间](数值规则.lean#L1373) · [第 26 条 · 罚款区间](条文补录003.lean#L2242) · [第 27 条 · 倍数罚款](条文补录101.lean#L2037) · [第 28 条 · 罚款区间](条文补录003.lean#L2257) · [第 29 条 · 倍数罚款](条文补录101.lean#L2051) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 33 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 34 条 · 条件许可行为](条文补录14207.lean#L12) |
| [重庆市民营经济促进条例](原文/重庆市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1286) · [第 2 条 · 地域和事项](条文补录302.lean#L998) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 5 条 · 加强工作](条文补录1701.lean#L1052) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L59) · [第 7 条 · 义务](行为规范003.lean#L653) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L671) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 12 条 · 会同办理](条文补录1202.lean#L78) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L810) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L461) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L929) · [第 16 条 · 支持事项](条文补录1501.lean#L1426) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 18 条 · 义务](行为规范003.lean#L657) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L1036) · [第 21 条 · 条件禁止](条文补录402.lean#L1276) · [第 22 条 · 并列四项任务](条文补录1102.lean#L572) · [第 23 条 · 按项核对列明工作](条文补录9301.lean#L726) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L829) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L848) · [第 26 条 · 政策表述与资格](条文补录1901.lean#L1399) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1413) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 29 条 · 建立与健全事项](条文补录1602.lean#L207) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 31 条 · 制度建设动作核对](条文补录7201.lean#L476) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 33 条 · 并列两项任务](条文补录1102.lean#L585) · [第 34 条 · 完整前件与适用依据分支](条文补录13201.lean#L351) · [第 35 条 · 义务](行为规范003.lean#L661) · [第 36 条 · 并列两项任务](条文补录1102.lean#L598) · [第 37 条 · 义务](行为规范003.lean#L665) · [第 38 条 · 支持事项](条文补录1501.lean#L1440) · [第 39 条 · 加强工作](条文补录1701.lean#L1065) · [第 40 条 · 健全或完善事项](条文补录1602.lean#L220) · [第 41 条 · 事后履责分支核对](条文补录3701.lean#L936) · [第 42 条 · 适用语境与履行义务](条文补录14832.lean#L62) · [第 43 条 · 建立与健全事项](条文补录1602.lean#L233) · [第 44 条 · 义务](行为规范003.lean#L669) · [第 45 条 · 会同办理](条文补录1202.lean#L91) · [第 46 条 · 条件许可行为](条文补录901.lean#L1403) · [第 47 条 · 义务](行为规范003.lean#L673) · [第 48 条 · 并列三项任务](条文补录1102.lean#L611) · [第 49 条 · 分项禁止](条文补录302.lean#L1015) · [第 50 条 · 分项禁止](条文补录302.lean#L1037) · [第 51 条 · 并列义务](条文补录402.lean#L1289) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 53 条 · 义务](行为规范003.lean#L677) · [第 54 条 · 条件义务](条文补录402.lean#L1302) · [第 55 条 · 分句条件义务](条文补录602.lean#L352) · [第 56 条 · 并列行为核对](条文补录2301.lean#L670) · [第 57 条 · 另有规定例外核对](条文补录8001.lean#L476) · [第 58 条 · 义务与禁止](条文补录602.lean#L365) · [第 59 条 · 履行时间限定核对](条文补录6201.lean#L234) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1352) · [第 61 条 · 何时开始施行](条文补录003.lean#L2336) |
| [重庆市气象条例](原文/重庆市气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a) | 24 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 4 条 · 义务](行为规范003.lean#L684) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L504) · [第 6 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 7 条 · 办理管理主体](条文补录2201.lean#L1078) · [第 8 条 · 依指定依据办理](条文补录1202.lean#L104) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 10 条 · 并列两项任务](条文补录1102.lean#L624) · [第 11 条 · 并列行为核对](条文补录2301.lean#L684) · [第 12 条 · 及时办理](条文补录1202.lean#L117) · [第 13 条 · 义务](行为规范003.lean#L688) · [第 14 条 · 义务](行为规范003.lean#L692) · [第 15 条 · 义务](行为规范003.lean#L696) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L140) · [第 17 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 19 条 · 标准规范核对](条文补录1401.lean#L962) · [第 20 条 · 罚款区间](数值规则.lean#L1413) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L1378) · [第 23 条 · 条件许可行为](条文补录901.lean#L1416) · [第 24 条 · 何时开始施行](条文补录14202.lean#L1137) |
| [重庆市气象灾害防御条例](原文/重庆市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d) | 44 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L487) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L1340) · [第 5 条 · 直接负责事项](条文补录801.lean#L1271) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L452) · [第 7 条 · 义务](行为规范003.lean#L703) · [第 8 条 · 义务](行为规范003.lean#L707) · [第 9 条 · 清单义务适用](条文补录2001.lean#L503) · [第 10 条 · 清单义务适用](条文补录2001.lean#L517) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 12 条 · 普遍禁止](条文补录701.lean#L1353) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L1035) · [第 14 条 · 义务](行为规范003.lean#L711) · [第 15 条 · 及时办理](条文补录1202.lean#L130) · [第 16 条 · 健全或完善事项](条文补录1602.lean#L246) · [第 17 条 · 阶段义务](条文补录501.lean#L1081) · [第 18 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 20 条 · 建立与健全事项](条文补录1602.lean#L259) · [第 21 条 · 条件义务](条文补录402.lean#L1315) · [第 22 条 · 各级职责](条文补录701.lean#L1366) · [第 23 条 · 义务](行为规范003.lean#L715) · [第 24 条 · 决定审批主体](条文补录2201.lean#L1091) · [第 25 条 · 加强工作](条文补录1701.lean#L1078) · [第 26 条 · 义务](行为规范003.lean#L719) · [第 27 条 · 义务](行为规范003.lean#L723) · [第 28 条 · 义务](行为规范003.lean#L727) · [第 29 条 · 义务](行为规范003.lean#L731) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L191) · [第 31 条 · 义务](行为规范003.lean#L735) · [第 32 条 · 义务](行为规范003.lean#L739) · [第 33 条 · 义务](行为规范003.lean#L743) · [第 34 条 · 逐项履行核对](条文补录4301.lean#L332) · [第 35 条 · 村居委员会职责](条文补录701.lean#L1379) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 37 条 · 义务](行为规范003.lean#L747) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1468) · [第 40 条 · 罚款区间](条文补录003.lean#L2349) · [第 41 条 · 罚款区间](数值规则.lean#L1431) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L599) · [第 44 条 · 何时开始施行](条文补录003.lean#L2364) |
| [重庆市水上交通安全管理条例](原文/重庆市水上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1301) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L375) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 分项义务](条文补录302.lean#L1058) · [第 5 条 · 直接负责事项](条文补录801.lean#L1286) · [第 6 条 · 加强工作](条文补录1701.lean#L1091) · [第 7 条 · 加强工作](条文补录1701.lean#L1104) · [第 8 条 · 依指定依据办理](条文补录1202.lean#L143) · [第 9 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L1049) · [第 10 条 · 义务](行为规范003.lean#L754) · [第 11 条 · 条件下的两项义务](条文补录602.lean#L378) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L741) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L449) · [第 14 条 · 义务](行为规范003.lean#L758) · [第 15 条 · 禁止行为](条文补录003.lean#L2377) · [第 16 条 · 并列行为核对](条文补录2301.lean#L698) · [第 17 条 · 清单义务适用](条文补录2001.lean#L531) · [第 18 条 · 条件义务](条文补录402.lean#L1328) · [第 19 条 · 报告报送要求](条文补录2401.lean#L570) · [第 20 条 · 登记备案要求](条文补录2401.lean#L583) · [第 21 条 · 规定要求核对](条文补录1401.lean#L975) · [第 22 条 · 并列分句核对义务与禁止](条文补录16501.lean#L48) · [第 23 条 · 义务](行为规范003.lean#L762) · [第 24 条 · 前件合读与禁止行为](条文补录15302.lean#L209) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L1051) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 27 条 · 条件许可行为](条文补录901.lean#L1429) · [第 28 条 · 义务](行为规范003.lean#L766) · [第 29 条 · 直接负责事项](条文补录801.lean#L1301) · [第 30 条 · 并列义务](条文补录402.lean#L1341) · [第 31 条 · 明示途径核对](条文补录2701.lean#L558) · [第 32 条 · 前件合读与禁止行为](条文补录15302.lean#L245) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 34 条 · 日数余量](条文补录003.lean#L2396) · [第 35 条 · 日数余量](条文补录003.lean#L2410) · [第 36 条 · 分句条件义务](条文补录602.lean#L391) · [第 37 条 · 依法办理主体核对](条文补录5501.lean#L194) · [第 38 条 · 罚款区间](条文补录003.lean#L2423) · [第 39 条 · 罚款区间](条文补录003.lean#L2443) · [第 40 条 · 罚款区间](数值规则.lean#L1446) · [第 41 条 · 罚款区间](条文补录003.lean#L2458) · [第 42 条 · 罚款区间](条文补录003.lean#L2471) · [第 43 条 · 罚款区间](条文补录003.lean#L2486) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L946) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1404) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1417) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L317) · [第 48 条 · 分项释义同一对象核对](条文补录9201.lean#L281) · [第 49 条 · 何时开始施行](条文补录14202.lean#L1151) |
| [重庆市水域治安管理条例](原文/重庆市水域治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157) | 43 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L155) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L504) · [第 3 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 4 条 · 明示主体的整句履行义务](条文补录15008.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L1316) · [第 6 条 · 义务](行为规范003.lean#L773) · [第 7 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 8 条 · 加强工作](条文补录1701.lean#L1117) · [第 9 条 · 义务](行为规范003.lean#L777) · [第 10 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L84) · [第 11 条 · 义务](行为规范003.lean#L781) · [第 12 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L130) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 14 条 · 首项核对办理要求](条文补录17501.lean#L285) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L1392) · [第 16 条 · 并列四项任务](条文补录1102.lean#L637) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 18 条 · 建立或设立事项](条文补录1602.lean#L272) · [第 19 条 · 义务](行为规范003.lean#L785) · [第 20 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L827) · [第 22 条 · 及时办理](条文补录1202.lean#L156) · [第 23 条 · 提前量](条文补录101.lean#L2065) · [第 24 条 · 职责分工事项](条文补录801.lean#L1331) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [第 26 条 · 及时办理](条文补录1202.lean#L169) · [第 27 条 · 完整引文语境下的履行义务](条文补录17801.lean#L245) · [第 28 条 · 任一情形](条文补录003.lean#L2499) · [第 29 条 · 阶段义务](条文补录501.lean#L1094) · [第 30 条 · 列举情形之一](条文补录302.lean#L1080) · [第 31 条 · 前件合读与选择办理](条文补录15302.lean#L299) · [第 32 条 · 禁止行为](条文补录003.lean#L2517) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L404) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1430) · [第 35 条 · 罚款区间](条文补录003.lean#L2537) · [第 36 条 · 罚款区间](条文补录003.lean#L2551) · [第 37 条 · 罚款区间](数值规则.lean#L1459) · [第 38 条 · 罚款区间](条文补录003.lean#L2565) · [第 39 条 · 罚款区间](条文补录003.lean#L2579) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1443) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L963) · [第 43 条 · 何时开始施行](条文补录14401.lean#L84) |
| [重庆市水文条例](原文/重庆市水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L389) · [第 3 条 · 纳入或列入事项](条文补录1602.lean#L285) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L1432) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L521) · [第 6 条 · 职责分工事项](条文补录801.lean#L1346) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L571) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L1067) · [第 11 条 · 决定审批主体](条文补录2201.lean#L1104) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1052) · [第 13 条 · 依指定依据办理](条文补录1202.lean#L182) · [第 14 条 · 分项义务](条文补录302.lean#L1101) · [第 15 条 · 义务](行为规范003.lean#L792) · [第 16 条 · 批准或同意等前提](条文补录501.lean#L1107) · [第 17 条 · 义务](行为规范003.lean#L796) · [第 18 条 · 并列两项任务](条文补录1102.lean#L650) · [第 19 条 · 条件义务](条文补录402.lean#L1354) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 21 条 · 及时办理](条文补录1202.lean#L195) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L627) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L538) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L844) · [第 25 条 · 义务](行为规范003.lean#L800) · [第 26 条 · 条件义务](条文补录402.lean#L1367) · [第 27 条 · 分句条件禁止](条文补录602.lean#L417) · [第 28 条 · 两项禁止](条文补录602.lean#L430) · [第 29 条 · 分句条件禁止](条文补录602.lean#L443) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1066) · [第 31 条 · 首项核对明列禁止](条文补录17501.lean#L306) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 33 条 · 阶段义务](条文补录501.lean#L1120) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L124) · [第 35 条 · 罚款区间](数值规则.lean#L1472) · [第 36 条 · 罚款区间](条文补录003.lean#L2595) · [第 37 条 · 罚款区间](条文补录003.lean#L2608) · [第 38 条 · 单独分句中的选择办理](条文补录16401.lean#L479) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L686) · [第 40 条 · 何时开始施行](条文补录14202.lean#L1165) |
| [重庆市水污染防治条例](原文/重庆市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1316) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L267) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L298) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L491) · [第 7 条 · 并列两项任务](条文补录1102.lean#L663) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L861) · [第 9 条 · 义务](行为规范003.lean#L807) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 11 条 · 制定编制主体](条文补录2201.lean#L1117) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L714) · [第 13 条 · 义务](行为规范003.lean#L811) · [第 14 条 · 明示途径核对](条文补录2701.lean#L584) · [第 15 条 · 符合要求核对](条文补录3801.lean#L208) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 17 条 · 义务](行为规范003.lean#L815) · [第 18 条 · 义务](行为规范003.lean#L819) · [第 19 条 · 制度建设动作核对](条文补录7201.lean#L506) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L370) · [第 21 条 · 义务](行为规范003.lean#L823) · [第 22 条 · 会同办理](条文补录1202.lean#L208) · [第 23 条 · 条件下的两项义务](条文补录602.lean#L456) · [第 24 条 · 并列两项任务](条文补录1102.lean#L676) · [第 25 条 · 依指定依据办理](条文补录1202.lean#L221) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L317) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 29 条 · 条件义务](条文补录402.lean#L1380) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1482) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 32 条 · 标准规范核对](条文补录1401.lean#L988) · [第 33 条 · 并列行为核对](条文补录2301.lean#L712) · [第 34 条 · 并列两项任务](条文补录1102.lean#L689) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 36 条 · 前件合读与履行义务](条文补录15302.lean#L335) · [第 37 条 · 立即办理](条文补录1202.lean#L234) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1521) · [第 39 条 · 履行方式限定核对](条文补录6201.lean#L250) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L878) · [第 41 条 · 并列三项任务](条文补录1102.lean#L702) · [第 42 条 · 按项核对明列禁止](条文补录9301.lean#L743) · [第 43 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L353) · [第 45 条 · 根据实际情况办理](条文补录1801.lean#L571) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L1534) · [第 49 条 · 标准规范核对](条文补录1401.lean#L1001) · [第 50 条 · 单类引用要求核对](条文补录5201.lean#L642) · [第 51 条 · 乡镇和街道职责](条文补录701.lean#L1405) · [第 52 条 · 禁止行为](条文补录003.lean#L2621) · [第 53 条 · 分项禁止](条文补录302.lean#L1120) · [第 54 条 · 分项禁止](条文补录302.lean#L1142) · [第 55 条 · 及时办理](条文补录1202.lean#L247) · [第 56 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 57 条 · 义务](行为规范003.lean#L827) · [第 58 条 · 条件履责分支核对](条文补录3701.lean#L950) · [第 59 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L79) · [第 60 条 · 罚款区间](条文补录003.lean#L2638) · [第 61 条 · 罚款区间](条文补录004.lean#L14) · [第 62 条 · 罚款区间](条文补录004.lean#L31) · [第 63 条 · 罚款区间](条文补录004.lean#L49) · [第 64 条 · 罚款区间](条文补录004.lean#L62) · [第 65 条 · 任一情形](条文补录004.lean#L78) · [第 66 条 · 罚款区间](数值规则.lean#L1485) · [第 67 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 68 条 · 条件许可行为](条文补录901.lean#L1442) · [第 69 条 · 按引导语核对前两项的归属](条文补录16301.lean#L980) · [第 70 条 · 何时开始施行](条文补录14202.lean#L1179) |
| [重庆市水资源管理条例](原文/重庆市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1331) · [第 2 条 · 地域和事项](条文补录302.lean#L1161) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L1418) · [第 4 条 · 直接负责事项](条文补录801.lean#L1361) · [第 5 条 · 各级职责](条文补录701.lean#L1431) · [第 6 条 · 义务限定核对·依据或标准](条文补录10001.lean#L390) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L385) · [第 8 条 · 规划方案核对](条文补录1401.lean#L1014) · [第 9 条 · 义务](行为规范003.lean#L834) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L1068) · [第 11 条 · 明示途径核对](条文补录2701.lean#L597) · [第 12 条 · 并列四项任务](条文补录1102.lean#L715) · [第 13 条 · 并列义务](条文补录402.lean#L1393) · [第 14 条 · 公示公开要求](条文补录2401.lean#L596) · [第 15 条 · 条件下的两项禁止](条文补录602.lean#L469) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L521) · [第 17 条 · 会同办理](条文补录1202.lean#L260) · [第 18 条 · 禁止行为](条文补录004.lean#L97) · [第 19 条 · 并列五项任务](条文补录1102.lean#L728) · [第 20 条 · 义务](行为规范003.lean#L838) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1547) · [第 22 条 · 当时履责分支核对](条文补录3701.lean#L964) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1560) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L1084) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L597) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L1100) · [第 27 条 · 义务](行为规范003.lean#L842) · [第 28 条 · 依指定依据办理](条文补录1202.lean#L273) · [第 29 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L1116) · [第 30 条 · 制定编制主体](条文补录2201.lean#L1130) · [第 31 条 · 主体许可行为](条文补录901.lean#L1455) · [第 32 条 · 报告报送要求](条文补录2401.lean#L609) · [第 33 条 · 建立或设立事项](条文补录1602.lean#L311) · [第 34 条 · 义务](行为规范003.lean#L846) · [第 35 条 · 并列两项任务](条文补录1102.lean#L741) · [第 36 条 · 条件义务](条文补录402.lean#L1406) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L610) · [第 38 条 · 首项核对列明范围](条文补录17501.lean#L327) · [第 39 条 · 罚款区间](条文补录004.lean#L116) · [第 40 条 · 罚款区间](数值规则.lean#L1498) · [第 41 条 · 责令事项及前提核对](条文补录13701.lean#L335) · [第 42 条 · 罚款区间](条文补录004.lean#L129) · [第 43 条 · 倍数罚款](条文补录101.lean#L2078) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 45 条 · 何时开始施行](条文补录14202.lean#L1193) |
| [重庆市水路运输管理条例](原文/重庆市水路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L480) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L403) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L871) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L1444) · [第 5 条 · 义务](行为规范003.lean#L853) · [第 6 条 · 义务](行为规范003.lean#L857) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L371) · [第 8 条 · 加强工作](条文补录1701.lean#L1130) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L867) · [第 10 条 · 义务](行为规范003.lean#L861) · [第 11 条 · 义务](行为规范003.lean#L865) · [第 12 条 · 并列四项任务](条文补录1102.lean#L754) · [第 13 条 · 规定要求核对](条文补录1401.lean#L1027) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1573) · [第 15 条 · 建立与健全事项](条文补录1602.lean#L324) · [第 16 条 · 及时办理](条文补录1202.lean#L286) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L754) · [第 18 条 · 工作日数余量](条文补录004.lean#L144) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1586) · [第 20 条 · 期限余量](数值规则.lean#L1513) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L610) · [第 22 条 · 义务](行为规范003.lean#L869) · [第 23 条 · 日数余量](条文补录004.lean#L158) · [第 24 条 · 义务](行为规范003.lean#L873) · [第 25 条 · 义务](行为规范003.lean#L877) · [第 26 条 · 义务](行为规范003.lean#L881) · [第 27 条 · 义务](行为规范003.lean#L885) · [第 28 条 · 禁止行为](条文补录004.lean#L172) · [第 29 条 · 主体许可行为](条文补录901.lean#L1468) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L727) · [第 31 条 · 义务与禁止](条文补录602.lean#L482) · [第 32 条 · 条件义务](条文补录402.lean#L1419) · [第 33 条 · 条件义务](条文补录402.lean#L1432) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L895) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L997) · [第 36 条 · 分项义务](条文补录302.lean#L1178) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1496) · [第 38 条 · 但书及除外情形与一般规则](条文补录23301.lean#L40) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L491) · [第 40 条 · 罚款区间](条文补录004.lean#L189) · [第 41 条 · 罚款区间](条文补录004.lean#L202) · [第 42 条 · 罚款区间](条文补录004.lean#L215) · [第 43 条 · 罚款区间](条文补录004.lean#L228) · [第 44 条 · 何时开始施行](条文补录004.lean#L241) |
| [重庆市河长制条例](原文/重庆市河长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L498) · [第 2 条 · 地域和事项](条文补录302.lean#L1221) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 5 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 6 条 · 义务](行为规范003.lean#L903) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1511) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L657) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L486) · [第 11 条 · 所据情况和办理记录](条文补录14804.lean#L12) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L1083) · [第 13 条 · 数量下限](条文补录101.lean#L2092) · [第 14 条 · 数量下限](条文补录101.lean#L2109) · [第 15 条 · 逐项分工核对](条文补录4301.lean#L348) · [第 16 条 · 逐项分工核对](条文补录4301.lean#L364) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L555) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L701) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L912) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L623) · [第 21 条 · 可选办理方式](条文补录3101.lean#L670) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L636) · [第 23 条 · 条件义务](条文补录402.lean#L1458) · [第 24 条 · 建立或设立事项](条文补录1602.lean#L350) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L1099) · [第 26 条 · 义务](行为规范003.lean#L907) · [第 27 条 · 分句条件义务](条文补录602.lean#L534) · [第 28 条 · 建立或设立事项](条文补录1602.lean#L363) · [第 29 条 · 并列三项任务](条文补录1102.lean#L780) · [第 30 条 · 纳入或列入事项](条文补录1602.lean#L376) · [第 31 条 · 建立与健全事项](条文补录1602.lean#L389) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L613) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L627) · [第 34 条 · 明示办理依据和办理记录](条文补录10901.lean#L386) · [第 35 条 · 何时开始施行](条文补录004.lean#L312) |
| [重庆市法律援助条例](原文/重庆市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1346) · [第 2 条 · 地域和事项](条文补录302.lean#L1237) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L1470) · [第 4 条 · 职责分工事项](条文补录801.lean#L1391) · [第 5 条 · 分项义务](条文补录302.lean#L1253) · [第 6 条 · 办理程度核对](条文补录2501.lean#L780) · [第 7 条 · 支持事项](条文补录1501.lean#L1524) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L249) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L672) · [第 10 条 · 条件许可行为](条文补录901.lean#L1481) · [第 11 条 · 任一情形](条文补录004.lean#L325) · [第 12 条 · 条件下的两项义务](条文补录602.lean#L547) · [第 13 条 · 义务事项明示除外核对](条文补录8601.lean#L155) · [第 14 条 · 期限余量](数值规则.lean#L1540) · [第 15 条 · 义务](行为规范003.lean#L914) · [第 16 条 · 条件义务](条文补录402.lean#L1471) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L740) · [第 18 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L155) · [第 19 条 · 何时开始施行](条文补录004.lean#L347) |
| [重庆市测绘地理信息条例](原文/重庆市测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480) | 60 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地域和事项](条文补录302.lean#L1274) · [第 3 条 · 加强工作](条文补录1701.lean#L1156) · [第 4 条 · 直接负责事项](条文补录801.lean#L1406) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 7 条 · 义务](行为规范003.lean#L921) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L560) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L572) · [第 10 条 · 并列三项任务](条文补录1102.lean#L793) · [第 11 条 · 办理管理主体](条文补录2201.lean#L1169) · [第 12 条 · 条件义务](条文补录402.lean#L1484) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1612) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L250) · [第 15 条 · 条件义务](条文补录402.lean#L1497) · [第 16 条 · 明示办理依据和办理记录](条文补录10901.lean#L403) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1083) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1100) · [第 19 条 · 数量上限](条文补录101.lean#L2127) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L265) · [第 21 条 · 并列义务](条文补录402.lean#L1510) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L929) · [第 23 条 · 建立与健全事项](条文补录1602.lean#L402) · [第 24 条 · 标准规范核对](条文补录1401.lean#L1053) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L687) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L702) · [第 27 条 · 阶段义务](条文补录501.lean#L1146) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L1132) · [第 29 条 · 条件禁止](条文补录402.lean#L1523) · [第 30 条 · 条件义务](条文补录402.lean#L1536) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L684) · [第 32 条 · 分句条件义务](条文补录602.lean#L573) · [第 33 条 · 义务](行为规范003.lean#L925) · [第 34 条 · 义务](行为规范003.lean#L929) · [第 35 条 · 征求职责核对](条文补录2801.lean#L884) · [第 36 条 · 明确要求的前件与履行记录](条文补录17201.lean#L158) · [第 37 条 · 义务](行为规范003.lean#L933) · [第 38 条 · 义务](行为规范003.lean#L937) · [第 39 条 · 分工和事项分别核对](条文补录6801.lean#L280) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L1625) · [第 41 条 · 报批后单项程序核对](条文补录4501.lean#L129) · [第 42 条 · 条件义务](条文补录402.lean#L1549) · [第 43 条 · 义务](行为规范003.lean#L941) · [第 44 条 · 直接负责事项](条文补录801.lean#L1421) · [第 45 条 · 义务](行为规范003.lean#L945) · [第 46 条 · 支持职责核对](条文补录2801.lean#L897) · [第 47 条 · 主体权利行使](条文补录901.lean#L1494) · [第 48 条 · 义务](行为规范003.lean#L949) · [第 49 条 · 义务](行为规范003.lean#L953) · [第 50 条 · 义务](行为规范003.lean#L957) · [第 51 条 · 义务](行为规范003.lean#L961) · [第 52 条 · 义务](行为规范003.lean#L965) · [第 53 条 · 履职行为处分核对](条文补录3401.lean#L222) · [第 54 条 · 罚款区间](条文补录004.lean#L360) · [第 55 条 · 限期指令核对](条文补录2601.lean#L264) · [第 56 条 · 罚款区间](数值规则.lean#L1553) · [第 57 条 · 倍数罚款](条文补录101.lean#L2139) · [第 58 条 · 倍数罚款](条文补录101.lean#L2154) · [第 59 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 60 条 · 何时开始施行](条文补录14202.lean#L1221) |
| [重庆市涉案财物价格认定条例](原文/重庆市涉案财物价格认定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L66) · [第 3 条 · 地域和事项](条文补录302.lean#L1430) · [第 4 条 · 直接负责事项](条文补录801.lean#L1451) · [第 5 条 · 并列原则核对](条文补录1401.lean#L1105) · [第 6 条 · 直接负责事项](条文补录801.lean#L1466) · [第 7 条 · 禁止行为](条文补录004.lean#L557) · [第 8 条 · 禁止行为](条文补录004.lean#L577) · [第 9 条 · 列举情形之一](条文补录302.lean#L1446) · [第 10 条 · 前件与履行记录](条文补录10701.lean#L1221) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L760) · [第 12 条 · 清单义务适用](条文补录2001.lean#L559) · [第 13 条 · 期限余量](数值规则.lean#L1594) · [第 14 条 · 任一情形](条文补录004.lean#L595) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L638) · [第 16 条 · 条件义务](条文补录402.lean#L1640) · [第 17 条 · 可选申请及提议](条文补录3101.lean#L698) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 19 条 · 分句条件义务](条文补录602.lean#L651) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L777) · [第 21 条 · 分句条件义务](条文补录602.lean#L664) · [第 22 条 · 任一情形](条文补录004.lean#L613) · [第 23 条 · 列举情形之一](条文补录302.lean#L1465) · [第 24 条 · 列举情形之一](条文补录302.lean#L1485) · [第 25 条 · 日数余量](条文补录004.lean#L628) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1031) · [第 27 条 · 日数余量](条文补录004.lean#L641) · [第 28 条 · 任一情形](条文补录004.lean#L656) · [第 29 条 · 条件权利行使](条文补录901.lean#L1546) · [第 30 条 · 刑事责任分支](条文补录14830.lean#L13) · [第 31 条 · 赔偿和致损归属核对](条文补录13701.lean#L353) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1534) · [第 33 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1164) · [第 34 条 · 何时开始施行](条文补录14202.lean#L1235) |
| [重庆市港口条例](原文/重庆市港口条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1391) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L431) · [第 3 条 · 纳入或列入事项](条文补录1602.lean#L441) · [第 4 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L124) · [第 5 条 · 规划方案核对](条文补录1401.lean#L1131) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L731) · [第 7 条 · 组织实施主体](条文补录2201.lean#L1195) · [第 8 条 · 并列三项任务](条文补录1102.lean#L806) · [第 9 条 · 依指定依据办理](条文补录1202.lean#L390) · [第 10 条 · 义务](行为规范003.lean#L1049) · [第 11 条 · 组织实施主体](条文补录2201.lean#L1208) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L794) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L717) · [第 14 条 · 工作日数余量](条文补录004.lean#L784) · [第 15 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L164) · [第 16 条 · 禁止行为](条文补录004.lean#L798) · [第 17 条 · 制定编制主体](条文补录2201.lean#L1221) · [第 18 条 · 制定编制主体](条文补录2201.lean#L1234) · [第 19 条 · 禁止行为](条文补录004.lean#L816) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L1492) · [第 21 条 · 及时办理](条文补录1202.lean#L403) · [第 22 条 · 义务](行为规范003.lean#L1053) · [第 23 条 · 适用语境与履行义务](条文补录14601.lean#L45) · [第 24 条 · 及时办理](条文补录1202.lean#L416) · [第 25 条 · 征求职责核对](条文补录2801.lean#L923) · [第 26 条 · 禁止行为](条文补录004.lean#L834) · [第 27 条 · 罚款区间](条文补录004.lean#L854) · [第 28 条 · 罚款区间](条文补录004.lean#L871) · [第 29 条 · 罚款区间](数值规则.lean#L1625) · [第 30 条 · 罚款区间](条文补录004.lean#L884) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L371) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L521) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L641) · [第 34 条 · 分项释义同一对象核对](条文补录9201.lean#L296) · [第 35 条 · 何时开始施行](条文补录14202.lean#L1249) |
| [重庆市湿地保护条例](原文/重庆市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40) | 35 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域和事项](条文补录302.lean#L1567) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L533) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L1483) · [第 6 条 · 并列义务](条文补录402.lean#L1666) · [第 7 条 · 纳入或列入事项](条文补录1602.lean#L454) · [第 8 条 · 组织开展职责核对](条文补录2801.lean#L936) · [第 9 条 · 义务](行为规范003.lean#L1060) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 11 条 · 义务](行为规范003.lean#L1064) · [第 12 条 · 义务](行为规范003.lean#L1068) · [第 13 条 · 会同办理](条文补录1202.lean#L429) · [第 14 条 · 明确事项核对](条文补录3001.lean#L415) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L369) · [第 16 条 · 同句分段核对义务与义务](条文补录13001.lean#L138) · [第 17 条 · 分句条件义务](条文补录602.lean#L677) · [第 18 条 · 数量上限](条文补录102.lean#L84) · [第 19 条 · 分句条件义务](条文补录602.lean#L690) · [第 20 条 · 义务](行为规范003.lean#L1072) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L793) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L746) · [第 23 条 · 条件义务](条文补录402.lean#L1679) · [第 24 条 · 可选行为记录](条文补录9901.lean#L297) · [第 25 条 · 全部条件](条文补录004.lean#L897) · [第 26 条 · 义务](行为规范003.lean#L1076) · [第 27 条 · 禁止行为](条文补录004.lean#L913) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L1062) · [第 29 条 · 规划方案核对](条文补录1401.lean#L1144) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L1547) · [第 31 条 · 罚款区间](条文补录004.lean#L931) · [第 32 条 · 罚款区间](数值规则.lean#L1638) · [第 33 条 · 罚款区间](条文补录004.lean#L944) · [第 34 条 · 处理依据转引核对](条文补录13701.lean#L389) · [第 35 条 · 何时开始施行](条文补录14202.lean#L1263) |
| [重庆市烟草专卖管理条例](原文/重庆市烟草专卖管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1406) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L300) · [第 3 条 · 职责分工事项](条文补录801.lean#L1496) · [第 4 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L332) · [第 5 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 6 条 · 两项禁止](条文补录602.lean#L703) · [第 7 条 · 义务](行为规范003.lean#L1083) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L804) · [第 9 条 · 并列禁止记录核对](条文补录10101.lean#L352) · [第 10 条 · 前件合读与禁止行为](条文补录15302.lean#L551) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L886) · [第 12 条 · 普遍禁止](条文补录701.lean#L1496) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L1198) · [第 14 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L318) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L176) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1716) · [第 17 条 · 批准或同意等前提](条文补录501.lean#L1211) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1729) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1742) · [第 20 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L336) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1755) · [第 22 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L354) · [第 23 条 · 普遍禁止](条文补录701.lean#L1509) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1065) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1117) · [第 26 条 · 数量下限](条文补录102.lean#L96) · [第 27 条 · 禁止](行为规范003.lean#L1087) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L1512) · [第 29 条 · 罚款区间](条文补录004.lean#L958) · [第 30 条 · 罚款区间](数值规则.lean#L1651) · [第 31 条 · 罚款区间](条文补录004.lean#L971) · [第 32 条 · 机关承办候选逐项核对](条文补录6601.lean#L154) · [第 33 条 · 罚款区间](条文补录004.lean#L985) · [第 34 条 · 罚款区间](条文补录004.lean#L1001) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L538) · [第 36 条 · 罚款区间](条文补录004.lean#L1015) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1560) · [第 38 条 · 条件许可行为](条文补录901.lean#L1559) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1573) · [第 40 条 · 释义的正向归入](条文补录21201.lean#L188) · [第 41 条 · 何时开始施行](条文补录14202.lean#L1277) |
| [重庆市物业管理条例](原文/重庆市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312) | 112 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1436) · [第 2 条 · 地域和事项](条文补录302.lean#L1599) · [第 3 条 · 纳入或列入事项](条文补录1602.lean#L467) · [第 4 条 · 直接负责事项](条文补录801.lean#L1526) · [第 5 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L432) · [第 6 条 · 义务](行为规范003.lean#L1108) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 8 条 · 并列行为核对](条文补录2301.lean#L726) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L811) · [第 10 条 · 日数余量](条文补录004.lean#L1099) · [第 11 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L380) · [第 13 条 · 分项义务](条文补录302.lean#L1615) · [第 14 条 · 义务限定核对·所涉对象](条文补录10001.lean#L453) · [第 15 条 · 条件义务](条文补录402.lean#L1705) · [第 16 条 · 书面可选程序核对](条文补录5801.lean#L24) · [第 17 条 · 日数余量](条文补录004.lean#L1113) · [第 18 条 · 清单义务适用](条文补录2001.lean#L573) · [第 19 条 · 日数余量](条文补录004.lean#L1129) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L458) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 22 条 · 条件义务](条文补录402.lean#L1718) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L1239) · [第 24 条 · 日数余量](条文补录004.lean#L1145) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L1076) · [第 26 条 · 两项政策用词核对](条文补录6401.lean#L124) · [第 27 条 · 日数余量](条文补录004.lean#L1164) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L716) · [第 29 条 · 义务](行为规范003.lean#L1112) · [第 30 条 · 逐项履行核对](条文补录4301.lean#L396) · [第 31 条 · 阶段义务](条文补录501.lean#L1276) · [第 32 条 · 期限余量](数值规则.lean#L1690) · [第 33 条 · 分项禁止](条文补录302.lean#L1637) · [第 34 条 · 任一情形](条文补录004.lean#L1184) · [第 35 条 · 日数余量](条文补录004.lean#L1203) · [第 36 条 · 义务](行为规范003.lean#L1116) · [第 37 条 · 条件义务](条文补录402.lean#L1731) · [第 38 条 · 日数余量](条文补录004.lean#L1217) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1566) · [第 40 条 · 分句条件义务](条文补录602.lean#L729) · [第 41 条 · 日数余量](条文补录004.lean#L1237) · [第 42 条 · 条件许可行为](条文补录901.lean#L1572) · [第 43 条 · 义务](行为规范003.lean#L1120) · [第 44 条 · 条件义务](条文补录402.lean#L1744) · [第 45 条 · 日数余量](条文补录004.lean#L1252) · [第 46 条 · 义务](行为规范003.lean#L1124) · [第 47 条 · 会同办理](条文补录1202.lean#L442) · [第 48 条 · 义务](行为规范003.lean#L1128) · [第 49 条 · 分句条件义务](条文补录602.lean#L742) · [第 50 条 · 日数余量](条文补录004.lean#L1266) · [第 51 条 · 阶段义务](条文补录501.lean#L1289) · [第 52 条 · 阶段义务](条文补录501.lean#L1302) · [第 53 条 · 另有规定援引核对](条文补录8001.lean#L521) · [第 54 条 · 义务](行为规范003.lean#L1132) · [第 55 条 · 主体许可行为](条文补录901.lean#L1585) · [第 56 条 · 鼓励事项](条文补录1501.lean#L1580) · [第 57 条 · 日数余量](条文补录004.lean#L1286) · [第 58 条 · 另有规定援引核对](条文补录8001.lean#L536) · [第 59 条 · 义务](行为规范003.lean#L1136) · [第 60 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L1082) · [第 61 条 · 条件义务](条文补录402.lean#L1757) · [第 62 条 · 禁止事项正反记录核对](条文补录9701.lean#L1532) · [第 63 条 · 义务](行为规范003.lean#L1140) · [第 64 条 · 义务](行为规范003.lean#L1144) · [第 65 条 · 工作措施与目标分列核对](条文补录10401.lean#L905) · [第 66 条 · 提前量](条文补录102.lean#L118) · [第 67 条 · 数量上限](条文补录102.lean#L131) · [第 68 条 · 正向行为及其限定核对](条文补录7601.lean#L1180) · [第 69 条 · 原则适用核对](条文补录3801.lean#L236) · [第 70 条 · 与字限定与同案行为核对](条文补录8101.lean#L281) · [第 71 条 · 条件下的义务与禁止](条文补录602.lean#L755) · [第 72 条 · 单独分句中的履行义务](条文补录16401.lean#L515) · [第 73 条 · 分项禁止](条文补录302.lean#L1661) · [第 74 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [第 75 条 · 根据实际情况办理](条文补录1801.lean#L649) · [第 76 条 · 阶段义务](条文补录501.lean#L1315) · [第 77 条 · 数量上限](条文补录102.lean#L144) · [第 78 条 · 及时办理](条文补录1202.lean#L455) · [第 79 条 · 阶段义务](条文补录501.lean#L1328) · [第 80 条 · 办理管理主体](条文补录2201.lean#L1260) · [第 81 条 · 及时办理](条文补录1202.lean#L468) · [第 82 条 · 日数余量](条文补录004.lean#L1301) · [第 83 条 · 条件义务](条文补录402.lean#L1770) · [第 84 条 · 按项核对办理要求](条文补录9301.lean#L828) · [第 85 条 · 明示同意或批准门槛核对](条文补录6901.lean#L40) · [第 86 条 · 按项核对办理规定](条文补录9301.lean#L845) · [第 87 条 · 条件义务](条文补录402.lean#L1783) · [第 88 条 · 依法办理主体核对](条文补录5501.lean#L208) · [第 89 条 · 及时办理](条文补录1202.lean#L481) · [第 90 条 · 列举情形之一](条文补录302.lean#L1692) · [第 91 条 · 制定编制主体](条文补录2201.lean#L1273) · [第 92 条 · 日数余量](条文补录004.lean#L1314) · [第 93 条 · 分项义务](条文补录302.lean#L1714) · [第 94 条 · 分项义务](条文补录302.lean#L1736) · [第 95 条 · 适用语境与选择办理](条文补录13801.lean#L963) · [第 96 条 · 分项义务](条文补录302.lean#L1758) · [第 97 条 · 分项义务](条文补录302.lean#L1780) · [第 98 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1168) · [第 99 条 · 义务](行为规范003.lean#L1148) · [第 100 条 · 罚款区间](条文补录004.lean#L1327) · [第 101 条 · 罚款区间](条文补录004.lean#L1347) · [第 102 条 · 刑事责任分支](条文补录1001.lean#L1599) · [第 103 条 · 责令限期改正事项核对](条文补录8901.lean#L131) · [第 104 条 · 刑事责任分支](条文补录1001.lean#L1612) · [第 105 条 · 条件履责分支核对](条文补录3701.lean#L1090) · [第 106 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 107 条 · 限期指令核对](条文补录2601.lean#L278) · [第 108 条 · 列举情形择一核对](条文补录4201.lean#L655) · [第 109 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L555) · [第 110 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1099) · [第 111 条 · 适用语境与选择办理](条文补录13801.lean#L980) · [第 112 条 · 何时开始施行](条文补录14202.lean#L1305) |
| [重庆市特种设备安全条例](原文/重庆市特种设备安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1451) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 3 条 · 原则适用核对](条文补录3801.lean#L250) · [第 4 条 · 加强工作](条文补录1701.lean#L1195) · [第 5 条 · 直接负责事项](条文补录801.lean#L1541) · [第 6 条 · 义务](行为规范003.lean#L1155) · [第 7 条 · 加强工作](条文补录1701.lean#L1208) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 9 条 · 对字限定与同案行为核对](条文补录8101.lean#L296) · [第 10 条 · 分项义务](条文补录302.lean#L1800) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L792) · [第 12 条 · 数量下限](条文补录102.lean#L158) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L1552) · [第 14 条 · 分项义务](条文补录302.lean#L1824) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1116) · [第 16 条 · 日数余量](条文补录004.lean#L1368) · [第 17 条 · 义务](行为规范003.lean#L1159) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1133) · [第 19 条 · 条件义务](条文补录402.lean#L1796) · [第 20 条 · 义务](行为规范003.lean#L1163) · [第 21 条 · 条件义务](条文补录402.lean#L1809) · [第 22 条 · 日数余量](条文补录004.lean#L1383) · [第 23 条 · 当时履责分支核对](条文补录3701.lean#L1104) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 25 条 · 完整前件与排除分支](条文补录13201.lean#L368) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L1196) · [第 27 条 · 明示必要前提与行为顺序](条文补录23301.lean#L56) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L445) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L487) · [第 30 条 · 分项义务](条文补录302.lean#L1849) · [第 31 条 · 首项明确行为的禁止行为](条文补录18401.lean#L300) · [第 32 条 · 明示义务主体与共同条件](条文补录27201.lean#L114) · [第 33 条 · 义务](行为规范003.lean#L1167) · [第 34 条 · 分句条件禁止](条文补录602.lean#L768) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L732) · [第 36 条 · 分句条件义务](条文补录602.lean#L781) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L1572) · [第 38 条 · 并列义务](条文补录402.lean#L1822) · [第 39 条 · 登记备案要求](条文补录2401.lean#L622) · [第 40 条 · 义务](行为规范003.lean#L1171) · [第 41 条 · 禁止行为](条文补录004.lean#L1397) · [第 42 条 · 制定文件](条文补录1602.lean#L480) · [第 43 条 · 前件合读与履行义务](条文补录15302.lean#L569) · [第 44 条 · 并列两项任务](条文补录1102.lean#L819) · [第 45 条 · 义务](行为规范003.lean#L1175) · [第 46 条 · 条件义务](条文补录403.lean#L15) · [第 47 条 · 并列义务](条文补录403.lean#L28) · [第 48 条 · 会同分工核对](条文补录4401.lean#L108) · [第 49 条 · 罚款区间](条文补录004.lean#L1416) · [第 50 条 · 罚款区间](条文补录004.lean#L1431) · [第 51 条 · 罚款区间](条文补录004.lean#L1445) · [第 52 条 · 罚款区间](条文补录004.lean#L1458) · [第 53 条 · 罚款区间](条文补录004.lean#L1472) · [第 54 条 · 罚款区间](条文补录004.lean#L1485) · [第 55 条 · 罚款区间](条文补录004.lean#L1498) · [第 56 条 · 罚款区间](条文补录004.lean#L1511) · [第 57 条 · 罚款区间](条文补录004.lean#L1524) · [第 58 条 · 罚款区间](条文补录004.lean#L1537) · [第 59 条 · 同版引条前件](条文补录10201.lean#L84) · [第 60 条 · 罚款区间](数值规则.lean#L1703) · [第 61 条 · 罚款区间](条文补录004.lean#L1550) · [第 62 条 · 罚款区间](条文补录004.lean#L1563) · [第 63 条 · 罚款区间](条文补录004.lean#L1576) · [第 64 条 · 罚款区间](条文补录004.lean#L1590) · [第 65 条 · 罚款区间](条文补录004.lean#L1605) · [第 66 条 · 罚款区间](条文补录004.lean#L1618) · [第 67 条 · 罚款区间](条文补录004.lean#L1631) · [第 68 条 · 法律行政法规转致](条文补录1001.lean#L1638) · [第 69 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 70 条 · 何时开始施行](条文补录14202.lean#L1319) |
| [重庆市生态文明宣传教育条例](原文/重庆市生态文明宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1481) · [第 2 条 · 地域和事项](条文补录302.lean#L1907) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L1014) · [第 4 条 · 加强工作](条文补录1701.lean#L1221) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L325) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L876) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L662) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L606) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L975) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 13 条 · 义务](行为规范004.lean#L79) · [第 14 条 · 并列三项任务](条文补录1102.lean#L923) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 16 条 · 纳入或列入事项](条文补录1602.lean#L545) · [第 17 条 · 义务](行为规范004.lean#L83) · [第 18 条 · 义务](行为规范004.lean#L87) · [第 19 条 · 义务](行为规范004.lean#L91) · [第 20 条 · 义务](行为规范004.lean#L95) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L569) · [第 22 条 · 义务](行为规范004.lean#L99) · [第 23 条 · 纳入或列入事项](条文补录1602.lean#L558) · [第 24 条 · 并列三项任务](条文补录1102.lean#L936) · [第 25 条 · 工作措施与目标分列核对](条文补录15005.lean#L31) · [第 26 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 28 条 · 义务](行为规范004.lean#L103) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1167) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L675) · [第 31 条 · 义务](行为规范004.lean#L107) · [第 32 条 · 阶段义务](条文补录501.lean#L1393) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L819) · [第 34 条 · 何时开始施行](条文补录004.lean#L1867) |
| [重庆市生活垃圾管理条例](原文/重庆市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1496) · [第 2 条 · 地域和事项](条文补录302.lean#L1923) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L924) · [第 4 条 · 义务](行为规范004.lean#L114) · [第 5 条 · 办理事项与权限核对](条文补录14818.lean#L12) · [第 6 条 · 纳入或列入事项](条文补录1602.lean#L571) · [第 7 条 · 纳入或列入事项](条文补录1602.lean#L584) · [第 8 条 · 纳入或列入事项](条文补录1602.lean#L597) · [第 9 条 · 并列三项任务](条文补录1102.lean#L949) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L832) · [第 11 条 · 及时办理](条文补录1202.lean#L572) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 13 条 · 条件义务](条文补录403.lean#L106) · [第 14 条 · 义务](行为规范004.lean#L118) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L833) · [第 16 条 · 条件禁止](条文补录403.lean#L119) · [第 17 条 · 条件下的两项义务](条文补录602.lean#L846) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L776) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L791) · [第 20 条 · 并列三项任务](条文补录1102.lean#L962) · [第 21 条 · 政策表述与资格](条文补录1901.lean#L1693) · [第 22 条 · 会同办理](条文补录1202.lean#L585) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1622) · [第 24 条 · 禁止](行为规范004.lean#L122) · [第 25 条 · 直接禁止行为](条文补录1302.lean#L39) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L862) · [第 27 条 · 决定审批主体](条文补录2201.lean#L1312) · [第 28 条 · 分句条件义务](条文补录602.lean#L859) · [第 29 条 · 义务](行为规范004.lean#L126) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 32 条 · 建立或设立事项](条文补录1602.lean#L610) · [第 33 条 · 直接禁止行为](条文补录1302.lean#L52) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1184) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L1228) · [第 36 条 · 分项义务](条文补录302.lean#L1942) · [第 37 条 · 数量上限](条文补录102.lean#L185) · [第 38 条 · 分项义务](条文补录302.lean#L1964) · [第 39 条 · 会同办理](条文补录1202.lean#L598) · [第 40 条 · 并列原则分项复核](条文补录5901.lean#L356) · [第 41 条 · 义务](行为规范004.lean#L130) · [第 42 条 · 义务](行为规范004.lean#L134) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 44 条 · 义务](行为规范004.lean#L138) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 46 条 · 并列两项任务](条文补录1102.lean#L975) · [第 47 条 · 并列两项任务](条文补录1102.lean#L988) · [第 48 条 · 并列义务](条文补录403.lean#L132) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L1275) · [第 50 条 · 义务](行为规范004.lean#L142) · [第 51 条 · 义务](行为规范004.lean#L146) · [第 52 条 · 纳入或列入事项](条文补录1602.lean#L623) · [第 53 条 · 对应履行行为与禁止行为](条文补录14819.lean#L12) · [第 54 条 · 社会公开](条文补录1202.lean#L611) · [第 55 条 · 两项义务分句核对](条文补录4901.lean#L216) · [第 56 条 · 责令改正事项核对](条文补录8901.lean#L146) · [第 57 条 · 倍数罚款](条文补录102.lean#L202) · [第 58 条 · 罚款区间](条文补录004.lean#L1880) · [第 59 条 · 罚款区间](条文补录004.lean#L1893) · [第 60 条 · 罚款区间](条文补录004.lean#L1907) · [第 61 条 · 罚款区间](条文补录004.lean#L1920) · [第 62 条 · 罚款区间](数值规则.lean#L1747) · [第 63 条 · 罚款区间](条文补录004.lean#L1934) · [第 64 条 · 任一情形](条文补录004.lean#L1947) · [第 65 条 · 罚款区间](条文补录004.lean#L1963) · [第 66 条 · 任一情形](条文补录004.lean#L1976) · [第 67 条 · 首项核对列明范围](条文补录17501.lean#L411) · [第 68 条 · 加强工作](条文补录1701.lean#L1234) · [第 69 条 · 何时开始施行](条文补录14202.lean#L1347) |
| [重庆市电信条例](原文/重庆市电信条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1511) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L943) · [第 4 条 · 分项义务](条文补录302.lean#L1986) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L688) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L1244) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L1260) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L792) · [第 9 条 · 义务](行为规范004.lean#L153) · [第 10 条 · 分项义务](条文补录303.lean#L14) · [第 11 条 · 禁止](行为规范004.lean#L157) · [第 12 条 · 分句条件义务](条文补录602.lean#L872) · [第 13 条 · 擅自行为限制](条文补录1302.lean#L65) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L1146) · [第 15 条 · 条件义务](条文补录403.lean#L145) · [第 16 条 · 提前量](条文补录102.lean#L216) · [第 17 条 · 期限余量](数值规则.lean#L1760) · [第 18 条 · 分项禁止](条文补录303.lean#L33) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L506) · [第 20 条 · 工作日数余量](条文补录004.lean#L1991) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L412) · [第 22 条 · 义务](行为规范004.lean#L161) · [第 23 条 · 义务](行为规范004.lean#L165) · [第 24 条 · 义务](行为规范004.lean#L169) · [第 25 条 · 日数余量](条文补录004.lean#L2005) · [第 26 条 · 工作日数余量](条文补录004.lean#L2022) · [第 27 条 · 任一情形](条文补录004.lean#L2039) · [第 28 条 · 罚款区间](条文补录004.lean#L2056) · [第 29 条 · 罚款区间](条文补录004.lean#L2070) · [第 30 条 · 罚款区间](条文补录004.lean#L2086) · [第 31 条 · 罚款区间](条文补录004.lean#L2103) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L669) · [第 33 条 · 何时开始施行](条文补录14202.lean#L1361) |
| [重庆市电动自行车充换电设施安全管理规定](原文/重庆市电动自行车充换电设施安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1526) · [第 2 条 · 地域和事项](条文补录303.lean#L53) · [第 3 条 · 直接负责事项](条文补录801.lean#L1556) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L1179) · [第 5 条 · 鼓励事项](条文补录1501.lean#L1636) · [第 6 条 · 并列行为核对](条文补录2301.lean#L740) · [第 7 条 · 条件许可行为](条文补录901.lean#L1611) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L283) · [第 9 条 · 条件禁止](条文补录403.lean#L158) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L194) · [第 12 条 · 与字限定与同案行为核对](条文补录8101.lean#L326) · [第 13 条 · 禁止行为](条文补录004.lean#L2116) · [第 14 条 · 并列五项任务](条文补录1102.lean#L1001) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1650) · [第 16 条 · 并列三项任务](条文补录1102.lean#L1014) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L1561) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 19 条 · 何时开始施行](条文补录004.lean#L2134) |
| [重庆市矛盾纠纷多元化解促进条例](原文/重庆市矛盾纠纷多元化解促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1541) · [第 2 条 · 地域和事项](条文补录303.lean#L71) · [第 3 条 · 按项核对办理规定](条文补录9301.lean#L879) · [第 4 条 · 加强工作](条文补录1701.lean#L1247) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 7 条 · 纳入或列入事项](条文补录1602.lean#L636) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L845) · [第 9 条 · 并列两项任务](条文补录1102.lean#L1027) · [第 10 条 · 建立与健全事项](条文补录1602.lean#L649) · [第 11 条 · 各级职责](条文补录701.lean#L1574) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L1587) · [第 13 条 · 义务](行为规范004.lean#L176) · [第 14 条 · 义务](行为规范004.lean#L180) · [第 15 条 · 建立与健全事项](条文补录1602.lean#L662) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1592) · [第 17 条 · 建立与健全事项](条文补录1602.lean#L675) · [第 18 条 · 建立与健全事项](条文补录1602.lean#L688) · [第 19 条 · 列举首项与共同条件之按项核对可选方式](条文补录18701.lean#L96) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 21 条 · 主体许可行为](条文补录901.lean#L1624) · [第 22 条 · 两条可选路径核对](条文补录5301.lean#L235) · [第 23 条 · 分句条件义务](条文补录602.lean#L885) · [第 24 条 · 条件禁止](条文补录403.lean#L171) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 26 条 · 支持事项](条文补录1501.lean#L1678) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L962) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L1031) · [第 29 条 · 条件义务](条文补录403.lean#L184) · [第 30 条 · 义务](行为规范004.lean#L184) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1692) · [第 32 条 · 可选事项明示除外核对](条文补录8601.lean#L173) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L805) · [第 34 条 · 主体许可行为](条文补录901.lean#L1637) · [第 35 条 · 另有规定例外核对](条文补录8001.lean#L551) · [第 36 条 · 义务](行为规范004.lean#L188) · [第 37 条 · 纳入或列入事项](条文补录1602.lean#L701) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L683) · [第 39 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L30) · [第 40 条 · 何时开始施行](条文补录004.lean#L2147) |
| [重庆市知识产权保护和促进条例](原文/重庆市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1556) · [第 2 条 · 地域和事项](条文补录303.lean#L88) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1183) · [第 4 条 · 加强工作](条文补录1701.lean#L1260) · [第 5 条 · 直接负责事项](条文补录801.lean#L1571) · [第 6 条 · 义务](行为规范004.lean#L195) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L143) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1706) · [第 9 条 · 逐年办理](条文补录1202.lean#L624) · [第 10 条 · 所据情况和办理记录](条文补录10901.lean#L437) · [第 11 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L117) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 13 条 · 义务](行为规范004.lean#L199) · [第 14 条 · 并列三项任务](条文补录1102.lean#L1040) · [第 15 条 · 会同办理](条文补录1202.lean#L637) · [第 16 条 · 并列六项任务](条文补录1102.lean#L1053) · [第 17 条 · 义务](行为规范004.lean#L203) · [第 18 条 · 并列两项任务](条文补录1102.lean#L1066) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1720) · [第 20 条 · 义务](行为规范004.lean#L207) · [第 21 条 · 义务](行为规范004.lean#L211) · [第 22 条 · 制度建设动作核对](条文补录7201.lean#L611) · [第 23 条 · 义务](行为规范004.lean#L215) · [第 24 条 · 首项明确行为的选择办理](条文补录18401.lean#L317) · [第 25 条 · 并列三项任务](条文补录1102.lean#L1079) · [第 26 条 · 义务](行为规范004.lean#L219) · [第 27 条 · 直接负责事项](条文补录801.lean#L1586) · [第 28 条 · 建立与健全事项](条文补录1602.lean#L714) · [第 29 条 · 义务](行为规范004.lean#L223) · [第 30 条 · 义务](行为规范004.lean#L227) · [第 31 条 · 加强工作](条文补录1701.lean#L1273) · [第 32 条 · 义务](行为规范004.lean#L231) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L712) · [第 34 条 · 并列两项任务](条文补录1102.lean#L1092) · [第 35 条 · 建立与健全事项](条文补录1602.lean#L727) · [第 36 条 · 分项义务](条文补录303.lean#L113) · [第 37 条 · 分项义务](条文补录303.lean#L131) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L988) · [第 39 条 · 条件下的两项义务](条文补录602.lean#L898) · [第 40 条 · 法律法规转致](条文补录1001.lean#L1677) · [第 41 条 · 加强工作](条文补录1701.lean#L1286) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 43 条 · 并列两项任务](条文补录1102.lean#L1105) · [第 44 条 · 义务](行为规范004.lean#L235) · [第 45 条 · 义务](行为规范004.lean#L239) · [第 46 条 · 义务](行为规范004.lean#L243) · [第 47 条 · 义务](行为规范004.lean#L247) · [第 48 条 · 鼓励事项](条文补录1501.lean#L1734) · [第 49 条 · 并列两项任务](条文补录1102.lean#L1118) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 51 条 · 义务](行为规范004.lean#L251) · [第 52 条 · 义务](行为规范004.lean#L255) · [第 53 条 · 义务](行为规范004.lean#L259) · [第 54 条 · 依法履行事项核对](条文补录5501.lean#L222) · [第 55 条 · 何时开始施行](条文补录004.lean#L2160) |
| [重庆市矿产资源管理条例](原文/重庆市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1571) · [第 2 条 · 地域和事项](条文补录303.lean#L150) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1196) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L1600) · [第 5 条 · 直接负责事项](条文补录801.lean#L1601) · [第 6 条 · 规划方案核对](条文补录1401.lean#L1209) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L858) · [第 8 条 · 直接禁止行为](条文补录1302.lean#L78) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L981) · [第 10 条 · 可选事项明示除外核对](条文补录8601.lean#L191) · [第 11 条 · 条件义务](条文补录403.lean#L197) · [第 12 条 · 日数余量](条文补录004.lean#L2173) · [第 13 条 · 义务](行为规范004.lean#L266) · [第 14 条 · 条件义务](条文补录403.lean#L210) · [第 15 条 · 任一情形](条文补录004.lean#L2186) · [第 16 条 · 义务](行为规范004.lean#L270) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L341) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L1406) · [第 19 条 · 任一情形](条文补录004.lean#L2203) · [第 20 条 · 条件义务](条文补录403.lean#L223) · [第 21 条 · 义务](行为规范004.lean#L274) · [第 22 条 · 可选事项明示除外核对](条文补录8601.lean#L209) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1201) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 条件义务](条文补录403.lean#L236) · [第 26 条 · 期限余量](数值规则.lean#L1774) · [第 27 条 · 任一情形](条文补录004.lean#L2220) · [第 28 条 · 数量上限](条文补录102.lean#L227) · [第 29 条 · 任一情形](条文补录004.lean#L2237) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L1276) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 32 条 · 义务](行为规范004.lean#L278) · [第 33 条 · 全部条件](条文补录004.lean#L2252) · [第 34 条 · 分项义务](条文补录303.lean#L166) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L1292) · [第 36 条 · 日数余量](条文补录004.lean#L2269) · [第 37 条 · 前件和对应事项之事后办理](条文补录19501.lean#L512) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L677) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 40 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L572) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L911) · [第 42 条 · 义务](行为规范004.lean#L282) · [第 43 条 · 义务](行为规范004.lean#L286) · [第 44 条 · 义务](行为规范004.lean#L290) · [第 45 条 · 义务](行为规范004.lean#L294) · [第 46 条 · 并列行为核对](条文补录2301.lean#L754) · [第 47 条 · 直接禁止行为](条文补录1302.lean#L91) · [第 48 条 · 直接禁止行为](条文补录1302.lean#L104) · [第 49 条 · 直接禁止行为](条文补录1302.lean#L117) · [第 50 条 · 条件下的两项义务](条文补录602.lean#L924) · [第 51 条 · 办理场合与履行记录](条文补录10701.lean#L1293) · [第 52 条 · 如实提供](条文补录1202.lean#L650) · [第 53 条 · 决定审批主体](条文补录2201.lean#L1325) · [第 54 条 · 罚款上限](条文补录102.lean#L239) · [第 55 条 · 限期指令核对](条文补录2601.lean#L292) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L842) · [第 57 条 · 罚款上限](条文补录102.lean#L250) · [第 58 条 · 罚款上限](条文补录102.lean#L261) · [第 59 条 · 罚款区间](条文补录004.lean#L2283) · [第 60 条 · 罚款上限](条文补录102.lean#L272) · [第 61 条 · 履职行为处分核对](条文补录3401.lean#L250) · [第 62 条 · 何时开始施行](条文补录004.lean#L2296) |
| [重庆市社会保障卡一卡通条例](原文/重庆市社会保障卡一卡通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1586) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1222) · [第 4 条 · 并列三项任务](条文补录1102.lean#L1131) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L340) · [第 6 条 · 义务](行为规范004.lean#L301) · [第 7 条 · 正向行为及其限定核对](条文补录14828.lean#L60) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L807) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L726) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L740) · [第 11 条 · 可选办理依据核对](条文补录6301.lean#L154) · [第 12 条 · 主体许可行为](条文补录901.lean#L1650) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1748) · [第 14 条 · 会同分工核对](条文补录4401.lean#L140) · [第 15 条 · 公示公开要求](条文补录2401.lean#L635) · [第 16 条 · 并列五项任务](条文补录1102.lean#L1144) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L818) · [第 19 条 · 义务](行为规范004.lean#L305) · [第 20 条 · 义务](行为规范004.lean#L309) · [第 21 条 · 追责前提及认定核对](条文补录13701.lean#L443) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L1690) · [第 23 条 · 何时开始施行](条文补录004.lean#L2309) |
| [重庆市社会信用条例](原文/重庆市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b) | 57 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L516) · [第 2 条 · 地域及另有规定](条文补录303.lean#L185) · [第 3 条 · 并列工作原则逐项记录](条文补录15006.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L740) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L356) · [第 7 条 · 义务](行为规范004.lean#L316) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 9 条 · 条件下的两项义务](条文补录602.lean#L937) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 11 条 · 各级职责](条文补录701.lean#L1613) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L1000) · [第 13 条 · 并列三项任务](条文补录1102.lean#L1157) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L871) · [第 15 条 · 结合情形核对](条文补录2701.lean#L675) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L626) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L460) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1185) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L537) · [第 20 条 · 义务](行为规范004.lean#L320) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1218) · [第 22 条 · 义务](行为规范004.lean#L324) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1762) · [第 24 条 · 分句条件义务](条文补录602.lean#L950) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 27 条 · 并列四项任务](条文补录1102.lean#L1170) · [第 28 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L147) · [第 29 条 · 办理管理主体](条文补录2201.lean#L1338) · [第 30 条 · 可选行为记录](条文补录9901.lean#L316) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1235) · [第 32 条 · 分句条件义务](条文补录602.lean#L963) · [第 33 条 · 条件义务](条文补录403.lean#L249) · [第 34 条 · 制度运行与推行核对](条文补录7201.lean#L641) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L475) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1252) · [第 37 条 · 完整前件与应办分支](条文补录13201.lean#L419) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 39 条 · 单项禁止记录核对](条文补录10101.lean#L372) · [第 40 条 · 期限余量](数值规则.lean#L1787) · [第 41 条 · 建立或设立事项](条文补录1602.lean#L753) · [第 42 条 · 阶段义务](条文补录501.lean#L1419) · [第 43 条 · 条件禁止](条文补录403.lean#L262) · [第 44 条 · 分句条件义务](条文补录602.lean#L976) · [第 45 条 · 阶段义务](条文补录501.lean#L1432) · [第 46 条 · 两类引用要求核对](条文补录5201.lean#L822) · [第 47 条 · 根据实际情况办理](条文补录1801.lean#L727) · [第 48 条 · 并列原则核对](条文补录1401.lean#L1235) · [第 49 条 · 规定要求核对](条文补录1401.lean#L1248) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 51 条 · 鼓励事项](条文补录1501.lean#L1776) · [第 52 条 · 法律行政法规转致](条文补录1001.lean#L1703) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1716) · [第 54 条 · 处分对象与直接责任核对](条文补录8701.lean#L139) · [第 55 条 · 罚款区间](条文补录004.lean#L2322) · [第 56 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L311) · [第 57 条 · 何时开始施行](条文补录004.lean#L2336) |
| [重庆市禁止非法增加企业负担条例](原文/重庆市禁止非法增加企业负担条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L137) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L282) · [第 4 条 · 可选行为逐份记录核对](条文补录9101.lean#L894) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L623) · [第 6 条 · 职责分工事项](条文补录801.lean#L1616) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1612) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L587) · [第 9 条 · 禁止事项明示除外核对](条文补录8601.lean#L227) · [第 10 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 11 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L1308) · [第 12 条 · 禁止](行为规范004.lean#L331) · [第 13 条 · 组织实施主体](条文补录2201.lean#L1351) · [第 14 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1202) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L392) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L412) · [第 17 条 · 公示公开要求](条文补录2401.lean#L648) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L296) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L1048) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L696) · [第 21 条 · 义务](行为规范004.lean#L335) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L1001) · [第 23 条 · 主体许可行为](条文补录901.lean#L1663) · [第 24 条 · 工作日数余量](条文补录004.lean#L2349) · [第 25 条 · 期限余量](数值规则.lean#L1805) · [第 26 条 · 组织实施主体](条文补录2201.lean#L1364) · [第 27 条 · 工作日数余量](条文补录004.lean#L2363) · [第 28 条 · 条件义务](条文补录403.lean#L275) · [第 29 条 · 如实提供](条文补录1202.lean#L663) · [第 30 条 · 条件许可行为](条文补录901.lean#L1676) · [第 31 条 · 责令事项核对](条文补录2601.lean#L306) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1729) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1742) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 35 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 36 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L589) · [第 37 条 · 何时开始施行](条文补录14202.lean#L1375) |
| [重庆市种子条例](原文/重庆市种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5) | 34 | [第 1 条 · 首条整组目的和明示背景核对](条文补录15002.lean#L11) · [第 2 条 · 地域和事项](条文补录303.lean#L223) · [第 3 条 · 义务](行为规范004.lean#L349) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L792) · [第 5 条 · 职责分工事项](条文补录801.lean#L1631) · [第 6 条 · 义务](行为规范004.lean#L353) · [第 7 条 · 条件义务](条文补录403.lean#L314) · [第 8 条 · 普遍禁止](条文补录701.lean#L1652) · [第 9 条 · 条件下的两项义务](条文补录602.lean#L989) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [第 11 条 · 鼓励事项](条文补录1501.lean#L1790) · [第 12 条 · 直接负责事项](条文补录801.lean#L1646) · [第 13 条 · 依指定依据办理](条文补录1202.lean#L689) · [第 14 条 · 鼓励事项](条文补录1501.lean#L1804) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L212) · [第 16 条 · 首项核对列明范围](条文补录17501.lean#L432) · [第 17 条 · 加强工作](条文补录1701.lean#L1299) · [第 18 条 · 条件义务](条文补录403.lean#L327) · [第 19 条 · 分句条件义务](条文补录602.lean#L1002) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L677) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L1160) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [第 23 条 · 主体许可行为](条文补录901.lean#L1689) · [第 24 条 · 条件许可行为](条文补录901.lean#L1702) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L1311) · [第 26 条 · 并列三项任务](条文补录1102.lean#L1183) · [第 27 条 · 条件许可行为](条文补录901.lean#L1715) · [第 28 条 · 并列五项任务](条文补录1102.lean#L1196) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1847) · [第 30 条 · 明示主体的整句履行义务](条文补录14901.lean#L300) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L1768) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 33 条 · 本法规的直接适用与参照](条文补录32602.lean#L8) · [第 34 条 · 何时开始施行](条文补录005.lean#L14) |
| [重庆市红色资源保护传承规定](原文/重庆市红色资源保护传承规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L552) · [第 2 条 · 地域和事项](条文补录303.lean#L332) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1274) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L948) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L701) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L1065) · [第 7 条 · 义务](行为规范004.lean#L422) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L858) · [第 9 条 · 前件合读与选择办理](条文补录15302.lean#L911) · [第 10 条 · 办理程度核对](条文补录2501.lean#L897) · [第 11 条 · 条件许可行为](条文补录901.lean#L1767) · [第 12 条 · 并列义务](条文补录403.lean#L405) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L1672) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L1057) · [第 15 条 · 加强工作](条文补录1701.lean#L1351) · [第 16 条 · 单项政策用词核对](条文补录6401.lean#L162) · [第 17 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 19 条 · 建立与健全事项](条文补录1602.lean#L961) · [第 20 条 · 义务](行为规范004.lean#L426) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L897) · [第 22 条 · 罚款区间](数值规则.lean#L1833) · [第 23 条 · 罚款区间](条文补录005.lean#L53) · [第 24 条 · 刑事责任分支](条文补录1002.lean#L39) · [第 25 条 · 另有规定援引核对](条文补录8001.lean#L596) · [第 26 条 · 何时开始施行](条文补录14203.lean#L28) |
| [重庆市统计管理条例](原文/重庆市统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5) | 47 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L570) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L445) · [第 3 条 · 义务](行为规范004.lean#L433) · [第 4 条 · 直接负责事项](条文补录801.lean#L1721) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L554) · [第 6 条 · 义务限定核对·依据或标准](条文补录14827.lean#L33) · [第 7 条 · 完整引文语境下的履行义务](条文补录17801.lean#L335) · [第 8 条 · 加强工作](条文补录1701.lean#L1364) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L1356) · [第 10 条 · 主体权利行使](条文补录901.lean#L1780) · [第 11 条 · 可选办理方式](条文补录3101.lean#L754) · [第 12 条 · 直接禁止行为](条文补录1302.lean#L143) · [第 13 条 · 依指定依据办理](条文补录1202.lean#L884) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L714) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L1329) · [第 16 条 · 及时办理](条文补录1202.lean#L897) · [第 17 条 · 义务](行为规范004.lean#L437) · [第 18 条 · 依指定依据办理](条文补录1202.lean#L910) · [第 19 条 · 依指定依据办理](条文补录1202.lean#L923) · [第 20 条 · 禁止行为](条文补录005.lean#L67) · [第 21 条 · 分项禁止](条文补录303.lean#L352) · [第 22 条 · 直接负责事项](条文补录801.lean#L1736) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L912) · [第 24 条 · 必经手续要求](条文补录3501.lean#L111) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L1347) · [第 26 条 · 并列两项任务](条文补录1102.lean#L1391) · [第 27 条 · 义务](行为规范004.lean#L441) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L929) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L772) · [第 30 条 · 村居委员会职责](条文补录701.lean#L1782) · [第 31 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L831) · [第 33 条 · 支持职责核对](条文补录2801.lean#L1014) · [第 34 条 · 同句分段核对义务与义务](条文补录14825.lean#L30) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L571) · [第 36 条 · 直接负责事项](条文补录801.lean#L1751) · [第 37 条 · 对字限定与同案行为核对](条文补录8101.lean#L371) · [第 38 条 · 主体许可行为](条文补录901.lean#L1793) · [第 39 条 · 逐项权利核对](条文补录4301.lean#L428) · [第 40 条 · 如实提供](条文补录1202.lean#L936) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L844) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L1365) · [第 43 条 · 罚款区间](数值规则.lean#L1849) · [第 44 条 · 处分对象及认定核对](条文补录13701.lean#L461) · [第 45 条 · 处分对象及实施权限核对](条文补录8701.lean#L171) · [第 46 条 · 两类引用要求核对](条文补录5201.lean#L927) · [第 47 条 · 何时开始施行](条文补录14203.lean#L42) |
| [重庆市老年人权益保障条例](原文/重庆市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1646) · [第 2 条 · 地域和事项](条文补录303.lean#L370) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L1211) · [第 5 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L353) · [第 6 条 · 明示途径核对](条文补录2701.lean#L740) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1795) · [第 8 条 · 分项义务](条文补录303.lean#L386) · [第 9 条 · 结合特定情况办理](条文补录1801.lean#L792) · [第 10 条 · 并列行动分别核对](条文补录6001.lean#L490) · [第 11 条 · 加强工作](条文补录1701.lean#L1377) · [第 12 条 · 政策表述与事项](条文补录1902.lean#L55) · [第 13 条 · 地方活动日的日期和历法](条文补录31101.lean#L8) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L1372) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L1227) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L1174) · [第 17 条 · 条件义务](条文补录403.lean#L444) · [第 18 条 · 直接禁止行为](条文补录1302.lean#L156) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L505) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L181) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L266) · [第 22 条 · 可选行为记录](条文补录9901.lean#L335) · [第 23 条 · 比例下限](条文补录102.lean#L346) · [第 24 条 · 制度建设动作核对](条文补录7201.lean#L716) · [第 25 条 · 明示依据与义务适用事项](条文补录25501.lean#L73) · [第 26 条 · 支持事项](条文补录1502.lean#L12) · [第 27 条 · 并列两项任务](条文补录1102.lean#L1404) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L563) · [第 29 条 · 履行方式限定核对](条文补录6201.lean#L282) · [第 30 条 · 数量上限](条文补录102.lean#L360) · [第 31 条 · 许可条件与依据](条文补录2101.lean#L857) · [第 32 条 · 制定编制主体](条文补录2201.lean#L1416) · [第 33 条 · 禁止](行为规范004.lean#L448) · [第 34 条 · 办理管理主体](条文补录2201.lean#L1429) · [第 35 条 · 纳入或列入事项](条文补录1602.lean#L974) · [第 36 条 · 分句条件义务](条文补录602.lean#L1067) · [第 37 条 · 乡镇和街道职责](条文补录701.lean#L1808) · [第 38 条 · 鼓励事项](条文补录1502.lean#L26) · [第 39 条 · 村居委员会职责](条文补录701.lean#L1821) · [第 40 条 · 义务](行为规范004.lean#L452) · [第 41 条 · 并列三项任务](条文补录1102.lean#L1417) · [第 42 条 · 义务](行为规范004.lean#L456) · [第 43 条 · 期限余量](数值规则.lean#L1863) · [第 44 条 · 条件许可行为](条文补录901.lean#L1806) · [第 45 条 · 义务](行为规范004.lean#L460) · [第 46 条 · 政策表述与事项](条文补录1902.lean#L69) · [第 47 条 · 义务](行为规范004.lean#L464) · [第 48 条 · 并列两项任务](条文补录1102.lean#L1430) · [第 49 条 · 支持职责核对](条文补录2801.lean#L1027) · [第 50 条 · 前件合读与履行义务](条文补录15302.lean#L965) · [第 51 条 · 义务](行为规范004.lean#L468) · [第 52 条 · 同一记录办理事项核对](条文补录6701.lean#L1243) · [第 53 条 · 依明示要求办理](条文补录1801.lean#L805) · [第 54 条 · 同一记录办理事项核对](条文补录6701.lean#L1259) · [第 55 条 · 政策表述与事项](条文补录1902.lean#L83) · [第 56 条 · 标准规范核对](条文补录1401.lean#L1287) · [第 57 条 · 条件许可行为](条文补录901.lean#L1819) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L1076) · [第 59 条 · 乡镇和街道职责](条文补录702.lean#L14) · [第 60 条 · 建立或设立事项](条文补录1602.lean#L987) · [第 61 条 · 义务](行为规范004.lean#L472) · [第 62 条 · 乡镇和街道职责](条文补录702.lean#L27) · [第 63 条 · 鼓励与支持事项](条文补录1502.lean#L40) · [第 64 条 · 加强工作](条文补录1701.lean#L1390) · [第 65 条 · 刑事责任分支](条文补录1002.lean#L52) · [第 66 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 67 条 · 责令事项核对](条文补录2601.lean#L320) · [第 68 条 · 机关承办候选逐项核对](条文补录6601.lean#L186) · [第 69 条 · 何时开始施行](条文补录14203.lean#L70) |
| [重庆市职工权益保障条例](原文/重庆市职工权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1661) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L1275) · [第 4 条 · 直接负责事项](条文补录801.lean#L1766) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L1095) · [第 6 条 · 义务](行为规范004.lean#L479) · [第 7 条 · 明文权利的行使记录](条文补录19201.lean#L96) · [第 8 条 · 鼓励事项](条文补录1502.lean#L54) · [第 9 条 · 日数余量](条文补录005.lean#L83) · [第 10 条 · 禁止](行为规范004.lean#L483) · [第 11 条 · 任一情形](条文补录005.lean#L96) · [第 12 条 · 所引规范类别与依据范围](条文补录31701.lean#L129) · [第 13 条 · 提前量](条文补录102.lean#L371) · [第 14 条 · 日数余量](条文补录005.lean#L111) · [第 15 条 · 条件禁止](条文补录403.lean#L457) · [第 16 条 · 数量上限](条文补录102.lean#L390) · [第 17 条 · 数量上限](条文补录102.lean#L404) · [第 18 条 · 建立与健全事项](条文补录1602.lean#L1000) · [第 19 条 · 按时办理](条文补录1202.lean#L949) · [第 20 条 · 义务](行为规范004.lean#L487) · [第 21 条 · 日数余量](条文补录005.lean#L126) · [第 22 条 · 期限余量](数值规则.lean#L1878) · [第 23 条 · 办理程度核对](条文补录2501.lean#L910) · [第 24 条 · 直接禁止行为](条文补录1302.lean#L169) · [第 25 条 · 工作日数余量](条文补录005.lean#L140) · [第 26 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L623) · [第 27 条 · 义务](行为规范004.lean#L491) · [第 28 条 · 义务](行为规范004.lean#L495) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L1082) · [第 30 条 · 数量上限](条文补录102.lean#L418) · [第 31 条 · 首项核对明列禁止](条文补录17501.lean#L453) · [第 32 条 · 明文权利的行使记录](条文补录19201.lean#L113) · [第 33 条 · 义务](行为规范004.lean#L499) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1236) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1337) · [第 36 条 · 禁止](行为规范004.lean#L503) · [第 37 条 · 明文权利的行使记录](条文补录19201.lean#L130) · [第 38 条 · 对应履行行为与禁止行为](条文补录9501.lean#L117) · [第 39 条 · 义务](行为规范004.lean#L507) · [第 40 条 · 义务](行为规范004.lean#L511) · [第 41 条 · 周期办理](条文补录1202.lean#L962) · [第 42 条 · 建立或设立事项](条文补录1602.lean#L1013) · [第 43 条 · 日数余量](条文补录005.lean#L155) · [第 44 条 · 工作日数余量](条文补录005.lean#L169) · [第 45 条 · 条件许可行为](条文补录902.lean#L12) · [第 46 条 · 机构身份与可选事项记录](条文补录14822.lean#L82) · [第 47 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L640) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1354) · [第 49 条 · 罚款区间](条文补录005.lean#L183) · [第 50 条 · 限期指令核对](条文补录2601.lean#L334) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L443) · [第 52 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L156) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L870) · [第 54 条 · 罚款区间](条文补录005.lean#L197) · [第 55 条 · 罚款上限](条文补录102.lean#L436) · [第 56 条 · 罚款区间](条文补录005.lean#L210) · [第 57 条 · 罚款上限](条文补录102.lean#L447) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L874) · [第 59 条 · 刑事责任分支](条文补录1002.lean#L78) · [第 60 条 · 何时开始施行](条文补录14203.lean#L84) |
| [重庆市航道管理条例](原文/重庆市航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1691) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L386) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L1781) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L250) · [第 7 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L102) · [第 8 条 · 制定编制主体](条文补录2201.lean#L1442) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L215) · [第 10 条 · 规划方案核对](条文补录1401.lean#L1300) · [第 11 条 · 直接负责事项](条文补录801.lean#L1796) · [第 12 条 · 鼓励事项](条文补录1502.lean#L82) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L1404) · [第 14 条 · 义务](行为规范004.lean#L518) · [第 15 条 · 对应履行行为与禁止行为](条文补录9501.lean#L138) · [第 16 条 · 择一事由和适用性核对](条文补录7901.lean#L303) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L1692) · [第 18 条 · 会同职责核对](条文补录2801.lean#L1040) · [第 19 条 · 阶段义务](条文补录501.lean#L1471) · [第 20 条 · 禁止](行为规范004.lean#L522) · [第 21 条 · 义务](行为规范004.lean#L526) · [第 22 条 · 工作日数余量](条文补录005.lean#L237) · [第 23 条 · 禁止分支的明文例外](条文补录11501.lean#L30) · [第 24 条 · 并列义务](条文补录403.lean#L470) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L1712) · [第 26 条 · 依指定依据办理](条文补录1202.lean#L1014) · [第 27 条 · 义务](行为规范004.lean#L530) · [第 28 条 · 义务](行为规范004.lean#L534) · [第 29 条 · 及时办理](条文补录1202.lean#L1027) · [第 30 条 · 条件义务](条文补录403.lean#L483) · [第 31 条 · 义务](行为规范004.lean#L538) · [第 32 条 · 并列义务](条文补录403.lean#L496) · [第 33 条 · 与字限定与同案行为核对](条文补录8101.lean#L386) · [第 34 条 · 条件义务](条文补录403.lean#L509) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L1038) · [第 36 条 · 条件义务](条文补录403.lean#L522) · [第 37 条 · 义务](行为规范004.lean#L542) · [第 38 条 · 与字限定与同案行为核对](条文补录8101.lean#L401) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L385) · [第 40 条 · 与字限定与同案行为核对](条文补录8101.lean#L416) · [第 41 条 · 义务](行为规范004.lean#L546) · [第 42 条 · 罚款区间](条文补录005.lean#L251) · [第 43 条 · 罚款区间](数值规则.lean#L1892) · [第 44 条 · 罚款区间](条文补录005.lean#L264) · [第 45 条 · 分项释义同一对象核对](条文补录9201.lean#L356) · [第 46 条 · 何时开始施行](条文补录005.lean#L277) |
| [重庆市节约能源条例](原文/重庆市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1721) · [第 2 条 · 地域和事项](条文补录303.lean#L464) · [第 3 条 · 原则适用核对](条文补录3801.lean#L306) · [第 4 条 · 并列义务](条文补录403.lean#L574) · [第 5 条 · 并列义务](条文补录403.lean#L587) · [第 6 条 · 层级履行核对](条文补录4701.lean#L43) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L111) · [第 8 条 · 开展活动](条文补录1701.lean#L1429) · [第 9 条 · 依法履行事项核对](条文补录5501.lean#L236) · [第 10 条 · 乡镇和街道职责](条文补录702.lean#L92) · [第 11 条 · 职责分工事项](条文补录801.lean#L1811) · [第 12 条 · 义务](行为规范004.lean#L591) · [第 13 条 · 义务](行为规范004.lean#L595) · [第 14 条 · 条件禁止](条文补录403.lean#L600) · [第 15 条 · 义务](行为规范004.lean#L599) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L1383) · [第 17 条 · 义务](行为规范004.lean#L603) · [第 18 条 · 并列三项任务](条文补录1102.lean#L1521) · [第 19 条 · 义务](行为规范004.lean#L607) · [第 20 条 · 分项义务](条文补录303.lean#L480) · [第 21 条 · 分句条件义务](条文补录602.lean#L1132) · [第 22 条 · 加强工作](条文补录1701.lean#L1442) · [第 23 条 · 义务](行为规范004.lean#L611) · [第 24 条 · 义务](行为规范004.lean#L615) · [第 25 条 · 会同分工核对](条文补录4401.lean#L156) · [第 26 条 · 清单义务适用](条文补录2001.lean#L601) · [第 27 条 · 加强工作](条文补录1701.lean#L1455) · [第 28 条 · 会同办理](条文补录1202.lean#L1066) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L1114) · [第 30 条 · 并列两项任务](条文补录1102.lean#L1534) · [第 31 条 · 在字限定与同案行为核对](条文补录8101.lean#L431) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L1066) · [第 33 条 · 两项措施逐项核对](条文补录10401.lean#L1133) · [第 34 条 · 按项核对政策支持](条文补录9301.lean#L896) · [第 35 条 · 政策表述与事项](条文补录1902.lean#L125) · [第 36 条 · 罚款区间](数值规则.lean#L1933) · [第 37 条 · 机关承办候选逐项核对](条文补录6601.lean#L202) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L264) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 40 条 · 完整前件与适用依据分支](条文补录13201.lean#L470) · [第 41 条 · 何时开始施行](条文补录14203.lean#L112) |
| [重庆市行政事业性收费管理条例](原文/重庆市行政事业性收费管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L155) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L371) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L165) · [第 4 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 5 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L215) · [第 6 条 · 直接负责事项](条文补录801.lean#L1826) · [第 7 条 · 组织实施主体](条文补录2201.lean#L1455) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1270) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1287) · [第 10 条 · 制定编制主体](条文补录2201.lean#L1468) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L353) · [第 12 条 · 日数余量](条文补录005.lean#L375) · [第 13 条 · 日数余量](条文补录005.lean#L389) · [第 14 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L156) · [第 15 条 · 转引依据与办理记录](条文补录13501.lean#L186) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L782) · [第 17 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L480) · [第 18 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L43) · [第 19 条 · 明示办理机关与程序步骤](条文补录29201.lean#L170) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L1092) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L1110) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L829) · [第 23 条 · 任一情形](条文补录005.lean#L403) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L1452) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L498) · [第 26 条 · 分项禁止](条文补录303.lean#L504) · [第 27 条 · 分句条件禁止](条文补录602.lean#L1145) · [第 28 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L266) · [第 29 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 30 条 · 明示公职主体的承办范围](条文补录23601.lean#L76) · [第 31 条 · 清单职权适用](条文补录2001.lean#L615) · [第 32 条 · 义务](行为规范004.lean#L622) · [第 33 条 · 日数余量](条文补录005.lean#L420) · [第 34 条 · 法律法规转致](条文补录1002.lean#L143) · [第 35 条 · 罚款区间](数值规则.lean#L1959) · [第 36 条 · 责令事项核对](条文补录2601.lean#L348) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L187) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1422) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1439) · [第 40 条 · 可选办理方式](条文补录14810.lean#L12) · [第 41 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 42 条 · 何时开始施行](条文补录14203.lean#L140) |
| [重庆市行政执法监督条例](原文/重庆市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1751) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L473) · [第 3 条 · 直接负责事项](条文补录801.lean#L1841) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L640) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L199) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L851) · [第 7 条 · 并列行为核对](条文补录2301.lean#L908) · [第 8 条 · 阶段义务](条文补录501.lean#L1497) · [第 9 条 · 报告报送要求](条文补录2401.lean#L674) · [第 10 条 · 周期办理](条文补录1202.lean#L1079) · [第 11 条 · 单项禁止记录核对](条文补录10101.lean#L452) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1304) · [第 13 条 · 主体许可行为](条文补录902.lean#L64) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L883) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1321) · [第 16 条 · 书面方式](条文补录1202.lean#L1092) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L697) · [第 18 条 · 列举行为择一核对](条文补录4201.lean#L711) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L202) · [第 20 条 · 分句条件义务](条文补录602.lean#L1158) · [第 21 条 · 期限余量](数值规则.lean#L1972) · [第 22 条 · 对字限定与同案行为核对](条文补录8101.lean#L446) · [第 23 条 · 列举行为择一核对](条文补录4201.lean#L725) · [第 24 条 · 义务](行为规范004.lean#L629) · [第 25 条 · 何时开始施行](条文补录14203.lean#L154) |
| [重庆市规范性文件管理条例](原文/重庆市规范性文件管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1766) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L691) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L431) · [第 4 条 · 义务](行为规范004.lean#L654) · [第 5 条 · 义务](行为规范004.lean#L658) · [第 6 条 · 禁止分支的明文例外](条文补录11501.lean#L48) · [第 7 条 · 日数余量](条文补录005.lean#L450) · [第 8 条 · 列举情形之一](条文补录303.lean#L549) · [第 9 条 · 条件授权分支核对](条文补录3701.lean#L1202) · [第 10 条 · 义务](行为规范004.lean#L662) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L1484) · [第 12 条 · 直接禁止行为](条文补录14831.lean#L26) · [第 13 条 · 义务限定核对·依据或标准](条文补录10001.lean#L495) · [第 14 条 · 义务](行为规范004.lean#L666) · [第 15 条 · 条件义务](条文补录403.lean#L691) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1752) · [第 17 条 · 条件义务](条文补录403.lean#L704) · [第 18 条 · 数量下限](条文补录102.lean#L461) · [第 19 条 · 列举情形之一](条文补录303.lean#L568) · [第 20 条 · 条件义务](条文补录403.lean#L717) · [第 21 条 · 数量下限](条文补录102.lean#L474) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L1216) · [第 23 条 · 阶段义务](条文补录501.lean#L1510) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L1437) · [第 25 条 · 义务](行为规范004.lean#L670) · [第 26 条 · 列举情形之一](条文补录303.lean#L589) · [第 27 条 · 数量上限](条文补录102.lean#L491) · [第 28 条 · 义务](行为规范004.lean#L674) · [第 29 条 · 事后履责分支核对](条文补录3701.lean#L1230) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L906) · [第 31 条 · 任一情形](条文补录005.lean#L465) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L930) · [第 33 条 · 列举情形之一](条文补录303.lean#L608) · [第 34 条 · 义务](行为规范004.lean#L678) · [第 35 条 · 期限余量](数值规则.lean#L2015) · [第 36 条 · 义务](行为规范004.lean#L682) · [第 37 条 · 义务](行为规范004.lean#L686) · [第 38 条 · 所据情况和办理记录](条文补录10901.lean#L454) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L739) · [第 40 条 · 可选行为及其限定核对](条文补录7601.lean#L1500) · [第 41 条 · 何时开始施行](条文补录005.lean#L482) |
| [重庆市计算机信息系统安全保护条例](原文/重庆市计算机信息系统安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L191) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L386) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L1516) · [第 4 条 · 地域和事项](条文补录303.lean#L628) · [第 5 条 · 按引导语核对前两项义务](条文补录16301.lean#L1490) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L1338) · [第 7 条 · 两项禁止](条文补录602.lean#L1184) · [第 8 条 · 标准规范核对](条文补录1401.lean#L1326) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L472) · [第 10 条 · 直接禁止行为](条文补录1302.lean#L247) · [第 11 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L197) · [第 12 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L218) · [第 13 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L27) · [第 14 条 · 日数余量](条文补录005.lean#L495) · [第 15 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L516) · [第 16 条 · 数量下限](条文补录102.lean#L503) · [第 17 条 · 前件合读与选择办理](条文补录15302.lean#L1073) · [第 18 条 · 罚款区间](数值规则.lean#L2031) · [第 19 条 · 任一情形](条文补录005.lean#L509) · [第 20 条 · 罚款区间](条文补录005.lean#L525) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L620) · [第 22 条 · 刑事责任分支](条文补录1002.lean#L208) · [第 23 条 · 前件合读与选择办理](条文补录15302.lean#L1091) · [第 24 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L283) · [第 25 条 · 条内完整释义与用语一致性](条文补录19401.lean#L136) · [第 26 条 · 何时开始施行](条文补录14203.lean#L196) |
| [重庆市计量监督管理条例](原文/重庆市计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1781) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L320) · [第 3 条 · 直接负责事项](条文补录801.lean#L1871) · [第 4 条 · 直接负责事项](条文补录801.lean#L1886) · [第 5 条 · 义务](行为规范004.lean#L693) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L866) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1507) · [第 8 条 · 分句条件义务](条文补录602.lean#L1197) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L1128) · [第 10 条 · 条件义务](条文补录403.lean#L730) · [第 11 条 · 禁止行为](条文补录005.lean#L538) · [第 12 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1355) · [第 13 条 · 明示必要前提与行为顺序](条文补录23301.lean#L88) · [第 14 条 · 禁止行为](条文补录005.lean#L556) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L881) · [第 16 条 · 指定办理主体与事项](条文补录19601.lean#L51) · [第 17 条 · 并列行为核对](条文补录2301.lean#L922) · [第 18 条 · 日数余量](条文补录005.lean#L572) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L520) · [第 20 条 · 条件许可行为](条文补录902.lean#L103) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L369) · [第 22 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L177) · [第 23 条 · 规定要求核对](条文补录1401.lean#L1339) · [第 24 条 · 直接禁止行为](条文补录1302.lean#L260) · [第 25 条 · 条件义务](条文补录403.lean#L743) · [第 26 条 · 分句条件义务](条文补录602.lean#L1210) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L1323) · [第 28 条 · 按项核对办理规定](条文补录9301.lean#L947) · [第 29 条 · 对应履行行为与禁止行为](条文补录9501.lean#L159) · [第 30 条 · 如实提供](条文补录1202.lean#L1105) · [第 31 条 · 义务事项明示除外核对](条文补录8601.lean#L245) · [第 32 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L232) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L1772) · [第 34 条 · 完整前件与禁止分支](条文补录13201.lean#L487) · [第 35 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L380) · [第 36 条 · 义务](行为规范004.lean#L697) · [第 37 条 · 刑事责任分支](条文补录1002.lean#L221) · [第 38 条 · 罚款区间](条文补录005.lean#L585) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L1244) · [第 40 条 · 倍数罚款](条文补录102.lean#L514) · [第 41 条 · 罚款区间](数值规则.lean#L2048) · [第 42 条 · 罚款区间](条文补录005.lean#L602) · [第 43 条 · 罚款上限](条文补录102.lean#L530) · [第 44 条 · 法律行政法规转致](条文补录1002.lean#L234) · [第 45 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L708) · [第 46 条 · 刑事责任分支](条文补录1002.lean#L247) · [第 47 条 · 分项释义同一对象核对](条文补录9201.lean#L401) · [第 48 条 · 何时开始施行](条文补录14203.lean#L210) |
| [重庆市轨道交通条例](原文/重庆市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1796) · [第 2 条 · 地域和事项](条文补录303.lean#L644) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1352) · [第 4 条 · 义务](行为规范004.lean#L704) · [第 5 条 · 职责分工事项](条文补录801.lean#L1901) · [第 6 条 · 鼓励与支持事项](条文补录1502.lean#L124) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L923) · [第 8 条 · 义务](行为规范004.lean#L708) · [第 9 条 · 义务](行为规范004.lean#L712) · [第 10 条 · 条件下的两项义务](条文补录602.lean#L1223) · [第 11 条 · 义务](行为规范004.lean#L716) · [第 12 条 · 规定要求核对](条文补录1401.lean#L1365) · [第 13 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L249) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L385) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L153) · [第 16 条 · 阶段义务](条文补录501.lean#L1523) · [第 17 条 · 义务](行为规范004.lean#L720) · [第 18 条 · 并列时效核对](条文补录2301.lean#L936) · [第 19 条 · 条件下的两项义务](条文补录602.lean#L1236) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L1150) · [第 21 条 · 匹配关系核对](条文补录2701.lean#L779) · [第 22 条 · 条件义务](条文补录403.lean#L756) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L200) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L1258) · [第 25 条 · 义务](行为规范004.lean#L724) · [第 26 条 · 规定要求核对](条文补录1401.lean#L1378) · [第 27 条 · 统筹职责核对](条文补录2801.lean#L1092) · [第 28 条 · 分句明示机构与承办事项](条文补录16201.lean#L208) · [第 29 条 · 周期办理](条文补录1202.lean#L1118) · [第 30 条 · 义务](行为规范004.lean#L728) · [第 31 条 · 义务](行为规范004.lean#L732) · [第 32 条 · 义务](行为规范004.lean#L736) · [第 33 条 · 义务](行为规范004.lean#L740) · [第 34 条 · 义务](行为规范004.lean#L744) · [第 35 条 · 义务](行为规范004.lean#L748) · [第 36 条 · 义务](行为规范004.lean#L752) · [第 37 条 · 制定编制主体](条文补录2201.lean#L1494) · [第 38 条 · 义务](行为规范004.lean#L756) · [第 39 条 · 会同机构与办理环节](条文补录7501.lean#L146) · [第 40 条 · 义务](行为规范004.lean#L760) · [第 41 条 · 主体权利行使](条文补录902.lean#L116) · [第 42 条 · 按引导语核对前两项义务](条文补录16301.lean#L1524) · [第 43 条 · 分工和事项分别核对](条文补录6801.lean#L400) · [第 44 条 · 义务](行为规范004.lean#L764) · [第 45 条 · 义务](行为规范004.lean#L768) · [第 46 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L59) · [第 47 条 · 条件义务](条文补录403.lean#L769) · [第 48 条 · 禁止行为](条文补录005.lean#L619) · [第 49 条 · 禁止行为](条文补录005.lean#L637) · [第 50 条 · 直接禁止行为](条文补录1302.lean#L273) · [第 51 条 · 义务](行为规范004.lean#L772) · [第 52 条 · 义务](行为规范004.lean#L776) · [第 53 条 · 普遍禁止](条文补录702.lean#L105) · [第 54 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L232) · [第 55 条 · 加强工作力度核对](条文补录2801.lean#L1105) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L1532) · [第 57 条 · 擅自行为限制](条文补录1302.lean#L286) · [第 58 条 · 工作日数余量](条文补录005.lean#L661) · [第 59 条 · 并列行为核对](条文补录2301.lean#L950) · [第 60 条 · 明列依据与办理记录核对](条文补录7401.lean#L896) · [第 61 条 · 条件下的两项义务](条文补录602.lean#L1249) · [第 62 条 · 罚款区间](数值规则.lean#L2061) · [第 63 条 · 罚款区间](条文补录005.lean#L681) · [第 64 条 · 罚款上限](条文补录102.lean#L541) · [第 65 条 · 罚款上限](条文补录102.lean#L554) · [第 66 条 · 罚款区间](条文补录005.lean#L696) · [第 67 条 · 释义及其明列示例核对](条文补录9201.lean#L416) · [第 68 条 · 参照依据与可比性记录](条文补录13501.lean#L218) · [第 69 条 · 何时开始施行](条文补录14203.lean#L224) |
| [重庆市邮政条例](原文/重庆市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1841) · [第 2 条 · 地域和事项](条文补录303.lean#L843) · [第 3 条 · 纳入或列入事项](条文补录1602.lean#L1143) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L622) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L446) · [第 6 条 · 并列三项任务](条文补录1102.lean#L1586) · [第 7 条 · 并列两项任务](条文补录1102.lean#L1599) · [第 8 条 · 并列三项任务](条文补录1102.lean#L1612) · [第 9 条 · 义务](行为规范004.lean#L900) · [第 10 条 · 普遍禁止](条文补录702.lean#L131) · [第 11 条 · 纳入或列入事项](条文补录1602.lean#L1156) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L818) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L831) · [第 14 条 · 日数余量](条文补录005.lean#L1354) · [第 15 条 · 须事先取得批准](条文补录1302.lean#L429) · [第 16 条 · 义务](行为规范004.lean#L904) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L1371) · [第 18 条 · 并列义务](条文补录403.lean#L886) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L922) · [第 20 条 · 条件禁止](条文补录403.lean#L899) · [第 21 条 · 义务和义务分句分别核对](条文补录10301.lean#L412) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L987) · [第 23 条 · 义务](行为规范004.lean#L908) · [第 24 条 · 数量下限](条文补录102.lean#L632) · [第 25 条 · 日数余量](条文补录005.lean#L1368) · [第 26 条 · 日数余量](条文补录005.lean#L1382) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L1271) · [第 28 条 · 义务](行为规范004.lean#L912) · [第 29 条 · 义务](行为规范004.lean#L916) · [第 30 条 · 及时办理](条文补录1202.lean#L1222) · [第 31 条 · 义务](行为规范004.lean#L920) · [第 32 条 · 义务](行为规范004.lean#L924) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L1002) · [第 34 条 · 同句分段核对义务与禁止](条文补录13001.lean#L174) · [第 35 条 · 逐项禁令核对](条文补录4301.lean#L444) · [第 36 条 · 社会公开](条文补录1202.lean#L1235) · [第 37 条 · 明列依据与办理记录核对](条文补录7401.lean#L926) · [第 38 条 · 条件义务](条文补录403.lean#L912) · [第 39 条 · 书面方式](条文补录1202.lean#L1248) · [第 40 条 · 并列行为核对](条文补录2301.lean#L964) · [第 41 条 · 标准规范核对](条文补录1401.lean#L1443) · [第 42 条 · 分句条件禁止](条文补录602.lean#L1392) · [第 43 条 · 政策表述与事项](条文补录1902.lean#L209) · [第 44 条 · 直接禁止行为](条文补录1302.lean#L442) · [第 45 条 · 阶段义务](条文补录501.lean#L1601) · [第 46 条 · 支持事项](条文补录1502.lean#L152) · [第 47 条 · 日数余量](条文补录005.lean#L1396) · [第 48 条 · 依指定依据办理](条文补录1202.lean#L1261) · [第 49 条 · 单位和所属人员的关联身份](条文补录31801.lean#L81) · [第 50 条 · 义务](行为规范004.lean#L928) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L922) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L935) · [第 53 条 · 单类引用要求核对](条文补录5201.lean#L1017) · [第 54 条 · 期限余量](数值规则.lean#L2116) · [第 55 条 · 义务](行为规范004.lean#L932) · [第 56 条 · 罚款区间](条文补录005.lean#L1409) · [第 57 条 · 罚款区间](条文补录005.lean#L1422) · [第 58 条 · 罚款区间](条文补录005.lean#L1435) · [第 59 条 · 罚款区间](条文补录005.lean#L1451) · [第 60 条 · 罚款区间](条文补录005.lean#L1466) · [第 61 条 · 刑事责任分支](条文补录1002.lean#L299) · [第 62 条 · 处罚条件及认定核对](条文补录13701.lean#L533) · [第 63 条 · 刑事责任分支](条文补录1002.lean#L312) · [第 64 条 · 单类引用要求核对](条文补录5201.lean#L1032) · [第 65 条 · 何时开始施行](条文补录14203.lean#L280) |
| [重庆市铁路安全管理条例](原文/重庆市铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1856) · [第 2 条 · 地域和事项](条文补录303.lean#L918) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L639) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L938) · [第 5 条 · 纳入或列入事项](条文补录1602.lean#L1169) · [第 6 条 · 职责分工事项](条文补录801.lean#L1946) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L1596) · [第 8 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L96) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L1144) · [第 10 条 · 条件义务](条文补录403.lean#L925) · [第 11 条 · 义务](行为规范004.lean#L950) · [第 12 条 · 义务](行为规范004.lean#L954) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L962) · [第 14 条 · 并列行为核对](条文补录2301.lean#L978) · [第 15 条 · 明示前提的承办核对](条文补录10601.lean#L267) · [第 16 条 · 向字限定与同案行为核对](条文补录8101.lean#L476) · [第 17 条 · 依指定依据办理](条文补录1202.lean#L1300) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L975) · [第 19 条 · 清单禁止适用](条文补录2001.lean#L643) · [第 20 条 · 分句条件义务](条文补录602.lean#L1405) · [第 21 条 · 触发事实下的义务记录](条文补录12301.lean#L98) · [第 22 条 · 及时办理](条文补录1202.lean#L1313) · [第 23 条 · 单独分句中的禁止行为](条文补录16401.lean#L749) · [第 24 条 · 条件许可行为](条文补录902.lean#L194) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L314) · [第 26 条 · 条件许可行为](条文补录902.lean#L207) · [第 27 条 · 条件义务](条文补录403.lean#L938) · [第 28 条 · 义务](行为规范004.lean#L958) · [第 29 条 · 分句条件义务](条文补录602.lean#L1418) · [第 30 条 · 义务](行为规范004.lean#L962) · [第 31 条 · 建立或设立事项](条文补录1602.lean#L1182) · [第 32 条 · 义务](行为规范004.lean#L966) · [第 33 条 · 加强工作](条文补录1701.lean#L1468) · [第 34 条 · 条文主体的权限与职责类型](条文补录32402.lean#L8) · [第 35 条 · 义务](行为规范004.lean#L970) · [第 36 条 · 分项禁止](条文补录303.lean#L935) · [第 37 条 · 分句条件义务](条文补录602.lean#L1431) · [第 38 条 · 单独分句中的履行义务](条文补录16401.lean#L767) · [第 39 条 · 分句条件义务](条文补录602.lean#L1444) · [第 40 条 · 义务](行为规范004.lean#L974) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L402) · [第 42 条 · 会同职责核对](条文补录2801.lean#L1157) · [第 43 条 · 义务](行为规范004.lean#L978) · [第 44 条 · 义务](行为规范004.lean#L982) · [第 45 条 · 明示义务主体与共同条件](条文补录27201.lean#L156) · [第 46 条 · 义务](行为规范004.lean#L986) · [第 47 条 · 加强工作力度核对](条文补录2801.lean#L1170) · [第 48 条 · 责任转致核对](条文补录3301.lean#L180) · [第 49 条 · 罚款上限](条文补录102.lean#L673) · [第 50 条 · 罚款上限](条文补录102.lean#L684) · [第 51 条 · 罚款区间](条文补录005.lean#L1541) · [第 52 条 · 责令改正事项核对](条文补录8901.lean#L176) · [第 53 条 · 罚款区间](数值规则.lean#L2143) · [第 54 条 · 刑事责任分支](条文补录1002.lean#L325) · [第 55 条 · 刑事责任分支](条文补录1002.lean#L338) · [第 56 条 · 另有规定援引核对](条文补录8001.lean#L671) · [第 57 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L174) · [第 58 条 · 何时开始施行](条文补录005.lean#L1555) |
| [重庆市防汛抗旱条例](原文/重庆市防汛抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb) | 57 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 地域和事项](条文补录303.lean#L959) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L461) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L829) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L831) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 7 条 · 表彰适用对象核对](条文补录4801.lean#L177) · [第 8 条 · 同级机关与参照层级的匹配](条文补录30401.lean#L45) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L1612) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L1628) · [第 11 条 · 义务](行为规范004.lean#L1004) · [第 12 条 · 与字限定与同案行为核对](条文补录8101.lean#L491) · [第 13 条 · 会同办理](条文补录1202.lean#L1326) · [第 14 条 · 办理程度核对](条文补录2501.lean#L988) · [第 15 条 · 明确事项核对](条文补录3001.lean#L441) · [第 16 条 · 编制文件](条文补录1602.lean#L1195) · [第 17 条 · 明确事项核对](条文补录3001.lean#L454) · [第 18 条 · 条件义务](条文补录403.lean#L951) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L1235) · [第 20 条 · 加强工作](条文补录1701.lean#L1481) · [第 21 条 · 周期办理](条文补录1202.lean#L1339) · [第 22 条 · 阶段义务](条文补录501.lean#L1627) · [第 23 条 · 条件下的两项义务](条文补录602.lean#L1457) · [第 24 条 · 公示公开要求](条文补录2401.lean#L700) · [第 25 条 · 立即办理](条文补录1202.lean#L1352) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L1300) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L1146) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L844) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L1527) · [第 30 条 · 条件许可行为](条文补录902.lean#L220) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L1343) · [第 32 条 · 分句条件义务](条文补录602.lean#L1470) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L857) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L1361) · [第 35 条 · 条件义务](条文补录403.lean#L964) · [第 36 条 · 及时办理](条文补录1202.lean#L1365) · [第 37 条 · 阶段义务](条文补录501.lean#L1640) · [第 38 条 · 加强工作](条文补录1701.lean#L1494) · [第 39 条 · 并列两项任务](条文补录1102.lean#L1625) · [第 40 条 · 并列义务](条文补录403.lean#L977) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L419) · [第 42 条 · 根据实际情况办理](条文补录1801.lean#L870) · [第 43 条 · 前件合读与履行义务](条文补录15302.lean#L1379) · [第 44 条 · 分工和事项分别核对](条文补录6801.lean#L415) · [第 45 条 · 义务](行为规范004.lean#L1008) · [第 46 条 · 明示义务主体与共同条件](条文补录27201.lean#L177) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L1397) · [第 48 条 · 适用语境与履行义务](条文补录13801.lean#L1252) · [第 49 条 · 组织开展活动](条文补录1701.lean#L1507) · [第 50 条 · 首项核对列明范围](条文补录17501.lean#L474) · [第 51 条 · 罚款区间](条文补录005.lean#L1568) · [第 52 条 · 罚款区间](数值规则.lean#L2169) · [第 53 条 · 罚款区间](条文补录005.lean#L1583) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L767) · [第 55 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L29) · [第 56 条 · 条件许可行为](条文补录902.lean#L233) · [第 57 条 · 何时开始施行](条文补录14203.lean#L294) |
| [重庆市青年创业促进条例](原文/重庆市青年创业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L660) · [第 2 条 · 地域和事项](条文补录303.lean#L1047) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L476) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L237) · [第 5 条 · 遵守执行核对](条文补录3801.lean#L376) · [第 6 条 · 加强工作](条文补录1701.lean#L1520) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L161) · [第 8 条 · 开展活动](条文补录1701.lean#L1533) · [第 9 条 · 并列两项任务](条文补录1102.lean#L1677) · [第 10 条 · 建立或设立事项](条文补录1602.lean#L1234) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L883) · [第 12 条 · 条件许可行为](条文补录902.lean#L246) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L251) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 15 条 · 建立与健全事项](条文补录1602.lean#L1247) · [第 16 条 · 鼓励事项](条文补录1502.lean#L180) · [第 17 条 · 条件义务](条文补录403.lean#L1016) · [第 18 条 · 并列六项任务](条文补录1102.lean#L1690) · [第 19 条 · 并列三项任务](条文补录1102.lean#L1703) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L848) · [第 21 条 · 支持职责核对](条文补录2801.lean#L1183) · [第 22 条 · 在字限定与同案行为核对](条文补录8101.lean#L506) · [第 23 条 · 政策表述与事项](条文补录1902.lean#L265) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L279) · [第 25 条 · 义务](行为规范004.lean#L1081) · [第 26 条 · 条件许可行为](条文补录902.lean#L259) · [第 27 条 · 分句条件义务](条文补录602.lean#L1496) · [第 28 条 · 何时开始施行](条文补录005.lean#L1747) |
| [重庆市非物质文化遗产条例](原文/重庆市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1886) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 列明手段与对应事项核对](条文补录9001.lean#L176) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 5 条 · 纳入或列入事项](条文补录1602.lean#L1260) · [第 6 条 · 职责分工事项](条文补录801.lean#L1991) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L844) · [第 8 条 · 纳入或列入事项](条文补录1602.lean#L1273) · [第 9 条 · 机构身份与应办事项记录](条文补录14822.lean#L136) · [第 10 条 · 登记备案要求](条文补录2401.lean#L739) · [第 11 条 · 期限余量](数值规则.lean#L2208) · [第 12 条 · 条件义务](条文补录403.lean#L1029) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L1182) · [第 14 条 · 数量下限](条文补录102.lean#L765) · [第 15 条 · 数量下限](条文补录102.lean#L780) · [第 16 条 · 义务](行为规范004.lean#L1088) · [第 17 条 · 会同职责核对](条文补录2801.lean#L1196) · [第 18 条 · 会同办理许可核对](条文补录4401.lean#L172) · [第 19 条 · 条件义务](条文补录403.lean#L1042) · [第 20 条 · 分句条件义务](条文补录602.lean#L1509) · [第 21 条 · 可选行为及其限定核对](条文补录7601.lean#L1692) · [第 22 条 · 条件义务](条文补录403.lean#L1055) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L677) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L1708) · [第 25 条 · 分项义务](条文补录303.lean#L1064) · [第 26 条 · 分项义务](条文补录303.lean#L1084) · [第 27 条 · 逐项权利核对](条文补录4301.lean#L460) · [第 28 条 · 义务](行为规范004.lean#L1092) · [第 29 条 · 按项核对政策支持](条文补录9301.lean#L998) · [第 30 条 · 鼓励与支持事项](条文补录1502.lean#L194) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L1419) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L857) · [第 33 条 · 义务](行为规范004.lean#L1096) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L293) · [第 35 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L533) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L986) · [第 37 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L138) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L278) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L390) · [第 40 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L283) · [第 41 条 · 何时开始施行](条文补录14203.lean#L322) |
| [重庆市预算审查监督条例](原文/重庆市预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L678) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L193) · [第 3 条 · 原则适用核对](条文补录3801.lean#L390) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L280) · [第 5 条 · 条件许可行为](条文补录902.lean#L272) · [第 6 条 · 前件和对应事项之同时办理](条文补录19501.lean#L584) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L298) · [第 8 条 · 阶段义务](条文补录501.lean#L1679) · [第 9 条 · 并列行为核对](条文补录2301.lean#L1006) · [第 10 条 · 普遍禁止](条文补录702.lean#L144) · [第 11 条 · 并列义务](条文补录403.lean#L1068) · [第 12 条 · 并列行为核对](条文补录2301.lean#L1020) · [第 13 条 · 明确事项核对](条文补录3001.lean#L467) · [第 14 条 · 并列义务](条文补录403.lean#L1081) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L476) · [第 16 条 · 日数余量](条文补录005.lean#L1760) · [第 17 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 18 条 · 办理场合与履行记录](条文补录10701.lean#L1545) · [第 19 条 · 阶段义务](条文补录501.lean#L1692) · [第 20 条 · 日数余量](条文补录005.lean#L1776) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L961) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L1200) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L1832) · [第 24 条 · 报告报送要求](条文补录2401.lean#L752) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L1015) · [第 26 条 · 通知告知要求](条文补录2401.lean#L765) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L1001) · [第 28 条 · 期限余量](数值规则.lean#L2222) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L708) · [第 30 条 · 阶段义务](条文补录501.lean#L1705) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L1218) · [第 32 条 · 清单义务适用](条文补录2001.lean#L671) · [第 33 条 · 日数余量](条文补录005.lean#L1789) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L1236) · [第 35 条 · 清单义务适用](条文补录2001.lean#L685) · [第 36 条 · 条件下的两项义务](条文补录602.lean#L1522) · [第 37 条 · 条件下的两项义务](条文补录602.lean#L1535) · [第 38 条 · 分句条件义务](条文补录602.lean#L1548) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L781) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L795) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L403) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L501) · [第 43 条 · 授权范围和办理记录](条文补录10901.lean#L505) · [第 44 条 · 何时开始施行](条文补录14203.lean#L336) |
| [重庆火锅产业发展促进条例](原文/重庆火锅产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1931) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L515) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1508) · [第 4 条 · 直接负责事项](条文补录801.lean#L2036) · [第 5 条 · 义务](行为规范005.lean#L12) · [第 6 条 · 义务](行为规范005.lean#L16) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L690) · [第 8 条 · 并列四项任务](条文补录1102.lean#L1768) · [第 9 条 · 政策表述与事项](条文补录1902.lean#L307) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L1222) · [第 11 条 · 政策表述与事项](条文补录1902.lean#L321) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1440) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L335) · [第 14 条 · 义务与禁止](条文补录602.lean#L1678) · [第 15 条 · 义务](行为规范005.lean#L20) · [第 16 条 · 会同机构与办理环节](条文补录7501.lean#L161) · [第 17 条 · 政策表述与事项](条文补录1902.lean#L349) · [第 18 条 · 义务](行为规范005.lean#L24) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L363) · [第 20 条 · 并列五项任务](条文补录1102.lean#L1781) · [第 21 条 · 鼓励事项](条文补录1502.lean#L208) · [第 22 条 · 并列两项任务](条文补录1102.lean#L1794) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L1049) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L1290) · [第 25 条 · 鼓励事项](条文补录1502.lean#L222) · [第 26 条 · 加强工作](条文补录1701.lean#L1546) · [第 27 条 · 义务](行为规范005.lean#L28) · [第 28 条 · 何时开始施行](条文补录005.lean#L2094) |
| [重庆市人民代表大会常务委员会关于依法全力开展新冠肺炎疫情防控工作的决定](原文/重庆市人民代表大会常务委员会关于依法全力开展新冠肺炎疫情防控工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170be415b5172e4) | 待核 | [原文第 88 行](原文/重庆市人民代表大会常务委员会关于依法全力开展新冠肺炎疫情防控工作的决定.md?plain=1#L88) · [节选 · 行为要求](条文节选.lean#L8) |
| [重庆市人民代表大会常务委员会关于保障和促进统筹城乡综合配套改革试验工作的决定](原文/重庆市人民代表大会常务委员会关于保障和促进统筹城乡综合配套改革试验工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb70e23c5a) | 待核 | [原文第 37 行](原文/重庆市人民代表大会常务委员会关于保障和促进统筹城乡综合配套改革试验工作的决定.md?plain=1#L37) · [节选 · 自公布之日起算](条文节选.lean#L33) |
| [重庆市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整有关问题的决定](原文/重庆市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整有关问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016705afe65b1406) | 待核 | [原文第 22 行](原文/重庆市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整有关问题的决定.md?plain=1#L22) · [节选 · 原机关继续承担职责](条文节选.lean#L53) |
| [重庆市人民代表大会常务委员会关于黔江区享受有关民族优惠政策的决定](原文/重庆市人民代表大会常务委员会关于黔江区享受有关民族优惠政策的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800734d41c7) | 待核 | [原文第 21 行](原文/重庆市人民代表大会常务委员会关于黔江区享受有关民族优惠政策的决定.md?plain=1#L21) · [节选 · 民族优惠政策适用分支](条文节选.lean#L75) |
| [重庆市合同格式条款监督条例](原文/重庆市合同格式条款监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128798afd36bd) | 待核 | [原文第 134 行](原文/重庆市合同格式条款监督条例.md?plain=1#L134) · [节选 · 行为要求](条文节选.lean#L95) |
| [重庆市宗教事务条例](原文/重庆市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b72e0322022c3) | 待核 | [原文第 197 行](原文/重庆市宗教事务条例.md?plain=1#L197) · [节选 · 行为要求](条文节选.lean#L120) |
| [重庆市数据条例](原文/重庆市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffcc722391725) | 待核 | [原文第 42 行](原文/重庆市数据条例.md?plain=1#L42) · [节选 · 适用范围](条文节选.lean#L145) |
| [重庆市水利工程管理条例](原文/重庆市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5686b40630) | 待核 | [原文第 37 行](原文/重庆市水利工程管理条例.md?plain=1#L37) · [节选 · 适用范围](条文节选.lean#L165) |
