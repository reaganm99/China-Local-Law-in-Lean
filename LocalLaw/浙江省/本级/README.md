# 浙江省地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 234 件**　共归档 234 件，其中 16 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 9,757 / 9,757 个可计条号，其中 9,539 条涉及具体规则，另有 218 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中国（浙江）自由贸易试验区条例](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050)

索引公布日 2022-03-18，施行日 2022-05-01。

> 第七条　鼓励和支持自贸试验区就法律、法规未禁止的事项先行先试，对标国际国内先进经验和规则，探索改革创新。
> 改革创新出现失误，但是符合国家和省确定的改革方向，决策程序符合法律、法规规定，且勤勉尽责、未牟取私利，主动挽回损失、消除不良影响或者有效阻止危害结果发生的，对有关单位和个人不作负面评价，免除相关责任。

[第 7 条 · 第二款改革创新失误的容错 · 查看 Lean 形式化](中国（浙江）自由贸易试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款改革创新失误的容错。符合改革方向和决策程序，且勤勉尽责、未牟取私利，并满足任一补救条件时，免除相关责任且不作负面评价。 -/
def protectedAfterError (aligned lawful diligent privateGain recovered mitigated prevented : Bool) : Bool :=
  aligned && lawful && diligent && !privateGain && (recovered || mitigated || prevented)

theorem privateGainBlocksProtection (a l d r m p : Bool) :
    protectedAfterError a l d true r m p = false := by
  simp [protectedAfterError]

example : protectedAfterError true true true false false false true = true := by decide
example : protectedAfterError true true true false false false false = false := by decide
```

</details>

> 第十一条　省、片区所在地设区的市人民政府根据自贸试验区建设的实际需要，依法向片区管理机构授予相关的省级、市级管理权限。
> 省、片区所在地设区的市人民政府及其有关部门应当根据自贸试验区建设的实际需要，将其管理权限委托片区管理机构或者相关管理部门行使，但法律、行政法规明确规定不能委托行使的除外。
> 片区管理机构可以根据自贸试验区建设的实际需要，提出授权或者委托事项清单，依照法定程序报有权机关批准后向社会公布。

[第 11 条 · 第二款管理权限委托 · 查看 Lean 形式化](中国（浙江）自由贸易试验区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款管理权限委托。根据建设实际需要委托管理权限，但法律或行政法规明确规定不得委托的除外。 -/
def delegationRequired (needed barredByLaw barredByAdministrativeRegulation : Bool) : Bool :=
  needed && !(barredByLaw || barredByAdministrativeRegulation)

theorem administrativeBarBlocksDelegation (needed barredByLaw : Bool) :
    delegationRequired needed barredByLaw true = false := by
  simp [delegationRequired]

example : delegationRequired true false false = true := by decide
example : delegationRequired true true false = false := by decide
```

</details>

### [义乌国际贸易综合改革试验区条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第二十五条　金融机构和依法获得跨境支付业务资质的非银行支付机构，可以按照规定为跨境电子商务提供跨境本外币支付结算服务。

[第 25 条 · 跨境电子商务支付结算 · 查看 Lean 形式化](义乌国际贸易综合改革试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨境电子商务支付结算。金融机构或有相应资质的非银行支付机构可以按照规定提供服务。 -/
inductive PaymentProvider where
  | financialInstitution
  | nonbankPaymentInstitution (qualified : Bool)

def paymentPermitted (provider : PaymentProvider) (compliesWithRules : Bool) : Bool :=
  match provider with
  | .financialInstitution => compliesWithRules
  | .nonbankPaymentInstitution qualified => qualified && compliesWithRules

theorem unqualifiedNonbankExcluded (compliesWithRules : Bool) :
    paymentPermitted (.nonbankPaymentInstitution false) compliesWithRules = false := rfl

example : paymentPermitted (.nonbankPaymentInstitution true) true = true := rfl
example : paymentPermitted .financialInstitution false = false := rfl
```

</details>

> 第三十六条　法律、行政法规和国务院在国际贸易综合改革方面有新的改革要求和举措的，按照新的规定执行。
> 义乌试验区管委会可以依照本条例，根据国际贸易综合改革需要制定具体办法。

[第 36 条 · 国际贸易综合改革的新规定 · 查看 Lean 形式化](义乌国际贸易综合改革试验区条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国际贸易综合改革的新规定。法律、行政法规和国务院有新的相关改革要求和举措时，执行新的规定。 -/
def applyNewReformRules (statute regulation stateCouncil : Bool) : Bool :=
  statute || regulation || stateCouncil

theorem stateCouncilRuleTriggers (statute regulation : Bool) :
    applyNewReformRules statute regulation true = true := by
  cases statute <;> cases regulation <;> rfl

example : applyNewReformRules false false true = true := rfl
example : applyNewReformRules false false false = false := rfl
```

</details>

### [浙江省“千万工程”条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209)

索引公布日 2024-11-27，施行日 2025-01-01。

> 第八条　省、设区的市、县（市、区）、乡镇（街道）、村主要负责人对本区域实施“千万工程”工作全面负责。
> 省、设区的市、县（市、区）应当健全实施“千万工程”工作协调机制，强化资源整合和督促落实，研究解决重大事项和重大问题。

[第 8 条 · 各层级主要负责人及工作协调机制 · 查看 Lean 形式化](浙江省“千万工程”条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各层级主要负责人及工作协调机制。五个层级的主要负责人全面负责，省、设区市和县级还须健全工作协调机制。 -/
inductive WorkTier where
  | province | prefecture | county | township | village

def workDuties : WorkTier → Bool × Bool
  | .province | .prefecture | .county => (true, true)
  | .township | .village => (true, false)

theorem coordinationImpliesLeadResponsibility (tier : WorkTier)
    (_h : (workDuties tier).2 = true) : (workDuties tier).1 = true := by
  cases tier <;> rfl

example : workDuties .county = (true, true) := rfl
example : workDuties .village = (true, false) := rfl
```

</details>

> 第十四条　各级人民政府依法向本级人民代表大会或者其常务委员会、上一级人民政府报告乡村振兴促进工作情况时，应当将实施“千万工程”工作情况作为报告的重要事项。

[第 14 条 · 各级政府依法作出的乡村振兴促进工作报告 · 查看 Lean 形式化](浙江省“千万工程”条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级政府依法作出的乡村振兴促进工作报告。在向本级人大或其常委会或者上一级政府依法报告乡村振兴促进工作时，须将工程实施情况作为重要事项。 -/
inductive ReportRecipient where
  | sameLevelCongress | sameLevelStandingCommittee | higherGovernment | other

def requiresProjectReport (statutoryRevitalizationReport : Bool) :
    ReportRecipient → Bool
  | .sameLevelCongress | .sameLevelStandingCommittee | .higherGovernment =>
    statutoryRevitalizationReport
  | .other => false

theorem standingCommitteeReportIncludesProject :
    requiresProjectReport true .sameLevelStandingCommittee = true := rfl

example : requiresProjectReport true .higherGovernment = true := rfl
example : requiresProjectReport true .other = false := rfl
example : requiresProjectReport false .sameLevelCongress = false := rfl
```

</details>

### [浙江省专利条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2)

索引公布日 2015-09-25。

> 第二十二条　省、设区的市专利行政部门负责调解专利纠纷，处理专利侵权纠纷，依职权查处假冒专利、重复侵权、有重大影响的专利侵权案件。
> 有条件的县（市、区）专利行政部门，经设区的市人民政府决定，可以行使前款规定的职权。
> 本条第一款规定的有重大影响的专利侵权案件的范围，由省专利行政部门规定。

[第 22 条 · 第二款县级专利行政部门职权 · 查看 Lean 形式化](浙江省专利条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款县级专利行政部门职权。对具备条件的县级专利行政部门，须经设区的市人民政府决定，才可行使第一款所列职权。 -/
def countyPatentPowers (qualified cityDecision : Bool) : Bool :=
  qualified && cityDecision

theorem county_powers_when_qualified_and_approved
    (qualified cityDecision : Bool) (hq : qualified = true)
    (hd : cityDecision = true) :
    countyPatentPowers qualified cityDecision = true := by
  simp [countyPatentPowers, hq, hd]

example : countyPatentPowers true true = true := by decide
example : countyPatentPowers true false = false := by decide
example : countyPatentPowers false true = false := by decide
```

</details>

> 第三十七条　从事专利代理、信息咨询、检索、评估、运营等中介服务机构，依法取得设立登记后，方可从事专利服务。法律、行政法规规定应当具备相应资格、资质的，应当依法取得相应资格、资质。
> 专利代理、信息咨询、检索、评估、运营等中介服务机构及其工作人员，应当依法开展中介服务，加强自律，不得出具虚假报告和以不正当手段招揽业务，不得与当事人串通牟取不正当利益，不得损害国家利益和公共利益，不得损害专利申请人、专利权人、利害关系人的合法权益。

[第 37 条 · 第一款专利中介服务机构登记与资质 · 查看 Lean 形式化](浙江省专利条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款专利中介服务机构登记与资质。须依法取得设立登记。另有法律或行政法规要求资格或资质的，还须依法取得相应资格或资质。 -/
def patentServiceEntryConditions (registered qualificationsRequired qualificationsObtained : Bool) : Bool :=
  registered && (!qualificationsRequired || qualificationsObtained)

theorem registered_without_additional_requirements (obtained : Bool) :
    patentServiceEntryConditions true false obtained = true := by
  simp [patentServiceEntryConditions]

example : patentServiceEntryConditions true true true = true := by decide
example : patentServiceEntryConditions true true false = false := by decide
example : patentServiceEntryConditions false false true = false := by decide
```

</details>

### [浙江省中医药条例](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574)

索引公布日 2021-09-30，施行日 2022-01-01。

> 第九条　省、设区的市、县（市）人民政府应当至少举办一所具有中医药特色的综合性中医医院。区人民政府举办综合性中医医院由设区的市人民政府根据医疗服务需求统筹安排。经省中医药主管部门确认，已经举办民族医医院的县可以不再举办综合性中医医院。
> 省、设区的市人民政府举办的综合性中医医院应当达到三级甲等医院建设标准，县（市、区）人民政府举办的综合性中医医院应当达到二级甲等医院以上建设标准。

[第 9 条 · 第一款的县级举办义务及例外 · 查看 Lean 形式化](浙江省中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的县级举办义务及例外。县在已举办民族医医院且经省中医药主管部门确认时可以免于另办综合性中医医院 -/
def countyHospitalMinimum (ethnicHospital provincialConfirmation : Bool) : Nat :=
  if ethnicHospital && provincialConfirmation then 0 else 1

theorem county_requires_confirmation (ethnicHospital : Bool) :
    countyHospitalMinimum ethnicHospital false = 1 := by
  cases ethnicHospital <;> rfl

example : countyHospitalMinimum true true = 0 := rfl
example : countyHospitalMinimum false true = 1 := rfl
```

</details>

> 第二十五条　县级以上人民政府应当结合本地实际，利用中医药资源优势，推动中医药与养生保健、养老服务、文化、旅游、体育等产业的融合发展，创建国家级中医药健康旅游示范基地或者省级中医药文化养生旅游示范基地；有条件的地方还应当建设中医药特色小镇和特色街区。

[第 25 条 · 县级以上人民政府的示范基地和特色设施建设 · 查看 Lean 形式化](浙江省中医药条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的示范基地和特色设施建设。两类示范基地至少创建其一，有条件的地方还须同时建设特色小镇和特色街区 -/
def developmentMeasuresMet (nationalBase provincialBase hasConditions
    specialtyTown specialtyDistrict : Bool) : Bool :=
  (nationalBase || provincialBase) &&
    (!hasConditions || (specialtyTown && specialtyDistrict))

theorem conditional_district_required (nationalBase provincialBase specialtyTown : Bool) :
    developmentMeasuresMet nationalBase provincialBase true specialtyTown false = false := by
  cases specialtyTown <;> simp [developmentMeasuresMet]

example : developmentMeasuresMet false true true true true = true := rfl
example : developmentMeasuresMet false false false true true = false := rfl
example : developmentMeasuresMet true false false false false = true := rfl
```

</details>

### [浙江省义务教育条例](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867)

索引公布日 2021-09-30，施行日 2021-09-30。

> 第四十六条　县级以上人民政府未依法履行义务教育经费保障职责，或者未按照国家和省规定制定、调整学校设置规划的，由上级人民政府责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 46 条 · 县级以上人民政府未履行义务教育经费保障或学校设置规划职责 · 查看 Lean 形式化](浙江省义务教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府未履行义务教育经费保障或学校设置规划职责。两种违法情形任一触发上级人民政府责令限期改正，情节严重时并触发责任人员处分 -/
def art46Consequences (fundingFailure planningFailure serious : Bool) : Bool × Bool :=
  let violation := fundingFailure || planningFailure
  (violation, violation && serious)

theorem fundingFailureRequiresCorrection (planningFailure serious : Bool) :
    (art46Consequences true planningFailure serious).1 = true := rfl

example : art46Consequences false true true = (true, true) := by decide
example : art46Consequences false false true = (false, false) := by decide
example : art46Consequences true false false = (true, false) := by decide
```

</details>

> 第四十七条　县级以上人民政府教育主管部门将学校分为重点学校和非重点学校，或者以学科考试成绩、升学率作为考评学校、教师的单一标准的，由本级人民政府或者上级人民政府教育主管部门责令限期改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 47 条 · 县级以上人民政府教育主管部门对学校分类或以单一标准考评学校和教师 · 查看 Lean 形式化](浙江省义务教育条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府教育主管部门对学校分类或以单一标准考评学校和教师。划分重点与非重点学校、单以学科考试成绩考评或单以升学率考评的，触发责令限期改正与通报批评。情节严重的，触发责任人员处分 -/
def art47Consequences
    (keySchoolDivision soleExamCriterion soleAdmissionCriterion serious : Bool) :
    Bool × Bool × Bool :=
  let violation := keySchoolDivision || soleExamCriterion || soleAdmissionCriterion
  (violation, violation, violation && serious)

theorem seriousSoleAdmissionCriterionTriggersAllConsequences
    (division exams : Bool) :
    art47Consequences division exams true true = (true, true, true) := by
  cases division <;> cases exams <;> decide

example : art47Consequences false true false false = (true, true, false) := by decide
example : art47Consequences false false false true = (false, false, false) := by decide
```

</details>

### [浙江省乌溪江环境保护若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b)

索引公布日 2009-11-27。

> 第二条　本规定所称乌溪江是指浙江省境内衢江汇合口以上的乌溪江干流、支流。

[第 2 条 · 乌溪江的定义 · 查看 Lean 形式化](浙江省乌溪江环境保护若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乌溪江的定义。必须在浙江省境内且位于衢江汇合口以上，涵盖干流和支流。 -/
def isWuxijiang (inZhejiang upstreamOfQujiangConfluence mainOrTributary : Bool) : Bool :=
  inZhejiang && upstreamOfQujiangConfluence && mainOrTributary

theorem outsideZhejiangExcluded (upstream mainOrTributary : Bool) :
    isWuxijiang false upstream mainOrTributary = false := by
  rfl

example : isWuxijiang true true true = true := by decide
example : isWuxijiang true false true = false := by decide
```

</details>

> 第九条　省和乌溪江流域的市、县、区农业、林业、渔业、环保等行政主管部门应当推广、发展无公害产品、绿色产品、有机产品。采取有效措施，防治和减少种植业、养殖业和农产品加工业所产生的污染。

[第 9 条 · 主管部门防治农业污染 · 查看 Lean 形式化](浙江省乌溪江环境保护若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门防治农业污染。模型涵盖省级主管部门以及乌溪江流域市、县、区主管部门，并检验产品推广发展和污染防治减排两项职责。 -/
inductive AuthorityLevel where
  | province | city | county | district | other

def coveredDepartment (level : AuthorityLevel) (inBasin : Bool) : Bool :=
  match level with
  | .province => true
  | .city | .county | .district => inBasin
  | .other => false

def fulfillsArticleNine (level : AuthorityLevel) (inBasin promotesProducts takesPollutionMeasures : Bool) :
    Bool :=
  !(coveredDepartment level inBasin) || (promotesProducts && takesPollutionMeasures)

theorem basinCityRequiresPollutionMeasures :
    fulfillsArticleNine .city true true false = false := by decide

example : fulfillsArticleNine .district true true true = true := by decide
example : fulfillsArticleNine .province false false true = false := by decide
```

</details>

### [浙江省乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5)

索引公布日 2021-07-30，施行日 2021-09-01。

> 第五十五条　县（市、区）人民政府通过土地整治，将农村建设用地垦造为农用地后腾出的建设用地指标，应当按照国家和省有关规定优先用于土地整治项目所在村的产业、公共服务设施和村民住宅用地；节余的建设用地指标调剂取得的收益，应当按照国家和省有关规定全部用于土地整治涉及的村民住宅改建和基础设施、公共服务设施建设以及耕地地力培育、整治后耕地的后续管理维护等支出。

[第 55 条 · 第二句 · 查看 Lean 形式化](浙江省乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。节余建设用地指标调剂所得收益，按国家和省有关规定全部用在条文列举的支出等范围内。 -/
inductive ConsolidationExpense where
  | affectedVillagerHousingReconstruction
  | affectedInfrastructureConstruction
  | affectedPublicServiceFacilityConstruction
  | cultivatedLandFertilityImprovement
  | subsequentCultivatedLandMaintenance
  | otherAuthorized
  | unrelated

def allowedConsolidationExpense : ConsolidationExpense → Bool
  | .unrelated => false
  | _ => true

def transferredQuotaProceedsComply
    (total : Nat) (outlays : List (ConsolidationExpense × Nat)) : Prop :=
  (outlays.map Prod.snd).sum = total ∧
    ∀ entry ∈ outlays, allowedConsolidationExpense entry.1 = true

theorem eligibleUseOfTransferredQuotaProceeds
    (h : transferredQuotaProceedsComply total outlays) (entry : ConsolidationExpense × Nat)
    (included : entry ∈ outlays) : allowedConsolidationExpense entry.1 = true :=
  h.2 entry included

example : transferredQuotaProceedsComply 10
    [(.affectedVillagerHousingReconstruction, 4), (.subsequentCultivatedLandMaintenance, 6)] := by
  constructor
  · rfl
  · intro entry included
    simp at included
    rcases included with rfl | rfl <;> rfl

example : ¬ transferredQuotaProceedsComply 10 [(.unrelated, 10)] := by
  intro h
  have incompatible := h.2 (.unrelated, 10) (by simp)
  contradiction

example : ¬ transferredQuotaProceedsComply 10 [(.cultivatedLandFertilityImprovement, 9)] :=
  fun h => (by decide : (9 : Nat) ≠ 10) h.1
```

</details>

> 第五十六条　在符合国土空间规划和用途管制的前提下，农村集体经济组织经法定程序可以将废弃的集体公益性建设用地、依法收回的闲置宅基地转变为集体经营性建设用地，并通过公开、公平、公正方式出让、出租。

[第 56 条 · 用地转换和后续出让、出租 · 查看 Lean 形式化](浙江省乡村振兴促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用地转换和后续出让、出租。农村集体经济组织须满足国土空间规划、用途管制和法定程序，方可将列举的土地转换为集体经营性建设用地。后续出让、出租须公开、公平、公正。 -/
inductive RuralConversionLand where
  | abandonedCollectivePublicWelfareLand
  | lawfullyRecoveredIdleHomestead
  | other

def eligibleConversionLand : RuralConversionLand → Bool
  | .other => false
  | _ => true

def eligibleRuralConversion (land : RuralConversionLand)
    (planCompliant useControlCompliant statutoryProcedure : Bool) : Bool :=
  eligibleConversionLand land && planCompliant && useControlCompliant && statutoryProcedure

def eligibleRuralDisposition (conversionAllowed openProcess fairProcess impartialProcess : Bool) :
    Bool :=
  conversionAllowed && openProcess && fairProcess && impartialProcess

theorem dispositionRequiresEligibleConversion
    (h : eligibleRuralDisposition
      (eligibleRuralConversion land plan useControl procedure) openProcess fair impartial = true) :
    eligibleRuralConversion land plan useControl procedure = true ∧
      openProcess = true ∧ fair = true ∧ impartial = true := by
  simpa [eligibleRuralDisposition, Bool.and_eq_true, and_assoc] using h

example : eligibleRuralDisposition (eligibleRuralConversion
    .lawfullyRecoveredIdleHomestead true true true) true true true = true := by decide
example : eligibleRuralDisposition (eligibleRuralConversion
    .abandonedCollectivePublicWelfareLand true false true) true true true = false := by decide
example : eligibleRuralDisposition (eligibleRuralConversion
    .abandonedCollectivePublicWelfareLand true true true) true false true = false := by decide
```

</details>

### [浙江省乡镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101)

索引公布日 2023-07-28，施行日 2023-08-01。

> 第十一条　乡镇人民代表大会设专职主席，并可以设副主席一人至二人；经济比较发达或者人口较多的乡镇应当配备专职副主席。
> 乡镇人民代表大会主席、副主席由人民代表大会从代表中选出，任期与本届人民代表大会任期相同。
> 乡镇人民代表大会主席、副主席为主席团成员。

[第 11 条 · 乡镇人大主席和副主席设置 · 查看 Lean 形式化](浙江省乡镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇人大主席和副主席设置。主席须专职，副主席至多两人，经济比较发达或者人口较多时至少有一名专职副主席。 -/
def chairStaffing (chairFullTime developed populous : Bool)
    (deputies fullTimeDeputies : Nat) : Prop :=
  chairFullTime = true ∧ deputies ≤ 2 ∧ fullTimeDeputies ≤ deputies ∧
    ((developed || populous) = true → 1 ≤ fullTimeDeputies)

theorem developmentOrPopulationRequiresDeputy
    (chairFullTime developed populous : Bool) (deputies fullTimeDeputies : Nat)
    (h : chairStaffing chairFullTime developed populous deputies fullTimeDeputies)
    (trigger : (developed || populous) = true) : 1 ≤ fullTimeDeputies :=
  h.2.2.2 trigger

example : chairStaffing true false false 0 0 := by unfold chairStaffing; decide
example : ¬ chairStaffing true false true 1 0 := by unfold chairStaffing; decide
example : chairStaffing true true false 2 1 := by unfold chairStaffing; decide
```

</details>

> 第二十条　乡镇人民代表大会举行会议七日前，主席团应当将会议举行时间和会议事项通知代表，并至少提前一天将会议资料送达代表。临时举行的乡镇人民代表大会会议，不受上述时间规定限制。

[第 20 条 · 会议通知和资料送达期限 · 查看 Lean 形式化](浙江省乡镇人民代表大会工作条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议通知和资料送达期限。常规会议的两项时限须同时满足，临时会议适用时间例外。 -/
def meetingTiming (temporary : Bool) (noticeDays materialDays : Nat) : Prop :=
  temporary = true ∨ (7 ≤ noticeDays ∧ 1 ≤ materialDays)

theorem ordinaryMeetingRequiresAdvanceMaterials (noticeDays materialDays : Nat)
    (h : meetingTiming false noticeDays materialDays) : 1 ≤ materialDays := by
  rcases h with h | h
  · cases h
  · exact h.2

example : meetingTiming false 7 1 := by unfold meetingTiming; decide
example : ¬ meetingTiming false 7 0 := by unfold meetingTiming; decide
example : meetingTiming true 0 0 := by unfold meetingTiming; decide
```

</details>

### [浙江省交通建设工程质量和安全生产管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第二十三条　施工、监理单位设立的试验检测机构或者工地临时试验室，应当按照规定要求配备具有相应知识技能的专业人员和必需的仪器设备，定期开展仪器设备检定、校准和检测能力的验证、比对，在核定的专业和项目参数范围内按照规范开展试验检测，保证检测结果真实、准确、完整。
> 向社会提供服务的试验检测单位，应当依法取得计量认证合格证书，不得同时接受建设、监理、施工等两个以上单位对同一工程内容的试验检测委托。

[第 23 条 · 面向社会提供试验检测服务的单位 · 查看 Lean 形式化](浙江省交通建设工程质量和安全生产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 面向社会提供试验检测服务的单位。对同一工程内容并行接受两个以上单位的委托，触发禁止。 -/
def concurrentMandatesBarred (publicService : Bool) (clientsForSameContent : Nat) : Bool :=
  publicService && decide (2 ≤ clientsForSameContent)

def publicTestingPermitted (certified : Bool) (clientsForSameContent : Nat) : Bool :=
  certified && !(concurrentMandatesBarred true clientsForSameContent)

theorem certifiedProviderStillBarred (clients : Nat) (h : 2 ≤ clients) :
    publicTestingPermitted true clients = false := by
  simp [publicTestingPermitted, concurrentMandatesBarred, h]

example : publicTestingPermitted true 1 = true := by decide
example : publicTestingPermitted true 2 = false := by decide
example : publicTestingPermitted false 1 = false := by decide
```

</details>

> 第三十六条　法律、法规规定以工程合同价款作为罚款基数的，工程合同价款可以根据违法行为直接涉及或者可能影响的分项工程、分部工程、单位工程或者标段工程范围确定。

[第 36 条 · 以工程合同价款作为罚款基数时的范围选择 · 查看 Lean 形式化](浙江省交通建设工程质量和安全生产管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以工程合同价款作为罚款基数时的范围选择。法律法规规定以工程合同价款为罚款基数时，直接涉及或者可能影响的法定工程范围可以作为价款确定范围。 -/
inductive ContractScope where
  | item | division | unit | bidSection | other

def listedScope : ContractScope → Bool
  | .other => false
  | _ => true

def mayUseContractScope (statutoryBase : Bool) (scope : ContractScope)
    (directlyInvolved potentiallyAffected : Bool) : Bool :=
  statutoryBase && listedScope scope && (directlyInvolved || potentiallyAffected)

theorem potentialImpactAllowsScope (scope : ContractScope) (h : listedScope scope = true) :
    mayUseContractScope true scope false true = true := by
  simp [mayUseContractScope, h]

example : mayUseContractScope true .division false true = true := by decide
example : mayUseContractScope true .other true false = false := by decide
example : mayUseContractScope false .item true false = false := by decide
```

</details>

### [浙江省产品质量监督条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce)

索引公布日 2009-11-27。

> 第十四条　对产品质量有瑕疵但符合保障人体健康和人身、财产安全的标准或者要求的产品，必须在产品或者包装的明显部位清晰标明"处理品"、"残次品"、"等外品"等字样，并以产品说明书或者店堂、柜台告示等能为消费者知悉的方式如实说明产品的瑕疵或者实际质量状况后，方可出厂或者销售。

[第 14 条 · 有瑕疵但符合安全标准或者要求的产品 · 查看 Lean 形式化](浙江省产品质量监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有瑕疵但符合安全标准或者要求的产品。出厂或者销售前，应在产品或包装明显部位清晰标注处理品等字样，并以消费者可知悉的方式如实说明瑕疵或实际质量状况。 -/
def satisfiesDefectDisclosure (clearlyMarked truthfullyDisclosed : Bool) : Bool :=
  clearlyMarked && truthfullyDisclosed

theorem defectDisclosureRequired (clearlyMarked : Bool) :
    satisfiesDefectDisclosure clearlyMarked false = false := by
  cases clearlyMarked <;> decide

example : satisfiesDefectDisclosure true true = true := by decide
example : satisfiesDefectDisclosure true false = false := by decide
example : satisfiesDefectDisclosure false true = false := by decide
```

</details>

> 第三十二条　销售者销售本条例第八条规定的产品，有充分证据证明其不知道该产品为禁止销售的产品并提供证明其进货来源的原始发票等单证或者如实说明进货来源的，可以从轻或者减轻处罚。

[第 32 条 · 销售条例第八条规定的产品的销售者 · 查看 Lean 形式化](浙江省产品质量监督条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售条例第八条规定的产品的销售者。有充分证据证明不知道产品禁止销售，同时提供证明进货来源的原始发票等单证或者如实说明进货来源时，可以从轻或者减轻处罚。 -/
def canMitigateSellerPenalty
    (sufficientEvidenceOfIgnorance originalSourceDocuments truthfulSourceStatement : Bool) : Bool :=
  sufficientEvidenceOfIgnorance && (originalSourceDocuments || truthfulSourceStatement)

theorem sourceDocumentsCannotReplaceEvidence (documents statement : Bool) :
    canMitigateSellerPenalty false documents statement = false := rfl

example : canMitigateSellerPenalty true true false = true := by decide
example : canMitigateSellerPenalty true false true = true := by decide
example : canMitigateSellerPenalty true false false = false := by decide
```

</details>

### [浙江省人口与计划生育条例](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3)

索引公布日 2021-11-25，施行日 2021-11-25。

> 第二十七条　独生子女父母奖励费由夫妻双方所在单位各发百分之五十。夫妻一方是农村居民或者夫妻一方亡故的，独生子女父母奖励费由另一方所在单位全数发给。

[第 27 条 · 独生子女父母奖励费发放份额 · 查看 Lean 形式化](浙江省人口与计划生育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 独生子女父母奖励费发放份额。通常各单位发放一半，一方为农村居民或亡故时由另一方单位全额发放 -/
def otherEmployerShare (oneIsRural oneIsDeceased : Bool) : Nat :=
  if oneIsRural || oneIsDeceased then 100 else 50

theorem otherEmployerPaysFull (rural deceased : Bool)
    (exception : rural = true ∨ deceased = true) :
    otherEmployerShare rural deceased = 100 := by
  rcases exception with h | h
  · simp [otherEmployerShare, h]
  · simp [otherEmployerShare, h]

example : otherEmployerShare true false = 100 := by decide
example : otherEmployerShare false true = 100 := by decide
example : otherEmployerShare false false = 50 := by decide
```

</details>

> 第二十九条　农村居民持有《独生子女父母光荣证》的，在审批宅基地、村级集体经济收益分红等利益分配时，独生子女按照两人计算。农村承包土地和山林等，在同等条件下，优先照顾独生子女家庭。出台乡村振兴相关政策时应当将生活困难的独生子女户和女儿户作为重点对象。

[第 29 条 · 宅基地等利益分配中的独生子女计数 · 查看 Lean 形式化](浙江省人口与计划生育条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宅基地等利益分配中的独生子女计数。在相关利益分配场景，持证农村居民的独生子女按两人计，模型给出本款双倍计数的适用条件 -/
def doubleCountOnlyChild (ruralResident holdsCertificate : Bool) : Bool :=
  ruralResident && holdsCertificate

theorem certificateAloneDoesNotDoubleCount (ruralResident : Bool)
    (notRural : ruralResident = false) :
    doubleCountOnlyChild ruralResident true = false := by
  simp [doubleCountOnlyChild, notRural]

example : doubleCountOnlyChild true true = true := by decide
example : doubleCountOnlyChild true false = false := by decide
example : doubleCountOnlyChild false true = false := by decide
```

</details>

### [浙江省人民代表大会代表建议、批评和意见办理的规定](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289)

索引公布日 2023-11-24，施行日 2024-01-01。

> 第十三条　代表建议、批评和意见应当按照规定格式撰写，通过代表建议、批评和意见数字化应用系统提交。代表提出的建议、批评和意见还应当同时提交由代表本人签名的纸质件。

[第 13 条 · 代表建议提交的形式 · 查看 Lean 形式化](浙江省人民代表大会代表建议、批评和意见办理的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议提交的形式。按规定格式撰写，经数字化应用系统提交，同时提交本人签名的纸质件 -/
def validSubmission (requiredFormat digitalFiled signedPaperFiled : Bool) : Bool :=
  requiredFormat && digitalFiled && signedPaperFiled

theorem digitalFilingDoesNotReplaceSignedPaper :
    validSubmission true true false = false := by
  decide

example : validSubmission true true true = true := by decide
example : validSubmission true false true = false := by decide
```

</details>

> 第二十条　代表建议、批评和意见需要两个以上单位办理的，由有关单位会同办理或者分别办理。
> 对会同办理的代表建议、批评和意见，交办时应当确定主办单位和协办单位，由主办单位会同协办单位共同研究办理。

[第 20 条 · 多单位办理的交办安排 · 查看 Lean 形式化](浙江省人民代表大会代表建议、批评和意见办理的规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 多单位办理的交办安排。需要两个以上单位办理时，可以会同办理或分别办理。会同办理须明确主办和协办单位 -/
def validMultiUnitAssignment
    (unitCount : Nat) (joint leadDesignated supportDesignated : Bool) : Bool :=
  decide (2 ≤ unitCount) && (!joint || (leadDesignated && supportDesignated))

theorem jointHandlingAlsoRequiresSupportingUnit (unitCount : Nat) :
    validMultiUnitAssignment unitCount true true false = false := by
  simp [validMultiUnitAssignment]

example : validMultiUnitAssignment 2 true true true = true := by decide
example : validMultiUnitAssignment 2 false false false = true := by decide
example : validMultiUnitAssignment 2 true false true = false := by decide
```

</details>

### [浙江省人民代表大会代表议案处理办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09)

索引公布日 2006-09-30。

> 第七条　代表议案应当有案由、案据和方案。案由应当明确清楚，案据应当充分合理，方案应当具体可行。
> 代表提出地方性法规案的，一般应当同时提出法规草案文本及其说明，或者提出立法的必要性、有关依据和主要内容。

[第 7 条 · 代表提出地方性法规案时通常提交的材料 · 查看 Lean 形式化](浙江省人民代表大会代表议案处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表提出地方性法规案时通常提交的材料。法规草案文本与说明须同时具备，或者同时提供立法必要性、有关依据和主要内容。 -/
def ordinaryLegislationMaterials
    (draft explanation necessity basis mainContent : Bool) : Bool :=
  (draft && explanation) || (necessity && basis && mainContent)

theorem missingDraftExplanationRequiresAlternative (necessity basis mainContent : Bool) :
    ordinaryLegislationMaterials true false necessity basis mainContent =
      (necessity && basis && mainContent) := by
  rfl

example : ordinaryLegislationMaterials false false true true true = true := by decide
example : ordinaryLegislationMaterials true false true false true = false := by decide
```

</details>

> 第十五条　大会主席团决定列入本次会议议程的代表议案，应当交由各代表团进行审议，并同时交有关专门委员会进行审议、提出报告，再由主席团审议决定是否提请大会全体会议表决。
> 列入会议议程的议案，在交付表决前，提议案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止。

[第 15 条 · 列入会议议程的代表议案在交付表决前撤回 · 查看 Lean 形式化](浙江省人民代表大会代表议案处理办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入会议议程的代表议案在交付表决前撤回。交付表决前，提议案人要求撤回并获主席团同意，会议对该项议案的审议终止。 -/
def endsDeliberationOnWithdrawal
    (onAgenda beforeSubmissionToVote requestedByProposer presidiumConsent : Bool) : Bool :=
  onAgenda && beforeSubmissionToVote && requestedByProposer && presidiumConsent

theorem preVoteWithdrawalRequiresConsent (consent : Bool) :
    endsDeliberationOnWithdrawal true true true consent = consent := by
  rfl

example : endsDeliberationOnWithdrawal true true true true = true := by decide
example : endsDeliberationOnWithdrawal true false true true = false := by decide
example : endsDeliberationOnWithdrawal true true true false = false := by decide
```

</details>

### [浙江省人民代表大会常务委员会任免国家机关工作人员条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740)

索引公布日 2023-07-28，施行日 2023-08-01。

> 第六条　国家监察机关中的下列人员，由省人大常委会任免：
> （一）在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务时，根据省人大常委会主任会议提名，从省监察委员会副主任中决定监察委员会代理主任。代理的人选不是省监察委员会副主任的，可以由省人大常委会主任会议提名，任命为省监察委员会副主任后，决定其代理主任的职务；
> （二）根据省监察委员会主任提名，任免省监察委员会副主任、委员。

[第 6 条 · 省监察委员会代理主任 · 查看 Lean 形式化](浙江省人民代表大会常务委员会任免国家机关工作人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省监察委员会代理主任。闭会且主任不能任职时，主任会议提名后可从现任副主任中决定代理，也可先任命被提名人为副主任。 -/
def mayDecideActingDirector (recess unable nominated deputy appointedFirst : Bool) : Bool :=
  recess && unable && nominated && (deputy || appointedFirst)

theorem deputyNeedsNoPriorAppointment (appointedFirst : Bool) :
    mayDecideActingDirector true true true true appointedFirst = true := by
  cases appointedFirst <;> decide

example : mayDecideActingDirector true true true false true = true := by decide
example : mayDecideActingDirector true true true false false = false := by decide
```

</details>

> 第十五条　对提请省人大常委会任命而未获得通过的人选，提请机关认为必要的，可以再次提请省人大常委会任命。经两次提请未获得通过的，在省人大常委会本届任期内，不得再提请任命其担任同一职务。

[第 15 条 · 未获通过后的同一职务再次提请 · 查看 Lean 形式化](浙江省人民代表大会常务委员会任免国家机关工作人员条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过后的同一职务再次提请。提请机关认为必要且未触发本届同一职务的两次未通过限制时，可再次提请。 -/
def mayResubmitAfterRejection (necessary sameTerm sameOffice : Bool)
    (priorRejections : Nat) : Bool :=
  necessary && !(sameTerm && sameOffice && decide (2 ≤ priorRejections))

theorem secondRejectionBarsSameTermOffice (necessary : Bool) :
    mayResubmitAfterRejection necessary true true 2 = false := by
  cases necessary <;> decide

example : mayResubmitAfterRejection true true true 1 = true := by decide
example : mayResubmitAfterRejection true true true 2 = false := by decide
```

</details>

> 第二十五条　人事任免案应当逐人表决，根据情况也可以合并表决。
> 人事任免案以省人大常委会全体组成人员过半数通过。表决结果由会议主持人当场宣布。

[第 25 条 · 人事任免案的通过票数 · 查看 Lean 形式化](浙江省人民代表大会常务委员会任免国家机关工作人员条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人事任免案的通过票数。赞成票必须超过常委会全体组成人员的一半。 -/
def passesPersonnelVote (votes members : Nat) : Prop :=
  2 * votes > members

theorem halfDoesNotPass (votes : Nat) : ¬ passesPersonnelVote votes (2 * votes) := by
  exact Nat.lt_irrefl (2 * votes)

example : passesPersonnelVote 6 10 := by unfold passesPersonnelVote; decide
example : ¬ passesPersonnelVote 5 10 := by unfold passesPersonnelVote; decide
```

</details>

### [浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c03f327b2a)

索引公布日 2021-09-30，施行日 2021-09-30。

> 第三条　对违反行政管理秩序的行为可以设定处以三万元以下的罚款。但对直接关系人身健康、生命财产安全以及直接涉及公共安全、生态环境保护、有限自然资源开发利用方面的违反行政管理秩序的行为，可以设定处以十万元以下的罚款。

[第 3 条 · 政府规章设定罚款的金额上限 · 查看 Lean 形式化](浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府规章设定罚款的金额上限。违反行政管理秩序行为的一般上限为三万元，直接关系或涉及条列事项的上限为十万元 -/
def specifiedFineInterest
    (personalHealth lifeOrProperty publicSafety environment limitedResources : Bool) : Bool :=
  personalHealth || lifeOrProperty || publicSafety || environment || limitedResources

def fineWithinCap (orderViolation specifiedInterest : Bool) (amount : Nat) : Prop :=
  orderViolation = true ∧ amount ≤ (if specifiedInterest then 100000 else 30000)

theorem fineCapByCategory (amount : Nat) :
    (fineWithinCap true true amount ↔ amount ≤ 100000) ∧
    (fineWithinCap true false amount ↔ amount ≤ 30000) := by
  simp [fineWithinCap]

example : fineWithinCap true (specifiedFineInterest false false false true false) 100000 := by
  unfold fineWithinCap
  decide
example : ¬ fineWithinCap true (specifiedFineInterest false false false false false) 30001 := by
  unfold fineWithinCap
  decide
example : ¬ fineWithinCap false true 1 := by
  unfold fineWithinCap
  decide
```

</details>

> 第四条　省人民政府、设区的市人民政府制定规章时，应当在规定的罚款限额内，遵循过罚相当原则，根据违法行为性质和社会危害程度等因素，设定合理的罚款幅度。

[第 4 条 · 政府制定规章时设定罚款幅度 · 查看 Lean 形式化](浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府制定规章时设定罚款幅度。以罚款幅度的上端核查限额，并将过罚相当、违法行为性质、社会危害程度和幅度合理性作为独立判断输入 -/
def acceptableFineRange (upper cap : Nat)
    (proportionate natureConsidered harmConsidered reasonable : Bool) : Prop :=
  upper ≤ cap ∧ proportionate = true ∧ natureConsidered = true ∧
    harmConsidered = true ∧ reasonable = true

theorem excessiveFineRangeFails (upper cap : Nat)
    (proportionate natureConsidered harmConsidered reasonable : Bool)
    (excess : cap < upper) :
    ¬ acceptableFineRange upper cap proportionate natureConsidered harmConsidered reasonable :=
  fun compliance => (Nat.not_le_of_lt excess) compliance.1

example : acceptableFineRange 30000 30000 true true true true := by
  unfold acceptableFineRange
  decide
example : ¬ acceptableFineRange 30001 30000 true true true true := by
  unfold acceptableFineRange
  decide
example : ¬ acceptableFineRange 10000 30000 true true false true := by
  unfold acceptableFineRange
  decide
```

</details>

### [浙江省人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第十三条　常务委员会举行会议时，应当召开全体会议、分组会议，也可以根据需要召开联组会议。
> 全体会议和联组会议由常务委员会主任或者副主任主持。分组会议由小组召集人主持，召集人应当按照会议日程，组织对各项议程进行逐项审议。

[第 13 条 · 常委会会议形式 · 查看 Lean 形式化](浙江省人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议形式。举行常委会会议应召开全体会议和分组会议；根据需要可以召开联组会议。 -/
def meetingTypesCompliant (plenary grouped joint jointNeeded : Bool) : Bool :=
  plenary && grouped && (!joint || jointNeeded)

theorem groupRequiredDespiteJointMeeting (plenary jointNeeded : Bool) :
    meetingTypesCompliant plenary false true jointNeeded = false := by
  cases plenary <;> rfl

example : meetingTypesCompliant true true true true = true := rfl
example : meetingTypesCompliant true true true false = false := rfl
```

</details>

> 第三十三条　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及其所属部门、省监察委员会、省高级人民法院、省人民检察院的质询案。

[第 33 条 · 常委会书面质询 · 查看 Lean 形式化](浙江省人民代表大会常务委员会议事规则.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会书面质询。会议期间五名以上组成人员联名，可以向常委会书面提出针对条文列举对象的质询案。 -/
def maySubmitQuestion (members : Nat) (inSession written listedTarget : Bool) : Bool :=
  decide (5 ≤ members) && inSession && written && listedTarget

theorem fewerThanFiveInsufficient (members : Nat) (h : members < 5)
    (inSession written listedTarget : Bool) :
    maySubmitQuestion members inSession written listedTarget = false := by
  have insufficient : ¬ 5 ≤ members := Nat.not_le_of_lt h
  simp [maySubmitQuestion, insufficient]

example : maySubmitQuestion 5 true true true = true := rfl
example : maySubmitQuestion 6 true false true = false := rfl
```

</details>

### [浙江省人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e)

索引公布日 2021-01-30，施行日 2021-01-30。

> 第四十三条　本省出席全国人民代表大会代表的候选人数，应比应选人数多五分之一至二分之一，进行差额选举。
> 提名的候选人数超过前款规定的，由主席团将全部候选人名单提交全体代表酝酿、讨论，进行预选，根据预选时得票多少的顺序，按照选举办法确定的具体差额比例，确定正式候选人名单。

[第 43 条 · 第一款候选人数差额 · 查看 Lean 形式化](浙江省人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款候选人数差额。候选人数较应选人数多五分之一至二分之一，按整数交叉乘积表达。 -/
def article43CandidateRatio (seats candidates : Nat) : Prop :=
  seats ≤ candidates ∧ seats ≤ 5 * (candidates - seats) ∧
    2 * (candidates - seats) ≤ seats

theorem article43CandidateRatioFromSurplus (seats surplus : Nat)
    (minSurplus : seats ≤ 5 * surplus) (maxSurplus : 2 * surplus ≤ seats) :
    article43CandidateRatio seats (seats + surplus) := by
  unfold article43CandidateRatio
  rw [Nat.add_sub_cancel_left]
  exact ⟨Nat.le_add_right seats surplus, minSurplus, maxSurplus⟩

example : article43CandidateRatio 10 12 := by unfold article43CandidateRatio; decide
example : article43CandidateRatio 10 15 := by unfold article43CandidateRatio; decide
example : ¬ article43CandidateRatio 10 11 := by unfold article43CandidateRatio; decide
example : ¬ article43CandidateRatio 10 16 := by unfold article43CandidateRatio; decide
```

</details>

> 第六十五条　在主席团会议上，主席团成员和列席主席团会议的代表每人可以就同一议题发言两次，第一次不超过二十分钟，第二次不超过十分钟；经会议主持人许可，发言时间可以适当延长。

[第 65 条 · 主席团会议同一议题的单次发言 · 查看 Lean 形式化](浙江省人民代表大会议事规则.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团会议同一议题的单次发言。发言次序限第一次及第二次，通常时限分别是二十分钟及十分钟，经主持人许可可适当延长，以是否落入该次获准延长范围为输入。 -/
def article65SpeechWithinLimit (turn minutes : Nat) (withinApprovedExtension : Bool) : Bool :=
  (turn == 1 && (decide (minutes ≤ 20) || withinApprovedExtension)) ||
  (turn == 2 && (decide (minutes ≤ 10) || withinApprovedExtension))

theorem article65ThirdSpeechOutsideLimit (minutes : Nat) (withinApprovedExtension : Bool) :
    article65SpeechWithinLimit 3 minutes withinApprovedExtension = false := rfl

example : article65SpeechWithinLimit 1 20 false = true := by decide
example : article65SpeechWithinLimit 2 11 false = false := by decide
example : article65SpeechWithinLimit 2 11 true = true := by decide
```

</details>

### [浙江省价格条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e)

索引公布日 2013-11-22。

> 第十条　经营者与交易相对人不得就商品和服务达成下列价格垄断协议：
> （一）固定向第三人转售的价格；
> （二）限定向第三人转售的最低价格；
> （三）法律、法规、规章规定的其他价格垄断协议。

[第 10 条 · 经营者与交易相对人的转售价格协议 · 查看 Lean 形式化](浙江省价格条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者与交易相对人的转售价格协议。固定第三人转售价格、限制第三人转售最低价格，或者属于法律法规规章规定的其他价格垄断协议，均落入本条禁止范围。 -/
def prohibitedResaleAgreement (fixedPrice minimumPrice otherStatutory : Bool) : Bool :=
  fixedPrice || minimumPrice || otherStatutory

theorem minimum_resale_price_triggers_prohibition (otherStatutory : Bool) :
    prohibitedResaleAgreement false true otherStatutory = true := by
  cases otherStatutory <;> decide

example : prohibitedResaleAgreement false false true = true := by decide
example : prohibitedResaleAgreement false false false = false := by decide
```

</details>

> 第二十条　价格主管部门进行定价成本监审时，定价成本应当依据经营者正常生产经营活动过程中发生的合理费用进行核算。下列费用不得列入定价成本：
> （一）不符合《中华人民共和国会计法》等有关法律、行政法规和财务会计制度规定的费用；
> （二）因捐赠、赞助和支付罚款、违约金而产生的费用；
> （三）与定价的商品、服务生产经营活动无关的费用；
> （四）不符合相关商品、服务定价成本监审办法规定的其他费用。

[第 20 条 · 价格主管部门对定价成本的监审核算 · 查看 Lean 形式化](浙江省价格条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 价格主管部门对定价成本的监审核算。以正常生产经营中的合理费用为基础，并排除违法或不合会计规定、捐赠赞助及罚款违约金、与定价项目无关、违反其他监审规定的费用。 -/
def allowablePricingExpense
    (normalAndReasonable accountingNoncompliant donationSponsorshipOrPenalty
      unrelated otherAuditNoncompliant : Bool) : Bool :=
  normalAndReasonable && !accountingNoncompliant && !donationSponsorshipOrPenalty &&
    !unrelated && !otherAuditNoncompliant

theorem specified_expenses_excluded :
    allowablePricingExpense true false true false false = false := by decide

example : allowablePricingExpense true false false false false = true := by decide
example : allowablePricingExpense true false false true false = false := by decide
```

</details>

### [浙江省企业民主管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476)

索引公布日 2010-03-30。

> 第十四条　职工代表大会届期一般与本企业工会届期相同。
> 如遇企业停产停业、改制、重组等特殊情况，以书面形式报上一级工会同意，可以提前或者延期换届。

[第 14 条 · 企业职工代表大会的特殊换届安排 · 查看 Lean 形式化](浙江省企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业职工代表大会的特殊换届安排。提前或延期换届须有特殊情况，并书面报上一级工会同意。 -/
def alteredTermAllowed (specialCircumstances submittedInWriting superiorUnionAgreed : Bool) : Bool :=
  specialCircumstances && submittedInWriting && superiorUnionAgreed

theorem writtenSubmissionNecessary (specialCircumstances superiorUnionAgreed : Bool) :
    alteredTermAllowed specialCircumstances false superiorUnionAgreed = false := by
  cases specialCircumstances <;> rfl

example : alteredTermAllowed true true true = true := rfl
example : alteredTermAllowed true false true = false := rfl
example : alteredTermAllowed true true false = false := rfl
```

</details>

> 第二十五条　罢免职工董事、职工监事，应当有三分之一以上的职工代表或者十分之一以上职工联名提议，并经职工代表大会或者职工大会通过。

[第 25 条 · 职工董事、职工监事的罢免程序 · 查看 Lean 形式化](浙江省企业民主管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工董事、职工监事的罢免程序。职工代表联名达到三分之一或职工联名达到十分之一，且职工代表大会或职工大会通过。 -/
def removalAllowed (representativeSigners representatives employeeSigners employees : Nat)
    (assemblyApproved : Bool) : Prop :=
  ((0 < representatives ∧ representatives ≤ 3 * representativeSigners) ∨
   (0 < employees ∧ employees ≤ 10 * employeeSigners)) ∧ assemblyApproved = true

theorem approvalCannotReplaceSignatureThreshold
    {representativeSigners representatives employeeSigners employees : Nat}
    (representativeShortfall : 3 * representativeSigners < representatives)
    (employeeShortfall : 10 * employeeSigners < employees) :
    ¬ removalAllowed representativeSigners representatives employeeSigners employees true := by
  rintro ⟨representativesMet | employeesMet, _⟩
  · exact (Nat.not_lt_of_ge representativesMet.2) representativeShortfall
  · exact (Nat.not_lt_of_ge employeesMet.2) employeeShortfall

example : removalAllowed 10 30 0 100 true := by
  unfold removalAllowed
  decide

example : removalAllowed 0 30 10 100 true := by
  unfold removalAllowed
  decide

example : ¬ removalAllowed 9 30 9 100 true := by
  unfold removalAllowed
  decide

example : ¬ removalAllowed 10 30 10 100 false := by
  unfold removalAllowed
  decide
```

</details>

### [浙江省优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632)

索引公布日 2024-01-26，施行日 2024-03-01。

> 第十六条　省人民政府应当建立全省统一的公共资源交易平台，制定公共资源交易目录，并向社会公布。
> 除法律、法规另有规定外，列入公共资源交易目录的项目，应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。
> 公共资源交易平台应当依法公开交易程序、结果、监督等信息，优化场所、信息、档案和专家抽取等服务，保障市场主体及时获取有关信息并平等参与交易活动。

[第 16 条 · 公共资源交易目录项目的交易方式和平台 · 查看 Lean 形式化](浙江省优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共资源交易目录项目的交易方式和平台。目录内项目原则上应依法以竞争性方式在公共资源交易平台交易，法律、法规另有规定的情形除外。 -/
def meetsCatalogTransactionRule
    (cataloged statutoryException competitive publicPlatform : Bool) : Prop :=
  cataloged = true → statutoryException = false →
    competitive = true ∧ publicPlatform = true

theorem catalogProjectRequiresPlatform (competitive : Bool) :
    ¬ meetsCatalogTransactionRule true false competitive false := by
  intro rule
  have platform := (rule rfl rfl).2
  cases platform

example : meetsCatalogTransactionRule true false true true := by
  intro _ _
  exact ⟨rfl, rfl⟩

example : ¬ meetsCatalogTransactionRule true false false true := by
  intro rule
  have competitive := (rule rfl rfl).1
  cases competitive

example : meetsCatalogTransactionRule true true false false := by
  intro _ impossible
  cases impossible
```

</details>

> 第二十九条　市场主体申请行政机关出具相关证明或者实施其他赋予权益行为的，法律、法规、规章对实施该行为未作规定，但实施该行为不损害国家利益、社会公共利益和其他单位、个人合法权益的，行政机关可以依市场主体的申请予以实施。

[第 29 条 · 未有规定的证明出具或其他赋予权益行为 · 查看 Lean 形式化](浙江省优化营商环境条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未有规定的证明出具或其他赋予权益行为。在市场主体提出申请、法律法规规章未规定该行为且实施不损害三类受保护利益时，行政机关可依申请实施。 -/
def mayActOnUnregulatedApplication
    (requested unregulated harmsState harmsPublic harmsOthers : Bool) : Prop :=
  requested = true ∧ unregulated = true ∧ harmsState = false ∧
    harmsPublic = false ∧ harmsOthers = false

theorem publicHarmBarsArticle29Permission
    (requested unregulated harmsState harmsOthers : Bool) :
    ¬ mayActOnUnregulatedApplication requested unregulated harmsState true harmsOthers := by
  intro permission
  have noPublicHarm := permission.2.2.2.1
  cases noPublicHarm

example : mayActOnUnregulatedApplication true true false false false :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

example : ¬ mayActOnUnregulatedApplication true true false false true := by
  intro permission
  have noHarmToOthers := permission.2.2.2.2
  cases noHarmToOthers
```

</details>

### [浙江省促进中小微企业发展条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7)

索引公布日 2023-01-16，施行日 2023-03-01。

> 第四十六条　经济和信息化主管部门可以通过发放服务券等方式，对购买市场化服务的中小微企业给予支持。服务券可以用于提供创业辅导、人才引进、技能培训、数字化应用、质量认证、市场开拓等服务。
> 服务券可以在全省范围内使用，探索在长三角地区通用通兑。服务券的使用管理办法，由省经济和信息化主管部门会同省财政部门制定。
> 中小微企业使用科技创新券的，按照省有关规定执行。

[第 46 条 · 服务券在本省使用的适用情形 · 查看 Lean 形式化](浙江省促进中小微企业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务券在本省使用的适用情形。经济和信息化主管部门可以通过服务券支持购买市场化服务的中小微企业，服务券可在全省使用。 -/
def provincialVoucherEligible (isSME buysMarketService usedInProvince : Bool) : Bool :=
  isSME && buysMarketService && usedInProvince

theorem provincialVoucherScope (sme market localUse : Bool) :
    provincialVoucherEligible sme market localUse = true ↔
      sme = true ∧ market = true ∧ localUse = true := by
  cases sme <;> cases market <;> cases localUse <;> decide

example : provincialVoucherEligible true true true = true := by decide
example : provincialVoucherEligible true false true = false := by decide
```

</details>

> 第五十六条　县级以上人民政府及有关部门实施监督检查，应当综合考虑中小微企业的信用等级、违法风险程度等因素，合理确定随机抽查的比例和频次，不得妨碍企业正常生产经营活动。
> 行政机关、司法机关应当依法慎重使用查封、扣押、冻结等强制措施；确需查封、扣押、冻结的，应当最大限度降低对中小微企业正常生产经营活动的影响，不得超标的或者超范围查封、扣押、冻结财产，并在条件允许情况下为企业预留必要的流动资金和往来账户。

[第 56 条 · 确需实施强制措施时的财产范围和预留要求 · 查看 Lean 形式化](浙江省促进中小微企业发展条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需实施强制措施时的财产范围和预留要求。确需查封、扣押、冻结财产时，不得超标的或者超范围，且条件允许时须预留必要的流动资金和往来账户。 -/
def assetMeasureSafeguards
    (excessValue excessScope reserveFeasible fundsReserved accountsReserved : Bool) : Bool :=
  !excessValue && !excessScope && (!reserveFeasible || (fundsReserved && accountsReserved))

theorem requiredReservesWhenFeasible (v s f a : Bool)
    (h : assetMeasureSafeguards v s true f a = true) :
    f = true ∧ a = true := by
  cases v <;> cases s <;> cases f <;> cases a <;> simp_all [assetMeasureSafeguards]

example : assetMeasureSafeguards false false true true true = true := by decide
example : assetMeasureSafeguards false false true true false = false := by decide
example : assetMeasureSafeguards false false false false false = true := by decide
```

</details>

### [浙江省促进散装水泥发展和应用条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第十九条　城市城区、县城区、开发区和有条件的镇建成区限期禁止建设工程现场搅拌混凝土、砂浆。市、县散装水泥主管部门应当会同有关部门，按照国家和省有关规定，结合本地具体情况，提出禁止现场搅拌混凝土、砂浆的具体区域和起始日期，报本级人民政府批准后实施，并向社会公告。
> 禁止现场搅拌混凝土、砂浆区域外的交通、能源、水利、港口等建设工程以及政府投资的建设工程，具备条件的，应当使用预拌混凝土和预拌砂浆。

[第 19 条 · 第二款 · 查看 Lean 形式化](浙江省促进散装水泥发展和应用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。位于禁搅区域外且具备条件的列举行业工程或者政府投资工程，须使用预拌混凝土和预拌砂浆。 -/
def requiresReadyMix (outsideBanZone hasConditions coveredSector governmentFunded : Bool) : Bool :=
  outsideBanZone && hasConditions && (coveredSector || governmentFunded)

theorem governmentProjectMustUseReadyMix (coveredSector : Bool) :
    requiresReadyMix true true coveredSector true = true := by
  cases coveredSector <;> decide

example : requiresReadyMix true true true false = true := by decide
example : requiresReadyMix true false true true = false := by decide
example : requiresReadyMix false true true true = false := by decide
```

</details>

> 第二十条　禁止现场搅拌混凝土、砂浆的建设工程，建设、设计和施工单位应当按照使用散装水泥、预拌混凝土和预拌砂浆的要求编制概算、预算。
> 前款规定的建设工程实行招标投标的，建设单位应当将使用散装水泥、预拌混凝土和预拌砂浆的要求列入招标文件。

[第 20 条 · 第一款和第二款的义务触发条件 · 查看 Lean 形式化](浙江省促进散装水泥发展和应用条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款和第二款的义务触发条件。禁止现场搅拌的建设工程触发概算、预算要求，实行招标投标时另触发招标文件要求。 -/
def requiresMaterialsInBudget (siteMixingProhibited : Bool) : Bool :=
  siteMixingProhibited

def requiresMaterialsInTender (siteMixingProhibited usesTendering : Bool) : Bool :=
  siteMixingProhibited && usesTendering

theorem tenderDutyImpliesBudgetDuty (siteMixingProhibited usesTendering : Bool)
    (triggered : requiresMaterialsInTender siteMixingProhibited usesTendering = true) :
    requiresMaterialsInBudget siteMixingProhibited = true := by
  cases siteMixingProhibited <;> simp [requiresMaterialsInTender, requiresMaterialsInBudget] at *

example : requiresMaterialsInTender true true = true := by decide
example : requiresMaterialsInTender true false = false := by decide
example : requiresMaterialsInTender false true = false := by decide
```

</details>

### [浙江省促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7)

索引公布日 2021-09-30，施行日 2021-09-30。

> 第三十六条　政府设立的研究开发机构、高等院校可以将科技成果作价投资或者作为注册资本，享有相应的资产权利，承担相应责任，并指定所属专业部门统一管理科技成果作价形成的资产。

[第 36 条 · 政府设立的研发机构、高等院校以科技成果作价 · 查看 Lean 形式化](浙江省促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府设立的研发机构、高等院校以科技成果作价。成果作价投资或作为注册资本形成的资产由所属指定专业部门统一管理。 -/
def unifiedAssetManagementRequired
    (eligibleInstitution pricedInvestment registeredCapital : Bool) : Bool :=
  eligibleInstitution && (pricedInvestment || registeredCapital)

theorem capitalization_requires_unified_management (investment capital : Bool)
    (h : investment = true ∨ capital = true) :
    unifiedAssetManagementRequired true investment capital = true := by
  rcases h with h | h <;> simp [unifiedAssetManagementRequired, h]

example : unifiedAssetManagementRequired true false true = true := rfl
example : unifiedAssetManagementRequired true false false = false := rfl
```

</details>

> 第四十一条　政府设立的研究开发机构、高等院校以市场委托或者政府采购方式取得的技术开发以及在科技成果转化工作中开展的技术咨询、技术服务、技术培训等技术活动收入，纳入单位财务管理，按照协议约定扣除经费支出后，可以根据本单位规定对完成项目的科技人员给予奖励。
> 前款规定的奖励支出计入当年本单位工资总额，但不受本单位绩效工资总额限制、不纳入本单位绩效工资总额基数。

[第 41 条 · 政府设立的研发机构、高等院校以规定技术活动收入奖励项目科技人员 · 查看 Lean 形式化](浙江省促进科技成果转化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府设立的研发机构、高等院校以规定技术活动收入奖励项目科技人员。适用技术活动收入纳入单位财务管理，按协议扣除经费后可以依单位规定奖励项目完成人。 -/
def qualifyingReward
    (eligibleInstitution coveredRevenue costsDeducted permittedByInstitution projectCompleter : Bool) :
    Bool :=
  eligibleInstitution && coveredRevenue && costsDeducted &&
    permittedByInstitution && projectCompleter

structure Article41PayrollTreatment where
  countsInCurrentYearWageTotal : Bool
  subjectToPerformancePayCap : Bool
  includedInPerformancePayBase : Bool

def rewardPayrollTreatment (articleReward : Bool) : Option Article41PayrollTreatment :=
  if articleReward then some ⟨true, false, false⟩ else none

theorem qualifying_reward_counts_in_current_wages
    (eligibleInstitution coveredRevenue costsDeducted permittedByInstitution projectCompleter : Bool)
    (h : qualifyingReward eligibleInstitution coveredRevenue costsDeducted
      permittedByInstitution projectCompleter = true) :
    rewardPayrollTreatment (qualifyingReward eligibleInstitution coveredRevenue costsDeducted
      permittedByInstitution projectCompleter) = some ⟨true, false, false⟩ := by
  simp [h, rewardPayrollTreatment]

example : qualifyingReward true true false true true = false := rfl
example : qualifyingReward true true true true true = true := rfl
```

</details>

### [浙江省促进长三角政务服务“一网通办”规定](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959)

索引公布日 2026-03-26，施行日 2026-05-01。

> 第六条　本省与上海市、江苏省、安徽省创新长三角政务服务“一网通办”服务模式，强化跨省域、跨部门、跨层级协同和数据共享，优化整合办理流程，实现接续办、集成办、免申办：
> （一）对需要跨省域多地办理的迁出迁入、转移接续等政务服务事项，实行申请人在一地申请、多地协同接续办理；
> （二）对涉及多个部门且关联性强、办理量大、办理时间相对集中的跨省域办理事项，逐步实现一次申请、集成办理；
> （三）对惠企利民政策，依托长三角政务服务“一网通办”线上平台，建设企业和个人专属服务空间，主动推送跨省域适配政策，推动“免申即享”“直达快享”。

[第 6 条 · 第二项 · 查看 Lean 形式化](浙江省促进长三角政务服务“一网通办”规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。集成办理的推进对象须是跨省域事项，并同时涉及多部门、关联性强、办理量大且办理时间相对集中 -/
def integratedHandlingScope
    (crossProvince multipleDepartments stronglyRelated highVolume concentratedTiming : Bool) : Bool :=
  crossProvince && multipleDepartments && stronglyRelated && highVolume && concentratedTiming

theorem integratedHandlingNeedsConcentratedTiming :
    integratedHandlingScope true true true true false = false := rfl

example : integratedHandlingScope true true true true true = true := rfl
example : integratedHandlingScope true false true true true = false := rfl
```

</details>

> 第十三条　本省在制定地方性法规、政府规章以及重大政策、地方标准时，涉及长三角政务服务“一网通办”的，应当加强与上海市、江苏省和安徽省的沟通与协作。
> 本省与上海市、江苏省、安徽省加强政务服务创新举措的交流互鉴，共同推动先进经验做法在长三角复制推广。

[第 13 条 · 第一款 · 查看 Lean 形式化](浙江省促进长三角政务服务“一网通办”规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。浙江制定地方性法规、政府规章、重大政策或地方标准时，只有涉及长三角政务服务一网通办才触发本款的跨地区沟通协作要求 -/
inductive DraftingActivity where
  | localRegulation | governmentRule | majorPolicy | localStandard | other

def cooperationRequired (activity : DraftingActivity) (concernsOneStopService : Bool) : Bool :=
  match activity with
  | .localRegulation | .governmentRule | .majorPolicy | .localStandard => concernsOneStopService
  | .other => false

theorem cooperationNeedsListedDrafting (concernsOneStopService : Bool) :
    cooperationRequired .other concernsOneStopService = false := rfl

example : cooperationRequired .majorPolicy true = true := rfl
example : cooperationRequired .localStandard false = false := rfl
```

</details>

### [浙江省促进长三角生态绿色一体化发展示范区高质量发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第二条　本省促进示范区一体化高质量发展相关活动，适用本条例。
> 示范区范围包括上海市青浦区、江苏省苏州市吴江区、浙江省嘉兴市嘉善县（以下简称两区一县）。

[第 2 条 · 示范区地理范围 · 查看 Lean 形式化](浙江省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 示范区地理范围。示范区包括青浦区、吴江区和嘉善县。 -/
inductive District
  | qingpu | wujiang | jiashan | other
  deriving DecidableEq

def inDemonstrationArea : District → Bool
  | .qingpu | .wujiang | .jiashan => true
  | .other => false

theorem demonstrationAreaExcludesOtherPlaces (district : District) :
    inDemonstrationArea district = true ↔ district ≠ .other := by
  cases district <;> simp [inDemonstrationArea]

example : inDemonstrationArea .wujiang = true := rfl
example : inDemonstrationArea .other = false := rfl
```

</details>

> 第十三条　省、嘉兴市人民政府及其有关部门可以根据示范区建设实际，依法将有关管理权限授权或者委托执委会行使。
> 执委会可以根据示范区建设实际，提出需要授权或者委托的事项，并按照法定程序报请有权机关决定。

[第 13 条 · 向执委会授权或委托的机关及条件 · 查看 Lean 形式化](浙江省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向执委会授权或委托的机关及条件。省、嘉兴市人民政府及其有关部门可根据示范区建设实际依法向执委会授权或委托有关管理权限。 -/
inductive AssigningBody
  | provincialGovernment | jiaxingGovernment
  | relevantProvincialDepartment | relevantJiaxingDepartment | other
  deriving DecidableEq

def assignmentAllowed (body : AssigningBody) (basedOnActualNeeds lawful : Bool) : Bool :=
  decide (body ≠ .other) && basedOnActualNeeds && lawful

theorem assignmentRequiresAuthorizedBodyAndBasis (body : AssigningBody)
    (basedOnActualNeeds lawful : Bool) :
    assignmentAllowed body basedOnActualNeeds lawful = true ↔
      (body ≠ .other ∧ basedOnActualNeeds = true) ∧ lawful = true := by
  simp [assignmentAllowed, Bool.and_eq_true]

example : assignmentAllowed .relevantJiaxingDepartment true true = true := rfl
example : assignmentAllowed .provincialGovernment true false = false := rfl
example : assignmentAllowed .other true true = false := rfl
```

</details>

### [浙江省保障“最多跑一次”改革规定](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第十六条　商事登记实行多证合一、一照一码、证照分离、证照联办制度，推行全程电子化登记。
> 对商事登记环节中的申请材料按照国家规定实行形式审查，申请材料齐全、符合法定形式的，商事登记主管部门应当予以登记。
> 除涉及前置审批事项或者企业名称核准与企业设立登记不在同一机关的外，企业名称不再实行预先核准，申请人可以在申请办理企业登记时，以自主申报的企业名称一并申请名称核定。

[第 16 条 · 第三款 · 查看 Lean 形式化](浙江省保障“最多跑一次”改革规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。企业名称可随企业设立登记一并申请核定，前置审批或名称核准与设立登记分属不同机关的情形适用例外。 -/
def canApplyForNameWithRegistration (priorApproval sameAuthority : Bool) : Bool :=
  !priorApproval && sameAuthority

theorem priorApprovalPrecludesJointNameApplication (sameAuthority : Bool) :
    canApplyForNameWithRegistration true sameAuthority = false := by
  rfl

example : canApplyForNameWithRegistration false true = true := by decide
example : canApplyForNameWithRegistration false false = false := by decide
```

</details>

> 第四十六条　开展"最多跑一次"改革过程中出现失误，但同时符合下列条件的，对有关单位和个人不作负面评价，免除相关责任：
> （一）符合国家和省确定的改革方向；
> （二）未违反法律、法规禁止性、义务性规定；
> （三）决策程序符合法律、法规规定；
> （四）勤勉尽责、未牟取私利；
> （五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。

[第 46 条 · 改革失误免责条件 · 查看 Lean 形式化](浙江省保障“最多跑一次”改革规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革失误免责条件。将国家和省改革方向、禁止性和义务性规定及决策程序要求、勤勉与未谋私利、三类补救结果纳入规则。 -/
def reformMistakeExemption
    (mistake followsDirections obeysMandatoryRules lawfulProcedure diligent privateGain
      recoveredLoss removedAdverseImpact preventedHarm : Bool) : Bool :=
  mistake && followsDirections && obeysMandatoryRules && lawfulProcedure &&
    diligent && !privateGain && (recoveredLoss || removedAdverseImpact || preventedHarm)

theorem privateGainBarsReformExemption
    (mistake followsDirections obeysMandatoryRules lawfulProcedure diligent
      recoveredLoss removedAdverseImpact preventedHarm : Bool) :
    reformMistakeExemption mistake followsDirections obeysMandatoryRules lawfulProcedure
      diligent true recoveredLoss removedAdverseImpact preventedHarm = false := by
  simp [reformMistakeExemption]

example : reformMistakeExemption true true true true true false false false true = true := by decide
example : reformMistakeExemption true true true true true false false false false = false := by decide
```

</details>

### [浙江省全民健身条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980)

索引公布日 2014-11-28。

> 第三十一条　公共体育设施除赛事、维修、保养外，应当全年向公众开放。开放时间，不得少于省体育行政部门规定的最低时限。在法定节假日和学校寒假、暑假期间，应当适当延长开放时间，并增设适合学生特点的健身项目。
> 具体开放时间应当向公众公示。

[第 31 条 · 公共体育设施 · 查看 Lean 形式化](浙江省全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共体育设施。以赛事、维修、保养标记全年开放义务的例外，并核对最低时限、假期安排和公示。 -/
def publicSportOpeningOK (event repair maintenance holiday winter summer : Bool)
    (hours minimum : Nat) (openToPublic extended studentActivities publicized : Bool) : Prop :=
  publicized = true ∧
    ((event = false ∧ repair = false ∧ maintenance = false) →
      openToPublic = true ∧ minimum ≤ hours ∧
        ((holiday = true ∨ winter = true ∨ summer = true) →
          extended = true ∧ studentActivities = true))

theorem holiday_opening_requires_both (hours minimum : Nat)
    (openToPublic extended studentActivities publicized : Bool)
    (h : publicSportOpeningOK false false false true false false hours minimum
      openToPublic extended studentActivities publicized) :
    extended = true ∧ studentActivities = true :=
  (h.2 ⟨rfl, rfl, rfl⟩).2.2 (Or.inl rfl)

example : publicSportOpeningOK false false false false true false 8 8 true true true true := by
  unfold publicSportOpeningOK
  decide

example : ¬ publicSportOpeningOK false false false false false true 8 8 true true false true := by
  unfold publicSportOpeningOK
  decide
```

</details>

> 第三十四条　学校的体育健身设施，在法定节假日、寒假、暑假和其他适当的时间，应当向公众开放。具体办法由省教育行政部门会同省体育行政部门制定。

[第 34 条 · 学校体育健身设施 · 查看 Lean 形式化](浙江省全民健身条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校体育健身设施。按法定节假日、寒假、暑假或者其他适当时间判断是否负有公开义务，具体办法不在模型内。 -/
def schoolSportOpeningOK (holiday winter summer appropriateTime openToPublic : Bool) : Prop :=
  (holiday = true ∨ winter = true ∨ summer = true ∨ appropriateTime = true) →
    openToPublic = true

theorem appropriate_time_requires_school_opening (holiday winter summer openToPublic : Bool)
    (h : schoolSportOpeningOK holiday winter summer true openToPublic) : openToPublic = true :=
  h (Or.inr (Or.inr (Or.inr rfl)))

example : schoolSportOpeningOK false false true false true := by
  unfold schoolSportOpeningOK
  decide

example : ¬ schoolSportOpeningOK false true false false false := by
  unfold schoolSportOpeningOK
  decide
```

</details>

### [浙江省公共信用信息管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31)

索引公布日 2017-09-30，施行日 2018-01-01。

> 第十条　信息主体的下列信息应当作为基础信息记入其信用档案：
> （一）法人和非法人组织（包括个体经济组织）在有关国家机关登记或者注册事项；自然人的姓名、身份证号码、出入境证件号码等身份识别信息；
> （二）行政许可信息；
> （三）法律、法规、规章规定应当作为基础信息予以归集的其他信息。

[第 10 条 · 基础信用信息归档 · 查看 Lean 形式化](浙江省公共信用信息管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基础信用信息归档。分别核对身份登记、行政许可和依法规定的其他基础信息。 -/
def basicEntryRequired (identityRegistration permit otherRequiredByLaw : Bool) : Bool :=
  identityRegistration || permit || otherRequiredByLaw

theorem permitRequiresBasicEntry (identityRegistration otherRequiredByLaw : Bool) :
    basicEntryRequired identityRegistration true otherRequiredByLaw = true := by
  cases identityRegistration <;> rfl

example : basicEntryRequired false false true = true := by decide
example : basicEntryRequired false false false = false := by decide
```

</details>

> 第二十九条　禁止伪造、变造公共信用信息，禁止违反国家规定获取或者出售公共信用信息。

[第 29 条 · 伪造、变造与违规获取或出售 · 查看 Lean 形式化](浙江省公共信用信息管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 伪造、变造与违规获取或出售。造假和变造直接落入禁止行为，获取和出售须违反国家规定。 -/
def creditConductProhibited (fabricates alters obtains sells violatesNationalRules : Bool) : Bool :=
  fabricates || alters || ((obtains || sells) && violatesNationalRules)

theorem unlawfulSaleIsProhibited (obtains : Bool) :
    creditConductProhibited false false obtains true true = true := by
  cases obtains <;> rfl

example : creditConductProhibited false true false false false = true := by decide
example : creditConductProhibited false false true true false = false := by decide
```

</details>

### [浙江省公共数据条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3)

索引公布日 2025-11-26，施行日 2025-11-26。

> 第三条　本条例所称公共数据，是指本省国家机关、法律法规规章授权的具有管理公共事务职能的组织以及供水、供电、供气、公共交通等公共服务运营单位（以下统称公共管理和服务机构），在依法履行职责或者提供公共服务过程中收集、产生的数据。
> 根据本省应用需求，税务、海关、金融监督管理等国家有关部门派驻浙江管理机构提供的数据，属于本条例所称公共数据。

[第 3 条 · 两款规定的公共数据范围 · 查看 Lean 形式化](浙江省公共数据条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款规定的公共数据范围。公共管理和服务机构在依法履职或提供公共服务过程中收集或产生的数据，以及符合本省应用需求且由国家有关部门派驻浙江管理机构提供的数据，均纳入范围。 -/
def publicDataScope (localInstitution dutyOrService collectedOrGenerated
    provincialNeed providedByStationedAgency : Bool) : Bool :=
  (localInstitution && dutyOrService && collectedOrGenerated) ||
  (provincialNeed && providedByStationedAgency)

theorem stationed_agency_route_is_sufficient
    (localInstitution dutyOrService collectedOrGenerated : Bool) :
    publicDataScope localInstitution dutyOrService collectedOrGenerated true true = true := by
  simp [publicDataScope]

example : publicDataScope true true true false false = true := by decide
example : publicDataScope false false false true true = true := by decide
example : publicDataScope true false true true false = false := by decide
```

</details>

> 第二十四条　公共管理和服务机构需要通过共享获取数据的，应当向数据提供单位的同级公共数据主管部门提出申请，明确使用依据、使用场景、使用范围、共享方式、使用时限等，通过统一的公共数据共享通道以接口调用、批量数据使用等方式获取数据。
> 无法按照前款规定获取数据的，可以向公共数据主管部门提交数据需求清单，由公共数据主管部门与相关公共管理和服务机构协商解决。

[第 24 条 · 两款的共享申请与需求清单路径 · 查看 Lean 形式化](浙江省公共数据条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款的共享申请与需求清单路径。需要共享获取数据的公共管理和服务机构在按第一款无法获取时，可以向公共数据主管部门提交数据需求清单。 -/
def demandListAvailable (institution needsSharing ordinaryAccessPossible : Bool) : Bool :=
  institution && needsSharing && !ordinaryAccessPossible

theorem ordinary_access_excludes_list_trigger (institution needsSharing : Bool) :
    demandListAvailable institution needsSharing true = false := by
  simp [demandListAvailable]

example : demandListAvailable true true false = true := by decide
example : demandListAvailable true true true = false := by decide
example : demandListAvailable false true false = false := by decide
```

</details>

### [浙江省公共文化服务保障条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98)

索引公布日 2017-11-30，施行日 2018-03-01。

> 第十条　各级人民政府应当按照国家和省有关规定、标准，建设下列公共文化设施：
> （一）设区的市应当建有公共图书馆、文化馆、博物馆、美术馆、非物质文化遗产展示馆、综合档案馆、青少年宫、老年人活动中心、妇女儿童活动中心、科技馆、体育场馆、工人文化宫、广播电视播出传输覆盖设施等公共文化设施；
> （二）县(市)应当建有公共图书馆、文化馆、博物馆、非物质文化遗产展示场所（馆）、综合档案馆、体育场馆、公共阅报栏（屏）、广播电视播出传输覆盖设施等公共文化设施；
> （三）市辖区应当建有公共图书馆、文化馆、非物质文化遗产展示场所（馆），根据实际需要建有综合档案馆、体育场馆、公共阅报栏（屏）、广播电视播出传输覆盖设施等公共文化设施；
> （四）乡（镇）、街道应当依托综合文化站建设基层综合性文化服务中心，并建有体育健身设施。省级中心镇、常住人口五万以上的乡（镇）、街道应当设立图书馆分馆、文化馆分馆；
> （五）村（社区）应当依托文化礼堂、文化活动室等建设基层综合性文化服务中心，并建有体育健身设施。
> 车站、机场、城市广场、农村集贸市场等人员流动量较大的公共场所和开发区（园区）等务工人员较为集中的区域，应当配备必要的设施，采取多种形式，提供便利可及的公共文化服务。

[第 10 条 · 第一款第四项的图书馆、文化馆分馆 · 查看 Lean 形式化](浙江省公共文化服务保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第四项的图书馆、文化馆分馆。省级中心镇或者常住人口五万以上的乡镇、街道应设立两馆分馆 -/
inductive LocalUnit where
  | township | town (provincialCenter : Bool) | subdistrict

def branchesRequired (unit : LocalUnit) (residentPopulation : Nat) : Bool :=
  match unit with
  | .town provincialCenter => provincialCenter || decide (50000 ≤ residentPopulation)
  | .township | .subdistrict => decide (50000 ≤ residentPopulation)

theorem fiftyThousandMeetsBranchThreshold (unit : LocalUnit) :
    branchesRequired unit 50000 = true := by
  cases unit with
  | township => decide
  | town provincialCenter => cases provincialCenter <;> decide
  | subdistrict => decide

example : branchesRequired (.town true) 49999 = true := by decide
example : branchesRequired .subdistrict 49999 = false := by decide
```

</details>

> 第三十三条　公共文化设施管理单位违反本条例规定，未按规定向社会公布公共文化服务开展情况的，由其主管部门责令限期改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员，依法给予处分。

[第 33 条 · 违反服务开展情况公布义务的处理 · 查看 Lean 形式化](浙江省公共文化服务保障条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反服务开展情况公布义务的处理。未按规定公布时责令限期改正；造成严重后果时，依法处分直接负责的主管人员和其他直接责任人员 -/
def correctionRequired (failedToPublish : Bool) : Bool :=
  failedToPublish

def disciplineRequired (failedToPublish seriousConsequence : Bool) : Bool :=
  failedToPublish && seriousConsequence

theorem disciplineRequiresCorrection (failedToPublish seriousConsequence : Bool)
    (discipline : disciplineRequired failedToPublish seriousConsequence = true) :
    correctionRequired failedToPublish = true := by
  cases failedToPublish <;> simp_all [disciplineRequired, correctionRequired]

example : disciplineRequired true true = true := by decide
example : disciplineRequired true false = false := by decide
```

</details>

### [浙江省公共法律服务条例](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09)

索引公布日 2024-05-31，施行日 2024-07-01。

> 第十七条　县（市、区）人民政府及其司法行政部门应当为本行政区域内的村（社区）配备村（社区）法律顾问，村（社区）自行聘请法律顾问的除外。
> 村（社区）法律顾问应当服务村（社区）依法治理，为村（居）民提供法治宣传教育、法律咨询、法律服务指引以及参与纠纷调解等服务。
> 县（市、区）司法行政部门应当会同有关部门，在村（居）民中培养具有一定法律知识和较好法治素养的人员，引导和支持其参与法治宣传教育、纠纷调解等服务。

[第 17 条 · 县级机关配备村（社区）法律顾问 · 查看 Lean 形式化](浙江省公共法律服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级机关配备村（社区）法律顾问。法定配备义务限于本行政区域，村（社区）自行聘请的除外。 -/
def mustProvideAdviser (withinJurisdiction independentlyHired : Bool) : Bool :=
  withinJurisdiction && !independentlyHired

theorem localVillageWithoutAdviser :
    mustProvideAdviser true false = true := by decide

example : mustProvideAdviser true true = false := by decide
example : mustProvideAdviser false false = false := by decide
```

</details>

> 第十八条　各级人民政府应当优先向残疾人、老年人、未成年人、低收入群体、进城务工人员等特定群体和军人军属、退役军人等优抚对象提供基本公共法律服务，并可以通过设立专门窗口、简化办事流程、实施跟踪回访等方式，提供与其特点和需求相适应的个性化服务。

[第 18 条 · 基本公共法律服务的优先对象 · 查看 Lean 形式化](浙江省公共法律服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本公共法律服务的优先对象。政府应当向特定群体或优抚对象优先提供基本公共法律服务。 -/
def mustPrioritizeService (isBasicService specifiedGroup preferentialTreatmentGroup : Bool) : Bool :=
  isBasicService && (specifiedGroup || preferentialTreatmentGroup)

theorem eitherEligibleGroupHasPriority (specified preferential : Bool)
    (eligible : specified = true ∨ preferential = true) :
    mustPrioritizeService true specified preferential = true := by
  rcases eligible with h | h
  · cases h
    cases preferential <;> decide
  · cases h
    cases specified <;> decide

example : mustPrioritizeService true false true = true := by decide
example : mustPrioritizeService true false false = false := by decide
example : mustPrioritizeService false true true = false := by decide
```

</details>

### [浙江省公安机关警务辅助人员条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8)

索引公布日 2022-09-29，施行日 2023-01-01。

> 第十三条　下列人员应聘辅警的，其学历可以放宽至高中（中专），并可以优先录取：
> （一）烈士遗属，因公牺牲的军人、人民警察、辅警的遗属，病故军人遗属；
> （二）退役军人；
> （三）国家综合性消防救援队伍转退的救援人员；
> （四）见义勇为人员；
> （五）国家和省规定的其他人员。

[第 13 条 · 辅警招聘学历放宽及优先录取的适用类别 · 查看 Lean 形式化](浙江省公安机关警务辅助人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辅警招聘学历放宽及优先录取的适用类别。条文所列类别的应聘人员可以适用学历放宽至高中（中专）及优先录取。 -/
def recruitmentMeasuresAvailable (applying eligibleSurvivor veteran
    formerRescuer recognizedGoodSamaritan otherPrescribed : Bool) : Bool :=
  applying && (eligibleSurvivor || veteran || formerRescuer ||
    recognizedGoodSamaritan || otherPrescribed)

theorem veteranQualifiesForRecruitmentMeasures
    (survivor rescuer goodSamaritan other : Bool) :
    recruitmentMeasuresAvailable true survivor true rescuer goodSamaritan other = true := by
  simp [recruitmentMeasuresAvailable]

example : recruitmentMeasuresAvailable true false false true false false = true := by decide
example : recruitmentMeasuresAvailable true false false false false false = false := by decide
```

</details>

> 第三十九条　辅警在履行职责过程中，遇有下列情形之一的，应当主动申请回避，当事人或者其法定代理人有权提出回避申请：
> （一）是案（事）件的当事人或者是当事人的近亲属的；
> （二）本人或者其近亲属与案（事）件有利害关系的；
> （三）与案（事）件当事人有其他关系，可能影响公正处理的。
> 前款规定的回避，由使用辅警的公安机关相关负责人决定。

[第 39 条 · 辅警履职中的主动回避申请 · 查看 Lean 形式化](浙江省公安机关警务辅助人员条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辅警履职中的主动回避申请。履职中系案（事）件当事人或其近亲属，本人或近亲属有利害关系，或者与当事人有其他关系且可能影响公正处理，应主动申请回避。 -/
def recusalApplicationRequired (onDuty partyOrCloseRelative interest
    otherRelationship possibleFairnessImpact : Bool) : Bool :=
  onDuty && (partyOrCloseRelative || interest ||
    (otherRelationship && possibleFairnessImpact))

theorem otherRelationshipRequiresFairnessConcern (possibleFairnessImpact : Bool) :
    recusalApplicationRequired true false false true possibleFairnessImpact =
      possibleFairnessImpact := by
  cases possibleFairnessImpact <;> decide

example : recusalApplicationRequired true false false true true = true := by decide
example : recusalApplicationRequired true false false true false = false := by decide
```

</details>

### [浙江省公益林和森林公园条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十条　县（市、区）人民政府应当与有公益林管护任务的乡镇人民政府、街道办事处或者国有林场等单位，签订公益林保护管理责任书；有公益林管护任务的乡镇人民政府、街道办事处应当与村集体经济组织签订公益林保护管理责任书。
> 乡镇人民政府、街道办事处和村集体经济组织、国有林场等单位，应当根据公益林管护需要划分管护责任区，配备相应的护林员，落实管护责任。

[第 10 条 · 有公益林管护任务的乡镇政府或街道办事处 · 查看 Lean 形式化](浙江省公益林和森林公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有公益林管护任务的乡镇政府或街道办事处。核验县级政府与本单位及本单位与村集体经济组织签订责任书，并按需划分责任区、配备护林员、落实责任 -/
def townshipForestDutiesMet (countyAgreement villageAgreement allocatedZones
    assignedRangers implementedResponsibilities : Bool) : Bool :=
  countyAgreement && villageAgreement && allocatedZones && assignedRangers &&
    implementedResponsibilities

theorem townshipDutiesRequireForestRangers (county village zones rangers responsibilities : Bool)
    (h : townshipForestDutiesMet county village zones rangers responsibilities = true) :
    rangers = true := by
  cases rangers <;> simp_all [townshipForestDutiesMet]

example : townshipForestDutiesMet true true true true true = true := by decide
example : townshipForestDutiesMet true true true false true = false := by decide
```

</details>

> 第二十六条　违反本条例第二十三条第一款规定，在森林公园内从事禁止行为的，由林业、民政、自然资源、住房城乡建设等部门，按照各自职责依法处理。

[第 26 条 · 森林公园禁止行为的处理条件 · 查看 Lean 形式化](浙江省公益林和森林公园条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园禁止行为的处理条件。适用第二十三条第一款的禁止行为须发生在森林公园内，由有相应职责的部门依法处理 -/
def parkEnforcementApplies (withinPark prohibitedUnderArticle23
    withinDepartmentJurisdiction : Bool) : Bool :=
  withinPark && prohibitedUnderArticle23 && withinDepartmentJurisdiction

theorem parkEnforcementRequiresDepartmentJurisdiction (inside prohibited : Bool) :
    parkEnforcementApplies inside prohibited false = false := by
  simp [parkEnforcementApplies]

example : parkEnforcementApplies true true true = true := by decide
example : parkEnforcementApplies false true true = false := by decide
example : parkEnforcementApplies true true false = false := by decide
```

</details>

### [浙江省公路条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334)

索引公布日 2020-05-15，施行日 2020-09-01。

> 第十二条　除高速公路以外的国道、省道应当严格控制平面交叉数量。
> 属于国道、省道的一级公路与其他道路交叉的，除受地形和其他特殊条件限制外，应当选用主辅路、高架桥、地下通道等方式交叉。
> 国道、省道平面交叉数量控制的具体办法，由省交通运输主管部门制定。

[第 12 条 · 一级国道或省道与其他道路交叉 · 查看 Lean 形式化](浙江省公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级国道或省道与其他道路交叉。属于国道或省道的一级公路与其他道路交叉时，除受地形和其他特殊条件限制外，应当采用主辅路、高架桥、地下通道等方式。 -/
def specifiedCrossingRequired
    (nationalOrProvincial firstClass intersectsOtherRoad terrainLimited speciallyLimited : Bool) : Bool :=
  nationalOrProvincial && firstClass && intersectsOtherRoad &&
    !(terrainLimited || speciallyLimited)

theorem specialLimitsExcuseSpecifiedCrossing
    (nationalOrProvincial firstClass intersectsOtherRoad : Bool) :
    specifiedCrossingRequired nationalOrProvincial firstClass intersectsOtherRoad false true = false ∧
    specifiedCrossingRequired nationalOrProvincial firstClass intersectsOtherRoad true false = false := by
  simp [specifiedCrossingRequired]

example : specifiedCrossingRequired true true true false false = true := by decide
example : specifiedCrossingRequired false true true false false = false := by decide
```

</details>

> 第二十七条　涉及跨越、穿越高速公路的建设项目，项目初步设计方案应当征求省交通运输主管部门、收费公路经营管理者的意见。
> 涉及跨越、穿越除高速公路以外的国道、省道的建设项目，项目初步设计方案应当征求设区的市交通运输主管部门的意见。

[第 27 条 · 跨越或穿越公路项目的初步设计征求意见 · 查看 Lean 形式化](浙江省公路条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨越或穿越公路项目的初步设计征求意见。跨越或穿越高速公路，应征求省交通运输主管部门与收费公路经营管理者意见。涉及非高速国道或省道，则应征求设区的市交通运输主管部门意见。 -/
def preliminaryConsultationMet
    (involvesExpressway involvesOtherNationalOrProvincial province operator city : Bool) : Bool :=
  (!involvesExpressway || (province && operator)) &&
  (!involvesOtherNationalOrProvincial || city)

theorem bothCrossingTypesRequireAllConsultations (province operator city : Bool) :
    preliminaryConsultationMet true true province operator city = (province && operator && city) := by
  simp [preliminaryConsultationMet]

example : preliminaryConsultationMet false true false false true = true := by decide
example : preliminaryConsultationMet true false true false true = false := by decide
```

</details>

### [浙江省军人军属权益保障条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第八条　义务兵和士官在服现役期间，入伍前依法取得的农村土地承包经营权，应当保留。
> 义务兵和初级士官在服现役期间，入伍前是村集体经济组织成员的，其成员资格应当保留。

[第 8 条 · 村集体经济组织成员资格保留 · 查看 Lean 形式化](浙江省军人军属权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村集体经济组织成员资格保留。抽取在服现役、入伍前已有成员资格并且为义务兵或初级士官的条件。 -/
def retainsMembership (priorMember active conscript juniorOfficer : Bool) : Bool :=
  priorMember && active && (conscript || juniorOfficer)

theorem prior_membership_required (active conscript juniorOfficer : Bool) :
    retainsMembership false active conscript juniorOfficer = false := by
  rfl

example : retainsMembership true true false true = true := by decide
example : retainsMembership true true false false = false := by decide
```

</details>

> 第十六条　对计划分配的军队转业干部，按照有关规定安排相应的工作和职务。
> 对自主择业的军队转业干部，应当加强职业指导和培训，并给予政策扶持和优待。自主择业的军队转业干部的月退役金，低于安置地当年国家机关相应职务等级退休干部月退休生活费数额的，安置地政府可以根据当地实际情况发给差额补贴。
> 军队转业干部配偶、子女的随调随迁、就业安置、转学入学等，由安置地人民政府按照国家和省有关规定予以安排。

[第 16 条 · 自主择业转业干部差额补贴 · 查看 Lean 形式化](浙江省军人军属权益保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自主择业转业干部差额补贴。抽取自主择业及月退役金低于安置地同年相应职务等级月退休生活费的门槛。地方政府依实际情况决定是否发给。 -/
def qualifiesForConsideration (selfEmployment : Bool) (monthlyBenefit benchmark : Nat) :
    Prop :=
  selfEmployment = true ∧ monthlyBenefit < benchmark

theorem equal_amount_excludes_threshold (selfEmployment : Bool) (amount : Nat) :
    ¬ qualifiesForConsideration selfEmployment amount amount := by
  intro qualified
  exact (Nat.lt_irrefl amount) qualified.2

example : qualifiesForConsideration true 90 100 := by
  unfold qualifiesForConsideration
  decide
example : ¬ qualifiesForConsideration false 90 100 := by
  unfold qualifiesForConsideration
  decide
```

</details>

### [浙江省农业机械化促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第六条　县级以上人民政府应当将下列农业机械化促进和农业机械安全监督管理事项所需资金列入财政预算：
> （一）农业机械的购置补贴和作业补贴；
> （二）高耗能农业机械提前更新、淘汰的经济补偿；
> （三）农业机械的保险费用补贴；
> （四）农业机械的公益性科研开发、教育培训和推广；
> （五）对可能危及人身财产安全的农业机械的实地安全检验；
> （六）其他农业机械化促进和农业机械安全监督管理事项。

[第 6 条 · 县级以上人民政府的农业机械化及安全监管预算 · 查看 Lean 形式化](浙江省农业机械化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的农业机械化及安全监管预算。县级以上政府应将列举的资金事项和其他农业机械化促进及农业机械安全监管事项列入预算 -/
inductive FundingMatter where
  | purchaseSubsidy | operationSubsidy | earlyReplacementCompensation
  | insuranceSubsidy | publicInterestResearch | publicInterestTraining
  | publicInterestExtension | onSiteInspectionOfPotentiallyDangerousMachinery
  | otherMechanizationOrSafetyOversight | unrelated

def budgetRequired (countyOrAbove : Bool) (matter : FundingMatter) : Bool :=
  match matter with
  | .unrelated => false
  | _ => countyOrAbove

theorem insurance_subsidy_budgeted :
    budgetRequired true .insuranceSubsidy = true := rfl

example : budgetRequired true .publicInterestTraining = true := rfl
example : budgetRequired false .insuranceSubsidy = false := rfl
example : budgetRequired true .unrelated = false := rfl
```

</details>

> 第二十二条　推广的农业机械应当适应当地农业发展需要，并依照《中华人民共和国农业技术推广法》的规定，在推广地区经过试验证明具有先进性、适用性和安全性。

[第 22 条 · 农业机械推广的适应性及试验要求 · 查看 Lean 形式化](浙江省农业机械化促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业机械推广的适应性及试验要求。机械应适应当地农业发展需要，并依法在推广地区试验证明具有先进性、适用性和安全性 -/
def meetsPromotionRequirements (localNeed lawfulTrial inPromotionArea advanced applicable safe : Bool) : Bool :=
  localNeed && lawfulTrial && inPromotionArea && advanced && applicable && safe

theorem local_trial_required (need lawful advanced applicable safe : Bool) :
    meetsPromotionRequirements need lawful false advanced applicable safe = false := by
  simp [meetsPromotionRequirements]

example : meetsPromotionRequirements true true true true true true = true := rfl
example : meetsPromotionRequirements true true true true true false = false := rfl
example : meetsPromotionRequirements false true true true true true = false := rfl
```

</details>

### [浙江省农产品质量安全规定](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第十六条　规模农产品生产者和从事农产品收购的单位、个人销售的农产品，应当按照规定对农产品进行包装或者附加标识。包装销售的农产品，应当在包装物上标注农产品名称、产地、生产者或者销售者名称、生产日期；未包装的农产品，应当采取附加标签、标识牌、标识带、说明书等形式标明农产品名称、产地、生产者或者销售者名称、生产日期。
> 规模农产品生产者、农产品经营企业应当使用条形码、二维码等现代电子信息技术对农产品进行标识。鼓励其他农产品生产经营者使用条形码、二维码等现代电子信息技术对农产品进行标识。
> 纳入浙江省数字化追溯品种目录的农产品的标识要求，依照《浙江省食品安全数字化追溯规定》执行。

[第 16 条 · 普通销售标识的内容和载体 · 查看 Lean 形式化](浙江省农产品质量安全规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通销售标识的内容和载体。规模农产品生产者、收购单位和个人销售的非目录农产品，包装销售须在包装物标注，未包装须通过附加标识等形式标明，均须标明四项内容 -/
structure ProductLabelFields where
  name : Bool
  origin : Bool
  producerOrSeller : Bool
  productionDate : Bool

def ordinarySaleLabelComplete (packaged markedOnPackage attachedMark : Bool)
    (fields : ProductLabelFields) : Bool :=
  (if packaged then markedOnPackage else attachedMark) &&
    fields.name && fields.origin && fields.producerOrSeller && fields.productionDate

theorem article16_packagedLabelFields (markedOnPackage attachedMark : Bool)
    (fields : ProductLabelFields) :
    ordinarySaleLabelComplete true markedOnPackage attachedMark fields =
      (markedOnPackage && fields.name && fields.origin &&
        fields.producerOrSeller && fields.productionDate) := rfl

example : ordinarySaleLabelComplete false false true ⟨true, true, true, true⟩ = true := rfl
example : ordinarySaleLabelComplete true true false ⟨true, true, true, false⟩ = false := rfl
example : ordinarySaleLabelComplete true false true ⟨true, true, true, true⟩ = false := rfl
```

</details>

> 第二十四条　农产品质量监督管理部门、市场监督管理部门应当采取重点检查与随机抽取被检查对象、随机选派检查人员抽查相结合的方式，对农产品进行监督抽查，并依法向社会公布抽查结果。
> 农产品质量监督管理部门、市场监督管理部门应当在主要农产品集中上市季节和农产品主要生产区域，对有关农产品重点开展监督抽查。
> 县级以上人民政府可以根据需要，组织农产品质量监督管理、市场监督管理、公安等部门开展农产品质量安全联合执法、跨区域执法、交叉执法。

[第 24 条 · 农产品监督抽查方式及结果公布 · 查看 Lean 形式化](浙江省农产品质量安全规定.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农产品监督抽查方式及结果公布。主管部门将重点检查与随机抽取被检查对象、随机选派检查人员相结合，并依法公布结果 -/
def supervisionSamplingComplete (targeted randomSubjects randomInspectors publishedLawfully : Bool) :
    Bool :=
  targeted && randomSubjects && randomInspectors && publishedLawfully

theorem article24_missingRandomProcedure (randomSubjects randomInspectors : Bool)
    (missing : randomSubjects = false ∨ randomInspectors = false) :
    supervisionSamplingComplete true randomSubjects randomInspectors true = false := by
  cases randomSubjects <;> cases randomInspectors <;> simp_all [supervisionSamplingComplete]

example : supervisionSamplingComplete true true true true = true := rfl
example : supervisionSamplingComplete true true false true = false := rfl
example : supervisionSamplingComplete true true true false = false := rfl
```

</details>

### [浙江省农作物病虫害防治条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5)

索引公布日 2024-07-26，施行日 2024-09-01。

> 第八条　县级以上人民政府农业农村主管部门及其植保工作机构，应当加强农作物病虫害防治知识的宣传和普及，定期对植保专业技术人员、专业化病虫害防治服务组织技术人员、农业生产经营者以及农药经营者等开展农作物病虫害防治理论和技能培训，培训不得收取费用。

[第 8 条 · 法定培训收费 · 查看 Lean 形式化](浙江省农作物病虫害防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定培训收费。县级以上人民政府农业农村主管部门及其植保机构依本条开展的培训不得收费，以是否收费判定这一要求。 -/
def violatesTrainingFeeRule (coveredProvider statutoryTraining chargesFee : Bool) : Bool :=
  coveredProvider && statutoryTraining && chargesFee

theorem coveredPaidTrainingViolatesFeeRule :
    violatesTrainingFeeRule true true true = true := by decide

example : violatesTrainingFeeRule true true false = false := by decide
example : violatesTrainingFeeRule true false true = false := by decide
```

</details>

> 第十六条　县级以上人民政府可以通过政府购买服务、服务奖励、作业补贴等方式扶持专业化病虫害防治服务组织发展。鼓励专业化病虫害防治服务组织使用绿色防控技术。
> 县级以上人民政府农业农村主管部门应当制定农作物病虫害统防统治工作实施计划，落实农业机械设备购置补贴政策，推动专业化病虫害防治服务组织开展统防统治作业。
> 专业化病虫害防治服务组织应当及时将服务信息录入植保数字化管理系统。

[第 16 条 · 政府扶持的列举方式 · 查看 Lean 形式化](浙江省农作物病虫害防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府扶持的列举方式。对专业化服务组织的发展扶持，县级以上人民政府可采用条文列举的政府购买服务、服务奖励或作业补贴。 -/
inductive ListedSupportMethod where
  | purchaseServices
  | serviceAward
  | operationSubsidy

def mayUseListedSupport (countyOrHigher supportsProfessionalOrganization : Bool)
    (_method : ListedSupportMethod) : Bool :=
  countyOrHigher && supportsProfessionalOrganization

theorem operationSubsidyIsListedForQualifiedSupport :
    mayUseListedSupport true true .operationSubsidy = true := by decide

example : mayUseListedSupport true true .serviceAward = true := by decide
example : mayUseListedSupport false true .purchaseServices = false := by decide
example : mayUseListedSupport true false .operationSubsidy = false := by decide
```

</details>

### [浙江省农村集体资产管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第三十二条　农村集体资产当年的净收益应当在提取公积金、公益金后实行按股分红。公积金、公益金合计提取的比例不得低于净收益的百分之三十。公积金主要用于村集体经济组织发展生产、转增资本、弥补亏损等，公益金主要用于村级公共开支。

[第 32 条 · 当年净收益的公积金和公益金提取比例 · 查看 Lean 形式化](浙江省农村集体资产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当年净收益的公积金和公益金提取比例。两项资金合计提取额至少为净收益的百分之三十。 -/
def meetsCombinedReserveMinimum (netIncome reserve publicWelfare : Nat) : Bool :=
  decide (30 * netIncome ≤ 100 * (reserve + publicWelfare))

theorem belowMinimumCombinedReserveRejected (netIncome reserve publicWelfare : Nat)
    (below : 100 * (reserve + publicWelfare) < 30 * netIncome) :
    meetsCombinedReserveMinimum netIncome reserve publicWelfare = false := by
  simp [meetsCombinedReserveMinimum, Nat.not_le_of_gt below]

example : meetsCombinedReserveMinimum 100 20 10 = true := by decide
example : meetsCombinedReserveMinimum 100 20 9 = false := by decide
```

</details>

> 第三十三条　已撤村建居且符合下列条件的，村集体经济组织可以依照《浙江省村经济合作社组织条例》规定的程序予以终止：
> （一）本集体经济组织成员集体所有的土地全部被征收；
> （二）本集体经济组织成员全部纳入城乡居民社会保障体系；
> （三）农村社区全部划入城镇建成区；
> （四）社区基本公共服务实现城乡一体化和均等化。
> 村集体经济组织依照本条例规定终止的，可以改制为有限责任公司或者股份有限公司。

[第 33 条 · 撤村建居后的村集体经济组织终止 · 查看 Lean 形式化](浙江省农村集体资产管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤村建居后的村集体经济组织终止。须已撤村建居并同时满足土地征收、社会保障、建成区纳入和公共服务四项条件，且按规定程序办理。 -/
def mayTerminateAfterVillageConversion (converted allLandTaken allMembersCovered
    wholeCommunityUrban servicesIntegratedAndEqual statutoryProcedure : Bool) : Bool :=
  converted && allLandTaken && allMembersCovered && wholeCommunityUrban &&
    servicesIntegratedAndEqual && statutoryProcedure

theorem incompleteSocialProtectionPreventsTermination
    (converted allLandTaken wholeCommunityUrban servicesIntegratedAndEqual
      statutoryProcedure : Bool) :
    mayTerminateAfterVillageConversion converted allLandTaken false wholeCommunityUrban
      servicesIntegratedAndEqual statutoryProcedure = false := by
  simp [mayTerminateAfterVillageConversion]

example : mayTerminateAfterVillageConversion true true true true true true = true := by decide
example : mayTerminateAfterVillageConversion true true false true true true = false := by decide
```

</details>

### [浙江省农民专业合作社条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6)

索引公布日 2009-11-27。

> 第十三条　每个社员应当认购股金。社员之间可以自愿联合认购股金。
> 从事生产的社员认购股金应当占股金总额的一半以上。
> 单个社员或者社员联合认购的股金最多不得超过股金总额的百分之二十。
> 社员认购股金可以货币出资，也可以实物、技术、土地承包经营权等作价出资。

[第 13 条 · 第二、三款认购比例 · 查看 Lean 形式化](浙江省农民专业合作社条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款认购比例。从事生产的社员认购额至少为股金总额一半，任一单个社员或联合认购额至多为股金总额的百分之二十。金额以相同单位计。 -/
def subscriptionLimits (total producerSubscribed individualOrJoint : Nat) : Prop :=
  total > 0 ∧ total ≤ 2 * producerSubscribed ∧ 5 * individualOrJoint ≤ total

theorem subscriptionLimitsIncludeEquality (unit : Nat) (positive : 0 < unit) :
    subscriptionLimits (10 * unit) (5 * unit) (2 * unit) := by
  unfold subscriptionLimits
  omega

example : subscriptionLimits 100 60 17 := by unfold subscriptionLimits; decide
example : ¬ subscriptionLimits 100 49 20 := by unfold subscriptionLimits; decide
example : ¬ subscriptionLimits 100 60 21 := by unfold subscriptionLimits; decide
```

</details>

> 第十九条　合作社销售社员生产和初加工农产品，视同农户自产自销。
> 合作社销售非社员农产品不超过合作社社员自产农产品总额部分，视同农户自产自销。

[第 19 条 · 第二款非社员农产品销售额的视同范围 · 查看 Lean 形式化](浙江省农民专业合作社条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款非社员农产品销售额的视同范围。非社员农产品销售额在社员自产农产品总额以内的部分，视同农户自产自销。金额以相同单位计。 -/
def qualifyingNonmemberSales (nonmemberSales memberProducedTotal : Nat) : Nat :=
  min nonmemberSales memberProducedTotal

theorem qualifyingSalesEqualCeilingWhenExceeded {nonmemberSales memberProducedTotal : Nat}
    (exceeded : memberProducedTotal < nonmemberSales) :
    qualifyingNonmemberSales nonmemberSales memberProducedTotal = memberProducedTotal :=
  Nat.min_eq_right (Nat.le_of_lt exceeded)

example : qualifyingNonmemberSales 80 100 = 80 := by decide
example : qualifyingNonmemberSales 120 100 ≠ 120 := by decide
```

</details>

### [浙江省动物防疫条例](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0)

索引公布日 2021-07-30，施行日 2021-10-01。

> 第四条　县级以上人民政府农业农村主管部门主管本行政区域内的动物防疫工作。
> 县级以上人民政府其他有关部门应当按照各自职责，协同做好动物防疫相关工作。
> 乡镇人民政府、街道办事处组织群众做好本辖区的动物防疫工作，村（居）民委员会应当予以协助。

[第 4 条 · 本行政区域内的动物防疫行政职责 · 查看 Lean 形式化](浙江省动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本行政区域内的动物防疫行政职责。县级以上农业农村主管部门承担主管职责，同级其他有关部门承担协同职责，乡镇街道负责组织群众，村居委会提供协助 -/
inductive LocalActor where
  | agricultureDepartment | otherRelevantDepartment | townshipOrStreet | villageOrResidentsCommittee
  deriving DecidableEq

inductive Duty where
  | oversee | coordinate | organize | assist
  deriving DecidableEq

def assignedDuty : LocalActor → Duty
  | .agricultureDepartment => .oversee
  | .otherRelevantDepartment => .coordinate
  | .townshipOrStreet => .organize
  | .villageOrResidentsCommittee => .assist

theorem organizeAndAssist :
    assignedDuty .townshipOrStreet = .organize ∧
      assignedDuty .villageOrResidentsCommittee = .assist := by
  exact ⟨rfl, rfl⟩

example : assignedDuty .otherRelevantDepartment = .coordinate := rfl
example : assignedDuty .villageOrResidentsCommittee ≠ .oversee := by decide
```

</details>

> 第十九条　根据动物检疫工作需要，经设区的市、县（市、区）人民政府同意，动物卫生监督机构可以配备符合规定条件的检疫辅助人员，协助官方兽医实施动物、动物产品检疫。动物检疫辅助人员的具体管理办法，由省农业农村主管部门会同省财政、人力资源社会保障等部门制定。
> 设区的市、县（市、区）人民政府应当按照国家标准，给予动物检疫辅助人员畜牧兽医医疗卫生津贴等相关待遇。

[第 19 条 · 检疫辅助人员配置的行政条件 · 查看 Lean 形式化](浙江省动物防疫条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫辅助人员配置的行政条件。配置权限以工作需要、相应政府同意和人员符合规定条件为前提 -/
def mayStaffAssistants (workRequires govtConsent qualified : Bool) : Bool :=
  workRequires && govtConsent && qualified

theorem withoutConsentNoAppointment (workRequires qualified : Bool) :
    mayStaffAssistants workRequires false qualified = false := by
  simp [mayStaffAssistants]

example : mayStaffAssistants true true true = true := by decide
example : mayStaffAssistants true true false = false := by decide
```

</details>

### [浙江省劳动人事争议调解仲裁条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第三十条　劳动人事争议仲裁案件审理期间，当事人达成和解协议或者申请人自愿放弃仲裁申请的，申请人可以撤回仲裁申请，仲裁庭应当准许。但是，仲裁辩论终结后申请人申请撤回仲裁申请，被申请人不同意的除外。

[第 30 条 · 审理期间撤回仲裁申请及辩论终结后的例外 · 查看 Lean 形式化](浙江省劳动人事争议调解仲裁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审理期间撤回仲裁申请及辩论终结后的例外。和解或自愿放弃可以触发准许撤回义务，但辩论终结后被申请人不同意的情形除外。 -/
def MustApproveWithdrawal (duringHearing settled voluntarilyAbandoned
    debateEnded respondentAgrees : Bool) : Prop :=
  duringHearing = true ∧ (settled = true ∨ voluntarilyAbandoned = true) ∧
    ¬ (debateEnded = true ∧ respondentAgrees = false)

theorem noMandatoryApprovalAfterDebateOverObjection (voluntarilyAbandoned : Bool) :
    ¬ MustApproveWithdrawal true true voluntarilyAbandoned true false := by
  intro conditions
  exact conditions.2.2 ⟨rfl, rfl⟩

example : MustApproveWithdrawal true false true false false := by
  unfold MustApproveWithdrawal
  decide

example : ¬ MustApproveWithdrawal true true true true false := by
  unfold MustApproveWithdrawal
  decide
```

</details>

> 第四十条　劳动者一方在十人以上并有共同请求的劳动人事争议为集体争议。
> 集体争议案件的劳动者一方可以推举三至五名代表人参加仲裁活动。代表人参加仲裁的行为对其所代表的劳动者发生效力，但代表人变更、放弃请求或者承认对方当事人及第三人的主张，进行和解，应当征得被代表的劳动者同意。

[第 40 条 · 集体争议的劳动者人数、共同请求和仲裁代表人数 · 查看 Lean 形式化](浙江省劳动人事争议调解仲裁条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体争议的劳动者人数、共同请求和仲裁代表人数。劳动者一方至少十人且有共同请求时属于集体争议，可以推举三至五名代表人。 -/
def IsCollectiveDispute (workers : Nat) (commonClaim : Bool) : Prop :=
  10 ≤ workers ∧ commonClaim = true

def MaySelectDelegates (workers : Nat) (commonClaim : Bool) (delegates : Nat) : Prop :=
  IsCollectiveDispute workers commonClaim ∧ 3 ≤ delegates ∧ delegates ≤ 5

theorem delegateRangeForTenWorkersWithCommonClaim (delegates : Nat) :
    MaySelectDelegates 10 true delegates ↔ 3 ≤ delegates ∧ delegates ≤ 5 := by
  constructor
  · exact fun conditions => conditions.2
  · exact fun bounds => ⟨⟨Nat.le_refl 10, rfl⟩, bounds⟩

example : MaySelectDelegates 10 true 5 := by
  unfold MaySelectDelegates IsCollectiveDispute
  decide

example : ¬ MaySelectDelegates 9 true 3 := by
  unfold MaySelectDelegates IsCollectiveDispute
  decide

example : ¬ MaySelectDelegates 10 true 6 := by
  unfold MaySelectDelegates IsCollectiveDispute
  decide
```

</details>

### [浙江省劳动保障监察条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第二十六条　人力资源社会保障主管部门在调查拖欠工资的投诉时，被投诉的用人单位负有提供工资支付凭证等证据的义务。用人单位拒绝提供或者逾期不能提供证据证明未拖欠工资的，人力资源社会保障主管部门可以根据投诉人提供的材料认定事实，并责令用人单位限期支付工资。

[第 26 条 · 拖欠工资投诉调查中的证据后果 · 查看 Lean 形式化](浙江省劳动保障监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拖欠工资投诉调查中的证据后果。调查拖欠工资投诉时，用人单位拒绝提供证据，或者逾期不能提供证明未拖欠工资的证据时，主管部门可根据投诉人材料认定事实并责令限期支付。 -/
def mayActOnComplainantMaterials (wageArrearsInvestigation refused overdueWithoutProof :
    Bool) : Bool :=
  wageArrearsInvestigation && (refused || overdueWithoutProof)

theorem noAuthorityWithoutEvidenceTrigger (investigation : Bool) :
    mayActOnComplainantMaterials investigation false false = false := by
  simp [mayActOnComplainantMaterials]

example : mayActOnComplainantMaterials true true false = true := by decide
example : mayActOnComplainantMaterials false false true = false := by decide
```

</details>

> 第三十一条　当事人对人力资源社会保障主管部门作出的行政处罚决定及责令支付劳动者工资报酬、经济补偿金、赔偿金等行政处理决定，在法定期限内不申请行政复议、也不提起行政诉讼、又不履行决定的，人力资源社会保障主管部门可以申请人民法院强制执行。

[第 31 条 · 申请人民法院强制执行 · 查看 Lean 形式化](浙江省劳动保障监察条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请人民法院强制执行。对所列行政决定，法定期限届满时，当事人没有申请行政复议、没有提起行政诉讼且没有履行决定的，主管部门可向法院申请强制执行。 -/
def mayApplyForCourtEnforcement
    (coveredDecision deadlineExpired reviewFiled suitFiled complied : Bool) : Bool :=
  coveredDecision && deadlineExpired && !reviewFiled && !suitFiled && !complied

theorem timelySuitBarsApplication (covered expired review complied : Bool) :
    mayApplyForCourtEnforcement covered expired review true complied = false := by
  simp [mayApplyForCourtEnforcement]

example : mayApplyForCourtEnforcement true true false false false = true := by decide
example : mayApplyForCourtEnforcement true false false false false = false := by decide
```

</details>

### [浙江省医疗保障条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488)

索引公布日 2021-03-26，施行日 2021-07-01。

> 第三十条　参保人员失业期间享受失业保险待遇的，其职工基本医疗保险费由失业保险基金支付，本人不缴纳。
> 享受失业保险待遇期满或者失业后不享受失业保险待遇的失业人员，可以作为灵活就业人员由其本人连续缴纳职工基本医疗保险费，并按照规定享受职工基本医疗保险待遇。
> 失业人员中断缴纳职工基本医疗保险费后，再以灵活就业人员缴纳职工基本医疗保险费的，自缴费月起的第三个自然月开始享受职工基本医疗保险待遇。

[第 30 条 · 失业期间职工基本医疗保险费的承担及中断后重新缴费时的待遇起算 · 查看 Lean 形式化](浙江省医疗保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失业期间职工基本医疗保险费的承担及中断后重新缴费时的待遇起算。享受失业保险待遇期间由失业保险基金支付，本人不缴纳。中断后以灵活就业人员身份重新缴费的，缴费月计为第一个自然月。 -/
def unemploymentFundPays (receivesUnemploymentBenefits : Bool) : Bool :=
  receivesUnemploymentBenefits

def unemployedWorkerExemptFromPayment (receivesUnemploymentBenefits : Bool) : Bool :=
  receivesUnemploymentBenefits

def workerCoverageAfterRestart (paymentMonth queryMonth : Nat) : Bool :=
  decide (paymentMonth + 2 ≤ queryMonth)

theorem unemploymentPremiumAndRestart (paymentMonth : Nat) :
    unemploymentFundPays true = true ∧
    unemployedWorkerExemptFromPayment true = true ∧
    workerCoverageAfterRestart paymentMonth paymentMonth = false ∧
    workerCoverageAfterRestart paymentMonth (paymentMonth + 1) = false := by
  simp [unemploymentFundPays, unemployedWorkerExemptFromPayment, workerCoverageAfterRestart] <;> omega

example : workerCoverageAfterRestart 11 13 = true := rfl
example : workerCoverageAfterRestart 11 12 = false := rfl
```

</details>

> 第三十一条　城乡居民基本医疗保险参保人员按时缴纳保险费的，自每年1月1日起开始享受当年度城乡居民基本医疗保险待遇。
> 城乡居民基本医疗保险参保人员未按时缴纳保险费的，可以在当年补缴其全年个人缴费部分，并自缴费月起的第三个自然月开始享受城乡居民基本医疗保险待遇。

[第 31 条 · 城乡居民基本医疗保险按时缴费和当年补缴后的待遇起算 · 查看 Lean 形式化](浙江省医疗保障条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡居民基本医疗保险按时缴费和当年补缴后的待遇起算。按时缴费的，自待遇年度一月一日起享受待遇；未按时缴费而在当年补缴全年个人部分的，缴费月计为第一个自然月，第三个自然月起享受待遇。月份使用连续序号。 -/
def residentCoverageStarted
    (paidOnTime fullPersonalSharePaidWithinYear : Bool)
    (january paymentMonth queryMonth : Nat) : Bool :=
  if paidOnTime then decide (january ≤ queryMonth)
  else fullPersonalSharePaidWithinYear && decide (paymentMonth + 2 ≤ queryMonth)

theorem noResidentCoverageWithoutQualifyingPayment (january paymentMonth queryMonth : Nat) :
    residentCoverageStarted false false january paymentMonth queryMonth = false := rfl

example : residentCoverageStarted true false 12 0 12 = true := rfl
example : residentCoverageStarted false true 12 23 24 = false := rfl
example : residentCoverageStarted false true 12 23 25 = true := rfl
```

</details>

### [浙江省华侨捐赠条例](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第六条　捐赠人有权自行决定捐赠的种类、数额、用途、方式和受赠人。禁止强行摊派或者变相摊派，禁止以捐赠名义从事营利活动。受赠人不得擅自改变捐赠财产的性质、用途。
> 向华侨公开募捐应当依法取得公开募捐资格并出示公开募捐资格证书。

[第 6 条 · 向华侨公开募捐的资格与证书 · 查看 Lean 形式化](浙江省华侨捐赠条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向华侨公开募捐的资格与证书。已进入向华侨公开募捐的情形时，检查依法取得资格和出示资格证书两项要求。 -/
def meetsPublicFundraisingRequirements (qualified certificateShown : Bool) : Bool :=
  qualified && certificateShown

theorem qualificationWithoutCertificateInsufficient (qualified : Bool) :
    meetsPublicFundraisingRequirements qualified false = false := by
  cases qualified <;> rfl

example : meetsPublicFundraisingRequirements true true = true := by decide
example : meetsPublicFundraisingRequirements true false = false := by decide
example : meetsPublicFundraisingRequirements false true = false := by decide
```

</details>

> 第二十条　发生自然灾害时或者捐赠人要求县级以上人民政府及其部门作为受赠人时，县级以上人民政府及其部门可以接受捐赠。
> 县级以上人民政府及其部门可以将受赠财产转交慈善组织和其他公益性社会组织、公益性非营利的事业单位，也可以按照捐赠人的意愿分发或者兴办公益事业，但是不得以本机关为受益对象。

[第 20 条 · 县级以上人民政府及其部门可接受捐赠的情形 · 查看 Lean 形式化](浙江省华侨捐赠条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府及其部门可接受捐赠的情形。以县级以上人民政府及其部门为主体，检查发生自然灾害或捐赠人要求该机关作为受赠人。 -/
def governmentMayAccept (naturalDisaster donorDesignatesAgency : Bool) : Bool :=
  naturalDisaster || donorDesignatesAgency

theorem disasterPermitsAcceptanceWithoutDesignation :
    governmentMayAccept true false = true := by
  rfl

example : governmentMayAccept false true = true := by decide
example : governmentMayAccept false false = false := by decide
```

</details>

### [浙江省华侨权益保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887)

索引公布日 2018-09-30，施行日 2018-12-01。

> 第十四条　华侨可以用货币、实物、知识产权、土地使用权、股权、有价证券以及法律、法规允许的其他方式在本省投资。
> 华侨以其在中国境内拥有全部资本的企业、其他经济组织的名义在本省投资的，适用国内投资及与投资有关的各项政策和规定。

[第 14 条 · 第二款国内投资政策适用条件 · 查看 Lean 形式化](浙江省华侨权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款国内投资政策适用条件。华侨以其在中国境内拥有全部资本的企业或其他经济组织名义在本省投资时，适用国内投资相关政策和规定。 -/
def domesticInvestmentRuleApplies
    (investorIsOverseasChinese investingInProvince inOrganizationName organizationInChina
      ownsAllCapital : Bool) : Bool :=
  investorIsOverseasChinese && investingInProvince && inOrganizationName &&
    organizationInChina && ownsAllCapital

theorem partialOwnershipFailsDomesticInvestmentRule
    (investor inProvince inOrganizationName inChina : Bool) :
    domesticInvestmentRuleApplies investor inProvince inOrganizationName inChina false = false := by
  simp [domesticInvestmentRuleApplies]

example : domesticInvestmentRuleApplies true true true true true = true := rfl
example : domesticInvestmentRuleApplies true true true false true = false := rfl
```

</details>

> 第十七条　华侨从境外捐赠用于慈善活动的物资，经海关审核并符合规定的，依法减征或者免征进口关税和进口环节增值税。
> 华侨在本省设立的企业所发生的公益性捐赠支出，在年度利润总额百分之十二以内的部分，准予在计算应纳税所得额时扣除；超过年度利润总额百分之十二的部分，准予结转以后三年内在计算应纳税所得额时扣除。

[第 17 条 · 第二款公益性捐赠超额部分的结转年限 · 查看 Lean 形式化](浙江省华侨权益保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公益性捐赠超额部分的结转年限。华侨在本省设立的企业的公益性捐赠支出超过年度利润总额百分之十二的部分，准予结转以后三年内扣除。金额以相同非负整数单位输入，并以交叉相乘表示严格超额，不计算具体扣除金额。 -/
def excessDonationCarryforwardAllowed
    (eligibleEnterprise publicBenefitDonation : Bool)
    (annualProfit donation yearsAfter : Nat) : Prop :=
  eligibleEnterprise = true ∧ publicBenefitDonation = true ∧
    12 * annualProfit < 100 * donation ∧ 1 ≤ yearsAfter ∧ yearsAfter ≤ 3

theorem donationCarryforwardAfterThirdYearFails
    (annualProfit donation yearsAfter : Nat) (late : 4 ≤ yearsAfter) :
    ¬ excessDonationCarryforwardAllowed true true annualProfit donation yearsAfter := by
  intro allowed
  have withinWindow : yearsAfter ≤ 3 := allowed.2.2.2.2
  omega

example : excessDonationCarryforwardAllowed true true 100 13 3 := by
  unfold excessDonationCarryforwardAllowed
  decide

example : ¬ excessDonationCarryforwardAllowed true true 100 12 3 := by
  unfold excessDonationCarryforwardAllowed
  decide
```

</details>

### [浙江省南麂列岛国家级海洋自然保护区管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690)

索引公布日 2017-11-30，施行日 2017-11-30。

> 第二条　南麂列岛国家级海洋自然保护区（以下简称保护区），位于北纬27°24′30″至北纬27°30′00″，东经120°56′30″至东经121°08′30″之间的南麂列岛及其附近海域，总面积为二百零一点零六平方公里。

[第 2 条 · 经纬度界限 · 查看 Lean 形式化](浙江省南麂列岛国家级海洋自然保护区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经纬度界限。以总角秒表示条文所列纬度和经度区间，仅核对坐标界限。 -/
def insideCoordinateBounds (latitude longitude : Nat) : Prop :=
  98670 ≤ latitude ∧ latitude ≤ 99000 ∧ 435390 ≤ longitude ∧ longitude ≤ 436110

theorem latitudeControlsWithinLongitude (latitude longitude : Nat)
    (west : 435390 ≤ longitude) (east : longitude ≤ 436110) :
    insideCoordinateBounds latitude longitude ↔ (98670 ≤ latitude ∧ latitude ≤ 99000) := by
  constructor
  · intro h
    exact ⟨h.1, h.2.1⟩
  · intro h
    exact ⟨h.1, h.2, west, east⟩

example : insideCoordinateBounds 98670 436110 := by unfold insideCoordinateBounds; decide
example : ¬ insideCoordinateBounds 98670 436111 := by unfold insideCoordinateBounds; decide
```

</details>

> 第五条　保护区管理机构的主要职责是：
> （一）执行国家和省有关保护区的法律、法规和规定；
> （二）负责保护区总体规划的编制和报批，并组织实施；
> （三）制定保护区的各项管理制度；
> （四）监督协调有关部门设在保护区的机构的工作；
> （五）设置和维护各种保护设施和标志；
> （六）组织并管理在保护区内的科学研究活动和生态环境的监测监视工作；
> （七）开展有关海洋自然资源和生态环境保护的宣传教育活动；
> （八）组织开展参观、旅游等活动；
> （九）法律、法规、规章和省人民政府规定的其他管理职能。

[第 5 条 · 管理机构总体规划职责 · 查看 Lean 形式化](浙江省南麂列岛国家级海洋自然保护区管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理机构总体规划职责。总体规划职责覆盖编制、报批和组织实施三个环节。 -/
def planningDutiesCompleted (prepared submitted implemented : Bool) : Bool :=
  prepared && submitted && implemented

theorem noSubmissionLeavesPlanningIncomplete (prepared implemented : Bool) :
    planningDutiesCompleted prepared false implemented = false := by
  cases prepared <;> cases implemented <;> decide

example : planningDutiesCompleted true true true = true := by decide
example : planningDutiesCompleted true true false = false := by decide
```

</details>

### [浙江省历史文化名城名镇名村保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第十条　具备下列条件的城市，可以申报省历史文化名城：
> （一）保存文物特别丰富；
> （二）历史建筑集中成片；
> （三）保留着传统格局和历史风貌；
> （四）历史上曾经作为政治、经济、文化、交通中心或者军事要地，或者发生过重要历史事件，或者其传统产业、历史上建设的重大工程对本地区的发展产生过重要影响；
> （五）在所申报的历史文化名城保护范围内有两个以上经省人民政府批准公布的历史文化街区。

[第 10 条 · 省历史文化名城申报条件 · 查看 Lean 形式化](浙江省历史文化名城名镇名村保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省历史文化名城申报条件。城市须同时满足文物、历史建筑、传统格局与风貌、历史重要性、获省政府批准公布街区数量五类条件。 -/
def cityApplicationEligible
    (richRelics concentratedBuildings preservesLayoutAndCharacter formerCenterOrStronghold
      importantEvent influentialIndustryOrProject : Bool)
    (approvedDistrictsInProtectionArea : Nat) : Bool :=
  richRelics && concentratedBuildings && preservesLayoutAndCharacter &&
    (formerCenterOrStronghold || importantEvent || influentialIndustryOrProject) &&
    decide (2 ≤ approvedDistrictsInProtectionArea)

theorem city_application_requires_two_approved_districts (districts : Nat) :
    cityApplicationEligible true true true false true false districts =
      decide (2 ≤ districts) := by rfl

example : cityApplicationEligible true true true false true false 2 = true := by decide
example : cityApplicationEligible true true true false true false 1 = false := by decide
example : cityApplicationEligible true true true false false false 3 = false := by decide
```

</details>

> 第二十七条　在历史文化街区、名镇、名村核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
> 公路、铁路、高压电力线路、输油管线、燃气干线管道不得穿越历史文化街区、名镇、名村核心保护范围；已经建设的，应当按照保护规划逐步迁出。

[第 27 条 · 历史文化街区、名镇、名村核心保护范围的新建、扩建 · 查看 Lean 形式化](浙江省历史文化名城名镇名村保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化街区、名镇、名村核心保护范围的新建、扩建。核心保护范围禁止新建和扩建，必要的基础设施或公共服务设施适用例外。 -/
def coreConstructionProhibited
    (inCore isNewOrExpansion necessaryInfrastructure necessaryPublicService : Bool) : Bool :=
  inCore && isNewOrExpansion && !(necessaryInfrastructure || necessaryPublicService)

theorem core_construction_prohibited_without_exception
    (necessaryInfrastructure necessaryPublicService : Bool) :
    coreConstructionProhibited true true necessaryInfrastructure necessaryPublicService =
      !(necessaryInfrastructure || necessaryPublicService) := by rfl

example : coreConstructionProhibited true true false false = true := by decide
example : coreConstructionProhibited true true false true = false := by decide
example : coreConstructionProhibited false true false false = false := by decide
```

</details>

### [浙江省县、乡两级人民代表大会代表选举实施细则](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第二十条　县、乡两级人民代表大会的代表名额分配到选区，按选区进行选举。选区划分应当便于选民参加选举活动和选举的组织工作，便于代表联系选民，便于选民了解和监督代表。
> 选区按照每一选区选一至三名代表划分。

[第 20 条 · 每一选区代表人数 · 查看 Lean 形式化](浙江省县、乡两级人民代表大会代表选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 每一选区代表人数。每一选区选举一至三名代表，含上下界。 -/
def districtSeatCountAllowed (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem districtSeatBounds {seats : Nat} (h : districtSeatCountAllowed seats) :
    seats ≠ 0 ∧ seats ≤ 3 :=
  ⟨Nat.ne_of_gt h.1, h.2⟩

example : districtSeatCountAllowed 1 ∧ districtSeatCountAllowed 3 := by
  unfold districtSeatCountAllowed
  decide

example : ¬ districtSeatCountAllowed 0 ∧ ¬ districtSeatCountAllowed 4 := by
  unfold districtSeatCountAllowed
  decide
```

</details>

> 第二十九条　选民登记期间无法取得联系的人员，暂时不予登记。但在选举日十二日以前取得联系，并主动要求登记的，应当予以补办选民登记手续。

[第 29 条 · 先前无法取得联系者的补办登记 · 查看 Lean 形式化](浙江省县、乡两级人民代表大会代表选举实施细则.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先前无法取得联系者的补办登记。登记期间无法取得联系的，暂不登记。其后在法定期限内取得联系且本人主动要求登记的，应予补办。以布尔输入表示是否在条文规定的期限内取得联系。 -/
def supplementalRegistrationRequired
    (unreachableDuringRegistration contactedByDeadline requestedRegistration : Bool) : Bool :=
  unreachableDuringRegistration && contactedByDeadline && requestedRegistration

theorem timelyContactNeedsRequest (requestedRegistration : Bool) :
    supplementalRegistrationRequired true true requestedRegistration =
      requestedRegistration := by
  cases requestedRegistration <;> rfl

example : supplementalRegistrationRequired true true true = true := rfl

example : supplementalRegistrationRequired true true false = false := rfl

example : supplementalRegistrationRequired true false true = false := rfl
```

</details>

### [浙江省县级以上人民政府行政执法监督条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca)

索引公布日 2022-09-29，施行日 2022-10-01。

> 第二条　本条例所称行政执法监督，是指本省行政区域内县级以上人民政府对所属工作部门（含直属机构，下同）和下级人民政府行政执法情况实施的监督活动。
> 对法律、法规授权的具有管理公共事务职能的组织和依法受行政机关委托的组织行政执法活动的监督，适用本条例。
> 行政复议、审计监督、规章和行政规范性文件备案审查等监督工作，依照法律、法规和省人民政府有关规定开展。

[第 2 条 · 本条例适用的行政执法监督范围 · 查看 Lean 形式化](浙江省县级以上人民政府行政执法监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条例适用的行政执法监督范围。省内县级以上政府对所属工作部门、下级政府实施行政执法监督。对法定授权组织和依法受委托组织的行政执法监督适用本条例。行政复议等监督事项按相关规定开展。 -/
inductive Subject where
  | affiliatedDepartment
  | lowerGovernment
  | legallyAuthorizedPublicAffairsOrganization
  | lawfullyEntrustedOrganization
  | other

inductive OversightKind where
  | enforcementOversight
  | reconsideration
  | audit
  | filingReview

def appliesToOversight (inProvince countyOrHigher : Bool)
    (subject : Subject) (kind : OversightKind) : Bool :=
  inProvince && match kind with
    | .enforcementOversight =>
        match subject with
        | .affiliatedDepartment | .lowerGovernment => countyOrHigher
        | .legallyAuthorizedPublicAffairsOrganization | .lawfullyEntrustedOrganization => true
        | .other => false
    | .reconsideration | .audit | .filingReview => false

theorem reconsiderationFollowsSeparateRules (inProvince countyOrHigher : Bool) (subject : Subject) :
    appliesToOversight inProvince countyOrHigher subject .reconsideration = false := by
  simp [appliesToOversight]

example : appliesToOversight true true .lowerGovernment .enforcementOversight = true := by
  decide

example : appliesToOversight true true .affiliatedDepartment .audit = false := by decide
```

</details>

> 第九条　县级以上人民政府应当对所属工作部门和下级人民政府作出的下列行政处罚决定，定期进行信息汇集、分析，针对性地开展执法监督：
> （一）对公民处以一万元以上、对法人和其他组织处以十万元以上罚款或者没收价值相当的违法所得、非法财物；
> （二）吊销许可证件、降低资质等级或者限制开展生产经营活动、责令停产停业、责令关闭、限制从业；
> （三）行政拘留。

[第 9 条 · 重点行政处罚决定的信息汇集、分析与执法监督 · 查看 Lean 形式化](浙江省县级以上人民政府行政执法监督条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点行政处罚决定的信息汇集、分析与执法监督。县级以上人民政府对所属部门和下级政府的指定处罚决定定期汇集、分析信息，并针对性监督。金额类按公民一万元和法人或其他组织十万元的含本数标准判断。 -/
inductive PenaltyRecipient where
  | citizen
  | legalPersonOrOtherOrganization

inductive Penalty where
  | fineOrConfiscation (amount : Nat)
  | revokeLicense
  | reduceQualification
  | restrictOperations
  | suspendOperations
  | orderClosure
  | restrictOccupation
  | detention
  | other

def amountThreshold : PenaltyRecipient → Nat
  | .citizen => 10000
  | .legalPersonOrOtherOrganization => 100000

def penaltyCovered (recipient : PenaltyRecipient) : Penalty → Bool
  | .fineOrConfiscation amount => decide (amountThreshold recipient ≤ amount)
  | .revokeLicense | .reduceQualification | .restrictOperations | .suspendOperations
  | .orderClosure | .restrictOccupation | .detention => true
  | .other => false

def requiresPeriodicReview (countyOrHigher affiliatedOrLower : Bool)
    (recipient : PenaltyRecipient) (penalty : Penalty) : Bool :=
  countyOrHigher && affiliatedOrLower && penaltyCovered recipient penalty

theorem citizenFineAtThresholdIsCovered :
    requiresPeriodicReview true true .citizen (.fineOrConfiscation 10000) = true := by
  decide

example : requiresPeriodicReview true true .legalPersonOrOtherOrganization
    (.fineOrConfiscation 99999) = false := by decide

example : requiresPeriodicReview true true .citizen .detention = true := by decide

example : requiresPeriodicReview true false .citizen .detention = false := by decide
```

</details>

### [浙江省反不正当竞争条例](https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538)

索引公布日 2022-07-29，施行日 2022-10-01。

> 第十一条　经营者不得对下列信息作虚假或者引人误解的商业宣传，欺骗、误导消费者或者相关公众：
> （一）经营者的商业信誉；
> （二）商品的性能、功能（功效）、工艺、质量、用途、产地、成分、售后服务等；
> （三）商品的交易额、成交量、预约量、市场占有率等；
> （四）商品的收藏量、点赞量、投票量、关注量、转发量、浏览量等；
> （五）商品的用户评价、曾获荣誉、品牌历史或者来源等；
> （六）有关经营者和商品的其他信息。

[第 11 条 · 经营者面向消费者或相关公众的商业宣传 · 查看 Lean 形式化](浙江省反不正当竞争条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者面向消费者或相关公众的商业宣传。模型按条文六类列举标的记录受规制信息，分别检查虚假或引人误解以及欺骗或误导。 -/
inductive PublicitySubject where
  | commercialReputation
  | productAttributes
  | transactionMetrics
  | engagementMetrics
  | evaluationOrBrand
  | otherOperatorOrProductInformation
  | unrelated

def coveredPublicitySubject : PublicitySubject → Bool
  | .unrelated => false
  | _ => true

def publicityProhibited (subject : PublicitySubject) (operator commercial falseClaim
    misleadingClaim deceivesConsumersOrPublic misleadsConsumersOrPublic : Bool) : Bool :=
  operator && commercial && coveredPublicitySubject subject &&
    (falseClaim || misleadingClaim) && (deceivesConsumersOrPublic || misleadsConsumersOrPublic)

theorem misleadingPublicityCanTriggerProhibition (subject : PublicitySubject) :
    publicityProhibited subject true true false true false true =
      coveredPublicitySubject subject := by
  cases subject <;> rfl

example : publicityProhibited .engagementMetrics true true false true false true = true := by decide
example : publicityProhibited .commercialReputation true true true false false false = false := by decide
```

</details>

> 第十三条　经营者明知或者应知其他经营者进行虚假或者引人误解的商业宣传，而为其提供组织、策划、制作、发布等服务或者提供经营场所、工具等条件的，应当认定为帮助其他经营者进行虚假或者引人误解的商业宣传的行为。

[第 13 条 · 帮助其他经营者实施虚假或者引人误解的商业宣传 · 查看 Lean 形式化](浙江省反不正当竞争条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 帮助其他经营者实施虚假或者引人误解的商业宣传。分别记录明知或应知、他人的商业宣传性质以及提供服务或条件。 -/
def advertisingAssistance (operator otherOperator commercial falseClaim misleadingClaim
    knows shouldKnow providesServices providesConditions : Bool) : Bool :=
  operator && otherOperator && commercial && (falseClaim || misleadingClaim) &&
    (knows || shouldKnow) && (providesServices || providesConditions)

theorem constructiveKnowledgeWithServicesSuffices (falseClaim misleadingClaim : Bool) :
    advertisingAssistance true true true falseClaim misleadingClaim false true true false =
      (falseClaim || misleadingClaim) := by
  cases falseClaim <;> cases misleadingClaim <;> rfl

example : advertisingAssistance true true true false true false true true false = true := by decide
example : advertisingAssistance true true true true false true false false false = false := by decide
```

</details>

### [浙江省反走私综合治理规定](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363)

索引公布日 2019-08-01，施行日 2019-09-01。

> 第十条　任何单位和个人不得为无合法来源证明进口货物经营行为提供下列便利：
> （一）提供资金账号、发票、虚假证明材料；
> （二）提供商品标识、包装、说明书、合格证；
> （三）提供装卸、运输、仓储、保管服务；
> （四）提供码头靠泊服务；
> （五）提供其他便利。

[第 10 条 · 为无合法来源证明进口货物经营提供便利 · 查看 Lean 形式化](浙江省反走私综合治理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 为无合法来源证明进口货物经营提供便利。对该类经营提供条文列举的便利属于禁止行为，便利类型包括兜底的其他便利。 -/
inductive Assistance where
  | none | financeOrDocuments | labelsOrPackaging | logisticsOrStorage | berthing | other

def provisionProhibited (unprovenImportBusiness : Bool) (assistance : Assistance) : Bool :=
  match assistance with
  | .none => false
  | _ => unprovenImportBusiness

theorem logisticsForUnprovenImportsProhibited :
    provisionProhibited true .logisticsOrStorage = true := rfl

example : provisionProhibited true .berthing = true := by decide
example : provisionProhibited false .berthing = false := by decide
example : provisionProhibited true .none = false := by decide
```

</details>

> 第十八条　任何单位和个人不得非法建造船舶，不得使用无船名船号、无船舶证书、无船籍港的船舶（以下简称"三无"船舶）。
> 违反前款规定非法建造船舶或者使用"三无"船舶的，由海警、海事、公安、渔业等部门依照相关法律、法规规定予以查处。
> "三无"船舶由海事、渔业部门按照各自职责予以认定或者由反走私综合治理协调机构组织海事、渔业和船舶检验部门联合认定。

[第 18 条 · 第一款和第二款的两类船舶违法行为 · 查看 Lean 形式化](浙江省反走私综合治理规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款和第二款的两类船舶违法行为。非法建造船舶与使用三无船舶均属于条文列举的查处对象。 -/
def enforcementTriggered (builtIllegally usesVessel identifiedAsThreeNo : Bool) : Bool :=
  builtIllegally || (usesVessel && identifiedAsThreeNo)

theorem useOfIdentifiedVesselIndependentlyTriggersEnforcement (built : Bool) :
    enforcementTriggered built true true = true := by
  simp [enforcementTriggered]

example : enforcementTriggered true false false = true := by decide
example : enforcementTriggered false true false = false := by decide
example : enforcementTriggered false false true = false := by decide
```

</details>

### [浙江省发展规划条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd)

索引公布日 2026-03-26，施行日 2026-06-01。

> 第十三条　专项规划由县级以上人民政府有关部门依据职责编制。
> 区域规划由所在区域的人民政府有关部门负责编制，跨行政区域的由共同的上级人民政府有关部门负责编制。

[第 13 条 · 区域规划编制部门 · 查看 Lean 形式化](浙江省发展规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域规划编制部门。跨行政区域的区域规划由共同的上级人民政府有关部门编制。 -/
inductive RegionalPlanningDepartment where
  | regionalGovernment
  | commonSuperiorGovernment

def regionalPlanningDepartment (crossAdministrativeBoundary : Bool) :
    RegionalPlanningDepartment :=
  if crossAdministrativeBoundary then .commonSuperiorGovernment else .regionalGovernment

theorem crossBoundaryUsesCommonSuperior :
    regionalPlanningDepartment true = .commonSuperiorGovernment := rfl

example : regionalPlanningDepartment false = .regionalGovernment := rfl
example : regionalPlanningDepartment true ≠ .regionalGovernment := by
  intro h
  cases h
```

</details>

> 第四十三条　规划的年度实施情况、中期评估报告、总结评估报告，除涉及国家秘密或者法律、法规另有规定的以外，应当向社会发布，接受社会监督。

[第 43 条 · 规划实施情况和评估报告向社会发布 · 查看 Lean 形式化](浙江省发展规划条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划实施情况和评估报告向社会发布。所列实施情况和评估报告应公开，但涉及国家秘密或者法律、法规另有规定的除外。 -/
def publicDisclosureRequired (stateSecret otherwiseProvidedByLaw : Bool) : Bool :=
  !stateSecret && !otherwiseProvidedByLaw

theorem disclosureRequiresNoException (stateSecret otherwiseProvidedByLaw : Bool) :
    publicDisclosureRequired stateSecret otherwiseProvidedByLaw = true ↔
      stateSecret = false ∧ otherwiseProvidedByLaw = false := by
  cases stateSecret <;> cases otherwiseProvidedByLaw <;> decide

example : publicDisclosureRequired false false = true := rfl
example : publicDisclosureRequired true false = false := rfl
example : publicDisclosureRequired false true = false := rfl
```

</details>

### [浙江省可再生能源开发利用促进条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第七条　县级以上人民政府可再生能源综合管理部门应当会同有关部门和机构，按照国家有关技术规范和要求，对本行政区域内可再生能源资源进行调查。
> 有关部门和机构应当提供可再生能源资源调查所需的资料与信息。
> 可再生能源资源的调查结果应当公布。但是，国家规定需要保密的内容除外。

[第 7 条 · 县级以上行政区域内的可再生能源资源调查结果 · 查看 Lean 形式化](浙江省可再生能源开发利用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上行政区域内的可再生能源资源调查结果。调查结果应当公布，但国家规定需要保密的内容除外。 -/
def surveyPublicationRequired (isSurveyResult nationalSecrecy : Bool) : Bool :=
  isSurveyResult && !nationalSecrecy

theorem nationalSecrecyExemptsPublication (isSurveyResult : Bool) :
    surveyPublicationRequired isSurveyResult true = false := by
  cases isSurveyResult <;> rfl

example : surveyPublicationRequired true false = true := rfl
example : surveyPublicationRequired true true = false := rfl
example : surveyPublicationRequired false false = false := rfl
```

</details>

> 第三十一条　设区的市、县（市）行政区域内可再生能源的开发利用量，超过上级人民政府核定的部分，按照规定不计入该行政区域的能源消费总量考核控制指标。

[第 31 条 · 设区市及县（市）可再生能源开发利用量的能源消费总量考核 · 查看 Lean 形式化](浙江省可再生能源开发利用促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设区市及县（市）可再生能源开发利用量的能源消费总量考核。符合条文行政区域范围时，按规定排除超过上级人民政府核定量的部分。 -/
inductive EnergyRegion where
  | districtedCity | countyOrCountyCity | other

def excludedEnergy (region : EnergyRegion) (used quota : Nat) : Nat :=
  match region with
  | .districtedCity | .countyOrCountyCity => used - quota
  | .other => 0

theorem noExclusionWithinQuota (region : EnergyRegion) (used quota : Nat)
    (h : used ≤ quota) : excludedEnergy region used quota = 0 := by
  cases region
  · exact Nat.sub_eq_zero_of_le h
  · exact Nat.sub_eq_zero_of_le h
  · rfl

example : excludedEnergy .districtedCity 120 100 = 20 := rfl
example : excludedEnergy .countyOrCountyCity 80 100 = 0 := rfl
example : excludedEnergy .other 120 100 = 0 := rfl
```

</details>

### [浙江省台湾同胞投资保障条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第十二条　台湾同胞投资企业或者个体工商户的产品和服务，可以按照国家和省有关规定进入本省的政府采购市场,任何单位和个人不得阻挠和限制。
> 台湾同胞投资企业或者个体工商户生产的合格产品出口、销售，与本省其他企业或者个体工商户享受同等待遇和服务。

[第 12 条 · 第二款合格产品出口和销售同等待遇 · 查看 Lean 形式化](浙江省台湾同胞投资保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款合格产品出口和销售同等待遇。台湾同胞投资企业或者个体工商户生产的合格产品出口和销售时，与本省其他企业或者个体工商户享受同等待遇和服务。 -/
def equalProductTreatment (investmentEnterprise individualBusiness qualified isExport sale : Bool) : Bool :=
  (investmentEnterprise || individualBusiness) && qualified && (isExport || sale)

theorem qualified_enterprise_export_gets_equal_treatment
    (individualBusiness sale : Bool) :
    equalProductTreatment true individualBusiness true true sale = true := by
  simp [equalProductTreatment]

example : equalProductTreatment false true true false true = true := by decide
example : equalProductTreatment false true false false true = false := by decide
example : equalProductTreatment true false true false false = false := by decide
```

</details>

> 第十九条　台湾同胞投资者和随行家属，以及在本省合法就业的台湾同胞和随行家属，在购买或者租赁住房、住宿、医疗、旅游、交通、通讯等方面，按照规定享受所在地居民同等待遇。
> 台湾同胞投资者在本省共同居住的子女，以及在本省合法就业的台湾同胞在本省共同居住的子女，可以按照有关规定进入所在地幼儿园、中小学（含中等职业技术学校）就读，与所在地学生享有同等待遇。

[第 19 条 · 第二款子女入学同等待遇的人员条件 · 查看 Lean 形式化](浙江省台湾同胞投资保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款子女入学同等待遇的人员条件。子女须与台湾同胞投资者或在本省合法就业的台湾同胞在本省共同居住。入学依有关规定办理。 -/
def childEnrollmentPersonnelConditions (investor lawfulLocalEmployment sharedLocalResidence : Bool) : Bool :=
  (investor || lawfulLocalEmployment) && sharedLocalResidence

theorem child_requires_shared_residence (investor lawfulLocalEmployment : Bool) :
    childEnrollmentPersonnelConditions investor lawfulLocalEmployment false = false := by
  simp [childEnrollmentPersonnelConditions]

example : childEnrollmentPersonnelConditions false true true = true := by decide
example : childEnrollmentPersonnelConditions true false false = false := by decide
example : childEnrollmentPersonnelConditions false false true = false := by decide
```

</details>

### [浙江省司法鉴定管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563)

索引公布日 2009-06-03。

> 第二十七条　省、设区的市司法行政部门应当就公民、法人或者其他组织对司法鉴定机构、司法鉴定人的投诉进行调查处理，并将结果告知投诉人。

[第 27 条 · 省、设区的市司法行政部门的投诉办理 · 查看 Lean 形式化](浙江省司法鉴定管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省、设区的市司法行政部门的投诉办理。对已落入本条范围的投诉须调查、处理，并将结果告知投诉人 -/
def complaintHandled (investigated resolved notifiedComplainant : Bool) : Bool :=
  investigated && resolved && notifiedComplainant

theorem complaint_notice_required (investigated resolved : Bool) :
    complaintHandled investigated resolved false = false := by
  simp [complaintHandled]

example : complaintHandled true true true = true := rfl
example : complaintHandled true true false = false := rfl
```

</details>

> 第三十四条　司法鉴定人本人或者其近亲属与委托人、委托的鉴定事项或者鉴定事项涉及的案件有利害关系，可能影响其独立、客观、公正鉴定的，应当回避。

[第 34 条 · 司法鉴定人的回避 · 查看 Lean 形式化](浙江省司法鉴定管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法鉴定人的回避。本人或近亲属与委托人、委托事项或相关案件存在利害关系且可能影响独立、客观、公正鉴定时须回避 -/
def recusalRequired (personalInterest relativeInterest possibleImpact : Bool) : Bool :=
  (personalInterest || relativeInterest) && possibleImpact

theorem relative_interest_requires_recusal (personalInterest : Bool) :
    recusalRequired personalInterest true true = true := by
  simp [recusalRequired]

example : recusalRequired false true true = true := rfl
example : recusalRequired true true false = false := rfl
example : recusalRequired false false true = false := rfl
```

</details>

### [浙江省各级人民代表大会常务委员会监督条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80)

索引公布日 2025-05-30，施行日 2025-06-01。

> 第四十二条　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以依法组织关于特定问题的调查委员会。

[第 42 条 · 常务委员会依法组织关于特定问题的调查委员会 · 查看 Lean 形式化](浙江省各级人民代表大会常务委员会监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会依法组织关于特定问题的调查委员会。事项属于常务委员会职权范围、需要作出决议或决定、有关重大事实不清三项均具备时，本条授予依法组织调查委员会的权限 -/
def art42MayOrganizeInquiry (inJurisdiction needsDecision materialFactsUnclear : Bool) :
    Bool :=
  inJurisdiction && needsDecision && materialFactsUnclear

theorem outsideJurisdictionPrecludesArticle42Authorization
    (needsDecision materialFactsUnclear : Bool) :
    art42MayOrganizeInquiry false needsDecision materialFactsUnclear = false := rfl

example : art42MayOrganizeInquiry true true true = true := by decide
example : art42MayOrganizeInquiry true true false = false := by decide
```

</details>

> 第五十二条　常务委员会行使监督职权中的下列事项，应当向本级人民代表大会代表通报并向社会公布：
> （一）常务委员会年度监督工作计划；
> （二）常务委员会听取的专项工作报告、财政经济的有关报告、执法检查报告及审议意见；
> （三）常务委员会作出的决议；
> （四）人民政府、监察委员会、人民法院或者人民检察院对审议意见研究处理情况、执法检查报告研究处理情况或者执行决议情况的报告；
> （五）其他应当通报并公布的事项。

[第 52 条 · 常务委员会行使监督职权中的事项通报与公布 · 查看 Lean 形式化](浙江省各级人民代表大会常务委员会监督条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会行使监督职权中的事项通报与公布。年度计划、所听取的有关报告及审议意见、决议、有关机关处理或执行情况的报告，以及其他应当通报并公布的事项，均触发本级人大代表通报和社会公布两项义务 -/
inductive Art52Matter where
  | annualOversightPlan
  | reportsHeardOrDeliberationOpinions
  | standingCommitteeResolution
  | handlingOrImplementationReport
  | other (requiredToDisclose : Bool)

def art52Disclosures (matter : Art52Matter) : Bool × Bool :=
  match matter with
  | .other requiredToDisclose => (requiredToDisclose, requiredToDisclose)
  | _ => (true, true)

theorem oversightResolutionRequiresBothDisclosures :
    art52Disclosures .standingCommitteeResolution = (true, true) := rfl

example : art52Disclosures .annualOversightPlan = (true, true) := by decide
example : art52Disclosures (.other false) = (false, false) := by decide
```

</details>

### [浙江省各级人民代表大会常务委员会讨论决定重大事项的规定](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa)

索引公布日 2023-07-28，施行日 2023-08-01。

> 第十条　有关重大事项的议案，一般应当在人民代表大会常务委员会会议举行的三十日前提出；有关重大事项的报告，应当在常务委员会会议举行的二十日前提出，因特殊情况需要临时报告的除外。
> 常务委员会一般应当在收到议案或者报告之日起三个月内进行审议。

[第 10 条 · 重大事项报告提出期限 · 查看 Lean 形式化](浙江省各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项报告提出期限。报告须提前二十日提出，因特殊情况需要临时报告的除外。 -/
def reportMeetsDeadline (daysBeforeMeeting : Nat) (specialTemporaryReport : Bool) : Prop :=
  20 ≤ daysBeforeMeeting ∨ specialTemporaryReport = true

theorem lateReportNeedsSpecialCircumstances (days : Nat) (special : Bool)
    (late : days < 20) (meets : reportMeetsDeadline days special) : special = true := by
  exact meets.resolve_left (Nat.not_le_of_lt late)

example : reportMeetsDeadline 20 false := by unfold reportMeetsDeadline; decide
example : ¬ reportMeetsDeadline 19 false := by unfold reportMeetsDeadline; decide
example : reportMeetsDeadline 0 true := by unfold reportMeetsDeadline; decide
```

</details>

> 第十四条　人民代表大会常务委员会会议审议有关重大事项的议案或者报告时，提案人或者报告机关负责人应当到会作出说明，回答询问。
> 列入人民代表大会常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，应当书面说明理由，经常务委员会主任会议同意，并向常务委员会报告，对该重大事项议案的审议即行终止。

[第 14 条 · 议案撤回后的审议终止 · 查看 Lean 形式化](浙江省各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案撤回后的审议终止。已列入议程、交付表决前，提案人要求撤回并书面说明理由，经主任会议同意且向常委会报告后终止审议。 -/
def endsReviewOnWithdrawal
    (onAgenda beforeVote requested writtenReasons directorsApproved reportedToCommittee : Bool) : Bool :=
  onAgenda && beforeVote && requested && writtenReasons && directorsApproved && reportedToCommittee

theorem withdrawalRequiresDirectorsApproval (reported : Bool) :
    endsReviewOnWithdrawal true true true true false reported = false := by rfl

example : endsReviewOnWithdrawal true true true true true true = true := by decide
example : endsReviewOnWithdrawal true true true true true false = false := by decide
```

</details>

### [浙江省合同行为管理监督规定](https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第十七条　任何单位和个人不得在知道或者应当知道他人实施前条规定的违法行为的情况下，为其提供证明、执照、印章、账户及其他便利条件。

[第 17 条 · 提供便利的禁止条件 · 查看 Lean 形式化](浙江省合同行为管理监督规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提供便利的禁止条件。单位或个人知道或者应当知道他人实施第十六条所列违法行为时，不得提供条文所列及其他便利条件。 -/
def prohibitedContractAssistance
    (previousArticleViolation providesFacilities knows shouldKnow : Bool) : Bool :=
  previousArticleViolation && providesFacilities && (knows || shouldKnow)

theorem eitherKnowledgeGroundSuffices (h : knows = true ∨ shouldKnow = true) :
    prohibitedContractAssistance true true knows shouldKnow = true := by
  simpa [prohibitedContractAssistance, Bool.or_eq_true] using h

example : prohibitedContractAssistance true true false true = true := by decide
example : prohibitedContractAssistance true true true false = true := by decide
example : prohibitedContractAssistance true true false false = false := by decide
example : prohibitedContractAssistance false true true true = false := by decide
```

</details>

> 第十九条　市场监督管理部门和其他有关行政主管部门在各自职权范围内查处利用合同违法行为，可以依法行使下列职权：
> （一）询问有关当事人、证明人；
> （二）查阅、复制有关的合同、发票、账册、凭证、业务函电和其他有关资料；
> （三）检查与违法行为有关的场所、财物；
> （四）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存；
> （五）法律、行政法规规定的其他职权。

[第 19 条 · 第四项 · 查看 Lean 形式化](浙江省合同行为管理监督规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。主管部门在职权范围内依法查处利用合同违法行为，证据可能灭失或以后难以取得时可以依法先行登记保存。 -/
def mayPreserveContractEvidence (withinAuthority lawfulProcess
    evidenceMayBeLost evidenceDifficultToObtainLater : Bool) : Bool :=
  withinAuthority && lawfulProcess && (evidenceMayBeLost || evidenceDifficultToObtainLater)

theorem eitherEvidenceRiskSuffices
    (risk : evidenceMayBeLost = true ∨ evidenceDifficultToObtainLater = true) :
    mayPreserveContractEvidence true true evidenceMayBeLost evidenceDifficultToObtainLater = true := by
  simpa [mayPreserveContractEvidence, Bool.or_eq_true] using risk

example : mayPreserveContractEvidence true true false true = true := by decide
example : mayPreserveContractEvidence true true true false = true := by decide
example : mayPreserveContractEvidence true true false false = false := by decide
example : mayPreserveContractEvidence false true true true = false := by decide
```

</details>

### [浙江省哲学社会科学工作促进条例](https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600)

索引公布日 2022-07-29，施行日 2022-10-01。

> 第六条　省、设区的市哲学社会科学工作领导机构负责统一指导和协调本行政区域内哲学社会科学工作，其下设的工作机构（以下称哲学社会科学工作机构）承担日常工作。哲学社会科学工作机构设在同级社会科学界联合会。
> 县（市、区）根据本地实际建立健全哲学社会科学工作协调机制，加强哲学社会科学工作力量，统筹推进本行政区域内哲学社会科学工作。

[第 6 条 · 哲学社会科学工作机构设置 · 查看 Lean 形式化](浙江省哲学社会科学工作促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 哲学社会科学工作机构设置。省和设区的市的领导机构统一指导协调，下设工作机构承担日常工作并设在同级社科联。县级建立健全协调机制、加强工作力量并统筹推进。 -/
inductive WorkLevel where
  | province | districtCity | county

def workArrangement (level : WorkLevel)
    (leadershipCoordinates officeHandlesDaily officeInFederation
      coordinationMechanism staffStrengthened countyOverallWork : Bool) : Prop :=
  match level with
  | .county =>
      coordinationMechanism = true ∧ staffStrengthened = true ∧ countyOverallWork = true
  | .province | .districtCity =>
      leadershipCoordinates = true ∧ officeHandlesDaily = true ∧ officeInFederation = true

theorem cityMustLocateOfficeInFederation (coordinates daily location mechanism staff overall : Bool)
    (h : workArrangement .districtCity coordinates daily location mechanism staff overall) :
    location = true := h.2.2

example : workArrangement .county false false false true true true := by
  unfold workArrangement
  decide
example : ¬ workArrangement .districtCity true true false true true true := by
  unfold workArrangement
  decide
```

</details>

> 第十四条　省哲学社会科学工作机构应当完善新型智库发展的具体政策措施，支持高等学校、科学研究机构、国家机关研究机构、企业建设专业特色智库，鼓励有条件的哲学社会科学类社会组织成为社会智库，优化智库结构布局，建立健全智库组织形式和管理方式，推动智库发挥咨政建言、理论创新、舆论引导、社会服务、对外交流等功能。

[第 14 条 · 省级工作机构的新型智库支持和鼓励对象 · 查看 Lean 形式化](浙江省哲学社会科学工作促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级工作机构的新型智库支持和鼓励对象。高校、科研机构、国家机关研究机构、企业属于专业特色智库建设支持对象，符合条件的哲学社会科学类社会组织属于社会智库鼓励对象。 -/
inductive ThinkTankApplicant where
  | university | researchInstitute | stateAgencyResearchInstitute | enterprise
  | socialScienceOrganization

inductive ThinkTankMeasure where
  | supportSpecialized | encourageSocial

def thinkTankMeasureApplies (applicant : ThinkTankApplicant)
    (measure : ThinkTankMeasure) (eligible : Bool) : Prop :=
  match applicant, measure with
  | .university, .supportSpecialized | .researchInstitute, .supportSpecialized
  | .stateAgencyResearchInstitute, .supportSpecialized | .enterprise, .supportSpecialized =>
      True
  | .socialScienceOrganization, .encourageSocial => eligible = true
  | _, _ => False

theorem encouragedSocialOrganizationMeetsConditions (eligible : Bool)
    (h : thinkTankMeasureApplies .socialScienceOrganization .encourageSocial eligible) :
    eligible = true := h

example : thinkTankMeasureApplies .enterprise .supportSpecialized false := by
  unfold thinkTankMeasureApplies
  decide
example : ¬ thinkTankMeasureApplies .socialScienceOrganization .encourageSocial false := by
  unfold thinkTankMeasureApplies
  decide
```

</details>

### [浙江省固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十九条　产生工业固体废物、危险废物的单位和产生建筑垃圾的工程施工单位，应当按照省有关规定，通过省固体废物治理系统如实记录有关固体废物的种类、数量、流向、贮存、利用、处置等信息。生态环境主管部门和环境卫生主管部门应当加强指导和服务。
> 通过省固体废物治理系统如实记录相关信息的，视为已按照规定建立管理台账并已履行报送相关信息义务。对可以通过数据共享获得的信息，不得要求当事人重复报送。

[第 19 条 · 固体废物治理系统的台账和报送效力 · 查看 Lean 形式化](浙江省固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固体废物治理系统的台账和报送效力。通过省固体废物治理系统如实记录相关信息，视为建立管理台账并履行相关信息报送义务。 -/
def deemedWasteDuties (viaProvincialSystem truthfullyRecorded : Bool) : Bool × Bool :=
  let deemedPerformed := viaProvincialSystem && truthfullyRecorded
  (deemedPerformed, deemedPerformed)

theorem truthfulSystemEntryDischargesBoth (viaSystem truthful : Bool)
    (hSystem : viaSystem = true) (hTruth : truthful = true) :
    deemedWasteDuties viaSystem truthful = (true, true) := by
  simp [deemedWasteDuties, hSystem, hTruth]

example : deemedWasteDuties true true = (true, true) := by decide
example : deemedWasteDuties true false = (false, false) := by decide
example : deemedWasteDuties false true = (false, false) := by decide
```

</details>

> 第四十二条　建筑垃圾处置前应当按照下列规定先行利用：
> （一）工程渣土，用于土方平衡、林业用土、环境治理、路基填垫、山体修复、堆坡造景、绿地覆土等；
> （二）工程泥浆，按照技术规范固化处理后参照工程渣土进行利用或者进行综合利用；
> （三）工程垃圾、拆除垃圾、装修垃圾，按照技术规范进行综合利用。

[第 42 条 · 工程泥浆处置前的利用途径 · 查看 Lean 形式化](浙江省固体废物污染环境防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程泥浆处置前的利用途径。工程泥浆可以在按技术规范固化处理后参照工程渣土利用，或者进行综合利用。 -/
def slurryPreDisposalUse (solidifiedToStandard usesAsExcavatedSoil comprehensivelyUsed : Bool) : Bool :=
  (solidifiedToStandard && usesAsExcavatedSoil) || comprehensivelyUsed

theorem slurryComprehensiveUseSuffices (solidified usesAsSoil : Bool) :
    slurryPreDisposalUse solidified usesAsSoil true = true := by
  simp [slurryPreDisposalUse]

example : slurryPreDisposalUse true true false = true := by decide
example : slurryPreDisposalUse false true false = false := by decide
example : slurryPreDisposalUse false false true = true := by decide
```

</details>

### [浙江省国土空间规划条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac)

索引公布日 2024-09-27，施行日 2025-01-01。

> 第十五条　设区的市人民政府可以以全部或者部分市辖区为范围，组织编制市区国土空间总体规划，经设区的市人民代表大会常务委员会审议后，报省人民政府批准。
> 市辖区不单独编制总体规划；确需单独编制总体规划的，应当经省人民政府同意后，按照县（市）国土空间总体规划报经批准。
> 街道不单独编制总体规划；确需单独编制总体规划的，应当经设区的市人民政府同意后，按照乡镇国土空间总体规划报经批准。

[第 15 条 · 市辖区或者街道确需单独编制国土空间总体规划 · 查看 Lean 形式化](浙江省国土空间规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市辖区或者街道确需单独编制国土空间总体规划。市辖区须经省政府同意并按县（市）总体规划报经批准，街道须经设区的市政府同意并按乡镇总体规划报经批准。 -/
inductive SeparatePlanArea where
  | district
  | subdistrict

inductive PlanApprovalRoute where
  | county
  | township

def meetsSeparatePlanRequirements (area : SeparatePlanArea) (route : PlanApprovalRoute)
    (genuineNeed provincialConsent municipalConsent approved : Bool) : Bool :=
  genuineNeed && approved && (match area, route with
    | .district, .county => provincialConsent
    | .subdistrict, .township => municipalConsent
    | _, _ => false)

theorem subdistrictRequiresTownshipRoute
    (genuineNeed provincialConsent municipalConsent approved : Bool) :
    meetsSeparatePlanRequirements .subdistrict .county genuineNeed
      provincialConsent municipalConsent approved = false := by
  cases genuineNeed <;> cases approved <;> rfl

example : meetsSeparatePlanRequirements .district .county true true false true = true := by decide
example : meetsSeparatePlanRequirements .subdistrict .township true false true true = true := by decide
example : meetsSeparatePlanRequirements .district .county true false true true = false := by decide
```

</details>

> 第五十条　在城镇建设用地范围内进行建筑物、构筑物、道路、管线以及其他工程建设的，建设单位或者个人应当依法向设区的市、县（市）自然资源主管部门申请核发建设工程规划许可证。
> 有相关主管部门实施管理、有统一建设标准和规范要求、不影响安全管理要求且不影响国土空间规划实施的老旧小区微改造、城市公共空间服务功能提升微更新等工程建设，不需要申请建设工程规划许可证。具体办法由设区的市人民政府制定。

[第 50 条 · 城镇建设用地范围内可能适用微改造、微更新豁免的工程 · 查看 Lean 形式化](浙江省国土空间规划条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇建设用地范围内可能适用微改造、微更新豁免的工程。符合规定类别，且同时有相关主管部门管理、有统一建设标准和规范要求、不影响安全管理要求、不影响规划实施的，可免申请建设工程规划许可证。 -/
def exemptMicroProject (eligibleProject managed uniformStandards safetyUnaffected
    planningUnaffected : Bool) : Bool :=
  eligibleProject && managed && uniformStandards && safetyUnaffected && planningUnaffected

theorem planningImpactPrecludesPermitExemption
    (eligibleProject managed uniformStandards safetyUnaffected : Bool) :
    exemptMicroProject eligibleProject managed uniformStandards safetyUnaffected false = false := by
  unfold exemptMicroProject
  exact Bool.and_false _

example : exemptMicroProject true true true true true = true := by decide
example : exemptMicroProject true true true true false = false := by decide
example : exemptMicroProject true false true true true = false := by decide
```

</details>

### [浙江省国有土地上房屋征收与补偿条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第十三条　房屋征收涉及一百个以上被征收人或者符合设区的市、县（市、区）人民政府规定的其他情形的，房屋征收决定应当经政府常务会议讨论决定。

[第 13 条 · 房屋征收决定的政府常务会议程序 · 查看 Lean 形式化](浙江省国有土地上房屋征收与补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋征收决定的政府常务会议程序。以户计的被征收人达到一百，或者符合政府规定的其他情形，即应当经政府常务会议讨论决定 -/
def needsStandingMeeting (households : Nat) (otherTrigger : Bool) : Bool :=
  decide (100 ≤ households) || otherTrigger

theorem standingMeetingAtThresholdAndAbove (extra : Nat) (otherTrigger : Bool) :
    needsStandingMeeting (100 + extra) otherTrigger = true := by
  simp [needsStandingMeeting, Nat.le_add_right 100 extra]

example : needsStandingMeeting 100 false = true := by decide
example : needsStandingMeeting 99 false = false := by decide
example : needsStandingMeeting 99 true = true := by decide
```

</details>

> 第二十一条　征收个人住宅，被征收人选择房屋产权调换的，设区的市、县（市、区）人民政府提供的用于产权调换房屋的建筑面积应当不小于被征收房屋的建筑面积，但被征收人要求小于被征收房屋建筑面积的除外。
> 用于产权调换房屋的建筑面积，不考虑被征收房屋的共有人数量、登记户口等因素。

[第 21 条 · 个人住宅产权调换的建筑面积 · 查看 Lean 形式化](浙江省国有土地上房屋征收与补偿条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人住宅产权调换的建筑面积。在个人住宅征收且选择产权调换时，面积须不小于原建筑面积，被征收人要求较小面积的除外 -/
def meetsSwapAreaRule (original replacement : Nat) (requestsSmaller : Bool) : Bool :=
  decide (original ≤ replacement) || requestsSmaller

theorem smallerAreaFailsWithoutRequest (original replacement : Nat)
    (smaller : replacement < original) :
    meetsSwapAreaRule original replacement false = false := by
  simp [meetsSwapAreaRule, Nat.not_le_of_gt smaller]

example : meetsSwapAreaRule 80 80 false = true := by decide
example : meetsSwapAreaRule 80 79 false = false := by decide
example : meetsSwapAreaRule 80 79 true = true := by decide
```

</details>

### [浙江省国防教育条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第二十八条　国防教育基地应当向社会免费开放。
> 未被命名为国防教育基地的其他具有国防教育功能的场所，应当为单位和个人接受国防教育提供便利，对国防教育活动实行免费或者优惠。

[第 28 条 · 教育场所开放及收费 · 查看 Lean 形式化](浙江省国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育场所开放及收费。教育基地须向社会免费开放。其他具有教育功能的场所须提供便利，并对教育活动实行免费或优惠 -/
inductive AccessPrice where
  | free
  | discounted
  | standard

def venueAccessCompliant
    (namedBase openToPublic facilitatesEducation : Bool) (price : AccessPrice) : Bool :=
  if namedBase then
    openToPublic && (match price with | .free => true | _ => false)
  else
    facilitatesEducation && (match price with | .standard => false | _ => true)

theorem discountSufficesOnlyAtOtherVenues :
    venueAccessCompliant false true true .discounted = true ∧
    venueAccessCompliant true true true .discounted = false := by
  decide

example : venueAccessCompliant true true false .free = true := by decide
example : venueAccessCompliant false true true .standard = false := by decide
example : venueAccessCompliant false true false .free = false := by decide
```

</details>

> 第二十九条　国防教育工作应当列入本地区武装工作、创建双拥模范城（县、区）和文明城市等考核内容。
> 负有国防教育职责的部门应当每年向国防教育委员会报告开展国防教育工作的情况。

[第 29 条 · 负有教育职责部门的年度报告 · 查看 Lean 形式化](浙江省国防教育条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负有教育职责部门的年度报告。负有职责的部门每年须向国防教育委员会报告教育工作开展情况。模型按单个年度检查报送对象与内容 -/
def annualReportingCompliant
    (hasEducationDuty filedThisYear sentToCommittee includesActivitySummary : Bool) : Bool :=
  !hasEducationDuty || (filedThisYear && sentToCommittee && includesActivitySummary)

theorem annualReportNeedsRecipientAndActivitySummary :
    annualReportingCompliant true true false true = false ∧
    annualReportingCompliant true true true false = false := by
  decide

example : annualReportingCompliant true true true true = true := by decide
example : annualReportingCompliant true false true true = false := by decide
example : annualReportingCompliant false false false false = true := by decide
```

</details>

### [浙江省土地整治条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第十一条　禁止在下列区域内进行宜耕后备土地资源开发：
> （一）二十五度以上的陡坡地；
> （二）饮用水水源一级保护区和农村饮用水水源保护范围；
> （三）自然保护区；
> （四）重点生态功能区、生态环境敏感区和脆弱区；
> （五）法律、法规、规章禁止的其他区域。

[第 11 条 · 宜耕后备土地资源开发的禁止区域 · 查看 Lean 形式化](浙江省土地整治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宜耕后备土地资源开发的禁止区域。坡度达到二十五度的陡坡地，或者属于本条所列任一其他区域，均禁止开发。坡度以非负整数角秒表示。 -/
def developmentBarred (slopeArcseconds : Nat)
    (drinkingWaterProtection natureReserve listedEcologicalZone otherProhibitedZone : Bool) :
    Bool :=
  decide (25 * 3600 ≤ slopeArcseconds) || drinkingWaterProtection || natureReserve ||
    listedEcologicalZone || otherProhibitedZone

theorem slopeAtThresholdBarsDevelopment
    (water reserve ecological other : Bool) :
    developmentBarred (25 * 3600) water reserve ecological other = true := by
  rfl

example : developmentBarred 89999 true false false false = true := by decide
example : developmentBarred 89999 false false false false = false := by decide
```

</details>

> 第二十七条　土地整治后形成的符合法律、法规规定条件的优质耕地应当划入基本农田储备区。
> 土地整治后新增耕地面积纳入补充耕地的指标管理，用于建设项目占用耕地的占补平衡。国家规定不得用于耕地占补平衡的，从其规定。
> 农用地整理和宜耕后备土地资源开发形成的新增耕地面积，不得折抵为建设用地指标。

[第 27 条 · 土地整治形成的新增耕地用于占补平衡 · 查看 Lean 形式化](浙江省土地整治条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地整治形成的新增耕地用于占补平衡。新增耕地面积用于建设项目占用耕地的占补平衡，国家规定不得用于占补平衡的除外。 -/
def eligibleForBalanceUse (newCultivatedLandFromConsolidation nationallyProhibited : Bool) :
    Bool :=
  newCultivatedLandFromConsolidation && !nationallyProhibited

theorem nationalExceptionBarsBalanceUse (newLand : Bool) :
    eligibleForBalanceUse newLand true = false := by
  cases newLand <;> rfl

example : eligibleForBalanceUse true false = true := by decide
example : eligibleForBalanceUse true true = false := by decide
example : eligibleForBalanceUse false false = false := by decide
```

</details>

### [浙江省土地监察条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e)

索引公布日 2001-11-02。

> 第十九条　县级土地管理部门管辖本行政区域内的土地违法案件。本条例第十七条、第十八条规定的除外。
> 对农村居民未经批准或采取欺骗手段骗取批准，占用土地建住宅的违法案件，由县级以上人民政府土地管理部门责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋。

[第 19 条 · 县级土地管理部门的一般案件管辖 · 查看 Lean 形式化](浙江省土地监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级土地管理部门的一般案件管辖。一般由县级土地管理部门管辖本行政区域内的土地违法案件，第十七条或第十八条规定的案件除外。 -/
def ordinaryCountyJurisdiction (localCase article17 article18 : Bool) : Bool :=
  localCase && !(article17 || article18)

theorem exceptionExcludesCountyJurisdiction (localCase article17 article18 : Bool)
    (h : (article17 || article18) = true) :
    ordinaryCountyJurisdiction localCase article17 article18 = false := by
  simp [ordinaryCountyJurisdiction, h]

example : ordinaryCountyJurisdiction true false false = true := rfl
example : ordinaryCountyJurisdiction true false true = false := rfl
```

</details>

> 第二十一条　土地管理部门发现土地违法行为或接到土地违法行为的举报后，应及时进行调查，经调查有违反土地管理法律、法规的事实，需要依法处理的，应予以立案，不得采用任何方式推诿不办。

[第 21 条 · 土地违法案件调查后立案 · 查看 Lean 形式化](浙江省土地监察条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地违法案件调查后立案。发现土地违法行为或接到举报后应及时调查，经调查查明违反土地管理法律法规的事实且需要依法处理的，应予立案。 -/
def mustInvestigate (discovered reported : Bool) : Bool :=
  discovered || reported

def mustOpenCase (discovered reported confirmed needsAction : Bool) : Bool :=
  mustInvestigate discovered reported && confirmed && needsAction

theorem discoverySufficesWithoutReport :
    mustOpenCase true false true true = true := rfl

example : mustOpenCase false true true true = true := rfl
example : mustOpenCase true true true false = false := rfl
```

</details>

### [浙江省土地管理条例](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1)

索引公布日 2021-09-30，施行日 2021-11-01。

> 第五十条　省人民政府分类制定地上附着物和青苗等的最低补偿标准。设区的市、县（市、区）人民政府根据实际制定本行政区域地上附着物和青苗等的具体补偿标准，但不得低于省人民政府规定的最低补偿标准。

[第 50 条 · 地方具体补偿标准的省级下限 · 查看 Lean 形式化](浙江省土地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方具体补偿标准的省级下限。同类地上附着物、青苗等具体补偿标准以统一计价单位比较，不得低于该类省级最低标准。 -/
def article50MeetsCompensationFloor (provincialMinimum localStandard : Nat) : Prop :=
  provincialMinimum ≤ localStandard

theorem article50ProvincialFloorSuffices (provincialMinimum : Nat) :
    article50MeetsCompensationFloor provincialMinimum provincialMinimum :=
  Nat.le_refl provincialMinimum

example : article50MeetsCompensationFloor 40 42 := by unfold article50MeetsCompensationFloor; decide
example : ¬ article50MeetsCompensationFloor 40 39 := by unfold article50MeetsCompensationFloor; decide
```

</details>

> 第五十五条　农村村民一户只能拥有一处宅基地，宅基地的面积标准（包括附属用房、庭院用地），使用耕地的，最高不得超过一百二十五平方米；使用其他土地的，最高不得超过一百四十平方米；山区有条件利用荒地、荒坡的，最高不得超过一百六十平方米。
> 农村村民宅基地和公寓式住宅的具体标准与管理办法，由设区的市、县（市、区）人民政府按照国家和省有关规定结合当地实际制定。

[第 55 条 · 第一款宅基地的户数与面积上限 · 查看 Lean 形式化](浙江省土地管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款宅基地的户数与面积上限。每户最多一处，面积包括附属用房和庭院。耕地、其他土地、山区有条件利用的荒地荒坡的上限分别为125、140、160平方米。 -/
inductive Article55LandCategory where
  | cultivated
  | other
  | qualifyingMountainWasteLand

def article55AreaCeiling : Article55LandCategory → Nat
  | .cultivated => 125
  | .other => 140
  | .qualifyingMountainWasteLand => 160

def article55WithinHomesteadLimits (sites area : Nat) (category : Article55LandCategory) : Prop :=
  sites ≤ 1 ∧ area ≤ article55AreaCeiling category

theorem article55TwoSitesExceedHouseholdLimit (sites area : Nat)
    (category : Article55LandCategory) (twoOrMore : 2 ≤ sites) :
    ¬ article55WithinHomesteadLimits sites area category := by
  intro withinLimits
  have impossible : 2 ≤ 1 := Nat.le_trans twoOrMore withinLimits.1
  exact (by decide : ¬ 2 ≤ 1) impossible

example : article55WithinHomesteadLimits 1 125 .cultivated := by
  unfold article55WithinHomesteadLimits article55AreaCeiling
  decide
example : ¬ article55WithinHomesteadLimits 1 126 .cultivated := by
  unfold article55WithinHomesteadLimits article55AreaCeiling
  decide
example : article55WithinHomesteadLimits 1 160 .qualifyingMountainWasteLand := by
  unfold article55WithinHomesteadLimits article55AreaCeiling
  decide
example : ¬ article55WithinHomesteadLimits 1 141 .other := by
  unfold article55WithinHomesteadLimits article55AreaCeiling
  decide
```

</details>

### [浙江省地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad)

索引公布日 2023-09-28，施行日 2023-09-28。

> 第三十四条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公厅应当在会议举行的五日前将地方性法规草案及有关材料发给常务委员会组成人员。

[第 34 条 · 列入省人大常委会会议议程的地方性法规案的会前材料送发 · 查看 Lean 形式化](浙江省地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入省人大常委会会议议程的地方性法规案的会前材料送发。以会议举行日为参照，在一般情况下办公厅须至少提前五日将草案及有关材料发给常委会组成人员，特殊情况除外。 -/
def meetsOrdinaryDraftDistributionRequirement
    (specialCircumstances draftSent relatedMaterialsSent : Bool) (daysBefore : Nat) : Bool :=
  specialCircumstances || (draftSent && relatedMaterialsSent && decide (5 ≤ daysBefore))

theorem four_days_misses_ordinary_deadline :
    meetsOrdinaryDraftDistributionRequirement false true true 4 = false := by decide

example : meetsOrdinaryDraftDistributionRequirement false true true 5 = true := by decide
example : meetsOrdinaryDraftDistributionRequirement false true false 6 = false := by decide
example : meetsOrdinaryDraftDistributionRequirement true true true 4 = true := by decide
```

</details>

> 第三十六条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致，或者遇有紧急情形的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 36 条 · 地方性法规案经一次常委会会议审议后交付表决 · 查看 Lean 形式化](浙江省地方立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规案经一次常委会会议审议后交付表决。须经主任会议决定，并具备紧急情形，或者具备调整事项比较单一或只作部分修改且各方面意见比较一致的条件。 -/
def eligibleForSingleDeliberation
    (chairsDecision narrowScope partialAmendment broadAgreement urgent : Bool) : Bool :=
  chairsDecision && (((narrowScope || partialAmendment) && broadAgreement) || urgent)

theorem urgent_case_requires_chairs_decision
    (narrowScope partialAmendment broadAgreement : Bool) :
    eligibleForSingleDeliberation false narrowScope partialAmendment broadAgreement true =
      false := by
  rfl

example : eligibleForSingleDeliberation true false true true false = true := by decide
example : eligibleForSingleDeliberation true false true false false = false := by decide
example : eligibleForSingleDeliberation true false false false true = true := by decide
```

</details>

### [浙江省地方金融条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317)

索引公布日 2020-05-15，施行日 2020-08-01。

> 第二十七条　非金融企业存在资金周转困难或者资不抵债情况，可能引发或者已经形成重大金融风险的，由非金融企业所在地设区的市、县（市、区）人民政府负责组织、协调有关部门开展风险处置相关工作。
> 设区的市、县（市、区）人民政府可以采取措施支持前款规定的企业开展资产重组，协调债权人达成债务处置共识，指导债权人成立债权人委员会。

[第 27 条 · 非金融企业重大金融风险的属地处置 · 查看 Lean 形式化](浙江省地方金融条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非金融企业重大金融风险的属地处置。非金融企业有资金周转困难或资不抵债，并可能引发或已形成重大金融风险时，由企业所在地设区的市、县（市、区）人民政府组织协调处置。 -/
def localRiskCoordinationRequired
    (nonFinancial cashFlowDifficulty insolvent potentialMajorRisk actualMajorRisk : Bool) : Bool :=
  nonFinancial && (cashFlowDifficulty || insolvent) && (potentialMajorRisk || actualMajorRisk)

theorem insolvencyAndActualRiskTriggerCoordination (cashFlowDifficulty potentialMajorRisk : Bool) :
    localRiskCoordinationRequired true cashFlowDifficulty true potentialMajorRisk true = true := by
  cases cashFlowDifficulty <;> cases potentialMajorRisk <;> rfl

example : localRiskCoordinationRequired true true false true false = true := rfl
example : localRiskCoordinationRequired true false true false false = false := rfl
example : localRiskCoordinationRequired true false false true true = false := rfl
```

</details>

> 第四十九条　依照本条例规定对地方金融组织实施处罚的，实施处罚的部门可以对负有责任的法定代表人、董事（理事）、监事、高级管理人员、经营管理人员和其他直接责任人员给予警告；依照本条例规定给予地方金融组织罚款处罚的，可以对责任人员处地方金融组织罚款数额百分之五以上百分之十以下罚款。

[第 49 条 · 地方金融组织被罚款时对责任人员的罚款裁量 · 查看 Lean 形式化](浙江省地方金融条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方金融组织被罚款时对责任人员的罚款裁量。组织依本条例被罚款时，可以对负有责任的人员按组织罚款数额的百分之五至百分之十处以罚款，两端均含。 -/
def personalFineAllowed (organizationFine personalFine : Nat)
    (organizationFinedUnderRegulation personallyResponsible : Bool) : Prop :=
  organizationFinedUnderRegulation = true ∧ personallyResponsible = true ∧
    5 * organizationFine ≤ 100 * personalFine ∧ 100 * personalFine ≤ 10 * organizationFine

theorem fineBelowLowerBoundExcluded {organizationFine personalFine : Nat}
    (below : 100 * personalFine < 5 * organizationFine) :
    ¬ personalFineAllowed organizationFine personalFine true true := by
  intro authorization
  exact (Nat.not_lt_of_ge authorization.2.2.1) below

example : personalFineAllowed 10000 500 true true := by
  unfold personalFineAllowed
  decide

example : personalFineAllowed 10000 1000 true true := by
  unfold personalFineAllowed
  decide

example : ¬ personalFineAllowed 10000 499 true true := by
  unfold personalFineAllowed
  decide

example : ¬ personalFineAllowed 10000 500 true false := by
  unfold personalFineAllowed
  decide
```

</details>

### [浙江省地质灾害防治条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848)

索引公布日 2009-11-27。

> 第十八条　地质灾害易发区内进行新建工程建设或者提高地质灾害防治要求的改建、扩建工程建设，应当进行地质灾害危险性评估，对建设工程遭受地质灾害危害的可能性和该工程建设中、建成后引发地质灾害的可能性做出评价，提出具体的预防治理措施。
> 地质灾害易发区内的规划区地质灾害危险性评估符合本条例第十二条规定的，该条规定的建设工程可以不再进行地质灾害危险性评估。

[第 18 条 · 易发区建设工程的地质灾害危险性评估 · 查看 Lean 形式化](浙江省地质灾害防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易发区建设工程的地质灾害危险性评估。易发区内新建工程和提高防治要求的改建或扩建工程应进行评估。第十二条规定的工程在规划区评估符合其规定时，可免于再次评估。 -/
inductive ProjectType where
  | newConstruction | modificationOrExpansion
  deriving DecidableEq

def requiresProjectAssessment
    (inSusceptibleArea : Bool) (project : ProjectType)
    (raisesRequirements coveredByArticle12 qualifyingAreaReview : Bool) : Prop :=
  inSusceptibleArea = true ∧
    (project = .newConstruction ∨ raisesRequirements = true) ∧
    ¬ (coveredByArticle12 = true ∧ qualifyingAreaReview = true)

theorem newProjectRequiresAssessmentWithoutQualifyingAreaReview
    (raisesRequirements coveredByArticle12 : Bool) :
    requiresProjectAssessment true .newConstruction raisesRequirements
      coveredByArticle12 false := by
  refine ⟨rfl, Or.inl rfl, ?_⟩
  intro exception
  have qualifies := exception.2
  cases qualifies

example : requiresProjectAssessment true .modificationOrExpansion true false true := by
  refine ⟨rfl, Or.inr rfl, ?_⟩
  intro exception
  have covered := exception.1
  cases covered

example : ¬ requiresProjectAssessment true .newConstruction false true true := by
  intro requirement
  exact requirement.2.2 ⟨rfl, rfl⟩
```

</details>

> 第二十二条　经评估认为可能引发地质灾害或者可能遭受地质灾害危害的建设工程，应当配套建设地质灾害治理工程。地质灾害治理工程的设计、施工和验收应当与主体工程的设计、施工、验收同时进行。
> 配套建设的地质灾害治理工程未经验收或者经验收不合格的，主体工程不得投入生产或者使用。

[第 22 条 · 经评估有地质灾害风险的主体工程投产或使用 · 查看 Lean 形式化](浙江省地质灾害防治条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经评估有地质灾害风险的主体工程投产或使用。评估认为可能引发地质灾害或可能遭受地质灾害危害的，应配套建设治理工程。配套工程未经或未通过验收，主体工程不得投入生产或使用。 -/
inductive TreatmentAcceptance where
  | uninspected | failed | passed
  deriving DecidableEq

def article22BarsProductionOrUse
    (mayCauseDisaster maySufferDisaster : Bool) (status : TreatmentAcceptance) : Prop :=
  (mayCauseDisaster = true ∨ maySufferDisaster = true) ∧ status ≠ .passed

theorem eitherAssessedRiskWithFailedAcceptanceBarsUse
    (mayCauseDisaster maySufferDisaster : Bool)
    (risk : mayCauseDisaster = true ∨ maySufferDisaster = true) :
    article22BarsProductionOrUse mayCauseDisaster maySufferDisaster .failed :=
  ⟨risk, by decide⟩

example : article22BarsProductionOrUse false true .uninspected :=
  ⟨Or.inr rfl, by decide⟩

example : ¬ article22BarsProductionOrUse true true .passed := by
  intro prohibition
  exact prohibition.2 rfl
```

</details>

### [浙江省城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二条　本条例适用于本省行政区域内城市建成区的市容和环境卫生的管理。
> 县人民政府所在地镇（中心城区）、其他镇的建成区和开发区（园区）等实行城市化管理的区域以及县级以上人民政府划定并公布的其他区域的市容和环境卫生管理，除本条例有特别规定的外，按照本条例关于城市建成区的规定执行。

[第 2 条 · 适用城市建成区规定的地域范围 · 查看 Lean 形式化](浙江省城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用城市建成区规定的地域范围。省内城市建成区直接适用。实行城市化管理的区域和县级以上政府划定并公布的其他区域，除条例有特别规定外，适用城市建成区规定。 -/
def followsBuiltUpAreaRules
    (inProvince cityBuiltUp urbanManaged designated published specialRule : Bool) : Bool :=
  inProvince && (cityBuiltUp || (!specialRule && (urbanManaged || (designated && published))))

theorem designationAloneInsufficient (inProvince specialRule : Bool) :
    followsBuiltUpAreaRules inProvince false false true false specialRule = false := by
  cases inProvince <;> cases specialRule <;> decide

example : followsBuiltUpAreaRules true false false true true false = true := by decide
example : followsBuiltUpAreaRules true false true false false true = false := by decide
```

</details>

> 第二十六条　从事城市建筑垃圾处置的单位，应当按照国家有关规定取得核准文件。
> 从事城市生活垃圾经营性清扫、收集、运输、处理服务的单位，应当按照国家有关规定取得服务许可证。

[第 26 条 · 两类垃圾处置或服务主体的证件要求 · 查看 Lean 形式化](浙江省城市市容和环境卫生管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类垃圾处置或服务主体的证件要求。从事城市建筑垃圾处置的单位应取得核准文件，从事城市生活垃圾经营性服务的单位应取得服务许可证。 -/
def wasteDocumentsComply
    (constructionDisposal commercialHouseholdService approval serviceLicense : Bool) : Bool :=
  (!constructionDisposal || approval) && (!commercialHouseholdService || serviceLicense)

theorem bothWasteActivitiesRequireBothDocuments (approval license : Bool) :
    wasteDocumentsComply true true approval license = true ↔
      approval = true ∧ license = true := by
  cases approval <;> cases license <;> decide

example : wasteDocumentsComply true true true true = true := by decide
example : wasteDocumentsComply true true false true = false := by decide
```

</details>

### [浙江省城市景观风貌条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第二十条　公共环境艺术品的配置应当弘扬社会主义核心价值观，体现人文精神和艺术品位。本条例第十八条第一款规定的建设项目，建设单位应当就公共环境艺术品配置方案征求专家和社会公众意见。

[第 20 条 · 建设单位征求意见的要求 · 查看 Lean 形式化](浙江省城市景观风貌条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位征求意见的要求。对于第十八条第一款规定的建设项目，配置方案应征求专家及社会公众两方意见。 -/
def meetsArtConsultationDuty (coveredProject consultedExperts consultedPublic : Bool) : Bool :=
  !coveredProject || (consultedExperts && consultedPublic)

theorem expertsAloneInsufficient : meetsArtConsultationDuty true true false = false := by
  decide

example : meetsArtConsultationDuty true true true = true := by decide
example : meetsArtConsultationDuty true false true = false := by decide
example : meetsArtConsultationDuty false false false = true := by decide
```

</details>

> 第二十四条　公共环境艺术品应当设置铭牌，载明创作人、建设单位、建设日期。
> 公共环境艺术品的所有权人或者管理人，负责公共环境艺术品的维护，保证其完好、整洁。

[第 24 条 · 第一款铭牌内容 · 查看 Lean 形式化](浙江省城市景观风貌条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款铭牌内容。公共环境艺术品的铭牌须同时载明创作人、建设单位及建设日期。 -/
def meetsPublicArtPlaqueDuty (hasPlaque hasCreator hasBuilder hasBuildDate : Bool) : Bool :=
  hasPlaque && hasCreator && hasBuilder && hasBuildDate

theorem dateRequiredOnPlaque (dateRecorded : Bool) :
    meetsPublicArtPlaqueDuty true true true dateRecorded = dateRecorded := by
  rfl

example : meetsPublicArtPlaqueDuty true true true true = true := by decide
example : meetsPublicArtPlaqueDuty true true true false = false := by decide
example : meetsPublicArtPlaqueDuty false true true true = false := by decide
```

</details>

### [浙江省城镇社区更新条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247)

索引公布日 2025-05-30，施行日 2025-07-01。

> 第八条　县（市、区）住房城乡建设主管部门应当会同自然资源、教育、民政、卫生健康、文化广电旅游、体育等部门，依据国民经济和社会发展规划纲要、国土空间总体规划，结合城镇社区体检结果，组织编制城镇社区更新专项规划，报本级人民政府批准。
> 设区的市可以以全部或者部分市辖区为范围，编制城镇社区更新专项规划。

[第 8 条 · 县（市、区）住房城乡建设主管部门编制城镇社区更新专项规划 · 查看 Lean 形式化](浙江省城镇社区更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市、区）住房城乡建设主管部门编制城镇社区更新专项规划。县级住房城乡建设主管部门应会同有关部门，依据两类规划并结合体检结果组织编制，报同级政府批准。 -/
def compliantCountyRenewalPlanning
    (jointPreparation developmentPlan spatialPlan examination sameLevelSubmission : Bool) : Bool :=
  jointPreparation && developmentPlan && spatialPlan && examination && sameLevelSubmission

theorem submission_requires_both_planning_bases
    (jointPreparation developmentPlan spatialPlan examination sameLevelSubmission : Bool)
    (h : compliantCountyRenewalPlanning jointPreparation developmentPlan spatialPlan
      examination sameLevelSubmission = true) :
    developmentPlan = true ∧ spatialPlan = true := by
  simp [compliantCountyRenewalPlanning] at h
  exact ⟨h.1.1.1.2, h.1.1.2⟩

example : compliantCountyRenewalPlanning true true true true true = true := rfl
example : compliantCountyRenewalPlanning true true false true true = false := rfl
```

</details>

> 第二十九条　经业主依法表决同意并按照经认定或者批准的项目实施方案，利用小区内空地、拆除违法建筑腾空土地等增设共用设施用房的，可以不计入小区建筑容积率、不增收土地价款。

[第 29 条 · 城镇社区更新增设共用设施用房的容积率和土地价款 · 查看 Lean 形式化](浙江省城镇社区更新条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇社区更新增设共用设施用房的容积率和土地价款。业主依法表决同意且按经认定或批准的方案，使用小区内符合条件的土地增设共用设施用房，可不计容积率、不增收土地价款。 -/
def commonFacilityConcessions
    (lawfulOwnerVote recognizedPlan approvedPlan followsPlan eligibleLand sharedFacility : Bool) :
    Bool :=
  lawfulOwnerVote && (recognizedPlan || approvedPlan) && followsPlan &&
    eligibleLand && sharedFacility

theorem owner_vote_alone_does_not_qualify
    (followsPlan eligibleLand sharedFacility : Bool) :
    commonFacilityConcessions true false false followsPlan eligibleLand sharedFacility =
      false := by
  simp [commonFacilityConcessions]

example : commonFacilityConcessions true false true true true true = true := rfl
example : commonFacilityConcessions false true false true true true = false := rfl
```

</details>

### [浙江省基本农田保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第七条　符合国务院《基本农田保护条例》第十条规定的耕地应当划入基本农田保护区。
> 土地开发、整理后建成的标准农田和新增加的连片耕地、良种繁育基地以及其他按规定需要实行特殊保护的耕地，可以划入基本农田保护区。

[第 7 条 · 第一款、第二款 · 查看 Lean 形式化](浙江省基本农田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款、第二款。符合所引国务院条例条款的耕地应划入。对第二款列举的耕地识别可划入情形，未覆盖的情形在模型中留空 -/
inductive InclusionRule where
  | required | permitted | unspecified

def inclusionRule
    (meetsStateCouncilArticle10 developedStandardFarmland newlyAddedContiguousFarmland
      breedingBase otherwiseNeedsSpecialProtection : Bool) : InclusionRule :=
  if meetsStateCouncilArticle10 then .required
  else if developedStandardFarmland || newlyAddedContiguousFarmland ||
      breedingBase || otherwiseNeedsSpecialProtection then .permitted
  else .unspecified

theorem mandatoryInclusionTakesPrecedence
    (standard contiguous breeding special : Bool) :
    inclusionRule true standard contiguous breeding special = .required := rfl

example : inclusionRule false true false false false = .permitted := rfl
example : inclusionRule false false false false false = .unspecified := rfl
```

</details>

> 第十一条　基本农田保护区一经划定，任何单位和个人不得擅自改变或者占用。国家和省人民政府批准立项的能源、交通、水利、军事设施等重点建设项目选址，确实无法避开基本农田保护区，需要占用基本农田，涉及农用地转用或者征用土地的，应当经省人民政府审核同意后，报国务院批准。其中涉及占用蔬菜生产基地的，报省人民政府审核前，应当征得省农业行政主管部门的同意。
> 建设项目占用基本农田经依法批准后，当地人民政府应当依法修改土地利用总体规划和基本农田保护规划，并补充划入数量和质量相当的基本农田。补充划入基本农田工作由省人民政府土地行政主管部门会同农业行政主管部门监督实施和验收。

[第 11 条 · 第二款补划要求 · 查看 Lean 形式化](浙江省基本农田保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款补划要求。建设项目占用基本农田经依法批准后，补充划入的基本农田应在数量和质量上均与占用地相当 -/
def replacementMeetsComparability (comparableQuantity comparableQuality : Bool) : Bool :=
  comparableQuantity && comparableQuality

theorem comparableQualityCannotReplaceQuantity :
    replacementMeetsComparability false true = false := rfl

example : replacementMeetsComparability true true = true := rfl
example : replacementMeetsComparability true false = false := rfl
```

</details>

### [浙江省大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第四十一条　运输和装卸煤炭、垃圾、渣土、砂石、土方、水泥、混凝土、砂浆等散装、流体物料的车辆，应当采取密闭或者其他措施，防止扬尘污染，并按照规定时间和路线行驶。
> 公安机关交通管理、交通运输、市容环境卫生等部门应当加强对运输散装、流体物料车辆的监管，依法查处违反前款规定的行为。

[第 41 条 · 散装、流体物料运输车辆扬尘措施和通行要求 · 查看 Lean 形式化](浙江省大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散装、流体物料运输车辆扬尘措施和通行要求。运输散装、流体物料的车辆应采取密闭或其他防扬尘措施，并按规定时间和路线行驶。 -/
def materialTransportComplies
    (sealed otherDustControl scheduledTime prescribedRoute : Bool) : Bool :=
  (sealed || otherDustControl) && scheduledTime && prescribedRoute

theorem materialTransportRequiresDustControlTimeAndRoute
    (sealed otherDustControl scheduledTime prescribedRoute : Bool) :
    materialTransportComplies sealed otherDustControl scheduledTime prescribedRoute = true ↔
      ((sealed = true ∨ otherDustControl = true) ∧ scheduledTime = true) ∧
        prescribedRoute = true := by
  simp [materialTransportComplies, Bool.and_eq_true, Bool.or_eq_true]

example : materialTransportComplies false true true true = true := rfl
example : materialTransportComplies true false true false = false := rfl
example : materialTransportComplies false false true true = false := rfl
```

</details>

> 第四十三条　配套设立专用烟道的居民住宅楼、商住综合楼，居民家庭和有关单位应当通过专用烟道排放油烟，不得封堵、改变专用烟道，不得直接向大气排放油烟。
> 未配套设立专用烟道的居民住宅楼，鼓励居民家庭安装油烟净化装置或者采取其他油烟净化措施，减少油烟排放。

[第 43 条 · 配备专用烟道建筑的油烟排放 · 查看 Lean 形式化](浙江省大气污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配备专用烟道建筑的油烟排放。配有专用烟道的居民住宅楼和商住综合楼中，居民家庭和有关单位应经专用烟道排放油烟，且不得封堵或改变烟道、不得直接向大气排放。 -/
def flueDischargeComplies (usesFlue blocked altered directDischarge : Bool) : Bool :=
  usesFlue && !blocked && !altered && !directDischarge

theorem directDischargePrecludesFlueCompliance (usesFlue blocked altered : Bool) :
    flueDischargeComplies usesFlue blocked altered true = false := by
  simp [flueDischargeComplies]

example : flueDischargeComplies true false false false = true := rfl
example : flueDischargeComplies true false true false = false := rfl
example : flueDischargeComplies true false false true = false := rfl
```

</details>

### [浙江省大运河世界文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116)

索引公布日 2020-09-24，施行日 2021-01-01。

> 第十三条　已有的不符合大运河遗产保护规划要求的建设项目和设施，相关设区的市、县（市、区）人民政府应当依法逐步拆除、外迁或者整改；其中，属于危害大运河遗产安全或者污染大运河遗产环境的建设项目和设施，应当依法限期拆除、外迁或者整改。依法应当给予补偿的，按照有关法律、法规规定执行。

[第 13 条 · 不符合保护规划的既有项目和设施 · 查看 Lean 形式化](浙江省大运河世界文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不符合保护规划的既有项目和设施。既有项目和设施不符合保护规划的，依法逐步拆除、外迁或整改；危及遗产安全或污染遗产环境时，依法限期采取这些措施。 -/
def requiresRemedyByDeadline
    (existing violatesPlan endangersHeritage pollutesHeritage : Bool) : Bool :=
  existing && violatesPlan && (endangersHeritage || pollutesHeritage)

theorem pollutionTriggersDeadline (endangersHeritage : Bool) :
    requiresRemedyByDeadline true true endangersHeritage true = true := by
  simp [requiresRemedyByDeadline]

example : requiresRemedyByDeadline true true true false = true := by decide
example : requiresRemedyByDeadline true true false false = false := by decide
```

</details>

> 第十五条　划拨、出让遗产区或者缓冲区内土地使用权的，县级以上人民政府应当在划拨、出让土地使用权前报请省文物行政部门对该土地组织考古调查、勘探，必要时由省文物行政部门组织考古发掘。
> 已划拨、出让的遗产区或者缓冲区内的土地，尚未进行考古调查、勘探的，建设单位应当在工程建设前报请省文物行政部门组织考古调查、勘探，必要时由省文物行政部门组织考古发掘。

[第 15 条 · 第二款 · 查看 Lean 形式化](浙江省大运河世界文化遗产保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。遗产区或缓冲区的土地已经划拨或出让且尚未完成考古调查、勘探时，建设单位须在工程建设前报请省文物行政部门组织调查、勘探。 -/
def requiresRequestBeforeConstruction
    (heritageArea bufferArea allocated transferred surveyAndProspectingCompleted : Bool) : Bool :=
  (heritageArea || bufferArea) && (allocated || transferred) &&
    !surveyAndProspectingCompleted

theorem bufferLandRequiresRequestBeforeConstruction
    (allocated transferred : Bool) (granted : (allocated || transferred) = true) :
    requiresRequestBeforeConstruction false true allocated transferred false = true := by
  simp [requiresRequestBeforeConstruction, granted]

example : requiresRequestBeforeConstruction false true false true false = true := by decide
example : requiresRequestBeforeConstruction false true true false true = false := by decide
```

</details>

### [浙江省失业保险条例](https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1)

索引公布日 2022-07-29，施行日 2022-08-01。

> 第九条　失业保险基金用于下列支出：
> （一）失业保险金；
> （二）领取失业保险金期间应当缴纳的职工基本医疗保险费；
> （三）领取失业保险金期间死亡的失业人员的丧葬补助金和由其供养的配偶、直系亲属的抚恤金；
> （四）职业培训、职业介绍等促进再就业的补贴；
> （五）国家规定可以开支的其他费用。
> 用于前款第四项促进再就业补贴的经费不超过当年筹集的失业保险基金总额的百分之二十，具体使用办法由省人民政府规定。

[第 9 条 · 促进再就业补贴支出 · 查看 Lean 形式化](浙江省失业保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 促进再就业补贴支出。用同一金额单位核对补贴经费与当年筹集基金总额的百分之二十上限。 -/
def reemploymentSpendingWithinCap (spending annualReceipts : Nat) : Prop :=
  spending * 5 ≤ annualReceipts

theorem reemployment_spending_aggregate_within_cap (first second firstReceipts secondReceipts : Nat)
    (hFirst : reemploymentSpendingWithinCap first firstReceipts)
    (hSecond : reemploymentSpendingWithinCap second secondReceipts) :
    reemploymentSpendingWithinCap (first + second) (firstReceipts + secondReceipts) := by
  unfold reemploymentSpendingWithinCap at *
  omega

example : reemploymentSpendingWithinCap 20 100 := by
  unfold reemploymentSpendingWithinCap
  decide

example : ¬ reemploymentSpendingWithinCap 21 100 := by
  unfold reemploymentSpendingWithinCap
  decide
```

</details>

> 第十七条　失业保险费应当以货币形式全额缴纳，非因不可抗力等法定事由不得缓缴、减免，不得以实物或者其他形式抵缴。

[第 17 条 · 失业保险费缴纳 · 查看 Lean 形式化](浙江省失业保险条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失业保险费缴纳。区分货币全额缴纳与具备法定事由时的缓缴或减免，实物和其他形式均不得抵缴。 -/
inductive InsurancePaymentMode where
  | fullMoney
  | deferral
  | reduction
  | inKindOffset
  | otherOffset

def paymentModePermitted (mode : InsurancePaymentMode) (statutoryReason : Bool) : Bool :=
  match mode with
  | .fullMoney => true
  | .deferral | .reduction => statutoryReason
  | .inKindOffset | .otherOffset => false

theorem insurance_offset_disallowed (statutoryReason : Bool) :
    paymentModePermitted .inKindOffset statutoryReason = false ∧
      paymentModePermitted .otherOffset statutoryReason = false :=
  ⟨rfl, rfl⟩

example : paymentModePermitted .deferral true = true := rfl
example : paymentModePermitted .reduction false = false := rfl
```

</details>

### [浙江省妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485)

索引公布日 2026-07-31，施行日 2026-09-01。

> 第七条　本省建立健全法规政策性别平等评估机制。制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件时，应当听取妇女联合会等妇女组织的意见，充分考虑妇女的特殊权益，必要时开展男女平等评估。
> 本省建立健全妇女发展状况统计调查制度，完善性别统计监测指标体系，定期开展妇女发展状况和权益保障统计调查、分析，发布有关信息，加强结果运用。

[第 7 条 · 涉及妇女权益的法规政策制修订 · 查看 Lean 形式化](浙江省妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及妇女权益的法规政策制修订。制修订所列规范性文件且涉及妇女权益时应征求意见和考虑特殊权益，必要时还应评估。 -/
def genderReviewRequirementsMet
    (draftsOrAmends listedInstrument affectsWomen assessmentNecessary
      heardWomenOrganizations consideredSpecialRights assessed : Bool) : Bool :=
  !(draftsOrAmends && listedInstrument && affectsWomen) ||
    (heardWomenOrganizations && consideredSpecialRights && (!assessmentNecessary || assessed))

theorem missingNecessaryAssessmentFails :
    genderReviewRequirementsMet true true true true true true false = false := by decide

example : genderReviewRequirementsMet true true true false true true false = true := by decide
example : genderReviewRequirementsMet true true true false false true false = false := by decide
```

</details>

> 第十一条　村（居）民委员会中应当有妇女成员。村（居）民代表会议组成人员中妇女代表应当不少于三分之一。
> 农村集体经济组织成员代表大会中应当有适当数量的妇女代表。
> 村（居）民委员会、农村集体经济组织应当组织妇女参与制定或者修改村规民约、居民公约、农村集体经济组织章程以及涉及妇女权益事项的议事协商活动。

[第 11 条 · 村（居）民委员会及代表会议组成 · 查看 Lean 形式化](浙江省妇女权益保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民委员会及代表会议组成。委员会至少有一名妇女成员，代表会议妇女代表数的三倍至少等于组成人员数。 -/
def compositionRequirementsMet (committeeWomen assemblyWomen assemblyTotal : Nat) : Prop :=
  0 < committeeWomen ∧ assemblyTotal ≤ 3 * assemblyWomen

theorem exactThirdMeetsCompositionRequirements (women : Nat) :
    compositionRequirementsMet 1 women (3 * women) :=
  ⟨by decide, Nat.le_refl _⟩

example : compositionRequirementsMet 1 4 11 := by
  unfold compositionRequirementsMet
  decide
example : ¬ compositionRequirementsMet 1 3 10 := by
  unfold compositionRequirementsMet
  decide
example : ¬ compositionRequirementsMet 0 4 11 := by
  unfold compositionRequirementsMet
  decide
```

</details>

### [浙江省婚假规定](https://www.haishu.gov.cn/art/2024/10/10/art_1229100495_59001611.html)

2024年9月27日通过并公布，自公布之日起施行。

> 第三条　依法办理结婚登记的职工，享受婚假十三天。
> 国家法定休假日、休息日不计入婚假假期。

[第 3 条 · 第一、二款 · 查看 Lean 形式化](浙江省婚假规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条。假定职工在适用范围内、依法办理了结婚登记，享有完整婚假。
日期类别由实际日历和工作安排提供，休息日未必是周末。输入每天只列一次。 -/
structure Day where
  statutory : Bool
  rest : Bool

def counted (days : List Day) : Nat :=
  (days.filter fun d => !(d.statutory || d.rest)).length

def remaining (days : List Day) : Nat := 13 - counted days

theorem skipDay (d : Day) (ds : List Day) (h : d.statutory = true ∨ d.rest = true) :
    remaining (d :: ds) = remaining ds := by
  rcases h with h | h <;> simp [remaining, counted, h]

example : remaining [⟨true, true⟩, ⟨false, false⟩, ⟨false, true⟩] = 12 := by decide
```

</details>

> 第六条　职工经与用人单位协商，可以一次性休婚假，也可以分段休婚假。

[第 6 条 · 全条 · 查看 Lean 形式化](浙江省婚假规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条。假定已协商，两个时段日期互不重复，输入都属于所休婚假。
只计算剩余天数，下限为零。休假是否超额、是否按期以及过渡情形另行审查。 -/
theorem sameBalance (first second : List Day) :
    remaining (first ++ second) = remaining first - counted second := by
  simp only [remaining, counted, List.filter_append, List.length_append]
  omega

example : remaining (List.replicate 8 ⟨false, false⟩ ++ List.replicate 5 ⟨false, false⟩) = 0 := by
  decide
```

</details>

### [浙江省学前教育条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9)

索引公布日 2017-05-26，施行日 2017-09-01。

> 第二十一条　批准设立的非营利性民办幼儿园应当按照国家有关规定，向所在地民政部门或者机构编制管理部门申请登记。
> 批准设立的营利性民办幼儿园应当按照规定，向所在地工商行政管理部门申请登记。
> 登记管理机关对符合登记条件的民办幼儿园，依法核发登记证或者营业执照。

[第 21 条 · 已批准设立的民办幼儿园登记申请 · 查看 Lean 形式化](浙江省学前教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准设立的民办幼儿园登记申请。申请对象随营利性质变化，非营利性民办园有两类可申请登记机关。 -/
inductive RegistrationOffice where
  | civilAffairs | staffingAdministration | industryCommerce
  deriving DecidableEq

def MayApplyAt (approved privateKindergarten forProfit localOffice : Bool)
    (office : RegistrationOffice) : Prop :=
  approved = true ∧ privateKindergarten = true ∧ localOffice = true ∧
    (if forProfit then office = .industryCommerce
     else office = .civilAffairs ∨ office = .staffingAdministration)

theorem nonprofit_registration_options :
    MayApplyAt true true false true .civilAffairs ∧
      MayApplyAt true true false true .staffingAdministration := by
  unfold MayApplyAt
  decide

example : MayApplyAt true true true true .industryCommerce := by
  unfold MayApplyAt
  decide

example : ¬ MayApplyAt true true false true .industryCommerce := by
  unfold MayApplyAt
  decide
```

</details>

> 第五十七条　本条例所称提供普惠性学前教育服务的民办幼儿园，是指接受县级以上人民政府财政扶持，按照规定标准收费并向一定区域的居民提供普遍学前教育服务的民办幼儿园。

[第 57 条 · 提供普惠性学前教育服务的民办幼儿园定义 · 查看 Lean 形式化](浙江省学前教育条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提供普惠性学前教育服务的民办幼儿园定义。私立主体、县级以上政府财政扶持、按规定收费和区域内普遍供给同时具备。 -/
def InclusivePrivateKindergarten
    (privateKindergarten qualifyingPublicSupport standardFees regionalUniversalService : Bool) : Prop :=
  privateKindergarten = true ∧ qualifyingPublicSupport = true ∧
    standardFees = true ∧ regionalUniversalService = true

theorem no_public_support_excludes_inclusive_service (privateKindergarten standardFees regionalUniversalService : Bool) :
    ¬ InclusivePrivateKindergarten privateKindergarten false standardFees regionalUniversalService := by
  intro qualifying
  exact Bool.noConfusion qualifying.2.1

example : InclusivePrivateKindergarten true true true true := by
  unfold InclusivePrivateKindergarten
  decide

example : ¬ InclusivePrivateKindergarten true true true false := by
  unfold InclusivePrivateKindergarten
  decide
```

</details>

### [浙江省安全生产条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f)

索引公布日 2022-11-24，施行日 2023-03-01。

> 第十三条　生产经营单位主要负责人是本单位安全生产第一责任人，对本单位安全生产工作全面负责。
> 生产经营单位主要负责人应当履行《中华人民共和国安全生产法》和其他法律、法规规定的职责，每季度研究安全生产工作并组织全面检查，每年通过职工大会或者职工代表大会、信息公示栏等方式向从业人员通报安全生产工作情况。

[第 13 条 · 主要负责人的周期性履职 · 查看 Lean 形式化](浙江省安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要负责人的周期性履职。每季度研究并组织全面检查，每年向从业人员通报。仅建模本条列明的周期性职责。 -/
def periodicCompliance (studied inspected : Fin 4 → Bool) (reported : Bool) : Prop :=
  (∀ quarter, studied quarter = true ∧ inspected quarter = true) ∧ reported = true

theorem missingInspectionPreventsPeriodicCompliance (studied inspected : Fin 4 → Bool)
    (reported : Bool) (quarter : Fin 4) (missing : inspected quarter = false) :
    ¬ periodicCompliance studied inspected reported := by
  intro compliance
  have completed := (compliance.1 quarter).2
  rw [missing] at completed
  cases completed

example : periodicCompliance (fun _ => true) (fun _ => true) true :=
  ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩

example : ¬ periodicCompliance (fun _ => true) (fun _ => false) true :=
  missingInspectionPreventsPeriodicCompliance _ _ _ 0 rfl
```

</details>

> 第二十八条　小微企业园运营单位应当与园区内生产经营单位签订安全生产管理协议，明确各自的安全生产管理职责和应当采取的安全措施，并指定安全生产管理人员进行安全检查与协调。

[第 28 条 · 小微企业园运营单位的管理职责 · 查看 Lean 形式化](浙江省安全生产条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小微企业园运营单位的管理职责。建模签订协议、明确双方职责和应采取措施，以及指定管理人员负责检查和协调。 -/
def parkCompliance (agreement responsibilities measures assigned checks coordinates : Bool) : Bool :=
  agreement && responsibilities && measures && assigned && checks && coordinates

theorem missingCoordinationPreventsParkCompliance (agreement responsibilities measures assigned checks : Bool) :
    parkCompliance agreement responsibilities measures assigned checks false = false := by
  simp [parkCompliance]

example : parkCompliance true true true true true true = true := rfl

example : parkCompliance true true false true true true = false := rfl
```

</details>

### [浙江省宗教事务条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7)

索引公布日 2019-08-01，施行日 2019-11-01。

> 第九条　宗教院校应当按照审批核定的招生对象、范围、学制和规模进行招生。
> 宗教院校应当在招生前制定招生简章，经省宗教团体同意后，报省宗教事务部门备案。
> 宗教院校招生，应当由信仰宗教的公民自愿报名，经户籍所在地或者宗教教职资格认定备案地宗教团体推荐，通过考试，并征求省宗教事务部门意见后，择优录取。

[第 9 条 · 第三款的个人录取条件 · 查看 Lean 形式化](浙江省宗教事务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的个人录取条件。本人自愿报名、依法推荐、通过考试并征求省宗教事务部门意见后择优录取 -/
def admission (religiousCitizen volunteered domicileRecommendation qualificationRecommendation passed consulted selectedOnMerit : Bool) : Bool :=
  religiousCitizen && volunteered &&
  (domicileRecommendation || qualificationRecommendation) &&
  passed && consulted && selectedOnMerit

theorem recommendationFromEitherPlace (domicile qualification : Bool) :
    admission true true domicile qualification true true true = (domicile || qualification) := by
  simp [admission]

example : admission true true false true true true true = true := rfl
example : admission true true true false true false true = false := rfl
```

</details>

> 第二十七条　宗教活动场所和宗教建筑中属于文物保护单位、历史建筑的，应当按照有关规定划定其保护范围，并可以根据保护的实际需要在文物保护单位、历史建筑的周围划出一定的建设控制地带。在保护范围和建设控制地带的建设活动，应当遵守有关规定。
> 前款所列的宗教活动场所改作他用的，应当征求省宗教事务部门的意见，并经相关管理部门批准或者备案。

[第 27 条 · 第二款的特定宗教活动场所改作他用 · 查看 Lean 形式化](浙江省宗教事务条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的特定宗教活动场所改作他用。属于文物保护单位或历史建筑的宗教活动场所改作他用，须征求省宗教事务部门意见并经相关管理部门批准或备案 -/
def changeOfUseProcedure (provincialConsultation managementApproval managementFiling : Bool) : Bool :=
  provincialConsultation && (managementApproval || managementFiling)

theorem consultationAndDepartmentProcedure (approved filed : Bool) :
    changeOfUseProcedure true approved filed = (approved || filed) ∧
    changeOfUseProcedure false approved filed = false := by
  simp [changeOfUseProcedure]

example : changeOfUseProcedure true false true = true := rfl
example : changeOfUseProcedure false true false = false := rfl
```

</details>

### [浙江省实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第五条　人民防空经费由国家和社会共同负担。
> 县级以上人民政府负担的人民防空经费，列入同级财政预算，其增长水平应当与当地人民防空建设的需要和经济发展水平相适应。
> 社会负担的人民防空经费包括：
> （一）结合民用建筑修建战时可用于防空的地下室（以下简称防空地下室）的经费；
> （二）维护本单位人民防空工程的经费；
> （三）国家和省人民政府规定应当由社会负担的其他人民防空经费。

[第 5 条 · 第二款 · 查看 Lean 形式化](浙江省实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。县级以上人民政府负担的经费纳入同级财政预算，增长水平与当地建设需要和经济发展水平相适应。 -/
def MeetsGovernmentFundingRequirements
    (inSameLevelBudget fitsLocalNeeds fitsLocalEconomy : Prop) : Prop :=
  inSameLevelBudget ∧ fitsLocalNeeds ∧ fitsLocalEconomy

theorem budgetInclusionDoesNotReplaceEconomicFit (fitsLocalEconomy : Prop) :
    MeetsGovernmentFundingRequirements True True fitsLocalEconomy ↔ fitsLocalEconomy := by
  simp [MeetsGovernmentFundingRequirements]

example : MeetsGovernmentFundingRequirements True True True := by
  simp [MeetsGovernmentFundingRequirements]

example : ¬ MeetsGovernmentFundingRequirements True True False := by
  simp [MeetsGovernmentFundingRequirements]

example : ¬ MeetsGovernmentFundingRequirements False True True := by
  simp [MeetsGovernmentFundingRequirements]
```

</details>

> 第三十三条　侵占、挪用或者截留人民防空经费，尚未构成犯罪的，对直接负责的主管人员和其他直接责任人员，依法给予处分。有关经费应当依法追回。

[第 33 条 · 全条中的非犯罪经费违规情形 · 查看 Lean 形式化](浙江省实施《中华人民共和国人民防空法》办法.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条中的非犯罪经费违规情形。对侵占、挪用或者截留经费且尚未构成犯罪的情形，规定对直接责任人员依法处分，并依法追回有关经费。 -/
def NoncriminalFundingAbuse
    (appropriated diverted withheld constitutesCrime : Prop) : Prop :=
  (appropriated ∨ diverted ∨ withheld) ∧ ¬ constitutesCrime

def RequiredFundingResponses
    (appropriated diverted withheld constitutesCrime : Prop) : Prop × Prop :=
  let trigger := NoncriminalFundingAbuse appropriated diverted withheld constitutesCrime
  (trigger, trigger)

theorem noncriminalFundingAbuseTriggersBothResponses
    {appropriated diverted withheld constitutesCrime : Prop}
    (abuse : appropriated ∨ diverted ∨ withheld) (noncriminal : ¬ constitutesCrime) :
    (RequiredFundingResponses appropriated diverted withheld constitutesCrime).1 ∧
      (RequiredFundingResponses appropriated diverted withheld constitutesCrime).2 := by
  exact ⟨⟨abuse, noncriminal⟩, ⟨abuse, noncriminal⟩⟩

example : (RequiredFundingResponses False False True False).2 := by
  simp [RequiredFundingResponses, NoncriminalFundingAbuse]

example : ¬ (RequiredFundingResponses True False False True).1 := by
  simp [RequiredFundingResponses, NoncriminalFundingAbuse]
```

</details>

### [浙江省实施《中华人民共和国体育法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61)

索引公布日 2014-11-28。

> 第二十三条　学校对体育教师的待遇应当与其他学科教师同等对待，并保障其享受与工作特点相应的待遇。

[第 23 条 · 学校体育教师待遇 · 查看 Lean 形式化](浙江省实施《中华人民共和国体育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校体育教师待遇。学校同时承担同等待遇和保障与工作特点相应待遇两项义务。 -/
def schoolTeacherTreatment (equalTreatment jobSpecificTreatment : Bool) : Bool :=
  equalTreatment && jobSpecificTreatment

theorem equalTreatmentAloneInsufficient :
    schoolTeacherTreatment true false = false := rfl

example : schoolTeacherTreatment true true = true := by decide
example : schoolTeacherTreatment false true = false := by decide
```

</details>

> 第三十一条　体育竞赛实行公平、公正、有序竞争原则。
> 体育竞赛的组织者和运动员、教练员、裁判员应当遵守体育道德，不得弄虚作假、行贿受贿、营私舞弊。
> 在体育运动中禁止使用禁用的药物和方法。
> 体育行政部门应当加强对体育竞赛的监督管理。

[第 31 条 · 体育竞赛监督管理 · 查看 Lean 形式化](浙江省实施《中华人民共和国体育法》办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育竞赛监督管理。第四款由体育行政部门加强监督管理，第二款的竞赛行为义务另外由组织者、运动员、教练员和裁判员承担。 -/
inductive CompetitionRole where
  | sportsDepartment | organizer | athlete | coach | referee | other

def strengthensCompetitionOversight : CompetitionRole → Bool
  | .sportsDepartment => true
  | _ => false

def observesCompetitionEthics : CompetitionRole → Bool
  | .organizer | .athlete | .coach | .referee => true
  | _ => false

theorem competitionOrganizerAndDepartmentDuties :
    strengthensCompetitionOversight .sportsDepartment = true ∧
    observesCompetitionEthics .organizer = true := ⟨rfl, rfl⟩

example : observesCompetitionEthics .coach = true := by decide
example : strengthensCompetitionOversight .referee = false := by decide
```

</details>

### [浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4)

索引公布日 2016-05-27。

> 第十五条　县级以上的地方各级人民代表大会代表在本级人民代表大会会议期间，有权依法提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。
> 县级以上的地方各级人民代表大会代表，根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。

[第 15 条 · 县级以上地方人大代表参与特定问题调查委员会 · 查看 Lean 形式化](浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上地方人大代表参与特定问题调查委员会。分别判断会议期间依法提议组织调查委员会的权利，以及根据本级人大或其常委会决定参加委员会的依据。 -/
def article15MayPropose (countyOrAbove inOwnSession lawfulProposal : Bool) : Bool :=
  countyOrAbove && inOwnSession && lawfulProposal

def article15MayParticipate (countyOrAbove ownCongressDecided ownStandingCommitteeDecided : Bool) : Bool :=
  countyOrAbove && (ownCongressDecided || ownStandingCommitteeDecided)

theorem article15_standing_committee_decision_outside_session :
    article15MayPropose true false true = false ∧
    article15MayParticipate true false true = true := by decide

example : article15MayPropose true true true = true := by decide
example : article15MayParticipate false false true = false := by decide
```

</details>

> 第三十条　对同时担任县级以上两级或者两级以上人民代表大会代表，实行逮捕、刑事审判或者采取法律规定的其他限制人身自由的措施，执行机关应当同时依法报经各该级人民代表大会主席团或者人民代表大会常务委员会许可。

[第 30 条 · 同时担任两个以上县级以上层级代表的人员 · 查看 Lean 形式化](浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同时担任两个以上县级以上层级代表的人员。覆盖逮捕、刑事审判及法律规定的其他限制人身自由措施。以各该级均已由主席团或常委会依法许可记录许可是否齐备。 -/
inductive Article30Measure where
  | arrest | criminalTrial | otherStatutoryRestriction | outsideScope

def article30RequiresPermission (levels : Nat) (measure : Article30Measure) : Bool :=
  decide (2 ≤ levels) && (match measure with
    | .outsideScope => false
    | _ => true)

def article30PermissionsComplete (permissionsByLevel : List Bool) (measure : Article30Measure) : Bool :=
  !article30RequiresPermission permissionsByLevel.length measure || permissionsByLevel.all id

theorem article30_one_permission_is_insufficient :
    article30PermissionsComplete [true, false] .criminalTrial = false := by decide

example : article30PermissionsComplete [true, true, true] .arrest = true := by decide
example : article30RequiresPermission 1 .otherStatutoryRestriction = false := by decide
```

</details>

### [浙江省实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第十三条　农业技术推广机构的专业科技人员，应具有中等以上有关专业学历，或者经县级以上人民政府农业技术推广部门专业考核达到相应的专业技术水平。

[第 13 条 · 农业技术推广机构专业科技人员的资格条件 · 查看 Lean 形式化](浙江省实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业技术推广机构专业科技人员的资格条件。具有中等以上有关专业学历，或经县级以上主管部门考核达到相应水平。 -/
def qualificationMet (relevantEducation competentDepartment assessmentPassed : Bool) : Bool :=
  relevantEducation || (competentDepartment && assessmentPassed)

theorem assessment_route_requires_both_conditions (department passed : Bool) :
    qualificationMet false department passed = true ↔ department = true ∧ passed = true := by
  cases department <;> cases passed <;> decide

example : qualificationMet false true true = true := by decide
example : qualificationMet false false true = false := by decide
```

</details>

> 第二十四条　农业技术推广机构向农业劳动者推广农业技术，除本条第二款的规定外，实行无偿服务。
> 农业技术推广机构、农业科研单位、有关院校以及科技人员，以技术转让、技术服务和技术承包等形式提供农业技术的，可以实行有偿服务，其合法收入受法律保护。进行农业技术转让、技术服务和技术承包，当事人各方应当订立合同，约定各自权利和义务。

[第 24 条 · 向农业劳动者推广农业技术的收费例外及合同义务 · 查看 Lean 形式化](浙江省实施《中华人民共和国农业技术推广法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向农业劳动者推广农业技术的收费例外及合同义务。农业技术推广机构向农业劳动者推广农业技术原则上无偿。第二款适格主体以技术转让、服务、承包等形式提供技术可收费，进行条文明列三种活动时应当订立合同。 -/
inductive ServiceForm where
  | transfer | service | contracting | otherQualifying | generalPromotion

def paidServicePermitted (eligibleProvider : Bool) (form : ServiceForm) : Bool :=
  eligibleProvider && (match form with
    | .generalPromotion => false
    | _ => true)

def contractRequired (form : ServiceForm) : Bool :=
  match form with
  | .transfer | .service | .contracting => true
  | _ => false

theorem qualified_transfer_allows_payment_and_requires_contract :
    paidServicePermitted true .transfer = true ∧ contractRequired .transfer = true := by
  decide

example : paidServicePermitted true .contracting = true := by decide
example : paidServicePermitted true .generalPromotion = false := by decide
```

</details>

### [浙江省实施《中华人民共和国农村土地承包法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500)

索引公布日 2009-12-30。

> 第十五条　承包期内，妇女结婚，在新居住地无承包地的，发包方不得收回其原承包地；妇女离婚或者丧偶，仍在原居住地生活或者不在原居住地生活但在新居住地无承包地的，发包方不得收回其原承包地。
> 因结婚男方到女方家落户的，适用前款规定。

[第 15 条 · 承包期内原承包地收回限制 · 查看 Lean 形式化](浙江省实施《中华人民共和国农村土地承包法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承包期内原承包地收回限制。婚姻变动后，依据变动类型、居住地和新居住地的承包地状况确定保护。 -/
def maritalRecoveryBarred (inTerm marriage divorceOrWidowhood
    staysInOriginalResidence hasLandInNewResidence : Bool) : Bool :=
  inTerm && ((marriage && !hasLandInNewResidence) ||
    (divorceOrWidowhood && (staysInOriginalResidence || !hasLandInNewResidence)))

theorem originalResidencePreservesContract (hasLandInNewResidence : Bool) :
    maritalRecoveryBarred true false true true hasLandInNewResidence = true := by
  cases hasLandInNewResidence <;> decide

example : maritalRecoveryBarred true true false false false = true := by decide
example : maritalRecoveryBarred true false true false true = false := by decide
example : maritalRecoveryBarred false true false false false = false := by decide
```

</details>

> 第四十五条　农村土地承包纠纷仲裁委员会对受理的生产季节性强且权利义务关系明确的土地承包纠纷，经当事人申请，可以先行裁定采取必要措施，保证农业生产正常进行。

[第 45 条 · 土地承包纠纷仲裁中的先行措施 · 查看 Lean 形式化](浙江省实施《中华人民共和国农村土地承包法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地承包纠纷仲裁中的先行措施。以已受理、生产季节性强、权利义务关系明确及当事人申请为条件。 -/
def eligibleForPriorMeasures (accepted seasonal clearRights requested : Bool) : Bool :=
  accepted && seasonal && clearRights && requested

theorem priorMeasuresRequireClarityAndRequest (accepted seasonal clearRights requested : Bool)
    (eligible : eligibleForPriorMeasures accepted seasonal clearRights requested = true) :
    clearRights = true ∧ requested = true := by
  cases accepted <;> cases seasonal <;> cases clearRights <;> cases requested <;>
    simp_all [eligibleForPriorMeasures]

example : eligibleForPriorMeasures true true true true = true := by decide
example : eligibleForPriorMeasures true true true false = false := by decide
```

</details>

### [浙江省实施《中华人民共和国反电信网络诈骗法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1)

索引公布日 2025-09-26，施行日 2025-12-01。

> 第七条　“96110”为反电信网络诈骗专用号码，用于电信网络诈骗行为的举报和反电信网络诈骗的宣传防范、预警劝阻以及处置措施的申诉处理等工作。
> 公安机关应当会同有关部门建立和完善“96110”运行机制，加强工作人员业务培训和管理，规范工作流程，提高举报、申诉等事项的处理能力。

[第 7 条 · 第二款中的申诉事项管理 · 查看 Lean 形式化](浙江省实施《中华人民共和国反电信网络诈骗法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款中的申诉事项管理。以合取表示会同有关部门建立完善运行机制、加强工作人员业务培训和管理、规范工作流程以及提高申诉事项处理能力。 -/
def appealAdministration (jointMechanism staffTraining staffManagement regularWorkflow appealCapacity : Bool) : Bool :=
  jointMechanism && staffTraining && staffManagement && regularWorkflow && appealCapacity

theorem appealAdministrationRequiresRegularWorkflow
    (jointMechanism staffTraining staffManagement regularWorkflow appealCapacity : Bool)
    (h : appealAdministration jointMechanism staffTraining staffManagement regularWorkflow appealCapacity = true) :
    regularWorkflow = true := by
  cases regularWorkflow <;> simp_all [appealAdministration]

example : appealAdministration true true true true true = true := by decide
example : appealAdministration true true false true true = false := by decide
```

</details>

> 第二十九条　个人信息处理者应当依照《中华人民共和国个人信息保护法》《中华人民共和国反电信网络诈骗法》等法律、法规规定，根据合法、正当、必要和诚信的原则处理个人信息，采取必要措施保障所处理个人信息的安全，防范个人信息被非法公开、提供或者买卖。
> 公安机关办理电信网络诈骗案件，应当同时查证犯罪所利用的个人信息来源，依法追究相关人员和单位责任。

[第 29 条 · 第一款中的个人信息处理原则 · 查看 Lean 形式化](浙江省实施《中华人民共和国反电信网络诈骗法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中的个人信息处理原则。将合法、正当、必要和诚信四项处理原则表示为累积要求。 -/
def processingPrinciples (lawful proper necessary goodFaith : Bool) : Bool :=
  lawful && proper && necessary && goodFaith

theorem processingPrinciplesRequireNecessity (lawful proper necessary goodFaith : Bool)
    (h : processingPrinciples lawful proper necessary goodFaith = true) :
    necessary = true := by
  cases necessary <;> simp_all [processingPrinciples]

example : processingPrinciples true true true true = true := by decide
example : processingPrinciples true true false true = false := by decide
```

</details>

### [浙江省实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de)

索引公布日 2023-09-28，施行日 2023-10-01。

> 第十条　基层工会委员会每届任期三年或者五年。各级地方总工会委员会和产业工会委员会每届任期五年。
> 基层工会委员会任期届满应当按期换届。遇有特殊情况的，经上一级工会批准可以提前或者延期换届，延期时间一般不超过半年。
> 基层工会委员会每年至少组织召开一次会员大会或者会员代表大会，讨论决定工会工作的重大事项。
> 经三分之一以上的工会会员提议，可以临时召开会员大会或者会员代表大会。

[第 10 条 · 基层工会临时召开会员大会或会员代表大会 · 查看 Lean 形式化](浙江省实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层工会临时召开会员大会或会员代表大会。以提议人数乘三比较会员总人数，包含正好三分之一的情形。模型限于人数大于零的基层工会。 -/
def mayCallTemporaryMeeting (members proposers : Nat) : Prop :=
  0 < members ∧ proposers ≤ members ∧ members ≤ 3 * proposers

theorem temporaryMeetingAtOneThird (n : Nat) (positive : 0 < n) :
    mayCallTemporaryMeeting (3 * n) n := by
  unfold mayCallTemporaryMeeting
  omega

example : mayCallTemporaryMeeting 12 4 := by
  unfold mayCallTemporaryMeeting
  decide

example : ¬ mayCallTemporaryMeeting 13 4 := by
  unfold mayCallTemporaryMeeting
  decide
```

</details>

> 第三十八条　建立工会组织的用人单位，应当按照每月全部职工工资总额的百分之二向工会拨缴当月的经费。未按规定拨缴或者逾期拨缴工会经费的，按日加收拖欠金额千分之五滞纳金。
> 各级工会应当按规定的比例向上级工会上缴经费。
> 企业、事业单位、社会组织拨缴的工会经费按照规定在税前列支。
> 用人单位按月拨缴的工会经费可以由税务机关代收。

[第 38 条 · 已建立工会的用人单位月度经费和拖欠滞纳金 · 查看 Lean 形式化](浙江省实施《中华人民共和国工会法》办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建立工会的用人单位月度经费和拖欠滞纳金。月经费按全部职工工资总额的百分之二计取。对拖欠金额恒定的期间，滞纳金按日以千分之五计取。结果用原金额单位的千分之一表示，以精确计算条文费率。 -/
def unionContributionInThousandths (wages : Nat) : Nat :=
  wages * 20

def unionLateChargeInThousandths (arrears days : Nat) : Nat :=
  arrears * days * 5

theorem tenDaysLateCharge (arrears : Nat) :
    unionLateChargeInThousandths arrears 10 = arrears * 50 := by
  unfold unionLateChargeInThousandths
  rw [Nat.mul_assoc]

example : unionContributionInThousandths 25000 = 500000 := by decide
example : unionContributionInThousandths 25000 ≠ 501000 := by decide
example : unionLateChargeInThousandths 2000 3 = 30000 := by decide
```

</details>

### [浙江省实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第二条　本办法所称的归侨和侨眷，依照《中华人民共和国归侨侨眷权益保护法》第二条规定的范围确定。
> 与华侨、归侨有五年以上扶养关系的其他亲属，在申请认定侨眷身份时仍保持扶养关系的，应当认定其侨眷身份。
> 侨眷身份不因华侨、归侨死亡而丧失。因与华侨、归侨以及华侨、归侨子女有婚姻关系或者与华侨、归侨有扶养关系而取得侨眷身份的，在婚姻关系或者扶养关系依法解除后，其侨眷身份自行丧失。

[第 2 条 · 第二款其他亲属侨眷身份认定 · 查看 Lean 形式化](浙江省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款其他亲属侨眷身份认定。与华侨或归侨有至少五年扶养关系且申请时仍保持关系，触发认定要求。 -/
def supportRecognitionRequired (otherRelativeOfOverseasOrReturnedChinese : Bool)
    (yearsOfSupport : Nat) (stillSupportedAtApplication : Bool) : Bool :=
  otherRelativeOfOverseasOrReturnedChinese && decide (5 ≤ yearsOfSupport) &&
    stillSupportedAtApplication

theorem ended_support_blocks_recognition (relative : Bool) (years : Nat) :
    supportRecognitionRequired relative years false = false := by
  simp [supportRecognitionRequired]

example : supportRecognitionRequired true 5 true = true := by decide
example : supportRecognitionRequired true 4 true = false := by decide
example : supportRecognitionRequired true 8 false = false := by decide
```

</details>

> 第十九条　华侨子女在国内监护人所在地就读幼儿园、中小学的，应当视同就读地居民子女办理就学手续，收费按照国家和省有关规定执行。
> 对来本省就学的已加入外国国籍的华侨子女，公安机关在给予出入境签证、签发居留证件时，应当视其就学期限延长签证及居留时间。

[第 19 条 · 第一款视同就读地居民子女办理就学手续 · 查看 Lean 形式化](浙江省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款视同就读地居民子女办理就学手续。要求属于华侨子女、在国内监护人所在地就读，并且就读阶段为幼儿园、小学或中学。 -/
inductive EnrollmentStage where
  | kindergarten | primary | secondary | university

def equalEnrollmentProceduresRequired (childOfOverseasChinese
    atDomesticGuardiansLocality : Bool) (stage : EnrollmentStage) : Bool :=
  childOfOverseasChinese && atDomesticGuardiansLocality &&
    (match stage with
     | .kindergarten | .primary | .secondary => true
     | .university => false)

theorem university_outside_equal_enrollment_rule (child atGuardiansLocality : Bool) :
    equalEnrollmentProceduresRequired child atGuardiansLocality .university = false := by
  simp [equalEnrollmentProceduresRequired]

example : equalEnrollmentProceduresRequired true true .secondary = true := by decide
example : equalEnrollmentProceduresRequired true false .primary = false := by decide
```

</details>

### [浙江省实施《中华人民共和国慈善法》办法](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第三十条　县级以上人民政府民政、财政、税务等部门在办理慈善组织登记和认定、公开募捐资格审批、公开募捐方案备案、变更捐赠财产用途备案、慈善信托备案、税费优惠等事项时，应当减少办理环节，整合办理材料，缩短办理时限，优化办理流程，实行网上办理，提高办理效率。

[第 30 条 · 列举事项的办理流程要求 · 查看 Lean 形式化](浙江省实施《中华人民共和国慈善法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举事项的办理流程要求。县级以上政府有关部门办理列举的慈善事项时，流程优化包括网上办理。 -/
def processCompliant (fewerSteps consolidatedMaterials shorterTimes optimizedFlow online higherEfficiency : Bool) : Prop :=
  fewerSteps = true ∧ consolidatedMaterials = true ∧ shorterTimes = true ∧
  optimizedFlow = true ∧ online = true ∧ higherEfficiency = true

theorem onlineRequiredForProcessCompliance
    (steps materials times flow online efficiency : Bool)
    (h : processCompliant steps materials times flow online efficiency) : online = true :=
  h.2.2.2.2.1

example : processCompliant true true true true true true := by unfold processCompliant; decide
example : ¬ processCompliant true true true true false true := by unfold processCompliant; decide
```

</details>

> 第三十六条　违反本办法第十条第三款规定，慈善组织采购物资、服务明显高于市场价格，造成慈善财产损失的，由县级以上人民政府民政部门按照慈善法第一百一十条、第一百一十二条规定予以处罚。
> 违反本办法规定的其他行为，按照慈善法和其他有关法律、法规的规定追究法律责任。

[第 36 条 · 第一款对慈善组织高价采购造成损失的处罚情形 · 查看 Lean 形式化](浙江省实施《中华人民共和国慈善法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款对慈善组织高价采购造成损失的处罚情形。将违反第十条第三款、采购明显高于市场价格和造成慈善财产损失作为三项事实输入。 -/
def specificPenaltyTriggered (violatesArticleTen aboveMarket charitableLoss : Bool) : Prop :=
  violatesArticleTen = true ∧ aboveMarket = true ∧ charitableLoss = true

theorem noLossPrecludesSpecificPenalty (violation overpriced : Bool) :
    ¬ specificPenaltyTriggered violation overpriced false := by
  intro h
  cases h.2.2

example : specificPenaltyTriggered true true true := by unfold specificPenaltyTriggered; decide
example : ¬ specificPenaltyTriggered true false true := by unfold specificPenaltyTriggered; decide
```

</details>

### [浙江省实施《中华人民共和国教师法》办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第十二条　任教满三十年并在教育教学岗位退休的中小学教师，可以享受百分之一百的退休金待遇。

[第 12 条 · 中小学教师的退休金待遇 · 查看 Lean 形式化](浙江省实施《中华人民共和国教师法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学教师的退休金待遇。任教满三十年并在教育教学岗位退休时，符合百分之一百退休金待遇的资格。 -/
def fullTeacherPension (schoolTeacher teachingPostAtRetirement : Bool)
    (years : Nat) : Bool :=
  schoolTeacher && teachingPostAtRetirement && decide (30 ≤ years)

theorem fullTeacherPensionYears (years : Nat) :
    fullTeacherPension true true years = decide (30 ≤ years) := by
  rfl

example : fullTeacherPension true true 30 = true := by decide
example : fullTeacherPension true true 29 = false := by decide
example : fullTeacherPension true false 35 = false := by decide
```

</details>

> 第十五条　任教满三十年的教师可以获得省教育主管部门统一颁发的荣誉证书。持荣誉证书的教师可以免费进入本省境内政府举办的公园、图书馆、博物馆、科技馆、艺术馆。

[第 15 条 · 教师荣誉证书与免费入馆 · 查看 Lean 形式化](浙江省实施《中华人民共和国教师法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师荣誉证书与免费入馆。任教满三十年的教师可获颁荣誉证书。持证教师可免费进入本省境内政府举办的所列场所。 -/
inductive TeacherVenue where
  | park | library | museum | scienceMuseum | artMuseum | other

def teacherHonorEligible (years : Nat) : Bool := decide (30 ≤ years)

def teacherVenueCovered : TeacherVenue → Bool
  | .park | .library | .museum | .scienceMuseum | .artMuseum => true
  | .other => false

def teacherVenueFree (hasCertificate inProvince governmentRun : Bool)
    (venue : TeacherVenue) : Bool :=
  hasCertificate && inProvince && governmentRun && teacherVenueCovered venue

theorem honoredTeacherLocalPublicMuseum (inProvince governmentRun : Bool) :
    teacherVenueFree true inProvince governmentRun .museum =
      (inProvince && governmentRun) := by
  cases inProvince <;> cases governmentRun <;> rfl

example : teacherHonorEligible 30 = true := by decide
example : teacherHonorEligible 29 = false := by decide
example : teacherVenueFree true true true .library = true := by decide
example : teacherVenueFree true true false .library = false := by decide
```

</details>

### [浙江省实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821)

索引公布日 2020-07-31，施行日 2020-07-31。

> 第十六条　村民会议向村民代表会议授权，可以通过召开村民会议或者村民书面表决形式进行，也可以在村民会议通过的村民自治章程中明确。授权应当明确授权事项、授权期限。

[第 16 条 · 村民会议向村民代表会议授权 · 查看 Lean 形式化](浙江省实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民会议向村民代表会议授权。采用三种法定形式之一，并明确事项和期限 -/
inductive AuthorizationForm where
  | villageMeeting | writtenBallot | approvedAutonomyCharter | other

def delegationConforms (form : AuthorizationForm) (matterSpecified termSpecified : Bool) : Bool :=
  match form with
  | .villageMeeting | .writtenBallot | .approvedAutonomyCharter =>
      matterSpecified && termSpecified
  | .other => false

theorem delegationRequiresSpecifiedTerm (form : AuthorizationForm)
    (matterSpecified termSpecified : Bool)
    (h : delegationConforms form matterSpecified termSpecified = true) :
    termSpecified = true := by
  cases form <;> cases termSpecified <;> cases matterSpecified <;>
    simp_all [delegationConforms]

example : delegationConforms .writtenBallot true true = true := by decide
example : delegationConforms .approvedAutonomyCharter true false = false := by decide
example : delegationConforms .other true true = false := by decide
```

</details>

> 第三十三条　村民委员会成员、村务监督委员会成员以及由村民或者村集体承担误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责情况的民主评议。民主评议每年至少进行一次。民主评议结果应当当场公布。
> 村民委员会成员、村务监督委员会成员连续两次被评议为不称职的，其职务自行终止。

[第 33 条 · 民主评议与职务自行终止 · 查看 Lean 形式化](浙江省实施《中华人民共和国村民委员会组织法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民主评议与职务自行终止。村民委员会或村务监督委员会成员连续两次被评议为不称职，职务自行终止 -/
inductive ReviewRole where
  | villageCommitteeMember | supervisoryCommitteeMember | hiredStaff

def officeTerminates (role : ReviewRole) (previousIncompetent latestIncompetent : Bool) : Bool :=
  match role with
  | .villageCommitteeMember | .supervisoryCommitteeMember =>
      previousIncompetent && latestIncompetent
  | .hiredStaff => false

theorem supervisoryMemberLosesOfficeAfterTwoConsecutiveRatings
    (previousIncompetent latestIncompetent : Bool)
    (hp : previousIncompetent = true) (hl : latestIncompetent = true) :
    officeTerminates .supervisoryCommitteeMember previousIncompetent latestIncompetent = true := by
  simp [officeTerminates, hp, hl]

example : officeTerminates .villageCommitteeMember true true = true := by decide
example : officeTerminates .supervisoryCommitteeMember false true = false := by decide
example : officeTerminates .hiredStaff true true = false := by decide
```

</details>

### [浙江省实施《中华人民共和国消费者权益保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd)

索引公布日 2017-03-31，施行日 2017-05-01。

> 第二十九条　按照三包规定由经营者负责修理、更换、退货的商品，经营者应当上门服务或者承担消费者运送商品支付的必要费用。对其中的大件商品，经营者要求消费者运送的，经营者应当承担运输费、误工费、差旅费等合理费用。
> 前款所称的大件商品目录以及运输费、误工费、差旅费的具体标准，由省工商行政管理部门会同其他有关部门制定。

[第 29 条 · 第一款后句 · 查看 Lean 形式化](浙江省实施《中华人民共和国消费者权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款后句。经营者负三包责任，商品属大件且经营者要求消费者运送时，应承担合理运送相关费用。 -/
def largeItemExpenseRule (operatorResponsible largeItem requiredDelivery : Bool) : Bool :=
  operatorResponsible && largeItem && requiredDelivery

theorem noRequiredDeliveryNoLargeItemExpenseRule (operatorResponsible largeItem : Bool) :
    largeItemExpenseRule operatorResponsible largeItem false = false := by
  cases operatorResponsible <;> cases largeItem <;> rfl

example : largeItemExpenseRule true true true = true := by decide
example : largeItemExpenseRule true false true = false := by decide
```

</details>

> 第三十条　经营者提供的机动车、计算机、电视机、电冰箱、空调器、洗衣机等耐用商品或者装饰装修等服务，消费者自接受商品或者服务之日起六个月内发现瑕疵，发生争议的，由经营者承担有关瑕疵的举证责任。其中属于国家和省规定的三包商品的，在三包有效期限内由经营者承担有关三包责任的举证责任。
> 消费者提供的经营者维修过程的录音录像或者照片，以及经营者提供的维修单据，可以作为确定修理次数的证据。

[第 30 条 · 第一款首句 · 查看 Lean 形式化](浙江省实施《中华人民共和国消费者权益保护法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款首句。耐用商品或装饰装修等服务自接受之日起六个月内发现瑕疵且发生争议，经营者对瑕疵承担举证责任。 -/
def defectProofBurden (covered disputed : Bool) (elapsedMonths : Nat) : Bool :=
  covered && disputed && decide (elapsedMonths ≤ 6)

theorem defectDisputeWithinSixMonthsTriggersBurden (elapsedMonths : Nat)
    (withinDeadline : elapsedMonths ≤ 6) :
    defectProofBurden true true elapsedMonths = true := by
  simp [defectProofBurden, withinDeadline]

example : defectProofBurden true true 6 = true := by decide
example : defectProofBurden true true 7 = false := by decide
example : defectProofBurden true false 6 = false := by decide
```

</details>

### [浙江省实施《中华人民共和国献血法》办法](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第十七条　血站应当定期向社会公开固定献血屋、流动献血车的服务时间、采血地址和联系方式，血液采集和使用、血液库存预警信息，献血工作经费的使用情况。
> 财政、审计部门应当对献血工作有关资金的使用和管理情况进行监督。

[第 17 条 · 第二款资金监督 · 查看 Lean 形式化](浙江省实施《中华人民共和国献血法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款资金监督。财政、审计部门对献血工作有关资金的使用和管理实施监督。 -/
def fundingOversightComplete
    (financeUse financeManagement auditUse auditManagement : Bool) : Bool :=
  financeUse && financeManagement && auditUse && auditManagement

theorem spendingOnlyIsInsufficient (financeUse auditUse : Bool) :
    fundingOversightComplete financeUse false auditUse false = false := by
  cases financeUse <;> cases auditUse <;> decide

example : fundingOversightComplete true true true true = true := by decide
example : fundingOversightComplete true true true false = false := by decide
```

</details>

> 第二十五条　县级以上人民政府、红十字会应当按照国家和省有关规定，对积极献血或者在献血工作中作出显著成绩的单位和个人给予表彰、奖励。
> 本省累计献血量达到国家无偿献血奉献奖标准或在本省申报并已荣获国家无偿献血奉献奖的献血者，凭相关证件可以免费游览政府投资主办的公园、旅游风景区等场所，到非营利性医疗机构就诊免交门诊诊查费，免费乘坐城市公共交通工具。
> 县级以上人民政府可以根据本地实际，制定本行政区域关爱献血者的具体措施。

[第 25 条 · 第二款免费乘坐城市公共交通工具 · 查看 Lean 形式化](浙江省实施《中华人民共和国献血法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款免费乘坐城市公共交通工具。献血者持相关证件，且本省累计献血量达到国家无偿献血奉献奖标准，或者在本省申报且已获该奖，可免费乘坐城市公共交通工具。 -/
def freeUrbanTransit
    (credential localVolumeMeetsStandard appliedInProvince receivedAward : Bool) : Bool :=
  credential && (localVolumeMeetsStandard || (appliedInProvince && receivedAward))

theorem freeTransitRequiresCredential (localVolumeMeetsStandard appliedInProvince receivedAward : Bool) :
    freeUrbanTransit false localVolumeMeetsStandard appliedInProvince receivedAward = false := by
  rfl

example : freeUrbanTransit true true false false = true := by decide
example : freeUrbanTransit true false true true = true := by decide
example : freeUrbanTransit true false false true = false := by decide
```

</details>

### [浙江省实施《中华人民共和国矿山安全法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9)

索引公布日 2004-07-30。

> 第三十一条　矿山企业按以下比例从上年度矿产品销售额中提取安全技术措施专项费用：
> （一）煤矿企业不低于百分之二点五；
> （二）其他矿山企业不低于百分之一点五。
> 安全技术措施专项费用全部用于改善矿山安全生产条件、矿山安全的宣传教育和奖励，不得挪作他用。

[第 31 条 · 矿山企业专项费用提取比例 · 查看 Lean 形式化](浙江省实施《中华人民共和国矿山安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿山企业专项费用提取比例。以千分数表示提取比例，只核对煤矿和其他矿山各自的最低标准。 -/
def fundRateSufficient (coalMine : Bool) (perMille : Nat) : Prop :=
  (if coalMine then 25 else 15) ≤ perMille

theorem between_thresholds_only_other_mines (rate : Nat)
    (minimum : 15 ≤ rate) (belowCoal : rate < 25) :
    fundRateSufficient false rate ∧ ¬ fundRateSufficient true rate :=
  ⟨minimum, Nat.not_le_of_lt belowCoal⟩

example : fundRateSufficient true 25 := by unfold fundRateSufficient; decide
example : ¬ fundRateSufficient false 14 := by unfold fundRateSufficient; decide
```

</details>

> 第三十三条　矿山安全监督员应当从具有助理工程师以上职称，熟悉矿山安全技术知识，有能力从事矿山安全监督工作的矿山专业人员中选任。
> 矿山安全监督员由各级安全生产监督管理部门提名，省安全生产监督管理部门审核合格后任命，发给《矿山安全监督员证》，并报国务院安全生产监督管理部门备案。

[第 33 条 · 矿山安全监督员选任资格 · 查看 Lean 形式化](浙江省实施《中华人民共和国矿山安全法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿山安全监督员选任资格。核对矿山专业人员身份、职称、技术知识和监督工作能力。 -/
def supervisorEligible (miningProfessional titleSufficient knowsTechnology ableToSupervise : Bool) : Prop :=
  miningProfessional = true ∧ titleSufficient = true ∧
    knowsTechnology = true ∧ ableToSupervise = true

theorem eligible_supervisor_has_required_qualifications
    (professional title knowledge ability : Bool)
    (eligible : supervisorEligible professional title knowledge ability) :
    title = true ∧ knowledge = true ∧ ability = true :=
  eligible.2

example : supervisorEligible true true true true := by unfold supervisorEligible; decide
example : ¬ supervisorEligible true true false true := by unfold supervisorEligible; decide
```

</details>

### [浙江省实施《中华人民共和国老年人权益保障法》办法](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第二条　本办法所称老年人，是指具有本省户籍或者在本省行政区域内居住的六十周岁以上的公民。

[第 2 条 · 老年人的定义 · 查看 Lean 形式化](浙江省实施《中华人民共和国老年人权益保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老年人的定义。年满六十周岁的公民具有本省户籍或者在本省居住即符合定义。 -/
def qualifiesAsOlderPerson (age : Nat) (citizen localRegistration localResidence : Bool) : Bool :=
  decide (60 ≤ age) && citizen && (localRegistration || localResidence)

theorem residentAtSixty : qualifiesAsOlderPerson 60 true false true = true := by
  decide

example : qualifiesAsOlderPerson 75 true true false = true := by decide
example : qualifiesAsOlderPerson 59 true true true = false := by decide
example : qualifiesAsOlderPerson 70 false true true = false := by decide
```

</details>

> 第九条　赡养人应当在经济上供养老年人，保证老年人的基本生活需求，保证老年人的基本生活水平与赡养人家庭成员的平均基本生活水平相当。
> 对无经济收入或者收入低微、与赡养人分开居住的老年人，赡养人应当按期给付赡养费。

[第 9 条 · 按期给付赡养费 · 查看 Lean 形式化](浙江省实施《中华人民共和国老年人权益保障法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按期给付赡养费。老年人无经济收入或者收入低微且与赡养人分开居住时，赡养人应当按期给付。 -/
def periodicSupportDue (noIncome lowIncome livesApart : Bool) : Bool :=
  (noIncome || lowIncome) && livesApart

theorem lowIncomeApartRequiresPayment :
    periodicSupportDue false true true = true := by
  decide

example : periodicSupportDue true false true = true := by decide
example : periodicSupportDue true false false = false := by decide
example : periodicSupportDue false false true = false := by decide
```

</details>

### [浙江省实施《中华人民共和国节约能源法》办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第十四条　实行固定资产投资项目节能评估和审查制度。政府投资项目应当在报送可行性研究报告前通过节能审查；企业投资项目应当在开工建设前通过节能审查。但是，国家规定不单独进行节能审查的项目除外。

[第 14 条 · 固定资产投资项目节能审查 · 查看 Lean 形式化](浙江省实施《中华人民共和国节约能源法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定资产投资项目节能审查。国家规定不单独审查的项目除外；政府投资项目以报送可行性研究报告为节点，企业投资项目以开工建设为节点。 -/
def energyReviewCompliant (governmentInvestment exempt reachedSubmission reachedConstruction passedBeforeDeadline : Bool) : Bool :=
  exempt || !(if governmentInvestment then reachedSubmission else reachedConstruction) || passedBeforeDeadline

theorem governmentSubmissionRequiresReview (construction : Bool) :
    energyReviewCompliant true false true construction false = false := by
  cases construction <;> decide

example : energyReviewCompliant false false true false false = true := by decide
example : energyReviewCompliant false false false true false = false := by decide
example : energyReviewCompliant true true true false false = true := by decide
```

</details>

> 第四十四条　对生产、使用列入国家节能技术、节能产品推广目录的技术和产品的，按照规定实行税收优惠等扶持政策。
> 除国家节能技术、节能产品推广目录外，省节能主管部门可以会同省有关部门制定并公布本省的节能技术、节能产品推广导向目录。
> 县级以上人民政府应当采用财政补贴等方式，支持生产、使用列入推广目录或者推广导向目录的节能技术和节能产品。

[第 44 条 · 节能技术和产品推广扶持 · 查看 Lean 形式化](浙江省实施《中华人民共和国节约能源法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节能技术和产品推广扶持。生产或者使用国家推广目录项目进入国家目录扶持范围；生产或者使用任一目录项目进入县级以上政府支持范围。 -/
def nationalCatalogSupport (produces uses listedNationally : Bool) : Bool :=
  (produces || uses) && listedNationally

def localCatalogSupport (produces uses listedNationally listedProvincially : Bool) : Bool :=
  (produces || uses) && (listedNationally || listedProvincially)

theorem provincialListingQualifiesForLocalSupport (produces uses : Bool)
    (active : (produces || uses) = true) :
    localCatalogSupport produces uses false true = true ∧
    nationalCatalogSupport produces uses false = false := by
  simp [localCatalogSupport, nationalCatalogSupport, active]

example : nationalCatalogSupport true false true = true := by decide
example : localCatalogSupport false false true true = false := by decide
```

</details>

### [浙江省实施《中华人民共和国道路交通安全法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa)

索引公布日 2014-11-28。

> 第十七条　机动车号牌号码实行随机选号的方式。
> 小型客车号牌号码可以采用公开竞价的方式实行有偿使用，公开竞价的号牌号码不得超过小型客车号牌号码总数的百分之二十。公开竞价的号牌号码应当公示，公开竞价所得价款全部用于建立道路交通事故社会救助基金。

[第 17 条 · 小型客车号牌公开竞价 · 查看 Lean 形式化](浙江省实施《中华人民共和国道路交通安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型客车号牌公开竞价。公开竞价数量以总数的百分之二十为上限，并须公示竞价号牌和将全部价款用于建立道路交通事故社会救助基金。 -/
def auctionCompliant (auctioned total : Nat) (published allProceedsToFund : Prop) : Prop :=
  5 * auctioned ≤ total ∧ published ∧ allProceedsToFund

theorem auctionInvalidAboveCap {auctioned total : Nat} {published allProceedsToFund : Prop}
    (over : total < 5 * auctioned) :
    ¬ auctionCompliant auctioned total published allProceedsToFund :=
  fun compliant => Nat.not_le_of_gt over compliant.1

example : auctionCompliant 2 10 True True := by
  unfold auctionCompliant
  decide

example : ¬ auctionCompliant 3 10 True True := by
  unfold auctionCompliant
  decide
```

</details>

> 第二十八条　持本省机动车驾驶证的驾驶人在道路交通安全违法行为或者交通事故处理完毕后，一个记分周期内累积记分未达满分的，可以申请参加驾驶证核发地公安机关交通管理部门组织的为期一日的道路交通安全法律、法规和相关知识教育。公安机关交通管理部门每次可以减少其累积记分二分，但一个记分周期内的安全教育减分不得超过四分。

[第 28 条 · 一个记分周期内安全教育减分 · 查看 Lean 形式化](浙江省实施《中华人民共和国道路交通安全法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一个记分周期内安全教育减分。对持本省驾驶证、违法或事故已处理完毕且未达满分的驾驶人，按每次减二分、同一周期累计最多减四分建模。 -/
def educationDeductionAllowed (localLicense processingComplete belowFullScore : Prop)
    (alreadyDeducted nextDeduction : Nat) : Prop :=
  localLicense ∧ processingComplete ∧ belowFullScore ∧
    nextDeduction = 2 ∧ alreadyDeducted + nextDeduction ≤ 4

theorem noFurtherEducationDeductionAtCap {localLicense processingComplete belowFullScore : Prop}
    (nextDeduction : Nat) :
    ¬ educationDeductionAllowed localLicense processingComplete belowFullScore 4 nextDeduction := by
  intro allowed
  have amount := allowed.2.2.2.1
  have cap := allowed.2.2.2.2
  omega

example : educationDeductionAllowed True True True 2 2 := by
  unfold educationDeductionAllowed
  decide

example : ¬ educationDeductionAllowed True True False 2 2 := by
  unfold educationDeductionAllowed
  decide
```

</details>

### [浙江省审计条例](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee)

索引公布日 2023-07-28，施行日 2023-09-01。

> 第十七条　审计机关根据工作需要，按照国家和省有关规定，可以聘请具有与审计事项相关专业知识的人员参加审计工作，并对利用受聘人员的工作成果所出具的审计报告负责。
> 前款规定的受聘人员应当接受审计机关的指导和监督，执行法律、法规和国家审计准则，遵守审计工作纪律，并按照规定与审计机关签订保密协议。

[第 17 条 · 审计机关聘请专业人员参加审计 · 查看 Lean 形式化](浙江省审计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计机关聘请专业人员参加审计。工作需要、符合国家和省有关规定且人员具有相关专业知识时，可以聘请；利用受聘人员成果出具报告的，由审计机关负责。 -/
def mayHireAuditSpecialist (needed followsRules relevantExpertise : Bool) : Bool :=
  needed && followsRules && relevantExpertise

def agencyResponsibleForReport (issuedReport usedHiredWork : Bool) : Bool :=
  issuedReport && usedHiredWork

theorem auditHireRequiresExpertise (needed rules : Bool) :
    mayHireAuditSpecialist needed rules false = false := by
  cases needed <;> cases rules <;> rfl

example : mayHireAuditSpecialist true true true = true := rfl
example : mayHireAuditSpecialist true false true = false := rfl
example : agencyResponsibleForReport true true = true := rfl
example : agencyResponsibleForReport true false = false := rfl
```

</details>

> 第二十六条　审计机关按照国家和省有关规定，可以对内部审计机构出具的相关审计报告或者社会审计机构出具的依法属于被审计单位的相关审计报告进行核查，并利用经核查的审计结果。

[第 26 条 · 审计机关核查内部或社会审计报告 · 查看 Lean 形式化](浙江省审计条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计机关核查内部或社会审计报告。符合国家和省有关规定的，可核查相关内部审计报告，或核查相关且依法属于被审计单位的社会审计报告；可以利用经核查的结果。 -/
inductive ReportOrigin where
  | internal
  | social

def mayReviewAuditReport
    (origin : ReportOrigin) (followsRules relevant lawfullyBelongsToAuditedUnit : Bool) : Bool :=
  followsRules && relevant &&
    (match origin with
     | .internal => true
     | .social => lawfullyBelongsToAuditedUnit)

theorem externalAuditReviewRequiresOwnership (rules relevant : Bool) :
    mayReviewAuditReport .social rules relevant false = false := by
  cases rules <;> cases relevant <;> rfl

example : mayReviewAuditReport .internal true true false = true := rfl
example : mayReviewAuditReport .social true true true = true := rfl
example : mayReviewAuditReport .social true true false = false := rfl
```

</details>

### [浙江省家庭教育促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707)

索引公布日 2019-09-27，施行日 2020-01-01。

> 第三十一条　父母或者其他监护人不履行家庭教育义务，放任未成年人有违纪、违法或者其他严重不良行为的，相关单位或者组织应当予以劝诫、批评教育。公安机关接到报案后应当依法及时处理。

[第 31 条 · 第一句的劝诫和批评教育 · 查看 Lean 形式化](浙江省家庭教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句的劝诫和批评教育。监护人未履行家庭教育义务，并放任未成年人发生三类行为中的任一类时，相关单位或者组织负有劝诫和批评教育义务 -/
def mustAdmonishAndEducate (omittedDuty tolerated disciplinaryViolation unlawful seriousMisconduct : Bool) : Bool :=
  omittedDuty && tolerated && (disciplinaryViolation || unlawful || seriousMisconduct)

theorem admonitionRequiresBothGuardianConditions
    (omittedDuty tolerated disciplinaryViolation unlawful seriousMisconduct : Bool)
    (triggered : mustAdmonishAndEducate omittedDuty tolerated disciplinaryViolation unlawful seriousMisconduct = true) :
    omittedDuty = true ∧ tolerated = true := by
  unfold mustAdmonishAndEducate at triggered
  have conditions := (Bool.and_eq_true_iff.mp triggered).1
  exact Bool.and_eq_true_iff.mp conditions

example : mustAdmonishAndEducate true true false false true = true := by decide
example : mustAdmonishAndEducate true false false true false = false := by decide
```

</details>

> 第三十四条　负有家庭教育工作职责的各级人民政府及其相关部门、人民团体有以下情形之一的，其上级机关或者主管单位应当责令改正；情节严重的，对直接负责的主管人员和其他责任人员依法给予处分：
> （一）不履行家庭教育工作职责；
> （二）截留、挤占、挪用或者虚报家庭教育工作经费；
> （三）其他滥用职权、玩忽职守或者徇私舞弊的行为。

[第 34 条 · 责令改正与严重情节处分 · 查看 Lean 形式化](浙江省家庭教育促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正与严重情节处分。对列明的责任主体，任一类违规触发责令改正；同时达到情节严重时依法处分直接负责人员和其他责任人员 -/
def mustOrderCorrection (coveredBody neglectedDuty mishandledFunds otherMisconduct : Bool) : Bool :=
  coveredBody && (neglectedDuty || mishandledFunds || otherMisconduct)

def mustDisciplineResponsiblePersonnel
    (coveredBody neglectedDuty mishandledFunds otherMisconduct serious : Bool) : Bool :=
  mustOrderCorrection coveredBody neglectedDuty mishandledFunds otherMisconduct && serious

theorem disciplineEntailsCorrection (coveredBody neglectedDuty mishandledFunds otherMisconduct serious : Bool)
    (triggered : mustDisciplineResponsiblePersonnel coveredBody neglectedDuty mishandledFunds otherMisconduct serious = true) :
    mustOrderCorrection coveredBody neglectedDuty mishandledFunds otherMisconduct = true := by
  exact (Bool.and_eq_true_iff.mp triggered).1

example : mustDisciplineResponsiblePersonnel true false true false true = true := by decide
example : mustDisciplineResponsiblePersonnel true false true false false = false := by decide
```

</details>

### [浙江省家政服务条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09)

索引公布日 2023-11-24，施行日 2024-07-01。

> 第十条　对家政服务机构的服务质量评价记录，“浙里家政”应当予以展示。
> 对家政服务人员的服务质量选项打分和综合评价等级，“浙里家政”应当予以展示；对其个性化评论，“浙里家政”不予展示，家政服务用户可以在选择确定家政服务人员前通过扫码方式查询；家政服务机构应当向家政服务用户提供相关服务人员的家政服务人员码。

[第 10 条 · 服务质量评价的展示与查询 · 查看 Lean 形式化](浙江省家政服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务质量评价的展示与查询。机构评价记录公开展示，人员打分和等级展示，人员个性化评论供选择确定前扫码查询 -/
def personalCommentLookup (beforeSelection byScan : Bool) : Bool :=
  beforeSelection && byScan

theorem personalCommentLookupConditions (beforeSelection byScan : Bool) :
    personalCommentLookup beforeSelection byScan = true ↔
      beforeSelection = true ∧ byScan = true := by
  cases beforeSelection <;> cases byScan <;> decide

example : personalCommentLookup true true = true := rfl
example : personalCommentLookup false true = false := rfl
example : personalCommentLookup true false = false := rfl
```

</details>

> 第二十条　家政服务合同、委托合同应当明确下列事项：
> （一）各方身份信息；
> （二）服务地点、内容、方式和期限；
> （三）服务费用、材料费用及其支付形式；
> （四）家政服务合同应当就家政服务人员意外伤害保险、职业责任保险等的投保责任、保险金额作出明确约定；委托合同应当明确提示家政服务合同双方就上述保险事项作出约定；
> （五）违约责任与争议解决方式。
> 鼓励家政服务用户与其直接聘请的家政服务人员对前款规定事项事先作出约定。

[第 20 条 · 家政服务合同与委托合同的保险条款 · 查看 Lean 形式化](浙江省家政服务条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家政服务合同与委托合同的保险条款。服务合同明确约定投保责任和保险金额，委托合同提示服务合同双方约定保险事项 -/
inductive ContractKind where
  | service
  | mandate

def satisfiesInsuranceClause (kind : ContractKind)
    (responsibilityStated amountStated noticeGiven : Bool) : Bool :=
  match kind with
  | .service => responsibilityStated && amountStated
  | .mandate => noticeGiven

theorem serviceAgreementNeedsInsuranceAmount (responsibilityStated noticeGiven : Bool) :
    satisfiesInsuranceClause .service responsibilityStated false noticeGiven = false := by
  cases responsibilityStated <;> rfl

example : satisfiesInsuranceClause .service true true false = true := rfl
example : satisfiesInsuranceClause .service true false true = false := rfl
example : satisfiesInsuranceClause .mandate false false true = true := rfl
```

</details>

### [浙江省少数民族权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77)

索引公布日 2016-05-27。

> 第十一条　少数民族人口较多的设区的市、县（市、区）人民代表大会常务委员会组成人员的候选人和县（市、区）、乡（镇）人民政府领导人员的候选人中，应当有少数民族公民。
> 少数民族人口较多的设区的市人民政府组成人员中，应当配备少数民族干部。

[第 11 条 · 少数民族人口较多的地区 · 查看 Lean 形式化](浙江省少数民族权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 少数民族人口较多的地区。以条例规定的地域及职位区分候选人中应有少数民族公民的情形。 -/
inductive AdminLevel11 where
  | city | county | township
  deriving DecidableEq

inductive CandidateOffice11 where
  | standingCommittee | governmentLeadership
  deriving DecidableEq

def minorityCandidateRequired
    (largerMinorityPopulation : Bool) (level : AdminLevel11)
    (office : CandidateOffice11) : Bool :=
  largerMinorityPopulation && (match office with
    | .standingCommittee => level == .city || level == .county
    | .governmentLeadership => level == .county || level == .township)

theorem countyGovernmentCandidateInclusion :
    minorityCandidateRequired true .county .governmentLeadership = true := by decide

example : minorityCandidateRequired true .city .standingCommittee = true := by decide
example : minorityCandidateRequired true .city .governmentLeadership = false := by decide
example : minorityCandidateRequired false .county .governmentLeadership = false := by decide
```

</details>

> 第十六条　民族乡财政收入的超收部分应当由民族乡自主安排使用；民族乡所在地的县（市、区）人民政府在编制财政预算、安排财力时，对民族乡财政转移支付的增幅应当高于平均增长水平。
> 对低于所在地县（市、区）农村居民人均可支配收入水平的民族村，所在地设区的市、县（市、区）人民政府应当给予重点帮助和扶持。
> 对低收入少数民族家庭，所在地设区的市、县（市、区）人民政府应当通过产业开发、就业创业促进、易地搬迁等措施给予帮助和扶持。

[第 16 条 · 民族村重点帮扶 · 查看 Lean 形式化](浙江省少数民族权益保障条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民族村重点帮扶。比较民族村与所在地县级农村居民的人均可支配收入，等于基准时不触发本款条件。 -/
def priorityVillageSupport (ethnicVillage : Bool) (villageIncome localRuralIncome : Nat) : Prop :=
  ethnicVillage = true ∧ villageIncome < localRuralIncome

theorem villageSupportRequiresLowerIncome {ethnicVillage : Bool} {villageIncome localRuralIncome : Nat}
    (h : priorityVillageSupport ethnicVillage villageIncome localRuralIncome) :
    villageIncome < localRuralIncome := h.2

example : priorityVillageSupport true 80 100 := by
  unfold priorityVillageSupport
  decide

example : ¬ priorityVillageSupport true 100 100 := by
  unfold priorityVillageSupport
  decide
```

</details>

### [浙江省就业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9)

索引公布日 2024-05-31，施行日 2024-07-01。

> 第五十五条　对提供公益性岗位安置就业困难人员的用人单位，设区的市、县（市、区）人力资源社会保障部门应当根据实际安置人数给予岗位补贴。岗位补贴标准参照当地最低工资标准。

[第 55 条 · 公益性岗位补贴 · 查看 Lean 形式化](浙江省就业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性岗位补贴。用人单位实际通过公益性岗位安置就业困难人员时，设区的市或县级人力资源社会保障部门按实际安置人数给予岗位补贴，标准参照当地最低工资标准。 -/
def jobSubsidyApplies (publicServicePosts : Bool) (placedEligibleWorkers : Nat) : Bool :=
  publicServicePosts && (0 < placedEligibleWorkers)

theorem noPlacement_noSubsidy (publicServicePosts : Bool) :
    jobSubsidyApplies publicServicePosts 0 = false := by
  cases publicServicePosts <;> decide

example : jobSubsidyApplies true 3 = true := by decide
example : jobSubsidyApplies true 0 = false := by decide
example : jobSubsidyApplies false 3 = false := by decide
```

</details>

> 第七十条　县级以上人民政府对所属部门和下一级人民政府未按照要求落实促进就业责任的，予以约谈，责令改进工作。
> 各级人民政府、有关部门及工作人员在促进就业工作中，不履行或者不正确履行本条例规定的职责造成危害后果，或者存在其他玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对负有责任的领导人员和直接责任人员依法予以处理。

[第 70 条 · 就业促进责任约谈 · 查看 Lean 形式化](浙江省就业促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就业促进责任约谈。县级以上人民政府对所属部门或下一级人民政府未按要求落实促进就业责任的情形予以约谈并责令改进。 -/
inductive EmploymentOversightTarget where
  | subordinateDepartment | nextLevelGovernment | other

def correctiveMeetingRequired (countyOrAbove : Bool) (target : EmploymentOversightTarget)
    (dutyFulfilled : Bool) : Bool :=
  countyOrAbove && !dutyFulfilled &&
    (match target with
     | .subordinateDepartment | .nextLevelGovernment => true
     | .other => false)

theorem fulfilledDuty_noCorrectiveMeeting (countyOrAbove : Bool)
    (target : EmploymentOversightTarget) :
    correctiveMeetingRequired countyOrAbove target true = false := by
  cases countyOrAbove <;> cases target <;> decide

example : correctiveMeetingRequired true .nextLevelGovernment false = true := by decide
example : correctiveMeetingRequired true .other false = false := by decide
example : correctiveMeetingRequired false .subordinateDepartment false = false := by decide
```

</details>

### [浙江省工会劳动法律监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d)

索引公布日 2016-09-29。

> 第二十条　劳动者和用人单位不愿协商解决或者协商解决未果的事项，工会劳动法律监督委员会可以对用人单位进行必要的调查，向有关人员了解情况，查阅、复制相关资料。
> 工会劳动法律监督委员会对用人单位进行调查，应当由两名以上工会劳动法律监督员实施，并出示工会劳动法律监督员证。基层工会未设立工会劳动法律监督委员会且工会劳动法律监督员只有一名的，可以申请上一级工会劳动法律监督委员会进行调查或者由上一级工会劳动法律监督委员会指派工会劳动法律监督员参加调查。
> 对工会劳动法律监督委员会的调查，用人单位应当配合。用人单位不与工会劳动法律监督员进行沟通，拒绝提供或者提供虚假资料，隐匿、毁灭资料的，工会劳动法律监督员应当如实记录相关情况。
> 地方总工会劳动法律监督委员会对用人单位进行调查时，根据工作需要，还应当听取企业联合会、工商业联合会等企业方面代表组织的意见。

[第 20 条 · 调查人员与证件 · 查看 Lean 形式化](浙江省工会劳动法律监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查人员与证件。建模实施调查时的最低人数和出示证件要求 -/
def investigationStaffing (supervisors : Nat) (credentialsShown : Bool) : Prop :=
  2 ≤ supervisors ∧ credentialsShown = true

theorem tooFewSupervisorsFail (supervisors : Nat) (credentialsShown : Bool)
    (tooFew : supervisors < 2) : ¬ investigationStaffing supervisors credentialsShown := by
  intro staffing
  exact (Nat.not_lt_of_ge staffing.1) tooFew

example : investigationStaffing 2 true := by
  unfold investigationStaffing
  decide

example : ¬ investigationStaffing 2 false := by
  unfold investigationStaffing
  decide
```

</details>

> 第二十一条　工会劳动法律监督委员会调查后，认为用人单位存在违反劳动法律法规、侵害劳动者合法权益行为的，应当督促用人单位及时改正；必要时，由工会主席或者副主席签署工会劳动法律监督意见书，送达用人单位。

[第 21 条 · 调查结束后的监督措施 · 查看 Lean 形式化](浙江省工会劳动法律监督条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查结束后的监督措施。建模调查后认定存在违法侵害行为时的督促改正，并按必要性触发签署和送达意见书 -/
def mustUrgeCorrection (investigationComplete unlawfulInfringementFound : Bool) : Bool :=
  investigationComplete && unlawfulInfringementFound

def mustSignAndDeliverOpinion (investigationComplete unlawfulInfringementFound necessary : Bool) : Bool :=
  mustUrgeCorrection investigationComplete unlawfulInfringementFound && necessary

theorem opinionRequiresUrgingCorrection (investigationComplete unlawfulInfringementFound necessary : Bool)
    (opinion : mustSignAndDeliverOpinion investigationComplete unlawfulInfringementFound necessary = true) :
    mustUrgeCorrection investigationComplete unlawfulInfringementFound = true := by
  cases investigationComplete <;> cases unlawfulInfringementFound <;> cases necessary <;> simp_all [mustSignAndDeliverOpinion, mustUrgeCorrection]

example : mustSignAndDeliverOpinion true true true = true := by decide
example : mustUrgeCorrection true true = true ∧ mustSignAndDeliverOpinion true true false = false := by decide
```

</details>

### [浙江省工伤保险条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第十三条　用人单位或者受伤职工及其近亲属、工会组织在用人单位的法定申请时限内提出工伤认定申请的，提出申请前已发生的符合规定的工伤保险待遇等有关费用，由工伤保险基金负担。
> 用人单位或者受伤职工及其近亲属、工会组织均未在用人单位的法定申请时限内提出工伤认定申请的，提出申请前发生的符合规定的工伤保险待遇等有关费用，由用人单位负担。

[第 13 条 · 申请前符合规定的费用 · 查看 Lean 形式化](浙江省工伤保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请前符合规定的费用。在单位法定申请时限内由任一允许主体申请的，基金负担；均未及时申请的，用人单位负担 -/
def fundPaysPreApplicationCosts (employerFiled workerOrRelativeFiled unionFiled : Bool) : Bool :=
  employerFiled || workerOrRelativeFiled || unionFiled

theorem fundWhenEmployerDidNotFile (workerOrRelativeFiled unionFiled : Bool) :
    fundPaysPreApplicationCosts false workerOrRelativeFiled unionFiled = true ↔
      workerOrRelativeFiled = true ∨ unionFiled = true := by
  cases workerOrRelativeFiled <;> cases unionFiled <;> decide

example : fundPaysPreApplicationCosts false false true = true := by decide
example : fundPaysPreApplicationCosts false false false = false := by decide
```

</details>

> 第二十七条　五级至十级工伤职工，保留劳动关系的，按照《工伤保险条例》规定享受相关待遇；工伤职工按月享受基本养老保险待遇后，继续保留工伤医疗保险待遇。
> 五级至十级工伤职工，解除或者终止劳动关系的，其一次性工伤医疗补助金和一次性伤残就业补助金，均以解除或者终止劳动关系时上年度全省职工月平均工资为基数，分别按照下列标准计发：五级伤残为三十个月，六级伤残为二十五个月，七级伤残为十个月，八级伤残为七个月，九级伤残为四个月，十级伤残为两个月。但职工离法定退休年龄不足五年的，一次性伤残就业补助金按照职工每增加一周岁递减百分之二十的标准支付。

[第 27 条 · 解除或终止劳动关系时两项一次性补助金的月数标准 · 查看 Lean 形式化](浙江省工伤保险条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解除或终止劳动关系时两项一次性补助金的月数标准。以解除或终止时上年度全省职工月平均工资为基数，按五至十级依次取三十、二十五、十、七、四、二个月；就业补助金另有距法定退休年龄不足五年时的递减规定 -/
inductive BenefitGrade where
  | five | six | seven | eight | nine | ten

def baseBenefitMonths : BenefitGrade → Nat
  | .five => 30
  | .six => 25
  | .seven => 10
  | .eight => 7
  | .nine => 4
  | .ten => 2

theorem baseBenefitMonthsBounds (grade : BenefitGrade) :
    2 ≤ baseBenefitMonths grade ∧ baseBenefitMonths grade ≤ 30 := by
  cases grade <;> decide

example : baseBenefitMonths .eight = 7 := by decide
example : baseBenefitMonths .nine ≠ baseBenefitMonths .ten := by decide
```

</details>

### [浙江省平安建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第十一条　本省建立健全与周边省、直辖市或者其他在本省流动人口较多地区的平安建设合作机制，在信息共享、重大突发事件处置、生态环境保护、矛盾风险防范与化解、打击违法犯罪等方面加强协作，促进平安建设协同发展。

[第 11 条 · 区域合作机制的列举对象 · 查看 Lean 形式化](浙江省平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域合作机制的列举对象。覆盖周边省、周边直辖市以及在本省流动人口较多的其他地区 -/
inductive PartnerRegion where
  | neighboringProvince
  | neighboringMunicipality
  | other (manyMigrantsInZhejiang : Bool)

def regionalCooperationScope : PartnerRegion → Bool
  | .neighboringProvince => true
  | .neighboringMunicipality => true
  | .other manyMigrantsInZhejiang => manyMigrantsInZhejiang

theorem otherRegionRequiresPopulation (many : Bool) :
    regionalCooperationScope (.other many) = true → many = true := by
  intro h
  exact h

example : regionalCooperationScope .neighboringProvince = true := rfl
example : regionalCooperationScope (.other false) = false := rfl
```

</details>

> 第六十五条　有关地区、部门和单位违反本条例规定，未履行或者未正确履行平安建设职责，有下列情形之一的，可以由平安建设组织协调机构予以约谈、通报、挂牌督办，并责令限期整改；情节严重的，由有权机关对负有责任的领导人员和直接责任人员按照国家和省有关规定予以处理：
> （一）未落实平安建设工作措施，基层基础工作薄弱，致使社会治安秩序混乱的；
> （二）发生重大、特别重大或者在较短时间内连续发生较大的危害国家安全事件、群体性事件、刑事犯罪案件、生产安全事故、公共安全事件、火灾事故、道路交通事故、网络安全事件、生态环境污染事件的；
> （三）平安建设考核评价不合格、不达标的；
> （四）对平安建设的重点区域和突出问题未采取有效措施治理的；
> （五）瞒报、漏报、拒报平安建设考核数据的；
> （六）国家和省规定的其他情形。
> 有关地区、部门和单位受到挂牌督办的，其主要负责人、分管负责人和直接责任人员在整改期限内不得评优评先；情节严重的，取消有关地区、部门和单位在整改期限内评选综合性荣誉称号的资格。

[第 65 条 · 第三至第五项的行政督办前提 · 查看 Lean 形式化](浙江省平安建设条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三至第五项的行政督办前提。以违反条例且未履行或未正确履行职责为共同前提，考核不合格不达标、重点区域和突出问题治理无效或者考核数据瞒漏拒报均可触发督办 -/
def supervisionGround (violated improperDuty failedAssessment ineffectiveGovernance
    assessmentMisreport : Bool) : Bool :=
  violated && improperDuty && (failedAssessment || ineffectiveGovernance || assessmentMisreport)

theorem failedAssessmentSuffices (ineffectiveGovernance misreport : Bool) :
    supervisionGround true true true ineffectiveGovernance misreport = true := rfl

example : supervisionGround true true false false true = true := rfl
example : supervisionGround true false true true true = false := rfl
```

</details>

### [浙江省广告管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028)

索引公布日 2020-07-31，施行日 2020-09-01。

> 第六条　法律、法规、规章规定广告中应当明示的内容，应当显著、清晰表示。
> 下列广告应当按照要求明示相关内容:
> （一）涉及优惠内容的广告，应当明示所优惠的商品或者服务的品种（项目）、条件、时限以及幅度或者数额；
> （二）推销有专用附件商品的广告，应当明示该商品需要另行购买的附件；
> （三）法律、行政法规规定应当进行审查的广告，应当明示广告审查批准文号。

[第 6 条 · 第二款第一项 · 查看 Lean 形式化](浙江省广告管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第一项。涉及优惠的广告应明示项目、条件、时限及幅度或数额 -/
def discountDisclosure (item terms duration magnitude amount : Bool) : Bool :=
  item && terms && duration && (magnitude || amount)

theorem discount_missing_both_measures (item terms duration : Bool) :
    discountDisclosure item terms duration false false = false := by
  simp [discountDisclosure]

example : discountDisclosure true true true false true = true := by decide
example : discountDisclosure true false true true false = false := by decide
```

</details>

> 第十三条　纪念品、收藏品广告不得作出升值或者投资回报的承诺或者断言，不得含有承诺回购等保本、保收益的内容或者暗示。

[第 13 条 · 纪念品、收藏品广告 · 查看 Lean 形式化](浙江省广告管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纪念品、收藏品广告。禁止升值或投资回报承诺或断言，以及保本、保收益内容或暗示 -/
def collectiblesAdProhibited (appreciation investmentReturn principalGuarantee
    returnGuarantee : Bool) : Bool :=
  appreciation || investmentReturn || principalGuarantee || returnGuarantee

theorem implied_return_guarantee_prohibited (appreciation investmentReturn principalGuarantee : Bool) :
    collectiblesAdProhibited appreciation investmentReturn principalGuarantee true = true := by
  simp [collectiblesAdProhibited]

example : collectiblesAdProhibited false false false true = true := by decide
example : collectiblesAdProhibited false false false false = false := by decide
```

</details>

### [浙江省广播电视管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第十八条　广播电视台（站）应当按照批准的办台宗旨和节目设置范围开办节目，不得擅自扩大节目设置范围、增加自办节目套数。

[第 18 条 · 广播电视台（站）开办节目 · 查看 Lean 形式化](浙江省广播电视管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广播电视台（站）开办节目。节目应符合批准的办台宗旨及设置范围，扩大范围或增加自办套数须获授权 -/
def programOpeningCompliant (servesApprovedPurpose withinApprovedScope
    expandedScope addedOwnChannels authorizedExpansion authorizedAddition : Bool) : Bool :=
  servesApprovedPurpose && withinApprovedScope &&
    (!expandedScope || authorizedExpansion) && (!addedOwnChannels || authorizedAddition)

theorem unauthorizedExtraChannelFails (expandedScope authorizedExpansion : Bool) :
    programOpeningCompliant true true expandedScope true authorizedExpansion false = false := by
  cases expandedScope <;> cases authorizedExpansion <;> rfl

example : programOpeningCompliant true true false false false false = true := by decide
example : programOpeningCompliant true true true false false false = false := by decide
```

</details>

> 第二十七条　广播电视台（站）应当按时、按预告播出节目，除特殊情况外，不得擅自更换节目。

[第 27 条 · 广播电视台（站）节目播出 · 查看 Lean 形式化](浙江省广播电视管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广播电视台（站）节目播出。应按时、按预告播出节目。特殊情况是擅自更换禁令的例外 -/
def replacementBarred (changed specialCircumstances authorized : Bool) : Bool :=
  changed && !specialCircumstances && !authorized

def broadcastDutiesMet (onTime followedAnnouncement changed specialCircumstances
    authorized : Bool) : Bool :=
  onTime && followedAnnouncement && !replacementBarred changed specialCircumstances authorized

theorem ordinaryUnapprovedReplacementBarred (onTime followedAnnouncement : Bool) :
    broadcastDutiesMet onTime followedAnnouncement true false false = false := by
  cases onTime <;> cases followedAnnouncement <;> rfl

example : replacementBarred true true false = false := by decide
example : replacementBarred true false false = true := by decide
example : broadcastDutiesMet true true false false false = true := by decide
example : broadcastDutiesMet false true false false false = false := by decide
```

</details>

### [浙江省建筑业管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2)

索引公布日 2014-11-28。

> 第八条　业主发包建设工程采取招标或协议的方式。国有和集体所有制单位投资或参与投资的建设工程的发包，除国家和省另有规定外，一律实行招标。
> 业主发包建设工程，应当按规定选择资质符合工程要求的承包商。国有资金投资或参与投资的建设工程实行工程总承包的，应当在总承包招标文件或合同中明确可分包的范围、内容和分包商的资质条件、选择方式及程序。
> 业主发包建设工程，不得向承包商指定分包单位。

[第 8 条 · 国有或集体单位参与投资建设工程的发包方式 · 查看 Lean 形式化](浙江省建筑业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有或集体单位参与投资建设工程的发包方式。国家和省均无另行规定时，国有或集体所有制单位投资或参与投资触发招标要求。 -/
def requiresTender (stateInvestment collectiveInvestment nationalException provincialException : Bool) : Bool :=
  (stateInvestment || collectiveInvestment) && !nationalException && !provincialException

theorem collectiveInvestmentRequiresTender (stateInvestment : Bool) :
    requiresTender stateInvestment true false false = true := by
  cases stateInvestment <;> decide

example : requiresTender true false false false = true := by decide
example : requiresTender true true false true = false := by decide
example : requiresTender false false false false = false := by decide
```

</details>

> 第十九条　具有总包资格的承包商可按规定将建设工程分包给具有相应资质条件的单位；但是，除总承包合同中约定的分包外，必须经业主认可。总包商对业主负责，分包商对总包商负责。总包商和分包商就分包工程对业主承担连带责任。
> 总包商将建设工程分包给其他单位后，应对分包的工程进行全面有效管理。
> 分包商不得将建设工程再分包。
> 禁止将承包的建设工程倒手转包。

[第 19 条 · 总包商将建设工程分包给其他单位的条件 · 查看 Lean 形式化](浙江省建筑业管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总包商将建设工程分包给其他单位的条件。总包商和分包单位应符合相应资格及规定，分包须由总承包合同约定或经业主认可。 -/
def meetsSubcontractConditions (qualifiedContractor qualifiedSubcontractor
    meetsOtherRules agreedInContract ownerApproval : Bool) : Bool :=
  qualifiedContractor && qualifiedSubcontractor && meetsOtherRules &&
    (agreedInContract || ownerApproval)

theorem subcontractNeedsAgreementOrApproval
    (qualifiedContractor qualifiedSubcontractor meetsOtherRules : Bool) :
    meetsSubcontractConditions qualifiedContractor qualifiedSubcontractor
      meetsOtherRules false false = false := by
  simp [meetsSubcontractConditions]

example : meetsSubcontractConditions true true true false true = true := by decide
example : meetsSubcontractConditions true true true true false = true := by decide
example : meetsSubcontractConditions true false true true true = false := by decide
```

</details>

### [浙江省建设工程勘察设计管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e)

索引公布日 2017-11-30，施行日 2017-11-30。

> 第十一条　业主对工程勘察设计项目的委托应当采取招标投标的方式。
> 下列建设工程的勘察设计，经有关主管部门批准，可以直接发包：
> （一）采用特定的专利或者专有技术的；
> （二）建筑艺术造型有特殊要求的；
> （三）国务院规定的其他建设工程的勘察设计。

[第 11 条 · 勘察设计项目委托方式 · 查看 Lean 形式化](浙江省建设工程勘察设计管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 勘察设计项目委托方式。有规定列举事由且经主管部门批准的，可以直接发包，其他情形按招标投标方式委托。 -/
def mayAwardDirectly (approved patentOrKnowhow specialForm otherStateCategory : Bool) : Bool :=
  approved && (patentOrKnowhow || specialForm || otherStateCategory)

theorem directAwardException (approved patentOrKnowhow specialForm otherStateCategory : Bool) :
    mayAwardDirectly approved patentOrKnowhow specialForm otherStateCategory = true ↔
      approved = true ∧
        (patentOrKnowhow = true ∨ specialForm = true ∨ otherStateCategory = true) := by
  simp [mayAwardDirectly, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : mayAwardDirectly true false true false = true := by decide
example : mayAwardDirectly false true true true = false := by decide
example : mayAwardDirectly true false false false = false := by decide
```

</details>

> 第三十条　各级建设行政主管部门对工程勘察设计单位的资质实行动态管理，对资质不符合规定条件或者管理混乱、违法行为较多的工程勘察设计单位，应当按规定的权限降低其资质等级或者注销其资质证书。

[第 30 条 · 勘察设计单位资质动态管理 · 查看 Lean 形式化](浙江省建设工程勘察设计管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 勘察设计单位资质动态管理。资质不符规定条件，或者管理混乱且违法行为较多的，应按权限降低资质等级或注销证书。 -/
def requiresQualificationAction
    (qualificationCompliant disorderlyManagement numerousViolations : Bool) : Bool :=
  !qualificationCompliant || (disorderlyManagement && numerousViolations)

theorem qualifiedFirmThreshold (disorderlyManagement numerousViolations : Bool) :
    requiresQualificationAction true disorderlyManagement numerousViolations = true ↔
      disorderlyManagement = true ∧ numerousViolations = true := by
  simp [requiresQualificationAction, Bool.and_eq_true]

example : requiresQualificationAction true true true = true := by decide
example : requiresQualificationAction true true false = false := by decide
example : requiresQualificationAction false false false = true := by decide
```

</details>

### [浙江省建设工程监理管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a)

索引公布日 2014-11-28。

> 第十三条　国家和省规定必须实行招标投标的建设工程，业主应当采取招标投标的方式选择监理单位。其他建设工程是否采取招标投标的方式选择监理单位，由业主自行决定。

[第 13 条 · 监理单位选择 · 查看 Lean 形式化](浙江省建设工程监理管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监理单位选择。依法必须招标时要求以招标投标方式选择；其他工程可以自行决定。 -/
def tenderSelectionComplies (tenderRequired usedTender : Bool) : Bool :=
  !tenderRequired || usedTender
theorem mandatoryTenderCannotBeSkipped (usedTender : Bool) :
    tenderSelectionComplies true usedTender = usedTender := by
  cases usedTender <;> rfl

example : tenderSelectionComplies false false = true := by decide
example : tenderSelectionComplies true false = false := by decide
```

</details>

> 第十九条　施工阶段实行监理的建设工程，业主对施工单位的工程建设指令应当通过总监理工程师发布。业主的指令违反法律、法规或者强制性技术标准的，总监理工程师有权拒绝执行。
> 业主支付工程进度款，应当经总监理工程师签认。
> 建设工程所需的原材料、构配件和设备，在使用前应当经监理工程师签认。
> 按照规定应当经监理工程师签认的工序，未经监理工程师签认，施工单位不得进行下一道工序的施工。监理工程师对质量合格的工序，应当按照有关规定及时签认。

[第 19 条 · 施工阶段监理的签认 · 查看 Lean 形式化](浙江省建设工程监理管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工阶段监理的签认。施工阶段监理中，进度款支付须经总监理工程师签认，所需材料、构配件和设备使用前须经监理工程师签认，需要签认的工序须签认后才可进入下道施工。 -/
def constructionSignoffs
    (paysProgress chiefSigned usesInputs inputsSigned startsNext needsStepSignoff stepSigned : Bool) : Bool :=
  (!paysProgress || chiefSigned) &&
  (!usesInputs || inputsSigned) &&
  (!startsNext || !needsStepSignoff || stepSigned)
theorem unsignedRequiredStepBlocksContinuation (pays chief uses inputs : Bool) :
    constructionSignoffs pays chief uses inputs true true false = false := by
  simp [constructionSignoffs]

example : constructionSignoffs true true true true true false false = true := by decide
example : constructionSignoffs true true true false false false false = false := by decide
```

</details>

### [浙江省建设工程质量管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328)

索引公布日 2017-11-30，施行日 2017-11-30。

> 第十三条　业主应按国家和省的有关规定及勘察设计承包商和施工承包商的技术能力，合理确定勘察设计周期和施工工期；合同签订后，确需缩短建设工期的，应征得承包商同意，并不得影响建设工程质量。

[第 13 条 · 第十三条后段 · 查看 Lean 形式化](浙江省建设工程质量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条后段。合同签订后确需缩短建设工期时，须取得承包商同意且不得影响工程质量。 -/
def postContractShorteningComplies
    (contractSigned shorteningNecessary contractorConsents qualityUnaffected : Prop) : Prop :=
  contractSigned ∧ shorteningNecessary → contractorConsents ∧ qualityUnaffected

theorem shorteningAfterContractRequiresBoth
    {signed necessary consent unaffected : Prop} (hs : signed) (hn : necessary) :
    postContractShorteningComplies signed necessary consent unaffected ↔ consent ∧ unaffected := by
  exact ⟨fun complies => complies ⟨hs, hn⟩, fun both _ => both⟩

example : postContractShorteningComplies True True True True := by
  exact fun _ => ⟨trivial, trivial⟩

example : ¬ postContractShorteningComplies True True True False := by
  exact fun complies => (complies ⟨trivial, trivial⟩).2
```

</details>

> 第三十一条　通过竣工验收的建设工程，在保修期内发生质量问题，由施工承包商负责维修。因勘察设计、施工、监理、建筑材料、设备、构配件的原因造成工程质量问题，所需费用由责任方按有关规定承担。
> 因不可抗力和业主、使用者使用不当造成的建设工程质量问题，不属保修范围。

[第 31 条 · 第三十一条施工承包商维修责任及保修除外 · 查看 Lean 形式化](浙江省建设工程质量管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十一条施工承包商维修责任及保修除外。工程通过竣工验收后，保修期内的质量问题由施工承包商维修，排除不可抗力及业主、使用者使用不当造成的问题。 -/
def contractorWarrantyRepairDuty
    (accepted issueInWarrantyPeriod forceMajeure ownerMisuse userMisuse : Prop) : Prop :=
  accepted ∧ issueInWarrantyPeriod ∧ ¬ (forceMajeure ∨ ownerMisuse ∨ userMisuse)

theorem warrantyExclusionPrecludesRepairDuty
    {accepted issue forceMajeure ownerMisuse userMisuse : Prop}
    (excluded : forceMajeure ∨ ownerMisuse ∨ userMisuse) :
    ¬ contractorWarrantyRepairDuty accepted issue forceMajeure ownerMisuse userMisuse := by
  exact fun duty => duty.2.2 excluded

example : contractorWarrantyRepairDuty True True False False False := by
  unfold contractorWarrantyRepairDuty
  decide

example : ¬ contractorWarrantyRepairDuty True True False True False := by
  exact warrantyExclusionPrecludesRepairDuty (Or.inr (Or.inl trivial))
```

</details>

### [浙江省开发区条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a)

索引公布日 2026-05-28，施行日 2026-07-01。

> 第十三条　县级以上人民政府可以根据开发区管理机构的管理需要和承接能力，授权开发区管理机构以自己名义行使相应经济管理权限，但是对省级开发区的管理机构一般不授权行使省级经济管理权限。
> 县级以上人民政府及其有关部门可以根据开发区管理机构的管理需要和承接能力，将其经济管理权限委托开发区管理机构行使。
> 法律、行政法规规定不得授权或者委托行使的，从其规定。授权开发区管理机构相对集中行使行政许可、行政处罚权限的，依照《中华人民共和国行政许可法》《中华人民共和国行政处罚法》的规定执行。

[第 13 条 · 第一、二款及第三款首句的经济管理权限 · 查看 Lean 形式化](浙江省开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款及第三款首句的经济管理权限。区分本名授权与受托行使，按管理需要与承接能力作为审查输入；法定禁止优先，省级开发区管理机构行使省级权限的一般限制只用于授权分支 -/
def economicAuthorization (countyLevelGovernment correspondingPower need capacity
    legallyBarred provincialPair ordinaryException : Bool) : Bool :=
  countyLevelGovernment && correspondingPower && need && capacity &&
    !legallyBarred && (!provincialPair || ordinaryException)

def economicEntrustment (eligibleGovernmentOrDepartment ownsPower need capacity
    legallyBarred : Bool) : Bool :=
  eligibleGovernmentOrDepartment && ownsPower && need && capacity && !legallyBarred

theorem prohibitionBarsEconomicAuthorization (actor power need capacity provincialPair
    exception : Bool) :
    economicAuthorization actor power need capacity true provincialPair exception = false := by
  simp [economicAuthorization]

example : economicAuthorization true true true true false false false = true := by decide
example : economicAuthorization true true true true false true false = false := by decide
example : economicEntrustment true true true true false = true := by decide
example : economicEntrustment true false true true false = false := by decide
```

</details>

> 第二十条　开发区应当加快发展先进制造业、高新技术产业，改造提升传统产业、培育壮大新兴产业、前瞻布局未来产业，统筹发展生产性服务业和服务型制造，引导生产性服务业、制造业企业向专业化和价值链高端延伸。
> 开发区应当确定主导产业，因地制宜发展特色产业，加强产业链龙头企业培育和共性技术平台建设，推动创新链、产业链、资金链、人才链深度融合。

[第 20 条 · 第二款扶持任务的履行条件 · 查看 Lean 形式化](浙江省开发区条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款扶持任务的履行条件。将主导产业确定、因地制宜发展特色产业、龙头企业培育、共性技术平台建设及四链融合分别记录 -/
def industryTasks (leadIndustry localSpecialties leadingFirms commonPlatform
    fourChainIntegration : Bool) : Bool :=
  leadIndustry && localSpecialties && leadingFirms && commonPlatform && fourChainIntegration

theorem missingPlatformDefeatsIndustryPlan (leadIndustry localSpecialties leadingFirms
    integration : Bool) :
    industryTasks leadIndustry localSpecialties leadingFirms false integration = false := by
  simp [industryTasks]

example : industryTasks true true true true true = true := by decide
example : industryTasks true true true false true = false := by decide
```

</details>

### [浙江省征兵工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f)

索引公布日 2004-11-11。

> 第十一条　兵役登记工作，由县（市、区）兵役机关组织实施。
> 县（市、区）兵役机关应当组织基层单位对当年十二月三十一日前年满十八岁的男性公民进行兵役登记。
> 兵役登记工作应当于每年九月三十日前完成。

[第 11 条 · 第二款、第三款 · 查看 Lean 形式化](浙江省征兵工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款、第三款。县级兵役机关组织基层单位为符合年龄、性别和公民身份条件者登记，登记工作于每年九月三十日前完成。 -/
def registrationCohort (citizen male reaches18BeforeYearEnd : Bool) : Bool :=
  citizen && male && reaches18BeforeYearEnd

def registrationRequirements (citizen male reaches18BeforeYearEnd beforeDeadline : Bool) : Bool :=
  registrationCohort citizen male reaches18BeforeYearEnd && beforeDeadline

theorem registration_requirements (citizen male age deadline : Bool) :
    registrationRequirements citizen male age deadline = true →
      registrationCohort citizen male age = true ∧ deadline = true := by
  simp [registrationRequirements]

example : registrationRequirements true true true true = true := by decide
example : registrationRequirements true true true false = false := by decide
example : registrationRequirements true true false true = false := by decide
```

</details>

> 第二十六条　依法可以缓征的正在全日制高等学校就学的学生，本人自愿应征并且符合条件的，可以批准服现役。

[第 26 条 · 全条 · 查看 Lean 形式化](浙江省征兵工作条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。依法可缓征的全日制高校在读学生，本人自愿应征并且符合条件时，可以批准服现役。 -/
def studentMayBeApproved (legallyDeferrable fullTimeCollege volunteering meetsConditions : Bool) : Bool :=
  legallyDeferrable && fullTimeCollege && (volunteering && meetsConditions)

theorem student_approval_requires_volunteering (defer enrolled volunteering eligible : Bool) :
    studentMayBeApproved defer enrolled volunteering eligible = true →
      volunteering = true ∧ eligible = true := by
  simp [studentMayBeApproved]

example : studentMayBeApproved true true true true = true := by decide
example : studentMayBeApproved true true false true = false := by decide
example : studentMayBeApproved false true true true = false := by decide
```

</details>

### [浙江省志愿服务条例](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1)

索引公布日 2018-07-27，施行日 2018-09-01。

> 第十四条　志愿服务组织招募志愿者应当通过志愿服务信息系统或者其他适当方式，公布与志愿服务项目有关的真实、准确、完整的信息，并告知在志愿服务过程中可能出现的风险以及拟采取的保护措施。

[第 14 条 · 志愿服务组织招募志愿者的信息公布与告知 · 查看 Lean 形式化](浙江省志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务组织招募志愿者的信息公布与告知。通过志愿服务信息系统或其他适当方式公布真实、准确、完整的项目信息，并告知可能出现的风险和拟采取的保护措施 -/
def recruitmentDisclosure (system otherAppropriate truthful accurate complete risk safeguards : Bool) : Bool :=
  (system || otherAppropriate) && truthful && accurate && complete && risk && safeguards

theorem recruitmentDisclosureRequiresBothNotices
    (system otherAppropriate truthful accurate complete risk safeguards : Bool)
    (h : recruitmentDisclosure system otherAppropriate truthful accurate complete risk safeguards = true) :
    risk = true ∧ safeguards = true := by
  simp [recruitmentDisclosure, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : recruitmentDisclosure false true true true true true true = true := by decide
example : recruitmentDisclosure true false true true true true false = false := by decide
```

</details>

> 第三十五条　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以通过协商、调解、仲裁等途径解决，也可以依法向人民法院提起诉讼。

[第 35 条 · 志愿服务活动中争议的解决途径 · 查看 Lean 形式化](浙江省志愿服务条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务活动中争议的解决途径。志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以协商、调解、仲裁等，也可以依法提起诉讼 -/
inductive VolunteerDisputeRoute where
  | negotiation | mediation | arbitration | courtAction
  deriving DecidableEq

def listedVolunteerDisputeRoute (activityDispute lawfulCourtAction : Bool)
    (route : VolunteerDisputeRoute) : Bool :=
  activityDispute && (match route with
    | .negotiation | .mediation | .arbitration => true
    | .courtAction => lawfulCourtAction)

theorem lawfulCourtActionIsListedForActivityDispute (lawfulCourtAction : Bool) :
    listedVolunteerDisputeRoute true lawfulCourtAction .courtAction = lawfulCourtAction := rfl

example : listedVolunteerDisputeRoute true true .courtAction = true := by decide
example : listedVolunteerDisputeRoute true false .courtAction = false := by decide
example : listedVolunteerDisputeRoute true false .mediation = true := by decide
```

</details>

### [浙江省快递业促进条例](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925)

索引公布日 2021-09-30，施行日 2022-03-01。

> 第十六条　邮政管理机构应当建立本行政区域内统一的快递专用电动三轮车的车辆、通行等信息管理系统，并与公安机关交通管理部门、快递经营企业建立信息共享机制，加强对快递专用电动三轮车驾驶人通行安全的管理。
> 设区的市、县（市）不得禁止符合本条例规定的快递专用电动三轮车在城市道路上通行。但是，设区的市、县（市）公安机关交通管理部门根据道路和交通流量的具体情况，可以在交通高峰时段对快递专用电动三轮车采取特定区域限制通行的措施。

[第 16 条 · 第十六条第二款的高峰时段通行限制 · 查看 Lean 形式化](浙江省快递业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第二款的高峰时段通行限制。设区的市、县（市）公安机关交通管理部门可以根据道路和交通流量的具体情况，在交通高峰时段采取特定区域限制通行措施 -/
def peakAreaRestrictionAllowed (competentTrafficDepartment basedOnRoadAndFlow
    peakPeriod limitedToSpecificArea : Bool) : Bool :=
  competentTrafficDepartment && basedOnRoadAndFlow && peakPeriod && limitedToSpecificArea

theorem peakAreaRestrictionConditions {department roadAndFlow peak area : Bool}
    (authorized : peakAreaRestrictionAllowed department roadAndFlow peak area = true) :
    department = true ∧ roadAndFlow = true ∧ peak = true ∧ area = true := by
  simpa [peakAreaRestrictionAllowed, Bool.and_eq_true, and_assoc] using authorized

example : peakAreaRestrictionAllowed true true true true = true := by decide
example : peakAreaRestrictionAllowed true true false true = false := by decide
example : peakAreaRestrictionAllowed true true true false = false := by decide
```

</details>

> 第三十二条　收件人要求或者同意投递到智能快递柜的，可以按照约定向收件人收取费用。但是，投递到公益性智能快递柜或者智能快递柜的场地提供方未收取场地使用费的，不得向收件人收取费用。

[第 32 条 · 第三十二条向收件人收取智能快递柜投递费用 · 查看 Lean 形式化](浙江省快递业促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条向收件人收取智能快递柜投递费用。收件人要求或者同意柜投且费用已有约定时，可以按约收费；公益性柜或者场地未收费时禁止向收件人收费 -/
def lockerFeeAllowed (requested consented agreedFee publicBenefitLocker
    venueProviderCharged : Bool) : Bool :=
  (requested || consented) && agreedFee && !publicBenefitLocker && venueProviderCharged

theorem lockerFeeExceptions (requested consented agreedFee publicBenefitLocker
    venueProviderCharged : Bool)
    (exception : publicBenefitLocker = true ∨ venueProviderCharged = false) :
    lockerFeeAllowed requested consented agreedFee publicBenefitLocker venueProviderCharged =
      false := by
  rcases exception with h | h <;> simp [lockerFeeAllowed, h]

example : lockerFeeAllowed false true true false true = true := by decide
example : lockerFeeAllowed false true true true true = false := by decide
example : lockerFeeAllowed true false true false false = false := by decide
```

</details>

### [浙江省房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第七条　房屋使用安全责任人承担下列房屋使用安全责任：
> （一）按照房屋设计用途或者有关部门依法批准改变的用途合理使用房屋；
> （二）按照规定要求对房屋进行安全检查和修缮、维护，及时排除安全隐患和对危险房屋采取维修加固、拆除等解危措施；
> （三）房屋装修活动符合本条例的规定；
> （四）依法委托房屋安全鉴定；
> （五）配合政府及有关部门组织实施的房屋安全隐患排查、危险房屋治理与应急处置；
> （六）按照规定进行白蚁防治；
> （七）法律、法规规定的其他责任。
> 建筑物共有部分的安全检查和修缮、维护，建筑区划实行委托管理的，由受委托的物业服务企业或者其他管理单位按照约定实施，并建立相应的管理档案；实行自我管理的，由房屋使用安全责任人共同承担。

[第 7 条 · 共有部分检查和修缮维护 · 查看 Lean 形式化](浙江省房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有部分检查和修缮维护。委托管理由受托物业服务企业或其他管理单位按约实施并建档，自我管理由房屋使用安全责任人共同承担 -/
inductive BuildingManagement where
  | entrusted
  | selfManaged

inductive CommonAreaDuty where
  | carryOutAsAgreed
  | keepManagementRecords
  | safetyHoldersActTogether
  deriving DecidableEq

def commonAreaDuties : BuildingManagement → List CommonAreaDuty
  | .entrusted => [.carryOutAsAgreed, .keepManagementRecords]
  | .selfManaged => [.safetyHoldersActTogether]

theorem commonAreaDutiesByManagement :
    (CommonAreaDuty.carryOutAsAgreed ∈ commonAreaDuties .entrusted ∧
      CommonAreaDuty.keepManagementRecords ∈ commonAreaDuties .entrusted) ∧
    commonAreaDuties .selfManaged = [.safetyHoldersActTogether] := by decide

example : CommonAreaDuty.safetyHoldersActTogether ∈ commonAreaDuties .selfManaged := by decide
example : CommonAreaDuty.keepManagementRecords ∉ commonAreaDuties .selfManaged := by decide
```

</details>

> 第二十三条　对危险房屋实施拆除的，房屋所有权人应当委托具有相应资质的施工单位实施拆除。
> 未列入征收范围的危险房屋拆除后，原房屋所有权人按照原房屋用途申请重建，且重建不突破原有建筑基底、建筑高度和建筑面积，不减少相邻住宅房屋原有日照时间的，自然资源主管部门应当依法核发建设工程规划许可证或者乡村建设规划许可证。
> 原房屋所有权人申请领取建设工程规划许可证或者乡村建设规划许可证时，应当提交原土地使用权证或者使用土地的有关证明文件、建设工程设计方案或者农村住宅设计图件等材料。

[第 23 条 · 危险房屋拆除后重建的规划许可 · 查看 Lean 形式化](浙江省房屋使用安全管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险房屋拆除后重建的规划许可。原所有权人为未纳入征收的已拆除危险房屋按原用途申请，基底、高度和面积均不突破原有尺度，且不减少相邻住宅原有日照时间 -/
def meetsRebuildingConditions
    (demolishedDangerousHouse inExpropriation originalOwner sameUse : Bool)
    (oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight : Nat) : Prop :=
  demolishedDangerousHouse = true ∧ inExpropriation = false ∧
    originalOwner = true ∧ sameUse = true ∧
    newFootprint ≤ oldFootprint ∧ newHeight ≤ oldHeight ∧ newArea ≤ oldArea ∧
    oldSunlight ≤ newSunlight

theorem shorterSunlightDefeatsRebuildingConditions
    (oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight : Nat)
    (shorter : newSunlight < oldSunlight) :
    ¬ meetsRebuildingConditions true false true true
      oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight := by
  intro conditions
  exact (Nat.not_le_of_gt shorter) conditions.2.2.2.2.2.2.2

example : meetsRebuildingConditions true false true true 20 20 8 8 50 50 120 120 := by
  unfold meetsRebuildingConditions
  decide
example : ¬ meetsRebuildingConditions true false true true 20 20 8 8 50 51 120 120 := by
  unfold meetsRebuildingConditions
  decide
```

</details>

### [浙江省技术市场条例](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822)

索引公布日 2021-09-30，施行日 2021-09-30。

> 第七条　技术交易服务机构应当依法注册或者登记，国家对其资质另有规定的，从其规定。
> 技术交易服务机构应当遵循诚实信用的原则，依照法律、法规以及行业规范开展技术交易服务活动。

[第 7 条 · 技术交易服务机构的登记和特别资质要求 · 查看 Lean 形式化](浙江省技术市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术交易服务机构的登记和特别资质要求。依法注册或者登记可满足机构登记要求，国家另规定资质时还须符合特别资质要求。 -/
def agencyEntryRequirements (registered recorded specialRule qualified : Bool) : Bool :=
  (registered || recorded) && (!specialRule || qualified)

theorem specialQualificationRequired (registered recorded : Bool) :
    agencyEntryRequirements registered recorded true false = false := by
  simp [agencyEntryRequirements]

example : agencyEntryRequirements false true false false = true := by decide
example : agencyEntryRequirements false false true true = false := by decide
```

</details>

> 第十五条　本省实行技术合同认定登记制度。技术合同经认定登记后，当事人享受国家和本省规定的优惠待遇。未经认定登记或者不予认定的技术合同，不得享受国家和本省规定的优惠待遇。
> 技术交易当事人申请技术合同认定登记实行自愿原则。

[第 15 条 · 技术合同认定登记与规定优惠 · 查看 Lean 形式化](浙江省技术市场条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术合同认定登记与规定优惠。申请自愿，合同经过认定和登记才能获得本条规定的国家和本省优惠待遇。 -/
def contractPreference (recognized registered : Bool) : Bool :=
  recognized && registered

theorem recognitionStillRequiresRegistration (registered : Bool) :
    contractPreference true registered = registered := by
  simp [contractPreference]

example : contractPreference true true = true := by decide
example : contractPreference false true = false := by decide
```

</details>

### [浙江省推进长三角区域社会保障卡居民服务一卡通规定](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d)

索引公布日 2022-09-29，施行日 2022-10-01。

> 第十条　社会保障卡可以作为办理政务服务、公共服务以及住宿登记等事项的有效身份凭证，法律、行政法规另有规定的除外。

[第 10 条 · 第十条所列政务服务、公共服务及住宿登记 · 查看 Lean 形式化](浙江省推进长三角区域社会保障卡居民服务一卡通规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条所列政务服务、公共服务及住宿登记。持社会保障卡办理所列事项时，法律或行政法规另有规定的情形排除在一般许可之外 -/
inductive IdentityProcedure where
  | governmentService | publicService | lodgingRegistration

def generalIdentityPermission (_ : IdentityProcedure) (usesSocialSecurityCard lawException
    administrativeRegulationException : Bool) : Bool :=
  usesSocialSecurityCard && !lawException && !administrativeRegulationException

theorem listedIdentityUseAndExceptions (procedure : IdentityProcedure) :
    generalIdentityPermission procedure true false false = true ∧
    (∀ exception, generalIdentityPermission procedure true true exception = false) ∧
    (∀ exception, generalIdentityPermission procedure true exception true = false) := by
  refine ⟨rfl, ?_, ?_⟩
  · intro exception
    rfl
  · intro exception
    cases exception <;> rfl

example : generalIdentityPermission .lodgingRegistration true false false = true := rfl
example : generalIdentityPermission .governmentService true false true = false := rfl
example : generalIdentityPermission .publicService false false false = false := rfl
```

</details>

> 第十二条　长三角区域社会保障卡持卡人可以持加载交通联合一卡通功能的社会保障卡，乘坐公共汽车电车、轨道交通、轮渡等公共交通工具。

[第 12 条 · 第十二条所列公共交通 · 查看 Lean 形式化](浙江省推进长三角区域社会保障卡居民服务一卡通规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条所列公共交通。长三角区域社会保障卡持卡人可持加载交通联合一卡通功能的社会保障卡乘坐所列公共交通 -/
inductive ListedTransit where
  | busOrTrolleybus | rail | ferry

def transitPermission (_ : ListedTransit) (regionalHolder loadedFunction : Bool) : Bool :=
  regionalHolder && loadedFunction

theorem listedTransitRequiresHolderAndFunction (mode : ListedTransit)
    (regionalHolder loadedFunction : Bool)
    (permitted : transitPermission mode regionalHolder loadedFunction = true) :
    regionalHolder = true ∧ loadedFunction = true := by
  cases regionalHolder <;> cases loadedFunction <;> simp_all [transitPermission]

example : transitPermission .ferry true true = true := rfl
example : transitPermission .rail true false = false := rfl
example : transitPermission .busOrTrolleybus false true = false := rfl
```

</details>

### [浙江省政府非税收入管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第二十二条　除法定专项用途的政府非税收入实行专款专用的以外，政府非税收入实行收支脱钩管理，不得与执收单位支出挂钩。
> 政府非税收入执收费用纳入部门预算，执收单位不得在政府非税收入中坐支。

[第 22 条 · 政府非税收入的收支和执收费用管理 · 查看 Lean 形式化](浙江省政府非税收入管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府非税收入的收支和执收费用管理。法定专项用途收入实行专款专用，其他收入实行收支脱钩且不得与执收单位支出挂钩。执收费用纳入部门预算，执收单位不得坐支。 -/
def revenueManagementCompliant
    (statutorySpecialPurpose earmarked decoupled linkedToCollectorSpending
      collectionCostsBudgeted directlySpent : Bool) : Bool :=
  (if statutorySpecialPurpose then earmarked else decoupled && !linkedToCollectorSpending) &&
    collectionCostsBudgeted && !directlySpent

theorem statutorySpecialPurposeRequiresEarmarking
    (decoupled linkedToCollectorSpending collectionCostsBudgeted directlySpent : Bool) :
    revenueManagementCompliant true false decoupled linkedToCollectorSpending
      collectionCostsBudgeted directlySpent = false := rfl

example : revenueManagementCompliant true true false false true false = true := rfl
example : revenueManagementCompliant false false true true true false = false := rfl
example : revenueManagementCompliant false false true false true true = false := rfl
```

</details>

> 第二十七条　除省财政部门确定的印制企业外，任何单位和个人不得承印政府非税收入票据。
> 政府非税收入票据印制企业必须按照省财政部门批准的票据式样和数量印制；禁止向财政部门以外的任何单位和个人提供政府非税收入票据。

[第 27 条 · 政府非税收入票据承印及提供 · 查看 Lean 形式化](浙江省政府非税收入管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府非税收入票据承印及提供。仅省财政部门确定的企业可承印，承印须符合省财政部门批准的票据式样和数量，印制企业不得向财政部门以外的主体提供票据。 -/
def receiptPrintingCompliant
    (designatedByProvincialFinance approvedFormat approvedQuantity : Bool) : Bool :=
  designatedByProvincialFinance && approvedFormat && approvedQuantity

def printerSupplyCompliant (recipientIsFinanceDepartment : Bool) : Bool :=
  recipientIsFinanceDepartment

theorem approvedPrinterRequiresApprovedQuantity :
    receiptPrintingCompliant true true false = false := rfl

example : receiptPrintingCompliant true true true = true := rfl
example : receiptPrintingCompliant false true true = false := rfl
example : printerSupplyCompliant true = true := rfl
example : printerSupplyCompliant false = false := rfl
```

</details>

### [浙江省教育督导条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883)

索引公布日 2019-05-31，施行日 2019-09-01。

> 第二十条　督学有下列情形的，应当向教育督导机构申请回避：
> （一）与被督导单位主要负责人存在近亲属关系的；
> （二）配偶、父母或者子女在被督导单位就业或者就读的；
> （三）系被督导单位工作人员或者从被督导单位离职不满三年的；
> （四）可能影响客观公正实施教育督导其他情形的。
> 被督导单位发现督学存在前款规定情形的，应当向教育督导机构提出回避申请。
> 教育督导机构收到回避申请或者主动发现督学存在前款规定情形的，应当决定回避。

[第 20 条 · 督学的申请回避义务 · 查看 Lean 形式化](浙江省教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 督学的申请回避义务。近亲属、特定亲属就业或就读、任职或离职未满三年、公正性受影响风险中任一项触发义务。 -/
def mustRequestRecusal
    (closeRelativeOfHead familyWorksOrStudies currentlyEmployed : Bool)
    (completedYearsSinceLeaving : Option Nat) (otherFairnessRisk : Bool) : Bool :=
  closeRelativeOfHead || familyWorksOrStudies || currentlyEmployed ||
    (completedYearsSinceLeaving.any (fun years => years < 3)) || otherFairnessRisk

theorem threeYearsAloneDoesNotRequireRecusal :
    mustRequestRecusal false false false (some 3) false = false := by decide

example : mustRequestRecusal false false false (some 2) false = true := by decide
example : mustRequestRecusal false false false none false = false := by decide
example : mustRequestRecusal false true false (some 3) false = true := by decide
```

</details>

> 第二十八条　被督导单位对督导意见拒不整改或者整改不力的，教育督导机构应当给予通报批评，并向有关人民政府或者主管部门提出责任追究的建议；有关人民政府或者主管部门应当依法作出处分。

[第 28 条 · 拒不整改或整改不力时教育督导机构的措施 · 查看 Lean 形式化](浙江省教育督导条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不整改或整改不力时教育督导机构的措施。拒不整改或整改不力时，同时触发通报批评和向有关人民政府或者主管部门提出追责建议。 -/
structure CorrectionResponse where
  publicCriticism : Bool
  recommendAccountability : Bool
  deriving DecidableEq

def correctionResponse (refusedCorrection ineffectiveCorrection : Bool) : CorrectionResponse :=
  let triggered := refusedCorrection || ineffectiveCorrection
  ⟨triggered, triggered⟩

theorem ineffectiveCorrectionTriggersBothMeasures :
    correctionResponse false true = ⟨true, true⟩ := by decide

example : correctionResponse true false = ⟨true, true⟩ := by decide
example : correctionResponse false false = ⟨false, false⟩ := by decide
```

</details>

### [浙江省数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519)

索引公布日 2020-12-24，施行日 2021-03-01。

> 第三十七条　县级以上人民政府及其有关部门应当深化"最多跑一次"改革，按照整体智治的要求，推动数字技术与政府履职全面深度融合，推进政务服务、政府办公全流程网上办理、掌上办理，实现数据共享和业务协同，推进政府数字化转型。
> 前款规定以外的公共管理和服务机构，应当按照高水平推进省域治理现代化的要求，加强数字化建设和应用，提升治理效能。

[第 37 条 · 政务服务和政府办公全流程网上办理、掌上办理 · 查看 Lean 形式化](浙江省数字经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务和政府办公全流程网上办理、掌上办理。县级以上人民政府及其有关部门推进两类业务的网上和掌上办理，其他公共管理和服务机构负有加强数字化建设和应用的要求 -/
inductive PublicInstitution where
  | countyOrHigherGovernment
  | departmentOfCountyOrHigherGovernment
  | otherPublicManagementOrServiceInstitution
  deriving DecidableEq

def promotesOnlineAndMobileGovernmentWork : PublicInstitution → Bool
  | .countyOrHigherGovernment | .departmentOfCountyOrHigherGovernment => true
  | .otherPublicManagementOrServiceInstitution => false

def strengthensDigitalConstructionAndUseUnderSecondParagraph (institution : PublicInstitution) : Bool :=
  institution == .otherPublicManagementOrServiceInstitution

theorem digitalDutiesByInstitution :
    promotesOnlineAndMobileGovernmentWork .departmentOfCountyOrHigherGovernment = true ∧
    strengthensDigitalConstructionAndUseUnderSecondParagraph .otherPublicManagementOrServiceInstitution = true := by decide

example : promotesOnlineAndMobileGovernmentWork .countyOrHigherGovernment = true := by decide
example : promotesOnlineAndMobileGovernmentWork .otherPublicManagementOrServiceInstitution = false := by decide
```

</details>

> 第五十八条　促进数字经济发展工作中出现失误，但同时符合下列条件的，对有关单位和个人不作负面评价：
> （一）符合国家和省确定的改革方向；
> （二）未违反法律、法规禁止性、义务性规定；
> （三）决策程序符合法律、法规规定；
> （四）勤勉尽责、未牟取私利；
> （五）主动挽回损失、消除不良影响或者有效阻止危害结果发生。

[第 58 条 · 促进数字经济发展工作失误的评价 · 查看 Lean 形式化](浙江省数字经济促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 促进数字经济发展工作失误的评价。工作出现失误且各项条件同时满足时不作负面评价，第五项允许三种替代条件 -/
structure DigitalReformEvaluation where
  mistakeInPromotionWork : Bool
  followsNationalAndProvincialReformDirection : Bool
  respectsProhibitionsAndObligations : Bool
  lawfulDecisionProcedure : Bool
  diligent : Bool
  noPrivateGain : Bool
  activelyRecoveredLoss : Bool
  eliminatedAdverseImpact : Bool
  effectivelyPreventedHarm : Bool

def noNegativeEvaluation (facts : DigitalReformEvaluation) : Bool :=
  facts.mistakeInPromotionWork && facts.followsNationalAndProvincialReformDirection &&
  facts.respectsProhibitionsAndObligations && facts.lawfulDecisionProcedure &&
  facts.diligent && facts.noPrivateGain &&
  (facts.activelyRecoveredLoss || facts.eliminatedAdverseImpact || facts.effectivelyPreventedHarm)

theorem preventedHarmSatisfiesFinalCondition (recovered eliminated : Bool) :
    noNegativeEvaluation ⟨true, true, true, true, true, true, recovered, eliminated, true⟩ = true := by
  cases recovered <;> cases eliminated <;> decide

example : noNegativeEvaluation ⟨true, true, true, true, true, true, false, true, false⟩ = true := by decide
example : noNegativeEvaluation ⟨true, true, true, true, true, false, true, true, true⟩ = false := by decide
```

</details>

### [浙江省文物保护管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d)

索引公布日 2014-11-28。

> 第二十五条　非国有不可移动文物由所有人负责修缮、保养并承担相关费用。
> 非国有不可移动文物有损毁危险，所有人难以承担修缮义务的，可以向县级以上人民政府申请修缮资助，县级以上人民政府应当予以资助；所有人有能力承担修缮资金而拒不履行修缮义务的，所在地人民政府应当组织抢救修缮，所需费用由所有人承担。
> 非国有不可移动文物所有人转让非国有不可移动文物的，所在地人民政府可以优先购买，购买条件由双方协商确定。

[第 25 条 · 非国有不可移动文物的危险修缮 · 查看 Lean 形式化](浙江省文物保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有不可移动文物的危险修缮。有损毁危险且所有人难以承担修缮义务时，可以申请资助。能够承担修缮资金但拒不修缮时，由所在地政府组织抢救修缮，费用由所有人负担。 -/
def repairAidMayBeRequested (damageRisk ownerStruggles : Bool) : Bool :=
  damageRisk && ownerStruggles

def rescueRepairAtOwnersCost (damageRisk ownerCanFund ownerRefuses : Bool) : Bool :=
  damageRisk && ownerCanFund && ownerRefuses

theorem refusalTriggersRescue (refuses : Bool) :
    rescueRepairAtOwnersCost true true refuses = refuses := by
  cases refuses <;> rfl

example : repairAidMayBeRequested true true = true := rfl
example : repairAidMayBeRequested false true = false := rfl
example : rescueRepairAtOwnersCost true true true = true := rfl
example : rescueRepairAtOwnersCost true false true = false := rfl
```

</details>

> 第四十五条　国有文物保护单位在保证文物安全的前提下，可以向公众开放，其事业性收入用于文物保护事业。
> 对具有重要价值的国有文物保护单位实行旅游者、利用者容量控制制度。

[第 45 条 · 国有文物保护单位的开放及容量管理 · 查看 Lean 形式化](浙江省文物保护管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有文物保护单位的开放及容量管理。在保证文物安全时可以向公众开放国有文物保护单位，其事业性收入用于文物保护事业。具有重要价值的国有文物保护单位实行容量控制。 -/
def publicOpeningPermitted (stateOwned safetyEnsured : Bool) : Bool :=
  stateOwned && safetyEnsured

def visitorCapacityControlRequired (stateOwned significantValue : Bool) : Bool :=
  stateOwned && significantValue

theorem capacityControlWithUnsafeOpening (significantValue : Bool)
    (h : significantValue = true) :
    visitorCapacityControlRequired true significantValue = true ∧
    publicOpeningPermitted true false = false := by
  subst significantValue
  exact ⟨rfl, rfl⟩

example : publicOpeningPermitted true true = true := rfl
example : publicOpeningPermitted true false = false := rfl
example : visitorCapacityControlRequired true true = true := rfl
example : visitorCapacityControlRequired true false = false := rfl
```

</details>

### [浙江省旅游条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef)

索引公布日 2025-07-31，施行日 2025-10-01。

> 第三十条　公益性的博物馆、美术馆、纪念馆、非物质文化遗产馆等场所可以制定讲解制度，对馆内讲解活动进行规范和管理，无特殊理由不得拒绝非馆方人员开展讲解活动。

[第 30 条 · 公益性场馆拒绝非馆方人员讲解的限制 · 查看 Lean 形式化](浙江省旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性场馆拒绝非馆方人员讲解的限制。讲解制度可以用于规范活动，但拒绝非馆方人员讲解须有特殊理由 -/
def guideRefusalProhibited (publicInterestVenue outsideGuide specialReason : Bool) : Bool :=
  publicInterestVenue && outsideGuide && !specialReason

theorem unprohibitedOutsideGuideRefusalRequiresSpecialReason (specialReason : Bool)
    (h : guideRefusalProhibited true true specialReason = false) :
    specialReason = true := by
  cases specialReason <;> simp [guideRefusalProhibited] at h ⊢

example : guideRefusalProhibited true true false = true := by decide
example : guideRefusalProhibited true true true = false := by decide
```

</details>

> 第三十四条　景区为旅游者提供摆渡车等有偿交通运输服务的，除客观条件限制外，还应当提供其他合理通行方式选择，并明示路线、路程和所需时间等信息。
> 景区应当完善摆渡车运行方案，根据景区道路情况确定合适车型，兼顾行人的游览体验。

[第 34 条 · 景区内有偿交通的替代通行及信息义务 · 查看 Lean 形式化](浙江省旅游条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区内有偿交通的替代通行及信息义务。景区提供有偿交通且无客观条件限制时，应提供其他合理通行方式并明示路线、路程和所需时间 -/
def paidTransportDutyMet
    (paidTransport objectiveLimit reasonableAlternative route distance travelTime : Bool) : Bool :=
  !(paidTransport && !objectiveLimit) || (reasonableAlternative && route && distance && travelTime)

theorem missingTravelTimeFailsPaidTransportDuty (alternative route distance : Bool) :
    paidTransportDutyMet true false alternative route distance false = false := by
  cases alternative <;> cases route <;> cases distance <;> decide

example : paidTransportDutyMet true false true true true true = true := by decide
example : paidTransportDutyMet true false true true true false = false := by decide
example : paidTransportDutyMet true true false false false false = true := by decide
```

</details>

### [浙江省无线电管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第六条　单位或者个人需要使用无线电频率的，应当依照《中华人民共和国无线电管理条例》规定的条件和程序，向国家或者省无线电管理机构申请取得无线电频率使用许可。法律、行政法规规定不需要取得无线电频率使用许可的除外。

[第 6 条 · 第六条频率使用许可及法定例外 · 查看 Lean 形式化](浙江省无线电管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条频率使用许可及法定例外。单位或个人需要使用无线电频率且无法律、行政法规规定的免许可情形时，应按规定向国家或省无线电管理机构申请取得许可。 -/
def frequencyLicenseRequired (needsUse statutoryExemption : Bool) : Bool :=
  needsUse && !statutoryExemption

theorem statutoryExemptionDisappliesFrequencyLicenseDuty (needsUse : Bool) :
    frequencyLicenseRequired needsUse true = false := by
  cases needsUse <;> rfl

example : frequencyLicenseRequired true false = true := by decide
example : frequencyLicenseRequired true true = false := by decide
example : frequencyLicenseRequired false false = false := by decide
```

</details>

> 第十三条　电子商务经营者销售依法应当取得型号核准的无线电发射设备的，鼓励其在产品信息页面的显著位置持续公示无线电发射设备型号核准代码；销售微功率短距离无线电发射设备的，鼓励其在产品信息页面的显著位置明确标注产品符合国家微功率短距离无线电发射设备目录和技术要求的具体类别和使用场景。

[第 13 条 · 第十三条电子商务经营者的公示鼓励 · 查看 Lean 形式化](浙江省无线电管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条电子商务经营者的公示鼓励。两类商品分别对应型号核准代码的持续显著公示，以及适用目录和技术要求的具体类别、使用场景的显著标注。 -/
def transmitterDisclosureEncouragement
    (ecommerceOperator sellsApprovalRequired sellsShortRangeLowPower : Bool) :
    Bool × Bool :=
  (ecommerceOperator && sellsApprovalRequired,
    ecommerceOperator && sellsShortRangeLowPower)

theorem bothProductCategoriesTriggerBothDisclosureEncouragements :
    transmitterDisclosureEncouragement true true true = (true, true) := rfl

example : transmitterDisclosureEncouragement true true false = (true, false) := by decide
example : transmitterDisclosureEncouragement true false true = (false, true) := by decide
example : transmitterDisclosureEncouragement false true true = (false, false) := by decide
```

</details>

### [浙江省曹娥江流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第十三条　曹娥江流域水环境重点保护区内禁止下列行为：
> （一）向水体或者岸坡倾倒、抛撒、堆放、排放、掩埋工业废物、建筑垃圾、生活垃圾、动物尸体、泥浆等废弃物；
> （二）新建、扩建排放生产性污染物的工业类建设项目；
> （三）新建、扩建畜禽养殖场、养殖小区；
> （四）新建、扩建排污口或者私设暗管偷排污染物；
> （五）在河道内洗砂、种植农作物、进行投饵式水产养殖;
> （六）法律、法规禁止的其他行为。
> 曹娥江流域水环境重点保护区内已建成的化工、医药（原料药及中间体）、印染、电镀、造纸等工业类重污染企业，由县级以上人民政府责令限期转型改造或者关闭、搬迁；其他排放水污染物的工业企业限期纳管。已建的排污口应当限期整治。已建成的畜禽养殖场、养殖小区应当限期搬迁或者关闭。
> 曹娥江流域内其他区域新建、扩建畜禽养殖场、养殖小区的，应当配套建设畜禽排泄物和污水处理设施，依法经过环境影响评价、申领《排污许可证》，并达标排放。流域内其他区域的河道设置、扩大排污口应当严格控制。

[第 13 条 · 第三款第一句 · 查看 Lean 形式化](浙江省曹娥江流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款第一句。流域内重点保护区以外新建、扩建畜禽养殖场或养殖小区，须配套建设处理设施、依法经过环评、申领排污许可证并达标排放 -/
inductive LivestockProject where
  | newFarm | expandedFarm | newCommunity | expandedCommunity | other
  deriving DecidableEq

def otherAreaLivestockCovered (inBasin inKeyZone : Bool) (project : LivestockProject) : Bool :=
  inBasin && !inKeyZone && project != .other

def otherAreaLivestockMeetsRequirements
    (handlingFacilities environmentalAssessment permitApplication compliantDischarge : Bool) : Bool :=
  handlingFacilities && environmentalAssessment && permitApplication && compliantDischarge

theorem otherAreaLivestockRequiresPermit
    (facilities assessment discharge : Bool) :
    otherAreaLivestockMeetsRequirements facilities assessment false discharge = false := by
  simp [otherAreaLivestockMeetsRequirements]

example : otherAreaLivestockCovered true false .expandedCommunity = true := by decide
example : otherAreaLivestockCovered true true .expandedCommunity = false := by decide
example : otherAreaLivestockMeetsRequirements true true true true = true := by decide
example : otherAreaLivestockMeetsRequirements true true false true = false := by decide
```

</details>

> 第三十一条　建立曹娥江流域水环境保护信息公开制度。
> 曹娥江流域水质和水量状况、企业超标排放和违法行为查处、重大水污染事故的调查处理、排污权交易及曹娥江流域水环境保护规划实施进展、有关主管部门和地区的水环境保护工作考核结果等信息，由绍兴市曹娥江保护管理机构或者其他有关主管部门，依据各自职责在门户网站或者通过其他公共媒体及时向社会公开，接受社会监督。

[第 31 条 · 第二款公开渠道与时限 · 查看 Lean 形式化](浙江省曹娥江流域水环境保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款公开渠道与时限。相关机构或者主管部门依各自职责及时在门户网站或其他公共媒体公开所列信息 -/
def meetsDisclosureRequirements (portal otherPublicMedia prompt : Bool) : Bool :=
  (portal || otherPublicMedia) && prompt

theorem publicationMustBePrompt (portal otherPublicMedia : Bool) :
    meetsDisclosureRequirements portal otherPublicMedia false = false := by
  simp [meetsDisclosureRequirements]

example : meetsDisclosureRequirements false true true = true := by decide
example : meetsDisclosureRequirements true false false = false := by decide
example : meetsDisclosureRequirements false false true = false := by decide
```

</details>

### [浙江省未成年人保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a)

索引公布日 2024-11-27，施行日 2025-01-01。

> 第十一条　未成年人的父母外出务工、经商的，鼓励携未成年子女共同生活或者一方留家照料未成年子女。
> 未成年人的父母或者其他监护人因外出务工、经商等原因不能完全履行监护职责超过国家和省规定期限的，应当依法委托具有照护能力的完全民事行为能力人代为照护，并与未成年人、被委托人至少每周联系和交流一次，及时向学校、幼儿园和村（居）民委员会了解未成年人的生活、学习、心理等情况，给予未成年人亲情关爱。

[第 11 条 · 第二款的委托资格及每周联系 · 查看 Lean 形式化](浙江省未成年人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的委托资格及每周联系。超出规定期限而不能完全履行监护职责时，受托人须具照护能力和完全民事行为能力，对未成年人及被委托人每周各至少联系交流一次。 -/
def delegationAndContactMet (beyondLimit canCare fullCivilCapacity : Bool)
    (contactsWithChild contactsWithCarer : Nat) : Bool :=
  !beyondLimit || (canCare && fullCivilCapacity &&
    decide (1 ≤ contactsWithChild) && decide (1 ≤ contactsWithCarer))

theorem delegationAndWeeklyContactMet
    (childContacts carerContacts : Nat)
    (childWeekly : 1 ≤ childContacts) (carerWeekly : 1 ≤ carerContacts) :
    delegationAndContactMet true true true childContacts carerContacts = true := by
  simp [delegationAndContactMet, childWeekly, carerWeekly]

example : delegationAndContactMet true true true 1 2 = true := by decide
example : delegationAndContactMet true true true 1 0 = false := by decide
example : delegationAndContactMet true true false 1 1 = false := by decide
```

</details>

> 第三十六条　剧本娱乐经营场所使用的剧本脚本应当设置适龄提示，标明适龄范围。
> 剧本娱乐经营场所设置的场景不适宜未成年人的，经营者应当在显著位置予以提示，并不得允许未成年人进入。
> 除国家法定节假日、休息日和寒暑假期外，剧本娱乐经营场所不得向未成年人提供剧本娱乐活动。

[第 36 条 · 不适宜场景和活动日期限制 · 查看 Lean 形式化](浙江省未成年人保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不适宜场景和活动日期限制。未成年人不得进入不适宜场景，且提供活动受法定节假日、休息日或寒暑假期的日期限制。 -/
def passesScriptEntertainmentRestrictions (unsuitableScene statutoryHoliday restDay schoolVacation : Bool) :
    Bool :=
  !unsuitableScene && (statutoryHoliday || restDay || schoolVacation)

theorem unsuitableSceneBarsParticipation (holiday restDay vacation : Bool) :
    passesScriptEntertainmentRestrictions true holiday restDay vacation = false := by
  simp [passesScriptEntertainmentRestrictions]

example : passesScriptEntertainmentRestrictions false false true false = true := by decide
example : passesScriptEntertainmentRestrictions false false false false = false := by decide
example : passesScriptEntertainmentRestrictions true true false false = false := by decide
```

</details>

### [浙江省机关运行保障工作条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b)

索引公布日 2023-11-24，施行日 2024-01-01。

> 第十九条　县级以上人民政府机关事务主管部门按照规定职责统一组织实施的机关用地规划利用、办公用房和周转住房配置及维修、公务用车配备及更新、办公区后勤服务、节能管理等机关运行保障事项，所需经费纳入本级机关事务主管部门的部门预算，并根据实际需求安排使用。

[第 19 条 · 本级机关事务主管部门部门预算 · 查看 Lean 形式化](浙江省机关运行保障工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级机关事务主管部门部门预算。县级以上主管部门按职责统一实施机关运行保障事项时，相应经费纳入本级部门预算，并按实际需求安排使用。 -/
def DepartmentBudgetTrigger (countyOrAbove prescribedDuty unifiedImplementation supportMatter : Bool) : Prop :=
  countyOrAbove = true ∧ prescribedDuty = true ∧ unifiedImplementation = true ∧ supportMatter = true

theorem no_unified_implementation_no_budget_trigger (supportMatter : Bool) :
    ¬ DepartmentBudgetTrigger true true false supportMatter := by
  intro qualifying
  exact Bool.noConfusion qualifying.2.2.1

example : DepartmentBudgetTrigger true true true true := by
  unfold DepartmentBudgetTrigger
  decide

example : ¬ DepartmentBudgetTrigger false true true true := by
  unfold DepartmentBudgetTrigger
  decide
```

</details>

> 第四十一条　县级以上人民政府机关事务主管部门、其他有关部门及其工作人员在机关运行保障工作中有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对负有责任的领导人员和其他直接责任人员依法给予处理。

[第 41 条 · 机关运行保障工作中的人员责任 · 查看 Lean 形式化](浙江省机关运行保障工作条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关运行保障工作中的人员责任。由有权机关依法处理负有责任的领导人员及其他直接责任人员。触发事由包括滥用职权、玩忽职守和徇私舞弊。 -/
def HandlingTrigger (coveredWork abuse neglect favoritism responsibleLeader otherDirectlyResponsible : Bool) : Prop :=
  coveredWork = true ∧ (abuse = true ∨ neglect = true ∨ favoritism = true) ∧
    (responsibleLeader = true ∨ otherDirectlyResponsible = true)

theorem misconduct_does_not_remove_responsibility_condition (neglect favoritism : Bool) :
    ¬ HandlingTrigger true true neglect favoritism false false := by
  intro qualifying
  rcases qualifying.2.2 with leader | directlyResponsible
  · exact Bool.noConfusion leader
  · exact Bool.noConfusion directlyResponsible

example : HandlingTrigger true false false true false true := by
  unfold HandlingTrigger
  decide

example : ¬ HandlingTrigger true false false false true false := by
  unfold HandlingTrigger
  decide
```

</details>

### [浙江省机动车排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十六条　机动车排气污染检测机构应当具备下列条件，并与生态环境主管部门实现信息联网：
> （一）具有法人资格；
> （二）场所、设备、人员符合国家和省有关标准和规范要求；
> （三）经市场监督管理部门计量认证合格。
> 对具备前款规定条件的机动车排气污染检测机构，生态环境主管部门应当与其联网，并通过政府门户网站向社会公布已联网的本地机动车排气污染检测机构的名称、地址、咨询电话等相关信息。

[第 16 条 · 机动车排气污染检测机构的接入条件 · 查看 Lean 形式化](浙江省机动车排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车排气污染检测机构的接入条件。法人资格、场所设备人员符合规范、计量认证合格三项均具备时，触发主管部门联网义务。 -/
def connectionDuty (legalPerson compliantSiteEquipmentStaff certified : Bool) : Bool :=
  legalPerson && compliantSiteEquipmentStaff && certified

theorem noCertificationNoConnectionDuty (legalPerson compliantSiteEquipmentStaff : Bool) :
    connectionDuty legalPerson compliantSiteEquipmentStaff false = false := by
  simp [connectionDuty]

example : connectionDuty true true true = true := rfl

example : connectionDuty true false true = false := rfl
```

</details>

> 第十九条　营运机动车经排气污染检测机构检测合格的，营运车辆综合性能检验机构在规定检验期限内不得对其污染物排放状况重复进行收费检测。

[第 19 条 · 营运车辆的重复收费排放检测 · 查看 Lean 形式化](浙江省机动车排气污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营运车辆的重复收费排放检测。检测机构检测合格的营运机动车，在规定检验期限内受到综合性能检验机构重复收费检测限制。输入限定为该机构拟作的污染物排放检测。 -/
def repeatFeeBan (operatingVehicle passedEmissionTest withinPeriod repeatTest feeCharged : Bool) : Bool :=
  operatingVehicle && passedEmissionTest && withinPeriod && repeatTest && feeCharged

theorem outsidePeriodNoRepeatFeeBan (operatingVehicle passedEmissionTest repeatTest feeCharged : Bool) :
    repeatFeeBan operatingVehicle passedEmissionTest false repeatTest feeCharged = false := by
  simp [repeatFeeBan]

example : repeatFeeBan true true true true true = true := rfl

example : repeatFeeBan true true true true false = false := rfl
```

</details>

### [浙江省村民委员会选举办法](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f)

索引公布日 2025-11-26，施行日 2025-11-26。

> 第十三条　村民委员会选举前，应当对下列人员进行登记，列入选民名单：
> （一）户籍在本村并且在本村居住的村民；
> （二）户籍在本村，不在本村居住，本人表示参加选举的村民；
> （三）户籍不在本村，在本村居住一年以上或者在本村从事村务工作一年以上，本人申请参加选举，并经村民会议或者村民代表会议同意参加选举的公民。
> 已在户籍所在村或者居住村、工作所在村登记为选民的，不得再参加其他地方村民委员会的选举。

[第 13 条 · 三类选民登记及异地重复参选限制 · 查看 Lean 形式化](浙江省村民委员会选举办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类选民登记及异地重复参选限制。区分本村户籍居住、本村户籍外居且表示参加、外村户籍满足居住或村务年限并申请且获同意，并检查异地登记 -/
def registration (localHousehold localResident expressedIntent : Bool)
    (residenceYears villageWorkYears : Nat)
    (applied villageMeetingConsent representativeMeetingConsent registeredElsewhere : Bool) : Bool :=
  !registeredElsewhere &&
    (if localHousehold then localResident || expressedIntent
     else (decide (1 ≤ residenceYears) || decide (1 ≤ villageWorkYears)) &&
       applied && (villageMeetingConsent || representativeMeetingConsent))

theorem nonlocalRegistrationRequiresOneYear (residenceYears villageWorkYears : Nat) :
    registration false false false residenceYears villageWorkYears true false true false =
      (decide (1 ≤ residenceYears) || decide (1 ≤ villageWorkYears)) := by
  simp [registration]

example : registration false false false 0 1 true true false false = true := rfl
example : registration false false false 1 0 true true false true = false := rfl
```

</details>

> 第二十八条　经另行选举，应选职位仍未选足，但村民委员会成员已选足三人，不足职位可以空缺。主任未选出的，由副主任主持工作。主任、副主任都未选出的，由村民代表会议在当选的委员中推选一人主持工作。

[第 28 条 · 另行选举后职位仍未选足 · 查看 Lean 形式化](浙江省村民委员会选举办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 另行选举后职位仍未选足。成员达到三人时不足职位可以空缺，主任空缺由副主任主持，两职皆空缺由村民代表会议从当选委员中推选 -/
def mayLeaveVacancy (elected : Nat) : Bool :=
  decide (3 ≤ elected)

inductive PresidingArrangement where
  | electedDirector
  | deputyPresides
  | representativesSelectElectedMember

def presidingArrangement (directorElected deputyElected : Bool) : PresidingArrangement :=
  if directorElected then .electedDirector
  else if deputyElected then .deputyPresides
  else .representativesSelectElectedMember

theorem representativesSelectWhenBothOfficesVacant (elected : Nat) (minimum : 3 ≤ elected) :
    mayLeaveVacancy elected = true ∧
    presidingArrangement false false = .representativesSelectElectedMember := by
  simp [mayLeaveVacancy, minimum, presidingArrangement]

example : mayLeaveVacancy 3 = true := rfl
example : mayLeaveVacancy 2 = false := rfl
example : presidingArrangement false true = .deputyPresides := rfl
```

</details>

### [浙江省村经济合作社组织条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b)

索引公布日 2020-07-31，施行日 2020-07-31。

> 第二十条　村经济合作社应当编制社员名册，经公示无异议或者异议不成立的，报乡镇人民政府和县级人民政府农业农村主管部门备案。

[第 20 条 · 全条 · 查看 Lean 形式化](浙江省村经济合作社组织条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。合作社应编制社员名册，公示无异议或者异议不成立后，报乡镇人民政府和县级人民政府农业农村主管部门备案。 -/
inductive RosterNoticeResult where
  | awaitingResult
  | noObjection
  | objectionRejected
  | objectionEstablished
  deriving DecidableEq

def RosterFilingTriggered (result : RosterNoticeResult) : Prop :=
  result = .noObjection ∨ result = .objectionRejected

def RequiredRosterFilings (result : RosterNoticeResult) : Prop × Prop :=
  (RosterFilingTriggered result, RosterFilingTriggered result)

theorem rejectedObjectionRequiresBothFilings :
    (RequiredRosterFilings .objectionRejected).1 ∧
      (RequiredRosterFilings .objectionRejected).2 := by
  simp [RequiredRosterFilings, RosterFilingTriggered]

example : (RequiredRosterFilings .noObjection).1 := by
  simp [RequiredRosterFilings, RosterFilingTriggered]

example : ¬ (RequiredRosterFilings .objectionEstablished).2 := by
  simp [RequiredRosterFilings, RosterFilingTriggered]
```

</details>

> 第二十六条　社员（代表）大会每年至少召开一次。有十分之一以上有选举权的社员提议或者社管会、社监会提议，应当召开临时社员（代表）大会。

[第 26 条 · 全条 · 查看 Lean 形式化](浙江省村经济合作社组织条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。社员（代表）大会每年至少召开一次；有十分之一以上有选举权的社员提议，或者社管会、社监会提议，应召开临时大会。 -/
def MeetsAnnualMeetingMinimum (meetings : Nat) : Prop :=
  1 ≤ meetings

def SpecialMeetingRequired
    (votingMembers supportingMembers : Nat) (managementProposal supervisionProposal : Prop) :
    Prop :=
  (0 < supportingMembers ∧ votingMembers ≤ 10 * supportingMembers) ∨
    managementProposal ∨ supervisionProposal

theorem exactTenthTriggersSpecialMeeting (supportingMembers : Nat)
    (positive : 0 < supportingMembers) :
    SpecialMeetingRequired (10 * supportingMembers) supportingMembers False False :=
  Or.inl ⟨positive, Nat.le_refl _⟩

example : MeetsAnnualMeetingMinimum 1 := by simp [MeetsAnnualMeetingMinimum]

example : ¬ MeetsAnnualMeetingMinimum 0 := by simp [MeetsAnnualMeetingMinimum]

example : SpecialMeetingRequired 100 0 False True := by
  simp [SpecialMeetingRequired]

example : ¬ SpecialMeetingRequired 101 10 False False := by
  simp [SpecialMeetingRequired]
```

</details>

### [浙江省松材线虫病防治条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139)

索引公布日 2017-11-30，施行日 2017-11-30。

> 第五条　县级以上人民政府林业行政主管部门（以下简称林业行政主管部门）主管本行政区域内的松材线虫病防治工作。
> 住房和城乡建设（园林）、交通运输、民航、铁路、广播电影电视、工商、出入境检验检疫、电力、通信、邮政等部门和单位按照各自职责做好松材线虫病防治与检疫管理的相关工作。

[第 5 条 · 行政区域内主管与部门分工 · 查看 Lean 形式化](浙江省松材线虫病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域内主管与部门分工。县级以上人民政府林业主管部门承担本行政区域内的主管职责，第二款列举的相关部门和单位按各自职责开展相关工作。 -/
def forestryLeadResponsibility (forestryDepartment countyOrHigher withinTerritory : Bool) : Bool :=
  forestryDepartment && countyOrHigher && withinTerritory

theorem forestryLeadRequiresLocalScope (forestryDepartment countyOrHigher : Bool) :
    forestryLeadResponsibility forestryDepartment countyOrHigher false = false := by
  cases forestryDepartment <;> cases countyOrHigher <;> rfl

example : forestryLeadResponsibility true true true = true := by decide
example : forestryLeadResponsibility true false true = false := by decide
```

</details>

> 第六条　省、市、县（区）森林病虫害防治检疫机构（以下简称防治检疫机构）具体负责本行政区域内松材线虫病的检疫、检查、疫情监测、除治方案设计与技术指导以及相关监督管理工作。

[第 6 条 · 相关监督管理的机构与辖区 · 查看 Lean 形式化](浙江省松材线虫病防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关监督管理的机构与辖区。省、市、县（区）的防治检疫机构具体负责本行政区域内相关监督管理工作。 -/
inductive InstitutionLevel where
  | province | municipality | countyOrDistrict | other

def localInstitutionSupervision (level : InstitutionLevel)
    (designatedInstitution withinTerritory : Bool) : Bool :=
  match level with
  | .province | .municipality | .countyOrDistrict => designatedInstitution && withinTerritory
  | .other => false

theorem countyInstitutionSupervisionBounded :
    localInstitutionSupervision .countyOrDistrict true true = true ∧
    localInstitutionSupervision .countyOrDistrict true false = false := ⟨rfl, rfl⟩

example : localInstitutionSupervision .province true true = true := by decide
example : localInstitutionSupervision .municipality false true = false := by decide
```

</details>

### [浙江省标准化条例](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5)

索引公布日 2021-07-30，施行日 2021-10-01。

> 第四十一条　县级以上人民政府标准化主管部门和其他有关主管部门，应当依法加强对企业履行标准自我声明公开义务的监督检查；发现企业有未履行标准自我声明公开义务，自我声明公开的企业标准虚假、无效或者低于强制性标准等情形的，可以通过发送警示函、约谈等方式，督促其整改。

[第 41 条 · 县级以上政府标准化主管部门和其他有关主管部门监督企业自我声明公开 · 查看 Lean 形式化](浙江省标准化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府标准化主管部门和其他有关主管部门监督企业自我声明公开。警示函、约谈等督促整改可基于未履行公开义务、公开标准虚假、无效、低于强制性标准或其他适用情形。 -/
def article41MayUrgeCorrection
    (eligibleAuthority nonDisclosure falseStandard invalidStandard belowMandatory otherApplicable : Bool) : Bool :=
  eligibleAuthority && (nonDisclosure || falseStandard || invalidStandard || belowMandatory || otherApplicable)

theorem article41_below_mandatory_standard_suffices :
    article41MayUrgeCorrection true false false false true false = true := by decide

example : article41MayUrgeCorrection true true false false false false = true := by decide
example : article41MayUrgeCorrection true false false false false false = false := by decide
```

</details>

> 第五十九条　在农业、美丽乡村建设、基层治理等地域性强的领域需要统一技术要求，尚不具备制定地方标准条件的，可以由县级人民政府标准化主管部门制定地方技术性规范。
> 地方技术性规范的制定、实施及其监督管理与服务，参照本条例关于地方标准的规定执行。

[第 59 条 · 地方技术性规范制定 · 查看 Lean 形式化](浙江省标准化条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方技术性规范制定。县级政府标准化主管部门对地域性强领域确需统一技术要求且尚不具备地方标准制定条件的情形，可以制定地方技术性规范。 -/
def article59MayIssueSpecification
    (countyStandardsAuthority regionSpecific needUniformRequirements localStandardReady : Bool) : Bool :=
  countyStandardsAuthority && regionSpecific && needUniformRequirements && !localStandardReady

theorem article59_local_standard_readiness_excludes_specification :
    article59MayIssueSpecification true true true true = false := by decide

example : article59MayIssueSpecification true true true false = true := by decide
example : article59MayIssueSpecification true true false false = false := by decide
```

</details>

### [浙江省档案条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第十一条　机关、团体、企业事业单位以及其他组织应当确定档案机构或者指定档案工作人员，具体负责指导本单位相关材料的形成、积累、整理和归档，统一管理本单位的档案，按照规定向有关档案馆移交档案，并监督和指导所属单位的档案工作。
> 省级机关根据档案管理需要，在职责范围内指导本系统的档案业务工作。

[第 11 条 · 档案机构或工作人员的确定 · 查看 Lean 形式化](浙江省档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案机构或工作人员的确定。组织应当确定档案机构或指定档案工作人员，由其负责指导材料归档、统一管理档案、按规定移交档案，并监督指导所属单位档案工作。 -/
def archiveResponsibilityAssigned (officeEstablished staffDesignated : Bool) : Bool :=
  officeEstablished || staffDesignated

theorem staff_designation_suffices_without_archive_office (staff : Bool) :
    archiveResponsibilityAssigned false staff = true ↔ staff = true := by
  cases staff <;> decide

example : archiveResponsibilityAssigned true false = true := by decide
example : archiveResponsibilityAssigned false false = false := by decide
```

</details>

> 第十六条　按照国家规定应当形成档案的机关、团体、企业事业单位以及其他组织，应当建立档案工作责任制，完善单位主要负责人承担档案完整与安全第一责任人职责相关制度，建立健全档案管理制度，明确档案收集、整理、保护、利用工作责任，提高本单位档案管理水平。

[第 16 条 · 应当形成档案的单位的内部管理制度 · 查看 Lean 形式化](浙江省档案条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应当形成档案的单位的内部管理制度。有法定档案形成要求的组织须建立档案工作责任制，完善主要负责人承担完整与安全第一责任的相关制度，健全档案管理制度，明确收集、整理、保护、利用责任。 -/
def archiveSystemRequirementsMet (mustCreateArchives responsibilitySystem headResponsibility
    managementSystem collection sorting protection use : Bool) : Bool :=
  !mustCreateArchives || (responsibilitySystem && headResponsibility && managementSystem &&
    collection && sorting && protection && use)

theorem archive_system_requires_all_four_work_assignments
    (collection sorting protection use : Bool) :
    archiveSystemRequirementsMet true true true true collection sorting protection use = true ↔
      collection = true ∧ sorting = true ∧ protection = true ∧ use = true := by
  cases collection <;> cases sorting <;> cases protection <;> cases use <;> decide

example : archiveSystemRequirementsMet true true true true true true true true = true := by decide
example : archiveSystemRequirementsMet true true true true true true true false = false := by decide
```

</details>

### [浙江省检验机构管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第九条　检验机构符合下列条件的，应当予以计量认证合格：
> （一）依法设立的法人组织或者其分支机构；
> （二）有规范的名称；
> （三）有明确的检验服务项目；
> （四）有具备相应专业知识和技能的管理人员、检验人员；
> （五）有检验服务活动所必需的场所、工作环境和设施、仪器设备；
> （六）有与检验服务活动相适应的管理体系；
> （七）法律、行政法规规定的其他条件。

[第 9 条 · 检验机构计量认证条件 · 查看 Lean 形式化](浙江省检验机构管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检验机构计量认证条件。以七项条件的合取表示应当予以计量认证合格的条件。 -/
def meetsCertificationConditions (lawfullyEstablished standardName clearServices
    skilledStaff suitableFacilities managementSystem otherConditions : Bool) : Bool :=
  lawfullyEstablished && standardName && clearServices && skilledStaff &&
    suitableFacilities && managementSystem && otherConditions

theorem certificationRequiresManagementSystem (lawfullyEstablished standardName clearServices
    skilledStaff suitableFacilities managementSystem otherConditions : Bool)
    (eligible : meetsCertificationConditions lawfullyEstablished standardName clearServices
      skilledStaff suitableFacilities managementSystem otherConditions = true) :
    managementSystem = true := by
  simp only [meetsCertificationConditions, Bool.and_eq_true] at eligible
  exact eligible.1.2

example : meetsCertificationConditions true true true true true true true = true := by decide
example : meetsCertificationConditions true true true true true false true = false := by decide
```

</details>

> 第二十三条　检验机构对检验结束后的样品应当按照与委托人的约定处理；未约定的，按照检验机构的规定处理，但不得与国家规定相抵触。

[第 23 条 · 检验结束后样品处理规则来源 · 查看 Lean 形式化](浙江省检验机构管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检验结束后样品处理规则来源。有约定时适用约定，无约定时按机构规定处理，并以符合国家规定为限。 -/
inductive SampleDisposalRule where
  | agreement
  | institutional
  | unavailable
  deriving DecidableEq

def sampleDisposalRule (hasAgreement institutionalRuleCompatible : Bool) : SampleDisposalRule :=
  if hasAgreement then .agreement
  else if institutionalRuleCompatible then .institutional
  else .unavailable

theorem conflictingInstitutionalRuleUnavailable :
    sampleDisposalRule false false = .unavailable := by decide

example : sampleDisposalRule false true = .institutional := by decide
example : sampleDisposalRule true false = .agreement := by decide
example : sampleDisposalRule false false ≠ .institutional := by decide
```

</details>

### [浙江省森林消防条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b)

索引公布日 2009-11-27。

> 第二十九条　因扑救森林火灾负伤、致残或者牺牲的人员，由县级人民政府按照国家和省有关规定给予医疗救治、抚恤。
> 对在扑救森林火灾中英勇献身，符合革命烈士条件的，由县级以上人民政府依照国家有关规定报省人民政府批准为革命烈士。

[第 29 条 · 第二款烈士报批 · 查看 Lean 形式化](浙江省森林消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款烈士报批。扑救森林火灾时牺牲、英勇献身且符合烈士条件的，由县级以上人民政府报省人民政府批准。 -/
def requiresMartyrApprovalReport (diedFightingFire heroic eligible : Bool) : Bool :=
  diedFightingFire && heroic && eligible

theorem heroicDeathReportedForApproval (eligible : Bool) :
    requiresMartyrApprovalReport true true eligible = eligible := by
  rfl

example : requiresMartyrApprovalReport true true true = true := by decide
example : requiresMartyrApprovalReport true true false = false := by decide
```

</details>

> 第四十八条　本条例规定的行政处罚，林业行政主管部门可以委托符合《中华人民共和国行政处罚法》规定条件的乡林业站和自然保护区、风景名胜区、国有林场、森林公园、大中型水库管理机构实施。

[第 48 条 · 行政处罚委托 · 查看 Lean 形式化](浙江省森林消防条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚委托。林业行政主管部门可以将条例规定的行政处罚委托给条文列举且符合行政处罚法规定条件的机构。 -/
inductive ForestryPenaltyRecipient where
  | townshipForestryStation
  | natureReserve | scenicArea | stateForestFarm | forestPark | mediumOrLargeReservoir
  | other

def fallsWithinDelegationScope
    (recipient : ForestryPenaltyRecipient) (qualified : Bool) : Bool :=
  match recipient with
  | .other => false
  | _ => qualified

theorem listedRecipientRequiresQualification (recipient : ForestryPenaltyRecipient) :
    fallsWithinDelegationScope recipient false = false := by
  cases recipient <;> rfl

example : fallsWithinDelegationScope .forestPark true = true := by decide
example : fallsWithinDelegationScope .other true = false := by decide
example : fallsWithinDelegationScope .forestPark false = false := by decide
```

</details>

### [浙江省森林管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78)

索引公布日 2018-11-30，施行日 2018-11-30。

> 第十六条　承包到户经营的宜林荒山、荒地、荒滩，在承包合同规定的期限内未进行绿化的，由村集体经济组织收归集体经营，或者合作造林，或者重新发包经营。
> 坡度在二十五度以上已开垦的陡坡地，应当退耕还林。退耕还林的，按照规定享受补助和优惠政策。对生活困难的山区林农，当地人民政府还应当有计划地实施下山安置。

[第 16 条 · 第二款首句的退耕还林条件 · 查看 Lean 形式化](浙江省森林管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款首句的退耕还林条件。已开垦的陡坡地达到二十五度时，应当退耕还林。坡度参数以度为单位。 -/
def mustRestoreForest (cultivated steepLand : Bool) (slopeDegrees : Rat) : Bool :=
  cultivated && steepLand && decide (25 ≤ slopeDegrees)

theorem cultivatedSteepSlopeAtThreshold : mustRestoreForest true true 25 = true := by decide

example : mustRestoreForest true true 26 = true := by decide
example : mustRestoreForest true true (24) = false := by decide
example : mustRestoreForest false true 30 = false := by decide
```

</details>

> 第三十一条　采伐林木应当依法申领采伐许可证，按许可证的规定进行采伐，但农村居民采伐自留地和房前屋后个人所有的零星林木除外。
> 审核发放采伐许可证的部门，不得超过年采伐限额发放采伐许可证。发放采伐许可证应当核定采伐的目的、地点、树种、林况、面积、蓄积、采伐方式和更新措施等项目。

[第 31 条 · 第一款的申领采伐许可证规则 · 查看 Lean 形式化](浙江省森林管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的申领采伐许可证规则。把农村居民采伐自留地和房前屋后个人所有的零星林木建模为许可例外。 -/
def needsHarvestPermit (harvest ruralResident privatePlot nearHome personallyOwned scattered : Bool) : Bool :=
  harvest && !(ruralResident && (privatePlot || nearHome) && personallyOwned && scattered)

theorem ruralResidentOwnedScatteredTreesExempt (privatePlot nearHome : Bool)
    (h : (privatePlot || nearHome) = true) :
    needsHarvestPermit true true privatePlot nearHome true true = false := by
  simp [needsHarvestPermit, h]

example : needsHarvestPermit true true false true true true = false := by decide
example : needsHarvestPermit true true false true false true = true := by decide
```

</details>

### [浙江省残疾人保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472)

索引公布日 2009-11-27。

> 第十七条　师范院校应当有计划地举办特殊教育师资班或者开设特殊教育课程，培养、培训特殊教育师资。
> 特殊教育教师的专业资格评审、晋级实行单列。特殊教育教师和从事残疾人工作的手语翻译，享受特殊教育津贴。从事特殊教育满十年的，发给荣誉证书；满十五年并在特殊教育岗位退休的，其特殊教育津贴计入退休金。

[第 17 条 · 从事特殊教育人员的荣誉证书和津贴计入退休金 · 查看 Lean 形式化](浙江省残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从事特殊教育人员的荣誉证书和津贴计入退休金。满十年发给荣誉证书。津贴计入退休金须满十五年且在特殊教育岗位退休。 -/
def qualifiesForSpecialEducationCertificate (years : Nat) : Prop :=
  10 ≤ years

def creditsSpecialEducationAllowance (years : Nat) (retiredInSpecialEducation : Bool) : Prop :=
  15 ≤ years ∧ retiredInSpecialEducation = true

theorem retirementCreditMeetsCertificateThreshold (years : Nat) (position : Bool)
    (eligible : creditsSpecialEducationAllowance years position) :
    qualifiesForSpecialEducationCertificate years := by
  exact Nat.le_trans (by decide : 10 ≤ 15) eligible.1

example : creditsSpecialEducationAllowance 15 true := by
  unfold creditsSpecialEducationAllowance
  decide

example : ¬ creditsSpecialEducationAllowance 20 false := by
  unfold creditsSpecialEducationAllowance
  decide

example : ¬ creditsSpecialEducationAllowance 14 true := by
  unfold creditsSpecialEducationAllowance
  decide
```

</details>

> 第三十二条　公共交通站所和工具应当配置无障碍设备，标明残疾人专用座椅；公共停车区应当设置方便残疾人的专用停车泊位，并为残疾人停车提供方便和照顾。

[第 32 条 · 公共交通站所和工具的无障碍设备及残疾人专用座椅标识 · 查看 Lean 形式化](浙江省残疾人保障条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通站所和工具的无障碍设备及残疾人专用座椅标识。对公共交通站所和工具检查是否配置无障碍设备及标明残疾人专用座椅。 -/
def meetsPublicTransitAccessibility (equipment seatsMarked : Bool) : Bool :=
  equipment && seatsMarked

theorem equipmentAloneFailsSeatMarkingRequirement (equipment : Bool) :
    meetsPublicTransitAccessibility equipment false = false := by
  cases equipment <;> rfl

example : meetsPublicTransitAccessibility true true = true := by decide
example : meetsPublicTransitAccessibility false true = false := by decide
```

</details>

### [浙江省殡葬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09)

索引公布日 1997-09-05。

> 第十一条　本省行政区域，全面推行火化。人口稀少、交通不便、暂不具备火化条件的乡、村，可以划为逐步推行火化区。其范围的划定，由市（地）人民政府提出，经省民政部门审核，报省人民政府批准。
> 逐步推行火化区的人民政府应当大力宣传、提倡殡葬改革，积极创造条件，逐步推行火化。

[第 11 条 · 第一款逐步推行火化区的实体条件与划定程序 · 查看 Lean 形式化](浙江省殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款逐步推行火化区的实体条件与划定程序。乡、村同时符合人口稀少、交通不便、暂不具备火化条件时，划定仍须经市（地）政府提出、省民政部门审核和省政府批准。 -/
def gradualCremationDesignationConditions (townshipOrVillage sparsePopulation
    difficultTransport temporarilyLacksFacilities municipalProposal provincialCivilAffairsReview
    provincialGovernmentApproval : Bool) : Bool :=
  townshipOrVillage && sparsePopulation && difficultTransport && temporarilyLacksFacilities &&
    municipalProposal && provincialCivilAffairsReview && provincialGovernmentApproval

theorem designation_requires_provincial_approval (locality sparse transport facilities
    proposal review : Bool) :
    gradualCremationDesignationConditions locality sparse transport facilities proposal review false
      = false := by
  simp [gradualCremationDesignationConditions]

example : gradualCremationDesignationConditions true true true true true true true = true := by decide
example : gradualCremationDesignationConditions true true false true true true true = false := by decide
```

</details>

> 第二十五条　公墓应当凭火化殡仪馆出具的火化证明出售墓穴和骨灰存放格位。禁止出售寿穴，但为死者的健在配偶留作合葬的寿穴除外。
> 严禁倒卖墓穴和骨灰存放格位，牟取非法利润。

[第 25 条 · 第一款寿穴出售禁令的合葬例外 · 查看 Lean 形式化](浙江省殡葬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款寿穴出售禁令的合葬例外。寿穴出售原则上受禁止，只有为死者健在配偶留作合葬的寿穴适用此例外。 -/
def advancePlotSaleProhibited (advancePlot reservedForSurvivingSpouse reservedForJointBurial :
    Bool) : Bool :=
  advancePlot && !(reservedForSurvivingSpouse && reservedForJointBurial)

theorem joint_burial_alone_does_not_remove_prohibition :
    advancePlotSaleProhibited true false true = true := by decide

example : advancePlotSaleProhibited true true true = false := by decide
example : advancePlotSaleProhibited true true false = true := by decide
```

</details>

### [浙江省民生实事项目人大代表票决制规定](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353)

索引公布日 2022-09-29，施行日 2022-10-01。

> 第十三条　设区的市、县（市、区）、乡镇人民政府应当将民生实事候选项目提请每年年初举行的本级人民代表大会会议审议。
> 设区的市、县（市、区）人民代表大会常务委员会和乡镇人民代表大会主席团，应当在本级人民代表大会会议举行前将民生实事候选项目及其具体情况发送给人大代表。

[第 13 条 · 候选项目提请审议与会前发送 · 查看 Lean 形式化](浙江省民生实事项目人大代表票决制规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 候选项目提请审议与会前发送。分别记录年初本级会议的提请审议，以及会议举行前向代表发送项目及具体情况。 -/
def submissionAndDeliveryComplete (submittedToAnnualOpeningSession sentProjectsBeforeSession
    sentDetailsBeforeSession : Bool) : Prop :=
  submittedToAnnualOpeningSession = true ∧ sentProjectsBeforeSession = true ∧
  sentDetailsBeforeSession = true

theorem advanceDetailsRequired : ¬ submissionAndDeliveryComplete true true false := by
  unfold submissionAndDeliveryComplete
  decide

example : submissionAndDeliveryComplete true true true := by unfold submissionAndDeliveryComplete; decide
example : ¬ submissionAndDeliveryComplete false true true := by unfold submissionAndDeliveryComplete; decide
```

</details>

> 第十四条　大会全体会议听取关于民生实事候选项目的说明后，由各代表团或者代表小组对民生实事候选项目进行审议；同级人民政府应当派员听取意见，回答询问，并根据代表团或者代表小组的要求介绍具体情况。

[第 14 条 · 候选项目审议中政府派员的职责 · 查看 Lean 形式化](浙江省民生实事项目人大代表票决制规定.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 候选项目审议中政府派员的职责。在代表团或代表小组审议时，派员听取意见、回答询问；有要求时还应介绍具体情况。 -/
def governmentParticipationComplete (delegated listened answered requested explained : Bool) : Prop :=
  delegated = true ∧ listened = true ∧ answered = true ∧ (requested = false ∨ explained = true)

theorem requestMakesDetailedPresentationNecessary (explained : Bool)
    (h : governmentParticipationComplete true true true true explained) : explained = true := by
  rcases h.2.2.2 with impossible | completed
  · cases impossible
  · exact completed

example : governmentParticipationComplete true true true false false := by
  unfold governmentParticipationComplete
  decide
example : ¬ governmentParticipationComplete true true true true false := by
  unfold governmentParticipationComplete
  decide
```

</details>

### [浙江省民用航空条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52)

索引公布日 2026-05-28，施行日 2026-10-01。

> 第十六条　民用机场运营人、航空运输企业以及其他相关驻场单位应当提升民用机场区域值机、中转、安检、登机等方面的便利性，完善无障碍设施设备配备，为孕妇、老年人、残疾人、重病患者等提供便利化服务。

[第 16 条 · 民用机场的便利化服务 · 查看 Lean 形式化](浙江省民用航空条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用机场的便利化服务。民用机场运营人、航空运输企业及其他相关驻场单位承担完善无障碍设施和提供便利化服务的义务。 -/
inductive AirportServiceProvider where
  | airportOperator | airCarrier | relevantStationedEntity | other

def airportAccessibilityDuty : AirportServiceProvider → Bool
  | .airportOperator | .airCarrier | .relevantStationedEntity => true
  | .other => false

def airportConvenienceServiceDuty (provider : AirportServiceProvider)
    (eligiblePassenger : Bool) : Bool :=
  airportAccessibilityDuty provider && eligiblePassenger

theorem stationedUnitAccessibilityService (eligiblePassenger : Bool) :
    airportConvenienceServiceDuty .relevantStationedEntity eligiblePassenger =
      eligiblePassenger := by
  rfl

example : airportConvenienceServiceDuty .airCarrier true = true := by decide
example : airportConvenienceServiceDuty .other true = false := by decide
example : airportAccessibilityDuty .airportOperator = true := by decide
```

</details>

> 第十七条　开通国际和地区业务的公共航空运输机场所在地设区的市、县（市、区）人民政府应当支持和协调海关、边检等国家机关驻浙江管理机构，采取通关便利措施，优化通关流程，提高通关效率。

[第 17 条 · 公共航空运输机场所在地政府的通关协调 · 查看 Lean 形式化](浙江省民用航空条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共航空运输机场所在地政府的通关协调。开通国际和地区业务的公共航空运输机场所在地设区的市及县级人民政府承担通关便利措施的支持和协调义务。 -/
inductive AirportHostGovernment where
  | districtCity | countyLevel | other

def airportHostLevelCovered : AirportHostGovernment → Bool
  | .districtCity | .countyLevel => true
  | .other => false

def airportClearanceCoordination (level : AirportHostGovernment)
    (isHost publicAirTransport internationalAndRegionalBusiness : Bool) : Bool :=
  airportHostLevelCovered level && isHost && publicAirTransport &&
    internationalAndRegionalBusiness

theorem countyAirportClearanceCoordination
    (publicAirTransport internationalAndRegionalBusiness : Bool) :
    airportClearanceCoordination .countyLevel true publicAirTransport
        internationalAndRegionalBusiness =
      (publicAirTransport && internationalAndRegionalBusiness) := by
  rfl

example : airportClearanceCoordination .districtCity true true true = true := by decide
example : airportClearanceCoordination .countyLevel true true false = false := by decide
example : airportClearanceCoordination .districtCity false true true = false := by decide
```

</details>

### [浙江省民营企业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720)

索引公布日 2020-01-16，施行日 2020-02-01。

> 第二条　本省行政区域内民营企业发展促进有关工作，适用本条例。
> 本条例所称民营企业，是指除国有独资企业、国有资本控股企业（以下统称国有企业）和外商投资企业以外依法设立的企业。

[第 2 条 · 民营企业定义 · 查看 Lean 形式化](浙江省民营企业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民营企业定义。依法设立且不属于国有独资、国有资本控股或外商投资企业 -/
def privateEnterprise (lawfullyEstablished stateSolelyOwned stateControlled foreignInvested : Bool) :
    Bool :=
  lawfullyEstablished && !stateSolelyOwned && !stateControlled && !foreignInvested

theorem stateControlledEnterpriseExcluded
    (lawfullyEstablished stateSolelyOwned foreignInvested : Bool) :
    privateEnterprise lawfullyEstablished stateSolelyOwned true foreignInvested = false := by
  simp [privateEnterprise]

example : privateEnterprise true false false false = true := by decide
example : privateEnterprise true false false true = false := by decide
example : privateEnterprise false false false false = false := by decide
```

</details>

> 第十二条　国家机关与民营企业在基础设施和公共服务领域开展合作的，应当在具体合作项目实施方案中，明确项目基本情况、民营企业回报机制、风险分担机制等事项，不得对民营企业设置不平等的条件。

[第 12 条 · 国家机关与民营企业在基础设施和公共服务领域的合作项目实施方案 · 查看 Lean 形式化](浙江省民营企业发展促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家机关与民营企业在基础设施和公共服务领域的合作项目实施方案。适用的合作项目应明确项目基本情况、民企回报机制和风险分担机制，并且不得设置不平等条件 -/
def cooperationViolatesPlanRule
    (covered basicDetails returnMechanism riskSharing unequalConditions : Bool) : Bool :=
  covered && (!basicDetails || !returnMechanism || !riskSharing || unequalConditions)

theorem coveredProjectRequiresRiskSharing (basicDetails returnMechanism unequalConditions : Bool) :
    cooperationViolatesPlanRule true basicDetails returnMechanism false unequalConditions = true := by
  simp [cooperationViolatesPlanRule]

example : cooperationViolatesPlanRule true true true true false = false := by decide
example : cooperationViolatesPlanRule true true true true true = true := by decide
example : cooperationViolatesPlanRule false false false false true = false := by decide
```

</details>

### [浙江省气象条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第二十六条　下列气象设施建设项目，在项目报批前，应当征求省级以上气象主管机构的意见：
> （一）新建气象探测、通信、预警、预报、联防等全省性布点项目；
> （二）国家和省规定的其他项目。

[第 26 条 · 项目报批前征求意见 · 查看 Lean 形式化](浙江省气象条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目报批前征求意见。新建全省性气象布点项目，或国家和省规定的其他项目，应在报批前征求省级以上气象主管机构意见。 -/
def requiresMeteorologicalConsultation
    (newProject provinceWideNetwork otherwiseDesignated : Bool) : Bool :=
  (newProject && provinceWideNetwork) || otherwiseDesignated

theorem designatedProjectRequiresConsultation (newProject provinceWideNetwork : Bool) :
    requiresMeteorologicalConsultation newProject provinceWideNetwork true = true := by
  simp [requiresMeteorologicalConsultation]

example : requiresMeteorologicalConsultation true true false = true := by decide
example : requiresMeteorologicalConsultation false false true = true := by decide
example : requiresMeteorologicalConsultation true false false = false := by decide
```

</details>

> 第三十二条　在气象探测环境保护范围内新建、扩建、改建建设工程，建设单位在申请建设用地规划许可和建设工程规划许可前应当依法征得气象主管机构同意。

[第 32 条 · 保护范围内建设工程申请许可 · 查看 Lean 形式化](浙江省气象条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内建设工程申请许可。保护范围内新建、扩建或改建建设工程，在申请建设用地规划许可及建设工程规划许可前应依法征得气象主管机构同意。 -/
inductive ConstructionWork where
  | newBuild | expansion | reconstruction | other

def needsConsentBeforePlanningPermit (withinProtectedArea : Bool)
    (work : ConstructionWork) : Bool :=
  withinProtectedArea && (match work with
    | .newBuild | .expansion | .reconstruction => true
    | .other => false)

theorem expansionWithinProtectedAreaRequiresConsent :
    needsConsentBeforePlanningPermit true .expansion = true := rfl

example : needsConsentBeforePlanningPermit true .reconstruction = true := by decide
example : needsConsentBeforePlanningPermit false .newBuild = false := by decide
example : needsConsentBeforePlanningPermit true .other = false := by decide
```

</details>

### [浙江省气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第十条　编制国土空间规划以及基础设施建设等规划，应当结合当地气象灾害的特点和危害，统筹考虑河湖水系、道路系统、城乡绿化建设和其他公共空间实际情况，科学规划防洪排涝体系和通风廊道系统，避免和减轻气象灾害造成的危害。
> 编制机关在组织编制前款规定的规划时，应当就气候可行性、气象灾害参数、空间布局等内容，书面征求气象主管机构意见。

[第 10 条 · 第二款书面征求意见 · 查看 Lean 形式化](浙江省气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款书面征求意见。编制机关组织编制第一款规定的规划时，应当书面征求气象主管机构对气候可行性、气象灾害参数、空间布局等内容的意见。 -/
def meetsListedConsultationConditions
    (written meteorologicalAuthority climateFeasibility disasterParameters spatialLayout : Bool) :
    Bool :=
  written && meteorologicalAuthority && climateFeasibility && disasterParameters && spatialLayout

theorem oralConsultationDoesNotSuffice
    (meteorologicalAuthority climateFeasibility disasterParameters spatialLayout : Bool) :
    meetsListedConsultationConditions false meteorologicalAuthority climateFeasibility
      disasterParameters spatialLayout = false := by
  rfl

example : meetsListedConsultationConditions true true true true true = true := by decide
example : meetsListedConsultationConditions false true true true true = false := by decide
example : meetsListedConsultationConditions true true true true false = false := by decide
```

</details>

> 第二十二条　广播、电视、报纸、网络等媒体和通信运营企业应当与当地气象主管机构所属的气象台站建立气象灾害预警信息获取机制，准确、及时、无偿向社会播发或者刊登适时灾害性天气警报和气象灾害预警信号。
> 对台风、暴雨、暴雪、道路结冰等橙色、红色预警信号和雷电、大风、冰雹等强对流天气的预警信号，广播、电视、网络等媒体和通信运营企业应当采用滚动字幕、加开视频窗口以及插播、短信提示、信息推送等方式实时播发。

[第 22 条 · 第一款信息获取及向社会传播 · 查看 Lean 形式化](浙江省气象灾害防御条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款信息获取及向社会传播。媒体和通信运营企业应建立与当地气象主管机构所属气象台站的信息获取机制，准确、及时、无偿向社会播发或者刊登规定的警报和预警信号。 -/
def meetsWarningPublicationConditions
    (acquisitionMechanism accurate timely freeOfCharge : Bool) : Bool :=
  acquisitionMechanism && accurate && timely && freeOfCharge

theorem paidPublicationFails (acquisitionMechanism accurate timely : Bool) :
    meetsWarningPublicationConditions acquisitionMechanism accurate timely false = false := by
  cases acquisitionMechanism <;> cases accurate <;> cases timely <;> decide

example : meetsWarningPublicationConditions true true true true = true := by decide
example : meetsWarningPublicationConditions false true true true = false := by decide
```

</details>

### [浙江省水上交通安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a)

索引公布日 2021-11-25，施行日 2021-11-25。

> 第十六条　船舶的所有人或者经营人委托船舶管理业务经营者提供船舶管理服务的，应当在双方订立的合同中明确接受委托的船舶管理业务经营者承担安全管理责任；但是，不免除法律、行政法规规定应当由船舶的所有人或者经营人承担的责任。

[第 16 条 · 船舶管理委托合同及法定责任 · 查看 Lean 形式化](浙江省水上交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶管理委托合同及法定责任。合同明确受托经营者承担安全管理责任，同时保留依法应由船舶所有人或经营人承担的责任。 -/
def delegationDutiesSatisfied (delegated contractAssignsSafety statutoryDuty retained : Bool) : Prop :=
  delegated = true → contractAssignsSafety = true ∧ (statutoryDuty = true → retained = true)

theorem delegation_preserves_statutory_duty (assigned retained : Bool)
    (complies : delegationDutiesSatisfied true assigned true retained) :
    retained = true :=
  (complies rfl).2 rfl

example : delegationDutiesSatisfied true true true true := by unfold delegationDutiesSatisfied; decide
example : ¬ delegationDutiesSatisfied true true true false := by unfold delegationDutiesSatisfied; decide
```

</details>

> 第三十条　内河农（林）自用船舶不得用于客货运输、游乐经营等营业性活动，其乘载人员数量不得超过设区的市或者县（市、区）人民政府规定限额。

[第 30 条 · 内河农林自用船舶用途及载员数量 · 查看 Lean 形式化](浙江省水上交通安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内河农林自用船舶用途及载员数量。以当地政府规定的载员限额为参数，检验禁止营业性使用和人数上限。 -/
def selfUseVesselComplies (commercial : Bool) (passengers localLimit : Nat) : Prop :=
  commercial = false ∧ passengers ≤ localLimit

theorem at_capacity_requires_noncommercial_use (commercial : Bool) (limit : Nat) :
    selfUseVesselComplies commercial limit limit ↔ commercial = false :=
  ⟨And.left, fun noncommercial => ⟨noncommercial, Nat.le_refl limit⟩⟩

example : selfUseVesselComplies false 4 4 := by unfold selfUseVesselComplies; decide
example : ¬ selfUseVesselComplies true 3 4 := by unfold selfUseVesselComplies; decide
example : ¬ selfUseVesselComplies false 5 4 := by unfold selfUseVesselComplies; decide
```

</details>

### [浙江省水利工程安全管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第三十七条　水利工程投入使用满二年或者根据实际需要，水行政主管部门或者其他水利工程主管部门可以会同工程所有权人或者工程管理单位，组织专家或者具有相应资质的单位对水利工程设计、施工、运行状况进行评价，编制项目后评价报告，对存在的问题提出改进意见。

[第 37 条 · 水利工程项目后评价的启动条件 · 查看 Lean 形式化](浙江省水利工程安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利工程项目后评价的启动条件。水利工程投入使用满二年或者有实际需要时，主管部门可以组织项目后评价。 -/
def postEvaluationPermitted (yearsInUse : Nat) (actualNeed : Bool) : Bool :=
  decide (2 ≤ yearsInUse) || actualNeed

theorem actualNeedAllowsEarlyEvaluation (yearsInUse : Nat) :
    postEvaluationPermitted yearsInUse true = true := by
  simp [postEvaluationPermitted]

example : postEvaluationPermitted 2 false = true := by decide
example : postEvaluationPermitted 1 false = false := by decide
```

</details>

> 第三十八条　有条件的地方，可以免收农业灌溉定额内用水水费，相关费用由当地财政补助给水利工程管理单位。

[第 38 条 · 农业灌溉水费减免 · 查看 Lean 形式化](浙江省水利工程安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业灌溉水费减免。在有条件的地方，农业灌溉定额内用水水费可免收，相关费用由当地财政补助给管理单位。 -/
def irrigationFeeWaiverPermitted
    (localConditions agriculturalIrrigation withinQuota : Bool) : Bool :=
  localConditions && agriculturalIrrigation && withinQuota

def irrigationSubsidyDue
    (localConditions agriculturalIrrigation withinQuota waiverApplied : Bool) : Bool :=
  irrigationFeeWaiverPermitted localConditions agriculturalIrrigation withinQuota &&
    waiverApplied

theorem appliedWaiverTriggersSubsidy :
    irrigationSubsidyDue true true true true = true := by
  decide

example : irrigationFeeWaiverPermitted true true true = true := by decide
example : irrigationFeeWaiverPermitted true true false = false := by decide
example : irrigationSubsidyDue true true true false = false := by decide
```

</details>

### [浙江省水土保持条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第六条　省人民政府水行政主管部门应当每五年组织一次全省水土流失调查，对重点区域可以根据需要开展调查，调查结果向社会公告。
> 水土流失调查结果公告应当包含下列主要内容:
> （一）水土流失面积、侵蚀类型、分布状况和流失程度；
> （二）水土流失成因、危害及其趋势；
> （三）水土流失防治情况及其效益。

[第 6 条 · 全省水土流失调查结果公告 · 查看 Lean 形式化](浙江省水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全省水土流失调查结果公告。公告涵盖水土流失现状、成因危害和趋势、防治情况及效益；三组内分别检查条文明列的内容。 -/
def erosionNoticeComplete
    (area erosionType distribution severity causes harms trend prevention benefits : Bool) : Bool :=
  area && erosionType && distribution && severity && causes && harms && trend && prevention && benefits

theorem missingTrendMakesNoticeIncomplete (prevention benefits : Bool) :
    erosionNoticeComplete true true true true true true false prevention benefits = false := by
  cases prevention <;> cases benefits <;> decide

example : erosionNoticeComplete true true true true true true true true true = true := by decide
example : erosionNoticeComplete true true false true true true true true true = false := by decide
```

</details>

> 第二十三条　依照本条例第十九条规定需要编制水土保持方案报告书、报告表的生产建设项目，生产建设单位未编制水土保持方案或者水土保持方案未经批准的，生产建设项目不得开工建设。

[第 23 条 · 生产建设项目开工前的水土保持方案 · 查看 Lean 形式化](浙江省水土保持条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产建设项目开工前的水土保持方案。使用第十九条规定的方案编制义务作为前提；需要编制的项目必须已编制且批准，才通过本条开工限制。 -/
def passesSoilPlanRequirement (requiresPlan prepared approved : Bool) : Bool :=
  !requiresPlan || (prepared && approved)

theorem requiredPlanNeedsPreparationAndApproval (prepared approved : Bool) :
    passesSoilPlanRequirement true prepared approved = true ↔ prepared = true ∧ approved = true := by
  cases prepared <;> cases approved <;> decide

example : passesSoilPlanRequirement true true false = false := by decide
example : passesSoilPlanRequirement true true true = true := by decide
example : passesSoilPlanRequirement false false false = true := by decide
```

</details>

### [浙江省水文管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第二十一条　县级以上水文机构应当按照规定存储、保管水文监测资料，建立水文数据库，为公众查询和获得水文监测资料提供服务。
> 基本水文监测资料应当依法公开，属于国家秘密的部分除外。

[第 21 条 · 基本水文监测资料公开 · 查看 Lean 形式化](浙江省水文管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本水文监测资料公开。对基本水文监测资料按资料部分判断公开义务，排除属于国家秘密的部分。 -/
def disclosureRequired (basicData stateSecret : Prop) : Prop :=
  basicData ∧ ¬ stateSecret

theorem basicMonitoringDisclosureBySecrecy {basicData stateSecret : Prop}
    (basic : basicData) :
    disclosureRequired basicData stateSecret ↔ ¬ stateSecret :=
  ⟨fun obligation => obligation.2, fun nonsecret => ⟨basic, nonsecret⟩⟩

example : disclosureRequired True False := by
  unfold disclosureRequired
  decide

example : ¬ disclosureRequired True True := by
  unfold disclosureRequired
  decide
```

</details>

> 第二十三条　在水文监测环境保护范围内，除《中华人民共和国水文条例》规定禁止从事的活动外，禁止设置网箱、锚锭等阻水障碍物。
> 水文监测人员在通航水域、桥梁进行水文监测作业时，应当按照国家有关规定设置警示标志；船舶、车辆通过时，应当减速或者避让。

[第 23 条 · 第一款水文监测环境保护范围内的禁止行为 · 查看 Lean 形式化](浙江省水文管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款水文监测环境保护范围内的禁止行为。在水文监测环境保护范围内，本条禁止设置阻水障碍物，并保留上位条例已规定的禁止行为。 -/
def prohibitedInMonitoringZone (withinRange upstreamProhibition blockingObstruction : Prop) : Prop :=
  withinRange ∧ (upstreamProhibition ∨ blockingObstruction)

theorem obstructionProhibitedWithinProtectedRange
    {withinRange upstreamProhibition blockingObstruction : Prop}
    (within : withinRange) (obstruction : blockingObstruction) :
    prohibitedInMonitoringZone withinRange upstreamProhibition blockingObstruction :=
  ⟨within, Or.inr obstruction⟩

example : prohibitedInMonitoringZone True False True := by
  unfold prohibitedInMonitoringZone
  decide

example : ¬ prohibitedInMonitoringZone False True True := by
  unfold prohibitedInMonitoringZone
  decide
```

</details>

### [浙江省水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十六条　产生生活污水的船舶，应当按照要求安装并使用生活污水收集、存储装置，产生的生活污水应当送交接收船舶或者岸上接收设施，不得向水体排放。

[第 26 条 · 产生生活污水的船舶 · 查看 Lean 形式化](浙江省水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产生生活污水的船舶。船舶产生生活污水时，应按要求安装及使用收集存储装置，将污水送交接收船舶或岸上设施，并且不得向水体排放。 -/
def vesselSewageCompliant
    (generates installed used deliveredToVessel deliveredOnshore dischargedToWater : Bool) : Bool :=
  !generates || (installed && used && (deliveredToVessel || deliveredOnshore) && !dischargedToWater)

theorem dischargeToWaterViolatesVesselRule (installed used vessel shore : Bool) :
    vesselSewageCompliant true installed used vessel shore true = false := by
  cases installed <;> cases used <;> cases vessel <;> cases shore <;> rfl

example : vesselSewageCompliant true true true true false false = true := rfl
example : vesselSewageCompliant true true true false true false = true := rfl
example : vesselSewageCompliant true true true false false false = false := rfl
```

</details>

> 第四十七条　排污单位拒不履行县级以上人民政府或者生态环境主管部门作出的责令停产、停业、关闭或者停产整顿决定，继续违法生产的，县级以上人民政府可以作出停止或者限制向排污单位供水、供电的决定。

[第 47 条 · 对拒不履行决定且继续违法生产的排污单位采取供水供电措施 · 查看 Lean 形式化](浙江省水污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对拒不履行决定且继续违法生产的排污单位采取供水供电措施。拒不履行法定机关作出的停产、停业、关闭或停产整顿决定且继续违法生产时，县级以上人民政府可以决定停止或者限制供水、供电。 -/
inductive ProductionOrder where
  | stopProduction
  | suspendBusiness
  | close
  | suspendForRectification
  | other

def mayRestrictUtilities
    (order : ProductionOrder)
    (authorizedIssuer refusal continuedUnlawfulProduction countyOrHigherGovernment : Bool) : Bool :=
  authorizedIssuer && refusal && continuedUnlawfulProduction && countyOrHigherGovernment &&
    (match order with
     | .other => false
     | _ => true)

theorem utilityRestrictionRequiresContinuedUnlawfulProduction
    (order : ProductionOrder) (issuer refusal government : Bool) :
    mayRestrictUtilities order issuer refusal false government = false := by
  cases issuer <;> cases refusal <;> rfl

example : mayRestrictUtilities .close true true true true = true := rfl
example : mayRestrictUtilities .other true true true true = false := rfl
example : mayRestrictUtilities .close true false true true = false := rfl
```

</details>

### [浙江省水资源条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca)

索引公布日 2020-09-24，施行日 2021-01-01。

> 第八条　编制水资源总体规划应当根据规划层级，突出规划重点，遵循下列原则：
> （一）符合国民经济和社会发展规划、国土空间规划，符合流域综合规划、区域综合规划和上一级水资源总体规划；
> （二）注重区域内水库建设和改造提升，加强河道疏浚贯通，推进水库联网互通和供水联网联供，注重将再生水、集蓄雨水、淡化海水等非常规水纳入水资源配置，提升水资源安全保障能力；
> （三）保障城乡居民生活用水，兼顾农业、工业、生态环境用水，明确节约用水的目标、任务和要求，落实水资源消耗总量和强度控制制度。
> 省水资源总体规划期限一般为十五年，设区的市和县（市、区）水资源总体规划期限一般为五年。

[第 8 条 · 第二款的一般规划期限 · 查看 Lean 形式化](浙江省水资源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的一般规划期限。省规划一般为十五年，设区的市和县（市、区）规划一般为五年 -/
inductive WaterPlanLevel where
  | province
  | cityWithDistricts
  | countyLevel

def ordinaryWaterPlanYears : WaterPlanLevel → Nat
  | .province => 15
  | .cityWithDistricts => 5
  | .countyLevel => 5

theorem countyAndCityTermsMatchAndProvinceTriples :
    ordinaryWaterPlanYears .countyLevel = ordinaryWaterPlanYears .cityWithDistricts ∧
    ordinaryWaterPlanYears .province = 3 * ordinaryWaterPlanYears .countyLevel := by
  exact ⟨rfl, rfl⟩

example : ordinaryWaterPlanYears .countyLevel = 5 := by decide
example : ordinaryWaterPlanYears .province ≠ 5 := by decide
```

</details>

> 第三十三条　水污染防治、饮用水水源保护、地下水资源保护、水域保护、水利工程安全管理、水土保持、防汛防台抗旱、水文管理等与水资源开发、利用、节约、保护相关的其他事项，按照有关法律、法规的规定执行。

[第 33 条 · 按照有关法律法规执行的剩余事项 · 查看 Lean 形式化](浙江省水资源条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按照有关法律法规执行的剩余事项。与水资源开发、利用、节约或保护相关且属于条文所称其他事项的，按有关法律法规执行 -/
def referToOtherWaterLaw
    (otherMatter development use conservation protection : Bool) : Bool :=
  otherMatter && (development || use || conservation || protection)

theorem referralRequiresAtLeastOneWaterConnection (otherMatter : Bool) :
    referToOtherWaterLaw otherMatter false false false false = false := by
  cases otherMatter <;> rfl

example : referToOtherWaterLaw true false false true false = true := by decide
example : referToOtherWaterLaw false false true false false = false := by decide
example : referToOtherWaterLaw true false false false false = false := by decide
```

</details>

### [浙江省河湖保护治理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc)

索引公布日 2025-12-23，施行日 2026-03-01。

> 第二十六条　因建设项目施工需要在河湖管理范围内临时筑坝围堰、开挖堤坝、管道穿越堤坝、修建阻水便道便桥等设施，或者钻探、爆破、临时堆放物料等的，建设单位应当编制包括作业时间、作业范围、河湖保护措施等具体内容的作业方案，并按照河湖管理权限报水行政主管部门批准。
> 对临时建设的相关设施，建设单位应当在施工结束后或者使用期限届满前予以拆除，恢复河湖原状。

[第 26 条 · 河湖管理范围内施工临时作业的方案审批 · 查看 Lean 形式化](浙江省河湖保护治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖管理范围内施工临时作业的方案审批。因建设项目施工需要在河湖管理范围内进行条款所列临时作业时，建设单位编制方案并报批 -/
def needsWorkPlanApproval (neededForConstruction inManagedWaters coveredWork : Bool) : Bool :=
  neededForConstruction && inManagedWaters && coveredWork

theorem approvalRequiresManagedWaters (neededForConstruction coveredWork : Bool) :
    needsWorkPlanApproval neededForConstruction false coveredWork = false := by
  cases neededForConstruction <;> rfl

example : needsWorkPlanApproval true true true = true := rfl
example : needsWorkPlanApproval true false true = false := rfl
example : needsWorkPlanApproval false true true = false := rfl
```

</details>

> 第五十二条　依照《中华人民共和国行政处罚法》《浙江省综合行政执法条例》和省有关规定，水行政主管部门的行政处罚权已经由综合行政执法部门集中行使，其依照法律规定需要实施行政强制执行的，本级人民政府应当责成水行政主管部门、综合行政执法部门依照《中华人民共和国行政强制法》的规定组织实施。

[第 52 条 · 集中行使处罚权后的强制执行组织 · 查看 Lean 形式化](浙江省河湖保护治理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中行使处罚权后的强制执行组织。处罚权已经集中行使且依法需要实施行政强制执行时，本级政府责成两个主管部门依照规定组织实施 -/
def requiresJointAssignment (penaltyPowerConcentrated enforcementLegallyNeeded : Bool) : Bool :=
  penaltyPowerConcentrated && enforcementLegallyNeeded

theorem assignmentAfterConcentration (enforcementLegallyNeeded : Bool) :
    requiresJointAssignment true enforcementLegallyNeeded = enforcementLegallyNeeded := rfl

example : requiresJointAssignment true true = true := rfl
example : requiresJointAssignment true false = false := rfl
example : requiresJointAssignment false true = false := rfl
```

</details>

### [浙江省河湖长制规定](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二条　本规定所称河湖长制，是指按照行政区域设立总河长，在具体河湖设立相应河长、湖长（以下统称河湖长），由总河长对本行政区域内的河湖保护治理负总责，河湖长负责相应河湖保护治理的监督、协调和督促，相关主管部门履行法定职责，共同解决河湖保护治理问题的体制和机制。
> 本规定所称河湖，包括江河、溪流、人工水道、湖泊、水库、山塘，以及列入河湖名录的池塘、塘坝等水体。

[第 2 条 · 河湖名录与水体范围 · 查看 Lean 形式化](浙江省河湖长制规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖名录与水体范围。以列举的水体及需要列入名录的池塘、塘坝为分类。 -/
inductive WaterBody2 where
  | river | stream | artificialWaterway | lake | reservoir | hillsidePond
  | pond | damPond

def riverLakeScope (body : WaterBody2) (listed : Bool) : Bool :=
  match body with
  | .pond | .damPond => listed
  | _ => true

theorem unlistedPondOutsideScope : riverLakeScope .pond false = false := rfl

example : riverLakeScope .damPond true = true := rfl
example : riverLakeScope .damPond false = false := rfl
example : riverLakeScope .stream false = true := rfl
```

</details>

> 第四条　本省设立省级、设区的市级、县级、乡级、村级五级河湖长。
> 省级河道、跨设区的市重大引调水工程设立省级河长，太湖（浙江片）设立省级湖长。各河湖所在设区的市、县（市、区）、乡镇（街道）、村（社区）应当分级分段或者分级分区设立设区的市级、县级、乡级、村级河湖长。
> 乡级以上河湖长由本行政区域领导班子成员担任；村级河湖长由村（社区）领导班子成员担任。

[第 4 条 · 省级河湖长设置 · 查看 Lean 形式化](浙江省河湖长制规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级河湖长设置。按省级河道、重大跨设区市引调水工程和太湖浙江片划分省级河湖长设置条件。 -/
inductive WaterUnit4 where
  | provincialChannel
  | diversion (major acrossPrefectureCities : Bool)
  | taiLakeZhejiang
  | other

inductive ProvincialChief4 where
  | river | lake | none
  deriving DecidableEq

def provincialChief (unit : WaterUnit4) : ProvincialChief4 :=
  match unit with
  | .provincialChannel => .river
  | .diversion major acrossCities => if major && acrossCities then .river else .none
  | .taiLakeZhejiang => .lake
  | .other => .none

theorem majorCrossCityDiversionRequiresRiverChief :
    provincialChief (.diversion true true) = .river := rfl

example : provincialChief .taiLakeZhejiang = .lake := rfl
example : provincialChief (.diversion true false) = .none := rfl
example : provincialChief (.diversion false true) = .none := rfl
```

</details>

### [浙江省沿海船舶边防治安管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3)

索引公布日 2012-11-29。

> 第三条　省和沿海设区的市、县（市、区）人民政府应当加强对沿海船舶边防治安管理工作的领导，建立健全协调机制，及时研究解决工作中的重大问题，并将沿海船舶边防治安管理有关经费列入本级财政预算。

[第 3 条 · 本级财政预算 · 查看 Lean 形式化](浙江省沿海船舶边防治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级财政预算。省人民政府和沿海设区的市、沿海县级人民政府应当将沿海船舶边防治安管理有关经费列入本级财政预算。 -/
inductive CoastalBudgetLevel where
  | province | cityWithDistricts | countyLevel | other

def coastalBudgetRequired (level : CoastalBudgetLevel) (coastal : Bool) : Bool :=
  match level with
  | .province => true
  | .cityWithDistricts | .countyLevel => coastal
  | .other => false

theorem provinceBudgetRequired (coastal : Bool) :
    coastalBudgetRequired .province coastal = true := rfl

example : coastalBudgetRequired .countyLevel true = true := by decide
example : coastalBudgetRequired .cityWithDistricts false = false := by decide
example : coastalBudgetRequired .other true = false := by decide
```

</details>

> 第六条　出海船舶应当向船籍港所在地公安边防部门申请办理船舶户籍注册，领取《出海船舶户口簿》。从事远洋渔业生产、国际客货运输、国内固定航线客运以及国家规定免予办理的船舶除外。
> 非沿海地区的出海船舶，可以向其作业地的公安边防部门申领《出海船舶户口簿》。
> 本条例所称船籍港，是指船舶办理所有权登记的港口。

[第 6 条 · 出海船舶户籍注册义务 · 查看 Lean 形式化](浙江省沿海船舶边防治安管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出海船舶户籍注册义务。出海船舶原则上须申请办理船舶户籍注册并领取户口簿，远洋渔业生产、国际客货运输、国内固定航线客运及国家规定免办的船舶除外。 -/
def vesselRegistrationRequired (seagoing distantWaterFishing internationalTransport
    fixedRoutePassenger nationalExemption : Bool) : Bool :=
  seagoing && !(distantWaterFishing || internationalTransport ||
    fixedRoutePassenger || nationalExemption)

theorem fixedRoutePassenger_exempt
    (seagoing distantWaterFishing internationalTransport nationalExemption : Bool) :
    vesselRegistrationRequired seagoing distantWaterFishing internationalTransport
      true nationalExemption = false := by
  cases seagoing <;> cases distantWaterFishing <;> cases internationalTransport <;>
    cases nationalExemption <;> decide

example : vesselRegistrationRequired true false false false false = true := by decide
example : vesselRegistrationRequired true false true false false = false := by decide
example : vesselRegistrationRequired false false false false false = false := by decide
```

</details>

### [浙江省法律援助条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512)

索引公布日 2016-09-29。

> 第十条　有下列情形的刑事案件当事人，可以申请法律援助：
> （一）犯罪嫌疑人在被侦查机关第一次讯问后或者采取强制措施之日起，因经济困难没有聘请律师的；
> （二）公诉案件中的被害人及其法定代理人或者近亲属，自案件移送审查起诉之日起，因经济困难没有委托诉讼代理人的；
> （三）自诉案件的自诉人及其法定代理人，自案件被人民法院受理之日起，因经济困难没有委托诉讼代理人的。

[第 10 条 · 刑事案件犯罪嫌疑人 · 查看 Lean 形式化](浙江省法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 刑事案件犯罪嫌疑人。建模首次讯问或采取强制措施的时间门槛，以及因经济困难未聘请律师的条件 -/
def suspectMayApply (firstQuestioningOccurred coerciveMeasureTaken financiallyUnableToRetainCounsel : Bool) : Bool :=
  (firstQuestioningOccurred || coerciveMeasureTaken) && financiallyUnableToRetainCounsel

theorem coerciveMeasureSatisfiesTiming (firstQuestioningOccurred : Bool) :
    suspectMayApply firstQuestioningOccurred true true = true := by
  cases firstQuestioningOccurred <;> decide

example : suspectMayApply false true true = true := by decide
example : suspectMayApply true false false = false := by decide
```

</details>

> 第十五条　申请法律援助，应当向法律援助机构提出书面申请，并提交下列证明、材料：
> （一）身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明；
> （二）申请人所在地的乡镇人民政府、街道办事处或者有关单位出具的申请人及其家庭成员经济状况的证明；
> （三）申请法律援助的事项及相关的证明、证据材料。
> 申请人为无民事行为能力人、限制民事行为能力人的，由其监护人或者法定代理人代为申请。

[第 15 条 · 申请材料 · 查看 Lean 形式化](浙江省法律援助条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请材料。建模书面申请、身份证明、经济证明、事项及相关证明证据，以及代为申请时的代理权证明 -/
def filingComplete (written identityProof financesProof matterAndEvidence proxy authorityProof : Bool) : Bool :=
  written && identityProof && financesProof && matterAndEvidence && (!proxy || authorityProof)

theorem missingAuthorityDefeatsRepresentativeFiling
    (written identityProof financesProof matterAndEvidence : Bool) :
    filingComplete written identityProof financesProof matterAndEvidence true false = false := by
  simp [filingComplete]

example : filingComplete true true true true false false = true := by decide
example : filingComplete true true true true true false = false := by decide
```

</details>

### [浙江省流动人口居住登记条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974)

索引公布日 2016-03-31。

> 第十六条　流动人口在居住地居住半年以上，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以依照本条例规定申领《浙江省居住证》。
> 前款规定的居住时间自申报居住登记之日起计算。属于居住地县级以上人民政府规定的投资创业、引进人才的，申领《浙江省居住证》不受前款规定限制。

[第 16 条 · 居住证普通申领条件及例外 · 查看 Lean 形式化](浙江省流动人口居住登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住证普通申领条件及例外。自申报居住登记之日起居住满半年，并具备合法稳定就业、合法稳定住所或连续就读之一；符合居住地县级以上人民政府所定投资创业或引进人才情形的免受上述限制 -/
def permitEligible (months : Nat) (employment housing study exceptionApplies : Bool) : Bool :=
  exceptionApplies || (decide (6 ≤ months) && (employment || housing || study))

theorem eligibilityUnderSixMonths (months : Nat) (short : months < 6)
    (employment housing study exceptionApplies : Bool) :
    permitEligible months employment housing study exceptionApplies = exceptionApplies := by
  simp [permitEligible, Nat.not_le_of_gt short]

example : permitEligible 6 false true false false = true := by decide
example : permitEligible 5 true true true false = false := by decide
example : permitEligible 0 false false false true = true := by decide
```

</details>

> 第十七条　申领《浙江省居住证》，应当向居住地公安派出所或者受公安机关委托的服务管理机构提交本人有效身份证件或者身份证明、相片，就业、居住或者就读的证明材料。

[第 17 条 · 居住证申请提交材料 · 查看 Lean 形式化](浙江省流动人口居住登记条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住证申请提交材料。提交有效身份证件或者身份证明、相片，以及就业、居住或者就读的证明材料 -/
def permitMaterials (identityDocument identityProof photo employment housing study : Bool) : Bool :=
  (identityDocument || identityProof) && photo && (employment || housing || study)

theorem materialsWithIdentityProofAndPhoto (employment housing study : Bool) :
    permitMaterials false true true employment housing study = true ↔
      employment = true ∨ housing = true ∨ study = true := by
  cases employment <;> cases housing <;> cases study <;> decide

example : permitMaterials false true true false false true = true := by decide
example : permitMaterials true false false true true true = false := by decide
```

</details>

### [浙江省海域使用管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd)

索引公布日 2017-09-30，施行日 2017-09-30。

> 第二十八条　需要同时占用海域和土地的用海用地项目，相应的海域和土地尚未确定使用权人的，该海域使用权和土地使用权的主体和期限应当一致。

[第 28 条 · 海域与土地使用权一致要求 · 查看 Lean 形式化](浙江省海域使用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海域与土地使用权一致要求。项目必须同时占用海域和土地且两者尚未确定使用权人时，要求两项权利主体和期限均一致 -/
def jointUseConsistency (usesBoth seaNoHolder landNoHolder : Bool)
    (seaHolder landHolder seaTerm landTerm : Nat) : Prop :=
  (usesBoth = true ∧ seaNoHolder = true ∧ landNoHolder = true) →
    seaHolder = landHolder ∧ seaTerm = landTerm

theorem differentTermsFail (holder seaTerm landTerm : Nat) (h : seaTerm ≠ landTerm) :
    ¬ jointUseConsistency true true true holder holder seaTerm landTerm := by
  intro compliance
  exact h (compliance ⟨rfl, rfl, rfl⟩).2

example : jointUseConsistency true true true 1 1 8 8 := by
  intro _
  exact ⟨rfl, rfl⟩

example : ¬ jointUseConsistency true true true 1 1 8 9 :=
  differentTermsFail 1 8 9 (by decide)
```

</details>

> 第三十七条　填海形成土地的使用权期限为海域使用权期限的剩余期限。剩余期限超过法律、法规规定的土地使用权最高期限的，填海形成土地的使用权期限按照法律、法规规定的最高期限确定。

[第 37 条 · 填海形成土地的使用权期限 · 查看 Lean 形式化](浙江省海域使用管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 填海形成土地的使用权期限。取海域使用权剩余期限与法定土地使用权最高期限的较小值，两个期限使用相同单位 -/
def reclaimedLandTerm (remaining maximum : Nat) : Nat := min remaining maximum

theorem termCappedWhenExceeded (remaining maximum : Nat) (h : maximum < remaining) :
    reclaimedLandTerm remaining maximum = maximum :=
  Nat.min_eq_right (Nat.le_of_lt h)

example : reclaimedLandTerm 30 20 = 20 := by decide
example : reclaimedLandTerm 10 20 ≠ 20 := by decide
```

</details>

### [浙江省海塘建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2)

索引公布日 2022-07-29，施行日 2022-09-01。

> 第八条　设区的市、县（市）水行政主管部门应当根据海塘建设规划组织编制海塘建设专项规划，经同级自然资源主管部门审查后，报本级人民政府批准。
> 海塘建设专项规划的主要内容纳入设区的市、县（市）国土空间详细规划。

[第 8 条 · 海塘建设专项规划 · 查看 Lean 形式化](浙江省海塘建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海塘建设专项规划。水行政主管部门依海塘建设规划组织编制，经同级自然资源主管部门审查后报本级人民政府批准，并将主要内容纳入国土空间详细规划 -/
def specialPlanSteps (preparedUnderConstructionPlan reviewedBeforeSubmission
    approvedByGovernment mainContentsIncluded : Bool) : Bool :=
  preparedUnderConstructionPlan && reviewedBeforeSubmission &&
    approvedByGovernment && mainContentsIncluded

theorem review_required_before_submission (prepared approved included : Bool) :
    specialPlanSteps prepared false approved included = false := by
  simp [specialPlanSteps]

example : specialPlanSteps true true true true = true := by decide
example : specialPlanSteps true false true true = false := by decide
```

</details>

> 第十条　海塘根据防潮（洪）标准分为四级：
> （一）防潮（洪）标准一百年一遇以上的，为一级海塘；
> （二）防潮（洪）标准五十年一遇以上不足一百年一遇的，为二级海塘；
> （三）防潮（洪）标准三十年一遇以上不足五十年一遇的，为三级海塘；
> （四）防潮（洪）标准二十年一遇以上不足三十年一遇的，为四级海塘。

[第 10 条 · 防潮（洪）标准分级 · 查看 Lean 形式化](浙江省海塘建设管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防潮（洪）标准分级。按防潮（洪）标准重现期的年数适用四级门槛 -/
def seawallGrade (years : Nat) : Option Nat :=
  if 100 ≤ years then some 1
  else if 50 ≤ years then some 2
  else if 30 ≤ years then some 3
  else if 20 ≤ years then some 4
  else none

theorem grade_two_on_fifty_to_under_hundred {years : Nat}
    (lower : 50 ≤ years) (upper : years < 100) :
    seawallGrade years = some 2 := by
  simp [seawallGrade, Nat.not_le.mpr upper, lower]

example : seawallGrade 50 = some 2 := by decide
example : seawallGrade 100 = some 1 := by decide
example : seawallGrade 30 = some 3 := by decide
example : seawallGrade 20 = some 4 := by decide
example : seawallGrade 19 = none := by decide
```

</details>

### [浙江省海洋经济高质量发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97)

索引公布日 2025-12-23，施行日 2026-03-01。

> 第三十五条　省交通运输、海洋经济、商务、海事等部门和沿海设区的市、县（市、区）人民政府，应当完善绿色新型船用燃料加注站布局，优化绿色能源船舶加注监管方式，推广使用新能源船舶和港口岸电。
> 港口运营企业应当采用清洁化生产方式，逐步扩大港口清洁能源设备、船舶和车辆应用规模。

[第 35 条 · 港口运营企业的清洁化生产 · 查看 Lean 形式化](浙江省海洋经济高质量发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港口运营企业的清洁化生产。企业采用清洁化生产方式，并逐步扩大港口清洁能源设备、船舶和车辆应用规模 -/
def cleanPortOperations (cleanProduction expandedCleanEquipment expandedCleanVessels
    expandedCleanVehicles : Bool) : Bool :=
  cleanProduction && expandedCleanEquipment && expandedCleanVessels && expandedCleanVehicles

theorem omittingCleanEnergyVehiclesFails (cleanProduction expandedCleanEquipment
    expandedCleanVessels : Bool) :
    cleanPortOperations cleanProduction expandedCleanEquipment expandedCleanVessels false =
      false := by
  cases cleanProduction <;> cases expandedCleanEquipment <;> cases expandedCleanVessels <;> rfl

example : cleanPortOperations true true true true = true := by decide
example : cleanPortOperations true true true false = false := by decide
```

</details>

> 第五十二条　发展改革、水行政等部门应当保障重大海洋经济项目和产业发展合理用能、用水需求，给予海洋经济发展省级重大项目和产业发展用能、用水总量指标支持。

[第 52 条 · 发展改革、水行政等部门对重大海洋经济项目和产业发展的保障 · 查看 Lean 形式化](浙江省海洋经济高质量发展促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展改革、水行政等部门对重大海洋经济项目和产业发展的保障。合理的用能、用水需求应获保障，海洋经济发展省级重大项目和产业发展应获用能、用水总量指标支持 -/
def marineResourceDutiesMet (reasonableEnergyNeed reasonableWaterNeed qualifiesForQuota
    energyNeedMet waterNeedMet energyQuotaSupported waterQuotaSupported : Bool) : Bool :=
  (!reasonableEnergyNeed || energyNeedMet) && (!reasonableWaterNeed || waterNeedMet) &&
    (!qualifiesForQuota || (energyQuotaSupported && waterQuotaSupported))

theorem energyQuotaDoesNotReplaceWaterQuota (reasonableEnergyNeed reasonableWaterNeed : Bool) :
    marineResourceDutiesMet reasonableEnergyNeed reasonableWaterNeed true true true true false =
      false := by
  cases reasonableEnergyNeed <;> cases reasonableWaterNeed <;> rfl

example : marineResourceDutiesMet true true true true true true true = true := by decide
example : marineResourceDutiesMet true true true true true true false = false := by decide
example : marineResourceDutiesMet true false false false false false false = false := by decide
```

</details>

### [浙江省消防条例](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8)

索引公布日 2021-11-25，施行日 2021-11-25。

> 第十五条　从事家庭生产加工、农家乐、民宿等生产经营活动的，应当落实防火分隔、安全疏散等消防安全措施，配备必要的消防设施、器材，做好消防安全工作；农家乐、民宿的消防安全具体要求，由省人民政府另行制定。
> 有固定生产经营场所且具有一定规模的个体工商户，应当履行消防法规定的单位消防安全职责。

[第 15 条 · 固定生产经营场所的个体工商户 · 查看 Lean 形式化](浙江省消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 固定生产经营场所的个体工商户。具备固定生产经营场所且达到一定规模的个体工商户，应履行消防法规定的单位消防安全职责。 -/
def triggersUnitDuties (individualBusiness fixedPremises sufficientScale : Bool) : Bool :=
  individualBusiness && fixedPremises && sufficientScale

theorem scaleIsRequiredForUnitDuties (individualBusiness fixedPremises : Bool) :
    triggersUnitDuties individualBusiness fixedPremises false = false := by
  simp [triggersUnitDuties]

example : triggersUnitDuties true true true = true := by decide
example : triggersUnitDuties true false true = false := by decide
example : triggersUnitDuties false true true = false := by decide
```

</details>

> 第四十四条　每年11月为全省消防安全宣传月，11月9日为全省消防日。在消防安全宣传月、消防日，各级人民政府应当集中开展消防安全宣传教育活动。

[第 44 条 · 各级人民政府集中开展消防安全宣传教育活动的日期 · 查看 Lean 形式化](浙江省消防条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府集中开展消防安全宣传教育活动的日期。以有效公历日期为输入，每年十一月为宣传月，十一月九日同时为消防日。各级人民政府在宣传月和消防日集中开展消防安全宣传教育活动。 -/
def isFireSafetyMonth (month : Nat) : Bool := month == 11

def isFireSafetyDay (month day : Nat) : Bool := isFireSafetyMonth month && day == 9

def requiresPublicEducation (isPeopleGovernment : Bool) (month day : Nat) : Bool :=
  isPeopleGovernment && (isFireSafetyMonth month || isFireSafetyDay month day)

theorem fireSafetyDayFallsWithinCampaign (month day : Nat)
    (h : isFireSafetyDay month day = true) : requiresPublicEducation true month day = true := by
  simp [requiresPublicEducation, h]

example : requiresPublicEducation true 11 1 = true := by decide
example : requiresPublicEducation true 11 9 = true := by decide
example : requiresPublicEducation true 12 9 = false := by decide
example : requiresPublicEducation false 11 9 = false := by decide
```

</details>

### [浙江省渔业管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第十七条　海洋捕捞渔船实行船网工具指标控制。制造、更新改造、购置、进口捕捞渔船的数量、功率不得超过捕捞船网工具控制指标。捕捞渔船船网工具控制指标的分配办法按照国家规定执行。

[第 17 条 · 海洋捕捞渔船船网工具控制指标 · 查看 Lean 形式化](浙江省渔业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海洋捕捞渔船船网工具控制指标。制造、更新改造、购置、进口的捕捞渔船数量和功率分别不得超过控制指标。 -/
def withinFleetLimits (vessels power vesselLimit powerLimit : Nat) : Prop :=
  vessels ≤ vesselLimit ∧ power ≤ powerLimit

theorem fleetLimitsMonotone {vessels power vesselLimit powerLimit newVesselLimit newPowerLimit : Nat}
    (compliant : withinFleetLimits vessels power vesselLimit powerLimit)
    (vesselIncrease : vesselLimit ≤ newVesselLimit)
    (powerIncrease : powerLimit ≤ newPowerLimit) :
    withinFleetLimits vessels power newVesselLimit newPowerLimit :=
  ⟨Nat.le_trans compliant.1 vesselIncrease, Nat.le_trans compliant.2 powerIncrease⟩

example : withinFleetLimits 3 120 3 120 := by unfold withinFleetLimits; decide
example : ¬ withinFleetLimits 3 121 3 120 := by unfold withinFleetLimits; decide
example : ¬ withinFleetLimits 4 100 3 120 := by unfold withinFleetLimits; decide
```

</details>

> 第四十六条　禁止在禁渔区、禁渔期进行捕捞。
> 除国家有关禁渔区、禁渔期规定外，县级以上人民政府可以根据本地区渔业资源和渔业生产的实际情况设立禁渔区、禁渔期。县级以上人民政府设立的禁渔区、禁渔期应当报省渔业行政主管部门批准。

[第 46 条 · 禁渔区和禁渔期的捕捞限制 · 查看 Lean 形式化](浙江省渔业管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁渔区和禁渔期的捕捞限制。在禁渔区或禁渔期进行捕捞均属禁止。 -/
def closureBarsFishing (inClosedArea duringClosedPeriod : Bool) : Bool :=
  inClosedArea || duringClosedPeriod

theorem eitherClosureBarsFishing (inClosedArea duringClosedPeriod : Bool) :
    closureBarsFishing inClosedArea duringClosedPeriod = true ↔
      inClosedArea = true ∨ duringClosedPeriod = true := by
  simp [closureBarsFishing, Bool.or_eq_true]

example : closureBarsFishing true false = true := by decide
example : closureBarsFishing false true = true := by decide
example : closureBarsFishing false false = false := by decide
```

</details>

### [浙江省渔港渔业船舶管理条例](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第七条　全省渔港布局规划和渔港建设规划的编制应当有利于渔业产业结构的调整和渔港经济的发展，符合海洋功能区划、城市总体规划、土地利用总体规划和防洪规划等相关规划，并与港口总体规划相衔接。

[第 7 条 · 渔港规划的编制 · 查看 Lean 形式化](浙江省渔港渔业船舶管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔港规划的编制。编制规划须有利于产业结构调整和渔港经济发展，符合所列相关规划并与港口总体规划衔接。 -/
def fishingPortPlanningConditions
    (supportsRestructuring supportsDevelopment marine urban land flood portLink : Bool) : Bool :=
  supportsRestructuring && supportsDevelopment && marine && urban && land && flood && portLink
theorem portPlanLinkRequired (portLink : Bool) :
    fishingPortPlanningConditions true true true true true true portLink = portLink := by
  cases portLink <;> rfl

example : fishingPortPlanningConditions true true true true true true true = true := by decide
example : fishingPortPlanningConditions true true true true true true false = false := by decide
```

</details>

> 第十条　渔港建设实行谁投资谁受益的原则。渔港建设的投资者可以对渔港享有使用权和经营权。
> 渔港建设新增的土地，可以经县级以上人民政府登记发证后，由投资者享有使用权，用于开发经营。

[第 10 条 · 渔港建设新增土地 · 查看 Lean 形式化](浙江省渔港渔业船舶管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔港建设新增土地。投资者对渔港建设新增土地的使用权以县级以上人民政府登记发证为条件。 -/
def qualifiesForNewPortLandUse
    (isInvestor newlyAdded atLeastCounty registered certificateIssued : Bool) : Bool :=
  isInvestor && newlyAdded && atLeastCounty && registered && certificateIssued
theorem registrationBelowCountyInsufficient (investor added registered issued : Bool) :
    qualifiesForNewPortLandUse investor added false registered issued = false := by
  simp [qualifiesForNewPortLandUse]

example : qualifiesForNewPortLandUse true true true true true = true := by decide
example : qualifiesForNewPortLandUse true true true true false = false := by decide
```

</details>

### [浙江省温州生态园保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5)

2006年11月30日通过，按2026年7月31日修改决定第四部分整理。原始快照正文错配，未据其翻译。第七、十、十四、十六条有修正，原第二十八条删除，原第二十九条前移。下列引文为定位关键词，规则说明限于翻译的分支。

> 第一条（关键词节选）　……生态安全……

[第 1 条 · 生态安全相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 立法目的中的环境改善、安全维护和持续发展。
def branch_park_1 (environmentQuality ecologicalSafety sustainability : Bool) : Bool :=
  environmentQuality && (ecologicalSafety && sustainability)

theorem rule_park_1 (environmentQuality ecologicalSafety sustainability : Bool) :
    branch_park_1 environmentQuality ecologicalSafety sustainability = true ↔
      environmentQuality = true ∧ (ecologicalSafety = true ∧ sustainability = true) := by
  simp [branch_park_1]
example : branch_park_1 true true true = true := by decide
example : branch_park_1 false true true = false := by decide
example : branch_park_1 true false true = false := by decide
example : branch_park_1 true true false = false := by decide
```

</details>

> 第二条（关键词节选）　……规划……

[第 2 条 · 规划相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 地点须按经批准的总体规划核定。判断该地点的工作是否属于四类事项之一。
def branch_park_2 (insideBoundary planning protection development management : Bool) : Bool :=
  insideBoundary && (planning || (protection || (development || management)))

theorem rule_park_2 (insideBoundary planning protection development management : Bool) :
    branch_park_2 insideBoundary planning protection development management = true ↔
      insideBoundary = true ∧ (planning = true ∨ (protection = true ∨ (development = true ∨ management = true))) := by
  simp [branch_park_2]
example : branch_park_2 true false false false true = true := by decide
example : branch_park_2 false false false false true = false := by decide
example : branch_park_2 true true false false false = true := by decide
example : branch_park_2 true false false false false = false := by decide
example : branch_park_2 true false true false false = true := by decide
example : branch_park_2 true false false true false = true := by decide
```

</details>

> 第三条（关键词节选）　……发展规划……

[第 3 条 · 发展规划相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 将园区规划等事项纳入温州市经济社会发展规划，其他原则另核。
def branch_park_3 (parkFunctions cityEconomicPlan citySocialPlan : Bool) : Bool :=
  parkFunctions && (cityEconomicPlan && citySocialPlan)

theorem rule_park_3 (parkFunctions cityEconomicPlan citySocialPlan : Bool) :
    branch_park_3 parkFunctions cityEconomicPlan citySocialPlan = true ↔
      parkFunctions = true ∧ (cityEconomicPlan = true ∧ citySocialPlan = true) := by
  simp [branch_park_3]
example : branch_park_3 true true true = true := by decide
example : branch_park_3 false true true = false := by decide
example : branch_park_3 true false true = false := by decide
example : branch_park_3 true true false = false := by decide
```

</details>

> 第四条（关键词节选）　……财政预算……

[第 4 条 · 财政预算相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 列举四类工作所需费用纳入政府预算。
def branch_park_4 (planningCost protectionCost buildingCost managementCost budgeted : Bool) : Bool :=
  (planningCost || (protectionCost || (buildingCost || managementCost))) && budgeted

theorem rule_park_4 (planningCost protectionCost buildingCost managementCost budgeted : Bool) :
    branch_park_4 planningCost protectionCost buildingCost managementCost budgeted = true ↔
      (planningCost = true ∨ (protectionCost = true ∨ (buildingCost = true ∨ managementCost = true))) ∧ budgeted = true := by
  simp [branch_park_4]
example : branch_park_4 true false false false true = true := by decide
example : branch_park_4 false false false false true = false := by decide
example : branch_park_4 false true false false true = true := by decide
example : branch_park_4 false false true false true = true := by decide
example : branch_park_4 false false false true true = true := by decide
example : branch_park_4 false false false true false = false := by decide
```

</details>

> 第五条（关键词节选）　……奖励……

[第 5 条 · 奖励相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 保护成效显著时由政府奖励单位或个人。
def branch_park_5 (entity individual outstandingProtection govtReward : Bool) : Bool :=
  (entity || individual) && (outstandingProtection && govtReward)

theorem rule_park_5 (entity individual outstandingProtection govtReward : Bool) :
    branch_park_5 entity individual outstandingProtection govtReward = true ↔
      (entity = true ∨ individual = true) ∧ (outstandingProtection = true ∧ govtReward = true) := by
  simp [branch_park_5]
example : branch_park_5 true false true true = true := by decide
example : branch_park_5 false false true true = false := by decide
example : branch_park_5 false true true true = true := by decide
example : branch_park_5 false true false true = false := by decide
example : branch_park_5 false true true false = false := by decide
```

</details>

> 第六条（关键词节选）　……监督……

[第 6 条 · 监督相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 管委会对相关部门园区工作的监督和协调职责。
def branch_park_6 (committee relevantDepartments oversight coordination : Bool) : Bool :=
  committee && (relevantDepartments && (oversight && coordination))

theorem rule_park_6 (committee relevantDepartments oversight coordination : Bool) :
    branch_park_6 committee relevantDepartments oversight coordination = true ↔
      committee = true ∧ (relevantDepartments = true ∧ (oversight = true ∧ coordination = true)) := by
  simp [branch_park_6]
example : branch_park_6 true true true true = true := by decide
example : branch_park_6 false true true true = false := by decide
example : branch_park_6 true false true true = false := by decide
example : branch_park_6 true true false true = false := by decide
example : branch_park_6 true true true false = false := by decide
```

</details>

> 第七条（关键词节选）　……市场监督管理……

[第 7 条 · 市场监督管理相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 修正后所列市级部门经市政府或相应权限部门批准可在园区设置派出机构。
def branch_park_7 (listedMunicipalDept cityApproval competentApproval : Bool) : Bool :=
  listedMunicipalDept && (cityApproval || competentApproval)

theorem rule_park_7 (listedMunicipalDept cityApproval competentApproval : Bool) :
    branch_park_7 listedMunicipalDept cityApproval competentApproval = true ↔
      listedMunicipalDept = true ∧ (cityApproval = true ∨ competentApproval = true) := by
  simp [branch_park_7]
example : branch_park_7 true false true = true := by decide
example : branch_park_7 false false true = false := by decide
example : branch_park_7 true true false = true := by decide
example : branch_park_7 true false false = false := by decide
```

</details>

> 第八条（关键词节选）　……批准……

[第 8 条 · 批准相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 管委会设立管理机构的市政府批准前提与组织原则，不推定必须设立。
def branch_park_8 (committee cityApproval streamlined unified efficient : Bool) : Bool :=
  committee && (cityApproval && (streamlined && (unified && efficient)))

theorem rule_park_8 (committee cityApproval streamlined unified efficient : Bool) :
    branch_park_8 committee cityApproval streamlined unified efficient = true ↔
      committee = true ∧ (cityApproval = true ∧ (streamlined = true ∧ (unified = true ∧ efficient = true))) := by
  simp [branch_park_8]
example : branch_park_8 true true true true true = true := by decide
example : branch_park_8 false true true true true = false := by decide
example : branch_park_8 true false true true true = false := by decide
example : branch_park_8 true true false true true = false := by decide
example : branch_park_8 true true true false true = false := by decide
example : branch_park_8 true true true true false = false := by decide
```

</details>

> 第九条（关键词节选）　……审查同意……

[第 9 条 · 审查同意相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 市政府组织编制、经市级有关立法部门审查同意再报省政府批准，顺序须另有记录。
def branch_park_9 (cityDraft cityReview provincialApproval ordered : Bool) : Bool :=
  cityDraft && (cityReview && (provincialApproval && ordered))

theorem rule_park_9 (cityDraft cityReview provincialApproval ordered : Bool) :
    branch_park_9 cityDraft cityReview provincialApproval ordered = true ↔
      cityDraft = true ∧ (cityReview = true ∧ (provincialApproval = true ∧ ordered = true)) := by
  simp [branch_park_9]
example : branch_park_9 true true true true = true := by decide
example : branch_park_9 false true true true = false := by decide
example : branch_park_9 true false true true = false := by decide
example : branch_park_9 true true false true = false := by decide
example : branch_park_9 true true true false = false := by decide
```

</details>

> 第十条（关键词节选）　……温州市国土空间总体规划……

[第 10 条 · 温州市国土空间总体规划相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 采用修正后第一项，园区总体规划须同时符合本市经济社会发展规划与空间规划。
def branch_park_10 (economicSocialPlan spatialMasterPlan : Bool) : Bool :=
  economicSocialPlan && spatialMasterPlan

theorem rule_park_10 (economicSocialPlan spatialMasterPlan : Bool) :
    branch_park_10 economicSocialPlan spatialMasterPlan = true ↔
      economicSocialPlan = true ∧ spatialMasterPlan = true := by
  simp [branch_park_10]
example : branch_park_10 true true = true := by decide
example : branch_park_10 false true = false := by decide
example : branch_park_10 true false = false := by decide
```

</details>

> 第十一条（关键词节选）　……备案……

[第 11 条 · 备案相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 两类规划由管委会依总规组织编制，报市政府批准实施并报市级有关立法部门备案。
def branch_park_11 (detailed specialPlan committeeDraft followsMaster cityApproval cityFiling : Bool) : Bool :=
  (detailed || specialPlan) && (committeeDraft && (followsMaster && (cityApproval && cityFiling)))

theorem rule_park_11 (detailed specialPlan committeeDraft followsMaster cityApproval cityFiling : Bool) :
    branch_park_11 detailed specialPlan committeeDraft followsMaster cityApproval cityFiling = true ↔
      (detailed = true ∨ specialPlan = true) ∧ (committeeDraft = true ∧ (followsMaster = true ∧ (cityApproval = true ∧ cityFiling = true))) := by
  simp [branch_park_11]
example : branch_park_11 true false true true true true = true := by decide
example : branch_park_11 false false true true true true = false := by decide
example : branch_park_11 false true true true true true = true := by decide
example : branch_park_11 false true false true true true = false := by decide
example : branch_park_11 false true true false true true = false := by decide
example : branch_park_11 false true true true false true = false := by decide
example : branch_park_11 false true true true true false = false := by decide
```

</details>

> 第十二条（关键词节选）　……原审批程序……

[第 12 条 · 原审批程序相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L203)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 保护管理确需修改规划时按原有程序报批。
def branch_park_12 (protectionNeed amendmentNecessary originalProcedure : Bool) : Bool :=
  protectionNeed && (amendmentNecessary && originalProcedure)

theorem rule_park_12 (protectionNeed amendmentNecessary originalProcedure : Bool) :
    branch_park_12 protectionNeed amendmentNecessary originalProcedure = true ↔
      protectionNeed = true ∧ (amendmentNecessary = true ∧ originalProcedure = true) := by
  simp [branch_park_12]
example : branch_park_12 true true true = true := by decide
example : branch_park_12 false true true = false := by decide
example : branch_park_12 true false true = false := by decide
example : branch_park_12 true true false = false := by decide
```

</details>

> 第十三条（关键词节选）　……科学论证……

[第 13 条 · 科学论证相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L219)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 编制或修订三类规划时听取意见且进行论证。
def branch_park_13 (draft revise listedPlan consultViews scientificReview : Bool) : Bool :=
  (draft || revise) && (listedPlan && (consultViews && scientificReview))

theorem rule_park_13 (draft revise listedPlan consultViews scientificReview : Bool) :
    branch_park_13 draft revise listedPlan consultViews scientificReview = true ↔
      (draft = true ∨ revise = true) ∧ (listedPlan = true ∧ (consultViews = true ∧ scientificReview = true)) := by
  simp [branch_park_13]
example : branch_park_13 true false true true true = true := by decide
example : branch_park_13 false false true true true = false := by decide
example : branch_park_13 false true true true true = true := by decide
example : branch_park_13 false true false true true = false := by decide
example : branch_park_13 false true true false true = false := by decide
example : branch_park_13 false true true true false = false := by decide
```

</details>

> 第十四条（关键词节选）　……生态环境影响评价……

[第 14 条 · 生态环境影响评价相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L237)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 按修正后第二款，相关部门办理列举审批或核发事项前征求管委会意见。
def branch_park_14 (evaluationApproval sitingOpinion landPlanningPermit consultCommitteeBefore : Bool) : Bool :=
  (evaluationApproval || (sitingOpinion || landPlanningPermit)) && consultCommitteeBefore

theorem rule_park_14 (evaluationApproval sitingOpinion landPlanningPermit consultCommitteeBefore : Bool) :
    branch_park_14 evaluationApproval sitingOpinion landPlanningPermit consultCommitteeBefore = true ↔
      (evaluationApproval = true ∨ (sitingOpinion = true ∨ landPlanningPermit = true)) ∧ consultCommitteeBefore = true := by
  simp [branch_park_14]
example : branch_park_14 true false false true = true := by decide
example : branch_park_14 false false false true = false := by decide
example : branch_park_14 false true false true = true := by decide
example : branch_park_14 false false true true = true := by decide
example : branch_park_14 false false true false = false := by decide
```

</details>

> 第十五条（关键词节选）　……基础设施……

[第 15 条 · 基础设施相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L254)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 管委会和相关部门依规划推进基础设施管理与综合整治。
def branch_park_15 (jointWork followsPlan infrastructureManagement environmentalRemediation : Bool) : Bool :=
  jointWork && (followsPlan && (infrastructureManagement && environmentalRemediation))

theorem rule_park_15 (jointWork followsPlan infrastructureManagement environmentalRemediation : Bool) :
    branch_park_15 jointWork followsPlan infrastructureManagement environmentalRemediation = true ↔
      jointWork = true ∧ (followsPlan = true ∧ (infrastructureManagement = true ∧ environmentalRemediation = true)) := by
  simp [branch_park_15]
example : branch_park_15 true true true true = true := by decide
example : branch_park_15 false true true true = false := by decide
example : branch_park_15 true false true true = false := by decide
example : branch_park_15 true true false true = false := by decide
example : branch_park_15 true true true false = false := by decide
```

</details>

> 第十六条（关键词节选）　……公共利益……

[第 16 条 · 公共利益相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L271)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 依修正后第二款，公共利益需要且依法征收列举财产时保障被征收人权益。补偿安置办法另核。
def branch_park_16 (publicInterest lawfulExpropriation collectiveLand premises otherRealty rightsProtected : Bool) : Bool :=
  publicInterest && (lawfulExpropriation && ((collectiveLand || (premises || otherRealty)) && rightsProtected))

theorem rule_park_16 (publicInterest lawfulExpropriation collectiveLand premises otherRealty rightsProtected : Bool) :
    branch_park_16 publicInterest lawfulExpropriation collectiveLand premises otherRealty rightsProtected = true ↔
      publicInterest = true ∧ (lawfulExpropriation = true ∧ ((collectiveLand = true ∨ (premises = true ∨ otherRealty = true)) ∧ rightsProtected = true)) := by
  simp [branch_park_16]
example : branch_park_16 true true false false true true = true := by decide
example : branch_park_16 false true false false true true = false := by decide
example : branch_park_16 true false false false true true = false := by decide
example : branch_park_16 true true true false false true = true := by decide
example : branch_park_16 true true false false false true = false := by decide
example : branch_park_16 true true false true false true = true := by decide
example : branch_park_16 true true false false true false = false := by decide
```

</details>

> 第十七条（关键词节选）　……工业项目……

[第 17 条 · 工业项目相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L290)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅检查园内工业项目新增、改建或扩建的禁止分支，既存企业处置另核。
def branch_park_17 (inPark industrial newProject alteration expansion : Bool) : Bool :=
  inPark && (industrial && (newProject || (alteration || expansion)))

theorem rule_park_17 (inPark industrial newProject alteration expansion : Bool) :
    branch_park_17 inPark industrial newProject alteration expansion = true ↔
      inPark = true ∧ (industrial = true ∧ (newProject = true ∨ (alteration = true ∨ expansion = true))) := by
  simp [branch_park_17]
example : branch_park_17 true true false false true = true := by decide
example : branch_park_17 false true false false true = false := by decide
example : branch_park_17 true false false false true = false := by decide
example : branch_park_17 true true true false false = true := by decide
example : branch_park_17 true true false false false = false := by decide
example : branch_park_17 true true false true false = true := by decide
```

</details>

> 第十八条（关键词节选）　……私墓……

[第 18 条 · 私墓相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L308)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 私墓建设及改扩建的禁止分支，生态墓地和已存墓地另核。
def branch_park_18 (inPark privateTomb newTomb alteration expansion : Bool) : Bool :=
  inPark && (privateTomb && (newTomb || (alteration || expansion)))

theorem rule_park_18 (inPark privateTomb newTomb alteration expansion : Bool) :
    branch_park_18 inPark privateTomb newTomb alteration expansion = true ↔
      inPark = true ∧ (privateTomb = true ∧ (newTomb = true ∨ (alteration = true ∨ expansion = true))) := by
  simp [branch_park_18]
example : branch_park_18 true true false false true = true := by decide
example : branch_park_18 false true false false true = false := by decide
example : branch_park_18 true false false false true = false := by decide
example : branch_park_18 true true true false false = true := by decide
example : branch_park_18 true true false false false = false := by decide
example : branch_park_18 true true false true false = true := by decide
```

</details>

> 第十九条（关键词节选）　……严格保护……

[第 19 条 · 严格保护相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L326)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 对园内列举的自然或人文景观按规划实施保护。
def branch_park_19 (inPark naturalFeature culturalFeature followsPlan protectionApplied : Bool) : Bool :=
  inPark && ((naturalFeature || culturalFeature) && (followsPlan && protectionApplied))

theorem rule_park_19 (inPark naturalFeature culturalFeature followsPlan protectionApplied : Bool) :
    branch_park_19 inPark naturalFeature culturalFeature followsPlan protectionApplied = true ↔
      inPark = true ∧ ((naturalFeature = true ∨ culturalFeature = true) ∧ (followsPlan = true ∧ protectionApplied = true)) := by
  simp [branch_park_19]
example : branch_park_19 true false true true true = true := by decide
example : branch_park_19 false false true true true = false := by decide
example : branch_park_19 true true false true true = true := by decide
example : branch_park_19 true false false true true = false := by decide
example : branch_park_19 true false true false true = false := by decide
example : branch_park_19 true false true true false = false := by decide
```

</details>

> 第二十条（关键词节选）　……非指定地点……

[第 20 条 · 非指定地点相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L344)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 第六项，园区内在指定场所以外倾倒或堆放垃圾的禁止行为。
def branch_park_20 (inPark dumping piling garbage designatedPlace : Bool) : Bool :=
  inPark && ((dumping || piling) && (garbage && !designatedPlace))

theorem rule_park_20 (inPark dumping piling garbage designatedPlace : Bool) :
    branch_park_20 inPark dumping piling garbage designatedPlace = true ↔
      inPark = true ∧ ((dumping = true ∨ piling = true) ∧ (garbage = true ∧ designatedPlace = false)) := by
  simp [branch_park_20]
example : branch_park_20 true false true true false = true := by decide
example : branch_park_20 false false true true false = false := by decide
example : branch_park_20 true true false true false = true := by decide
example : branch_park_20 true false false true false = false := by decide
example : branch_park_20 true false true false false = false := by decide
example : branch_park_20 true false true true true = false := by decide
```

</details>

> 第二十一条（关键词节选）　……公示……

[第 21 条 · 公示相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L362)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 符合列明对象和价值要求且未列入文保时，核对园区名录登记与公示。
def branch_park_21 (eligibleObject heritageListed qualifyingValue registered publicNotice : Bool) : Bool :=
  eligibleObject && (!heritageListed && (qualifyingValue && (registered && publicNotice)))

theorem rule_park_21 (eligibleObject heritageListed qualifyingValue registered publicNotice : Bool) :
    branch_park_21 eligibleObject heritageListed qualifyingValue registered publicNotice = true ↔
      eligibleObject = true ∧ (heritageListed = false ∧ (qualifyingValue = true ∧ (registered = true ∧ publicNotice = true))) := by
  simp [branch_park_21]
example : branch_park_21 true false true true true = true := by decide
example : branch_park_21 false false true true true = false := by decide
example : branch_park_21 true true true true true = false := by decide
example : branch_park_21 true false false true true = false := by decide
example : branch_park_21 true false true false true = false := by decide
example : branch_park_21 true false true true false = false := by decide
```

</details>

> 第二十二条（关键词节选）　……服务设施……

[第 22 条 · 服务设施相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L380)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 管委会会同有关部门建立管理制度、加强游览管理并逐步完善服务设施。
def branch_park_22 (jointWork safetySystem visitorManagement progressiveFacilities : Bool) : Bool :=
  jointWork && (safetySystem && (visitorManagement && progressiveFacilities))

theorem rule_park_22 (jointWork safetySystem visitorManagement progressiveFacilities : Bool) :
    branch_park_22 jointWork safetySystem visitorManagement progressiveFacilities = true ↔
      jointWork = true ∧ (safetySystem = true ∧ (visitorManagement = true ∧ progressiveFacilities = true)) := by
  simp [branch_park_22]
example : branch_park_22 true true true true = true := by decide
example : branch_park_22 false true true true = false := by decide
example : branch_park_22 true false true true = false := by decide
example : branch_park_22 true true false true = false := by decide
example : branch_park_22 true true true false = false := by decide
```

</details>

> 第二十三条（关键词节选）　……监督管理……

[第 23 条 · 监督管理相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L397)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 管委会会同有关部门监督园区内生产或经营活动。
def branch_park_23 (jointWork inPark production operation supervised : Bool) : Bool :=
  jointWork && (inPark && ((production || operation) && supervised))

theorem rule_park_23 (jointWork inPark production operation supervised : Bool) :
    branch_park_23 jointWork inPark production operation supervised = true ↔
      jointWork = true ∧ (inPark = true ∧ ((production = true ∨ operation = true) ∧ supervised = true)) := by
  simp [branch_park_23]
example : branch_park_23 true true false true true = true := by decide
example : branch_park_23 false true false true true = false := by decide
example : branch_park_23 true false false true true = false := by decide
example : branch_park_23 true true true false true = true := by decide
example : branch_park_23 true true false false true = false := by decide
example : branch_park_23 true true false true false = false := by decide
```

</details>

> 第二十四条（关键词节选）　……责任制……

[第 24 条 · 责任制相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L415)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 管委会配合所列属地政府组织有关方面建立防火组织和制度，分区并落实责任。
def branch_park_24 (localCooperation fireOrganization fireSystem zoning responsibilities : Bool) : Bool :=
  localCooperation && (fireOrganization && (fireSystem && (zoning && responsibilities)))

theorem rule_park_24 (localCooperation fireOrganization fireSystem zoning responsibilities : Bool) :
    branch_park_24 localCooperation fireOrganization fireSystem zoning responsibilities = true ↔
      localCooperation = true ∧ (fireOrganization = true ∧ (fireSystem = true ∧ (zoning = true ∧ responsibilities = true))) := by
  simp [branch_park_24]
example : branch_park_24 true true true true true = true := by decide
example : branch_park_24 false true true true true = false := by decide
example : branch_park_24 true false true true true = false := by decide
example : branch_park_24 true true false true true = false := by decide
example : branch_park_24 true true true false true = false := by decide
example : branch_park_24 true true true true false = false := by decide
```

</details>

> 第二十五条（关键词节选）　……专项资金……

[第 25 条 · 专项资金相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L433)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 市政府设立生态补偿专款并制定筹集、使用和管理办法。
def branch_park_25 (municipalGovt fundEstablished collectionRules useRules managementRules : Bool) : Bool :=
  municipalGovt && (fundEstablished && (collectionRules && (useRules && managementRules)))

theorem rule_park_25 (municipalGovt fundEstablished collectionRules useRules managementRules : Bool) :
    branch_park_25 municipalGovt fundEstablished collectionRules useRules managementRules = true ↔
      municipalGovt = true ∧ (fundEstablished = true ∧ (collectionRules = true ∧ (useRules = true ∧ managementRules = true))) := by
  simp [branch_park_25]
example : branch_park_25 true true true true true = true := by decide
example : branch_park_25 false true true true true = false := by decide
example : branch_park_25 true false true true true = false := by decide
example : branch_park_25 true true false true true = false := by decide
example : branch_park_25 true true true false true = false := by decide
example : branch_park_25 true true true true false = false := by decide
```

</details>

> 第二十六条（关键词节选）　……委托……

[第 26 条 · 委托相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L451)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅取十七条、二十条和二十一条第一款转引，核对主管部门或其委托的管委会所属执法机构。其他情形另核。
def branch_park_26 (inPark art17 art20 art21first adminDept entrustedAgency : Bool) : Bool :=
  inPark && ((art17 || (art20 || art21first)) && (adminDept || entrustedAgency))

theorem rule_park_26 (inPark art17 art20 art21first adminDept entrustedAgency : Bool) :
    branch_park_26 inPark art17 art20 art21first adminDept entrustedAgency = true ↔
      inPark = true ∧ ((art17 = true ∨ (art20 = true ∨ art21first = true)) ∧ (adminDept = true ∨ entrustedAgency = true)) := by
  simp [branch_park_26]
example : branch_park_26 true false false true false true = true := by decide
example : branch_park_26 false false false true false true = false := by decide
example : branch_park_26 true true false false false true = true := by decide
example : branch_park_26 true false false false false true = false := by decide
example : branch_park_26 true false true false false true = true := by decide
example : branch_park_26 true false false true true false = true := by decide
example : branch_park_26 true false false true false false = false := by decide
```

</details>

> 第二十七条（关键词节选）　……玩忽职守……

[第 27 条 · 玩忽职守相关条件 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L470)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 管理工作中所列失职行为及有责任主管人员、直接责任人员的处分分支。
def branch_park_27 (managementWork abuse neglect favoritism liableSupervisor directlyLiable : Bool) : Bool :=
  managementWork && ((abuse || (neglect || favoritism)) && (liableSupervisor || directlyLiable))

theorem rule_park_27 (managementWork abuse neglect favoritism liableSupervisor directlyLiable : Bool) :
    branch_park_27 managementWork abuse neglect favoritism liableSupervisor directlyLiable = true ↔
      managementWork = true ∧ ((abuse = true ∨ (neglect = true ∨ favoritism = true)) ∧ (liableSupervisor = true ∨ directlyLiable = true)) := by
  simp [branch_park_27]
example : branch_park_27 true false false true false true = true := by decide
example : branch_park_27 false false false true false true = false := by decide
example : branch_park_27 true true false false false true = true := by decide
example : branch_park_27 true false false false false true = false := by decide
example : branch_park_27 true false true false false true = true := by decide
example : branch_park_27 true false false true true false = true := by decide
example : branch_park_27 true false false true false false = false := by decide
```

</details>

> 第二十八条（关键词节选）　……施行……

[第 28 条 · 何时开始施行 · 查看 Lean 形式化](浙江省温州生态园保护管理条例.lean#L489)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 原第二十九条前移。只判断条例最初起算日，不判断修正决定的效力。
def check_park_28 := reached 20070101
theorem rule_park_28 (d : Nat) (h : check_park_28 d) (later : Nat) (le : d ≤ later) :
    check_park_28 later := reached_later h le
example : ¬ check_park_28 20061231 ∧ check_park_28 20070101 := by
  unfold check_park_28 reached
  decide
```

</details>

### [浙江省港口管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十六条　港口建设项目施工时，建设单位应当采取相应的安全防护措施和生态环境保护措施；对航道、防波堤、锚地、导流堤、护岸等港口公共基础设施造成损坏的，应当及时予以修复；建设项目竣工后，建设单位应当及时清除港区内的废弃物。
> 建设单位未按前款规定修复港口公共基础设施、清除港区内废弃物的，所在地港口主管部门应当责令限期改正；逾期未改正的，港口主管部门应当组织修复、清除，所需费用由建设单位承担。

[第 16 条 · 第二款责令改正与逾期替代履行 · 查看 Lean 形式化](浙江省港口管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款责令改正与逾期替代履行。未按规定修复或清除时触发限期改正，只有相应欠缺逾期仍未改正才触发主管部门组织该项作业和建设单位承担费用 -/
def portCorrectionOrder (repairOutstanding wasteOutstanding : Bool) : Bool :=
  repairOutstanding || wasteOutstanding

def portSubstituteWorkAndCost (outstanding deadlinePassed : Bool) : Bool :=
  outstanding && deadlinePassed

theorem noOutstandingWorkMeansNoSubstituteCost (deadlinePassed : Bool) :
    portSubstituteWorkAndCost false deadlinePassed = false := rfl

example : portCorrectionOrder false true = true := by decide
example : portCorrectionOrder false false = false := by decide
example : portSubstituteWorkAndCost true true = true := by decide
example : portSubstituteWorkAndCost true false = false := by decide
```

</details>

> 第十九条　从事下列港口经营活动，应当依法取得港口经营许可证，并办理工商登记：
> （一）从事码头和其他港口设施经营；
> （二）港口旅客运输服务经营；
> （三）在港区内从事货物的装卸、驳运、仓储经营；
> （四）港口拖轮经营；
> （五）其他依法需要取得港口经营许可的港口经营活动。
> 港口经营人应当在经营许可证核准的范围内从事经营活动。

[第 19 条 · 经营许可、工商登记与许可范围 · 查看 Lean 形式化](浙江省港口管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可、工商登记与许可范围。枚举法定经营活动类别，属于列举或法律另定许可项目时并行检查许可证、工商登记和核准范围 -/
inductive PortBusiness where
  | facilities | passengerServices | inPortCargo | tugboat | other

def portBusinessCovered : PortBusiness → Bool → Bool
  | .other, legallyListed => legallyListed
  | _, _ => true

def portBusinessCompliant (activity : PortBusiness) (legallyListed licensed registered
    withinScope : Bool) : Bool :=
  !portBusinessCovered activity legallyListed || (licensed && registered && withinScope)

theorem coveredPortBusinessNeedsRegistration (activity : PortBusiness)
    (legallyListed licensed withinScope : Bool)
    (covered : portBusinessCovered activity legallyListed = true) :
    portBusinessCompliant activity legallyListed licensed false withinScope = false := by
  simp [portBusinessCompliant, covered]

example : portBusinessCompliant .inPortCargo false true true true = true := by decide
example : portBusinessCompliant .tugboat false true true false = false := by decide
example : portBusinessCompliant .other true true false true = false := by decide
```

</details>

### [浙江省湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87)

索引公布日 2025-11-26，施行日 2026-02-02。

> 第二十条　生态景观优美、生物多样性丰富、人文景观集中、旅游资源独特的湿地，可以按照国家和省有关规定设立国家湿地公园和省级湿地公园。
> 面积在二十公顷以上，并具备下列条件之一的湿地，可以申请设立省级湿地公园：
> （一）具有独特的湿地自然景观和较高历史文化价值；
> （二）湿地生态系统在本省范围内具有典型性；
> （三）湿地生物多样性丰富，具有重要或者特殊科学研究、宣传教育价值。
> 新设立湿地公园不得与其他自然保护地重叠或者交叉。

[第 20 条 · 第二款、第三款 · 查看 Lean 形式化](浙江省湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款、第三款。省级湿地公园申请适用二十公顷起的面积门槛及三项择一条件，新设立还禁止与其他自然保护地重叠或者交叉。 -/
def provincialParkApplication (areaSquareMetres : Nat)
    (distinctLandscapeAndCulture representativeEcosystem biodiversityAndValue : Bool) : Bool :=
  decide (200000 ≤ areaSquareMetres) &&
    (distinctLandscapeAndCulture || representativeEcosystem || biodiversityAndValue)

def newParkSeparation (overlap intersection : Bool) : Bool :=
  !overlap && !intersection

theorem below_minimum_area_bars_application (area : Nat) (landscape typical diversity : Bool)
    (h : area < 200000) : provincialParkApplication area landscape typical diversity = false := by
  simp [provincialParkApplication, Nat.not_le.mpr h]

example : provincialParkApplication 200000 false true false = true := by decide
example : provincialParkApplication 199999 true true true = false := by decide
example : newParkSeparation false true = false := by decide
```

</details>

> 第三十六条　县级以上人民政府及其有关部门根据本行政区域湿地保护需要，对破碎化严重或者生态功能退化的湿地进行科学论证。经论证确需且有条件恢复的湿地，纳入湿地修复计划并组织实施，恢复湿地面积，提升湿地生态系统质量。
> 县级以上人民政府及其有关部门对生态功能严重退化的重要湿地、红树林湿地优先实施修复。

[第 36 条 · 第一款、第二款 · 查看 Lean 形式化](浙江省湿地保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款、第二款。严重破碎或生态功能退化的湿地进入科学论证范围，经论证确需且有条件恢复者纳入修复计划，重要湿地和红树林湿地在生态功能严重退化时优先修复。 -/
def wetlandAssessment (severelyFragmented degraded : Bool) : Bool :=
  severelyFragmented || degraded

def wetlandRestorationPlan (assessed necessary feasible : Bool) : Bool :=
  assessed && necessary && feasible

def priorityWetlandRestoration (severelyDegraded important mangrove : Bool) : Bool :=
  severelyDegraded && (important || mangrove)

theorem plan_requires_restoration_feasibility (assessed necessary feasible : Bool) :
    wetlandRestorationPlan assessed necessary feasible = true → feasible = true := by
  simp [wetlandRestorationPlan]

example : wetlandRestorationPlan true true true = true := by decide
example : wetlandRestorationPlan true true false = false := by decide
example : priorityWetlandRestoration true false true = true := by decide
example : priorityWetlandRestoration false true true = false := by decide
```

</details>

### [浙江省燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第九条　新建、改建、扩建燃气工程项目，应当符合燃气发展规划。
> 对燃气发展规划范围内的燃气设施建设工程，自然资源主管部门在依法核发选址意见书时，应当就燃气设施建设是否符合燃气发展规划征求燃气主管部门的意见；不需要核发选址意见书的，自然资源主管部门在依法核发建设用地规划许可证或者乡村建设规划许可证时，应当就燃气设施建设是否符合燃气发展规划征求燃气主管部门的意见。

[第 9 条 · 规划范围内燃气设施建设工程的征求意见环节 · 查看 Lean 形式化](浙江省燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划范围内燃气设施建设工程的征求意见环节。依法核发选址意见书时征求燃气主管部门关于规划符合性的意见。无需核发选址意见书的，在依法核发建设用地规划许可证或乡村建设规划许可证时征求意见 -/
inductive GasPlanningDocument where
  | siteOpinion | constructionLandPermit | ruralConstructionPermit
  deriving DecidableEq

def gasPlanningConsultationRequired (withinPlan needsSiteOpinion : Bool)
    (document : GasPlanningDocument) : Bool :=
  withinPlan && (match document with
    | .siteOpinion => needsSiteOpinion
    | .constructionLandPermit | .ruralConstructionPermit => !needsSiteOpinion)

theorem consultAtEitherPermitWhenSiteOpinionUnneeded :
    gasPlanningConsultationRequired true false .constructionLandPermit = true ∧
    gasPlanningConsultationRequired true false .ruralConstructionPermit = true := by decide

example : gasPlanningConsultationRequired true true .siteOpinion = true := by decide
example : gasPlanningConsultationRequired true true .ruralConstructionPermit = false := by decide
example : gasPlanningConsultationRequired false false .constructionLandPermit = false := by decide
```

</details>

> 第十四条　管道燃气经营实行特许经营制度。
> 从事管道燃气特许经营的企业，应当事先向市、县燃气主管部门提出申请，取得市、县人民政府授予的特许经营权，与市、县人民政府或者其委托的燃气主管部门签订特许经营协议，并领取管道燃气经营许可证。

[第 14 条 · 管道燃气特许经营的手续 · 查看 Lean 形式化](浙江省燃气管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管道燃气特许经营的手续。经营企业应当事先向市、县燃气主管部门申请，取得市、县人民政府授予的特许经营权，与该政府或其委托的燃气主管部门签订协议，并领取经营许可证 -/
def pipelineFranchiseStepsMet (appliedInAdvance granted signedAgreement holdsLicense : Bool) : Bool :=
  appliedInAdvance && granted && signedAgreement && holdsLicense

theorem applicationAndGrantStillRequireAgreementAndLicense (signedAgreement holdsLicense : Bool) :
    pipelineFranchiseStepsMet true true signedAgreement holdsLicense =
      (signedAgreement && holdsLicense) := rfl

example : pipelineFranchiseStepsMet true true true true = true := by decide
example : pipelineFranchiseStepsMet true true true false = false := by decide
example : pipelineFranchiseStepsMet true true false true = false := by decide
```

</details>

### [浙江省爱国卫生促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515)

索引公布日 2010-07-30。

> 第十一条　国家机关、社会组织、企业事业单位、居民委员会、村民委员会应当根据实际情况，设立爱国卫生工作组织或者确定工作人员，做好本单位、本区域的爱国卫生工作。

[第 11 条 · 第十一条列明单位的爱国卫生工作组织和人员安排 · 查看 Lean 形式化](浙江省爱国卫生促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条列明单位的爱国卫生工作组织和人员安排。国家机关、社会组织、企业事业单位、居民委员会和村民委员会根据实际情况，可以通过设立工作组织或者确定工作人员满足组织人员安排要求 -/
inductive HealthWorkUnit where
  | stateOrgan | socialOrganization | enterpriseOrPublicInstitution
  | residentsCommittee | villagersCommittee | other

def listedHealthWorkUnit : HealthWorkUnit → Bool
  | .other => false
  | _ => true

def healthStaffingCompliant (unit : HealthWorkUnit) (organization staff : Bool) : Bool :=
  !listedHealthWorkUnit unit || organization || staff

theorem patrioticHealthStaffingAlternatives {unit : HealthWorkUnit}
    (listed : listedHealthWorkUnit unit = true) (organization staff : Bool) :
    healthStaffingCompliant unit organization staff = true ↔
      organization = true ∨ staff = true := by
  simp [healthStaffingCompliant, listed, Bool.or_eq_true]

example : healthStaffingCompliant .residentsCommittee false true = true := by decide
example : healthStaffingCompliant .villagersCommittee true false = true := by decide
example : healthStaffingCompliant .stateOrgan false false = false := by decide
```

</details>

> 第三十三条　公民应当学习健康知识和技能，养成健康文明的生活方式，遵守卫生行为规范和公共环境卫生规定，不得在公共场所有随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、包装物，乱倒垃圾、粪便、污水等影响公共环境卫生的行为。
> 公民饲养宠物应当遵守有关管理规定，防止宠物伤害他人、影响他人生活、污染公共环境，并做好宠物的疫病防控。

[第 33 条 · 第三十三条第一款列举的公共环境卫生禁止行为 · 查看 Lean 形式化](浙江省爱国卫生促进条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十三条第一款列举的公共环境卫生禁止行为。公民在公共场所不得实施该款列举的随地吐痰或便溺、乱扔指定物品及乱倒指定废弃物等行为 -/
inductive PublicSanitationConduct where
  | spittingOrRelievingInappropriately
  | litteringListedItems
  | dumpingListedWaste
  | unclassified

def listedSanitationConduct : PublicSanitationConduct → Bool
  | .unclassified => false
  | _ => true

def fallsUnderListedPublicSanitationBan (publicPlace : Bool)
    (conduct : PublicSanitationConduct) : Bool :=
  publicPlace && listedSanitationConduct conduct

theorem listedPublicSanitationOffenseConditions (publicPlace : Bool)
    (conduct : PublicSanitationConduct) :
    fallsUnderListedPublicSanitationBan publicPlace conduct = true ↔
      publicPlace = true ∧ listedSanitationConduct conduct = true := by
  simp [fallsUnderListedPublicSanitationBan, Bool.and_eq_true]

example : fallsUnderListedPublicSanitationBan true .litteringListedItems = true := by decide
example : fallsUnderListedPublicSanitationBan false .dumpingListedWaste = false := by decide
```

</details>

### [浙江省物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202)

索引公布日 2025-11-26，施行日 2025-11-26。

> 第二十条　建设单位应当在取得商品房预售证前选聘物业服务人，对物业进行前期管理。
> 提倡建设单位按照房地产开发与物业管理相分离的原则，通过招标投标方式选聘物业服务人。
> 住宅物业的建设单位应当通过招标投标方式选聘物业服务人。但是，投标人少于三个或者物业管理区域的建筑面积较小的，经所在地县（市、区）物业主管部门同意，建设单位可以采取协议方式选聘物业服务人。
> 前款规定的物业管理区域的建筑面积标准由市、县人民政府具体规定。

[第 20 条 · 住宅物业前期管理的协议选聘 · 查看 Lean 形式化](浙江省物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅物业前期管理的协议选聘。投标人不足三家或建筑面积较小，并取得所在地县级物业主管部门同意，建设单位才可采用协议方式 -/
def residentialAgreementSelection (bidders : Nat) (smallUnderLocalStandard countyApproval : Bool) :
    Prop :=
  (bidders < 3 ∨ smallUnderLocalStandard = true) ∧ countyApproval = true

theorem threeBiddersRequireSmallArea (smallUnderLocalStandard : Bool) :
    residentialAgreementSelection 3 smallUnderLocalStandard true ↔
      smallUnderLocalStandard = true := by
  cases smallUnderLocalStandard <;> unfold residentialAgreementSelection <;> decide

example : residentialAgreementSelection 2 false true := by
  unfold residentialAgreementSelection
  decide
example : ¬ residentialAgreementSelection 1 true false := by
  unfold residentialAgreementSelection
  decide
```

</details>

> 第四十七条　利用物业共用部位、共用设施设备进行经营活动的，在征得相关业主、业主大会、物业服务人同意后，方可向有关部门申请办理审批手续。业主所得收益可以按照业主大会决定用于补充专项维修资金或者物业管理方面的其他需要。

[第 47 条 · 就利用物业共用部位或设施设备经营申请审批 · 查看 Lean 形式化](浙江省物业管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就利用物业共用部位或设施设备经营申请审批。必须先同时征得相关业主、业主大会和物业服务人同意 -/
def canApplyForCommonPropertyBusinessApproval
    (affectedOwners ownersAssembly propertyServiceProvider : Bool) : Bool :=
  affectedOwners && ownersAssembly && propertyServiceProvider

theorem noApplicationWithoutAffectedOwners (ownersAssembly propertyServiceProvider : Bool) :
    canApplyForCommonPropertyBusinessApproval false ownersAssembly propertyServiceProvider = false :=
  rfl

example : canApplyForCommonPropertyBusinessApproval true true true = true := by decide
example : canApplyForCommonPropertyBusinessApproval true false true = false := by decide
```

</details>

### [浙江省特种设备安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第八条　特种设备的销售者应当建立并执行进货检查验收制度，验明特种设备出厂时应当附有的符合安全技术规范要求的设计文件、产品质量检验合格证明、安装及使用维修说明、监督检验证明等文件。

[第 8 条 · 销售者进货检查验收及随附文件 · 查看 Lean 形式化](浙江省特种设备安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售者进货检查验收及随附文件。销售者须建立并执行进货检查验收制度，查验依法应随附且符合要求的文件。文件是否已查验由外部事实提供。 -/
def sellerAcceptance (systemEstablished systemExecuted requiredDocumentsVerified : Bool) : Bool :=
  systemEstablished && systemExecuted && requiredDocumentsVerified

theorem inspectionSystemMustBeExecuted (established verified : Bool) :
    sellerAcceptance established false verified = false := by
  simp [sellerAcceptance]

example : sellerAcceptance true true true = true := by decide
example : sellerAcceptance true true false = false := by decide
```

</details>

> 第十七条　禁止转让、出租和出借下列证书、文件或者标识：
> （一）特种设备生产许可证书；
> （二）检验、检测机构核准证书；
> （三）特种设备使用登记证书；
> （四）特种设备作业人员证书或者检验、检测人员证书；
> （五）检验、检测机构的检验、检测结果或者鉴定结论；
> （六）检验、检测机构的检验、检测标识。

[第 17 条 · 特种设备相关证书、文件及标识的流转限制 · 查看 Lean 形式化](浙江省特种设备安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特种设备相关证书、文件及标识的流转限制。禁止将条文列明的证书、文件或者标识转让、出租或出借。列举范围由外部事实提供。 -/
def prohibitedDocumentMovement (listed transferred rented lent : Bool) : Bool :=
  listed && (transferred || rented || lent)

theorem listedDocumentMovementsProhibited :
    prohibitedDocumentMovement true true false false = true ∧
    prohibitedDocumentMovement true false true false = true ∧
    prohibitedDocumentMovement true false false true = true := by decide

example : prohibitedDocumentMovement true false false true = true := by decide
example : prohibitedDocumentMovement false true false false = false := by decide
```

</details>

### [浙江省生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十七条　建立规划的生态环境影响评价与建设项目的生态环境影响评价联动机制。开发区（园区）、特色小镇等特定区域，已通过规划的生态环境影响评价的，建设项目可以按照国家和省有关规定简化生态环境影响评价程序。
> 建设项目含入河（海）排污口设置的，入河（海）排污口设置许可可以与建设项目的生态环境影响评价文件审批同步办理。

[第 17 条 · 第十七条第一款的环评程序简化 · 查看 Lean 形式化](浙江省生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第一款的环评程序简化。特定区域内的建设项目，在规划已经通过生态环境影响评价并符合国家和省有关规定时，可以简化环评程序 -/
def maySimplifyProjectAssessment (inSpecifiedArea planAssessmentPassed
    meetsNationalRules meetsProvincialRules : Bool) : Bool :=
  inSpecifiedArea && planAssessmentPassed && meetsNationalRules && meetsProvincialRules

theorem simplificationUnavailableBeforePlanAssessmentPasses (inSpecifiedArea
    meetsNationalRules meetsProvincialRules : Bool) :
    maySimplifyProjectAssessment inSpecifiedArea false meetsNationalRules
      meetsProvincialRules = false := by
  cases inSpecifiedArea <;> rfl

example : maySimplifyProjectAssessment true true true true = true := rfl
example : maySimplifyProjectAssessment true false true true = false := rfl
example : maySimplifyProjectAssessment true true true false = false := rfl
```

</details>

> 第二十条　建立和实施全省统一的排污权有偿使用和交易制度，加强对排污权交易全过程监督管理。
> 省生态环境主管部门应当依托省公共数据平台建立全省统一的排污权交易系统，为排污权交易提供信息发布、供需对接等服务。排污权交易应当通过全省统一的排污权交易系统办理。

[第 20 条 · 第二十条第二款排污权交易办理渠道 · 查看 Lean 形式化](浙江省生态环境保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条第二款排污权交易办理渠道。排污权交易应当通过全省统一的排污权交易系统办理 -/
def satisfiesTradingChannelRule (isEmissionRightTrade usesUnifiedSystem : Bool) : Bool :=
  !isEmissionRightTrade || usesUnifiedSystem

theorem emissionTradingRequiresUnifiedSystem (usesUnifiedSystem : Bool)
    (compliant : satisfiesTradingChannelRule true usesUnifiedSystem = true) :
    usesUnifiedSystem = true := by
  exact compliant

example : satisfiesTradingChannelRule true true = true := rfl
example : satisfiesTradingChannelRule true false = false := rfl
example : satisfiesTradingChannelRule false false = true := rfl
```

</details>

### [浙江省生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十七条　产生生活垃圾的单位和个人是生活垃圾分类投放的责任主体，应当按照规定将生活垃圾分类投放到对应的收集容器，不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧。

[第 27 条 · 生活垃圾产生主体的分类投放 · 查看 Lean 形式化](浙江省生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾产生主体的分类投放。产生者应按规定分类投放至对应容器，并不得随意倾倒、堆放、丢弃、抛撒、遗撒或焚烧。 -/
def generatorDisposalCompliant
    (sortedAsRequired matchingContainer arbitraryDumping arbitraryPiling arbitraryDiscard
      arbitraryScattering arbitrarySpillage arbitraryBurning : Bool) : Bool :=
  sortedAsRequired && matchingContainer &&
    !(arbitraryDumping || arbitraryPiling || arbitraryDiscard ||
      arbitraryScattering || arbitrarySpillage || arbitraryBurning)

theorem sortedWasteRequiresMatchingContainer
    (dumping piling discard scattering spillage burning : Bool) :
    generatorDisposalCompliant true false dumping piling discard scattering spillage burning =
      false := rfl

example : generatorDisposalCompliant true true false false false false false false = true := rfl
example : generatorDisposalCompliant true true false false false false true false = false := rfl
```

</details>

> 第三十五条　生活垃圾按照下列规定分类处理：
> （一）可回收物采用资源化回收、利用方式处理；
> （二）易腐垃圾采用堆肥、厌氧产沼、生化处理等方式进行资源化利用或者无害化处理；
> （三）有害垃圾按照国家和省有关规定进行无害化处理；其中属于危险废物的，按照危险废物处理；
> （四）其他垃圾采用焚烧发电等方式进行资源化利用和无害化处理。
> 生活垃圾中的废弃电器电子产品按照有关法律、法规规定进行处理。
> 除应急处置外，不得以填埋方式处理生活垃圾。

[第 35 条 · 分类处理、废弃电器电子产品及填埋例外 · 查看 Lean 形式化](浙江省生活垃圾管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类处理、废弃电器电子产品及填埋例外。按垃圾类别适用相应处理要求，有害垃圾中的危险废物按危险废物处理，废弃电器电子产品按有关法律法规处理，填埋仅限应急处置。 -/
inductive WasteTreatment
  | recyclable (resourceRecoveryAndUse : Bool)
  | kitchen (resourceUse harmlessTreatment : Bool)
  | harmful (hazardousWaste harmlessUnderNationalAndProvincialRules hazardousWasteTreatment : Bool)
  | other (resourceUse harmlessTreatment : Bool)

def classifiedTreatmentCompliant : WasteTreatment → Bool
  | .recyclable recoveryAndUse => recoveryAndUse
  | .kitchen resourceUse harmless => resourceUse || harmless
  | .harmful hazardous harmlessAsRequired hazardousTreatment =>
      if hazardous then hazardousTreatment else harmlessAsRequired
  | .other resourceUse harmless => resourceUse && harmless

def wasteTreatmentCompliant (treatment : WasteTreatment)
    (containsDiscardedElectricalOrElectronicProducts productTreatmentComplies landfill emergency : Bool)
    : Bool :=
  (!landfill || emergency) && classifiedTreatmentCompliant treatment &&
    (!containsDiscardedElectricalOrElectronicProducts || productTreatmentComplies)

theorem nonEmergencyLandfillIsProhibited
    (treatment : WasteTreatment) (containsProducts productTreatmentComplies : Bool) :
    wasteTreatmentCompliant treatment containsProducts productTreatmentComplies true false =
      false := rfl

example : wasteTreatmentCompliant (.kitchen false true) false false true true = true := rfl
example : wasteTreatmentCompliant (.harmful true true false) false false false false = false := rfl
example : wasteTreatmentCompliant (.recyclable true) true false false false = false := rfl
```

</details>

### [浙江省电力条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8)

索引公布日 2022-09-29，施行日 2023-01-01。

> 第二十五条　对电动汽车公共充电设施建设、运营给予财政补贴的，补贴政策应当明确设施运营年限、维护责任以及违反规定期限停用或者拆除设施的相应责任。电力管理部门或者当地人民政府确定的其他电动汽车充电设施主管部门，应当根据补贴政策与设施经营者签订书面合同，并监督履行。

[第 25 条 · 公共充电设施财政补贴政策的必备内容 · 查看 Lean 形式化](浙江省电力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共充电设施财政补贴政策的必备内容。对建设或运营给予财政补贴时，政策应明确运营年限、维护责任和违规提前停用或拆除的相应责任。 -/
def publicChargingSubsidyPolicyMeetsContentRule
    (constructionSubsidy operationSubsidy statesOperatingTerm
      statesMaintenanceDuty statesEarlyClosureOrRemovalLiability : Bool) : Bool :=
  !(constructionSubsidy || operationSubsidy) ||
    (statesOperatingTerm && statesMaintenanceDuty && statesEarlyClosureOrRemovalLiability)

theorem subsidyPolicyRequiresEarlyClosureLiability
    (constructionSubsidy operationSubsidy statesOperatingTerm statesMaintenanceDuty : Bool)
    (h : constructionSubsidy || operationSubsidy) :
    publicChargingSubsidyPolicyMeetsContentRule constructionSubsidy operationSubsidy
      statesOperatingTerm statesMaintenanceDuty false = false := by
  cases constructionSubsidy <;> cases operationSubsidy <;>
    cases statesOperatingTerm <;> cases statesMaintenanceDuty <;>
    simp_all [publicChargingSubsidyPolicyMeetsContentRule]

example : publicChargingSubsidyPolicyMeetsContentRule true false true true true = true := by decide
example : publicChargingSubsidyPolicyMeetsContentRule false true true false true = false := by decide
example : publicChargingSubsidyPolicyMeetsContentRule false false false false false = true := by decide
```

</details>

> 第四十九条　商品交易市场、商业综合体、商业办公用房、产业园区等转供电主体向工商业用户转供电的，不得收取除电费和省规定的损耗费用外的其他费用。

[第 49 条 · 转供电主体向工商业用户转供电时的收费限制 · 查看 Lean 形式化](浙江省电力条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转供电主体向工商业用户转供电时的收费限制。转供电主体向工商业用户转供电时，仅电费和省规定的损耗费用属于条文允许收取的类别。 -/
inductive ResaleCharge where
  | electricity
  | electricityLoss (prescribedByProvince : Bool)
  | other

def resaleChargeIsProhibited
    (suppliedByReseller industrialOrCommercialUser : Bool) (charge : ResaleCharge) : Bool :=
  suppliedByReseller && industrialOrCommercialUser &&
    (match charge with
    | .electricity => false
    | .electricityLoss prescribedByProvince => !prescribedByProvince
    | .other => true)

theorem unprescribedLossChargeIsProhibited :
    resaleChargeIsProhibited true true (.electricityLoss false) = true := by decide

example : resaleChargeIsProhibited true true .other = true := by decide
example : resaleChargeIsProhibited true true (.electricityLoss true) = false := by decide
example : resaleChargeIsProhibited true true .electricity = false := by decide
example : resaleChargeIsProhibited true false .other = false := by decide
```

</details>

### [浙江省电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216)

索引公布日 2020-05-15，施行日 2020-07-01。

> 第十三条　在非机动车道上划设机动车停车位(包括限时停车位）的，余留的非机动车道的宽度不得小于一点五米，但划设机动车临时上下客的车位除外。
> 大型车辆通行频繁的道路，应当在机动车右转弯位置设置右转弯导向线和危险警示区，防止大型车辆右转弯时与电动自行车发生刮擦、碾压等安全事故。
> 农村公路交通事故多发路段、路口，应当设置减速标线、右转弯导向线、让行标志、减速标志、爆闪灯等标线、标志和设施。

[第 13 条 · 非机动车道内划设机动车停车位的剩余宽度 · 查看 Lean 形式化](浙江省电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非机动车道内划设机动车停车位的剩余宽度。机动车停车位含限时停车位，划设后剩余宽度至少150厘米，临时上下客车位除外 -/
inductive MotorVehicleParkingSpace where
  | ordinary
  | timeLimited
  | temporaryPassengerPickupOrDropoff
  deriving DecidableEq

def meetsRemainingLaneWidthRule (space : MotorVehicleParkingSpace) (remainingCm : Nat) : Bool :=
  space == .temporaryPassengerPickupOrDropoff || decide (150 ≤ remainingCm)

theorem parkingWidthBoundaryAndException :
    meetsRemainingLaneWidthRule .timeLimited 149 = false ∧
    meetsRemainingLaneWidthRule .timeLimited 150 = true ∧
    meetsRemainingLaneWidthRule .temporaryPassengerPickupOrDropoff 149 = true := by decide

example : meetsRemainingLaneWidthRule .ordinary 151 = true := by decide
example : meetsRemainingLaneWidthRule .ordinary 149 = false := by decide
```

</details>

> 第十八条　禁止实施下列改装、拼装、加装电动自行车的行为：
> （一）拆除或者改变电动自行车限速装置，导致最高时速超过强制性国家标准的；
> （二）改变电动机、蓄电池组等影响车辆安全性能的部件的；
> （三）拼装电动自行车或者将无动力装置的非机动车加装动力装置的；
> （四）加装座位、车篷、车厢、支架等改变外形结构影响驾驶安全的装置的。
> 禁止驾驶具有前款所列情形之一的电动自行车上道路行驶。

[第 18 条 · 四类禁止行为及具有相应情形的电动自行车上道路行驶 · 查看 Lean 形式化](浙江省电动自行车管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 四类禁止行为及具有相应情形的电动自行车上道路行驶。限速装置拆改导致超标、改变安全性能部件、拼装或给无动力非机动车加装动力、加装改变外形结构并影响驾驶安全的装置，任一情形即可触发上道路行驶禁令 -/
structure ElectricBicycleChanges where
  limiterRemovedOrAltered : Bool
  topSpeedExceedsMandatoryStandardAsResult : Bool
  changedSafetyRelevantComponent : Bool
  assembledElectricBicycle : Bool
  addedPowerToUnpoweredNonMotorVehicle : Bool
  addedDeviceChangingStructureAndAffectingDrivingSafety : Bool

def prohibitedModificationPresent (changes : ElectricBicycleChanges) : Bool :=
  (changes.limiterRemovedOrAltered && changes.topSpeedExceedsMandatoryStandardAsResult) ||
  changes.changedSafetyRelevantComponent || changes.assembledElectricBicycle ||
  changes.addedPowerToUnpoweredNonMotorVehicle ||
  changes.addedDeviceChangingStructureAndAffectingDrivingSafety

def prohibitedRoadUse (changes : ElectricBicycleChanges) (drivenOnRoad : Bool) : Bool :=
  drivenOnRoad && prohibitedModificationPresent changes

theorem speedLimiterBranchProhibitsRoadUse (component assembled power device : Bool) :
    prohibitedRoadUse ⟨true, true, component, assembled, power, device⟩ true = true := by rfl

example : prohibitedRoadUse ⟨false, false, false, false, true, false⟩ true = true := by decide
example : prohibitedRoadUse ⟨true, false, false, false, false, false⟩ true = false := by decide
```

</details>

### [浙江省电子商务条例](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd)

索引公布日 2021-09-30，施行日 2022-03-01。

> 第十二条　电子商务平台经营者对标记为自营的商品或者服务，应当公示实际商品销售者或者服务提供者的真实信息，并依法承担商品销售者或者服务提供者的民事责任。

[第 12 条 · 标记为自营的商品和服务 · 查看 Lean 形式化](浙江省电子商务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标记为自营的商品和服务。平台经营者应公示实际商品销售者或服务提供者真实信息，并依法承担相应民事责任。 -/
inductive OfferingKind where
  | product
  | service

def selfRunDutiesMet (labelledSelfRun : Bool) (kind : OfferingKind)
    (sellerDisclosed providerDisclosed sellerLiability providerLiability : Bool) : Bool :=
  !labelledSelfRun || (match kind with
    | .product => sellerDisclosed && sellerLiability
    | .service => providerDisclosed && providerLiability)

theorem selfRunDutiesApplyTogether (kind : OfferingKind)
    (sellerDisclosed providerDisclosed sellerLiability providerLiability : Bool)
    (h : selfRunDutiesMet true kind sellerDisclosed providerDisclosed
      sellerLiability providerLiability = true) :
    match kind with
    | .product => sellerDisclosed = true ∧ sellerLiability = true
    | .service => providerDisclosed = true ∧ providerLiability = true := by
  cases kind
  · exact Bool.and_eq_true_iff.mp h
  · exact Bool.and_eq_true_iff.mp h

example : selfRunDutiesMet true .product true false true false = true := rfl
example : selfRunDutiesMet true .product true false false true = false := rfl
example : selfRunDutiesMet true .service false true false true = true := rfl
example : selfRunDutiesMet true .service true false false true = false := rfl
```

</details>

> 第二十三条　电子商务经营者收集、存储、使用、加工、传输、提供、公开、删除相关数据，应当遵守网络安全、数据安全、个人信息保护等法律、法规的规定以及国家标准的强制性要求，不得损害国家利益、社会公共利益或者他人合法权益。

[第 23 条 · 电子商务经营者处理相关数据的要求 · 查看 Lean 形式化](浙江省电子商务条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子商务经营者处理相关数据的要求。处理相关数据应遵守相关法律法规和强制性国家标准要求，并且不得损害国家利益、社会公共利益或他人合法权益。 -/
def dataHandlingComplies (legalRequirements mandatoryStandards : Bool)
    (harmsState harmsPublic harmsOthers : Bool) : Bool :=
  legalRequirements && mandatoryStandards &&
    !(harmsState || harmsPublic || harmsOthers)

theorem anyProtectedHarmBarsCompliance (harmsState harmsPublic harmsOthers : Bool)
    (h : (harmsState || harmsPublic || harmsOthers) = true) :
    dataHandlingComplies true true harmsState harmsPublic harmsOthers = false := by
  unfold dataHandlingComplies
  rw [h]
  rfl

example : dataHandlingComplies true true false false false = true := rfl
example : dataHandlingComplies true false false false false = false := rfl
example : dataHandlingComplies true true false true false = false := rfl
```

</details>

### [浙江省知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745)

索引公布日 2022-09-29，施行日 2023-01-01。

> 第三十条　人民法院、人民检察院在办理知识产权案件时，应当对当事人采用电子存证技术收集、固定的相关证据，依法予以审查认定。
> 负有知识产权保护职责的部门在依法履行职责过程中取得的检验检测报告、鉴定意见、勘验笔录、现场笔录，除法律、法规另有规定外，其他行政机关、司法机关在履行知识产权保护职责范围内可以调用。

[第 30 条 · 第二款所列履职材料的调用条件 · 查看 Lean 形式化](浙江省知识产权保护和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列履职材料的调用条件。其他行政机关、司法机关在履行知识产权保护职责范围内，可以调用依法履职取得的所列材料，但法律、法规另有规定的除外 -/
inductive ProtectionRecord where
  | inspectionReport
  | expertOpinion
  | inquestRecord
  | onSiteRecord
  | other

def ordinaryRecordUseAllowed (record : ProtectionRecord)
    (obtainedInLawfulProtectionDuties eligibleOtherAuthority withinProtectionDuties
      contraryProvision : Bool) : Bool :=
  let listed := match record with
    | .inspectionReport | .expertOpinion | .inquestRecord | .onSiteRecord => true
    | .other => false
  listed && obtainedInLawfulProtectionDuties && eligibleOtherAuthority &&
    withinProtectionDuties && !contraryProvision

theorem contraryProvisionBlocksOrdinaryUse (record : ProtectionRecord) :
    ordinaryRecordUseAllowed record true true true true = false := by
  cases record <;> decide

example : ordinaryRecordUseAllowed .expertOpinion true true true false = true := by decide
example : ordinaryRecordUseAllowed .expertOpinion true true false false = false := by decide
example : ordinaryRecordUseAllowed .other true true true false = false := by decide
```

</details>

> 第三十九条　知识产权权利人和利害关系人维护自身合法权益，应当遵守诚实信用原则，不得滥用权利。
> 知识产权投诉人、举报人在投诉、举报已处理完毕，且无新的事实和证据情况下，重复投诉、举报的，负有知识产权保护职责的部门可以不予受理。

[第 39 条 · 第二款重复投诉、举报的受理裁量 · 查看 Lean 形式化](浙江省知识产权保护和促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款重复投诉、举报的受理裁量。投诉或举报已经处理完毕且无新事实和新证据时，知识产权保护职责部门可以不受理重复投诉、举报 -/
def repeatRefusalAllowed (handled repeated newFact newEvidence : Bool) : Bool :=
  handled && repeated && !(newFact || newEvidence)

theorem newMaterialBlocksRepeatRefusal (newFact newEvidence : Bool)
    (h : (newFact || newEvidence) = true) :
    repeatRefusalAllowed true true newFact newEvidence = false := by
  simp [repeatRefusalAllowed, h]

example : repeatRefusalAllowed true true false false = true := by decide
example : repeatRefusalAllowed true true false true = false := by decide
example : repeatRefusalAllowed false true false false = false := by decide
```

</details>

### [浙江省石油天然气管道建设和保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第二条　本省行政区域内输送石油、天然气的管道以及管道附属设施（以下统称管道）的建设和保护，适用本条例。
> 海上管道、城镇燃气管道和炼油、化工等企业厂区内管道的建设和保护，不适用本条例。

[第 2 条 · 第二条适用范围与例外 · 查看 Lean 形式化](浙江省石油天然气管道建设和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条适用范围与例外。适用本省行政区域内石油、天然气输送管道及其附属设施的建设和保护，排除海上管道、城镇燃气管道及炼油、化工等企业厂区内管道。 -/
def pipelineConstructionProtectionCovered
    (inProvince qualifyingPipelineOrFacility offshore urbanGas enterpriseSite : Bool) :
    Bool :=
  inProvince && qualifyingPipelineOrFacility && !(offshore || urbanGas || enterpriseSite)

theorem eachPipelineExclusionOverridesTerritorialScope
    (offshore urbanGas enterpriseSite : Bool)
    (excluded : (offshore || urbanGas || enterpriseSite) = true) :
    pipelineConstructionProtectionCovered true true offshore urbanGas enterpriseSite = false := by
  simp [pipelineConstructionProtectionCovered, excluded]

example : pipelineConstructionProtectionCovered true true false false false = true := by decide
example : pipelineConstructionProtectionCovered true true false true false = false := by decide
example : pipelineConstructionProtectionCovered false true false false false = false := by decide
```

</details>

> 第十六条　签订临时用地合同前，管道企业应当将合同内容向土地使用权人、物的所有权人等权利人公示，并书面告知权利人有遵守本条例第三十一条第二项、第三项和第五项规定的义务。
> 禁止任何单位或者个人截留、挪用、私分或者拖欠临时用地的相关补偿费。

[第 16 条 · 第十六条第一款临时用地合同签订前的义务 · 查看 Lean 形式化](浙江省石油天然气管道建设和保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第一款临时用地合同签订前的义务。管道企业签约前应向土地使用权人、物的所有权人等权利人公示合同内容，并书面告知相关法定义务。 -/
def temporaryLandContractDutiesMet
    (contentsDisclosedToRightHoldersBeforeSigning
      writtenDutiesNotifiedToRightHoldersBeforeSigning : Bool) : Bool :=
  contentsDisclosedToRightHoldersBeforeSigning &&
    writtenDutiesNotifiedToRightHoldersBeforeSigning

theorem writtenNoticeDoesNotReplaceContractDisclosure
    (writtenNotice : Bool) :
    temporaryLandContractDutiesMet false writtenNotice = false := rfl

example : temporaryLandContractDutiesMet true true = true := by decide
example : temporaryLandContractDutiesMet true false = false := by decide
example : temporaryLandContractDutiesMet false true = false := by decide
```

</details>

### [浙江省矿产资源管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb)

索引公布日 2013-12-19。

> 第三十条　采矿许可证有效期内，采矿权人需要变更采矿许可证核定事项的，应当向原登记发证机关申请变更登记，并提交下列资料：
> （一）变更登记申请书；
> （二）采矿许可证和营业执照；
> （三）矿产资源开发利用方案；
> （四）国务院地质矿产主管部门规定应当提交的其他有关资料。

[第 30 条 · 变更登记义务与材料 · 查看 Lean 形式化](浙江省矿产资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更登记义务与材料。采矿许可证在有效期内且采矿权人需要变更核定事项时，应向原登记发证机关申请，并提交规定材料 -/
def requiresChangeFiling (licenseValid needsChange : Bool) : Bool :=
  licenseValid && needsChange

def meetsChangeFilingRequirements
    (toOriginalIssuer application miningLicense businessLicense developmentPlan otherRequired : Bool) : Bool :=
  toOriginalIssuer && application && miningLicense && businessLicense &&
    developmentPlan && otherRequired

theorem changeFilingRequiresBusinessLicense
    (issuer application miningLicense developmentPlan otherRequired : Bool) :
    meetsChangeFilingRequirements issuer application miningLicense false developmentPlan otherRequired =
      false := by
  simp [meetsChangeFilingRequirements]

example : requiresChangeFiling true true = true := by decide
example : requiresChangeFiling false true = false := by decide
example : meetsChangeFilingRequirements true true true true true true = true := by decide
example : meetsChangeFilingRequirements true true true false true true = false := by decide
```

</details>

> 第三十五条　根据社会公共利益的需要，经原登记发证机关所在地人民政府同意，可以依法提前收回探矿权、采矿权，但原登记发证机关所在地人民政府应当对探矿权人、采矿权人给予补偿。

[第 35 条 · 提前收回条件与补偿 · 查看 Lean 形式化](浙江省矿产资源管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提前收回条件与补偿。因社会公共利益需要并经原登记发证机关所在地人民政府同意，可以依法提前收回探矿权或采矿权；收回时该政府应给予权利人补偿 -/
def mayRecoverEarly (publicInterest localGovernmentConsent lawful : Bool) : Bool :=
  publicInterest && localGovernmentConsent && lawful

def compensationRequired (rightRecoveredEarly : Bool) : Bool := rightRecoveredEarly

theorem earlyRecoveryRequiresLocalGovernmentConsent (publicInterest lawful : Bool) :
    mayRecoverEarly publicInterest false lawful = false := by
  simp [mayRecoverEarly]

example : mayRecoverEarly true true true = true := by decide
example : mayRecoverEarly true false true = false := by decide
example : compensationRequired true = true := by decide
example : compensationRequired false = false := by decide
```

</details>

### [浙江省社会养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60)

索引公布日 2021-09-30，施行日 2021-09-30。

> 第七条　乡镇人民政府、街道办事处负责本区域内的社会养老服务工作。
> 乡（镇）、街道的养老服务中心应当配备专门的工作人员，指导村民委员会、居民委员会和其他社会组织开展居家养老服务，协助做好社会养老服务监督管理等工作。

[第 7 条 · 乡镇、街道养老服务中心的要求 · 查看 Lean 形式化](浙江省社会养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇、街道养老服务中心的要求。对乡镇或街道养老服务中心，要求配备专门工作人员、指导居家养老服务并协助监督管理。 -/
def meetsTownshipCenterDuties (isTownshipOrSubdistrictCenter dedicatedStaff
    guidesHomeCare assistsOversight : Bool) : Bool :=
  !isTownshipOrSubdistrictCenter || (dedicatedStaff && guidesHomeCare && assistsOversight)

theorem dedicatedStaffStillRequired (guides assists : Bool) :
    meetsTownshipCenterDuties true false guides assists = false := by
  simp [meetsTownshipCenterDuties]

example : meetsTownshipCenterDuties true true true true = true := by decide
example : meetsTownshipCenterDuties true true false true = false := by decide
```

</details>

> 第四十七条　民政部门负责养老机构的指导、监督和管理，其他有关部门依据职责分工对养老机构实施监督。
> 民政部门应当建立养老机构的养老服务质量评估制度，定期组织有关方面专家或者委托第三方专业机构，对养老机构的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等进行综合评估，将评估结果向社会公布，并根据评估结果对养老机构实行分类管理。

[第 47 条 · 养老服务质量评估与结果处理 · 查看 Lean 形式化](浙江省社会养老服务促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务质量评估与结果处理。民政部门定期组织专家或委托第三方专业机构开展综合评估，向社会公布结果，并据此分类管理。 -/
def meetsQualityReviewDuties (periodicComprehensiveReview experts commissionedProfessionals
    publishesResults classifiesByResults : Bool) : Bool :=
  periodicComprehensiveReview && (experts || commissionedProfessionals) &&
    publishesResults && classifiesByResults

theorem thirdPartyReviewDoesNotReplacePublication (classifies : Bool) :
    meetsQualityReviewDuties true false true false classifies = false := by
  simp [meetsQualityReviewDuties]

example : meetsQualityReviewDuties true false true true true = true := by decide
example : meetsQualityReviewDuties true false false true true = false := by decide
example : meetsQualityReviewDuties true true false true false = false := by decide
```

</details>

### [浙江省社会救助条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第九条　对共同生活的家庭成员人均月收入低于当地最低生活保障标准，且符合当地最低生活保障家庭财产状况规定的家庭，给予最低生活保障。

[第 9 条 · 最低生活保障资格 · 查看 Lean 形式化](浙江省社会救助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 最低生活保障资格。共同生活家庭成员人均月收入必须严格低于当地标准，且家庭财产状况须符合当地规定 -/
def basicAidEligible (income threshold : Nat) (propertyCompliant : Bool) : Prop :=
  income < threshold ∧ propertyCompliant = true

theorem ineligible_at_income_threshold (threshold : Nat) :
    ¬ basicAidEligible threshold threshold true := by
  intro h
  exact (Nat.lt_irrefl threshold) h.1

example : basicAidEligible 399 400 true := by unfold basicAidEligible; decide
example : ¬ basicAidEligible 399 400 false := by unfold basicAidEligible; decide
example : ¬ basicAidEligible 400 400 true := by unfold basicAidEligible; decide
```

</details>

> 第三十九条　对临时救助对象，根据其困难程度和不同情形，分别给予以下救助：
> （一）给予每人当地最低生活保障标准六倍以下的一次性基本生活救助；特别困难的，可以适当增加，但最高不超过当地最低生活保障标准的十二倍；
> （二）因火灾等情形，救助对象住房损毁，无处居住的，根据需要给予临时安置，并参照自然灾害救助标准给予住房修建补助；
> （三）县级以上人民政府规定的其他临时救助措施。
> 临时救助的具体事项和标准，由县级以上人民政府确定、公布。

[第 39 条 · 第一项一次性基本生活救助的每人上限 · 查看 Lean 形式化](浙江省社会救助条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项一次性基本生活救助的每人上限。一般上限为当地最低生活保障标准的六倍，特别困难时可增加至十二倍 -/
def withinTemporaryAidCap (amount localStandard : Nat) (especiallyDifficult : Bool) : Prop :=
  amount ≤ (if especiallyDifficult then 12 else 6) * localStandard

theorem ordinary_temporary_aid_cap (amount localStandard : Nat)
    (h : withinTemporaryAidCap amount localStandard false) :
    amount ≤ 6 * localStandard := by
  simpa [withinTemporaryAidCap] using h

example : withinTemporaryAidCap 1200 100 true := by unfold withinTemporaryAidCap; decide
example : ¬ withinTemporaryAidCap 1201 100 true := by unfold withinTemporaryAidCap; decide
example : ¬ withinTemporaryAidCap 601 100 false := by unfold withinTemporaryAidCap; decide
```

</details>

### [浙江省禁毒条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b)

索引公布日 2025-11-26，施行日 2025-11-26。

> 第十三条　教育、人力资源社会保障等部门应当将禁毒知识纳入各级各类学校的教育、教学内容，将毒品预防工作纳入平安校园、文明校园建设体系。
> 各级各类学校应当按照国家和省有关规定，根据不同阶段学生的心理特点和毒品认知能力，开展禁毒宣传教育活动。
> 中小学校应当按照教育大纲要求，将毒品预防专题教育纳入课程内容。教育主管部门应当将禁毒知识纳入中考考试范围。
> 父母或者其他监护人应当依照《中华人民共和国家庭教育促进法》《中华人民共和国禁毒法》等法律、法规相关规定，对未成年人开展禁毒教育。

[第 13 条 · 第三款中小学校课程与中考范围 · 查看 Lean 形式化](浙江省禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款中小学校课程与中考范围。中小学校按教育大纲纳入毒品预防专题教育，教育主管部门将禁毒知识纳入中考考试范围 -/
def educationRequirementsMet (preventionInCurriculum knowledgeInExam : Bool) : Bool :=
  preventionInCurriculum && knowledgeInExam

theorem educationRequirementsAfterCurriculum (knowledgeInExam : Bool) :
    educationRequirementsMet true knowledgeInExam = knowledgeInExam := by
  cases knowledgeInExam <;> rfl

example : educationRequirementsMet true true = true := by decide
example : educationRequirementsMet true false = false := by decide
```

</details>

> 第四十条　强制隔离戒毒场所、戒毒医疗机构、维持治疗机构、戒毒康复场所及其工作人员以及社区戒毒和社区康复工作人员，应当按照规定的治疗和康复技术规范开展戒毒医疗和康复服务，并尊重戒毒和康复人员的人格尊严，保护其个人隐私，不得侵害其合法权益。

[第 40 条 · 戒毒与康复人员权益保护 · 查看 Lean 形式化](浙江省禁毒条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 戒毒与康复人员权益保护。服务机构及相关工作人员须尊重人格尊严、保护个人隐私且不得侵害合法权益 -/
def rightsSafeguardsMet (dignity privacy noOtherInfringement : Bool) : Bool :=
  dignity && privacy && noOtherInfringement

theorem privacyAndDignityNecessary (dignity privacy noOtherInfringement : Bool)
    (met : rightsSafeguardsMet dignity privacy noOtherInfringement = true) :
    dignity = true ∧ privacy = true := by
  cases dignity <;> cases privacy <;> cases noOtherInfringement <;> simp [rightsSafeguardsMet] at met ⊢

example : rightsSafeguardsMet true true true = true := by decide
example : rightsSafeguardsMet true false true = false := by decide
```

</details>

### [浙江省科学技术普及条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6)

索引公布日 2023-05-26，施行日 2023-07-01。

> 第二十五条　利用财政性资金建设的科技馆等科普设施应当向公众免费开放。
> 利用财政性资金或者国有资本建设的重大科学工程、重点实验室、工程（技术）中心等科技创新基地，应当结合自身特色开发相应的科普功能，面向公众开展多种形式的科普活动。
> 鼓励社会力量投资兴办的实验室等科技设施向公众开放，为科普活动提供服务；免费或者优惠开放的，县（市、区）人民政府可以给予适当补贴。

[第 25 条 · 第一款 · 查看 Lean 形式化](浙江省科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。财政性资金建设的科普设施须向公众免费开放 -/
def facilityOpeningSatisfied (scienceFacility fiscalConstruction publicOpening freeAdmission : Bool) : Bool :=
  !(scienceFacility && fiscalConstruction) || (publicOpening && freeAdmission)

theorem chargedAdmissionFails (publicOpening : Bool) :
    facilityOpeningSatisfied true true publicOpening false = false := by
  cases publicOpening <;> decide

example : facilityOpeningSatisfied true true true true = true := by decide
example : facilityOpeningSatisfied true true true false = false := by decide
example : facilityOpeningSatisfied true true false true = false := by decide
```

</details>

> 第三十九条　开展科普活动的组织、单位和个人应当对活动内容的科学性负责。
> 科普作品涉及尚未形成学术共识或者没有定论的科学类内容和观点的，创作主体应当声明其最新研究状态。

[第 39 条 · 第二款 · 查看 Lean 形式化](浙江省科学技术普及条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。科普作品涉及未有学术共识或未有定论的科学内容或观点时，创作主体须声明最新研究状态 -/
def workDisclosureSatisfied (scienceContent noConsensus unsettled disclosedLatestStatus : Bool) : Bool :=
  !(scienceContent && (noConsensus || unsettled)) || disclosedLatestStatus

theorem unresolvedWithConsensusStillRequiresDisclosure (disclosed : Bool) :
    workDisclosureSatisfied true false true disclosed = disclosed := by
  cases disclosed <;> decide

example : workDisclosureSatisfied true true false true = true := by decide
example : workDisclosureSatisfied true true false false = false := by decide
example : workDisclosureSatisfied true false false false = true := by decide
```

</details>

### [浙江省科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a)

索引公布日 2023-09-28，施行日 2023-12-01。

> 第十五条　省人民政府设立自然科学基金，资助开展基础研究、应用基础研究和前沿技术研究，支持科学技术人才培养和团队建设，增强原始创新能力和关键核心技术供给能力。
> 设区的市人民政府、有条件的县（市、区）人民政府以及企业、行业协会等社会力量可以按照规定与省自然科学基金联合出资设立有关基金。

[第 15 条 · 第二款联合设立基金 · 查看 Lean 形式化](浙江省科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款联合设立基金。设区的市政府、有条件的县级政府或所列社会力量，依规定与省自然科学基金联合出资，可以设立有关基金 -/
inductive JointFundApplicant where
  | prefectureCity
  | county (qualified : Bool)
  | socialParticipant

def jointFundEligible (applicant : JointFundApplicant)
    (followsRules cofundsWithProvince : Bool) : Bool :=
  let qualifies := match applicant with
    | .prefectureCity | .socialParticipant => true
    | .county qualified => qualified
  qualifies && followsRules && cofundsWithProvince

theorem countyEligibilityControlsJointFund (qualified : Bool) :
    jointFundEligible (.county qualified) true true = qualified := by
  cases qualified <;> rfl

example : jointFundEligible .prefectureCity true true = true := rfl
example : jointFundEligible (.county false) true true = false := rfl
example : jointFundEligible .socialParticipant true false = false := rfl
```

</details>

> 第二十一条　利用财政性资金设立的应用类科技计划项目，应当在立项时约定项目承担者的科技成果转化义务和转化期限。项目承担者在约定期限内未实施转化且无正当理由的，项目主管部门可以将科技成果在技术市场信息网络等平台上予以发布，并可以按照有关规定以有偿或者无偿的方式许可他人实施。具体办法由省科学技术主管部门会同省有关部门制定。

[第 21 条 · 主管部门发布转化成果的权限 · 查看 Lean 形式化](浙江省科学技术进步条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门发布转化成果的权限。财政性资金设立的应用类项目，承担者未在约定期限内实施转化且无正当理由时，主管部门可以发布成果 -/
def transferPublicationPermitted (fiscallyFunded appliedProject missedTransferDeadline
    justified : Bool) : Bool :=
  fiscallyFunded && appliedProject && missedTransferDeadline && !justified

theorem justificationBlocksPublication (fiscallyFunded appliedProject
    missedTransferDeadline : Bool) :
    transferPublicationPermitted fiscallyFunded appliedProject missedTransferDeadline true =
      false := by
  simp [transferPublicationPermitted]

example : transferPublicationPermitted true true true false = true := rfl
example : transferPublicationPermitted true true true true = false := rfl
example : transferPublicationPermitted true false true false = false := rfl
```

</details>

### [浙江省粮食安全保障条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第九条　对粮食生产功能区实行最严格的保护制度，粮食生产功能区应当列入禁止建设区或者限制建设区。

[第 9 条 · 粮食生产功能区划定 · 查看 Lean 形式化](浙江省粮食安全保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 粮食生产功能区划定。粮食生产功能区须列入禁建区或限建区 -/
def functionalZoneZoningComplies (prohibitedConstruction restrictedConstruction : Bool) : Bool :=
  prohibitedConstruction || restrictedConstruction

theorem functionalZoneOutsideBothFails :
    functionalZoneZoningComplies false false = false := rfl

example : functionalZoneZoningComplies true false = true := rfl
example : functionalZoneZoningComplies false false = false := rfl
example : functionalZoneZoningComplies false true = true := rfl
```

</details>

> 第三十三条　粮食批发市场应当执行粮食调控政策，履行粮食统计和信息报送等义务，接受县级以上人民政府粮食行政主管部门的监督管理。

[第 33 条 · 粮食批发市场 · 查看 Lean 形式化](浙江省粮食安全保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 粮食批发市场。分别检验粮食调控、统计、信息报送以及县级以上粮食主管部门监督管理要求 -/
def wholesaleMarketListedDutiesMet
    (implementsPolicy keepsStatistics reportsInfo acceptsRequiredSupervision : Bool) : Bool :=
  implementsPolicy && keepsStatistics && reportsInfo && acceptsRequiredSupervision

theorem wholesaleMarketMissingReportFails
    (implementsPolicy keepsStatistics acceptsRequiredSupervision : Bool) :
    wholesaleMarketListedDutiesMet
      implementsPolicy keepsStatistics false acceptsRequiredSupervision = false := by
  simp [wholesaleMarketListedDutiesMet]

example : wholesaleMarketListedDutiesMet true true true true = true := rfl
example : wholesaleMarketListedDutiesMet true true true false = false := rfl
```

</details>

### [浙江省精神卫生条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724)

索引公布日 2019-09-27，施行日 2019-12-01。

> 第五条　残疾人联合会依照法律、法规或者接受政府委托，动员社会力量，开展精神卫生工作。
> 村（居）民委员会依照《中华人民共和国精神卫生法》和本条例规定开展精神卫生工作，并对所在地人民政府和有关部门开展精神卫生工作予以协助。
> 工会、共产主义青年团、妇女联合会、红十字会、科学技术协会等团体，以及社会工作服务机构、慈善组织和志愿服务组织等社会组织，根据职责或者章程，依法开展精神卫生相关工作。

[第 5 条 · 残疾人联合会动员社会力量所依凭的权限来源 · 查看 Lean 形式化](浙江省精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 残疾人联合会动员社会力量所依凭的权限来源。法律法规依据和政府委托为并列来源 -/
def hasFederationBasis (legalBasis entrusted : Bool) : Bool :=
  legalBasis || entrusted

theorem governmentEntrustmentSuffices (legalBasis : Bool) :
    hasFederationBasis legalBasis true = true := by
  cases legalBasis <;> decide

example : hasFederationBasis true false = true := by decide
example : hasFederationBasis false false = false := by decide
```

</details>

> 第十三条　机关、团体、企业事业单位和其他组织应当创造有益于职工身心健康的工作环境，重视本单位职工的心理健康，加强心理健康教育和服务；对处于职业发展特定时期、在特殊岗位工作或者经历突发事件的职工，应当有针对性地开展心理援助。
> 有条件的地方可以将心理健康评估纳入居民健康体检项目范围。城乡居民参加常规健康体检，可以自愿选择进行心理健康评估。

[第 13 条 · 单位职工定向援助的适用情形 · 查看 Lean 形式化](浙江省精神卫生条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位职工定向援助的适用情形。职业发展特定时期、特殊岗位、经历突发事件是并列触发情形 -/
def targetedAssistanceDue (specificStage specialPost experiencedEmergency : Bool) : Bool :=
  specificStage || specialPost || experiencedEmergency

theorem specialPostSuffices (specificStage experiencedEmergency : Bool) :
    targetedAssistanceDue specificStage true experiencedEmergency = true := by
  cases specificStage <;> cases experiencedEmergency <;> decide

example : targetedAssistanceDue false false true = true := by decide
example : targetedAssistanceDue false false false = false := by decide
```

</details>

### [浙江省红十字会条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d)

索引公布日 2023-12-21，施行日 2024-03-01。

> 第九条　本省行政区域内，承认中国红十字会章程并缴纳会费的中华人民共和国公民，可以自愿参加红十字会。
> 企业事业单位及有关团体通过申请可以成为红十字会的团体会员。
> 会员应当履行会员义务，并享有会员权利。

[第 9 条 · 第一款个人会员 · 查看 Lean 形式化](浙江省红十字会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款个人会员。本省范围、中华人民共和国公民、承认章程、缴纳会费和自愿参加作为个人申请的条件 -/
def individualMembershipAllowed (inProvince citizen acceptsCharter paidDues voluntary : Bool) : Bool :=
  inProvince && citizen && acceptsCharter && paidDues && voluntary
theorem noIndividualMembershipWithoutDues (inProvince citizen acceptsCharter voluntary : Bool) :
    individualMembershipAllowed inProvince citizen acceptsCharter false voluntary = false := by
  cases inProvince <;> cases citizen <;> cases acceptsCharter <;> rfl
example : individualMembershipAllowed true true true true true = true := by decide
example : individualMembershipAllowed true true false true true = false := by decide
```

</details>

> 第四十四条　捐赠人有权查询、复制其捐赠财产管理、使用的有关资料，红十字会应当及时主动向捐赠人反馈有关情况。
> 红十字会擅自违反募捐方案、捐赠人意愿或者捐赠协议约定的用途，滥用捐赠财产的，捐赠人有权要求其改正；拒不改正的，捐赠人可以向民政部门投诉、举报或者向人民法院提起诉讼。

[第 44 条 · 第二款救济条件 · 查看 Lean 形式化](浙江省红十字会条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款救济条件。擅自偏离募捐方案、捐赠人意愿或者协议用途且滥用财产可要求改正，拒不改正时可投诉、举报或者起诉 -/
def donorCorrectionAllowed (unauthorizedMisuse violatesPlan violatesIntent violatesAgreement : Bool) : Bool :=
  unauthorizedMisuse && (violatesPlan || violatesIntent || violatesAgreement)
def donorEscalationAllowed (unauthorizedMisuse violatesPlan violatesIntent violatesAgreement refusedCorrection : Bool) : Bool :=
  donorCorrectionAllowed unauthorizedMisuse violatesPlan violatesIntent violatesAgreement && refusedCorrection
theorem noEscalationWithoutRefusal (misuse plan intent agreement : Bool) :
    donorEscalationAllowed misuse plan intent agreement false = false := by
  simp [donorEscalationAllowed]
example : donorEscalationAllowed true false true false true = true := by decide
example : donorEscalationAllowed true false false false true = false := by decide
```

</details>

### [浙江省红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63)

索引公布日 2024-03-29，施行日 2024-07-01。

> 第十三条　省红色资源保护传承工作协调机制应当组织省文化广播电视和旅游（文物）、退役军人事务、住房城乡建设、档案等部门，根据红色资源重要程度，以及法律法规规定的分类分级保护要求，制定红色资源认定标准和办法。
> 国家级和省级的文物、英雄烈士纪念设施等属于红色资源的，列入省级红色资源名录；市级和县级的文物、英雄烈士纪念设施等属于红色资源的，分别列入市级、县级红色资源名录，也可以根据红色资源重要程度列入上级红色资源名录。

[第 13 条 · 第二款名录层级 · 查看 Lean 形式化](浙江省红色资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款名录层级。符合红色资源认定条件的各级对象应列入对应名录，市级和县级对象依重要程度可列入上级名录 -/
inductive ResourceRank where
  | national | provincial | municipal | county
  deriving DecidableEq

inductive RegisterRank where
  | provincial | municipal | county
  deriving DecidableEq

def requiredRegister (rank : ResourceRank) : RegisterRank :=
  match rank with
  | .national | .provincial => .provincial
  | .municipal => .municipal
  | .county => .county

def allowedHigherRegister (rank : ResourceRank) (importanceSupports : Bool)
    (target : RegisterRank) : Bool :=
  importanceSupports && (match rank, target with
  | .municipal, .provincial | .county, .provincial | .county, .municipal => true
  | _, _ => false)

theorem importantCountyResourceListings :
    requiredRegister .county = .county ∧
    allowedHigherRegister .county true .provincial = true ∧
    allowedHigherRegister .county true .municipal = true := by
  exact ⟨rfl, rfl, rfl⟩

example : requiredRegister .national = .provincial := rfl
example : allowedHigherRegister .county false .municipal = false := rfl
```

</details>

> 第二十六条　红色资源中不可移动文物、英雄烈士纪念设施和历史建筑，依法划定保护范围、建设控制地带，并采取相应保护措施。
> 前款规定以外的其他不可移动红色资源，可以根据需要合理划定保护范围，并向社会公布。划定红色资源保护范围的，由县级以上人民政府根据红色资源等级分别划定。
> 禁止侵占保护范围内的土地，污损、侵占、破坏相关设施，或者在保护范围内开展有损红色资源环境和氛围的活动。

[第 26 条 · 第一、二款保护范围及建设控制地带 · 查看 Lean 形式化](浙江省红色资源保护传承条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款保护范围及建设控制地带。三类红色资源依法划定保护范围和建设控制地带并采取保护措施，其他不可移动红色资源可按需要划定保护范围 -/
inductive ImmovableResourceKind where
  | culturalRelic | martyrMemorial | historicBuilding | otherRedResource

structure MandatoryProtection where
  delineateProtectionArea : Bool
  delineateConstructionControlZone : Bool
  takeProtectionMeasures : Bool

def firstParagraphProtection (kind : ImmovableResourceKind) : MandatoryProtection :=
  match kind with
  | .culturalRelic | .martyrMemorial | .historicBuilding => ⟨true, true, true⟩
  | .otherRedResource => ⟨false, false, false⟩

def secondParagraphDelineation (kind : ImmovableResourceKind) (needed : Bool) : Bool :=
  match kind with
  | .otherRedResource => needed
  | _ => false

theorem otherImmovableUsesDiscretionaryBoundary (needed : Bool) :
    firstParagraphProtection .otherRedResource = ⟨false, false, false⟩ ∧
    secondParagraphDelineation .otherRedResource needed = needed :=
  ⟨rfl, rfl⟩

example : (firstParagraphProtection .historicBuilding).delineateConstructionControlZone = true :=
  rfl
example : secondParagraphDelineation .otherRedResource false = false := rfl
```

</details>

### [浙江省统计工作监督管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第八条　统计工作监督管理的范围是：
> （一）填报统计资料是否准确、及时、全面；
> （二）制发统计调查表是否依法定程序经过审查、批准或备案；
> （三）统计资料是否依法定权限统一管理；
> （四）公布统计资料是否依法定程序经过核定和批准；
> （五）管理、使用、公布统计资料是否符合保密规定；
> （六）调动统计人员是否按国家规定征求统计机构和统计负责人意见或征得同意；
> （七）统计机构和统计人员依法行使统计调查、统计报告和统计监督等职权是否受到妨碍；
> （八）其他执行统计法律、法规的情况。

[第 8 条 · 统计资料填报监督 · 查看 Lean 形式化](浙江省统计工作监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统计资料填报监督。填报统计资料分别检查准确性、及时性和全面性 -/
def filingChecksPass (accurate timely complete : Bool) : Bool :=
  accurate && timely && complete

theorem timelyAccurateButIncomplete : filingChecksPass true true false = false := by
  rfl

example : filingChecksPass true true true = true := by
  rfl

example : filingChecksPass true false true = false := by
  rfl
```

</details>

> 第十六条　对违反统计法律、法规，应当予以处分的人员，县级以上人民政府统计机构可以向有关部门、单位提出处分建议；有关部门、单位应当依法及时处理。

[第 16 条 · 统计违法处分建议 · 查看 Lean 形式化](浙江省统计工作监督管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统计违法处分建议。有统计违法且应予处分时，县级以上政府统计机构可以向有关部门、单位提出处分建议 -/
def mayRecommendDiscipline
    (countyLevelOrHigher statisticalViolation disciplineWarranted : Bool) : Bool :=
  countyLevelOrHigher && statisticalViolation && disciplineWarranted

theorem belowCountyCannotRecommend :
    mayRecommendDiscipline false true true = false := by
  rfl

example : mayRecommendDiscipline true true true = true := by
  rfl

example : mayRecommendDiscipline true true false = false := by
  rfl
```

</details>

### [浙江省综合行政执法条例](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127)

索引公布日 2021-11-25，施行日 2022-01-01。

> 第十六条　行政执法机关行政处罚权依法纳入到综合行政执法范围或者交由乡镇人民政府、街道办事处行使的，该行政执法机关应当按照规定继续履行其他监督管理职责，并为综合行政执法部门或者乡镇人民政府、街道办事处开展行政执法活动提供专业技术、业务培训等方面的支持保障。

[第 16 条 · 原机关持续履职及保障 · 查看 Lean 形式化](浙江省综合行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原机关持续履职及保障。行政处罚权依法纳入综合执法或下交乡镇街道的，均触发继续履行其他监管职责和向接收方提供支持的义务 -/
def retainedDuties (integrated delegated : Bool) : Bool × Bool :=
  (integrated || delegated, integrated || delegated)

theorem transferDuties (integrated delegated : Bool) :
    retainedDuties integrated delegated =
      (if integrated = true ∨ delegated = true then (true, true) else (false, false)) := by
  cases integrated <;> cases delegated <;> decide

example : retainedDuties false true = (true, true) := by decide
example : retainedDuties false false = (false, false) := by decide
```

</details>

> 第三十六条　行政执法机关不依法履行行政执法相关法定职责或者协作义务的，其他有关行政执法机关可以向其提出书面建议，或者提请本级人民政府予以纠正。
> 县级以上人民政府所属部门违反本条例规定，拒不履行行政执法协同职责的，由本级人民政府予以通报批评；乡镇人民政府和街道办事处违反本条例规定，拒不履行行政执法协同职责的，由县（市、区）人民政府予以通报批评。

[第 36 条 · 第二款通报批评 · 查看 Lean 形式化](浙江省综合行政执法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款通报批评。违反本条例并拒不履行协同职责时，所属部门由本级政府通报批评，乡镇街道由县级政府通报批评 -/
inductive Actor36 where
  | department | townshipOrSubdistrict
  deriving DecidableEq

inductive Authority36 where
  | sameLevel | countyLevel
  deriving DecidableEq

def criticismBy (actor : Actor36) (breach refusal : Bool) : Option Authority36 :=
  if breach && refusal then
    match actor with
    | .department => some .sameLevel
    | .townshipOrSubdistrict => some .countyLevel
  else none

theorem criticismAuthority (breach refusal : Bool) :
    criticismBy .department breach refusal = some .sameLevel ∧
      criticismBy .townshipOrSubdistrict breach refusal = some .countyLevel ↔
      breach = true ∧ refusal = true := by
  cases breach <;> cases refusal <;> decide

example : criticismBy .townshipOrSubdistrict true true = some .countyLevel := by decide
example : criticismBy .department true false = none := by decide
```

</details>

### [浙江省绿色低碳转型促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三十三条　倡导简约适度、绿色低碳、文明健康的生活理念和消费方式，鼓励将绿色低碳理念融入市民公约、村规民约、学生守则、团体章程等社会规范，营造崇尚生态文明的社会氛围。
> 省发展改革主管部门应当依托一体化智能化公共数据平台，组织建设全省低碳生活智慧应用，开发低碳场景，建立个人碳账户和碳积分激励机制，引导全民践行低碳生活。

[第 33 条 · 第二款低碳生活载体 · 查看 Lean 形式化](浙江省绿色低碳转型促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款低碳生活载体。对平台依托、应用建设、低碳场景、个人碳账户和碳积分分别核对。 -/
def lowCarbonLifeMeasures (usesPublicDataPlatform buildsApp developsScenarios
    establishesAccounts establishesIncentives : Bool) : Bool :=
  usesPublicDataPlatform && buildsApp && developsScenarios &&
    establishesAccounts && establishesIncentives

theorem lowCarbonLifeRequiresIncentives
    (usesPublicDataPlatform buildsApp developsScenarios establishesAccounts : Bool) :
    lowCarbonLifeMeasures usesPublicDataPlatform buildsApp developsScenarios
      establishesAccounts false = false := by
  simp [lowCarbonLifeMeasures]

example : lowCarbonLifeMeasures true true true true true = true := by decide
example : lowCarbonLifeMeasures true true false true true = false := by decide
```

</details>

> 第四十八条　本省推进长三角绿色金融数字化平台一体建设，增强绿色金融信息发布和共享、绿色金融评价、金融机构生态环境信息披露等功能，推动形成跨区域一体化绿色金融体系。
> 发展改革、生态环境、经济和信息化、统计等部门应当加强协作，通过绿色低碳数智系统等渠道，整合企业碳排放、碳减排和低碳转型技术应用等相关信息，为金融机构开展绿色金融服务提供支撑。

[第 48 条 · 第二款部门协作和信息整合 · 查看 Lean 形式化](浙江省绿色低碳转型促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款部门协作和信息整合。通过绿色低碳数智系统等渠道协作整合三类列举的企业信息。 -/
def greenFinanceInformation (coordinates usesRelevantChannel integratesEmissions
    integratesReductions integratesTechnologyUse : Bool) : Bool :=
  coordinates && usesRelevantChannel && integratesEmissions &&
    integratesReductions && integratesTechnologyUse

theorem greenFinanceRequiresCoordination
    (usesRelevantChannel integratesEmissions integratesReductions
      integratesTechnologyUse : Bool) :
    greenFinanceInformation false usesRelevantChannel integratesEmissions
      integratesReductions integratesTechnologyUse = false := by
  simp [greenFinanceInformation]

example : greenFinanceInformation true true true true true = true := by decide
example : greenFinanceInformation true true true true false = false := by decide
```

</details>

### [浙江省绿色建筑条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第七条　国土空间规划确定的城镇建设用地范围内新建民用建筑（农民自建住宅除外），应当按照一星级以上绿色建筑强制性标准进行建设。其中，国家机关办公建筑和政府投资或者以政府投资为主的其他公共建筑，应当按照二星级以上绿色建筑强制性标准进行建设；鼓励其他公共建筑和居住建筑按照二星级以上绿色建筑的技术要求进行建设。

[第 7 条 · 新建民用建筑的强制性星级 · 查看 Lean 形式化](浙江省绿色建筑条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建民用建筑的强制性星级。在国土空间规划确定的城镇建设用地内，农民自建住宅除外。国家机关办公建筑和政府投资或以政府投资为主的其他公共建筑最低二星，其他符合条件的新建民用建筑最低一星。 -/
def minimumGreenStars (urbanLand newCivil selfBuiltFarmHome stateOffice
    governmentFundedPublic : Bool) : Option Nat :=
  if urbanLand && newCivil && !selfBuiltFarmHome then
    some (if stateOffice || governmentFundedPublic then 2 else 1)
  else none

theorem minimumStars_specialPublic (office funded : Bool)
    (h : office || funded = true) :
    minimumGreenStars true true false office funded = some 2 := by
  cases office <;> cases funded <;> simp_all [minimumGreenStars]

example : minimumGreenStars true true false false true = some 2 := by decide
example : minimumGreenStars true true false false false = some 1 := by decide
example : minimumGreenStars true true true false false = none := by decide
```

</details>

> 第十八条　本章第八条至第十七条的规定，适用于国土空间规划确定的城镇建设用地范围内的新建民用建筑（农民自建住宅除外）。
> 国土空间规划确定的城镇建设用地范围内既有民用建筑（农民自建住宅除外）扩建的，应当执行本章第七条、第十一条至第十七条的规定。
> 国土空间规划确定的城镇建设用地范围内既有民用建筑（农民自建住宅除外）改建需要整体拆除围护结构的，应当按照一星级以上绿色建筑强制性标准进行改建，并执行本章第十一条至第十七条的规定。

[第 18 条 · 既有民用建筑改建的适用条件 · 查看 Lean 形式化](浙江省绿色建筑条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有民用建筑改建的适用条件。国土空间规划确定的城镇建设用地范围内的既有民用建筑改建，如需整体拆除围护结构且不属于农民自建住宅，最低执行一星级强制性标准，并执行第十一条至第十七条。 -/
def retrofitMeetsArticle18 (urbanLand existingCivilAlteration selfBuiltFarmHome
    envelopeFullyRemoved oneStarStandard articles11To17 : Bool) : Bool :=
  !(urbanLand && existingCivilAlteration && !selfBuiltFarmHome &&
    envelopeFullyRemoved) || (oneStarStandard && articles11To17)

theorem retrofitCompliance_requiresBoth (stars procedures : Bool) :
    retrofitMeetsArticle18 true true false true stars procedures = true ↔
      stars = true ∧ procedures = true := by
  simp [retrofitMeetsArticle18]

example : retrofitMeetsArticle18 true true false true true true = true := by decide
example : retrofitMeetsArticle18 true true false true true false = false := by decide
example : retrofitMeetsArticle18 true true false false false false = true := by decide
```

</details>

### [浙江省职工基本养老保险条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60)

索引公布日 2008-05-30。

> 第十五条　基本养老保险费应当以货币形式全额征缴，不得减免，不得以实物或者其他形式抵缴。

[第 15 条 · 货币全额征缴 · 查看 Lean 形式化](浙江省职工基本养老保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 货币全额征缴。在缴费额已确定的情况下，核对货币实缴额以及有无减免或其他形式抵缴。 -/
def fullMonetaryCollection (due paidInMoney : Nat)
    (reduced otherOffset : Bool) : Prop :=
  paidInMoney = due ∧ reduced = false ∧ otherOffset = false

theorem shortPaymentFails {due paidInMoney : Nat} {reduced otherOffset : Bool}
    (shortfall : paidInMoney < due) :
    ¬ fullMonetaryCollection due paidInMoney reduced otherOffset := by
  intro compliance
  exact (Nat.ne_of_lt shortfall) compliance.1

example : fullMonetaryCollection 100 100 false false := by
  unfold fullMonetaryCollection
  decide

example : ¬ fullMonetaryCollection 100 100 false true := by
  unfold fullMonetaryCollection
  decide
```

</details>

> 第二十六条　职工所在用人单位、城镇个体劳动者未按规定足额缴纳基本养老保险费期间，不计算个人缴费年限，欠缴部分不记个人账户，按规定补缴基本养老保险费及滞纳金后，应当补记个人账户，并计算个人缴费年限。

[第 26 条 · 欠缴期间补记与年限计算 · 查看 Lean 形式化](浙江省职工基本养老保险条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 欠缴期间补记与年限计算。在原欠缴期间，按规定补齐养老保险费和滞纳金后，补记个人账户并计算个人缴费年限。 -/
def creditForPeriod (originallyPaid contributionRecovered lateFeeRecovered : Bool) :
    Bool :=
  originallyPaid || (contributionRecovered && lateFeeRecovered)

theorem arrearsWithoutLateFeeStayExcluded (contributionRecovered : Bool) :
    creditForPeriod false contributionRecovered false = false := by
  cases contributionRecovered <;> rfl

example : creditForPeriod false true true = true := rfl
example : creditForPeriod false true false = false := rfl
```

</details>

### [浙江省航道管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第十条　与航道通航条件有关的涉航建筑物（包括拦、跨（穿）、临航道建筑物）不符合航道规划等级的通航标准和技术规范的，县级以上人民政府应当按照航道规划明确改建或者重建的具体计划，并组织实施或者监督建筑物权属单位改建或者重建。
> 桥梁等跨航道建筑物新建投入使用，替代原有不符合通航要求的建筑物功能后，原有建筑物应当及时拆除，拆除经费列入新建项目预算。

[第 10 条 · 第十条两款的改建重建和拆除条件 · 查看 Lean 形式化](浙江省航道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条两款的改建重建和拆除条件。涉航建筑物与通航条件相关且不符合规划等级要求时，县级以上人民政府应明确改建或重建计划并组织实施或监督权属单位实施。新建跨航道建筑物投入使用并替代原有不合规建筑物功能后，原建筑物须及时拆除，拆除经费须列入新建项目预算。 -/
def requiresRebuildingPlan (affectsNavigation meetsPlannedGrade : Bool) : Bool :=
  affectsNavigation && !meetsPlannedGrade

def requiresRemovalAndBudget
    (newCrossingInUse replacesOldFunction oldMeetsNavigation : Bool) : Bool :=
  newCrossingInUse && replacesOldFunction && !oldMeetsNavigation

theorem removalAndBudgetIff (inUse replaced compliant : Bool) :
    requiresRemovalAndBudget inUse replaced compliant = true ↔
      inUse = true ∧ replaced = true ∧ compliant = false := by
  cases inUse <;> cases replaced <;> cases compliant <;>
    decide

example : requiresRebuildingPlan true false = true := by decide
example : requiresRemovalAndBudget true true false = true := by decide
example : requiresRemovalAndBudget true false false = false := by decide
```

</details>

> 第十三条　内河航道规划已明确提升航道等级，并且等级提升需要拓宽航道的，县级以上人民政府应当组织交通运输、自然资源、水行政等部门对航道需要拓宽的区域，根据规划等级的通航标准和技术规范要求划定航道建筑控制区的范围。
> 在航道建筑控制区内，除必要的水工程、环境监测等设施外，不得规划、建设永久性建筑物（含构筑物）或者其他设施。

[第 13 条 · 第十三条控制区划定及建设限制 · 查看 Lean 形式化](浙江省航道管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条控制区划定及建设限制。规划明确提升内河航道等级且需拓宽时，县级以上人民政府应组织有关部门按规划等级标准规范划定控制区。区内规划或建设永久性建筑物及其他设施时，排除必要的水工程、环境监测等设施。 -/
def mustDelineateControlZone (plannedInlandUpgrade needsWidening : Bool) : Bool :=
  plannedInlandUpgrade && needsWidening

def prohibitedInControlZone
    (inside planningOrBuilding coveredStructureOrFacility necessaryFacility : Bool) : Bool :=
  inside && planningOrBuilding && coveredStructureOrFacility && !necessaryFacility

theorem necessaryFacilityExcluded (inside work covered : Bool) :
    prohibitedInControlZone inside work covered true = false := by
  simp [prohibitedInControlZone]

example : mustDelineateControlZone true false = false := by decide
example : prohibitedInControlZone true true true false = true := by decide
example : prohibitedInControlZone false true true false = false := by decide
```

</details>

### [浙江省艾滋病防治条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第四十一条　任何单位和个人不得歧视艾滋病病毒感染者和艾滋病病人及其亲属，不得侵犯、剥夺其依法享有的医疗卫生服务、劳动就业、社会保障、婚姻、学习和参加社会活动等权益。
> 任何单位和个人应当依法为艾滋病病毒感染者和艾滋病病人保密。未经本人或者其监护人同意，任何单位和个人不得向社会公开其本人及其家属的姓名、住址、工作单位、肖像、病史资料以及其他可能推断出其具体身份的信息。

[第 41 条 · 第一款的平等权益保障与第二款的身份信息公开限制 · 查看 Lean 形式化](浙江省艾滋病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的平等权益保障与第二款的身份信息公开限制。禁止歧视及侵犯、剥夺依法享有的权益；本人和监护人均未同意时，禁止向社会公开可识别信息 -/
def respectsArticle41 (discriminates harmsLawfulRights publiclyIdentifies
    personConsents guardianConsents : Bool) : Prop :=
  discriminates = false ∧ harmsLawfulRights = false ∧
    ((personConsents = false ∧ guardianConsents = false) → publiclyIdentifies = false)

theorem identity_disclosure_forbidden_without_consent
    {discriminates harmsLawfulRights publiclyIdentifies personConsents guardianConsents : Bool}
    (complies : respectsArticle41 discriminates harmsLawfulRights publiclyIdentifies
      personConsents guardianConsents)
    (personDeclines : personConsents = false) (guardianDeclines : guardianConsents = false) :
    discriminates = false ∧ harmsLawfulRights = false ∧ publiclyIdentifies = false :=
  ⟨complies.1, complies.2.1, complies.2.2 ⟨personDeclines, guardianDeclines⟩⟩

example : respectsArticle41 false false false false false := by simp [respectsArticle41]
example : ¬ respectsArticle41 false false true false false := by simp [respectsArticle41]
```

</details>

> 第四十七条　对本省生活困难的艾滋病病毒感染者、艾滋病病人的未成年子女和感染艾滋病病毒的未成年人实行免费接受基础教育制度。
> 教育主管部门应当对前款规定的对象，学前教育阶段免保育费，义务教育阶段免学杂费、课本作业本费、住宿费，高中教育阶段免学费、代管费和住宿费。

[第 47 条 · 第二款所列适用对象按教育阶段的费用减免 · 查看 Lean 形式化](浙江省艾滋病防治条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列适用对象按教育阶段的费用减免。教育主管部门对前款对象分别免除学前保育费、义务教育三类费用及高中三类费用 -/
inductive EducationStage where
  | preschool | compulsory | highSchool

inductive EducationFee where
  | childcare | tuitionAndMiscellaneous | booksAndWorkbooks | accommodation | tuition | agencyFee

def mustWaiveEducationFee (eligible : Bool) (stage : EducationStage)
    (fee : EducationFee) : Bool :=
  eligible && (match stage, fee with
    | .preschool, .childcare => true
    | .compulsory, .tuitionAndMiscellaneous | .compulsory, .booksAndWorkbooks
    | .compulsory, .accommodation => true
    | .highSchool, .tuition | .highSchool, .agencyFee | .highSchool, .accommodation => true
    | _, _ => false)

theorem compulsory_education_fees_are_waived {eligible : Bool}
    (qualifies : eligible = true) :
    mustWaiveEducationFee eligible .compulsory .tuitionAndMiscellaneous = true ∧
    mustWaiveEducationFee eligible .compulsory .booksAndWorkbooks = true ∧
    mustWaiveEducationFee eligible .compulsory .accommodation = true := by
  subst eligible
  decide

example : mustWaiveEducationFee true .preschool .childcare = true := by decide
example : mustWaiveEducationFee false .compulsory .accommodation = false := by decide
```

</details>

### [浙江省蚕种管理条例](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第二十条　县级以上人民政府根据实际需要划定蚕种生产保护区，加强蚕种生产的生态环境保护。
> 在保护区范围内不得建设农药生产企业，不得建设排放氟、硫及其他危害蚕种生产的工业设施。

[第 20 条 · 第二款 · 查看 Lean 形式化](浙江省蚕种管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。保护区内禁止建设农药生产企业或排放规定有害物质的工业设施 -/
def prohibitedConstruction (protectedArea pesticideProducer harmfulIndustrialFacility : Bool) : Bool :=
  protectedArea && (pesticideProducer || harmfulIndustrialFacility)

theorem protectedAreaRestrictions :
    prohibitedConstruction true true false = true ∧
    prohibitedConstruction true false true = true := by decide

example : prohibitedConstruction false true true = false := by decide
example : prohibitedConstruction true false false = false := by decide
```

</details>

> 第三十条　县级以上人民政府农业农村主管部门对许可事项实施监督检查时，发现蚕种生产者、经营者不具备本条例第十二条、第十三条规定的许可条件的，应当责令其限期整改。对逾期不整改或者整改后仍达不到要求的，由原发证机关吊销蚕种生产、经营许可证。

[第 30 条 · 许可监督检查与整改 · 查看 Lean 形式化](浙江省蚕种管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可监督检查与整改。检查发现不具备法定许可条件的责令限期整改，逾期未整改或整改未达标由原发证机关吊销许可证 -/
inductive CorrectionStatus where
  | pending | overdue | stillNoncompliant | compliant
  deriving DecidableEq

inductive LicenseAction where
  | noActionSpecified | orderCorrection | revokeByIssuer
  deriving DecidableEq

def licenseAction (foundMissingConditions : Bool) (correction : CorrectionStatus) : LicenseAction :=
  if foundMissingConditions then
    match correction with
    | .pending => .orderCorrection
    | .overdue | .stillNoncompliant => .revokeByIssuer
    | .compliant => .noActionSpecified
  else .noActionSpecified

theorem failedCorrectionRequiresRevocation :
    licenseAction true .overdue = .revokeByIssuer ∧
    licenseAction true .stillNoncompliant = .revokeByIssuer := by decide

example : licenseAction true .pending = .orderCorrection := by decide
example : licenseAction true .compliant = .noActionSpecified := by decide
example : licenseAction false .overdue = .noActionSpecified := by decide
```

</details>

### [浙江省街道人大工作条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第七条　人大街道工委由主任、副主任和若干名委员组成。人大街道工委应当配备专职主任；经济比较发达或者人口较多的街道，应当配备专职副主任。
> 人大街道工委组成人员中应当有一定比例的县级人民代表大会代表。其中，主任应当依法推荐为县级人民代表大会代表的人选。
> 人大街道工委主任、副主任和委员，由县级人民代表大会常务委员会任免。
> 人大街道工委按照规定设立办事机构，办事机构可以与街道相关综合办事机构合署办公，并配备专职工作人员。

[第 7 条 · 第一款专职主任和专职副主任的配备 · 查看 Lean 形式化](浙江省街道人大工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款专职主任和专职副主任的配备。主任须专职，经济比较发达或人口较多的街道还须配备专职副主任 -/
def staffingMeetsRule (developed populous fullTimeChair fullTimeDeputy : Bool) : Prop :=
  fullTimeChair = true ∧ ((developed = true ∨ populous = true) → fullTimeDeputy = true)

theorem no_deputy_requires_neither_trigger (developed populous : Bool)
    (h : staffingMeetsRule developed populous true false) :
    developed = false ∧ populous = false := by
  cases developed <;> cases populous <;> simp [staffingMeetsRule] at h ⊢

example : staffingMeetsRule false true true true := by simp [staffingMeetsRule]
example : ¬ staffingMeetsRule true false true false := by simp [staffingMeetsRule]
example : ¬ staffingMeetsRule false false false true := by simp [staffingMeetsRule]
```

</details>

> 第二十一条　人大街道工委干部的培养、选拔和任用应当纳入干部队伍建设总体规划。人大街道工委主任、副主任享受同一职务层次党政干部的同等待遇。
> 县级人民代表大会常务委员会举行会议时，不是常务委员会组成人员的人大街道工委主任应当列席常务委员会会议。

[第 21 条 · 第二款主任列席县级人大常委会会议 · 查看 Lean 形式化](浙江省街道人大工作条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款主任列席县级人大常委会会议。县级人大常委会举行会议且主任不是常委会组成人员时，须列席 -/
def attendanceMeetsRule (countyCommitteeMeets committeeMember attends : Bool) : Prop :=
  (countyCommitteeMeets = true ∧ committeeMember = false) → attends = true

theorem absent_at_meeting_implies_committee_membership (committeeMember : Bool)
    (h : attendanceMeetsRule true committeeMember false) : committeeMember = true := by
  cases committeeMember <;> simp [attendanceMeetsRule] at h ⊢

example : attendanceMeetsRule true false true := by simp [attendanceMeetsRule]
example : ¬ attendanceMeetsRule true false false := by simp [attendanceMeetsRule]
example : attendanceMeetsRule false false false := by simp [attendanceMeetsRule]
```

</details>

### [浙江省见义勇为人员奖励和保障条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第十三条　表彰、奖励见义勇为人员应当公开进行，受表彰、奖励人员要求保密或者有关部门认为应当为其保密的除外。

[第 13 条 · 表彰奖励的公开程序 · 查看 Lean 形式化](浙江省见义勇为人员奖励和保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励的公开程序。获奖人要求保密或有关部门认定应保密时，不适用公开要求 -/
def mustPublicizeAward (recipientRequestsPrivacy departmentRequiresPrivacy : Bool) : Bool :=
  !(recipientRequestsPrivacy || departmentRequiresPrivacy)

theorem awardPrivacyByDepartment (requestsPrivacy : Bool) :
    mustPublicizeAward requestsPrivacy true = false := by
  cases requestsPrivacy <;> decide

example : mustPublicizeAward false false = true := by decide
example : mustPublicizeAward true false = false := by decide
```

</details>

> 第十九条　受到二等功以上奖励的见义勇为人员和见义勇为牺牲人员的配偶、子女，享有就业、入学等方面的优先待遇。

[第 19 条 · 就业、入学等方面优先待遇的人员范围 · 查看 Lean 形式化](浙江省见义勇为人员奖励和保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就业、入学等方面优先待遇的人员范围。奖励达二等功以上的见义勇为人员本人，以及见义勇为牺牲人员的配偶或子女，符合本条规定的范围 -/
inductive RescuerRelationship where
  | self | spouse | child | other

def hasBraveryPriority (relationship : RescuerRelationship)
    (rescuerDiedInAct secondClassOrHigher : Bool) : Bool :=
  match relationship with
  | .self => secondClassOrHigher
  | .spouse | .child => rescuerDiedInAct
  | .other => false

theorem deceasedRescuerChildHasPriority (secondClassOrHigher : Bool) :
    hasBraveryPriority .child true secondClassOrHigher = true := by
  rfl

example : hasBraveryPriority .self false true = true := by decide
example : hasBraveryPriority .spouse false true = false := by decide
```

</details>

### [浙江省计量监督管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第十八条　直接用于贸易结算的水表、电能表、燃气表，由供水、供电、供气单位在计量器具安装前申请首次强制检定，并按照规定期限更换计量器具。
> 前款规定的计量器具的每批次首次强制检定的平均示值误差应当趋向零。

[第 18 条 · 第一款安装前申请 · 查看 Lean 形式化](浙江省计量监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款安装前申请。直接用于贸易结算的水表、电能表和燃气表，由相应供给单位在安装前申请首次强制检定 -/
inductive MeterKind where
  | water | electricity | gas | other

inductive UtilityKind where
  | water | electricity | gas | other

def requiresFirstVerificationBeforeInstallation
    (kind : MeterKind) (supplier : UtilityKind) (directTradeSettlement : Bool) : Bool :=
  directTradeSettlement && (match kind, supplier with
    | .water, .water | .electricity, .electricity | .gas, .gas => true
    | _, _ => false)

theorem gas_meter_before_installation (directTradeSettlement : Bool) :
    requiresFirstVerificationBeforeInstallation .gas .gas directTradeSettlement =
      directTradeSettlement := by
  cases directTradeSettlement <;> rfl

example : requiresFirstVerificationBeforeInstallation .electricity .electricity true = true := rfl
example : requiresFirstVerificationBeforeInstallation .water .water false = false := rfl
example : requiresFirstVerificationBeforeInstallation .gas .water true = false := rfl
```

</details>

> 第二十四条　计量校准机构提供计量校准服务，应当按照国家、省或者委托合同约定的计量校准规范进行，并向委托方出具计量校准报告。

[第 24 条 · 机构提供计量校准服务的两项要求 · 查看 Lean 形式化](浙江省计量监督管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构提供计量校准服务的两项要求。国家、省或委托合同约定的计量校准规范至少符合一种，同时向委托方出具报告 -/
def satisfiesCalibrationRequirements
    (nationalStandard provincialStandard agreedStandard reportToClient : Bool) : Bool :=
  (nationalStandard || provincialStandard || agreedStandard) && reportToClient

theorem report_required_for_calibration (national provincial agreed : Bool) :
    satisfiesCalibrationRequirements national provincial agreed false = false := by
  simp [satisfiesCalibrationRequirements]

example : satisfiesCalibrationRequirements false false true true = true := rfl
example : satisfiesCalibrationRequirements false false false true = false := rfl
example : satisfiesCalibrationRequirements true false false false = false := rfl
```

</details>

### [浙江省违法建筑处置规定](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d)

索引公布日 2020-09-24，施行日 2020-09-24。

> 第三条　本规定所称违法建筑，是指未依法取得规划许可或者未按照规划许可内容建设的建筑物和构筑物，以及超过规划许可期限未拆除的临时建筑物和构筑物，包括城镇开发边界内的违法建筑（以下简称城镇违法建筑）和城镇开发边界外的违法建筑（以下简称乡村违法建筑）。
> 设区的市人民政府或者县（市）人民政府可以根据国土空间规划法律、法规，结合本行政区域国土空间规划的实施情况，制定违法建筑的具体认定标准；具体认定标准，应当向社会公布，并报上一级人民政府备案。

[第 3 条 · 违法建筑认定和地域分类 · 查看 Lean 形式化](浙江省违法建筑处置规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建筑认定和地域分类。区分一般规划许可瑕疵与逾期未拆的临时建筑，再按城镇开发边界分类 -/
inductive UnlawfulStructureLocation where
  | urban | rural
  deriving DecidableEq

def classifyStructure (hasPermit followsPermit temporary pastPermitTerm removed insideBoundary : Bool) :
    Option UnlawfulStructureLocation :=
  if !hasPermit || !followsPermit || (temporary && pastPermitTerm && !removed) then
    some (if insideBoundary then .urban else .rural)
  else none

theorem expiredTemporaryOutsideIsRural :
    classifyStructure true true true true false false = some .rural := rfl

example : classifyStructure true true true true true false = none := rfl
example : classifyStructure false false false false false true = some .urban := rfl
```

</details>

> 第十八条　违法建筑当事人未在强制拆除公告载明的期限内搬离违法建筑内财物的，自然资源主管部门或者乡镇人民政府应当在公证机构公证或者无利害关系的第三方见证下，将财物登记造册，并运送他处存放，通知当事人领取。

[第 18 条 · 财物逾期未搬离后的处置程序 · 查看 Lean 形式化](浙江省违法建筑处置规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财物逾期未搬离后的处置程序。建模公证或无利害关系第三方见证，以及登记、异地存放和通知领取这三个并列环节 -/
def satisfiesPropertyHandling (missedDeadline notarized independentWitness inventoried storedElsewhere notified : Bool) : Bool :=
  !missedDeadline || ((notarized || independentWitness) && inventoried && storedElsewhere && notified)

theorem independentWitnessSufficesWithAllSteps :
    satisfiesPropertyHandling true false true true true true = true := rfl

example : satisfiesPropertyHandling true true false true true false = false := rfl
example : satisfiesPropertyHandling false false false false false false = true := rfl
```

</details>

### [浙江省道路运输条例](https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2)

索引公布日 2022-07-29，施行日 2022-10-01。

> 第五十四条　机动车驾驶员培训教练员应当符合国家和省规定的条件，按照统一的教学大纲规范教学，并遵守下列规定：
> （一）如实填写教学日志以及培训记录；
> （二）不得索要学员财物；
> （三）不得酒后教学；
> （四）不得将教练车辆交给与教学无关的人员驾驶；
> （五）不得同时使用两辆以上教练车从事驾驶培训；
> （六）不得使用非教练车辆从事驾驶培训；
> （七）在操作教学期间不得离岗。

[第 54 条 · 第五项同时使用教练车的数量限制 · 查看 Lean 形式化](浙江省道路运输条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项同时使用教练车的数量限制。驾驶培训教练员同时使用两辆以上教练车从事驾驶培训，即触及本项禁止 -/
def simultaneousTrainingProhibited (training : Bool) (cars : Nat) : Bool :=
  training && decide (2 ≤ cars)

theorem oneCarBelowThreshold (training : Bool) :
    simultaneousTrainingProhibited training 1 = false := by
  cases training <;> decide

example : simultaneousTrainingProhibited true 2 = true := by decide
example : simultaneousTrainingProhibited false 2 = false := by decide
```

</details>

> 第六十一条　道路运输和道路运输相关业务经营者应当在经营许可证、车辆营运证期限届满前提出延续申请；期限届满未提出延续申请，经公告后仍不提出延续申请的，由原许可机关注销经营许可证、车辆营运证。

[第 61 条 · 逾期未延续的注销条件 · 查看 Lean 形式化](浙江省道路运输条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未延续的注销条件。原许可机关注销须同时具备届满时未申请、已经公告、公告后仍未申请 -/
def cancellationRequired (expiredWithoutRequest announced stillWithoutRequest : Bool) : Bool :=
  expiredWithoutRequest && announced && stillWithoutRequest

theorem noCancellationWithoutAnnouncement (expiredWithoutRequest stillWithoutRequest : Bool) :
    cancellationRequired expiredWithoutRequest false stillWithoutRequest = false := by
  cases expiredWithoutRequest <;> rfl

example : cancellationRequired true true true = true := by decide
example : cancellationRequired true true false = false := by decide
```

</details>

### [浙江省鉴湖水域保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9)

索引公布日 2009-04-01。

> 第二条　鉴湖水域的保护范围分特别保护区和一般保护区：
> （一）特别保护区：东起绍兴市市区东跨湖桥，西至绍兴县湖塘西跨湖桥之间的鉴湖主体水域，及其南侧一千米、北侧五百米内的水域，以及西郭水厂取水口与柯桥水厂取水口上游一千米、下游五百米内的水域。
> （二）一般保护区：南池江、坡塘江、娄宫江、漓渚江、秋湖江、项里江、型塘江、夏履江、西小江等鉴湖上游水域；特别保护区北侧边界至萧甬铁路之间的下游水域；绍兴市城市建成区和绍兴县人民政府所在地镇建成区范围内属于鉴湖水系除特别保护区外的河道水域。
> 鉴湖水域沿岸的部分陆地列入一般保护区，其范围由省环境保护部门会同绍兴市人民政府和杭州市萧山区人民政府划定。

[第 2 条 · 第一款第一项，两个水厂取水口周边水域 · 查看 Lean 形式化](浙江省鉴湖水域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一项，两个水厂取水口周边水域。沿相应水道从取水口量起，上游不超过一千米或者下游不超过五百米的水域列入特别保护区 -/
inductive IntakeDirection where
  | upstream
  | downstream

def intakeWaterInSpecialZone (direction : IntakeDirection) (distanceMetres : Nat) : Prop :=
  match direction with
  | .upstream => distanceMetres ≤ 1000
  | .downstream => distanceMetres ≤ 500

theorem downstreamEligibleDistanceAlsoQualifiesUpstream (distanceMetres : Nat)
    (downstreamEligible : intakeWaterInSpecialZone .downstream distanceMetres) :
    intakeWaterInSpecialZone .upstream distanceMetres := by
  change distanceMetres ≤ 500 at downstreamEligible
  change distanceMetres ≤ 1000
  exact Nat.le_trans downstreamEligible (by decide)

example : intakeWaterInSpecialZone .upstream 1000 := by
  unfold intakeWaterInSpecialZone
  decide

example : ¬ intakeWaterInSpecialZone .downstream 501 := by
  unfold intakeWaterInSpecialZone
  decide
```

</details>

> 第三条　鉴湖特别保护区内的水质，应当达到国家规定的地面水环境质量标准的二类（含二类）水质以上标准；一般保护区内的水质应当达到国家规定的地面水环境质量标准的三类（含三类）水质以上标准。

[第 3 条 · 两类保护区内水质标准 · 查看 Lean 形式化](浙江省鉴湖水域保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类保护区内水质标准。将国家地面水环境质量标准按从优到劣排序，特别保护区须达到二类及以上，一般保护区须达到三类及以上 -/
inductive ProtectionZone where
  | special
  | general

inductive WaterQualityClass where
  | classI
  | classII
  | classIII
  | classIV
  | classV
  | worseThanClassV

def meetsZoneWaterStandard (zone : ProtectionZone) (quality : WaterQualityClass) : Bool :=
  match zone, quality with
  | _, .classI | _, .classII | .general, .classIII => true
  | _, _ => false

theorem specialQualityMeetsGeneralStandard (quality : WaterQualityClass)
    (meetsSpecial : meetsZoneWaterStandard .special quality = true) :
    meetsZoneWaterStandard .general quality = true := by
  cases quality <;> simp [meetsZoneWaterStandard] at *

example : meetsZoneWaterStandard .special .classII = true := rfl
example : meetsZoneWaterStandard .special .classIII = false := rfl
example : meetsZoneWaterStandard .general .classIII = true := rfl
```

</details>

### [浙江省钱塘江管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第十一条　钱塘江河道建设、河口治理应当严格按照综合规划和河道建设规划、河口治理规划等专业规划实施。

[第 11 条 · 钱塘江河道建设与河口治理 · 查看 Lean 形式化](浙江省钱塘江管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 钱塘江河道建设与河口治理。模型按工程类别选择对应专业规划，并同时核对综合规划 -/
inductive QiantangWork where
  | channelConstruction
  | estuaryManagement

def followsQiantangPlans (work : QiantangWork)
    (comprehensive construction estuary : Prop) : Prop :=
  comprehensive ∧
    match work with
    | .channelConstruction => construction
    | .estuaryManagement => estuary

theorem estuaryWorkRequiresBothPlans (comprehensive construction estuary : Prop)
    (h : followsQiantangPlans .estuaryManagement comprehensive construction estuary) :
    comprehensive ∧ estuary := h

example : followsQiantangPlans .channelConstruction True True False :=
  ⟨trivial, trivial⟩

example : ¬ followsQiantangPlans .estuaryManagement True True False :=
  fun h => h.2
```

</details>

> 第二十一条　平湖金丝娘桥与慈溪庵东连线以外的钱塘江河口段，省水行政主管部门、省自然资源主管部门应当会同有关部门和有关设区的市、县(市、区)加强规划、科研和管理。

[第 21 条 · 平湖金丝娘桥与慈溪庵东连线以外的钱塘江河口段 · 查看 Lean 形式化](浙江省钱塘江管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平湖金丝娘桥与慈溪庵东连线以外的钱塘江河口段。模型核对两个省级主管部门及有关部门、地方是否参与规划、科研和管理三项工作 -/
structure EstuaryCoordination where
  waterAuthority : Prop
  naturalResourcesAuthority : Prop
  relatedDepartments : Prop
  relatedLocalGovernments : Prop
  planning : Prop
  research : Prop
  management : Prop

def outerEstuaryCoordination (outsideLine : Prop) (work : EstuaryCoordination) : Prop :=
  outsideLine →
    work.waterAuthority ∧ work.naturalResourcesAuthority ∧
    work.relatedDepartments ∧ work.relatedLocalGovernments ∧
    work.planning ∧ work.research ∧ work.management

theorem outerEstuaryRequiresResearchAndManagement (work : EstuaryCoordination)
    (outside : Prop) (hOutside : outside) (h : outerEstuaryCoordination outside work) :
    work.research ∧ work.management :=
  (h hOutside).2.2.2.2.2

example : outerEstuaryCoordination True ⟨True, True, True, True, True, True, True⟩ :=
  fun _ => ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial⟩

example : ¬ outerEstuaryCoordination True ⟨True, True, True, False, True, True, True⟩ :=
  fun h => (h trivial).2.2.2.1
```

</details>

### [浙江省铁路安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693)

索引公布日 2022-05-27，施行日 2022-07-01。

> 第十条　铁路公安机关负责维护车站和列车内的治安秩序，并与地方公安机关共同负责维护铁路沿线的治安秩序。

[第 10 条 · 治安秩序维护的责任划分 · 查看 Lean 形式化](浙江省铁路安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治安秩序维护的责任划分。车站及列车内由铁路公安机关负责，铁路沿线由铁路公安机关和地方公安机关共同负责 -/
inductive RailwayLocation where
  | station | train | alongLine
  deriving DecidableEq

def railwayPoliceMaintain : RailwayLocation → Bool
  | .station | .train | .alongLine => true

def localPoliceShareMaintenance : RailwayLocation → Bool
  | .station | .train => false
  | .alongLine => true

theorem localPoliceShareAlongLine (place : RailwayLocation) :
    railwayPoliceMaintain place = true ∧
      (localPoliceShareMaintenance place = true ↔ place = .alongLine) := by
  cases place <;> decide

example : railwayPoliceMaintain .train = true := by decide
example : localPoliceShareMaintenance .station = false := by decide
example : localPoliceShareMaintenance .alongLine = true := by decide
```

</details>

> 第三十一条　设计开行时速一百二十公里以上列车的铁路，应当实行全封闭管理；设计开行时速一百二十公里以下列车的铁路重要区段、事故高发区段，应当实行封闭管理。

[第 31 条 · 按设计开行时速及区段类型的封闭管理要求 · 查看 Lean 形式化](浙江省铁路安全管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按设计开行时速及区段类型的封闭管理要求。时速一百二十公里以上触发全封闭管理；时速一百二十公里以下的重要区段或事故高发区段触发封闭管理，两个门槛均按字面含本数 -/
def fullClosure (speedKph : Nat) : Bool :=
  decide (120 ≤ speedKph)

def sectionClosure (speedKph : Nat) (important accidentProne : Bool) : Bool :=
  decide (speedKph ≤ 120) && (important || accidentProne)

theorem closureAtBoundary (important accidentProne : Bool) :
    fullClosure 120 = true ∧
      sectionClosure 120 important accidentProne = (important || accidentProne) := by
  cases important <;> cases accidentProne <;> decide

example : fullClosure 119 = false := by decide
example : sectionClosure 119 false true = true := by decide
example : sectionClosure 121 true true = false := by decide
```

</details>

### [浙江省防汛防台抗旱条例](https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d)

索引公布日 2021-05-28，施行日 2021-07-01。

> 第九条　村（居）民委员会协助当地人民政府做好下列防汛防台抗旱工作：
> （一）开展防汛防台抗旱知识宣传和应急演练；
> （二）传达预报、预警、转移、避灾等信息；
> （三）按照规定储备防汛防台抗旱应急物资；
> （四）组织群众自救互救；
> （五）协助统计灾情、发放救灾物资；
> （六）法律、法规和规章规定的其他职责。

[第 9 条 · 第三项和第五项 · 查看 Lean 形式化](浙江省防汛防台抗旱条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项和第五项。村居民委员会协助当地政府的工作包括按规定储备应急物资以及协助统计灾情和发放救灾物资。 -/
def completesSelectedAssistance (stockedAsRequired tallied distributed : Bool) : Bool :=
  stockedAsRequired && tallied && distributed

theorem suppliesAloneDoNotCompleteAssistance (distributed : Bool) :
    completesSelectedAssistance true false distributed = false := by
  rfl

example : completesSelectedAssistance true true true = true := by decide
example : completesSelectedAssistance true true false = false := by decide
```

</details>

> 第四十二条　应急响应期间，执行防汛防台抗旱抢险救援紧急任务的车辆实行优先通行，并按照国家有关规定免交车辆通行费用。具体办法由省应急管理部门会同省公安、交通运输等主管部门制定，经省人民政府批准后实施。

[第 42 条 · 第一款 · 查看 Lean 形式化](浙江省防汛防台抗旱条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。应急响应期间执行防汛防台抗旱抢险救援紧急任务的车辆优先通行，免交通行费用还须符合国家有关规定。 -/
def vehicleBenefits (responding urgentRescue meetsNationalWaiverRules : Bool) : Bool × Bool :=
  let priority := responding && urgentRescue
  (priority, priority && meetsNationalWaiverRules)

theorem priorityDoesNotDependOnFeeWaiver :
    vehicleBenefits true true false = (true, false) := by
  rfl

example : vehicleBenefits true true true = (true, true) := by decide
example : vehicleBenefits false true true = (false, false) := by decide
```

</details>

### [浙江省防震减灾条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8)

索引公布日 2021-03-26，施行日 2021-03-26。

> 第十五条　下列区域所在的市、县人民政府应当安排必要的经费和技术力量，组织制定地震小区划图：
> （一）地震重点监视防御区内的城市、镇规划区；
> （二）位于地震活动断层等复杂地质条件区域内的城市、镇规划区；
> （三）需要开发利用但现有地震资料无法确定抗震设防要求的海岛、海域等区域。

[第 15 条 · 市、县政府组织制定地震小区划图的适用区域 · 查看 Lean 形式化](浙江省防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县政府组织制定地震小区划图的适用区域。前两项要求属于城市、镇规划区，第三项同时要求开发利用需求及地震资料不足 -/
def requiresMicrozonation (urbanOrTownPlan priorityZone complexGeology
    islandSeaOrSimilar developmentNeeded insufficientData : Bool) : Bool :=
  (urbanOrTownPlan && (priorityZone || complexGeology)) ||
    (islandSeaOrSimilar && developmentNeeded && insufficientData)

theorem developmentAreaRequiresMicrozonation (priorityZone complexGeology : Bool) :
    requiresMicrozonation false priorityZone complexGeology true true true = true := by
  rfl

example : requiresMicrozonation true false true false false false = true := by decide
example : requiresMicrozonation false true true true true false = false := by decide
```

</details>

> 第十八条　不需要进行地震安全性评价的建设工程，按照地震动参数区划图或者地震小区划图确定抗震设防要求。其中，学校、幼儿园、养老院、医院、机场、车站、体育场馆、大型商场、大型娱乐场所等人员密集场所的建设工程，应当按照国家有关规定，在当地建筑抗震设防要求的基础上提高一档进行抗震设防。

[第 18 条 · 无需地震安全性评价的人员密集场所工程 · 查看 Lean 形式化](浙江省防震减灾条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无需地震安全性评价的人员密集场所工程。在按区划图确定的当地抗震设防要求上提高一档 -/
def mappedSeismicTier (requiresSafetyEvaluation crowdedVenue : Bool)
    (localTier : Nat) : Option Nat :=
  if requiresSafetyEvaluation then none
  else if crowdedVenue then some (localTier + 1)
  else some localTier

theorem crowdedProjectRaisesTier (localTier : Nat) :
    mappedSeismicTier false true localTier = some (localTier + 1) := by
  rfl

example : mappedSeismicTier false true 6 = some 7 := by decide
example : mappedSeismicTier false false 6 = some 6 := by decide
example : mappedSeismicTier true true 6 = none := by decide
```

</details>

### [浙江省院前医疗急救条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd)

索引公布日 2025-09-26，施行日 2025-12-01。

> 第三十九条　对本省行政区域内需要实施院前医疗急救的患者，因其身份不明确或者无力支付急救费用的，可以按照相关规定由疾病应急救助基金支付相应费用。
> 鼓励红十字会和各类慈善组织等依法设立相关公益救助项目，对符合条件的患者进行救助。

[第 39 条 · 第一款的应急救助费用 · 查看 Lean 形式化](浙江省院前医疗急救条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的应急救助费用。本省行政区域内需要院前医疗急救的患者，身份不明确或者无力支付急救费用，并符合相关规定时，可由基金支付相应费用。 -/
def fundMayPay (inProvince needsPrehospitalCare identityUnknown unableToPay meetsRelatedRules : Bool) : Bool :=
  inProvince && needsPrehospitalCare && (identityUnknown || unableToPay) && meetsRelatedRules

theorem fundPaymentUnderOtherRequirements (identityUnknown unableToPay : Bool) :
    fundMayPay true true identityUnknown unableToPay true = (identityUnknown || unableToPay) := by
  cases identityUnknown <;> cases unableToPay <;> rfl

example : fundMayPay true true true false true = true := rfl
example : fundMayPay true true false true true = true := rfl
example : fundMayPay false true true true true = false := rfl
example : fundMayPay true true true true false = false := rfl
```

</details>

> 第四十条　县级以上人民政府及有关部门对在院前医疗急救工作中做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
> 社会公众实施紧急救护，符合见义勇为奖励条件的，按照有关规定给予表彰和奖励。

[第 40 条 · 表彰和奖励的两条路径 · 查看 Lean 形式化](浙江省院前医疗急救条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰和奖励的两条路径。突出贡献的单位或个人可按有关规定得到表彰和奖励。社会公众实施紧急救护并符合见义勇为奖励条件的，按有关规定给予表彰和奖励。 -/
def awardRequired (outstandingContribution publicEmergencyRescue qualifiesForBraveryAward
    meetsRelatedRules : Bool) : Bool :=
  (outstandingContribution || (publicEmergencyRescue && qualifiesForBraveryAward)) &&
    meetsRelatedRules

theorem publicRescueAwardRequiresBothConditions (publicEmergencyRescue qualifiesForBraveryAward : Bool) :
    awardRequired false publicEmergencyRescue qualifiesForBraveryAward true =
      (publicEmergencyRescue && qualifiesForBraveryAward) := by
  cases publicEmergencyRescue <;> cases qualifiesForBraveryAward <;> rfl

example : awardRequired true false false true = true := rfl
example : awardRequired false true true true = true := rfl
example : awardRequired false true false true = false := rfl
```

</details>

### [浙江省集体合同条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948)

索引公布日 2010-11-25。

> 第五条　依法签订的集体合同对用人单位和全体劳动者具有约束力。
> 用人单位与劳动者订立的劳动合同中的劳动条件和劳动报酬等标准，不得低于集体合同的规定。
> 劳动者一方与用人单位订立的集体合同中约定的劳动条件等标准不得低于国家和当地人民政府规定的最低标准，劳动报酬标准应当高于当地人民政府规定的最低标准。

[第 5 条 · 第三款的最低标准 · 查看 Lean 形式化](浙江省集体合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的最低标准。集体合同劳动条件须同时达到国家和当地最低标准，报酬须严格高于当地最低标准 -/
def collectiveStandardsMeetFloors (conditions nationalFloor localFloor wages localWageFloor : Nat) : Prop :=
  nationalFloor ≤ conditions ∧ localFloor ≤ conditions ∧ localWageFloor < wages

theorem collectiveStandardsRejectWageAtFloor (conditions nationalFloor localFloor floor : Nat) :
    ¬ collectiveStandardsMeetFloors conditions nationalFloor localFloor floor floor :=
  fun h => Nat.lt_irrefl floor h.2.2

example : collectiveStandardsMeetFloors 10 8 10 16 15 := by
  unfold collectiveStandardsMeetFloors
  decide

example : ¬ collectiveStandardsMeetFloors 10 11 10 16 15 := by
  unfold collectiveStandardsMeetFloors
  decide
```

</details>

> 第三十条　集体合同期限为一至三年。期满或者双方约定的终止条件出现，即行终止。
> 工资专项集体合同期限一般为一年，但工资集体协商的时间周期和次数可以根据用人单位和劳动者一方的实际情况确定。
> 集体合同期满前九十日内，任何一方均可向对方提出重新签订或者续订的要求。

[第 30 条 · 第三款的续订请求时间窗 · 查看 Lean 形式化](浙江省集体合同条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的续订请求时间窗。以正整数表示距期满的日数，重新签订或续订请求须在期满前九十日内 -/
def inRenewalRequestWindow (daysUntilExpiry : Nat) : Prop :=
  0 < daysUntilExpiry ∧ daysUntilExpiry ≤ 90

theorem renewalWindowBoundary :
    inRenewalRequestWindow 90 ∧ ¬ inRenewalRequestWindow 91 := by
  unfold inRenewalRequestWindow
  decide

example : inRenewalRequestWindow 1 := by
  unfold inRenewalRequestWindow
  decide

example : ¬ inRenewalRequestWindow 0 := by
  unfold inRenewalRequestWindow
  decide
```

</details>

### [浙江省非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e)

索引公布日 2007-05-25。

> 第十八条　符合下列条件的公民，可以申请或者被推荐为非物质文化遗产代表性传承人：
> （一）掌握某项非物质文化遗产的表演艺术、传统工艺、制作技艺等表现形态；
> （二）在一定区域内被公认具有代表性或者较大影响；
> （三）积极开展传承活动，培养后继人才。

[第 18 条 · 公民申请或被推荐 · 查看 Lean 形式化](浙江省非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民申请或被推荐。须掌握相关表现形态，在一定区域被公认有代表性或较大影响，并积极传承和培养后继人才。 -/
def citizenInheritorEligible (mastersForm recognizedRepresentative recognizedInfluential
    transmits trainsSuccessors : Bool) : Bool :=
  mastersForm && (recognizedRepresentative || recognizedInfluential) &&
    transmits && trainsSuccessors

theorem citizen_ineligible_without_successors
    (mastery representative influence transmission : Bool) :
    citizenInheritorEligible mastery representative influence transmission false = false := by
  simp [citizenInheritorEligible]

example : citizenInheritorEligible true false true true true = true := by decide
example : citizenInheritorEligible true true true true false = false := by decide
```

</details>

> 第二十九条　传统民间艺术特色鲜明，并具有广泛群众基础的区域，可以命名为民间文化艺术之乡。
> 民间文化艺术之乡由省人民政府文化行政部门命名。

[第 29 条 · 民间文化艺术之乡命名 · 查看 Lean 形式化](浙江省非物质文化遗产保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民间文化艺术之乡命名。传统民间艺术特色鲜明且群众基础广泛的区域，可以由省人民政府文化行政部门命名。 -/
inductive FolkArtNamingAuthority where
  | provincialCultureDepartment
  | other

def folkArtTownNamingPermitted (authority : FolkArtNamingAuthority)
    (distinctiveArt broadPublicBase : Bool) : Bool :=
  match authority with
  | .provincialCultureDepartment => distinctiveArt && broadPublicBase
  | .other => false

theorem other_authority_cannot_name (distinctiveArt broadPublicBase : Bool) :
    folkArtTownNamingPermitted .other distinctiveArt broadPublicBase = false := by
  rfl

example : folkArtTownNamingPermitted .provincialCultureDepartment true true = true := by decide
example : folkArtTownNamingPermitted .provincialCultureDepartment true false = false := by decide
```

</details>

### [浙江省预算审查监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821)

索引公布日 2016-12-01。

> 第十三条　预算草案初步方案应当重点说明下列内容：预算的编制原则、政策要求、收入来源和支出依据；重点支出、政府债务、对下级转移支付安排情况；重大专项资金和政府重大投资项目资金使用的绩效目标和实现措施。

[第 13 条 · 重大专项资金和政府重大投资项目资金的绩效说明 · 查看 Lean 形式化](浙江省预算审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大专项资金和政府重大投资项目资金的绩效说明。预算草案初步方案应当说明这两类资金使用的绩效目标和实现措施 -/
structure PerformanceDisclosure where
  objective : Bool
  measures : Bool

def performanceDisclosureComplete
    (specialFunds investmentFunds : PerformanceDisclosure) : Bool :=
  specialFunds.objective && specialFunds.measures &&
    investmentFunds.objective && investmentFunds.measures

theorem investmentMeasuresRequired (specialFunds investmentFunds : PerformanceDisclosure)
    (complete : performanceDisclosureComplete specialFunds investmentFunds = true) :
    investmentFunds.measures = true := by
  exact (Bool.and_eq_true_iff.mp complete).2

example : performanceDisclosureComplete ⟨true, true⟩ ⟨true, true⟩ = true := by decide
example : performanceDisclosureComplete ⟨true, true⟩ ⟨true, false⟩ = false := by decide
```

</details>

> 第三十三条　决算草案应当与预算相对应，按照本级人民代表大会批准的预算所列科目编制，并按照预算数、调整预算数以及决算数分别列出。

[第 33 条 · 决算草案编制及三类金额的列示 · 查看 Lean 形式化](浙江省预算审查监督条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 决算草案编制及三类金额的列示。决算草案应与预算对应，按本级人大批准的预算科目编制，并分别列出预算数、调整预算数和决算数 -/
structure FinalAccountsDraft where
  correspondsToBudget : Bool
  usesApprovedBudgetItems : Bool
  budgetListedSeparately : Bool
  adjustedBudgetListedSeparately : Bool
  finalAccountsListedSeparately : Bool

def finalAccountsDraftComplete (draft : FinalAccountsDraft) : Bool :=
  draft.correspondsToBudget && draft.usesApprovedBudgetItems &&
    draft.budgetListedSeparately && draft.adjustedBudgetListedSeparately &&
    draft.finalAccountsListedSeparately

theorem adjustedBudgetMissingFails (draft : FinalAccountsDraft)
    (missing : draft.adjustedBudgetListedSeparately = false) :
    finalAccountsDraftComplete draft = false := by
  simp [finalAccountsDraftComplete, missing]

example : finalAccountsDraftComplete ⟨true, true, true, true, true⟩ = true := by decide
example : finalAccountsDraftComplete ⟨true, true, true, false, true⟩ = false := by decide
```

</details>

### [浙江省预防和制止家庭暴力条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519)

索引公布日 2010-09-30。

> 第十八条　家庭暴力受害人因客观原因不能或者不便向人民法院起诉的，妇女联合会、工会、共青团、残疾人联合会及老年人组织等应当为其向人民法院起诉提供支持和帮助。

[第 18 条 · 起诉支持义务的触发条件 · 查看 Lean 形式化](浙江省预防和制止家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 起诉支持义务的触发条件。家庭暴力受害人因客观原因不能或者不便起诉时，有关组织应当提供起诉支持和帮助 -/
def litigationSupport (victim objective unable inconvenient : Bool) : Bool :=
  victim && objective && (unable || inconvenient)

theorem litigationSupport_iff (victim objective unable inconvenient : Bool) :
    litigationSupport victim objective unable inconvenient = true ↔
      victim = true ∧ objective = true ∧ (unable = true ∨ inconvenient = true) := by
  simp [litigationSupport, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : litigationSupport true true false true = true := by decide
example : litigationSupport true false true true = false := by decide
```

</details>

> 第二十一条　中小学校、幼儿园和其他教育机构，应当为遭受家庭暴力的未成年人提供保护和帮助；必要时，将有关情况及时告知相关单位、组织或者向公安机关报案。

[第 21 条 · 教育机构对未成年受害人的保护帮助和必要时的告知或报案 · 查看 Lean 形式化](浙江省预防和制止家庭暴力条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育机构对未成年受害人的保护帮助和必要时的告知或报案。教育机构对未成年受害人负有保护和帮助义务，必要时及时告知相关单位、组织或者向公安机关报案 -/
def educationalProtection (institution minor victim : Bool) : Bool :=
  institution && minor && victim

def educationalNotice (institution minor victim necessary : Bool) : Bool :=
  educationalProtection institution minor victim && necessary

theorem noticeImpliesEducationalProtection (institution minor victim necessary : Bool)
    (notice : educationalNotice institution minor victim necessary = true) :
    educationalProtection institution minor victim = true := by
  simp only [educationalNotice, Bool.and_eq_true] at notice
  exact notice.1

example : educationalNotice true true true true = true := by decide
example : educationalProtection true true true = true ∧
    educationalNotice true true true false = false := by decide
```

</details>

### [浙江省风景名胜区条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c)

索引公布日 2014-11-28。

> 第四十六条　风景名胜区内的景物除按照规定禁止摄影、摄像的以外，应当允许游客摄影、摄像；任何单位和个人不得在景物周围圈占摄影、摄像位置，不得向自行摄影、摄像的游客收取费用。

[第 46 条 · 景物周围摄影摄像 · 查看 Lean 形式化](浙江省风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景物周围摄影摄像。没有依规定禁止摄影摄像时应允许游客拍摄，且圈占拍摄位置及向自行拍摄游客收费不因禁拍规定而获准 -/
def photographyRuleSatisfied (designatedBan allowsCapture occupiesSpot chargesSelfCapture : Bool) : Bool :=
  (designatedBan || allowsCapture) && !occupiesSpot && !chargesSelfCapture

theorem designatedBanDoesNotPermitBlockingOrCharging (allowsCapture occupiesSpot chargesSelfCapture : Bool)
    (h : photographyRuleSatisfied true allowsCapture occupiesSpot chargesSelfCapture = true) :
    occupiesSpot = false ∧ chargesSelfCapture = false := by
  cases occupiesSpot <;> cases chargesSelfCapture <;> simp_all [photographyRuleSatisfied]

example : photographyRuleSatisfied false true false false = true := by decide
example : photographyRuleSatisfied true false false true = false := by decide
example : photographyRuleSatisfied false false false false = false := by decide
```

</details>

> 第五十八条　本条例所称的重大建设项目，是指下列建设项目：
> （一）国务院及其有关部门和省有关部门批准、核准的建设项目；
> （二）索道、缆车；
> （三）核心景区内用地面积或者建筑面积一千平方米以上的建设项目；
> （四）风景名胜区详细规划编制范围内用地面积或者建筑面积三千平方米以上的建设项目；
> （五）国家和省人民政府规定的或者风景名胜区总体规划确定的其他重大建设项目。

[第 58 条 · 重大建设项目认定 · 查看 Lean 形式化](浙江省风景名胜区条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大建设项目认定。按条文列出的批准核准、索道缆车、核心景区面积、详细规划面积和其他规定或确定的情形认定 -/
def isMajorScenicProject (approved cableTransport coreArea detailedPlanArea otherDesignated : Bool)
    (landArea buildingArea : Nat) : Bool :=
  approved || cableTransport ||
    (coreArea && (decide (1000 ≤ landArea) || decide (1000 ≤ buildingArea))) ||
    (detailedPlanArea && (decide (3000 ≤ landArea) || decide (3000 ≤ buildingArea))) ||
    otherDesignated

theorem coreAreaThresholdSuffices (approved cableTransport detailedPlanArea otherDesignated : Bool)
    (landArea buildingArea : Nat) (h : 1000 ≤ landArea ∨ 1000 ≤ buildingArea) :
    isMajorScenicProject approved cableTransport true detailedPlanArea otherDesignated landArea buildingArea = true := by
  rcases h with land | building
  · simp [isMajorScenicProject, land]
  · simp [isMajorScenicProject, building]

example : isMajorScenicProject false false true false false 999 1000 = true := by decide
example : isMajorScenicProject false false false true false 2999 2999 = false := by decide
```

</details>

### [浙江省食品安全数字化追溯规定](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21)

索引公布日 2023-09-28，施行日 2024-01-01。

> 第十五条　食品和食用农产品零售经营者、餐饮服务提供者应当在追溯食品、追溯食用农产品进货后二十四小时内，通过省食品安全追溯系统接收确认供货者推送的追溯信息。

[第 15 条 · 进货后二十四小时内接收确认 · 查看 Lean 形式化](浙江省食品安全数字化追溯规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进货后二十四小时内接收确认。食品和食用农产品零售经营者、餐饮服务提供者进货属于追溯范围的食品或食用农产品后，应在二十四小时内通过省系统接收确认供货者推送的信息。按进货后经过的秒数建模。 -/
def receiptConfirmationCompliant
    (coveredOperator traceablePurchase receivedAndConfirmed throughProvincialSystem : Bool)
    (secondsSinceReceipt : Nat) : Bool :=
  !(coveredOperator && traceablePurchase) ||
    (receivedAndConfirmed && throughProvincialSystem && decide (secondsSinceReceipt ≤ 24 * 60 * 60))

theorem offSystemConfirmationCannotFulfillDuty (secondsSinceReceipt : Nat) :
    receiptConfirmationCompliant true true true false secondsSinceReceipt = false := by
  simp [receiptConfirmationCompliant]

example : receiptConfirmationCompliant true true true true 86400 = true := by decide
example : receiptConfirmationCompliant true true true true 86401 = false := by decide
example : receiptConfirmationCompliant true true false true 86400 = false := by decide
```

</details>

> 第二十八条　本规定所称特大型餐饮服务经营者，是指加工经营场所使用面积超过三千平方米的餐饮服务经营者；大型餐饮服务经营者，是指加工经营场所使用面积在三千平方米以下超过五百平方米的餐饮服务经营者。
> 本规定所称集体用餐配送单位，是指主要服务于集体用餐单位，根据其订购要求，集中加工、分送食品但不提供就餐场所的餐饮服务提供者。

[第 28 条 · 第一款餐饮服务经营者的面积分类 · 查看 Lean 形式化](浙江省食品安全数字化追溯规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款餐饮服务经营者的面积分类。餐饮服务经营者的加工经营场所面积超过三千平方米为特大型，超过五百平方米且不超过三千平方米为大型。面积以平方米计，可以用分子和正分母表示非整数面积。 -/
inductive CateringSize where
  | large
  | extraLarge
  | belowLargeThreshold
  deriving DecidableEq

def cateringSize (squareMetresNumerator : Nat) (squareMetresDenominator : Nat)
    (_positiveDenominator : 0 < squareMetresDenominator) : CateringSize :=
  if 3000 * squareMetresDenominator < squareMetresNumerator then .extraLarge
  else if 500 * squareMetresDenominator < squareMetresNumerator then .large
  else .belowLargeThreshold

theorem threeThousandSquareMetresIsLarge (denominator : Nat)
    (positive : 0 < denominator) :
    cateringSize (3000 * denominator) denominator positive = .large := by
  have overFiveHundred : 500 * denominator < 3000 * denominator :=
    Nat.mul_lt_mul_of_pos_right (by decide) positive
  simp [cateringSize, overFiveHundred]

example : cateringSize 500 1 (by decide) = .belowLargeThreshold := by decide
example : cateringSize 1001 2 (by decide) = .large := by decide
example : cateringSize 6001 2 (by decide) = .extraLarge := by decide
```

</details>

### [浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690)

索引公布日 2021-07-30，施行日 2021-07-30。

> 第八条　食品安全监督管理部门对食品小作坊、小餐饮店、小食杂店和食品摊贩进行登记，对食品小作坊、小餐饮店、小食杂店发放登记证，对食品摊贩发放登记卡。实施登记，发放登记证、登记卡，不得收取费用。

[第 8 条 · 分类登记和登记收费 · 查看 Lean 形式化](浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类登记和登记收费。主管部门对小作坊、小餐饮店和小食杂店发登记证，对食品摊贩发登记卡，登记和发放均不收费 -/
inductive FoodOperator where
  | workshop | restaurant | grocery | vendor
  deriving DecidableEq

inductive RegistrationDocument where
  | certificate | card
  deriving DecidableEq

def registrationFor (operator : FoodOperator) : RegistrationDocument × Nat :=
  match operator with
  | .workshop | .restaurant | .grocery => (.certificate, 0)
  | .vendor => (.card, 0)

theorem vendorRegistrationIsFree :
    registrationFor .vendor = (.card, 0) := rfl

example : registrationFor .workshop = (.certificate, 0) := rfl
example : registrationFor .vendor ≠ (.certificate, 0) := by decide
example : registrationFor .restaurant ≠ (.certificate, 1) := by decide
```

</details>

> 第二十六条　对就餐人数在五十人以下的单位食堂的食品安全管理，适用有关小餐饮店的规定，依法需要取得食品经营许可证的学校、托幼机构、养老机构的食堂除外。

[第 26 条 · 单位食堂适用小餐饮店规定 · 查看 Lean 形式化](浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位食堂适用小餐饮店规定。就餐人数在五十人以下的单位食堂适用小餐饮店规定，但依法需要取得食品经营许可证的学校、托幼机构、养老机构食堂除外 -/
inductive CanteenInstitution where
  | school | childcare | eldercare | other
  deriving DecidableEq

def appliesSmallRestaurantRules (diners : Nat) (institution : CanteenInstitution)
    (licenseRequired : Bool) : Bool :=
  decide (diners ≤ 50) &&
    !(licenseRequired && decide (institution ≠ .other))

theorem licensedCanteenAtThreshold (institution : CanteenInstitution) :
    appliesSmallRestaurantRules 50 institution true = true ↔ institution = .other := by
  cases institution <;> decide

example : appliesSmallRestaurantRules 50 .school false = true := rfl
example : appliesSmallRestaurantRules 50 .childcare true = false := rfl
example : appliesSmallRestaurantRules 51 .other false = false := rfl
```

</details>

### [浙江省饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十一条　设区的市、县（市）的饮用水水源地，由设区的市、县（市）水行政主管部门会同发展改革、生态环境、自然资源、住房城乡建设、疾病预防控制、交通运输等部门进行科学论证，提出意见，经本级人民政府同意后报省水行政主管部门确定；跨行政区域的，由相关人民政府协商后提出意见，报省水行政主管部门确定；协商不成的，由省水行政主管部门会同同级发展改革、生态环境、自然资源、住房城乡建设、疾病预防控制、交通运输等部门提出意见，报省人民政府批准。

[第 11 条 · 全条的意见报送及决定机关 · 查看 Lean 形式化](浙江省饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条的意见报送及决定机关。区分本行政区域、跨区域协商成功及协商不成三种路径 -/
inductive SourceConsultation where
  | withinJurisdiction
  | crossRegionAgreed
  | crossRegionUnresolved
  deriving DecidableEq

inductive SourceDecisionRoute where
  | localConsentThenProvincialWaterDetermination
  | agreedOpinionThenProvincialWaterDetermination
  | jointProvincialOpinionThenGovernmentApproval
  deriving DecidableEq

def sourceDecisionRoute : SourceConsultation → SourceDecisionRoute
  | .withinJurisdiction => .localConsentThenProvincialWaterDetermination
  | .crossRegionAgreed => .agreedOpinionThenProvincialWaterDetermination
  | .crossRegionUnresolved => .jointProvincialOpinionThenGovernmentApproval

theorem failedConsultationRequiresProvincialApproval (consultation : SourceConsultation) :
    sourceDecisionRoute consultation = .jointProvincialOpinionThenGovernmentApproval ↔
      consultation = .crossRegionUnresolved := by
  cases consultation <;> simp [sourceDecisionRoute]

example : sourceDecisionRoute .crossRegionAgreed =
    .agreedOpinionThenProvincialWaterDetermination := rfl
example : sourceDecisionRoute .withinJurisdiction ≠
    .jointProvincialOpinionThenGovernmentApproval := by decide
```

</details>

> 第十四条　开采地下水作为饮用水水源的，应当遵守国家和省有关地下水保护和开采的规定，防止水体污染、水源枯竭和地面沉降、地面塌陷等地质灾害的发生。除发生特别严重干旱或者供水安全事故需要应急用水外，禁止开采深层承压地下水。

[第 14 条 · 深层承压地下水开采的禁止及例外 · 查看 Lean 形式化](浙江省饮用水水源保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 深层承压地下水开采的禁止及例外。禁令例外需同时具有应急用水需求和特别严重干旱或供水安全事故之一 -/
def deepConfinedExtractionProhibited
    (exceptionalDrought supplySafetyIncident emergencyWaterNeeded : Bool) : Bool :=
  !((exceptionalDrought || supplySafetyIncident) && emergencyWaterNeeded)

theorem emergencyNeedAloneDoesNotLiftBan (emergencyWaterNeeded : Bool) :
    deepConfinedExtractionProhibited false false emergencyWaterNeeded = true := by
  cases emergencyWaterNeeded <;> rfl

example : deepConfinedExtractionProhibited true false false = true := rfl
example : deepConfinedExtractionProhibited false true true = false := rfl
```

</details>

### [浙江省高新技术促进条例](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4)

索引公布日 2021-09-30，施行日 2021-09-30。

> 第三条　本条例所称的高新技术，是指科技含量高，应用性强，具有创新性、先导性等特征，能促进现有产业改造提升或者转化为新兴产业的技术。
> 本条例所称的高新技术企业，是指按照国家规定认定并取得高新技术企业证书的企业。
> 本条例所称的高新技术产业，是指具有知识密集、技术密集、高成长性等特征，能对国民经济和社会可持续发展产生重要作用的产业。

[第 3 条 · 第二款 · 查看 Lean 形式化](浙江省高新技术促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。依国家规定认定并取得高新技术企业证书的企业，属于条例所称高新技术企业。 -/
def HighTechEnterprise (recognizedUnderNationalRules holdsCertificate : Prop) : Prop :=
  recognizedUnderNationalRules ∧ holdsCertificate

theorem highTechEnterprise_iff (recognizedUnderNationalRules holdsCertificate : Prop) :
    HighTechEnterprise recognizedUnderNationalRules holdsCertificate ↔
      recognizedUnderNationalRules ∧ holdsCertificate :=
  Iff.rfl

example : HighTechEnterprise True True := ⟨trivial, trivial⟩

example : ¬ HighTechEnterprise True False := fun enterprise => enterprise.2
```

</details>

> 第十六条　在高新技术研究开发、成果转化和产业化发展中有突出贡献的高新技术企业人员，可以破格申报相应的专业技术职务资格的评审。

[第 16 条 · 全条 · 查看 Lean 形式化](浙江省高新技术促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。高新技术企业人员在所列高新技术活动中有突出贡献，可破格申报相应的专业技术职务资格评审。 -/
def MayApplyExceptionally
    (highTechEnterprisePersonnel outstandingContributionInListedActivities : Prop) : Prop :=
  highTechEnterprisePersonnel ∧ outstandingContributionInListedActivities

theorem mayApplyExceptionally_of_contribution
    {highTechEnterprisePersonnel outstandingContributionInListedActivities : Prop}
    (personnel : highTechEnterprisePersonnel)
    (contribution : outstandingContributionInListedActivities) :
    MayApplyExceptionally highTechEnterprisePersonnel outstandingContributionInListedActivities :=
  ⟨personnel, contribution⟩

example : MayApplyExceptionally True True :=
  mayApplyExceptionally_of_contribution trivial trivial

example : ¬ MayApplyExceptionally False True := fun eligibility => eligibility.1
```

</details>

### [浙江省高质量发展建设共同富裕示范区促进条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474)

索引公布日 2024-05-31，施行日 2024-07-01。

> 第三十九条　示范区建设应当健全为民办实事长效机制，按照城乡一体、全民覆盖、均衡发展、普惠共享的要求，增强公共服务均衡性和可及性，促进公共服务优质共享。

[第 39 条 · 为民办实事长效机制的公共服务要求 · 查看 Lean 形式化](浙江省高质量发展建设共同富裕示范区促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 为民办实事长效机制的公共服务要求。四项公共服务要求均须纳入机制 -/
def publicServiceRequirements (urbanRuralIntegration universalCoverage balancedDevelopment inclusiveSharing : Bool) : Bool :=
  urbanRuralIntegration && universalCoverage && balancedDevelopment && inclusiveSharing

theorem publicServiceIncludesSharing (a b c d : Bool)
    (h : publicServiceRequirements a b c d = true) : d = true := by
  cases d <;> simp [publicServiceRequirements] at h ⊢

example : publicServiceRequirements true true true true = true := by decide
example : publicServiceRequirements true true true false = false := by decide
```

</details>

> 第六十八条　示范区建设应当坚持全过程人民民主，健全吸纳民意、汇集民智工作机制，完善民主民意表达平台和载体，保障人民知情权、表达权、参与权、监督权。

[第 68 条 · 人民民主权利保障 · 查看 Lean 形式化](浙江省高质量发展建设共同富裕示范区促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民民主权利保障。四项权利均列入保障范围 -/
def democraticRightsProtected (informed expression participation oversight : Bool) : Bool :=
  informed && expression && participation && oversight

theorem democraticRightsIncludeOversight (a b c d : Bool)
    (h : democraticRightsProtected a b c d = true) : d = true := by
  cases d <;> simp [democraticRightsProtected] at h ⊢

example : democraticRightsProtected true true true true = true := by decide
example : democraticRightsProtected true false true true = false := by decide
```

</details>

### [温州市民间融资管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543)

索引公布日 2013-11-22。

> 第二十四条　具备相应风险识别和承担能力，且自有金融资产三十万元以上的自然人或者净资产一百万元以上的企业和其他组织，为定向债券融资和定向集合资金的合格投资者。

[第 24 条 · 定向债券融资和定向集合资金的合格投资者 · 查看 Lean 形式化](温州市民间融资管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定向债券融资和定向集合资金的合格投资者。风险识别和承担能力须同时具备，自然人的自有金融资产门槛为三十万元，企业及其他组织的净资产门槛为一百万元 -/
inductive Investor where
  | individual (ownedFinancialAssets : Nat)
  | enterpriseOrOtherOrganization (netAssets : Nat)

def qualifiedInvestor (riskRecognition riskBearing : Prop) (investor : Investor) : Prop :=
  riskRecognition ∧ riskBearing ∧
    match investor with
    | .individual assets => 300000 ≤ assets
    | .enterpriseOrOtherOrganization assets => 1000000 ≤ assets

theorem individual_at_threshold_requires_both_capabilities (recognition bearing : Prop) :
    qualifiedInvestor recognition bearing (.individual 300000) ↔ recognition ∧ bearing := by
  simp [qualifiedInvestor]

example : qualifiedInvestor True True (.enterpriseOrOtherOrganization 1000000) :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ qualifiedInvestor True True (.individual 299999) := by
  intro qualified
  exact (by decide : ¬ 300000 ≤ 299999) qualified.2.2
```

</details>

> 第四十二条　违反本条例第二十条、第二十二条规定，企业不符合规定要求进行定向债券融资或者定向集合资金募集的，由地方金融管理部门处所募集资金百分之一以上百分之五以下罚款，对已募集的资金，可以责令清退。

[第 42 条 · 企业违规募集的罚款幅度 · 查看 Lean 形式化](温州市民间融资管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业违规募集的罚款幅度。企业不符合第二十条、第二十二条规定要求进行相应募集的，罚款为所募集资金的百分之一以上、百分之五以下 -/
def fineWithinRange (raised fine : Nat) : Prop :=
  raised ≤ 100 * fine ∧ 100 * fine ≤ 5 * raised

theorem fine_bounds_for_one_hundred (fine : Nat) :
    fineWithinRange 100 fine ↔ 1 ≤ fine ∧ fine ≤ 5 := by
  unfold fineWithinRange
  omega

example : fineWithinRange 100 5 := by
  unfold fineWithinRange
  decide

example : ¬ fineWithinRange 100 6 := by
  unfold fineWithinRange
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [中国（浙江）自由贸易试验区条例](原文/中国（浙江）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050) | 72 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [7](中国（浙江）自由贸易试验区条例.lean#L11) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 10 条 · 分项义务](条文补录301.lean#L14) · [11](中国（浙江）自由贸易试验区条例.lean#L27) · [第 12 条 · 加强工作](条文补录1701.lean#L12) · [第 13 条 · 周期办理](条文补录1201.lean#L13) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 20 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 22 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 32 条 · 推进职责核对](条文补录2801.lean#L13) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 34 条 · 制定文件](条文补录1601.lean#L51) · [第 35 条 · 会同办理](条文补录1201.lean#L26) · [第 36 条 · 支持事项](条文补录1501.lean#L40) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 40 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 42 条 · 支持事项](条文补录1501.lean#L54) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 44 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L7) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 47 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 48 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 51 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L11) · [第 52 条 · 地方机构职责与政策事项的具体对应](条文补录43101.lean#L7) · [第 53 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 54 条 · 推动职责核对](条文补录2801.lean#L26) · [第 55 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 57 条 · 主体许可行为](条文补录901.lean#L25) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 60 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 61 条 · 支持事项](条文补录1501.lean#L68) · [第 62 条 · 阶段义务](条文补录501.lean#L15) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 64 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 65 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 66 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 68 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 69 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 70 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 71 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 72 条 · 何时开始施行](条文补录001.lean#L14) |
| [义乌国际贸易综合改革试验区条例](原文/义乌国际贸易综合改革试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L26) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 5 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L24) · [第 6 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 7 条 · 依规办理核对](条文补录3801.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 11 条 · 区域协作及地方政策中明确对应的对象与事项](条文补录38101.lean#L41) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 19 条 · 可选办理方式](条文补录3101.lean#L12) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 21 条 · 支持事项](条文补录1501.lean#L82) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 23 条 · 主体许可行为](条文补录901.lean#L38) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L12) · [25](义乌国际贸易综合改革试验区条例.lean#L11) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 27 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 29 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 30 条 · 鼓励事项](条文补录1501.lean#L96) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 35 条 · 健全或完善事项](条文补录1601.lean#L142) · [36](义乌国际贸易综合改革试验区条例.lean#L31) · [第 37 条 · 何时开始施行](条文补录001.lean#L27) |
| [浙江省“千万工程”条例](原文/浙江省“千万工程”条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L37) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 4 条 · 义务](行为规范002.lean#L229) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 6 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [8](浙江省“千万工程”条例.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L233) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 义务](行为规范002.lean#L237) · [第 12 条 · 比例下限](条文补录101.lean#L13) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [14](浙江省“千万工程”条例.lean#L31) · [第 15 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 17 条 · 办理依据核对](条文补录3801.lean#L26) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 20 条 · 义务](行为规范002.lean#L241) · [第 21 条 · 义务](行为规范002.lean#L245) · [第 22 条 · 鼓励事项](条文补录1501.lean#L110) · [第 23 条 · 义务](行为规范002.lean#L249) · [第 24 条 · 义务](行为规范002.lean#L253) · [第 25 条 · 义务](行为规范002.lean#L257) · [第 26 条 · 义务](行为规范002.lean#L261) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 28 条 · 义务](行为规范002.lean#L265) · [第 29 条 · 义务](行为规范002.lean#L269) · [第 30 条 · 义务](行为规范002.lean#L273) · [第 31 条 · 数量下限](条文补录101.lean#L32) · [第 32 条 · 义务](行为规范002.lean#L277) · [第 33 条 · 各级职责](条文补录701.lean#L14) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 35 条 · 鼓励事项](条文补录1501.lean#L124) · [第 36 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 39 条 · 各级职责](条文补录701.lean#L27) · [第 40 条 · 并列两项任务](条文补录1101.lean#L13) · [第 41 条 · 义务](行为规范002.lean#L281) · [第 42 条 · 并列三项任务](条文补录1101.lean#L26) · [第 43 条 · 县级以上职责](条文补录701.lean#L40) · [第 44 条 · 义务](行为规范002.lean#L285) · [第 45 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 46 条 · 义务](行为规范002.lean#L289) · [第 47 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 48 条 · 义务](行为规范002.lean#L293) · [第 49 条 · 鼓励事项](条文补录1501.lean#L138) · [第 50 条 · 义务](行为规范002.lean#L297) · [第 51 条 · 义务](行为规范002.lean#L301) · [第 52 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 53 条 · 并列两项任务](条文补录1101.lean#L39) · [第 54 条 · 并列两项任务](条文补录1101.lean#L52) · [第 55 条 · 义务](行为规范002.lean#L305) · [第 56 条 · 义务](行为规范002.lean#L309) · [第 57 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 58 条 · 何时开始施行](条文补录001.lean#L40) |
| [浙江省专利条例](原文/浙江省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 5 条 · 义务](行为规范002.lean#L316) · [第 6 条 · 义务](行为规范002.lean#L320) · [第 7 条 · 义务](行为规范002.lean#L324) · [第 8 条 · 义务](行为规范002.lean#L328) · [第 9 条 · 义务](行为规范002.lean#L332) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 13 条 · 义务](行为规范002.lean#L336) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 16 条 · 比例下限](条文补录101.lean#L44) · [第 17 条 · 可选办理方式](条文补录3101.lean#L40) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 19 条 · 当时授权分支核对](条文补录3701.lean#L26) · [第 20 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 21 条 · 两条可选路径核对](条文补录5301.lean#L11) · [22](浙江省专利条例.lean#L11) · [第 23 条 · 条件许可行为](条文补录901.lean#L51) · [第 24 条 · 分项义务](条文补录301.lean#L70) · [第 25 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 数量上限](条文补录101.lean#L59) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 30 条 · 义务](行为规范002.lean#L340) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 32 条 · 条件许可行为](条文补录901.lean#L64) · [第 33 条 · 分句条件义务](条文补录601.lean#L40) · [第 34 条 · 工作日数余量](条文补录001.lean#L53) · [第 35 条 · 分句条件禁止](条文补录601.lean#L53) · [第 36 条 · 义务](行为规范002.lean#L344) · [37](浙江省专利条例.lean#L31) · [第 38 条 · 义务](行为规范002.lean#L348) · [第 39 条 · 义务](行为规范002.lean#L352) · [第 40 条 · 义务](行为规范002.lean#L356) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 42 条 · 义务](行为规范002.lean#L360) · [第 43 条 · 义务](行为规范002.lean#L364) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L13) · [第 45 条 · 罚款上限](条文补录101.lean#L71) · [第 46 条 · 倍数罚款](条文补录101.lean#L83) · [第 47 条 · 罚款区间](条文补录001.lean#L68) · [第 48 条 · 倍数罚款](条文补录101.lean#L97) · [第 49 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 50 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 51 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 52 条 · 何时开始施行](条文补录14202.lean#L14) |
| [浙江省中医药条例](原文/浙江省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574) | 48 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L91) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 6 条 · 义务](行为规范002.lean#L371) · [第 7 条 · 义务](行为规范002.lean#L375) · [第 8 条 · 义务](行为规范002.lean#L379) · [9](浙江省中医药条例.lean#L11) · [第 10 条 · 义务](行为规范002.lean#L383) · [第 11 条 · 义务](行为规范002.lean#L387) · [第 12 条 · 可选行为记录](条文补录14810.lean#L12) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 14 条 · 义务](行为规范002.lean#L391) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 18 条 · 义务](行为规范002.lean#L395) · [第 19 条 · 义务](行为规范002.lean#L399) · [第 20 条 · 并列四项任务](条文补录1101.lean#L65) · [第 21 条 · 义务](行为规范002.lean#L403) · [第 22 条 · 浙江中药制剂管理的患者委托排除项](条文补录46101.lean#L7) · [第 23 条 · 标准规范核对](条文补录1401.lean#L13) · [第 24 条 · 义务](行为规范002.lean#L407) · [25](浙江省中医药条例.lean#L27) · [第 26 条 · 义务](行为规范002.lean#L411) · [第 27 条 · 义务](行为规范002.lean#L415) · [第 28 条 · 并列三项任务](条文补录1101.lean#L78) · [第 29 条 · 义务](行为规范002.lean#L419) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 31 条 · 义务](行为规范002.lean#L423) · [第 32 条 · 义务](行为规范002.lean#L427) · [第 33 条 · 县级以上职责](条文补录701.lean#L66) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 35 条 · 义务](行为规范002.lean#L431) · [第 36 条 · 义务](行为规范002.lean#L435) · [第 37 条 · 义务](行为规范002.lean#L439) · [第 38 条 · 义务](行为规范002.lean#L443) · [第 39 条 · 义务](行为规范002.lean#L447) · [第 40 条 · 义务](行为规范002.lean#L451) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 43 条 · 义务](行为规范002.lean#L455) · [第 44 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L26) · [第 46 条 · 罚款区间](数值规则.lean#L24) · [第 47 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 48 条 · 何时开始施行](条文补录14401.lean#L14) |
| [浙江省义务教育条例](原文/浙江省义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 义务](行为规范001.lean#L20) · [第 8 条 · 义务](行为规范001.lean#L24) · [第 9 条 · 年满周岁](条文补录101.lean#L111) · [第 10 条 · 两项禁止](条文补录601.lean#L66) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 14 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 16 条 · 义务](行为规范001.lean#L28) · [第 17 条 · 县级以上职责](条文补录701.lean#L105) · [第 18 条 · 义务](行为规范001.lean#L32) · [第 19 条 · 并列义务](条文补录401.lean#L28) · [第 20 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L9) · [第 21 条 · 义务](行为规范001.lean#L36) · [第 22 条 · 县级以上职责](条文补录701.lean#L118) · [第 23 条 · 义务](行为规范001.lean#L40) · [第 24 条 · 义务](行为规范001.lean#L44) · [第 25 条 · 义务](行为规范001.lean#L48) · [第 26 条 · 并列两项任务](条文补录1101.lean#L91) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 28 条 · 义务](行为规范001.lean#L52) · [第 29 条 · 义务](行为规范001.lean#L56) · [第 30 条 · 义务](行为规范001.lean#L60) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 32 条 · 分句条件义务](条文补录601.lean#L92) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 34 条 · 义务](行为规范001.lean#L64) · [第 35 条 · 义务](行为规范001.lean#L68) · [第 36 条 · 义务](行为规范001.lean#L72) · [第 37 条 · 义务](行为规范001.lean#L76) · [第 38 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L80) · [第 40 条 · 义务](行为规范001.lean#L84) · [第 41 条 · 义务](行为规范001.lean#L88) · [第 42 条 · 县级以上职责](条文补录701.lean#L131) · [第 43 条 · 两项禁止](条文补录601.lean#L105) · [第 44 条 · 义务](行为规范001.lean#L92) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L39) · [46](浙江省义务教育条例.lean#L11) · [47](浙江省义务教育条例.lean#L27) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 50 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 51 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 52 条 · 何时开始施行](条文补录14202.lean#L28) |
| [浙江省乌溪江环境保护若干规定](原文/浙江省乌溪江环境保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](浙江省乌溪江环境保护若干规定.lean#L11) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 主体许可行为](条文补录901.lean#L77) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L39) · [9](浙江省乌溪江环境保护若干规定.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L99) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 14 条 · 何时开始施行](条文补录14202.lean#L42) |
| [浙江省乡村振兴促进条例](原文/浙江省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 各级职责](条文补录701.lean#L144) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 7 条 · 义务](行为规范002.lean#L462) · [第 8 条 · 义务](行为规范002.lean#L466) · [第 9 条 · 义务](行为规范002.lean#L470) · [第 10 条 · 义务](行为规范002.lean#L474) · [第 11 条 · 义务](行为规范002.lean#L478) · [第 12 条 · 义务](行为规范002.lean#L482) · [第 13 条 · 义务](行为规范002.lean#L486) · [第 14 条 · 义务](行为规范002.lean#L490) · [第 15 条 · 义务](行为规范002.lean#L494) · [第 16 条 · 义务](行为规范002.lean#L498) · [第 17 条 · 义务](行为规范002.lean#L502) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 19 条 · 义务](行为规范002.lean#L506) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 21 条 · 义务](行为规范002.lean#L510) · [第 22 条 · 主体许可行为](条文补录901.lean#L90) · [第 23 条 · 义务](行为规范002.lean#L514) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 25 条 · 义务](行为规范002.lean#L518) · [第 26 条 · 并列两项任务](条文补录1101.lean#L104) · [第 27 条 · 会同办理](条文补录1201.lean#L52) · [第 28 条 · 义务](行为规范002.lean#L522) · [第 29 条 · 义务](行为规范002.lean#L526) · [第 30 条 · 义务](行为规范002.lean#L530) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 32 条 · 义务](行为规范002.lean#L534) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 34 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 36 条 · 义务](行为规范002.lean#L538) · [第 37 条 · 义务](行为规范002.lean#L542) · [第 38 条 · 义务](行为规范002.lean#L546) · [第 39 条 · 义务](行为规范002.lean#L550) · [第 40 条 · 义务](行为规范002.lean#L554) · [第 41 条 · 义务](行为规范002.lean#L558) · [第 42 条 · 义务](行为规范002.lean#L562) · [第 43 条 · 周期办理](条文补录1201.lean#L65) · [第 44 条 · 义务](行为规范002.lean#L566) · [第 45 条 · 义务](行为规范002.lean#L570) · [第 46 条 · 义务](行为规范002.lean#L574) · [第 47 条 · 义务](行为规范002.lean#L578) · [第 48 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 49 条 · 义务](行为规范002.lean#L582) · [第 50 条 · 义务](行为规范002.lean#L586) · [第 51 条 · 义务](行为规范002.lean#L590) · [第 52 条 · 比例下限](条文补录101.lean#L123) · [第 53 条 · 各级职责](条文补录701.lean#L157) · [第 54 条 · 职责分工事项](条文补录801.lean#L56) · [55](浙江省乡村振兴促进条例.lean#L11) · [56](浙江省乡村振兴促进条例.lean#L55) · [第 57 条 · 义务](行为规范002.lean#L594) · [第 58 条 · 任一情形](条文补录001.lean#L81) · [第 59 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 60 条 · 何时开始施行](条文补录001.lean#L98) |
| [浙江省乡镇人民代表大会工作条例](原文/浙江省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 3 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 4 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 5 条 · 并列三项任务](条文补录1101.lean#L117) · [第 6 条 · 每届会议任期起止核对](条文补录14205.lean#L10) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 数量上限](条文补录101.lean#L136) · [第 9 条 · 清单职权适用](条文补录2001.lean#L13) · [第 10 条 · 分项义务](条文补录301.lean#L139) · [11](浙江省乡镇人民代表大会工作条例.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L170) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 16 条 · 数量下限](条文补录101.lean#L148) · [第 17 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 18 条 · 制定文件](条文补录1601.lean#L168) · [第 19 条 · 组织职责核对](条文补录2801.lean#L65) · [20](浙江省乡镇人民代表大会工作条例.lean#L33) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 过半数](条文补录101.lean#L163) · [第 23 条 · 当场办理](条文补录1201.lean#L78) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 25 条 · 条件许可行为](条文补录901.lean#L103) · [第 26 条 · 逐年办理](条文补录1201.lean#L91) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 28 条 · 及时办理](条文补录1201.lean#L104) · [第 29 条 · 及时办理](条文补录1201.lean#L117) · [第 30 条 · 组织职责核对](条文补录2801.lean#L78) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 期限余量](数值规则.lean#L37) · [第 33 条 · 制定文件](条文补录1601.lean#L181) · [第 34 条 · 可选行为记录](条文补录9901.lean#L12) · [第 35 条 · 主体许可行为](条文补录901.lean#L116) · [第 36 条 · 周期办理](条文补录1201.lean#L130) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 40 条 · 义务](行为规范002.lean#L601) · [第 41 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 42 条 · 何时开始施行](条文补录14202.lean#L56) |
| [浙江省交通建设工程质量和安全生产管理条例](原文/浙江省交通建设工程质量和安全生产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e) | 41 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 义务](行为规范002.lean#L608) · [第 4 条 · 县级以上职责](条文补录701.lean#L170) · [第 5 条 · 义务](行为规范002.lean#L612) · [第 6 条 · 规定要求核对](条文补录1401.lean#L26) · [第 7 条 · 分句条件义务](条文补录601.lean#L118) · [第 8 条 · 条件许可行为](条文补录901.lean#L129) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 11 条 · 条件义务](条文补录401.lean#L41) · [第 12 条 · 义务](行为规范002.lean#L616) · [第 13 条 · 两项禁止](条文补录601.lean#L131) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 17 条 · 条件义务](条文补录401.lean#L54) · [第 18 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 19 条 · 分句条件义务](条文补录601.lean#L144) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [23](浙江省交通建设工程质量和安全生产管理条例.lean#L11) · [第 24 条 · 签署事项核对](条文补录3001.lean#L25) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 26 条 · 制定编制主体](条文补录2201.lean#L12) · [第 27 条 · 义务](行为规范002.lean#L620) · [第 28 条 · 主体权利行使](条文补录901.lean#L142) · [第 29 条 · 办事时间与组织方式的限定](条文补录36401.lean#L10) · [第 30 条 · 义务](行为规范002.lean#L624) · [第 31 条 · 分句条件义务](条文补录601.lean#L157) · [第 32 条 · 责任转致核对](条文补录3301.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L111) · [第 34 条 · 罚款区间](数值规则.lean#L51) · [第 35 条 · 罚款区间](条文补录001.lean#L135) · [36](浙江省交通建设工程质量和安全生产管理条例.lean#L31) · [第 37 条 · 任一情形](条文补录001.lean#L153) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 40 条 · 制定编制主体](条文补录2201.lean#L25) · [第 41 条 · 何时开始施行](条文补录14202.lean#L70) |
| [浙江省产品质量监督条例](原文/浙江省产品质量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 县级以上职责](条文补录701.lean#L183) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 7 条 · 明示途径核对](条文补录2701.lean#L12) · [第 8 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 9 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 10 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 12 条 · 未办手续禁止分支](条文补录3501.lean#L27) · [第 13 条 · 条件禁止](条文补录401.lean#L67) · [14](浙江省产品质量监督条例.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L170) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 21 条 · 期限余量](数值规则.lean#L64) · [第 22 条 · 数量上限](条文补录101.lean#L177) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 24 条 · 条件义务](条文补录401.lean#L80) · [第 25 条 · 义务与禁止](条文补录601.lean#L196) · [第 26 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 27 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 28 条 · 同版引项前件](条文补录10201.lean#L12) · [第 29 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [32](浙江省产品质量监督条例.lean#L27) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 34 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [第 35 条 · 同版引条前件](条文补录10201.lean#L30) · [第 36 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 37 条 · 罚款区间](条文补录001.lean#L170) · [第 38 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L29) · [第 39 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 41 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 43 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 44 条 · 何时开始施行](条文补录14202.lean#L84) |
| [浙江省人口与计划生育条例](原文/浙江省人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3) | 36 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 并列两项任务](条文补录1101.lean#L130) · [第 6 条 · 义务](行为规范001.lean#L106) · [第 7 条 · 义务](行为规范001.lean#L110) · [第 8 条 · 义务](行为规范001.lean#L114) · [第 9 条 · 职责分工事项](条文补录801.lean#L101) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 12 条 · 义务](行为规范001.lean#L118) · [第 13 条 · 可选办理方式](条文补录3101.lean#L82) · [第 14 条 · 义务](行为规范001.lean#L122) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 18 条 · 义务](行为规范001.lean#L126) · [第 19 条 · 义务](行为规范001.lean#L130) · [第 20 条 · 义务](行为规范001.lean#L134) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 23 条 · 义务](行为规范001.lean#L138) · [第 24 条 · 义务](行为规范001.lean#L142) · [第 25 条 · 前件和对应事项之期间办理](条文补录19501.lean#L44) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [27](浙江省人口与计划生育条例.lean#L11) · [第 28 条 · 年满周岁](条文补录101.lean#L190) · [29](浙江省人口与计划生育条例.lean#L30) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [第 31 条 · 义务](行为规范001.lean#L146) · [第 32 条 · 主体许可行为](条文补录901.lean#L155) · [第 33 条 · 完整前件与排除分支](条文补录13201.lean#L45) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 36 条 · 何时开始施行](条文补录14202.lean#L98) |
| [浙江省人民代表大会代表建议、批评和意见办理的规定](原文/浙江省人民代表大会代表建议、批评和意见办理的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 4 条 · 本地机关的归属和特定职务](条文补录31401.lean#L41) · [第 5 条 · 义务](行为规范002.lean#L631) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 7 条 · 义务](行为规范002.lean#L635) · [第 8 条 · 禁止](行为规范002.lean#L639) · [第 9 条 · 义务](行为规范002.lean#L643) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 11 条 · 可选事项正反记录核对](条文补录9701.lean#L112) · [第 12 条 · 过半数](条文补录101.lean#L204) · [13](浙江省人民代表大会代表建议、批评和意见办理的规定.lean#L11) · [第 14 条 · 办理管理主体](条文补录2201.lean#L38) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 17 条 · 义务](行为规范002.lean#L647) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 19 条 · 工作日数余量](条文补录001.lean#L183) · [20](浙江省人民代表大会代表建议、批评和意见办理的规定.lean#L26) · [第 21 条 · 工作日数余量](条文补录001.lean#L197) · [第 22 条 · 义务](行为规范002.lean#L651) · [第 23 条 · 义务](行为规范002.lean#L655) · [第 24 条 · 阶段义务](条文补录501.lean#L41) · [第 25 条 · 可选办理方式](条文补录3101.lean#L110) · [第 26 条 · 义务](行为规范002.lean#L659) · [第 27 条 · 义务](行为规范002.lean#L663) · [第 28 条 · 分句条件义务](条文补录601.lean#L209) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 30 条 · 通知告知要求](条文补录2401.lean#L11) · [第 31 条 · 期限余量](数值规则.lean#L78) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 33 条 · 报告报送要求](条文补录2401.lean#L24) · [第 34 条 · 义务](行为规范002.lean#L667) · [第 35 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 37 条 · 及时办理](条文补录1201.lean#L169) · [第 38 条 · 制定文件](条文补录1601.lean#L207) · [第 39 条 · 阶段义务](条文补录501.lean#L54) · [第 40 条 · 义务](行为规范002.lean#L671) · [第 41 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 42 条 · 公示公开要求](条文补录2401.lean#L37) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 44 条 · 何时开始施行](条文补录001.lean#L212) |
| [浙江省人民代表大会代表议案处理办法](原文/浙江省人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 并列三项任务](条文补录1101.lean#L143) · [第 4 条 · 全部条件](条文补录001.lean#L225) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [7](浙江省人民代表大会代表议案处理办法.lean#L11) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 9 条 · 义务](行为规范002.lean#L678) · [第 10 条 · 可选行为记录](条文补录9901.lean#L31) · [第 11 条 · 明示途径核对](条文补录2701.lean#L25) · [第 12 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 13 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 14 条 · 文件送达要求](条文补录2401.lean#L50) · [15](浙江省人民代表大会代表议案处理办法.lean#L29) · [第 16 条 · 组织职责核对](条文补录2801.lean#L117) · [第 17 条 · 数量上限](条文补录101.lean#L219) · [第 18 条 · 条件许可行为](条文补录901.lean#L168) · [第 19 条 · 义务](行为规范002.lean#L682) · [第 20 条 · 文件送达要求](条文补录2401.lean#L63) · [第 21 条 · 分句条件义务](条文补录601.lean#L235) · [第 22 条 · 何时开始施行](条文补录14202.lean#L115) |
| [浙江省人民代表大会常务委员会任免国家机关工作人员条例](原文/浙江省人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 3 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [6](浙江省人民代表大会常务委员会任免国家机关工作人员条例.lean#L11) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 10 条 · 书面方式](条文补录1201.lean#L182) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [第 13 条 · 决定审批主体](条文补录2201.lean#L51) · [第 14 条 · 文书及材料核对](条文补录3001.lean#L38) · [15](浙江省人民代表大会常务委员会任免国家机关工作人员条例.lean#L28) · [第 16 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 决定审批主体](条文补录2201.lean#L64) · [第 20 条 · 活动期间的办理记录](条文补录13601.lean#L10) · [第 21 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 22 条 · 并列两项任务](条文补录1101.lean#L156) · [第 23 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 24 条 · 可选办理方式](条文补录3101.lean#L124) · [25](浙江省人民代表大会常务委员会任免国家机关工作人员条例.lean#L44) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 28 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 29 条 · 条件义务](条文补录401.lean#L119) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 31 条 · 何时开始施行](条文补录14202.lean#L129) |
| [浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定](原文/浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c03f327b2a) | 5 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [3](浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定.lean#L11) · [4](浙江省人民代表大会常务委员会关于政府规章设定罚款限额的规定.lean#L38) · [第 5 条 · 何时开始施行](条文补录14202.lean#L143) |
| [浙江省人民代表大会常务委员会议事规则](原文/浙江省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b) | 47 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 本法规的直接适用与参照](条文补录32601.lean#L8) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 5 条 · 过半数](条文补录101.lean#L230) · [第 6 条 · 决定审批主体](条文补录2201.lean#L77) · [第 7 条 · 直接负责事项](条文补录801.lean#L116) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 9 条 · 按时办理](条文补录1201.lean#L195) · [第 10 条 · 按参照援引核对办理](条文补录9401.lean#L107) · [第 11 条 · 列席人员发言与表决权](条文补录37101.lean#L6) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L138) · [13](浙江省人民代表大会常务委员会议事规则.lean#L11) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 15 条 · 义务](行为规范001.lean#L153) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 17 条 · 分句条件义务](条文补录601.lean#L248) · [第 18 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 19 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 20 条 · 前件和对应事项之事后办理](条文补录19501.lean#L62) · [第 21 条 · 可选行为记录](条文补录9901.lean#L50) · [第 22 条 · 可选行为记录](条文补录9901.lean#L69) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 24 条 · 决定审批主体](条文补录2201.lean#L90) · [第 25 条 · 可选办理方式](条文补录3101.lean#L152) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 27 条 · 主体许可行为](条文补录901.lean#L181) · [第 28 条 · 条件许可行为](条文补录901.lean#L194) · [第 29 条 · 条件许可行为](条文补录901.lean#L207) · [第 30 条 · 可选决策程序](条文补录3101.lean#L166) · [第 31 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 32 条 · 条件许可行为](条文补录901.lean#L220) · [33](浙江省人民代表大会常务委员会议事规则.lean#L27) · [第 34 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 35 条 · 提请议决的对象和环节](条文补录29201.lean#L8) · [第 36 条 · 分句条件义务](条文补录601.lean#L261) · [第 37 条 · 阶段义务](条文补录501.lean#L80) · [第 38 条 · 条件许可行为](条文补录901.lean#L233) · [第 39 条 · 撤回后终止审议或质询](条文补录18601.lean#L9) · [第 40 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 41 条 · 主体许可行为](条文补录901.lean#L246) · [第 42 条 · 及时办理](条文补录1201.lean#L208) · [第 43 条 · 决定审批主体](条文补录2201.lean#L103) · [第 44 条 · 机关与会议行为对应](条文补录29201.lean#L26) · [第 45 条 · 过半数](条文补录101.lean#L243) · [第 46 条 · 及时办理](条文补录1201.lean#L221) · [第 47 条 · 何时开始施行](条文补录14202.lean#L157) |
| [浙江省人民代表大会议事规则](原文/浙江省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e) | 74 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L57) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 4 条 · 决定审批主体](条文补录2201.lean#L116) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 6 条 · 比例下限](条文补录101.lean#L257) · [第 7 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 8 条 · 可选事项正反记录核对](条文补录9701.lean#L192) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 10 条 · 制定编制主体](条文补录2201.lean#L129) · [第 11 条 · 可选行为记录](条文补录9901.lean#L88) · [第 12 条 · 过半数](条文补录101.lean#L270) · [第 13 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 15 条 · 决定审批主体](条文补录2201.lean#L142) · [第 16 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 17 条 · 报告报送要求](条文补录2401.lean#L76) · [第 18 条 · 可选行为记录](条文补录9901.lean#L107) · [第 19 条 · 义务](行为规范001.lean#L160) · [第 20 条 · 按参照援引核对办理](条文补录9401.lean#L126) · [第 21 条 · 制定编制主体](条文补录2201.lean#L155) · [第 22 条 · 决定审批主体](条文补录2201.lean#L168) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 24 条 · 义务](行为规范001.lean#L164) · [第 25 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 26 条 · 文件送达要求](条文补录2401.lean#L89) · [第 27 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 30 条 · 决定审批主体](条文补录2201.lean#L181) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 32 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 34 条 · 阶段义务](条文补录501.lean#L93) · [第 35 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 36 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 37 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 39 条 · 按参照援引核对办理](条文补录9401.lean#L145) · [第 40 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 41 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 42 条 · 联名路径人数下限](条文补录11001.lean#L13) · [43](浙江省人民代表大会议事规则.lean#L11) · [第 44 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 45 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 46 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 47 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 51 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 52 条 · 登记备案要求](条文补录2401.lean#L102) · [第 53 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 55 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 56 条 · 条件义务](条文补录401.lean#L132) · [第 57 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 58 条 · 可选行为记录](条文补录9901.lean#L126) · [第 59 条 · 主体许可行为](条文补录901.lean#L259) · [第 60 条 · 条件义务](条文补录401.lean#L145) · [第 61 条 · 义务](行为规范001.lean#L168) · [第 62 条 · 完整引文语境下的行使权利](条文补录17801.lean#L47) · [第 63 条 · 可选行为记录](条文补录9901.lean#L145) · [第 64 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [65](浙江省人民代表大会议事规则.lean#L33) · [第 66 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 67 条 · 联名路径比例下限](条文补录11001.lean#L30) · [第 68 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 69 条 · 完整引文语境下的选择办理](条文补录17801.lean#L65) · [第 70 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L10) · [第 71 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 72 条 · 公告发布主体](条文补录2201.lean#L194) · [第 73 条 · 及时办理](条文补录1201.lean#L234) · [第 74 条 · 何时开始施行](条文补录14202.lean#L174) |
| [浙江省价格条例](原文/浙江省价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e) | 38 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L192) · [第 3 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L44) · [第 4 条 · 义务](行为规范002.lean#L689) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 8 条 · 任一情形](条文补录001.lean#L241) · [第 9 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [10](浙江省价格条例.lean#L11) · [第 11 条 · 完整前件与排除分支](条文补录13201.lean#L62) · [第 12 条 · 按项核对明列禁止](条文补录9301.lean#L63) · [第 13 条 · 禁止行为](条文补录001.lean#L265) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 15 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 16 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 17 条 · 条件禁止](条文补录401.lean#L158) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 19 条 · 数量下限](条文补录101.lean#L284) · [20](浙江省价格条例.lean#L29) · [第 21 条 · 数量上限](条文补录101.lean#L297) · [第 22 条 · 并列义务](条文补录401.lean#L171) · [第 23 条 · 义务](行为规范002.lean#L693) · [第 24 条 · 义务](行为规范002.lean#L697) · [第 25 条 · 义务](行为规范002.lean#L701) · [第 26 条 · 条件许可行为](条文补录901.lean#L272) · [第 27 条 · 义务](行为规范002.lean#L705) · [第 28 条 · 并列行为核对](条文补录2301.lean#L54) · [第 29 条 · 条件许可行为](条文补录901.lean#L285) · [第 30 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 31 条 · 义务](行为规范002.lean#L709) · [第 32 条 · 义务](行为规范002.lean#L713) · [第 33 条 · 条件许可行为](条文补录901.lean#L298) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L65) · [第 35 条 · 罚款区间](条文补录001.lean#L280) · [第 36 条 · 罚款区间](数值规则.lean#L91) · [第 37 条 · 任一情形](条文补录001.lean#L293) · [第 38 条 · 何时开始施行](条文补录14202.lean#L191) |
| [浙江省企业民主管理条例](原文/浙江省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 5 条 · 义务](行为规范002.lean#L720) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 7 条 · 清单职权适用](条文补录2001.lean#L27) · [第 8 条 · 清单职权适用](条文补录2001.lean#L41) · [第 9 条 · 主体许可行为](条文补录901.lean#L311) · [第 10 条 · 数量下限](条文补录101.lean#L308) · [第 11 条 · 依规办理核对](条文补录3801.lean#L54) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 13 条 · 分项义务](条文补录301.lean#L209) · [14](浙江省企业民主管理条例.lean#L11) · [第 15 条 · 过半数](条文补录101.lean#L321) · [第 16 条 · 义务](行为规范002.lean#L724) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L194) · [第 18 条 · 义务限定核对·用途限定](条文补录10001.lean#L33) · [第 19 条 · 义务](行为规范002.lean#L728) · [第 20 条 · 清单义务适用](条文补录2001.lean#L55) · [第 21 条 · 清单义务适用](条文补录2001.lean#L69) · [第 22 条 · 清单许可适用](条文补录2001.lean#L83) · [第 23 条 · 期限余量](数值规则.lean#L104) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [25](浙江省企业民主管理条例.lean#L28) · [第 26 条 · 清单义务适用](条文补录2001.lean#L97) · [第 27 条 · 义务](行为规范002.lean#L732) · [第 28 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 29 条 · 数量上限](条文补录101.lean#L336) · [第 30 条 · 组织实施主体](条文补录2201.lean#L207) · [第 31 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 32 条 · 及时办理](条文补录1201.lean#L247) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 34 条 · 阶段义务](条文补录501.lean#L106) · [第 35 条 · 条件许可行为](条文补录901.lean#L324) · [第 36 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 38 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 39 条 · 何时开始施行](条文补录14202.lean#L205) |
| [浙江省优化营商环境条例](原文/浙江省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632) | 96 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L228) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范002.lean#L739) · [第 5 条 · 义务](行为规范002.lean#L743) · [第 6 条 · 义务](行为规范002.lean#L747) · [第 7 条 · 义务](行为规范002.lean#L751) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 10 条 · 义务](行为规范002.lean#L755) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 12 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 15 条 · 义务](行为规范002.lean#L759) · [16](浙江省优化营商环境条例.lean#L11) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 18 条 · 明示途径核对](条文补录2701.lean#L38) · [第 19 条 · 并列义务](条文补录401.lean#L184) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 并列三项任务](条文补录1101.lean#L182) · [第 22 条 · 县级以上职责](条文补录701.lean#L209) · [第 23 条 · 义务](行为规范002.lean#L763) · [第 24 条 · 义务](行为规范002.lean#L767) · [第 25 条 · 义务](行为规范002.lean#L771) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 27 条 · 义务](行为规范002.lean#L775) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L117) · [29](浙江省优化营商环境条例.lean#L42) · [第 30 条 · 县级以上职责](条文补录701.lean#L222) · [第 31 条 · 义务](行为规范002.lean#L779) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 33 条 · 条件禁止](条文补录401.lean#L197) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 35 条 · 义务](行为规范002.lean#L783) · [第 36 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 37 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 38 条 · 义务](行为规范002.lean#L787) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 40 条 · 义务](行为规范002.lean#L791) · [第 41 条 · 义务](行为规范002.lean#L795) · [第 42 条 · 义务](行为规范002.lean#L799) · [第 43 条 · 义务](行为规范002.lean#L803) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 45 条 · 义务](行为规范002.lean#L807) · [第 46 条 · 义务](行为规范002.lean#L811) · [第 47 条 · 社会公开](条文补录1201.lean#L260) · [第 48 条 · 义务](行为规范002.lean#L815) · [第 49 条 · 义务](行为规范002.lean#L819) · [第 50 条 · 并列三项任务](条文补录1101.lean#L195) · [第 51 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 52 条 · 义务](行为规范002.lean#L823) · [第 53 条 · 统筹职责核对](条文补录2801.lean#L130) · [第 54 条 · 义务](行为规范002.lean#L827) · [第 55 条 · 义务](行为规范002.lean#L831) · [第 56 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 57 条 · 义务](行为规范002.lean#L835) · [第 58 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 59 条 · 健全或完善事项](条文补录1601.lean#L233) · [第 60 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 61 条 · 义务](行为规范002.lean#L839) · [第 62 条 · 义务](行为规范002.lean#L843) · [第 63 条 · 义务](行为规范002.lean#L847) · [第 64 条 · 义务](行为规范002.lean#L851) · [第 65 条 · 义务](行为规范002.lean#L855) · [第 66 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 67 条 · 义务](行为规范002.lean#L859) · [第 68 条 · 普遍禁止](条文补录701.lean#L235) · [第 69 条 · 义务](行为规范002.lean#L863) · [第 70 条 · 义务](行为规范002.lean#L867) · [第 71 条 · 义务](行为规范002.lean#L871) · [第 72 条 · 加强工作](条文补录1701.lean#L64) · [第 73 条 · 义务](行为规范002.lean#L875) · [第 74 条 · 并列两项任务](条文补录1101.lean#L208) · [第 75 条 · 义务](行为规范002.lean#L879) · [第 76 条 · 义务](行为规范002.lean#L883) · [第 77 条 · 各级职责](条文补录701.lean#L248) · [第 78 条 · 义务](行为规范002.lean#L887) · [第 79 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 80 条 · 义务](行为规范002.lean#L891) · [第 81 条 · 义务](行为规范002.lean#L895) · [第 82 条 · 数量下限](条文补录101.lean#L349) · [第 83 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 84 条 · 县级以上职责](条文补录701.lean#L261) · [第 85 条 · 并列两项任务](条文补录1101.lean#L221) · [第 86 条 · 适用语境与履行义务](条文补录14817.lean#L11) · [第 87 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 88 条 · 义务](行为规范002.lean#L899) · [第 89 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 90 条 · 义务](行为规范002.lean#L903) · [第 91 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 92 条 · 义务](行为规范002.lean#L907) · [第 93 条 · 义务](行为规范002.lean#L911) · [第 94 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 95 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 96 条 · 何时开始施行](条文补录001.lean#L312) |
| [浙江省促进中小微企业发展条例](原文/浙江省促进中小微企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 义务](行为规范001.lean#L175) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L179) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L183) · [第 10 条 · 会同职责核对](条文补录2801.lean#L156) · [第 11 条 · 义务](行为规范001.lean#L187) · [第 12 条 · 可选办理方式](条文补录3101.lean#L208) · [第 13 条 · 义务](行为规范001.lean#L191) · [第 14 条 · 义务](行为规范001.lean#L195) · [第 15 条 · 义务](行为规范001.lean#L199) · [第 16 条 · 义务](行为规范001.lean#L203) · [第 17 条 · 义务](行为规范001.lean#L207) · [第 18 条 · 义务](行为规范001.lean#L211) · [第 19 条 · 义务](行为规范001.lean#L215) · [第 20 条 · 义务](行为规范001.lean#L219) · [第 21 条 · 义务](行为规范001.lean#L223) · [第 22 条 · 义务](行为规范001.lean#L227) · [第 23 条 · 义务](行为规范001.lean#L231) · [第 24 条 · 义务](行为规范001.lean#L235) · [第 25 条 · 义务](行为规范001.lean#L239) · [第 26 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 27 条 · 阶段义务](条文补录501.lean#L119) · [第 28 条 · 义务](行为规范001.lean#L243) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 30 条 · 县级以上职责](条文补录701.lean#L274) · [第 31 条 · 义务](行为规范001.lean#L247) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 36 条 · 义务](行为规范001.lean#L251) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 40 条 · 县级以上职责](条文补录701.lean#L287) · [第 41 条 · 鼓励事项](条文补录1501.lean#L166) · [第 42 条 · 义务](行为规范001.lean#L255) · [第 43 条 · 主体许可行为](条文补录901.lean#L337) · [第 44 条 · 义务](行为规范001.lean#L259) · [第 45 条 · 义务](行为规范001.lean#L263) · [46](浙江省促进中小微企业发展条例.lean#L11) · [第 47 条 · 义务](行为规范001.lean#L267) · [第 48 条 · 阶段义务](条文补录501.lean#L132) · [第 49 条 · 鼓励事项](条文补录1501.lean#L180) · [第 50 条 · 条件许可行为](条文补录901.lean#L350) · [第 51 条 · 支持事项](条文补录1501.lean#L194) · [第 52 条 · 义务](行为规范001.lean#L271) · [第 53 条 · 义务](行为规范001.lean#L275) · [第 54 条 · 普遍禁止](条文补录701.lean#L300) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [56](浙江省促进中小微企业发展条例.lean#L29) · [第 57 条 · 会同办理](条文补录1201.lean#L273) · [第 58 条 · 规定要求核对](条文补录1401.lean#L39) · [第 59 条 · 义务](行为规范001.lean#L279) · [第 60 条 · 义务](行为规范001.lean#L283) · [第 61 条 · 义务](行为规范001.lean#L287) · [第 62 条 · 义务](行为规范001.lean#L291) · [第 63 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 64 条 · 义务](行为规范001.lean#L295) · [第 65 条 · 何时开始施行](条文补录14202.lean#L219) |
| [浙江省促进散装水泥发展和应用条例](原文/浙江省促进散装水泥发展和应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L245) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 义务](行为规范002.lean#L918) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 6 条 · 义务](行为规范002.lean#L922) · [第 7 条 · 义务](行为规范002.lean#L926) · [第 8 条 · 义务](行为规范002.lean#L930) · [第 9 条 · 鼓励事项](条文补录1501.lean#L208) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L220) · [第 11 条 · 规划方案核对](条文补录1401.lean#L52) · [第 12 条 · 比例下限](条文补录101.lean#L368) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 14 条 · 条件义务](条文补录401.lean#L210) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 16 条 · 规定要求核对](条文补录1401.lean#L65) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L87) · [19](浙江省促进散装水泥发展和应用条例.lean#L11) · [20](浙江省促进散装水泥发展和应用条例.lean#L28) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 22 条 · 规定要求核对](条文补录1401.lean#L78) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 24 条 · 法律行政法规转致](条文补录1001.lean#L91) · [第 25 条 · 责令事项核对](条文补录2601.lean#L12) · [第 26 条 · 罚款区间](数值规则.lean#L117) · [第 27 条 · 条件许可行为](条文补录901.lean#L363) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 何时开始施行](条文补录14202.lean#L233) |
| [浙江省促进科技成果转化条例](原文/浙江省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范001.lean#L302) · [第 5 条 · 义务](行为规范001.lean#L306) · [第 6 条 · 会同办理](条文补录1201.lean#L286) · [第 7 条 · 义务](行为规范001.lean#L310) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 9 条 · 鼓励事项](条文补录1501.lean#L222) · [第 10 条 · 支持事项](条文补录1501.lean#L236) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 12 条 · 义务](行为规范001.lean#L314) · [第 13 条 · 义务](行为规范001.lean#L318) · [第 14 条 · 加强工作](条文补录1701.lean#L90) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 16 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L9) · [第 17 条 · 数量下限](条文补录101.lean#L382) · [第 18 条 · 科技成果转化收入分类](条文补录38601.lean#L7) · [第 19 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 20 条 · 基金或专项资金的设立记录](条文补录12001.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L322) · [第 22 条 · 会同办理](条文补录1201.lean#L299) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 25 条 · 许可条件与方式](条文补录2101.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L326) · [第 27 条 · 义务](行为规范001.lean#L330) · [第 28 条 · 条件许可行为](条文补录901.lean#L376) · [第 29 条 · 义务](行为规范001.lean#L334) · [第 30 条 · 义务](行为规范001.lean#L338) · [第 31 条 · 义务](行为规范001.lean#L342) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 33 条 · 义务](行为规范001.lean#L346) · [第 34 条 · 义务](行为规范001.lean#L350) · [第 35 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [36](浙江省促进科技成果转化条例.lean#L11) · [第 37 条 · 比例下限](条文补录101.lean#L395) · [第 38 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 39 条 · 数量下限](条文补录101.lean#L416) · [第 40 条 · 分句条件义务](条文补录601.lean#L287) · [41](浙江省促进科技成果转化条例.lean#L28) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L104) · [第 44 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L29) · [第 45 条 · 责令事项核对](条文补录2601.lean#L26) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 47 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 48 条 · 何时开始施行](条文补录14202.lean#L247) |
| [浙江省促进长三角政务服务“一网通办”规定](原文/浙江省促进长三角政务服务“一网通办”规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959) | 15 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 4 条 · 明确事项核对](条文补录3001.lean#L103) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [6](浙江省促进长三角政务服务“一网通办”规定.lean#L11) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [13](浙江省促进长三角政务服务“一网通办”规定.lean#L29) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 15 条 · 何时开始施行](条文补录001.lean#L325) |
| [浙江省促进长三角生态绿色一体化发展示范区高质量发展条例](原文/浙江省促进长三角生态绿色一体化发展示范区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3) | 66 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [2](浙江省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L11) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 4 条 · 义务](行为规范001.lean#L357) · [第 5 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 10 条 · 分项义务](条文补录301.lean#L279) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [13](浙江省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L32) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L222) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 16 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 17 条 · 并列行为核对](条文补录2301.lean#L68) · [第 18 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 19 条 · 规划方案核对](条文补录1401.lean#L91) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 21 条 · 办理程度核对](条文补录2501.lean#L91) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 26 条 · 制度建设动作核对](条文补录7201.lean#L86) · [第 27 条 · 义务](行为规范001.lean#L361) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 33 条 · 工作措施与目标分列核对](条文补录15009.lean#L12) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 40 条 · 支持事项](条文补录1501.lean#L250) · [第 41 条 · 支持事项](条文补录1501.lean#L264) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 54 条 · 可选决策程序](条文补录3101.lean#L236) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 57 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 58 条 · 许可条件与依据](条文补录2101.lean#L285) · [第 59 条 · 义务](行为规范001.lean#L365) · [第 60 条 · 义务](行为规范001.lean#L369) · [第 61 条 · 指定主体共同办理的核对](条文补录13901.lean#L95) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 64 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 65 条 · 文内指定范围与参照适用](条文补录21301.lean#L25) · [第 66 条 · 何时开始施行](条文补录14202.lean#L261) |
| [浙江省保障“最多跑一次”改革规定](原文/浙江省保障“最多跑一次”改革规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf) | 49 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 条件义务](条文补录401.lean#L223) · [第 7 条 · 禁止行为与对象同案核对](条文补录7601.lean#L124) · [第 8 条 · 法律行政法规转致](条文补录1001.lean#L117) · [第 9 条 · 主体许可行为](条文补录901.lean#L389) · [第 10 条 · 法律行政法规转致](条文补录1001.lean#L130) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 条件义务](条文补录401.lean#L249) · [第 13 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 14 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 15 条 · 另有规定援引核对](条文补录8001.lean#L86) · [16](浙江省保障“最多跑一次”改革规定.lean#L11) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 条件义务](条文补录401.lean#L275) · [第 20 条 · 可选行为记录](条文补录9901.lean#L164) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 22 条 · 可选行为记录](条文补录9901.lean#L183) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 24 条 · 可选办理方式](条文补录3101.lean#L250) · [第 25 条 · 分项义务](条文补录301.lean#L300) · [第 26 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L288) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 29 条 · 主体许可行为](条文补录901.lean#L402) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 31 条 · 义务](行为规范002.lean#L937) · [第 32 条 · 义务](行为规范002.lean#L941) · [第 33 条 · 条件义务](条文补录401.lean#L301) · [第 34 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 35 条 · 义务](行为规范002.lean#L945) · [第 36 条 · 禁止事项正反记录核对](条文补录9701.lean#L372) · [第 37 条 · 义务](行为规范002.lean#L949) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 39 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 40 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 41 条 · 可选行为记录](条文补录9901.lean#L202) · [第 42 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 43 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L10) · [第 44 条 · 罚款区间](条文补录001.lean#L338) · [第 45 条 · 罚款区间](数值规则.lean#L131) · [46](浙江省保障“最多跑一次”改革规定.lean#L28) · [第 47 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 49 条 · 何时开始施行](条文补录001.lean#L351) |
| [浙江省全民健身条例](原文/浙江省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L324) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 义务](行为规范002.lean#L956) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范002.lean#L960) · [第 7 条 · 并列时效核对](条文补录2301.lean#L82) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 9 条 · 义务](行为规范002.lean#L964) · [第 10 条 · 义务](行为规范002.lean#L968) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L326) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 13 条 · 义务](行为规范002.lean#L972) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 17 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 18 条 · 义务](行为规范002.lean#L976) · [第 19 条 · 义务](行为规范002.lean#L980) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 22 条 · 征求职责核对](条文补录2801.lean#L195) · [第 23 条 · 期限余量](数值规则.lean#L144) · [第 24 条 · 义务](行为规范002.lean#L984) · [第 25 条 · 条件义务](条文补录401.lean#L314) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 27 条 · 县级以上职责](条文补录701.lean#L339) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 29 条 · 县级以上职责](条文补录701.lean#L352) · [第 30 条 · 阶段义务](条文补录501.lean#L145) · [31](浙江省全民健身条例.lean#L11) · [第 32 条 · 条件许可行为](条文补录901.lean#L415) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [34](浙江省全民健身条例.lean#L40) · [第 35 条 · 并列行为核对](条文补录2301.lean#L96) · [第 36 条 · 义务](行为规范002.lean#L988) · [第 37 条 · 义务](行为规范002.lean#L992) · [第 38 条 · 义务](行为规范002.lean#L996) · [第 39 条 · 分句条件义务](条文补录601.lean#L300) · [第 40 条 · 并列义务](条文补录401.lean#L327) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L143) · [第 42 条 · 罚款区间](条文补录001.lean#L364) · [第 43 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 44 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 45 条 · 何时开始施行](条文补录14202.lean#L275) |
| [浙江省公共信用信息管理条例](原文/浙江省公共信用信息管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L340) · [第 3 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 4 条 · 义务](行为规范002.lean#L1003) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L25) · [第 6 条 · 义务](行为规范002.lean#L1007) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 9 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [10](浙江省公共信用信息管理条例.lean#L11) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 12 条 · 条件义务](条文补录401.lean#L340) · [第 13 条 · 工作日数余量](条文补录001.lean#L377) · [第 14 条 · 批准或同意等前提](条文补录501.lean#L158) · [第 15 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 17 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 18 条 · 义务](行为规范002.lean#L1011) · [第 19 条 · 条件义务](条文补录401.lean#L353) · [第 20 条 · 并列义务](条文补录401.lean#L366) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 22 条 · 主体许可行为](条文补录901.lean#L428) · [第 23 条 · 逐项权限核对](条文补录4301.lean#L44) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 26 条 · 清单许可适用](条文补录2001.lean#L111) · [第 27 条 · 条件义务](条文补录401.lean#L379) · [第 28 条 · 分句条件义务](条文补录601.lean#L313) · [29](浙江省公共信用信息管理条例.lean#L29) · [第 30 条 · 条件许可行为](条文补录901.lean#L441) · [第 31 条 · 期限余量](数值规则.lean#L158) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L156) · [第 34 条 · 任一情形](条文补录001.lean#L392) · [第 35 条 · 任一情形](条文补录001.lean#L414) · [第 36 条 · 何时开始施行](条文补录001.lean#L430) |
| [浙江省公共数据条例](原文/浙江省公共数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [3](浙江省公共数据条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 义务](行为规范002.lean#L1018) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 义务](行为规范002.lean#L1022) · [第 8 条 · 义务](行为规范002.lean#L1026) · [第 9 条 · 义务](行为规范002.lean#L1030) · [第 10 条 · 义务](行为规范002.lean#L1034) · [第 11 条 · 义务](行为规范002.lean#L1038) · [第 12 条 · 任一情形](条文补录001.lean#L443) · [第 13 条 · 并列三项任务](条文补录1101.lean#L234) · [第 14 条 · 义务](行为规范002.lean#L1042) · [第 15 条 · 并列原则核对](条文补录1401.lean#L104) · [第 16 条 · 条件义务](条文补录401.lean#L392) · [第 17 条 · 条件禁止](条文补录401.lean#L405) · [第 18 条 · 义务](行为规范002.lean#L1046) · [第 19 条 · 工作日数余量](条文补录001.lean#L462) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 22 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 23 条 · 分句条件义务](条文补录601.lean#L326) · [24](浙江省公共数据条例.lean#L31) · [第 25 条 · 期限余量](数值规则.lean#L172) · [第 26 条 · 办理行为及其法定或书面要求](条文补录36402.lean#L10) · [第 27 条 · 并列原则核对](条文补录1401.lean#L117) · [第 28 条 · 主体许可行为](条文补录901.lean#L454) · [第 29 条 · 听取职责核对](条文补录2801.lean#L208) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 31 条 · 义务](行为规范002.lean#L1050) · [第 32 条 · 条件许可行为](条文补录901.lean#L467) · [第 33 条 · 条件义务](条文补录401.lean#L418) · [第 34 条 · 义务](行为规范002.lean#L1054) · [第 35 条 · 主体许可行为](条文补录901.lean#L480) · [第 36 条 · 义务](行为规范002.lean#L1058) · [第 37 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 38 条 · 职责分工事项](条文补录801.lean#L191) · [第 39 条 · 分项义务](条文补录301.lean#L357) · [第 40 条 · 义务](行为规范002.lean#L1062) · [第 41 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 43 条 · 分句条件义务](条文补录601.lean#L339) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 45 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L169) · [第 47 条 · 列举情形之一](条文补录301.lean#L380) · [第 48 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 50 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 51 条 · 何时开始施行](条文补录14202.lean#L289) |
| [浙江省公共文化服务保障条例](原文/浙江省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 4 条 · 义务](行为规范002.lean#L1069) · [第 5 条 · 村居委员会职责](条文补录701.lean#L365) · [第 6 条 · 义务](行为规范002.lean#L1073) · [第 7 条 · 义务](行为规范002.lean#L1077) · [第 8 条 · 并列行为核对](条文补录2301.lean#L110) · [第 9 条 · 义务](行为规范002.lean#L1081) · [10](浙江省公共文化服务保障条例.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L431) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 14 条 · 许可条件与方式](条文补录2101.lean#L324) · [第 15 条 · 义务](行为规范002.lean#L1085) · [第 16 条 · 提前量](条文补录101.lean#L427) · [第 17 条 · 义务](行为规范002.lean#L1089) · [第 18 条 · 周期办理](条文补录1201.lean#L325) · [第 19 条 · 办理依据核对](条文补录3801.lean#L82) · [第 20 条 · 义务](行为规范002.lean#L1093) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 22 条 · 义务](行为规范002.lean#L1097) · [第 23 条 · 支持事项](条文补录1501.lean#L292) · [第 24 条 · 义务](行为规范002.lean#L1101) · [第 25 条 · 义务](行为规范002.lean#L1105) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 28 条 · 主体许可行为](条文补录901.lean#L493) · [第 29 条 · 县级以上职责](条文补录701.lean#L378) · [第 30 条 · 义务](行为规范002.lean#L1109) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L182) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L53) · [33](浙江省公共文化服务保障条例.lean#L40) · [第 34 条 · 何时开始施行](条文补录001.lean#L477) |
| [浙江省公共法律服务条例](原文/浙江省公共法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 4 条 · 义务](行为规范003.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 各级职责](条文补录701.lean#L391) · [第 7 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 8 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 11 条 · 各级职责](条文补录701.lean#L404) · [第 12 条 · 义务](行为规范003.lean#L16) · [第 13 条 · 并列三项任务](条文补录1101.lean#L247) · [第 14 条 · 义务](行为规范003.lean#L20) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L337) · [第 16 条 · 义务](行为规范003.lean#L24) · [17](浙江省公共法律服务条例.lean#L11) · [18](浙江省公共法律服务条例.lean#L27) · [第 19 条 · 义务](行为规范003.lean#L28) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 21 条 · 义务](行为规范003.lean#L32) · [第 22 条 · 义务](行为规范003.lean#L36) · [第 23 条 · 并列四项任务](条文补录1101.lean#L260) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 25 条 · 义务](行为规范003.lean#L40) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 27 条 · 前件和对应事项之同时办理](条文补录19501.lean#L116) · [第 28 条 · 鼓励事项](条文补录1501.lean#L334) · [第 29 条 · 义务](行为规范003.lean#L44) · [第 30 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 31 条 · 可选办理方式](条文补录3101.lean#L278) · [第 32 条 · 办理管理主体](条文补录2201.lean#L220) · [第 33 条 · 义务](行为规范003.lean#L48) · [第 34 条 · 义务](行为规范003.lean#L52) · [第 35 条 · 义务](行为规范003.lean#L56) · [第 36 条 · 并列两项任务](条文补录1101.lean#L273) · [第 37 条 · 县级以上职责](条文补录701.lean#L417) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 39 条 · 许可条件与依据](条文补录2101.lean#L363) · [第 40 条 · 义务](行为规范003.lean#L60) · [第 41 条 · 义务](行为规范003.lean#L64) · [第 42 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 43 条 · 完整前件与指定办理分支](条文补录13201.lean#L130) · [第 44 条 · 何时开始施行](条文补录001.lean#L490) |
| [浙江省公安机关警务辅助人员条例](原文/浙江省公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8) | 46 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L406) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L7) · [第 5 条 · 并列原则核对](条文补录1401.lean#L130) · [第 6 条 · 义务](行为规范003.lean#L71) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 9 条 · 义务](行为规范003.lean#L75) · [第 10 条 · 并列行为核对](条文补录2301.lean#L124) · [第 11 条 · 登记备案要求](条文补录2401.lean#L115) · [第 12 条 · 全部条件](条文补录001.lean#L503) · [13](浙江省公安机关警务辅助人员条例.lean#L11) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 15 条 · 任一情形](条文补录001.lean#L523) · [第 16 条 · 义务](行为规范003.lean#L79) · [第 17 条 · 分句条件义务](条文补录601.lean#L365) · [第 18 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 19 条 · 首项核对可选方式](条文补录17501.lean#L54) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 22 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L61) · [第 23 条 · 禁止行为](条文补录001.lean#L541) · [第 24 条 · 义务](行为规范003.lean#L83) · [第 25 条 · 义务](行为规范003.lean#L87) · [第 26 条 · 义务](行为规范003.lean#L91) · [第 27 条 · 并列义务](条文补录401.lean#L444) · [第 28 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 29 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 31 条 · 分句条件义务](条文补录601.lean#L378) · [第 32 条 · 义务](行为规范003.lean#L95) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 34 条 · 义务](行为规范003.lean#L99) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 36 条 · 义务](行为规范003.lean#L103) · [第 37 条 · 前件合读与选择办理](条文补录15301.lean#L227) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [39](浙江省公安机关警务辅助人员条例.lean#L34) · [第 40 条 · 及时办理](条文补录1201.lean#L338) · [第 41 条 · 任一情形](条文补录001.lean#L562) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L195) · [第 43 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L11) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 45 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 46 条 · 何时开始施行](条文补录001.lean#L581) |
| [浙江省公益林和森林公园条例](原文/浙江省公益林和森林公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L422) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 并列行为核对](条文补录2301.lean#L138) · [第 7 条 · 分句条件义务](条文补录601.lean#L391) · [第 8 条 · 登记备案要求](条文补录2401.lean#L128) · [第 9 条 · 并列义务](条文补录401.lean#L457) · [10](浙江省公益林和森林公园条例.lean#L11) · [第 11 条 · 义务](行为规范003.lean#L110) · [第 12 条 · 分句条件义务](条文补录601.lean#L404) · [第 13 条 · 条件义务](条文补录401.lean#L470) · [第 14 条 · 列举情形之一](条文补录301.lean#L440) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 16 条 · 义务](行为规范003.lean#L114) · [第 17 条 · 普遍禁止](条文补录701.lean#L430) · [第 18 条 · 鼓励事项](条文补录1501.lean#L348) · [第 19 条 · 分项义务](条文补录301.lean#L462) · [第 20 条 · 期限余量](数值规则.lean#L186) · [第 21 条 · 数量下限](条文补录101.lean#L441) · [第 22 条 · 规划方案核对](条文补录1401.lean#L156) · [第 23 条 · 分项禁止](条文补录301.lean#L482) · [第 24 条 · 义务](行为规范003.lean#L118) · [第 25 条 · 法律行政法规转致](条文补录1001.lean#L208) · [26](浙江省公益林和森林公园条例.lean#L30) · [第 27 条 · 任一情形](条文补录001.lean#L594) · [第 28 条 · 何时开始施行](条文补录14202.lean#L303) |
| [浙江省公路条例](原文/浙江省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L501) · [第 3 条 · 义务](行为规范003.lean#L125) · [第 4 条 · 职责分工事项](条文补录801.lean#L251) · [第 5 条 · 义务](行为规范003.lean#L129) · [第 6 条 · 义务](行为规范003.lean#L133) · [第 7 条 · 并列两项任务](条文补录1101.lean#L286) · [第 8 条 · 义务](行为规范003.lean#L137) · [第 9 条 · 直接负责事项](条文补录801.lean#L266) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 11 条 · 标准规范核对](条文补录1401.lean#L169) · [12](浙江省公路条例.lean#L11) · [第 13 条 · 结合特定情况办理](条文补录1801.lean#L168) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 15 条 · 标准规范核对](条文补录1401.lean#L182) · [第 16 条 · 条件义务](条文补录401.lean#L483) · [第 17 条 · 义务](行为规范003.lean#L141) · [第 18 条 · 周期办理](条文补录1201.lean#L351) · [第 19 条 · 条件义务](条文补录401.lean#L496) · [第 20 条 · 数量下限](条文补录101.lean#L453) · [第 21 条 · 县级以上职责](条文补录701.lean#L443) · [第 22 条 · 鼓励事项](条文补录1501.lean#L362) · [第 23 条 · 禁止](行为规范003.lean#L145) · [第 24 条 · 义务](行为规范003.lean#L149) · [第 25 条 · 义务](行为规范003.lean#L153) · [第 26 条 · 数量下限](条文补录101.lean#L465) · [27](浙江省公路条例.lean#L32) · [第 28 条 · 阶段义务](条文补录501.lean#L171) · [第 29 条 · 禁止](行为规范003.lean#L157) · [第 30 条 · 条件义务](条文补录401.lean#L509) · [第 31 条 · 条件义务](条文补录401.lean#L522) · [第 32 条 · 分句条件义务](条文补录601.lean#L417) · [第 33 条 · 义务](行为规范003.lean#L161) · [第 34 条 · 征求职责核对](条文补录2801.lean#L247) · [第 35 条 · 县级以上职责](条文补录701.lean#L456) · [第 36 条 · 前件合读与选择办理](条文补录15301.lean#L281) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 38 条 · 并列义务](条文补录401.lean#L535) · [第 39 条 · 条件下的义务与禁止](条文补录601.lean#L430) · [第 40 条 · 日数余量](条文补录001.lean#L612) · [第 41 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 43 条 · 及时办理](条文补录1201.lean#L364) · [第 44 条 · 义务](行为规范003.lean#L165) · [第 45 条 · 条件义务](条文补录401.lean#L548) · [第 46 条 · 条件义务](条文补录401.lean#L561) · [第 47 条 · 阶段义务](条文补录501.lean#L184) · [第 48 条 · 禁止行为](条文补录001.lean#L629) · [第 49 条 · 免费办理](条文补录1201.lean#L377) · [第 50 条 · 及时办理](条文补录1201.lean#L390) · [第 51 条 · 法律行政法规转致](条文补录1001.lean#L221) · [第 52 条 · 罚款区间](条文补录001.lean#L647) · [第 53 条 · 期限余量](数值规则.lean#L202) · [第 54 条 · 罚款上限](条文补录101.lean#L477) · [第 55 条 · 罚款区间](条文补录001.lean#L660) · [第 56 条 · 罚款上限](条文补录101.lean#L488) · [第 57 条 · 罚款区间](条文补录001.lean#L674) · [第 58 条 · 罚款区间](条文补录001.lean#L687) · [第 59 条 · 责令事项核对](条文补录2601.lean#L40) · [第 60 条 · 条件义务](条文补录401.lean#L574) · [第 61 条 · 何时开始施行](条文补录14202.lean#L317) |
| [浙江省军人军属权益保障条例](原文/浙江省军人军属权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b) | 28 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L47) · [第 2 条 · 依规办理核对](条文补录3801.lean#L96) · [第 3 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L376) · [第 5 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [第 6 条 · 条件义务](条文补录401.lean#L587) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [8](浙江省军人军属权益保障条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L380) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 11 条 · 制定编制主体](条文补录2201.lean#L233) · [第 12 条 · 义务](行为规范001.lean#L384) · [第 13 条 · 鼓励事项](条文补录1501.lean#L376) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 15 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L25) · [16](浙江省军人军属权益保障条例.lean#L27) · [第 17 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 18 条 · 列举条件择一核对](条文补录4201.lean#L67) · [第 19 条 · 明示途径核对](条文补录2701.lean#L90) · [第 20 条 · 条件义务](条文补录401.lean#L600) · [第 21 条 · 单独分句中的选择办理](条文补录16401.lean#L119) · [第 22 条 · 义务](行为规范001.lean#L388) · [第 23 条 · 明示途径核对](条文补录2701.lean#L103) · [第 24 条 · 明示权利分句的行使与保留](条文补录30201.lean#L9) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 27 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 28 条 · 何时开始施行](条文补录18101.lean#L14) |
| [浙江省农业机械化促进条例](原文/浙江省农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 义务](行为规范003.lean#L172) · [第 4 条 · 县级以上职责](条文补录701.lean#L469) · [第 5 条 · 义务](行为规范003.lean#L176) · [6](浙江省农业机械化促进条例.lean#L11) · [第 7 条 · 条件许可行为](条文补录901.lean#L506) · [第 8 条 · 条件许可行为](条文补录901.lean#L519) · [第 9 条 · 条件许可行为](条文补录901.lean#L532) · [第 10 条 · 明示途径核对](条文补录2701.lean#L116) · [第 11 条 · 义务](行为规范003.lean#L180) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 13 条 · 县级以上职责](条文补录701.lean#L482) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 15 条 · 义务](行为规范003.lean#L184) · [第 16 条 · 义务](行为规范003.lean#L188) · [第 17 条 · 县级以上职责](条文补录701.lean#L495) · [第 18 条 · 义务](行为规范003.lean#L192) · [第 19 条 · 义务](行为规范003.lean#L196) · [第 20 条 · 义务](行为规范003.lean#L200) · [第 21 条 · 义务](行为规范003.lean#L204) · [22](浙江省农业机械化促进条例.lean#L40) · [第 23 条 · 义务](行为规范003.lean#L208) · [第 24 条 · 义务](行为规范003.lean#L212) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 26 条 · 数量下限](条文补录101.lean#L499) · [第 27 条 · 分句条件义务](条文补录601.lean#L443) · [第 28 条 · 按项核对明列禁止](条文补录9301.lean#L80) · [第 29 条 · 条件义务](条文补录401.lean#L613) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 31 条 · 期限余量](数值规则.lean#L222) · [第 32 条 · 周期办理](条文补录1201.lean#L416) · [第 33 条 · 书面方式](条文补录1201.lean#L429) · [第 34 条 · 义务](行为规范003.lean#L216) · [第 35 条 · 义务](行为规范003.lean#L220) · [第 36 条 · 义务](行为规范003.lean#L224) · [第 37 条 · 义务](行为规范003.lean#L228) · [第 38 条 · 许可条件与依据](条文补录2101.lean#L376) · [第 39 条 · 许可条件与方式](条文补录2101.lean#L389) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [第 41 条 · 义务](行为规范003.lean#L232) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L234) · [第 43 条 · 任一情形](条文补录001.lean#L700) · [第 44 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 45 条 · 何时开始施行](条文补录14202.lean#L331) |
| [浙江省农产品质量安全规定](原文/浙江省农产品质量安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L518) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 义务](行为规范003.lean#L239) · [第 6 条 · 义务](行为规范003.lean#L243) · [第 7 条 · 义务](行为规范003.lean#L247) · [第 8 条 · 并列两项任务](条文补录1101.lean#L299) · [第 9 条 · 并列两项任务](条文补录1101.lean#L312) · [第 10 条 · 会同办理](条文补录1201.lean#L442) · [第 11 条 · 县级以上职责](条文补录701.lean#L508) · [第 12 条 · 义务](行为规范003.lean#L251) · [第 13 条 · 条件禁止](条文补录401.lean#L626) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 15 条 · 数量下限](条文补录101.lean#L512) · [16](浙江省农产品质量安全规定.lean#L11) · [第 17 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L521) · [第 19 条 · 条件义务](条文补录401.lean#L639) · [第 20 条 · 分句条件禁止](条文补录601.lean#L456) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 22 条 · 义务](行为规范003.lean#L255) · [第 23 条 · 会同办理](条文补录1201.lean#L455) · [24](浙江省农产品质量安全规定.lean#L39) · [第 25 条 · 条件许可行为](条文补录901.lean#L545) · [第 26 条 · 义务](行为规范003.lean#L259) · [第 27 条 · 条件许可行为](条文补录901.lean#L558) · [第 28 条 · 罚款区间](条文补录001.lean#L717) · [第 29 条 · 罚款区间](条文补录001.lean#L731) · [第 30 条 · 罚款区间](条文补录001.lean#L744) · [第 31 条 · 罚款区间](条文补录001.lean#L757) · [第 32 条 · 罚款区间](数值规则.lean#L236) · [第 33 条 · 罚款区间](条文补录001.lean#L770) · [第 34 条 · 罚款区间](条文补录001.lean#L783) · [第 35 条 · 任一情形](条文补录001.lean#L796) · [第 36 条 · 何时开始施行](条文补录14202.lean#L345) |
| [浙江省农作物病虫害防治条例](原文/浙江省农作物病虫害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5) | 31 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L65) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 地方工作方针中的主次和定位](条文补录34501.lean#L9) · [第 4 条 · 义务](行为规范003.lean#L266) · [第 5 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L72) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 7 条 · 义务](行为规范003.lean#L270) · [8](浙江省农作物病虫害防治条例.lean#L11) · [第 9 条 · 义务](行为规范003.lean#L274) · [第 10 条 · 义务](行为规范003.lean#L278) · [第 11 条 · 义务](行为规范003.lean#L282) · [第 12 条 · 义务](行为规范003.lean#L286) · [第 13 条 · 义务](行为规范003.lean#L290) · [第 14 条 · 义务](行为规范003.lean#L294) · [第 15 条 · 义务](行为规范003.lean#L298) · [16](浙江省农作物病虫害防治条例.lean#L25) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 18 条 · 义务](行为规范003.lean#L302) · [第 19 条 · 义务](行为规范003.lean#L306) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 21 条 · 义务](行为规范003.lean#L310) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 23 条 · 义务](行为规范003.lean#L314) · [第 24 条 · 义务](行为规范003.lean#L318) · [第 25 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 26 条 · 局部禁止事项与适用对象](条文补录21701.lean#L9) · [第 27 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 28 条 · 义务](行为规范003.lean#L322) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L247) · [第 30 条 · 罚款区间](数值规则.lean#L249) · [第 31 条 · 何时开始施行](条文补录001.lean#L816) |
| [浙江省农村集体资产管理条例](原文/浙江省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L24) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 5 条 · 并列三项任务](条文补录1101.lean#L325) · [第 6 条 · 义务](行为规范003.lean#L329) · [第 7 条 · 县级以上职责](条文补录701.lean#L534) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 9 条 · 义务](行为规范003.lean#L333) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 11 条 · 比例下限](条文补录101.lean#L530) · [第 12 条 · 义务](行为规范003.lean#L337) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 15 条 · 逐年办理](条文补录1201.lean#L468) · [第 16 条 · 普遍禁止](条文补录701.lean#L547) · [第 17 条 · 比例下限](条文补录101.lean#L545) · [第 18 条 · 义务](行为规范003.lean#L341) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 20 条 · 数量下限](条文补录101.lean#L569) · [第 21 条 · 义务](行为规范003.lean#L345) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 23 条 · 义务](行为规范003.lean#L349) · [第 24 条 · 主体许可行为](条文补录901.lean#L571) · [第 25 条 · 期限余量](数值规则.lean#L262) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L402) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 28 条 · 工作日数余量](条文补录001.lean#L829) · [第 29 条 · 办理管理主体](条文补录2201.lean#L246) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L260) · [第 31 条 · 及时办理](条文补录1201.lean#L481) · [32](浙江省农村集体资产管理条例.lean#L11) · [33](浙江省农村集体资产管理条例.lean#L27) · [第 34 条 · 义务](行为规范003.lean#L353) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 36 条 · 任一情形](条文补录001.lean#L844) · [第 37 条 · 数量下限](条文补录101.lean#L580) · [第 38 条 · 县级以上职责](条文补录701.lean#L560) · [第 39 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 40 条 · 义务](行为规范003.lean#L357) · [第 41 条 · 义务](行为规范003.lean#L361) · [第 42 条 · 义务](行为规范003.lean#L365) · [第 43 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L273) · [第 46 条 · 罚款区间](条文补录001.lean#L862) · [第 47 条 · 罚款区间](条文补录001.lean#L876) · [第 48 条 · 罚款区间](条文补录001.lean#L889) · [第 49 条 · 罚款区间](条文补录001.lean#L902) · [第 50 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 51 条 · 分项释义同一对象核对](条文补录9201.lean#L41) · [第 52 条 · 单独分句中的选择办理](条文补录16401.lean#L137) · [第 53 条 · 何时开始施行](条文补录14202.lean#L359) |
| [浙江省农民专业合作社条例](原文/浙江省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 同版术语及简称与属类核对](条文补录10801.lean#L29) · [第 4 条 · 普遍禁止](条文补录701.lean#L573) · [第 5 条 · 义务](行为规范003.lean#L372) · [第 6 条 · 全部条件](条文补录001.lean#L915) · [第 7 条 · 分项义务](条文补录301.lean#L535) · [第 8 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 9 条 · 阶段义务](条文补录501.lean#L197) · [第 10 条 · 期限余量](数值规则.lean#L277) · [第 11 条 · 合作社名称的四项组成](条文补录38602.lean#L7) · [第 12 条 · 分句条件义务](条文补录601.lean#L482) · [13](浙江省农民专业合作社条例.lean#L11) · [第 14 条 · 数量下限](条文补录101.lean#L594) · [第 15 条 · 清单职权适用](条文补录2001.lean#L125) · [第 16 条 · 条件义务](条文补录401.lean#L652) · [第 17 条 · 可选办理方式](条文补录3101.lean#L292) · [第 18 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [19](浙江省农民专业合作社条例.lean#L31) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 21 条 · 报告报送要求](条文补录2401.lean#L141) · [第 22 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 23 条 · 条件义务](条文补录401.lean#L665) · [第 24 条 · 何时开始施行](条文补录14202.lean#L373) |
| [浙江省动物防疫条例](原文/浙江省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0) | 39 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L567) · [第 3 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [4](浙江省动物防疫条例.lean#L11) · [第 5 条 · 义务](行为规范003.lean#L379) · [第 6 条 · 义务](行为规范003.lean#L383) · [第 7 条 · 义务](行为规范003.lean#L387) · [第 8 条 · 义务](行为规范003.lean#L391) · [第 9 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 10 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 11 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L27) · [第 12 条 · 义务](行为规范003.lean#L395) · [第 13 条 · 工作日数余量](条文补录001.lean#L934) · [第 14 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 15 条 · 分句条件义务](条文补录601.lean#L495) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 17 条 · 阶段义务](条文补录501.lean#L210) · [第 18 条 · 义务](行为规范003.lean#L399) · [19](浙江省动物防疫条例.lean#L40) · [第 20 条 · 地方行政责任与适用对象的列举](条文补录44101.lean#L7) · [第 21 条 · 并列义务](条文补录401.lean#L678) · [第 22 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 24 条 · 义务](行为规范003.lean#L403) · [第 25 条 · 并列行为核对](条文补录2301.lean#L152) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 28 条 · 公开、自愿或无偿等行为限定](条文补录36403.lean#L10) · [第 29 条 · 义务](行为规范003.lean#L407) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L286) · [第 31 条 · 罚款区间](条文补录001.lean#L948) · [第 32 条 · 罚款区间](条文补录001.lean#L961) · [第 33 条 · 罚款区间](数值规则.lean#L290) · [第 34 条 · 罚款区间](条文补录001.lean#L974) · [第 35 条 · 罚款区间](条文补录001.lean#L987) · [第 36 条 · 罚款区间](条文补录001.lean#L1001) · [第 37 条 · 罚款区间](条文补录001.lean#L1014) · [第 38 条 · 实验动物管理规定的适用分支](条文补录43301.lean#L7) · [第 39 条 · 何时开始施行](条文补录001.lean#L1030) |
| [浙江省劳动人事争议调解仲裁条例](原文/浙江省劳动人事争议调解仲裁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 4 条 · 选项和选项分句分别核对](条文补录10301.lean#L28) · [第 5 条 · 义务](行为规范003.lean#L414) · [第 6 条 · 义务](行为规范003.lean#L418) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L586) · [第 8 条 · 分项义务](条文补录301.lean#L583) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 10 条 · 期限余量](数值规则.lean#L303) · [第 11 条 · 条件许可行为](条文补录901.lean#L584) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 13 条 · 分项义务](条文补录301.lean#L602) · [第 14 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 15 条 · 可选行为记录](条文补录9901.lean#L221) · [第 16 条 · 公示公开要求](条文补录2401.lean#L154) · [第 17 条 · 直接负责事项](条文补录801.lean#L296) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 19 条 · 分句条件义务](条文补录601.lean#L508) · [第 20 条 · 条件义务](条文补录401.lean#L691) · [第 21 条 · 日数余量](条文补录001.lean#L1043) · [第 22 条 · 分句条件义务](条文补录601.lean#L521) · [第 23 条 · 分句条件义务](条文补录601.lean#L534) · [第 24 条 · 范围含有明示项目](条文补录21201.lean#L34) · [第 25 条 · 分句条件义务](条文补录601.lean#L547) · [第 26 条 · 条件许可行为](条文补录901.lean#L597) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 28 条 · 数量下限](条文补录101.lean#L607) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L152) · [30](浙江省劳动人事争议调解仲裁条例.lean#L11) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 32 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 33 条 · 条件义务](条文补录401.lean#L704) · [第 34 条 · 分项义务](条文补录301.lean#L623) · [第 35 条 · 条件义务](条文补录401.lean#L717) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 37 条 · 可选事项正反记录核对](条文补录9701.lean#L532) · [第 38 条 · 义务](行为规范003.lean#L422) · [第 39 条 · 日数余量](条文补录001.lean#L1057) · [40](浙江省劳动人事争议调解仲裁条例.lean#L34) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L299) · [第 44 条 · 任一情形](条文补录001.lean#L1075) · [第 45 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 46 条 · 任一情形](条文补录001.lean#L1091) · [第 47 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 48 条 · 何时开始施行](条文补录14202.lean#L387) |
| [浙江省劳动保障监察条例](原文/浙江省劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 4 条 · 义务](行为规范003.lean#L429) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 主体许可行为](条文补录901.lean#L610) · [第 8 条 · 实际情况和需要核对](条文补录7401.lean#L131) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 10 条 · 办理程度核对](条文补录2501.lean#L117) · [第 11 条 · 分句条件义务](条文补录601.lean#L560) · [第 12 条 · 未满周岁](条文补录101.lean#L619) · [第 13 条 · 条件义务](条文补录401.lean#L730) · [第 14 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L41) · [第 15 条 · 义务](行为规范003.lean#L433) · [第 16 条 · 阶段义务](条文补录501.lean#L223) · [第 17 条 · 条件权利行使](条文补录901.lean#L623) · [第 18 条 · 义务](行为规范003.lean#L437) · [第 19 条 · 鼓励事项](条文补录1501.lean#L404) · [第 20 条 · 数量上限](条文补录101.lean#L644) · [第 21 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 22 条 · 任一情形](条文补录001.lean#L1109) · [第 23 条 · 期限余量](数值规则.lean#L317) · [第 24 条 · 数量下限](条文补录101.lean#L655) · [第 25 条 · 如实提供](条文补录1201.lean#L520) · [26](浙江省劳动保障监察条例.lean#L11) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 28 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 29 条 · 日数余量](条文补录001.lean#L1125) · [第 30 条 · 工作日数余量](条文补录001.lean#L1138) · [31](浙江省劳动保障监察条例.lean#L27) · [第 32 条 · 工作日数余量](条文补录001.lean#L1153) · [第 33 条 · 义务](行为规范003.lean#L441) · [第 34 条 · 制定编制主体](条文补录2201.lean#L259) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L312) · [第 36 条 · 任一情形](条文补录001.lean#L1168) · [第 37 条 · 任一情形](条文补录001.lean#L1184) · [第 38 条 · 追责前提及认定核对](条文补录13701.lean#L137) · [第 39 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 40 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 41 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 42 条 · 何时开始施行](条文补录14202.lean#L401) |
| [浙江省医疗保障条例](原文/浙江省医疗保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488) | 59 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L642) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 4 条 · 义务](行为规范003.lean#L448) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L599) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 7 条 · 义务](行为规范003.lean#L452) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 9 条 · 范围含有明示项目](条文补录21201.lean#L56) · [第 10 条 · 参加职责核对](条文补录2801.lean#L260) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 12 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 13 条 · 主体许可行为](条文补录901.lean#L636) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [第 15 条 · 支持事项](条文补录1501.lean#L418) · [第 16 条 · 义务](行为规范003.lean#L456) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 19 条 · 条件义务](条文补录401.lean#L743) · [第 20 条 · 义务](行为规范003.lean#L460) · [第 21 条 · 条件许可行为](条文补录901.lean#L649) · [第 22 条 · 制定编制主体](条文补录2201.lean#L272) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 24 条 · 制定编制主体](条文补录2201.lean#L285) · [第 25 条 · 分句条件义务](条文补录601.lean#L573) · [第 26 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 27 条 · 县级以上职责](条文补录701.lean#L612) · [第 28 条 · 义务](行为规范003.lean#L464) · [第 29 条 · 完整前件与适用依据分支](条文补录13201.lean#L147) · [30](浙江省医疗保障条例.lean#L11) · [31](浙江省医疗保障条例.lean#L37) · [第 32 条 · 县级以上职责](条文补录701.lean#L625) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 34 条 · 适用语境与选择办理](条文补录13801.lean#L198) · [第 35 条 · 义务](行为规范003.lean#L468) · [第 36 条 · 义务](行为规范003.lean#L472) · [第 37 条 · 阶段义务](条文补录501.lean#L236) · [第 38 条 · 义务](行为规范003.lean#L476) · [第 39 条 · 义务](行为规范003.lean#L480) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 41 条 · 义务](行为规范003.lean#L484) · [第 42 条 · 条件义务](条文补录401.lean#L756) · [第 43 条 · 义务](行为规范003.lean#L488) · [第 44 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L202) · [第 45 条 · 义务](行为规范003.lean#L492) · [第 46 条 · 义务](行为规范003.lean#L496) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 48 条 · 义务](行为规范003.lean#L500) · [第 49 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 50 条 · 可选决策程序](条文补录3101.lean#L306) · [第 51 条 · 义务](行为规范003.lean#L504) · [第 52 条 · 义务](行为规范003.lean#L508) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L325) · [第 54 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 55 条 · 罚款区间](数值规则.lean#L330) · [第 56 条 · 明示规范层次和符合性](条文补录34601.lean#L10) · [第 57 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 58 条 · 条内完整释义与用语一致性](条文补录19401.lean#L100) · [第 59 条 · 何时开始施行](条文补录001.lean#L1202) |
| [浙江省华侨捐赠条例](原文/浙江省华侨捐赠条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 规定要求核对](条文补录1401.lean#L195) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [6](浙江省华侨捐赠条例.lean#L11) · [第 7 条 · 可选委托记录](条文补录9901.lean#L240) · [第 8 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 9 条 · 分句条件义务](条文补录601.lean#L586) · [第 10 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 11 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 12 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L45) · [第 13 条 · 分句条件义务](条文补录601.lean#L599) · [第 14 条 · 条件义务](条文补录401.lean#L769) · [第 15 条 · 捐赠建设工程受赠人默认责任](条文补录38201.lean#L7) · [第 16 条 · 规划方案核对](条文补录1401.lean#L208) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L208) · [第 18 条 · 报告报送要求](条文补录2401.lean#L167) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L363) · [20](浙江省华侨捐赠条例.lean#L28) · [第 21 条 · 罚款区间](数值规则.lean#L343) · [第 22 条 · 办理管理主体](条文补录2201.lean#L298) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 24 条 · 何时开始施行](条文补录14202.lean#L415) |
| [浙江省华侨权益保护条例](原文/浙江省华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 3 条 · 原则适用核对](条文补录3801.lean#L138) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 5 条 · 义务](行为规范003.lean#L515) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 7 条 · 主体许可行为](条文补录901.lean#L662) · [第 8 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 9 条 · 可选议事与提交程序](条文补录3101.lean#L320) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 12 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L881) · [14](浙江省华侨权益保护条例.lean#L11) · [第 15 条 · 可选行为记录](条文补录9901.lean#L259) · [第 16 条 · 支持事项](条文补录1501.lean#L432) · [17](浙江省华侨权益保护条例.lean#L31) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 20 条 · 完整前件与适用依据分支](条文补录13201.lean#L164) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L334) · [第 22 条 · 阶段禁止](条文补录501.lean#L249) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 24 条 · 条件许可行为](条文补录901.lean#L675) · [第 25 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L96) · [第 26 条 · 并列依据核对](条文补录2301.lean#L166) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L348) · [第 28 条 · 普遍禁止](条文补录701.lean#L638) · [第 29 条 · 可选申请及提议](条文补录3101.lean#L362) · [第 30 条 · 可选行为记录](条文补录9901.lean#L278) · [第 31 条 · 可选办理方式](条文补录3101.lean#L376) · [第 32 条 · 期限余量](数值规则.lean#L357) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 34 条 · 前件合读与选择办理](条文补录15301.lean#L443) · [第 35 条 · 何时开始施行](条文补录001.lean#L1215) |
| [浙江省南麂列岛国家级海洋自然保护区管理条例](原文/浙江省南麂列岛国家级海洋自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [2](浙江省南麂列岛国家级海洋自然保护区管理条例.lean#L11) · [第 3 条 · 并列义务](条文补录401.lean#L782) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [5](浙江省南麂列岛国家级海洋自然保护区管理条例.lean#L31) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 7 条 · 组织实施主体](条文补录2201.lean#L311) · [第 8 条 · 条件义务](条文补录401.lean#L795) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 13 条 · 登记备案要求](条文补录2401.lean#L180) · [第 14 条 · 义务](行为规范003.lean#L522) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 16 条 · 义务](行为规范003.lean#L526) · [第 17 条 · 分句条件义务](条文补录601.lean#L625) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 19 条 · 办理管理主体](条文补录2201.lean#L324) · [第 20 条 · 任一情形](条文补录001.lean#L1228) · [第 21 条 · 法律行政法规转致](条文补录1001.lean#L338) · [第 22 条 · 罚款区间](数值规则.lean#L373) · [第 23 条 · 罚款区间](条文补录001.lean#L1244) · [第 24 条 · 何时开始施行](条文补录14202.lean#L429) |
| [浙江省历史文化名城名镇名村保护条例](原文/浙江省历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 4 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 5 条 · 县级以上职责](条文补录701.lean#L651) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 义务](行为规范003.lean#L533) · [第 8 条 · 各级职责](条文补录701.lean#L664) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [10](浙江省历史文化名城名镇名村保护条例.lean#L11) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 12 条 · 列举条件择一核对](条文补录4201.lean#L95) · [第 13 条 · 报告报送要求](条文补录2401.lean#L193) · [第 14 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 15 条 · 会同办理](条文补录1201.lean#L533) · [第 16 条 · 日数余量](条文补录001.lean#L1257) · [第 17 条 · 清单义务适用](条文补录2001.lean#L139) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 19 条 · 数量下限](条文补录101.lean#L667) · [第 20 条 · 阶段义务](条文补录501.lean#L262) · [第 21 条 · 义务](行为规范003.lean#L537) · [第 22 条 · 期限余量](数值规则.lean#L386) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 25 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L198) · [27](浙江省历史文化名城名镇名村保护条例.lean#L37) · [第 28 条 · 事前履责分支核对](条文补录3701.lean#L194) · [第 29 条 · 数量下限](条文补录101.lean#L680) · [第 30 条 · 条件义务](条文补录401.lean#L808) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 32 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 33 条 · 义务](行为规范003.lean#L541) · [第 34 条 · 并列行为核对](条文补录2301.lean#L180) · [第 35 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 36 条 · 会同办理](条文补录1201.lean#L546) · [第 37 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 38 条 · 可选行为记录](条文补录9901.lean#L297) · [第 39 条 · 鼓励事项](条文补录1501.lean#L446) · [第 40 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 41 条 · 条件义务](条文补录401.lean#L821) · [第 42 条 · 周期办理](条文补录1201.lean#L559) · [第 43 条 · 阶段义务](条文补录501.lean#L275) · [第 44 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L351) · [第 46 条 · 罚款区间](条文补录001.lean#L1271) · [第 47 条 · 罚款区间](条文补录001.lean#L1288) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 50 条 · 任一情形](条文补录001.lean#L1301) · [第 51 条 · 可选事项正反记录核对](条文补录9701.lean#L572) · [第 52 条 · 何时开始施行](条文补录14202.lean#L443) |
| [浙江省县、乡两级人民代表大会代表选举实施细则](原文/浙江省县、乡两级人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5) | 62 | [第 1 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L126) · [第 4 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 6 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L27) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 8 条 · 条件许可行为](条文补录901.lean#L688) · [第 9 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L11) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 11 条 · 条件许可行为](条文补录901.lean#L701) · [第 12 条 · 条件义务](条文补录401.lean#L834) · [第 13 条 · 分项义务](条文补录301.lean#L658) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 15 条 · 数量上限](条文补录101.lean#L692) · [第 16 条 · 决定审批主体](条文补录2201.lean#L337) · [第 17 条 · 期限余量](数值规则.lean#L400) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 19 条 · 可选行为记录](条文补录9901.lean#L316) · [20](浙江省县、乡两级人民代表大会代表选举实施细则.lean#L11) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 23 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 24 条 · 适用语境与选择办理](条文补录13801.lean#L215) · [第 25 条 · 年满周岁](条文补录101.lean#L706) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 28 条 · 选民登记所需的独立确认](条文补录33001.lean#L9) · [29](浙江省县、乡两级人民代表大会代表选举实施细则.lean#L32) · [第 30 条 · 服刑地选区登记条件](条文补录38202.lean#L7) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 32 条 · 停止行使选举权利的决定来源和时间](条文补录33002.lean#L9) · [第 33 条 · 日数余量](条文补录001.lean#L1318) · [第 34 条 · 条件义务](条文补录401.lean#L847) · [第 35 条 · 义务与禁止](条文补录601.lean#L651) · [第 36 条 · 公告发布主体](条文补录2201.lean#L350) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 39 条 · 普遍禁止](条文补录701.lean#L677) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 41 条 · 分句条件义务](条文补录601.lean#L664) · [第 42 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 43 条 · 数量上限](条文补录101.lean#L717) · [第 44 条 · 两条可选路径核对](条文补录15002.lean#L11) · [第 45 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 46 条 · 普遍禁止](条文补录701.lean#L690) · [第 47 条 · 立即办理](条文补录1201.lean#L572) · [第 48 条 · 过半数](条文补录101.lean#L732) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 50 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 51 条 · 条件义务](条文补录401.lean#L860) · [第 52 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 53 条 · 禁止](行为规范003.lean#L548) · [第 54 条 · 行使条件与完整事项](条文补录2101.lean#L454) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L116) · [第 56 条 · 过半数](条文补录101.lean#L747) · [第 57 条 · 条件义务](条文补录401.lean#L873) · [第 58 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 59 条 · 数量下限](条文补录101.lean#L761) · [第 60 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 61 条 · 及时办理](条文补录1201.lean#L585) · [第 62 条 · 何时开始施行](条文补录14202.lean#L457) |
| [浙江省县级以上人民政府行政执法监督条例](原文/浙江省县级以上人民政府行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [2](浙江省县级以上人民政府行政执法监督条例.lean#L11) · [第 3 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 7 条 · 义务](行为规范003.lean#L555) · [第 8 条 · 义务](行为规范003.lean#L559) · [9](浙江省县级以上人民政府行政执法监督条例.lean#L50) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 11 条 · 义务](行为规范003.lean#L563) · [第 12 条 · 义务](行为规范003.lean#L567) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 14 条 · 义务](行为规范003.lean#L571) · [第 15 条 · 如实提供](条文补录1201.lean#L598) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 17 条 · 日数余量](条文补录001.lean#L1332) · [第 18 条 · 期限余量](数值规则.lean#L414) · [第 19 条 · 义务](行为规范003.lean#L575) · [第 20 条 · 任一情形](条文补录001.lean#L1346) · [第 21 条 · 任一情形](条文补录001.lean#L1368) · [第 22 条 · 处分对象及认定核对](条文补录13701.lean#L155) · [第 23 条 · 可选事项正反记录核对](条文补录9701.lean#L612) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 25 条 · 何时开始施行](条文补录14202.lean#L474) |
| [浙江省反不正当竞争条例](原文/浙江省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 3 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 4 条 · 县级以上职责](条文补录701.lean#L703) · [第 5 条 · 义务](行为规范003.lean#L582) · [第 6 条 · 义务](行为规范003.lean#L586) · [第 7 条 · 加强工作](条文补录1701.lean#L129) · [第 8 条 · 义务](行为规范003.lean#L590) · [第 9 条 · 按项核对明列禁止](条文补录9301.lean#L148) · [第 10 条 · 普遍禁止](条文补录701.lean#L716) · [11](浙江省反不正当竞争条例.lean#L11) · [第 12 条 · 任一情形](条文补录001.lean#L1385) · [13](浙江省反不正当竞争条例.lean#L48) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L479) · [第 15 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 16 条 · 适用语境与禁止行为](条文补录13801.lean#L232) · [第 17 条 · 列举禁令的行为命中](条文补录12801.lean#L46) · [第 18 条 · 义务](行为规范003.lean#L594) · [第 19 条 · 义务](行为规范003.lean#L598) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 21 条 · 规定要求核对](条文补录1401.lean#L221) · [第 22 条 · 如实提供](条文补录1201.lean#L611) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 24 条 · 条件义务](条文补录401.lean#L886) · [第 25 条 · 法律行政法规转致](条文补录1001.lean#L364) · [第 26 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 27 条 · 罚款区间](条文补录001.lean#L1404) · [第 28 条 · 罚款区间](数值规则.lean#L428) · [第 29 条 · 罚款区间](条文补录001.lean#L1418) · [第 30 条 · 罚款区间](条文补录001.lean#L1431) · [第 31 条 · 任一情形](条文补录001.lean#L1444) · [第 32 条 · 何时开始施行](条文补录14202.lean#L488) |
| [浙江省反走私综合治理规定](原文/浙江省反走私综合治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L683) · [第 3 条 · 义务](行为规范003.lean#L605) · [第 4 条 · 义务](行为规范003.lean#L609) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 7 条 · 义务](行为规范003.lean#L613) · [第 8 条 · 数量下限](条文补录101.lean#L774) · [第 9 条 · 工作日数余量](条文补录001.lean#L1463) · [10](浙江省反走私综合治理规定.lean#L11) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L497) · [第 12 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 14 条 · 条件义务](条文补录401.lean#L899) · [第 15 条 · 条文主体的权限与职责类型](条文补录32402.lean#L8) · [第 16 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 17 条 · 罚款区间](数值规则.lean#L441) · [18](浙江省反走私综合治理规定.lean#L36) · [第 19 条 · 任一情形](条文补录001.lean#L1478) · [第 20 条 · 何时开始施行](条文补录001.lean#L1496) |
| [浙江省发展规划条例](原文/浙江省发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L699) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 5 条 · 义务](行为规范003.lean#L620) · [第 6 条 · 义务](行为规范003.lean#L624) · [第 7 条 · 制定编制主体](条文补录2201.lean#L363) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 9 条 · 义务](行为规范003.lean#L628) · [第 10 条 · 明确事项核对](条文补录3001.lean#L129) · [第 11 条 · 条内完整释义与用语一致性](条文补录19401.lean#L118) · [第 12 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L58) · [13](浙江省发展规划条例.lean#L11) · [第 14 条 · 分句条件禁止](条文补录601.lean#L703) · [第 15 条 · 明确事项核对](条文补录3001.lean#L142) · [第 16 条 · 征求职责核对](条文补录2801.lean#L273) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L389) · [第 19 条 · 阶段义务](条文补录501.lean#L288) · [第 20 条 · 义务](行为规范003.lean#L632) · [第 21 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 22 条 · 阶段义务](条文补录501.lean#L301) · [第 23 条 · 期限余量](数值规则.lean#L455) · [第 24 条 · 分项义务](条文补录301.lean#L716) · [第 25 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 26 条 · 义务](行为规范003.lean#L636) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 29 条 · 直接负责事项](条文补录801.lean#L356) · [第 30 条 · 义务](行为规范003.lean#L640) · [第 31 条 · 义务](行为规范003.lean#L644) · [第 32 条 · 规划方案核对](条文补录1401.lean#L234) · [第 33 条 · 组织实施主体](条文补录2201.lean#L376) · [第 34 条 · 义务](行为规范003.lean#L648) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L716) · [第 36 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 37 条 · 组织职责核对](条文补录2801.lean#L286) · [第 38 条 · 登记备案要求](条文补录2401.lean#L206) · [第 39 条 · 逐年办理](条文补录1201.lean#L624) · [第 40 条 · 义务](行为规范003.lean#L652) · [第 41 条 · 职责分工事项](条文补录801.lean#L371) · [第 42 条 · 义务限定核对·用途限定](条文补录10001.lean#L117) · [43](浙江省发展规划条例.lean#L33) · [第 44 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 45 条 · 何时开始施行](条文补录001.lean#L1509) |
| [浙江省可再生能源开发利用促进条例](原文/浙江省可再生能源开发利用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10) | 41 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L137) · [第 2 条 · 地域和事项](条文补录301.lean#L733) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 4 条 · 义务](行为规范003.lean#L659) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L729) · [第 6 条 · 义务](行为规范003.lean#L663) · [7](浙江省可再生能源开发利用促进条例.lean#L11) · [第 8 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 9 条 · 县级以上职责](条文补录701.lean#L742) · [第 10 条 · 阶段禁止](条文补录501.lean#L314) · [第 11 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 15 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 16 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 17 条 · 义务](行为规范003.lean#L667) · [第 18 条 · 义务](行为规范003.lean#L671) · [第 19 条 · 义务](行为规范003.lean#L675) · [第 20 条 · 义务](行为规范003.lean#L679) · [第 21 条 · 义务](行为规范003.lean#L683) · [第 22 条 · 鼓励事项](条文补录1501.lean#L460) · [第 23 条 · 义务](行为规范003.lean#L687) · [第 24 条 · 义务](行为规范003.lean#L691) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 26 条 · 鼓励事项](条文补录1501.lean#L474) · [第 27 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L7) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [31](浙江省可再生能源开发利用促进条例.lean#L29) · [第 32 条 · 条件许可行为](条文补录901.lean#L714) · [第 33 条 · 条件许可行为](条文补录901.lean#L727) · [第 34 条 · 条件义务](条文补录401.lean#L912) · [第 35 条 · 明列事项的承办核对](条文补录15006.lean#L12) · [第 36 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 37 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 38 条 · 法律行政法规转致](条文补录1001.lean#L377) · [第 39 条 · 任一情形](条文补录001.lean#L1522) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 41 条 · 何时开始施行](条文补录14202.lean#L502) |
| [浙江省台湾同胞投资保障条例](原文/浙江省台湾同胞投资保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 条件授权分支核对](条文补录3701.lean#L236) · [第 3 条 · 义务](行为规范003.lean#L698) · [第 4 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 5 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 6 条 · 许可条件与依据](条文补录2101.lean#L480) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 9 条 · 政策表述与资格](条文补录1901.lean#L937) · [第 10 条 · 鼓励事项](条文补录1501.lean#L488) · [第 11 条 · 为字限定与同案行为核对](条文补录8101.lean#L101) · [12](浙江省台湾同胞投资保障条例.lean#L11) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 15 条 · 义务](行为规范003.lean#L702) · [第 16 条 · 支持事项](条文补录1501.lean#L502) · [第 17 条 · 鼓励事项](条文补录1501.lean#L516) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L168) · [19](浙江省台湾同胞投资保障条例.lean#L29) · [第 20 条 · 分句条件义务](条文补录601.lean#L729) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L551) · [第 22 条 · 县级以上职责](条文补录701.lean#L755) · [第 23 条 · 可选办理方式](条文补录3101.lean#L390) · [第 24 条 · 条件许可行为](条文补录901.lean#L740) · [第 25 条 · 公示公开要求](条文补录2401.lean#L219) · [第 26 条 · 期限余量](数值规则.lean#L469) · [第 27 条 · 可选办理方式](条文补录3101.lean#L404) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 30 条 · 何时开始施行](条文补录14202.lean#L516) |
| [浙江省司法鉴定管理条例](原文/浙江省司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L299) · [第 6 条 · 并列原则核对](条文补录1401.lean#L247) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L145) · [第 9 条 · 全部条件](条文补录001.lean#L1540) · [第 10 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 11 条 · 工作日数余量](条文补录001.lean#L1559) · [第 12 条 · 期限余量](数值规则.lean#L484) · [第 13 条 · 条件义务](条文补录401.lean#L925) · [第 14 条 · 分句条件义务](条文补录601.lean#L742) · [第 15 条 · 任一情形](条文补录001.lean#L1573) · [第 16 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L506) · [第 18 条 · 可选行为记录](条文补录9901.lean#L335) · [第 19 条 · 办理程度核对](条文补录2501.lean#L130) · [第 20 条 · 义务](行为规范003.lean#L709) · [第 21 条 · 义务](行为规范003.lean#L713) · [第 22 条 · 义务](行为规范003.lean#L717) · [第 23 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 24 条 · 直接负责事项](条文补录801.lean#L386) · [第 25 条 · 义务](行为规范003.lean#L721) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [27](浙江省司法鉴定管理条例.lean#L11) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 29 条 · 分句条件义务](条文补录601.lean#L755) · [第 30 条 · 条件许可行为](条文补录901.lean#L753) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 32 条 · 条件义务](条文补录401.lean#L938) · [第 33 条 · 日数余量](条文补录001.lean#L1592) · [34](浙江省司法鉴定管理条例.lean#L26) · [第 35 条 · 日数余量](条文补录001.lean#L1612) · [第 36 条 · 列举情形之一](条文补录301.lean#L750) · [第 37 条 · 列举情形之一](条文补录301.lean#L775) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 39 条 · 阶段义务](条文补录501.lean#L327) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 41 条 · 通知告知要求](条文补录2401.lean#L232) · [第 42 条 · 同案履行及禁止核对](条文补录6001.lean#L160) · [第 43 条 · 倍数罚款](条文补录101.lean#L786) · [第 44 条 · 任一情形](条文补录001.lean#L1628) · [第 45 条 · 倍数罚款](条文补录101.lean#L800) · [第 46 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 47 条 · 倍数罚款](条文补录101.lean#L823) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 49 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 51 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 52 条 · 何时开始施行](条文补录14202.lean#L530) |
| [浙江省各级人民代表大会常务委员会监督条例](原文/浙江省各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 原则适用核对](条文补录3801.lean#L152) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 8 条 · 明确事项核对](条文补录3001.lean#L155) · [第 9 条 · 义务](行为规范003.lean#L728) · [第 10 条 · 逐年办理](条文补录1201.lean#L637) · [第 11 条 · 及时办理](条文补录1201.lean#L650) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L418) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 14 条 · 日数余量](条文补录001.lean#L1644) · [第 15 条 · 条件许可行为](条文补录901.lean#L766) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L432) · [第 19 条 · 义务](行为规范003.lean#L732) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L446) · [第 21 条 · 按项核对审议与决定事项](条文补录9301.lean#L165) · [第 22 条 · 明示办理依据和办理记录](条文补录10901.lean#L165) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 24 条 · 条件义务](条文补录401.lean#L951) · [第 25 条 · 义务](行为规范003.lean#L736) · [第 26 条 · 义务](行为规范003.lean#L740) · [第 27 条 · 义务](行为规范003.lean#L744) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 29 条 · 条件许可行为](条文补录901.lean#L779) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L545) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 35 条 · 及时办理](条文补录1201.lean#L663) · [第 36 条 · 义务](行为规范003.lean#L748) · [第 37 条 · 登记备案要求](条文补录2401.lean#L245) · [第 38 条 · 明示办理依据和办理记录](条文补录10901.lean#L182) · [第 39 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L460) · [第 41 条 · 主体许可行为](条文补录901.lean#L792) · [42](浙江省各级人民代表大会常务委员会监督条例.lean#L11) · [第 43 条 · 条件许可行为](条文补录901.lean#L805) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 45 条 · 参照事件与行动次序核对](条文补录8201.lean#L56) · [第 46 条 · 阶段义务](条文补录501.lean#L340) · [第 47 条 · 期限余量](数值规则.lean#L497) · [第 48 条 · 说明与告知内容核对](条文补录3001.lean#L168) · [第 49 条 · 可选事项正反记录核对](条文补录9701.lean#L632) · [第 50 条 · 条件许可行为](条文补录901.lean#L818) · [第 51 条 · 前件和对应事项之同时办理](条文补录19501.lean#L206) · [52](浙江省各级人民代表大会常务委员会监督条例.lean#L27) · [第 53 条 · 本地机关的归属和特定职务](条文补录31401.lean#L73) · [第 54 条 · 按项核对可选方式](条文补录9301.lean#L182) · [第 55 条 · 可选委托、授权及邀请](条文补录3101.lean#L474) · [第 56 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 57 条 · 何时开始施行](条文补录001.lean#L1660) |
| [浙江省各级人民代表大会常务委员会讨论决定重大事项的规定](原文/浙江省各级人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 4 条 · 前一环节结束后的事项时序](条文补录14815.lean#L12) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 6 条 · 报告报送要求](条文补录2401.lean#L258) · [第 7 条 · 义务](行为规范001.lean#L395) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 9 条 · 清单义务适用](条文补录2001.lean#L153) · [10](浙江省各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L781) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [14](浙江省各级人民代表大会常务委员会讨论决定重大事项的规定.lean#L28) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 16 条 · 报告报送要求](条文补录2401.lean#L271) · [第 17 条 · 条件与行为同案核对](条文补录8201.lean#L71) · [第 18 条 · 条件许可行为](条文补录901.lean#L831) · [第 19 条 · 条件许可行为](条文补录901.lean#L844) · [第 20 条 · 并列公开核对](条文补录2301.lean#L194) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L558) · [第 22 条 · 何时开始施行](条文补录14202.lean#L544) |
| [浙江省合同行为管理监督规定](原文/浙江省合同行为管理监督规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L155) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 阶段义务](条文补录501.lean#L353) · [第 4 条 · 义务](行为规范003.lean#L755) · [第 5 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 6 条 · 主体许可行为](条文补录901.lean#L857) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L488) · [第 8 条 · 日数余量](条文补录001.lean#L1673) · [第 9 条 · 条件授权分支核对](条文补录3701.lean#L292) · [第 10 条 · 条件义务](条文补录401.lean#L964) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 13 条 · 义务](行为规范003.lean#L759) · [第 14 条 · 条件许可行为](条文补录901.lean#L870) · [第 15 条 · 条件义务](条文补录401.lean#L977) · [第 16 条 · 分项禁止](条文补录301.lean#L795) · [17](浙江省合同行为管理监督规定.lean#L11) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L320) · [19](浙江省合同行为管理监督规定.lean#L29) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 21 条 · 限期指令核对](条文补录2601.lean#L54) · [第 22 条 · 罚款区间](数值规则.lean#L513) · [第 23 条 · 任一情形](条文补录001.lean#L1694) · [第 24 条 · 何时开始施行](条文补录14202.lean#L558) |
| [浙江省哲学社会科学工作促进条例](原文/浙江省哲学社会科学工作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L816) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 4 条 · 编制文件](条文补录1601.lean#L402) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L530) · [6](浙江省哲学社会科学工作促进条例.lean#L11) · [第 7 条 · 清单职责适用](条文补录2001.lean#L167) · [第 8 条 · 并列三项任务](条文补录1101.lean#L338) · [第 9 条 · 义务](行为规范001.lean#L402) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 13 条 · 义务](行为规范001.lean#L406) · [14](浙江省哲学社会科学工作促进条例.lean#L40) · [第 15 条 · 并列四项任务](条文补录1101.lean#L351) · [第 16 条 · 义务](行为规范001.lean#L410) · [第 17 条 · 并列三项任务](条文补录1101.lean#L364) · [第 18 条 · 直接负责事项](条文补录801.lean#L401) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 20 条 · 义务](行为规范001.lean#L414) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L768) · [第 22 条 · 免费办理](条文补录1201.lean#L676) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L544) · [第 24 条 · 周期办理](条文补录1201.lean#L689) · [第 25 条 · 会同办理](条文补录1201.lean#L702) · [第 26 条 · 支持事项](条文补录1501.lean#L558) · [第 27 条 · 义务](行为规范001.lean#L418) · [第 28 条 · 义务](行为规范001.lean#L422) · [第 29 条 · 义务](行为规范001.lean#L426) · [第 30 条 · 义务](行为规范001.lean#L430) · [第 31 条 · 义务](行为规范001.lean#L434) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 34 条 · 何时开始施行](条文补录14202.lean#L572) |
| [浙江省固体废物污染环境防治条例](原文/浙江省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f) | 67 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L173) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 5 条 · 义务](行为规范003.lean#L766) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 7 条 · 义务](行为规范003.lean#L770) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 9 条 · 义务](行为规范003.lean#L774) · [第 10 条 · 义务](行为规范003.lean#L778) · [第 11 条 · 义务](行为规范003.lean#L782) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L415) · [第 14 条 · 义务](行为规范003.lean#L786) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 16 条 · 义务](行为规范003.lean#L790) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 18 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [19](浙江省固体废物污染环境防治条例.lean#L11) · [第 20 条 · 工作日数余量](条文补录001.lean#L1712) · [第 21 条 · 条件禁止](条文补录401.lean#L990) · [第 22 条 · 义务](行为规范003.lean#L794) · [第 23 条 · 义务](行为规范003.lean#L798) · [第 24 条 · 阶段义务](条文补录501.lean#L366) · [第 25 条 · 督促职责核对](条文补录2801.lean#L338) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 27 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 28 条 · 条件许可行为](条文补录901.lean#L883) · [第 29 条 · 义务](行为规范003.lean#L802) · [第 30 条 · 义务](行为规范003.lean#L806) · [第 31 条 · 义务](行为规范003.lean#L810) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 33 条 · 义务](行为规范003.lean#L814) · [第 34 条 · 义务](行为规范003.lean#L818) · [第 35 条 · 鼓励事项](条文补录1501.lean#L572) · [第 36 条 · 分句条件义务](条文补录601.lean#L807) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 40 条 · 义务](行为规范003.lean#L822) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L820) · [42](浙江省固体废物污染环境防治条例.lean#L30) · [第 43 条 · 义务](行为规范003.lean#L826) · [第 44 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 46 条 · 义务](行为规范003.lean#L830) · [第 47 条 · 职责分工事项](条文补录801.lean#L416) · [第 48 条 · 分句条件义务](条文补录601.lean#L833) · [第 49 条 · 义务](行为规范003.lean#L834) · [第 50 条 · 义务](行为规范003.lean#L838) · [第 51 条 · 主体许可行为](条文补录901.lean#L896) · [第 52 条 · 分句条件义务](条文补录601.lean#L846) · [第 53 条 · 义务](行为规范003.lean#L842) · [第 54 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 55 条 · 义务](行为规范003.lean#L846) · [第 56 条 · 法律行政法规转致](条文补录1001.lean#L403) · [第 57 条 · 罚款区间](条文补录001.lean#L1727) · [第 58 条 · 罚款区间](条文补录001.lean#L1740) · [第 59 条 · 罚款区间](条文补录001.lean#L1753) · [第 60 条 · 罚款区间](条文补录001.lean#L1767) · [第 61 条 · 罚款区间](条文补录001.lean#L1780) · [第 62 条 · 罚款区间](条文补录001.lean#L1793) · [第 63 条 · 罚款区间](条文补录001.lean#L1807) · [第 64 条 · 罚款区间](数值规则.lean#L527) · [第 65 条 · 罚款区间](条文补录001.lean#L1820) · [第 66 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 67 条 · 何时开始施行](条文补录14202.lean#L586) |
| [浙江省国土空间规划条例](原文/浙江省国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L833) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 义务](行为规范003.lean#L853) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 义务](行为规范003.lean#L857) · [第 7 条 · 义务](行为规范003.lean#L861) · [第 8 条 · 普遍禁止](条文补录701.lean#L781) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 10 条 · 日数余量](条文补录001.lean#L1833) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 12 条 · 列举情形之一](条文补录301.lean#L851) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [15](浙江省国土空间规划条例.lean#L11) · [第 16 条 · 任一情形](条文补录001.lean#L1848) · [第 17 条 · 分句条件义务](条文补录601.lean#L859) · [第 18 条 · 组织实施主体](条文补录2201.lean#L389) · [第 19 条 · 条件许可行为](条文补录901.lean#L909) · [第 20 条 · 前件和对应事项之事后办理](条文补录19501.lean#L224) · [第 21 条 · 条件义务](条文补录401.lean#L1003) · [第 22 条 · 明确事项核对](条文补录3001.lean#L181) · [第 23 条 · 制度运行与推行核对](条文补录14807.lean#L11) · [第 24 条 · 主体许可行为](条文补录901.lean#L922) · [第 25 条 · 条件义务](条文补录401.lean#L1016) · [第 26 条 · 并列行为核对](条文补录2301.lean#L208) · [第 27 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 29 条 · 条件义务](条文补录401.lean#L1029) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L267) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 32 条 · 办理程度核对](条文补录2501.lean#L169) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 35 条 · 组织活动](条文补录1701.lean#L142) · [第 36 条 · 并列两项任务](条文补录1101.lean#L377) · [第 37 条 · 条件义务](条文补录401.lean#L1042) · [第 38 条 · 分句条件义务](条文补录601.lean#L872) · [第 39 条 · 条件许可行为](条文补录901.lean#L935) · [第 40 条 · 条件许可行为](条文补录901.lean#L948) · [第 41 条 · 分句条件义务](条文补录601.lean#L885) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 43 条 · 工作日数余量](条文补录001.lean#L1866) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 49 条 · 并列依据核对](条文补录2301.lean#L222) · [50](浙江省国土空间规划条例.lean#L43) · [第 51 条 · 办理管理主体](条文补录2201.lean#L402) · [第 52 条 · 并列义务](条文补录401.lean#L1055) · [第 53 条 · 工作日数余量](条文补录001.lean#L1881) · [第 54 条 · 工作日数余量](条文补录001.lean#L1896) · [第 55 条 · 条件义务](条文补录401.lean#L1068) · [第 56 条 · 规定要求核对](条文补录1401.lean#L260) · [第 57 条 · 条件下的两项义务](条文补录601.lean#L898) · [第 58 条 · 条件义务](条文补录401.lean#L1081) · [第 59 条 · 数量上限](条文补录101.lean#L847) · [第 60 条 · 数量上限](条文补录101.lean#L860) · [第 61 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 62 条 · 条件禁止](条文补录401.lean#L1094) · [第 63 条 · 数量上限](条文补录101.lean#L874) · [第 64 条 · 义务](行为规范003.lean#L865) · [第 65 条 · 义务](行为规范003.lean#L869) · [第 66 条 · 加强工作](条文补录1701.lean#L155) · [第 67 条 · 及时办理](条文补录1201.lean#L715) · [第 68 条 · 会同办理](条文补录1201.lean#L728) · [第 69 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 70 条 · 加强工作](条文补录1701.lean#L168) · [第 71 条 · 法律行政法规转致](条文补录1001.lean#L416) · [第 72 条 · 任一情形](条文补录001.lean#L1911) · [第 73 条 · 责令事项核对](条文补录2601.lean#L68) · [第 74 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 75 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 76 条 · 罚款区间](条文补录001.lean#L1930) · [第 77 条 · 限期指令核对](条文补录2601.lean#L82) · [第 78 条 · 罚款区间](条文补录001.lean#L1943) · [第 79 条 · 数量下限](条文补录101.lean#L888) · [第 80 条 · 期限余量](数值规则.lean#L540) · [第 81 条 · 明示办理依据和办理记录](条文补录10901.lean#L199) · [第 82 条 · 何时开始施行](条文补录14202.lean#L600) |
| [浙江省国有土地上房屋征收与补偿条例](原文/浙江省国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L871) · [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 直接负责事项](条文补录801.lean#L446) · [第 5 条 · 主体许可行为](条文补录901.lean#L961) · [第 6 条 · 义务](行为规范003.lean#L876) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 8 条 · 事后履责分支核对](条文补录3701.lean#L334) · [第 9 条 · 阶段义务](条文补录501.lean#L379) · [第 10 条 · 分项义务](条文补录301.lean#L887) · [第 11 条 · 数量下限](条文补录101.lean#L900) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L220) · [13](浙江省国有土地上房屋征收与补偿条例.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L1956) · [第 15 条 · 适用语境与禁止行为](条文补录13801.lean#L317) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L924) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 18 条 · 日数余量](条文补录001.lean#L1969) · [第 19 条 · 期限余量](数值规则.lean#L554) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [21](浙江省国有土地上房屋征收与补偿条例.lean#L27) · [第 22 条 · 制定编制主体](条文补录2201.lean#L415) · [第 23 条 · 阶段义务](条文补录501.lean#L392) · [第 24 条 · 条件义务](条文补录401.lean#L1107) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 28 条 · 条件义务](条文补录401.lean#L1120) · [第 29 条 · 日数余量](条文补录001.lean#L1985) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 31 条 · 比例下限](条文补录101.lean#L915) · [第 32 条 · 日数余量](条文补录001.lean#L2000) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 34 条 · 义务限定核对·依据或标准](条文补录10001.lean#L138) · [第 35 条 · 分句条件义务](条文补录601.lean#L937) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 38 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L159) · [第 39 条 · 何时开始施行](条文补录14202.lean#L614) |
| [浙江省国防教育条例](原文/浙江省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634) | 33 | [第 1 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L10) · [第 2 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L7) · [第 3 条 · 教育方式结合与方针要素](条文补录32501.lean#L8) · [第 4 条 · 公民教育的权利及义务并存](条文补录32502.lean#L8) · [第 5 条 · 地方机关的辖区与机构类别](条文补录32005.lean#L9) · [第 6 条 · 同一事项的多项并列要求](条文补录32006.lean#L8) · [第 7 条 · 行政区域与归属范围](条文补录32001.lean#L8) · [第 8 条 · 条文主体的权限与职责类型](条文补录32402.lean#L28) · [第 9 条 · 直接负责事项](条文补录801.lean#L461) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L794) · [第 11 条 · 办理程度核对](条文补录2501.lean#L182) · [第 12 条 · 教育类别的明示区分](条文补录32503.lean#L8) · [第 13 条 · 主体许可行为](条文补录901.lean#L974) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 15 条 · 义务](行为规范003.lean#L883) · [第 16 条 · 地方机构职责与政策事项的具体对应](条文补录43101.lean#L24) · [第 17 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L24) · [第 18 条 · 义务](行为规范003.lean#L887) · [第 19 条 · 义务](行为规范003.lean#L891) · [第 20 条 · 办事时间与组织方式的限定](条文补录36401.lean#L29) · [第 21 条 · 义务](行为规范003.lean#L895) · [第 22 条 · 并列行为核对](条文补录2301.lean#L236) · [第 23 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L41) · [第 24 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L8) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L502) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L586) · [第 27 条 · 县级以上地方机关的种类和层级](条文补录32008.lean#L9) · [28](浙江省国防教育条例.lean#L11) · [29](浙江省国防教育条例.lean#L38) · [第 30 条 · 条件义务](条文补录401.lean#L1133) · [第 31 条 · 任一情形](条文补录001.lean#L2014) · [第 32 条 · 责令事项核对](条文补录2601.lean#L96) · [第 33 条 · 何时开始施行](条文补录32002.lean#L14) |
| [浙江省土地整治条例](原文/浙江省土地整治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [第 4 条 · 本级或同级预算列入核对](条文补录12101.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L476) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 7 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 8 条 · 阶段义务](条文补录501.lean#L405) · [第 9 条 · 明确事项核对](条文补录3001.lean#L194) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L298) · [11](浙江省土地整治条例.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L2032) · [第 13 条 · 分句条件义务](条文补录601.lean#L950) · [第 14 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 15 条 · 比例下限](条文补录101.lean#L930) · [第 16 条 · 清单义务适用](条文补录2001.lean#L181) · [第 17 条 · 期限余量](数值规则.lean#L569) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 19 条 · 阶段禁止](条文补录501.lean#L418) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 21 条 · 条件禁止](条文补录401.lean#L1146) · [第 22 条 · 组织实施主体](条文补录2201.lean#L428) · [第 23 条 · 数量下限](条文补录101.lean#L945) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 25 条 · 并列两项任务](条文补录1101.lean#L390) · [第 26 条 · 清单许可适用](条文补录2001.lean#L195) · [27](浙江省土地整治条例.lean#L35) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 29 条 · 分句条件义务](条文补录601.lean#L963) · [第 30 条 · 义务](行为规范003.lean#L902) · [第 31 条 · 义务](行为规范003.lean#L906) · [第 32 条 · 义务](行为规范003.lean#L910) · [第 33 条 · 禁止](行为规范003.lean#L914) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L429) · [第 35 条 · 列举情形之一](条文补录301.lean#L913) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 37 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 38 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 39 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 40 条 · 两类引用要求核对](条文补录5201.lean#L297) · [第 41 条 · 何时开始施行](条文补录14202.lean#L628) |
| [浙江省土地监察条例](原文/浙江省土地监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 直接负责事项](条文补录801.lean#L491) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 5 条 · 本地机关的归属和特定职务](条文补录31401.lean#L89) · [第 6 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 8 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 10 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 11 条 · 条件权利行使](条文补录901.lean#L987) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 15 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 16 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L26) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [19](浙江省土地监察条例.lean#L11) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [21](浙江省土地监察条例.lean#L28) · [第 22 条 · 本级机关与本地层级的匹配](条文补录30401.lean#L63) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L695) · [第 24 条 · 条件权利行使](条文补录901.lean#L1000) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 26 条 · 期限余量](数值规则.lean#L582) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 28 条 · 数量下限](条文补录101.lean#L958) · [第 29 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L75) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 32 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 36 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 39 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L147) · [第 40 条 · 何时开始施行](条文补录14202.lean#L642) |
| [浙江省土地管理条例](原文/浙江省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 3 条 · 义务](行为规范003.lean#L921) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 义务](行为规范003.lean#L925) · [第 6 条 · 义务](行为规范003.lean#L929) · [第 7 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L30) · [第 8 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 11 条 · 分项义务](条文补录301.lean#L935) · [第 12 条 · 组织实施主体](条文补录2201.lean#L441) · [第 13 条 · 授权范围和办理记录](条文补录10901.lean#L216) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L713) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 16 条 · 义务](行为规范003.lean#L933) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L190) · [第 18 条 · 逐年办理](条文补录1201.lean#L741) · [第 19 条 · 分句条件义务](条文补录601.lean#L976) · [第 20 条 · 分句条件义务](条文补录601.lean#L989) · [第 21 条 · 分句条件义务](条文补录601.lean#L1002) · [第 22 条 · 县级以上职责](条文补录701.lean#L807) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 24 条 · 县级以上职责](条文补录701.lean#L820) · [第 25 条 · 制定编制主体](条文补录2201.lean#L454) · [第 26 条 · 义务](行为规范003.lean#L937) · [第 27 条 · 义务](行为规范003.lean#L941) · [第 28 条 · 义务](行为规范003.lean#L945) · [第 29 条 · 义务](行为规范003.lean#L949) · [第 30 条 · 义务](行为规范003.lean#L953) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1015) · [第 32 条 · 另有规定例外核对](条文补录8001.lean#L146) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L754) · [第 34 条 · 义务](行为规范003.lean#L957) · [第 35 条 · 条件义务](条文补录401.lean#L1159) · [第 36 条 · 义务](行为规范003.lean#L961) · [第 37 条 · 义务](行为规范003.lean#L965) · [第 38 条 · 条件义务](条文补录401.lean#L1172) · [第 39 条 · 规划方案核对](条文补录1401.lean#L299) · [第 40 条 · 义务](行为规范003.lean#L969) · [第 41 条 · 分句条件禁止](条文补录601.lean#L1028) · [第 42 条 · 条件义务](条文补录401.lean#L1185) · [第 43 条 · 主体许可行为](条文补录901.lean#L1013) · [第 44 条 · 条件义务](条文补录401.lean#L1198) · [第 45 条 · 数量下限](条文补录101.lean#L970) · [第 46 条 · 期限余量](数值规则.lean#L596) · [第 47 条 · 触发事实下的可选路径记录](条文补录12301.lean#L47) · [第 48 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 49 条 · 并列行为核对](条文补录2301.lean#L250) · [50](浙江省土地管理条例.lean#L11) · [第 51 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 53 条 · 条件义务](条文补录401.lean#L1211) · [第 54 条 · 规定要求核对](条文补录1401.lean#L312) · [55](浙江省土地管理条例.lean#L26) · [第 56 条 · 义务](行为规范003.lean#L973) · [第 57 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 58 条 · 比例下限](条文补录101.lean#L983) · [第 59 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 60 条 · 县级以上职责](条文补录701.lean#L833) · [第 61 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 62 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 63 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 64 条 · 可选行为记录](条文补录9901.lean#L354) · [第 65 条 · 义务](行为规范003.lean#L977) · [第 66 条 · 两类引用要求核对](条文补录5201.lean#L312) · [第 67 条 · 法律行政法规转致](条文补录1001.lean#L468) · [第 68 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 69 条 · 处理依据转引核对](条文补录13701.lean#L209) · [第 70 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 71 条 · 何时开始施行](条文补录14202.lean#L656) |
| [浙江省地方立法条例](原文/浙江省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad) | 96 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 3 条 · 原则适用核对](条文补录3801.lean#L180) · [第 4 条 · 并列三项任务](条文补录1101.lean#L403) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L216) · [第 6 条 · 可选决策程序](条文补录3101.lean#L516) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L85) · [第 8 条 · 行使条件与依据](条文补录2101.lean#L584) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 10 条 · 条件义务](条文补录401.lean#L1224) · [第 11 条 · 办理管理主体](条文补录2201.lean#L467) · [第 12 条 · 条件义务](条文补录401.lean#L1237) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L195) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 16 条 · 条件义务](条文补录401.lean#L1250) · [第 17 条 · 邀请职责核对](条文补录2801.lean#L351) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L364) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 21 条 · 所列节点之后的承办核对](条文补录10601.lean#L131) · [第 22 条 · 明示前提的承办核对](条文补录10601.lean#L148) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L530) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L544) · [第 26 条 · 过半数](条文补录101.lean#L996) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 向字限定与同案行为核对](条文补录8101.lean#L116) · [第 31 条 · 条件许可行为](条文补录901.lean#L1026) · [第 32 条 · 条件义务](条文补录401.lean#L1263) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L597) · [34](浙江省地方立法条例.lean#L11) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L68) · [36](浙江省地方立法条例.lean#L27) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L558) · [第 38 条 · 派员职责核对](条文补录2801.lean#L377) · [第 39 条 · 分句条件义务](条文补录601.lean#L1054) · [第 40 条 · 数量下限](条文补录101.lean#L1009) · [第 41 条 · 报告报送要求](条文补录2401.lean#L284) · [第 42 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 43 条 · 条件义务](条文补录401.lean#L1276) · [第 44 条 · 事前授权分支核对](条文补录3701.lean#L362) · [第 45 条 · 过半数](条文补录101.lean#L1022) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 47 条 · 可选决策程序](条文补录3101.lean#L572) · [第 48 条 · 可选办理方式](条文补录3101.lean#L586) · [第 49 条 · 公告发布主体](条文补录2201.lean#L480) · [第 50 条 · 并列行为核对](条文补录2301.lean#L264) · [第 51 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 52 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 54 条 · 及时办理](条文补录1201.lean#L767) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 56 条 · 日数余量](条文补录001.lean#L2048) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 58 条 · 任一情形](条文补录001.lean#L2061) · [第 59 条 · 条件义务](条文补录401.lean#L1289) · [第 60 条 · 主体许可行为](条文补录901.lean#L1039) · [第 61 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 62 条 · 所据情况和办理记录](条文补录10901.lean#L233) · [第 63 条 · 指定主体共同办理的核对](条文补录13901.lean#L163) · [第 64 条 · 条件授权分支核对](条文补录3701.lean#L376) · [第 65 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 66 条 · 阶段义务](条文补录501.lean#L431) · [第 67 条 · 条件许可行为](条文补录901.lean#L1052) · [第 68 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 69 条 · 决定审批主体](条文补录2201.lean#L493) · [第 70 条 · 义务分支的明文例外](条文补录11501.lean#L48) · [第 71 条 · 前件和对应事项之同时办理](条文补录19501.lean#L278) · [第 72 条 · 义务](行为规范003.lean#L984) · [第 73 条 · 根据实际情况办理](条文补录1801.lean#L324) · [第 74 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 75 条 · 明示办理机关与程序步骤](条文补录29201.lean#L44) · [第 76 条 · 过半数](条文补录101.lean#L1037) · [第 77 条 · 日数余量](条文补录001.lean#L2078) · [第 78 条 · 公告发布主体](条文补录2201.lean#L506) · [第 79 条 · 期限余量](数值规则.lean#L610) · [第 80 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 81 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L105) · [第 82 条 · 前件合读与选择办理](条文补录15301.lean#L731) · [第 83 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 84 条 · 可选行为记录](条文补录9901.lean#L373) · [第 85 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 86 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 87 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 88 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 89 条 · 决定审批主体](条文补录2201.lean#L519) · [第 90 条 · 所据情况和办理记录](条文补录10901.lean#L250) · [第 91 条 · 过半数](条文补录101.lean#L1050) · [第 92 条 · 地方解释的效力层级](条文补录18601.lean#L27) · [第 93 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 94 条 · 经准许或通过后的事项时序](条文补录11201.lean#L103) · [第 95 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 96 条 · 何时开始施行](条文补录14202.lean#L670) |
| [浙江省地方金融条例](原文/浙江省地方金融条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L124) · [第 3 条 · 并列原则核对](条文补录1401.lean#L325) · [第 4 条 · 并列六项任务](条文补录1101.lean#L416) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 6 条 · 义务](行为规范003.lean#L991) · [第 7 条 · 县级以上职责](条文补录701.lean#L846) · [第 8 条 · 并列原则核对](条文补录1401.lean#L338) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 11 条 · 义务](行为规范003.lean#L995) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 14 条 · 条件义务](条文补录401.lean#L1302) · [第 15 条 · 并列行为核对](条文补录2301.lean#L278) · [第 16 条 · 分句条件义务](条文补录601.lean#L1067) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 18 条 · 期限余量](数值规则.lean#L623) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 20 条 · 逐项可选行为核对](条文补录7901.lean#L28) · [第 21 条 · 条件义务](条文补录401.lean#L1315) · [第 22 条 · 义务](行为规范003.lean#L999) · [第 23 条 · 义务](行为规范003.lean#L1003) · [第 24 条 · 分句条件义务](条文补录601.lean#L1080) · [第 25 条 · 另有规定转致核对](条文补录3301.lean#L138) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L250) · [27](浙江省地方金融条例.lean#L11) · [第 28 条 · 明示前提的承办核对](条文补录10601.lean#L165) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L390) · [第 30 条 · 县级以上职责](条文补录701.lean#L859) · [第 31 条 · 按项核对可选方式](条文补录9301.lean#L267) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 34 条 · 义务](行为规范003.lean#L1007) · [第 35 条 · 并列六项任务](条文补录1101.lean#L429) · [第 36 条 · 县级以上职责](条文补录701.lean#L872) · [第 37 条 · 依法履行事项核对](条文补录5501.lean#L68) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 39 条 · 义务](行为规范003.lean#L1011) · [第 40 条 · 义务](行为规范003.lean#L1015) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 42 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 43 条 · 罚款区间](条文补录001.lean#L2093) · [第 44 条 · 罚款区间](条文补录001.lean#L2107) · [第 45 条 · 罚款区间](条文补录001.lean#L2122) · [第 46 条 · 罚款区间](条文补录001.lean#L2140) · [第 47 条 · 罚款区间](条文补录001.lean#L2153) · [第 48 条 · 罚款区间](条文补录001.lean#L2166) · [49](浙江省地方金融条例.lean#L29) · [第 50 条 · 单独分句中的选择办理](条文补录16401.lean#L173) · [第 51 条 · 可选行为记录](条文补录9901.lean#L392) · [第 52 条 · 何时开始施行](条文补录001.lean#L2179) |
| [浙江省地质灾害防治条例](原文/浙江省地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L956) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 义务](行为规范003.lean#L1022) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 7 条 · 义务](行为规范003.lean#L1026) · [第 8 条 · 义务](行为规范003.lean#L1030) · [第 9 条 · 义务](行为规范003.lean#L1034) · [第 10 条 · 义务](行为规范003.lean#L1038) · [第 11 条 · 办理程度核对](条文补录2501.lean#L208) · [第 12 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 13 条 · 义务](行为规范003.lean#L1042) · [第 14 条 · 分句条件义务](条文补录601.lean#L1093) · [第 15 条 · 义务](行为规范003.lean#L1046) · [第 16 条 · 义务](行为规范003.lean#L1050) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [18](浙江省地质灾害防治条例.lean#L11) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 20 条 · 义务](行为规范003.lean#L1054) · [第 21 条 · 义务](行为规范003.lean#L1058) · [22](浙江省地质灾害防治条例.lean#L47) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 24 条 · 县级以上职责](条文补录701.lean#L885) · [第 25 条 · 义务](行为规范003.lean#L1062) · [第 26 条 · 义务](行为规范003.lean#L1066) · [第 27 条 · 条件义务](条文补录401.lean#L1328) · [第 28 条 · 分句条件义务](条文补录601.lean#L1106) · [第 29 条 · 阶段禁止](条文补录501.lean#L444) · [第 30 条 · 分句条件义务](条文补录601.lean#L1119) · [第 31 条 · 义务](行为规范003.lean#L1070) · [第 32 条 · 协助职责核对](条文补录2801.lean#L390) · [第 33 条 · 分句条件义务](条文补录601.lean#L1132) · [第 34 条 · 条件义务](条文补录401.lean#L1341) · [第 35 条 · 并列义务](条文补录401.lean#L1354) · [第 36 条 · 分句条件义务](条文补录601.lean#L1145) · [第 37 条 · 鼓励事项](条文补录1501.lean#L600) · [第 38 条 · 公示公开要求](条文补录2401.lean#L297) · [第 39 条 · 义务](行为规范003.lean#L1074) · [第 40 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 41 条 · 条件义务](条文补录401.lean#L1367) · [第 42 条 · 法律法规转致](条文补录1001.lean#L481) · [第 43 条 · 列举行为行政处分核对](条文补录3401.lean#L96) · [第 44 条 · 罚款区间](数值规则.lean#L644) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 46 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 47 条 · 何时开始施行](条文补录14202.lean#L684) |
| [浙江省城市市容和环境卫生管理条例](原文/浙江省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [2](浙江省城市市容和环境卫生管理条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L208) · [第 4 条 · 义务](行为规范003.lean#L1081) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 8 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 9 条 · 标准规范核对](条文补录1401.lean#L351) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 11 条 · 罚款区间](条文补录001.lean#L2192) · [第 12 条 · 罚款区间](条文补录001.lean#L2207) · [第 13 条 · 罚款区间](条文补录001.lean#L2222) · [第 14 条 · 罚款区间](条文补录001.lean#L2237) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 16 条 · 禁止](行为规范003.lean#L1085) · [第 17 条 · 罚款区间](条文补录001.lean#L2252) · [第 18 条 · 罚款区间](条文补录001.lean#L2267) · [第 19 条 · 办理要求中的列举方式核对](条文补录9001.lean#L71) · [第 20 条 · 罚款区间](条文补录001.lean#L2285) · [第 21 条 · 罚款区间](条文补录001.lean#L2300) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L220) · [第 23 条 · 办理管理主体](条文补录2201.lean#L532) · [第 24 条 · 决定审批主体](条文补录2201.lean#L545) · [第 25 条 · 标准规范核对](条文补录1401.lean#L364) · [26](浙江省城市市容和环境卫生管理条例.lean#L28) · [第 27 条 · 义务](行为规范003.lean#L1089) · [第 28 条 · 罚款区间](条文补录001.lean#L2315) · [第 29 条 · 罚款区间](条文补录001.lean#L2331) · [第 30 条 · 罚款区间](数值规则.lean#L657) · [第 31 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 32 条 · 罚款区间](条文补录001.lean#L2347) · [第 33 条 · 罚款区间](条文补录001.lean#L2366) · [第 34 条 · 组织职责核对](条文补录2801.lean#L416) · [第 35 条 · 义务](行为规范003.lean#L1093) · [第 36 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 38 条 · 罚款区间](条文补录001.lean#L2383) · [第 39 条 · 罚款区间](条文补录001.lean#L2399) · [第 40 条 · 分句条件义务](条文补录601.lean#L1158) · [第 41 条 · 阶段义务](条文补录501.lean#L457) · [第 42 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 43 条 · 义务](行为规范003.lean#L1097) · [第 44 条 · 任一情形](条文补录001.lean#L2413) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L507) · [第 47 条 · 何时开始施行](条文补录14202.lean#L698) |
| [浙江省城市景观风貌条例](原文/浙江省城市景观风貌条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 可选决策程序](条文补录3101.lean#L600) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 4 条 · 义务](行为规范003.lean#L1104) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L467) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 7 条 · 结合情形核对](条文补录2701.lean#L272) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L614) · [第 9 条 · 组织实施主体](条文补录2201.lean#L558) · [第 10 条 · 组织职责核对](条文补录2801.lean#L429) · [第 11 条 · 期限余量](数值规则.lean#L672) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 14 条 · 阶段义务](条文补录501.lean#L470) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 16 条 · 条件义务](条文补录401.lean#L1380) · [第 17 条 · 条件义务](条文补录401.lean#L1393) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L636) · [第 19 条 · 阶段义务](条文补录501.lean#L483) · [20](浙江省城市景观风貌条例.lean#L11) · [第 21 条 · 义务接收对象核对](条文补录2901.lean#L124) · [第 22 条 · 阶段义务](条文补录501.lean#L496) · [第 23 条 · 分句条件义务](条文补录601.lean#L1171) · [24](浙江省城市景观风貌条例.lean#L26) · [第 25 条 · 政策表述与资格](条文补录1901.lean#L1035) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L520) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 28 条 · 罚款区间](条文补录001.lean#L2432) · [第 29 条 · 罚款区间](条文补录001.lean#L2445) · [第 30 条 · 罚款区间](条文补录001.lean#L2458) · [第 31 条 · 罚款区间](条文补录001.lean#L2471) · [第 32 条 · 何时开始施行](条文补录14202.lean#L712) |
| [浙江省城镇社区更新条例](原文/浙江省城镇社区更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L974) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 义务](行为规范003.lean#L1111) · [第 5 条 · 义务](行为规范003.lean#L1115) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 7 条 · 会同办理](条文补录1201.lean#L819) · [8](浙江省城镇社区更新条例.lean#L11) · [第 9 条 · 协调关系核对](条文补录2701.lean#L298) · [第 10 条 · 明确事项核对](条文补录3001.lean#L207) · [第 11 条 · 组织职责核对](条文补录2801.lean#L442) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L234) · [第 13 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 14 条 · 条件许可行为](条文补录901.lean#L1065) · [第 15 条 · 办理程度核对](条文补录2501.lean#L247) · [第 16 条 · 数量下限](条文补录101.lean#L1064) · [第 17 条 · 可选办理方式](条文补录3101.lean#L628) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 19 条 · 统筹职责核对](条文补录2801.lean#L455) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L468) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L481) · [第 23 条 · 分句条件义务](条文补录601.lean#L1184) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 25 条 · 统筹职责核对](条文补录2801.lean#L494) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 27 条 · 义务](行为规范003.lean#L1119) · [第 28 条 · 条件义务](条文补录401.lean#L1406) · [29](浙江省城镇社区更新条例.lean#L32) · [第 30 条 · 条件许可行为](条文补录901.lean#L1078) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L404) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L164) · [第 33 条 · 条件权利行使](条文补录901.lean#L1091) · [第 34 条 · 义务](行为规范003.lean#L1123) · [第 35 条 · 鼓励事项](条文补录1501.lean#L614) · [第 36 条 · 加强工作](条文补录1701.lean#L181) · [第 37 条 · 义务](行为规范003.lean#L1127) · [第 38 条 · 义务](行为规范003.lean#L1131) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 40 条 · 何时开始施行](条文补录001.lean#L2484) |
| [浙江省基本农田保护条例](原文/浙江省基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9) | 19 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L191) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 义务](行为规范003.lean#L1138) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 5 条 · 直接负责事项](条文补录801.lean#L551) · [第 6 条 · 分句条件义务](条文补录601.lean#L1197) · [7](浙江省基本农田保护条例.lean#L11) · [第 8 条 · 县级以上职责](条文补录701.lean#L898) · [第 9 条 · 条件义务](条文补录401.lean#L1419) · [第 10 条 · 县级以上职责](条文补录701.lean#L911) · [11](浙江省基本农田保护条例.lean#L35) · [第 12 条 · 条件义务](条文补录401.lean#L1432) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 14 条 · 条件义务](条文补录401.lean#L1445) · [第 15 条 · 义务](行为规范003.lean#L1142) · [第 16 条 · 任一情形](条文补录001.lean#L2497) · [第 17 条 · 罚款区间](数值规则.lean#L687) · [第 18 条 · 倍数罚款](条文补录101.lean#L1076) · [第 19 条 · 何时开始施行](条文补录14202.lean#L726) |
| [浙江省大气污染防治条例](原文/浙江省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L991) · [第 3 条 · 加强工作](条文补录1701.lean#L194) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 5 条 · 义务](行为规范004.lean#L12) · [第 6 条 · 义务](行为规范004.lean#L16) · [第 7 条 · 义务](行为规范004.lean#L20) · [第 8 条 · 义务](行为规范004.lean#L24) · [第 9 条 · 职责分工事项](条文补录801.lean#L566) · [第 10 条 · 义务](行为规范004.lean#L28) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 12 条 · 并列义务](条文补录401.lean#L1458) · [第 13 条 · 义务](行为规范004.lean#L32) · [第 14 条 · 日数余量](条文补录001.lean#L2514) · [第 15 条 · 适用语境与履行义务](条文补录14817.lean#L28) · [第 16 条 · 制定编制主体](条文补录2201.lean#L571) · [第 17 条 · 数量下限](条文补录101.lean#L1090) · [第 18 条 · 期限余量](数值规则.lean#L701) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L260) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 23 条 · 义务](行为规范004.lean#L36) · [第 24 条 · 义务](行为规范004.lean#L40) · [第 25 条 · 义务](行为规范004.lean#L44) · [第 26 条 · 会同办理](条文补录1201.lean#L832) · [第 27 条 · 会同办理](条文补录1201.lean#L845) · [第 28 条 · 条件许可行为](条文补录901.lean#L1104) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 30 条 · 规定要求核对](条文补录1401.lean#L377) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 32 条 · 分句条件义务](条文补录601.lean#L1210) · [第 33 条 · 义务](行为规范004.lean#L48) · [第 34 条 · 主体许可行为](条文补录901.lean#L1117) · [第 35 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 36 条 · 标准规范核对](条文补录1401.lean#L390) · [第 37 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L45) · [第 38 条 · 分句条件义务](条文补录601.lean#L1223) · [第 39 条 · 主体许可行为](条文补录901.lean#L1130) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [41](浙江省大气污染防治条例.lean#L11) · [第 42 条 · 加强工作](条文补录1701.lean#L207) · [43](浙江省大气污染防治条例.lean#L32) · [第 44 条 · 机构身份与应办事项记录](条文补录14809.lean#L10) · [第 45 条 · 单类引用要求核对](条文补录5201.lean#L342) · [第 46 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 48 条 · 义务](行为规范004.lean#L52) · [第 49 条 · 同一记录可选事项核对](条文补录6701.lean#L219) · [第 50 条 · 义务](行为规范004.lean#L56) · [第 51 条 · 县级以上职责](条文补录701.lean#L924) · [第 52 条 · 分句条件义务](条文补录601.lean#L1236) · [第 53 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 54 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L533) · [第 56 条 · 罚款区间](条文补录001.lean#L2529) · [第 57 条 · 罚款区间](条文补录001.lean#L2542) · [第 58 条 · 罚款区间](条文补录001.lean#L2555) · [第 59 条 · 罚款区间](条文补录001.lean#L2568) · [第 60 条 · 罚款区间](条文补录001.lean#L2581) · [第 61 条 · 罚款区间](条文补录002.lean#L14) · [第 62 条 · 罚款区间](条文补录002.lean#L27) · [第 63 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 64 条 · 何时开始施行](条文补录14202.lean#L740) |
| [浙江省大运河世界文化遗产保护条例](原文/浙江省大运河世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 4 条 · 办理管理主体](条文补录2201.lean#L584) · [第 5 条 · 县级以上职责](条文补录701.lean#L937) · [第 6 条 · 义务](行为规范004.lean#L63) · [第 7 条 · 义务](行为规范004.lean#L67) · [第 8 条 · 规划方案核对](条文补录1401.lean#L403) · [第 9 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L273) · [第 12 条 · 文书及材料核对](条文补录3001.lean#L220) · [13](浙江省大运河世界文化遗产保护条例.lean#L11) · [第 14 条 · 规划方案核对](条文补录1401.lean#L416) · [15](浙江省大运河世界文化遗产保护条例.lean#L27) · [第 16 条 · 义务](行为规范004.lean#L71) · [第 17 条 · 禁止行为](条文补录002.lean#L40) · [第 18 条 · 义务](行为规范004.lean#L75) · [第 19 条 · 义务](行为规范004.lean#L79) · [第 20 条 · 组织活动](条文补录1701.lean#L220) · [第 21 条 · 加强工作](条文补录1701.lean#L233) · [第 22 条 · 义务](行为规范004.lean#L83) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 24 条 · 义务](行为规范004.lean#L87) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L235) · [第 26 条 · 规定要求核对](条文补录1401.lean#L429) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 28 条 · 主体权利行使](条文补录901.lean#L1143) · [第 29 条 · 鼓励事项](条文补录1501.lean#L628) · [第 30 条 · 义务](行为规范004.lean#L91) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L418) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L546) · [第 33 条 · 罚款区间](条文补录002.lean#L57) · [第 34 条 · 罚款区间](数值规则.lean#L717) · [第 35 条 · 罚款区间](条文补录002.lean#L70) · [第 36 条 · 何时开始施行](条文补录002.lean#L84) |
| [浙江省失业保险条例](原文/浙江省失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 依规办理核对](条文补录3801.lean#L222) · [第 3 条 · 县级以上职责](条文补录701.lean#L950) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 5 条 · 依法办理主体核对](条文补录5501.lean#L96) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 7 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L92) · [第 8 条 · 制定编制主体](条文补录2201.lean#L597) · [9](浙江省失业保险条例.lean#L11) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L357) · [第 11 条 · 办理行为及其法定或书面要求](条文补录36402.lean#L29) · [第 12 条 · 义务](行为规范004.lean#L98) · [第 13 条 · 可选行为记录](条文补录9901.lean#L411) · [第 14 条 · 义务](行为规范004.lean#L102) · [第 15 条 · 条款指定单位与人员的关系](条文补录32901.lean#L9) · [第 16 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [17](浙江省失业保险条例.lean#L40) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L182) · [第 19 条 · 条件义务](条文补录401.lean#L1471) · [第 20 条 · 义务](行为规范004.lean#L106) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 22 条 · 主体许可行为](条文补录901.lean#L1156) · [第 23 条 · 数量上限](条文补录101.lean#L1103) · [第 24 条 · 可选事项正反记录核对](条文补录9701.lean#L772) · [第 25 条 · 参照依据与可比性记录](条文补录13501.lean#L58) · [第 26 条 · 制定编制主体](条文补录2201.lean#L610) · [第 27 条 · 条件许可行为](条文补录901.lean#L1169) · [第 28 条 · 义务](行为规范004.lean#L110) · [第 29 条 · 期限余量](数值规则.lean#L730) · [第 30 条 · 条件许可行为](条文补录901.lean#L1182) · [第 31 条 · 日数余量](条文补录002.lean#L97) · [第 32 条 · 任一情形](条文补录002.lean#L111) · [第 33 条 · 分项义务](条文补录301.lean#L1007) · [第 34 条 · 分项义务](条文补录301.lean#L1029) · [第 35 条 · 义务与禁止](条文补录601.lean#L1249) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 37 条 · 行使条件与完整事项](条文补录2101.lean#L662) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L642) · [第 39 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 40 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L198) · [第 41 条 · 倍数罚款](条文补录101.lean#L1117) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 44 条 · 何时开始施行](条文补录14202.lean#L754) |
| [浙江省妇女权益保障条例](原文/浙江省妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 4 条 · 义务](行为规范001.lean#L441) · [第 5 条 · 分项义务](条文补录301.lean#L1051) · [第 6 条 · 村居委员会职责](条文补录701.lean#L963) · [7](浙江省妇女权益保障条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L445) · [第 9 条 · 义务](行为规范001.lean#L449) · [第 10 条 · 比例下限](条文补录101.lean#L1132) · [11](浙江省妇女权益保障条例.lean#L29) · [第 12 条 · 明示途径核对](条文补录2701.lean#L311) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 15 条 · 义务](行为规范001.lean#L453) · [第 16 条 · 分句条件义务](条文补录601.lean#L1262) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 18 条 · 及时办理](条文补录1201.lean#L858) · [第 19 条 · 义务](行为规范001.lean#L457) · [第 20 条 · 义务](行为规范001.lean#L461) · [第 21 条 · 并列行为核对](条文补录2301.lean#L292) · [第 22 条 · 义务](行为规范001.lean#L465) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 24 条 · 禁止](行为规范001.lean#L469) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 26 条 · 义务](行为规范001.lean#L473) · [第 27 条 · 县级以上职责](条文补录701.lean#L976) · [第 28 条 · 义务](行为规范001.lean#L477) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 30 条 · 义务](行为规范001.lean#L481) · [第 31 条 · 义务](行为规范001.lean#L485) · [第 32 条 · 义务](行为规范001.lean#L489) · [第 33 条 · 鼓励事项](条文补录1501.lean#L642) · [第 34 条 · 义务](行为规范001.lean#L493) · [第 35 条 · 义务](行为规范001.lean#L497) · [第 36 条 · 禁止行为与对象同案核对](条文补录7601.lean#L332) · [第 37 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L109) · [第 38 条 · 分句条件义务](条文补录601.lean#L1275) · [第 39 条 · 义务](行为规范001.lean#L501) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 41 条 · 义务](行为规范001.lean#L505) · [第 42 条 · 义务](行为规范001.lean#L509) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 44 条 · 义务](行为规范001.lean#L513) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1288) · [第 46 条 · 完整前件与可选分支](条文补录13201.lean#L181) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L1301) · [第 48 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 49 条 · 何时开始施行](条文补录14202.lean#L768) |
| [浙江省婚假规定](原文/浙江省婚假规定.md) | [法源](https://www.haishu.gov.cn/art/2024/10/10/art_1229100495_59001611.html) | 9 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L17) · [第 2 条 · 地域和事项](条文补录48101.lean#L45) · [3](浙江省婚假规定.lean#L11) · [第 4 条 · 前件和对应事项之事实前提](条文补录48101.lean#L68) · [第 5 条 · 分句条件义务](条文补录48101.lean#L99) · [6](浙江省婚假规定.lean#L33) · [第 7 条 · 明列依据与办理记录核对](条文补录48101.lean#L122) · [第 8 条 · 罚款区间](条文补录48101.lean#L149) · [第 9 条 · 何时开始施行](条文补录48101.lean#L175) |
| [浙江省学前教育条例](原文/浙江省学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 未满周岁](条文补录101.lean#L1145) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 6 条 · 义务](行为规范004.lean#L117) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L656) · [第 9 条 · 义务](行为规范004.lean#L121) · [第 10 条 · 规定要求核对](条文补录1401.lean#L442) · [第 11 条 · 征求职责核对](条文补录2801.lean#L520) · [第 12 条 · 规定要求核对](条文补录1401.lean#L455) · [第 13 条 · 阶段义务](条文补录501.lean#L509) · [第 14 条 · 分句条件义务](条文补录601.lean#L1314) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L432) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 18 条 · 并列行为核对](条文补录2301.lean#L306) · [第 19 条 · 分句条件义务](条文补录601.lean#L1327) · [第 20 条 · 期限余量](数值规则.lean#L743) · [21](浙江省学前教育条例.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L1484) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 24 条 · 义务与禁止](条文补录601.lean#L1340) · [第 25 条 · 县级以上职责](条文补录701.lean#L989) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 27 条 · 县级以上职责](条文补录701.lean#L1002) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 29 条 · 义务](行为规范004.lean#L125) · [第 30 条 · 规定要求核对](条文补录1401.lean#L468) · [第 31 条 · 明确事项核对](条文补录3001.lean#L233) · [第 32 条 · 阶段义务](条文补录501.lean#L522) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 34 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 36 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L78) · [第 37 条 · 条件义务](条文补录401.lean#L1497) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 39 条 · 比例下限](条文补录101.lean#L1157) · [第 40 条 · 义务](行为规范004.lean#L129) · [第 41 条 · 义务](行为规范004.lean#L133) · [第 42 条 · 义务](行为规范004.lean#L137) · [第 43 条 · 社会公开](条文补录1201.lean#L871) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 45 条 · 鼓励事项](条文补录1501.lean#L670) · [第 46 条 · 义务](行为规范004.lean#L141) · [第 47 条 · 义务](行为规范004.lean#L145) · [第 48 条 · 可选组织及规划](条文补录3101.lean#L656) · [第 49 条 · 并列义务](条文补录401.lean#L1510) · [第 50 条 · 根据实际情况办理](条文补录1801.lean#L389) · [第 51 条 · 加强工作](条文补录1701.lean#L246) · [第 52 条 · 阶段义务](条文补录501.lean#L535) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L559) · [第 54 条 · 处分对象及认定核对](条文补录13701.lean#L227) · [第 55 条 · 罚款区间](条文补录002.lean#L130) · [第 56 条 · 任一情形](条文补录002.lean#L151) · [57](浙江省学前教育条例.lean#L42) · [第 58 条 · 何时开始施行](条文补录002.lean#L170) |
| [浙江省安全生产条例](原文/浙江省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 4 条 · 义务](行为规范004.lean#L152) · [第 5 条 · 义务](行为规范004.lean#L156) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 7 条 · 清单职责适用](条文补录2001.lean#L209) · [第 8 条 · 并列义务](条文补录401.lean#L1523) · [第 9 条 · 义务](行为规范004.lean#L160) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 11 条 · 义务](行为规范004.lean#L164) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [13](浙江省安全生产条例.lean#L11) · [第 14 条 · 完整前件与适用依据分支](条文补录15003.lean#L11) · [第 15 条 · 义务](行为规范004.lean#L168) · [第 16 条 · 条件禁止](条文补录401.lean#L1536) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 18 条 · 义务](行为规范004.lean#L172) · [第 19 条 · 条件义务](条文补录401.lean#L1549) · [第 20 条 · 义务](行为规范004.lean#L176) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 22 条 · 条文明列的对象与对应事项](条文补录46401.lean#L7) · [第 23 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 24 条 · 无储存经营许可的场所限制](条文补录42001.lean#L6) · [第 25 条 · 义务](行为规范004.lean#L180) · [第 26 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L30) · [第 27 条 · 高风险经营项目的日常合规要求](条文补录44301.lean#L7) · [28](浙江省安全生产条例.lean#L34) · [第 29 条 · 义务](行为规范004.lean#L184) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 31 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 32 条 · 期限余量](数值规则.lean#L766) · [第 33 条 · 义务](行为规范004.lean#L188) · [第 34 条 · 规定要求核对](条文补录1401.lean#L481) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 37 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 38 条 · 分句条件义务](条文补录601.lean#L1353) · [第 39 条 · 明示办理主体与职责范围](条文补录27201.lean#L30) · [第 40 条 · 分项禁止](条文补录301.lean#L1072) · [第 41 条 · 义务](行为规范004.lean#L192) · [第 42 条 · 并列义务](条文补录401.lean#L1562) · [第 43 条 · 义务](行为规范004.lean#L196) · [第 44 条 · 义务](行为规范004.lean#L200) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 46 条 · 鼓励与支持事项](条文补录1501.lean#L684) · [第 47 条 · 并列两项任务](条文补录1101.lean#L442) · [第 48 条 · 会同办理](条文补录1201.lean#L884) · [第 49 条 · 义务](行为规范004.lean#L204) · [第 50 条 · 义务](行为规范004.lean#L208) · [第 51 条 · 条件义务](条文补录401.lean#L1575) · [第 52 条 · 阶段义务](条文补录501.lean#L548) · [第 53 条 · 可选议事与提交程序](条文补录3101.lean#L670) · [第 54 条 · 义务](行为规范004.lean#L212) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L572) · [第 56 条 · 罚款区间](条文补录002.lean#L183) · [第 57 条 · 罚款区间](条文补录002.lean#L196) · [第 58 条 · 罚款区间](条文补录002.lean#L209) · [第 59 条 · 罚款区间](条文补录002.lean#L222) · [第 60 条 · 罚款区间](条文补录002.lean#L235) · [第 61 条 · 罚款区间](条文补录002.lean#L248) · [第 62 条 · 罚款区间](条文补录002.lean#L261) · [第 63 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 64 条 · 何时开始施行](条文补录002.lean#L274) |
| [浙江省宗教事务条例](原文/浙江省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L1095) · [第 3 条 · 两项禁止](条文补录601.lean#L1366) · [第 4 条 · 普遍禁止](条文补录701.lean#L1015) · [第 5 条 · 分句条件义务](条文补录601.lean#L1379) · [第 6 条 · 义务](行为规范004.lean#L219) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L250) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L519) · [9](浙江省宗教事务条例.lean#L11) · [第 10 条 · 经准许或通过后的事项时序](条文补录11201.lean#L122) · [第 11 条 · 分句条件义务](条文补录601.lean#L1392) · [第 12 条 · 条件义务](条文补录401.lean#L1588) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L446) · [第 14 条 · 各级职责](条文补录701.lean#L1028) · [第 15 条 · 数量上限](条文补录101.lean#L1171) · [第 16 条 · 制定编制主体](条文补录2201.lean#L623) · [第 17 条 · 义务](行为规范004.lean#L223) · [第 18 条 · 分句条件义务](条文补录601.lean#L1405) · [第 19 条 · 村居委员会职责](条文补录701.lean#L1041) · [第 20 条 · 普遍禁止](条文补录701.lean#L1054) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 22 条 · 并列行为核对](条文补录2301.lean#L320) · [第 23 条 · 分项义务](条文补录301.lean#L1111) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L1418) · [第 25 条 · 指定事件之后的办理记录](条文补录15005.lean#L10) · [第 26 条 · 分项义务](条文补录301.lean#L1133) · [27](浙江省宗教事务条例.lean#L30) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L897) · [第 29 条 · 分句条件义务](条文补录601.lean#L1431) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L314) · [第 31 条 · 罚款区间](数值规则.lean#L780) · [第 32 条 · 罚款区间](条文补录002.lean#L287) · [第 33 条 · 罚款区间](条文补录002.lean#L300) · [第 34 条 · 何时开始施行](条文补录002.lean#L314) |
| [浙江省实施《中华人民共和国人民防空法》办法](原文/浙江省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176845009f9117a) | 35 | [第 1 条 · 所引规范类别与依据范围](条文补录32003.lean#L9) · [第 2 条 · 地域和事项](条文补录301.lean#L1153) · [第 3 条 · 县级以上地方机关的种类和层级](条文补录32008.lean#L27) · [第 4 条 · 地方机关的辖区与机构类别](条文补录32005.lean#L25) · [5](浙江省实施《中华人民共和国人民防空法》办法.lean#L11) · [第 6 条 · 两项禁止](条文补录601.lean#L1444) · [第 7 条 · 义务](行为规范004.lean#L230) · [第 8 条 · 本级机关与本地层级的匹配](条文补录32009.lean#L9) · [第 9 条 · 县级以上机关的属地与职能](条文补录32010.lean#L9) · [第 10 条 · 地方机关的辖区与机构类别](条文补录32005.lean#L41) · [第 11 条 · 本地与国家依据的并列检查](条文补录32602.lean#L8) · [第 12 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L29) · [第 13 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 14 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 15 条 · 条件禁止](条文补录401.lean#L1601) · [第 16 条 · 批准或同意等前提](条文补录501.lean#L561) · [第 17 条 · 条件禁止](条文补录401.lean#L1614) · [第 18 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 19 条 · 县级以上地方机关的种类和层级](条文补录32008.lean#L45) · [第 20 条 · 义务](行为规范004.lean#L234) · [第 21 条 · 义务](行为规范004.lean#L238) · [第 22 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L48) · [第 23 条 · 义务](行为规范004.lean#L242) · [第 24 条 · 同级机关与参照层级的匹配](条文补录32011.lean#L9) · [第 25 条 · 义务](行为规范004.lean#L246) · [第 26 条 · 条文明列的对象与对应事项](条文补录46401.lean#L24) · [第 27 条 · 禁止](行为规范004.lean#L250) · [第 28 条 · 禁止](行为规范004.lean#L254) · [第 29 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 30 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 31 条 · 罚款上限](条文补录101.lean#L1184) · [第 32 条 · 罚款区间](数值规则.lean#L793) · [33](浙江省实施《中华人民共和国人民防空法》办法.lean#L38) · [第 34 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [第 35 条 · 何时开始施行](条文补录14202.lean#L782) |
| [浙江省实施《中华人民共和国体育法》办法](原文/浙江省实施《中华人民共和国体育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 3 条 · 义务](行为规范004.lean#L261) · [第 4 条 · 职责分工事项](条文补录801.lean#L581) · [第 5 条 · 各级职责](条文补录701.lean#L1067) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 7 条 · 义务](行为规范004.lean#L265) · [第 8 条 · 义务](行为规范004.lean#L269) · [第 9 条 · 义务](行为规范004.lean#L273) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L402) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 12 条 · 义务](行为规范004.lean#L277) · [第 13 条 · 条件禁止](条文补录401.lean#L1627) · [第 14 条 · 办理行为及其法定或书面要求](条文补录36402.lean#L48) · [第 15 条 · 并列行为核对](条文补录2301.lean#L334) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 17 条 · 数量上限](条文补录101.lean#L1195) · [第 18 条 · 义务](行为规范004.lean#L281) · [第 19 条 · 鼓励事项](条文补录1501.lean#L698) · [第 20 条 · 加强工作](条文补录1701.lean#L259) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 22 条 · 义务](行为规范004.lean#L285) · [23](浙江省实施《中华人民共和国体育法》办法.lean#L11) · [第 24 条 · 加强工作](条文补录1701.lean#L272) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 26 条 · 义务](行为规范004.lean#L289) · [第 27 条 · 义务](行为规范004.lean#L293) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 29 条 · 规定要求核对](条文补录1401.lean#L494) · [第 30 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [31](浙江省实施《中华人民共和国体育法》办法.lean#L25) · [第 32 条 · 义务](行为规范004.lean#L297) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 34 条 · 义务](行为规范004.lean#L301) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L712) · [第 36 条 · 义务](行为规范004.lean#L305) · [第 37 条 · 义务](行为规范004.lean#L309) · [第 38 条 · 单独分句中的履行义务](条文补录16401.lean#L191) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 40 条 · 任一情形](条文补录002.lean#L327) · [第 41 条 · 罚款区间](数值规则.lean#L806) · [第 42 条 · 任一情形](条文补录002.lean#L344) · [第 43 条 · 何时开始施行](条文补录14202.lean#L799) |
| [浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4) | 53 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L44) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 4 条 · 逐项权利核对](条文补录4301.lean#L108) · [第 5 条 · 分项义务](条文补录301.lean#L1169) · [第 6 条 · 监督主体与受监督对象](条文补录23201.lean#L29) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L265) · [第 8 条 · 本级机关与本地层级的匹配](条文补录30401.lean#L81) · [第 9 条 · 义务](行为规范004.lean#L316) · [第 10 条 · 主体权利行使](条文补录901.lean#L1195) · [第 11 条 · 主体权利行使](条文补录901.lean#L1208) · [第 12 条 · 条件许可行为](条文补录901.lean#L1221) · [第 13 条 · 条件许可行为](条文补录901.lean#L1234) · [第 14 条 · 条件权利行使](条文补录901.lean#L1247) · [15](浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 16 条 · 明示办理依据和办理记录](条文补录10901.lean#L267) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 18 条 · 可选行为逐份记录核对](条文补录9101.lean#L228) · [第 19 条 · 数量下限](条文补录101.lean#L1208) · [第 20 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 21 条 · 主体许可行为](条文补录901.lean#L1260) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L684) · [第 23 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L24) · [第 24 条 · 如实提供](条文补录1201.lean#L910) · [第 25 条 · 选项和选项分句分别核对](条文补录10301.lean#L76) · [第 26 条 · 主体权利行使](条文补录901.lean#L1273) · [第 27 条 · 特定发言或表决不受追究](条文补录23201.lean#L50) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 29 条 · 立即办理](条文补录1201.lean#L923) · [30](浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L30) · [第 31 条 · 并列义务](条文补录401.lean#L1640) · [第 32 条 · 义务](行为规范004.lean#L320) · [第 33 条 · 并列行为核对](条文补录2301.lean#L348) · [第 34 条 · 义务](行为规范004.lean#L324) · [第 35 条 · 数量下限](条文补录101.lean#L1221) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L812) · [第 37 条 · 所据情况和办理记录](条文补录10901.lean#L284) · [第 38 条 · 组织职责核对](条文补录2801.lean#L533) · [第 39 条 · 周期办理](条文补录1201.lean#L936) · [第 40 条 · 为字限定与同案行为核对](条文补录8101.lean#L146) · [第 41 条 · 条件义务](条文补录401.lean#L1653) · [第 42 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 43 条 · 可选申请及提议](条文补录3101.lean#L698) · [第 44 条 · 同一记录可选事项核对](条文补录6701.lean#L251) · [第 45 条 · 义务](行为规范004.lean#L328) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L474) · [第 47 条 · 义务](行为规范004.lean#L332) · [第 48 条 · 条件义务](条文补录401.lean#L1666) · [第 49 条 · 主体权利行使](条文补录901.lean#L1286) · [第 50 条 · 条件义务](条文补录401.lean#L1679) · [第 51 条 · 列举情形之一](条文补录301.lean#L1191) · [第 52 条 · 任一情形](条文补录002.lean#L363) · [第 53 条 · 何时开始施行](条文补录14202.lean#L813) |
| [浙江省实施《中华人民共和国农业技术推广法》办法](原文/浙江省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 县级以上职责](条文补录701.lean#L1080) · [第 4 条 · 加强工作](条文补录1701.lean#L285) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 6 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L41) · [第 7 条 · 义务](行为规范004.lean#L339) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 9 条 · 并列行为核对](条文补录2301.lean#L362) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 12 条 · 各级职责](条文补录701.lean#L1093) · [13](浙江省实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L488) · [第 15 条 · 义务](行为规范004.lean#L343) · [第 16 条 · 义务](行为规范004.lean#L347) · [第 17 条 · 义务](行为规范004.lean#L351) · [第 18 条 · 义务](行为规范004.lean#L355) · [第 19 条 · 义务](行为规范004.lean#L359) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 21 条 · 制定编制主体](条文补录2201.lean#L636) · [第 22 条 · 并列三项任务](条文补录1101.lean#L455) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L429) · [24](浙江省实施《中华人民共和国农业技术推广法》办法.lean#L26) · [第 25 条 · 义务](行为规范004.lean#L363) · [第 26 条 · 义务](行为规范004.lean#L367) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 28 条 · 制定编制主体](条文补录2201.lean#L649) · [第 29 条 · 义务](行为规范004.lean#L371) · [第 30 条 · 机构身份与可选事项记录](条文补录13401.lean#L46) · [第 31 条 · 列举条件择一核对](条文补录4201.lean#L179) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 33 条 · 任一情形](条文补录002.lean#L383) · [第 34 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 35 条 · 完整前件与指定办理分支](条文补录13201.lean#L198) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L215) · [第 37 条 · 何时开始施行](条文补录14202.lean#L827) |
| [浙江省实施《中华人民共和国农村土地承包法》办法](原文/浙江省实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500) | 55 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [第 2 条 · 地域和事项](条文补录301.lean#L1210) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 4 条 · 普遍禁止](条文补录701.lean#L1106) · [第 5 条 · 义务](行为规范004.lean#L378) · [第 6 条 · 所引规范类别与依据范围](条文补录31701.lean#L99) · [第 7 条 · 完整引文语境下的选择办理](条文补录17801.lean#L101) · [第 8 条 · 条件许可行为](条文补录901.lean#L1299) · [第 9 条 · 家庭承包的农户身份](条文补录37201.lean#L6) · [第 10 条 · 条件义务](条文补录401.lean#L1692) · [第 11 条 · 说明与告知内容核对](条文补录3001.lean#L246) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 13 条 · 数量下限](条文补录101.lean#L1234) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L1001) · [15](浙江省实施《中华人民共和国农村土地承包法》办法.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L1457) · [第 17 条 · 比例下限](条文补录101.lean#L1247) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L284) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L368) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 21 条 · 可选行为及其限定核对](条文补录7601.lean#L396) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 23 条 · 数量上限](条文补录101.lean#L1261) · [第 24 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L11) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 26 条 · 条件义务](条文补录401.lean#L1705) · [第 27 条 · 列明手段与对应事项核对](条文补录9001.lean#L101) · [第 28 条 · 条件义务](条文补录401.lean#L1718) · [第 29 条 · 为字限定与同案行为核对](条文补录8101.lean#L161) · [第 30 条 · 日数余量](条文补录002.lean#L399) · [第 31 条 · 擅自行为限制](条文补录1301.lean#L468) · [第 32 条 · 条件权利行使](条文补录901.lean#L1312) · [第 33 条 · 列举情形之一](条文补录301.lean#L1227) · [第 34 条 · 条件义务](条文补录401.lean#L1731) · [第 35 条 · 日数余量](条文补录002.lean#L414) · [第 36 条 · 及时办理](条文补录1201.lean#L949) · [第 37 条 · 列举情形之一](条文补录301.lean#L1249) · [第 38 条 · 主体权利行使](条文补录901.lean#L1325) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 40 条 · 向字限定与同案行为核对](条文补录8101.lean#L176) · [第 41 条 · 主体许可行为](条文补录901.lean#L1338) · [第 42 条 · 分工和明示地域核对](条文补录6801.lean#L85) · [第 43 条 · 条件义务](条文补录401.lean#L1744) · [第 44 条 · 期限余量](数值规则.lean#L819) · [45](浙江省实施《中华人民共和国农村土地承包法》办法.lean#L30) · [第 46 条 · 完整前件与适用依据分支](条文补录13201.lean#L215) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 48 条 · 任一情形](条文补录002.lean#L428) · [第 49 条 · 同一记录可选事项核对](条文补录6701.lean#L283) · [第 50 条 · 罚款区间](条文补录002.lean#L444) · [第 51 条 · 条件义务](条文补录401.lean#L1757) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 53 条 · 前件和对应事项之事实前提](条文补录19501.lean#L332) · [第 54 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 55 条 · 何时开始施行](条文补录14202.lean#L844) |
| [浙江省实施《中华人民共和国反电信网络诈骗法》办法](原文/浙江省实施《中华人民共和国反电信网络诈骗法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域和事项](条文补录301.lean#L1288) · [第 3 条 · 义务](行为规范004.lean#L440) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 5 条 · 义务](行为规范004.lean#L444) · [第 6 条 · 义务](行为规范004.lean#L448) · [7](浙江省实施《中华人民共和国反电信网络诈骗法》办法.lean#L11) · [第 8 条 · 义务](行为规范004.lean#L452) · [第 9 条 · 鼓励事项](条文补录1501.lean#L726) · [第 10 条 · 义务](行为规范004.lean#L456) · [第 11 条 · 并列两项任务](条文补录1101.lean#L468) · [第 12 条 · 开展活动](条文补录1701.lean#L311) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L546) · [第 14 条 · 义务](行为规范004.lean#L460) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 16 条 · 分句条件义务](条文补录601.lean#L1470) · [第 17 条 · 条件许可行为](条文补录901.lean#L1351) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 19 条 · 完整前件与行权分支](条文补录13201.lean#L232) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L962) · [第 21 条 · 行使条件与依据](条文补录2101.lean#L701) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 23 条 · 分句条件义务](条文补录601.lean#L1496) · [第 24 条 · 规定要求核对](条文补录1401.lean#L507) · [第 25 条 · 并列两项任务](条文补录1101.lean#L481) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 28 条 · 外部依据限定的动作与遵循情况](条文补录34602.lean#L10) · [29](浙江省实施《中华人民共和国反电信网络诈骗法》办法.lean#L29) · [第 30 条 · 条件义务](条文补录401.lean#L1770) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 33 条 · 同句分段核对义务与义务](条文补录14811.lean#L12) · [第 34 条 · 阶段义务](条文补录501.lean#L574) · [第 35 条 · 义务](行为规范004.lean#L464) · [第 36 条 · 义务](行为规范004.lean#L468) · [第 37 条 · 义务](行为规范004.lean#L472) · [第 38 条 · 可选程序对象核对](条文补录14814.lean#L12) · [第 39 条 · 义务](行为规范004.lean#L476) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L611) · [第 41 条 · 罚款区间](条文补录002.lean#L514) · [第 42 条 · 罚款区间](数值规则.lean#L845) · [第 43 条 · 何时开始施行](条文补录002.lean#L528) |
| [浙江省实施《中华人民共和国工会法》办法](原文/浙江省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de) | 50 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L209) · [第 2 条 · 条件禁止](条文补录401.lean#L1783) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 4 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L286) · [第 6 条 · 义务](行为规范004.lean#L483) · [第 7 条 · 禁止行为与对象同案核对](条文补录7601.lean#L412) · [第 8 条 · 分句条件义务](条文补录601.lean#L1509) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [10](浙江省实施《中华人民共和国工会法》办法.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L1522) · [第 12 条 · 条款指定单位与人员的关系](条文补录32901.lean#L22) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L832) · [第 15 条 · 完整前件与行权分支](条文补录13201.lean#L249) · [第 16 条 · 督促职责核对](条文补录2801.lean#L559) · [第 17 条 · 首项明确行为的行使权利](条文补录18401.lean#L130) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L325) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 20 条 · 分句条件义务](条文补录601.lean#L1535) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 23 条 · 督促职责核对](条文补录2801.lean#L572) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 25 条 · 协助职责核对](条文补录2801.lean#L585) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L598) · [第 28 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L89) · [第 29 条 · 周期办理](条文补录1201.lean#L975) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L571) · [第 32 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L48) · [第 33 条 · 数量上限](条文补录101.lean#L1273) · [第 34 条 · 条件义务](条文补录401.lean#L1796) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 36 条 · 组织职责核对](条文补录2801.lean#L611) · [第 37 条 · 分句条件义务](条文补录601.lean#L1548) · [38](浙江省实施《中华人民共和国工会法》办法.lean#L35) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L852) · [第 40 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 42 条 · 并列原则分项复核](条文补录5901.lean#L221) · [第 43 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 44 条 · 加强工作力度核对](条文补录2801.lean#L624) · [第 45 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 46 条 · 任一情形](条文补录002.lean#L541) · [第 47 条 · 列举情形之一](条文补录301.lean#L1304) · [第 48 条 · 条件授权分支核对](条文补录3701.lean#L502) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 50 条 · 何时开始施行](条文补录14202.lean#L858) |
| [浙江省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/浙江省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53) | 30 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L114) · [2](浙江省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [第 3 条 · 决定审批主体](条文补录2201.lean#L662) · [第 4 条 · 直接负责事项](条文补录801.lean#L596) · [第 5 条 · 各级职责](条文补录701.lean#L1119) · [第 6 条 · 条件义务](条文补录401.lean#L1809) · [第 7 条 · 义务](行为规范004.lean#L490) · [第 8 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 11 条 · 并列行为核对](条文补录2301.lean#L376) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 14 条 · 另有约定援引核对](条文补录8001.lean#L161) · [第 15 条 · 规划方案核对](条文补录1401.lean#L520) · [第 16 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L45) · [第 17 条 · 制定编制主体](条文补录2201.lean#L675) · [第 18 条 · 明示途径核对](条文补录2701.lean#L324) · [19](浙江省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L31) · [第 20 条 · 单独分句中的禁止行为](条文补录16401.lean#L209) · [第 21 条 · 禁止事项正反记录核对](条文补录9701.lean#L872) · [第 22 条 · 适用语境与选择办理](条文补录13801.lean#L402) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L354) · [第 24 条 · 分句条件义务](条文补录601.lean#L1561) · [第 25 条 · 分句条件禁止](条文补录601.lean#L1574) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L1587) · [第 27 条 · 期限余量](数值规则.lean#L858) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 29 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 30 条 · 何时开始施行](条文补录14202.lean#L872) |
| [浙江省实施《中华人民共和国慈善法》办法](原文/浙江省实施《中华人民共和国慈善法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a) | 37 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L1325) · [第 3 条 · 义务](行为规范004.lean#L497) · [第 4 条 · 分句条件义务](条文补录601.lean#L1600) · [第 5 条 · 义务](行为规范004.lean#L501) · [第 6 条 · 两项政策用词核对](条文补录6401.lean#L67) · [第 7 条 · 阶段禁止](条文补录501.lean#L587) · [第 8 条 · 并列公开核对](条文补录2301.lean#L390) · [第 9 条 · 义务](行为规范004.lean#L505) · [第 10 条 · 义务](行为规范004.lean#L509) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L712) · [第 13 条 · 日数余量](条文补录002.lean#L558) · [第 14 条 · 鼓励事项](条文补录1501.lean#L740) · [第 15 条 · 并列行为核对](条文补录2301.lean#L404) · [第 16 条 · 县级以上职责](条文补录701.lean#L1132) · [第 17 条 · 条件义务](条文补录401.lean#L1822) · [第 18 条 · 数量下限](条文补录101.lean#L1285) · [第 19 条 · 日数余量](条文补录002.lean#L574) · [第 20 条 · 期限余量](数值规则.lean#L871) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L754) · [第 22 条 · 主体许可行为](条文补录901.lean#L1364) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 24 条 · 条件许可行为](条文补录901.lean#L1377) · [第 25 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 26 条 · 义务](行为规范004.lean#L513) · [第 27 条 · 义务](行为规范004.lean#L517) · [第 28 条 · 县级以上职责](条文补录701.lean#L1145) · [第 29 条 · 县级以上职责](条文补录701.lean#L1158) · [30](浙江省实施《中华人民共和国慈善法》办法.lean#L11) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 32 条 · 当时授权分支核对](条文补录3701.lean#L516) · [第 33 条 · 义务](行为规范004.lean#L521) · [第 34 条 · 加强工作](条文补录1701.lean#L324) · [第 35 条 · 阶段义务](条文补录501.lean#L600) · [36](浙江省实施《中华人民共和国慈善法》办法.lean#L28) · [第 37 条 · 何时开始施行](条文补录14202.lean#L889) |
| [浙江省实施《中华人民共和国教师法》办法](原文/浙江省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 4 条 · 县级以上职责](条文补录701.lean#L1171) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 6 条 · 义务](行为规范001.lean#L520) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 9 条 · 义务](行为规范001.lean#L524) · [第 10 条 · 义务](行为规范001.lean#L528) · [第 11 条 · 制定编制主体](条文补录2201.lean#L688) · [12](浙江省实施《中华人民共和国教师法》办法.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L532) · [第 14 条 · 并列义务](条文补录402.lean#L15) · [15](浙江省实施《中华人民共和国教师法》办法.lean#L28) · [第 16 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L66) · [第 17 条 · 分句条件义务](条文补录601.lean#L1613) · [第 18 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 19 条 · 条件权利行使](条文补录901.lean#L1390) · [第 20 条 · 本法规的直接适用与参照](条文补录32601.lean#L22) · [第 21 条 · 何时开始施行](条文补录14202.lean#L903) |
| [浙江省实施《中华人民共和国村民委员会组织法》办法](原文/浙江省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821) | 48 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L156) · [第 2 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 3 条 · 报请批准或通过与结果记录](条文补录11601.lean#L30) · [第 4 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L301) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L403) · [第 9 条 · 义务](行为规范004.lean#L528) · [第 10 条 · 直接负责事项](条文补录801.lean#L611) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 12 条 · 提前量](条文补录101.lean#L1298) · [第 13 条 · 比例下限](条文补录101.lean#L1310) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L726) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [16](浙江省实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 18 条 · 数量下限](条文补录101.lean#L1324) · [第 19 条 · 义务](行为规范004.lean#L532) · [第 20 条 · 比例下限](条文补录101.lean#L1337) · [第 21 条 · 义务](行为规范004.lean#L536) · [第 22 条 · 比例下限](条文补录101.lean#L1352) · [第 23 条 · 提前量](条文补录101.lean#L1370) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 25 条 · 过半数](条文补录101.lean#L1383) · [第 26 条 · 过半数](条文补录101.lean#L1399) · [第 27 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 28 条 · 义务](行为规范004.lean#L540) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 31 条 · 阶段义务](条文补录501.lean#L613) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L740) · [33](浙江省实施《中华人民共和国村民委员会组织法》办法.lean#L36) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L350) · [第 35 条 · 期限余量](数值规则.lean#L886) · [第 36 条 · 日数余量](条文补录002.lean#L590) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 38 条 · 义务](行为规范004.lean#L544) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [第 40 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 42 条 · 分句条件义务](条文补录601.lean#L1626) · [第 43 条 · 日数余量](条文补录002.lean#L604) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 45 条 · 任一情形](条文补录002.lean#L622) · [第 46 条 · 组织实施主体](条文补录2201.lean#L701) · [第 47 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 48 条 · 何时开始施行](条文补录14202.lean#L917) |
| [浙江省实施《中华人民共和国消费者权益保护法》办法](原文/浙江省实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd) | 41 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L148) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L373) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 4 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 5 条 · 逐项分工核对](条文补录4301.lean#L124) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L340) · [第 7 条 · 限定方式与履行义务](条文补录13801.lean#L419) · [第 8 条 · 分句条件义务](条文补录601.lean#L1639) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 10 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L55) · [第 11 条 · 日数余量](条文补录002.lean#L638) · [第 12 条 · 日数余量](条文补录002.lean#L660) · [第 13 条 · 条件下的两项禁止](条文补录601.lean#L1652) · [第 14 条 · 相邻行为分别核对禁止与义务](条文补录17701.lean#L48) · [第 15 条 · 数量下限](条文补录101.lean#L1412) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 18 条 · 日数余量](条文补录002.lean#L675) · [第 19 条 · 数量下限](条文补录101.lean#L1425) · [第 20 条 · 数量下限](条文补录101.lean#L1438) · [第 21 条 · 数量下限](条文补录101.lean#L1451) · [第 22 条 · 分句条件义务](条文补录601.lean#L1665) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 24 条 · 事后履责分支核对](条文补录3701.lean#L530) · [第 25 条 · 明确事项核对](条文补录3001.lean#L259) · [第 26 条 · 日数余量](条文补录002.lean#L690) · [第 27 条 · 日数余量](条文补录002.lean#L708) · [第 28 条 · 日数余量](条文补录002.lean#L727) · [29](浙江省实施《中华人民共和国消费者权益保护法》办法.lean#L11) · [30](浙江省实施《中华人民共和国消费者权益保护法》办法.lean#L27) · [第 31 条 · 日数余量](条文补录002.lean#L742) · [第 32 条 · 期限余量](数值规则.lean#L899) · [第 33 条 · 工作日数余量](条文补录002.lean#L761) · [第 34 条 · 条件许可行为](条文补录901.lean#L1403) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 36 条 · 条件许可行为](条文补录901.lean#L1416) · [第 37 条 · 任一情形](条文补录002.lean#L775) · [第 38 条 · 罚款区间](条文补录002.lean#L792) · [第 39 条 · 按项核对明列职责](条文补录9301.lean#L318) · [第 40 条 · 条件义务](条文补录402.lean#L28) · [第 41 条 · 何时开始施行](条文补录002.lean#L809) |
| [浙江省实施《中华人民共和国献血法》办法](原文/浙江省实施《中华人民共和国献血法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e) | 29 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L165) · [第 2 条 · 义务](行为规范004.lean#L551) · [第 3 条 · 直接负责事项](条文补录801.lean#L626) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 5 条 · 义务](行为规范004.lean#L555) · [第 6 条 · 义务](行为规范004.lean#L559) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 8 条 · 义务](行为规范004.lean#L563) · [第 9 条 · 义务](行为规范004.lean#L567) · [第 10 条 · 义务](行为规范004.lean#L571) · [第 11 条 · 义务](行为规范004.lean#L575) · [第 12 条 · 县级以上职责](条文补录701.lean#L1184) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 14 条 · 分句条件义务](条文补录601.lean#L1678) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1691) · [17](浙江省实施《中华人民共和国献血法》办法.lean#L11) · [第 18 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L386) · [第 20 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 22 条 · 义务](行为规范004.lean#L579) · [第 23 条 · 义务](行为规范004.lean#L583) · [第 24 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [25](浙江省实施《中华人民共和国献血法》办法.lean#L28) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L637) · [第 27 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L232) · [第 28 条 · 任一情形](条文补录002.lean#L822) · [第 29 条 · 何时开始施行](条文补录14202.lean#L931) |
| [浙江省实施《中华人民共和国矿山安全法》办法](原文/浙江省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9) | 48 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L182) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 3 条 · 加强工作](条文补录1701.lean#L337) · [第 4 条 · 转引依据与办理记录](条文补录13501.lean#L106) · [第 5 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 6 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L67) · [第 7 条 · 标准规范核对](条文补录1401.lean#L533) · [第 8 条 · 阶段义务](条文补录501.lean#L626) · [第 9 条 · 条件禁止](条文补录402.lean#L41) · [第 10 条 · 办理程度核对](条文补录2501.lean#L325) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 12 条 · 编制文件](条文补录1601.lean#L623) · [第 13 条 · 义务和禁令分句分别核对](条文补录10301.lean#L92) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 15 条 · 条件义务](条文补录402.lean#L54) · [第 16 条 · 义务](行为规范004.lean#L590) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 21 条 · 法定作为要求与同一事项的履行状态](条文补录36701.lean#L10) · [第 22 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L636) · [第 24 条 · 并列依据核对](条文补录2301.lean#L418) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 26 条 · 办理程度核对](条文补录2501.lean#L338) · [第 27 条 · 义务](行为规范004.lean#L594) · [第 28 条 · 分句条件禁止](条文补录601.lean#L1704) · [第 29 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L79) · [第 30 条 · 义务](行为规范004.lean#L598) · [31](浙江省实施《中华人民共和国矿山安全法》办法.lean#L11) · [第 32 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [33](浙江省实施《中华人民共和国矿山安全法》办法.lean#L30) · [第 34 条 · 行使条件与完整事项](条文补录2101.lean#L714) · [第 35 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 36 条 · 逐项分工核对](条文补录4301.lean#L140) · [第 37 条 · 立即办理](条文补录1201.lean#L1001) · [第 38 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L41) · [第 39 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 40 条 · 责令事项核对](条文补录2601.lean#L110) · [第 41 条 · 罚款区间](条文补录002.lean#L839) · [第 42 条 · 罚款区间](数值规则.lean#L914) · [第 43 条 · 限期指令核对](条文补录2601.lean#L124) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 45 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L47) · [第 46 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L65) · [第 47 条 · 追责前提及认定核对](条文补录13701.lean#L245) · [第 48 条 · 何时开始施行](条文补录14202.lean#L945) |
| [浙江省实施《中华人民共和国老年人权益保障法》办法](原文/浙江省实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150) | 36 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L199) · [2](浙江省实施《中华人民共和国老年人权益保障法》办法.lean#L11) · [第 3 条 · 完整引文语境下的行使权利](条文补录17801.lean#L119) · [第 4 条 · 义务](行为规范001.lean#L539) · [第 5 条 · 义务](行为规范001.lean#L543) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L912) · [9](浙江省实施《中华人民共和国老年人权益保障法》办法.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L547) · [第 11 条 · 义务](行为规范001.lean#L551) · [第 12 条 · 阶段义务](条文补录501.lean#L639) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L355) · [第 14 条 · 条件义务](条文补录402.lean#L67) · [第 15 条 · 主体许可行为](条文补录901.lean#L1429) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 17 条 · 义务](行为规范001.lean#L555) · [第 18 条 · 义务](行为规范001.lean#L559) · [第 19 条 · 并列义务](条文补录402.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L563) · [第 21 条 · 开展活动](条文补录1701.lean#L350) · [第 22 条 · 义务](行为规范001.lean#L567) · [第 23 条 · 义务](行为规范001.lean#L571) · [第 24 条 · 鼓励事项](条文补录1501.lean#L768) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L782) · [第 26 条 · 可选行为记录](条文补录14810.lean#L31) · [第 27 条 · 制定编制主体](条文补录2201.lean#L714) · [第 28 条 · 农村老年人的集资收费豁免](条文补录40201.lean#L7) · [第 29 条 · 各级职责](条文补录701.lean#L1197) · [第 30 条 · 义务](行为规范001.lean#L575) · [第 31 条 · 首项明确行为的行使权利](条文补录18401.lean#L164) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L544) · [第 33 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L221) · [第 35 条 · 地方活动日的日期和历法](条文补录31101.lean#L8) · [第 36 条 · 何时开始施行](条文补录14202.lean#L959) |
| [浙江省实施《中华人民共和国节约能源法》办法](原文/浙江省实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 3 条 · 原则适用核对](条文补录3801.lean#L250) · [第 4 条 · 义务](行为规范004.lean#L605) · [第 5 条 · 义务](行为规范004.lean#L609) · [第 6 条 · 义务](行为规范004.lean#L613) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1210) · [第 8 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L78) · [第 9 条 · 义务](行为规范004.lean#L617) · [第 10 条 · 分项义务](条文补录301.lean#L1341) · [第 11 条 · 鼓励事项](条文补录1501.lean#L796) · [第 12 条 · 义务](行为规范004.lean#L621) · [第 13 条 · 县级以上职责](条文补录701.lean#L1223) · [14](浙江省实施《中华人民共和国节约能源法》办法.lean#L11) · [第 15 条 · 两项禁止](条文补录601.lean#L1717) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L351) · [第 18 条 · 任一情形](条文补录002.lean#L852) · [第 19 条 · 条件禁止](条文补录402.lean#L93) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L356) · [第 21 条 · 义务](行为规范004.lean#L625) · [第 22 条 · 义务](行为规范004.lean#L629) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 24 条 · 义务](行为规范004.lean#L633) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L932) · [第 26 条 · 鼓励事项](条文补录1501.lean#L810) · [第 27 条 · 义务](行为规范004.lean#L637) · [第 28 条 · 加强工作](条文补录1701.lean#L363) · [第 29 条 · 义务](行为规范004.lean#L641) · [第 30 条 · 鼓励事项](条文补录1501.lean#L824) · [第 31 条 · 规定要求核对](条文补录1401.lean#L546) · [第 32 条 · 义务](行为规范004.lean#L645) · [第 33 条 · 义务](行为规范004.lean#L649) · [第 34 条 · 义务](行为规范004.lean#L653) · [第 35 条 · 义务](行为规范004.lean#L657) · [第 36 条 · 义务](行为规范004.lean#L661) · [第 37 条 · 层级履行核对](条文补录4701.lean#L13) · [第 38 条 · 义务](行为规范004.lean#L665) · [第 39 条 · 义务](行为规范004.lean#L669) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 41 条 · 义务](行为规范004.lean#L673) · [第 42 条 · 义务](行为规范004.lean#L677) · [第 43 条 · 义务](行为规范004.lean#L681) · [44](浙江省实施《中华人民共和国节约能源法》办法.lean#L27) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L838) · [第 46 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L650) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L235) · [第 49 条 · 罚款区间](条文补录002.lean#L869) · [第 50 条 · 罚款区间](数值规则.lean#L927) · [第 51 条 · 任一情形](条文补录002.lean#L882) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 53 条 · 何时开始施行](条文补录14202.lean#L976) |
| [浙江省实施《中华人民共和国道路交通安全法》办法](原文/浙江省实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa) | 95 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L216) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 3 条 · 义务](行为规范004.lean#L688) · [第 4 条 · 并列三项任务](条文补录1101.lean#L494) · [第 5 条 · 义务](行为规范004.lean#L692) · [第 6 条 · 同一主体整组行为的禁止行为](条文补录17001.lean#L96) · [第 7 条 · 日数余量](条文补录002.lean#L901) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 9 条 · 数量上限](条文补录101.lean#L1463) · [第 10 条 · 数量上限](条文补录101.lean#L1479) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 14 条 · 标准规范核对](条文补录1401.lean#L559) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L585) · [17](浙江省实施《中华人民共和国道路交通安全法》办法.lean#L11) · [第 18 条 · 义务](行为规范004.lean#L696) · [第 19 条 · 义务](行为规范004.lean#L700) · [第 20 条 · 指定事件之前的办理记录](条文补录13601.lean#L26) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L727) · [第 22 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 23 条 · 标准规范核对](条文补录1401.lean#L572) · [第 24 条 · 条件许可行为](条文补录901.lean#L1442) · [第 25 条 · 日数余量](条文补录002.lean#L914) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L227) · [28](浙江省实施《中华人民共和国道路交通安全法》办法.lean#L33) · [第 29 条 · 逐年办理](条文补录1201.lean#L1014) · [第 30 条 · 义务](行为规范004.lean#L704) · [第 31 条 · 义务](行为规范004.lean#L708) · [第 32 条 · 批准或同意等前提](条文补录501.lean#L652) · [第 33 条 · 两处明示条件及对应事项核对](条文补录14802.lean#L12) · [第 34 条 · 分句条件义务](条文补录601.lean#L1730) · [第 35 条 · 适用语境与禁止行为](条文补录13801.lean#L470) · [第 36 条 · 义务](行为规范004.lean#L712) · [第 37 条 · 分句条件义务](条文补录601.lean#L1743) · [第 38 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 39 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L740) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 42 条 · 阶段义务](条文补录501.lean#L665) · [第 43 条 · 适用语境与禁止行为](条文补录13801.lean#L487) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 45 条 · 事项发生阶段核对](条文补录7001.lean#L146) · [第 46 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L9) · [第 47 条 · 义务限定核对·依据或标准](条文补录10001.lean#L180) · [第 48 条 · 分项义务](条文补录301.lean#L1361) · [第 49 条 · 禁止行为](条文补录002.lean#L928) · [第 50 条 · 数量上限](条文补录101.lean#L1492) · [第 51 条 · 分项义务](条文补录301.lean#L1381) · [第 52 条 · 分句条件义务](条文补录601.lean#L1756) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 54 条 · 条件义务](条文补录402.lean#L106) · [第 55 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L85) · [第 56 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L84) · [第 57 条 · 日数余量](条文补录002.lean#L946) · [第 58 条 · 数量上限](条文补录101.lean#L1511) · [第 59 条 · 比例上限](条文补录101.lean#L1522) · [第 60 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 61 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L249) · [第 62 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L101) · [第 63 条 · 首项明确行为的选择办理](条文补录18401.lean#L215) · [第 64 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L266) · [第 65 条 · 义务](行为规范004.lean#L716) · [第 66 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L61) · [第 67 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 68 条 · 数量下限](条文补录101.lean#L1538) · [第 69 条 · 罚款上限](条文补录101.lean#L1549) · [第 70 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L119) · [第 71 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L51) · [第 72 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L454) · [第 73 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L471) · [第 74 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 75 条 · 列举情形之一](条文补录301.lean#L1400) · [第 76 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L488) · [第 77 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 78 条 · 任一情形](条文补录002.lean#L966) · [第 79 条 · 单独分句中的禁止行为](条文补录16401.lean#L245) · [第 80 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 81 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 82 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 83 条 · 罚款区间](数值规则.lean#L940) · [第 84 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L283) · [第 85 条 · 罚款区间](条文补录002.lean#L990) · [第 86 条 · 罚款区间](条文补录002.lean#L1005) · [第 87 条 · 阶段义务](条文补录501.lean#L678) · [第 88 条 · 前件合读与履行义务](条文补录15301.lean#L1217) · [第 89 条 · 列举行为行政处分核对](条文补录3401.lean#L138) · [第 90 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 91 条 · 列举行为行政处分核对](条文补录3401.lean#L152) · [第 92 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 93 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 94 条 · 条件义务](条文补录402.lean#L119) · [第 95 条 · 何时开始施行](条文补录14202.lean#L990) |
| [浙江省审计条例](原文/浙江省审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee) | 57 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L952) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L318) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [第 5 条 · 义务](行为规范004.lean#L723) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 7 条 · 义务](行为规范004.lean#L727) · [第 8 条 · 义务](行为规范004.lean#L731) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L753) · [第 11 条 · 分项义务](条文补录301.lean#L1424) · [第 12 条 · 按项核对审议与决定事项](条文补录9301.lean#L352) · [第 13 条 · 按项核对审议与决定事项](条文补录9301.lean#L369) · [第 14 条 · 按项核对审议与决定事项](条文补录9301.lean#L386) · [第 15 条 · 县级以上职责](条文补录701.lean#L1236) · [第 16 条 · 加强工作](条文补录1701.lean#L376) · [17](浙江省审计条例.lean#L11) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 19 条 · 行使条件与完整事项](条文补录2101.lean#L766) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 21 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L66) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 23 条 · 日数余量](条文补录002.lean#L1020) · [第 24 条 · 义务](行为规范004.lean#L735) · [第 25 条 · 义务](行为规范004.lean#L739) · [26](浙江省审计条例.lean#L32) · [第 27 条 · 阶段义务](条文补录501.lean#L691) · [第 28 条 · 期限余量](数值规则.lean#L957) · [第 29 条 · 条件义务](条文补录402.lean#L132) · [第 30 条 · 义务](行为规范004.lean#L743) · [第 31 条 · 日数余量](条文补录002.lean#L1035) · [第 32 条 · 对字限定与同案行为核对](条文补录8101.lean#L191) · [第 33 条 · 并列两项任务](条文补录1101.lean#L507) · [第 34 条 · 义务](行为规范004.lean#L747) · [第 35 条 · 义务](行为规范004.lean#L751) · [第 36 条 · 加强工作](条文补录1701.lean#L389) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 38 条 · 义务限定核对·用途限定](条文补录10001.lean#L201) · [第 39 条 · 义务](行为规范004.lean#L755) · [第 40 条 · 条件禁止](条文补录402.lean#L145) · [第 41 条 · 条件权利行使](条文补录901.lean#L1455) · [第 42 条 · 分句条件义务](条文补录601.lean#L1782) · [第 43 条 · 督促职责核对](条文补录2801.lean#L637) · [第 44 条 · 义务](行为规范004.lean#L759) · [第 45 条 · 义务](行为规范004.lean#L763) · [第 46 条 · 义务](行为规范004.lean#L767) · [第 47 条 · 规定要求核对](条文补录1401.lean#L585) · [第 48 条 · 义务](行为规范004.lean#L771) · [第 49 条 · 义务](行为规范004.lean#L775) · [第 50 条 · 可选行为记录](条文补录9901.lean#L430) · [第 51 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 52 条 · 许可条件与依据](条文补录2101.lean#L779) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L663) · [第 54 条 · 列举情形择一核对](条文补录4201.lean#L249) · [第 55 条 · 任一情形](条文补录002.lean#L1050) · [第 56 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 57 条 · 何时开始施行](条文补录002.lean#L1068) |
| [浙江省家庭教育促进条例](原文/浙江省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域和事项](条文补录301.lean#L1445) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 5 条 · 义务](行为规范004.lean#L782) · [第 6 条 · 协助职责核对](条文补录2801.lean#L650) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L663) · [第 8 条 · 首项核对办理要求](条文补录17501.lean#L117) · [第 9 条 · 参加职责核对](条文补录2801.lean#L676) · [第 10 条 · 义务](行为规范004.lean#L786) · [第 11 条 · 义务](行为规范004.lean#L790) · [第 12 条 · 直接负责事项](条文补录801.lean#L641) · [第 13 条 · 义务](行为规范004.lean#L794) · [第 14 条 · 义务](行为规范004.lean#L798) · [第 15 条 · 义务](行为规范004.lean#L802) · [第 16 条 · 义务](行为规范004.lean#L806) · [第 17 条 · 县级以上职责](条文补录701.lean#L1249) · [第 18 条 · 义务](行为规范004.lean#L810) · [第 19 条 · 义务](行为规范004.lean#L814) · [第 20 条 · 义务](行为规范004.lean#L818) · [第 21 条 · 义务](行为规范004.lean#L822) · [第 22 条 · 义务](行为规范004.lean#L826) · [第 23 条 · 义务](行为规范004.lean#L830) · [第 24 条 · 村居委员会职责](条文补录701.lean#L1262) · [第 25 条 · 义务](行为规范004.lean#L834) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 27 条 · 周期办理](条文补录1201.lean#L1027) · [第 28 条 · 并列行动分别核对](条文补录6001.lean#L370) · [第 29 条 · 鼓励事项](条文补录1501.lean#L852) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L676) · [31](浙江省家庭教育促进条例.lean#L11) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L1235) · [第 33 条 · 任一情形](条文补录002.lean#L1081) · [34](浙江省家庭教育促进条例.lean#L30) · [第 35 条 · 何时开始施行](条文补录002.lean#L1097) |
| [浙江省家政服务条例](原文/浙江省家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地域和事项](条文补录301.lean#L1462) · [第 3 条 · 义务](行为规范004.lean#L841) · [第 4 条 · 职责分工事项](条文补录801.lean#L656) · [第 5 条 · 义务](行为规范004.lean#L845) · [第 6 条 · 义务](行为规范004.lean#L849) · [第 7 条 · 制度运行与推行核对](条文补录14807.lean#L26) · [第 8 条 · 日数余量](条文补录002.lean#L1110) · [第 9 条 · 可选行为记录](条文补录9901.lean#L449) · [10](浙江省家政服务条例.lean#L11) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 13 条 · 义务](行为规范004.lean#L853) · [第 14 条 · 义务](行为规范004.lean#L857) · [第 15 条 · 鼓励事项](条文补录1501.lean#L866) · [第 16 条 · 义务](行为规范004.lean#L861) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L558) · [第 19 条 · 并列行为核对](条文补录2301.lean#L432) · [20](浙江省家政服务条例.lean#L29) · [第 21 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L72) · [第 22 条 · 期限余量](数值规则.lean#L971) · [第 23 条 · 禁止行为](条文补录002.lean#L1125) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L1795) · [第 25 条 · 禁止行为](条文补录002.lean#L1143) · [第 26 条 · 禁止行为](条文补录002.lean#L1162) · [第 27 条 · 会同办理](条文补录1201.lean#L1040) · [第 28 条 · 义务](行为规范004.lean#L865) · [第 29 条 · 条件义务](条文补录402.lean#L158) · [第 30 条 · 义务](行为规范004.lean#L869) · [第 31 条 · 主体许可行为](条文补录901.lean#L1468) · [第 32 条 · 支持职责核对](条文补录2801.lean#L689) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L702) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L1275) · [第 35 条 · 并列两项任务](条文补录1101.lean#L520) · [第 36 条 · 明列依据与可选行为核对](条文补录7401.lean#L401) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L689) · [第 38 条 · 完整前件与指定办理分支](条文补录13201.lean#L266) · [第 39 条 · 罚款区间](条文补录002.lean#L1179) · [第 40 条 · 罚款区间](条文补录002.lean#L1192) · [第 41 条 · 罚款区间](条文补录002.lean#L1205) · [第 42 条 · 罚款区间](条文补录002.lean#L1219) · [第 43 条 · 何时开始施行](条文补录002.lean#L1232) |
| [浙江省少数民族权益保障条例](原文/浙江省少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 3 条 · 并列义务](条文补录402.lean#L171) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L582) · [第 6 条 · 并列三项任务](条文补录1101.lean#L533) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L1053) · [第 9 条 · 加强工作](条文补录1701.lean#L402) · [第 10 条 · 阶段禁止](条文补录501.lean#L704) · [11](浙江省少数民族权益保障条例.lean#L11) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L199) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 14 条 · 义务](行为规范001.lean#L586) · [第 15 条 · 义务](行为规范001.lean#L590) · [16](浙江省少数民族权益保障条例.lean#L39) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 19 条 · 并列行为核对](条文补录2301.lean#L446) · [第 20 条 · 义务](行为规范001.lean#L594) · [第 21 条 · 义务](行为规范001.lean#L598) · [第 22 条 · 义务](行为规范001.lean#L602) · [第 23 条 · 义务](行为规范001.lean#L606) · [第 24 条 · 支持事项](条文补录1501.lean#L880) · [第 25 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 26 条 · 义务](行为规范001.lean#L610) · [第 27 条 · 加强工作](条文补录1701.lean#L415) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L392) · [第 29 条 · 各级职责](条文补录701.lean#L1288) · [第 30 条 · 并列四项任务](条文补录1101.lean#L546) · [第 31 条 · 并列行为核对](条文补录2301.lean#L460) · [第 32 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 33 条 · 加强工作](条文补录1701.lean#L428) · [第 34 条 · 义务](行为规范001.lean#L614) · [第 35 条 · 可选行为记录](条文补录9901.lean#L468) · [第 36 条 · 分项义务](条文补录301.lean#L1480) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L792) · [第 38 条 · 义务](行为规范001.lean#L618) · [第 39 条 · 条件义务](条文补录402.lean#L184) · [第 40 条 · 职责分工事项](条文补录801.lean#L671) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 42 条 · 履职行为处分核对](条文补录3401.lean#L166) · [第 43 条 · 何时开始施行](条文补录14202.lean#L1004) |
| [浙江省就业促进条例](原文/浙江省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9) | 74 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L227) · [第 2 条 · 地域和事项](条文补录301.lean#L1509) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L222) · [第 4 条 · 义务](行为规范004.lean#L876) · [第 5 条 · 义务](行为规范004.lean#L880) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1301) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L805) · [第 8 条 · 义务](行为规范004.lean#L884) · [第 9 条 · 义务](行为规范004.lean#L888) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L572) · [第 11 条 · 义务](行为规范004.lean#L892) · [第 12 条 · 义务](行为规范004.lean#L896) · [第 13 条 · 义务](行为规范004.lean#L900) · [第 14 条 · 办理程度核对](条文补录2501.lean#L364) · [第 15 条 · 并列依据核对](条文补录2301.lean#L474) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L431) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 18 条 · 义务](行为规范004.lean#L904) · [第 19 条 · 并列两项任务](条文补录1101.lean#L559) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 21 条 · 县级以上职责](条文补录701.lean#L1314) · [第 22 条 · 义务](行为规范004.lean#L908) · [第 23 条 · 义务](行为规范004.lean#L912) · [第 24 条 · 会同办理](条文补录1201.lean#L1066) · [第 25 条 · 鼓励事项](条文补录1501.lean#L894) · [第 26 条 · 义务](行为规范004.lean#L916) · [第 27 条 · 义务](行为规范004.lean#L920) · [第 28 条 · 义务](行为规范004.lean#L924) · [第 29 条 · 义务](行为规范004.lean#L928) · [第 30 条 · 义务](行为规范004.lean#L932) · [第 31 条 · 义务](行为规范004.lean#L936) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L586) · [第 33 条 · 义务](行为规范004.lean#L940) · [第 34 条 · 义务](行为规范004.lean#L944) · [第 35 条 · 义务](行为规范004.lean#L948) · [第 36 条 · 义务](行为规范004.lean#L952) · [第 37 条 · 义务](行为规范004.lean#L956) · [第 38 条 · 县级以上职责](条文补录701.lean#L1327) · [第 39 条 · 会同办理](条文补录1201.lean#L1079) · [第 40 条 · 职责分工事项](条文补录801.lean#L686) · [第 41 条 · 义务](行为规范004.lean#L960) · [第 42 条 · 义务](行为规范004.lean#L964) · [第 43 条 · 义务](行为规范004.lean#L968) · [第 44 条 · 义务](行为规范004.lean#L972) · [第 45 条 · 加强工作](条文补录1701.lean#L441) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 47 条 · 义务](行为规范004.lean#L976) · [第 48 条 · 义务](行为规范004.lean#L980) · [第 49 条 · 义务](行为规范004.lean#L984) · [第 50 条 · 义务](行为规范004.lean#L988) · [第 51 条 · 义务](行为规范004.lean#L992) · [第 52 条 · 义务](行为规范004.lean#L996) · [第 53 条 · 社会公开](条文补录1201.lean#L1092) · [第 54 条 · 数量下限](条文补录101.lean#L1564) · [55](浙江省就业促进条例.lean#L11) · [第 56 条 · 分句条件义务](条文补录601.lean#L1808) · [第 57 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 58 条 · 义务](行为规范004.lean#L1000) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 60 条 · 义务](行为规范004.lean#L1004) · [第 61 条 · 周期办理](条文补录1201.lean#L1105) · [第 62 条 · 办理程度核对](条文补录2501.lean#L377) · [第 63 条 · 义务](行为规范004.lean#L1008) · [第 64 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 65 条 · 前件合读与选择办理](条文补录15301.lean#L1253) · [第 66 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L103) · [第 67 条 · 及时办理](条文补录1201.lean#L1118) · [第 68 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 69 条 · 法律行政法规转致](条文补录1001.lean#L702) · [70](浙江省就业促进条例.lean#L27) · [第 71 条 · 罚款区间](条文补录002.lean#L1245) · [第 72 条 · 罚款区间](数值规则.lean#L985) · [第 73 条 · 明示前提的承办核对](条文补录10601.lean#L216) · [第 74 条 · 何时开始施行](条文补录002.lean#L1258) |
| [浙江省工会劳动法律监督条例](原文/浙江省工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 地域和事项](条文补录301.lean#L1525) · [第 3 条 · 并列原则核对](条文补录1401.lean#L598) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 5 条 · 义务](行为规范004.lean#L1015) · [第 6 条 · 分句条件义务](条文补录601.lean#L1821) · [第 7 条 · 指定主体共同办理的核对](条文补录13901.lean#L265) · [第 8 条 · 义务](行为规范004.lean#L1019) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L715) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 11 条 · 明列依据与可选行为核对](条文补录7401.lean#L446) · [第 12 条 · 分项义务](条文补录301.lean#L1542) · [第 13 条 · 条件义务](条文补录402.lean#L197) · [第 14 条 · 条件下的义务与禁止](条文补录602.lean#L14) · [第 15 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L262) · [第 16 条 · 并列两项任务](条文补录1101.lean#L572) · [第 17 条 · 工作日数余量](条文补录002.lean#L1271) · [第 18 条 · 及时办理](条文补录1201.lean#L1131) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L600) · [20](浙江省工会劳动法律监督条例.lean#L11) · [21](浙江省工会劳动法律监督条例.lean#L35) · [第 22 条 · 期限余量](数值规则.lean#L998) · [第 23 条 · 任一情形](条文补录002.lean#L1286) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 25 条 · 法律行政法规转致](条文补录1001.lean#L715) · [第 26 条 · 责令事项核对](条文补录2601.lean#L138) · [第 27 条 · 罚款区间](条文补录002.lean#L1302) · [第 28 条 · 责令事项及前提核对](条文补录13701.lean#L263) · [第 29 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L84) · [第 30 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 31 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 32 条 · 制定编制主体](条文补录2201.lean#L727) · [第 33 条 · 何时开始施行](条文补录14202.lean#L1018) |
| [浙江省工伤保险条例](原文/浙江省工伤保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1562) · [第 3 条 · 县级以上职责](条文补录701.lean#L1340) · [第 4 条 · 义务](行为规范004.lean#L1026) · [第 5 条 · 义务](行为规范004.lean#L1030) · [第 6 条 · 义务](行为规范004.lean#L1034) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L461) · [第 8 条 · 制定编制主体](条文补录2201.lean#L740) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 义务](行为规范004.lean#L1038) · [第 11 条 · 日数余量](条文补录002.lean#L1315) · [第 12 条 · 期限余量](数值规则.lean#L1011) · [13](浙江省工伤保险条例.lean#L11) · [第 14 条 · 条件义务](条文补录402.lean#L210) · [第 15 条 · 明确事项核对](条文补录3001.lean#L272) · [第 16 条 · 可选事项正反记录核对](条文补录9701.lean#L972) · [第 17 条 · 阶段义务](条文补录501.lean#L717) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L263) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L818) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 21 条 · 直接负责事项](条文补录801.lean#L701) · [第 22 条 · 任一情形](条文补录002.lean#L1330) · [第 23 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L51) · [第 24 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L44) · [第 25 条 · 办理管理主体](条文补录2201.lean#L753) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L411) · [27](浙江省工伤保险条例.lean#L28) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 30 条 · 义务](行为规范004.lean#L1042) · [第 31 条 · 公开、自愿或无偿等行为限定](条文补录36403.lean#L29) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L476) · [第 33 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L422) · [第 35 条 · 未满周岁](条文补录101.lean#L1575) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L300) · [第 37 条 · 会同分工核对](条文补录4401.lean#L12) · [第 38 条 · 本法规的直接适用与参照](条文补录32601.lean#L36) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 40 条 · 何时开始施行](条文补录14202.lean#L1032) |
| [浙江省平安建设条例](原文/浙江省平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579) | 66 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L1578) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 4 条 · 按引导语核对前两项义务](条文补录16301.lean#L419) · [第 5 条 · 并列两项任务](条文补录1101.lean#L585) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L390) · [第 7 条 · 分项义务](条文补录301.lean#L1594) · [第 8 条 · 义务](行为规范001.lean#L625) · [第 9 条 · 义务](行为规范001.lean#L629) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L493) · [11](浙江省平安建设条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L633) · [第 13 条 · 义务](行为规范001.lean#L637) · [第 14 条 · 及时办理](条文补录1201.lean#L1144) · [第 15 条 · 义务](行为规范001.lean#L641) · [第 16 条 · 分句条件义务](条文补录602.lean#L27) · [第 17 条 · 并列行为核对](条文补录2301.lean#L488) · [第 18 条 · 分句条件义务](条文补录602.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L645) · [第 20 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L58) · [第 21 条 · 义务](行为规范001.lean#L649) · [第 22 条 · 义务](行为规范001.lean#L653) · [第 23 条 · 义务](行为规范001.lean#L657) · [第 24 条 · 义务](行为规范001.lean#L661) · [第 25 条 · 义务](行为规范001.lean#L665) · [第 26 条 · 加强工作](条文补录1701.lean#L454) · [第 27 条 · 义务](行为规范001.lean#L669) · [第 28 条 · 义务](行为规范001.lean#L673) · [第 29 条 · 义务](行为规范001.lean#L677) · [第 30 条 · 并列两项任务](条文补录1101.lean#L598) · [第 31 条 · 义务](行为规范001.lean#L681) · [第 32 条 · 义务](行为规范001.lean#L685) · [第 33 条 · 及时办理](条文补录1201.lean#L1157) · [第 34 条 · 义务](行为规范001.lean#L689) · [第 35 条 · 义务](行为规范001.lean#L693) · [第 36 条 · 义务](行为规范001.lean#L697) · [第 37 条 · 条件义务](条文补录402.lean#L223) · [第 38 条 · 各级职责](条文补录701.lean#L1353) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L675) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 41 条 · 乡镇和街道职责](条文补录701.lean#L1366) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L908) · [第 43 条 · 义务](行为规范001.lean#L701) · [第 44 条 · 各级职责](条文补录701.lean#L1379) · [第 45 条 · 并列行为核对](条文补录2301.lean#L502) · [第 46 条 · 加强工作](条文补录1701.lean#L467) · [第 47 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 49 条 · 义务](行为规范001.lean#L705) · [第 50 条 · 义务](行为规范001.lean#L709) · [第 51 条 · 义务](行为规范001.lean#L713) · [第 52 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 53 条 · 义务](行为规范001.lean#L717) · [第 54 条 · 并列两项任务](条文补录1101.lean#L611) · [第 55 条 · 县级以上职责](条文补录701.lean#L1392) · [第 56 条 · 义务](行为规范001.lean#L721) · [第 57 条 · 各级职责](条文补录701.lean#L1405) · [第 58 条 · 义务](行为规范001.lean#L725) · [第 59 条 · 各级职责](条文补录701.lean#L1418) · [第 60 条 · 义务](行为规范001.lean#L729) · [第 61 条 · 义务](行为规范001.lean#L733) · [第 62 条 · 义务与禁止](条文补录602.lean#L53) · [第 63 条 · 义务](行为规范001.lean#L737) · [第 64 条 · 组织职责核对](条文补录2801.lean#L728) · [65](浙江省平安建设条例.lean#L34) · [第 66 条 · 何时开始施行](条文补录14202.lean#L1046) |
| [浙江省广告管理条例](原文/浙江省广告管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 地域和事项](条文补录301.lean#L1616) · [第 3 条 · 义务](行为规范004.lean#L1049) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 5 条 · 条件义务](条文补录402.lean#L236) · [6](浙江省广告管理条例.lean#L11) · [第 7 条 · 任一情形](条文补录002.lean#L1346) · [第 8 条 · 列举情形之一](条文补录301.lean#L1634) · [第 9 条 · 分句条件义务](条文补录602.lean#L66) · [第 10 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L66) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 12 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [13](浙江省广告管理条例.lean#L30) · [第 14 条 · 条件义务](条文补录402.lean#L249) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 16 条 · 数量下限](条文补录101.lean#L1588) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 18 条 · 列举情形之一](条文补录301.lean#L1655) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L385) · [第 21 条 · 条件义务](条文补录402.lean#L262) · [第 22 条 · 条件义务](条文补录402.lean#L275) · [第 23 条 · 任一情形](条文补录002.lean#L1364) · [第 24 条 · 标准规范核对](条文补录1401.lean#L611) · [第 25 条 · 义务](行为规范004.lean#L1053) · [第 26 条 · 分句条件义务](条文补录602.lean#L79) · [第 27 条 · 阶段义务](条文补录501.lean#L730) · [第 28 条 · 期限余量](数值规则.lean#L1025) · [第 29 条 · 义务](行为规范004.lean#L1057) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L728) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L281) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L614) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L440) · [第 35 条 · 任一情形](条文补录002.lean#L1381) · [第 36 条 · 罚款区间](条文补录002.lean#L1399) · [第 37 条 · 罚款上限](条文补录101.lean#L1601) · [第 38 条 · 罚款区间](条文补录002.lean#L1412) · [第 39 条 · 罚款上限](条文补录101.lean#L1612) · [第 40 条 · 何时开始施行](条文补录002.lean#L1425) |
| [浙江省广播电视管理条例](原文/浙江省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域和事项](条文补录301.lean#L1675) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L992) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L236) · [第 5 条 · 义务](行为规范004.lean#L1064) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 7 条 · 职责分工事项](条文补录801.lean#L716) · [第 8 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L121) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 10 条 · 全部条件](条文补录002.lean#L1438) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 14 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 15 条 · 条件义务](条文补录402.lean#L288) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 17 条 · 禁止](行为规范004.lean#L1068) · [18](浙江省广播电视管理条例.lean#L11) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L453) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L444) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L688) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 23 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 24 条 · 规定要求核对](条文补录1401.lean#L624) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L400) · [第 26 条 · 规定要求核对](条文补录1401.lean#L637) · [27](浙江省广播电视管理条例.lean#L28) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 29 条 · 义务](行为规范004.lean#L1072) · [第 30 条 · 办理管理主体](条文补录2201.lean#L766) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 32 条 · 标准规范核对](条文补录1401.lean#L650) · [第 33 条 · 标准规范核对](条文补录1401.lean#L663) · [第 34 条 · 主体许可行为](条文补录901.lean#L1481) · [第 35 条 · 指定事项与负责主体](条文补录19601.lean#L7) · [第 36 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 37 条 · 倍数罚款](条文补录101.lean#L1623) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 39 条 · 罚款上限](条文补录101.lean#L1637) · [第 40 条 · 罚款区间](条文补录002.lean#L1458) · [第 41 条 · 罚款区间](数值规则.lean#L1038) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L299) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 44 条 · 条件许可行为](条文补录901.lean#L1494) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L180) · [第 46 条 · 按明文援引核对办理](条文补录9401.lean#L430) · [第 47 条 · 何时开始施行](条文补录14202.lean#L1060) |
| [浙江省建筑业管理条例](原文/浙江省建筑业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和事项](条文补录301.lean#L1691) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 5 条 · 明确转引的办理依据及事项](条文补录21601.lean#L58) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 7 条 · 定义的列明主体择一核对](条文补录7301.lean#L101) · [8](浙江省建筑业管理条例.lean#L11) · [第 9 条 · 适用语境与禁止行为](条文补录13801.lean#L504) · [第 10 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 12 条 · 条件禁止](条文补录402.lean#L301) · [第 13 条 · 义务](行为规范004.lean#L1079) · [第 14 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L66) · [第 15 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 16 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 17 条 · 条件义务](条文补录402.lean#L314) · [第 18 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [19](浙江省建筑业管理条例.lean#L29) · [第 20 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 21 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 23 条 · 标准规范核对](条文补录1401.lean#L676) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 25 条 · 阶段义务](条文补录501.lean#L743) · [第 26 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L138) · [第 27 条 · 标准规范核对](条文补录1401.lean#L689) · [第 28 条 · 列明范围的单向归入](条文补录19401.lean#L136) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 30 条 · 赔偿和致损归属核对](条文补录13701.lean#L317) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L403) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 33 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L156) · [第 34 条 · 前件和对应事项之同时办理](条文补录19501.lean#L458) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L449) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 38 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L99) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 41 条 · 罚款区间](数值规则.lean#L1051) · [第 42 条 · 倍数罚款](条文补录101.lean#L1648) · [第 43 条 · 本法规的直接适用与参照](条文补录32601.lean#L50) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 46 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L173) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 48 条 · 何时开始施行](条文补录14202.lean#L1074) |
| [浙江省建设工程勘察设计管理条例](原文/浙江省建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L278) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 5 条 · 直接负责事项](条文补录801.lean#L731) · [第 6 条 · 义务](行为规范004.lean#L1086) · [第 7 条 · 义务](行为规范004.lean#L1090) · [第 8 条 · 规定要求核对](条文补录1401.lean#L702) · [第 9 条 · 对字限定与同案行为核对](条文补录8101.lean#L206) · [第 10 条 · 禁止](行为规范004.lean#L1094) · [11](浙江省建设工程勘察设计管理条例.lean#L11) · [第 12 条 · 义务与禁止](条文补录602.lean#L92) · [第 13 条 · 主体许可行为](条文补录901.lean#L1507) · [第 14 条 · 条件义务](条文补录402.lean#L327) · [第 15 条 · 条件许可行为](条文补录901.lean#L1520) · [第 16 条 · 义务](行为规范004.lean#L1098) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 18 条 · 义务](行为规范004.lean#L1102) · [第 19 条 · 义务](行为规范004.lean#L1106) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 21 条 · 标准规范核对](条文补录1401.lean#L715) · [第 22 条 · 标准规范核对](条文补录1401.lean#L728) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 24 条 · 并列行为核对](条文补录2301.lean#L516) · [第 25 条 · 会同办理](条文补录1201.lean#L1170) · [第 26 条 · 义务](行为规范004.lean#L1110) · [第 27 条 · 条件禁止](条文补录402.lean#L340) · [第 28 条 · 义务](行为规范004.lean#L1114) · [第 29 条 · 禁止事项正反记录核对](条文补录9701.lean#L1012) · [30](浙江省建设工程勘察设计管理条例.lean#L33) · [第 31 条 · 义务](行为规范004.lean#L1118) · [第 32 条 · 义务](行为规范004.lean#L1122) · [第 33 条 · 义务](行为规范004.lean#L1126) · [第 34 条 · 义务](行为规范004.lean#L1130) · [第 35 条 · 义务](行为规范004.lean#L1134) · [第 36 条 · 罚款区间](条文补录002.lean#L1472) · [第 37 条 · 罚款区间](条文补录002.lean#L1488) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 39 条 · 罚款区间](数值规则.lean#L1071) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L335) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L491) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 44 条 · 何时开始施行](条文补录14202.lean#L1091) |
| [浙江省建设工程监理管理条例](原文/浙江省建设工程监理管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 3 条 · 县级以上职责](条文补录701.lean#L1431) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L506) · [第 5 条 · 并列原则核对](条文补录1401.lean#L741) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L415) · [第 7 条 · 禁止](行为规范005.lean#L12) · [第 8 条 · 条件禁止](条文补录402.lean#L353) · [第 9 条 · 禁止](行为规范005.lean#L16) · [第 10 条 · 条件义务](条文补录402.lean#L366) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L420) · [第 12 条 · 主体许可行为](条文补录901.lean#L1533) · [13](浙江省建设工程监理管理条例.lean#L11) · [第 14 条 · 条件义务](条文补录402.lean#L379) · [第 15 条 · 阶段义务](条文补录501.lean#L756) · [第 16 条 · 并列义务](条文补录402.lean#L392) · [第 17 条 · 条件义务](条文补录402.lean#L405) · [第 18 条 · 条件义务](条文补录402.lean#L418) · [19](浙江省建设工程监理管理条例.lean#L25) · [第 20 条 · 义务](行为规范005.lean#L20) · [第 21 条 · 条件权利行使](条文补录901.lean#L1546) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L831) · [第 24 条 · 倍数罚款](条文补录101.lean#L1666) · [第 25 条 · 罚款区间](条文补录002.lean#L1503) · [第 26 条 · 罚款区间](数值规则.lean#L1084) · [第 27 条 · 责令限期改正事项核对](条文补录8901.lean#L41) · [第 28 条 · 罚款区间](条文补录002.lean#L1516) · [第 29 条 · 同版引款前件](条文补录10201.lean#L48) · [第 30 条 · 倍数罚款](条文补录101.lean#L1681) · [第 31 条 · 罚款区间](条文补录002.lean#L1531) · [第 32 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 34 条 · 何时开始施行](条文补录48102.lean#L14) |
| [浙江省建设工程质量管理条例](原文/浙江省建设工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 7 条 · 公开、自愿或无偿等行为限定](条文补录36403.lean#L48) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L521) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 11 条 · 日数余量](条文补录002.lean#L1546) · [第 12 条 · 加强工作](条文补录1701.lean#L480) · [13](浙江省建设工程质量管理条例.lean#L11) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L754) · [第 16 条 · 清单义务适用](条文补录2001.lean#L223) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L536) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 20 条 · 标准规范核对](条文补录1401.lean#L754) · [第 21 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L317) · [第 22 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L174) · [第 23 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L192) · [第 24 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L210) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L228) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L468) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L551) · [31](浙江省建设工程质量管理条例.lean#L31) · [第 32 条 · 期限余量](数值规则.lean#L1097) · [第 33 条 · 适用语境与行使权利](条文补录13801.lean#L521) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 36 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 37 条 · 明示办理依据和办理记录](条文补录10901.lean#L335) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 39 条 · 追责前提及认定核对](条文补录13701.lean#L353) · [第 40 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L334) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 42 条 · 赔偿和致损归属核对](条文补录13701.lean#L371) · [第 43 条 · 何时开始施行](条文补录14202.lean#L1108) |
| [浙江省开发区条例](原文/浙江省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 地域和事项](条文补录301.lean#L1707) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 4 条 · 支持事项](条文补录1501.lean#L922) · [第 5 条 · 义务](行为规范001.lean#L744) · [第 6 条 · 直接负责事项](条文补录801.lean#L746) · [第 7 条 · 义务](行为规范001.lean#L748) · [第 8 条 · 制定编制主体](条文补录2201.lean#L779) · [第 9 条 · 鼓励事项](条文补录1501.lean#L936) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L1183) · [第 11 条 · 分项义务](条文补录301.lean#L1725) · [第 12 条 · 并列公开核对](条文补录2301.lean#L530) · [13](浙江省开发区条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L752) · [第 15 条 · 并列义务](条文补录402.lean#L431) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L1203) · [第 17 条 · 县级以上职责](条文补录701.lean#L1444) · [第 18 条 · 会同办理](条文补录1201.lean#L1196) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L441) · [20](浙江省开发区条例.lean#L37) · [第 21 条 · 鼓励事项](条文补录1501.lean#L950) · [第 22 条 · 义务](行为规范001.lean#L756) · [第 23 条 · 义务](行为规范001.lean#L760) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 25 条 · 义务](行为规范001.lean#L764) · [第 26 条 · 义务](行为规范001.lean#L768) · [第 27 条 · 鼓励事项](条文补录1501.lean#L964) · [第 28 条 · 义务](行为规范001.lean#L772) · [第 29 条 · 义务](行为规范001.lean#L776) · [第 30 条 · 义务](行为规范001.lean#L780) · [第 31 条 · 义务](行为规范001.lean#L784) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 33 条 · 义务](行为规范001.lean#L788) · [第 34 条 · 义务](行为规范001.lean#L792) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L194) · [第 36 条 · 何时开始施行](条文补录14202.lean#L1125) |
| [浙江省征兵工作条例](原文/浙江省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f) | 46 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L58) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L566) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 6 条 · 义务](行为规范005.lean#L27) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1032) · [第 8 条 · 义务](行为规范005.lean#L31) · [第 9 条 · 义务](行为规范005.lean#L35) · [第 10 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [11](浙江省征兵工作条例.lean#L11) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L1457) · [第 13 条 · 义务](行为规范005.lean#L39) · [第 14 条 · 并列义务](条文补录402.lean#L444) · [第 15 条 · 阶段义务](条文补录501.lean#L769) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1289) · [第 17 条 · 组织实施主体](条文补录2201.lean#L792) · [第 18 条 · 办理程度核对](条文补录2501.lean#L416) · [第 19 条 · 并列义务](条文补录402.lean#L457) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 21 条 · 义务限定核对·共同参与](条文补录14813.lean#L12) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 23 条 · 义务与禁止](条文补录602.lean#L105) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L1470) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L642) · [26](浙江省征兵工作条例.lean#L33) · [第 27 条 · 办理管理主体](条文补录2201.lean#L805) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L581) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 31 条 · 分句条件义务](条文补录602.lean#L118) · [第 32 条 · 鼓励事项](条文补录1501.lean#L978) · [第 33 条 · 明列经办方与办理记录](条文补录12401.lean#L102) · [第 34 条 · 清单权利适用](条文补录2001.lean#L237) · [第 35 条 · 条件下的两项义务](条文补录602.lean#L131) · [第 36 条 · 制定编制主体](条文补录2201.lean#L818) · [第 37 条 · 罚款区间](数值规则.lean#L1110) · [第 38 条 · 罚款区间](条文补录002.lean#L1561) · [第 39 条 · 罚款区间](条文补录002.lean#L1574) · [第 40 条 · 任一情形](条文补录002.lean#L1587) · [第 41 条 · 罚款区间](条文补录002.lean#L1603) · [第 42 条 · 任一情形](条文补录002.lean#L1622) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L351) · [第 44 条 · 事项与原文指定办理方](条文补录18801.lean#L198) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 46 条 · 何时开始施行](条文补录14202.lean#L1139) |
| [浙江省志愿服务条例](原文/浙江省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域和事项](条文补录301.lean#L1748) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 4 条 · 义务](行为规范005.lean#L46) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L1483) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 7 条 · 组织职责核对](条文补录2801.lean#L741) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 10 条 · 条件义务](条文补录402.lean#L470) · [第 11 条 · 逐项权利核对](条文补录4301.lean#L156) · [第 12 条 · 分项义务](条文补录301.lean#L1764) · [第 13 条 · 主体许可行为](条文补录901.lean#L1559) · [14](浙江省志愿服务条例.lean#L11) · [第 15 条 · 分项义务](条文补录301.lean#L1785) · [第 16 条 · 加强工作](条文补录1701.lean#L493) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 18 条 · 两项禁止](条文补录602.lean#L144) · [第 19 条 · 适应关系核对](条文补录2701.lean#L467) · [第 20 条 · 条件下的两项义务](条文补录602.lean#L157) · [第 21 条 · 列举情形之一](条文补录301.lean#L1807) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L844) · [第 23 条 · 阶段义务](条文补录501.lean#L782) · [第 24 条 · 禁止](行为规范005.lean#L50) · [第 25 条 · 普遍禁止](条文补录701.lean#L1496) · [第 26 条 · 鼓励事项](条文补录1501.lean#L992) · [第 27 条 · 义务](行为规范005.lean#L54) · [第 28 条 · 须事先取得同意](条文补录1301.lean#L806) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1209) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 31 条 · 义务](行为规范005.lean#L58) · [第 32 条 · 义务](行为规范005.lean#L62) · [第 33 条 · 并列行为核对](条文补录2301.lean#L544) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L90) · [35](浙江省志愿服务条例.lean#L29) · [第 36 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 37 条 · 何时开始施行](条文补录002.lean#L1639) |
| [浙江省快递业促进条例](原文/浙江省快递业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 义务](行为规范005.lean#L69) · [第 4 条 · 条件许可行为](条文补录901.lean#L1572) · [第 5 条 · 义务](行为规范005.lean#L73) · [第 6 条 · 县级以上职责](条文补录701.lean#L1509) · [第 7 条 · 义务](行为规范005.lean#L77) · [第 8 条 · 义务](行为规范005.lean#L81) · [第 9 条 · 义务](行为规范005.lean#L85) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L545) · [第 12 条 · 数量上限](条文补录101.lean#L1695) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 14 条 · 义务](行为规范005.lean#L89) · [第 15 条 · 分项义务](条文补录301.lean#L1830) · [16](浙江省快递业促进条例.lean#L11) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L476) · [第 18 条 · 组织活动](条文补录1701.lean#L506) · [第 19 条 · 义务](行为规范005.lean#L93) · [第 20 条 · 义务](行为规范005.lean#L97) · [第 21 条 · 县级以上职责](条文补录701.lean#L1522) · [第 22 条 · 县级以上职责](条文补录701.lean#L1535) · [第 23 条 · 义务](行为规范005.lean#L101) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 26 条 · 义务](行为规范005.lean#L105) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L170) · [第 28 条 · 条件义务](条文补录402.lean#L483) · [第 29 条 · 阶段义务](条文补录501.lean#L795) · [第 30 条 · 义务](行为规范005.lean#L109) · [第 31 条 · 义务](行为规范005.lean#L113) · [32](浙江省快递业促进条例.lean#L30) · [第 33 条 · 数量下限](条文补录101.lean#L1712) · [第 34 条 · 义务](行为规范005.lean#L117) · [第 35 条 · 义务](行为规范005.lean#L121) · [第 36 条 · 条件下的义务与禁止](条文补录602.lean#L183) · [第 37 条 · 期限余量](数值规则.lean#L1123) · [第 38 条 · 条件义务](条文补录402.lean#L496) · [第 39 条 · 主体许可行为](条文补录901.lean#L1585) · [第 40 条 · 义务](行为规范005.lean#L125) · [第 41 条 · 并列两项任务](条文补录1101.lean#L624) · [第 42 条 · 义务](行为规范005.lean#L129) · [第 43 条 · 义务](行为规范005.lean#L133) · [第 44 条 · 义务](行为规范005.lean#L137) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L845) · [第 46 条 · 罚款区间](条文补录002.lean#L1652) · [第 47 条 · 罚款区间](条文补录002.lean#L1668) · [第 48 条 · 罚款区间](条文补录002.lean#L1681) · [第 49 条 · 何时开始施行](条文补录002.lean#L1694) |
| [浙江省房屋使用安全管理条例](原文/浙江省房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 地域和事项](条文补录301.lean#L1850) · [第 3 条 · 义务](行为规范005.lean#L144) · [第 4 条 · 县级以上职责](条文补录701.lean#L1548) · [第 5 条 · 义务](行为规范005.lean#L148) · [第 6 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L102) · [7](浙江省房屋使用安全管理条例.lean#L11) · [第 8 条 · 阶段义务](条文补录501.lean#L808) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 11 条 · 分句条件义务](条文补录602.lean#L196) · [第 12 条 · 分句条件义务](条文补录602.lean#L209) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 14 条 · 条件义务](条文补录402.lean#L509) · [第 15 条 · 日数余量](条文补录002.lean#L1707) · [第 16 条 · 组织职责核对](条文补录2801.lean#L754) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 19 条 · 日数余量](条文补录002.lean#L1728) · [第 20 条 · 日数余量](条文补录002.lean#L1744) · [第 21 条 · 日数余量](条文补录002.lean#L1759) · [第 22 条 · 日数余量](条文补录002.lean#L1774) · [23](浙江省房屋使用安全管理条例.lean#L46) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L656) · [第 25 条 · 并列两项任务](条文补录1101.lean#L637) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L494) · [第 27 条 · 制定文件](条文补录1601.lean#L701) · [第 28 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 29 条 · 义务](行为规范005.lean#L152) · [第 30 条 · 日数余量](条文补录002.lean#L1788) · [第 31 条 · 期限余量](数值规则.lean#L1138) · [第 32 条 · 义务](行为规范005.lean#L156) · [第 33 条 · 禁止](行为规范005.lean#L160) · [第 34 条 · 阶段义务](条文补录501.lean#L821) · [第 35 条 · 主体许可行为](条文补录901.lean#L1598) · [第 36 条 · 法律行政法规转致](条文补录1001.lean#L858) · [第 37 条 · 罚款区间](条文补录002.lean#L1801) · [第 38 条 · 罚款区间](条文补录002.lean#L1814) · [第 39 条 · 罚款区间](条文补录002.lean#L1827) · [第 40 条 · 罚款区间](条文补录002.lean#L1840) · [第 41 条 · 罚款区间](条文补录002.lean#L1856) · [第 42 条 · 罚款区间](条文补录002.lean#L1869) · [第 43 条 · 罚款区间](条文补录002.lean#L1883) · [第 44 条 · 罚款区间](条文补录002.lean#L1896) · [第 45 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L368) · [第 46 条 · 何时开始施行](条文补录14202.lean#L1153) |
| [浙江省技术市场条例](原文/浙江省技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L282) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 义务](行为规范005.lean#L167) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [第 5 条 · 义务](行为规范005.lean#L171) · [第 6 条 · 义务](行为规范005.lean#L175) · [7](浙江省技术市场条例.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 9 条 · 义务限定核对·处置对象](条文补录10001.lean#L243) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 11 条 · 义务](行为规范005.lean#L179) · [第 12 条 · 同一记录可选事项核对](条文补录6701.lean#L411) · [第 13 条 · 并列行为核对](条文补录2301.lean#L558) · [第 14 条 · 禁止行为](条文补录002.lean#L1909) · [15](浙江省技术市场条例.lean#L27) · [第 16 条 · 日数余量](条文补录002.lean#L1928) · [第 17 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 19 条 · 可选决策程序](条文补录3101.lean#L768) · [第 20 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L77) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 22 条 · 义务](行为规范005.lean#L183) · [第 23 条 · 法律行政法规转致](条文补录1001.lean#L871) · [第 24 条 · 罚款区间](数值规则.lean#L1151) · [第 25 条 · 倍数罚款](条文补录101.lean#L1725) · [第 26 条 · 罚款区间](条文补录002.lean#L1941) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L208) · [第 28 条 · 何时开始施行](条文补录14202.lean#L1167) |
| [浙江省推进长三角区域社会保障卡居民服务一卡通规定](原文/浙江省推进长三角区域社会保障卡居民服务一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d) | 23 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 3 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 6 条 · 县级以上职责](条文补录701.lean#L1561) · [第 7 条 · 按分工核对职责与协同记录](条文补录12601.lean#L27) · [第 8 条 · 义务](行为规范005.lean#L190) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1273) · [10](浙江省推进长三角区域社会保障卡居民服务一卡通规定.lean#L11) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L1343) · [12](浙江省推进长三角区域社会保障卡居民服务一卡通规定.lean#L37) · [第 13 条 · 可选行为记录](条文补录9901.lean#L487) · [第 14 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L62) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L1072) · [第 18 条 · 并列五项任务](条文补录1101.lean#L650) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L767) · [第 20 条 · 义务](行为规范005.lean#L194) · [第 21 条 · 责令改正事项核对](条文补录8901.lean#L56) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L116) · [第 23 条 · 何时开始施行](条文补录002.lean#L1957) |
| [浙江省政府非税收入管理条例](原文/浙江省政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 5 条 · 义务](行为规范005.lean#L201) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L100) · [第 7 条 · 义务](行为规范005.lean#L205) · [第 8 条 · 义务限定核对·依据或标准](条文补录10001.lean#L264) · [第 9 条 · 期限余量](数值规则.lean#L1164) · [第 10 条 · 条件义务](条文补录402.lean#L522) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L487) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L596) · [第 13 条 · 两项禁止](条文补录602.lean#L222) · [第 14 条 · 已有规定转致核对](条文补录3301.lean#L166) · [第 15 条 · 分项义务](条文补录301.lean#L1869) · [第 16 条 · 两项禁止](条文补录602.lean#L235) · [第 17 条 · 主体许可行为](条文补录901.lean#L1611) · [第 18 条 · 县级以上职责](条文补录701.lean#L1574) · [第 19 条 · 条件义务](条文补录402.lean#L535) · [第 20 条 · 普遍禁止](条文补录701.lean#L1587) · [第 21 条 · 县级以上职责](条文补录701.lean#L1600) · [22](浙江省政府非税收入管理条例.lean#L11) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L832) · [第 24 条 · 义务](行为规范005.lean#L209) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [27](浙江省政府非税收入管理条例.lean#L32) · [第 28 条 · 义务](行为规范005.lean#L213) · [第 29 条 · 工作日数余量](条文补录002.lean#L1970) · [第 30 条 · 条件义务](条文补录402.lean#L548) · [第 31 条 · 禁止行为](条文补录002.lean#L1983) · [第 32 条 · 义务](行为规范005.lean#L217) · [第 33 条 · 县级以上职责](条文补录701.lean#L1613) · [第 34 条 · 义务](行为规范005.lean#L221) · [第 35 条 · 工作日数余量](条文补录002.lean#L2000) · [第 36 条 · 法律行政法规转致](条文补录1001.lean#L884) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L263) · [第 39 条 · 罚款区间](条文补录002.lean#L2014) · [第 40 条 · 分项释义同一对象核对](条文补录9201.lean#L101) · [第 41 条 · 何时开始施行](条文补录14202.lean#L1181) |
| [浙江省教育督导条例](原文/浙江省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 3 条 · 义务](行为规范005.lean#L228) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 5 条 · 义务](行为规范005.lean#L232) · [第 6 条 · 义务](行为规范005.lean#L236) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 9 条 · 义务](行为规范005.lean#L240) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L437) · [第 11 条 · 期限余量](数值规则.lean#L1180) · [第 12 条 · 义务](行为规范005.lean#L244) · [第 13 条 · 清单职权适用](条文补录2001.lean#L251) · [第 14 条 · 义务](行为规范005.lean#L248) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 16 条 · 义务](行为规范005.lean#L252) · [第 17 条 · 义务](行为规范005.lean#L256) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 19 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [20](浙江省教育督导条例.lean#L11) · [第 21 条 · 义务](行为规范005.lean#L260) · [第 22 条 · 周期办理](条文补录1201.lean#L1222) · [第 23 条 · 日数余量](条文补录002.lean#L2036) · [第 24 条 · 并列义务](条文补录402.lean#L561) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [第 27 条 · 法律行政法规转致](条文补录1001.lean#L897) · [28](浙江省教育督导条例.lean#L35) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 30 条 · 何时开始施行](条文补录002.lean#L2049) |
| [浙江省数字经济促进条例](原文/浙江省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 2 条 · 地域和事项](条文补录301.lean#L1889) · [第 3 条 · 原则适用核对](条文补录3801.lean#L306) · [第 4 条 · 义务](行为规范005.lean#L267) · [第 5 条 · 直接负责事项](条文补录801.lean#L776) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 7 条 · 义务](行为规范005.lean#L271) · [第 8 条 · 义务](行为规范005.lean#L275) · [第 9 条 · 县级以上职责](条文补录701.lean#L1626) · [第 10 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 11 条 · 义务](行为规范005.lean#L279) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 14 条 · 义务](行为规范005.lean#L283) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L442) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 18 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 19 条 · 所引规范类别与依据范围](条文补录31701.lean#L114) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 21 条 · 义务](行为规范005.lean#L287) · [第 22 条 · 义务](行为规范005.lean#L291) · [第 23 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 24 条 · 义务](行为规范005.lean#L295) · [第 25 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 27 条 · 义务](行为规范005.lean#L299) · [第 28 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 29 条 · 义务](行为规范005.lean#L303) · [第 30 条 · 义务](行为规范005.lean#L307) · [第 31 条 · 义务](行为规范005.lean#L311) · [第 32 条 · 会同办理](条文补录1201.lean#L1235) · [第 33 条 · 义务](行为规范005.lean#L315) · [第 34 条 · 义务](行为规范005.lean#L319) · [第 35 条 · 义务](行为规范005.lean#L323) · [第 36 条 · 县级以上职责](条文补录701.lean#L1639) · [37](浙江省数字经济促进条例.lean#L11) · [第 38 条 · 义务](行为规范005.lean#L327) · [第 39 条 · 县级以上职责](条文补录701.lean#L1652) · [第 40 条 · 县级以上职责](条文补录701.lean#L1665) · [第 41 条 · 义务](行为规范005.lean#L331) · [第 42 条 · 义务](行为规范005.lean#L335) · [第 43 条 · 义务](行为规范005.lean#L339) · [第 44 条 · 义务](行为规范005.lean#L343) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L1076) · [第 46 条 · 义务](行为规范005.lean#L347) · [第 47 条 · 县级以上职责](条文补录701.lean#L1678) · [第 48 条 · 义务](行为规范005.lean#L351) · [第 49 条 · 义务](行为规范005.lean#L355) · [第 50 条 · 许可条件与方式](条文补录2101.lean#L857) · [第 51 条 · 义务](行为规范005.lean#L359) · [第 52 条 · 主体许可行为](条文补录901.lean#L1624) · [第 53 条 · 义务](行为规范005.lean#L363) · [第 54 条 · 义务](行为规范005.lean#L367) · [第 55 条 · 义务](行为规范005.lean#L371) · [第 56 条 · 义务](行为规范005.lean#L375) · [第 57 条 · 条件义务](条文补录402.lean#L574) · [58](浙江省数字经济促进条例.lean#L37) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L910) · [第 60 条 · 罚款区间](数值规则.lean#L1201) · [第 61 条 · 列举行为择一核对](条文补录4201.lean#L291) · [第 62 条 · 何时开始施行](条文补录14202.lean#L1195) |
| [浙江省文物保护管理条例](原文/浙江省文物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d) | 64 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L233) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 同案履行及禁止核对](条文补录6001.lean#L430) · [第 4 条 · 直接负责事项](条文补录801.lean#L791) · [第 5 条 · 义务](行为规范005.lean#L382) · [第 6 条 · 义务](行为规范005.lean#L386) · [第 7 条 · 可选行为记录](条文补录9901.lean#L506) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L780) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L611) · [第 13 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L83) · [第 14 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L99) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L870) · [第 16 条 · 义务](行为规范005.lean#L390) · [第 17 条 · 日数余量](条文补录002.lean#L2062) · [第 18 条 · 条件义务](条文补录402.lean#L587) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L834) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L597) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L883) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [25](浙江省文物保护管理条例.lean#L11) · [第 26 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L626) · [第 28 条 · 义务](行为规范005.lean#L394) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 30 条 · 义务](行为规范005.lean#L398) · [第 31 条 · 义务](行为规范005.lean#L402) · [第 32 条 · 日数余量](条文补录002.lean#L2076) · [第 33 条 · 阶段义务](条文补录501.lean#L847) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L641) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L1248) · [第 36 条 · 义务](行为规范005.lean#L406) · [第 37 条 · 义务](行为规范005.lean#L410) · [第 38 条 · 列举情形之一](条文补录301.lean#L1906) · [第 39 条 · 条件下的两项义务](条文补录602.lean#L248) · [第 40 条 · 分句条件义务](条文补录602.lean#L261) · [第 41 条 · 全部条件](条文补录002.lean#L2098) · [第 42 条 · 期限余量](数值规则.lean#L1214) · [第 43 条 · 义务](行为规范005.lean#L414) · [第 44 条 · 并列原则分项复核](条文补录5901.lean#L326) · [45](浙江省文物保护管理条例.lean#L33) · [第 46 条 · 规定要求核对](条文补录1401.lean#L767) · [第 47 条 · 提前量](条文补录101.lean#L1739) · [第 48 条 · 义务](行为规范005.lean#L418) · [第 49 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 50 条 · 并列行为核对](条文补录2301.lean#L572) · [第 51 条 · 经准许或通过后的事项时序](条文补录11201.lean#L140) · [第 52 条 · 可选委托、授权及邀请](条文补录3101.lean#L782) · [第 53 条 · 并列行为核对](条文补录2301.lean#L586) · [第 54 条 · 如实提供](条文补录1201.lean#L1261) · [第 55 条 · 处罚转致核对](条文补录3301.lean#L180) · [第 56 条 · 罚款区间](条文补录002.lean#L2119) · [第 57 条 · 罚款区间](条文补录002.lean#L2132) · [第 58 条 · 责令事项核对](条文补录2601.lean#L152) · [第 59 条 · 责令事项核对](条文补录2601.lean#L166) · [第 60 条 · 同版引条前件](条文补录10201.lean#L66) · [第 61 条 · 履职行为行政处分核对](条文补录3401.lean#L222) · [第 62 条 · 任一情形](条文补录002.lean#L2145) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 64 条 · 何时开始施行](条文补录14202.lean#L1209) |
| [浙江省旅游条例](原文/浙江省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 地域和事项](条文补录301.lean#L1926) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 4 条 · 义务](行为规范005.lean#L425) · [第 5 条 · 直接负责事项](条文补录801.lean#L806) · [第 6 条 · 义务](行为规范005.lean#L429) · [第 7 条 · 义务](行为规范005.lean#L433) · [第 8 条 · 并列三项任务](条文补录1101.lean#L663) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 10 条 · 义务](行为规范005.lean#L437) · [第 11 条 · 义务](行为规范005.lean#L441) · [第 12 条 · 义务](行为规范005.lean#L445) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 14 条 · 支持事项](条文补录1501.lean#L1118) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L131) · [第 16 条 · 义务](行为规范005.lean#L449) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 18 条 · 义务](行为规范005.lean#L453) · [第 19 条 · 义务](行为规范005.lean#L457) · [第 20 条 · 义务](行为规范005.lean#L461) · [第 21 条 · 义务](行为规范005.lean#L465) · [第 22 条 · 义务](行为规范005.lean#L469) · [第 23 条 · 义务](行为规范005.lean#L473) · [第 24 条 · 义务](行为规范005.lean#L477) · [第 25 条 · 义务与禁止](条文补录602.lean#L274) · [第 26 条 · 条件义务](条文补录402.lean#L600) · [第 27 条 · 分句条件义务](条文补录602.lean#L287) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L300) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L506) · [30](浙江省旅游条例.lean#L11) · [第 31 条 · 分句条件义务](条文补录602.lean#L313) · [第 32 条 · 日数余量](条文补录002.lean#L2162) · [第 33 条 · 分句条件义务](条文补录602.lean#L326) · [34](浙江省旅游条例.lean#L27) · [第 35 条 · 并列四项任务](条文补录1101.lean#L676) · [第 36 条 · 义务](行为规范005.lean#L481) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 38 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 39 条 · 义务](行为规范005.lean#L485) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 41 条 · 并列两项任务](条文补录1101.lean#L689) · [第 42 条 · 分句条件义务](条文补录602.lean#L339) · [第 43 条 · 义务](行为规范005.lean#L489) · [第 44 条 · 列明手段与对应事项核对](条文补录9001.lean#L146) · [第 45 条 · 阶段义务](条文补录501.lean#L860) · [第 46 条 · 义务](行为规范005.lean#L493) · [第 47 条 · 义务](行为规范005.lean#L497) · [第 48 条 · 法律行政法规转致](条文补录1001.lean#L936) · [第 49 条 · 罚款区间](数值规则.lean#L1236) · [第 50 条 · 罚款区间](条文补录002.lean#L2181) · [第 51 条 · 何时开始施行](条文补录48102.lean#L28) |
| [浙江省无线电管理条例](原文/浙江省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 地域和事项](条文补录301.lean#L1942) · [第 3 条 · 义务](行为规范005.lean#L504) · [第 4 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L352) · [6](浙江省无线电管理条例.lean#L11) · [第 7 条 · 触发事实下的义务记录](条文补录12301.lean#L64) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L684) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L714) · [第 11 条 · 普遍禁止](条文补录701.lean#L1691) · [第 12 条 · 完整引文语境下的履行义务](条文补录17801.lean#L137) · [13](浙江省无线电管理条例.lean#L27) · [第 14 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 15 条 · 协助职责核对](条文补录2801.lean#L793) · [第 16 条 · 并列依据核对](条文补录2301.lean#L600) · [第 17 条 · 分句条件义务](条文补录602.lean#L352) · [第 18 条 · 支持职责核对](条文补录2801.lean#L806) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L445) · [第 20 条 · 法律行政法规转致](条文补录1001.lean#L949) · [第 21 条 · 罚款区间](条文补录002.lean#L2195) · [第 22 条 · 罚款区间](条文补录002.lean#L2208) · [第 23 条 · 罚款区间](数值规则.lean#L1249) · [第 24 条 · 罚款区间](条文补录002.lean#L2221) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L236) · [第 26 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 27 条 · 何时开始施行](条文补录14202.lean#L1223) |
| [浙江省曹娥江流域水环境保护条例](原文/浙江省曹娥江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 数量下限](条文补录101.lean#L1755) · [第 3 条 · 义务](行为规范005.lean#L511) · [第 4 条 · 逐年办理](条文补录1201.lean#L1274) · [第 5 条 · 义务](行为规范005.lean#L515) · [第 6 条 · 分项义务](条文补录302.lean#L14) · [第 7 条 · 分项义务](条文补录302.lean#L34) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 9 条 · 可选办理方式](条文补录3101.lean#L796) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L455) · [第 11 条 · 义务](行为规范005.lean#L519) · [第 12 条 · 义务](行为规范005.lean#L523) · [13](浙江省曹娥江流域水环境保护条例.lean#L11) · [第 14 条 · 明确事项核对](条文补录3001.lean#L285) · [第 15 条 · 条件义务](条文补录402.lean#L613) · [第 16 条 · 义务](行为规范005.lean#L527) · [第 17 条 · 义务](行为规范005.lean#L531) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 19 条 · 义务](行为规范005.lean#L535) · [第 20 条 · 分句条件义务](条文补录602.lean#L365) · [第 21 条 · 职责分工事项](条文补录801.lean#L821) · [第 22 条 · 任一情形](条文补录002.lean#L2234) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 24 条 · 条件义务](条文补录402.lean#L626) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L519) · [第 26 条 · 分句条件禁止](条文补录602.lean#L378) · [第 27 条 · 义务](行为规范005.lean#L539) · [第 28 条 · 加强工作](条文补录1701.lean#L519) · [第 29 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L75) · [第 30 条 · 县级以上职责](条文补录701.lean#L1704) · [31](浙江省曹娥江流域水环境保护条例.lean#L45) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L962) · [第 33 条 · 罚款区间](条文补录002.lean#L2251) · [第 34 条 · 罚款区间](条文补录002.lean#L2264) · [第 35 条 · 罚款区间](条文补录002.lean#L2277) · [第 36 条 · 罚款区间](数值规则.lean#L1262) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L250) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L221) · [第 39 条 · 何时开始施行](条文补录14202.lean#L1237) |
| [浙江省未成年人保护条例](原文/浙江省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a) | 71 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L300) · [第 2 条 · 未满周岁](条文补录101.lean#L1768) · [第 3 条 · 义务](行为规范005.lean#L546) · [第 4 条 · 分项义务](条文补录302.lean#L54) · [第 5 条 · 义务](行为规范005.lean#L550) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L506) · [第 7 条 · 逐年活动月份核对](条文补录11301.lean#L26) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L281) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L299) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [11](浙江省未成年人保护条例.lean#L11) · [第 12 条 · 阶段义务](条文补录501.lean#L873) · [第 13 条 · 义务](行为规范005.lean#L554) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 15 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 17 条 · 并列时效核对](条文补录2301.lean#L614) · [第 18 条 · 阶段义务](条文补录501.lean#L886) · [第 19 条 · 工作日数余量](条文补录002.lean#L2291) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 21 条 · 义务](行为规范005.lean#L558) · [第 22 条 · 义务](行为规范005.lean#L562) · [第 23 条 · 并列两项任务](条文补录1101.lean#L702) · [第 24 条 · 阶段义务](条文补录501.lean#L899) · [第 25 条 · 数量下限](条文补录101.lean#L1782) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L1132) · [第 27 条 · 义务](行为规范005.lean#L566) · [第 28 条 · 义务](行为规范005.lean#L570) · [第 29 条 · 及时办理](条文补录1201.lean#L1287) · [第 30 条 · 单类引用要求核对](条文补录14201.lean#L12) · [第 31 条 · 县级以上职责](条文补录701.lean#L1717) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L1092) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 35 条 · 并列禁止记录核对](条文补录10101.lean#L112) · [36](浙江省未成年人保护条例.lean#L32) · [第 37 条 · 批准或同意等前提](条文补录501.lean#L912) · [第 38 条 · 单独分句中的禁止行为](条文补录16401.lean#L317) · [第 39 条 · 分项义务](条文补录302.lean#L76) · [第 40 条 · 义务](行为规范005.lean#L574) · [第 41 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L556) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L1300) · [第 43 条 · 周期办理](条文补录1201.lean#L1313) · [第 44 条 · 同案履行及禁止核对](条文补录6001.lean#L460) · [第 45 条 · 义务](行为规范005.lean#L578) · [第 46 条 · 义务](行为规范005.lean#L582) · [第 47 条 · 义务](行为规范005.lean#L586) · [第 48 条 · 义务](行为规范005.lean#L590) · [第 49 条 · 组织活动](条文补录1701.lean#L532) · [第 50 条 · 向字限定与同案行为核对](条文补录8101.lean#L236) · [第 51 条 · 义务](行为规范005.lean#L594) · [第 52 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 53 条 · 条件下的两项义务](条文补录602.lean#L391) · [第 54 条 · 义务](行为规范005.lean#L598) · [第 55 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 56 条 · 适用语境与履行义务](条文补录13801.lean#L538) · [第 57 条 · 义务](行为规范005.lean#L602) · [第 58 条 · 条件义务](条文补录402.lean#L639) · [第 59 条 · 阶段义务](条文补录501.lean#L925) · [第 60 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L280) · [第 61 条 · 条件履责分支核对](条文补录3701.lean#L698) · [第 62 条 · 条件权利行使](条文补录901.lean#L1637) · [第 63 条 · 加强工作](条文补录1701.lean#L545) · [第 64 条 · 法律行政法规转致](条文补录1001.lean#L975) · [第 65 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 66 条 · 罚款区间](条文补录002.lean#L2306) · [第 67 条 · 处罚条件及认定核对](条文补录13701.lean#L389) · [第 68 条 · 罚款区间](条文补录002.lean#L2319) · [第 69 条 · 罚款区间](条文补录002.lean#L2332) · [第 70 条 · 罚款区间](数值规则.lean#L1275) · [第 71 条 · 何时开始施行](条文补录002.lean#L2346) |
| [浙江省机关运行保障工作条例](原文/浙江省机关运行保障工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 4 条 · 义务](行为规范005.lean#L609) · [第 5 条 · 直接负责事项](条文补录801.lean#L836) · [第 6 条 · 义务](行为规范005.lean#L613) · [第 7 条 · 义务](行为规范005.lean#L617) · [第 8 条 · 并列义务](条文补录402.lean#L652) · [第 9 条 · 义务](行为规范005.lean#L621) · [第 10 条 · 义务](行为规范005.lean#L625) · [第 11 条 · 县级以上职责](条文补录701.lean#L1730) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 13 条 · 义务](行为规范005.lean#L629) · [第 14 条 · 并列行为核对](条文补录2301.lean#L628) · [第 15 条 · 义务](行为规范005.lean#L633) · [第 16 条 · 义务](行为规范005.lean#L637) · [第 17 条 · 义务](行为规范005.lean#L641) · [第 18 条 · 义务](行为规范005.lean#L645) · [19](浙江省机关运行保障工作条例.lean#L11) · [第 20 条 · 义务](行为规范005.lean#L649) · [第 21 条 · 义务](行为规范005.lean#L653) · [第 22 条 · 义务](行为规范005.lean#L657) · [第 23 条 · 义务](行为规范005.lean#L661) · [第 24 条 · 义务](行为规范005.lean#L665) · [第 25 条 · 义务](行为规范005.lean#L669) · [第 26 条 · 可选行为记录](条文补录9901.lean#L525) · [第 27 条 · 义务](行为规范005.lean#L673) · [第 28 条 · 义务](行为规范005.lean#L677) · [第 29 条 · 义务](行为规范005.lean#L681) · [第 30 条 · 义务](行为规范005.lean#L685) · [第 31 条 · 义务](行为规范005.lean#L689) · [第 32 条 · 义务](行为规范005.lean#L693) · [第 33 条 · 义务](行为规范005.lean#L697) · [第 34 条 · 义务](行为规范005.lean#L701) · [第 35 条 · 义务](行为规范005.lean#L705) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [第 37 条 · 义务](行为规范005.lean#L709) · [第 38 条 · 并列两项任务](条文补录1101.lean#L715) · [第 39 条 · 义务](行为规范005.lean#L713) · [第 40 条 · 依规办理核对](条文补录3801.lean#L320) · [41](浙江省机关运行保障工作条例.lean#L32) · [第 42 条 · 任一情形](条文补录002.lean#L2359) · [第 43 条 · 何时开始施行](条文补录002.lean#L2379) |
| [浙江省机动车排气污染防治条例](原文/浙江省机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 3 条 · 层级履行核对](条文补录4701.lean#L43) · [第 4 条 · 义务](行为规范005.lean#L720) · [第 5 条 · 职责分工事项](条文补录801.lean#L851) · [第 6 条 · 加强工作](条文补录1701.lean#L558) · [第 7 条 · 条件义务](条文补录402.lean#L665) · [第 8 条 · 标准规范核对](条文补录1401.lean#L780) · [第 9 条 · 并列义务](条文补录402.lean#L678) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L896) · [第 11 条 · 义务](行为规范005.lean#L724) · [第 12 条 · 层级履行核对](条文补录4701.lean#L58) · [第 13 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L108) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L468) · [第 15 条 · 条件禁止](条文补录402.lean#L691) · [16](浙江省机动车排气污染防治条例.lean#L11) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 18 条 · 分项义务](条文补录302.lean#L95) · [19](浙江省机动车排气污染防治条例.lean#L31) · [第 20 条 · 条件义务](条文补录402.lean#L704) · [第 21 条 · 条件义务](条文补录402.lean#L717) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L909) · [第 23 条 · 加强工作](条文补录1701.lean#L571) · [第 24 条 · 义务](行为规范005.lean#L728) · [第 25 条 · 义务](行为规范005.lean#L732) · [第 26 条 · 条件禁止](条文补录402.lean#L730) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 28 条 · 义务](行为规范005.lean#L736) · [第 29 条 · 义务](行为规范005.lean#L740) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L988) · [第 31 条 · 罚款区间](条文补录002.lean#L2392) · [第 32 条 · 罚款区间](条文补录002.lean#L2406) · [第 33 条 · 罚款区间](数值规则.lean#L1288) · [第 34 条 · 倍数罚款](条文补录101.lean#L1795) · [第 35 条 · 任一情形](条文补录002.lean#L2420) · [第 36 条 · 本地法规内部条款定位及引用条件](条文补录32201.lean#L8) · [第 37 条 · 释义及其明列示例核对](条文补录9201.lean#L116) · [第 38 条 · 何时开始施行](条文补录14202.lean#L1251) |
| [浙江省村民委员会选举办法](原文/浙江省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 可选事项正反记录核对](条文补录9701.lean#L1112) · [第 3 条 · 数量上限](条文补录101.lean#L1809) · [第 4 条 · 所引规范类别与依据范围](条文补录31701.lean#L129) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L810) · [第 6 条 · 可选办理方式](条文补录3101.lean#L824) · [第 7 条 · 分项义务](条文补录302.lean#L117) · [第 8 条 · 及时办理](条文补录1201.lean#L1326) · [第 9 条 · 条件义务](条文补录402.lean#L743) · [第 10 条 · 分项义务](条文补录302.lean#L143) · [第 11 条 · 经准许或通过后的事项时序](条文补录11201.lean#L158) · [第 12 条 · 年满周岁](条文补录101.lean#L1822) · [13](浙江省村民委员会选举办法.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L1301) · [第 15 条 · 条件许可行为](条文补录901.lean#L1650) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 17 条 · 公示公开要求](条文补录2401.lean#L323) · [第 18 条 · 分句条件义务](条文补录602.lean#L404) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L480) · [第 20 条 · 义务](行为规范005.lean#L747) · [第 21 条 · 义务](行为规范005.lean#L751) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L922) · [第 23 条 · 数量上限](条文补录101.lean#L1834) · [第 24 条 · 参照事件与行动次序核对](条文补录8201.lean#L86) · [第 25 条 · 决定审批主体](条文补录2201.lean#L831) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L712) · [第 27 条 · 日数余量](条文补录002.lean#L2438) · [28](浙江省村民委员会选举办法.lean#L36) · [第 29 条 · 条件与行为同案核对](条文补录8201.lean#L101) · [第 30 条 · 条件义务](条文补录402.lean#L756) · [第 31 条 · 日数余量](条文补录002.lean#L2455) · [第 32 条 · 主体许可行为](条文补录901.lean#L1663) · [第 33 条 · 日数余量](条文补录002.lean#L2468) · [第 34 条 · 及时办理](条文补录1201.lean#L1339) · [第 35 条 · 日数余量](条文补录002.lean#L2482) · [第 36 条 · 过半数](条文补录101.lean#L1847) · [第 37 条 · 会议承办候选逐项核对](条文补录6601.lean#L122) · [第 38 条 · 列举情形之一](条文补录302.lean#L171) · [第 39 条 · 前件和对应事项之事实前提](条文补录19501.lean#L512) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L305) · [第 41 条 · 责令事项核对](条文补录2601.lean#L180) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L498) · [第 43 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L117) · [第 44 条 · 何时开始施行](条文补录14202.lean#L1265) |
| [浙江省村经济合作社组织条例](原文/浙江省村经济合作社组织条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L245) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 3 条 · 地域和事项](条文补录302.lean#L191) · [第 4 条 · 直接禁止行为](条文补录14816.lean#L13) · [第 5 条 · 规定要求核对](条文补录1401.lean#L793) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L475) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 8 条 · 义务](行为规范005.lean#L758) · [第 9 条 · 直接负责事项](条文补录801.lean#L866) · [第 10 条 · 全部条件](条文补录002.lean#L2496) · [第 11 条 · 比例下限](条文补录101.lean#L1862) · [第 12 条 · 分项义务](条文补录302.lean#L207) · [第 13 条 · 义务](行为规范005.lean#L762) · [第 14 条 · 法律法规转致](条文补录1001.lean#L1001) · [第 15 条 · 办理管理主体](条文补录2201.lean#L844) · [第 16 条 · 比例下限](条文补录101.lean#L1876) · [第 17 条 · 列举条件择一核对](条文补录4201.lean#L319) · [第 18 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [第 19 条 · 前一环节结束后的事项时序](条文补录11201.lean#L176) · [20](浙江省村经济合作社组织条例.lean#L11) · [第 21 条 · 逐项权利核对](条文补录4301.lean#L172) · [第 22 条 · 清单义务适用](条文补录2001.lean#L265) · [第 23 条 · 可选行为记录](条文补录9901.lean#L544) · [第 24 条 · 主体许可行为](条文补录901.lean#L1676) · [第 25 条 · 可选行为记录](条文补录9901.lean#L563) · [26](浙江省村经济合作社组织条例.lean#L40) · [第 27 条 · 清单职权适用](条文补录2001.lean#L279) · [第 28 条 · 清单职权适用](条文补录2001.lean#L293) · [第 29 条 · 主体权利行使](条文补录901.lean#L1689) · [第 30 条 · 阶段义务](条文补录501.lean#L938) · [第 31 条 · 同句分段核对权利与义务](条文补录13001.lean#L84) · [第 32 条 · 期限余量](数值规则.lean#L1315) · [第 33 条 · 机构身份与权利行使记录](条文补录13401.lean#L82) · [第 34 条 · 及时办理](条文补录1201.lean#L1352) · [第 35 条 · 并列行为核对](条文补录2301.lean#L642) · [第 36 条 · 可选行为及其限定核对](条文补录7601.lean#L620) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L636) · [第 38 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L298) · [第 39 条 · 分句条件义务](条文补录602.lean#L417) · [第 40 条 · 依法办理主体核对](条文补录14204.lean#L12) · [第 41 条 · 会同分工核对](条文补录4401.lean#L44) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 43 条 · 制定编制主体](条文补录2201.lean#L857) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L235) · [第 45 条 · 何时开始施行](条文补录14202.lean#L1279) |
| [浙江省松材线虫病防治条例](原文/浙江省松材线虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139) | 42 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L101) · [第 2 条 · 地域和事项](条文补录302.lean#L231) · [第 3 条 · 原则适用核对](条文补录3801.lean#L334) · [第 4 条 · 义务](行为规范005.lean#L769) · [5](浙江省松材线虫病防治条例.lean#L11) · [6](浙江省松材线虫病防治条例.lean#L27) · [第 7 条 · 义务](行为规范005.lean#L773) · [第 8 条 · 阶段义务](条文补录501.lean#L951) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L297) · [第 10 条 · 表彰适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 条件义务](条文补录402.lean#L769) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 13 条 · 报经批准等前提核验](条文补录29201.lean#L62) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 16 条 · 阶段义务](条文补录501.lean#L964) · [第 17 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L148) · [第 18 条 · 所引规范类别与依据范围](条文补录31701.lean#L144) · [第 19 条 · 松科植物所有人履责的首项要求](条文补录44302.lean#L7) · [第 20 条 · 数量上限](条文补录101.lean#L1890) · [第 21 条 · 义务](行为规范005.lean#L777) · [第 22 条 · 条件义务](条文补录402.lean#L782) · [第 23 条 · 明示办理主体与职责范围](条文补录27201.lean#L51) · [第 24 条 · 义务](行为规范005.lean#L781) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 26 条 · 明列事项的承办核对](条文补录10601.lean#L233) · [第 27 条 · 义务](行为规范005.lean#L785) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L623) · [第 29 条 · 义务](行为规范005.lean#L789) · [第 30 条 · 所引规范类别与依据范围](条文补录31701.lean#L159) · [第 31 条 · 罚款区间](条文补录002.lean#L2514) · [第 32 条 · 罚款区间](条文补录002.lean#L2528) · [第 33 条 · 罚款区间](数值规则.lean#L1331) · [第 34 条 · 罚款区间](条文补录002.lean#L2541) · [第 35 条 · 罚款区间](条文补录002.lean#L2556) · [第 36 条 · 罚款区间](条文补录002.lean#L2569) · [第 37 条 · 罚款区间](条文补录003.lean#L14) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 39 条 · 责任承担和处理环节的核对](条文补录32301.lean#L8) · [第 40 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 42 条 · 何时开始施行](条文补录14202.lean#L1293) |
| [浙江省标准化条例](原文/浙江省标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L208) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 4 条 · 义务](行为规范005.lean#L796) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L935) · [第 6 条 · 分项义务](条文补录302.lean#L247) · [第 7 条 · 分项义务](条文补录302.lean#L269) · [第 8 条 · 义务](行为规范005.lean#L800) · [第 9 条 · 义务](行为规范005.lean#L804) · [第 10 条 · 周期办理](条文补录1201.lean#L1365) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 12 条 · 主体许可行为](条文补录901.lean#L1702) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 14 条 · 数量下限](条文补录101.lean#L1901) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 16 条 · 数量下限](条文补录101.lean#L1913) · [第 17 条 · 分句条件义务](条文补录602.lean#L430) · [第 18 条 · 数量上限](条文补录101.lean#L1925) · [第 19 条 · 期限余量](数值规则.lean#L1344) · [第 20 条 · 并列原则核对](条文补录1401.lean#L806) · [第 21 条 · 义务](行为规范005.lean#L808) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 23 条 · 义务](行为规范005.lean#L812) · [第 24 条 · 当时授权分支核对](条文补录3701.lean#L740) · [第 25 条 · 社会公开](条文补录1201.lean#L1378) · [第 26 条 · 日数余量](条文补录003.lean#L27) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 28 条 · 条件义务](条文补录402.lean#L795) · [第 29 条 · 分句条件义务](条文补录602.lean#L443) · [第 30 条 · 任一情形](条文补录003.lean#L41) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L740) · [第 32 条 · 数量上限](条文补录101.lean#L1937) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L333) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 35 条 · 制度建设动作核对](条文补录7201.lean#L206) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 37 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L101) · [第 38 条 · 支持事项](条文补录1501.lean#L1174) · [第 39 条 · 义务](行为规范005.lean#L816) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L1385) · [41](浙江省标准化条例.lean#L11) · [第 42 条 · 义务](行为规范005.lean#L820) · [第 43 条 · 义务](行为规范005.lean#L824) · [第 44 条 · 义务](行为规范005.lean#L828) · [第 45 条 · 组织开展职责核对](条文补录2801.lean#L819) · [第 46 条 · 义务](行为规范005.lean#L832) · [第 47 条 · 义务](行为规范005.lean#L836) · [第 48 条 · 义务](行为规范005.lean#L840) · [第 49 条 · 按项核对办理要求](条文补录9301.lean#L471) · [第 50 条 · 所据情况和办理记录](条文补录10901.lean#L369) · [第 51 条 · 特定人义务与承担记录](条文补录21401.lean#L94) · [第 52 条 · 制度建设动作核对](条文补录7201.lean#L221) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L1040) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L347) · [第 56 条 · 同版引款前件](条文补录10201.lean#L84) · [第 57 条 · 罚款区间](条文补录003.lean#L57) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L264) · [59](浙江省标准化条例.lean#L26) · [第 60 条 · 何时开始施行](条文补录14202.lean#L1307) |
| [浙江省档案条例](原文/浙江省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 地域和事项](条文补录302.lean#L292) · [第 3 条 · 各级职责](条文补录701.lean#L1743) · [第 4 条 · 义务](行为规范001.lean#L799) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1399) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L636) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 8 条 · 分工和明示地域核对](条文补录6801.lean#L115) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L1756) · [第 10 条 · 义务](行为规范001.lean#L803) · [11](浙江省档案条例.lean#L11) · [第 12 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L832) · [第 14 条 · 义务](行为规范001.lean#L807) · [第 15 条 · 义务](行为规范001.lean#L811) · [16](浙江省档案条例.lean#L27) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 18 条 · 分句条件义务](条文补录602.lean#L456) · [第 19 条 · 阶段义务](条文补录501.lean#L977) · [第 20 条 · 会同办理](条文补录1201.lean#L1391) · [第 21 条 · 义务](行为规范001.lean#L815) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L649) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L490) · [第 25 条 · 义务](行为规范001.lean#L819) · [第 26 条 · 县级以上职责](条文补录701.lean#L1769) · [第 27 条 · 分句条件义务](条文补录602.lean#L469) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1202) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L505) · [第 30 条 · 明确事项核对](条文补录3001.lean#L298) · [第 31 条 · 并列行为核对](条文补录2301.lean#L656) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1413) · [第 33 条 · 义务](行为规范001.lean#L823) · [第 34 条 · 义务](行为规范001.lean#L827) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L1216) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 40 条 · 义务](行为规范001.lean#L831) · [第 41 条 · 周期办理](条文补录1201.lean#L1404) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 43 条 · 及时办理](条文补录1201.lean#L1417) · [第 44 条 · 义务](行为规范001.lean#L835) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L1053) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L361) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L278) · [第 48 条 · 何时开始施行](条文补录14202.lean#L1321) |
| [浙江省检验机构管理条例](原文/浙江省检验机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704) | 56 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L1066) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L156) · [第 4 条 · 并列原则核对](条文补录1401.lean#L819) · [第 5 条 · 整句前提与禁止行为](条文补录27101.lean#L28) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L1523) · [9](浙江省检验机构管理条例.lean#L11) · [第 10 条 · 工作日数余量](条文补录003.lean#L70) · [第 11 条 · 登记备案要求](条文补录2401.lean#L336) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L754) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L530) · [第 14 条 · 条件义务](条文补录402.lean#L808) · [第 15 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L84) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 19 条 · 义务与禁止](条文补录602.lean#L482) · [第 20 条 · 义务与禁止](条文补录602.lean#L495) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L548) · [23](浙江省检验机构管理条例.lean#L39) · [第 24 条 · 义务](行为规范005.lean#L847) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L768) · [第 26 条 · 批准或同意等前提](条文补录501.lean#L990) · [第 27 条 · 义务](行为规范005.lean#L851) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 29 条 · 批准或同意等前提](条文补录501.lean#L1003) · [第 30 条 · 两项禁止](条文补录602.lean#L508) · [第 31 条 · 义务](行为规范005.lean#L855) · [第 32 条 · 期限余量](数值规则.lean#L1357) · [第 33 条 · 原则适用核对](条文补录3801.lean#L348) · [第 34 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 35 条 · 分句条件义务](条文补录602.lean#L521) · [第 36 条 · 数量下限](条文补录101.lean#L1954) · [第 37 条 · 标准规范核对](条文补录1401.lean#L832) · [第 38 条 · 日数余量](条文补录003.lean#L85) · [第 39 条 · 两项禁止](条文补录602.lean#L534) · [第 40 条 · 同案履行及禁止核对](条文补录6001.lean#L520) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L662) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L547) · [第 43 条 · 可选行为及其限定核对](条文补录7601.lean#L684) · [第 44 条 · 阶段禁止](条文补录501.lean#L1016) · [第 45 条 · 义务](行为规范005.lean#L859) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L1079) · [第 47 条 · 罚款区间](条文补录003.lean#L99) · [第 48 条 · 罚款上限](条文补录101.lean#L1967) · [第 49 条 · 罚款区间](条文补录003.lean#L116) · [第 50 条 · 责令事项核对](条文补录2601.lean#L194) · [第 51 条 · 罚款区间](条文补录003.lean#L132) · [第 52 条 · 任一情形](条文补录003.lean#L151) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 54 条 · 任一情形](条文补录003.lean#L167) · [第 55 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 56 条 · 何时开始施行](条文补录14401.lean#L28) |
| [浙江省森林消防条例](原文/浙江省森林消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L1092) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L69) · [第 4 条 · 制度实行的事项与前提](条文补录25201.lean#L12) · [第 5 条 · 义务](行为规范005.lean#L866) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L1559) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L487) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1577) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 12 条 · 各级职责](条文补录701.lean#L1782) · [第 13 条 · 各级职责](条文补录701.lean#L1795) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L1595) · [第 15 条 · 可选办理方式](条文补录3101.lean#L838) · [第 16 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 17 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 18 条 · 及时办理](条文补录1201.lean#L1430) · [第 19 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 20 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L139) · [第 21 条 · 并列时效核对](条文补录2301.lean#L670) · [第 22 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 24 条 · 普遍义务](条文补录701.lean#L1808) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L675) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L335) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L535) · [第 28 条 · 分句条件义务](条文补录602.lean#L560) · [29](浙江省森林消防条例.lean#L11) · [第 30 条 · 办理管理主体](条文补录2201.lean#L870) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 32 条 · 分句条件义务](条文补录602.lean#L573) · [第 33 条 · 义务](行为规范005.lean#L870) · [第 34 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 35 条 · 森林消防车辆通行费免收](条文补录40202.lean#L7) · [第 36 条 · 义务](行为规范005.lean#L874) · [第 37 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L948) · [第 39 条 · 及时办理](条文补录1201.lean#L1443) · [第 40 条 · 日数余量](条文补录003.lean#L187) · [第 41 条 · 依规办理核对](条文补录3801.lean#L362) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L688) · [第 43 条 · 任一情形](条文补录003.lean#L200) · [第 44 条 · 任一情形](条文补录003.lean#L220) · [第 45 条 · 罚款区间](数值规则.lean#L1371) · [第 46 条 · 罚款区间](条文补录003.lean#L236) · [第 47 条 · 罚款区间](条文补录003.lean#L251) · [48](浙江省森林消防条例.lean#L27) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 50 条 · 何时开始施行](条文补录14401.lean#L42) |
| [浙江省森林管理条例](原文/浙江省森林管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1106) · [第 2 条 · 明示的遵守事项与依据](条文补录25501.lean#L25) · [第 3 条 · 各级职责](条文补录701.lean#L1821) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L130) · [第 5 条 · 制定编制主体](条文补录2201.lean#L883) · [第 6 条 · 义务](行为规范005.lean#L881) · [第 7 条 · 各级职责](条文补录702.lean#L14) · [第 8 条 · 义务](行为规范005.lean#L885) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L236) · [第 10 条 · 义务](行为规范005.lean#L889) · [第 11 条 · 并列义务](条文补录402.lean#L821) · [第 12 条 · 义务](行为规范005.lean#L893) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 14 条 · 两项禁止](条文补录602.lean#L586) · [第 15 条 · 义务限定核对·原则要求](条文补录10001.lean#L285) · [16](浙江省森林管理条例.lean#L11) · [第 17 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L174) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L250) · [第 20 条 · 条件义务](条文补录402.lean#L834) · [第 21 条 · 义务](行为规范005.lean#L897) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 25 条 · 义务](行为规范005.lean#L901) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 27 条 · 义务](行为规范005.lean#L905) · [第 28 条 · 明示主体的整句选择办理](条文补录14901.lean#L164) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L516) · [第 30 条 · 另有规定例外核对](条文补录8001.lean#L176) · [31](浙江省森林管理条例.lean#L26) · [第 32 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L124) · [第 33 条 · 任一情形](条文补录003.lean#L264) · [第 34 条 · 义务](行为规范005.lean#L909) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 36 条 · 条件义务](条文补录402.lean#L847) · [第 37 条 · 期限余量](数值规则.lean#L1384) · [第 38 条 · 任一情形](条文补录003.lean#L281) · [第 39 条 · 主体许可行为](条文补录901.lean#L1715) · [第 40 条 · 数量上限](条文补录101.lean#L1978) · [第 41 条 · 林木林地国家所有的例外](条文补录37202.lean#L6) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L566) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L534) · [第 44 条 · 任一情形](条文补录003.lean#L299) · [第 45 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L120) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L782) · [第 47 条 · 前件和对应事项之事前办理](条文补录19501.lean#L584) · [第 48 条 · 分句条件义务](条文补录602.lean#L599) · [第 49 条 · 参照事件与行动次序核对](条文补录8201.lean#L116) · [第 50 条 · 义务](行为规范005.lean#L913) · [第 51 条 · 任一情形](条文补录003.lean#L316) · [第 52 条 · 列举情形之一](条文补录302.lean#L309) · [第 53 条 · 任一情形](条文补录003.lean#L331) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 55 条 · 任一情形](条文补录003.lean#L350) · [第 56 条 · 前件和对应事项之事实前提](条文补录19501.lean#L602) · [第 57 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L209) · [第 58 条 · 处分对象及认定核对](条文补录13701.lean#L407) · [第 59 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L227) · [第 60 条 · 处分对象及认定核对](条文补录13701.lean#L425) · [第 61 条 · 追责前提及认定核对](条文补录13701.lean#L443) · [第 62 条 · 范围含有明示项目](条文补录21201.lean#L78) · [第 63 条 · 何时开始施行](条文补录14202.lean#L1335) |
| [浙江省残疾人保障条例](原文/浙江省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L263) · [第 2 条 · 义务](行为规范005.lean#L920) · [第 3 条 · 直接负责事项](条文补录801.lean#L881) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 5 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L251) · [第 7 条 · 加强工作](条文补录1701.lean#L584) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L552) · [第 9 条 · 同句分段核对义务与义务](条文补录13001.lean#L102) · [第 10 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L157) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 13 条 · 义务](行为规范005.lean#L924) · [第 14 条 · 义务](行为规范005.lean#L928) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L570) · [第 16 条 · 办理管理主体](条文补录2201.lean#L896) · [17](浙江省残疾人保障条例.lean#L11) · [第 18 条 · 义务](行为规范005.lean#L932) · [第 19 条 · 义务](行为规范005.lean#L936) · [第 20 条 · 分句条件义务](条文补录602.lean#L612) · [第 21 条 · 分句条件禁止](条文补录602.lean#L625) · [第 22 条 · 义务](行为规范005.lean#L940) · [第 23 条 · 各级职责](条文补录702.lean#L27) · [第 24 条 · 各级职责](条文补录702.lean#L40) · [第 25 条 · 明示途径核对](条文补录2701.lean#L558) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L130) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L796) · [第 29 条 · 各级职责](条文补录702.lean#L53) · [第 30 条 · 义务](行为规范005.lean#L944) · [第 31 条 · 义务](行为规范005.lean#L948) · [32](浙江省残疾人保障条例.lean#L40) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L1105) · [第 34 条 · 责令事项核对](条文补录2601.lean#L208) · [第 35 条 · 分句条件义务](条文补录602.lean#L638) · [第 36 条 · 罚款区间](数值规则.lean#L1398) · [第 37 条 · 何时开始施行](条文补录14202.lean#L1349) |
| [浙江省殡葬管理条例](原文/浙江省殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 地域和事项](条文补录302.lean#L327) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 4 条 · 义务](行为规范005.lean#L955) · [第 5 条 · 义务](行为规范005.lean#L959) · [第 6 条 · 义务](行为规范005.lean#L963) · [第 7 条 · 分工和明示地域核对](条文补录6801.lean#L145) · [第 8 条 · 职责分工事项](条文补录801.lean#L896) · [第 9 条 · 义务](行为规范005.lean#L967) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [11](浙江省殡葬管理条例.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L1728) · [第 13 条 · 条件义务](条文补录402.lean#L860) · [第 14 条 · 及时办理](条文补录1201.lean#L1456) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1649) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1667) · [第 17 条 · 分句条件义务](条文补录602.lean#L651) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L656) · [第 19 条 · 义务](行为规范005.lean#L971) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L671) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 22 条 · 办理程度核对](条文补录2501.lean#L481) · [第 23 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L588) · [25](浙江省殡葬管理条例.lean#L32) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 27 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 30 条 · 条件义务](条文补录402.lean#L873) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L664) · [第 34 条 · 义务](行为规范005.lean#L975) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 37 条 · 罚款区间](数值规则.lean#L1411) · [第 38 条 · 罚款上限](条文补录101.lean#L1990) · [第 39 条 · 倍数罚款](条文补录101.lean#L2001) · [第 40 条 · 倍数罚款](条文补录101.lean#L2015) · [第 41 条 · 倍数罚款](条文补录101.lean#L2029) · [第 42 条 · 倍数罚款](条文补录101.lean#L2043) · [第 43 条 · 倍数罚款](条文补录101.lean#L2057) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1157) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 50 条 · 明列依据与办理记录核对](条文补录7401.lean#L686) · [第 51 条 · 何时开始施行](条文补录14202.lean#L1363) |
| [浙江省民生实事项目人大代表票决制规定](原文/浙江省民生实事项目人大代表票决制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 地域和事项](条文补录302.lean#L343) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L606) · [第 5 条 · 衔接关系核对](条文补录2701.lean#L571) · [第 6 条 · 分句条件义务](条文补录602.lean#L677) · [第 7 条 · 义务](行为规范001.lean#L842) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L845) · [第 9 条 · 数量下限](条文补录101.lean#L2071) · [第 10 条 · 办理程度核对](条文补录2501.lean#L494) · [第 11 条 · 组织职责核对](条文补录2801.lean#L858) · [第 12 条 · 并列义务](条文补录402.lean#L886) · [13](浙江省民生实事项目人大代表票决制规定.lean#L11) · [14](浙江省民生实事项目人大代表票决制规定.lean#L29) · [第 15 条 · 可选行为记录](条文补录9901.lean#L582) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 17 条 · 过半数](条文补录101.lean#L2084) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 19 条 · 制定文件](条文补录1601.lean#L792) · [第 20 条 · 及时办理](条文补录1201.lean#L1469) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L805) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L810) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L818) · [第 24 条 · 分句条件义务](条文补录602.lean#L690) · [第 25 条 · 主体许可行为](条文补录901.lean#L1741) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L249) · [第 27 条 · 何时开始施行](条文补录14202.lean#L1377) |
| [浙江省民用航空条例](原文/浙江省民用航空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L318) · [第 2 条 · 地域和事项](条文补录302.lean#L360) · [第 3 条 · 义务](行为规范001.lean#L849) · [第 4 条 · 指定主体实际经办的核对](条文补录14808.lean#L10) · [第 5 条 · 加强工作](条文补录1701.lean#L597) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 7 条 · 义务](行为规范001.lean#L853) · [第 8 条 · 义务](行为规范001.lean#L857) · [第 9 条 · 组织实施主体](条文补录2201.lean#L909) · [第 10 条 · 义务](行为规范001.lean#L861) · [第 11 条 · 并列三项任务](条文补录1101.lean#L728) · [第 12 条 · 义务](行为规范001.lean#L865) · [第 13 条 · 及时办理](条文补录1201.lean#L1482) · [第 14 条 · 及时办理](条文补录1201.lean#L1495) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L1508) · [16](浙江省民用航空条例.lean#L11) · [17](浙江省民用航空条例.lean#L36) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L597) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 20 条 · 阶段义务](条文补录501.lean#L1029) · [第 21 条 · 组织实施主体](条文补录2201.lean#L922) · [第 22 条 · 书面方式](条文补录1201.lean#L1521) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 24 条 · 条件下的两项义务](条文补录602.lean#L703) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 26 条 · 条件义务](条文补录402.lean#L899) · [第 27 条 · 义务](行为规范001.lean#L869) · [第 28 条 · 义务](行为规范001.lean#L873) · [第 29 条 · 并列两项任务](条文补录1101.lean#L741) · [第 30 条 · 并列三项任务](条文补录1101.lean#L754) · [第 31 条 · 并列三项任务](条文补录1101.lean#L767) · [第 32 条 · 并列两项任务](条文补录1101.lean#L780) · [第 33 条 · 并列三项任务](条文补录1101.lean#L793) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L727) · [第 35 条 · 层级履行核对](条文补录4701.lean#L73) · [第 36 条 · 结合特定情况办理](条文补录1801.lean#L740) · [第 37 条 · 并列两项任务](条文补录1101.lean#L806) · [第 38 条 · 政策表述与资格](条文补录1901.lean#L1441) · [第 39 条 · 义务](行为规范001.lean#L877) · [第 40 条 · 义务](行为规范001.lean#L881) · [第 41 条 · 义务](行为规范001.lean#L885) · [第 42 条 · 义务](行为规范001.lean#L889) · [第 43 条 · 何时开始施行](条文补录14202.lean#L1391) |
| [浙江省民营企业发展促进条例](原文/浙江省民营企业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1151) · [2](浙江省民营企业发展促进条例.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1132) · [第 4 条 · 义务](行为规范005.lean#L982) · [第 5 条 · 层级职责核对](条文补录4701.lean#L88) · [第 6 条 · 义务](行为规范005.lean#L986) · [第 7 条 · 转引依据与办理记录](条文补录13501.lean#L138) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L507) · [第 9 条 · 义务](行为规范005.lean#L990) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L701) · [第 11 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L354) · [12](浙江省民营企业发展促进条例.lean#L30) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 14 条 · 列举禁令的行为命中](条文补录12801.lean#L97) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 16 条 · 义务](行为规范005.lean#L994) · [第 17 条 · 分项义务](条文补录302.lean#L376) · [第 18 条 · 主体许可行为](条文补录901.lean#L1754) · [第 19 条 · 并列三项任务](条文补录1101.lean#L819) · [第 20 条 · 义务](行为规范005.lean#L998) · [第 21 条 · 义务](行为规范005.lean#L1002) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L1152) · [第 23 条 · 期限余量](数值规则.lean#L1424) · [第 24 条 · 条件义务](条文补录402.lean#L912) · [第 25 条 · 义务](行为规范005.lean#L1006) · [第 26 条 · 义务](行为规范005.lean#L1010) · [第 27 条 · 义务](行为规范005.lean#L1014) · [第 28 条 · 县级以上职责](条文补录702.lean#L66) · [第 29 条 · 日数余量](条文补录003.lean#L367) · [第 30 条 · 分项禁止](条文补录302.lean#L396) · [第 31 条 · 义务](行为规范005.lean#L1018) · [第 32 条 · 禁止行为逐份记录核对](条文补录9101.lean#L480) · [第 33 条 · 分句条件义务](条文补录602.lean#L716) · [第 34 条 · 另有规定例外核对](条文补录8001.lean#L191) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L871) · [第 36 条 · 两项禁止](条文补录602.lean#L729) · [第 37 条 · 及时办理](条文补录1201.lean#L1534) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L884) · [第 39 条 · 数量上限](条文补录101.lean#L2097) · [第 40 条 · 周期办理](条文补录1201.lean#L1547) · [第 41 条 · 义务](行为规范005.lean#L1022) · [第 42 条 · 条件义务](条文补录402.lean#L925) · [第 43 条 · 义务](行为规范005.lean#L1026) · [第 44 条 · 法律法规转致](条文补录1001.lean#L1170) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 46 条 · 完整前件与指定办理分支](条文补录13201.lean#L283) · [第 47 条 · 完整前件与指定办理分支](条文补录13201.lean#L300) · [第 48 条 · 罚款区间](条文补录003.lean#L380) · [第 49 条 · 另有规定例外核对](条文补录8001.lean#L206) · [第 50 条 · 何时开始施行](条文补录003.lean#L393) |
| [浙江省气象条例](原文/浙江省气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f) | 46 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L555) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1685) · [第 4 条 · 义务](行为规范005.lean#L1033) · [第 5 条 · 县级以上职责](条文补录702.lean#L79) · [第 6 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L373) · [第 7 条 · 并列主体的禁止行为](条文补录13101.lean#L11) · [第 8 条 · 义务](行为规范005.lean#L1037) · [第 9 条 · 义务](行为规范005.lean#L1041) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 11 条 · 义务](行为规范005.lean#L1045) · [第 12 条 · 分句条件义务](条文补录602.lean#L742) · [第 13 条 · 并列两项任务](条文补录1101.lean#L832) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L824) · [第 15 条 · 并列行为核对](条文补录2301.lean#L684) · [第 16 条 · 义务](行为规范005.lean#L1049) · [第 17 条 · 义务](行为规范005.lean#L1053) · [第 18 条 · 并列行为核对](条文补录2301.lean#L698) · [第 19 条 · 分句条件义务](条文补录602.lean#L755) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1703) · [第 21 条 · 义务](行为规范005.lean#L1057) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L838) · [第 23 条 · 标准规范核对](条文补录1401.lean#L845) · [第 24 条 · 条件义务](条文补录402.lean#L938) · [第 25 条 · 义务](行为规范005.lean#L1061) · [26](浙江省气象条例.lean#L11) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L1560) · [第 28 条 · 明示途径核对](条文补录2701.lean#L610) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 30 条 · 组织活动](条文补录1701.lean#L610) · [第 31 条 · 首项核对明列禁止](条文补录17501.lean#L180) · [32](浙江省气象条例.lean#L30) · [第 33 条 · 义务](行为规范005.lean#L1065) · [第 34 条 · 分工和事项分别核对](条文补录6801.lean#L160) · [第 35 条 · 义务](行为规范005.lean#L1069) · [第 36 条 · 并列原则核对](条文补录1401.lean#L858) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1721) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1183) · [第 40 条 · 责令事项核对](条文补录2601.lean#L222) · [第 41 条 · 罚款区间](数值规则.lean#L1437) · [第 42 条 · 罚款区间](条文补录003.lean#L406) · [第 43 条 · 罚款区间](条文补录003.lean#L419) · [第 44 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L263) · [第 45 条 · 任一情形](条文补录003.lean#L432) · [第 46 条 · 何时开始施行](条文补录14202.lean#L1405) |
| [浙江省气象灾害防御条例](原文/浙江省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9) | 35 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 3 条 · 义务](行为规范005.lean#L1076) · [第 4 条 · 村居委员会职责](条文补录702.lean#L92) · [第 5 条 · 义务](行为规范005.lean#L1080) · [第 6 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 7 条 · 各级职责](条文补录702.lean#L105) · [第 8 条 · 并列义务](条文补录402.lean#L951) · [第 9 条 · 义务](行为规范005.lean#L1084) · [10](浙江省气象灾害防御条例.lean#L11) · [第 11 条 · 加强工作](条文补录1701.lean#L623) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 13 条 · 经准许或通过后的事项时序](条文补录11201.lean#L194) · [第 14 条 · 义务](行为规范005.lean#L1088) · [第 15 条 · 为字限定与同案行为核对](条文补录8101.lean#L251) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L852) · [第 17 条 · 义务](行为规范005.lean#L1092) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L831) · [第 19 条 · 两项禁止](条文补录602.lean#L768) · [第 20 条 · 义务](行为规范005.lean#L1096) · [第 21 条 · 义务](行为规范005.lean#L1100) · [22](浙江省气象灾害防御条例.lean#L32) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 25 条 · 各级职责](条文补录702.lean#L118) · [第 26 条 · 条件许可行为](条文补录901.lean#L1767) · [第 27 条 · 立即办理](条文补录1201.lean#L1573) · [第 28 条 · 条件下的两项义务](条文补录602.lean#L781) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 30 条 · 各级职责](条文补录702.lean#L131) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L1196) · [第 32 条 · 罚款区间](数值规则.lean#L1450) · [第 33 条 · 罚款区间](条文补录003.lean#L452) · [第 34 条 · 罚款区间](条文补录003.lean#L465) · [第 35 条 · 何时开始施行](条文补录14202.lean#L1419) |
| [浙江省水上交通安全管理条例](原文/浙江省水上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1166) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 4 条 · 义务](行为规范005.lean#L1107) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L716) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L897) · [第 8 条 · 清单义务适用](条文补录2001.lean#L307) · [第 9 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L573) · [第 10 条 · 清单义务适用](条文补录2001.lean#L321) · [第 11 条 · 分项义务](条文补录302.lean#L415) · [第 12 条 · 并列行为核对](条文补录2301.lean#L712) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 14 条 · 县级以上职责](条文补录702.lean#L144) · [第 15 条 · 分项义务](条文补录302.lean#L434) · [16](浙江省水上交通安全管理条例.lean#L11) · [第 17 条 · 日数余量](条文补录003.lean#L478) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 19 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 21 条 · 鼓励事项](条文补录1501.lean#L1286) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L1172) · [第 24 条 · 及时办理](条文补录1201.lean#L1586) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L1192) · [第 26 条 · 条件义务](条文补录402.lean#L964) · [第 27 条 · 并列义务](条文补录402.lean#L977) · [第 28 条 · 义务](行为规范005.lean#L1111) · [第 29 条 · 分句条件义务](条文补录602.lean#L794) · [30](浙江省水上交通安全管理条例.lean#L27) · [第 31 条 · 义务](行为规范005.lean#L1115) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L731) · [第 33 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L1793) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 36 条 · 义务](行为规范005.lean#L1119) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L753) · [第 38 条 · 义务](行为规范005.lean#L1123) · [第 39 条 · 立即办理](条文补录1201.lean#L1599) · [第 40 条 · 分句条件禁止](条文补录602.lean#L807) · [第 41 条 · 列举情形之一](条文补录302.lean#L455) · [第 42 条 · 县级以上职责](条文补录702.lean#L157) · [第 43 条 · 许可条件与方式](条文补录2101.lean#L961) · [第 44 条 · 义务](行为规范005.lean#L1127) · [第 45 条 · 普遍禁止](条文补录702.lean#L170) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L766) · [第 47 条 · 日数余量](条文补录003.lean#L499) · [第 48 条 · 法律行政法规转致](条文补录1001.lean#L1209) · [第 49 条 · 罚款区间](条文补录003.lean#L514) · [第 50 条 · 罚款区间](条文补录003.lean#L529) · [第 51 条 · 罚款区间](条文补录003.lean#L542) · [第 52 条 · 罚款区间](条文补录003.lean#L555) · [第 53 条 · 罚款区间](条文补录003.lean#L568) · [第 54 条 · 责令事项及前提核对](条文补录13701.lean#L461) · [第 55 条 · 罚款区间](数值规则.lean#L1463) · [第 56 条 · 罚款区间](条文补录003.lean#L582) · [第 57 条 · 罚款区间](条文补录003.lean#L595) · [第 58 条 · 任一情形](条文补录003.lean#L608) · [第 59 条 · 按明文援引核对办理](条文补录9401.lean#L525) · [第 60 条 · 报请批准或通过与结果记录](条文补录11601.lean#L47) · [第 61 条 · 何时开始施行](条文补录14202.lean#L1433) |
| [浙江省水利工程安全管理条例](原文/浙江省水利工程安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18) | 54 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 地域和事项](条文补录302.lean#L476) · [第 3 条 · 义务](行为规范006.lean#L12) · [第 4 条 · 县级以上职责](条文补录702.lean#L183) · [第 5 条 · 县级以上职责](条文补录702.lean#L196) · [第 6 条 · 并列行为核对](条文补录2301.lean#L726) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1612) · [第 8 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L385) · [第 9 条 · 规划方案核对](条文补录1401.lean#L871) · [第 10 条 · 义务](行为规范006.lean#L16) · [第 11 条 · 义务](行为规范006.lean#L20) · [第 12 条 · 义务](行为规范006.lean#L24) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 14 条 · 禁止](行为规范006.lean#L28) · [第 15 条 · 阶段义务](条文补录501.lean#L1042) · [第 16 条 · 日数余量](条文补录003.lean#L626) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L974) · [第 18 条 · 义务](行为规范006.lean#L32) · [第 19 条 · 可选办理方式](条文补录3101.lean#L852) · [第 20 条 · 义务](行为规范006.lean#L36) · [第 21 条 · 办理管理主体](条文补录2201.lean#L935) · [第 22 条 · 阶段义务](条文补录501.lean#L1055) · [第 23 条 · 分句条件义务](条文补录602.lean#L820) · [第 24 条 · 条件义务](条文补录402.lean#L990) · [第 25 条 · 可选行为记录](条文补录9901.lean#L601) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L11) · [第 27 条 · 数量下限](条文补录101.lean#L2116) · [第 28 条 · 报请批准或通过与结果记录](条文补录11601.lean#L64) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L29) · [第 30 条 · 义务和禁令分句分别核对](条文补录10301.lean#L124) · [第 31 条 · 禁止行为与对象同案核对](条文补录7601.lean#L732) · [第 32 条 · 条件下的义务与禁止](条文补录602.lean#L833) · [第 33 条 · 分句条件义务](条文补录602.lean#L846) · [第 34 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L857) · [第 36 条 · 义务](行为规范006.lean#L40) · [37](浙江省水利工程安全管理条例.lean#L11) · [38](浙江省水利工程安全管理条例.lean#L26) · [第 39 条 · 法律法规转致](条文补录1001.lean#L1222) · [第 40 条 · 任一情形](条文补录003.lean#L640) · [第 41 条 · 罚款区间](条文补录003.lean#L659) · [第 42 条 · 罚款区间](数值规则.lean#L1476) · [第 43 条 · 罚款区间](条文补录003.lean#L672) · [第 44 条 · 罚款区间](条文补录003.lean#L685) · [第 45 条 · 罚款区间](条文补录003.lean#L698) · [第 46 条 · 罚款区间](条文补录003.lean#L711) · [第 47 条 · 罚款区间](条文补录003.lean#L724) · [第 48 条 · 罚款区间](条文补录003.lean#L737) · [第 49 条 · 罚款区间](条文补录003.lean#L750) · [第 50 条 · 罚款区间](条文补录003.lean#L763) · [第 51 条 · 罚款区间](条文补录003.lean#L776) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L866) · [第 53 条 · 另有规定转致核对](条文补录3301.lean#L222) · [第 54 条 · 何时开始施行](条文补录14203.lean#L14) |
| [浙江省水土保持条例](原文/浙江省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b) | 39 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L250) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L376) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L371) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 5 条 · 县级以上职责](条文补录702.lean#L209) · [6](浙江省水土保持条例.lean#L11) · [第 7 条 · 义务](行为规范006.lean#L47) · [第 8 条 · 义务](行为规范006.lean#L51) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L880) · [第 10 条 · 义务](行为规范006.lean#L55) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L624) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L533) · [第 13 条 · 条件义务](条文补录402.lean#L1003) · [第 14 条 · 义务](行为规范006.lean#L59) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 16 条 · 行动优先性核对](条文补录2501.lean#L546) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 18 条 · 分句条件义务](条文补录602.lean#L859) · [第 19 条 · 条件义务](条文补录402.lean#L1016) · [第 20 条 · 条件义务](条文补录402.lean#L1029) · [第 21 条 · 期限余量](数值规则.lean#L1489) · [第 22 条 · 任一情形](条文补录003.lean#L789) · [23](浙江省水土保持条例.lean#L31) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L559) · [第 25 条 · 明确事项核对](条文补录3001.lean#L311) · [第 26 条 · 义务](行为规范006.lean#L63) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L894) · [第 28 条 · 办理程度核对](条文补录2501.lean#L572) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L236) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 31 条 · 分句条件义务](条文补录602.lean#L872) · [第 32 条 · 义务](行为规范006.lean#L67) · [第 33 条 · 并列义务](条文补录402.lean#L1042) · [第 34 条 · 义务](行为规范006.lean#L71) · [第 35 条 · 任一情形](条文补录003.lean#L806) · [第 36 条 · 罚款区间](条文补录003.lean#L827) · [第 37 条 · 倍数罚款](条文补录101.lean#L2137) · [第 38 条 · 处理依据转引核对](条文补录13701.lean#L479) · [第 39 条 · 何时开始施行](条文补录14203.lean#L28) |
| [浙江省水文管理条例](原文/浙江省水文管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1181) · [第 2 条 · 地域和事项](条文补录302.lean#L493) · [第 3 条 · 县级以上职责](条文补录702.lean#L222) · [第 4 条 · 县级以上职责](条文补录702.lean#L235) · [第 5 条 · 义务](行为规范006.lean#L78) · [第 6 条 · 义务](行为规范006.lean#L82) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L585) · [第 8 条 · 分句条件义务](条文补录602.lean#L885) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L746) · [第 10 条 · 义务](行为规范006.lean#L86) · [第 11 条 · 义务](行为规范006.lean#L90) · [第 12 条 · 义务](行为规范006.lean#L94) · [第 13 条 · 义务](行为规范006.lean#L98) · [第 14 条 · 义务](行为规范006.lean#L102) · [第 15 条 · 义务](行为规范006.lean#L106) · [第 16 条 · 并列行为核对](条文补录2301.lean#L740) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L883) · [第 18 条 · 普遍禁止](条文补录702.lean#L248) · [第 19 条 · 义务](行为规范006.lean#L110) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L266) · [21](浙江省水文管理条例.lean#L11) · [第 22 条 · 数量下限](条文补录101.lean#L2151) · [23](浙江省水文管理条例.lean#L33) · [第 24 条 · 阶段义务](条文补录501.lean#L1068) · [第 25 条 · 条件义务](条文补录402.lean#L1055) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L1235) · [第 27 条 · 罚款区间](条文补录003.lean#L843) · [第 28 条 · 罚款区间](条文补录003.lean#L856) · [第 29 条 · 罚款区间](数值规则.lean#L1503) · [第 30 条 · 单独分句中的选择办理](条文补录16401.lean#L353) · [第 31 条 · 何时开始施行](条文补录14203.lean#L42) |
| [浙江省水污染防治条例](原文/浙江省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1196) · [第 2 条 · 地域和事项](条文补录302.lean#L510) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L386) · [第 4 条 · 县级以上职责](条文补录702.lean#L261) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L274) · [第 6 条 · 分句条件义务](条文补录602.lean#L898) · [第 7 条 · 义务](行为规范006.lean#L117) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 9 条 · 县级以上职责](条文补录702.lean#L287) · [第 10 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L246) · [第 11 条 · 义务](行为规范006.lean#L121) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L761) · [第 13 条 · 义务](行为规范006.lean#L125) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 15 条 · 义务](行为规范006.lean#L129) · [第 16 条 · 义务](行为规范006.lean#L133) · [第 17 条 · 义务](行为规范006.lean#L137) · [第 18 条 · 条件义务](条文补录402.lean#L1068) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L572) · [第 20 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L135) · [第 21 条 · 义务](行为规范006.lean#L141) · [第 22 条 · 义务](行为规范006.lean#L145) · [第 23 条 · 义务](行为规范006.lean#L149) · [第 24 条 · 义务](行为规范006.lean#L153) · [第 25 条 · 义务](行为规范006.lean#L157) · [26](浙江省水污染防治条例.lean#L11) · [第 27 条 · 义务](行为规范006.lean#L161) · [第 28 条 · 规定要求核对](条文补录1401.lean#L884) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1625) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L987) · [第 31 条 · 义务](行为规范006.lean#L165) · [第 32 条 · 条件许可行为](条文补录901.lean#L1780) · [第 33 条 · 义务](行为规范006.lean#L169) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 35 条 · 条件禁止](条文补录402.lean#L1081) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L1000) · [第 37 条 · 义务](行为规范006.lean#L173) · [第 38 条 · 许可条件与依据](条文补录2101.lean#L1013) · [第 39 条 · 义务](行为规范006.lean#L177) · [第 40 条 · 义务](行为规范006.lean#L181) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L896) · [第 42 条 · 同案两步履行核对](条文补录6001.lean#L550) · [第 43 条 · 前件合读与履行义务](条文补录15302.lean#L47) · [第 44 条 · 县级以上职责](条文补录702.lean#L300) · [第 45 条 · 遵照依据核对](条文补录2701.lean#L623) · [第 46 条 · 机关承办候选逐项核对](条文补录6601.lean#L138) · [47](浙江省水污染防治条例.lean#L28) · [第 48 条 · 县级以上职责](条文补录702.lean#L313) · [第 49 条 · 义务](行为规范006.lean#L185) · [第 50 条 · 义务](行为规范006.lean#L189) · [第 51 条 · 处罚转致核对](条文补录3301.lean#L250) · [第 52 条 · 罚款区间](数值规则.lean#L1516) · [第 53 条 · 任一情形](条文补录003.lean#L869) · [第 54 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L281) · [第 55 条 · 何时开始施行](条文补录14203.lean#L56) |
| [浙江省水资源条例](原文/浙江省水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1211) · [第 2 条 · 地域和事项](条文补录302.lean#L526) · [第 3 条 · 并列原则核对](条文补录1401.lean#L897) · [第 4 条 · 义务](行为规范006.lean#L196) · [第 5 条 · 县级以上职责](条文补录702.lean#L326) · [第 6 条 · 组织实施主体](条文补录2201.lean#L948) · [第 7 条 · 义务](行为规范006.lean#L200) · [8](浙江省水资源条例.lean#L11) · [第 9 条 · 义务](行为规范006.lean#L204) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L1638) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L866) · [第 12 条 · 规划方案核对](条文补录1401.lean#L910) · [第 13 条 · 义务](行为规范006.lean#L208) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L908) · [第 15 条 · 县级以上职责](条文补录702.lean#L339) · [第 16 条 · 条件义务](条文补录402.lean#L1094) · [第 17 条 · 义务](行为规范006.lean#L212) · [第 18 条 · 义务](行为规范006.lean#L216) · [第 19 条 · 义务](行为规范006.lean#L220) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 21 条 · 义务](行为规范006.lean#L224) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 23 条 · 义务](行为规范006.lean#L228) · [第 24 条 · 义务](行为规范006.lean#L232) · [第 25 条 · 义务](行为规范006.lean#L236) · [第 26 条 · 义务](行为规范006.lean#L240) · [第 27 条 · 县级以上职责](条文补录702.lean#L352) · [第 28 条 · 义务](行为规范006.lean#L244) · [第 29 条 · 义务](行为规范006.lean#L248) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L1248) · [第 31 条 · 罚款区间](数值规则.lean#L1529) · [第 32 条 · 罚款区间](条文补录003.lean#L891) · [33](浙江省水资源条例.lean#L38) · [第 34 条 · 何时开始施行](条文补录14203.lean#L70) |
| [浙江省河湖保护治理条例](原文/浙江省河湖保护治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc) | 55 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L291) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L158) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L776) · [第 6 条 · 义务](行为规范006.lean#L255) · [第 7 条 · 直接负责事项](条文补录801.lean#L911) · [第 8 条 · 义务](行为规范006.lean#L259) · [第 9 条 · 义务](行为规范006.lean#L263) · [第 10 条 · 义务](行为规范006.lean#L267) · [第 11 条 · 义务](行为规范006.lean#L271) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 13 条 · 明确事项核对](条文补录3001.lean#L324) · [第 14 条 · 义务](行为规范006.lean#L275) · [第 15 条 · 主体许可行为](条文补录901.lean#L1793) · [第 16 条 · 协调关系核对](条文补录2701.lean#L636) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 19 条 · 义务](行为规范006.lean#L279) · [第 20 条 · 数量下限](条文补录101.lean#L2165) · [第 21 条 · 禁止行为](条文补录003.lean#L904) · [第 22 条 · 符合要求核对](条文补录3801.lean#L390) · [第 23 条 · 义务](行为规范006.lean#L283) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 25 条 · 条件义务](条文补录402.lean#L1107) · [26](浙江省河湖保护治理条例.lean#L11) · [第 27 条 · 日数余量](条文补录003.lean#L923) · [第 28 条 · 分句条件义务](条文补录602.lean#L911) · [第 29 条 · 义务](行为规范006.lean#L287) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L1026) · [第 31 条 · 义务](行为规范006.lean#L291) · [第 32 条 · 义务](行为规范006.lean#L295) · [第 33 条 · 义务](行为规范006.lean#L299) · [第 34 条 · 条件义务](条文补录402.lean#L1120) · [第 35 条 · 组织职责核对](条文补录2801.lean#L910) · [第 36 条 · 制定文件](条文补录1601.lean#L909) · [第 37 条 · 编制文件](条文补录1601.lean#L922) · [第 38 条 · 各级职责](条文补录702.lean#L365) · [第 39 条 · 办理程度核对](条文补录2501.lean#L598) · [第 40 条 · 义务](行为规范006.lean#L303) · [第 41 条 · 分句条件义务](条文补录602.lean#L924) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L923) · [第 43 条 · 义务](行为规范006.lean#L307) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L1261) · [第 46 条 · 罚款区间](数值规则.lean#L1542) · [第 47 条 · 倍数罚款](条文补录101.lean#L2182) · [第 48 条 · 罚款区间](条文补录003.lean#L938) · [第 49 条 · 罚款区间](条文补录003.lean#L953) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L922) · [第 51 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [52](浙江省河湖保护治理条例.lean#L28) · [第 53 条 · 明列依据与办理记录核对](条文补录7401.lean#L791) · [第 54 条 · 分项释义同一对象核对](条文补录9201.lean#L131) · [第 55 条 · 何时开始施行](条文补录14203.lean#L84) |
| [浙江省河湖长制规定](原文/浙江省河湖长制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1226) · [2](浙江省河湖长制规定.lean#L11) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L544) · [4](浙江省河湖长制规定.lean#L32) · [第 5 条 · 义务](行为规范001.lean#L896) · [第 6 条 · 义务](行为规范001.lean#L900) · [第 7 条 · 义务限定核对·依据或标准](条文补录10001.lean#L306) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 9 条 · 分句条件义务](条文补录602.lean#L937) · [第 10 条 · 条件义务](条文补录402.lean#L1133) · [第 11 条 · 条件义务](条文补录402.lean#L1146) · [第 12 条 · 条件义务](条文补录402.lean#L1159) · [第 13 条 · 逐年办理](条文补录1201.lean#L1651) · [第 14 条 · 义务](行为规范001.lean#L904) · [第 15 条 · 主体许可行为](条文补录901.lean#L1806) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L642) · [第 18 条 · 何时开始施行](条文补录14203.lean#L98) |
| [浙江省沿海船舶边防治安管理条例](原文/浙江省沿海船舶边防治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3) | 25 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [3](浙江省沿海船舶边防治安管理条例.lean#L11) · [第 4 条 · 分项义务](条文补录302.lean#L543) · [第 5 条 · 周期办理](条文补录1201.lean#L1664) · [6](浙江省沿海船舶边防治安管理条例.lean#L32) · [第 7 条 · 年满周岁](条文补录101.lean#L2196) · [第 8 条 · 工作日数余量](条文补录003.lean#L967) · [第 9 条 · 期限余量](数值规则.lean#L1555) · [第 10 条 · 日数余量](条文补录003.lean#L983) · [第 11 条 · 职责分工事项](条文补录801.lean#L926) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L65) · [第 13 条 · 加强工作](条文补录1701.lean#L636) · [第 14 条 · 分项禁止](条文补录302.lean#L565) · [第 15 条 · 禁止行为](条文补录003.lean#L999) · [第 16 条 · 分句条件义务](条文补录602.lean#L950) · [第 17 条 · 法律行政法规转致](条文补录1001.lean#L1274) · [第 18 条 · 罚款区间](条文补录003.lean#L1018) · [第 19 条 · 罚款区间](条文补录003.lean#L1042) · [第 20 条 · 罚款区间](条文补录003.lean#L1061) · [第 21 条 · 转引依据与办理记录](条文补录14806.lean#L10) · [第 22 条 · 首项明确行为的选择办理](条文补录18401.lean#L300) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 24 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L590) · [第 25 条 · 何时开始施行](条文补录14401.lean#L56) |
| [浙江省法律援助条例](原文/浙江省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1241) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 3 条 · 明示途径核对](条文补录2701.lean#L649) · [第 4 条 · 鼓励事项](条文补录1501.lean#L1314) · [第 5 条 · 支持职责核对](条文补录2801.lean#L936) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L152) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L607) · [10](浙江省法律援助条例.lean#L11) · [第 11 条 · 工作日数余量](条文补录003.lean#L1074) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L267) · [第 14 条 · 主体许可行为](条文补录901.lean#L1819) · [15](浙江省法律援助条例.lean#L29) · [第 16 条 · 任一情形](条文补录003.lean#L1092) · [第 17 条 · 期限余量](数值规则.lean#L1571) · [第 18 条 · 列举情形之一](条文补录302.lean#L585) · [第 19 条 · 日数余量](条文补录003.lean#L1107) · [第 20 条 · 义务](行为规范006.lean#L314) · [第 21 条 · 禁止](行为规范006.lean#L318) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L1212) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L266) · [第 24 条 · 条件许可行为](条文补录902.lean#L12) · [第 25 条 · 分句条件义务](条文补录602.lean#L963) · [第 26 条 · 条件义务](条文补录402.lean#L1172) · [第 27 条 · 倍数罚款](条文补录101.lean#L2209) · [第 28 条 · 条件许可行为](条文补录902.lean#L25) · [第 29 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L299) · [第 30 条 · 何时开始施行](条文补录14203.lean#L112) |
| [浙江省流动人口居住登记条例](原文/浙江省流动人口居住登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1256) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L206) · [第 3 条 · 义务](行为规范006.lean#L325) · [第 4 条 · 直接负责事项](条文补录801.lean#L941) · [第 5 条 · 村居委员会职责](条文补录702.lean#L378) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L565) · [第 7 条 · 未满周岁](条文补录102.lean#L13) · [第 8 条 · 工作日数余量](条文补录003.lean#L1120) · [第 9 条 · 工作日数余量](条文补录003.lean#L1134) · [第 10 条 · 义务](行为规范006.lean#L329) · [第 11 条 · 期限余量](数值规则.lean#L1585) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L641) · [第 13 条 · 日数余量](条文补录003.lean#L1150) · [第 14 条 · 义务](行为规范006.lean#L333) · [第 15 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L111) · [16](浙江省流动人口居住登记条例.lean#L11) · [17](浙江省流动人口居住登记条例.lean#L29) · [第 18 条 · 日数余量](条文补录003.lean#L1163) · [第 19 条 · 日数余量](条文补录003.lean#L1176) · [第 20 条 · 义务](行为规范006.lean#L337) · [第 21 条 · 条件许可行为](条文补录902.lean#L38) · [第 22 条 · 条件义务](条文补录402.lean#L1185) · [第 23 条 · 条件义务](条文补录402.lean#L1198) · [第 24 条 · 普遍禁止](条文补录702.lean#L391) · [第 25 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 26 条 · 清单权利适用](条文补录2001.lean#L335) · [第 27 条 · 义务](行为规范006.lean#L341) · [第 28 条 · 义务](行为规范006.lean#L345) · [第 29 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [第 30 条 · 义务](行为规范006.lean#L349) · [第 31 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L1287) · [第 33 条 · 罚款区间](条文补录003.lean#L1191) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L317) · [第 35 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L335) · [第 36 条 · 罚款上限](条文补录102.lean#L26) · [第 37 条 · 任一情形](条文补录003.lean#L1204) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L806) · [第 39 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L402) · [第 40 条 · 何时开始施行](条文补录14203.lean#L126) |
| [浙江省海域使用管理条例](原文/浙江省海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1271) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L151) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 5 条 · 直接负责事项](条文补录801.lean#L956) · [第 6 条 · 义务](行为规范006.lean#L356) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 8 条 · 标准规范核对](条文补录1401.lean#L923) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L1081) · [第 10 条 · 期限余量](数值规则.lean#L1598) · [第 11 条 · 条件义务](条文补录402.lean#L1211) · [第 12 条 · 条件义务](条文补录402.lean#L1224) · [第 13 条 · 适用语境与禁止行为](条文补录13801.lean#L589) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L264) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L281) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L936) · [第 18 条 · 日数余量](条文补录003.lean#L1221) · [第 19 条 · 阶段义务](条文补录501.lean#L1094) · [第 20 条 · 日数余量](条文补录003.lean#L1235) · [第 21 条 · 条件义务](条文补录402.lean#L1237) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L950) · [第 23 条 · 并列行为核对](条文补录2301.lean#L754) · [第 24 条 · 所列节点之后的承办核对](条文补录10601.lean#L284) · [第 25 条 · 条件义务](条文补录402.lean#L1250) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L821) · [第 27 条 · 日数余量](条文补录003.lean#L1249) · [28](浙江省海域使用管理条例.lean#L11) · [第 29 条 · 条件义务](条文补录402.lean#L1263) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 31 条 · 前件合读与选择办理](条文补录15302.lean#L83) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L101) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L1232) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L611) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L1252) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [37](浙江省海域使用管理条例.lean#L33) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L935) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L1300) · [第 41 条 · 罚款区间](条文补录003.lean#L1264) · [第 42 条 · 任一情形](条文补录003.lean#L1277) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L221) · [第 44 条 · 临时海域使用证适用范围](条文补录39401.lean#L6) · [第 45 条 · 何时开始施行](条文补录14203.lean#L140) |
| [浙江省海塘建设管理条例](原文/浙江省海塘建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2) | 33 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L267) · [第 2 条 · 地域和事项](条文补录302.lean#L604) · [第 3 条 · 并列原则核对](条文补录1401.lean#L936) · [第 4 条 · 义务](行为规范006.lean#L363) · [第 5 条 · 县级以上职责](条文补录702.lean#L404) · [第 6 条 · 县级以上职责](条文补录702.lean#L417) · [第 7 条 · 义务](行为规范006.lean#L367) · [8](浙江省海塘建设管理条例.lean#L11) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L964) · [10](浙江省海塘建设管理条例.lean#L29) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L836) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L281) · [第 13 条 · 并列义务](条文补录402.lean#L1276) · [第 14 条 · 义务](行为规范006.lean#L371) · [第 15 条 · 数量下限](条文补录102.lean#L37) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L488) · [第 18 条 · 阶段义务](条文补录501.lean#L1107) · [第 19 条 · 首项核对明列禁止](条文补录17501.lean#L201) · [第 20 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L7) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 22 条 · 义务](行为规范006.lean#L375) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L505) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L948) · [第 25 条 · 制定编制主体](条文补录2201.lean#L961) · [第 26 条 · 并列义务](条文补录402.lean#L1289) · [第 27 条 · 分句条件义务](条文补录602.lean#L976) · [第 28 条 · 义务](行为规范006.lean#L379) · [第 29 条 · 义务](行为规范006.lean#L383) · [第 30 条 · 义务](行为规范006.lean#L387) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L1313) · [第 32 条 · 罚款区间](数值规则.lean#L1612) · [第 33 条 · 何时开始施行](条文补录14203.lean#L154) |
| [浙江省海洋经济高质量发展促进条例](原文/浙江省海洋经济高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1286) · [第 2 条 · 地域和事项](条文补录302.lean#L621) · [第 3 条 · 并列原则核对](条文补录1401.lean#L949) · [第 4 条 · 义务](行为规范006.lean#L394) · [第 5 条 · 职责分工事项](条文补录801.lean#L971) · [第 6 条 · 义务](行为规范006.lean#L398) · [第 7 条 · 义务](行为规范006.lean#L402) · [第 8 条 · 义务](行为规范006.lean#L406) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 10 条 · 义务](行为规范006.lean#L410) · [第 11 条 · 义务](行为规范006.lean#L414) · [第 12 条 · 义务](行为规范006.lean#L418) · [第 13 条 · 义务](行为规范006.lean#L422) · [第 14 条 · 义务](行为规范006.lean#L426) · [第 15 条 · 义务](行为规范006.lean#L430) · [第 16 条 · 义务](行为规范006.lean#L434) · [第 17 条 · 并列四项任务](条文补录1101.lean#L845) · [第 18 条 · 并列三项任务](条文补录1101.lean#L858) · [第 19 条 · 并列四项任务](条文补录1101.lean#L871) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1677) · [第 21 条 · 义务](行为规范006.lean#L438) · [第 22 条 · 义务](行为规范006.lean#L442) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1690) · [第 24 条 · 义务](行为规范006.lean#L446) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 26 条 · 义务](行为规范006.lean#L450) · [第 27 条 · 义务](行为规范006.lean#L454) · [第 28 条 · 义务](行为规范006.lean#L458) · [第 29 条 · 义务](行为规范006.lean#L462) · [第 30 条 · 义务](行为规范006.lean#L466) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L779) · [第 32 条 · 各级职责](条文补录702.lean#L430) · [第 33 条 · 义务](行为规范006.lean#L470) · [第 34 条 · 县级以上职责](条文补录702.lean#L443) · [35](浙江省海洋经济高质量发展促进条例.lean#L11) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L780) · [第 37 条 · 义务](行为规范006.lean#L474) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 39 条 · 并列三项任务](条文补录1101.lean#L884) · [第 40 条 · 义务](行为规范006.lean#L478) · [第 41 条 · 根据实际情况办理](条文补录1801.lean#L792) · [第 42 条 · 义务](行为规范006.lean#L482) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L961) · [第 44 条 · 并列六项任务](条文补录1101.lean#L897) · [第 45 条 · 并列五项任务](条文补录1101.lean#L910) · [第 46 条 · 义务](行为规范006.lean#L486) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L1703) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 49 条 · 义务](行为规范006.lean#L490) · [第 50 条 · 义务](行为规范006.lean#L494) · [第 51 条 · 义务](行为规范006.lean#L498) · [52](浙江省海洋经济高质量发展促进条例.lean#L30) · [第 53 条 · 义务](行为规范006.lean#L502) · [第 54 条 · 义务](行为规范006.lean#L506) · [第 55 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [第 56 条 · 并列三项任务](条文补录1101.lean#L923) · [第 57 条 · 罚款上限](条文补录102.lean#L50) · [第 58 条 · 义务](行为规范006.lean#L510) · [第 59 条 · 义务](行为规范006.lean#L514) · [第 60 条 · 何时开始施行](条文补录003.lean#L1293) |
| [浙江省消防条例](原文/浙江省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1301) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L278) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 4 条 · 义务](行为规范006.lean#L521) · [第 5 条 · 义务](行为规范006.lean#L525) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L1356) · [第 7 条 · 首项核对办理要求](条文补录17501.lean#L222) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L555) · [第 10 条 · 办理行为及其法定或书面要求](条文补录36402.lean#L67) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L188) · [第 12 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L675) · [第 13 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L113) · [第 14 条 · 数量下限](条文补录102.lean#L63) · [15](浙江省消防条例.lean#L11) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 17 条 · 分句条件义务](条文补录602.lean#L989) · [第 18 条 · 义务](行为规范006.lean#L529) · [第 19 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 20 条 · 分句条件义务](条文补录602.lean#L1002) · [第 21 条 · 及时办理](条文补录1201.lean#L1716) · [第 22 条 · 义务](行为规范006.lean#L533) · [第 23 条 · 分句条件义务](条文补录602.lean#L1015) · [第 24 条 · 期限余量](数值规则.lean#L1625) · [第 25 条 · 分句条件义务](条文补录602.lean#L1028) · [第 26 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 27 条 · 分句条件义务](条文补录602.lean#L1041) · [第 28 条 · 分句前提与独立义务核查](条文补录19701.lean#L96) · [第 29 条 · 规定要求核对](条文补录1401.lean#L962) · [第 30 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 31 条 · 乡镇和街道职责](条文补录702.lean#L456) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 33 条 · 并列两项任务](条文补录1101.lean#L936) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L805) · [第 35 条 · 周期办理](条文补录1201.lean#L1729) · [第 36 条 · 数量下限](条文补录102.lean#L80) · [第 37 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L79) · [第 38 条 · 义务](行为规范006.lean#L537) · [第 39 条 · 义务](行为规范006.lean#L541) · [第 40 条 · 加强工作](条文补录1701.lean#L649) · [第 41 条 · 义务](行为规范006.lean#L545) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L987) · [第 43 条 · 义务](行为规范006.lean#L549) · [44](浙江省消防条例.lean#L28) · [第 45 条 · 义务](行为规范006.lean#L553) · [第 46 条 · 规定要求核对](条文补录1401.lean#L975) · [第 47 条 · 本地与国家依据的并列检查](条文补录32602.lean#L23) · [第 48 条 · 阶段义务](条文补录501.lean#L1120) · [第 49 条 · 周期办理](条文补录1201.lean#L1742) · [第 50 条 · 义务](行为规范006.lean#L557) · [第 51 条 · 立即办理](条文补录1201.lean#L1755) · [第 52 条 · 义务](行为规范006.lean#L561) · [第 53 条 · 义务](行为规范006.lean#L565) · [第 54 条 · 任一情形](条文补录003.lean#L1306) · [第 55 条 · 义务](行为规范006.lean#L569) · [第 56 条 · 工作日数余量](条文补录003.lean#L1324) · [第 57 条 · 明示主体的整句选择办理](条文补录14901.lean#L215) · [第 58 条 · 前件合读与选择办理](条文补录15302.lean#L155) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L1326) · [第 60 条 · 罚款区间](条文补录003.lean#L1340) · [第 61 条 · 罚款区间](条文补录003.lean#L1353) · [第 62 条 · 罚款区间](条文补录003.lean#L1366) · [第 63 条 · 罚款区间](条文补录003.lean#L1380) · [第 64 条 · 罚款区间](条文补录003.lean#L1394) · [第 65 条 · 罚款区间](条文补录003.lean#L1408) · [第 66 条 · 罚款区间](条文补录003.lean#L1421) · [第 67 条 · 任一情形](条文补录003.lean#L1434) · [第 68 条 · 列举情形之一](条文补录302.lean#L638) · [第 69 条 · 何时开始施行](条文补录14401.lean#L70) |
| [浙江省渔业管理条例](原文/浙江省渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1316) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L404) · [第 3 条 · 义务](行为规范006.lean#L576) · [第 4 条 · 县级以上职责](条文补录702.lean#L469) · [第 5 条 · 义务](行为规范006.lean#L580) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1384) · [第 8 条 · 义务](行为规范006.lean#L584) · [第 9 条 · 分项义务](条文补录302.lean#L661) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L204) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 14 条 · 义务分支的明文例外](条文补录11501.lean#L66) · [第 15 条 · 县级以上职责](条文补录702.lean#L482) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [17](浙江省渔业管理条例.lean#L11) · [第 18 条 · 条件禁止](条文补录402.lean#L1302) · [第 19 条 · 义务](行为规范006.lean#L588) · [第 20 条 · 制定编制主体](条文补录2201.lean#L974) · [第 21 条 · 条件义务](条文补录402.lean#L1315) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 23 条 · 义务](行为规范006.lean#L592) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 25 条 · 义务](行为规范006.lean#L596) · [第 26 条 · 条件义务](条文补录402.lean#L1328) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 28 条 · 前件合读与禁止行为](条文补录15302.lean#L191) · [第 29 条 · 义务](行为规范006.lean#L600) · [第 30 条 · 义务](行为规范006.lean#L604) · [第 31 条 · 标准规范核对](条文补录1401.lean#L988) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 33 条 · 明确要求的前件与履行记录](条文补录17201.lean#L175) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L317) · [第 35 条 · 条件许可行为](条文补录902.lean#L51) · [第 36 条 · 义务](行为规范006.lean#L608) · [第 37 条 · 标准规范核对](条文补录1401.lean#L1001) · [第 38 条 · 单独分句中的禁止行为](条文补录16401.lean#L371) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L419) · [第 41 条 · 明示办理机关与程序步骤](条文补录29201.lean#L80) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 43 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 44 条 · 适用语境与选择办理](条文补录13801.lean#L606) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L1196) · [46](浙江省渔业管理条例.lean#L30) · [第 47 条 · 两项禁止](条文补录602.lean#L1054) · [第 48 条 · 法律行政法规转致](条文补录1001.lean#L1339) · [第 49 条 · 倍数罚款](条文补录102.lean#L92) · [第 50 条 · 罚款区间](条文补录003.lean#L1450) · [第 51 条 · 任一情形](条文补录003.lean#L1464) · [第 52 条 · 罚款上限](条文补录102.lean#L106) · [第 53 条 · 罚款上限](条文补录102.lean#L117) · [第 54 条 · 同一地方版本的明示违条条件](条文补录29101.lean#L12) · [第 55 条 · 罚款区间](数值规则.lean#L1639) · [第 56 条 · 罚款上限](条文补录102.lean#L128) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L353) · [第 58 条 · 任一情形](条文补录003.lean#L1480) · [第 59 条 · 任一情形](条文补录003.lean#L1496) · [第 60 条 · 罚款上限](条文补录102.lean#L139) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L371) · [第 62 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L114) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 64 条 · 任一情形](条文补录003.lean#L1514) · [第 65 条 · 首项核对列明范围](条文补录17501.lean#L243) · [第 66 条 · 会同分工核对](条文补录4401.lean#L60) · [第 67 条 · 何时开始施行](条文补录14203.lean#L168) |
| [浙江省渔港渔业船舶管理条例](原文/浙江省渔港渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1331) · [第 2 条 · 地域和事项](条文补录302.lean#L682) · [第 3 条 · 直接负责事项](条文补录801.lean#L986) · [第 4 条 · 义务](行为规范006.lean#L615) · [第 5 条 · 义务](行为规范006.lean#L619) · [第 6 条 · 备案报送路径与载明机关](条文补录7801.lean#L55) · [7](浙江省渔港渔业船舶管理条例.lean#L11) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L386) · [第 9 条 · 义务](行为规范006.lean#L623) · [10](浙江省渔港渔业船舶管理条例.lean#L26) · [第 11 条 · 条件义务](条文补录402.lean#L1341) · [第 12 条 · 条件许可行为](条文补录902.lean#L64) · [第 13 条 · 义务](行为规范006.lean#L627) · [第 14 条 · 明示的遵守事项与依据](条文补录25501.lean#L41) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 16 条 · 禁止](行为规范006.lean#L631) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L851) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1768) · [第 19 条 · 明示办理依据和办理记录](条文补录10901.lean#L403) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L866) · [第 21 条 · 条件禁止](条文补录402.lean#L1354) · [第 22 条 · 义务](行为规范006.lean#L635) · [第 23 条 · 禁止](行为规范006.lean#L639) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L881) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L563) · [第 26 条 · 义务](行为规范006.lean#L643) · [第 27 条 · 任一情形](条文补录003.lean#L1532) · [第 28 条 · 条件义务](条文补录402.lean#L1367) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L818) · [第 31 条 · 制度运行与推行核对](条文补录7201.lean#L296) · [第 32 条 · 分句条件义务](条文补录602.lean#L1067) · [第 33 条 · 全部条件](条文补录003.lean#L1549) · [第 34 条 · 任一情形](条文补录003.lean#L1568) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L1222) · [第 37 条 · 并列义务](条文补录402.lean#L1380) · [第 38 条 · 义务](行为规范006.lean#L647) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1352) · [第 40 条 · 任一情形](条文补录003.lean#L1585) · [第 41 条 · 任一情形](条文补录003.lean#L1600) · [第 42 条 · 罚款区间](数值规则.lean#L1655) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L389) · [第 44 条 · 罚款区间](条文补录003.lean#L1616) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 46 条 · 罚款区间](条文补录003.lean#L1629) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L403) · [第 48 条 · 释义及其明列示例核对](条文补录9201.lean#L146) · [第 49 条 · 何时开始施行](条文补录14203.lean#L182) |
| [浙江省温州生态园保护管理条例](原文/浙江省温州生态园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5) | 28 | [1](浙江省温州生态园保护管理条例.lean#L16) · [2](浙江省温州生态园保护管理条例.lean#L32) · [3](浙江省温州生态园保护管理条例.lean#L50) · [4](浙江省温州生态园保护管理条例.lean#L66) · [5](浙江省温州生态园保护管理条例.lean#L84) · [6](浙江省温州生态园保护管理条例.lean#L101) · [7](浙江省温州生态园保护管理条例.lean#L118) · [8](浙江省温州生态园保护管理条例.lean#L134) · [9](浙江省温州生态园保护管理条例.lean#L152) · [10](浙江省温州生态园保护管理条例.lean#L169) · [11](浙江省温州生态园保护管理条例.lean#L184) · [12](浙江省温州生态园保护管理条例.lean#L203) · [13](浙江省温州生态园保护管理条例.lean#L219) · [14](浙江省温州生态园保护管理条例.lean#L237) · [15](浙江省温州生态园保护管理条例.lean#L254) · [16](浙江省温州生态园保护管理条例.lean#L271) · [17](浙江省温州生态园保护管理条例.lean#L290) · [18](浙江省温州生态园保护管理条例.lean#L308) · [19](浙江省温州生态园保护管理条例.lean#L326) · [20](浙江省温州生态园保护管理条例.lean#L344) · [21](浙江省温州生态园保护管理条例.lean#L362) · [22](浙江省温州生态园保护管理条例.lean#L380) · [23](浙江省温州生态园保护管理条例.lean#L397) · [24](浙江省温州生态园保护管理条例.lean#L415) · [25](浙江省温州生态园保护管理条例.lean#L433) · [26](浙江省温州生态园保护管理条例.lean#L451) · [27](浙江省温州生态园保护管理条例.lean#L470) · [28](浙江省温州生态园保护管理条例.lean#L489) |
| [浙江省港口管理条例](原文/浙江省港口管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1346) · [第 2 条 · 地域和事项](条文补录302.lean#L714) · [第 3 条 · 义务](行为规范006.lean#L654) · [第 4 条 · 县级以上职责](条文补录702.lean#L521) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L193) · [第 6 条 · 规划方案核对](条文补录1401.lean#L1014) · [第 7 条 · 决定审批主体](条文补录2201.lean#L987) · [第 8 条 · 并列主体的禁止行为](条文补录13101.lean#L26) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L209) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L1039) · [第 11 条 · 会同办理义务核对](条文补录4401.lean#L108) · [第 12 条 · 数量上限](条文补录102.lean#L151) · [第 13 条 · 义务与禁止](条文补录602.lean#L1080) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L650) · [第 15 条 · 标准规范核对](条文补录1401.lean#L1027) · [16](浙江省港口管理条例.lean#L11) · [第 17 条 · 征求职责核对](条文补录2801.lean#L949) · [第 18 条 · 办理程度核对](条文补录2501.lean#L663) · [19](浙江省港口管理条例.lean#L31) · [第 20 条 · 分项义务](条文补录302.lean#L730) · [第 21 条 · 期限余量](数值规则.lean#L1668) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 23 条 · 义务](行为规范006.lean#L658) · [第 24 条 · 分句条件义务](条文补录602.lean#L1093) · [第 25 条 · 立即办理](条文补录1201.lean#L1794) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L212) · [第 27 条 · 提前量](条文补录102.lean#L165) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L582) · [第 29 条 · 义务](行为规范006.lean#L662) · [第 30 条 · 义务](行为规范006.lean#L666) · [第 31 条 · 明示途径核对](条文补录2701.lean#L701) · [第 32 条 · 并列行为核对](条文补录2301.lean#L768) · [第 33 条 · 前件合读与禁止行为](条文补录15302.lean#L227) · [第 34 条 · 列举情形之一](条文补录302.lean#L751) · [第 35 条 · 分句条件义务](条文补录602.lean#L1106) · [第 36 条 · 义务](行为规范006.lean#L670) · [第 37 条 · 分句条件义务](条文补录602.lean#L1119) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L714) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L896) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L1365) · [第 41 条 · 任一情形](条文补录003.lean#L1642) · [第 42 条 · 罚款区间](条文补录003.lean#L1660) · [第 43 条 · 罚款区间](条文补录003.lean#L1676) · [第 44 条 · 限期指令核对](条文补录2601.lean#L236) · [第 45 条 · 罚款区间](条文补录003.lean#L1689) · [第 46 条 · 罚款区间](条文补录003.lean#L1702) · [第 47 条 · 罚款区间](条文补录003.lean#L1715) · [第 48 条 · 罚款区间](条文补录003.lean#L1728) · [第 49 条 · 事项与原文指定办理方](条文补录18801.lean#L215) · [第 50 条 · 何时开始施行](条文补录14203.lean#L196) |
| [浙江省湿地保护条例](原文/浙江省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87) | 46 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 数量上限](条文补录102.lean#L177) · [第 3 条 · 义务](行为规范006.lean#L677) · [第 4 条 · 职责分工事项](条文补录801.lean#L1001) · [第 5 条 · 义务](行为规范006.lean#L681) · [第 6 条 · 义务](行为规范006.lean#L685) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 8 条 · 义务](行为规范006.lean#L689) · [第 9 条 · 义务](行为规范006.lean#L693) · [第 10 条 · 义务](行为规范006.lean#L697) · [第 11 条 · 义务](行为规范006.lean#L701) · [第 12 条 · 义务](行为规范006.lean#L705) · [第 13 条 · 一般湿地的归类](条文补录40203.lean#L7) · [第 14 条 · 任一情形](条文补录003.lean#L1741) · [第 15 条 · 主体许可行为](条文补录902.lean#L77) · [第 16 条 · 阶段义务](条文补录501.lean#L1133) · [第 17 条 · 义务](行为规范006.lean#L709) · [第 18 条 · 义务](行为规范006.lean#L713) · [第 19 条 · 支持事项](条文补录1501.lean#L1454) · [20](浙江省湿地保护条例.lean#L11) · [第 21 条 · 分项义务](条文补录302.lean#L771) · [第 22 条 · 政策表述与方式](条文补录1901.lean#L1511) · [第 23 条 · 分句条件义务](条文补录602.lean#L1132) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L676) · [第 25 条 · 禁止行为](条文补录003.lean#L1760) · [第 26 条 · 义务](行为规范006.lean#L717) · [第 27 条 · 义务](行为规范006.lean#L721) · [第 28 条 · 义务](行为规范006.lean#L725) · [第 29 条 · 义务](行为规范006.lean#L729) · [第 30 条 · 义务](行为规范006.lean#L733) · [第 31 条 · 义务](行为规范006.lean#L737) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 33 条 · 义务](行为规范006.lean#L741) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 35 条 · 县级以上职责](条文补录702.lean#L534) · [36](浙江省湿地保护条例.lean#L37) · [第 37 条 · 标准规范核对](条文补录1401.lean#L1040) · [第 38 条 · 并列义务](条文补录402.lean#L1393) · [第 39 条 · 并列两项任务](条文补录1101.lean#L988) · [第 40 条 · 义务](行为规范006.lean#L745) · [第 41 条 · 义务](行为规范006.lean#L749) · [第 42 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L316) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L1378) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L292) · [第 45 条 · 罚款区间](数值规则.lean#L1683) · [第 46 条 · 何时开始施行](条文补录003.lean#L1779) |
| [浙江省燃气管理条例](原文/浙江省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1361) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L236) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1053) · [第 5 条 · 义务](行为规范006.lean#L756) · [第 6 条 · 县级以上职责](条文补录702.lean#L547) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 8 条 · 未办手续禁止分支](条文补录3501.lean#L69) · [9](浙江省燃气管理条例.lean#L11) · [第 10 条 · 规定要求核对](条文补录1401.lean#L1066) · [第 11 条 · 期限余量](数值规则.lean#L1696) · [第 12 条 · 义务](行为规范006.lean#L760) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L1272) · [14](浙江省燃气管理条例.lean#L35) · [第 15 条 · 分项义务](条文补录302.lean#L793) · [第 16 条 · 数量上限](条文补录102.lean#L190) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L978) · [第 18 条 · 分项义务](条文补录302.lean#L816) · [第 19 条 · 工作日数余量](条文补录003.lean#L1792) · [第 20 条 · 分项义务](条文补录302.lean#L840) · [第 21 条 · 条件义务](条文补录402.lean#L1406) · [第 22 条 · 并列三项任务](条文补录1101.lean#L1001) · [第 23 条 · 义务](行为规范006.lean#L764) · [第 24 条 · 提前量](条文补录102.lean#L214) · [第 25 条 · 义务与禁止](条文补录602.lean#L1145) · [第 26 条 · 并列行为核对](条文补录2301.lean#L782) · [第 27 条 · 义务](行为规范006.lean#L768) · [第 28 条 · 义务](行为规范006.lean#L772) · [第 29 条 · 普遍禁止](条文补录702.lean#L560) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 31 条 · 日数余量](条文补录003.lean#L1806) · [第 32 条 · 条件下的两项义务](条文补录602.lean#L1158) · [第 33 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L155) · [第 34 条 · 条件下的义务与禁止](条文补录602.lean#L1171) · [第 35 条 · 所引规范类别与依据范围](条文补录31701.lean#L189) · [第 36 条 · 禁止行为](条文补录003.lean#L1819) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 39 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L96) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L740) · [第 41 条 · 条件许可行为](条文补录902.lean#L90) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1391) · [第 43 条 · 罚款区间](条文补录003.lean#L1839) · [第 44 条 · 罚款区间](条文补录003.lean#L1852) · [第 45 条 · 罚款区间](条文补录003.lean#L1866) · [第 46 条 · 罚款区间](条文补录003.lean#L1879) · [第 47 条 · 罚款区间](条文补录003.lean#L1892) · [第 48 条 · 罚款区间](条文补录003.lean#L1905) · [第 49 条 · 任一情形](条文补录003.lean#L1918) · [第 50 条 · 任一情形](条文补录003.lean#L1935) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 52 条 · 何时开始施行](条文补录14203.lean#L210) |
| [浙江省爱国卫生促进条例](原文/浙江省爱国卫生促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515) | 51 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L281) · [第 2 条 · 地域和事项](条文补录302.lean#L864) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L174) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L418) · [第 6 条 · 义务](行为规范006.lean#L779) · [第 7 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 9 条 · 授权范围和办理记录](条文补录15001.lean#L12) · [第 10 条 · 乡镇和街道职责](条文补录702.lean#L573) · [11](浙江省爱国卫生促进条例.lean#L11) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 13 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L47) · [第 14 条 · 义务](行为规范006.lean#L783) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 16 条 · 义务](行为规范006.lean#L787) · [第 17 条 · 义务](行为规范006.lean#L791) · [第 18 条 · 义务](行为规范006.lean#L795) · [第 19 条 · 义务](行为规范006.lean#L799) · [第 20 条 · 分句条件义务](条文补录602.lean#L1184) · [第 21 条 · 义务](行为规范006.lean#L803) · [第 22 条 · 县级以上职责](条文补录702.lean#L586) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 24 条 · 义务](行为规范006.lean#L807) · [第 25 条 · 义务](行为规范006.lean#L811) · [第 26 条 · 加强工作](条文补录1701.lean#L688) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L230) · [第 29 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L72) · [第 30 条 · 期限余量](数值规则.lean#L1709) · [第 31 条 · 义务](行为规范006.lean#L815) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L299) · [33](浙江省爱国卫生促进条例.lean#L37) · [第 34 条 · 前件合读与履行义务](条文补录15302.lean#L317) · [第 35 条 · 并列行为核对](条文补录2301.lean#L796) · [第 36 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 37 条 · 义务](行为规范006.lean#L819) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1468) · [第 39 条 · 县级以上职责](条文补录702.lean#L599) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L1013) · [第 41 条 · 义务](行为规范006.lean#L823) · [第 42 条 · 分句条件义务](条文补录602.lean#L1197) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 44 条 · 阶段义务](条文补录501.lean#L1146) · [第 45 条 · 责任转致核对](条文补录3301.lean#L292) · [第 46 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L138) · [第 47 条 · 罚款区间](条文补录003.lean#L1953) · [第 48 条 · 罚款区间](条文补录003.lean#L1966) · [第 49 条 · 罚款区间](条文补录003.lean#L1984) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1404) · [第 51 条 · 何时开始施行](条文补录14203.lean#L224) |
| [浙江省物业管理条例](原文/浙江省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1376) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 4 条 · 职责分工事项](条文补录801.lean#L1016) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 6 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L113) · [第 7 条 · 征求职责核对](条文补录2801.lean#L962) · [第 8 条 · 日数余量](条文补录003.lean#L1997) · [第 9 条 · 主体许可行为](条文补录902.lean#L103) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L911) · [第 11 条 · 条件义务](条文补录402.lean#L1419) · [第 12 条 · 符合要求核对](条文补录3801.lean#L418) · [第 13 条 · 期限余量](数值规则.lean#L1724) · [第 14 条 · 公示公开要求](条文补录2401.lean#L349) · [第 15 条 · 日数余量](条文补录003.lean#L2015) · [第 16 条 · 条件义务](条文补录402.lean#L1432) · [第 17 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L88) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L660) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L880) · [20](浙江省物业管理条例.lean#L11) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L1292) · [第 22 条 · 明确事项核对](条文补录3001.lean#L337) · [第 23 条 · 外部依据限定的动作与遵循情况](条文补录34602.lean#L30) · [第 24 条 · 条件禁止](条文补录402.lean#L1445) · [第 25 条 · 阶段义务](条文补录501.lean#L1159) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L992) · [第 27 条 · 批准或同意等前提](条文补录501.lean#L1172) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 29 条 · 日数余量](条文补录003.lean#L2030) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 31 条 · 阶段义务](条文补录501.lean#L1185) · [第 32 条 · 周期办理](条文补录1201.lean#L1807) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L1052) · [第 34 条 · 义务](行为规范006.lean#L830) · [第 35 条 · 按项核对办理规定](条文补录9301.lean#L522) · [第 36 条 · 条件下的两项义务](条文补录602.lean#L1210) · [第 37 条 · 分句条件义务](条文补录602.lean#L1223) · [第 38 条 · 事项发生阶段核对](条文补录7001.lean#L221) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L796) · [第 40 条 · 并列依据核对](条文补录2301.lean#L810) · [第 41 条 · 条件义务](条文补录402.lean#L1458) · [第 42 条 · 禁止行为与对象同案核对](条文补录7601.lean#L812) · [第 43 条 · 制定编制主体](条文补录2201.lean#L1000) · [第 44 条 · 禁止行为](条文补录003.lean#L2056) · [第 45 条 · 条件义务](条文补录402.lean#L1471) · [第 46 条 · 阶段义务](条文补录501.lean#L1198) · [47](浙江省物业管理条例.lean#L35) · [第 48 条 · 依规办理核对](条文补录3801.lean#L432) · [第 49 条 · 制定编制主体](条文补录2201.lean#L1013) · [第 50 条 · 条件许可行为](条文补录902.lean#L116) · [第 51 条 · 义务](行为规范006.lean#L834) · [第 52 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 53 条 · 罚款区间](条文补录003.lean#L2077) · [第 54 条 · 罚款区间](条文补录003.lean#L2090) · [第 55 条 · 主体许可行为](条文补录902.lean#L129) · [第 56 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L120) · [第 57 条 · 任一情形](条文补录003.lean#L2103) · [第 58 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L192) · [第 59 条 · 本法规术语与完整定义的双向比对](条文补录14805.lean#L12) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L601) · [第 61 条 · 何时开始施行](条文补录14203.lean#L238) |
| [浙江省特种设备安全管理条例](原文/浙江省特种设备安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1391) · [第 2 条 · 前件合读与履行义务](条文补录15302.lean#L335) · [第 3 条 · 义务](行为规范006.lean#L841) · [第 4 条 · 职责分工事项](条文补录801.lean#L1031) · [第 5 条 · 义务](行为规范006.lean#L845) · [第 6 条 · 登记备案要求](条文补录2401.lean#L362) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [8](浙江省特种设备安全管理条例.lean#L11) · [第 9 条 · 分句条件义务](条文补录602.lean#L1236) · [第 10 条 · 阶段义务](条文补录501.lean#L1211) · [第 11 条 · 标准规范核对](条文补录1401.lean#L1079) · [第 12 条 · 条件义务](条文补录402.lean#L1484) · [第 13 条 · 条件义务](条文补录402.lean#L1497) · [第 14 条 · 条件下的两项义务](条文补录602.lean#L1249) · [第 15 条 · 条件权利行使](条文补录902.lean#L142) · [第 16 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [17](浙江省特种设备安全管理条例.lean#L26) · [第 18 条 · 同一事项中的两类活动记录](条文补录35001.lean#L10) · [第 19 条 · 义务](行为规范006.lean#L849) · [第 20 条 · 义务](行为规范006.lean#L853) · [第 21 条 · 法律行政法规转致](条文补录1001.lean#L1417) · [第 22 条 · 罚款区间](数值规则.lean#L1743) · [第 23 条 · 罚款区间](条文补录003.lean#L2121) · [第 24 条 · 罚款区间](条文补录003.lean#L2136) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L306) · [第 26 条 · 何时开始施行](条文补录14203.lean#L252) |
| [浙江省生态环境保护条例](原文/浙江省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc) | 69 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [第 2 条 · 地域和事项](条文补录302.lean#L880) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 4 条 · 义务](行为规范006.lean#L860) · [第 5 条 · 制度建立和完善分项核对](条文补录7201.lean#L311) · [第 6 条 · 村居委员会职责](条文补录702.lean#L612) · [第 7 条 · 义务](行为规范006.lean#L864) · [第 8 条 · 义务](行为规范006.lean#L868) · [第 9 条 · 义务](行为规范006.lean#L872) · [第 10 条 · 义务](行为规范006.lean#L876) · [第 11 条 · 义务](行为规范006.lean#L880) · [第 12 条 · 义务](行为规范006.lean#L884) · [第 13 条 · 义务](行为规范006.lean#L888) · [第 14 条 · 义务](行为规范006.lean#L892) · [第 15 条 · 义务](行为规范006.lean#L896) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1820) · [17](浙江省生态环境保护条例.lean#L11) · [第 18 条 · 列举情形之一](条文补录302.lean#L896) · [第 19 条 · 列举情形之一](条文补录302.lean#L915) · [20](浙江省生态环境保护条例.lean#L31) · [第 21 条 · 义务](行为规范006.lean#L900) · [第 22 条 · 规定要求核对](条文补录1401.lean#L1092) · [第 23 条 · 条件义务](条文补录402.lean#L1510) · [第 24 条 · 阶段义务](条文补录501.lean#L1224) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L1482) · [第 26 条 · 义务](行为规范006.lean#L904) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L1496) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L353) · [第 29 条 · 及时办理](条文补录1202.lean#L13) · [第 30 条 · 与字限定与同案行为核对](条文补录8101.lean#L296) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 32 条 · 义务](行为规范006.lean#L908) · [第 33 条 · 义务](行为规范006.lean#L912) · [第 34 条 · 义务](行为规范006.lean#L916) · [第 35 条 · 义务](行为规范006.lean#L920) · [第 36 条 · 义务](行为规范006.lean#L924) · [第 37 条 · 义务](行为规范006.lean#L928) · [第 38 条 · 义务](行为规范006.lean#L932) · [第 39 条 · 义务](行为规范006.lean#L936) · [第 40 条 · 义务](行为规范006.lean#L940) · [第 41 条 · 义务](行为规范006.lean#L944) · [第 42 条 · 义务](行为规范006.lean#L948) · [第 43 条 · 县级以上职责](条文补录702.lean#L625) · [第 44 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 45 条 · 鼓励事项](条文补录1501.lean#L1524) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 47 条 · 义务](行为规范006.lean#L952) · [第 48 条 · 义务](行为规范006.lean#L956) · [第 49 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 50 条 · 明示途径核对](条文补录2701.lean#L753) · [第 51 条 · 义务](行为规范006.lean#L960) · [第 52 条 · 义务](行为规范006.lean#L964) · [第 53 条 · 鼓励事项](条文补录1501.lean#L1538) · [第 54 条 · 条件义务](条文补录402.lean#L1523) · [第 55 条 · 可选委托、授权及邀请](条文补录3101.lean#L894) · [第 56 条 · 加强工作力度核对](条文补录2801.lean#L975) · [第 57 条 · 义务](行为规范006.lean#L968) · [第 58 条 · 义务](行为规范006.lean#L972) · [第 59 条 · 建立与健全事项](条文补录1601.lean#L1039) · [第 60 条 · 明示办理依据和办理记录](条文补录10901.lean#L420) · [第 61 条 · 条件许可行为](条文补录902.lean#L155) · [第 62 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 63 条 · 条件许可行为](条文补录902.lean#L168) · [第 64 条 · 法律行政法规转致](条文补录1001.lean#L1430) · [第 65 条 · 罚款区间](数值规则.lean#L1756) · [第 66 条 · 首项核对列明范围](条文补录17501.lean#L264) · [第 67 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L210) · [第 68 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L30) · [第 69 条 · 何时开始施行](条文补录14203.lean#L266) |
| [浙江省生活垃圾管理条例](原文/浙江省生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1406) · [第 2 条 · 地域和事项](条文补录302.lean#L934) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 4 条 · 义务](行为规范006.lean#L979) · [第 5 条 · 直接负责事项](条文补录801.lean#L1046) · [第 6 条 · 义务](行为规范006.lean#L983) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1040) · [第 8 条 · 义务](行为规范006.lean#L987) · [第 9 条 · 义务](行为规范006.lean#L991) · [第 10 条 · 义务](行为规范006.lean#L995) · [第 11 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [第 12 条 · 相邻行为分别核对义务与权利](条文补录17701.lean#L102) · [第 13 条 · 数量下限](条文补录102.lean#L225) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L926) · [第 15 条 · 分句条件义务](条文补录602.lean#L1262) · [第 16 条 · 义务](行为规范006.lean#L999) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L883) · [第 18 条 · 义务](行为规范006.lean#L1003) · [第 19 条 · 并列行为核对](条文补录2301.lean#L824) · [第 20 条 · 各级职责](条文补录702.lean#L638) · [第 21 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L371) · [第 24 条 · 县级以上职责](条文补录702.lean#L651) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 26 条 · 机构身份与可选事项记录](条文补录14809.lean#L28) · [27](浙江省生活垃圾管理条例.lean#L11) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1552) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 30 条 · 办理管理主体](条文补录2201.lean#L1026) · [第 31 条 · 分项义务](条文补录302.lean#L951) · [第 32 条 · 办理管理主体](条文补录2201.lean#L1039) · [第 33 条 · 分项义务](条文补录302.lean#L972) · [第 34 条 · 主体许可行为](条文补录902.lean#L181) · [35](浙江省生活垃圾管理条例.lean#L31) · [第 36 条 · 依指定依据办理](条文补录1202.lean#L26) · [第 37 条 · 乡镇和街道职责](条文补录702.lean#L664) · [第 38 条 · 分项义务](条文补录302.lean#L992) · [第 39 条 · 义务](行为规范006.lean#L1007) · [第 40 条 · 义务](行为规范006.lean#L1011) · [第 41 条 · 条件义务](条文补录402.lean#L1536) · [第 42 条 · 责任转致核对](条文补录3301.lean#L306) · [第 43 条 · 责令事项核对](条文补录2601.lean#L250) · [第 44 条 · 罚款区间](条文补录003.lean#L2152) · [第 45 条 · 罚款区间](条文补录003.lean#L2165) · [第 46 条 · 罚款区间](条文补录003.lean#L2178) · [第 47 条 · 罚款区间](数值规则.lean#L1769) · [第 48 条 · 处理依据转引核对](条文补录13701.lean#L497) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L417) · [第 50 条 · 同版术语与属类核对](条文补录10801.lean#L63) · [第 51 条 · 何时开始施行](条文补录14203.lean#L280) |
| [浙江省电力条例](原文/浙江省电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1421) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1105) · [第 4 条 · 义务](行为规范006.lean#L1018) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L941) · [第 6 条 · 加强工作](条文补录1701.lean#L701) · [第 7 条 · 义务](行为规范006.lean#L1022) · [第 8 条 · 义务](行为规范006.lean#L1026) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L1065) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L1006) · [第 12 条 · 义务](行为规范006.lean#L1030) · [第 13 条 · 义务](行为规范006.lean#L1034) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L766) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1312) · [第 17 条 · 事项发生阶段核对](条文补录7001.lean#L236) · [第 18 条 · 分句条件义务](条文补录602.lean#L1275) · [第 19 条 · 分句条件义务](条文补录602.lean#L1288) · [第 20 条 · 结合因素核对](条文补录3801.lean#L446) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L236) · [第 22 条 · 条件义务](条文补录402.lean#L1549) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L1332) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L1566) · [25](浙江省电力条例.lean#L11) · [第 26 条 · 义务](行为规范006.lean#L1038) · [第 27 条 · 义务](行为规范006.lean#L1042) · [第 28 条 · 条件下的义务与禁止](条文补录602.lean#L1301) · [第 29 条 · 义务](行为规范006.lean#L1046) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L1078) · [第 32 条 · 义务](行为规范006.lean#L1050) · [第 33 条 · 分句条件义务](条文补录602.lean#L1314) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L956) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 37 条 · 数量下限](条文补录102.lean#L238) · [第 38 条 · 条件许可行为](条文补录902.lean#L194) · [第 39 条 · 义务](行为规范006.lean#L1054) · [第 40 条 · 条件许可行为](条文补录902.lean#L207) · [第 41 条 · 周期办理](条文补录1202.lean#L39) · [第 42 条 · 义务](行为规范006.lean#L1058) · [第 43 条 · 义务](行为规范006.lean#L1062) · [第 44 条 · 义务](行为规范006.lean#L1066) · [第 45 条 · 义务](行为规范006.lean#L1070) · [第 46 条 · 义务](行为规范006.lean#L1074) · [第 47 条 · 数量上限](条文补录102.lean#L253) · [第 48 条 · 条件许可行为](条文补录902.lean#L220) · [49](浙江省电力条例.lean#L35) · [第 50 条 · 条件许可行为](条文补录902.lean#L233) · [第 51 条 · 逐项禁令核对](条文补录4301.lean#L252) · [第 52 条 · 工作日数余量](条文补录003.lean#L2192) · [第 53 条 · 阶段义务](条文补录501.lean#L1237) · [第 54 条 · 明列依据与办理记录核对](条文补录7401.lean#L971) · [第 55 条 · 所列节点之后的承办核对](条文补录10601.lean#L301) · [第 56 条 · 义务](行为规范006.lean#L1078) · [第 57 条 · 分句条件义务](条文补录602.lean#L1327) · [第 58 条 · 条件下的两项义务](条文补录602.lean#L1340) · [第 59 条 · 依指定依据办理](条文补录1202.lean#L52) · [第 60 条 · 条件义务](条文补录402.lean#L1562) · [第 61 条 · 义务](行为规范006.lean#L1082) · [第 62 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 63 条 · 阶段义务](条文补录501.lean#L1250) · [第 64 条 · 普遍禁止](条文补录702.lean#L677) · [第 65 条 · 条件许可行为](条文补录902.lean#L246) · [第 66 条 · 日数余量](条文补录003.lean#L2213) · [第 67 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 68 条 · 并列行为核对](条文补录2301.lean#L838) · [第 69 条 · 两项禁止](条文补录602.lean#L1353) · [第 70 条 · 条件义务](条文补录402.lean#L1575) · [第 71 条 · 立即办理](条文补录1202.lean#L65) · [第 72 条 · 分项禁止](条文补录302.lean#L1011) · [第 73 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L33) · [第 74 条 · 分句条件义务](条文补录602.lean#L1366) · [第 75 条 · 法律行政法规转致](条文补录1001.lean#L1443) · [第 76 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L407) · [第 77 条 · 罚款区间](条文补录003.lean#L2228) · [第 78 条 · 罚款区间](数值规则.lean#L1782) · [第 79 条 · 履职行为处分核对](条文补录3401.lean#L320) · [第 80 条 · 本法规术语与完整定义的双向比对](条文补录15007.lean#L12) · [第 81 条 · 何时开始施行](条文补录14203.lean#L294) |
| [浙江省电动自行车管理条例](原文/浙江省电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1436) · [第 2 条 · 地域和事项](条文补录302.lean#L1031) · [第 3 条 · 义务](行为规范006.lean#L1089) · [第 4 条 · 直接负责事项](条文补录801.lean#L1061) · [第 5 条 · 义务](行为规范006.lean#L1093) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L988) · [第 7 条 · 义务](行为规范006.lean#L1097) · [第 8 条 · 及时办理](条文补录1202.lean#L78) · [第 9 条 · 条件下的两项义务](条文补录602.lean#L1379) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 11 条 · 当场办理](条文补录1202.lean#L91) · [第 12 条 · 义务](行为规范006.lean#L1101) · [13](浙江省电动自行车管理条例.lean#L11) · [第 14 条 · 义务](行为规范006.lean#L1105) · [第 15 条 · 周期办理](条文补录1202.lean#L104) · [第 16 条 · 组织活动](条文补录1701.lean#L714) · [第 17 条 · 条件义务](条文补录402.lean#L1588) · [18](浙江省电动自行车管理条例.lean#L35) · [第 19 条 · 条件禁止](条文补录402.lean#L1601) · [第 20 条 · 前件合读与选择办理](条文补录15302.lean#L407) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L1052) · [第 22 条 · 法律行政法规转致](条文补录1001.lean#L1456) · [第 23 条 · 罚款区间](条文补录003.lean#L2241) · [第 24 条 · 罚款区间](数值规则.lean#L1795) · [第 25 条 · 罚款区间](条文补录003.lean#L2255) · [第 26 条 · 罚款区间](条文补录003.lean#L2268) · [第 27 条 · 罚款区间](条文补录003.lean#L2283) · [第 28 条 · 条件义务](条文补录402.lean#L1614) · [第 29 条 · 何时开始施行](条文补录003.lean#L2296) |
| [浙江省电子商务条例](原文/浙江省电子商务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L299) · [第 2 条 · 条件义务](条文补录402.lean#L1627) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L208) · [第 4 条 · 直接负责事项](条文补录801.lean#L1076) · [第 5 条 · 义务](行为规范007.lean#L12) · [第 6 条 · 义务](行为规范007.lean#L16) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1352) · [第 8 条 · 工作日数余量](条文补录003.lean#L2309) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L1372) · [第 10 条 · 义务](行为规范007.lean#L20) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L620) · [12](浙江省电子商务条例.lean#L11) · [第 13 条 · 条件义务](条文补录402.lean#L1640) · [第 14 条 · 禁止](行为规范007.lean#L24) · [第 15 条 · 所引规范类别与依据范围](条文补录31701.lean#L204) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1392) · [第 17 条 · 分句条件义务](条文补录602.lean#L1392) · [第 18 条 · 条件义务](条文补录402.lean#L1653) · [第 19 条 · 条件义务](条文补录402.lean#L1666) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1580) · [第 21 条 · 义务](行为规范007.lean#L28) · [第 22 条 · 明示义务主体与共同条件](条文补录27201.lean#L114) · [23](浙江省电子商务条例.lean#L42) · [第 24 条 · 罚款区间](条文补录003.lean#L2325) · [第 25 条 · 罚款区间](数值规则.lean#L1808) · [第 26 条 · 罚款区间](条文补录003.lean#L2338) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L515) · [第 28 条 · 罚款区间](条文补录003.lean#L2351) · [第 29 条 · 罚款区间](条文补录003.lean#L2365) · [第 30 条 · 罚款区间](条文补录003.lean#L2378) · [第 31 条 · 何时开始施行](条文补录003.lean#L2391) |
| [浙江省知识产权保护和促进条例](原文/浙江省知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1451) · [第 2 条 · 地域和事项](条文补录302.lean#L1048) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1118) · [第 4 条 · 义务](行为规范007.lean#L35) · [第 5 条 · 职责分工事项](条文补录801.lean#L1091) · [第 6 条 · 义务](行为规范007.lean#L39) · [第 7 条 · 义务](行为规范007.lean#L43) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L779) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 10 条 · 义务](行为规范007.lean#L47) · [第 11 条 · 分句条件义务](条文补录602.lean#L1405) · [第 12 条 · 层级履行核对](条文补录4701.lean#L103) · [第 13 条 · 义务](行为规范007.lean#L51) · [第 14 条 · 义务](行为规范007.lean#L55) · [第 15 条 · 义务](行为规范007.lean#L59) · [第 16 条 · 会同办理](条文补录1202.lean#L117) · [第 17 条 · 义务](行为规范007.lean#L63) · [第 18 条 · 义务](行为规范007.lean#L67) · [第 19 条 · 分句条件义务](条文补录602.lean#L1418) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L639) · [第 21 条 · 义务](行为规范007.lean#L71) · [第 22 条 · 义务](行为规范007.lean#L75) · [第 23 条 · 义务](行为规范007.lean#L79) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 26 条 · 清单许可适用](条文补录2001.lean#L349) · [第 27 条 · 日数余量](条文补录003.lean#L2404) · [第 28 条 · 并列三项任务](条文补录1101.lean#L1092) · [第 29 条 · 义务](行为规范007.lean#L83) · [30](浙江省知识产权保护和促进条例.lean#L11) · [第 31 条 · 期限余量](数值规则.lean#L1821) · [第 32 条 · 社会公开](条文补录1202.lean#L130) · [第 33 条 · 并列三项任务](条文补录1101.lean#L1105) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1118) · [第 35 条 · 条件下的两项义务](条文补录602.lean#L1431) · [第 36 条 · 条件下的两项义务](条文补录602.lean#L1444) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L1065) · [39](浙江省知识产权保护和促进条例.lean#L41) · [第 40 条 · 义务](行为规范007.lean#L87) · [第 41 条 · 义务](行为规范007.lean#L91) · [第 42 条 · 义务](行为规范007.lean#L95) · [第 43 条 · 义务](行为规范007.lean#L99) · [第 44 条 · 义务](行为规范007.lean#L103) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L692) · [第 46 条 · 义务](行为规范007.lean#L107) · [第 47 条 · 义务](行为规范007.lean#L111) · [第 48 条 · 义务](行为规范007.lean#L115) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 50 条 · 并列三项任务](条文补录1101.lean#L1131) · [第 51 条 · 法律行政法规转致](条文补录1001.lean#L1469) · [第 52 条 · 罚款区间](条文补录003.lean#L2421) · [第 53 条 · 罚款区间](条文补录003.lean#L2437) · [第 54 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L436) · [第 55 条 · 何时开始施行](条文补录003.lean#L2451) |
| [浙江省石油天然气管道建设和保护条例](原文/浙江省石油天然气管道建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1466) · [2](浙江省石油天然气管道建设和保护条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L431) · [第 4 条 · 义务](行为规范007.lean#L122) · [第 5 条 · 县级以上职责](条文补录702.lean#L690) · [第 6 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L78) · [第 7 条 · 条件义务](条文补录402.lean#L1679) · [第 8 条 · 分句条件义务](条文补录602.lean#L1457) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L1287) · [第 10 条 · 义务](行为规范007.lean#L126) · [第 11 条 · 规定要求核对](条文补录1401.lean#L1131) · [第 12 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 13 条 · 明示记载内容核对](条文补录3001.lean#L350) · [第 14 条 · 明列经办方与办理记录](条文补录12401.lean#L117) · [第 15 条 · 数量上限](条文补录102.lean#L264) · [16](浙江省石油天然气管道建设和保护条例.lean#L32) · [第 17 条 · 并列依据核对](条文补录2301.lean#L852) · [第 18 条 · 阶段义务](条文补录501.lean#L1263) · [第 19 条 · 条件禁止](条文补录402.lean#L1692) · [第 20 条 · 期限余量](数值规则.lean#L1835) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L986) · [第 22 条 · 义务](行为规范007.lean#L130) · [第 23 条 · 义务](行为规范007.lean#L134) · [第 24 条 · 义务](行为规范007.lean#L138) · [第 25 条 · 条件义务](条文补录402.lean#L1705) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 27 条 · 分句条件禁止](条文补录602.lean#L1470) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L709) · [第 29 条 · 提前量](条文补录102.lean#L284) · [第 30 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 31 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L589) · [第 32 条 · 条件义务](条文补录402.lean#L1718) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L726) · [第 34 条 · 义务](行为规范007.lean#L142) · [第 35 条 · 义务](行为规范007.lean#L146) · [第 36 条 · 义务](行为规范007.lean#L150) · [第 37 条 · 立即办理](条文补录1202.lean#L143) · [第 38 条 · 明确要求的前件与履行记录](条文补录17201.lean#L248) · [第 39 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 40 条 · 分句条件禁止](条文补录602.lean#L1483) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L1482) · [第 42 条 · 罚款区间](条文补录003.lean#L2464) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 44 条 · 罚款区间](条文补录003.lean#L2485) · [第 45 条 · 罚款区间](条文补录003.lean#L2498) · [第 46 条 · 罚款区间](条文补录003.lean#L2511) · [第 47 条 · 罚款区间](条文补录003.lean#L2524) · [第 48 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L425) · [第 49 条 · 任一情形](条文补录003.lean#L2539) · [第 50 条 · 首项核对列明范围](条文补录17501.lean#L285) · [第 51 条 · 何时开始施行](条文补录14203.lean#L308) |
| [浙江省矿产资源管理条例](原文/浙江省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1481) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L460) · [第 3 条 · 义务](行为规范007.lean#L157) · [第 4 条 · 规定要求核对](条文补录1401.lean#L1144) · [第 5 条 · 规划方案核对](条文补录1401.lean#L1157) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 7 条 · 县级以上职责](条文补录702.lean#L703) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L689) · [第 9 条 · 并列行为核对](条文补录2301.lean#L866) · [第 10 条 · 义务](行为规范007.lean#L161) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 12 条 · 协调关系核对](条文补录2701.lean#L792) · [第 13 条 · 条件下的义务与禁止](条文补录602.lean#L1496) · [第 14 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L93) · [第 15 条 · 明列经办方与办理记录](条文补录12401.lean#L132) · [第 16 条 · 适应关系核对](条文补录2701.lean#L805) · [第 17 条 · 义务](行为规范007.lean#L165) · [第 18 条 · 义务](行为规范007.lean#L169) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L760) · [第 21 条 · 经准许或通过后的事项时序](条文补录11201.lean#L212) · [第 22 条 · 选项和义务分句分别核对](条文补录10301.lean#L140) · [第 23 条 · 并列原则分项复核](条文补录5901.lean#L446) · [第 24 条 · 条件义务](条文补录402.lean#L1731) · [第 25 条 · 义务](行为规范007.lean#L173) · [第 26 条 · 分句条件义务](条文补录602.lean#L1509) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 28 条 · 分句条件义务](条文补录602.lean#L1522) · [第 29 条 · 义务](行为规范007.lean#L177) · [30](浙江省矿产资源管理条例.lean#L11) · [第 31 条 · 义务](行为规范007.lean#L181) · [第 32 条 · 实际情况和需要核对](条文补录7401.lean#L1001) · [第 33 条 · 会同分工核对](条文补录4401.lean#L124) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1313) · [35](浙江省矿产资源管理条例.lean#L39) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 37 条 · 处理依据转引核对](条文补录13701.lean#L533) · [第 38 条 · 罚款上限](条文补录102.lean#L300) · [第 39 条 · 责令事项及前提核对](条文补录13701.lean#L551) · [第 40 条 · 任一情形](条文补录003.lean#L2557) · [第 41 条 · 何时开始施行](条文补录14203.lean#L322) |
| [浙江省社会养老服务促进条例](原文/浙江省社会养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1496) · [第 2 条 · 地域和事项](条文补录302.lean#L1065) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 5 条 · 各级职责](条文补录702.lean#L716) · [第 6 条 · 县级以上职责](条文补录702.lean#L729) · [7](浙江省社会养老服务促进条例.lean#L11) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L922) · [第 9 条 · 直接负责事项](条文补录801.lean#L1106) · [第 10 条 · 义务](行为规范007.lean#L188) · [第 11 条 · 义务](行为规范007.lean#L192) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1594) · [第 13 条 · 村居委员会职责](条文补录702.lean#L742) · [第 14 条 · 条件义务](条文补录402.lean#L1744) · [第 15 条 · 义务](行为规范007.lean#L196) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 17 条 · 规划方案核对](条文补录1401.lean#L1170) · [第 18 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L156) · [第 19 条 · 义务](行为规范007.lean#L200) · [第 20 条 · 规定要求核对](条文补录1401.lean#L1183) · [第 21 条 · 义务](行为规范007.lean#L204) · [第 22 条 · 义务](行为规范007.lean#L208) · [第 23 条 · 义务](行为规范007.lean#L212) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L1078) · [第 25 条 · 并列义务](条文补录402.lean#L1757) · [第 26 条 · 条件义务](条文补录402.lean#L1770) · [第 27 条 · 义务](行为规范007.lean#L216) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L658) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 30 条 · 义务](行为规范007.lean#L220) · [第 31 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L126) · [第 32 条 · 义务](行为规范007.lean#L224) · [第 33 条 · 义务](行为规范007.lean#L228) · [第 34 条 · 义务](行为规范007.lean#L232) · [第 35 条 · 义务](行为规范007.lean#L236) · [第 36 条 · 义务](行为规范007.lean#L240) · [第 37 条 · 义务](行为规范007.lean#L244) · [第 38 条 · 义务](行为规范007.lean#L248) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L1016) · [第 40 条 · 义务](行为规范007.lean#L252) · [第 41 条 · 义务](行为规范007.lean#L256) · [第 42 条 · 可选办理方式](条文补录3101.lean#L908) · [第 43 条 · 可选办理方式](条文补录3101.lean#L922) · [第 44 条 · 义务](行为规范007.lean#L260) · [第 45 条 · 义务](行为规范007.lean#L264) · [第 46 条 · 义务](行为规范007.lean#L268) · [47](浙江省社会养老服务促进条例.lean#L28) · [第 48 条 · 义务](行为规范007.lean#L272) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 50 条 · 义务](行为规范007.lean#L276) · [第 51 条 · 明示主体的整句履行义务](条文补录14901.lean#L249) · [第 52 条 · 法律行政法规转致](条文补录1001.lean#L1495) · [第 53 条 · 罚款区间](数值规则.lean#L1849) · [第 54 条 · 倍数罚款](条文补录102.lean#L311) · [第 55 条 · 任一情形](条文补录003.lean#L2576) · [第 56 条 · 何时开始施行](条文补录14203.lean#L336) |
| [浙江省社会救助条例](原文/浙江省社会救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1511) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L677) · [第 3 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 4 条 · 县级以上职责](条文补录702.lean#L755) · [第 5 条 · 义务](行为规范007.lean#L283) · [第 6 条 · 乡镇和街道职责](条文补录702.lean#L768) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1608) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L326) · [9](浙江省社会救助条例.lean#L11) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L129) · [第 11 条 · 工作日数余量](条文补录004.lean#L14) · [第 12 条 · 本地机关的归属和特定职务](条文补录31401.lean#L121) · [第 13 条 · 可选申请及提议](条文补录3101.lean#L936) · [第 14 条 · 未满周岁](条文补录102.lean#L325) · [第 15 条 · 分句条件义务](条文补录602.lean#L1535) · [第 16 条 · 主体许可行为](条文补录902.lean#L259) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L341) · [第 18 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L153) · [第 19 条 · 可选行为记录](条文补录9901.lean#L620) · [第 20 条 · 并列义务](条文补录402.lean#L1783) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L777) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 23 条 · 前件合读与选择办理](条文补录15302.lean#L425) · [第 24 条 · 义务](行为规范007.lean#L287) · [第 25 条 · 义务](行为规范007.lean#L291) · [第 26 条 · 教育救助对象的两条路径](条文补录38203.lean#L7) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L1091) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L678) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L372) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 31 条 · 阶段义务](条文补录501.lean#L1276) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 33 条 · 就业救助中的家庭与劳动条件](条文补录38204.lean#L7) · [第 34 条 · 明示途径核对](条文补录2701.lean#L818) · [第 35 条 · 并列行为核对](条文补录2301.lean#L880) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L387) · [第 38 条 · 任一情形](条文补录004.lean#L29) · [39](浙江省社会救助条例.lean#L28) · [第 40 条 · 条件许可行为](条文补录902.lean#L272) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L264) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L402) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1622) · [第 44 条 · 县级以上职责](条文补录702.lean#L781) · [第 45 条 · 义务](行为规范007.lean#L295) · [第 46 条 · 义务](行为规范007.lean#L299) · [第 47 条 · 义务](行为规范007.lean#L303) · [第 48 条 · 及时办理](条文补录1202.lean#L156) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 50 条 · 义务](行为规范007.lean#L307) · [第 51 条 · 列举情形之一](条文补录302.lean#L1082) · [第 52 条 · 义务](行为规范007.lean#L311) · [第 53 条 · 阶段义务](条文补录501.lean#L1289) · [第 54 条 · 乡镇和街道职责](条文补录702.lean#L794) · [第 55 条 · 前件合读与履行义务](条文补录15302.lean#L443) · [第 56 条 · 义务分支的明文例外](条文补录11501.lean#L84) · [第 57 条 · 义务](行为规范007.lean#L315) · [第 58 条 · 期限余量](数值规则.lean#L1867) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L1508) · [第 60 条 · 列举情形择一核对](条文补录4201.lean#L431) · [第 61 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L443) · [第 62 条 · 许可条件与依据](条文补录2101.lean#L1104) · [第 63 条 · 何时开始施行](条文补录14203.lean#L350) |
| [浙江省禁毒条例](原文/浙江省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b) | 54 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L119) · [第 2 条 · 义务](行为规范007.lean#L322) · [第 3 条 · 分项义务](条文补录302.lean#L1103) · [第 4 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [第 5 条 · 义务](行为规范007.lean#L326) · [第 6 条 · 义务](行为规范007.lean#L330) · [第 7 条 · 义务](行为规范007.lean#L334) · [第 8 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L96) · [第 9 条 · 单独分句中的履行义务](条文补录16401.lean#L389) · [第 10 条 · 义务](行为规范007.lean#L338) · [第 11 条 · 义务](行为规范007.lean#L342) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L1117) · [13](浙江省禁毒条例.lean#L11) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L164) · [第 15 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L181) · [第 16 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L24) · [第 17 条 · 日数余量](条文补录004.lean#L46) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 19 条 · 日数余量](条文补录004.lean#L63) · [第 20 条 · 义务](行为规范007.lean#L346) · [第 21 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L198) · [第 22 条 · 明确要求的前件与履行记录](条文补录17201.lean#L266) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 24 条 · 禁止](行为规范007.lean#L350) · [第 25 条 · 义务](行为规范007.lean#L354) · [第 26 条 · 义务](行为规范007.lean#L358) · [第 27 条 · 义务](行为规范007.lean#L362) · [第 28 条 · 条件许可行为](条文补录902.lean#L285) · [第 29 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 30 条 · 分句条件义务](条文补录602.lean#L1548) · [第 31 条 · 条件义务](条文补录402.lean#L1796) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 33 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L93) · [第 34 条 · 义务](行为规范007.lean#L366) · [第 35 条 · 期限余量](数值规则.lean#L1882) · [第 36 条 · 分句前提与独立义务核查](条文补录19701.lean#L130) · [第 37 条 · 完整引文语境下的选择办理](条文补录17801.lean#L173) · [第 38 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L147) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [40](浙江省禁毒条例.lean#L29) · [第 41 条 · 义务](行为规范007.lean#L370) · [第 42 条 · 义务](行为规范007.lean#L374) · [第 43 条 · 分句条件义务](条文补录602.lean#L1561) · [第 44 条 · 许可条件与方式](条文补录2101.lean#L1117) · [第 45 条 · 乡镇和街道职责](条文补录702.lean#L807) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L1521) · [第 47 条 · 罚款区间](条文补录004.lean#L77) · [第 48 条 · 罚款区间](条文补录004.lean#L90) · [第 49 条 · 罚款区间](条文补录004.lean#L103) · [第 50 条 · 罚款区间](条文补录004.lean#L116) · [第 51 条 · 罚款区间](条文补录004.lean#L133) · [第 52 条 · 罚款区间](条文补录004.lean#L146) · [第 53 条 · 罚款区间](条文补录004.lean#L160) · [第 54 条 · 何时开始施行](条文补录14401.lean#L84) |
| [浙江省科学技术普及条例](原文/浙江省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1526) · [第 2 条 · 地域和事项](条文补录302.lean#L1126) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L232) · [第 4 条 · 义务](行为规范001.lean#L982) · [第 5 条 · 鼓励事项](条文补录1501.lean#L1636) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L935) · [第 7 条 · 义务](行为规范001.lean#L986) · [第 8 条 · 义务](行为规范001.lean#L990) · [第 9 条 · 义务](行为规范001.lean#L994) · [第 10 条 · 义务](行为规范001.lean#L998) · [第 11 条 · 义务](行为规范001.lean#L1002) · [第 12 条 · 义务](行为规范001.lean#L1006) · [第 13 条 · 义务](行为规范001.lean#L1010) · [第 14 条 · 义务](行为规范001.lean#L1014) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L948) · [第 16 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L1130) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L702) · [第 19 条 · 义务](行为规范001.lean#L1018) · [第 20 条 · 会同办理](条文补录1202.lean#L169) · [第 21 条 · 义务](行为规范001.lean#L1022) · [第 22 条 · 义务](行为规范001.lean#L1026) · [第 23 条 · 支持事项](条文补录1501.lean#L1650) · [第 24 条 · 义务](行为规范001.lean#L1030) · [25](浙江省科学技术普及条例.lean#L11) · [第 26 条 · 及时办理](条文补录1202.lean#L182) · [第 27 条 · 分句条件义务](条文补录602.lean#L1574) · [第 28 条 · 义务](行为规范001.lean#L1034) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 30 条 · 县级以上职责](条文补录702.lean#L820) · [第 31 条 · 义务](行为规范001.lean#L1038) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 33 条 · 义务](行为规范001.lean#L1042) · [第 34 条 · 明确事项核对](条文补录3001.lean#L363) · [第 35 条 · 结合特定情况办理](条文补录1801.lean#L961) · [第 36 条 · 许可条件与方式](条文补录2101.lean#L1130) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1609) · [39](浙江省科学技术普及条例.lean#L29) · [第 40 条 · 义务](行为规范001.lean#L1046) · [第 41 条 · 义务](行为规范001.lean#L1050) · [第 42 条 · 主体许可行为](条文补录902.lean#L298) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L1678) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 46 条 · 义务](行为规范001.lean#L1054) · [第 47 条 · 义务](行为规范001.lean#L1058) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 50 条 · 义务](行为规范001.lean#L1062) · [第 51 条 · 义务](行为规范001.lean#L1066) · [第 52 条 · 义务](行为规范001.lean#L1070) · [第 53 条 · 前件合读与履行义务](条文补录15302.lean#L461) · [第 54 条 · 何时开始施行](条文补录14203.lean#L364) |
| [浙江省科学技术进步条例](原文/浙江省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1541) · [第 2 条 · 地域和事项](条文补录302.lean#L1143) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L696) · [第 4 条 · 义务](行为规范007.lean#L381) · [第 5 条 · 直接负责事项](条文补录801.lean#L1121) · [第 6 条 · 义务](行为规范007.lean#L385) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L876) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L356) · [第 9 条 · 县级以上职责](条文补录702.lean#L833) · [第 10 条 · 义务](行为规范007.lean#L389) · [第 11 条 · 会同办理](条文补录1202.lean#L195) · [第 12 条 · 义务](行为规范007.lean#L393) · [第 13 条 · 支持职责核对](条文补录2801.lean#L1001) · [第 14 条 · 义务](行为规范007.lean#L397) · [15](浙江省科学技术进步条例.lean#L11) · [第 16 条 · 制度建立和完善分项核对](条文补录7201.lean#L371) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L479) · [第 19 条 · 义务](行为规范007.lean#L401) · [第 20 条 · 义务](行为规范007.lean#L405) · [21](浙江省科学技术进步条例.lean#L37) · [第 22 条 · 义务](行为规范007.lean#L409) · [第 23 条 · 义务](行为规范007.lean#L413) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L831) · [第 25 条 · 义务](行为规范007.lean#L417) · [第 26 条 · 义务](行为规范007.lean#L421) · [第 27 条 · 义务](行为规范007.lean#L425) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1196) · [第 29 条 · 支持职责核对](条文补录2801.lean#L1014) · [第 30 条 · 义务](行为规范007.lean#L429) · [第 31 条 · 义务](行为规范007.lean#L433) · [第 32 条 · 义务](行为规范007.lean#L437) · [第 33 条 · 义务](行为规范007.lean#L441) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L417) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [第 36 条 · 义务](行为规范007.lean#L445) · [第 37 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L62) · [第 38 条 · 义务](行为规范007.lean#L449) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L974) · [第 40 条 · 义务](行为规范007.lean#L453) · [第 41 条 · 义务](行为规范007.lean#L457) · [第 42 条 · 义务](行为规范007.lean#L461) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L1143) · [第 44 条 · 义务](行为规范007.lean#L465) · [第 45 条 · 将字限定与同案行为核对](条文补录8101.lean#L311) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L497) · [第 48 条 · 义务](行为规范007.lean#L469) · [第 49 条 · 义务](行为规范007.lean#L473) · [第 50 条 · 义务](行为规范007.lean#L477) · [第 51 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 52 条 · 并列行为核对](条文补录2301.lean#L894) · [第 53 条 · 多项原则分项复核](条文补录5901.lean#L461) · [第 54 条 · 并列义务](条文补录402.lean#L1809) · [第 55 条 · 义务](行为规范007.lean#L481) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L844) · [第 57 条 · 义务](行为规范007.lean#L485) · [第 58 条 · 义务](行为规范007.lean#L489) · [第 59 条 · 义务](行为规范007.lean#L493) · [第 60 条 · 前件合读与履行义务](条文补录15302.lean#L515) · [第 61 条 · 义务](行为规范007.lean#L497) · [第 62 条 · 义务](行为规范007.lean#L501) · [第 63 条 · 义务](行为规范007.lean#L505) · [第 64 条 · 义务](行为规范007.lean#L509) · [第 65 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 66 条 · 支持事项](条文补录1501.lean#L1692) · [第 67 条 · 义务](行为规范007.lean#L513) · [第 68 条 · 义务](行为规范007.lean#L517) · [第 69 条 · 可选办理方式](条文补录3101.lean#L950) · [第 70 条 · 义务](行为规范007.lean#L521) · [第 71 条 · 义务](行为规范007.lean#L525) · [第 72 条 · 义务](行为规范007.lean#L529) · [第 73 条 · 义务](行为规范007.lean#L533) · [第 74 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L171) · [第 75 条 · 法律行政法规转致](条文补录1001.lean#L1534) · [第 76 条 · 履职行为处分核对](条文补录3401.lean#L334) · [第 77 条 · 列举情形之一](条文补录302.lean#L1159) · [第 78 条 · 任一情形](条文补录004.lean#L173) · [第 79 条 · 明列经办方与办理记录](条文补录12401.lean#L147) · [第 80 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 81 条 · 何时开始施行](条文补录004.lean#L191) |
| [浙江省粮食安全保障条例](原文/浙江省粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1556) · [第 2 条 · 地域和事项](条文补录302.lean#L1181) · [第 3 条 · 逐年办理](条文补录1202.lean#L208) · [第 4 条 · 直接负责事项](条文补录801.lean#L1136) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L846) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 7 条 · 义务](行为规范007.lean#L540) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [9](浙江省粮食安全保障条例.lean#L11) · [第 10 条 · 两项禁止](条文补录602.lean#L1587) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L623) · [第 12 条 · 义务](行为规范007.lean#L544) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1706) · [第 14 条 · 义务](行为规范007.lean#L548) · [第 15 条 · 县级以上职责](条文补录702.lean#L859) · [第 16 条 · 义务](行为规范007.lean#L552) · [第 17 条 · 决定审批主体](条文补录2201.lean#L1052) · [第 18 条 · 义务](行为规范007.lean#L556) · [第 19 条 · 标准规范核对](条文补录1401.lean#L1196) · [第 20 条 · 阶段义务](条文补录501.lean#L1302) · [第 21 条 · 批准或同意等前提](条文补录501.lean#L1315) · [第 22 条 · 报批后两项程序核对](条文补录4501.lean#L142) · [第 23 条 · 义务](行为规范007.lean#L560) · [第 24 条 · 义务](行为规范007.lean#L564) · [第 25 条 · 分项义务](条文补录302.lean#L1199) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L857) · [第 27 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L189) · [第 28 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L114) · [第 29 条 · 分项禁止](条文补录302.lean#L1218) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1720) · [第 31 条 · 义务](行为规范007.lean#L568) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L1143) · [33](浙江省粮食安全保障条例.lean#L26) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L1156) · [第 35 条 · 义务](行为规范007.lean#L572) · [第 36 条 · 义务](行为规范007.lean#L576) · [第 37 条 · 义务](行为规范007.lean#L580) · [第 38 条 · 义务](行为规范007.lean#L584) · [第 39 条 · 可选决策程序](条文补录3101.lean#L964) · [第 40 条 · 义务](行为规范007.lean#L588) · [第 41 条 · 义务](行为规范007.lean#L592) · [第 42 条 · 制定编制主体](条文补录2201.lean#L1065) · [第 43 条 · 条件义务](条文补录402.lean#L1822) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L533) · [第 45 条 · 行动与明示依据核对](条文补录2501.lean#L715) · [第 46 条 · 义务](行为规范007.lean#L596) · [第 47 条 · 按明文援引核对办理](条文补录9401.lean#L696) · [第 48 条 · 义务](行为规范007.lean#L600) · [第 49 条 · 义务](行为规范007.lean#L604) · [第 50 条 · 法律行政法规转致](条文补录1001.lean#L1547) · [第 51 条 · 任一情形](条文补录004.lean#L204) · [第 52 条 · 任一情形](条文补录004.lean#L221) · [第 53 条 · 罚款区间](数值规则.lean#L1895) · [第 54 条 · 直接适用与事项核对](条文补录8501.lean#L333) · [第 55 条 · 完整前件与适用依据分支](条文补录13201.lean#L317) · [第 56 条 · 何时开始施行](条文补录004.lean#L241) |
| [浙江省精神卫生条例](原文/浙江省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1571) · [第 2 条 · 地域和事项](条文补录302.lean#L1239) · [第 3 条 · 义务](行为规范007.lean#L611) · [第 4 条 · 职责分工事项](条文补录801.lean#L1151) · [5](浙江省精神卫生条例.lean#L11) · [第 6 条 · 义务](行为规范007.lean#L615) · [第 7 条 · 义务](行为规范007.lean#L619) · [第 8 条 · 义务](行为规范007.lean#L623) · [第 9 条 · 义务](行为规范007.lean#L627) · [第 10 条 · 义务](行为规范007.lean#L631) · [第 11 条 · 义务](行为规范007.lean#L635) · [第 12 条 · 义务](行为规范007.lean#L639) · [13](浙江省精神卫生条例.lean#L28) · [第 14 条 · 义务](行为规范007.lean#L643) · [第 15 条 · 县级以上职责](条文补录702.lean#L872) · [第 16 条 · 乡镇和街道职责](条文补录702.lean#L885) · [第 17 条 · 分句条件义务](条文补录602.lean#L1600) · [第 18 条 · 义务](行为规范007.lean#L647) · [第 19 条 · 义务](行为规范007.lean#L651) · [第 20 条 · 条件义务](条文补录403.lean#L15) · [第 21 条 · 义务](行为规范007.lean#L655) · [第 22 条 · 义务](行为规范007.lean#L659) · [第 23 条 · 义务](行为规范007.lean#L663) · [第 24 条 · 依指定依据办理](条文补录1202.lean#L221) · [第 25 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L207) · [第 26 条 · 分项义务](条文补录302.lean#L1255) · [第 27 条 · 明示途径核对](条文补录2701.lean#L870) · [第 28 条 · 县级以上职责](条文补录702.lean#L898) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L1560) · [第 30 条 · 何时开始施行](条文补录004.lean#L254) |
| [浙江省红十字会条例](原文/浙江省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L354) · [第 2 条 · 地域和事项](条文补录302.lean#L1277) · [第 3 条 · 转引依据与办理记录](条文补录13501.lean#L154) · [第 4 条 · 义务](行为规范001.lean#L1077) · [第 5 条 · 逐年活动所在周核对](条文补录11301.lean#L41) · [第 6 条 · 推动职责核对](条文补录2801.lean#L1027) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L1169) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L1040) · [9](浙江省红十字会条例.lean#L11) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L715) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L284) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L1156) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L1169) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L1182) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L551) · [第 17 条 · 组织开展职责核对](条文补录2801.lean#L1053) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L1195) · [第 19 条 · 各级职责](条文补录702.lean#L911) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L715) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L1208) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L1066) · [第 23 条 · 普遍禁止](条文补录702.lean#L924) · [第 24 条 · 义务](行为规范001.lean#L1081) · [第 25 条 · 县级以上职责](条文补录702.lean#L937) · [第 26 条 · 一致关系核对](条文补录2701.lean#L883) · [第 27 条 · 义务](行为规范001.lean#L1085) · [第 28 条 · 义务](行为规范001.lean#L1089) · [第 29 条 · 义务](行为规范001.lean#L1093) · [第 30 条 · 义务](行为规范001.lean#L1097) · [第 31 条 · 义务](行为规范001.lean#L1101) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L266) · [第 33 条 · 义务](行为规范001.lean#L1105) · [第 34 条 · 县级以上职责](条文补录702.lean#L950) · [第 35 条 · 义务](行为规范001.lean#L1109) · [第 36 条 · 明确转引的办理依据及事项](条文补录21601.lean#L74) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1734) · [第 38 条 · 适用语境与选择办理](条文补录13801.lean#L640) · [第 39 条 · 两项禁止](条文补录602.lean#L1613) · [第 40 条 · 监督主体与受监督对象](条文补录23201.lean#L71) · [第 41 条 · 周期办理](条文补录1202.lean#L234) · [第 42 条 · 并列行为核对](条文补录2301.lean#L908) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L1221) · [44](浙江省红十字会条例.lean#L26) · [第 45 条 · 周期办理](条文补录1202.lean#L247) · [第 46 条 · 权利行使正反记录核对](条文补录9701.lean#L1412) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L1573) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L445) · [第 49 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L155) · [第 50 条 · 何时开始施行](条文补录14203.lean#L378) |
| [浙江省红色资源保护传承条例](原文/浙江省红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63) | 53 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L284) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L320) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L794) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L476) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L278) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L432) · [第 8 条 · 制度建设动作核对](条文补录15008.lean#L11) · [第 9 条 · 义务](行为规范007.lean#L670) · [第 10 条 · 授权范围和办理记录](条文补录10901.lean#L437) · [第 11 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L386) · [13](浙江省红色资源保护传承条例.lean#L11) · [第 14 条 · 义务](行为规范007.lean#L674) · [第 15 条 · 义务](行为规范007.lean#L678) · [第 16 条 · 普遍禁止](条文补录702.lean#L963) · [第 17 条 · 义务](行为规范007.lean#L682) · [第 18 条 · 阶段义务](条文补录501.lean#L1328) · [第 19 条 · 义务](行为规范007.lean#L686) · [第 20 条 · 条件义务](条文补录403.lean#L28) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L539) · [第 22 条 · 清单职责适用](条文补录2001.lean#L363) · [第 23 条 · 前件合读与选择办理](条文补录15302.lean#L569) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L1352) · [第 25 条 · 分句条件义务](条文补录602.lean#L1626) · [26](浙江省红色资源保护传承条例.lean#L46) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L734) · [第 28 条 · 加强工作](条文补录1701.lean#L727) · [第 29 条 · 义务](行为规范007.lean#L690) · [第 30 条 · 义务](行为规范007.lean#L694) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1748) · [第 32 条 · 列明手段与对应事项核对](条文补录9001.lean#L161) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L587) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L1031) · [第 35 条 · 鼓励事项](条文补录1501.lean#L1762) · [第 36 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 37 条 · 义务](行为规范007.lean#L698) · [第 38 条 · 各级职责](条文补录702.lean#L976) · [第 39 条 · 义务](行为规范007.lean#L702) · [第 40 条 · 义务](行为规范007.lean#L706) · [第 41 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 43 条 · 义务](行为规范007.lean#L710) · [第 44 条 · 义务](行为规范007.lean#L714) · [第 45 条 · 义务](行为规范007.lean#L718) · [第 46 条 · 义务](行为规范007.lean#L722) · [第 47 条 · 及时办理](条文补录1202.lean#L260) · [第 48 条 · 加强工作](条文补录1701.lean#L740) · [第 49 条 · 可选申请及提议](条文补录3101.lean#L978) · [第 50 条 · 法律行政法规转致](条文补录1001.lean#L1586) · [第 51 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L461) · [第 52 条 · 罚款区间](数值规则.lean#L1908) · [第 53 条 · 何时开始施行](条文补录004.lean#L267) |
| [浙江省统计工作监督管理条例](原文/浙江省统计工作监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1) | 17 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L1586) · [第 2 条 · 完整引文语境下的行使权利](条文补录17801.lean#L191) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1432) · [第 4 条 · 义务](行为规范002.lean#L12) · [第 5 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L107) · [第 6 条 · 义务](行为规范002.lean#L16) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [8](浙江省统计工作监督管理条例.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L20) · [第 10 条 · 义务](行为规范002.lean#L24) · [第 11 条 · 义务](行为规范002.lean#L28) · [第 12 条 · 阶段义务](条文补录501.lean#L1341) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L1182) · [第 14 条 · 法律行政法规转致](条文补录1001.lean#L1599) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L1639) · [16](浙江省统计工作监督管理条例.lean#L36) · [第 17 条 · 何时开始施行](条文补录14203.lean#L392) |
| [浙江省综合行政执法条例](原文/浙江省综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1601) · [第 2 条 · 地域和事项](条文补录302.lean#L1293) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1452) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L733) · [第 5 条 · 义务](行为规范002.lean#L35) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L751) · [第 7 条 · 义务](行为规范002.lean#L39) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L896) · [第 9 条 · 编制文件](条文补录1601.lean#L1234) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1472) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 12 条 · 清单职责适用](条文补录2001.lean#L377) · [第 13 条 · 列举情形之一](条文补录302.lean#L1310) · [第 14 条 · 制定文件](条文补录1601.lean#L1247) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L1260) · [16](浙江省综合行政执法条例.lean#L11) · [第 17 条 · 及时办理](条文补录1202.lean#L273) · [第 18 条 · 可选事项正反记录核对](条文补录9701.lean#L1492) · [第 19 条 · 义务](行为规范002.lean#L43) · [第 20 条 · 义务](行为规范002.lean#L47) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L1512) · [第 22 条 · 义务](行为规范002.lean#L51) · [第 23 条 · 义务](行为规范002.lean#L55) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L1195) · [第 25 条 · 义务](行为规范002.lean#L59) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L909) · [第 27 条 · 并列四项任务](条文补录1101.lean#L1235) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L987) · [第 29 条 · 依规办理核对](条文补录3801.lean#L474) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1776) · [第 31 条 · 义务](行为规范002.lean#L63) · [第 32 条 · 义务](行为规范002.lean#L67) · [第 33 条 · 普遍禁止](条文补录702.lean#L989) · [第 34 条 · 义务](行为规范002.lean#L71) · [第 35 条 · 义务](行为规范002.lean#L75) · [36](浙江省综合行政执法条例.lean#L27) · [第 37 条 · 义务](行为规范002.lean#L79) · [第 38 条 · 何时开始施行](条文补录14203.lean#L406) |
| [浙江省绿色低碳转型促进条例](原文/浙江省绿色低碳转型促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1616) · [第 2 条 · 地域和事项](条文补录302.lean#L1330) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L491) · [第 4 条 · 义务](行为规范002.lean#L86) · [第 5 条 · 义务](行为规范002.lean#L90) · [第 6 条 · 加强工作](条文补录1701.lean#L753) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L447) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L268) · [第 10 条 · 义务](行为规范002.lean#L94) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L728) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1248) · [第 13 条 · 义务](行为规范002.lean#L98) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 15 条 · 义务](行为规范002.lean#L102) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L811) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L922) · [第 19 条 · 义务](行为规范002.lean#L106) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L1000) · [第 21 条 · 义务](行为规范002.lean#L110) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 23 条 · 列明手段与对应事项核对](条文补录9001.lean#L176) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1790) · [第 26 条 · 县级以上职责](条文补录702.lean#L1002) · [第 27 条 · 义务](行为规范002.lean#L114) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L1013) · [第 29 条 · 并列六项任务](条文补录1101.lean#L1274) · [第 30 条 · 义务](行为规范002.lean#L118) · [第 31 条 · 县级以上职责](条文补录702.lean#L1015) · [第 32 条 · 义务](行为规范002.lean#L122) · [33](浙江省绿色低碳转型促进条例.lean#L11) · [第 34 条 · 义务](行为规范002.lean#L126) · [第 35 条 · 义务](行为规范002.lean#L130) · [第 36 条 · 依指定依据办理](条文补录1202.lean#L286) · [第 37 条 · 会同办理义务核对](条文补录4401.lean#L140) · [第 38 条 · 义务](行为规范002.lean#L134) · [第 39 条 · 加强工作](条文补录1701.lean#L766) · [第 40 条 · 义务](行为规范002.lean#L138) · [第 41 条 · 鼓励事项](条文补录1501.lean#L1804) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 43 条 · 会同办理义务核对](条文补录4401.lean#L156) · [第 44 条 · 义务](行为规范002.lean#L142) · [第 45 条 · 义务](行为规范002.lean#L146) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1818) · [48](浙江省绿色低碳转型促进条例.lean#L31) · [第 49 条 · 义务](行为规范002.lean#L150) · [第 50 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L92) · [第 51 条 · 依明示要求办理](条文补录1801.lean#L1026) · [第 52 条 · 何时开始施行](条文补录14203.lean#L420) |
| [浙江省绿色建筑条例](原文/浙江省绿色建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1631) · [第 2 条 · 地域和事项](条文补录302.lean#L1346) · [第 3 条 · 义务](行为规范007.lean#L729) · [第 4 条 · 直接负责事项](条文补录801.lean#L1166) · [第 5 条 · 义务](行为规范007.lean#L733) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L1532) · [7](浙江省绿色建筑条例.lean#L11) · [第 8 条 · 会同办理](条文补录1202.lean#L299) · [第 9 条 · 登记备案要求](条文补录2401.lean#L375) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L769) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L935) · [第 12 条 · 明确事项核对](条文补录3001.lean#L376) · [第 13 条 · 期限余量](数值规则.lean#L1921) · [第 14 条 · 分句条件禁止](条文补录602.lean#L1652) · [第 15 条 · 义务](行为规范007.lean#L737) · [第 16 条 · 条件禁止](条文补录403.lean#L41) · [第 17 条 · 条件义务](条文补录403.lean#L54) · [18](浙江省绿色建筑条例.lean#L31) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 20 条 · 分项义务](条文补录302.lean#L1364) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L623) · [第 22 条 · 义务](行为规范007.lean#L741) · [第 23 条 · 义务](行为规范007.lean#L745) · [第 24 条 · 义务](行为规范007.lean#L749) · [第 25 条 · 县级以上职责](条文补录702.lean#L1028) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1832) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L1552) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L787) · [第 29 条 · 依规办理核对](条文补录3801.lean#L488) · [第 30 条 · 推进职责核对](条文补录2801.lean#L1079) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L1572) · [第 32 条 · 依指定依据办理](条文补录1202.lean#L312) · [第 33 条 · 义务](行为规范007.lean#L753) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L1846) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 37 条 · 县级以上职责](条文补录702.lean#L1041) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L828) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1860) · [第 40 条 · 鼓励事项](条文补录1501.lean#L1874) · [第 41 条 · 标准规范核对](条文补录1401.lean#L1209) · [第 42 条 · 县级以上职责](条文补录702.lean#L1054) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L1612) · [第 44 条 · 罚款区间](条文补录004.lean#L280) · [第 45 条 · 任一情形](条文补录004.lean#L293) · [第 46 条 · 罚款区间](条文补录004.lean#L309) · [第 47 条 · 罚款区间](条文补录004.lean#L322) · [第 48 条 · 罚款区间](条文补录004.lean#L335) · [第 49 条 · 履职行为处分核对](条文补录3401.lean#L348) · [第 50 条 · 文内指定范围与直接适用](条文补录21301.lean#L39) · [第 51 条 · 转引依据与办理记录](条文补录13501.lean#L170) · [第 52 条 · 何时开始施行](条文补录14203.lean#L434) |
| [浙江省职工基本养老保险条例](原文/浙江省职工基本养老保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1646) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L334) · [第 3 条 · 适应关系核对](条文补录2701.lean#L948) · [第 4 条 · 按明文援引核对办理](条文补录9401.lean#L753) · [第 5 条 · 义务](行为规范007.lean#L760) · [第 6 条 · 直接负责事项](条文补录801.lean#L1181) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1888) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L580) · [第 9 条 · 决定审批主体](条文补录2201.lean#L1078) · [第 10 条 · 比例上限](条文补录102.lean#L338) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L1208) · [第 12 条 · 日数余量](条文补录004.lean#L349) · [第 13 条 · 义务](行为规范007.lean#L764) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L620) · [15](浙江省职工基本养老保险条例.lean#L11) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L318) · [第 17 条 · 期限余量](数值规则.lean#L1936) · [第 18 条 · 制定编制主体](条文补录2201.lean#L1091) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L1592) · [第 21 条 · 按时办理](条文补录1202.lean#L325) · [第 22 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L143) · [第 23 条 · 分句明示机构与承办事项](条文补录16201.lean#L226) · [第 24 条 · 养老个人账户比例与来源](条文补录37001.lean#L6) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L232) · [26](浙江省职工基本养老保险条例.lean#L34) · [第 27 条 · 办理事项与权限核对](条文补录9801.lean#L282) · [第 28 条 · 制定文件](条文补录1601.lean#L1273) · [第 29 条 · 前件和对应事项之事后办理](条文补录19501.lean#L638) · [第 30 条 · 明确转引的办理依据及事项](条文补录21601.lean#L90) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L845) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L1046) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L772) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L1020) · [第 35 条 · 明示办理依据和办理记录](条文补录10901.lean#L454) · [第 36 条 · 报批后单项程序核对](条文补录4501.lean#L155) · [第 37 条 · 明示前提的承办核对](条文补录10601.lean#L335) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L1061) · [第 39 条 · 分项义务](条文补录302.lean#L1384) · [第 40 条 · 分项义务](条文补录302.lean#L1406) · [第 41 条 · 分项义务](条文补录302.lean#L1428) · [第 42 条 · 义务](行为规范007.lean#L768) · [第 43 条 · 并列两项任务](条文补录1101.lean#L1287) · [第 44 条 · 明列经办方与办理记录](条文补录12401.lean#L162) · [第 45 条 · 禁止](行为规范007.lean#L772) · [第 46 条 · 义务与禁止](条文补录602.lean#L1665) · [第 47 条 · 行使条件与完整事项](条文补录2101.lean#L1221) · [第 48 条 · 义务](行为规范007.lean#L776) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L459) · [第 50 条 · 罚款区间](条文补录004.lean#L363) · [第 51 条 · 处理依据转引核对](条文补录13701.lean#L569) · [第 52 条 · 罚款区间](条文补录004.lean#L377) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L1638) · [第 55 条 · 日数余量](条文补录004.lean#L391) · [第 56 条 · 条件许可行为](条文补录902.lean#L311) · [第 57 条 · 许可条件与依据](条文补录2101.lean#L1234) · [第 58 条 · 单类引用要求核对](条文补录5201.lean#L462) · [第 59 条 · 明示办理依据和办理记录](条文补录10901.lean#L471) · [第 60 条 · 何时开始施行](条文补录14203.lean#L448) |
| [浙江省航道管理条例](原文/浙江省航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1661) · [第 2 条 · 地域和事项](条文补录302.lean#L1448) · [第 3 条 · 县级以上职责](条文补录702.lean#L1067) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L741) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L961) · [第 7 条 · 明确事项核对](条文补录3001.lean#L389) · [第 8 条 · 公告发布主体](条文补录2201.lean#L1104) · [第 9 条 · 普遍禁止](条文补录702.lean#L1080) · [10](浙江省航道管理条例.lean#L11) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L974) · [第 12 条 · 义务](行为规范007.lean#L783) · [13](浙江省航道管理条例.lean#L34) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 15 条 · 条件义务](条文补录403.lean#L67) · [第 16 条 · 分句条件义务](条文补录602.lean#L1678) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L1247) · [第 18 条 · 条件义务](条文补录403.lean#L80) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 21 条 · 义务](行为规范007.lean#L787) · [第 22 条 · 及时办理](条文补录1202.lean#L338) · [第 23 条 · 阶段义务](条文补录501.lean#L1354) · [第 24 条 · 禁止行为](条文补录004.lean#L404) · [第 25 条 · 义务](行为规范007.lean#L791) · [第 26 条 · 条件义务](条文补录403.lean#L93) · [第 27 条 · 条件义务](条文补录403.lean#L106) · [第 28 条 · 义务限定核对·依据或标准](条文补录10001.lean#L327) · [第 29 条 · 条件禁令分支核对](条文补录3701.lean#L1034) · [第 30 条 · 数量上限](条文补录102.lean#L353) · [第 31 条 · 分句条件义务](条文补录602.lean#L1691) · [第 32 条 · 条件义务](条文补录403.lean#L119) · [第 33 条 · 及时办理](条文补录1202.lean#L351) · [第 34 条 · 条件义务](条文补录403.lean#L132) · [第 35 条 · 提前量](条文补录102.lean#L365) · [第 36 条 · 分句条件义务](条文补录602.lean#L1704) · [第 37 条 · 公示公开要求](条文补录2401.lean#L388) · [第 38 条 · 及时办理](条文补录1202.lean#L364) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L1260) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L1651) · [第 41 条 · 罚款区间](条文补录004.lean#L423) · [第 42 条 · 罚款区间](条文补录004.lean#L437) · [第 43 条 · 罚款区间](条文补录004.lean#L451) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 45 条 · 罚款区间](数值规则.lean#L1951) · [第 46 条 · 任一情形](条文补录004.lean#L464) · [第 47 条 · 事项与原文指定办理方](条文补录18801.lean#L249) · [第 48 条 · 分项释义同一对象核对](条文补录9201.lean#L161) · [第 49 条 · 何时开始施行](条文补录14203.lean#L462) |
| [浙江省艾滋病防治条例](原文/浙江省艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d) | 60 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L137) · [第 2 条 · 地域和事项](条文补录302.lean#L1465) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [第 4 条 · 义务](行为规范007.lean#L798) · [第 5 条 · 义务](行为规范007.lean#L802) · [第 6 条 · 协助职责核对](条文补录2801.lean#L1092) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L1076) · [第 8 条 · 义务](行为规范007.lean#L806) · [第 9 条 · 义务](行为规范007.lean#L810) · [第 10 条 · 义务](行为规范007.lean#L814) · [第 11 条 · 义务](行为规范007.lean#L818) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L595) · [第 13 条 · 义务](行为规范007.lean#L822) · [第 14 条 · 乡镇和街道职责](条文补录702.lean#L1093) · [第 15 条 · 义务](行为规范007.lean#L826) · [第 16 条 · 义务](行为规范007.lean#L830) · [第 17 条 · 义务](行为规范007.lean#L834) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L641) · [第 19 条 · 县级以上职责](条文补录702.lean#L1106) · [第 20 条 · 分句条件义务](条文补录602.lean#L1717) · [第 21 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L61) · [第 22 条 · 向特定机关报告或申请](条文补录29201.lean#L98) · [第 23 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L135) · [第 24 条 · 明示办理机关与程序步骤](条文补录29201.lean#L116) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L302) · [第 26 条 · 义务](行为规范007.lean#L838) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L326) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 29 条 · 义务](行为规范007.lean#L842) · [第 30 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L156) · [第 31 条 · 分项核对（科研教学例外）](条文补录46403.lean#L7) · [第 32 条 · 明示的遵守事项与依据](条文补录25501.lean#L57) · [第 33 条 · 义务](行为规范007.lean#L846) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L320) · [第 35 条 · 条文明列的对象与对应事项](条文补录46401.lean#L41) · [第 36 条 · 义务](行为规范007.lean#L850) · [第 37 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [第 38 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L225) · [第 39 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L114) · [第 40 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L129) · [41](浙江省艾滋病防治条例.lean#L11) · [第 42 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L135) · [第 43 条 · 前件合读与禁止行为](条文补录15302.lean#L677) · [第 44 条 · 义务](行为规范007.lean#L854) · [第 45 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L165) · [第 46 条 · 可选办理方式](条文补录3101.lean#L992) · [47](浙江省艾滋病防治条例.lean#L33) · [第 48 条 · 前件合读与选择办理](条文补录15302.lean#L695) · [第 49 条 · 法律行政法规转致](条文补录1001.lean#L1664) · [第 50 条 · 责令限期改正事项核对](条文补录8901.lean#L71) · [第 51 条 · 罚款区间](数值规则.lean#L1964) · [第 52 条 · 前件和对应事项之事实前提](条文补录19501.lean#L656) · [第 53 条 · 罚款区间](条文补录004.lean#L481) · [第 54 条 · 罚款区间](条文补录004.lean#L495) · [第 55 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L479) · [第 56 条 · 责令限期改正事项核对](条文补录8901.lean#L86) · [第 57 条 · 责令限期改正事项核对](条文补录8901.lean#L101) · [第 58 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L453) · [第 59 条 · 条文明列的对象与对应事项](条文补录46401.lean#L58) · [第 60 条 · 何时开始施行](条文补录14203.lean#L476) |
| [浙江省蚕种管理条例](原文/浙江省蚕种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0) | 35 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L155) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 义务](行为规范007.lean#L861) · [第 4 条 · 县级以上职责](条文补录702.lean#L1119) · [第 5 条 · 主体许可行为](条文补录902.lean#L324) · [第 6 条 · 义务](行为规范007.lean#L865) · [第 7 条 · 县级以上职责](条文补录702.lean#L1132) · [第 8 条 · 义务](行为规范007.lean#L869) · [第 9 条 · 前件和对应事项之事实前提](条文补录19501.lean#L674) · [第 10 条 · 条件禁止](条文补录403.lean#L145) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L401) · [第 12 条 · 全部条件](条文补录004.lean#L508) · [第 13 条 · 全部条件](条文补录004.lean#L527) · [第 14 条 · 期限余量](数值规则.lean#L1977) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 17 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L713) · [第 19 条 · 并列义务](条文补录403.lean#L158) · [20](浙江省蚕种管理条例.lean#L11) · [第 21 条 · 义务](行为规范007.lean#L873) · [第 22 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L42) · [第 23 条 · 义务](行为规范007.lean#L877) · [第 24 条 · 列举情形之一](条文补录302.lean#L1481) · [第 25 条 · 并列行为核对](条文补录2301.lean#L922) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L1677) · [第 27 条 · 罚款区间](条文补录004.lean#L543) · [第 28 条 · 罚款区间](条文补录004.lean#L558) · [第 29 条 · 罚款区间](条文补录004.lean#L577) · [30](浙江省蚕种管理条例.lean#L27) · [第 31 条 · 罚款区间](条文补录004.lean#L590) · [第 32 条 · 任一情形](条文补录004.lean#L603) · [第 33 条 · 任一情形](条文补录004.lean#L618) · [第 34 条 · 条款中的公民权益与法定事项](条文补录47101.lean#L7) · [第 35 条 · 何时开始施行](条文补录14203.lean#L490) |
| [浙江省街道人大工作条例](原文/浙江省街道人大工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L372) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L502) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L252) · [第 4 条 · 义务](行为规范007.lean#L884) · [第 5 条 · 并列行为核对](条文补录2301.lean#L936) · [第 6 条 · 义务](行为规范007.lean#L888) · [7](浙江省街道人大工作条例.lean#L11) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L1105) · [第 9 条 · 分项义务](条文补录302.lean#L1501) · [第 10 条 · 按项核对列明工作](条文补录9301.lean#L556) · [第 11 条 · 义务](行为规范007.lean#L892) · [第 12 条 · 阶段义务](条文补录501.lean#L1367) · [第 13 条 · 义务](行为规范007.lean#L896) · [第 14 条 · 并列行为核对](条文补录2301.lean#L950) · [第 15 条 · 阶段义务](条文补录501.lean#L1380) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L416) · [第 17 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L1006) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 20 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L27) · [21](浙江省街道人大工作条例.lean#L31) · [第 22 条 · 何时开始施行](条文补录004.lean#L636) |
| [浙江省见义勇为人员奖励和保障条例](原文/浙江省见义勇为人员奖励和保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1676) · [第 2 条 · 地域和事项](条文补录302.lean#L1526) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L1039) · [第 5 条 · 义务](行为规范007.lean#L903) · [第 6 条 · 事项与原文指定办理方](条文补录18801.lean#L266) · [第 7 条 · 主体许可行为](条文补录902.lean#L337) · [第 8 条 · 分句条件义务](条文补录602.lean#L1730) · [第 9 条 · 任一情形](条文补录004.lean#L649) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L573) · [第 11 条 · 决定审批主体](条文补录2201.lean#L1117) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L352) · [13](浙江省见义勇为人员奖励和保障条例.lean#L11) · [第 14 条 · 主体许可行为](条文补录902.lean#L350) · [第 15 条 · 义务与禁止](条文补录602.lean#L1743) · [第 16 条 · 条件许可行为](条文补录902.lean#L363) · [第 17 条 · 条件义务](条文补录403.lean#L171) · [第 18 条 · 明确转引的办理依据及事项](条文补录21601.lean#L106) · [19](浙江省见义勇为人员奖励和保障条例.lean#L26) · [第 20 条 · 前件合读与履行义务](条文补录15302.lean#L731) · [第 21 条 · 任一情形](条文补录004.lean#L667) · [第 22 条 · 责任承担和处理环节的核对](条文补录32301.lean#L24) · [第 23 条 · 何时开始施行](条文补录14203.lean#L504) |
| [浙江省计量监督管理条例](原文/浙江省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1691) · [第 2 条 · 地域和事项](条文补录302.lean#L1543) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1222) · [第 4 条 · 层级职责核对](条文补录4701.lean#L118) · [第 5 条 · 义务](行为规范007.lean#L910) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L1902) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L477) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L610) · [第 9 条 · 全部条件](条文补录004.lean#L684) · [第 10 条 · 条件义务](条文补录403.lean#L184) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 12 条 · 可选行为及其限定核对](条文补录7601.lean#L892) · [第 13 条 · 禁止行为](条文补录004.lean#L702) · [第 14 条 · 分句条件禁止](条文补录602.lean#L1756) · [第 15 条 · 工作日数余量](条文补录004.lean#L722) · [第 16 条 · 义务](行为规范007.lean#L914) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [18](浙江省计量监督管理条例.lean#L11) · [第 19 条 · 期限余量](数值规则.lean#L1990) · [第 20 条 · 日数余量](条文补录004.lean#L741) · [第 21 条 · 会同机构与办理环节](条文补录14804.lean#L11) · [第 22 条 · 工作日数余量](条文补录004.lean#L755) · [第 23 条 · 日数余量](条文补录004.lean#L770) · [24](浙江省计量监督管理条例.lean#L38) · [第 25 条 · 禁止行为](条文补录004.lean#L784) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 27 条 · 分句条件义务](条文补录602.lean#L1769) · [第 28 条 · 分句条件义务](条文补录602.lean#L1782) · [第 29 条 · 标准规范核对](条文补录1401.lean#L1235) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 31 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L754) · [第 33 条 · 义务](行为规范007.lean#L918) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 35 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L164) · [第 36 条 · 普遍禁止](条文补录702.lean#L1145) · [第 37 条 · 义务](行为规范007.lean#L922) · [第 38 条 · 工作日数余量](条文补录004.lean#L801) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1690) · [第 40 条 · 罚款区间](条文补录004.lean#L815) · [第 41 条 · 罚款区间](条文补录004.lean#L832) · [第 42 条 · 罚款区间](条文补录004.lean#L845) · [第 43 条 · 罚款区间](条文补录004.lean#L860) · [第 44 条 · 罚款区间](条文补录004.lean#L873) · [第 45 条 · 罚款区间](条文补录004.lean#L891) · [第 46 条 · 罚款区间](条文补录004.lean#L904) · [第 47 条 · 任一情形](条文补录004.lean#L917) · [第 48 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 49 条 · 释义及其明列示例核对](条文补录9201.lean#L176) · [第 50 条 · 何时开始施行](条文补录14203.lean#L518) |
| [浙江省违法建筑处置规定](原文/浙江省违法建筑处置规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1706) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [3](浙江省违法建筑处置规定.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L516) · [第 5 条 · 本级或同级预算列入核对](条文补录12101.lean#L43) · [第 6 条 · 直接负责事项](条文补录801.lean#L1196) · [第 7 条 · 义务](行为规范007.lean#L929) · [第 8 条 · 主体权利行使](条文补录902.lean#L376) · [第 9 条 · 分句条件义务](条文补录602.lean#L1795) · [第 10 条 · 责令改正主体](条文补录2201.lean#L1130) · [第 11 条 · 任一情形](条文补录004.lean#L936) · [第 12 条 · 并列义务](条文补录403.lean#L197) · [第 13 条 · 转引依据与办理记录](条文补录13501.lean#L186) · [第 14 条 · 分句条件义务](条文补录602.lean#L1808) · [第 15 条 · 分句条件义务](条文补录602.lean#L1821) · [第 16 条 · 条件许可行为](条文补录902.lean#L389) · [第 17 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L138) · [18](浙江省违法建筑处置规定.lean#L33) · [第 19 条 · 分句条件义务](条文补录603.lean#L14) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L1048) · [第 21 条 · 义务](行为规范007.lean#L933) · [第 22 条 · 义务](行为规范007.lean#L937) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 24 条 · 分句条件义务](条文补录603.lean#L27) · [第 25 条 · 任一情形](条文补录004.lean#L955) · [第 26 条 · 处分对象与直接责任核对](条文补录15004.lean#L11) · [第 27 条 · 罚款区间](数值规则.lean#L2005) · [第 28 条 · 罚款区间](条文补录004.lean#L971) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L470) · [第 30 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L130) · [第 31 条 · 何时开始施行](条文补录14203.lean#L532) |
| [浙江省道路运输条例](原文/浙江省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1721) · [第 2 条 · 地域和事项](条文补录302.lean#L1560) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1248) · [第 4 条 · 义务](行为规范007.lean#L944) · [第 5 条 · 县级以上职责](条文补录702.lean#L1158) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 7 条 · 义务](行为规范007.lean#L948) · [第 8 条 · 提前量](条文补录102.lean#L379) · [第 9 条 · 先义务后禁止分句核对](条文补录4901.lean#L80) · [第 10 条 · 阶段义务](条文补录501.lean#L1393) · [第 11 条 · 明示义务主体与共同条件](条文补录27201.lean#L156) · [第 12 条 · 条件下的义务与禁止](条文补录603.lean#L40) · [第 13 条 · 义务](行为规范007.lean#L952) · [第 14 条 · 全部条件](条文补录004.lean#L985) · [第 15 条 · 分项义务](条文补录302.lean#L1578) · [第 16 条 · 可选行为记录](条文补录9901.lean#L639) · [第 17 条 · 义务](行为规范007.lean#L956) · [第 18 条 · 条件下的两项义务](条文补录603.lean#L53) · [第 19 条 · 数量上限](条文补录102.lean#L392) · [第 20 条 · 条件义务](条文补录403.lean#L210) · [第 21 条 · 分项义务](条文补录302.lean#L1597) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L138) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L492) · [第 24 条 · 分项义务](条文补录302.lean#L1618) · [第 25 条 · 普遍禁止](条文补录702.lean#L1171) · [第 26 条 · 义务](行为规范007.lean#L960) · [第 27 条 · 阶段义务](条文补录501.lean#L1406) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 29 条 · 公示公开要求](条文补录2401.lean#L401) · [第 30 条 · 义务](行为规范007.lean#L964) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1916) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [第 34 条 · 条件义务](条文补录403.lean#L223) · [第 35 条 · 普遍禁止](条文补录702.lean#L1184) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1930) · [第 37 条 · 义务](行为规范007.lean#L968) · [第 38 条 · 单独分句中的禁止行为](条文补录16401.lean#L407) · [第 39 条 · 义务](行为规范007.lean#L972) · [第 40 条 · 另有规定转致核对](条文补录3301.lean#L348) · [第 41 条 · 义务](行为规范007.lean#L976) · [第 42 条 · 适用语境与禁止行为](条文补录13801.lean#L657) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1944) · [第 44 条 · 同案两步履行核对](条文补录6001.lean#L625) · [第 45 条 · 义务](行为规范007.lean#L980) · [第 46 条 · 义务](行为规范007.lean#L984) · [第 47 条 · 条件下的两项义务](条文补录603.lean#L66) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 49 条 · 分项义务](条文补录302.lean#L1641) · [第 50 条 · 明确要求的前件与履行记录](条文补录17201.lean#L338) · [第 51 条 · 依明示要求办理](条文补录1801.lean#L1052) · [第 52 条 · 义务](行为规范007.lean#L988) · [第 53 条 · 标准规范核对](条文补录1401.lean#L1261) · [54](浙江省道路运输条例.lean#L11) · [第 55 条 · 期限余量](数值规则.lean#L2018) · [第 56 条 · 义务](行为规范007.lean#L992) · [第 57 条 · 日数余量](条文补录004.lean#L1005) · [第 58 条 · 义务](行为规范007.lean#L996) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L1703) · [第 60 条 · 义务](行为规范007.lean#L1000) · [61](浙江省道路运输条例.lean#L33) · [第 62 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 63 条 · 应为事项正反记录核对](条文补录9701.lean#L1612) · [第 64 条 · 分句条件义务](条文补录603.lean#L79) · [第 65 条 · 日数余量](条文补录004.lean#L1018) · [第 66 条 · 义务](行为规范007.lean#L1004) · [第 67 条 · 义务](行为规范007.lean#L1008) · [第 68 条 · 义务](行为规范007.lean#L1012) · [第 69 条 · 义务](行为规范007.lean#L1016) · [第 70 条 · 义务](行为规范007.lean#L1020) · [第 71 条 · 法律行政法规转致](条文补录1001.lean#L1716) · [第 72 条 · 罚款区间](条文补录004.lean#L1031) · [第 73 条 · 罚款区间](条文补录004.lean#L1045) · [第 74 条 · 罚款区间](条文补录004.lean#L1059) · [第 75 条 · 罚款区间](条文补录004.lean#L1072) · [第 76 条 · 罚款区间](条文补录004.lean#L1091) · [第 77 条 · 罚款区间](条文补录004.lean#L1109) · [第 78 条 · 罚款区间](条文补录004.lean#L1123) · [第 79 条 · 罚款区间](条文补录004.lean#L1136) · [第 80 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L176) · [第 81 条 · 任一情形](条文补录004.lean#L1154) · [第 82 条 · 分项释义同一对象核对](条文补录9201.lean#L191) · [第 83 条 · 条件履责分支核对](条文补录3701.lean#L1062) · [第 84 条 · 何时开始施行](条文补录14203.lean#L546) |
| [浙江省鉴湖水域保护条例](原文/浙江省鉴湖水域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9) | 19 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L317) · [2](浙江省鉴湖水域保护条例.lean#L11) · [3](浙江省鉴湖水域保护条例.lean#L43) · [第 4 条 · 并列义务](条文补录403.lean#L236) · [第 5 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L79) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L987) · [第 8 条 · 并列行为核对](条文补录2301.lean#L964) · [第 9 条 · 立即办理](条文补录1202.lean#L377) · [第 10 条 · 分句条件义务](条文补录603.lean#L92) · [第 11 条 · 立即办理](条文补录1202.lean#L390) · [第 12 条 · 义务](行为规范002.lean#L157) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L1076) · [第 16 条 · 奖励适用对象核对](条文补录4801.lean#L87) · [第 17 条 · 罚款上限](条文补录102.lean#L405) · [第 18 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L101) · [第 19 条 · 何时开始施行](条文补录14203.lean#L560) |
| [浙江省钱塘江管理条例](原文/浙江省钱塘江管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9) | 23 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L173) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 范围含有明示项目](条文补录21201.lean#L100) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 5 条 · 义务](行为规范002.lean#L164) · [第 6 条 · 县级以上职责](条文补录702.lean#L1197) · [第 7 条 · 清单职责适用](条文补录2001.lean#L391) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L805) · [第 9 条 · 规划方案核对](条文补录1401.lean#L1274) · [第 10 条 · 加强工作](条文补录1701.lean#L779) · [11](浙江省钱塘江管理条例.lean#L11) · [第 12 条 · 义务](行为规范002.lean#L168) · [第 13 条 · 分句条件义务](条文补录603.lean#L105) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L1118) · [第 15 条 · 条件义务](条文补录403.lean#L249) · [第 16 条 · 县级以上职责](条文补录702.lean#L1210) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L640) · [第 18 条 · 制定编制主体](条文补录2201.lean#L1143) · [第 19 条 · 法律法规转致](条文补录1001.lean#L1729) · [第 20 条 · 罚款上限](条文补录102.lean#L418) · [21](浙江省钱塘江管理条例.lean#L37) · [第 22 条 · 两类引用要求核对](条文补录5201.lean#L507) · [第 23 条 · 何时开始施行](条文补录14203.lean#L574) |
| [浙江省铁路安全管理条例](原文/浙江省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1736) · [第 2 条 · 地域和事项](条文补录302.lean#L1660) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L46) · [第 4 条 · 行政区域与归属范围](条文补录31601.lean#L44) · [第 5 条 · 义务](行为规范007.lean#L1027) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 7 条 · 直接负责事项](条文补录801.lean#L1211) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L1299) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L1131) · [10](浙江省铁路安全管理条例.lean#L11) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L767) · [第 12 条 · 分句条件义务](条文补录603.lean#L118) · [第 13 条 · 义务](行为规范007.lean#L1031) · [第 14 条 · 衔接关系核对](条文补录2701.lean#L1000) · [第 15 条 · 办理程度核对](条文补录2501.lean#L780) · [第 16 条 · 条件许可行为](条文补录902.lean#L402) · [第 17 条 · 义务](行为规范007.lean#L1035) · [第 18 条 · 编制文件](条文补录1601.lean#L1312) · [第 19 条 · 征求职责核对](条文补录2801.lean#L1144) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L793) · [第 21 条 · 规定要求核对](条文补录1401.lean#L1287) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L1090) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 25 条 · 并列行为核对](条文补录2301.lean#L978) · [第 26 条 · 分句条件义务](条文补录603.lean#L131) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L1157) · [第 28 条 · 条件义务](条文补录403.lean#L262) · [第 29 条 · 阶段义务](条文补录501.lean#L1419) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L1065) · [31](浙江省铁路安全管理条例.lean#L36) · [第 32 条 · 义务](行为规范007.lean#L1039) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L1078) · [第 34 条 · 规定要求核对](条文补录1401.lean#L1300) · [第 35 条 · 加强工作](条文补录1701.lean#L792) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L1325) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1313) · [第 38 条 · 义务](行为规范007.lean#L1043) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1742) · [第 40 条 · 罚款上限](条文补录102.lean#L429) · [第 41 条 · 罚款区间](条文补录004.lean#L1172) · [第 42 条 · 罚款区间](数值规则.lean#L2040) · [第 43 条 · 罚款上限](条文补录102.lean#L440) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L362) · [第 45 条 · 何时开始施行](条文补录004.lean#L1185) |
| [浙江省防汛防台抗旱条例](原文/浙江省防汛防台抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d) | 52 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L301) · [第 2 条 · 地域和事项](条文补录302.lean#L1677) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 4 条 · 义务](行为规范008.lean#L12) · [第 5 条 · 本地机关的归属和特定职务](条文补录31401.lean#L137) · [第 6 条 · 义务](行为规范008.lean#L16) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L1091) · [第 8 条 · 分项义务](条文补录302.lean#L1693) · [9](浙江省防汛防台抗旱条例.lean#L11) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L806) · [第 11 条 · 义务](行为规范008.lean#L20) · [第 12 条 · 义务](行为规范008.lean#L24) · [第 13 条 · 义务](行为规范008.lean#L28) · [第 14 条 · 义务](行为规范008.lean#L32) · [第 15 条 · 义务](行为规范008.lean#L36) · [第 16 条 · 义务](行为规范008.lean#L40) · [第 17 条 · 周期办理](条文补录1202.lean#L403) · [第 18 条 · 义务](行为规范008.lean#L44) · [第 19 条 · 义务](行为规范008.lean#L48) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L1104) · [第 21 条 · 义务](行为规范008.lean#L52) · [第 22 条 · 义务](行为规范008.lean#L56) · [第 23 条 · 事前履责分支核对](条文补录3701.lean#L1104) · [第 24 条 · 义务](行为规范008.lean#L60) · [第 25 条 · 义务](行为规范008.lean#L64) · [第 26 条 · 义务](行为规范008.lean#L68) · [第 27 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 28 条 · 义务](行为规范008.lean#L72) · [第 29 条 · 义务](行为规范008.lean#L76) · [第 30 条 · 条件义务](条文补录403.lean#L275) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L1273) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L1013) · [第 33 条 · 任一情形](条文补录004.lean#L1198) · [第 34 条 · 可选办理方式](条文补录3101.lean#L1020) · [第 35 条 · 义务](行为规范008.lean#L80) · [第 36 条 · 分句条件禁止](条文补录603.lean#L144) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L749) · [第 38 条 · 阶段义务](条文补录501.lean#L1432) · [第 39 条 · 义务](行为规范008.lean#L84) · [第 40 条 · 义务](行为规范008.lean#L88) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L1286) · [42](浙江省防汛防台抗旱条例.lean#L32) · [第 43 条 · 及时办理](条文补录1202.lean#L416) · [第 44 条 · 义务](行为规范008.lean#L92) · [第 45 条 · 义务](行为规范008.lean#L96) · [第 46 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L75) · [第 47 条 · 条件下的两项义务](条文补录603.lean#L157) · [第 48 条 · 任一情形](条文补录004.lean#L1217) · [第 49 条 · 义务](行为规范008.lean#L100) · [第 50 条 · 法律行政法规转致](条文补录1001.lean#L1755) · [第 51 条 · 任一情形](条文补录004.lean#L1235) · [第 52 条 · 何时开始施行](条文补录004.lean#L1256) |
| [浙江省防震减灾条例](原文/浙江省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8) | 38 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L318) · [第 2 条 · 地域和事项](条文补录302.lean#L1717) · [第 3 条 · 义务](行为规范008.lean#L107) · [第 4 条 · 直接负责事项](条文补录801.lean#L1226) · [第 5 条 · 义务](行为规范008.lean#L111) · [第 6 条 · 义务](行为规范008.lean#L115) · [第 7 条 · 义务](行为规范008.lean#L119) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 9 条 · 标准规范核对](条文补录1401.lean#L1313) · [第 10 条 · 义务](行为规范008.lean#L123) · [第 11 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L243) · [第 12 条 · 条件下的两项义务](条文补录603.lean#L170) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L655) · [第 14 条 · 义务](行为规范008.lean#L127) · [15](浙江省防震减灾条例.lean#L11) · [第 16 条 · 主语或事项与履行记录](条文补录14803.lean#L12) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L1026) · [18](浙江省防震减灾条例.lean#L31) · [第 19 条 · 条件下的两项禁止](条文补录603.lean#L183) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L1039) · [第 21 条 · 义务](行为规范008.lean#L131) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L819) · [第 23 条 · 义务](行为规范008.lean#L135) · [第 24 条 · 义务](行为规范008.lean#L139) · [第 25 条 · 县级以上职责](条文补录702.lean#L1223) · [第 26 条 · 义务](行为规范008.lean#L143) · [第 27 条 · 县级以上职责](条文补录702.lean#L1236) · [第 28 条 · 义务](行为规范008.lean#L147) · [第 29 条 · 禁止](行为规范008.lean#L151) · [第 30 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L356) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 32 条 · 阶段义务](条文补录501.lean#L1445) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L1117) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L1768) · [第 35 条 · 罚款区间](条文补录004.lean#L1269) · [第 36 条 · 罚款区间](数值规则.lean#L2053) · [第 37 条 · 任一情形](条文补录004.lean#L1282) · [第 38 条 · 何时开始施行](条文补录14203.lean#L588) |
| [浙江省院前医疗急救条例](原文/浙江省院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd) | 47 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L155) · [第 2 条 · 地域和事项](条文补录302.lean#L1733) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1326) · [第 4 条 · 义务](行为规范008.lean#L158) · [第 5 条 · 直接负责事项](条文补录801.lean#L1241) · [第 6 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L374) · [第 7 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L114) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 9 条 · 义务](行为规范008.lean#L162) · [第 10 条 · 相邻行为分别核对禁止与禁止](条文补录17701.lean#L120) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L1338) · [第 12 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L1351) · [第 14 条 · 义务](行为规范008.lean#L166) · [第 15 条 · 分项义务](条文补录302.lean#L1751) · [第 16 条 · 标准规范核对](条文补录1401.lean#L1339) · [第 17 条 · 义务](行为规范008.lean#L170) · [第 18 条 · 会同办理](条文补录1202.lean#L429) · [第 19 条 · 义务](行为规范008.lean#L174) · [第 20 条 · 机构身份与应办事项记录](条文补录13401.lean#L100) · [第 21 条 · 义务](行为规范008.lean#L178) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L393) · [第 23 条 · 义务](行为规范008.lean#L182) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L425) · [第 25 条 · 义务](行为规范008.lean#L186) · [第 26 条 · 义务](行为规范008.lean#L190) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1958) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L1364) · [第 29 条 · 乡镇和街道职责](条文补录702.lean#L1249) · [第 30 条 · 义务](行为规范008.lean#L194) · [第 31 条 · 工作措施与目标分列核对](条文补录14812.lean#L12) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L1130) · [第 33 条 · 条件义务](条文补录403.lean#L288) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 35 条 · 支持事项](条文补录1502.lean#L12) · [第 36 条 · 义务](行为规范008.lean#L198) · [第 37 条 · 义务](行为规范008.lean#L202) · [第 38 条 · 分句条件义务](条文补录603.lean#L196) · [39](浙江省院前医疗急救条例.lean#L11) · [40](浙江省院前医疗急救条例.lean#L29) · [第 41 条 · 许可条件与依据](条文补录2101.lean#L1299) · [第 42 条 · 义务](行为规范008.lean#L206) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L1781) · [第 44 条 · 罚款区间](条文补录004.lean#L1299) · [第 45 条 · 罚款区间](数值规则.lean#L2066) · [第 46 条 · 首项核对列明范围](条文补录17501.lean#L306) · [第 47 条 · 何时开始施行](条文补录004.lean#L1312) |
| [浙江省集体合同条例](原文/浙江省集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1751) · [第 2 条 · 地域和事项](条文补录302.lean#L1775) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L236) · [第 4 条 · 义务](行为规范008.lean#L213) · [5](浙江省集体合同条例.lean#L11) · [第 6 条 · 义务](行为规范008.lean#L217) · [第 7 条 · 工作日数余量](条文补录004.lean#L1325) · [第 8 条 · 制定编制主体](条文补录2201.lean#L1156) · [第 9 条 · 可选行为记录](条文补录9901.lean#L658) · [第 10 条 · 数量下限](条文补录102.lean#L451) · [第 11 条 · 主体权利行使](条文补录902.lean#L415) · [第 12 条 · 前件合读与选择办理](条文补录15302.lean#L767) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L488) · [第 14 条 · 义务](行为规范008.lean#L221) · [第 15 条 · 分项义务](条文补录302.lean#L1791) · [第 16 条 · 并列行为核对](条文补录2301.lean#L992) · [第 17 条 · 条件义务](条文补录403.lean#L301) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L590) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L785) · [第 20 条 · 列举情形之一](条文补录302.lean#L1812) · [第 21 条 · 首项核对办理要求](条文补录17501.lean#L327) · [第 22 条 · 清单义务适用](条文补录2001.lean#L405) · [第 23 条 · 义务](行为规范008.lean#L225) · [第 24 条 · 工作日数余量](条文补录004.lean#L1338) · [第 25 条 · 可选行为记录](条文补录9901.lean#L677) · [第 26 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 27 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 28 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L1034) · [30](浙江省集体合同条例.lean#L33) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L1118) · [第 32 条 · 列举情形之一](条文补录302.lean#L1831) · [第 33 条 · 工作日数余量](条文补录004.lean#L1353) · [第 34 条 · 日数余量](条文补录004.lean#L1366) · [第 35 条 · 期限余量](数值规则.lean#L2079) · [第 36 条 · 文书及材料核对](条文补录3001.lean#L402) · [第 37 条 · 义务](行为规范008.lean#L229) · [第 38 条 · 阶段义务](条文补录501.lean#L1458) · [第 39 条 · 日数余量](条文补录004.lean#L1379) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L1048) · [第 41 条 · 并列义务](条文补录403.lean#L314) · [第 42 条 · 任一情形](条文补录004.lean#L1393) · [第 43 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L497) · [第 44 条 · 履职行为行政处分核对](条文补录3401.lean#L376) · [第 45 条 · 备选经办方的同案记录](条文补录12401.lean#L177) · [第 46 条 · 明示办理依据和办理记录](条文补录10901.lean#L505) · [第 47 条 · 何时开始施行](条文补录14203.lean#L602) |
| [浙江省非物质文化遗产保护条例](原文/浙江省非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1766) · [第 2 条 · 地域和事项](条文补录302.lean#L1852) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 4 条 · 义务](行为规范008.lean#L236) · [第 5 条 · 依指定依据办理](条文补录1202.lean#L442) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 7 条 · 义务](行为规范008.lean#L240) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 9 条 · 义务](行为规范008.lean#L244) · [第 10 条 · 义务](行为规范008.lean#L248) · [第 11 条 · 听取职责核对](条文补录2801.lean#L1170) · [第 12 条 · 义务](行为规范008.lean#L252) · [第 13 条 · 制定文件](条文补录1601.lean#L1377) · [第 14 条 · 主体许可行为](条文补录902.lean#L428) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 16 条 · 并列义务](条文补录403.lean#L327) · [第 17 条 · 并列公开核对](条文补录2301.lean#L1006) · [18](浙江省非物质文化遗产保护条例.lean#L11) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L862) · [第 20 条 · 逐项权利核对](条文补录4301.lean#L284) · [第 21 条 · 分项义务](条文补录302.lean#L1876) · [第 22 条 · 可选办理方式](条文补录3101.lean#L1062) · [第 23 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L174) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 25 条 · 清单许可适用](条文补录2001.lean#L419) · [第 26 条 · 及时办理](条文补录1202.lean#L455) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 28 条 · 制定编制主体](条文补录2201.lean#L1169) · [29](浙江省非物质文化遗产保护条例.lean#L32) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 31 条 · 依指定依据办理](条文补录1202.lean#L468) · [第 32 条 · 非物质文化遗产权益保护](条文补录37203.lean#L6) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L537) · [第 34 条 · 义务](行为规范008.lean#L256) · [第 35 条 · 鼓励与支持事项](条文补录1502.lean#L26) · [第 36 条 · 鼓励与支持事项](条文补录1502.lean#L40) · [第 37 条 · 明示途径核对](条文补录2701.lean#L1052) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1847) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L670) · [第 40 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L156) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L1794) · [第 42 条 · 责令事项核对](条文补录2601.lean#L264) · [第 43 条 · 罚款区间](条文补录004.lean#L1412) · [第 44 条 · 罚款区间](条文补录004.lean#L1425) · [第 45 条 · 罚款区间](数值规则.lean#L2092) · [第 46 条 · 任一情形](条文补录004.lean#L1438) · [第 47 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L174) · [第 48 条 · 何时开始施行](条文补录14203.lean#L616) |
| [浙江省预算审查监督条例](原文/浙江省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L335) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L165) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1352) · [第 4 条 · 并列三项任务](条文补录1101.lean#L1339) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L1312) · [第 6 条 · 主体许可行为](条文补录902.lean#L441) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 8 条 · 义务](行为规范002.lean#L175) · [第 9 条 · 分句条件义务](条文补录603.lean#L209) · [第 10 条 · 条件义务](条文补录403.lean#L340) · [第 11 条 · 期间履责分支核对](条文补录3701.lean#L1132) · [第 12 条 · 层级履行核对](条文补录4701.lean#L133) · [13](浙江省预算审查监督条例.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L1471) · [第 15 条 · 阶段义务](条文补录501.lean#L1484) · [第 16 条 · 报告报送要求](条文补录2401.lean#L414) · [第 17 条 · 阶段义务](条文补录501.lean#L1497) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L1076) · [第 19 条 · 条件许可行为](条文补录902.lean#L454) · [第 20 条 · 及时办理](条文补录1202.lean#L481) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L300) · [第 22 条 · 义务](行为规范002.lean#L179) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L685) · [第 24 条 · 组织职责核对](条文补录2801.lean#L1183) · [第 25 条 · 可选申请及提议](条文补录3101.lean#L1090) · [第 26 条 · 义务](行为规范002.lean#L183) · [第 27 条 · 义务](行为规范002.lean#L187) · [第 28 条 · 说明与告知内容核对](条文补录3001.lean#L415) · [第 29 条 · 义务](行为规范002.lean#L191) · [第 30 条 · 清单义务适用](条文补录2001.lean#L433) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L1146) · [第 32 条 · 义务](行为规范002.lean#L195) · [33](浙江省预算审查监督条例.lean#L33) · [第 34 条 · 层级履行核对](条文补录4701.lean#L148) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 36 条 · 条件许可行为](条文补录902.lean#L467) · [第 37 条 · 义务](行为规范002.lean#L199) · [第 38 条 · 义务](行为规范002.lean#L203) · [第 39 条 · 主体许可行为](条文补录902.lean#L480) · [第 40 条 · 并列行为核对](条文补录2301.lean#L1020) · [第 41 条 · 义务](行为规范002.lean#L207) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1807) · [第 43 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L879) · [第 44 条 · 何时开始施行](条文补录14203.lean#L630) |
| [浙江省预防和制止家庭暴力条例](原文/浙江省预防和制止家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519) | 26 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L191) · [第 2 条 · 地域和事项](条文补录302.lean#L1895) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L192) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1521) · [第 5 条 · 明示权利分句的行使与保留](条文补录30201.lean#L147) · [第 6 条 · 义务](行为规范002.lean#L214) · [第 7 条 · 机关与会议行为对应](条文补录29201.lean#L134) · [第 8 条 · 乡镇和街道职责](条文补录702.lean#L1262) · [第 9 条 · 义务](行为规范002.lean#L218) · [第 10 条 · 村居委员会职责](条文补录702.lean#L1275) · [第 11 条 · 条款指定单位与人员的关系](条文补录32901.lean#L35) · [第 12 条 · 及时办理](条文补录1202.lean#L494) · [第 13 条 · 前件和对应事项之事实前提](条文补录19501.lean#L692) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L832) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L1160) · [第 16 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L105) · [第 17 条 · 及时办理](条文补录1202.lean#L507) · [18](浙江省预防和制止家庭暴力条例.lean#L11) · [第 19 条 · 整句前提与选择办理](条文补录27101.lean#L45) · [第 20 条 · 阶段义务](条文补录501.lean#L1510) · [21](浙江省预防和制止家庭暴力条例.lean#L27) · [第 22 条 · 义务](行为规范002.lean#L222) · [第 23 条 · 鼓励与支持事项](条文补录1502.lean#L54) · [第 24 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L117) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1820) · [第 26 条 · 何时开始施行](条文补录14401.lean#L98) |
| [浙江省风景名胜区条例](原文/浙江省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1781) · [第 2 条 · 地域和事项](条文补录302.lean#L1911) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L210) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L506) · [第 5 条 · 义务](行为规范008.lean#L263) · [第 6 条 · 直接负责事项](条文补录801.lean#L1256) · [第 7 条 · 义务](行为规范008.lean#L267) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L552) · [第 10 条 · 数量下限](条文补录102.lean#L466) · [第 11 条 · 及时办理](条文补录1202.lean#L520) · [第 12 条 · 规划方案核对](条文补录1401.lean#L1365) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L1143) · [第 14 条 · 规划方案核对](条文补录1401.lean#L1378) · [第 15 条 · 听取职责核对](条文补录2801.lean#L1196) · [第 16 条 · 明示途径核对](条文补录2701.lean#L1065) · [第 17 条 · 决定审批主体](条文补录2201.lean#L1182) · [第 18 条 · 条件禁止](条文补录403.lean#L353) · [第 19 条 · 条件义务](条文补录403.lean#L366) · [第 20 条 · 组织职责核对](条文补录2801.lean#L1209) · [第 21 条 · 义务](行为规范008.lean#L271) · [第 22 条 · 规划方案核对](条文补录1401.lean#L1391) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1534) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1547) · [第 25 条 · 条件义务](条文补录403.lean#L379) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L791) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L1632) · [第 28 条 · 阶段义务](条文补录501.lean#L1523) · [第 29 条 · 分句条件义务](条文补录603.lean#L222) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L810) · [第 31 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [第 32 条 · 义务](行为规范008.lean#L275) · [第 33 条 · 禁止行为](条文补录004.lean#L1456) · [第 34 条 · 条件禁止](条文补录403.lean#L392) · [第 35 条 · 两项禁止](条文补录603.lean#L235) · [第 36 条 · 条件下的两项义务](条文补录603.lean#L248) · [第 37 条 · 义务限定核对·依据或标准](条文补录10001.lean#L348) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L896) · [第 39 条 · 逐年办理](条文补录1202.lean#L533) · [第 40 条 · 义务](行为规范008.lean#L279) · [第 41 条 · 义务](行为规范008.lean#L283) · [第 42 条 · 县级以上职责](条文补录702.lean#L1288) · [第 43 条 · 义务](行为规范008.lean#L287) · [第 44 条 · 义务](行为规范008.lean#L291) · [第 45 条 · 义务](行为规范008.lean#L295) · [46](浙江省风景名胜区条例.lean#L11) · [第 47 条 · 办理管理主体](条文补录2201.lean#L1195) · [第 48 条 · 前件合读与履行义务](条文补录15302.lean#L803) · [第 49 条 · 两类引用要求核对](条文补录5201.lean#L567) · [第 50 条 · 主体许可行为](条文补录902.lean#L493) · [第 51 条 · 任一情形](条文补录004.lean#L1476) · [第 52 条 · 可选承办与办理环节](条文补录6501.lean#L618) · [第 53 条 · 倍数罚款](条文补录102.lean#L479) · [第 54 条 · 罚款区间](条文补录004.lean#L1494) · [第 55 条 · 罚款区间](条文补录004.lean#L1508) · [第 56 条 · 罚款区间](条文补录004.lean#L1521) · [第 57 条 · 罚款区间](数值规则.lean#L2105) · [58](浙江省风景名胜区条例.lean#L28) · [第 59 条 · 同案两步履行核对](条文补录6001.lean#L700) · [第 60 条 · 何时开始施行](条文补录14203.lean#L644) |
| [浙江省食品安全数字化追溯规定](原文/浙江省食品安全数字化追溯规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1796) · [第 2 条 · 地域和事项](条文补录302.lean#L1927) · [第 3 条 · 义务](行为规范008.lean#L302) · [第 4 条 · 职责分工事项](条文补录801.lean#L1271) · [第 5 条 · 义务](行为规范008.lean#L306) · [第 6 条 · 并列行为核对](条文补录2301.lean#L1034) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1652) · [第 8 条 · 县级以上职责](条文补录702.lean#L1301) · [第 9 条 · 义务](行为规范008.lean#L310) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L913) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L607) · [第 12 条 · 义务](行为规范008.lean#L314) · [第 13 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L96) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [15](浙江省食品安全数字化追溯规定.lean#L11) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L624) · [第 17 条 · 鼓励事项](条文补录1502.lean#L68) · [第 18 条 · 数量下限](条文补录102.lean#L493) · [第 19 条 · 前件合读与禁止行为](条文补录15302.lean#L839) · [第 20 条 · 并列义务](条文补录403.lean#L405) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L710) · [第 22 条 · 县级以上职责](条文补录702.lean#L1314) · [第 23 条 · 并列义务](条文补录403.lean#L418) · [第 24 条 · 法律行政法规转致](条文补录1002.lean#L13) · [第 25 条 · 罚款区间](条文补录004.lean#L1534) · [第 26 条 · 罚款区间](数值规则.lean#L2118) · [第 27 条 · 完整前件与指定办理分支](条文补录13201.lean#L334) · [28](浙江省食品安全数字化追溯规定.lean#L30) · [第 29 条 · 何时开始施行](条文补录004.lean#L1547) |
| [浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定](原文/浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L390) · [第 2 条 · 地域和事项](条文补录303.lean#L14) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L244) · [第 4 条 · 协助职责核对](条文补录2801.lean#L1222) · [第 5 条 · 规定要求核对](条文补录1401.lean#L1404) · [第 6 条 · 义务](行为规范008.lean#L321) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L168) · [8](浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定.lean#L11) · [第 9 条 · 登记备案要求](条文补录2401.lean#L427) · [第 10 条 · 分项义务](条文补录303.lean#L36) · [第 11 条 · 明示记载内容核对](条文补录3001.lean#L428) · [第 12 条 · 明列经办方与办理记录](条文补录14801.lean#L27) · [第 13 条 · 分项义务](条文补录303.lean#L60) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1560) · [第 15 条 · 分项义务](条文补录303.lean#L79) · [第 16 条 · 并列行为核对](条文补录2301.lean#L1048) · [第 17 条 · 义务](行为规范008.lean#L325) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L823) · [第 19 条 · 主体权利行使](条文补录902.lean#L506) · [第 20 条 · 任一情形](条文补录004.lean#L1560) · [第 21 条 · 罚款区间](条文补录004.lean#L1575) · [第 22 条 · 罚款区间](数值规则.lean#L2131) · [第 23 条 · 罚款区间](条文补录004.lean#L1596) · [第 24 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L487) · [第 25 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L515) · [26](浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定.lean#L36) · [第 27 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L147) · [第 28 条 · 何时开始施行](条文补录14203.lean#L658) |
| [浙江省饮用水水源保护条例](原文/浙江省饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1811) · [第 2 条 · 地域和事项](条文补录303.lean#L104) · [第 3 条 · 义务](行为规范008.lean#L332) · [第 4 条 · 县级以上职责](条文补录702.lean#L1327) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L1340) · [第 6 条 · 义务](行为规范008.lean#L336) · [第 7 条 · 县级以上职责](条文补录702.lean#L1353) · [第 8 条 · 义务](行为规范008.lean#L340) · [第 9 条 · 义务](行为规范008.lean#L344) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L1174) · [11](浙江省饮用水水源保护条例.lean#L11) · [第 12 条 · 义务](行为规范008.lean#L348) · [第 13 条 · 县级以上职责](条文补录702.lean#L1366) · [14](浙江省饮用水水源保护条例.lean#L43) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L116) · [第 16 条 · 义务](行为规范008.lean#L352) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L1156) · [第 18 条 · 标准规范核对](条文补录1401.lean#L1417) · [第 19 条 · 制定编制主体](条文补录2201.lean#L1208) · [第 20 条 · 义务](行为规范008.lean#L356) · [第 21 条 · 分项禁止](条文补录303.lean#L122) · [第 22 条 · 分项禁止](条文补录303.lean#L142) · [第 23 条 · 分项禁止](条文补录303.lean#L165) · [第 24 条 · 分项禁止](条文补录303.lean#L185) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L845) · [第 26 条 · 分句条件义务](条文补录603.lean#L261) · [第 27 条 · 义务](行为规范008.lean#L360) · [第 28 条 · 义务](行为规范008.lean#L364) · [第 29 条 · 义务](行为规范008.lean#L368) · [第 30 条 · 义务限定核对·依据或标准](条文补录10001.lean#L369) · [第 31 条 · 义务](行为规范008.lean#L372) · [第 32 条 · 义务](行为规范008.lean#L376) · [第 33 条 · 分句条件义务](条文补录603.lean#L274) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L1325) · [第 35 条 · 义务](行为规范008.lean#L380) · [第 36 条 · 分句条件义务](条文补录603.lean#L287) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1352) · [第 38 条 · 义务](行为规范008.lean#L384) · [第 39 条 · 责任转致核对](条文补录3301.lean#L362) · [第 40 条 · 罚款区间](数值规则.lean#L2145) · [第 41 条 · 任一情形](条文补录004.lean#L1622) · [第 42 条 · 何时开始施行](条文补录14203.lean#L672) |
| [浙江省高新技术促进条例](原文/浙江省高新技术促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1826) · [第 2 条 · 地域和事项](条文补录303.lean#L208) · [3](浙江省高新技术促进条例.lean#L11) · [第 4 条 · 县级以上职责](条文补录702.lean#L1379) · [第 5 条 · 义务](行为规范008.lean#L391) · [第 6 条 · 县级以上职责](条文补录702.lean#L1392) · [第 7 条 · 义务](行为规范008.lean#L395) · [第 8 条 · 义务](行为规范008.lean#L399) · [第 9 条 · 义务](行为规范008.lean#L403) · [第 10 条 · 可选办理方式](条文补录3101.lean#L1104) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L1091) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L582) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 15 条 · 县级以上职责](条文补录702.lean#L1405) · [16](浙江省高新技术促进条例.lean#L30) · [第 17 条 · 义务](行为规范008.lean#L407) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 19 条 · 会同办理](条文补录1202.lean#L546) · [第 20 条 · 鼓励事项](条文补录1502.lean#L82) · [第 21 条 · 义务](行为规范008.lean#L411) · [第 22 条 · 义务](行为规范008.lean#L415) · [第 23 条 · 义务](行为规范008.lean#L419) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 25 条 · 可选办理方式](条文补录3101.lean#L1118) · [第 26 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 27 条 · 罚款区间](条文补录004.lean#L1640) · [第 28 条 · 罚款区间](数值规则.lean#L2160) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L522) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L390) · [第 31 条 · 何时开始施行](条文补录14203.lean#L686) |
| [浙江省高质量发展建设共同富裕示范区促进条例](原文/浙江省高质量发展建设共同富裕示范区促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474) | 77 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L408) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L179) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L272) · [第 4 条 · 直接负责事项](条文补录801.lean#L1286) · [第 5 条 · 义务](行为规范008.lean#L426) · [第 6 条 · 县级以上职责](条文补录702.lean#L1418) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1672) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L674) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 10 条 · 义务](行为规范008.lean#L430) · [第 11 条 · 县级以上职责](条文补录702.lean#L1431) · [第 12 条 · 义务](行为规范008.lean#L434) · [第 13 条 · 义务](行为规范008.lean#L438) · [第 14 条 · 义务](行为规范008.lean#L442) · [第 15 条 · 义务](行为规范008.lean#L446) · [第 16 条 · 义务](行为规范008.lean#L450) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 19 条 · 义务](行为规范008.lean#L454) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L1169) · [第 21 条 · 义务](行为规范008.lean#L458) · [第 22 条 · 义务](行为规范008.lean#L462) · [第 23 条 · 义务](行为规范008.lean#L466) · [第 24 条 · 义务](行为规范008.lean#L470) · [第 25 条 · 阶段义务](条文补录501.lean#L1536) · [第 26 条 · 义务](行为规范008.lean#L474) · [第 27 条 · 县级以上职责](条文补录702.lean#L1444) · [第 28 条 · 义务](行为规范008.lean#L478) · [第 29 条 · 义务](行为规范008.lean#L482) · [第 30 条 · 各级职责](条文补录702.lean#L1457) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 32 条 · 义务](行为规范008.lean#L486) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1889) · [第 34 条 · 义务](行为规范008.lean#L490) · [第 35 条 · 义务](行为规范008.lean#L494) · [第 36 条 · 义务](行为规范008.lean#L498) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 38 条 · 义务](行为规范008.lean#L502) · [39](浙江省高质量发展建设共同富裕示范区促进条例.lean#L11) · [第 40 条 · 县级以上职责](条文补录702.lean#L1470) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1378) · [第 42 条 · 义务](行为规范008.lean#L506) · [第 43 条 · 义务](行为规范008.lean#L510) · [第 44 条 · 义务](行为规范008.lean#L514) · [第 45 条 · 分句条件义务](条文补录603.lean#L300) · [第 46 条 · 前件合读与履行义务](条文补录15302.lean#L875) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L893) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L1235) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L1248) · [第 50 条 · 义务](行为规范008.lean#L518) · [第 51 条 · 义务](行为规范008.lean#L522) · [第 52 条 · 适用语境与履行义务](条文补录13801.lean#L691) · [第 53 条 · 前件合读与履行义务](条文补录15302.lean#L911) · [第 54 条 · 层级履行核对](条文补录4701.lean#L163) · [第 55 条 · 制定文件](条文补录1601.lean#L1390) · [第 56 条 · 建立与健全事项](条文补录1601.lean#L1403) · [第 57 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 58 条 · 前件合读与履行义务](条文补录15302.lean#L929) · [第 59 条 · 义务](行为规范008.lean#L526) · [第 60 条 · 义务](行为规范008.lean#L530) · [第 61 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 62 条 · 义务](行为规范008.lean#L534) · [第 63 条 · 推进职责核对](条文补录2801.lean#L1261) · [第 64 条 · 健全或完善事项](条文补录1601.lean#L1416) · [第 65 条 · 义务](行为规范008.lean#L538) · [第 66 条 · 各级职责](条文补录702.lean#L1483) · [第 67 条 · 义务](行为规范008.lean#L542) · [68](浙江省高质量发展建设共同富裕示范区促进条例.lean#L26) · [第 69 条 · 义务](行为规范008.lean#L546) · [第 70 条 · 义务](行为规范008.lean#L550) · [第 71 条 · 县级以上职责](条文补录702.lean#L1496) · [第 72 条 · 义务](行为规范008.lean#L554) · [第 73 条 · 义务](行为规范008.lean#L558) · [第 74 条 · 义务](行为规范008.lean#L562) · [第 75 条 · 政策表述与资格](条文补录1901.lean#L1917) · [第 76 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 77 条 · 何时开始施行](条文补录004.lean#L1654) |
| [温州市民间融资管理条例](原文/温州市民间融资管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1841) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L251) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1430) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L435) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L118) · [第 6 条 · 期限余量](数值规则.lean#L2173) · [第 7 条 · 日数余量](条文补录004.lean#L1667) · [第 8 条 · 同一记录可选事项核对](条文补录6701.lean#L923) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1573) · [第 10 条 · 禁止](行为规范008.lean#L569) · [第 11 条 · 义务](行为规范008.lean#L573) · [第 12 条 · 条件义务](条文补录403.lean#L431) · [第 13 条 · 已有规定转致核对](条文补录3301.lean#L376) · [第 14 条 · 日数余量](条文补录004.lean#L1681) · [第 15 条 · 义务](行为规范008.lean#L577) · [第 16 条 · 条件义务](条文补录403.lean#L444) · [第 17 条 · 阶段义务](条文补录501.lean#L1549) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L534) · [第 19 条 · 数量上限](条文补录102.lean#L504) · [第 20 条 · 比例上限](条文补录102.lean#L515) · [第 21 条 · 数量上限](条文补录102.lean#L533) · [第 22 条 · 分项义务](条文补录303.lean#L224) · [第 23 条 · 数量上限](条文补录102.lean#L545) · [24](温州市民间融资管理条例.lean#L11) · [第 25 条 · 对应履行行为与禁止行为](条文补录9501.lean#L117) · [第 26 条 · 日数余量](条文补录004.lean#L1700) · [第 27 条 · 义务](行为规范008.lean#L581) · [第 28 条 · 义务](行为规范008.lean#L585) · [第 29 条 · 义务](行为规范008.lean#L589) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 31 条 · 义务](行为规范008.lean#L593) · [第 32 条 · 义务](行为规范008.lean#L597) · [第 33 条 · 单项禁止记录核对](条文补录10101.lean#L132) · [第 34 条 · 周期办理](条文补录1202.lean#L559) · [第 35 条 · 条件义务](条文补录403.lean#L457) · [第 36 条 · 禁止](行为规范008.lean#L601) · [第 37 条 · 条件义务](条文补录403.lean#L470) · [第 38 条 · 义务](行为规范008.lean#L605) · [第 39 条 · 条件下的义务与禁止](条文补录603.lean#L313) · [第 40 条 · 法律行政法规转致](条文补录1002.lean#L26) · [第 41 条 · 罚款区间](条文补录004.lean#L1714) · [42](温州市民间融资管理条例.lean#L37) · [第 43 条 · 罚款区间](条文补录004.lean#L1730) · [第 44 条 · 罚款区间](条文补录004.lean#L1744) · [第 45 条 · 罚款区间](条文补录004.lean#L1757) · [第 46 条 · 罚款区间](条文补录004.lean#L1770) · [第 47 条 · 罚款区间](条文补录004.lean#L1783) · [第 48 条 · 任一情形](条文补录004.lean#L1796) · [第 49 条 · 可选组织及规划](条文补录3101.lean#L1132) · [第 50 条 · 何时开始施行](条文补录14203.lean#L700) |
| [浙江省实施《中华人民共和国反恐怖主义法》办法](原文/浙江省实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336) | 48 | [第 1 条 · 所引规范类别与依据范围](条文补录32003.lean#L24) · [第 2 条 · 地域和事项](条文补录301.lean#L1272) · [第 3 条 · 同一事项的多项并列要求](条文补录32006.lean#L23) · [第 4 条 · 义务](行为规范004.lean#L385) · [第 5 条 · 县级以上地方机关的种类和层级](条文补录32008.lean#L63) · [第 6 条 · 同一事项的多项并列要求](条文补录32006.lean#L38) · [第 7 条 · 同一事项的多项并列要求](条文补录32006.lean#L53) · [第 8 条 · 有关部门协作的角色与方向](条文补录32902.lean#L9) · [第 9 条 · 制度或文件的指定形成与实施阶段](条文补录32015.lean#L9) · [第 10 条 · 义务](行为规范004.lean#L389) · [第 11 条 · 义务](行为规范004.lean#L393) · [第 12 条 · 义务](行为规范004.lean#L397) · [第 13 条 · 义务](行为规范004.lean#L401) · [第 14 条 · 加强工作](条文补录1701.lean#L298) · [第 15 条 · 地方分句中的行为和依据核对](条文补录32012.lean#L9) · [第 16 条 · 行政职权、教育责任和公益事项的范围](条文补录46201.lean#L7) · [第 17 条 · 义务](行为规范004.lean#L405) · [第 18 条 · 义务](行为规范004.lean#L409) · [第 19 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L29) · [第 20 条 · 义务](行为规范004.lean#L413) · [第 21 条 · 义务](行为规范004.lean#L417) · [第 22 条 · 地方程序中的时间与方式要求](条文补录32013.lean#L9) · [第 23 条 · 地方程序中的时间与方式要求](条文补录32013.lean#L30) · [第 24 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L68) · [第 25 条 · 登记备案要求](条文补录2401.lean#L310) · [第 26 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L88) · [第 27 条 · 本地事项的依据条件与匹配结果](条文补录32004.lean#L9) · [第 28 条 · 义务](行为规范004.lean#L421) · [第 29 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L108) · [第 30 条 · 所引规范类别与依据范围](条文补录32003.lean#L39) · [第 31 条 · 义务](行为规范004.lean#L425) · [第 32 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L57) · [第 33 条 · 地方分句所列主体与事项类别](条文补录32014.lean#L8) · [第 34 条 · 义务](行为规范004.lean#L429) · [第 35 条 · 义务](行为规范004.lean#L433) · [第 36 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L73) · [第 37 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L128) · [第 38 条 · 按并列称谓核对人员和机关范围](条文补录32007.lean#L50) · [第 39 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L10) · [第 40 条 · 地方程序中的时间与方式要求](条文补录32013.lean#L51) · [第 41 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L27) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L598) · [第 43 条 · 罚款区间](数值规则.lean#L832) · [第 44 条 · 罚款区间](条文补录002.lean#L457) · [第 45 条 · 罚款区间](条文补录002.lean#L470) · [第 46 条 · 分项核对（金融机构资产冻结处罚转引）](条文补录46402.lean#L7) · [第 47 条 · 任一情形](条文补录002.lean#L483) · [第 48 条 · 何时开始施行](条文补录002.lean#L501) |
| [关于加强海洋幼鱼资源保护促进浙江渔场修复振兴的决定](原文/关于加强海洋幼鱼资源保护促进浙江渔场修复振兴的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a016812ed63d00165) | 待核 | [原文第 41 行](原文/关于加强海洋幼鱼资源保护促进浙江渔场修复振兴的决定.md?plain=1#L41) · [节选 · 行为要求](条文节选.lean#L8) |
| [浙江省人民代表大会常务委员会关于促进全面深化改革再创体制机制新优势的决定](原文/浙江省人民代表大会常务委员会关于促进全面深化改革再创体制机制新优势的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5b91435f3) | 待核 | [原文第 53 行](原文/浙江省人民代表大会常务委员会关于促进全面深化改革再创体制机制新优势的决定.md?plain=1#L53) · [节选 · 禁止](条文节选.lean#L33) |
| [浙江省人民代表大会常务委员会关于保障和促进建设美丽浙江创造美好生活的决定](原文/浙江省人民代表大会常务委员会关于保障和促进建设美丽浙江创造美好生活的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ad1a35e5) | 待核 | [原文第 35 行](原文/浙江省人民代表大会常务委员会关于保障和促进建设美丽浙江创造美好生活的决定.md?plain=1#L35) · [节选 · 行为要求](条文节选.lean#L58) |
| [浙江省人民代表大会常务委员会关于全面禁止非法交易和滥食野生动物的决定](原文/浙江省人民代表大会常务委员会关于全面禁止非法交易和滥食野生动物的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c501f48b1de6) | 待核 | [原文第 108 行](原文/浙江省人民代表大会常务委员会关于全面禁止非法交易和滥食野生动物的决定.md?plain=1#L108) · [节选 · 行为要求](条文节选.lean#L83) |
| [浙江省人民代表大会常务委员会关于嘉兴等四个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定](原文/浙江省人民代表大会常务委员会关于嘉兴等四个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6638336bc) | 待核 | [原文第 29 行](原文/浙江省人民代表大会常务委员会关于嘉兴等四个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定.md?plain=1#L29) · [节选 · 自公布之日起算](条文节选.lean#L108) |
| [浙江省人民代表大会常务委员会关于大气污染物和水污染物适用税额的决定](原文/浙江省人民代表大会常务委员会关于大气污染物和水污染物适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d22057056) | 待核 | [原文第 31 行](原文/浙江省人民代表大会常务委员会关于大气污染物和水污染物适用税额的决定.md?plain=1#L31) · [节选 · 原文所列起始日期](条文节选.lean#L128) |
| [浙江省人民代表大会常务委员会关于授权省人民政府在部分市县暂时停止施行《浙江省流动人口居住登记条例》有关规定的决定](原文/浙江省人民代表大会常务委员会关于授权省人民政府在部分市县暂时停止施行《浙江省流动人口居住登记条例》有关规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f705d13776) | 待核 | [原文第 27 行](原文/浙江省人民代表大会常务委员会关于授权省人民政府在部分市县暂时停止施行《浙江省流动人口居住登记条例》有关规定的决定.md?plain=1#L27) · [节选 · 决定的起始日期](条文节选.lean#L147) |
| [浙江省人民代表大会常务委员会关于授权省及相关设区的市人民政府为保障二十国集团领导人峰会筹备和举办工作规定临时性行政措施的决定](原文/浙江省人民代表大会常务委员会关于授权省及相关设区的市人民政府为保障二十国集团领导人峰会筹备和举办工作规定临时性行政措施的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6722d36cd) | 待核 | [原文第 31 行](原文/浙江省人民代表大会常务委员会关于授权省及相关设区的市人民政府为保障二十国集团领导人峰会筹备和举办工作规定临时性行政措施的决定.md?plain=1#L31) · [节选 · 自公布之日起算](条文节选.lean#L166) |
| [浙江省人民代表大会常务委员会关于温州等五个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定](原文/浙江省人民代表大会常务委员会关于温州等五个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6583f36ae) | 待核 | [原文第 27 行](原文/浙江省人民代表大会常务委员会关于温州等五个设区的市人民代表大会及其常务委员会开始制定地方性法规时间的决定.md?plain=1#L27) · [节选 · 自公布之日起算](条文节选.lean#L186) |
| [浙江省人民代表大会常务委员会关于耕地占用税适用税额的决定](原文/浙江省人民代表大会常务委员会关于耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0d3757e4747) | 待核 | [原文第 43 行](原文/浙江省人民代表大会常务委员会关于耕地占用税适用税额的决定.md?plain=1#L43) · [节选 · 原文所列起始日期](条文节选.lean#L206) |
| [浙江省人民代表大会常务委员会关于自然灾害应急避险中人员强制转移的决定](原文/浙江省人民代表大会常务委员会关于自然灾害应急避险中人员强制转移的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f683a836e1) | 待核 | [原文第 25 行](原文/浙江省人民代表大会常务委员会关于自然灾害应急避险中人员强制转移的决定.md?plain=1#L25) · [节选 · 行为要求](条文节选.lean#L225) |
| [浙江省农村生活污水处理设施管理条例](原文/浙江省农村生活污水处理设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e0203819f073f) | 待核 | [原文第 27 行](原文/浙江省农村生活污水处理设施管理条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L250) |
| [浙江省各级人民代表大会常务委员会规范性文件备案审查条例](原文/浙江省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197202075af17de) | 待核 | [原文第 313 行](原文/浙江省各级人民代表大会常务委员会规范性文件备案审查条例.md?plain=1#L313) · [节选 · 行为要求](条文节选.lean#L270) |
| [浙江省土壤污染防治条例](原文/浙江省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06531428c1c50) | 待核 | [原文第 41 行](原文/浙江省土壤污染防治条例.md?plain=1#L41) · [节选 · 适用范围](条文节选.lean#L295) |
| [浙江省无人驾驶航空器公共安全管理规定](原文/浙江省无人驾驶航空器公共安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc775c3034a) | 待核 | [原文第 63 行](原文/浙江省无人驾驶航空器公共安全管理规定.md?plain=1#L63) · [节选 · 行为要求](条文节选.lean#L315) |
| [浙江省测绘地理信息条例](原文/浙江省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4cbd078202f4) | 待核 | [原文第 261 行](原文/浙江省测绘地理信息条例.md?plain=1#L261) · [节选 · 行为要求](条文节选.lean#L340) |
