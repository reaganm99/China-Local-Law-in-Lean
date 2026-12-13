# 沈阳市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 69 件**　共归档 69 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 2,747 / 2,747 个可计条号，其中 2,678 条涉及具体规则，另有 69 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [沈阳历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd)

索引公布日 2009-08-11。

> 第一条　根据《中华人民共和国文物保护法》《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 条例制定依据 · 查看 Lean 形式化](沈阳历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例制定依据。列举文物保护法、城乡规划法与历史文化名城名镇名村保护条例，并结合本市实际。 -/
def heritageBasisCovered (firstBasis secondBasis localContext : Bool) : Bool :=
  firstBasis && secondBasis && localContext

theorem localContextRequired : heritageBasisCovered true true false = false := rfl

example : heritageBasisCovered true true true = true := rfl
example : heritageBasisCovered true false true = false := rfl
```

</details>

> 第十三条　历史文化名城保护的主要内容包括：历史城区、历史文化街区、历史建筑、历史文化名镇名村和非物质文化遗产等。

[第 13 条 · 主要保护内容中的具名类别 · 查看 Lean 形式化](沈阳历史文化名城保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要保护内容中的具名类别。历史城区、历史文化街区、历史建筑、历史文化名镇名村与非物质文化遗产均属所列类别。 -/
inductive HeritageCategory where
  | historicCityArea | historicDistrict | historicBuilding | historicTownOrVillage
  | intangibleHeritage | other

def expresslyListed : HeritageCategory → Bool
  | .other => false
  | _ => true

theorem intangibleHeritageListed : expresslyListed .intangibleHeritage = true := rfl

example : expresslyListed .historicDistrict = true := rfl
example : expresslyListed .other = false := rfl
```

</details>

> 第十五条　历史文化街区包括方城、慈恩寺、沈阳站---中山路---中山广场、铁西工人村等。方城历史文化街区保护范围是西顺城街、北顺城路、东顺城街、南顺城路以内的区域。慈恩寺历史文化街区保护范围是南至富教巷和般若寺巷、北至龙凤寺巷、东至大佛寺巷和慈恩寺东巷、西至大南街。沈阳站---中山路---中山广场历史文化街区保护范围是西至长大铁路、东至和平大街、中山路沿线南北各一个街区以及沈阳站、中山广场周边地区。铁西工人村历史文化街区保护范围是东至肇工街、南至南十一西路、西至重工街、北至南十西路。

[第 15 条 · 方城历史文化街区的保护范围 · 查看 Lean 形式化](沈阳历史文化名城保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 方城历史文化街区的保护范围。方城保护范围由西顺城街、北顺城路、东顺城街和南顺城路围合。 -/
def withinFangcheng (insideWest insideNorth insideEast insideSouth : Bool) : Bool :=
  insideWest && insideNorth && insideEast && insideSouth

theorem outsideNorthExcluded (west east south : Bool) :
    withinFangcheng west false east south = false := by
  cases west <;> rfl

example : withinFangcheng true true true true = true := rfl
example : withinFangcheng true true false true = false := rfl
```

</details>

> 第二十四条　历史建筑的所有权人应当按照保护规划和修缮标准的要求，负责历史建筑的维护和修缮。所有权人和管理人、使用人对维护、修缮义务另有约定的，从其约定。对于所有权人和管理人、使用人确不具备维护、修缮能力的历史建筑，市和区、县（市）人民政府应当采取措施进行保护。

[第 24 条 · 历史建筑权利人缺乏维护修缮能力时的政府责任 · 查看 Lean 形式化](沈阳历史文化名城保护条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑权利人缺乏维护修缮能力时的政府责任。所有权人和管理人、使用人均确不具备维护修缮能力时，市和区县政府应采取保护措施。 -/
def governmentProtectionRequired (ownerCan managerCan userCan : Bool) : Bool :=
  !(ownerCan || managerCan || userCan)

theorem managerCapacityPreventsFallback (owner user : Bool) :
    governmentProtectionRequired owner true user = false := by
  cases owner <;> rfl

example : governmentProtectionRequired false false false = true := rfl
example : governmentProtectionRequired false false true = false := rfl
```

</details>

### [沈阳市义务教育条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d)

索引公布日 2011-10-14。

> 第一条　根据《中华人民共和国义务教育法》和《辽宁省义务教育条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 条例制定依据 · 查看 Lean 形式化](沈阳市义务教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例制定依据。列举中华人民共和国义务教育法与辽宁省义务教育条例，并结合本市实际。 -/
def schoolBasisCovered (firstBasis secondBasis localContext : Bool) : Bool :=
  firstBasis && secondBasis && localContext

theorem localContextRequired : schoolBasisCovered true true false = false := rfl

example : schoolBasisCovered true true true = true := rfl
example : schoolBasisCovered true false true = false := rfl
```

</details>

> 第三十四条　学校、教师违反本条例第十八条规定，擅自违反课程设置规定和教育教学计划授课，利用假期、公休日、课余时间组织学生有偿补课或者讲新课的，体罚、变相体罚、侮辱、歧视学生的，由教育行政部门或者学校给予通报批评，并责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员给予行政处分。视情节对校长或者教师给予行政处分或者予以解聘。

[第 34 条 · 违规授课行为的行政处置 · 查看 Lean 形式化](沈阳市义务教育条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规授课行为的行政处置。擅自违反课程设置及教学计划授课，或在指定非上课时间组织有偿补课或讲新课，应通报批评并责令限期改正。 -/
def requiresCriticismAndCorrection
    (unauthorizedCurriculum outsideClass paidTutoring newLesson : Bool) : Bool :=
  unauthorizedCurriculum || (outsideClass && (paidTutoring || newLesson))

theorem unauthorizedCurriculumTriggersCorrection (outsideClass paidTutoring newLesson : Bool) :
    requiresCriticismAndCorrection true outsideClass paidTutoring newLesson = true := rfl

example : requiresCriticismAndCorrection false true false true = true := rfl
example : requiresCriticismAndCorrection false true false false = false := rfl
```

</details>

### [沈阳市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b)

索引公布日 2023-11-27，施行日 2024-01-01。

> 第二十四条　本市建设以舒心就业、幸福教育、健康沈阳、品质养老为主要内容的宜居宜业城市发展环境，持续改善生态环境质量，不断提升城市功能品质、服务品质、生态品质、文化品质。

[第 24 条 · 适宜工作和居住的营商环境建设 · 查看 Lean 形式化](沈阳市优化营商环境条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适宜工作和居住的营商环境建设。发展环境包括就业教育健康养老并持续提升生态和服务品质 -/
def businessEnvironmentCivicPriorities (employmentPriority educationPriority healthPriority elderCarePriority improvesEnvironment : Bool) : Bool :=
  employmentPriority && educationPriority && healthPriority && elderCarePriority && improvesEnvironment

theorem businessEnvironmentCivicPrioritiesBoundary :
    businessEnvironmentCivicPriorities true true true true true = true ∧ businessEnvironmentCivicPriorities true true true true false = false := by decide

example : businessEnvironmentCivicPriorities true true true true true = true := by decide
example : businessEnvironmentCivicPriorities true true true true false = false := by decide
```

</details>

> 第二十六条　市和区、县（市）人民政府及其有关主管部门应当根据市场主体需求整合政务服务事项，形成“一件事一次办”政务服务事项清单。
> 办理政务服务事项推行一次申办、当场办理、限时办结；采取集中办理、就近办理、网上办理、异地可办等方式提供便利化服务；根据需要为市场主体提供错时服务和个性化、定制化服务，不得增设政务服务事项的办理条件和环节，需要市场主体补正相关材料、手续的，应当一次性告知需要补正的内容。

[第 26 条 · 政务服务补正和办理限制 · 查看 Lean 形式化](沈阳市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务补正和办理限制。不得增设办理条件和环节，需要补正相关材料或者手续时应一次性告知补正内容。 -/
def ProcedureCompliant (addedCondition addedStep needsCorrection singleNotice : Prop) : Prop :=
  ¬ addedCondition ∧ ¬ addedStep ∧ (needsCorrection → singleNotice)

theorem noCorrectionNeededPreservesProcedureCompliance
    (addedCondition addedStep needsCorrection singleNotice : Prop)
    (hc : ¬ addedCondition) (hs : ¬ addedStep) (hn : ¬ needsCorrection) :
    ProcedureCompliant addedCondition addedStep needsCorrection singleNotice :=
  ⟨hc, hs, fun need => False.elim (hn need)⟩

example : ProcedureCompliant False False False False :=
  noCorrectionNeededPreservesProcedureCompliance False False False False id id id
example : ¬ ProcedureCompliant False False True False :=
  fun complies => complies.2.2 trivial
```

</details>

> 第三十六条　本市推行惠企政策“免申即享”模式，通过有关主管部门信息共享等方式，实现符合条件的企业免于申报、直接享受政策。
> 惠企政策应当由企业提出申请后方能享受的，市和区、县（市）有关主管部门应当公开申请条件，简化申报手续，实现一次申报、全程网办、快速兑现。

[第 36 条 · 须由企业申请的惠企政策 · 查看 Lean 形式化](沈阳市优化营商环境条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 须由企业申请的惠企政策。在政策须申请后方能享受时，主管部门应公开条件、简化手续并实现一次申报、全程网办和快速兑现。 -/
def ApplicationServiceCompliant
    (requiresApplication published simplified singleSubmission fullyOnline promptDelivery : Prop) :
    Prop :=
  requiresApplication → published ∧ simplified ∧ singleSubmission ∧ fullyOnline ∧ promptDelivery

theorem applicationPolicyFailsWithoutFullOnlineProcessing
    (requiresApplication published simplified singleSubmission fullyOnline promptDelivery : Prop)
    (application : requiresApplication) (missing : ¬ fullyOnline) :
    ¬ ApplicationServiceCompliant requiresApplication published simplified singleSubmission
        fullyOnline promptDelivery :=
  fun compliant => missing (compliant application).2.2.2.1

example : ApplicationServiceCompliant True True True True True True :=
  fun _ => ⟨trivial, trivial, trivial, trivial, trivial⟩
example : ¬ ApplicationServiceCompliant True True True True False True :=
  applicationPolicyFailsWithoutFullOnlineProcessing True True True True False True trivial id
```

</details>

> 第五十一条　制定与市场主体生产经营活动密切相关的地方性法规、政府规章、行政规范性文件，应当按照国家有关规定充分听取市场主体、行业协会商会等方面的意见建议；除依法需要保密外，应当向社会公开征求意见，并建立健全意见采纳情况反馈机制。

[第 51 条 · 制定与市场主体生产经营活动密切相关的规范 · 查看 Lean 形式化](沈阳市优化营商环境条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定与市场主体生产经营活动密切相关的规范。对三个法定文件类型建模。制定适用文件应充分听取相关方意见，依法需要保密的情形排除公开征求意见义务。模型仅核对听取意见与公开征求意见。 -/
inductive InstrumentKind where
  | localRegulation
  | governmentRule
  | administrativeNormativeDocument
  | other

def CoveredInstrument : InstrumentKind → Prop
  | .other => False
  | _ => True

def ConsultationCompliant (kind : InstrumentKind)
    (closelyRelated legallyConfidential heardStakeholders publicSolicitation : Prop) : Prop :=
  CoveredInstrument kind ∧ closelyRelated →
    heardStakeholders ∧ (¬ legallyConfidential → publicSolicitation)

theorem confidentialCoveredDraftMayMeetConsultationRequirements (kind : InstrumentKind)
    (closelyRelated legallyConfidential heardStakeholders publicSolicitation : Prop)
    (confidential : legallyConfidential) (heard : heardStakeholders) :
    ConsultationCompliant kind closelyRelated legallyConfidential heardStakeholders
      publicSolicitation :=
  fun _ => ⟨heard, fun notConfidential => False.elim (notConfidential confidential)⟩

example : ConsultationCompliant .localRegulation True True True False :=
  confidentialCoveredDraftMayMeetConsultationRequirements .localRegulation True True True False
    trivial trivial
example : ¬ ConsultationCompliant .governmentRule True False True False :=
  fun compliant => (compliant ⟨trivial, trivial⟩).2 id
```

</details>

### [沈阳市住房公积金管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831)

索引公布日 2003-12-15。

> 第六条　职工个人缴存的住房公积金和职工所在单位为职工缴存的住房公积金，属于职工个人所有。

[第 6 条 · 公积金个人所有权范围 · 查看 Lean 形式化](沈阳市住房公积金管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公积金个人所有权范围。职工个人缴存及单位为其缴存的公积金均归该职工个人 -/
inductive HousingContributionSource where
  | employee | employerForEmployee | other

def employeeOwnsHousingContribution (source : HousingContributionSource) (employeeIdentified : Bool) : Bool :=
  employeeIdentified && match source with
  | .employee | .employerForEmployee => true
  | .other => false

theorem employerHousingContributionOwnedByEmployee :
    employeeOwnsHousingContribution .employerForEmployee true = true := by decide

example : employeeOwnsHousingContribution .employee true = true := by decide
example : employeeOwnsHousingContribution .other true = false := by decide
```

</details>

> 第十二条　新参加工作的职工从参加工作的第二个月开始缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。单位新调入的职工从调入单位发放工资之日起缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。

[第 12 条 · 缴存开始条件与月缴存额 · 查看 Lean 形式化](沈阳市住房公积金管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缴存开始条件与月缴存额。新参加工作者自第二个月缴存，调入者自调入单位发放工资起缴存，月额按当月工资乘缴存比例计算 -/
def employmentContributionDue (transfer employerPaidWages : Bool) (employmentMonth : Nat) : Bool :=
  if transfer then employerPaidWages else decide (2 ≤ employmentMonth)

def monthlyContributionScaled (wage rateNumerator : Nat) : Nat := wage * rateNumerator

theorem newEmploymentSecondMonth :
    employmentContributionDue false true 1 = false ∧ employmentContributionDue false true 2 = true := by decide

example : employmentContributionDue true true 1 = true := by decide
example : employmentContributionDue true false 2 = false := by decide
example : monthlyContributionScaled 4000 1 = 400 * 10 := by decide
```

</details>

> 第十五条　职工按照市人民政府规定的最低工资标准领取工资的，职工个人可以免缴住房公积金，职工所在单位应当以市人民政府规定的最低工资标准为基数，按照规定的缴存比例为职工缴存住房公积金。

[第 15 条 · 领取市定最低工资时的公积金缴存 · 查看 Lean 形式化](沈阳市住房公积金管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 领取市定最低工资时的公积金缴存。领取市定最低工资时存在职工个人免缴选择，单位仍按该工资基数和规定比例为职工缴存。 -/
def minimumWageEmployerTerms (wage minimum prescribedRate : Nat)
    (_employeeWaives : Bool) : Option (Nat × Nat) :=
  if wage = minimum then some (minimum, prescribedRate) else none

theorem minimumWageEmployerTermsIndependentOfWaiver (wage minimum prescribedRate : Nat)
    (employeeWaives : Bool) (atMinimum : wage = minimum) :
    minimumWageEmployerTerms wage minimum prescribedRate employeeWaives =
      some (minimum, prescribedRate) := by
  simp [minimumWageEmployerTerms, atMinimum]

example : minimumWageEmployerTerms 2000 2000 5 true = some (2000, 5) := rfl
example : minimumWageEmployerTerms 2001 2000 5 true = none := rfl
```

</details>

### [沈阳市促进中小企业发展条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b)

国家库快照版本 4028abcc6127779301612800b6c2421b。

> 第一条　根据《中华人民共和国中小企业促进法》《辽宁省促进中小企业发展条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 条例制定依据 · 查看 Lean 形式化](沈阳市促进中小企业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例制定依据。列举中华人民共和国中小企业促进法与辽宁省促进中小企业发展条例，并结合本市实际。 -/
def enterpriseBasisCovered (firstBasis secondBasis localContext : Bool) : Bool :=
  firstBasis && secondBasis && localContext

theorem localContextRequired : enterpriseBasisCovered true true false = false := rfl

example : enterpriseBasisCovered true true true = true := rfl
example : enterpriseBasisCovered true false true = false := rfl
```

</details>

> 第十条　扶持中小企业发展专项资金主要用于扶持中小企业公共服务体系建设、信用担保体系建设、实施品牌发展战略、国际市场开拓和中小企业技术创新等事项。

[第 10 条 · 专项资金的具名主要用途 · 查看 Lean 形式化](沈阳市促进中小企业发展条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金的具名主要用途。公共服务体系、信用担保体系、品牌战略、国际市场开拓和技术创新均属具名主要用途。 -/
inductive FundingUse where
  | publicServices | creditGuarantees | brandStrategy | internationalMarkets
  | technicalInnovation | other

def mainUseExpresslyListed : FundingUse → Bool
  | .other => false
  | _ => true

theorem innovationListed : mainUseExpresslyListed .technicalInnovation = true := rfl

example : mainUseExpresslyListed .creditGuarantees = true := rfl
example : mainUseExpresslyListed .other = false := rfl
```

</details>

> 第二十条　具有本市户籍的城镇登记失业人员，大中专毕业生、外出务工返乡创业人员、军队退役人员、军人家属或者残疾人，在本市自主创业或者合伙经营，均可以向户籍所在地的区、县（市）就业服务机构申请小额担保贷款，对于从事微利项目的，由政府按照规定给予贴息支持。

[第 20 条 · 小额担保贷款申请与微利项目贴息 · 查看 Lean 形式化](沈阳市促进中小企业发展条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小额担保贷款申请与微利项目贴息。本市户籍的规定对象在本市自主创业或合伙经营，可向户籍地就业服务机构申请；微利项目按规定贴息。 -/
def canApply (localRegistration listedApplicant localStartup localPartnership : Bool) : Bool :=
  localRegistration && listedApplicant && (localStartup || localPartnership)

def interestSupport (canApplyUnderArticle lowProfit : Bool) : Bool :=
  canApplyUnderArticle && lowProfit

theorem localRegistrationRequired (listed startup partnership : Bool) :
    canApply false listed startup partnership = false := rfl

example : interestSupport (canApply true true false true) true = true := rfl
example : canApply true true false false = false := rfl
```

</details>

### [沈阳市公路路政管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1)

国家库快照版本 4028abcc612777930161285e7e251db1。

> 第十五条　除农业机械因当地田间作业需要在公路上短距离行驶外，铁轮车、履带车和其他可能损害公路路面的机具，不得在公路上行驶。确需行驶的，按照管理权限，经交通行政主管部门同意，采取有效的防护措施，并按照公安机关指定的时间、路线行驶。对公路造成损坏的，应当按照损坏程度给予补偿。

[第 15 条 · 可能损害公路路面的车辆机具通行 · 查看 Lean 形式化](沈阳市公路路政管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可能损害公路路面的车辆机具通行。按农业机械例外或确需通行的条件判断 -/
def mayTravel (localFarmShortTrip necessary approved hasProtection followsPoliceTime followsPoliceRoute : Bool) : Bool :=
  localFarmShortTrip || (necessary && approved && hasProtection && followsPoliceTime && followsPoliceRoute)

theorem travel_requires_protection_without_exception
    (necessary approved followsPoliceTime followsPoliceRoute : Bool) :
    mayTravel false necessary approved false followsPoliceTime followsPoliceRoute = false := by
  simp [mayTravel]

example : mayTravel true false false false false false = true := by decide
example : mayTravel false true true true true false = false := by decide
example : mayTravel false true true true true true = true := by decide
```

</details>

> 第二十二条　本条例所称公路两侧建筑控制区是指公路边沟外缘至两侧规定的范围内，除公路防护、养护需要外，禁止修建建筑物、地面构筑物和其他设施的区域。

[第 22 条 · 公路建筑控制区禁止建设及例外 · 查看 Lean 形式化](沈阳市公路路政管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路建筑控制区禁止建设及例外。公路边沟外缘起的法定范围内禁止条列建设，公路防护养护需要除外 -/
def roadsideConstructionControlBan (insideStatutoryRoadsideZone constructionOfListedStructure neededForRoadProtectionOrMaintenance : Bool) : Bool :=
  insideStatutoryRoadsideZone && constructionOfListedStructure && !neededForRoadProtectionOrMaintenance

theorem roadsideConstructionControlBanBoundary :
    roadsideConstructionControlBan true true false = true ∧ roadsideConstructionControlBan true true true = false := by decide

example : roadsideConstructionControlBan true true false = true := by decide
example : roadsideConstructionControlBan true true true = false := by decide
```

</details>

> 第四十三条　当事人对交通行政主管部门作出的行政处罚决定不服的，可以按照《中华人民共和国行政复议法》《中华人民共和国行政诉讼法》的规定申请行政复议或者提起行政诉讼，逾期不申请行政复议、不提起行政诉讼又不履行行政处罚决定的，由作出行政处罚决定的行政机关申请人民法院强制执行。

[第 43 条 · 交通行政处罚决定的强制执行申请 · 查看 Lean 形式化](沈阳市公路路政管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通行政处罚决定的强制执行申请。以逾期未申请复议、未提起诉讼且未履行处罚决定为条件 -/
def enforcementApplicationRequired (deadlinePassed reviewRequested lawsuitFiled complied : Bool) : Bool :=
  deadlinePassed && !reviewRequested && !lawsuitFiled && !complied

theorem lawsuit_precludes_application_under_article (deadlinePassed reviewRequested complied : Bool) :
    enforcementApplicationRequired deadlinePassed reviewRequested true complied = false := by
  simp [enforcementApplicationRequired]

example : enforcementApplicationRequired true false false false = true := by decide
example : enforcementApplicationRequired true true false false = false := by decide
example : enforcementApplicationRequired false false false false = false := by decide
```

</details>

### [沈阳市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e)

索引公布日 2010-10-26。

> 第二十条　违反本条例第十一条规定，养犬人未办理养犬许可证的，由公安机关责令限期补办，逾期仍未办理的，处五百元罚款；无证养犬的，没收其犬，可以并处五百元至二千元罚款。被没收的犬由公安机关在没收的行政处罚决定生效后依法处理。

[第 20 条 · 无证养犬的可并处罚款 · 查看 Lean 形式化](沈阳市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无证养犬的可并处罚款。适用于无证养犬，可以在没收之外并处五百元至二千元罚款 -/
def confiscationFinePermitted (unlicensedDogKeeping : Prop) (amount : Nat) : Prop :=
  unlicensedDogKeeping ∧ 500 ≤ amount ∧ amount ≤ 2000

theorem optional_fine_at_most_two_thousand (unlicensedDogKeeping : Prop) (amount : Nat)
    (permitted : confiscationFinePermitted unlicensedDogKeeping amount) : amount ≤ 2000 :=
  permitted.2.2

example : confiscationFinePermitted True 500 := by
  unfold confiscationFinePermitted
  decide
example : ¬ confiscationFinePermitted True 2001 := by
  unfold confiscationFinePermitted
  decide
example : ¬ confiscationFinePermitted False 500 := by
  unfold confiscationFinePermitted
  decide
```

</details>

### [沈阳市再生资源回收利用管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90)

索引公布日 2011-10-14。

> 第十二条　机关、团体、学校、幼儿园、医院、文物保护单位、公园、机场、军事重地等区域二百米内，一、二级街路两侧、运河明渠两岸及水源保护区内，不得设立再生资源回收站（点）。

[第 12 条 · 回收站点的民用选址限制 · 查看 Lean 形式化](沈阳市再生资源回收利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 回收站点的民用选址限制。以是否在原文列举的民用区域二百米内、一级或二级街路两侧、运河明渠两岸或者水源保护区内为判断条件。 -/
def civilianRecyclingStationBarred
    (withinListedCivilianBuffer alongFirstOrSecondGradeStreet
      alongOpenCanalBank inWaterSourceProtectionArea : Bool) : Bool :=
  withinListedCivilianBuffer || alongFirstOrSecondGradeStreet ||
    alongOpenCanalBank || inWaterSourceProtectionArea

theorem protectedWaterAreaBarsStation :
    civilianRecyclingStationBarred false false false true = true := rfl

example : civilianRecyclingStationBarred true false false false = true := rfl
example : civilianRecyclingStationBarred false false false false = false := rfl
```

</details>

### [沈阳市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff)

按索引 2025-04-01 公布版本，2025-05-01 施行。

> 第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 49 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](沈阳市制定地方性法规条例.lean#L13)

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

### [沈阳市劳动争议调解条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534)

索引公布日 2016-12-12。

> 第九条　企业劳动争议调解委员会由劳动者代表和企业代表组成，人数由双方协商确定。劳动者代表由工会成员担任或者由全体劳动者推举产生，企业代表由本企业负责人指定。推举或者指定的代表只能代表一方参加调解委员会。调解委员会主任由工会成员或者双方推举的人员担任。调解委员会的办事机构设在企业工会。
> 女性劳动者人数较多的企业，调解委员会中应当有女性劳动者代表。

[第 9 条 · 企业劳动争议调解委员会代表 · 查看 Lean 形式化](沈阳市劳动争议调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业劳动争议调解委员会代表。推举或指定的代表只能代表一方，女性劳动者人数较多的企业须有女性劳动者代表 -/
def representationRequirementsMet (manyWomenWorkers hasWomanWorkerRepresentative
    eachSelectedRepresentativeRepresentsOneSide : Prop) : Prop :=
  eachSelectedRepresentativeRepresentsOneSide ∧ (manyWomenWorkers → hasWomanWorkerRepresentative)

theorem women_representative_required (manyWomenWorkers hasWomanWorkerRepresentative
    eachSelectedRepresentativeRepresentsOneSide : Prop)
    (requirements : representationRequirementsMet manyWomenWorkers hasWomanWorkerRepresentative
      eachSelectedRepresentativeRepresentsOneSide)
    (many : manyWomenWorkers) : hasWomanWorkerRepresentative :=
  requirements.2 many

example : representationRequirementsMet True True True := by
  unfold representationRequirementsMet
  decide
example : ¬ representationRequirementsMet True False True := by
  unfold representationRequirementsMet
  decide
example : ¬ representationRequirementsMet False True False := by
  unfold representationRequirementsMet
  decide
```

</details>

> 第十七条　劳动争议调解组织不受理本条例第三条所列情形之外的争议事项以及处于仲裁、诉讼和劳动行政监察处理过程中的劳动争议事项的调解申请。

[第 17 条 · 劳动争议不受理情形 · 查看 Lean 形式化](沈阳市劳动争议调解条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动争议不受理情形。非第三条所列事项或已处于仲裁、诉讼、劳动监察的调解申请不予受理 -/
def laborDisputeMediationRejection (mediationApplication coveredByArticleThree arbitrationPending litigationPending laborInspectionPending : Bool) : Bool :=
  mediationApplication && (!coveredByArticleThree || arbitrationPending || litigationPending || laborInspectionPending)

theorem laborDisputeMediationRejectionBoundary :
    laborDisputeMediationRejection true true true true true = true ∧ laborDisputeMediationRejection false true true true true = false := by decide

example : laborDisputeMediationRejection true true true true true = true := by decide
example : laborDisputeMediationRejection false true true true true = false := by decide
```

</details>

### [沈阳市地铁建设与运营管理条例](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b)

索引公布日 2017-11-02，施行日 2018-01-01。

> 第十三条　与地铁配套的警务、消防、安防等设施项目应当与地铁工程同步规划建设、同步投入使用。

[第 13 条 · 地铁配套项目同步建设投用 · 查看 Lean 形式化](沈阳市地铁建设与运营管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地铁配套项目同步建设投用。条列配套项目须与地铁工程同步规划建设及同步投用 -/
def metroAncillaryProjectCoordination (listedMetroAncillaryProject coordinatedPlanningAndConstruction coordinatedUse : Bool) : Bool :=
  listedMetroAncillaryProject && coordinatedPlanningAndConstruction && coordinatedUse

theorem metroAncillaryProjectCoordinationBoundary :
    metroAncillaryProjectCoordination true true true = true ∧ metroAncillaryProjectCoordination true true false = false := by decide

example : metroAncillaryProjectCoordination true true true = true := by decide
example : metroAncillaryProjectCoordination true true false = false := by decide
```

</details>

> 第十六条　地铁工程建设涉及供电、供水、供气、排水、通信等管线以及其他相关设施和建（构）筑物的， 有关部门和产权单位应当根据地铁工程建设需要，及时向地铁建设单位提供档案资料，配合勘察、施工，避免造成损坏。

[第 16 条 · 限工程建设所涉管线、设施或建构筑物的相关部门和产权单位 · 查看 Lean 形式化](沈阳市地铁建设与运营管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限工程建设所涉管线、设施或建构筑物的相关部门和产权单位。依工程需要及时向地铁建设单位提供档案并配合勘察、施工。主体相关性、工程需要和及时性由外部认定，避免损坏作为条文目的 -/
def Article16 (involvesAssets archivesOnTime surveyCooperation constructionCooperation : Prop) : Prop :=
  involvesAssets → archivesOnTime ∧ surveyCooperation ∧ constructionCooperation

theorem article16_requires_survey_cooperation
    {involvesAssets archivesOnTime surveyCooperation constructionCooperation : Prop}
    (complies : Article16 involvesAssets archivesOnTime surveyCooperation constructionCooperation)
    (involves : involvesAssets) : surveyCooperation :=
  (complies involves).2.1

example : Article16 True True True True := by unfold Article16; decide
example : ¬ Article16 True True False True := by unfold Article16; decide
```

</details>

> 第二十条　地铁工程施工期间，公安机关交通管理部门应当会同建设、城建、交通等主管部门以及地铁建设单位制定交通疏解方案，避免或者减少因地铁工程施工对城市交通造成的影响。

[第 20 条 · 限地铁工程施工期间交通疏解方案的制定程序 · 查看 Lean 形式化](沈阳市地铁建设与运营管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限地铁工程施工期间交通疏解方案的制定程序。公安机关交通管理部门应会同列举的有关主管部门及地铁建设单位制定方案。施工状态、相关主管部门范围及会同事实由外部认定 -/
def Article20 (underConstruction planMade withAuthorities withConstructionUnit : Prop) : Prop :=
  underConstruction → planMade ∧ withAuthorities ∧ withConstructionUnit

theorem article20_requires_construction_unit
    {underConstruction planMade withAuthorities withConstructionUnit : Prop}
    (complies : Article20 underConstruction planMade withAuthorities withConstructionUnit)
    (active : underConstruction) : withConstructionUnit :=
  (complies active).2.2

example : Article20 True True True True := by unfold Article20; decide
example : ¬ Article20 True True True False := by unfold Article20; decide
```

</details>

### [沈阳市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143)

索引公布日 2011-06-10，施行日 2011-08-01。

> 第一条　根据《中华人民共和国城乡规划法》和《辽宁省实施〈中华人民共和国城乡规划法〉办法》，结合本市实际，制定本条例。

[第 1 条 · 条例制定依据 · 查看 Lean 形式化](沈阳市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例制定依据。列举中华人民共和国城乡规划法与辽宁省实施〈中华人民共和国城乡规划法〉办法，并结合本市实际。 -/
def planningBasisCovered (firstBasis secondBasis localContext : Bool) : Bool :=
  firstBasis && secondBasis && localContext

theorem localContextRequired : planningBasisCovered true true false = false := rfl

example : planningBasisCovered true true true = true := rfl
example : planningBasisCovered true false true = false := rfl
```

</details>

> 第十六条　山体、湖泊、湿地、景观河道等周边，应当预留绿化带、公共通道，控制视线通廊、水源保护区；周边建设项目的建筑高度、建筑体量应当予以控制，其建筑风格、建筑色彩应当与周边环境相协调。

[第 16 条 · 自然景观周边的建设项目控制 · 查看 Lean 形式化](沈阳市城乡规划条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自然景观周边的建设项目控制。周边建设项目应控制建筑高度和体量，并使建筑风格及色彩协调。 -/
def surroundingsCompliant (heightControlled bulkControlled styleMatches colorMatches : Bool) :
    Bool :=
  heightControlled && bulkControlled && styleMatches && colorMatches

theorem colorCoordinationRequired (height bulk style : Bool) :
    surroundingsCompliant height bulk style false = false := by
  cases height <;> cases bulk <;> cases style <;> rfl

example : surroundingsCompliant true true true true = true := rfl
example : surroundingsCompliant true false true true = false := rfl
```

</details>

### [沈阳市城市地下空间开发利用管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93)

索引公布日 2022-12-06，施行日 2023-01-01。

> 第二十一条　城市地下空间建设项目推广标准化设计、工厂化生产、装配化施工、信息化管理、智能化应用。

[第 21 条 · 城市地下空间建设项目的推广事项 · 查看 Lean 形式化](沈阳市城市地下空间开发利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市地下空间建设项目的推广事项。列举的五类措施受推广，项目类型作为输入。 -/
inductive ConstructionMeasure where
  | standardizedDesign
  | factoryProduction
  | assemblyConstruction
  | digitalManagement
  | intelligentApplications
  | other

def promotedForProject (urbanUnderground : Bool) (measure : ConstructionMeasure) : Bool :=
  urbanUnderground && (match measure with
    | .standardizedDesign | .factoryProduction | .assemblyConstruction
    | .digitalManagement | .intelligentApplications => true
    | .other => false)

theorem all_listed_measures_promoted_for_underground_projects :
    promotedForProject true .standardizedDesign = true ∧
    promotedForProject true .factoryProduction = true ∧
    promotedForProject true .assemblyConstruction = true ∧
    promotedForProject true .digitalManagement = true ∧
    promotedForProject true .intelligentApplications = true := by decide

example : promotedForProject true .assemblyConstruction = true := by decide
example : promotedForProject false .standardizedDesign = false := by decide
```

</details>

### [沈阳市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第一条　根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 制定依据 · 查看 Lean 形式化](沈阳市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。记录条文明列的两项制定依据。 -/
def namedBasesPresent (ecologyCode cityAppearanceRegulation : Bool) : Bool :=
  ecologyCode && cityAppearanceRegulation

theorem NamedBasesPresent : namedBasesPresent true true = true := by decide

example : namedBasesPresent true true = true := by decide
example : namedBasesPresent true false = false := by decide
```

</details>

> 第十二条　主要街道两侧和繁华地区的建筑物前，应当根据需要与可能，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界，除特殊情况外，不得设置实体围墙。

[第 12 条 · 建筑前分界 · 查看 Lean 形式化](沈阳市城市市容和环境卫生管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑前分界。主要街道两侧或繁华地区建筑前设置实体围墙须有特殊情况。 -/
def solidWallAllowed (mainStreet busyArea exceptional : Bool) : Bool :=
  !(mainStreet || busyArea) || exceptional

theorem SolidWallAllowed : solidWallAllowed true false true = true := by decide

example : solidWallAllowed true false true = true := by decide
example : solidWallAllowed false true false = false := by decide
```

</details>

### [沈阳市城市建设档案管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf)

索引公布日 2021-12-03，施行日 2022-01-01。

> 第十三条　下列城建档案应当向市城建档案馆或者区、县（市）城建档案馆（室）移交：
> （一）工业、民用建筑工程，市政基础设施工程，公用基础设施工程，交通基础设施工程，园林建设、风景名胜建设工程，市容环境卫生设施建设工程，城市防洪、抗震、人防工程，城市体检工程，除军事禁区和军事管理区以外的穿越市区的地下管线走向及有关隐蔽工程的位置图等各类城市建设工程档案；
> （二）建设系统各专业部门形成的业务管理和业务技术档案；
> （三）有关城市国土空间规划、建设及其管理的方针、政策、法规、计划方面的文件、科学研究成果和城市历史、自然、经济等方面的基础资料；
> （四）城市地下建（构）筑物、供水、排水、燃气、热力、电力、电信、有线电视等各类管线工程档案，以及地下管网普查、补测、补绘成果档案、地下专业管线图和地下管线信息系统动态数据；
> （五）其他具有保存价值的城市建设资料。

[第 13 条 · 城建档案行政移交义务的部分对象和接收机关 · 查看 Lean 形式化](沈阳市城市建设档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城建档案行政移交义务的部分对象和接收机关。对明确纳入的民用建筑工程档案、建设专业部门业务档案、城市建设规划管理资料及其他具有保存价值的城市建设资料，适用向市或区县（市）城建档案馆（室）移交的要求。 -/
inductive CivilArchiveRecord where
  | civilianBuildingProject
  | constructionDepartmentBusiness
  | planningOrManagementMaterial
  | otherConstructionMaterial
  deriving DecidableEq

inductive CivilArchiveRecipient where
  | municipalArchive
  | districtOrCountyArchive
  | other
  deriving DecidableEq

def civilArchiveTransferRequired (record : CivilArchiveRecord)
    (hasPreservationValue : Bool) : Bool :=
  match record with
  | .otherConstructionMaterial => hasPreservationValue
  | _ => true

def civilArchiveTransferSatisfies (record : CivilArchiveRecord)
    (hasPreservationValue : Bool) (recipient : CivilArchiveRecipient) : Bool :=
  civilArchiveTransferRequired record hasPreservationValue &&
    decide (recipient = .municipalArchive ∨ recipient = .districtOrCountyArchive)

theorem departmentRecordMayGoToDistrictArchive :
    civilArchiveTransferSatisfies .constructionDepartmentBusiness false
      .districtOrCountyArchive = true := by decide

example : civilArchiveTransferSatisfies .otherConstructionMaterial true .municipalArchive = true := by decide
example : civilArchiveTransferSatisfies .civilianBuildingProject true .other = false := by decide
example : civilArchiveTransferRequired .otherConstructionMaterial false = false := rfl
```

</details>

> 第二十五条　市城建档案馆和区、县（市）城建档案馆（室）应当配置适宜安全保管档案的专门库房，配备恒温、恒湿、防盗、防火、防虫、防磁、防尘、防有害生物和防污染等必要设施，确保城建档案的安全。

[第 25 条 · 城建档案专门库房和部分保管设施 · 查看 Lean 形式化](沈阳市城市建设档案管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城建档案专门库房和部分保管设施。城建档案馆（室）须配置适宜保管档案的专门库房，同时配备恒温、恒湿、防磁、防尘和防污染设施。 -/
def archiveEnvironmentalRequirementsMet
    (dedicatedSuitableStorage temperatureControl humidityControl
      magneticProtection dustProtection pollutionProtection : Bool) : Bool :=
  dedicatedSuitableStorage && temperatureControl && humidityControl &&
    magneticProtection && dustProtection && pollutionProtection

theorem missingHumidityControlFailsStorageRequirements :
    archiveEnvironmentalRequirementsMet true true false true true true = false := rfl

example : archiveEnvironmentalRequirementsMet true true true true true true = true := rfl
example : archiveEnvironmentalRequirementsMet false true true true true true = false := rfl
```

</details>

### [沈阳市城市房屋租赁管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa)

索引公布日 2007-10-22。

> 第五条　取得房屋所有权证明的城市房屋，方可出租。

[第 5 条 · 城市房屋出租的产权证明门槛 · 查看 Lean 形式化](沈阳市城市房屋租赁管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市房屋出租的产权证明门槛。取得房屋所有权证明才满足本条的出租前提 -/
def urbanRentalProofAccepted (isUrbanHouse hasOwnershipProof : Bool) : Bool :=
  isUrbanHouse && hasOwnershipProof

theorem ownershipProofNecessary (isUrbanHouse : Bool) :
    urbanRentalProofAccepted isUrbanHouse false = false := by
  cases isUrbanHouse <;> rfl
example : urbanRentalProofAccepted true true = true := rfl
example : urbanRentalProofAccepted true false = false := rfl
```

</details>

### [沈阳市城市机动车停车条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf)

索引公布日 2019-04-13，施行日 2019-05-01。

> 第十九条　设置道路停车泊位，应当征得公安机关交通管理部门同意，并且应当符合有关标准或者规范，不得擅自设置、损毁、撤除道路停车泊位。
> 设置道路停车泊位应当符合区域道路停车总量控制要求，与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应。
> 公安机关交通管理部门应当根据道路交通条件和道路停车需求变化，及时对道路停车泊位进行评估、调整。

[第 19 条 · 道路停车泊位设置 · 查看 Lean 形式化](沈阳市城市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路停车泊位设置。合并核对交通管理部门同意、标准规范和区域适配条件。 -/
def meetsRoadSpaceConditions (consent standards quota supply traffic capacity : Bool) : Bool :=
  consent && standards && quota && supply && traffic && capacity

theorem roadSpaceFailsWithoutConsent (standards quota supply traffic capacity : Bool) :
    meetsRoadSpaceConditions false standards quota supply traffic capacity = false := rfl

example : meetsRoadSpaceConditions true true true true true true = true := rfl
example : meetsRoadSpaceConditions true true false true true true = false := rfl
```

</details>

> 第三十五条　机动车应当在规定地点停放，临时停放不得妨碍其他车辆、行人通行。
> 禁止机动车在人行道、非机动车道、盲道、公交站点、消防通道内停放，依照规定施划的道路停车泊位除外。
> 停车人应当将车辆停放在泊位内，并且遵守停放方向、停放时段等规定；大、中型车辆不得在小型车泊位停放；超高、超宽、超长车辆以及装载易燃、易爆、易污染、有放射性等危险物品的车辆不得使用道路停车泊位停放。

[第 35 条 · 列举地点停车禁令 · 查看 Lean 形式化](沈阳市城市机动车停车条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举地点停车禁令。仅判断第二款列举地点的停车禁令，保留依规施划泊位例外。 -/
def triggersLocationBan (listedLocation dulyMarkedRoadSpace : Bool) : Bool :=
  listedLocation && !dulyMarkedRoadSpace

theorem markedSpaceExceptedFromLocationBan (listedLocation : Bool) :
    triggersLocationBan listedLocation true = false := by
  cases listedLocation <;> rfl

example : triggersLocationBan true false = true := rfl
example : triggersLocationBan true true = false := rfl
```

</details>

### [沈阳市城市社区建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68)

索引公布日 2022-10-12，施行日 2022-11-01。

> 第三十七条　本市行政区域内农村社区建设工作，由市人民政府参照本条例，结合农村社区实际情况，作出相应的规定。

[第 37 条 · 本市行政区域内农村社区建设规定的制定 · 查看 Lean 形式化](沈阳市城市社区建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内农村社区建设规定的制定。在本市行政区域内的农村社区建设事项上，市人民政府参照条例并结合农村社区实际制定规定。 -/
inductive RulemakingAuthority where
  | municipalPeopleGovernment | other

def ruralCommunityRuleConforms (authority : RulemakingAuthority)
    (inCity ruralCommunityConstruction refersToOrdinance reflectsLocalConditions : Bool) : Bool :=
  let municipal := match authority with
    | .municipalPeopleGovernment => true
    | .other => false
  municipal && inCity && ruralCommunityConstruction && refersToOrdinance && reflectsLocalConditions

theorem rural_community_rules_require_local_conditions (authority : RulemakingAuthority)
    (inCity ruralCommunityConstruction refersToOrdinance : Bool) :
    ruralCommunityRuleConforms authority inCity ruralCommunityConstruction refersToOrdinance false = false := by
  cases authority <;> simp [ruralCommunityRuleConforms]

example : ruralCommunityRuleConforms .municipalPeopleGovernment true true true true = true := by decide
example : ruralCommunityRuleConforms .other true true true true = false := by decide
```

</details>

### [沈阳市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45)

索引公布日 2023-08-06，施行日 2023-09-01。

> 第三十四条　确因抢险救灾需要砍伐、迁移、修剪树木的，抢险单位可以先行处理，但应当在抢险后四十八小时内向市或者区、县（市）城市绿化主管部门通报，并补办有关手续。

[第 34 条 · 抢险单位先行处理后的通报与补办 · 查看 Lean 形式化](沈阳市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抢险单位先行处理后的通报与补办。先行处理确因抢险救灾需要时，通报时限从抢险完成后计算，仍须补办手续。 -/
def meetsEmergencyFollowUp
    (competentAuthorityNotified : Bool) (elapsedHours : Nat) (formalitiesCompleted : Bool) : Bool :=
  decide (elapsedHours ≤ 48) && competentAuthorityNotified && formalitiesCompleted

theorem lateNoticeFailsEmergencyFollowUp (notified formalitiesCompleted : Bool)
    (elapsedHours : Nat) (late : 48 < elapsedHours) :
    meetsEmergencyFollowUp notified elapsedHours formalitiesCompleted = false := by
  have exceedsDeadline : ¬ elapsedHours ≤ 48 := Nat.not_le_of_gt late
  simp [meetsEmergencyFollowUp, exceedsDeadline]

example : meetsEmergencyFollowUp true 48 true = true := rfl
example : meetsEmergencyFollowUp true 48 false = false := rfl
example : meetsEmergencyFollowUp true 49 true = false := rfl
```

</details>

> 第三十八条　百年以上树龄的树木，稀有、珍贵树木，具有历史价值或者重要纪念意义的树木，均属古树名木。
> 树龄在三百年以上或者特别珍贵稀有，具有重要历史价值和纪念意义，重要科研价值的古树名木，为一级古树名木；其余古树名木，为二级古树名木。
> 树龄在八十年以上不足一百年的树木或者胸径八十厘米以上的树木为古树名木后备资源。

[第 38 条 · 古树名木及后备资源的年龄等级 · 查看 Lean 形式化](沈阳市城市绿化条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木及后备资源的年龄等级。百年以上树龄或具有列明特征的属于古树名木，三百年以上或具列明突出价值的属一级；八十年以上未满一百年或胸径达八十厘米的属后备范围 -/
def historicTreeRecognized (years : Nat) (listedValue : Bool) : Bool :=
  decide (100 ≤ years) || listedValue

def historicTreeFirstGrade (years : Nat) (listedValue exceptionalValue : Bool) : Bool :=
  historicTreeRecognized years listedValue && (decide (300 ≤ years) || exceptionalValue)

def historicTreeReserveCriteria (years trunkCm : Nat) : Bool :=
  decide ((80 ≤ years ∧ years < 100) ∨ 80 ≤ trunkCm)

theorem historicTreeAgeLimits :
    historicTreeRecognized 100 false = true ∧ historicTreeRecognized 99 false = false ∧
    historicTreeFirstGrade 300 false false = true ∧ historicTreeFirstGrade 299 false false = false ∧
    historicTreeReserveCriteria 80 79 = true := by decide

example : historicTreeReserveCriteria 79 80 = true := by decide
example : historicTreeReserveCriteria 79 79 = false := by decide
```

</details>

> 第四十二条　古树名木、古树名木后备资源已经死亡的，应当经市或者区、县（市）城市绿化主管部门确认，查明原因，明确责任并予以注销登记后，方可进行处理。

[第 42 条 · 已死亡古树名木及后备资源的处理 · 查看 Lean 形式化](沈阳市城市绿化条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已死亡古树名木及后备资源的处理。对已死亡且属于本条范围的对象，处理前须由主管部门确认，并查明原因、明确责任、注销登记。 -/
def meetsDeadTreeProcedure (confirmed causeKnown responsibilitySet deregistered : Bool) : Bool :=
  confirmed && causeKnown && responsibilitySet && deregistered

theorem deadTreeProcedureRequiresDeregistration (confirmed causeKnown responsibilitySet : Bool) :
    meetsDeadTreeProcedure confirmed causeKnown responsibilitySet false = false := by
  simp [meetsDeadTreeProcedure]

example : meetsDeadTreeProcedure true true true true = true := rfl
example : meetsDeadTreeProcedure true true true false = false := rfl
```

</details>

### [沈阳市城市道路管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e)

索引公布日 2017-10-24，施行日 2017-12-01。

> 第三十五条　新建、扩建、改建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；因特殊情况需要挖掘的，须按管理权限经市或者区、县（市）人民政府批准，并按规定标准三倍交纳道路挖掘修复费。

[第 35 条 · 城市道路保护期内挖掘 · 查看 Lean 形式化](沈阳市城市道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路保护期内挖掘。分别以交用后五年内及大修竣工后三年内认定保护期。期内因特殊情况挖掘须获有权政府批准，并三倍缴纳修复费 -/
def withinProtectionPeriod (withinFiveYearsOfDelivery withinThreeYearsOfOverhaul : Prop) : Prop :=
  withinFiveYearsOfDelivery ∨ withinThreeYearsOfOverhaul

def excavationMeetsArticle35 (protectedPeriod specialNeed competentGovernmentApproved : Prop)
    (standardFee paidFee : Nat) : Prop :=
  protectedPeriod → specialNeed ∧ competentGovernmentApproved ∧ paidFee = 3 * standardFee

theorem protected_road_excavation_requires_triple_fee (protectedPeriod specialNeed
    competentGovernmentApproved : Prop) (standardFee paidFee : Nat)
    (meets : excavationMeetsArticle35 protectedPeriod specialNeed competentGovernmentApproved
      standardFee paidFee) (inProtectionPeriod : protectedPeriod) : paidFee = 3 * standardFee :=
  (meets inProtectionPeriod).2.2

example : excavationMeetsArticle35 (withinProtectionPeriod False True) True True 100 300 := by
  unfold excavationMeetsArticle35 withinProtectionPeriod
  decide
example : ¬ excavationMeetsArticle35 True True False 100 300 := by
  unfold excavationMeetsArticle35
  decide
example : ¬ excavationMeetsArticle35 True True True 100 100 := by
  unfold excavationMeetsArticle35
  decide
```

</details>

> 第三十九条　违反本条例第十六条规定，擅自使用未经验收或验收不合格的城市道路的建设单位，由市政设施行政主管部门责令限期改正，给予警告，可以并处工程造价0.2％以上2％以下的罚款。

[第 39 条 · 擅自使用城市道路的建设单位可并处罚款 · 查看 Lean 形式化](沈阳市城市道路管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自使用城市道路的建设单位可并处罚款。适用于擅自使用未经验收或验收不合格道路，罚款可并处，限于工程造价百分之零点二至百分之二 -/
def roadUseFinePermitted (unauthorizedUse unaccepted failedAcceptance : Prop)
    (projectCost amount : Nat) : Prop :=
  unauthorizedUse ∧ (unaccepted ∨ failedAcceptance) ∧
    projectCost ≤ 500 * amount ∧ 50 * amount ≤ projectCost

theorem unauthorized_use_fine_within_upper_limit (unauthorizedUse unaccepted failedAcceptance : Prop)
    (projectCost amount : Nat)
    (permitted : roadUseFinePermitted unauthorizedUse unaccepted failedAcceptance projectCost amount) :
    50 * amount ≤ projectCost :=
  permitted.2.2.2

example : roadUseFinePermitted True True False 5000 10 := by
  unfold roadUseFinePermitted
  decide
example : ¬ roadUseFinePermitted True True False 5000 101 := by
  unfold roadUseFinePermitted
  decide
example : ¬ roadUseFinePermitted True False False 5000 100 := by
  unfold roadUseFinePermitted
  decide
```

</details>

### [沈阳市多规合一条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d)

索引公布日 2018-11-06，施行日 2018-12-01。

> 第九条　战略规划是国民经济和社会发展规划、城市总体规划、土地利用总体规划、环境保护规划等涉及空间的规划编制的基础和依据。

[第 9 条 · 空间规划的编制依据 · 查看 Lean 形式化](沈阳市多规合一条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 空间规划的编制依据。战略规划为经济社会发展城市土地环保等涉及空间的规划编制依据 -/
def strategicPlanningBasisApplies (planningCompilation spatialPlanning strategicPlanAsBasis : Bool) : Bool :=
  planningCompilation && spatialPlanning && strategicPlanAsBasis

theorem strategicPlanningBasisAppliesBoundary :
    strategicPlanningBasisApplies true true true = true ∧ strategicPlanningBasisApplies true true false = false := by decide

example : strategicPlanningBasisApplies true true true = true := by decide
example : strategicPlanningBasisApplies true true false = false := by decide
```

</details>

> 第十四条　一张蓝图是涉及空间的规划协同以及建设项目生成过程中各部门之间协调的基本依据。

[第 14 条 · 一张蓝图的协调适用领域 · 查看 Lean 形式化](沈阳市多规合一条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一张蓝图的协调适用领域。涉及空间的规划协同及生成建设项目时部门协调以一张蓝图为依据 -/
def unifiedBlueprintCoordinationApplies (unifiedBlueprint spatialPlanCoordination interagencyProjectCoordination : Bool) : Bool :=
  unifiedBlueprint && (spatialPlanCoordination || interagencyProjectCoordination)

theorem unifiedBlueprintCoordinationAppliesBoundary :
    unifiedBlueprintCoordinationApplies true true true = true ∧ unifiedBlueprintCoordinationApplies false true true = false := by decide

example : unifiedBlueprintCoordinationApplies true true true = true := by decide
example : unifiedBlueprintCoordinationApplies false true true = false := by decide
```

</details>

> 第二十六条　实行承诺制的审批事项，建设单位、代建单位、设计单位、施工单位以及相关中介机构（以下称建设项目参与者）应当作出符合审批要求的书面承诺。
> 建设项目参与者按照前款规定作出书面承诺后，审批部门可以直接作出审批决定。

[第 26 条 · 承诺制审批中的直接决定 · 查看 Lean 形式化](沈阳市多规合一条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承诺制审批中的直接决定。对实行承诺制的事项，项目参与者作出符合审批要求的书面承诺后，审批部门可以直接决定。 -/
def directDecisionPermitted (commitmentBased written meetsRequirements : Bool) : Bool :=
  commitmentBased && written && meetsRequirements

theorem directDecisionRequiresWrittenCommitment (commitmentBased meetsRequirements : Bool) :
    directDecisionPermitted commitmentBased false meetsRequirements = false := by
  simp [directDecisionPermitted]

example : directDecisionPermitted true true true = true := rfl
example : directDecisionPermitted true true false = false := rfl
```

</details>

> 第二十九条　建设项目生成与审批阶段，加盖有效电子签名的电子申请文书、电子审批文书与相应的纸质文书具有同等效力。法律、行政法规另有规定的，从其规定。
> 建设项目生成与审批阶段，相关建设项目参与者要求取得纸质审批决定文书的，审批部门应当出具。
> 5.  监督与责任

[第 29 条 · 电子文书同等效力 · 查看 Lean 形式化](沈阳市多规合一条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子文书同等效力。在建设项目生成与审批阶段，对加盖有效电子签名的电子申请或审批文书适用同等效力规则，法律或行政法规另有规定时从其规定。 -/
def defaultEquivalenceApplies (projectStage coveredDocument validSignature statutoryOverride : Bool) : Bool :=
  projectStage && coveredDocument && validSignature && !statutoryOverride

theorem statutoryOverrideDisplacesDefaultEquivalence (projectStage coveredDocument validSignature : Bool) :
    defaultEquivalenceApplies projectStage coveredDocument validSignature true = false := by
  simp [defaultEquivalenceApplies]

example : defaultEquivalenceApplies true true true false = true := rfl
example : defaultEquivalenceApplies true true true true = false := rfl
```

</details>

### [沈阳市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538)

索引公布日 2015-08-21。

> 第七条　市和区、县（市）人民政府应当建立和完善分性别统计指标体系，将教育、卫生和计划生育、人力资源和社会保障等相关部门的性别统计数据纳入指标体系，定期监测妇女发展状况，并作出科学评估。

[第 7 条 · 分性别统计 · 查看 Lean 形式化](沈阳市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分性别统计。指标体系须纳入相关部门性别统计数据，并定期监测和科学评估妇女发展状况 -/
def statisticalProcessComplete (departmentData regularMonitoring scientificEvaluation : Bool) : Bool :=
  departmentData && regularMonitoring && scientificEvaluation

theorem departmentDataAndMonitoringInsufficient (scientificEvaluation : Bool) :
    statisticalProcessComplete true true scientificEvaluation = scientificEvaluation := by
  cases scientificEvaluation <;> decide

example : statisticalProcessComplete true true true = true := by decide
example : statisticalProcessComplete true true false = false := by decide
```

</details>

> 第八条　市和区、县（市）、乡（镇）人民代表大会换届选举时，妇女代表候选人应当不低于提名人数的百分之二十八。

[第 8 条 · 人大换届候选人比例 · 查看 Lean 形式化](沈阳市妇女权益保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人大换届候选人比例。各列举层级人大换届选举时，妇女代表候选人不得低于提名总人数的百分之二十八 -/
def candidateShareMet (nominations womenCandidates : Nat) : Prop :=
  womenCandidates ≤ nominations ∧ 28 * nominations ≤ 100 * womenCandidates

theorem sevenOfTwentyFive (womenCandidates : Nat) :
    candidateShareMet 25 womenCandidates ↔ 7 ≤ womenCandidates ∧ womenCandidates ≤ 25 := by
  unfold candidateShareMet
  omega

example : candidateShareMet 25 7 := by unfold candidateShareMet; decide
example : ¬ candidateShareMet 25 6 := by unfold candidateShareMet; decide
```

</details>

> 第九条　市和区、县（市）人民政府领导成员中应当有一名以上的女性成员；其它国家机关领导成员中，应当有一定比例的女性成员。
> 社会团体、企业事业单位领导成员中，妇女应当有适当名额。
> 女性比较集中的单位和部门，领导成员中女性成员的比例应当适度提高。

[第 9 条 · 政府领导成员及女性集中单位 · 查看 Lean 形式化](沈阳市妇女权益保障条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府领导成员及女性集中单位。市和区、县（市）政府领导成员须至少有一名女性，女性较集中的单位和部门须适度提高领导成员中的女性比例 -/
def leadershipRequirements
    (coveredGovernment concentratedWorkforce : Bool) (womenLeaders : Nat)
    (appropriateIncrease : Bool) : Prop :=
  (coveredGovernment = true → 1 ≤ womenLeaders) ∧
    (concentratedWorkforce = true → appropriateIncrease = true)

theorem concentratedGovernmentLeadershipConditions (womenLeaders : Nat) (appropriateIncrease : Bool) :
    leadershipRequirements true true womenLeaders appropriateIncrease ↔
      1 ≤ womenLeaders ∧ appropriateIncrease = true := by
  simp [leadershipRequirements]

example : leadershipRequirements true true 1 true := by unfold leadershipRequirements; decide
example : ¬ leadershipRequirements true true 1 false := by unfold leadershipRequirements; decide
```

</details>

> 第十条　市和区、县（市）人民政府应当采取措施，对高中阶段家庭经济困难女生和残疾女生给予资助，保障女生不因家庭经济困难和个人生活困难辍学；保障未升入高中的女性在就业前接受必要的职业教育。

[第 10 条 · 教育资助与就业前职业教育 · 查看 Lean 形式化](沈阳市妇女权益保障条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育资助与就业前职业教育。高中阶段家庭经济困难女生或残疾女生适用资助要求，未升入高中的女性适用就业前必要职业教育保障 -/
inductive EducationStage where
  | inHighSchool
  | didNotEnterHighSchool
  | other

def educationSupport (stage : EducationStage) (economicHardship disabled : Bool) : Bool × Bool :=
  match stage with
  | .inHighSchool => (economicHardship || disabled, false)
  | .didNotEnterHighSchool => (false, true)
  | .other => (false, false)

theorem educationSupportRoutes (economicHardship disabled : Bool) :
    educationSupport .inHighSchool economicHardship disabled = (economicHardship || disabled, false) ∧
      educationSupport .didNotEnterHighSchool economicHardship disabled = (false, true) := by
  exact ⟨rfl, rfl⟩

example : educationSupport .inHighSchool false true = (true, false) := by decide
example : educationSupport .inHighSchool false false = (false, false) := by decide
example : educationSupport .didNotEnterHighSchool true true = (false, true) := by decide
```

</details>

### [沈阳市安全生产条例](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21)

索引公布日 2024-08-12，施行日 2024-10-01。

> 第十四条　市和区、县（市）人民政府及其有关部门对在以下方面取得显著成绩和重要贡献的单位和个人，按照规定给予表彰奖励：
> （一）改善安全生产条件；
> （二）防止生产安全事故发生；
> （三）如实并及时报告重大事故隐患或者举报安全生产违法行为；
> （四）及时妥当处置突发事件、参加抢险救护；
> （五）研究、推广和应用安全生产先进技术；
> （六）加强安全生产监督管理；
> （七）依法予以奖励的其他情形。

[第 14 条 · 限政府及有关部门对单位或个人的表彰奖励条件 · 查看 Lean 形式化](沈阳市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限政府及有关部门对单位或个人的表彰奖励条件。用穷举类型归纳七种依据。本模型以相应方面取得显著成绩和重要贡献及符合奖励规定为外部事实，不涉及所列活动的实施方法 -/
inductive Article14Ground
  | conditions | prevention | reporting | emergencyResponse | technology | supervision | otherLegal
  deriving DecidableEq

def Article14 (ground : Option Article14Ground)
    (significantAchievement importantContribution followsRules : Prop) : Prop :=
  ground.isSome = true ∧ significantAchievement ∧ importantContribution ∧ followsRules

theorem article14_requires_important_contribution {ground : Option Article14Ground}
    {significantAchievement importantContribution followsRules : Prop}
    (eligible : Article14 ground significantAchievement importantContribution followsRules) :
    importantContribution :=
  eligible.2.2.1

example : Article14 (some .supervision) True True True := by unfold Article14; decide
example : ¬ Article14 (some .supervision) True False True := by unfold Article14; decide
```

</details>

> 第三十二条　负有安全生产监督管理职责的部门在监督检查中，应当互相配合，实行联合检查；确需分别进行检查的，应当互通情况，发现存在的安全问题应当由其他有关部门进行处理的，应当及时移送其他有关部门并形成记录备查，接受移送的部门应当及时进行处理。

[第 32 条 · 限负有监督管理职责的部门在检查中的协调和移送程序 · 查看 Lean 形式化](沈阳市安全生产条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限负有监督管理职责的部门在检查中的协调和移送程序。通常互相配合并实行联合检查，确需分别检查时应互通情况；发现应由其他有关部门处理的问题时须及时移送、留存记录并由收件部门及时处理。检查需要、管辖和及时性由外部认定 -/
def Article32 (separateNeeded jointCooperation informationExchanged otherDepartmentHandles
    promptlyTransferred recordKept promptlyHandled : Prop) : Prop :=
  (¬ separateNeeded → jointCooperation) ∧
  (separateNeeded → informationExchanged) ∧
  (otherDepartmentHandles → promptlyTransferred ∧ recordKept ∧ promptlyHandled)

theorem article32_transfer_requires_record
    {separateNeeded jointCooperation informationExchanged otherDepartmentHandles
      promptlyTransferred recordKept promptlyHandled : Prop}
    (complies : Article32 separateNeeded jointCooperation informationExchanged
      otherDepartmentHandles promptlyTransferred recordKept promptlyHandled)
    (underOtherJurisdiction : otherDepartmentHandles) : recordKept :=
  (complies.2.2 underOtherJurisdiction).2.1

example : Article32 True False True True True True True := by unfold Article32; decide
example : ¬ Article32 True False True True True False True := by unfold Article32; decide
```

</details>

### [沈阳市志愿服务条例](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7)

索引公布日 2023-10-29，施行日 2023-12-01。

> 第十七条　志愿服务组织应当依法向社会招募志愿者，通过志愿服务信息平台或者其他方式向社会公告招募信息，公告的内容应当合法、真实、准确、完整，并告知志愿服务过程中可能发生的风险。

[第 17 条 · 志愿服务组织面向社会招募时的公告途径、内容和风险告知 · 查看 Lean 形式化](沈阳市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务组织面向社会招募时的公告途径、内容和风险告知。公告可经平台或其他方式，内容须合法、真实、准确、完整，并须告知可能发生的风险。依法招募的其他要求由外部事实输入。 -/
def recruitmentCompliant (lawfulRecruitment platform otherChannel lawful truthful accurate complete riskNotified : Bool) : Bool :=
  lawfulRecruitment && (platform || otherChannel) && lawful && truthful && accurate && complete && riskNotified

theorem recruitment_requires_risk_notice (r p o l t a c : Bool) :
    recruitmentCompliant r p o l t a c false = false := by
  simp [recruitmentCompliant]

example : recruitmentCompliant true false true true true true true true = true := by decide
example : recruitmentCompliant true true false true true false true true = false := by decide
```

</details>

### [沈阳市技术市场条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363)

国家库快照版本 4028abcc612777930161286473452363。

> 第三条　本条例所称技术贸易包括技术开发、技术转让、技术咨询、技术服务、技术进出口、技术投资、技术入股、技术承包、技术产权交易以及科技新产品的试产试销等。

[第 3 条 · 列举的技术贸易类型 · 查看 Lean 形式化](沈阳市技术市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的技术贸易类型。识别条文明列的活动 -/
def listedTechTrade (kind : String) : Bool :=
  ["开发", "转让", "咨询", "服务", "进出口", "投资", "入股", "承包", "产权交易", "科技新产品试产试销"].contains kind

theorem technologyImportExportIncluded : listedTechTrade "进出口" = true := by decide
example : listedTechTrade "科技新产品试产试销" = true := by decide
example : listedTechTrade "普通商品零售" = false := by decide
```

</details>

> 第十二条　从事技术贸易和技术贸易服务活动，应使用由市税务部门监制的技术贸易专用发票。

[第 12 条 · 发票要求 · 查看 Lean 形式化](沈阳市技术市场条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发票要求。技术贸易及技术贸易服务所用发票须为市税务部门监制的技术贸易专用发票 -/
def validTradeInvoice (special cityTaxSupervised : Bool) : Bool :=
  special && cityTaxSupervised

theorem unsupervisedInvoiceFails (special : Bool) : validTradeInvoice special false = false := by
  cases special <;> rfl
example : validTradeInvoice true true = true := rfl
example : validTradeInvoice false true = false := rfl
```

</details>

> 第十五条　对非法垄断技术、妨碍技术进步、侵害他人权益的技术合同，由市工商行政管理部门委托市技术市场管理部门作出结论后，再行处理。

[第 15 条 · 受规制技术合同的处理程序 · 查看 Lean 形式化](沈阳市技术市场条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受规制技术合同的处理程序。出现三项情形之一时市工商行政管理部门须委托市技术市场管理部门先作结论 -/
def requiredContractReferral (monopoly obstruction infringement : Bool) : Bool :=
  monopoly || obstruction || infringement

def contractHandlingSequence (monopoly obstruction infringement cityCommerceEntrusted priorMarketConclusion : Bool) : Bool :=
  !requiredContractReferral monopoly obstruction infringement ||
    (cityCommerceEntrusted && priorMarketConclusion)

theorem obstructionRequiresPriorConclusion (entrusted : Bool) :
    contractHandlingSequence false true false entrusted false = false := by
  cases entrusted <;> rfl
example : contractHandlingSequence true false false true true = true := rfl
example : contractHandlingSequence false false true false true = false := rfl
```

</details>

> 第十八条　经认定登记的技术合同，买方在三年内可从投产项目的新增利润中每年一次性提取3％至5％的费用，奖励实施该项目有贡献的科技人员。

[第 18 条 · 买方提取科技人员奖励的条件 · 查看 Lean 形式化](沈阳市技术市场条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 买方提取科技人员奖励的条件。经认定登记的合同买方可于前三年每年一次从投产项目新增利润提取百分之三至五并奖励有贡献的科技人员 -/
def techRewardWithdrawal (registered buyer newOperatingProfit contributor : Bool)
    (year pastWithdrawalsThisYear basisPoints : Nat) : Bool :=
  registered && buyer && newOperatingProfit && contributor &&
    decide (1 ≤ year ∧ year ≤ 3 ∧ pastWithdrawalsThisYear = 0 ∧
      300 ≤ basisPoints ∧ basisPoints ≤ 500)

theorem fourthYearOutsideWindow :
    techRewardWithdrawal true true true true 4 0 400 = false := by decide
example : techRewardWithdrawal true true true true 3 0 500 = true := by decide
example : techRewardWithdrawal true true true true 1 1 300 = false := by decide
example : techRewardWithdrawal true true true true 1 0 501 = false := by decide
```

</details>

### [沈阳市控制吸烟条例](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6)

索引公布日 2021-08-30，施行日 2021-10-01。

> 第十一条　任何人都有权对违反本条例的吸烟行为进行劝阻，都有权要求本条例第十条规定的管理者、经营者履行劝阻和制止义务，都有权对违反本条例规定的行为向相关主管部门投诉和举报。

[第 11 条 · 公众对违规吸烟的劝阻权及相关监督权 · 查看 Lean 形式化](沈阳市控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众对违规吸烟的劝阻权及相关监督权。任何人可以劝阻违规吸烟、要求第十条所列管理者或经营者履行义务，也可向相关主管部门投诉举报其他违反条例的行为。 -/
inductive SmokingOversightAction where
  | dissuadeSmoking
  | requestArticleTenDuty
  | complainOrReport
  deriving DecidableEq

def smokingOversightAllowed (action : SmokingOversightAction)
    (unlawfulSmoking otherViolation properRecipient : Bool) : Bool :=
  match action with
  | .dissuadeSmoking => unlawfulSmoking
  | .requestArticleTenDuty => properRecipient
  | .complainOrReport => (unlawfulSmoking || otherViolation) && properRecipient

theorem complaintAvailableForOtherViolation :
    smokingOversightAllowed .complainOrReport false true true = true := rfl

example : smokingOversightAllowed .dissuadeSmoking true false false = true := rfl
example : smokingOversightAllowed .complainOrReport true false false = false := rfl
example : smokingOversightAllowed .requestArticleTenDuty false false true = true := rfl
```

</details>

### [沈阳市政务数据资源共享开放条例](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8)

索引公布日 2020-08-14，施行日 2020-10-01。

> 第十一条　政务部门非涉密的政务信息系统应当通过本市电子政务外网承载，本部门已经建立的专网承载的非涉密政务信息系统应当迁移到本市电子政务外网。

[第 11 条 · 非涉密政务系统的统一承载职责 · 查看 Lean 形式化](沈阳市政务数据资源共享开放条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非涉密政务系统的统一承载职责。政务部门非涉密系统由市电子政务外网统一承载，既有部门专网承载的须迁移 -/
def nonClassifiedGovernmentSystemJurisdiction (governmentAgency classifiedSystem newGovernmentSystem systemOnAgencyDedicatedNetwork : Bool) : Bool :=
  governmentAgency && !classifiedSystem && (newGovernmentSystem || systemOnAgencyDedicatedNetwork)

theorem nonClassifiedGovernmentSystemJurisdictionBoundary :
    nonClassifiedGovernmentSystemJurisdiction true false true true = true ∧ nonClassifiedGovernmentSystemJurisdiction true true true true = false := by decide

example : nonClassifiedGovernmentSystemJurisdiction true false true true = true := by decide
example : nonClassifiedGovernmentSystemJurisdiction true true true true = false := by decide
```

</details>

> 第二十四条　政务数据资源按照是否可以开放，分为无条件开放、依申请开放和不予开放三种类型。

[第 24 条 · 开放类别及依申请条件 · 查看 Lean 形式化](沈阳市政务数据资源共享开放条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开放类别及依申请条件。政务数据分无条件开放、依申请开放及不予开放 -/
def governmentDataDisclosureClassification (governmentData nonOpen unconditionallyOpen applicationOpen requested : Bool) : Bool :=
  governmentData && !nonOpen && (unconditionallyOpen || (applicationOpen && requested))

theorem governmentDataDisclosureClassificationBoundary :
    governmentDataDisclosureClassification true false true true true = true ∧ governmentDataDisclosureClassification true true true true true = false := by decide

example : governmentDataDisclosureClassification true false true true true = true := by decide
example : governmentDataDisclosureClassification true true true true true = false := by decide
```

</details>

> 第二十五条　无条件开放类政务数据资源，政务部门应当按照政务数据资源开放目录，通过开放平台，以可机读标准格式主动向社会开放，公民、法人和其他组织无需申请即可以通过开放平台在线访问、获取。

[第 25 条 · 限已经归类为无条件开放的政务数据资源 · 查看 Lean 形式化](沈阳市政务数据资源共享开放条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限已经归类为无条件开放的政务数据资源。依目录主动经开放平台以可机读标准格式开放，并使公众无需申请即可在线访问和获取。资源分类及格式是否符合标准由外部认定 -/
def Article25 (unconditional followsCatalog viaOpenPlatform machineReadable proactive
    onlineAccessAndAcquisition noApplicationRequired : Prop) : Prop :=
  unconditional →
    followsCatalog ∧ viaOpenPlatform ∧ machineReadable ∧ proactive ∧
      onlineAccessAndAcquisition ∧ noApplicationRequired

theorem article25_requires_application_free_access
    {unconditional followsCatalog viaOpenPlatform machineReadable proactive
      onlineAccessAndAcquisition noApplicationRequired : Prop}
    (complies : Article25 unconditional followsCatalog viaOpenPlatform machineReadable proactive
      onlineAccessAndAcquisition noApplicationRequired)
    (openCategory : unconditional) : noApplicationRequired :=
  (complies openCategory).2.2.2.2.2

example : Article25 True True True True True True True := by unfold Article25; decide
example : ¬ Article25 True True True True True True False := by unfold Article25; decide
```

</details>

> 第二十七条　不予开放和依申请开放的政务数据资源，政务部门应当将不予开放和限制开放的相关依据向社会公开。

[第 27 条 · 限政务部门对不予开放和依申请开放数据资源的依据公开 · 查看 Lean 形式化](沈阳市政务数据资源共享开放条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限政务部门对不予开放和依申请开放数据资源的依据公开。相应开放分类由外部认定，所公开对象为不予开放或限制开放的相关依据 -/
def Article27 (closed onApplication closedBasisPublic restrictedBasisPublic : Prop) : Prop :=
  (closed → closedBasisPublic) ∧ (onApplication → restrictedBasisPublic)

theorem article27_application_category_requires_public_basis
    {closed onApplication closedBasisPublic restrictedBasisPublic : Prop}
    (complies : Article27 closed onApplication closedBasisPublic restrictedBasisPublic)
    (category : onApplication) : restrictedBasisPublic :=
  complies.2 category

example : Article27 False True False True := by unfold Article27; decide
example : ¬ Article27 False True True False := by unfold Article27; decide
```

</details>

### [沈阳市故宫、福陵和昭陵保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd)

国家库快照版本 4028abcc61277793016128022a9f43bd。

> 第一条　为加强对故宫、福陵和昭陵（以下简称"一宫两陵"）的保护，继承中华民族优秀历史文化遗产，根据《中华人民共和国文物保护法》和有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 保护对象和制定依据 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护对象和制定依据。加强故宫福陵昭陵保护并传承优秀历史文化，结合本市实际依据文物保护法等制定 -/
def palaceTombsLegislativePurpose (protectsPalaceAndBothTombs preservesCulturalHeritage underHeritageLaw reflectsLocalConditions : Bool) : Bool :=
  protectsPalaceAndBothTombs && preservesCulturalHeritage && underHeritageLaw && reflectsLocalConditions

theorem palaceTombsLegislativePurposeBoundary :
    palaceTombsLegislativePurpose true true true true = true ∧ palaceTombsLegislativePurpose true true true false = false := by decide

example : palaceTombsLegislativePurpose true true true true = true := by decide
example : palaceTombsLegislativePurpose true true true false = false := by decide
```

</details>

> 第二条　本条例适用于"一宫两陵"保护范围和建设控制地带内的文物保护工作。凡在"一宫两陵"保护范围和建设控制地带内，从事规划、建设以及进入"一宫两陵"参观、游览、考察或进行其他活动的单位和个人，均应遵守本条例。

[第 2 条 · 适用地域及活动主体 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用地域及活动主体。保护范围及建设控制地带的文物保护和列明活动适用条例 -/
def palaceTombsScope (withinProtectedArea withinConstructionControlArea heritageProtection planningConstructionOrVisit : Bool) : Bool :=
  (withinProtectedArea || withinConstructionControlArea) && (heritageProtection || planningConstructionOrVisit)

theorem palaceTombsScopeBoundary :
    palaceTombsScope true true true true = true ∧ palaceTombsScope true true false false = false := by decide

example : palaceTombsScope true true true true = true := by decide
example : palaceTombsScope true true false false = false := by decide
```

</details>

> 第四条　"一宫两陵"保护工作应当贯彻保护为主、抢救第一、合理利用、加强管理的方针。

[第 4 条 · 保护工作方针 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护工作方针。保护为主、抢救第一、合理利用和加强管理 -/
def heritageProtectionPrinciples (prioritizeProtection prioritizeRescue reasonableUse strengthenedManagement : Bool) : Bool :=
  prioritizeProtection && prioritizeRescue && reasonableUse && strengthenedManagement

theorem heritageProtectionPrinciplesBoundary :
    heritageProtectionPrinciples true true true true = true ∧ heritageProtectionPrinciples true true true false = false := by decide

example : heritageProtectionPrinciples true true true true = true := by decide
example : heritageProtectionPrinciples true true true false = false := by decide
```

</details>

> 第七条　"一宫两陵"保护管理机构及其工作人员应当严格执法，文明服务，提高保护管理的水平。

[第 7 条 · 管理机构和人员的执法服务义务 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理机构和人员的执法服务义务。保护管理机构及其工作人员应严格执法并文明服务 -/
def heritageAuthorityConduct (heritageAdministrationOrOfficer strictEnforcement courteousService : Bool) : Bool :=
  heritageAdministrationOrOfficer && strictEnforcement && courteousService

theorem heritageAuthorityConductBoundary :
    heritageAuthorityConduct true true true = true ∧ heritageAuthorityConduct true true false = false := by decide

example : heritageAuthorityConduct true true true = true := by decide
example : heritageAuthorityConduct true true false = false := by decide
```

</details>

> 第八条　一切机关、组织和个人都有依法保护"一宫两陵"的义务。

[第 8 条 · 保护义务的普遍主体范围 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护义务的普遍主体范围。机关、组织和个人对一宫两陵负有依法保护义务 -/
def heritageProtectionDuty (agency organization individual protectsPalaceOrTombs : Bool) : Bool :=
  (agency || organization || individual) && protectsPalaceOrTombs

theorem heritageProtectionDutyBoundary :
    heritageProtectionDuty true true true true = true ∧ heritageProtectionDuty true true true false = false := by decide

example : heritageProtectionDuty true true true true = true := by decide
example : heritageProtectionDuty true true true false = false := by decide
```

</details>

> 第九条　"一宫两陵"的保护范围划分为重点保护区和一般保护区。在"一宫两陵"的保护范围以外，划定建设控制地带。

[第 9 条 · 保护区域和建设控制地带 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域和建设控制地带。保护范围分重点和一般区，保护范围以外划定建设控制地带 -/
def heritageZoneLayout (keyProtectionArea generalProtectionArea constructionControlOutsideProtectionArea : Bool) : Bool :=
  keyProtectionArea && generalProtectionArea && constructionControlOutsideProtectionArea

theorem heritageZoneLayoutBoundary :
    heritageZoneLayout true true true = true ∧ heritageZoneLayout true true false = false := by decide

example : heritageZoneLayout true true true = true := by decide
example : heritageZoneLayout true true false = false := by decide
```

</details>

> 第十一条　福陵的重点保护区：红墙以内。福陵的一般保护区：红墙外，东、西、北各120米以内，南138米以内。福陵的建设控制地带：保护范围外北至公园围墙，东至公园围墙及该围墙至浑河北岸边线的延长线，西至三环高速公路，南至浑河北岸边线。在建设控制地带内，公园围墙内建设控制高度为6米以下；公园围墙外建筑物、构筑物的高度和建筑风格应与福陵风貌相协调。

[第 11 条 · 限福陵一般保护区的红墙外方向距离门槛 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限福陵一般保护区的红墙外方向距离门槛。东、西、北各至120米，南至138米，含边界。外部测绘输入先确定方向及红墙外位置，距离在模型中以整数厘米输入 -/
inductive FulingDirection
  | east | west | north | south

def Article11 (outsideRedWall : Bool) (direction : FulingDirection) (distanceCm : Nat) : Bool :=
  outsideRedWall && (match direction with
    | .east | .west | .north => decide (distanceCm ≤ 12000)
    | .south => decide (distanceCm ≤ 13800))

theorem article11_south_and_north_121m_differ :
    Article11 true .south 12100 = true ∧ Article11 true .north 12100 = false := by
  decide

example : Article11 true .south 13800 = true := by unfold Article11; decide
example : Article11 true .south 13801 = false := by unfold Article11; decide
```

</details>

> 第十四条　"一宫两陵"的文物维修工程必须依法上报批准，并由取得文物保护工程资质证书的单位承担。未经批准，任何单位和个人不得对"一宫两陵"进行修缮、复原等文物维修。对"一宫两陵"进行修缮、保养等文物维修必须遵守不改变文物原状的原则。

[第 14 条 · 限一宫两陵文物维修工程的批准、资质和维修原则 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限一宫两陵文物维修工程的批准、资质和维修原则。将依法上报批准、承接单位取得文物保护工程资质证书及保持文物原状分别作为外部事实 -/
def Article14Repair (approved qualified retainsOriginalState : Prop) : Prop :=
  approved ∧ qualified ∧ retainsOriginalState

theorem article14_repair_requires_qualified_contractor
    {approved qualified retainsOriginalState : Prop}
    (complies : Article14Repair approved qualified retainsOriginalState) : qualified :=
  complies.2.1

example : Article14Repair True True True := by unfold Article14Repair; decide
example : ¬ Article14Repair True False True := by unfold Article14Repair; decide
```

</details>

> 第十六条　在"一宫两陵"建设控制地带内进行建设工程，不得破坏"一宫两陵"的历史风貌；工程设计方案须经国务院文物行政部门同意后，依法报有关部门批准。

[第 16 条 · 限一宫两陵建设控制地带内工程对历史风貌的影响和方案审批 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限一宫两陵建设控制地带内工程对历史风貌的影响和方案审批。要求不破坏历史风貌，并由国务院文物行政部门先同意设计方案、其后依法报有关部门批准。区域、主体及依法报批事实由外部认定，时间用同一时间轴序号表示 -/
def Article16Construction (preservesHistoricalCharacter nationalConsent lawfulApproval : Prop)
    (consentTime approvalTime : Nat) : Prop :=
  preservesHistoricalCharacter ∧ nationalConsent ∧ lawfulApproval ∧ consentTime < approvalTime

theorem article16_requires_prior_design_consent
    {preservesHistoricalCharacter nationalConsent lawfulApproval : Prop}
    {consentTime approvalTime : Nat}
    (complies : Article16Construction preservesHistoricalCharacter nationalConsent lawfulApproval
      consentTime approvalTime) : consentTime < approvalTime :=
  complies.2.2.2

example : Article16Construction True True True 3 4 := by unfold Article16Construction; decide
example : ¬ Article16Construction True True True 3 3 := by unfold Article16Construction; decide
```

</details>

> 第十七条　在"一宫两陵"建设控制地带内，不得建设危及"一宫两陵"安全的设施，不得修建其风格、高度、体量、色调等与"一宫两陵"环境风貌不相协调的建筑物或构筑物。

[第 17 条 · 建设控制地带禁建条件 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带禁建条件。禁止危及一宫两陵安全的设施和与环境风貌不协调的建筑构筑物 -/
def heritageIncompatibleConstruction (withinConstructionControlArea unsafeFacility incompatibleStructure : Bool) : Bool :=
  withinConstructionControlArea && (unsafeFacility || incompatibleStructure)

theorem heritageIncompatibleConstructionBoundary :
    heritageIncompatibleConstruction true true true = true ∧ heritageIncompatibleConstruction false true true = false := by decide

example : heritageIncompatibleConstruction true true true = true := by decide
example : heritageIncompatibleConstruction false true true = false := by decide
```

</details>

> 第十八条　在"一宫两陵"保护范围和建设控制地带内，不得建设构成对"一宫两陵"及其环境污染的设施，不得进行可能影响"一宫两陵"安全及其污染环境的活动。

[第 18 条 · 禁止污染设施与危害活动 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止污染设施与危害活动。保护范围和建设控制地带不得建设污染设施或者进行可能影响安全及污染环境的活动 -/
def heritagePollutionProhibition (withinProtectedArea withinConstructionControlArea pollutingFacility environmentallyHarmfulOrUnsafeActivity : Bool) : Bool :=
  (withinProtectedArea || withinConstructionControlArea) && (pollutingFacility || environmentallyHarmfulOrUnsafeActivity)

theorem heritagePollutionProhibitionBoundary :
    heritagePollutionProhibition true true true true = true ∧ heritagePollutionProhibition true true false false = false := by decide

example : heritagePollutionProhibition true true true true = true := by decide
example : heritagePollutionProhibition true true false false = false := by decide
```

</details>

> 第二十条　因制作出版物、音像制品及经营需要而拍摄"一宫两陵"内景和外景活动的，必须依法履行报批手续。

[第 20 条 · 列明拍摄事项的报批 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明拍摄事项的报批。因制作出版物音像制品或经营需要拍摄一宫两陵内外景依法报批 -/
def commercialFilmApprovalRequired (shootsPalaceOrTombs publication audiovisualProduction businessPurpose : Bool) : Bool :=
  shootsPalaceOrTombs && (publication || audiovisualProduction || businessPurpose)

theorem commercialFilmApprovalRequiredBoundary :
    commercialFilmApprovalRequired true true true true = true ∧ commercialFilmApprovalRequired false true true true = false := by decide

example : commercialFilmApprovalRequired true true true true = true := by decide
example : commercialFilmApprovalRequired false true true true = false := by decide
```

</details>

> 第二十四条　未经允许，机动车辆不得在"一宫两陵"重点保护区内行驶。

[第 24 条 · 机动车在重点保护区内行驶权限 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L202)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车在重点保护区内行驶权限。未经允许机动车辆不得在一宫两陵重点保护区内行驶 -/
def vehicleEntryProhibited (motorVehicle drivesInKeyZone authorized : Bool) : Bool :=
  motorVehicle && drivesInKeyZone && !authorized

theorem vehicleEntryProhibitedBoundary :
    vehicleEntryProhibited true true false = true ∧ vehicleEntryProhibited true true true = false := by decide

example : vehicleEntryProhibited true true false = true := by decide
example : vehicleEntryProhibited true true true = false := by decide
```

</details>

> 第二十五条　凡申请在"一宫两陵"重点保护区内经营的单位和个人，应在征得"一宫两陵"行政主管部门同意后，依法办理相关手续。

[第 25 条 · 重点保护区经营手续的前置同意 · 查看 Lean 形式化](沈阳市故宫、福陵和昭陵保护条例.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区经营手续的前置同意。单位或个人申请在重点保护区经营，须在行政主管部门同意后依法办理 -/
def protectedZoneBusinessProcedure (appliesToOperate keyProtectionZone priorApprovalByHeritageAuthority proceduresCompleted : Bool) : Bool :=
  appliesToOperate && keyProtectionZone && priorApprovalByHeritageAuthority && proceduresCompleted

theorem protectedZoneBusinessProcedureBoundary :
    protectedZoneBusinessProcedure true true true true = true ∧ protectedZoneBusinessProcedure true true true false = false := by decide

example : protectedZoneBusinessProcedure true true true true = true := by decide
example : protectedZoneBusinessProcedure true true true false = false := by decide
```

</details>

### [沈阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895)

索引公布日 2020-04-01，施行日 2020-05-01。

> 第十九条　倡导和鼓励公民无偿献血和自愿捐献造血干细胞、遗体、人体器官。
> 无偿献血的公民及其配偶、父母和子女临床需要用血的，按照有关规定可以享受免交或者减交相关费用的待遇。

[第 19 条 · 无偿献血人及其配偶、父母、子女申请相关费用减免的行政待遇 · 查看 Lean 形式化](沈阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血人及其配偶、父母、子女申请相关费用减免的行政待遇。临床用血需要与有关规定允许减免均由外部事实输入，待遇为可依规享受。 -/
inductive FeeReliefRelation where
  | donor | spouse | parent | child | other

def feeReliefAvailable (relation : FeeReliefRelation)
    (unpaidDonation clinicalNeed regulationsAllow : Bool) : Bool :=
  let covered := match relation with
    | .donor | .spouse | .parent | .child => true
    | .other => false
  covered && unpaidDonation && clinicalNeed && regulationsAllow

theorem clinical_need_required_for_fee_relief (relation : FeeReliefRelation) (donation permitted : Bool) :
    feeReliefAvailable relation donation false permitted = false := by
  cases relation <;> simp [feeReliefAvailable]

example : feeReliefAvailable .parent true true true = true := by decide
example : feeReliefAvailable .other true true true = false := by decide
```

</details>

### [沈阳市档案管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad)

国家库快照版本 4028abcc612777930161285e7a511dad。

> 第三条　本条例所称档案，是指本市行政区域内的国家机构、社会组织以及个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会具有保存价值的各种文字、图表、音像等形式的历史记录。

[第 3 条 · 档案认定条件 · 查看 Lean 形式化](沈阳市档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案认定条件。本市行政区域内的有关主体在活动中直接形成且对国家和社会具有保存价值的历史记录符合档案定义 -/
def qualifiesAsArchive (inCity eligibleCreator directlyProduced preservationValue historicalRecord : Bool) : Bool :=
  inCity && eligibleCreator && directlyProduced && preservationValue && historicalRecord

theorem indirectRecordExcluded (inCity creator value record : Bool) :
    qualifiesAsArchive inCity creator false value record = false := by
  cases inCity <;> cases creator <;> rfl
example : qualifiesAsArchive true true true true true = true := rfl
example : qualifiesAsArchive true true true false true = false := rfl
```

</details>

### [沈阳市残疾人保障条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca)

索引公布日 2013-11-08，施行日 2014-05-01。

> 第六条　残疾人本人或者其法定监护人申请办理《中华人民共和国残疾人证》（以下简称残疾人证），应当向残疾人户口所在地的区、县（市）残疾人联合会提出申请。核发残疾人证，应当按照国家有关规定执行，免收证件工本费。贫困残疾人申请办理残疾人证的，其评定费由市和区、县（市）人民政府承担。

[第 6 条 · 残疾人证申请、核发与费用 · 查看 Lean 形式化](沈阳市残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 残疾人证申请、核发与费用。检验申请人、户口所在地残联、国家核发规定及两类费用。 -/
def disabilityCertificateProcedure (self legalGuardian domicileFederation
    nationalIssuanceRules certificateFeeWaived poor assessmentPaidByGovernments : Bool) : Bool :=
  (self || legalGuardian) && domicileFederation && nationalIssuanceRules &&
    certificateFeeWaived && (!poor || assessmentPaidByGovernments)

theorem nonDomicileApplicationFails (self guardian nationalRules feeWaived poor assessmentPaid : Bool) :
    disabilityCertificateProcedure self guardian false nationalRules feeWaived poor assessmentPaid = false := by
  simp [disabilityCertificateProcedure]

example : disabilityCertificateProcedure false true true true true true true = true := by decide
example : disabilityCertificateProcedure true false true true true true false = false := by decide
```

</details>

> 第十三条　考取普通高级中等学校、中等职业学校和高等院校的残疾学生及贫困残疾人家庭的学生，市和区、县（市）人民政府应当给予助学补贴。
> 参加高等教育自学考试、远程教育和成人高等教育并取得毕业证书的残疾学生及贫困残疾人家庭的学生，市和区、县（市）人民政府应当给予助学补贴。

[第 13 条 · 两款助学补贴条件 · 查看 Lean 形式化](沈阳市残疾人保障条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款助学补贴条件。属于残疾学生或贫困残疾人家庭学生，并考取列举学校，或者参加列举高等教育途径且取得毕业证书。 -/
def studentAidEligibility (disabledStudent poorDisabledHousehold listedAdmission
    listedHigherEducation graduationCertificate : Bool) : Bool :=
  (disabledStudent || poorDisabledHousehold) &&
    (listedAdmission || (listedHigherEducation && graduationCertificate))

theorem alternativeStudyRequiresGraduation (disabledStudent poorDisabledHousehold : Bool) :
    studentAidEligibility disabledStudent poorDisabledHousehold false true false = false := by
  simp [studentAidEligibility]

example : studentAidEligibility false true false true true = true := by decide
example : studentAidEligibility true false false true false = false := by decide
```

</details>

> 第十四条　国家机关、社会团体、企业事业单位和民办非企业单位应当按照不低于本单位上年度在职职工总数百分之一点七的比例安排残疾人就业，并为残疾人提供适当的工种和岗位。未达到规定比例的，应当按照其差额人数和本地区上一年度职工平均工资缴纳残疾人就业保障金。
> 对超过比例安排残疾人就业的用人单位，其超出比例安排的残疾人所缴纳养老、医疗、失业保险统筹部分，由市和区、县（市）人民政府给予社会保险补贴。

[第 14 条 · 第一款安排就业比例与保障金触发 · 查看 Lean 形式化](沈阳市残疾人保障条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款安排就业比例与保障金触发。以交叉相乘比较安排人数与上年度在职职工总数的千分之十七，检验列举用人单位是否低于比例。 -/
def employmentFundTriggered (coveredEmployer : Bool)
    (priorEmployees disabledEmployees : Nat) : Bool :=
  coveredEmployer && decide (1000 * disabledEmployees < 17 * priorEmployees)

theorem exactQuotaAvoidsShortfall (coveredEmployer : Bool) :
    employmentFundTriggered coveredEmployer 1000 17 = false := by
  cases coveredEmployer <;> decide

example : employmentFundTriggered true 1000 16 = true := by decide
example : employmentFundTriggered true 1000 17 = false := by decide
```

</details>

> 第二十八条　残疾人持残疾人证免费进入公共文化体育场所、风景区、公园，对盲人、双下肢残疾人、重度智力和精神残疾人，允许一名陪护人员免费进入上述场所。但上述场所举办商业性文体活动时除外。

[第 28 条 · 凭证免费入场和随行陪护限额 · 查看 Lean 形式化](沈阳市残疾人保障条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 凭证免费入场和随行陪护限额。持残疾人证进入所列场所免费，特定残疾人允许一名陪护免费；商业性文体活动除外 -/
def accessibleAdmissionFree (certificate listedVenue commercialEvent : Bool) : Bool :=
  certificate && listedVenue && !commercialEvent

def companionAdmissionFree (certificate listedVenue commercialEvent coveredDisability : Bool)
    (companionNumber : Nat) : Bool :=
  accessibleAdmissionFree certificate listedVenue commercialEvent && coveredDisability &&
    decide (companionNumber = 1)

theorem companionAdmissionLimit :
    companionAdmissionFree true true false true 1 = true ∧
    companionAdmissionFree true true false true 2 = false := by decide

example : accessibleAdmissionFree true true false = true := by decide
example : accessibleAdmissionFree true true true = false := by decide
```

</details>

### [沈阳市民用建筑节能条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc)

索引公布日 2009-03-02。

> 第一条　根据《中华人民共和国节约能源法》、国务院《民用建筑节能条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 制定依据 · 查看 Lean 形式化](沈阳市民用建筑节能条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。记录条文明列的两项制定依据。 -/
def namedBasesPresent (energyConservationLaw civilBuildingEnergyRegulation : Bool) : Bool :=
  energyConservationLaw && civilBuildingEnergyRegulation

theorem NamedBasesPresent : namedBasesPresent true true = true := by decide

example : namedBasesPresent true true = true := by decide
example : namedBasesPresent true false = false := by decide
```

</details>

> 第十五条　施工单位应当按照审查合格的施工图设计文件和民用建筑节能施工技术标准施工，不得擅自改变民用建筑节能设计，不得使用不符合施工图设计文件要求的墙体材料、保温材料、门窗、采暖制冷系统和照明设备等。

[第 15 条 · 施工单位 · 查看 Lean 形式化](沈阳市民用建筑节能条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工单位。施工须遵循审查合格的图纸及技术标准，并使用合规材料设备且不得擅改设计。 -/
def constructionConforms (approvedDrawings technicalStandards materialsConform unauthorizedChange : Bool) : Bool :=
  approvedDrawings && technicalStandards && materialsConform && !unauthorizedChange

theorem ConstructionConforms : constructionConforms true true true false = true := by decide

example : constructionConforms true true true false = true := by decide
example : constructionConforms true true true true = false := by decide
```

</details>

> 第二十九条　国家机关办公建筑、公共建筑所有权人、使用权人以及其委托的物业服务企业等应当根据能源消耗指标、用能系统特征制定相应的节能运行管理制度和操作规程，定期对建筑物用能系统进行维护、检修、监测及更新置换，保证用能系统的运行符合民用建筑节能强制性标准。

[第 29 条 · 机关办公建筑和公共建筑用能管理 · 查看 Lean 形式化](沈阳市民用建筑节能条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关办公建筑和公共建筑用能管理。管理主体依据能耗指标和系统特征制定制度及操作规程。 -/
def energyManagementDocumentsReady (consumptionIndicators systemFeatures managementRules procedures : Bool) : Bool :=
  consumptionIndicators && systemFeatures && managementRules && procedures

theorem EnergyManagementDocumentsReady : energyManagementDocumentsReady true true true true = true := by decide

example : energyManagementDocumentsReady true true true true = true := by decide
example : energyManagementDocumentsReady true false true true = false := by decide
```

</details>

### [沈阳市水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第三十六条　向水体排放含热废水，应当采取有效措施，保证水体的水温符合水生态环境质量标准，避免对珍稀濒危水生生物、水产资源造成危害。

[第 36 条 · 向水体排放含热废水时的水温保护要求 · 查看 Lean 形式化](沈阳市水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向水体排放含热废水时的水温保护要求。以有效措施、水温达标和避免危害为三个独立事实。 -/
def ThermalRequirements (effective temperatureMeetsStandard harmAvoided : Prop) : Prop :=
  effective ∧ temperatureMeetsStandard ∧ harmAvoided

theorem thermalDischargeFailsIfHarmNotAvoided
    (effective temperatureMeetsStandard harmAvoided : Prop)
    (h : ¬ harmAvoided) :
    ¬ ThermalRequirements effective temperatureMeetsStandard harmAvoided :=
  fun meets => h meets.2.2

example : ThermalRequirements True True True := ⟨trivial, trivial, trivial⟩
example : ¬ ThermalRequirements True True False :=
  thermalDischargeFailsIfHarmNotAvoided True True False id
```

</details>

### [沈阳市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
> 本市行政区域内的湿地主要包括：卧龙湖、仙子湖、獾子洞、辽河、浑河、蒲河等。

[第 3 条 · 湿地定义及本市主要湿地例示 · 查看 Lean 形式化](沈阳市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地定义及本市主要湿地例示。具有显著生态功能的常年或季节性积水地带或水域属于定义范围，但水田及用于养殖的人工水域和滩涂除外 -/
def qualifiesAsWetland (significantFunction standingWaterOrWaterbody perennialOrSeasonal paddy artificialAquacultureWaterOrFlat : Bool) : Bool :=
  significantFunction && standingWaterOrWaterbody && perennialOrSeasonal &&
    !paddy && !artificialAquacultureWaterOrFlat

def namedWetland (name : String) : Bool :=
  ["卧龙湖", "仙子湖", "獾子洞", "辽河", "浑河", "蒲河"].contains name

theorem paddyExcluded : qualifiesAsWetland true true true true false = false := rfl
example : qualifiesAsWetland true true true false false = true := rfl
example : qualifiesAsWetland true true true false true = false := rfl
example : namedWetland "卧龙湖" = true := by decide
```

</details>

> 第二十三条　区、县（市）自然资源主管部门应当加强湿地有害生物和野生动物疫源疫病防治工作，建立有害生物和野生动物疫病监测、预测和预报体系，制定有害生物防治和生态灾难应急预案。

[第 23 条 · 区县自然资源主管部门的体系及预案义务 · 查看 Lean 形式化](沈阳市湿地保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区县自然资源主管部门的体系及预案义务。专项工作应配套监测、预测、预报体系和有害生物防治及生态灾难应急预案 -/
def wetlandAdministrativePreparation
    (preventionWork monitored forecasted reported pestControlPlan ecologicalEmergencyPlan : Bool) : Bool :=
  preventionWork && monitored && forecasted && reported && pestControlPlan && ecologicalEmergencyPlan

theorem missingEcologicalEmergencyPlan :
    wetlandAdministrativePreparation true true true true true false = false := rfl
example : wetlandAdministrativePreparation true true true true true true = true := rfl
example : wetlandAdministrativePreparation true true true false true true = false := rfl
```

</details>

### [沈阳市献血条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8)

索引公布日 2024-12-12，施行日 2025-05-01。

> 第一条　为了保证医疗临床用血的需要和安全，保障献血者和用血者的身体健康，弘扬社会主义核心价值观，根据《中华人民共和国献血法》《辽宁省实施〈中华人民共和国献血法〉办法》等法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 制定依据 · 查看 Lean 形式化](沈阳市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。记录条文明列的两项制定依据。 -/
def namedBasesPresent (bloodDonationLaw provincialImplementationMeasures : Bool) : Bool :=
  bloodDonationLaw && provincialImplementationMeasures

theorem NamedBasesPresent : namedBasesPresent true true = true := by decide

example : namedBasesPresent true true = true := by decide
example : namedBasesPresent true false = false := by decide
```

</details>

> 第二条　本市行政区域内的献血、采血、供血、医疗临床用血及其相关监督管理活动，适用本条例。

[第 2 条 · 属地监督管理 · 查看 Lean 形式化](沈阳市献血条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地监督管理。本市行政区域内相关监督管理活动纳入适用范围。 -/
def localSupervisionCovered (insideCity relatedSupervision : Bool) : Bool :=
  insideCity && relatedSupervision

theorem LocalSupervisionCovered : localSupervisionCovered true true = true := by decide

example : localSupervisionCovered true true = true := by decide
example : localSupervisionCovered false true = false := by decide
```

</details>

> 第六条　沈阳中心血站（以下简称血站）是采集、提供临床用血的机构，是不以营利为目的的公益性组织，负责本市行政区域内献血者的招募、血液的采集与制备、临床用血供应、医疗用血的业务指导以及血液储存的质量控制等工作。

[第 6 条 · 机构属性与行政区域 · 查看 Lean 形式化](沈阳市献血条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构属性与行政区域。中心血站在本市行政区域内招募献血者，作为非营利公益组织。 -/
def centerRecruitmentRemit (centralStation nonprofitPublicInterest insideCity : Bool) : Bool :=
  centralStation && nonprofitPublicInterest && insideCity

theorem CenterRecruitmentRemit : centerRecruitmentRemit true true true = true := by decide

example : centerRecruitmentRemit true true true = true := by decide
example : centerRecruitmentRemit true true false = false := by decide
```

</details>

> 第十条　本市将献血工作纳入精神文明建设内容，作为评选文明单位的重要条件。

[第 10 条 · 文明单位评选 · 查看 Lean 形式化](沈阳市献血条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明单位评选。将献血工作纳入精神文明建设内容及文明单位评选条件。 -/
def donationRecognitionIncluded (inCivilizationWork inUnitSelection : Bool) : Bool :=
  inCivilizationWork && inUnitSelection

theorem DonationRecognitionIncluded : donationRecognitionIncluded true true = true := by decide

example : donationRecognitionIncluded true true = true := by decide
example : donationRecognitionIncluded true false = false := by decide
```

</details>

> 第十一条　本市加强与其他城市的献血工作合作，推动信息互联互通，强化在献血宣传动员、血液质量管理、输血医学研究、血液应急保障等方面的协同。

[第 11 条 · 城市间合作 · 查看 Lean 形式化](沈阳市献血条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市间合作。与其他城市开展献血工作合作并推动信息互通。 -/
def intercityInformationCooperation (intercityCooperation informationSharing : Bool) : Bool :=
  intercityCooperation && informationSharing

theorem IntercityInformationCooperation : intercityInformationCooperation true true = true := by decide

example : intercityInformationCooperation true true = true := by decide
example : intercityInformationCooperation true false = false := by decide
```

</details>

> 第十六条　血站采血前应当对献血者身份进行核对并进行登记。
> 血站采血前对献血者必须免费进行必要的健康检查并开展健康征询；身体状况不符合献血条件的，血站应当向其说明情况，不得采集血液。

[第 16 条 · 献血者身份登记 · 查看 Lean 形式化](沈阳市献血条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血者身份登记。对献血者须提前核对身份并登记。 -/
def donorIdentityRecorded (verified registered completedBeforeCollection : Bool) : Bool :=
  verified && registered && completedBeforeCollection

theorem DonorIdentityRecorded : donorIdentityRecorded true true true = true := by decide

example : donorIdentityRecorded true true true = true := by decide
example : donorIdentityRecorded true true false = false := by decide
```

</details>

> 第二十条　血站应当根据血液库存情况，结合采血量和临床用血需求量等因素，预测血液库存供应风险，并及时向市卫生健康主管部门报告。

[第 20 条 · 风险报告 · 查看 Lean 形式化](沈阳市献血条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风险报告。血站应当及时向市卫生健康主管部门报告供应风险。 -/
def supplyRiskReportProper (timely toMunicipalHealthDepartment : Bool) : Bool :=
  timely && toMunicipalHealthDepartment

theorem SupplyRiskReportProper : supplyRiskReportProper true true = true := by decide

example : supplyRiskReportProper true true = true := by decide
example : supplyRiskReportProper true false = false := by decide
```

</details>

> 第二十六条　献血者和造血干细胞捐献者用血享受下列待遇：
> （一）献血者自献血之日起五年内无偿使用血液，五年后无偿使用献血量等量的血液；
> （二）累计献血八百毫升以上的献血者，终生无偿使用血液；
> （三）单采血小板的献血者，终生无偿使用血液；
> （四）造血干细胞捐献者，终生无偿使用血液。

[第 26 条 · 献血者费用待遇 · 查看 Lean 形式化](沈阳市献血条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血者费用待遇。累计献血达到条文明示门槛的献血者享受终生无偿用血待遇。 -/
def lifetimeFeeBenefitByVolume (totalDonatedMl : Nat) : Bool :=
  800 ≤ totalDonatedMl

theorem LifetimeFeeBenefitByVolume : lifetimeFeeBenefitByVolume 800 = true := by decide

example : lifetimeFeeBenefitByVolume 800 = true := by decide
example : lifetimeFeeBenefitByVolume 799 = false := by decide
```

</details>

> 第二十七条　献血者的配偶和直系亲属，自献血之日起三个月后五年内无偿使用献血量等量的血液，如超出其献血用血，只收取用于血液采集、储存、分离、检验等费用。
> 造血干细胞捐献者的配偶、父母、子女，终生无偿使用合计不超过八百毫升的血液。

[第 27 条 · 造血干细胞捐献者亲属费用待遇 · 查看 Lean 形式化](沈阳市献血条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 造血干细胞捐献者亲属费用待遇。配偶、父母、子女享受终生合计八百毫升以内的无偿待遇。 -/
def relativeFeeBenefitWithinLimit (eligibleRelative : Bool) (familyTotalMl : Nat) : Bool :=
  eligibleRelative && decide (familyTotalMl ≤ 800)

theorem RelativeFeeBenefitWithinLimit : relativeFeeBenefitWithinLimit true 800 = true := by decide

example : relativeFeeBenefitWithinLimit true 800 = true := by decide
example : relativeFeeBenefitWithinLimit true 801 = false := by decide
```

</details>

> 第二十八条　本市对献血者和造血干细胞捐献者给予以下优待：
> （一）献血达二十次以上的献血者，免费游览市和区、县（市）人民政府定价管理的公园、景区；
> （二）献血达三十次以上的献血者，除享受前项优待外，免交市和区、县（市）人民政府举办的医疗机构普通门诊挂号费；
> （三）献血达四十次以上的献血者，除享受前两项优待外，免费乘坐市内线路的公共汽车和城市轨道交通工具；
> （四）荣获国家无偿献血奉献奖终身荣誉奖的献血者、造血干细胞捐献者，除享受前三项优待外，给予指定项目免费体检。
> 捐献全血每二百毫升或者单采血小板每一个治疗单位，按无偿献血一次计算。

[第 28 条 · 市内公共交通优待 · 查看 Lean 形式化](沈阳市献血条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市内公共交通优待。一般献血次数达到四十次时取得免费乘坐市内公交及城市轨道交通工具的资格。 -/
def localTransitBenefitByCount (donationCount : Nat) : Bool :=
  40 ≤ donationCount

theorem LocalTransitBenefitByCount : localTransitBenefitByCount 40 = true := by decide

example : localTransitBenefitByCount 40 = true := by decide
example : localTransitBenefitByCount 39 = false := by decide
```

</details>

> 第二十九条　除临床急救用血外，同等条件下医疗机构应当优先保障献血者及其配偶、直系亲属临床用血。

[第 29 条 · 临床用血优先资格 · 查看 Lean 形式化](沈阳市献血条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临床用血优先资格。非急救且同等条件下优先保障献血者及其配偶、直系亲属。 -/
def donorFamilyPriorityApplies (eligiblePerson equalConditions emergency : Bool) : Bool :=
  eligiblePerson && equalConditions && !emergency

theorem DonorFamilyPriorityApplies : donorFamilyPriorityApplies true true false = true := by decide

example : donorFamilyPriorityApplies true true false = true := by decide
example : donorFamilyPriorityApplies true true true = false := by decide
```

</details>

> 第三十条　献血者及其配偶、直系亲属的临床用血费用，凭有效身份证明、无偿献血证书、用血收费凭据和相关证明材料，由医疗机构通过用血费用减免平台直接核销。医疗机构暂不具备直接核销条件的，到血站进行核销。

[第 30 条 · 费用核销途径 · 查看 Lean 形式化](沈阳市献血条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用核销途径。证件和凭据齐备且医疗机构具备直接核销条件时，通过平台核销。 -/
def directFeeSettlementAvailable (identity donationCertificate paymentReceipt supportingMaterials institutionCanSettle : Bool) : Bool :=
  identity && donationCertificate && paymentReceipt && supportingMaterials && institutionCanSettle

theorem DirectFeeSettlementAvailable : directFeeSettlementAvailable true true true true true = true := by decide

example : directFeeSettlementAvailable true true true true true = true := by decide
example : directFeeSettlementAvailable true true true true false = false := by decide
```

</details>

> 第三十二条　血站违反有关操作规程和制度采集血液，由市卫生健康主管部门责令改正；给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。

[第 32 条 · 主管部门责令改正 · 查看 Lean 形式化](沈阳市献血条例.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门责令改正。血站违反规定时由市卫生健康主管部门责令改正。 -/
def collectionCorrectionOrderApplies (violation municipalHealthDepartment : Bool) : Bool :=
  violation && municipalHealthDepartment

theorem CollectionCorrectionOrderApplies : collectionCorrectionOrderApplies true true = true := by decide

example : collectionCorrectionOrderApplies true true = true := by decide
example : collectionCorrectionOrderApplies true false = false := by decide
```

</details>

> 第三十四条　市和区、县（市）卫生健康主管部门及其工作人员在献血、采血、供血、用血监督管理工作中，玩忽职守、滥用职权、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。

[第 34 条 · 监督管理失职处分 · 查看 Lean 形式化](沈阳市献血条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理失职处分。卫生健康主管部门及工作人员在相关监督中存在所列失职等行为时依法处分。 -/
def supervisoryDisciplineApplies (coveredActor coveredSupervision specifiedMisconduct : Bool) : Bool :=
  coveredActor && coveredSupervision && specifiedMisconduct

theorem SupervisoryDisciplineApplies : supervisoryDisciplineApplies true true true = true := by decide

example : supervisoryDisciplineApplies true true true = true := by decide
example : supervisoryDisciplineApplies true false true = false := by decide
```

</details>

### [沈阳市科学技术普及条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010)

国家库快照版本 4028abcc61277793016127fede744010。

> 第三条　本条例所称科学技术普及（以下简称科普），是指以提高公众科学文化素质为目的，用公众易于理解和接受的方式，将科学知识、科学精神、科学思想和科学方法向公众传播的行为。

[第 3 条 · 科普的法定定义 · 查看 Lean 形式化](沈阳市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普的法定定义。以提高公众科学文化素质为目的，采用公众易于理解和接受的方式，并向公众传播条文所列科学内容。 -/
def IsPopularization (literacyAim understandable acceptable publicScienceCommunication : Prop) :
    Prop :=
  literacyAim ∧ understandable ∧ acceptable ∧ publicScienceCommunication

theorem popularizationRequiresAcceptablePresentation
    (literacyAim understandable acceptable publicScienceCommunication : Prop)
    (h : ¬ acceptable) :
    ¬ IsPopularization literacyAim understandable acceptable publicScienceCommunication :=
  fun qualifies => h qualifies.2.2.1

example : IsPopularization True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩
example : ¬ IsPopularization True True False True :=
  popularizationRequiresAcceptablePresentation True True False True id
```

</details>

> 第八条　科普工作应面向全体市民，重点是青少年、农村干部群众、企业职工和各级领导干部。

[第 8 条 · 科普工作重点受众 · 查看 Lean 形式化](沈阳市科学技术普及条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普工作重点受众。科普面向全体市民，重点包括青少年、农村干部群众、企业职工和各级领导干部 -/
def scienceOutreachPriority (resident youngPerson ruralCadreOrResident enterpriseWorker leadingCadre : Bool) : Bool :=
  resident && (youngPerson || ruralCadreOrResident || enterpriseWorker || leadingCadre)

theorem scienceOutreachPriorityBoundary :
    scienceOutreachPriority true true true true true = true ∧ scienceOutreachPriority false true true true true = false := by decide

example : scienceOutreachPriority true true true true true = true := by decide
example : scienceOutreachPriority false true true true true = false := by decide
```

</details>

> 第二十三条　鼓励高等院校、科研机构、高新技术企业以及其他组织面向青少年开放实验室、研究场所、观测站、技术推广示范基地等，开展科普活动。

[第 23 条 · 向青少年开放场所开展科普的鼓励 · 查看 Lean 形式化](沈阳市科学技术普及条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向青少年开放场所开展科普的鼓励。鼓励列明主体向青少年开放科研及示范场所并开展科普活动 -/
def youthScienceVenueAccessEncouraged (eligibleInstitution listedScienceVenue youthAccess outreachActivity : Bool) : Bool :=
  eligibleInstitution && listedScienceVenue && youthAccess && outreachActivity

theorem youthScienceVenueAccessEncouragedBoundary :
    youthScienceVenueAccessEncouraged true true true true = true ∧ youthScienceVenueAccessEncouraged true true true false = false := by decide

example : youthScienceVenueAccessEncouraged true true true true = true := by decide
example : youthScienceVenueAccessEncouraged true true true false = false := by decide
```

</details>

> 第二十八条　专门从事科普工作的人员及中小学科技辅导教师为专职科普工作者。其他从事科普工作的人员为兼职科普工作者。

[第 28 条 · 专职科普工作者定义 · 查看 Lean 形式化](沈阳市科学技术普及条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专职科普工作者定义。专门从事科普者和中小学科技辅导教师归专职 -/
def fullTimeOutreachWorker (dedicatedOutreachWorker primarySecondaryScienceAdviser : Bool) : Bool :=
  dedicatedOutreachWorker || primarySecondaryScienceAdviser

theorem fullTimeOutreachWorkerBoundary :
    fullTimeOutreachWorker true true = true ∧ fullTimeOutreachWorker false false = false := by decide

example : fullTimeOutreachWorker true true = true := by decide
example : fullTimeOutreachWorker false false = false := by decide
```

</details>

> 第二十九条　科普工作者享有下列权利：（一）依法创办或者参加科普组织，自主开展科普活动；（二）向有关部门申请科普项目经费；（三）专职科普工作者按照有关规定参加相应系列的专业技术职称评审时，其科普著作、论文和其他科普优秀成果，应当作为晋升专业技术职称的依据之一；兼职科普工作者的科普著作、论文和其他科普优秀成果，应当作为晋升专业技术职称的参考条件；（四）参加专业技术培训，提高工作水平；（五）向有关部门提出科普工作意见和建议。

[第 29 条 · 第三项专职科普工作者职称评审 · 查看 Lean 形式化](沈阳市科学技术普及条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项专职科普工作者职称评审。在按规定参加相应系列评审、成果属于列举范围的条件下，专职人员的成果应列为晋升依据之一。兼职人员适用该项另列的参考条件。 -/
def FullTimeAchievementBasisRequired (fullTime relevantReview coveredAchievement : Prop) :
    Prop :=
  fullTime ∧ relevantReview ∧ coveredAchievement

theorem fullTimeAchievementRuleRequiresCoveredAchievement
    (fullTime relevantReview coveredAchievement : Prop) (h : ¬ coveredAchievement) :
    ¬ FullTimeAchievementBasisRequired fullTime relevantReview coveredAchievement :=
  fun applies => h applies.2.2

example : FullTimeAchievementBasisRequired True True True :=
  ⟨trivial, trivial, trivial⟩
example : ¬ FullTimeAchievementBasisRequired True True False :=
  fullTimeAchievementRuleRequiresCoveredAchievement True True False id
```

</details>

> 第三十四条　科普场所开展科普活动按文化事业管理，可获得专项经费资助和活动经费；接受合法捐赠；申请科普专题项目。

[第 34 条 · 科普场所可取得资助捐赠和申请项目 · 查看 Lean 形式化](沈阳市科学技术普及条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普场所可取得资助捐赠和申请项目。开展科普活动的场所按文化事业管理，可获得经费、接受合法捐赠或申请专题项目 -/
def scienceVenueSupport (scienceOutreachVenue outreachActivity earmarkedSupport lawfulDonation projectApplication : Bool) : Bool :=
  scienceOutreachVenue && outreachActivity && (earmarkedSupport || lawfulDonation || projectApplication)

theorem scienceVenueSupportBoundary :
    scienceVenueSupport true true true true true = true ∧ scienceVenueSupport true false true true true = false := by decide

example : scienceVenueSupport true true true true true = true := by decide
example : scienceVenueSupport true false true true true = false := by decide
```

</details>

### [沈阳市科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9)

索引公布日 2025-06-23，施行日 2025-08-01。

> 第十四条　市和区、县（市）人民政府及其有关部门应当强化科技创新对乡村振兴的支撑作用，支持生物育种、黑土地保护、农产品精深加工技术创新，支持开展现代种养、农作物病虫害防治、农业面源污染防治、高端智能农机装备自主研发等技术攻关和推广应用，支持开展农业科技社会化服务体系建设。

[第 14 条 · 乡村振兴科技支持的部分行政任务 · 查看 Lean 形式化](沈阳市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村振兴科技支持的部分行政任务。市和区县（市）人民政府及其有关部门应支持黑土地保护和农产品精深加工技术创新、农业面源污染防治及智能农机自主研发等技术攻关和推广应用，并支持建设农业科技社会化服务体系。 -/
inductive RuralScienceSupportBody where
  | municipalGovernment
  | districtOrCountyGovernment
  | municipalRelevantDepartment
  | districtOrCountyRelevantDepartment
  | other
  deriving DecidableEq

inductive RuralScienceSupportActivity where
  | blackSoilInnovation
  | farmProductProcessingInnovation
  | diffusePollutionTechnology
  | smartFarmEquipmentTechnology
  | agriculturalScienceServices
  | other
  deriving DecidableEq

def ruralScienceSupportRequired (body : RuralScienceSupportBody)
    (activity : RuralScienceSupportActivity) : Bool :=
  decide (body ≠ .other ∧ activity ≠ .other)

theorem municipalDepartmentSupportsAgriculturalServices :
    ruralScienceSupportRequired .municipalRelevantDepartment .agriculturalScienceServices =
      true := by decide

example : ruralScienceSupportRequired .districtOrCountyGovernment .blackSoilInnovation = true := by decide
example : ruralScienceSupportRequired .other .smartFarmEquipmentTechnology = false := by decide
```

</details>

### [沈阳市邮政管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8)

索引公布日 2013-11-08，施行日 2014-01-01。

> 第一条　根据《中华人民共和国邮政法》、《辽宁省邮政条例》及相关法律法规，结合本市实际，制定本条例。

[第 1 条 · 制定依据 · 查看 Lean 形式化](沈阳市邮政管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。记录条文明列的两项制定依据。 -/
def namedBasesPresent (postalLaw provincialPostalRegulation : Bool) : Bool :=
  postalLaw && provincialPostalRegulation

theorem NamedBasesPresent : namedBasesPresent true true = true := by decide

example : namedBasesPresent true true = true := by decide
example : namedBasesPresent true false = false := by decide
```

</details>

> 第三十三条　违反本条例第二十一条第二项规定，冒领、私自开拆、隐匿、毁弃或者非法检查他人邮件，尚不构成犯罪的，依法给予治安管理处罚。

[第 33 条 · 邮件违规行政处罚 · 查看 Lean 形式化](沈阳市邮政管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邮件违规行政处罚。违反所指条款且尚不构成犯罪时依法给予治安管理处罚。 -/
def postalPublicOrderPenaltyApplies (specifiedViolation isCrime : Bool) : Bool :=
  specifiedViolation && !isCrime

theorem PostalPublicOrderPenaltyApplies : postalPublicOrderPenaltyApplies true false = true := by decide

example : postalPublicOrderPenaltyApplies true false = true := by decide
example : postalPublicOrderPenaltyApplies true true = false := by decide
```

</details>

> 第三十五条　违反本条例第二十四条第一项、第二项、第六项规定，有下列行为之一，违反《中华人民共和国治安管理处罚法》的，由公安机关予以处罚；构成犯罪的，依法追究刑事责任：
> （一）损坏邮政设施的；
> （二）向邮筒（箱）内投易燃易爆危险品的；
> （三）非法拦截、强登、扒乘运送邮件、快件的车辆的。

[第 35 条 · 邮政管理行政处罚 · 查看 Lean 形式化](沈阳市邮政管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邮政管理行政处罚。指定行为违反治安管理处罚法时由公安机关予以处罚。 -/
def postalPolicePenaltyApplies (specifiedAct publicOrderViolation policeAuthority : Bool) : Bool :=
  specifiedAct && publicOrderViolation && policeAuthority

theorem PostalPolicePenaltyApplies : postalPolicePenaltyApplies true true true = true := by decide

example : postalPolicePenaltyApplies true true true = true := by decide
example : postalPolicePenaltyApplies true false true = false := by decide
```

</details>

### [沈阳市建筑市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2)

索引公布日 2026-01-30。

> 第四十条　本条例自2026年3月1日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [沈阳历史文化名城保护条例](原文/沈阳历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd) | 37 | [1](沈阳历史文化名城保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L138) · [第 10 条 · 义务](行为规范001.lean#L142) · [第 11 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 12 条 · 分句条件禁止](条文补录601.lean#L14) · [13](沈阳历史文化名城保护条例.lean#L24) · [第 14 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [15](沈阳历史文化名城保护条例.lean#L42) · [第 16 条 · 制定编制主体](条文补录2201.lean#L12) · [第 17 条 · 会同分工核对](条文补录4401.lean#L12) · [第 18 条 · 禁止行为](条文补录001.lean#L14) · [第 19 条 · 规定要求核对](条文补录1401.lean#L13) · [第 20 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L13) · [24](沈阳历史文化名城保护条例.lean#L57) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L146) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 29 条 · 分句条件义务](条文补录601.lean#L40) · [第 30 条 · 支持事项](条文补录1501.lean#L26) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 32 条 · 罚款区间](条文补录001.lean#L27) · [第 33 条 · 罚款区间](条文补录001.lean#L40) · [第 34 条 · 罚款区间](条文补录001.lean#L53) · [第 35 条 · 罚款区间](数值规则.lean#L11) · [第 36 条 · 条件许可行为](条文补录901.lean#L12) · [第 37 条 · 何时开始施行](条文补录14202.lean#L14) |
| [沈阳市义务教育条例](原文/沈阳市义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d) | 36 | [1](沈阳市义务教育条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 职责分工事项](条文补录801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 周期办理](条文补录1201.lean#L13) · [第 10 条 · 并列义务](条文补录401.lean#L15) · [第 11 条 · 并列义务](条文补录401.lean#L28) · [第 12 条 · 年满周岁](条文补录101.lean#L13) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 组织活动](条文补录1701.lean#L12) · [第 16 条 · 并列两项任务](条文补录1101.lean#L13) · [第 17 条 · 加强工作](条文补录1701.lean#L25) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 办理程度核对](条文补录2501.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L16) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 阶段义务](条文补录501.lean#L28) · [第 24 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 25 条 · 条件义务](条文补录401.lean#L54) · [第 26 条 · 加强工作](条文补录1701.lean#L38) · [第 27 条 · 义务](行为规范001.lean#L20) · [第 28 条 · 村居委员会职责](条文补录701.lean#L14) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 并列两项任务](条文补录1101.lean#L26) · [第 31 条 · 限期指令核对](条文补录2601.lean#L12) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 33 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [34](沈阳市义务教育条例.lean#L24) · [第 35 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 36 条 · 何时开始施行](条文补录14202.lean#L28) |
| [沈阳市优化营商环境条例](原文/沈阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 4 条 · 并列三项任务](条文补录1101.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 10 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 11 条 · 实施事项](条文补录1701.lean#L51) · [第 12 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 13 条 · 支持职责核对](条文补录2801.lean#L26) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 15 条 · 并列三项任务](条文补录1101.lean#L52) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 18 条 · 义务与禁止](条文补录601.lean#L53) · [第 19 条 · 义务与禁止](条文补录601.lean#L66) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L77) · [24](沈阳市优化营商环境条例.lean#L97) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [26](沈阳市优化营商环境条例.lean#L11) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 28 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 29 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 31 条 · 义务](行为规范001.lean#L153) · [第 32 条 · 条件义务](条文补录401.lean#L67) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 34 条 · 并列义务](条文补录401.lean#L80) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L90) · [36](沈阳市优化营商环境条例.lean#L31) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 38 条 · 社会公开](条文补录1201.lean#L26) · [第 39 条 · 可选办理方式](条文补录3101.lean#L12) · [第 40 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L157) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 43 条 · 义务](行为规范001.lean#L161) · [第 44 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 48 条 · 编制文件](条文补录1601.lean#L129) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 50 条 · 并列依据核对](条文补录2301.lean#L12) · [51](沈阳市优化营商环境条例.lean#L54) · [第 52 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 53 条 · 加强工作](条文补录1701.lean#L64) · [第 54 条 · 并列四项任务](条文补录1101.lean#L65) · [第 55 条 · 并列三项任务](条文补录1101.lean#L78) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 57 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 59 条 · 法律法规转致](条文补录1001.lean#L26) · [第 60 条 · 何时开始施行](条文补录001.lean#L66) |
| [沈阳市住房公积金管理条例](原文/沈阳市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L30) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L26) · [6](沈阳市住房公积金管理条例.lean#L39) · [第 7 条 · 并列主体权利核对](条文补录5401.lean#L11) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 9 条 · 日数余量](条文补录001.lean#L79) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [12](沈阳市住房公积金管理条例.lean#L58) · [第 13 条 · 日数余量](条文补录001.lean#L92) · [第 14 条 · 义务与禁止](条文补录601.lean#L79) · [15](沈阳市住房公积金管理条例.lean#L11) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 17 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 19 条 · 日数余量](条文补录001.lean#L105) · [第 20 条 · 日数余量](条文补录001.lean#L119) · [第 21 条 · 日数余量](条文补录001.lean#L132) · [第 22 条 · 日数余量](条文补录001.lean#L145) · [第 23 条 · 日数余量](条文补录001.lean#L158) · [第 24 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 25 条 · 日数余量](条文补录001.lean#L171) · [第 26 条 · 日数余量](条文补录001.lean#L184) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 29 条 · 义务](行为规范001.lean#L168) · [第 30 条 · 逐年办理](条文补录1201.lean#L39) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 32 条 · 条件许可行为](条文补录901.lean#L25) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 34 条 · 日数余量](条文补录001.lean#L197) · [第 35 条 · 罚款区间](条文补录001.lean#L210) · [第 36 条 · 条件许可行为](条文补录901.lean#L38) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 38 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 39 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 40 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 41 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 42 条 · 何时开始施行](条文补录14202.lean#L42) |
| [沈阳市促进中小企业发展条例](原文/沈阳市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b) | 40 | [1](沈阳市促进中小企业发展条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 8 条 · 并列三项任务](条文补录1101.lean#L91) · [第 9 条 · 并列义务](条文补录401.lean#L93) · [10](沈阳市促进中小企业发展条例.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 13 条 · 鼓励事项](条文补录1501.lean#L68) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 15 条 · 鼓励事项](条文补录1501.lean#L82) · [第 16 条 · 鼓励事项](条文补录1501.lean#L96) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 18 条 · 加强工作](条文补录1701.lean#L77) · [第 19 条 · 义务](行为规范001.lean#L39) · [20](沈阳市促进中小企业发展条例.lean#L42) · [第 21 条 · 鼓励事项](条文补录1501.lean#L110) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 26 条 · 鼓励事项](条文补录1501.lean#L138) · [第 27 条 · 支持事项](条文补录1501.lean#L152) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 29 条 · 义务](行为规范001.lean#L43) · [第 30 条 · 义务](行为规范001.lean#L47) · [第 31 条 · 义务](行为规范001.lean#L51) · [第 32 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 35 条 · 鼓励事项](条文补录1501.lean#L166) · [第 36 条 · 并列五项任务](条文补录1101.lean#L104) · [第 37 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 38 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 40 条 · 何时开始施行](条文补录14202.lean#L56) |
| [沈阳市公路路政管理条例](原文/沈阳市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L62) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 并列原则核对](条文补录1401.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L175) · [第 7 条 · 决定审批主体](条文补录2201.lean#L25) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 9 条 · 禁止行为](条文补录001.lean#L223) · [第 10 条 · 禁止](行为规范001.lean#L179) · [第 11 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 12 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L30) · [第 13 条 · 条件义务](条文补录401.lean#L119) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L118) · [15](沈阳市公路路政管理条例.lean#L11) · [第 16 条 · 及时办理](条文补录1201.lean#L52) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 18 条 · 提前量](条文补录101.lean#L37) · [第 19 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 20 条 · 禁止](行为规范001.lean#L183) · [第 21 条 · 禁止](行为规范001.lean#L187) · [22](沈阳市公路路政管理条例.lean#L54) · [第 23 条 · 数量下限](条文补录101.lean#L48) · [第 24 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 25 条 · 数量下限](条文补录101.lean#L59) · [第 26 条 · 罚款上限](条文补录101.lean#L70) · [第 27 条 · 罚款区间](条文补录001.lean#L237) · [第 28 条 · 罚款区间](条文补录001.lean#L250) · [第 29 条 · 罚款区间](数值规则.lean#L37) · [第 30 条 · 罚款区间](条文补录001.lean#L263) · [第 31 条 · 罚款区间](条文补录001.lean#L276) · [第 32 条 · 罚款区间](条文补录001.lean#L289) · [第 33 条 · 罚款区间](条文补录001.lean#L302) · [第 34 条 · 罚款区间](条文补录001.lean#L315) · [第 35 条 · 罚款区间](条文补录001.lean#L328) · [第 36 条 · 罚款区间](条文补录001.lean#L341) · [第 37 条 · 处理依据转引核对](条文补录14201.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L354) · [第 39 条 · 罚款区间](条文补录001.lean#L367) · [第 40 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L78) · [43](沈阳市公路路政管理条例.lean#L28) · [第 44 条 · 何时开始施行](条文补录14202.lean#L84) |
| [沈阳市养犬管理条例](原文/沈阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e) | 24 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 4 条 · 协助职责核对](条文补录2801.lean#L52) · [第 5 条 · 义务](行为规范001.lean#L194) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 7 条 · 主体权利行使](条文补录901.lean#L51) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 日数余量](条文补录001.lean#L380) · [第 11 条 · 工作日数余量](条文补录001.lean#L393) · [第 12 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 13 条 · 决定审批主体](条文补录2201.lean#L38) · [第 14 条 · 期限余量](数值规则.lean#L50) · [第 15 条 · 日数余量](条文补录001.lean#L406) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 17 条 · 立即办理](条文补录1201.lean#L65) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 19 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [20](沈阳市养犬管理条例.lean#L11) · [第 21 条 · 任一情形](条文补录001.lean#L419) · [第 22 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 24 条 · 何时开始施行](条文补录14202.lean#L98) |
| [沈阳市再生资源回收利用管理条例](原文/沈阳市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 并列原则核对](条文补录1401.lean#L52) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 7 条 · 义务](行为规范001.lean#L201) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L205) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L169) · [12](沈阳市再生资源回收利用管理条例.lean#L11) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 15 条 · 分项义务](条文补录301.lean#L78) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 17 条 · 分项义务](条文补录301.lean#L93) · [第 18 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 19 条 · 数量下限](条文补录101.lean#L81) · [第 20 条 · 标准规范核对](条文补录1401.lean#L65) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 23 条 · 并列四项任务](条文补录1101.lean#L117) · [第 24 条 · 鼓励事项](条文补录1501.lean#L194) · [第 25 条 · 日数余量](条文补录001.lean#L432) · [第 26 条 · 义务](行为规范001.lean#L209) · [第 27 条 · 符合要求核对](条文补录3801.lean#L12) · [第 28 条 · 并列两项任务](条文补录1101.lean#L130) · [第 29 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L213) · [第 31 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 32 条 · 罚款区间](条文补录001.lean#L445) · [第 33 条 · 同版引款前件](条文补录10201.lean#L12) · [第 34 条 · 罚款区间](条文补录001.lean#L458) · [第 35 条 · 罚款区间](条文补录001.lean#L471) · [第 36 条 · 罚款区间](数值规则.lean#L63) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 39 条 · 何时开始施行](条文补录14202.lean#L112) |
| [沈阳市制定地方性法规条例](原文/沈阳市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 13 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 14 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 15 条 · 办理程度核对](条文补录2501.lean#L52) · [第 16 条 · 主体许可行为](条文补录901.lean#L64) · [第 17 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L65) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 20 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 决定审批主体](条文补录2201.lean#L51) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 26 条 · 决定审批主体](条文补录2201.lean#L64) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 过半数](条文补录101.lean#L92) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 30 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 33 条 · 条件义务](条文补录401.lean#L158) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 35 条 · 阶段义务](条文补录501.lean#L54) · [第 36 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 37 条 · 条件许可行为](条文补录901.lean#L77) · [第 38 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 39 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 40 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 41 条 · 阶段义务](条文补录501.lean#L67) · [第 42 条 · 派员职责核对](条文补录2801.lean#L78) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 44 条 · 条件义务](条文补录401.lean#L171) · [第 45 条 · 过半数](条文补录101.lean#L106) · [第 46 条 · 可选办理方式](条文补录3101.lean#L68) · [第 47 条 · 阶段义务](条文补录501.lean#L80) · [第 48 条 · 报告报送要求](条文补录2401.lean#L11) · [49](沈阳市制定地方性法规条例.lean#L13) · [第 50 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 51 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 52 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 53 条 · 可选决策程序](条文补录3101.lean#L82) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 55 条 · 及时办理](条文补录1201.lean#L78) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 57 条 · 登记备案要求](条文补录2401.lean#L24) · [第 58 条 · 择一事由和适用性核对](条文补录7901.lean#L33) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 60 条 · 决定审批主体](条文补录2201.lean#L77) · [第 61 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 62 条 · 过半数](条文补录101.lean#L121) · [第 63 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 64 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 65 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 66 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 67 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 68 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 69 条 · 可选办理方式](条文补录3101.lean#L96) · [第 70 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 71 条 · 符合要求核对](条文补录3801.lean#L26) · [第 72 条 · 主体许可行为](条文补录901.lean#L90) · [第 73 条 · 义务](行为规范001.lean#L231) · [第 74 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 75 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 76 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 77 条 · 何时开始施行](条文补录14202.lean#L140) |
| [沈阳市劳动争议调解条例](原文/沈阳市劳动争议调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 4 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 协助职责核对](条文补录2801.lean#L91) · [第 7 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 8 条 · 义务](行为规范001.lean#L238) · [9](沈阳市劳动争议调解条例.lean#L11) · [第 10 条 · 整句前提与选择办理](条文补录27101.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L242) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 13 条 · 适用语境与选择办理](条文补录14204.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 周期办理](条文补录1201.lean#L91) · [第 16 条 · 条件义务](条文补录401.lean#L184) · [17](沈阳市劳动争议调解条例.lean#L48) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 20 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 21 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 23 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 24 条 · 日数余量](条文补录001.lean#L520) · [第 25 条 · 分项义务](条文补录301.lean#L125) · [第 26 条 · 期限余量](数值规则.lean#L91) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 28 条 · 日数余量](条文补录001.lean#L533) · [第 29 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L246) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 35 条 · 何时开始施行](条文补录14202.lean#L154) |
| [沈阳市地铁建设与运营管理条例](原文/沈阳市地铁建设与运营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L161) · [第 3 条 · 义务](行为规范001.lean#L253) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 6 条 · 并列原则核对](条文补录1401.lean#L91) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 规划方案核对](条文补录1401.lean#L104) · [第 9 条 · 报请批准或通过与结果记录](条文补录14805.lean#L13) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L124) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L117) · [13](沈阳市地铁建设与运营管理条例.lean#L55) · [第 14 条 · 分句条件义务](条文补录601.lean#L170) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L91) · [16](沈阳市地铁建设与运营管理条例.lean#L11) · [第 17 条 · 分句条件义务](条文补录601.lean#L183) · [第 18 条 · 义务](行为规范001.lean#L257) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L196) · [20](沈阳市地铁建设与运营管理条例.lean#L28) · [第 21 条 · 数量下限](条文补录101.lean#L145) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 24 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L261) · [第 26 条 · 义务](行为规范001.lean#L265) · [第 27 条 · 义务](行为规范001.lean#L269) · [第 28 条 · 义务](行为规范001.lean#L273) · [第 29 条 · 清单义务适用](条文补录2001.lean#L27) · [第 30 条 · 义务](行为规范001.lean#L277) · [第 31 条 · 义务与禁止](条文补录601.lean#L209) · [第 32 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 33 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 34 条 · 义务](行为规范001.lean#L281) · [第 35 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 38 条 · 阶段义务](条文补录501.lean#L106) · [第 39 条 · 禁止行为](条文补录001.lean#L598) · [第 40 条 · 义务](行为规范001.lean#L285) · [第 41 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 42 条 · 提前量](条文补录101.lean#L158) · [第 43 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 44 条 · 制定文件](条文补录1601.lean#L311) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 46 条 · 立即办理](条文补录1201.lean#L117) · [第 47 条 · 罚款区间](条文补录001.lean#L617) · [第 48 条 · 罚款区间](条文补录001.lean#L630) · [第 49 条 · 完整前件与可选分支](条文补录14801.lean#L11) · [第 50 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L45) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 52 条 · 罚款区间](数值规则.lean#L130) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 54 条 · 何时开始施行](条文补录14202.lean#L196) |
| [沈阳市城乡规划条例](原文/沈阳市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143) | 43 | [1](沈阳市城乡规划条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 5 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 7 条 · 组织实施主体](条文补录2201.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L292) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 数量下限](条文补录101.lean#L172) · [第 11 条 · 期限余量](数值规则.lean#L143) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 13 条 · 办理程度核对](条文补录2501.lean#L117) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 15 条 · 规划方案核对](条文补录1401.lean#L117) · [16](沈阳市城乡规划条例.lean#L24) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 18 条 · 日数余量](条文补录001.lean#L647) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 20 条 · 分句条件义务](条文补录601.lean#L222) · [第 21 条 · 办理程度核对](条文补录2501.lean#L130) · [第 22 条 · 阶段义务](条文补录501.lean#L119) · [第 23 条 · 阶段义务](条文补录501.lean#L132) · [第 24 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 26 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 28 条 · 任一情形](条文补录001.lean#L660) · [第 29 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L235) · [第 34 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 35 条 · 逐年办理](条文补录1201.lean#L130) · [第 36 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 38 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 39 条 · 列举情形之一](条文补录301.lean#L177) · [第 40 条 · 分句条件义务](条文补录601.lean#L248) · [第 41 条 · 任一情形](条文补录001.lean#L673) · [第 42 条 · 数量下限](条文补录101.lean#L183) · [第 43 条 · 何时开始施行](条文补录14202.lean#L210) |
| [沈阳市城市地下空间开发利用管理条例](原文/沈阳市城市地下空间开发利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 4 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 同句分段核对义务与义务](条文补录15002.lean#L12) · [第 8 条 · 鼓励事项](条文补录1501.lean#L236) · [第 9 条 · 义务](行为规范001.lean#L325) · [第 10 条 · 并列原则核对](条文补录1401.lean#L143) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 13 条 · 并列行为核对](条文补录2301.lean#L54) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 15 条 · 鼓励事项](条文补录1501.lean#L250) · [第 16 条 · 规定要求核对](条文补录1401.lean#L156) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 18 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [21](沈阳市城市地下空间开发利用管理条例.lean#L11) · [第 22 条 · 符合要求核对](条文补录3801.lean#L54) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 并列行为核对](条文补录2301.lean#L82) · [第 25 条 · 条件义务](条文补录401.lean#L262) · [第 26 条 · 明示途径核对](条文补录2701.lean#L129) · [第 27 条 · 分项义务](条文补录301.lean#L290) · [第 28 条 · 及时办理](条文补录1201.lean#L182) · [第 29 条 · 义务](行为规范001.lean#L329) · [第 30 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 31 条 · 分项禁止](条文补录301.lean#L309) · [第 32 条 · 制定文件](条文补录1601.lean#L350) · [第 33 条 · 责令停止事项核对](条文补录8901.lean#L41) · [第 34 条 · 责令限期改正事项核对](条文补录8901.lean#L56) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 36 条 · 何时开始施行](条文补录001.lean#L1067) |
| [沈阳市城市市容和环境卫生管理条例](原文/沈阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd) | 70 | [1](沈阳市城市市容和环境卫生管理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L206) · [第 4 条 · 决定审批主体](条文补录2201.lean#L129) · [第 5 条 · 并列义务](条文补录401.lean#L275) · [第 6 条 · 办理程度核对](条文补录2501.lean#L169) · [第 7 条 · 组织活动](条文补录1701.lean#L103) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 10 条 · 标准规范核对](条文补录1401.lean#L169) · [第 11 条 · 分句条件义务](条文补录601.lean#L352) · [12](沈阳市城市市容和环境卫生管理条例.lean#L24) · [第 13 条 · 及时办理](条文补录1201.lean#L195) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 15 条 · 义务](行为规范001.lean#L336) · [第 16 条 · 禁止](行为规范001.lean#L340) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 19 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 20 条 · 条件义务](条文补录401.lean#L288) · [第 21 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 22 条 · 及时办理](条文补录1201.lean#L208) · [第 23 条 · 制定文件](条文补录1601.lean#L363) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 26 条 · 并列行为核对](条文补录2301.lean#L96) · [第 27 条 · 标准规范核对](条文补录1401.lean#L182) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 29 条 · 分项义务](条文补录301.lean#L330) · [第 30 条 · 义务](行为规范001.lean#L344) · [第 31 条 · 并列依据核对](条文补录2301.lean#L110) · [第 32 条 · 义务](行为规范001.lean#L348) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 35 条 · 普遍义务](条文补录701.lean#L79) · [第 36 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L378) · [第 38 条 · 依规办理核对](条文补录3801.lean#L68) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 41 条 · 义务](行为规范001.lean#L352) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 43 条 · 条件义务](条文补录401.lean#L301) · [第 44 条 · 办理管理主体](条文补录2201.lean#L142) · [第 45 条 · 条件义务](条文补录401.lean#L314) · [第 46 条 · 条件义务](条文补录401.lean#L327) · [第 47 条 · 禁止行为](条文补录001.lean#L1080) · [第 48 条 · 罚款区间](条文补录001.lean#L1100) · [第 49 条 · 罚款区间](条文补录001.lean#L1113) · [第 50 条 · 罚款区间](条文补录001.lean#L1126) · [第 51 条 · 倍数罚款](条文补录101.lean#L264) · [第 52 条 · 罚款区间](条文补录001.lean#L1139) · [第 53 条 · 罚款区间](条文补录001.lean#L1152) · [第 54 条 · 罚款区间](数值规则.lean#L184) · [第 55 条 · 倍数罚款](条文补录101.lean#L278) · [第 56 条 · 罚款区间](条文补录001.lean#L1165) · [第 57 条 · 罚款区间](条文补录001.lean#L1178) · [第 58 条 · 罚款区间](条文补录001.lean#L1191) · [第 59 条 · 罚款区间](条文补录001.lean#L1204) · [第 60 条 · 罚款区间](条文补录001.lean#L1217) · [第 61 条 · 罚款区间](条文补录001.lean#L1230) · [第 62 条 · 罚款上限](条文补录101.lean#L292) · [第 63 条 · 限期指令核对](条文补录2601.lean#L26) · [第 64 条 · 罚款区间](条文补录001.lean#L1243) · [第 65 条 · 罚款区间](条文补录001.lean#L1256) · [第 66 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 69 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 70 条 · 何时开始施行](条文补录14202.lean#L238) |
| [沈阳市城市建设档案管理条例](原文/沈阳市城市建设档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L350) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 8 条 · 规定要求核对](条文补录1401.lean#L195) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L173) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 11 条 · 义务](行为规范001.lean#L359) · [第 12 条 · 义务](行为规范001.lean#L363) · [13](沈阳市城市建设档案管理条例.lean#L11) · [第 14 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 15 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 16 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 18 条 · 条件义务](条文补录401.lean#L340) · [第 19 条 · 组织职责核对](条文补录2801.lean#L130) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 21 条 · 阶段义务](条文补录501.lean#L158) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 23 条 · 并列行为核对](条文补录2301.lean#L124) · [第 24 条 · 分句条件义务](条文补录601.lean#L391) · [25](沈阳市城市建设档案管理条例.lean#L53) · [第 26 条 · 规定要求核对](条文补录1401.lean#L208) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 30 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L48) · [第 31 条 · 可选办理方式](条文补录3101.lean#L152) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 33 条 · 办理程度核对](条文补录2501.lean#L182) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 35 条 · 及时办理](条文补录1201.lean#L234) · [第 36 条 · 罚款区间](数值规则.lean#L197) · [第 37 条 · 任一情形](条文补录001.lean#L1269) · [第 38 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 41 条 · 可选参照与事项核对](条文补录8501.lean#L81) · [第 42 条 · 何时开始施行](条文补录001.lean#L1288) |
| [沈阳市城市房屋租赁管理条例](原文/沈阳市城市房屋租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [5](沈阳市城市房屋租赁管理条例.lean#L11) · [第 6 条 · 任一情形](条文补录001.lean#L1301) · [第 7 条 · 公示公开要求](条文补录2401.lean#L63) · [第 8 条 · 条件义务](条文补录401.lean#L353) · [第 9 条 · 期限余量](数值规则.lean#L210) · [第 10 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L370) · [第 12 条 · 义务](行为规范001.lean#L374) · [第 13 条 · 条件许可行为](条文补录901.lean#L116) · [第 14 条 · 任一情形](条文补录001.lean#L1314) · [第 15 条 · 分项义务](条文补录301.lean#L366) · [第 16 条 · 分项义务](条文补录301.lean#L381) · [第 17 条 · 分项义务](条文补录301.lean#L396) · [第 18 条 · 义务](行为规范001.lean#L378) · [第 19 条 · 义务](行为规范001.lean#L382) · [第 20 条 · 条件义务](条文补录401.lean#L366) · [第 21 条 · 义务](行为规范001.lean#L386) · [第 22 条 · 义务](行为规范001.lean#L390) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 24 条 · 任一情形](条文补录001.lean#L1327) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 27 条 · 何时开始施行](条文补录14202.lean#L252) |
| [沈阳市城市机动车停车条例](原文/沈阳市城市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L441) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L63) · [第 4 条 · 义务](行为规范001.lean#L416) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 义务](行为规范001.lean#L420) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 8 条 · 义务](行为规范001.lean#L424) · [第 9 条 · 义务](行为规范001.lean#L428) · [第 10 条 · 义务](行为规范001.lean#L432) · [第 11 条 · 鼓励事项](条文补录1501.lean#L264) · [第 12 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 13 条 · 分句条件义务](条文补录601.lean#L404) · [第 14 条 · 条件许可行为](条文补录901.lean#L155) · [第 15 条 · 数量上限](条文补录101.lean#L303) · [第 16 条 · 条件义务](条文补录401.lean#L379) · [第 17 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 18 条 · 条件许可行为](条文补录901.lean#L168) · [19](沈阳市城市机动车停车条例.lean#L11) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 21 条 · 列举情形之一](条文补录301.lean#L457) · [第 22 条 · 鼓励事项](条文补录1501.lean#L278) · [第 23 条 · 期限余量](数值规则.lean#L236) · [第 24 条 · 分项义务](条文补录301.lean#L477) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 26 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 27 条 · 义务和选项分句分别核对](条文补录10301.lean#L76) · [第 28 条 · 义务](行为规范001.lean#L436) · [第 29 条 · 禁止](行为规范001.lean#L440) · [第 30 条 · 会同办理](条文补录1201.lean#L299) · [第 31 条 · 条件义务](条文补录401.lean#L392) · [第 32 条 · 主体权利行使](条文补录901.lean#L181) · [第 33 条 · 并列三项任务](条文补录1101.lean#L143) · [第 34 条 · 规定要求核对](条文补录1401.lean#L247) · [35](沈阳市城市机动车停车条例.lean#L27) · [第 36 条 · 规定要求核对](条文补录1401.lean#L260) · [第 37 条 · 擅自行为限制](条文补录1301.lean#L286) · [第 38 条 · 禁止](行为规范001.lean#L444) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 40 条 · 罚款区间](条文补录001.lean#L1444) · [第 41 条 · 罚款区间](条文补录001.lean#L1458) · [第 42 条 · 罚款区间](条文补录001.lean#L1471) · [第 43 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 44 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L62) · [第 45 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L65) · [第 46 条 · 条件权利行使](条文补录901.lean#L194) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L173) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 49 条 · 何时开始施行](条文补录001.lean#L1484) |
| [沈阳市城市社区建设促进条例](原文/沈阳市城市社区建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L499) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 原则适用核对](条文补录3801.lean#L96) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 6 条 · 直接负责事项](条文补录801.lean#L266) · [第 7 条 · 鼓励事项](条文补录1501.lean#L292) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L451) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 12 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 13 条 · 结合特定情况办理](条文补录1801.lean#L142) · [第 14 条 · 义务](行为规范001.lean#L455) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 16 条 · 办理程度核对](条文补录2501.lean#L195) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L299) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L459) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 24 条 · 鼓励事项](条文补录1501.lean#L306) · [第 25 条 · 并列两项任务](条文补录1101.lean#L156) · [第 26 条 · 可选行为逐份记录核对](条文补录9101.lean#L102) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L441) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 30 条 · 并列义务](条文补录401.lean#L405) · [第 31 条 · 并列两项任务](条文补录1101.lean#L169) · [第 32 条 · 并列两项任务](条文补录1101.lean#L182) · [第 33 条 · 鼓励事项](条文补录1501.lean#L320) · [第 34 条 · 并列义务](条文补录401.lean#L418) · [第 35 条 · 并列三项任务](条文补录1101.lean#L195) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [37](沈阳市城市社区建设促进条例.lean#L11) · [第 38 条 · 何时开始施行](条文补录001.lean#L1497) |
| [沈阳市城市绿化条例](原文/沈阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L515) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L466) · [第 8 条 · 主体许可行为](条文补录901.lean#L207) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 规定要求核对](条文补录1401.lean#L273) · [第 11 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L470) · [第 13 条 · 条件义务](条文补录401.lean#L431) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 15 条 · 阶段义务](条文补录501.lean#L171) · [第 16 条 · 明确事项核对](条文补录3001.lean#L38) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 18 条 · 期限余量](数值规则.lean#L251) · [第 19 条 · 事后履责分支核对](条文补录3701.lean#L166) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 22 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 23 条 · 并列行为核对](条文补录2301.lean#L138) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 25 条 · 阶段义务](条文补录501.lean#L184) · [第 26 条 · 标准规范核对](条文补录1401.lean#L286) · [第 27 条 · 分句条件义务](条文补录601.lean#L417) · [第 28 条 · 制定编制主体](条文补录2201.lean#L168) · [第 29 条 · 禁止](行为规范001.lean#L474) · [第 30 条 · 禁止](行为规范001.lean#L478) · [第 31 条 · 禁止](行为规范001.lean#L482) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L180) · [第 33 条 · 条件义务](条文补录401.lean#L444) · [34](沈阳市城市绿化条例.lean#L11) · [第 35 条 · 禁止行为](条文补录001.lean#L1510) · [第 36 条 · 明示的遵守事项与依据](条文补录25501.lean#L9) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L454) · [38](沈阳市城市绿化条例.lean#L55) · [第 39 条 · 并列三项任务](条文补录1101.lean#L208) · [第 40 条 · 条件义务](条文补录401.lean#L457) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [42](沈阳市城市绿化条例.lean#L30) · [第 43 条 · 办理管理主体](条文补录2201.lean#L181) · [第 44 条 · 责令事项及前提核对](条文补录13701.lean#L191) · [第 45 条 · 分句条件义务](条文补录601.lean#L430) · [第 46 条 · 倍数罚款](条文补录101.lean#L316) · [第 47 条 · 罚款区间](条文补录001.lean#L1531) · [第 48 条 · 分句条件义务](条文补录601.lean#L443) · [第 49 条 · 处分对象及认定核对](条文补录13701.lean#L209) · [第 50 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 52 条 · 何时开始施行](条文补录14202.lean#L266) |
| [沈阳市城市道路管理条例](原文/沈阳市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L25) · [第 5 条 · 原则的逐项及关联记录](条文补录11101.lean#L63) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 组织活动](条文补录1701.lean#L142) · [第 9 条 · 协调关系核对](条文补录2701.lean#L168) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 11 条 · 标准规范核对](条文补录1401.lean#L299) · [第 12 条 · 条件义务](条文补录401.lean#L470) · [第 13 条 · 期限余量](数值规则.lean#L265) · [第 14 条 · 并列行为核对](条文补录2301.lean#L152) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 16 条 · 日数余量](条文补录001.lean#L1549) · [第 17 条 · 办理管理主体](条文补录2201.lean#L194) · [第 18 条 · 条件义务](条文补录401.lean#L483) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 20 条 · 办理程度核对](条文补录2501.lean#L208) · [第 21 条 · 办理管理主体](条文补录2201.lean#L207) · [第 22 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 23 条 · 义务](行为规范001.lean#L489) · [第 24 条 · 阶段义务](条文补录501.lean#L197) · [第 25 条 · 日数余量](条文补录001.lean#L1565) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 27 条 · 禁止行为](条文补录001.lean#L1579) · [第 28 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L66) · [第 29 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 30 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 31 条 · 逐项履行和适用性核对](条文补录7901.lean#L67) · [第 32 条 · 条件义务](条文补录401.lean#L496) · [第 33 条 · 逐项履行和适用性核对](条文补录7901.lean#L85) · [第 34 条 · 前件合读与选择办理](条文补录15301.lean#L209) · [35](沈阳市城市道路管理条例.lean#L11) · [第 36 条 · 阶段禁止](条文补录501.lean#L210) · [第 37 条 · 批准或同意等前提](条文补录501.lean#L223) · [第 38 条 · 罚款区间](条文补录001.lean#L1604) · [39](沈阳市城市道路管理条例.lean#L39) · [第 40 条 · 罚款区间](条文补录001.lean#L1617) · [第 41 条 · 罚款区间](条文补录001.lean#L1635) · [第 42 条 · 责令限期改正事项核对](条文补录8901.lean#L71) · [第 43 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L29) · [第 44 条 · 条件许可行为](条文补录901.lean#L220) · [第 45 条 · 司法机关追究分支](条文补录1001.lean#L312) · [第 46 条 · 何时开始施行](条文补录14202.lean#L280) |
| [沈阳市多规合一条例](原文/沈阳市多规合一条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 4 条 · 分项义务](条文补录301.lean#L531) · [第 5 条 · 分项义务](条文补录301.lean#L553) · [第 6 条 · 直接负责事项](条文补录801.lean#L281) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L101) · [9](沈阳市多规合一条例.lean#L54) · [第 10 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L496) · [第 12 条 · 条件义务](条文补录401.lean#L509) · [第 13 条 · 义务](行为规范001.lean#L500) · [14](沈阳市多规合一条例.lean#L68) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 17 条 · 期限余量](数值规则.lean#L278) · [第 18 条 · 分句条件义务](条文补录601.lean#L456) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 20 条 · 义务](行为规范001.lean#L504) · [第 21 条 · 义务](行为规范001.lean#L508) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 23 条 · 制定编制主体](条文补录2201.lean#L220) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L467) · [第 25 条 · 职责分工事项](条文补录801.lean#L296) · [26](沈阳市多规合一条例.lean#L11) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 28 条 · 义务](行为规范001.lean#L512) · [29](沈阳市多规合一条例.lean#L27) · [第 30 条 · 义务](行为规范001.lean#L516) · [第 31 条 · 义务](行为规范001.lean#L520) · [第 32 条 · 编制文件](条文补录1601.lean#L480) · [第 33 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L63) · [第 34 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 35 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L80) · [第 36 条 · 何时开始施行](条文补录001.lean#L1648) |
| [沈阳市妇女权益保障条例](原文/沈阳市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 职责分工事项](条文补录801.lean#L311) · [第 4 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L181) · [7](沈阳市妇女权益保障条例.lean#L11) · [8](沈阳市妇女权益保障条例.lean#L26) · [9](沈阳市妇女权益保障条例.lean#L42) · [10](沈阳市妇女权益保障条例.lean#L63) · [第 11 条 · 层级履行核对](条文补录4701.lean#L58) · [第 12 条 · 普遍禁止](条文补录701.lean#L105) · [第 13 条 · 阶段义务](条文补录501.lean#L236) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 15 条 · 条件义务](条文补录401.lean#L548) · [第 16 条 · 阶段义务](条文补录501.lean#L249) · [第 17 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 18 条 · 机构身份与应办事项记录](条文补录14804.lean#L10) · [第 19 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 21 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 22 条 · 何时开始施行](条文补录14202.lean#L308) |
| [沈阳市安全生产条例](原文/沈阳市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域及另有规定](条文补录301.lean#L617) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 并列义务](条文补录401.lean#L587) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L584) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L597) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 10 条 · 并列行为核对](条文补录2301.lean#L180) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [14](沈阳市安全生产条例.lean#L11) · [第 15 条 · 分句条件禁止](条文补录601.lean#L534) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 18 条 · 义务](行为规范001.lean#L601) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 20 条 · 分句条件义务](条文补录601.lean#L547) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 22 条 · 义务](行为规范001.lean#L605) · [第 23 条 · 分句条件义务](条文补录601.lean#L560) · [第 24 条 · 义务](行为规范001.lean#L609) · [第 25 条 · 数量下限](条文补录101.lean#L342) · [第 26 条 · 清单义务适用](条文补录2001.lean#L55) · [第 27 条 · 并列两项任务](条文补录1101.lean#L234) · [第 28 条 · 分项义务](条文补录301.lean#L635) · [第 29 条 · 分项义务](条文补录301.lean#L657) · [第 30 条 · 前件合读与禁止行为](条文补录15301.lean#L281) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L351) · [32](沈阳市安全生产条例.lean#L40) · [第 33 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 34 条 · 义务](行为规范001.lean#L613) · [第 35 条 · 工作日数余量](条文补录001.lean#L1729) · [第 36 条 · 分句条件义务](条文补录601.lean#L573) · [第 37 条 · 义务与禁止](条文补录601.lean#L586) · [第 38 条 · 完整引文语境下的行使权利](条文补录17801.lean#L47) · [第 39 条 · 阶段义务](条文补录501.lean#L262) · [第 40 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 41 条 · 加强工作](条文补录1701.lean#L155) · [第 42 条 · 并列两项任务](条文补录1101.lean#L247) · [第 43 条 · 义务](行为规范001.lean#L617) · [第 44 条 · 会同办理](条文补录1201.lean#L364) · [第 45 条 · 阶段义务](条文补录501.lean#L275) · [第 46 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 47 条 · 禁止](行为规范001.lean#L621) · [第 48 条 · 依指定依据办理](条文补录1201.lean#L377) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 50 条 · 期限余量](数值规则.lean#L320) · [第 51 条 · 及时办理](条文补录1201.lean#L390) · [第 52 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L47) · [第 53 条 · 罚款区间](条文补录001.lean#L1743) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 56 条 · 何时开始施行](条文补录001.lean#L1756) |
| [沈阳市志愿服务条例](原文/沈阳市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 7 条 · 职责分工事项](条文补录801.lean#L431) · [第 8 条 · 义务](行为规范001.lean#L700) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 10 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 11 条 · 分项义务](条文补录301.lean#L763) · [第 12 条 · 可选行为记录](条文补录9901.lean#L12) · [第 13 条 · 主体许可行为](条文补录901.lean#L246) · [第 14 条 · 及时办理](条文补录1201.lean#L455) · [第 15 条 · 分项义务](条文补录301.lean#L787) · [第 16 条 · 分句条件禁止](条文补录601.lean#L677) · [17](沈阳市志愿服务条例.lean#L11) · [第 18 条 · 办理程度核对](条文补录2501.lean#L273) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 20 条 · 列举情形之一](条文补录301.lean#L812) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 22 条 · 分句条件禁止](条文补录601.lean#L690) · [第 23 条 · 两项禁止](条文补录601.lean#L703) · [第 24 条 · 义务](行为规范001.lean#L704) · [第 25 条 · 会同办理](条文补录1201.lean#L468) · [第 26 条 · 主体许可行为](条文补录901.lean#L259) · [第 27 条 · 鼓励事项](条文补录1501.lean#L390) · [第 28 条 · 支持职责核对](条文补录2801.lean#L221) · [第 29 条 · 逐年活动日期核对](条文补录11301.lean#L26) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L404) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 33 条 · 引导职责核对](条文补录2801.lean#L234) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 35 条 · 可选办理方式](条文补录3101.lean#L166) · [第 36 条 · 鼓励事项](条文补录1501.lean#L418) · [第 37 条 · 公示公开要求](条文补录2401.lean#L89) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 39 条 · 适用语境与选择办理](条文补录13801.lean#L164) · [第 40 条 · 主体许可行为](条文补录901.lean#L272) · [第 41 条 · 鼓励事项](条文补录1501.lean#L432) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L481) · [第 43 条 · 主体许可行为](条文补录901.lean#L285) · [第 44 条 · 鼓励事项](条文补录1501.lean#L446) · [第 45 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 46 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 47 条 · 倍数罚款](条文补录101.lean#L402) · [第 48 条 · 同版引条前件](条文补录10201.lean#L84) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 50 条 · 何时开始施行](条文补录001.lean#L1889) |
| [沈阳市技术市场条例](原文/沈阳市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363) | 24 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 另有规定例外核对](条文补录8001.lean#L11) · [3](沈阳市技术市场条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L446) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 6 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 7 条 · 全部条件](条文补录001.lean#L1902) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 10 条 · 禁止行为](条文补录001.lean#L1915) · [第 11 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [12](沈阳市技术市场条例.lean#L23) · [第 13 条 · 可选办理方式](条文补录3101.lean#L180) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [15](沈阳市技术市场条例.lean#L36) · [第 16 条 · 当时授权分支核对](条文补录3701.lean#L222) · [第 17 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [18](沈阳市技术市场条例.lean#L54) · [第 19 条 · 可选办理方式](条文补录3101.lean#L194) · [第 20 条 · 制定编制主体](条文补录2201.lean#L246) · [第 21 条 · 制定编制主体](条文补录2201.lean#L259) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 23 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L62) · [第 24 条 · 何时开始施行](条文补录14401.lean#L14) |
| [沈阳市控制吸烟条例](原文/沈阳市控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6) | 28 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L835) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 7 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 8 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 9 条 · 分项义务](条文补录301.lean#L851) · [第 10 条 · 分项义务](条文补录301.lean#L871) · [11](沈阳市控制吸烟条例.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L716) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 15 条 · 组织开展活动](条文补录1701.lean#L194) · [第 16 条 · 加强工作](条文补录1701.lean#L207) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 18 条 · 将字限定与同案行为核对](条文补录8101.lean#L71) · [第 19 条 · 分项义务](条文补录301.lean#L891) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 21 条 · 罚款区间](条文补录001.lean#L1928) · [第 22 条 · 罚款上限](条文补录101.lean#L416) · [第 23 条 · 罚款区间](数值规则.lean#L392) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 26 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 27 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 28 条 · 何时开始施行](条文补录001.lean#L1941) |
| [沈阳市政务数据资源共享开放条例](原文/沈阳市政务数据资源共享开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8) | 38 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L711) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 10 条 · 符合要求核对](条文补录3801.lean#L124) · [11](沈阳市政务数据资源共享开放条例.lean#L60) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L299) · [第 13 条 · 并列行为核对](条文补录2301.lean#L292) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 15 条 · 义务](行为规范001.lean#L715) · [第 16 条 · 及时办理](条文补录1201.lean#L494) · [第 17 条 · 义务限定核对·行为方式](条文补录10001.lean#L33) · [第 18 条 · 可选办理方式](条文补录3101.lean#L208) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L198) · [第 20 条 · 工作日数余量](条文补录001.lean#L1954) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 22 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 23 条 · 首项明确行为的禁止行为](条文补录18401.lean#L62) · [24](沈阳市政务数据资源共享开放条例.lean#L74) · [25](沈阳市政务数据资源共享开放条例.lean#L11) · [第 26 条 · 期限余量](数值规则.lean#L405) · [27](沈阳市政务数据资源共享开放条例.lean#L33) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 29 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 30 条 · 会同办理](条文补录1201.lean#L507) · [第 31 条 · 义务](行为规范001.lean#L719) · [第 32 条 · 义务](行为规范001.lean#L723) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L729) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 35 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 36 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L83) · [第 37 条 · 可选参照与事项核对](条文补录8501.lean#L207) · [第 38 条 · 何时开始施行](条文补录14202.lean#L364) |
| [沈阳市故宫、福陵和昭陵保护条例](原文/沈阳市故宫、福陵和昭陵保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd) | 36 | [1](沈阳市故宫、福陵和昭陵保护条例.lean#L76) · [2](沈阳市故宫、福陵和昭陵保护条例.lean#L90) · [第 3 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L10) · [4](沈阳市故宫、福陵和昭陵保护条例.lean#L104) · [第 5 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 6 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [7](沈阳市故宫、福陵和昭陵保护条例.lean#L118) · [8](沈阳市故宫、福陵和昭陵保护条例.lean#L132) · [9](沈阳市故宫、福陵和昭陵保护条例.lean#L146) · [第 10 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [11](沈阳市故宫、福陵和昭陵保护条例.lean#L11) · [第 12 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 13 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [14](沈阳市故宫、福陵和昭陵保护条例.lean#L31) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [16](沈阳市故宫、福陵和昭陵保护条例.lean#L47) · [17](沈阳市故宫、福陵和昭陵保护条例.lean#L160) · [18](沈阳市故宫、福陵和昭陵保护条例.lean#L174) · [第 19 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [20](沈阳市故宫、福陵和昭陵保护条例.lean#L188) · [第 21 条 · 经指定机关办理的程序前提](条文补录29201.lean#L26) · [第 22 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 23 条 · 禁止行为](条文补录001.lean#L1969) · [24](沈阳市故宫、福陵和昭陵保护条例.lean#L202) · [25](沈阳市故宫、福陵和昭陵保护条例.lean#L216) · [第 26 条 · 任一情形](条文补录001.lean#L1982) · [第 27 条 · 任一情形](条文补录001.lean#L1995) · [第 28 条 · 罚款区间](数值规则.lean#L419) · [第 29 条 · 罚款区间](条文补录001.lean#L2008) · [第 30 条 · 罚款区间](条文补录001.lean#L2021) · [第 31 条 · 罚款区间](条文补录001.lean#L2034) · [第 32 条 · 倍数罚款](条文补录101.lean#L427) · [第 33 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 34 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L101) · [第 35 条 · 条件许可行为](条文补录901.lean#L298) · [第 36 条 · 何时开始施行](条文补录14202.lean#L378) |
| [沈阳市文明行为促进条例](原文/沈阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L931) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 4 条 · 职责分工事项](条文补录801.lean#L491) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 7 条 · 义务](行为规范001.lean#L745) · [第 8 条 · 结合特定情况办理](条文补录1801.lean#L272) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L106) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L125) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L144) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 18 条 · 条件义务](条文补录401.lean#L665) · [19](沈阳市文明行为促进条例.lean#L11) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 21 条 · 义务](行为规范001.lean#L749) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 25 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 26 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 27 条 · 并列两项任务](条文补录1101.lean#L429) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 29 条 · 主体权利行使](条文补录901.lean#L337) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 33 条 · 义务](行为规范001.lean#L753) · [第 34 条 · 会同办理](条文补录1201.lean#L533) · [第 35 条 · 并列义务](条文补录401.lean#L678) · [第 36 条 · 责任转致核对](条文补录3301.lean#L26) · [第 37 条 · 罚款区间](数值规则.lean#L432) · [第 38 条 · 条件许可行为](条文补录901.lean#L350) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 41 条 · 何时开始施行](条文补录14202.lean#L406) |
| [沈阳市档案管理条例](原文/沈阳市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 另有规定例外核对](条文补录8001.lean#L56) · [3](沈阳市档案管理条例.lean#L11) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L221) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L779) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 7 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L28) · [第 8 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L46) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 10 条 · 组织实施主体](条文补录2201.lean#L272) · [第 11 条 · 义务](行为规范001.lean#L760) · [第 12 条 · 义务](行为规范001.lean#L764) · [第 13 条 · 会同分工核对](条文补录4401.lean#L60) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 16 条 · 制定编制主体](条文补录2201.lean#L285) · [第 17 条 · 条件义务](条文补录401.lean#L717) · [第 18 条 · 义务](行为规范001.lean#L768) · [第 19 条 · 及时办理](条文补录1201.lean#L559) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 21 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 23 条 · 可选办理方式](条文补录3101.lean#L222) · [第 24 条 · 普遍禁止](条文补录701.lean#L144) · [第 25 条 · 周期办理](条文补录1201.lean#L572) · [第 26 条 · 任一情形](条文补录001.lean#L2060) · [第 27 条 · 任一情形](条文补录001.lean#L2074) · [第 28 条 · 罚款区间](条文补录001.lean#L2087) · [第 29 条 · 罚款区间](数值规则.lean#L445) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L245) · [第 31 条 · 阶段义务](条文补录501.lean#L301) · [第 32 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L83) · [第 33 条 · 司法机关追究分支](条文补录1001.lean#L533) · [第 34 条 · 条件许可行为](条文补录901.lean#L363) · [第 35 条 · 何时开始施行](条文补录14202.lean#L434) |
| [沈阳市残疾人保障条例](原文/沈阳市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca) | 31 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 职责分工事项](条文补录801.lean#L506) · [第 4 条 · 鼓励事项](条文补录1501.lean#L474) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L792) · [6](沈阳市残疾人保障条例.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 9 条 · 并列两项任务](条文补录1101.lean#L481) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L585) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L818) · [13](沈阳市残疾人保障条例.lean#L28) · [14](沈阳市残疾人保障条例.lean#L46) · [第 15 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 16 条 · 两项措施逐项核对](条文补录10401.lean#L126) · [第 17 条 · 开展活动](条文补录1701.lean#L285) · [第 18 条 · 鼓励事项](条文补录1501.lean#L488) · [第 19 条 · 鼓励事项](条文补录1501.lean#L502) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 21 条 · 并列行为核对](条文补录2301.lean#L320) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 23 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 26 条 · 鼓励事项](条文补录1501.lean#L516) · [第 27 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [28](沈阳市残疾人保障条例.lean#L73) · [第 29 条 · 阶段义务](条文补录501.lean#L314) · [第 30 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 31 条 · 何时开始施行](条文补录14202.lean#L448) |
| [沈阳市民用建筑节能条例](原文/沈阳市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc) | 39 | [1](沈阳市民用建筑节能条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 直接负责事项](条文补录801.lean#L536) · [第 4 条 · 会同办理](条文补录1201.lean#L598) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L831) · [第 6 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 7 条 · 组织职责核对](条文补录2801.lean#L299) · [第 8 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L164) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 11 条 · 义务](行为规范001.lean#L798) · [第 12 条 · 义务](行为规范001.lean#L802) · [第 13 条 · 日数余量](条文补录001.lean#L2139) · [第 14 条 · 日数余量](条文补录001.lean#L2153) · [15](沈阳市民用建筑节能条例.lean#L24) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 17 条 · 加强工作](条文补录1701.lean#L298) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L76) · [第 19 条 · 并列义务](条文补录401.lean#L769) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 21 条 · 符合要求核对](条文补录3801.lean#L180) · [第 22 条 · 并列义务](条文补录401.lean#L782) · [第 23 条 · 标准规范核对](条文补录1401.lean#L377) · [第 24 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 25 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 26 条 · 鼓励事项](条文补录1501.lean#L530) · [第 27 条 · 阶段义务](条文补录501.lean#L353) · [第 28 条 · 义务](行为规范001.lean#L806) · [29](沈阳市民用建筑节能条例.lean#L37) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 31 条 · 义务](行为规范001.lean#L810) · [第 32 条 · 义务](行为规范001.lean#L814) · [第 33 条 · 罚款区间](数值规则.lean#L471) · [第 34 条 · 罚款区间](条文补录001.lean#L2166) · [第 35 条 · 罚款区间](条文补录001.lean#L2179) · [第 36 条 · 责令事项核对](条文补录2601.lean#L82) · [第 37 条 · 条件许可行为](条文补录901.lean#L389) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 39 条 · 何时开始施行](条文补录14202.lean#L476) |
| [沈阳市水污染防治条例](原文/沈阳市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L1034) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L844) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L857) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 7 条 · 并列两项任务](条文补录1101.lean#L494) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 9 条 · 规定要求核对](条文补录1401.lean#L390) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 11 条 · 义务](行为规范001.lean#L840) · [第 12 条 · 义务](行为规范001.lean#L844) · [第 13 条 · 并列义务](条文补录401.lean#L795) · [第 14 条 · 符合要求核对](条文补录3801.lean#L194) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 16 条 · 条件义务](条文补录401.lean#L808) · [第 17 条 · 数量下限](条文补录101.lean#L468) · [第 18 条 · 义务](行为规范001.lean#L848) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 21 条 · 普遍禁止](条文补录701.lean#L170) · [第 22 条 · 义务](行为规范001.lean#L852) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L821) · [第 25 条 · 加强工作](条文补录1701.lean#L350) · [第 26 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 27 条 · 组织活动](条文补录1701.lean#L363) · [第 28 条 · 会同分工核对](条文补录4401.lean#L92) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 31 条 · 并列两项任务](条文补录1101.lean#L507) · [第 32 条 · 义务](行为规范001.lean#L856) · [第 33 条 · 周期办理](条文补录1201.lean#L637) · [第 34 条 · 加强工作](条文补录1701.lean#L376) · [第 35 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L65) · [36](沈阳市水污染防治条例.lean#L11) · [第 37 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 41 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 42 条 · 条件义务](条文补录401.lean#L834) · [第 43 条 · 义务](行为规范001.lean#L860) · [第 44 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 46 条 · 分句条件义务](条文补录601.lean#L794) · [第 47 条 · 组织活动](条文补录1701.lean#L389) · [第 48 条 · 将字限定与同案行为核对](条文补录8101.lean#L101) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L444) · [第 50 条 · 任一情形](条文补录001.lean#L2205) · [第 51 条 · 普遍禁止](条文补录701.lean#L183) · [第 52 条 · 条件义务](条文补录401.lean#L847) · [第 53 条 · 并列行为核对](条文补录2301.lean#L334) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L870) · [第 55 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 56 条 · 条件义务](条文补录401.lean#L860) · [第 57 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 58 条 · 罚款区间](条文补录001.lean#L2222) · [第 59 条 · 罚款区间](数值规则.lean#L484) · [第 60 条 · 罚款区间](条文补录001.lean#L2240) · [第 61 条 · 罚款区间](条文补录001.lean#L2253) · [第 62 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 63 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 64 条 · 何时开始施行](条文补录14202.lean#L490) |
| [沈阳市湿地保护条例](原文/沈阳市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571) | 33 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1066) · [3](沈阳市湿地保护条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L416) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 6 条 · 并列四项任务](条文补录1101.lean#L546) · [第 7 条 · 义务](行为规范001.lean#L890) · [第 8 条 · 直接负责事项](条文补录801.lean#L581) · [第 9 条 · 及时办理](条文补录1201.lean#L663) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L272) · [第 11 条 · 分项义务](条文补录301.lean#L1082) · [第 12 条 · 普遍禁止](条文补录701.lean#L209) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 14 条 · 义务](行为规范001.lean#L894) · [第 15 条 · 阶段义务](条文补录501.lean#L379) · [第 16 条 · 数量上限](条文补录101.lean#L480) · [第 17 条 · 职责分工事项](条文补录801.lean#L596) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L377) · [第 19 条 · 并列义务](条文补录401.lean#L873) · [第 20 条 · 会同分工核对](条文补录4401.lean#L108) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L236) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L363) · [23](沈阳市湿地保护条例.lean#L29) · [第 24 条 · 禁止行为](条文补录001.lean#L2279) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 27 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 29 条 · 并列两项任务](条文补录1101.lean#L559) · [第 30 条 · 罚款区间](数值规则.lean#L497) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L281) · [第 33 条 · 何时开始施行](条文补录14202.lean#L504) |
| [沈阳市献血条例](原文/沈阳市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8) | 36 | [1](沈阳市献血条例.lean#L11) · [2](沈阳市献血条例.lean#L24) · [第 3 条 · 可选决策程序](条文补录3101.lean#L250) · [第 4 条 · 加强工作](条文补录1701.lean#L415) · [第 5 条 · 直接负责事项](条文补录801.lean#L641) · [6](沈阳市献血条例.lean#L37) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 9 条 · 逐年活动月份核对](条文补录11301.lean#L41) · [10](沈阳市献血条例.lean#L50) · [11](沈阳市献血条例.lean#L63) · [第 12 条 · 义务](行为规范001.lean#L963) · [第 13 条 · 义务](行为规范001.lean#L967) · [第 14 条 · 义务](行为规范001.lean#L971) · [第 15 条 · 义务](行为规范001.lean#L975) · [16](沈阳市献血条例.lean#L76) · [第 17 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L30) · [第 18 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L9) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [20](沈阳市献血条例.lean#L90) · [第 21 条 · 明示不符合或违反情形的依据核验](条文补录31301.lean#L26) · [第 22 条 · 义务与禁止](条文补录601.lean#L859) · [第 23 条 · 义务](行为规范001.lean#L979) · [第 24 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 25 条 · 为字限定与同案行为核对](条文补录8101.lean#L131) · [26](沈阳市献血条例.lean#L103) · [27](沈阳市献血条例.lean#L120) · [28](沈阳市献血条例.lean#L134) · [29](沈阳市献血条例.lean#L152) · [30](沈阳市献血条例.lean#L165) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L624) · [32](沈阳市献血条例.lean#L178) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L637) · [34](沈阳市献血条例.lean#L191) · [第 35 条 · 法律法规转致](条文补录1001.lean#L650) · [第 36 条 · 何时开始施行](条文补录002.lean#L136) |
| [沈阳市科学技术普及条例](原文/沈阳市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [3](沈阳市科学技术普及条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L493) · [第 5 条 · 职责分工事项](条文补录801.lean#L686) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L78) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L266) · [8](沈阳市科学技术普及条例.lean#L60) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 10 条 · 列举事项的分项归属](条文补录14203.lean#L12) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 15 条 · 组织职责核对](条文补录2801.lean#L351) · [第 16 条 · 义务](行为规范001.lean#L115) · [第 17 条 · 义务](行为规范001.lean#L119) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 19 条 · 义务](行为规范001.lean#L123) · [第 20 条 · 结合因素核对](条文补录3801.lean#L250) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 22 条 · 加强工作](条文补录1701.lean#L506) · [23](沈阳市科学技术普及条例.lean#L74) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 25 条 · 同版术语与属类核对](条文补录10801.lean#L97) · [第 26 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L389) · [28](沈阳市科学技术普及条例.lean#L88) · [29](沈阳市科学技术普及条例.lean#L31) · [第 30 条 · 分项义务](条文补录301.lean#L1310) · [第 31 条 · 义务](行为规范001.lean#L127) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 33 条 · 义务](行为规范001.lean#L131) · [34](沈阳市科学技术普及条例.lean#L102) · [第 35 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 37 条 · 责令改正主体](条文补录2201.lean#L324) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 42 条 · 何时开始施行](条文补录14202.lean#L560) |
| [沈阳市科学技术进步条例](原文/沈阳市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L1325) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 5 条 · 加强工作](条文补录1701.lean#L519) · [第 6 条 · 直接负责事项](条文补录801.lean#L701) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L1000) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 9 条 · 义务](行为规范001.lean#L1067) · [第 10 条 · 义务](行为规范001.lean#L1071) · [第 11 条 · 义务](行为规范001.lean#L1075) · [第 12 条 · 支持事项](条文补录1501.lean#L726) · [第 13 条 · 支持事项](条文补录1501.lean#L740) · [14](沈阳市科学技术进步条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L1079) · [第 16 条 · 并列三项任务](条文补录1101.lean#L806) · [第 17 条 · 两项措施逐项核对](条文补录10401.lean#L221) · [第 18 条 · 并列两项任务](条文补录1101.lean#L819) · [第 19 条 · 义务](行为规范001.lean#L1083) · [第 20 条 · 比例下限](条文补录101.lean#L504) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 23 条 · 义务](行为规范001.lean#L1087) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L754) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 26 条 · 义务](行为规范001.lean#L1091) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L1013) · [第 28 条 · 义务](行为规范001.lean#L1095) · [第 29 条 · 支持事项](条文补录1501.lean#L768) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 32 条 · 并列两项任务](条文补录1101.lean#L832) · [第 33 条 · 并列五项任务](条文补录1101.lean#L845) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 37 条 · 义务](行为规范001.lean#L1099) · [第 38 条 · 义务](行为规范001.lean#L1103) · [第 39 条 · 义务](行为规范001.lean#L1107) · [第 40 条 · 义务](行为规范001.lean#L1111) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 43 条 · 并列六项任务](条文补录1101.lean#L858) · [第 44 条 · 义务](行为规范001.lean#L1115) · [第 45 条 · 支持职责核对](条文补录2801.lean#L364) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 47 条 · 义务](行为规范001.lean#L1119) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1039) · [第 50 条 · 制度建立和完善分项核对](条文补录7201.lean#L161) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1052) · [第 52 条 · 并列两项任务](条文补录1101.lean#L871) · [第 53 条 · 健全或完善事项](条文补录1601.lean#L1065) · [第 54 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 55 条 · 并列四项任务](条文补录1101.lean#L884) · [第 56 条 · 义务](行为规范001.lean#L1123) · [第 57 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 58 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 59 条 · 责令事项核对](条文补录2601.lean#L96) · [第 60 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 61 条 · 何时开始施行](条文补录002.lean#L284) |
| [沈阳市邮政管理条例](原文/沈阳市邮政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8) | 40 | [1](沈阳市邮政管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1376) · [第 3 条 · 直接负责事项](条文补录801.lean#L731) · [第 4 条 · 为字限定与同案行为核对](条文补录8101.lean#L176) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1117) · [第 6 条 · 义务](行为规范001.lean#L1164) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 9 条 · 阶段义务](条文补录501.lean#L444) · [第 10 条 · 义务](行为规范001.lean#L1168) · [第 11 条 · 条件义务](条文补录401.lean#L977) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 13 条 · 义务](行为规范001.lean#L1172) · [第 14 条 · 并列行为核对](条文补录2301.lean#L404) · [第 15 条 · 日数余量](条文补录002.lean#L422) · [第 16 条 · 并列两项任务](条文补录1101.lean#L949) · [第 17 条 · 依法履行事项核对](条文补录5501.lean#L54) · [第 18 条 · 条件义务](条文补录401.lean#L990) · [第 19 条 · 期限余量](数值规则.lean#L610) · [第 20 条 · 义务](行为规范001.lean#L1176) · [第 21 条 · 分项禁止](条文补录301.lean#L1392) · [第 22 条 · 分项禁止](条文补录301.lean#L1413) · [第 23 条 · 分项禁止](条文补录301.lean#L1433) · [第 24 条 · 禁止行为](条文补录002.lean#L437) · [第 25 条 · 义务](行为规范001.lean#L1180) · [第 26 条 · 义务](行为规范001.lean#L1184) · [第 27 条 · 日数余量](条文补录002.lean#L456) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 29 条 · 加强工作](条文补录1701.lean#L584) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 31 条 · 罚款区间](条文补录002.lean#L471) · [第 32 条 · 限期指令核对](条文补录2601.lean#L110) · [33](沈阳市邮政管理条例.lean#L24) · [第 34 条 · 罚款区间](条文补录002.lean#L485) · [35](沈阳市邮政管理条例.lean#L37) · [第 36 条 · 罚款区间](条文补录002.lean#L499) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 38 条 · 罚款区间](条文补录002.lean#L512) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 40 条 · 何时开始施行](条文补录14202.lean#L588) |
| [沈阳市公共体育设施条例](原文/沈阳市公共体育设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 3 条 · 地域和事项](条文补录301.lean#L46) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 7 条 · 鼓励事项](条文补录1501.lean#L180) · [第 8 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 9 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 10 条 · 条件义务](条文补录401.lean#L106) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 两项禁止](条文补录601.lean#L105) · [第 13 条 · 普遍禁止](条文补录701.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L58) · [第 15 条 · 数量下限](条文补录101.lean#L24) · [第 16 条 · 必经手续要求](条文补录3501.lean#L13) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 义务](行为规范001.lean#L62) · [第 19 条 · 义务](行为规范001.lean#L66) · [第 20 条 · 清单义务适用](条文补录2001.lean#L13) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 25 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 27 条 · 何时开始施行](条文补录14202.lean#L70) |
| [沈阳市农田水利设施条例](原文/沈阳市农田水利设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 条件义务](条文补录401.lean#L132) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 7 条 · 规定要求核对](条文补录1401.lean#L78) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 会同分工核对](条文补录4401.lean#L28) · [第 11 条 · 条件义务](条文补录401.lean#L145) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L220) · [第 14 条 · 任一情形](条文补录001.lean#L484) · [第 15 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 16 条 · 禁止行为](条文补录001.lean#L501) · [第 17 条 · 禁止](行为规范001.lean#L224) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 20 条 · 会同职责核对](条文补录2801.lean#L65) · [第 21 条 · 罚款区间](数值规则.lean#L76) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 23 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 24 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 26 条 · 何时开始施行](条文补录14202.lean#L126) |
| [沈阳市国民经济和社会发展计划审批监督条例](原文/沈阳市国民经济和社会发展计划审批监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 7 条 · 报告报送要求](条文补录2401.lean#L37) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 9 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 10 条 · 编制文件](条文补录1601.lean#L285) · [第 11 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 12 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 13 条 · 期限余量](数值规则.lean#L104) · [第 14 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 15 条 · 如实提供](条文补录1201.lean#L104) · [第 16 条 · 通知告知要求](条文补录2401.lean#L50) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 20 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 21 条 · 何时开始施行](条文补录14202.lean#L168) |
| [沈阳市地上不可移动文物和地下文物保护条例](原文/沈阳市地上不可移动文物和地下文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L131) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 5 条 · 分项禁止](条文补录301.lean#L146) · [第 6 条 · 同句分段核对禁止与义务](条文补录13001.lean#L12) · [第 7 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 8 条 · 协调关系核对](条文补录2701.lean#L64) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 10 条 · 同句分段核对禁止与义务](条文补录13001.lean#L30) · [第 11 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 12 条 · 配合职责核对](条文补录2801.lean#L104) · [第 13 条 · 日数余量](条文补录001.lean#L546) · [第 14 条 · 分句条件义务](条文补录601.lean#L157) · [第 15 条 · 期限余量](数值规则.lean#L117) · [第 16 条 · 罚款上限](条文补录101.lean#L134) · [第 17 条 · 罚款区间](条文补录001.lean#L559) · [第 18 条 · 罚款区间](条文补录001.lean#L572) · [第 19 条 · 罚款区间](条文补录001.lean#L585) · [第 20 条 · 同版引条前件](条文补录10201.lean#L30) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 22 条 · 何时开始施行](条文补录14202.lean#L182) |
| [沈阳市城市供水用水管理条例](原文/沈阳市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 地域和事项](条文补录301.lean#L192) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 6 条 · 并列工作原则逐项记录](条文补录11101.lean#L46) · [第 7 条 · 奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 义务](行为规范001.lean#L299) · [第 9 条 · 办理管理主体](条文补录2201.lean#L103) · [第 10 条 · 分句条件义务](条文补录601.lean#L261) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 12 条 · 分句条件义务](条文补录601.lean#L274) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 14 条 · 任一情形](条文补录001.lean#L686) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 16 条 · 任一情形](条文补录001.lean#L704) · [第 17 条 · 义务](行为规范001.lean#L303) · [第 18 条 · 并列义务](条文补录401.lean#L197) · [第 19 条 · 普遍禁止](条文补录701.lean#L53) · [第 20 条 · 条件义务](条文补录401.lean#L210) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 23 条 · 办理管理主体](条文补录2201.lean#L116) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L287) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 27 条 · 禁止行为](条文补录001.lean#L721) · [第 28 条 · 条件义务](条文补录401.lean#L223) · [第 29 条 · 条件义务](条文补录401.lean#L236) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 31 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 32 条 · 并列原则核对](条文补录1401.lean#L130) · [第 33 条 · 日数余量](条文补录001.lean#L740) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 35 条 · 条件义务](条文补录401.lean#L249) · [第 36 条 · 禁止行为](条文补录001.lean#L755) · [第 37 条 · 禁止](行为规范001.lean#L307) · [第 38 条 · 数量下限](条文补录101.lean#L194) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 40 条 · 逐年办理](条文补录1201.lean#L143) · [第 41 条 · 义务](行为规范001.lean#L311) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 43 条 · 任一情形](条文补录001.lean#L773) · [第 44 条 · 数量下限](条文补录101.lean#L210) · [第 45 条 · 罚款区间](条文补录001.lean#L792) · [第 46 条 · 罚款区间](条文补录001.lean#L805) · [第 47 条 · 罚款区间](数值规则.lean#L156) · [第 48 条 · 罚款区间](条文补录001.lean#L818) · [第 49 条 · 罚款区间](条文补录001.lean#L831) · [第 50 条 · 罚款区间](条文补录001.lean#L852) · [第 51 条 · 罚款区间](条文补录001.lean#L865) · [第 52 条 · 罚款区间](条文补录001.lean#L878) · [第 53 条 · 罚款区间](条文补录001.lean#L894) · [第 54 条 · 罚款区间](条文补录001.lean#L910) · [第 55 条 · 罚款区间](条文补录001.lean#L928) · [第 56 条 · 罚款区间](条文补录001.lean#L942) · [第 57 条 · 罚款区间](条文补录001.lean#L955) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 59 条 · 何时开始施行](条文补录001.lean#L968) |
| [沈阳市城市公共汽车客运管理条例](原文/沈阳市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L208) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 适应关系核对](条文补录2701.lean#L90) · [第 6 条 · 鼓励事项](条文补录1501.lean#L208) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 11 条 · 普遍禁止](条文补录701.lean#L66) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 13 条 · 可选办理方式](条文补录3101.lean#L138) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 15 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 17 条 · 分句条件义务](条文补录601.lean#L313) · [第 18 条 · 阶段义务](条文补录501.lean#L145) · [第 19 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L49) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 21 条 · 全部条件](条文补录001.lean#L981) · [第 22 条 · 条件许可行为](条文补录901.lean#L103) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 24 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 28 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 30 条 · 提前量](条文补录101.lean#L222) · [第 31 条 · 会同办理](条文补录1201.lean#L156) · [第 32 条 · 提前量](条文补录101.lean#L234) · [第 33 条 · 分项义务](条文补录301.lean#L224) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 35 条 · 提前量](条文补录101.lean#L245) · [第 36 条 · 任一情形](条文补录001.lean#L999) · [第 37 条 · 分项义务](条文补录301.lean#L245) · [第 38 条 · 分项义务](条文补录301.lean#L265) · [第 39 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L11) · [第 40 条 · 义务](行为规范001.lean#L318) · [第 41 条 · 会同办理](条文补录1201.lean#L169) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 43 条 · 任一情形](条文补录001.lean#L1015) · [第 44 条 · 任一情形](条文补录001.lean#L1034) · [第 45 条 · 罚款区间](条文补录001.lean#L1051) · [第 46 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 47 条 · 罚款区间](数值规则.lean#L169) · [第 48 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 50 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 51 条 · 何时开始施行](条文补录14202.lean#L224) |
| [沈阳市城市排水管理条例](原文/沈阳市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 5 条 · 义务](行为规范001.lean#L397) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L401) · [第 10 条 · 并列原则核对](条文补录1401.lean#L221) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 12 条 · 标准规范核对](条文补录1401.lean#L234) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 15 条 · 分项义务](条文补录301.lean#L411) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 17 条 · 期限余量](数值规则.lean#L223) · [第 18 条 · 工作日数余量](条文补录001.lean#L1340) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 20 条 · 立即办理](条文补录1201.lean#L273) · [第 21 条 · 义务](行为规范001.lean#L405) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 24 条 · 条件许可行为](条文补录901.lean#L129) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 26 条 · 分项义务](条文补录301.lean#L426) · [第 27 条 · 及时办理](条文补录1201.lean#L286) · [第 28 条 · 义务](行为规范001.lean#L409) · [第 29 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 30 条 · 决定审批主体](条文补录2201.lean#L155) · [第 31 条 · 禁止行为](条文补录001.lean#L1353) · [第 32 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 34 条 · 罚款区间](条文补录001.lean#L1366) · [第 35 条 · 责令事项及前提核对](条文补录13701.lean#L137) · [第 36 条 · 罚款区间](条文补录001.lean#L1379) · [第 37 条 · 同版引条前件](条文补录10201.lean#L48) · [第 38 条 · 罚款区间](条文补录001.lean#L1392) · [第 39 条 · 罚款区间](条文补录001.lean#L1405) · [第 40 条 · 罚款区间](条文补录001.lean#L1418) · [第 41 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 42 条 · 条件许可行为](条文补录901.lean#L142) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 44 条 · 可选参照与事项核对](条文补录8501.lean#L123) · [第 45 条 · 何时开始施行](条文补录001.lean#L1431) |
| [沈阳市大气污染防治条例](原文/沈阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L580) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 8 条 · 义务](行为规范001.lean#L527) · [第 9 条 · 公示公开要求](条文补录2401.lean#L76) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 11 条 · 义务](行为规范001.lean#L531) · [第 12 条 · 义务](行为规范001.lean#L535) · [第 13 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 14 条 · 分句条件禁止](条文补录601.lean#L469) · [第 15 条 · 立即办理](条文补录1201.lean#L312) · [第 16 条 · 义务](行为规范001.lean#L539) · [第 17 条 · 工作日数余量](条文补录001.lean#L1661) · [第 18 条 · 条件授权分支核对](条文补录3701.lean#L194) · [第 19 条 · 义务](行为规范001.lean#L543) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L493) · [第 21 条 · 并列义务](条文补录401.lean#L522) · [第 22 条 · 义务](行为规范001.lean#L547) · [第 23 条 · 义务](行为规范001.lean#L551) · [第 24 条 · 义务](行为规范001.lean#L555) · [第 25 条 · 并列两项任务](条文补录1101.lean#L221) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 28 条 · 义务](行为规范001.lean#L559) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 30 条 · 主体许可行为](条文补录901.lean#L233) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 32 条 · 义务](行为规范001.lean#L563) · [第 33 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 34 条 · 清单义务适用](条文补录2001.lean#L41) · [第 35 条 · 分句条件义务](条文补录601.lean#L482) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 37 条 · 分句条件义务](条文补录601.lean#L495) · [第 38 条 · 义务](行为规范001.lean#L567) · [第 39 条 · 义务](行为规范001.lean#L571) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 41 条 · 层级履行核对](条文补录4701.lean#L43) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 44 条 · 分句条件义务](条文补录601.lean#L508) · [第 45 条 · 并列义务](条文补录401.lean#L535) · [第 46 条 · 义务](行为规范001.lean#L575) · [第 47 条 · 义务](行为规范001.lean#L579) · [第 48 条 · 罚款区间](条文补录001.lean#L1676) · [第 49 条 · 罚款区间](数值规则.lean#L291) · [第 50 条 · 责令事项核对](条文补录2601.lean#L40) · [第 51 条 · 罚款区间](条文补录001.lean#L1689) · [第 52 条 · 罚款区间](条文补录001.lean#L1702) · [第 53 条 · 罚款区间](条文补录001.lean#L1716) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 56 条 · 法律法规转致](条文补录1001.lean#L338) · [第 57 条 · 何时开始施行](条文补录14202.lean#L294) |
| [沈阳市学前教育条例](原文/沈阳市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L596) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 职责分工事项](条文补录801.lean#L326) · [第 5 条 · 义务](行为规范001.lean#L586) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 7 条 · 标准规范核对](条文补录1401.lean#L312) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 9 条 · 条件义务](条文补录401.lean#L561) · [第 10 条 · 两项禁止](条文补录601.lean#L521) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 12 条 · 期限余量](数值规则.lean#L304) · [第 13 条 · 提前量](条文补录101.lean#L330) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 15 条 · 义务](行为规范001.lean#L590) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 17 条 · 立即办理](条文补录1201.lean#L338) · [第 18 条 · 支持职责核对](条文补录2801.lean#L208) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 21 条 · 义务](行为规范001.lean#L594) · [第 22 条 · 办理程度核对](条文补录2501.lean#L221) · [第 23 条 · 并列依据核对](条文补录2301.lean#L166) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 26 条 · 两项措施逐项核对](条文补录10401.lean#L107) · [第 27 条 · 条件义务](条文补录401.lean#L574) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 31 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 32 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 35 条 · 同版引款前件](条文补录10201.lean#L66) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 38 条 · 何时开始施行](条文补录14202.lean#L322) |
| [沈阳市居家养老服务条例](原文/沈阳市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L679) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 5 条 · 比例下限](条文补录101.lean#L356) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [第 7 条 · 分项义务](条文补录301.lean#L695) · [第 8 条 · 清单义务适用](条文补录2001.lean#L69) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 10 条 · 鼓励事项](条文补录1501.lean#L334) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 12 条 · 条件义务](条文补录401.lean#L600) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 15 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [第 17 条 · 清单义务适用](条文补录2001.lean#L83) · [第 18 条 · 鼓励事项](条文补录1501.lean#L362) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 20 条 · 办理程度核对](条文补录2501.lean#L260) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L636) · [第 23 条 · 义务](行为规范001.lean#L628) · [第 24 条 · 政策表述与资格](条文补录1901.lean#L167) · [第 25 条 · 制定文件](条文补录1601.lean#L649) · [第 26 条 · 职责分工事项](条文补录801.lean#L341) · [第 27 条 · 并列三项任务](条文补录1101.lean#L260) · [第 28 条 · 及时办理](条文补录1201.lean#L403) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 30 条 · 限期指令核对](条文补录2601.lean#L54) · [第 31 条 · 罚款区间](数值规则.lean#L336) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 33 条 · 何时开始施行](条文补录001.lean#L1769) |
| [沈阳市工业热力管理条例](原文/沈阳市工业热力管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 并列原则核对](条文补录1401.lean#L325) · [第 6 条 · 义务](行为规范001.lean#L635) · [第 7 条 · 并列行为核对](条文补录2301.lean#L194) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 9 条 · 条件禁止](条文补录401.lean#L613) · [第 10 条 · 办理管理主体](条文补录2201.lean#L233) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 12 条 · 义务](行为规范001.lean#L639) · [第 13 条 · 立即办理](条文补录1201.lean#L416) · [第 14 条 · 清单禁止适用](条文补录2001.lean#L97) · [第 15 条 · 义务](行为规范001.lean#L643) · [第 16 条 · 分项义务](条文补录301.lean#L715) · [第 17 条 · 期限余量](数值规则.lean#L349) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L208) · [第 19 条 · 提前量](条文补录101.lean#L380) · [第 20 条 · 禁止行为](条文补录001.lean#L1782) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 22 条 · 会同分工核对](条文补录4401.lean#L44) · [第 23 条 · 责令事项核对](条文补录2601.lean#L68) · [第 24 条 · 罚款上限](条文补录101.lean#L391) · [第 25 条 · 罚款区间](条文补录001.lean#L1795) · [第 26 条 · 任一情形](条文补录001.lean#L1808) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 28 条 · 何时开始施行](条文补录14202.lean#L336) |
| [沈阳市工会劳动法律监督条例](原文/沈阳市工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L730) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 5 条 · 清单义务适用](条文补录2001.lean#L111) · [第 6 条 · 可选行为逐份记录核对](条文补录9101.lean#L138) · [第 7 条 · 并列依据核对](条文补录2301.lean#L208) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 11 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 14 条 · 期限余量](数值规则.lean#L362) · [第 15 条 · 日数余量](条文补录001.lean#L1821) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 17 条 · 职责清单中适用项目的记录](条文补录12801.lean#L29) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L147) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 24 条 · 何时开始施行](条文补录14202.lean#L350) |
| [沈阳市市政基础设施工程质量管理条例](原文/沈阳市市政基础设施工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 职责分工事项](条文补录801.lean#L371) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 5 条 · 并列两项任务](条文补录1101.lean#L273) · [第 6 条 · 加强工作](条文补录1701.lean#L168) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 9 条 · 条件义务](条文补录401.lean#L626) · [第 10 条 · 义务](行为规范001.lean#L650) · [第 11 条 · 义务](行为规范001.lean#L654) · [第 12 条 · 义务](行为规范001.lean#L658) · [第 13 条 · 规定要求核对](条文补录1401.lean#L338) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 15 条 · 并列行为核对](条文补录2301.lean#L222) · [第 16 条 · 义务](行为规范001.lean#L662) · [第 17 条 · 义务与禁止](条文补录601.lean#L599) · [第 18 条 · 并列行为核对](条文补录2301.lean#L236) · [第 19 条 · 并列行为核对](条文补录2301.lean#L250) · [第 20 条 · 义务](行为规范001.lean#L666) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 23 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L688) · [第 25 条 · 罚款区间](数值规则.lean#L375) · [第 26 条 · 司法机关追究分支](条文补录1001.lean#L442) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 28 条 · 何时开始施行](条文补录001.lean#L1834) |
| [沈阳市建筑市场管理条例](原文/沈阳市建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L746) · [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 职责分工事项](条文补录801.lean#L386) · [第 5 条 · 义务](行为规范001.lean#L673) · [第 6 条 · 并列行为核对](条文补录2301.lean#L264) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 9 条 · 阶段义务](条文补录501.lean#L288) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 11 条 · 鼓励事项](条文补录1501.lean#L376) · [第 12 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L677) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 15 条 · 义务](行为规范001.lean#L681) · [第 16 条 · 义务](行为规范001.lean#L685) · [第 17 条 · 工作日数余量](条文补录001.lean#L1847) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 21 条 · 义务](行为规范001.lean#L689) · [第 22 条 · 当场办理](条文补录1201.lean#L442) · [第 23 条 · 义务](行为规范001.lean#L693) · [第 24 条 · 两项禁止](条文补录601.lean#L638) · [第 25 条 · 两项禁止](条文补录601.lean#L651) · [第 26 条 · 并列两项任务](条文补录1101.lean#L286) · [第 27 条 · 直接负责事项](条文补录801.lean#L401) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 31 条 · 职责分工事项](条文补录801.lean#L416) · [第 32 条 · 并列行为核对](条文补录2301.lean#L278) · [第 33 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 34 条 · 制定文件](条文补录1601.lean#L714) · [第 35 条 · 分句条件义务](条文补录601.lean#L664) · [第 36 条 · 罚款区间](条文补录001.lean#L1863) · [第 37 条 · 罚款区间](条文补录001.lean#L1876) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 39 条 · 处理依据转引核对](条文补录13701.lean#L227) · [40](施行日期.lean#L1) |
| [沈阳市教育督导条例](原文/沈阳市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 8 条 · 范围含有明示项目](条文补录21201.lean#L34) · [第 9 条 · 清单义务适用](条文补录2001.lean#L125) · [第 10 条 · 逐项职权核对](条文补录4301.lean#L28) · [第 11 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 12 条 · 分类列举的正向归入](条文补录21201.lean#L56) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 14 条 · 义务](行为规范001.lean#L73) · [第 15 条 · 条件许可行为](条文补录901.lean#L311) · [第 16 条 · 主体许可行为](条文补录901.lean#L324) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 18 条 · 条件义务](条文补录401.lean#L639) · [第 19 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 21 条 · 何时开始施行](条文补录14202.lean#L392) |
| [沈阳市数字经济促进条例](原文/沈阳市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L914) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 4 条 · 加强工作](条文补录1701.lean#L220) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 6 条 · 加强工作](条文补录1701.lean#L233) · [第 7 条 · 加强工作](条文补录1701.lean#L246) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L247) · [第 9 条 · 支持职责核对](条文补录2801.lean#L260) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 11 条 · 办理程度核对](条文补录2501.lean#L312) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 13 条 · 加强工作](条文补录1701.lean#L259) · [第 14 条 · 义务](行为规范001.lean#L730) · [第 15 条 · 推动职责核对](条文补录2801.lean#L273) · [第 16 条 · 并列两项任务](条文补录1101.lean#L299) · [第 17 条 · 会同办理](条文补录1201.lean#L520) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 19 条 · 并列两项任务](条文补录1101.lean#L312) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 21 条 · 结合情形核对](条文补录2701.lean#L207) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 23 条 · 并列三项任务](条文补录1101.lean#L325) · [第 24 条 · 并列两项任务](条文补录1101.lean#L338) · [第 25 条 · 并列两项任务](条文补录1101.lean#L351) · [第 26 条 · 并列两项任务](条文补录1101.lean#L364) · [第 27 条 · 并列三项任务](条文补录1101.lean#L377) · [第 28 条 · 并列两项任务](条文补录1101.lean#L390) · [第 29 条 · 义务](行为规范001.lean#L734) · [第 30 条 · 支持事项](条文补录1501.lean#L460) · [第 31 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 32 条 · 并列两项任务](条文补录1101.lean#L403) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 34 条 · 义务](行为规范001.lean#L738) · [第 35 条 · 并列五项任务](条文补录1101.lean#L416) · [第 36 条 · 并列义务](条文补录401.lean#L652) · [第 37 条 · 支持职责核对](条文补录2801.lean#L286) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 39 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 40 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 41 条 · 何时开始施行](条文补录001.lean#L2047) |
| [沈阳市林地建设保护条例](原文/沈阳市林地建设保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L947) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 5 条 · 并列两项任务](条文补录1101.lean#L442) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 7 条 · 并列两项任务](条文补录1101.lean#L455) · [第 8 条 · 及时办理](条文补录1201.lean#L546) · [第 9 条 · 编制文件](条文补录1601.lean#L753) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L766) · [第 13 条 · 办理程度核对](条文补录2501.lean#L325) · [第 14 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 15 条 · 并列两项任务](条文补录1101.lean#L468) · [第 16 条 · 并列行为核对](条文补录2301.lean#L306) · [第 17 条 · 加强工作](条文补录1701.lean#L272) · [第 18 条 · 条件义务](条文补录401.lean#L691) · [第 19 条 · 条件义务](条文补录401.lean#L704) · [第 20 条 · 数量上限](条文补录101.lean#L441) · [第 21 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L163) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 23 条 · 分句条件义务](条文补录601.lean#L742) · [第 24 条 · 同版引条前件](条文补录10201.lean#L102) · [第 25 条 · 同版引条前件](条文补录10201.lean#L120) · [第 26 条 · 责令停止事项核对](条文补录8901.lean#L86) · [第 27 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L65) · [第 28 条 · 责令停止事项核对](条文补录8901.lean#L101) · [第 29 条 · 同版引款前件](条文补录10201.lean#L138) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 31 条 · 何时开始施行](条文补录14202.lean#L420) |
| [沈阳市民用建筑供热用热管理条例](原文/沈阳市民用建筑供热用热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 原则适用核对](条文补录3801.lean#L152) · [第 5 条 · 两项措施逐项核对](条文补录10401.lean#L145) · [第 6 条 · 义务](行为规范001.lean#L775) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 8 条 · 分句条件义务](条文补录601.lean#L755) · [第 9 条 · 规定要求核对](条文补录1401.lean#L364) · [第 10 条 · 条件禁止](条文补录401.lean#L730) · [第 11 条 · 制定编制主体](条文补录2201.lean#L298) · [第 12 条 · 条件义务](条文补录401.lean#L743) · [第 13 条 · 义务](行为规范001.lean#L779) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 16 条 · 依规办理核对](条文补录3801.lean#L166) · [第 17 条 · 阶段义务](条文补录501.lean#L327) · [第 18 条 · 分句条件义务](条文补录601.lean#L768) · [第 19 条 · 义务](行为规范001.lean#L783) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L148) · [第 21 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L33) · [第 22 条 · 事前手续条件分支](条文补录3501.lean#L69) · [第 23 条 · 条件义务](条文补录401.lean#L756) · [第 24 条 · 明示必要前提与行为顺序](条文补录23301.lean#L40) · [第 25 条 · 分项义务](条文补录301.lean#L963) · [第 26 条 · 层级权限核对](条文补录4701.lean#L73) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 28 条 · 义务](行为规范001.lean#L787) · [第 29 条 · 义务](行为规范001.lean#L791) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L236) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 32 条 · 阶段义务](条文补录501.lean#L340) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 35 条 · 条件许可行为](条文补录901.lean#L376) · [第 36 条 · 当时履责分支核对](条文补录3701.lean#L250) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 38 条 · 分项禁止](条文补录301.lean#L978) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 40 条 · 罚款区间](条文补录001.lean#L2100) · [第 41 条 · 罚款区间](条文补录001.lean#L2113) · [第 42 条 · 罚款区间](条文补录001.lean#L2126) · [第 43 条 · 罚款区间](数值规则.lean#L458) · [第 44 条 · 何时开始施行](条文补录14202.lean#L462) |
| [沈阳市气象灾害防御条例](原文/沈阳市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7) | 44 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L994) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 10 条 · 明确事项核对](条文补录3001.lean#L51) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 13 条 · 分项义务](条文补录301.lean#L1012) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 16 条 · 及时办理](条文补录1201.lean#L611) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L324) · [第 18 条 · 结合情形核对](条文补录2701.lean#L233) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 20 条 · 义务](行为规范001.lean#L821) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L364) · [第 22 条 · 义务](行为规范001.lean#L825) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 24 条 · 义务](行为规范001.lean#L829) · [第 25 条 · 周期办理](条文补录1201.lean#L624) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L337) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 28 条 · 组织活动](条文补录1701.lean#L311) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 30 条 · 组织活动](条文补录1701.lean#L324) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L350) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 36 条 · 加强工作](条文补录1701.lean#L337) · [第 37 条 · 义务](行为规范001.lean#L833) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 39 条 · 鼓励事项](条文补录1501.lean#L544) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L558) · [第 41 条 · 罚款上限](条文补录101.lean#L454) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 44 条 · 何时开始施行](条文补录001.lean#L2192) |
| [沈阳市海绵城市建设管理条例](原文/沈阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L1050) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L80) · [第 4 条 · 原则适用核对](条文补录3801.lean#L208) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L883) · [第 6 条 · 直接负责事项](条文补录801.lean#L566) · [第 7 条 · 并列三项任务](条文补录1101.lean#L520) · [第 8 条 · 并列三项任务](条文补录1101.lean#L533) · [第 9 条 · 义务](行为规范001.lean#L867) · [第 10 条 · 义务](行为规范001.lean#L871) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L259) · [第 12 条 · 规定要求核对](条文补录1401.lean#L403) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L650) · [第 16 条 · 义务](行为规范001.lean#L875) · [第 17 条 · 义务](行为规范001.lean#L879) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L896) · [第 19 条 · 阶段义务](条文补录501.lean#L366) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L909) · [第 22 条 · 禁止](行为规范001.lean#L883) · [第 23 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 24 条 · 并列行为核对](条文补录2301.lean#L348) · [第 25 条 · 法律法规转致](条文补录1001.lean#L559) · [第 26 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 28 条 · 何时开始施行](条文补录001.lean#L2266) |
| [沈阳市燃气管理条例](原文/沈阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 4 条 · 并列原则核对](条文补录1401.lean#L429) · [第 5 条 · 加强工作](条文补录1701.lean#L402) · [第 6 条 · 直接负责事项](条文补录801.lean#L611) · [第 7 条 · 并列三项任务](条文补录1101.lean#L572) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [第 10 条 · 规划方案核对](条文补录1401.lean#L442) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L533) · [第 12 条 · 普遍禁止](条文补录701.lean#L222) · [第 13 条 · 期限余量](数值规则.lean#L511) · [第 14 条 · 条件义务](条文补录401.lean#L886) · [第 15 条 · 规定要求核对](条文补录1401.lean#L455) · [第 16 条 · 义务](行为规范001.lean#L901) · [第 17 条 · 提前量](条文补录101.lean#L492) · [第 18 条 · 义务](行为规范001.lean#L905) · [第 19 条 · 义务](行为规范001.lean#L909) · [第 20 条 · 义务](行为规范001.lean#L913) · [第 21 条 · 义务与禁止](条文补录601.lean#L807) · [第 22 条 · 禁止行为](条文补录001.lean#L2299) · [第 23 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 24 条 · 并列两项任务](条文补录1101.lean#L585) · [第 25 条 · 并列两项任务](条文补录1101.lean#L598) · [第 26 条 · 会同办理](条文补录1201.lean#L676) · [第 27 条 · 义务](行为规范001.lean#L917) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L922) · [第 29 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 30 条 · 鼓励事项](条文补录1501.lean#L586) · [第 31 条 · 义务](行为规范001.lean#L921) · [第 32 条 · 义务](行为规范001.lean#L925) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L820) · [第 35 条 · 会同办理](条文补录1201.lean#L689) · [第 36 条 · 义务](行为规范001.lean#L929) · [第 37 条 · 普遍禁止](条文补录701.lean#L235) · [第 38 条 · 法律法规转致](条文补录1001.lean#L598) · [第 39 条 · 罚款区间](条文补录001.lean#L2322) · [第 40 条 · 罚款区间](条文补录001.lean#L2335) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 42 条 · 何时开始施行](条文补录001.lean#L2348) |
| [沈阳市物业管理条例](原文/沈阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L1103) · [第 3 条 · 并列四项任务](条文补录1101.lean#L611) · [第 4 条 · 直接负责事项](条文补录801.lean#L626) · [第 5 条 · 村居委员会职责](条文补录701.lean#L248) · [第 6 条 · 义务](行为规范001.lean#L936) · [第 7 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 8 条 · 义务](行为规范001.lean#L940) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 10 条 · 期限余量](数值规则.lean#L525) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 12 条 · 办理管理主体](条文补录2201.lean#L311) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 14 条 · 日数余量](条文补录001.lean#L2361) · [第 15 条 · 阶段义务](条文补录501.lean#L392) · [第 16 条 · 义务](行为规范001.lean#L944) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 18 条 · 义务](行为规范001.lean#L948) · [第 19 条 · 择一事由和适用性核对](条文补录7901.lean#L181) · [第 20 条 · 阶段义务](条文补录501.lean#L405) · [第 21 条 · 可选行为逐份记录核对](条文补录9101.lean#L192) · [第 22 条 · 日数余量](条文补录001.lean#L2375) · [第 23 条 · 分项义务](条文补录301.lean#L1119) · [第 24 条 · 日数余量](条文补录001.lean#L2395) · [第 25 条 · 清单义务适用](条文补录2001.lean#L139) · [第 26 条 · 分句条件义务](条文补录601.lean#L846) · [第 27 条 · 单独分句中的选择办理](条文补录16401.lean#L65) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 29 条 · 日数余量](条文补录002.lean#L14) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L299) · [第 31 条 · 日数余量](条文补录002.lean#L27) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 33 条 · 逐项权利核对](条文补录4301.lean#L60) · [第 34 条 · 分项义务](条文补录301.lean#L1143) · [第 35 条 · 禁止行为](条文补录002.lean#L41) · [第 36 条 · 日数余量](条文补录002.lean#L65) · [第 37 条 · 义务](行为规范001.lean#L952) · [第 38 条 · 义务](行为规范001.lean#L956) · [第 39 条 · 条件许可行为](条文补录901.lean#L402) · [第 40 条 · 条件义务](条文补录401.lean#L899) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 42 条 · 条件义务](条文补录401.lean#L912) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L390) · [第 44 条 · 并列行为核对](条文补录2301.lean#L362) · [第 45 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 47 条 · 并列义务](条文补录401.lean#L925) · [第 48 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 49 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [第 50 条 · 罚款区间](条文补录002.lean#L84) · [第 51 条 · 责令限期改正事项核对](条文补录8901.lean#L116) · [第 52 条 · 罚款区间](条文补录002.lean#L97) · [第 53 条 · 罚款区间](条文补录002.lean#L110) · [第 54 条 · 罚款区间](条文补录002.lean#L123) · [第 55 条 · 何时开始施行](条文补录14202.lean#L518) |
| [沈阳市生活垃圾管理条例](原文/沈阳市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11) | 33 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 层级职责核对](条文补录4701.lean#L88) · [第 4 条 · 直接负责事项](条文补录801.lean#L656) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 9 条 · 明确事项核对](条文补录3001.lean#L64) · [第 10 条 · 标准规范核对](条文补录1401.lean#L468) · [第 11 条 · 依规办理核对](条文补录3801.lean#L222) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L546) · [第 13 条 · 义务](行为规范001.lean#L986) · [第 14 条 · 明示途径核对](条文补录2701.lean#L285) · [第 15 条 · 鼓励事项](条文补录1501.lean#L600) · [第 16 条 · 义务](行为规范001.lean#L990) · [第 17 条 · 机构身份与应办事项记录](条文补录15001.lean#L10) · [第 18 条 · 制度运行与推行核对](条文补录14803.lean#L11) · [第 19 条 · 分项义务](条文补录301.lean#L1168) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 24 条 · 同句分段核对义务与禁止](条文补录13001.lean#L66) · [第 25 条 · 分项义务](条文补录301.lean#L1189) · [第 26 条 · 条件许可行为](条文补录901.lean#L415) · [第 27 条 · 义务](行为规范001.lean#L994) · [第 28 条 · 加强工作](条文补录1701.lean#L428) · [第 29 条 · 社会公开](条文补录1201.lean#L715) · [第 30 条 · 罚款区间](数值规则.lean#L538) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L317) · [第 33 条 · 何时开始施行](条文补录14202.lean#L532) |
| [沈阳市电梯安全条例](原文/沈阳市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1211) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L86) · [第 4 条 · 原则适用核对](条文补录3801.lean#L236) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L935) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 8 条 · 鼓励事项](条文补录1501.lean#L614) · [第 9 条 · 加强工作](条文补录1701.lean#L441) · [第 10 条 · 义务](行为规范001.lean#L1001) · [第 11 条 · 义务](行为规范001.lean#L1005) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 13 条 · 鼓励事项](条文补录1501.lean#L628) · [第 14 条 · 日数余量](条文补录002.lean#L149) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 16 条 · 义务](行为规范001.lean#L1009) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 18 条 · 普遍禁止](条文补录701.lean#L261) · [第 19 条 · 事后履责分支核对](条文补录3701.lean#L264) · [第 20 条 · 分项禁止](条文补录301.lean#L1227) · [第 21 条 · 义务限定核对·实施方](条文补录10001.lean#L96) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 24 条 · 及时办理](条文补录1201.lean#L728) · [第 25 条 · 义务](行为规范001.lean#L1013) · [第 26 条 · 期限余量](数值规则.lean#L551) · [第 27 条 · 并列两项任务](条文补录1101.lean#L624) · [第 28 条 · 及时办理](条文补录1201.lean#L741) · [第 29 条 · 并列三项任务](条文补录1101.lean#L637) · [第 30 条 · 制定文件](条文补录1601.lean#L948) · [第 31 条 · 义务](行为规范001.lean#L1017) · [第 32 条 · 分句条件义务](条文补录601.lean#L898) · [第 33 条 · 行动合法性核对](条文补录2501.lean#L403) · [第 34 条 · 配合职责核对](条文补录2801.lean#L325) · [第 35 条 · 并列两项任务](条文补录1101.lean#L650) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L961) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L278) · [第 39 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 40 条 · 分句条件义务](条文补录601.lean#L911) · [第 41 条 · 罚款区间](条文补录002.lean#L166) · [第 42 条 · 罚款区间](条文补录002.lean#L182) · [第 43 条 · 罚款区间](条文补录002.lean#L195) · [第 44 条 · 罚款区间](条文补录002.lean#L212) · [第 45 条 · 罚款区间](条文补录002.lean#L225) · [第 46 条 · 罚款区间](条文补录002.lean#L245) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 49 条 · 何时开始施行](条文补录002.lean#L258) |
| [沈阳市知识产权保护和促进条例](原文/沈阳市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L1254) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 4 条 · 并列原则核对](条文补录1401.lean#L481) · [第 5 条 · 加强工作](条文补录1701.lean#L454) · [第 6 条 · 职责分工事项](条文补录801.lean#L671) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L642) · [第 8 条 · 义务](行为规范001.lean#L80) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 10 条 · 义务](行为规范001.lean#L84) · [第 11 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 12 条 · 并列两项任务](条文补录1101.lean#L663) · [第 13 条 · 并列三项任务](条文补录1101.lean#L676) · [第 14 条 · 义务](行为规范001.lean#L88) · [第 15 条 · 义务](行为规范001.lean#L92) · [第 16 条 · 义务](行为规范001.lean#L96) · [第 17 条 · 义务](行为规范001.lean#L100) · [第 18 条 · 会同办理](条文补录1201.lean#L754) · [第 19 条 · 鼓励事项](条文补录1501.lean#L656) · [第 20 条 · 会同办理](条文补录1201.lean#L767) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 22 条 · 清单义务适用](条文补录2001.lean#L153) · [第 23 条 · 并列两项任务](条文补录1101.lean#L689) · [第 24 条 · 并列两项任务](条文补录1101.lean#L702) · [第 25 条 · 会同办理](条文补录1201.lean#L780) · [第 26 条 · 明示主体的整句履行义务](条文补录15003.lean#L11) · [第 27 条 · 加强工作](条文补录1701.lean#L467) · [第 28 条 · 并列三项任务](条文补录1101.lean#L715) · [第 29 条 · 会同职责核对](条文补录2801.lean#L338) · [第 30 条 · 会同办理](条文补录1201.lean#L793) · [第 31 条 · 鼓励事项](条文补录1501.lean#L670) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 33 条 · 并列两项任务](条文补录1101.lean#L728) · [第 34 条 · 义务](行为规范001.lean#L104) · [第 35 条 · 义务](行为规范001.lean#L108) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 37 条 · 并列两项任务](条文补录1101.lean#L741) · [第 38 条 · 并列两项任务](条文补录1101.lean#L754) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 40 条 · 机构身份与应办事项记录](条文补录13401.lean#L82) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 42 条 · 何时开始施行](条文补录14202.lean#L546) |
| [沈阳市社会信用条例](原文/沈阳市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L1270) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 4 条 · 并列六项任务](条文补录1101.lean#L767) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L974) · [第 6 条 · 分项义务](条文补录301.lean#L1286) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L100) · [第 8 条 · 并列原则核对](条文补录1401.lean#L494) · [第 9 条 · 加强工作](条文补录1701.lean#L480) · [第 10 条 · 鼓励事项](条文补录1501.lean#L684) · [第 11 条 · 并列原则核对](条文补录1401.lean#L507) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L480) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 16 条 · 义务](行为规范001.lean#L1024) · [第 17 条 · 并列三项任务](条文补录1101.lean#L780) · [第 18 条 · 可选行为及其限定核对](条文补录7601.lean#L428) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 21 条 · 义务](行为规范001.lean#L1028) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 23 条 · 义务](行为规范001.lean#L1032) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 25 条 · 许可条件与依据](条文补录2101.lean#L168) · [第 26 条 · 义务](行为规范001.lean#L1036) · [第 27 条 · 逐项权限核对](条文补录4301.lean#L76) · [第 28 条 · 义务](行为规范001.lean#L1040) · [第 29 条 · 及时办理](条文补录1201.lean#L806) · [第 30 条 · 义务](行为规范001.lean#L1044) · [第 31 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 32 条 · 鼓励事项](条文补录1501.lean#L698) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 34 条 · 义务](行为规范001.lean#L1048) · [第 35 条 · 明示主体的整句行使权利](条文补录14901.lean#L96) · [第 36 条 · 完整引文语境下的行使权利](条文补录17801.lean#L83) · [第 37 条 · 权利和权利分句分别核对](条文补录10301.lean#L92) · [第 38 条 · 期限余量](数值规则.lean#L564) · [第 39 条 · 阶段义务](条文补录501.lean#L418) · [第 40 条 · 义务](行为规范001.lean#L1052) · [第 41 条 · 并列四项任务](条文补录1101.lean#L793) · [第 42 条 · 鼓励事项](条文补录1501.lean#L712) · [第 43 条 · 义务](行为规范001.lean#L1056) · [第 44 条 · 义务](行为规范001.lean#L1060) · [第 45 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L151) · [第 47 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 48 条 · 何时开始施行](条文补录002.lean#L271) |
| [沈阳市耕地质量保护条例](原文/沈阳市耕地质量保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1341) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L114) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 5 条 · 并列义务](条文补录401.lean#L938) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1078) · [第 7 条 · 并列两项任务](条文补录1101.lean#L897) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 9 条 · 办理程度核对](条文补录2501.lean#L416) · [第 10 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 11 条 · 组织活动](条文补录1701.lean#L532) · [第 12 条 · 组织活动](条文补录1701.lean#L545) · [第 13 条 · 并列五项任务](条文补录1101.lean#L910) · [第 14 条 · 会同办理](条文补录1201.lean#L819) · [第 15 条 · 条件义务](条文补录401.lean#L951) · [第 16 条 · 义务](行为规范001.lean#L1130) · [第 17 条 · 开展活动](条文补录1701.lean#L558) · [第 18 条 · 及时办理](条文补录1201.lean#L832) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 20 条 · 层级履行核对](条文补录4701.lean#L103) · [第 21 条 · 立即办理](条文补录1201.lean#L845) · [第 22 条 · 并列三项任务](条文补录1101.lean#L923) · [第 23 条 · 并列义务](条文补录401.lean#L964) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 25 条 · 责令停止事项核对](条文补录8901.lean#L131) · [第 26 条 · 罚款区间](数值规则.lean#L579) · [第 27 条 · 罚款区间](条文补录002.lean#L297) · [第 28 条 · 责令事项及前提核对](条文补录13701.lean#L335) · [第 29 条 · 追责前提及认定核对](条文补录13701.lean#L353) · [第 30 条 · 何时开始施行](条文补录14202.lean#L574) |
| [沈阳市职业卫生监督管理条例](原文/沈阳市职业卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域及另有规定](条文补录301.lean#L1357) · [第 3 条 · 直接负责事项](条文补录801.lean#L716) · [第 4 条 · 加强工作](条文补录1701.lean#L571) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L782) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L161) · [第 7 条 · 义务](行为规范001.lean#L1137) · [第 8 条 · 分句条件禁止](条文补录601.lean#L924) · [第 9 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 10 条 · 履行双限定核对](条文补录6201.lean#L122) · [第 11 条 · 期限余量](数值规则.lean#L592) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 13 条 · 义务](行为规范001.lean#L1141) · [第 14 条 · 清单义务适用](条文补录2001.lean#L167) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 16 条 · 并列行为核对](条文补录2301.lean#L376) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 18 条 · 义务](行为规范001.lean#L1145) · [第 19 条 · 义务](行为规范001.lean#L1149) · [第 20 条 · 义务](行为规范001.lean#L1153) · [第 21 条 · 组织职责核对](条文补录2801.lean#L390) · [第 22 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L66) · [第 23 条 · 义务](行为规范001.lean#L1157) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L138) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 26 条 · 两项禁止](条文补录601.lean#L950) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 30 条 · 首项核对审议与决定事项](条文补录17501.lean#L117) · [第 31 条 · 并列行为核对](条文补录2301.lean#L390) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 33 条 · 阶段义务](条文补录501.lean#L431) · [第 34 条 · 及时办理](条文补录1201.lean#L858) · [第 35 条 · 并列两项任务](条文补录1101.lean#L936) · [第 36 条 · 禁止行为](条文补录002.lean#L310) · [第 37 条 · 罚款区间](条文补录002.lean#L333) · [第 38 条 · 罚款区间](条文补录002.lean#L348) · [第 39 条 · 罚款上限](条文补录101.lean#L518) · [第 40 条 · 罚款区间](条文补录002.lean#L361) · [第 41 条 · 罚款区间](条文补录002.lean#L377) · [第 42 条 · 罚款区间](条文补录002.lean#L396) · [第 43 条 · 罚款区间](条文补录002.lean#L409) · [第 44 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L119) · [第 45 条 · 何时开始施行](条文补录14401.lean#L28) |
| [沈阳市防御雷电灾害条例](原文/沈阳市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919) | 35 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 地域和事项](条文补录301.lean#L1451) · [第 3 条 · 直接负责事项](条文补录801.lean#L746) · [第 4 条 · 多项原则分项复核](条文补录14802.lean#L11) · [第 5 条 · 并列义务](条文补录401.lean#L1003) · [第 6 条 · 鼓励支持职责核对](条文补录2801.lean#L403) · [第 7 条 · 加强工作](条文补录1701.lean#L597) · [第 8 条 · 加强工作](条文补录1701.lean#L610) · [第 9 条 · 两项禁止](条文补录601.lean#L963) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 13 条 · 前件合读与禁止行为](条文补录15301.lean#L551) · [第 14 条 · 条件义务](条文补录401.lean#L1016) · [第 15 条 · 工作日数余量](条文补录002.lean#L525) · [第 16 条 · 条件义务](条文补录401.lean#L1029) · [第 17 条 · 清单义务适用](条文补录2001.lean#L181) · [第 18 条 · 期限余量](数值规则.lean#L625) · [第 19 条 · 逐年办理](条文补录1201.lean#L871) · [第 20 条 · 义务限定核对·实施方](条文补录10001.lean#L117) · [第 21 条 · 并列行为核对](条文补录2301.lean#L418) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L976) · [第 24 条 · 及时办理](条文补录1201.lean#L884) · [第 25 条 · 立即办理](条文补录1201.lean#L897) · [第 26 条 · 组织职责核对](条文补录2801.lean#L416) · [第 27 条 · 义务](行为规范001.lean#L1191) · [第 28 条 · 罚款区间](条文补录002.lean#L539) · [第 29 条 · 罚款区间](条文补录002.lean#L552) · [第 30 条 · 罚款区间](条文补录002.lean#L568) · [第 31 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 32 条 · 履职行为行政处分核对](条文补录3401.lean#L96) · [第 33 条 · 条件许可行为](条文补录901.lean#L428) · [第 34 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 35 条 · 何时开始施行](条文补录002.lean#L585) |
| [沈阳市院前医疗急救管理条例](原文/沈阳市院前医疗急救管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745) | 20 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L1467) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 4 条 · 并列三项任务](条文补录1101.lean#L962) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L796) · [第 7 条 · 组织开展活动](条文补录1701.lean#L623) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L1130) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 10 条 · 并列主体的禁止行为](条文补录13101.lean#L26) · [第 11 条 · 义务](行为规范001.lean#L1198) · [第 12 条 · 并列两项任务](条文补录1101.lean#L975) · [第 13 条 · 鼓励事项](条文补录1501.lean#L810) · [第 14 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 15 条 · 加强工作](条文补录1701.lean#L636) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L159) · [第 17 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 19 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L81) · [第 20 条 · 何时开始施行](条文补录002.lean#L598) |
| [沈阳市集体合同条例](原文/沈阳市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L1484) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 4 条 · 义务](行为规范001.lean#L1205) · [第 5 条 · 直接负责事项](条文补录801.lean#L761) · [第 6 条 · 指定主体共同办理的核对](条文补录13901.lean#L146) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L205) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 9 条 · 比例下限](条文补录101.lean#L533) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 11 条 · 日数余量](条文补录002.lean#L611) · [第 12 条 · 主体许可行为](条文补录901.lean#L441) · [第 13 条 · 分项义务](条文补录301.lean#L1500) · [第 14 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 15 条 · 日数余量](条文补录002.lean#L627) · [第 16 条 · 清单义务适用](条文补录2001.lean#L195) · [第 17 条 · 可选行为记录](条文补录9901.lean#L31) · [第 18 条 · 数量上限](条文补录101.lean#L548) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L989) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 21 条 · 比例下限](条文补录101.lean#L559) · [第 22 条 · 日数余量](条文补录002.lean#L643) · [第 23 条 · 适用语境与禁止行为](条文补录13801.lean#L317) · [第 24 条 · 可选行为记录](条文补录9901.lean#L50) · [第 25 条 · 任一情形](条文补录002.lean#L657) · [第 26 条 · 适用语境与选择办理](条文补录13801.lean#L334) · [第 27 条 · 在字限定与同案行为核对](条文补录8101.lean#L191) · [第 28 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 29 条 · 可选行为记录](条文补录9901.lean#L69) · [第 30 条 · 比例下限](条文补录101.lean#L575) · [第 31 条 · 日数余量](条文补录002.lean#L674) · [第 32 条 · 义务限定核对·处置对象](条文补录10001.lean#L138) · [第 33 条 · 期限余量](数值规则.lean#L639) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 35 条 · 任一情形](条文补录002.lean#L688) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 37 条 · 何时开始施行](条文补录14202.lean#L602) |
